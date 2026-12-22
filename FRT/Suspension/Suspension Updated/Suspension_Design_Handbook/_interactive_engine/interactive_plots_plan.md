# Interaktív MATLAB R2026a Ábrakészlet — 3-Kötetes Leltár és Ütemterv

Ez a dokumentum a `Suspension_Design_Handbook/` mindhárom kötetének összes ábráját (65 db) kategorizálja és rögzíti a B-fázisú megvalósítási csomagokat (batches).

## 1. Összesítő statisztika

| Kötet | Mappa | Összes ábra | `INTERACTIVE_2D_OVERLAY` | `INTERACTIVE_NO_OVERLAY` | Interaktív összesen | `STATIC_SKIP` |
|---|---|---:|---:|---:|---:|---:|
| **I. kötet** | `Volume_I_Suspension_Design/` | 29 | 19 | 4 | **23** | 6 |
| **II. kötet** | `Volume_II_Optimization_Methodologies/` | 18 | 12 | 3 | **15** | 3 |
| **III. kötet** | `Volume_III_Decoupled_Hydraulic/` | 18 | 14 | 2 | **16** | 2 |
| **ÖSSZESEN** | — | **65** | **45** | **9** | **54** | **11** |

**Mappaszerkezet:**
- Közös GUI motor: `Suspension_Design_Handbook/_interactive_engine/`
- I. kötet szkriptek / mentések: `Volume_I_Suspension_Design/plots/script/` és `Volume_I_Suspension_Design/plots/plots/`
- II. kötet szkriptek / mentések: `Volume_II_Optimization_Methodologies/plots/script/` és `Volume_II_Optimization_Methodologies/plots/plots/`
- III. kötet szkriptek / mentések: `Volume_III_Decoupled_Hydraulic/plots/script/` és `Volume_III_Decoupled_Hydraulic/plots/plots/`

---

## 2. Részletes 3-kötetes ábraleltár

### I. kötet — `Volume_I_Suspension_Design` (29 ábra: 19 Overlay + 4 No-Overlay + 6 Skip)

| Ábra ID | Eredeti téma | Kategória | Interaktív szkript név | Fő paraméterek / Kihagyás indoka |
|---|---|---|---|---|
| `fig_1_1` | FS dinamikus versenyszámok g–g és v–R síkon | `INTERACTIVE_2D_OVERLAY` | `V1_Fig01_01_GG_and_SpeedRadius.m` | `ay_mech`, `ay_aero`, `ax_max`, `R_skidpad`, `v_aero_thr` |
| `fig_1_2` | Tengelytáv ($L$) és nyomtáv ($T$) kompromisszum | `INTERACTIVE_2D_OVERLAY` | `V1_Fig01_02_Track_Wheelbase_Tradeoff.m` | `h_CG`, `m_total`, `a_lat`, `C_V`, `delta_max` |
| `fig_1_3` | Legyezési tehetetlenségi nyomaték ($I_{zz}$) megoszlás | `INTERACTIVE_NO_OVERLAY` | `V1_Fig01_03_YawInertia_Breakdown.m` | `m_NSM`, `L`, `T`, `r_inboard`, `r_outboard` (oszlopdiagram) |
| `fig_2_1` | Kefe-modell, $F_y/M_z(\alpha)$ és súrlódási ellipszis | `INTERACTIVE_2D_OVERLAY` | `V1_Fig02_01_Tire_Brush_MagicFormula.m` | `mu_p`, `xt`, `Fz`, `B_mf`, `C_mf`, `t_p0` |
| `fig_2_2` | Terhelésérzékenység és kétkerék tapadásveszteség | `INTERACTIVE_2D_OVERLAY` | `V1_Fig02_02_Tire_LoadSensitivity.m` | `mu_0`, `k_ls`, `Fz_0`, `dFz`, `C_V` |
| `fig_2_3` | Töltőnyomás ($p_{\text{infl}}$) csatolt hatáslánc blokkdiagram | `STATIC_SKIP` | — | Tisztán koncepcionális doboz-nyíl blokkdiagram, kvantitatív egyenlet nélkül. |
| `fig_3_1` | 3 terhelésátadási út és időbeli lépcsőválasz | `INTERACTIVE_2D_OVERLAY` | `V1_Fig03_01_LoadTransfer_StepResponse.m` | `f_roll`, `zeta_roll`, `g_nsm`, `g_geo`, `h_SM`, `h_RC` |
| `fig_3_2` | Váz torziós merevség ($K_{ch}$) és TLLTD hangolási ablak | `INTERACTIVE_2D_OVERLAY` | `V1_Fig03_02_ChassisTorsion_LLTD_Window.m` | `K_tot`, `w_F`, `lltd_hi_rig`, `K_ch_ref` |
| `fig_3_3` | Milliken Moment Method (MMM) diagram | `INTERACTIVE_NO_OVERLAY` | `V1_Fig03_03_Milliken_Moment_Method.m` | `mu_F`, `mu_R`, `B_F`, `B_R`, `C_mf` (sűrű 2D $(\beta,\delta)$ rács) |
| `fig_4_1` | Aero-térkép ($C_LA$ és $\text{CoP}$ a $h_F$–$h_R$ síkon) | `INTERACTIVE_NO_OVERLAY` | `V1_Fig04_01_AeroMap_RideHeight.m` | `CLA_peak`, `h_stall`, `h0_F`, `h0_R`, `CoP_0` (2D `contourf` térkép) |
| `fig_4_2` | Sebességfüggő $w_{F,\text{eff}}(v)$ és szárnyvég-süllyedés | `INTERACTIVE_2D_OVERLAY` | `V1_Fig04_02_AeroBalance_WingTipDrop.m` | `m_total`, `CLA`, `w_F`, `CoP`, `h_stat`, `b_wing`, `dh_squat` |
| `fig_4_3` | Aero squat 0–120 km/h és Z-bar platformkontroll | `INTERACTIVE_2D_OVERLAY` | `V1_Fig04_03_AeroSquat_RideHeight.m` | `K_spring`, `K_heave`, `K_tire`, `CLA`, `aero_F`, `h_stat` |
| `fig_4_4` | $A_{\text{RMS}}$ vs. Aero squat Pareto-kompromisszum | `INTERACTIVE_2D_OVERLAY` | `V1_Fig04_04_ARMS_vs_AeroSquat_Pareto.m` | `K_heave`, `zeta`, `K_tire`, `m1`, `m2`, `CLA` |
| `fig_5_1` | Soros ride merevség telítődés és Olley Flat Ride | `INTERACTIVE_2D_OVERLAY` | `V1_Fig05_01_RideFreq_FlatRide.m` | `K_tire`, `m1`, `f_F`, `fR_ratio`, `zeta`, `v_kmh`, `L` |
| `fig_5_2` | Soros roll-merevségi lánc és Compliance Budget | `INTERACTIVE_2D_OVERLAY` | `V1_Fig05_02_RollStiffness_SeriesTire.m` | `K_tire`, `T_F`, `K_susp_ref`, `eta_struct` |
| `fig_5_3` | Pro3Pillar architektúra-összevetés (roll-roll / heave-roll / heave-heave) | `INTERACTIVE_NO_OVERLAY` | `V1_Fig05_03_Pro3Pillar_ConfigComparison.m` | `K_spring`, `K_ARB`, `K_heave`, `CLA`, `a_lat` (csoportosított oszlopdiagram) |
| `fig_6_1` | Pushrod vs. Pullrod erőfelbontás és kihajlási SF | `INTERACTIVE_2D_OVERLAY` | `V1_Fig06_01_Pushrod_Pullrod_Angle.m` | `F_w_max`, `P_cr_kN`, `beta_push`, `beta_pull` |
| `fig_6_2` | Rising / Linear / Falling $MR(z_w)$ és $K_w(z_w)$ | `INTERACTIVE_2D_OVERLAY` | `V1_Fig06_02_MotionRatio_WheelRate.m` | `K_s`, `F_0`, `MR_0`, `dMR_dz` |
| `fig_6_3` | 2-rugós vs. 3-rugós vs. Decoupled összehasonlítás | `STATIC_SKIP` | — | Koncepcionális doboz-séma + fix kvalitatív/illusztratív index-oszlopdiagram. |
| `fig_7_1` | U-bar vs. Z-bar erőfolyam 3 gerjesztési módusban | `STATIC_SKIP` | — | Tisztán koncepcionális 3×2 szövegdoboz-mátrix, kvantitatív görbe nélkül. |
| `fig_7_2` | Forgatható pengés ARB $K_{\text{ARB}}(\alpha)$ karakterisztika | `INTERACTIVE_2D_OVERLAY` | `V1_Fig07_02_BladeARB_Stiffness.m` | `K_bar`, `b_blade`, `h_blade`, `L_arm`, `E_GPa`, `K_target` |
| `fig_8_1` | **PILOT:** 2-DOF negyedautó FRF és $A_{\text{RMS}}(\zeta)$ optimum | `INTERACTIVE_2D_OVERLAY` | `V1_Fig08_01_QuarterCar_FRF_ARMS.m` | `K_w`, `K_tire`, `m_1`, `m_2`, `zeta` |
| `fig_8_2` | 4-utas damper $F_d(v_d)$ és szlalom tranziens válasz | `INTERACTIVE_2D_OVERLAY` | `V1_Fig08_02_DamperFV_SlalomTransient.m` | `c_LSR`, `c_LSC`, `c_HSR`, `c_HSC`, `v_knee`, `f_sl`, `f_roll`, `zeta_roll`, `g_s` |
| `fig_9_1` | DAA vs. 5-linkes Multilink 10" felni/agymotor vázlat | `STATIC_SKIP` | — | Fix hardpoint CAD/csomagolási rajz (`DAA_Front_Points.xlsx`) + elvi ISA vázlat. |
| `fig_9_2` | Kormányzási camber-nyereség és Milliken vs. OK Ackermann | `INTERACTIVE_2D_OVERLAY` | `V1_Fig09_02_SteerCamber_Ackermann.m` | `KPI`, `caster`, `L`, `T_f`, `ack_pct`, `delta_max` |
| `fig_9_3` | 3D Roll Center magasság ($h_{RC}$), FVSA és roll-migráció | `INTERACTIVE_2D_OVERLAY` | `V1_Fig09_03_RollCenter_Migration.m` | `h_RC0`, `k_RC`, `FVSA_0`, `dy_dphi`, `phi_max` |
| `fig_9_4` | Anti-Dive, Caster-vándorlás és Bump Steer érzékenység | `INTERACTIVE_2D_OVERLAY` | `V1_Fig09_04_AntiDive_Caster_BumpSteer.m` | `SVSA_len`, `AD_pct`, `tau_0`, `bs_grad`, `FBB` |
| `fig_10_1` | Zárt tervezési hurok + Iter 0–3 konvergencia | `STATIC_SKIP` | — | Koncepcionális blokkdiagram + 4 fix történeti iterációs adatpont. |
| `fig_10_2` | Formula Student futóműfejlesztési V-modell | `STATIC_SKIP` | — | Tisztán koncepcionális V-modell folyamatábra. |

---

### II. kötet — `Volume_II_Optimization_Methodologies` (18 ábra: 12 Overlay + 3 No-Overlay + 3 Skip)

| Ábra ID | Eredeti téma | Kategória | Interaktív szkript név | Fő paraméterek / Kihagyás indoka |
|---|---|---|---|---|
| `fig_v2_1_1` | ISO 8608 térbeli és időbeli útfelület-spektrum | `INTERACTIVE_2D_OVERLAY` | `V2_Fig01_01_ISO8608_RoadPSD.m` | `Gd0_u`, `w_exp`, `v_ms`, `f_r`, `f_u` |
| `fig_v2_1_2` | Stiffness-Compliance Sweet Spot (U-görbe, Pareto, 2D térkép) | `INTERACTIVE_NO_OVERLAY` | `V2_Fig01_02_SweetSpot_Pareto_Map.m` | `w_mech`, `w_aero`, `w_trans`, `rough_k`, `zeta_opt` (`contourf` térkép miatt) |
| `fig_v2_2_1` | Optimalizálási paradigmák architektúrája és Sobol indexek | `STATIC_SKIP` | — | Koncepcionális blokkdiagram + 4 fix illusztratív Sobol-érték. |
| `fig_v2_2_2` | Többkritériumú Pareto-front és MMM burkolók | `INTERACTIVE_2D_OVERLAY` | `V2_Fig02_02_ParetoFront_MMM_Envelopes.m` | `pareto_k`, `lambda_rob`, `Ay_mech`, `Ay_aero`, `CN_bal` |
| `fig_v2_3_1` | DAA vs. 5-link ML `(KPI, r_s)` tér és kormányzási camber | `INTERACTIVE_2D_OVERLAY` | `V2_Fig03_01_DAA_vs_Multilink_Camber.m` | `KPI_DAA`, `KPI_ML`, `cas_DAA`, `cas_ML`, `delta_max` |
| `fig_v2_3_2` | Elasztokinematikai compliance és gömbfej-holtjáték | `INTERACTIVE_2D_OVERLAY` | `V2_Fig03_02_Compliance_FreePlay.m` | `c_toe_DAA`, `c_toe_ML`, `fp_gain_DAA`, `fp_gain_ML`, `F_max` |
| `fig_v2_4_1` | Nyomtáv-paradoxon ($a_{y,\max}$, $R_{\text{eff}}$, FS pontszám) | `INTERACTIVE_2D_OVERLAY` | `V2_Fig04_01_TrackWidth_Paradox.m` | `ay_base`, `R_corr`, `w_skid`, `w_slal`, `h_CG` |
| `fig_v2_5_1` | Vázmerevség töréspont (Knee) és soros $\eta_{\text{stiff}}$ | `INTERACTIVE_2D_OVERLAY` | `V2_Fig05_01_ChassisKnee_ComplianceBudget.m` | `K_f`, `K_r`, `w_F`, `K_w`, `eta_target` |
| `fig_v2_6_1` | Guiggiani $(\rho,\eta)$ modális térkép és Flat Ride bólintás | `INTERACTIVE_NO_OVERLAY` | `V2_Fig06_01_GuiggianiMap_FlatRide.m` | `f_f`, `f_r`, `zeta`, `L`, `v_ms`, `eta_dyn` (2D `contourf` térkép) |
| `fig_v2_6_2` | Aero-platform Travel Budget és nemlineáris $F_w(z_w), K_w(z_w)$ | `INTERACTIVE_2D_OVERLAY` | `V2_Fig06_02_TravelBudget_NonlinearSpring.m` | `K_w0`, `prog_pct`, `z_packer`, `K_packer`, `h_0`, `h_stall` |
| `fig_v2_7_1` | Roll Center $h_{RC}$ kompromisszum (Geo Share, $\phi$, jacking) | `INTERACTIVE_2D_OVERLAY` | `V2_Fig07_01_RollCenter_Jacking_Tradeoff.m` | `h_CG`, `T`, `m_s`, `a_lat`, `K_phi_tot`, `K_heave_tot` |
| `fig_v2_7_2` | 2D RC migrációs pályák ($\phi$ és $z_w$ alatt) | `INTERACTIVE_2D_OVERLAY` | `V2_Fig07_02_RollCenter_2D_Migration.m` | `h_RC0`, `dy_dphi`, `dz_dphi2`, `dh_dz`, `phi_max` |
| `fig_v2_8_1` | $(K_{\text{heave}}, K_\phi)$ tervezési tér és belső kerék $F_{z,\text{in}}$ | `INTERACTIVE_2D_OVERLAY` | `V2_Fig08_01_HeaveRoll_Region_InnerLift.m` | `T`, `K_w`, `Fz_in_base`, `dz_bump` |
| `fig_v2_9_1` | A 4 fő lengéscsillapító-architektúra modális erőfolyam-sémája | `STATIC_SKIP` | — | Tisztán koncepcionális 4-oszlopos doboz-kártya összehasonlítás. |
| `fig_v2_9_2` | $MR^2$ csillapítási skálázás és $K_{\text{install}}$ HF-veszteség | `INTERACTIVE_2D_OVERLAY` | `V2_Fig09_02_Damper_MR2_InstallStiffness.m` | `MR`, `c_ls`, `c_hs`, `v_knee`, `c_d`, `K_inst` |
| `fig_v2_9_3` | Elérhető $(\zeta_h, \zeta_r)$ tér és architektúra Pareto-front | `INTERACTIVE_2D_OVERLAY` | `V2_Fig09_03_ModalDamping_Space_Pareto.m` | `k_4c_ratio`, `sig_scale`, `t_offset` |
| `fig_v2_10_1` | Háromszintű beágyazott (Tri-Level Nested) optimalizálási séma | `STATIC_SKIP` | — | Tisztán koncepcionális 3-szintű folyamatábra. |
| `fig_v2_10_2` | Fixpont-konvergencia és Monte Carlo robusztussági hisztogram | `INTERACTIVE_NO_OVERLAY` | `V2_Fig10_02_FixedPoint_MonteCarlo.m` | `alpha_rel`, `p_stall`, `J_pen`, `sigma_rob`, `N_mc` (hisztogram) |

---

### III. kötet — `Volume_III_Decoupled_Hydraulic` (18 ábra: 14 Overlay + 2 No-Overlay + 2 Skip)

| Ábra ID | Eredeti téma | Kategória | Interaktív szkript név | Fő paraméterek / Kihagyás indoka |
|---|---|---|---|---|
| `fig_v3_1_1` | 4-sarkos korlátok $(K_h, K_\phi)$ és 7-DOF $(\zeta_h, \zeta_\phi)$ | `INTERACTIVE_2D_OVERLAY` | `V3_Fig01_01_Decoupled_Stiffness_DampingSpace.m` | `T`, `Kh_pt`, `Kphi_pt`, `zh_max`, `k_4c` |
| `fig_v3_1_2` | 4-paneles architektúra-összehasonlító elvi vázlat | `STATIC_SKIP` | — | Tisztán koncepcionális 2×2 hidraulikus/mechanikus blokkvázlat. |
| `fig_v3_2_1` | 4-paneles kinematikai elemzés (6-MR, jacking, szimmetria, burkoló) | `INTERACTIVE_2D_OVERLAY` | `V3_Fig02_01_Decoupled_6MR_Jacking_Envelope.m` | `MR_h0`, `MR_r0`, `alpha_MR`, `k_jack`, `v_ms`, `mu_0` |
| `fig_v3_2_2` | 3-paneles mélyelemzés (NR konvergencia, anti-tension, roll-MR) | `INTERACTIVE_2D_OVERLAY` | `V3_Fig02_02_AntiTension_RollMR_Shaping.m` | `k_r`, `d_clear`, `F_pre`, `phi_eps`, `k_jack_mr`, `dLLTD_k` |
| `fig_v3_3_1` | 7-DOF modális csillapítási plafon és gumiabroncs-túlélés | `INTERACTIVE_2D_OVERLAY` | `V3_Fig03_01_ModalDampingCeiling_TireSurvival.m` | `m_s`, `m_u`, `K_w`, `K_t`, `T`, `M_roll_g` |
| `fig_v3_3_2` | Castigliano Compliance Budget ($K_{r,\text{eff}}(k_{\text{att}})$) | `INTERACTIVE_2D_OVERLAY` | `V3_Fig03_02_Castigliano_Compliance.m` | `Kr_nom`, `t_j`, `k_att_req`, `pivot_share` |
| `fig_v3_4_1` | Hidraulikus R–I–C impedancia-spektrum $|Z_H(f)|$ és fázis | `INTERACTIVE_2D_OVERLAY` | `V3_Fig04_01_Hydraulic_RIC_Impedance.m` | `R_H`, `I_H`, `C_H` |
| `fig_v3_4_2` | $\text{N}_2$ akkumulátor $K_{\text{acc}}(x)$, $\beta_{\text{eff}}(P)$ és kavitáció | `INTERACTIVE_2D_OVERLAY` | `V3_Fig04_02_GasAccumulator_BulkModulus_Cavitation.m` | `P_sys`, `V_stat`, `A_p`, `n_poly`, `alpha_air`, `beta_hose`, `P_peak` |
| `fig_v3_5_1` | Tranziens $\text{LLTD}(t)$ szlalom-átmenet és fékezési bólintás | `INTERACTIVE_2D_OVERLAY` | `V3_Fig05_01_TransientLLTD_BrakePitch.m` | `LLTD_ss`, `dLLTD_tr`, `tau_tr`, `f_pitch`, `zeta_p`, `theta_ss` |
| `fig_v3_5_2` | Warp rezonancia $|G_{Fz,\text{warp}}(f)|$ és kerékvető-ütés | `INTERACTIVE_2D_OVERLAY` | `V3_Fig05_02_WarpResonance_CurbImpact.m` | `f_warp`, `zeta_warp`, `F_0`, `F_imp` |
| `fig_v3_6_1` | Skidpad roll-aerotérkép plató és CLT LLTD-eltolódás | `INTERACTIVE_2D_OVERLAY` | `V3_Fig06_01_SkidpadAero_CLT_LLTD.m` | `phi_plat`, `k_aero`, `lltd_0`, `clt_4c`, `clt_dec` |
| `fig_v3_7_1` | 3-paneles modális sweet-spot és ISO B Pareto-frontok | `INTERACTIVE_2D_OVERLAY` | `V3_Fig07_01_ModalSweetSpot_Pareto.m` | `T`, `zh_max`, `road_k`, `warp_k` |
| `fig_v3_7_2` | Nettó köridő-egyenleg $\Delta t_{\text{net}}$ hőtérkép és HIS súrlódás | `INTERACTIVE_NO_OVERLAY` | `V3_Fig07_02_LaptimeBalance_HIS_Friction.m` | `k_aero`, `k_mass`, `F_fric_max`, `k_fric` (2D `contourf` hőtérkép) |
| `fig_v3_8_1` | Hidraulikus $(P_0, V_0)$ tervezési ablak és bilineáris segédrugó | `INTERACTIVE_2D_OVERLAY` | `V3_Fig08_01_AccumulatorWindow_HelperSpring.m` | `dV_cm3`, `P_max`, `P_cav`, `K_m`, `K_hlp`, `d_hlp` |
| `fig_v3_9_1` | EUSAMA Roll és Heave/Pitch Pareto-burkolók | `INTERACTIVE_2D_OVERLAY` | `V3_Fig09_01_EUSAMA_Modal_Pareto.m` | `k_vc`, `zhop_lim`, `road_scale` |
| `fig_v3_9_2` | 16D DEFT-Funnel konvergencia és alacsony RC jacking-erő | `INTERACTIVE_2D_OVERLAY` | `V3_Fig09_02_DEFT_Convergence_LowRC_Jacking.m` | `m_tot`, `T`, `hRC_4c`, `hRC_dec`, `xtalk_0`, `tau_it` |
| `fig_v3_10_1` | Paraméteres zárt hurkú V-modell folyamatábra | `STATIC_SKIP` | — | Tisztán koncepcionális V-modell folyamatábra. |
| `fig_v3_10_2` | Monte Carlo hisztogram és szlalom IMU pályateszt-validáció | `INTERACTIVE_NO_OVERLAY` | `V3_Fig10_02_MonteCarlo_SlalomIMU.m` | `dh_mean`, `dh_std`, `h_lim`, `v_slal`, `imu_noise` (hisztogram) |

---

## 3. Ütemezési terv (B-fázis, 6 csomag)

A **Pilot** és a **Batch 1–6** elkészült és MATLAB R2026a-ban ellenőrzésre került — mindhárom kötet 100%-ban kész (**54 / 54 kész**, teljes 2-füles paraméter-dokumentációval).

| Csomag | Kötet & Fejezetek | Szkriptek száma | Állapot | Tartalom |
|---|---|---:|---|---|
| **Pilot (A-fázis)** | Vol I — Ch08 | 1 | **KÉSZ (1/1)** | `V1_Fig08_01_QuarterCar_FRF_ARMS.m` |
| **Batch 1** | Vol I — Ch01–Ch04 | 12 | **KÉSZ (12/12)** | `V1_Fig01_01` .. `V1_Fig04_04` (9 Overlay + 3 No-Overlay) |
| **Batch 2** | Vol I — Ch05–Ch09 | 10 | **KÉSZ (10/10)** | `V1_Fig05_01` .. `V1_Fig09_04` (9 Overlay + 1 No-Overlay, pilot kivételével) |
| **Batch 3** | Vol II — Ch01–Ch05 | 7 | **KÉSZ (7/7)** | `V2_Fig01_01` .. `V2_Fig05_01` (6 Overlay + 1 No-Overlay) |
| **Batch 4** | Vol II — Ch06–Ch10 | 8 | **KÉSZ (8/8)** | `V2_Fig06_01` .. `V2_Fig10_02` (6 Overlay + 2 No-Overlay) |
| **Batch 5** | Vol III — Ch01–Ch05 | 9 | **KÉSZ (9/9)** | `V3_Fig01_01` .. `V3_Fig05_02` (9 Overlay) |
| **Batch 6** | Vol III — Ch06–Ch10 | 7 | **KÉSZ (7/7)** | `V3_Fig06_01` .. `V3_Fig10_02` (5 Overlay + 2 No-Overlay) |
| **Összesen** | **Vol I–III** | **54** | **54 / 54 KÉSZ** | **45 Overlay + 9 No-Overlay (2-füles)** |
