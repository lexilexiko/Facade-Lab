// name: МДФ голый (шлифованный)
// avg: 0.55
// Необработанная плита: плотная волокнистая масса коричнево-бежевого цвета, матовая.
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float f1 = vnz(vec3(P.x*2.2, P.y*2.2, P.z*2.2));
  float f2 = vnz(vec3(P.x*7.0, P.y*7.0, 4.0));
  float cloud = fbm(P*0.05);
  vec3 col = vec3(0.70,0.55,0.38);
  col *= 0.84 + 0.20*cloud + 0.10*f1 - 0.06*f2;
  float spk = step(0.93, vnz(P*3.3 + 8.0));
  baseC = mix(col, col*0.62, spk*0.7);
  nrm = normalize(nrm + vec3(f1-0.5, f2-0.5, 0.0)*0.035);
  fin = vec3(0.03, 6.0, 0.0);
}
