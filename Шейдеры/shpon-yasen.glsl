// name: Шпон ясень
// finish: satin
// core: mdf
// layer: 0.6
// avg: 0.68
// Натуральный шпон. Блеск берётся из кнопки «Отделка» (матовый, шёлк, глянцевый лак…).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.03, P.y*0.004, P.z*0.03) + 2.0) * 3.2;
  float t = fract(P.x*0.07 + warp);
  float ring = smoothstep(0.0,0.55,t)*smoothstep(1.0,0.85,t);
  float fib = fbm(vec3(P.x*0.9, P.y*0.012, P.z*0.9));
  float ray = step(0.97, vnz(vec3(P.x*1.0, P.y*0.1, P.z*1.0)));
  vec3 dark = vec3(0.62,0.50,0.32), light = vec3(0.88,0.78,0.58);
  vec3 col = mix(dark, light, clamp(ring*0.8 + fib*0.4, 0.0, 1.0));
  baseC = col * (1.0 - ray*0.15);
  vec3 q = vec3(P.x*0.7, P.y*0.05, P.z*0.7);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+5.0)-0.5, 0.0)*0.07);
}
