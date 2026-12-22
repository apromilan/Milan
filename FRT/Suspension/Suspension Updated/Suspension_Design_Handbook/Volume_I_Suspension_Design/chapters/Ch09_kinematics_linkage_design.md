# 9. fejezet: Futómű-kinematika és rudazattervezés (*Suspension Kinematics & Linkage Design*)

Az 1–8. fejezetben meghatároztuk a jármű célzott gumiabroncs-üzemállapotait, terhelésátadási elosztását (TLLTD), aerodinamikai platform-követelményeit, kerékmerevségeit ($K_w, K_{\text{ARB}}, K_{\text{heave}}$) és csillapítási tényezőit ($\zeta, A_{RMS}$). A **futómű-kinematika és rudazattervezés** feladata, hogy ezt a járműdinamikai követelményrendszert **térbeli merevtest-mechanizmussá** fordítsa le: olyan kerékoldali (*outboard*) és vázoldali (*inboard*) bekötési pontokat (*hardpoints*) hozzon létre, amelyek a teljes rugózási (*heave*), dőlési (*roll*) és kormányzási (*steer*) tartományban optimális szögállásban tartják a gumiabroncs kontaktfoltját, miközben ütközésmentesen illeszkednek a 10 colos felni, az agymotor és a monocoque/térhálós váz szűk csomagolási burkolójába (Rouelle, 2015, pp. 2, 25; Szűcs, 2015, Ch. 7, p. 65).

A versenysport-módszertan alapszabálya az **„outside-in” (kívülről befelé) tervezési sorrend** (Rouelle, 2015, p. 25): míg a vázat belülről kifelé (pilótasablonok, akkumulátor, ergonómia) tervezik, a futóművet **a gumiabroncstól a váz felé** kell felépíteni:
$$\text{Gumiabroncs \& Nyomtáv} \;\longrightarrow\; \text{Outboard csapgeometria (KPI, Caster, Scrub, Trail)} \;\longrightarrow\; \text{Inboard IC/RC \& Anti-geometriák} \;\longrightarrow\; \text{Kormánymű \& Bump Steer} \;\longrightarrow\; \text{Működtetés (Rocker, ARB)}$$

Ebben a fejezetben minden elméleti levezetést közvetlenül a csapat két valós, `KinematicTools/Inputs/Points/` mappában tárolt első tengely-geometriáján — a [DAA_Front_Points.xlsx](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/Inputs/Points/DAA_Front_Points.xlsx) és a [Multilink_Front_Points.xlsx](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/Inputs/Points/Multilink_Front_Points.xlsx) hardpoint-készleten — számszerűsítünk és diagnosztizálunk (tengelytáv $L = 1540\text{ mm}$, statikus nyomtáv $T_F = 1200\text{ mm}$, $h_{CG} = 273\text{ mm}$, keréksugár $R_w = 203.2\text{ mm}$, 10" felni $R_{\text{inner}} = 119\text{ mm}$, agymotor $r_m = 48\text{ mm}$).

---

## 9.1 Futómű-topológiák: Double A-Arm (DAA) vs. 5-linkes Multilink

### 9.1.1 Szabadságfok-analízis (Grübler–Kutzbach) és az 5-rudas kényszer-Jakobi mátrix

**Fizikai szemlélet:** Egy független kerékfelfüggesztés feladata, hogy a térben szabadon 6 szabadságfokkal ($x, y, z, \varphi, \theta, \psi$) rendelkező kerékagy–tengelycsonk–kerék együttest (*upright–wheel–tire*, UWT) pontosan **1 rugózási szabadságfokra** (heave) korlátozza — az első tengelyen pedig a kormányösszekötő rúd (*tie-rod*) belső pontjának oldalirányú eltolásával egy **2., irányított kormányzási szabadságfokot** adjon hozzá. A 3D mechanizmus-elmélet szerint minden két végén gömbcsuklóval (*spherical joint*, S) ellátott merev rúd (*binary S–S link*) pontosan **1 távolságkényszert** ró a kerékagyra (Dixon, 1996, Ch. 4.2, pp. 182–184; Simionescu & Beale, 2002, p. 820).

**Matematikai levezetés — Grübler–Kutzbach szabadságfok-egyenlet:**
Tekintsünk egy általános 5-rudas (*5S–5S*) térbeli felfüggesztést, amely $N = 7$ merev testből áll (1 váz, 1 upright/kerékagy és 5 rúd), és $j_S = 10$ darab 3 szabadságfokú gömbcsuklóval kapcsolódik. A térbeli Grübler–Kutzbach képlet (Dixon, 1996, Ch. 4.2, p. 182):

$$F_{\text{tot}} = 6(N - 1) - \sum_{k} (6 - f_k) = 6(7 - 1) - 10 \cdot (6 - 3) = 36 - 30 = 6$$

A 6 szabadságfokból azonban **$5$ triviális belső szabadságfok**: mind az 5 rúd szabadon elfordulhat a saját két gömbcsuklóját összekötő hossztengelye körül, anélkül hogy az upright helyzetét megváltoztatná (Simionescu & Beale, 2002, Ch. 3.1, p. 820). Így a kerékagy tényleges kinematikai mobilitása:

$$F_{\text{eff}} = F_{\text{tot}} - 5 = 1 \quad (\text{tiszta rugózás, rögzített kormányművel})$$

*Kulcsfelismerés:* A **kettős keresztlengőkaros (Double A-Arm, DAA)** felfüggesztés kinematikai értelemben **az 5-linkes Multilink speciális, degenerált esete**, amelyben a két felső rúd külső csuklója egy közös felső gömbfejben ($\mathbf{K}_1 = \mathbf{K}_2 = \mathbf{UBJ}$), a két alsó rúd külső csuklója pedig egy közös alsó gömbfejben ($\mathbf{K}_3 = \mathbf{K}_4 = \mathbf{LBJ}$) találkozik, míg az 5. rúd a kormányösszekötő rúd ($\mathbf{C}_5 \to \mathbf{K}_5$) (George & Ray, 2018, Ch. 4.2.4, p. 27; Simionescu & Beale, 2002, p. 816).

**Az 5×6-os kényszer-Jakobi mátrix és a pillanatnyi 3D csavarsebesség (*twist*):**
Jelölje az $i$-edik rúd ($i = 1, \dots, 5$) vázoldali pontját $\mathbf{C}_i \in \mathbb{R}^3$, kerékagyoldali pontját $\mathbf{K}_i \in \mathbb{R}^3$, egységnyi irányvektorát pedig $\mathbf{u}_i = (\mathbf{K}_i - \mathbf{C}_i) / \|\mathbf{K}_i - \mathbf{C}_i\|$. Rögzített váz és rögzített kormánymű mellett minden merev rúd hossza állandó:

$$\|\mathbf{K}_i(t) - \mathbf{C}_i\|^2 = L_i^2 = \text{const.} \quad \Longrightarrow \quad \dot{\mathbf{K}}_i \cdot \mathbf{u}_i = 0 \qquad (i = 1, \dots, 5)$$

A merev kerékagy bármely $\mathbf{K}_i$ pontjának sebessége a kerékközéppont ($\mathbf{WC}$) transzlációs sebességével ($\mathbf{v}_{WC}$) és a kerékagy szögsebességével ($\boldsymbol{\omega}$) kifejezve (George & Ray, 2018, Ch. 4.2.4, Eq. 4.6–4.8, pp. 27–28):

$$\dot{\mathbf{K}}_i = \mathbf{v}_{WC} + \boldsymbol{\omega} \times (\mathbf{K}_i - \mathbf{WC})$$

Behelyettesítve a hosszállandósági feltételbe és felhasználva a vegyes szorzat ciklikus tulajdonságát ($(\boldsymbol{\omega} \times \mathbf{r}_i) \cdot \mathbf{u}_i = \boldsymbol{\omega} \cdot (\mathbf{r}_i \times \mathbf{u}_i)$):

$$\underbrace{\begin{bmatrix} (\mathbf{K}_1 - \mathbf{WC}) \times \mathbf{u}_1 & \mathbf{u}_1^T \\ \vdots & \vdots \\ (\mathbf{K}_5 - \mathbf{WC}) \times \mathbf{u}_5 & \mathbf{u}_5^T \end{bmatrix}}_{\mathbf{J} \in \mathbb{R}^{5 \times 6}} \underbrace{\begin{bmatrix} \boldsymbol{\omega} \\ \mathbf{v}_{WC} \end{bmatrix}}_{\boldsymbol{\xi} \in \mathbb{R}^6} = \mathbf{0}$$

Mivel $\text{rank}(\mathbf{J}) = 5$ (nem szinguláris mechanizmus esetén), a $\mathbf{J}$ mátrix jobb oldali nulltere pontosan 1-dimenziós, és szingulárisérték-felbontással (**SVD**: $\mathbf{J} = \mathbf{U}\boldsymbol{\Sigma}\mathbf{V}^T$) lépésköz- és végesdifferencia-hiba nélkül adódik a 6. jobb szinguláris vektorból: $\boldsymbol{\xi} = \mathbf{V}_{:,6}$. Egységnyi függőleges keréksebességre ($v_{WC,z} = 1$) normálva közvetlenül megkapjuk a kerék pillanatnyi térbeli csavarsebességét (*instantaneous twist*):

$$\boldsymbol{\omega}_{\text{heave}} = \frac{\boldsymbol{\xi}_{1:3}}{\xi_6}, \qquad \mathbf{v}_{WC,\text{heave}} = \frac{\boldsymbol{\xi}_{4:6}}{\xi_6}, \qquad \mathbf{v}_{CP} = \mathbf{v}_{WC,\text{heave}} + \boldsymbol{\omega}_{\text{heave}} \times (\mathbf{CP} - \mathbf{WC})$$

**Peremfeltételek és feltevések:**
- Merev rudak és merev váz/upright (a gumipersely- és csuklórugalmasságot elasztokinematikai kiegészítésként kezeljük; lásd 5.2. alfejezet).
- A rugó/pushrod működtető rúd nem része az 5 kinematikai kényszernek — az csupán az 1 szabadságfokú mozgást vezérlő erőelem (George & Ray, 2018, p. 27).
- Szingularitás (*bind / toggle*) akkor lép fel, ha $\sigma_5(\mathbf{J}) \to 0$ (pl. két rúd és a tengelycsonk egy síkba esik); ez a `KinematicTools` és `Optimalization` modulokban kizárt.

---

### 9.1.2 Double A-Arm vs. 5-linkes Multilink: virtuális csapszegtengely és csomagolási szabadság

**Fizikai szemlélet:** Kettős keresztlengőkaros (DAA) első futóműnél a kerék elfordulási tengelye — a **királycsapszeg-tengely (*kingpin / steering axis*)** — fizikailag adott: a felső és alsó gömbfej középpontját összekötő egyenes ($\mathbf{k}_p = \mathbf{UBJ} - \mathbf{LBJ}$). Agymotoros, 10 colos felnijű 4WD Formula Student autókon azonban az agymotor ($r_m = 48\text{ mm}$, hossz $160.2\text{ mm}$), a bolygóműves hajtómű és a féktárcsa kitölti a felni belsejét (Rensen, 2019, Ch. 1.2, pp. 1–2; Szűcs, 2015, p. 69). Emiatt DAA-nál a felső és alsó gömbfejet gyakran a felni belső peremén *belülre* (a váz felé) kell tolni, ami korlátozza az elérhető kormánylegördülési sugarat ($r_s$) és maximális kormányzási szöget.

Az **5-linkes Multilink** topológia szétválasztja a felső és alsó háromszöglengőkar csúcsait 4 független kerékagyoldali gömbcsuklóra ($\mathbf{K}_1 \ne \mathbf{K}_2$, $\mathbf{K}_3 \ne \mathbf{K}_4$). Ennek következtében **nincs fizikai királycsapszeg**: a kerék kormányzáskor egy **virtuális csapszegtengely (*imaginary kingpin axis*)** — pontosabban a 4 vezetőrúd által engedett pillanatnyi **kormányzási csavartengely (*instantaneous screw axis*, ISA)** — körül fordul el (Lee & Ahn, 1993; Heo, Lee & Lee, 2009, p. 520; Lamers, 2008). Ez a virtuális tengely **a fizikai alkatrészeken (akár magán az agymotoron vagy féktárcsán!) áthaladva**, közvetlenül a kerékközépsík közelébe pozicionálható, így agymotorral is elérhető a kis scrub radius ($r_s \to 0$) és a nagyobb bekormányzási szög (Rensen, 2019, Ch. 1.2, p. 2)!

**Matematikai levezetés — A virtuális kormányzási csavartengely két számítási módja:**
1. **4-rudas tiszta kormányzási módus (`kt_ic_jacobian.m`):** Ha eltávolítjuk az 5. rudat (tie-rod), a megmaradó 4 lengőrúd $\mathbf{J}_{1:4} \in \mathbb{R}^{4 \times 6}$ Jakobi-mátrixának nulltere **2-dimenziós** ($\mathbf{N}_4 = [\mathbf{n}_1, \mathbf{n}_2] \in \mathbb{R}^{6 \times 2}$: rugózás + kormányzás). A függőleges kerékmozgás nélküli ($v_{WC,z} = 0$) tiszta kormányzási csavarsebesség a két bázisvektor egyértelmű lineáris kombinációja:
   $$\boldsymbol{\xi}_{\text{steer}} = -N_{4,(6,2)}\,\mathbf{n}_1 + N_{4,(6,1)}\,\mathbf{n}_2 \quad \Longrightarrow \quad \hat{\mathbf{u}}_{kp} = \frac{\boldsymbol{\omega}_{\text{steer}}}{\|\boldsymbol{\omega}_{\text{steer}}\|}$$
2. **Kényszerített 6×6-os kormányzási rendszer (`kt_ml_wheel_params.m`):** Ha a 5. rúd vázoldali pontját egységnyi $v_{\text{rack},y}$ sebességgel toljuk és a kerékközéppontot a talajon tartjuk ($v_{WC,z} = 0$), akkor a $\mathbf{J}_6 \cdot [\mathbf{v}_{WC}; \boldsymbol{\omega}]^T = [0,0,0,0, (K_{5,y}-C_{5,y})v_{\text{rack}}, 0]^T$ lineáris rendszer megoldásából a csavartengely egy pontja ($\mathbf{P}_{\text{ISA}}$, a $\mathbf{WC}$-hez legközelebbi pont):
   $$\mathbf{P}_{\text{ISA}} = \mathbf{WC} + \frac{\boldsymbol{\omega} \times \mathbf{v}_{WC}}{\|\boldsymbol{\omega}\|^2}$$
   Ebből a virtuális tengely bármely kormányzási állapotban egyértelműen meghatározza a dinamikus KPI-t, Castert, Scrub Radiust és Mechanical Trailt — és a tengely kormányzás közben egy 3D felületet (*kingpin axis surface*) söpör ki (Heo, Lee & Lee, 2009, p. 520; Lee & Ahn, 1993).

**Kritikus hátrányok — Holtjáték (*Free-Play*) és tűrésérzékenység:**
Rensen (2019, Ch. 1.2 & 4.3, pp. 1, 31–33) és Lamers (2008) részletesen dokumentálja, hogy az 5-linkes Multilink két fő veszélyt hordoz FS környezetben:
- A 10 független bekötési pont (30 tervezési koordináta a DAA 24 koordinátájával szemben) drasztikusan megnöveli a gyártási, hegesztési és beállítási érzékenységet; egyetlen rúd hosszának állítása egyszerre változtatja a cambert, a toe-t, a castert és a virtuális csapszegtengelyt!
- Ha két szomszédos lengőrúd kis szöget zár be egymással (túl kis „virtuális háromszög-bázis”), akkor a gömbfejek minimális radiális holtjátéka ($\pm 0.05\text{–}0.10\text{ mm}$) erőkar-áttétellel felnagyítódik, és nagy rúd-erőket, valamint nem kívánt kerék-önkormányzást okoz. Megfelelő rúd-geometriával azonban a Multilink *csökkentheti* is a compliance-eredetű toe-változást azáltal, hogy a hosszirányú fékerő- és az oldalirányú $F_y$-terhelési utakat elválasztja (Rensen, 2019, Abstract & Ch. 6.4).

#### 9.1. táblázat — A csapat valós első tengely-hardpointjai és rúdhosszai (`DAA_Front_Points.xlsx` vs. `Multilink_Front_Points.xlsx`, bal oldal, ISO koordináták [mm])

| Pont / Rúd | DAA megnevezés | Multilink megnevezés | $X$ [mm] | $Y$ [mm] | $Z$ [mm] | Statikus rúdhossz $L_i$ [mm] |
|---|---|---|---:|---:|---:|---:|
| **C1** | Upper Fore Chassis | Link 1 Chassis | $+110.454$ | $224.000$ | $338.747$ | $L_1 = 342.715$ |
| **C2** | Upper Aft Chassis | Link 2 Chassis | $-111.602$ | $224.000$ | $261.006$ | $L_2 = 324.452$ |
| **K1 / K2** | Upper Upright (UBJ) | Link 1 & 2 Upright *(közös)* | $-17.741$ | $534.432$ | $270.546$ | — |
| **C3** | Lower Fore Chassis | Link 3 Chassis | $+120.000$ | $226.000$ | $142.188$ | $L_3 = 364.671$ |
| **C4** | Lower Aft Chassis | Link 4 Chassis | $-162.593$ | $226.000$ | $146.806$ | $L_4 = 381.216$ |
| **K3 / K4** | Lower Upright (LBJ) | Link 3 & 4 Upright *(közös)* | $-0.054$ | $568.670$ | $108.285$ | — |
| **C5** | Tie Rod Rack | Link 5 Chassis | $+65.000$ | $244.000$ | $164.000$ | $L_5 = 306.556$ |
| **K5** | Tie Rod Upright | Link 5 Upright | $+74.857$ | $550.000$ | $148.394$ | — |
| **WC** | Wheel Center | Wheel Center | $0.000$ | $600.000$ | $193.000$ | $L_{\text{push}} = 426.357$ (DAA) / $410.850$ (ML) |

**Fontos mérnöki megfigyelés a csapat két Excel fájljáról:**
A 9.1. táblázatból látható, hogy a csapat jelenlegi `Multilink_Front_Points.xlsx` állománya egy **DAA-ekvivalens (degenerált) referencia-kiindulás**, amelyben a felső és alsó gömbcsukló-párok még egybeesnek ($\mathbf{K}_1 = \mathbf{K}_2$, $\mathbf{K}_3 = \mathbf{K}_4$). Ez tudatos validációs lépés az 5-linkes optimalizálás (`Opt_Multilink_Front.m`) előtt — és egyben **egy rendkívül tanulságos elméleti különbségre** világít rá a két solver között:
- A **DAA** a statikus, tisztán geometriai $\mathbf{UBJ}\to\mathbf{LBJ}$ egyenesből számol: $\text{KPI} = \mathbf{11.915^\circ}$, $\text{Caster} = \mathbf{6.221^\circ}$, $r_s = \mathbf{8.481\text{ mm}}$, $t_m = \mathbf{11.750\text{ mm}}$.
- A **Multilink** (`kt_ml_wheel_params.m`) a $v_{WC,z} = 0$ talajkényszerrel számolt **pillanatnyi kormányzási csavartengelyből** (ISA): $\text{KPI} = \mathbf{12.315^\circ}$ ($+0.400^\circ$), $\text{Caster} = \mathbf{6.182^\circ}$ ($-0.039^\circ$), $r_s = \mathbf{7.297\text{ mm}}$ ($-1.184\text{ mm}$), $t_m = \mathbf{10.642\text{ mm}}$ ($-1.108\text{ mm}$)!
- *Miért tér el $0.40^\circ$-kal a KPI még azonos pontokon is?* Mert a talajon maradó kerék ($v_{WC,z} = 0$) kormányzás közben a KPI és a caster okozta kerékemelés (*jacking*) miatt kismértékű járulékos rugózásra kényszeríti a lengőkarokat — a tényleges pillanatnyi forgástengely tehát a tiszta $\mathbf{UBJ}\text{–}\mathbf{LBJ}$ tengely és a rugózási pillanatnyi tengely vektoriális szuperpozíciója (Heo, Lee & Lee, 2009, p. 520). Amint az 5-linkes optimalizálás szétválasztja $\mathbf{K}_1\text{–}\mathbf{K}_2$-t és $\mathbf{K}_3\text{–}\mathbf{K}_4$-et, ez a csavartengely-módszer válik az egyetlen egzakt leírássá.

#### 9.2. táblázat — Double A-Arm (DAA) vs. 5-linkes Multilink átfogó FS trade-off mátrix (Rensen, 2019; Lamers, 2008; Szűcs, 2015)

| Szempont | Double A-Arm (DAA) | 5-linkes Multilink (5S–5S) | FS mérnöki következtetés |
|---|---|---|---|
| **Független bekötési pontok** | 7 pont / oldal (4 váz + 2 upright + 1 tie-rod pár) | 10 pont / oldal (5 váz + 5 upright) | Multilink +6 tervezési szabadságfok a finomhangoláshoz |
| **Csapszegtengely helye** | Fizikailag kötött az UBJ–LBJ egyeneshez | Virtuális csavartengely (ISA) — átmehet a motoron/tárcsán | 10" felni + agymotoros 4WD-nél a Multilink radikálisan javítja a $r_s$-t |
| **Elasztokinematikai elválasztás** | Csatolt ($F_x$ és $F_y$ ugyanazon két gömbfejen megy át) | Szétválasztható fék-, hajtás- és oldalerő-utak | Multilinkkel csökkenthető a fék alatti toe-out compliance |
| **Holtjáték (*free-play*) érzékenység** | Alacsony (háromszög-merevség) | Magas, ha a rúd-párok kis szöget zárnak be | Multilinkhez precíz, nulla holtjátékú csuklók kellenek |
| **Beállíthatóság a pályán** | Egyszerű, intuitív (camber alátét, toe rúd) | Erősen csatolt (1 rúd állítása mindent elmozdít) | DAA sokkal gyorsabb és hibatűrőbb versenyhétvégén |
| **Tömeg és alkatrészszám** | Alacsonyabb (kevesebb gömbfej és rögzítőfül az uprighton) | $+4$ extra gömbfej/sarok + bonyolultabb upright | Csak akkor éri meg a Multilink, ha DAA-val nem teljesíthető a packaging! |

![9.1. ábra](../figures/fig_9_1.png)

**9.1. ábra:** Double A-Arm (DAA) vs. 5-linkes Multilink 3D topológiai összehasonlítás a 10" felni és agymotor burkolójában: fizikai UBJ–LBJ tengely vs. virtuális kormányzási csavartengely (ISA) és a 4-rudas nulltér szemléltetése.

---

## 9.2 Kerékoldali (*Outboard*) bekötési stratégia és csapgeometria

### 9.2.1 A kerékagy/felni csomagolási burkolója (*Packaging Envelope*)

Az *outside-in* tervezés első lépése az **outboard bekötési pontok** rögzítése a rendelkezésre álló térbeli burkolón belül (Rouelle, 2015, p. 11; Szűcs, 2015, p. 69). A csapat 10 colos felnijében ($R_{\text{inner}} = 119\text{ mm}$, szélesség $195\text{ mm}$) egyszerre kell elhelyezni:
- a kerékagyat és csapágyazást,
- a féktárcsát és féknyerget (+ hűtőcsatornák),
- az agymotort és bolygóművet (a csapat modelljében henger: $r_m = 48\text{ mm}$, $L_m = 160.2\text{ mm}$, középpont $y_{\text{offset}} = -63.4\text{ mm}$ a kerékközépponttól befelé),
- a felső és alsó gömbcsuklókat (megfelelő szögkitérési tartalékkal teljes heave + steer mellett!),
- a kormánykar (*steering arm*) bekötését.

**Két kritikus outboard tervezési elv:**
1. **Nagy függőleges gömbfejtávolság ($\Delta Z_{UBJ\text{–}LBJ}$):** A mi `DAA_Front_Points.xlsx` geometriánkban $Z_{UBJ} = 270.546\text{ mm}$ és $Z_{LBJ} = 108.285\text{ mm}$, tehát a függőleges távolság $\Delta Z = \mathbf{162.26\text{ mm}}$ (a $238\text{ mm}$-es belső felniátmérő $68\%$-a!). Minél nagyobb ez a kar, annál kisebb a kanyarodási $F_y$ oldalerőből a felső és alsó lengőkarra jutó tengelyirányú erő ($F_{\text{arm}} \propto F_y R_w / \Delta Z$), és annál kisebb a lengőkar-rugalmasságból eredő camber-veszteség!
2. **Rugózatlan tömeg CG–csapszegtengely távolság minimalizálása:** Az agymotorral megnövekedett rugózatlan tömeg súlypontját a lehető legközelebb kell tartani a csapszegtengelyhez, hogy bukkanón és gyorsításkor minimális legyen a tehetetlenségi kormányütés (*inertial kickback*; Rouelle, 2015, p. 11).

---

### 9.2.2 KPI ($\sigma$), Caster ($\tau$), Scrub Radius ($r_s$) és Mechanical Trail ($t_m$)

**Fizikai szemlélet:** A csapszegtengely térbeli helyzetét és orientációját négy, egymással szorosan csatolt paraméter írja le (nomenklatúránk szerint, bal kerékre):
- **Királycsapszeg-dőlés (*Kingpin Inclination*, KPI, $\sigma$):** A csapszegtengely elölnézeti ($YZ$ síkbeli) dőlése a függőlegeshez képest ($\sigma > 0$, ha a teteje a váz felé dől). Elsődleges célja a *scrub radius* csökkentése olyan felniben, ahol a gömbfejek nem férnek el a kerék középsíkjában (Szűcs, 2015, p. 69).
- **Utánfutási szög (*Caster Angle*, $\tau$):** A csapszegtengely oldalnézeti ($XZ$ síkbeli) hátradőlése ($\tau > 0$, ha a teteje hátrafelé dől). Két kulcsszerepe van: (1) kormányzáskor **negatív cambert ad a külső keréknek**, kompenzálva a KPI kedvezőtlen hatását; (2) létrehozza a mechanikai utánfutást ($t_m$), amely önbeálló kormánynyomatékot és pilóta-visszajelzést biztosít.
- **Kormánylegördülési sugár (*Scrub Radius*, $r_s$):** A csapszegtengely talajmetszéspontja ($\mathbf{KG}$, ahol $Z = 0$) és a kerék kontaktfoltja ($\mathbf{CP}$) közötti oldalirányú távolság ($r_s = y_{CP} - y_{KG} > 0$, ha a döféspont a váz felé esik). Ez a hosszirányú fékező- és hajtóerők ($F_x$) erőkarja a csapszegtengelyre!
- **Mechanikai utánfutás (*Mechanical / Caster Trail*, $t_m$):** A $\mathbf{KG}$ és $\mathbf{CP}$ közötti hosszirányú távolság ($t_m = x_{KG} - x_{CP} > 0$, ha a döféspont a kontaktfolt előtt van). Ez az oldalirányú tapadási erő ($F_y$) mechanikai erőkarja a csapszegtengelyre!

**Matematikai levezetés — 3D csapgeometria, kormánynyomaték és kormányzási camber-nyereség:**
1. **Csapszegtengely talajmetszéspontja (DAA):** Legyen $\hat{\mathbf{k}}_p = (\mathbf{UBJ} - \mathbf{LBJ}) / \|\mathbf{UBJ} - \mathbf{LBJ}\|$ a felfelé mutató egységvektor (`kt_daa_wheel_params.m`). Ekkor a $Z = 0$ talajmetszéspont és a négy paraméter (bal oldalon):
   $$\mathbf{KG} = \mathbf{UBJ} - \frac{z_{UBJ}}{k_{p,z}}\,\hat{\mathbf{k}}_p, \qquad \sigma = \arctan\!\left(\frac{-k_{p,y}}{k_{p,z}}\right), \qquad \tau = \arctan\!\left(\frac{-k_{p,x}}{k_{p,z}}\right)$$
   $$r_s = y_{CP} - y_{KG}, \qquad t_m = x_{KG} - x_{CP}$$
   *(Megjegyzés: ha a csapszegtengely eltolást — spindle offset / caster offset — is tartalmaz a kerékközépponthoz képest, akkor $t_m$ és $\tau$ függetlenül hangolható! Nagy $\tau$ mellett hátratolt csapszeggel csökkenthető $t_m$, így megmarad a jó camber-nyereség, miközben a kormányerő nem lesz túl nagy; Rouelle, 2015, p. 10; Szűcs, 2015, p. 71.)*

2. **Kormánynyomaték a csapszegtengely körül és pilóta-visszajelzés:**
   A gumiabroncs kontaktfoltjában ébredő erők és a visszaállító nyomaték ($M_z = -t_p F_y + M_{zr}$, 2.1. alfejezet) eredő nyomatéka a csapszegtengely körül (egyes kerékre, elsőrendű közelítésben; Szűcs, 2015, Eq. 45, p. 68; Rouelle, 2015, p. 32):
   $$M_{kp} \approx -\underbrace{F_y\,(t_m + t_p)\cos\tau\cos\sigma}_{\text{oldalerő önbeálló nyomatéka}} + \underbrace{F_x\, r_s \cos\tau\cos\sigma}_{\text{fék/hajtás zavarónyomaték}} + \underbrace{F_z\, d_{\text{jack}}(\delta, \sigma, \tau)}_{\text{súly-visszaállító nyomaték}}$$
   A két első kerék nyomatékának összege a kormánykar hosszán ($l_{\text{arm}}$) és a fogasléc–fogaskerék osztókör-sugarán ($r_{\text{pinion}}$) keresztül adja a **kormánykeréken érezhető nyomatékot**:
   $$M_{\text{sw}} = \frac{M_{kp,L} + M_{kp,R}}{l_{\text{arm}}}\, r_{\text{pinion}}$$
   *A kritikus fizikai jelenség (pilóta-visszajelzés a tapadási határon):* Amint a 2.1.2. alfejezetben láttuk, a pneumatikus utánfutás ($t_p$) **már az $F_y(\alpha)$ csúcs elérése előtt** meredeken csökken, majd előjelet vált! Ha $t_m = 0$, a kormány „elsúlytalanodik” a tapadási határ előtt. Ha $t_m$ megfelelő (tipikusan $10\text{–}20\text{ mm}$ FS-ben), a $(t_m + t_p)F_y$ szorzat csúcsa közelebb tolódik a tényleges $F_{y,\max}$ csúcshoz, miközben a maximális kormánykerék-nyomaték a pilóta által kényelmesen tartható **$8\text{–}15\text{ Nm}$** sávban marad (Rouelle, 2015, p. 7: $\le 10\text{ Nm}$, de soha ne $0\text{ Nm}$; Szűcs, 2015, p. 65: $< 15\text{–}20\text{ Nm}$).
   *4WD Torque Vectoring és Scrub Radius:* Kétoldali azonos fékezésnél/hajtásnál a bal és jobb $F_x r_s$ nyomaték a fogaslécen kioltja egymást (bár a tie-rodokat terheli!). Agymotoros 4WD **torque vectoring** vagy aszimmetrikus fék/aszfalt-tapadás esetén azonban $\Delta F_x = F_{x,L} - F_{x,R} \ne 0$ azonnali kormányrángatást ($M_{\text{sw}} \propto \Delta F_x r_s$) kelt — ezért 4WD FS autón $r_s$-t kicsi pozitív tartományban ($5\text{–}15\text{ mm}$) célszerű tartani (Szűcs, 2015, p. 67). Teljesen $0\text{ mm}$-re sem érdemes vinni, mert állandó előfeszítés nélkül a csuklók váltakozó terhelést kapnak és gyorsabban kikopnak.

3. **Kormányzási kerékdőlés-változás (*Steering Camber Gain*):**
   Ha a kerék a $\sigma$ és $\tau$ szögű csapszegtengely körül $\delta > 0$ szögben elfordul (külső kerék: befelé kanyarodik; belső kerék: kifelé fordul az autó középsíkjához képest), a keréktengely elforgatásából elsőrendűen (Rouelle, 2015, p. 8):
   $$\Delta\gamma_{\text{out}}(\delta_{\text{out}}) \approx -\tau\sin\delta_{\text{out}} + \sigma\left(1 - \cos\delta_{\text{out}}\right)$$
   $$\Delta\gamma_{\text{in}}(\delta_{\text{in}}) \approx +\tau\sin\delta_{\text{in}} + \sigma\left(1 - \cos\delta_{\text{in}}\right)$$
   *Fizikai tanulság:*
   - A **KPI ($\sigma > 0$)** mindkét kereket *pozitív* camber irányba dönti ($+\sigma(1 - \cos\delta) > 0$), ami a terhelt külső keréken **kedvezőtlen** (kifelé dönti a kanyarból)!
   - A **Caster ($\tau > 0$)** a külső kereket *negatív* camber irányba ($-\tau\sin\delta_{\text{out}} < 0$, befelé a kanyarba — **kedvező!**), a belső kereket pedig *pozitív* irányba ($+\tau\sin\delta_{\text{in}} > 0$, szintén befelé a kanyarba — **kedvező!**) dönti!
   - Ráadásul a pozitív caster a belső kerék középpontját lefelé nyomja (azaz a belső keréken növeli $F_z$-t), míg a külsőt emeli, ami csökkenti az első tengely effektív terhelésátadását (*caster jacking*; Szűcs, 2015, pp. 70–71).

---

### 9.2.3 Ackermann-geometria: párhuzamos, Pro-Ackermann és Anti-Ackermann

**Fizikai szemlélet:** Kis sebességű, kúszásmentes kanyarodásnál a belső első kerék kisebb sugarú íven ($R - T_F/2$) fut, mint a külső ($R + T_F/2$), ezért nagyobb kormányzási szöget igényel ($\delta_{\text{in}} > \delta_{\text{out}}$). A tiszta geometriai (100% **Ackermann**) feltétel szerint a két első kerék forgástengelyének meghosszabbítása a hátsó tengely egyenesén metszi egymást (Veneri & Massaro, 2020, Eq. 1, p. 2):

$$\cot\delta_{\text{out}} - \cot\delta_{\text{in}} = \frac{1}{\tan\delta_{\text{out}}} - \frac{1}{\tan\delta_{\text{in}}} = \frac{T_F}{L}$$

**Az Ackermann-százalék két elterjedt definíciója (és miért nem szabad összekeverni őket!):**
Veneri & Massaro (2020, Section 2, pp. 2–6) és a csapat `Optimalization` modulja két pontos, előjeles *net-steer* definíciót különít el:
1. **Előjeles Milliken-definíció** (a külső kerékszög $\delta_{\text{out}}$ rögzítve — ez a csapat fő célfüggvénye az `Optimalization`-ben):
   $$\delta_{\text{in,ideal}}(\delta_{\text{out}}) = \arctan\!\left(\frac{L}{L / \tan\delta_{\text{out}} - T_F}\right), \qquad \text{Ack}_{\text{Mill}}\% = \frac{\delta_{\text{in}} - \delta_{\text{out}}}{\delta_{\text{in,ideal}} - \delta_{\text{out}}} \cdot 100\%$$
2. **OptimumKinematics referencia-definíció** (a belső kerékszög $\delta_{\text{in}}$ rögzítve; Veneri & Massaro, 2020, Eq. 4–5, p. 5):
   $$\delta_{\text{out,ideal}}(\delta_{\text{in}}) = \arctan\!\left(\frac{L}{L / \tan\delta_{\text{in}} + T_F}\right), \qquad \text{Ack}_{\text{OK}}\% = \frac{\delta_{\text{in}} - \delta_{\text{out}}}{\delta_{\text{in}} - \delta_{\text{out,ideal}}} \cdot 100\%$$

Mindkét definícióban: $\text{Ack} = 0\%$ a **párhuzamos (*parallel*)** kormányzás ($\delta_{\text{in}} = \delta_{\text{out}}$), $\text{Ack} > 0\%$ a **Pro-Ackermann** ($\delta_{\text{in}} > \delta_{\text{out}}$), $\text{Ack} < 0\%$ pedig az **Anti-Ackermann (Reverse-Ackermann)** ($\delta_{\text{in}} < \delta_{\text{out}}$). Mivel $\delta_{\text{in,ideal}} - \delta_{\text{out}} > \delta_{\text{in}} - \delta_{\text{out,ideal}}$, nagy kormányzási szögeken $|\text{Ack}_{\text{OK}}\%|$ szisztematikusan **nagyobb**, mint $|\text{Ack}_{\text{Mill}}\%|$!

**Pro-Ackermann vs. Anti-Ackermann Formula Student versenyautón:**
Nagy oldalgyorsulású kanyarodáskor ($a_y \approx 1.5\text{–}2.0\,g$) az oldalirányú terhelésátadás miatt a külső kerék erősen terhelt, a belső pedig tehermentesült. Az optimális Ackermann-előjel attól függ, hogy a gumiabroncs $F_y(\alpha)$ csúcsa hogyan vándorol $F_z$-vel (Szűcs, 2015, p. 73):
- Ha a csúcs-kúszásszög $\alpha_{\text{peak}}$ növekszik $F_z$-vel (tipikus modern slick FS abroncsok, pl. Hoosier R20/LC0), akkor a jobban terhelt külső kerék *nagyobb* kúszásszöget kíván $\Rightarrow$ **alacsony Pro-Ackermann (0–30%) vagy enyhe Anti-Ackermann**.
- Veneri & Massaro (2020, Section 6, pp. 15–18) validált FSAE nemlineáris optimális irányítási (OCP) vizsgálata kimutatta:
  - Zérus statikus toe és camber mellett a 100% Ackermann enyhén gyorsabb Skidpadon ($39.89$ vs. $39.87\text{ km/h}$) és szlalomban ($2.457\text{ s}$ vs. $2.461\text{ s}$, $-0.4\%$).
  - Valós versenyszerű statikus toe-out ($2.0^\circ\text{–}2.8^\circ$) és negatív camber ($-3.0^\circ$) mellett azonban a **párhuzamos (0% Ackermann) kormányzás lett a leggyorsabb** Skidpadon ($44.40$ vs. $44.33\text{ km/h}$, $+0.16\%$) és szlalomban is ($2.129\text{ s}$), míg a túlzott Ackermann növelte a szükséges kormányzási szöget és az indukált gumi-ellenállást (*induced tire drag*, amely Skidpadon az összes hajtóerő $91\%$-át teszi ki!).
  - **Gyakorlati FS összegzés:** A túl erős Pro-Ackermann ($> 60\%$) és a túl erős Anti-Ackermann ($< -30\%$) egyaránt rontja a gumi hőmérséklet-egyensúlyát és a gördülési ellenállást; FS-ben a **0% és +40% közötti mérsékelt Pro-Ackermann** (esetleg állítható kormánykarral!) az optimális kompromisszum.

---

### 9.2.4 Teljes számpélda és kritikus értékelés (`DAA_Front_Points.xlsx` kormányzási sweep)

A csapat valós `DAA_Front_Points.xlsx` geometriájában a kormányösszekötő rúd a kerékközéppont **előtt** helyezkedik el (`Tie Rod Rack X = +65.000 mm`, `Tie Rod Upright X = +74.857 mm`, **front-steer** elrendezés). Ezért a fogasléc $+Y$ (balra) elmozdulása a bal kerék elejét kifelé tolja (**bal kanyar**: bal kerék = belső, jobb kerék = külső). Mivel `Tie Rod Upright Y = 550.000 mm` a csapszegtengely $Z = 148.394\text{ mm}$-en vett $Y_{KP} = 560.2\text{ mm}$ koordinátájától **befelé** esik, a két kormánykar előrefelé összetart $\Rightarrow$ a geometria **Anti-Ackermann** karakterisztikájú!

#### 9.3. táblázat — A `DAA_Front_Points.xlsx` valós kormányzási sweepje ($z_w = 0, \varphi = 0$, bal kanyar: $+y_{\text{rack}} \Rightarrow$ Bal = belső, Jobb = külső)

| $y_{\text{rack}}$ [mm] | $\delta_{\text{in}}$ (Bal) [$^\circ$] | $\delta_{\text{out}}$ (Jobb) [$^\circ$] | $\text{Ack}_{\text{Mill}}$ [%] | $\text{Ack}_{\text{OK}}$ [%] | $\gamma_{\text{out}}$ (Jobb) [$^\circ$] | $\gamma_{\text{in}}$ (Bal) [$^\circ$] | $\sigma_L$ (KPI) [$^\circ$] | $\tau_L$ (Caster) [$^\circ$] | $r_{s,L}$ (Scrub) [mm] | $t_{m,L}$ (Trail) [mm] |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $0.0$ | $0.000$ | $0.000$ | — | — | $0.000$ | $0.000$ | $11.915$ | $6.221$ | $8.481$ | $11.750$ |
| $+5.0$ | $3.617$ | $3.658$ | **$-21.48$** | **$-23.16$** | $-0.370$ | $+0.418$ | $11.918$ | $6.251$ | $7.504$ | $14.911$ |
| $+10.0$ | $7.209$ | $7.376$ | **$-20.43$** | **$-23.75$** | $-0.692$ | $+0.884$ | $11.923$ | $6.286$ | $6.170$ | $17.905$ |
| $+15.0$ | $10.792$ | $11.176$ | **$-19.50$** | **$-24.71$** | $-0.966$ | $+1.399$ | $11.927$ | $6.327$ | $4.500$ | $20.706$ |
| $+20.0$ | $14.380$ | $15.085$ | **$-18.61$** | **$-26.52$** | $-1.189$ | $+1.966$ | $11.933$ | $6.374$ | $2.514$ | $23.285$ |
| $+25.0$ | $17.987$ | $19.139$ | **$-17.74$** | **$-33.30$** | **$-1.359$** | **$+2.587$** | $11.939$ | $6.427$ | $0.230$ | $25.613$ |

**Számszerű ellenőrzés és mérnöki következtetések a 9.3. táblázatból:**
1. **Analitikus vs. pontos 3D kormányzási camber-nyereség:** Teljes balra kormányzásnál ($y_{\text{rack}} = +25\text{ mm}$, $\delta_{\text{out}} = 19.139^\circ$, $\delta_{\text{in}} = 17.987^\circ$):
   - Külső (jobb) kerék analitikus közelítése: $\Delta\gamma_{\text{out}} \approx -6.221^\circ \sin(19.139^\circ) + 11.915^\circ (1 - \cos(19.139^\circ)) = -2.040^\circ + 0.659^\circ = \mathbf{-1.381^\circ}$ (pontos 3D solver: **$-1.359^\circ$**, eltérés mindössze $0.022^\circ$!). A $6.22^\circ$ caster sikeresen felülírja a $11.92^\circ$ KPI negatív hatását és $-1.36^\circ$ hasznos negatív cambert ad a külső keréknek!
   - Belső (bal) kerék analitikus közelítése: $\Delta\gamma_{\text{in}} \approx +6.221^\circ \sin(17.987^\circ) + 11.915^\circ (1 - \cos(17.987^\circ)) = +1.921^\circ + 0.583^\circ = \mathbf{+2.504^\circ}$ (pontos 3D solver: **$+2.587^\circ$** — ez is a kanyarba befelé dönti a belső kereket!).
2. **Scrub Radius és Mechanical Trail értékelése:** Statikusan $r_s = 8.481\text{ mm}$ és $t_m = 11.750\text{ mm}$ **kiváló kiindulási értékek** 4WD agymotoros FS autóhoz (kis torque-vectoring zavarónyomaték, jó pilóta-visszajelzés). Figyelemre méltó azonban, hogy kormányzáskor a $t_m$ a belső keréken $+25.6\text{ mm}$-re nő (a külső keréken viszont $-5.6\text{ mm}$-re, negatívba fordul $-25\text{ mm}$-es racknél!), ami a csapszegtengely kerékközépponttól való $Y$-eltolásából és a kontaktfolt elvándorlásából adódik.
3. **Ackermann-diagnosztika:** A jelenlegi **$-17.7\% \dots -21.5\%$ Anti-Ackermann** (OptimumKinematics szerint $-23.2\% \dots -33.3\%$) szűk FS hajtűkanyarban és Skidpadon a belső kereket alulkormányozza. Ha Pro-Ackermannt szeretnénk front-steer elrendezésben, a `Tie Rod Upright` pontot a csapszegtengelytől **kifelé** ($Y > 560.2\text{ mm}$, a felni pereme felé — ha a csomagolás engedi!), vagy a kormányművet **rear-steer** pozícióba ($X < 0$, ahol a befelé eső kormánykar ad Pro-Ackermannt!) kell áthelyezni.

#### 9.4. táblázat — Outboard csapgeometria és Ackermann FS tervezési célértékek és trade-off mátrix

| Paraméter | Tipikus FS célérték | Ha növeljük… Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások |
|---|---|---|---|---|
| **KPI ($\sigma$)** | $5^\circ\text{–}10^\circ$ *(csapat: $11.9^\circ$)* | Kisebb $r_s$ szűk 10" felniben; önbeálló súly-nyomaték | Kormányzáskor **pozitív camber** a külső keréken ($+\sigma(1-\cos\delta)$) | Nagyobb $\tau$ caster kell a kompenzálásához! |
| **Caster ($\tau$)** | $4^\circ\text{–}8^\circ$ *(csapat: $6.2^\circ$)* | Jobb külső negatív camber-nyereség ($-\tau\sin\delta$); jobb visszajelzés; belső kerék jacking | Nagyobb kormányerő ($t_m \uparrow$); nagy szögben aszimmetrikus $F_z$-eltolódás | Összekapcsolva a $t_m$-mel (csak *spindle offset*-tel választható szét) |
| **Scrub Radius ($r_s$)** | $+5 \dots +15\text{ mm}$ *(csapat: $8.5\text{ mm}$)* | Csukló-előfeszítés; jobb egyenesfutás-érzet | Nagyobb fék-/bukkanó-kickback és **4WD torque-vectoring rángatás** | Növeli a tie-rod axiális terhelését fékezéskor |
| **Mechanical Trail ($t_m$)** | $+10 \dots +20\text{ mm}$ *(csapat: $11.8\text{ mm}$)* | Erősebb pilóta-visszajelzés a csúszáshatár közelében ($M_{kp} \propto (t_m+t_p)F_y$) | Nagyobb kormánykerék-erőigény ($> 15\text{ Nm}$ fárasztja a pilótát Endurance-on) | Kormánymű áttételével és kormánykerék-átmérővel hangolandó |
| **Ackermann ($\text{Ack}_{\text{Mill}}$)** | $0\% \dots +40\%$ *(csapat: $-18\text{–}(-21)\%$)* | Kisebb gumikopás és *induced drag* lassú hajtűkanyarban / Skidpadon | Túl magas ($> 60\%$) értéknél romlik a nagy $a_y$ egyensúly és nő a belső gumi hőterhelése | Erősen csatolt a statikus toe-out beállítással (Veneri & Massaro, 2020) |

![9.2. ábra](../figures/fig_9_2.png)

**9.2. ábra:** Outboard csapgeometria (KPI, Caster, Scrub Radius, Mechanical Trail) elöl- és oldalnézetben, valamint a `DAA_Front_Points.xlsx` kormányzási camber-görbéje ($\gamma_{\text{out}}, \gamma_{\text{in}}$ vs. $\delta$) és az előjeles Milliken vs. OptimumKinematics Ackermann-görbék összehasonlítása.

---

## 9.3 Vázoldali (*Inboard*) bekötési stratégia: IC, 3D RC, Camber/Toe Gain és Anti-geometriák

### 9.3.1 Elölnézeti pillanatnyi forgáspont (FVIC / FVSA): Camber Gain, Roll-kompenzáció és Nyomtávváltozás

**Fizikai szemlélet:** Amint az outboard gömbfejek rögzítve vannak, a vázoldali bekötési pontok ($C_1 \dots C_4$) dőlésszöge és hossza határozza meg a kerék elölnézeti pillanatnyi forgáspontját (**FVIC**, *Front View Instant Center*) és az ettől a kontaktfoltig mért virtuális lengőkarhosszt (**FVSA**, *Front View Virtual Swing Arm Length*; Rouelle, 2015, pp. 12–17; Szűcs, 2015, pp. 79–81). A kerék berugózáskor pillanatnyilag az FVIC körül fordul el — ez egyetlen paraméterrel három kritikus tulajdonságot csatol össze:

**Matematikai levezetés (elsőrendű összefüggések):**
1. **Berugózási kerékdőlés-nyereség (*Bump Camber Gain*):** Ha a kerék $dz_w$ értékkel felfelé mozdul az FVIC körül (amely a keréktől a váz felé, $\text{FVSA}_y = y_{CP} - y_{\text{FVIC}} > 0$ távolságban van), a kerék teteje befelé (negatív irányba) dől:
   $$\frac{\partial\gamma}{\partial z_w} \approx -\frac{1}{\text{FVSA}_y} \quad \left[\frac{\text{rad}}{\text{mm}}\right] = -\frac{180}{\pi \cdot \text{FVSA}_y} \quad \left[\frac{^\circ}{\text{mm}}\right]$$
2. **Karosszériadőlés alatti nettó talajhoz viszonyított camber (*Roll Camber*):** Ha a kasztni $\varphi > 0$ szöggel megdől a kanyarból kifelé, a külső kerék a vázhoz képest $dz_w \approx \frac{T_F}{2}\varphi$ értékkel berugózik. A talajhoz viszonyított nettó camber-változás a kasztnidőlés és a futómű kompenzációjának különbsége (Rouelle, 2015, p. 13):
   $$\Delta\gamma_{\text{out,roll}} \approx \varphi \left(1 - \frac{T_F / 2}{\text{FVSA}_y}\right)$$
   - Ha $\text{FVSA}_y = \infty$ (párhuzamos, egyenlő hosszúságú lengőkarok): $\frac{\partial\gamma}{\partial z_w} = 0$, de $\Delta\gamma_{\text{out,roll}} = \varphi$ ($0\%$ roll-kompenzáció — a kerék a kasztnival együtt kifelé dől!).
   - Ha $\text{FVSA}_y = T_F / 2$ (a jármű középvonalában van az FVIC): $100\%$ roll-kompenzáció ($\Delta\gamma_{\text{out,roll}} = 0$), **DE** óriási berugózási camber-változás fékezéskor és nagy aerodinamikai leszorítóerőnél (csökken a fékező kontaktfolt!), valamint agresszív nyomtávváltozás!
3. **Nyomtávváltozás (*Half-Track Scrub*):** Ha az FVIC a talaj felett $z_{\text{FVIC}}$ magasságban van, a kontaktfolt $dz_w$ berugózáskor oldalirányban elcsúszik:
   $$\frac{\partial (T/2)}{\partial z_w} \approx \frac{z_{\text{FVIC}}}{\text{FVSA}_y}$$
   Ez a *track scrub* bukkanókon és fékezéskor nem kívánt oldalirányú gumi-deformációt és kopást okoz (Rouelle, 2015, p. 18).

---

### 9.3.2 3D Roll Center: 2D síkbeli közelítés vs. 5-rudas Jakobi + `b_nokp`, 3-síkos / Screw Axis Offset és Force-Based RC

**Fizikai szemlélet:** A SAE J670 definíciója szerint a **Roll Center (RC)** az a pont a kerékközéppontokon átmenő függőleges keresztsíkban, amelyben oldalirányú erőt alkalmazva a rugózott tömegre, az nem okoz karosszériadőlést (Mitchell, 2006, p. 1; George & Ray, 2018, p. 22). A hagyományos 2D grafikus szerkesztés (a felső és alsó lengőkar síkjának elölnézeti metszéspontja $\to$ egyenes a kontaktfolthoz $\to$ a két oldal metszéspontja) **három alapvető okból pontatlan** modern térbeli (anti-dive-os, kormányzott vagy 5-linkes) FS futóműveken:
1. A lengőkarok nem egy függőleges síkban fekszenek (van anti-dive/anti-squat dőlésük és hosszirányú szögük $\Rightarrow$ a kerék **3D csavarmozgást** végez!).
2. A 2D 4-csuklós modell elhanyagolja az 5. rudat (tie-rod) és a **bump-steer** által keltett csapszeg körüli forgást.
3. Dőlés ($\varphi \ne 0$) és kormányzás ($\delta \ne 0$) közben a futómű aszimmetrikussá válik, az RC elvándorol a szimmetriasíkból.

**A 3D egzakt módszerek (Chalmers Screw Axis Offset & `KinematicTools` 3-síkos Jakobi):**

1. **Chalmers *Screw Axis Offset* módszer (George & Ray, 2018, Ch. 4.2.3–4.2.4, pp. 27–30):**
   Egy általános 3D csavarmozgásnál a kerékagy az $\hat{\boldsymbol{\omega}} = \boldsymbol{\omega}/\|\boldsymbol{\omega}\|$ pillanatnyi csavartengely körül forog, miközben mentén $\mathbf{t} = (\mathbf{v}_{WC}\cdot\hat{\boldsymbol{\omega}})\hat{\boldsymbol{\omega}}$ csúszási (*pitch*) sebességgel el is mozdul. Emiatt a csavartengely és az $YZ$ keréksík metszéspontja **nem** zérus sebességű pólus (mivel $\mathbf{t}_{yz} \ne \mathbf{0}$ — gondoljunk egy csavaranyára: a tengelyével nem merőleges erő elfordítja az anyát!). A valódi elölnézeti nyomatékegyensúlyi pont (**MC / FVIC**) a csavartengely metszéspontjától $(a_y, a_z)$ értékkel eltolva található, ahol a kerületi sebesség pontosan kioltja a csúszási sebesség síkbeli komponensét:
   $$a_y = -\frac{t_z}{\omega_x}, \qquad a_z = \frac{t_y}{\omega_x}$$

2. **Az 5-rudas Jakobi + `b_nokp` csapszeg-lecsatolás és 3-síkos 3D Roll Center (`kt_ic_jacobian.m` & `kt_rc_3d.m`):**
   A csapat `KinematicTools` kódja a 9.1.1. alfejezetben levezetett 5×6-os Jakobi nullteréből ($\boldsymbol{\omega}, \mathbf{v}_{WC}, \mathbf{v}_{CP}$) két merőlegességi sík metszéseként számítja a 3D pillanatnyi tengelyt:
   - **1. sík (WC-sík):** $\mathbf{v}_{WC} \cdot (\mathbf{P} - \mathbf{WC}) = 0$
   - **2. sík (CP-sík, `b_nokp` lecsatolással):** $(\mathbf{v}_{CP} + b_{\text{nokp}}\,\mathbf{n}_w) \cdot (\mathbf{P} - \mathbf{CP}) = 0$
   
   *Miért kritikus a $b_{\text{nokp}}$ tag?* Ha a futóműnek van valamekkora **bump steer**-je ($\boldsymbol{\omega}\cdot\hat{\mathbf{k}}_p \ne 0$) ÉS van castere/KPI-ja, akkor a kerék berugózás közben elfordul a csapszegtengely körül, ami a kontaktfoltban a keréktengely $\mathbf{n}_w$ irányába eső járulékos sebességkomponenst okoz. Ez a hamis csatolás (caster $\times$ bump-steer) eltorzítja a CP-síkot és több száz milliméterrel eltolhatja az FVIC-t! A `kt_ic_jacobian.m` ezt egzaktul leválasztja:
   $$b_{\text{nokp}} = -(\boldsymbol{\omega}\cdot\hat{\mathbf{k}}_p)\,\big((\hat{\mathbf{k}}_p \times (\mathbf{CP} - \mathbf{WC})) \cdot \mathbf{n}_w\big)$$
   Ebből az elölnézeti és oldalnézeti pillanatnyi forgáspont:
   $$\mathbf{FVIC} = (\text{1. sík}) \cap (\text{2. sík}) \cap (x = x_{CP}), \qquad \mathbf{SVIC} = (\text{1. sík}) \cap (\text{2. sík}) \cap (y = y_{CP})$$
   Végül a **3D Roll Center** (`kt_rc_3d.m`, OptimumKinematics 3-síkos módszer; Rouelle, 2015, pp. 26–27) pontosan három sík metszéspontja:
   - **Bal oldali erő-sík:** $(\mathbf{CP}_L, \mathbf{FVIC}_L, \mathbf{SVIC}_L)$ normálvektora $\mathbf{N}_L = (\mathbf{FVIC}_L - \mathbf{CP}_L) \times (\mathbf{SVIC}_L - \mathbf{CP}_L)$
   - **Jobb oldali erő-sík:** $(\mathbf{CP}_R, \mathbf{FVIC}_R, \mathbf{SVIC}_R)$ normálvektora $\mathbf{N}_R = (\mathbf{FVIC}_R - \mathbf{CP}_R) \times (\mathbf{SVIC}_R - \mathbf{CP}_R)$
   - **Függőleges tengelysík:** $\mathbf{N}_{CP} = (\mathbf{CP}_R - \mathbf{CP}_L) \times [0, 0, 1]^T$
   $$\begin{bmatrix} \mathbf{N}_L^T \\ \mathbf{N}_R^T \\ \mathbf{N}_{CP}^T \end{bmatrix} \mathbf{RC}_{3D} = \begin{bmatrix} \mathbf{N}_L \cdot \mathbf{CP}_L \\ \mathbf{N}_R \cdot \mathbf{CP}_R \\ \mathbf{N}_{CP} \cdot \mathbf{CP}_L \end{bmatrix}$$

3. **Kinematic RC (KRC) vs. Force-Based RC (FBRC) — Mitchell (2006, 2007) tisztázása:**
   Mitchell (SAE 2006-01-3617; 2007) rámutatott, hogy a legtöbb „RC-mítosz” abból ered, hogy a mérnökök elfelejtik: a valóság nem a geometriai pont magassága, hanem a **kontaktfoltból az IC felé mutató erőhatásvonal szöge** (*seprűnyél-analógia / broom analogy*; Mitchell, 2007, p. 1). Oldalerő ($F_y$) hatására a caster trail ($t_m$) nyomatékot kelt a csapszegtengely körül, amelyet az **5. rúd (tie-rod)** vesz fel — így az oldalerő egy része (tipikusan $15\text{–}25\%$-a!) a kormányösszekötő rúdon át jut a vázra!
   - Ha a tie-rod meghosszabbítása **nem** a pillanatnyi tengelyre mutat, a Force-Based RC (FBRC) eltér a 4-rudas Kinematic RC-től (KRC).
   - **Kulcs-tétel (Mitchell, 2006, p. 7):** Amint a tervező a *bump steer* minimalizálása érdekében a tie-rodot a pillanatnyi tengelyre irányítja, **a KRC és az FBRC automatikusan egybeesik**!

---

### 9.3.3 Roll Center migráció és a Jacking-hatás korlátozása

A 3.1. alfejezetben levezettük, hogy a magasabb $h_{RC}$ csökkenti a roll-erőkart ($h_{SM} - h_{RC}$) és növeli a késedelem nélküli geometriai terhelésátadást. Ugyanakkor két veszélyes mellékhatást kelt (Szűcs, 2015, pp. 85–88; Mitchell, 2007):
1. **Jacking-erő és hasmagasság-emelkedés:** A külső kerék oldalerőjének a lengőkarokon átadódó függőleges komponense felfelé emeli, a belsőé lefelé húzza a kasztnit. Mivel a terhelésátadás miatt $F_{y,\text{out}} > F_{y,\text{in}}$, a talaj feletti RC ($h_{RC} > 0$) nettó **felfelé emelő erőt** termel:
   $$F_{\text{jack}} = F_{y,\text{out}} \frac{h_{RC,\text{out}}}{T_F/2} - F_{y,\text{in}} \frac{h_{RC,\text{in}}}{T_F/2} \approx (F_{y,\text{out}} - F_{y,\text{in}})\frac{2\,h_{RC}}{T_F}$$
   Ez kanyarodáskor megemeli a súlypontot és a hasmagasságot — rontva mind a mechanikai tapadást, mind a diffúzor talajhatását!
2. **RC-migráció ($k_{RC}$ és oldalirányú elvándorlás):** Ha berugózáskor (pl. aero squatnál) $h_{RC}$ meredeken esik ($k_{RC} = \partial h_{RC}/\partial h_{\text{chassis}} > 1.2$), a gyors kanyarokban drasztikusan megváltozik a roll-erőkar és a geometriai terhelésátadási arány, ami sebességfüggő, nehezen kiismerhető egyensúly-eltolódást okoz. Kanyarodási dőlés közben az RC oldalirányú ($Y$) vándorlása aszimmetrikus jacking-erőt eredményez.

---

### 9.3.4 Oldalnézeti pillanatnyi forgáspont (SVIC / SVSA): Anti-Dive és Anti-Squat

**Fizikai szemlélet:** Fékezéskor a $F_{x,\text{brake}}$ hosszirányú erő a talaj szintjén hat, míg a tehetetlenségi erő a $h_{CG}$ magasságban — ez $\Delta F_{z,x} = m |a_x| h_{CG} / L$ terhelésátadást okoz az első tengelyre, ami összenyomja az első rugókat (*brake dive*). Ha azonban az első felső és alsó lengőkar vázoldali tengelyeit oldalnézetben ($XZ$ sík) hátrafelé megdöntjük úgy, hogy az oldalnézeti pillanatnyi forgáspont (**SVIC**) a kerék mögött és a talaj felett helyezkedjen el ($\phi_{\text{SVIC}} > 0$), akkor a fékerőnek a lengőkarokon átadódó függőleges komponense **felfelé emeli az orrot**, közvetlenül a rudazaton át ellensúlyozva a rugó-összenyomódást!

**Matematikai levezetés (`kt_anti_pitch.m`):**
Jelölje $\Phi_F \in [0, 1]$ az első tengely fékerő-arányát (*front brake bias*, tipikusan $0.60\text{–}0.70$ FS-ben, a `KinematicTools` alapértelmezettje $0.50$), $\phi_{\text{SVIC}}$ pedig a kontaktfoltból az SVIC-be mutató egyenes emelkedési szögét:

$$\tan\phi_{\text{SVIC}} = \frac{z_{\text{SVIC}} - z_{CP}}{x_{CP} - x_{\text{SVIC}}} \quad (\text{első tengely, Anti-Dive}), \qquad \tan\phi_{\text{SVIC,R}} = \frac{z_{\text{SVIC,R}} - z_{CP,R}}{x_{\text{SVIC,R}} - x_{CP,R}} \quad (\text{hátsó tengely, Anti-Squat})$$

Mivel a külső féktárcsa (*outboard brakes*, ahol a féknyereg az uprighton van!) esetén a féknyomaték a lengőkarokon keresztül adódik át a vázra, az erőhatásvonal a **kontaktfoltból ($\mathbf{CP}$)** indul az SVIC-be! Így az **Anti-Dive százalék** (az elasztikus orrsüllyedés rudazat által kiváltott hányada; dinamikus súlypontmagassággal $h_{CG,\text{dyn}} = h_{CG,\text{stat}} - z_w$):

$$\text{AD}\% = \Phi_F \cdot \frac{L}{h_{CG,\text{dyn}}} \cdot \tan\phi_{\text{SVIC}} \cdot 100\%$$

*(Kritikus különbség — Inboard vs. Outboard fék/hajtás:* Ha a fék vagy a hajtás a *vázon* van — pl. belső féltengelyes hátsó hajtás —, a reakciónyomaték közvetlenül a vázba jut, így az erőhatásvonal a **kerékközéppontból ($\mathbf{WC}$)** indul az SVIC-be, nem a kontaktfoltból! Agymotoros 4WD esetén viszont a hajtó- és rekuperációs féknyomaték is **outboard**, az uprighton ébred, tehát az erőhatásvonal a kontaktfoltból indul mind fékezéskor, mind gyorsításkor!)*

**Az Anti-Dive két súlyos mellékhatása (amit sok FS csapat alábecsül!):**
1. **Fék-merevedés (*Brake Hop / Suspension Binding*):** Ha $\text{AD} \to 100\%$, a fékerő hidraulikusan „kimerevíti” a futóművet — a kerék féktávon nem tudja elnyelni az aszfalt bukkanóit, elpattog és azonnal blokkol! Ezért FS-ben az ajánlott cél **$\text{AD} = 15\text{–}35\%$** (aero autókon max. $40\text{–}50\%$).
2. **Caster-változás berugózáskor:** Mivel a rövid oldalnézeti virtuális lengőkarhossz ($\text{SVSA}$) körül fordul el az upright, minden berugózás közvetlenül megváltoztatja a caster-szöget és a mechanikai utánfutást (Rouelle, 2015, p. 21):
   $$\frac{\partial\tau}{\partial z_w} \approx +\frac{1}{\text{SVSA}} \quad \left[\frac{\text{rad}}{\text{mm}}\right]$$
   Nagy Anti-Dive (rövid SVSA) mellett tehát a féktávon berugózó autó castere és trailje drasztikusan megugrik — nehézzé és darabossá téve a fék alatti bekormányzást (*trail braking*)!

---

### 9.3.5 Kormánymű (*Steering Rack*) pozícionálása és a *Bump Steer* minimalizálása

**Fizikai szemlélet:** A **bump steer** (önkormányzás) a kerék összetartási szögének ($\delta_{\text{toe}}$) nem kívánt változása tiszta berugózás/kirugózás ($z_w$) során, rögzített kormánykerék mellett (Szűcs, 2015, p. 75; Rouelle, 2015, pp. 36–44). Fizikai oka egyszerű: ha a kormányösszekötő rúd (tie-rod) belső és külső gömbcsuklója által leírt térbeli körív eltér a felső és alsó lengőkar által kijelölt upright-pályától, a rúd berugózáskor meghúzza vagy eltolja a kormánykart, elfordítva a kereket!

**A nulla első- és másodrendű bump steer geometriai feltétele (Mitchell, 2006, p. 7; Rouelle, 2015, pp. 40–44):**
1. **Elsőrendű feltétel (nulla meredekség statikus helyzetben, $\partial\delta_{\text{toe}}/\partial z_w|_{0} = 0$):** A tie-rod egyenesének meg kell metszenie a felső és alsó lengőkar által meghatározott 3D pillanatnyi forgástengelyt (*Instantaneous Axis*, IA) — elölnézetben a tie-rod meghosszabbításának az FVIC-n kell áthaladnia!
2. **Másodrendű feltétel (kis görbület nagy rugóúton):** A tie-rod hosszának és elhelyezkedésének meg kell egyeznie a lengőkar-pár effektív hossz-arányával (a belső gömbfejnek a felső és alsó vázbekötési tengelyek síkjában, a *tangent to the IC trajectory* szerkesztés mentén kell feküdnie; Rouelle, 2015, p. 43).
- *FS célérték:* $|\Delta\delta_{\text{toe}}| < 0.05^\circ\text{–}0.10^\circ$ a teljes $\pm 25\text{ mm}$ rugóúton. (Hátul enyhe, tudatos **bump toe-in** — pl. $-0.05^\circ\text{–}(-0.15^\circ)$ berugózásra — alkalmazható a kanyarodási stabilitás növelésére, de elöl a cél szigorúan a közel nulla bump steer!)

---

### 9.3.6 Teljes számpélda és mérnöki diagnosztika (`DAA_Front_Points.xlsx` Heave, Roll & Ütközésvizsgálat)

Az alábbi két táblázat a csapat valós `DAA_Front_Points.xlsx` geometriájának teljes `KinematicTools` kiértékelését mutatja be (`kt_daa_axle.m`, $L = 1540\text{ mm}$, $h_{CG} = 273\text{ mm}$, $R_w = 203.2\text{ mm}$).

#### 9.5. táblázat — A `DAA_Front_Points.xlsx` valós tiszta heave sweepje ($\delta = 0, \varphi = 0$, bal kerék)

| $z_w$ [mm] | $\gamma$ [$^\circ$] | $\delta_{\text{toe}}$ [$^\circ$] | $\Delta(T/2)$ [mm] | $\text{FVSA}$ [mm] | $h_{RC,3D}$ [mm] | $\text{AD}_{50\%}$ [%] | $\text{AD}_{65\%}$ [%] | $\sigma$ [$^\circ$] | $\tau$ [$^\circ$] | $r_s$ [mm] | $t_m$ [mm] |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $-30.0$ | $+0.280$ | $+0.342$ | $-4.915$ | $8757.9$ | $122.54$ | $63.89$ | $83.06$ | $11.595$ | $2.508$ | $8.550$ | $-0.490$ |
| $-20.0$ | $+0.218$ | $+0.325$ | $-3.047$ | $6138.9$ | $108.13$ | $66.12$ | $85.96$ | $11.676$ | $3.751$ | $8.521$ | $3.686$ |
| $-10.0$ | $+0.126$ | $+0.209$ | $-1.414$ | $4857.5$ | $93.29$ | $68.52$ | $89.08$ | $11.784$ | $4.988$ | $8.491$ | $7.763$ |
| **$0.0$** | **$0.000$** | **$0.000$** | **$0.000$** | **$4103.2$** | **$78.05$** | **$71.11$** | **$92.44$** | **$11.915$** | **$6.221$** | **$8.481$** | **$11.750$** |
| $+10.0$ | $-0.162$ | $-0.298$ | $+1.207$ | $3611.0$ | $62.43$ | $73.90$ | $96.07$ | $12.067$ | $7.450$ | $8.509$ | $15.651$ |
| $+20.0$ | $-0.362$ | $-0.680$ | $+2.220$ | $3268.3$ | $46.44$ | $76.92$ | $99.99$ | $12.238$ | $8.676$ | $8.590$ | $19.468$ |
| $+30.0$ | $-0.604$ | $-1.142$ | $+3.048$ | $3019.3$ | $30.09$ | $80.19$ | $104.24$ | $12.425$ | $9.899$ | $8.741$ | $23.203$ |

#### 9.6. táblázat — A `DAA_Front_Points.xlsx` valós tiszta roll sweepje ($z_w = 0, \delta = 0$)

| $\varphi$ [$^\circ$] | $\gamma_L$ (Bal) [$^\circ$] | $\gamma_R$ (Jobb) [$^\circ$] | $\delta_{\text{toe},L}$ [$^\circ$] | $\delta_{\text{toe},R}$ [$^\circ$] | $y_{RC,3D}$ [mm] | $z_{RC,3D}$ [mm] |
|---:|---:|---:|---:|---:|---:|---:|
| $-3.0$ | $+2.364$ | $-2.728$ | $-1.227$ | $+0.338$ | $-142.93$ | $71.46$ |
| $-2.0$ | $+1.618$ | $-1.780$ | $-0.725$ | $+0.330$ | $-94.18$ | $75.14$ |
| $-1.0$ | $+0.830$ | $-0.870$ | $-0.315$ | $+0.216$ | $-46.77$ | $77.33$ |
| **$0.0$** | **$0.000$** | **$0.000$** | **$0.000$** | **$0.000$** | **$0.00$** | **$78.05$** |
| $+1.0$ | $-0.870$ | $+0.830$ | $+0.216$ | $-0.315$ | $+46.77$ | $77.33$ |
| $+2.0$ | $-1.780$ | $+1.618$ | $+0.330$ | $-0.725$ | $+94.18$ | $75.14$ |
| $+3.0$ | $-2.728$ | $+2.364$ | $+0.338$ | $-1.227$ | $+142.93$ | $71.46$ |

**Öt kritikus, számszerűsített mérnöki diagnosztikai megállapítás a csapat alapgeometriájáról:**

1. **Túl hosszú FVSA és gyenge roll-camber kompenzáció:**
   Statikusan $\text{FVIC}_L = [0.0, -3468.9, 529.3]\text{ mm}$, így $\text{FVSA} = \mathbf{4103.2\text{ mm}}$. A mért camber gain statikus környezetben ($-10\dots +10\text{ mm}$) mindössze **$-0.0144^\circ/\text{mm}$** ($-0.144^\circ / 10\text{ mm}$), amely $3\%$-on belül igazolja az analitikus képletet ($-1/\text{FVSA} = -0.0140^\circ/\text{mm}$). Ennek egyenes következménye a 9.6. táblázatban: $+2^\circ$ karosszériadőlésnél a külső (bal) kerék csupán $0.22^\circ$ kompenzációt kap ($\gamma = -1.78^\circ$ helyett $+1.62^\circ$ veszteség a másik oldalon — azaz mindössze **$11\%$-os roll-camber kompenzáció** a tipikus $40\text{–}65\%$ FS célértékkel szemben)!
2. **Magas statikus Roll Center és agresszív RC-migráció:**
   Statikusan $h_{RC,F} = \mathbf{78.05\text{ mm}}$ (a $273\text{ mm}$-es CG-magasság $28.6\%$-a — tipikus aero FS cél: $20\text{–}50\text{ mm}$!), és a heave-érzékenység **$k_{RC} = \partial h_{RC}/\partial h_{\text{chassis}} = \mathbf{1.543}$** ($10\text{ mm}$ aero squat $15.4\text{ mm}$-rel ejti le az RC-t: $+30\text{ mm}$ berugózáson $30.09\text{ mm}$-re zuhan!). Dőléskor az RC oldalirányban **$\pm 47.1\text{ mm}/^\circ$** sebességgel vándorol ($\pm 142.9\text{ mm}$ $\pm 3^\circ$-on).
3. **Kritikusan magas Anti-Dive és extrém caster-vándorlás:**
   Mivel az `Upper Fore Chassis` ($Z = 338.75\text{ mm}$) $77.74\text{ mm}$-rel magasabban van az `Upper Aft Chassis`-nél ($Z = 261.01\text{ mm}$), az oldalnézeti forgáspont nagyon közel kerül (`SVIC = [-487.8, 600.0, 123.0]` mm, $\text{SVSA} = 503.0\text{ mm}$, $\phi_{\text{SVIC}} = 14.15^\circ$). Ez **$71.1\%$ Anti-Dive-ot** ad $50\%$-os, és **$92.4\%$-ot** valós $65\%$-os első fékerő-eloszlásnál (sőt $+20\text{ mm}$ berugózáson már **$100.0\%$**, $+30\text{ mm}$-en **$104.2\%$**, ami fékezési merevedést és kerékblokkolást okoz!). A rövid SVSA egyúttal óriási caster-változást indukál: $\tau$ a $-30\dots +30\text{ mm}$ úton **$2.51^\circ$-ról $9.90^\circ$-ra** ugrik ($+1.23^\circ / 10\text{ mm}$, pontosan igazolva a $+1/\text{SVSA} = +1.14^\circ/10\text{ mm}$ elméleti meredekséget!), a mechanikai utánfutás pedig **$-0.49\text{ mm}$-ről $+23.20\text{ mm}$-re** vándorol!
4. **Jelentős Bump Steer és a `b_nokp` lecsatolás számszerű bizonyítása:**
   A $-30\dots +30\text{ mm}$ rugóúton az összetartás **$+0.342^\circ$-ról $-1.142^\circ$-ra** változik (összesen **$1.484^\circ$** bump steer, $-0.253^\circ / 10\text{ mm}$ meredekség statikusnál — több mint egy nagyságrenddel a $< 0.10^\circ$ FS célérték felett!). Pontosan emiatt látványos a `b_nokp` csapszeg-lecsatolás hatása: $+20\text{ mm}$ berugózáson (ahol erős a bump steer) a nyers $\mathbf{v}_{CP}$-vel számolt $\text{FVIC}_y = -2176.2\text{ mm}$, míg a `b_nokp = -0.01025` korrekcióval **$\text{FVIC}_y = -2656.4\text{ mm}$** — a csapszeg-lecsatolás elhagyása tehát **$480.2\text{ mm}$ ($22\%$) hibát** okozna az FVIC helyében!
5. **3D ütközésvizsgálat és csomagolási burkolók (`kt_collision_check.m`):**
   A `KinematicTools` az Ericson-féle egzakt térbeli szakasz–szakasz távolság (`kt_segment_distance.m`), valamint a rúd–agymotor henger (`kt_segment_cylinder_distance.m`) és rúd–felni gyűrű (`kt_segment_rim_distance.m`) algoritmusokkal ellenőrzi a teljes heave $\times$ steer burkolót ($3.0\text{ mm}$ minimális biztonsági hézaggal, rúdátmérők: lengőkarok $\varnothing 20\text{ mm}$, tie-rod $\varnothing 12\text{ mm}$, pushrod $\varnothing 16\text{ mm}$; vö. Rensen, 2019, Ch. 4.2, pp. 29–31):
   - **Összesített eredmény (`DAA_Front_Points.xlsx`, $7 \times 11 = 77$ állapot, $\varphi = 0$):** **4 / 77 állapotban ütközés!**
   - **Rúd–rúd minimális hézag:** $+4.734\text{ mm}$ (`LCA első <-> Tie rod`, $z_w = -30\text{ mm}, y_{\text{rack}} = -25\text{ mm}$) — **MEGFELEL ($> 3\text{ mm}$)**.
   - **Rúd–felni minimális hézag:** $+13.358\text{ mm}$ (`LCA hátsó`, $z_w = +30\text{ mm}, y_{\text{rack}} = +25\text{ mm}$) — **MEGFELEL (bőséges tartalék)**.
   - **Rúd–agymotor minimális hézag:** **$-3.042\text{ mm}$ átfedés!** (`Tie rod`, $z_w = -30\text{ mm}$ kirugózás, $y_{\text{rack}} = +25\text{ mm}$ teljes balra kormányzás) — **ÜTKÖZÉS!** A kormányösszekötő rúd extrém kirugózás + teljes alászedés kombinációjában beleér az agymotor házába; a kormánymű és a `Tie Rod Upright` optimalizálása (`Opt_DAA_Front.m`) során ezt kemény nemlineáris kényszerrel (`opt_collision_check.m`) kötelező megszüntetni!

*(Összegző fejlesztési irány a csapat számára:* A `DAA_Front_Points.xlsx` geometrián az `Opt_DAA_Front.m` optimalizálással egyszerre javítható mind az öt feltárt hiba: (1) a felső első vázpont $Z$-jének csökkentésével az Anti-Dive $92\%$-ról $25\text{–}35\%$-ra, a caster-vándorlás pedig töredékére csökken; (2) a felső lengőkar belső végének enyhe lesüllyesztésével az FVSA $4103\text{ mm}$-ről $1200\text{–}1800\text{ mm}$-re rövidül, a roll-camber kompenzáció $11\%$-ról $40\text{–}50\%$-ra nő, miközben $h_{RC,F}$ $78\text{ mm}$-ről $30\text{–}45\text{ mm}$-re csökken; (3) a tie-rod vázoldali $Z$-jének az új FVIC-re irányításával a bump steer $1.48^\circ$-ról $< 0.08^\circ$-ra csökken és megszűnik az agymotor-ütközés!)*

#### 9.7. táblázat — Inboard kinematikai paraméterek FS tervezési célértékei és csatolt trade-off mátrixa

| Paraméter | Tipikus FS célérték (első) | Ha növeljük… Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások |
|---|---|---|---|---|
| **FVSA hossz** | $1100\text{–}1800\text{ mm}$ *(csapat: $4103\text{ mm}$)* | Kisebb heave camber-változás fékezéskor/aero squatnál; kisebb track scrub | **Gyengébb roll-camber kompenzáció** ($\Delta\gamma_{\text{roll}} \uparrow$); nagyobb statikus camber kell | Ha túl rövid ($< 800\text{ mm}$), instabil RC-migráció és erős gumikopás egyenesben |
| **Roll Center magasság ($h_{RC,F}$)** | $20\text{–}50\text{ mm}$ *(csapat: $78.1\text{ mm}$)* | Kisebb dőlésszög ($\varphi \downarrow$); gyorsabb tranziens válasz (*Geo Share* $\uparrow$) | Nagyobb **jacking-erő** és kanyarodási hasmagasság-emelkedés (aero-veszteség!) | Változtatja a $h_{RC,R} - h_{RC,F}$ roll-tengely dőlést és a TLLTD-t |
| **RC heave-érzékenység ($k_{RC}$)** | $0.5\text{–}1.0$ *(csapat: $1.54$)* | — *(minél közelebb $1.0$-hez vagy alatta, annál stabilabb)* | Nagy $k_{RC}$ esetén aero squatnál összeomlik $h_{RC}$ és eltolódik a balance | Közvetlenül bemenete a `Suspension 2027` dinamikus $h_{RC,\text{dyn}}$ egyenletének! |
| **Anti-Dive ($\text{AD}\%$ @ 65% FBB)** | $15\text{–}35\%$ *(csapat: $92.4\%$)* | Kisebb fékezési orrsüllyedés (stabilabb első szárny / diffúzor CoP) | **Fék-merevedés (*brake hop*)**, kerékblokkolás; **extrém caster- és trail-vándorlás** ($\partial\tau/\partial z_w \propto 1/\text{SVSA}$) | Túl nagy AD rontja a trail-braking visszajelzést és az $A_{RMS}$-t féktávon |
| **Bump Steer ($|\Delta\delta_{\text{toe}}|$ @ $\pm 25\text{ mm}$)** | $< 0.10^\circ$ *(csapat: $1.48^\circ$)* | — *(elöl szigorúan minimalizálandó!)* | Ideges egyenesfutás, bukkanón való elkormányzódás, kiszámíthatatlan fék-stabilitás | Nagy bump steer elválasztja az FBRC-t a KRC-től (Mitchell, 2006) |

![9.3. ábra](../figures/fig_9_3.png)

**9.3. ábra:** A 3D 3-síkos Roll Center szerkesztése és a `b_nokp` csapszeg-lecsatolás hatása a `DAA_Front_Points.xlsx` geometrián (heave $+20\text{ mm}$-en $480\text{ mm}$ FVIC-eltérés), valamint a teljes $h_{RC}(z_w)$ és $(y_{RC}, z_{RC})(\varphi)$ migrációs pályák.

![9.4. ábra](../figures/fig_9_4.png)

**9.4. ábra:** A `DAA_Front_Points.xlsx` oldalnézeti SVIC / Anti-Dive erőhatásvonal-ábrája ($92.4\%$ @ 65% FBB), a berugózás alatti caster- és bump-steer görbék, valamint a 3D Ericson ütközésvizsgálat (a tie-rod és agymotor $-3.042\text{ mm}$-es ütközési állapotának kinagyítása).

---

> **Kapcsolat a csapat MATLAB tervezőláncával (`KinematicTools` & `Optimalization`):**
> - **Analízis és ellenőrzés (`KinematicTools`):** A teljes 3D heave $\times$ steer $\times$ roll megoldók az [Axle_DAA_Front.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/Axle_DAA_Front.m) (`kt_daa_axle.m`) és [Axle_Multilink_Front.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/Axle_Multilink_Front.m) (`kt_ml_axle.m`) belépési pontokon futnak. A 5×6-os SVD kényszer-Jakobi és a `b_nokp` csapszeg-lecsatolás a [kt_ic_jacobian.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_ic_jacobian.m#L55-L123), a 3-síkos 3D Roll Center a [kt_rc_3d.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_rc_3d.m#L29-L53), a Multilink csavartengely-csapgeometria a [kt_ml_wheel_params.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_ml_wheel_params.m#L18-L51), az Anti-Dive/Anti-Squat a [kt_anti_pitch.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_anti_pitch.m#L10-L28), az Ericson-féle ütközésvizsgálat pedig a [kt_collision_check.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_collision_check.m#L40-L74) modulban található.
> - **Automatikus rudazat-optimalizálás (`Optimalization`):** A feltárt kinematikai hibák (hosszú FVSA, magas $h_{RC}$, $92\%$ Anti-Dive, $1.48^\circ$ bump steer, tie-rod–motor ütközés) szimultán kijavítását az [opt_run_linkage.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_run_linkage.m#L47-L87) (3-fokozatú durva–közepes–finom rácson futó hibrid Gauss-Newton + SQP optimalizáló, `opt_hybrid_racing.m`) és az [opt_sweep_kinematics.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_sweep_kinematics.m#L24-L45) végzi, kemény ütközési és csomagolási kényszerekkel (`opt_collision_check.m`), az előjeles Milliken Ackermann célfüggvény alapján. Az optimalizált $h_{RC}, k_{RC}$ és $MR(z)$ értékek közvetlenül visszacsatolódnak a `Suspension 2027` járműdinamikai modellbe (lásd 10. fejezet).

---

### Hivatkozott források (9. fejezet)
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.2–4.5: Mobility Analysis & Independent Suspension Systems (pp. 182–198).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 5–6: `KinematicTools` 5-rudas Jakobi IC, `b_nokp` csapszeg-lecsatolás, 3D RC és `Optimalization` modulok.
- **George, S. & Ray, S. (2018):** *Kinematic Analysis of Spatial Multi-Link Suspensions — Roll Center Calculation using the Screw Axis Offset Method*, Master's Thesis, Chalmers University of Technology, Department of Mechanics and Maritime Sciences (Ch. 2.4–2.5, Ch. 3.5, Ch. 4.1–4.2, pp. 9–30).
- **Heo, J.-H., Lee, U.-K. & Lee, S.-H. (2009):** *Development of a method to compute the kingpin axis using screw axis theory based on suspension-parameter-measuring device data*, Proc. IMechE Part D: Journal of Automobile Engineering, 223(4), pp. 519–532 (DOI: 10.1243/09544070JAUTO1004).
- **Kádár, L., Varga, F. & Kőfalusi, P. (2014):** *Közúti járműrendszerek szerkezettana*, TÁMOP-4.1.2.A MSc tananyag — 4. fejezet: A futóművek jellemző paraméterei (pp. 100–126) és 5.3. fejezet: Független és Multilink kerékfelfüggesztések (pp. 141–163).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology (TU/e).
- **Lee, U.-K. & Ahn, B.-E. (1993):** *A Method to Analyze "The Imaginary Kingpin Axis" in Multi-Link Type Suspension Systems*, SAE Technical Paper (SP-952: Vehicle Suspension and Steering Systems), Detroit, MI.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 17: Suspension Geometry & Ch. 19: Steering Systems.
- **Mitchell, W. C. (2006):** *Force-Based Roll Centers and an Improved Kinematic Roll Center*, SAE Technical Paper 2006-01-3617, Motorsports Engineering Conference & Exhibition, Dearborn, MI (pp. 1–11).
- **Mitchell, W. C. (2007):** *Roll Center — Myths and Reality*, Wm. C. Mitchell Software Technical Note (pp. 1–6).
- **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis, Eindhoven University of Technology (TU/e) — Ch. 1, Ch. 3–4, Ch. 6 (pp. 1–56).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design — Step by Step Suspension Kinematics Design*, OptimumG / Formula Student Symposium Győr (Slides 2–55).
- **Simionescu, P. A. & Beale, D. (2002):** *Synthesis and analysis of the five-link rear suspension system used in automobiles*, Mechanism and Machine Theory, 37(9), pp. 815–832.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME Gépészmérnöki Kar, Műszaki Mechanikai Tanszék — 7. fejezet: Futóműkinematika (pp. 65–105).
- **Veneri, M. & Massaro, M. (2020):** *The effect of Ackermann steering on the performance of race cars*, Vehicle System Dynamics, DOI: 10.1080/00423114.2020.1730917 (pp. 1–22).
