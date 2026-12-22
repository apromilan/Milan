# 7. fejezet: Roll Center (magasság, migráció és roll-tengely dőlés) optimalizálási módszertana
*(Roll Center Height, Migration & Roll Axis Inclination Optimization)*

> **Folytonosság az I. kötettel és az 1–6. fejezettel:** Az I. kötet **3.1.2–3.1.3.** alfejezeteiben levezettük az oldalirányú terhelésátadás három fizikai komponensét ($\Delta F_{z,\text{NSM}}, \Delta F_{z,\text{geom}}, \Delta F_{z,\text{elas}}$) és a *Geo Share* definícióját, a **9.3.1–9.3.2.** alfejezetekben pedig az elölnézeti pillanatnyi forgáspont (FVIC/FVSA), a 3D *Screw Axis Offset* és a *Force-Based Roll Center* (FBRC) számítási módszereit. A II. kötet **3. fejezetében** elemeztük a Double A-Arm (DAA) és az 5-linkes Multilink (ML) topológiák szabadságfokait. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen fejezetben **a Roll Center magasságának ($h_{RC,F}, h_{RC,R}$), a roll-tengely dőlésének ($\theta_{RA}$), valamint a függőleges ($k_{RC}$) és oldalirányú ($\Delta y_{RC}$) RC-migráció optimalizálási módszertanát** vezetjük le első elvekből.

---

## 7.1 Geometriai vs. elasztikus terhelésátadás, jacking-korlát és camber-visszanyerés

### 7.1.1 Pálya- és kanyartipológiai hajtóerő: a *Geo Share* vs. *Jacking* kompromisszum

A Roll Center magasságának ($h_{RC}$) és migrációjának optimalizálását három Formula Student versenyszám-üzemállapot egymásnak feszülő fizikai követelményei vezérlik:

1. **Gyors tranziens szlalom és sikán (Autocross — 100 pont, Endurance — 325 pont, $f_{\text{steer}} \approx 1.0\text{–}1.5\text{ Hz}$):** Magasabb $h_{RC}$ növeli a késedelem nélküli geometriai terhelésátadási hányadot (*Geo Share*) és csökkenti a rugózott dőlési erőkart ($h_{SM} - h_{RA}$), ami gyorsabb, élesebb bekormányzási választ (*turn-in crispness*) és kisebb karosszériadőlést ($\varphi$) ad anélkül, hogy keményebb rugókra lenne szükség (Guiggiani, 2014, Ch. 3.8.8–3.8.9, pp. 76–78).
2. **Állandósult nagy oldalerős kanyar (Skidpad — 75 pont, $a_y = 1.6\text{–}1.8g$):** A külső kerék lényegesen nagyobb oldalirányú erőt termel, mint a belső ($F_{y,\text{out}} > F_{y,\text{in}}$). A talaj feletti Roll Center ($h_{RC} > 0$) miatt a ferde lengőkar-erővonalak nettó felfelé mutató **jacking-erőt (*suspension jacking*)** keltenek, amely megemeli a karosszériát és összehúzza a nyomtávot (Guiggiani, 2014, Ch. 3.8.10, Eqs. 3.106–3.107, p. 79):
   $$F_{\text{jack},i} = (F_{y,\text{out},i} - F_{y,\text{in},i})\,\frac{h_{RC,i}}{T_i / 2}, \qquad \Delta h_{\text{jack},i} = \frac{F_{\text{jack},i}}{K_{\text{heave},i}}, \qquad \Delta T_i = -\frac{4 h_{RC,i}}{T_i}\,\Delta h_{\text{jack},i}$$
   Ha $h_{RC}$ túl magas, a karosszéria kanyarodás közben megemelkedik ($\Delta h_{\text{jack}} > 0$): nő a súlypontmagasság ($h_{CG} \uparrow$), pozitív irányba tolódik a kerékdőlés, elveszik a talajhatású diffúzor-szívás (Katz, 1995), és extrém esetben a belső kerék elemelkedik a talajról (*jacking oversteer* hátul!).
3. **Nagysebességű aero-sweeper ($v = 20\text{–}28\text{ m/s}$, $a_y = 1.7g$):** A 6. fejezetben elemzett *aero squat* ($10\text{–}15\text{ mm}$ süllyedés) lesüllyeszti a dinamikus $h_{RC}$-t, ami megváltoztatja a *Geo Share*-t és a $\text{TLLTD}$-t — ezért a statikus $h_{RC,0}$ értékét kizárólag a **függőleges RC-migrációval ($k_{RC}$)** együtt szabad optimalizálni!

#### 7.1. táblázat: *Geo Share*, dőlésszög és jacking-emelkedés $h_{RC}$ függvényében ($m_{SM} = 210\text{ kg}$, $h_{SM} = 290\text{ mm}$, $T_F = 1.20\text{ m}$, $a_y = 1.7g$, $K_{\varphi,\text{tot}} = 850\text{ Nm/}^\circ$, $K_{\text{heave},F/R} = 65/75\text{ N/mm}$, $\Delta F_y / F_{y,\text{ax}} = 0.50$)

| $h_{RC}$ [mm] | Anti-Roll % ($h_{RC}/h_{SM}$) | *Geo Share* [%] | $M_{\text{roll}}$ [Nm] | $\varphi$ [$^\circ$] | $F_{\text{jack},F}$ [N] | $\Delta h_{\text{jack},F}$ [mm] | $\Delta h_{\text{jack},R}$ [mm] | Mérnöki zóna |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| $-30$ | $-10.3\%$ | $2.5\%$ | $1120.7$ | $1.32^\circ$ | $-42.0$ | $-0.65$ | $-0.62$ | Túl alacsony: nagy dőléskar, túlméretezett ARB-igény |
| $0$ | $0.0\%$ | $11.6\%$ | $1015.6$ | $1.19^\circ$ | $0.0$ | $0.00$ | $0.00$ | Zéró jacking, de alacsony azonnali válasz |
| **$+20$** | **$+6.9\%$** | **$17.7\%$** | **$945.6$** | **$1.11^\circ$** | **$+28.0$** | **$+0.43$** | **$+0.41$** | **Optimális első FS ablak ($15\text{–}35\text{ mm}$)** |
| **$+35$** | **$+12.1\%$** | **$22.3\%$** | **$893.1$** | **$1.05^\circ$** | **$+49.0$** | **$+0.75$** | **$+0.72$** | **Optimális első/hátsó átmenet** |
| **$+50$** | **$+17.2\%$** | **$26.9\%$** | **$840.5$** | **$0.99^\circ$** | **$+70.0$** | **$+1.08$** | **$+1.03$** | **Optimális hátsó FS ablak ($40\text{–}65\text{ mm}$)** |
| $+80$ | $+27.6\%$ | $36.0\%$ | $735.5$ | $0.87^\circ$ | $+112.1$ | $+1.72$ | $+1.65$ | Felső határ: nő a jacking és a track scrub |
| $+120$ | $+41.4\%$ | $48.2\%$ | $595.4$ | $0.70^\circ$ | $+168.1$ | $+2.59$ | $+2.47$ | **Veszélyes zóna:** túlzott jacking, belső kerék elemelés |

*(Megjegyzés: Mitchell, 2006, p. 9 alapján az $h_{RC}/h_{SM}$ **anti-roll százalék** dimenziótlan mutatója közvetlenül skálázható különböző súlypontmagasságú járművek között; FS versenyautón a tipikus optimális tartomány elöl $5\text{–}12\%$, hátul $14\text{–}22\%$.)*

![V2-7.1. ábra](../figures/fig_v2_7_1.png)

**V2-7.1. ábra:** A *Roll Center* magasság ($h_{RC}$) kompromisszuma: a geometriai súlyátvitel arány (*Geo Share*) és a karosszéria-dőlésszög ($\varphi$) csökkenése, illetve a *jacking*-emelkedés ($\Delta z_{\text{jack}}$) növekedése 1,8 g oldalgyorsulásnál, kijelölve a 20–45 mm-es FS optimális sávot.

---

### 7.1.2 A roll-tengely dőlésszöge ($\theta_{RA}$) és az FVSA–camber–RC kinematikai csatolás

**Miért előnyös az enyhén előre lejtő roll-tengely ($h_{RC,R} > h_{RC,F}$, $\theta_{RA} \approx 0.5^\circ\text{–}1.8^\circ$)?**
Egy reprezentatív FS konfigurációnál ($h_{RC,F} = 25\text{ mm}$, $h_{RC,R} = 55\text{ mm}$, $L = 1.55\text{ m}$) a roll-tengely dőlésszöge $\theta_{RA} = \arctan\!\left(\frac{h_{RC,R} - h_{RC,F}}{L}\right) = \mathbf{1.11^\circ}$ (előre lejtő), a súlypont alatti magassága $h_{RA} = h_{RC,F} + (h_{RC,R} - h_{RC,F})\frac{a}{L} = \mathbf{40.6\text{ mm}}$ (fontos: Guiggiani, 2014, Ch. 3.8.9, p. 78 igazolja, hogy a billentőnyomaték erőkarja pontosan a *függőleges* $h_{SM} - h_{RA}$ távolság, nem a roll-tengelyre bocsátott merőleges!). Ennek három előnye van:
1. **Stabilabb első aero-platform:** Az alacsonyabb $h_{RC,F}$ elöl minimális jacking-emelkedést ($\Delta h_{\text{jack},F} = +0.54\text{ mm}$) eredményez, így a talajhatásra legérzékenyebb első szárny magassága kanyarban állandó marad.
2. **Kisebb hátsó roll-kar és kisebb hátsó ARB-igény:** A magasabb $h_{RC,R}$ csökkenti a hátsó elasztikus nyomatékot, így hátul puhább ARB (kisebb egykerekes *warp* merevség és jobb kanyarkijárati belső-kerék trakció!) elegendő a cél-TLLTD eléréséhez.
3. **Felső korlát:** Ha $h_{RC,R} > 70\text{–}80\text{ mm}$ ($\theta_{RA} > 2^\circ$), a hátsó jacking ($\Delta h_{\text{jack},R} > 1.5\text{–}2.0\text{ mm}$) és a túlzott hátsó geometriai terhelésátadás hirtelen **kanyarközépi túlkormányozottságot (*jacking oversteer*)** vált ki.

**Az FVSA, camber-visszanyerés és $h_{RC}$ kinematikai csatolása DAA-ban:** Az I. kötet 9.3.1. alfejezete alapján $\frac{\partial\gamma}{\partial z_w} = -\frac{1}{\text{FVSA}_y}$ és a roll-kompenzáció $R_{\text{comp}} = \frac{T/2}{\text{FVSA}_y}$. Rögzített $h_{RC}$ mellett az FVIC magassága **kényszerítetten** $z_{\text{FVIC}} = h_{RC}\frac{\text{FVSA}_y}{T/2}$ (miközben a nyomtáv-csúszás $\frac{\partial(T/2)}{\partial z_w} = \frac{z_{\text{FVIC}}}{\text{FVSA}_y} = \frac{h_{RC}}{T/2}$ kizárólag $h_{RC}$-től függ!). Hagyományos DAA-ban a szűk 10" felni rögzíti a gömbfejek függőleges távolságát ($\Delta Z_{UBJ\text{–}LBJ}$), így rövid $\text{FVSA}_y$ ($800\text{–}1200\text{ mm}$, $50\text{–}75\%$ roll-kompenzáció) eléréséhez erősen összetartó, rövid felső lengőkar szükséges — ez viszont **meredeken növeli az RC-migráció sebességét** berugózáskor és dőléskor!

---

## 7.2 Oldalirányú és függőleges RC-migráció kezelése (DAA vs. 5-linkes Multilink)

### 7.2.1 Függőleges RC-migráció ($k_{RC}$) és a *Force Application Point* (FAP) stabilitási feltétele

Egy szimmetrikus autó **azonnal aszimmetrikussá válik, amint a karosszéria megdől** (Mitchell, 2006, SAE 2006-01-3617, p. 7; Mitchell, 2007, pp. 3–5). Mitchell két alapvető felismerése átírja a hagyományos RC-optimalizálást:

1. **A *Force Application Point* (FAP) és a $k_{RC} \approx 1$ elv:** Dőlés és *aero squat* alatt a hagyományos kinematikai Roll Center (KRC) erősen vándorol oldalirányban — sőt ha az egyik oldal IC-je a talaj alá, a másik fölé kerül, a KRC a nyomtávon kívülre ugrik (*Myth #1–#2*, Mitchell, 2007, p. 5). A valódi fizikai nyomatékegyensúlyt azonban a két oldal független **erőalkalmazási pontja (*Force Application Point*, FAP)** — a kontaktfolt–IC egyenes és a súlypont alatti függőleges sík metszéspontja — határozza meg! A karosszéria akkor „veszi fel stabilan a kanyart” (*takes a set*), ha az FAP–CG erőkar **állandó marad** a kerékút mentén, vagyis a talajhoz képest:
   $$k_{RC,i} = \frac{d h_{\text{FAP},i}}{d h_{\text{chassis},i}} \approx 1.0 \quad \Longleftrightarrow \quad h_{SM} - h_{\text{FAP},i} = \text{konst.}$$
   Számszerű ellenőrzésünk szerint $12\text{ mm}$-es *aero squat* alatt egy rosszul hangolt, nagy migrációjú első futóműnél ($k_{RC,F} = 2.8$) a dinamikus RC $25\text{ mm}$-ről **$-8.6\text{ mm}$-re** (talaj alá!) zuhan, ami $-47.1\text{ N}$ geometriai terhelésátadás-veszteséget és kiszámíthatatlan, sebességfüggő $\text{TLLTD}$-sodródást okoz — míg $k_{RC,F} \approx 1.0$ esetén a RC csak a karosszériával együtt mozog ($+13.0\text{ mm}$, $h_{SM} - h_{RC} = \text{konst.}$)!
2. **A 5. rúd (tie-rod) és a *Force-Based RC* (FBRC) egyezése:** Mitchell (2006, SAE 2006-01-3617, pp. 5–7) bizonyította, hogy az FBRC és a KRC közötti eltérést a kormányösszekötő rúd (*tie-rod*) erőátvétele okozza (amely a caster trail és a kormánykar arányában jelentős oldalerőt vesz fel). Ha a tie-rod meghosszabbítása az 3D pillanatnyi tengelyre (*Instant Center Axis*) mutat — azaz minimalizáljuk a *bump steert* —, akkor **$\text{FBRC} \approx \text{KRC}$** néhány tizedmilliméteren belül!

### 7.2.2 Oldalirányú RC-migráció ($\Delta y_{RC}(\varphi)$) és az 5-linkes Multilink zéró-jacking képessége

Bár maga a KRC oldalirányú koordinátája nem közvetlen billentő-erőkar (Mitchell, 2007, Myth #3), a nagy oldalirányú KRC-vándorlás ($|\Delta y_{RC}| > 50\text{–}80\text{ mm}$ $\varphi = 1.5^\circ$-nál) annak a tünete, hogy a külső és belső oldal FAP-magasságai ($h_{\text{FAP,out}} \neq h_{\text{FAP,in}}$) erősen szétválnak, ami bal/jobb oldali kanyarodási aszimmetriához és nemlineáris jacking-ugráshoz vezet.

**Hogyan tágítja az 5-linkes Multilink (ML) a Pareto-teret a DAA-hoz képest?**
- **Zéró-jacking IC-migráció (Lamers, 2008, Ch. 4.5 & 5.5, pp. 50, 64–66):** Míg DAA-ban a 4 belső csomópont csak szűk tartományban képes egyszerre hangolni $\text{FVSA}$-t, $h_{RC}$-t és $k_{RC}$-t, az 5-linkes ML 30 független koordinátája (3. fejezet) lehetővé teszi az **IC-pálya tudatos formálását**: a külső kerék berugózáskor enyhén *negatív* anti-roll százalékba (talaj alatti IC), a belső kerék kirugózáskor enyhén *pozitív* tartományba vándorol, így a nemlineáris külső és belső gumierők eredő jacking-komponense **kioltja egymást**! Lamers dinamikai validációja igazolta, hogy ezzel a hátsó tengely kanyarodási magasságváltozása **$< 0.5\text{ mm}$**, a teljes jármű CG-magasságváltozása pedig **$< 1.6\text{ mm}$** maradt csúcs-$a_y$-nál!
- **3D térbeli csavartengely és kormányzási aszimmetria (George & Ray, 2018, Ch. 6–7, pp. 39–45):** 5-linkes ML esetén a hagyományos 2D síkbeli RC-számítás hibás; kötelező a **Screw Axis Offset** (I. kötet 9.3.2.) vagy az 5-rudas Jakobi alkalmazása, ÉS ellenőrizni kell a **kormányzott állapotú** ($\delta \neq 0$) RC/FAP-pályát is, mert térbeli ML-ben a kormányzás jelentős aszimmetriát visz a karosszéria pillanatnyi csavartengelyébe!

![V2-7.2. ábra](../figures/fig_v2_7_2.png)

**V2-7.2. ábra:** Kétdimenziós *Roll Center* migrációs pályák $\varphi \in [-2,5^\circ; +2,5^\circ]$ dőlés alatt, valamint a $h_{RC}(z_w)$ magasság süllyedése szimmetrikus berugózás (aero leszorítás és fékezés) során konvencionális DAA, optimalizált DAA és zéró-jacking 5-lengőkaros Multilink topológiákra.

---

## 7.3 Teljes optimalizálási módszertan: RC-pálya és roll-tengely

### 7.3.1 Explicit matematikai optimalizálási feladat

- **Döntési változók:**
  - *Konceptuális (cél-tér) szint:* $\mathbf{x}_{\text{dyn}} = [h_{RC,F0},\; h_{RC,R0},\; k_{RC,F},\; k_{RC,R},\; \text{FVSA}_{F},\; \text{FVSA}_{R}]^T$.
  - *Kinematikai (hardpoint) szint:* az inboard bekötési koordináták (DAA: 12 szabad koordináta/tengely; 5-linkes ML: 15 inboard + 15 outboard koordináta/tengely, csomagolási dobozkorlátokon belül; Lamers, 2008, Ch. 4.6, pp. 53–55).

- **Többállapotú ($z_w \times \varphi \times \delta$) célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{RC}}(\mathbf{x}) = \sum_{k \in \mathcal{S}_{\text{kin}}} \alpha_k \left[ w_\gamma \left(\gamma_{\text{out},k}(\mathbf{x}) - \gamma_{\text{opt}}\right)^2 + w_{\text{jack}} \left(\frac{\Delta h_{\text{jack},k}(\mathbf{x})}{h_{\text{jack,ref}}}\right)^2 + w_{\text{mig}} \left(\frac{h_{\text{FAP},k}(\mathbf{x}) - h_{\text{FAP},0} - \Delta z_{\text{ch},k}}{h_{\text{mig,ref}}}\right)^2 + w_{\text{lat}} \left(\frac{\Delta y_{RC,k}(\mathbf{x})}{y_{\text{ref}}}\right)^2 \right]$$
  ahol $\mathcal{S}_{\text{kin}}$ a kritikus kinematikai üzemállapotok rácsa (állandósult Skidpad $\varphi = 1.1^\circ, \delta = 15^\circ$; nagysebességű aero-sweeper $z_{\text{aero}} = -12\text{ mm}, \varphi = 1.0^\circ$; kemény fékezés $z_{\text{brk}} = -15\text{ mm}, \delta = 0^\circ$). Aero-FS autón tipikus súlyok: $w_\gamma = 0.35$, $w_{\text{jack}} = 0.25$, $w_{\text{mig}} = 0.25$, $w_{\text{lat}} = 0.15$.

- **Fizikai és kinematikai kényszerek:**
  1. **Jacking-korlát:** $|\Delta h_{\text{jack},F}| \le 1.5\text{ mm}$ (első aero-stabilitás), $|\Delta h_{\text{jack},R}| \le 2.5\text{ mm}$ csúcs-$a_y$-nál.
  2. **FAP és RC-migráció korlát:** $k_{RC,i} \in [0.8,\; 1.5]$ (FAP–CG erőkar stabilitása), $|\Delta y_{RC,i}(\varphi_{\max})| \le 35\text{–}50\text{ mm}$.
  3. **Roll-tengely dőlés:** $h_{RC,F0} \in [15,\; 35]\text{ mm}$, $h_{RC,R0} \in [40,\; 65]\text{ mm}$, $\theta_{RA} \in [0.5^\circ,\; 1.8^\circ]$ (előre lejtő).
  4. **FBRC–KRC konzisztencia és bump-steer:** $|\text{FBRC}_i - \text{KRC}_i| \le 2.0\text{ mm}$ (tie-rod a 3D IC-tengelyre irányítva; Mitchell, 2006) és $|\partial\delta_{\text{toe}}/\partial z_w| \le 0.015^\circ/\text{mm}$.
  5. **Szerkezeti és csomagolási korlátok:** váz/monocoque bekötési doboz, lengőkar-hossz arány ($L_{\text{upper}} / L_{\text{lower}} \in [0.65, 0.85]$), gömbfej-szögkitérés és 3D ütközésmentesség teljes $z_w \times \delta$ tartományon (Rouelle, 2015, Slide 24; Lamers, 2008, p. 55).

---

### 7.3.2 Alternatív célérték-alapú tervezés és kritikus összehasonlítás

A klasszikus *outside-in* célérték-módszer (Rouelle, 2015, Step 5, Slides 24–30) statikus értékekből szerkeszt: rögzíti az outboard gömbfejeket $\to$ kiválasztja $\text{FVSA}_y$-t a célzott camber-nyereségből ($d\gamma/dz_w \approx -0.035\dots -0.055^\circ/\text{mm}$) $\to$ beállítja $h_{RC,F0} \approx 25\text{ mm}$ és $h_{RC,R0} \approx 50\text{ mm}$ értékeket $\to$ megkapja az inboard síkokat.

- **Konvergencia:** Merev aero-platformú, kis rugóutú ($\Delta z_w \le \pm 15\text{ mm}$, $\varphi \le 0.8^\circ$) DAA autónál a statikus célérték-szerkesztés jól közelíti a numerikus optimumot, mert a kis elmozdulásokon a migráció ($k_{RC}, \Delta y_{RC}$) másodrendű marad.
- **Divergencia:** Nagyobb rugóút, erőteljes *aero squat* ($12\text{–}18\text{ mm}$), 3D anti-dive/anti-squat dőlés vagy **5-linkes Multilink** esetén a statikus szerkesztés csődöt mond: a statikusan ideális $h_{RC,0}$ dinamikus berugózásban a talaj alá zuhanhat ($k_{RC} > 2.5$), vagy nagy kormányzási szögben erős aszimmetriát mutat (George & Ray, 2018). A többállapotú numerikus optimalizálás (pl. *Pattern Search*, Lamers, 2008, p. 54) ezzel szemben a **teljes működési tartományon** simítja ki az FAP-pályát és minimalizálja a nettó jackinget.

---

### 7.3.3 Lépésről lépésre alkalmazható mérnöki döntési munkafolyamat

1. **Outboard burkoló és cél-camber rögzítése:** Rögzítsük a kerékoldali bekötéseket (felni, fék, agymotor) és a gumiabroncs által igényelt dinamikus camber-tartományt ($\gamma_{\text{opt}}$).
2. **Statikus $(h_{RC,F0}, h_{RC,R0}, \theta_{RA})$ és *Geo Share* kijelölése:** A 7.1. táblázat alapján válasszuk ki a kiinduló ablakot ($h_{RC,F0} \in [15, 35]\text{ mm}$, $h_{RC,R0} \in [40, 65]\text{ mm}$, $\theta_{RA} \approx 0.8^\circ\text{–}1.5^\circ$), ellenőrizve a 6. fejezet $K_{\text{heave}}$ értékeivel a jacking-emelkedést ($\Delta h_{\text{jack}} \le 1.5\text{–}2.5\text{ mm}$).
3. **Topológia-specifikus 3D kinematikai optimalizálás:**
   - *DAA esetén:* Optimalizáljuk a 4 inboard pontot a $(\text{FVSA}, k_{RC} \approx 1.0\text{–}1.3, |\Delta y_{RC}| \le 40\text{ mm})$ Pareto-kompromisszumra; ha a camber-igény túl nagy $k_{RC}$-t kényszerít ki, növeljük a castert ($\tau$) a kormányzási camber-nyereséghez!
   - *5-linkes ML esetén:* Optimalizáljuk a 30 koordinátát *Pattern Search* algoritmussal zéró-jacking IC-migrációra (Lamers, 2008) és *Screw Axis Offset* ellenőrzéssel (George & Ray, 2018).
4. **Tie-rod és FBRC-verifikáció:** Igazítsuk a kormányösszekötő rudat a 3D IC-tengelyhez (bump steer $\to 0$), és ellenőrizzük, hogy $|\text{FBRC} - \text{KRC}| \le 2\text{ mm}$ teljesüljön kormányzott állapotban ($\delta \le 20^\circ$) is.
5. **Dinamikai visszacsatolás:** A valós, nemlineáris $h_{\text{FAP},i}(z_w, \varphi, \delta)$ görbéket csatoljuk vissza a 8. fejezet ARB/heave optimalizálójába a dinamikus $\text{TLLTD}$ pontosításához!

---

### 7.3.4 Paraméter-érzékenységi, topológia-összehasonlító és hibamód-mátrix

#### 7.2. táblázat: Roll Center paraméterek és DAA vs. 5-linkes Multilink topológia összehasonlító és hibamód-mátrixa

| Paraméter / Topológia | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatások / Tipikus FS hibamód |
|---|---|---|---|
| **Túl magas $h_{RC}$ ($> 80\text{ mm}$)** | Nagy *Geo Share*, éles tranziens válasz, kisebb $\varphi$ és kisebb ARB-igény | Nagy jacking-erő ($\Delta h_{\text{jack}} \uparrow$), nagyobb *track scrub* | **Kanyarodási *jacking oversteer*:** hátsó megemelkedés, belső kerék elemelés, diffúzor-szívás elvesztése |
| **Föld alatti $h_{RC}$ ($< 0\text{ mm}$)** | Negatív jacking (kanyarban lefelé húzza a vázat — aero-előny lehet!) | Megnő a dőlési erőkar ($h_{SM} - h_{RC} \uparrow$), lassabb tranziens válasz | Túlméretezett ARB-igény $\to$ rossz egykerekes *warp* tapadás és nagyobb $K_{\text{ch}}$ követelmény |
| **Nagy függőleges migráció ($k_{RC} > 2.0$)** | Gyakran rövid felső lengőkar és nagy camber-nyereség mellékterméke | *Aero squat* és fékezés alatt $h_{RC}$ a talaj alá zuhan | **Sebességfüggő TLLTD-drift:** lassú kanyarban semleges autó nagy sebességnél hirtelen egyensúlyt vált |
| **Double A-Arm (DAA)** | Egyszerű, robusztus 3D kinematika; kis tömeg; könnyű setup-ismételhetőség | $\text{FVSA}$, $h_{RC}$ és $k_{RC}$ erősen csatoltak a 4 inboard pont miatt | Szűk 10" felniben a magas camber-cél agresszív $k_{RC}$-t és $\Delta y_{RC}$-t kényszeríthet ki |
| **5-linkes Multilink (ML)** | Szétcsatolja a camber-nyereséget és az IC-migrációt; **zéró-jacking** elérhető (Lamers, 2008) | 30 DOF numerikus szintézist igényel; érzékeny a kormányzási csavartengely-aszimmetriára | 2D RC-módszer hibás! Kötelező a 3D *Screw Axis Offset* / FBRC ellenőrzés (George & Ray, 2018) |

*(Megjegyzés a lengéscsillapító-elrendezésekkel való csatolásról: magas $h_{RC}$ csökkenti az elasztikus roll-szöget $\varphi$, így csökken a sarki damperek roll-dugattyúsebessége — ami alacsony $MR$ mellett rontja a kis sebességű roll-csillapítás felbontását, hacsak nem 3-elemes vagy szétválasztott roll-dampert alkalmazunk; lásd 9. fejezet.)*

---

### Hivatkozott források (7. fejezet)

- **George, S. & Ray, A. (2018):** *Spatial Multi-Link Suspension Analysis using Instantaneous Screw Theory*, Master's Thesis, Chalmers University of Technology — Ch. 6–7 (*Screw Axis Offset Method & Steering Effect on Chassis Screw Axis*, pp. 39–45).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 3.8.8–3.8.11 (*No-Roll Centers, No-Roll Axis & Suspension Jacking*, Eqs. 3.101–3.107, pp. 75–79).
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Robert Bentley — Ch. 6 (*Ground Effect & Ride Height Sensitivity*, Fig. 6-32, p. 202).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology — Ch. 4.5–4.6 & Ch. 5.5 (*Numerical Optimization & Zero-Jacking via IC Migration*, pp. 50–55, 64–66).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 17.4–17.5 (*Suspension Geometry, Vertical–Lateral Force Coupling & Front Packaging*, pp. 620–625).
- **Mitchell, W. C. (2006):** *Force-Based Roll Centers and an Improved Kinematic Roll Center* (SAE Technical Paper 2006-01-3617), SAE International — pp. 1–11.
- **Mitchell, W. C. (2007):** *Roll Center — Myths and Reality*, Wm. C. Mitchell Software — pp. 1–6 (*Force Application Point & Roll Center Myths*).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / FS Symposium Győr — Step 5 (*Inboard Pickup Points & 3D Roll/Pitch Axes*, Slides 24–36).
