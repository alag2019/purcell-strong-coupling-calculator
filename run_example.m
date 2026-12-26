% NV centre in diamond at 637 nm: Purcell factor and coupling regime versus Q and V.
clear; close all; p = struct('lambda',637e-9,'n',2.4,'tau',11.6e-9,'zpl',0.03); V0 = (p.lambda/p.n)^3;
p.Q = 1e4; p.V = V0; s = cavity_qed(p); disp(s); q = logspace(3,7,81); v = logspace(-3,1,81); F = zeros(81); R = F;
for i = 1:81, for j = 1:81, p.Q = q(i); p.V = v(j)*V0; s = cavity_qed(p); F(j,i) = s.F; R(j,i) = 4*s.g/s.kappa; end, end
figure('Color','w'); contourf(log10(q),log10(v),log10(F),20,'LineStyle','none'); colorbar; hold on; contour(log10(q),log10(v),R,[1 1],'w','LineWidth',2);
xlabel('log_{10} Q'); ylabel('log_{10} V/(\lambda/n)^3'); title('log_{10} Purcell factor; white: onset of strong coupling'); saveas(gcf,'example.png');
