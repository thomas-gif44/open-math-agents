# Twenty compulsory prime cofactors on the target progression

Put A=7,219,812,600 and W=21,416,915,520. Suppose n=A+Wt, t≥0, satisfies τ(n−k)≤k+2 for 1≤k≤120. Then **twenty distinct primes** are forced as cofactors of twenty specified n−k. Eighteen shifts are fixed. The other two are determined by n modulo 128 and 27. In particular, the entire subprogression n≡27 (mod 899) is excluded for all t≥0.

The eighteen fixed shifts are 1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 14, 15, 16, 18, 20, 24, 48 and 84. For the nineteenth take the unique k in {56,120} congruent to n modulo 128. For the twentieth take the unique k in {36,54,72} congruent to n modulo 27. These choices exhaust the lifts because n≡56 modulo 64 and n≡0 modulo 9. For a fixed shift set V=W. For the selected shifts use V=2W and V=3W respectively. The forced prime at k is what remains of n−k after removing **all powers** of primes dividing V.

## Divisor and square tests

Write a for n's residue representative modulo V, d=gcd(a−k,V), D for the full part of n−k supported on primes dividing d, and u=(n−k)/D. Then τ(n−k)=τ(D)τ(u), and gcd(D,V)=d. The finite check below gives 4τ(d)>k+2 for each of the twenty positions on each applicable lift. Thus τ(u)≤3. The possibilities are 1, a prime, or a prime square.

If pᵉ exactly divides d, its exponent in D equals e when pᵉ⁺¹ divides V, and otherwise is at least e. Enumerate the exponent vectors with τ(D)≤k+2. A pure value u=1 would require D+k≥A and D+k≡a modulo V. None satisfies both. A square is possible only when 3τ(D)≤k+2. For such a D, modulo m=V/d the number ((a−k)/d)(D/d)⁻¹ must be a square. The inverse exists because gcd(D,V)=d. For every such D the verifier exhibits a prime power dividing m on which this residue is a nonsquare, by checking every square residue. This proves primality. The largest D among the enumerated possibilities with 2τ(D)≤k+2 is 245,760. Thus every prime cofactor exceeds (A−120)/245,760−1>29,000. A repeated prime would divide a nonzero difference of two shifts of size at most 119, proving distinctness.

At k=56 the support of D is {2,7}. At k=120 it is {2,3,5}. If n≡27 modulo 899=29·31, then 29 divides n−56 and 31 divides n−120. Whichever shift is selected modulo 128, its required prime cofactor would have to be 29 or 31, contradicting the size bound. This two-case argument gives an explicit failure at 56 or 120 without searching the progression.

## Exhaustion of the divisor test for four auxiliary primes

Set Q=29·31·37·41=1,363,783. A complete integer calculation excludes 1,311,118 residues n modulo Q on the target progression, leaving 52,665 for this test. For each of the six lifts a=A+sW modulo V=6W and each candidate residue r modulo Q, use the forced divisor gcd(a−k,V)·gcd(r−k,Q) at shift k. A residue r is excluded only if every lift has a certified failure, whose shift may depend on the lift. With V=W alone, 53,857 residues survive. The two additional prime-power digits therefore exclude 1,192 whole residue classes that survive the original test with these four primes.

For the calculation, consider products E of subsets of the four auxiliary primes. If n≡k modulo E and 2τ(dE)>k+2, any passing n−k must be supported entirely on the primes dividing dE. An outside prime would double the lower bound τ(dE). Enumerate all supported D with τ(D)≤k+2 using the same exponent rule, with primes in E unrestricted above exponent one. Across all exclusions there is no such D with D+k≥A and D+k≡a modulo V. It suffices to inspect inclusion-minimal subsets E crossing the threshold. The finite shift bound is k≤32τ(V)−3 because τ(dE)≤16τ(V). Every candidate shift is below A. The verifier aggregates the congruence classes by marking r≡k modulo E and takes the union of the surviving lifts. A separate enumeration using NumPy arrays and symbolic integer factorization gave the same counts.

These are unconditional exclusions of infinite subprogressions and exact restrictions on the small shifts. The 52,665 surviving residues have passed this finite divisor test. The twenty required primes must still occur together on a single integer, and the other shift inequalities remain to be settled.

## Reproducible exact verifier

```python
from functools import cache
from math import gcd, prod

A, W = 7219812600, 21416915520
P = (29, 31, 37, 41)
Q = prod(P)
BASE = (1,2,3,4,5,6,8,9,10,12,14,15,16,18,20,24,48,84)
SMALL = (2,3,5,7,11,13,17,19,23) + P

@cache
def factors(d):
    pairs = []
    for p in SMALL:
        e = 0
        while d % p == 0:
            d //= p
            e += 1
        if e:
            pairs.append((p,e))
    assert d == 1
    return pairs

def tau(d):
    return prod(e+1 for p,e in factors(d))

def parts(V,d,budget):
    # Enumerate divisors with exactly the indicated support and gcd(D,V).
    def walk(i,D,t):
        if i == len(fs):
            yield D,t
            return
        p,e = fs[i]
        fixed = V % (p**(e+1)) == 0
        while t*(e+1) <= budget:
            yield from walk(i+1,D*p**e,t*(e+1))
            if fixed:
                break
            e += 1
    fs = factors(d)
    yield from walk(0,1,1)

def check_shift(a,V,k):
    d = gcd(a-k,V)
    assert 4*tau(d) > k+2
    maximum = 0
    for D,t in parts(V,d,k+2):
        assert D+k < A or (D+k-a) % V
        if 2*t <= k+2:
            maximum = max(maximum,D)
        if 3*t <= k+2:
            m = V//d
            v = (a-k)//d * pow(D//d,-1,m) % m
            # A non-square modulo any prime power precludes a square.
            assert any(all((i*i-v) % (p**e) for i in range(p**e))
                       for p,e in factors(m))
    assert maximum
    return maximum

largest = []
for s in range(6):
    n = A+W*s
    binary = next(k for k in (56,120) if (n-k)%128 == 0)
    ternary = next(k for k in (36,54,72) if (n-k)%27 == 0)
    largest += [check_shift(A,W,k) for k in BASE]
    largest += [check_shift(n,2*W,binary),check_shift(n,3*W,ternary)]
assert max(largest) == 245760

products = [prod(p for i,p in enumerate(P) if mask>>i & 1)
            for mask in range(16)]

def surviving_classes(mult):
    V = mult*W
    possible = bytearray(Q)
    for s in range(mult):
        a = A+s*W
        live = bytearray([1])*Q
        for k in range(1,2*16*tau(V)-2):
            d = gcd(a-k,V)
            t = tau(d)
            if 32*t <= k+2:
                continue
            for mask,E in enumerate(products):
                count = mask.bit_count()
                if 2*t*2**count <= k+2 or (count and t*2**count > k+2):
                    continue
                # E is a minimal subset crossing the threshold.
                for D,_ in parts(V,d*E,k+2):
                    assert D+k < A or (D+k-a) % V
                start = k % E
                live[start::E] = bytes((Q-1-start)//E+1)
        for r,ok in enumerate(live):
            if ok:
                possible[r] = 1
    return possible

before = surviving_classes(1)
after = surviving_classes(6)
assert sum(before)==53857 and sum(after)==52665
assert all(a <= b for a,b in zip(after,before))
print(max(largest), Q, sum(before), sum(after), Q-sum(after))
```
