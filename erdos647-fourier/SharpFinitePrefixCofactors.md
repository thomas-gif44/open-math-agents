# Sharp finite-prefix prime counts for the rough cofactors

Write R_z(m) for the product of the full prime powers in m with prime greater than z. A prefix of length H passes if τ(n−k)≤k+2 for all 1≤k≤H<n. Let C={1,2,3,4,5,6,8,9,10,12,18,20,24}.

**Unconditional global necessity.** For every n>24 passing the first 24 shifts, each k in C has n−k=Dq, with D supported on primes dividing k and q prime. Passing the first 120 forces one more such prime, at 16, 56 or 120. The fourteen primes are distinct. Every D is at most 245,760, so q≥(n−120)/245,760. For any cutoff z(n)→∞ with log z(n)=o(log n), these primes are exactly R_z(n−k) at the indicated shifts for sufficiently large n.

**Conditional sharpness.** Assume Schinzel’s Hypothesis H for integer polynomials. For every fixed 24≤H≤119 there are arbitrarily large n passing through H with exactly thirteen prime rough cofactors. For every fixed H≥120 the corresponding number can be exactly fourteen. On the manuscript’s progression A+Wt, the corresponding number can be exactly twenty for every fixed H≥120, matching the previous unconditional twenty-prime theorem. All the other rough cofactors in the tested prefix are products of two distinct primes, each exceeding a fixed positive power of n depending on H. This covers the manuscript's cutoff exp((log n)^(1/8)). The three constructions let n depend on H.

## An unconditional global reduction

The verifier below first derives 2520∣n from the first 24 inequalities for n>24. Starting at modulus 1, lift the zero class by factors 2,2,3,2,3,5,7. For a lift a modulo V and shift k put d=gcd(a−k,V). If 2τ(d)>k+2, passing would require n−k to be supported entirely on primes dividing d. An additional prime would at least double τ(d). Write D for the supported part. Its exponent at p is fixed at v_p(d) when this is less than v_p(V), and otherwise can increase up to the divisor budget. Enumerating these possibilities, and requiring D+k≡a modulo V, leaves just one exception above 24 across the discarded lifts. It is 36, which fails at 1 because 35 has four divisors. The surviving class is zero at every step. As an independent small-end check, all 11,702 multiples of 2520 up to 29,491,320 fail by shift 9.

On the zero class modulo 2520 take k∈C. Set D equal to the full part of n−k supported on primes dividing d, and put u=(n−k)/D. We have 4τ(d)>k+2, so passing gives τ(u)≤3. To exclude u=1 and u=q², enumerate D with τ(D)≤k+2 as above. For u=1 check D+k directly. For a square we must have 3τ(D)≤k+2. Modulo m=V/d, the residue ((a−k)/d)(D/d)⁻¹ must then be a square. The inverse exists since gcd(D,V)=d. Trial of all squares modulo each prime power of m rejects every square case. The only pure cases relevant to any table entry are below the checked small-end bound. For k in C in the order given, the respective maxima of D under 2τ(D)≤k+2 are 1,2,3,4,25,6,16,81,50,12,162,100,96.

If 16 divides n, apply that same check with a=0, V=5040 and k=16. Otherwise 8∣n and 16∤n. At shift 8 the required prime leaves a power of two of size at most 16, so v₂(n−8)=4 and n≡24 modulo 32. At shift 24 we now have v₂(n−24)≥5 and v₃(n−24)=1. The outside prime gives τ(n−24)≥4(v₂(n−24)+1); the budget 26 forces v₂=5. Hence n≡56 modulo 64. Exactly one of 56 and 120 equals n modulo 128. For those two choices the respective classes modulo 40320 are 12600 and 32760. The same square and pure-power test forces a prime in both cases. The maxima of D at 16,56,120 are 256,57344,245760. Once n>29,491,320 all required primes exceed 120. A common prime at different shifts would divide their difference.

## Choosing the small-prime parts

For every fixed H construct one progression T=a+Mu that fixes the small-prime part d_k of T−k at every k≤H. At the prime p prescribe T≡−c_p modulo p^e with e>max_{k≤H}v_p(k+c_p). Then d_k has exponent v_p(k+c_p). Use all primes p≤Hm, where m below is the number of shifts to split. Equivalently compute d_k first from the anchors at all primes, then take this finite cutoff: all its prime divisors are ≤H+8≤Hm. Include at least the exponents in W for the target progression.

For the global range 24≤H≤119, use c₂=8 and c_p=0 elsewhere. The indices where 4τ(d_k)>k+2 are exactly C. For H≥120 take all c_p=0, giving d_k=k and exceptional set C∪{16}. On the target row take c₂=c₂₃=8, c₁₇=c₁₉=3 and all other c_p=0. The exceptional set is then C∪{14,15,16,48,54,84,120}. In every case 2τ(d_k)≤k+2. For the infinite ranges the attached verifier checks through K=262144. For larger k, the manuscript’s elementary τ(d)≤29d^(1/5) and d_k∣k(k+3)(k+8) give 4τ(d_k)≤116(k+8)^(3/5)<k. The last inequality holds at K by integer arithmetic, and k⁵/(k+8)³ increases. The changes at 2,17,19,23 give a≡A modulo W.

## A polynomial that splits all the other shifts at once

Let S be the shifts in [1,H] outside the exceptional set, m=|S|≥11, and P(T)=∏_{s∈S}(T−s). Put N(T)=T+cP(T). For s∈S we have the exact identity

```math
N(T)-s=(T-s)\left(1+c\prod_{j\in S,\ j\ne s}(T-j)\right).
```

Choose a positive multiple c of M with a prime π dividing c exactly once and c>(H+2H²)(2H)^(m−1). For example take c=πM^b for a prime π∤M and b sufficiently large. The complementary factor in the display is primitive since it reduces to 1 at every prime dividing its leading coefficient c. It is irreducible over the rationals: modulo π it equals 1, so both positive-degree factors in any integral factorization would need leading coefficients divisible by π, contrary to v_π(c)=1.

For k outside S, the polynomial N(T)−k is primitive since it reduces to T−k at each prime dividing c. In any integral factorization at most one leading coefficient can be divisible by π. The other factor preserves its degree modulo π and therefore has degree at most one, since the product reduces to T−k. A proper factorization would give a rational root a′/b′ in lowest terms with b′>0. The root identity gives c∏_{s∈S}(a′−sb′)=(kb′−a′)(b′)^(m−1). None of the factors on the left vanishes. Each is coprime to b′, hence divides kb′−a′ and then divides k−s. Thus |a′−sb′|≤H for every s. Subtracting two such expressions gives b′≤2H, and |kb′−a′|≤H+2H². The identity contradicts the chosen lower bound for c. This proves all the needed irreducibility assertions unconditionally.

## Local admissibility and the precise use of the conjecture

Substitute T=a+Mu. At an unsplit shift use the polynomial (N(T)−k)/d_k. At a split shift s use (T−s)/d_s and the displayed complementary factor. All have integer coefficients and positive leading terms, and the invertible affine change over the rationals preserves irreducibility. For p∣M the normalized T−k is a unit modulo p, c is divisible by p to an exponent strictly greater than v_p(d_k), and each complementary factor equals 1 modulo p. For p∤M all d_k are units. If p∣c the unnormalized unsplit form or linear factor reduces to T−k and the complement to 1. Otherwise each form retains its nonzero leading coefficient modulo p. The sum of degrees is Hm, and p>Hm, so some residue avoids every root. This proves primitivity and admissibility of the whole family on the same parameter.

Hypothesis H now supplies simultaneous prime values for infinitely many positive u. Set n=N(a+Mu). Each unsplit n−k is d_k times a prime. Each split n−s is d_s times two primes of respective orders n^(1/m) and n^(1−1/m), so they are distinct, eventually both exceed n^(1/(2m)), and are coprime to d_s. The divisor counts are exactly 2τ(d_k) and 4τ(d_s) respectively, within budget by construction. The target congruence persists because c is a multiple of M. This refines the classical conditional fixed-prefix observation by prescribing which rough cofactors split and by forcing both prime factors to grow. [Classical fixed-prefix observation](https://www.erdosproblems.com/latex/647)

The unconditional necessity and the conditional examples concern a fixed prefix. The simultaneous prime values remain conjectural. Even under that hypothesis, this polynomial argument leaves shifts beyond H uncontrolled on its constructed integers. A full solution needs every shift to pass on one integer or an unconditional failure for every candidate.

## Exact arithmetic verifier

```python
from functools import cache
from math import gcd, isqrt, prod

CORE = {1,2,3,4,5,6,8,9,10,12,18,20,24}
ROW = CORE | {14,15,16,48,54,84,120}
LIMIT = 120*245760+120

@cache
def factors(n):
    out = []
    p = 2
    while p*p <= n:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if e:
            out.append((p,e))
        p = 3 if p == 2 else p+2
    if n > 1:
        out.append((n,1))
    return tuple(out)

def tau(n):
    return prod(e+1 for p,e in factors(n))

def parts(V,d,budget):
    fs = factors(d)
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
    yield from walk(0,1,1)

V = 1
exception = set()
for p in (2,2,3,2,3,5,7):
    old = V
    V *= p
    for a in range(0,V,old):
        k = next((k for k in range(1,25)
                  if 2*tau(gcd(a-k,V)) > k+2), None)
        if a == 0:
            assert k is None
            continue
        assert k is not None
        for D,t in parts(V,gcd(a-k,V),k+2):
            if D+k>24 and (D+k-a)%V==0:
                exception.add(D+k)
assert V==2520 and exception=={36} and tau(35)>3
first_bad = [next(k for k in range(1,25) if tau(n-k)>k+2)
             for n in range(2520,LIMIT+1,2520)]
assert len(first_bad)==11702 and max(first_bad)==9

@cache
def squares(b):
    return {x*x%b for x in range(b)}

def check_prime(a,V,k):
    d = gcd(a-k,V)
    m = V//d
    assert 4*tau(d)>k+2
    maximum = 0
    for D,t in parts(V,d,k+2):
        assert D+k <= LIMIT or (D+k-a)%V
        if 2*t<=k+2:
            maximum = max(maximum,D)
        if 3*t<=k+2:
            u = ((a-k)//d)*pow(D//d,-1,m)%m
            assert any(u%(p**e) not in squares(p**e) for p,e in factors(m))
    return maximum

sizes = [check_prime(0,2520,k) for k in sorted(CORE)]
sizes += [check_prime(0,5040,16),check_prime(12600,40320,56),
          check_prime(32760,40320,120)]
assert max(sizes)==245760

def val(n,p):
    e = 0
    while n%p==0:
        e += 1
        n //= p
    return e

def anchortau(k,changes,t):
    for p,c in changes:
        t = t//(1+val(k,p))*(1+val(k+c,p))
    return t

K = 262144
divs = [0]*(K+1)
for d in range(1,K+1):
    for k in range(d,K+1,d):
        divs[k] += 1
for bound,changes,expected in [
        (119,[(2,8)],CORE), (K,[],CORE|{16}),
        (K,[(2,8),(17,3),(19,3),(23,8)],ROW)]:
    forced = set()
    for k in range(1,bound+1):
        t = anchortau(k,changes,divs[k])
        assert 2*t<=k+2
        if 4*t>k+2:
            forced.add(k)
    assert forced==expected
assert 116**5*(K+8)**3 < K**5
print("Core size",len(CORE),"largest removed part",max(sizes),
      "target size",len(ROW),"anchor checks through",K)
```
