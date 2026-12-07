// name: Массив сосна
// Светлая древесина с кольцами и сучками.
void material(vec3 P, vec3 N, float cav, inout vec3 baseC, inout vec3 nrm, inout vec3 fin){
  vec2 kc = vec2(floor(P.x/110.0), floor(P.y/260.0));
  float kh = fract(sin(dot(kc, vec2(12.9898,78.233)))*43758.5453);
  vec2 kp = (kc + vec2(0.2+0.6*kh, 0.2+0.6*fract(kh*7.31))) * vec2(110.0,260.0);
  float kd = length((P.xy - kp)*vec2(1.0,0.35));
  float knot = (kh > 0.45) ? smoothstep(22.0, 3.0, kd) : 0.0;
  float warp = fbm(vec3(P.x*0.02, P.y*0.003, P.z*0.02)) * 3.0 + knot*sin(kd*0.9)*0.8;
  float t = fract(P.x*0.05 + warp);
  float ring = smoothstep(0.0,0.6,t)*smoothstep(1.0,0.7,t);
  vec3 col = mix(vec3(0.80,0.60,0.34), vec3(0.98,0.84,0.58), ring*0.8 + 0.2*fbm(vec3(P.x*0.6,P.y*0.01,P.z*0.6)));
  baseC = mix(col, vec3(0.30,0.16,0.07), knot*0.75);
  nrm = normalize(nrm + vec3(fbm(P*vec3(0.5,0.05,0.5))-0.5, 0.0, 0.0)*0.06);
  fin = vec3(0.12, 14.0, 0.03);
}
