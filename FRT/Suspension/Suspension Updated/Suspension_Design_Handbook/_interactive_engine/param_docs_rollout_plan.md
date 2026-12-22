# „Paraméterek magyarázata” Fül — 3-Kötetes Bevezetési Terv (*Rollout Plan*)

Ez a dokumentum rögzíti a `Suspension_Design_Handbook/` interaktív MATLAB R2026a ábrakészletének 2-füles (`Diagram és vezérlés` + `Paraméterek magyarázata`) bővítési ütemtervét.

---

## 1. Jelenlegi állapot és kötet-összesítő

| Kötet | Szkript mappa | Meglévő szkriptek | Tervezett (még nem generált) | Kész (`Tab 2` kitöltve) | Hátralévő frissítés |
|---|---|---:|---:|---:|---:|
| **I. kötet** | `Volume_I_Suspension_Design/plots/script/` | **23** | 0 | **23** *(100% KÉSZ)* | **0** |
| **II. kötet** | `Volume_II_Optimization_Methodologies/plots/script/` | **15** | 0 | **15** *(100% KÉSZ)* | **0** |
| **III. kötet** | `Volume_III_Decoupled_Hydraulic/plots/script/` | **16** | 0 | **16** *(100% KÉSZ)* | **0** |
| **ÖSSZESEN** | — | **54** | **0** | **54** *(100% KÉSZ, 285 param.)* | **0** |

> **Visszafelé kompatibilitás:** A megújult `_interactive_engine/ihb_launch.m` és `ihb_param_docs_html.m` minden meglévő szkripttel hibamentesen működik akkor is, ha a `spec.overview` / `spec.chapterRef` és a paraméterek `description`, `effect_up`, `effect_down`, `fs_note` mezői még nincsenek kitöltve (automatikusan megjeleníti a paraméterek nevét, mértékegységét, alapértékét és csúszkatartományát).

---

## 2. Frissítési csomagok (*Batches*, 10–15 szkript / csomag)

### Pilot (1. lépés — KÉSZ)
- **I. kötet, 8. fejezet (1 szkript):**
  1. `Volume_I_Suspension_Design/plots/script/V1_Fig08_01_QuarterCar_FRF_ARMS.m` *(aranyminta: 2 alábra, 6 paraméter teljes magyar dokumentációval, `checkcode` 0 hiba, automatizált füstteszt sikeres)*

---

### Batch 1 — I. kötet, 1–4. fejezet (12 szkript — KÉSZ, 12/12 ellenőrizve)
1. `V1_Fig01_01_GG_and_SpeedRadius.m`
2. `V1_Fig01_02_Track_Wheelbase_Tradeoff.m`
3. `V1_Fig01_03_YawInertia_Breakdown.m`
4. `V1_Fig02_01_Tire_Brush_MagicFormula.m`
5. `V1_Fig02_02_Tire_LoadSensitivity.m`
6. `V1_Fig03_01_LoadTransfer_StepResponse.m`
7. `V1_Fig03_02_ChassisTorsion_LLTD_Window.m`
8. `V1_Fig03_03_Milliken_Moment_Method.m`
9. `V1_Fig04_01_AeroMap_RideHeight.m`
10. `V1_Fig04_02_AeroBalance_WingTipDrop.m`
11. `V1_Fig04_03_AeroSquat_RideHeight.m`
12. `V1_Fig04_04_ARMS_vs_AeroSquat_Pareto.m`

---

### Batch 2 — I. kötet, 5–9. fejezet (10 szkript — KÉSZ, 10/10 ellenőrizve)
1. `V1_Fig05_01_RideFreq_FlatRide.m`
2. `V1_Fig05_02_RollStiffness_SeriesTire.m`
3. `V1_Fig05_03_Pro3Pillar_ConfigComparison.m`
4. `V1_Fig06_01_Pushrod_Pullrod_Angle.m`
5. `V1_Fig06_02_MotionRatio_WheelRate.m`
6. `V1_Fig07_02_BladeARB_Stiffness.m`
7. `V1_Fig08_02_DamperFV_SlalomTransient.m`
8. `V1_Fig09_02_SteerCamber_Ackermann.m`
9. `V1_Fig09_03_RollCenter_Migration.m`
10. `V1_Fig09_04_AntiDive_Caster_BumpSteer.m`

---

### Batch 3 — II. kötet, 1–10. fejezet (15 szkript — KÉSZ, 15/15 ellenőrizve)
1. `V2_Fig01_01_ISO8608_RoadPSD.m`
2. `V2_Fig01_02_SweetSpot_Pareto_Map.m`
3. `V2_Fig02_02_ParetoFront_MMM_Envelopes.m`
4. `V2_Fig03_01_DAA_vs_Multilink_Camber.m`
5. `V2_Fig03_02_Compliance_FreePlay.m`
6. `V2_Fig04_01_TrackWidth_Paradox.m`
7. `V2_Fig05_01_ChassisKnee_ComplianceBudget.m`
8. `V2_Fig06_01_GuiggianiMap_FlatRide.m`
9. `V2_Fig06_02_TravelBudget_NonlinearSpring.m`
10. `V2_Fig07_01_RollCenter_Jacking_Tradeoff.m`
11. `V2_Fig07_02_RollCenter_2D_Migration.m`
12. `V2_Fig08_01_HeaveRoll_Region_InnerLift.m`
13. `V2_Fig09_02_Damper_MR2_InstallStiffness.m`
14. `V2_Fig09_03_ModalDamping_Space_Pareto.m`
15. `V2_Fig10_02_FixedPoint_MonteCarlo.m`

---

### Batch 4 — III. kötet, 1–10. fejezet (16 szkript — KÉSZ, 16/16 ellenőrizve)
A III. kötet összes (16 db) interaktív szkriptje elkészült a `Volume_III_Decoupled_Hydraulic/plots/script/` mappába teljes 2-füles paraméter-dokumentációval (`overview`, `chapterRef`, `description`, `effect_up`, `effect_down`, `fs_note`) és a `vol3_nomenclature_addendum.md` jelöléseivel összhangban:
- **4A alcsomag (Ch01–Ch05, 9 szkript — KÉSZ, 9/9 PASS, 46 paraméter):** `V3_Fig01_01` .. `V3_Fig05_02`
- **4B alcsomag (Ch06–Ch10, 7 szkript — KÉSZ, 7/7 PASS, 33 paraméter):** `V3_Fig06_01` .. `V3_Fig10_02`

---

## 3. Minőségbiztosítás minden csomag után
Minden csomag frissítése után az alábbi automatizált MATLAB R2026a ellenőrzés fut le:
1. `checkcode` — 0 hiba / 0 figyelmeztetés minden módosított `.m` fájlra.
2. Headless (`'Visible', 'off'`) példányosítás minden csomagbeli szkriptre — 2 fül megléte, `uihtml` betöltése, összes paraméterkártya száma megegyezik `numel(spec.params)`-szal, nincs átalakítatlan TeX-szimbólum az HTML-ben.
3. Nomenklatúra-konzisztencia ellenőrzése a `nomenclature.md` és `vol3_nomenclature_addendum.md` alapján.
