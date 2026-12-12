# Detection at polynomial cutoffs and the hidden shift 180

## A pointwise reduction on the residue 13 progression

Let n=12806834040+21416915520t, t≥0, pass every actual shift through 168. Assume n>19980³ and write y=√(n/19980). If D(n)>y, there is exactly one possible shape for an undetected failure. It is k=180 with n−180=16740pq for distinct primes p,q>y. Conversely that shape gives τ(n−180)=192>182. At the slightly higher cutoff √(n/16740), any failure on such an integer is detected. These are implications for every individual endpoint meeting the assumptions, including both allowed shift-48 profiles. Existence of an endpoint with the exceptional shape remains unknown.

Indeed, for a missed violation m=n−k the rough part must contain two prime factors with multiplicity. Since y³>n it contains exactly two. Write m=a p q, where a<n/y²≤19980 and a<y. Set d=τ(a). The detected score is 2d and the actual count is at most 4d. Thus max(169,2d−2)≤k≤4d−3. Since pq is coprime to aW with W=21416915520, gcd(A−k,W)=gcd(a,W), A=12806834040. Exact enumeration below 19980 leaves just (13500,180), (15660,180) and (16740,180). For a=13500 the factor 25 forces 25|n−30, contradicting the compulsory form n−30=690 times a prime exceeding 52111. For a=15660 the factor 29 forces 29|n−6 since 29 divides 180−6, contradicting n−6=6 times a prime exceeding 52111. These forms were established in Residue13AndPrefixSize.md. At a=16740=2²·3³·5·31 the square p=q would give only 144 divisors, which leaves precisely the two-distinct-prime case. The detected score at this shift is 96. The exceptional case also requires t≡150 mod 186. Indeed 16740∣n−180 gives t≡57 mod 93. If t is odd the compulsory shift 56 has a prime cofactor after stripping all W-primes. But 31 divides 180−56 and a, so 31 divides this cofactor, which must exceed 52111. Thus t is even. On every other parameter class the smaller cutoff √(n/19980) already detects each failing endpoint that passes through 168.

```python
from math import gcd
A,W,B=12806834040,21416915520,19980
d=[0]*B
for j in range(1,B):
    for a in range(j,B,j):
        d[a]+=1
pairs=[(a,k) for a in range(1,B)
       for k in range(max(169,2*d[a]-2),4*d[a]-2)
       if gcd(A-k,W)==gcd(a,W)]
assert pairs==[(13500,180),(15660,180),(16740,180)]
```

## Mean number of detected violations for bounded integers

Let c_y(m) be the detected score. Exactly c_y(m) ordered factorizations m=uv have at least one side supported on primes ≤y. If m has rough part greater than one, each choice of smooth divisor on one side gives two disjoint orientations. When m is smooth, every factorization counts. Thus the deficit from τ(m) counts ordered pairs with a rough prime on each side. This interpretation needs no independence between shifts or primes.

Let V_y(n) count detected violations and take integers n≤X. Swapping m and n gives the exact sum Σ_{m≤X} max(0,min(X−m,c_y(m)−3)). Its mean differs from X⁻¹Σ c_y(m) by O(1). Truncation at zero costs at most 3 per m, and clipping near the endpoint costs O(U²/X) in the mean where U=max_{m≤X}τ(m)=X^{o(1)}. The same holds for the full divisor count, whose mean is log X+O(1) by summing floor(X/d).

Fix 1/3≤α≤1/2 and take y=X^α. The number of rough prime factors of m≤X is at most two. In the two-factor case the deficit is 2τ(a) for m=apq, p≠q, and τ(a) for m=ap². Hence its exact sum is Σ_{p,q>y, pq≤X} Σ_{a≤X/(pq)} τ(a), with ordered primes including the diagonal. The inner sum is U log U+O(U) for U=X/(pq). Since Σ_{y<p≤X}1/p=O_α(1), the normalized error is O_α(1). By partial summation of the reciprocal-prime estimate, the measures Σ_{X^α<p≤X}p⁻¹ δ_{log p/log X} converge weakly on [α,1] to du/u. Integrating the continuous function (1−u−v)₊ against the product of these finite measures proves

```math
\frac{1}{X\log X}\sum_{n\le X}V_{X^\alpha}(n)
\longrightarrow 1-\int_\alpha^{1-\alpha}\int_\alpha^{1-u}
\frac{1-u-v}{uv}\,dv\,du .
```

The coefficient is about 0.963088 at α=1/3 and 0.993338 at α=0.4. It is 1 for α≥1/2 by exact saturation. At α=1/2−ε its deficit is (16/3)ε³+O(ε⁴), by integrating the numerator on the triangle of side 2ε. The same leading coefficients hold on X<n≤2X at fixed cutoff X^α by subtraction and monotone squeezing between nearby fixed exponents, using continuity at the endpoints.

For y=exp((log X)^b), 0<b<1/2, the unconditional mean instead is asymptotic to 2 exp(γ_E) log y, where γ_E is Euler's constant. Indeed let F=∏_{p≤y}(1−1/p)⁻¹∼exp(γ_E)log y. Under the harmonic probability 1/(dF) on smooth d, E log d=Σ_{p≤y}log p/(p−1)=O(log y). The mass of d>X^{1/4} is o(1) by Markov. Summing floor(X/d) over smooth d, truncating below √X for the lower bound, gives mean τ(S_y(m))∼F. The correction for smooth m in c_y=2τ(S_y)−1_{m smooth}τ(m) is o(F) on average. The terms m≤√X cost O(X^{-1/2} log X), and for the rest at least one of two smooth factors exceeds X^{1/4}; summing its harmonic tail bounds the normalized correction by o(F). This controls the first moment only. It neither proves nor disproves the proposed subpolynomial zero-count exponent 2.63955497896….

## Exact numerical check and open obligation

At X=200000 the full number of violating (n,k) pairs is 1889909. At y=60,100,200,448 the detected totals are respectively 1805921,1856313,1886005,1889909 by direct factorization and interval clipping. Before clipping and the subtraction of 3, the corresponding total score deficits are 92852,39546,5922,0. Each agreed exactly with the ordered prime-pair sum.

At α=1/2, extrapolating the subpolynomial mean would predict exp(γ_E) log X, whereas the bounded-integer mean is log X+O(1). Saturation also makes the all-shift survival event identical for all higher cutoffs on n≤X. Knowing the correct first moment does not bound the probability of zero violations tightly enough to eliminate any endpoint. For the row above, a narrower pointwise target is to show D(n)≤√(n/19980) on every actual prefix passer or to certify the exceptional factorization whenever this smaller-cutoff scan stays silent. The exponent transfer in the detection draft remains unverified.
