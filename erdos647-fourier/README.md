# Erdős #647: a two-scale obstruction and a Fourier estimate

**Research note, 1 December 2026.** Erdős and Selfridge ask whether there exists an integer $n>24$ for which $\tau(n-k)\le k+2$ for every $1\le k<n$. Here $\tau$ counts positive divisors. The results below leave that existence question open. [Problem statement](https://lefttosolve.com/p/Erdos647.erdos_647)

## An integer that separates the two prime ranges

For $m\ge1$, let $s(m)$ be its largest divisor supported on primes $p\le353$, with complete prime-power multiplicities, and set $r(m)=m/s(m)$. Take

$$
N=10\,105\,358\,643\,518\,998\,499\,640.
$$

At **every** shift $1\le k<N$, both $\tau(s(N-k))\le k+2$ and $\tau(r(N-k))\le k+2$. The first seven full divisor counts are $2,4,4,6,4,8,8$. The first failure is at shift 8, where

$$
N-8=2^4\cdot223\cdot2\,832\,219\,350\,762\,051\,149.
$$

The last factor is prime. The small-prime part has 10 divisors and the large-prime part has 2. Since the parts are coprime, the full count is $10\cdot2=20>10$. Thus even simultaneous, pointwise control of these two divisor counts at **every** shift leaves an actual counterexample to their proposed implication. An argument combining the two bounds must account for how often the two parts are large **at the same shift**.

The example was deliberately sought inside the progression below, where shift 30 is guaranteed to fail. At $N$ itself the exact factorization gives 128 divisors at that shift. The example tests a proposed method for ruling out endpoints. The existence question for #647 remains open.

### How all shifts were certified

- For primes at most 353, sieve the 730,000 shifted integers by prime powers. At a multiple of $p^e$, replace the current local factor $e$ by $e+1$. For every later shift the global bound $\tau(m)^5\le29^5m$ suffices because $29^5N<730000^5$. To check the bound, maximize $(e+1)^5/p^e$ for each prime below 32 using consecutive ratios. For larger primes the maximum is 1. The product of the small-prime maxima is $16780370116608000/955049953<29^5$.
- For primes above 353, $354^9>N$ limits every large-prime part to eight prime factors counted with multiplicity. Its divisor count is at most 256. This proves every budget for $k\ge254$. For $k\le253$ the verifier uses exact certified factorizations through shift 30 and trial division through 100,000 thereafter. Each unremoved prime factor costs at least 100,001 in the remaining product, giving a rigorous upper bound on its divisor count.
- Every prime in the supplied factorizations is certified. The checker uses trial division below one million and recursively verifies full factorizations of $p-1$ and Lucas primality witnesses above that threshold.

## An infinite progression excluded at shift 30

Let

$$
n(t)=453\,745\,992\,019\,320+2\,821\,742\,870\,506\,560\,t,\qquad t=0,1,\ldots .
$$

Every term lies in the class $n=2520(1287+46189j)$. More precisely, it is of the form $701620920+931170240s$ with $s=7+23(21186+131753t)$. The example above occurs at $t=3\,581\,247$.

For every term, $d=30\cdot359\cdot367=3\,952\,590$ divides $n(t)-30$, and $n(t)-30>d$. The five distinct primes $2,3,5,359,367$ give $d$ exactly 32 divisors. All 32 divide $n(t)-30$, and $n(t)-30$ is one further divisor. This exceeds the shift-30 budget of 32. The exclusion covers this subprogression of the residue class.

[ShiftThirty.lean](ShiftThirty.lean) proves the quantified exclusion and both progression identities. It was checked locally with Lean 4.33.1 and Mathlib. The axiom report for the exclusion lists only `propext`, `Classical.choice`, and `Quot.sound`.

## What harmonic analysis yields

[Fourier.md](Fourier.md) derives a two-sided asymptotic for the number of endpoints missed by a growing band of primes. With $H$ consecutive terms in a progression, $K=\lfloor\log H\rfloor$, and $K^2<p\le\exp(\sqrt{\log H}/1000)$, a hit requires the distinct primes in the band dividing $n-k$ to generate at least $k+3$ squarefree divisors for some $k\le K$. If the step is invertible at the band primes, the proportion with **zero** hits is

$$
\exp\left(-(1+o(1))\frac{\sqrt{\log H}}{2000\log\log H}\right).
$$

The proof uses Fourier inversion to transfer joint threshold events from a full residue period to any interval of progression indices. Its lower bound applies even on the explicitly excluded progression above. Thus the omissions of this particular test persist on arbitrarily long intervals. The asymptotic has a written proof. The Lean file covers the progression. The note compares the asymptotic with Kenny Choi's stronger proposed one-sided estimate for the original candidate set. [Choi's research release](https://github.com/debussie/erdos647-small-values)

## Reproduction

Run the verifier from this directory with Python 3.10 or later.

```sh
python verify.py
```

It checks the 23-digit endpoint and both all-shift bounds using [certificates.json](certificates.json). As a small exact check on the Fourier argument, the verifier compares two computations of the entire occupancy distribution over 46,189 residues. They report 44,862 residues escaping the chosen finite test.

With a Lean 4.33.1 Mathlib project, the separate formal result can be checked with `lake env lean /path/to/ShiftThirty.lean`.
