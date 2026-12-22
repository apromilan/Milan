# 7. fejezet: Stabilizátorok (ARB) és Heave elemek (Z-bar)

Az 5. és 6. fejezetben igazoltuk, hogy egy modern Formula Student versenyautón a főrugók önmagukban képtelenek egyszerre kielégíteni az egyenetlen aszfalt mechanikai tapadási igényét ($A_{RMS}$), a kanyarodási egyensúlyt ($\text{TLLTD}$, $\varphi$) és a nagysebességű aerodinamikai platformkontrollt ($H_{\min}$). A két alapvető kiegészítő rugalmas elem, amely e konfliktust feloldja, a **dőlésstabilizátor (*Anti-Roll Bar, ARB*)** és a **heave-stabilizátor (*Z-bar*)**.

Ebben a fejezetben először tisztázzuk az ARB és a Z-bar fizikai működését és rejtett mellékhatásait (egykerekes bukkanó-csatolás, belső kerék elemelkedése), majd **végigvezetjük mind a négy fő FS konstrukció — U-bar, T-bar, forgatható pengés (*blade-adjustable*) ARB és Z-bar — teljes tervezési munkafolyamatát** a `Suspension 2027` célmerevségétől az analitikus előméretezésen és a 3D droplink-áttétel optimalizáláson át egészen az **ANSYS Workbench** nemlineáris végeselemes validációjáig és zárt visszacsatolásáig.

---

## 7.1 Az Anti-Roll Bar (ARB) és a Z-bar fizikai szerepe, működése és mellékhatásai

### 7.1.1 Miért van szükség ARB-re?

**Fizikai szemlélet:** Az ARB egy torziós rugó (cső vagy tömör rúd) és két hozzá csatlakozó kar (*lever arm / blade*) együttese, amely a bal és jobb oldali kerékfelfüggesztést (jellemzően a két himbakart) köti össze a vázhoz csapágyazott tengelyen keresztül (Milliken & Milliken, 1995, Ch. 16.3, p. 599; Kőfalusi, 2014, 3.4. fej., p. 34).
- **Szimmetrikus berugózáskor (*heave*, $z_L = z_R$):** Mindkét kar azonos szögben fordul el, a torziós rúd szabadon forog a csapágyakban $\Rightarrow$ **nulla** csavarodás, nulla heave-merevség!
- **Antiszimmetrikus dőléskor (*roll*, $z_L = -z_R = \frac{T}{2}\varphi$):** A két kar ellentétes irányba fordul el, megcsavarva a központi rudat $\Rightarrow$ $K_{\varphi,\text{ARB}}$ visszatérítő roll-nyomatékot ad a ride-frekvencia ($f_r$) elrontása nélkül!

Ennek köszönhetően az ARB a **pályaoldali egyensúly-hangolás elsődleges eszköze** (Adams, 1993, Ch. 3, p. 18; Haubenreich & Law, 2000, SAE 2000-01-3569): az első/hátsó ARB merevségarányának változtatásával a pilóta perceken belül áthangolhatja a $\text{TLLTD}$-t (elöl keményebb $\rightarrow$ alulkormányozottabb; hátul keményebb $\rightarrow$ túlkormányozottabb) anélkül, hogy rugót kellene cserélni vagy a statikus hasmagasságot újra kellene állítani.

---

### 7.1.2 Az ARB mellékhatásai: egykerekes csatolás (*Warp*) és belső kerék elemelése

**1. Egykerekes bukkanó csatolása (*Single-Wheel Bump*):** Ha csak az egyik kerék fut rá egy bukkanóra vagy kerékvetőre ($z_L = \Delta z$, $z_R = 0$), a két kar között relatív szögelfordulás lép fel, így az ARB **megfeszül**, és az erő felét áttolja a másik oldalra. Az egykerekes effektív kerékmerevség (Dixon, 1996, Ch. 4.10, p. 210):

$$K_{w,\text{1-wheel}} = K_w + K_{\text{ARB,wheel}}, \qquad K_{\text{ARB,wheel}} = \frac{K_{\varphi,\text{ARB}}}{T^2} = \frac{K_{\text{ARB}}}{4\,MR_{\text{ARB}}^2}$$

*(Vigyázat a 4-es osztóra: antiszimmetrikus dőléskor a két oldal elmozdulásának különbsége $2\Delta z$, míg egykerekes bukkanón csak $\Delta z$, ráadásul a másik oldali kerék nem rögzített, hanem a saját rugóján támaszkodik — ennek pontos soros eredőjét a 7.2.2. alfejezetben vezetjük le!)* Ennek következménye, hogy a túl kemény ARB (lágy főrugó mellett) megszünteti a független kerékfelfüggesztés függetlenségét, rontva az $A_{RMS}$-t egyenetlen, kerékvetős pályán.

**2. Belső kerék elemelése (*Inside Wheel Lift*):** Ha egy tengelyen az ARB-vel együtt a teljes oldalirányú terhelésátadás ($\Delta F_{z,i}$) eléri a tengely fél statikus + aero terhelését, a belső kerék normálereje zérusra csökken:

$$F_{z,\text{inner},i} = \frac{F_{z,\text{stat},i} + F_{z,\text{aero},i}}{2} - \Delta F_{z,i} \le 0$$

Nyitott differenciálműves (vagy nem megfelelően hangolt 4WD) hajtásláncnál a belső hajtott kerék elemelkedése azonnali kipörgéshez és hajtásvesztéshez, fékezéskor pedig a belső kerék blokkolásához vezet. Ezt a csapat `TLTD_RANGE = [48, 55] %` korlátja előzi meg.

---

### 7.1.3 A Z-bar (Heave stabilizátor) működési elve

A **Z-bar** az ARB geometriai tükörképe (Dixon, 1996, Ch. 4.10, Fig. 4.10.2, pp. 209–210): a torziós rúd két végén lévő karok **ellentétes irányba** mutatnak (felülnézetben Z-alakot alkotnak; az egyik kar előre, a másik hátra áll, vagy a droplinkek ellentétes oldalon támadnak a tengelyhez képest).
- **Antiszimmetrikus dőléskor (*roll*, $z_L = -z_R$):** Mivel a két kar ellentétes irányú, az egyik felfelé, a másik lefelé mozdulva **azonos forgásirányba** tekeri a rudat $\Rightarrow$ a rúd szabadon forog a csapágyakban, **$K_{\varphi,\text{Z-bar}} = 0$**!
- **Szimmetrikus berugózáskor (*heave*, $z_L = z_R$):** Mindkét kar felfelé mozdul, ami az ellentétes karirány miatt **ellentétes csavarónyomatékot** ad a rúd két végén $\Rightarrow$ a rúd megcsavarodik, és tisztán $K_{\text{heave,Z-bar}} = K_{\text{Z-bar}} / MR_{\text{stab}}^2$ szimmetrikus merevséget ad az aero squat és a fékezési bólintás ellen!

![7.1. ábra](../figures/fig_7_1.png)

**7.1. ábra:** Az U-bar (ARB) és a Z-bar (Heave stabilizátor) 3D erőfolyam- és csavarodási sémája szimmetrikus heave ($z_L = z_R$), antiszimmetrikus roll ($z_L = -z_R$) és egykerekes bukkanó ($z_L > 0, z_R = 0$) esetén.

---

## 7.2 Konstrukciós típusok és a teljes tervezési munkafolyamat (Target $\rightarrow$ ANSYS Workbench)

### 7.2.1 Formula Student stabilizátor-típusok összehasonlítása

#### 7.1. táblázat — U-bar, T-bar, forgatható pengés ARB és Z-bar összehasonlítása (FS)

| Konstrukció | Felépítés és működés | Hangolhatóság a pályán | Előnyök (Pros) | Hátrányok (Cons) |
|---|---|---|---|---|
| **U-bar (klasszikus)** | Egy darabból hajlított vagy hegesztett torziós cső + két párhuzamos kar (furatsorral) | Lépcsős: droplink áthelyezése különböző furatokba ($L_{\text{arm}}$ változtatása) | Egyszerű, olcsó, megbízható, kis tömeg, lineáris karakterisztika | Kisebb átfogás ($\sim 1.5\text{–}2\times$), furatváltáskor módosul a droplink szög és $MR_{\text{ARB}}$ |
| **T-bar (központi T-karos)** | Egyetlen központi hajlított vagy torziós lap/rúd, kétoldalt droplinkekkel a himbakarra kötve | Lépcsős: cserélhető központi rugólap/rúd vagy eltolható támaszpont | Rendkívül kompakt (keskeny monocoque orrban/hátul!), könnyen kombinálható 3. rugóval | Magas lokális hajlítófeszültség a T-csomópontban; nehezebb precízen csapágyazni |
| **Forgatható pengés ARB (*Blade-Adjustable*)** | Központi torziós cső + két lapos téglalap-keresztmetszetű, saját tengelye körül $0\text{–}90^\circ$-ban elforgatható penge (*blade*) | **Fokozatmentes** (vagy 5–7 pozíciós raszter), akár pilótafülkéből bowdennel! | Óriási átfogás ($3\text{–}6\times$), gyors pályahangolás szerszám nélkül, változatlan $MR_{\text{ARB}}$ | Nemlineáris nagyelmozdulású penge-hajlítás, csapágy-súrlódás, nehezebb gyártás (bordástengely/szorító) |
| **Z-bar (Heave stabilizátor)** | Torziós cső + két **ellentétes irányú** kar (vagy forgatható penge) | Lépcsős (furatok) vagy fokozatmentes (pengés kivitel) | Tiszta heave/pitch merevítés $K_{\varphi} = 0$ mellett (ideális aero-platformhoz!) | Csomagolási helyigény az ellentétes karok miatt; egykerekes bukkanón keményíti a kereket |

---

### 7.2.2 Teljes lépésről-lépésre tervezési munkafolyamat (Target merevségtől az ANSYS validációig)

Az alábbi **6 lépéses zárt tervezési eljárás** egységesen alkalmazható **U-bar**, **T-bar**, **forgatható pengés ARB** és **Z-bar** tervezésére a csapat `Suspension Updated` rendszerében:

#### 1. lépés — Rendszerszintű célmerevség és handover-szorzók meghatározása (`Suspension 2027`)
A `Suspension 2027` (`sd_run_optim.m` / `sd_run_calc.m`) megadja a kívánt tengelyszintű roll-merevséget ($K_{\varphi,\text{ARB}}$) vagy heave-merevséget ($K_{\text{heave,stab}}$), a tervezett droplink-áttételt ($MR_{\text{ARB}}$), valamint a referencia-merevséget ($K_{\text{ARB}}$ vagy $K_{\text{HEAVE}}$ [N/mm]).

A kapcsolat a tengelyszintű fizika és a droplink-szintű merevség között:
- **Roll ARB (U-bar, T-bar, pengés ARB):**
  $$K_{\varphi,\text{ARB}} = \frac{K_{\text{ARB}}\, T^2}{4\, MR_{\text{ARB}}^2} \quad \Longleftrightarrow \quad K_{\text{ARB}} = \frac{4\, K_{\varphi,\text{ARB}}\, MR_{\text{ARB}}^2}{T^2}$$
- **Heave Z-bar:**
  $$K_{\text{heave,Z-bar}} = \frac{K_{\text{HEAVE}}}{MR_{\text{stab}}^2} \quad \Longleftrightarrow \quad K_{\text{HEAVE}} = K_{\text{heave,Z-bar}}\, MR_{\text{stab}}^2$$

**A két ANSYS Workbench tesztszituáció (soros kétoldali szorzó levezetése; FRT Technical Documentation, 2026, Ch. 3.3, Eq. 3.6, p. 12):**
A stabilizátor két oldala **sorba van kötve**. Ha az egész szerkezetet a két droplink-végen egyenértékű $K_{\text{per}}$ merevségként vizsgáljuk:
1. **Antiszimmetrikus terhelés (ARB: $+F / -F$) vagy szimmetrikus terhelés (Z-bar: $+F / +F$):** Mindkét droplink-vég $\delta_1$ tangenciális utat tesz meg (a relatív elmozdulás $\Delta s = 2\delta_1$, a középvonal szimmetriája miatt a rúd közepe mozdulatlan). Mivel a rendszer-definícióban $F_{\text{dl}} = \frac{K_{\text{dl}}}{2}\,\delta_1$, az egy oldalra jutó célmerevség:
   $$K_{\text{per}} = \frac{F_{\text{dl}}}{\delta_1} = \frac{K_{\text{dl}}}{2}$$
2. **Egyik droplink-vég rögzítve ($\delta_2 = 0$), csak a másik oldal terhelve ($+F$):** A teljes csavarodási szög és mindkét kar lehajlása egyetlen oldalon jelenik meg ($\delta_{\text{one}} = 2\delta_1$), ezért a mért merevség pontosan a fele az előzőnek:
   $$K_{\text{one}} = \frac{F_{\text{dl}}}{\delta_{\text{one}}} = \frac{K_{\text{dl}}}{4}$$

*(A csapat alapmodelljére, `sd_params_io.m`, `K_ARB_F = 130.78 N/mm`: **`K_per = 65.39 N/mm`**, **`K_one = 32.70 N/mm`**. A 5.2.3. alfejezet Z-bar példájára, `K_HEAVE_F = 70.0 N/mm`: **`K_per = 35.00 N/mm`**, **`K_one = 17.50 N/mm`**.)*

---

#### 2. lépés — Analitikus előméretezés (Torziós rúd + kar / penge soros merevsége)

Az egyoldali rögzítéses modellben ($K_{\text{one}}$) a központi torziós rúd és a két hajlított kar (vagy forgatható penge) **sorba van kötve** (Dixon, 1996, Ch. 4.8, p. 205; Milliken & Milliken, 1995, Ch. 21.1, pp. 756–757):

1. **Torziós rúd / cső merevsége ($K_t$ és karvégre redukált $K_{\text{bar,one}}$):**
   $$I_p = \frac{\pi}{32}\left(d_o^4 - d_i^4\right), \qquad K_t = \frac{G\, I_p}{L_{\text{bar}}}, \qquad K_{\text{bar,one}} = \frac{K_t}{L_{\text{arm}}^2} = \frac{G\, I_p}{L_{\text{bar}}\, L_{\text{arm}}^2}$$
   *(Tömör rúd esetén $d_i = 0$; cső esetén a könnyű, nagy $d_o$ vékonyfalú kivitel adja a legjobb merevség/tömeg arányt!)*

2. **Hajlított karok / forgatható pengék rugalmassága ($C_{\text{arm}}$):**
   - **Fix kar (U-bar / Z-bar):** Egy $L_{\text{arm}}$ hosszú konzoltartó végén ható erőre a lehajlási merevség $K_{\text{arm}} = \frac{3 E I_{\text{arm}}}{L_{\text{arm}}^3}$ (az átmeneti ív és a nyírási alakváltozás kb. $5\text{–}10\%$ plusz lágyságot ad, amit az ANSYS pontosít).
   - **Forgatható téglalap penge (*blade*, szélesség $b$, vastagság $h$, elfordítási szög $\alpha \in [0^\circ, 90^\circ]$):** A két főtehetetlenségi nyomaték $I_{\text{soft}} = \frac{b h^3}{12}$ ($\alpha = 0^\circ$, lapjára hajlítva) és $I_{\text{stiff}} = \frac{h b^3}{12}$ ($\alpha = 90^\circ$, élére állítva). Bármely $\alpha$ szögben a tengelyirányú tangenciális erő irányába eső komponens-lehajlásból adódó egyoldali rugalmasság:
     $$C_{\text{arm}}(\alpha) = \frac{L_{\text{arm}}^3}{3 E}\left(\frac{\cos^2\alpha}{I_{\text{soft}}} + \frac{\sin^2\alpha}{I_{\text{stiff}}}\right)$$
   - **T-bar speciális esete:** Ha a T-bar központi függőleges/vízszintes pengéje tiszta hajlítással dolgozik ($L_T$ hossz, $I_T$ keresztmetszet, $w_T$ kétoldali bekötési távolság), akkor $K_{\text{one}} \approx \frac{3 E I_T}{L_T^3}$ (vagy ha központi torziós cső hajtja a T-kart, azonos az U-bar képlettel, csak a csapágyazás középen van).

3. **Soros eredő merevség ($K_{\text{one}}$) és szilárdsági ellenőrzés:**
   Mivel egyoldali rögzítésnél mindkét kar (bal és jobb) hajlik a torziós rúddal sorban:
   $$\frac{1}{K_{\text{one}}(\alpha)} = \frac{1}{K_{\text{bar,one}}} + 2\, C_{\text{arm}}(\alpha) \quad \Longrightarrow \quad K_{\text{ARB}}(\alpha) = 4\, K_{\text{one}}(\alpha)$$
   A torziós cső maximális csavaró nyírófeszültsége (Milliken & Milliken, 1995, Ch. 21.1, Eq. 21.3, p. 757) és a penge maximális hajlítófeszültsége:
   $$\tau_{\max} = \frac{T_{\text{bar}}\, (d_o / 2)}{I_p} \le \frac{\tau_y}{\text{SF}}, \qquad \sigma_{\text{blade},\max} = \frac{F_{\text{dl}}\, L_{\text{arm}}}{W_{\text{blade}}(\alpha)} \le \frac{\sigma_y}{\text{SF}}$$

**Teljes számpélda a csapat első ARB céljára (`sd_params_io.m`: $K_{\text{ARB},F} = 130.78\text{ N/mm}$, $MR_{\text{ARB}} = 1.00$):**
- **Választott geometria (4130 CrMo acél, $G = 80\text{ GPa}$, $E = 205\text{ GPa}$, $\tau_y \approx 380\text{ MPa}$):**
  - Torziós cső: $d_o = 12.0\text{ mm}$, $d_i = 9.0\text{ mm}$ ($t = 1.5\text{ mm}$), $L_{\text{bar}} = 260\text{ mm}$ $\Rightarrow I_p = 1391.6\text{ mm}^4$, $K_{\text{bar,one}} = 66.91\text{ N/mm}$.
  - Forgatható pengék: $b = 16.0\text{ mm}$, $h = 2.8\text{ mm}$, $L_{\text{arm}} = 80\text{ mm}$.
- **Eredmények a penge szögének függvényében:**
  - $\alpha = 0^\circ$ (legpuhább): $K_{\text{one}} = 13.92$, $K_{\text{per}} = 27.84$, **$K_{\text{ARB}} = 55.68\text{ N/mm}$**
  - $\alpha = 30^\circ$: $K_{\text{ARB}} = 68.91\text{ N/mm}$
  - $\alpha = 45^\circ$: $K_{\text{ARB}} = 90.37\text{ N/mm}$
  - **$\alpha = 60^\circ$ (névleges célpont!):** $K_{\text{one}} = 32.81$, $K_{\text{per}} = 65.63$, **$K_{\text{ARB}} = 131.26\text{ N/mm}$** ($+0.36\%$ a $130.78\text{ N/mm}$-es célhoz képest!)
  - $\alpha = 90^\circ$ (legkeményebb): $K_{\text{one}} = 59.92$, $K_{\text{per}} = 119.84$, **$K_{\text{ARB}} = 239.68\text{ N/mm}$** ($4.3\times$ hangolási átfogás!)
- **Szilárdsági ellenőrzés $2.0\,g$-nél ($\varphi = 0.80^\circ$, $\delta_1 = 8.38\text{ mm}$):** $F_{\text{dl}} = 65.39 \cdot 8.38 = \mathbf{548.0\text{ N}}$, $T_{\text{bar}} = 548.0 \cdot 0.080 = \mathbf{43.84\text{ Nm}} \Rightarrow \tau_{\max} = \mathbf{189.0\text{ MPa}}$ ($\text{SF} = 2.01$, kifáradásbiztos!).

---

#### 3. lépés — 2D Droplink-geometria, $MR_{\text{ARB}}$ optimalizálás és erőátadási szög (`Optimalization` 3. fázis)
A `Optimalization` modul 3. fázisa (`opt_run_arb.m`) a himbakar síkjában elhelyezi a droplink bekötési pontját úgy, hogy a `kt_droplink_mr.m` szerinti ívmenti áttétel ($MR_{\text{ARB}} = \Delta z_w / (r_\perp \Delta\phi)$) illeszkedjen a célhoz.

**Kritikus tervezési szabály — erőátadási szög ($\eta$):** Ha a droplink rúd és a stabilizátor karja között $\eta$ az erőátadási szög (ideálisan $\eta = 90^\circ$ a teljes mozgástartományban!), akkor a droplinkben ébredő tengelyirányú erő a virtuális munkából:

$$F_{\text{droplink}} = \frac{F_{\text{tang}}}{\sin\eta} = \frac{M_{\text{ARB}}}{r_{\text{blade}}\sin\eta}$$

Ha $\eta < 60^\circ$ vagy $\eta > 120^\circ$, a droplink-erő és a csapágy-radiálterhelés rohamosan nő, és erős geometriai nemlinearitás lép fel!

---

#### 4. lépés — 3D Kinematikai ellenőrzés és virtuális munkás droplink-erő (`KinematicTools`)
A `KinematicTools` (`kt_side_post.m`, `kt_droplink_mr.m`) a teljes heave × steer × roll tartományon ellenőrzi:
1. A tényleges nemlineáris $MR_{\text{ARB}}(z_w)$ görbét és a soros szimmetrikus roll-merevséget ($\overline{MR^{-1}} = \frac{1}{2}(MR(z_+)^{-1} + MR(z_-)^{-1})$).
2. A pontos virtuális munka szerinti droplink-erőt ($F_{\text{dl}}$) és az Ericson-féle ütközésmentességet (droplink vs. rocker, váz, pushrod).

---

#### 5. lépés — ANSYS Workbench nemlineáris végeselemes (FEM) validáció
Mivel az analitikus képletek nem tartalmazzák a hegesztési/bordástengelyes átmenetek merevségét, a csapágyházak és vázkonzolok rugalmasságát, valamint a penge nagyelmozdulású (geometriailag nemlineáris) kihajlását/csavarodását, a 3D CAD modellt az **ANSYS Workbench Static Structural** környezetében hitelesítjük (FRT Technical Documentation, 2026, Ch. 7.2, p. 28):
1. **Peremfeltételek:** A torziós cső csapágyfelületeire *Cylindrical Support* (radiális és axiális irány rögzítve, tangenciális elfordulás szabad; vagy valós csapágyház+konzol modellezése a lokális compliance mérésére!).
2. **Terhelési esetek (mindkét ellenőrzés javasolt):**
   - *A eset (teljes szimmetria/antiszimmetria):* Mindkét blade-végre tangenciális erő ($+F/-F$ ARB-nél; $+F/+F$ Z-barnál) $\Rightarrow$ cél: $K_{\text{per}} = K_{\text{dl}} / 2$.
   - *B eset (egyszerűsített 1-oldalas teszt):* Egyik blade-vég tangenciálisan rögzítve, a másikra $+F$ erő $\Rightarrow$ cél: $K_{\text{one}} = K_{\text{dl}} / 4$.
3. **Nagyelmozdulásos (*Large Deflection = On*) söprés:** Minimum $\pm 10^\circ$ blade-elfordulásig (vagy a max. $2.5\,g$ / egykerekes kerékútig) felvesszük az $F(\delta)$ görbét mind az $\alpha = 0^\circ, 45^\circ, 90^\circ$ pengeállásokra (U-barnál az összes furatra), és ellenőrizzük a von Mises ekvivalens feszültséget (különösen a penge tövénél és a hegesztési/bordázott csatlakozásnál!) valamint a csapágy-reakcióerőket.

---

#### 6. lépés — Zárt visszacsatolási hurok és CAD $MR$-korrekció
Ha az ANSYS-ben mért valós $K_{\text{dl,ANSYS}}$ eltér a céltól (tipikusan $10\text{–}20\%$-kal lágyabb az analitikusnál a csapágyház és a kar-csatlakozás rugalmassága miatt!), két lépést teszünk:
1. Ha a CAD csomagolás miatt megváltozott az $MR_{\text{ARB}}$, az új célmerevséget az alábbi pontos skálázással frissítjük (`sd_core_model.m`, L585):
   $$K_{\text{új}} = K_{\text{régi}} \left(\frac{MR_{\text{ARB,új}}}{MR_{\text{ARB,régi}}}\right)^2$$
2. A végleges ANSYS-validált $K_{\text{dl,ANSYS}}$ értéket és a `KinematicTools` $MR_{\text{ARB}}(z_w)$ görbéjét visszaírjuk a `Suspension 2027` bemenetébe, és újraellenőrizzük a $\text{TLLTD}$, $\varphi(2g)$ és $H_{\min}$ értékeket!

![7.2. ábra](../figures/fig_7_2.png)

**7.2. ábra:** U-bar, T-bar, forgatható pengés ARB és Z-bar konstrukciós vázlatai, a forgatható penge $K_{\text{ARB}}(\alpha)$ karakterisztikája ($0\text{–}90^\circ$) a csapat alapmodelljére, valamint a teljes 6-lépéses `Suspension 2027` $\rightarrow$ `Optimalization` $\rightarrow$ `KinematicTools` $\rightarrow$ ANSYS Workbench zárt iterációs folyamatábra.

#### 7.2. táblázat — Stabilizátor-tervezési paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Torziós cső külső átmérő ($d_o \uparrow$, csőfal $t \downarrow$)** | $d_o^4$-nel nő a merevség és $d_o^3$-nal a szilárdság adott tömegnél (kisebb $m$, kisebb $\tau_{\max}$) | Nagyobb csapágy-átmérő és csomagolási helyigény; túl vékony falnál lokális horpadás | A cső túl merevvé válása esetén a pengék/karok veszik át a rugalmasság nagy részét |
| **Karhossz ($L_{\text{arm}} \uparrow$)** | Kisebb droplink-erő ($F_{\text{dl}} \propto 1/L_{\text{arm}}$) és kisebb csapágyterhelés adott $M_{\text{ARB}}$-hez | $L_{\text{arm}}^2$-tel csökken a rúd-merevség és $L_{\text{arm}}^3$-nel a kar hajlítási merevsége! | Nagyobb csomagolási térigény a himbakar és a váz között |
| **ARB áttétel ($MR_{\text{ARB}} \uparrow$, kisebb droplink-út)** | Kisebb blade-elfordulás (lineárisabb működés, kisebb csomagolási lökettér) | $MR_{\text{ARB}}^2$-tel nagyobb $K_{\text{ARB}}$ merevség és $MR_{\text{ARB}}$-rel nagyobb droplink-erő kell | Nagyobb vázkonzol-deformáció (*compliance*) és csapágyterhelés |
| **Pengés ARB átfogása ($b/h$ arány $\uparrow$)** | Nagyobb pályahangolási tartomány ($\alpha = 0^\circ \to 90^\circ$) szerszám nélkül | Vékonyabb $h$ miatt nagyobb hajlítófeszültség $\alpha = 0^\circ$-nál és erősebb nemlineáris kihajlás | ANSYS *Large Deflection* ellenőrzés kötelező a legpuhább és köztes szögeken! |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027` $\rightarrow$ `Optimalization` $\rightarrow$ `KinematicTools` $\rightarrow$ ANSYS):**
> A teljes stabilizátor-átadási tábla közvetlenül a [Suspension 2027/lib/sd_core_model.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L560-L601) (`handover_table` és `write_handover_txt`) függvényből generálódik (`K_dl`, `K_per = K/2`, `K_one = K/4`, mind roll ARB, mind heave Z-bar módra). Az `Optimalization` 3. fázisa ([opt_run_arb.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_run_arb.m)) optimalizálja a droplink 2D bekötési pontját a rocker síkjában, a `KinematicTools` ([kt_droplink_mr.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_droplink_mr.m) és `kt_side_post.m`) pedig kiszámítja az ívmenti $MR_{\text{ARB}}(z_w)$ görbét és a virtuális munkás droplink-erőt az ANSYS Workbench terhelési peremfeltételeihez.

---

### Hivatkozott források (7. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 3 & Ch. 5: Roll Force Distribution & Springs/Stabilizer Bars (pp. 13–18, 25–36).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.8 & Ch. 4.10: Torsion Bars, Z-bar & Anti-Roll Bars (pp. 205, 209–211).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.3 (p. 12), Ch. 4.5 (p. 20) & Ch. 7.2: ANSYS Workbench ARB-merevség és droplink-erő iteráció (p. 28).
- **Haubenreich, R. W. & Law, E. H. (2000):** *An Investigation into the Effects of Suspension Tuning on the Cornering of a Winston Cup Race Car* (SAE 2000-01-3569), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 135–146.
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2 — 3.4. fejezet: Stabilizátor kialakítása és feladata (pp. 34–39).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.3: Installation Ratio for Anti-Roll Bars (p. 599) & Ch. 21.1: Torsion Springs (pp. 755–761).
