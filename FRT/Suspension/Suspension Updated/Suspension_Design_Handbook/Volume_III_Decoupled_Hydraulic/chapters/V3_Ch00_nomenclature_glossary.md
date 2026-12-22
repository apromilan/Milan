# 0. fejezet: Koordinátarendszer, Teljes Jelölésrendszer, Rövidítések és Műszaki Fogalomtár
*(Coordinate Frame, Complete Nomenclature, Acronyms & Detailed Technical Glossary)*

> **Konzisztencia-garancia:** Jelen fejezet összefoglalja a **III. kötet** (1–10. fejezet) valamennyi egyenletében és táblázatában szereplő matematikai szimbólumot, rövidítést és műszaki alapfogalmat, maradéktalanul összehangolva az **I. és II. kötet** egységes ISO 8855 koordinátarendszerével és előjelkonvencióival.

---

## 0.1 Koordinátarendszer, Előjelkonvenciók és Forrás-transzformációs Útmutató

### 0.1.1 Egységes ISO 8855 jobbsodrású jármű-koordinátarendszer

A teljes kézikönyv-sorozatban (I., II. és III. kötet) az alábbi jobbsodrású Descartes-féle koordinátarendszer és mozgási előjelkonvenció érvényes:

| Tengely / Mennyiség | Pozitív ($+$) irány / jelentés | Forgási szabadságfok / megjegyzés | Mértékegység |
|---|---|---|---|
| **$+X$ (Hossztengely)** | Előre (menetirány) | **Roll ($\varphi$):** jobb kanyarban a karosszéria balra dől ($\varphi > 0$) | m, $^\circ$ / rad |
| **$+Y$ (Kereszttengely)** | Balra (menetirány szerinti bal oldal) | **Pitch ($\theta$):** fékezéskor az orr süllyed ($\theta > 0$); gyorsításkor emelkedik ($\theta < 0$) | m, $^\circ$ / rad |
| **$+Z$ (Függőleges tengely)** | Függőlegesen felfelé ($Z = 0$ talaj) | **Yaw ($\psi$):** balra fordulás $\psi > 0$, legyezési szögsebesség $r = \dot{\psi} > 0$ | m, $^\circ$ / rad |
| **Kerékút ($z_w$)** | Berugózás (*bump/jounce*, kerék felfelé mozdul) | Kirugózás (*rebound/droop*): $z_w < 0$ | mm (vagy m) |
| **Áttételi viszony ($MR$)** | $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$ | $MR > 1$ esetén a kerék többet mozdul, mint a rugó/damper ($K_w = K_s / MR^2$) | $-$ |
| **Kerékdőlés ($\gamma$)** | *Camber out* (kerék teteje kifelé dől) | Tipikus FS statikus beállítás: negatív (*camber in*, $\gamma < 0$) | $^\circ$ |
| **Kerékösszetartás ($\delta_{\text{toe}}$)** | *Toe-out* (kerék eleje kifelé fordul) | *Toe-in* (összetartás): $\delta_{\text{toe}} < 0$ | $^\circ$ |

### 0.1.2 Elsődleges források eltérő konvencióinak egységesítése

A III. kötetben feldolgozott nemzetközi szakirodalmi források eredetileg egymástól eltérő tengely-, szög- és áttétel-konvenciókat alkalmaznak. A kézikönyvben minden egyenletet és numerikus adatot az alábbi transzformációs táblázat szerint normalizáltunk:

| Elsődleges forrás | Eredeti forrás-konvenció | III. kötet egységesített ISO 8855 alakja |
|---|---|---|
| **Peixoto (2026)** | $X$ keresztirány, $Y$ hosszirány; $\xi_h, \xi_\varphi$ csillapítás; $K_\varphi^{\text{mec}}$; $MR = \Delta z_w / \Delta x_s$ | $+X$ előre, $+Y$ balra; $\zeta_h, \zeta_\varphi$ (és $\zeta_{\text{hop}}$); $K_{\varphi,\text{susp}}$; $MR$ változatlan |
| **Ventura Lecha (2025)** | Felcserélt szögek ($\theta$ = roll, $\varphi$ = pitch); inverz áttétel $MR_{\text{VL}} = \Delta x_s / \Delta z_w$; $\xi$ csillapítás | $\varphi$ = roll, $\theta$ = pitch; $MR = 1 / MR_{\text{VL}} = \Delta z_w / \Delta x_s$; $\zeta$ csillapítás |
| **Carlomagno (2020)** | Sportautó referencia ($m \approx 1\,300\text{ kg}$, $T \approx 1.6\text{ m}$, $f_{\text{warp}} \approx 10\text{ Hz}$) | Expliciten megkülönböztetve a $\sim 250\text{ kg}$-os FS skálázástól ($f_{\text{warp}} \approx 17.5\text{ Hz}$, $A_p \approx 2\text{–}6\text{ cm}^2$) |
| **Xu et al. (2025)** | Lépcsős tengelyes (*stepped-shaft*) Adams/Car lokális koordináták | Egységes $+X/+Y/+Z$ ISO 8855 bázis és $\varepsilon_{\text{xtalk}}$ keresztcsatolási metrika |

> **Zéró szimbólum-ütközés szabály:** A hidraulikaolaj sűrűsége $\rho_{\text{oil}}$ (elkülönítve a levegősűrűség $\rho$-tól), dinamikai viszkozitása $\eta_{\text{oil}}$ (elkülönítve a gumi súrlódási $\mu$-től), bezárt levegő-frakciója $\alpha_{\text{air}}$ (elkülönítve a kúszási szög $\alpha$-tól), a politróp kitevő $n$ (elkülönítve a kerékdőlés $\gamma$-tól), minden hidraulikus nyomás és térfogat pedig nagybetűs ($P, V$).

---

## 0.2 Teljes Jelölésrendszer (*Nomenclature*)

### A) Latin szimbólumok (geometria, tömeg, merevség, csillapítás, áttételek, erők, szerkezet)

| Szimbólum | Mértékegység | Fizikai jelentés és alkalmazási tartomány |
|---|---|---|
| $a, b$ | m (mm) | Súlypont távolsága az első ($a$) és hátsó ($b$) tengelytől ($a + b = L$) |
| $a_x, a_y$ | $\text{m/s}^2$ (vagy $g$) | Hosszirányú (gyorsítás/fékezés) és oldalirányú gyorsulás ($n_x = a_x/g$, $n_y = a_y/g$) |
| $A_{RMS}$ | N/mm | Dinamikus kerékterhelés-ingadozási tapadási mutató |
| $c_d, c_w$ | Ns/m | Lengéscsillapító és kerékre redukált csillapítási tényező ($c_w = c_d / MR^2$) |
| $c_h, c_r, c_p, c_w^{\text{mod}}$ | Ns/m (Nms/rad) | Modális csillapítási tényezők: heave ($c_h$), roll ($c_r$ vagy $c_\varphi$), pitch ($c_p$), warp ($c_{\text{warp}}$) |
| $c_{\text{comp}}, c_{\text{reb}}$ | Ns/m | Kompressziós (berugózási) és húzási (*rebound*) csillapítási meredekség |
| $C_L A, C_D A$ | $\text{m}^2$ | Aerodinamikai leszorítóerő- és légellenállás-tényező homlokfelülettel szorozva |
| $C_\alpha, C_\gamma$ | N/rad (N/$^\circ$) | Gumiabroncs kanyarodási merevsége és kerékdőlés-merevsége |
| $d_{\text{hlp}}$ | mm | Segédrugó (*helper spring*) összeülési / átmeneti elmozdulása |
| $E, G$ | MPa (GPa) | Rugalmassági (Young-) modulus és nyírási modulus (7075-T6, acél, CFRP) |
| $f_h, f_p, f_r, f_{\text{hop}}, f_{\text{warp}}$ | Hz | Modális sajátfrekvenciák: heave, pitch, roll, kerék-ugrálás és warp-rezonancia |
| $F_x, F_y, F_z$ | N | Hosszirányú, oldalirányú és normál (függőleges) gumiabroncs-erő |
| $F_{z,\text{aero}}, F_{z,\text{warp}}$ | N | Aerodinamikai leszorítóerő, illetve warp-módusú kerékterhelés-eltolódás |
| $F_{\text{jack}}$ | N | Függőleges kinematikai és másodrendű elasztikus *jacking*-erő |
| $F_{\text{pre}}$ | N | *Anti-tension* rugó vagy főrugó előfeszítő ereje |
| $F_{\text{pr}}, F_w$ | N | Pushrod-erő és függőleges kerékerő |
| $g$ | $\text{m/s}^2$ | Nehézségi gyorsulás ($9.81\text{ m/s}^2$) |
| $h_{CG}, h_{SM}, h_{RC}$ | mm (m) | Teljes jármű CG, rugózott tömeg CG és *Roll Center* magassága |
| $h_{\text{ride},F}, h_{\text{ride},R}$ | mm | Első és hátsó dinamikus hasmagasság |
| $I_{xx}, I_{yy}, I_{zz}$ | $\text{kg}\cdot\text{m}^2$ | Roll ($I_{xx}$), pitch ($I_{yy}$) és yaw ($I_{zz}$) tehetetlenségi nyomaték |
| $J(\mathbf{x})$ | $-$ | Összetett optimalizálási célfüggvény (köridő / EUSAMA / robusztus költség) |
| $k_{\text{att}}, K_{\text{attach}}$ | N/mm | Monocoque bekötési (*pickup / pivot*) szerkezeti merevség |
| $K_e, K_{\text{rocker}}, K_{\text{links}}$ | N/mm | Kerékre redukált szerkezeti eredő, himbakar- és rudazat-merevség |
| $K_h, K_p, K_r^{\text{mod}}, K_{\text{warp}}$ | N/mm (Nm/$^\circ$) | Modális merevségek: heave, pitch, roll és warp |
| $K_m, K_{\text{hlp}}, K_{\text{ser}}$ | N/mm | Főrugó, segédrugó és soros eredő merevség bilineáris átmenetben |
| $K_s, K_w, K_r, K_{r,\text{eff}}$ | N/mm | Csavarrugó, kerékmerevség, névleges és rugalmassággal csökkentett effektív *ride rate* |
| $K_{\text{tire}}$ | N/mm | Gumiabroncs függőleges rugómerevsége |
| $K_{\varphi,\text{susp}}, K_{\varphi,\text{tire}}, K_{\varphi,\text{tot}}$ | Nm/$^\circ$ (Nm/rad) | Felfüggesztés, soros gumiabroncs és eredő tengelyszintű roll-merevség |
| $K_{\text{ARB}}, K_{\text{ch}}$ | Nm/$^\circ$ | Stabilizátor (ARB) és váz torziós merevsége |
| $L$ | m (mm) | Tengelytáv (*wheelbase*) |
| $L_P, L_H, L_R, L_{\text{push}}$ | mm | Bellcrank pushrod-, heave-, roll-karhossz és pushrod névleges hossz |
| $L_{\text{bond}}$ | mm | CFRP csőbe ragasztott fémbetét nyíróhossza |
| $m, m_{SM}, m_{NSM}$ | kg | Teljes jármű-, rugózott (*sprung*) és sarki rugózatlan (*unsprung*) tömeg |
| $M_\varphi, M_\theta$ | Nm | Roll- és pitch-nyomaték |
| $MR_h, MR_r, MR_{r,L}, MR_{r,R}$ | $-$ | Heave, tengely-roll és egyéni bal/jobb roll áttételi viszony (6-MR keretrendszer) |
| $N_f$ | ciklus | Fáradási élettartam (Brown–Miller kritikus síkú analízis) |
| $p$ | $-$ (%) | Szerkezeti rugalmasság miatti relatív *ride-rate* veszteség ($p = \Delta K_r / K_r$) |
| $r = \dot{\psi}$ | $^\circ/\text{s}$ (rad/s) | Legyezési szögsebesség (*yaw rate*) |
| $r_s$ | mm | Kormánylegördülési sugár (*scrub radius*) |
| $R$ | m | Kanyarodási ívsugár (pl. Skidpad $R = 9.125\text{ m}$) |
| $S, S_h, S_r$ | mm | Teljes munkaút (löket), heave és roll elem elmozdulása |
| $SF, \text{FoS}$ | $-$ | Szerkezeti biztonsági tényező (*Safety Factor / Factor of Safety*) |
| $t_j$ | $-$ | Szerkezeti erőátviteli / emelőkar-tényező a Castigliano *Compliance Budget*-ben |
| $T, T_F, T_R$ | m (mm) | Nyomtáv (általános, első és hátsó) |
| $T_f$ | Nm | Csapágy-súrlódási nyomaték |
| $v$ | m/s (km/h) | Jármű haladási sebessége |
| $x_h, x_r$ | mm | Központi heave és roll rugóstag/damper összenyomódása |
| $z_w, z_{FL}, z_{FR}, z_{RL}, z_{RR}$ | mm (m) | Sarki függőleges kerékelmozdulások |

### B) Hidraulikus és termodinamikai szimbólumok

| Szimbólum | Mértékegység | Fizikai jelentés és alkalmazási tartomány |
|---|---|---|
| $A_p, A_r, A_a$ | $\text{cm}^2$ ($\text{m}^2$) | Munkahenger dugattyúfelülete ($A_p$), rúdfelülete ($A_r$) és gyűrűs felülete ($A_a = A_p - A_r$) |
| $A_{\text{orif}}, A_{\text{pipe}}$ | $\text{mm}^2$ ($\text{m}^2$) | Szelep/fojtás nyitási keresztmetszete és csővezeték belső keresztmetszete |
| $C_d$ | $-$ | Fojtás/szelep kifolyási tényezője (*discharge coefficient*, tipikusan $0.60\text{–}0.75$) |
| $C_H$ | $\text{m}^3/\text{Pa}$ | Hidraulikus kapacitás ($C_H = V / \beta_{\text{eff}}$) |
| $d_{\text{pipe}}, L_{\text{pipe}}$ | mm, m | Hidraulikus csővezeték belső átmérője és hossza |
| $F_{\text{seal}}, F_{\text{fric}}$ | N | Munkahenger tömítési súrlódási ereje (Coulomb + Stribeck + nyomásfüggő) |
| $I_H$ | $\text{kg}/\text{m}^4$ | Csővezeték folyadék-tehetetlensége / inertanciája ($I_H = \rho_{\text{oil}} L_{\text{pipe}} / A_{\text{pipe}}$) |
| $K_{\text{acc}}(x)$ | N/mm | Nitrogén gázakkumulátor nemlineáris, progresszív ekvivalens merevsége |
| $n$ | $-$ | Politróp gázállapot-változási kitevő ($P V^n = \text{const}$; $n_{\text{iso}} = 1.0$, $n_{\text{ad}} = 1.4$) |
| $P, P_i, \Delta P$ | bar (Pa) | Pillanatnyi kamranyomás és nyomásesés szelepen/fojtáson |
| $P_0, V_0$ | bar, $\text{cm}^3$ | Gázakkumulátor előtöltési nyomása és névleges gáztérfogata |
| $P_{\text{sys}}, V_{\text{stat}}$ | bar, $\text{cm}^3$ | Statikus (járműsúllyal terhelt) üzemi nyomás és statikus gáztérfogat |
| $P_{\text{crack}}$ | bar | Lemezrugós szelepcsomag (*shim stack*) nyitási nyomása |
| $P_{\min}, P_{\max}, P_{\text{vap}}$ | bar | Minimális üzemi nyomás, kerékvető-ütési csúcsnyomás és gőznyomás (kavitációs küszöb) |
| $Q, Q_i$ | $\text{m}^3/\text{s}$ (L/min) | Hidraulikus térfogatáram |
| $R_H$ | $\text{Pa}\cdot\text{s}/\text{m}^3$ | Lamináris csőellenállás (Hagen–Poiseuille) |
| $\text{Re}$ | $-$ | Reynolds-szám a csővezetékben/fojtásban |
| $T_{\text{oil}}, T_{\text{gas}}$ | $^\circ\text{C}$ (K) | Hidraulikaolaj és akkumulátor-nitrogén hőmérséklete |
| $Z_H(j\omega)$ | $\text{Pa}\cdot\text{s}/\text{m}^3$ | Komplex hidraulikus impedancia ($R_H + j\omega I_H + (j\omega C_H)^{-1}$) |

### C) Görög szimbólumok

| Szimbólum | Mértékegység | Fizikai jelentés és alkalmazási tartomány |
|---|---|---|
| $\alpha$ | $^\circ$ (rad) | Gumiabroncs kúszási szöge (*slip angle*) |
| $\alpha_A$ | $-$ | Munkahenger gyűrűs/teljes dugattyú-felületaránya ($A_a / A_p$) |
| $\alpha_{\text{air}}$ | $-$ (%) | Hidraulikaolajban bezárt/oldott levegő térfogathányada |
| $\alpha_{MR}$ | $1/\text{mm}$ | Egyéni roll-$MR$ progressziós meredeksége ($dMR_{r,i}/dz_i$) |
| $\beta_{\text{oil}}, \beta_{\text{eff}}, \beta_{\text{hose}}$ | GPa (MPa) | Tiszta olaj, effektív rendszer- és tömlő kompressziós modulus (*bulk modulus*) |
| $\gamma$ | $^\circ$ | Kerékdőlés (*camber*) |
| $\delta_{\text{clr}}, \delta_{\text{aero}}, \delta_{h,F}^{\text{br}}$ | mm | Hasmagasság-tartalék, aero-elmozdulási keret és fékezési első süllyedés |
| $\delta_{\text{clear}}$ | mm | *Anti-tension* mechanizmus holtjátéka (*deadband*) |
| $\delta_{\text{sw}}, \delta_{\text{toe}}$ | $^\circ$ | Kormánykerék-szög és kerékösszetartás (*toe*) |
| $\Delta h_{\text{therm}}$ | mm | Hőmérséklet-emelkedés miatti hidraulikus hasmagasság-drift |
| $\Delta t_{\text{net}}$ | s/kör | Nettó köridő-különbség architektúra-összehasonlításban ($\Delta t_{\text{net}} < 0$: gyorsabb) |
| $\Delta z_{\text{jack,el}}$ | mm | Másodrendű parazita elasztikus *jacking*-emelkedés |
| $\varepsilon_{\text{xtalk}}, \varepsilon_K, \varepsilon_{MR}$ | mm, % | Kinematikai keresztcsatolási hiba, merevségi és $MR$-verifikációs hiba |
| $\zeta_h, \zeta_p, \zeta_\varphi, \zeta_{\text{hop}}, \zeta_{\text{warp}}$ | $-$ | Modális relatív csillapítási tényezők (heave, pitch, roll, kerék-ugrálás, warp) |
| $\eta_{\text{dec}}$ | % ($-$) | Mechanikus szétválasztási hatásfok (*decoupling efficiency*) |
| $\eta_{\text{oil}}, \nu_{\text{oil}}$ | $\text{Pa}\cdot\text{s}$, $\text{m}^2/\text{s}$ | Hidraulikaolaj dinamikai és kinematikai viszkozitása |
| $\eta_{\varphi,\text{tire}}$ | % ($-$) | Soros gumiabroncs roll-merevség túlélési hányad (*series yield*) |
| $\theta$ | $^\circ$ (rad) | Karosszéria bólintási szöge (*pitch*) |
| $\lambda_L$ | $-$ | Központi lebegő emelőkar kararánya (első–hátsó HIS roll-elosztás) |
| $\mu, \mu_x, \mu_y$ | $-$ | Gumiabroncs súrlódási tényezője (vagy csapágy-súrlódási tényező) |
| $\rho, \rho_{\text{oil}}$ | $\text{kg/m}^3$ | Levegő és hidraulikaolaj sűrűsége |
| $\sigma$ | $^\circ$ | Királycsapszeg-dőlés (*KPI*) |
| $\sigma_{\text{vM}}, \sigma_{h,\text{ride}}, \sigma_{\Delta F_z}$ | MPa, mm, N | Von Mises feszültség; hasmagasság- és kerékterhelés-szórás (RMS) |
| $\tau$ | $^\circ$, MPa, s | Utánfutási szög (*caster*); nyírófeszültség (rugó/ragasztás); időállandó ($\tau_{\text{LLTD}}$) |
| $\varphi$ | $^\circ$ (rad) | Karosszéria dőlésszöge (*roll*) |
| $\phi_{\text{bc}}$ | rad ($^\circ$) | Himbakar (*bellcrank*) elfordulási szöge a 3D Newton–Raphson megoldóban |
| $\psi, \psi_g$ | $^\circ$ (rad) | Legyezési szög (*yaw*) és súrlódási ellipszis fázisszöge |
| $\omega, \omega_n$ | rad/s | Körfrekvencia és csillapítatlan saját-körfrekvencia |

### D) Mátrixok, vektorok és indexek / felső indexek

| Jelölés | Fizikai / matematikai jelentés |
|---|---|
| $\mathbf{M}, \mathbf{C}, \mathbf{K}$ | 7-DOF (vagy 4-módusú) tömeg-, csillapítási és merevségi mátrixok |
| $\mathbf{T}_m \in \mathbb{R}^{4\times 4}, \mathbf{T}_7 \in \mathbb{R}^{7\times 7}$ | Ortogonális modális transzformációs mátrixok (Fontdecaba / Hadamard bázis) |
| $\mathbf{A}_H$ | Hidraulikus csatolási és térfogatáram-elrendezési mátrix ($\mathbf{Q} = \mathbf{A}_H \dot{\mathbf{z}}_w$) |
| $\mathbf{z}_w, \mathbf{q}_m, \mathbf{F}_w, \mathbf{Q}_m$ | Sarki és modális elmozdulás- és erővektorok |
| $\mathbf{P}_J, \mathbf{P}_{JR}, \hat{\mathbf{u}}_{\text{bc}}$ | 3D csuklópont-helyvektorok és himbakar-tengely egységvektor |
| Indexek: $h, p, r/\varphi, w$ | Heave, Pitch, Roll és Warp modális mennyiségek |
| Indexek: $F, R$; $FL, FR, RL, RR$ | Első/hátsó tengely; bal első, jobb első, bal hátsó, jobb hátsó sarok |
| Indexek: $\text{nom}, \text{eff}, \text{mec}, \text{br}, \text{ss}$ | Névleges, effektív (compliance-szel), mechanikai, fékezési (*braking*), állandósult (*steady-state*) |

---

## 0.3 Rövidítések jegyzéke (*Acronyms & Abbreviations*)

| Rövidítés | Teljes angol / magyar megnevezés |
|---|---|
| **AD / AL / AS** | *Anti-Dive / Anti-Lift / Anti-Squat* — fékezési/gyorsítási bólintásgátló geometriai arányok |
| **ARB** | *Anti-Roll Bar* — torziós keresztstabilizátor |
| **CFRP** | *Carbon Fiber Reinforced Polymer* — szénszál-erősítésű kompozit |
| **CG** | *Center of Gravity* — súlypont |
| **CLT** | *Cross Load Transfer* — keresztirányú / átlós statikus terhelésátadás |
| **CoP** | *Center of Pressure* — aerodinamikai nyomásközéppont |
| **DAA** | *Double A-Arm* — kettős keresztlengőkaros futómű (SLA) |
| **DEFT-Funnel** | *Derivative-Free Trust-Region Funnel* — deriváltmentes fekete-dobozos optimalizáló algoritmus |
| **DMLS / SLM** | *Direct Metal Laser Sintering / Selective Laser Melting* — fém additív gyártás |
| **DOF** | *Degree of Freedom* — szabadságfok |
| **DSSV** | *Dynamic Suspensions Spool Valve* — Multimatic tolattyús versenylengéscsillapító |
| **EUSAMA** | *European Shock Absorber Manufacturers Association* — frekvencia-söpréses tapadásvizsgálat |
| **FDE** | *Four-Degree-of-freedom Elastic / Hydraulic* — 4-módusú összekapcsolt futómű |
| **FEA / VEM** | *Finite Element Analysis* — végeselemes szilárdsági és merevségi analízis |
| **FoS / SF** | *Factor of Safety / Safety Factor* — biztonsági tényező |
| **FRIC** | *Front-to-Rear Interconnected* — első–hátsó hidraulikusan összekapcsolt F1 futómű |
| **FS / FSAE** | *Formula Student / Formula SAE* — egyetemi konstruktőri versenysorozat |
| **HIS** | *Hydraulic Interconnected Suspension* — hidraulikusan összekapcsolt futómű |
| **IC** | *Instant Center* — pillanatnyi forgáspont (FVIC / SVIC) |
| **IMU** | *Inertial Measurement Unit* — inerciális mérőegység (pl. MPU-6050) |
| **KCM** | *Kinetic Chassis Management* (Smith–Walker 4-módusú hidraulikus koncepció) |
| **KDSS** | *Kinetic Dynamic Suspension System* — Tenneco roll-síkú hidraulikus stabilizátor |
| **KPI** | *Kingpin Inclination* — királycsapszeg-dőlés |
| **LLTD** | *Lateral Load Transfer Distribution* — oldalirányú terhelésátadási arány (első tengely %) |
| **LTS** | *Lap Time Simulation* — köridő-szimuláció |
| **LUT** | *Look-Up Table* — kísérleti/dyno $F\text{–}v$ keresőtáblázat |
| **MBS** | *Multibody Simulation* — többtest-dinamikai szimuláció (pl. MSC ADAMS/Car) |
| **ML** | *Multilink* — többlengőrudas (5-lengőkaros) futómű |
| **MR** | *Motion Ratio* — futómű áttételi viszony ($MR = \Delta z_w / \Delta x_{\text{elem}}$) |
| **NLP** | *Nonlinear Programming* — nemlineáris programozás / optimalizálás |
| **NSM / SM** | *Non-Sprung Mass / Sprung Mass* — rugózatlan és rugózott tömeg |
| **PCC** | *Proactive Chassis Control* — McLaren hidraulikus összekapcsolt futómű |
| **PSD** | *Power Spectral Density* — teljesítményspektrális sűrűség (ISO 8608) |
| **PTFE** | *Polytetrafluoroethylene* — acélfonatos teflon hidraulikatömlő |
| **RC** | *Roll Center* — elölnézeti dőlési pillanatnyi középpont |
| **RMS** | *Root Mean Square* — effektív érték (négyzetes közép) |
| **SLA** | *Short-Long Arm* — egyenlőtlen hosszúságú kettős keresztlengőkaros futómű |
| **VSA** | *Virtual Swing Arm* — virtuális lengőkarhossz (FVSA / SVSA) |
| **YMD** | *Yaw Moment Diagram* — Milliken-féle legyezési nyomatékdiagram |

---

## 0.4 Részletes Műszaki Fogalomtár (*Detailed Technical Glossary*)

### 1. Modális járműdinamikai alapfogalmak

- **Heave (függőleges párhuzamos mozgás):** Mind a négy kerék azonos irányú és nagyságú függőleges elmozdulása ($q_h = \frac{1}{2}(z_{FL}+z_{FR}+z_{RL}+z_{RR})$). Formula Student aero-autókon a heave merevség ($K_h$) közvetlenül meghatározza az egyenesbeli aerodinamikai hasmagasság-süllyedést és a diffúzor *ground-effect* stabilitását.
- **Pitch (bólintás):** Az első és hátsó tengely ellentétes irányú függőleges elmozdulása ($q_p = \frac{1}{2}(z_{FL}+z_{FR}-z_{RL}-z_{RR})$), amelyet fékezéskor és gyorsításkor a hosszirányú terhelésátadás gerjeszt. Az első szárny és a padlólemez érzékenysége miatt a bólintás korlátozása alapvető az aerodinamikai nyomásközéppont ($\text{CoP}$) vándorlásának megakadályozásához.
- **Roll (oldaldőlés):** A bal és jobb oldali kerekek ellentétes irányú függőleges mozgása ($q_r = \frac{1}{2}(z_{FL}-z_{FR}+z_{RL}-z_{RR})$) kanyarodási oldalgyorsulás hatására. A dőlési merevség első–hátsó megosztása szabályozza az elasztikus $\text{LLTD}$-t és ezáltal a jármű alul- vagy túlkormányozottsági egyensúlyát.
- **Warp (keresztartikuláció / csavarodási módus):** Az átlós kerékpárok ellentétes irányú mozgása ($q_w = \frac{1}{2}(z_{FL}-z_{FR}-z_{RL}+z_{RR})$), amely nem jár karosszéria-elmozdulással, hanem egyenetlen útfelület vagy egykerekes kerékvető-ütés hatására gerjesztődik. Az ideális *warp*-merevség zéró ($K_{\text{warp}} \to 0$), hogy a négy kerék normálterhelése egyenetlen pályán is egyenletes maradjon.
- **Modális felbontás (*Modal Decomposition*):** A négy sarki kerékelmozdulás ($\mathbf{z}_w$) ortogonális transzformációja ($\mathbf{q}_m = \mathbf{T}_m \mathbf{z}_w$) a négy független fizikai mozgásformára (Heave, Pitch, Roll, Warp). Lehetővé teszi a merevségi és csillapítási mátrixok elméleti csatolásmentességének vizsgálatát.
- **Blokkdiagonális csatolásmentesség:** Olyan 7-DOF dinamikai rendszerstruktúra, amelyben a heave/pitch alrendszer és a roll/warp alrendszer között zéró keresztcsatolási tag áll fenn a $\mathbf{M}, \mathbf{C}, \mathbf{K}$ mátrixokban. Ez biztosítja, hogy a heave-beállítás módosítása ne változtassa meg a roll-dinamikát (és fordítva).
- **Elérhető csillapítási plafon (*Sprung Damping Ceiling*):** A sorosan kapcsolt gumiabroncs-rugalmasság ($K_{\text{tire}}$) által szabott fizikai felső korlát a rugózott tömeg relatív csillapítási tényezőjére ($\zeta_{h,\max} \approx 0.524$ tipikus FS paramétereknél). E határ felett a csillapító további keményítése már nem növeli a karosszéria csillapítását, hanem a kerék-ugrálási módust ($\zeta_{\text{hop}} \ge 1.0$) merevíti túl.
- **Warp-erő (*Warp Force*):** A nem-zéró $K_{\text{warp}}$ merevség által egyenetlen pályán vagy kerékvetőn ébresztett átlós normálerő-eltolódás ($F_{z,\text{warp}}$), amely az egyik átló kerekeit túlterheli, míg a másikat tehermentesíti, rontva a nettó gumiabroncs-tapadást.
- **Keresztterhelés (*Cross Load Transfer — CLT*):** Kormányzáskor a királycsapszeg-dőlés ($\text{KPI}$) és utánfutás ($\text{Caster}$) miatti függőleges kerékemelkedés által generált statikus átlós kerékterhelés-átrendeződés, amely nagy $K_{\text{warp}}$ esetén torzítja a tényleges első $\text{LLTD}$-t.
- **Soros gumiabroncs túlélési hányad (*Series Yield*, $\eta_{\varphi,\text{tire}}$):** Az a hányad ($K_{\varphi,\text{tire}} / (K_{\varphi,\text{tire}} + K_{\varphi,\text{susp}})$), amely megmutatja, hogy a felfüggesztés roll-merevségének növelése mennyiben érvényesül ténylegesen a talajon a soros gumiabroncs-rugalmasságon keresztül. Extrém alacsony roll-gradiensnél ($<0.5^\circ/g$) a túlélési hányad $65\%$ alá esik.

### 2. Mechanikus szétválasztott (*Decoupled*) futómű fogalmai

- **Roll–heave szétválasztás:** Olyan tengelyszintű futómű-architektúra, amelyben a szimmetrikus (heave) és az antiszimmetrikus (roll) kerékmozgások két fizikailag elkülönített rugó–lengéscsillapító egységet működtetnek, feloldva a négy-sarkos futóművek $K_\varphi \ge \frac{1}{4} K_h T^2$ és $\zeta_\varphi / \zeta_h = \text{const}$ korlátait.
- **3-elemes (*Third-Spring / Heave-Element*) rendszer:** Két sarki rugóstagból és egy harmadik, csak szimmetrikus mozgáskor aktív központi heave-elemből álló architektúra; képes a heave-et keményíteni a rolltól függetlenül, de a négy-sarkos csillapítási kényszernek csak a felét oldja fel.
- **Aszimmetrikus himbakar (*Asymmetric Bellcrank*):** Kétkarú vagy háromkarú himbakar, amelynél a bal és jobb oldali roll-bekötési pontok tengelyirányban vagy szögben eltoltak, így szimmetrikus berugózáskor a két roll-szem párhuzamosan (azonos irányban) mozdul el, nem nyomva össze a köztük lévő roll-elemet.
- **Lépcsős tengely (*Stepped Shaft*):** Hagyományos himbakar nélküli, kompakt mechanikus szétválasztó mechanizmus (Xu et al., 2025), amelyben két koaxiális, egymáshoz képest elforduló tengelyszakasz bontja szét a pushrod-elmozdulást egy vízszintes pitch/heave és egy ferde roll rugóstagra.
- **Feszítésgátló (*Anti-Tension*) mechanizmus:** Lebegő gyűrűkből és párhuzamos vezetőrudakból álló mechanikus irányváltó keret, amely a kétirányú (bal/jobb kanyar) roll-elmozdulást minden irányban kizárólag **nyomó** igénybevételként adja át a roll-rugónak, kiküszöbölve a tekercsrugó húzási terhelését és csökkentve a csomagolási hosszt.
- **Hat-áttételes (*6-MR*) keretrendszer:** A szétválasztott tengely kinematikájának teljes leírása hat áttételi viszonnyal: két egyéni heave-MR, két egyéni roll-MR, valamint a tengelyszintű eredő $MR_h$ és $MR_r$; figyelembe veszi a központi elemnél fellépő kétszeres erőigényt.
- **Egyéni roll-MR formálás (*Individual Roll-MR Shaping*):** A bal és jobb bellcrank roll-áttételének tudatos, nemlineáris tervezése ($\alpha_{MR} = dMR_{r,i}/dz_i > 0$), amellyel a kanyarodás közbeni elasztikus *jacking* csökkenthető vagy negatívvá (aerodinamikailag kedvező süllyedéssé) alakítható.
- **Szétválasztási hatásfok (*Decoupling Efficiency*, $\eta_{\text{dec}}$):** Annak mérőszáma ($\eta_{\text{dec}} = 1 - |\Delta x_{\text{parazita}}/\Delta x_{\text{aktív}}|$), hogy tiszta heave vagy tiszta roll gerjesztésnél mennyire marad mozdulatlan a másik módus eleme; jól optimalizált FS mechanizmusnál $\eta_{\text{dec}} > 98\%$.
- **Másodrendű elasztikus *jacking*:** A bellcrank köríves mozgásából adódó, a roll-szöggel négyzetesen arányos ($\propto \varphi^2$) parazita szimmetrikus heave-elmozdulás, amely tiszta kanyarodáskor kis mértékben megemeli a karosszériát.
- **Segédrugó (*Helper Spring*):** Kis merevségű ($K_{\text{hlp}} \ll K_m$), laposra összenyomódó soros kiegészítő rugó, amely kirugózáskor (*droop*) megtartja a főrugót a rugótányérban, megelőzve a holtjátékot és a hirtelen erőugrást.
- **Kombinált súrlódási ellipszis útbüdzsé:** A valós egyidejű fékezési ($n_x$), kanyarodási ($n_y$) és sebességfüggő ($v^2$) aerodinamikai terhelésekből a gumiabroncs súrlódási ellipszise mentén számított kerékút-burkoló, amely elkerüli a naiv lineáris összeadásból adódó túltervezést.

### 3. Hidraulikus összekapcsolt futóművek (*HIS*) fogalmai

- **Anti-szinkron / anti-oppozíciós kapcsolás:** Két munkahenger felső és alsó kamráinak keresztbe kötése oly módon, hogy az egyik mozgásmódusnál (pl. roll) a folyadék egymással szemben áramolva nyomást épít fel, míg a másiknál (pl. warp) akadálytalanul átáramlik az egyik hengerből a másikba.
- **H2 / KDSS / FRIC / FDE / KCM architektúrák:** Passzív hidraulikusan összekapcsolt futómű-családok: a Tenneco **KDSS** és **H2** a roll-síkot választja szét a warp-tól, a Forma–1-es **FRIC** az első–hátsó bólintást csatolja össze, míg a **KCM** / **FDE** / **AMZ** rendszerek mind a négy módust (H, P, R, W) ortogonálisan kezelik.
- **Dugattyúfelület-áttétel ($\alpha_A = A_a / A_p$):** Kettős működésű, egyoldali rudas munkahengernél a gyűrűs és teljes dugattyúfelület aránya, amely meghatározza a kihúzás/benyomás közbeni térfogat-aszimmetriát és a kompenzációs akkumulátor méretét.
- **Lebegő kiegyenlítő kar (*Floating Balance Lever*):** A Carlomagno (2020) hibrid HIS-architektúrában két központi munkahengert összekötő, $\lambda_L$ kararányú emelőkar, amely mechanikusan választja szét a roll-merevséget a szabad warp-artikulációtól és biztosítja az első–hátsó $\text{LLTD}$ gyors hangolását.
- **Nitrogéntöltetű gázakkumulátor:** Membránnal vagy dugattyúval elválasztott, $P_0$ nyomásra előtöltött $\text{N}_2$ gázrugó, amely a hidraulikus kör rugalmasságát és progresszív merevségét adja ($K_{\text{acc}} \propto V^{-(n+1)}$).
- **Politróp folyamat ($P V^n = \text{const}$):** A gázakkumulátor összenyomódásának termodinamikai leírása; lassú (statikus/hosszú kanyar) elmozdulásnál közel izotermikus ($n \approx 1.0$), gyors kerékvető-ütésnél adiabatikus ($n \approx 1.4$), ami $40\%$-os dinamikus merevségnövekedést okoz.
- **Térfogati rugalmassági modulus (*Bulk Modulus*, $\beta_{\text{eff}}$):** A folyadékoszlop és a csővezeték eredő összenyomhatatlansága; már $1\%$ bezárt levegő ($\alpha_{\text{air}}$) vagy gumi tömlő használata drasztikusan lerontja $\beta_{\text{eff}}$-et alacsony nyomáson, késleltetve a hidraulikus erőátvitelt.
- **$R\text{–}I\text{–}C$ hidraulikus impedancia-analógia:** A hidraulikus csővezeték és akkumulátor villamos körrel ekvivalens modellezése, ahol $R_H$ a viszkózus csőellenállás, $I_H$ a folyadékoszlop tehetetlensége (inertancia), $C_H$ pedig a kapacitás; együtt meghatározzák a kör $f_{\text{res}}$ sajátfrekvenciáját.
- **Kavitáció:** Gőzbuborékok keletkezése és hirtelen összeomlása a munkahenger húzóágában, amikor a nagy sebességű kerékmozgás miatt a kamranyomás $P_{\min} \to P_{\text{vap}}$ alá esik; megelőzéséhez megfelelő $P_0$ előtöltés ($P_{\min} \ge 4\text{ bar}$) szükséges.
- **Stribeck–Coulomb tömítéssúrlódás:** A hidraulikus munkahengerek tömítéseinél fellépő nemlineáris súrlódási erő ($F_{\text{seal}}$), amely alacsony sebességen tapadási holtsávot (*stiction*) okoz, és FS méretben ($F_{\text{fric}} > 40\text{ N}$) rontja a kis-amplitúdójú mechanikai tapadást.
- **Nyomás- és hődrift ($\Delta h_{\text{therm}}$):** Az olaj és a nitrogén hőtágulásából adódó statikus hasmagasság-emelkedés és rendszernyomás-növekedés ($\Delta T \approx +25\text{ K}$ Endurance futam alatt), amelyet korlátozni kell ($\Delta h_{\text{therm}} \le 1.5\text{ mm}$).
- **Izostatikus szelep (*Isostatic Valve*):** Különleges hidraulikus elosztószelep, amely állandó átlagnyomást és kiegyenlített kerékterhelést biztosít egyenetlen talajon, miközben kanyarodáskor lezárja a roll-irányú átáramlást.
- **Forgó warp-csillapító (*Rotary Warp Damper*):** Kifejezetten a $K_{\text{warp}} \approx 0$ hidraulikus rendszerek $\sim 10\text{–}17.5\text{ Hz}$-es csillapítatlan rugózatlan warp-rezonanciájának elfojtására ($\zeta_{\text{warp}} \approx 0.30$) beépített dedikált csillapító elem.

### 4. Szerkezeti méretezés és *Compliance Budget* fogalmai

- **Merevség-vezérelt tervezés (*Stiffness-Driven Design*):** Olyan szerkezeti méretezési elv, amelyben a bellcrank és a bekötési pontok geometriáját nem a folyáshatár ($\sigma_{\text{vM}}$, $SF \ge 1.6$), hanem a soros rugalmasságból adódó *ride-rate* veszteség korlátozása ($p \le 2\%$) határozza meg.
- ***Compliance Budget* (rugalmassági keret):** Az egyes soros szerkezeti elemek (bellcrank, pushrod, betétek, monocoque pivot-tartó, lengőkar-bekötések) kerékre redukált rugalmassági hozzájárulásának zárt alakú Castigliano-felbontása; szétválasztott FS futóműnél a pivot-tartó önmagában $>90\%$-át adhatja a veszteségnek.
- **Monocoque bekötési merevség ($k_{\text{att}}$):** A szénszálas váz falának lokális merevsége a himbakar-tengely vagy a rugóstag bekötési pontjában; $<2\%$ ride-rate veszteséghez tipikusan $k_{\text{att}} \ge 19\,400\text{–}25\,900\text{ N/mm}$ szükséges.
- **Dőlés- és kerékösszetartás-compliance (*Camber / Toe Compliance*):** Oldalerő és fékerő hatására a lengőkarok, gömbfejek és kormányösszekötők rugalmas alakváltozásából adódó nem kívánt kerékdőlés- és toe-eltérés (*compliance steer*), amely rontja a kormányzási precizitást.
- **Integrált gömbcsuklós insert:** A CFRP lengőkarcső végébe ragasztott, $L_{\text{bond}}$ nyíróhosszra méretezett alumínium vagy titán betét, amely minimalizálja a kötés rugalmasságát és a hajlító nyomatékokat.
- **Bekötés-orientáció optimalizálás:** A himbakar forgástengelyének és a bekötési füleknek olyan térbeli tájolása, hogy a csúcs pushrod- és rugóerők a monocoque héj síkjába (membránirányba) essenek, minimalizálva a héjra merőleges hajlítást.
- **Brown–Miller többsíkú fáradási élettartam:** Kritikus síkú többtengelyű fáradási kritérium, amely a maximális nyíró-alakváltozási amplitúdót és a kritikus síkra merőleges normál-alakváltozást kombinálva becsüli a bellcrank ciklikus élettartamát ($N_f$).
- **Wahl-korrekciós tényező ($K_W$):** Csavarrugók huzalának belső oldalán fellépő görbületi és közvetlen nyírási feszültségkoncentrációt figyelembe vevő szorzó a Goodman-féle fáradási ellenőrzéshez.

### 5. Csillapítás-, optimalizálás- és validációspecifikus fogalmak

- **Spool-valve (*DSSV*) vs. *shim-stack*:** A Multimatic *DSSV* precíziósan megmunkált tolattyúrésekkel teljesen ismételhető, hiszterézismentes és függetlenül tervezhető $F\text{–}v$ görbét ad, míg a hagyományos *shim-stack* hajlított acéllemezekkel nyit $P_{\text{crack}}$ felett, nagyobb gyártási szórással és hőmérséklet-érzékenységgel.
- **Szlalom-irányváltási erőugrás (*Force Spike*):** Aszimmetrikus roll-csillapításnál ($c_{\text{reb}} \ne c_{\text{comp}}$, pl. C3 R8) a szlalom irányváltási pontján ($\dot{\varphi} = 0$ átmenet) fellépő hirtelen dőlésnyomaték-ugrás, amely destabilizálja a tranziens $\text{LLTD}$-t és a hátsó tengely tapadását.
- **EUSAMA frekvencia-söpréses Pareto-front:** $0\text{–}25\text{ Hz}$ szinuszos *chirp* gerjesztéssel számított kétkritériumú burkoló ($\text{RMS}(\varphi)$ vs. $\text{RMS}(\Delta F_z)$), amely egyidejűleg optimalizálja a platformstabilitást és a dinamikus kerékterhelés-ingadozást, kizárva a $\zeta_{\text{hop}} > 1$ tartományt.
- **Feketedobozos optimalizálás (*DEFT-Funnel*):** Deriváltmentes, bizalmi tartományú (*trust-region*) algoritmus, amely 16 geometriai változó felett képes az aszimmetrikus bellcrank bekötési pontjait $<0.05\text{ mm}$ keresztcsatolási hibára és $>98.5\%$ szétválasztási hatásfokra optimalizálni.
- **Aero-vezérelt célérték-képzés:** Olyan *top-down* tervezési lánc, amely a CFD aerotérkép hasmagasság- és dőlés-érzékenységéből ($\delta_{\text{clr}}$, Skidpad $1.0\text{–}1.5^\circ$ plató) vezeti le egzaktul a szükséges $K_h, K_\varphi, \text{AD}, \text{AL}$ célértékeket.
- **Szubszekvens MBS/Simscape co-simulation verifikáció:** A többtest-dinamikai modell (ADAMS/Car vagy VI-CarRealTime) és a folyadékmechanikai Simscape hidraulikus modell időben csatolt ko-szimulációja, amely gyártás előtt verifikálja a valós nyomáscsúcsokat, kavitációs tartalékot és a szétválasztási hatásfokot.
