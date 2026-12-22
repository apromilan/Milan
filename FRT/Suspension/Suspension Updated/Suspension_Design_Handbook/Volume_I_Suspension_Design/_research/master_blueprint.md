# Master Blueprint — Formula Student Futóműtervezési Elméleti és Módszertani Kézikönyv

> **Cél:** Graduális (MSc+) szintű, első elvekből felépített magyar nyelvű (angol szakkifejezésekkel kiegészített) Formula Student futóműtervezési kézikönyv, amely a járműarchitektúrától és gumiabroncs-mechanikától a csatolt dinamikán, merevség- és csillapítástervezésen át a 3D kinematikáig és a csapat MATLAB tervezőláncáig (`Suspension 2027` → `Optimalization` → `KinematicTools`) vezeti végig a mérnöki döntéshozatalt.
> **Jelölésrendszer:** [nomenclature.md](nomenclature.md) | **Irodalmi index:** [literature_index.md](literature_index.md)

---

## Fejezetrend (Szigorú Formula Student mérnöki tervezési sorrend)

```
1. Járműarchitektúra & FS célok
   ↓
2. Gumiabroncs-mechanika & adatelemzés (minden tapadási erő alapja)
   ↓
3. Csatolt járműdinamika & terhelésátadás (Roll, Pitch, Yaw, MMM)
   ↓
4. Aerodinamika – futómű kölcsönhatás (platformkontroll, squat, rake)
   ↓
5. Merevség-architektúra & optimalizálás (kerék, gumi, váz, elasztokinematika)
   ↓
6. Rugózási rendszerek & működtetés (pushrod/pullrod, rocker, MR, 2 vs. 3 rugó)
   ↓
7. Stabilizátorok (ARB) & Heave elemek (Z-bar)
   ↓
8. Csillapítás & rezgéstan (1-DOF/2-DOF, A_RMS, low/high speed, tranziens)
   ↓
9. Futómű-kinematika & rudazattervezés (DAA vs. 5-link ML, IC/RC, kormányzás, packaging)
   ↓
10. Zárt tervezési iteráció & híd a MATLAB tervezőlánchoz + validáció
```

---

## 1. fejezet: Kiindulási járműarchitektúra és Formula Student csomagolási paraméterek

### 1.1 Formula Student dinamikus versenyszámok és teljesítménycélok
- **1.1.1** Skidpad, Acceleration, Autocross és Endurance fizikai profilja (sebességtartományok, kanyarsugarak, kombinált gyorsulás, hőterhelés)
- **1.1.2** Köridő-érzékenységi elemzés (*lap-time sensitivity*): tömeg, súlypontmagasság, aerodinamika és mechanikai tapadás súlya FS pályán
- **1.1.3** Szabályzati peremfeltételek (FSAE/FSG: minimális tengelytáv, nyomtáv-arány, rugóút-követelmény, tilt-test stabilitás)
  - **(a) Fizika & levezetések:** Statikus felborulási határ (*Static Stability Factor*, $\text{SSF} = T / (2 h_{CG})$), tilt-test szögegyensúly ($\tan\theta_{\text{tilt}} \le T/(2h_{CG})$), gyorsulási és kanyarodási teljesítmény-határok ($g\text{–}g$ diagram).
  - **(b) Trade-off mátrix:** Ha $L$ nő $\rightarrow$ nagyobb hosszirányú stabilitás, kisebb pitch-átterhelődés, DE nagyobb fordulókör és rosszabb szlalom-agilitás / szűkebb pálya-helykihasználás. Ha $T$ nő $\rightarrow$ kisebb oldalirányú terhelésátadás, nagyobb tilt-test tartalék, DE nagyobb effektív pályaszélesség (szűk kapuk!), nagyobb légellenállás és lengőkar-tömeg.
  - **(c) Tervezett ábrák:** FS dinamikus számok $g\text{–}g$ működési tartományai; $L$–$T$ döntési tér és pálya-helykihasználási ábra.
  - **(d) Források (`Könyvek/`):**
    - `Diplomaterv_Szűcs Gergely...pdf` (1. fej., 3. fej., 4. fej. 27–48. o.)
    - `Szücsi - Járműdinamika - FormulaStudent.pdf` (1–3. fej., 6–143. o.)
    - `ilide.info-claude-fss-1-w-methodology...pdf` (Rouelle, 2015, 1–6. dia)
    - `MPhil_EJ_Goodman_2009_reduced.pdf` (FS vehicle architecture & wheelbase/track analysis)

### 1.2 Tömeg, tömegeloszlás, súlypontmagasság és tehetetlenségi nyomatékok
- **1.2.1** Rugózott ($m_{SM}$) és rugózatlan ($m_{NSM}$) tömeg szétválasztása és konzisztens tömeg-/CG-mérleg
- **1.2.2** Hosszirányú tömegeloszlás ($w_F = b/L$) hatása a fékezésre, hajtásra (2WD vs. 4WD) és alulkormányozottságra
- **1.2.3** Tehetetlenségi nyomatékok ($I_{xx}, I_{yy}, I_{zz}$), poláris tehetetlenségi arány ($k^2 / (ab)$) és a Steiner-tétel a roll-tengelyre
- **1.2.4** Sarki rugózatlan tömegek és lengéscsillapító-elhelyezés (pushrod vs. közvetlen) hatása a legyezési tehetetlenségre ($I_{zz}$)
  - **(a) Fizika & levezetések:** Konzisztens CG-mérleg ($m h_{CG} = m_{SM} h_{SM} + 2 m_{NSM,F} h_{NSM,F} + 2 m_{NSM,R} h_{NSM,R}$), Steiner-tétel ($I_{xx,RA} = I_{xx,CG} + m_{SM}(h_{SM} - h_{RA})^2 \cos^2\theta_{RA}$), $k^2/(ab)$ csatolási mutató (első és hátsó tengely dinamikus szétcsatolása).
  - **(b) Trade-off mátrix:** Ha $m_{NSM}$ nő (pl. agymotoros 4WD) $\rightarrow$ romlik a kerék-talaj kontaktus ($A_{RMS}$ nő), drasztikusan nő $I_{zz}$ ($m r^2$ a jármű sarkaiban!), nő a rugózatlan azonnali terhelésátadás; DE 4WD torque vectoring kompenzálhatja a legyezési tehetetlenséget.
  - **(c) Tervezett ábrák:** Tömeg- és CG-mérleg séma; sarki $m_{NSM}$ vs. motor hozzájárulása $I_{zz}$-hez (Rouelle-módszer alapján).
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 18, Mass/Inertia & Weight Distribution)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 1.6–1.7, 17–32. o.)
    - `ilide.info-claude-fss-1-w-methodology...pdf` (Rouelle, 2015, 4–6. dia: MOI analysis)
    - `Diplomaterv_Szűcs Gergely...pdf` (4.6. fej., 41–48. o.)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 2, Ch. 15)

---

## 2. fejezet: Gumiabroncs-mechanika és gumiadat-elemzési módszertan (Alapozás)

### 2.1 A gumiabroncs mint nemlineáris erőgenerátor (Erők, nyomatékok, kúszás)
- **2.1.1** Kontaktfolt-mechanika, adhézió vs. hiszterézis és a kefe-modell (*brush model*) fizikai szemlélete
- **2.1.2** Oldalirányú erő ($F_y(\alpha)$), kanyarodási merevség ($C_\alpha$), visszaállító nyomaték ($M_z$) és pneumatikus utánfutás ($t_p$)
- **2.1.3** Hosszirányú erő ($F_x(\kappa)$), kombinált csúszás (*combined slip*) és a súrlódási ellipszis (*friction ellipse*)
- **2.1.4** Kerékdőlési tolóerő (*camber thrust*, $F_{y,\gamma}$) és átfordító nyomaték (*overturning moment*, $M_x$)
  - **(a) Fizika & levezetések:** Kefe-modell (Pacejka Ch. 3 / Guiggiani Ch. 2 / Besselink Ch. 5), Magic Formula (Pacejka Ch. 4: $B, C, D, E$ fizikai jelentése), $M_z = -t_p F_y + M_{zr}$, kombinált csúszás súlyozófüggvényei.
  - **(b) Trade-off mátrix:** Ha $\alpha$ nő a csúcs fölé $\rightarrow$ $t_p$ lecsökken majd előjelet vált (kormányerő-visszajelzés eltűnik a csúszáshatár *előtt*!). Ha negatív camber nő $\rightarrow$ nagyobb kanyarodási csúcs $F_y$, DE csökken a hosszirányú fékezési/gyorsítási kontaktfolt és nő a belső váll hőterhelése.
  - **(c) Tervezett ábrák:** $F_y(\alpha)$ és $M_z(\alpha)$ görbék különböző $F_z$-ken; súrlódási ellipszis; kefe-modell kontaktfolt-nyírófeszültség eloszlás.
  - **(d) Források (`Könyvek/`):**
    - `Tyre and Vehicle Dynamics.pdf` (Pacejka, 2006, Ch. 1.2, Ch. 3.2, Ch. 4.3)
    - `The_Science_of_Vehicle_Dynamics.pdf` (Guiggiani, 2014, Ch. 2, 7–44. o.)
    - `Copy of TUE_VehicleDynamics_4L150_2014_v1.pdf` (Besselink, 2014, Ch. 4–6, 84–183. o.)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 2, 67–144. o.)
    - `Diplomaterv_Szűcs Gergely...pdf` (2.1. fej., 7–14. o.)

### 2.2 Terhelésérzékenység (*Load Sensitivity*) — a futómű-hangolás fizikai kulcsa
- **2.2.1** Miért nem lineáris az Amontons-törvény gumiabroncsnál? ($\mu(F_z)$ csökkenő görbe)
- **2.2.2** Tengelyszintű tapadásvesztés terhelésátadáskor ($\Delta F_z$ hatása a $F_{y,\text{outer}} + F_{y,\text{inner}}$ összegre)
- **2.2.3** Miért szabályozza a roll-merevség elosztás (LLTD) az alul-/túlkormányozottságot?
  - **(a) Fizika & levezetések:** Terhelésérzékenységi függvény $F_{y,\max}(F_z) = \mu_0 F_z (1 - k_{\text{ls}} F_z)$ vagy hatványfüggvény; kétkerék-tengely eredő oldalerő-veszteségének analitikus levezetése $\Delta F_z^2$ függvényében!
  - **(b) Trade-off mátrix:** Ha egy tengelyen nő a $\Delta F_z$ (pl. keményebb ARB) $\rightarrow$ a tengely eredő tapadása *csökken* a terhelésérzékenység miatt $\rightarrow$ az adott tengely hamarabb telítődik (elöl $\rightarrow$ alulkormányozottság, hátul $\rightarrow$ túlkormányozottság).
  - **(c) Tervezett ábrák:** $\mu(F_z)$ és $F_{y,\max}(F_z)$ görbék; két kerék terhelésátadási veszteségének grafikus bizonyítása (húr a konkáv görbe alatt).
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 2, Load Sensitivity)
    - `Szücsi - Járműdinamika - FormulaStudent.pdf` (4–5. fej., 144–251. o.)
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Hallum, SAE 983028; Ratti, SAE 885009)
    - `The_Science_of_Vehicle_Dynamics.pdf` (Guiggiani, 2014, Ch. 2.8, Ch. 3.7)

### 2.3 Gumiabroncs-merevség, töltőnyomás-kompromisszumok és tranziens viselkedés
- **2.3.1** Függőleges ($K_{\text{tire}}$) és oldalirányú ($K_{\text{tire,lat}}$) karkaszmerevség fizikai eredete
- **2.3.2** **Csatolt töltőnyomás-kompromisszum (*Inflation Pressure Trade-off Chain*):** $p_{\text{infl}} \uparrow \Rightarrow K_{\text{tire}} \uparrow \Rightarrow$ soros roll-merevség és ride frekvencia $\uparrow$ + LLTD eltolódás + $A_{RMS}$ romlás vs. kisebb kontaktfolt, kevesebb hiszterézis-melegedés, élesebb $C_\alpha$ és csökkenő csúcstapadás
- **2.3.3** Relaxációs hossz ($\sigma_\alpha$) és az átmeneti (tranziens) kormányválasz késedelme
- **2.3.4** Szisztematikus FS gumiadat-elemzési (TTC — Tire Test Consortium) és gumiabroncs-kiválasztási munkafolyamat
  - **(a) Fizika & levezetések:** $K_{\text{tire}}(p_{\text{infl}})$ közelítés; elsőrendű relaxációs egyenlet $\sigma_\alpha \dot{\alpha}_{\text{eff}} + v_x \alpha_{\text{eff}} = v_x \alpha$; TTC adatok szűrése, hőmérséklet-/nyomás-normalizálás, Magic Formula illesztés (Lamers 2008 / Szűcs).
  - **(b) Trade-off mátrix:** Töltőnyomás ($p_{\text{infl}}$) növelése $\leftrightarrow$ $K_{\text{tire}}$, $K_{\varphi,\text{tire}}$, $f_r$, $A_{RMS}$, kontaktfolt-hossz, üzemi hőmérséklet, kanyarodási merevség $C_\alpha$, csúcstapadás $\mu_{\max}$. Felni-szélesség hatása a karkaszmerevségre.
  - **(c) Tervezett ábrák:** Csatolt töltőnyomás hatáslánc (blokkdiagram); TTC adatelemzési folyamatábra; relaxációs hossz miatti fáziskésés.
  - **(d) Források (`Könyvek/`):**
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 2.14–2.16, 2.21, 111–138. o.)
    - `Tyre and Vehicle Dynamics.pdf` (Pacejka, 2006, Ch. 5, Non-Steady-State Tyre Models)
    - `gecimeleg_v2.pdf` (Lamers, 2008, Ch. 2: Modeling a racing tyre & tyre choice)
    - `Diplomaterv_Szűcs Gergely...pdf` (2.2. fej., 14–20. o.)
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Radt, SAE 942536)

---

## 3. fejezet: Csatolt járműdinamika és terhelésátadás (Roll, Pitch, Yaw)

### 3.1 Hosszirányú és oldalirányú terhelésátadás mechanikája
- **3.1.1** Hosszirányú terhelésátadás fékezéskor és gyorsításkor ($\Delta F_{z,x} = m a_x h_{CG} / L$)
- **3.1.2** Oldalirányú terhelésátadás három fizikai komponense: rugózatlan ($\Delta F_{z,\text{NSM}}$), geometriai ($\Delta F_{z,\text{geom}}$) és elasztikus ($\Delta F_{z,\text{elas}}$)
- **3.1.3** Azonnali (késedelem nélküli) vs. késleltetett (roll-dinamikán átmenő) terhelésátadás fizikai szerepe tranziens manőverekben
  - **(a) Fizika & levezetések:** Teljes tengelyszintű és sarki normálerő-egyenletek ($\Delta F_{z,F}$, $\Delta F_{z,R}$), roll-nyomaték egyensúly ($M_{\text{roll}} = m_{SM} a_y (h_{SM} - h_{RA}) + m_{SM} g (h_{SM} - h_{RA})\sin\varphi$), geometriai arány (*Geo Share*).
  - **(b) Trade-off mátrix:** Ha $h_{RC}$ nő $\rightarrow$ csökken a roll-erőkar ($h_{SM} - h_{RC}$), kisebb a dőlésszög és gyorsabb a tranziens válasz (nagyobb geometriai hányad), DE nő a jacking-erő és a kanyarodási hasmagasság-emelkedés!
  - **(c) Tervezett ábrák:** Szabadtest-ábra az oldalirányú terhelésátadás 3 útjáról; geometriai vs. elasztikus átadás időbeli lefutása lépcsős kormányzáskor.
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 18, Load Transfer)
    - `The_Science_of_Vehicle_Dynamics.pdf` (Guiggiani, 2014, Ch. 3.7–3.8, 65–80. o.)
    - `Copy of TUE_VehicleDynamics_4L150_2014_v1.pdf` (Besselink, 2014, Ch. 7, 184–213. o.)
    - `Vehicle_Dynamics2007_(1)_Mitchell.pdf` (Mitchell, 2007, Roll Center Myths & Reality)
    - `Szücsi - Járműdinamika - FormulaStudent.pdf` (4. fej., 144–181. o.)

### 3.2 Váz torziós merevség ($K_{\text{ch}}$) és terhelésátadási elosztás (LLTD / TLLTD)
- **3.2.1** A váz mint soros torziós rugó az első és hátsó tengely között ($\varphi_F \ne \varphi_R$)
- **3.2.2** A rugalmas és teljes LLTD analitikus levezetése véges $K_{\text{ch}}$ esetén
- **3.2.3** Mennyi váz torziós merevség „elég”? (A $K_{\text{ch}} / K_{\varphi,\text{tot}}$ arány és a hangolhatóság elvesztése)
  - **(a) Fizika & levezetések:** 2-csomópontos torziós egyensúlyi egyenletrendszer ($\varphi_F, \varphi_R$), effektív tengelyszintű átadott nyomaték, LLTD érzékenység $K_{\text{ch}}$ függvényében (Deakin et al., SAE 2000-01-3554; Thompson et al., SAE 983051).
  - **(b) Trade-off mátrix:** Ha $K_{\text{ch}}$ túl kicsi $\rightarrow$ az első/hátsó ARB-állítás nem tudja hatékonyan áttolni a roll-nyomatékot (az elasztikus LLTD a tömegeloszlás felé „ragad”), instabil tranziens viselkedés; ha $K_{\text{ch}}$ túlméretezett $\rightarrow$ felesleges váztömeg és magasabb $h_{CG}$.
  - **(c) Tervezett ábrák:** Első–váz–hátsó torziós rugómodell; LLTD hangolási tartomány vs. $K_{\text{ch}}$ görbe.
  - **(d) Források (`Könyvek/`):**
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Deakin et al., SAE 2000-01-3554, 107–114. o.; Thompson et al., SAE 983051 & 983053, 93–106., 121–134. o.)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 1.5, 15–17. o.)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 3, Ch. 12)

### 3.3 Állandósult és tranziens egyensúly: Biciklimodell és Milliken Moment Method (MMM)
- **3.3.1** Lineáris 2-DOF biciklimodell: alulkormányozottsági gradiens ($K_{US}$), karakterisztikus/kritikus sebesség és yaw-rate gain
- **3.3.2** Nemlineáris kanyarodási egyensúly és a Milliken Moment Method (MMM / $C_N\text{–}A_y$ diagram)
- **3.3.3** Négy alappillér az MMM-diagramon: *Grip*, *Balance*, *Control* és *Stability*
- **3.3.4** Kanyarbejárat, apex és kanyarkijárat egyensúlya (kombinált fék/gáz + pitch/roll csatolás)
  - **(a) Fizika & levezetések:** Biciklimodell differenciálegyenletei, $K_{US} = \frac{W_F}{C_{\alpha F}} - \frac{W_R}{C_{\alpha R}}$, nemlineáris kétnyomú modell MMM-felületének felépítése (Szűcs 2018; Pacejka Ch. 1.3.5).
  - **(b) Trade-off mátrix:** TLLTD növelése (elöl keményebb) $\rightarrow$ alulkormányozottabb (stabilabb) egyensúly, kisebb *Balance* az MMM-csúcsban; TLLTD csökkentése $\rightarrow$ élesebb bekormányzás, túlkormányozottság veszélye a határon.
  - **(c) Tervezett ábrák:** Lineáris biciklimodell; MMM ($C_N$ vs. $A_y$) diagram alul-, semleges és túlkormányozott autóra (Grip/Balance/Control/Stability jelölésekkel).
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 5–6, Ch. 8: The Moment Method)
    - `Tyre and Vehicle Dynamics.pdf` (Pacejka, 2006, Ch. 1.3, 16–55. o.)
    - `Vehicle Dynamics and Control.pdf` (Rajamani, Ch. 2, 15–48. o.)
    - `Diplomaterv_Szűcs Gergely...pdf` (5. fej., 49–60. o.)
    - `Szűcs_2018_IOP_Conf._Ser.__Mater._Sci._Eng._393_012128.pdf` (1–11. o.)
    - `Szücsi - Járműdinamika - FormulaStudent.pdf` (6. fej., 252–414. o.)

---

## 4. fejezet: Aerodinamika – futómű kölcsönhatás

### 4.1 Aerodinamikai térképek, hasmagasság- és rake-érzékenység
- **4.1.1** Leszorítóerő ($F_{z,\text{aero}} = \frac{1}{2}\rho v^2 C_L A$) és nyomásközéppont ($\text{CoP}$) függése a sebességtől és a jármű helyzetétől
- **4.1.2** Talajhatás (*ground effect*) diffúzorral és első szárnnyal: $C_L A(h_F, h_R)$ és $\text{CoP}(h_F, h_R)$ aero-térképek
- **4.1.3** Bólintási szög (*rake*) és roll-szög hatása az aerodinamikai egyensúlyra (CoP-vándorlás fékezéskor és kanyarodáskor)
  - **(a) Fizika & levezetések:** Sebességfüggő normálerő-többlet, dinamikus $\text{CoP}$-eltolódás hatása a nagysebességű alul-/túlkormányozottságra, diffúzor áramlásleválás (*stall*) alacsony hasmagasságnál.
  - **(b) Trade-off mátrix:** Ha statikus hasmagasság csökken $\rightarrow$ nagyobb diffúzor/első szárny leszorítóerő, DE nő a felülés (*bottoming*) és a hirtelen aero-stall kockázata bukkanón/fékezéskor. Ha nagyobb a statikus rake $\rightarrow$ előrébb tolódik a CoP (élesebb nagysebességű orr), DE érzékenyebb a hátsó leszorítóerő a fék-pitchre.
  - **(c) Tervezett ábrák:** Aero-térkép ($C_L A$ és $\text{CoP}$ a $h_F$–$h_R$ síkon); sebességfüggő mechanikai vs. aerodinamikai egyensúlyeltolódás.
  - **(d) Források (`Könyvek/`):**
    - `Race Car Aerodynamics_ Designing for Speed...` (Katz, 1995, Ground Effect & Wings)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 3, 145–180. o.)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 14: Aerodynamic Downforce, 98–105. o.)
    - `Adrian-Newey-How-to-Build-a-Car.pdf` (Aero-platform & suspension pitch sensitivity insights)

### 4.2 Aero squat (felfüggesztés + gumiabroncs süllyedés) és platformkontroll
- **4.2.1** Teljes aerodinamikai süllyedés levezetése: $\Delta h_{\text{aero}} = x_{\text{susp}} + x_{\text{tire}}$
- **4.2.2** Miért nem elég kemény főrugókkal megoldani a platformkontrollt? (A mechanikai tapadás vs. aero-platform alapkonfliktusa)
- **4.2.3** A heave és a roll merevség szétválasztásának (*decoupling*) motivációja FS aero autókon
  - **(a) Fizika & levezetések:** $x_{\text{susp},F} = F_{z,\text{aero},F} / K_{\text{heave},F}$, $x_{\text{tire},F} = F_{z,\text{aero},F} / (2 K_{\text{tire},F})$, összekapcsolás a dinamikus CG és RC magassággal ($h_{RC,\text{dyn}} = h_{RC} + k_{RC}(\Delta h_{\text{jack}} - x_{\text{susp}}) - x_{\text{tire}}$).
  - **(b) Trade-off mátrix:** Ha $K_{\text{heave}}$ nő $\rightarrow$ kisebb aero squat, stabilabb CoP és kisebb felülés-veszély, DE bukkanón nagyobb kerékterhelés-ingadozás ($A_{RMS} \uparrow$) és kisebb mechanikai tapadás lassú kanyarokban.
  - **(c) Tervezett ábrák:** Aero squat süllyedési görbe sebesség függvényében (felfüggesztés vs. gumi hozzájárulása); mechanikai vs. aero kompromisszum görbe.
  - **(d) Források (`Könyvek/`):**
    - `Suspension_Updated_Technical_Documentation.pdf` (3.4–3.5. fej. — összhang az FRT modellel)
    - `Race Car Aerodynamics_ Designing for Speed...` (Katz, 1995)
    - `OptimumDynamics_Documentation.pdf` (Aero & ride height modeling)

---

## 5. fejezet: Merevség-architektúra és optimalizálás

### 5.1 Függőleges merevségi lánc: rugó, kerék, gumiabroncs és ride frekvencia
- **5.1.1** Rugómerevség ($K_s$), kerékmerevség ($K_w = K_s / MR^2$) és soros ride merevség ($K_r$)
- **5.1.2** Sajátfrekvenciák ($f_r$, $f_{\text{unsprung}}$) és az Olley-féle *Flat Ride* elv ($f_{r,R} \approx 1.05\text{–}1.15\, f_{r,F}$)
- **5.1.3** A gumiabroncs függőleges merevségének ($K_{\text{tire}}$) felső korlát-hatása (*asymptotic ride rate ceiling*)
  - **(a) Fizika & levezetések:** Soros rugókapcsolás $K_r = \frac{K_w K_{\text{tire}}}{K_w + K_{\text{tire}}}$, $f_r = \frac{1}{2\pi}\sqrt{K_r / m_1}$, flat ride fáziskülönbség levezetése ($t_{\text{delay}} = L / v$).
  - **(b) Trade-off mátrix:** Ha $K_w$ növekszik $K_{\text{tire}}$ közelébe $\rightarrow$ a ride frekvencia már alig nő (törvény szerinti telítődés), miközben a csillapítás hatékonysága romlik és a gumiabroncs pattogása dominál!
  - **(c) Tervezett ábrák:** $K_r(K_w)$ telítődési görbe különböző $K_{\text{tire}}$ (töltőnyomás!) értékekre; Flat Ride időtartománybeli bólintás-lecsengés.
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 16: Ride and Roll Rates)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.8–4.10, Ch. 6)
    - `2011-0042_kozuti_jarmurendszerek_szerkezettana.pdf` (2.4. fej., 46–89. o.)

### 5.2 Roll-merevségi lánc és szerkezeti rugalmasságok (*Compliance*)
- **5.2.1** Tengelyszintű felfüggesztés roll-merevség ($K_{\varphi,\text{susp}} = \frac{1}{2} K_w T^2 + K_{\varphi,\text{ARB}}$) és soros gumiabroncs roll-merevség ($K_{\varphi,\text{tire}} = \frac{1}{2} K_{\text{tire}} T^2$)
- **5.2.2** A rugalmassági hibaforrások hierarchiája (*Compliance Budget*): gumiabroncs > felni > bekötési pontok / rocker-tartó > lengőkarok > váz
- **5.2.3** Helyi bekötési rugalmasság (*local spring perch / rocker mount compliance*) és elasztokinematika
- **5.2.4** Optimális merevség megtalálása a mechanikai tapadás ($A_{RMS}$), dőlési gradiens ($\partial\varphi / \partial a_y$) és aero platformkontroll között
  - **(a) Fizika & levezetések:** Soros tengelyszintű roll-merevség $K_{\varphi,\text{ax}} = \frac{K_{\varphi,\text{susp}} K_{\varphi,\text{tire}}}{K_{\varphi,\text{susp}} + K_{\varphi,\text{tire}}}$, roll-gradiens $\frac{\partial\varphi}{\partial a_y} = \frac{m_{SM}(h_{SM} - h_{RA})}{K_{\varphi,F} + K_{\varphi,R} - m_{SM} g (h_{SM} - h_{RA})}$, helyi rugalmasság hatása a hatásos $MR$-re (Thompson et al., SAE 983032).
  - **(b) Trade-off mátrix:** Ha $K_{\varphi,\text{tot}}$ túl kicsi $\rightarrow$ nagy dőlés $\rightarrow$ nagy camber-veszteség, rossz aero-szimmetria, lassú szlalom-válasz; ha túl nagy $\rightarrow$ rossz kerékterhelés-követés egyenetlen aszfalton, érzéketlen pilóta-visszajelzés, hirtelen tapadásvesztés.
  - **(c) Tervezett ábrák:** Soros roll-merevségi lánc ($K_{\varphi,\text{susp}}$ vs. $K_{\varphi,\text{tire}}$); compliance-források százalékos megoszlása (OptimumG Case Study alapján).
  - **(d) Források (`Könyvek/`):**
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Thompson et al., SAE 983032, 77–92. o.; Deakin et al., SAE 983020, 115–120. o.)
    - `OptimumKinematics_Case_Study_Generic_Formula_Student_Car.pdf` (Compliance hierarchy, 5. o.)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 4: Bushings & Deflections)
    - `2011-0042_futomu_rendszerek_mechatronikaja.pdf` (2.3. fej.: Elaszto-kinematika)

---

## 6. fejezet: Rugózási rendszerek és működtetési architektúrák (*Actuation*)

### 6.1 Működtetési elrendezések: Közvetlen, Pushrod és Pullrod
- **6.1.1** Közvetlen (*direct-acting*) vs. himbakaros (*inboard rocker*) elrendezés: rugózatlan tömeg, aero-légellenállás és $I_{zz}$
- **6.1.2** Pushrod (nyomórúd) vs. Pullrod (húzórúd): kihajlás vs. húzás, súlypontmagasság, szerelhetőség és váz-csomagolás (monocoque vs. térhálós váz)
- **6.1.3** Pushrod/pullrod upright vs. lengőkar bekötési pontjának terhelési és kinematikai következményei (hajlítónyomaték a lengőkaron!)
  - **(a) Fizika & levezetések:** Rúd-erő felbontás szögekkel ($F_{\text{rod}} = F_w / \sin\beta_{\text{rod}}$), Euler-kihajlás pushrodnál, lengőkar hajlítóterhelése nem-gömbfejhez kötött bekötésnél.
  - **(b) Trade-off mátrix:** Pullrod $\rightarrow$ alacsonyabb CG, vékonyabb (húzott) rúd, tisztább felső aero, DE nehezebb szerelhetőség/hangolás, alacsonyabb belépési szög (nagyobb rúd-erő!) és nehezebb pedálbox-packaging.
  - **(c) Tervezett ábrák:** Pushrod vs. Pullrod erőfelbontási séma; bekötési szög hatása a rúd-erőre.
  - **(d) Források (`Könyvek/`):**
    - `Competition_Car_Suspension.pdf` (Staniforth — Pushrod/Pullrod & Rocker design)
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 16 & Ch. 17)
    - `OptimumKinematics_Case_Study_Generic_Formula_Student_Car.pdf` (Ch. 3: Actuation)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.9, 206–209. o.)

### 6.2 Himbakar (*Rocker*) tervezés és Motion Ratio ($MR$) görbeformálás
- **6.2.1** A *Motion Ratio* pontos definíciója ($MR = dz_w / dx_s$ vs. reciprok konvenciók a szakirodalomban!) és a virtuális munka elve
- **6.2.2** Lineáris, progresszív (*rising rate*) és degresszív (*falling rate*) $MR(z_w)$ görbék fizikai hatása
- **6.2.3** Himbakar-geometria: bemeneti/kimeneti karhossz, szögek, csapágyterhelés és lengéscsillapító-löketigény ($\Delta L_d = \int \frac{1}{MR(z)} dz$)
  - **(a) Fizika & levezetések:** Virtuális munka elve $K_w(z) = \frac{K_s}{MR(z)^2} - F_s(z) \frac{MR'(z)}{MR(z)^3}$ (a geometriai progresszivitás tagja!), löketintegrál $\Delta L_d = \int_{z_{\min}}^{z_{\max}} \frac{dz}{MR(z)}$, Rodrigues-forgatás a rocker-tengely körül.
  - **(b) Trade-off mátrix:** Progresszív $MR$ (berugózáskor csökkenő $MR$, nő $K_w$) $\rightarrow$ puha kis útegyenetlenségeken, kemény felülés ellen nagy aero-terhelésnél, DE változó csillapítási tényező $\zeta(z)$ és nemlineáris roll-merevség kanyarodáskor!
  - **(c) Tervezett ábrák:** Rising / linear / falling rate $MR(z)$ és $K_w(z)$ görbék; rocker erőháromszög és csapágyterhelés.
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 16: Motion Ratio & Rising Rate)
    - `OptimumDynamics_Documentation.pdf` (Designing a Non-Linear Suspension, 62–68. o.)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.9, 206–209. o.)

### 6.3 2-rugós vs. 3-rugós (Heave / Decoupled) architektúrák hatása rollra, pitchre és yaw-ra
- **6.3.1** Hagyományos 2-rugós + ARB architektúra és korlátai
- **6.3.2** 3-rugós (Heave spring / harmadik elem) és teljesen szétválasztott (*decoupled heave–roll*) rendszerek működési elve
- **6.3.3** Közvetlen hatás a roll, pitch és yaw dinamikára (fékezési bólintás, aero squat, egykerekes bukkanó *warp* merevsége)
  - **(a) Fizika & levezetések:** Heave, roll és warp szabadságfokok merevségi mátrixa 2-rugós vs. 3-rugós (heave + roll) rendszernél; hogyan válik függetlenné $K_{\text{heave}}$ és $K_{\varphi,\text{susp}}$.
  - **(b) Trade-off mátrix:** 3-rugós / decoupled rendszer $\rightarrow$ független aero-platform és mechanikai roll-hangolás, pontosabb pitch-kontroll, DE nagyobb szerkezeti tömeg, több csukló/súrlódás (*stiction*), bonyolultabb csomagolás és beállítás.
  - **(c) Tervezett ábrák:** 2-rugós vs. 3-rugós vs. teljesen szétválasztott (heave+roll) elvi vázlat; heave–roll–warp merevségi összehasonlító mátrix.
  - **(d) Források (`Könyvek/`):**
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.10: Roll and Pitch Springing, 209–211. o.)
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 16, Ch. 18)
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Deakin et al., SAE 983020)

---

## 7. fejezet: Stabilizátorok (ARB) és Heave elemek (Z-bar)

### 7.1 Az Anti-Roll Bar (ARB) fizikai szerepe, működése és mellékhatásai
- **7.1.1** Miért van szükség ARB-re? (Roll-merevség és LLTD finomhangolás a ride frekvencia elrontása nélkül)
- **7.1.2** Az ARB mellékhatása: egykerekes bukkanó csatolása (*single-wheel bump / warp stiffness*) és belső kerék elemelése (*inside wheel lift*)
- **7.1.3** Z-bar (Heave stabilizátor): szimmetrikus berugózás merevítése dőlési ellenállás nélkül
  - **(a) Fizika & levezetések:** Kétkerék-csatolás egykerekes gerjesztésnél ($K_{w,\text{1-wheel}} = K_w + K_{\text{ARB,wheel}}$), belső kerék tehermentesülésének határa ($F_{z,\text{inner}} \to 0$).
  - **(b) Trade-off mátrix:** Túl kemény ARB (főrugó helyett) $\rightarrow$ kerékfüggetlenség elvesztése kerékvetőn/bukkanón, belső kerék kipörgése (nyitott differenciálnál!) vagy blokkolása; túl puha ARB + kemény főrugó $\rightarrow$ romló $A_{RMS}$ és ride.
  - **(c) Tervezett ábrák:** ARB erőfolyam szimmetrikus heave vs. aszimmetrikus roll vs. egykerekes bukkanó esetén; Z-bar kinematikai vázlat.
  - **(d) Források (`Könyvek/`):**
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 16: Anti-Roll Bars)
    - `2011-0042_futomu_rendszerek_mechatronikaja.pdf` (3.4. fej., 34–39. o.)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 3 & Ch. 5)

### 7.2 ARB típusok, merevségszámítás és pályaoldali hangolás
- **7.2.1** Konstrukciós típusok FS-ben: U-bar, T-bar és forgatható pengés (*blade-adjustable*) ARB
- **7.2.2** Torziós rúd + hajlított kar (blade) soros merevségének számítása és droplink erőátadási szög (*transmission angle*)
- **7.2.3** Soros ARB dőlésmerevség, ANSYS Workbench nemlineáris merevség-validáció és pályahangolási stratégia
  - **(a) Fizika & levezetések:** Cső/tömör torziós rúd merevsége $K_t = \frac{G I_p}{L_{\text{bar}}}$, hajlított kar lehajlása $K_{\text{arm}} = \frac{3 E I_{\text{arm}}}{L_{\text{arm}}^3}$, soros eredő $K_{\text{ARB}}$, droplink erő virtuális munkából ($F_{\text{dl}} = \frac{M_{\text{ARB}}}{r_{\text{blade}}\sin\eta}$).
  - **(b) Trade-off mátrix:** Blade-adjustable ARB $\rightarrow$ gyors, fokozatmentes pályahangolás (merev/puha tengely orientációja), DE nemlineáris penge-hajlítás és csapágy-súrlódás. U-bar $\rightarrow$ egyszerű és könnyű, DE csak alkatrészcserével vagy furat-áthelyezéssel hangolható.
  - **(c) Tervezett ábrák:** U-bar, T-bar és blade-adjustable ARB összehasonlító rajz; blade-szög vs. merevség görbe.
  - **(d) Források (`Könyvek/`):**
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.10)
    - `Suspension_Updated_Technical_Documentation.pdf` (3.3., 4.5., 7.2. fej.)
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Haubenreich & Law, SAE 2000-01-3569)

---

## 8. fejezet: Csillapítás és rezgéstan (*Damping & Vibration Engineering*)

### 8.1 1-DOF és 2-DOF negyedautó rezgéstan és az $A_{RMS}$ tapadási mutató
- **8.1.1** 1-DOF alapmodell: csillapítási tényező ($\zeta$), rezonancia-amplifikáció és fázistolás
- **8.1.2** 2-DOF negyedautó-modell levezetése ($m_1$ rugózott, $m_2$ rugózatlan, $K_w, c_w, K_{\text{tire}}$)
- **8.1.3** A gumiabroncs dinamikus erőingadozásának átviteli függvénye $G_{F_z}(j\omega)$ és az $A_{RMS}$ tapadási mutató (0–50 Hz)
- **8.1.4** Miért létezik optimális csillapítás a mechanikai tapadásra? (Túl puha $\rightarrow$ váz- és kerékrezonancia; túl kemény $\rightarrow$ útgerjesztés átvitele a vázra)
  - **(a) Fizika & levezetések:** 2-DOF mozgásegyenletek mátrixalakban, frekvenciatartománybeli átviteli függvények $Z_1(j\omega)/R(j\omega)$, $Z_2(j\omega)/R(j\omega)$, $G(j\omega) = K_{\text{tire}}(Z_2(j\omega) - 1)$, $A_{RMS}$ integrál spektrális útsűrűséggel ($S_r(\omega)$).
  - **(b) Trade-off mátrix:** Ha $c_w$ nő $\rightarrow$ csökken a vázrezonancia (1.5–4 Hz) és kerék-ugrálás (10–18 Hz) csúcsa, DE a két rezonancia közötti (5–9 Hz) tartományban nő az átvitel és keményebb lesz az ütésátadás kerékvetőn!
  - **(c) Tervezett ábrák:** 2-DOF negyedautó modell; $|G(j\omega)|$ Bode-diagram 3 különböző $\zeta$ értékre; $A_{RMS}(\zeta)$ U-alakú optimumgörbe.
  - **(d) Források (`Könyvek/`):**
    - `Vehicle Dynamics and Control.pdf` (Rajamani, Ch. 11: Active/Passive Suspension & Quarter-Car Model)
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.11–4.12, Ch. 6)
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 21: Ride & Dampers)
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Cambiaghi & Gadola, SAE 983023: Four-Post Rig)

### 8.2 Lengéscsillapító karakterisztikák, tranziens roll/szlalom és holisztikus hangolás
- **8.2.1** Kis sebességű (*low-speed*, $<50\text{–}100$ mm/s: testkontroll, roll/pitch) vs. nagy sebességű (*high-speed*: bukkanó, kerékvető) tartomány
- **8.2.2** Nyomó (*compression/bump*) vs. húzó (*rebound*) aszimmetria fizikai oka (kerék-ugrálás elkerülése vs. tapadás megőrzése)
- **8.2.3** Tranziens roll-dinamika, szlalom fáziskésés ($\phi_{\text{lag}}$) és átmeneti LLTD-túllövés (*transient load transfer*)
- **8.2.4** Lengéscsillapító-elhelyezés, csomagolás, hőstabilitás és holisztikus hangolás rugókkal, gumival és aeróval
  - **(a) Fizika & levezetések:** Roll 1-DOF csillapított lengőrendszer ($I_{xx,RA}\ddot{\varphi} + C_\varphi\dot{\varphi} + K_\varphi\varphi = M_{\text{roll}}(t)$), szlalom szinuszos gerjesztés fáziskésése $\phi_{\text{lag}} = \arctan\frac{2\zeta_{\text{roll}}(\omega/\omega_n)}{1 - (\omega/\omega_n)^2}$, aszimmetrikus $c_{\text{bump}} / c_{\text{rebound}}$ arány hatása (pl. 1:2–1:3).
  - **(b) Trade-off mátrix:** Ha elöl nő a low-speed bump / hátul a low-speed rebound $\rightarrow$ gyorsabb tranziens első terhelésátadás kanyarbejáraton (alulkormányozottabb kezdeti válasz), miközben az állandósult egyensúly változatlan! Ha túl nagy a high-speed bump $\rightarrow$ a kerék elpattog a kerékvetőn.
  - **(c) Tervezett ábrák:** Tipikus 4-utas verseny-lengéscsillapító erő–sebesség ($F\text{–}v$) karakterisztika (LSC/HSC/LSR/HSR tartományokkal); szlalom időtartománybeli roll-válasz és fáziskésés.
  - **(d) Források (`Könyvek/`):**
    - `pdfcoffee.com_tires-suspension-and-handling...pdf` (Dixon, 1996, Ch. 4.11–4.12, 211–219. o.)
    - `feismo.com-carroll-smith-tune-to-win...pdf` & `Engineer to Win...` (Carroll Smith — practical damper tuning)
    - `Suspension_Updated_Technical_Documentation.pdf` (3.6–3.7. fej.)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 5, Ch. 16)

---

## 9. fejezet: Futómű-kinematika és rudazattervezés (*Suspension Kinematics & Linkage Design*)

### 9.1 Futómű-topológiák: Double A-Arm (DAA) vs. 5-linkes Multilink
- **9.1.1** Szabadságfok-analízis (Grübler–Kutzbach) és az 5-rudas kényszerrendszer (4 lengőkar-rúd + 1 kormányösszekötő / toe-link)
- **9.1.2** Double A-Arm (kettős keresztlengőkar): egyszerűség, fizikai gömbfej-csapszeg, csomagolási korlátok agymotoros 4WD-nél
- **9.1.3** 5-linkes Multilink: virtuális kormányzási csavartengely (*imaginary kingpin axis*), jobb csomagolási szabadság és elasztokinematikai elválasztás vs. tömeg/komplexitás
  - **(a) Fizika & levezetések:** 5×6 kényszer-Jakobi mátrix $\mathbf{J}\boldsymbol{\xi} = \mathbf{0}$ (SVD nulltér), 4-rudas kormányzási módus és virtuális csapszegtengely (Simionescu & Beale 2002; Lee & Ahn 1993; Heo et al. 2009).
  - **(b) Trade-off mátrix:** Multilink vs. DAA $\rightarrow$ szabadságfokok száma (10 vs. 6 független pont), felni-belüli agymotor/fék csomagolás, holtjáték-érzékenység (*free-play*), gyártási tűrésérzékenység és szerelési idő.
  - **(c) Tervezett ábrák:** DAA vs. 5-linkes Multilink topológia és virtuális csapszegtengely térbeli ábrája.
  - **(d) Források (`Könyvek/`):**
    - `gecimeleg.pdf` (Rensen, 2019 — 4WD FS Multilink vs. DAA)
    - `gecimeleg_v2.pdf` (Lamers, 2008 — Multilink FS racing suspension)
    - `MMT-5link-2002.pdf` (Simionescu & Beale, 2002)
    - `multink_analyzer_method.pdf` (Lee & Ahn, 1993, SAE)
    - `mutlilink_kingpin_params.pdf` (Heo, Lee & Lee, 2009, IMechE)
    - `2011-0042_kozuti_jarmurendszerek_szerkezettana.pdf` (5.3. fej., 141–163. o.)

### 9.2 Kerékoldali (*Outboard*) bekötési stratégia és csapgeometria
- **9.2.1** A kerékagy/felni csomagolási burkolója (*packaging envelope*): féknyereg, féktárcsa, agymotor, gömbfej-kiszögellés
- **9.2.2** KPI ($\sigma$), Caster ($\tau$), Scrub Radius ($r_s$) és Mechanical Trail ($t_m$) tervezési irányai és fizikai szerepe
- **9.2.3** Kormányzási camber-nyereség (Caster és KPI hatása kormányzott kerék dőlésére!), kormányerő és visszajelzés ($M_{\text{steer}} \propto F_y (t_m + t_p)$)
- **9.2.4** Ackermann-geometria: párhuzamos, Pro-Ackermann és Anti-Ackermann; definíciók (előjeles Milliken vs. OptimumKinematics) és köridő-hatás FS-ben
  - **(a) Fizika & levezetések:** Kormányzási camber-változás $\Delta\gamma(\delta) \approx -\tau\sin\delta + \sigma(1 - \cos\delta)$, kormánynyomaték egyensúly ($F_y(t_m + t_p)$, $F_x r_s$, $F_z$ emelkedés/jacking), Ackermann előjeles vs. OptimumKinematics képlet, slip-angle különbség belső és külső keréken (Veneri & Massaro 2020).
  - **(b) Trade-off mátrix:** Ha Caster nő $\rightarrow$ jobb kanyarodási camber-nyereség a külső keréken és erősebb önbeálló kormány-visszajelzés, DE nő a kormányerő ($t_m \uparrow$) és a belső kerék jacking/kerékterhelés-eltolódása! Ha Scrub Radius nő $\rightarrow$ jobb egyenesfutás-érzet, DE erősebb fékezési/bukkanói kormányrángatás (*kickback*). Pro- vs. Anti-Ackermann: lassú hajtűkanyar (Skidpad/Autocross) vs. nagy $a_y$ terhelésérzékenység.
  - **(c) Tervezett ábrák:** Csapgeometria (KPI, Caster, Scrub, Trail) elöl- és oldalnézetben; kormányzási camber-görbe; Ackermann geometria és slip-angle eloszlás.
  - **(d) Források (`Könyvek/`):**
    - `ilide.info-claude-fss-1-w-methodology...pdf` (Rouelle, 2015, Step 2–4 & Step 8)
    - `Effect of ackermann steering on performance.pdf` (Veneri & Massaro, 2020)
    - `Diplomaterv_Szűcs Gergely...pdf` (7.1–7.2. fej., 65–76. o.)
    - `Milliken_&_Milliken_(1995)_RCVD.pdf` (Ch. 17 & Ch. 19: Steering Systems)
    - `THE AUTOMOTIVE CHASSIS... (Reimpell, Stoll, Betzler).pdf` (Wheel alignment & steering geometry)

### 9.3 Vázoldali (*Inboard*) bekötési stratégia: IC, 3D RC, Camber/Toe Gain és Anti-geometriák
- **9.3.1** Elölnézeti pillanatnyi forgáspont (FVIC / FVSA): camber gain ($\partial\gamma / \partial z_w$), nyomtávváltozás (*track scrub*) és roll-kompenzáció
- **9.3.2** 3D Roll Center: 2D síkbeli közelítés vs. 5-rudas Jakobi + csapszeg-lecsatolás (`b_nokp`) és 3-síkos / Screw Axis Offset módszer, Force-Based RC vs. Kinematic RC
- **9.3.3** Roll Center migráció (heave, roll, steer) és a jacking-hatás fizikai korlátozása
- **9.3.4** Oldalnézeti pillanatnyi forgáspont (SVIC / SVSA): Anti-Dive és Anti-Squat százalék tervezése és mellékhatásai (fék-merevedés, caster-változás!)
- **9.3.5** Kormánymű (*steering rack*) pozícionálása és a *bump steer* (heave/roll alatti toe-változás) minimalizálása
- **9.3.6** Ütközésvizsgálat és csomagolási burkolók (lengőkar–felni, rúd–rúd, gömbfej szögkitérés)
  - **(a) Fizika & levezetések:** Camber gain $\frac{d\gamma}{dz_w} \approx -\frac{1}{\text{FVSA}}$, 5-rudas Jakobi IC és 3-síkos RC (Mitchell SAE 2006-01-3617; George & Ray / Chalmers 2018), Anti-Dive $\text{AD}\% = \Phi_F \frac{L}{h_{CG}}\tan\theta_{\text{SVIC}}$, Anti-Squat (független vs. merev hajtás).
  - **(b) Trade-off mátrix:** Rövidebb FVSA $\rightarrow$ erősebb negatív camber-nyereség berugózáskor (jobban kompenzálja a vázdőlést!), DE nagyobb nyomtávváltozás (*scrub*), agresszívebb RC-migráció és érzékenyebb heave-camber! Nagyobb Anti-Dive $\rightarrow$ kisebb fékezési orrsüllyedés (stabilabb aero-platform!), DE keményebb fékezési bukkanó-elnyelés (*brake hop*) és nagyobb caster-változás fékezéskor.
  - **(c) Tervezett ábrák:** FVIC/FVSA és RC-szerkesztés (2D vs. 3D 3-síkos); RC-migrációs pálya; SVIC és Anti-Dive/Anti-Squat erőhatásvonalak; bump-steer geometria (tie-rod vs. lengőkar-sík).
  - **(d) Források (`Könyvek/`):**
    - `2006-01-3617.pdf` (Mitchell, 2006, SAE — Force-Based vs. Improved Kinematic RC)
    - `Vehicle_Dynamics2007_(1)_Mitchell.pdf` (Mitchell, 2007 — Roll Center Myths & Reality)
    - `Ezt_majd_a_programhoz_nezzem_meg.pdf` (George & Ray, Chalmers 2018 — Spatial Multi-link & Screw Axis Offset)
    - `ilide.info-claude-fss-1-w-methodology...pdf` (Rouelle, 2015, Step 5–8)
    - `Diplomaterv_Szűcs Gergely...pdf` (7.3–7.4. fej., 76–105. o.)
    - `OptimumKinematics_Case_Study_Generic_Formula_Student_Car.pdf` (Ch. 6: Analysis of Concept_One)

---

## 10. fejezet: Zárt tervezési iteráció és híd a MATLAB tervezőlánchoz + Validáció

### 10.1 Az elméleti paraméterek leképezése a 3-modulos MATLAB rendszerbe
- **10.1.1** `Suspension 2027` (1–8. fejezetek bemenetei $\rightarrow$ optimális $K_s, K_{\text{ARB}}, K_{\text{heave}}, MR(z), \text{click}$ és ANSYS handover)
- **10.1.2** `Optimalization` (9. fejezet kinematikai céljai + `Suspension 2027` $MR$-görbéi $\rightarrow$ 3-fázisú rudazat / 9D rocker / 2D ARB optimalizálás; előjeles Ackermann célfüggvény)
- **10.1.3** `KinematicTools` (teljes heave × steer × roll ellenőrzés, 3D RC migráció, virtuális munkás droplink-erő, Ericson-ütközésvizsgálat)
  - **(a) Fizika & levezetések:** Zárt iterációs hurok konvergenciakritériumai ($K_{\text{ARB}}$, $h_{RC}$, $k_{RC}$, $MR(z)$ visszacsatolás a `KinematicTools`-ból a `Suspension 2027`-be).
  - **(b) Trade-off mátrix:** Modell-részletesség vs. optimalizálási sebesség (miért 3 külön modul a teljes MBS helyett?).
  - **(c) Tervezett ábrák:** Teljes elmélet $\rightarrow$ MATLAB $\rightarrow$ ANSYS / OptimumKinematics $\rightarrow$ pályateszt zárt tervezési hurok.
  - **(d) Források (`Könyvek/`):**
    - `Suspension_Updated_Technical_Documentation.pdf` (1., 6., 7. fej.)
    - `OptimumDynamics_Documentation.pdf` & `OptimumKinematics_Case_Study_Generic_Formula_Student_Car.pdf`
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Crahan, SAE 942505 & 942506)

### 10.2 Külső validáció és pályateszt-visszacsatolás
- **10.2.1** OptimumKinematics kereszt-validáció (kinematikai elfogadási határok: $|\Delta\text{szög}| < 0.05^\circ$, $|\Delta\text{RC}| < 1.0\text{ mm}$)
- **10.2.2** ANSYS Workbench szerkezeti és nemlineáris ARB-merevség iteráció
- **10.2.3** Pályateszt-mérés és modell-kalibrálás (potenciométerek, IMU, kormánynyomaték, gumi-hőmérséklet, 4-post rig)
  - **(a) Fizika & levezetések:** Mért damper-út $\rightarrow$ valós kerékút ($z_w$) és aero-leszorítóerő visszaellenőrzés, mért roll-gradiens összevetése a soros gumi + váz modellel.
  - **(b) Trade-off mátrix:** Szimulációba fektetett idő vs. valós pályateszt-adatok pontossága (érzékelő-zaj, gumi-öregedés, hőmérséklet-drift).
  - **(c) Tervezett ábrák:** Szimuláció–validáció–pályateszt V-modell.
  - **(d) Források (`Könyvek/`):**
    - `Suspension_Updated_Technical_Documentation.pdf` (7. fej.)
    - `racing-chassis-and-suspension-design-pt-90...pdf` (Cambiaghi & Gadola, SAE 983023)
    - `Chassis Engineering (Adams H.).pdf` (Ch. 16: Vehicle Testing & Tuning)
    - `Szücsi - Járműdinamika - FormulaStudent.pdf` (Tesztelési és setup-módszertan)
