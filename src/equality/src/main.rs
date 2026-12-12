// Exact evaluation of F_1(z) = sup_{t in [0,1]} min( ||t||, min_i ||t z_i|| ), z_i = p_i / D rational.
// Fractions on i128 with overflow-checked arithmetic (a panic = overflow, never a silent wrong value).
// Method: g = min of piecewise-linear functions; between consecutive kinks (t z_i in (1/2)Z, t in {0,1/2,1})
// each ||t z_i|| is a line s*(z_i t - r); max of a min of lines on an interval is at an endpoint or at a
// pairwise crossing inside the interval. All candidates are enumerated and g is evaluated exactly at each.
use std::cmp::Ordering;
fn gcd(a: i128, b: i128) -> i128 { let (mut a, mut b) = (a.abs(), b.abs()); while b != 0 { let t = a % b; a = b; b = t; } a }
#[derive(Clone, Copy, Debug)]
struct Q { n: i128, d: i128 } // d > 0, reduced
fn q(n: i128, d: i128) -> Q { assert!(d != 0); let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q { n: s * n / g, d: s * d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap().checked_add(b.n.checked_mul(a.d).unwrap()).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn neg(a: Q) -> Q { Q { n: -a.n, d: a.d } }
fn sub(a: Q, b: Q) -> Q { add(a, neg(b)) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn cmp(a: Q, b: Q) -> Ordering { a.n.checked_mul(b.d).unwrap().cmp(&b.n.checked_mul(a.d).unwrap()) }
fn fl(a: Q) -> i128 { a.n.div_euclid(a.d) }
fn nint(x: Q) -> Q { // ||x||
    let f = fl(x); let fr = sub(x, q(f, 1));
    if cmp(fr, q(1, 2)) == Ordering::Greater { sub(q(1, 1), fr) } else { fr }
}
fn g(t: Q, z: &[Q]) -> Q { let mut m = nint(t); for &zi in z { let v = nint(mul(t, zi)); if cmp(v, m) == Ordering::Less { m = v; } } m }
fn f1(z: &[Q]) -> (Q, Vec<Q>) {
    // all speeds incl. unit runner 1
    let mut sp: Vec<Q> = vec![q(1, 1)]; sp.extend_from_slice(z);
    let mut kinks: Vec<Q> = vec![q(0, 1), q(1, 1)];
    for &s in &sp { let mut m = 1i128; loop { let t = div(q(m, 2), s); if cmp(t, q(1, 1)) == Ordering::Greater { break; } kinks.push(t); m += 1; } }
    kinks.sort_by(|a, b| cmp(*a, *b)); kinks.dedup_by(|a, b| cmp(*a, *b) == Ordering::Equal);
    let mut best = q(0, 1); let mut arg: Vec<Q> = vec![];
    let mut consider = |t: Q, best: &mut Q, arg: &mut Vec<Q>| { let v = g(t, &sp[1..]).clone(); let v = { let a = nint(t); if cmp(a, v) == Ordering::Less { a } else { v } };
        match cmp(v, *best) { Ordering::Greater => { *best = v; arg.clear(); arg.push(t); } Ordering::Equal => { if !arg.iter().any(|x| cmp(*x, t) == Ordering::Equal) { arg.push(t); } } _ => {} } };
    for w in kinks.windows(2) {
        let (a, b) = (w[0], w[1]); consider(a, &mut best, &mut arg); consider(b, &mut best, &mut arg);
        let mid = div(add(a, b), q(2, 1));
        // line for each speed on this interval: value = sg*(s t - r)
        let lines: Vec<(Q, Q)> = sp.iter().map(|&s| { let x = mul(mid, s); let r = fl(add(x, q(1, 2))); let sg = if cmp(x, q(r, 1)) == Ordering::Less { -1 } else { 1 };
            (mul(q(sg, 1), s), mul(q(-sg, 1), q(r, 1))) }).collect();
        for i in 0..lines.len() { for j in (i + 1)..lines.len() {
            let (a1, b1) = lines[i]; let (a2, b2) = lines[j];
            if cmp(a1, a2) == Ordering::Equal { continue; }
            let t = div(sub(b2, b1), sub(a1, a2));
            if cmp(t, a) == Ordering::Greater && cmp(t, b) == Ordering::Less { consider(t, &mut best, &mut arg); }
        } }
    }
    (best, arg)
}
fn show(a: Q) -> String { format!("{}/{} (~{:.12})", a.n, a.d, a.n as f64 / a.d as f64) }
fn main() {
    let d: i128 = 100000;
    let p: Vec<i128> = vec![642780, 803475, 514224, 369499, 283329, 462079];
    let z: Vec<Q> = p.iter().map(|&x| q(x, d)).collect();
    println!("POINT (Lean CoveringEffective.p6 / 100000): z = {:?}", p.iter().map(|&x| format!("{}/100000", x)).collect::<Vec<_>>());
    let (v, arg) = f1(&z);
    println!("EXACT F_1(z) = {}   equals 1/9: {}", show(v), cmp(v, q(1, 9)) == Ordering::Equal);
    println!("argmax times t (exact): {}", arg.iter().map(|&t| show(t)).collect::<Vec<_>>().join("  "));
    let t0 = q(40000, 289251); println!("g(40000/289251) = {}", show(g(t0, &z)));
    // neighbours: every coordinate shifted by -k..k in last place at scale 1e5 (one coordinate at a time) and
    // a joint shift; report min value over all neighbours (the theorem asserts every value >= 1/9).
    let mut minv = q(1, 1); let mut cnt = 0; let mut nbelow = 0;
    for i in 0..6 { for k in [-3i128, -2, -1, 1, 2, 3] {
        let mut zz = z.clone(); zz[i] = q(p[i] + k, d); let (w, _) = f1(&zz); cnt += 1;
        if cmp(w, q(1, 9)) == Ordering::Less { nbelow += 1; println!("BELOW 1/9: coord {} shift {}: {}", i, k, show(w)); }
        if cmp(w, minv) == Ordering::Less { minv = w; }
    } }
    // finer: shifts of 1/10^7 (scale 1e7) in one coordinate
    for i in 0..6 { for k in [-50i128, -5, -1, 1, 5, 50] {
        let mut zz = z.clone(); zz[i] = q(p[i] * 100 + k, 10_000_000); let (w, _) = f1(&zz); cnt += 1;
        if cmp(w, q(1, 9)) == Ordering::Less { nbelow += 1; println!("BELOW 1/9: coord {} fine shift {}: {}", i, k, show(w)); }
        if cmp(w, minv) == Ordering::Less { minv = w; }
    } }
    println!("neighbours evaluated: {}, below 1/9: {}, min value: {}", cnt, nbelow, show(minv));
}
