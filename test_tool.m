p = struct('lambda',637e-9,'n',2.4,'tau',11.6e-9,'Q',5000,'V',2*(637e-9/2.4)^3); s = cavity_qed(p);
assert(abs(s.F-3/(4*pi^2)*2500) < 1e-9,'Purcell formula'); assert(abs(s.C/s.F-1) < 1e-9,'F must equal 4 g^2/(kappa gamma)');
hb = 1.054571817e-34; w = 2*pi*299792458/637e-9; assert(abs(2*8.8541878128e-12*2.4^2*s.Evac^2*p.V/(hb*w)-1) < 1e-12,'zero-point energy');
p.zpl = 0.03; t = cavity_qed(p); assert(abs(t.C/(0.03*t.F)-1) < 1e-9 && t.tau_cav > s.tau_cav,'branching ratio'); p.zpl = 1; p.Q = 1e9; q = cavity_qed(p); assert(contains(q.regime,'strong') && contains(s.regime,'weak'),'regime');
x = linspace(-4,4,81); [X,Y,Z] = ndgrid(x); E = exp(-(X.^2+Y.^2+Z.^2)); V = mode_volume(5.76*ones(size(E)),E,x,x,x); assert(abs(V/(pi/2)^1.5-1) < 1e-6 && abs(mode_volume(5.76*ones(size(E)),E,x,x,x,[0 0 0])/V-1) < 1e-9,'Gaussian mode volume');
disp('PASS purcell-strong-coupling-calculator');
