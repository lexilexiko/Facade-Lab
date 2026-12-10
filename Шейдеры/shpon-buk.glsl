// name: Шпон бук
// finish: satin
// core: mdf
// layer: 0.6
// avg: 0.72
// Натуральный шпон. Блеск берётся из кнопки «Отделка» (матовый, шёлк, глянцевый лак…).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.025, P.y*0.004, P.z*0.025) + 5.0) * 1.6;
  float t = fract(P.x*0.05 + warp);
  float ring = smoothstep(0.0,0.7,t)*smoothstep(1.0,0.9,t);
  float fib = fbm(vec3(P.x*1.1, P.y*0.015, P.z*1.1));
  float ray = step(0.86, vnz(vec3(P.x*1.4, P.y*0.25, P.z*1.4)));
  vec3 dark = vec3(0.74,0.52,0.36), light = vec3(0.90,0.72,0.55);
  vec3 col = mix(dark, light, clamp(ring*0.5 + fib*0.55, 0.0, 1.0));
  baseC = col * (1.0 - ray*0.22);
  vec3 q = vec3(P.x*0.7, P.y*0.05, P.z*0.7);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+5.0)-0.5, 0.0)*0.05);
}
