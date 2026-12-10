// name: Шпон вишня
// finish: satin
// core: mdf
// layer: 0.6
// avg: 0.5
// Натуральный шпон. Блеск берётся из кнопки «Отделка» (матовый, шёлк, глянцевый лак…).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.02, P.y*0.003, P.z*0.02) + 9.0) * 2.4;
  float t = fract(P.x*0.04 + warp);
  float ring = smoothstep(0.0,0.6,t)*smoothstep(1.0,0.85,t);
  float fib = fbm(vec3(P.x*0.7, P.y*0.01, P.z*0.7));
  float ray = step(0.95, vnz(vec3(P.x*1.0, P.y*0.1, P.z*1.0)));
  vec3 dark = vec3(0.50,0.24,0.12), light = vec3(0.74,0.42,0.24);
  vec3 col = mix(dark, light, clamp(ring*0.65 + fib*0.4, 0.0, 1.0));
  baseC = col * (1.0 - ray*0.12);
  vec3 q = vec3(P.x*0.7, P.y*0.05, P.z*0.7);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+5.0)-0.5, 0.0)*0.05);
}
