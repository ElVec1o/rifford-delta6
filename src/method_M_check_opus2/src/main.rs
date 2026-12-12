// chk2: independent T2 re-implementation of the minimal-chain enumeration (method M of OPUS_ADVANCE2).
// Written without reading opus2/cellsx/src/main.rs.
//
// Question decided: is there z with 1 <= z_1 <= ... <= z_d <= R and F_1(z) < theta ?
// theta is either a rational p/q, or the unique root of an integer polynomial M in a rational bracket.
// Variables u_k = 1/z_k, w_k = ln u_k, u_0 = 1. Arc (k,m) = ((m-th)u_k, (m+th)u_k).
// Every constraint: u_b * den(theta) <= / < u_a * num(theta), i.e. edge a->b of weight ln(num/den).
// Factors are c + s*theta (c integer >= 0, s in {-1,0,1}), all positive for 0 < theta < 1/2.
// Exploration: f64 Bellman-Ford. A branch is cut ONLY if an exact certificate holds for the cycle found:
//   prod num(theta) < prod den(theta), or = with a strict edge. For algebraic theta: either a rigorous
//   worst-endpoint product test over a rational bracket of theta, or (M divides Q = prod num - prod den, i.e.
//   Q(theta) = 0) together with a strict edge, else a finer bracket.
// A closing test that f64 calls infeasible but that is not certified is counted as a possible FOUND.
use num_bigint::BigInt;
use num_traits::{One, Signed, Zero};
use std::env;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
struct Fac { c: i64, s: i64 }
#[derive(Clone, Copy, Debug)]
struct Edge { a: usize, b: usize, num: Fac, den: Fac, strict: bool, w: f64 }

struct Bracket { d: BigInt, lo: BigInt, hi: BigInt } // lo/d <= theta <= hi/d

struct Ctx {
    d: usize, r: i64, th: f64,
    arcs: Vec<(usize, i64)>,
    rational: bool,
    poly: Vec<BigInt>,          // M, low -> high (algebraic mode)
    coarse: Bracket, fine: Option<Bracket>,
    nodes: u64, found: u64, cert: u64, uncert: u64, close_uncert: u64, zero_cert: u64, fine_used: u64,
    maxdepth: usize, stop_first: bool, compat: bool, compat_nodes: u64, stop: bool,
    chain: Vec<(usize, i64)>, used_last: Vec<i64>,
    first_found: Option<Vec<(usize, i64)>>,
    zero_examples: Vec<String>,
}

thread_local! { static NOEPS: bool = env::var("COMPAT").map(|v| v == "1").unwrap_or(false); }
fn fval(f: Fac, th: f64) -> f64 { f.c as f64 + f.s as f64 * th }

fn mk(a: usize, b: usize, num: Fac, den: Fac, strict: bool, th: f64) -> Edge {
    let mut w = (fval(num, th) / fval(den, th)).ln();
    if strict && !NOEPS.with(|x| *x) { w -= 1e-9; }
    Edge { a, b, num, den, strict, w }
}

// Bellman-Ford from potential p (warm start). Returns Ok(potential) or Err(cycle edge indices).
fn bf(n: usize, edges: &[Edge], p0: &[f64]) -> Result<Vec<f64>, Vec<usize>> {
    let mut dist = p0.to_vec();
    let mut pred = vec![usize::MAX; n];
    let mut last = usize::MAX;
    for _round in 0..=n {
        last = usize::MAX;
        for (i, e) in edges.iter().enumerate() {
            let nd = dist[e.a] + e.w;
            if nd < dist[e.b] - 1e-12 { dist[e.b] = nd; pred[e.b] = i; last = e.b; }
        }
        if last == usize::MAX { return Ok(dist); }
    }
    // negative cycle: walk back n times
    let mut v = last;
    for _ in 0..n { if pred[v] == usize::MAX { return Err(vec![]); } v = edges[pred[v]].a; }
    let start = v; let mut cyc = vec![];
    loop {
        if pred[v] == usize::MAX { return Err(vec![]); }
        let i = pred[v]; cyc.push(i); v = edges[i].a;
        if v == start { break; }
        if cyc.len() > n + 1 { return Err(vec![]); }
    }
    // validate closure: edges chain head-to-tail and return to start
    for j in 0..cyc.len() { let nx = cyc[(j + 1) % cyc.len()]; if edges[cyc[j]].a != edges[nx].b { return Err(vec![]); } }
    Err(cyc)
}

fn eval_scaled(f: Fac, br: &Bracket, hi: bool) -> BigInt {
    let e = if hi { &br.hi } else { &br.lo };
    BigInt::from(f.c) * &br.d + BigInt::from(f.s) * e
}

fn polmul_lin(p: &[BigInt], f: Fac) -> Vec<BigInt> {
    let mut r = vec![BigInt::zero(); p.len() + 1];
    for (i, c) in p.iter().enumerate() { r[i] += c * f.c; r[i + 1] += c * f.s; }
    r
}
fn trim(p: &mut Vec<BigInt>) { while p.len() > 1 && p.last().unwrap().is_zero() { p.pop(); } }
fn divides(m: &[BigInt], q: &[BigInt]) -> bool {
    let mut r = q.to_vec(); trim(&mut r);
    if r.len() == 1 && r[0].is_zero() { return true; }
    let dm = m.len() - 1; let lm = m[dm].clone();
    while r.len() - 1 >= dm && !(r.len() == 1 && r[0].is_zero()) {
        let dr = r.len() - 1; let lr = r[dr].clone(); let sh = dr - dm;
        for x in r.iter_mut() { *x *= &lm; }
        for i in 0..=dm { let t = &lr * &m[i]; r[i + sh] -= t; }
        trim(&mut r);
        if r.len() - 1 < dm { break; }
        if r.len() == 1 && r[0].is_zero() { break; }
    }
    r.iter().all(|x| x.is_zero())
}

// worst-endpoint test: returns Some(true) if W < 0 on whole bracket, Some(false)... we only need "certified negative".
fn neg_on_bracket(cyc: &[Edge], br: &Bracket) -> bool {
    let mut pn = BigInt::one(); let mut pd = BigInt::one();
    for e in cyc {
        // num maximal: s=+1 at hi, s=-1 at lo ; den minimal: s=+1 at lo, s=-1 at hi
        pn *= eval_scaled(e.num, br, e.num.s > 0);
        pd *= eval_scaled(e.den, br, e.den.s < 0);
    }
    pn < pd
}

impl Ctx {
    fn certify(&mut self, cyc: &[Edge]) -> bool {
        if cyc.is_empty() { return false; }
        let strict = cyc.iter().any(|e| e.strict);
        if self.rational {
            let mut pn = BigInt::one(); let mut pd = BigInt::one();
            for e in cyc { pn *= eval_scaled(e.num, &self.coarse, false); pd *= eval_scaled(e.den, &self.coarse, false); }
            return pn < pd || (pn == pd && strict);
        }
        if neg_on_bracket(cyc, &self.coarse) { return true; }
        // Q = prod num - prod den
        let mut a = vec![BigInt::one()]; let mut b = vec![BigInt::one()];
        for e in cyc { a = polmul_lin(&a, e.num); b = polmul_lin(&b, e.den); }
        let n = a.len().max(b.len()); a.resize(n, BigInt::zero()); b.resize(n, BigInt::zero());
        let q: Vec<BigInt> = a.iter().zip(b.iter()).map(|(x, y)| x - y).collect();
        if divides(&self.poly, &q) {
            if strict {
                self.zero_cert += 1;
                if self.zero_examples.len() < 6 {
                    let s: Vec<String> = cyc.iter().map(|e| format!("{}->{}[({}{:+}t)/({}{:+}t){}]", e.a, e.b, e.num.c, e.num.s, e.den.c, e.den.s, if e.strict {"<"} else {"<="})).collect();
                    self.zero_examples.push(s.join(" "));
                }
                return true;
            }
            return false;
        }
        if self.fine.is_none() { self.fine = Some(make_bracket(&self.poly, &self.coarse, 2000)); }
        self.fine_used += 1;
        neg_on_bracket(cyc, self.fine.as_ref().unwrap())
    }

    // try adding edges; returns Some(potential) if (treated as) feasible, None if certified infeasible.
    // `uncertified` flag set if f64 found a cycle it could not certify.
    fn feasible(&mut self, edges: &[Edge], p: &[f64]) -> (bool, Option<Vec<f64>>, bool) {
        match bf(self.d + 1, edges, p) {
            Ok(pot) => (true, Some(pot), false),
            Err(cyc) => {
                let ce: Vec<Edge> = cyc.iter().map(|&i| edges[i]).collect();
                if self.certify(&ce) { (false, None, false) } else { (true, None, true) }
            }
        }
    }

    fn node(&mut self, edges: &mut Vec<Edge>, pot: &[f64]) {
        if self.stop { return; }
        self.nodes += 1;
        let s = self.chain.len();
        if s > self.maxdepth { self.maxdepth = s; }
        let th = self.th;
        let prev = if s == 0 { (0usize, 0i64) } else { self.chain[s - 1] };
        let prev2 = if s == 0 { None } else if s == 1 { Some((0usize, 0i64)) } else { Some(self.chain[s - 2]) };
        let narcs = self.arcs.len();
        // closing
        for ai in 0..narcs {
            let (k, m) = self.arcs[ai];
            if m <= self.used_last[k] { continue; }
            let base = edges.len();
            self.push_common(edges, prev, prev2, (k, m), th);
            edges.push(mk(k, 0, Fac { c: m, s: 1 }, Fac { c: 1, s: -1 }, true, th));
            let (ok, _p, unc) = self.feasible(edges, pot);
            edges.truncate(base);
            if ok {
                if unc { self.close_uncert += 1; }
                self.found += 1;
                if self.first_found.is_none() { let mut c = self.chain.clone(); c.push((k, m)); self.first_found = Some(c); }
                if self.stop_first { self.stop = true; return; }
            } else { self.cert += 1; }
        }
        // children
        for ai in 0..narcs {
            if self.stop { return; }
            let (k, m) = self.arcs[ai];
            if m <= self.used_last[k] { continue; }
            let base = edges.len();
            self.push_common(edges, prev, prev2, (k, m), th);
            if self.compat {
                // count prefixes as a node-per-accepted-arc enumerator without (iii) on the new arc would
                let (ok0, _, _) = self.feasible(edges, pot);
                if !ok0 { self.cert += 1; edges.truncate(base); continue; }
                self.compat_nodes += 1;
                if env::var("DUMP").is_ok() { let mut c = self.chain.clone(); c.push((k, m)); eprintln!("N {:?}", c); }
            }
            edges.push(mk(0, k, Fac { c: 1, s: -1 }, Fac { c: m, s: 1 }, false, th));
            let (ok, p, unc) = self.feasible(edges, pot);
            if ok {
                if unc { self.uncert += 1; }
                let np = p.unwrap_or_else(|| vec![0.0; self.d + 1]);
                let old = self.used_last[k]; self.used_last[k] = m; self.chain.push((k, m));
                self.node(edges, &np);
                self.chain.pop(); self.used_last[k] = old;
            } else { self.cert += 1; }
            edges.truncate(base);
        }
    }

    fn push_common(&self, edges: &mut Vec<Edge>, prev: (usize, i64), prev2: Option<(usize, i64)>, x: (usize, i64), th: f64) {
        let (k, m) = x; let (kp, mp) = prev;
        // link: u_k (m - t) < u_kp (mp + t)
        edges.push(mk(kp, k, Fac { c: mp, s: 1 }, Fac { c: m, s: -1 }, true, th));
        // right ends increasing: u_kp (mp + t) < u_k (m + t)
        if !(self.compat && kp == 0)  { edges.push(mk(k, kp, Fac { c: m, s: 1 }, Fac { c: mp, s: 1 }, true, th)); }
        // separation: left(x) >= right(prev2)
        if let Some((kq, mq)) = prev2 { edges.push(mk(k, kq, Fac { c: m, s: -1 }, Fac { c: mq, s: 1 }, false, th)); }
    }
}

fn mpoly_sign(m: &[BigInt], num: &BigInt, den: &BigInt) -> i32 {
    // sign of den^deg * M(num/den)
    let deg = m.len() - 1; let mut acc = BigInt::zero();
    for (i, c) in m.iter().enumerate() { acc += c * num.pow(i as u32) * den.pow((deg - i) as u32); }
    if acc.is_positive() { 1 } else if acc.is_negative() { -1 } else { 0 }
}

// bisect the bracket `b` (sign change of M) `steps` times
fn make_bracket(m: &[BigInt], b: &Bracket, steps: u32) -> Bracket {
    let mut d = b.d.clone(); let mut lo = b.lo.clone(); let mut hi = b.hi.clone();
    let slo = mpoly_sign(m, &lo, &d);
    assert!(slo != 0 && slo == -mpoly_sign(m, &hi, &d), "no sign change");
    for _ in 0..steps {
        d *= 2; lo *= 2; hi *= 2; let mid = (&lo + &hi) / 2;
        let sm = mpoly_sign(m, &mid, &d);
        assert!(sm != 0);
        if sm == slo { lo = mid } else { hi = mid }
    }
    Bracket { d, lo, hi }
}

fn main() {
    // usage: chk2 d R stop(0/1) rat P Q   |   chk2 d R stop alg LO HI DEN c0 c1 ... (M = sum c_i x^i)
    let a: Vec<String> = env::args().collect();
    let d: usize = a[1].parse().unwrap(); let (r, rd): (i64, i64) = match a[2].split_once('/') { Some((x, y)) => (x.parse().unwrap(), y.parse().unwrap()), None => (a[2].parse().unwrap(), 1) };
    let stop_first = a[3] == "1";
    let (rational, poly, coarse, th);
    if a[4] == "rat" {
        let p: BigInt = a[5].parse().unwrap(); let q: BigInt = a[6].parse().unwrap();
        th = a[5].parse::<f64>().unwrap() / a[6].parse::<f64>().unwrap();
        rational = true; poly = vec![]; coarse = Bracket { d: q, lo: p.clone(), hi: p };
    } else {
        let lo: BigInt = a[5].parse().unwrap(); let hi: BigInt = a[6].parse().unwrap(); let den: BigInt = a[7].parse().unwrap();
        let m: Vec<BigInt> = a[8..].iter().map(|s| s.parse().unwrap()).collect();
        let b0 = Bracket { d: den, lo, hi };
        let b = make_bracket(&m, &b0, 40);
        // f64 value from bracket
        let mut tl = 0.0f64; {
            let s = format!("{}", (&b.lo * BigInt::from(10u64).pow(18)) / &b.d); tl = s.parse::<f64>().unwrap() / 1e18; }
        th = tl; rational = false; poly = m; coarse = b;
    }
    let mmax = ((1.0 - th) * r as f64 / rd as f64 + th).floor() as i64 + 1; // superset of arcs meeting the window
    let mut arcs = vec![];
    for k in 1..=d { for m in 1..=mmax { arcs.push((k, m)); } }
    let mut ctx = Ctx { d, r, th, arcs, rational, poly, coarse, fine: None, nodes: 0, found: 0, cert: 0, uncert: 0,
        close_uncert: 0, zero_cert: 0, fine_used: 0, maxdepth: 0, stop_first, compat: env::var("COMPAT").map(|v| v == "1").unwrap_or(false), compat_nodes: 0, stop: false, chain: vec![],
        used_last: vec![0; d + 1], first_found: None, zero_examples: vec![] };
    // base constraints: u_1 <= u_0; u_{k+1} <= u_k; u_0 <= R u_d
    let one = Fac { c: 1, s: 0 };
    let mut edges = vec![mk(0, 1, one, one, false, th)];
    for k in 1..d { edges.push(mk(k, k + 1, one, one, false, th)); }
    edges.push(mk(d, 0, Fac { c: r, s: 0 }, Fac { c: rd, s: 0 }, false, th));
    let pot = vec![0.0; d + 1];
    let pot = bf(d + 1, &edges, &pot).expect("base infeasible");
    ctx.node(&mut edges, &pot);
    println!("d={} R={} mode={} theta~{:.12} mmax={} nodes={} found={} certified_prunes={} uncertified_explored={} closing_uncertified={} zero_weight_certs={} fine_bracket_used={} maxdepth={} compat_nodes={}",
        d, ctx.r, if ctx.rational { "rat" } else { "alg" }, ctx.th, mmax, ctx.nodes, ctx.found, ctx.cert, ctx.uncert, ctx.close_uncert, ctx.zero_cert, ctx.fine_used, ctx.maxdepth, ctx.compat_nodes);
    if let Some(c) = &ctx.first_found { println!("first chain: {:?}", c); }
    for z in &ctx.zero_examples { println!("zero-at-theta cycle: {}", z); }
}
