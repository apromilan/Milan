# 2. fejezet: Optimalizálási paradigmák — Célérték-kaszkád vs. Közvetlen numerikus optimalizálás
*(Optimization Paradigms: Target-Driven Cascades vs. Direct Numerical Optimization)*

> **Folytonosság az I. kötettel:** Jelen fejezet közvetlenül az I. kötet **1.1.2.** (köridő-érzékenység alapjai) és **3.3.2.** (Milliken Moment Method — *Grip, Balance, Control, Stability* definíciói) alfejezeteire, valamint a jelen kötet **1. fejezetének** pályasúlyozott *Sweet Spot* alapegyenleteire épül. Az MMM és a biciklimodell alapdefinícióit nem ismételjük meg; helyette szisztematikusan összehasonlítjuk a **felülről lefelé építkező célérték-kaszkádot (*Top-Down Target-Setting Cascade*)** és a **közvetlen fizika-alapú numerikus optimalizálást (*Direct Physics-Based Optimization*)**, és objektív matematikai döntési keretrendszert adunk arra, mikor melyik paradigma vezet gyorsabb és robusztusabb Formula Student futóműhöz.

---

## 2.1 Pálya- és versenyszám-vezérelt motiváció: Miért nem mindegy, hogyan optimalizálunk?

Az 1. fejezetben igazoltuk, hogy egy Formula Student autó optimális merevsége és csillapítása érzékenyen függ a pálya felületétől (ISO A/B vs. ISO C) és a versenyszám domináns kanyartipológiájától (Skidpad, Autocross, Endurance, Acceleration). Amint azonban a 2-paraméteres $(K_w, \zeta)$ alapkérdésről továbblépünk egy valós futómű **20–60 csatolt tervezési változójára** ($T_F, T_R, L$, 3D lengőkar-bekötési pontok, $MR(z)$, $K_s$, $K_{\text{ARB}}$, $K_{\text{heave}}$, 4-utas csillapítás, $K_{\text{ch}}$), alapvető módszertani elágazáshoz érkezünk:

- **1. Paradigma — Célérték-kaszkád (*Target-Driven Cascade*):** A járműszintű teljesítménycélokat fizikai alaptörvények és tapasztalati szabályok mentén fokozatosan bontjuk le alrendszeri célértékekre ($f_r, \text{TLLTD}, \partial\varphi/\partial a_y, \zeta, h_{RC}, \text{AD/AS}$), majd ezekből analitikusan vagy izolált alrendszer-számítással határozzuk meg a hardver-specifikációkat.
- **2. Paradigma — Közvetlen numerikus optimalizálás (*Direct Physics-Based Optimization*):** Egy fizikai járműmodell (MMM, MAP, QSS-LTS vagy tranziens LTS) köré közvetlenül matematikai optimalizáló algoritmust (Pareto-GA, Pattern Search, SQP, Kriging-szurrogátum) építünk, amely a hardver-változókat közvetlenül a köridő vagy a többkritériumú dinamikai teljesítmény alapján hangolja.

A két paradigma közötti választás nem ízlés kérdése: az **elérhető modellhűség**, a **paraméter-bizonytalanság** (különösen a hideg/meleg FS gumiabroncs-adatok és a változó pályaérdesség) és a **paraméter-keresztcsatolások erőssége** határozza meg, melyik ad megbízhatóbb eredményt.

---

## 2.2 Felülről lefelé építkező célérték-kaszkád (*Top-Down Target-Setting Cascade*)

A klasszikus motorsport-mérnöki gyakorlatban (Milliken & Milliken, 1995, Ch. 18 & 22; Rouelle, 2015; Szűcs, 2015, Ch. 3–5) a tervezés hierarchikus kaszkádként zajlik:

$$\underbrace{\text{1. szint: Pálya \& } G\text{–}G\text{–}V \text{ köridő-érzékenység}}_{\partial t_{\text{lap}} / \partial m,\; \partial t_{\text{lap}} / \partial \mu_y,\; \partial t_{\text{lap}} / \partial C_L A} \;\longrightarrow\; \underbrace{\text{2. szint: Járműszintű dinamikai célok}}_{f_{r,F/R},\; \text{TLLTD},\; \partial\varphi/\partial a_y,\; \zeta,\; \Delta h_{\text{aero}}} \;\longrightarrow\; \underbrace{\text{3. szint: Hardver-specifikációk}}_{K_s,\; K_{\text{ARB}},\; MR(z),\; \text{3D bekötési pontok}}$$

### 2.2.1 Az 1. szint: $G\text{–}G\text{–}V$ és köridő-érzékenységi súlyozás

Szűcs (2015, Ch. 3.2, pp. 23–25) Formula Student Germany (FSG) és Formula Student Austria (FSA) pályákon végzett tömegpont-alapú (OptimumLap) köridő-érzékenységi elemzése kvantitatívan megmutatja, hogyan képez le egy első szintű kaszkád mérnöki prioritásokat:
- **Oldalirányú vs. hosszirányú tapadás:** 1 másodperc köridő-javuláshoz átlagosan $\Delta\mu_y \approx +0.063$ oldalirányú, illetve $\Delta\mu_x \approx +0.224$ hosszirányú tapadásnövelés szükséges — az **oldalirányú tapadás $3.5\times$ érzékenyebb** a hosszirányúnál FS pályán!
- **Leszorítóerő vs. légellenállás:** 1 másodperc nyereséghez $\Delta C_L \approx +0.588$, míg $\Delta C_D \approx -6.34$ szükséges — a leszorítóerő több mint **$10\times$ nagyobb súlyú**, mint a légellenállás.
- **Tömegérzékenység:** $\partial m / \partial t_{\text{lap}} \approx 76.3\text{ kg/s}$ (FSG), ill. $108.2\text{ kg/s}$ (FSA), átlagosan $\sim 92\text{ kg/s}$ (a tömegpont-modellben, amely még nem tartalmazza a terhelésérzékenységi többlet-tapadásveszteséget!).

### 2.2.2 A 2–3. szint: Analitikus inverzió és hibaterjedés

A kaszkád 2. szintjén a tervező cél-tartományokat rögzít (pl. $f_{r,F} = 3.2\text{ Hz}$, *Flat Ride* arány $f_{r,R}/f_{r,F} = 1.10$, $\text{TLLTD} = 52\%$, $\partial\varphi/\partial a_y = 1.2^\circ/g$, $h_{RC,F} = 30\text{ mm}$, $\text{AD} = 35\%$), majd a 3. szinten zárt fizikai összefüggésekkel (I. kötet 5–9. fejezet) visszaszámolja a rugómerevségeket, stabilizátorokat és lengőkar-bekötéseket.

**Miért rendkívül erős a célérték-kaszkád?**
- **Fizikai átláthatóság (*interpretability*):** Minden egyes hardver-paraméter mögött egyértelmű fizikai ok-okozati lánc áll — a csapat és a *Design Event* zsűri számára közvetlenül igazolható.
- **Robusztusság modellhibával szemben:** Mivel a cél-tartományok (pl. $\text{TLLTD} \approx w_F + 2\text{–}5\%$, $\zeta \in [0.35, 0.55]$) évtizedes empirikus és fizikai stabilitási sávokon alapulnak, a kaszkád nem „túloptimalizál” (*overfit*) egy pontatlan gumi- vagy CFD-modell numerikus artefaktumaira.

**Hol törik meg a célérték-kaszkád?**
A kaszkád implicit feltételezése, hogy a 2. szintű célok **egymástól függetlenül** választhatók és a 3. szintű alrendszerek **gyengén csatoltak**. Erős nemlinearitások (pl. 4D aero-térkép, 5-linkes 3D kinematika, soros gumi–váz compliance) esetén azonban két külön-külön „optimális” célérték fizikailag ellentmondhat egymásnak, vagy szuboptimális kompromisszumba kényszeríti a rendszert.

---

## 2.3 Közvetlen fizika-alapú numerikus optimalizálás (*Direct Physics-Based Optimization*)

### 2.3.1 Általános matematikai megfogalmazás és Pareto-frontok

A közvetlen optimalizálás a futómű-tervezést formális, korlátozott többcélú matematikai programozási feladatként írja fel:

$$\min_{\mathbf{x} \in \mathcal{X} \subset \mathbb{R}^n} \; \mathbf{J}(\mathbf{x}) = \begin{bmatrix} J_1(\mathbf{x}) \\ J_2(\mathbf{x}) \\ \vdots \\ J_m(\mathbf{x}) \end{bmatrix}, \qquad \text{feltéve, hogy} \quad \begin{cases} g_j(\mathbf{x}) \le 0, & j = 1, \dots, p \\ h_k(\mathbf{x}) = 0, & k = 1, \dots, q \\ x_{i,\min} \le x_i \le x_{i,\max}, & i = 1, \dots, n \end{cases}$$

ahol $\mathbf{x}$ a hardver-döntési változók vektora (pl. $K_{w,F}, K_{w,R}, K_{\text{ARB},F/R}, h_{RC,F/R}, c_{LS/HS}$, vagy 5-linkes bekötési koordináták $\mathbf{p} \in \mathbb{R}^{30}$; Simionescu & Beale, 2002, Eq. 1–5), $\mathbf{J}(\mathbf{x})$ a konfliktusos teljesítménymutatók vektora (pl. $[t_{\text{Autocross}},\, \sigma_{F_z},\, \Delta h_{\text{aero}},\, -M_{\text{stability}}]^T$), $g_j$ és $h_k$ pedig a fizikai, geometriai (ütközési) és FS szabályzati kényszerek.

Egy $\mathbf{x}^* \in \mathcal{X}$ megoldás **Pareto-optimális**, ha nem létezik olyan megengedhető $\mathbf{x}$, amelyre minden $r$-re $J_r(\mathbf{x}) \le J_r(\mathbf{x}^*)$ és legalább egy $r$-re szigorúan $J_r(\mathbf{x}) < J_r(\mathbf{x}^*)$. A megoldáshoz három fő numerikus algoritmus-osztályt használunk:
1. **Gradiens-alapú módszerek (SQP, *Interior-Point*):** Gyors lokális konvergencia sima, differenciálható analitikus modelleken (pl. 2-DOF PSD, kvázistatikus merevség-allokáció), de lokális minimumba ragadhatnak és érzékenyek a numerikus zajra.
2. **Deriváltmentes közvetlen keresés (*Generalized Pattern Search — GPS / MADS*):** Lamers (2008, App. B, pp. 87–90) pontosan ezt alkalmazta 5-linkes FS futómű kinematikai optimalizálására, mert a nemlineáris kényszer-egyenletrendszerek, ütközés-ellenőrzések és gumi-interpolációk gyakran **nem differenciálhatók vagy szakaszonként folytonosak**.
3. **Evolúciós többcélú algoritmusok (NSGA-II, MOEA/D) és szurrogátum-modellek:** Globális Pareto-front feltárására alkalmasak. Drága kiértékelés (pl. tranziens MBS vagy teljes köridő-szimuláció) esetén **Kísérlettervezéssel (DOE — *Latin Hypercube Sampling*)** és **szurrogátum-modellekkel (*Response Surface Methodology — RSM*, ill. *Kriging / Gaussian Process*)** közelítjük $\mathbf{J}(\mathbf{x})$-et, $10^2\text{–}10^3\times$-os gyorsítással.

### 2.3.2 Globális érzékenységelemzés: Sobol-indexek és a keresztcsatolás mérése

Mielőtt bármilyen numerikus optimalizálót futtatnánk, a **variancia-alapú Sobol-érzékenységelemzés** megmutatja, mely változók dominálják a teljesítményt, és mekkora a nemlineáris keresztcsatolás súlya. Egy $Y = f(\mathbf{x})$ kimenet teljes varianciája $\text{Var}(Y)$ az ANOVA–Sobol felbontás szerint:

$$S_i = \frac{\text{Var}_{x_i}\!\left(\mathbb{E}_{\mathbf{x}_{\sim i}}[Y \mid x_i]\right)}{\text{Var}(Y)} \quad (\text{elsőrendű főhatás}), \qquad S_{Ti} = 1 - \frac{\text{Var}_{\mathbf{x}_{\sim i}}\!\left(\mathbb{E}_{x_i}[Y \mid \mathbf{x}_{\sim i}]\right)}{\text{Var}(Y)} \quad (\text{teljes hatás})$$

A különbség, $S_{Ti} - S_i$, közvetlenül méri az $i$-edik paraméter **minden más paraméterrel való nemlineáris interakcióját**! Ha $\sum S_i \approx 1$, a rendszer additív (a célérték-kaszkád és az egyenkénti hangolás jól működik); ha $1 - \sum S_i > 0.10\text{–}0.15$, akkor erős csatolás van jelen, és közvetlen többváltozós optimalizálás szükséges.

#### 2.1. táblázat: Kvantitatív Sobol-érzékenységi elemzés az 1. fejezet FS csatolt modelljére ($N = 2048$ Saltelli-minta, ISO C Autocross/Endurance)

| Döntési változó ($x_i$) | Tartomány | Elsőrendű főhatás ($S_i$) | Teljes hatás ($S_{Ti}$) | Keresztcsatolás ($S_{Ti} - S_i$) | Módszertani következtetés |
|---|---|---:|---:|---:|---|
| **Kerékmerevség ($K_w$)** | $20\text{–}75\text{ N/mm}$ | **0.575** | **0.663** | $0.088$ | Domináns főhatás + erős csatolás ARB-vel és $\zeta$-vel |
| **ARB-hányad ($K_{\varphi,\text{ARB}}/K_{\varphi,\text{susp}}$)** | $10\%\text{–}65\%$ | $0.169$ | **0.278** | **0.108** | Teljes hatásának ~39%-a tisztán keresztcsatolás (*warp* + $\zeta_{\text{roll}}$)! |
| **Csillapítási tényező ($\zeta$)** | $0.22\text{–}0.75$ | $0.078$ | $0.143$ | **0.065** | Teljes hatásának ~45%-a interakció $K_w$-vel és az ARB-vel |
| **Roll Center ($h_{RC}$)** | $10\text{–}80\text{ mm}$ | $0.035$ | $0.043$ | $0.008$ | Főként dőléskar/jacking hatás; camberrel csatolva nő a súlya |
| **Összesített additív arány** | — | $\sum S_i = 0.858$ | — | $1 - \sum S_i = \mathbf{0.142}$ | **14.2% tisztán többváltozós interakció** (egyenkénti hangolással láthatatlan!) |

### 2.3.3 Dinamikai kiértékelési motorok: MMM/MAP vs. QSS-LTS vs. Tranziens LTS

A közvetlen optimalizálás eredményének minőségét alapvetően meghatározza a célfüggvényt kiértékelő járműdinamikai motor:

1. **Milliken Moment Method (MMM) & Guiggiani MAP burkoló-optimalizálás:**
   Az I. kötet 3.3.2. alfejezetében bemutatott MMM ($C_N\text{–}A_y$) diagram és Guiggiani (2014, Ch. 6.10 & 7.6, pp. 159–166, 225–232) **Map of Achievable Performance (MAP)** térképe ($(\rho, \delta)$ és $(\beta, \rho)$ sík) a jármű teljes nemlineáris kanyarodási határegyensúlyát méri fel állandó sebességeken. Optimalizálási célfüggvényként maximalizálhatjuk a *Grip*-et ($a_{y,\max}$), miközben kényszerként előírjuk a *Stability* és *Control* deriváltak alsó korlátját (Szűcs, 2018) — így elkerülhető a „gyors, de vezethetetlenül túlkormányozott” optimum.
2. **Kvázistatikus Lap-Time Simulation (QSS-LTS):**
   A pályát görbületi szegmensekre bontja, minden ponton a $G\text{–}G\text{–}V$ burkolóból (vagy kvázistatikus 4-kerekű egyensúlyból) számítja a maximális sebességet, majd előre-hátra integrálja a gyorsítási és fékezési profilt (Szűcs, 2015, Ch. 3; Goodman, 2009). **Előnye:** ezredmásodperces futásidő, alkalmas globális DOE/GA-ra. **Vakfoltja:** nem látja a csillapítást ($c_w$), a roll/yaw fáziskésést ($\phi_{\text{lag}}$), a gumi relaxációs hosszát ($\sigma_\alpha$) és az útegyenetlenséget (PSD)!
3. **Tranziens időtartománybeli LTS (optimális irányítás / vezetőmodell):**
   Teljes differenciálegyenlet-rendszer (roll, pitch, yaw, 4 kerék függőleges dinamikája + tranziens gumi + útprofil) időbeli integrálása optimális irányítással (pl. *Direct Collocation*) vagy zárt hurkú vezetőmodellel. **Előnye:** közvetlenül optimalizálható vele a lengéscsillapítás, a kerékvető-elnyelés és a szlalom-tranziens. **Hátránya:** $10^3\text{–}10^5\times$ lassabb, és az eredmény érzékeny a vezetőmodell / pálya-diszkretizáció paramétereire.

---

## 2.4 Kritikus összehasonlítás és a Hibrid (kétlépcsős) paradigma

### 2.2. táblázat: Optimalizálási paradigmák és kiértékelési motorok rendszerszintű összehasonlítása

| Paradigma / Eszköz | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatások / Tipikus csapdák (*Failure Modes*) | Mikor optimális FS-ben? |
|---|---|---|---|---|
| **Célérték-kaszkád** (*Top-Down Cascade*) | Gyors, fizikailag átlátható, robusztus bizonytalan gumi-/aero-adatokra, könnyű pályahangolás | Nem látja a nemlineáris paraméter-interakciókat ($1 - \sum S_i$) | Egymásnak ellentmondó alrendszeri célok (pl. alacsony $h_{RC}$ + kis dőlés + lágy ARB) | Koncepciófázis, új csapat, hiányos TTC/CFD adatok |
| **MMM / MAP burkoló-optimalizálás** | Globálisan látható *Grip, Balance, Control, Stability*; gyors kiértékelés | Állandósult / pszeudo-tranziens; nem tartalmazza a pálya időbeli súlyozását és a 2-DOF PSD-t | Csak egy sebességre optimalizálva elromlik az aero-egyensúly más sebességtartományban (Guiggiani, 2014, Fig. 7.41–7.42) | Alapegyensúly (TLLTD, CoP, $w_F$, $T_F/T_R$, Ackermann) finomhangolása |
| **QSS-LTS optimalizálás** | Közvetlen köridő-súlyozás valódi FS pályákra; kiváló DOE/Sobol-hoz | Vak a csillapításra, tranziens fáziskésésre és az útegyenetlenségre | Ha vakon futtatjuk, végtelenül merev rugókat és zéró dőlést „optimalizál” ki! | Architektúra-szintű döntések ($m, C_L A, L, T$, 2WD vs. 4WD, áttétel) |
| **Tranziens LTS + 2-DOF PSD** | Kezeli a csillapítást, kerékvetőt, szlalom fáziskésést és $\sigma_{F_z}$-t | Nagy számítási költség; erős függés a vezetőmodell és a gumi-tranziens pontosságától | „Szimulátor-specifikus” túloptimalizálás (*overfitting*), ha nincs pályateszt-validáció | Részletes csillapítás-, ARB/heave- és 3D elasztokinematika-optimalizálás |
| **Hibrid kétlépcsős paradigma** (*Cascade $\to$ Direct*) | Ötvözi a kaszkád fizikai robusztusságát a numerikus optimalizálás csatolt pontosságával | Kétfázisú munkafolyamatot és tudatos kényszer-definiálást igényel | Csak akkor működik, ha a szurrogátum/LTS modell kalibrált és a kényszerek fizikailag pontosak | **Ajánlott etalon módszertan versenyképes FS csapatoknak** |

### Mikor tér el a célérték-kaszkád és a közvetlen optimalizálás eredménye?
1. **Erős nemlineáris csatolásnál (pl. 5-linkes kinematika, progresszív $MR(z)$, 4D aero-térkép):** A közvetlen optimalizálás képes olyan nem nyilvánvaló megoldásokat találni (pl. aszimmetrikus IC-migráció a zéró jackinghez; Lamers, 2008, Ch. 6.1), amelyeket a célérték-kaszkád sosem fedezne fel.
2. **Magas modell-bizonytalanságnál (pl. ismeretlen pálya-aszfalt vagy nem kalibrált hideg gumi):** A közvetlen numerikus optimalizáló hajlamos a tervezési tér peremén lévő, éles, érzékeny optimumot választani, míg a célérték-kaszkád robusztusabb „biztonságos völgyben” marad. A megoldás a **robusztus közvetlen optimalizálás**, ahol nem $J(\mathbf{x})$-et, hanem a várható érték és szórás kombinációját minimalizáljuk: $\min_{\mathbf{x}} \left(\mathbb{E}_\xi[J(\mathbf{x}, \xi)] + \lambda\,\sigma_\xi[J(\mathbf{x}, \xi)]\right)$.

---

## 2.5 Lépésről lépésre alkalmazható mérnöki döntési munkafolyamat

1. **Adatminőség és modellhűség auditja:** Ellenőrizzük a bemenetek bizonytalanságát (TTC gumiadatok pontossága, CFD aero-térkép, mért út-PSD). Ha a bizonytalanság $> 20\%$, maradjunk a célérték-kaszkádnál vagy használjunk robusztus ($\mathbb{E} + \lambda\sigma$) célfüggvényt.
2. **1. lépcső — Célérték-kaszkád (fizikai keretkijelölés):** QSS köridő-érzékenységből és 1. fejezetbeli *Sweet Spot* számításból határozzuk meg a fizikai kiindulópontot ($\mathbf{x}_0$) és a megengedhető tartományokat ($\mathbf{x}_{\min}, \mathbf{x}_{\max}$).
3. **2. lépcső — DOE + Sobol-érzékenységi szűrés:** Futtassunk $N \approx 512\text{–}2048$ Latin Hypercube / Saltelli kiértékelést. Azokat a változókat, amelyekre $S_{Ti} < 0.02$, rögzítsük a célérték-kaszkád értékein (dimenziócsökkentés!); az erős interakciójú ($S_{Ti} - S_i > 0.05$) paramétereket vonjuk be közvetlen optimalizálásba.
4. **3. lépcső — Közvetlen többcélú optimalizálás:** Sima analitikus dinamikára SQP / NSGA-II, nem-sima 3D kinematikára / ütközésvizsgálatra GPS/MADS (Lamers, 2008, App. B), drága tranziens LTS-re Kriging szurrogátum-optimalizálás.
5. **4. lépcső — Pareto-kiválasztás és MMM/MAP stabilitás-ellenőrzés:** A Pareto-frontról válasszuk ki a *Balance*, *Control* és *Stability* korlátokat (Guiggiani MAP + Milliken MMM) kielégítő, paraméter-bizonytalanságra legkevésbé érzékeny megoldást.

![V2-2.1. ábra](../figures/fig_v2_2_1.png)

**V2-2.1. ábra:** A *Top-Down* célérték-kaszkád, a közvetlen numerikus optimalizálás és a hibrid kétlépcsős paradigma összehasonlító blokkdiagramja, valamint a futómű-paraméterek ($K_w$, ARB-arány, $\zeta$, $h_{RC}$) elsőrendű ($S_i$) és interakciós ($S_{Ti} - S_i$) Sobol-érzékenységi indexei.

![V2-2.2. ábra](../figures/fig_v2_2_2.png)

**V2-2.2. ábra:** Kétkritériumú Pareto-front (mechanikai tapadásveszteség vs. platform-instabilitás) a célérték-kaszkád, a determinisztikus Pareto-optimum és a robusztus ($\mathbb{E}[J] + \lambda\sigma[J]$) munkapont összevetésével, valamint a Guiggiani-féle MAP stabilitási határ és a Milliken MMM-burkoló.

---

### Hivatkozott források (2. fejezet)

- **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I: Theory & Methodology* (SAE 942505) & *Part II: Examples* (SAE 942506), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 147–184.
- **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, MPhil Thesis, Aston University.
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Springer — Ch. 6.10 & Ch. 7.6 (*Map of Achievable Performance — MAP*, pp. 159–168, 225–232).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), TU Eindhoven — Ch. 4–6 & App. B (*Generalized Pattern Search & MADS*, pp. 87–90).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics (RCVD)*, SAE International — Ch. 8 (*The Moment Method*), Ch. 18, Ch. 22.
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / Formula Student Symposium Győr.
- **Simionescu, P. A. & Beale, D. (2002):** *Synthesis and analysis of the five-link rear suspension system used in automobiles*, Mechanism and Machine Theory, 37(9), pp. 815–832.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME — Ch. 3 (*Köridő-érzékenységi elemzés*, pp. 21–26) & Ch. 5 (*MRA Moment Method*, pp. 49–60).
- **Szűcs, G. (2018):** *Generating MMM diagram for defining the safety margin of self driving cars*, IOP Conf. Ser.: Mater. Sci. Eng., 393, 012128.
