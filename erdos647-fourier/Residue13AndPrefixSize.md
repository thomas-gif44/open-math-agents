# The residue s ≡ 13 modulo 23 and the cost of growing the prefix

Use the parent parameter n=701,620,920+931,170,240s. The manuscript’s progression starting at 7,219,812,600 corresponds to s≡7 modulo 23. The separate assignment s≡13 modulo 23 has n=A+Wt with A=12,806,834,040 and W=21,416,915,520. All statements about this latter row below hold for t≥0, including the requested range s≥40,000,000.

**Twenty-one compulsory primes.** If n on this row passes through shift 168, nineteen fixed shifts and two selected shifts have distinct prime cofactors. The fixed shifts are 1,2,3,4,5,6,7,8,9,10,12,14,16,18,20,24,30,48,168. Select one of 56,120 congruent to n modulo 128 and one of 36,54,72 congruent to n modulo 27. Each prime remains after removing all powers supported on the primes of W. This applies in both cases (n−48)/408 prime and (n−48)/408 equal to seventeen times a prime.

At four of the shifts the factors left are explicitly linked. Write q=(n−168)/146832. Then all four displayed numbers must be prime.

```math
q,\qquad (n-7)/161=912q+1,\qquad (n-16)/152=966q+1,\qquad (n-30)/690=(1064q+1)/5.
```

Here 146832=2⁴·3·7·19·23 has 80 divisors. The budget at shift 168 is 170. A prime outside this support already accounts for 160 divisors, and increasing any of the permitted exponents while retaining that prime exceeds 170. The pure-support alternative is excluded by the finite exponent test below. In particular s≡588 modulo 667 is excluded by shift 168 alone. Indeed s=13+23t with t≡25 modulo 29 yields n≡168 modulo 29. Then 29 divides q, while q≥87221. This exclusion does not use a supposition that the first-shift or shift-48 primes exist on the subprogression.

**Verification of necessity.** For a specified class a modulo V use d=gcd(a−k,V), and remove from n−k its full part D supported on primes of d. Then gcd(D,V)=d and τ(n−k)=τ(D)τ((n−k)/D). In each indicated class 4τ(d)>k+2. The remaining possibilities for the cofactor are one, a prime, and a prime square. Enumerate exponents in D with τ(D)≤k+2. At pᵉ exactly dividing d the exponent is e if pᵉ⁺¹ divides V, and otherwise is at least e. The first exceptional possibility requires D+k≥A and D+k≡a modulo V. The square possibility requires 3τ(D)≤k+2 and ((a−k)/d)(D/d)⁻¹ to be a square modulo V/d. The verifier rejects every such exception. For the fixed shifts use (a,V)=(A,W), and for the two selected shifts use (A+iW,2W) and (A+iW,3W) for i=0,…,5. The largest permitted D with 2τ(D)≤k+2 is 245760. Thus every prime exceeds 52111, and two different shifts cannot share it. In particular the only permitted D at 7,16,30,168 are respectively 161,152,690,146832.

## Both shift-48 shapes survive the fixed-prefix construction

For each fixed H≥168 the earlier admissible-polynomial construction works with exactly 21 prime rough cofactors on this row and with either specified shape at shift 48, assuming Schinzel’s Hypothesis H. Under the quantitative prime-tuple lower bound used by the passing-tail theorem, the same examples can also pass the full tail. The conditional result concerns each fixed H separately.

Use the local prescriptions n≡−c_p to sufficiently high powers of the small primes, with c₂=8, c₁₉=3, c₂₃=16, and c_p=0 at ordinary primes. Choose c₁₇=3 or 241. At shift 48 the anchored 17-part is respectively 17 (48+3=51) or 17² (48+241=289); its complete small-prime part is 408 or 6936. In both cases d(k) is formed from the part of k supported outside 2,17,19,23 by inserting each exceptional p to exponent v_p(k+c_p). For all k≥1, 2τ(d(k))≤k+2. Exactly the nineteen fixed shifts above together with 54 and 120 have 4τ(d(k))>k+2. Hence the previous splitting proof applies unchanged after substituting these anchors: at those 21 shifts use a prime, and at every other prefix shift use two growing primes. At shift 48 this realizes the required shape itself. For 120≤H<168 the same construction only has twenty prime rough cofactors. [Polynomial construction](https://github.com/thomas-gif44/open-math-agents/blob/af01110a9db424aea8b420b587d99df4f13775a6/erdos647-fourier/SharpFinitePrefixCofactors.md) · [Passing-tail theorem](https://github.com/thomas-gif44/open-math-agents/blob/f81f8db666aaa057075ca676a34b079a23b197e5/erdos647-fourier/SharpPrefixWithPassingTail.md)

For the all-k check, write e(k) for the part of k supported outside the four exceptional primes. Then τ(e(k))<7k^(1/5). The product of the maxima of (a+1)⁵/pᵃ at the ordinary primes below 32 is 95551488000/6299293<7⁵. For p≥32 the maximum is 1. For 2ʲ≤k<2ʲ⁺¹ with j≥23, an upper bound on 4τ(d(k))/k is 28·2^((j+1)/5−j)(j+3)(1+(j+2)/4)³. This uses k+241<2^(j+2), and each exceptional odd prime exceeds 16. The bound is below one at j=23 (equivalently (28·26·29³)⁵·2²⁴<(64·2²³)⁵). Its successive ratio is at most 2^(−4/5)(27/26)⁴<1. The finite check through 2²³−1 appears below.

## What the prime conjectures cannot bridge by preserving these factorizations

There is an elementary size obstruction even before estimating prime values. Suppose every shift through H has the exact anchored factorization n−k=d(k)u_k and every prime of u_k exceeds H. For any ordinary prime p≤H that does not divide n, take k to be the positive remainder of n modulo p. Then k<p and p divides n−k. The anchor has v_p(d(k))=v_p(k)=0, a contradiction. Thus n is divisible by every ordinary prime up to H. The prime number theorem gives log n≥(1−o(1))H as H→∞. In particular no sequence of these exact factorizations can reach H≥(log n)^β for fixed β>1. Even a perfect estimate for the first simultaneous primes in this construction could not make its two proven ranges overlap this way. A passing n can use different small-prime parts, or can pass shifts in the gap by a separate argument.

**A quantitative constraint for arbitrary n.** Put L=log n, h=⌊L³⌋, z=exp(L^(1/8)), and write R_z(m) for the product of the prime powers of m with prime greater than z. For all sufficiently large n at least (λ−λ²/2−o(1))h shifts k≤h, with λ=log(3/2), satisfy

```math
\tau(n-k)\ \ge\ 2\tau(\gcd(n,k))\tau(R_z(n-k)).
```

The coefficient λ−λ²/2 is 0.3232641311…. At least (1/8−o(1))h/(log L)² shifts satisfy the stronger version with 4 in place of 2. Both bounds are deterministic. Consequently any endpoint passing the window must pay these extra factors in the same inequalities as its rough cofactors.

To prove the first assertion, use primes L<p≤√h with p∤n. Their reciprocal sum is λ+o(1) by Mertens; at most L/log L prime divisors of n exceed L, so deleting them costs o(1). Count the events k≡n modulo p for 1≤k≤h. The sum of individual counts is (λ+o(1))h and the sum over unordered pairs is (λ²/2+o(1))h by the Chinese remainder theorem. Rounding costs O(π(√h)²)=o(h). The two-term inclusion-exclusion lower bound proves the fraction. Each hit p divides n−k but not gcd(n,k), and p<z. Since gcd(n,k)≤h<z, these three parts give disjoint prime support as required.

For two hits restrict to L<p≤4L, p∤n. The prime number theorem and the same deletion bound leave at least (2−o(1))L/log L primes. Their reciprocal sum σ is at least (1/2−o(1))/log L and is O(1/log L). The pair count is h(σ²−Σ1/p²)/2+O(π(4L)²), at least (1/8−o(1))h/(log L)². The triple count is O(hσ³+π(4L)³)=O(h/(log L)³). For a shift with v hits its indicator of exactly two hits is at least binom(v,2)−3binom(v,3). This gives the bound. As a finite check take n=210245297649884897400, L₀=47, h=47³ and L₀<p≤√h, p∤n. Enumerating the shifts gives 72014,26480,4728,552,48,1 with respectively 0 through 5 hits, totaling 103823. This checks the residue counting independently of the asymptotics.

The lower bounds constrain the smooth part and rough part together. At a shift with the factor 4, a candidate requires τ(R_z(n−k))≤(k+2)/(4τ(gcd(n,k))). A positive proportion of extra factors does not itself exceed the growing budgets. The remaining task is to force an actual violation on every candidate or to exhibit an integer meeting all the budgets.

## Reproducible checks

```python
from math import gcd,prod
A,W=12806834040,21416915520
base=(1,2,3,4,5,6,7,8,9,10,12,14,16,18,20,24,30,48,168)
def fac(n):
 out=[];p=2
 while p*p<=n:
  e=0
  while n%p==0:n//=p;e+=1
  if e:out.append((p,e))
  p=3 if p==2 else p+2
 if n>1:out.append((n,1))
 return out
def audit(a,V,k):
 d=gcd(a-k,V);m=V//d;fs=fac(d);ok=set()
 assert 4*prod(e+1 for p,e in fs)>k+2
 def walk(i,D,t):
  if i==len(fs):
   assert D+k<A or (D+k-a)%V!=0,(k,D)
   if 3*t<=k+2:
    u=(a-k)//d*pow(D//d,-1,m)%m
    assert any(all((j*j-u)%p**e for j in range(p**e)) for p,e in fac(m)),(k,D)
   if 2*t<=k+2:ok.add(D)
   return
  p,e=fs[i]; fixed=V%p**(e+1)==0
  while t*(e+1)<=k+2:
   walk(i+1,D*p**e,t*(e+1))
   if fixed:break
   e+=1
 walk(0,1,1)
 return ok
print({k:sorted(audit(A,W,k)) for k in base})
for i in range(6):
 a=A+i*W
 k2=next(k for k in (56,120) if (a-k)%128==0)
 k3=next(k for k in (36,54,72) if (a-k)%27==0)
 print(i,k2,k3,max(audit(a,2*W,k2)),max(audit(a,3*W,k3)))
```

```cpp
#include <vector>
#include <iostream>
#include <numeric>
int main(){
 const int K=1<<23;
 std::vector<unsigned short> rest(K);
 for(int d=1;d<K;d++)if(std::gcd(d,2*17*19*23)==1)
   for(int k=d;k<K;k+=d)rest[k]++;
 for(int c17:{3,241}){
   for(int k=1;k<K;k++){
     int t=rest[k];
     for(auto [p,c]:std::vector<std::pair<int,int>>{{2,8},{17,c17},{19,3},{23,16}}){
       int a=k+c,e=0;
       while(a%p==0){e++;a/=p;}
       t*=1+e;
     }
     if(2*t>k+2)return 1;
     if(4*t>k+2)std::cout<<k<<" ";
   }
   std::cout<<"\n";
 }
}
```
