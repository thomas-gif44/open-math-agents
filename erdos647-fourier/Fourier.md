# Counting the endpoints missed by a prime-factor test

Let $\tau(m)$ count positive divisors. Erdős and Selfridge ask whether some $n>24$ satisfies $\tau(n-k)\le k+2$ at every integer $1\le k<n$. This note quantifies what one test can detect. Each hit is an exact obstruction for the original problem.

## A uniform asymptotic

Let $H$ tend to infinity through integers and put

$$
L=\log H,\qquad u=\log L,\qquad K=\lfloor L\rfloor,\qquad
v=\frac{\sqrt L}{1000},\qquad z=e^v,\qquad
P=\{p\ \text{prime}:K^2<p\le z\}.
$$

All logarithms are natural unless a base is displayed. For $1\le k\le K$, let $Y_k(n)$ count the primes of $P$ dividing $n-k$. Call $k$ a hit when $2^{Y_k(n)}\ge k+3$. Write $M=\prod_{p\in P}(1+1/p)$.

**Proposition.** Take any $H$ consecutive terms $n=a+bt$, $0\le t<H$, all greater than $K$, with $b\ge1$ coprime to every $p\in P$. Uniformly in $a,b$,

$$
\frac{1}{H}\#\{0\le t<H:\text{no hit on }a+bt\}
   =\exp\bigl(-(1+o(1))M\bigr),\qquad
M\sim\frac{\sqrt{\log H}}{2000\log\log H}.
$$

The upper and lower bounds refer to the test itself. The upper bound also applies to the proportion satisfying the original inequalities, since $\tau(n-k)\ge 2^{Y_k(n)}$. The lower bound describes how many endpoints escape this test. Each fixed step $b$, including the step of any fixed congruence class, satisfies the coprimality condition for sufficiently large $H$.

### 1. Computing the zero-hit probability over a full period

Use independent uniform residues modulo the primes in $P$. A prime $p$ chooses any specified shift $k$ with probability $1/p$ or chooses no shift. The events for one prime are mutually exclusive because $p>K$. Denote probability in this model by $\mathbb P_0$. Put $S=\sum_{p\in P}1/p$. Mertens' theorem gives

$$
S=\log\frac{v}{2\log K}+o(1),\qquad
\log M=S+o(1),\qquad S\sim u/2.
$$

All $Y_k$ have the same marginal law $Y$, a sum of independent Bernoulli variables with parameters $1/p$. Their **joint** law matters. Let $B$ count the hits, let $\pi_k=\mathbb P_0(2^Y\ge k+3)$ and set $\mu=\mathbb E_0 B$. Summing over shift thresholds gives the exact identity

$$
\mu=\sum_{k=1}^{K}\pi_k
   =\mathbb E_0\big[\min(K,(2^Y-3)_+)\big],\qquad \mathbb E_0 2^Y=M.
$$

Weighting the law of $Y$ by $2^Y/M$ changes the Bernoulli parameters to $2/(p+1)$. The tilted mean is $2S+o(1)\sim u$, and the tilted variance is at most the tilted mean. Since $\log_2 K\sim u/\log 2$, Chebyshev's inequality gives tilted probability $o(1)$ to $Y>\log_2 K$. Therefore $0\le M-\mu\le 3+\mathbb E_0[2^Y{\bf1}_{2^Y>K}]=o(M)$.

The occupancy counts $Y_k$ are negatively associated. One way to see this is to start with each prime's vector of mutually exclusive indicators. For increasing functions on two disjoint coordinate sets, subtract the value at zero from each. The resulting nonnegative increments have product zero, which makes their covariance nonpositive. Independent unions preserve negative association by conditioning. Increasing functions of disjoint blocks preserve it by composition, so it applies to the counts. Decreasing functions satisfy the same two-function covariance inequality by negating both. Iteration for nonnegative event indicators gives

$$
\mathbb P_0(B=0)\le\prod_k(1-\pi_k)\le e^{-\mu},
\qquad
\mathbb E_0\binom Bj\le\frac{\mu^j}{j!}.
$$

For the reverse bound, generate independent Poisson numbers of balls for each prime, of mean $-\log(1-K/p)$, and assign each ball an independent uniform label in $\{1,\ldots,K\}$. Retaining the first ball of every nonempty prime reproduces the exact residue model. Keeping every ball gives independent bin totals of law $\operatorname{Pois}(\lambda)$ by Poisson splitting, where

$$
\lambda=K^{-1}\sum_{p\in P}-\log(1-K/p)
       =S+O\left(K\sum_{p>K^2}p^{-2}\right)=S+O(1/K).
$$

Each retained count is bounded by its corresponding total. Thus the probability of zero hits in the retained model is at least $\prod_k(1-\pi'_k)$, with $\pi'_k=\mathbb P(2^Z\ge k+3)$ for $Z\sim\operatorname{Pois}(\lambda)$. The sum of the $\pi'_k$ is at most $\mathbb E2^Z=e^\lambda$. For $k\le 2^{5\lambda/4}$, the cost $-\log(1-\pi'_k)$ is at most $\lambda$, using the event $Z=0$. The combined cost there is $o(e^\lambda)$ because $(5/4)\log2<1$. For all other $k$, Chebyshev gives $\pi'_k=O(1/\lambda)$ uniformly. Hence

$$
-\sum_k\log(1-\pi'_k)\le (1+o(1))e^\lambda
                     =(1+o(1))M.
$$

Together the two comparisons give $\mathbb P_0(B=0)=\exp(-(1+o(1))M)$.

### 2. Fourier comparison on a finite progression

Write $\mathbb E_H$ for the average over the $H$ terms. Choose the least even $R\ge20M$ and let $D=\lceil100Ru\rceil$. For a nonempty set $J$ of $j\le R$ shifts and angles $\theta_k$, compare the characteristic functions

$$
\Phi_H=\mathbb E_H\exp\left(i\sum_{k\in J}\theta_kY_k\right),
\qquad
\Phi_0=\mathbb E_0\exp\left(i\sum_{k\in J}\theta_kY_k\right).
$$

Expand over distinct primes the product with factors

$$
1+\sum_{k\in J}(e^{i\theta_k}-1){\bf1}_{p\mid n-k}.
$$

The unexpanded product has absolute value one. Retain terms involving at most $D$ primes. A compatible assignment of one label to each of $h$ distinct primes specifies one class of $t$ modulo their product, since $b$ is invertible at each prime. Its probability on the interval differs from its complete-period probability by at most $1/H$. The sum of errors in the truncated expectations is at most $(D+1)(2jz)^D/H$.

Let $T$ count primes which hit $J$. For $T\le D$ the expansion is exact. For $T>D$ its pointwise truncation error is at most $(1+3^D)\binom TD$. Indeed $\binom Th\le\binom TD\binom Dh$ for $h\le D\le T$, and the coefficients have magnitude at most $2^h$. Direct congruence counting yields

$$
\mathbb E_0\binom TD\le(jS)^D/D!,\qquad
\mathbb E_H\binom TD\le(jS)^D/D!+(jz)^D/H.
$$

Consequently, uniformly in the angles, $J$, and the progression,

$$
|\Phi_H-\Phi_0|
\le \frac{(D+1)(2jz)^D}{H}
 +(1+3^D)\left[2\frac{(jS)^D}{D!}+\frac{(jz)^D}{H}\right]
\le e^{-D}
$$

for sufficiently large $H$. For the last inequality, $jS\le D/100$ eventually and $D!\ge(D/e)^D$. Also $R\sim10v/u$, $D\sim1000v$, and $D\log(6Rz)\sim L/1000$. The terms carrying $H^{-1}$ are exponentially small in $L$, and $3e/100<e^{-1}$.

Fourier inversion now recovers the threshold events. Put $h_k=\lceil\log_2(k+3)\rceil$. On the circle use the complex measure

$$
d\nu_h(\theta)=d\delta_0(\theta)-
 \left(\sum_{s=0}^{h-1}e^{-is\theta}\right)\frac{d\theta}{2\pi}.
$$

Orthogonality gives $\int e^{iy\theta}\,d\nu_h={\bf1}_{y\ge h}$ for every nonnegative integer $y$, and the total variation is at most $1+h$. Integrating the characteristic functions against the tensor product of these measures compares the probabilities that **all** shifts in $J$ hit. Their absolute difference is at most $e^{-D}(1+\max h_k)^j$.

Sum this error over the subsets of size at most $R$. Since $\max h_k=O(u)$ and $\log K\sim u$, the total is bounded by $e^{-D/2}$ for large $H$. Bonferroni's even and odd truncations of the zero-hit event at orders $R$ and $R-1$ now give

$$
|\mathbb P_H(B=0)-\mathbb P_0(B=0)|
 \le e^{-D/2}+\mathbb E_0\binom BR
 \le e^{-D/2}+(e\mu/R)^R
 \le e^{-4M}.
$$

This is smaller than the zero-hit probability itself by a factor tending to zero. It proves the proposition.

### What the lower bound says about a full proof

The product $H\exp(-(1+o(1))M)$ tends to infinity. Even on a congruence class where an independent exact divisor certificate excludes **every** endpoint, many endpoints always survive this growing-prime test. For an actual disproof of #647, the missing step is arithmetic control at each surviving endpoint. Restoring factors outside $P$ and prime-power multiplicities changes the test. The proposition places no barrier on an argument that uses that additional information.

Kenny Choi's November 2026 manuscript proposes $\ll x\exp(-c\sqrt{\log x})$ for true candidates up to $x$, a stronger one-sided bound than the upper bound implied here in that setting. It uses small divisors as well as prime-factor counts. The two-sided formula above concerns a specified detector on arbitrary permitted progressions. Its proof is a research argument with no independent review or Lean formalization. No priority claim is made.

## References

- T. F. Bloom, [Erdős Problem #647](https://www.erdosproblems.com/647). See also the [Left to Solve statement](https://lefttosolve.com/p/Erdos647.erdos_647).
- K. Choi, [*Erdős #647: Small Values and the Typical Scale*](https://github.com/debussie/erdos647-small-values), November 2026.
- D. Dubhashi and D. Ranjan, [*Balls and Bins: A Study in Negative Dependence*](https://www.brics.dk/RS/96/25/index.html), Random Structures & Algorithms 13 (1998).
- T. Tao, [*Mertens' theorems*](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/), 2013.
