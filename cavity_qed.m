function s = cavity_qed(p)
%CAVITY_QED  Purcell factor, vacuum field and coupling regime of an emitter in a cavity.
%   p.lambda (m), p.n index at the emitter, p.Q quality factor, p.V mode volume (m^3)
%   p.tau radiative lifetime in the bulk host (s), p.zpl fraction of the emission in
%   the coupled line (Debye-Waller factor, default 1), p.eta field and dipole
%   overlap |E.d|/(|Emax||d|) (default 1)
%   s: F Purcell factor, tau_cav shortened lifetime, beta, Evac (V/m) field of one
%   photon's zero-point motion, dipole (C m), g (rad/s), kappa, gamma, C cooperativity, regime
if ~isfield(p,'zpl'), p.zpl = 1; end
if ~isfield(p,'eta'), p.eta = 1; end
c = 299792458; e0 = 8.8541878128e-12; hb = 1.054571817e-34; w = 2*pi*c/p.lambda;
s.F = 3/(4*pi^2)*(p.lambda/p.n)^3*p.Q/p.V*p.eta^2; s.gamma = 1/p.tau; gz = p.zpl*s.gamma;
s.tau_cav = 1/(s.gamma+s.F*gz); s.beta = s.F*gz/(s.F*gz+s.gamma);
s.Evac = sqrt(hb*w/(2*e0*p.n^2*p.V)); s.dipole = sqrt(3*pi*hb*e0*c^3*gz/(p.n*w^3));
s.g = s.dipole*s.Evac*p.eta/hb; s.kappa = w/p.Q; s.C = 4*s.g^2/(s.kappa*s.gamma);
if 4*s.g > abs(s.kappa-s.gamma), s.regime = 'strong coupling (Rabi splitting)'; else, s.regime = 'weak coupling (Purcell)'; end
end
