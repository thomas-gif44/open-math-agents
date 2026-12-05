# The first passing shift after shift two

Write $L=\log X$, $\ell=\log L$, and use natural logarithms throughout. Let $\mathcal H_X$ be the manuscript's family in $X/L^4\le n\le X$ on the progression $7,219,812,600\bmod 21,416,915,520$. Here $n-1$ is prime, $(n-2)/2$ is an odd prime or the product of two distinct primes, each exceeding $X^{1/11}$, and $2\tau(n-k)\le k+2$ for $k\ge\lceil(\log n)^3\rceil$, $k<n$. We use the earlier lower bound $|\mathcal H_X|\gg X/L^2$. Shift two can have four or eight divisors.

**Theorem.** For $0<\rho<1$ fixed, let $R_\rho(m)$ consist of the full prime powers in $m$ whose primes exceed $z=\exp(L^\rho)$, and let $S_\rho(m)=m/R_\rho(m)$. Use $R_0(m)=m$. Define

$$
T_\rho(n)=\min\{3\le k<n:\tau(R_\rho(n-k))\le k+2\}.
$$

The set contains $k=n-1$ for large $n$. Put $\beta=1-\rho$, $I(v)=1-v+v\log v$, and let $a=0.258796632080757\ldots$ be the unique root of $I(a/\log 2)=a$ in $(0,\log 2)$. Uniqueness follows because the left side decreases from 1 to 0 there. In probability for uniform $n\in\mathcal H_X$,

$$
\frac{\log T_0}{\ell}\longrightarrow a,\qquad
\frac{\log T_\rho}{\ell}\longrightarrow \beta a.
$$

There is also a conclusion about the actual integer selected by the rough cofactor. At $k=T_\rho(n)$,

$$
\frac{\log\tau(R_\rho(n-k))}{\ell}\longrightarrow\beta a,\qquad
\frac{\log\tau(S_\rho(n-k))}{\ell}\longrightarrow\rho\log2,\qquad
\frac{\log\big(\tau(n-k)/(k+2)\big)}{\ell}\longrightarrow\rho\log2
$$

in the same probability sense. All limits hold together for any finite list of fixed $\rho$. In particular, at the manuscript's cutoff $\rho=1/8$, the first rough pass occurs at exponent $0.2264470531\ldots$. There the full divisor count has exponent $0.3130904506\ldots$ and exceeds the budget by a factor $L^{0.0866433976\ldots+o(1)}$ in probability. The first full pass has the later exponent $0.2587966321\ldots$.

## Fourier comparison with residues at each prime

Fix a window $h=\lfloor L^\alpha\rfloor$ with $\alpha>0$ constant, put $y=\exp(L/\ell^2)$, and let $A$ mean that $n$ avoids residues 1 and 2 modulo every odd prime $p\le y$. Every member of $\mathcal H_X$ satisfies $A$ for large $X$. In the comparison model choose one uniform residue independently at each such prime. The model probability of $A$ is

$$
P_A=\prod_{3\le p\le y}(1-2/p)\asymp(\log y)^{-2}=\ell^4/L^2,
$$

where products and sums indexed by $p$ are over primes. This estimate follows from Mertens' theorem and convergence of the second-order terms. A conditional model exceptional probability $O(L^{-c})$, transferred to the integers with sufficiently small additive error, therefore costs $o(X/L^2)$ in absolute count.

Use one or two fixed shifts $3\le k\le h$ at a time. Count primes from a specified band above $2h$ for each shift, either the same band at two different shifts or disjoint bands at one shift. For an integer uniform in $[1,X]$ (take $X$ integral), the expectation of the indicator of $A$ times the joint characteristic function of these counts differs from the corresponding model expectation by $O_B(L^{-B})$ for every fixed $B$, uniformly in the shifts and frequencies.

Indeed, write the integrand as $\prod_{p\le y}(1+u_p)$, where each factor is zero on a forbidden residue and otherwise a complex exponential of modulus one. Each $u_p$ is supported on at most four residues and $|u_p|\le2$. Expand through degree $J=\lceil C_B\ell\rceil$. In an ordered expansion the remainder consists of terms with $J+1$ selected increments multiplied by unexpanded later factors of modulus at most one. Its absolute average is at most the sum of the averages of products of $J+1$ absolute increments. In the model this is at most $(8\sum_{p\le y}1/p)^{J+1}/(J+1)!$. For each selected set of $j$ primes the integer average of the product, signed or absolute, differs from its model average by at most $8^j/X$, by counting residue classes modulo the product. The accumulated error through degree $J+1$ is $O((J+2)(8y)^{J+1}/X)=X^{-1+o(1)}$. Stirling's bound proves the comparison on taking $C_B$ sufficiently large. Fourier inversion on the unit torus gives the same additive error for each prescribed vector of exact counts, with the indicator of $A$ included. Discarding $n\le h$ in a bounded event costs at most $h/X$.

## One and two low counts

Let $D_k$ count primes dividing $n-k$ in $(\max(2h,z),y]$, taking the lower endpoint $2h$ when $\rho=0$. Conditional on model event $A$, a given shift has hit probability $q_p=1/(p-2)$ at a prime in this band. Two distinct shifts cannot both be hit at one prime. The mean $\lambda=\sum q_p=\beta\ell+O(\log\ell)$ by Mertens' theorem. For $j=\lfloor v\beta\ell\rfloor$ with fixed $0<v<1$, the model single-shift point probability is $P_j=L^{-\beta I(v)+o(1)}$. Crucially, the conditional probability of $D_k=D_{k'}=j$ at two distinct shifts is $P_j^2(1+O(1/h))$, uniformly in their locations.

For the latter precision, take $r=1,2$. The generating polynomial for $r$ labelled counts is $\prod_p(1-rq_p+q_p\sum_{i=1}^r t_i)$. Its coefficient at $(j,\ldots,j)$ is
$$
\prod_p(1-rq_p)\frac{(\sum_p w_p)^{rj}}{(j!)^r}
  \big(1+O(1/h)\big),\qquad w_p=q_p/(1-rq_p).
$$
In the power expansion, the fraction of tuples repeating a prime is at most $\binom{rj}{2}\sum w_p^2/(\sum w_p)^2=O(1/h)$, since $\sum q_p^2\ll1/h$. Also $\sum w_p=\lambda+O(1/h)$ and $\prod(1-rq_p)=\exp(-r\lambda+O(1/h))$. Substituting gives the pair estimate with its relative error, and Stirling gives the point exponent. The bound $\Pr(D_k\le v\beta\ell\mid A)\le L^{-\beta I(v)+o(1)}$ follows by applying Markov to $v^{D_k}$.

## Restoring the omitted prime powers uniformly

For each fixed $\delta>0$ and $B>0$, outside $O_{\delta,B,\alpha}(XL^{-B})$ integers in $h<n\le X$, simultaneously for all $3\le k\le h$,
$$
1\le \tau(R_\rho(n-k))/2^{D_k}\le L^\delta.
$$
To see this, call the quotient $E(m)$ for $m=n-k$. It is multiplicative and nondecreasing on each sequence of prime powers. Thus $E^M=1*g$ with $g\ge0$ for each fixed positive integer $M$ (Dirichlet convolution). The average over positive $m\le X$ is at most $\prod_{p\le X}(1+\sum_{j\ge1}g(p^j)/p^j)$. Above exponent one the local contributions are $O_M(p^{-2})$, since $g(p^j)\le(j+1)^M$. The first-order term vanishes at primes counted by $D_k$ and at primes excluded from $R_\rho$. Other contributing primes belong to $p\le2h$ or $p>y$. Their reciprocal sum is $O(\log\ell)$ up to $X$. Hence the moment is $\ell^{O_M(1)}$. Apply Markov and sum over $h$ shifts, choosing $M\delta>B+\alpha+1$. The identical proof for $S_\rho$ uses $D_k^{\rm sm}$ counting primes $2h<p\le z$ dividing $n-k$. For fixed $\rho>0$ we have $2h<z<y$ for large $X$.

## The crossing exponent

First take $0<\alpha<\beta a$. A passing shift at $k\le h$ requires $D_k\le\log(h+2)/\log2$. Fourier inversion and summing the $O(\ell)$ possible counts transfer the single-shift lower-tail bound. After summing over shifts the exceptional fraction of all integers is at most
$$
P_A L^{\alpha-\beta I(\alpha/(\beta\log2))+o(1)}+O_B(h\ell L^{-B})
$$
with $A$ imposed. The exponent is strictly negative. This proves that every tested shift fails for almost every member of $\mathcal H_X$.

For the reverse bound it suffices to take $\alpha$ just above $\beta a$ and below $\beta\log2$. Choose $v<\alpha/(\beta\log2)$ so close to this latter value that $\beta I(v)<\alpha$. Let $N$ count the shifts in $[h/2,h]$ with $D_k=j=\lfloor v\beta\ell\rfloor$. In the model conditional on $A$, $\mathbb E N\asymp hP_j$ and $\operatorname{Var}N\ll hP_j+(hP_j)^2/h$. Fourier comparison transfers the centered second moment multiplied by the indicator of $A$ with absolute error $O_B(h^2L^{-B})$, centering at the model mean. Thus the integer proportion satisfying $A$ and $N=0$ is at most
$$
O\big(P_A[(hP_j)^{-1}+h^{-1}]\big)+O_B(h^2L^{-B})=o(L^{-2})
$$
on choosing $B$ large. Uniform restoration with $\delta<\alpha-v\beta\log2$ makes every shift counted by $N$ satisfy $\tau(R_\rho(n-k))\le L^{v\beta\log2+\delta}<h/2$. This supplies an actual passing shift on each remaining integer. Taking $\rho=0$ includes every prime power in the test.

## The smooth part at the first rough pass

Fix $0<\rho<1$. Use $h=\lfloor L^{\beta a+\eta}\rfloor$ with a small fixed $\eta>0$. For any prescribed tolerance, the rough divisor count at a passing shift cannot be below $L^{\beta a-\epsilon}$ anywhere in this window except on $o(X/L^2)$ anchored integers, provided $\eta$ is sufficiently small. Indeed the union bound above now has shift exponent $\beta a+\eta$ and lower-tail cost $\beta I((\beta a-\epsilon)/(\beta\log2))>\beta a$. It suffices to take $0<\epsilon<\beta a$.

At a fixed $k$ the small-band count $D_k^{\rm sm}$ and the rough-band count $D_k$ use disjoint primes and are independent in the model conditional on $A$. The small-band mean is $\rho\ell+O(\log\ell)$. For every fixed $\epsilon>0$ the model conditional probability that $|D_k^{\rm sm}-\rho\ell|>\epsilon\ell$ is $O(L^{-c})$ for some $c=c(\rho,\epsilon)>0$, by the exponential Markov bound for a sum of independent Bernoulli variables. Requiring also a rough pass costs at least the further exponent $\beta I((\beta a+\eta)/(\beta\log2))$ because a pass requires $D_k\le\log(h+2)/\log2$. The sum of these two costs exceeds $\beta a+\eta$ for sufficiently small $\eta$.

To transfer this joint estimate, truncate both counts at $C\ell$ and sum Fourier coefficients over the $O_C(\ell^2)$ count pairs. Counts above the truncation cost $O_B(L^{-B})$ per shift for $C$ large even without $A$. For integers $n>h$ this follows from $\sum_{m\le X}2^{\omega(m)}\le X\prod_{p\le X}(1+1/p)\ll XL$, and the model satisfies the same moment bound up to an absolute constant. Summing over $k\le h$ proves that almost every member has the ordinary small-band count to within $\epsilon\ell$ at **every** rough pass in the window. Uniform restoration, existence of the first rough pass in this window, and its budget upper bound give all three claimed limits. The identity $\tau(n-k)=\tau(R_\rho(n-k))\tau(S_\rho(n-k))$ uses coprimality.

## Finite check and remaining obstruction

For primes $7,11,13,17$, enumerating one period of 17,017 integers leaves 7,425 avoiding residues 1 and 2 at all four primes. At shifts 3 and 4, exactly 716 have one hit at each, the coefficient of $xy$ in $\prod_p(p-4+x+y)$. At shift 3 alone, splitting the primes into $\{7,11\}$ and $\{13,17\}$ gives 288 with one hit in each band, the coefficient of $xy$ in $(4+x)(8+x)(10+y)(14+y)$. These checks distinguish same-prime competition between shifts from independence of disjoint prime bands.

The proof gives absolute exceptional counts $o(X/L^2)$ for each fixed tolerance. The lower bound for $\mathcal H_X$ turns those counts into a statement about its members. No lower bound of this size has been established here for the subset passing shift two exactly, or for the manuscript's thinner family controlling smooth factors at every shift. An integer passing the whole problem would already have $T_0=3$. The exceptional set can still contain such an integer; the full problem remains open in this argument.
