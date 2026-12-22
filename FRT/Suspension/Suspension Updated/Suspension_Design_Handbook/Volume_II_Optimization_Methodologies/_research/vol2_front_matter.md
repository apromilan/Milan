# Módszertani Útmutató, Jelölésrendszer és Ábrajegyzék

> **Kötet státusz:** Jelen II. kötet (*Önálló Optimalizálási Módszertanok*) kizárólag első elvű járműdinamikai mechanikára és nemzetközi szakirodalomra támaszkodó, teljesen független (*clean-room*) optimalizálási kézikönyv. Az alapvető kinematikai és járműdinamikai levezetésekhez az **I. kötet** (1–9. fejezet) fejezeteire hivatkozik, anélkül hogy azokat megismételné.

---

## 1. Hogyan használjuk a II. kötetet?

Minden egyes optimalizálási fejezet (1–10. fejezet) egységes, ismételhető mérnöki szerkezetet követ, amely közvetlenül alkalmas MATLAB/Simulink vagy tetszőleges MDO (*Multidisciplinary Design Optimization*) tervezőláncba való implementálásra:

1. **Pálya- és versenyszám-specifikus fizikai hajtóerők:** ISO 8608 útfelületi spektrum, Formula Student dinamikus versenyszám-súlyozás (Acceleration, Skidpad, Autocross, Endurance).
2. **Exakt matematikai optimalizálási formuláció:** Döntési változóvektor ($\mathbf{x}$), összetett célfüggvény ($J(\mathbf{x})$), fizikai korlátok ($g_j(\mathbf{x}) \le 0$), normalizálás és robusztussági szűrő ($\mathbb{E}[J] + \lambda\sigma[J]$).
3. **Alternatív célérték-vezérelt levezetés és kritikai összevetés:** Mikor és miért konvergál vagy divergál a klasszikus *top-down* célérték-kaszkád a közvetlen többkritériumú optimalizáláshoz képest.
4. **Lépésről lépésre végrehajtható mérnöki döntési algoritmus:** Iteratív tervezési folyamat, konvergenciakapu és hibakeresési heurisztikák.
5. **Paraméter-érzékenységi és architektúra-összehasonlító táblázatok:** Különös tekintettel a kettős keresztlengőkaros (*Double A-Arm*, DAA) és 5-lengőkaros (*Multilink*, ML) topológiák, valamint a 4-sarkos, 3-damperes és teljesen szétválasztott (*decoupled*) rugó/lengéscsillapító elrendezések csatolt mellékhatásaira.

---

## 2. Egységes koordinátarendszer és fő szimbólumok (ISO 8855)

A II. kötet maradéktalanul az I. kötetben rögzített jobbsodrású, ISO 8855 szerinti jármű-koordinátarendszert és előjelkonvenciókat alkalmazza:

| Tengely / Mennyiség | Jelölés | Pozitív ($+$) irány / fizikai jelentés | Mértékegység |
|---|---|---|---|
| **Hossztengely** | $+X$, $\varphi$ (Roll) | Menetirányba előre; jobb kanyarban a karosszéria balra dől ($\varphi > 0$) | m, $^\circ$ |
| **Kereszttengely** | $+Y$, $\theta$ (Pitch) | Menetirány szerinti balra; fékezéskor az orr süllyed ($\theta > 0$) | m, $^\circ$ |
| **Függőleges tengely** | $+Z$, $\psi$ (Yaw) | Függőlegesen felfelé; balra fordulás $\psi > 0$, $r = \dot{\psi} > 0$ | m, $^\circ$ |
| **Kerékút (*Wheel Travel*)** | $z_w$ | Berugózás (*bump/jounce*): kerék felfelé mozdul a vázhoz képest | mm |
| **Kerékdőlés (*Camber*)** | $\gamma$ | Pozitív: *camber out*; negatív: *camber in* (FS üzemi tartomány) | $^\circ$ |
| **Kerékösszetartás (*Toe*)** | $\delta_{\text{toe}}$ | Pozitív: *toe-out*; negatív: *toe-in* | $^\circ$ |
| **Kerék- és rugózási merevség** | $K_w, K_r, K_{\text{tire}}$ | Kerékmerevség ($K_s/MR^2$), soros *ride rate* és gumiabroncs-merevség | N/mm |
| **Dőlés- és vázmerevség** | $K_\varphi, K_{\text{ARB}}, K_{\text{ch}}$ | Tengely dőlésmerevség, stabilizátor és váz torziós merevsége | Nm/$^\circ$ |
| **Csillapítás és tapadási mutató** | $c_d, c_w, \zeta, A_{RMS}$ | Lengéscsillapító és kerékszintű csillapítás, relatív csillapítás, 2-DOF kerékterhelés-ingadozás | Ns/m, $-$, N/mm |
| **Roll Center és migráció** | $h_{RC}, k_{RC}, \theta_{RA}$ | Roll Center magasság, heave-érzékenység ($dh_{RC}/dz_w$) és roll-tengely dőlése | mm, $-$, $^\circ$ |
| **Terhelésátadási arány** | $\text{LLTD}, \text{TLLTD}$ | Elasztikus, illetve teljes első tengelyre jutó oldalirányú terhelésátadási hányad | % |

---

## 3. Ábrajegyzék (*List of Figures*)

| Ábra | Fejezet | Tartalom |
|---|---|---|
| **V2-1.1. ábra** | 1. fejezet | ISO 8608 térbeli $G_d(n)$ és sebességfüggő időbeli $S_h(f)$ útgerjesztési spektrum |
| **V2-1.2. ábra** | 1. fejezet | Merevség–Rugalmasság *Sweet Spot* U-görbe, Pareto-front és Endurance $(K_w,\zeta)$ kontúrtérkép |
| **V2-2.1. ábra** | 2. fejezet | Célérték-kaszkád vs. Közvetlen vs. Hibrid blokkdiagram és Sobol-érzékenységi indexek |
| **V2-2.2. ábra** | 2. fejezet | Kétkritériumú Pareto-front (determinisztikus vs. robusztus) és Guiggiani MAP / Milliken MMM burkoló |
| **V2-3.1. ábra** | 3. fejezet | Elérhető (KPI, Scrub) tér 10" 4WD agymotoros felniben és $\Delta\gamma(\delta)$: DAA vs. 5-link Multilink |
| **V2-3.2. ábra** | 3. fejezet | Elasztokinematikai *compliance toe/camber* és gömbfej-holtjáték érzékenység: DAA vs. 5-link ML |
| **V2-4.1. ábra** | 4. fejezet | Formula Student nyomtáv-paradoxon: $a_{y,\max}(T)$ vs. $R_{\text{eff}}(T)$ és versenyszám-köridők |
| **V2-5.1. ábra** | 5. fejezet | $K_{\text{ch}}$ csökkenő hozadék töréspont (*knee*) és Lagrange-optimális *Compliance Budget* |
| **V2-6.1. ábra** | 6. fejezet | Guiggiani $(\rho,\eta)$ modális frekvencia-szeparációs térkép és Olley *Flat Ride* bólintás-lecsengés |
| **V2-6.2. ábra** | 6. fejezet | Aero-platform *Travel Budget* sávdiagram és nemlineáris $F_w(z_w)$, $K_w(z_w)$ karakterisztikák |
| **V2-7.1. ábra** | 7. fejezet | *Roll Center* $h_{RC}$ kompromisszum: *Geo Share*, $\varphi$ dőlésszög és *jacking*-emelkedés |
| **V2-7.2. ábra** | 7. fejezet | 2D *Roll Center* migrációs pályák és $h_{RC}(z_w)$ süllyedés: konvencionális DAA vs. opt. DAA vs. 5-link ML |
| **V2-8.1. ábra** | 8. fejezet | Elérhető $(K_{\text{heave}}, K_\varphi)$ tervezési tér és belső kerék talajterhelése ($F_{z,\text{in}}$) kerékvetőn |
| **V2-9.1. ábra** | 9. fejezet | A négy fő lengéscsillapító-architektúra modális erőfolyam-sémája (*Heave/Pitch, Roll, Warp*) |
| **V2-9.2. ábra** | 9. fejezet | Nemlineáris $MR(z_w)$ csillapítási skálázás ($v_{w,\text{knee}}$) és $K_{\text{install}}$ nagyfrekvenciás hatása |
| **V2-9.3. ábra** | 9. fejezet | $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ modális terek és Pareto-front: 4-sarkos vs. 3-damperes vs. *decoupled* |
| **V2-10.1. ábra** | 10. fejezet | Háromszintű beágyazott (*Tri-Level Nested*) Formula Student futómű-optimalizálási architektúra |
| **V2-10.2. ábra** | 10. fejezet | Szekvenciális vs. csatolt fixpont-konvergencia és Monte Carlo robusztussági eloszlás ($N = 4000$) |
