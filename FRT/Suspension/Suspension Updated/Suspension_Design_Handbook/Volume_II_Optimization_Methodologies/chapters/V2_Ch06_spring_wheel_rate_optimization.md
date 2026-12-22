# 6. fejezet: Rugó- és kerékmerevség ($K_w, K_s$), *Flat Ride* és aero-platform rugóút-keret optimalizálási módszertana
*(Spring, Wheel Rate, Flat Ride & Aero-Platform Travel Budget Optimization)*

> **Folytonosság az I. kötettel és az 1–5. fejezettel:** Az I. kötet **4.1–4.2.** alfejezeteiben levezettük a talajhatású aero-térképek és az *aero squat* alapegyenleteit, az **5.1.1–5.1.3.** alfejezetekben a csavarrugó-merevség ($K_s$), a kerékmerevség ($K_w$), a soros *ride* merevség ($K_r$), az Olley-féle *Flat Ride* alapelv és a gumiabroncs aszimptotikus merevségi plafonjának ($\eta_{\text{susp}}$) összefüggéseit, a **6.2.1–6.2.2.** alfejezetekben pedig a változó áttételi viszony ($MR(z_w)$) geometriai progresszivitási tagját. A II. kötet **5. fejezetében** meghatároztuk a szerkezeti átviteli hatásfokot ($\eta_{\text{stiff}}$), amely a névleges és a tényleges kerékmerevséget köti össze. Ezeket az alaplevezetéseket nem ismételjük meg; jelen fejezetben **egzakt optimalizálási módszertant dolgozunk ki az első–hátsó kerékmerevség, a Guiggiani-féle $(\rho, \eta)$ modális bólintás–heave csatolás, a nemlineáris rugókarakterisztika (progresszív $MR(z_w)$ vs. hangolt *bump-stop/packer*) és az aerodinamikai rugóút-keret (*Travel Budget*) együttes méretezésére**.

---

## 6.1 Ride frekvencia, *Flat Ride* és modális bólintás–heave hangolás

### 6.1.1 Pálya- és kanyartipológiai hajtóerő és a soros gumiabroncs-korlát

A rugó- és kerékmerevség ($K_{w,F}, K_{w,R}$) megválasztása közvetlenül az 1. fejezetben megfogalmazott **merevség–rugalmasság alap-paradoxon** operatív megvalósítása, amelyet négy Formula Student (FS) dinamikus üzemállapot és a versenyszámok pontsúlyozása vezérel:

1. **Nagysebességű aero-fékezés ($v = 28 \to 10\text{ m/s}$, $a_x = -1.6g$; Autocross, Endurance):** A négyzetesen csökkenő aerodinamikai leszorítóerő és a hosszirányú terhelésátadás ($\Delta F_{z,x} = m |a_x| h_{CG}/L$) együttesen terheli az első tengelyt. Ha $K_{w,F}$ túl lágy, az első hasmagasság a kritikus áramlásleválási küszöb ($h_{\min,\text{stall}}$) alá süllyed, ami hirtelen leszorítóerő-összeomláshoz (*front wing / diffuser stall*) és kiszámíthatatlan $\text{CoP}$-ugráshoz vezet (Katz, 1995, Ch. 6, Fig. 6-32, p. 202).
2. **Egyenetlen, bukkanós gyors kanyar és sorozatos úthullám (Endurance — 325/1000 pont, Autocross — 100/1000 pont):** A Rajamani (2006, Ch. 10.6–10.8, pp. 305–315) negyedautó-átviteli függvényeivel igazolt kompromisszum szerint a kisebb kerékmerevség csökkenti a rugózott tömeg gyorsulását és a sarki dinamikus kerékterhelés-szórást ($\sigma_{F_z}$) a rugózott sajátfrekvencia környezetében, de növeli az alacsony frekvenciás rugóút-igényt (*rattle space*, $|H_{RS}(j\omega)|$).
3. **Állandósult mechanikai kanyarodás és gyorsulás (Skidpad — 75 pont, Acceleration — 75 pont):** Alacsony sebességnél ($v \approx 10\text{–}14\text{ m/s}$) az aerodinamikai terhelés csekély, így a túlzottan kemény főrugók a gumiabroncs soros korlátja miatt rontják a talajkövetést, miközben feleslegesen korlátozzák a hátsó trakciót (Acceleration) és a dőlési egyensúly ARB-vel történő hangolhatóságát.

**A soros gumiabroncs-korlát mint optimalizálási peremfeltétel:** Az I. kötet 5.1.3. alfejezete alapján a kerékre redukált soros ride merevség $K_{r,i} = K_{w,i} K_{\text{tire},i} / (K_{w,i} + K_{\text{tire},i})$, a felfüggesztés elmozdulási hányada pedig $\eta_{\text{susp},i} = K_{\text{tire},i} / (K_{w,i} + K_{\text{tire},i})$ (ahol $i \in \{F, R\}$). Miközben személygépkocsiknál $K_{\text{tire}} \approx 6\text{–}12\, K_w$, addig formula versenyautóknál $K_{\text{tire}} \approx 1\text{–}3\, K_w$ (Guiggiani, 2014, Ch. 8.1, p. 239; Milliken & Milliken, 1995, Ch. 16.1, p. 581). Ha a szerkezeti beépítési hatásfokot (5. fejezet: $\eta_{\text{stiff}} = K_{w,\text{eff}}/K_{w,\text{nom}}$) is figyelembe vesszük, a tényleges, gumiabronccsal és vázzal korrigált ride merevség:

$$K_{r,\text{eff},i} = \left(\frac{1}{\eta_{\text{stiff},i}\, K_{w,\text{nom},i}} + \frac{1}{K_{\text{tire},i}}\right)^{-1}$$

Amint $K_{w,\text{eff},i} > 0.65\, K_{\text{tire},i}$ (azaz $\eta_{\text{susp},i} < 60\%$), a függőleges elmozdulás több mint $40\%$-át a gyakorlatilag csillapítatlan gumiabroncs-karkasz veszi fel ($\zeta_{\text{tire}} \approx 0.03\text{–}0.05$), így a lengéscsillapító elveszíti kontrollját a kerék-ugrálási módus felett. Ez kijelöli a főrugók fizikai felső korlátját az optimalizálási térben.

---

### 6.1.2 Olley-féle *Flat Ride* vs. Guiggiani-féle $(\rho, \eta)$ modális csomópont-optimalizálás

Az I. kötet 5.1.2. alfejezetében bemutatott klasszikus Olley-féle *Flat Ride* feltétel ($f_{r,R}/f_{r,F} \in [1.05, 1.18]$) két független negyedautó-modell időbeli fázisutoléréséből indul ki. A valóságban azonban a karosszéria merev testként **csatolja** az első és hátsó tengelyt a függőleges elmozdulás ($z_s$) és a bólintás ($\theta$) szabadságfokain keresztül. E csatolást a 2-DOF bólintás–heave szabadlengési modell írja le egzaktul (Guiggiani, 2014, Ch. 8.5, pp. 254–265; Rajamani, 2006, Ch. 10.9, pp. 315–318).

Az egységes **ISO 8855** koordinátarendszerben ($+X$ előre, $+Z$ felfelé, $\theta > 0$ fékezési orrsüllyedés; megjegyzés: Guiggiani a bólintást orr-emelkedésre definiálja pozitívnak, ami csak az off-diagonális elemek előjelét tükrözi, a sajátértékeket nem érinti), a tengelyek függőleges elmozdulásai $z_F = z_s - a\theta$ és $z_R = z_s + b\theta$. A soros tengelyszintű ride merevségekkel ($K_{r,\text{ax},F} = 2 K_{r,\text{eff},F}$, $K_{r,\text{ax},R} = 2 K_{r,\text{eff},R}$) a csillapítatlan (vagy arányosan csillapított, $\mathbf{C} = \beta \mathbf{K}$) mozgásegyenlet:

$$\begin{bmatrix} m_{SM} & 0 \\ 0 & I_{yy} \end{bmatrix} \begin{bmatrix} \ddot{z}_s \\ \ddot{\theta} \end{bmatrix} + \begin{bmatrix} K_{r,\text{ax},F} + K_{r,\text{ax},R} & -(K_{r,\text{ax},F} a - K_{r,\text{ax},R} b) \\ -(K_{r,\text{ax},F} a - K_{r,\text{ax},R} b) & K_{r,\text{ax},F} a^2 + K_{r,\text{ax},R} b^2 \end{bmatrix} \begin{bmatrix} z_s \\ \theta \end{bmatrix} = \mathbf{0}$$

Guiggiani (2014, Ch. 8.5.3, Eqs. 8.75–8.76, p. 260) két dimenziótlan alapparamétert vezet be, amelyek teljes mértékben meghatározzák a két sajátmódus alakját és a **modális csomópontok (*modal nodes / oscillation centers*)** helyét:

1. **Dinamikai index (*Dynamic Index*):**
   $$\rho = \frac{I_{yy}}{m_{SM}\, a\, b}$$
2. **Tengelymerevségi nyomatékarány (*Stiffness Ratio*):**
   $$\eta = \frac{K_{r,\text{ax},F}\, a}{K_{r,\text{ax},R}\, b}$$

**Alapvető első elvű összefüggés a *Flat Ride* és a modális tér között:** Behelyettesítve a sarki rugózott tömegeket ($m_{1F} = \frac{1}{2} m_{SM} \frac{b}{L}$ és $m_{1R} = \frac{1}{2} m_{SM} \frac{a}{L}$), egzaktul adódik, hogy Guiggiani $\eta$ paramétere nem más, mint a független ride frekvenciák arányának reciprok négyzete:

$$\eta = \frac{2 K_{r,F}\, a}{2 K_{r,R}\, b} = \frac{K_{r,F} / m_{1F}}{K_{r,R} / m_{1R}} = \left(\frac{f_{r,F}}{f_{r,R}}\right)^2$$

A csatolt rendszer sajátvektorai $\mathbf{v}_j = [Z_{s,j},\; 1]^T$ ($j=1,2$), amelyekhez tartozó ISO-koordinátájú csomópont ($x_{\text{node},j} = Z_{s,j}$, ahol $x_{\text{node}} > 0$ a súlypont *előtti*, $x_{\text{node}} < 0$ a súlypont *mögötti* pont, amely az adott módusban nem végez függőleges mozgást):

- **$\eta = 1$ (tiszta heave/pitch szétcsatolás):** A merevségi mátrix diagonális, az első módus tiszta függőleges transzláció ($x_{\text{node},1} \to \infty$), a második tiszta bólintás a súlypont körül ($x_{\text{node},2} = 0$), és $(\omega_1 / \omega_2)^2 = \rho$ (Guiggiani, 2014, Ch. 8.5.3.1, p. 261).
- **$\rho = 1$ (tengelyenkénti szétcsatolás):** Amint Rajamani (2006, Ch. 10.9, pp. 316–318) és Guiggiani (2014, Ch. 8.5.3.2, pp. 261–262) is levezeti, $I_{yy} = m_{SM} a b$ esetén a csomópontok pontosan az első és hátsó tengely fölé esnek ($x_{\text{node}} = +a$ és $-b$), így az első és hátsó tengely lengései egymástól függetlenül tervezhetők, és $(\omega_1/\omega_2)^2 = \eta$.
- **A $\rho = \eta = 1$ elfajult zóna (*Degenerate Zone*, TILOS!):** Ha egyidejűleg $\rho \approx 1$ és $\eta \approx 1$, akkor $\omega_1 = \omega_2$, a rendszermátrix $\mathbf{A} = -\mathbf{M}^{-1}\mathbf{K}$ az egységmátrix skalárszorosává válik, és **bármely pont lehet csomópont** (Guiggiani, 2014, Ch. 8.5.3.3, p. 262). Valós járművön e pont közvetlen környezetében minimális gumi-nyomásváltozás, pilóta- vagy üzemanyagtömeg-eltérés is drámaian, kiszámíthatatlanul ugráltatja a bólintási csomópontot — instabillá téve a nagysebességű aero-egyensúlyt!
- **Arányos csillapítási feltétel:** A rögzített, szinkron modális csomópontok csak akkor maradnak meg csillapított rendszerben is, ha $\beta = c_F / K_{r,\text{ax},F} = c_R / K_{r,\text{ax},R}$ (Guiggiani, 2014, Ch. 8.5.3 & 8.7, pp. 257, 265); nem-arányos csillapításnál a csomópontok minden lengésperiódusban $-\infty$ és $+\infty$ között vándorolnak (ennek csillapítási optimalizálását a 9. fejezet részletezi).

#### 6.1. táblázat: Modális sajátfrekvenciák és ISO csomópont-helyzetek egy reprezentatív FS járműre ($m_{SM} = 210\text{ kg}$, $L = 1.55\text{ m}$, $w_F = 48\%$, $K_{\text{tire}} = 100\text{ N/mm}$, $f_{r,F} = 3.50\text{ Hz}$)

| Eset ($\rho$, $\eta$) | $f_{r,R}/f_{r,F}$ | $f_1$ (heave/bounce) [Hz] | $x_{\text{node},1}$ [m] (CG-től $+X$) | $f_2$ (pitch) [Hz] | $x_{\text{node},2}$ [m] (CG-től $+X$) | Fizikai értékelés (FS aero & kezelhetőség) |
|---|---:|---:|---:|---:|---:|---|
| **Tipikus kompakt FS ($\rho = 0.75$, $\eta = 0.826$)** | **$1.100$** | **$3.624$** | **$-2.18\text{ m}$** (hátsó tengely mögött) | **$4.294$** | **$+0.21\text{ m}$** (CG előtt, pilóta közelében) | **Optimális tartomány:** tiszta Flat Ride, jól elkülönülő módusok, stabil csomópontok |
| Kompakt FS, egyenlő $f_r$ ($\rho = 0.75$, $\eta = 1.000$) | $1.000$ | $3.500$ | $\pm\infty$ (tiszta heave) | $4.041$ | $0.00\text{ m}$ (CG-ben) | Nincs Flat Ride fázisutolérés $\to$ tartósabb bólintás bukkanó után |
| Nagy $I_{yy}$ FS ($\rho = 0.95$, $\eta = 0.826$) | $1.100$ | $3.541$ | $-0.95\text{ m}$ | $3.905$ | $+0.60\text{ m}$ | Pitch-csomópont előrecsúszik az első tengely felé $\to$ hátsó diffúzor jobban mozog |
| **Elfajult zóna ($\rho = 1.00$, $\eta = 0.999$)** | $1.000$ | **$3.500$** | **$-0.74\text{ m}$** *(instabil!)* | **$3.502$** | **$+0.81\text{ m}$** *(instabil!)* | **TILOS!** $\omega_1 \approx \omega_2$, csomópontok hiperérzékenyek minden zavarra (Guiggiani, 2014) |
| Nagy túlnyúlás ($\rho = 1.10$, $\eta = 0.826$) | $1.100$ | $3.396$ | $-0.48\text{ m}$ *(tengelyek közt!)* | $3.785$ | $+1.36\text{ m}$ *(orr előtt!)* | **Módus-inverzió:** az alacsonyabb frekvenciás módus válik dominánsan bólintóvá! |

*Kulcsmegállapítás Formula Studentre:* A kompakt tömegkoncentráció (középmotor vagy középre helyezett akkupakk) miatt egy jól megtervezett FS autó dinamikai indexe tipikusan $\rho \in [0.70, 0.85]$ (alacsonyabb a közúti autók $\rho \approx 0.90\text{–}0.97$ értékénél). Ennek köszönhetően az Olley-féle *Flat Ride* ablak ($\eta \in [0.72, 0.91]$) **természetes módon távol tartja a járművet a $\rho = \eta = 1$ elfajult zónától**, miközben a bólintási csomópont ($x_{\text{node},2} \approx +0.15\text{–}0.35\text{ m}$) a súlypont és a pilóta közé esik.

![V2-6.1. ábra](../figures/fig_v2_6_1.png)

**V2-6.1. ábra:** Guiggiani-féle $( \rho, \eta )$ modális frekvencia-szeparációs térkép a $\rho \approx 1, \eta \approx 1$ elfajult zóna kiemelésével, valamint az Olley-féle *Flat Ride* bólintás-lecsengési fázisszinkronizáció bukkanó áthaladáskor ($v = 16\text{ m/s}$, $L = 1,55\text{ m}$).

---

## 6.2 Lineáris vs. progresszív kerékmerevség-formálás, felütközésgátlók és aero-platform rugóút-keret

### 6.2.1 Lineáris vs. progresszív (*Rising Rate*) $K_w(z_w)$ formálás és *bump-stop/packer* stratégia

Amint az I. kötet 4.2.2. alfejezete igazolta, egy nagy leszorítóerejű FS autóban a pusztán lineáris, puha sarki rugók nagy sebességnél és fékezéskor felülnek, míg a lineárisan megkeményített főrugók tönkreteszik a lassú kanyarodási mechanikai tapadást ($\sigma_{F_z} \uparrow$) és átlépik a gumiabroncs $\eta_{\text{susp}}$ plafonját. A nemlineáris rugózási karakterisztika kialakítására **négy műszaki eszköz** áll rendelkezésre (Milliken & Milliken, 1995, Ch. 16.3, pp. 596–597; Dixon, 1996, Ch. 4.8–4.9, pp. 206–208; OptimumG, 2015a, pp. 62–68):

1. **Progresszív himbakar-áttétel ($MR(z_w)$, $MR'(z_w) < 0$ — *Rising Rate*):** Az I. kötet 6.2.1. alfejezete és Milliken & Milliken (1995, p. 596, Table 16.2) alapján a pontos kerékmerevség:
   $$K_w(z_w) = \frac{K_s}{MR(z_w)^2} - F_s(z_w)\,\frac{MR'(z_w)}{MR(z_w)^2}$$
   Egy reprezentatív FS első tengelyre ($K_{w0} = 32.23\text{ N/mm}$, $MR_0 = 1.10$, progresszív lejtés $MR' = -0.008\text{ mm}^{-1}$): kirugózásban ($z_w = -15\text{ mm}$) $K_w = 26.97\text{ N/mm}$, statikus pontban ($z_w = 0$) a geometriai tag máris $+4.28\text{ N/mm}$-t ($+13.3\%$-ot) ad ($K_w = 36.51\text{ N/mm}$), míg $z_w = +20\text{ mm}$ berugózásnál $K_w = \mathbf{56.93\text{ N/mm}}$-re emelkedik (ebből $+12.80\text{ N/mm}$ tiszta geometriai tag!).
   - **Kritikus mellékhatások:** (a) A relatív csillapítási tényező $\zeta(z_w) \propto 1/MR(z_w)$ arányban eltolódik ($z_w = -15 \to +20\text{ mm}$ között $\zeta/\zeta_0 = 0.90 \to 1.17$, azaz $+30\%$ ingadozás!), így a lengéscsillapító csak egy szűk munkaponton marad optimális; (b) Kanyarodáskor a külső kerék berugózva felkeményedik, a belső kirugózva ellágyul $\to$ aszimmetrikus, dőlésfüggő roll-merevség és enyhe váz-süllyedés (*negative jacking*); (c) Csak rocker-cserével módosítható a pályán.
2. **Progresszív csavarrugó (változó menetemelkedésű / kúpos huzalú rugó):** A menetek fokozatos összeérésével csökken az aktív menetszám $N$ (Dixon, 1996, Ch. 4.8, p. 206). Előnye, hogy $MR$ állandó maradhat, hátránya viszont a pontatlan, gyártástűrésre érzékeny átmeneti pont, a menetek összeéréséből adódó lokális súrlódás és a korlátozott versenyrúgó-kínálat.
3. **Lineáris főrugó + hangolt elasztomer felütközésgátló és hézagoló (*Tuned Microcellular Urethane Bump-Stop + Packer*):** Kis és közepes berugózáson ($z_w < z_{\text{gap}}$) a tiszta lineáris főrugó ($K_w = \text{konst.}$) és az állandó csillapítási tényező ($\zeta = \text{konst.}$) biztosítja a maximális mechanikai tapadást. Egy pontosan kalibrált $z_{\text{gap}}$ hézag (*packer*-alátétekkel $0.5\text{–}1.0\text{ mm}$-es lépésekben hangolható!) után lép be a progresszív poliuretán (MCU) *bump-stop* ($K_{\text{bs}}(z)$), amely meredeken megnöveli az eredő merevséget nagysebességű aero-squat és kemény fékezés alatt — megállítva a karosszériát még $h_{\min,\text{stall}}$ felett (Dixon, 1996, Ch. 4.9, p. 208).
   - **Veszélyes hibamód (*Mid-Corner Bump-Stop Hit*):** Ha $z_{\text{gap}}$ túl kicsi, és a külső kerék **kanyarodás közben** ül fel a bump-stopra, akkor az adott tengely roll-merevsége hirtelen megugrik ($\Delta K_{\varphi} = \frac{1}{4} K_{\text{bs}} T^2$!), ami azonnali, drasztikus $\text{TLLTD}$-ugrást és váratlan alul- vagy túlkormányozottságot (*snap oversteer* hátsó felülésnél!) okoz! Ezért *packer* alkalmazásakor kötelező ellenőrizni a kombinált kanyarodási + aero + bukkanó külső kerékutat, vagy a bump-stopot a **3. heave-elemre** kell szerelni (amely rollban nem lép be!).
4. **Dedikált 3. heave-rugó / Z-bar (részletesen a 8. fejezetben):** A legtisztább fizikai megoldás, mivel a szimmetrikus heave-terhelést (aero + fékezés) teljesen szétválasztja a rolltól — ráadásul ha a *packer/bump-stop* a 3. elemen ül, a kanyarodási *mid-corner* roll-ugrás kockázata **teljesen megszűnik**! *(Fejlett távlati kiegészítésként az **inerter** frekvenciafüggő $K_w - b\Omega^2$ rugólágyítóként képes összebékíteni a kemény aero-rugót a nagyfrekvenciás talajkövetéssel; Guiggiani, 2014, Ch. 8.2.1 & 8.3.3, pp. 243, 251.)*

---

### 6.2.2 Az aero-platform rugóút-keret (*Travel Budget*) egzakt felbontása

A talajhatású első szárny és diffúzor nyomáseloszlása ($C_p$) extrém módon érzékeny a talajrésre: Katz (1995, Ch. 6, Fig. 6-32, p. 202) szélcsatorna-eredményei alapján a talajrés növekedésével a szívócsúcs meredeken esik, míg a kritikus $h_{\min,\text{stall}}$ küszöb alatt a határrétegek összeérnek és az áramlás leválik (*choking / stall*). A futómű tervezőjének ezért minden kritikus üzemállapotra teljesítenie kell a **dinamikus rugóút-keret (*Aero-Platform Travel Budget*)** egyenlőtlenségét:

$$h_{\text{dyn},i}(v, a_x, a_y) = h_{0,i} - \Big[\underbrace{z_{\text{aero,susp},i}(v) + z_{\text{aero,tire},i}(v)}_{\text{aero squat}} + \underbrace{z_{\text{brk,susp},i}(a_x) + z_{\text{brk,tire},i}(a_x)}_{\text{fékezési pitch (AD/AL-lel)}} + \underbrace{\Delta z_{\text{roll},i}(a_y)}_{\text{szárnyvég-süllyedés}} + \underbrace{3\sigma_{z_{\text{susp}},i}(v)}_{\text{3}\sigma\text{ bukkanó-tartalék}}\Big] \ge h_{\min,\text{stall},i}$$

ahol:
- $z_{\text{aero,susp},i} = \int_0^{F_{z,\text{aero},i}} K_{\text{heave},i}^{-1}(F)\,dF$ és $z_{\text{aero,tire},i} = F_{z,\text{aero},i} / (2 K_{\text{tire},i})$;
- $z_{\text{brk,susp},F} = \frac{m |a_x| h_{CG}}{L}\frac{1 - \text{AD}}{K_{\text{heave},F}}$ és $z_{\text{brk,tire},F} = \frac{m |a_x| h_{CG}}{2 L K_{\text{tire},F}}$ (a gumiabroncs összenyomódását az Anti-Dive *nem* csökkenti!);
- $\Delta z_{\text{roll},F} = \frac{b_{\text{wing}}}{2}\sin\varphi(a_y)$ a kanyarodáskor a külső első szárnyvégnél fellépő magasságvesztés;
- $3\sigma_{z_{\text{susp}},i}(v)$ a pálya ISO-érdességéből (1. fejezet) adódó 99.7%-os valószínűségű dinamikus rugóút-tartalék (figyelembe véve a gáztöltésű lengéscsillapító $\sim 150\text{–}200\text{ N}$-os nyomásából eredő néhány milliméteres statikus emelést is; Dixon, 1996, Ch. 4.9, p. 208).

**Kvantitatív FS esettanulmány (első tengely, $h_{0,F} = 32.0\text{ mm}$, $h_{\min,\text{stall}} = 12.0\text{ mm}$, $C_L A = 4.2\text{ m}^2$, $\text{CoP} = 48\%$, $K_{\text{tire}} = 100\text{ N/mm}$, $\text{AD} = 25\%$, $\sigma_{z_{\text{susp}}} = 2.0\text{ mm}$):**
- **Tisztán lineáris, *Flat Ride* optimális főrugó ($K_{w,F} = 32.23\text{ N/mm}$, $K_{\text{heave},F} = 64.46\text{ N/mm}$):**
  - *Végsebesség ($v_{\max} = 30\text{ m/s}$, $F_{z,\text{aero},F} = 1088.6\text{ N}$):* $z_{\text{aero,susp}} = 16.89\text{ mm}$, $z_{\text{aero,tire}} = 5.44\text{ mm}$, $3\sigma = 6.00\text{ mm}$ $\Rightarrow$ $h_{\text{dyn}} = \mathbf{3.67\text{ mm}} < 12.0\text{ mm}$ (**STALL!**).
  - *Nagysebességű aero-fékezés ($v = 25\text{ m/s}$, $a_x = -1.6g$, $F_{z,\text{aero},F} = 756.0\text{ N}$, $\Delta F_{z,\text{brk}} = 708.9\text{ N}$):* $z_{\text{aero,susp}} = 11.73\text{ mm}$, $z_{\text{aero,tire}} = 3.78\text{ mm}$, $z_{\text{brk,susp}} = 8.25\text{ mm}$, $z_{\text{brk,tire}} = 3.54\text{ mm}$, $3\sigma = 6.00\text{ mm}$ $\Rightarrow$ összesen **$33.30\text{ mm}$** $\Rightarrow$ $h_{\text{dyn}} = \mathbf{-1.30\text{ mm}}$ (**FELÜLÉS!**).
- **Ugyanez a lineáris főrugó + hangolt elasztomer *bump-stop/packer* ($z_{\text{gap}} = 6.0\text{ mm}$, $K_{\text{bs}} = 120\text{ N/mm/sarok}$):**
  - Kis és közepes sebességű kanyarokban ($z_w < 6.0\text{ mm}$) a mechanikai tapadás 100%-ban megőrzi a puha $32.23\text{ N/mm}$-es lineáris karakterisztikát!
  - Aero-fékezéskor ($v = 25\text{ m/s}$, $a_x = -1.6g$, $F_{\text{susp,brk}} = 1287.7\text{ N}$) a felfüggesztés összenyomódása $19.98\text{ mm}$-ről **$8.96\text{ mm}$-re** csökken, a nagy merevségű zónában a $3\sigma$ bukkanó-elmozdulás $\approx 3.0\text{ mm}$-re mérséklődik $\Rightarrow$ $h_{\text{dyn}} = 32.0 - (8.96 + 3.78 + 3.54 + 3.00) = \mathbf{12.72\text{ mm}} \ge 12.0\text{ mm}$ (**BIZTONSÁGOS!**).

![V2-6.2. ábra](../figures/fig_v2_6_2.png)

**V2-6.2. ábra:** Aero-platform rugóút-keret (*Travel Budget*) sávdiagram ($h_0 = 32\text{ mm}$, $h_{\text{stall}} = 12\text{ mm}$) három beállításra, valamint lineáris és progresszív + *packer/bump-stop* kerékerő ($F_w(z_w)$) és pillanatnyi merevség ($K_w(z_w)$) karakterisztikák.

---

## 6.3 Teljes optimalizálási módszertan: $K_{w,F}, K_{w,R}, MR(z_w)$ és *bump-stop* hézag

### 6.3.1 Explicit matematikai optimalizálási feladat

- **Döntési változók vektora:**
  $$\mathbf{x} = \begin{bmatrix} K_{w,F},\; K_{w,R},\; MR_{0,F},\; MR_{0,R},\; MR'_F,\; MR'_R,\; z_{\text{gap},F},\; z_{\text{gap},R},\; K_{\text{bs},F},\; K_{\text{bs},R} \end{bmatrix}^T$$
  *(3-rugós / heave-elemes architektúránál $z_{\text{gap}}, K_{\text{bs}}$ a 3. elemre kerül, a sarki $MR'$ pedig közel lineáris, $MR' \approx 0$ marad.)*

- **Pályasúlyozott többkritériumú célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{ride-aero}}(\mathbf{x}) = w_{\text{grip}} \frac{\sigma_{F_z,F}^2(\mathbf{x}) + \sigma_{F_z,R}^2(\mathbf{x})}{\sigma_{F_z,\text{ref}}^2} + w_{\text{aero}} \sum_{k \in \mathcal{S}_{\text{op}}} \alpha_k \left[\frac{\Delta(C_L A)_k(\mathbf{x})}{C_L A_{\text{nom}}}\right]^2 + w_{\text{pitch}} \frac{\int_0^{T} \theta^2(t;\mathbf{x})\,dt}{\Theta_{\text{ref}}^2} + w_{\zeta} \max_{z_w} \left|\frac{\zeta(z_w)}{\zeta_0} - 1\right|^2$$
  ahol $\mathcal{S}_{\text{op}}$ a kiértékelt dinamikus üzemállapotok halmaza (lassú hajtű, gyors sweeper, végsebesség, aero-fékezés, bukkanós kanyar), a súlyok pedig a Formula Student pontsúlyozáshoz igazodnak (pl. Endurance/Autocross-domináns aero-autónál $w_{\text{grip}} = 0.35$, $w_{\text{aero}} = 0.40$, $w_{\text{pitch}} = 0.15$, $w_\zeta = 0.10$; aero nélküli autónál $w_{\text{aero}} \to 0$, $w_{\text{grip}} \to 0.65$).

- **Fizikai, dinamikai és FSG szabályzati kényszerek:**
  1. **FSG minimális kerékút-korlát:** $\Delta z_{\text{tot},i} = z_{\text{bump,max},i} + |z_{\text{reb,max},i}| \ge 50.8\text{ mm}$ (legalább $25.4\text{ mm}$ berugózás és $25.4\text{ mm}$ kirugózás).
  2. **Aero-platform *stall* korlát:** $h_{\text{dyn},i}(v, a_x, a_y) \ge h_{\min,\text{stall},i}$ minden $(v, a_x, a_y) \in \mathcal{S}_{\text{op}}$ üzemállapotban.
  3. ***Flat Ride* és elfajult zóna elkerülése:**
     $$\frac{f_{r,R}}{f_{r,F}} \in [1.05,\; 1.18] \;\Longleftrightarrow\; \eta \in [0.72,\; 0.91], \qquad \sqrt{(\rho - 1)^2 + (\eta - 1)^2} \ge 0.10$$
  4. **Gumiabroncs-plafon (*Suspension Travel Share*):** $\eta_{\text{susp},i} = \frac{K_{\text{tire},i}}{K_{w,\text{eff},i} + K_{\text{tire},i}} \ge 0.60$ (azaz $K_{w,\text{eff},i} \le 0.67\, K_{\text{tire},i}$ a lineáris sarki munkatartományban).
  5. **Kanyarodási *bump-stop* tilalom (2-rugós rendszernél):** $z_{\text{gap},i} > z_{\text{aero,corner},i} + \frac{T_i}{2}\sin\varphi_{\max}$ (a külső kerék tiszta kanyarodásban ne üljön fel váratlanul a bump-stopra!).
  6. **Mechanikai és csomagolási korlátok:** $\Delta L_{d,i} = \int_{z_{\min}}^{z_{\max}} \frac{dz_w}{MR_i(z_w)} \le L_{\text{stroke,max}} - 5\text{ mm}$; rugó összezáródás (*coil-bind*) elleni tartalék $\ge 15\%$ a maximális berugózásnál; $MR_{0,i} \in [0.85, 1.35]$ (túl nagy $MR_0$ felnagyítja a lokális bekötési rugalmasságot és rontja a damper-dugattyúsebességet!).

---

### 6.3.2 Alternatív célérték-alapú tervezés és kritikus összehasonlítás

A hagyományos célérték-kaszkád (2. fejezet) nem old meg nemlineáris optimalizálást, hanem tapasztalati célértékekből invertál:
1. $f_{r,F}^* = 3.2\text{–}3.8\text{ Hz}$ (aero-FS) vagy $2.2\text{–}2.8\text{ Hz}$ (aero nélküli FS);
2. $f_{r,R}^* = (1.08\text{–}1.12)\, f_{r,F}^*$;
3. Soros inverzióval $K_{w,i}^* = \frac{K_{r,i}^* K_{\text{tire},i}}{K_{\text{tire},i} - K_{r,i}^*}$, majd $K_{s,i}^* = \frac{K_{w,i}^* MR_{0,i}^2}{\eta_{\text{stiff},i}}$;
4. Végsebességű aero-squat korlát ellenőrzése ($x_{\text{susp}} \le h_0 - h_{\min,\text{stall}} - x_{\text{tire}}$), és szükség esetén $z_{\text{gap}}$ vagy 3. heave-rugó beillesztése.

**Kritikus összehasonlítás — mikor konvergálnak és mikor divergálnak?**
- **Konvergencia:** Sima aszfalton (ISO A/B), kis vagy mérsékelt aerodinamikával ($C_L A < 2.5\text{ m}^2$) és kompakt tömegkoncentrációval ($\rho \approx 0.75\text{–}0.85$) a célérték-kaszkád és a közvetlen numerikus optimalizálás eredménye **$5\text{–}8\%$-on belül egybeesik**, mert a lineáris sarki rugó egyszerre elégíti ki a mechanikai tapadási és a platform-követelményeket.
- **Divergencia:** Nagy leszorítóerőnél ($C_L A \ge 3.5\text{–}5.0\text{ m}^2$) és egyenetlen FS reptéri betonon (ISO C) a két módszer élesen szétválik: a puszta $f_r^*$ célérték **alulbecsüli** a kombinált aero-fékezés + $3\sigma$ bukkanó *Travel Budget* igényét (vagy túlságosan kemény lineáris rugót kényszerít ki, amely $K_w/K_{\text{tire}} > 0.7$-nél tönkreteszi $\sigma_{F_z}$-t). Ezzel szemben a numerikus optimalizáló automatikusan a **kétzónás megoldás** (lágy lineáris alaprugó + precízen elhelyezett $z_{\text{gap}}$ *packer* vagy 3. heave-elem) felé konvergál, és explicit figyelembe veszi a $(\rho, \eta)$ modális csomópont-érzékenységet és a $MR(z_w)$ miatti $\zeta(z_w)$-torzulást is.

---

### 6.3.3 Lépésről lépésre alkalmazható mérnöki döntési munkafolyamat

1. **Alapadatok és korlátok rögzítése:** Határozzuk meg $m_{SM}, a, b, I_{yy}, K_{\text{tire}}(p_{\text{infl}})$, az 5. fejezetből $\eta_{\text{stiff}}$, valamint az aero-térképből $C_L A(h_F, h_R)$, $\text{CoP}$ és $h_{\min,\text{stall}}$ értékeit. Számítsuk ki a dinamikai indexet: $\rho = I_{yy}/(m_{SM} a b)$.
2. **Alap *ride* frekvencia és $(\rho, \eta)$ ellenőrzés:** Válasszuk ki a kiinduló $f_{r,F}$ értéket a pálya ISO-osztálya szerint, állítsuk be $\eta = (f_{r,F}/f_{r,R})^2 \in [0.72, 0.91]$-re, és ellenőrizzük, hogy $(\rho, \eta)$ legalább $0.10$ távolságra legyen az $(1, 1)$ elfajult ponttól, és a bólintási csomópont ($x_{\text{node},2}$) a súlypont közelében/előtt maradjon.
3. **Gumiabroncs-plafon és szerkezeti korrekció:** Invertáljuk $K_{w,\text{eff},i}$-t a soros $K_{\text{tire}}$-rel; ellenőrizzük $\eta_{\text{susp},i} \ge 0.60$-at, majd osszuk el $\eta_{\text{stiff},i}$-vel a névleges kerékmerevséghez.
4. **Teljes *Travel Budget* audit:** Ellenőrizzük $h_{\text{dyn}}$ értékét végsebességen ($v_{\max}$), csúcs aero-fékezésnél ($v_{\text{brk}}, a_{x,\max}$) és gyors kanyarban ($v_{\text{crn}}, \varphi_{\max}$) a $3\sigma_{z_{\text{susp}}}$ bukkanó-tartalékkal együtt.
5. **Nemlinearitás és architektúra-választás:**
   - Ha a lineáris rugó teljesíti a *Travel Budget*-et $\to$ maradjunk a **lineáris $MR(z_w)$** ($|MR'| \le 0.003\text{ mm}^{-1}$) mellett (legjobb csillapítási állandóság!).
   - Ha csak végsebességen / kemény fékezéskor sérti $h_{\min,\text{stall}}$-t $\to$ alkalmazzunk **hangolt MCU *bump-stop/packer*-t** (ellenőrizve a kanyarodási *mid-corner* hézagot!) vagy **3. heave-elemet** (8. fejezet).
   - Enyhe progresszív $MR(z_w)$ ($MR' \in [-0.006, -0.003]\text{ mm}^{-1}$) csak akkor indokolt, ha nincs 3. elem és a damper-szelepelés tolerálja a $\pm 10\text{–}15\%$-os $\zeta(z_w)$-eltolódást.
6. **Hardver-realizáció és iteráció:** Konvertáljuk $K_{w,\text{nom},i}$-t diszkrét, szabványos csavarrugó-merevségre ($K_s = K_{w,\text{nom}} MR_0^2$, pl. $25\text{ lbs/in}$ lépésekben), ellenőrizzük a damper-löketet ($\Delta L_d$) és a *coil-bind* tartalékot, majd csatoljuk vissza a tényleges $K_w(z_w)$ görbét a 7–9. fejezetek (Roll Center, ARB/heave és arányos csillapítás) modelljébe!

---

### 6.3.4 Architektúra-, működtetési és topológiai összehasonlítás, érzékenységek és hibamódok

#### 6.2. táblázat: Kerékmerevség-formálási stratégiák összehasonlítása (Lineáris vs. Progresszív $MR(z)$ vs. *Bump-Stop/Packer* vs. 3. Heave-elem)

| Értékelési szempont | Lineáris rugó + Lineáris $MR$ | Lineáris rugó + Progresszív $MR(z)$ | Lineáris rugó + Hangolt MCU *Bump-Stop/Packer* | Lineáris sarokrugó + 3. Heave-elem (Z-bar / 3. rugó) |
|---|---|---|---|---|
| **Aero-platform kontroll ($h_{\text{dyn}} \ge h_{\text{stall}}$)** | Gyenge (vagy túl kemény rugó kell) | Közepes–jó (fokozatos felkeményedés) | **Kiváló** (éles, kalibrált ütközési fal) | **Kiváló** (folyamatos, rolltól független) |
| **Lassú mechanikai tapadás ($\sigma_{F_z}$)** | **Kiváló** (ha lágy) | Jó (kis kerékúton lágy) | **Kiváló** ($z_w < z_{\text{gap}}$ alatt tiszta lineáris) | **Kiváló** (sarki rugó lágy maradhat) |
| **Csillapítási állandóság ($\zeta(z_w)$)** | **Tökéletes** ($\zeta = \text{konst.}$) | **Gyenge** ($\zeta \propto 1/MR(z)$ eltolódik!) | Jó ($z_w < z_{\text{gap}}$); belépés után alulcsillapított! | **Kiváló** (opcionális 3. damperrel!) |
| **Kanyarodási roll-linearitás** | **Tökéletes** (szimmetrikus) | Aszimmetrikus (külső keményebb) | **Kockázatos!** (*mid-corner hit* $\to$ TLLTD-ugrás) | **Tökéletes** (rollban 0 merevség) |
| **Pályaoldali hangolhatóság** | Kiváló (rugócsere) | Rossz (rocker-csere kell!) | **Kiváló** ($0.5\text{ mm}$ *packer*-alátét!) | Kiváló (3. rugó + *packer*) |
| **Tömeg, csomagolás, *stiction*** | **Legjobb** | Jó | **Legjobb** (nincs plusz mechanizmus) | Közepes (+1 elem, több csukló) |

**Működtetési elrendezés és topológia (DAA vs. 5-linkes Multilink) hatása a rugó-optimalizálásra:**
- **Közvetlen (*direct-acting*) vs. Pushrod/Pullrod működtetés:** Közvetlen elrendezésnél a lengőkar-geometria gyakran kedvezőtlen (túl nagy vagy degresszív) $MR(z_w)$ görbét kényszerít ki, és csökkenti a hasznos damper-löketet. Pushrod/pullrod + himbakar elrendezéssel $MR_0 \approx 1.0\text{–}1.15$ és a célzott $MR'(z_w)$ szabadon formálható (OptimumG, 2015a, p. 62; I. kötet 6.1.2.); ugyanakkor pullrodnál a laposabb rúd-belépési szög ($\beta_{\text{pull}} \approx 22\text{–}32^\circ$) $1.3\text{–}1.6\times$ nagyobb erőt ad a rocker-csapágyra, ami csökkenti $\eta_{\text{stiff}}$-et (5. fejezet) és korrekciót igényel $K_{s,\text{nom}}$ megválasztásánál!
- **Double A-Arm (DAA) vs. 5-linkes Multilink (ML) topológia hatása:** A 3. fejezetben bemutatott 5-linkes Multilink elrendezésnél (különösen agymotoros 10" felni-csomagolásban) nincs zárt háromszög-lengőkar, így a pushrod/pullrod külső bekötése kizárólag a **kerékagyra (*upright*)** vagy egy dedikált hajlításálló lengőrúdra kerülhet (Rensen, 2019; Lamers, 2008). Mivel az ML elrendezésben a virtuális kormányzási csavartengely (ISA) kormányzáskor vándorol, a kerékagyra kötött pushrod kormányzás közben enyhe $MR(\delta)$ eltérést és *jacking*-hatást okozhat — ezért 5-linkes ML-nél a rugóút-keret (*Travel Budget*) ellenőrzését nem csak tiszta heave-ben, hanem **kombinált berugózás + bekormányzás** ($z_w \times \delta$) állapotban is el kell végezni!

#### 6.3. táblázat: Rugó- és *Travel Budget* paraméterek érzékenységi és hibamód-mátrixa

| Paraméter / Hiba | Fizikai hatás növeléskor | Domináns mellékhatás / Tipikus FS hibamód |
|---|---|---|
| **$K_w / K_{\text{tire}} > 0.67$** | Csökkenti $z_{\text{aero,susp}}$-t, de $K_r$ aszimptotikusan telítődik | $\eta_{\text{susp}} < 60\%$: a csillapítatlan gumiabroncs pattogása dominál, meredeken romlik $\sigma_{F_z}$ és a tapadás |
| **$(\rho, \eta) \to (1, 1)$** | Összeolvad a heave és pitch sajátfrekvencia ($\omega_1 \approx \omega_2$) | **Modális instabilitás:** apró tömeg- vagy guminyomás-eltérésre vándorló csomópontok (Guiggiani, 2014) |
| **Túl agresszív $MR'$ ($<-0.012\text{ mm}^{-1}$)** | Erős geometriai progresszivitás nagy berugózásban | $\zeta(z_w)$ akár $\pm 25\%$-kal eltolódik; aszimmetrikus roll-merevség; kemény külső kerék bukkanón |
| **Túl kicsi $z_{\text{gap}}$ (2-rugós autón)** | Korai *bump-stop* belépés véd az aero-stall ellen | ***Mid-corner bump-stop hit*:** kanyar közben hirtelen megugró tengely-rollmerevség $\to$ váratlan megcsúszás |
| **Elhanyagolt $z_{\text{tire}}$ a *Travel Budget*-ben** | Alulbecsült összsüllyedés ($5\text{–}9\text{ mm}$ hiba végsebességnél!) | Látszólag megfelelő rugóval is leér a padlólemez és *stall*-ol a diffúzor fékezéskor (Katz, 1995) |

---

### Hivatkozott források (6. fejezet)

- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.8–4.10 (*Spring Types, Spring Linkage Geometry, Bump Stops, Roll and Pitch Springing*, pp. 204–211).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 8.1–8.7 (*Quarter Car, Inerter, Free Vibrations, Modal Nodes $(\rho, \eta)$, Stiffness Tuning & Proportional Damping*, pp. 235–265).
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Robert Bentley — Ch. 6 (*Aerodynamics of the Complete Vehicle — Ground Effect & Ride Height Sensitivity*, Fig. 6-32, pp. 200–202).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology — Ch. 5–6 (*Multilink Kinematics & Actuation Packaging*).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.1–16.3 (*Ride and Roll Rates, Installation Ratios & Rising-Rate Geometric Term*, Table 16.2, pp. 579–597).
- **OptimumG (2015a):** *OptimumDynamics — Computational Vehicle Dynamics Help File*, OptimumG LLC — *Designing a Non-Linear Suspension* (pp. 62–68).
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 10.6–10.9 (*Sprung/Unsprung Mode Trade-Offs, Rattle Space & Half-Car Pitch–Heave Decoupling*, pp. 305–318).
- **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis, Eindhoven University of Technology — Ch. 3 & Ch. 6 (*4WD Multilink Upright Packaging & Actuation*).
