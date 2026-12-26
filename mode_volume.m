function V = mode_volume(eps,E,x,y,z,r0)
%MODE_VOLUME  V = integral(eps |E|^2) / (eps |E|^2 at r0), or at the maximum.
%   eps size [nx ny nz], E size [nx ny nz 3] (or scalar field), x y z grid vectors
U = eps.*sum(abs(E).^2,4); W = trapz(x,trapz(y,trapz(z,U,3),2),1);
if nargin < 6, V = W/max(U(:)); else, V = W/interpn(x,y,z,U,r0(1),r0(2),r0(3)); end
end
