# III. kötet — Ábrajegyzék és Generálási Manifest (*Volume III Figure Manifest*)

> **Összes ábra:** 18 publikációs minőségű MATLAB R2026a ábra (300 dpi PNG + SVG) a `Volume_III_Decoupled_Hydraulic/figures/` könyvtárban.
> **Újraszámozási korrekció:** A 2. fejezetben a korábbi `V3-2.2` és `V3-2.3` helyőrzők hézagmentesen `V3-2.1` és `V3-2.2` sorszámra lettek átindexelve. Minden fejezetben szigorúan szekvenciális, duplikációmentes számozás (`V3-X.Y`) érvényes.

| Sorszám | Fájlnév | Fejezet | Típus | Fő tartalom / fizikai alap |
|---|---|---|---|---|
| **V3-1.1** | `fig_v3_1_1.png` | 1. fejezet | 2-paneles kvantitatív | 4-sarkos $(K_h, K_{\varphi,\text{susp}})$ merevségi korlát (negatív ARB zóna, Peixoto munkapontok) és 7-DOF $(\zeta_h, \zeta_\varphi)$ csillapítási sík |
| **V3-1.2** | `fig_v3_1_2.png` | 1. fejezet | 4-paneles elvi séma | Architektúra-összehasonlítás: (a) 4-sarkos+ARB, (b) aszimmetrikus bellcrank + anti-tension / stepped-shaft, (c) Kinetic H2, (d) AMZ/hibrid 4-módusú HIS |
| **V3-2.1** | `fig_v3_2_1.png` | 2. fejezet | 4-paneles kvantitatív | 6-MR görbék ($MR_h, MR_r, MR_{r,L/R}$), másodrendű elasztikus jacking parabola és $\eta_{\text{dec}}>98.5\%$, egykerekes szimmetria, súrlódási ellipszis $v^2$ kerékút-burkoló |
| **V3-2.2** | `fig_v3_2_2.png` | 2. fejezet | 3-paneles kvantitatív | 2-lépcsős Newton–Raphson konvergencia ($<10^{-10}$), anti-tension nulla-átmenet (ideális vs. holtsáv vs. előfeszítés vs. $\tanh$), egyéni roll-MR ($\alpha_{MR}>0$) jacking/LLTD hatás |
| **V3-3.1** | `fig_v3_3_1.png` | 3. fejezet | 2-paneles kvantitatív | 7-DOF modális csillapítási plafon ($\zeta_h \le 0.524$ vs. $\zeta_{\text{hop}}=1.0$ határ) és soros gumiabroncs-túlélési hányad ($\eta_{\varphi,\text{tire}}$) vs. roll-gradiens |
| **V3-3.2** | `fig_v3_3_2.png` | 3. fejezet | 2-paneles kvantitatív | Zárt alakú Castigliano $K_{r,\text{eff}}(k)$ görbe ($19\,400\text{ N/mm}$ küszöb) és *Compliance Budget* lebontás (91.2% pivot-tartó) + camber/toe compliance |
| **V3-4.1** | `fig_v3_4_1.png` | 4. fejezet | 2-paneles séma + görbe | Carlomagno hibrid úszókaros HIS és Kinetic H2 hidraulikus kapcsolási vázlat + $R\text{–}I\text{–}C$ impedancia-analógia és $|Z_H(f)|$ |
| **V3-4.2** | `fig_v3_4_2.png` | 4. fejezet | 3-paneles kvantitatív | Politropos $\text{N}_2$ akkumulátor ($n=1.0$ vs. $1.4$), $\beta_{\text{eff}}(P,\alpha_{\text{air}})$ gumi vs. PTFE tömlővel, kerékvető-ütés 250–370 bar csúcsnyomás és kavitáció |
| **V3-5.1** | `fig_v3_5_1.png` | 5. fejezet | 2-paneles kvantitatív | Tranziens $\text{LLTD}(t)$ (30/70, 50/50, 70/30) és C3R8 szlalom erőcsúcs vs. C3R3/C8R8 + fékezési $\theta(t)$ és $\Delta F_{z,x}(t)$ 600 Nm lépcsőre |
| **V3-5.2** | `fig_v3_5_2.png` | 5. fejezet | 2-paneles kvantitatív | Warp átviteli függvény $|G_{F_z,\text{warp}}(f)|$ (~10 Hz sportautó / ~17 Hz FS csúcs vs. $\zeta_{\text{warp}}=0.30$) és kerékvető-ütés $F_z(t)$ lecsengés |
| **V3-6.1** | `fig_v3_6_1.png` | 6. fejezet | 2-paneles kvantitatív | Skidpad roll-aerotérkép plató ($\Delta C_L A$ vs. $\varphi$) + soros gumi túlélés, valamint CLT-hatás az effektív első LLTD-re és $F_{z,\text{warp}}(t)$ kerékvetőn |
| **V3-7.1** | `fig_v3_7_1.png` | 7. fejezet | 3-paneles kvantitatív | Elérhető $(K_h, K_\varphi)$ és $(\zeta_h, \zeta_\varphi)$ modális terek + $(\sigma_{h,\text{ride}}, \sigma_{\Delta F_z})$ Pareto-frontok ISO A/B úton |
| **V3-7.2** | `fig_v3_7_2.png` | 7. fejezet | 2-paneles kvantitatív | Nettó köridő-egyenleg $\Delta t_{\text{net}}(C_L A, \Delta m)$ hőtérkép (2-módusú decoupled vs. 4-sarkos) és 4-módusú HIS veszteségi érzékenység |
| **V3-8.1** | `fig_v3_8_1.png` | 8. fejezet | 2-paneles kvantitatív | Hidraulikus $(P_0, V_0)$ tervezési ablak (kavitáció, $P_{\max}$, membrán, termikus drift) és mechanikus főrugó + bilineáris segédrugó $F(x)$ |
| **V3-9.1** | `fig_v3_9_1.png` | 9. fejezet | 2-paneles kvantitatív | Roll EUSAMA Pareto-burkoló (VC01/VC02/VC03, C3R8 $\to$ C3R3/C8R8) és Heave/Pitch EUSAMA Pareto-burkoló (VC01, F: C7R9 / R: C7R10) |
| **V3-9.2** | `fig_v3_9_2.png` | 9. fejezet | 2-paneles kvantitatív | 16D DEFT-Funnel bellcrank-konvergencia ($\varepsilon_{\text{xtalk}}, \eta_{\text{dec}}>98\%$) és alacsonyabb RC ($12/42\text{ mm}$ vs. $45/63\text{ mm}$) jacking-hatás |
| **V3-10.1** | `fig_v3_10_1.png` | 10. fejezet | V-modell folyamatábra | Paraméteres zárt hurkú V-modell: tervezési bal ág, gyártási csúcs, többszintű V&V jobb ág és Monte Carlo robusztussági visszacsatolás |
| **V3-10.2** | `fig_v3_10_2.png` | 10. fejezet | 2-paneles kvantitatív | Monte Carlo ($N=1000$) hasmagasság- és HIS kavitációs hisztogram (95% CI) + 10 m szlalom (45 km/h) szimulált vs. MPU-6050 $r(t)$ validáció |
