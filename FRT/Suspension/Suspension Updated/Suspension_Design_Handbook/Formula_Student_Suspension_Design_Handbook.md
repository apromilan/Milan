<div class="section-break"></div>

# Teljes Ábrajegyzék (Magyarázatokkal)

Az alábbi jegyzék a kézikönyv mind a **29** publikációs minőségű, MATLAB-ban generált műszaki ábráját tartalmazza rövid szakmai magyarázattal, kiemelve, hogy az egyes ábrák milyen fizikai összefüggést vagy valós csapatmodell-számítást mutatnak be.

| Ábra | Cím és szakmai magyarázat | Fejezet |
|---|---|---:|
| **1.1. ábra** | **Formula Student $g\text{–}g$ és sebesség–kanyarsugár működési tartományok:** Bemutatja a Skidpad, Acceleration és Autocross/Endurance gyorsulási burkolóit, valamint a ~70 km/h-s határt, ahol az aerodinamikai leszorítóerő dominánssá válik a tisztán mechanikai tapadással szemben. | 1.1 |
| **1.2. ábra** | **Tengelytáv ($L$) és nyomtáv ($T$) kompromisszumai:** Számszerűsíti, hogyan növeli a szélesebb nyomtáv a $60^\circ$-os Tilt Test tartalékát és csökkenti a terhelésátadási tapadásveszteséget, illetve hogyan hat a tengelytáv a fékezési átterhelődésre és a minimális fordulókörre ($L=1540\text{ mm}, T=1200\text{ mm}$). | 1.1 |
| **1.3. ábra** | **Legyezési tehetetlenségi nyomaték ($I_{zz}$) komponens-megoszlás:** Igazolja, hogy a 4WD agymotoros sarki rugózatlan tömegek ($39.8\text{ kg}\cdot\text{m}^2$) uralják a jármű $I_{zz}$-jét, és megmutatja, hogy az inboard pushrod elrendezés 54%-kal csökkenti a lengéscsillapítók $I_{zz}$-hozzájárulását a McPhersonhoz képest. | 1.2 |
| **2.1. ábra** | **Kefe-modell, $F_y(\alpha)$–$M_z(\alpha)$ fáziseltolódás és súrlódási ellipszis:** Szemlélteti a kontaktfolt tapadási/csúszási zónáit, azt a kulcsjelenséget, hogy a visszaállító nyomaték ($M_z$) már az $F_y$ csúcsa *előtt* leesik (pilóta-figyelmeztetés), valamint a kombinált $F_x\text{–}F_y$ tapadási burkolót. | 2.1 |
| **2.2. ábra** | **Gumiabroncs terhelésérzékenysége (*Load Sensitivity*):** A konkáv $F_{y,\max}(F_z)$ görbe alatti húrral grafikusan bizonyítja, miért okoz minden oldalirányú terhelésátadás ($\Delta F_z$) nettó tengelyszintű tapadásveszteséget ($1 - C_V e_V^2$) — ez a teljes roll-egyensúly és LLTD-hangolás fizikai alapja. | 2.2 |
| **2.3. ábra** | **A töltőnyomás ($p_{\text{infl}}$) csatolt hatáslánca:** Összefoglaló blokkdiagram arról, hogyan csatolja össze a guminyomás emelése a karkaszmerevségi láncot ($K_{\text{tire}} \uparrow \Rightarrow f_r, K_{\varphi,\text{ax}}, A_{RMS} \uparrow$) a kontaktfolt-geometriával ($C_\alpha \uparrow$, $\mu_{\max} \downarrow$, melegedés $\downarrow$). | 2.3 |
| **3.1. ábra** | **Oldalirányú terhelésátadás 3 fizikai útja és időbeli felfutása:** Szétválasztja az azonnali rugózatlan ($\Delta F_{z,\text{NSM}}$) és geometriai ($\Delta F_{z,\text{geom}}$) komponenseket a roll-dinamikán átmenő, késleltetett elasztikus ($\Delta F_{z,\text{elas}}$) terhelésátadástól lépcsős bekormányzáskor. | 3.1 |
| **3.2. ábra** | **Váz torziós merevsége ($K_{\text{ch}}$) és LLTD hangolási ablak:** A 2-csomópontos torziós rugómodellen megmutatja, hogyan szűkül össze az ARB-kkel elérhető LLTD-hangolási tartomány gyenge váznál, és igazolja a csapat $3500\text{ Nm}/^\circ$-os vázának megfelelőségét. | 3.2 |
| **3.3. ábra** | **Milliken Moment Method (MMM) diagram:** A $C_N\text{–}A_y$ síkon láthatóvá teszi a négy alapvető kezelhetőségi mutatót (*Grip, Balance, Control, Stability*) és a konstans $\beta$, ill. $\delta$ görbesereget egy enyhén alulkormányozott FS alapautón. | 3.3 |
| **4.1. ábra** | **Formula Student aerodinamikai térkép ($C_L A$ és $\text{CoP}$):** Szintvonalas térképen ábrázolja a leszorítóerő és a nyomásközéppont érzékenységét az első–hátsó hasmagasságra ($h_F, h_R$), bejelölve a $30/30\text{ mm}$ statikus pontot, a nagysebességű aero squat és fékezési pályát, valamint a $h < 10\text{ mm}$ stall-zónát. | 4.1 |
| **4.2. ábra** | **Sebességfüggő aerodinamikai egyensúlyeltolódás és szárnyvég-süllyedés:** Kimutatja, hogyan tolja el $\text{CoP} \ne w_F$ a nagysebességű egyensúlyt ($w_{F,\text{eff}}(v)$), valamint számszerűsíti, hogy $1.5^\circ$ vázdőlés önmagában $18.3\text{ mm}$-rel süllyeszti meg a $1400\text{ mm}$-es első szárny szélét. | 4.1 |
| **4.3. ábra** | **Valós aero squat $0\text{–}120\text{ km/h}$ között (`sd_core_model`):** Külön bontja a felfüggesztés ($x_{\text{susp}}$) és a gumiabroncs ($x_{\text{tire}}$) lesüllyedését a csapat alapmodelljén, és bizonyítja, hogy Z-bar nélkül $120\text{ km/h}$-nál a hasmagasság a $H_{\min}=10\text{ mm}$ határ alá esne. | 4.2 |
| **4.4. ábra** | **Mechanikai tapadás ($A_{RMS}$) vs. aero squat Pareto-görbe:** Megmutatja, hogy hagyományos 2-rugós futóművön a kisebb aero squat kizárólag a mechanikai tapadás ($A_{RMS}$) romlása árán érhető el, míg a 3-rugós / Z-bar architektúra az egész Pareto-frontot az optimális irányba tolja el. | 4.2 |
| **5.1. ábra** | **Ride frekvencia aszimptotikus telítődése és Olley Flat Ride:** Igazolja, hogy a soros $K_{\text{tire}}$ kemény főrugóknál felső plafont szab $f_r$-nek ($K_{\text{tire}}=85, 103, 125\text{ N/mm}$), és időtartományban szemlélteti a Flat Ride ($f_{r,R}/f_{r,F}=1.12$) gyorsabb bólintás-lecsengését. | 5.1 |
| **5.2. ábra** | **Soros gumiabroncs roll-merevségi lánc és Compliance Budget:** Megmutatja, hogyan csökkenti a gumiabroncs ($K_{\varphi,\text{tire}}=1294\text{ Nm}/^\circ$) az első tengely $748\text{ Nm}/^\circ$-os felfüggesztés-merevségét $474\text{ Nm}/^\circ$-ra, valamint bemutatja az FS rugalmassági hibaforrások hierarchiáját. | 5.2 |
| **5.3. ábra** | **A `Suspension 2027` `Pro3Pillar` konfiguráció-összevetése:** Valós `sd_core_model` futtatásokkal veti össze a `roll-roll`, `heave-roll` és `heave-heave` elrendezések aero squat, dőlésszög és $A_{RMS}$ kompromisszumait. | 5.2 |
| **6.1. ábra** | **Pushrod ($45^\circ$) vs. Pullrod ($28^\circ$) erőfelbontás és kihajlás:** Számszerűsíti az $1/\sin\beta_{\text{rod}}$ rúderő-szorzó meredek növekedését lapos belépési szögnél, valamint a nyomott pushrod Euler-kihajlási biztonsági tényezőjét. | 6.1 |
| **6.2. ábra** | **Progresszív, lineáris és degresszív $MR(z_w)$ és $K_w(z_w)$ görbék:** Kiemeli a virtuális munkából származó geometriai merevségi tag ($-F_s MR'/MR^3$) jelentős hozzájárulását progresszív himbakarnál. | 6.2 |
| **6.3. ábra** | **2-rugós, 3-rugós (Z-bar) és Decoupled architektúrák:** Összeveti a három rugózási elv kinematikai szétválasztottságát és a heave, roll, valamint egykerekes bukkanó-követési képességet. | 6.3 |
| **7.1. ábra** | **U-bar (ARB) vs. Z-bar erőfolyam-mátrix:** Áttekinthető összehasonlítás a két stabilizátor-típus csavarodási viselkedéséről szimmetrikus heave, antiszimmetrikus roll és egykerekes bukkanó (*warp*) esetén. | 7.1 |
| **7.2. ábra** | **Forgatható pengés ARB $K_{\text{ARB}}(\alpha)$ karakterisztika és 6-lépéses ANSYS lánc:** Bemutatja a $0\text{–}90^\circ$ penge-elfordítással elérhető fokozatmentes merevség-hangolást és a `Suspension 2027` $\to$ ANSYS Workbench iterációs folyamatot. | 7.2 |
| **8.1. ábra** | **2-DOF negyedautó Bode-diagram és U-alakú $A_{RMS}(\zeta)$ optimumgörbe:** A csapat alapmodelljére igazolja a $\zeta_{\text{opt}} = 0.60$ ($A_{RMS} = 113.3\text{ N/mm}$) tapadási minimumot, megmutatva a túl puha (kerékpattogás) és túl kemény ($5\text{–}12\text{ Hz}$ harshness) csillapítás fizikai veszélyét. | 8.1 |
| **8.2. ábra** | **Valós 4-utas damper $F(v)$ karakterisztika (Click 3–6) és FSG szlalom-válasz:** Ábrázolja a csapat damper-mátrixának aszimmetrikus nyomó/húzó görbéit, és igazolja, hogy a csillapító azonnali nyomatékátvitelével az FSG szlalom fáziskésése $< 0.2^\circ$. | 8.2 |
| **9.1. ábra** | **Valós DAA Front (10" felni + agymotor) vs. 5-linkes Multilink virtuális csapszegtengely:** Megmutatja a csapat `DAA_Front_Points.xlsx` geometriáját az agymotor és felni burkolójában, valamint azt, hogyan képes a Multilink virtuális csavartengelye (ISA) áthaladni az agymotoron a kis $r_s$ érdekében. | 9.1 |
| **9.2. ábra** | **Kormányzási camber-nyereség és Milliken vs. OptimumKinematics Ackermann:** A valós `DAA_Front_Points.xlsx` 3D solver eredményeit veti össze az analitikus camber-képlettel ($-1.36^\circ$ vs. $-1.38^\circ$), és feltárja a geometria $-17.7\text{–}(-21.5)\%$ Anti-Ackermann jellegét. | 9.2 |
| **9.3. ábra** | **3D Roll Center migráció (heave és roll) és `b_nokp` csapszeg-lecsatolás:** Számszerűsíti a magas statikus $h_{RC,F} = 78.1\text{ mm}$ meredek heave-esését ($k_{RC}=1.54$), a $\pm 47\text{ mm}/^\circ$ roll-vándorlást és a `b_nokp` korrekció $480\text{ mm}$-es FVIC-hiba-csökkentését. | 9.3 |
| **9.4. ábra** | **Anti-Dive ($92.4\%$), Caster-vándorlás, Bump Steer és 3D Ericson ütközésvizsgálat:** Diagnosztizálja a rövid SVSA okozta $+1.23^\circ/10\text{ mm}$ caster-eltolódást, az $1.48^\circ$-os bump steert, és a tie-rod $\leftrightarrow$ agymotor $-3.04\text{ mm}$-es ütközését. | 9.3 |
| **10.1. ábra** | **3-modulos zárt tervezési hurok és Iter 0–3 konvergencia:** A csapat valós `Suspension 2027` + `KinematicTools` futtatásán szemlélteti az Iter 1 „visszacsatolási sokkot” ($-2.48\%$ TLLTD, $2\times$ jacking) és a 3 lépéses konvergenciát. | 10.1 |
| **10.2. ábra** | **Formula Student futóműfejlesztési V-modell:** Összefoglalja a teljes fejlesztési életciklust az elméleti céloktól a MATLAB tervezőláncon és az OptimumKinematics/ANSYS validáción át a 4-post rig és pályateszt-kalibrálásig. | 10.2 |

---

# Jelölésrendszer és Magyarázó Fogalomtár

## 1. Jármű-koordinátarendszer és előjelkonvenciók (ISO-közeli jobbsodrású rendszer)

A kézikönyv minden fejezetében és a csapat teljes MATLAB tervezőláncában (`Suspension 2027`, `Optimalization`, `KinematicTools`) egységesen az alábbi jobbsodrású Descartes-koordinátarendszer és kerékállási előjelrendszer érvényes:

| Tengely / Paraméter | Szimbólum | Pozitív ($+$) fizikai jelentés | Negatív ($-$) fizikai jelentés | Egység |
|---|---|---|---|---|
| **Hossztengely / Roll** | $+X$ / $\varphi$ | Előre (menetirány) / jobb kanyarban kasztni balra dől | Hátrafelé / bal kanyarban kasztni jobbra dől | mm / $^\circ$ |
| **Kereszttengely / Pitch** | $+Y$ / $\theta$ | Balra (bal kerekek: $Y > 0$) / fékezéskor orr lesüllyed | Jobbra (jobb kerekek: $Y < 0$) / gyorsításkor orr emelkedik | mm / $^\circ$ |
| **Függőleges / Yaw** | $+Z$ / $\psi$ | Felfelé (merev talaj: $Z = 0$) / balra fordulás | Lefelé / jobbra fordulás | mm / $^\circ$ |
| **Kerékdőlés (Camber)** | $\gamma$ | *Camber-out* (kerék teteje kifelé dől a középvonaltól) | *Camber-in* (kerék teteje befelé dől — tipikus FS beállítás) | $^\circ$ |
| **Kerékösszetartás (Toe)** | $\delta_{\text{toe}}$ | *Toe-out* (kerék eleje kifelé fordul) | *Toe-in* (kerék eleje befelé fordul) | $^\circ$ |
| **Kerékút (Heave)** | $z_w$ | Berugózás (*bump/jounce*: kerék felfelé mozdul) | Kirugózás (*rebound/droop*: kerék lefelé mozdul) | mm |
| **Királycsapszeg-dőlés (KPI)** | $\sigma$ | Csapszegtengely teteje befelé dől a váz felé | Csapszegtengely teteje kifelé dől | $^\circ$ |
| **Utánfutási szög (Caster)** | $\tau$ | Csapszegtengely teteje hátrafelé dől (talajmetszéspont CP előtt) | Csapszegtengely teteje előrefelé dől | $^\circ$ |
| **Scrub Radius / Mech. Trail** | $r_s$ / $t_m$ | Talajmetszéspont CP-től befelé ($r_s > 0$) / CP előtt ($t_m > 0$) | Talajmetszéspont CP-től kifelé / CP mögött | mm |

## 2. Magyarázó szakmai fogalomtár (Magyar–Angol)

- **Ackermann-geometria (*Pro-, Parallel-, Anti-Ackermann*):** A kanyarbelső és kanyarkülső első kerék kormányzási szögeinek ($\delta_{\text{in}}, \delta_{\text{out}}$) összehangolása. 100% Ackermann esetén a keréktengelyek a hátsó tengely egyenesén metszik egymást (kis sebességű, kúszásmentes gördülés); párhuzamos kormányzásnál $\delta_{\text{in}} = \delta_{\text{out}}$ (0%); Anti-Ackermann esetén a külső kerék fordul jobban ($\delta_{\text{in}} < \delta_{\text{out}}$, negatív %).
- **Aero Squat ($\Delta h_{\text{aero}} = x_{\text{susp}} + x_{\text{tire}}$):** Az aerodinamikai leszorítóerő ($F_{z,\text{aero}} \propto v^2$) hatására bekövetkező teljes hasmagasság-csökkenés, amely a felfüggesztés összenyomódásából *és* a gumiabroncs függőleges berugózásából tevődik össze.
- **Anti-Dive / Anti-Squat ($\text{AD}\%, \text{AS}\%$):** A hosszirányú fékező- vagy hajtóerőknek a lengőkar-geometria (SVIC szög) által közvetlenül a vázra átadott függőleges komponense, amely csökkenti a fékezési orrsüllyedést vagy gyorsítási hátul-leülést — túl nagy értéknél azonban fékezési merevedést (*brake hop*) és erős caster-vándorlást okoz.
- **$A_{RMS}$ tapadási mutató (*Dynamic Tire Load Variation RMS*):** A 2-DOF negyedautó-modellből $0.1\text{–}50\text{ Hz}$ sávra integrált dinamikus kerékterhelés-ingadozás egységnyi útegyenetlenségre vetítve [N/mm]. A gumi terhelésérzékenysége miatt kisebb $A_{RMS}$ egyenletesebb kerékterhelést és nagyobb mechanikai tapadást jelent.
- **Bump Steer (Önkormányzás):** A kerék összetartási szögének ($\delta_{\text{toe}}$) nem kívánt változása tiszta rugózás ($z_w$) során, rögzített kormánykerék mellett; akkor minimális, ha a kormányösszekötő rúd a pillanatnyi forgástengelyre (FVIC) mutat.
- **Compliance (Szerkezeti rugalmasság) és Elasztokinematika:** A gumiabroncs, felni, gömbfejek, lengőkarok, himbakartartó és váz terhelés alatti rugalmas alakváltozása, amely megváltoztatja a tényleges kerékállási szögeket és csökkenti az effektív roll-merevséget.
- **Damper Jacking:** Túlzott húzó/nyomó csillapítási aszimmetriánál ($c_{\text{reb}}/c_{\text{bump}} > 2.5\text{–}3$) egyenetlen aszfalton fellépő jelenség, amikor a kerék nem tud kirugózni két bukkanó között, így a csillapító fokozatosan „behúzza” a kasztnit a rugóútba.
- **Flat Ride (Olley-elv):** Olyan első–hátsó rugózási sajátfrekvencia-beállítás ($f_{r,R} \approx 1.05\text{–}1.15\, f_{r,F}$), amelynél a hátsó tengely $t = L/v$ késleltetéssel érkező bukkanó-válasza utoléri az elsőt, gyorsan kioltva a zavaró bólintási (*pitch*) lengést.
- **FVIC / FVSA és SVIC / SVSA:** Elölnézeti (*Front View*) és oldalnézeti (*Side View*) pillanatnyi forgáspont (*Instant Center*) és virtuális lengőkarhossz (*Virtual Swing Arm*). Az FVSA határozza meg a camber gaint ($\approx -1/\text{FVSA}$) és a roll-kompenzációt, az SVSA pedig az Anti-Dive/Anti-Squat-ot és a heave alatti caster-változást.
- **Jacking-hatás ($F_{\text{jack}}, \Delta h_{\text{jack}}$):** A talaj feletti Roll Center ($h_{RC} > 0$) miatt kanyarodáskor az oldalerőkből ébredő nettó felfelé irányuló erő, amely megemeli a karosszériát és a súlypontot, rontva a talajhatású aerodinamikát.
- **Kefe-modell (*Brush Model*) és Magic Formula:** A gumiabroncs kontaktfoltjában ébredő tapadási és csúszási nyírófeszültségek fizikai alapmodellje, illetve Pacejka fél-empirikus egyenletrendszere ($B, C, D, E$ alaktényezők) a nemlineáris $F_y(\alpha), F_x(\kappa), M_z(\alpha)$ görbék pontos illesztésére.
- **LLTD / TLLTD (*Lateral Load Transfer Distribution*):** Az első tengelyre jutó elasztikus (LLTD), illetve teljes (geometriai + rugózatlan + elasztikus, TLLTD) oldalirányú terhelésátadási hányad [%]. Növelése a gumi terhelésérzékenysége miatt alulkormányozottabb, csökkentése túlkormányozottabb egyensúlyt eredményez.
- **Milliken Moment Method (MMM):** Kvázi-statikus, nemlineáris kanyarodási egyensúly-térkép a normalizált legyezési nyomaték ($C_N$) és oldalgyorsulás ($A_y$) síkján, amely egyetlen diagramon méri a *Grip*, *Balance*, *Control* és *Stability* mutatókat.
- **Motion Ratio ($MR = dz_w / dx_s$):** A függőleges kerékút és a rugó/lengéscsillapító tengelyirányú összenyomódásának aránya. A kerékmerevség $K_w = K_s / MR^2$ arányban függ tőle; berugózáskor csökkenő $MR$ progresszív (*rising rate*) karakterisztikát eredményez.
- **Roll Center (RC, 3D és Force-Based):** Az a pont a tengely függőleges keresztsíkjában, amelyben oldalirányú erőt alkalmazva a rugózott tömegre, az nem okoz dőlést. 3D-ben a két oldali erő-sík (`b_nokp` csapszeg-lecsatolással) és a tengelysík metszéspontja adja; zérus bump steer esetén a kinematikai RC (KRC) és az erőalapú RC (FBRC) egybeesik.
- **Terhelésérzékenység (*Load Sensitivity*):** A gumiabroncs alapvető nemlinearitása, amely szerint a súrlódási tényező ($\mu = F_y/F_z$) a függőleges terhelés ($F_z$) növekedésével csökken.
- **Virtuális csapszegtengely (*Imaginary Kingpin Axis*, ISA):** 5-linkes Multilink futóműben a 4 vezetőrúd által engedett pillanatnyi 3D kormányzási csavartengely, amely fizikai gömbfej nélkül, akár az agymotoron áthaladva is pozicionálható.
- **Z-bar (Heave stabilizátor):** Olyan stabilizátor-elrendezés (ellentétes oldalra néző karokkal), amely kizárólag szimmetrikus kétoldali berugózáskor (aero squat, fékezés) csavarodik meg, dőléskor viszont szabadon elfordul — lehetővé téve a heave és roll merevség szétválasztását.


<div class="chapter-break"></div>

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

![1.1. ábra](figures/fig_1_1.png)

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

![1.2. ábra](figures/fig_1_2.png)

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

![1.3. ábra](figures/fig_1_3.png)

**1.3. ábra:** Komponensenkénti hozzájárulás a jármű legyezési tehetetlenségi nyomatékához ($I_{zz}$): a négy sarki $m_{NSM}$ vs. központi hajtáslánc/akkumulátor, valamint az inboard (pushrod) vs. outboard lengéscsillapító-elhelyezés összehasonlítása (Rouelle, 2015 adatai alapján).

#### 1.2. táblázat — Tömeg-, súlypont- és inercia-paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Súlypontmagasság ($h_{CG}$)** | Nagyobb hasmagasság / könnyebb packaging (pl. magasabb akkumulátor) | Lineárisan nő $\Delta F_{z,x}$ és $\Delta F_{z,y}$ $\rightarrow$ romlik a kanyarodási és fékezési tapadás; romlik a Tilt Test tartalék | Nő a roll-erőkar ($h_{SM} - h_{RA}$) $\rightarrow$ nagyobb dőlésszög, keményebb ARB/rugó kell, nő $I_{xx,RA}$ (Steiner-tag) |
| **Sarki rugózatlan tömeg ($m_{NSM}$)** | 4WD agymotor + bolygómű beépíthetősége (hatalmas 4WD köridő-nyereség + torque vectoring) | Drasztikusan nő $I_{zz}$ ($m r^2$); romlik a 2-DOF kerék-talaj követés ($A_{RMS} \uparrow$, alacsonyabb $f_{\text{unsprung}}$); nő $\Delta F_{z,\text{NSM}}$ | Kisebb felniméret (10") és könnyű fék/agy tervezése kötelező; a lengéscsillapító high-speed csillapítását újra kell hangolni |
| **Első tömegeloszlás ($w_F$)** | Nagyobb fékezési stabilitás; alulkormányozottabb alapkarakterisztika ($K_{\text{stab}} \uparrow$) | 2WD-nél csökken a hátsó gyorsítási tapadás; 4WD-nél $w_F > 0.52$ esetén túlterhelődnek az első gumik fékezéskor | Eltolja a szükséges elasztikus LLTD-t és a lapos rugózás (*Flat Ride*) első/hátsó rugómerevség-arányát |
| **Dinamikus index ($i_Y = I_{zz}/(mab)$)** | Nagyobb csillapított egyenesfutási nyugalom nagy sebességnél | Lassabb legyezési reakcióidő szlalomban és szűk visszafordítókban | Nagyobb kormányzási/ARB tranziens csillapítási igény; nehezebb korrigálni megcsúszáskor |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Optimalization` & `KinematicTools`):**
> Az itt rögzített fő méretek ($L, T_F, T_R, h_{CG}, R_w$) közvetlen bemenetei a `KinematicTools/Full_Vehicle.m` (`Wheelbase = 1540`, `CGHeight = 273`, `WheelRadius = 203.2`) és az `Optimalization/lib/opt_default_settings.m` (`Wheelbase`, `Trackwidth`, `CGHeight`, `SprungMass`) moduloknak is. Minden további fejezet — a 2. fejezet gumiabroncs-terhelési tartományától a 9. fejezet Ackermann- és Anti-Dive-képleteiig — ezen kiindulási architektúrára épül.

---

### Hivatkozott források (1. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 1 (p. 5), Ch. 2 (pp. 6–12).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.6–1.7 (pp. 17–32).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 5, Ch. 18.
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design* (FS Symposium Győr, OptimumG) — Slides 1–6.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása* (Diplomaterv, BME Műszaki Mechanikai Tanszék) — 1. fej., 2.2.2. fej. (18. o.), 3. fej. (21–26. o.), 4. fej. (27–48. o.).
- **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásjegyzet* — 1–3. fej. (6–143. o.).
- **FRT (2026):** *Suspension Updated — Teljes Műszaki, Fizikai és Matematikai Dokumentáció* — 1–2. fej.


<div class="chapter-break"></div>

# 2. fejezet: Gumiabroncs-mechanika és gumiadat-elemzési módszertan (Alapozás)

Egy versenyautó teljesítményének fizikai felső korlátját az a négy, tenyérnyi méretű gumi–aszfalt érintkezési felület (*contact patch*) szabja meg, amelyen keresztül minden gyorsító-, fék- és kanyarodóerő átadódik az útra (Hallum, 1998, SAE 983028, p. 3; Szűcs, 2015, 2. fej., 7. o.). A futómű egyetlen feladata e négy kontaktfolt normálterhelésének ($F_z$), dőlésszögének ($\gamma$), kúszási szögének ($\alpha$), hosszirányú csúszásának ($\kappa$) és termikus állapotának optimális tartományban tartása. Ezért a futóműtervezés első tartalmi lépése **nem a lengőkar-geometria**, hanem a gumiabroncs nemlineáris erőgeneráló mechanizmusainak, terhelésérzékenységének, merevségének és a TTC-mérési adatoknak a mélyreható megértése.

---

## 2.1 A gumiabroncs mint nemlineáris erőgenerátor (Erők, nyomatékok, kúszás)

### 2.1.1 Kúszási definíciók és a kefe-modell (*Brush Model*) fizikai szemlélete

Egy gumikerék csak akkor képes vízszintes erőket ($F_x, F_y$) létrehozni, ha a futófelület gumi-elemei a talajhoz képest elasztikusan deformálódnak, majd a kontaktfolt hátsó részén mikroszkopikus csúszásba mennek át. Ezt a kinematikai eltérést két dimenziótlan kúszási mennyiség írja le (Pacejka, 2006, Ch. 2.2; Guiggiani, 2014, Ch. 2.7, pp. 26–31; Szűcs, 2015, 2.1.1. fej., 7–8. o.):

- **Oldalkúszási szög (*Slip Angle*, $\alpha$):** A kerék középsíkja és a kerékközéppont haladási sebességvektora közötti szög:
  $$\alpha = -\arctan\!\left(\frac{v_y}{v_x}\right)$$
  *(ISO-konvencióban pozitív $\alpha$ pozitív $+Y$ irányú oldalerőt $F_y > 0$ generál.)*
- **Hosszirányú csúszás (*Longitudinal Slip Ratio*, $\kappa$):** A kerék kerületi sebességének és haladási sebességének relatív különbsége:
  $$\kappa = \frac{\Omega R_{\text{eff}} - v_x}{v_x}$$
  ahol $\Omega$ a kerék forgási szögsebessége, $R_{\text{eff}}$ a hatásos gördülési sugár. Tiszta gördülésnél $\kappa = 0$, hajtáskor $\kappa > 0$, fékezéskor $\kappa < 0$ (blokkolt keréknél $\kappa = -1$).

**A kefe-modell (*Brush Model*) levezetése (Pacejka, 2006, Ch. 3.2.1, pp. 96–101):**
A kontaktfolt fizikájának megértéséhez modellezzük a futófelületet $2a_c$ hosszúságú, egymástól független, $c_{py}$ egységnyi hosszra eső oldalirányú merevségű elasztikus „sörték” sorozataként, parabolikus normál-nyomáseloszlással ($q_z(x) = \frac{3 F_z}{4 a_c}\left(1 - \frac{x^2}{a_c^2}\right)$, ahol $x \in [-a_c, +a_c]$, $+a_c$ a belépő él).

1. **Tapadási zóna (*adhesion zone*):** A belépő élen ($x = a_c$) talajra érő sörte elmozdulása zérus, majd hátrafelé haladva lineárisan elhajlik: $v_{\text{def}}(x) = (a_c - x)\tan\alpha$. A helyi nyíróerő-sűrűség $q_y(x) = c_{py}(a_c - x)\tan\alpha$.
2. **Csúszási határ (*breakaway point*, $x_t$):** A sörte addig tapad, amíg $q_y(x) \le \mu q_z(x)$. Kis kúszási szögnél a tapadási zóna dominál; a csúszás a kilépő élnél ($x = -a_c$) indul meg, és $\alpha$ növelésével a $x_t$ határpont előre vándorol. Bevezetve a dimenziótlan kúszási paramétert:
   $$\theta_y = \frac{2 c_{py} a_c^2}{3 \mu F_z}, \qquad \sigma_y = \tan\alpha$$
   teljes csúszás a $\sigma_{y,\text{sl}} = 1/\theta_y$ kritikus kúszásnál következik be.
3. **Eredő oldalerő és visszaállító nyomaték ($\vert\sigma_y\vert \le \sigma_{y,\text{sl}}$ tartományban):** A $q_y(x)$ és $x \cdot q_y(x)$ integrálása a tapadási és csúszási zónán zárt alakban adja (Pacejka, 2006, Ch. 3.2.1):
   $$F_y(\alpha) = \mu F_z \left[ 3\theta_y\sigma_y - 3(\theta_y\sigma_y)^2 + (\theta_y\sigma_y)^3 \right]$$
   $$M_z(\alpha) = -\mu F_z a_c \left[ \theta_y\sigma_y - 3(\theta_y\sigma_y)^2 + 3(\theta_y\sigma_y)^3 - (\theta_y\sigma_y)^4 \right]$$

*Kritikus fizikai következmény — a pneumatikus utánfutás ($t_p$) eltűnése:*
Mivel $M_z = -t_p F_y$, kis szögnél ($\sigma_y \to 0$) a kezdeti kanyarodási merevség $C_\alpha = \left.\frac{\partial F_y}{\partial \alpha}\right|_{\alpha=0} = 2 c_{py} a_c^2$, a kezdeti pneumatikus utánfutás pedig $t_{p,0} = \frac{a_c}{3}$. Ahogy $\alpha$ növekszik, a csúszási zóna levágja a kontaktfolt hátsó részének erőkarját: **$t_p(\alpha)$ monoton csökken, ezért $M_z$ már jóval a csúcs $F_y$ elérése előtt (versenyguminál $\alpha \approx 1\text{–}3^\circ$-nál!) eléri maximumát, majd a csúszáshatár közelében nullára esik és előjelet is válthat** (Hallum, 1998, p. 3; Szűcs, 2015, 2.1.1. fej., 9. o.). Ez adja a pilóta számára a „kormány el könnyülésének” természetes figyelmeztető jelét a tapadási határ előtt — amelyet a 9. fejezetben a mechanikai utánfutással ($t_m$) hangolunk össze!

### 2.1.2 A Magic Formula, kombinált csúszás és kerékdőlési tolóerő (*Camber Thrust*)

Valós gumiabroncsoknál a kefe-modell idealizációit (karkasz-hajlás, hőmérséklet, csúszási súrlódás visszaesése) a félempirikus **Pacejka Magic Formula** váltja ki (Pacejka, 2006, Ch. 4.3; Guiggiani, 2014, Ch. 2.10, p. 38):

$$Y(X) = D \sin\!\Big(C \arctan\!\big[B X - E\big(B X - \arctan(B X)\big)\big]\Big) + S_V, \qquad X = x + S_H$$

ahol:
- **$D$ (Peak factor):** a görbe csúcsértéke (pl. $D_y = \mu_y F_z$);
- **$C$ (Shape factor):** a görbe alakja és a csúcs utáni visszaesés meredeksége (tipikusan $C_y \approx 1.3$, $C_x \approx 1.65$);
- **$B$ (Stiffness factor):** a kezdeti meredekség a három paraméter szorzata: **$B C D = C_\alpha$** (ill. $C_\kappa$);
- **$E$ (Curvature factor):** a csúcs helyét ($\alpha_{\text{peak}}$) és a csúcs körüli görbületet finomhangolja;
- **$S_H, S_V$:** eltolások a kónikusság (*conicity*) és öv-kormányzás (*ply-steer*) modellezésére (Dixon, 1996, Ch. 2.14, p. 112).

**Kombinált csúszás (*Combined Slip*):**
Kanyarbejáraton (fékezés + kanyarodás) és kanyarkijáraton (gyorsítás + kanyarodás) egyszerre hat $\alpha$ és $\kappa$. Mivel a futófelület ugyanabból az adhéziós kapacitásból táplálkozik, a két erő a **súrlódási ellipszis** (*friction ellipse*) korlátján belül marad (Szűcs, 2015, 2.1.4. fej., 12–13. o.; Pacejka, 2006, Ch. 4.2.2):

$$\left(\frac{F_x}{F_{x,\max}(F_z)}\right)^2 + \left(\frac{F_y}{F_{y,\max}(F_z)}\right)^2 \le 1$$

Ha egy keréken $\kappa$-t növeljük (pl. erős kigyorsítás vagy fékblokkolás), az elérhető $F_y$ drasztikusan leesik — ezért kritikus 4WD FS autónál a nyomatékvektorozás és kipörgésgátlás optimális slip-ablakban tartása ($\kappa \approx 0.04\text{–}0.06$, Szűcs, 2015, 19. o.).

**Kerékdőlési tolóerő (*Camber Thrust*, $F_{y,\gamma}$) és szerkezeti függése:**
Megdöntött keréknél a futófelület kúp-szerű görbülése miatt már $\alpha = 0$-nál is oldalirányú erő ébred: $F_{y,\gamma} \approx C_\gamma \gamma$. A **karkasz szerkezete** alapvetően meghatározza a camber-érzékenységet (Dixon, 1996, Ch. 2.14, pp. 113–114):
- **Diagonál (*bias-ply*) versenygumi** (pl. sok Hoosier FS slick): magas camber-együttható ($C_\gamma / F_z \approx 0.018\text{ /}^\circ$, $C_\gamma / C_\alpha \approx 0.15$).
- **Radiál (*radial-ply*) gumi:** alacsonyabb camber-együttható ($C_\gamma / F_z \approx 0.008\text{ /}^\circ$, $C_\gamma / C_\alpha \approx 0.05$), viszont ~40%-kal nagyobb kanyarodási merevség ($C_\alpha$).

Nagy kúszási szögnél a camber-tolóerő „lecseng” (*roll-off* hatás), és míg oldalirányban az enyhén negatív dőlés ($\gamma \approx -1.5^\circ \dots -3.5^\circ$ a külső keréken) kompenzálja a karkasz oldalirányú torzulását és növeli $F_{y,\max}$-ot, **hosszirányban ($F_x$) a maximális erő mindig $\gamma \approx 0^\circ$ körül jelentkezik** (Lamers, 2008, Ch. 2.3, Fig. 2.2, p. 11; Szűcs, 2015, 2.1.3. fej., 11. o.). Ez indokolja, hogy a futómű-kinematika (9. fejezet) ne statikus extrém camberrel, hanem dinamikus roll- és steer-camber nyereséggel dolgozzon!

![2.1. ábra](figures/fig_2_1.png)

**2.1. ábra:** Kefe-modell nyírófeszültség-eloszlása a kontaktfoltban (tapadási vs. csúszási zóna), $F_y(\alpha)$ és $M_z(\alpha)$ görbék a $t_p$ eltűnésével, valamint Hoosier FS gumi súrlódási ellipszise kombinált csúszásnál.

---

## 2.2 Terhelésérzékenység (*Load Sensitivity*) — a futómű-hangolás fizikai kulcsa

### 2.2.1 A nemlineáris $\mu(F_z)$ törvény fizikai eredete

Az elemi Coulomb-súrlódással ellentétben a gumiabroncs súrlódási tényezője **nem állandó**, hanem a normálerő növekedésével monoton csökken (*load sensitivity*). Fizikai oka a gumi viszkoelasztikus érintkezési mechanikája: a növekvő fajlagos nyomásnál a valós mikroszkopikus érintkezési felület nem nő arányosan $F_z$-vel, emellett a vastagabb deformáció nagyobb belső hiszterézis- és lokális hőterhelést okoz a futófelület felületi rétegében (Dixon, 1996, Ch. 2.16, pp. 119–125; Milliken & Milliken, 1995, Ch. 2).

Dixon (1996, p. 119) hatványfüggvényes közelítése szerint:

$$\mu_y(F_z) = \mu_{y,0} \left(\frac{F_z}{F_{z,0}}\right)^{-p}, \qquad F_{y,\max}(F_z) = \mu_{y,0} F_{z,0}^p \, F_z^{1-p}$$

ahol közúti gumiknál $p \approx 0.15$, míg **puha keverékű versenyabroncsoknál $p \approx 0.20\text{–}0.25$** (tehát a versenyabroncsok *erősebben* terhelésérzékenyek!).

### 2.2.2 Tengelyszintű tapadásveszteség terhelésátadáskor — analitikus levezetés

Tekintsünk egy tengelyt, amelynek teljes függőleges terhelése állandó ($2 F_{z,0}$), és kanyarodás hatására $\Delta F_z$ oldalirányú terhelésátadás lép fel a belső és külső kerék között:

$$F_{z,\text{out}} = F_{z,0}(1 + e_V), \qquad F_{z,\text{in}} = F_{z,0}(1 - e_V), \qquad e_V = \frac{\Delta F_z}{F_{z,0}} \in [0, 1]$$

Modellezzük az egy kerék csúcs-oldalerejét a $F_{z,0}$ munkapont környezetében másodfokú (konkáv) közelítéssel (Dixon, 1996, Ch. 2.16, pp. 124–125):

$$F_y(F_z) = F_{y,0} \left[ 1 + (1 - C_V)\,\frac{F_z - F_{z,0}}{F_{z,0}} - C_V \left(\frac{F_z - F_{z,0}}{F_{z,0}}\right)^2 \right]$$

ahol $C_V > 0$ a dimenziótlan terhelésérzékenységi paraméter (tipikusan $C_V \approx 0.20\text{–}0.35$). Összeadva a külső ($+e_V$) és belső ($-e_V$) kerék oldalerejét, **a lineáris tagok pontosan kiejtik egymást**, és tisztán négyzetes tapadásveszteség marad:

$$F_{y,\text{tengely}}(\Delta F_z) = F_y(F_{z,\text{out}}) + F_y(F_{z,\text{in}}) = 2 F_{y,0} \left(1 - C_V \, e_V^2\right) = 2 F_{y,0} \left[1 - C_V \left(\frac{\Delta F_z}{F_{z,0}}\right)^2\right]$$

*Kvantitatív következmény a csapat alapmodelljére (`sd_params_io.m`):*
A csapat $m = 254.47\text{ kg}$-os 4WD autóján statikusan $F_{z,0} = 624.1\text{ N}$/kerék. $a_y = 2.0\,g$ oldalgyorsulásnál ($h_{CG} = 0.273\text{ m}$, $T = 1.20\text{ m}$) a teljes oldalirányú terhelésátadás $\Delta F_{z,y,\text{tot}} = 1135.9\text{ N}$, ami egyenletes $50/50\%$ elosztásnál $\Delta F_z = 568.0\text{ N}$/tengely ($e_V = 0.91$). Ha $C_V = 0.30$:
- $50/50\%$ TLLTD esetén: mindkét tengelyen $e_V = 0.91 \Rightarrow$ $24.8\%$ tapadásveszteség a terhelésátadás nélküli ideálishoz képest.
- Ha a TLLTD-t $60/40\%$-ra toljuk el (elöl keményebb ARB): elöl $e_{V,F} = 1.0$ (belső kerék elemelkedik!), a veszteség nő $\rightarrow$ **az első tengely hamarabb éri el tapadási határát $\Rightarrow$ alulkormányozottság (*understeer*)**; míg hátul $e_{V,R} = 0.73$, a hátsó tengely tapadása nő!

**Ez az egyetlen négyzetes összefüggés ($\Delta F_{y,\text{veszt}} \propto -\Delta F_z^2$) az egész futómű-egyensúlyozás (LLTD, ARB, rugómerevség-arány, Roll Center magasság) fizikai alapja.** Terhelésérzékenység nélkül ($C_V = 0$) a roll-merevség elosztása egyáltalán nem befolyásolná az állandósult alul-/túlkormányozottságot!

![2.2. ábra](figures/fig_2_2.png)

**2.2. ábra:** A gumiabroncs konkáv $F_{y,\max}(F_z)$ görbéje és $\mu_y(F_z)$ csökkenése; két kerék terhelésátadásának grafikus bizonyítása (húr a görbe alatt) és a $2 F_{y,0}(1 - C_V e_V^2)$ veszteséggörbe $e_V$ függvényében.

---

## 2.3 Gumiabroncs-merevség, töltőnyomás-kompromisszumok és TTC adatelemzés

### 2.3.1 Függőleges ($K_{\text{tire}}$) és oldalirányú ($K_{\text{tire,lat}}$) karkaszmerevség

A gumiabroncs egyszerre **erőgenerátor** és **sorba kötött rugóelem** a talaj és a rugózatlan tömeg között. Egy túlnyomással megtámasztott toroidális karkasz függőleges merevsége két részből áll: a karkasz/oldalfal szerkezeti merevségéből ($K_{\text{struct}}$) és a belső levegőnyomásból származó pneumatikus merevségből (Hallum, 1998, p. 5; Dixon, 1996, Ch. 2.15):

$$K_{\text{tire}}(p_{\text{infl}}) \approx K_{\text{struct}} + c_p \, p_{\text{infl}}$$

Formula Student slick gumiknál (pl. 16" Hoosier / Continental) a tipikus üzemi töltőnyomás $p_{\text{infl}} \approx 0.75\text{–}0.95\text{ bar}$ ($11\text{–}14\text{ psi}$), amelyhez $K_{\text{tire}} \approx 90\text{–}125\text{ N/mm}$ függőleges merevség tartozik (a csapat `sd_params_io.m` modelljében `K_Tire_lbs = 588 lbs/in` $= 102.98\text{ N/mm}$). Nagy sebességnél a futófelület talajra csapódó impulzusa (*tread momentum*) enyhén tovább növeli a dinamikus $K_{\text{tire}}$ értéket (Hallum, 1998, p. 6).

### 2.3.2 A csatolt töltőnyomás-kompromisszum (*Inflation Pressure Trade-off Chain*)

A töltőnyomás ($p_{\text{infl}}$) megválasztása az egyik legkomplexebb **többtartományú csatolt kompromisszum** a járműdinamikában, mert egyidejűleg avatkozik be a soros rugó–roll dinamikába, a kontaktfolt geometriájába és a gumik termikus viselkedésébe (Dixon, 1996, Ch. 2.15.7 & 2.16, pp. 117–121; Lamers, 2008, Fig. 2.5, p. 13):

1. **Soros rugó- és roll-merevségi lánc:** $p_{\text{infl}} \uparrow \Rightarrow K_{\text{tire}} \uparrow$. Mivel a gumiabroncs sorba van kötve a felfüggesztéssel mind függőlegesen ($K_r = \frac{K_w K_{\text{tire}}}{K_w + K_{\text{tire}}}$), mind dőlésben ($K_{\varphi,\text{tire}} = \frac{1}{2} K_{\text{tire}} T^2$, $K_{\varphi,\text{ax}} = \frac{K_{\varphi,\text{susp}} K_{\varphi,\text{tire}}}{K_{\varphi,\text{susp}} + K_{\varphi,\text{tire}}}$):
   - A csapat alapmodelljében ($T = 1.20\text{ m}$, $K_{\text{tire}} = 102.98\text{ N/mm}$) a két gumiabroncs eredő roll-merevsége $K_{\varphi,\text{tire}} = 1294.0\text{ Nm/}^\circ$. Ha elöl a töltőnyomást megemeljük úgy, hogy $K_{\text{tire},F}$ $+15\%$-kal nő ($118.4\text{ N/mm}$), akkor $K_{\varphi,\text{tire},F} = 1488.1\text{ Nm/}^\circ$-ra emelkedik $\Rightarrow$ **a felfüggesztés érintése nélkül is megnő az első tengely effektív roll-merevsége ($K_{\varphi,\text{ax},F} \uparrow$), eltolva a TLLTD-t előre (alulkormányozottság felé)**, miközben nő a ride frekvencia és romlik (nő) a 2-DOF $A_{RMS}$ kerékterhelés-ingadozás!
2. **Kontaktfolt és nyomáseloszlás:** Túl alacsony nyomásnál az oldalfal merevsége a futófelület két szélét (vállát) terheli túl; túl magas nyomásnál a kontaktfolt hossza lerövidül, a középső sáv kidudorodik, romlik az aszfalt-érdességhez való idomulás, és csökken a csúcs $\mu_{\max}$ (Dixon, 1996, p. 121).
3. **Kanyarodási merevség és hőháztartás:** Mérsékelt nyomásnövelés feszíti a karkaszt, növeli $C_\alpha$-t (élesebb kormányválasz, kisebb hiszterézis-deformáció $\rightarrow$ lassabb bemelegedés, alacsonyabb Endurance csúcshőmérséklet), de egy optimum fölött a kontaktfolt rövidülése miatt $C_\alpha$ és $M_z$ is visszaesik (Dixon, 1996, p. 117). Üzem közben a gumi belső nyomása tipikusan $+15\text{–}20\%$-kal megemelkedik; **száraz levegő vagy nitrogén** használata elengedhetetlen a vízgőz okozta nyomás-drift csökkentéséhez (Dixon, 1996, p. 118).

![2.3. ábra](figures/fig_2_3.png)

**2.3. ábra:** A töltőnyomás ($p_{\text{infl}}$) csatolt hatásláncának blokkdiagramja: $p_{\text{infl}} \to K_{\text{tire}} \to \{K_r, K_{\varphi,\text{ax}}, \text{LLTD}, A_{RMS}\}$ vs. $p_{\text{infl}} \to \{\text{kontaktfolt-hossz}, C_\alpha, T_{\text{gumi}}, \mu_{\max}\}$.

### 2.3.3 Gumiabroncs-tranziens: relaxációs hossz ($\sigma_\alpha$)

A kormányszög hirtelen megváltozásakor az oldalerő nem azonnal, hanem a karkasz oldalirányú feltöltődésének megfelelően, egy **$\sigma_\alpha$ relaxációs hossz** megtétele után épül fel (Pacejka, 2006, Ch. 5; Besselink, 2014, Ch. 3, p. 65):

$$\frac{\sigma_\alpha}{v_x}\,\dot{\alpha}_{\text{eff}} + \alpha_{\text{eff}} = \alpha_{\text{kin}}, \qquad \sigma_\alpha \approx \frac{C_\alpha}{K_{\text{tire,lat}}}$$

A gumi időállandója tehát $\tau_{\text{tire}} = \sigma_\alpha / v_x$. Tipikus FS gumiabroncsnál $\sigma_\alpha \approx 0.25\text{–}0.45\text{ m}$: alacsony sebességű szlalomban ($v_x = 10\text{ m/s}$) ez $\tau_{\text{tire}} \approx 25\text{–}45\text{ ms}$ fáziskésést jelent, ami közvetlenül hozzáadódik a futómű roll-késéséhez! Magasabb oldalirányú karkaszmerevség (pl. szélesebb felni: $C_\alpha \propto W_{\text{rim}}^{0.5}$, Dixon, 1996, p. 117) gyorsabb tranziens választ ad.

### 2.3.4 Szisztematikus FS gumiadat-elemzési (TTC) és kiválasztási munkafolyamat

A Formula SAE Tire Test Consortium (TTC) Calspan sík-szalagos (*flat-track*, 3M Safety-Walk felület) mérései alapján a szisztematikus gumiadat-elemzés 6 kötelező lépésből áll (Lamers, 2008, Ch. 2.3–2.5, pp. 11–18; Szűcs, 2015, 2.2. fej., 14–20. o.):

1. **Adattisztítás és kondicionálás szűrése:** A nyers Calspan fájlokból el kell különíteni a bejáratási (*break-in* / *mold sheen* lekopása) és kondicionálási meneteket; a szalag- és hőmérséklet-hiszterézist oda-vissza $\alpha$-sweep átlagolással kell kezelni (Lamers, 2008, Fig. 2.3, p. 11; Dixon, 1996, p. 111).
2. **Üzemi $F_z$ tartomány kijelölése:** A csapat $m = 254.47\text{ kg}$-os aero autójánál a releváns tartomány **$F_z \in [100, 1500\text{–}2000]\text{ N}$** (kanyarodás + $120\text{ km/h}$ aero leszorítóerő). A $2000\text{ N}$ feletti tartományt nem szabad túl nagy súllyal illeszteni!
3. **Magic Formula (MF 5.2 / 6.1) illesztés és validálás:** Külön figyelmet igényel a **camber hatása $F_x$-re** (amely FS slick gumiknál sokkal erősebb, mint személyautó-gumiknál, ezért az alapértelmezett illesztési korlátokat tágítani kell — Lamers, 2008, p. 11), valamint a **skálázási tényezők** ($\lambda_{\mu y}, \lambda_{\mu x} \approx 0.65\text{–}0.75$) alkalmazása, mivel a 3M Safety-Walk csiszolópapír tapadása jelentősen meghaladja a valós aszfaltét!
4. **Többszempontú gumiválasztás:** (i) Csúcs $F_y$ és $\mu_y$ az üzemi $F_z$-ben ($\sim 3.5\times$ súlyozással $F_x$-hez képest, lásd 1.1.2.); (ii) **$F_y(F_z)$ degresszivitás** (alacsonyabb terhelésérzékenység = kisebb átterhelődési veszteség, pl. Hoosier R25B vs. LC0, Szűcs, 2015, 19. o.); (iii) csúcs utáni görbe lapossága (pilótabarát viselkedés határon, Lamers, 2008, p. 16); (iv) kanyarodási merevség $C_\alpha$ (agilitás és kisebb kanyarodási gördülési ellenállás Efficiency-ben); (v) **felniszélesség** (7" felni kevésbé degresszív és nagyobb $C_\alpha$-jú, mint a 6" felni, Szűcs, 2015, 19–20. o.); (vi) **felniméret (10" vs. 13")** kompromisszuma (kisebb $m_{NSM}$ és $I_{zz}$ vs. nagyobb belső fék-/agymotor- és lengőkar-packaging tér, Lamers, 2008, p. 15).
5. **$K_{\text{tire}}(p_{\text{infl}})$ kinyerése:** A mért terhelt sugár ($R_l(F_z)$) meredekségéből közvetlenül kinyerhető a függőleges rugómerevség a `Suspension 2027` számára.
6. **Pályateszt-kalibrálás:** Az aszfalt hőmérsékletéhez és felületéhez igazított $\lambda_\mu$ skálázás és a meleg üzemi nyomás rögzítése.

#### 2.1. táblázat — Gumiabroncs-paraméterek érzékenységi és csatolt trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Töltőnyomás ($p_{\text{infl}}$)** | Nő $K_{\text{tire}}$ és mérsékelten $C_\alpha$ (élesebb bekormányzás); kevesebb oldalfal-munka és túlmelegedés Endurance-on | Rövidebb kontaktfolt, romló útfelület-követés, csökkenő csúcs $\mu_{\max}$ és kisebb $M_z$ visszajelzés | Nő a soros $K_{\varphi,\text{tire}}$ és $K_r$ $\rightarrow$ eltolódik a TLLTD, nő az $A_{RMS}$ (romlik a mechanikai tapadás bukkanón) |
| **Felniszélesség ($W_{\text{rim}}$, pl. 6" $\to$ 7")** | Nő $C_\alpha$ ($\propto W_{\text{rim}}^{0.5}$); kevésbé degresszív $F_y(F_z)$ görbe (kisebb terhelésátadási veszteség) | Nagyobb felnitömeg ($m_{NSM} \uparrow$, $I_{zz} \uparrow$); nehezebb csomagolás a felni-burkolóban | Kisebb gumi-oldalfal hajlás $\rightarrow$ pontosabb kinematikai camber-átvitel, gyorsabb relaxációs válasz ($\sigma_\alpha \downarrow$) |
| **Negatív kerékdőlés ($\vert\gamma\vert$)** | Nagyobb kanyarodási csúcs $F_y$ a külső keréken (kompenzálja a karkasz-torzulást) | Csökken a fékezési/gyorsítási csúcs $F_x$; egyenetlen belső váll-melegedés | Statikus camber helyett dinamikus camber-gain (FVSA) és Caster használata csökkenti a kompromisszumot |
| **Felniméret (10" $\to$ 13")** | Nagyobb belső tér féknek/agymotornak; nagyobb függőleges gömbfej-távolság $\rightarrow$ kisebb lengőkar-erők; nagyobb $C_\alpha$ | Nagyobb $m_{NSM}$ és forgó tehetetlenség ($I_w, I_{zz} \uparrow$); magasabb $h_{NSM}$ és $h_{CG}$ | Nő a rugózatlan azonnali terhelésátadás ($\propto h_{NSM} m_{NSM}$) és romlik a 2-DOF $A_{RMS}$ |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027` & `KinematicTools`):**
> A 2. fejezet közvetlen paraméter-átadása a `Suspension 2027/lib/sd_params_io.m` felé a `K_Tire_lbs` ($588\text{ lbs/in} = 102.98\text{ N/mm}$) függőleges merevség és a `h_CG_NSM` ($0.193\text{ m}$) dinamikus gördülési sugár — amelyek a `sd_core_model.m`-ben egyszerre határozzák meg a soros ride merevséget ($K_r$), a soros roll-merevséget ($K_{\varphi,\text{tire}}$), az aero gumi-squatot ($x_{\text{tire}}$) és a 2-DOF $A_{RMS}$ tapadási mutatót. A TTC-adatokból meghatározott optimális üzemi camber- és slip-angle ablak pedig a 9. fejezetben az `Optimalization` modul camber- és Ackermann-célgörbéit definiálja!

---

### Hivatkozott források (2. fejezet)
- **Besselink, I. J. M. (2014):** *Vehicle Dynamics 4L150* (TU/e Lecture Notes) — Ch. 3–6 (pp. 65–183).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 2.12–2.17 (pp. 106–128).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Springer — Ch. 2 (pp. 7–44).
- **Hallum, C. (1998):** *Understanding Race Tires* (SAE Technical Paper 983028), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 3–14.
- **Lamers, W.-J. (2008):** *Development and analysis of a multi-link suspension for racing applications* (MSc Thesis, TU/e, DCT 2008.077) — Ch. 2.3–2.5 (pp. 11–18).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 2.
- **Pacejka, H. B. (2006):** *Tyre and Vehicle Dynamics* (2nd ed.), Butterworth-Heinemann — Ch. 2.2, Ch. 3.2 (pp. 93–118), Ch. 4.2–4.3 (pp. 157–190), Ch. 5.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása* (Diplomaterv, BME) — 2. fej. (7–20. o.).


<div class="chapter-break"></div>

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

![3.1. ábra](figures/fig_3_1.png)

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

![3.2. ábra](figures/fig_3_2.png)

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

![3.3. ábra](figures/fig_3_3.png)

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
> A 3.1–3.2. alfejezet összes egyenlete közvetlenül a `Suspension 2027/lib/sd_core_model.m` (`model_mech` és `roll_state`) fizikai magjában fut: a nemlineáris `fzero` egyensúlykereső megoldja a véges $K_{\text{ch}}$ torziós egyensúlyt, kiszámítja a merev (`MN`), a rugalmas (`MD`) és a teljes (`TLTD`) elosztást, valamint a `GEO_SHARE` arányt. A csapat célablaka (`sd_params_io.m`): `TLTD_RANGE = [48, 55] %`, `MN_RANGE = [45, 60] %`, `PHI_RANGE_DEG = [0.60, 1.20] deg`.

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


<div class="chapter-break"></div>

# 4. fejezet: Aerodinamika – futómű kölcsönhatás

Az 1–3. fejezetekben felépítettük a jármű mechanikai alapmodelljét: a gumiabroncs nemlineáris erőgenerálását, a terhelésérzékenységet ($\mu(F_z)$ csökkenése) és a csatolt roll–pitch–yaw terhelésátadást. Egy modern, teljes aerodinamikai csomaggal (első és hátsó szárny, oldalsó elemek, talajhatású padlólemez és diffúzor) felszerelt Formula Student versenyautón azonban a futómű feladata már nem pusztán a kerekek úton tartása: **a futóműnek stabil aerodinamikai platformot (*aerodynamic platform*) kell biztosítania**, amely a teljes sebességtartományban, fékezéskor, kanyarodáskor és útegyenetlenségeken is az optimális hasmagasság- és bólintásiszög-ablakban tartja a karosszériát.

Az aerodinamika és a futómű kapcsolata **kétirányú (zárt visszacsatolású) fizikai rendszer**: a sebességgel négyzetesen növekvő leszorítóerő összenyomja a rugókat és a gumiabroncsokat (*aero squat*), ami megváltoztatja az első és hátsó hasmagasságot ($h_{\text{ride},F}, h_{\text{ride},R}$), a bólintási szöget (*rake*) és a dinamikus Roll Center magasságot ($h_{RC,\text{dyn}}$); ez a helyzetváltozás viszont közvetlenül visszahat magára a leszorítóerőre ($C_L A$) és a nyomásközéppontra ($\text{CoP}$). Ebben a fejezetben első elvekből levezetjük ezt a csatolást, bemutatjuk a talajhatású aero-térképek fizikáját, és megadjuk a heave–roll szétválasztás (*decoupling*) kvantitatív mérnöki indoklását.

---

## 4.1 Aerodinamikai térképek, hasmagasság- és rake-érzékenység

### 4.1.1 Leszorítóerő, légellenállás és nyomásközéppont ($\text{CoP}$)

**Fizikai szemlélet:** A jármű körül áramló levegő a karosszéria és a szárnyprofilok felületén nyomás- és nyírófeszültség-eloszlást hoz létre. Mivel versenyautóknál a nyomáserők dominálnak a felületi súrlódással szemben (Dixon, 1996, Ch. 3.6, p. 165), az eredő aerodinamikai erők arányosak a levegő dinamikus nyomásával ($q_{\text{dyn}} = \frac{1}{2}\rho v^2$) és a jármű karakterisztikus felületével. A gumiabroncsok tapadási köre (*friction circle*) a normálerő növelésével arányosan tágul anélkül, hogy a jármű tehetetlen tömege ($m$) nőne — Katz (1995, Ch. 5, Fig. 5-6, p. 151) szemléletesen mutatja, hogy amikor a leszorítóerő eléri a jármű saját súlyát ($F_{z,\text{aero}} = m g$), az elérhető kanyarodási és fékezési gyorsulás (a terhelésérzékenység korrekciójától eltekintve) közel megduplázódik!

**Matematikai levezetés:** Állandó levegősűrűség ($\rho$), szélcsendes közeg ($v_{\text{rel}} = v$) és kis Mach-szám ($Ma < 0.14$, azaz $v < 48\text{ m/s}$, ahol a Prandtl-féle összenyomhatósági korrekció $<1\%$; Dixon, 1996, Ch. 3.4, p. 156) feltételezésével az eredő aerodinamikai leszorítóerő ($F_{z,\text{aero}} > 0$ lefelé, a kerékterhelést növelő előjellel) és a légellenállási erő ($F_{x,\text{drag}}$):

$$F_{z,\text{aero}} = \frac{1}{2}\rho v^2\, C_L A, \qquad F_{x,\text{drag}} = \frac{1}{2}\rho v^2\, C_D A$$

ahol $C_L A$ [$\text{m}^2$] a leszorítóerő-felület szorzat (*downforce area*, a szakirodalomban $-C_z A$ jelöléssel is szerepel), $C_D A$ [$\text{m}^2$] pedig a légellenállás-felület szorzat (*drag area*). A $C_L A$ szorzat használata azért előnyös a külön $C_L$ és $A$ megadással szemben, mert különböző szárnybeállításoknál a homlokfelület ($A$) is változik, így a $C_L A$ közvetlenül, referenciaterület-torzítás nélkül hasonlítható össze (Dixon, 1996, Ch. 3.4, p. 155).

A járműdinamikai elemzésben a teljes leszorítóerő és az $Y$-tengely körüli aerodinamikai bólintónyomaték ($M_{y,\text{aero}}$) helyett célszerű közvetlenül az **első és hátsó tengelyre jutó effektív leszorítóerő-komponensekkel** dolgozni (Dixon, 1996, Ch. 3.5, pp. 160–161; OptimumG, *OptimumDynamics Documentation*, p. 28). Ha a légellenállási erő ($F_{x,\text{drag}}$) támadáspontja a talajtól $h_{\text{drag}}$ magasságban van, az $F_{x,\text{drag}} h_{\text{drag}}$ hátrabillentő (orr-emelő) nyomatékot kelt, amely csökkenti az első és növeli a hátsó tengely normálterhelését. Ezt is beleszámítva az effektív tengelyszintű leszorítóerők:

$$F_{z,\text{aero},F} = \text{CoP} \cdot F_{z,\text{aero}} - \frac{h_{\text{drag}}}{L}\, F_{x,\text{drag}}, \qquad F_{z,\text{aero},R} = (1 - \text{CoP}) \cdot F_{z,\text{aero}} + \frac{h_{\text{drag}}}{L}\, F_{x,\text{drag}}$$

ahol $\text{CoP} \in [0, 1]$ (vagy százalékban $0\text{–}100\%$) az aerodinamikai **nyomásközéppont (*Center of Pressure*)** első tengelyre eső hányada:

$$\text{CoP} = \frac{x_{\text{CoP,R}}}{L} = \frac{F_{z,\text{aero},F,\text{tiszta}}}{F_{z,\text{aero}}}$$

*(Megjegyzés: ha a szélcsatorna- vagy CFD-kiértékelés az erőket a talaj síkjában definiált tengelyrendszerre redukálja, ahogyan azt Dixon, 1996, p. 160 és az OptimumDynamics FRD módja is ajánlja, a légellenállás bólintó hatása már automatikusan beépül az effektív $\text{CoP}_{\text{eff}}$ értékbe, így egyszerűen $F_{z,\text{aero},F} = \text{CoP}_{\text{eff}}\, F_{z,\text{aero}}$.)*

**Sebességfüggő egyensúlyeltolódás (*Aero Balance vs. Mechanical Balance*):** Mi történik a jármű alul- vagy túlkormányozottságával a sebesség növekedésével? A 3.3.1. alfejezetből ismert, hogy egy tengely oldalerő-kapacitása közel arányos a normálterhelésével (a terhelésérzékenység figyelembevételével szublineárisan növekvő). Az első tengely teljes dinamikus normálterhelési hányada egyenes vagy állandósult kanyarodás közben:

$$w_{F,\text{eff}}(v) = \frac{m g\, w_F + \text{CoP} \cdot \frac{1}{2}\rho v^2 C_L A}{m g + \frac{1}{2}\rho v^2 C_L A}$$

Vizsgáljuk meg $w_{F,\text{eff}}(v)$ sebesség szerinti deriváltját:

$$\frac{d w_{F,\text{eff}}}{d v} = \frac{m g\, \rho v\, C_L A}{\left(m g + \frac{1}{2}\rho v^2 C_L A\right)^2} \cdot (\text{CoP} - w_F)$$

Ebből az egyszerű, de alapvető egyenletből közvetlen tervezési törvény adódik (Adams, 1993, Ch. 14, p. 105):
- Ha **$\text{CoP} > w_F$** (a nyomásközéppont a súlypont *előtt* van): növekvő sebességnél az első tengely terhelési hányada nő $\rightarrow$ az autó a sebességgel egyre **túlkormányozottabbá** válik (veszélyes nagysebességű kanyarokban!).
- Ha **$\text{CoP} < w_F$** (a nyomásközéppont a súlypont *mögött* van): növekvő sebességnél a hátsó tengely kap arányosan több tapadást $\rightarrow$ az autó nagy sebességnél egyre **alulkormányozottabb (stabilabb)** lesz.
- Ha **$\text{CoP} \approx w_F$** (vagy enyhén mögötte, pl. $\text{CoP} = w_F - 1\text{–}3\%$): a kanyarodási egyensúly a teljes Formula Student sebességtartományban ($35\text{–}110\text{ km/h}$) konzisztens marad, és a pilóta bizalommal támadhatja a gyors sikánokat és szlalomokat.

*Fontos finomítás (nyomásközéppont vs. aerodinamikai középpont):* Dixon (1996, Ch. 3.5, pp. 162–163) felhívja a figyelmet arra, hogy állandósult egyensúlynál a teljes erő támadáspontja ($\text{CoP}$) határozza meg a trim-állapotot, míg a dinamikus stabilitást (pl. oldalszél-lökés vagy hirtelen bólintás esetén) az **erőnövekmény támadáspontja** (az aerodinamikai középpont, *aerodynamic center*, $\partial M / \partial F$) szabja meg. Ha bólintáskor az első szárny jóval gyorsabban veszít vagy nyer leszorítóerőt, mint a hátsó, akkor a $\text{CoP}$ hirtelen előre- vagy hátraugrik — ezt írják le az aero-térképek.

---

### 4.1.2 Talajhatás (*Ground Effect*) és aero-térképek: $C_L A(h_F, h_R)$ és $\text{CoP}(h_F, h_R)$

**Fizikai szemlélet:** Formula Student autóknál a szabályzati méretkorlátok miatt a leszorítóerő jelentős részét ($35\text{–}55\%$) a talajhoz rendkívül közel ($h_{\text{ride}} \approx 20\text{–}35\text{ mm}$) dolgozó **első szárny** és a **padlólemez–diffúzor (Venturi-csatorna)** állítja elő. A talaj és az alváz közötti keskeny résben az áramlás felgyorsul, így a Bernoulli-egyenlet értelmében erős szívóhatás (negatív nyomástényező, $C_p < 0$) alakul ki. A hátsó diffúzor feladata e nagy sebességű, alacsony nyomású áramlás fokozatos lassítása és nyomás-visszanyerése (*pressure recovery*) a környezeti légnyomásra anélkül, hogy az áramlás leválna a diffúzor faláról (Katz, 1995, Ch. 6, pp. 202–205).

Katz (1995, Ch. 6, Figs. 6-32, 6-37 és 6-38, pp. 202–205) három alapvető kísérleti megfigyelése közvetlenül meghatározza a futóműtervezési követelményeket:
1. **Extrém hasmagasság-érzékenység:** A padlólemez alatti szívócsúcs ($C_p$) meredeken függ a talajréstől: Katz (1995, Fig. 6-32, p. 202) szélcsatorna-adatain a rés $h = 7\text{ mm}$-ről $h = 60\text{ mm}$-re növelése közel negyedére ejti a szívónyomás-csúcsot ($C_p \approx -1.4 \to -0.35$).
2. **Örvénystabilizálás és kritikus *stall*-határ:** A padlólemez oldaléleinél beáramló levegő koncentrált hosszirányú örvényeket (*side vortices*) hoz létre, amelyek energiát közölnek a határréteggel és segítenek a diffúzorban tartani az áramlást (Katz, 1995, p. 203). Ha azonban a hasmagasság egy kritikus $h_{\text{stall}}$ küszöb alá csökken (jellemzően $h_{\text{ride}} < 10\text{–}15\text{ mm}$ FS-ben), a viszkózus határrétegek összeérnek a padlólemez és a mozgó aszfalt között, az áramlás megfojtódik (*choking*) vagy hirtelen leválik (*diffuser / front-wing stall*), ami drámai és nemlineáris leszorítóerő-összeomláshoz vezet!
3. **Elemek csatolása (szárny–diffúzor szinergia):** A hátsó szárny alatti alacsony nyomású zóna „szívja” a diffúzor kilépő keresztmetszetét, megnövelve az alváz alatti tömegáramot és szívóhatást (Katz, 1995, Fig. 6-38, p. 205); ugyanakkor a központi vagy rosszul elhelyezett elemek örvénynyoma (*wake*) leárnyékolhatja a hátsó szárnyat (Katz, 1995, Fig. 6-63, p. 225).

**Aero-térképek matematikai reprezentációja:** Mivel az aerodinamikai tényezők erősen nemlineáris függvényei az első és hátsó dinamikus hasmagasságnak ($h_F, h_R$), korszerű járműdinamikai szimulációban (pl. OptimumG, *OptimumDynamics Documentation*, pp. 29–30) állandó skalárok helyett **kétváltozós aero-térképekkel (*aero maps*)** dolgozunk:

$$C_L A = f_L(h_F, h_R), \qquad C_D A = f_D(h_F, h_R), \qquad \text{CoP} = f_{\text{CoP}}(h_F, h_R)$$

(Teljes 3D-s elemzésben a dőlésszög $\varphi$, az áramlási legyezési szög $\beta_{\text{aero}}$ és a kormányzott kerékszög $\delta$ is kiegészítő dimenzióként jelenik meg; Dixon, 1996, p. 170.) Egy adott $(h_{F0}, h_{R0})$ munkapont környezetében a kis platform-elmozdulások ($\Delta h_F, \Delta h_R$) hatása elsőrendű Taylor-sorfejtéssel (érzékenységi deriváltakkal) jellemezhető:

$$\Delta (C_L A) \approx \frac{\partial (C_L A)}{\partial h_F}\,\Delta h_F + \frac{\partial (C_L A)}{\partial h_R}\,\Delta h_R, \qquad \Delta \text{CoP} \approx \frac{\partial \text{CoP}}{\partial h_F}\,\Delta h_F + \frac{\partial \text{CoP}}{\partial h_R}\,\Delta h_R$$

A futóműtervező számára e parciális deriváltak két kulcsfontosságú szabadságfokra bonthatók át: az átlagos hasmagasságra (**heave**, $\bar{h} = \frac{h_F + h_R}{2}$) és a tengelyek közötti hasmagasság-különbségre (**rake**, $\Delta h_{\text{rake}} = h_R - h_F$, ill. bólintási szög $\theta_{\text{rake}} \approx \frac{h_R - h_F}{L}$).

![4.1. ábra](figures/fig_4_1.png)

**4.1. ábra:** Tipikus Formula Student aerodinamikai térkép ($C_L A$ és $\text{CoP}$ szintvonalas felület a $h_F$–$h_R$ síkon), bejelölve a statikus beállítási pontot ($30/30\text{ mm}$), a nagysebességű egyenesbeli lesüllyedési pályát (*aero squat trajectory*), a fékezési bólintási pályát és az alacsony hasmagasságú áramlásleválási (*stall / bottoming*, $h < 10\text{ mm}$) tiltott zónát.

---

### 4.1.3 Bólintási szög (*Rake*), roll-érzékenység és $\text{CoP}$-vándorlás

**Fizikai szemlélet — a *Rake* hatása:** Pozitív *rake* esetén az autó orra alacsonyabban, a hátulja magasabban áll ($h_R > h_F$, azaz az ISO-koordinátarendszerben pozitív statikus $\theta > 0$ bólintási szög). Miért alkalmaznak a versenyautó-tervezők (köztük Adrian Newey a Williams FW18 és a Red Bull F1 autók sorozatán; Newey, 2017, Ch. 49 & Ch. 65) tudatosan pozitív rake-et?
1. **Első szárny talajhatása:** A kisebb $h_F$ közelebb viszi az első szárny főprofilját az aszfalthoz, növelve az első leszorítóerőt.
2. **Diffúzor-térfogat növelése:** A megemelt hátsó hasmagasság ($h_R$) megnöveli a padlólemez és a diffúzor effektív expanziós arányát (az egész padlólemez enyhe diffúzorként működik).
3. **A *CG-magasság vs. leszorítóerő* kompromisszum:** Newey (2017, Ch. 49) rámutat, hogy a magas rake-nek komoly mechanikai ára van: mivel az orr-hasmagasság a felülés (*bottoming*) miatt nem csökkenthető tovább, a hátsó rész megemelése **megemeli a jármű súlypontmagasságát ($h_{CG}$)**, növelve a mechanikai terhelésátadást! Newey csapata valós pályateszten a bukókeretre szerelt ólomsúlyokkal mérte ki a $h_{CG}$-érzékenységet, és igazolta, hogy nagy leszorítóerejű pályákon a plusz aerodinamikai leszorítóerő köridő-nyeresége felülmúlja a megemelkedett $h_{CG}$ veszteségét — ugyanakkor a szűk, alacsonyabb átlagsebességű Formula Student pályákon (különösen Skidpadon) ez a mérleg sokkal szorosabb, ezért FS-ben jellemzően mérsékelt statikus rake ($0\text{–}6\text{ mm}$, azaz $0\text{–}0.22^\circ$) az optimális!

**Dinamikus $\text{CoP}$-vándorlás fékezéskor (*pitch sensitivity*):** Fékezéskor ($a_x < 0$) a hosszirányú terhelésátadás ($\Delta F_{z,x} = m |a_x| h_{CG} / L$) összenyomja az első és kirugóztatja a hátsó felfüggesztést ($\Delta h_F < 0, \Delta h_R > 0$), megnövelve a dinamikus rake-et:

$$\Delta\theta_{\text{fék}} = \frac{m |a_x| h_{CG}}{L}\left(\frac{1 - \text{AD}}{K_{\text{heave},F}\, L} + \frac{1 - \text{AL}}{K_{\text{heave},R}\, L}\right) + \frac{m |a_x| h_{CG}}{2 L^2}\left(\frac{1}{K_{\text{tire},F}} + \frac{1}{K_{\text{tire},R}}\right)$$

ahol $\text{AD}$ az első Anti-Dive, $\text{AL}$ pedig a hátsó Anti-Lift hányad (lásd 9.3.4. alfejezet). Ennek két veszélyes következménye lehet kanyarbejáraton:
- **Mérsékelt fékezési bólintás:** az első szárny közelebb kerül a talajhoz $\rightarrow$ a $\text{CoP}$ előrevándorol ($\Delta\text{CoP} > 0$), ami a hosszirányú mechanikai tehermentesüléssel együtt fokozza a kanyarbejárati túlkormányozottságot (*entry oversteer*).
- **Extrém fékezési bólintás ($h_F < h_{\text{stall}}$):** az első szárny áramlása leválik (*front wing stall*) vagy a splitter leér az aszfaltra $\rightarrow$ a $\text{CoP}$ hirtelen **hátraugrik**, a pilóta elveszíti az első tapadást (*entry understeer* / első kerék blokkolás), miközben a hátsó diffúzor megemelkedése miatt a hátsó leszorítóerő is csökkenhet!

**Dőlés (*Roll*) és áramlási legyezés (*Yaw*) hatása:** Bár közúti autóknál a kis dőlésszög aerodinamikai hatása elhanyagolható (Dixon, 1996, Ch. 3.4, p. 159), egy széles, talajközeli padlólemezzel és $1.2\text{–}1.5\text{ m}$ fesztávú első szárnnyal felszerelt FS versenyautónál $\varphi = 1.5^\circ$ vázdőlés a $b_{\text{wing}}/2 = 0.70\text{ m}$-es szárnyvégnél már $\Delta z_{\text{tip}} = 700 \cdot \sin(1.5^\circ) = \mathbf{18.3\text{ mm}}$ magasságeltérést okoz a külső és belső oldal között! Ez a külső szárnyvég leéréséhez, a padlólemez belső élének „kinyílásához” (nyomásvesztés a diffúzorban) és aszimmetrikus leszorítóerő-veszteséghez vezet. Ezért szabja meg a csapat `sd_params_io.m` modellje a szigorú **`PHI_RANGE_DEG = [0.60, 1.20] deg`** dőlési célablakot $2.0\,g$-nél ($\Delta z_{\text{tip}} \le 14.7\text{ mm}$).

![4.2. ábra](figures/fig_4_2.png)

**4.2. ábra:** Sebességfüggő mechanikai vs. aerodinamikai egyensúlyeltolódás ($w_{F,\text{eff}}(v)$ görbék $\text{CoP} < w_F$, $\text{CoP} = w_F$ és $\text{CoP} > w_F$ esetekre) és a $1.5^\circ$-os vázdőlés okozta szárnyvég-süllyedés geometriai ábrája.

### 4.1.4 Esettanulmány: A csapat 2026-os 4D CFD aero-térképének futómű-kiértékelése

A fenti elméleti jelenségek közvetlenül és számszerűen megfigyelhetők a csapat saját 2026-os 4D CFD aero-térképében (`4D_aero_values_2026.xlsx`; $\sim 39\text{ millió}$ poly-hexcore cella, $k\text{–}\omega$ SST turbulenciamodell, $\rho = 1.1841\text{ kg/m}^3$, $L = 1540\text{ mm}$, $m = 246\text{ kg}$, $h_{\text{static}} = 33\text{ mm}$):

1. **Komponens-megoszlás ($v = 12.5\text{ m/s}$, $\varphi = 0^\circ$):** A teljes $490.7\text{ N}$ leszorítóerőből az első szárny **$178.9\text{ N}$-t ($36.5\%$)**, a hátsó szárny **$162.7\text{ N}$-t ($33.2\%$)**, az oldalsó diffúzor + padlólemez + oldalszárny együttesen **$107.8\text{ N}$-t ($22.0\%$)** ad — vagyis a leszorítóerő közel **$60\%$-a** talajhatásra érzékeny alsó/első elemekről származik!
2. **Valós hasmagasság-küszöb és áramlásleválás (*Stall*):** A sebesség növekedésével a $33\text{ mm}$-ről induló hasmagasság csökkenésével $C_L A$ először javul ($5.0\text{ m/s}$-nél $4.76\text{ m}^2 \rightarrow 12.5\text{ m/s}$-nél $5.42\text{ m}^2 \rightarrow 15.0\text{ m/s}$-nél csúcs: **$5.45\text{ m}^2$** $h_F/h_R = 23.7/26.9\text{ mm}$-nél). Azonban $v = 21.8 \to 24.0\text{ m/s}$ ($78.5 \to 86.4\text{ km/h}$) között, ahogy az első dinamikus hasmagasság $13.64\text{ mm}$-ről **$12.35\text{ mm}$-re** süllyed, **$C_L A$ hirtelen $5.41\text{ m}^2$-ről $4.80\text{ m}^2$-re ($-11.3\%$) zuhan**, miközben a $\text{CoP}$ előreugrik $53.23\% \to \mathbf{54.33\%}$-ra! A korábbi $150\text{ lbs/in}$ ($MR_F = 1.262$) első rugóval $v \ge 28.5\text{ m/s}$ ($102.6\text{ km/h}$) felett az orr teljesen felül. Ez kísérletileg igazolja a csapat `H_MIN_MM = 10–13 mm` alsó hasmagasság-korlátjának fizikai szükségességét!
3. **Roll-érzékenység ($\varphi = 0^\circ \to 1.1^\circ$, $v = 12.5\text{ m/s}$):** Bár az össz-$C_L A$ alig változik ($5.30 \to 5.34\text{ m}^2$), a dőlés hatására a hátsó szárny leszorítóereje csökken ($162.7 \to 154.5\text{ N}$), míg az első szárnyé és az oldalsó diffúzoré nő — emiatt a **$\text{CoP}$ $+2.6\%$-ponttal előrevándorol ($50.51\% \to 53.11\%$)**, a keresztirányú nyomásközéppont ($Y_{\text{CoP}}$) pedig **$29.5\text{ mm}$-rel** ($4.85\%$) eltolódik a berugózott oldal felé!
4. **Legyezési szög (*Yaw*) és ívmeneti görbület hatása:** $\beta_{\text{aero}} = 0^\circ \to 15^\circ$ tartományban $C_L A$ $5.32\text{ m}^2$-ről $4.24\text{ m}^2$-re ($-20.4\%$) csökken. Skidpadon ($R = 9.125\text{ m}$) $C_L A = 5.18\text{ m}^2$ ($-4.4\%$ az egyeneshez képest), és a $\text{CoP}$ $53.34\%$-ról **$55.17\%$-ra** ($R = 25\text{ m}$-nél $59.48\%$-ra!) tolódik előre — ezért kulcsfontosságú a vázdőlés szigorú korlátozása (`PHI_RANGE_DEG = [0.60, 1.20] deg`) és a mechanikai TLLTD összehangolása a kanyarodási $\text{CoP}$-vel.

#### 4.1. táblázat — Aerodinamikai platform-paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Statikus hasmagasság csökkentése ($h_{\text{static}} \downarrow$)** | Nagyobb talajhatású $C_L A$ az első szárnyon és diffúzoron (Katz, 1995, Fig. 6-32) | Drasztikusan nő a felülés (*bottoming*) és az aero-stall kockázata bukkanón/fékezéskor | Keményebb heave-merevséget ($K_{\text{heave}}$) és szigorúbb $H_{\min}$ tartalékot követel meg |
| **Statikus rake ($h_R - h_F > 0$)** | Hatékonyabb első szárny és nagyobb effektív diffúzor-expanzió; élesebb nagysebességű orr | Megemeli a súlypontmagasságot ($h_{CG} \uparrow$, Newey, 2017); fékezéskor nagyobb a hátsó diffúzor-érzékenység | A magasabb $h_{CG}$ növeli a mechanikai terhelésátadást lassú kanyarokban (Skidpad!) |
| **Aerodinamikai $\text{CoP}$ előretolása ($\text{CoP} > w_F$)** | Erősebb nagysebességű bekormányzás (élesebb orr gyors sikánokban) | Sebességgel növekvő túlkormányozottsági hajlam ($d w_{F,\text{eff}}/dv > 0$) | Kompenzáláshoz magasabb mechanikai TLLTD vagy nagyobb hátsó toe-in szükséges |
| **Teljes $C_L A$ növelése** | Magasabb kanyarsebesség és fékezési lassulás ($a_{\max} \uparrow$, Katz, 1995, Fig. 5-6) | Nagyobb légellenállás ($C_D A \uparrow$) és négyzetesen növekvő aero squat ($\Delta h_{\text{aero}} \propto C_L A$) | Növeli a gumiabroncs-összenyomódást ($x_{\text{tire}}$) és a minimálisan szükséges rugó/Z-bar merevséget |

---

## 4.2 Aero squat (felfüggesztés + gumiabroncs süllyedés) és platformkontroll

### 4.2.1 Teljes aerodinamikai süllyedés és dinamikus RC/CG csatolás

**Fizikai szemlélet:** Nagy sebességnél a leszorítóerő a karosszériát (rugózott tömeget) lefelé nyomja a rugókon keresztül, a teljes tengelyerő pedig a két gumiabroncson át jut a talajra. Mivel a felfüggesztés és a gumiabroncs **sorba kötött rugórendszert** alkot, a karosszéria talajtól mért tényleges hasmagasság-csökkenése — az **aero squat ($\Delta h_{\text{aero}}$)** — két fizikai komponens összege: a felfüggesztés berugózásából ($x_{\text{susp}}$) és a két gumiabroncs függőleges összenyomódásából ($x_{\text{tire}}$) áll (FRT Technical Documentation, 2026, Ch. 3.4, Eq. 3.7, p. 13).

**Matematikai levezetés:** Állandó (lineáris) tengelyszintű heave-merevség ($K_{\text{heave},i} = 2 K_{w,i} + K_{\text{Z-bar},i}/MR_{\text{Z-bar},i}^2$) és lineáris gumiabroncs-merevség ($K_{\text{tire},i}$) esetén az $i \in \{F, R\}$ tengelyen ébredő $F_{z,\text{aero},i}(v)$ leszorítóerő hatására:

$$x_{\text{susp},i}(v) = \frac{F_{z,\text{aero},i}(v)}{K_{\text{heave},i}}, \qquad x_{\text{tire},i}(v) = \frac{F_{z,\text{aero},i}(v)}{2\, K_{\text{tire},i}}$$

$$\Delta h_{\text{aero},i}(v) = x_{\text{susp},i}(v) + x_{\text{tire},i}(v) = F_{z,\text{aero},i}(v)\left(\frac{1}{K_{\text{heave},i}} + \frac{1}{2\, K_{\text{tire},i}}\right) = \frac{F_{z,\text{aero},i}(v)}{K_{\text{ride,ax},i}}$$

Progresszív vagy nemlineáris áttételi görbe ($MR(z_w)$, $MR_{\text{Z-bar}}(z_w)$) esetén a felfüggesztési komponens nem egyszerű osztás, hanem az integrált tengelyerő inverze (ahogyan a csapat `sd_core_model.m` kódjának `aero_defl` függvénye számolja):

$$F_{z,\text{aero},i}(v) = \int_{0}^{x_{\text{susp},i}} \left(\frac{2 K_{s,i}}{MR_i(z)^2} + \frac{K_{\text{Z-bar},i}}{MR_{\text{Z-bar},i}(z)^2}\right) dz$$

A dinamikus hasmagasság $v$ sebességnél egyenes menetben:

$$h_{\text{ride},i}(v) = h_{\text{static},i} - \Delta h_{\text{aero},i}(v) \ge H_{\min}$$

**Csatolás a jacking-hatással és a dinamikus Roll Centerrel:** Kanyarodáskor ($a_y > 0$, $v = v_{\text{corner}}$) két ellentétes függőleges hatás szuperponálódik: az aero squat lefelé húzza a vázat ($-x_{\text{susp}}, -x_{\text{tire}}$), míg a talaj feletti Roll Center miatti jacking-erő ($F_{\text{jack},i} = m_{SM}\, w_{i}\, a_y\, \frac{h_{RC,\text{dyn},i}}{T_i/2}$) felfelé emeli a felfüggesztést ($\Delta h_{\text{jack},i} = F_{\text{jack},i}/K_{\text{heave},i}$; fontos, hogy a szimmetrikus kerékterhelés-átadás miatt a jacking *nem* változtatja a tengely átlagos gumi-összenyomódását!). Mivel a váz és a futómű elmozdulása megváltoztatja a lengőkarok szögét, a dinamikus Roll Center magassága is elmozdul a $k_{RC,i} = \partial h_{RC,i} / \partial h_{\text{chassis}}$ kinematikai érzékenységgel:

$$h_{RC,\text{dyn},i} = h_{RC,i} + k_{RC,i}\left(\Delta h_{\text{jack},i} - x_{\text{susp},i}\right) - x_{\text{tire},i}$$

*(Figyeljük meg a finom fizikai különbséget: a felfüggesztés berugózása $k_{RC,i} \approx 1.05$ szorzóval mozdítja el az RC-t a lengőkarok elfordulása miatt, míg a gumiabroncs összenyomódása $x_{\text{tire},i}$ merevtestként, pontosan $1.0$-szeres aránnyal viszi közelebb a talajhoz az egész tengelyt és vele az RC-t!)* A dinamikus rugózott súlypontmagasság-változás:

$$\Delta z_{CG} = \left[w_F \Delta h_{\text{jack},F} + (1 - w_F)\Delta h_{\text{jack},R}\right] - \left[w_F (x_{\text{susp},F} + x_{\text{tire},F}) + (1 - w_F)(x_{\text{susp},R} + x_{\text{tire},R})\right]$$

Mivel $h_{RC,\text{dyn},i}$ függ $\Delta h_{\text{jack},i}$-től és viszont, az egyenletrendszert gyorsan konvergáló (jellemzően 6 lépéses) fixpont-iterációval oldjuk meg (FRT Technical Documentation, 2026, Ch. 3.5, Eq. 3.8, p. 14).

---

**Számpélda a csapat alapmodelljére (`sd_params_io.m`, $MR_0 = 1.00$, Z-bar nélkül):**
- **Paraméterek:** $\rho = 1.2\text{ kg/m}^3$, $C_L A = 5.0\text{ m}^2$, $\text{CoP} = 50\%$, $m = 254.47\text{ kg}$ ($m g = 2496.4\text{ N}$), $L = 1.54\text{ m}$, $h_{\text{static},F} = h_{\text{static},R} = 30.0\text{ mm}$, $H_{\min} = 10.0\text{ mm}$.
- **Merevségek:** $K_{s,F} = 200\text{ lbs/in} = 35.03\text{ N/mm} \Rightarrow K_{\text{heave},F} = 70.05\text{ N/mm}$; $K_{s,R} = 225\text{ lbs/in} = 39.40\text{ N/mm} \Rightarrow K_{\text{heave},R} = 78.81\text{ N/mm}$; $K_{\text{tire}} = 588\text{ lbs/in} = 102.98\text{ N/mm} \Rightarrow 2 K_{\text{tire}} = 205.95\text{ N/mm}$.

1. **Kanyarsebességen ($v_{\text{corner}} = 45\text{ km/h} = 12.50\text{ m/s}$):**
   - $F_{z,\text{aero}} = 0.5 \cdot 1.2 \cdot 12.50^2 \cdot 5.0 = \mathbf{468.8\text{ N}}$ (a jármű súlyának $18.8\%$-a; tengelyenként $234.4\text{ N}$).
   - Elöl: $x_{\text{susp},F} = 234.4 / 70.05 = 3.35\text{ mm}$, $x_{\text{tire},F} = 234.4 / 205.95 = 1.14\text{ mm} \Rightarrow \Delta h_{\text{aero},F} = \mathbf{4.49\text{ mm}}$ ($h_{\text{ride},F} = 25.51\text{ mm}$).
   - Hátul: $x_{\text{susp},R} = 234.4 / 78.81 = 2.97\text{ mm}$, $x_{\text{tire},R} = 1.14\text{ mm} \Rightarrow \Delta h_{\text{aero},R} = \mathbf{4.11\text{ mm}}$ ($h_{\text{ride},R} = 25.89\text{ mm}$).
   - Indukált dinamikus rake: $+0.38\text{ mm}$ ($\approx +0.014^\circ$, elhanyagolható eltolódás).

2. **Végsebességen ($v_{\max} = 120\text{ km/h} = 33.33\text{ m/s}$):**
   - $F_{z,\text{aero}} = 0.5 \cdot 1.2 \cdot 33.33^2 \cdot 5.0 = \mathbf{3333.3\text{ N}}$ (a jármű saját súlyának **$133.5\%$-a**; tengelyenként $1666.7\text{ N}$!).
   - **Gumiabroncs squat önmagában:** $x_{\text{tire},F} = x_{\text{tire},R} = 1666.7 / 205.95 = \mathbf{8.09\text{ mm}}$!
   - **Felfüggesztés squat (Z-bar nélkül):** $x_{\text{susp},F} = 1666.7 / 70.05 = \mathbf{23.79\text{ mm}}$, $x_{\text{susp},R} = 1666.7 / 78.81 = \mathbf{21.15\text{ mm}}$.
   - **Teljes aero squat:** $\Delta h_{\text{aero},F} = 23.79 + 8.09 = \mathbf{31.88\text{ mm}} > 30.0\text{ mm}$ $\Rightarrow$ **AZ ELSŐ PADLÓLEMEZ LEÉR AZ ASZFALTRA ($h_{\text{ride},F} < 0$, *bottoming* + diffúzor *stall*)!** Hátul $\Delta h_{\text{aero},R} = 29.24\text{ mm}$ ($h_{\text{ride},R} = 0.76\text{ mm} \ll H_{\min} = 10\text{ mm}$).

*Kritikus mérnöki tanulság:* A fenti számpélda látványosan igazolja, miért végzetes hiba a gumiabroncs-squat ($x_{\text{tire}}$) elhanyagolása (FRT Technical Documentation, 2026, S3 audit pont, p. 13): $120\text{ km/h}$-nál a gumiabroncsok önmagukban **$8.1\text{ mm}$-t** vesznek el a $30\text{ mm}$-es statikus hasmagasságból — vagyis a rendelkezésre álló $20\text{ mm}$-es hasznos süllyedési tartomány ($h_{\text{static}} - H_{\min}$) több mint **$40\%$-át** pusztán a gumi rugalmassága felemészti! Ráadásul $x_{\text{tire}}$ a rugókkal **nem csökkenthető**, kizárólag a gumiabroncs töltőnyomásának ($p_{\text{infl}}$, lásd 2.3.2. alfejezet) növelésével vagy magasabb statikus hasmagassággal kezelhető.

![4.3. ábra](figures/fig_4_3.png)

**4.3. ábra:** Az aero squat ($\Delta h_{\text{aero}}$) és a dinamikus hasmagasság ($h_{\text{ride}}$) alakulása $0\text{–}120\text{ km/h}$ között a csapat alapmodelljére: külön jelölve a felfüggesztés ($x_{\text{susp}}$) és a gumiabroncs ($x_{\text{tire}}$) hozzájárulását, valamint a $H_{\min} = 10\text{ mm}$-es biztonsági határt Z-bar nélkül vs. Z-barral.

---

### 4.2.2 Miért nem elég kemény főrugókkal megoldani a platformkontrollt?

A fenti $v_{\max} = 120\text{ km/h}$-s felülés láttán kézenfekvőnek tűnhet a megoldás: *„egyszerűen duplázzuk meg a főrugók merevségét!”* Nézzük meg kvantitatívan, miért vezet ez súlyos zsákutcába egy hagyományos 2-rugós futóművön:

Ahhoz, hogy $v_{\max} = 120\text{ km/h}$-nál az első tengely tartsa a $H_{\min} = 10.0\text{ mm}$-es minimális hasmagasságot ($h_{\text{static},F} = 30.0\text{ mm}$, $x_{\text{tire},F} = 8.09\text{ mm}$ mellett), a felfüggesztés süllyedése legfeljebb $x_{\text{susp},F} \le 30.0 - 10.0 - 8.09 = 11.91\text{ mm}$ lehet. Ehhez a szükséges első heave-merevség:

$$K_{\text{heave},F,\text{req}} = \frac{1666.7\text{ N}}{11.91\text{ mm}} = \mathbf{139.9\text{ N/mm}} \quad \Longrightarrow \quad K_{w,F} = 70.0\text{ N/mm} \; (\approx 400\text{ lbs/in}\text{ @ }MR=1.0)$$

Ennek **három egyidejű, romboló mellékhatása** van:
1. **Ride-frekvencia elszállása és telítődése:** Az első sarki rugózott tömegre ($m_{1F} = 53.17\text{ kg}$) a soros ride-merevség $K_{r,F} = \frac{70.0 \cdot 103.0}{70.0 + 103.0} = 41.68\text{ N/mm}$-re ugrik, amivel a ride sajátfrekvencia $f_{r,F} = \mathbf{3.53\text{ Hz}}$-ről **$\mathbf{4.46\text{ Hz}}$-re** emelkedik — túllépve a csapat `F_RIDE_RANGE_F = [3.3, 4.3] Hz` határát! Ráadásul $K_w$ egyre közelebb kerül $K_{\text{tire}}$-hez, így a rugózási mozgás egyre nagyobb részét a csillapítatlan gumiabroncs karkasza veszi át (lásd 5.1.3. alfejezet).
2. **Mechanikai tapadás ($A_{RMS}$) romlása egyenetlen aszfalton:** A túl kemény sarki kerékmerevség ($K_w$) bukkanón és kerékvetőn felnagyítja a függőleges kerékterhelés-ingadozást ($A_{RMS} \uparrow$), ami a 2.2. alfejezetben bizonyított terhelésérzékenység miatt közvetlenül csökkenti az átlagos tapadást a lassú, $35\text{–}55\text{ km/h}$-s kanyarokban (ahol az aero még alig dolgozik: $45\text{ km/h}$-nál $F_{z,\text{aero}}$ csupán $18.8\%$-a a járműsúlynak!).
3. **Roll-merevség és TLLTD kényszercsatolása:** A főrugók kétszeresére keményítése megduplázza a rugókból származó roll-merevséget ($\frac{1}{2} K_w T^2$) is, csökkentve a stabilizátor (ARB) finomhangolási tartományát és rontva az egykerekes bukkanó-elnyelést (warp merevség).

### 4.2.3 A Heave és Roll merevség szétválasztásának (*Decoupling*) motivációja

A mechanikai tapadás és az aerodinamikai platformkontroll alapkonfliktusa csak akkor oldható fel tisztán, ha a két függőleges szabadságfokot — a **szimmetrikus berugózást (*heave / pitch*)** és az **antiszimmetrikus dőlést (*roll*)** — egymástól függetlenül tudjuk hangolni:

- **2-rugós + ARB architektúra (szimmetrikusnál lágy, dőlésnél kemény):** Akkor ideális, ha az aero-terhelés kicsi (aero nélküli FS autó), mert a főrugókat puhán tarthatjuk a mechanikai tapadáshoz, a roll-merevséget pedig az ARB adja. Nagy leszorítóerőnél ($C_L A \ge 3.5\text{–}5.0\text{ m}^2$) azonban az ARB *nem* segít az aero squat ellen, mert szimmetrikus terheléskor szabadon elfordul!
- **3-rugós (Heave rugó / Z-bar) vagy teljesen szétválasztott (*decoupled*) architektúra:** Egy olyan harmadik elem (Z-bar vagy központi heave-rugó, részletes kinematikája a 6.3. és 7.1.3. alfejezetekben) beépítése, amely **kizárólag szimmetrikus heave/pitch mozgáskor** fejt ki $K_{\text{heave,stab}}$ merevséget, tiszta dőléskor viszont nulla ellenállást mutat. A fenti számpéldában egy $K_{\text{Z-bar},F} = 70.0\text{ N/mm}$-es első heave-elem beépítésével a főrugó maradhat $200\text{ lbs/in}$ ($35.0\text{ N/mm}$), így kanyarodáskor a roll-merevség és az ARB-hangolhatóság változatlan marad, miközben $120\text{ km/h}$-nál a hasmagasság biztonságosan tartja a $H_{\min} = 10.0\text{ mm}$-t!
- **Progresszív $MR(z_w)$ mint kiegészítő eszköz:** Ha a csomagolási tér vagy tömeglimit nem engedi meg a 3. elemet, enyhén progresszív rugó-áttétel ($dMR/dz_w < 0$, azaz berugózáskor növekvő $K_w(z)$) mérsékelheti a nagysebességű süllyedést úgy, hogy kis kerékútnál puha marad — de ekkor számolni kell a kerékúttal változó csillapítási tényezővel ($\zeta(z)$, lásd 6.2.2. alfejezet).

![4.4. ábra](figures/fig_4_4.png)

**4.4. ábra:** Mechanikai tapadás ($A_{RMS}$) vs. aerodinamikai platformstabilitás ($\Delta h_{\text{aero}}$ $120\text{ km/h}$-nál) Pareto-kompromisszum görbe: 2-rugós hagyományos vs. 3-rugós (Z-bar / decoupled) rendszer eltolódása az optimális irányba.

#### 4.2. táblázat — Platformkontroll és heave-merevség trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Tengelyszintű heave-merevség ($K_{\text{heave}}$ főrugóval)** | Kisebb aero squat ($\Delta h_{\text{aero}} \downarrow$), stabilabb $\text{CoP}$, kisebb fékezési pitch | Romlik az $A_{RMS}$ (kerékterhelés-ingadozás nő), nő a ride frekvencia ($f_r \uparrow$), csökken a lassú kanyarodási tapadás | Együtt növeli a roll-merevséget ($K_{\varphi,\text{susp}} \uparrow$), beszűkítve az ARB-hangolhatóságot |
| **Dedikált heave-elem (Z-bar / 3. rugó, $K_{\text{Z-bar}}$)** | Aero squat és fékezési pitch kontrollálása a roll-merevség megváltoztatása nélkül | Plusz tömeg, csomagolási helyigény, több csukló/súrlódás (*stiction*) | Szimmetrikus bukkanón és egykerekes kerékvetőn is növeli a függőleges kerékmerevséget! |
| **Gumiabroncs töltőnyomás ($p_{\text{infl}} \uparrow \Rightarrow K_{\text{tire}} \uparrow$)** | Csökkenti az elkerülhetetlen gumiabroncs aero squat-ot ($x_{\text{tire}} \downarrow$) | Kisebb kontaktfolt, alacsonyabb csúcstapadás ($\mu_{\max} \downarrow$), romló $A_{RMS}$ | Növeli a soros roll-merevséget ($K_{\varphi,\text{tire}} \uparrow$) és a ride frekvenciát (lásd 2.3.2. alfejezet) |
| **Progresszív $MR(z_w)$ ($dMR/dz_w < 0$)** | Kis $v$-nél puha rugózás, nagy $v$-nél felkeményedés a felülés ellen | Berugózáskor változó $\zeta(z)$ csillapítási tényező és nemlineáris roll-merevség | Kanyarodáskor a külső (berugózott) kerék keményebb lesz a belsőnél (aszimmetria) |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> A 4.2. alfejezet teljes aero-platform modellje közvetlenül a `Suspension 2027/lib/sd_core_model.m` (`model_mech`) és (`aero_defl`, `L250-L255`) függvényekben valósul meg: a rendszer nemlineáris `cumtrapz` + `pchip` integrálással számítja a rugó+Z-bar süllyedést ($x_{\text{susp}}$), hozzáadja a gumiabroncs-squatot ($x_{\text{tire}} = F_{z,\text{aero}} / (2 K_{\text{tire}})$), majd 6 lépéses fixpont-iterációval frissíti a dinamikus Roll Center ($h_{RC,\text{dyn}}$) és súlypont ($h_{SM}$) magasságot. A `sd_params_io.m` hárompilléres (`Pro3Pillar`) célfüggvényében az **Aero Platform pillér $50\%$-os súllyal** (`W_AERO_PLAT = 0.50`, `AERO_DROP_REF_MM = 15 mm`, `RAKE_REF_MM = 3.0 mm`, `H_MIN_MM = 10 mm`) egyensúlyozza a mechanikai tapadás (`W_GRIP_ARMS = 0.30`) és a tranziens válasz (`W_TRANS_RESP = 0.20`) pilléreit. A `STAB_SETUP` paraméterrel (`roll-roll`, `roll-heave`, `heave-roll`, `heave-heave`) közvetlenül összehasonlítható a hagyományos 2-rugós és a Z-bar-ral kiegészített architektúra.

---

### Hivatkozott források (4. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 14: Aerodynamic Downforce (pp. 98–105).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 3: Aerodynamics (pp. 145–180).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.4–3.5 (pp. 13–14).
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Bentley Publishers — Ch. 5 (p. 151) & Ch. 6: Underbody Channels & Race Car Wings (pp. 202–205, 225).
- **Newey, A. (2017):** *How to Build a Car*, HarperCollins — Ch. 49 (High-rake philosophy & CG height trade-off) & Ch. 65 (Front wing ground clearance & aeroelastics).
- **OptimumG (2015):** *OptimumDynamics — Computational Vehicle Dynamics Help File*, Vehicle Design: Aerodynamics & Aerodynamics Map (pp. 28–30).


<div class="chapter-break"></div>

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

![5.1. ábra](figures/fig_5_1.png)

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

![5.2. ábra](figures/fig_5_2.png)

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

![5.3. ábra](figures/fig_5_3.png)

**5.3. ábra:** A `Suspension 2027` hárompilléres (`Pro3Pillar`) optimalizálási kompromisszum-tere: $A_{RMS}$ (mechanikai tapadás) vs. $\Delta h_{\text{aero}}$ (aero platform) vs. $\varphi(2g)$ és szlalom fáziskésés $\phi_{\text{lag}}$ a `roll-roll`, `heave-roll` és `heave-heave` konfigurációkra.

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> Az 5.1–5.2. alfejezet teljes soros merevségi lánca a `Suspension 2027/lib/sd_core_model.m` (`roll_state` és `model_mech`) modulban fut: a ride frekvenciát a soros gumiabronccsal számolt $K_{\text{ride,ax}}$-ből (`M.fF`, `M.fR`), a roll egyensúlyt pedig a soros $K_{\varphi,\text{ax}} = \frac{K_{\varphi,\text{susp}} K_{\varphi,\text{tire}}}{K_{\varphi,\text{susp}} + K_{\varphi,\text{tire}}}$ tengelymerevségekből számítja. A `Suspension 2027/lib/sd_run_optim.m` háromlépcsős Pro SQP optimalizálója automatikusan végigvizsgálja a diszkrét rugólistát (`SPRING_LIST_F/R = 150..400 lbs/in`) és mind a 9 stabilizátor-módot (`STAB_MODES_F/R = 0, 1, 2` — nincs / roll ARB / heave Z-bar), miközben a hárompilléres célfüggvényben (`W_AERO_PLAT = 0.50`, `W_GRIP_ARMS = 0.30`, `W_TRANS_RESP = 0.20`) megtalálja a globális optimumot.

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


<div class="chapter-break"></div>

# 6. fejezet: Rugózási rendszerek és működtetési architektúrák (*Actuation*)

Az 5. fejezetben meghatároztuk, milyen kerék-, heave- és roll-merevségekre ($K_w, K_{\text{heave}}, K_{\varphi,\text{susp}}$) van szüksége egy aerodinamikai csomaggal ellátott Formula Student versenyautónak. A következő mérnöki lépés ezen célmerevségek **fizikai megvalósítása**: hogyan juttatjuk el a kerék függőleges mozgását a rugó- és lengéscsillapító-egységekhez (*coilover*), hogyan formáljuk a himbakarral (*rocker*) a nemlineáris áttételi görbét ($MR(z_w)$), és milyen rugóarchitektúrát (2-rugós, 3-rugós vagy teljesen szétválasztott heave–roll rendszert) választunk.

Ebben a fejezetben első elvekből hasonlítjuk össze a közvetlen (*direct-acting*), a nyomórudas (*pushrod*) és a húzórudas (*pullrod*) működtetési elrendezéseket, levezetjük a változó áttételű himbakar pontos kerékmerevségét és 3D kinematikáját (Rodrigues-forgatás), majd felírjuk a 2-rugós és a szétválasztott 3-rugós rendszerek heave–roll–warp merevségi mátrixát.

---

## 6.1 Működtetési elrendezések: Közvetlen, Pushrod és Pullrod

### 6.1.1 Közvetlen (*Direct-Acting*) vs. himbakaros (*Inboard Rocker*) elrendezés

**Fizikai szemlélet:** A legegyszerűbb elrendezésben a rugóstag (*coilover*) közvetlenül az alsó vagy felső lengőkar és a váz között helyezkedik el (*outboard / direct-acting*). Amint azonban megjelentek a talajhatású versenyautók, a tervezők áttértek a vázon belüli (*inboard*), nyomó- vagy húzórúddal és himbakarral működtetett elrendezésre (Dixon, 1996, Ch. 4.9, p. 207). Ennek négy alapvető fizikai oka van:
1. **Aerodinamikai légellenállás és áramlástisztaság:** Egy vaskos, kiálló csavarrugó és lengéscsillapító a széláramban jelentős lokális légellenállást és turbulens örvénynyomot (*wake*) kelt közvetlenül az oldaldobozok (hűtőbeömlők) és a padlólemez belépőéle előtt. Egy vékony, áramvonalas (csepp-profilú vagy kis átmérőjű) pushrod/pullrod ennek töredékét zavarja.
2. **Rugózatlan tömeg ($m_{NSM}$) és $I_{zz}$ csökkentése:** Közvetlen elrendezésnél a rugóstag tömegének jelentős hányada a lengőkarral együtt mozog (növelve $m_{NSM}$-et és az $A_{RMS}$-t), ráadásul a jármű sarkaiban, a súlyponttól távol helyezkedik el (növelve a legyezési tehetetlenségi nyomatékot, $I_{zz}$). A vázon belüli elrendezés a rugóstagot a váz középvonala közelébe és a rugózott tömegre helyezi át.
3. **Szabad $MR(z_w)$ görbeformálás:** Közvetlen rugóstagnál a *Motion Ratio* görbe alakját szigorúan korlátozza a lengőkar és a vázbekötés geometriája (gyakran kedvezőtlenül degresszív vagy túl nagy $MR$, ami hosszú, nagy átmérőjű rugót igényel). Himbakarral az $MR_0$ alapérték és a progresszivitás ($dMR/dz_w$) szabadon optimalizálható.
4. **Szerkezeti és 3-rugós integráció:** Az ARB és a heave-elem (Z-bar / 3. rugó) közvetlenül a himbakarra köthető, elkerülve a lengőkarok hajlítóterhelését (OptimumG, 2015, p. 28).

---

### 6.1.2 Pushrod (nyomórúd) vs. Pullrod (húzórúd) — teljes körű összehasonlítás

**Fizikai szemlélet és erőfelbontás:** A pushrod az alsó gömbfej/lengőkar közeléből felfelé-befelé fut a váz tetején lévő himbakarra, így berugózáskor (*bump*) **nyomásra** terhelődik. A pullrod a felső gömbfej/lengőkar közeléből lefelé-befelé fut a váz alján elhelyezett himbakarra, így berugózáskor **húzásra** terhelődik.

Ha a rúd a vízszintessel $\beta_{\text{rod}}$ szöget zár be (és elölnézetben a rúd a kerékerő síkjában fekszik, $L_{\text{att}} / L_{\text{arm}}$ bekötési kararánnyal), akkor a kerékközéppontban ható függőleges $F_w$ erőből a rúdban ébredő tengelyirányú erő:

$$F_{\text{rod}} = \frac{F_w}{\left(\dfrac{L_{\text{att}}}{L_{\text{arm}}}\right)\sin\beta_{\text{rod}}}$$

Pushrod esetén a nyomott rúd méretezését a **kihajlási stabilitás** (kétoldalt csuklós gömbfejes rúd Euler-kihajlási határereje) szabja meg:

$$P_{\text{cr}} = \frac{\pi^2\, E\, I}{L_{\text{rod}}^2}, \qquad I = \frac{\pi}{64}\left(d_o^4 - d_i^4\right)$$

Pullrod esetén a berugózási főterhelés **tiszta húzás**, így a rúd vékonyabb, kisebb átmérőjű (akár tömör titán/acél rúd vagy vékony karbon/acél cső) lehet — azonban kirugózáskor (*rebound*) vagy negatív terheléskor kis nyomóerőre ilyenkor is ellenőrizni kell! Ugyanakkor a pullrod vázbekötése alul van, ami az alacsony monocoque/csőváz-padló miatt sokszor **laposabb belépési szöget** ($\beta_{\text{pull}} \approx 22\text{–}32^\circ$) kényszerít ki a pushrod tipikus $\beta_{\text{push}} \approx 40\text{–}50^\circ$-ával szemben — ez pedig drasztikusan megnöveli a rúderőt ($1/\sin\beta_{\text{rod}}$)!

**Számpélda a csapat alapmodelljére (`sd_params_io.m`, $m = 254.47\text{ kg}$):**
- Statikus sarki terhelés: $F_{z,\text{stat}} = \frac{1}{4} m g = \mathbf{624.1\text{ N}}$. Méretezési $3.0\,g$-s bukkanó-terhelés: $F_{w,3g} = \mathbf{1872.3\text{ N}}$ (feltételezve $L_{\text{att}}/L_{\text{arm}} = 1.0$, közvetlen upright-bekötést).
- **Pushrod ($\beta_{\text{push}} = 45^\circ$):** $F_{\text{rod}} = 1872.3 / \sin 45^\circ = \mathbf{2647.8\text{ N}}$ nyomás. Egy $\varnothing 12 \times 1.0\text{ mm}$-es 4130 CrMo acélcső ($E = 205\text{ GPa}$, $L_{\text{rod}} = 400\text{ mm}$, $I = 527.0\text{ mm}^4$) Euler-kihajlási ereje $P_{\text{cr}} = \mathbf{6664.2\text{ N}}$ ($\text{SF} = 2.52$ — biztonságos).
- **Pullrod ($\beta_{\text{pull}} = 28^\circ$):** $F_{\text{rod}} = 1872.3 / \sin 28^\circ = \mathbf{3988.0\text{ N}}$ húzás — **$1.51\times$ nagyobb erő** a rúd gömbfejein, a himbakar csapágyán és a vázbekötésen!

#### 6.1. táblázat — Közvetlen, Pushrod és Pullrod működtetési elrendezések teljes összehasonlítása (FS)

| Szempont | Közvetlen (*Direct-Acting*) | Pushrod (nyomórúd) | Pullrod (húzórúd) |
|---|---|---|---|
| **Fő igénybevétel (bump)** | Rugóstag nyomás + lengőkar hajlítás | Rúd **nyomás** (Euler-kihajlás méretez!) | Rúd **húzás** (kisebb csőátmérő, nincs kihajlás bumpban) |
| **Tipikus belépési szög ($\beta_{\text{rod}}$)** | $45\text{–}65^\circ$ | $40\text{–}52^\circ$ (kedvező, kisebb rúderő) | $22\text{–}35^\circ$ (laposabb $\Rightarrow 1.3\text{–}1.6\times$ nagyobb erő!) |
| **Súlypontmagasság ($h_{CG}$)** | Közepes (rugóstag kint és ferdén) | Magasabb (rocker + rugóstag a váz tetején) | **Legalacsonyabb** (rocker + rugóstag a padlólemezen) |
| **Aerodinamikai tisztaság** | **Legrosszabb** (vaskos rugó a széláramban) | Jó (vékony rúd, tiszta alsó padló-belépő) | **Legjobb** (vékonyabb rúd, tiszta felső orr-áramlás) |
| **Rugózatlan tömeg ($m_{NSM}$) és $I_{zz}$** | Legnagyobb | Alacsony (inboard tömegkoncentráció) | Alacsony (inboard tömegkoncentráció) |
| **Szerelhetőség és pályahangolás** | Kiváló (kívülről szabadon hozzáférhető) | **Kiváló** (orrkúp levételével felülről minden állítható) | **Nehézkes** (pedálbox/padlólemez/hajtáslánc alatt, nehezebb klikk-/rugócsere) |
| **Váz-csomagolás (elöl / hátul)** | Egyszerű, olcsó; nincs rocker | Elöl kiváló (pedálbox fölött szabad); hátul kiváló (motor/akkupakk fölött) | Elöl ütközhet a pedálboxszal/lábhellyel; hátul ütközhet a diffúzorral/féltengellyel! |
| **Komplexitás, tömeg, *stiction*** | **Legalacsonyabb** (legkevesebb csukló) | Közepes (rocker csapágyak + 2 gömbfej) | Közepes–magas (nagyobb csapágyterhelés a lapos szög miatt) |

*Gyakorlati Formula Student ajánlás:* Karbon monocoque orr-részű, elöl szűk pedálboxú és hátul nagy diffúzorú FS autókon a **pushrod** (elöl és hátul egyaránt) általában a legkisebb szerkezeti tömeget, a legkisebb gömbfej-/csapágyterhelést és a leggyorsabb pályahangolhatóságot adja; a **pullrod** akkor előnyös (pl. elöl alacsony orrú monocoque-nál vagy hátul, ha a diffúzor fölött szabad az alsó vázsíkon a hely), ha $\beta_{\text{pull}} \ge 30^\circ$ tartható és a szerelhetőségi ablak megoldott.

---

### 6.1.3 Upright vs. lengőkar bekötési pontja

**Fizikai szemlélet:** Hová kössük a pushrod/pullrod külső gömbfejét?
- **Közvetlen upright (vagy külső gömbfej) bekötés:** A függőleges kerékerő közvetlenül a rúdon keresztül távozik a himbakarra; a lengőkarok tisztán csak húzott-nyomott kétcsuklós rudakként dolgoznak (nulla hajlítónyomaték!). Ez adja a legkisebb lengőkar-tömeget és a legnagyobb elasztokinematikai merevséget. Hátránya a kormányzott első tengelyen, hogy a rúd kismértékű kormányzási *jacking*-et vagy áttétel-változást okozhat, ha a bekötés távol van a királycsapszeg-tengelytől.
- **Lengőkarra (A-arm csőre) történő bekötés:** Ha a bekötés $L_{\text{arm}} - L_{\text{att}}$ távolsággal beljebb van a külső gömbfejtől, a lengőkar csöveiben $M_{\text{hajl}} = F_w (L_{\text{arm}} - L_{\text{att}})$ **hajlítónyomaték** ébred, ami jelentősen vastagabb csőfalat igényel és növeli a lokális rugalmasságot! Az OptimumG Formula Student esettanulmánya (OptimumG, 2015, pp. 28, 35) hangsúlyozza: ha lengőkarra kötünk, a bekötés legyen a lehető legközelebb a külső gömbfejhez, és a külső gömbfej, a pushrod/pullrod, a himbakar és a lengéscsillapító feküdjön **közös erőátviteli síkban** a csavaró és hajlító mellékterhelések minimalizálására.

![6.1. ábra](figures/fig_6_1.png)

**6.1. ábra:** Közvetlen, Pushrod ($\beta = 45^\circ$) és Pullrod ($\beta = 28^\circ$) erőfelbontási séma, valamint a rúderő ($F_{\text{rod}} / F_w = 1/\sin\beta_{\text{rod}}$) és Euler-kihajlási biztonsági tényező függése a belépési szögtől.

---

## 6.2 Himbakar (*Rocker*) tervezés és Motion Ratio ($MR$) görbeformálás

### 6.2.1 A *Motion Ratio* definíciója és a geometriai progresszivitási tag

**Konvenció-tisztázás (kritikus hibaforrás!):** A szakirodalomban két egymással reciprok definíció él egymás mellett:
- **Csapatunk (`Suspension Updated`), OptimumKinematics / OptimumDynamics konvenció:**
  $$MR(z_w) = \frac{d z_w}{d x_s} \qquad \left(MR > 1 \;\Longleftrightarrow\; \text{a kerék nagyobbat mozdul, mint a rugó}\right)$$
- **Milliken & Milliken (1995, Ch. 16.3, pp. 595–596) és Dixon (1996, p. 207) *Installation Ratio* ($\text{IR}$) konvenciója:**
  $$\text{IR}(z_w) = \frac{d x_s}{d z_w} = \frac{1}{MR(z_w)}$$

**Pontos kerékmerevség levezetése változó $MR(z_w)$ esetén:** A virtuális munka elvéből súrlódásmentes himbakarnál a kerékközéppontban ható függőleges erő $F_w(z_w) = \frac{F_s(z_w)}{MR(z_w)}$, ahol $F_s(z_w)$ a csavarrugó aktuális (előfeszítést is tartalmazó!) tengelyirányú ereje. Deriválva $z_w$ szerint a szorzat- és láncszabállyal (Milliken & Milliken, 1995, Ch. 16.3, p. 596):

$$K_w(z_w) = \frac{d F_w}{d z_w} = \frac{1}{MR(z_w)}\,\underbrace{\frac{d F_s}{d x_s}}_{K_s}\,\underbrace{\frac{d x_s}{d z_w}}_{\frac{1}{MR(z_w)}} - F_s(z_w)\,\frac{MR'(z_w)}{MR(z_w)^2}$$

$$\boxed{K_w(z_w) = \underbrace{\frac{K_s}{MR(z_w)^2}}_{\text{rugó-tag}} \;-\; \underbrace{F_s(z_w)\,\frac{d MR / d z_w}{MR(z_w)^2}}_{\text{geometriai progresszivitási tag}}}$$

*(Ha a deriváltat a rugó elmozdulása, $x_s$ szerint írjuk fel, akkor $\frac{dMR}{dz_w} = \frac{1}{MR}\frac{dMR}{dx_s}$, amivel a második tag $-F_s \frac{dMR/dx_s}{MR^3}$ alakot ölt.)*

**Miért kritikus a geometriai tag?** Milliken & Milliken (1995, Table 16.2, p. 597) rámutat, hogy különösen lágyabb/közepes rugóknál a geometriai tag a teljes kerékmerevség jelentős hányadát adhatja!
- **Számpélda a csapat alapmodelljére (`sd_params_io.m`):** $K_s = 200\text{ lbs/in} = 35.03\text{ N/mm}$, $MR_0 = 1.15$, progresszív lejtés $MR'(0) = -0.006\text{ mm}^{-1}$ (berugózáskor csökkenő $MR$), statikus rugóerő $F_{s0} = F_{z,\text{stat}} \cdot MR_0 = 624.1 \cdot 1.15 = 717.7\text{ N}$:
  - Rugó-tag: $K_{w,\text{spring}} = \frac{35.03}{1.15^2} = \mathbf{26.48\text{ N/mm}}$
  - Geometriai tag: $K_{w,\text{geom}} = -717.7 \cdot \frac{-0.006}{1.15^2} = \mathbf{+3.26\text{ N/mm}}$ (**$+12.3\%$** többletmerevség már statikus helyzetben, $3g$-s berugózásnál pedig $+9.8\text{ N/mm}$!).

---

### 6.2.2 Lineáris, progresszív (*Rising Rate*) és degresszív (*Falling Rate*) $MR(z_w)$ görbék

A himbakar bemeneti (pushrod) és kimeneti (damper) karjainak kezdeti szögbeállításával háromféle karakterisztika alakítható ki:
1. **Lineáris ($MR'(z_w) \approx 0$):** Állandó $K_w$ és állandó csillapítási tényező ($\zeta$) a teljes rugóúton. Kiszámítható, szimmetrikus roll-viselkedés; a csapat `sd_params_io.m` alapbeállításában is a közel lineáris vagy enyhén progresszív tartomány (`MR_M1_RANGE = [-0.015, +0.015] 1/mm`) a kiindulás.
2. **Progresszív / *Rising Rate* ($MR'(z_w) < 0$, berugózáskor csökkenő $MR$):** Berugózáskor $K_w(z_w)$ és a kerékszintű csillapítás $c_w(z_w) = c_d / MR(z_w)^2$ is növekszik (Dixon, 1996, p. 207). Előnye, hogy kis útegyenetlenségeken puha, nagy aerodinamikai leszorítóerőnél viszont felkeményedik a felülés ellen. **Rejtett hátránya:** a relatív csillapítási tényező $\zeta(z_w) = \frac{c_d / MR^2}{2\sqrt{(K_s/MR^2) m_1}} = \frac{c_d}{2\sqrt{K_s m_1}} \cdot \frac{1}{MR(z_w)}$ szintén változik ($1/MR$-rel nő berugózáskor!), tehát extrém progresszivitásnál a lengéscsillapító nem tud minden kerékúton optimális $A_{RMS}$-t tartani; emellett kanyarodáskor a külső kerék keményebb lesz a belsőnél.
3. **Degresszív / *Falling Rate* ($MR'(z_w) > 0$, berugózáskor növekvő $MR$):** Általában **kerülendő**, mert nagy terhelésnél és felülés közelében lágyul a futómű (hacsak nem speciális, nagy előfeszítésű aero-platformhoz hangolják).

---

### 6.2.3 Himbakar-geometria, csapágyterhelés, löketintegrál és 3D Rodrigues-forgatás

**Lengéscsillapító-löketigény ($\Delta L_d$):** A rugóstag fizikai löketének (`DAMPER_STROKE_MM = 55 mm` a csapat modelljében) biztonságosan le kell fednie a teljes kerékutat (`TRAVEL_TOTAL_MM = 52 mm`, $-25\dots+27\text{ mm}$):

$$\Delta L_d = \int_{z_{\min}}^{z_{\max}} \frac{dz_w}{MR(z_w)} \le L_{\text{stroke,max}}$$

A csapat alapmodelljére ($z \in [-25, +27]\text{ mm}$): lineáris $MR = 1.15$-nél $\Delta L_d = \mathbf{45.22\text{ mm}}$, progresszív $MR(z) = 1.15 - 0.006 z$-nél $\Delta L_d = \mathbf{45.74\text{ mm}}$ — mindkettő kényelmes ($\sim 9\text{ mm}$) tartalékkal teljesíti az $55\text{ mm}$-es löketkorlátot.

**Csapágyterhelés (*Rocker Pivot Load*):** A himbakar csapágyának a pushrod, a rugóstag és a rá kötött ARB droplink erővektorainak negatív vektoriális összegét kell felvennie:

$$\mathbf{F}_{\text{pivot}} = -\left(\mathbf{F}_{\text{rod}} + \mathbf{F}_{\text{damper}} + \mathbf{F}_{\text{ARB}}\right)$$

Fontos tervezési szabály: ha a pushrod és a damper erővektorai közel $180^\circ$-os (ellentétes) szöget zárnak be egymással (egyenes „libikóka” elrendezés), akkor $\mathbf{F}_{\text{rod}}$ és $\mathbf{F}_{\text{damper}}$ iránya azonos a csapágy felé $\Rightarrow$ **dupla csapágyterhelés** ($|\mathbf{F}_{\text{pivot}}| \approx F_{\text{rod}} + F_{\text{damper}}$)! Ezzel szemben egy $60\text{–}90^\circ$-os bezárt szögű (L-alakú / kompakt háromszög) himbakarnál az erők részben kioltják egymást, csökkentve a csapágy- és vázkonzol-terhelést (és ezzel a 5.2.2. alfejezetben tárgyalt lokális konzol-rugalmasságot!).

**3D himbakar-kinematika (Rodrigues-forgatás):** Mivel a pushrod 3D-ben ferde, a himbakar bármely $\mathbf{P}_0$ pontjának elmozdulása a $\mathbf{C}$ középpontú, $\hat{\mathbf{a}}$ egységvektorú forgástengely körüli $\theta$ szögű forgatáskor zárt vektoros alakban a **Rodrigues-formulával** írható le (ahogyan a `KinematicTools` `kt_rocker_solve.m` modulja számítja):

$$\mathbf{P}(\theta) = \mathbf{C} + \mathbf{r}_0\cos\theta + (\hat{\mathbf{a}} \times \mathbf{r}_0)\sin\theta + \hat{\mathbf{a}}(\hat{\mathbf{a}}\cdot\mathbf{r}_0)(1 - \cos\theta), \qquad \mathbf{r}_0 = \mathbf{P}_0 - \mathbf{C}$$

ahol a $\theta$ forgásszöget minden kerékhelyzetben a pushrod állandó hosszának kényszere ($\|\mathbf{P}_{\text{rod}}(\theta) - \mathbf{P}_{\text{outboard}}\| = L_{\text{rod}}$) határozza meg egyetlen zárt trigonometrikus egyenletből (`kt_solve_circle_angle`).

![6.2. ábra](figures/fig_6_2.png)

**6.2. ábra:** Lineáris, progresszív (*rising rate*) és degresszív (*falling rate*) $MR(z_w)$ és $K_w(z_w)$ görbék (külön jelölve a geometriai tagot), valamint a himbakar erőháromszöge és a bezárt szög hatása a csapágyterhelésre.

#### 6.2. táblázat — Himbakar és $MR(z_w)$ paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Alap $MR_0$ ($dz_w / dx_s \uparrow$)** | Kisebb rugóstag-löket ($\Delta L_d \downarrow$), könnyebb csomagolás rövid damperrel | $MR^2$-tel keményebb rugó ($K_s = K_w MR^2$) és $MR$-rel nagyobb erő a damperen és a rocker-csapágyon | Nagyobb lokális konzol-deformáció (*compliance*) és kisebb damper-dugattyúsebesség (rosszabb szelepfelbontás!) |
| **Progresszivitás ($|MR'(z_w)|$, $MR' < 0$)** | Puha rugózás kis útegyenetlenségen, kemény felülésgátlás nagy aero-terhelésnél | Berugózáskor növekvő csillapítási tényező ($\zeta \propto 1/MR$) és nemlineáris, aszimmetrikus roll-merevség | A geometriai tag ($-F_s MR'/MR^2$) megnöveli a tényleges $K_w$-t nagy terhelésnél |
| **Himbakar karhossz ($r_{\text{in}}, r_{\text{out}}$)** | Kisebb szögelfordulás ($\theta$), lineárisabb $MR(z_w)$, kisebb gömbfej-szögkitérés | Nagyobb csomagolási térigény és nagyobb rocker-tömeg/hajlítás | Merevebb rocker-kialakítás szükséges a lokális rugalmasság elkerülésére |

---

## 6.3 2-rugós vs. 3-rugós (Heave / Decoupled) architektúrák hatása rollra, pitchre és yaw-ra

### 6.3.1 A hagyományos 2-rugós + ARB architektúra korlátai

Egy hagyományos tengelyen a két sarki rugó ($K_w$) és az anti-roll bar ($K_{\text{ARB,w}}$ kerékre redukált egyoldali merevsége) adja a bal ($z_L$) és jobb ($z_R$) kerék közötti merevségi mátrixot. Ha áttérünk a szimmetrikus **heave** ($z_h = \frac{z_L + z_R}{2}$) és az antiszimmetrikus **roll** ($\Delta z_r = \frac{z_L - z_R}{2} = \frac{T}{2}\varphi$) koordinátákra, a tengely merevségi mátrixa diagonális:

$$\begin{bmatrix} F_{\text{heave}} \\ M_{\text{roll}} \end{bmatrix} = \begin{bmatrix} 2 K_w & 0 \\ 0 & \frac{1}{2} K_w T^2 + K_{\varphi,\text{ARB}} \end{bmatrix} \begin{bmatrix} z_h \\ \varphi \end{bmatrix}$$

Jól látható a rendszer alapvető korlátja: **$K_{\text{heave}} = 2 K_w$ közvetlenül rögzítve van a főrugókhoz**, így csak növelni tudjuk a roll-merevséget az ARB-vel ($K_{\varphi,\text{susp}} \ge \frac{1}{2} K_w T^2$), de **nem tudjuk növelni a heave-merevséget anélkül, hogy a roll-merevséget és az egykerekes merevséget is fel ne keményítenénk** (Dixon, 1996, Ch. 4.10, pp. 209–210)!

### 6.3.2 3-rugós (Heave spring / Z-bar) és teljesen szétválasztott (*Decoupled*) architektúrák

A megoldást a **harmadik rugó (heave rugó / Z-bar)** vagy a **teljesen szétválasztott (1 heave + 1 roll elem)** elrendezés jelenti (Dixon, 1996, Ch. 4.10, Figs. 4.10.2–4.10.3, pp. 209–211; OptimumG, *OptimumDynamics Documentation*, p. 63):
- **3-rugós rendszer (2 sarki rugó + 1 központi heave rugó / Z-bar + opcionális ARB):** A két himbakart összekötő központi heave-elem (vagy Z-bar) csak akkor nyomódik össze, amikor mindkét kerék egyszerre rugózik be ($z_L = z_R$); tiszta dőléskor ($z_L = -z_R$) szabadon elfordul/eltolódik. Ekkor a merevségi mátrix:
  $$\begin{bmatrix} F_{\text{heave}} \\ M_{\text{roll}} \end{bmatrix} = \begin{bmatrix} 2 K_w + K_{\text{heave,3}} & 0 \\ 0 & \frac{1}{2} K_w T^2 + K_{\varphi,\text{ARB}} \end{bmatrix} \begin{bmatrix} z_h \\ \varphi \end{bmatrix}$$
- **Teljesen szétválasztott (*Decoupled Heave–Roll*) rendszer:** A sarki rugók elmaradnak ($K_w = 0$); a tengelyen mindössze egy **heave rugóstag** ($K_H, c_H$) és egy **roll rugóstag / torziós elem** ($K_R, c_R$) dolgozik — így **még a csillapítás is függetlenül hangolható** heave-ben (aero/pitch) és rollban (szlalom/tranziens)!

### 6.3.3 Közvetlen hatás a Roll, Pitch, Yaw és Warp dinamikára

1. **Pitch és Aero-platform:** A $K_{\text{heave,3}}$ elem nagy sebességnél és fékezéskor drasztikusan csökkenti az aero squat-ot ($\Delta h_{\text{aero}}$) és a fékezési bólintást ($\Delta\theta_{\text{fék}}$), stabilan tartva a $\text{CoP}$-t és megelőzve az első szárny/diffúzor stallját.
2. **Roll és Yaw egyensúly (TLLTD):** Mivel a heave-elem rollban nem fejt ki nyomatékot, a kanyarodási dőlési merevség és a **TLLTD** (és ezzel a jármű alul-/túlkormányozottsága, yaw-egyensúlya) tisztán a puha sarki rugókkal és az ARB-vel/roll-rugóval hangolható — függetlenül az aero-csomag leszorítóerejétől!
3. **Egykerekes bukkanó (*Single-Wheel Bump / Warp*) mellékhatása:** Amikor csak az egyik kerék fut rá egy bukkanóra ($z_L = \Delta z, z_R = 0$), az mozgás pontosan fele heave ($z_h = \Delta z/2$) és fele roll ($\Delta z_r = \Delta z/2$) szuperpozíciója! Ezért az egykerekes kerékmerevség:
   $$K_{w,\text{1-wheel}} = \frac{1}{4}\,K_{\text{heave,tot}} + \frac{K_{\varphi,\text{susp}}}{T^2} = K_w + \frac{1}{4}\,K_{\text{heave,3}} + K_{\text{ARB,w}}$$
   Vagyis egy nagyon kemény heave-rugó vagy ARB **egykerekes kerékvetőn is keményíti a kereket**, növelve a sarki $A_{RMS}$-t! Emellett a több csukló és csapágy növeli a rendszer mechanikai súrlódását (*stiction* / hiszterézis), amelyet Deakin et al. (1998, SAE 983020, Fig. 6, p. 117) K&C próbapadi mérései a valós FSAE futóművek egyik legfontosabb veszteségforrásaként azonosítottak.

![6.3. ábra](figures/fig_6_3.png)

**6.3. ábra:** 2-rugós + ARB, 3-rugós (Heave / Z-bar) és teljesen szétválasztott (*Decoupled Heave–Roll*) architektúrák kinematikai elvi vázlata és a heave–roll–egykerekes merevség összehasonlító diagramja.

#### 6.3. táblázat — 2-rugós vs. 3-rugós vs. teljesen szétválasztott architektúrák összehasonlítása

| Szempont | 2-rugós + ARB | 3-rugós (2 főrugó + Heave / Z-bar + ARB) | Teljesen szétválasztott (*Decoupled*) |
|---|---|---|---|
| **Heave vs. Roll függetlenség** | Korlátozott ($K_{\varphi}$ csak növelhető $K_{\text{heave}}$-hez képest) | Teljes merevség-szétválasztás | Teljes **merevség- és csillapítás**-szétválasztás |
| **Aero squat & Pitch kontroll** | Gyenge (vagy túl kemény főrugó kell) | **Kiváló** (stabil $\text{CoP}$ és $H_{\min}$) | **Kiváló** (önálló heave-csillapítással!) |
| **Roll / Yaw (TLLTD) hangolhatóság** | Jó (ARB-vel), de a kemény főrugó szűkíti | **Kiváló** (heave és TLLTD független) | **Kiváló** (roll-csillapítás is külön állítható) |
| **Tömeg, csomagolás, *stiction*** | **Legjobb** (legkönnyebb, legkisebb súrlódás) | Közepes (+1 elem, központi helyigény) | Legbonyolultabb (több himbakar/csukló, precíz gyártást igényel) |
| **Ideális FS alkalmazás** | Aero nélküli vagy kis $C_L A$ ($< 3\text{ m}^2$) autó | **Nagy aero ($C_L A = 4\text{–}6\text{ m}^2$) FS autó (ajánlott!)** | Csúcsszintű monocoque FS csapatok, ahol a csomagolási tér engedi |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027` → `Optimalization` → `KinematicTools`):**
> A működtetési tervezés mindhárom modulon átível: (1) a `Suspension 2027` (`sd_params_io.m`) meghatározza a célzott másodfokú $MR(z_w)$ polinomot (`MR_M0_SPRING = [0.90, 1.35]`, `MR_M1_RANGE = [-0.015, +0.015]`) és a stabilizátor-architektúrát (`STAB_SETUP`: `roll-roll`, `heave-roll`, `heave-heave`); (2) az `Optimalization` 2. fázisa (`opt_run_rocker.m`) 9 szabadságfokú himbakar-optimalizálással keresi meg a 3D csomópontokat, amelyek pontosan reprodukálják a célgörbét; (3) a `KinematicTools` (`kt_rocker_solve.m`) Rodrigues-forgatással ellenőrzi a teljes heave × steer × roll tartományon a valós $MR(z_w)$ görbét, a damper-löketet és a pushrod/rocker ütközésmentességét.

---

### Hivatkozott források (6. fejezet)
- **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.9–4.10: Spring Linkage Geometry & Roll/Pitch Springing (pp. 206–211).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.8 & Ch. 4.5 (pp. 16–20).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.3: Installation Ratios (pp. 595–600).
- **OptimumG (2015a):** *OptimumKinematics — Generic FSAE Case Study*, Ch. 3: Suspension Layout & Actuation (pp. 21–36).
- **OptimumG (2015b):** *OptimumDynamics — Computational Vehicle Dynamics Help File*, Designing a Non-Linear Suspension (pp. 62–68).


<div class="chapter-break"></div>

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

![7.1. ábra](figures/fig_7_1.png)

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

![7.2. ábra](figures/fig_7_2.png)

**7.2. ábra:** U-bar, T-bar, forgatható pengés ARB és Z-bar konstrukciós vázlatai, a forgatható penge $K_{\text{ARB}}(\alpha)$ karakterisztikája ($0\text{–}90^\circ$) a csapat alapmodelljére, valamint a teljes 6-lépéses `Suspension 2027` $\rightarrow$ `Optimalization` $\rightarrow$ `KinematicTools` $\rightarrow$ ANSYS Workbench zárt iterációs folyamatábra.

#### 7.2. táblázat — Stabilizátor-tervezési paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Torziós cső külső átmérő ($d_o \uparrow$, csőfal $t \downarrow$)** | $d_o^4$-nel nő a merevség és $d_o^3$-nal a szilárdság adott tömegnél (kisebb $m$, kisebb $\tau_{\max}$) | Nagyobb csapágy-átmérő és csomagolási helyigény; túl vékony falnál lokális horpadás | A cső túl merevvé válása esetén a pengék/karok veszik át a rugalmasság nagy részét |
| **Karhossz ($L_{\text{arm}} \uparrow$)** | Kisebb droplink-erő ($F_{\text{dl}} \propto 1/L_{\text{arm}}$) és kisebb csapágyterhelés adott $M_{\text{ARB}}$-hez | $L_{\text{arm}}^2$-tel csökken a rúd-merevség és $L_{\text{arm}}^3$-nel a kar hajlítási merevsége! | Nagyobb csomagolási térigény a himbakar és a váz között |
| **ARB áttétel ($MR_{\text{ARB}} \uparrow$, kisebb droplink-út)** | Kisebb blade-elfordulás (lineárisabb működés, kisebb csomagolási lökettér) | $MR_{\text{ARB}}^2$-tel nagyobb $K_{\text{ARB}}$ merevség és $MR_{\text{ARB}}$-rel nagyobb droplink-erő kell | Nagyobb vázkonzol-deformáció (*compliance*) és csapágyterhelés |
| **Pengés ARB átfogása ($b/h$ arány $\uparrow$)** | Nagyobb pályahangolási tartomány ($\alpha = 0^\circ \to 90^\circ$) szerszám nélkül | Vékonyabb $h$ miatt nagyobb hajlítófeszültség $\alpha = 0^\circ$-nál és erősebb nemlineáris kihajlás | ANSYS *Large Deflection* ellenőrzés kötelező a legpuhább és köztes szögeken! |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027` $\rightarrow$ `Optimalization` $\rightarrow$ `KinematicTools` $\rightarrow$ ANSYS):**
> A teljes stabilizátor-átadási tábla közvetlenül a `Suspension 2027/lib/sd_core_model.m` (`handover_table` és `write_handover_txt`) függvényből generálódik (`K_dl`, `K_per = K/2`, `K_one = K/4`, mind roll ARB, mind heave Z-bar módra). Az `Optimalization` 3. fázisa (`opt_run_arb.m`) optimalizálja a droplink 2D bekötési pontját a rocker síkjában, a `KinematicTools` (`kt_droplink_mr.m` és `kt_side_post.m`) pedig kiszámítja az ívmenti $MR_{\text{ARB}}(z_w)$ görbét és a virtuális munkás droplink-erőt az ANSYS Workbench terhelési peremfeltételeihez.

---

### Hivatkozott források (7. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 3 & Ch. 5: Roll Force Distribution & Springs/Stabilizer Bars (pp. 13–18, 25–36).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.8 & Ch. 4.10: Torsion Bars, Z-bar & Anti-Roll Bars (pp. 205, 209–211).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.3 (p. 12), Ch. 4.5 (p. 20) & Ch. 7.2: ANSYS Workbench ARB-merevség és droplink-erő iteráció (p. 28).
- **Haubenreich, R. W. & Law, E. H. (2000):** *An Investigation into the Effects of Suspension Tuning on the Cornering of a Winston Cup Race Car* (SAE 2000-01-3569), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 135–146.
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2 — 3.4. fejezet: Stabilizátor kialakítása és feladata (pp. 34–39).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.3: Installation Ratio for Anti-Roll Bars (p. 599) & Ch. 21.1: Torsion Springs (pp. 755–761).


<div class="chapter-break"></div>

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

![8.1. ábra](figures/fig_8_1.png)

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

![8.2. ábra](figures/fig_8_2.png)

**8.2. ábra:** A csapat 4-utas verseny-lengéscsillapítójának $F(v)$ karakterisztikája (LSC/HSC/LSR/HSR tartományokkal és 1–6 klikk görbékkel), valamint a szlalom időtartománybeli RK4 terhelésátadási válasz (azonnali csillapító-nyomatékkal vs. anélkül).

#### 8.3. táblázat — Csillapítási paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Első LSC / Hátsó LSR** | Stabilabb, kiszámíthatóbb kanyarbejárat (gyorsabb tranziens első terhelésátadás); kisebb fékezési orrsüllyedés-sebesség | Lassabb bekormányzási reakció (*turn-in understeer*); túl nagy értéknél romló $A_{RMS}$ | Állandósult apex-egyensúlyt (TLLTD) nem változtatja, csak a tranziens fázist! |
| **Hátsó LSC / Első LSR** | Élesebb, agresszívebb bekormányzás (*turn-in oversteer*); gyorsabb kanyarkijárati súly-visszaállás | Instabilabb kanyarbejárat nagy sebességnél (hátsó megindulás veszélye fékezve bekormányzáskor) | Fékezés végén a fék felengedésekor az orr lassabban emelkedik (stabilabb aero-CoP!) |
| **Nagysebességű HSC** | Jobb ütés-ellenállás extrém felülésnél | Kerék elpattogása kerékvetőn és éles aszfalt-repedésen ($A_{RMS} \uparrow$) | A 5–12 Hz-es sávban nő a kasztnira átadott ütés (*harshness*; Rajamani, 2006) |
| **Rebound / Bump arány ($> 2.5:1$)** | Hatékony rugó-visszarúgás kontroll | **Damper jacking** egyenetlen pályán (Dixon, 1996): az autó „behúzza magát” a rugóútba | Csökken a dinamikus hasmagasság $\rightarrow$ felülés és diffúzor-stall veszélye! |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> A teljes 2-DOF negyedautó $A_{RMS}$ számítás, a 2D kubikus LUT és a klikk-kiválasztás a `Suspension 2027/lib/sd_core_model.m` (`roll_dynamics`, `arms_vec`, `build_arms_lut`) és (`analyze_axle_travel`, `L628-L695`) függvényekben fut, a 4×6-os damper-mátrix pedig a `Suspension 2027/lib/sd_params_io.m` (`default_damper_matrix`) és az `Inputs/Dampers/Damper_Matrix*.xlsx` fájlokban tárolódik. Az időtartománybeli RK4 tranziens terhelésátadási válasz a `sd_run_calc.m` modulban közvetlenül megtekinthető.

---

### Hivatkozott források (8. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 5: Springs & Shocks (pp. 32–36) & Ch. 16: Vehicle Testing & Tuning (pp. 110–125).
- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE 983023), in *Racing Chassis and Suspension Design* (SAE PT-90).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.11–4.13: Damper Types, Characteristics & Parasitic Friction (pp. 211–219).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.6–3.7: 2-DOF $A_{RMS}$ és szlalom fáziskésés (pp. 14–16).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 22: Dampers (Shock Absorbers) (pp. 781–832, különösen Ch. 22.4 & Ch. 22.6, pp. 810–811, 822–823).
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 10: Design and Analysis of Passive Automotive Suspensions (pp. 295–320).


<div class="chapter-break"></div>

# 9. fejezet: Futómű-kinematika és rudazattervezés (*Suspension Kinematics & Linkage Design*)

Az 1–8. fejezetben meghatároztuk a jármű célzott gumiabroncs-üzemállapotait, terhelésátadási elosztását (TLLTD), aerodinamikai platform-követelményeit, kerékmerevségeit ($K_w, K_{\text{ARB}}, K_{\text{heave}}$) és csillapítási tényezőit ($\zeta, A_{RMS}$). A **futómű-kinematika és rudazattervezés** feladata, hogy ezt a járműdinamikai követelményrendszert **térbeli merevtest-mechanizmussá** fordítsa le: olyan kerékoldali (*outboard*) és vázoldali (*inboard*) bekötési pontokat (*hardpoints*) hozzon létre, amelyek a teljes rugózási (*heave*), dőlési (*roll*) és kormányzási (*steer*) tartományban optimális szögállásban tartják a gumiabroncs kontaktfoltját, miközben ütközésmentesen illeszkednek a 10 colos felni, az agymotor és a monocoque/térhálós váz szűk csomagolási burkolójába (Rouelle, 2015, pp. 2, 25; Szűcs, 2015, Ch. 7, p. 65).

A versenysport-módszertan alapszabálya az **„outside-in” (kívülről befelé) tervezési sorrend** (Rouelle, 2015, p. 25): míg a vázat belülről kifelé (pilótasablonok, akkumulátor, ergonómia) tervezik, a futóművet **a gumiabroncstól a váz felé** kell felépíteni:
$$\text{Gumiabroncs \& Nyomtáv} \;\longrightarrow\; \text{Outboard csapgeometria (KPI, Caster, Scrub, Trail)} \;\longrightarrow\; \text{Inboard IC/RC \& Anti-geometriák} \;\longrightarrow\; \text{Kormánymű \& Bump Steer} \;\longrightarrow\; \text{Működtetés (Rocker, ARB)}$$

Ebben a fejezetben minden elméleti levezetést közvetlenül a csapat két valós, `KinematicTools/Inputs/Points/` mappában tárolt első tengely-geometriáján — a `DAA_Front_Points.xlsx` és a `Multilink_Front_Points.xlsx` hardpoint-készleten — számszerűsítünk és diagnosztizálunk (tengelytáv $L = 1540\text{ mm}$, statikus nyomtáv $T_F = 1200\text{ mm}$, $h_{CG} = 273\text{ mm}$, keréksugár $R_w = 203.2\text{ mm}$, 10" felni $R_{\text{inner}} = 119\text{ mm}$, agymotor $r_m = 48\text{ mm}$).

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

![9.1. ábra](figures/fig_9_1.png)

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

![9.2. ábra](figures/fig_9_2.png)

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

![9.3. ábra](figures/fig_9_3.png)

**9.3. ábra:** A 3D 3-síkos Roll Center szerkesztése és a `b_nokp` csapszeg-lecsatolás hatása a `DAA_Front_Points.xlsx` geometrián (heave $+20\text{ mm}$-en $480\text{ mm}$ FVIC-eltérés), valamint a teljes $h_{RC}(z_w)$ és $(y_{RC}, z_{RC})(\varphi)$ migrációs pályák.

![9.4. ábra](figures/fig_9_4.png)

**9.4. ábra:** A `DAA_Front_Points.xlsx` oldalnézeti SVIC / Anti-Dive erőhatásvonal-ábrája ($92.4\%$ @ 65% FBB), a berugózás alatti caster- és bump-steer görbék, valamint a 3D Ericson ütközésvizsgálat (a tie-rod és agymotor $-3.042\text{ mm}$-es ütközési állapotának kinagyítása).

---

> **Kapcsolat a csapat MATLAB tervezőláncával (`KinematicTools` & `Optimalization`):**
> - **Analízis és ellenőrzés (`KinematicTools`):** A teljes 3D heave $\times$ steer $\times$ roll megoldók az `Axle_DAA_Front.m` (`kt_daa_axle.m`) és `Axle_Multilink_Front.m` (`kt_ml_axle.m`) belépési pontokon futnak. A 5×6-os SVD kényszer-Jakobi és a `b_nokp` csapszeg-lecsatolás a `kt_ic_jacobian.m`, a 3-síkos 3D Roll Center a `kt_rc_3d.m`, a Multilink csavartengely-csapgeometria a `kt_ml_wheel_params.m`, az Anti-Dive/Anti-Squat a `kt_anti_pitch.m`, az Ericson-féle ütközésvizsgálat pedig a `kt_collision_check.m` modulban található.
> - **Automatikus rudazat-optimalizálás (`Optimalization`):** A feltárt kinematikai hibák (hosszú FVSA, magas $h_{RC}$, $92\%$ Anti-Dive, $1.48^\circ$ bump steer, tie-rod–motor ütközés) szimultán kijavítását az `opt_run_linkage.m` (3-fokozatú durva–közepes–finom rácson futó hibrid Gauss-Newton + SQP optimalizáló, `opt_hybrid_racing.m`) és az `opt_sweep_kinematics.m` végzi, kemény ütközési és csomagolási kényszerekkel (`opt_collision_check.m`), az előjeles Milliken Ackermann célfüggvény alapján. Az optimalizált $h_{RC}, k_{RC}$ és $MR(z)$ értékek közvetlenül visszacsatolódnak a `Suspension 2027` járműdinamikai modellbe (lásd 10. fejezet).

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


<div class="chapter-break"></div>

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

![10.1. ábra](figures/fig_10_1.png)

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

![10.2. ábra](figures/fig_10_2.png)

**10.2. ábra:** A Formula Student futóműfejlesztés teljes V-modellje: elméleti specifikáció $\to$ MATLAB tervezőlánc (`Suspension 2027` / `Optimalization` / `KinematicTools`) $\to$ szoftveres validáció (OptimumKinematics, ANSYS) $\to$ laboratóriumi és pályateszt-kalibrálás (potenciométerek, IMU, IR gumi-hőmérséklet, 4-post rig).

---

> **Záró összefoglalás — A kézikönyv és a MATLAB tervezőlánc egysége:**
> A `Suspension2027_App.m`, az `Optimalization_Pro_App.m` és a `KinematicTools_App.m` együttesen egy zárt, fizikailag konzisztens, szakirodalmilag hitelesített mérnöki rendszert alkotnak. A kézikönyv 1–10. fejezetében bemutatott elméleti levezetések, paraméter-érzékenységi táblázatok és valós számpéldák közvetlenül leképezik e három modul minden egyes egyenletét — biztosítva, hogy a csapat minden tervezési döntést első elvekből, reprodukálható számításokkal és pályateszt-validációval alátámasztva tudjon megvédeni a Formula Student Design Event-en.

---

### Hivatkozott források (10. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 16: Vehicle Testing & Tuning (pp. 110–125).
- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE 983023), in *Racing Chassis and Suspension Design* (SAE PT-90, pp. 185–196).
- **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I: Theory & Methodology* (SAE 942505) & *Part II: Examples* (SAE 942506), in *Racing Chassis and Suspension Design* (SAE PT-90, pp. 147–184).
- **FRT Suspension Team (2026):** *Suspension Updated — Teljes Műszaki, Fizikai és Matematikai Dokumentáció*, Ch. 1: Rendszerarchitektúra (pp. 5–7), Ch. 6: Fizikai és Matematikai Audit (pp. 26–27) és Ch. 7: Validációs Terv (pp. 28–29).
- **OptimumG (2015):** *OptimumKinematics Generic FSAE Case Study*, Ch. 7: Summary & Validation Guidelines (pp. 238–255).
- **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásanyag*, 6. fejezet: Autó egyensúly, tesztelési és setup-módszertan (pp. 385–414).


<div class="chapter-break"></div>

# Irodalomjegyzék (*Bibliography*)

Az alábbi betűrendes irodalomjegyzék a kézikönyv 1–10. fejezetében hivatkozott valamennyi szakirodalmi forrást tartalmazza (valamennyi mű megtalálható és ellenőrizhető a csapat `Könyvek/` dokumentumtárában).

1. **Adams, H. (1993):** *Chassis Engineering: Chassis Design, Building & Tuning for High Performance Handling*, HPBooks / Penguin Group, New York — Ch. 2–5, Ch. 12, Ch. 14–16.
2. **Besselink, I. J. M. (2014):** *Vehicle Dynamics 4L150 — Lecture Notes*, Eindhoven University of Technology (TU/e), Department of Mechanical Engineering, Dynamics & Control — Ch. 4–7 (pp. 84–213).
3. **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE Technical Paper 983023), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 185–196.
4. **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I: Theory & Methodology* (SAE 942505) & *Part II: Examples* (SAE 942506), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 147–184.
5. **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE Technical Paper 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
6. **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE Technical Paper 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
7. **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), Society of Automotive Engineers (SAE International), Warrendale, PA — Ch. 1–4, Ch. 6.
8. **Ericson, C. (2004):** *Real-Time Collision Detection*, Morgan Kaufmann Publishers, San Francisco — Ch. 5.1.9: Closest Points of Two Line Segments.
9. **FRT Suspension Team (2026):** *Suspension Updated — Teljes Műszaki, Fizikai és Matematikai Dokumentáció* (`Suspension 2027` • `Optimalization` • `KinematicTools`), Ch. 1–8.
10. **George, S. & Ray, S. (2018):** *Kinematic Analysis of Spatial Multi-Link Suspensions — Roll Center Calculation using the Screw Axis Offset Method*, Master's Thesis, Chalmers University of Technology, Gothenburg — Ch. 2–5.
11. **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, Master of Philosophy Thesis, Aston University, Birmingham.
12. **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer, Dordrecht — Ch. 2–3 (pp. 7–80).
13. **Hallum, C. (1998):** *Understanding Race Tires* (SAE Technical Paper 983028), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 3–14.
14. **Haubenreich, R. W. & Law, E. H. (2000):** *An Investigation into the Effects of Suspension Tuning on the Cornering of a Winston Cup Race Car* (SAE Technical Paper 2000-01-3569), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 135–146.
15. **Heo, J.-H., Lee, U.-K. & Lee, S.-H. (2009):** *Development of a method to compute the kingpin axis using screw axis theory based on suspension-parameter-measuring device data*, Proc. IMechE Part D: Journal of Automobile Engineering, 223(4), pp. 519–532 (DOI: 10.1243/09544070JAUTO1004).
16. **Kádár, L., Varga, F. & Kőfalusi, P. (2014):** *Közúti járműrendszerek szerkezettana*, TÁMOP-4.1.2.A MSc tananyag — 2.4., 4. és 5.3. fejezet.
17. **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Bentley Publishers, Cambridge, MA — Ground Effect, Wings & Pitch Sensitivity.
18. **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2.A MSc tananyag — 2.3. és 3.4. fejezet.
19. **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology (TU/e).
20. **Lee, U.-K. & Ahn, B.-E. (1993):** *A Method to Analyze "The Imaginary Kingpin Axis" in Multi-Link Type Suspension Systems*, SAE Technical Paper (SP-952: Vehicle Suspension and Steering Systems), Detroit, MI.
21. **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics (RCVD)*, SAE International, Warrendale, PA — Ch. 2, Ch. 5–6, Ch. 8, Ch. 16–19, Ch. 21–22.
22. **Mitchell, W. C. (2006):** *Force-Based Roll Centers and an Improved Kinematic Roll Center*, SAE Technical Paper 2006-01-3617, Motorsports Engineering Conference & Exhibition, Dearborn, MI.
23. **Mitchell, W. C. (2007):** *Roll Center — Myths and Reality*, Wm. C. Mitchell Software Technical Note, pp. 1–6.
24. **Newey, A. (2017):** *How to Build a Car*, HarperCollins Publishers, London.
25. **OptimumG (2015a):** *OptimumDynamics — Computational Vehicle Dynamics Help File*, OptimumG LLC, Denver, CO — Designing a Non-Linear Suspension (pp. 62–68).
26. **OptimumG (2015b):** *OptimumKinematics — Generic FSAE Case Study*, OptimumG LLC, Denver, CO — Ch. 1–7.
27. **Pacejka, H. B. (2006):** *Tyre and Vehicle Dynamics* (2nd ed.), Butterworth-Heinemann / Elsevier, Oxford — Ch. 1, Ch. 3–5.
28. **Radt, H. S. Jr. (1994):** *An Efficient Method for Treating Race Tire Force-Moment Data* (SAE Technical Paper 942536), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 45–58.
29. **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer, New York — Ch. 2 & Ch. 10–11.
30. **Ratti, P. (1988):** *Tire Model and Vehicle Handling* (SAE Technical Paper 885009), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 27–36.
31. **Reimpell, J., Stoll, H. & Betzler, J. W. (2001):** *The Automotive Chassis: Engineering Principles* (2nd ed.), Butterworth-Heinemann, Oxford.
32. **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis, Eindhoven University of Technology (TU/e) — Ch. 1, Ch. 3–4, Ch. 6.
33. **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design — Step by Step Suspension Kinematics Design*, OptimumG / Formula Student Symposium Győr, Slides 1–55.
34. **Simionescu, P. A. & Beale, D. (2002):** *Synthesis and analysis of the five-link rear suspension system used in automobiles*, Mechanism and Machine Theory, 37(9), pp. 815–832.
35. **Smith, C. (1978, 1984):** *Tune to Win* & *Engineer to Win*, Aero Publishers / Motorbooks International.
36. **Staniforth, A. (1988):** *Competition Car Suspension: Design, Construction, Tuning*, Haynes Publishing Group, Somerset.
37. **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME Gépészmérnöki Kar, Műszaki Mechanikai Tanszék — 1–7. fejezet (pp. 1–105).
38. **Szűcs, G. (2018):** *Generating MMM diagram for defining the safety margin of self driving cars*, IOP Conf. Ser.: Materials Science and Engineering, 393, 012128 (pp. 1–11).
39. **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásanyag*, BME FRT / Motorsport — 1–6. fejezet (pp. 1–414).
40. **Thompson, L. L., Herrick, G. P. & Law, E. H. (1998):** *The Effects of Local Spring Perch Flexibility on Suspension Geometry of a Winston Cup Race Car* (SAE Technical Paper 983032), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 77–92.
41. **Thompson, L. L., Soni, P. H., Raju, S. & Law, E. H. (1998):** *The Effects of Chassis Flexibility on Roll Stiffness of a Winston Cup Race Car* (SAE 983051 & SAE 983053), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 93–106, 121–134.
42. **Veneri, M. & Massaro, M. (2020):** *The effect of Ackermann steering on the performance of race cars*, Vehicle System Dynamics, DOI: 10.1080/00423114.2020.1730917 (pp. 1–22).
