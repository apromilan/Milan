# II. kötet — Mester Tervrajz (*Volume II Blueprint*)
## Futómű-optimalizálási Módszertanok, Elrendezés-választás és Célérték-képzés Első Elvekből
*(First-Principles Suspension Optimization Methodologies, Architecture Selection & Target-Setting)*

> **Szerep és folytonosság:** Jelen kötet a `Suspension_Design_Handbook/` könyvtárban elkészült **I. kötet (Elmélet és Alapok, 1–9. fejezet)** független, első elvekből felépített módszertani társkötete. 100%-ban megtartja az I. kötet [nomenclature.md](../../_research/nomenclature.md) dokumentumában rögzített ISO 8855 jobbsodrású koordinátarendszerét ($+X$ előre, $+Y$ balra, $+Z$ felfelé), szimbólumait és előjelkonvencióit. Az I. kötetben már levezetett alapdefiníciókat **nem ismétli meg**, hanem pontos kereszthivatkozásokkal épít rájuk (pl. *„az I. kötet 3.2. alfejezete alapján”*).
>
> **Clean-Room garancia:** A II. kötet kidolgozása kizárólag az I. kötet elméleti fejezeteire (`Ch01`–`Ch09`), a nomenklatúrára, az irodalmi indexre és a `Könyvek/` elsődleges szakirodalmi forrásaira támaszkodik — a csapat meglévő MATLAB kódbázisainak, kód-dokumentációjának vagy az I. kötet 10. fejezetének érintése nélkül.

---

## Fejezetrend és rendszerszintű logikai felépítés (10 fókuszált fejezet)

```
1. Pálya-gerjesztés & a Merevség–Rugalmasság (Sweet Spot) alap-paradoxon
   ↓
2. Optimalizálási paradigmák: Célérték-kaszkád vs. Közvetlen numerikus optimalizálás
   ↓
3. Topológia hatása az optimalizálási térre: Double A-Arm vs. 5-linkes Multilink
   ↓
4–9. Alrendszer-specifikus optimalizálási módszertanok:
   ├─ 4. Nyomtáv (T_F, T_R) és alapterület-arány (T/L)
   ├─ 5. Globális merevség-architektúra és Compliance Budget
   ├─ 6. Rugó- és kerékmerevség (K_w, K_s), Flat Ride & Travel Budget
   ├─ 7. Roll Center (magasság, migráció, roll-tengely dőlés)
   ├─ 8. Stabilizátor (ARB) és szétválasztott Heave-elem (Z-bar / 3. elem)
   └─ 9. Csillapítás-optimalizálás & Lengéscsillapító-elrendezési architektúrák (MÉLYELEMZÉS)
   ↓
10. Csatolt többparaméteres optimalizálási architektúra (Teljes járműszintű szintézis)
```

---

## 1. fejezet: A pálya mint gerjesztés és a merevség–rugalmasság alap-paradoxon
*(Track Excitation Modeling & The Stiffness vs. Compliance Sweet Spot)*

### 1.1 Útfelületi spektrális modellezés (PSD, hullámosság, kerékvetők)
- **1.1.1** Térbeli és időbeli teljesítményspektrum-sűrűség (*Road Roughness PSD*, ISO 8608: $S_g(\Omega) = S_g(\Omega_0)(\Omega/\Omega_0)^{-w}$, időtartománybeli áttranszformálás $S_h(f) = B v^{k-1} f^{-k}$)
- **1.1.2** Hullámhossz-tartományok dinamikai szétválasztása (lejtők $>50\text{ m}$, hullámok $1\text{–}50\text{ m}$, útegyenetlenség $10\text{ mm–}1\text{ m}$, makro-/mikrotextúra $<10\text{ mm}$)
- **1.1.3** Determinisztikus pályazavarok: kerékvetők (*kerbs*), aszfalt-illesztések és sebességfüggő ütés-gerjesztés (fél-szinusz / trapéz impulzusmodell)

### 1.2 Kanyartipológiák és Formula Student versenyszámok dinamikus működési profilja
- **1.2.1** Négy alapvető kanyartipológia dinamikus súlypontjai: lassú mechanikai tapadású hajtűkanyar, közepes sebességű tranziens szlalom/sikán, nagysebességű aero-limitált elnyújtott kanyar (*sweeper*), kombinált fékezés/bekormányzás és kigyorsítási zóna
- **1.2.2** Leképezés a Formula Student dinamikus versenyszámaira (Skidpad, Acceleration, Autocross, Endurance) és a bajnoki pontrendszer súlyozása

### 1.3 A mechanikai tapadás vs. platformkontroll matematikai optimuma (*The Stiffness–Compliance Sweet Spot*)
- **1.3.1** Kontaktfolt-terhelés stabilitása: dinamikus kerékterhelés-szórás ($\sigma_{F_z}$) és a gumiabroncs terhelésérzékenysége miatti effektív átlagos oldalerő-veszteség ($\Delta \bar{F}_y \propto -\tfrac{1}{2}|\partial^2 F_y / \partial F_z^2| \sigma_{F_z}^2$)
- **1.3.2** Platformkontroll és tranziens válasz: aero hasmagasság-/rake-megőrzés ($\Delta h_{\text{aero}}, \Delta \text{CoP}$), dőlési camber-veszteség és roll/yaw fáziskésés ($\phi_{\text{lag}}$)
- **1.3.3** A pilóta-visszajelzés (*driver feel*) és határállapot-progresszivitás mint a túlzott merevség rejtett korlátja

### 1.4 Pályasúlyozott célfüggvények és az optimum eltolódása versenyszámonként
- **1.4.1** A merevség–rugalmasság kompromisszum skaláris és Pareto-megfogalmazása: $\min J(K_w, K_\varphi, c_w) = w_{\text{mech}} \mathcal{L}_{\text{tire}}(\sigma_{F_z}) + w_{\text{aero}} \mathcal{L}_{\text{aero}}(\Delta h, \Delta\theta) + w_{\text{trans}} \mathcal{L}_{\text{lag}}(\phi_{\text{lag}})$
- **1.4.2** Kvantitatív bizonyítás: hogyan tolódik el az optimális $(f_r, K_\varphi, \zeta)$ munkapont sima vs. egyenetlen aszfalton, ill. Skidpad vs. Autocross vs. Endurance pályán?

- **(a) I. kötet kereszthivatkozások (mit NEM ismétlünk meg):** I. kötet 1.1.1 (FS versenyszámok alapleírása), 2.2.2 (statikus $\Delta F_z^2$ terhelésérzékenységi veszteség), 4.2.1 (aero squat képletek), 8.1.2 (2-DOF negyedautó alapegyenletek és $A_{RMS}$ definíciója). Itt ezekre építve a *sztochasztikus PSD + kanyartipológia + pálya-súlyozott optimum* elméletét vezetjük le.
- **(b) Optimalizálási feladatok:** Többkritériumú $(\sigma_{F_z}, \Delta h_{\text{aero}}, \phi_{\text{lag}})$ Pareto-front és súlyozott köridő-veszteség minimalizálás; invariáns pontok elemzése a passzív futómű korlátaira.
- **(c) Pálya- és kanyarszcenáriók:** ISO A/B (sima versenypálya) vs. ISO C (egyenetlen FS reptéri beton), 25–40 mm-es kerékvető átlépés; lassú hajtű ($R=8\text{ m}, v=9\text{ m/s}$), szlalom ($1.0\text{–}1.5\text{ Hz}$), nagysebességű sweeper ($v=25\text{ m/s}$), kombinált fék/turn-in.
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 1.1:* Kanyartipológiák és FS versenyszámok fizikai dominancia-mátrixa (mechanikai tapadás, aero-platform, tranziens válasz, út-PSD súlyok).
  - *Ábra 1.1 (MATLAB):* ISO 8608 térbeli és sebességfüggő időbeli út-PSD görbék ($v = 10, 20, 30\text{ m/s}$) a rugózott és rugózatlan sajátfrekvencia-sávokkal.
  - *Ábra 1.2 (MATLAB):* A Merevség–Rugalmasság *Sweet Spot* U-görbéje és Pareto-frontja ($\sigma_{F_z}$ tapadásveszteség vs. aero/camber platformveszteség) sima vs. egyenetlen pályán.
- **(e) Szakirodalmi hivatkozások:** Wong (2001/2008, Ch. 7.2–7.3: Random Vibration & Road PSD); Guiggiani (2014, Ch. 8.3–8.4: Comfort vs. Road Holding & Road Profiles); Dixon (1996, Ch. 1.11: Roads & Wavelength Partitioning); Rajamani (2006, Ch. 10–11: Passive Suspension Trade-offs & Invariant Points); Milliken & Milliken (1995, Ch. 21–22); Cambiaghi & Gadola (1998, SAE 983023).

---

## 2. fejezet: Optimalizálási paradigmák — Célérték-kaszkád vs. Közvetlen numerikus optimalizálás
*(Optimization Paradigms: Target-Driven Cascades vs. Direct Numerical Optimization)*

### 2.1 Felülről lefelé építkező célérték-kaszkád (*Top-Down Target-Setting Cascade*)
- **2.1.1** A kaszkád architektúrája: Köridő-érzékenység / $G\text{–}G\text{–}V$ burkoló $\to$ járműszintű dinamikai célértékek ($f_r, \text{TLLTD}, \partial\varphi/\partial a_y, \zeta, \text{AD/AS}$) $\to$ alrendszeri hardver-specifikációk
- **2.1.2** Analitikus inverzió, mérnöki átláthatóság és paraméter-bizonytalansággal szembeni robusztusság

### 2.2 Közvetlen fizika-alapú numerikus optimalizálás (*Direct Physics-Based Optimization*)
- **2.2.1** Többkritériumú Pareto-optimalizálás (NSGA-II, súlyozott összeg, $\varepsilon$-korlát módszer) és nem-sima/nem-konvex tervezési terek (Pattern Search, SQP, hibrid globális–lokális keresés)
- **2.2.2** Kísérlettervezés (DOE — Latin Hypercube), globális érzékenységelemzés (Sobol-indexek $S_i, S_{Ti}$) és szurrogátum-modellek (RSM, Kriging / Gaussian Process)
- **2.2.3** Dinamikai kiértékelési motorok összehasonlítása: Milliken Moment Method (MMM) burkoló-optimalizálás vs. kvázistatikus Lap-Time Simulation (QSS-LTS) vs. tranziens időtartománybeli LTS (optimális irányítás / vezetőmodell)

### 2.3 Módszertani döntési keretrendszer: Célérték vs. Közvetlen optimalizálás
- **2.3.1** Mikor felsőbbrendű a célérték-kaszkád? (Korai koncepciófázis, bizonytalan gumi-/aero-adatok, gyors pályaoldali hangolhatóság)
- **2.3.2** Mikor tár fel nem nyilvánvaló csatolt optimumot a közvetlen numerikus optimalizálás? (Erős nemlinearitások: 3D kinematika, nemlineáris aero-térkép, kombinált csúszás, elasztokinematika)
- **2.3.3** Hibrid (kétlépcsős) paradigma: célérték-kaszkád mint fizikai kiindulópont és peremfeltétel-generátor $\to$ közvetlen optimalizálás a finomhangolt csatolt térben

- **(a) I. kötet kereszthivatkozások:** I. kötet 1.1.2 (köridő-érzékenység alapjai), 3.3.2 (MMM alapfogalmai: Grip/Balance/Control/Stability). Nem ismételjük az MMM definícióját, hanem *optimalizálási célfüggvényként* formulázzuk.
- **(b) Optimalizálási feladatok:** Általános nemlineáris többcélú feladat $\min_{\mathbf{x}\in\mathcal{X}} [J_1(\mathbf{x}), \dots, J_m(\mathbf{x})]^T$ s.t. $\mathbf{g}(\mathbf{x}) \le \mathbf{0}$; Sobol első- és összrendű érzékenységi indexek; QSS-LTS vs. tranziens LTS hibaforrásainak formalizálása.
- **(c) Pálya- és kanyarszcenáriók:** Teljes FS Autocross kör (QSS vs. tranziens szlalom-átmenet), MMM $C_N\text{–}A_y$ burkoló különböző sebességeken ($12\text{ m/s}$ vs. $25\text{ m/s}$).
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 2.1:* Optimalizálási paradigmák és szimulációs motorok összehasonlító mátrixa (modellhűség, számítási költség, csatolás-kezelés, robusztusság, FS alkalmazhatóság).
  - *Ábra 2.1 (MATLAB/elvi):* Célérték-kaszkád vs. Közvetlen numerikus optimalizálás vs. Hibrid paradigma összehasonlító architektúra-ábra.
  - *Ábra 2.2 (MATLAB):* Szintetikus DOE + Sobol-érzékenységi diagram és Pareto-front szemléltetése egy FS futómű két konfliktusos célfüggvényére (mechanikai tapadás vs. aero-stabilitás).
- **(e) Szakirodalmi hivatkozások:** Lamers (2008, Ch. 4–5 & App. B: Numerical Optimization & Pattern Search); Simionescu & Beale (2002: Constrained Spatial Synthesis); Szűcs (2015, Ch. 3 & Ch. 5: Lap-Time Sensitivity & MMM Optimization); Szűcs (2018: MMM Safety Margin); Goodman (2009: FS Lap-Time Simulation); Crahan (1994, SAE 942505/942506); Guiggiani (2014, Ch. 6.10 & Ch. 7.6: Map of Achievable Performance — MAP); Milliken & Milliken (1995, Ch. 8).

---

## 3. fejezet: Futómű-topológia hatása az optimalizálási térre — Double A-Arm vs. 5-linkes Multilink
*(Suspension Topology Impact on the Optimization Space: DAA vs. 5-Link Multilink)*

### 3.1 Kinematikai és optimalizálási szabadságfokok szerkezete
- **3.1.1** Döntési változók dimenziója és függetlensége: DAA (6 független pont / fizikai gömbfej-csapszeg) vs. 5-linkes Multilink (10 független pont / 30 koordináta, virtuális kormányzási csavartengely — *Instantaneous Screw Axis, ISA*) és releváns variánsok (pl. osztott alsó lengőkaros 4-link + toe-link)
- **3.1.2** Paraméter-szétcsatolási képesség (*Decoupling Capability*): hogyan választja szét a 5-linkes ML a camber-nyereséget, bump steert, KPI-t, castert, scrub radiust, mechanikai utánfutást, Anti-Dive/Anti-Squat-ot és a Roll Center migrációt?
- **3.1.3** Az ISA mozgása kormányzás közben: változó scrub/trail görbék előnye (degresszív camber, fékezési visszajelzés) vs. kockázata (kormánynyomaték-irányváltás nagy bekormányzásnál)

### 3.2 Elasztokinematika, rugalmassági keret (*Compliance Budget*) és terhelési útvonalak
- **3.2.1** Compliance steer fékezéskor és kanyarodáskor: a rúd-irányok (erőhatásvonalak) optimális megválasztása a toe- és camber-rugalmasság minimalizálására
- **3.2.2** Mechanikai holtjáték (*ball-joint free-play*) érzékenység: miért csökkentheti drasztikusan egy optimalizált 5-linkes elrendezés a fékezési és bukkanói toe-holtjátékot (Rensen 2019 kvantitatív eredményei alapján), és mi a kompromisszum a camber-rugalmassággal?
- **3.2.3** Szerkezeti terhelési útvonalak és trianguláció: tiszta tengelyirányú rúd-erők (hajlításmentesség) vs. csökkentett triangulációs bázis, kerékagy (*upright*) komplexitása, pushrod-bekötés hatása, rugózatlan tömegbüntetés ($\Delta m_{NSM}$) és setup-ismételhetőség

### 3.3 Döntési és optimalizálási módszertan: DAA vs. 5-linkes Multilink Formula Studentben
- **3.3.1** Kvantitatív döntési mátrix: mikor hoz mérhető köridő- és tapadásnyereséget az 5-linkes ML (pl. szűk 10" felni agymotoros 4WD-vel, ahol a DAA $\text{KPI} \ge 11^\circ$-ra kényszerül; extrém compliance-steer kontroll)?
- **3.3.2** Mikor nyer a Double A-Arm? (Tömeg, csapágy-merevség, gyártási/szerelési tűrésérzéketlenség, gyors pályaoldali állíthatóság, alacsonyabb fejlesztési kockázat)
- **3.3.3** Topológia-specifikus optimalizálási feladat megfogalmazása (DAA 18D vs. ML 30D korlátozott szintézis, ütközési és tűrésérzékenységi kényszerekkel)

- **(a) I. kötet kereszthivatkozások:** I. kötet 9.1.1–9.1.2 (Grübler–Kutzbach, 5×6 Jakobi alapdefiníció), 9.2.2 (KPI, Caster, Scrub, Trail definíciók). Nem ismételjük a szögdefiníciókat, hanem a *topológia optimalizálási teret átalakító hatására és elasztokinematikai döntési keretrendszerére* fókuszálunk.
- **(b) Optimalizálási feladatok:** 5-linkes merevtest-vezetési szintézis (Simionescu & Beale 30-változós célfüggvénye + compliance-steer tenzor $\mathbf{C}_{6\times 6} = (\mathbf{J}^T \mathbf{K}_{\text{link}} \mathbf{J})^{-1}$ minimalizálása) vs. DAA gömbfej-korlátozott optimalizálás.
- **(c) Pálya- és kanyarszcenáriók:** Kemény egyenes és kombinált fékezés ($a_x = -1.8g$), nagy bekormányzású hajtűkanyar ($\delta = 25^\circ$, agymotoros 4WD felnicsomagolás), egyenetlen aszfalt bukkanó-gerjesztés.
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 3.1:* DAA vs. 5-linkes Multilink teljes körű optimalizálási és elasztokinematikai összehasonlító táblázat (DOF, elérhető KPI/scrub tartomány, toe/camber compliance, free-play, $m_{NSM}$, setup-ismételhetőség, fejlesztési költség).
  - *Ábra 3.1 (MATLAB):* Elérhető (KPI, Scrub Radius) tervezési tér 10" agymotoros felni-burkolóban: DAA korlátozott tartomány vs. 5-linkes Multilink kiterjesztett tartomány.
  - *Ábra 3.2 (MATLAB):* Elasztokinematikai toe- és camber-elmozdulás fékezési és kanyarodási terhelés alatt (DAA vs. optimalizált 5-linkes ML, holtjáték-érzékenységi görbékkel).
- **(e) Szakirodalmi hivatkozások:** Rensen (2019, Ch. 3, 6–7: 4WD FS Multilink vs. DAA Packaging, Free-Play & Compliance); Lamers (2008, Ch. 5–6: Multilink Numerical Optimization & DAA Comparison); Simionescu & Beale (2002: 5S–5S Synthesis); Lee & Ahn (1993: Imaginary Kingpin Axis); Heo, Lee & Lee (2009: Finite Screw Axis Method); Reimpell, Stoll & Betzler (2001, Ch. 1.2.2 & 1.2.6: Double Wishbone vs. Multi-link); Kádár, Varga & Kőfalusi (2014, 5.3. fej.); Kőfalusi (2014, 2.3. fej.: Elaszto-kinematika).

---

## 4. fejezet: Nyomtáv ($T_F, T_R$) és alapterület-arány ($T/L$) optimalizálási módszertana
*(Track Width & Footprint Ratio Optimization Methodology)*

### 4.1 A nyomtáv-paradoxon Formula Student pályán
- **4.1.1** Oldalirányú terhelésátadás csökkentése ($\Delta F_z \propto 1/T$) és a terhelésérzékenységi tapadásnyereség ($\Delta F_{y,\max}(T)$) vs. a bójafolyosó-agilitási büntetés: effektív kanyarsugár-csökkenés szűk FS kapukban ($R_{\text{eff}} = R_{\text{center}} - \tfrac{1}{2}W_{\text{car}}$)
- **4.1.2** Legyezési tehetetlenségi nyomaték növekedése ($\Delta I_{zz} \propto m_{NSM}(T/2)^2$), lengőkar-tömeg és aerodinamikai nyomvonal (*wheel wake*) kölcsönhatása az oldalsó/hátsó aero-elemekkel

### 4.2 Első–hátsó nyomtáv-aszimmetria ($T_F \neq T_R$) optimalizálása
- **4.2.1** Szélesebb első nyomtáv ($T_F > T_R$): kisebb első terhelésátadás $\to$ nagyobb első tengelyi mechanikai tapadás és bójakerülési tisztaság hátul vs. aero-nyomvonal hatása az oldaldobozra/diffúzorra
- **4.2.2** Szélesebb hátsó nyomtáv ($T_R > T_F$): hátsó tapadásnövelés (2WD kigyorsítás) vs. hátsó bójaleütési kockázat szlalomban

### 4.3 Teljes optimalizálási módszertan: $T_F, T_R, L$
- **4.3.1** Döntési változók ($\mathbf{x} = [T_F, T_R, L]^T$), célfüggvény (pálya-súlyozott köridő / effektív $a_{y,\max}$ a szűk folyosóban), fizikai és szabályzati kényszerek (FSG $L \ge 1525\text{ mm}$, $\min(T_F, T_R) \ge 0.75\max(T_F, T_R)$, tilt-test $\text{SSF} = T/(2h_{CG})$, kormányzási fordulókör)
- **4.3.2** Analitikus/numerikus megoldási módszer, célérték-alapú alternatíva (Szűcs-féle helykihasználási modell + $T/L$ aránycél), érzékenységelemzés és tipikus hibamódok (túl széles nyomtáv szlalomban, $I_{zz}$ alulbecslése agymotoros autóknál)

- **(a) I. kötet kereszthivatkozások:** I. kötet 1.1.3–1.1.4 (szabályzati korlátok, tilt-test, $L$–$T$ alap-trade-off), 1.2.3–1.2.4 ($I_{zz}$ és sarki $m_{NSM}$ hatása). Itt az *effektív pálya-folyosó optimalizálási modellt* és a *$T_F/T_R$ aszimmetria kvantitatív optimalizálását* vezetjük le.
- **(b) Optimalizálási feladatok:** $\max_{T_F, T_R, L} v_{\text{slalom}}(T, L)$ és $\min t_{\text{lap}}(T_F, T_R, L)$ a terhelésérzékenységi $a_{y,\max}(T)$, a bójafolyosó-geometria $R_{\text{eff}}(T, L)$ és a szabályzati kényszerek együttes figyelembevételével.
- **(c) Pálya- és kanyarszcenáriók:** FSG 3 m széles bójafolyosó, 9–12 m-es szlalom, $R = 7.625\text{ m}$ Skidpad, hajtűkanyar ($R = 4.5\text{ m}$ belső ív).
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 4.1:* $T_F, T_R, L$ optimalizálási összefoglaló (döntési változók, célfüggvény, kényszerek, érzékenységek, hibamódok).
  - *Ábra 4.1 (MATLAB):* A nyomtáv-paradoxon kvantitatív görbéje: $a_{y,\max}(T)$ növekedése vs. effektív kanyarsugár $R_{\text{eff}}(T)$ csökkenése $\to$ maximális kanyarsebesség $v_{\max}(T) = \sqrt{a_{y,\max}(T)\cdot R_{\text{eff}}(T)}$ csúcsa különböző pályaszélességeken!
- **(e) Szakirodalmi hivatkozások:** Szűcs (2015, Ch. 4: Tengelytáv, nyomtáv és helykihasználás a pályán, pp. 27–48); Goodman (2009: Wheelbase & Track Width FS Optimization); Rouelle (2015, Slides 1–6: Wheelbase, Track & Yaw MOI); Milliken & Milliken (1995, Ch. 18); Dixon (1996, Ch. 1.6).

---

## 5. fejezet: Globális merevség-architektúra és rugalmassági keret (*Compliance Budget*) optimalizálása
*(Global Stiffness Architecture & Compliance Budget Optimization)*

### 5.1 A soros–párhuzamos merevségi lánc teljes rendszermodellje
- **5.1.1** Teljes dőlési és függőleges rugalmassági lánc: gumiabroncs ($K_{\text{tire}}, K_{\varphi,\text{tire}}$), rugó ($K_s$), ARB ($K_{\varphi,\text{ARB}}$), heave-elem ($K_{\text{heave}}$), váz torziós merevsége ($K_{\text{ch}}$), bekötési/rocker/lengőkar/upright rugalmasság ($K_{\text{install}}, K_{\text{link}}$)
- **5.1.2** Hatásos átviteli hatásfok definiálása: $\eta_{\text{stiff}} = K_{\text{eff}} / K_{\text{nominal}}$ (hogyan „nyeli el” a lokális bekötési és vázrugalmasság a tervezett rugó- és ARB-merevséget?)

### 5.2 A csökkenő hozadék töréspontja (*Diminishing-Returns Knee*) és tömeg-optimalizált allokáció
- **5.2.1** A váz torziós merevségének ($K_{\text{ch}}$) és a lokális bekötési merevségeknek ($K_{\text{install}}$) tömegfüggő Pareto-optimuma: mikor ér többet 1 kg tömegcsökkentés, mint +1000 Nm/$^\circ$ vázmerevség?
- **5.2.2** A *Compliance Budget* felosztási elve: miért kell minden soros szerkezeti elemnek legalább $5\text{–}10\times$ merevebbnek lennie a mögötte lévő szándékos rugózó elemnél (és hol húzódik a tömeg–merevség töréspont)?

### 5.3 Teljes optimalizálási módszertan: Globális merevség-allokáció
- **5.3.1** Döntési változók (elem-merevségek és tömeg-allokációs keret), célfüggvény (LLTD-hangolhatósági tartomány maximalizálása és $MR$-veszteség minimalizálása adott tömegkeret mellett), kényszerek ($\eta_{\text{stiff}} \ge 0.85$, $\Delta\text{LLTD}_{\text{ch}} \le \text{küszöb}$)
- **5.3.2** Analitikus (Lagrange-szorzós optimális soros tömeg-allokáció!) vs. numerikus megoldás, célérték-alternatíva ($K_{\text{ch}}/K_{\varphi,\text{tot}} \ge 5\text{–}10$), érzékenység és hibamódok (alulbecsült rocker-tartó rugalmasság, „puha váz” miatti elveszett ARB-hatékonyság)

- **(a) I. kötet kereszthivatkozások:** I. kötet 3.2.1–3.2.2 (2-csomópontos $K_{\text{ch}}$ torziós modell), 5.1.3 (gumiabroncs felső korlát-hatása), 5.2.2 (compliance hierarchia). Itt a *Lagrange-optimalizált tömeg–merevség allokációt* és a *diminishing-returns knee* matematikai meghatározását vezetjük le.
- **(b) Optimalizálási feladatok:** $\max_{\mathbf{k}} K_{\text{eff}}(\mathbf{k}) = \left(\sum_i k_i^{-1}\right)^{-1}$ adott $\sum_i m_i(k_i) \le M_{\text{budget}}$ mellett (analitikus KKT-feltétel: a fajlagos merevség-érzékenység tömegegységenként minden soros tagnál egyenlő!); $K_{\text{ch}}$ töréspont-elemzés.
- **(c) Pálya- és kanyarszcenáriók:** Nagy oldalerős kanyarodás ($a_y = 1.8g$), ARB-hangolási sweep (puha $\to$ kemény) véges $K_{\text{ch}}$ és $K_{\text{install}}$ mellett.
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 5.1:* *Compliance Budget* optimális allokációs táblázat és hibamód-mátrix (gumi, felni, lengőkar, pushrod/rocker, váz).
  - *Ábra 5.1 (MATLAB):* A csökkenő hozadék töréspontja (*Diminishing-Returns Knee*): LLTD-hangolási tartomány és effektív kerékmerevség vs. $K_{\text{ch}} / K_{\varphi,\text{tot}}$ és $K_{\text{install}} / K_w$, tömegbüntetéssel kombinálva.
- **(e) Szakirodalmi hivatkozások:** Deakin et al. (2000, SAE 2000-01-3554: Chassis Stiffness on Handling Balance); Thompson et al. (1998, SAE 983032: Local Spring Perch Flexibility; SAE 983051 & 983053: Chassis Flexibility); OptimumG (2015b: Compliance Hierarchy); Dixon (1996, Ch. 1.5 & 1.10: Body & Wheel Stiffness); Adams (1993, Ch. 4 & Ch. 12).

---

## 6. fejezet: Rugó- és kerékmerevség ($K_w, K_s$) optimalizálási módszertana
*(Spring & Wheel Rate Optimization Methodology)*

### 6.1 Ride frekvencia, Flat Ride és modális bólintás–heave hangolás
- **6.1.1** Első és hátsó kerékmerevség ($K_{w,F}, K_{w,R}$) optimalizálása a gumiabroncs soros korlátjának ($K_{\text{tire}}$) figyelembevételével
- **6.1.2** Olley-féle *Flat Ride* feltétel vs. Guiggiani-féle $(\rho, \eta)$ modális csomópont-optimalizálás ($\rho = I_{yy}/(m_{SM} a b)$, $\eta = K_{r,F} a / (K_{r,R} b)$, a $\rho = \eta = 1$ elfajult zóna elkerülése!)

### 6.2 Lineáris vs. progresszív kerékmerevség-formálás, felütközésgátlók és aero-platform rugóút-keret
- **6.2.1** Lineáris vs. progresszív (*rising rate*) $K_w(z)$ formálás ($MR(z)$ görbe vs. progresszív rugó vs. szekunder *packer / bump stop*): előnyök (aero-süllyedés korlátozása nagy sebességnél, mechanikai rugalmasság kis sebességnél) vs. mellékhatások (változó $\zeta(z)$ és nemlineáris roll-merevség!)
- **6.2.2** Aero-platform rugóút-keret (*Travel Budget*) bontása: statikus hasmagasság $h_0$ = aero squat + fékezési pitch + kanyarodási roll + dinamikus $3\sigma_{z_w}$ útbukkanó-tartalék + biztonsági margó ($h_{\min,\text{stall}}$)

### 6.3 Teljes optimalizálási módszertan: $K_{w,F}, K_{w,R}, MR(z)$, bump-stop hézag
- **6.3.1** Döntési változók, célfüggvény (mechanikai $\sigma_{F_z}$ + aero $C_L A$-veszteség + pitch-lecsengés), kényszerek (minimum 50.8 mm FS szabályzati rugóút, $h_{\text{dyn}} \ge h_{\min,\text{stall}}$, coil-bind és damper-löket korlát)
- **6.3.2** Analitikus/numerikus megoldás, célérték-alternatíva ($f_{r,F}, f_{r,R}/f_{r,F}$, max. aero squat mm), érzékenység és hibamódok (túl kemény rugó a gumi-plafon felett, hirtelen bump-stop felülés miatti tapadásvesztés kanyar közepén)

- **(a) I. kötet kereszthivatkozások:** I. kötet 5.1.1–5.1.2 (soros $K_r$, Flat Ride alapelv), 6.2.1–6.2.2 ($MR(z)$ és geometriai progresszivitás képlete). Itt a *travel budget felbontást*, a *$(\rho, \eta)$ modális csomópont-optimalizálást* és a *bump-stop/progresszivitás optimalizálási feladatát* vezetjük le.
- **(b) Optimalizálási feladatok:** $\min_{K_{w,F}, K_{w,R}, p_{\text{prog}}, z_{\text{gap}}} J_{\text{ride-aero}}$ s.t. $z_{\text{aero}}(v_{\max}) + z_{\text{brake}} + 3\sigma_{z_{\text{susp}}} \le h_0 - h_{\text{stall}}$ és $f_{r,R}/f_{r,F} \in [1.05, 1.18]$.
- **(c) Pálya- és kanyarszcenáriók:** Nagysebességű aero-fékezés ($v = 28 \to 10\text{ m/s}$, $a_x = -1.6g$), bukkanós gyors kanyar, sorozatos úthullám (Flat Ride teszt).
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 6.1:* Lineáris rugó vs. progresszív $MR(z)$ vs. lineáris rugó + hangolt elasztomer bump-stop/packer összehasonlítása (aero-kontroll, mechanikai tapadás, csillapítási állandóság, hangolhatóság).
  - *Ábra 6.1 (MATLAB):* Aero-platform *Travel Budget* halmozott sávdiagram és nemlineáris erő–elmozdulás görbe (lineáris vs. progresszív vs. bump-stop belépés).
  - *Ábra 6.2 (MATLAB):* Guiggiani-féle $(\rho, \eta)$ térkép a bólintás/heave modális csomópontok elhelyezkedésével Formula Student járműre.
- **(e) Szakirodalmi hivatkozások:** Guiggiani (2014, Ch. 8.5–8.6: Free Vibrations, Modal Nodes & Stiffness Tuning); Milliken & Milliken (1995, Ch. 16: Ride Rates & Rising Rate); Dixon (1996, Ch. 4.8–4.9: Springs & Bump Stops); OptimumG (2015a: Designing a Non-Linear Suspension, pp. 62–68); Katz (1995: Ground Effect & Ride Height Sensitivity); Rajamani (2006, Ch. 10.9).

---

## 7. fejezet: Roll Center (magasság, migráció és roll-tengely dőlés) optimalizálási módszertana
*(Roll Center Height, Migration & Roll Axis Inclination Optimization)*

### 7.1 Geometriai vs. elasztikus terhelésátadás, jacking-korlát és camber-visszanyerés
- **7.1.1** A geometriai terhelésátadási hányad (*Geo Share*) optimalizálása: azonnali tranziens kormányválasz és kisebb dőléskar ($h_{SM} - h_{RC}$) vs. jacking-erő ($F_{\text{jack}} \propto F_y \cdot h_{RC} / (T/2)$) és kanyarodási hasmagasság-emelkedés (aero-veszteség + belső kerék elemelése!)
- **7.1.2** Roll-tengely dőlésszöge ($\theta_{RA}$, $h_{RC,R} > h_{RC,F}$): miért kedvező az enyhén előre lejtő roll-tengely FS-ben (stabilabb első aero-magasság, kisebb hátsó roll-kar), és hol a felső korlátja (hátsó jacking)?
- **7.1.3** Camber-visszanyerés ($\text{FVSA}$) és RC-magasság kinematikai csatolása: miért nem választható függetlenül $h_{RC}$ és $d\gamma/dz_w$ egy hagyományos DAA-ban?

### 7.2 Oldalirányú és függőleges RC-migráció kezelése (DAA vs. 5-linkes Multilink)
- **7.2.1** Függőleges RC-migráció ($k_{RC} = dh_{RC}/dh_{\text{chassis}}$): aero-süllyedés alatti *Geo Share* és TLLTD-drift minimalizálása
- **7.2.2** Oldalirányú RC-migrációs aszimmetria ($\Delta y_{RC}(\varphi)$): miért okoz a nagy oldalirányú RC-vándorlás bal/jobb oldali erőkar-aszimmetriát és nemlineáris jacking-emelkedést?
- **7.2.3** Hogyan tágítja az 5-linkes Multilink az elérhető $(h_{RC}, k_{RC}, \Delta y_{RC}, d\gamma/dz_w)$ Pareto-teret a DAA-hoz képest (zéró-jacking IC-migráció Lamers 2008 alapján)?

### 7.3 Teljes optimalizálási módszertan: RC-pálya és roll-tengely
- **7.3.1** Döntési változók ($h_{RC,F0}, h_{RC,R0}, k_{RC,F}, k_{RC,R}, \text{FVSA}_{F/R}$, ill. inboard/outboard koordináták), célfüggvény (camber-hiba + jacking-emelkedés + RC-migrációs energia minimalizálása), kényszerek ($|\Delta h_{\text{jack}}| \le 2\text{–}3\text{ mm}$, $|\Delta y_{RC}| \le 30\text{–}50\text{ mm}$, Force-Based vs. Kinematic RC eltérés minimalizálása)
- **7.3.2** Analitikus/numerikus megoldás, célérték-alternatíva, érzékenység és hibamódok (túl magas $h_{RC}$ miatti kanyarodási *jacking-oversteer*, föld alatti $h_{RC}$ miatti túl nagy roll-kar és túlméretezett ARB-igény)

- **(a) I. kötet kereszthivatkozások:** I. kötet 3.1.2–3.1.3 (geometriai vs. elasztikus átadás képletei), 9.3.1–9.3.3 (FVIC/FVSA, 3D RC számítási eljárások, Force-Based RC). Itt a *Roll Center pálya optimalizálására*, a *jacking-korlátokra* és a *DAA vs. ML elérhető RC-terére* fókuszálunk.
- **(b) Optimalizálási feladatok:** Többállapotú (heave × roll × steer) RC-migráció és camber-hiba együttes minimalizálása jacking-erő korlát mellett.
- **(c) Pálya- és kanyarszcenáriók:** Állandósult Skidpad ($a_y = 1.6g$, nagy dőlés), nagysebességű sweeper (aero-süllyedés + kanyarodás), gyors szlalom (azonnali geometriai válasz igénye).
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 7.1:* Roll Center optimalizálási összefoglaló és tipikus hibamódok (túl magas / túl alacsony / erősen migrációs RC tünetei).
  - *Ábra 7.1 (MATLAB):* *Geo Share* és jacking-emelkedés ($\Delta h_{\text{jack}}$) $h_{RC}$ függvényében, a megengedhető FS optimum-ablakkal.
  - *Ábra 7.2 (MATLAB):* 2D RC-migrációs pályák $(y_{RC}(\varphi, z), z_{RC}(\varphi, z))$: rosszul hangolt DAA vs. optimalizált DAA vs. optimalizált 5-linkes ML.
- **(e) Szakirodalmi hivatkozások:** Mitchell (2006, SAE 2006-01-3617: Force-Based vs. Kinematic RC); Mitchell (2007: Roll Center Myths & Reality); Guiggiani (2014, Ch. 3.8.8–3.8.10 & Ch. 9: No-Roll Centers & Jacking); Lamers (2008, Ch. 5.5 & 6.1: Zero Jacking via IC Migration); George & Ray (2018: Spatial Multi-link Screw Axis Offset); Milliken & Milliken (1995, Ch. 17–18); Rouelle (2015, Step 5).

---

## 8. fejezet: Stabilizátor (ARB) és szétválasztott heave-elem (Z-bar / 3. elem) optimalizálási módszertana
*(ARB & Decoupled Heave Element Optimization)*

### 8.1 Optimális merevség-felosztás sarokrugó, ARB és heave-rugó között
- **8.1.1** A három módus (Heave, Roll, Warp) független irányításának matematikája: miért korlátozott a 2-rugós + ARB rendszer (csak $K_{\varphi,\text{susp}} \ge \tfrac{1}{2} K_{\text{heave}} (T/2)^2$ érhető el), és hogyan nyitja meg a 3. heave-elem / Z-bar a teljes $(K_{\text{heave}}, K_\varphi)$ síkot?
- **8.1.2** Az egykerekes bukkanó keresztcsatolás (*warp stiffness*, $K_{\text{warp}}$) minimalizálása: miért okoz a túl nagy ARB-hányad ($K_{\varphi,\text{ARB}}/K_{\varphi,\text{susp}} > 0.6\text{–}0.7$) kerékvetőn tapadásvesztést és belső kerék elemelést (*inside wheel lift*), és hogyan csökkenti ezt a 3-rugós (lágy sarokrugó + heave + mérsékelt ARB) architektúra?
- **8.1.3** Elöl/hátul eltérő architektúra-választás (pl. elöl 3-elemű aero-platformhoz, hátul 2-rugó + ARB a mechanikai trakcióhoz és csomagoláshoz)

### 8.2 Teljes optimalizálási módszertan: $(K_{w,F}, K_{w,R}, K_{\text{heave},F/R}, K_{\text{ARB},F/R})$
- **8.2.1** Döntési változók, célfüggvény (cél-TLLTD elérése + aero-squat minimalizálása + egykerekes warp-merevség és $\sigma_{F_z}$ minimalizálása), kényszerek (belső kerék normálerő $F_{z,\text{inner}} > 0$ csúcs-$a_y$-nál, blade-ARB állítási tartomány $\pm 15\%$ TLLTD-hez)
- **8.2.2** Analitikus/numerikus megoldás, célérték-alternatíva (optimális ARB-arány 25–45% hagyományosnál, ill. modális felosztás 3-eleműnél), érzékenység és hibamódok (túl kemény hátsó ARB $\to$ belső kerék kipörgés nyitott diffinél; Z-bar súrlódás/stiction)

- **(a) I. kötet kereszthivatkozások:** I. kötet 6.3.1–6.3.3 (2-rugós vs. 3-rugós merevségi mátrixok), 7.1.1–7.2.2 (ARB/Z-bar működés, U-bar/T-bar/blade konstrukció és méretezés). Nem ismételjük a torziós rúd méretezését, hanem a *merevség-felosztás (corner vs. ARB vs. heave) optimalizálási módszertanát* vezetjük le.
- **(b) Optimalizálási feladatok:** $\min_{K_w, K_{\text{ARB}}, K_{\text{heave}}} \left[w_1 K_{\text{warp}} + w_2 \Delta h_{\text{aero}}^2 + w_3 (\text{TLLTD} - \text{TLLTD}^*)^2\right]$ s.t. $F_{z,\text{inner}}(a_{y,\max}) \ge F_{z,\min}$.
- **(c) Pálya- és kanyarszcenáriók:** Kerékvetőn való áthaladás kanyarodás közben (aszimmetrikus egykerekes gerjesztés), nagysebességű aero-egyenes (tiszta heave), kanyarkijárati kigyorsítás (belső kerék terhelésmegőrzés).
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 8.1:* Sarokrugó + ARB vs. 3-rugós (Heave + Sarok + ARB) vs. Teljesen szétválasztott (Heave + Roll) merevségi architektúrák összehasonlítása (elérhető $K_{\text{heave}}/K_\varphi$ tartomány, warp-merevség, tömeg, stiction, hangolhatóság).
  - *Ábra 8.1 (MATLAB):* Megvalósítható $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ tervezési régió és az egykerekes warp-merevség kontúrtérképe 2-rugós + ARB vs. 3-rugós architektúránál.
- **(e) Szakirodalmi hivatkozások:** Dixon (1996, Ch. 4.10: Roll and Pitch Springing, Z-bar & ARB); Guiggiani (2014, Ch. 8.8: Interconnected Suspensions); Milliken & Milliken (1995, Ch. 16 & Ch. 18); Deakin et al. (1998, SAE 983020); Haubenreich & Law (2000, SAE 2000-01-3569); Adams (1993, Ch. 3 & Ch. 5).

---

## 9. fejezet: Csillapítás-optimalizálás és lengéscsillapító-elrendezési architektúrák (Kiemelt mélyelemzés)
*(Damping Optimization & Damper Layout Architectures — Mandatory Deep Dive)*

### 9.1 Lengéscsillapító-elrendezési architektúrák rendszerszintű elemzése és kiválasztása
- **9.1.1** *Hagyományos 4-sarkos független csillapítók (4-Corner Independent Dampers):* a csatolt heave/roll/pitch/warp csillapítási mátrix ($\mathbf{C}_{\text{modal}}$) levezetése és alapvető korlátja (ha $\zeta_{\text{roll}}$ optimális, $\zeta_{\text{heave}}$ vagy $\zeta_{\text{warp}}$ kompromisszumos!)
- **9.1.2** *3-elemű / 3-damperes rendszerek (3-Element / 3-Damper Systems):* sarokdamperek + dedikált 3. heave-damper (vagy 3. roll-damper) — hogyan választja szét a nagysebességű kerék-ugrálás csillapítását a kis sebességű aero-heave/pitch csillapítástól?
- **9.1.3** *Teljesen szétválasztott modális elrendezések (Fully Decoupled Modal Layouts):* dedikált heave-damper + dedikált roll-damper T-bar / Z-bar / himbakaros mechanizmussal (2 damper/tengely), valamint a 4-módusú (heave/roll/pitch/warp) teljes szétcsatolás elve és tömeg/súrlódási ára
- **9.1.4** *Mechanikusan és hidraulikusan összekapcsolt rendszerek (Interconnected / FRIC Principles):* első–hátsó pitch–heave–roll összekapcsolás (Guiggiani 3-rugós/3-damperes arányos csillapítási tétele, Tenneco Kinetic hidraulikus keresztcsatolás, F1 FRIC-elv, valamint az **inerter** mint nagyfrekvenciás tapadás-optimalizáló elem)
- **9.1.5** *Működtetési és csomagolási hatások a csillapításra:* közvetlen (*direct-acting*) vs. pushrod/pullrod/rocker elrendezés — a nemlineáris $MR(x)$ sebességskálázása ($v_d = v_w / MR(x)$) vs. $MR^2$ csillapítási erőskálázás ($c_w = c_d / MR(x)^2$), szelepnyitási töréspont (*blow-off knee*) eltolódása, beépítési rugalmasság (*installation compliance*), súrlódás/hiszterézis (*boulevard jerk*) és termikus konzisztencia (olajmelegedés Endurance-on)

### 9.2 Kétsebességű, aszimmetrikus és modális csillapítás-optimalizálás
- **9.2.1** *Kis sebességű tartomány (Low-Speed, $<50\text{–}100\text{ mm/s}$):* testkontroll (roll, pitch, heave), kanyarbejárati/kijárati tranziens LLTD-egyensúly és szlalom fáziskésés ($\phi_{\text{lag}}$) optimalizálása
- **9.2.2** *Nagy sebességű tartomány (High-Speed, $>100\text{–}300\text{ mm/s}$):* kerék-ugrálás (*wheel-hop*, $10\text{–}18\text{ Hz}$) elfojtása, dinamikus kerékterhelés-variancia ($\sigma_{F_z}^2$) minimalizálása út-PSD-n és kerékvető-elnyelés (degresszív *blow-off* szelepelés)
- **9.2.3** *Nyomó/húzó (Bump/Rebound) aszimmetria és arányos csillapítás:* optimális $c_{\text{comp}}/c_{\text{reb}}$ arány (kerék-elnyelés vs. *damper jacking* korlátozása), valamint Guiggiani arányos csillapítási feltétele ($c_F/K_F = c_R/K_R$) a szinkron pitch–heave csillapításhoz

### 9.3 Hogyan nyitnak meg a szétválasztott elrendezések 4-sarkos damperrel elérhetetlen optimumokat?
- **9.3.1** Kvantitatív optimalizálási feladat megfogalmazása mind a 4 elrendezésre (döntési változók: $c_{LS,c}, c_{LS,r}, c_{HS,c}, c_{HS,r}, v_{\text{knee}}$ sarok- és modális damperekre; célfüggvény: súlyozott $\sigma_{F_z} + \phi_{\text{lag}} + \Delta h_{\text{pitch/heave}}$; kényszerek: kavitáció, *damper jacking*, hőterhelés, $m_{\text{sys}}$)
- **9.3.2** Célérték-alternatíva ($\zeta_{\text{heave}}, \zeta_{\text{roll}}, \zeta_{\text{unsprung}}$ külön-külön), elrendezés-választási döntési fa Formula Studenthez, érzékenységelemzés és hibamódok (túl kicsi $MR \to$ elégtelen dugattyúsebesség és holtjáték-dominancia; nem-arányos csillapítás miatti vándorló bólintási csomópont; szétválasztott mechanizmus stiction-csapdája)

- **(a) I. kötet kereszthivatkozások:** I. kötet 8.1.1–8.1.3 (1-DOF/2-DOF negyedautó, $A_{RMS}$ alapmodell), 8.2.2–8.2.3 (bump/rebound aszimmetria és szlalom fáziskésés alapegyenletei). Itt a **4 fő lengéscsillapító-elrendezés rendszerszintű összehasonlítását, modális csillapítási mátrixait, $MR(x)$-függő szelepelési skálázását és optimalizálási módszertanát** vezetjük le teljes mélységben.
- **(b) Optimalizálási feladatok:** Modális csillapítási mátrix $\mathbf{C}_{\text{modal}} = \mathbf{T}^T \mathbf{C}_{\text{damper}} \mathbf{T}$ optimalizálása 4-sarkos vs. 3-damperes vs. teljesen szétválasztott (heave+roll) vs. összekapcsolt architektúrákra; kétsebességű $F(v)$ görbeformálás (LSC/HSC/LSR/HSR + $v_{\text{knee}}$).
- **(c) Pálya- és kanyarszcenáriók:** Egyenetlen aszfalt (ISO C PSD, $\sigma_{F_z}$), 35 mm-es kerékvető átlépés ($v_w > 0.5\text{ m/s}$), 1.2 Hz-es FS szlalom (tranziens roll fáziskésés), kemény fékezésből bekormányzás (pitch $\to$ roll átmenet), 22 km Endurance hőterhelés.
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 9.1:* A 4 fő lengéscsillapító-architektúra (4-sarkos, 3-elemű, teljesen szétválasztott modális, összekapcsolt/FRIC) teljes körű összehasonlítása (független módusok száma, elérhető $\zeta_{\text{heave}}/\zeta_{\text{roll}}/\zeta_{\text{pitch}}/\zeta_{\text{warp}}$ tér, tömeg, csomagolás, súrlódás, FS megtérülés).
  - *Ábra 9.1 (elvi/MATLAB):* A 4 damper-architektúra kinematikai és modális erőfolyam-sémája (4-sarkos vs. 3-damperes vs. T-bar/Z-bar decoupled vs. hidraulikus összekapcsolás).
  - *Ábra 9.2 (MATLAB):* Elérhető $(\zeta_{\text{roll}}, \zeta_{\text{heave}}, \sigma_{F_z})$ Pareto-front: hogyan töri át a 3-damperes és a teljesen szétválasztott elrendezés a 4-sarkos damper fizikai kompromisszum-korlátját?
  - *Ábra 9.3 (MATLAB):* Nemlineáris $MR(x)$ hatása a kerékre redukált kétsebességű $F_w(v_w)$ csillapítási görbére (a *blow-off* töréspont vándorlása és az erőskálázás $MR^2$ érzékenysége).
- **(e) Szakirodalmi hivatkozások:** Dixon (1996, Ch. 4.10–4.13: Roll/Pitch Springing, Damper Types, Valving Stages, Thermal Capacity & Parasitic Friction); Guiggiani (2014, Ch. 8.2–8.8: Road Holding Optimization, Inerter, Proportional vs. Non-Proportional Damping, Interconnected Suspensions); Kőfalusi (2014, Ch. 3.4.4: Tenneco Kinetic Hydraulic Interconnection); Cambiaghi & Gadola (1998, SAE 983023: Four-Post Rig Modal Damping); Rajamani (2006, Ch. 10–11); Milliken & Milliken (1995, Ch. 21); Staniforth (1988: Monoshock & Decoupled Dampers); Smith (1978, 1984: Practical Damper Tuning); Newey (2017: Third Spring/Heave Damper & Kerb Compliance).

---

## 10. fejezet: Csatolt többparaméteres optimalizálási architektúra (Rendszerszintézis)
*(Coupled Multi-Parameter Optimization Architecture — Full-Vehicle Synthesis)*

### 10.1 Miért vall kudarcot a szekvenciális alrendszer-hangolás erős keresztcsatolás esetén?
- **10.1.1** A csatolási hálózat matematikai formalizálása (érzékenységi Jakobi-mátrix $\mathbf{J}_{\text{sys}} = \partial \mathbf{y} / \partial \mathbf{x}$ nem-diagonális elemei):
  $$p_{\text{infl}} \longrightarrow K_{\text{tire}} \longrightarrow (K_r, K_{\varphi,\text{ax}}, \text{Compliance}) \longrightarrow (\text{Topológia \& Damper-architektúra}) \longrightarrow (h_{RC}, K_{\text{ARB}}, K_w, c_w)^*$$
- **10.1.2** Kvantitatív ellenpélda: egyetlen nem-csatolt lépés (pl. töltőnyomás vagy $h_{RC}$ utólagos megváltoztatása) hogyan rontja el a korábban „optimalizált” rugó-, ARB- és csillapítási optimumot?

### 10.2 Csatolt iteratív / beágyazott (*Nested*) Formula Student optimalizálási munkafolyamat
- **10.2.1** Háromszintű beágyazott optimalizálási architektúra (nulláról implementálható, eszközfüggetlen keretrendszer):
  - **Külső hurok (Architektúra & Pálya-súlyozás):** versenyszám-súlyok, gumi + $p_{\text{infl}}$, $T_F, T_R, L$, topológia (DAA vs. ML) és rugó/damper elrendezés (4-sarkos vs. 3-elemű vs. decoupled) választása.
  - **Középső hurok (Csatolt járműdinamikai optimalizálás):** együttes $(K_w, K_{\text{heave}}, K_{\text{ARB}}, h_{RC}, c_{LS/HS})$ optimalizálás MMM + 2-DOF PSD + aero-squat + tranziens szlalom célfüggvénnyel, figyelembe véve $K_{\text{ch}}$ és $K_{\text{install}}$ compliance-t.
  - **Belső hurok (3D Kinematikai & Mechanikai realizáció):** rudazat-szintézis (DAA/ML), rocker $MR(z)$, ARB-geometria, elasztokinematikai és ütközési kényszerek $\to$ valós nemlineáris $(h_{RC}(z,\varphi), k_{RC}, MR(z), K_{\text{link}})$ visszacsatolása a középső hurokba.
- **10.2.2** Konvergenciakritériumok, megállási feltételek és robusztusság-ellenőrzés (Monte Carlo / tűrésérzékenységi teszt: gumi-hőmérséklet, üzemanyag/pilóta tömeg, aszfalt-érdesség variációja)
- **10.2.3** Pályateszt-visszacsatolás és szisztematikus modell-frissítés (a szimulációs és valós optimum közötti rés zárása)

- **(a) I. kötet kereszthivatkozások:** I. kötet 2.3.2 (csatolt töltőnyomás-lánc), 3.2 (vázmerevség), 4.2 (aero-squat), 9.3 (kinematikai visszacsatolás). *(Szigorúan NEM hivatkozunk az I. kötet 10. fejezetére vagy bármely csapat-specifikus MATLAB kódra!)*
- **(b) Optimalizálási feladatok:** Beágyazott (*bi-level / nested*) optimalizálási rendszer $\min_{\mathbf{x}_{\text{arch}}} \min_{\mathbf{x}_{\text{dyn}}} \min_{\mathbf{x}_{\text{kin}}} J_{\text{FS}}(\mathbf{x})$, fixpont-iterációs konvergencia-feltétel $\|\Delta \boldsymbol{\theta}^{(k)}\|_\infty < \varepsilon$, robusztus min-max / várható érték + szórás célfüggvény $\mathbb{E}[J] + \lambda \sigma[J]$.
- **(c) Pálya- és kanyarszcenáriók:** Teljes Formula Student dinamikus pontszám-maximalizálás (Skidpad + Acceleration + Autocross + Endurance együttes súlyozással, sima és egyenetlen aszfalt-bizonytalanság mellett).
- **(d) Tervezett táblázatok és MATLAB ábrák:**
  - *Táblázat 10.1:* A teljes járműszintű keresztcsatolási mátrix (Design Structure Matrix — DSM) az 1–9. fejezetek paraméterei között.
  - *Ábra 10.1 (elvi/MATLAB):* A 3-szintű beágyazott (*nested*) optimalizálási munkafolyamat teljes folyamatábrája a visszacsatolási hurkokkal és konvergenciakritériumokkal.
  - *Ábra 10.2 (MATLAB):* Szekvenciális vs. csatolt iteratív optimalizálás konvergencia- és köridő-összehasonlítása egy szintetikus Formula Student esettanulmányon (demonstrálva a szekvenciális eljárás szuboptimalitását).
- **(e) Szakirodalmi hivatkozások:** Lamers (2008, Ch. 3–6); Rensen (2019, Ch. 6–7); Szűcs (2015, Ch. 3–5, 7); Szűcs (2024); Goodman (2009); Crahan (1994, SAE 942505/942506); Deakin et al. (1998, SAE 983020; 2000, SAE 2000-01-3554); Milliken & Milliken (1995, Ch. 18 & Ch. 22); Guiggiani (2014, Ch. 7–9); Adams (1993, Ch. 16).

---

## Összesített Clean-Room és Módszertani Ellenőrzőlista

| Ellenőrzési szempont | Státusz | Megjegyzés |
|---|---|---|
| **I. kötet folytonosság (ISO 8855, szimbólumok, nulla redundancia)** | ✅ Igazolt | Minden alapdefiníció az I. kötet `Ch01`–`Ch09`-re hivatkozik vissza. |
| **Clean-Room garancia (nulla kódbázis / Ch10 / tech-doc hozzáférés)** | ✅ Igazolt | Semmilyen meglévő MATLAB kód, kóddokumentáció vagy `Ch10` nem került megnyitásra vagy hivatkozásra. |
| **Elsődleges irodalmi források (`Könyvek/`, valódi szerzők/évszámok)** | ✅ Igazolt | Valamennyi hivatkozás valós szerző–évszám formátumú (nyers fájlnevek nélkül). |
| **Kötelező mélyelemzések (Sweet Spot, DAA vs. ML, 6 alrendszer, Damper-architektúrák, Csatolt szintézis)** | ✅ Lefedve | 10 önálló, egymásra épülő fejezet, alrendszerenként teljes optimalizálási sablonnal és célfüggvény-alternatívával. |
