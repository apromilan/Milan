$ErrorActionPreference = 'Stop'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$chDir = "Suspension_Design_Handbook\Volume_II_Optimization_Methodologies\chapters"

$replacements = @(
    @{
        File = "V2_Ch01_Stiffness_Compliance_Sweet_Spot.md"
        Pattern = '(?m)^\[FIGURE V2-1\.1:[^\r\n]+\]\r?$'
        Block = "![V2-1.1. ábra](../figures/fig_v2_1_1.png)`r`n`r`n**V2-1.1. ábra:** Az ISO 8608 térbeli útegyenetlenség-spektrum `$G_d(n)$` (A–D osztályok) és a járműsebességtől függő időbeli gerjesztési spektrum `$S_h(f)$` (`$v = 10, 20, 30\text{ m/s}$`), kiemelve a Formula Student rugózott (`$2,5\text{–}4,5\text{ Hz}$`) és rugózatlan (`$13\text{–}18\text{ Hz}$`) sajátfrekvencia-sávjait."
    },
    @{
        File = "V2_Ch01_Stiffness_Compliance_Sweet_Spot.md"
        Pattern = '(?m)^\[FIGURE V2-1\.2:[^\r\n]+\]\r?$'
        Block = "![V2-1.2. ábra](../figures/fig_v2_1_2.png)`r`n`r`n**V2-1.2. ábra:** A merevség–rugalmasság *Sweet Spot* U-alakú összetett költségfüggvénye (`$J_{\text{track}}(K_w)$`) ISO B és C útfelületen, a versenyszám-függő `$\sigma_{F_z}$`–`$\Delta h_{\text{aero}}$` Pareto-front, valamint az Endurance `$(K_w, \zeta)$` kontúrtérkép a `$3\sigma_{F_z} \ge \bar{F}_z$` kerék-ugrálási tiltott zónával."
    },
    @{
        File = "V2_Ch02_Optimization_Paradigms.md"
        Pattern = '(?m)^\[FIGURE V2-2\.1:[^\r\n]+\]\r?$'
        Block = "![V2-2.1. ábra](../figures/fig_v2_2_1.png)`r`n`r`n**V2-2.1. ábra:** A *Top-Down* célérték-kaszkád, a közvetlen numerikus optimalizálás és a hibrid kétlépcsős paradigma összehasonlító blokkdiagramja, valamint a futómű-paraméterek (`$K_w$`, ARB-arány, `$\zeta$`, `$h_{RC}$`) elsőrendű (`$S_i$`) és interakciós (`$S_{Ti} - S_i$`) Sobol-érzékenységi indexei."
    },
    @{
        File = "V2_Ch02_Optimization_Paradigms.md"
        Pattern = '(?m)^\[FIGURE V2-2\.2:[^\r\n]+\]\r?$'
        Block = "![V2-2.2. ábra](../figures/fig_v2_2_2.png)`r`n`r`n**V2-2.2. ábra:** Kétkritériumú Pareto-front (mechanikai tapadásveszteség vs. platform-instabilitás) a célérték-kaszkád, a determinisztikus Pareto-optimum és a robusztus (`$\mathbb{E}[J] + \lambda\sigma[J]$`) munkapont összevetésével, valamint a Guiggiani-féle MAP stabilitási határ és a Milliken MMM-burkoló."
    },
    @{
        File = "V2_Ch03_Topology_DAA_vs_Multilink.md"
        Pattern = '(?m)^\[FIGURE V2-3\.1:[^\r\n]+\]\r?$'
        Block = "![V2-3.1. ábra](../figures/fig_v2_3_1.png)`r`n`r`n**V2-3.1. ábra:** Az elérhető `(KPI, Scrub Radius)` tervezési tér 10 hüvelykes 4WD agymotoros felniben, valamint a kormányzott kerékdőlés-változás (`$\Delta\gamma(\delta)$`) összevetése kettős keresztlengőkaros (DAA) és virtuális tengelycsapos 5-lengőkaros (Multilink) topológia esetén."
    },
    @{
        File = "V2_Ch03_Topology_DAA_vs_Multilink.md"
        Pattern = '(?m)^\[FIGURE V2-3\.2:[^\r\n]+\]\r?$'
        Block = "![V2-3.2. ábra](../figures/fig_v2_3_2.png)`r`n`r`n**V2-3.2. ábra:** Oldalirányú és fékezési terhelés alatti elasztokinematikai kerékösszetartás- (*compliance toe*) és kerékdőlés-változás, valamint gömbfej-holtjáték érzékenység DAA és 5-lengőkaros Multilink futóművekben."
    },
    @{
        File = "V2_Ch04_Track_Width_Footprint_Optimization.md"
        Pattern = '(?m)^\[FIGURE V2-4\.1:[^\r\n]+\]\r?$'
        Block = "![V2-4.1. ábra](../figures/fig_v2_4_1.png)`r`n`r`n**V2-4.1. ábra:** A Formula Student nyomtáv-paradoxon: a stabilizáló oldalgyorsulási határ (`$a_{y,\max}(T)$`) és a szlalom effektív ívsugár (`$R_{\text{eff}}(T)$`) szembenállása, valamint a normalizált versenyszám-köridők és összpontszám alakulása a nyomtáv (`$T$`) függvényében."
    },
    @{
        File = "V2_Ch05_Global_Stiffness_Compliance_Budget.md"
        Pattern = '(?m)^\[FIGURE V2-5\.1:[^\r\n]+\]\r?$'
        Block = "![V2-5.1. ábra](../figures/fig_v2_5_1.png)`r`n`r`n**V2-5.1. ábra:** A váz csavarási merevségének (`$K_{\text{ch}}$`) csökkenő hozadék töréspontja (*knee*, `$K_{\text{ch}}/K_{\varphi,\text{tot}} \approx 5\text{–}8$`) a TLLTD-hangolhatóságra, valamint a tömegkötött Lagrange-optimális *Compliance Budget* szétosztása az alrendszerek között."
    },
    @{
        File = "V2_Ch06_spring_wheel_rate_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-6\.2:[^\r\n]+\]\r?$'
        Block = "![V2-6.1. ábra](../figures/fig_v2_6_1.png)`r`n`r`n**V2-6.1. ábra:** Guiggiani-féle `$( \rho, \eta )$` modális frekvencia-szeparációs térkép a `$\rho \approx 1, \eta \approx 1$` elfajult zóna kiemelésével, valamint az Olley-féle *Flat Ride* bólintás-lecsengési fázisszinkronizáció bukkanó áthaladáskor (`$v = 16\text{ m/s}$`, `$L = 1,55\text{ m}$`)."
    },
    @{
        File = "V2_Ch06_spring_wheel_rate_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-6\.1:[^\r\n]+\]\r?$'
        Block = "![V2-6.2. ábra](../figures/fig_v2_6_2.png)`r`n`r`n**V2-6.2. ábra:** Aero-platform rugóút-keret (*Travel Budget*) sávdiagram (`$h_0 = 32\text{ mm}$`, `$h_{\text{stall}} = 12\text{ mm}$`) három beállításra, valamint lineáris és progresszív + *packer/bump-stop* kerékerő (`$F_w(z_w)$`) és pillanatnyi merevség (`$K_w(z_w)$`) karakterisztikák."
    },
    @{
        File = "V2_Ch07_roll_center_roll_axis_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-7\.1:[^\r\n]+\]\r?$'
        Block = "![V2-7.1. ábra](../figures/fig_v2_7_1.png)`r`n`r`n**V2-7.1. ábra:** A *Roll Center* magasság (`$h_{RC}$`) kompromisszuma: a geometriai súlyátvitel arány (*Geo Share*) és a karosszéria-dőlésszög (`$\varphi$`) csökkenése, illetve a *jacking*-emelkedés (`$\Delta z_{\text{jack}}$`) növekedése `1,8 g` oldalgyorsulásnál, kijelölve a `20–45 mm`-es FS optimális sávot."
    },
    @{
        File = "V2_Ch07_roll_center_roll_axis_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-7\.2:[^\r\n]+\]\r?$'
        Block = "![V2-7.2. ábra](../figures/fig_v2_7_2.png)`r`n`r`n**V2-7.2. ábra:** Kétdimenziós *Roll Center* migrációs pályák `$\varphi \in [-2,5^\circ; +2,5^\circ]$` dőlés alatt, valamint a `$h_{RC}(z_w)$` magasság süllyedése szimmetrikus berugózás (aero leszorítás és fékezés) során konvencionális DAA, optimalizált DAA és zéró-jacking 5-lengőkaros Multilink topológiákra."
    },
    @{
        File = "V2_Ch08_arb_decoupled_heave_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-8\.1:[^\r\n]+\]\r?$'
        Block = "![V2-8.1. ábra](../figures/fig_v2_8_1.png)`r`n`r`n**V2-8.1. ábra:** Az elérhető `$(K_{\text{heave}}, K_\varphi)$` tervezési tér konvencionális ARB-vel és szétválasztott (*decoupled*) architektúrával, valamint a belső kerék talajterhelésének (`$F_{z,\text{in}}$`) lecsökkenése `15 mm`-es egykerekes kerékvetőn `1,6 g` kanyarodás közben a `$K_{\text{ARB}}/K_w$` arány függvényében."
    },
    @{
        File = "V2_Ch09_damping_optimization_damper_architectures.md"
        Pattern = '(?m)^\[FIGURE V2-9\.1:[^\r\n]+\]\r?$'
        Block = "![V2-9.1. ábra](../figures/fig_v2_9_1.png)`r`n`r`n**V2-9.1. ábra:** A négy fő Formula Student lengéscsillapító-architektúra (klasszikus 4-sarkos, 3-damperes `+Heave`, 2-damperes teljesen szétválasztott, hidraulikus *interconnected*) modális erőfolyam-sémája (*Heave/Pitch*, *Roll*, *Warp*) és összehasonlító értékelése."
    },
    @{
        File = "V2_Ch09_damping_optimization_damper_architectures.md"
        Pattern = '(?m)^\[FIGURE V2-9\.3:[^\r\n]+\]\r?$'
        Block = "![V2-9.2. ábra](../figures/fig_v2_9_2.png)`r`n`r`n**V2-9.2. ábra:** A nemlineáris áttételi viszony (`$MR(z_w)$`) négyzetes csillapítási skálázása és a `$v_{w,\text{knee}}$` töréspont eltolódása kerékszinten, valamint a soros beépítési merevség (`$K_{\text{install}}$`) okozta nagyfrekvenciás csillapítási hatékonyságvesztés a `13 Hz`-es kerék-hop tartományban."
    },
    @{
        File = "V2_Ch09_damping_optimization_damper_architectures.md"
        Pattern = '(?m)^\[FIGURE V2-9\.2:[^\r\n]+\]\r?$'
        Block = "![V2-9.3. ábra](../figures/fig_v2_9_3.png)`r`n`r`n**V2-9.3. ábra:** Elérhető `$(\zeta_{\text{heave}}, \zeta_{\text{roll}})$` modális csillapítási tartományok és a tapadás-ingadozás (`$\sigma_{F_z}/F_{z0}$`) vs. dőlés-beállási idő (`$t_{\text{settle}}$`) Pareto-front összevetése 4-sarkos, 3-damperes és teljesen szétválasztott (*decoupled*) architektúrákra."
    },
    @{
        File = "V2_Ch10_coupled_multi_parameter_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-10\.1:[^\r\n]+\]\r?$'
        Block = "![V2-10.1. ábra](../figures/fig_v2_10_1.png)`r`n`r`n**V2-10.1. ábra:** A háromszintű beágyazott (*Tri-Level Nested*) Formula Student futómű-optimalizálási architektúra: 1. szint (architektúra és járműcsomag), 2. szint (kinematikai *hardpoint*, RC és `$MR(z)$` szintézis), 3. szint (beállítás, Monte Carlo robusztussági szűrő és iteratív fixpont-visszacsatolás)."
    },
    @{
        File = "V2_Ch10_coupled_multi_parameter_optimization.md"
        Pattern = '(?m)^\[FIGURE V2-10\.2:[^\r\n]+\]\r?$'
        Block = "![V2-10.2. ábra](../figures/fig_v2_10_2.png)`r`n`r`n**V2-10.2. ábra:** A szekvenciális (csatolatlan) tervezés és a relaxált csatolt fixpont-iteráció konvergencia-összehasonlítása, valamint a Monte Carlo robusztussági eloszlás (`$N = 4000$`, `$\pm 15\%$` paraméterzaj): determinisztikus perem-optimum (aero *stall*-tüskével) vs. robusztus `$\mathbb{E}[J] + \lambda\sigma[J]$` optimum."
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
        Write-Host "  [SKIP] Already replaced or not found in $($r.File)"
    }
}

$leftover = Get-ChildItem "$chDir\V2_Ch*.md" | Select-String -Pattern "\[FIGURE V2-"
Write-Host "=== Total replaced: $count / 18 | Remaining placeholders: $($leftover.Count) ==="
