// cellsx -- exact-certified enumeration of minimal covering chains (OPUS_ADVANCE2, 2026-12-11).
// Claim decided: is there z with 1 <= z_1 <= ... <= z_d <= R and F_1(z) < delta = p/q ?
// Search in f64; every prune is certified by an exact negative cycle (BigInt products). A prune that cannot be certified
// is not taken (the branch is explored), so "found = 0" with "uncertified = 0" is an exact statement (given the
// minimal-chain lemma of OPUS_ADVANCE2 section 2). "found > 0" reports f64-feasible complete chains (re-verify exactly).
use num_bigint::BigInt;
use std::env;
fn ga(k: &str, d: &str) -> String { for a in env::args() { if let Some(v) = a.strip_prefix(&format!("{}=", k)) { return v.to_string(); } } d.to_string() }

#[derive(Clone, Copy)]
struct E { a: usize, b: usize, w: f64, num: i64, den: i64, strict: bool } // u_b <= u_a * num/den  (w_b - w_a <= ln(num/den))

struct S { d: usize, p: i64, q: i64, maxlap: i64, nodes: u64, found: u64, cap: u64, depthmax: usize, printed: usize,
           stop: bool, certified: u64, uncertified: u64 }

fn mk(a: usize, b: usize, num: i64, den: i64, strict: bool) -> E { E { a, b, w: (num as f64 / den as f64).ln(), num, den, strict } }

// f64 Bellman-Ford from potential p; Ok if no negative cycle; Err(Some(cycle edges)) / Err(None) if cycle not extracted
fn bf(es: &[E], n: usize, p: &mut Vec<f64>) -> Result<(), Option<Vec<usize>>> {
    let mut pred = vec![usize::MAX; n]; let mut last = usize::MAX;
    for it in 0..=n { let mut ch = false;
        for (i, e) in es.iter().enumerate() { if p[e.a] + e.w < p[e.b] - 1e-12 { p[e.b] = p[e.a] + e.w; pred[e.b] = i; ch = true; last = e.b; } }
        if !ch { return Ok(()); } if it == n { break; } }
    let mut v = last; for _ in 0..n { if pred[v] == usize::MAX { return Err(None); } v = es[pred[v]].a; }
    let st = v; let mut cyc = vec![];
    loop { if pred[v] == usize::MAX { return Err(None); } let i = pred[v]; cyc.push(i); v = es[i].a; if v == st { break; } if cyc.len() > n + 1 { return Err(None); } }
    Err(Some(cyc))
}
fn exact_infeasible(es: &[E], cyc: &[usize]) -> bool {
    let mut pn = BigInt::from(1); let mut pd = BigInt::from(1); let mut strict = false;
    for &i in cyc { pn *= es[i].num; pd *= es[i].den; strict |= es[i].strict; }
    pn < pd || (pn == pd && strict)
}
// feasibility with certified pruning: returns true = explore (feasible or not certified)
fn feas(st: &mut S, es: &[E], n: usize, p: &mut Vec<f64>) -> bool {
    match bf(es, n, p) { Ok(()) => true,
        Err(Some(c)) => { if exact_infeasible(es, &c) { st.certified += 1; false } else { st.uncertified += 1; true } }
        Err(None) => { st.uncertified += 1; true } }
}

fn dfs(st: &mut S, chain: &mut Vec<(usize, i64)>, es: &mut Vec<E>, pot: &Vec<f64>) {
    st.nodes += 1; if std::env::var("DUMP").is_ok() { eprintln!("N {:?}", chain); } if st.nodes > st.cap { return; }
    if chain.len() > st.depthmax { st.depthmax = chain.len(); }
    let n = st.d + 1; let (p, q) = (st.p, st.q);
    let (ks, ms) = *chain.last().unwrap();
    let mut ec = es.clone();
    // closing: (ms+δ)u_ks > 1-δ : u_0 < u_ks (ms q + p)/(q - p)   strict
    ec.push(mk(ks, 0, ms * q + p, q - p, true));
    if chain.len() >= 2 { let (kp, mp) = chain[chain.len() - 2]; ec.push(mk(0, kp, q - p, mp * q + p, false)); } // right(a_{L-1}) <= 1-δ
    let mut pc = pot.clone();
    if feas(st, &ec, n, &mut pc) {
        st.found += 1;
        if st.printed < 5 { st.printed += 1; println!("FOUND chain {:?}", chain); }
        if st.stop { st.cap = 0; }
        return;
    }
    let base_len = es.len();
    es.push(mk(0, ks, q - p, ms * q + p, false)); // R_s <= 1-δ
    let (kp, mp) = if chain.len() >= 2 { chain[chain.len() - 2] } else { (0, 0) };
    for k in 1..=st.d { for m in 1..=st.maxlap {
        if chain.contains(&(k, m)) { continue; }
        let l2 = es.len();
        es.push(mk(ks, k, ms * q + p, m * q - p, true));   // link: (m-δ)u_k < (ms+δ)u_ks
        es.push(mk(k, ks, m * q + p, ms * q + p, true));   // right ends increase
        es.push(mk(k, kp, m * q - p, mp * q + p, false));  // minimality: left(new) >= right(a_{s-1})
        let mut pk = pot.clone();
        if feas(st, es, n, &mut pk) { chain.push((k, m)); dfs(st, chain, es, &pk); chain.pop(); }
        es.truncate(l2);
        if st.nodes > st.cap { es.truncate(base_len); return; }
    } }
    es.truncate(base_len);
}

fn main() {
    let d: usize = ga("d", "4").parse().unwrap();
    let p: i64 = ga("p", "1626").parse().unwrap(); let q: i64 = ga("q", "10000").parse().unwrap();
    let rn: i64 = ga("Rn", "48").parse().unwrap(); let rd: i64 = ga("Rd", "5").parse().unwrap();
    let cap: u64 = ga("cap", "4000000000").parse().unwrap();
    let k1: usize = ga("k1", "0").parse().unwrap(); // optional: only first arcs of runner k1 (for splitting); 0 = all
    // laps: arcs meeting [δ,1-δ] need (m-δ)/z < 1-δ with z <= R: m < (1-δ)R + δ
    let maxlap = (((q - p) as f64 * rn as f64 / rd as f64 + p as f64) / q as f64).ceil() as i64 + 1;
    let mut st = S { d, p, q, maxlap, nodes: 0, found: 0, cap, depthmax: 0, printed: 0, stop: ga("stop", "0") == "1", certified: 0, uncertified: 0 };
    let n = d + 1;
    let mut base: Vec<E> = vec![mk(0, 1, 1, 1, false)];            // u_1 <= u_0 = 1
    for k in 1..d { base.push(mk(k, k + 1, 1, 1, false)); }          // u_{k+1} <= u_k  (z sorted)
    base.push(mk(d, 0, rn, rd, false));                              // u_0 <= R u_d  (z_d <= R)
    for k in 1..=d { if k1 != 0 && k != k1 { continue; } for m in 1..=maxlap {
        let mut es = base.clone(); es.push(mk(0, k, p, m * q - p, true)); // first arc contains δ: (m-δ)u_k < δ
        let mut p0 = vec![0.0f64; n];
        if feas(&mut st, &es, n, &mut p0) { let mut ch = vec![(k, m)]; dfs(&mut st, &mut ch, &mut es, &p0); }
    } }
    println!("d={} delta={}/{} R={}/{} maxlap={} nodes={} found={} certified_prunes={} uncertified={} maxdepth={} capped={}",
             d, p, q, rn, rd, maxlap, st.nodes, st.found, st.certified, st.uncertified, st.depthmax, st.nodes > st.cap);
}
