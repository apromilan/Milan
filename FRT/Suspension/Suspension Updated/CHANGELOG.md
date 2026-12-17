# Suspension Updated — CHANGELOG és Rendszerszintű Összehasonlítás

Ez a mappa (`Suspension Updated/`) tartalmazza a teljes futómű-szimulációs környezet (`Suspension 2027`, `KinematicTools`, `Optimalization`, valamint `Clear_Outputs.bat`) irodalmi (Milliken RCVD, Mitchell SAE 2006-01-3617, Szűcs 2018, Chalmers 2018 Screw Axis Offset, Ericson, Veneri & Massaro 2020) és fizikai/matematikai audit alapján javított változatát.

> **Hatókör:** Az eredeti `Suspension 2027/`, `KinematicTools/`, `Optimalization/`, `validation/`, `KinematicTools_claude/` és `Könyvek/` mappák érintetlenek maradtak.

---

## 1. Számszerű Régi vs. Új Összehasonlítás (MATLAB batch ellenőrzés)

Minden módosított `.m` fájl (`23` db) `checkcode` szintaktikai ellenőrzése **0 hibával** lefutott.

### 1.1 Suspension 2027 (Alapértelmezett konfiguráció, `DAA`, `a_lat = 2.0 g`, `v_max = 120 km/h`)

| Metrika | Régi kód | Új (`Suspension Updated`) | Fizikai ok |
|---|---:|---:|---|
| Teljes tömeg `m_total` | `254.00 kg` | `254.47 kg` | `m_SM + 2*m_NSM_F + 2*m_NSM_R` pontos összeg |
| Rugózatlan CG magasság `h_CG_NSM` | `0.044 m` | `0.193 m` | 16"-os FS gumi dinamikus sugara |
| Teljes autó CG magasság `h_CG_total` | `0.273 m` | `0.274 m` | Konzisztens tömegsúlyozott átlag |
| Roll tehetetlenségi nyomaték `theta_x_CG` | `2.55 kg·m²` | `25.50 kg·m²` | Reális FS rugózott tömeg inercia |
| Össz roll-merevség `K_roll_tot` | `82,559.3 Nm/rad` | `52,900.9 Nm/rad` | Gumiabroncs soros roll-rugalmassága (`Krt`) |
| Egyensúlyi dőlésszög `phiF_deg` | `0.706°` | `1.093°` | Lágyabb effektív roll-merevség miatt |
| Roll sajátfrekvencia `f_roll` | `11.89 Hz` | `5.96 Hz` | Reális `theta_x_CG` + soros gumi |
| Jacking emelkedés `dh_jack` (`2.0 g`) | `3.83 mm` | `2.21 mm` | `m_SM` (nem `m_total`) és `Kh0` (nem `Kride`) |
| Max aero lesüllyedés `xaero_F_max` (`120 km/h`) | `23.79 mm` | `31.88 mm` | `+8.09 mm` gumiabroncs-kompresszió (`xt`) |
| Min hasmagasság `h_min_F` (`120 km/h`) | `10.21 mm` | `2.12 mm` | Gumi-squat figyelembevétele |
| Szlalom fáziskésés `lag_deg` | `8.46°` | `0.20°` | Csillapító terhelésátadása `(1 + 2i·ζ·r)` |

### 1.2 KinematicTools (`DAA_Front` és `Multilink_Front`)

| Metrika | Régi kód | Új (`Suspension Updated`) | Fizikai ok |
|---|---:|---:|---|
| DAA Roll `+3°` `RC_Y` | `104.46 mm` | `77.03 mm` | Világ-koordinátás WC transzformáció + 3D Chalmers `kt_rc_3d` |
| DAA Roll `+3°` `RC_Z` | `82.27 mm` | `78.52 mm` | Pontos 3D FVIC / Screw Axis Offset |
| ML Roll `+3°` `RC_Y` | `313.54 mm` | `76.92 mm` | A régi kód >3× túlbecsülte az Y eltolódást |
| ML Roll `+3°` `RC_Z` | `57.94 mm` | `78.59 mm` | Összhangban a DAA és az Optimalization értékkel |
| DAA Kormányzás `+20 mm` Scrub | `2.51 mm` | `8.26 mm` | Kerék-koordinátás (`heading`/`transverse`) vetítés |
| ML Kormányzás `+20 mm` Camber | `2.024°` | `1.961°` | Pontos 3D `hypot(n_x, n_y)` normalizálás |
| Szakasztávolság (`[0,0]-[1,0]` és `[2,1]-[3,1]`) | `2.2361` | `1.4142` (`√2`) | Ericson-féle újraprojektálás |

### 1.3 Optimalization (`DAA_Front` és `Multilink_Front`)

| Metrika | Régi kód | Új (`Suspension Updated`) | Fizikai ok |
|---|---:|---:|---|
| DAA `+20 mm` bal / jobb Toe | `-14.380°` / `-15.085°` | `-14.380°` / `+15.085°` | Egységes `+ = toe out`, `- = toe in` konvenció (`is_left`) |
| DAA Ackermann% (`+20 mm`) | `84.91 %` (OptG) | `20.82 %` (Milliken) / `84.91 %` (OptG ref.) | Fő képlet: Milliken `(δ_in - δ_out)/(δ_ideal - δ_out)`, tájékoztatólag kiírva az OptimumG is |
| ML Statikus KPI / Caster | `11.92°` / `6.22°` | `12.32°` / `6.18°` | 6×6 csavar-Jakobi a 5-linkes felfüggesztésre |
| ML Statikus `RC_Z` | `67.83 mm` | `78.51 mm` | 6×6 heave csavar (`v_cp_h`) — megegyezik a `KinematicTools`-szal! |
| Lehetetlen `solve_circle_angle` | `0.000` (clamped) | `NaN` | Fizikailag lehetetlen háromszög jelzése |

---

## 2. Modulonkénti Részletes Változásnapló

### 2.1 `Suspension 2027`
Módosított fájlok:
- [sd_core_model.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m)
- [sd_params_io.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_params_io.m)
- [sd_run_calc.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_run_calc.m)
- [SpringDamper_Calc.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/SpringDamper_Calc.m)
- [springdamper_calc_df.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/springdamper_calc_df.m)
- [SpringDamper_Optimalization.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/SpringDamper_Optimalization.m)
- [RC_calc.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/RC_calc.m)

Javított hibák:
1. **S1 — Soros gumiabroncs roll-merevség (`roll_state`)**: `Kr = (Kr_susp * Krt) / (Kr_susp + Krt)`, ahol `Krt = 0.5 * K_Tire * T^2`.
2. **S2 — Jacking-modell (`model_mech`, `sd_run_calc`)**: `Fy_SM = m_SM * a_lat` használata `m_total` helyett, és tengely-szintű rugózási heave merevség (`Kh0`) használata `Kride_ax` helyett.
3. **S3 — Aero gumiabroncs-összenyomódás (`model_mech`, `evaluate`, `solution_extras`, `sd_run_calc`)**: `xt = F_down / (2 * K_Tire)` hozzáadva a hasmagasság-csökkenéshez és a dinamikus RC-magassághoz.
4. **S4 — Járműparaméterek konzisztenciája (`sd_params_io`, standalone scriptek)**: `m_total = 254.47 kg`, `h_CG_NSM = 0.193 m`, `h_CG_total = 0.274 m`, `theta_x_CG = 25.5 kg·m²`.
5. **S5 — Szlalom fáziskésés (`roll_dynamics`)**: `Hroll = (1 + 2i·ζ·r) / (1 - r² + 2i·ζ·r)` a csillapító azonnali terhelésátadása miatt.
6. **S6 — Tranziens RK4 és damper-löket (`sd_run_calc`, standalone scriptek)**: Valós `C_roll_LS_tot` használata `ZETA_ROLL_TRANSIENT` dummy helyett, csillapító terhelésátadás `C_roll * phi_dot` a tranziens `dFz`-ben, valamint `1 ./ MR` integrálása a damper-löketnél (`SpringDamper_Calc.m`, `springdamper_calc_df.m`, `SpringDamper_Optimalization.m`).

### 2.2 `KinematicTools`
Módosított fájlok:
- [kt_wc_in_current_chassis.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_wc_in_current_chassis.m), [kt_rc_3d.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_rc_3d.m), [kt_ic_sweep.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_ic_sweep.m), [kt_instant_centers.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_instant_centers.m), [kt_ml_local_ic.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_ml_local_ic.m), [kt_daa_axle.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_daa_axle.m) (validált Roll Center javítások)
- [kt_side_post.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_side_post.m)
- [kt_ml_wheel_params.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_ml_wheel_params.m)
- [kt_segment_distance.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_segment_distance.m)
- [kt_daa_axle_solve_side.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_daa_axle_solve_side.m)
- [kt_daa_wheel_params.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_daa_wheel_params.m)
- [kt_curve_specs.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_curve_specs.m)

Javított hibák:
1. **K1 — 3D Roll Center (`kt_wc_in_current_chassis`, `kt_rc_3d`)**: Világ-koordinátás WC transzformáció és pontos 3D Chalmers-féle `RC_Y`, `RC_Z` számítás.
2. **K2 — Droplink erő (`kt_side_post`)**: Virtuális munka elve alapján `droplink_force = pushrod_force * (arb_MR_droplink / pushrod_MR)`.
3. **K3 — Multilink camber és jobb oldali scrub/trail (`kt_ml_wheel_params`)**: `hypot(n(1), n(2))` alapú pontos camber és `if ~is_left, delta = -delta; end`.
4. **K4 — Szakasztávolság (`kt_segment_distance`)**: Ericson-féle újraprojektálás a határokra eső `sc`, `tc` paramétereknél.
5. **K5 — DAA kormányléc dőléskor (`kt_daa_axle_solve_side`)**: A `dy` kormányléc-elmozdulás a váz saját tengelye mentén transzformálódik (`move_ch(P0(7,:) + [0, dy, 0])`).
6. **K6 — DAA scrub/trail és mértékegység (`kt_daa_wheel_params`, `kt_curve_specs`)**: Kerék-koordinátás (`heading`/`transverse`) scrub/trail és `arb_MR` `[mm/°]` javítás.

### 2.3 `Optimalization`
Módosított fájlok:
- [opt_math_utils.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_math_utils.m)
- [opt_eval_state.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_eval_state.m)
- [opt_run_linkage.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_run_linkage.m)
- [opt_pro_run_linkage.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_pro_run_linkage.m)
- [opt_sweep_kinematics.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_sweep_kinematics.m)
- [opt_results_panel.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_results_panel.m)
- [opt_read_targets.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_read_targets.m)
- [opt_settings_metadata.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_settings_metadata.m)

Javított hibák:
1. **O1 — Lehetetlen körív-metszés (`opt_math_utils`)**: `|K/R| > 1` esetén `NaN` visszaadása néma clamping helyett.
2. **O2 — Jobb/bal oldal és toe konvenció (`opt_eval_state`)**: `is_left` detektálás, egységes `+ = toe out` / `- = toe in` és `+ = camber out` / `- = camber in` előjel mindkét oldalon, pontos érintkezési pont (`cp`), és jobb oldali `kpi`/`scrub` tükrözés.
3. **O3 — Multilink 6×6 csavar-Jakobi (`opt_eval_state`)**: Valódi 5-linkes kormánymű tengely (KPI, caster, scrub, trail) és heave csavar-Jakobi (`RC_Z`, anti-pitch).
4. **O4 — Dőléskori kormányléc (`opt_eval_state`)**: Váz-koordinátás `[0, dy, 0]` eltolás DAA és ML esetén is.
5. **O5 — Milliken Ackermann% (fő) + OptimumG referencia (`opt_math_utils`, `opt_run_linkage`, `opt_pro_run_linkage`, `opt_sweep_kinematics`, `opt_results_panel`, `opt_read_targets`, `opt_settings_metadata`)**: Az optimalizáló és az alapértelmezett `100%`-os célok a Milliken-féle `((δ_in - δ_out)/(δ_ideal - δ_out)) * 100` képletet használják (`0%` = párhuzamos, `100%` = tiszta Ackermann), míg a grafikonon és a `res.Ackermann_OptG` mezőben tájékoztatásképp az OptimumKinematics `(δ_in / δ_ideal) * 100` érték is megjelenik.
6. **O6 — Dőlés-sweep `RC_roll` és `pivot_z` (`opt_run_linkage`, `opt_sweep_kinematics`)**: `pivot_z_in = NaN` (statikus RC körüli dőlés) és számított `RC_roll`.

---

## 3. Validációs Terv (OptimumKinematics + ANSYS)

1. **OptimumKinematics kereszt-validáció**:
   - `DAA_Front` és `Multilink_Front` bekötési pontok exportálása OptimumKinematics-ba (`-30..+30 mm` heave, `-20..+20 mm` steer, `-3..+3°` roll).
   - Összevetendő görbék: `Camber`, `Toe`, `KPI`, `Caster`, `Scrub`, `Trail`, `RC_Y`, `RC_Z`, `Ackermann%`. Elfogadási kritérium: `|ΔAngle| < 0.05°`, `|ΔRC| < 1.0 mm`.
2. **ANSYS ARB-merevség iteráció**:
   - A `Suspension 2027` `handover_table` által adott cél `K_ARB` és `MR_ARB(z)` görbe alapján ANSYS Workbench-ben a blade + torziós rúd merevségének iterálása `±10°` csavarodásig, majd a kapott `F_droplink(s)` ellenőrzése a `KinematicTools` `droplink_force` eredményével.
