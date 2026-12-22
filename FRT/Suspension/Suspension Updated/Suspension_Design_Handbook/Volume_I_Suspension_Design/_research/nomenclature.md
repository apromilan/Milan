# Nomenklatúra, Koordinátarendszer és Egységes Előjelkonvenciók

> **Referencia-igazítás:** Jelen jelölésrendszer teljes mértékben összhangban van a csapat `Suspension_Updated_Technical_Documentation.pdf` dokumentációjával, valamint az ISO 8855 / DIN 70000 és az OptimumKinematics / SAE J670 konvenciók közötti egyértelmű megfeleltetéssel.

---

## 1. Jármű-koordinátarendszer (ISO-közeli jobbsodrású rendszer)

A teljes kézikönyvben és a csapat MATLAB tervezőláncában (`Suspension 2027`, `Optimalization`, `KinematicTools`) az alábbi jobbsodrású Descartes-féle koordinátarendszer érvényes:

| Tengely / Irány | Pozitív irány | Forgási szabadságfok (jobbsodrású) | Megjegyzés |
|---|---|---|---|
| **$+X$** | Előre (menetirány) | **Roll ($\varphi$)** — hossztengely körüli dőlés | Jobb kanyarban a kasztni balra dől ($\varphi > 0$, bal oldal berugózik) |
| **$+Y$** | Balra (menetirány szerinti bal oldal) | **Pitch ($\theta$)** — kereszttengely körüli bólintás | Fékezéskor az orr lesüllyed ($\theta > 0$); gyorsításkor emelkedik ($\theta < 0$) |
| **$+Z$** | Függőlegesen felfelé | **Yaw ($\psi$)** — függőleges tengely körüli legyezés | Balra fordulás: $\psi > 0$, legyezési szögsebesség $r = \dot{\psi} > 0$ |
| **$Z = 0$** | Sík, merev talaj referencia-síkja | — | Bal kerekek: $Y > 0$; jobb kerekek: $Y < 0$ |

> **Megjegyzés a szakirodalmi idézetekhez:** A Milliken & Milliken (1995) és SAE J670 egyes fejezetei $Z$-lefelé (SAE) koordinátarendszert használnak, míg az ISO 8855 / Guiggiani (2014) / Pacejka (2006) / Rensen (2019) $Z$-felfelé rendszert. A kézikönyvben minden levezetés az egységes **$+X$ előre, $+Y$ balra, $+Z$ felfelé** rendszerre átírva szerepel; az esetleges SAE-eltéréseket a szöveg lábjegyzetben jelzi.

---

## 2. Kerékállási és elmozdulási előjelkonvenciók

| Paraméter | Jelölés | Pozitív ($+$) jelentés | Negatív ($-$) jelentés | Mértékegység |
|---|---|---|---|---|
| **Kerékdőlés (Camber)** | $\gamma$ | Camber out (kerék teteje kifelé dől a jármű középvonalától) | Camber in (kerék teteje befelé dől — tipikus FS statikus beállítás) | $^\circ$ (deg) |
| **Kerékösszetartás (Toe)** | $\delta_{\text{toe}}$ | Toe-out (kerék eleje kifelé fordul) | Toe-in (kerék eleje befelé fordul) | $^\circ$ (deg) |
| **Kormányzott kerékszög** | $\delta_L, \delta_R$ | Relatív elfordulás a statikus toe-hoz képest ($\delta_L = \delta_{\text{toe},L} - \delta_{\text{toe},L0}$) | — | $^\circ$ (deg) |
| **Kerékút (Heave / Wheel Travel)** | $z_w$ (vagy $\Delta z$) | Berugózás (*bump* / *jounce*: kerék felfelé mozdul a vázhoz képest) | Kirugózás (*rebound* / *droop*: kerék lefelé mozdul) | mm |
| **Kormánymű-elmozdulás (Rack Travel)** | $y_{\text{rack}}$ ($\Delta y$) | $+Y$ irányú (balra) elmozdulás $\rightarrow$ jobb kanyar (bal kerék toe-in, jobb kerék toe-out) | $-Y$ irányú (jobbra) elmozdulás $\rightarrow$ bal kanyar | mm |
| **Királycsapszeg-dőlés (KPI / SAI)** | $\sigma$ (vagy $\text{KPI}$) | Csapszeg teteje befelé dől a jármű középvonala felé | Csapszeg teteje kifelé dől | $^\circ$ (deg) |
| **Utánfutási szög (Caster)** | $\tau$ (vagy $\text{Caster}$) | Csapszeg teteje hátrafelé dől (tengely talajmetszéspontja a CP előtt) | Csapszeg teteje előrefelé dől | $^\circ$ (deg) |
| **Kormánylegördülési sugár (Scrub Radius)** | $r_s$ | Csapszeg talajmetszéspontja a CP-től befelé (jármű középvonala felé) | Csapszeg talajmetszéspontja a CP-től kifelé | mm |
| **Mechanikai utánfutás (Mechanical Trail)** | $t_m$ (vagy $n_k$) | Csapszeg talajmetszéspontja a CP előtt ($+X$ irányban) | Csapszeg talajmetszéspontja a CP mögött | mm |
| **Pneumatikus utánfutás (Pneumatic Trail)** | $t_p$ (vagy $n_p$) | Oldalerő támadáspontja a CP mögött (visszatérítő nyomaték) | Oldalerő támadáspontja a CP előtt (csúszáshatáron előjelváltás) | mm |
| **Gumiabroncs kúszási szög (Slip Angle)** | $\alpha$ | Kerék haladási iránya és középsíkja közötti szög | — | $^\circ$ / rad |
| **Hosszirányú csúszás (Longitudinal Slip)** | $\kappa$ (vagy $\lambda$) | Hajtás (kerék kerületi sebessége $>$ haladási sebesség) | Fékezés (kerék kerületi sebessége $<$ haladási sebesség) | $-$ / % |

---

## 3. Egységes szimbólumjegyzék

### 3.1 Járműarchitektúra, tömeg és tehetetlenség
| Szimbólum | Mértékegység | Fizikai jelentés |
|---|---|---|
| $L$ | m (vagy mm) | Tengelytáv (*wheelbase*) |
| $a, b$ | m (vagy mm) | Súlypont távolsága az első ($a$) és hátsó ($b$) tengelytől ($a + b = L$) |
| $T_F, T_R$ | m (vagy mm) | Első és hátsó nyomtáv (*front / rear track width*) |
| $m$ | kg | Teljes járműtömeg pilótával: $m = m_{SM} + 2 m_{NSM,F} + 2 m_{NSM,R}$ |
| $m_{SM}$ | kg | Rugózott tömeg (*sprung mass*) |
| $m_{NSM,F}, m_{NSM,R}$ | kg | Egy sarki rugózatlan tömeg (*corner unsprung mass*) elöl, ill. hátul |
| $m_{1F}, m_{1R}$ | kg | Sarki rugózott tömeg a 2-DOF negyedautó-modellben |
| $w_F$ (vagy $\text{distr}_F$) | $-$ (%) | Első tengely statikus tömegeloszlási hányada ($b / L$) |
| $h_{CG}, h_{SM}, h_{NSM}$ | m (vagy mm) | Teljes jármű, rugózott és rugózatlan tömeg súlypontmagassága a talajtól |
| $I_{xx,CG}, I_{xx,RA}$ | $\text{kg}\cdot\text{m}^2$ | Rugózott tömeg roll tehetetlenségi nyomatéka a saját CG, ill. a roll-tengely körül |
| $I_{yy}, I_{zz}$ | $\text{kg}\cdot\text{m}^2$ | Bólintási (*pitch*) és legyezési (*yaw*) tehetetlenségi nyomaték |
| $R_w, R_{\text{dyn}}$ | mm | Gumiabroncs névleges és dinamikus gördülési sugara |

### 3.2 Gumiabroncs-mechanika és aerodinamika
| Szimbólum | Mértékegység | Fizikai jelentés |
|---|---|---|
| $F_x, F_y, F_z$ | N | Hosszirányú, oldalirányú és függőleges (normál) gumiabroncs-erő |
| $M_x, M_y, M_z$ | Nm | Átfordító nyomaték (*overturning moment*), gördülési ellenállási nyomaték, visszaállító nyomaték (*self-aligning torque, SAT*) |
| $C_\alpha, C_\gamma$ | N/rad (vagy N/$^\circ$) | Kanyarodási merevség (*cornering stiffness*) és camber-merevség (*camber stiffness*) |
| $\mu_x, \mu_y$ | $-$ | Hosszirányú és oldalirányú súrlódási tényező (terhelésfüggő: $\mu(F_z)$) |
| $p_{\text{infl}}$ | bar (vagy psi) | Gumiabroncs üzemi töltőnyomása |
| $K_{\text{tire}}$ | N/mm (vagy N/m) | Gumiabroncs függőleges rugómerevsége |
| $K_{\text{tire,lat}}$ | N/mm | Gumiabroncs oldalirányú (karkasz-) merevsége |
| $\sigma_\alpha$ | m | Gumiabroncs relaxációs hossza (*relaxation length*) |
| $C_L A, C_D A$ | $\text{m}^2$ | Aerodinamikai leszorítóerő- és légellenállás-tényező homlokfelülettel szorozva |
| $F_{z,\text{aero}}, F_{z,\text{aero},F/R}$ | N | Teljes, ill. első/hátsó tengelyre jutó aerodinamikai leszorítóerő |
| $\text{CoP}$ | % | Aerodinamikai nyomásközéppont (*Center of Pressure*) első tengelyre jutó hányada |
| $h_{\text{ride},F}, h_{\text{ride},R}$ | mm | Első és hátsó dinamikus hasmagasság (*ride height*) |
| $\Delta h_{\text{aero}}, x_{\text{aero}}, x_{\text{tire}}$ | mm | Aerodinamikai süllyedés (*aero squat*): felfüggesztés- és gumiabroncs-komponens |

### 3.3 Merevség, áttétel, stabilizátor és csillapítás
| Szimbólum | Mértékegység | Fizikai jelentés |
|---|---|---|
| $MR$ | $-$ | Főrugó/lengéscsillapító áttételi viszony: $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{rugó}}$ |
| $MR_{\text{ARB}}$ | $-$ | ARB droplink áttétel: $MR_{\text{ARB}} = \Delta z_{\text{kerék}} / \Delta s_{\text{droplink}}$ |
| $K_s$ | N/mm (vagy N/m) | Csavarrugó saját merevsége (*spring rate*) |
| $K_w$ | N/mm (vagy N/m) | Kerékmerevség (*wheel rate*): $K_w = K_s / MR^2$ |
| $K_r$ | N/mm (vagy N/m) | Ride merevség (*ride rate*, soros gumival): $K_r = (K_w \cdot K_{\text{tire}}) / (K_w + K_{\text{tire}})$ |
| $K_{\text{heave}}$ | N/mm (vagy N/m) | Tengelyszintű heave merevség: $K_{\text{heave}} = 2 K_w + K_{\text{Z-bar}}$ |
| $K_{\text{ARB}}$ | N/mm (vagy Nm/$^\circ$) | Stabilizátor (ARB) hatásos merevsége |
| $K_{\varphi,\text{susp}}, K_{\varphi,\text{tire}}, K_{\varphi,\text{ax}}$ | Nm/$^\circ$ (vagy Nm/rad) | Felfüggesztés, soros gumiabroncs ($K_{\varphi,\text{tire}} = \tfrac{1}{2} K_{\text{tire}} T^2$) és eredő tengelyszintű roll-merevség |
| $K_{\text{ch}}$ | Nm/$^\circ$ | Váz torziós merevsége (*chassis torsional stiffness*) |
| $f_r, f_{\text{roll}}, f_{\text{unsprung}}$ | Hz | Ride (rugózási), roll (dőlési) és rugózatlan (kerék-ugrálási) sajátfrekvencia |
| $c_d, c_w$ | Ns/m | Lengéscsillapító és kerékre redukált csillapítási tényező ($c_w = c_d / MR^2$) |
| $\zeta, \zeta_{\text{roll}}$ | $-$ | Függőleges és dőlési relatív csillapítási tényező (*damping ratio*) |
| $A_{RMS}$ | N/mm | 2-DOF negyedautó dinamikus kerékterhelés-ingadozási tapadási mutató (0–50 Hz) |

### 3.4 Terhelésátadás, egyensúly és kinematika
| Szimbólum | Mértékegység | Fizikai jelentés |
|---|---|---|
| $\Delta F_{z,\text{geom}}, \Delta F_{z,\text{elas}}, \Delta F_{z,\text{NSM}}$ | N | Geometriai, elasztikus és rugózatlan oldalirányú terhelésátadás |
| $\text{LLTD}$ / $\text{TLLTD}$ | % | Elasztikus, ill. teljes oldalirányú terhelésátadási arány az első tengelyen (*Lateral Load Transfer Distribution*) |
| $K_{\text{US}}$ | $^\circ/g$ (vagy rad/(m/s²)) | Alulkormányozottsági gradiens (*understeer gradient*) |
| $\text{FVIC}, \text{SVIC}$ | mm | Elölnézeti (*Front View*) és oldalnézeti (*Side View*) pillanatnyi forgáspont (*Instant Center*) |
| $\text{FVSA}, \text{SVSA}$ | mm | Elölnézeti és oldalnézeti virtuális lengőkarhossz (*Virtual Swing Arm Length*) |
| $\text{RC}, h_{RC,F}, h_{RC,R}$ | mm (vagy m) | 3D Roll Center és statikus/dinamikus magassága elöl, ill. hátul |
| $k_{RC,F}, k_{RC,R}$ | $-$ | Roll Center magasság-érzékenysége heave-re ($dh_{RC} / dh_{\text{chassis}}$) |
| $\theta_{RA}$ | $^\circ$ | Roll-tengely (*Roll Axis*) dőlésszöge a vízszinteshez képest |
| $\Delta h_{\text{jack}}, F_{\text{jack}}$ | mm, N | Jacking-emelkedés és függőleges jacking-erő |
| $\text{AD}, \text{AS}$ | % | Anti-Dive és Anti-Squat százalék |
| $\text{Ack}\%$ | % | Ackermann százalék: fő (előjeles Milliken) és referencia (OptimumKinematics) |
| $\mathbf{J}, \boldsymbol{\xi} = [\boldsymbol{\omega}; \mathbf{v}]$ | — | 5×6 kényszer-Jakobi mátrix és pillanatnyi 3D csavarsebesség (*twist*) |
