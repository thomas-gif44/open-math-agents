# Counting which shifts receive the large primes

Let C(x) count the integers 24<n≤x satisfying τ(n−k)≤k+2 for all 1≤k<n. For sufficiently large x the following unconditional bound holds across all residue classes.

```math
 C(x)\ll x\exp\{-(\log x)^{0.455}\}.
```

This strengthens the preceding growing-block bound with θ<0.409384. The improvement comes from retaining the shift label on each prime. A failure can be certified by a shift receiving an unusually large number of distinct primes even when the average number per shift is below the required threshold.

## Joint distribution on an interval

Let X be an integer, let L=log X, fix θ,γ>0 with θ+γ<1, and put h=⌊L^θ⌋ and Z=exp(L^γ). Use any set of primes I⊂(2h,Z]. Choose n uniformly from an interval of X consecutive integers. For every p∈I record the label k if p divides n−k for 1≤k≤h. Otherwise leave the prime unlabelled. A prime can receive only one label. In the comparison model the primes act independently, each giving any specified label with probability 1/p and remaining unlabelled with probability 1−h/p. For every event determined by the labelled primes, the difference of the two probabilities is

```math
 O\!\left(e^{-h\log L}+X^{-1+o(1)}\right),
```

uniformly in the interval's position, the prime set and the event. Here θ and γ are fixed. This uniform event estimate is needed because the eventual comparison concerns exceptionally few failures.

**Proof.** Let V be the set of pairs (p,k) actually recorded, and put R=|V|. For a compatible prescribed set T of j pairs with different primes, the event T⊂V fixes one residue modulo their product. Its probability differs from the model probability ∏_{(p,k)∈T}(1/p) by at most 1/X by the Chinese remainder theorem. Consequently in either model

```math
 \mathbb E {R\choose j}\le\mu^j/j!+(hZ)^j/X,\qquad
 \mu=h\sum_{p\in I}1/p\le h\log L
```

for large X, by the reciprocal-prime estimate and γ<1. The interval-error term may be omitted in the independent model.

For an event indicator f define a(T)=Σ_{U⊂T} (−1)^{|T|−|U|} f(U), where the subset sign includes equality and unlisted primes are unlabelled when evaluating f(U). Subset inversion gives f(V)=Σ_{T⊂V}a(T), with |a(T)|≤2^{|T|}. Truncate at J=⌈100h log L⌉. The pointwise error is zero if R≤J. Otherwise it is at most (1+3^{J+1}) times the binomial coefficient (R choose J+1). Indeed, every j-subset, for j≤J, lies in a (J+1)-subset, and the sum of (J+1 choose j)2ʲ is at most 3^{J+1}. Taking expectations, the factorial term is O(exp(−h log L)) since 3eμ/(J+1)<1/10. The remaining error is X^(−1+o(1)), since J log(3hZ)=o(L). Finally, the difference between the two expectations of the truncated sum is bounded by Σ_{j≤J}(2hZ)^j/X=X^(−1+o(1)). This proves the claim for every f, including events that depend on all h labels simultaneously.

## How many shifts exceed even the largest budget?

Suppose Σ_{p∈I}1/p=(λ+o(1))log L, and take a fixed 0<v<λ. Write b=θ/log 2, assume b>v, and set Iᵥ(b)=b log(b/v)−b+v. For any 0<d<θ−Iᵥ(b), outside a set of at most O(X exp(−Lᵈ)) integers in the interval, at least Lᵈ of the first h shifts each have ≥⌈log₂(h+3)⌉ distinct prime factors from I. When n>h each such shift has τ(n−k)≥h+3>k+2. The primes used at two different shifts are disjoint.

In the comparison model the total number S of labelled primes is a sum of independent Bernoulli variables with mean (λ+o(1))h log L. Conditional on the hitting primes their labels are independent uniform choices from the h shifts. Draw these labels as the first S entries of an independent infinite sequence of uniform labels. Also draw T independently with Poisson mean vh log L and use the first T labels of that same sequence. The T-label counts at the h shifts are independent Poisson variables with mean v log L, by the multinomial formula. With probability 1−O(exp(−c h log L)) one has T≤S: split at (v+λ)h log L/2 and use exponential Markov bounds for S and T. On this event the T-label counts are coordinatewise lower bounds for the actual model counts.

For r=⌈log₂(h+3)⌉ the probability a single Poisson count reaches r is at least exp(−v log L)(v log L)^r/r!=L^(−Iᵥ(b)+o(1)) by Stirling's formula. The number of shifts reaching r in the T-sample is binomial with mean ≥L^(θ−Iᵥ(b)+o(1)). The lower Chernoff bound and strict inequality d<θ−Iᵥ(b) give failure probability O(exp(−Lᵈ)). The joint distribution estimate transfers this bound to the original integers, since d<θ<1.

**Global parameters.** Take θ=0.5, γ=0.499 and I=(2h,Z] restricted to primes. Mertens' estimate gives λ=0.499. With v=0.498 we have θ−Iᵥ(b)>0.455. For an explicit margin, use b<0.722 and log(0.722/0.498)<0.372 to get θ−Iᵥ(b)>0.455416. Apply the result on [1,X], treating n≤h trivially, to obtain the stated bound for C(x).

**Rough cofactors on the same integer.** Take θ=0.44, γ=0.555, z=exp(L^(1/8)), and I=(z,Z] restricted to primes. Now λ=0.430. With v=0.429, b<0.636 and log(0.636/0.429)<0.395 give θ−Iᵥ(b)>0.395. Both numerical logarithm bounds above follow already from the first six terms of the exponential series. Thus all but O(X exp(−L^0.395)) integers in [X,2X) have ≥L^0.395 different shifts k≤L^0.44 at which the primes **above z alone** supply at least h+3 divisors. For each shift take the squarefree product of its labelled primes in I and count the divisors of that product.

On the earlier good scales, the proof in “Counting the integers and prescribing short failures” gives at least X exp(−O(L^0.39 log L)) members of the prime-first family, including the smooth-part inequalities and the full passing tail. This sharper intermediate estimate matters because using only its rounded exponent 0.4 would lose the comparison. Since L^0.39 log L=o(L^0.395), the rough-factor conclusion holds for a proportion tending to one even inside that sparse family. Here the rough part itself exceeds the full divisor budget. No contribution from the small primes is required. The exceptional count still tends to infinity and leaves open the existence of a single full witness.

**Finite check of the labelled model.** For h=4 and primes 11,13,17,19, enumerate one period of 46,189 consecutive integers. The numbers where exactly zero, one or two shifts receive at least two primes are respectively 41,373, 4,780 and 36. A separate weighted enumeration assigns each prime either a specified shift with weight 1 or no shift with weight p−4 and gives the same histogram. The growing-interval error estimate is proved above.