# 10. fejezet: Csatolt többparaméteres optimalizálási architektúra (Teljes járműszintű szintézis)
*(Coupled Multi-Parameter Optimization Architecture — Full-Vehicle Synthesis)*

> **Folytonosság az I. kötettel és az 1–9. fejezettel:** Az I. kötet **2.3.2.** alfejezetében bemutattuk a töltőnyomás–gumiabroncs merevségi csatolást, a **3.2.** alfejezetben a váz torziós merevségét, a **4.2.** alfejezetben az *aero squat* visszacsatolást, a **9.3.** alfejezetben pedig a 3D kinematikai viselkedést. A II. kötet **1–9. fejezeteiben** felépítettük a pálya-súlyozott *Sweet Spot* elméletet, az optimalizálási paradigmákat, a DAA vs. 5-linkes Multilink topológiaválasztást, valamint mind a hat futómű-alrendszer (nyomtáv, *Compliance Budget*, rugó/Travel Budget, Roll Center, ARB/heave, csillapítási architektúrák) önálló optimalizálási módszertanát. Jelen zárófejezet **egyetlen, nulláról implementálható, eszközfüggetlen, csatolt háromszintű (*nested*) rendszerszintézis-architektúrába integrálja** az összes alrendszert, és igazolja, miért és mennyivel múlja felül a hagyományos szekvenciális tervezést.

---

## 10.1 Miért vall kudarcot a szekvenciális alrendszer-hangolás erős keresztcsatolás esetén?

### 10.1.1 A csatolási hálózat és a rendszer-szintű érzékenységi Jakobi-mátrix ($\mathbf{J}_{\text{sys}}$)

A Formula Student dinamikus versenyszámaiban (Skidpad — 75 pont, Acceleration — 75 pont, Autocross — 100 pont, Endurance — 325 pont) egyetlen alrendszer-paraméter sem hat izoláltan. A teljes járműszintű teljesítményvektor $\mathbf{y} = [\sigma_{F_z},\; \Delta h_{\text{aero}},\; \text{TLLTD},\; \varphi,\; \gamma_{\text{dyn}},\; \phi_{\text{lag}},\; t_{\text{lap}}]^T$ és a döntési változók $\mathbf{x}$ közötti elsőrendű kapcsolatokat a **rendszer-Jakobi mátrix** ($\mathbf{J}_{\text{sys}} = \partial\mathbf{y}/\partial\mathbf{x}$) írja le. Ha $\mathbf{J}_{\text{sys}}$ erős nem-diagonális elemeket tartalmaz, akkor egy alrendszer lokális optimalizálása elrontja a többi alrendszer korábban rögzített optimumát. A futómű legfontosabb dominó-láncolata:

$$p_{\text{infl}} \;\longrightarrow\; K_{\text{tire}} \;\longrightarrow\; \big(K_r,\; K_{\varphi,\text{ax}},\; \eta_{\text{stiff}}\big) \;\longrightarrow\; \big(\text{Topológia \& Damper-architektúra}\big) \;\longrightarrow\; \big(h_{RC},\; K_{\text{heave},3},\; K_{\varphi,\text{ARB}},\; K_w,\; c_w\big)^*$$

#### 10.1. táblázat: Teljes járműszintű keresztcsatolási mátrix (*Design Structure Matrix — DSM*) az 1–9. fejezetek paraméterei között

| Módosított bemenet $\downarrow$ / Érintett alrendszer $\rightarrow$ | Gumi & $K_{\text{tire}}$ | $T_F, T_R, L$ (4. fej.) | $K_{\text{ch}}, \eta_{\text{stiff}}$ (5. fej.) | $K_w$, *Flat Ride*, *Travel* (6. fej.) | $h_{RC}, k_{RC}, \theta_{RA}$ (7. fej.) | ARB & 3. Heave (8. fej.) | Csillapítás & Arch. (9. fej.) |
|---|---|---|---|---|---|---|---|
| **Töltőnyomás ($p_{\text{infl}} \to K_{\text{tire}}$)** | **Fő** | Gyenge | **Erős** (lánc plafon) | **Erős** ($z_{\text{tire}}, f_r$) | Közepes ($h_{RC,\text{dyn}}$) | **Erős** ($K_{\varphi,\text{tire}}$) | **Erős** ($A_{RMS}, f_{\text{unspr}}$) |
| **Nyomtáv & Tengelytáv ($T, L$)** | Közepes | **Fő** | Közepes ($K_{\text{link}}$) | Közepes ($\rho = I_{yy}/m a b$) | **Erős** ($h_{RC}/(T/2)$) | **Erős** ($K_\varphi \propto T^2$) | **Erős** ($C_\varphi \propto T^2$) |
| **Topológia (DAA vs. 5-link ML)** | Gyenge | Közepes | **Erős** (compliance) | Közepes ($MR(\delta)$) | **Erős** (zéró-jacking) | Közepes (csomagolás) | Közepes (*stiction*) |
| **Merevségi lánc ($K_{\text{ch}}, \eta_{\text{stiff}}$)** | — | — | **Fő** | **Erős** ($K_{w,\text{eff}}$) | Közepes (elasztokinem.) | **Erős** ($\mathcal{A}_{\text{LLTD}}$) | **Erős** (HF rövidzár) |
| **Rugó & $MR(z_w)$ (6. fej.)** | Gyenge | — | Közepes ($1/MR^2$) | **Fő** | **Erős** ($z_{\text{aero}} \to h_{RC}$) | **Erős** ($K_{\varphi,\text{spr}}$) | **Erős** ($\zeta \propto 1/MR$) |
| **Roll Center ($h_{RC}, k_{RC}$)** | Gyenge | — | — | Közepes ($\Delta h_{\text{jack}}$) | **Fő** | **Erős** (Geo Share) | Közepes ($\dot{\varphi}$ sebesség) |
| **ARB & 3. Heave (8. fej.)** | Gyenge | — | **Erős** ($K_{\text{ch}}$ igény) | **Erős** ($K_{\text{heave,tot}}$) | Közepes ($\varphi_{\max}$) | **Fő** | **Erős** ($\zeta_{\text{heave}} \downarrow$!) |

---

### 10.1.2 Kvantitatív ellenpélda: egyetlen nem-csatolt változtatás dominóhatása

Tekintsük a 6–9. fejezetekben optimalizált aero-FS alapmodellt ($p_{\text{infl}} = 0.80\text{ bar} \Rightarrow K_{\text{tire}} = 100\text{ N/mm}$, $K_{w,F} = 25\text{ N/mm}$, $K_{\text{heave},3,F} = 60\text{ N/mm}$, $K_{\varphi,\text{ARB},F} = 286\text{ Nm/}^\circ$, $h_{RC,F0} = 25\text{ mm}$, $K_{\text{ch}} = 3000\text{ Nm/}^\circ$, $h_0 = 32\text{ mm}$, $h_{\min,\text{stall}} = 12\text{ mm}$). Tegyük fel, hogy egy szekvenciálisan dolgozó csapat a szezon közben $0.80 \to 0.65\text{ bar}$-ra csökkenti a töltőnyomást ($K_{\text{tire}}: 100 \to 82\text{ N/mm}$) a nagyobb mechanikai kontaktfolt érdekében, **anélkül**, hogy a futómű-alrendszereket csatoltan újraoptimalizálná:
- **Alapállapot ($K_{\text{tire}} = 100\text{ N/mm}$):** $h_{\text{dyn}} = \mathbf{12.16\text{ mm}}$ (biztonságos), $\varphi(1.7g) = 1.11^\circ$, kompozit büntetés $J_{\text{pen}} = \mathbf{3.237}$.
- **Nem-csatolt szekvenciális állapot ($K_{\text{tire}} = 82\text{ N/mm}$, változatlan futómű):** A puhább gumiabroncs önmagában $+1.19\text{ mm}$ többlet $z_{\text{tire}}$-t okoz $\Rightarrow$ $h_{\text{dyn}}$ **$10.97\text{ mm}$-re zuhan (AERO-STALL!)**, a dőlésszög $1.19^\circ$-ra nő, a kompozit büntetés pedig **$2.68\times$-osára ugrik ($J_{\text{pen}} = \mathbf{8.676}$)**!
- **Csatolt újraoptimalizálás ($K_{\text{tire}} = 82\text{ N/mm}$ mellett $K_{\text{heave},3,F} = 78\text{ N/mm}$, $K_{\varphi,\text{ARB},F} = 365\text{ Nm/}^\circ$):** Helyreállítja a biztonságos hasmagasságot ($h_{\text{dyn}} = \mathbf{12.36\text{ mm}} \ge 12.0\text{ mm}$), javítja a $\text{TLLTD}$-t ($49.68\%$) és a büntetést **$J_{\text{pen}} = \mathbf{2.883}$-ra** csökkenti — jobb eredményt érve el, mint az eredeti alapállapot!

---

## 10.2 Csatolt iteratív / beágyazott (*Nested*) Formula Student optimalizálási munkafolyamat

### 10.2.1 A háromszintű beágyazott optimalizálási architektúra (matematikai megfogalmazás)

A teljes járműszintű optimalizálási feladat egyszerre tartalmaz diszkrét architektúra-változókat (topológia, damper-elrendezés), folytonos járműdinamikai paramétereket és 30–60 dimenziós 3D kinematikai hardpoint-koordinátákat (Lamers, 2008, Ch. 4.6; Rensen, 2019, Ch. 6–7; Crahan, 1994, SAE 942505). E vegyes-egész, erősen nemlineáris feladat legrobusztusabb megoldása a **háromszintű beágyazott (*tri-level nested*) optimalizálási architektúra**:

$$\min_{\mathbf{x}_{\text{arch}} \in \mathcal{A}} \; \min_{\mathbf{x}_{\text{dyn}} \in \mathcal{D}(\mathbf{x}_{\text{arch}})} \; \min_{\mathbf{x}_{\text{kin}} \in \mathcal{K}(\mathbf{x}_{\text{arch}})} \; \mathcal{J}_{\text{rob}}(\mathbf{x}) = \mathbb{E}_{\boldsymbol{\xi}}\!\left[J_{\text{FS}}(\mathbf{x}, \boldsymbol{\xi})\right] + \lambda\,\sigma_{\boldsymbol{\xi}}\!\left[J_{\text{FS}}(\mathbf{x}, \boldsymbol{\xi})\right]$$

ahol $J_{\text{FS}}(\mathbf{x}, \boldsymbol{\xi}) = -\sum_{e \in \{\text{Skid, Acc, AutoX, End}\}} W_e\, P_e(\mathbf{x}, \boldsymbol{\xi})$ a négy Formula Student dinamikus versenyszám pontszám-súlyozott köridő-függvénye (Szűcs, 2015, Ch. 3; Goodman, 2009), $\boldsymbol{\xi}$ pedig a bizonytalan környezeti/üzemi paraméterek vektora (gumi-hőmérséklet, $K_{\text{tire}}$, aszfalt ISO-osztály, pilóta/üzemanyag tömeg).

1. **Külső hurok — Architektúra és pálya-súlyozás ($\mathbf{x}_{\text{arch}}$):**
   - Versenyszám-súlyok ($W_e$), gumiabroncs + névleges $p_{\text{infl}}$, alapterület ($T_F, T_R, L$, 4. fej.), topológia (**DAA vs. 5-linkes ML**, 3. fej.), rugó-architektúra (**2-rugós vs. 3-rugós vs. decoupled**, 8. fej.) és damper-elrendezés (**4-sarkos vs. 3-damperes vs. decoupled**, 9. fej.) kiválasztása.
2. **Középső hurok — Csatolt járműdinamikai optimalizálás ($\mathbf{x}_{\text{dyn}}$):**
   - Egyidejű $(K_{w,F/R}, K_{\text{heave},3}, K_{\varphi,\text{ARB},F/R}, h_{RC,F/R}, c_{LS/HS}, v_{\text{knee}})$ optimalizálás **MMM burkoló** (Szűcs, 2015, Ch. 5; Guiggiani, 2014, Ch. 7) + **2-DOF PSD** ($A_{RMS}$) + **Travel Budget** + **tranziens szlalom** kiértékelővel, beépítve az 5. fejezet véges $K_{\text{ch}}$ és $\eta_{\text{stiff}}$ modelljét.
3. **Belső hurok — 3D Kinematikai, elasztokinematikai és mechanikai realizáció ($\mathbf{x}_{\text{kin}}$):**
   - Rudazat-szintézis (DAA/ML *Pattern Search*, Lamers, 2008), 3D rocker $MR(z_w)$, ARB droplink, FEM-alapú *Compliance Budget* ($\eta_{\text{stiff}}$, $K_{\text{ch}}$) és 3D ütközésmentesség.
   - **Zárt visszacsatolás:** A belső hurokból kinyert *tényleges* nemlineáris paramétervektor $\boldsymbol{\theta}^{(k)} = [\eta_{\text{stiff}}, h_{\text{FAP}}(z,\varphi,\delta), k_{RC}, MR(z_w), m_{NSM}]^T$ visszatöltődik a középső hurokba!

**Alternatív célérték-kaszkád vs. Csatolt beágyazott szintézis:** A 2. fejezetben megállapított hibrid elv szerint a **célérték-kaszkád kiváló 0. iterációs kiindulópontot ($\mathbf{x}^{(0)}$)** ad a középső és belső huroknak, de önmagában (visszacsatolás nélkül) $15\text{–}20\%$ normalizált teljesítményveszteséget ($J_{\text{norm}} = 1.185$ vs. $1.000$) hagy az asztalon a nemlineáris $k_{RC}$-migráció, a véges $\eta_{\text{stiff}}$ és a gumiabroncs-csatolás miatt!

![V2-10.1. ábra](../figures/fig_v2_10_1.png)

**V2-10.1. ábra:** A háromszintű beágyazott (*Tri-Level Nested*) Formula Student futómű-optimalizálási architektúra: 1. szint (architektúra és járműcsomag), 2. szint (kinematikai *hardpoint*, RC és $MR(z)$ szintézis), 3. szint (beállítás, Monte Carlo robusztussági szűrő és iteratív fixpont-visszacsatolás).

---

### 10.2.2 Konvergenciakritériumok és Monte Carlo robusztusság-ellenőrzés

- **Fixpont-iterációs konvergencia:** A középső és belső hurok közötti iteráció akkor konvergált, amikor két egymást követő ciklus visszacsatolt paraméterei között $\|\Delta\boldsymbol{\theta}^{(k)}\|_\infty < \varepsilon$ (tipikusan $\varepsilon = 10^{-3}$, azaz $\Delta\eta_{\text{stiff}} < 0.1\%$, $\Delta h_{RC,\text{dyn}} < 0.1\text{ mm}$). MATLAB-benchmarkunkban a 0. (szekvenciális) iterációtól ($J_{\text{norm}} = 1.185$, $\|\Delta\boldsymbol{\theta}\|_\infty = 0.432$) a **4. iterációra** a rendszer egzaktul konvergált ($\eta_{\text{stiff}} = 0.881$, $h_{RC,\text{dyn}} = 16.88\text{ mm}$, $J_{\text{norm}} = \mathbf{1.000}$, $\|\Delta\boldsymbol{\theta}^{(4)}\|_\infty = 0.0012$).
- **Monte Carlo robusztusság ($\mathbb{E}[J] + \lambda\sigma[J]$, $N = 500$ futás, $\pm 8\%$ $K_{\text{tire}}$ bizonytalanság, $\lambda = 1.5$):**
  - *Determinisztikus, stall-határra kihegyezett optimum:* $\mathbb{E}[J] = 4.857$, $\sigma[J] = 3.061 \Rightarrow \mathcal{J}_{\text{rob}} = \mathbf{9.448}$ (kis guminyomás-ingadozásra összeomlik az aero-platform!).
  - *Robusztus csatolt optimum:* $\mathbb{E}[J] = 3.328$, $\sigma[J] = \mathbf{0.282} \Rightarrow \mathcal{J}_{\text{rob}} = \mathbf{3.752}$ (**$-60.3\%$ robusztussági büntetés-csökkenés** és több mint **$10\times$ kisebb teljesítmény-szórás**!).

![V2-10.2. ábra](../figures/fig_v2_10_2.png)

**V2-10.2. ábra:** A szekvenciális (csatolatlan) tervezés és a relaxált csatolt fixpont-iteráció konvergencia-összehasonlítása, valamint a Monte Carlo robusztussági eloszlás ($N = 4000$, $\pm 15\%$ paraméterzaj): determinisztikus perem-optimum (aero *stall*-tüskével) vs. robusztus $\mathbb{E}[J] + \lambda\sigma[J]$ optimum.

---

### 10.2.3 Pályateszt-visszacsatolás és szisztematikus modell-frissítés

Az optimalizálási lánc csak a **fizikai validációval és zárt pályateszt-visszacsatolással** válik teljessé (Adams, 1993, Ch. 16, pp. 110–125; Deakin et al., 1998, SAE 983020, p. 115; Szűcs, 2024):
1. **K&C és statikus próba (műhely):** Kerékszintű merevség ($K_{w,\text{mért}}$), *stiction*-hiszterézis, váz torziós merevség ($K_{\text{ch}}$) és valós $MR(z_w)$ visszamérése $\to$ $\eta_{\text{stiff}}$ kalibrálása.
2. **Dinamikus telemetria (pálya):** 4 kerékút-szenzor (lézeres hasmagasság-mérő + potenciométerek), IMU ($a_x, a_y, \dot{\psi}$), kormányszög és gumi-hőkamera adatai alapján *aero squat* ($h_{\text{dyn}}(v)$), dőlési gradiens ($\partial\varphi/\partial a_y$) és alul-/túlkormányozottsági diagram (MMM-korreláció) visszaigazolása.
3. **Modell-frissítés (*System Identification*):** A szimulációs és mért eltéréseket (pl. valós gumiabroncs $K_{\text{tire}}$, hőmérséklet-függő $\mu(F_z)$, valós aero $C_L A$) visszatápláljuk a középső hurokba, és 1–2 célzott *blade-ARB / packer / klikk* iterációval lezárjuk a szimuláció és a valóság közötti rést!

---

#### 10.2. táblázat: Rendszerszintű optimalizálási architektúrák összehasonlítása (Szekvenciális vs. Beágyazott vs. Monolitikus)

| Szempont | 1. Szekvenciális (1-menetes kaszkád) | 2. Háromszintű beágyazott (*Nested*, **AJÁNLOTT**) | 3. Monolitikus egyidejű (*All-at-Once*) |
|---|---|---|---|
| **Keresztcsatolás kezelése (DSM)** | Gyenge (utólagos $p_{\text{infl}} / \eta_{\text{stiff}}$ hiba!) | **Kiváló** (zárt $\boldsymbol{\theta}^{(k)}$ fixpont-iteráció) | Elméletileg egzakt, de lokális minimumokba ragad |
| **Vegyes diszkrét–folytonos tér (DAA/ML, 4/3 damper)** | Csak manuális esettanulmányokkal | **Természetesen kezeli** (külső vs. belső hurok!) | Nagyon nehéz (MINLP dimenzió-átok, 60+ változó) |
| **Számítási költség & mérnöki átláthatóság** | Legkisebb; átlátható, de szuboptimális | **Kiváló egyensúly** (3–5 iteráció, fizikai diagnosztika) | Extrém magas; „fekete doboz” jellegű |
| **Robusztusság ($\mathbb{E}[J] + \lambda\sigma[J]$)** | Nincs (gyakran perem-érzékeny) | **Beépített** Monte Carlo szűrés a középső hurokban | Számításigényes (szurrogátum-modell kötelező) |
| **Tipikus hibamód** | Dominó-effektus, *aero-stall* guminyomás-váltáskor | Elmaradó FEM/K&C visszacsatolás ($\eta_{\text{stiff}} = 1$ illúzió) | Modellhibára túltanult (*overfitted*), fizikailag törékeny optimum |

---

### Hivatkozott források (10. fejezet)

- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 16 (*Vehicle Testing & Tuning*, pp. 110–125).
- **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I & II* (SAE Technical Papers 942505 & 942506), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 147–186.
- **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE Technical Paper 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
- **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE Technical Paper 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
- **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, MPhil Thesis, Aston University.
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 7–9 (*Handling of Race Cars, Ride/Road Holding & Handling with Roll Motion*).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology — Ch. 3–6.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 18 (*Load Transfer*) & Ch. 22 (*Dampers*).
- **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis, Eindhoven University of Technology — Ch. 6–7.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME — 3–5. & 7. fejezet.
- **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásanyag*, BME FRT / Motorsport.
