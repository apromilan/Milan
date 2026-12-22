$ErrorActionPreference = 'Stop'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$chDir = "Suspension_Design_Handbook\Volume_III_Decoupled_Hydraulic\chapters"

$replacements = @(
    @{
        File = "V3_Ch01_modal_foundations_taxonomy.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-1\.1:.*?\]\r?\n```'
        Block = "![V3-1.1. ábra](../figures/fig_v3_1_1.png)`r`n`r`n**V3-1.1. ábra:** A négy-sarkos futómű matematikai korlátai: (a) az elérhető `$(K_h, K_{\varphi,\text{susp}})$` merevségi sík (`$T = 1.20\text{ m}$`) a negatív ARB zónával és a Formula Student első (`$68.3\text{ N/mm}$`, `$290\text{ Nm/}^\circ$`) és hátsó (`$82.8\text{ N/mm}$`, `$290\text{ Nm/}^\circ$`) munkapontokkal; (b) a 7-DOF `$(\zeta_h, \zeta_\varphi)$` csillapítási sík a négy-sarkos 1D kényszergörbével és a szétválasztott 2D tartománnyal (Peixoto, 2026 alapján)."
    },
    @{
        File = "V3_Ch01_modal_foundations_taxonomy.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-1\.2:.*?\]\r?\n```'
        Block = "![V3-1.2. ábra](../figures/fig_v3_1_2.png)`r`n`r`n**V3-1.2. ábra:** Futómű-architektúrák rendszerszintű elvi kapcsolási vázlata: (a) 4-sarkos + ARB; (b) 2-módusú mechanikus szétválasztás (aszimmetrikus bellcrank + *anti-tension* / lépcsős tengely); (c) roll-síkú Kinetic H2 kétkörös HIS; (d) 4-módusú AMZ / hibrid központi úszókaros HIS, színkódolt modális erőfolyamokkal."
    },
    @{
        File = "V3_Ch02_mechanical_decoupled_kinematics.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-2\.2:.*?\]\r?\n```'
        Block = "![V3-2.1. ábra](../figures/fig_v3_2_1.png)`r`n`r`n**V3-2.1. ábra:** Mechanikus szétválasztott futómű kinematikai elemzése: (a) 6-MR görbék (`$MR_h(z_w)$`, `$MR_r(\varphi)$` és egyéni roll-MR görbeformálás); (b) másodrendű elasztikus jacking parabola és szétválasztási hatásfok (`$\eta_{\text{dec}} > 98.5\%$`); (c) egykerekes gerjesztés bal/jobb szimmetria-ellenőrzése; (d) sebesség-skálázott (`$v^2$`) kombinált súrlódási ellipszis kerékút-burkolója a naiv lineáris összeggel összevetve."
    },
    @{
        File = "V3_Ch02_mechanical_decoupled_kinematics.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-2\.3:.*?\]\r?\n```'
        Block = "![V3-2.2. ábra](../figures/fig_v3_2_2.png)`r`n`r`n**V3-2.2. ábra:** Mechanikus szétválasztás mélyelemzése: (a) a kétlépcsős 3D Newton–Raphson pushrod-kényszer konvergenciája (`$< 10^{-10}$`); (b) külső *anti-tension* szerkezet nulla-átmeneti karakterisztikája (ideális vs. `$0.5\text{ mm}$` holtsáv vs. `$150\text{ N}$` előfeszítés és `$\tanh$` simítás); (c) egyéni roll-MR görbeformálás (`$\alpha_{MR} > 0$` vs. `$\alpha_{MR} < 0$`) hatása az elasztikus jackingre és a dinamikus LLTD-eltolásra."
    },
    @{
        File = "V3_Ch03_modal_dynamics_compliance.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-3\.1:.*?\]\r?\n```'
        Block = "![V3-3.1. ábra](../figures/fig_v3_3_1.png)`r`n`r`n**V3-3.1. ábra:** 7-DOF modális dinamikai korlátok (Peixoto, 2026 alapján): (a) modális csillapítási tényezők (`$\zeta_{\text{heave}}, \zeta_{\text{pitch}}, \zeta_{\text{hop,max}}$`) a kerékre redukált `$c_{h,F}$` függvényében a `$\zeta_{h,\max} = 0.524$` plafonnal és a `$\zeta_{\text{hop}} = 1.0$` határral; (b) a soros gumiabroncs-túlélési hányad (`$\eta_{\varphi,\text{tire}}$`) és a szükséges `$K_{\varphi,\text{susp}}$` a roll-gradiens célérték függvényében."
    },
    @{
        File = "V3_Ch03_modal_dynamics_compliance.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-3\.2:.*?\]\r?\n```'
        Block = "![V3-3.2. ábra](../figures/fig_v3_3_2.png)`r`n`r`n**V3-3.2. ábra:** Szerkezeti *Compliance Budget* elemzés (Peixoto, 2026, Ch. 7.3 alapján): (a) zárt alakú Castigliano ride-rate érzékenység (`$K_{r,\text{eff}}$` és relatív veszteség) a monocoque bekötési merevség (`$k_{\text{att}}$`) függvényében a `$19\,400\text{ N/mm}$`-es követelménnyel; (b) a heave erőút rugalmassági keretének megoszlása a `91.2%`-os pivot-tartó dominancia kiemelésével."
    },
    @{
        File = "V3_Ch04_hydraulic_circuits_fluid_thermo.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-4\.1:.*?\]\r?\n```'
        Block = "![V3-4.1. ábra](../figures/fig_v3_4_1.png)`r`n`r`n**V3-4.1. ábra:** Hidraulikusan összekapcsolt futóművek kapcsolási és impedancia-elemzése: (a) a Carlomagno (2020) hibrid folyadék–mechanikai úszókaros HIS és a Kinetic H2 keresztkötésű körtopológia elvi kapcsolási vázlata; (b) az `$R\text{–}I\text{–}C$` hidraulikus impedancia-analógia frekvenciafüggő `$|Z_H(f)|$` spektruma az `$I_H\text{–}C_H$` rezonanciával."
    },
    @{
        File = "V3_Ch04_hydraulic_circuits_fluid_thermo.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-4\.2:.*?\]\r?\n```'
        Block = "![V3-4.2. ábra](../figures/fig_v3_4_2.png)`r`n`r`n**V3-4.2. ábra:** Hidraulikus folyadékmechanikai és termodinamikai jelenségek (FS skála): (a) nitrogén gázakkumulátor progresszív `$K_{\text{acc}}(x)$` merevsége izotermikus (`$n=1.0$`) és adiabatikus (`$n=1.4$`) esetben; (b) az effektív kompressziós modulus (`$\beta_{\text{eff}}(P)$`) zuhanása bezárt levegő (`$\alpha_{\text{air}}$`) és gumi vs. PTFE tömlő mellett; (c) kerékvető-ütés tranziens csúcsnyomása és kavitációs nyomáspadlója."
    },
    @{
        File = "V3_Ch05_modal_damping_transient.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-5\.1:.*?\]\r?\n```'
        Block = "![V3-5.1. ábra](../figures/fig_v3_5_1.png)`r`n`r`n**V3-5.1. ábra:** Tranziens terhelésátadás és bólintás-csillapítás (Peixoto, 2026; Ventura Lecha, 2025 alapján): (a) tranziens első `$\text{LLTD}(t)$` három roll-damper elosztásra (`30/70`, `50/50`, `70/30`) és a C3 R8 aszimmetrikus szlalom erőcsúcs vs. szimmetrikus C3 R3 / C8 R8; (b) fékezési bólintási válasz `$\theta(t)$` `$600\text{ Nm}$` lépcsőre induló és optimált szelepeléssel."
    },
    @{
        File = "V3_Ch05_modal_damping_transient.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-5\.2:.*?\]\r?\n```'
        Block = "![V3-5.2. ábra](../figures/fig_v3_5_2.png)`r`n`r`n**V3-5.2. ábra:** Hidraulikus warp-rezonancia és rotációs warp-csillapítás: (a) normalizált warp kerékterhelés-átviteli függvény `$|G_{F_z,\text{warp}}(f)|$` csillapítatlan HIS (`~10 Hz` sportautó / `~17.5 Hz` FS) és rotációs warp-damper (`$\zeta_{\text{warp}} = 0.30$`) esetén; (b) egykerekes kerékvető-ütés utáni `$F_z(t)$` lecsengés."
    },
    @{
        File = "V3_Ch06_aero_warp_packaging_fs.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-6\.1:.*?\]\r?\n```'
        Block = "![V3-6.1. ábra](../figures/fig_v3_6_1.png)`r`n`r`n**V3-6.1. ábra:** Aerodinamikai roll-érzékenység és keresztterhelés (CLT): (a) Skidpad roll-aerotérkép platója (`$\Delta(C_L A)$` a `1.0–1.5°`-os zónában) és a soros gumiabroncs-túlélési hányad; (b) a keresztterhelés (`$\text{CLT}$`) okozta effektív első LLTD-eltolódás kormányszög függvényében 4-sarkos, 2-módusú decoupled és 4-módusú HIS esetén."
    },
    @{
        File = "V3_Ch07_modal_sweetspot_selection.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-7\.1:.*?\]\r?\n```'
        Block = "![V3-7.1. ábra](../figures/fig_v3_7_1.png)`r`n`r`n**V3-7.1. ábra:** Elérhető modális terek és Pareto-frontok: (a) `$(K_h, K_\varphi)$` merevségi tér a negatív ARB zónával; (b) `$(\zeta_h, \zeta_\varphi)$` csillapítási tér az aero (`0.41; 0.92`) és grip (`0.24; 0.37`) optimumokkal; (c) `$(\sigma_{h,\text{ride}}, \sigma_{\Delta F_z})$` Pareto-frontok ISO B útfelületen 4-sarkos, 2-módusú decoupled és 4-módusú HIS rendszerekre."
    },
    @{
        File = "V3_Ch07_modal_sweetspot_selection.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-7\.2:.*?\]\r?\n```'
        Block = "![V3-7.2. ábra](../figures/fig_v3_7_2.png)`r`n`r`n**V3-7.2. ábra:** Kvantitatív nettó köridő-egyenleg (`$\Delta t_{\text{net}}$`, FS `~250 kg` modell): (a) 2-módusú mechanikus decoupled vs. 4-sarkos + ARB `$\Delta t_{\text{net}}(C_L A, \Delta m)$` kontúrtérkép a megtérülési határvonallal és a Peixoto (2026) munkaponttal; (b) 4-módusú HIS érzékenysége az útfelületre (ISO A–C) és a tömítési súrlódásra (`$F_{\text{fric}}$`)."
    },
    @{
        File = "V3_Ch08_stiffness_accumulator_opt.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-8\.1:.*?\]\r?\n```'
        Block = "![V3-8.1. ábra](../figures/fig_v3_8_1.png)`r`n`r`n**V3-8.1. ábra:** Hidraulikus és mechanikus rugóméretezési tervezési ablakok: (a) FS hidraulikus `$(P_0, V_0)$` akkumulátor-ablak a négy aktív korláttal (kavitáció, csúcsnyomás, membrán-felülés, termikus drift) és az FS optimummal; (b) CAT17x bilineáris főrugó + segédrugó `$F(x)$` karakterisztika (`$K_m = 61.3\text{ N/mm}$`, `$K_{\text{hlp}} = 12\text{ N/mm}$`)."
    },
    @{
        File = "V3_Ch09_damping_rocker_topology_opt.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-9\.1:.*?\]\r?\n```'
        Block = "![V3-9.1. ábra](../figures/fig_v3_9_1.png)`r`n`r`n**V3-9.1. ábra:** Kétlépcsős EUSAMA csillapítás-optimalizálási Pareto-burkolók (Ventura Lecha, 2025 alapján): (a) Roll EUSAMA (`$\text{RMS}(\varphi)$` vs. `$\text{RMS}(\Delta F_{z,\text{roll}})$`) VC01–VC03 szelepcsaládokra a C3 R8 $\to$ F: C3R3 / R: C8R8 átmenettel; (b) Heave/Pitch EUSAMA a VC01 dominanciával és a fékezési finomhangolással (F: C7R9 / R: C7R10)."
    },
    @{
        File = "V3_Ch09_damping_rocker_topology_opt.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-9\.2:.*?\]\r?\n```'
        Block = "![V3-9.2. ábra](../figures/fig_v3_9_2.png)`r`n`r`n**V3-9.2. ábra:** Kinematikai optimalizálás és alacsony Roll Center szinergia: (a) 16-változós DEFT-Funnel bellcrank-optimalizálás konvergenciája (`$\varepsilon_{\text{xtalk}} \to 0.05\text{ mm}$`, `$\eta_{\text{dec}} > 98.5\%$`); (b) alacsonyabb Roll Center stratégia (`$h_{RC} = 12/42\text{ mm}$` vs. `$45/63\text{ mm}$`) hatása a nettó jacking-erőre (`$F_{\text{jack}}(a_y)$`)."
    },
    @{
        File = "V3_Ch10_closed_loop_verification_validation.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-10\.1:.*?\]\r?\n```'
        Block = "![V3-10.1. ábra](../figures/fig_v3_10_1.png)`r`n`r`n**V3-10.1. ábra:** Paraméteres, célérték-propagáló zárt hurkú V-modell folyamatábra: központi adatbázis és Monte Carlo kapu, tervezési bal ág (7–9. fejezet), gyártási csúcs, valamint többszintű V&V jobb ág (Abaqus VEM, ADAMS/Car & Simscape, próbapad, FS pályateszt) zárt telemetriai visszacsatolással."
    },
    @{
        File = "V3_Ch10_closed_loop_verification_validation.md"
        Pattern = '(?s)```text\r?\n\[FIGURE V3-10\.2:.*?\]\r?\n```'
        Block = "![V3-10.2. ábra](../figures/fig_v3_10_2.png)`r`n`r`n**V3-10.2. ábra:** Robusztussági és pályateszt-validáció: (a) Monte Carlo (`$N = 1000$`) robusztussági hisztogram az első fékezési hasmagasság-tartalékra (`$99.3\%$` megfelelés a `$30\text{ mm}$`-es határon belül); (b) `$10\text{ m}$` bójatávolságú szlalom (`$45\text{ km/h}$`) ADAMS/Car szimuláció vs. szűrt MPU-6050 IMU legyezési szögsebesség (`$r(t)$`, Xu et al., 2025 alapján)."
    }
)

$count = 0
foreach ($r in $replacements) {
    $path = Join-Path $chDir $r.File
    $text = [System.IO.File]::ReadAllText($path, $utf8NoBom)
    if ($text -match $r.Pattern) {
        $blk = $r.Block
        $text = [regex]::Replace($text, $r.Pattern, { param($m) $blk })
        [System.IO.File]::WriteAllText($path, $text, $utf8NoBom)
        $count++
        Write-Host "  [OK] Replaced in $($r.File)"
    } else {
        Write-Host "  [SKIP] Not found or already replaced in $($r.File)"
    }
}

$leftover = Get-ChildItem "$chDir\V3_Ch*.md" | Select-String -Pattern "\[FIGURE V3-"
Write-Host "=== Total replaced: $count / 18 | Remaining placeholders: $($leftover.Count) ==="
