# Purcell factor and strong-coupling calculator

Tell whether an emitter in a cavity is weakly or strongly coupled, and by how much its emission speeds up.

![Output of the example](example.png)

## Background

A small cavity with high Q enhances the emission of an atom, quantum dot or colour centre. The key numbers are the coupling rate g, the cavity decay and the emitter decay. The mode volume can be computed from a field map exported from any simulation.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example maps the Purcell factor and the onset of strong coupling for the NV centre in diamond at 637 nm.

## Files

| File | Content |
|---|---|
| `cavity_qed.m` | Purcell factor, vacuum field and coupling regime of an emitter in a cavity. |
| `example.png` | figure made by the example |
| `mode_volume.m` | V = integral(eps \|E\|^2) / (eps \|E\|^2 at r0), or at the maximum. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
s = cavity_qed(p)
  CAVITY_QED  Purcell factor, vacuum field and coupling regime of an emitter in a cavity.
     p.lambda (m), p.n index at the emitter, p.Q quality factor, p.V mode volume (m^3)
     p.tau radiative lifetime in the bulk host (s), p.zpl fraction of the emission in
     the coupled line (Debye-Waller factor, default 1), p.eta field and dipole
     overlap |E.d|/(|Emax||d|) (default 1)
     s: F Purcell factor, tau_cav shortened lifetime, beta, Evac (V/m) field of one
     photon's zero-point motion, dipole (C m), g (rad/s), kappa, gamma, C cooperativity, regime

V = mode_volume(eps,E,x,y,z,r0)
  MODE_VOLUME  V = integral(eps |E|^2) / (eps |E|^2 at r0), or at the maximum.
     eps size [nx ny nz], E size [nx ny nz 3] (or scalar field), x y z grid vectors
```

## Checks

Purcell formula; F = 4g^2/(kappa*gamma); vacuum energy hf/4 in the electric field; mode volume of a Gaussian.

## Limits

Emitter on resonance, at the field maximum and aligned unless you set the correction factors.

## Origin

- Author: G. Alagappan
- Original codes: 2017-09-06 to 2019-03-30
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2017-09-06 to 2019-03-30; rewritten or packaged in December 2026.

## Please cite

If you use this code in your work, please cite:

- G. Alagappan, L. A. Krivitsky, and C. E. Png, "Diamond in a Nano-pocket – A New Route to Strong Purcell Effect", ACS Omega 3, 4733 (2018). https://doi.org/10.1021/acsomega.8b00139
- G. Alagappan, L. A. Krivitsky, and C. E. Png, "Purcell Enhancement of Light Emission in Nanodiamond Using a Trenched Nanobeam Cavity", J. Opt. 22, 025401 (2020). https://doi.org/10.1088/2040-8986/ab66cd

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
