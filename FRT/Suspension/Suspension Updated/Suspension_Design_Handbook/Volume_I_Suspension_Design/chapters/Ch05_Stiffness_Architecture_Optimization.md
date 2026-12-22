# 5. fejezet: Merevség-architektúra és optimalizálás

A 3. és 4. fejezetben feltártuk a futóműtervezés két legnagyobb erejű, egymással versengő fizikai követelményét: a **mechanikai tapadás** egyenetlen aszfalton lágy, a talajprofilhoz gyorsan alkalmazkodó rugózást (alacsony $A_{RMS}$-t) és kontrollált oldalirányú terhelésátadási arányt ($\text{TLLTD}$) kíván, míg az **aerodinamikai platformkontroll** a $3333\text{ N}$-os végsebességű leszorítóerő és a valós $h_F \approx 12\text{–}13\text{ mm}$-es *stall*-küszöb miatt merev függőleges és dőlési megtámasztást követel meg.

Ebben a fejezetben első elvekből építjük fel a teljes **függőleges és dőlési merevségi láncot** — a csavarrugótól a himbakaron, a lengőkarokon, a bekötési pontokon, a vázon és a felnin át egészen a gumiabroncs karkaszáig. Megmutatjuk a gumiabroncs soros rugalmasságának aszimptotikus felső korlátját (*ride rate ceiling*), kvantifikáljuk a szerkezeti rugalmasságok (*compliance*) hatását, és számszerűen összevetjük a hagyományos `roll-roll` és a Z-bar-ral kiegészített `heave-roll` / `heave-heave` architektúrákat a csapat alapmodelljén.

---

## 5.1 Függőleges merevségi lánc: rugó, kerék, gumiabroncs és ride frekvencia

### 5.1.1 Rugómerevség ($K_s$), kerékmerevség ($K_w$) és soros ride merevség ($K_r$)

**Fizikai szemlélet:** A futómű tervezője és a versenymérnök a gyakorlatban az egyes alkatrészeket (rugókat, himbakart, stabilizátort) tudja megválasztani, a jármű dinamikáját azonban a **kerék érintkezési pontjában mérhető eredő merevség** szabja meg (Milliken & Milliken, 1995, Ch. 16.1, pp. 580–581). Az erőút a talajtól a rugózott tömegig két, egymással **sorba kötött** fő rugalmas tagon halad át: először a gumiabroncs karkaszán ($K_{\text{tire}}$), majd a felfüggesztés mechanizmusán és csavarrugóján ($K_w$).

**Matematikai levezetés:** Egy hengeres csavarrugó saját tengelyirányú merevsége (Dixon, 1996, Ch. 4.8, p. 206):

$$K_s = \frac{G\, d^4}{8\, N\, D^3}$$

ahol $G$ a rugóacél nyírási rugalmassági modulusa ($\approx 80\text{ GPa}$), $d$ a huzalátmérő, $D$ a közepes tekercsátmérő és $N$ az aktív menetek száma.

Ha a rugó a kerékközépponthoz képest $MR = \frac{\Delta z_w}{\Delta x_s}$ áttételi viszonnyal (*Motion Ratio*, a csapat konvenciója szerint $MR > 1$ esetén a kerék nagyobbat mozdul, mint a rugó) csatlakozik, akkor a virtuális munka elvéből ($F_w \delta z_w = F_s \delta x_s \Rightarrow F_w = F_s / MR$ és $\delta x_s = \delta z_w / MR$, állandó $MR$ mellett) a **kerékmerevség (*Wheel Center Rate*)** (Milliken & Milliken, 1995, Ch. 16.1, p. 581; Dixon, 1996, Ch. 4.9, p. 207):

$$K_w = \frac{d F_w}{d z_w} = \frac{K_s}{MR^2}$$

*(A változó $MR(z_w)$ miatti kiegészítő geometriai tagot — $-F_s \frac{MR'}{MR^3}$ — részletesen a 6.2.1. alfejezetben vezetjük le.)*

Tiszta függőleges erő ($F_z$) hatására a rugózott tömeg talajhoz viszonyított teljes elmozdulása a felfüggesztés és a gumiabroncs összenyomódásának összege: $\Delta z_{\text{tot}} = \Delta z_{\text{susp}} + \Delta z_{\text{tire}} = \frac{F_z}{K_w} + \frac{F_z}{K_{\text{tire}}}$. Ebből az eredő **ride merevség (*Ride Rate*, $K_r$)** a soros rugókapcsolás törvénye szerint:

$$K_r = \left(\frac{1}{K_w} + \frac{1}{K_{\text{tire}}}\right)^{-1} = \frac{K_w\, K_{\text{tire}}}{K_w + K_{\text{tire}}}$$

Fordított irányban, ha egy megcélzott $K_r$ ride merevséghez keressük a szükséges kerékmerevséget adott gumiabroncs ($K_{\text{tire}}$) mellett (Milliken & Milliken, 1995, Ch. 16.2, p. 593):

$$K_w = \frac{K_r\, K_{\text{tire}}}{K_{\text{tire}} - K_r}$$

*Peremfeltételek és feltételezések (Milliken & Milliken, 1995, p. 581):* A fenti zárt alakok elhanyagolják a kerékdőlés-változás ($\Delta\gamma$) miatti érintkezésipont-vándorlást, a gumiabroncs oldalirányú karkasz-deformációját, valamint a lengőkar- és vázrugalmasságot (ez utóbbiak soros korrekcióját az 5.2.2. alfejezet tárgyalja).

---

### 5.1.2 Sajátfrekvenciák ($f_r, f_{\text{unsprung}}$) és az Olley-féle *Flat Ride* elv

**Fizikai szemlélet:** Egy negyedautó két fő függőleges sajátfrekvenciával rendelkezik: az alacsonyabb a karosszéria (rugózott tömeg, $m_1$) pattogási frekvenciája ($f_r$), a magasabb a kerék–fék–agy együttes (rugózatlan tömeg, $m_2$) ugrálási frekvenciája ($f_{\text{unsprung}}$). Mivel $f_{\text{unsprung}} \gg f_r$ (jellemzően $4\text{–}6\times$ nagyobb), a két módus első közelítésben szétcsatolható:

$$f_r = \frac{1}{2\pi}\sqrt{\frac{K_r}{m_1}}, \qquad f_{\text{unsprung}} = \frac{1}{2\pi}\sqrt{\frac{K_w + K_{\text{tire}}}{m_2}}$$

*(Figyeljük meg: míg a rugózott tömeg $f_r$-je a $K_w$ és $K_{\text{tire}}$ **soros** eredőjét látja, addig a rugózatlan tömeg $m_2$ a kasztni és a talaj közé van befogva, ezért $f_{\text{unsprung}}$ a két rugó **párhuzamos** összegét, $K_w + K_{\text{tire}}$-t látja!)*

**Az Olley-féle *Flat Ride* elv (1934):** Amikor az autó $v$ sebességgel áthalad egy útegyenetlenségen, először az első tengely gerjesztődik, majd $t_{\text{delay}} = \frac{L}{v}$ időkéséssel a hátsó tengely. Ha az első és hátsó ride frekvencia azonos lenne ($f_{r,F} = f_{r,R}$), a két tengely állandó fáziskülönbséggel, tartós **bólintó (*pitch*) lengésben** maradna, ami rontja az aerodinamikai stabilitást és a pilóta kontrollját. Maurice Olley alapelve szerint, ha a hátsó tengelyt kissé magasabb sajátfrekvenciára hangoljuk ($f_{r,R} > f_{r,F}$), akkor a később induló hátsó lengés fél–egy periódus alatt „utoléri” az első tengely fázisát, így a bólintás gyorsan tiszta függőleges (heave) lecsengésbe vált át!

A fázisutolérés feltétele egy $n$-edik félperiódus ($t^* = \frac{1}{2 f_{r,F}}$ vagy $\frac{1}{f_{r,F}}$) végére:

$$\frac{1}{f_{r,F}} - \frac{1}{f_{r,R}} \approx \frac{L}{v} \quad \Longrightarrow \quad \frac{f_{r,R}}{f_{r,F}} \approx \frac{1}{1 - f_{r,F}\,\frac{L}{v}}$$

Formula Student pályán ($L = 1.54\text{ m}$, $f_{r,F} \approx 3.5\text{–}4.0\text{ Hz}$, tipikus $v \approx 18\text{–}25\text{ m/s}$ egyenes/gyors kanyar) a gyakorlati **Flat Ride arány** célablaka:

$$\frac{f_{r,R}}{f_{r,F}} \in [1.05,\; 1.15]$$

*(A csapat `sd_params_io.m` modelljében `FLAT_RIDE_RANGE = [1.05, 1.18]`, `F_RIDE_RANGE_F = [3.3, 4.3] Hz`, `F_RIDE_RANGE_R = [3.6, 4.7] Hz`.)*

---

### 5.1.3 A gumiabroncs függőleges merevségének felső korlát-hatása (*Asymptotic Ride Rate Ceiling*)

**Fizikai szemlélet:** A soros rugókapcsolás ($K_r = \frac{K_w K_{\text{tire}}}{K_w + K_{\text{tire}}}$) egyik legfontosabb következménye, hogy **egy sorba kötött rendszer soha nem lehet merevebb a leggyengébb eleménél**. Ha növeljük a rugómerevséget ($K_w \to \infty$), a ride merevség aszimptotikusan telítődik a gumiabroncs merevségénél:

$$\lim_{K_w \to \infty} K_r = K_{\text{tire}}, \qquad f_{r,\max} = \frac{1}{2\pi}\sqrt{\frac{K_{\text{tire}}}{m_1}}$$

Definiáljuk a **felfüggesztés elmozdulási hányadát** (a teljes függőleges út mekkora részét veszi fel a csillapított felfüggesztés a csillapítatlan gumiabronccsal szemben):

$$\eta_{\text{susp}} = \frac{\Delta z_{\text{susp}}}{\Delta z_{\text{susp}} + \Delta z_{\text{tire}}} = \frac{K_{\text{tire}}}{K_w + K_{\text{tire}}}$$

Amint $K_w$ eléri $K_{\text{tire}}$ értékét ($K_w / K_{\text{tire}} = 1$), $\eta_{\text{susp}} = 50\%$ — vagyis a kerékút felét már a **gyakorlatilag csillapítatlan gumiabroncs** ($\zeta_{\text{tire}} \approx 0.03\text{–}0.05$) veszi fel! Ennek eredményeként a lengéscsillapító drasztikusan veszít hatékonyságából, a gumiabroncs pattogása dominál, és az $A_{RMS}$ kerékterhelés-ingadozás meredeken romlik.

**Számpélda a csapat alapmodelljére (`sd_params_io.m`, $m_{1F} = m_{1R} = 53.17\text{ kg}$, $m_2 = 10.45\text{ kg}$, $K_{\text{tire}} = 102.98\text{ N/mm}$):**
- **Elméleti ride-frekvencia plafon ($K_w \to \infty$):** $f_{r,\max} = \frac{1}{2\pi}\sqrt{102\,975 / 53.17} = \mathbf{7.00\text{ Hz}}$.
- **Alapbeállítás ($K_{s,F} = 200$, $K_{s,R} = 225\text{ lbs/in}$, $MR_0 = 1.00$):**
  - Elöl: $K_{w,F} = 35.03\text{ N/mm} \Rightarrow K_{r,F} = \mathbf{26.14\text{ N/mm}}$, $f_{r,F} = \mathbf{3.53\text{ Hz}}$, $\eta_{\text{susp},F} = 74.6\%$, $f_{\text{unsprung},F} = \mathbf{18.29\text{ Hz}}$.
  - Hátul: $K_{w,R} = 39.40\text{ N/mm} \Rightarrow K_{r,R} = \mathbf{28.50\text{ N/mm}}$, $f_{r,R} = \mathbf{3.68\text{ Hz}}$, $\eta_{\text{susp},R} = 72.3\%$.
  - Flat Ride arány: $f_{r,R} / f_{r,F} = \mathbf{1.044}$ (enyhén alatta az $1.05$ alsó korlátnak $\Rightarrow$ a hátsó $MR_R$ enyhe csökkentése pl. $0.96$-ra azonnal $f_{r,R} = 3.80\text{ Hz}$-re és $1.076$-os arányra javítja!).
- **Ha $K_{w,F}$-et $3\times$-osára növelnénk ($105\text{ N/mm}$):** $K_{r,F}$ csak $26.1 \to 52.0\text{ N/mm}$-re ($2\times$) nőne, $f_{r,F} = 4.98\text{ Hz}$, miközben $\eta_{\text{susp},F}$ **$49.5\%$-ra zuhanna**!

![5.1. ábra](../figures/fig_5_1.png)

**5.1. ábra:** A soros ride merevség $K_r(K_w)$ és a ride sajátfrekvencia $f_r(K_w)$ aszimptotikus telítődési görbéje három különböző gumiabroncs-töltőnyomásra ($K_{\text{tire}} = 85, 103, 125\text{ N/mm}$), valamint a Flat Ride időtartománybeli bólintás-lecsengés ($f_{r,R}/f_{r,F} = 0.95$ vs. $1.10$).

---

## 5.2 Roll-merevségi lánc és szerkezeti rugalmasságok (*Compliance*)

### 5.2.1 Tengelyszintű felfüggesztés és soros gumiabroncs roll-merevség

**Fizikai szemlélet:** Tiszta karosszériadőlés ($\varphi$) során a külső kerék $\Delta z = +\frac{T}{2}\sin\varphi \approx +\frac{T}{2}\varphi$-vel berugózik, a belső kerék $-\frac{T}{2}\varphi$-vel kirugózik. A két főrugó $\Delta F_z = K_w \frac{T}{2}\varphi$ erőkülönbséget kelt, amely a $T$ nyomtávon $M_{\text{spring}} = \Delta F_z \cdot T = \frac{1}{2} K_w T^2 \varphi$ visszatérítő nyomatékot ad. Ehhez párhuzamosan hozzáadódik a dőlésstabilizátor (ARB) $K_{\varphi,\text{ARB}}$ merevsége:

$$K_{\varphi,\text{susp},i} = \frac{1}{2}\, K_{w,i}\, T_i^2 + K_{\varphi,\text{ARB},i} \qquad [\text{Nm/rad}]$$

ahol $K_{\varphi,\text{ARB},i} = \frac{K_{\text{ARB},i}\, T_i^2}{4\, MR_{\text{ARB},i}^2}$ (a soros kétoldali ARB-áttételt a 7.2.2. alfejezetben részletezzük).

**Kritikus lépés — a soros gumiabroncs roll-merevség ($K_{\varphi,\text{tire}}$):** A teljes visszatérítő roll-nyomatéknak át kell haladnia a két gumiabroncson is, amelyek ugyanígy $\frac{1}{2} K_{\text{tire},i} T_i^2$ torziós merevséget képviselnek a talaj és a kerékagy között! Mivel ugyanaz a nyomaték terheli a felfüggesztést és a gumikat, a szögek összeadódnak ($\varphi_{\text{tot}} = \varphi_{\text{susp}} + \varphi_{\text{tire}}$), így a két merevség **sorba van kötve** (Milliken & Milliken, 1995, Ch. 16.2, p. 593; FRT Technical Documentation, 2026, Ch. 3.2, Eq. 3.4, p. 11):

$$K_{\varphi,\text{tire},i} = \frac{1}{2}\, K_{\text{tire},i}\, T_i^2, \qquad K_{\varphi,\text{ax},i} = \frac{K_{\varphi,\text{susp},i}\; K_{\varphi,\text{tire},i}}{K_{\varphi,\text{susp},i} + K_{\varphi,\text{tire},i}}$$

A teljes jármű **állandósult dőlési gradiense** ($\partial\varphi / \partial a_y$, merev váz közelítéssel):

$$\frac{\partial \varphi}{\partial a_y} = \frac{m_{SM}\,(h_{SM} - h_{RA})}{K_{\varphi,\text{ax},F} + K_{\varphi,\text{ax},R} - m_{SM}\, g\,(h_{SM} - h_{RA})} \qquad \left[\frac{\text{rad}}{\text{m/s}^2}\right]$$

*(Megjegyzés: a nevezőben lévő $-m_{SM} g (h_{SM} - h_{RA})$ a súlypont oldalirányú elmozdulásából származó destabilizáló gravitációs nyomaték tagja.)*

**Számpélda a csapat alapmodelljére (`sd_params_io.m`, $T = 1.20\text{ m}$, $K_{\text{ARB},F} = 130.78\text{ N/mm}$, $K_{\text{ARB},R} = 107.50\text{ N/mm}$, $MR_0 = 1.00$):**
- Felfüggesztés roll-merevség (merev gumival):
  - $K_{\varphi,\text{susp},F} = \mathbf{1261.9\text{ Nm/}^\circ}$, $K_{\varphi,\text{susp},R} = \mathbf{1170.6\text{ Nm/}^\circ}$ (összesen $2432.5\text{ Nm/}^\circ$).
- Gumiabroncs roll-merevség tengelyenként:
  - $K_{\varphi,\text{tire}} = \frac{1}{2} \cdot 102\,975 \cdot 1.20^2 \cdot \frac{\pi}{180} = \mathbf{1294.0\text{ Nm/}^\circ}$ — **gyakorlatilag azonos nagyságrendű magával a felfüggesztéssel!**
- Valós soros tengelyszintű roll-merevség:
  - $K_{\varphi,\text{ax},F} = \mathbf{638.9\text{ Nm/}^\circ}$, $K_{\varphi,\text{ax},R} = \mathbf{614.6\text{ Nm/}^\circ}$ (összesen **$1253.5\text{ Nm/}^\circ$**, azaz **$-48.5\%$ csökkenés**!).
- Dőlési gradiens és $2.0\,g$-s dőlésszög:
  - Merev gumi téves feltételezésével: $0.207^\circ/g \Rightarrow \varphi(2g) = 0.41^\circ$.
  - Valós soros gumiabronccsal: **$0.402^\circ/g \Rightarrow \varphi(2g) = \mathbf{0.80^\circ}$** (közel **kétszeres** dőlésszög — ez volt a `Suspension Updated` S1 audit javításának fizikai oka!).

---

### 5.2.2 A szerkezeti rugalmasságok hierarchiája (*Compliance Budget*) és elasztokinematika

**Fizikai szemlélet:** Ideális merevtest-kinematikában (amelyben a `KinematicTools` is számol) a lengőkarok, a gömbfejek, a himbakar-tartók és a váz végtelenül merevek. A valóságban azonban egy FS versenyautó $2.0\text{–}2.5\,g$-s kanyarodási és fékezési terhelései alatt **minden szerkezeti elem rugalmasan deformálódik** (Adams, 1993, Ch. 4, p. 19; OptimumG, 2015, p. 5; Kőfalusi, 2014, 2.3. fej., p. 23). E soros szerkezeti rugalmasságok (*compliance*, $C_k = 1 / K_k$) együttesen egy **rugalmassági költségvetést (*Compliance Budget*)** alkotnak:

$$\frac{1}{K_{w,\text{valós}}} = \frac{1}{K_{w,\text{ideális}}} + \frac{1}{K_{\text{pushrod}}} + \frac{1}{K_{\text{rocker+tartó}}} + \frac{1}{K_{\text{váz,lokális}}} + \frac{1}{K_{\text{lengőkar}}}$$

A szakirodalom (OptimumG, 2015, p. 5; Thompson et al., 1998, SAE 983032, pp. 77–92) és Formula Student mérések alapján a rugalmassági források tipikus **hierarchiája** (a legnagyobb deformációtól a legkisebb felé):
1. **Gumiabroncs karkasz** (függőlegesen és oldalirányban is messze a legnagyobb, $\sim 45\text{–}60\%$ a teljes roll-rugalmasságból).
2. **Helyi bekötési pontok és rugótányér / himbakartartó (*local spring perch / rocker mount compliance*):** Thompson et al. (1998, SAE 983032, p. 77) végeselemes (FEM) elemzése igazolta, hogy a rugó- vagy himbakartartó konzol és a vázbekötési csomópontok lokális kihajlása/hajlítása drámaian csökkenti az effektív kerék- és roll-merevséget, valamint nem kívánt kerékdőlés- ($\Delta\gamma$) és összetartás-változást ($\Delta\delta_{\text{toe}}$) idéz elő! A leghatékonyabb merevítés a fő teherhordó konzol és a csatlakozó vázkeret (*box beam / bulkhead*) dobozolása és háromszögelése.
3. **Keréktárcsa (felni) és kerékcsapágy:** különösen könnyített, egyrészes alumínium vagy karbon 10"/13" FS felniknél a kerékdőlési (camber) rugalmasság jelentős ($\sim 0.1\text{–}0.3^\circ/g$).
4. **Lengőkarok, gömbfejek (*rod ends*) és bekötési hézagok:** versenyautón a gumiperselyek (*rubber bushings*) helyett gömbfejeket (*spherical bearings*) használunk, mert a gumiperselyek oldalerő alatt pozitív irányba döntik a kereket (*camber loss*) és önkormányzást (*deflection steer*) okoznak (Adams, 1993, Ch. 4, Figs. 4-3–4-6, pp. 20–21; Kádár, Varga & Kőfalusi, 2014, 2.3.2–2.3.3. fej., pp. 37–43). Azonban a menetes gömbfej-szárak hajlítása és a kopott gömbfejek holtjátéka (*free-play*) FS-ben is valós elasztokinematikai hibaforrás!
5. **Globális váz torziós rugalmasság ($K_{\text{ch}}$):** Deakin et al. (2000, SAE 2000-01-3554, p. 111) hüvelykujjszabálya szerint, ha legfeljebb $X\%$ veszteséget engedünk meg a roll-merevség-elosztás és a tényleges LLTD között, akkor $K_{\varphi,\text{tot}} / K_{\text{ch}} \le X / 20$ (azaz $\le 10\%$ veszteséghez $K_{\text{ch}} \ge 2\,K_{\varphi,\text{tot}}$, precíz versenyhangoláshoz pedig $K_{\text{ch}} \ge 5\text{–}8\,K_{\varphi,\text{tot}}$ ajánlott). Ráadásul az ADAMS/Flex vizsgálatok megmutatták, hogy a váz **elülső szakaszának lokális lágysága** csökkenti az első effektív roll-merevséget, váratlan **túlkormányozottság** felé tolva a járművet (Deakin et al., 2000, p. 111)!

**Elasztokinematikai alapszabály (*Compliance Steer*):** Mindig úgy kell megtervezni a bekötési pontok és a kormánymű merevségét, hogy nagy kanyarodási oldalerő ($F_y$) és fékezési erő ($F_x$) hatására az elasztikus deformáció **enyhe alulkormányozottság** irányába (elöl kismértékű *toe-out* a külső keréken, hátul kismértékű *toe-in* fékezéskor és kanyarodáskor) hasson — soha ne túlkormányozottságba! Adams (1993, Fig. 4-5, p. 21) rámutat, hogy a hátsó elhelyezésű kormánymű (*rear-steer rack*) a lengőkar-deformáció miatt *deflection oversteer*-re hajlamosabb, míg az első elhelyezésű (*front-steer*) természetes *deflection understeer*-t ad.

![5.2. ábra](../figures/fig_5_2.png)

**5.2. ábra:** A teljes tengelyszintű soros roll-merevségi lánc ($K_{\varphi,\text{susp}}$ vs. $K_{\varphi,\text{tire}}$) és a Formula Student Compliance Budget százalékos megoszlása (gumiabroncs, himbakartartó/bekötés, felni/csapágy, lengőkar/gömbfej, váz).

---

### 5.2.3 Architektúra-összehasonlítás és többcélú optimalizálás a csapat alapmodelljén

A 4.2. fejezetben láttuk, hogy a csapat alapmodellje ($h_{\text{static}} = 30\text{ mm}$, $C_L A = 5.0\text{ m}^2$, $v_{\max} = 120\text{ km/h}$) a hagyományos `roll-roll` (200/225 lbs/in főrugó + első/hátsó ARB) felállással $120\text{ km/h}$-nál felül ($\Delta h_{\text{aero},F} = 31.88\text{ mm}$). Az alábbi táblázat számszerűen összeveti, hogyan viselkedik **ugyanaz a jármű** ($h_{\text{static}} = 30\text{ mm}$, $H_{\min} = 10\text{ mm}$, $MR_0 = 1.00$) négy különböző merevség-architektúrával:

#### 5.1. táblázat — Merevség-architektúrák számszerű összevetése a csapat alapmodelljén ($h_{\text{static}} = 30\text{ mm}$, $v_{\max} = 120\text{ km/h}$)

| Konfiguráció (`STAB_SETUP`) | Főrugó $K_{s,F}/K_{s,R}$ [lbs/in] | Stabilizátor / Heave elem | $f_{r,F} / f_{r,R}$ [Hz] | $\varphi(2g)$ [$^\circ$] | $h_{\text{ride},F}$ @ $120\text{ km/h}$ [mm] | $h_{\text{ride},R}$ @ $120\text{ km/h}$ [mm] | Mérnöki értékelés |
|---|---|---|---|---|---|---|---|
| **1. Alap `roll-roll`** | $200 / 225$ | Elöl & hátul ARB ($131 / 107\text{ N/mm}$) | $3.53 / 3.68$ | $0.80^\circ$ | **$-1.9\text{ mm}$ (FELÜL!)** | **$0.8\text{ mm}$ ($<H_{\min}$)** | Kiváló mechanikai tapadás és roll, de nagy sebességnél felül és diffúzor-stall lép fel |
| **2. Kemény `roll-roll`** | $400 / 400$ | Kisebb ARB-k azonos $\varphi$-hez | **$4.46 / 4.46$** | $0.80^\circ$ | $10.0\text{ mm}$ | $10.0\text{ mm}$ | Tartja $H_{\min}$-t, DE $f_r > 4.3\text{ Hz}$ (túllépi a célt!), romló $A_{RMS}$ és nincs Flat Ride |
| **3. Hibrid `heave-roll`** | $200 / 225$ | Elöl Z-bar ($70\text{ N/mm}$), hátul ARB | $3.53^* / 3.68$ | $\sim 0.95^\circ$ | **$10.0\text{ mm}$** | $0.8\text{ mm}$ (hátsó túl mély) | Megvédi az első szárnyat a stalltól, de hátul még szükséges heave-támasztás vagy progresszív $MR_R$ |
| **4. Teljes `heave-heave` (+ ARB vagy 3-rugós)** | $200 / 225$ | Elöl Z-bar ($70\text{ N/mm}$) + hátul Z-bar ($62\text{ N/mm}$) + ARB-k | $3.53^* / 3.68^*$ | **$0.80^\circ$** | **$10.0\text{ mm}$** | **$10.0\text{ mm}$** | **Ideális szétválasztás:** tartja a $H_{\min} = 10\text{ mm}$-t, a $0.80^\circ$ dőlést és a puha egykerekes roll-hangolást! |

*\*Megjegyzés: `heave` stabilizátorral a szimmetrikus heave-módus sajátfrekvenciája magasabb ($\sim 4.46\text{ Hz}$), míg az antiszimmetrikus roll-módusban a Z-bar szabadon elfordul, így a főrugók és ARB-k függetlenül hangolhatók!*

#### 5.2. táblázat — Merevségi és compliance paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Kerékmerevség ($K_w$)** | Kisebb aero squat és fékezési pitch; gyorsabb tranziens reakció | Nő $f_r$, csökken $\eta_{\text{susp}}$ (csillapítatlan gumi dominál); romlik az $A_{RMS}$ tapadás egyenetlen pályán | $K_w \to K_{\text{tire}}$ közelében aszimptotikusan telítődik $K_r$, csökkenő hozadék |
| **Flat Ride arány ($f_{r,R}/f_{r,F}$ $1.05 \to 1.15$)** | Gyorsabb bólintás-lecsengés bukkanó után; stabilabb aero-platform egyenesben | Keményebb hátsó rugózás $\rightarrow$ enyhén nő a hátsó $A_{RMS}$ és csökkenhet a hátsó gázadási tapadás | Növeli a hátsó főrugó-rollmerevséget $\rightarrow$ kompenzáláshoz puhább hátsó ARB kellhet azonos TLLTD-hez |
| **Összes roll-merevség ($K_{\varphi,\text{tot}}$)** | Kisebb dőlésszög ($\varphi \downarrow$), kisebb camber-veszteség, stabilabb aero-szimmetria, gyorsabb szlalom-válasz ($f_{\text{roll}} \uparrow$) | Kisebb pilóta-visszajelzés a tapadási határról; egykerekes bukkanón nagyobb kerékterhelés-ugrás; érzékenyebb kerékvetőn | Magas $K_{\varphi,\text{tot}}$ mellett magasabb $K_{\text{ch}}$ vázmerevség kell (Deakin: $K_{\text{ch}} \ge 5\text{–}8\,K_{\varphi,\text{tot}}$) |
| **Bekötési / konzol merevség ($K_{\text{mount}}$)** | A tervezett kinematika és $MR(z)$ maradéktalanul megvalósul; kisebb $\Delta\gamma, \Delta\delta_{\text{toe}}$ hiba (Thompson et al., 1998) | Plusz konzol- és váztömeg ($m_{SM} \uparrow$) | A váz első szakaszának lokális merevítése megakadályozza a nem kívánt elasztikus túlkormányozottságot |

![5.3. ábra](../figures/fig_5_3.png)

**5.3. ábra:** A `Suspension 2027` hárompilléres (`Pro3Pillar`) optimalizálási kompromisszum-tere: $A_{RMS}$ (mechanikai tapadás) vs. $\Delta h_{\text{aero}}$ (aero platform) vs. $\varphi(2g)$ és szlalom fáziskésés $\phi_{\text{lag}}$ a `roll-roll`, `heave-roll` és `heave-heave` konfigurációkra.

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> Az 5.1–5.2. alfejezet teljes soros merevségi lánca a [Suspension 2027/lib/sd_core_model.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L102-L152) (`roll_state` és `model_mech`) modulban fut: a ride frekvenciát a soros gumiabronccsal számolt $K_{\text{ride,ax}}$-ből (`M.fF`, `M.fR`), a roll egyensúlyt pedig a soros $K_{\varphi,\text{ax}} = \frac{K_{\varphi,\text{susp}} K_{\varphi,\text{tire}}}{K_{\varphi,\text{susp}} + K_{\varphi,\text{tire}}}$ tengelymerevségekből számítja. A [Suspension 2027/lib/sd_run_optim.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_run_optim.m) háromlépcsős Pro SQP optimalizálója automatikusan végigvizsgálja a diszkrét rugólistát (`SPRING_LIST_F/R = 150..400 lbs/in`) és mind a 9 stabilizátor-módot (`STAB_MODES_F/R = 0, 1, 2` — nincs / roll ARB / heave Z-bar), miközben a hárompilléres célfüggvényben (`W_AERO_PLAT = 0.50`, `W_GRIP_ARMS = 0.30`, `W_TRANS_RESP = 0.20`) megtalálja a globális optimumot.

---

### Hivatkozott források (5. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 4: Bushings & Deflections (pp. 19–24).
- **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.8–4.10: Spring Types, Linkage Geometry, Roll & Pitch Springing (pp. 204–211).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.1–3.2 (pp. 10–12) & Ch. 3.8 (p. 16).
- **Kádár, L., Varga, F. & Kőfalusi, P. (2014):** *Közúti járműrendszerek szerkezettana*, TÁMOP-4.1.2 — 2.3.2–2.3.3. & 2.4.1. fejezet (pp. 37–57).
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2 — 2.3. fejezet: Elaszto-kinematika (p. 23).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16: Ride and Roll Rates (pp. 579–606).
- **OptimumG (2015):** *OptimumKinematics — Generic FSAE Case Study*, Compliance and Limitations (p. 5).
- **Thompson, L. L., Herrick, G. P. & Law, E. H. (1998):** *The Effects of Local Spring Perch Flexibility on Suspension Geometry of a Winston Cup Race Car* (SAE 983032), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 77–92.
