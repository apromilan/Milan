# III. kötet — Mélységi Audit és Szétválasztott (*Decoupled*) Futómű-Bővítési Terv
*(Comprehensive Gap & Depth Audit + 4-Batch Deepening Plan for Volume III)*

> **Audit hatóköre:** A `Suspension_Design_Handbook/Volume_III_Decoupled_Hydraulic/chapters/` könyvtár mind a **10 elkészült fejezetének** (`V3_Ch01`–`V3_Ch10`, összesen ~1 636 sor / ~226 KB) szigorú, graduális tankönyvi + gyakorlati Formula Student tervezési kézikönyv szintű átvizsgálása a **10 pontos mérnöki ellenőrzőlista** alapján.
> **Clean-Room & Konvenció garancia:** Az audit és a tervezett bővítések kizárólag a III. kötet fejezeteire, az I–II. kötet nómenklatúrájára és a `Könyvek Decoupled/` (Peixoto 2026, Ventura Lecha 2025, Xu et al. 2025, Carlomagno 2020) forrásaira épülnek, egységes ISO 8855 konvencióban ($+X$ előre, $+Y$ balra, $+Z$ felfelé, $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$). A hidraulikus (HIS) fejezetek érintetlenek és zökkenőmentesen integráltak maradnak.

---

## 1. Jelenlegi állapotfelmérés (`Volume_III_Decoupled_Hydraulic/chapters/`)

| Fejezet | Fájlnév | Terjedelem | Fő erősség | Fő mélységi hiányosság (Decoupled fókusz) |
|---|---|---:|---|---|
| **Ch01** | `V3_Ch01_modal_foundations_taxonomy.md` | 262 sor (42.7 KB) | Erős elméleti alapok ($\mathbf{T}_m$, Ortiz, 4-sarkos korlátok, T2.2–IN7) | Jól kidolgozott, csak kisebb kereszthivatkozás-frissítés kell |
| **Ch02** | `V3_Ch02_mechanical_decoupled_kinematics.md` | 179 sor (23.9 KB) | 6-MR definíciók, $\eta_{\text{dec}}$, 2. rendű jacking, súrlódási ellipszis | **Hiányzik:** 3D Rodrigues + Newton–Raphson kinematikai megoldó; *anti-tension* erőfolyam/holtjáték/dyno-adapter/előjel-váltó simítás; egyéni roll-$MR$ matematikai levezetése; végállás/féltengely-ütközés |
| **Ch03** | `V3_Ch03_modal_dynamics_compliance.md` | 170 sor (20.4 KB) | 7-DOF mátrixok, $\zeta_h \le 0.524$, Castigliano *Compliance Budget* | **Hiányzik:** 6-DOF csonkállvány/bellcrank forgó-vektoros terheléslevezetés; tűgörgős vs. ferde hatásvonalú vs. gömbcsukló súrlódásnyomaték + HRC táblázat; CFRP cső $EA/L$ + ragasztott betét nyíróhossz; $195\text{ mm}$ pivot-kar levezetés és compliance-steer tenzor |
| **Ch04** | `V3_Ch04_hydraulic_circuits_fluid_thermo.md` | 164 sor (21.9 KB) | Teljes HIS folyadékmechanika, $R\text{–}I\text{–}C$, $\beta_{\text{eff}}$, kavitáció | Érintetlen marad; csupán az FS dugattyúfelület-skálázás ($1.5\text{–}3.5$ vs. $4\text{–}8\text{ cm}^2$) összehangolása Ch08-cal |
| **Ch05** | `V3_Ch05_modal_damping_transient.md` | 116 sor (17.0 KB) | Tömör összefoglaló: LUT, 2× heave-erő, DSSV, szlalom-csúcs, 10 Hz warp | **Túl tömör!** Hiányzik a tranziens $\text{LLTD}(t)$ nyomatékfelbontás-levezetése, a $\dot{\varphi}=0$ szlalom-ugrás egzakt fizikája és a shim-stack vs. DSSV szelephidraulika |
| **Ch06** | `V3_Ch06_aero_warp_packaging_fs.md` | 206 sor (35.1 KB) | Aero-keretek, Skidpad plató, CLT, tömegmérleg, segédrugó | Bővítendő: orrkúp/pedáldoboz/kilátási sablon függőleges geometriai trade-off + futamközi roll-állíthatósági összehasonlító mátrix |
| **Ch07** | `V3_Ch07_modal_sweetspot_selection.md` | 144 sor (24.3 KB) | Elérhető terek, Pareto-formuláció, $\Delta t_{\text{net}}$ és 5 veszteségi küszöb | Megfelelő mélységű; kisebb hivatkozás-igazítás az új esettanulmányra |
| **Ch08** | `V3_Ch08_stiffness_accumulator_opt.md` | 140 sor (21.9 KB) | Mechanikus és hidraulikus NLP, $(P_0, V_0)$ tervezési ablak | Bővítendő: teljes csavarrugó Goodman/összeülés-ellenőrzés, bilineáris segédrugó teljes levezetés, HIS skálázás harmonizálása Ch04-gyel |
| **Ch09** | `V3_Ch09_damping_rocker_topology_opt.md` | 146 sor (21.4 KB) | 2-lépcsős EUSAMA, 16D DEFT-Funnel, alacsony $h_{RC}$, DAA vs. Multilink | Jól strukturált; a 3D kinematikai megoldóval (Ch02) összekötve teljes lesz |
| **Ch10** | `V3_Ch10_closed_loop_verification_validation.md` | 109 sor (17.0 KB) | V-modell, Monte Carlo, ADAMS/Car, Brown–Miller, pályateszt-mátrix | **Hiányzik:** Teljes végigszámolt numerikus FS tervezési esettanulmány (*Design Cookbook*) + szétválasztott-specifikus **Hibamód- és Pályaszéli Diagnosztikai Táblázat** |

---

## 2. 10-pontos mérnöki ellenőrzőlista — Audit mátrix

| # | Ellenőrzési terület (Checklist Item) | Állapot | Érintett fejezet(ek) | Pontos hiányosságok (*Gaps*) |
|---|---|---|---|---|
| **1** | **Mechanikus topológiák és 3D kinematikai szintézis** | `SHALLOW / NEEDS EXPANSION` | Ch01, Ch02, Ch09 | Hiányzik a 3D Rodrigues-forgatásmátrixos + 2-lépcsős Newton–Raphson pushrod-hossz kényszerhurok és analitikus Jakobi; a stepped-shaft (Xu et al. 2025) torziós/csomagolási mechanikája rövid; hiányzik a pushrod vs. pullrod + 4WD agymotor strukturált összevetés. |
| **2** | ***Anti-tension* szerkezetek és roll-damper mechanika** | `SHALLOW / NEEDS EXPANSION` | Ch02, Ch05, Ch10 | Hiányzik a lebegő gyűrűs + párhuzamos rudas *anti-tension* kétirányú erőfolyam-elemzése (holtsáv vs. lépcsős erőugrás), a $\varphi=0$ numerikus simítás ($\tanh$), a vezetőrúd-kihajlás/akadás (*binding*) elemzése és a **dyno-próbapadi adapterezés** kihívása. |
| **3** | **6-MR keretrendszer és nemlineáris görbeformálás** | `SHALLOW / NEEDS EXPANSION` | Ch02 | A definíciók és a 2-es szorzó megvannak, de hiányzik a pushrod-karhossz ($L_P, L_H, L_R$) + $F_{pr}/F_w$ kompromisszum egzakt levezetése és az egyéni roll-$MR$ görbeformálás ($\frac{dMR_{r,i}}{dz_i}>0$) jacking- és $\text{LLTD}$-eltolási egyenlete. |
| **4** | **Parazita keresztcsatolás, szimmetria és kombinált rugóút** | `SHALLOW / NEEDS EXPANSION` | Ch02, Ch08 | Az $\eta_{\text{dec}}$, a 2. rendű parabola vs. 1. rendű aszimmetria és a súrlódási ellipszis **jól fedett**; hiányzik viszont a **külső végállás-ütköző (*external bump-stop*) és féltengely-kihúzódási (*driveshaft plunge*)** gyakorlati ellenőrzési eljárás. |
| **5** | **Rugóméretezés, előfeszítés, segédrugók és pályaszéli állíthatóság** | `SHALLOW / NEEDS EXPANSION` | Ch06, Ch08 | Hiányzik a teljes csavarrugó-ellenőrzés (blokkhossz, $10\text{–}15\%$ clash-tartalék, Goodman nyírófeszültség, ID $\ge 34\text{ mm}$), a bilineáris segédrugó átmeneti elmozdulás-levezetése, valamint a **4 pályaszéli roll-állítási stratégia** (rugócsere vs. többfuratos bellcrank vs. ARB + rugó nélküli roll-damper vs. előfeszítés) kvantitatív mátrixa. |
| **6** | **7-DOF modális dinamika, csillapítási plafon és warp-kockázat** | `SHALLOW / NEEDS EXPANSION` | Ch01, Ch03 | A $\mathbf{T}_7$ összeállítás és a számszerű plafon ($\zeta_h \le 0.524$) megvan, de hiányzik a $\mathbf{K}, \mathbf{C}$ blokkok teljes kifejtése a rugózatlan kerék-ugrálási csatolásokra, valamint a $\zeta_{h,\max}(\mu, \kappa)$ analitikus 2-DOF bizonyítása. |
| **7** | **Nemlineáris szelepelés és tranziens kanyarodás/fékezés** | `SHALLOW / NEEDS EXPANSION` | Ch05, Ch09 | **Ch05 túl tömör!** Hiányzik a tranziens $\text{LLTD}(t)$ egzakt nyomatékfelbontási levezetése ($t \to 0^+$ csillapító-dominancia, $\tau_{\text{LLTD}} \approx 0.2\text{ s}$), a szlalom $\dot{\varphi}=0$ erőugrásának ($\Delta M_\varphi = (c_{\text{reb}}-c_{\text{comp}})\dot{\varphi}$) analitikája és a shim-stack ($P_{\text{crack}}$, bleed) vs. DSSV szelephidraulika. |
| **8** | **Merevség-vezérelt gépészeti tervezés, csapágyak, VEM és fáradás** | `SHALLOW / NEEDS EXPANSION` | Ch03, Ch06, Ch10 | **HIÁNYZIK a teljes 6-DOF csonkállvány- és bellcrank-terheléslevezetés** (G-G-V + $3.5g$ bukkanó, $m_{NSM}\mathbf{a}$, IC-tengely körüli nyomaték, iteratív forgó-geometriás erővektor-hurok)! Hiányzik a 3 csapágytípus (tűgörgős vs. ferde hatásvonalú vs. gömbcsukló) kerékre redukált $T_f$ és HRC tűréstáblázata, valamint a 7075-T6 CNC vs. SLM/DMLS (T3.4.4 izotrópia) mélyebb összevetése. |
| **9** | **Monocoque integráció és zárt alakú *Compliance Budget*** | `SHALLOW / NEEDS EXPANSION` | Ch03, Ch06, Ch09 | Hiányzik az orrkúp/pedáldoboz/kilátási sablon függőleges trade-off elemzése; a CFRP cső $EA/L$ + Euler-kihajlás + ragasztott betét nyíróhossz ($L_{\text{bond}}$) levezetése; a $195\text{ mm}$ bellcrank-tengely emelőkar-szabálya ($t_j = 2.581/2.774$) és a camber/toe compliance-tenzor ($5000\text{ N/mm}$ bump-steer határral). |
| **10** | **Végigszámolt FS tervezési munkafüzet (*Cookbook*) és hibadiagnosztika** | `MISSING` | *(Új melléklet szükséges)* | **Teljesen hiányzik** egy elejétől végéig kiszámolt numerikus Formula Student szétválasztott futómű-példa (aerotérkép $\to$ 6-MR $\to$ rugók/segédrugó/damperek $\to$ 6-DOF terhelés & csapágy $\to$ compliance $\to$ MBS), valamint a **Hibamód- és Pályaszéli Diagnosztikai Táblázat**. |

---

## 3. Tervezett 4-lépcsős (*4-Batch*) bővítési terv

A tömörödés elkerülése érdekében a bővítést **4 tiszta, önállóan verifikálható csomagban (Batch)** hajtjuk végre (csomagonként 1–2 fejezet, szükséges kiegészítő MATLAB forráskinyeréssel a `Könyvek Decoupled/`-ból, különösen Peixoto App. E terhelési eseteihez és Ch. 6.2 csapágy-méretezéséhez):

### **1. csomag (*Batch 1*) — Kinematika, *Anti-Tension* és 6-MR mélyítés (`V3_Ch02`) — [KÉSZ / DONE]**
- **Célfájl:** `V3_Ch02_mechanical_decoupled_kinematics.md` (bővítés: ~180 sor $\to$ ~360–420 sor).
- **Beépítendő tartalom (Checklist #1, #2, #3, #4):**
  - **2.2.1 bővítés:** Lépcsős tengelyes (*stepped-shaft*) torziós merevség és elrendezés + Pushrod vs. Pullrod + 4WD agymotor döntési táblázat.
  - **Új 2.2.3 alfejezet:** Teljes 3D kinematikai megoldó (Rodrigues-forgatásmátrix, 2-lépcsős Newton–Raphson pushrod-kényszer + analitikus Jakobi, véges differenciás $MR$-számítás és roll-szög korrekció).
  - **2.2.2 bővítés:** Külső *anti-tension* keret kétirányú szabadtest-ábrája, nulla-átmeneti holtsáv vs. erőugrás, vezetőrúd-kihajlás/akadás, Simulink $\operatorname{sgn}(\varphi)$ + $\tanh(\varphi/\varphi_\epsilon)$ simítás és **dyno-próbapadi adapterezés**.
  - **2.3.2–2.3.3 bővítés:** Pushrod-karhossz ($L_P, L_H, L_R$) + $F_{pr}/F_w$ kompromisszum levezetése; az egyéni roll-$MR$ görbeformálás jacking- és dinamikus $\text{LLTD}$-eltolási egyenletei.
  - **2.4.2 bővítés:** Külső végállás-ütköző (*external bump-stop*) méretezési elv és féltengely-kihúzódási (*driveshaft plunge*) / kerék-monocoque ütközés-ellenőrzési protokoll.

### **2. csomag (*Batch 2*) — 7-DOF dinamika, nemlineáris szelepelés és tranziens hangolás (`V3_Ch03` 1. fele + `V3_Ch05`)**
- **Célfájlok:** `V3_Ch03_modal_dynamics_compliance.md` (3.2–3.3. alfejezet) és `V3_Ch05_modal_damping_transient.md` (~116 sor $\to$ ~260–300 sor).
- **Beépítendő tartalom (Checklist #6, #7):**
  - **Ch03 (3.2–3.3):** A $7\times 7$-es $\mathbf{K}, \mathbf{C}$ mátrixok rugózott–rugózatlan csatolási blokkjainak teljes kiírása + a 2-DOF csillapítási plafon ($\zeta_{h,\max}(\mu, \kappa)$) analitikus levezetése.
  - **Ch05 (5.1.3 bővítés):** *Shim-stack* (bleed, $P_{\text{crack}}$, nagysebességű *blow-off*) vs. Multimatic *DSSV* tolattyús szelephidraulika részletes működése.
  - **Ch05 (5.2.1–5.2.3 bővítés):** A tranziens $\text{LLTD}(t)$ egzakt nyomatékfelbontási levezetése ($t \to 0^+$ csillapító-dominancia, $\tau_{\text{LLTD}} \approx 0.2\text{ s}$); a szlalom $\dot{\varphi}=0$ átmeneti erőugrásának ($\Delta M_\varphi = (c_{\text{reb}} - c_{\text{comp}})\dot{\varphi}$) és negatív $\text{LLTD}$-meredekségének analitikus bizonyítása; aszimmetrikus fékezési bólintás (első bump vs. hátsó rebound blokkolási kockázat).

### **3. csomag (*Batch 3*) — Merevség-vezérelt gépészeti tervezés, 6-DOF terhelések, csapágyak, rugók és monocoque compliance (`V3_Ch03` 2. fele + `V3_Ch06` + `V3_Ch08`)**
- **Célfájlok:** `V3_Ch03` (3.4. alfejezet), `V3_Ch06` (6.3. alfejezet), `V3_Ch08` (8.1.2 & 8.2.1).
- **Kiegészítő MATLAB forráskinyerés:** Peixoto (2026) Ch. 6.2 (csapágy-súrlódás levezetés) és App. E (25 terhelési eset / 6-DOF csonkállvány- és bellcrank-erők).
- **Beépítendő tartalom (Checklist #5, #8, #9):**
  - **Ch03 (3.4 bővítés):** Teljes **6-DOF csonkállvány- és bellcrank-terheléslevezetés** (G-G-V + $3.5g$ bukkanó, $m_{NSM}\mathbf{a}$, IC-tengely nyomaték, iteratív forgó-geometriás erővektor-hurok); **3 csapágytípus összehasonlító táblázat + $T_f$ kerékre redukált súrlódás-levezetés** (tűgörgős vs. ferde hatásvonalú vs. gömbcsukló, HRC 58–62 tengelykeménység, koaxialitás); 7075-T6 CNC vs. SLM/DMLS (FS Rule T3.4.4 izotrópia, T6 vs. T73 eloxálás); CFRP cső $EA/L$ + Euler-kihajlás + ragasztott betét nyíróhossz ($L_{\text{bond}}$); $195\text{ mm}$ pivot-kar levezetés és camber/toe compliance-tenzor ($5000\text{ N/mm}$ küszöb).
  - **Ch06 (6.3 bővítés):** Orrkúp / pedáldoboz-sablon / 95. percentilis pilóta kilátási geometria trade-off + **4 pályaszéli roll-állítási stratégia** kvantitatív összehasonlító táblázata.
  - **Ch08 (8.1.2 & 8.2.1 bővítés):** Teljes csavarrugó Goodman/blokkhossz/ID-ellenőrzés + bilineáris segédrugó átmeneti elmozdulás-levezetés + **HIS FS dugattyúfelület-skálázás harmonizálása** Ch04-gyel ($MR$-függő skálázás: $MR=1$ vs. $MR=2$).

### **4. csomag (*Batch 4*) — Új dedikált függelék: Végigszámolt FS Szétválasztott Futómű Tervezési Munkafüzet & Diagnosztikai Kézikönyv (`V3_AppA_fs_decoupled_design_cookbook.md`)**
- **Új célfájl:** `Suspension_Design_Handbook/Volume_III_Decoupled_Hydraulic/chapters/V3_AppA_fs_decoupled_design_cookbook.md` (és rövid kereszthivatkozás beillesztése `V3_Ch10` végére).
- **Beépítendő tartalom (Checklist #10):**
  - **A.1 Végigszámolt Formula Student tervezési esettanulmány (*End-to-End Worked Cookbook*):** Konkrét $275\text{ kg}$-os aero-FS autó ($C_L A = 3.67\text{ m}^2$, $16"$ Hoosier, $T = 1.20\text{ m}$, $L = 1.53\text{ m}$) teljes, számszerűsített végigszámolása 8 egymásra épülő lépésben: (1) Aero-keretek $\to K_r, K_w, \text{AD}, \text{AL}$; (2) 6-MR & bellcrank karhosszak; (3) Heave/roll/segédrugó & Wahl-ellenőrzés; (4) Damper erőigény, 7-DOF csillapítási plafon & EUSAMA/LLTD klikkek; (5) 6-DOF bellcrank terhelési eset & tűgörgős csapágy súrlódás-ellenőrzés; (6) Castigliano Compliance Budget ($K_{\text{links}}, K_{\text{att}}, \text{toe compliance}$); (7) Kombinált rugóút & végállás-ellenőrzés; (8) ADAMS/Car + dyno + pályateszt elfogadási összefoglaló.
  - **A.2 Hibamód- és Pályaszéli Diagnosztikai Táblázat (*Failure Modes & Trackside Diagnostics Guide*):** 14–16 konkrét, szétválasztott futóműre specifikus hibajelenség (pl. szlalom erőcsúcs, kerékvető-elpattogás, egyenetlen bal/jobb dőlés, kirugózási koppanás, magas kis-sebességű stiction, első szárny leérés féktávon, compliance steer instabilitás, parazita heave-emelkedés) $\to$ szétválasztott-specifikus gyökérok $\to$ gyors műhely/telemetria diagnosztika $\to$ pontos mérnöki javítás.
