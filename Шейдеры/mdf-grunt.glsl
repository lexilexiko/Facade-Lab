// name: МДФ под покраску (грунт)
// Загрунтованный и отшлифованный МДФ: светло-серый, чуть шероховатый, без блеска.
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float s = vnz(P*2.6), c = fbm(P*0.04);
  baseC = vec3(0.86,0.85,0.82) * (0.92 + 0.08*c + 0.05*s);
  nrm = normalize(nrm + vec3(s-0.5, vnz(P*2.6+5.0)-0.5, 0.0)*0.03);
  fin = vec3(0.04, 8.0, 0.0);
}
