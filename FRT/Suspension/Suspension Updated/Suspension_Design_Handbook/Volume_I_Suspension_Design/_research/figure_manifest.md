# Ábra-jegyzék (*Figure Manifest*) — Formula Student Futóműtervezési Kézikönyv

> Összesen **29** publikációs minőségű műszaki ábra (`300 dpi PNG` + vektoros `SVG`) a `Suspension_Design_Handbook/figures/` mappában.
> Minden kvantitatív görbe a csapat valós MATLAB fizikai motorjából (`Suspension 2027` + `KinematicTools`) és alapmodell-adataiból ($m = 254.47\text{ kg}$, $L = 1540\text{ mm}$, $T = 1200\text{ mm}$, $h_{CG} = 273\text{ mm}$, $K_{\text{tire}} = 102.98\text{ N/mm}$, `DAA_Front_Points.xlsx`) készül.

| # | Ábra | Fejezet | Fájlnév | Típus / Fizikai alap |
|---:|---|---|---|---|
| 1 | 1.1 | Ch01 | `fig_1_1` | Kvantitatív: FS dinamikus számok $g\text{–}g$ és $v\text{–}R$ tartományai |
| 2 | 1.2 | Ch01 | `fig_1_2` | Kvantitatív: $L$–$T$ hatása $\Delta F_z$ tapadásveszteségre, Tilt Test-re és kanyarsugárra |
| 3 | 1.3 | Ch01 | `fig_1_3` | Kvantitatív: $I_{zz}$ komponens-megoszlás (4 NSM vs. központi hajtás; pushrod vs. McPherson) |
| 4 | 2.1 | Ch02 | `fig_2_1` | Kvantitatív: Kefe-modell nyírófeszültség, $F_y(\alpha)$ & $M_z(\alpha)$, súrlódási ellipszis |
| 5 | 2.2 | Ch02 | `fig_2_2` | Kvantitatív: Terhelésérzékenység $F_{y,\max}(F_z)$, $\mu_y(F_z)$ és kétkerék-veszteség $1 - C_V e_V^2$ |
| 6 | 2.3 | Ch02 | `fig_2_3` | Séma: Töltőnyomás ($p_{\text{infl}}$) csatolt hatáslánc blokkdiagramja |
| 7 | 3.1 | Ch03 | `fig_3_1` | Séma + Kvantitatív: 3 terhelésátadási út FBD + lépcsős bekormányzási időfüggvény |
| 8 | 3.2 | Ch03 | `fig_3_2` | Séma + Kvantitatív: $K_{\varphi,F}\leftrightarrow K_{\text{ch}}\leftrightarrow K_{\varphi,R}$ modell és TLLTD hangolási ablak |
| 9 | 3.3 | Ch03 | `fig_3_3` | Kvantitatív: Milliken Moment Method ($C_N\text{–}A_y$) diagram (Grip, Balance, Control, Stability) |
| 10 | 4.1 | Ch04 | `fig_4_1` | Kvantitatív: FS aero-térkép ($C_L A, \text{CoP}$ a $h_F\text{–}h_R$ síkon + squat/stall zóna) |
| 11 | 4.2 | Ch04 | `fig_4_2` | Kvantitatív + Séma: $w_{F,\text{eff}}(v)$ egyensúlyeltolódás + $1.5^\circ$ roll szárnyvég-süllyedés |
| 12 | 4.3 | Ch04 | `fig_4_3` | Kvantitatív (`sd_core_model`): Aero squat $0\text{–}120\text{ km/h}$ ($x_{\text{susp}}$ vs. $x_{\text{tire}}$, Z-bar hatás) |
| 13 | 4.4 | Ch04 | `fig_4_4` | Kvantitatív (`sd_core_model`): $A_{RMS}$ vs. $\Delta h_{\text{aero}}$ Pareto-kompromisszum (2-rugós vs. Z-bar) |
| 14 | 5.1 | Ch05 | `fig_5_1` | Kvantitatív: $K_r(K_w)$ & $f_r(K_w)$ telítődés ($K_{\text{tire}}=85,103,125$) + Flat Ride bólintás |
| 15 | 5.2 | Ch05 | `fig_5_2` | Kvantitatív: Soros roll-merevségi lánc ($K_{\varphi,\text{susp}}$ vs. $K_{\varphi,\text{tire}}$) + Compliance Budget |
| 16 | 5.3 | Ch05 | `fig_5_3` | Kvantitatív (`sd_core_model`): `Pro3Pillar` 3-pilléres összevetés (`roll-roll`, `heave-roll`, `heave-heave`) |
| 17 | 6.1 | Ch06 | `fig_6_1` | Séma + Kvantitatív: Direct/Pushrod/Pullrod erőfelbontás + $1/\sin\beta$ és Euler-kihajlás |
| 18 | 6.2 | Ch06 | `fig_6_2` | Kvantitatív + Séma: Rising/Linear/Falling $MR(z_w)$ & $K_w(z_w)$ (geometriai tag!) + rocker erőháromszög |
| 19 | 6.3 | Ch06 | `fig_6_3` | Séma + Kvantitatív: 2-rugós vs. 3-rugós vs. Decoupled elvi vázlat + merevség-összevetés |
| 20 | 7.1 | Ch07 | `fig_7_1` | Séma: U-bar (ARB) vs. Z-bar erőfolyam heave, roll és egykerekes bukkanó esetén |
| 21 | 7.2 | Ch07 | `fig_7_2` | Kvantitatív + Séma: ARB típusok + forgatható penge $K_{\text{ARB}}(\alpha)$ + ANSYS iterációs lánc |
| 22 | 8.1 | Ch08 | `fig_8_1` | Kvantitatív (`sd_core_model`): 2-DOF negyedautó séma, $|G_{F_z}(j\omega)|$ Bode + $A_{RMS}(\zeta)$ görbe |
| 23 | 8.2 | Ch08 | `fig_8_2` | Kvantitatív (`sd_params_io` + RK4): Valós 4-utas damper $F(v)$ 1–6 klikk + szlalom RK4 válasz |
| 24 | 9.1 | Ch09 | `fig_9_1` | 3D + Séma (`DAA_Front_Points`): DAA vs. 5-linkes Multilink 10" felni/agymotor burkolóban + ISA |
| 25 | 9.2 | Ch09 | `fig_9_2` | Kvantitatív (`kt_daa_axle`): Csapgeometria + valós kormányzási camber & Milliken vs. OptG Ackermann |
| 26 | 9.3 | Ch09 | `fig_9_3` | Kvantitatív (`kt_daa_axle`): `b_nokp` FVIC korrekció ($480\text{ mm}$!) + valós $h_{RC}(z_w)$ & RC roll-migráció |
| 27 | 9.4 | Ch09 | `fig_9_4` | Kvantitatív (`kt_daa_axle`): SVIC / $92.4\%$ Anti-Dive + caster & bump-steer + tie-rod–motor ütközés |
| 28 | 10.1 | Ch10 | `fig_10_1` | Séma + Kvantitatív (`compute_ch10_closed_loop`): Zárt tervezési hurok + Iter 0–3 konvergencia |
| 29 | 10.2 | Ch10 | `fig_10_2` | Séma: Formula Student futóműfejlesztési V-modell (MATLAB $\to$ OK/ANSYS $\to$ Pályateszt) |
