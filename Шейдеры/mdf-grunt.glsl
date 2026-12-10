// name: МДФ под покраску (эмаль)
// finish: matte
// Загрунтованный и отшлифованный МДФ, окрашенный выбранным цветом (RAL/NCS), матовая шагрень.
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float s = vnz(P*2.6), c = fbm(P*0.04);
  baseC = baseC * (0.95 + 0.04*c + 0.03*s);
  nrm = normalize(nrm + vec3(s-0.5, vnz(P*2.6+5.0)-0.5, 0.0)*0.03);
}
