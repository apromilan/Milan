# 3. fejezet: Futómű-topológia hatása az optimalizálási térre — Double A-Arm vs. 5-linkes Multilink és variánsai
*(Impact of Suspension Topology on the Optimization Space: Double A-Arm vs. 5-Link Multilink & Variants)*

> **Folytonosság az I. kötettel:** Az I. kötet **9.1–9.3. alfejezeteiben** már levezettük a Grübler–Kutzbach szabadságfok-analízist, az $5\times 6$-os kényszer-Jakobi mátrixot ($\mathbf{J}\boldsymbol{\xi} = \mathbf{0}$), a csapgeometriai alapdefiníciókat (KPI, Caster, Scrub, Trail, Ackermann), valamint a 3D Roll Center (3-síkos / *Screw Axis Offset* / Force-Based RC) számítási eljárásait. Ezeket nem ismételjük meg; jelen fejezet azt vizsgálja meg első elvekből, hogy **a rudazat-topológia megválasztása hogyan alakítja át magát a megvalósítható optimalizálási teret, az elasztokinematikai rugalmassági keretet (*Compliance Budget*), a 10"-os felni-csomagolást és a Formula Student köridő-potenciált**.

---

## 3.1 Pálya- és kanyartipológiai motiváció: Mikor válik a topológia szűk keresztmetszetté?

A legtöbb Formula Student pályán (Skidpad, Autocross, Endurance) a futómű-topológia közvetlenül három kritikus dinamikus szituációban határozza meg a maximálisan kinyerhető tapadást:
1. **Szűk, nagy kormányzási szögű hajtűkanyarok ($\delta = 18\text{–}28^\circ$, Skidpad & Autocross):** Ha a kerékagyban agymotor és bolygómű (4WD) foglal helyet, a fizikai gömbfejes Double A-Arm (DAA) felső gömbfeje kénytelen befelé csúszni, ami magas királycsapszeg-dőlésre ($\text{KPI} \ge 11^\circ$) kényszeríti a futóművet (Rensen, 2019, Ch. 7.1, p. 59). Ez nagy bekormányzásnál elveszi a külső kerék negatív camber-nyereségét ($\Delta\gamma_{\text{out}} = -\tau\sin\delta + \sigma(1-\cos\delta)$), növeli a belső kerék pozitív dőlését és a kormányzási jackinget.
2. **Kombinált fékezés és bekormányzás (*Trail-Braking*, $a_x = -1.6\text{–}1.8g$, $a_y = 1.0\text{–}1.5g$):** A fék- és oldalerők a rudazat rugalmasságán és a gömbfej-holtjátékon (*free-play*) keresztül akaratlan kerékösszetartás-változást (*compliance toe steer*) idéznek elő — ami kanyarbejáraton instabilitást vagy bizonytalan kormányvisszajelzést okoz.
3. **Egyenetlen aszfalt és nagysebességű aero-kanyarok (ISO C, $v = 20\text{–}28\text{ m/s}$):** A rugózatlan tömeg ($m_{NSM}$) minden extra grammja rontja $\sigma_{F_z}$-t (1. fejezet) és növeli $I_{zz}$-t (I. kötet 1.2.4); ugyanakkor az aero-süllyedés közbeni zéró *bump steer* és zéró *jacking* (RC-migráció kontrollja) döntő az aero-egyensúly stabilitásához.

---

## 3.2 Kinematikai és optimalizálási szabadságfokok: DAA vs. 4-link vs. 5-linkes Multilink

### 3.2.1 A tervezési tér dimenziója és a paraméterek szétcsatolása

Egy független, kormányzott első kerékfelfüggesztés térbeli mozgását 5 független rúd (4 vezetőrúd + 1 kormányösszekötő rúd) korlátozza 1 szabadságfokra (heave) rögzített kormánymű mellett (Simionescu & Beale, 2002; Rensen, 2019, Ch. 3.3). A topológia azt szabja meg, hogy a 4 vezetőrúd külső (kerékagyi) gömbfejei közös pontban egyesülnek-e vagy szétválnak:

- **Double A-Arm (DAA / SLA):** A felső két rúd közös felső gömbfejben ($\mathbf{P}_{\text{UBJ}}$), az alsó kettő közös alsó gömbfejben ($\mathbf{P}_{\text{LBJ}}$) találkozik. A kormányzási tengely **fizikai, a kerékagyhoz rögzített egyenes** ($\mathbf{d} = \mathbf{P}_{\text{UBJ}} - \mathbf{P}_{\text{LBJ}}$). Egy sarok geometriáját 6 független 3D pont ($18$ koordináta: 4 vázoldali + 2 külső gömbfej, plusz a 2 tie-rod pont $\to$ összesen $24$ koordináta, szimmetriával) írja le.
- **4-linkes hibrid (osztott alsó vagy felső lengőkar — *Dual-Joint / DGP*):** Az egyik A-kar megmarad fizikai gömbfejjel, míg a másik (jellemzően az alsó, a fék/agymotor miatt) két független rúdra válik szét (Kádár, Varga & Kőfalusi, 2014, 5.3.6.1. fej., pp. 154–155; Rensen, 2019, p. 12). Az alsó forgáspont virtuálissá válik (a két rúd hatásvonalának metszéspontja), így csökkenthető a KPI és a scrub radius.
- **5-linkes Multilink (5S–5S):** Mind a felső, mind az alsó A-kar két-két önálló, két végén gömbcsuklós rúdra bomlik. A 10 független gömbfej-középpont **$30$ független optimalizálási változót** biztosít (Simionescu & Beale, 2002, Eq. 1). A kormányzási tengely **virtuális pillanatnyi csavartengely (*Instantaneous Screw Axis — ISA*)**, amelyet a felső és alsó rúdpárok térbeli metszéspontjai, pontosabban a 4-rudas Jakobi-mátrix 2D nulltere definiál (Lee & Ahn, 1993; Heo, Lee & Lee, 2009).

**Mit old fel a 5-linkes Multilink az optimalizálási térben?**
1. **KPI és Scrub Radius felszabadítása a 10"-os agymotoros felniben:** Fizikai gömbfejekkel a DAA-nál a csapszegtengely nem metszheti át az agymotort vagy a féktárcsát. A 5-linkes ML virtuális ISA-ja azonban **áthaladhat magán az agymotoron vagy a kerékagy közepén is**, mivel ott nincs fizikai gömbfej! Kvantitatív MATLAB-verifikációnk (10"-os felni, $R_w = 228\text{ mm}$, $z_{\text{LBJ}} = 140\text{ mm}$, $z_{\text{UBJ}} = 315\text{ mm}$, $\tau = 6^\circ$) és Rensen (2019, Ch. 7.1, p. 59) eredményei egybehangzóan mutatják:
   - *2WD DAA (motor nélkül):* $\Delta y_{\text{UBJ}} = 35\text{ mm}, \Delta y_{\text{LBJ}} = 18\text{ mm} \implies \text{KPI} = 5.55^\circ$, $r_s = 4.4\text{ mm}$, külső kerék kormányzási camber-nyeresége $\delta = 20^\circ$-nál: $-1.72^\circ$.
   - *4WD DAA (szűk agymotor-csomagolás):* $\Delta y_{\text{UBJ}} = 68\text{ mm}, \Delta y_{\text{LBJ}} = 32\text{ mm} \implies \mathbf{\text{KPI} = 11.62^\circ}$ (Rensen URE13 esetén $\ge 11^\circ$), a külső kerék camber-nyeresége $-1.35^\circ$-ra romlik, a belső kerék $+2.75^\circ$ pozitív dőlést kap!
   - *4WD 5-linkes Multilink (virtuális ISA):* a virtuális felső/alsó csomópontok kijjebb vetíthetők ($\Delta y_{\text{virt,U}} = 40\text{ mm}, \Delta y_{\text{virt,L}} = 18\text{ mm}$), így $\mathbf{\text{KPI} = 7.17^\circ}$ (Rensen 2019-nél $5.9^\circ$), és a külső kerék camber-nyeresége $-1.62^\circ$-ra javul!
2. **Paraméterek független szétcsatolása:** DAA-ban a felső/alsó gömbfejek rögzítik egyszerre a KPI-t, a Castert, a Scrub Radiust és a Mechanical Trailt; a vázoldali 4 pont pedig erősen csatolja a camber-nyereséget ($\text{FVSA}$), a Roll Center magasságát ($h_{RC}$) és az Anti-Dive/Anti-Squat-ot ($\text{SVSA}$). Az 5-linkes ML további 6 külső koordinátája lehetővé teszi az **IC-migráció és az ISA-vándorlás külön-külön formálását**: pl. zéró jacking kanyarodásban (Lamers, 2008, Ch. 6.1, p. 79), degresszív kormányzási camber-görbe nagy $\delta$-nál, és célzott scrub-migráció a fékezési kormány-visszajelzéshez.
3. **A vándorló ISA rejtett kockázata:** Mivel 5-linkes ML-nél az ISA kormányzás közben elmozdul a térben (*kingpin axis surface*; Heo et al., 2009), a kerékterhelés-erőkar ($p = r_s \tan\tau + t_m \tan\sigma$; Rensen, 2019, Eq. 3.1) és a mechanikai utánfutás ($t_m$) a kormányszög függvényében változik. Nem megfelelő optimalizálás esetén nagy bekormányzásnál a kormánynyomaték **csökkenhet vagy előjelet válthat** (*over-centering*; Lamers, 2008, Ch. 6.1, p. 80; Rensen, 2019, Fig. 6.12b)!

---

## 3.3 Elasztokinematika, rugalmassági keret (*Compliance Budget*) és terhelési útvonalak

### 3.3.1 A 6×6 elasztokinematikai rugalmassági mátrix első elvekből

Tételezzük fel, hogy a kerékagyat 5 vezetőrúd és (rögzített berugózásnál) 1 pushrod/pullrod ($i = 1, \dots, 6$) támasztja meg, mindegyik $\mathbf{u}_i$ egységvektor irányában, $\mathbf{r}_i = \mathbf{P}_{\text{out},i} - \mathbf{P}_{WC}$ erőkarral és $k_i$ eredő tengelyirányú merevséggel (rúd + 2 gömbfej + bekötési fül soros eredője: $k_i^{-1} = L_i/(E_i A_i) + 2 k_{\text{bearing}}^{-1} + k_{\text{mount}}^{-1}$). A $6\times 6$-os csavar-Jakobi mátrix sorai $\mathbf{J}_i = [\mathbf{u}_i^T,\; (\mathbf{r}_i \times \mathbf{u}_i)^T]$. A kerékagyra ható $\mathbf{W} = [\mathbf{F}^T,\; \mathbf{M}^T]^T$ erőtér alatt a kis elmozdulás- és szögelfordulás-vektor ($\mathbf{q} = [\Delta x, \Delta y, \Delta z, \Delta\gamma, \Delta\theta_w, \Delta\delta_{\text{toe}}]^T$):

$$\mathbf{K}_{\text{susp}} = \mathbf{J}^T \operatorname{diag}(k_1, \dots, k_6)\, \mathbf{J}, \qquad \mathbf{q} = \mathbf{C}_{\text{susp}}\, \mathbf{W} = \mathbf{K}_{\text{susp}}^{-1}\, \mathbf{W}$$

Ez az egyenlet alapvető mérnöki igazságot tár fel:
- **Egy nem optimalizált 5-linkes Multilink ROSSZABB elasztokinematikát adhat, mint egy DAA!** Saját MATLAB-ellenőrzésünkben ($k_{\text{rod}} = 14\text{ kN/mm}$, $F_x = -2500\text{ N}$ fékezés, $F_y = 2500\text{ N}$ kanyarodás $t_p = 25\text{ mm}$-rel) egy pusztán külső pont-széthúzással létrehozott, nem optimalizált ML a kanyarodási *toe compliance*-t ugyan $6.7\times$-esére csökkentette ($-0.020^\circ \to -0.003^\circ$), de a fékezési *toe compliance* $+0.041^\circ$-ról $-0.239^\circ$-ra romlott!
- **Egy elasztokinematikailag optimalizált 5-linkes Multilink viszont drasztikusan felülmúlja a DAA-t** mind rugalmasságban, mind gömbfej-holtjáték (*free-play*) érzékenységben! Rensen (2019, Table 6.4 & Ch. 7.1, pp. 53, 59) az URE13 DAA és az optimalizált 5-linkes ML közvetlen összehasonlításában kimutatta:
  - *Első fékezési toe holtjáték:* $-1.38^\circ$ (DAA) $\longrightarrow$ **$+0.11^\circ$ (5-linkes ML)** (gyakorlatilag eliminálva!).
  - *Első bukkanói toe holtjáték:* $-1.43^\circ$ (DAA) $\longrightarrow$ **$-0.89^\circ$ (5-linkes ML)** ($-38\%$).
  - *Hátsó toe holtjáték (bukkanó/kanyar/fék):* $\pm 0.26^\circ$ (DAA) $\longrightarrow$ **$\approx 0.00\text{–}0.02^\circ$ (5-linkes ML)** (eliminálva!), miközben a hátsó camber-rugalmasság $35\%$-kal csökkent.
  - *Kompromisszum:* Az első tengelyen a toe-rugalmasság radikális csökkentése enyhén növelte az első camber-holtjátékot ($0.23^\circ \to 0.36^\circ$), ami azonban járműdinamikailag kedvező csere, mivel a **kerékösszetartás-hiba ($C_\alpha$) egy nagyságrenddel érzékenyebb a kerékdőlés-hibánál ($C_\gamma$)**.

### 3.3.2 Szerkezeti terhelési útvonalak, tömeg és gyártási tűrések

- **Hajlításmentes rudak vs. kerékagy-komplexitás:** Az 5-linkes ML minden rúdja (kivéve, ha a pushrod nem közvetlenül az uprightra, hanem egy lengőrúdra csatlakozik) két végén gömbcsuklós, tiszta húzott/nyomott rúd — nincsenek hegesztett A-kar csomópontok vagy hajlítónyomatékok (Lamers, 2008, p. 80; Rensen, 2019, p. 59). Cserébe a kerékagyon (*upright*) **5–6 különálló gömbfej-fül** szükséges, ami növeli a kerékagy tömegét ($\Delta m_{NSM} \approx +0.15\text{–}0.35\text{ kg/sarok}$) és megmunkálási bonyolultságát.
- **Tűrés- és kopásérzékenység:** Reimpell, Stoll & Betzler (2001, Ch. 1.2.6, p. 22) hangsúlyozzák az 5-linkes rendszerek fő gyakorlati hátrányait: nagyobb csukló- és csapágyszám ($10$ vs. $6$ gömbfej/sarok), **magasabb érzékenység a gömbfej-kopásra és a gyártási bekötési tűrésekre**, valamint a setup-állítás bonyolultsága (egyetlen rúd hosszának megváltoztatása egyszerre módosítja a cambert, a toe-t, az ISA-t és a bump steert; Lamers, 2008, p. 80!).

---

## 3.4 Matematikai optimalizálási megfogalmazás és célérték-alternatíva

### 3.4.1 Topológia-specifikus többcélú optimalizálási feladat

- **Döntési változók:**
  - *DAA:* $\mathbf{x}_{\text{DAA}} \in \mathbb{R}^{24}$ (4 vázoldali A-kar pont + 2 közös külső gömbfej + 2 tie-rod pont).
  - *5-linkes ML:* $\mathbf{x}_{\text{ML}} \in \mathbb{R}^{30}$ (5 vázoldali + 5 kerékagyi gömbfej koordinátái; Simionescu & Beale, 2002, Eq. 1).
- **Csatolt kinematikai + elasztokinematikai célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{topo}}(\mathbf{x}) = w_\gamma \sum_{j} \left(\gamma_j(\mathbf{x}) - \gamma_j^*\right)^2 + w_{\text{bs}} \sum_{j} \delta_{\text{toe},j}^2(\mathbf{x}) + w_{RC} \sum_{j} \left\|\mathbf{r}_{RC,j}(\mathbf{x}) - \mathbf{r}_{RC,j}^*\right\|^2 + w_{\text{comp}} \left(\Delta\delta_{\text{brk}}^2 + \Delta\delta_{\text{cor}}^2\right) + w_{\text{steer}} \sum_{k} \left(M_{\text{steer},k} - M_{\text{steer},k}^*\right)^2$$
  ahol $j$ a (heave $\times$ roll $\times$ steer) állapotrács pontjain fut végig, $\Delta\delta_{\text{brk}}, \Delta\delta_{\text{cor}}$ pedig a $\mathbf{C}_{\text{susp}} = (\mathbf{J}^T \mathbf{K}_{\text{link}} \mathbf{J})^{-1}$ mátrixból számított fékezési és kanyarodási *compliance toe steer* értékek.
- **Fizikai és csomagolási kényszerek:**
  1. *Agymotor- és belső felni-ütközés tiltása* a teljes $(z_w, \delta)$ mozgástartományban (Rensen, 2019, Eq. 4.33 & 4.35): $l_{mr} \ge (d_{\text{motor}} + d_{\text{rod}})/2$, ill. $l_{rr} \le (d_{\text{rim,in}} - d_{\text{rod}})/2$.
  2. *Gömbfej szögkitérés-korlát:* $\theta_{\text{misalign},i} \le \theta_{\max} - 3^\circ$.
  3. *Kormánynyomaték monotonitása:* $\partial M_{\text{steer}} / \partial a_y > 0$ minden $\delta \in [0, \delta_{\max}]$ esetén (az ISA-vándorlás miatti *over-centering* tiltása!).
  4. *Monocoque / térhálós váz bekötési dobozai* (Simionescu & Beale, 2002, Eq. 4–5).

### 3.4.2 Alternatív célérték-alapú tervezés és eltérésének oka

A célérték-alapú megközelítés (Rouelle, 2015, Step 2–8) rögzíti a statikus $(\sigma, \tau, r_s, t_m, \text{FVSA}, h_{RC}, \text{SVSA})$ értékeket és zárt síkbeli szerkesztéssel határozza meg a DAA bekötési pontokat.
- **Konvergencia:** 2WD vagy 13"-os felnis autónál, ahol a DAA gömbfejek kényelmesen elférnek, a célérték-alapú DAA-tervezés gyors és közel optimális megoldást ad.
- **Divergencia:** 5-linkes ML esetén a 2D síkbeli szerkesztés **matematikailag érvénytelen** (nincs fizikai csapszeg és nincs síkbeli A-kar; Heo et al., 2009; George & Ray, 2018), továbbá a 30D térben az elasztokinematikai mátrix $\mathbf{C}_{\text{susp}}$ csak közvetlen numerikus optimalizálással (pl. GPS/MADS; Lamers, 2008) és teljes 3D ütközésvizsgálattal hangolható.

---

## 3.5 Döntési és optimalizálási módszertan: DAA vs. 5-linkes Multilink Formula Studentben

### 3.1. táblázat: Double A-Arm vs. 4-Link Hibrid vs. 5-Linkes Multilink összehasonlító döntési mátrix

| Szempont | Double A-Arm (DAA / SLA) | 4-Link Hibrid (1 A-kar + 2 rúd + toe) | 5-Linkes Multilink (5S–5S) |
|---|---|---|---|
| **Optimalizálási szabadságfok (sarok)** | 18 (+6 tie-rod) | 21 (+6 tie-rod) | **30** (teljes térbeli függetlenség) |
| **Elérhető KPI 10" 4WD felniben** | $\ge 10\text{–}12^\circ$ (erősen korlátozott) | $7\text{–}9^\circ$ (alsó pont virtuális) | **$5\text{–}7^\circ$** (teljes virtuális ISA) |
| **Elasztokinematikai toe-kontroll** | Közepes (gömbfej-holtjáték közvetlen) | Jó | **Kiváló** (optimalizálva közel zéró; *nem optimalizálva rosszabb!*) |
| **Kormánynyomaték-állandóság** | **Kiváló** (fix fizikai csapszeg) | Jó | Mérsékelt (vándorló ISA $\to$ gondos optimalizálás kell!) |
| **Rugózatlan tömeg ($m_{NSM}$)** | **Legkisebb** (kompakt 2-füles upright) | Közepes ($+0.1\text{ kg/sarok}$) | Nagyobb ($+0.15\text{–}0.35\text{ kg/sarok}$, 5–6 fül, 10 csukló) |
| **Setup-ismételhetőség & pályahangolás** | **Kiváló** (camber/toe/caster jól szétválik) | Jó | **Nehéz** (csatolt rúd-hosszak, speciális jig/lézer kell) |
| **Fejlesztési és gyártási kockázat** | **Alacsony** | Közepes | **Magas** (tűrésérzékenység, csuklókopás, hosszabb CAD/MBS) |

### 3.5.1 Lépésről lépésre alkalmazható topológia-választási döntési protokoll

1. **1. kapu — Felni- és hajtáscsomagolási teszt (DAA megvalósíthatóság):** Helyezzük el a DAA fizikai gömbfejeit a valós felni, fék és (4WD esetén) agymotor/bolygómű 3D burkolójában. Számítsuk ki a minimálisan elérhető KPI-t és $r_s$-t:
   - Ha $\text{KPI}_{\min,\text{DAA}} \le 8^\circ$ és $|r_s| \le 15\text{ mm}$: **a DAA nyer** (kisebb $m_{NSM}$, jobb setup-ismételhetőség, kisebb kockázat; a Multilink nem hoz mérhető köridő-előnyt).
2. **2. kapu — 4WD agymotoros csomagolási szűkület:** Ha a 10"-os agymotor miatt $\text{KPI}_{\min,\text{DAA}} > 10^\circ$ vagy a felső/alsó gömbfej ütközik a féknyereggel/motorházzal, vizsgáljuk meg először a **4-linkes hibridet** (csak az alsó vagy felső A-kar felbontása — a nyereség ~60–70%-át adja feleannyi komplexitással!).
3. **3. kapu — Teljes 5-linkes Multilink megtérülési feltétele:** Csak akkor válasszunk 5-linkes ML-t, ha **mindhárom** feltétel teljesül: (a) a DAA csomagolási kompromisszuma $> 0.4^\circ$ külső camber-veszteséget vagy $> 0.3^\circ$ fékezési toe-hibát okoz; (b) a csapat rendelkezik 3D MBS + elasztokinematikai ($\mathbf{C}_{\text{susp}}$) optimalizáló eszközzel (GPS/MADS); és (c) biztosított a precíziós CNC-gyártás, alacsony holtjátékú csapágyazás és dokumentált setup-tudásátadás (emlékezzünk a TU/e URE tapasztalatára: tudásátadás hiányában a csapat 6 évre visszatért a DAA-hoz; Rensen, 2019, Table 2.1!).
4. **4. kapu — Tengelyenkénti aszimmetrikus topológia:** FS-ben teljesen racionális döntés elöl **4-link / 5-linkes ML**-t (a kormányzott 4WD csomagolás miatt), hátul viszont **Double A-Arm**-ot alkalmazni (ahol nincs kormányzási szögkitérés, így a DAA merevsége, egyszerűsége és alacsony $m_{NSM}$-je dominál).

![V2-3.1. ábra](../figures/fig_v2_3_1.png)

**V2-3.1. ábra:** Az elérhető (KPI, Scrub Radius) tervezési tér 10 hüvelykes 4WD agymotoros felniben, valamint a kormányzott kerékdőlés-változás ($\Delta\gamma(\delta)$) összevetése kettős keresztlengőkaros (DAA) és virtuális tengelycsapos 5-lengőkaros (Multilink) topológia esetén.

![V2-3.2. ábra](../figures/fig_v2_3_2.png)

**V2-3.2. ábra:** Oldalirányú és fékezési terhelés alatti elasztokinematikai kerékösszetartás- (*compliance toe*) és kerékdőlés-változás, valamint gömbfej-holtjáték érzékenység DAA és 5-lengőkaros Multilink futóművekben.

---

### Hivatkozott források (3. fejezet)

- **George, S. & Ray, S. (2018):** *Kinematic Analysis of Spatial Multi-Link Suspensions — Roll Center Calculation using the Screw Axis Offset Method*, Master's Thesis, Chalmers University of Technology.
- **Heo, J.-H., Lee, U.-K. & Lee, S.-H. (2009):** *Development of a method to compute the kingpin axis using screw axis theory based on suspension-parameter-measuring device data*, Proc. IMechE Part D, 223(4), pp. 519–532.
- **Kádár, L., Varga, F. & Kőfalusi, P. (2014):** *Közúti járműrendszerek szerkezettana*, TÁMOP-4.1.2.A — 5.3.6. fej. (*Duplacsuklós és többlengőrudas Multilink futóművek*, pp. 154–162).
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2.A — 2.3. fej. (*Elaszto-kinematika*, pp. 23–24).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), TU Eindhoven — Ch. 5–6 (pp. 60–81).
- **Lee, U.-K. & Ahn, B.-E. (1993):** *A Method to Analyze "The Imaginary Kingpin Axis" in Multi-Link Type Suspension Systems*, SAE Technical Paper SP-952.
- **Reimpell, J., Stoll, H. & Betzler, J. W. (2001):** *The Automotive Chassis: Engineering Principles* (2nd ed.), Butterworth-Heinemann — Ch. 1.2.2 & Ch. 1.2.6 (*Double Wishbone vs. Multi-link Suspension*, pp. 8–22).
- **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis (DC 2019.027), TU Eindhoven — Ch. 2–4, Ch. 6–7 (pp. 5–59).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / Formula Student Symposium Győr.
- **Simionescu, P. A. & Beale, D. (2002):** *Synthesis and analysis of the five-link rear suspension system used in automobiles*, Mechanism and Machine Theory, 37(9), pp. 815–832.
