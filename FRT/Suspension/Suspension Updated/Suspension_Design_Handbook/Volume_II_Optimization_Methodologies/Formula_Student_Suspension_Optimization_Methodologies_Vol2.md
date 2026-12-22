<div class="section-break"></div>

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


<div class="chapter-break"></div>

# 1. fejezet: A pálya mint gerjesztés és a merevség–rugalmasság alap-paradoxon
*(Track Excitation Modeling & The Stiffness vs. Compliance Sweet Spot)*

> **Folytonosság az I. kötettel:** Jelen fejezet közvetlenül az I. kötet **1.1.1.** (Formula Student dinamikus versenyszámok), **2.2.2.** (terhelésérzékenység miatti tapadásveszteség), **4.2.1.** (*aero squat* és platformkontroll) és **8.1.2.** (2-DOF negyedautó-modell és $A_{RMS}$ tapadási mutató) alfejezeteire épül. Az ott levezetett alapegyenleteket nem ismételjük meg; helyette első elvekből megválaszoljuk a futómű-optimalizálás legmélyebb alapkérdését: **hol található a mechanikai tapadás (útkövetési rugalmasság) és az aerodinamikai/tranziens platformkontroll közötti matematikai optimum (*Sweet Spot*), és hogyan tolja el ezt a pálya felülete, a kanyartipológia és a versenyszám súlyozása?**

---

## 1.1 Útfelületi spektrális modellezés: PSD, hullámosság és kerékvetők

A futómű-optimalizálás egyik leggyakoribb módszertani hibája, hogy a tervező a járművet tökéletesen sík, végtelen merev talajon optimalizálja — ilyen feltételezés mellett a „minél merevebb, annál jobb” elv mindig nyerne, hiszen zéró útegyenetlenség mellett a merevség növelése büntetlenül csökkenti a vázdőlést ($\varphi$), a bólintást ($\theta$) és az aerodinamikai süllyedést ($\Delta h_{\text{aero}}$). A valós versenypálya azonban **sztochasztikus (véletlen) útegyenetlenségek** és **determinisztikus lokális zavarok** (kerékvetők, aszfalt-illesztések, dilatációs hézagok) szuperpozíciója.

### 1.1.1 Térbeli és sebességfüggő időbeli teljesítményspektrum-sűrűség (ISO 8608 PSD)

A pálya hosszirányú magassági profilja $z_r(x)$ jó közelítéssel stacionárius, ergodikus véletlen folyamatként kezelhető (Guiggiani, 2014, Ch. 8.4, pp. 252–253; Wong, 2001, Ch. 7.3.1). Térbeli teljesítményspektrum-sűrűségét (*Power Spectral Density, PSD*) az ISO 8608 szabvány és a szakirodalom hatványfüggvénnyel írja le:

$$G_d(n) = G_d(n_0) \left(\frac{n}{n_0}\right)^{-w} \quad \left[\frac{\text{m}^2}{\text{ciklus/m}} = \text{m}^3\right]$$

ahol:
- $n = 1/\lambda$ a térbeli frekvencia ($\text{ciklus/m}$, $\lambda$ a hullámhossz),
- $n_0 = 0.1\text{ ciklus/m}$ ($\lambda_0 = 10\text{ m}$) a referencia térbeli frekvencia,
- $G_d(n_0)$ az útérdességi együttható (*road roughness coefficient*),
- $w$ a hullámossági kitevő (*waviness exponent*), tipikusan $w = 2$ (az ISO 8608 szabványos közelítésében; Guiggiani, 2014, Ch. 8.4 szerint a valós mérésekben $w \in [2, 4]$).

Ha a jármű $v$ állandó haladási sebességgel mozog a pályán, a térbeli profil időbeli gerjesztéssé alakul ($h(t) = z_r(vt)$, $f = v \cdot n$). A Parseval-tétel és a változócsere alapján az **időtartománybeli út-PSD** (Guiggiani, 2014, Eq. 8.45–8.49):

$$S_h(f) = \frac{1}{v} G_d\!\left(\frac{f}{v}\right) = G_d(n_0)\, n_0^w \, v^{w-1} \, f^{-w} \quad \left[\frac{\text{m}^2}{\text{Hz}}\right]$$

Standard $w = 2$ hullámosság esetén ez a kifejezés alapvető fizikai felismerésre vezet:

$$S_h(f) = \frac{G_d(n_0)\, n_0^2 \, v}{f^2}$$

1. **Sebességfüggő gerjesztés-erősödés:** $S_h(f) \propto v^{w-1} = v$ — vagyis **kétszeres haladási sebességnél azonos frekvencián kétszeres a gerjesztési teljesítménysűrűség** (az RMS amplitúdó $\sqrt{v}$-vel nő). Egy $v = 28\text{ m/s}$-os nagysebességű kanyarban ugyanaz az aszfalt $2.15\times$ nagyobb gerjesztési energiát közöl a kerékkel adott frekvencián, mint egy $v = 13\text{ m/s}$-os Skidpad-körön!
2. **Fehér zaj a függőleges sebességben:** Mivel a függőleges útsebesség PSD-je $S_{\dot{h}}(f) = (2\pi f)^2 S_h(f) = (2\pi)^2 G_d(n_0) n_0^2 v = \text{konst.}$, az ISO $w = 2$ útprofil a lengéscsillapító számára **szélessávú fehérzaj-sebességgerjesztést** jelent.

| ISO 8608 útosztály | $G_d(n_0)$ [$10^{-6}\text{ m}^3$] | Jellemző motorsport / Formula Student felület | Domináns hatás a futómű-hangolásra |
|---|---:|---|---|
| **A osztály** (*Very Good*) | $16$ | Modern F1/FIA versenypálya, frissen aszfaltozott sima pálya | Aero-platform és tranziens válasz dominál; magas $f_r$ megengedhető |
| **B osztály** (*Good*) | $64$ | Jó minőségű FS versenypálya (pl. Hockenheimring dinamikus zóna, sima beton) | Kiegyensúlyozott mechanikai–aero kompromisszum |
| **C osztály** (*Average / Rough*) | $256$ | Repülőtéri FS betonlapok dilatációs hézagokkal, repedezett aszfalt (tipikus FS tesztpálya / Endurance) | Dinamikus $\sigma_{F_z}$ és kerék-ugrálás dominál; túl kemény rugó súlyos tapadásvesztést okoz |
| **D osztály** (*Poor*) | $1024$ | Erősen egyenetlen utcai/rally aszfalt (FS-ben ritka, extrém határhelyzet) | Csak lágy rugózással és nagy rugóúttal követhető |

### 1.1.2 Hullámhossz-tartományok és determinisztikus kerékvető-gerjesztés

Dixon (1996, Ch. 1.11, pp. 47–50) négy fizikai hullámhossz-tartományra bontja a pálya profilját:
- **Lejtők és emelkedők ($\lambda > 50\text{ m}$):** $v = 20\text{ m/s}$-nál $T > 2.5\text{ s}$ — a jármű kvázistatikus egyensúlyban van, nem gerjeszt dinamikus rezgést.
- **Úthullámok (*undulations*, $\lambda = 1\text{–}50\text{ m}$):** $f = 0.4\text{–}20\text{ Hz}$ — közvetlenül gerjesztik a rugózott tömeg ($f_r \approx 2.5\text{–}4.5\text{ Hz}$ FS-ben) és a rugózatlan tömeg ($f_{\text{unsprung}} \approx 13\text{–}18\text{ Hz}$) sajátmódusait. Ezt a sávot a **futómű rugója és csillapítása** kezeli.
- **Útegyenetlenség (*roughness*, $\lambda = 10\text{ mm–}1\text{ m}$):** $f > 20\text{ Hz}$ — nagyrészt a **gumiabroncs burkoló-rugalmassága (*tire enveloping*)** és függőleges karkaszmerevsége ($K_{\text{tire}}$) szűri ki.
- **Makro- és mikrotextúra ($\lambda < 10\text{ mm}$):** közvetlen dinamikus kerékmozgást nem vált ki, kizárólag a gumi–aszfalt súrlódási mechanizmust (hiszterézis + adhézió) határozza meg.

A sztochasztikus PSD mellett a versenypályákon (és FS Autocross/Endurance íveken) fellépő **kerékvetők (*kerbs*) és betonlap-lépcsők** determinisztikus, egyszeri nagy amplitúdójú impulzusként modellezhetők (pl. $h_{\text{kerb}} = 25\text{–}40\text{ mm}$ magasságú, $L_{\text{kerb}} = 0.3\text{–}0.8\text{ m}$ hosszúságú fél-szinusz vagy trapéz profil):

$$z_{\text{kerb}}(t) = h_{\text{kerb}} \sin\!\left(\frac{\pi v t}{L_{\text{kerb}}}\right), \quad 0 \le t \le \frac{L_{\text{kerb}}}{v}$$

Ennek csúcs-berugózási sebessége $v_{z,\max} = \pi h_{\text{kerb}} v / L_{\text{kerb}}$. Már egy $h_{\text{kerb}} = 30\text{ mm}$-es, $L_{\text{kerb}} = 0.5\text{ m}$-es bukkanó $v = 18\text{ m/s}$-nál $v_{z,\max} \approx 3.4\text{ m/s}$ keréksebességet idéz elő — ez egy nagyságrenddel meghaladja a testkontroll-tartományt ($< 0.1\text{ m/s}$), és a **nagysebességű nyomó-csillapítás (*high-speed compression*)** valamint a rugózatlan tömeg ($m_{NSM}$) kritikus méretezési esete (Cambiaghi & Gadola, 1998, SAE 983023; Newey, 2017).

![V2-1.1. ábra](figures/fig_v2_1_1.png)

**V2-1.1. ábra:** Az ISO 8608 térbeli útegyenetlenség-spektrum $G_d(n)$ (A–D osztályok) és a járműsebességtől függő időbeli gerjesztési spektrum $S_h(f)$ ($v = 10, 20, 30\text{ m/s}$), kiemelve a Formula Student rugózott ($2,5\text{–}4,5\text{ Hz}$) és rugózatlan ($13\text{–}18\text{ Hz}$) sajátfrekvencia-sávjait.

---

## 1.2 Kanyartipológiák és Formula Student versenyszámok dinamikus profilja

A futómű-optimalizálási célfüggvény súlyait nem önkényesen, hanem a jármű tényleges pálya-spektrumából (mely kanyartípusban mennyi időt és pontot nyerhetünk) kell levezetni. Az I. kötet 1.1.1. alfejezetében ismertetett FS versenyszámokat az alábbi **négy alapvető dinamikus kanyartipológiára** bontjuk le:

1. **Lassú, mechanikai tapadás által limitált hajtűkanyar (*Low-Speed Mechanical-Grip Hairpin*):** $R = 4.5\text{–}9\text{ m}$, $v = 7\text{–}13\text{ m/s}$. Az aerodinamikai leszorítóerő elhanyagolható ($F_{z,\text{aero}} < 10\text{–}15\%$ a statikus súlyhoz képest). A teljesítményt szinte kizárólag a **mechanikai tapadás**, a kontaktfolt-terhelés egyenletessége ($\min \sigma_{F_z}$), a belső kerék talajon tartása ($F_{z,\text{inner}} > 0$) és a nagy kormányzási szögű camber-kontroll határozza meg.
2. **Közepes sebességű tranziens szlalom és sikán (*Medium-Speed Transient Slalom / Chicane*):** $v = 13\text{–}20\text{ m/s}$, irányváltási frekvencia $f_{\text{slalom}} = 0.8\text{–}1.5\text{ Hz}$. Itt a jármű nem ér el állandósult állapotot: a teljesítmény korlátja a **roll- és yaw-válasz fáziskésése** ($\phi_{\text{lag}}$), a tranziens terhelésátadás sebessége (*Geo Share* + kis sebességű csillapítás) és a legyezési tehetetlenség ($I_{zz}$). A túl puha futómű „úszik” az irányváltások között.
3. **Nagysebességű, aerodinamika által limitált elnyújtott kanyar (*High-Speed Aero-Limited Sweeper*):** $R = 20\text{–}40\text{ m}$, $v = 22\text{–}30\text{ m/s}$. A leszorítóerő eléri vagy meghaladja a jármű súlyának $50\text{–}100\%$-át. A kritikus korlát a **hasmagasság- és rake-stabilitás** ($\Delta h_{\text{aero}}, \Delta\theta$) a diffúzor-áramlásleválás (*stall*) és a $\text{CoP}$-vándorlás elkerülésére (I. kötet 4.1.2–4.2.1).
4. **Kombinált fékezés/bekormányzás (*Trail-Braking Entry*) és kigyorsítási zóna (*Traction Exit*):** $a_x \in [-1.8g, +1.2g]$ és $a_y \in [0, 1.5g]$ együttesen. Domináns a **hosszirányú pitch-kontroll** (Anti-Dive/Anti-Squat + pitch-merevség) és a kombinált súrlódási ellipszis kihasználása, amely különösen érzékeny az első/hátsó dinamikus kerékterhelés-ingadozásra bukkanós féktávon.

### 1.1. táblázat: Kanyartipológiák és Formula Student versenyszámok fizikai dominancia-mátrixa

| Versenyszám (FSG pontsúly*) | Domináns kanyartipológiák | Jellemző sebesség [$v$] | Mechanikai tapadás súlya ($w_{\text{mech}}$) | Aero-platform súlya ($w_{\text{aero}}$) | Tranziens válasz súlya ($w_{\text{trans}}$) | Kritikus fizikai korlát |
|---|---|---:|---:|---:|---:|---|
| **Skidpad** (75 pt) | Állandósult kis sugarú kör ($R=7.625\text{ m}$) | $12\text{–}14\text{ m/s}$ | **0.65** | 0.15 | 0.20 | Terhelésérzékenység, belső kerék tapadás, camber |
| **Acceleration** (75 pt) | Egyenes gyorsítás ($75\text{ m}$) | $0\text{–}30\text{ m/s}$ | **0.55** | 0.15 | 0.30 (pitch) | Hátsó kerék-ugrálás (*wheel hop*), squat, trakció |
| **Autocross** (100 pt) | Hajtű + szlalom + közepes/gyors ívek | $10\text{–}26\text{ m/s}$ | **0.35–0.50** | **0.20–0.30** | **0.30–0.35** | Irányváltási fáziskésés + pályaérdesség függés |
| **Endurance** (325 pt) | Vegyes pálya + gumikopás/melegedés + egyenetlenség | $12\text{–}28\text{ m/s}$ | **0.45** | **0.30** | **0.25** | Termikus/mechanikai robusztusság, pilóta-magabiztosság |

*\*Megjegyzés: Az FSG dinamikus pontsúlyozásában az Endurance + Autocross együttesen a dinamikus pontok több mint 70%-át adja, ezért egyetlen egyedi versenyszámra (pl. csak Skidpadra) kihegyezett merevség szuboptimális bajnoki eredményt hoz.*

---

## 1.3 A merevség–rugalmasság alap-paradoxon matematikai levezetése (*The Sweet Spot*)

Miért nem választhatunk egyszerre végtelenül merev (tökéletes aero- és camber-platform) és tökéletesen útkövető (zéró $\sigma_{F_z}$) passzív futóművet? A választ három összekapcsolódó első elvű fizikai törvény adja meg.

### 1.3.1 A dinamikus kerékterhelés-variancia ($\sigma_{F_z}^2$) miatti átlagos tapadásveszteség

Az I. kötet 2.2.2. alfejezetében igazoltuk, hogy a gumiabroncs maximális oldalerő-képessége szigorúan konkáv függvénye a normálerőnek ($F_z$):

$$F_{y,\max}(F_z) = \mu_0 F_z \left(1 - k_{\text{ls}} F_z\right) \quad \Longrightarrow \quad \frac{\partial^2 F_{y,\max}}{\partial F_z^2} = -2\mu_0 k_{\text{ls}} < 0$$

Ha egy egyenetlen pályán haladó kerék normálerője egy $\bar{F}_z$ átlagérték körül $F_z(t) = \bar{F}_z + \tilde{F}_z(t)$ módon ingadozik (ahol $\mathbb{E}[\tilde{F}_z] = 0$ és $\mathbb{E}[\tilde{F}_z^2] = \sigma_{F_z}^2$), akkor a másodrendű Taylor-sorfejtés várható értéke (**Jensen-egyenlőtlenség**) pontosan megadja a rezgés miatti **átlagos mechanikai tapadásveszteséget**:

$$\mathbb{E}\!\left[F_{y,\max}(F_z)\right] \approx F_{y,\max}(\bar{F}_z) + \frac{1}{2}\frac{\partial^2 F_{y,\max}}{\partial F_z^2}\bigg|_{\bar{F}_z} \sigma_{F_z}^2 = F_{y,\max}(\bar{F}_z) - \mu_0 k_{\text{ls}}\, \sigma_{F_z}^2$$

A dinamikus kerékterhelés varianciája pedig a 2-DOF negyedautó-modell $H_{F_z}(j\omega) = K_{\text{tire}}(H_{z_2}(j\omega) - 1)$ átviteli függvényéből (I. kötet 8.1.2) és az út időbeli PSD-jéből számítható:

$$\sigma_{F_z}^2(K_w, c_w) = \int_{f_{\min}}^{f_{\max}} \left|H_{F_z}(j 2\pi f;\, K_w, c_w)\right|^2 S_h(f)\, \mathrm{d}f$$

Két alapvető fizikai következmény adódik ebből (Wong, 2001, Ch. 7.2.1, pp. 449–451; Guiggiani, 2014, Ch. 8.3.2, pp. 248–251):
1. **A rugómerevség ($K_w$) növelésének büntetése:** Ahogy $K_w$ nő (közeledve a $K_{\text{tire}}$ gumiabroncs-merevséghez), a rugózott sajátfrekvencia ($f_r$) feljebb tolódik, a futómű átviteli függvénye a $2\text{–}10\text{ Hz}$-es energiadús úthullám-sávban meredeken megnöveli $|H_{F_z}|$-t, így $\sigma_{F_z}^2$ és a tapadásveszteség négyzetesen nő!
2. **Időszakos talajvesztés (*Wheel Hop / Liftoff*):** Ha a $3\sigma_{F_z}$ dinamikus terhelés-ingadozás megközelíti vagy meghaladja az átlagos kerékterhelést ($\sigma_{F_z} / \bar{F}_z > 0.33$), a kerék időszakosan elemelkedik az aszfaltról ($F_z(t) = 0$), ahol a tapadásveszteség már a kvadratikus közelítésnél is meredekebben, katasztrofálisan ugrik meg (Wong, 2001, p. 450).

### 1.3.2 A passzív futómű invariáns pontjai és a Guiggiani-féle optimum-eltérés

Rajamani (2006, Ch. 10.6–10.8 & Ch. 11.2, pp. 306–315) és Guiggiani (2014, Ch. 8.3.1–8.3.2, pp. 247–251) bizonyították, hogy egy 2-DOF passzív futómű frekvencia-átviteli függvényei minden $c_w \in [0, \infty)$ csillapításra áthaladnak bizonyos **fix (invariáns) pontokon**:
- A testgyorsulás (*komfort*) átviteli függvényének $c_{\text{opt}}$ csillapítása zárt alakban (Bourcier de Carbon / Guiggiani, 2014, Eq. 8.41):
  $$c_{\text{opt,komfort}} = \sqrt{\frac{m_1 K_w}{2} \cdot \frac{K_{\text{tire}} + 2 K_w}{K_{\text{tire}}}}$$
  amely figyelemre méltó módon független a rugózatlan tömegtől ($m_{NSM}$), ugyanakkor $K_w$ növelésével növekvő csillapítást követel meg.
- Ezzel szemben a **tapadás-optimalizálás (*road holding*, $\min \sigma_{F_z}$)** esetén a kerékterhelés-átvitel ($|H_{F_z}|$) optimális csillapítása eltér a komfort-optimumtól: nagy rugómerevségű versenyautókon a rugózatlan módus ($f_{\text{unsprung}}$) csillapítása válik dominánssá, és a túl magas csillapítás ($c_w \gg c_{\text{opt}}$) a két rezonancia közötti $5\text{–}10\text{ Hz}$-es sávban **növeli** az ütésátadást (*high-frequency harshness*; Rajamani, 2006, Table 10.1).

### 1.3.3 Platformkontroll, tranziens fáziskésés és pilóta-visszajelzés (*Driver Feel*)

A rugalmasság növelése ($K_w \downarrow$) csökkenti $\sigma_{F_z}$-t, de egyszerre három területen okoz **platformveszteséget**:
1. **Aerodinamikai hasmagasság- és rake-veszteség:** Az I. kötet 4.2.1. alfejezete alapján egy adott $v$ sebességen a sarki aerodinamikai süllyedés $\Delta h_{\text{aero}}(K_w) = F_{z,\text{aero},c}\,(K_w^{-1} + K_{\text{tire}}^{-1})$. Túl lágy $K_w$ esetén $\Delta h_{\text{aero}}$ kimeríti a rugóút-keretet, a diffúzor áramlásleválási zónába (*stall*) kerül, vagy a $\text{CoP}$ hirtelen előrevándorol fékezéskor.
2. **Dőlési camber-veszteség és tranziens fáziskésés:** A kisebb roll-merevség ($K_{\varphi,\text{tot}}$) növeli a vázdőlési gradienst ($\partial\varphi/\partial a_y \uparrow$), csökkenti a roll sajátfrekvenciát ($\omega_{\text{roll}} = \sqrt{K_{\varphi,\text{tot}}/I_{xx,RA}}$), és egy $f_{\text{slalom}}$ frekvenciájú szlalomban növeli a fáziskésést (I. kötet 8.2.3):
   $$\phi_{\text{lag}} = \arctan\!\left(\frac{2 \zeta_{\text{roll}} (\omega_{\text{slalom}} / \omega_{\text{roll}})}{1 - (\omega_{\text{slalom}} / \omega_{\text{roll}})^2}\right)$$
3. **Pilóta-visszajelzés (*Driver Feel*) és határállapot-progresszivitás:** Bár a puszta kvázistatikus modell nem látja, a gyakorlati motorsport-irodalom (Smith, 1978; Milliken & Milliken, 1995, Ch. 21–22) egyértelműen rámutat: egy extrém merev futóművön a jármű **szinte zéró dőléssel és testmozgással** közelíti meg a tapadási határt, majd egyetlen apró útegyenetlenségen hirtelen, figyelmeztetés nélkül elveszíti a kontaktfolt-terhelést (*snappy breakaway*). A pilóta ilyenkor nem tudja a fizikai $99\%$-os határon vezetni az autót — a „komfort” tehát versenyautón nem kényelmi luxus, hanem **mechanikai tapadás + kontrollálható határállapot-információ**.

---

## 1.4 Matematikai optimalizálási feladat és pályasúlyozott célfüggvény

### 1.4.1 Az explicit optimalizálási probléma megfogalmazása

Egy konvencionális (csatolt 4-sarkos) futómű alapvető merevség–csillapítás *Sweet Spot*-ját az alábbi nemlineáris, korlátozott optimalizálási feladat definiálja:

- **Döntési változók:**
  $$\mathbf{x} = \begin{bmatrix} K_w & \zeta \end{bmatrix}^T \quad \left(\text{általánosítva tengelyenként: } [K_{w,F},\, K_{w,R},\, K_{\varphi,\text{ARB},F},\, K_{\varphi,\text{ARB},R},\, \zeta_F,\, \zeta_R]^T\right)$$
- **Pályasúlyozott többkritériumú célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{track}}(\mathbf{x}) = w_{\text{mech}}\, \mathcal{L}_{\text{mech}}(\mathbf{x}) + w_{\text{aero}}\, \mathcal{L}_{\text{aero}}(\mathbf{x}) + w_{\text{trans}}\, \mathcal{L}_{\text{trans}}(\mathbf{x})$$
  ahol a három dimenziótlanított, normalizált veszteségtag:
  $$\mathcal{L}_{\text{mech}}(\mathbf{x}) = \left(\frac{\sigma_{F_z}(K_w, \zeta; v_{\text{ref}}, G_d)}{\sigma_{F_z,\text{ref}}}\right)^2, \qquad \mathcal{L}_{\text{aero}}(\mathbf{x}) = \left(\frac{\Delta h_{\text{aero}}(K_w; v_{\text{ref}})}{\Delta h_{\text{budget}}}\right)^2, \qquad \mathcal{L}_{\text{trans}}(\mathbf{x}) = \left(\frac{\phi_{\text{lag}}(K_w, \zeta)}{\phi_{\text{ref}}}\right)^2 + \left(\frac{\partial\varphi/\partial a_y}{\varphi_{\text{ref}}}\right)^2$$
  és a pályasúlyok összege $w_{\text{mech}} + w_{\text{aero}} + w_{\text{trans}} = 1$ (az 1.1. táblázat szerint).
- **Fizikai és szabályzati kényszerek:**
  1. *Talajkontaktus megőrzése (kerék-ugrálás tiltása):* $3\,\sigma_{F_z}(\mathbf{x}) \le \bar{F}_z \implies \sigma_{F_z}/\bar{F}_z \le 0.33$.
  2. *Aerodinamikai felülés / stall tiltása:* $\Delta h_{\text{aero}}(v_{\max}) + \Delta h_{\text{brake}} + 3\sigma_{z_{\text{susp}}} \le h_0 - h_{\min,\text{stall}}$.
  3. *FS szabályzati rugóút:* $\Delta z_{w,\text{tot}} \ge 50.8\text{ mm}$ ($2\text{ in}$, jounce + rebound).
  4. *Gumiabroncs merevségi plafon (I. kötet 5.1.3):* $K_w \le 0.8\text{–}1.0\, K_{\text{tire}}$ (efölött a ride frekvencia telítődik, és a csillapítatlan gumiabroncs dominál).
  5. *Dőlési és csillapítási tartomány:* $\zeta \in [0.20, 0.90]$, $\partial\varphi/\partial a_y \le 1.5\text{–}2.0^\circ/g$.

### 1.4.2 Kvantitatív esettanulmány: Hogyan tolódik el a *Sweet Spot* versenyszámonként?

Tekintsünk egy reprezentatív Formula Student referenciajárművet ($m = 260\text{ kg}$, $m_{NSM} = 11\text{ kg/sarok}$, $m_1 = 54\text{ kg/sarok}$, $K_{\text{tire}} = 100\text{ N/mm}$, $C_L A = 2.8\text{ m}^2$, $T = 1.20\text{ m}$, $h_{CG} = 270\text{ mm}$, $h_{RC} = 40\text{ mm}$, $I_{xx,RA} = 28\text{ kg}\cdot\text{m}^2$, tipikus FS slick terhelésérzékenység $\mu_0 = 1.75$, $k_{\text{ls}} = 2.0\times 10^{-4}\text{ N}^{-1}$). A 2-DOF frekvenciatartománybeli integrálásból kapott egzakt számértékek az alábbiak:

#### 1.2. táblázat: A kerékmerevség ($K_w$) hatása a dinamikus kerékterhelésre ($\sigma_{F_z}$), a tapadásveszteségre és az aero-süllyedésre ($v = 20\text{ m/s}$, $\zeta = 0.50$)

| $K_w$ [N/mm] | $f_r$ [Hz] | $\sigma_{F_z}$ ISO A [N] | $\sigma_{F_z}$ ISO B [N] | $\sigma_{F_z}$ ISO C [N] | Átl. $\Delta \bar{F}_y$ veszteség (ISO B) | Átl. $\Delta \bar{F}_y$ veszteség (ISO C) | $\Delta h_{\text{aero}}$ ($25\text{ m/s}$) [mm] |
|---:|---:|---:|---:|---:|---:|---:|---:|
| $20$ | $2.80$ | $83.4$ | $166.8$ | $333.5$ | $0.83\%$ | $3.31\%$ | $16.08$ |
| $30$ | $3.29$ | $89.5$ | $179.0$ | $357.9$ | $0.95\%$ | $3.81\%$ | $11.61$ |
| $40$ | $3.66$ | $96.8$ | $193.6$ | $387.3$ | $1.12\%$ | $4.46\%$ | $9.38$ |
| $50$ | $3.95$ | $104.6$ | $209.2$ | $418.3$ | $1.30\%$ | $5.21\%$ | $8.04$ |
| $65$ | $4.30$ | $116.4$ | $232.9$ | $465.8$ | $1.61\%$ | $6.46\%$ | $6.80$ |
| $80$ | $4.57$ | $128.2$ | $256.5$ | $513.0$ | $1.96\%$ | **$7.83\%$** | **$6.03$** |

**Kulcsmegállapítás:** Egyenetlen FS reptéri betonon (ISO C) a kerékmerevség $20 \to 80\text{ N/mm}$-re emelése $62.5\%$-kal csökkenti az aero-süllyedést ($16.1 \to 6.0\text{ mm}$), ugyanakkor a terhelésérzékenységi tapadásveszteséget **$3.31\%$-ról $7.83\%$-ra több mint megduplázza** — miközben $\sigma_{F_z} = 513\text{ N}$ már súlyosan megsérti a $3\sigma_{F_z} \le \bar{F}_z$ kerék-ugrálási határt!

#### 1.3. táblázat: A pályasúlyozott $J_{\text{track}}(K_w, \zeta)$ célfüggvény optimális *Sweet Spot* munkapontjai

| Versenyszám / Pályaprofil | $K_w^*$ [N/mm] | $f_r^*$ [Hz] | $\zeta^*$ [–] | $\sigma_{F_z}$ [N] | $\Delta h_{\text{aero}}$ [mm] | $\phi_{\text{lag}}$ ($1.2\text{ Hz}$) [$^\circ$] |
|---|---:|---:|---:|---:|---:|---:|
| **Skidpad** (ISO B, $v=13\text{ m/s}$) | $29.5$ | $3.27$ | $0.32$ | $139.3$ | $3.2$ | $6.4^\circ$ |
| **Autocross — Sima pálya** (ISO B, $v=18\text{ m/s}$) | $41.0$ | $3.69$ | $0.31$ | $180.1$ | $4.8$ | $5.5^\circ$ |
| **Autocross — Egyenetlen pálya** (ISO C, $v=18\text{ m/s}$) | $25.5$ | $3.09$ | $0.34$ | $319.2$ | $6.8$ | $7.2^\circ$ |
| **Endurance — Vegyes** (ISO C, $v=20\text{ m/s}$) | $28.0$ | $3.20$ | $0.34$ | $341.5$ | $7.8$ | $6.9^\circ$ |
| **Nagysebességű Aero** (ISO A, $v=28\text{ m/s}$) | $\ge 90.0$ | $4.71$ | $0.39$ | $162.4$ | $7.1$ | $5.5^\circ$ |

Az 1.3. táblázat számszerűen bizonyítja a **II. kötet központi tézisét**: egyetlen csatolt 4-sarkos futóműben a sima nagysebességű aero-kanyar ($K_w^* \ge 90\text{ N/mm}$) és az egyenetlen FS Autocross/Endurance ($K_w^* \approx 25\text{–}28\text{ N/mm}$) optimális merevsége között **több mint háromszoros szakadék** tátong! Ez indokolja a későbbi fejezetekben tárgyalt **heave–roll szétválasztást (6., 8. és 9. fejezet)** és a pálya-specifikus hangolhatóságot.

![V2-1.2. ábra](figures/fig_v2_1_2.png)

**V2-1.2. ábra:** A merevség–rugalmasság *Sweet Spot* U-alakú összetett költségfüggvénye ($J_{\text{track}}(K_w)$) ISO B és C útfelületen, a versenyszám-függő $\sigma_{F_z}$–$\Delta h_{\text{aero}}$ Pareto-front, valamint az Endurance $(K_w, \zeta)$ kontúrtérkép a $3\sigma_{F_z} \ge \bar{F}_z$ kerék-ugrálási tiltott zónával.

---

## 1.5 Alternatív célérték-alapú levezetés és kritikus összehasonlítás

A közvetlen sztochasztikus optimalizálás mellett az ipari és motorsport-gyakorlatban elterjedt a **célérték-alapú (*target-driven*) megközelítés** (Milliken & Milliken, 1995, Ch. 16 & 21; Dixon, 1996, Ch. 4.12):
1. Előre rögzítünk egy tapasztalati ride-frekvencia célsávot az aero-szint alapján (pl. nem-aero FS: $f_r = 2.0\text{–}2.5\text{ Hz}$; közepes aero FS: $f_r = 3.0\text{–}3.8\text{ Hz}$; nagy aero: $f_r = 4.0\text{–}5.0\text{ Hz}$).
2. Választunk egy cél-dőlési gradienst ($\partial\varphi/\partial a_y \le 1.0\text{–}1.5^\circ/g$) és egy átlagos csillapítási tényezőt ($\zeta \approx 0.35\text{–}0.55$, vagy Guiggiani-féle $c_{\text{opt}}$).
3. Ezekből zárt formulákkal visszaszámoljuk $K_w$-t és $c_w$-t (I. kötet 5.1.1 és 8.1.1).

### Mikor konvergál és mikor tér el a két módszer?

- **Konvergencia:** Sima pályán (ISO A/B), mérsékelt aerodinamikával és ismert kategória-referenciaautónál a két módszer eredménye közel esik egymáshoz ($f_r^* \approx 3.2\text{–}3.7\text{ Hz}$).
- **Divergencia (miért tévedhet a célérték-módszer?):**
  1. *Pályaérdesség-vakság:* A fix $f_r$ célérték nem érzékeli, ha a csapat teszt- vagy versenypályája ISO C osztályú — ott egy „tankönyvi” $4.2\text{ Hz}$-es aero-célérték $6\text{–}7\%$-os mechanikai tapadásvesztést okoz.
  2. *Gumiabroncs-merevség és rugózatlan tömeg ($m_{NSM}$) csatolása:* Agymotoros 4WD FS autónál a nagyobb $m_{NSM}$ lejjebb tolja $f_{\text{unsprung}}$-ot és felerősíti a kerék-ugrálási csúcsot; a közvetlen PSD-optimalizálás automatikusan alacsonyabb $K_w$-t és célzottabb nagysebességű csillapítást választ, míg a puszta $f_r$-cél ezt figyelmen kívül hagyja.
  3. *Csillapítási optimum félreértése:* A tankönyvi $\zeta = 0.50\text{–}0.70$ gyakran a 1-DOF testkontroll-lépésválaszból származik, míg a 2-DOF út-PSD minimalizálása ($\min \sigma_{F_z}$) jellemzően alacsonyabb effektív csillapítást ($\zeta^* \approx 0.31\text{–}0.39$) ad optimálisnak a nagyfrekvenciás ütésátadás elkerülésére — ami pontosan megindokolja a **kétsebességű (*low-speed / high-speed*) csillapítók** szükségességét (9. fejezet).

---

## 1.6 Lépésről lépésre alkalmazható mérnöki munkafolyamat

Egy Formula Student csapat az alábbi **5 lépéses döntési protokollal** határozhatja meg saját járműve *Sweet Spot* alap-munkapontját még a részletes alrendszer-tervezés előtt:

1. **Pálya- és felület-karakterizálás:** Ha rendelkezésre áll függőleges gyorsulásmérő / rugóút-potenciométer log egy korábbi versenyről, számítsuk ki a mért út-PSD-t ($G_d(n_0), w$); hiányában definiáljunk egy konzervatív pálya-intervallumot (pl. ISO B névleges + ISO C robusztussági ellenőrzés) és a kerékvető-impulzust ($h_{\text{kerb}}, L_{\text{kerb}}$).
2. **Versenyszám-súlyozás rögzítése:** Határozzuk meg a bajnoki pontsúlyok alapján a $(w_{\text{mech}}, w_{\text{aero}}, w_{\text{trans}})$ súlyvektort (egy univerzális FS autóhoz javasolt kiindulás: $0.45 / 0.25 / 0.30$).
3. **2-DOF PSD és platform-pásztázás (*Sweep*):** Futtassuk le a $(K_w, \zeta)$ hálón a $\sigma_{F_z}(K_w, \zeta)$, $\Delta h_{\text{aero}}(K_w)$ és $\phi_{\text{lag}}(K_w, \zeta)$ görbéket a tényleges gumiabroncs $K_{\text{tire}}(p_{\text{infl}})$ és terhelésérzékenységi ($k_{\text{ls}}$) adataival.
4. **Pareto-határ és architekturális döntés:** Vizsgáljuk meg, hogy a Skidpad/Endurance optimum ($K_{w,\text{mech}}^*$) és a nagysebességű aero-követelmény ($K_{w,\text{aero}}^*$) aránya mekkora:
   - Ha $K_{w,\text{aero}}^* / K_{w,\text{mech}}^* \le 1.35$: hagyományos **4-sarkos + ARB** rendszerrel lefedhető a kompromisszum.
   - Ha $K_{w,\text{aero}}^* / K_{w,\text{mech}}^* > 1.50$: **3. heave-elem (Z-bar / heave rugó)** vagy **teljesen szétválasztott architektúra** alkalmazása fizikailag indokolt (6., 8. és 9. fejezet).
5. **Robusztussági érzékenység-ellenőrzés:** Ellenőrizzük a kiválasztott munkapontot $\pm 20\%$ gumiabroncs-merevség ($p_{\text{infl}}$ / hőmérséklet) és ISO B $\leftrightarrow$ ISO C felületváltás mellett; válasszuk a laposabb optimum-völgyben fekvő paraméterpárt a csúcsra kihegyezett, de érzékeny pont helyett.

---

## 1.7 Paraméter-érzékenységi és koncepció-összehasonlító mátrix

### 1.4. táblázat: Merevségi stratégiák és paraméter-érzékenységek összehasonlítása a *Sweet Spot* környezetében

| Stratégia / Paraméterváltoztatás | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatások (*Coupled Side Effects*) |
|---|---|---|---|
| **Lágyabb kerékmerevség ($K_w \downarrow$)** | Kisebb $\sigma_{F_z}$ és jobb mechanikai tapadás ISO B/C úton; progresszív pilóta-visszajelzés; nagyobb kerékvető-elnyelés | Nagyobb $\Delta h_{\text{aero}}$ és fékezési pitch; nagyobb dőlésszög ($\varphi \uparrow$) és szlalom fáziskésés ($\phi_{\text{lag}} \uparrow$) | Kinematikai camber-kompenzáció (FVSA) és nagyobb rugóút-keret (*travel budget*) szükséges; aero-térkép $\text{CoP}$-vándorlás |
| **Merevebb kerékmerevség ($K_w \uparrow$)** | Stabil aero hasmagasság és rake; kis dőlés és gyors tranziens szlalom-válasz | Meredeken növekvő $\sigma_{F_z}$ és terhelésérzékenységi tapadásveszteség; hirtelen tapadásvesztés (*snappy*) | Megközelíti a $K_{\text{tire}}$ plafont; nagyobb váz torziós merevséget ($K_{\text{ch}}$) és lokális bekötési merevséget követel |
| **Csökkentett rugózatlan tömeg ($m_{NSM} \downarrow$)** | **Egyetlen „ingyen ebéd”:** egyszerre csökkenti $\sigma_{F_z}$-t (Wong, 2001, Fig. 7.15) és $I_{zz}$-t platformveszteség nélkül | Drágább anyagok (karbon felni, Ti kerékagy), korlátozott agymotoros 4WD-nél | Feljebb tolja $f_{\text{unsprung}}$-ot, így növeli a frekvencia-elválasztást a rugózott és rugózatlan módus között |
| **Magasabb csillapítás ($\zeta \uparrow$)** | Kisebb rezonanciacsúcs $f_r$-nél és $f_{\text{unsprung}}$-nál; kisebb rugóút-igény (*rattle space*) | Lassabb nagyfrekvenciás lecsengés (*harshness*), kerékvetőn elpattogás | Kétsebességű (*blow-off*) szelepeléssel és bump/rebound aszimmetriával részben feloldható (9. fejezet) |
| **Magasabb gumi-töltőnyomás ($p_{\text{infl}} \uparrow \Rightarrow K_{\text{tire}} \uparrow$)** | Kisebb gumisüllyedés ($x_{\text{tire}} \downarrow$), magasabb $f_{\text{unsprung}}$, gyorsabb kanyarodási válasz | Kisebb kontaktfolt, nagyobb $\sigma_{F_z}$ nagy frekvencián, rosszabb nagyfrekvenciás izoláció (Rajamani, 2006, Sec. 10.8.3) | Eltolja a soros roll-merevséget és az LLTD-t (I. kötet 2.3.2); a teljes csatolt láncot újrarendezi (II. kötet 10. fejezet) |

---

### Hivatkozott források (1. fejezet)

- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE Technical Paper 983023), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 185–196.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.11 (Roads, pp. 46–51), Ch. 4.12 (Damper Characteristics, pp. 215–219).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Springer — Ch. 8.2–8.4 (Quarter Car Model, Comfort vs. Road Holding Optimization, Inerter & Road Profiles, pp. 239–254).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics (RCVD)*, SAE International — Ch. 16, Ch. 21–22.
- **Newey, A. (2017):** *How to Build a Car*, HarperCollins Publishers — Aero-platform & kerb compliance trade-offs.
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 10.6–10.8 (Passive Suspension Trade-offs, pp. 306–315) & Ch. 11.2 (Active Control Limitations & Invariant Points, pp. 328–335).
- **Smith, C. (1978):** *Tune to Win*, Aero Publishers — Practical track compliance & driver feel.
- **Wong, J. Y. (2001/2008):** *Theory of Ground Vehicles* (3rd/4th ed.), John Wiley & Sons — Ch. 7.2.1 (Suspension Travel & Roadholding Crossover Frequency, pp. 448–451) & Ch. 7.3.1 (Surface Elevation Profile as a Random Function / Road PSD, pp. 462–466).


<div class="chapter-break"></div>

# 2. fejezet: Optimalizálási paradigmák — Célérték-kaszkád vs. Közvetlen numerikus optimalizálás
*(Optimization Paradigms: Target-Driven Cascades vs. Direct Numerical Optimization)*

> **Folytonosság az I. kötettel:** Jelen fejezet közvetlenül az I. kötet **1.1.2.** (köridő-érzékenység alapjai) és **3.3.2.** (Milliken Moment Method — *Grip, Balance, Control, Stability* definíciói) alfejezeteire, valamint a jelen kötet **1. fejezetének** pályasúlyozott *Sweet Spot* alapegyenleteire épül. Az MMM és a biciklimodell alapdefinícióit nem ismételjük meg; helyette szisztematikusan összehasonlítjuk a **felülről lefelé építkező célérték-kaszkádot (*Top-Down Target-Setting Cascade*)** és a **közvetlen fizika-alapú numerikus optimalizálást (*Direct Physics-Based Optimization*)**, és objektív matematikai döntési keretrendszert adunk arra, mikor melyik paradigma vezet gyorsabb és robusztusabb Formula Student futóműhöz.

---

## 2.1 Pálya- és versenyszám-vezérelt motiváció: Miért nem mindegy, hogyan optimalizálunk?

Az 1. fejezetben igazoltuk, hogy egy Formula Student autó optimális merevsége és csillapítása érzékenyen függ a pálya felületétől (ISO A/B vs. ISO C) és a versenyszám domináns kanyartipológiájától (Skidpad, Autocross, Endurance, Acceleration). Amint azonban a 2-paraméteres $(K_w, \zeta)$ alapkérdésről továbblépünk egy valós futómű **20–60 csatolt tervezési változójára** ($T_F, T_R, L$, 3D lengőkar-bekötési pontok, $MR(z)$, $K_s$, $K_{\text{ARB}}$, $K_{\text{heave}}$, 4-utas csillapítás, $K_{\text{ch}}$), alapvető módszertani elágazáshoz érkezünk:

- **1. Paradigma — Célérték-kaszkád (*Target-Driven Cascade*):** A járműszintű teljesítménycélokat fizikai alaptörvények és tapasztalati szabályok mentén fokozatosan bontjuk le alrendszeri célértékekre ($f_r, \text{TLLTD}, \partial\varphi/\partial a_y, \zeta, h_{RC}, \text{AD/AS}$), majd ezekből analitikusan vagy izolált alrendszer-számítással határozzuk meg a hardver-specifikációkat.
- **2. Paradigma — Közvetlen numerikus optimalizálás (*Direct Physics-Based Optimization*):** Egy fizikai járműmodell (MMM, MAP, QSS-LTS vagy tranziens LTS) köré közvetlenül matematikai optimalizáló algoritmust (Pareto-GA, Pattern Search, SQP, Kriging-szurrogátum) építünk, amely a hardver-változókat közvetlenül a köridő vagy a többkritériumú dinamikai teljesítmény alapján hangolja.

A két paradigma közötti választás nem ízlés kérdése: az **elérhető modellhűség**, a **paraméter-bizonytalanság** (különösen a hideg/meleg FS gumiabroncs-adatok és a változó pályaérdesség) és a **paraméter-keresztcsatolások erőssége** határozza meg, melyik ad megbízhatóbb eredményt.

---

## 2.2 Felülről lefelé építkező célérték-kaszkád (*Top-Down Target-Setting Cascade*)

A klasszikus motorsport-mérnöki gyakorlatban (Milliken & Milliken, 1995, Ch. 18 & 22; Rouelle, 2015; Szűcs, 2015, Ch. 3–5) a tervezés hierarchikus kaszkádként zajlik:

$$\underbrace{\text{1. szint: Pálya \& } G\text{–}G\text{–}V \text{ köridő-érzékenység}}_{\partial t_{\text{lap}} / \partial m,\; \partial t_{\text{lap}} / \partial \mu_y,\; \partial t_{\text{lap}} / \partial C_L A} \;\longrightarrow\; \underbrace{\text{2. szint: Járműszintű dinamikai célok}}_{f_{r,F/R},\; \text{TLLTD},\; \partial\varphi/\partial a_y,\; \zeta,\; \Delta h_{\text{aero}}} \;\longrightarrow\; \underbrace{\text{3. szint: Hardver-specifikációk}}_{K_s,\; K_{\text{ARB}},\; MR(z),\; \text{3D bekötési pontok}}$$

### 2.2.1 Az 1. szint: $G\text{–}G\text{–}V$ és köridő-érzékenységi súlyozás

Szűcs (2015, Ch. 3.2, pp. 23–25) Formula Student Germany (FSG) és Formula Student Austria (FSA) pályákon végzett tömegpont-alapú (OptimumLap) köridő-érzékenységi elemzése kvantitatívan megmutatja, hogyan képez le egy első szintű kaszkád mérnöki prioritásokat:
- **Oldalirányú vs. hosszirányú tapadás:** 1 másodperc köridő-javuláshoz átlagosan $\Delta\mu_y \approx +0.063$ oldalirányú, illetve $\Delta\mu_x \approx +0.224$ hosszirányú tapadásnövelés szükséges — az **oldalirányú tapadás $3.5\times$ érzékenyebb** a hosszirányúnál FS pályán!
- **Leszorítóerő vs. légellenállás:** 1 másodperc nyereséghez $\Delta C_L \approx +0.588$, míg $\Delta C_D \approx -6.34$ szükséges — a leszorítóerő több mint **$10\times$ nagyobb súlyú**, mint a légellenállás.
- **Tömegérzékenység:** $\partial m / \partial t_{\text{lap}} \approx 76.3\text{ kg/s}$ (FSG), ill. $108.2\text{ kg/s}$ (FSA), átlagosan $\sim 92\text{ kg/s}$ (a tömegpont-modellben, amely még nem tartalmazza a terhelésérzékenységi többlet-tapadásveszteséget!).

### 2.2.2 A 2–3. szint: Analitikus inverzió és hibaterjedés

A kaszkád 2. szintjén a tervező cél-tartományokat rögzít (pl. $f_{r,F} = 3.2\text{ Hz}$, *Flat Ride* arány $f_{r,R}/f_{r,F} = 1.10$, $\text{TLLTD} = 52\%$, $\partial\varphi/\partial a_y = 1.2^\circ/g$, $h_{RC,F} = 30\text{ mm}$, $\text{AD} = 35\%$), majd a 3. szinten zárt fizikai összefüggésekkel (I. kötet 5–9. fejezet) visszaszámolja a rugómerevségeket, stabilizátorokat és lengőkar-bekötéseket.

**Miért rendkívül erős a célérték-kaszkád?**
- **Fizikai átláthatóság (*interpretability*):** Minden egyes hardver-paraméter mögött egyértelmű fizikai ok-okozati lánc áll — a csapat és a *Design Event* zsűri számára közvetlenül igazolható.
- **Robusztusság modellhibával szemben:** Mivel a cél-tartományok (pl. $\text{TLLTD} \approx w_F + 2\text{–}5\%$, $\zeta \in [0.35, 0.55]$) évtizedes empirikus és fizikai stabilitási sávokon alapulnak, a kaszkád nem „túloptimalizál” (*overfit*) egy pontatlan gumi- vagy CFD-modell numerikus artefaktumaira.

**Hol törik meg a célérték-kaszkád?**
A kaszkád implicit feltételezése, hogy a 2. szintű célok **egymástól függetlenül** választhatók és a 3. szintű alrendszerek **gyengén csatoltak**. Erős nemlinearitások (pl. 4D aero-térkép, 5-linkes 3D kinematika, soros gumi–váz compliance) esetén azonban két külön-külön „optimális” célérték fizikailag ellentmondhat egymásnak, vagy szuboptimális kompromisszumba kényszeríti a rendszert.

---

## 2.3 Közvetlen fizika-alapú numerikus optimalizálás (*Direct Physics-Based Optimization*)

### 2.3.1 Általános matematikai megfogalmazás és Pareto-frontok

A közvetlen optimalizálás a futómű-tervezést formális, korlátozott többcélú matematikai programozási feladatként írja fel:

$$\min_{\mathbf{x} \in \mathcal{X} \subset \mathbb{R}^n} \; \mathbf{J}(\mathbf{x}) = \begin{bmatrix} J_1(\mathbf{x}) \\ J_2(\mathbf{x}) \\ \vdots \\ J_m(\mathbf{x}) \end{bmatrix}, \qquad \text{feltéve, hogy} \quad \begin{cases} g_j(\mathbf{x}) \le 0, & j = 1, \dots, p \\ h_k(\mathbf{x}) = 0, & k = 1, \dots, q \\ x_{i,\min} \le x_i \le x_{i,\max}, & i = 1, \dots, n \end{cases}$$

ahol $\mathbf{x}$ a hardver-döntési változók vektora (pl. $K_{w,F}, K_{w,R}, K_{\text{ARB},F/R}, h_{RC,F/R}, c_{LS/HS}$, vagy 5-linkes bekötési koordináták $\mathbf{p} \in \mathbb{R}^{30}$; Simionescu & Beale, 2002, Eq. 1–5), $\mathbf{J}(\mathbf{x})$ a konfliktusos teljesítménymutatók vektora (pl. $[t_{\text{Autocross}},\, \sigma_{F_z},\, \Delta h_{\text{aero}},\, -M_{\text{stability}}]^T$), $g_j$ és $h_k$ pedig a fizikai, geometriai (ütközési) és FS szabályzati kényszerek.

Egy $\mathbf{x}^* \in \mathcal{X}$ megoldás **Pareto-optimális**, ha nem létezik olyan megengedhető $\mathbf{x}$, amelyre minden $r$-re $J_r(\mathbf{x}) \le J_r(\mathbf{x}^*)$ és legalább egy $r$-re szigorúan $J_r(\mathbf{x}) < J_r(\mathbf{x}^*)$. A megoldáshoz három fő numerikus algoritmus-osztályt használunk:
1. **Gradiens-alapú módszerek (SQP, *Interior-Point*):** Gyors lokális konvergencia sima, differenciálható analitikus modelleken (pl. 2-DOF PSD, kvázistatikus merevség-allokáció), de lokális minimumba ragadhatnak és érzékenyek a numerikus zajra.
2. **Deriváltmentes közvetlen keresés (*Generalized Pattern Search — GPS / MADS*):** Lamers (2008, App. B, pp. 87–90) pontosan ezt alkalmazta 5-linkes FS futómű kinematikai optimalizálására, mert a nemlineáris kényszer-egyenletrendszerek, ütközés-ellenőrzések és gumi-interpolációk gyakran **nem differenciálhatók vagy szakaszonként folytonosak**.
3. **Evolúciós többcélú algoritmusok (NSGA-II, MOEA/D) és szurrogátum-modellek:** Globális Pareto-front feltárására alkalmasak. Drága kiértékelés (pl. tranziens MBS vagy teljes köridő-szimuláció) esetén **Kísérlettervezéssel (DOE — *Latin Hypercube Sampling*)** és **szurrogátum-modellekkel (*Response Surface Methodology — RSM*, ill. *Kriging / Gaussian Process*)** közelítjük $\mathbf{J}(\mathbf{x})$-et, $10^2\text{–}10^3\times$-os gyorsítással.

### 2.3.2 Globális érzékenységelemzés: Sobol-indexek és a keresztcsatolás mérése

Mielőtt bármilyen numerikus optimalizálót futtatnánk, a **variancia-alapú Sobol-érzékenységelemzés** megmutatja, mely változók dominálják a teljesítményt, és mekkora a nemlineáris keresztcsatolás súlya. Egy $Y = f(\mathbf{x})$ kimenet teljes varianciája $\text{Var}(Y)$ az ANOVA–Sobol felbontás szerint:

$$S_i = \frac{\text{Var}_{x_i}\!\left(\mathbb{E}_{\mathbf{x}_{\sim i}}[Y \mid x_i]\right)}{\text{Var}(Y)} \quad (\text{elsőrendű főhatás}), \qquad S_{Ti} = 1 - \frac{\text{Var}_{\mathbf{x}_{\sim i}}\!\left(\mathbb{E}_{x_i}[Y \mid \mathbf{x}_{\sim i}]\right)}{\text{Var}(Y)} \quad (\text{teljes hatás})$$

A különbség, $S_{Ti} - S_i$, közvetlenül méri az $i$-edik paraméter **minden más paraméterrel való nemlineáris interakcióját**! Ha $\sum S_i \approx 1$, a rendszer additív (a célérték-kaszkád és az egyenkénti hangolás jól működik); ha $1 - \sum S_i > 0.10\text{–}0.15$, akkor erős csatolás van jelen, és közvetlen többváltozós optimalizálás szükséges.

#### 2.1. táblázat: Kvantitatív Sobol-érzékenységi elemzés az 1. fejezet FS csatolt modelljére ($N = 2048$ Saltelli-minta, ISO C Autocross/Endurance)

| Döntési változó ($x_i$) | Tartomány | Elsőrendű főhatás ($S_i$) | Teljes hatás ($S_{Ti}$) | Keresztcsatolás ($S_{Ti} - S_i$) | Módszertani következtetés |
|---|---|---:|---:|---:|---|
| **Kerékmerevség ($K_w$)** | $20\text{–}75\text{ N/mm}$ | **0.575** | **0.663** | $0.088$ | Domináns főhatás + erős csatolás ARB-vel és $\zeta$-vel |
| **ARB-hányad ($K_{\varphi,\text{ARB}}/K_{\varphi,\text{susp}}$)** | $10\%\text{–}65\%$ | $0.169$ | **0.278** | **0.108** | Teljes hatásának ~39%-a tisztán keresztcsatolás (*warp* + $\zeta_{\text{roll}}$)! |
| **Csillapítási tényező ($\zeta$)** | $0.22\text{–}0.75$ | $0.078$ | $0.143$ | **0.065** | Teljes hatásának ~45%-a interakció $K_w$-vel és az ARB-vel |
| **Roll Center ($h_{RC}$)** | $10\text{–}80\text{ mm}$ | $0.035$ | $0.043$ | $0.008$ | Főként dőléskar/jacking hatás; camberrel csatolva nő a súlya |
| **Összesített additív arány** | — | $\sum S_i = 0.858$ | — | $1 - \sum S_i = \mathbf{0.142}$ | **14.2% tisztán többváltozós interakció** (egyenkénti hangolással láthatatlan!) |

### 2.3.3 Dinamikai kiértékelési motorok: MMM/MAP vs. QSS-LTS vs. Tranziens LTS

A közvetlen optimalizálás eredményének minőségét alapvetően meghatározza a célfüggvényt kiértékelő járműdinamikai motor:

1. **Milliken Moment Method (MMM) & Guiggiani MAP burkoló-optimalizálás:**
   Az I. kötet 3.3.2. alfejezetében bemutatott MMM ($C_N\text{–}A_y$) diagram és Guiggiani (2014, Ch. 6.10 & 7.6, pp. 159–166, 225–232) **Map of Achievable Performance (MAP)** térképe ($(\rho, \delta)$ és $(\beta, \rho)$ sík) a jármű teljes nemlineáris kanyarodási határegyensúlyát méri fel állandó sebességeken. Optimalizálási célfüggvényként maximalizálhatjuk a *Grip*-et ($a_{y,\max}$), miközben kényszerként előírjuk a *Stability* és *Control* deriváltak alsó korlátját (Szűcs, 2018) — így elkerülhető a „gyors, de vezethetetlenül túlkormányozott” optimum.
2. **Kvázistatikus Lap-Time Simulation (QSS-LTS):**
   A pályát görbületi szegmensekre bontja, minden ponton a $G\text{–}G\text{–}V$ burkolóból (vagy kvázistatikus 4-kerekű egyensúlyból) számítja a maximális sebességet, majd előre-hátra integrálja a gyorsítási és fékezési profilt (Szűcs, 2015, Ch. 3; Goodman, 2009). **Előnye:** ezredmásodperces futásidő, alkalmas globális DOE/GA-ra. **Vakfoltja:** nem látja a csillapítást ($c_w$), a roll/yaw fáziskésést ($\phi_{\text{lag}}$), a gumi relaxációs hosszát ($\sigma_\alpha$) és az útegyenetlenséget (PSD)!
3. **Tranziens időtartománybeli LTS (optimális irányítás / vezetőmodell):**
   Teljes differenciálegyenlet-rendszer (roll, pitch, yaw, 4 kerék függőleges dinamikája + tranziens gumi + útprofil) időbeli integrálása optimális irányítással (pl. *Direct Collocation*) vagy zárt hurkú vezetőmodellel. **Előnye:** közvetlenül optimalizálható vele a lengéscsillapítás, a kerékvető-elnyelés és a szlalom-tranziens. **Hátránya:** $10^3\text{–}10^5\times$ lassabb, és az eredmény érzékeny a vezetőmodell / pálya-diszkretizáció paramétereire.

---

## 2.4 Kritikus összehasonlítás és a Hibrid (kétlépcsős) paradigma

### 2.2. táblázat: Optimalizálási paradigmák és kiértékelési motorok rendszerszintű összehasonlítása

| Paradigma / Eszköz | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatások / Tipikus csapdák (*Failure Modes*) | Mikor optimális FS-ben? |
|---|---|---|---|---|
| **Célérték-kaszkád** (*Top-Down Cascade*) | Gyors, fizikailag átlátható, robusztus bizonytalan gumi-/aero-adatokra, könnyű pályahangolás | Nem látja a nemlineáris paraméter-interakciókat ($1 - \sum S_i$) | Egymásnak ellentmondó alrendszeri célok (pl. alacsony $h_{RC}$ + kis dőlés + lágy ARB) | Koncepciófázis, új csapat, hiányos TTC/CFD adatok |
| **MMM / MAP burkoló-optimalizálás** | Globálisan látható *Grip, Balance, Control, Stability*; gyors kiértékelés | Állandósult / pszeudo-tranziens; nem tartalmazza a pálya időbeli súlyozását és a 2-DOF PSD-t | Csak egy sebességre optimalizálva elromlik az aero-egyensúly más sebességtartományban (Guiggiani, 2014, Fig. 7.41–7.42) | Alapegyensúly (TLLTD, CoP, $w_F$, $T_F/T_R$, Ackermann) finomhangolása |
| **QSS-LTS optimalizálás** | Közvetlen köridő-súlyozás valódi FS pályákra; kiváló DOE/Sobol-hoz | Vak a csillapításra, tranziens fáziskésésre és az útegyenetlenségre | Ha vakon futtatjuk, végtelenül merev rugókat és zéró dőlést „optimalizál” ki! | Architektúra-szintű döntések ($m, C_L A, L, T$, 2WD vs. 4WD, áttétel) |
| **Tranziens LTS + 2-DOF PSD** | Kezeli a csillapítást, kerékvetőt, szlalom fáziskésést és $\sigma_{F_z}$-t | Nagy számítási költség; erős függés a vezetőmodell és a gumi-tranziens pontosságától | „Szimulátor-specifikus” túloptimalizálás (*overfitting*), ha nincs pályateszt-validáció | Részletes csillapítás-, ARB/heave- és 3D elasztokinematika-optimalizálás |
| **Hibrid kétlépcsős paradigma** (*Cascade $\to$ Direct*) | Ötvözi a kaszkád fizikai robusztusságát a numerikus optimalizálás csatolt pontosságával | Kétfázisú munkafolyamatot és tudatos kényszer-definiálást igényel | Csak akkor működik, ha a szurrogátum/LTS modell kalibrált és a kényszerek fizikailag pontosak | **Ajánlott etalon módszertan versenyképes FS csapatoknak** |

### Mikor tér el a célérték-kaszkád és a közvetlen optimalizálás eredménye?
1. **Erős nemlineáris csatolásnál (pl. 5-linkes kinematika, progresszív $MR(z)$, 4D aero-térkép):** A közvetlen optimalizálás képes olyan nem nyilvánvaló megoldásokat találni (pl. aszimmetrikus IC-migráció a zéró jackinghez; Lamers, 2008, Ch. 6.1), amelyeket a célérték-kaszkád sosem fedezne fel.
2. **Magas modell-bizonytalanságnál (pl. ismeretlen pálya-aszfalt vagy nem kalibrált hideg gumi):** A közvetlen numerikus optimalizáló hajlamos a tervezési tér peremén lévő, éles, érzékeny optimumot választani, míg a célérték-kaszkád robusztusabb „biztonságos völgyben” marad. A megoldás a **robusztus közvetlen optimalizálás**, ahol nem $J(\mathbf{x})$-et, hanem a várható érték és szórás kombinációját minimalizáljuk: $\min_{\mathbf{x}} \left(\mathbb{E}_\xi[J(\mathbf{x}, \xi)] + \lambda\,\sigma_\xi[J(\mathbf{x}, \xi)]\right)$.

---

## 2.5 Lépésről lépésre alkalmazható mérnöki döntési munkafolyamat

1. **Adatminőség és modellhűség auditja:** Ellenőrizzük a bemenetek bizonytalanságát (TTC gumiadatok pontossága, CFD aero-térkép, mért út-PSD). Ha a bizonytalanság $> 20\%$, maradjunk a célérték-kaszkádnál vagy használjunk robusztus ($\mathbb{E} + \lambda\sigma$) célfüggvényt.
2. **1. lépcső — Célérték-kaszkád (fizikai keretkijelölés):** QSS köridő-érzékenységből és 1. fejezetbeli *Sweet Spot* számításból határozzuk meg a fizikai kiindulópontot ($\mathbf{x}_0$) és a megengedhető tartományokat ($\mathbf{x}_{\min}, \mathbf{x}_{\max}$).
3. **2. lépcső — DOE + Sobol-érzékenységi szűrés:** Futtassunk $N \approx 512\text{–}2048$ Latin Hypercube / Saltelli kiértékelést. Azokat a változókat, amelyekre $S_{Ti} < 0.02$, rögzítsük a célérték-kaszkád értékein (dimenziócsökkentés!); az erős interakciójú ($S_{Ti} - S_i > 0.05$) paramétereket vonjuk be közvetlen optimalizálásba.
4. **3. lépcső — Közvetlen többcélú optimalizálás:** Sima analitikus dinamikára SQP / NSGA-II, nem-sima 3D kinematikára / ütközésvizsgálatra GPS/MADS (Lamers, 2008, App. B), drága tranziens LTS-re Kriging szurrogátum-optimalizálás.
5. **4. lépcső — Pareto-kiválasztás és MMM/MAP stabilitás-ellenőrzés:** A Pareto-frontról válasszuk ki a *Balance*, *Control* és *Stability* korlátokat (Guiggiani MAP + Milliken MMM) kielégítő, paraméter-bizonytalanságra legkevésbé érzékeny megoldást.

![V2-2.1. ábra](figures/fig_v2_2_1.png)

**V2-2.1. ábra:** A *Top-Down* célérték-kaszkád, a közvetlen numerikus optimalizálás és a hibrid kétlépcsős paradigma összehasonlító blokkdiagramja, valamint a futómű-paraméterek ($K_w$, ARB-arány, $\zeta$, $h_{RC}$) elsőrendű ($S_i$) és interakciós ($S_{Ti} - S_i$) Sobol-érzékenységi indexei.

![V2-2.2. ábra](figures/fig_v2_2_2.png)

**V2-2.2. ábra:** Kétkritériumú Pareto-front (mechanikai tapadásveszteség vs. platform-instabilitás) a célérték-kaszkád, a determinisztikus Pareto-optimum és a robusztus ($\mathbb{E}[J] + \lambda\sigma[J]$) munkapont összevetésével, valamint a Guiggiani-féle MAP stabilitási határ és a Milliken MMM-burkoló.

---

### Hivatkozott források (2. fejezet)

- **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I: Theory & Methodology* (SAE 942505) & *Part II: Examples* (SAE 942506), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 147–184.
- **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, MPhil Thesis, Aston University.
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Springer — Ch. 6.10 & Ch. 7.6 (*Map of Achievable Performance — MAP*, pp. 159–168, 225–232).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), TU Eindhoven — Ch. 4–6 & App. B (*Generalized Pattern Search & MADS*, pp. 87–90).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics (RCVD)*, SAE International — Ch. 8 (*The Moment Method*), Ch. 18, Ch. 22.
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / Formula Student Symposium Győr.
- **Simionescu, P. A. & Beale, D. (2002):** *Synthesis and analysis of the five-link rear suspension system used in automobiles*, Mechanism and Machine Theory, 37(9), pp. 815–832.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME — Ch. 3 (*Köridő-érzékenységi elemzés*, pp. 21–26) & Ch. 5 (*MRA Moment Method*, pp. 49–60).
- **Szűcs, G. (2018):** *Generating MMM diagram for defining the safety margin of self driving cars*, IOP Conf. Ser.: Mater. Sci. Eng., 393, 012128.


<div class="chapter-break"></div>

# 3. fejezet: Futómű-topológia hatása az optimalizálási térre — Double A-Arm vs. 5-linkes Multilink és variánsai
*(Impact of Suspension Topology on the Optimization Space: Double A-Arm vs. 5-Link Multilink & Variants)*

> **Folytonosság az I. kötettel:** Az I. kötet **9.1–9.3. alfejezeteiben** már levezettük a Grübler–Kutzbach szabadságfok-analízist, az $5\times 6$-os kényszer-Jakobi mátrixot ($\mathbf{J}\boldsymbol{\xi} = \mathbf{0}$), a csapgeometriai alapdefiníciókat (KPI, Caster, Scrub, Trail, Ackermann), valamint a 3D Roll Center (3-síkos / *Screw Axis Offset* / Force-Based RC) számítási eljárásait. Ezeket nem ismételjük meg; jelen fejezet azt vizsgálja meg első elvekből, hogy **a rudazat-topológia megválasztása hogyan alakítja át magát a megvalósítható optimalizálási teret, az elasztokinematikai rugalmassági keretet (*Compliance Budget*), a 10"-os felni-csomagolást és a Formula Student köridő-potenciált**.

---

## 3.1 Pálya- és kanyartipológiai motiváció: Mikor válik a topológia szűk keresztmetszetté?

A legtöbb Formula Student pályán (Skidpad, Autocross, Endurance) a futómű-topológia közvetlenül három kritikus dinamikus szituációban határozza meg a maximálisan kinyerhető tapadást:
1. **Szűk, nagy kormányzási szögű hajtűkanyarok ($\delta = 18\text{–}28^\circ$, Skidpad & Autocross):** Ha a kerékagyban agymotor és bolygómű (4WD) foglal helyet, a fizikai gömbfejes Double A-Arm (DAA) felső gömbfeje kénytelen befelé csúszni, ami magas királycsapszeg-dőlésre ($\text{KPI} \ge 11^\circ$) kényszeríti a futóművet (Rensen, 2019, Ch. 7.1, p. 59). Ez nagy bekormányzásnál elveszi a külső kerék negatív camber-nyereségét ($\Delta\gamma_{\text{out}} = -\tau\sin\delta + \sigma(1-\cos\delta)$), növeli a belső kerék pozitív dőlését és a kormányzási jackinget.
2. **Kombinált fékezés és bekormányzás (*Trail-Braking*, $a_x = -1.6\text{–}1.8g$, $a_y = 1.0\text{–}1.5g$):** A fék- és oldalerők a rudazat rugalmasságán és a gömbfej-holtjátékon (*free-play*) keresztül akaratlan kerékösszetartás-változást (*compliance toe steer*) idéznek elő — ami kanyarbejáraton instabilitást vagy bizonytalan kormányvisszajelzést okoz.
3. **Egyenetlen aszfalt és nagysebességű aero-kanyarok (ISO C, $v = 20\text{–}28\text{ m/s}$):** A rugózatlan tömeg ($m_{NSM}$) minden extra grammja rontja $\sigma_{F_z}$-t (1. fejezet) és növeli $I_{zz}$-t (I. kötet 1.2.4); ugyanakkor az aero-süllyedés közbeni zéró *bump steer* és zéró *jacking* (RC-migráció kontrollja) döntő az aero-egyensúly stabilitásához.

---

## 3.2 Kinematikai és optimalizálási szabadságfokok: DAA vs. 4-link vs. 5-linkes Multilink

### 3.2.1 A tervezési tér dimenziója és a paraméterek szétcsatolása

Egy független, kormányzott első kerékfelfüggesztés térbeli mozgását 5 független rúd (4 vezetőrúd + 1 kormányösszekötő rúd) korlátozza 1 szabadságfokra (heave) rögzített kormánymű mellett (Simionescu & Beale, 2002; Rensen, 2019, Ch. 3.3). A topológia azt szabja meg, hogy a 4 vezetőrúd külső (kerékagyi) gömbfejei közös pontban egyesülnek-e vagy szétválnak:

- **Double A-Arm (DAA / SLA):** A felső két rúd közös felső gömbfejben ($\mathbf{P}_{\text{UBJ}}$), az alsó kettő közös alsó gömbfejben ($\mathbf{P}_{\text{LBJ}}$) találkozik. A kormányzási tengely **fizikai, a kerékagyhoz rögzített egyenes** ($\mathbf{d} = \mathbf{P}_{\text{UBJ}} - \mathbf{P}_{\text{LBJ}}$). Egy sarok geometriáját 6 független 3D pont ($18$ koordináta: 4 vázoldali + 2 külső gömbfej, plusz a 2 tie-rod pont $\to$ összesen $24$ koordináta, szimmetriával) írja le.
- **4-linkes hibrid (osztott alsó vagy felső lengőkar — *Dual-Joint / DGP*):** Az egyik A-kar megmarad fizikai gömbfejjel, míg a másik (jellemzően az alsó, a fék/agymotor miatt) két független rúdra válik szét (Kádár, Varga & Kőfalusi, 2014, 5.3.6.1. fej., pp. 154–155; Rensen, 2019, p. 12). Az alsó forgáspont virtuálissá válik (a két rúd hatásvonalának metszéspontja), így csökkenthető a KPI és a scrub radius.
- **5-linkes Multilink (5S–5S):** Mind a felső, mind az alsó A-kar két-két önálló, két végén gömbcsuklós rúdra bomlik. A 10 független gömbfej-középpont **$30$ független optimalizálási változót** biztosít (Simionescu & Beale, 2002, Eq. 1). A kormányzási tengely **virtuális pillanatnyi csavartengely (*Instantaneous Screw Axis — ISA*)**, amelyet a felső és alsó rúdpárok térbeli metszéspontjai, pontosabban a 4-rudas Jakobi-mátrix 2D nulltere definiál (Lee & Ahn, 1993; Heo, Lee & Lee, 2009).

**Mit old fel a 5-linkes Multilink az optimalizálási térben?**
1. **KPI és Scrub Radius felszabadítása a 10"-os agymotoros felniben:** Fizikai gömbfejekkel a DAA-nál a csapszegtengely nem metszheti át az agymotort vagy a féktárcsát. A 5-linkes ML virtuális ISA-ja azonban **áthaladhat magán az agymotoron vagy a kerékagy közepén is**, mivel ott nincs fizikai gömbfej! Kvantitatív MATLAB-verifikációnk (10"-os felni, $R_w = 228\text{ mm}$, $z_{\text{LBJ}} = 140\text{ mm}$, $z_{\text{UBJ}} = 315\text{ mm}$, $\tau = 6^\circ$) és Rensen (2019, Ch. 7.1, p. 59) eredményei egybehangzóan mutatják:
   - *2WD DAA (motor nélkül):* $\Delta y_{\text{UBJ}} = 35\text{ mm}, \Delta y_{\text{LBJ}} = 18\text{ mm} \implies \text{KPI} = 5.55^\circ$, $r_s = 4.4\text{ mm}$, külső kerék kormányzási camber-nyeresége $\delta = 20^\circ$-nál: $-1.72^\circ$.
   - *4WD DAA (szűk agymotor-csomagolás):* $\Delta y_{\text{UBJ}} = 68\text{ mm}, \Delta y_{\text{LBJ}} = 32\text{ mm} \implies \mathbf{\text{KPI} = 11.62^\circ}$ (Rensen URE13 esetén $\ge 11^\circ$), a külső kerék camber-nyeresége $-1.35^\circ$-ra romlik, a belső kerék $+2.75^\circ$ pozitív dőlést kap!
   - *4WD 5-linkes Multilink (virtuális ISA):* a virtuális felső/alsó csomópontok kijjebb vetíthetők ($\Delta y_{\text{virt,U}} = 40\text{ mm}, \Delta y_{\text{virt,L}} = 18\text{ mm}$), így $\mathbf{\text{KPI} = 7.17^\circ}$ (Rensen 2019-nél $5.9^\circ$), és a külső kerék camber-nyeresége $-1.62^\circ$-ra javul!
2. **Paraméterek független szétcsatolása:** DAA-ban a felső/alsó gömbfejek rögzítik egyszerre a KPI-t, a Castert, a Scrub Radiust és a Mechanical Trailt; a vázoldali 4 pont pedig erősen csatolja a camber-nyereséget ($\text{FVSA}$), a Roll Center magasságát ($h_{RC}$) és az Anti-Dive/Anti-Squat-ot ($\text{SVSA}$). Az 5-linkes ML további 6 külső koordinátája lehetővé teszi az **IC-migráció és az ISA-vándorlás külön-külön formálását**: pl. zéró jacking kanyarodásban (Lamers, 2008, Ch. 6.1, p. 79), degresszív kormányzási camber-görbe nagy $\delta$-nál, és célzott scrub-migráció a fékezési kormány-visszajelzéshez.
3. **A vándorló ISA rejtett kockázata:** Mivel 5-linkes ML-nél az ISA kormányzás közben elmozdul a térben (*kingpin axis surface*; Heo et al., 2009), a kerékterhelés-erőkar ($p = r_s \tan\tau + t_m \tan\sigma$; Rensen, 2019, Eq. 3.1) és a mechanikai utánfutás ($t_m$) a kormányszög függvényében változik. Nem megfelelő optimalizálás esetén nagy bekormányzásnál a kormánynyomaték **csökkenhet vagy előjelet válthat** (*over-centering*; Lamers, 2008, Ch. 6.1, p. 80; Rensen, 2019, Fig. 6.12b)!

---

## 3.3 Elasztokinematika, rugalmassági keret (*Compliance Budget*) és terhelési útvonalak

### 3.3.1 A 6×6 elasztokinematikai rugalmassági mátrix első elvekből

Tételezzük fel, hogy a kerékagyat 5 vezetőrúd és (rögzített berugózásnál) 1 pushrod/pullrod ($i = 1, \dots, 6$) támasztja meg, mindegyik $\mathbf{u}_i$ egységvektor irányában, $\mathbf{r}_i = \mathbf{P}_{\text{out},i} - \mathbf{P}_{WC}$ erőkarral és $k_i$ eredő tengelyirányú merevséggel (rúd + 2 gömbfej + bekötési fül soros eredője: $k_i^{-1} = L_i/(E_i A_i) + 2 k_{\text{bearing}}^{-1} + k_{\text{mount}}^{-1}$). A $6\times 6$-os csavar-Jakobi mátrix sorai $\mathbf{J}_i = [\mathbf{u}_i^T,\; (\mathbf{r}_i \times \mathbf{u}_i)^T]$. A kerékagyra ható $\mathbf{W} = [\mathbf{F}^T,\; \mathbf{M}^T]^T$ erőtér alatt a kis elmozdulás- és szögelfordulás-vektor ($\mathbf{q} = [\Delta x, \Delta y, \Delta z, \Delta\gamma, \Delta\theta_w, \Delta\delta_{\text{toe}}]^T$):

$$\mathbf{K}_{\text{susp}} = \mathbf{J}^T \operatorname{diag}(k_1, \dots, k_6)\, \mathbf{J}, \qquad \mathbf{q} = \mathbf{C}_{\text{susp}}\, \mathbf{W} = \mathbf{K}_{\text{susp}}^{-1}\, \mathbf{W}$$

Ez az egyenlet alapvető mérnöki igazságot tár fel:
- **Egy nem optimalizált 5-linkes Multilink ROSSZABB elasztokinematikát adhat, mint egy DAA!** Saját MATLAB-ellenőrzésünkben ($k_{\text{rod}} = 14\text{ kN/mm}$, $F_x = -2500\text{ N}$ fékezés, $F_y = 2500\text{ N}$ kanyarodás $t_p = 25\text{ mm}$-rel) egy pusztán külső pont-széthúzással létrehozott, nem optimalizált ML a kanyarodási *toe compliance*-t ugyan $6.7\times$-esére csökkentette ($-0.020^\circ \to -0.003^\circ$), de a fékezési *toe compliance* $+0.041^\circ$-ról $-0.239^\circ$-ra romlott!
- **Egy elasztokinematikailag optimalizált 5-linkes Multilink viszont drasztikusan felülmúlja a DAA-t** mind rugalmasságban, mind gömbfej-holtjáték (*free-play*) érzékenységben! Rensen (2019, Table 6.4 & Ch. 7.1, pp. 53, 59) az URE13 DAA és az optimalizált 5-linkes ML közvetlen összehasonlításában kimutatta:
  - *Első fékezési toe holtjáték:* $-1.38^\circ$ (DAA) $\longrightarrow$ **$+0.11^\circ$ (5-linkes ML)** (gyakorlatilag eliminálva!).
  - *Első bukkanói toe holtjáték:* $-1.43^\circ$ (DAA) $\longrightarrow$ **$-0.89^\circ$ (5-linkes ML)** ($-38\%$).
  - *Hátsó toe holtjáték (bukkanó/kanyar/fék):* $\pm 0.26^\circ$ (DAA) $\longrightarrow$ **$\approx 0.00\text{–}0.02^\circ$ (5-linkes ML)** (eliminálva!), miközben a hátsó camber-rugalmasság $35\%$-kal csökkent.
  - *Kompromisszum:* Az első tengelyen a toe-rugalmasság radikális csökkentése enyhén növelte az első camber-holtjátékot ($0.23^\circ \to 0.36^\circ$), ami azonban járműdinamikailag kedvező csere, mivel a **kerékösszetartás-hiba ($C_\alpha$) egy nagyságrenddel érzékenyebb a kerékdőlés-hibánál ($C_\gamma$)**.

### 3.3.2 Szerkezeti terhelési útvonalak, tömeg és gyártási tűrések

- **Hajlításmentes rudak vs. kerékagy-komplexitás:** Az 5-linkes ML minden rúdja (kivéve, ha a pushrod nem közvetlenül az uprightra, hanem egy lengőrúdra csatlakozik) két végén gömbcsuklós, tiszta húzott/nyomott rúd — nincsenek hegesztett A-kar csomópontok vagy hajlítónyomatékok (Lamers, 2008, p. 80; Rensen, 2019, p. 59). Cserébe a kerékagyon (*upright*) **5–6 különálló gömbfej-fül** szükséges, ami növeli a kerékagy tömegét ($\Delta m_{NSM} \approx +0.15\text{–}0.35\text{ kg/sarok}$) és megmunkálási bonyolultságát.
- **Tűrés- és kopásérzékenység:** Reimpell, Stoll & Betzler (2001, Ch. 1.2.6, p. 22) hangsúlyozzák az 5-linkes rendszerek fő gyakorlati hátrányait: nagyobb csukló- és csapágyszám ($10$ vs. $6$ gömbfej/sarok), **magasabb érzékenység a gömbfej-kopásra és a gyártási bekötési tűrésekre**, valamint a setup-állítás bonyolultsága (egyetlen rúd hosszának megváltoztatása egyszerre módosítja a cambert, a toe-t, az ISA-t és a bump steert; Lamers, 2008, p. 80!).

---

## 3.4 Matematikai optimalizálási megfogalmazás és célérték-alternatíva

### 3.4.1 Topológia-specifikus többcélú optimalizálási feladat

- **Döntési változók:**
  - *DAA:* $\mathbf{x}_{\text{DAA}} \in \mathbb{R}^{24}$ (4 vázoldali A-kar pont + 2 közös külső gömbfej + 2 tie-rod pont).
  - *5-linkes ML:* $\mathbf{x}_{\text{ML}} \in \mathbb{R}^{30}$ (5 vázoldali + 5 kerékagyi gömbfej koordinátái; Simionescu & Beale, 2002, Eq. 1).
- **Csatolt kinematikai + elasztokinematikai célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{topo}}(\mathbf{x}) = w_\gamma \sum_{j} \left(\gamma_j(\mathbf{x}) - \gamma_j^*\right)^2 + w_{\text{bs}} \sum_{j} \delta_{\text{toe},j}^2(\mathbf{x}) + w_{RC} \sum_{j} \left\|\mathbf{r}_{RC,j}(\mathbf{x}) - \mathbf{r}_{RC,j}^*\right\|^2 + w_{\text{comp}} \left(\Delta\delta_{\text{brk}}^2 + \Delta\delta_{\text{cor}}^2\right) + w_{\text{steer}} \sum_{k} \left(M_{\text{steer},k} - M_{\text{steer},k}^*\right)^2$$
  ahol $j$ a (heave $\times$ roll $\times$ steer) állapotrács pontjain fut végig, $\Delta\delta_{\text{brk}}, \Delta\delta_{\text{cor}}$ pedig a $\mathbf{C}_{\text{susp}} = (\mathbf{J}^T \mathbf{K}_{\text{link}} \mathbf{J})^{-1}$ mátrixból számított fékezési és kanyarodási *compliance toe steer* értékek.
- **Fizikai és csomagolási kényszerek:**
  1. *Agymotor- és belső felni-ütközés tiltása* a teljes $(z_w, \delta)$ mozgástartományban (Rensen, 2019, Eq. 4.33 & 4.35): $l_{mr} \ge (d_{\text{motor}} + d_{\text{rod}})/2$, ill. $l_{rr} \le (d_{\text{rim,in}} - d_{\text{rod}})/2$.
  2. *Gömbfej szögkitérés-korlát:* $\theta_{\text{misalign},i} \le \theta_{\max} - 3^\circ$.
  3. *Kormánynyomaték monotonitása:* $\partial M_{\text{steer}} / \partial a_y > 0$ minden $\delta \in [0, \delta_{\max}]$ esetén (az ISA-vándorlás miatti *over-centering* tiltása!).
  4. *Monocoque / térhálós váz bekötési dobozai* (Simionescu & Beale, 2002, Eq. 4–5).

### 3.4.2 Alternatív célérték-alapú tervezés és eltérésének oka

A célérték-alapú megközelítés (Rouelle, 2015, Step 2–8) rögzíti a statikus $(\sigma, \tau, r_s, t_m, \text{FVSA}, h_{RC}, \text{SVSA})$ értékeket és zárt síkbeli szerkesztéssel határozza meg a DAA bekötési pontokat.
- **Konvergencia:** 2WD vagy 13"-os felnis autónál, ahol a DAA gömbfejek kényelmesen elférnek, a célérték-alapú DAA-tervezés gyors és közel optimális megoldást ad.
- **Divergencia:** 5-linkes ML esetén a 2D síkbeli szerkesztés **matematikailag érvénytelen** (nincs fizikai csapszeg és nincs síkbeli A-kar; Heo et al., 2009; George & Ray, 2018), továbbá a 30D térben az elasztokinematikai mátrix $\mathbf{C}_{\text{susp}}$ csak közvetlen numerikus optimalizálással (pl. GPS/MADS; Lamers, 2008) és teljes 3D ütközésvizsgálattal hangolható.

---

## 3.5 Döntési és optimalizálási módszertan: DAA vs. 5-linkes Multilink Formula Studentben

### 3.1. táblázat: Double A-Arm vs. 4-Link Hibrid vs. 5-Linkes Multilink összehasonlító döntési mátrix

| Szempont | Double A-Arm (DAA / SLA) | 4-Link Hibrid (1 A-kar + 2 rúd + toe) | 5-Linkes Multilink (5S–5S) |
|---|---|---|---|
| **Optimalizálási szabadságfok (sarok)** | 18 (+6 tie-rod) | 21 (+6 tie-rod) | **30** (teljes térbeli függetlenség) |
| **Elérhető KPI 10" 4WD felniben** | $\ge 10\text{–}12^\circ$ (erősen korlátozott) | $7\text{–}9^\circ$ (alsó pont virtuális) | **$5\text{–}7^\circ$** (teljes virtuális ISA) |
| **Elasztokinematikai toe-kontroll** | Közepes (gömbfej-holtjáték közvetlen) | Jó | **Kiváló** (optimalizálva közel zéró; *nem optimalizálva rosszabb!*) |
| **Kormánynyomaték-állandóság** | **Kiváló** (fix fizikai csapszeg) | Jó | Mérsékelt (vándorló ISA $\to$ gondos optimalizálás kell!) |
| **Rugózatlan tömeg ($m_{NSM}$)** | **Legkisebb** (kompakt 2-füles upright) | Közepes ($+0.1\text{ kg/sarok}$) | Nagyobb ($+0.15\text{–}0.35\text{ kg/sarok}$, 5–6 fül, 10 csukló) |
| **Setup-ismételhetőség & pályahangolás** | **Kiváló** (camber/toe/caster jól szétválik) | Jó | **Nehéz** (csatolt rúd-hosszak, speciális jig/lézer kell) |
| **Fejlesztési és gyártási kockázat** | **Alacsony** | Közepes | **Magas** (tűrésérzékenység, csuklókopás, hosszabb CAD/MBS) |

### 3.5.1 Lépésről lépésre alkalmazható topológia-választási döntési protokoll

1. **1. kapu — Felni- és hajtáscsomagolási teszt (DAA megvalósíthatóság):** Helyezzük el a DAA fizikai gömbfejeit a valós felni, fék és (4WD esetén) agymotor/bolygómű 3D burkolójában. Számítsuk ki a minimálisan elérhető KPI-t és $r_s$-t:
   - Ha $\text{KPI}_{\min,\text{DAA}} \le 8^\circ$ és $|r_s| \le 15\text{ mm}$: **a DAA nyer** (kisebb $m_{NSM}$, jobb setup-ismételhetőség, kisebb kockázat; a Multilink nem hoz mérhető köridő-előnyt).
2. **2. kapu — 4WD agymotoros csomagolási szűkület:** Ha a 10"-os agymotor miatt $\text{KPI}_{\min,\text{DAA}} > 10^\circ$ vagy a felső/alsó gömbfej ütközik a féknyereggel/motorházzal, vizsgáljuk meg először a **4-linkes hibridet** (csak az alsó vagy felső A-kar felbontása — a nyereség ~60–70%-át adja feleannyi komplexitással!).
3. **3. kapu — Teljes 5-linkes Multilink megtérülési feltétele:** Csak akkor válasszunk 5-linkes ML-t, ha **mindhárom** feltétel teljesül: (a) a DAA csomagolási kompromisszuma $> 0.4^\circ$ külső camber-veszteséget vagy $> 0.3^\circ$ fékezési toe-hibát okoz; (b) a csapat rendelkezik 3D MBS + elasztokinematikai ($\mathbf{C}_{\text{susp}}$) optimalizáló eszközzel (GPS/MADS); és (c) biztosított a precíziós CNC-gyártás, alacsony holtjátékú csapágyazás és dokumentált setup-tudásátadás (emlékezzünk a TU/e URE tapasztalatára: tudásátadás hiányában a csapat 6 évre visszatért a DAA-hoz; Rensen, 2019, Table 2.1!).
4. **4. kapu — Tengelyenkénti aszimmetrikus topológia:** FS-ben teljesen racionális döntés elöl **4-link / 5-linkes ML**-t (a kormányzott 4WD csomagolás miatt), hátul viszont **Double A-Arm**-ot alkalmazni (ahol nincs kormányzási szögkitérés, így a DAA merevsége, egyszerűsége és alacsony $m_{NSM}$-je dominál).

![V2-3.1. ábra](figures/fig_v2_3_1.png)

**V2-3.1. ábra:** Az elérhető (KPI, Scrub Radius) tervezési tér 10 hüvelykes 4WD agymotoros felniben, valamint a kormányzott kerékdőlés-változás ($\Delta\gamma(\delta)$) összevetése kettős keresztlengőkaros (DAA) és virtuális tengelycsapos 5-lengőkaros (Multilink) topológia esetén.

![V2-3.2. ábra](figures/fig_v2_3_2.png)

**V2-3.2. ábra:** Oldalirányú és fékezési terhelés alatti elasztokinematikai kerékösszetartás- (*compliance toe*) és kerékdőlés-változás, valamint gömbfej-holtjáték érzékenység DAA és 5-lengőkaros Multilink futóművekben.

---

### Hivatkozott források (3. fejezet)

- **George, S. & Ray, S. (2018):** *Kinematic Analysis of Spatial Multi-Link Suspensions — Roll Center Calculation using the Screw Axis Offset Method*, Master's Thesis, Chalmers University of Technology.
- **Heo, J.-H., Lee, U.-K. & Lee, S.-H. (2009):** *Development of a method to compute the kingpin axis using screw axis theory based on suspension-parameter-measuring device data*, Proc. IMechE Part D, 223(4), pp. 519–532.
- **Kádár, L., Varga, F. & Kőfalusi, P. (2014):** *Közúti járműrendszerek szerkezettana*, TÁMOP-4.1.2.A — 5.3.6. fej. (*Duplacsuklós és többlengőrudas Multilink futóművek*, pp. 154–162).
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2.A — 2.3. fej. (*Elaszto-kinematika*, pp. 23–24).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), TU Eindhoven — Ch. 5–6 (pp. 60–81).
- **Lee, U.-K. & Ahn, B.-E. (1993):** *A Method to Analyze "The Imaginary Kingpin Axis" in Multi-Link Type Suspension Systems*, SAE Technical Paper SP-952.
- **Reimpell, J., Stoll, H. & Betzler, J. W. (2001):** *The Automotive Chassis: Engineering Principles* (2nd ed.), Butterworth-Heinemann — Ch. 1.2.2 & Ch. 1.2.6 (*Double Wishbone vs. Multi-link Suspension*, pp. 8–22).
- **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis (DC 2019.027), TU Eindhoven — Ch. 2–4, Ch. 6–7 (pp. 5–59).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / Formula Student Symposium Győr.
- **Simionescu, P. A. & Beale, D. (2002):** *Synthesis and analysis of the five-link rear suspension system used in automobiles*, Mechanism and Machine Theory, 37(9), pp. 815–832.


<div class="chapter-break"></div>

# 4. fejezet: Nyomtáv ($T_F, T_R$) és alapterület-arány ($T/L$) optimalizálási módszertana
*(Track Width & Footprint Aspect Ratio Optimization Methodology)*

> **Folytonosság az I. kötettel:** Az I. kötet **1.1.3–1.1.4.** alfejezeteiben már rögzítettük a Formula Student szabályzati peremfeltételeket ($L \ge 1525\text{ mm}$, $60^\circ$-os *Tilt Test* és $\text{SSF} = T/(2h_{CG})$), az **1.2.3–1.2.4.** alfejezetekben pedig a sarki rugózatlan tömegek ($m_{NSM}$) hozzájárulását a legyezési tehetetlenségi nyomatékhoz ($I_{zz}$). A **2.2.2.** alfejezetben levezettük a terhelésérzékenységi tapadásveszteség ($\Delta F_z^2$) képletét. Ezeket nem ismételjük meg; jelen fejezetben **első elvekből megfogalmazzuk a nyomtáv ($T_F, T_R$) és a tengelytáv-arány ($T/L$) egzakt optimalizálási módszertanát**, feltárva a Formula Student bójafolyosókra jellemző **nyomtáv-paradoxont**.

---

## 4.1 Pálya- és kanyartipológiai hajtóerő: A Formula Student nyomtáv-paradoxon

Egy nyílt, széles versenypályán (pl. F1/GT) a nyomtávot jellemzően csak a szabályzati maximális szélesség és az aerodinamikai homlokfelület korlátozza, hiszen a nagyobb nyomtáv egyértelműen csökkenti az oldalirányú terhelésátadást ($\Delta F_z \propto 1/T$), ezáltal a gumiabroncs terhelésérzékenysége miatt növeli a maximális oldalgyorsulást ($a_{y,\max}(T)$).

Formula Student pályán azonban a **minimálisan $3.0\text{ m}$ széles bójafolyosó** és a **szűk ($9\text{–}12\text{ m}$ bójatávolságú) szlalomok** alapvetően átírják az optimumot! A jármű teljes külső szélessége $W_{\text{car}} = T + W_{\text{tire}}$, így:
1. **Lassú és közepes kanyarok bójafolyosóban ($90^\circ$-os kanyar, $W_{\text{corr}} = 3.0\text{ m}$, $R_{\text{in}} = 4.5\text{ m}$):** A hasznosítható folyosószélesség $W_u = W_{\text{corr}} - W_{\text{car}}$. Az optimális ív effektív sugara:
   $$R_{90,\text{eff}}(T) = R_{\text{in}} + \frac{W_{\text{car}}}{2} + \frac{W_{\text{corr}} - W_{\text{car}}}{\sqrt{2} - 1}$$
   Minden $+100\text{ mm}$ nyomtávnövelés $\approx -191\text{ mm}$-rel szűkíti az ideális ív sugarát!
2. **Szlalom bójafolyosóban (bójatávolság $S = 10\text{ m}$, biztonsági margó $c_m = 0.30\text{ m}$):** Egy $y(x) = A\sin(\pi x / S)$ szinuszos szlalom-pályán a súlypont minimális oldalirányú kitérése $A(T) = \tfrac{1}{2}W_{\text{car}} + c_m$, amiből a csúcsgörbülethez tartozó effektív kanyarsugár:
   $$R_{\text{slalom,eff}}(T) = \frac{(S / \pi)^2}{\frac{1}{2}(T + W_{\text{tire}}) + c_m}$$
   A maximális átmeneti szlalom-sebesség $v_{\text{slalom}}(T) = \sqrt{a_{y,\max}(T)\cdot R_{\text{slalom,eff}}(T)}$ — itt a nevezőben lévő $T$ **közvetlenül és erősen bünteti a széles autót**!
3. **Legyezési tehetetlenség ($I_{zz}$) és tranziens agilitás:** 4WD agymotoros autónál ($m_{NSM} = 11\text{ kg/sarok}$) a négy sarok hozzájárulása a legyezési tehetetlenséghez $I_{zz,\text{NSM}} = 4 m_{NSM}[(L/2)^2 + (T/2)^2]$ (Rouelle, 2015, Slide 6). A nyomtáv növelése négyzetesen rontja az irányváltási legyezési szöggyorsulást ($\dot{r} = M_z / I_{zz}$).
4. **Aerodinamikai nyomvonal (*wheel wake*) és padlólemez:** Ezzel szemben az aerodinamika **szélesebb első nyomtávot** kedvel, hogy az első kerekek turbulens nyomvonala minél kijjebb kerüljön az oldaldobozoktól és az alváz-diffúzor belépőéléből (Katz, 1995; Szűcs, 2015, Ch. 4.5).

### 4.1. táblázat: A nyomtáv-paradoxon MATLAB-verifikált számszerűsítése ($m=260\text{ kg}$, $h_{CG}=0.27\text{ m}$, $L=1.53\text{ m}$, $W_{\text{tire}}=0.20\text{ m}$, $m_{NSM}=11\text{ kg}$)

| $T$ [m] | $T/L$ [–] | $\text{SSF}$ | $a_{y,\max}$ [$g$] | $R_{90,\text{eff}}$ [m] | $v_{90}$ [m/s] | $R_{\text{slalom}}$ [m] | $v_{\text{slalom}}$ [m/s] | $I_{zz,\text{NSM}}$ [$\text{kg}\cdot\text{m}^2$] |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $1.00$ | $0.65$ | $1.85^*$ | $1.399$ | $9.45$ | $11.39$ | $11.26$ | $12.43$ | $36.75$ |
| $1.10$ | $0.72$ | $2.04$ | $1.419$ | $9.25$ | $11.35$ | $10.67$ | $12.18$ | $39.06$ |
| **$1.15$** | **$0.75$** | **$2.13$** | **$1.427$** | **$9.16$** | **$11.32$** | **$10.39$** | **$12.06$** | **$40.30$** |
| **$1.20$** | **$0.78$** | **$2.22$** | **$1.434$** | **$9.06$** | **$11.29$** | **$10.13$** | **$11.94$** | **$41.59$** |
| **$1.25$** | **$0.82$** | **$2.31$** | **$1.440$** | **$8.97$** | **$11.26$** | **$9.88$** | **$11.82$** | **$42.94$** |
| $1.35$ | $0.88$ | $2.50$ | $1.452$ | $8.78$ | $11.18$ | $9.43$ | $11.59$ | $45.80$ |

*\*Megjegyzés: $T = 1.00\text{ m}$-nél $\text{SSF} = 1.85$ már veszélyesen közel van a $60^\circ$-os Tilt Test $\tan 60^\circ = 1.732$ határához (a futómű dőlése miatt a tényleges borulási határ $\text{SSF} \approx 1.95\text{–}2.05$ alatt nem biztonságos!).*

**Kulcsmegállapítás:** Míg $T = 1.10 \to 1.35\text{ m}$ növelése $+2.3\%$-kal emeli az állandósult $a_{y,\max}$-ot (Skidpad / nyílt kanyar előny; Szűcs, 2015, Table 8, p. 40), addig egy $10\text{ m}$-es FS szlalomban **$-4.8\%$-kal csökkenti a maximális sebességet** és **$+17.3\%$-kal növeli a sarki $I_{zz}$-t**! Az igazi FS optimum tehát **nem a „minél szélesebb” elv**, hanem az alsó fizikai/szabályzati korlátok (Tilt Test, lengőkar-hossz, aero-nyomvonal) fölé éppen ráülő **$T^* \approx 1.15\text{–}1.24\text{ m}$ ($T/L \approx 0.75\text{–}0.81$)** tartomány!

---

## 4.2 Első–hátsó nyomtáv-aszimmetria ($T_F \neq T_R$) optimalizálása

A Formula Student csapatok jelentős része tudatosan aszimmetrikus nyomtávot alkalmaz ($T_F > T_R$, jellemzően $\Delta T = T_F - T_R = +20\text{–}60\text{ mm}$). Ennek fizikai hatása háromtényezős:
1. **Mechanikai egyensúlyeltolás (TLLTD nélkül!):** Állandó átlagos nyomtáv ($T_{\text{avg}} = 1.20\text{ m}$) és 50/50 roll-merevség mellett $\Delta T = +40\text{ mm}$ ($T_F = 1.22\text{ m}, T_R = 1.18\text{ m}$) $a_y = 1.6g$-nél csökkenti az első ($\Delta F_{z,F} = 451.6\text{ N}$) és növeli a hátsó ($\Delta F_{z,R} = 466.9\text{ N}$) terhelésátadást, ami a terhelésérzékenységen keresztül $+9.8\text{ N}$ nettó első tapadás-többletet (élesebb bekormányzást) ad.
2. **Bójakerülési tisztaság hátul:** A szűkebb hátsó nyomtáv ($T_R < T_F$) csökkenti a hátsó kerekek belső bójaleütési kockázatát (*off-tracking* hajtűkanyarban és szlalomban), amely FS-ben $+2\text{ s}$/bója büntetéssel jár.
3. **Aerodinamikai vs. hajtáslánc-csomagolás:** A szélesebb első nyomtáv távolabb viszi az első kerék turbulens nyomvonalát az oldaldobozoktól; hátul viszont 2WD hajtásnál a féltengelyek és a diffúzor-csatorna szélessége szab alsó korlátot $T_R$-nek.

---

## 4.3 Matematikai optimalizálási feladat és célérték-alternatíva

### 4.3.1 Explicit optimalizálási megfogalmazás

- **Döntési változók:** $\mathbf{x} = [T_F,\; T_R,\; L]^T$
- **Pályasúlyozott célfüggvény (FS bajnoki pontokra súlyozva):**
  $$\min_{T_F, T_R, L} \; J_{\text{fp}}(\mathbf{x}) = w_{\text{skid}}\, t_{\text{Skidpad}}(\mathbf{x}) + w_{\text{ax}}\, t_{\text{Autocross}}(\mathbf{x}) + w_{\text{end}}\, t_{\text{Endurance}}(\mathbf{x}) + w_{\text{acc}}\, t_{\text{Accel}}(\mathbf{x})$$
  ahol az Autocross és Endurance szegmensek tartalmazzák a $R_{\text{eff}}(T_F, T_R, L)$ bójafolyosó-csökkenést, a $I_{zz}(T_F, T_R, L)$ tranziens irányváltási késleltetést és a $T_F$-függő aero $C_L A$-nyereséget.
- **Fizikai és szabályzati kényszerek:**
  1. *FSG szabályzat:* $L \ge 1525\text{ mm}$, $\min(T_F, T_R) \ge 0.75 \max(T_F, T_R)$.
  2. *Dinamikus Tilt Test (dőlés-kompenzált $60^\circ$):* $\min(T_F, T_R) \ge 2 h_{CG}\tan(60^\circ)\cdot \text{SF}_{\text{roll}}$ ($\text{SF}_{\text{roll}} \approx 1.12\text{–}1.18$).
  3. *Minimális lengőkar-hossz (kinematikai linearitás):* $(T_{F/R} - W_{\text{chassis},F/R})/2 - y_{\text{out}} \ge 250\text{–}280\text{ mm}$.
  4. *Fordulókör-kényszer (hajtűkanyar):* $R_{\min}(L, \delta_{\max}) \le 4.2\text{ m}$ (belső ív $R_{\text{in}} = 4.5\text{ m}$).

### 4.3.2 Alternatív célérték-alapú levezetés és kritikus összehasonlítás

A hagyományos célérték-megközelítés (Szűcs, 2015, Ch. 4.7; Goodman, 2009) a $L \approx 1530\text{–}1560\text{ mm}$ minimum közelébe rögzíti a tengelytávot, majd statisztikai FSG élmezőny-arányból ($T/L \approx 0.76\text{–}0.80$) és a Tilt Test alsó korlátból választ $T_F \approx 1200\text{ mm}$, $T_R \approx 1160\text{–}1180\text{ mm}$-t.
- **Konvergencia:** Közepes aero-csomagú, standard 260 kg-os FS autónál a célérték-módszer $20\text{–}30\text{ mm}$-en belül megegyezik a közvetlen optimalizálással.
- **Divergencia:** Nagyon alacsony súlypontú ($h_{CG} < 230\text{ mm}$) 4WD elektromos autónál a közvetlen bójafolyosó-optimalizálás **keskenyebb nyomtávot ($T \approx 1120\text{–}1160\text{ mm}$)** talál optimálisnak (kisebb $I_{zz}$, gyorsabb szlalom), míg nagy aero-csomagú, széles oldaldobozos autónál a $T_F$ aero-nyomvonal érzékenysége szélesebb első nyomtáv ($T_F \approx 1240\text{–}1260\text{ mm}$) felé tolja el az optimumot.

---

## 4.4 Lépésről lépésre alkalmazható mérnöki munkafolyamat és érzékenységi mátrix

1. **Alsó korlátok rögzítése:** Számítsuk ki $T_{\min,\text{tilt}}$ (valós dőléssel!), $T_{\min,\text{arm}}$ (min. 260 mm lengőkar-hossz) és $L_{\min} = 1525\text{ mm}$ értékeit.
2. **Pálya-szegmentált $v(T, L)$ szimuláció:** Értékeljük ki $a_{y,\max}(T)$, $R_{90,\text{eff}}(T)$, $R_{\text{slalom}}(T)$ és $I_{zz}(T, L)$ függvényeit a csapat valós TTC terhelésérzékenységi görbéjével ($k_{\text{ls}}$).
3. **Aero-nyomvonal iteráció:** CFD-ből ellenőrizzük $\partial(C_L A)/\partial T_F$-et; csak akkor lépjük túl $T_F = 1220\text{ mm}$-t, ha az aero-nyereség kompenzálja a szlalom-veszteséget.
4. **Aszimmetria finomhangolása:** Válasszunk $T_F - T_R \in [+20, +50]\text{ mm}$-t az *off-tracking* és az első aero-takarás optimalizálására, majd ellenőrizzük az MMM-egyensúlyt.

### 4.2. táblázat: $T_F, T_R, L$ paraméter-érzékenységi és hibamód-mátrix

| Paraméterváltoztatás | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatások (*Coupled Side Effects*) |
|---|---|---|---|
| **Nyomtáv növelése ($T \uparrow$)** | Kisebb $\Delta F_z$ (jobb Skidpad $a_{y,\max}$); nagyobb Tilt Test tartalék; hosszabb lengőkarok (lineárisabb kinematika); tisztább első aero-nyomvonal | Kisebb effektív kanyarsugár bójafolyosóban ($v_{\text{slalom}} \downarrow$); nagyobb $I_{zz}$ ($+17\%$); nagyobb lengőkar- és féltengely-tömeg | Növeli a soros gumi roll-merevséget ($K_{\varphi,\text{tire}} \propto T^2$!) $\to$ keményebb tengely-roll és magasabb $\omega_{\text{roll}}$ |
| **Tengelytáv növelése ($L \uparrow$)** | Kisebb hosszirányú terhelésátadás ($\Delta F_{z,x} \propto 1/L$); nagyobb nagysebességű stabilitás; több hely az akkumulátor/motor csomagolására | Nagyobb $I_{zz}$ és $I_{yy}$; nagyobb fordulókör; hosszabb/nehezebb váz és padlólemez | Enyhén rontja a hajtűkanyar-agilitást (Szűcs, 2015, Ch. 4.4.3: $1525\text{–}1650\text{ mm}$ között kis köridő-hatás) |
| **Szélesebb első nyomtáv ($T_F > T_R$)** | Kisebb első $\Delta F_z$ (több első tapadás); kisebb hátsó bójaleütési kockázat; jobb oldaldoboz-áramlás | Különböző első/hátsó alkatrészek (több pótalkatrész); enyhe túlkormányozottsági irányeltolás | Módosítja az alap-TLLTD-t ($K_{\varphi,\text{tire},F} > K_{\varphi,\text{tire},R}$), ezt az ARB/rugó hangolásnál kompenzálni kell |

![V2-4.1. ábra](figures/fig_v2_4_1.png)

**V2-4.1. ábra:** A Formula Student nyomtáv-paradoxon: a stabilizáló oldalgyorsulási határ ($a_{y,\max}(T)$) és a szlalom effektív ívsugár ($R_{\text{eff}}(T)$) szembenállása, valamint a normalizált versenyszám-köridők és összpontszám alakulása a nyomtáv ($T$) függvényében.

---

### Hivatkozott források (4. fejezet)

- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.6 (*Body Inertia*).
- **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, MPhil Thesis, Aston University — Wheelbase & Track Width Analysis.
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Bentley Publishers — Wheel Wake & Sidepod Interaction.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics (RCVD)*, SAE International — Ch. 18 (*Load Transfer & Inertia*).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / Formula Student Symposium Győr — Slides 1–6 (*Wheelbase, Track & Yaw MOI*).
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME — Ch. 4 (*Tengelytáv, nyomtáv, Tilt Test, helykihasználás a pályán és inercia*, pp. 27–48).


<div class="chapter-break"></div>

# 5. fejezet: Globális merevség-architektúra és rugalmassági keret (*Compliance Budget*) optimalizálása
*(Global Stiffness Architecture & Compliance Budget Optimization)*

> **Folytonosság az I. kötettel:** Az I. kötet **3.2.** alfejezetében levezettük a kétcsomópontos váz torziós egyensúlyi modellt ($K_{\text{ch}}$), az **5.1.3.** alfejezetben a gumiabroncs felső merevségi plafonját ($K_{\text{tire}}$), az **5.2.1–5.2.2.** alfejezetekben pedig a soros tengelyszintű roll-merevségi láncot és a rugalmassági hibaforrások hierarchiáját. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen fejezetben **matematikai optimalizálási módszertant adunk a teljes soros–párhuzamos merevségi lánc tömeg-optimalizált felosztására (*Compliance Budget Allocation*)**, és egzaktul meghatározzuk a **csökkenő hozadék töréspontját (*Diminishing-Returns Knee*)**.

---

## 5.1 Pálya- és kanyartipológiai hajtóerő: Miért „tűnik el” a tervezett rugómerevség a pályán?

A futómű-optimalizálás egyik legrejtettebb hibaforrása, amikor a tervező az 1–4. fejezetek alapján gondosan meghatározott $K_w$, $K_{\text{ARB}}$ és $\text{TLLTD}$ értékeket ideálisan merev szerkezetre tételezi fel. A valós járművön azonban minden kerékerő **soros rugalmasságok láncolatán** halad keresztül a talajtól a főrugóig és a vázon át a másik tengelyig (OptimumG, 2015b, p. 5; Thompson et al., 1998, SAE 983032 & 983051):

1. **Állandósult és nagy oldalerős kanyarok (Skidpad, Sweeper, $a_y = 1.6\text{–}1.8g$):** A véges váz torziós merevség ($K_{\text{ch}}$) „rövidre zárja” az első és hátsó ARB közötti nyomatékátadást, így az effektív elasztikus $\text{LLTD}$ visszahúzódik a statikus tömegeloszlás ($w_F$) felé (Deakin et al., 2000, SAE 2000-01-3554). Ha a pályaoldali ARB-állítás hatástalan, a csapat elveszíti a járműegyensúly hangolhatóságát!
2. **Tranziens szlalom és kerékvetők (Autocross, Endurance):** A himbakartartó (*rocker mount*), pushrod, lengőkar-fül és kerékagy lokális rugalmassága ($K_{\text{install}}$) sorosan kapcsolódik a főrugóval ($K_w$) és a lengéscsillapítóval ($c_w$). Mivel a szerkezeti rugalmasság **csillapítatlan**, a nagyfrekvenciás útgerjesztés és a szlalom-irányváltás során fáziskésést és ellenőrizetlen kerék-lengést okoz — csökkentve a hatásos átviteli hatásfokot:
   $$\eta_{\text{stiff}} = \frac{K_{w,\text{eff}}}{K_{w,\text{nom}}} = \frac{K_{\text{install}}}{K_{\text{install}} + K_{w,\text{nom}}}, \qquad K_{\text{install}} = \left(\sum_{i=1}^{N_{\text{ser}}} \frac{1}{k_i}\right)^{-1}$$
   Ahol $k_i$ a kerékre redukált soros szerkezeti merevségek (lengőkarok, kerékagy/csapágy, pushrod+rocker+csapágy, váz-bekötési fülek).

---

## 5.2 A csökkenő hozadék töréspontja (*Diminishing-Returns Knee*)

### 5.2.1 Váz torziós merevség ($K_{\text{ch}}$) vs. LLTD-hangolhatóság és váztömeg

Definiáljuk a **hangolhatósági hatásfokot (*LLTD Tuning Authority*)** arra, hogy egy nominálisan merev vázon tervezett $\Delta\text{LLTD}_{\text{rigid}} = \text{LLTD}_{\text{rigid}} - w_F$ egyensúlyeltolás hány százaléka jelenik meg ténylegesen a kerekeken véges $K_{\text{ch}}$ mellett:

$$\mathcal{A}_{\text{LLTD}}(K_{\text{ch}}) = \frac{\text{LLTD}_{\text{eff}}(K_{\text{ch}}) - w_F}{\text{LLTD}_{\text{rigid}} - w_F} \cdot 100\%$$

Az I. kötet 3.2.1. alfejezetének 2-csomópontos torziós egyensúlyi egyenletéből egy reprezentatív FS járműre ($K_{\varphi,F} = 400\text{ Nm/}^\circ$, $K_{\varphi,R} = 250\text{ Nm/}^\circ$, $K_{\varphi,\text{tot}} = 650\text{ Nm/}^\circ$, $w_F = 48\%$, $\text{LLTD}_{\text{rigid}} = 61.54\%$) kapott MATLAB-eredmények pontosan kijelölik a **töréspontot**:

#### 5.1. táblázat: A váz torziós merevségének ($K_{\text{ch}}$) csökkenő hozadéka az LLTD-hangolhatóságra ($K_{\varphi,\text{tot}} = 650\text{ Nm/}^\circ$)

| $K_{\text{ch}}$ [Nm/$^\circ$] | $K_{\text{ch}} / K_{\varphi,\text{tot}}$ | $\text{LLTD}_{\text{eff}}$ [%] | Hangolhatóság $\mathcal{A}_{\text{LLTD}}$ [%] | Elveszett tartomány [%] | Határhaszon [%/1000 Nm/$^\circ$] |
|---:|---:|---:|---:|---:|---:|
| $325$ | $0.50\times$ | $57.19\%$ | $67.87\%$ | $32.13\%$ | — |
| $650$ | $1.00\times$ | $58.95\%$ | $80.86\%$ | $19.14\%$ | **$+39.97$** |
| $1300$ | $2.00\times$ | $60.11\%$ | $89.42\%$ | $10.58\%$ | $+13.16$ |
| **$1950$** | **$3.00\times$** | **$60.55\%$** | **$92.69\%$** | **$7.31\%$** | **$+5.03$** |
| **$3250$** | **$5.00\times$** | **$60.93\%$** | **$95.48\%$** | **$4.52\%$** | **$+1.64$** |
| $6500$ | $10.00\times$ | $61.23\%$ | $97.69\%$ | $2.31\%$ | $+0.45$ |
| $10000$ | $15.38\times$ | $61.33\%$ | $98.48\%$ | $1.52\%$ | $+0.23$ |

**Kulcsmegállapítás:** A valódi **csökkenő hozadék töréspontja (*Diminishing-Returns Knee*) $K_{\text{ch}} / K_{\varphi,\text{tot}} \approx 3\text{–}5\times$ ($2000\text{–}3250\text{ Nm/}^\circ$)** környékén van (összhangban Deakin et al., 2000 és Thompson et al., 1998, SAE 983051 eredményeivel, ahol a merev váz 3%-án belülre kerülés jelentette a racionális küszöböt). $5\times$ felett minden további $+1000\text{ Nm/}^\circ$ merevség kevesebb mint $0.5\%$ LLTD-nyereséget ad, miközben a többlet váztömeg ($+2\text{–}5\text{ kg}$) és magasabb $h_{CG}$ nettó köridő-veszteséget okoz!

---

## 5.3 Matematikai optimalizálási feladat: Lagrange-optimális *Compliance Budget*

### 5.3.1 A soros szerkezeti tömeg-allokáció zárt analitikus optimuma

Tekintsünk egy $N$ soros szerkezeti elemből álló futómű-bekötési láncot (lengőkarok, kerékagy/csapágy, pushrod/rocker/csapágy, váz-bekötési fülek), ahol az $i$-edik elem kerékre redukált merevsége közelítőleg lineárisan skálázódik a ráfordított szerkezeti tömeggel: $k_i(m_i) = c_i m_i$ (ahol $c_i$ az elem fajlagos merevség-hatékonysága, $\text{N/(mm}\cdot\text{kg)}$).

- **Döntési változók:** $\mathbf{m} = [m_1, \dots, m_N]^T$ (az egyes szerkezeti elemek tömeg-allokációja egy sarokra), valamint globálisan $K_{\text{ch}}$ (váz torziós tömeg-allokáció).
- **Optimalizálási célfüggvény:** Adott $M_{\text{budget}}$ össztömeg-keret mellett maximalizáljuk a soros eredő beépítési merevséget $K_{\text{install}}(\mathbf{m})$ — ami ekvivalens az eredő rugalmasság (*compliance*) minimalizálásával:
  $$\min_{m_1,\dots,m_N > 0} \; J_{\text{comp}}(\mathbf{m}) = \frac{1}{K_{\text{install}}(\mathbf{m})} = \sum_{i=1}^{N} \frac{1}{c_i m_i} \qquad \text{feltéve, hogy} \quad \sum_{i=1}^{N} m_i \le M_{\text{budget}}$$
- **Egzakt analitikus KKT / Lagrange-megoldás:** A Lagrange-függvény $\mathcal{L}(\mathbf{m}, \lambda) = \sum (c_i m_i)^{-1} + \lambda (\sum m_i - M_{\text{budget}})$ stacionaritási feltétele:
  $$\frac{\partial \mathcal{L}}{\partial m_i} = -\frac{1}{c_i m_i^2} + \lambda = 0 \quad \Longrightarrow \quad m_i^* = M_{\text{budget}} \frac{c_i^{-1/2}}{\sum_{j=1}^N c_j^{-1/2}}, \qquad k_i^* = c_i m_i^* \propto \sqrt{c_i}$$

**Mérnöki alapelv (első elvekből!):** *Egy soros merevségi láncban **SOHA** nem az egyenlő tömegű vagy egyenlő merevségű kialakítás az optimális!* Az optimális tömeg-elosztás $m_i^* \propto 1/\sqrt{c_i}$ — vagyis **több tömeget kell allokálni az alacsony fajlagos merevségű, hajlítással terhelt szűk keresztmetszetekbe (rocker-tartó, himbakar-csapágy, váz-fülek)**, és kevesebbet a már eleve nagy fajlagos merevségű tengelyirányú lengőkarokba!

#### 5.2. táblázat: Egyenlő tömegű vs. Lagrange-optimális *Compliance Budget* ($M_{\text{budget}} = 2.0\text{ kg/sarok}$, $K_{w,\text{nom}} = 40\text{ N/mm}$)

| Soros szerkezeti elem | Fajlagos merevség $c_i$ [N/(mm·kg)] | Egyenlő tömeg $m_{\text{eq}}$ [kg] | $k_{\text{eq}}$ [N/mm] | **Lagrange $m_i^*$ [kg]** | **$k_i^*$ [N/mm]** |
|---|---:|---:|---:|---:|---:|
| Lengőkarok + gömbfejek | $1600$ | $0.500$ | $800.0$ | **$0.342$** | $546.8$ |
| Kerékagy / Upright + csapágy | $900$ | $0.500$ | $450.0$ | **$0.456$** | $410.1$ |
| Pushrod + Rocker + csapágy | $450$ | $0.500$ | $225.0$ | **$0.644$** | $290.0$ |
| Váz-bekötési fülek / válaszfal | $600$ | $0.500$ | $300.0$ | **$0.558$** | $334.9$ |
| **Eredő $K_{\text{install}}$ / $\eta_{\text{stiff}}$** | — | $2.000$ | $88.9$ ($68.97\%$) | **$2.000$** | **$93.4$ ($70.02\%$, $+5.1\%$ ingyen!)** |

*Figyelemre méltó mellék-eredmény:* A táblázat azt is megmutatja, hogy még $K_{\text{install}} = 93.4\text{ N/mm}$ esetén is $\eta_{\text{stiff}} = 70.0\%$ — vagyis a tervezett rugómerevség **30%-a elvész** a szerkezeti alakváltozásban! Ahhoz, hogy $\eta_{\text{stiff}} \ge 85\text{–}90\%$ teljesüljön $K_w = 40\text{ N/mm}$-nél, **$K_{\text{install}} \ge 230\text{–}360\text{ N/mm}$** ($6\text{–}9\times K_w$) szükséges (főként a rocker-tartó és a vázbekötések triangulálásával, növelve magát $c_3, c_4$-et!).

### 5.3.2 Alternatív célérték-alapú tervezés és kritikus összehasonlítás

A klasszikus célérték-módszer ökölszabályokat használ: $K_{\text{ch}} \ge 5\text{–}10\, K_{\varphi,\text{tot}}$ és $K_{\text{install}} \ge 10\, K_w$ (Dixon, 1996, Ch. 1.5; Adams, 1993, Ch. 12).
- **Konvergencia:** Térhálós acélváznál a $K_{\text{ch}} \approx 3\text{–}5\, K_{\varphi,\text{tot}}$ ökölszabály jól egybeesik a törésponttal.
- **Divergencia:** A vakon kitűzött $K_{\text{ch}} \ge 10\, K_{\varphi,\text{tot}}$ cél (pl. $6500\text{ Nm/}^\circ$ egy $650\text{ Nm/}^\circ$-os futóműhöz) felesleges váztömeget kényszerít ki, míg a puszta $K_{\text{install}} \ge 10\, K_w$ cél nem mutatja meg, **melyik** elembe érdemes grammokat fektetni — ezt a Lagrange-kritérium ($c_i m_i^2 = \text{konst.}$) oldja meg egzaktul.

---

## 5.4 Lépésről lépésre alkalmazható mérnöki munkafolyamat és érzékenységi mátrix

1. **Globális $K_{\text{ch}}$ töréspont-számítás:** Az 1. fejezetben meghatározott $K_{\varphi,F}, K_{\varphi,R}$ értékekkel számítsuk ki az $\mathcal{A}_{\text{LLTD}}(K_{\text{ch}})$ görbét, és rögzítsük a váz-célértéket az $\mathcal{A}_{\text{LLTD}} \in [92\%, 95\%]$ törésponton ($K_{\text{ch}} \approx 3.5\text{–}5.0\, K_{\varphi,\text{tot}}$).
2. **Soros *Compliance Budget* felmérése (FEA):** Külön-külön határozzuk meg (egységnyi kerék-erőre) az $1/k_i$ rugalmasságokat és a $c_i = \partial k_i / \partial m_i$ fajlagos merevségeket (lengőkar, upright, rocker+tartó, váz-fül).
3. **Topológiai merevítés ($c_i \uparrow$) majd Lagrange-elosztás ($m_i^*$):** Először geometriával (hajlítás $\to$ húzás/nyomás trianguláció, szélesebb rocker-csapágybázis) növeljük $c_i$-t a leggyengébb elemnél, majd alkalmazzuk a $m_i^* \propto c_i^{-1/2}$ tömeg-allokációt $\eta_{\text{stiff}} \ge 0.85$ eléréséig.
4. **Rugalmas visszacsatolás a dinamikai modellbe:** A ténylegesen elért $K_{\text{ch}}$ és $\eta_{\text{stiff}}$ értékeket írjuk vissza a 6–9. fejezetek rugó-, ARB- és csillapítási modelljeibe (a nominális rugómerevséget $1/\eta_{\text{stiff}}$-fel korrigálva!).

### 5.3. táblázat: Merevség-architektúra és *Compliance Budget* érzékenységi mátrix

| Rendszerelem | Előnyök merevítéskor (*Pros*) | Hátrányok túlméretezéskor (*Cons*) | Csatolt mellékhatások / Hibamódok |
|---|---|---|---|
| **Váz torziós merevség ($K_{\text{ch}}$)** | Nagyobb LLTD-hangolhatóság ($\mathcal{A}_{\text{LLTD}} \to 95\%$); kiszámíthatóbb tranziens válasz | $5\times K_{\varphi,\text{tot}}$ felett drasztikusan csökkenő hozadék; váztömeg és $h_{CG}$ nő | Puha váz esetén a pilóta-visszajelzés bizonytalan, az ARB-állítás „eltűnik” (Deakin et al., 2000) |
| **Rocker & tartóbak ($k_{\text{rocker}}$)** | Közvetlenül javítja $\eta_{\text{stiff}}$-et és a kis sebességű csillapítás pontosságát | Tömeg a váz felső részén (pushrodnál $h_{CG} \uparrow$) | **Leggyakoribb FS hiba:** $1/MR^2$ szorzó miatt a kis $MR$ felnagyítja a rocker-tartó rugalmasságát! (Thompson et al., 1998) |
| **Gumiabroncs ($K_{\text{tire}}$)** | Csökkenti $x_{\text{tire}}$-t (kisebb aero squat) és emeli $K_{\varphi,\text{tire}}$-t | Magasabb $p_{\text{infl}}$ rontja a kontaktfolt tapadását és a nagyfrekvenciás izolációt | Nem „tömeggel” optimalizálható — a teljes lánc fizikai felső korlátja (I. kötet 5.1.3) |
| **Felni & kerékagy ($k_{\text{wheel}}$)** | Csökkenti a kanyarodási camber-veszteséget (Dixon, 1996, p. 45: akár $2^\circ$ hajlás!) | Közvetlenül növeli $m_{NSM}$-et ($\sigma_{F_z} \uparrow$ és $I_{zz} \uparrow$!) | Karbon/kovácsolt felni fajlagos merevsége ($c_i$) itt adja a legnagyobb megtérülést |

![V2-5.1. ábra](figures/fig_v2_5_1.png)

**V2-5.1. ábra:** A váz csavarási merevségének ($K_{\text{ch}}$) csökkenő hozadék töréspontja (*knee*, $K_{\text{ch}}/K_{\varphi,\text{tot}} \approx 5\text{–}8$) a TLLTD-hangolhatóságra, valamint a tömegkötött Lagrange-optimális *Compliance Budget* szétosztása az alrendszerek között.

---

### Hivatkozott források (5. fejezet)

- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 4 (*Bushings & Deflections*) & Ch. 12 (*Frame Design*).
- **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE Technical Paper 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.5 (*Body Stiffness*, pp. 15–17) & Ch. 1.10 (*Wheels*, pp. 45–46).
- **OptimumG (2015b):** *OptimumKinematics — Generic FSAE Case Study*, OptimumG LLC — p. 5 (*Compliance Hierarchy*).
- **Thompson, L. L., Herrick, G. P. & Law, E. H. (1998):** *The Effects of Local Spring Perch Flexibility on Suspension Geometry of a Winston Cup Race Car* (SAE Technical Paper 983032), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 77–92.
- **Thompson, L. L., Soni, P. H., Raju, S. & Law, E. H. (1998):** *The Effects of Chassis Flexibility on Roll Stiffness of a Winston Cup Race Car* (SAE 983051 & SAE 983053), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 93–106, 121–134.


<div class="chapter-break"></div>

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

![V2-6.1. ábra](figures/fig_v2_6_1.png)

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

![V2-6.2. ábra](figures/fig_v2_6_2.png)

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


<div class="chapter-break"></div>

# 7. fejezet: Roll Center (magasság, migráció és roll-tengely dőlés) optimalizálási módszertana
*(Roll Center Height, Migration & Roll Axis Inclination Optimization)*

> **Folytonosság az I. kötettel és az 1–6. fejezettel:** Az I. kötet **3.1.2–3.1.3.** alfejezeteiben levezettük az oldalirányú terhelésátadás három fizikai komponensét ($\Delta F_{z,\text{NSM}}, \Delta F_{z,\text{geom}}, \Delta F_{z,\text{elas}}$) és a *Geo Share* definícióját, a **9.3.1–9.3.2.** alfejezetekben pedig az elölnézeti pillanatnyi forgáspont (FVIC/FVSA), a 3D *Screw Axis Offset* és a *Force-Based Roll Center* (FBRC) számítási módszereit. A II. kötet **3. fejezetében** elemeztük a Double A-Arm (DAA) és az 5-linkes Multilink (ML) topológiák szabadságfokait. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen fejezetben **a Roll Center magasságának ($h_{RC,F}, h_{RC,R}$), a roll-tengely dőlésének ($\theta_{RA}$), valamint a függőleges ($k_{RC}$) és oldalirányú ($\Delta y_{RC}$) RC-migráció optimalizálási módszertanát** vezetjük le első elvekből.

---

## 7.1 Geometriai vs. elasztikus terhelésátadás, jacking-korlát és camber-visszanyerés

### 7.1.1 Pálya- és kanyartipológiai hajtóerő: a *Geo Share* vs. *Jacking* kompromisszum

A Roll Center magasságának ($h_{RC}$) és migrációjának optimalizálását három Formula Student versenyszám-üzemállapot egymásnak feszülő fizikai követelményei vezérlik:

1. **Gyors tranziens szlalom és sikán (Autocross — 100 pont, Endurance — 325 pont, $f_{\text{steer}} \approx 1.0\text{–}1.5\text{ Hz}$):** Magasabb $h_{RC}$ növeli a késedelem nélküli geometriai terhelésátadási hányadot (*Geo Share*) és csökkenti a rugózott dőlési erőkart ($h_{SM} - h_{RA}$), ami gyorsabb, élesebb bekormányzási választ (*turn-in crispness*) és kisebb karosszériadőlést ($\varphi$) ad anélkül, hogy keményebb rugókra lenne szükség (Guiggiani, 2014, Ch. 3.8.8–3.8.9, pp. 76–78).
2. **Állandósult nagy oldalerős kanyar (Skidpad — 75 pont, $a_y = 1.6\text{–}1.8g$):** A külső kerék lényegesen nagyobb oldalirányú erőt termel, mint a belső ($F_{y,\text{out}} > F_{y,\text{in}}$). A talaj feletti Roll Center ($h_{RC} > 0$) miatt a ferde lengőkar-erővonalak nettó felfelé mutató **jacking-erőt (*suspension jacking*)** keltenek, amely megemeli a karosszériát és összehúzza a nyomtávot (Guiggiani, 2014, Ch. 3.8.10, Eqs. 3.106–3.107, p. 79):
   $$F_{\text{jack},i} = (F_{y,\text{out},i} - F_{y,\text{in},i})\,\frac{h_{RC,i}}{T_i / 2}, \qquad \Delta h_{\text{jack},i} = \frac{F_{\text{jack},i}}{K_{\text{heave},i}}, \qquad \Delta T_i = -\frac{4 h_{RC,i}}{T_i}\,\Delta h_{\text{jack},i}$$
   Ha $h_{RC}$ túl magas, a karosszéria kanyarodás közben megemelkedik ($\Delta h_{\text{jack}} > 0$): nő a súlypontmagasság ($h_{CG} \uparrow$), pozitív irányba tolódik a kerékdőlés, elveszik a talajhatású diffúzor-szívás (Katz, 1995), és extrém esetben a belső kerék elemelkedik a talajról (*jacking oversteer* hátul!).
3. **Nagysebességű aero-sweeper ($v = 20\text{–}28\text{ m/s}$, $a_y = 1.7g$):** A 6. fejezetben elemzett *aero squat* ($10\text{–}15\text{ mm}$ süllyedés) lesüllyeszti a dinamikus $h_{RC}$-t, ami megváltoztatja a *Geo Share*-t és a $\text{TLLTD}$-t — ezért a statikus $h_{RC,0}$ értékét kizárólag a **függőleges RC-migrációval ($k_{RC}$)** együtt szabad optimalizálni!

#### 7.1. táblázat: *Geo Share*, dőlésszög és jacking-emelkedés $h_{RC}$ függvényében ($m_{SM} = 210\text{ kg}$, $h_{SM} = 290\text{ mm}$, $T_F = 1.20\text{ m}$, $a_y = 1.7g$, $K_{\varphi,\text{tot}} = 850\text{ Nm/}^\circ$, $K_{\text{heave},F/R} = 65/75\text{ N/mm}$, $\Delta F_y / F_{y,\text{ax}} = 0.50$)

| $h_{RC}$ [mm] | Anti-Roll % ($h_{RC}/h_{SM}$) | *Geo Share* [%] | $M_{\text{roll}}$ [Nm] | $\varphi$ [$^\circ$] | $F_{\text{jack},F}$ [N] | $\Delta h_{\text{jack},F}$ [mm] | $\Delta h_{\text{jack},R}$ [mm] | Mérnöki zóna |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| $-30$ | $-10.3\%$ | $2.5\%$ | $1120.7$ | $1.32^\circ$ | $-42.0$ | $-0.65$ | $-0.62$ | Túl alacsony: nagy dőléskar, túlméretezett ARB-igény |
| $0$ | $0.0\%$ | $11.6\%$ | $1015.6$ | $1.19^\circ$ | $0.0$ | $0.00$ | $0.00$ | Zéró jacking, de alacsony azonnali válasz |
| **$+20$** | **$+6.9\%$** | **$17.7\%$** | **$945.6$** | **$1.11^\circ$** | **$+28.0$** | **$+0.43$** | **$+0.41$** | **Optimális első FS ablak ($15\text{–}35\text{ mm}$)** |
| **$+35$** | **$+12.1\%$** | **$22.3\%$** | **$893.1$** | **$1.05^\circ$** | **$+49.0$** | **$+0.75$** | **$+0.72$** | **Optimális első/hátsó átmenet** |
| **$+50$** | **$+17.2\%$** | **$26.9\%$** | **$840.5$** | **$0.99^\circ$** | **$+70.0$** | **$+1.08$** | **$+1.03$** | **Optimális hátsó FS ablak ($40\text{–}65\text{ mm}$)** |
| $+80$ | $+27.6\%$ | $36.0\%$ | $735.5$ | $0.87^\circ$ | $+112.1$ | $+1.72$ | $+1.65$ | Felső határ: nő a jacking és a track scrub |
| $+120$ | $+41.4\%$ | $48.2\%$ | $595.4$ | $0.70^\circ$ | $+168.1$ | $+2.59$ | $+2.47$ | **Veszélyes zóna:** túlzott jacking, belső kerék elemelés |

*(Megjegyzés: Mitchell, 2006, p. 9 alapján az $h_{RC}/h_{SM}$ **anti-roll százalék** dimenziótlan mutatója közvetlenül skálázható különböző súlypontmagasságú járművek között; FS versenyautón a tipikus optimális tartomány elöl $5\text{–}12\%$, hátul $14\text{–}22\%$.)*

![V2-7.1. ábra](figures/fig_v2_7_1.png)

**V2-7.1. ábra:** A *Roll Center* magasság ($h_{RC}$) kompromisszuma: a geometriai súlyátvitel arány (*Geo Share*) és a karosszéria-dőlésszög ($\varphi$) csökkenése, illetve a *jacking*-emelkedés ($\Delta z_{\text{jack}}$) növekedése 1,8 g oldalgyorsulásnál, kijelölve a 20–45 mm-es FS optimális sávot.

---

### 7.1.2 A roll-tengely dőlésszöge ($\theta_{RA}$) és az FVSA–camber–RC kinematikai csatolás

**Miért előnyös az enyhén előre lejtő roll-tengely ($h_{RC,R} > h_{RC,F}$, $\theta_{RA} \approx 0.5^\circ\text{–}1.8^\circ$)?**
Egy reprezentatív FS konfigurációnál ($h_{RC,F} = 25\text{ mm}$, $h_{RC,R} = 55\text{ mm}$, $L = 1.55\text{ m}$) a roll-tengely dőlésszöge $\theta_{RA} = \arctan\!\left(\frac{h_{RC,R} - h_{RC,F}}{L}\right) = \mathbf{1.11^\circ}$ (előre lejtő), a súlypont alatti magassága $h_{RA} = h_{RC,F} + (h_{RC,R} - h_{RC,F})\frac{a}{L} = \mathbf{40.6\text{ mm}}$ (fontos: Guiggiani, 2014, Ch. 3.8.9, p. 78 igazolja, hogy a billentőnyomaték erőkarja pontosan a *függőleges* $h_{SM} - h_{RA}$ távolság, nem a roll-tengelyre bocsátott merőleges!). Ennek három előnye van:
1. **Stabilabb első aero-platform:** Az alacsonyabb $h_{RC,F}$ elöl minimális jacking-emelkedést ($\Delta h_{\text{jack},F} = +0.54\text{ mm}$) eredményez, így a talajhatásra legérzékenyebb első szárny magassága kanyarban állandó marad.
2. **Kisebb hátsó roll-kar és kisebb hátsó ARB-igény:** A magasabb $h_{RC,R}$ csökkenti a hátsó elasztikus nyomatékot, így hátul puhább ARB (kisebb egykerekes *warp* merevség és jobb kanyarkijárati belső-kerék trakció!) elegendő a cél-TLLTD eléréséhez.
3. **Felső korlát:** Ha $h_{RC,R} > 70\text{–}80\text{ mm}$ ($\theta_{RA} > 2^\circ$), a hátsó jacking ($\Delta h_{\text{jack},R} > 1.5\text{–}2.0\text{ mm}$) és a túlzott hátsó geometriai terhelésátadás hirtelen **kanyarközépi túlkormányozottságot (*jacking oversteer*)** vált ki.

**Az FVSA, camber-visszanyerés és $h_{RC}$ kinematikai csatolása DAA-ban:** Az I. kötet 9.3.1. alfejezete alapján $\frac{\partial\gamma}{\partial z_w} = -\frac{1}{\text{FVSA}_y}$ és a roll-kompenzáció $R_{\text{comp}} = \frac{T/2}{\text{FVSA}_y}$. Rögzített $h_{RC}$ mellett az FVIC magassága **kényszerítetten** $z_{\text{FVIC}} = h_{RC}\frac{\text{FVSA}_y}{T/2}$ (miközben a nyomtáv-csúszás $\frac{\partial(T/2)}{\partial z_w} = \frac{z_{\text{FVIC}}}{\text{FVSA}_y} = \frac{h_{RC}}{T/2}$ kizárólag $h_{RC}$-től függ!). Hagyományos DAA-ban a szűk 10" felni rögzíti a gömbfejek függőleges távolságát ($\Delta Z_{UBJ\text{–}LBJ}$), így rövid $\text{FVSA}_y$ ($800\text{–}1200\text{ mm}$, $50\text{–}75\%$ roll-kompenzáció) eléréséhez erősen összetartó, rövid felső lengőkar szükséges — ez viszont **meredeken növeli az RC-migráció sebességét** berugózáskor és dőléskor!

---

## 7.2 Oldalirányú és függőleges RC-migráció kezelése (DAA vs. 5-linkes Multilink)

### 7.2.1 Függőleges RC-migráció ($k_{RC}$) és a *Force Application Point* (FAP) stabilitási feltétele

Egy szimmetrikus autó **azonnal aszimmetrikussá válik, amint a karosszéria megdől** (Mitchell, 2006, SAE 2006-01-3617, p. 7; Mitchell, 2007, pp. 3–5). Mitchell két alapvető felismerése átírja a hagyományos RC-optimalizálást:

1. **A *Force Application Point* (FAP) és a $k_{RC} \approx 1$ elv:** Dőlés és *aero squat* alatt a hagyományos kinematikai Roll Center (KRC) erősen vándorol oldalirányban — sőt ha az egyik oldal IC-je a talaj alá, a másik fölé kerül, a KRC a nyomtávon kívülre ugrik (*Myth #1–#2*, Mitchell, 2007, p. 5). A valódi fizikai nyomatékegyensúlyt azonban a két oldal független **erőalkalmazási pontja (*Force Application Point*, FAP)** — a kontaktfolt–IC egyenes és a súlypont alatti függőleges sík metszéspontja — határozza meg! A karosszéria akkor „veszi fel stabilan a kanyart” (*takes a set*), ha az FAP–CG erőkar **állandó marad** a kerékút mentén, vagyis a talajhoz képest:
   $$k_{RC,i} = \frac{d h_{\text{FAP},i}}{d h_{\text{chassis},i}} \approx 1.0 \quad \Longleftrightarrow \quad h_{SM} - h_{\text{FAP},i} = \text{konst.}$$
   Számszerű ellenőrzésünk szerint $12\text{ mm}$-es *aero squat* alatt egy rosszul hangolt, nagy migrációjú első futóműnél ($k_{RC,F} = 2.8$) a dinamikus RC $25\text{ mm}$-ről **$-8.6\text{ mm}$-re** (talaj alá!) zuhan, ami $-47.1\text{ N}$ geometriai terhelésátadás-veszteséget és kiszámíthatatlan, sebességfüggő $\text{TLLTD}$-sodródást okoz — míg $k_{RC,F} \approx 1.0$ esetén a RC csak a karosszériával együtt mozog ($+13.0\text{ mm}$, $h_{SM} - h_{RC} = \text{konst.}$)!
2. **A 5. rúd (tie-rod) és a *Force-Based RC* (FBRC) egyezése:** Mitchell (2006, SAE 2006-01-3617, pp. 5–7) bizonyította, hogy az FBRC és a KRC közötti eltérést a kormányösszekötő rúd (*tie-rod*) erőátvétele okozza (amely a caster trail és a kormánykar arányában jelentős oldalerőt vesz fel). Ha a tie-rod meghosszabbítása az 3D pillanatnyi tengelyre (*Instant Center Axis*) mutat — azaz minimalizáljuk a *bump steert* —, akkor **$\text{FBRC} \approx \text{KRC}$** néhány tizedmilliméteren belül!

### 7.2.2 Oldalirányú RC-migráció ($\Delta y_{RC}(\varphi)$) és az 5-linkes Multilink zéró-jacking képessége

Bár maga a KRC oldalirányú koordinátája nem közvetlen billentő-erőkar (Mitchell, 2007, Myth #3), a nagy oldalirányú KRC-vándorlás ($|\Delta y_{RC}| > 50\text{–}80\text{ mm}$ $\varphi = 1.5^\circ$-nál) annak a tünete, hogy a külső és belső oldal FAP-magasságai ($h_{\text{FAP,out}} \neq h_{\text{FAP,in}}$) erősen szétválnak, ami bal/jobb oldali kanyarodási aszimmetriához és nemlineáris jacking-ugráshoz vezet.

**Hogyan tágítja az 5-linkes Multilink (ML) a Pareto-teret a DAA-hoz képest?**
- **Zéró-jacking IC-migráció (Lamers, 2008, Ch. 4.5 & 5.5, pp. 50, 64–66):** Míg DAA-ban a 4 belső csomópont csak szűk tartományban képes egyszerre hangolni $\text{FVSA}$-t, $h_{RC}$-t és $k_{RC}$-t, az 5-linkes ML 30 független koordinátája (3. fejezet) lehetővé teszi az **IC-pálya tudatos formálását**: a külső kerék berugózáskor enyhén *negatív* anti-roll százalékba (talaj alatti IC), a belső kerék kirugózáskor enyhén *pozitív* tartományba vándorol, így a nemlineáris külső és belső gumierők eredő jacking-komponense **kioltja egymást**! Lamers dinamikai validációja igazolta, hogy ezzel a hátsó tengely kanyarodási magasságváltozása **$< 0.5\text{ mm}$**, a teljes jármű CG-magasságváltozása pedig **$< 1.6\text{ mm}$** maradt csúcs-$a_y$-nál!
- **3D térbeli csavartengely és kormányzási aszimmetria (George & Ray, 2018, Ch. 6–7, pp. 39–45):** 5-linkes ML esetén a hagyományos 2D síkbeli RC-számítás hibás; kötelező a **Screw Axis Offset** (I. kötet 9.3.2.) vagy az 5-rudas Jakobi alkalmazása, ÉS ellenőrizni kell a **kormányzott állapotú** ($\delta \neq 0$) RC/FAP-pályát is, mert térbeli ML-ben a kormányzás jelentős aszimmetriát visz a karosszéria pillanatnyi csavartengelyébe!

![V2-7.2. ábra](figures/fig_v2_7_2.png)

**V2-7.2. ábra:** Kétdimenziós *Roll Center* migrációs pályák $\varphi \in [-2,5^\circ; +2,5^\circ]$ dőlés alatt, valamint a $h_{RC}(z_w)$ magasság süllyedése szimmetrikus berugózás (aero leszorítás és fékezés) során konvencionális DAA, optimalizált DAA és zéró-jacking 5-lengőkaros Multilink topológiákra.

---

## 7.3 Teljes optimalizálási módszertan: RC-pálya és roll-tengely

### 7.3.1 Explicit matematikai optimalizálási feladat

- **Döntési változók:**
  - *Konceptuális (cél-tér) szint:* $\mathbf{x}_{\text{dyn}} = [h_{RC,F0},\; h_{RC,R0},\; k_{RC,F},\; k_{RC,R},\; \text{FVSA}_{F},\; \text{FVSA}_{R}]^T$.
  - *Kinematikai (hardpoint) szint:* az inboard bekötési koordináták (DAA: 12 szabad koordináta/tengely; 5-linkes ML: 15 inboard + 15 outboard koordináta/tengely, csomagolási dobozkorlátokon belül; Lamers, 2008, Ch. 4.6, pp. 53–55).

- **Többállapotú ($z_w \times \varphi \times \delta$) célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{RC}}(\mathbf{x}) = \sum_{k \in \mathcal{S}_{\text{kin}}} \alpha_k \left[ w_\gamma \left(\gamma_{\text{out},k}(\mathbf{x}) - \gamma_{\text{opt}}\right)^2 + w_{\text{jack}} \left(\frac{\Delta h_{\text{jack},k}(\mathbf{x})}{h_{\text{jack,ref}}}\right)^2 + w_{\text{mig}} \left(\frac{h_{\text{FAP},k}(\mathbf{x}) - h_{\text{FAP},0} - \Delta z_{\text{ch},k}}{h_{\text{mig,ref}}}\right)^2 + w_{\text{lat}} \left(\frac{\Delta y_{RC,k}(\mathbf{x})}{y_{\text{ref}}}\right)^2 \right]$$
  ahol $\mathcal{S}_{\text{kin}}$ a kritikus kinematikai üzemállapotok rácsa (állandósult Skidpad $\varphi = 1.1^\circ, \delta = 15^\circ$; nagysebességű aero-sweeper $z_{\text{aero}} = -12\text{ mm}, \varphi = 1.0^\circ$; kemény fékezés $z_{\text{brk}} = -15\text{ mm}, \delta = 0^\circ$). Aero-FS autón tipikus súlyok: $w_\gamma = 0.35$, $w_{\text{jack}} = 0.25$, $w_{\text{mig}} = 0.25$, $w_{\text{lat}} = 0.15$.

- **Fizikai és kinematikai kényszerek:**
  1. **Jacking-korlát:** $|\Delta h_{\text{jack},F}| \le 1.5\text{ mm}$ (első aero-stabilitás), $|\Delta h_{\text{jack},R}| \le 2.5\text{ mm}$ csúcs-$a_y$-nál.
  2. **FAP és RC-migráció korlát:** $k_{RC,i} \in [0.8,\; 1.5]$ (FAP–CG erőkar stabilitása), $|\Delta y_{RC,i}(\varphi_{\max})| \le 35\text{–}50\text{ mm}$.
  3. **Roll-tengely dőlés:** $h_{RC,F0} \in [15,\; 35]\text{ mm}$, $h_{RC,R0} \in [40,\; 65]\text{ mm}$, $\theta_{RA} \in [0.5^\circ,\; 1.8^\circ]$ (előre lejtő).
  4. **FBRC–KRC konzisztencia és bump-steer:** $|\text{FBRC}_i - \text{KRC}_i| \le 2.0\text{ mm}$ (tie-rod a 3D IC-tengelyre irányítva; Mitchell, 2006) és $|\partial\delta_{\text{toe}}/\partial z_w| \le 0.015^\circ/\text{mm}$.
  5. **Szerkezeti és csomagolási korlátok:** váz/monocoque bekötési doboz, lengőkar-hossz arány ($L_{\text{upper}} / L_{\text{lower}} \in [0.65, 0.85]$), gömbfej-szögkitérés és 3D ütközésmentesség teljes $z_w \times \delta$ tartományon (Rouelle, 2015, Slide 24; Lamers, 2008, p. 55).

---

### 7.3.2 Alternatív célérték-alapú tervezés és kritikus összehasonlítás

A klasszikus *outside-in* célérték-módszer (Rouelle, 2015, Step 5, Slides 24–30) statikus értékekből szerkeszt: rögzíti az outboard gömbfejeket $\to$ kiválasztja $\text{FVSA}_y$-t a célzott camber-nyereségből ($d\gamma/dz_w \approx -0.035\dots -0.055^\circ/\text{mm}$) $\to$ beállítja $h_{RC,F0} \approx 25\text{ mm}$ és $h_{RC,R0} \approx 50\text{ mm}$ értékeket $\to$ megkapja az inboard síkokat.

- **Konvergencia:** Merev aero-platformú, kis rugóutú ($\Delta z_w \le \pm 15\text{ mm}$, $\varphi \le 0.8^\circ$) DAA autónál a statikus célérték-szerkesztés jól közelíti a numerikus optimumot, mert a kis elmozdulásokon a migráció ($k_{RC}, \Delta y_{RC}$) másodrendű marad.
- **Divergencia:** Nagyobb rugóút, erőteljes *aero squat* ($12\text{–}18\text{ mm}$), 3D anti-dive/anti-squat dőlés vagy **5-linkes Multilink** esetén a statikus szerkesztés csődöt mond: a statikusan ideális $h_{RC,0}$ dinamikus berugózásban a talaj alá zuhanhat ($k_{RC} > 2.5$), vagy nagy kormányzási szögben erős aszimmetriát mutat (George & Ray, 2018). A többállapotú numerikus optimalizálás (pl. *Pattern Search*, Lamers, 2008, p. 54) ezzel szemben a **teljes működési tartományon** simítja ki az FAP-pályát és minimalizálja a nettó jackinget.

---

### 7.3.3 Lépésről lépésre alkalmazható mérnöki döntési munkafolyamat

1. **Outboard burkoló és cél-camber rögzítése:** Rögzítsük a kerékoldali bekötéseket (felni, fék, agymotor) és a gumiabroncs által igényelt dinamikus camber-tartományt ($\gamma_{\text{opt}}$).
2. **Statikus $(h_{RC,F0}, h_{RC,R0}, \theta_{RA})$ és *Geo Share* kijelölése:** A 7.1. táblázat alapján válasszuk ki a kiinduló ablakot ($h_{RC,F0} \in [15, 35]\text{ mm}$, $h_{RC,R0} \in [40, 65]\text{ mm}$, $\theta_{RA} \approx 0.8^\circ\text{–}1.5^\circ$), ellenőrizve a 6. fejezet $K_{\text{heave}}$ értékeivel a jacking-emelkedést ($\Delta h_{\text{jack}} \le 1.5\text{–}2.5\text{ mm}$).
3. **Topológia-specifikus 3D kinematikai optimalizálás:**
   - *DAA esetén:* Optimalizáljuk a 4 inboard pontot a $(\text{FVSA}, k_{RC} \approx 1.0\text{–}1.3, |\Delta y_{RC}| \le 40\text{ mm})$ Pareto-kompromisszumra; ha a camber-igény túl nagy $k_{RC}$-t kényszerít ki, növeljük a castert ($\tau$) a kormányzási camber-nyereséghez!
   - *5-linkes ML esetén:* Optimalizáljuk a 30 koordinátát *Pattern Search* algoritmussal zéró-jacking IC-migrációra (Lamers, 2008) és *Screw Axis Offset* ellenőrzéssel (George & Ray, 2018).
4. **Tie-rod és FBRC-verifikáció:** Igazítsuk a kormányösszekötő rudat a 3D IC-tengelyhez (bump steer $\to 0$), és ellenőrizzük, hogy $|\text{FBRC} - \text{KRC}| \le 2\text{ mm}$ teljesüljön kormányzott állapotban ($\delta \le 20^\circ$) is.
5. **Dinamikai visszacsatolás:** A valós, nemlineáris $h_{\text{FAP},i}(z_w, \varphi, \delta)$ görbéket csatoljuk vissza a 8. fejezet ARB/heave optimalizálójába a dinamikus $\text{TLLTD}$ pontosításához!

---

### 7.3.4 Paraméter-érzékenységi, topológia-összehasonlító és hibamód-mátrix

#### 7.2. táblázat: Roll Center paraméterek és DAA vs. 5-linkes Multilink topológia összehasonlító és hibamód-mátrixa

| Paraméter / Topológia | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatások / Tipikus FS hibamód |
|---|---|---|---|
| **Túl magas $h_{RC}$ ($> 80\text{ mm}$)** | Nagy *Geo Share*, éles tranziens válasz, kisebb $\varphi$ és kisebb ARB-igény | Nagy jacking-erő ($\Delta h_{\text{jack}} \uparrow$), nagyobb *track scrub* | **Kanyarodási *jacking oversteer*:** hátsó megemelkedés, belső kerék elemelés, diffúzor-szívás elvesztése |
| **Föld alatti $h_{RC}$ ($< 0\text{ mm}$)** | Negatív jacking (kanyarban lefelé húzza a vázat — aero-előny lehet!) | Megnő a dőlési erőkar ($h_{SM} - h_{RC} \uparrow$), lassabb tranziens válasz | Túlméretezett ARB-igény $\to$ rossz egykerekes *warp* tapadás és nagyobb $K_{\text{ch}}$ követelmény |
| **Nagy függőleges migráció ($k_{RC} > 2.0$)** | Gyakran rövid felső lengőkar és nagy camber-nyereség mellékterméke | *Aero squat* és fékezés alatt $h_{RC}$ a talaj alá zuhan | **Sebességfüggő TLLTD-drift:** lassú kanyarban semleges autó nagy sebességnél hirtelen egyensúlyt vált |
| **Double A-Arm (DAA)** | Egyszerű, robusztus 3D kinematika; kis tömeg; könnyű setup-ismételhetőség | $\text{FVSA}$, $h_{RC}$ és $k_{RC}$ erősen csatoltak a 4 inboard pont miatt | Szűk 10" felniben a magas camber-cél agresszív $k_{RC}$-t és $\Delta y_{RC}$-t kényszeríthet ki |
| **5-linkes Multilink (ML)** | Szétcsatolja a camber-nyereséget és az IC-migrációt; **zéró-jacking** elérhető (Lamers, 2008) | 30 DOF numerikus szintézist igényel; érzékeny a kormányzási csavartengely-aszimmetriára | 2D RC-módszer hibás! Kötelező a 3D *Screw Axis Offset* / FBRC ellenőrzés (George & Ray, 2018) |

*(Megjegyzés a lengéscsillapító-elrendezésekkel való csatolásról: magas $h_{RC}$ csökkenti az elasztikus roll-szöget $\varphi$, így csökken a sarki damperek roll-dugattyúsebessége — ami alacsony $MR$ mellett rontja a kis sebességű roll-csillapítás felbontását, hacsak nem 3-elemes vagy szétválasztott roll-dampert alkalmazunk; lásd 9. fejezet.)*

---

### Hivatkozott források (7. fejezet)

- **George, S. & Ray, A. (2018):** *Spatial Multi-Link Suspension Analysis using Instantaneous Screw Theory*, Master's Thesis, Chalmers University of Technology — Ch. 6–7 (*Screw Axis Offset Method & Steering Effect on Chassis Screw Axis*, pp. 39–45).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 3.8.8–3.8.11 (*No-Roll Centers, No-Roll Axis & Suspension Jacking*, Eqs. 3.101–3.107, pp. 75–79).
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Robert Bentley — Ch. 6 (*Ground Effect & Ride Height Sensitivity*, Fig. 6-32, p. 202).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology — Ch. 4.5–4.6 & Ch. 5.5 (*Numerical Optimization & Zero-Jacking via IC Migration*, pp. 50–55, 64–66).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 17.4–17.5 (*Suspension Geometry, Vertical–Lateral Force Coupling & Front Packaging*, pp. 620–625).
- **Mitchell, W. C. (2006):** *Force-Based Roll Centers and an Improved Kinematic Roll Center* (SAE Technical Paper 2006-01-3617), SAE International — pp. 1–11.
- **Mitchell, W. C. (2007):** *Roll Center — Myths and Reality*, Wm. C. Mitchell Software — pp. 1–6 (*Force Application Point & Roll Center Myths*).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / FS Symposium Győr — Step 5 (*Inboard Pickup Points & 3D Roll/Pitch Axes*, Slides 24–36).


<div class="chapter-break"></div>

# 8. fejezet: Stabilizátor (ARB) és szétválasztott heave-elem (Z-bar / 3. elem) optimalizálási módszertana
*(Anti-Roll Bar & Decoupled Heave Element Optimization)*

> **Folytonosság az I. kötettel és az 1–7. fejezettel:** Az I. kötet **6.3.1–6.3.3.** alfejezeteiben felírtuk a 2-rugós + ARB és a 3-rugós merevségi mátrixokat, a **7.1–7.2.** alfejezetekben pedig az U-bar, T-bar, forgatható pengés (*blade-adjustable*) ARB és Z-bar konstrukciók mechanikai méretezését. A II. kötet **5–7. fejezeteiben** rögzítettük a váz torziós merevségének ($K_{\text{ch}}$) hatását a $\text{TLLTD}$-hangolhatóságra, a *Travel Budget* heave-merevség igényét és a Roll Center által adott geometriai terhelésátadást. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen fejezetben **a sarokrugók ($K_w$), a stabilizátor ($K_{\varphi,\text{ARB}}$) és a 3. heave-elem ($K_{\text{heave},3}$) közötti optimális merevség-felosztás módszertanát** vezetjük le a heave, roll és egykerekes *warp* módusok egyidejű optimalizálására.

---

## 8.1 Optimális merevség-felosztás sarokrugó, ARB és heave-elem között

### 8.1.1 Pálya- és kanyartipológiai hajtóerő és a három módus (Heave, Roll, Warp) matematikája

A tengelyszintű merevség-felosztást három, egymással élesen versengő Formula Student dinamikus szcenárió vezérli:
1. **Nagysebességű aero-egyenes és fékezés (Autocross, Endurance, $v = 25\text{–}30\text{ m/s}$):** Magas szimmetrikus heave-merevséget ($K_{\text{heave,tot}}$) követel meg a 6. fejezet *Travel Budget* korlátjának teljesítéséhez.
2. **Kanyarodási egyensúly és gyors pályahangolhatóság (Skidpad — 75 pont, Autocross — 100 pont, Endurance — 325 pont):** Pontosan célzott tengelyszintű roll-merevséget ($K_{\varphi,\text{susp},F/R}$) és széles, szerszám nélkül elérhető $\text{TLLTD}$-állítási tartományt igényel a gumiabroncsok és az aszfalt-tapadás változásainak lekövetéséhez (Haubenreich & Law, 2000, SAE 2000-01-3569; Adams, 1993, Ch. 3, p. 18).
3. **Kerékvetőn való áthaladás kanyarodás közben és kanyarkijárati trakció (Autocross, Endurance):** Alacsony egykerekes bukkanó-merevséget ($K_{w,\text{1-wheel}}$), minimális bal–jobb keresztcsatolást és pozitív belső kerék normálerőt ($F_{z,\text{inner}} > 0$) követel meg a belső kerék elemelkedésének (*inside wheel lift*) és a nyitott differenciálművű kipörgés elkerülésére.

**A megvalósítható $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ tervezési régió:** Egy tengelyen (nyomtáv $T$) a két sarki rugó ($K_w$), a 3. heave-elem / Z-bar ($K_{\text{heave},3}$) és az ARB ($K_{\varphi,\text{ARB}} = K_{\text{ARB},w} T^2$) eredő modális merevségei (Dixon, 1996, Ch. 4.10, pp. 209–211; Milliken & Milliken, 1995, Ch. 16.2, pp. 592–593):

$$K_{\text{heave,tot}} = 2 K_w + K_{\text{heave},3}, \qquad K_{\varphi,\text{susp}} = \frac{1}{2} K_w T^2 + K_{\varphi,\text{ARB}}$$

Ebből azonnal leolvasható a hagyományos **2-rugós + ARB** rendszer ($K_{\text{heave},3} = 0$) alapvető fizikai korlátja:

$$K_{\varphi,\text{susp}} = \frac{1}{4}\, K_{\text{heave,tot}}\, T^2 + K_{\varphi,\text{ARB}} \;\ge\; \frac{1}{4}\, K_{\text{heave,tot}}\, T^2$$

Vagyis 2-rugós rendszerrel a $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ síknak **csak a $K_{\varphi,\text{susp}} = \frac{1}{4} K_{\text{heave}} T^2$ egyenes feletti félsíkja** érhető el! Ha egy nagy leszorítóerejű FS autó első tengelyén $K_{\text{heave,req}} = 110\text{ N/mm}$ szükséges ($T_F = 1.20\text{ m}$), akkor a 2-rugós rendszer $K_w = 55\text{ N/mm}$-t kényszerít ki, amivel a rugók önmagukban $K_{\varphi,\text{spr}} = \mathbf{691.2\text{ Nm/}^\circ}$ roll-merevséget adnak — **túllépve a $600\text{ Nm/}^\circ$-os cél-rollmerevséget**, és teljesen megszüntetve az ARB hangolási tartományát! Ezzel szemben a **3. heave-elem / Z-bar** ($K_{\text{heave},3} > 0$) vagy a **teljesen szétválasztott (*decoupled*)** architektúra ($K_w = 0$) megnyitja a **teljes pozitív $(K_{\text{heave}}, K_{\varphi,\text{susp}})$ síknegyedet** (Dixon, 1996, p. 210; Guiggiani, 2014, Ch. 8.8, pp. 266–268).

---

### 8.1.2 Az egykerekes bukkanó-keresztcsatolás ($K_{LR}$) és a *warp* merevség minimalizálása

Írjuk fel a tengely merevségi mátrixát közvetlenül a bal és jobb kerék $(z_L, z_R)$ koordinátáiban (a szimmetrikus $z_h = \frac{z_L+z_R}{2}$ és antiszimmetrikus $\varphi = \frac{z_L-z_R}{T}$ transzformációból):

$$\begin{bmatrix} F_L \\ F_R \end{bmatrix} = \begin{bmatrix} K_w + \frac{1}{4} K_{\text{heave},3} + \frac{K_{\varphi,\text{ARB}}}{T^2} & \frac{1}{4} K_{\text{heave},3} - \frac{K_{\varphi,\text{ARB}}}{T^2} \\ \frac{1}{4} K_{\text{heave},3} - \frac{K_{\varphi,\text{ARB}}}{T^2} & K_w + \frac{1}{4} K_{\text{heave},3} + \frac{K_{\varphi,\text{ARB}}}{T^2} \end{bmatrix} \begin{bmatrix} z_L \\ z_R \end{bmatrix} = \begin{bmatrix} K_{w,\text{1-wheel}} & K_{LR} \\ K_{LR} & K_{w,\text{1-wheel}} \end{bmatrix} \begin{bmatrix} z_L \\ z_R \end{bmatrix}$$

Ez a $2\times 2$-es mátrix két alapvető tervezési tételt tár fel:
1. **Egykerekes bukkanó-merevség:** $K_{w,\text{1-wheel}} = \frac{1}{4} K_{\text{heave,tot}} + \frac{K_{\varphi,\text{susp}}}{T^2}$. Amint látható, adott $(K_{\text{heave,tot}}, K_{\varphi,\text{susp}})$ célpárnál $K_{w,\text{1-wheel}}$ megegyezik a 3-rugós és a teljesen szétválasztott rendszernél — **a 3-rugós rendszer azért puhább egykerekes bukkanón a 2-rugósnál**, mert lehetővé teszi $K_{\varphi,\text{susp}}$ alacsonyan tartását nagy $K_{\text{heave,tot}}$ mellett ($51.37$ vs. $55.00\text{ N/mm}$ a fenti FS példában)!
2. **A bal–jobb keresztcsatolás ($K_{LR}$) eltüntetése:**
   - Hagyományos 2-rugós + ARB tengelyen ($K_{\text{heave},3} = 0$) $K_{LR} = -K_{\varphi,\text{ARB}}/T^2 < 0$: ha a bal kerék felmegy egy kerékvetőre ($z_L > 0$), az ARB a jobb kereket **ellenkező irányba** (felfelé emelve a belső oldalt / elvéve a terhelést!) húzza — ha az ARB-hányad $K_{\varphi,\text{ARB}}/K_{\varphi,\text{susp}} > 0.60\text{–}0.70$, a kanyarban történő kerékvető-átlépés azonnali belső-kerék tapadásvesztést okoz.
   - **3-rugós (sarok + heave + ARB) rendszerben** a heave-elem pozitív ($+\frac{1}{4} K_{\text{heave},3}$) és az ARB negatív ($-\frac{K_{\varphi,\text{ARB}}}{T^2}$) keresztcsatolása **kioltja egymást**! Pontosan $K_{\text{heave},3} = \frac{4 K_{\varphi,\text{ARB}}}{T^2}$ esetén $K_{LR} = 0$, vagyis a két kerék **egykerekes kerékvetőn is teljesen függetlenül mozog**, miközben a tengely egyszerre teljesíti a kemény aero-heave és a pontos roll-célokat!
3. **4-kerekű váz-*warp* merevség és arányos csillapítási figyelmeztetés:** A teljes jármű átlós csavarási (*warp*) merevsége $K_{\text{warp,veh}} = \left(K_{\varphi,\text{ax},F}^{-1} + K_{\varphi,\text{ax},R}^{-1} + K_{\text{ch}}^{-1}\right)^{-1}$ (5. fejezet). Guiggiani (2014, Ch. 8.8, p. 268) nyomatékosan figyelmeztet: ha 3. heave-rugót ($K_{\text{heave},3}$) építünk be **dedikált heave-csillapítás ($c_{\text{heave},3}$) nélkül**, megsérül az arányos csillapítás feltétele ($\mathbf{C} \neq \beta \mathbf{K}$), és a magas frekvenciás heave-módus alulcsillapítottá válik — ennek megoldását a 9. fejezet tárgyalja!

---

### 8.1.3 Elöl–hátul eltérő architektúra-választás, működtetés és topológia (DAA vs. Multilink)

Formula Student versenyautókon gyakran **aszimmetrikus tengely-architektúra** adja a legjobb tömeg–teljesítmény optimumot:
- **Elöl 3-elemű (sarokrugók + 3. heave-rugó/Z-bar + blade-ARB):** Az első szárny és a padlólemez belépőéle a legérzékenyebb a hasmagasságra (*aero squat* + fékezési pitch), ezért elöl megtérül a 3. elem tömege és helyigénye (a pedálbox feletti monocoque-zónában kompakt módon csomagolható).
- **Hátul 2-rugós + finoman hangolható ARB (vagy lágy 3. elem):** Hátul a hajtáslánc, a diffúzor és a féltengelyek szűkítik a csomagolási teret; ha a hátsó *Travel Budget* hangolt MCU *bump-stop/packer*-rel (6. fejezet) teljesíthető, a 2-rugós + alacsony/közepes hátsó ARB (vagy akár ARB-nélküli hátsó tengely!) biztosítja a legjobb kanyarkijárati belső-kerék trakciót és a legkisebb *stiction*-t (Deakin et al., 1998, SAE 983020, p. 115).
- **DAA vs. 5-linkes Multilink (ML) és működtetés hatása:** Mind az ARB, mind a 3. heave-elem hatékonyan kizárólag **himbakaros (pushrod/pullrod)** működtetésre integrálható (közvetlen *direct-acting* futóműnél a lengőkarra kötött ARB droplink hajlítást és lokális compliance-t visz a karba). 5-linkes ML topológiánál (3. fejezet) az ARB/heave bekötése kizárólag az inboard himbakaron keresztül ajánlott, hogy az 5 gömbfejes térbeli rudazat tiszta tengelyirányú erőútvonalai ne torzuljanak.

![V2-8.1. ábra](figures/fig_v2_8_1.png)

**V2-8.1. ábra:** Az elérhető $(K_{\text{heave}}, K_\varphi)$ tervezési tér konvencionális ARB-vel és szétválasztott (*decoupled*) architektúrával, valamint a belső kerék talajterhelésének ($F_{z,\text{in}}$) lecsökkenése 15 mm-es egykerekes kerékvetőn 1,6 g kanyarodás közben a $K_{\text{ARB}}/K_w$ arány függvényében.

---

## 8.2 Teljes optimalizálási módszertan: $(K_{w,F}, K_{w,R}, K_{\text{heave},3}, K_{\varphi,\text{ARB}})$

### 8.2.1 Explicit matematikai optimalizálási feladat

- **Döntési változók:**
  $$\mathbf{x} = \begin{bmatrix} K_{w,F},\; K_{w,R},\; K_{\text{heave},3,F},\; K_{\text{heave},3,R},\; K_{\varphi,\text{ARB},F},\; K_{\varphi,\text{ARB},R} \end{bmatrix}^T$$
- **Célfüggvény:**
  $$\min_{\mathbf{x}} \; J_{\text{ARB-heave}}(\mathbf{x}) = w_1 \sum_{i \in \{F,R\}} \left(\frac{K_{w,\text{1-wheel},i}(\mathbf{x})}{K_{\text{ref}}}\right)^2 + w_2 \sum_{i \in \{F,R\}} \left(\frac{K_{LR,i}(\mathbf{x})}{K_{\text{ref}}}\right)^2 + w_3 \left(\frac{\Delta h_{\text{aero}}(\mathbf{x})}{h_{\text{ref}}}\right)^2 + w_4 \left(\text{TLLTD}_{\text{eff}}(\mathbf{x}) - \text{TLLTD}^*\right)^2$$
  ahol $\text{TLLTD}_{\text{eff}}$ tartalmazza a soros gumiabroncs roll-merevséget ($K_{\varphi,\text{tire},i} = \frac{1}{2} K_{\text{tire},i} T_i^2$; Milliken & Milliken, 1995, p. 592), a 7. fejezet dinamikus Roll Centerét és az 5. fejezet véges vázmerevségét ($K_{\text{ch}}$).
- **Fizikai és hangolhatósági kényszerek:**
  1. **Belső kerék elemelés tiltása (*Inside Wheel Lift*):** $F_{z,\text{inner},i}(a_{y,\max}, v_{\text{low}}) = \frac{F_{z,\text{stat},i} + F_{z,\text{aero},i}}{2} - \Delta F_{z,i} \ge F_{z,\min} \approx 60\text{–}100\text{ N}$ (számpéldánkban $v = 12\text{ m/s}$, $a_y = 1.7g$-nél $\text{TLLTD} = 52\% \Rightarrow F_{z,\text{in},F} = +165.6\text{ N}$ biztonságos, míg $\text{TLLTD} = 70\%$-nál $F_{z,\text{in},F} = -11.0\text{ N}$ — **elemelkedés!**).
  2. **Aero-platform korlát:** $K_{\text{heave,tot},i} \ge K_{\text{heave,req},i}$ (6. fejezet *Travel Budget*).
  3. **Dőlésszög-korlát:** $\varphi(a_{y,\max}) \le \varphi_{\max} \approx 0.9^\circ\text{–}1.2^\circ$.
  4. **Pályaoldali *blade-ARB* hangolási tartomány:** A pengés ARB $\alpha \in [0^\circ, 90^\circ]$ állításával legalább $\Delta\text{LLTD}_{\text{elas}} \ge \pm 8\text{–}10\%$-pont (azaz $\pm 15\%$ relatív eltolás) legyen elérhető (számpéldánkban lágy $K_{w,F} = 25\text{ N/mm}$ mellett $K_{\varphi,\text{ARB},F} \in [100, 1000]\text{ Nm/}^\circ$ pontosan **$45.1\% \to 62.9\%$** $\text{LLTD}_{\text{elas}}$-átfogást ad!).
  5. **ARB-hányad korlát 2-rugós tengelyen:** $K_{\varphi,\text{ARB},i} / K_{\varphi,\text{susp},i} \in [0.25, 0.50]$ (elkerülve az egykerekes *warp*-túlkeményedést).

---

### 8.2.2 Alternatív célérték-alapú tervezés, lépésről lépésre munkafolyamat és architektúra-mátrix

**Célérték-alapú alternatíva és kritikus összehasonlítás:**
A hagyományos célérték-módszer (Milliken & Milliken, 1995, Ch. 16.2 & 16.5, pp. 592, 603) először a *ride* frekvenciából rögzíti $K_{w,i}$-t, majd a cél-dőlési gradiensből ($\partial\varphi/\partial a_y$) és cél-$\text{TLLTD}$-ből soros gumiabroncs-inverzióval közvetlenül megkapja a maradék ARB-merevséget:
$$K_{\varphi,\text{ARB},i}^* = \frac{K_{\varphi,\text{ax},i}^*\, K_{\varphi,\text{tire},i}}{K_{\varphi,\text{tire},i} - K_{\varphi,\text{ax},i}^*} - \frac{1}{2}\, K_{w,i}\, T_i^2$$
- **Konvergencia:** Aero nélküli vagy kis leszorítóerejű FS autón ($K_{\text{heave,req}} \le 4 K_{\varphi,\text{susp}}^* / T^2$) a célérték-inverzió és a numerikus optimum jól egybeesik (optimális ARB-hányad $25\text{–}45\%$).
- **Divergencia:** Nagy aero-csomagnál ($C_L A \ge 3.5\text{ m}^2$) a célérték-inverzió **negatív ARB-merevséget ($K_{\varphi,\text{ARB}}^* < 0$)** ad vissza, ha $K_w$-t az aero-squathoz növelték! Ez matematikailag bizonyítja a 3. heave-elem szükségességét, amelyet a többcélú optimalizáló automatikusan a $K_{LR} \approx 0$ egyensúlyi pontba állít be.

**Lépésről lépésre alkalmazható mérnöki munkafolyamat:**
1. **Megvalósíthatósági teszt:** Ellenőrizzük tengelyenként, hogy a 6. fejezet $K_{\text{heave,req},i}$ és a cél-$K_{\varphi,\text{susp},i}^*$ teljesíti-e a $K_{\varphi,\text{susp},i}^* \ge \frac{1}{4} K_{\text{heave,req},i} T_i^2 + K_{\varphi,\text{ARB,min}}$ feltételt. Ha **igen** $\to$ 2-rugós + ARB; ha **nem** $\to$ 3-rugós (heave/Z-bar) vagy *decoupled* architektúra szükséges!
2. **Sarokrugó–Heave–ARB felosztás:** 3-rugós tengelyen válasszuk $K_{w,i}$-t a mechanikai tapadási optimumra ($\sigma_{F_z}$), töltsük ki a heave-hiányt $K_{\text{heave},3,i} = K_{\text{heave,req},i} - 2 K_{w,i}$-vel, a roll-hiányt pedig $K_{\varphi,\text{ARB},i}$-vel (törekedve $K_{LR} \approx 0$-ra!).
3. **Belső kerék és *blade-ARB* átfogás ellenőrzése:** Verifikáljuk $F_{z,\text{inner}} \ge 80\text{ N}$-t alacsony sebességű csúcs-$a_y$-nál, valamint a $\pm 15\%$ TLLTD-hangolhatóságot véges $K_{\text{ch}}$ mellett (5. fejezet).
4. **Súrlódás (*stiction*) és csillapítási csatolás:** Minimalizáljuk a Z-bar / 3. elem csapágy-hiszterézisét (tűgörgős/golyóscsapágyak, precíz droplink-szögek; Deakin et al., 1998), és adjuk át $K_{\text{heave},3}$ értékét a 9. fejezet csillapítás-optimalizálójának a heave-módus arányos csillapításához!

#### 8.1. táblázat: Merevségi architektúrák és hibamódok összehasonlító mátrixa (2-rugós + ARB vs. 3-rugós vs. Teljesen szétválasztott)

| Szempont / Hiba | 2-rugós + ARB | 3-rugós (Sarok + Heave/Z-bar + ARB) | Teljesen szétválasztott (*Decoupled Heave + Roll*) |
|---|---|---|---|
| **Elérhető $(K_{\text{heave}}, K_\varphi)$ tér** | Korlátozott ($K_\varphi \ge \frac{1}{4} K_{\text{heave}} T^2$) | **Teljes pozitív síknegyed** | **Teljes pozitív síknegyed + független csillapítás!** |
| **Egykerekes $K_{w,\text{1-wheel}}$ & $K_{LR}$** | Nagy aero-nál túl kemény; $K_{LR} < 0$ (ARB-domináns) | **Kisebb $K_{w,\text{1-wheel}}$; $K_{LR} \approx 0$ elérhető!** | Kisebb $K_{w,\text{1-wheel}}$; $K_{LR} \approx 0$ elérhető |
| **Blade-ARB TLLTD-átfogás** | Szűkül kemény főrugónál | **Széles ($\pm 15\text{–}20\%$)** | **Maximális** (tiszta roll-rugó/torziós elem) |
| **Tömeg, csomagolás, *stiction*** | **Legjobb** (legkevesebb csukló) | Közepes (+1 elem, Z-bar csapágy-hiszterézis) | Legbonyolultabb (több himbakar, magasabb gyártási igény) |
| **Tipikus FS hibamód** | Túl kemény hátsó ARB $\to$ belső kerék kipörgés / *lift* | Z-bar súrlódás (*stiction*); alulcsillapított heave-módus | Mechanizmus-holtjáték és elasztikus bekötési veszteség |

---

### Hivatkozott források (8. fejezet)

- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 3 (*Roll Angle & Roll Force Distribution*, pp. 13–18).
- **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE Technical Paper 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.10 (*Roll and Pitch Springing, Z-bar & Anti-Roll Bars*, Figs. 4.10.1–4.10.3, pp. 209–211).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 8.8 (*Interconnected Suspensions & Proportional Damping*, pp. 266–269).
- **Haubenreich, R. W. & Law, E. H. (2000):** *An Investigation into the Effects of Suspension Tuning on the Cornering of a Winston Cup Race Car* (SAE Technical Paper 2000-01-3569), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 135–146.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.2 & Ch. 16.5 (*Roll Rates, Series Tire Compliance & Anti-Roll Bar Sizing*, pp. 592–593, 602–603).


<div class="chapter-break"></div>

# 9. fejezet: Csillapítás-optimalizálás és lengéscsillapító-elrendezési architektúrák (Kiemelt mélyelemzés)
*(Damping Optimization & Damper Layout Architectures — Mandatory Deep Dive)*

> **Folytonosság az I. kötettel és az 1–8. fejezettel:** Az I. kötet **8.1–8.2.** alfejezeteiben levezettük a 2-DOF negyedautó-modell $A_{RMS}$ dinamikus kerékterhelés-mutatóját, a nyomó/húzó aszimmetria alapjait és a szlalom terhelésátadási fáziskésés ($\phi_{\text{lag}}$) egyenleteit. A II. kötet **5–8. fejezeteiben** meghatároztuk a váz/bekötési átviteli hatásfokot ($\eta_{\text{stiff}}$), a nemlineáris $MR(z_w)$ görbét, a Guiggiani-féle $(\rho, \eta)$ modális csomópontokat, valamint a 3. heave-elem és az ARB merevségi felosztását. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen kiemelt mélyelemző fejezetben **a négy fő lengéscsillapító-architektúra modális csillapítási mátrixait, az $MR(z_w)$-függő kétsebességű szelepelési skálázást, és a 4-sarkos korlátot áttörő szétválasztott csillapítás-optimalizálási módszertant** vezetjük le teljes mélységben.

---

## 9.1 Lengéscsillapító-elrendezési architektúrák rendszerszintű elemzése és kiválasztása

### 9.1.1 Hagyományos 4-sarkos független csillapítók (*4-Corner Independent Dampers*) és a modális csatolás korlátja

Egy hagyományos 4-sarkos futóműben mind a négy kerékhez egy-egy független lengéscsillapító ($c_{w,F}$ elöl, $c_{w,R}$ hátul kerékre redukálva) tartozik. Ha a tengely négy keréksebességét ($\dot{\mathbf{z}}_w = [\dot{z}_{FL}, \dot{z}_{FR}, \dot{z}_{RL}, \dot{z}_{RR}]^T$) áttesszük a jármű négy globális **modális koordinátájába** ($\dot{\mathbf{q}} = [\dot{z}_h,\; \dot{\theta},\; \dot{\varphi},\; \dot{w}]^T$: *heave, pitch, roll, warp*) a $\dot{\mathbf{z}}_w = \mathbf{T}\,\dot{\mathbf{q}}$ kinematikai mátrixszal, akkor a modális csillapítási mátrix:

$$\mathbf{C}_{\text{modal}} = \mathbf{T}^T\,\mathbf{C}_{\text{damper}}\,\mathbf{T}$$

Egy adott tengelyen (nyomtáv $T$, sarki kerékcsillapítás $c_w$) a szimmetrikus heave- és az antiszimmetrikus roll-csillapítás **kényszerítetten össze van csatolva**:

$$C_{\text{heave}} = 2\,c_w, \qquad C_{\text{roll}} = \frac{1}{2}\,c_w\, T^2 \quad \Longrightarrow \quad \frac{\zeta_{\text{roll}}}{\zeta_{\text{heave}}} = \frac{T^2}{4}\sqrt{\frac{K_{\text{heave,tot}}\, m_{\text{ax}}}{K_{\varphi,\text{susp}}\, I_{xx,\text{ax}}}}$$

**A 4-sarkos elrendezés alapvető fizikai csapdája (MATLAB-igazolás egy 3-rugós aero-FS első tengelyre: $m_{\text{ax},F} = 100.8\text{ kg}$, $I_{xx,F} = 16.8\text{ kg}\cdot\text{m}^2$, $T_F = 1.20\text{ m}$, $K_{\text{heave,tot}} = 110\text{ N/mm}$, $K_{\varphi,\text{susp}} = 600\text{ Nm/}^\circ$):**
- **Ha $c_w = 1400\text{ Ns/m}$-re állítjuk** a 2-DOF negyedautó tapadási optimumához ($A_{RMS,\min} = \mathbf{109.80\text{ N/mm}}$): $\zeta_{\text{roll}} = \mathbf{0.663}$ (kiváló dőléscsillapítás), **DE** a kemény 3. heave-rugó miatt $\zeta_{\text{heave}} = \mathbf{0.420}$ — az aero-platform heave/pitch módusa alulcsillapított marad és beleng bukkanókon!
- **Ha $c_w = 2400\text{ Ns/m}$-re emeljük** a $\zeta_{\text{heave}} = \mathbf{0.721}$ aero-kontroll eléréséhez: $\zeta_{\text{roll}}$ elszáll **$\mathbf{1.137}$-re** (túlcsillapított, lomha bekormányzás!), miközben $A_{RMS}$ $111.75\text{ N/mm}$-re romlik ($c_w = 3200\text{ Ns/m}$-nél már $\zeta_{\text{roll}} = 1.516$ és $A_{RMS} = 115.17\text{ N/mm}$!).

A 4-sarkos rendszer tehát a $(\zeta_{\text{heave}}, \zeta_{\text{roll}}, \sigma_{F_z})$ térben **egyetlen egydimenziós görbére kényszerül** — ha az egyik módus optimális, a másik szükségszerűen kompromisszumos!

---

### 9.1.2 3-elemű / 3-damperes rendszerek (*3-Element / 3-Damper Systems*)

A 8. fejezetben bevezetett 3. heave-rugóval párhuzamosan egy **dedikált 3. heave-lengéscsillapítót** ($c_{\text{heave},3}$) építünk be a két himbakar közé (vagy alternatívaként dedikált 3. roll-dampert). Ekkor a tengely modális csillapítási mátrixa:

$$C_{\text{heave}} = 2\,c_w + c_{\text{heave},3}, \qquad C_{\text{roll}} = \frac{1}{2}\,c_w\, T^2$$

**Hogyan töri át a 4-sarkos korlátot?** A fenti FS számpéldában a sarki dampereket az $A_{RMS}$- és roll-optimumon tartjuk ($c_w = 1800\text{ Ns/m} \Rightarrow \zeta_{\text{roll}} = \mathbf{0.853}$, $A_{RMS} = 109.99\text{ N/mm}$), és hozzáadunk egy $c_{\text{heave},3} = 1200\text{ Ns/m}$-es központi heave-dampert: ezzel $\zeta_{\text{heave}}$ **$0.541$-ről $\mathbf{0.721}$-re ugrik**, miközben $\zeta_{\text{roll}}$ **pontosan változatlan marad**! Ráadásul a 3. heave-damper kis sebességű (LS) szelepelése agresszívan fékezi a fékezési bólintást és az aero-süllyedést, míg a sarki damperek nagysebességű (HS) *blow-off* szelepei puhán elnyelik az egykerekes kerékvetőket (Newey, 2017; Guiggiani, 2014, Ch. 8.8, p. 268).

---

### 9.1.3 Teljesen szétválasztott modális elrendezések (*Fully Decoupled Modal Layouts*)

Ha a sarki lengéscsillapítókat teljesen elhagyjuk ($c_w = 0$), és tengelyenként egy **dedikált heave-dampert** ($c_H$) valamint egy **dedikált roll-dampert** ($c_R$) hajtunk meg T-bar / Z-bar / himbakaros mechanizmussal (2 damper/tengely; Staniforth, 1988; Dixon, 1996, Ch. 4.10, p. 210), akkor a tengely modális mátrixa tisztán diagonális:

$$\mathbf{C}_{\text{ax,decoupled}} = \begin{bmatrix} c_H & 0 \\ 0 & c_R \end{bmatrix}$$

- **Előny:** A teljes $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ sík szabadon bejárható (pl. magas $\zeta_{\text{heave}} = 0.75$ az aero-platformhoz és alacsonyabb $\zeta_{\text{roll}} = 0.55$ az éles szlalom-reakcióhoz, amely 3-damperes rendszerrel sem érhető el, ha $c_w$ már önmagában túllépi $\zeta_{\text{roll}}$-t!).
- **Korlát és tömeg/súrlódási ár:** (1) Egykerekes *wheel-hop* ($10\text{–}18\text{ Hz}$) módban a kerék egyszerre mozdítja a heave- és a roll-mechanizmust, így az egykerekes csillapítás $c_{w,\text{1-wheel}} = \frac{1}{4} c_H + c_R/T^2$ továbbra is csatolt; (2) A T-bar/Z-bar csuklóinak többlet mechanikai súrlódása (*stiction*) és rugalmassága (*compliance*) könnyen rontja a kis amplitúdójú talajkövetést (Dixon, 1996, Ch. 4.13, p. 219). A **4-módusú (heave/roll/pitch/warp) teljes szétcsatolás** elvben megvalósítható, de FS tömeg- és csomagolási korlátok mellett túl bonyolult.

---

### 9.1.4 Mechanikusan és hidraulikusan összekapcsolt rendszerek (*Interconnected / FRIC*) és az *Inerter*

- **Első–hátsó hidraulikus keresztcsatolás (Tenneco Kinetic & F1 FRIC-elv):** Kőfalusi (2014, 3.4.4. fej., pp. 38–39) részletezi a Tenneco Kinetic rendszert, ahol az első és hátsó hidraulikus munkahengerek keresztbe kötött olajterei átlós *warp* mozgásnál szabadon átengedik az olajat ($K_{\text{warp}}, C_{\text{warp}} \to 0$ — tökéletes kerékvető-elnyelés!), tiszta dőléskor (*roll*) vagy bólintáskor (*pitch*) viszont az ellentétes nyomások hidraulikusan összezárnak, nagy roll-/pitch-merevséget és -csillapítást adva! Az F1-es **FRIC** (*Front-to-Rear Interconnected Suspension*) ugyanezt az elvet alkalmazta a fékezési bólintás csökkentésére és az aero-platform szintezésére (Guiggiani, 2014, Ch. 8.8, pp. 267–268).
- **Az *Inerter* (J-damper) mint nagyfrekvenciás tapadás-optimalizáló:** Az inerter relatív gyorsulással arányos erőt fejt ki ($F_b = b(\ddot{z}_1 - \ddot{z}_2)$), így a frekvenciatartományban a rugómerevség $K_w \to K_w - b\Omega^2$ alakban módosul (Guiggiani, 2014, Ch. 8.2.1 & 8.3.3, pp. 243–251). Statikus és lassú aero-terheléseknél ($\Omega \approx 0$) megmarad a teljes kemény rugómerevség, a $10\text{–}20\text{ Hz}$-es kerék-ugrálási sávban viszont az inerter „lágyítja” a futóművet, drasztikusan csökkentve $\sigma_{F_z}$-t (jellemzően $10\text{–}20\%$-kal keményebb rugót enged meg tapadásvesztés nélkül!).

![V2-9.1. ábra](figures/fig_v2_9_1.png)

**V2-9.1. ábra:** A négy fő Formula Student lengéscsillapító-architektúra (klasszikus 4-sarkos, 3-damperes +Heave, 2-damperes teljesen szétválasztott, hidraulikus *interconnected*) modális erőfolyam-sémája (*Heave/Pitch*, *Roll*, *Warp*) és összehasonlító értékelése.

---

### 9.1.5 Működtetési és csomagolási hatások: $MR(z_w)$-skálázás, *compliance*, *stiction* és hőterhelés

1. **A nemlineáris $MR(z_w)$ kettős skálázási hatása és a *blow-off* töréspont vándorlása:** A keréksebesség és a dugattyúsebesség kapcsolata $v_d = v_w / MR(z_w)$, a kerékre redukált csillapítóerő pedig $F_w(v_w) = F_d\!\left(v_w / MR(z_w)\right) / MR(z_w)$. Egy kétsebességű degresszív dampernél ($v_{d,\text{knee}} = 50\text{ mm/s}$, $c_{LS} = 2500\text{ Ns/m}$, $c_{HS} = 900\text{ Ns/m}$):
   - A kerékszintű meredekség **$1/MR^2$-rel** skálázódik ($MR = 0.90 \to 1.35$ változásra $c_{w,LS}$ **$3086.4 \to 1371.7\text{ Ns/m}$-re, azaz $-55.6\%$-kal zuhan!**).
   - A szelepnyitási töréspont (*blow-off knee*) **lineárisan** eltolódik: $v_{w,\text{knee}} = MR(z_w)\,v_{d,\text{knee}}$ ($45.0 \to 67.5\text{ mm/s}$, **$+50\%$ eltolódás!**).
   - **Kritikus tervezési szabály:** Túl nagy $MR$ ($MR > 1.35\text{–}1.50$, azaz túl rövid damper-löket a kerékúthoz képest) drasztikusan lecsökkenti a dugattyúsebességet ($v_d \downarrow$), így a kis sebességű tartományban a gömbfej-holtjáték és a tömítés-rugalmasság elnyeli a finom csillapítást! Optimális tartomány: $MR_0 \in [0.95, 1.15]$ (közvetlen *direct-acting* vs. pushrod/pullrod összehasonlításban a himbakaros elrendezés teszi lehetővé az optimális $MR_0$ beállítását).
2. **Beépítési rugalmasság (*installation compliance*) és *boulevard jerk*:** Ha a himbakar-tartó vagy pushrod rugalmassága (5. fejezet) sorosan kapcsolódik a damperrel, a nagyfrekvenciás útgerjesztést a csillapítatlan konzol-hajlás „rövidre zárja” (*series spring softening* a damper előtt). A csuklók és tömítések Coulomb-súrlódása (*stiction*) kis erőknél összezárja a futóművet (*boulevard jerk*: a kasztni és a kerék egy tömbként pattog a csillapítatlan gumin; Dixon, 1996, Ch. 4.13, p. 219).
3. **Termikus konzisztencia (22 km Endurance) és kavitáció:** A disszipált mozgási energia közvetlenül melegíti a damperolajat ($c_p \approx 2.5\text{ J/(g}\cdot\text{K)}$, egyetlen löket akár $+0.5^\circ\text{C}$ lokális hőmérséklet-emelkedést okoz; Dixon, 1996, Ch. 4.12, p. 218). Rövid löketű (nagy $MR$-ű), kis olajtérfogatú FS dampereknél Endurance-on az olaj viszkozitásesése (*thermal fade*) elhangolja a kis sebességű csillapítást — ezt nagy viszkozitási indexű olajjal, külső tartályos (*remote reservoir*) egycsöves (*monotube*) nitrogéntöltésű ($p_{\text{gas}} \approx 1.5\text{–}2.5\text{ MPa}$) kivitellel előzzük meg, amely egyben meggátolja a $100\text{ kPa}$ alatti kavitációt és olajhabosodást is (Dixon, 1996, p. 215; Milliken & Milliken, 1995, Ch. 22.6, p. 823).
4. **DAA vs. 5-linkes Multilink (ML) topológia hatása:** 5-linkes ML futóművön a $+4$ extra gömbfej/sarok megnöveli a parazita súrlódást (*stiction*), a kerékagyra kötött pushrod pedig kormányzáskor enyhén módosítja $MR(\delta)$-t — ezért ML esetén alacsony súrlódású, precíziós teflonbetétes gömbfejek és $MR_0 \approx 1.00$ körüli himbakar-áttétel kiemelten fontos!

![V2-9.2. ábra](figures/fig_v2_9_2.png)

**V2-9.2. ábra:** A nemlineáris áttételi viszony ($MR(z_w)$) négyzetes csillapítási skálázása és a $v_{w,\text{knee}}$ töréspont eltolódása kerékszinten, valamint a soros beépítési merevség ($K_{\text{install}}$) okozta nagyfrekvenciás csillapítási hatékonyságvesztés a 13 Hz-es kerék-hop tartományban.

---

## 9.2 Kétsebességű, aszimmetrikus és modális csillapítás-optimalizálás

### 9.2.1 Kis sebességű tartomány (*Low-Speed*, $v_d < 50\text{–}100\text{ mm/s}$: LSC / LSR)
A kis dugattyúsebességeket a karosszéria-mozgások ($1\text{–}4\text{ Hz}$: roll, pitch, heave) dominálják. Mivel az I. kötet 8.2.3. alfejezetében igazoltuk, hogy egy merev aero-FS autón a szlalom fáziskésése ($\phi_{\text{lag}}$) önmagában kicsi ($< 0.5^\circ$), az LSC és LSR valódi optimalizálási szerepe:
1. **Tranziens kanyarbejárati/kijárati $\text{LLTD}$-irányítás:** A bekormányzás első $0.1\text{–}0.25\text{ s}$-ában az első LSC és a hátsó LSR növelése gyorsítja az első tengely terhelésátadását (stabilabb, kevésbé túlkormányozott bejárat), míg a hátsó LSC / első LSR növelése élesebb bejáratot és lassabb fékezés-végi orr-emelkedést (*pitch-back*) ad az állandósult apex-$\text{TLLTD}$ megváltoztatása nélkül (Smith, 1978).
2. **Aero-platform sebesség-kontroll:** A 3. heave-damper kis sebességű csillapítása ($\zeta_{\text{heave,LS}} \approx 0.65\text{–}0.85$) csillapítja a féktávon fellépő bólintási túllendülést, megőrizve a $\text{CoP}$-stabilitást (Cambiaghi & Gadola, 1998, SAE 983023).

### 9.2.2 Nagy sebességű tartomány (*High-Speed*, $v_d > 100\text{–}300\text{ mm/s}$: HSC / HSR)
A nagy dugattyúsebességeket az útfelületi egyenetlenségek (ISO C PSD), a $10\text{–}18\text{ Hz}$-es kerék-ugrálás (*wheel-hop*) és a $25\text{–}40\text{ mm}$-es kerékvetők ($v_w > 0.5\text{ m/s}$) keltik. A passzív futómű alap-kompromisszuma miatt (Rajamani, 2006, Ch. 10.6–10.8, pp. 305–315; Milliken & Milliken, 1995, Ch. 22.4, p. 811) a nagy sebességű szelepelésnek **degresszívnek (*blow-off*)** kell lennie ($c_{HS} \approx 0.30\text{–}0.45\, c_{LS}$), hogy a $5\text{–}12\text{ Hz}$-es sávban ne zárja hidraulikusan össze a kereket a vázzal, miközben a $15\text{–}18\text{ Hz}$-es kerék-ugrálási csúcsot $\zeta_{\text{unsprung}} \approx 0.35\text{–}0.50$ értékkel elnyomja.

### 9.2.3 Nyomó/húzó aszimmetria (*Bump/Rebound*) és arányos csillapítás
- **Optimális $c_{\text{comp}}/c_{\text{reb}}$ arány:** Dixon (1996, Ch. 4.12, pp. 216–217) alapján a teljes csillapítás $60\text{–}70\%$-a húzó (*rebound*), $30\text{–}40\%$-a nyomó (*bump*) irányban ideális (azaz $c_{\text{reb}}/c_{\text{comp}} \approx 1.5\text{–}2.3$). Ha $c_{\text{reb}}/c_{\text{comp}} > 2.5\text{–}3.0$, egyenetlen pályán **damper jacking** lép fel: a húzóirányú nettó átlagerő behúzza a karosszériát a rugóútba, csökkentve $h_{\text{dyn}}$-t a *stall*-határ felé!
- **Guiggiani-féle arányos csillapítási feltétel:** A 6. fejezetben meghatározott fix, szinkron pitch–heave modális csomópontok fenntartásához az első és hátsó tengely kis sebességű heave-csillapításának követnie kell a soros ride merevségek arányát (Guiggiani, 2014, Ch. 8.5.3 & 8.7, Eqs. 8.67, p. 257):
  $$\frac{c_{\text{heave},F}}{K_{r,\text{ax},F}} \approx \frac{c_{\text{heave},R}}{K_{r,\text{ax},R}} = \beta$$

---

## 9.3 Kvantitatív optimalizálási módszertan és architektúra-választási keretrendszer

### 9.3.1 Explicit matematikai optimalizálási feladat mind a 4 architektúrára

- **Döntési változók (architektúra-függő dimenzióval):**
  $$\mathbf{x}_{\text{damp}} = \begin{bmatrix} \mathbf{c}_{LS,c},\; \mathbf{c}_{LS,r},\; \mathbf{c}_{HS,c},\; \mathbf{c}_{HS,r},\; \mathbf{v}_{\text{knee}} \end{bmatrix}^T$$
  *(4-sarkosnál: elöl/hátul sarki damperek; 3-damperesnél: +3. heave-damper; teljesen szétválasztottnál: külön heave- és roll-damper vektor; összekapcsoltnál: +keresztcsatorna-szelep és opcionális $b$ inertancia.)*
- **Pályasúlyozott többkritériumú célfüggvény:**
  $$\min_{\mathbf{x}_{\text{damp}}} \; J_{\text{damp}} = w_{\text{grip}} \frac{\sigma_{F_z}^2(\mathbf{x}_{\text{damp}})}{\sigma_{F_z,\text{ref}}^2} + w_{\text{trans}} \left[\left(\frac{\phi_{\text{lag}}}{\phi_{\text{ref}}}\right)^2 + \left(\frac{\Delta\text{LLTD}_{\text{trans}}}{\Delta\text{LLTD}_{\text{ref}}}\right)^2\right] + w_{\text{aero}} \frac{\int_0^T \left(\Delta h_{\text{heave}}^2 + L^2\theta^2\right) dt}{H_{\text{ref}}^2} + w_{\text{kerb}} \frac{F_{z,\text{peak,kerb}}}{F_{\text{ref}}}$$
  *(Endurance/Autocross aero-FS súlyok: $w_{\text{grip}} = 0.40$, $w_{\text{aero}} = 0.30$, $w_{\text{trans}} = 0.15$, $w_{\text{kerb}} = 0.15$.)*
- **Fizikai és üzemi kényszerek:**
  1. **Kavitációs határ:** $p_{\min}(v_{d,\max}) = p_{\text{gas}} - \Delta p_{\text{valve}} > 100\text{ kPa}$ (Dixon, 1996, p. 215).
  2. ***Damper jacking* korlát:** $c_{\text{reb}} / c_{\text{comp}} \in [1.3,\; 2.4]$ és $|\overline{\Delta z}_{\text{jack,PSD}}| \le 1.5\text{ mm}$ ISO C pályán.
  3. **Arányos csillapítási tűrés:** $\left|\frac{c_{\text{heave},F}/K_{r,\text{ax},F}}{c_{\text{heave},R}/K_{r,\text{ax},R}} - 1\right| \le 0.15$.
  4. **Termikus Endurance-korlát:** $\Delta T_{\text{oil}}(22\text{ km}) \le 45^\circ\text{C}$ (viszkozitás-stabilitás).
  5. **Rendszertömeg és csomagolás:** $m_{\text{damp,sys}} \le m_{\max}$.

![V2-9.3. ábra](figures/fig_v2_9_3.png)

**V2-9.3. ábra:** Elérhető $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ modális csillapítási tartományok és a tapadás-ingadozás ($\sigma_{F_z}/F_{z0}$) vs. dőlés-beállási idő ($t_{\text{settle}}$) Pareto-front összevetése 4-sarkos, 3-damperes és teljesen szétválasztott (*decoupled*) architektúrákra.

---

### 9.3.2 Célérték-alternatíva, döntési fa és összehasonlító mátrixok

**Célérték-alapú alternatíva és összehasonlítás:**
A célérték-módszer modális relatív csillapítási célokat tűz ki: $\zeta_{\text{heave,LS}} \approx 0.65\text{–}0.80$, $\zeta_{\text{roll,LS}} \approx 0.60\text{–}0.75$, $\zeta_{\text{unsprung,HS}} \approx 0.35\text{–}0.50$ ($c_{\text{comp}}/c_{\text{reb}} \approx 0.55\text{–}0.65$), és az 1-DOF kritikus csillapításból számolja ki $c_d = \zeta\, c_{\text{crit}}\, MR_0^2$-t.
- **Konvergencia:** Aero nélküli, 2-rugós FS autón a célérték-módszer közel optimális 4-sarkos klikk-beállítást ad.
- **Divergencia:** 3-rugós aero-autón, kétsebességű degresszív szelepelésnél és nemlineáris $MR(z_w)$ mellett a lineáris 1-DOF célérték nem kezeli sem a $v_{w,\text{knee}}$ eltolódását, sem az ISO C spektrális $\sigma_{F_z}$-t, sem a *damper jacking* nemlinearitását — ezeket a többcélú optimalizáló oldja meg egzaktul.

**Formula Student lengéscsillapító-architektúra döntési algoritmus (lépésről lépésre):**
1. **Aero- és rugó-architektúra ellenőrzése:** Ha az autó 2-rugós ($C_L A < 3.0\text{ m}^2$) $\to$ **4-sarkos, 4-utas (LSC/LSR/HSC/HSR) állítható damper** (legkisebb tömeg és *stiction*).
2. **Nagy aero + 3. heave-rugó esetén ($C_L A \ge 3.5\text{ m}^2$):** Ellenőrizzük a 4-sarkos csatolási arányt ($\zeta_{\text{roll}}/\zeta_{\text{heave}}$). Ha az $A_{RMS}$-optimális sarki dampernél $\zeta_{\text{heave}} < 0.55$ $\to$ válasszuk a **3-damperes rendszert** (elöl dedikált 3. heave-damperrel, hátul 2 sarki damperrel — a legjobb teljesítmény/komplexitás arány FS-ben!).
3. **Csúcsszintű monocoque + dedikált 4-post/K&C validáció esetén:** Vizsgáljuk a **teljesen szétválasztott (2 damper/tengely)** vagy **inerterrel kiegészített** 3. elemet, szigorú *stiction*-méréssel ($< 30\text{ N}$ keréken).
4. **Szelepelés és $MR$ hangolás:** Rögzítsük $MR_0 \in [0.95, 1.15]$-re (kerülve a túl nagy $MR$-t!), állítsuk be a $v_{d,\text{knee}} \approx 40\text{–}60\text{ mm/s}$ töréspontot, ellenőrizzük az arányos csillapítást ($\beta_F \approx \beta_R$) és a $c_{\text{reb}}/c_{\text{comp}} \le 2.4$ korlátot, majd validáljuk dinamométeren és pályateszten (olajhőmérséklet-méréssel!).

#### 9.1. táblázat: A 4 fő lengéscsillapító-architektúra teljes körű összehasonlítása Formula Student alkalmazásra

| Szempont | 1. 4-sarkos független | 2. 3-elemű / 3-damperes (Sarok + 3. Heave) | 3. Teljesen szétválasztott (Heave + Roll, 2/tengely) | 4. Összekapcsolt (FRIC / Kinetic) + Inerter |
|---|---|---|---|---|
| **Független csillapított módusok** | 2 (elöl/hátul, heave–roll csatolt!) | **3–4** (roll + kerék-hop külön a heave-től) | **4** (heave és roll 100% független elöl/hátul) | **4 + frekvencia-szelektív** (warp = 0, inerter) |
| **Elérhető $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ tér** | 1D egyenes (erős kompromisszum!) | Félsík ($\zeta_{\text{heave}} \ge \zeta_{\text{heave,corner}}$) | **Teljes 2D sík** | **Teljes 4D modális tér** |
| **Kerék-ugrálás ($\sigma_{F_z}$) & kerékvető** | Jó (ha nem túl kemény az aero miatt) | **Kiváló** (lágy sarki HSC + kemény 3. LS!) | Közepes–jó (mechanizmus-*stiction* korlátoz!) | **Elméleti legjobb** (zéró warp + inerter) |
| **Tömeg, csomagolás, *stiction*** | **Legjobb** (4 egység, min. súrlódás) | Jó (+1–2 kis heave-damper, alacsony *stiction*) | Közepes–rossz (T-bar/Z-bar csuklósúrlódás) | Legrosszabb (hidraulika, tömítések, légtelenítés) |
| **FS megtérülés és ajánlás** | **Ideális kis/közepes aero-hoz** | **Legjobb választás nagy aero-FS autóhoz!** | Csak precíziós CNC-vel és K&C padon ajánlott | Kutatási/csúcskategória (FS szabályzat-ellenőrzés!) |

#### 9.2. táblázat: Csillapítási paraméterek érzékenységi és hibamód-mátrixa

| Paraméter / Hiba | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatás / Tipikus FS hibamód |
|---|---|---|---|
| **Túl nagy $MR_0$ ($> 1.40$)** | Rövidebb damper-löket, könnyebb csomagolás | Kicsi dugattyúsebesség ($v_d = v_w/MR$), $1/MR^2$ csillapításvesztés | Holtjáték-dominancia, rossz LS szelepfelbontás, gyors rövid-löketű olajmelegedés! |
| **Nem-arányos csillapítás ($\beta_F \neq \beta_R$)** | — (gyakran véletlen elhangolás eredménye) | Megszűnnek a fix pitch–heave csomópontok | Vándorló csomópontok bukkanó után $\to$ bizonytalan aero-CoP és pilóta-érzet (Guiggiani, 2014) |
| **Túlzott rebound ($c_{\text{reb}}/c_{\text{comp}} > 2.5$)** | Megfogja a rugó-visszarúgást sima pályán | ***Damper jacking*** egyenetlen aszfalton (Dixon, 1996) | Az autó „behúzza magát” a rugóútba $\to$ hasmagasság-vesztés és váratlan diffúzor-*stall* |
| **Túl magas HSC / elmaradó *blow-off*** | Nagy ütés-ellenállás felülés ellen | Hidraulikus összezárás $5\text{–}15\text{ Hz}$-en (Rajamani, 2006) | Kerék elpattogása kerékvetőn, drasztikus $\sigma_{F_z}$ növekedés és tapadásvesztés |
| **Szétválasztott mechanizmus *stiction*** | — | Coulomb-súrlódási holtsáv (*boulevard jerk*) | Kis amplitúdójú bukkanókon merev futómű, kereszt-tömegeloszlási hiszterézis ($\pm 2\%$) |

---

### Hivatkozott források (9. fejezet)

- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE Technical Paper 983023), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 187–196.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.10–4.13 (*Roll/Pitch Springing, Damper Types, Valving Stages, Thermal Capacity & Parasitic Friction*, pp. 209–221).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 8.2–8.8 (*Road Holding Optimization, Inerter, Proportional vs. Non-Proportional Damping & Interconnected Suspensions*, pp. 243–269).
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2 — 3.4.4. fejezet (*Tenneco Kinetic hidraulikus összeköttetés*, pp. 38–39).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 22.4 & Ch. 22.6 (*Racing Application, Load Fluctuation Rate, Monotube Pressurization & Aerodynamics-Critical Damping*, pp. 810–811, 822–823).
- **Newey, A. (2017):** *How to Build a Car*, HarperCollins — *Third Spring / Heave Damper & Kerb Compliance Principles*.
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 10.6–10.8 (*Sprung/Unsprung Mode Damping Trade-Offs & High-Frequency Harshness*, pp. 305–315).
- **Smith, C. (1978):** *Tune to Win*, Aero Publishers — *Shock Absorbers & Practical Transient Balance Tuning*.
- **Staniforth, A. (1988):** *Competition Car Suspension: Design, Construction, Tuning*, Haynes — *Monoshock & Decoupled Damper Layouts*.


<div class="chapter-break"></div>

# 10. fejezet: Csatolt többparaméteres optimalizálási architektúra (Teljes járműszintű szintézis)
*(Coupled Multi-Parameter Optimization Architecture — Full-Vehicle Synthesis)*

> **Folytonosság az I. kötettel és az 1–9. fejezettel:** Az I. kötet **2.3.2.** alfejezetében bemutattuk a töltőnyomás–gumiabroncs merevségi csatolást, a **3.2.** alfejezetben a váz torziós merevségét, a **4.2.** alfejezetben az *aero squat* visszacsatolást, a **9.3.** alfejezetben pedig a 3D kinematikai viselkedést. A II. kötet **1–9. fejezeteiben** felépítettük a pálya-súlyozott *Sweet Spot* elméletet, az optimalizálási paradigmákat, a DAA vs. 5-linkes Multilink topológiaválasztást, valamint mind a hat futómű-alrendszer (nyomtáv, *Compliance Budget*, rugó/Travel Budget, Roll Center, ARB/heave, csillapítási architektúrák) önálló optimalizálási módszertanát. Jelen zárófejezet **egyetlen, nulláról implementálható, eszközfüggetlen, csatolt háromszintű (*nested*) rendszerszintézis-architektúrába integrálja** az összes alrendszert, és igazolja, miért és mennyivel múlja felül a hagyományos szekvenciális tervezést.

---

## 10.1 Miért vall kudarcot a szekvenciális alrendszer-hangolás erős keresztcsatolás esetén?

### 10.1.1 A csatolási hálózat és a rendszer-szintű érzékenységi Jakobi-mátrix ($\mathbf{J}_{\text{sys}}$)

A Formula Student dinamikus versenyszámaiban (Skidpad — 75 pont, Acceleration — 75 pont, Autocross — 100 pont, Endurance — 325 pont) egyetlen alrendszer-paraméter sem hat izoláltan. A teljes járműszintű teljesítményvektor $\mathbf{y} = [\sigma_{F_z},\; \Delta h_{\text{aero}},\; \text{TLLTD},\; \varphi,\; \gamma_{\text{dyn}},\; \phi_{\text{lag}},\; t_{\text{lap}}]^T$ és a döntési változók $\mathbf{x}$ közötti elsőrendű kapcsolatokat a **rendszer-Jakobi mátrix** ($\mathbf{J}_{\text{sys}} = \partial\mathbf{y}/\partial\mathbf{x}$) írja le. Ha $\mathbf{J}_{\text{sys}}$ erős nem-diagonális elemeket tartalmaz, akkor egy alrendszer lokális optimalizálása elrontja a többi alrendszer korábban rögzített optimumát. A futómű legfontosabb dominó-láncolata:

$$p_{\text{infl}} \;\longrightarrow\; K_{\text{tire}} \;\longrightarrow\; \big(K_r,\; K_{\varphi,\text{ax}},\; \eta_{\text{stiff}}\big) \;\longrightarrow\; \big(\text{Topológia \& Damper-architektúra}\big) \;\longrightarrow\; \big(h_{RC},\; K_{\text{heave},3},\; K_{\varphi,\text{ARB}},\; K_w,\; c_w\big)^*$$

#### 10.1. táblázat: Teljes járműszintű keresztcsatolási mátrix (*Design Structure Matrix — DSM*) az 1–9. fejezetek paraméterei között

| Módosított bemenet $\downarrow$ / Érintett alrendszer $\rightarrow$ | Gumi & $K_{\text{tire}}$ | $T_F, T_R, L$ (4. fej.) | $K_{\text{ch}}, \eta_{\text{stiff}}$ (5. fej.) | $K_w$, *Flat Ride*, *Travel* (6. fej.) | $h_{RC}, k_{RC}, \theta_{RA}$ (7. fej.) | ARB & 3. Heave (8. fej.) | Csillapítás & Arch. (9. fej.) |
|---|---|---|---|---|---|---|---|
| **Töltőnyomás ($p_{\text{infl}} \to K_{\text{tire}}$)** | **Fő** | Gyenge | **Erős** (lánc plafon) | **Erős** ($z_{\text{tire}}, f_r$) | Közepes ($h_{RC,\text{dyn}}$) | **Erős** ($K_{\varphi,\text{tire}}$) | **Erős** ($A_{RMS}, f_{\text{unspr}}$) |
| **Nyomtáv & Tengelytáv ($T, L$)** | Közepes | **Fő** | Közepes ($K_{\text{link}}$) | Közepes ($\rho = I_{yy}/m a b$) | **Erős** ($h_{RC}/(T/2)$) | **Erős** ($K_\varphi \propto T^2$) | **Erős** ($C_\varphi \propto T^2$) |
| **Topológia (DAA vs. 5-link ML)** | Gyenge | Közepes | **Erős** (compliance) | Közepes ($MR(\delta)$) | **Erős** (zéró-jacking) | Közepes (csomagolás) | Közepes (*stiction*) |
| **Merevségi lánc ($K_{\text{ch}}, \eta_{\text{stiff}}$)** | — | — | **Fő** | **Erős** ($K_{w,\text{eff}}$) | Közepes (elasztokinem.) | **Erős** ($\mathcal{A}_{\text{LLTD}}$) | **Erős** (HF rövidzár) |
| **Rugó & $MR(z_w)$ (6. fej.)** | Gyenge | — | Közepes ($1/MR^2$) | **Fő** | **Erős** ($z_{\text{aero}} \to h_{RC}$) | **Erős** ($K_{\varphi,\text{spr}}$) | **Erős** ($\zeta \propto 1/MR$) |
| **Roll Center ($h_{RC}, k_{RC}$)** | Gyenge | — | — | Közepes ($\Delta h_{\text{jack}}$) | **Fő** | **Erős** (Geo Share) | Közepes ($\dot{\varphi}$ sebesség) |
| **ARB & 3. Heave (8. fej.)** | Gyenge | — | **Erős** ($K_{\text{ch}}$ igény) | **Erős** ($K_{\text{heave,tot}}$) | Közepes ($\varphi_{\max}$) | **Fő** | **Erős** ($\zeta_{\text{heave}} \downarrow$!) |

---

### 10.1.2 Kvantitatív ellenpélda: egyetlen nem-csatolt változtatás dominóhatása

Tekintsük a 6–9. fejezetekben optimalizált aero-FS alapmodellt ($p_{\text{infl}} = 0.80\text{ bar} \Rightarrow K_{\text{tire}} = 100\text{ N/mm}$, $K_{w,F} = 25\text{ N/mm}$, $K_{\text{heave},3,F} = 60\text{ N/mm}$, $K_{\varphi,\text{ARB},F} = 286\text{ Nm/}^\circ$, $h_{RC,F0} = 25\text{ mm}$, $K_{\text{ch}} = 3000\text{ Nm/}^\circ$, $h_0 = 32\text{ mm}$, $h_{\min,\text{stall}} = 12\text{ mm}$). Tegyük fel, hogy egy szekvenciálisan dolgozó csapat a szezon közben $0.80 \to 0.65\text{ bar}$-ra csökkenti a töltőnyomást ($K_{\text{tire}}: 100 \to 82\text{ N/mm}$) a nagyobb mechanikai kontaktfolt érdekében, **anélkül**, hogy a futómű-alrendszereket csatoltan újraoptimalizálná:
- **Alapállapot ($K_{\text{tire}} = 100\text{ N/mm}$):** $h_{\text{dyn}} = \mathbf{12.16\text{ mm}}$ (biztonságos), $\varphi(1.7g) = 1.11^\circ$, kompozit büntetés $J_{\text{pen}} = \mathbf{3.237}$.
- **Nem-csatolt szekvenciális állapot ($K_{\text{tire}} = 82\text{ N/mm}$, változatlan futómű):** A puhább gumiabroncs önmagában $+1.19\text{ mm}$ többlet $z_{\text{tire}}$-t okoz $\Rightarrow$ $h_{\text{dyn}}$ **$10.97\text{ mm}$-re zuhan (AERO-STALL!)**, a dőlésszög $1.19^\circ$-ra nő, a kompozit büntetés pedig **$2.68\times$-osára ugrik ($J_{\text{pen}} = \mathbf{8.676}$)**!
- **Csatolt újraoptimalizálás ($K_{\text{tire}} = 82\text{ N/mm}$ mellett $K_{\text{heave},3,F} = 78\text{ N/mm}$, $K_{\varphi,\text{ARB},F} = 365\text{ Nm/}^\circ$):** Helyreállítja a biztonságos hasmagasságot ($h_{\text{dyn}} = \mathbf{12.36\text{ mm}} \ge 12.0\text{ mm}$), javítja a $\text{TLLTD}$-t ($49.68\%$) és a büntetést **$J_{\text{pen}} = \mathbf{2.883}$-ra** csökkenti — jobb eredményt érve el, mint az eredeti alapállapot!

---

## 10.2 Csatolt iteratív / beágyazott (*Nested*) Formula Student optimalizálási munkafolyamat

### 10.2.1 A háromszintű beágyazott optimalizálási architektúra (matematikai megfogalmazás)

A teljes járműszintű optimalizálási feladat egyszerre tartalmaz diszkrét architektúra-változókat (topológia, damper-elrendezés), folytonos járműdinamikai paramétereket és 30–60 dimenziós 3D kinematikai hardpoint-koordinátákat (Lamers, 2008, Ch. 4.6; Rensen, 2019, Ch. 6–7; Crahan, 1994, SAE 942505). E vegyes-egész, erősen nemlineáris feladat legrobusztusabb megoldása a **háromszintű beágyazott (*tri-level nested*) optimalizálási architektúra**:

$$\min_{\mathbf{x}_{\text{arch}} \in \mathcal{A}} \; \min_{\mathbf{x}_{\text{dyn}} \in \mathcal{D}(\mathbf{x}_{\text{arch}})} \; \min_{\mathbf{x}_{\text{kin}} \in \mathcal{K}(\mathbf{x}_{\text{arch}})} \; \mathcal{J}_{\text{rob}}(\mathbf{x}) = \mathbb{E}_{\boldsymbol{\xi}}\!\left[J_{\text{FS}}(\mathbf{x}, \boldsymbol{\xi})\right] + \lambda\,\sigma_{\boldsymbol{\xi}}\!\left[J_{\text{FS}}(\mathbf{x}, \boldsymbol{\xi})\right]$$

ahol $J_{\text{FS}}(\mathbf{x}, \boldsymbol{\xi}) = -\sum_{e \in \{\text{Skid, Acc, AutoX, End}\}} W_e\, P_e(\mathbf{x}, \boldsymbol{\xi})$ a négy Formula Student dinamikus versenyszám pontszám-súlyozott köridő-függvénye (Szűcs, 2015, Ch. 3; Goodman, 2009), $\boldsymbol{\xi}$ pedig a bizonytalan környezeti/üzemi paraméterek vektora (gumi-hőmérséklet, $K_{\text{tire}}$, aszfalt ISO-osztály, pilóta/üzemanyag tömeg).

1. **Külső hurok — Architektúra és pálya-súlyozás ($\mathbf{x}_{\text{arch}}$):**
   - Versenyszám-súlyok ($W_e$), gumiabroncs + névleges $p_{\text{infl}}$, alapterület ($T_F, T_R, L$, 4. fej.), topológia (**DAA vs. 5-linkes ML**, 3. fej.), rugó-architektúra (**2-rugós vs. 3-rugós vs. decoupled**, 8. fej.) és damper-elrendezés (**4-sarkos vs. 3-damperes vs. decoupled**, 9. fej.) kiválasztása.
2. **Középső hurok — Csatolt járműdinamikai optimalizálás ($\mathbf{x}_{\text{dyn}}$):**
   - Egyidejű $(K_{w,F/R}, K_{\text{heave},3}, K_{\varphi,\text{ARB},F/R}, h_{RC,F/R}, c_{LS/HS}, v_{\text{knee}})$ optimalizálás **MMM burkoló** (Szűcs, 2015, Ch. 5; Guiggiani, 2014, Ch. 7) + **2-DOF PSD** ($A_{RMS}$) + **Travel Budget** + **tranziens szlalom** kiértékelővel, beépítve az 5. fejezet véges $K_{\text{ch}}$ és $\eta_{\text{stiff}}$ modelljét.
3. **Belső hurok — 3D Kinematikai, elasztokinematikai és mechanikai realizáció ($\mathbf{x}_{\text{kin}}$):**
   - Rudazat-szintézis (DAA/ML *Pattern Search*, Lamers, 2008), 3D rocker $MR(z_w)$, ARB droplink, FEM-alapú *Compliance Budget* ($\eta_{\text{stiff}}$, $K_{\text{ch}}$) és 3D ütközésmentesség.
   - **Zárt visszacsatolás:** A belső hurokból kinyert *tényleges* nemlineáris paramétervektor $\boldsymbol{\theta}^{(k)} = [\eta_{\text{stiff}}, h_{\text{FAP}}(z,\varphi,\delta), k_{RC}, MR(z_w), m_{NSM}]^T$ visszatöltődik a középső hurokba!

**Alternatív célérték-kaszkád vs. Csatolt beágyazott szintézis:** A 2. fejezetben megállapított hibrid elv szerint a **célérték-kaszkád kiváló 0. iterációs kiindulópontot ($\mathbf{x}^{(0)}$)** ad a középső és belső huroknak, de önmagában (visszacsatolás nélkül) $15\text{–}20\%$ normalizált teljesítményveszteséget ($J_{\text{norm}} = 1.185$ vs. $1.000$) hagy az asztalon a nemlineáris $k_{RC}$-migráció, a véges $\eta_{\text{stiff}}$ és a gumiabroncs-csatolás miatt!

![V2-10.1. ábra](figures/fig_v2_10_1.png)

**V2-10.1. ábra:** A háromszintű beágyazott (*Tri-Level Nested*) Formula Student futómű-optimalizálási architektúra: 1. szint (architektúra és járműcsomag), 2. szint (kinematikai *hardpoint*, RC és $MR(z)$ szintézis), 3. szint (beállítás, Monte Carlo robusztussági szűrő és iteratív fixpont-visszacsatolás).

---

### 10.2.2 Konvergenciakritériumok és Monte Carlo robusztusság-ellenőrzés

- **Fixpont-iterációs konvergencia:** A középső és belső hurok közötti iteráció akkor konvergált, amikor két egymást követő ciklus visszacsatolt paraméterei között $\|\Delta\boldsymbol{\theta}^{(k)}\|_\infty < \varepsilon$ (tipikusan $\varepsilon = 10^{-3}$, azaz $\Delta\eta_{\text{stiff}} < 0.1\%$, $\Delta h_{RC,\text{dyn}} < 0.1\text{ mm}$). MATLAB-benchmarkunkban a 0. (szekvenciális) iterációtól ($J_{\text{norm}} = 1.185$, $\|\Delta\boldsymbol{\theta}\|_\infty = 0.432$) a **4. iterációra** a rendszer egzaktul konvergált ($\eta_{\text{stiff}} = 0.881$, $h_{RC,\text{dyn}} = 16.88\text{ mm}$, $J_{\text{norm}} = \mathbf{1.000}$, $\|\Delta\boldsymbol{\theta}^{(4)}\|_\infty = 0.0012$).
- **Monte Carlo robusztusság ($\mathbb{E}[J] + \lambda\sigma[J]$, $N = 500$ futás, $\pm 8\%$ $K_{\text{tire}}$ bizonytalanság, $\lambda = 1.5$):**
  - *Determinisztikus, stall-határra kihegyezett optimum:* $\mathbb{E}[J] = 4.857$, $\sigma[J] = 3.061 \Rightarrow \mathcal{J}_{\text{rob}} = \mathbf{9.448}$ (kis guminyomás-ingadozásra összeomlik az aero-platform!).
  - *Robusztus csatolt optimum:* $\mathbb{E}[J] = 3.328$, $\sigma[J] = \mathbf{0.282} \Rightarrow \mathcal{J}_{\text{rob}} = \mathbf{3.752}$ (**$-60.3\%$ robusztussági büntetés-csökkenés** és több mint **$10\times$ kisebb teljesítmény-szórás**!).

![V2-10.2. ábra](figures/fig_v2_10_2.png)

**V2-10.2. ábra:** A szekvenciális (csatolatlan) tervezés és a relaxált csatolt fixpont-iteráció konvergencia-összehasonlítása, valamint a Monte Carlo robusztussági eloszlás ($N = 4000$, $\pm 15\%$ paraméterzaj): determinisztikus perem-optimum (aero *stall*-tüskével) vs. robusztus $\mathbb{E}[J] + \lambda\sigma[J]$ optimum.

---

### 10.2.3 Pályateszt-visszacsatolás és szisztematikus modell-frissítés

Az optimalizálási lánc csak a **fizikai validációval és zárt pályateszt-visszacsatolással** válik teljessé (Adams, 1993, Ch. 16, pp. 110–125; Deakin et al., 1998, SAE 983020, p. 115; Szűcs, 2024):
1. **K&C és statikus próba (műhely):** Kerékszintű merevség ($K_{w,\text{mért}}$), *stiction*-hiszterézis, váz torziós merevség ($K_{\text{ch}}$) és valós $MR(z_w)$ visszamérése $\to$ $\eta_{\text{stiff}}$ kalibrálása.
2. **Dinamikus telemetria (pálya):** 4 kerékút-szenzor (lézeres hasmagasság-mérő + potenciométerek), IMU ($a_x, a_y, \dot{\psi}$), kormányszög és gumi-hőkamera adatai alapján *aero squat* ($h_{\text{dyn}}(v)$), dőlési gradiens ($\partial\varphi/\partial a_y$) és alul-/túlkormányozottsági diagram (MMM-korreláció) visszaigazolása.
3. **Modell-frissítés (*System Identification*):** A szimulációs és mért eltéréseket (pl. valós gumiabroncs $K_{\text{tire}}$, hőmérséklet-függő $\mu(F_z)$, valós aero $C_L A$) visszatápláljuk a középső hurokba, és 1–2 célzott *blade-ARB / packer / klikk* iterációval lezárjuk a szimuláció és a valóság közötti rést!

---

#### 10.2. táblázat: Rendszerszintű optimalizálási architektúrák összehasonlítása (Szekvenciális vs. Beágyazott vs. Monolitikus)

| Szempont | 1. Szekvenciális (1-menetes kaszkád) | 2. Háromszintű beágyazott (*Nested*, **AJÁNLOTT**) | 3. Monolitikus egyidejű (*All-at-Once*) |
|---|---|---|---|
| **Keresztcsatolás kezelése (DSM)** | Gyenge (utólagos $p_{\text{infl}} / \eta_{\text{stiff}}$ hiba!) | **Kiváló** (zárt $\boldsymbol{\theta}^{(k)}$ fixpont-iteráció) | Elméletileg egzakt, de lokális minimumokba ragad |
| **Vegyes diszkrét–folytonos tér (DAA/ML, 4/3 damper)** | Csak manuális esettanulmányokkal | **Természetesen kezeli** (külső vs. belső hurok!) | Nagyon nehéz (MINLP dimenzió-átok, 60+ változó) |
| **Számítási költség & mérnöki átláthatóság** | Legkisebb; átlátható, de szuboptimális | **Kiváló egyensúly** (3–5 iteráció, fizikai diagnosztika) | Extrém magas; „fekete doboz” jellegű |
| **Robusztusság ($\mathbb{E}[J] + \lambda\sigma[J]$)** | Nincs (gyakran perem-érzékeny) | **Beépített** Monte Carlo szűrés a középső hurokban | Számításigényes (szurrogátum-modell kötelező) |
| **Tipikus hibamód** | Dominó-effektus, *aero-stall* guminyomás-váltáskor | Elmaradó FEM/K&C visszacsatolás ($\eta_{\text{stiff}} = 1$ illúzió) | Modellhibára túltanult (*overfitted*), fizikailag törékeny optimum |

---

### Hivatkozott források (10. fejezet)

- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 16 (*Vehicle Testing & Tuning*, pp. 110–125).
- **Crahan, T. C. (1994):** *Modeling Steady-State Suspension Kinematics and Vehicle Dynamics of Road Racing Cars — Part I & II* (SAE Technical Papers 942505 & 942506), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 147–186.
- **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE Technical Paper 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
- **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE Technical Paper 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
- **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, MPhil Thesis, Aston University.
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 7–9 (*Handling of Race Cars, Ride/Road Holding & Handling with Roll Motion*).
- **Lamers, W.-J. (2008):** *Development and Analysis of a Multi-Link Suspension for Racing Applications*, Master's Thesis (DCT 2008.077), Eindhoven University of Technology — Ch. 3–6.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 18 (*Load Transfer*) & Ch. 22 (*Dampers*).
- **Rensen, B. (2019):** *Design and Analysis of a Multi-Link Suspension for a 4WD Formula Student Racing Car*, Master's Thesis, Eindhoven University of Technology — Ch. 6–7.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME — 3–5. & 7. fejezet.
- **Szűcs, G. (2024):** *Járműdinamika — Formula Student előadásanyag*, BME FRT / Motorsport.


<div class="chapter-break"></div>

# Irodalomjegyzék (*Bibliography*)

Az alábbi jegyzék a II. kötet 1–10. fejezeteiben hivatkozott, elsődlegesen feldolgozott és kvantitatívan ellenőrzött nemzetközi és hazai járműdinamikai, futómű-kinematikai és optimalizálási szakirodalmat foglalja össze szerző szerinti betűrendben.

1. **Adams, H.** (1993). *Chassis Engineering: Chassis Design, Building & Tuning for High Performance Handling*. HPBooks / Penguin Group, New York.
2. **Dixon, J. C.** (1996). *Tires, Suspension and Handling* (2nd ed.). Society of Automotive Engineers (SAE International), Warrendale, PA. ISBN 1-56091-831-4.
3. **Dixon, J. C.** (2007). *The Shock Absorber Handbook* (2nd ed.). John Wiley & Sons / SAE International, Chichester.
4. **Fehér, Á., & Gáspár, P.** (2011). *Közúti járműrendszerek szerkezettana* és *Futómű rendszerek mechatronikája*. Budapesti Műszaki és Gazdaságtudományi Egyetem (BME), TÁMOP-4.1.2/A/1-11/1.
5. **Goodman, E. J.** (2009). *Suspension Kinematics and Compliance Optimization for High-Performance Vehicles* (MPhil Thesis). Cranfield University, UK.
6. **Guiggiani, M.** (2014). *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*. Springer Science+Business Media, Dordrecht. ISBN 978-94-017-8532-7.
7. **ISO 8608** (2016). *Mechanical vibration — Road surface profiles — Reporting of measured data*. International Organization for Standardization, Geneva.
8. **ISO 8855** (2011). *Road vehicles — Vehicle dynamics and road-holding ability — Vocabulary*. International Organization for Standardization, Geneva.
9. **Katz, J.** (1995). *Race Car Aerodynamics: Designing for Speed*. Robert Bentley Publishers, Cambridge, MA.
10. **Knapczyk, J., & Maniowski, M.** (2006). Elastokinematic modeling and study of five-rod suspension with subframe. *Mechanism and Machine Theory*, 41(9), 1031–1047.
11. **Milliken, W. F., & Milliken, D. L.** (1995). *Race Car Vehicle Dynamics*. SAE International, Warrendale, PA. ISBN 1-56091-526-9.
12. **Mitchell, W. C.** (2006). *Force-Based Roll Centers and an Improved Kinematic Roll Center*. SAE Technical Paper Series 2006-01-3617, Motorsports Engineering Conference & Exhibition, Dearborn, MI.
13. **Mitchell, W. C.** (2007). *Roll Center Analysis and Jacking Forces in Independent Suspensions*. Wm. C. Mitchell Software Technical Note.
14. **Newey, A.** (2017). *How to Build a Car*. HarperCollins Publishers, London.
15. **OptimumG** (2015). *OptimumDynamics Documentation & OptimumKinematics Case Study: Generic Formula Student Car*. OptimumG LLC, Denver, CO.
16. **Pacejka, H. B.** (2006). *Tyre and Vehicle Dynamics* (2nd ed.). Butterworth-Heinemann / Elsevier, Oxford.
17. **Rajamani, R.** (2006). *Vehicle Dynamics and Control*. Springer, New York. ISBN 978-0-387-26396-0.
18. **Reimpell, J., Stoll, H., & Betzler, J. W.** (2001). *The Automotive Chassis: Engineering Principles* (2nd ed.). Butterworth-Heinemann, Oxford.
19. **Rensen, J.** (2019). *Vehicle Dynamics Lecture Notes (4L150)*. Eindhoven University of Technology (TU/e), Eindhoven.
20. **Rouelle, C.** (2014). *Methodology for Formula Student Suspension Kinematics Design*. OptimumG Vehicle Dynamics Seminar Notes.
21. **SAE International** (2002). *Racing Chassis and Suspension Design* (PT-90). Society of Automotive Engineers, Warrendale, PA. ISBN 0-7680-1120-5.
22. **Simionescu, P. A., & Beale, D.** (2002). Optimum synthesis of the five-link rear suspension system used in automobiles. *Mechanism and Machine Theory*, 37(9), 815–832.
23. **Smith, C.** (1978). *Tune to Win: The Art and Science of Race Car Development and Tuning*. Aero Publishers, Fallbrook, CA.
24. **Smith, C.** (1984). *Engineer to Win*. Motorbooks International, Osceola, WI.
25. **Staniforth, A.** (2006). *Competition Car Suspension: A Practical Handbook* (4th ed.). Haynes Publishing, Sparkford, UK.
26. **Szűcs, G.** (2015). *Formula versenyautó futóműparamétereinek meghatározása* (Diplomaterv) és *Járműdinamika – Formula Student jegyzet*. Széchenyi István Egyetem / BME.
27. **Szűcs, G.** (2018). Suspension kinematic and dynamic analysis of a Formula Student race car. *IOP Conference Series: Materials Science and Engineering*, 393, 012128.
28. **Wong, J. Y.** (2001). *Theory of Ground Vehicles* (3rd ed.). John Wiley & Sons, New York.
