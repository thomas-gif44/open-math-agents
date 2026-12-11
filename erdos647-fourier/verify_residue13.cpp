// Usage: ./verify13 T phase last_shift trial_bound
// Half-open interval 0 <= t < T. Requires GMP and a 64-bit unsigned long.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdlib>
#include <gmpxx.h>
#include <iostream>
#include <numeric>
#include <vector>

using Index = unsigned long;
using Word = std::uint64_t;
constexpr Index A = 12806834040UL, W = 21416915520UL;
static_assert(sizeof(Index) >= 8);

std::vector<int> shifts(int phase, int last) {
    std::vector<int> result = {1,2,3,4,5,6,7,8,9,10,12,14,16};
    if (last == 12) result.resize(11);
    if (last == 168) {
        for (int k : {18,20,24,30,48,168}) result.push_back(k);
        for (int k : {56,120}) if ((A + phase*W - k) % 128 == 0) result.push_back(k);
        for (int k : {36,54,72}) if ((A + phase*W - k) % 27 == 0) result.push_back(k);
    }
    assert(result.size() == (last == 168 ? 21U : (last == 12 ? 11U : 13U)));
    return result;
}

int inverse(Index a, int m) {
    long r = a % m, s = m, x = 1, y = 0;
    while (s) {
        long q = r / s, remainder = r % s, next = x - q*y;
        r = s; s = remainder; x = y; y = next;
    }
    assert(r == 1);
    return (x % m + m) % m;
}

struct PrimeTest {
    int p;
    std::vector<int> roots;
    std::vector<unsigned char> keep;
};

std::vector<PrimeTest> constraints(int phase, const std::vector<int>& K, int bound) {
    std::vector<PrimeTest> tests;
    for (int p = 29; p <= bound; ++p) {
        bool prime = true;
        for (int d = 2; d*d <= p; ++d) {
            if (p % d == 0) { prime = false; break; }
        }
        if (!prime) continue;
        PrimeTest test{p, {}, std::vector<unsigned char>(p, 1)};
        int inv = inverse(6*W, p), start = (A + phase*W) % p;
        for (int k : K) {
            int b = Index(k + p - start) * inv % p;
            if (test.keep[b]) test.roots.push_back(b);
            test.keep[b] = 0;
        }
        tests.push_back(std::move(test));
    }
    return tests;
}

struct Table {
    int period, translate, index;
    std::vector<Word> words;
};

Table make_table(const std::vector<PrimeTest>& tests, int lo, int hi, int P, int M) {
    std::vector<char> allowed(P, 1);
    for (int j = lo; j < hi; ++j) {
        const auto& test = tests[j];
        int inv = inverse(M, test.p);
        for (int b : test.roots) {
            for (int i = Index(b)*inv % test.p; i < P; i += test.p) allowed[i] = 0;
        }
    }
    Table table{P, inverse(64UL*M, P), 0, std::vector<Word>(P)};
    for (int h = 0; h < P; ++h) {
        int i = 64UL*h % P;
        for (int j = 0; j < 64; ++j) {
            if (allowed[i]) table.words[h] |= Word(1) << j;
            if (++i == P) i = 0;
        }
    }
    return table;
}

int fermat_failure(Index t, const std::vector<int>& K) {
    mpz_class n = mpz_class(t)*W + A;
    for (int k : K) {
        mpz_class q = n-k;
        for (int p : {2,3,5,7,11,13,17,19,23}) {
            while (mpz_divisible_ui_p(q.get_mpz_t(),p)) q /= p;
        }
        // The necessary prime cofactor on a passing row must exceed 52111.
        if (q <= 52111) return k;
        mpz_class residue, exponent = q-1, base = 2;
        mpz_powm(residue.get_mpz_t(),base.get_mpz_t(),exponent.get_mpz_t(),q.get_mpz_t());
        if (residue != 1) return k;
    }
    return 0;
}

int main(int argc, char** argv) {
    if (argc != 5) return 1;
    Index T = std::strtoul(argv[1], nullptr, 10);
    int phase = std::atoi(argv[2]), last = std::atoi(argv[3]), bound = std::atoi(argv[4]);
    if (T < 6 || T > 100000000000000UL || phase < 0 || phase > 5 ||
        (last != 12 && last != 16 && last != 168) || bound < 211 || bound > 52111) return 1;
    auto K = shifts(phase,last);
    auto tests = constraints(phase,K,bound);
    // Use 43 in the initial wheel and 41 in the bit tables in this replay.
    std::swap(tests[3], tests[4]);
    const int M = tests[0].p * tests[1].p * tests[2].p * tests[3].p;
    std::vector<char> eligible(M,1);
    for (int j = 0; j < 4; ++j) {
        for (int b : tests[j].roots)
            for (int i = b; i < M; i += tests[j].p) eligible[i] = 0;
    }
    std::vector<Table> tables;
    int u = 4;
    while (tests[u].p <= 199) {
        int lo = u, P = 1;
        while (tests[u].p <= 199 && P <= 350000 / tests[u].p) P *= tests[u++].p;
        tables.push_back(make_table(tests,lo,u,P,M));
    }
    Index H = (T - 1 - phase)/6 + 1, reached = 0;
    std::array<Index,169> counts{};
    for (int r = 0; r < M && Index(r) < H; ++r) {
        if (!eligible[r]) continue;
        Index width = (H - 1 - r)/M + 1;
        for (auto& m : tables) m.index = Index(r)*m.translate % m.period;
        for (Index x = 0; x < width; x += 64) {
            Word word = ~Word(0);
            for (auto& m : tables) {
                word &= m.words[m.index];
                if (++m.index == m.period) m.index = 0;
            }
            if (width-x < 64) word &= (Word(1) << (width-x)) - 1;
            while (word) {
                int bit = __builtin_ctzll(word);
                word &= word - 1;
                Index s = r + (x + bit)*M;
                bool passes = true;
                for (size_t i = u; i < tests.size(); ++i) {
                    if (!tests[i].keep[s % tests[i].p]) { passes = false; break; }
                }
                if (!passes) continue;
                ++reached;
                int k = fermat_failure(6*s + phase,K);
                ++counts[k];
                if (!k) std::cout << "unresolved " << 6*s + phase << '\n';
            }
        }
    }
    std::cout << "phase " << phase << " reached " << reached << " unresolved " << counts[0] << '\n';
    for (int k : K) if (counts[k]) std::cout << k << " " << counts[k] << '\n';
}
