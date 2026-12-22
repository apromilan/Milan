# 10. fejezet: Zárt hurkú tervezési munkafolyamat, többtest-/Simscape-verifikáció és pályateszt-validáció
*(Closed-Loop Design Workflow, Multibody/Simscape Verification and Track Validation)*

> **Kereszthivatkozások és folytonosság:** A hagyományos futóművek zárt hurkú optimalizálási és validációs elveit a **II. kötet 10.1–10.2. alfejezete** fektette le. Jelen zárófejezet a **III. kötet 1–9. fejezetének** minden elméleti és optimalizálási modulját egyetlen, nulláról implementálható, **paraméteres zárt hurkú V-modellbe** integrálja — a 7-DOF MATLAB modelltől az MSC ADAMS/Car többtest- és Simscape–VI-CarRealTime hidraulikus ko-szimuláción, valamint a Brown–Miller többtengelyű fáradásvizsgálaton át a próbapadi és a Formula Student pályateszt-validációig.
>
> **Jelölés- és konvenció-normalizálás:** Minden verifikációs metrika az egységes ISO 8855 rendszerben szerepel ($+X$ előre, $+Y$ balra, $+Z$ felfelé, $\varphi$ = roll, $\theta$ = pitch, $r = \dot{\psi}$ = legyezési szögsebesség, $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$). Peixoto (2026, Ch. 5) ADAMS/Car eredményei eleve $MR = \delta_w/\delta_s$ konvenciójúak; Carlomagno (2020) $283\text{–}368\text{ bar}$-os próbaterheléseit ($1554.2\text{ kg}$ `SportCar`) külön skálázzuk a $\sim 250\text{ kg}$-os FS próbapadra ($150\text{–}225\text{ bar}$).

---

## 10.1 Paraméteres, célérték-propagáló zárt hurkú tervezési munkafolyamat

### 10.1.1 Teljes, nulláról implementálható paraméteres munkafolyamat (V-modell) és Monte Carlo robusztusság

Egy szétválasztott vagy hidraulikus FS futómű fejlesztése során az aerodinamikai térkép ($C_L A, \text{CoP}, \varphi_{\text{plateau}}$), a gumiabroncs-adatok ($K_{\text{tire}}, C_\alpha$) és a járműtömeg a szezon folyamán többször módosul. Ha a kinematika, a rugóméretezés, a 7-DOF dinamika és a VEM kézi fájlátadással kapcsolódik, az iterációk szétcsúsznak. A megoldás egy **egyetlen központi paraméter-adatbázisból (*Single Source of Truth*) táplálkozó, célérték-propagáló zárt hurkú munkafolyamat**:

1. **Bemeneti réteg:** Jármű-inercia ($m_{SM}, m_{NSM}, I_{xx}, I_{yy}$), CFD aerotérkép ($\delta_{\text{clr}}, \delta_{\text{aero}}, \text{CoP}(h_F, h_R), \Delta C_L A(\varphi)$), gumiabroncs-modell ($K_{\text{tire}}$, Magic Formula) és pálya-PSD (ISO A–C).
2. **Architektúra-kapu (7. fejezet):** Elérhető $(K_h, K_\varphi)$ és $(\zeta_h, \zeta_\varphi)$ teszt + tömeg-/súrlódás-kompenzált $\Delta t_{\text{net}}(\mathcal{A})$ döntés (4-sarkos vs. 3-elemű vs. 2-módusú *Decoupled* vs. 2-módusú / 4-módusú *HIS*).
3. **Modális merevség- és akkumulátor-NLP (8. fejezet):** Mechanikus ($K_{s,h}, K_{s,r}, MR_h, MR_r, K_{\text{hlp}}, \text{AD}, \text{AL}$) vagy hidraulikus ($A_{\text{wheel}}, A_{\text{central}}, P_0, V_0, A_{\text{orif}}, \lambda_L$) paraméterek automatikus megoldása.
4. **Kinematikai és csillapítási szintézis (9. fejezet):** DEFT-Funnel lengőkar- (alacsony $h_{RC}$, $\Delta y_{RC}$, 1D bekötés-orientáció) és 16-változós bellcrank-optimalizálás ($\eta_{\text{dec}} \to 100\%$), majd kétlépcsős EUSAMA + tranziens $\text{LLTD}(t)$ csillapítás-hangolás.
5. **Többszintű szimulációs és szerkezeti verifikáció (10.1.2):** ADAMS/Car MBS, Simscape–VI-CRT ko-szimuláció, Abaqus/ANSYS VEM + Brown–Miller fáradás + monocoque compliance budget ($K_{\text{attach}}$).
6. **Próbapadi és pályateszt-validáció (10.2):** A mért $K_w, c_d, \beta_{\text{eff}}, \text{CLT}$, Skidpad és szlalom telemetria visszacsatolása a központi adatbázisba (modell-kalibráció).

#### Monte Carlo robusztussági verifikáció
Mivel a 6.1.1. alfejezetben igazoltuk, hogy már $\pm 5\%$ CFD-bizonytalanság $\pm 7$ százalékponttal eltolja az $\text{AD}_{\text{req}}$-t, a gyártás előtt kötelező $N_{\text{MC}} \ge 1000$ futásos **Monte Carlo robusztussági elemzést** végezni a bizonytalan paramétervektoron ($\mathbf{p} \sim \mathcal{N}(\boldsymbol{\mu}_p, \boldsymbol{\Sigma}_p)$: CFD $\pm 5\%$, $K_{\text{tire}} \pm 8\%$, bellcrank furattűrés $\pm 0.05\text{ mm}$, $K_{\text{attach}} \pm 15\%$, HIS $\alpha_{\text{air}} \in [0, 1\%]$ és $\Delta T_{\text{gas}} \in [0, +25\text{ K}]$):

$$\mathbb{P}\Bigl(\,\delta_{h,F}^{\text{br}}(\mathbf{p}) \le \delta_{\text{clr}} \;\wedge\; \zeta_{\text{hop},k}(\mathbf{p}) < 1.0 \;\wedge\; P_{\min}(\mathbf{p}) \ge P_{\text{vap}} + \Delta P_{\text{safe}} \;\wedge\; \frac{\Delta K_r}{K_r}(\mathbf{p}) \le 2\%\,\Bigr) \;\ge\; 0.95 \tag{V3-10.1}$$

### 10.1.2 Többszintű verifikációs mátrix (7-DOF $\leftrightarrow$ ADAMS/Car $\leftrightarrow$ Simscape–VI-CRT $\leftrightarrow$ VEM & Brown–Miller)

Az analitikus és 7-DOF modellek egyszerűsítéseit négy egymásra épülő, független verifikációs szinttel kell lefedni:

1. **1. szint — 7-DOF MATLAB $\leftrightarrow$ MSC ADAMS/Car MBS (Peixoto, 2026, Ch. 5.3–5.6, Table 5.4–5.6, pp. 97–104):**
   Négy kötelező MBS teszt: (a) párhuzamos berugózás, (b) ellentétes roll ($\pm 27.5\text{ mm} \equiv 2.6^\circ$), (c) **egykerekes gerjesztés** (amely leleplezi a rejtett bal–jobb aszimmetriát!), és (d) kormányzási söprés.
   - *Hibametrikák és elért eredmények:*
     $$\varepsilon_{MR} = \frac{|MR_{\text{MBS}} - MR_{\text{analit}}|}{|MR_{\text{analit}}|} < 1.0\% \quad (\text{elért: } 2.20 \text{ és } 2.08), \qquad \varepsilon_{K} = \frac{|K_{w,\text{MBS}} - K_{w,\text{analit}}|}{K_{w,\text{analit}}} \le 4.0\% \quad (\text{elért: } +0.2\text{–}3.7\%) \tag{V3-10.2}$$
   - *Szétválasztási hatásfok:* $\eta_{\text{dec}} = 1 - |\Delta x_{\text{parazita}} / \Delta x_{\text{aktív}}| > \mathbf{98\%}$ (elért: $99.0\%$ heave-úton, $98.5\%$ roll-úton; $0.28\text{–}0.45\text{ mm}$ parazita út, üzemi tartományban $<0.5\%$, másodrendű páros elasztikus jacking mindössze $0.2\text{ mm}$ $1.5^\circ$ rollnál).
2. **2. szint — Simscape $\leftrightarrow$ VI-CarRealTime hidraulikus ko-szimuláció (Carlomagno, 2020, Ch. 2–4):**
   Mivel a szabványos járműdinamikai szoftverek (VI-CRT, IPG CarMaker; Peixoto, p. 153) nem tartalmaznak beépített HIS-sablonokat, a hidraulikus kör (munkahengerek, politróp akkumulátorok, fojtások, tömítéssúrlódás, központi úszókar) Simscape-ben fut, és sebesség/erő interfészen csatlakozik a teljes járműmodellhez (tesztek: step-steer, fishhook, szinuszos egyoldali út, egykerekes kerékvető, 3D köridő-szimuláció).
3. **3. szint — Abaqus/ANSYS VEM és Brown–Miller többtengelyű fáradásvizsgálat (Peixoto, 2026, Ch. 6.4.6–6.5, Eq. 6.6, Table 6.11–6.12, pp. 132–134):**
   Szétválasztott bellcrankon a heave- és roll-erőcsatornák **nem-arányosan** változnak a kör során ($\sigma_{ij}(t) = \sum_{k=1}^4 \sigma_{ij}^{(k)} F_k(t)$), ezért a főfeszültségi irányok elfordulnak — a skaláris von Mises fáradási modell hibás! A helyes módszer a **kritikus síkú Brown–Miller–Morrow** egyenlet:
   $$\frac{\Delta \gamma_{\max}}{2} + \frac{\Delta \varepsilon_n}{2} = 1.65\,\frac{\sigma_f' - \sigma_{n,m}}{E}\,(2 N_f)^b + 1.75\,\varepsilon_f'\,(2 N_f)^c \tag{V3-10.3}$$
   ahol $\Delta \gamma_{\max}$ a maximális nyírási alakváltozás-tartomány, $\Delta \varepsilon_n$ a kritikus síkra merőleges nyúlás-tartomány, $\sigma_{n,m}$ pedig a Morrow-féle középfeszültség-korrekció. Peixoto (2026, Table 6.11) Al 7075-T6 bellcrankjai mind a négy sarokban $1.3\times 10^6\text{–}3.3\times 10^9$ körismétlést érnek el az elvárt $585$ körrel szemben, miközben a statikus $SF = 1.61 \ge 1.5$ és a merevség-vezérelt compliance-veszteség $<2\%$.

![V3-10.1. ábra](../figures/fig_v3_10_1.png)

**V3-10.1. ábra:** Paraméteres, célérték-propagáló zárt hurkú V-modell folyamatábra: központi adatbázis és Monte Carlo kapu, tervezési bal ág (7–9. fejezet), gyártási csúcs, valamint többszintű V&V jobb ág (Abaqus VEM, ADAMS/Car & Simscape, próbapad, FS pályateszt) zárt telemetriai visszacsatolással.

---

## 10.2 Próbapadi és Formula Student pályateszt-validációs protokoll

### 10.2.1 Próbapadi mérések (*Bench & Rig Validation*)

A versenypályára lépés előtt négy célzott próbapadi vizsgálat zárja ki a rejtett parazita veszteségeket:
1. **Lengéscsillapító-pad (*Bench Dyno*):** Mind a négy modális elem $F\text{–}v$ görbéjének felvétele a teljes sebességtartományban ($0.01\text{–}0.6\text{ m/s}$), külön ellenőrizve a központi heave-csillapító megduplázott erőigényét ($1.1\text{–}1.3\text{ kN}$ $0.25\text{ m/s}$-nál; Peixoto, 2026) és a DSSV $\pm 2\%$-os ismételhetőségét (Ventura Lecha, 2025).
2. ***Anti-tension* szerkezet hiszterézis- és stiction-teszt:** A roll-elem és a bellcrank összeállított, kétirányú ciklikus terhelése: az átváltási holtjáték $< 0.1\text{ mm}$, a tűgörgős csapágyazás + *anti-tension* súrlódási erővesztesége $< 1\text{–}2\%$ maradjon a kis-sebességű csillapítóerőhöz képest.
3. **Hidraulikus próbapad (HIS):** Vákuumos légtelenítés utáni nyomás–térfogat teszt $\beta_{\text{eff}}$ és a bennrekedt levegő ($\alpha_{\text{air}} < 0.3\%$) ellenőrzésére; gyors kirugózási kavitációs teszt ($P_{\min} \ge 3\text{–}5\text{ bar}$); valamint $1.5\times$-ös biztonsági nyomáspróba (Carlomagno sportautóján $283\text{–}368\text{ bar}$ csúcsok, FS-re skálázva $150\text{–}225\text{ bar}$ próbanyomás zéró szivárgással az FSG T10/IN7 megfeleléshez).
4. **Szerkezeti compliance- és 4-post rig teszt:** Statikus kerékterhelés melletti bekötési lehajlás-mérés ($< 0.39\text{ mm}$ a $<2\%$ ride-rate veszteséghez; Peixoto, Table 7.3, p. 142), valamint $1\text{–}30\text{ Hz}$-es 4-post rig frekvenciasöprés a 7-DOF sajátfrekvenciák ($f_h, f_p, f_\varphi, f_{\text{hop}}$) és a HIS $15\text{–}18\text{ Hz}$-es warp-rezonancia csillapítottságának igazolására.

### 10.2.2 Formula Student pályateszt-protokoll

A szimulációs modell végső validálása négy, egymásra épülő műhely- és pályateszttel történik:
1. **Keresztirányú terhelésátadás ($\text{CLT}$) műhelyteszt (Ventura Lecha, 2025, Ch. 2.3.2, pp. 25–26):** Az autót pilótával együtt négy kerékmérlegre állítva, a kormánykereket $\pm 75^\circ$-ig elfordítva felvesszük a $\text{CLT}(\delta) = (F_{z,FL} + F_{z,RR}) - (F_{z,FR} + F_{z,RL})$ görbét, igazolva a tényleges $K_{\text{warp,eff}}$-et (és HIS-nél a $\text{CLT} \approx 0$ warp-szabadságot).
2. **Lézeres kerékösszetartás-mérés (*Laser Toe*; Ventura Lecha, 2025, Ch. 2.2.3, Fig. 9, pp. 17–18):** A kerékagyra rögzített lézerrel az ellenkező agyon lévő referenciaskálán mért távolság a beállítási pontosságot $\pm 0.3^\circ$-ról **$\pm 0.04^\circ$-ra** javítja, és perceken belül lehetővé teszi a hátsó toe ($0.2^\circ\text{–}0.4^\circ$ toe-in) és a 3-furatos bump-steer konfigurációk YMD-validációját.
3. **9.125 m sugarú Skidpad validáció (Xu et al., 2025, Sec. 4.1 & 5.2; Peixoto, 2026):** Állandósult körpályán mérjük a maximális oldalgyorsulást ($a_{y,\max}$), a dőlésgradienst ($d\varphi/dn_y$), a kormányszöget ($K_{\text{US}}$) és lézeres hasmagasság-szenzorokkal a valós roll- és heave-süllyedést. (Xu et al., 2025, p. 11: $0.91g$ mért vs. $1.03g$ szimulált — a különbség az abroncsöregedés, szerelési hiba és aszfalt-tapadás hatása.)
4. **10 m bójatávolságú szlalom validáció ($45\text{ km/h}$; Xu et al., 2025, Sec. 4.2 & 5.1, Fig. 17, p. 10):** 6-DOF IMU/giroszkóp (pl. MPU-6050 vagy ipari CAN-IMU), 4 csillapító-potenciométer, kormányszög-szenzor és (HIS esetén) 4 miniatűr hidraulikus nyomás- ($P_1\dots P_4$) és hőmérséklet-érzékelő jeleinek szűrt összevetése a 7-DOF / Simscape szimulációval — közvetlenül ellenőrizve a tranziens $\text{LLTD}(t)$-t, a szlalom erőcsúcsok mentességét és a termikus driftet.

| Verifikációs / Validációs szint | Fő vizsgált metrika | Elfogadási küszöbérték | Eszköz / Szenzor | Teendő hiba esetén |
|---|---|---|---|---|
| **7-DOF $\leftrightarrow$ ADAMS/Car MBS** | $\varepsilon_{MR}$, $\varepsilon_{K_w}$, $\eta_{\text{dec}}$, szimmetria | $\varepsilon_{MR}<1\%$, $\varepsilon_K\le 4\%$, $\eta_{\text{dec}}>98\%$ | MSC ADAMS/Car (4 teszt) | 16D DEFT-Funnel újraoptimalizálás |
| **Simscape $\leftrightarrow$ VI-CRT (HIS)** | $P_{\min}$, $P_{\max}$, $F_{\text{warp}}$, $\Delta t_{\text{lap}}$ | $P_{\min}\ge 4\text{ bar}$, $P_{\max}\le 150\text{ bar}$ (FS), $\zeta_{\text{warp}}\ge 0.25$ | Simscape + VI-CarRealTime | $(P_0, V_0, A_{\text{orif}})$ és rotációs warp-damper hangolás |
| **VEM & Brown–Miller fáradás** | Statikus $SF$, $\Delta K_r / K_r$, élettartam $N_f$ | $SF\ge 1.5$, $\Delta K_r/K_r < 2\%$, $N_f \ge 10\,N_{\text{req}}$ | Abaqus/ANSYS + fe-safe | Helyi lekerekítés / 7075-T6 / $K_{\text{attach}}$ növelése |
| **Próbapad (Dyno + HIS + Compliance)** | $F\text{–}v$ hiba, hiszterézis, $\alpha_{\text{air}}$, stat. lehajlás | $\pm 2\text{–}5\%$, $<1\text{–}2\%$ súrlódás, $\alpha_{\text{air}}<0.3\%$, $\delta<0.39\text{ mm}$ | Dyno, vákuum-bleeder, 4-post | Szelepelés, csapágycsere, vákuumos újralégtelenítés |
| **Műhelyteszt ($\text{CLT}$ & Laser Toe)** | $\text{CLT}(\delta)$, statikus toe pontosság | $\Delta \text{LLTD}_{\text{CLT}}$ modell $\pm 0.5\%$, toe $\pm 0.04^\circ$ | 4 kerékmérleg, lézeres toe-pad | KPI/$r_s$ ellenőrzés, szemesfej-állítás |
| **FS Pályateszt (Skidpad & Szlalom)** | $a_{y,\max}$, $d\varphi/dn_y$, $r(t)$ fázis/csúcs, $P_i(t), T_{\text{oil}}$ | Szim.–mérés $<10\%$ (gumival kalibrálva), zéró szivárgás | 6-DOF IMU, potik, lézer RH, $P/T$ | Szelep-klikk (2. lépcső), $\lambda_L$ kararány, gumi-kalibráció |

*10.1. táblázat: Többszintű verifikációs, próbapadi és Formula Student pályateszt elfogadási mátrix (Peixoto, 2026; Ventura Lecha, 2025; Xu et al., 2025; Carlomagno, 2020 alapján).*

![V3-10.2. ábra](../figures/fig_v3_10_2.png)

**V3-10.2. ábra:** Robusztussági és pályateszt-validáció: (a) Monte Carlo ($N = 1000$) robusztussági hisztogram az első fékezési hasmagasság-tartalékra ($99.3\%$ megfelelés a $30\text{ mm}$-es határon belül); (b) $10\text{ m}$ bójatávolságú szlalom ($45\text{ km/h}$) ADAMS/Car szimuláció vs. szűrt MPU-6050 IMU legyezési szögsebesség ($r(t)$, Xu et al., 2025 alapján).

---

## 10.3 Fejezet-összefoglaló és a III. kötet zárása

1. **Zárt hurkú paraméteres V-modell:** A központi paraméter-adatbázis és a Monte Carlo robusztussági ellenőrzés biztosítja, hogy bármely aero-, abroncs- vagy tömegváltozás automatikusan és $\ge 95\%$-os megbízhatósággal végigpropagálódjon a teljes tervezőláncon.
2. **Többszintű verifikációs lánc:** Az ADAMS/Car MBS ($\varepsilon_{MR}<1\%$, $\varepsilon_K \le 4\%$, $\eta_{\text{dec}}>98\%$), a Simscape–VI-CarRealTime hidraulikus ko-szimuláció és a kritikus síkú Brown–Miller többtengelyű fáradásvizsgálat még a forgácsolás előtt lezárja a kinematikai, hidraulikus és szerkezeti kockázatokat.
3. **Próbapadi és pályateszt-validáció:** A dyno, az *anti-tension* súrlódásteszt, a vákuumos HIS-próbapad, a $\text{CLT}$- és lézeres toe-mérés ($\pm 0.04^\circ$), valamint a $9.125\text{ m}$-es Skidpad és $10\text{ m}$-es szlalom telemetriai validáció zárja be a kört a valós Formula Student versenyautóval.

Ezzel a **III. kötet (Szétválasztott és Hidraulikus Futóművek — 1–10. fejezet)** teljes egészében lezárult, megteremtve az első elvekből felépített elméletet, az egységes ISO 8855 matematikai keretrendszert, a kvantitatív architektúra-választást és a zárt hurkú optimalizálási–validációs módszertant.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 2–4).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 5.3–5.6, Ch. 6.4.7–6.5, Ch. 7–8).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 2.2.3, 2.3.2, 4.3, 6–8).
- **Xu, H., Xu, J., Cui, X., Zhou, Y., Sun, X., & Wang, Z. (2025).** Handling stability analysis of decoupling suspension for formula racing. *Bulletin of the Polish Academy of Sciences: Technical Sciences*, 73(3), e153829 (Sec. 4–5).
