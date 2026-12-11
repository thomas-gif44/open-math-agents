# Two finite exclusions on the residue 13 progression

Write τ for the positive-divisor count. Set A=12,806,834,040 and W=21,416,915,520. On the progression n=A+Wt the following assertions concern the actual inequalities on each individual integer.

| Parameter range | Number of integers | Every integer fails at some shift |
|---|---:|---:|
| 0 ≤ t < 10¹² | 1,000,000,000,000 | 1 ≤ k ≤ 14 (sharp) |
| 0 ≤ t < 10¹⁴ | 100,000,000,000,000 | 1 ≤ k ≤ 168 |

The largest endpoint in the second row is 2,141,691,551,999,991,389,918,520. The next member of the progression is 2,141,691,552,000,012,806,834,040. Both possible factorizations at shift 48 are covered. These bounds apply only to this progression.

## Exact longest passing prefix in the first trillion parameters

Exactly 18 integers in this range pass through shift 12. Exactly two pass through 13. Both fail at 14, whose budget is 16.

| t | n | τ(n−1), …, τ(n−14) |
|---:|---:|---|
| 125821177374 | 2694701526458700278520 | 2,4,4,6,4,8,8,10,6,8,8,12,8,48 |
| 357598330107 | 7658653226007498394680 | 2,4,4,6,6,8,8,10,6,8,8,12,8,24 |

Both have n≡14 mod 49. The exact factorizations of n−14 in table order are 2·7²·17·1950211·829380976231 and 2·7²·17·4597030747903660501. The extra factor 7 already rules out the required form with small part 238=2·7·17.

To prove exhaustiveness, use a separate sieve with just the eleven compulsory offsets 1 through 10 and 12, and trial bound 503. Any integer passing through 12 is retained until a necessary condition fails. Of 755002417 parameters reaching the cofactor tests, 64 survived all base-2 congruences, with phase counts 8,7,10,15,10,14. For each of these 64, factor n−k in increasing order of k and certify each factor by trial division or recursively by Lucas's criterion with a complete factorization of p−1. The first-failure counts for k=5,7,9,10,11,13,14 were respectively 4,16,1,1,24,16,2. This last pass checks every intervening shift, including 11 and 13. [Exact factorization audit](./audit_residue13_prefix.py)

For an additional check on the size of the remaining violations, the two integers have exactly 40 and 37 failing shifts overall, with respective last failures (k,τ(n−k))=(720,1536) and (2904,3072). For every m, τ(m)≤29m^{1/5}. Indeed e+1≤2ᵉ≤p^{e/5} for p≥32, and the product over p≤31 of max_{e≥0}(e+1)⁵/pᵉ is less than 29⁵ by exact rational comparison. Adjacent ratios decrease, so each local maximum is obtained by stopping at the first nonincrease. It suffices to scan k below the first integer K with K⁵>29⁵n, respectively 560403 and 690604. Remove primes through 50000 from every n−k in the interval by a segmented sieve. For the remaining factor r use τ(r)≤2^{⌊log_{50001}r⌋}, with the exponent obtained by integer division. Whenever the product of this bound and the known small-part divisor count exceeds k+2, factor r and certify its primes as in the audit. The two counts concern these specific integers.

## Necessary cofactor tests

For k in the relevant list, remove from n−k its entire factor D supported on the primes dividing W. Passing shift k in its specified class forces q=(n−k)/D to be prime, with D≤245760. Hence q≥(A−168)/245760>52111 on a passing integer. These statements follow from the exponent and quadratic-residue checks in the preceding note. I reran that enumeration before using it. At shift 48 it admits D=408 and D=6936. [Proof and exponent verifier](./Residue13AndPrefixSize.md)

The short list comprises 1,2,3,4,5,6,7,8,9,10,12,14,16. The long list adds 18,20,24,30,48,168, the unique k in {56,120} congruent to n modulo 128, and the unique k in {36,54,72} congruent to n modulo 27. Each failed necessary test supplies a violated inequality at its specified shift.

## Exhaustive enumeration

Fix the phase i=t mod 6 and write t=i+6s. For a prime 29≤p≤B and a listed shift k, eliminate the residue s≡(k−A−Wi)(6W)⁻¹ mod p. Then p divides q. Since p<q for every passing shift and p is prime, this residue fails at k. Each long-list test uses B=20011. The short-list tests use B=3001. On every parameter left after these tests, compute each q using its actual valuations. The exact test 2^(q−1) mod q ≠ 1 certifies compositeness. The necessary lower bound can also eliminate q≤52111. No acceptance or exclusion depends on probabilistic primality testing.

| t mod 6 | Short-list parameters reaching the final tests | Long-list parameters reaching the final tests |
|---:|---:|---:|
| 0 | 1,165,539 | 593 |
| 1 | 1,164,042 | 421 |
| 2 | 1,165,328 | 587 |
| 3 | 1,165,272 | 476 |
| 4 | 1,164,743 | 509 |
| 5 | 1,167,023 | 492 |
| Total | 6,991,947 | 3,078 |

No parameter passed the final tests in either run. In the long run the Fermat rejections at k=1,2,3,4,5,6,7 numbered 2111,634,227,64,25,11,6. This last statement concerns only the 3078 parameters reaching these tests. For the short run the counts in list order were 5007902,1412450,405955,117244,34113,10009,2873,979,304,87,22,8,1. The SHA-256 of the increasing decimal long-run parameters, with a line feed after each, was c8aa438b79f90dc1738c081619866f08d61594c0c0f9772e1b235d6ce289e712.

The verifier partitions s=r+Mx with 0≤r<M, using four primes for M. The allowed x for each remaining group of small primes repeat with their product P. A 64-bit word at index h represents x=64h through 64h+63 for r=0. For residue r the words shift by r(64M)⁻¹ mod P since each condition depends on s mod P. The final partial word is masked to the requested half-open interval. Direct residue lookups then handle primes above 199. Every s appears exactly once before filtering.

Compile and run on a 64-bit Linux system with GMP and Python with SymPy installed. [C++ verifier](./verify_residue13.cpp)

```sh
g++ -O3 -std=c++17 verify_residue13.cpp -lgmpxx -lgmp -o verify13
for phase in 0 1 2 3 4 5
do
    ./verify13 1000000000000 "$phase" 12 503 > "prefix-$phase.txt"
    ./verify13 1000000000000 "$phase" 16 3001
    ./verify13 100000000000000 "$phase" 168 20011
done
cat prefix-[0-5].txt | python audit_residue13_prefix.py
```

The first enumeration used M=29·31·37·41. The published replay uses M=29·31·37·43 and constructs the two phase-dependent shifts directly from their congruences. Both complete runs reproduced the same phase totals and all modular rejection counts for the 16-shift and 168-shift tests. As a separate test, a byte-per-parameter sieve independently crossed off the forbidden progressions for primes through 211. For phases 0 and 5 it compared all residues with t<610000037. For each other phase it used t<22000039. The resulting parameter sets agreed element by element, with 1201,20,46,51,31,1002 parameters in phase order.

## Sharp scale of the prescribed small-prime factors

There is a quantitative converse to the manuscript's size obstruction. For either choice of the 17-adic prescription, let N(H) be the least n>H on this progression whose complete prime-power part supported on p≤H agrees with the prescribed d(k) at every shift 1≤k≤H. Then, as H tends to infinity,

```math
\psi(H)-O(\log H)\ \le\ \log N(H)\ \le\ \psi(H)+O(\sqrt H),
\qquad \psi(H)=\sum_{p^a\le H}\log p .
```

Here c₂=8, c₁₇=3 or 241, c₁₉=3, c₂₃=16, and cₚ=0 at ordinary primes. Precisely, d(k)=∏_{p≤H} p^{vₚ(k+cₚ)}. For each ordinary p≤H, let a be the largest integer with pᵃ≤H. Testing k=pᵃ forces pᵃ∣n. Omitting the four special primes loses at most 4 log H from ψ(H), giving the lower bound.

For the upper bound put y=2√H. At ordinary p≤y prescribe n≡0 mod p^{a+1}, and at ordinary y<p≤H prescribe n≡0 mod p. At each special p prescribe n≡−cₚ mod pᵉ where pᵉ is the first power exceeding H+max cₚ. The Chinese remainder theorem gives n=b+Bj, 0≤b<B, with log B≤ψ(H)+O(√H) by Chebyshev's prime bound. These conditions imply n≡A mod W for sufficiently large H. They fix all required valuations except possibly at ordinary p>y and shifts k=pℓ with 1≤ℓ≤H/p. At those shifts an extra factor p occurs exactly when n/p≡ℓ mod p. As B/p is invertible modulo p this forbids rₚ=⌊H/p⌋ distinct residues of j.

Put μ=Σ rₚ/p over these large ordinary primes. Chebyshev's bound applied to dyadic intervals gives μ≤HΣ_{p>y}p⁻²=O(√H/log H), and every rₚ/p≤1/4. Thus V=∏(1−rₚ/p)≥exp(−2μ). To find a multiplier in a short interval take the first odd integer J≥20(μ+1). Odd Bonferroni truncation bounds the number of allowed j≤Y from below. Each set of primes contributes ∏rₚ residue classes modulo their product, so its rounding error is at most ∏rₚ. All rounding errors through order J sum to at most (1+Σrₚ)^{J+1}=exp(O(√H)). The truncated density is at least V−μ^{J+1}/(J+1)!≥V/2 by the factorial bound. Taking Y=⌊exp(C√H)⌋ for a sufficiently large constant makes YV/2 exceed the total error. An allowed positive j exists. This proves the upper bound and yields H∼log N(H) by the prime number theorem.

For a finite check at H=4096 take y=128 and the least nonnegative CRT representative b from the construction. For c₁₇=3 the first allowed positive j is 222 and n has 6094 binary digits. For c₁₇=241 the first is 4 and n has 6089 binary digits. Direct division verified vₚ(n−k)=vₚ(k+cₚ) for every prime p≤4096 and every shift 1≤k≤4096 in both cases.

At the constructed endpoints the exact remaining inequality is τ((n−k)/d(k))≤(k+2)/τ(d(k)). The rough cofactors for different shifts are pairwise coprime, since any shared prime would exceed H and divide a nonzero difference smaller than H. This gives no upper bound on their individual divisor counts. For a fixed H, Dickson's conjecture on linear forms suffices to make all of these cofactors prime. Freeze an allowed n modulo high enough powers of every p≤H to hold every valuation fixed. The resulting affine cofactor forms are nonzero modulo p at the frozen representative for every p≤H. Each p>H meets at most H roots because the modulus has no prime factor above H. The tuple is admissible. The previous divisor-budget check gives 2τ(d(k))≤k+2 throughout. Classical fixed-tuple conjectures give no estimate here that joins a growing prefix to the proven tail on one integer. The larger parameters, other progressions, and the rough-cofactor inequalities in that intervening range remain open.
