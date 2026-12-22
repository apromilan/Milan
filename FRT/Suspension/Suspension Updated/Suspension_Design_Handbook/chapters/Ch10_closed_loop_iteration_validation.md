# 10. fejezet: Zárt tervezési iteráció, híd a MATLAB tervezőlánchoz és validáció (*Closed-Loop Design Iteration & Validation*)

Az 1–9. fejezetben külön-külön, első elvekből építettük fel a Formula Student futóműtervezés minden fizikai pillérét: a járműarchitektúrát és tömeg-/inercia-mérleget (1. fej.), a gumiabroncs-mechanikát és terhelésérzékenységet (2. fej.), a csatolt roll–pitch–yaw dinamikát és váz-torziós merevséget (3. fej.), az aerodinamikai platformkontrollt (4. fej.), a soros merevségi láncot (5. fej.), a működtetést és himbakart (6. fej.), a stabilizátorokat (7. fej.), a 2-DOF csillapítást és tranziens szlalom-dinamikát (8. fej.), valamint a 3D kinematikát és rudazattervezést (9. fej.).

A valós mérnöki tervezésben azonban ezek a részrendszerek **erősen csatoltak**: a `Suspension 2027` járműdinamikai optimalizáló feltételez egy kezdeti Roll Center magasságot ($h_{RC}$), heave-érzékenységet ($k_{RC}$) és áttételi görbét ($MR(z), MR_{\text{ARB}}(z)$), míg a 3D rudazat- és rocker-geometria (`Optimalization` $\to$ `KinematicTools`) csak a kész hardpointokból adja vissza ezen mennyiségek *tényleges* értékeit — az ANSYS Workbench végeselemes modellje pedig a stabilizátor-pengék és csapágyházak tényleges rugalmasságát ($K_{\text{ARB,FEM}}$). Ebben a záró fejezetben lezárjuk a teljes tervezési hurkot: bemutatjuk a **3-modulos MATLAB rendszer** (`Suspension 2027` $\leftrightarrow$ `Optimalization` $\leftrightarrow$ `KinematicTools`) pontos adatfolyamát, a **konvergenciakritériumokat** egy valós számszerűsített iterációs esettanulmánnyal, valamint a **külső szoftveres (OptimumKinematics, ANSYS Workbench) és pályateszt-alapú validáció** módszertanát (FRT Technical Documentation, 2026, Ch. 1 & Ch. 7; Crahan, 1994, SAE 942505; Adams, 1993, Ch. 16).

---

## 10.1 Az elméleti paraméterek leképezése a 3-modulos MATLAB rendszerbe

### 10.1.1 Miért 3 külön modul a monolitikus MBS (*Multi-Body Simulation*) helyett?

**Fizikai és numerikus szemlélet:** Felmerülhet a kérdés, hogy miért nem egyetlen, teljes járművet leíró 3D többtest-szimulációs (MBS, pl. MSC Adams/Car) modellben optimalizálunk egyszerre rugómerevséget, csillapítást, 3D rudazatpontokat és himbakart? Ennek három mély mérnöki oka van (FRT Technical Documentation, 2026, Ch. 1.1, p. 6; Crahan, 1994, SAE 942505):
1. **Számítási időskála-szétválasztás:** A járműdinamikai optimalizáló (`Suspension 2027`, `sd_run_optim.m`) analitikus roll-egyensúllyal, fixpont-iterációs jacking-modellel és előre kiszámított 2D $A_{RMS}$ LUT-tal másodpercek alatt több ezer $(K_s, K_{\text{ARB}}, K_{\text{heave}}, MR(z))$ kombinációt értékel ki. Ezzel szemben egy 3D merevtest-kinematikai állapot (`KinematicTools` / `Optimalization`) minden egyes $(z_w, y_{\text{rack}}, \varphi)$ rácspontban nemlineáris kényszer-egyenletrendszert (`fsolve`) old meg.
2. **Konvergencia és kondicionáltság:** Egy $50+$ változós, vegyesen diszkrét (damper-klikkek, rugólépcsők) és folytonos (3D hardpointok, rocker-koordináták) együttes optimalizálási feladat rosszul kondicionált lokális minimumokba ragad. A fizikai hierarchia szerinti **dekompozíció** (járműdinamika $\to$ 1. fázis rudazat $\to$ 2. fázis 9D rocker $\to$ 3. fázis 2D ARB droplink) garantálja a robusztus, reprodukálható konvergenciát.
3. **Fizikai átláthatóság:** Minden modul köztes, verziózott Excel táblákon és szabványos átadási adatlapokon (`*_Handover.txt`, `*_Targets.xlsx`, `*_Points.xlsx`) keresztül kommunikál, így bármely hiba vagy fizikai trend azonnal izolálható és külső szoftverrel ellenőrizhető.

#### 10.1. táblázat — A 3-modulos MATLAB rendszer és a teljes MBS megközelítés trade-off mátrixa

| Szempont | 3-modulos `Suspension Updated` lánc | Monolitikus 3D MBS (pl. Adams/Car) | FS mérnöki következtetés |
|---|---|---|---|
| **Optimalizálási sebesség** | Másodpercek (`Suspension 2027`) / percek (`Optimalization`) | Órák / napok (minden iteráció teljes MBS futás) | A 3-modulos lánc lehetővé teszi a teljes tervezési tér bejárását |
| **Fizikai csatolás kezelése** | Explicit zárt iterációs visszacsatolás ($h_{RC}, k_{RC}, MR, K_{\text{ARB}}$) | Automatikus, de „fekete doboz” jellegű | A 2–3 lépéses visszacsatolás $< 0.1\%$ hibával megegyezik az MBS-sel |
| **Elasztokinematika / compliance** | Analitikus soros lánc ($K_{\text{tire}}, K_{\text{ch}}$) + ANSYS FEM handover | Beépített 3D szilent-/váz-rugalmassági mátrixok | FS-ben merev gömbfejekkel a soros gumi + váz + ANSYS ARB modell pontos |
| **Kód-átláthatóság & auditálhatóság** | Teljesen nyílt MATLAB forráskód, 18 pontos szakirodalmi audit | Zárt kereskedelmi megoldó, nehéz egyedi célfüggvény-írás | Design Event-en minden egyenlet és fizikai lépés védhető! |

---

### 10.1.2 Az 1–9. fejezetek paramétereinek leképezése a három modulba

1. **`Suspension 2027` — Járműdinamikai alapmodell és Set-up Optimalizáló (`Suspension2027_App.m`):**
   - **Bemenetek (1–8. fejezet):** `Inputs/Vehicle/Vehicle_Params*.xlsx` (tömegmérleg $m_{SM}, m_{NSM}$, $h_{CG}$, $I_{xx,CG}$, $K_{\text{ch}}$, $K_{\text{tire}}$, $C_L A$, $\text{CoP}$, $v_{\max}$, $h_{RC}, k_{RC}$, célértékek) és `Inputs/Dampers/Damper_Matrix*.xlsx` (4-utas, 1–6 klikk csillapítási mátrix).
   - **Fizikai motor (`sd_core_model.m`):** Soros gumiabroncs roll-merevség ($K_{\varphi,\text{tire}} = \frac{1}{2}K_{\text{tire}}T^2$), váz-torziós 2-csomópontos egyensúly ($\varphi_F \ne \varphi_R$), fixpont-iterációs jacking + aero squat ($\Delta h_{\text{aero}} = x_{\text{susp}} + x_{\text{tire}}$), 2-DOF negyedautó $A_{RMS}$ (0.1–50 Hz), szlalom fáziskésés ($H_{\text{tot}}(j\omega)$ azonnali csillapító-nyomatékkal) és RK4 időtartománybeli tranziens válasz.
   - **3-pilléres optimalizáló (`sd_run_optim.m`, `Pro3Pillar` mód):**
     $$J = \frac{w_{\text{aero}}\, J_{\text{aero}} + w_{\text{grip}}\, J_{\text{grip}} + w_{\text{trans}}\, J_{\text{trans}}}{w_{\text{aero}} + w_{\text{grip}} + w_{\text{trans}}}$$
     ahol $J_{\text{aero}}$ az átlagos aero squat, rake-változás, dőlés és jacking normalizált négyzetösszege ($w_{\text{aero}} = 0.50$), $J_{\text{grip}}$ az abszolút $A_{RMS}$ és $\zeta$-hiba ($w_{\text{grip}} = 0.30$), $J_{\text{trans}}$ pedig a szlalom fáziskésés, *Geo Share* és $\zeta_{\text{roll}}$ ($w_{\text{trans}} = 0.20$).
   - **Kimenetek és átadás:** Optimális rugók ($K_{s,F}, K_{s,R}$), stabilizátor-merevségek ($K_{\text{ARB},F}, K_{\text{ARB},R}$), klikkek, célzott $MR_{\text{sp}}(z)$ és $MR_{\text{ARB}}(z)$ görbék (`*_Rocker_Targets.xlsx`, `*_ARB_Targets.xlsx`), valamint a strukturális ANSYS átadási adatlap (`*_Handover.txt`).

2. **`Optimalization` — 3-Fázisú Geometriai Optimalizáló (`Optimalization_Pro_App.m`):**
   - **1. Fázis — Rudazat (`opt_run_linkage.m` / `opt_pro_run_linkage.m`):** A 9. fejezet kinematikai céljait (camber gain, bump steer, 3D $h_{RC}$, $k_{RC}$, Anti-Dive/Anti-Squat, KPI, Caster, Scrub, Trail és előjeles Milliken Ackermann) optimalizálja DAA vagy 5-linkes Multilink topológián, 3-lépcsős rácson (durva $\to$ közepes $\to$ finom) a hibrid **Gauss–Newton QP + centrális FD SQP** motorral (`opt_hybrid_racing.m`), kemény 3D ütközési kényszerekkel (`opt_collision_check.m`) és Pro módban ablakozott súlyozással + holtsávval (*deadband*).
   - **2. Fázis — 9D Rocker (`opt_run_rocker.m`):** A rögzített rudazathoz megkeresi a himbakari bekötési pontokat úgy, hogy a `Suspension 2027` által előírt $MR_{\text{sp}}(z)$ görbe és damper-löket pontosan teljesüljön (opcionális síkban tartási kényszerrel a csapágy-billentő nyomatékok elkerülésére; Rouelle, 2015, p. 48).
   - **3. Fázis — 2D ARB Droplink (`opt_run_arb.m`):** A rocker síkjában optimalizálja a droplink bekötési pontját a célzott $MR_{\text{ARB}}(z)$ görbére.

3. **`KinematicTools` — Teljes 3D Ellenőrző és Ütközésvizsgálati Motor (`KinematicTools_App.m`):**
   - A véglegesített `*_Points.xlsx`, `*_Rocker.xlsx`, `*_ARB.xlsx` fájlokon teljes 3D `Heave × Steer × Roll` hálót futtat (`kt_daa_axle.m`, `kt_ml_axle.m`, `Full_Vehicle.m`).
   - Kiszámítja a 5×6-os Jakobi + `b_nokp` IC-ket (`kt_ic_jacobian.m`), a 3-síkos 3D Roll Centert (`kt_rc_3d.m`), a virtuális munka szerinti droplink-erőt ($F_{\text{dl}} = F_{\text{push}} \cdot MR_{\text{ARB,dl}} / MR_{\text{push}}$, `kt_side_post.m`) és az Ericson-féle teljes 3D ütközésvizsgálatot (`kt_collision_check.m`).

---

### 10.1.3 A zárt iterációs hurok konvergenciakritériumai és teljes számszerűsített esettanulmány

**Matematikai levezetés — Zárt iterációs fixpont-feltétel:**
Jelölje a $k$-adik tervezési iterációban a `KinematicTools` és az ANSYS Workbench által visszaadott fizikai csatolóvektort $\mathbf{p}^{(k)} = [h_{RC,F}, h_{RC,R}, k_{RC,F}, k_{RC,R}, MR_{F,0}, MR_{R,0}, MR_{\text{ARB},F0}, MR_{\text{ARB},R0}, K_{\text{ARB},F}, K_{\text{ARB},R}]^T$, a `Suspension 2027` rendszer-szintű válaszvektorát pedig $\mathbf{y}^{(k)} = [\varphi_F, \text{TLLTD}, \Delta h_{\text{jack}}, f_{r,F}, \Delta h_{\text{aero},F}, A_{RMS,F}]^T$. A zárt tervezési hurok akkor tekinthető **konvergensnek**, ha két egymást követő iteráció között minden csatolt járműdinamikai mutató az alábbi mérnöki tűréshatáron belül marad:

$$|\Delta \text{TLLTD}| < 0.25\%, \qquad |\Delta \varphi_F| < 0.02^\circ, \qquad |\Delta h_{\text{jack}}| < 0.10\text{ mm}, \qquad |\Delta f_r| < 0.05\text{ Hz}, \qquad \frac{|\Delta A_{RMS}|}{A_{RMS}} < 0.5\%$$

Továbbá ha a CAD/rocker optimalizálás során megváltozik az ARB droplink áttétel ($MR_{\text{ARB,új}} \ne MR_{\text{ARB,régi}}$), a kerékre redukált dőlésmerevség megőrzéséhez az ANSYS-ben méretezendő stabilizátor-merevséget a négyzetes áttételi törvénnyel kell átskálázni (FRT Technical Documentation, 2026, Ch. 3.3 & Handover adatlap):

$$K_{\text{ARB,új}} = K_{\text{ARB,régi}} \cdot \left(\frac{MR_{\text{ARB,új}}}{MR_{\text{ARB,régi}}}\right)^2$$

**Teljes számszerűsített esettanulmány a csapat valós MATLAB kódján (`compute_ch10_closed_loop.m`):**
Az alábbi 10.2. táblázat a csapat valós `sd_core_model.m` és `kt_daa_axle.m` (`DAA_Front_Points.xlsx` + `DAA_Rear_Points.xlsx`) futtatásaival mutatja be a teljes **Iteráció 0 $\to$ 1 $\to$ 2 $\to$ 3** konvergencia-folyamatot ($K_{s,F} = 200\text{ lbs/in}$, $K_{s,R} = 225\text{ lbs/in}$, `CLICK = '4 4 3 3'`, $a_y = 2.0\,g$, $v_{\max} = 120\text{ km/h}$, $C_L A = 5.0\text{ m}^2$):

#### 10.2. táblázat — Valós zárt iterációs konvergencia (`Suspension 2027` $\leftrightarrow$ `KinematicTools` $\leftrightarrow$ ANSYS Workbench)

| Iteráció | $h_{RC,F}$ / $h_{RC,R}$ [mm] | $k_{RC,F}$ / $k_{RC,R}$ [-] | $MR_{\text{sp},0}$ (F/R) | $MR_{\text{ARB},0}$ (F/R) | $K_{\text{ARB}}$ (F/R) [N/mm] | $\varphi_F$ [$^\circ$] | **TLLTD [%]** | **Geo Share [%]** | **Jacking [mm]** | $f_{r,F}$ / $f_{r,R}$ [Hz] | $\Delta h_{\text{aero},F}$ [mm] | $A_{RMS,F}$ [N/mm] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **Iter 0** *(Előzetes becslés — `sd_params_io`)* | $40.0 / 60.0$ | $1.05 / 1.05$ | $1.000 / 1.000$ | $1.633 / 1.433$ | $130.8 / 107.5$ | $1.030$ | $47.45$ | $26.33$ | $2.21$ | $3.529 / 3.685$ | $31.88$ | $113.7$ |
| **Iter 1** *(Valós `KinematicTools` DAA F+R visszacsatolás!)* | **$78.1 / 118.2$** | **$1.54 / 1.74$** | $1.000 / 1.000$ | **$2.124 / 1.559$** | $130.8 / 107.5$ | $0.891$ | **$44.97$** | **$41.86$** | **$4.60$** | $3.529 / 3.684$ | $31.88$ | $113.7$ |
| **Iter 2** *(Optimalizált rudazat + rocker + ANSYS ARB kompenzáció)* | $38.0 / 55.0$ | $0.95 / 0.98$ | $1.000 / 1.000$ | $1.600 / 1.450$ | $138.0 / 104.0$ | $1.027$ | **$48.36$** | $25.25$ | **$2.05$** | $3.529 / 3.685$ | $30.80$ | $113.8$ |
| **Iter 3** *(Végső CAD/ANSYS tűrés-ellenőrzés)* | $38.8 / 55.6$ | $0.95 / 0.98$ | $0.996 / 0.998$ | $1.592 / 1.445$ | $136.4 / 105.1$ | **$1.020$** | **$48.34$** | **$25.48$** | **$2.08$** | $3.539 / 3.690$ | **$30.58$** | **$113.8$** |
| **Maradék eltérés ($\|\text{Iter 3} - \text{Iter 2}\|$)** | $\le 0.8\text{ mm}$ | $0.00$ | $\le 0.004$ | $\le 0.008$ | $\le 1.2\%$ | **$0.007^\circ$** ✓ | **$0.02\%$** ✓ | **$0.23\%$** ✓ | **$0.03\text{ mm}$** ✓ | **$0.010\text{ Hz}$** ✓ | **$0.22\text{ mm}$** ✓ | **$0.0$** ✓ |

**Mérnöki tanulság az Iter 0 $\to$ Iter 1 „sokk”-ról:**
Amint a csapat valós, még nem optimalizált `DAA_Front_Points.xlsx` ($h_{RC,F} = 78.1\text{ mm}$, $MR_{\text{ARB},F} = 2.124$) és `DAA_Rear_Points.xlsx` ($h_{RC,R} = 118.2\text{ mm}$, $MR_{\text{ARB},R} = 1.559$) geometriáját visszacsatoltuk a `Suspension 2027`-be:
- Az első ARB áttételének növekedése ($1.633 \to 2.124$) miatt az első ARB kerékre redukált dőlésmerevsége $(1.633/2.124)^2 = \mathbf{0.59\times}$-osára (**$-41\%$-kal!**) zuhant vissza, miközben a hátsó RC $+58\text{ mm}$-rel magasabbra került. Emiatt a **TLLTD $47.45\%$-ról $44.97\%$-ra esett** ($-2.48$ százalékpont — veszélyes túlkormányozottság felé tolódás!).
- A magas RC-k miatt a *Geo Share* $26.3\%$-ról **$41.9\%$-ra ugrott**, a **jacking-emelkedés pedig megduplázódott** ($2.21 \to 4.60\text{ mm}$), rontva a diffúzor talajhatását!
- A zárt iteráció (Iter 2 $\to$ Iter 3) mindezt **3 lépésben**, a konvergenciaküszöbökön bőven belül ($\Delta\text{TLLTD} = 0.02\%$, $\Delta\varphi = 0.007^\circ$, $\Delta h_{\text{jack}} = 0.03\text{ mm}$) stabilizálja!

![10.1. ábra](../figures/fig_10_1.png)

**10.1. ábra:** A teljes zárt tervezési hurok (Elmélet $\to$ `Suspension 2027` $\to$ `Optimalization` $\to$ `KinematicTools` $\leftrightarrow$ ANSYS Workbench & OptimumKinematics $\to$ Pályateszt) blokkdiagramja és az Iter 0 $\to$ Iter 3 konvergencia-görbék (TLLTD, Jacking, $\varphi_F$).

---

## 10.2 Külső validáció és pályateszt-visszacsatolás

Egyetlen saját fejlesztésű szimulációs kód sem tekinthető megbízhatónak független külső ellenőrzés és fizikai mérés nélkül. A csapat háromszintű validációs protokollt alkalmaz (FRT Technical Documentation, 2026, Ch. 7, pp. 28–29).

### 10.2.1 OptimumKinematics kereszt-validáció (Kinematikai hitelesítés)

A `KinematicTools` és `Optimalization` 3D megoldóit független, ipari szabványú kinematikai szoftverben (**OptimumKinematics**) kell kereszt-validálni a teljes $z_w \in [-30, +30]\text{ mm}$, $y_{\text{rack}} \in [-25, +25]\text{ mm}$ és $\varphi \in [-3^\circ, +3^\circ]$ tartományban:
1. **Koordinátarendszer-egyeztetés:** A `DAA_Front_Points.xlsx` és `Multilink_Front_Points.xlsx` pontok bevitele az ISO-tengelyirányok ($+X$ előre, $+Y$ balra, $+Z$ felfelé) pontos megfeleltetésével.
2. **Szigorú elfogadási határok:**
   - Kerékállási szögek ($\gamma, \delta_{\text{toe}}, \text{KPI}, \text{Caster}$): **$|\Delta\text{szög}| < 0.05^\circ$**
   - 3D Roll Center ($y_{RC}, z_{RC}$), Scrub Radius ($r_s$) és Mechanical Trail ($t_m$): **$|\Delta\text{pozíció}| < 1.0\text{ mm}$**
   - Ackermann-százalék: az OptimumKinematics kimenetét a `Suspension Updated` tájékoztató $\text{Ack}_{\text{OK}}\%$ görbéjével kell összevetni ($|\Delta\text{Ack}| < 1.0\%$), míg a tervezési optimalizáláshoz az előjeles Milliken $\text{Ack}_{\text{Mill}}\%$ az irányadó.

---

### 10.2.2 ANSYS Workbench szerkezeti és nemlineáris ARB-merevség iteráció

A 7.2. alfejezetben láttuk, hogy a stabilizátor (torziós rúd + hajlított penge + csapágyház) valódi merevségét nagy elmozdulásnál nemlineáris geometria és helyi rögzítési rugalmasság (*compliance*) módosítja. Mivel az ANSYS Workbench-ben a teljes futómű-kinematikai áttétel ($MR_{\text{ARB}}$) nem modellezhető közvetlenül, a két szoftver közötti hidat a `Suspension 2027` átadási adatlapja (`handover_table`, pl. `Calc_DAA_v008_*_Handover.txt`) biztosítja (FRT Technical Documentation, 2026, Ch. 7.2, p. 29):

1. **Peremfeltétel-szorzók átvétele (valós `Calc_DAA_v008` példa, első tengely: $K_{\text{ARB,cél}} = 130.8\text{ N/mm}$, $MR_{\text{ARB},0} = 1.633$):**
   - **Antiszimmetrikus ($+F / -F$) droplink-terhelés** (mindkét blade végén ellentétes tangenciális erő): az egy oldalon mért tangenciális merevség célértéke $K_{\text{FEM,antisym}} = K_{\text{ARB}} / 2 = \mathbf{65.39\text{ N/mm}}$.
   - **Egyik oldalon rögzített droplink** (a másik oldalon tangenciális erő): a mért merevség célértéke $K_{\text{FEM,1-fix}} = K_{\text{ARB}} / 4 = \mathbf{32.70\text{ N/mm}}$.
2. **Nagyelmozdulásos (*Large Deflection*) futtatás és visszacsatolás:** A CAD modellen $\pm 10^\circ$ blade-elfordulásig futtatott nemlineáris analízisből kapott tényleges $K_{\text{ARB,FEM}}$ értéket (ha a csapágyház vagy a blade hajlítása miatt eltér a céltól, tipikusan $-5\dots -15\%$) visszaírjuk a `Suspension 2027` bemenetébe (lásd 10.2. táblázat, Iter 2 $\to$ Iter 3), a blade szilárdsági méretezéséhez pedig a `kt_side_post.m` által virtuális munkából számított tényleges $F_{\text{droplink}}$ erőt használjuk.

---

### 10.2.3 Pályateszt-mérés, 4-post rig és modell-kalibrálás

**Fizikai szemlélet:** A digitális iker (*digital twin*) végső próbája az aszfalt. A szimuláció és a valóság közötti eltérések (gumi-hőmérséklet, aszfalt-érdesség, váz- és bekötési compliance, gyártási tűrések) csak szisztematikus méréssel és visszaszámítással kalibrálhatók (Adams, 1993, Ch. 16, pp. 111–116; Cambiaghi & Gadola, 1998, SAE 983023; Szűcs, 2024, pp. 385–414).

**Alapvető mérési és kalibrálási egyenletek a pályán:**
1. **Mért damper-útból ($\Delta L_d$) valós kerékút és aerodinamikai leszorítóerő visszaellenőrzése:**
   A négy lengéscsillapítóra szerelt lineáris potenciométer jeléből ($\Delta L_{d,i}(t)$) egyenes szakaszokon (zérus $a_x, a_y$, állandó $v$ sebesség) a `KinematicTools` $MR(z)$ görbéjével visszaállítjuk a kerékutat és a tényleges aerodinamikai leszorítóerőt:
   $$z_{w,i}(t) = \int_{0}^{\Delta L_{d,i}(t)} MR_i(z)\, dL_d \approx MR_{i,0}\,\Delta L_{d,i}(t)$$
   $$F_{z,\text{aero,F}}(v) = K_{\text{heave},F}\,\frac{z_{w,FL}(v) + z_{w,FR}(v)}{2} \quad \Longrightarrow \quad (C_L A)_{F,\text{mért}} = \frac{2\, F_{z,\text{aero,F}}(v)}{\rho\, v^2}$$
   Ezzel közvetlenül validálható a CFD-ből származó $C_L A$ és $\text{CoP}$ eloszlás! (Figyelem: a potenciométer csak a felfüggesztés-süllyedést $x_{\text{susp}}$ méri; a teljes hasmagasság-csökkenéshez hozzá kell adni a gumiabroncs-süllyedést $x_{\text{tire}} = F_{z,\text{aero}} / (2 K_{\text{tire}})$, vagy lézeres hasmagasság-szenzorral közvetlenül mérni $h_{\text{ride}}$-ot!)
2. **Mért roll-gradiens és soros compliance ellenőrzése (Skidpad konstans $a_y$ teszt):**
   Az IMU által mért $a_y$ és a potenciométerekből számított felfüggesztési dőlésszög ($\varphi_{\text{susp},F} = \frac{z_{w,\text{out}} - z_{w,\text{in}}}{T_F}$) összevetése a teljes karosszériadőléssel ($\varphi_{\text{IMU}}$ vagy lézeres magasságmérő):
   $$\left.\frac{\partial\varphi}{\partial a_y}\right|_{\text{mért}} = \frac{\varphi_{\text{IMU}}}{a_y} \quad \text{vs.} \quad \frac{m_{SM}(h_{SM} - h_{RA})}{K_{\varphi,\text{tot,modell}} - m_{SM} g(h_{SM} - h_{RA})}$$
   Ha a mért teljes dőlés jelentősen nagyobb a `Suspension 2027` előrejelzésénél, míg $\varphi_{\text{susp}}$ egyezik, akkor a **gumiabroncs függőleges merevsége ($K_{\text{tire}}$)** alacsonyabb a feltételezettnél (töltőnyomás / melegedés!). Ha $\varphi_{\text{susp}}$ is nagyobb, akkor **helyi rocker-/bekötési compliance** vagy alulmerevített ARB áll fenn!
3. **Gumiabroncs-hőmérséklet (IMO — *Inside / Middle / Outside*) és 4-post rig diagnosztika:**
   - A futófelület 3 pontján mért pirométeres/IR hőmérséklet-profil azonnal visszajelzi a töltőnyomás (közép túl forró $\Rightarrow p_{\text{infl}}$ túl magas) és a dinamikus camber (külső váll forróbb a belsőnél $\Rightarrow$ kevés a negatív camber vagy túl gyenge a camber gain!) helyességét (Adams, 1993, Ch. 16, pp. 113–114).
   - **4-post rig (hidraulikus rázópad):** Lehetővé teszi a 2-DOF $A_{RMS}$ (kerékterhelés-ingadozás 0.5–30 Hz), a tényleges rugó-/csillapító-súrlódás (*stiction*) és a klikkek valós hatásának pályától független, ismételhető laboratóriumi validációját (Cambiaghi & Gadola, 1998, SAE 983023).

#### 10.3. táblázat — Szimuláció vs. pályateszt validációs mátrix és hibaforrás-kezelés

| Validációs szint | Eszköz / Szenzor | Mit ellenőrzünk? | Tipikus hibaforrások / Zaj | Elfogadási / kalibrálási küszöb |
|---|---|---|---|---|
| **1. Kinematikai** | OptimumKinematics | $\gamma, \delta_{\text{toe}}$, KPI, Caster, 3D RC, Scrub, Trail, Ackermann | Eltérő koordináta-előjel, statikus keréksugár | $|\Delta\text{szög}| < 0.05^\circ$, $|\Delta\text{RC}| < 1.0\text{ mm}$ |
| **2. Szerkezeti (FEM)** | ANSYS Workbench | $K_{\text{ARB}}$ ($K/2, K/4$), blade-feszültség, csapágyház-compliance | Lineáris vs. nagyelmozdulásos analízis, csapágy-peremfeltétel | $|\Delta K_{\text{ARB}}| < 5\%$ (egyébként iteráció!) |
| **3. Laboratóriumi** | K&C rig / 4-post rig / sarokmérleg | Valós $K_w, K_{\text{ARB}}, K_{\text{ch}}, A_{RMS}$, tömegeloszlás ($w_F$) | Gömbfej-súrlódás (*stiction*), gumi-hiszterézis | $|\Delta K_w| < 5\%$, $|\Delta w_F| < 0.5\%$ |
| **4. Pályateszt** | Damper-potik, IMU, IR gumi-szenzor, kormánynyomaték | $C_L A(v)$, $\partial\varphi/\partial a_y$, $K_{\text{US}}$, IMO hőprofil, $M_{\text{sw}}$ | Gumi-öregedés, aszfalt-hőmérséklet, szél, pilóta-szórás | $\pm 5\text{–}10\%$ egyezés + modell-paraméter utókalibrálás |

![10.2. ábra](../figures/fig_10_2.png)

**10.2. ábra:** A Formula Student futóműfejlesztés teljes V-modellje: elméleti specifikáció $\to$ MATLAB tervezőlánc (`Suspension 2027` / `Optimalization` / `KinematicTools`) $\to$ szoftveres validáció (OptimumKinematics, ANSYS) $\to$ laboratóriumi és pályateszt-kalibrálás (potenciométerek, IMU, IR gumi-hőmérséklet, 4-post rig).

---

> **Záró összefoglalás — A kézikönyv és a MATLAB tervezőlánc egysége:**
> A [Suspension2027_App.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/Suspension2027_App.m), az [Optimalization_Pro_App.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/Optimalization_Pro_App.m) és a [KinematicTools_App.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/KinematicTools_App.m) együttesen egy zárt, fizikailag konzisztens, szakirodalmilag hitelesített mérnöki rendszert alkotnak. A kézikönyv 1–10. fejezetében bemutatott elméleti levezetések, paraméter-érzékenységi táblázatok és valós számpéldák közvetlenül leképezik e három modul minden egyes egyenletét — biztosítva, hogy a csapat minden tervezési döntést első elvekből, reprodukálható számításokkal és pályateszt-validációval alátámasztva tudjon megvédeni a Formula Student Design Event-en.

---

### Hivatkozott források (10. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 16: Vehicle Testing & Tuning (pp. 110–125).
- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE 983023), in *Racing Chassis and Suspension Design* (SAE PT-90, pp. 185–196).
- **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I: Theory & Methodology* (SAE 942505) & *Part II: Examples* (SAE 942506), in *Racing Chassis and Suspension Design* (SAE PT-90, pp. 147–184).
- **FRT Suspension Team (2026):** *Suspension Updated — Teljes Műszaki, Fizikai és Matematikai Dokumentáció*, Ch. 1: Rendszerarchitektúra (pp. 5–7), Ch. 6: Fizikai és Matematikai Audit (pp. 26–27) és Ch. 7: Validációs Terv (pp. 28–29).
- **OptimumG (2015):** *OptimumKinematics Generic FSAE Case Study*, Ch. 7: Summary & Validation Guidelines (pp. 238–255).
- **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásanyag*, 6. fejezet: Autó egyensúly, tesztelési és setup-módszertan (pp. 385–414).
