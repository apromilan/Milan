# Irodalmi Index — III. kötet: Szétválasztott (*Decoupled*) és Hidraulikus (*Hydraulic Interconnected*) Futóművek

> **Készült:** Phase 6A automatizált indexelés (WinRT `Windows.Data.Pdf` oldalszám-kinyerés + MATLAB R2026a `extractFileText` teljes szövegréteg-vizsgálat).
> **Forráskönyvtár:** `Könyvek Decoupled/` (**4** elsődleges forrás, összesen **505 oldal**, mind a 4 fájl **100%-ban szövegalapú PDF**, OCR nem szükséges).
> **Hivatkozási szabály:** A kézikönyv szövegében és irodalomjegyzékében minden forrást kizárólag valós szerző(k), évszám és pontos cím alapján idézünk.

---

## 1. Gyors áttekintő bibliográfiai táblázat

| # | Szerző(k) | Év | Cím | Típus / Intézmény / Folyóirat | Oldalszám | Méret | Szövegréteg | Fő tematikai fókusz |
|---|---|---:|---|---|---:|---:|---|---|
| **D1** | **Peixoto, G.** | 2026 | *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype* | MSc diplomamunka, FEUP (Universidade do Porto, FSFEUP) | 238 | 26.65 MB | Szövegalapú | Mechanikus roll–heave szétválasztás, 7-DOF MATLAB modális modell, MSC ADAMS/Car ($>98\%$ szétválasztási hatásfok), bellcrank Abaqus VEM & compliance-keret, monocoque bekötési merevség, összevetés hagyományos FS futóművel |
| **D2** | **Xu, H., Xu, J., Cui, X., Zhou, Y., Sun, X., & Wang, Z.** | 2025 | *Handling stability analysis of decoupling suspension for formula racing* | Folyóiratcikk, *Bull. Pol. Acad. Sci. Tech. Sci.*, 73(3), e153829 | 12 | 5.19 MB | Szövegalapú | Lépcsős tengelyes (*stepped-shaft*) pitch–roll mechanikus szétválasztó mechanizmus (vízszintes + ferde rugóstag), ADAMS/Car bekötéspont-optimalizálás (0.04–0.06 mm keresztcsatolás), szlalom és állandósult kanyarodási pontozás + valós pályateszt (MPU-6050) |
| **D3** | **Ventura Lecha, M.** | 2025 | *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater* | BSc/GETI diplomamunka, ETSEIB–UPC (Barcelona, BCN eMotorsport CAT17x) | 113 | 33.55 MB | Szövegalapú | Roll–heave szétválasztott FS futómű fekete-dobozos kinematikai optimalizálása, anti-tension mechanizmus, Multimatic roll/heave damperek, 7-DOF tranziens Simulink csillapítás-optimalizálás (VC01/VC03 szelepek, tranziens LLTD), lengőkar- és bellcrank-rugalmasság, kompromisszumok elemzése |
| **D4** | **Carlomagno, F.** | 2020 | *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications* | MSc diplomamunka, Politecnico di Torino | 142 | 11.35 MB | Szövegalapú | Mechanikus (2CV, Allison, F1 3. elem, AMG Project One), hidropneumatikus (Hydragas) és hidraulikus összekapcsolt rendszerek (Hawley, Zapletal, Fontdecaba, Smith–Walker KCM, **AMZ ETH Zürich FS**, Tenneco Kinetic KDSS & H2, McLaren PCC, F1 FRIC) teljes áttekintése; Simscape folyadékmechanikai modellezés + VI-CarRealTime ko-szimuláció + köridő-elemzés; A függelék: merevségi és csillapítási mátrixok |

---

## 2. Részletes bibliográfiai profilok, kivonatok és tartalomjegyzékek

### D1. Peixoto, G. (2026) — *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype*
- **Intézmény:** Faculdade de Engenharia da Universidade do Porto (FEUP), Master in Mechanical Engineering (Specialization Machine Design), témavezető: Prof. Pedro Leal Ribeiro, 2026. szeptember 28.
- **Terjedelem:** 238 oldal (szövegalapú PDF, 26.65 MB).
- **Szakmai összefoglaló:** Szimuláció-vezérelt tervezési eljárás egy roll–heave szétválasztott Formula Student futóműhöz (FSFEUP). Az aerodinamikai működési burkolóból vezeti le a ride, pitch és roll célértékeket (heave rugók: 83 és 100 N/mm, $MR_{\text{heave}} = 2.20$; roll rugók: 50 N/mm, $MR_{\text{roll}} = 2.08$; roll-gradiens cél: $0.94^\circ/g$). Egy 7-DOF MATLAB modális modell bizonyítja, hogy azonos heave csillapítás mellett egy hagyományos 4-sarkos futómű $\zeta_{\text{roll}} = 0.17$-en ragadna, míg a szétválasztott rendszer $\zeta_{\text{roll}} = 0.46$-ot ér el (sajátfrekvenciák: heave 3.57 Hz, pitch 3.40 Hz, roll 5.51 Hz). Az MSC ADAMS/Car többtest-modell 4%-on belül reprodukálja az analitikus merevségeket és $>98\%$-os szétválasztási hatásfokot mér mindkét útvonalon. A 7075-T6 bellcrank Abaqus VEM-vizsgálata igazolja, hogy a méretezést a **rugalmasság (*compliance*)**, nem pedig a feszültség (313 MPa, $SF = 1.6$) dominálja. A monocoque bekötési merevségi követelménye elöl 19 400 N/mm, hátul 25 900 N/mm a $<2\%$ ride-rate veszteséghez. Kvantitatív összevetést ad a hagyományos FSFEUP03-mal (+1.2 kg többlettömeg az 5.4 kg-os összeállításon).
- **Főbb fejezetek és függelékek:**
  1. *Introduction* (1–6. o.) — FS kontextus, roll–heave szétválasztott futóművek motivációja
  2. *Literature Review* (7–38. o.) — 2.4 *Suspension Modes* (Heave, Roll, Pitch, Warp, T-bar), 2.5 *Movement Control Mechanisms* (anti-features, conventional vs. decoupled), 2.6 *Decoupled Suspensions in FS* (Mercedes-AMG One, FS csapatok), 2.7 *FS Rules*, 2.8 *Multibody Simulation*
  3. *Suspension Geometry and Mode-Decoupling Architecture* (39–58. o.) — Hardpoint-iterációk, 3.7 *Bellcrank Layout & Anti-Tension Device*, 3.8 *Motion-Ratio Framework of the Decoupled Architecture*
  4. *Elastic and Damping Definition* (59–92. o.) — 4.1–4.5 Aero-alapú heave/roll rugóméretezés, anti-dive/anti-squat, 4.6 *Quarter-Car & 7-DOF Modal Model*, 4.7 *Damping Definition* (elérhető csillapítási tényezők, roll-csillapítás elosztása), 4.8–4.9 Tranziens válasz és kombinált rugóút, 4.10 *The Case for the Decoupled Architecture* (elérhető merevség- és csillapítástér)
  5. *Multibody Model and Kinematic Verification* (93–114. o.) — ADAMS/Car modell, $MR$- és merevség-ellenőrzés, 5.5 *Decoupling Efficiency* és egykerekes bukkanó (*single-wheel input*), 5.6–5.9 RC-migráció, camber, bump steer, Ackermann
  6. *Bellcrank Design, Structural Verification and Manufacturing Considerations* (115–136. o.) — Csapágyválasztás, Abaqus VEM feszültség + heave/roll útvonal-merevség + Brown–Miller fáradás
  7. *Monocoque Integration and Compliance Requirements* (137–150. o.) — Packaging, tömeg, 7.2 *Compliance Budget*, 7.3 *Sensitivity to Attachment Stiffness* (zárt alakú ride-rate érzékenység, compliance steer/camber)
  8. *Results, Comparative Analysis and Discussion* (151–160. o.) — Összehasonlítás a hagyományos FSFEUP03-mal (tömeg, komplexitás, állíthatóság, korlátok)
  9. *Conclusions and Future Work* (161–164. o.)
  - *Appendices A–G* (169–203. o.): B: Aero-térképek (egyenes + Skidpad roll-érzékenység), C–D: 7-DOF modális mátrixok összeállítása és MATLAB implementáció, E: Rocker tervezési terhelések levezetése, F: ADAMS/Car entitások.

---

### D2. Xu, H., Xu, J., Cui, X., Zhou, Y., Sun, X., & Wang, Z. (2025) — *Handling stability analysis of decoupling suspension for formula racing*
- **Kiadó / Folyóirat:** *Bulletin of the Polish Academy of Sciences: Technical Sciences*, Vol. 73, No. 3, Article e153829, 2025. DOI: `10.24425/bpasts.2025.153829` (Shandong University of Technology, Kína).
- **Terjedelem:** 12 oldal (szövegalapú PDF, 5.19 MB).
- **Szakmai összefoglaló:** Lépcsős tengelyen (*stepped shaft*) alapuló, hagyományos himbakar nélküli mechanikus pitch/heave–roll szétválasztó elrendezés FSAE versenyautóhoz. Mindkét oldalon egy-egy kétkarú lépcsős tengely közvetíti a pushrod-elmozdulást egy vízszintesen elhelyezett (pitch/heave) és egy ferdén beépített (roll) rugóstaghoz. Az ADAMS/Car kinematikai optimalizálással $\pm 30\text{ mm}$ kerékút mellett a nem aktív rugóstag hosszváltozása (keresztcsatolási hiba) elöl 0.04–0.06 mm-re, hátul 0.04–0.06 mm-re csökken. A teljes járműmodell állandósult kanyarodási ($R = 9.125\text{ m}$) és szlalom ($10\text{ m}$ bójatávolság, $45\text{ km/h}$) teszteken 84.04/100 összpontszámot ér el; a valós pályateszt (MPU-6050 giroszkóp) jó egyezést mutat a legyezési szögsebességben ($0.91g$ mért vs. $1.03g$ szimulált csúcs oldalgyorsulás).
- **Főbb fejezetek:**
  1. *Introduction* (1–2. o.) — Szakirodalmi áttekintés (ARB, 3. rugó, lépcsős tengelyes szétválasztás)
  2. *Decoupled Suspension Scheme and Design* (2–5. o.) — 2.1 Lépcsős tengelyes kinematikai elv (pitch vs. roll), 2.2 ADAMS/Car szétválasztási vizsgálat ($\pm 30\text{ mm}$), 2.3 Bekötési pontok és kerékgeometria
  3. *Establishment of Full Vehicle Model* (5–6. o.) — Kormányzás, Hoosier abroncs, teljes járműparaméterek
  4. *Simulation and Evaluation of Vehicle Handling Stability Test* (6–9. o.) — 4.1 Állandósult körpálya ($R = 9.125\text{ m}$), 4.2 Szlalom ($10\text{ m}$), 4.3 Objektív pontozás
  5. *Verification of Real Vehicle Test* (10–11. o.) — MPU-6050 pályamérés, szlalom yaw-rate és max. $a_y$ validáció
  6. *Conclusions* (11. o.)

---

### D3. Ventura Lecha, M. (2025) — *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater*
- **Intézmény:** Escola Tècnica Superior d'Enginyeria Industrial de Barcelona (ETSEIB – UPC), Bachelor's Degree Thesis in Industrial Technology Engineering (GETI), témavezető: Lluís Roger Casals, 2025. január 20. (BCN eMotorsport, CAT17x).
- **Terjedelem:** 113 oldal (szövegalapú PDF, 33.55 MB).
- **Szakmai összefoglaló:** Teljes körű mechanikus roll–heave szétválasztott FS futómű tervezése és optimalizálása. Fekete-dobozos (*black-box*) optimalizálást alkalmaz mind a lengőkar-, mind a bellcrank-kinematikára; tárgyalja az *anti-tension* szerkezetet, a Multimatic modális roll és heave csillapítókat, az egyéni modális áttételeket ($MR_{\text{heave}}, MR_{\text{roll}}$), valamint a rendszer hátrányait (komplexitás, kombinált rugóút-korlát, csomagolás, merevségeloszlás-változás). A 7. fejezetben lengőkar-csőátmérő rugalmassági (camber/toe compliance) és bellcrank topológia-optimalizálást végez. A 8. fejezetben 7-DOF tranziens Simulink modellel optimalizálja a roll- és heave-csillapítók szelepelését (VC01/VC03, kompresszió/húzás fokozatok) a kanyarbejárati/kijárati tranziens LLTD és a bólintási lengések minimalizálására.
- **Főbb fejezetek és függelékek:**
  1. *Introduction* (10–11. o.)
  2. *General Vehicle Dynamics Concepts* (12–30. o.) — Abroncs, geometria, keresztirányú terhelésátadás, aero-egyensúly
  3. *Heave-Roll Decoupled Suspension System* (31–41. o.) — 3.1 Működési elv, elemek (anti-tension, Multimatic), $MR$-ek; 3.2 Előnyök (egyéni $MR$, hangolhatóság, független roll/pitch csillapítási tényezők — 7-DOF összehasonlítás); 3.3 Hátrányok (komplexitás, rugóút, csomagolás, merevségeloszlás)
  4. *CAT17x Suspension Concept* (42–45. o.) — Követelményrendszer és tervezési munkafolyamat
  5. *Steady-State Vehicle Dynamics* (46–52. o.) — Heave/pitch dinamika, anti-features, roll-tengely, roll-merevség és elosztás, kombinált rugóút-igény
  6. *Kinematics* (53–70. o.) — 6.1 Lengőkar-kinematika fekete-dobozos optimalizálása; 6.2 Bellcrank-kinematika optimalizálása, modális $MR(z,\varphi)$ görbék
  7. *Mechanical Design* (71–80. o.) — 7.1 Lengőkar-terhelések, cső-compliance optimalizálás, betétek és bekötések; 7.2 Rugóválasztás, előfeszítés, bellcrank terhelések és topológia-optimalizálás
  8. *Transient Vehicle Dynamics* (81–95. o.) — 8.1 Damper $F\text{–}v$ modell és Simulink implementáció; 8.2 Roll damper frekvencia-elemzés és tranziens LLTD (kanyarbejárat/kijárat); 8.3 Heave damper pitch frekvencia-elemzés és bólintás-csillapítás
  9–14. *Planification, Budget, Impact, Conclusions, Future Work* (96–105. o.)
  - *Appendices A–D* (106–113. o.): 7-DOF egyenletek levezetése, CAT17x első/hátsó kinematikai és bellcrank-eredmények.

---

### D4. Carlomagno, F. (2020) — *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications*
- **Intézmény:** Politecnico di Torino, Master's Degree Course in Automotive Engineering, témavezetők: Prof. Alessandro Vigliani és Prof. Enrico Galvagno, 2020. december.
- **Terjedelem:** 142 oldal (szövegalapú PDF, 11.35 MB).
- **Szakmai összefoglaló:** Átfogó elméleti és szimulációs monográfia a passzív hidraulikusan összekapcsolt futóművekről (*Hydraulic Interconnected Suspensions — HIS*). Az 1. fejezet enciklopédikus taxonomiát ad a mechanikus (Citroën 2CV, Allison, ARB, F1 3. elem, Mercedes-AMG Project One), hidropneumatikus (Moulton Hydragas) és hidraulikus rendszerekről (Hawley 1927, Zapletal Balanced Suspension, Fontdecaba 2002, Smith & Walker KCM, **AMZ ETH Zürich 2017 Formula Student 4-módusú passzív hidraulikus futómű**, Tenneco Kinetic KDSS & H2, McLaren Proactive Chassis Control, WRC/Dakar és F1 FRIC), valamint összefoglalja az ideális és valós hidraulikus modellezési egyenleteket és kísérleti eredményeket. A 2–4. fejezetek egy teljes folyadékmechanikai–mechanikai (Simscape) HIS-modellt építenek fel (kettős működésű munkahengerek, gázakkumulátorok, szelepek, csővezetékek, központi emelőkar a lágy warp-módushoz és első–hátsó roll-elosztáshoz), amelyet VI-CarRealTime járműmodellel ko-szimulál szabványos manőverekben (gyorsítás, állandósult kanyarodás, sine-steer, step-steer, fishhook, szinuszos útgerjesztés, egykerekes bukkanó) és köridő-szimulációban. Az A függelék teljes mátrixos levezetést ad a kinematikai, merevségi és összekapcsolt csillapítási mátrixokra.
- **Főbb fejezetek és függelék:**
  1. *Introduction* (9–38. o.) — 1.1 Négy futómű-módus (Heave, Pitch, Roll, Warp), Ortiz-féle osztályozás; 1.2 Alkalmazások (1.2.1 Mechanikus, 1.2.2 Hidropneumatikus, 1.2.3 HIS: Zapletal, Fontdecaba, Smith–Walker KCM, AMZ FS, Kinetic KDSS/H2, McLaren PCC, FRIC); 1.3 Irodalmi modellezés (1.3.1 Ideális összekapcsolás, 1.3.2 Hidraulikus rendszermodellezés); 1.4 Kísérleti eredmények
  2. *Suspension Modelling* (39–50. o.) — 2.1 Összekapcsolási elrendezés; 2.2 Simscape modell (hidraulikus kör, pitch/heave rugó–damper, központi emelőkar, teljes modell)
  3. *Simulation Environment* (51–75. o.) — VI-CarRealTime járműmodell, roll-rugó és roll-damper definiálása, Simscape–VI-CarRealTime integráció és alapmanőverek
  4. *Results* (76–120. o.) — Step-steer, Fishhook, szinuszos útgerjesztés, jobb oldali egykerekes bukkanó (*right bump*), 4.5 Köridő-szimuláció (*Lap-time simulation*) konvencionális vs. HIS összevetéssel
  5. *Conclusions* (121–123. o.)
  - *Appendix A: System Modelling* (124–136. o.) — A.1 Kinematikai alrendszer, A.2 Merevségi mátrix-formuláció és roll-merevség, A.3 Csillapítási és összekapcsolt csillapítási mátrix.

---

## 3. Kiegészítő kereszthivatkozási források az alapkönyvtárból (`Könyvek/`)

Az alábbi, az I. és II. kötetben már indexelt alapkönyvek közvetlenül támogatják a III. kötet modális, hidraulikus és optimalizálási levezetéseit:
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Ch. 8.2–8.8 (*Interconnected Suspensions, Inerter, Proportional vs. Non-Proportional Damping, Modal Nodes*).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), Ch. 4.10–4.13 (*Roll and Pitch Springing, Z-bar, Hydraulic/Gas Springs, Damper Valving, Thermal Capacity & Friction*).
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, 3.4.4 (*Tenneco Kinetic*) és 3.6.2 (*Citroën hidraktív / hidropneumatikus gázrugózás*).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, Ch. 16 (*Ride & Roll Rates*), Ch. 18 (*Load Transfer*), Ch. 21 (*Ride & Dampers*).
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed* (*Ground Effect, Ride-Height & Rake Sensitivity*).
- **Newey, A. (2017):** *How to Build a Car* (*Third Spring/Heave Damper, Kerb Compliance & Aero-Platform Control*).
