# 1. fejezet: Kiindulási járműarchitektúra és Formula Student csomagolási paraméterek

A futóműtervezés egyik leggyakoribb és legköltségesebb mérnöki hibája, ha a csapat azonnal a lengőkarok bekötési pontjainak (hardpoints) vagy a rugómerevségeknek a kiválasztásával kezdi a munkát. A futómű ugyanis **nem önálló cél**, hanem egy csatolt fizikai alrendszer, amelynek feladata a gumiabroncsok lehető legkedvezőbb üzemállapotban tartása a jármű fő architektúrális keretfeltételei — a tengelytáv ($L$), a nyomtáv ($T_F, T_R$), a tömeg ($m$), a súlypont-pozíció ($a, b, h_{CG}$) és a tehetetlenségi nyomatékok ($I_{xx}, I_{yy}, I_{zz}$) — által kijelölt határokon belül (Rouelle, 2015, 2–3. dia; Milliken & Milliken, 1995, Ch. 18).

Ebben a fejezetben első elvekből vezetjük le, hogyan szabják meg a Formula Student dinamikus versenyszámok és szabályzati korlátok a jármű kiindulási architektúráját, és milyen számszerűsíthető kompromisszumok (trade-offok) mentén rögzíthetők az alapvető járműparaméterek még azelőtt, hogy egyetlen kinematikai vagy rugó–csillapító szimuláció elindulna.

---

## 1.1 Formula Student dinamikus versenyszámok és teljesítménycélok

### 1.1.1 Skidpad, Acceleration, Autocross és Endurance fizikai profilja

A Formula Student versenyeken a dinamikus pontszámok négy, egymástól eltérő járműdinamikai üzemmódot tesztelő versenyszámból adódnak össze. Egy versenyképes futómű-architektúrának nem egyetlen szélsőséges munkapontra, hanem a négy szám súlyozott fizikai profiljára kell optimalizálva lennie (Szűcs, 2015, 1.1. fej., 1–3. o.; Szűcs, 2024, 1. fej., 6–30. o.):

1. **Acceleration (75 m egyenes gyorsulás):** Tiszta hosszirányú tapadás ($F_x$) és hosszirányú terhelésátadás ($\Delta F_{z,x}$). A sebességtartomány $0\text{–}115\text{ km/h}$, a csúcs hosszirányú gyorsulás 4WD elektromos autónál $a_x \approx 1.5\text{–}2.0\,g$. Kritikus a hátsó tengely anti-squat geometriája, a hosszirányú tömegeloszlás ($w_F$) és a gumiabroncs hosszirányú csúszás-karakterisztikája ($\kappa$).
2. **Skidpad (nyolcas alakú, $R_c = 9.125\text{ m}$ középponti sugarú körpálya):** Tiszta állandósult kanyarodás (*steady-state cornering*). A haladási sebesség alacsony ($v \approx 40\text{–}48\text{ km/h}$), így az aerodinamikai leszorítóerő mérsékelt ($F_{z,\text{aero}} \propto v^2$), viszont a jármű tartósan maximális oldalgyorsuláson ($a_y \approx 1.6\text{–}2.2\,g$) üzemel. A teljesítményt dominánsan a mechanikai tapadás, a súlypontmagasság ($h_{CG}$), a nyomtáv ($T$), a dőlés alatti kerékdőlés-megtartás (camber control) és a semleges/enyhén alulkormányozott állandósult egyensúly határozza meg (Adams, 1993, Ch. 1, p. 5; Szűcs, 2015, 4.6.1. fej., 41–43. o.).
3. **Autocross (~800–1200 m, egy mért kör):** Szűk visszafordítók (minimális külső sugár $4.5\text{ m}$, pályaszélesség $3.0\text{–}3.5\text{ m}$), szlalomok (bójatávolság min. $7.2\text{ m}$), rövid egyenesek ($v_{\max} \approx 90\text{–}115\text{ km/h}$). Dominál a **tranziens** dinamika: gyors irányváltásoknál a kis legyezési tehetetlenség ($I_{zz}$), a csekély roll-fáziskésés, a kombinált fékezés–bekormányzás (*trail braking*) és a hideg/gyorsan bemelegedő gumiabroncs-tapadás a döntő.
4. **Endurance (22 km, pilótacserével):** Az Autocross-hoz hasonló pályageometria, de 20–25 percen át folyamatos hőterheléssel. Itt a gumiabroncsok termikus egyensúlya (túlmelegedés és nyomásnövekedés elkerülése), a kiszámítható, pilótabarát határon való viselkedés (*drivability*), valamint a mechanikai megbízhatóság és energiahatékonyság kerül előtérbe.

![1.1. ábra](../figures/fig_1_1.png)

**1.1. ábra:** Formula Student dinamikus versenyszámok jellemző működési tartományai a $g\text{–}g$ (oldal- vs. hosszirányú gyorsulás) és a sebesség–kanyarsugár síkon, kiemelve a mechanikai tapadás vs. aerodinamikai leszorítóerő dominanciáját.

### 1.1.2 Köridő-érzékenységi elemzés (*Lap-Time Sensitivity*)

Mielőtt a részletes futómű-paraméterekre térnénk, fizikai érzéket kell szerezni arra vonatkozóan, hogy **mely fő járműparaméter változtatása mennyit ér köridőben** egy tipikus Formula Student pályán. A legalsó modellezési szint a **kvázi-stacioner tömegpont-modell** (*point-mass lap-time simulation*, pl. OptimumLap), amelyben a járművet egyetlen $m$ tömegű pontként kezeljük, amelyre függőlegesen a gravitációs erő és az aerodinamikai leszorítóerő, a síkban pedig a súrlódási ellipszissel korlátozott gumiabroncs-erők és a légellenállás hatnak (Szűcs, 2015, 3. fej., 21–25. o.):

$$F_{z,\text{tot}}(v) = m g + \frac{1}{2}\rho C_L A v^2$$

$$a_{y,\max}(v) = \mu_y \left(g + \frac{\rho C_L A}{2 m} v^2\right), \qquad a_{x,\text{fék},\max}(v) = \mu_x \left(g + \frac{\rho C_L A}{2 m} v^2\right) + \frac{\rho C_D A}{2 m} v^2$$

A fenti egyenletek fizikai tartalma azonnal rámutat egy alapvető FS-törvényszerűségre: a gumiabroncs súrlódási tényezője ($\mu_y, \mu_x$) **minden sebességnél** lineárisan skálázza a tapadást, míg az aerodinamikai leszorítóerő ($\frac{\rho C_L A}{2m} v^2$) a sebesség négyzetével nő, a tömeg ($m$) csökkentése pedig egyszerre növeli a fajlagos aerodinamikai leszorítóerőt ($C_L A / m$) és a gyorsulási teljesítményt ($P / m$, illetve $F_{\text{motor}} / m$).

Szűcs (2015, 3.2. fej., 24–25. o.) a német (FSG) és osztrák (FSA) Formula Student pályákon végzett szisztematikus érzékenységi elemzése (4WD elektromos, 80 kW korlátozott, ~280 kg pilótával) pontosan számszerűsíti, mekkora paraméterváltozás szükséges **1.0 másodperc** köridő-javuláshoz:

| Járműparaméter | FSG érzékenység ($\Delta / 1\text{ s}$) | FSA érzékenység ($\Delta / 1\text{ s}$) | Átlagos érzékenység | Mérnöki következtetés FS-ben |
|---|---:|---:|---:|---|
| **Teljes tömeg ($m$)** | $-76.3\text{ kg}$ | $-108.2\text{ kg}$ | **$-92.2\text{ kg/s}$** | Tömegcsökkentés fontos, de önmagában kisebb hatású, mint a tapadás |
| **Oldalirányú tapadás ($\mu_y$)** | $+0.056$ | $+0.071$ | **$+0.063\text{ /s}$** | **Messze a legérzékenyebb paraméter** ($\sim 3.5\times$ fontosabb $\mu_x$-nél!) |
| **Hosszirányú tapadás ($\mu_x$)** | $+0.130$ | $+0.317$ | **$+0.224\text{ /s}$** | Másodlagos $\mu_y$-hez képest, de 4WD-nél kulcsfontosságú |
| **Leszorítóerő-tényező ($C_L$)** | $+0.574$ | $+0.602$ | **$+0.588\text{ /s}$** | Nagy hozamú, mert FS-ben a légellenállás-büntetés kicsi |
| **Légellenállás-tényező ($C_D$)** | $-3.91$ | $-8.77$ | **$-6.34\text{ /s}$** | Az alacsony végsebesség miatt $C_L$ szinte mindig megéri a $\Delta C_D$-t |
| **Hajtás (4WD vs. 2WD)** | $-6.09\text{ s}$ | $-2.38\text{ s}$ | **$-4.23\text{ s}$** | 4WD egyértelmű köridő-fölény FS pályán (Szűcs, 2015, 2. tábl., 25. o.) |

> **Kritikus módszertani figyelmeztetés — a tömegpont-modell korlátai:** A tömegpont-modell nem ismeri a súlypontmagasságot ($h_{CG}$), a nyomtávot ($T$), a gumiabroncs terhelésérzékenységét ($\mu(F_z)$) és a tehetetlenségi nyomatékokat ($I_{zz}$). Emiatt **alulbecsüli** a tömegcsökkentés valódi hasznát: a valóságban a kisebb $m$ csökkenti a kerekek normálterhelését ($F_z \downarrow$), ami a gumiabroncs terhelésérzékenysége miatt növeli az effektív súrlódási tényezőt ($\mu_y(F_z) \uparrow$), így a tömegcsökkentés közvetetten a legérzékenyebb $\mu_y$ csatornán keresztül is gyorsítja az autót! (Lásd részletesen a 2.2. alfejezetben.)

### 1.1.3 Szabályzati peremfeltételek és statikus borulási stabilitás (*Tilt Test*)

A Formula Student szabályzat (FSAE / FSG Rules) három alapvető geometriai és stabilitási peremfeltételt rögzít a futómű-architektúra számára (Szűcs, 2015, 4.1. fej., 27. o.):

1. **Minimális tengelytáv (Rule T2.3):** $L \ge 1525\text{ mm}$ ($60\text{ inch}$), egyenesbe állított kerekek kontaktfolt-középpontjai között mérve.
2. **Nyomtáv-arány (Rule T2.4):** A keskenyebb tengely nyomtávja nem lehet kisebb a szélesebb tengely nyomtávjának $75\%$-ánál: $\min(T_F, T_R) \ge 0.75\,\max(T_F, T_R)$.
3. **Borulási stabilitás — Tilt Test (Rule T6.7.2):** A legmagasabb pilótával terhelt járműnek mindkét irányban legalább $\theta_{\text{tilt}} = 60^\circ$-os dőlésszögű billenőasztalon felborulás (belső kerekek elemelkedése) nélkül meg kell állnia. Ezen felül a szabályzat előírja a minimális kerékutat is (jellemzően legalább $\pm 25\text{ mm}$, összesen $50\text{ mm}$ működő rugóút).

**A Tilt Test és a statikus stabilitási faktor ($\text{SSF}$) levezetése:**
Tekintsünk egy $m$ tömegű, merev járművet a $\theta_{\text{tilt}}$ szögű billenőasztalon, szimmetrikus súlyponttal ($y_{CG} = 0$) és $T$ nyomtávval. A súlyerő lejtővel párhuzamos komponense $m g \sin\theta_{\text{tilt}}$, míg a lejtőre merőleges komponens $m g \cos\theta_{\text{tilt}}$. A belső kerekek akkor emelkednek el, amikor a külső kerék érintkezési pontjára felírt nyomatéki egyensúly zérusra csökken:

$$m g \sin\theta_{\text{tilt}} \cdot h_{CG} \le m g \cos\theta_{\text{tilt}} \cdot \frac{T}{2}$$

Átrendezve megkapjuk a **statikus stabilitási faktort** (*Static Stability Factor*, $\text{SSF}$), amely egyben a merev test felborulásához tartozó elméleti oldalgyorsulás ($g$-ben):

$$\text{SSF} = \frac{T}{2 h_{CG}} \ge \tan\theta_{\text{tilt}}$$

A szabályzati $\theta_{\text{tilt}} = 60^\circ$ esetén $\tan 60^\circ = \sqrt{3} \approx 1.732$ (innen a közismert „$\approx 1.7\,g$-s” megfeleltetés), így a merev testre vonatkozó minimális nyomtáv:

$$T_{\min,\text{merev}} = 2 h_{CG} \tan 60^\circ = \frac{2 h_{CG}}{\tan 30^\circ} \approx 3.464\, h_{CG}$$

*Peremfeltételek és valós korrekció:* A fenti képlet merev felfüggesztést és merev gumiabroncsot feltételez. A valóságban a billenőasztalon a rugózott tömeg $\varphi_{\text{tilt}}$ szöggel elfordul a roll-tengely körül, továbbá a külső gumiabroncs benyomódik és oldalirányban elhajlik. Emiatt a súlypont oldalirányban $\Delta y_{CG} \approx (h_{SM} - h_{RA})\sin\varphi_{\text{tilt}} + \delta_{y,\text{tire}}$ értékkel közelebb kerül a külső kerékhez, csökkentve a tényleges borulási erőkart $\frac{T}{2} - \Delta y_{CG}$-re (Dixon, 1996, Ch. 1.7, p. 31; Milliken & Milliken, 1995, Ch. 18). Ha például $h_{CG} = 300\text{ mm}$ (legmagasabb pilótával), a merev határ $T_{\min} = 1040\text{ mm}$ (Szűcs, 2015, 4.5.1. fej., 37. o.); a rugó–gumi rugalmasság miatt azonban a gyakorlatban **legalább $10\text{–}15\%$-os biztonsági tartalék** ($T \ge 1150\text{–}1200\text{ mm}$) szükséges.

### 1.1.4 Tengelytáv ($L$) és nyomtáv ($T_F, T_R$) megválasztása

A nemzetközi Formula Student Germany (FSG 2011–2014, elektromos kategória) mezőnyének statisztikai adatai rendkívül szoros konvergenciát mutatnak (Szűcs, 2015, 4.2. fej., 4. tábl., 27–28. o.):
- **Tengelytáv ($L$):** $1552\text{–}1604\text{ mm}$ átlag ($\sigma \approx 29\text{–}58\text{ mm}$), közel a $1525\text{ mm}$-es szabályzati minimumhoz.
- **Első nyomtáv ($T_F$):** $1199\text{–}1231\text{ mm}$; **hátsó nyomtáv ($T_R$):** $1163\text{–}1186\text{ mm}$.
- **Tengelytáv/nyomtáv arány ($L / T_{\text{átl}}$):** $1.31\text{–}1.33$.
- **Hátsó/első nyomtáv arány ($T_R / T_F$):** $96\text{–}97\%$ — a valamivel keskenyebb hátsó nyomtáv azért kedvelt FS-ben, mert szűk kanyarokban a hátsó tengely kisebb ívsugáron fut (a belső kerék „vágja” az apexet), így kisebb a bójadöntés kockázata (Szűcs, 2015, 28. o.).

A tengelytáv és a nyomtáv megválasztását négy egymással versengő fizikai mechanizmus határozza meg:

1. **Iránystabilitás (lineáris stabilitási faktor):** A lineáris biciklimodell állandósult kanyarodási stabilitási faktora (Milliken & Milliken, 1995, Ch. 5; Szűcs, 2015, 4.4.1. fej., 30. o.):
   $$K_{\text{stab}} = \frac{m (b C_{\alpha R} - a C_{\alpha F})}{L^2 C_{\alpha F} C_{\alpha R}}$$
   *(Megjegyzés: itt $C_{\alpha F}, C_{\alpha R} > 0$ az első és hátsó tengelyek eredő kanyarodási merevségei; $K_{\text{stab}} > 0$ alulkormányozott, $K_{\text{stab}} < 0$ túlkormányozott viselkedést jelent.)* Mivel $K_{\text{stab}} \propto 1/L$ (rögzített $w_F = b/L$ aránynál), a rövidebb tengelytáv érzékenyebbé teszi az autót a súlypont-eltolódásokra: a $1525\text{ mm}$-es szabályzati határ alatt a jármű túlzottan idegessé válhat (Szűcs, 2015, 32. o.).
2. **Hosszirányú terhelésátadás ($\Delta F_{z,x}$):** Fékezéskor és gyorsításkor
   $$\Delta F_{z,x} = \frac{m a_x h_{CG}}{L}$$
   Azonban a reális FS tartományban ($L \in [1525, 1650]\text{ mm}$, $m = 280\text{ kg}$, $h_{CG} = 280\text{ mm}$) az átterhelődés miatti teljes fékerő-veszteség mindössze $203.9\text{ N}$ vs. $175.6\text{ N}$ (a teljes $\sim 4100\text{ N}$ fékerő $<0.7\%$-a), tehát a hosszirányú terhelésátadás önmagában nem indokol hosszú tengelytávot (Szűcs, 2015, 6. tábl., 35. o.).
3. **Oldalirányú terhelésátadás ($\Delta F_{z,y}$):** Kanyarodáskor
   $$\Delta F_{z,y} = \frac{m a_y h_{CG}}{T}$$
   Itt a nyomtáv hatása már **drámai**: $T = 1100\text{ mm}$ és $T = 1350\text{ mm}$ között a terhelésátadás $1048\text{ N}$-ról $854\text{ N}$-ra csökken, amivel a gumiabroncs terhelésérzékenysége miatt a teljes oldalerő-veszteség $914\text{ N}$-ról $624\text{ N}$-ra mérséklődik ($+290\text{ N}$, azaz $\sim +7\%$ nyereség a teljes oldalerőben! — Szűcs, 2015, 8. tábl., 39. o.).
4. **Pálya-helykihasználás és legyezési inercia ($I_{zz}$):** Szűk, $4.5\text{ m}$ külső sugarú és $3.5\text{ m}$ széles visszafordítóban a nyomtáv növelése csökkenti a súlypont által bejárható maximális kanyarsugarat ($R_{\text{eff}} \approx R_{\text{külső}} - T/2 - \Delta_{\text{bizt}}$), egyúttal a $m_{NSM}(T/2)^2$ tagon keresztül növeli $I_{zz}$-t is. A $1150\text{–}1250\text{ mm}$-es tartomány jelenti a praktikus FS optimumot.

![1.2. ábra](../figures/fig_1_2.png)

**1.2. ábra:** Tengelytáv ($L$) és nyomtáv ($T$) hatása az oldalirányú terhelésátadási tapadásveszteségre, a Tilt Test biztonsági tartalékra és a szűk visszafordító effektív kanyarsugarára.

#### 1.1. táblázat — Architektúrális paraméter-érzékenységi és trade-off mátrix ($L$, $T$, $T_R/T_F$)

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Tengelytáv ($L$)** | Nagyobb nagysebességű stabilitás; kisebb $\Delta F_{z,x}$; hosszabb diffúzor / padlólemez; jobb packaging (alacsonyabb $h_{CG}$) | Nő $I_{zz}$ és $I_{yy}$ (lassabb irányváltás); nagyobb fordulókör; hosszabb és nehezebb váz | Kisebb pitch-szög fékezéskor (stabilabb aero rake); azonos $K_{\text{ch}}$ eléréséhez merevebb vázszerkezet kell |
| **Nyomtáv ($T$)** | Jelentősen kisebb $\Delta F_{z,y}$ $\rightarrow$ nagyobb kanyarodási tapadás; nagyobb Tilt Test tartalék; alacsonyabb $h_{CG}$ lehetősége | Szűkebb effektív pálya (bójadöntés veszélye); nő $I_{zz}$ ($m_{NSM}(T/2)^2$); hosszabb lengőkarok (nagyobb kihajlási hossz, tömeg, $C_D$) | Azonos kerékmerevség mellett négyzetesen nő a roll-merevség ($K_\varphi \propto T^2$) és a soros gumi roll-merevség ($K_{\varphi,\text{tire}} = \frac{1}{2} K_{\text{tire}} T^2$)! |
| **Hátsó/első nyomtáv arány ($T_R / T_F < 1$)** | Kisebb bójadöntési esély a kanyar apexén; finomítja az alul-/túlkormányozottságot (hátsó tengelyen nagyobb $\Delta F_{z,y}$) | Ha túl keskeny ($<90\%$), nő a hátsó terhelésátadás $\rightarrow$ kigyorsítási túlkormányozottság | Eltérő első/hátsó $K_{\varphi,\text{tire}}$ miatt módosítja a TLLTD-t és a szükséges hátsó ARB-merevséget |

---

## 1.2 Tömeg, tömegeloszlás, súlypontmagasság és tehetetlenségi nyomatékok

### 1.2.1 Rugózott ($m_{SM}$) és rugózatlan ($m_{NSM}$) tömeg szétválasztása és konzisztens CG-mérleg

A járműdinamikai modellezés első alapelve a teljes járműtömeg (pilótával együtt) fizikai szétválasztása **rugózott tömegre** ($m_{SM}$ — váz, akkumulátor/motor, pilóta, aerodinamikai elemek, belső futómű-elemek) és négy sarki **rugózatlan tömegre** ($m_{NSM,F}, m_{NSM,R}$ — gumiabroncs, felni, kerékagy, féktárcsa, féknyereg, agymotor/bolygómű, valamint a lengőkarok, féltengelyek és pushrodok kerék felőli tömeghányada, tipikusan $\sim 50\%$-a) (Dixon, 1996, Ch. 1.6, pp. 22–24; Milliken & Milliken, 1995, Ch. 18).

**Miért kritikus ez a szétválasztás?** Kanyarodáskor a rugózatlan tömegek oldalereje közvetlenül a gumiabroncs kontaktfoltján adódik át **vázdőlés és időbeli késedelem nélkül**, míg a rugózott tömeg oldalereje a felfüggesztés geometriai központján (Roll Center) és a rugózó–csillapító elemeken keresztül oszlik meg. A teljes tömegmérleg és a tengelyenkénti tömegeloszlás (Dixon, 1996, Ch. 1.6, pp. 22–23):

$$m = m_{SM} + 2 m_{NSM,F} + 2 m_{NSM,R}$$

$$m_F = w_F m = \frac{b}{L} m, \qquad m_R = (1 - w_F) m = \frac{a}{L} m$$

A sarki rugózott tömegek (amelyek a 2-DOF negyedautó rezgéstani modell bemenetei):

$$m_{1F} = \frac{m_F}{2} - m_{NSM,F}, \qquad m_{1R} = \frac{m_R}{2} - m_{NSM,R}$$

A **rugózott tömeg hosszirányú súlypont-pozíciója** ($a_S$, az első tengelytől mérve) eltérhet a teljes jármű $a$ koordinátájától, ha $m_{NSM,F} \ne m_{NSM,R}$:

$$a_S = \frac{m a - 2 m_{NSM,R} L}{m_{SM}}$$

Hasonlóképpen, a teljes jármű súlypontmagassága ($h_{CG}$) **nem független** a rugózott ($h_{SM}$) és rugózatlan ($h_{NSM,F}, h_{NSM,R}$) súlypontmagasságoktól; a talaj síkjára ($Z = 0$) felírt statikus nyomatéki egyensúly szerint pontosan azok tömegsúlyozott átlaga:

$$h_{CG} = \frac{m_{SM} h_{SM} + 2 m_{NSM,F} h_{NSM,F} + 2 m_{NSM,R} h_{NSM,R}}{m}$$

Ebből következik, hogy ha a teljes jármű súlypontmagasságát kísérletileg megmérjük (pl. egyik tengely $\theta$ szögű megemelésével, rögzített felfüggesztéssel: $h_{CG} = R_{\text{dyn}} + \frac{L \Delta F_{z,\text{mért}}}{m g \tan\theta}$, Dixon, 1996, Ch. 1.6, pp. 20–21), akkor a rugózott tömeg súlypontmagassága egyértelműen adódik:

$$h_{SM} = \frac{m h_{CG} - 2 m_{NSM,F} h_{NSM,F} - 2 m_{NSM,R} h_{NSM,R}}{m_{SM}}$$

*Fizikai korlát:* Mivel a kerék–gumi–fék–agymotor egység súlypontja közelítőleg a kerékközéppontban van, $h_{NSM} \approx R_{\text{dyn}}$ (16"-os FS gumiabroncsnál $R_{\text{dyn}} \approx 193\text{–}203\text{ mm}$, 18"-osnál $\sim 220\text{–}228\text{ mm}$). A rugózott tömeg súlypontmagassága ($h_{SM}$) tehát **mindig magasabb**, mint a teljes autó $h_{CG}$ értéke, ha $h_{CG} > R_{\text{dyn}}$.

**A súlypontmagasság ($h_{CG}$) köridő-hatása:** Mivel mind a hosszirányú ($\Delta F_{z,x} \propto h_{CG}/L$), mind az oldalirányú ($\Delta F_{z,y} \propto h_{CG}/T$) terhelésátadás lineárisan arányos $h_{CG}$-vel, a súlypont leszorítása az egyik leghatékonyabb eszköz a mechanikai tapadás növelésére. Szűcs (2015, 4.6.1. fej., 9. tábl., 43. o.) ADAMS/Car Skidpad szimulációi igazolták, hogy $h_{CG}$ csökkentése $330\text{ mm}$-ről $170\text{ mm}$-re $5.002\text{ s}$-ról $4.883\text{ s}$-ra javítja a köridőt — azaz **minden 10 mm súlypont-csökkentés ~0.008–0.010 s nyereséget ad egyetlen Skidpad körön**, ami egy teljes Autocross/Endurance körön tizedmásodperces nagyságrend.

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> A `Suspension 2027/lib/sd_params_io.m` alapértelmezett járműmodellje pontosan a fenti konzisztens mérleget valósítja meg:
> - $m = 254.47\text{ kg} = m_{SM}\,(212.67\text{ kg}) + 2\cdot m_{NSM,F}\,(10.45\text{ kg}) + 2\cdot m_{NSM,R}\,(10.45\text{ kg})$
> - $h_{NSM} = 0.193\text{ m}$ (16"-os FS gumi dinamikus sugara), $h_{SM} = 0.290\text{ m}$ $\Rightarrow$ $h_{CG} = \frac{212.67\cdot 0.290 + 41.80\cdot 0.193}{254.47} = 0.274\text{ m}$ (kód: `0.273 m`)
> - $L = 1.54\text{ m}$, $T_F = T_R = 1.20\text{ m}$, $w_F = 0.50$ (`distrF`), $I_{xx,CG} = 25.5\text{ kg}\cdot\text{m}^2$ (`theta_x_CG`).
> *Fontos tanulság a csapat korábbi auditjából (`Suspension_Updated_Technical_Documentation.pdf`, 2.2. fej.):* ha $h_{NSM}$-et irreálisan alacsonyra (pl. $0.04\text{ m}$) vesszük, az a rugózatlan azonnali terhelésátadást több mint négyszeresére alulbecsüli, és megbontja a fizikai súlypontmérleget!

### 1.2.2 Hosszirányú ($w_F$) és oldalirányú tömegeloszlás

A hosszirányú tömegeloszlás ($w_F = b / L$) az első tengelyre jutó statikus súlyhányadot adja meg:
- **Hátsókerék-meghajtású (2WD) FS autók:** jellemzően $w_F \approx 0.44\text{–}0.48$ (hátrébb tolt súlypont), hogy gyorsításkor nagyobb statikus + dinamikus normálerő jusson a hajtott hátsó kerekekre.
- **Összkerékhajtású (4WD) elektromos FS autók:** az ideális cél $w_F \approx 0.48\text{–}0.50$, mivel mind a négy kerék hajt és fékez; a $50/50\%$ elosztásnál azonos első/hátsó gumiabroncsok esetén a lineáris stabilitási faktor $K_{\text{stab}} \approx 0$ (semleges alapegyensúly, Szűcs, 2015, 4.4.1. fej., 32. o.), és minden kerék közel azonos statikus terheléssel dolgozik a terhelésérzékenységi görbén.
- **Oldalirányú tömegeloszlás ($50/50\%$ bal–jobb):** Versenyautón kritikus a szimmetrikus bal/jobb elosztás, mert az oldalirányú súlypont-eltolódás ($\Delta y_{CG}$) aszimmetrikus bal/jobb kanyarodási egyensúlyt és rosszabb Tilt Test eredményt okoz az egyik irányba (Dixon, 1996, Ch. 1.7, p. 31).

### 1.2.3 Tehetetlenségi nyomatékok, dinamikus inercia-indexek és a Steiner-tétel

A tömeg és súlypont csak az állandósult (*steady-state*) erőegyensúlyt határozza meg; **minden tranziens manőver** (kanyarbejárat, szlalom, fékezési bólintás, dőlés-felfutás) a jármű másodrendű tömegnyomatékaitól (tehetetlenségi tenzorától) függ (Dixon, 1996, Ch. 1.6, pp. 17–29):

$$I_{xx} = \sum_k \left(I_{xx,k} + m_k (y_k^2 + z_k^2)\right), \qquad I_{yy} = \sum_k \left(I_{yy,k} + m_k (x_k^2 + z_k^2)\right), \qquad I_{zz} = \sum_k \left(I_{zz,k} + m_k (x_k^2 + y_k^2)\right)$$

ahol $(x_k, y_k, z_k)$ az $m_k$ tömegű alkatrész súlypontjának koordinátái a jármű súlypontjához képest. A jármű szimmetriája miatt $I_{xy} \approx I_{yz} \approx 0$, míg a deviációs nyomaték ($I_{xz}$) kicsi, de a fő inerciatengely enyhe előredőlését okozhatja (Dixon, 1996, p. 17, 28). A komponensek CAD-alapú összegzésével az FS szakirodalom szerint $\sim 5\%$ pontosság érhető el (Szűcs, 2015, 4.6.2. fej., 45. o.); a pontos kísérleti meghatározás trifiláris vagy kvadrifiláris ingával ($I_{zz}$), illetve bölcsős ingával ($I_{xx}, I_{yy}$) történik (Dixon, 1996, pp. 24–28).

**Dinamikus inercia-indexek (Dixon, 1996, Ch. 1.6, pp. 28–29):**
Az egyes tengelyekhez tartozó tehetetlenségi sugarak: $k_R = \sqrt{I_{xx}/m}$, $k_P = \sqrt{I_{yy}/m}$, $k_Y = \sqrt{I_{zz}/m}$. Ezek dimenziótlanított aránya a jármű fő méreteihez adja a **dinamikus indexeket**:

$$i_Y = \frac{k_Y^2}{a b} = \frac{I_{zz}}{m a b}, \qquad i_P = \frac{k_P^2}{a b} = \frac{I_{yy}}{m a b}, \qquad i_R = \frac{k_R^2}{(T/2)^2} = \frac{4 I_{xx}}{m T^2}$$

*Fizikai értelmezés:*
- Ha $i_Y = 1.0$ (tipikus személyautó, nagy első/hátsó túlnyúlásokkal), akkor az első tengelyen ható oldalerő impulzusa nem kelt gyorsulást a hátsó tengelyen (dinamikus szétcsatolás), de a legyezési válaszidő nagy.
- Egy jól csomagolt **Formula Student versenyautó** tömege a tengelytávon belül koncentrálódik, így $i_Y \approx 0.60\text{–}0.85$ (Dixon, 1996, p. 29). A kisebb $i_Y$ drasztikusan lerövidíti a legyezési időállandót, agilisabbá téve az autót szlalomban és sikánokban.
- Hasonlóan, a roll-tehetetlenségi sugár egy tipikus FS autónál $k_{R,SM} = \sqrt{I_{xx,CG}/m_{SM}} \approx 0.30\text{–}0.38\text{ m}$ (pl. $m_{SM} = 212.7\text{ kg}$, $I_{xx,CG} = 25.5\text{ kg}\cdot\text{m}^2 \Rightarrow k_{R,SM} = 0.346\text{ m}$).

**Steiner-tétel a dinamikus roll-tengelyre:**
Mivel a rugózott tömeg nem a saját súlypontja, hanem a ferde ($\theta_{RA}$ dőlésszögű) **roll-tengely** körül fordul el, a dőlési sajátfrekvencia ($f_{\text{roll}}$) és a dőlési csillapítás ($\zeta_{\text{roll}}$) számításához a Steiner-tétellel redukált tehetetlenségi nyomatékot kell használni (`Suspension_Updated_Technical_Documentation.pdf`, 2.3. fej.):

$$I_{xx,RA} = I_{xx,CG} + m_{SM}\,(h_{SM,\text{dyn}} - h_{RA})^2 \cos^2\theta_{RA}$$

ahol $h_{RA} = h_{RC,R} + (h_{RC,F} - h_{RC,R})\frac{b}{L}$ a roll-tengely magassága a súlypont hosszirányú pozíciójában, $\theta_{RA} = \arctan\frac{h_{RC,F} - h_{RC,R}}{L}$. Látható, hogy **a Roll Center magasságának növelése nemcsak a dőlőnyomaték erőkarját csökkenti, hanem a Steiner-tagon keresztül $I_{xx,RA}$-t is csökkenti**, ami tovább növeli a dőlési sajátfrekvenciát!

### 1.2.4 Sarki rugózatlan tömegek és lengéscsillapító-elhelyezés hatása $I_{zz}$-re

A $I_{zz} = \sum m_k (x_k^2 + y_k^2)$ képlet négyzetes távolságfüggése miatt a **jármű négy sarkában elhelyezett rugózatlan tömegek ($m_{NSM}$)** aránytalanul nagy részét adják a teljes legyezési tehetetlenségnek. Claude Rouelle (2015, 4–6. dia) szemléletes Formula Student példája ($L = 1525\text{ mm}$, $a = 793\text{ mm}$, $b = 732\text{ mm}$, $T_F = 1100\text{ mm}$, $T_R = 1000\text{ mm}$):

| Komponens | Tömeg ($m_k$) | Távolság CG-től ($r_k$) | Hozzájárulás $I_{zz}$-hez ($m_k r_k^2$) | Megjegyzés |
|---|---:|---:|---:|---|
| 1 db első rugózatlan tömeg ($m_{NSM,F}$) | $9.0\text{ kg}$ | $0.965\text{ m}$ | **$8.4\text{ kg}\cdot\text{m}^2$** | Sarkon elhelyezett nagy tömeg |
| 1 db hátsó rugózatlan tömeg ($m_{NSM,R}$) | $9.0\text{ kg}$ | $0.886\text{ m}$ | **$7.1\text{ kg}\cdot\text{m}^2$** | — |
| **Mind a 4 rugózatlan tömeg együtt** | **$36.0\text{ kg}$** | — | **$30.9\text{ kg}\cdot\text{m}^2$** | **15× nagyobb hatás, mint a motornak!** |
| Belsőégésű motor (CG közelében) | $50.0\text{ kg}$ | $0.200\text{ m}$ | **$2.0\text{ kg}\cdot\text{m}^2$** | Kis erőkar miatt elhanyagolható $I_{zz}$ |
| 4 db lengéscsillapító — **Inboard (Pushrod DAA)** | $4 \times 3.0\text{ kg}$ | $1.30\text{ m}$ (átl. kar) | **$20.3\text{ kg}\cdot\text{m}^2$** | Vázhoz közel csomagolt rugóstagok |
| 4 db lengéscsillapító — **Outboard (McPherson)** | $4 \times 3.0\text{ kg}$ | $1.61\text{ m}$ (átl. kar) | **$31.2\text{ kg}\cdot\text{m}^2$** | **$+54\%$ többlet damper $I_{zz}$!** |

*(Forrás: Rouelle, 2015, 4–6. dia.)*

Ez a számítás közvetlen tervezési irányelvet ad a futómű-architektúrához: **1 kg megtakarítás egy kerékagyon/felnin/féknyergen legyezési inerciában annyit ér, mint ~20–25 kg megtakarítás a súlypont közelében**, emellett egyszerre javítja a kerék-talaj kontaktust ($A_{RMS} \downarrow$) és csökkenti a rugózatlan azonnali terhelésátadást! Szűcs (2015, 2.2.2. és 4.6.2. fej., 18., 44–45. o.) emiatt váltott a BME FRT agymotoros autóján 13"-os felniről 10"-os felnire (a kerékagymotor többlet-$m_{NSM}$-jének kompenzálására), és igazolta szlalom-szimulációval, hogy az alacsonyabb $I_{zz}$ közvetlenül nagyobb átlagsebességet tesz lehetővé a 7.2 m-es bójaközű szlalomban.

![1.3. ábra](../figures/fig_1_3.png)

**1.3. ábra:** Komponensenkénti hozzájárulás a jármű legyezési tehetetlenségi nyomatékához ($I_{zz}$): a négy sarki $m_{NSM}$ vs. központi hajtáslánc/akkumulátor, valamint az inboard (pushrod) vs. outboard lengéscsillapító-elhelyezés összehasonlítása (Rouelle, 2015 adatai alapján).

#### 1.2. táblázat — Tömeg-, súlypont- és inercia-paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Súlypontmagasság ($h_{CG}$)** | Nagyobb hasmagasság / könnyebb packaging (pl. magasabb akkumulátor) | Lineárisan nő $\Delta F_{z,x}$ és $\Delta F_{z,y}$ $\rightarrow$ romlik a kanyarodási és fékezési tapadás; romlik a Tilt Test tartalék | Nő a roll-erőkar ($h_{SM} - h_{RA}$) $\rightarrow$ nagyobb dőlésszög, keményebb ARB/rugó kell, nő $I_{xx,RA}$ (Steiner-tag) |
| **Sarki rugózatlan tömeg ($m_{NSM}$)** | 4WD agymotor + bolygómű beépíthetősége (hatalmas 4WD köridő-nyereség + torque vectoring) | Drasztikusan nő $I_{zz}$ ($m r^2$); romlik a 2-DOF kerék-talaj követés ($A_{RMS} \uparrow$, alacsonyabb $f_{\text{unsprung}}$); nő $\Delta F_{z,\text{NSM}}$ | Kisebb felniméret (10") és könnyű fék/agy tervezése kötelező; a lengéscsillapító high-speed csillapítását újra kell hangolni |
| **Első tömegeloszlás ($w_F$)** | Nagyobb fékezési stabilitás; alulkormányozottabb alapkarakterisztika ($K_{\text{stab}} \uparrow$) | 2WD-nél csökken a hátsó gyorsítási tapadás; 4WD-nél $w_F > 0.52$ esetén túlterhelődnek az első gumik fékezéskor | Eltolja a szükséges elasztikus LLTD-t és a lapos rugózás (*Flat Ride*) első/hátsó rugómerevség-arányát |
| **Dinamikus index ($i_Y = I_{zz}/(mab)$)** | Nagyobb csillapított egyenesfutási nyugalom nagy sebességnél | Lassabb legyezési reakcióidő szlalomban és szűk visszafordítókban | Nagyobb kormányzási/ARB tranziens csillapítási igény; nehezebb korrigálni megcsúszáskor |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Optimalization` & `KinematicTools`):**
> Az itt rögzített fő méretek ($L, T_F, T_R, h_{CG}, R_w$) közvetlen bemenetei a [KinematicTools/Full_Vehicle.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/Full_Vehicle.m) (`Wheelbase = 1540`, `CGHeight = 273`, `WheelRadius = 203.2`) és az [Optimalization/lib/opt_default_settings.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_default_settings.m) (`Wheelbase`, `Trackwidth`, `CGHeight`, `SprungMass`) moduloknak is. Minden további fejezet — a 2. fejezet gumiabroncs-terhelési tartományától a 9. fejezet Ackermann- és Anti-Dive-képleteiig — ezen kiindulási architektúrára épül.

---

### Hivatkozott források (1. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 1 (p. 5), Ch. 2 (pp. 6–12).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.6–1.7 (pp. 17–32).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 5, Ch. 18.
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design* (FS Symposium Győr, OptimumG) — Slides 1–6.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása* (Diplomaterv, BME Műszaki Mechanikai Tanszék) — 1. fej., 2.2.2. fej. (18. o.), 3. fej. (21–26. o.), 4. fej. (27–48. o.).
- **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásjegyzet* — 1–3. fej. (6–143. o.).
- **FRT (2026):** *Suspension Updated — Teljes Műszaki, Fizikai és Matematikai Dokumentáció* — 1–2. fej.
