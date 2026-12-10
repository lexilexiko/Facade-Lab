// name: Шпон дуб (морилка)
// color: #b98d5a
// finish: satin
// core: mdf
// layer: 0.6
// Годовые кольца и поры. Цвет детали — морилка, блеск — из «Отделки» (лак).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.03, P.y*0.004, P.z*0.03) + 3.1);
  float t = fract(P.x*0.045 + warp*2.8);
  float ring = smoothstep(0.0,0.72,t) * smoothstep(1.0,0.80,t);
  float fib = fbm(vec3(P.x*0.8, P.y*0.012, P.z*0.8));
  float pores = step(0.80, vnz(vec3(P.x*2.0, P.y*0.10, P.z*2.0)));
  baseC = mix(baseC*0.62, baseC*1.12, ring*0.65 + fib*0.45) * (1.0 - pores*0.30);
  vec3 q = vec3(P.x*0.6, P.y*0.05, P.z*0.6);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+9.0)-0.5, 0.0)*0.10 - vec3(pores*0.05));
}
