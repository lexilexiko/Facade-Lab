// name: Ламинат с древесным декором
// color: #b98d5a
// finish: satin
// core: mdf
// layer: 0.3
// Печатный рисунок дерева под защитным слоем: ровнее шпона, полуглянец. Цвет детали — тон декора.
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  float warp = fbm(vec3(P.x*0.03, P.y*0.004, 1.0)) * 2.2;
  float t = fract(P.x*0.06 + warp);
  float line = smoothstep(0.0,0.5,t)*smoothstep(1.0,0.7,t);
  float fib = vnz(vec3(P.x*1.3, P.y*0.02, 0.0));
  baseC = mix(baseC*0.72, baseC*1.18, line*0.6 + fib*0.4);
  nrm = normalize(nrm + vec3(vnz(vec3(P.x*8.0,P.y*8.0,0.0))-0.5, vnz(vec3(P.x*8.0,P.y*8.0,3.0))-0.5, 0.0)*0.015);
}
