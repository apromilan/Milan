# 9. fejezet: Modális csillapítás, fekete-dobozos himbakar- és topológia-szinergia (DAA vs. Multilink) optimalizálása
*(Modal Damping, Black-Box Rocker and Topology (DAA vs. Multilink) Synergy Optimization)*

> **Kereszthivatkozások és folytonosság:** A hagyományos kinematikai optimalizálást (DAA vs. Multilink) a **II. kötet 3.1–3.3. és 7.1–7.3. alfejezete**, a hagyományos lengéscsillapító-optimalizálást a **II. kötet 9.2–9.3. alfejezete**, a 6-MR kinematikai keretrendszert a **III. kötet 2. fejezete**, a nemlineáris csillapítók sebesség-transzformációs modellezését és a tranziens $\text{LLTD}(t)$-t pedig a **III. kötet 5. fejezete** alapozta meg. Jelen fejezet három összekapcsolódó optimalizálási feladat exakt matematikai formulációját és végrehajtható munkafolyamatát adja meg: (1) a **kétlépcsős EUSAMA + tranziens $\text{LLTD}(t)$ modális csillapítás-optimalizálást**, (2) a **16-változós DEFT-Funnel aszimmetrikus bellcrank-szintézist**, valamint (3) az **alacsonyabb Roll Center, bekötés-orientáció és DAA vs. 5-linkes Multilink topológia-szinergia optimalizálását**.
>
> **Jelölés- és konvenció-normalizálás:** Minden forrásegyenletet az egységes ISO 8855 rendszerbe transzformáltunk ($+X$ előre, $+Y$ balra, $+Z$ felfelé, $\varphi$ = roll, $\theta$ = pitch, $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$):
> - **Ventura Lecha (2025, Ch. 6 & 8)** eredetileg $\theta$-val jelöli a roll- és $\varphi$-vel a pitch-szöget, inverz áttételt ($MR_{\text{VL}} = 1/MR$) alkalmaz, a bellcrank polárszögeit pedig $\alpha, \theta, \varphi$-vel jelöli. Az ütközésmentesség érdekében a roll/pitch szögeket ISO ($\varphi/\theta$) alakra, a bellcrank polárszögeit $\vartheta_H, \vartheta_P, \vartheta_R$ jelölésre, a progresszivitási kényszereket pedig a mi $MR = \Delta z_w / \Delta x_{\text{elem}}$ definíciónkra fordítottuk át.
> - **Járműosztály-skálázás:** Carlomagno (2020) szimmetrikus roll-csillapító és ~10 Hz-es warp-rezonancia eredményei az $1554.2\text{ kg}$-os `SportCar` modellre vonatkoznak; a csillapítási kényszereket $\sim 250\text{ kg}$-os FS-re ($f_{\text{warp,hop}} \approx 15\text{–}18\text{ Hz}$) skálázva integráljuk.

---

## 9.1 Kétlépcsős nemlineáris modális csillapítás-optimalizálás

### 9.1.1 1. lépcső: Frekvencia-chirp EUSAMA Pareto-optimalizálás ($\zeta_{\text{hop}} < 1$ és anti-kavitációs korláttal)

#### Fizikai mozgatórugó és miért kétlépcsős?
Egy szétválasztott FS futóműnél a 4 csillapító szelepelési családja (pl. Multimatic DSSV VC01/VC02/VC03 vagy KW V5 #S2FS05/#S2FS06) vásárláskor fixált, miközben tengelyenként külön nyomó ($C$) és húzó ($R$) fokozat állítható. Ventura Lecha (2025, Ch. 8.2, p. 83) rámutat, hogy a teljes kombinációs tér közvetlen fekete-dobozos optimalizálása szubjektív súlyozású és nem ad fizikai belátást a testkontroll vs. abroncstapadás kompromisszumba. Ehelyett **kétlépcsős optimalizálást** célszerű alkalmazni: az 1. lépcső frekvenciatartományú **EUSAMA chirp-söpréssel** választja ki az optimális szelepcsaládot és kiinduló beállítást, a 2. lépcső pedig időtartományban hangolja az elöl–hátul tranziens $\text{LLTD}(t)$-t és a fékezési bólintást.

#### 1. lépcső egzakt matematikai formulációja (ISO konvencióra normalizálva)
Az 1. lépcsőben mindkét tengelyen azonos szelepcsaládot ($v_{\text{valve}} \in \mathcal{V}$) és azonos klikk-beállítást ($C, R \in \{0,\dots,11\}$) alkalmazunk a 7-DOF nemlineáris (sebesség-transzformációs + lookup-táblás; 5.1.2. alfejezet) modellen. A gerjesztő chirp-jelek ($t \in [0, 20]\text{ s}$; Ventura Lecha, 2025, Eq. 48–53, pp. 84–91):
- **Roll testkontroll chirp ($0\text{–}20\text{ Hz}$):** $M_x(t) = 800\,\sin(2\pi t^2)\text{ Nm}$ $\longrightarrow$ kimenet: $\text{RMS}(\varphi)$.
- **Roll abroncsterhelés chirp ($0\text{–}30\text{ Hz}$, ellenfázisú bal/jobb):** $z_{t,FL} = z_{t,RL} = 3\sin(3\pi t^2)\text{ mm}$, $z_{t,FR} = z_{t,RR} = 3\sin(3\pi t^2 + \pi)\text{ mm}$ $\longrightarrow$ kimenet: $\text{RMS}(\Delta F_{z,\text{roll}})$, ahol $\Delta F_{z,\text{roll}} = (F_{z,FL}+F_{z,RL}) - (F_{z,FR}+F_{z,RR})$.
- **Pitch/heave chirp ($0\text{–}30\text{ Hz}$, ellenfázisú első/hátsó):** $z_{t,FL} = z_{t,FR} = 3\sin(3\pi t^2)\text{ mm}$, $z_{t,RL} = z_{t,RR} = 3\sin(3\pi t^2 + \pi)\text{ mm}$ $\longrightarrow$ kimenetek: $\text{RMS}(\theta)$ és $\text{RMS}(\Delta F_{z,\text{pitch}})$.

A kétcélú EUSAMA Pareto-optimalizálási feladat (roll-ra és heave/pitch-re külön):

$$\min_{(v_{\text{valve}},\, C,\, R)} \; \mathbf{J}_{\text{EUSAMA}} = \begin{bmatrix} \text{RMS}\bigl(\varphi(t)\bigr) \;\; (\text{ill. } \theta(t)) \\[4pt] \text{RMS}\bigl(\Delta F_z(t)\bigr) \end{bmatrix} \tag{V3-9.1}$$

az alábbi két kemény dinamikai kényszer mellett:
1. **Rugózatlan kerék-ugrálási korlát (Peixoto, 2026, Ch. 4.7.2 & 4.9.2, p. 86):** $\zeta_{\text{hop},k}(v_{\text{valve}}, C, R) < 1.0 \quad \forall k \in \{1,\dots,4\}$ (egyetlen kerék-ugrálási módus sem csillapodhat túl, mert az durván lerontja a $15\text{–}20\text{ Hz}$-es útkövetést; Peixoto a $0.93$-as határ alá helyezi a munkapontot).
2. **Anti-kavitációs nyomáspadló (HIS / nagyteljesítményű csillapítók):** a $30\text{ Hz}$-es csúcssebességnél $P_{\min}(t) \ge P_{\text{vap}} + \Delta P_{\text{safe}}$ (megakadályozva a dugattyú mögötti gőzbuborék-képződést és hiszterézist).

*Eredmény (Ventura Lecha, 2025, Fig. 79–80 & 91–93, pp. 86, 92):* A teljes Pareto-burkolók összevetésével a roll-útra egyértelműen a **VC03** szelep (induló pont: C3 R8), a heave-útra pedig a **VC01** szelep (induló pont: C5 R10) dominál.

### 9.1.2 2. lépcső: Időtartománybeli tranziens $\text{LLTD}(t)$ és fékezési pitch-lépcső finomhangolás

A fixált szelepcsaládokon a 2. lépcső feloldja az első–hátsó azonosságot, és a $\mathbf{x}_{\text{damp},2} = [C_{r,F}, R_{r,F}, C_{r,R}, R_{r,R}, C_{h,F}, R_{h,F}, C_{h,R}, R_{h,R}]^T$ vektoron időtartománybeli manőver-optimalizálást végez:
- **Roll csillapítók (kanyarbejárat/kijárat és szlalom):** cél a kívánt tranziens $\text{LLTD}_{\text{target}}(t)$ követése (bejáraton agilis, kijáraton stabil) a **szlalom erőcsúcsok** ($\max |\dot{F}_{r}(t)|$) büntetésével:
  $$\min \; J_{\text{roll},2} = \int_0^{T_{\text{man}}} \bigl(\text{LLTD}_F(t) - \text{LLTD}_{\text{target}}(t)\bigr)^2 dt + \lambda_{\text{spike}} \max_t \bigl|\Delta \text{LLTD}_{\text{slalom}}(t)\bigr| \tag{V3-9.2}$$
  Az 5.2.2. alfejezetben igazoltak szerint ez a C3 R8 indulópontról az elöl–hátul eltérő, de tengelyenként szimmetrikus **Elöl C3 R3 / Hátul C8 R8** (VC03) beállításhoz konvergál, teljesen eltüntetve a szlalom erőcsúcsot (Ventura Lecha, 2025, Table 23, p. 89).
- **Heave csillapítók (fékezési $600\text{ Nm}$ pitch-lépcső):** a bólintási túllövés ($\theta_{\text{peak}} - \theta_{\text{ss}}$) és a hátsó kerék tehermentesülési csúcsának minimalizálása (Ventura Lecha, Table 24, pp. 92–95: C5 R10 $\to$ **Elöl C7 R9 / Hátul C7 R10**, VC01).
- **HIS-kiterjesztés:** Hidraulikus központi roll-csillapítónál kétirányú szimmetrikus jelleggörbe ($c_{\text{roll}} = \bar{c}_F + \bar{c}_R$; Carlomagno, 2020, Eq. 3.17, p. 60) szükséges, amelyet a 4-módusú HIS-ben kiegészít a **rotációs warp-csillapító** optimalizálása ($\zeta_{\text{warp,hop}} \in [0.25, 0.35]$ a $15\text{–}18\text{ Hz}$-es FS warp-rezonancia elfojtására).

![V3-9.1. ábra](../figures/fig_v3_9_1.png)

**V3-9.1. ábra:** Kétlépcsős EUSAMA csillapítás-optimalizálási Pareto-burkolók (Ventura Lecha, 2025 alapján): (a) Roll EUSAMA ($\text{RMS}(\varphi)$ vs. $\text{RMS}(\Delta F_{z,\text{roll}})$) VC01–VC03 szelepcsaládokra a C3 R8 $\to$ F: C3R3 / R: C8R8 átmenettel; (b) Heave/Pitch EUSAMA a VC01 dominanciával és a fékezési finomhangolással (F: C7R9 / R: C7R10).

---

## 9.2 16-változós fekete-dobozos (*DEFT-Funnel*) aszimmetrikus bellcrank-optimalizálás

### 9.2.1 A 16-változós tervezési tér, kényszerek és a DEFT-Funnel algoritmus

A 2-módusú mechanikus szétválasztott futóműben a bal és jobb oldali himbakar (*bellcrank*) geometriailag **aszimmetrikus**, mégis szimmetrikus funkcionális viselkedést és $>98\%$-os szétválasztási hatásfokot kell nyújtania a teljes rugóúton. Mivel a pushrod és a lengőkar 3D forgása nemlineáris egyenletrendszerrel (Newton–Raphson) oldható meg, klasszikus gradiens-alapú módszerek instabilak — erre ideális a **DEFT-Funnel** (*Derivative-Free Trust-Region Funnel*, Ph. R. Sampaio; Ventura Lecha, 2025, Ch. 4.3 & 6.2, pp. 45, 62–68) fekete-dobozos optimalizáló, amely nem igényel célfüggvény-deriváltakat, ugyanakkor képes beépíteni az analitikusan ismert kényszer-deriváltakat.

#### A 16-változós poláris paraméterezés (tengelyenként)
Az axiális csapágyerők elkerülése érdekében mindkét bellcrank forgástengelye párhuzamos a $+X$ hossztengellyel (így a tengely helyzetét csak $(Y_{\text{ax}}, Z_{\text{ax}})$ rögzíti), a pushrod ($P$), heave ($H$) és roll ($R$) bekötési pontokat pedig a tengelyhez viszonyított **polárkoordinátákkal** ($\vartheta_P, \vartheta_H, \vartheta_R$ szögek és $L_P, L_H, L_R$ karhosszak) adjuk meg (Ventura Lecha, 2025, Ch. 6.2.1, Table 16–17, pp. 62–64; ISO ütközésmentes jelölésekkel):

$$\mathbf{x}_{\text{bc}} = \Bigl[\,\underbrace{\vartheta_{H,L},\, \vartheta_{P,L},\, \vartheta_{R,L},\, L_{H,L},\, L_{P,L},\, L_{R,L},\, Y_{\text{ax},L},\, Z_{\text{ax},L}}_{\text{Bal bellcrank (8 változó)}},\; \underbrace{\vartheta_{H,R},\, \vartheta_{P,R},\, \vartheta_{R,R},\, L_{H,R},\, L_{P,R},\, L_{R,R},\, Y_{\text{ax},R},\, Z_{\text{ax},R}}_{\text{Jobb bellcrank (8 változó)}}\,\Bigr]^T \in \mathbb{R}^{16} \tag{V3-9.3}$$

**Számítási gyorsítás:** A felső lengőkar külső csuklójának ($P_{UA}(z_w)$) pályáját előre táblázatba (*lookup table*) mentjük, így a DEFT-Funnel minden kiértékelése mindössze két 1D Newton–Raphson iterációból áll (lengőkar-szög $\to$ $P_J$ pushrod-végpont $\to$ állandó pushrod-hosszból bellcrank elfordulás; Ventura Lecha, Ch. 6.2.2, pp. 64–65).

### 9.2.2 Szétválasztási hatásfok ($\eta_{\text{dec}} \to 100\%$) és cél $MR_{\text{heave}}/MR_{\text{roll}}$ görbék együttes optimalizálása

A DEFT-Funnel célfüggvénye közvetlenül a két módus közötti **parazita keresztcsatolási hiba** ($\varepsilon_{\text{xtalk}}$) minimalizálása, azaz $\eta_{\text{dec}} \to 100\%$ (Ventura Lecha, 2025, Ch. 6.2.4, p. 66):

$$\min_{\mathbf{x}_{\text{bc}} \in \mathbb{R}^{16}} \; J_{\text{bc}}(\mathbf{x}_{\text{bc}}) = \bigl|\Delta x_h(\varphi = \pm 1.5^\circ)\bigr| + \bigl|\Delta x_r(z_h = +15\text{ mm})\bigr| + \bigl|\Delta x_r(z_h = -20\text{ mm})\bigr| \tag{V3-9.4}$$

a következő **négy kényszercsoport** mellett (Ventura Lecha, 2025, Ch. 6.2.5, p. 67 — az ISO $MR = \Delta z_w / \Delta x_{\text{elem}}$ konvencióra fordítva):
1. **Csillapítólöket- és szabályzati T2.2 korlátok:**
   - Roll-elem elmozdulása $1^\circ$ dőlésnél: $\Delta x_r(1^\circ) \in [15,\; 20]\text{ mm}$.
   - Heave-elem teljes lökete $-38\text{ mm}$ berugózás és $+16\text{ mm}$ kirugózás között: $\Delta x_h \in [55,\; 65]\text{ mm}$ (Multimatic $75\text{ mm}$-es névleges löketből $10\text{ mm}$ felütőgumi-tartalék).
2. **Modális és egyéni $MR$ progresszivitás-formálás:**
   - Heave $MR$ csökkenése (azaz kerékmerevség növekedése!) $20\text{ mm}$ berugózásnál: $8\text{–}10\%$ progresszivitás.
   - Roll $MR$ változása $1^\circ$ rollnál $0\text{–}8\%$, $20\text{ mm}$ heave-nél $<8\%$; egyéni roll-$MR$-nél a terhelt külső kerék lágyítása a jacking csökkentéséért és mechanikai tapadás növeléséért!
3. **Funkcionális szimmetria aszimmetrikus geometrián:**
   - $\bigl|MR_r(+1^\circ) - MR_r(-1^\circ)\bigr| / MR_{r,0} < 1.0\%$, $\bigl|MR_h(+1^\circ) - MR_h(-1^\circ)\bigr| / MR_{h,0} < 1.0\%$, valamint bal/jobb egyéni $MR$-különbség $< 0.5\%$ $20\text{ mm}$ berugózásnál.
4. **Beépítési és erőátadási korlátok:** a roll-csillapító nyugalmi szemtávolsága egzaktul $L_{r,0} = 211.0\text{ mm}$ (míg a heave-elem menetes szemesfejjel finomhangolható), és a pushrod–bellcrank erőátadási szög a kritikus holtponttól biztonságos távolságban marad.

*Igazolt eredmény (Ventura Lecha, 2025, Ch. 6.2.6 & 7.2.3, pp. 68–70, 79):* A DEFT-Funnel stabilan konvergál, és tiszta fékezés alatt a roll-csillapítón ébredő parazita erő **$< 1\text{ N}$** (közel tökéletes, $\eta_{\text{dec}} > 99\%$ szétválasztás!).

---

## 9.3 Kinematikai és topológiai (DAA vs. 5-linkes Multilink) szinergia-optimalizálás

### 9.3.1 Alacsonyabb Roll Center stratégia és az oldalirányú RC-migráció kontrollja

A szétválasztott és hidraulikus futóművek egyik legfontosabb, gyakran alábecsült rendszerszintű szinergiája, hogy **megváltoztatják az optimális kerékfelfüggesztési kinematikai célértékeket**:
- **Alacsonyabb Roll Center stratégia ($h_{RC}\downarrow$):** Hagyományos 4-sarkos autón a mérnökök gyakran magasabb $h_{RC}$-vel ($45\text{–}85\text{ mm}$) csökkentik a dőlésnyomaték-kart, hogy ne kelljen túlmerevíteni a sarokrugókat. Szétválasztott futóműnél azonban a dedikált roll-elem a heave érintése nélkül átveszi a dőléskontrollt, így **$h_{RC}$ drasztikusan lecsökkenthető** (Ventura Lecha, 2025, Ch. 5.2.1, p. 50: CAT16x $45/63\text{ mm} \to$ CAT17x **$12.1\text{ mm}$ elöl / $42.0\text{ mm}$ hátul**):
  1. Kisebb geometriai **jacking-erő** ($F_{\text{jack}} \propto h_{RC} a_y^2$) és kisebb nyomtáv-súrlódás (*tire scrub*);
  2. Az oldalirányú terhelésátadás nagyobb hányada halad át az elasztikus/csillapított ágon $\to$ **nagyobb autoritása lesz a roll-csillapítónak** a tranziens $\text{LLTD}(t)$ hangolásában (mindössze $+10\%$ roll-rugómerevség árán!).
- **Csatolt kinematikai optimalizálás (DEFT-Funnel):** A lengőkar-tengelyek 4-változós paraméterezésével (6 helyett csak 4 változó/lengőkar $\to$ 12 változó tengelyenként) a célfüggvény az AutoX pályatelemetrián ($|a_y| > 12\text{ m/s}^2$) vett, a csúcs körüli $\alpha_{\max} \pm 1^\circ$ sávban átlagolt maximális oldalirányú abroncserő maximalizálása (Ventura Lecha, 2025, Ch. 6.1.1–6.1.2, pp. 55–57):
  $$\max_{\mathbf{x}_{\text{wb}}} \; \overline{F}_y\bigl(\mathbf{x}_{\text{wb}}\bigr) \quad \text{mellett} \quad h_{RC,F} = 15 \pm 3\text{ mm},\quad \Delta y_{RC}(2^\circ) > 70\text{ mm},\quad \text{AD}_0 = 30 \pm 2\%,\quad \Delta\text{AD}(15\text{ mm}) < 4\%,\quad |\text{BS}| < 0.01^\circ/\text{mm} \tag{V3-9.5}$$
  A $\Delta y_{RC} > 70\text{ mm}$ (a tehermentesített kerék felé irányuló RC-migráció) tovább csökkenti a jackinget (Ventura Lecha, p. 22), míg a $\Delta\text{AD} < 4\%$ megakadályozza a fékezés közbeni első szárny-leérést. (A hátsó tengelyen a bump steer külön, 3 furatos állítható toe-linkkel hangolható a roll-steer hatás pályatesztelésére.)

### 9.3.2 Bekötési pont orientáció-optimalizálás és a DAA vs. 5-linkes Multilink újrasúlyozása

A lengőkar-bekötések és a monocoque fal közötti hajlítónyomaték (és compliance) minimalizálására Ventura Lecha (2025, Ch. 6.1.3 & 7.1.4, pp. 58–59, 76) elegáns, **független 1D bekötés-orientáció optimalizálást** alkalmaz: minden bekötési konzol normálvektorát ($\mathbf{n}_{\text{wall}}$) $180^\circ$-on söpri végig, minimalizálva a lengőkar-cső tengelyvektora ($\mathbf{u}_{\text{tube}}$) és a konzol normálisa közötti skalárszorzat összegét a teljes berugózási tartományon:

$$\min_{\beta_{\text{att}} \in [0^\circ, 180^\circ]} \; J_{\text{att}}(\beta_{\text{att}}) = \sum_{k=1}^{N_z} \bigl|\mathbf{u}_{\text{tube}}(z_k) \cdot \mathbf{n}_{\text{wall}}(\beta_{\text{att}})\bigr| \tag{V3-9.6}$$

A falhoz való távolságot $14\text{ mm}$-re csökkentve (gömbcsukló-hézag minimuma) ez egyszerre csökkenti $20\%$-kal a konzol tömegét ($-0.1\text{ kg}$) és drasztikusan növeli a bekötési merevséget ($K_{\text{attach}}$).

#### DAA vs. 5-linkes Multilink választás újrasúlyozása szétválasztott / HIS rendszernél
A II. kötet 7. fejezetében bemutatott DAA vs. 5-linkes Multilink mérleg a III. kötet architektúráiban eltolódik:
- **2-módusú mechanikus *Decoupled* mellett:** A **DAA** marad az optimális, könnyű és alacsony komplexitású bázis, ha az Ackermann–bump steer–$\Delta\text{AD}$ kényszerek teljesíthetők. Az **5-linkes Multilink** akkor nyer többletértéket, ha a csapat 10 colos kerékben (szűk fék/agymotor csomagolás) egyszerre kívánja elérni az ultra-alacsony $h_{RC}$-t, a virtuális királycsapszeggel minimalizált kormánylegördülési sugarat ($r_s \to 0$, kisebb **$\text{CLT}$**!) és a független camber/toe elaszto-kinematikát.
- **4-módusú *HIS* mellett:** A **DAA** erősen ajánlott — a HIS önmagában eliminálja a $\text{CLT}$-t ($K_{\text{warp}} \to 0$), a többlettömeg- ($+2.2\text{–}3.5\text{ kg}$) és csővezetési korlátok miatt pedig a Multilink plusz csuklói és tömege rontaná a nettó egyenleget.

| Kinematikai / Topológiai paraméter | 4-sarkos + ARB *(Referencia)* | 2-módusú mechanikus *Decoupled* | 4-módusú passzív *HIS* |
|---|---|---|---|
| **Cél Roll Center magasság ($h_{RC,F} / h_{RC,R}$)** | Közepes–magas ($40\text{–}75\text{ mm}$) | **Alacsony** ($12\text{–}35\text{ mm}$: kisebb jacking, erősebb roll-damper!) | **Nagyon alacsony** ($0\text{–}25\text{ mm}$: maximális hidraulikus kontroll) |
| **Anti-Dive ($\text{AD}$) és $\Delta\text{AD}(z)$** | Közepes ($20\text{–}30\%$) | **Kritikus aero-kényszer** ($30\text{–}36\%$, $\Delta\text{AD} < 4\%$!) | Alacsonyabb is elég, ha a pitch-módus függetlenül merev |
| **Bump steer / Roll steer** | $< 0.01\text{–}0.02^\circ/\text{mm}$ | **Ultra-alacsony** ($< 0.0014^\circ/\text{mm}$ — compliance steer a szűk keresztmetszet!) | Ultra-alacsony (elkerülendő a kerékvetős kormányzavar) |
| **Királycsapszeg ($\sigma, \tau, r_s$) és $\text{CLT}$** | Kompromisszum (nagy $\text{CLT}$) | $r_s$ és $\sigma$ csökkentése mérsékli a $\text{CLT}$-t | $\text{CLT} \approx 0$ ($K_{\text{warp}}=0$ miatt $\sigma, \tau$ szabadabban hangolható camberre!) |
| **DAA vs. 5-linkes Multilink ajánlás** | DAA (alap) / Multilink (csomagolás) | **DAA (tömeg/egyszerűség) vagy Multilink (ha $r_s/\text{CLT}$ és $\Delta\text{AD}$ kritikus)** | **DAA erősen preferált** (tömeg- és csomagolási korlát) |

*9.1. táblázat: Kinematikai és topológiai célértékek eltolódása 4-sarkos $\to$ 2-módusú Decoupled $\to$ 4-módusú HIS átmenetnél, valamint a DAA vs. 5-linkes Multilink választás újrasúlyozása (Ventura Lecha, 2025; Peixoto, 2026; Carlomagno, 2020 alapján).*

![V3-9.2. ábra](../figures/fig_v3_9_2.png)

**V3-9.2. ábra:** Kinematikai optimalizálás és alacsony Roll Center szinergia: (a) 16-változós DEFT-Funnel bellcrank-optimalizálás konvergenciája ($\varepsilon_{\text{xtalk}} \to 0.05\text{ mm}$, $\eta_{\text{dec}} > 98.5\%$); (b) alacsonyabb Roll Center stratégia ($h_{RC} = 12/42\text{ mm}$ vs. $45/63\text{ mm}$) hatása a nettó jacking-erőre ($F_{\text{jack}}(a_y)$).

---

## 9.4 Fejezet-összefoglaló

1. **Kétlépcsős modális csillapítás-optimalizálás:** Az 1. lépcsőben a $0\text{–}30\text{ Hz}$-es EUSAMA chirp Pareto-söprés ($\zeta_{\text{hop}} < 1$ és anti-kavitációs korláttal) objektíven kiválasztja a fix szelepcsaládokat (pl. VC03 roll, VC01 heave); a 2. lépcsőben az időtartománybeli tranziens $\text{LLTD}(t)$ és $600\text{ Nm}$-es fékezési pitch-lépcső finomhangolás eltünteti a szlalom erőcsúcsokat (F: C3 R3 / R: C8 R8) és minimalizálja a bólintási túllövést (F: C7 R9 / R: C7 R10).
2. **16D DEFT-Funnel bellcrank-szintézis:** A poláris paraméterezés és az előszámított lengőkar-táblázat lehetővé teszi az aszimmetrikus bellcrankok gyors, deriváltmentes optimalizálását: $\eta_{\text{dec}} > 98\text{–}99\%$ ($<1\text{ N}$ parazita roll-erő fékezéskor), $<0.5\text{–}1\%$ funkcionális aszimmetria és célzott egyéni roll-$MR$ görbeformálás mellett.
3. **Topológia-szinergia:** A szétválasztott roll-kontroll megengedi a **Roll Center drasztikus csökkentését** ($45 \to 12\text{ mm}$), ami mérsékli a jackinget és növeli a roll-damper autoritását; a monocoque bekötések 1D orientáció-optimalizálása csökkenti a hajlítási compliance-et, a DAA vs. Multilink választást pedig a $\text{CLT}$-igény és a tömegkeret alapján kell újrasúlyozni.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 3.3.2, Ch. 4.2–4.3).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 3.3.2, 4.7, 5.8–5.9).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 5.2.1, Ch. 6.1–6.2, Ch. 7.1.4, Ch. 8.2–8.3).
