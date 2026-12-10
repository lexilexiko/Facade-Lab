// name: Ламинат HPL однотонный
// finish: matte
// core: mdf
// layer: 0.8
// Однотонный пластик высокого давления: цвет детали, мелкая шагрень, полумат.
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float s = vnz(P*4.0), s2 = vnz(P*9.0+3.0);
  baseC = baseC * (0.97 + 0.04*s);
  nrm = normalize(nrm + vec3(s-0.5, s2-0.5, 0.0)*0.05);
}
