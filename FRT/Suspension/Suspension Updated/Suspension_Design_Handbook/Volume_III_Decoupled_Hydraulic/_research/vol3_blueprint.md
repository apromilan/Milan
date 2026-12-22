# III. kötet — Mester Tervrajz (*Volume III Blueprint — Véglegesített 10 fejezetes szerkezet*)
## Szétválasztott (*Decoupled*) és Hidraulikus (*Hydraulic Interconnected*) Futóművek — Elmélet, Modellezés és Optimalizálási Módszertan

> **Szerep és moduláris felépítés:** Jelen kötet a `Suspension_Design_Handbook/` könyvtárban elkészült **I. kötet (Általános Futómű-elmélet, 1–9. fejezet)** és **II. kötet (Független Optimalizálási Módszertanok, 1–10. fejezet)** önállóan is kiadható, graduális (MSc+) szintű folytatása. A szerkezet három tisztán szétválasztható részre tagolódik (**0. rész: Bevezetés & Modális Alapok**, **I. rész: Elmélet — I. kötet tükör**, **II. rész: Optimalizálás — II. kötet tükör**).
>
> **Folytonosság és jelölésrendszer:** 100%-ban megtartja az I–II. kötet [nomenclature.md](../../_research/nomenclature.md) ISO 8855 koordinátarendszerét ($+X$ előre, $+Y$ balra, $+Z$ felfelé), kiegészítve a zéró ütközésű [vol3_nomenclature_addendum.md](vol3_nomenclature_addendum.md) modális és hidraulikus jelölésekkel.
>
> **Clean-Room garancia:** A teljes III. kötet kizárólag a `Könyvek Decoupled/` elsődleges forrásaira ([decoupled_literature_index.md](decoupled_literature_index.md): Peixoto 2026, Ventura Lecha 2025, Xu et al. 2025, Carlomagno 2020), a `Könyvek/` releváns alapkönyveire, valamint az I. kötet (`Ch01`–`Ch09`) és II. kötet (`V2_Ch01`–`V2_Ch10`) anyagára támaszkodik — a régi MATLAB kódbázisok, kód-dokumentációk és az I. kötet 10. fejezetének érintése nélkül.

---

## Kötelező 10 fejezetes szerkezet és fájlnév-leképezés

| Rész | Fejezet | Fájlnév (`Volume_III_Decoupled_Hydraulic/chapters/`) | Angol referencia-cím |
|---|---|---|---|
| **0. rész** | **1. fejezet** | `V3_Ch01_modal_foundations_taxonomy.md` | *Modal Foundations, Four-Corner Limits and Taxonomy of Decoupled & Hydraulic Suspensions* |
| **I. rész** | **2. fejezet** | `V3_Ch02_mechanical_decoupled_kinematics.md` | *Kinematics of Mechanical Decoupled Suspensions and the Six-Motion-Ratio Framework* |
| **I. rész** | **3. fejezet** | `V3_Ch03_modal_dynamics_compliance.md` | *7-DOF Modal Dynamics, Series Tire Limits and Structural Compliance Budget* |
| **I. rész** | **4. fejezet** | `V3_Ch04_hydraulic_circuits_fluid_thermo.md` | *Hydraulic Interconnected Suspensions: Circuit Topologies, Fluid Mechanics and Thermodynamics* |
| **I. rész** | **5. fejezet** | `V3_Ch05_modal_damping_transient.md` | *Modal Damping, Non-Linear Valve Dynamics and Transient Load Transfer* |
| **I. rész** | **6. fejezet** | `V3_Ch06_aero_warp_packaging_fs.md` | *Aerodynamic Platform Control, Warp-Tire Interaction and FS Packaging Realities* |
| **II. rész** | **7. fejezet** | `V3_Ch07_modal_sweetspot_selection.md` | *Track-Dependent Modal Sweet Spot and Quantitative Architecture Selection* |
| **II. rész** | **8. fejezet** | `V3_Ch08_stiffness_accumulator_opt.md` | *Modal Stiffness, Spring Sizing and Hydraulic Accumulator Optimization* |
| **II. rész** | **9. fejezet** | `V3_Ch09_damping_rocker_topology_opt.md` | *Modal Damping, Black-Box Rocker and Topology (DAA vs. Multilink) Synergy Optimization* |
| **II. rész** | **10. fejezet** | `V3_Ch10_closed_loop_verification_validation.md` | *Closed-Loop Design Workflow, Multibody/Simscape Verification and Track Validation* |

---

# 0. RÉSZ — Bevezetés és Modális Alapok (*Introduction & Modal Foundations*)

## 1. fejezet (`V3_Ch01_modal_foundations_taxonomy.md`): Modális alapok, a négy-sarkos futómű korlátai és a szétválasztott / hidraulikus futóművek taxonómiája
*(Modal Foundations, Four-Corner Limits and Taxonomy of Decoupled & Hydraulic Suspensions)*

### 1.1 Négy-módusú dekompozíció és a Fontdecaba-mátrix
- **1.1.1** A 4 kerék $\leftrightarrow$ 4 módus (Heave, Pitch, Roll, Warp) csatolási probléma és ortogonális bázistranszformáció ($\mathbf{q}_m = \mathbf{T}_m \mathbf{z}_w$)
- **1.1.2** A Fontdecaba-féle modális merevségi/csatolási mátrix és az Ortiz-féle kerékpár-összekapcsolási mátrix (*anti-synchronous* Z-bar vs. *anti-oppositional* U-bar)
- **1.1.3** A 4-sarkos futómű matematikai korlátai: merevségi alsó határ ($K_\varphi \ge \tfrac{1}{4} K_h T^2$, ARB-val csak felfelé növelhető!) és a **feltörhetetlen csillapítási egyenlőség** ($c_\varphi = \tfrac{1}{2} c_h T^2$ / nincs „anti-roll damper”!)

### 1.2 Teljes architektúra-taxonómia: mechanikus, hibrid és hidraulikus rendszerek
- **1.2.1** Mechanikus szétválasztott rendszerek: 3-elemű (sarok + 3. heave/roll elem), 2-módusú mechanikus himbakaros (*bellcrank* + *anti-tension* / T-bar / Z-bar, AMG Project One), valamint lépcsős tengelyes (*stepped-shaft*, vízszintes + ferde rugóstag)
- **1.2.2** Hibrid folyadék–mechanikai rendszerek (központi úszó emelőkaros / KCM koncepciók) és 4-módusú passzív HIS-architektúrák: **AMZ ETH Zürich FS**, Smith–Walker KCM, Tenneco Kinetic H2 & KDSS, McLaren Proactive Chassis Control (PCC), F1 FRIC, Moulton Hydragas, Zapletal, Fontdecaba

### 1.3 Formula Student szabályzati keretrendszer szétválasztott és hidraulikus futóművekre
- **1.3.1** FSG / FSAE szabályzati pontok szisztematikus elemzése: **T2.2** (rugóút $\ge 50.8\text{ mm}$), **T2.5** (kormányzás/ütközés), **T2.9** (kerékrögzítés/csomagolás), **T3.4** (monocoque bekötések és SES), **T10** (nyomástartó edények / gázakkumulátorok / hidraulikus vezetékek biztonsága), **IN7** (gépátvételi / *tilt & scrutineering* ellenőrzés)

- **(a) I–II. kötet kereszthivatkozások:** I. kötet 1.1.3, 6.3, 7.1; II. kötet 8.1, 9.1.
- **(b) Pontos egyenletek:** $\mathbf{T}_m$, Fontdecaba-mátrix, $K_\varphi \ge \tfrac{1}{4}K_h T^2$, $c_\varphi = \tfrac{1}{2}c_h T^2$, Ortiz-mátrix.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 1.1* (Ortiz kerékpár-csatolási mátrix), *Táblázat 1.2* (Teljes architektúra-taxonómia + FS szabályzati mátrix T2.2–IN7); *Ábra 1.1* (4 módus + 4-sarkos merevségi kúp és csillapítási kényszergörbe).
- **(d) Források:** Carlomagno (2020, Ch. 1.1–1.2, App. A.2); Peixoto (2026, Ch. 2.4–2.7, 4.10); Ventura Lecha (2025, Ch. 3.1); Xu et al. (2025, Sec. 1–2.1); Guiggiani (2014, Ch. 8.8); Dixon (1996, Ch. 4.10); Kőfalusi (2014, 3.4.4, 3.6.2).

---

# I. RÉSZ — Első Elvekből Felépített Elmélet és Fizika (*Volume I Mirror*)

## 2. fejezet (`V3_Ch02_mechanical_decoupled_kinematics.md`): Mechanikus szétválasztott futóművek kinematikája és a hat-áttételes (*Six-Motion-Ratio*) keretrendszer
*(Kinematics of Mechanical Decoupled Suspensions and the Six-Motion-Ratio Framework)*

### 2.1 Aszimmetrikus bellcrank vs. lépcsős tengelyes (*stepped-shaft*) elrendezések és kétirányú roll-megoldások
- **2.1.1** Aszimmetrikus kettős himbakaros (*bellcrank*) elrendezés vs. lépcsős tengelyes (*stepped-shaft*) elrendezés 3D kinematikai összehasonlítása
- **2.1.2** *Anti-tension* szerkezet (egyirányú csavarrugó kétirányú szimmetrikus roll-feszítése) vs. integrált kétirányú roll-csillapító (pl. Multimatic roll damper)

### 2.2 A hat-áttételes (*Six-Motion-Ratio*) keretrendszer és virtuális munka
- **2.2.1** A hat modális és egyéni Motion Ratio pontos definíciója (párhuzamos heave, ellentétes roll, bal/jobb egyéni heave és roll $MR$-ek) és virtuális munka elve: $K_w = 2 K / MR^2$ (vagy tengelyszintű $WR = 2 K / MR^2$ skálázás konvenció-egyeztetéssel!)
- **2.2.2** Egyéni roll-$MR$ görbeformálás (*individual roll-MR shaping*) a kívánt progresszivitás és szimmetria eléréséhez

### 2.3 Szétválasztási hatásfok, másodrendű elasztikus jacking és kombinált rugóút-határok
- **2.3.1** Szétválasztási hatásfok ($\eta_{\text{dec}} > 98\%$) és parazita hosszváltozás ($\varepsilon_{\text{xtalk}} \le 0.04\text{–}0.06\text{ mm}$) elemzése párhuzamos, ellentétes és egykerekes gerjesztésnél
- **2.3.2** Másodrendű elasztikus jacking (*2nd-order elastic jacking*): nemlineáris szögelfordulásból eredő heave-erő kanyarodás közben
- **2.3.3** Kombinált súrlódási ellipszis alapú rugóút-határok (*combined friction-ellipse travel limits*): egyidejű aero-heave + fékezés + kanyarodás + bukkanó burkolója

- **(a) I–II. kötet kereszthivatkozások:** I. kötet 6.1–6.2, 9.2–9.3.
- **(b) Pontos egyenletek:** 6-MR definíciók, virtuális munka $WR = 2K/MR^2$, $\eta_{\text{dec}}$, 2. rendű jacking Taylor-kifejtése, kombinált rugóút-ellipszis.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 2.1* (Bellcrank + anti-tension vs. integrált roll damper vs. stepped-shaft); *Ábra 2.1* (Mechanizmus-sémák), *Ábra 2.2* (6-MR görbék, $\eta_{\text{dec}}$ és 2. rendű jacking MATLAB szimulációja).
- **(d) Források:** Peixoto (2026, Ch. 3.7–3.8, 4.3, 4.9.1, 5.3–5.5); Ventura Lecha (2025, Ch. 3.1, 3.3.2, 6.2); Xu et al. (2025, Sec. 2.1–2.2).

---

## 3. fejezet (`V3_Ch03_modal_dynamics_compliance.md`): 7-DOF modális dinamika, soros gumiabroncs-korlátok és szerkezeti rugalmassági keret (*Compliance Budget*)
*(7-DOF Modal Dynamics, Series Tire Limits and Structural Compliance Budget)*

### 3.1 Blokk-diagonális 7-DOF modális dinamika ($\mathbf{M}, \mathbf{C}, \mathbf{K}$)
- **3.1.1** A 7-DOF járműmodell blokk-diagonális $\mathbf{M}, \mathbf{C}, \mathbf{K}$ mátrixainak levezetése: 3 rugózott módus (heave, pitch, roll) + 4 rugózatlan kerék-ugrálási módus (szimmetrikus és antiszimmetrikus párok)
- **3.1.2** Sajátfrekvenciák és sajátvektorok: a heave–pitch alrendszer és a roll–warp alrendszer teljes szétcsatolása

### 3.2 Soros gumiabroncs-korlátok és a modális csillapítási plafon
- **3.2.1** Soros gumiabroncs-merevség ($K_{\text{tire}}$) vesztesége és „túlélési hányada” heave és roll módusban
- **3.2.2** A modális csillapítási plafon ($\zeta_h \le 0.52$ korlát véges $K_{\text{tire}}$ mellett!) és a **warp-jellegű kerék-ugrálási csillapítás kockázata** $c_\varphi$-n keresztül (hogyan csillapítja a roll-út az antiszimmetrikus kerék-ugrálást, és mi történik túl lágy vagy túl kemény $c_\varphi$ esetén?)

### 3.3 Merevség-vezérelt bellcrank-tervezés és zárt alakú szerkezeti Compliance Budget
- **3.3.1** Merevség-vezérelt (*stiffness-driven*) vs. feszültség-vezérelt bellcrank-méretezés (miért a roll-útvonal lehajlása dominál a $\sigma_{\text{vM}}$ és a fáradás felett?)
- **3.3.2** Zárt alakú szerkezeti rugalmassági keret (*closed-form compliance budget*): rúd-tengelyirányú rugalmasság, csapágy-rugalmasság, bellcrank-merevség és monocoque bekötési merevség ($K_{\text{attach}}$, pl. 19 400 / 25 900 N/mm a $<2\%$ ride-rate veszteséghez)
- **3.3.3** Lengőkar- és bekötés-rugalmasság hatása a camber- és toe-compliance-re ($\text{deg/kN}$)

- **(a) I–II. kötet kereszthivatkozások:** I. kötet 3.2, 5.1–5.2; II. kötet 5.1–5.2.
- **(b) Pontos egyenletek:** 7-DOF blokk-diagonális $\mathbf{M}, \mathbf{C}, \mathbf{K}$, soros $K_{\text{tire}}$ csillapítási plafon ($\zeta_h \le 0.52$) analitikus levezetése, zárt alakú $\Delta K_r / K_r$ vs. $K_{\text{attach}}$ képlet, camber/toe compliance tenzor.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 3.1* (7-DOF módusok + compliance budget felosztás); *Ábra 3.1* (Modális csillapítási plafon $\zeta_h(c_h)$ és kerék-ugrálási $\zeta_{\text{hop}}$ görbe), *Ábra 3.2* (Zárt alakú ride-rate és camber/toe compliance érzékenység $K_{\text{attach}}$ függvényében).
- **(d) Források:** Peixoto (2026, Ch. 4.5–4.7, 6.1.3, 6.4.6, 7.2–7.3, App. C–D); Ventura Lecha (2025, Ch. 7.1.2, App. A); Carlomagno (2020, App. A.2–A.3).

---

## 4. fejezet (`V3_Ch04_hydraulic_circuits_fluid_thermo.md`): Hidraulikusan összekapcsolt futóművek: körtopológiák, folyadékmechanika és termodinamika
*(Hydraulic Interconnected Suspensions: Circuit Topologies, Fluid Mechanics and Thermodynamics)*

### 4.1 Hidraulikus körtopológiák és csatolt mechanikai–hidraulikus egyenletek
- **4.1.1** Roll-síkú H2 és KDSS, hibrid folyadék–mechanikai rendszer központi úszó emelőkarral (*central floating lever arm*), valamint 4-módusú passzív FDE (*AMZ ETH Zürich*) körtopológiája
- **4.1.2** Folytonossági egyenletek, dugattyú-felületarány ($\alpha_A = A_a / A_p$, rúd-aszimmetria hatása!) és a csatolt mechanikai–hidraulikus közönséges differenciálegyenlet-rendszer (ODE)

### 4.2 Gázakkumulátorok termodinamikája és hidraulikus impedancia-analógia
- **4.2.1** Politróp nitrogén-gázakkumulátorok ($P V^n = \text{const}$): izotermikus ($n=1.0$) vs. adiabatikus ($n=1.4$), nemlineáris rugómerevség $K_{\text{acc}}(x)$ és előtöltési méretezés ($P_0, V_0, P_{\text{sys}}$)
- **4.2.2** Lamináris csőveszteség (Hagen–Poiseuille, $R_H$) vs. turbulens fojtásveszteség ($\Delta P \propto Q^2$) és az **$R\text{–}I\text{–}C$ hidraulikus impedancia-analógia** ($R_H$ ellenállás, $I_H$ folyadék-tehetetlenség, $C_H$ kapacitás)

### 4.3 Valós hidraulikus nemidealitások: kompresszibilitás, súrlódás, termikus drift és kavitáció
- **4.3.1** Effektív kompressziós modulus ($\beta_{\text{eff}}$: olaj $\beta_{\text{oil}}$ + tömlőtágulás $\beta_{\text{hose}}$ + bezárt levegő $\alpha_{\text{air}}$)
- **4.3.2** Munkahenger tömítéssúrlódás (Stribeck + Coulomb + nyomásfüggő tag) és termikus nyomás-/hasmagasság-drift ($\Delta T_{\text{gas}}, \Delta T_{\text{oil}}$)
- **4.3.3** Kavitációs mechanika ($P \le P_{\text{vap}}$) és nagysebességű **250–370 bar-os kerékvető-nyomáscsúcsok** (*kerb pressure spikes*) fizikája és szerkezeti következményei

- **(a) I–II. kötet kereszthivatkozások:** I. kötet 4.2, 5.2 (folyadékmechanika és termodinamika 100%-ban új).
- **(b) Pontos egyenletek:** $\mathbf{Q} = \mathbf{A}_H \dot{\mathbf{z}}_w$, $\alpha_A = A_a/A_p$, csatolt mechanikai–hidraulikus ODE, $K_{\text{acc}}(x)$, $Z_H(j\omega) = R_H + j\omega I_H + (j\omega C_H)^{-1}$, $\beta_{\text{eff}}(P, \alpha_{\text{air}}, \beta_{\text{hose}})$, Stribeck-súrlódás, kavitációs és nyomáscsúcs-becslés.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 4.1* (H2, hibrid úszókaros, AMZ 4-módusú FDE összehasonlítás), *Táblázat 4.2* (Parazita jelenségek és 250–370 bar terhelési esetek); *Ábra 4.1* (Körtopológiák és $R\text{–}I\text{–}C$ analógia), *Ábra 4.2* ($K_{\text{acc}}(x)$ és $\beta_{\text{eff}}(P,\alpha_{\text{air}})$), *Ábra 4.3* (Kerékvető-ütés nyomáscsúcs és kavitációs alsó határ időtartománybeli szimulációja).
- **(d) Források:** Carlomagno (2020, Ch. 1.2.2–1.3.2, Ch. 2.1–2.2, Ch. 4.4, App. A); Dixon (1996, Ch. 4.8, 4.11); Kőfalusi (2014, 3.4.4, 3.6.2).

---

## 5. fejezet (`V3_Ch05_modal_damping_transient.md`): Modális csillapítás, nemlineáris szelepdinamika és tranziens terhelésátadás
*(Modal Damping, Non-Linear Valve Dynamics and Transient Load Transfer)*

### 5.1 Sajátérték-követés, nemlineáris damper-modellezés és központi heave-erőigény
- **5.1.1** Pontos komplex sajátérték-követés (*exact eigenvalue tracking*) vs. modális projekciós hiba (*modal projection error*) nem-arányos csillapítás esetén
- **5.1.2** Sebesség-transzformációs + táblázatos (*velocity-transformation + lookup-table*) modellezés nemlineáris, aszimmetrikus (bump/rebound) modális csillapítókra
- **5.1.3** A központi heave-csillapító **megduplázott erőigénye** (mindkét kerék terhelését egyetlen egység viseli!) és szelepelési architektúrák: lemezrugós szelepcsomag (*shim stack*) vs. Multimatic **DSSV** (*Dynamic Suspensions Spool Valve*) tolattyús szelepek

### 5.2 Tranziens LLTD-szabályozás, kanyarbejárat/kijárat, szlalom és fékezési pitch
- **5.2.1** A tranziens $\text{LLTD}(t)$ érzékenysége az első/hátsó roll-csillapítás elosztására (hogyan állítható be független kanyarbejárati és kanyarkijárati egyensúly a heave/pitch módus érintése nélkül?)
- **5.2.2** Szlalom erőcsúcsok (*slalom force spikes*) és fékezési bólintás-túllövés (*braking pitch overshoot*) elemzése 7-DOF tranziens szimulációban

### 5.3 Hidraulikus ~10 Hz-es rugózatlan warp-rezonancia és rotációs warp-csillapítás
- **5.3.1** Miért alakul ki zéró warp-merevségű hidraulikus rendszereknél egy csillapítatlan, **~10 Hz-es rugózatlan warp-rezonancia**?
- **5.3.2** A rotációs warp-csillapító (*rotary warp damper* — AMZ-megoldás) és a belső fojtások szerepe a warp-oszcilláció elfojtásában a lágy statikus warp-módus megőrzése mellett

- **(a) I–II. kötet kereszthivatkozások:** I. kötet 8.1–8.2; II. kötet 9.1–9.2.
- **(b) Pontos egyenletek:** Komplex sajátérték-feladat vs. modális projekció hibája, sebesség-transzformációs nemlineáris damper-egyenlet, tranziens $\text{LLTD}(t)$ képlet, ~10 Hz-es warp-módus sajátfrekvencia-levezetése.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 5.1* (Shim-stack vs. DSSV spool valve és modális csillapítási stratégiák); *Ábra 5.1* (Tranziens $\text{LLTD}(t)$ 3 roll-damper elosztásra és fékezési pitch-túllövés), *Ábra 5.2* (Hidraulikus ~10 Hz warp-rezonancia csúcsa rotációs warp-damper nélkül vs. warp-damperrel).
- **(d) Források:** Peixoto (2026, Ch. 4.6–4.8, 4.10.3); Ventura Lecha (2025, Ch. 3.2.3, Ch. 8.1–8.3); Carlomagno (2020, Ch. 1.2.3, 3.3.2, 4.2–4.4, App. A.3); Dixon (1996, Ch. 4.11–4.13); Guiggiani (2014, Ch. 8.6–8.8).

---

## 6. fejezet (`V3_Ch06_aero_warp_packaging_fs.md`): Aerodinamikai platformkontroll, warp–gumiabroncs kölcsönhatás és FS csomagolási realitások
*(Aerodynamic Platform Control, Warp-Tire Interaction and FS Packaging Realities)*

### 6.1 Aerodinamikai platformkontroll és elmozdulás-keretek
- **6.1.1** Aerodinamikai elmozdulás-keretek ($\delta_{\text{clr}}, \delta_{\text{aero}}$), fékezési bólintás okozta $\text{CoP}$-vándorlás és a **Skidpad roll-aerotérkép platója** (*roll aeromap plateau*, $\Delta C_L A(\varphi)$)
- **6.1.2** Független heave/pitch és roll platformkontroll előnye a hagyományos futóművel szemben nagy $C_L A$-jú FS autón

### 6.2 Warp-erő elimináció és keresztirányú terhelésátadás (*Cross Load Transfer — CLT*)
- **6.2.1** Warp-erő elimináció vs. kerékvetős / dőlt kanyar közbeni alulkormányozottsági eltolódás (*kerbed/banked mid-corner understeer shift*)
- **6.2.2** Keresztirányú terhelésátadás (*Cross Load Transfer — CLT*) elmélete és érzékenysége a warp-merevségre és a kormányszögre

### 6.3 Formula Student csomagolási, tömeg- és üzemeltetési realitások
- **6.3.1** Monocoque függőleges csomagolás és **pilóta kilátási vonalak** (*driver sightlines* — orrkúp/bulkhead feletti elhelyezés korlátai!)
- **6.3.2** Tömegmérlegek, topológia-optimalizált additív/CNC bellcrankok, **segédrugók (*helper springs*)** szerepe a rugó-előfeszítés és kirugózás-biztosítás terén
- **6.3.3** Hidraulikus üzemeltetési realitások: vákuumos légtelenítés (*bleeding*), tömítettség/szivárgás, nyomásvesztés-felügyelet és versenyhétvégi megbízhatóság

- **(a) I–II. kötet kereszthivatkozások:** I. kötet 4.1–4.2; II. kötet 1.3, 6.2.
- **(b) Pontos egyenletek:** $\delta_{\text{clr}} / \delta_{\text{aero}}$ egyensúly, $\Delta F_{z,\text{warp}}$ és $\text{CLT}$ formuláció, segédrugó kétfokozatú merevsége.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 6.1* (Teljes FS tömeg-, csomagolási, kilátási és üzemeltetési mérleg); *Ábra 6.1* (Skidpad roll-aerotérkép és kerékvetős kanyarodási $F_z(t)$ / CLT-zavar összehasonlítása).
- **(d) Források:** Peixoto (2026, Ch. 4.1–4.5, 6.3–6.5, 7.1, 8.3, App. B); Ventura Lecha (2025, Ch. 2.3.2, 3.3, 4.1, 7.2); Carlomagno (2020, Ch. 1.1, 4.3–4.5); Katz (1995); Newey (2017).

---

# II. RÉSZ — Független Optimalizálási Módszertanok (*Volume II Mirror*)

## 7. fejezet (`V3_Ch07_modal_sweetspot_selection.md`): Pályafüggő modális Sweet Spot és kvantitatív architektúra-választási módszertan
*(Track-Dependent Modal Sweet Spot and Quantitative Architecture Selection)*

### 7.1 Elérhető modális terek és Pareto-frontok FS versenyszámokon
- **7.1.1** Elérhető $(K_h, K_\varphi)$ merevségi régiók és elérhető $(\zeta_h, \zeta_\varphi)$ csillapítási tartományok kvantitatív összevetése
- **7.1.2** Hasmagasság-RMS ($\sigma_{h_{\text{ride}}}$) vs. dinamikus kerékterhelés-RMS ($\sigma_{\Delta F_z}$) Pareto-frontok FS versenyszámokon (Skidpad, Autocross, Endurance, Acceleration) és ISO A–C út-PSD / kerékvető szcenáriókon

### 7.2 Kvantitatív döntési módszertan 5 architektúrára és a veszteségi küszöbök
- **7.2.1** Tömeg-, súrlódás- és termikus drift-kompenzált döntési módszertan 5 architektúrára: (1) 4-sarkos + ARB, (2) 3-elemű, (3) 2-módusú mechanikus decoupled, (4) 2-módusú roll-síkú HIS, (5) 4-módusú passzív HIS
- **7.2.2** Explicit kvantitatív kritériumok arra, hogy **mikor veszít nettó teljesítményt** a szétválasztott vagy hidraulikus rendszer Formula Studentben (alacsony $C_L A$, magas $\Delta m$, csapágy-/tömítéssúrlódás, légtelenítési és termikus kockázat)

- **(a) I–II. kötet kereszthivatkozások:** II. kötet 1.1–1.4, 2.1–2.3.
- **(b) Pontos optimalizálási formulációk:** Pareto-front $(\sigma_{h_{\text{ride}}}, \sigma_{\Delta F_z})$, tömeg-kompenzált nettó köridő-egyenleg $\Delta t_{\text{net}}$.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 7.1* (5 architektúra kvantitatív FS döntési mátrixa és veszteségi küszöbei); *Ábra 7.1* (Elérhető $(K_h, K_\varphi)$ és $(\zeta_h, \zeta_\varphi)$ terek + Pareto-frontok), *Ábra 7.2* ($\Delta t_{\text{net}}$ hőtérkép $C_L A$ vs. $\Delta m / F_{\text{fric}}$ síkon).
- **(d) Források:** Peixoto (2026, Ch. 4.10, Ch. 8.2–8.4); Ventura Lecha (2025, Ch. 3.2–3.3); Carlomagno (2020, Ch. 4.5, Ch. 5); Xu et al. (2025, Sec. 4–5).

---

## 8. fejezet (`V3_Ch08_stiffness_accumulator_opt.md`): Modális merevség, rugóméretezés és hidraulikus akkumulátor-optimalizálás
*(Modal Stiffness, Spring Sizing and Hydraulic Accumulator Optimization)*

### 8.1 Célérték-kaszkád vs. közvetlen többcélú optimalizálás mechanikus rendszerekre
- **8.1.1** Aero-kényszer alapú célérték-kaszkád (*aero-constraint target cascade*) vs. közvetlen többcélú numerikus optimalizálás; CFD- és roll-gradiens érzékenységelemzés
- **8.1.2** Mechanikus döntési változók ($K_h, K_r, MR_h, MR_r, \text{AD}, \text{AL}$), csavarrugó- és **segédrugó (*helper spring*)** optimalizálása kombinált rugóút-, felülés- és előfeszítési kényszerekkel

### 8.2 Hidraulikus paraméter- és akkumulátor-optimalizálás
- **8.2.1** Hidraulikus döntési változók ($A_{\text{wheel}}, A_{\text{central}}, P_0, V_0, n$ és központi emelőkar-áttétel) optimalizálása aero-squat + kerékvető-elnyelés célfüggvényre
- **8.2.2** Kavitációs nyomáspadló ($P_{\min} > P_{\text{vap}} + \Delta P_{\text{safe}}$), csúcsnyomás-korlát ($P_{\max} \le P_{\text{rated}}$) és termikus drift-korlát integrálása az optimalizálásba

- **(a) I–II. kötet kereszthivatkozások:** II. kötet 5.3, 6.2–6.3, 8.2.
- **(b) Pontos optimalizálási formulációk:** Mechanikus és hidraulikus NLP-feladatok (döntési változók, $J$, egyenlőtlenségi kényszerek, érzékenységi gradiensek).
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 8.1* (Mechanikus és hidraulikus merevség-optimalizálási összefoglaló); *Ábra 8.1* ($(P_0, V_0)$ és $(A_{\text{wheel}}, A_{\text{central}})$ megengedhető tervezési ablak kavitációs és csúcsnyomás-korlátokkal).
- **(d) Források:** Peixoto (2026, Ch. 4.1–4.5, 4.9); Ventura Lecha (2025, Ch. 5.1–5.2, 7.2); Carlomagno (2020, Ch. 2.1–2.2, 3.3.1).

---

## 9. fejezet (`V3_Ch09_damping_rocker_topology_opt.md`): Modális csillapítás, fekete-dobozos himbakar- és topológia-szinergia (DAA vs. Multilink) optimalizálása
*(Modal Damping, Black-Box Rocker and Topology (DAA vs. Multilink) Synergy Optimization)*

### 9.1 Kétlépcsős nemlineáris modális csillapítás-optimalizálás
- **9.1.1** **1. lépcső:** Frekvencia-chirp **EUSAMA Pareto-optimalizálás** a rugózatlan kerék-ugrálási korláttal ($\zeta_{\text{hop}} < 1$) és anti-kavitációs nyomáspadlóval
- **9.1.2** **2. lépcső:** Időtartománybeli tranziens $\text{LLTD}(t)$ és fékezési pitch-lépcső (*pitch-step*) finomhangolás (elöl/hátul roll- és heave-szelep fokozatok kiválasztása)

### 9.2 16-változós fekete-dobozos (*DEFT-Funnel*) aszimmetrikus bellcrank-optimalizálás
- **9.2.1** A 16-változós aszimmetrikus bellcrank tervezési tér, kényszerek (löket, ütközés, erőátadási szög) és a **DEFT-Funnel** fekete-dobozos optimalizálási algoritmus formulázása
- **9.2.2** Szétválasztási hatásfok ($\eta_{\text{dec}} \to 100\%$) és cél $MR_{\text{heave}}/MR_{\text{roll}}$ görbék együttes optimalizálása

### 9.3 Kinematikai és topológiai (DAA vs. 5-linkes Multilink) szinergia-optimalizálás
- **9.3.1** Alacsonyabb Roll Center stratégia ($h_{RC}$ csökkentése kisebb jackingért, mert a roll-elem átveszi a dőléskontrollt!) és az oldalirányú RC-migráció ($\Delta y_{RC}$) kontrollja
- **9.3.2** Bekötési pont orientáció-optimalizálás (*attachment orientation optimization* — monocoque insert/lengőkar tengelyirányú terhelés) és a DAA vs. 5-linkes Multilink választás újrasúlyozása

- **(a) I–II. kötet kereszthivatkozások:** II. kötet 3.1–3.3, 7.1–7.3, 9.2–9.3.
- **(b) Pontos optimalizálási formulációk:** 2-lépcsős EUSAMA + tranziens LLTD feladat; 16-változós DEFT-Funnel bellcrank szintézis; csatolt $(h_{RC}, \Delta y_{RC}, \text{AD}\%, K_{\text{roll}})$ optimalizálás.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 9.1* (Kinematikai és topológiai célértékek eltolódása 4-sarkos $\to$ decoupled $\to$ HIS); *Ábra 9.1* (EUSAMA Pareto-front $\zeta_{\text{hop}}<1$ korláttal), *Ábra 9.2* (16D bellcrank optimalizálási konvergencia és alacsonyabb $h_{RC}$ jacking-nyereség).
- **(d) Források:** Ventura Lecha (2025, Ch. 6.1–6.2, 7.1.4, 8.2–8.3); Peixoto (2026, Ch. 3.3.2, 4.7, 5.6); Carlomagno (2020, Ch. 3.3.2, 4.2–4.3).

---

## 10. fejezet (`V3_Ch10_closed_loop_verification_validation.md`): Zárt hurkú tervezési munkafolyamat, többtest-/Simscape-verifikáció és pályateszt-validáció
*(Closed-Loop Design Workflow, Multibody/Simscape Verification and Track Validation)*

### 10.1 Paraméteres, célérték-propagáló zárt hurkú tervezési munkafolyamat
- **10.1.1** Teljes, nulláról implementálható paraméteres munkafolyamat (bármely aero-térkép-, abroncs- vagy roll-gradiens célérték-változás automatikusan végigpropagálódik a kinematikán, 7-DOF/Simscape modellen és VEM-en)
- **10.1.2** Többszintű verifikációs mátrix: **7-DOF MATLAB modell $\leftrightarrow$ MSC ADAMS/Car MBS ($\le 4\%$ eltérés, $\eta_{\text{dec}} > 98\%$) $\leftrightarrow$ Simscape–VI-CarRealTime hidraulikus ko-szimuláció $\leftrightarrow$ Abaqus/ANSYS VEM & Brown–Miller fáradásvizsgálat**

### 10.2 Próbapadi és Formula Student pályateszt-validációs protokoll
- **10.2.1** Próbapadi mérések: lengéscsillapító-pad (*bench dyno*), *anti-tension* szerkezet hiszterézis/stiction teszt, hidraulikus próbapad ($\beta_{\text{eff}}$, $\alpha_{\text{air}}$, kavitáció és 250–370 bar ütésállóság), compliance- és 4-post rig teszt
- **10.2.2** Formula Student pályateszt-protokoll: keresztirányú terhelésátadás (**CLT**) mérés, **lézeres kerékösszetartás-mérés (*laser toe*)**, **9.125 m sugarú Skidpad** és **10 m bójatávolságú szlalom** validáció IMU- és hidraulikus nyomástelemetriával

- **(a) I–II. kötet kereszthivatkozások:** II. kötet 10.1–10.2. *(I. kötet 10. fejezete és a régi MATLAB kódok szigorúan kizárva!)*
- **(b) Pontos formulációk:** Többszintű verifikációs hibametrikák, Brown–Miller többtengelyű fáradási élettartam-egyenlet, Monte Carlo robusztusság.
- **(c) Táblázatok és MATLAB ábrák:** *Táblázat 10.1* (Többszintű verifikációs és próbapadi/pályateszt elfogadási mátrix); *Ábra 10.1* (Paraméteres zárt hurkú V-modell folyamatábra), *Ábra 10.2* (Monte Carlo robusztussági eloszlás és szimuláció vs. 9.125 m Skidpad / 10 m szlalom telemetria-összevetés).
- **(d) Források:** Peixoto (2026, Ch. 3.1, 5.1–5.5, 6.4.7, 7–8, App. D–F); Ventura Lecha (2025, Ch. 2.2.3, 2.3.2, 4.3, 6–8); Xu et al. (2025, Sec. 4–5); Carlomagno (2020, Ch. 2–4).
