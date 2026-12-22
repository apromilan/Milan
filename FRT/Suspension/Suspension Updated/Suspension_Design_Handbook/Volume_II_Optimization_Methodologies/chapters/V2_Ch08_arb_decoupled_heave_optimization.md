# 8. fejezet: Stabilizátor (ARB) és szétválasztott heave-elem (Z-bar / 3. elem) optimalizálási módszertana
*(Anti-Roll Bar & Decoupled Heave Element Optimization)*

> **Folytonosság az I. kötettel és az 1–7. fejezettel:** Az I. kötet **6.3.1–6.3.3.** alfejezeteiben felírtuk a 2-rugós + ARB és a 3-rugós merevségi mátrixokat, a **7.1–7.2.** alfejezetekben pedig az U-bar, T-bar, forgatható pengés (*blade-adjustable*) ARB és Z-bar konstrukciók mechanikai méretezését. A II. kötet **5–7. fejezeteiben** rögzítettük a váz torziós merevségének ($K_{\text{ch}}$) hatását a $\text{TLLTD}$-hangolhatóságra, a *Travel Budget* heave-merevség igényét és a Roll Center által adott geometriai terhelésátadást. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen fejezetben **a sarokrugók ($K_w$), a stabilizátor ($K_{\varphi,\text{ARB}}$) és a 3. heave-elem ($K_{\text{heave},3}$) közötti optimális merevség-felosztás módszertanát** vezetjük le a heave, roll és egykerekes *warp* módusok egyidejű optimalizálására.

---

## 8.1 Optimális merevség-felosztás sarokrugó, ARB és heave-elem között

### 8.1.1 Pálya- és kanyartipológiai hajtóerő és a három módus (Heave, Roll, Warp) matematikája

A tengelyszintű merevség-felosztást három, egymással élesen versengő Formula Student dinamikus szcenárió vezérli:
1. **Nagysebességű aero-egyenes és fékezés (Autocross, Endurance, $v = 25\text{–}30\text{ m/s}$):** Magas szimmetrikus heave-merevséget ($K_{\text{heave,tot}}$) követel meg a 6. fejezet *Travel Budget* korlátjának teljesítéséhez.
2. **Kanyarodási egyensúly és gyors pályahangolhatóság (Skidpad — 75 pont, Autocross — 100 pont, Endurance — 325 pont):** Pontosan célzott tengelyszintű roll-merevséget ($K_{\varphi,\text{susp},F/R}$) és széles, szerszám nélkül elérhető $\text{TLLTD}$-állítási tartományt igényel a gumiabroncsok és az aszfalt-tapadás változásainak lekövetéséhez (Haubenreich & Law, 2000, SAE 2000-01-3569; Adams, 1993, Ch. 3, p. 18).
3. **Kerékvetőn való áthaladás kanyarodás közben és kanyarkijárati trakció (Autocross, Endurance):** Alacsony egykerekes bukkanó-merevséget ($K_{w,\text{1-wheel}}$), minimális bal–jobb keresztcsatolást és pozitív belső kerék normálerőt ($F_{z,\text{inner}} > 0$) követel meg a belső kerék elemelkedésének (*inside wheel lift*) és a nyitott differenciálművű kipörgés elkerülésére.

**A megvalósítható $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ tervezési régió:** Egy tengelyen (nyomtáv $T$) a két sarki rugó ($K_w$), a 3. heave-elem / Z-bar ($K_{\text{heave},3}$) és az ARB ($K_{\varphi,\text{ARB}} = K_{\text{ARB},w} T^2$) eredő modális merevségei (Dixon, 1996, Ch. 4.10, pp. 209–211; Milliken & Milliken, 1995, Ch. 16.2, pp. 592–593):

$$K_{\text{heave,tot}} = 2 K_w + K_{\text{heave},3}, \qquad K_{\varphi,\text{susp}} = \frac{1}{2} K_w T^2 + K_{\varphi,\text{ARB}}$$

Ebből azonnal leolvasható a hagyományos **2-rugós + ARB** rendszer ($K_{\text{heave},3} = 0$) alapvető fizikai korlátja:

$$K_{\varphi,\text{susp}} = \frac{1}{4}\, K_{\text{heave,tot}}\, T^2 + K_{\varphi,\text{ARB}} \;\ge\; \frac{1}{4}\, K_{\text{heave,tot}}\, T^2$$

Vagyis 2-rugós rendszerrel a $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ síknak **csak a $K_{\varphi,\text{susp}} = \frac{1}{4} K_{\text{heave}} T^2$ egyenes feletti félsíkja** érhető el! Ha egy nagy leszorítóerejű FS autó első tengelyén $K_{\text{heave,req}} = 110\text{ N/mm}$ szükséges ($T_F = 1.20\text{ m}$), akkor a 2-rugós rendszer $K_w = 55\text{ N/mm}$-t kényszerít ki, amivel a rugók önmagukban $K_{\varphi,\text{spr}} = \mathbf{691.2\text{ Nm/}^\circ}$ roll-merevséget adnak — **túllépve a $600\text{ Nm/}^\circ$-os cél-rollmerevséget**, és teljesen megszüntetve az ARB hangolási tartományát! Ezzel szemben a **3. heave-elem / Z-bar** ($K_{\text{heave},3} > 0$) vagy a **teljesen szétválasztott (*decoupled*)** architektúra ($K_w = 0$) megnyitja a **teljes pozitív $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ síknegyedet** (Dixon, 1996, p. 210; Guiggiani, 2014, Ch. 8.8, pp. 266–268).

---

### 8.1.2 Az egykerekes bukkanó-keresztcsatolás ($K_{LR}$) és a *warp* merevség minimalizálása

Írjuk fel a tengely merevségi mátrixát közvetlenül a bal és jobb kerék $(z_L, z_R)$ koordinátáiban (a szimmetrikus $z_h = \frac{z_L+z_R}{2}$ és antiszimmetrikus $\varphi = \frac{z_L-z_R}{T}$ transzformációból):

$$\begin{bmatrix} F_L \\ F_R \end{bmatrix} = \begin{bmatrix} K_w + \frac{1}{4} K_{\text{heave},3} + \frac{K_{\varphi,\text{ARB}}}{T^2} & \frac{1}{4} K_{\text{heave},3} - \frac{K_{\varphi,\text{ARB}}}{T^2} \\ \frac{1}{4} K_{\text{heave},3} - \frac{K_{\varphi,\text{ARB}}}{T^2} & K_w + \frac{1}{4} K_{\text{heave},3} + \frac{K_{\varphi,\text{ARB}}}{T^2} \end{bmatrix} \begin{bmatrix} z_L \\ z_R \end{bmatrix} = \begin{bmatrix} K_{w,\text{1-wheel}} & K_{LR} \\ K_{LR} & K_{w,\text{1-wheel}} \end{bmatrix} \begin{bmatrix} z_L \\ z_R \end{bmatrix}$$

Ez a $2\times 2$-es mátrix két alapvető tervezési tételt tár fel:
1. **Egykerekes bukkanó-merevség:** $K_{w,\text{1-wheel}} = \frac{1}{4} K_{\text{heave,tot}} + \frac{K_{\varphi,\text{susp}}}{T^2}$. Amint látható, adott $(K_{\text{heave,tot}}, K_{\varphi,\text{susp}})$ célpárnál $K_{w,\text{1-wheel}}$ megegyezik a 3-rugós és a teljesen szétválasztott rendszernél — **a 3-rugós rendszer azért puhább egykerekes bukkanón a 2-rugósnál**, mert lehetővé teszi $K_{\varphi,\text{susp}}$ alacsonyan tartását nagy $K_{\text{heave,tot}}$ mellett ($51.37$ vs. $55.00\text{ N/mm}$ a fenti FS példában)!
2. **A bal–jobb keresztcsatolás ($K_{LR}$) eltüntetése:**
   - Hagyományos 2-rugós + ARB tengelyen ($K_{\text{heave},3} = 0$) $K_{LR} = -K_{\varphi,\text{ARB}}/T^2 < 0$: ha a bal kerék felmegy egy kerékvetőre ($z_L > 0$), az ARB a jobb kereket **ellenkező irányba** (felfelé emelve a belső oldalt / elvéve a terhelést!) húzza — ha az ARB-hányad $K_{\varphi,\text{ARB}}/K_{\varphi,\text{susp}} > 0.60\text{–}0.70$, a kanyarban történő kerékvető-átlépés azonnali belső-kerék tapadásvesztést okoz.
   - **3-rugós (sarok + heave + ARB) rendszerben** a heave-elem pozitív ($+\frac{1}{4} K_{\text{heave},3}$) és az ARB negatív ($-\frac{K_{\varphi,\text{ARB}}}{T^2}$) keresztcsatolása **kioltja egymást**! Pontosan $K_{\text{heave},3} = \frac{4 K_{\varphi,\text{ARB}}}{T^2}$ esetén $K_{LR} = 0$, vagyis a két kerék **egykerekes kerékvetőn is teljesen függetlenül mozog**, miközben a tengely egyszerre teljesíti a kemény aero-heave és a pontos roll-célokat!
3. **4-kerekű váz-*warp* merevség és arányos csillapítási figyelmeztetés:** A teljes jármű átlós csavarási (*warp*) merevsége $K_{\text{warp,veh}} = \left(K_{\varphi,\text{ax},F}^{-1} + K_{\varphi,\text{ax},R}^{-1} + K_{\text{ch}}^{-1}\right)^{-1}$ (5. fejezet). Guiggiani (2014, Ch. 8.8, p. 268) nyomatékosan figyelmeztet: ha 3. heave-rugót ($K_{\text{heave},3}$) építünk be **dedikált heave-csillapítás ($c_{\text{heave},3}$) nélkül**, megsérül az arányos csillapítás feltétele ($\mathbf{C} \neq \beta \mathbf{K}$), és a magas frekvenciás heave-módus alulcsillapítottá válik — ennek megoldását a 9. fejezet tárgyalja!

---

### 8.1.3 Elöl–hátul eltérő architektúra-választás, működtetés és topológia (DAA vs. Multilink)

Formula Student versenyautókon gyakran **aszimmetrikus tengely-architektúra** adja a legjobb tömeg–teljesítmény optimumot:
- **Elöl 3-elemű (sarokrugók + 3. heave-rugó/Z-bar + blade-ARB):** Az első szárny és a padlólemez belépőéle a legérzékenyebb a hasmagasságra (*aero squat* + fékezési pitch), ezért elöl megtérül a 3. elem tömege és helyigénye (a pedálbox feletti monocoque-zónában kompakt módon csomagolható).
- **Hátul 2-rugós + finoman hangolható ARB (vagy lágy 3. elem):** Hátul a hajtáslánc, a diffúzor és a féltengelyek szűkítik a csomagolási teret; ha a hátsó *Travel Budget* hangolt MCU *bump-stop/packer*-rel (6. fejezet) teljesíthető, a 2-rugós + alacsony/közepes hátsó ARB (vagy akár ARB-nélküli hátsó tengely!) biztosítja a legjobb kanyarkijárati belső-kerék trakciót és a legkisebb *stiction*-t (Deakin et al., 1998, SAE 983020, p. 115).
- **DAA vs. 5-linkes Multilink (ML) és működtetés hatása:** Mind az ARB, mind a 3. heave-elem hatékonyan kizárólag **himbakaros (pushrod/pullrod)** működtetésre integrálható (közvetlen *direct-acting* futóműnél a lengőkarra kötött ARB droplink hajlítást és lokális compliance-t visz a karba). 5-linkes ML topológiánál (3. fejezet) az ARB/heave bekötése kizárólag az inboard himbakaron keresztül ajánlott, hogy az 5 gömbfejes térbeli rudazat tiszta tengelyirányú erőútvonalai ne torzuljanak.

![V2-8.1. ábra](../figures/fig_v2_8_1.png)

**V2-8.1. ábra:** Az elérhető $(K_{\text{heave}}, K_\varphi)$ tervezési tér konvencionális ARB-vel és szétválasztott (*decoupled*) architektúrával, valamint a belső kerék talajterhelésének ($F_{z,\text{in}}$) lecsökkenése 15 mm-es egykerekes kerékvetőn 1,6 g kanyarodás közben a $K_{\text{ARB}}/K_w$ arány függvényében.

---

## 8.2 Teljes optimalizálási módszertan: $(K_{w,F}, K_{w,R}, K_{\text{heave},3}, K_{\varphi,\text{ARB}})$

### 8.2.1 Explicit matematikai optimalizálási feladat

- **Döntési változók:**
  $$\mathbf{x} = \begin{bmatrix} K_{w,F},\; K_{w,R},\; K_{\text{heave},3,F},\; K_{\text{heave},3,R},\; K_{\varphi,\text{ARB},F},\; K_{\varphi,\text{ARB},R} \end{bmatrix}^T$$
- **Célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{ARB-heave}}(\mathbf{x}) = w_1 \sum_{i \in \{F,R\}} \left(\frac{K_{w,\text{1-wheel},i}(\mathbf{x})}{K_{\text{ref}}}\right)^2 + w_2 \sum_{i \in \{F,R\}} \left(\frac{K_{LR,i}(\mathbf{x})}{K_{\text{ref}}}\right)^2 + w_3 \left(\frac{\Delta h_{\text{aero}}(\mathbf{x})}{h_{\text{ref}}}\right)^2 + w_4 \left(\text{TLLTD}_{\text{eff}}(\mathbf{x}) - \text{TLLTD}^*\right)^2$$
  ahol $\text{TLLTD}_{\text{eff}}$ tartalmazza a soros gumiabroncs roll-merevséget ($K_{\varphi,\text{tire},i} = \frac{1}{2} K_{\text{tire},i} T_i^2$; Milliken & Milliken, 1995, p. 592), a 7. fejezet dinamikus Roll Centerét és az 5. fejezet véges vázmerevségét ($K_{\text{ch}}$).
- **Fizikai és hangolhatósági kényszerek:**
  1. **Belső kerék elemelés tiltása (*Inside Wheel Lift*):** $F_{z,\text{inner},i}(a_{y,\max}, v_{\text{low}}) = \frac{F_{z,\text{stat},i} + F_{z,\text{aero},i}}{2} - \Delta F_{z,i} \ge F_{z,\min} \approx 60\text{–}100\text{ N}$ (számpéldánkban $v = 12\text{ m/s}$, $a_y = 1.7g$-nél $\text{TLLTD} = 52\% \Rightarrow F_{z,\text{in},F} = +165.6\text{ N}$ biztonságos, míg $\text{TLLTD} = 70\%$-nál $F_{z,\text{in},F} = -11.0\text{ N}$ — **elemelkedés!**).
  2. **Aero-platform korlát:** $K_{\text{heave,tot},i} \ge K_{\text{heave,req},i}$ (6. fejezet *Travel Budget*).
  3. **Dőlésszög-korlát:** $\varphi(a_{y,\max}) \le \varphi_{\max} \approx 0.9^\circ\text{–}1.2^\circ$.
  4. **Pályaoldali *blade-ARB* hangolási tartomány:** A pengés ARB $\alpha \in [0^\circ, 90^\circ]$ állításával legalább $\Delta\text{LLTD}_{\text{elas}} \ge \pm 8\text{–}10\%$-pont (azaz $\pm 15\%$ relatív eltolás) legyen elérhető (számpéldánkban lágy $K_{w,F} = 25\text{ N/mm}$ mellett $K_{\varphi,\text{ARB},F} \in [100, 1000]\text{ Nm/}^\circ$ pontosan **$45.1\% \to 62.9\%$** $\text{LLTD}_{\text{elas}}$-átfogást ad!).
  5. **ARB-hányad korlát 2-rugós tengelyen:** $K_{\varphi,\text{ARB},i} / K_{\varphi,\text{susp},i} \in [0.25, 0.50]$ (elkerülve az egykerekes *warp*-túlkeményedést).

---

### 8.2.2 Alternatív célérték-alapú tervezés, lépésről lépésre munkafolyamat és architektúra-mátrix

**Célérték-alapú alternatíva és kritikus összehasonlítás:**
A hagyományos célérték-módszer (Milliken & Milliken, 1995, Ch. 16.2 & 16.5, pp. 592, 603) először a *ride* frekvenciából rögzíti $K_{w,i}$-t, majd a cél-dőlési gradiensből ($\partial\varphi/\partial a_y$) és cél-$\text{TLLTD}$-ből soros gumiabroncs-inverzióval közvetlenül megkapja a maradék ARB-merevséget:
$$K_{\varphi,\text{ARB},i}^* = \frac{K_{\varphi,\text{ax},i}^*\, K_{\varphi,\text{tire},i}}{K_{\varphi,\text{tire},i} - K_{\varphi,\text{ax},i}^*} - \frac{1}{2}\, K_{w,i}\, T_i^2$$
- **Konvergencia:** Aero nélküli vagy kis leszorítóerejű FS autón ($K_{\text{heave,req}} \le 4 K_{\varphi,\text{susp}}^* / T^2$) a célérték-inverzió és a numerikus optimum jól egybeesik (optimális ARB-hányad $25\text{–}45\%$).
- **Divergencia:** Nagy aero-csomagnál ($C_L A \ge 3.5\text{ m}^2$) a célérték-inverzió **negatív ARB-merevséget ($K_{\varphi,\text{ARB}}^* < 0$)** ad vissza, ha $K_w$-t az aero-squathoz növelték! Ez matematikailag bizonyítja a 3. heave-elem szükségességét, amelyet a többcélú optimalizáló automatikusan a $K_{LR} \approx 0$ egyensúlyi pontba állít be.

**Lépésről lépésre alkalmazható mérnöki munkafolyamat:**
1. **Megvalósíthatósági teszt:** Ellenőrizzük tengelyenként, hogy a 6. fejezet $K_{\text{heave,req},i}$ és a cél-$K_{\varphi,\text{susp},i}^*$ teljesíti-e a $K_{\varphi,\text{susp},i}^* \ge \frac{1}{4} K_{\text{heave,req},i} T_i^2 + K_{\varphi,\text{ARB,min}}$ feltételt. Ha **igen** $\to$ 2-rugós + ARB; ha **nem** $\to$ 3-rugós (heave/Z-bar) vagy *decoupled* architektúra szükséges!
2. **Sarokrugó–Heave–ARB felosztás:** 3-rugós tengelyen válasszuk $K_{w,i}$-t a mechanikai tapadási optimumra ($\sigma_{F_z}$), töltsük ki a heave-hiányt $K_{\text{heave},3,i} = K_{\text{heave,req},i} - 2 K_{w,i}$-vel, a roll-hiányt pedig $K_{\varphi,\text{ARB},i}$-vel (törekedve $K_{LR} \approx 0$-ra!).
3. **Belső kerék és *blade-ARB* átfogás ellenőrzése:** Verifikáljuk $F_{z,\text{inner}} \ge 80\text{ N}$-t alacsony sebességű csúcs-$a_y$-nál, valamint a $\pm 15\%$ TLLTD-hangolhatóságot véges $K_{\text{ch}}$ mellett (5. fejezet).
4. **Súrlódás (*stiction*) és csillapítási csatolás:** Minimalizáljuk a Z-bar / 3. elem csapágy-hiszterézisét (tűgörgős/golyóscsapágyak, precíz droplink-szögek; Deakin et al., 1998), és adjuk át $K_{\text{heave},3}$ értékét a 9. fejezet csillapítás-optimalizálójának a heave-módus arányos csillapításához!

#### 8.1. táblázat: Merevségi architektúrák és hibamódok összehasonlító mátrixa (2-rugós + ARB vs. 3-rugós vs. Teljesen szétválasztott)

| Szempont / Hiba | 2-rugós + ARB | 3-rugós (Sarok + Heave/Z-bar + ARB) | Teljesen szétválasztott (*Decoupled Heave + Roll*) |
|---|---|---|---|
| **Elérhető $(K_{\text{heave}}, K_\varphi)$ tér** | Korlátozott ($K_\varphi \ge \frac{1}{4} K_{\text{heave}} T^2$) | **Teljes pozitív síknegyed** | **Teljes pozitív síknegyed + független csillapítás!** |
| **Egykerekes $K_{w,\text{1-wheel}}$ & $K_{LR}$** | Nagy aero-nál túl kemény; $K_{LR} < 0$ (ARB-domináns) | **Kisebb $K_{w,\text{1-wheel}}$; $K_{LR} \approx 0$ elérhető!** | Kisebb $K_{w,\text{1-wheel}}$; $K_{LR} \approx 0$ elérhető |
| **Blade-ARB TLLTD-átfogás** | Szűkül kemény főrugónál | **Széles ($\pm 15\text{–}20\%$)** | **Maximális** (tiszta roll-rugó/torziós elem) |
| **Tömeg, csomagolás, *stiction*** | **Legjobb** (legkevesebb csukló) | Közepes (+1 elem, Z-bar csapágy-hiszterézis) | Legbonyolultabb (több himbakar, magasabb gyártási igény) |
| **Tipikus FS hibamód** | Túl kemény hátsó ARB $\to$ belső kerék kipörgés / *lift* | Z-bar súrlódás (*stiction*); alulcsillapított heave-módus | Mechanizmus-holtjáték és elasztikus bekötési veszteség |

---

### Hivatkozott források (8. fejezet)

- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 3 (*Roll Angle & Roll Force Distribution*, pp. 13–18).
- **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE Technical Paper 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.10 (*Roll and Pitch Springing, Z-bar & Anti-Roll Bars*, Figs. 4.10.1–4.10.3, pp. 209–211).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 8.8 (*Interconnected Suspensions & Proportional Damping*, pp. 266–269).
- **Haubenreich, R. W. & Law, E. H. (2000):** *An Investigation into the Effects of Suspension Tuning on the Cornering of a Winston Cup Race Car* (SAE Technical Paper 2000-01-3569), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 135–146.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.2 & Ch. 16.5 (*Roll Rates, Series Tire Compliance & Anti-Roll Bar Sizing*, pp. 592–593, 602–603).
