// name: Шпон венге
// finish: satin
// core: mdf
// layer: 0.6
// avg: 0.17
// Натуральный шпон. Блеск берётся из кнопки «Отделка» (матовый, шёлк, глянцевый лак…).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.03, P.y*0.003, P.z*0.03) + 17.0) * 1.2;
  float t = fract(P.x*0.1 + warp);
  float ring = smoothstep(0.0,0.5,t)*smoothstep(1.0,0.8,t);
  float fib = fbm(vec3(P.x*1.0, P.y*0.01, P.z*1.0));
  float ray = step(0.93, vnz(vec3(P.x*1.2, P.y*0.1, P.z*1.2)));
  vec3 dark = vec3(0.08,0.05,0.04), light = vec3(0.30,0.20,0.14);
  vec3 col = mix(dark, light, clamp(ring*0.75 + fib*0.35, 0.0, 1.0));
  baseC = col * (1.0 - ray*0.2);
  vec3 q = vec3(P.x*0.7, P.y*0.05, P.z*0.7);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+5.0)-0.5, 0.0)*0.07);
}
