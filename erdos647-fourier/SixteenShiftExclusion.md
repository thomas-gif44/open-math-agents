## Exhaustive test through 223 billion parameters

Every n=7,219,812,600+21,416,915,520t with 0≤t<223,000,000,000 fails at least one shift k≤16. The largest n in this finite exclusion is 4,775,972,160,945,802,897,080. The previous result covers the first 23 billion parameters by shift 15. In the remaining 200 billion, no parameter passed all thirteen necessary cofactor tests at shifts 1,2,3,4,5,6,8,9,10,12,14,15,16.

The search partitioned t modulo 29·31·37·41. Each prime p from 29 through 899 excludes n≡k (mod p) for the thirteen selected shifts because the required prime cofactor exceeds p and its removed divisor has only primes ≤23. In each retained progression, the excluded residues for the other primes were marked in the progression parameter. Survivors underwent the nine earlier tests and the primality requirements at shifts 12,14,15,16, with the exponent checks at 5,9,10 retained. GMP's compositeness screen left zero survivors. For an exclusion with this outcome, only the fact that a genuine prime always passes the screen is needed. The numerical search alone is restricted to the stated residue and interval.

This standalone JavaScript rechecks the interval in contiguous billion-parameter segments. It uses a different wheel and prime cutoff from the completed C++ scan.

```javascript
// Run with Node.js. The twelve-base primality theorem applies below psi12.
const psi12 = 318665857834031151167461n;
const bases = [2n, 3n, 5n, 7n, 11n, 13n, 17n, 19n, 23n, 29n, 31n, 37n];
function check(ok) { if (!ok) throw new Error("Invalid certificate"); }

function modPower(a, exponent, modulus) {
  let result = 1n;
  while (exponent > 0n) {
    if (exponent & 1n) result = result*a % modulus;
    a = a*a % modulus;
    exponent >>= 1n;
  }
  return result;
}
function primeByTwelveBases(m) {
  if (m < 2n) return false;
  for (const p of bases) if (m % p === 0n) return m === p;
  let d = m-1n, s = 0;
  while ((d & 1n) === 0n) { d >>= 1n; s++; }
  for (const p of bases) {
    let v = modPower(p, d, m);
    if (v === 1n || v === m-1n) continue;
    let reachedMinusOne = false;
    for (let j=1; j<s; j++) {
      v = v*v % m;
      if (v === m-1n) { reachedMinusOne = true; break; }
    }
    if (!reachedMinusOne) return false;
  }
  return true;
}

function scanProgression(begin, end, requireShift12=false) {
  const W=21416915520, A=7219812600, limit=3500;
  check(BigInt(A)+BigInt(W)*BigInt(end)<psi12);
  const shifts=[1,2,3,4,5,6,8,9,10];
  const fixed=[[1,1],[2,2],[3,3],[4,4],[6,6],[8,16]];
  if (requireShift12) { shifts.push(12,14,15,16); fixed.push([12,12],[14,238],[15,345],[16,152]); }

  // Split the search by t modulo 29*31*37, then sieve each residue separately.
  const period=29*31*37;
  const excluded=new Uint8Array(period);
  const composite=new Uint8Array(limit+1);
  const rows=[];
  for (let p=2; p<=limit; p++) {
    if (composite[p]) continue;
    for (let j=p*p; j<=limit; j+=p) composite[j]=1;
    if (p<=23) continue;
    const roots=[];
    for (let t=0; t<p; t++) {
      if (shifts.includes((A%p+(W%p)*t)%p)) roots.push(t);
    }
    if (period%p===0) {
      for (const root of roots) for (let j=root; j<period; j+=p) excluded[j]=1;
    } else {
      let inverse=1;
      while ((period*inverse)%p!==1) inverse++;
      rows.push([p,inverse,roots.map(root=>root*inverse%p)]);
    }
  }
  function primeAfterRemoving(m,p,maxExponent) {
    let e=0;
    while (m%p===0n) { m/=p; e++; }
    return e<=maxExponent && primeByTwelveBases(m);
  }
  const flags=new Uint8Array(Math.ceil((end-begin)/period)+1);
  const survivors=[];
  for (let residue=0; residue<period; residue++) {
    if (excluded[residue]) continue;
    const low=Math.ceil((begin-residue)/period);
    const high=Math.ceil((end-residue)/period);
    const size=high-low;
    if (size<=0) continue;
    flags.fill(0,0,size);
    for (const [p,inverse,roots] of rows) {
      const offset=(residue*inverse+low)%p;
      for (const root of roots) {
        let first=root-offset;
        if (first<0) first+=p;
        for (let j=first; j<size; j+=p) flags[j]=1;
      }
    }
    for (let j=0; j<size; j++) {
      if (flags[j]) continue;
      const t=residue+period*(low+j);
      const n=BigInt(A)+BigInt(W)*BigInt(t);
      if (!fixed.every(([k,d])=>primeByTwelveBases((n-BigInt(k))/BigInt(d)))) continue;
      if (!primeAfterRemoving(n-5n,5n,2)) continue;
      if (!primeAfterRemoving(n-9n,3n,4)) continue;
      if (!primeAfterRemoving((n-10n)/2n,5n,2)) continue;
      survivors.push(t);
    }
  }
  return survivors.sort((u,v)=>u-v);
}


for (let lo=23000000000; lo<223000000000; lo+=1000000000) {
  check(scanProgression(lo,lo+1000000000,true).length===0);
}
```
