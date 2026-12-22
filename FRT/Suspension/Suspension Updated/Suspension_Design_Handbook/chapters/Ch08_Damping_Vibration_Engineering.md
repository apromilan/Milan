# 8. fejezet: Csillapítás és rezgéstan (*Damping & Vibration Engineering*)

A rugók és stabilizátorok energiát tárolnak; a **lengéscsillapító (*damper*)** feladata e mozgási energia kontrollált hővé disszipálása (Dixon, 1996, Ch. 4.11, p. 211). Bár a lengéscsillapító az állandósult (*steady-state*) kanyarodási terhelésátadást elméletben nem változtatja meg, **a valós versenyautó szinte folyamatosan tranziens állapotban van**: féktávon bólint, kanyarbejáraton bedől, szlalomban irányt vált, bukkanókon és kerékvetőkön pedig a gumiabroncs függőleges terhelése 1–30 Hz között ingadozik.

Ebben a fejezetben első elvekből építjük fel a teljes csillapítási számítási láncot — a **2-DOF negyedautó-modelltől és az $A_{RMS}$ tapadási mutatótól** a csapat valós 4-utas lengéscsillapító-mátrixának (`LSR/LSC/HSR/HSC`, 1–6 klikk) kiértékeléséig, a **visszaszámított optimális csillapítási tényezőkig**, valamint a **valós Formula Student szlalom sebességgel és bójatávolsággal** számított tranziens roll-dinamikáig.

---

## 8.1 1-DOF és 2-DOF negyedautó rezgéstan és az $A_{RMS}$ tapadási mutató

### 8.1.1 1-DOF alapmodell és a csillapítási lánc a dampertől a kerékig

**Fizikai szemlélet:** Mielőtt a két szabadságfokú rendszerre térünk, rögzítsük a pontos redukciós láncot a lengéscsillapító saját erő–sebesség meredekségétől ($c_d$ [Ns/m]) a kerékszintű relatív csillapítási tényezőig ($\zeta$). Mivel a dugattyú sebessége $v_d = \dot{z}_w / MR(z_w)$ és a dugattyúerő $F_w = F_d / MR(z_w)$ arányban redukálódik a kerékközéppontra (Dixon, 1996, Ch. 4.12, p. 217), a lineáris kerékszintű csillapítási tényező ($c_w$), a kritikus csillapítás ($c_{\text{crit}}$) és a dimenziótlan csillapítási tényező ($\zeta$):

$$c_w(z_w) = \frac{c_d}{MR(z_w)^2}, \qquad c_{\text{crit}}(z_w) = 2\sqrt{K_w(z_w)\, m_1}, \qquad \zeta(z_w) = \frac{c_w(z_w)}{c_{\text{crit}}(z_w)} = \frac{c_d}{MR(z_w)^2 \cdot 2\sqrt{K_w(z_w)\, m_1}}$$

*Kritikus észrevétel:* Ha egy adott $z_w$ kerékúton $K_w(z_w) = K_s / MR(z_w)^2$, akkor $\zeta(z_w) = \frac{c_d}{2\sqrt{K_s m_1}} \cdot \frac{1}{MR(z_w)}$ — tehát progresszív himbakarnál (berugózáskor csökkenő $MR$) a relatív csillapítási tényező **automatikusan növekszik** berugózáskor!

---

### 8.1.2 A 2-DOF negyedautó-modell és az $A_{RMS}$ dinamikus kerékterhelés-mutató

**Fizikai szemlélet:** Egy valódi versenyautón a kerék és az aszfalt között a gumiabroncs ($K_{\text{tire}}$) rugalmas, de közel csillapítatlan elemként viselkedik (Milliken & Milliken, 1995, Ch. 22.6, p. 823). A 2.2. alfejezetből tudjuk, hogy a gumiabroncs terhelésérzékenysége miatt **bármilyen függőleges erőingadozás ($\Delta F_z(t)$) csökkenti az időátlagolt oldalerő-kapacitást** ($\Delta\bar{F}_y \propto -\overline{\Delta F_z^2}$). Ezért a mechanikai tapadás (*road-holding*) legpontosabb frekvenciatartománybeli mérőszáma a dinamikus kerékterhelés-ingadozás négyzetes középértéke (Milliken & Milliken, 1995, Ch. 22.4, p. 811; Rajamani, 2006, Ch. 10, pp. 300–308).

**Matematikai levezetés:** Jelölje $z_1(t)$ a sarki rugózott tömeg ($m_1$), $z_2(t)$ a sarki rugózatlan tömeg ($m_2$), $r(t)$ pedig az útfelület függőleges elmozdulását. A két csatolt mozgásegyenlet (elhanyagolva a gumiabroncs elenyésző saját belső csillapítását):

$$m_1 \ddot{z}_1 + c_w(\dot{z}_1 - \dot{z}_2) + K_w(z_1 - z_2) = 0$$

$$m_2 \ddot{z}_2 + c_w(\dot{z}_2 - \dot{z}_1) + K_w(z_2 - z_1) + K_{\text{tire}}(z_2 - r) = 0$$

Harmonikus útgerjesztésre ($r(t) = R\,e^{j\omega t}$, $\omega = 2\pi f$) a komplex impedanciamátrix:

$$\begin{bmatrix} K_w - m_1\omega^2 + j\omega c_w & -(K_w + j\omega c_w) \\ -(K_w + j\omega c_w) & K_w + K_{\text{tire}} - m_2\omega^2 + j\omega c_w \end{bmatrix} \begin{bmatrix} Z_1 \\ Z_2 \end{bmatrix} = \begin{bmatrix} 0 \\ K_{\text{tire}} R \end{bmatrix}$$

Jelölje $A_{11} = K_w - m_1\omega^2 + j\omega c_w$, $A_{22} = K_w + K_{\text{tire}} - m_2\omega^2 + j\omega c_w$ és $A_{12} = -(K_w + j\omega c_w)$. A rugózatlan tömeg útgerjesztésre vonatkozó átviteli függvénye:

$$H_{z_2/r}(j\omega) = \frac{Z_2(j\omega)}{R(j\omega)} = \frac{A_{11}\, K_{\text{tire}}}{A_{11} A_{22} - A_{12}^2}$$

Ebből a gumiabroncs dinamikus normálerő-ingadozásának ($\Delta F_z = K_{\text{tire}}(z_2 - r)$) egységnyi útgerjesztésre eső átviteli függvénye és a $f \in [0.1, 50]\text{ Hz}$ sávra integrált **$A_{RMS}$ tapadási mutató** (`sd_core_model.m`, `arms_vec`, L274–284):

$$G_{F_z}(j\omega) = \frac{\Delta F_z(j\omega)}{R(j\omega)} = K_{\text{tire}}\left(H_{z_2/r}(j\omega) - 1\right), \qquad A_{RMS} = \sqrt{\frac{1}{f_{\max} - f_{\min}}\int_{f_{\min}}^{f_{\max}} \left|G_{F_z}(j 2\pi f)\right|^2 df} \quad \left[\frac{\text{N}}{\text{mm}}\right]$$

---

### 8.1.3 Miért létezik egyértelmű $A_{RMS}$-optimum, és mit számolunk vissza belőle?

A $|G_{F_z}(j\omega)|$ Bode-diagramon két rezonanciacsúcs és egy köztes tartomány határozza meg az optimumot (Rajamani, 2006, Ch. 10.6–10.8, pp. 305–309; Milliken & Milliken, 1995, Ch. 22.4, p. 811):
1. **Túl kicsi csillapítás ($\zeta < 0.30$):** Mind a rugózott tömeg rezonanciája ($f_r \approx 3.5\text{ Hz}$), mind a rugózatlan kerékpattogási csúcs ($f_{\text{unsprung}} \approx 18.3\text{ Hz}$) meredeken kiugrik $\Rightarrow$ a kerék elpattog az aszfaltról, az $A_{RMS}$ elszáll.
2. **Túl nagy csillapítás ($\zeta > 1.0\text{–}1.5$):** Bár a két rezonanciacsúcs elsimul, a lengéscsillapító a két csúcs közötti **5–12 Hz-es sávban** hidraulikusan „összezárja” a kereket a karosszériával (megjelenik a magas frekvenciás *harshness* a számláló $j\omega c_w$ tagja miatt; Rajamani, 2006, p. 307) $\Rightarrow$ a bukkanó-ütés közvetlenül a kasztniba megy, és $A_{RMS}$ ismét növekedni kezd!
3. **Visszaszámított optimum:** Az U-alakú $A_{RMS}(\zeta)$ görbe minimumából kiolvassuk az elméleti optimális $\zeta_{\text{opt}}$ értéket, amelyből **visszaszámítjuk az ideális lengéscsillapító-meredekséget**:
   $$c_{d,\text{opt}}(z_w) = \zeta_{\text{opt}} \cdot 2\sqrt{K_w(z_w)\, m_1} \cdot MR(z_w)^2$$
   és megadjuk minden valós klikkhez az **$A_{RMS}$ büntetést** ($\Delta A_{RMS}\% = (A_{RMS} / A_{RMS,\min} - 1)\cdot 100\%$).

![8.1. ábra](../figures/fig_8_1.png)

**8.1. ábra:** 2-DOF negyedautó-modell séma, $|G_{F_z}(j\omega)|$ Bode-diagram (0.1–50 Hz) három különböző csillapítási tényezőre ($\zeta = 0.25, 0.60, 1.50$) és a csapat alapmodelljének U-alakú $A_{RMS}(\zeta)$ optimumgörbéje.

---

## 8.2 A csapat 4-utas damper-mátrixa, klikk-számítás és tranziens szlalom-dinamika

### 8.2.1 A csapat valós 4-utas lengéscsillapító-mátrixa és klikk-kiértékelése

Verseny-lengéscsillapítókon négy, egymástól függetlenül állítható szelepcsatorna működik (Dixon, 1996, Ch. 4.12, p. 218):
- **Kis sebességű tartomány (*Low-Speed*, dugattyúsebesség $< 50\text{–}100\text{ mm/s}$, LSR / LSC):** a karosszéria lassú mozgásait (roll, pitch, kanyarbejárati/fékezési tranziens) kontrollálja.
- **Nagy sebességű tartomány (*High-Speed*, $> 100\text{ mm/s}$, HSR / HSC):** az éles úthibák, bukkanók és kerékvetők (*kerbs*) elnyelését vezérli (*blow-off* szelepek).

#### 8.1. táblázat — A csapat 4-utas lengéscsillapító-mátrixa (`sd_params_io.m`, $c_d$ [Ns/m], Click 1 = legkeményebb, Click 6 = legpuhább)

| Csatorna | Cél $\zeta_{\text{tgt}}$ (`Aero`) | Click 1 | Click 2 | Click 3 | Click 4 | Click 5 | Click 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **LSR** (*Low-Speed Rebound*) | $0.70$ | $51\,081.6$ | $9\,940.1$ | $3\,916.0$ | **$1\,962.9$** | $1\,129.1$ | $601.9$ |
| **LSC** (*Low-Speed Compression*) | $0.45$ | $61\,889.8$ | $11\,165.6$ | $5\,319.1$ | **$2\,375.7$** | $960.1$ | $944.1$ |
| **HSR** (*High-Speed Rebound*) | $0.45$ | $2\,040.3$ | $1\,402.4$ | **$1\,457.8$** | $1\,212.2$ | $569.6$ | $386.4$ |
| **HSC** (*High-Speed Compression*) | $0.30$ | $2\,253.6$ | $1\,929.4$ | **$1\,659.3$** | $1\,029.9$ | $621.4$ | $445.1$ |

**Teljes számpélda a csapat alapmodelljére (`sd_params_io.m`, $m_1 = 53.17\text{ kg}$, $m_2 = 10.45\text{ kg}$, $K_{\text{tire}} = 102.98\text{ N/mm}$, $MR_0 = 1.00$):**
- **Kritikus csillapítás és 2-DOF $A_{RMS}$-optimum:**
  - Elöl ($K_{w,F} = 35.03\text{ N/mm}$): $c_{\text{crit},F} = \mathbf{2729.3\text{ Ns/m}} \Rightarrow \zeta_{\text{opt},F} = \mathbf{0.599}$ ($c_{d,\text{opt},F} = \mathbf{1635.6\text{ Ns/m}}$), $A_{RMS,\min} = \mathbf{113.4\text{ N/mm}}$.
  - Hátul ($K_{w,R} = 39.40\text{ N/mm}$): $c_{\text{crit},R} = \mathbf{2894.8\text{ Ns/m}} \Rightarrow \zeta_{\text{opt},R} = \mathbf{0.559}$ ($c_{d,\text{opt},R} = \mathbf{1617.0\text{ Ns/m}}$), $A_{RMS,\min} = \mathbf{113.1\text{ N/mm}}$.
- **Az alap klikk-beállítás (`CLICK_F/R = '4 4 3 3'`) teljes kiértékelése (elöl):**
  - **LSR Click 4 ($1962.9\text{ Ns/m}$):** $\zeta_F = \mathbf{0.719}$ (cél: $0.70$ — telitalálat!), $A_{RMS} = 113.7\text{ N/mm}$ ($+0.3\%$ büntetés).
  - **LSC Click 4 ($2375.7\text{ Ns/m}$):** $\zeta_F = \mathbf{0.870}$ (cél: $0.45$ — **túl kemény** nyomóban, $+1.3\%$ büntetés! Click 5-tel $960.1\text{ Ns/m} \Rightarrow \zeta_F = 0.352$, sokkal jobb nyomó/húzó aszimmetria!).
  - **HSR Click 3 ($1457.8\text{ Ns/m}$):** $\zeta_F = \mathbf{0.534}$ (cél: $0.45$, $+0.1\%$ büntetés — közvetlenül az $A_{RMS}$-minimumban!).
  - **HSC Click 3 ($1659.3\text{ Ns/m}$):** $\zeta_F = \mathbf{0.608}$ (cél: $0.30$ — kerékvetőn túl kemény; Click 4-gyel $1029.9\text{ Ns/m} \Rightarrow \zeta_F = 0.377$ vagy Click 5-tel $621.4\text{ Ns/m} \Rightarrow \zeta_F = 0.228$ javasolt!).
- **Mit okoz a hibás klikk-választás?** Click 1–2 esetén az LSR/LSC $9940\text{–}61\,890\text{ Ns/m}$ értéke $\zeta = 3.6\text{–}22.7$-et ad — ez hidraulikus blokkolást, kerékpattogást és azonnali mechanikai tapadásvesztést okoz!

---

### 8.2.2 Nyomó (*Bump*) vs. húzó (*Rebound*) aszimmetria és *Damper Jacking*

Miért állítjuk a versenyautókon a húzó csillapítást jellemzően **$1.5\text{–}2.5\times$ keményebbre**, mint a nyomót (`XI_TARGET = [0.70, 0.45, 0.45, 0.30]`)?
1. **Kerékvető és bukkanó elnyelése (kis HSC):** Bukkanóra futva a keréknek gyorsan, kis ellenállással fel kell tudnia mozdulni, hogy ne üssön a kasztniba és ne ugorjon el a talajtól.
2. **Rugó-visszarúgás fékezése (nagyobb LSR/HSR):** A felhúzott rugó tárolt energiáját a húzó csillapítás emészti fel, megakadályozva a karosszéria túllendülését.
3. **Figyelmeztetés — *Damper Jacking*:** Ha a húzó/nyomó aszimmetria túlzott (pl. $> 3:1$), akkor hullámos, egyenetlen aszfalton a kerék gyorsan berugózik, de a kemény rebound miatt nem tud teljes mértékben kirugózni a következő bukkanóig — a csillapító átlagos lefelé húzó ereje „behúzza” az autót a rugóútba (*damper jacking*; Dixon, 1996, Ch. 4.12, p. 217), csökkentve a hasznos hasmagasságot és felüléshez vezetve!

---

### 8.2.3 Tranziens roll-dinamika és szlalom fáziskésés (valós FSG sebességgel és bójatávolsággal)

**Fizikai szemlélet:** Szlalomban vagy sikánban a járművet periodikus, közel szinuszos oldalgyorsulás gerjeszti. Ha a bóják egymástól $d_{\text{cone}}$ távolságra állnak és a jármű $v$ sebességgel halad, egy teljes bal–jobb–bal periódus hossza $2 d_{\text{cone}}$, így a szlalom-gerjesztés frekvenciája:

$$f_{\text{slalom}} = \frac{v}{2\, d_{\text{cone}}}, \qquad r = \frac{f_{\text{slalom}}}{f_{\text{roll}}}, \qquad f_{\text{roll}} = \frac{1}{2\pi}\sqrt{\frac{K_{\varphi,\text{tot}}}{I_{xx,RA}}}$$

A karosszéria 1-DOF dőlési mozgásegyenlete a roll-tengely körül:

$$I_{xx,RA}\ddot{\varphi} + C_\varphi\dot{\varphi} + K_{\varphi,\text{tot}}\varphi = M_{\text{roll}}(t), \qquad C_\varphi = \frac{1}{2}\left(c_{w,F} T_F^2 + c_{w,R} T_R^2\right), \qquad \zeta_{\text{roll}} = \frac{C_\varphi}{2\sqrt{K_{\varphi,\text{tot}}\, I_{xx,RA}}}$$

**A talajra átvitt teljes terhelésátadás átviteli függvénye (S5 javítás!):** Míg a *dőlésszög* $\varphi(j\omega)$ átviteli függvényének számlálója $1$, addig a rugó és a lengéscsillapító **együttesen** viszi át a nyomatékot a talajra ($M_{\text{talaj}} = K_\varphi\varphi + C_\varphi\dot{\varphi}$)! Ezért a rugalmas terhelésátadás átviteli függvénye (FRT Technical Documentation, 2026, Ch. 3.7, Eq. 3.10, p. 15):

$$H_{\text{roll}}(j\omega) = \frac{1 + 2j\zeta_{\text{roll}}\, r}{1 - r^2 + 2j\zeta_{\text{roll}}\, r}$$

Ezt egyesítve a késedelem nélküli geometriai + rugózatlan hányaddal ($g_s = \text{GEO\_SHARE} / 100$):

$$H_{\text{tot}}(j\omega) = g_s + (1 - g_s)\, H_{\text{roll}}(j\omega), \qquad \phi_{\text{lag}} = -\arg\left(H_{\text{tot}}(j\omega)\right)$$

**Számpélda valós Formula Student szlalom-pályákra (`sd_params_io.m`, $K_{\varphi,\text{tot}} = 71\,820\text{ Nm/rad}$, $I_{xx,RA} = 37.75\text{ kg}\cdot\text{m}^2 \Rightarrow f_{\text{roll}} = \mathbf{6.94\text{ Hz}}$, $g_s = 26.8\%$):**

#### 8.2. táblázat — Valós FS szlalom-üzemállapotok és klikk-érzékenység (baseline modell, `CLICK = '4 4 3 3'`)

| Szlalom eset / Klikk | $v$ [km/h] | $d_{\text{cone}}$ [m] | $f_{\text{slalom}}$ [Hz] | $r = f_{\text{sl}} / f_{\text{roll}}$ | $\zeta_{\text{roll}}$ | Fáziskésés $\phi_{\text{lag}}$ [$^\circ$] | Időkésés $\Delta t$ [ms] | Amplitúdó $|H_{\text{tot}}|$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **Szűk Autocross** (Click 4) | $45$ | $8.0$ | $0.781$ | $0.113$ | $0.949$ | **$0.11^\circ$** | $0.4\text{ ms}$ | $1.009$ |
| **FSG Standard Szlalom** (Click 4) | **$54$** | **$9.0$** | **$0.833$** | **$0.120$** | **$0.949$** | **$0.13^\circ$** | **$0.4\text{ ms}$** | **$1.010$** |
| **Gyors Szlalom** (Click 4) | $72$ | $10.0$ | $1.000$ | $0.144$ | $0.949$ | **$0.23^\circ$** | $0.6\text{ ms}$ | $1.014$ |
| *FSG Szlalom — Click 3 (keményebb)* | $54$ | $9.0$ | $0.833$ | $0.120$ | $2.019$ | $0.24^\circ$ | $0.8\text{ ms}$ | $1.009$ |
| *FSG Szlalom — Click 5 (puhább)* | $54$ | $9.0$ | $0.833$ | $0.120$ | $0.457$ | $0.07^\circ$ | $0.2\text{ ms}$ | $1.011$ |

*Fizikai tanulság:* Mivel a merev FS aero autó roll sajátfrekvenciája ($f_{\text{roll}} = 6.94\text{ Hz}$) több mint **8-szor magasabb**, mint a valós FSG szlalom gerjesztési frekvenciája ($0.833\text{ Hz}$, $r = 0.120$), és a csillapító azonnali nyomatékot visz át a talajra, a terhelésátadási fáziskésés gyakorlatilag elhanyagolható ($< 0.3^\circ$, $< 1\text{ ms}$)! A kis sebességű csillapítás valódi szerepe tehát a **kanyarbejárati tranziens egyensúly hangolása**: ha az első LSC-t vagy a hátsó LSR-t keményítjük, a bekormányzás első $0.1\text{–}0.2\text{ s}$-ában az első tengely gyorsabban vesz fel terhelést (kezdeti alulkormányozottság / stabilabb bejárat) anélkül, hogy az állandósult apex-TLLTD megváltozna!

![8.2. ábra](../figures/fig_8_2.png)

**8.2. ábra:** A csapat 4-utas verseny-lengéscsillapítójának $F(v)$ karakterisztikája (LSC/HSC/LSR/HSR tartományokkal és 1–6 klikk görbékkel), valamint a szlalom időtartománybeli RK4 terhelésátadási válasz (azonnali csillapító-nyomatékkal vs. anélkül).

#### 8.3. táblázat — Csillapítási paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Első LSC / Hátsó LSR** | Stabilabb, kiszámíthatóbb kanyarbejárat (gyorsabb tranziens első terhelésátadás); kisebb fékezési orrsüllyedés-sebesség | Lassabb bekormányzási reakció (*turn-in understeer*); túl nagy értéknél romló $A_{RMS}$ | Állandósult apex-egyensúlyt (TLLTD) nem változtatja, csak a tranziens fázist! |
| **Hátsó LSC / Első LSR** | Élesebb, agresszívebb bekormányzás (*turn-in oversteer*); gyorsabb kanyarkijárati súly-visszaállás | Instabilabb kanyarbejárat nagy sebességnél (hátsó megindulás veszélye fékezve bekormányzáskor) | Fékezés végén a fék felengedésekor az orr lassabban emelkedik (stabilabb aero-CoP!) |
| **Nagysebességű HSC** | Jobb ütés-ellenállás extrém felülésnél | Kerék elpattogása kerékvetőn és éles aszfalt-repedésen ($A_{RMS} \uparrow$) | A 5–12 Hz-es sávban nő a kasztnira átadott ütés (*harshness*; Rajamani, 2006) |
| **Rebound / Bump arány ($> 2.5:1$)** | Hatékony rugó-visszarúgás kontroll | **Damper jacking** egyenetlen pályán (Dixon, 1996): az autó „behúzza magát” a rugóútba | Csökken a dinamikus hasmagasság $\rightarrow$ felülés és diffúzor-stall veszélye! |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> A teljes 2-DOF negyedautó $A_{RMS}$ számítás, a 2D kubikus LUT és a klikk-kiválasztás a [Suspension 2027/lib/sd_core_model.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L257-L290) (`roll_dynamics`, `arms_vec`, `build_arms_lut`) és (`analyze_axle_travel`, [L628-L695](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L628-L695)) függvényekben fut, a 4×6-os damper-mátrix pedig a [Suspension 2027/lib/sd_params_io.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_params_io.m#L259-L266) (`default_damper_matrix`) és az `Inputs/Dampers/Damper_Matrix*.xlsx` fájlokban tárolódik. Az időtartománybeli RK4 tranziens terhelésátadási válasz a `sd_run_calc.m` modulban közvetlenül megtekinthető.

---

### Hivatkozott források (8. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 5: Springs & Shocks (pp. 32–36) & Ch. 16: Vehicle Testing & Tuning (pp. 110–125).
- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE 983023), in *Racing Chassis and Suspension Design* (SAE PT-90).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.11–4.13: Damper Types, Characteristics & Parasitic Friction (pp. 211–219).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.6–3.7: 2-DOF $A_{RMS}$ és szlalom fáziskésés (pp. 14–16).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 22: Dampers (Shock Absorbers) (pp. 781–832, különösen Ch. 22.4 & Ch. 22.6, pp. 810–811, 822–823).
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 10: Design and Analysis of Passive Automotive Suspensions (pp. 295–320).
