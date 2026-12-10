// name: Шпон орех
// finish: satin
// core: mdf
// layer: 0.6
// avg: 0.34
// Тёмный шпон с рисунком. Блеск — из «Отделки» (лак).
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.02, P.y*0.003, P.z*0.02) + 7.7);
  float t = fract(P.x*0.03 + warp*4.0);
  float streak = smoothstep(0.0,0.5,t)*smoothstep(1.0,0.6,t);
  float fib = fbm(vec3(P.x*0.7, P.y*0.010, P.z*0.7));
  vec3 dark = vec3(0.20,0.11,0.07), light = vec3(0.46,0.30,0.18);
  baseC = mix(dark, light, streak*0.6 + fib*0.5);
  vec3 q = vec3(P.x*0.5, P.y*0.04, P.z*0.5);
  nrm = normalize(nrm + vec3(fbm(q)-0.5, fbm(q+4.0)-0.5, 0.0)*0.08);
}
