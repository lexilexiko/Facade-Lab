// name: Шпон клён
// finish: satin
// core: mdf
// layer: 0.6
// avg: 0.8
// Натуральный шпон. Блеск берётся из кнопки «Отделка» (матовый, шёлк, глянцевый лак…).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.02, P.y*0.003, P.z*0.02) + 13.0) * 1.4;
  float t = fract(P.x*0.06 + warp);
  float ring = smoothstep(0.0,0.7,t)*smoothstep(1.0,0.9,t);
  float fib = fbm(vec3(P.x*1.2, P.y*0.02, P.z*1.2));
  float ray = step(0.9, vnz(vec3(P.x*2.0, P.y*0.3, P.z*2.0)));
  vec3 dark = vec3(0.80,0.66,0.46), light = vec3(0.94,0.86,0.70);
  vec3 col = mix(dark, light, clamp(ring*0.4 + fib*0.5, 0.0, 1.0));
  baseC = col * (1.0 - ray*0.1);
  vec3 q = vec3(P.x*0.7, P.y*0.05, P.z*0.7);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+5.0)-0.5, 0.0)*0.04);
}
