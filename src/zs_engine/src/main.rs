// zs: MEASURED (f64) search for the slab-elimination statement Psi_W (Z1_SLAB.md, Lemma Z).
// Psi_W(R'): for every omega in [1,inf)^5 with max omega >= R', some s in W has ||s omega_i|| >= 1/9 (all i).
// W = union over k of [k+1/9, k+8/9] intersected with [lo, hi] (lo, hi given as integers over 9).
// mode "full": z_1 is a sixth variable in [A,B]; window = good(1) cap [z1/9, 8 z1/9] (the true V9a value on the slab).
// h = max over s in W of min_i ||s omega_i||; candidate s: window ends, tent peaks, rising/falling crossings.
use std::env;
fn dist(x: f64) -> f64 { let f = x - x.floor(); f.min(1.0 - f) }
struct Rng(u64);
impl Rng { fn next(&mut self) -> u64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; self.0 }
  fn u(&mut self) -> f64 { (self.next() >> 11) as f64 / (1u64 << 53) as f64 } }
fn g(w: &[f64], t: f64) -> f64 { let mut m = 1.0f64; for x in w { let d = dist(t * x); if d < m { m = d; } } m }
fn wins(lo: f64, hi: f64) -> Vec<(f64, f64)> {
  let mut v = vec![]; let k0 = lo.floor() as i64 - 1; let k1 = hi.ceil() as i64 + 1;
  for k in k0..=k1 { let a = (k as f64 + 1.0 / 9.0).max(lo); let b = (k as f64 + 8.0 / 9.0).min(hi); if b > a + 1e-12 { v.push((a, b)); } }
  v }
fn h(w: &[f64], ws: &[(f64, f64)]) -> (f64, f64) {
  let mut b = -1.0; let mut bt = 0.0;
  let mut try_t = |t: f64, b: &mut f64, bt: &mut f64| { let v = g(w, t); if v > *b { *b = v; *bt = t; } };
  for &(lo, hi) in ws {
    try_t(lo, &mut b, &mut bt); try_t(hi, &mut b, &mut bt);
    for i in 0..w.len() { let s0 = (2.0 * lo * w[i]).floor() as i64; let s1 = (2.0 * hi * w[i]).ceil() as i64;
      for s in s0..=s1 { let t = (s as f64 / 2.0) / w[i]; if t > lo && t < hi { try_t(t, &mut b, &mut bt); } } }
    for i in 0..w.len() { for l in (i + 1)..w.len() { let su = w[i] + w[l];
      let s0 = (lo * su).floor() as i64 - 1; let s1 = (hi * su).ceil() as i64 + 1;
      for s in s0..=s1 { let t = s as f64 / su; if t > lo && t < hi { try_t(t, &mut b, &mut bt); } }
      let df = (w[l] - w[i]).abs(); if df > 1e-12 { let s0 = (lo * df).floor() as i64 - 1; let s1 = (hi * df).ceil() as i64 + 1;
        for s in s0..=s1 { let t = s as f64 / df; if t > lo && t < hi { try_t(t, &mut b, &mut bt); } } }
    } }
  }
  (b, bt) }
fn frac(s: &str) -> f64 { if let Some(p) = s.find('/') { s[..p].parse::<f64>().unwrap() / s[p + 1..].parse::<f64>().unwrap() } else { s.parse().unwrap() } }
fn main() {
  let a: Vec<String> = env::args().collect();
  if a[1] == "eval" { let z: Vec<f64> = a[2..8].iter().map(|x| frac(x)).collect(); let w: Vec<f64> = z[1..].iter().map(|x| x / z[0]).collect();
    let lo9: f64 = if a.len() > 8 { frac(&a[8]) } else { z[0] }; let hi9: f64 = if a.len() > 9 { frac(&a[9]) } else { 8.0 * z[0] };
    let (v, t) = h(&w, &wins(lo9 / 9.0, hi9 / 9.0)); println!("eval z={:?} window [{}/9,{}/9]: h={:.6} t={:.5} lambda={:.5}", z, lo9, hi9, v, t, t / z[0]); return; }
  // zs A B R iters seed span lo9 hi9 [full]
  let za = frac(&a[1]); let zb = frac(&a[2]); let rr = frac(&a[3]); let iters: usize = a[4].parse().unwrap(); let seed: u64 = a[5].parse().unwrap();
  let span: f64 = a[6].parse().unwrap(); let lo9: f64 = a[7].parse().unwrap(); let hi9: f64 = a[8].parse().unwrap();
  let full = a.len() > 9 && a[9] == "full";
  let rp = rr / zb; // omega_5 >= R / B
  let k = 5; let mut r = Rng(seed.wrapping_mul(2654435761).wrapping_add(99));
  let fixed_ws = wins(lo9 / 9.0, hi9 / 9.0);
  let eval = |w: &[f64], z1: f64| -> (f64, f64) {
    if full { let mut ww = w.to_vec(); let ws = wins(z1 / 9.0, 8.0 * z1 / 9.0); let s = ws.clone(); for x in ww.iter_mut() { *x *= 1.0; } h(&ww, &s) } else { h(w, &fixed_ws) } };
  let fix = |w: &mut Vec<f64>| { for x in w.iter_mut() { if *x < 1.0 { *x = 1.0; } } if w[4] < rp { w[4] = rp; } };
  let mut gb = 1.0f64; let mut gw: Vec<f64> = vec![]; let mut gz = za; let mut gt = 0.0;
  for it in 0..iters {
    let mode = r.next() % 7;
    let mut w: Vec<f64> = match mode {
      0 => (0..k).map(|_| 1.0 + (span - 1.0) * r.u() * r.u()).collect(),
      1 => { let base = 1.0 + (span - 1.0) * r.u(); let e = 0.5 * r.u(); (0..k).map(|i| base + e * i as f64).collect() },
      2 => { let base = 1.0 + 3.0 * r.u(); (0..k).map(|_| base * (1 + r.next() % 5) as f64 * (1.0 + 0.1 * r.u())).collect() },
      3 => (0..k).map(|_| 1.0 + 8.0 * r.u()).collect(),
      4 => { let mut v: Vec<f64> = (0..4).map(|_| 1.0 + 6.0 * r.u()).collect(); v.push(rp * (1.0 + 2.0 * r.u())); v },
      _ => { // kissing chains: consecutive ratios p/q with p+q <= 9 (pairs kiss at level 1/(p+q))
        let rs = [8.0, 3.5, 1.25, 2.0, 1.4, 1.6667, 2.5, 1.5, 1.3333, 3.0, 4.0, 5.0, 6.0, 7.0, 1.2, 1.75];
        let mut v = vec![1.0 + 2.0 * r.u()]; for _ in 1..k { let q = rs[(r.next() % rs.len() as u64) as usize]; let x = v[v.len() - 1] * if r.u() < 0.7 { q } else { 1.0 + 0.3 * r.u() }; v.push(x); }
        if mode == 6 && v[k - 1] < rp { let f = rp / v[k - 1]; for x in v.iter_mut() { *x *= f; } }
        for x in v.iter_mut() { *x *= 1.0 + 0.002 * (2.0 * r.u() - 1.0); } v },
    };
    let mut z1 = za + (zb - za) * r.u();
    if !gw.is_empty() && it % 4 == 0 { w = gw.clone(); z1 = gz; }
    fix(&mut w);
    let (mut cur, _) = eval(&w, z1); let mut step = 0.03;
    for _ in 0..4000 {
      let mut w2 = w.clone(); let mut z2 = z1; let c = (r.next() % (k as u64 + if full { 1 } else { 0 })) as usize;
      if c < k { w2[c] = w2[c] * (1.0 + step * (2.0 * r.u() - 1.0)) + if r.u() < 0.3 { step * (2.0 * r.u() - 1.0) } else { 0.0 }; }
      else { z2 = (z1 + (zb - za) * step * (2.0 * r.u() - 1.0)).max(za).min(zb); }
      fix(&mut w2);
      let (v, _) = eval(&w2, z2);
      if v <= cur { cur = v; w = w2; z1 = z2; } else { step *= 0.998; if step < 1e-7 { step = 1e-7; } }
    }
    if cur < gb { gb = cur; gw = w.clone(); gz = z1; gt = eval(&w, z1).1; }
  }
  let mut s = gw.clone(); s.sort_by(|x, y| x.partial_cmp(y).unwrap());
  let wsd: Vec<String> = fixed_ws.iter().map(|(x, y)| format!("[{:.4},{:.4}]", x, y)).collect();
  println!("slab [{:.4},{:.4}] R={} {} W={} : min h = {:.6} margin {:+.6} at z1={:.4} t={:.5} w={:?}", za, zb, rr, if full { "FULL" } else { "PSI" },
    if full { "z1-dep".to_string() } else { wsd.join("u") }, gb, gb - 1.0 / 9.0, gz, gt, s.iter().map(|x| (x * 10000.0).round() / 10000.0).collect::<Vec<f64>>());
}
