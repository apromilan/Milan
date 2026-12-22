# 3. fejezet: Csatolt járműdinamika és terhelésátadás (Roll, Pitch, Yaw)

A 2. fejezetben igazoltuk, hogy a gumiabroncs terhelésérzékenysége miatt egy tengely eredő oldalerő-kapacitása négyzetesen csökken az oldalirányú terhelésátadással ($\Delta F_{y,\text{veszt}} \propto -\Delta F_z^2$). Ebből egyenesen következik, hogy a jármű dinamikai egyensúlyát — az alul- és túlkormányozottságot, a kanyarbejárati reakciókészséget és a tapadási határon való uralhatóságot — az határozza meg, **hogyan és milyen időbeli lefutással oszlik meg a terhelésátadás a négy kerék között**.

Ebben a fejezetben első elvekből vezetjük le a hosszirányú és oldalirányú terhelésátadás három fizikai útvonalát, a véges torziós merevségű váz ($K_{\text{ch}}$) csatoló hatását az LLTD/TLLTD arányra, valamint az állandósult és tranziens egyensúly elemzésének két alapvető eszközét: a lineáris biciklimodellt és a nemlineáris **Milliken Moment Method (MMM)** diagramot.

---

## 3.1 Hosszirányú és oldalirányú terhelésátadás mechanikája

### 3.1.1 Hosszirányú terhelésátadás (Pitch-csatolás)

Fékezéskor ($a_x < 0$) és gyorsításkor ($a_x > 0$) a jármű súlypontjában ébredő $-m a_x$ tehetetlenségi erő a talajtól $h_{CG}$ magasságban hat, így az $Y$-tengely körül bólintó nyomatékot kelt. A talajjal való érintkezési pontokra felírt nyomatéki egyensúlyból a két tengely közötti teljes hosszirányú terhelésátadás (Guiggiani, 2014, Ch. 3.7.1, p. 65; Milliken & Milliken, 1995, Ch. 18):

$$\Delta F_{z,x} = \frac{m a_x h_{CG}}{L}$$

Így az első és hátsó tengelyek teljes normálterhelése (aerodinamikai leszorítóerővel együtt):

$$F_{z,F} = m g \frac{b}{L} - \frac{m a_x h_{CG}}{L} + F_{z,\text{aero},F}, \qquad F_{z,R} = m g \frac{a}{L} + \frac{m a_x h_{CG}}{L} + F_{z,\text{aero},R}$$

*Fizikai megjegyzés:* A teljes $\Delta F_{z,x}$ **független** a felfüggesztés rugómerevségétől és az anti-dive/anti-squat geometriától! Az anti-geometria (9.3.4. alfejezet) kizárólag azt határozza meg, hogy e terhelésátadás mekkora hányada adódik át közvetlenül a lengőkarokon (bólintás nélkül), és mekkora hányada a rugókon keresztül (bólintással).

### 3.1.2 Az oldalirányú terhelésátadás három fizikai komponense

Kanyarodáskor ($a_y$ oldalgyorsulás) a jármű teljes oldalirányú terhelésátadása a teljes járműre felírt nyomatéki egyensúly alapján (azonos nyomtávnál $T_F = T_R = T$) szintén kizárólag a fő geometriától függ: $\Delta F_{z,y,\text{tot}} = \frac{m a_y h_{CG}}{T}$. Azonban a futóműtervezés kulcsa az, hogy ez a teljes összeg **hogyan oszlik meg az első és hátsó tengely között**. A fizikailag pontos felbontás három komponensre tagolja az oldalirányú terhelésátadást mindkét tengelyen (Milliken & Milliken, 1995, Ch. 18; Mitchell, 2007, pp. 1–4; Szűcs, 2018, Eqs. 4.10–4.19, p. 6):

1. **Rugózatlan tömeg terhelésátadása ($\Delta F_{z,\text{NSM}}$ — azonnali, dőlés nélkül):**
   A két kerék, fék, agymotor és a lengőkarok külső fele közvetlenül a gumiabroncsokon keresztül adja át oldalerejét:
   $$\Delta F_{z,\text{NSM},F} = \frac{2 m_{NSM,F}\, a_y\, h_{NSM,F}}{T_F}, \qquad \Delta F_{z,\text{NSM},R} = \frac{2 m_{NSM,R}\, a_y\, h_{NSM,R}}{T_R}$$

2. **Geometriai (kinematikai) terhelésátadás ($\Delta F_{z,\text{geom}}$ — azonnali, lengőkarokon át):**
   A rugózott tömegre ható $F_{y,SM} = m_{SM} a_y$ oldalerőt áthelyezzük a tengely **Roll Centerébe** ($h_{RC}$). A Mitchell-féle „seprűnyél-analógia” (Mitchell, 2007, p. 1) szemléletesen mutatja: a ferde lengőkar-hatásvonal mentén a talajtól $h_{RC}$ magasságban átadott oldalerő a rugók megmozdítása *nélkül*, közvetlenül a rudazatban ébredő erők révén ad át függőleges terhelést:
   $$\Delta F_{z,\text{geom},F} = \frac{m_{SM}\, w_{F,SM}\, a_y\, h_{RC,F}}{T_F}, \qquad \Delta F_{z,\text{geom},R} = \frac{m_{SM}\, (1 - w_{F,SM})\, a_y\, h_{RC,R}}{T_R}$$

3. **Elasztikus (rugózott) terhelésátadás ($\Delta F_{z,\text{elas}}$ — késleltetett, rugókon és ARB-n át):**
   A rugózott tömeg súlypontja a roll-tengely ($h_{RA} = h_{RC,R} + (h_{RC,F} - h_{RC,R})\frac{b}{L}$) fölött $\Delta z_{RA} = h_{SM} - h_{RA}$ távolságra van, ezért $M_{\text{roll}}$ billentőnyomatékot kelt:
   $$M_{\text{roll}} = m_{SM}\, a_y\, (h_{SM} - h_{RA}) + m_{SM}\, g\, (h_{SM} - h_{RA})\sin\varphi$$
   *(Kis dőlésszögnél, $\varphi \approx 0.6\text{–}1.2^\circ$, a gravitációs $m_{SM} g \Delta z_{RA}\sin\varphi$ tag jellemzően a teljes nyomaték $<2\%$-a, a csapat `sd_core_model.m` modelljében a fő tag $M_{\text{roll}} = m_{SM} a_y \Delta z_{\text{dyn}}$.)* Ezt a nyomatékot az első és hátsó tengelyek effektív roll-merevsége ($K_{\varphi,F}, K_{\varphi,R}$) és a váz torziós merevsége ($K_{\text{ch}}$) osztja szét (lásd 3.2. alfejezet):
   $$\Delta F_{z,\text{elas},F} = \frac{M_{\varphi,F}}{T_F}, \qquad \Delta F_{z,\text{elas},R} = \frac{M_{\varphi,R}}{T_R}, \qquad M_{\varphi,F} + M_{\varphi,R} = M_{\text{roll}}$$

A teljes tengelyszintű terhelésátadás tehát $\Delta F_{z,F} = \Delta F_{z,\text{NSM},F} + \Delta F_{z,\text{geom},F} + \Delta F_{z,\text{elas},F}$ (és analóg módon hátul).

### 3.1.3 Azonnali vs. késleltetett terhelésátadás (*Geo Share*) — számpélda a csapat autójára

A tranziens kormányválasz szempontjából kulcsfontosságú a **késedelem nélkül átadódó terhelésátadási hányad** (*Geometric + NSM Share*):

$$\text{GEO\_SHARE} = \frac{\Delta F_{z,\text{geom},F} + \Delta F_{z,\text{geom},R} + \Delta F_{z,\text{NSM},F} + \Delta F_{z,\text{NSM},R}}{\Delta F_{z,F} + \Delta F_{z,R}} \times 100\%$$

**Számpélda a csapat alapmodelljére (`sd_params_io.m`, statikus RC-kkel, $a_y = 2.0\,g = 19.62\text{ m/s}^2$):**
- $m_{SM} = 212.67\text{ kg}$, $m_{NSM,F} = m_{NSM,R} = 10.45\text{ kg}$, $w_F = 0.50$, $T_F = T_R = 1.20\text{ m}$, $h_{SM} = 0.290\text{ m}$, $h_{NSM} = 0.193\text{ m}$, $h_{RC,F} = 0.040\text{ m}$, $h_{RC,R} = 0.060\text{ m}$:
  - $\Delta F_{z,\text{NSM},F} = \Delta F_{z,\text{NSM},R} = \frac{2 \cdot 10.45 \cdot 19.62 \cdot 0.193}{1.20} = \mathbf{65.95\text{ N}}$ (összesen $131.9\text{ N}$);
  - $\Delta F_{z,\text{geom},F} = \frac{212.67 \cdot 0.50 \cdot 19.62 \cdot 0.040}{1.20} = \mathbf{69.54\text{ N}}$, $\Delta F_{z,\text{geom},R} = \mathbf{104.31\text{ N}}$ (összesen $173.85\text{ N}$);
  - $h_{RA} = 0.050\text{ m} \Rightarrow h_{SM} - h_{RA} = 0.240\text{ m} \Rightarrow M_{\text{roll}} = 1001.4\text{ Nm} \Rightarrow \Delta F_{z,\text{elas},\text{tot}} = \mathbf{834.5\text{ N}}$;
  - Teljes átadás: $1140.3\text{ N}$, amelyből **`GEO_SHARE` $= 26.8\%$** adódik át azonnal, míg $73.2\%$ a rugó–lengéscsillapító–ARB rendszeren keresztül, a roll-dinamika időállandójával!

![3.1. ábra](../figures/fig_3_1.png)

**3.1. ábra:** Az oldalirányú terhelésátadás három fizikai útvonalának szabadtest-ábrája ($\Delta F_{z,\text{NSM}}$, $\Delta F_{z,\text{geom}}$, $\Delta F_{z,\text{elas}}$) és a késedelem nélküli vs. rugózott terhelésátadás időbeli felfutása lépcsős bekormányzáskor.

---

## 3.2 Váz torziós merevség ($K_{\text{ch}}$) és terhelésátadási elosztás (LLTD / TLLTD)

### 3.2.1 A kétcsomópontos torziós egyensúlyi modell levezetése

Merev váz feltételezésével ($K_{\text{ch}} \to \infty$) az első és hátsó tengely azonos $\varphi$ szögben dől, így az elasztikus roll-nyomaték tisztán a tengelyszintű roll-merevségek arányában oszlik meg:

$$\text{MN} = \frac{K_{\varphi,F}}{K_{\varphi,F} + K_{\varphi,R}} \times 100\%$$

Valós Formula Student vázaknál (térhálós csőváz: $K_{\text{ch}} \approx 1500\text{–}3000\text{ Nm/}^\circ$; karbon monocoque: $K_{\text{ch}} \approx 3000\text{–}8000\text{ Nm/}^\circ$) azonban a váz elcsavarodik az első és hátsó bekötési sík között: $\varphi_F \ne \varphi_R$ (Deakin et al., 2000, SAE 2000-01-3554, pp. 107–114; Thompson et al., 1998, SAE 983051, pp. 93–106). Bontsuk szét a billentőnyomatékot az első és hátsó tengelyre lokálisan jutó bemeneti nyomatékokra:

$$M_{\text{in},F} = m_{SM}\, w_{F,SM}\, a_y\, (h_{SM} - h_{RC,F}), \qquad M_{\text{in},R} = m_{SM}\, (1 - w_{F,SM})\, a_y\, (h_{SM} - h_{RC,R})$$

Jelölje $T_{\text{ch}} = K_{\text{ch}}(\varphi_F - \varphi_R)$ az első tengely felől a hátsó tengely felé a vázon keresztül átadott torziós nyomatékot. A két csomópont nyomatéki egyensúlya:

$$K_{\varphi,F}\varphi_F + T_{\text{ch}} = M_{\text{in},F}, \qquad K_{\varphi,R}\varphi_R - T_{\text{ch}} = M_{\text{in},R}$$

Kifejezve $\varphi_F = (M_{\text{in},F} - T_{\text{ch}})/K_{\varphi,F}$ és $\varphi_R = (M_{\text{in},R} + T_{\text{ch}})/K_{\varphi,R}$, majd behelyettesítve $\varphi_F - \varphi_R = T_{\text{ch}}/K_{\text{ch}}$-ba, zárt alakban megkapjuk a vázon átmenő csavarónyomatékot:

$$T_{\text{ch}} = \frac{\dfrac{M_{\text{in},F}}{K_{\varphi,F}} - \dfrac{M_{\text{in},R}}{K_{\varphi,R}}}{\dfrac{1}{K_{\text{ch}}} + \dfrac{1}{K_{\varphi,F}} + \dfrac{1}{K_{\varphi,R}}}$$

Ebből az első tengely tényleges **elasztikus terhelésátadási aránya (LLTD / `MD`)** és a **teljes oldalirányú terhelésátadási arány (TLLTD / `TLTD`)**:

$$\text{LLTD}_{\text{elas}} = \frac{M_{\text{in},F} - T_{\text{ch}}}{M_{\text{roll}}} \times 100\%, \qquad \text{TLLTD} = \frac{\Delta F_{z,F}}{\Delta F_{z,F} + \Delta F_{z,R}} \times 100\%$$

### 3.2.2 Mennyi váz torziós merevség „elég”?

A fenti képletből két kritikus mérnöki határeset olvasható le (Deakin et al., 2000, SAE 2000-01-3554; Thompson et al., 1998, SAE 983051, p. 104):
- Ha $K_{\text{ch}} \to 0$ (lágy váz): $T_{\text{ch}} \to 0$, így **az elasztikus terhelésátadás minden tengelyen megragad a lokális $M_{\text{in},F} / M_{\text{roll}}$ aránynál** — bármennyire is keményítjük az első vagy hátsó ARB-t, a futómű elveszíti a hangolhatóságát!
- Ha $K_{\text{ch}} \gg K_{\varphi,\text{tot}}$ (jellemzően **$K_{\text{ch}} \ge 5\text{–}10 \times (K_{\varphi,F} + K_{\varphi,R})$**): az effektív roll-merevség és a kerékdőlés-válasz $3\%$-on belül közelíti a végtelenül merev váz viselkedését (Thompson et al., 1998, p. 104). A csapat `sd_params_io.m` modelljében `K_chassis_deg = 3500 Nm/deg`, míg a soros gumiabroncsokkal csökkentett össz-rollmerevség tipikusan $700\text{–}1000\text{ Nm/}^\circ$ ($K_{\text{ch}} / K_{\varphi,\text{tot}} \approx 3.5\text{–}5.0$), ami már stabil, kiszámítható ARB-hangolhatóságot biztosít, de a váz csavarodását még érdemes pontosan modellezni.

![3.2. ábra](../figures/fig_3_2.png)

**3.2. ábra:** Első–váz–hátsó torziós rugómodell ($K_{\varphi,F} \leftrightarrow K_{\text{ch}} \leftrightarrow K_{\varphi,R}$) és az elérhető TLLTD hangolási ablak szűkülése csökkenő $K_{\text{ch}}$ esetén.

---

## 3.3 Állandósult és tranziens egyensúly: Biciklimodell és Milliken Moment Method (MMM)

### 3.3.1 A lineáris 2-DOF biciklimodell és az alulkormányozottsági gradiens ($K_{US}$)

Kis oldalgyorsulásokon ($a_y < 0.4\,g$, lineáris gumiabroncs-tartomány) a síkbeli mozgás két szabadságfokkal — oldalirányú sebességgel ($v_y$, ill. jármű-kúszási szöggel $\beta = v_y/v_x$) és legyezési szögsebességgel ($r = \dot{\psi}$) — írható le (Rajamani, 2006, Ch. 2.3, pp. 27–33; Pacejka, 2006, Ch. 1.3.2, pp. 23–37):

$$m (\dot{v}_y + v_x r) = F_{y,F} + F_{y,R}, \qquad I_{zz} \dot{r} = a F_{y,F} - b F_{y,R}$$

Lineáris gumikkal ($F_{y,F} = C_{\alpha F}\alpha_F$, $F_{y,R} = C_{\alpha R}\alpha_R$, ahol $\alpha_F = \delta - \frac{v_y + a r}{v_x}$, $\alpha_R = -\frac{v_y - b r}{v_x}$) állandósult $R$ sugarú kanyarodásnál ($\dot{v}_y = 0, \dot{r} = 0, r = v_x / R, a_y = v_x^2 / R$) megkapjuk az alapvető **kormányzási egyenletet**:

$$\delta = \frac{L}{R} + K_{US}\, \frac{a_y}{g}, \qquad K_{US} = \frac{W_F}{C_{\alpha F}} - \frac{W_R}{C_{\alpha R}} \quad [\text{rad}/g]$$

ahol $W_F = m g (b/L)$ és $W_R = m g (a/L)$ a statikus tengelyterhelések.
- **$K_{US} > 0$ (Alulkormányozott — *Understeer*):** növekvő $a_y$-nál nagyobb kormányszög kell ($\alpha_F > \alpha_R$); a jármű minden sebességnél stabil; a **karakterisztikus sebesség** $v_{\text{char}} = \sqrt{g L / K_{US}}$ az a sebesség, ahol a kormányszög-igény az Ackermann-szög ($L/R$) kétszerese.
- **$K_{US} = 0$ (Semleges — *Neutral Steer*):** $\delta = L/R$ sebességtől függetlenül.
- **$K_{US} < 0$ (Túlkormányozott — *Oversteer*):** a jármű a **kritikus sebesség** $v_{\text{crit}} = \sqrt{-g L / K_{US}}$ felett dinamikusan instabillá válik (megpördül).

### 3.3.2 Nemlineáris határegyensúly: a Milliken Moment Method (MMM)

Versenykörülmények között ($a_y \approx 1.5\text{–}2.5\,g$) a gumiabroncsok mélyen a nemlineáris, telítődő tartományban üzemelnek, ezért a lineáris $K_{US}$ már nem elegendő. A teljes nemlineáris, 4-kerekű, terhelésátadással és Magic Formula gumimodellel felépített jármű állapotterét a **Milliken Moment Method (MMM / Yaw Moment Diagram)** térképezi fel (Milliken & Milliken, 1995, Ch. 8; Pacejka, 2006, Ch. 1.3.5; Szűcs, 2018, pp. 1–9).

Állandó $v_x$ sebességen végigsöpörve a kormányszög ($\delta$) és a jármű-kúszási szög ($\beta$) párosain, minden pontban kiszámítjuk a négy kerék normálterhelését (statikus + NSM + geom + elas + aero), kúszási szögét, majd az eredő oldalgyorsulást ($A_y = \sum F_{y,i}/m$) és a legyezési nyomatékot ($N_z = \sum (x_i F_{y,i} - y_i F_{x,i})$, ill. dimenziótlanítva $C_N = N_z / (m g L)$). A kapott gyémánt alakú burkológörbéről **négy alapvető mérnöki mutató** olvasható le közvetlenül (Szűcs, 2018, 3. fej., Figs. 1–6, pp. 2–4):

1. **Tapadás (*Grip*):** A diagram jobb csúcsán elérhető maximális oldalgyorsulás ($A_{y,\max}$).
2. **Egyensúly (*Balance*):** A maximális $A_y$ csúcspontban fennálló maradék legyezési nyomaték ($N_z(A_{y,\max})$): ha $N_z < 0$ $\rightarrow$ **alulkormányozott** (az első gumik telítődtek előbb); ha $N_z = 0$ $\rightarrow$ **semleges** (mindkét tengely egyszerre éri el a határt $\Rightarrow$ maximális kihasználható $A_y$!); ha $N_z > 0$ $\rightarrow$ **túlkormányozott** (a hátsó tengely telítődött előbb, és a maximális $A_y$ csak instabil kifordulási nyomatékkal érhető el).
3. **Irányíthatóság (*Control*):** Az origó környezetében egységnyi kormányszögre eső legyezési nyomaték: $\left.\frac{\partial N_z}{\partial \delta}\right|_{\beta=0}$ (milyen gyorsan és határozottan reagál az autó a kormánymozdulatra kanyarbejáraton).
4. **Stabilitás (*Stability*):** Az origó környezetében egységnyi jármű-kúszási szögre eső visszatérítő legyezési nyomaték: $\left.\frac{\partial N_z}{\partial \beta}\right|_{\delta=0}$. Negatív értéke jelenti a stabilitást (ha a hátulja megcsúszik, visszatérítő nyomaték keletkezik). Szűcs (2018, 5. fej., p. 8) kimutatta, hogy a sebesség, a **hátsó kerékösszetartás (toe / bump steer)** és a tömegeloszlás gyakorolja a legnagyobb hatást a *Control* és *Stability* mutatókra!

![3.3. ábra](../figures/fig_3_3.png)

**3.3. ábra:** Milliken Moment Method ($C_N$ vs. $A_y$) diagram alul-, semleges és túlkormányozott Formula Student autóra, bejelölve a Grip, Balance, Control és Stability mutatókat.

### 3.3.3 Kanyarfázisok csatolt egyensúlya (Kanyarbejárat – Apex – Kanyarkijárat)

A futóművet soha nem szabad kizárólag állandósult Skidpad-egyensúlyra (apex) hangolni, mert a három kanyarfázisban eltérő a csatolt pitch–roll–yaw terheléseloszlás:
- **Kanyarbejárat (*Corner Entry*, fékezés + bekormányzás):** Előre tolódó $\Delta F_{z,x}$ megnöveli az első tapadást és leterheli a hátsót $\rightarrow$ hajlam a bejárati túlkormányozottságra! Ezt a hátsó stabil toe-in (és kontrollált bump steer), a megfelelő fék-balansz, valamint az első low-speed bump / hátsó low-speed rebound csillapítás tartja kordában.
- **Kanyarközép (*Mid-Corner / Apex*):** Tiszta $a_y$; itt az állandósult **TLLTD** (jellemzően **$48\text{–}55\%$** FS aero autónál, enyhén alulkormányozott biztonsági tartalékkal) és a camber-megtartás dönt.
- **Kanyarkijárat (*Corner Exit*, gázadás + kiegyenesítés):** Hátra tolódó $\Delta F_{z,x}$ leterheli az első tengelyt $\rightarrow$ hajlam a kijárati alulkormányozottságra (4WD torque vectoringgel hatékonyan kompenzálható!).

#### 3.1. táblázat — Csatolt járműdinamikai paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **TLLTD (első roll-merevség arány, pl. keményebb első ARB)** | Stabilabb, alulkormányozottabb határegyensúly (MMM *Balance* negatívabb); kiszámíthatóbb pilótának | Csökken az első tengely csúcs-tapadása ($\Delta F_{z,F}^2$ veszteség nő); kevésbé éles bekormányzás | Ha túl magas ($>58\%$), a belső első kerék elemelkedhet fékezéskor/kanyarodáskor |
| **Roll Center magasság ($h_{RC}$)** | Nagyobb `GEO_SHARE` (gyorsabb tranziens reakció); kisebb dőlőnyomaték ($M_{\text{roll}} \downarrow$) és dőlésszög ($\varphi \downarrow$) | Nő a jacking-erő ($F_{\text{jack}} \propto h_{RC}$) és a hasmagasság-emelkedés kanyarodáskor; érzékenyebb RC-migráció | Ha $h_{RC,F}$ nő $h_{RC,R}$-hez képest $\rightarrow$ nő $\Delta F_{z,\text{geom},F}$ $\rightarrow$ alulkormányozottabb egyensúly! |
| **Váz torziós merevség ($K_{\text{ch}}$)** | Pontosabb, lineárisabb ARB/rugó hangolhatóság (LLTD nem „ragad” a tömegeloszláshoz); pontosabb camber-kontroll | Nő a váztömeg ($m_{SM} \uparrow$) és a gyártási komplexitás | $K_{\text{ch}} > 8\text{–}10\,K_{\varphi,\text{tot}}$ fölött csökkenő hozadék (Thompson et al., 1998) |
| **Hátsó toe-in ($\delta_{\text{toe},R} < 0$)** | Jelentősen növeli a fékezési és kanyarbejárati stabilitást (MMM *Stability* javul) | Csökkenti a fordulékonyságot (*Control* csökken); növeli a gördülési ellenállást és gumikopást | Hátsó bump-steer (reboundnál toe-out) fékezéskor drámaian rontja a stabilitást (Szűcs, 2018) |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> A 3.1–3.2. alfejezet összes egyenlete közvetlenül a [Suspension 2027/lib/sd_core_model.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L141-L229) (`model_mech` és `roll_state`) fizikai magjában fut: a nemlineáris `fzero` egyensúlykereső megoldja a véges $K_{\text{ch}}$ torziós egyensúlyt, kiszámítja a merev (`MN`), a rugalmas (`MD`) és a teljes (`TLTD`) elosztást, valamint a `GEO_SHARE` arányt. A csapat célablaka (`sd_params_io.m`): `TLTD_RANGE = [48, 55] %`, `MN_RANGE = [45, 60] %`, `PHI_RANGE_DEG = [0.60, 1.20] deg`.

---

### Hivatkozott források (3. fejezet)
- **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Springer — Ch. 3.7–3.8 (pp. 65–80).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 5, Ch. 8, Ch. 18.
- **Mitchell, W. C. (2007):** *Roll Center — Myths and Reality*, Wm. C. Mitchell Software, pp. 1–6.
- **Pacejka, H. B. (2006):** *Tyre and Vehicle Dynamics* (2nd ed.), Butterworth-Heinemann — Ch. 1.3 (pp. 16–55).
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 2.3 (pp. 27–35).
- **Szűcs, G. (2018):** *Generating MMM diagram for defining the safety margin of self driving cars*, IOP Conf. Ser.: Mater. Sci. Eng. 393, 012128, pp. 1–11.
- **Thompson, L. L., Soni, P. H., Raju, S. & Law, E. H. (1998):** *The Effects of Chassis Flexibility on Roll Stiffness of a Winston Cup Race Car* (SAE 983051), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 93–106.
