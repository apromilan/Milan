# 7. fejezet: Pályafüggő modális Sweet Spot és kvantitatív architektúra-választási módszertan
*(Track-Dependent Modal Sweet Spot and Quantitative Architecture Selection)*

> **Kereszthivatkozások és folytonosság:** A Formula Student versenyszámok dinamikai igényprofilját és a többszintű optimalizálási filozófiát a **II. kötet 1.1–1.4. és 2.1–2.3. alfejezete**, a 4-sarkos korlátokat és a modális dekompozíciót a **III. kötet 1. fejezete**, a 7-DOF modális csillapítási plafont a **3. fejezet**, a hidraulikus nemidealitásokat a **4–5. fejezet**, a csomagolási és tömegrealitásokat pedig a **6. fejezet** tárgyalta. Jelen fejezet a **II. rész (Optimalizálás)** nyitófejezeteként kvantitatív, optimalizálás-alapú döntési módszertant ad annak eldöntésére, hogy egy adott FS autóhoz és pályaprofilhoz **melyik futómű-architektúra** adja a legnagyobb nettó versenyeredményt — és **mikor veszít nettó teljesítményt** a szétválasztott vagy hidraulikus rendszer.
>
> **Jelölés- és konvenció-normalizálás:** Minden forrásadatot az egységes ISO 8855 rendszerre ($+X$ előre, $+Y$ balra, $+Z$ felfelé, $\varphi$ = roll, $\theta$ = pitch, $\zeta$ = relatív csillapítási tényező) normalizáltunk:
> - **Peixoto (2026, Ch. 4.10)** eredetileg $\xi_h, \xi_\varphi$ jelölést használ a csillapítási tényezőkre és $K_\varphi^{\text{mec}}$ jelölést a mechanikai roll-merevségre; ezeket $\zeta_h, \zeta_\varphi, \zeta_{\text{hop}}$ és $K_{\varphi,\text{susp}}$ formára alakítottuk.
> - **Ventura Lecha (2025, Ch. 3.2)** eredetileg $\theta$-val jelöli a roll- és $\varphi$-vel a pitch-szöget, valamint $\xi$-vel a csillapítást; minden 7-DOF módust ISO rendszerbe fordítottunk.
> - **Járműosztály-skálázás:** Carlomagno (2020) köridő-összehasonlítása az **$1554.2\text{ kg}$-os** `SportCar` modellre vonatkozik; a nettó köridő-egyenlegnél ($\Delta t_{\text{net}}$) kifejezetten a **$\sim 250\text{ kg}$-os Formula Student** tömeg- és aerodinamikai érzékenységekkel számolunk.

---

## 7.1 Elérhető modális terek és Pareto-frontok FS versenyszámokon

### 7.1.1 Elérhető $(K_h, K_\varphi)$ merevségi régiók és elérhető $(\zeta_h, \zeta_\varphi)$ csillapítási tartományok

Mielőtt bármely paraméter-optimalizálást lefuttatnánk, tisztázni kell, hogy az egyes futómű-architektúrák **milyen alhalmazát képesek lefedni** a négy-módusú merevségi és csillapítási térnek. Peixoto (2026, Ch. 4.10.1, Eq. 4.41, p. 87) elegánsan igazolja, hogy a hagyományos 4-sarkos és a szétválasztott futómű **ugyanazt a 7-DOF mozgásegyenlet-rendszert** teljesíti — a különbség kizárólag az architektúra által kikényszerített egyenlőtlenségi és egyenlőségi kényszerekben rejlik:

1. **Merevségi sík $(K_h, K_\varphi)$:**
   - **4-sarkos + ARB:** $K_{\varphi,\text{susp}} = \frac{1}{4} K_h T^2 + K_{\text{ARB}}$, ahol $K_{\text{ARB}} \ge 0$ (passzív stabilizátor csak növelni tudja a dőlésmerevséget, csökkenteni nem!). A rendszer így a $K_\varphi = \frac{1}{4} K_h T^2$ egyenes ($T = 1.20\text{ m}$ esetén $0.36\text{ m}^2$ meredekség) **feletti félsíkba zárva** működik (Peixoto, 2026, Eq. 4.42, Fig. 4.7, p. 88). Nagy leszorítóerejű FS autón ($K_{h,F} = 68.3\text{ N/mm}$, $K_{h,R} = 82.8\text{ N/mm}$) a sarokrugók önmagukban $429.0$ és $520.0\text{ Nm/}^\circ$ roll-merevséget adnak a megcélzott $289.9\text{ Nm/}^\circ$ helyett ($+48\%$ és $+79\%$ túlmerevítés, azaz **$-139.1$ és $-230.1\text{ Nm/}^\circ$ negatív ARB** kellene — fizikailag lehetetlen; Peixoto, 2026, Table 4.20, p. 89). A határvonalat csak szigorúbb, $0.67^\circ/g$ (elöl) / $0.58^\circ/g$ (hátul) alatti dőléscélnál lépné át a 4-sarkos rendszer.
   - **3-elemű (*Third Spring*):** $K_h = 2 K_w + K_{\text{3rd}}$ ($K_{\text{3rd}} \ge 0$) $\implies$ a heave merevség a sarokrugók fölé emelhető anélkül, hogy $K_\varphi$-t növelné, így a **teljes pozitív $(K_h, K_\varphi)$ síknegyed elérhető** (kivéve a nagyon alacsony $K_w$ melletti kis $K_h$, nagy $K_\varphi$ sarkot ARB nélkül).
   - **2-módusú mechanikus *Decoupled*, 2-módusú HIS és 4-módusú HIS:** a teljes $(K_h, K_\varphi)$ síknegyed szabadon elérhető; a 4-módusú HIS emellett a **pitch** ($K_p$) és **warp** ($K_{\text{warp}} \to 0$) dimenziót is függetleníti.

2. **Csillapítási sík $(\zeta_h, \zeta_\varphi)$ — a kiküszöbölhetetlen korlát:**
   - **4-sarkos (+ ARB):** Mivel nem létezik passzív „anti-roll csillapító”, a $c_\varphi = \frac{1}{2} c_h T^2$ **egyenlőség** a rendszert egyetlen **1D görbére** kényszeríti a $(\zeta_h, \zeta_\varphi)$ síkon (Peixoto, 2026, Eq. 4.43, Fig. 4.8, pp. 89–90).
     - *Peixoto (2026, p. 89) számpéldája:* az aero-platformhoz szükséges $\zeta_h = 0.46$ mellett a 4-sarkos elrendezés **$\zeta_\varphi = 0.17$-en ragad** (súlyosan alulcsillapított dőlés!), miközben egy kerék-ugrálási módus **$\zeta_{\text{hop}} = 1.74$-re túlcsillapodik**!
     - *Ventura Lecha (2025, Ch. 3.2.3, Table 7, Fig. 32–33, pp. 38–39) CAT16x 7-DOF eredménye:* a heave/pitch módust $\zeta_h = 0.87, \zeta_p = 0.84$-re hangolva a 4-sarkos rendszerben a roll **$\zeta_\varphi = 1.08$-ra túlcsillapodik** (és a kerék-ugrálás eléri az $1.53$-at!), ami erősebb dőlésoszcillációt okoz, míg a roll-optimalizált ($\zeta_\varphi = 0.61$) 4-sarkos beállítás $\zeta_h = 0.49$-re rontja a heave-et. A szétválasztott futómű egyszerre adja meg a $(\zeta_h, \zeta_p, \zeta_\varphi) = (0.87, 0.84, 0.61)$ optimumot!
   - **3-elemű (*Third Damper*):** $c_h = 2 c_w + c_{\text{3rd}}$ ($c_{\text{3rd}} \ge 0$), tehát csak a $\zeta_\varphi \le \zeta_{\varphi,\text{4-corner}}(\zeta_h)$ alsó tartomány érhető el (heave csillapítás növelhető roll nélkül, de a roll nem növelhető a heave fölé!).
   - **2-módusú *Decoupled* és HIS:** a teljes, $\zeta_{\text{hop}} < 1$ határ által korlátozott **2D terület** elérhető a $(\zeta_h, \zeta_\varphi)$ síkon.

### 7.1.2 Hasmagasság-RMS ($\sigma_{h_{\text{ride}}}$) vs. dinamikus kerékterhelés-RMS ($\sigma_{\Delta F_z}$) Pareto-optimalizálása FS versenyszámokon

#### Pályafüggő fizikai mozgatórugók
A Formula Student négy dinamikus versenyszáma eltérő súlyozással kényszeríti ki a két alapvető, egymással versengő fizikai mutató egyensúlyát:
- **Aerodinamikai platform-stabilitás ($\sigma_{h_{\text{ride}}}$):** az első/hátsó hasmagasság négyzetes középértéke (RMS) útegyenetlenség és manőverek alatt — minimalizálása stabilizálja a $C_L A$-t és a $\text{CoP}$-t.
- **Mechanikai tapadás ($\sigma_{\Delta F_z}$):** a gumiabroncsok dinamikus normálerő-ingadozásának RMS-e — a gumiabroncs degresszív terhelésérzékenysége miatt kisebb $\sigma_{\Delta F_z}$ nagyobb átlagos kanyarodási és fékezőerőt eredményez.

#### Exakt matematikai többcélú optimalizálási formuláció
Adott $\mathcal{A}$ architektúra és adott pályaprofil (ISO A–C út-spektrális sűrűség $S_z(\Omega) = S_z(\Omega_0)(\Omega/\Omega_0)^{-2}$ statisztikailag független bal/jobb nyomvonalakkal, hogy a roll és warp módus is gerjesztődjön; Peixoto, 2026, p. 89–90) mellett a modális tervezési vektor:

$$\mathbf{x} = \bigl[\,K_{h,F},\, K_{h,R},\, K_{\varphi,F},\, K_{\varphi,R},\, K_{\text{warp}},\, c_{h,F},\, c_{h,R},\, c_{\varphi,F},\, c_{\varphi,R},\, c_{\text{warp}}\,\bigr]^T \tag{V3-7.1}$$

A kétcélú Pareto-optimalizálási feladat:

$$\min_{\mathbf{x} \in \mathcal{F}(\mathcal{A})} \; \mathbf{J}(\mathbf{x}) = \begin{bmatrix} \sigma_{h_{\text{ride}}}(\mathbf{x}) \\[4pt] \sigma_{\Delta F_z}(\mathbf{x}) \end{bmatrix}, \qquad \sigma_y^2(\mathbf{x}) = \frac{1}{2\pi} \int_{\omega_{\min}}^{\omega_{\max}} \operatorname{tr}\!\Bigl(\mathbf{H}_y(j\omega;\mathbf{x})\,\mathbf{S}_u(\omega)\,\mathbf{H}_y^H(j\omega;\mathbf{x})\Bigr)\,d\omega \tag{V3-7.2}$$

ahol $\mathbf{H}_y(j\omega;\mathbf{x})$ a 7-DOF modell átviteli függvénymátrixa a négy kerék talajgerjesztésétől ($\mathbf{S}_u(\omega)$) a hasmagasság-, illetve normálerő-kimenetig, az alábbi kényszerekkel ($\mathbf{x} \in \mathcal{F}(\mathcal{A})$):
1. **Kerék-ugrálási csillapítási korlát:** $\zeta_{\text{hop},k}(\mathbf{x}) < 1.0 \quad \forall k \in \{1,\dots,4\}$ (túlcsillapított kerék-ugrálás tiltása; Peixoto, 2026, p. 86).
2. **Aerodinamikai hasmagasság- és dőléskorlát:** $\delta_{\text{aero}}(\mathbf{x}) \le \frac{1}{2}\delta_{\text{clr}}$, $\varphi(a_{y,\max}) \le \varphi_{\text{plateau}}$ (lásd 6.1.1).
3. **Szabályzati és geometriai korlátok:** teljes kerékút $\ge 50.8\text{ mm}$ (FSG T2.2), $K_i, c_i$ gyártói tartományon belül.
4. **Architektúra-specifikus csatolási kényszerek:** pl. 4-sarkosnál $K_\varphi \ge \frac{1}{4} K_h T^2$, $c_\varphi = \frac{1}{2} c_h T^2$, $K_{\text{warp}} = f(K_\varphi, K_{\text{ch}})$.

**Numerikus Pareto-tanulság (Peixoto, 2026, Ch. 4.10.3, p. 90):** Független bal/jobb útspektrumon a két célfüggvény élesen eltérő munkapontot kíván:
- A minimális $\sigma_{h_{\text{ride}}}$ (aero-optimum) a **$(\zeta_h, \zeta_\varphi) = (0.41,\, 0.92)$** pontban van;
- A minimális $\sigma_{\Delta F_z}$ (tapadás-optimum) a **$(\zeta_h, \zeta_\varphi) = (0.24,\, 0.37)$** pontban van ($-9.2\%$ dinamikus kerékterhelés-ingadozás a névleges munkaponthoz képest).
Egy 4-sarkos futóművel **egyik Pareto-pont sem érhető el**: $\zeta_h = 0.41$-nél a kinematika $\zeta_\varphi = 0.16$-ot kényszerít ki a kívánt $0.92$ helyett!

#### Célérték-vezérelt alternatíva vs. Pareto-optimalizálás kritikai összevetése
A szakirodalomban a közvetlen Pareto-optimalizálás mellett két célérték-vezérelt (*target-driven*) alternatíva él:
1. **Aero-kényszer célérték-kaszkád (Peixoto, 2026, Ch. 4.1–4.7):** gyors, fizikailag átlátható, zárt alakú ($\delta_{\text{aero}} \to K_r \to K_w$, plató $\to K_\varphi$, $\zeta_{\text{hop}} < 1 \to c_h, c_\varphi$), de nem garantálja a globális $\sigma_{\Delta F_z}$ optimumot durva aszfalton (ISO B–C).
2. **Szabványos objektív pontozási módszer (Xu et al., 2025, Sec. 4.1–4.3, Eq. 1–8, pp. 6–9):** a kínai GB/T 6326 / QC/T 480 szabvány FSAE-adaptációja, amely a $9.125\text{ m}$-es Skidpad ($N_{\text{skid}} = 84.10$, súlyozva $a_{y,\max}$, $K_{\text{US}}$ és dőlésgradiens) és a $10\text{ m}$-es, $45\text{ km/h}$-s szlalom ($N_{\text{slalom}} = 83.98$, yaw-rate és kormánycsúcs) átlagából képez összpontszámot ($N = \frac{1}{2}(N_{\text{skid}} + N_{\text{slalom}}) = 84.04/100$). *Kritika:* bár jól validálható pályateszttel (MPU-6050: $0.91g$ mért vs. $1.03g$ szimulált), **teljesen elhanyagolja az aerodinamikai hasmagasság-érzékenységet és az útgerjesztési $\sigma_{\Delta F_z}$-t**, ezért nagy $C_L A$-jú FS autón önmagában nem elégséges.

**Versenyszám-specifikus Pareto-súlyozás ($w_{\text{aero}}$ vs. $w_{\text{grip}}$):**
- **Skidpad ($R = 9.125\text{ m}$, $v \approx 11\text{–}13\text{ m/s}$):** stacionárius roll + aero-plató dominál $\to$ nagy $K_\varphi$ (plató peremén) és alacsony $\text{CLT}$ értékes; a csillapítási Pareto kevésbé kritikus.
- **Autocross ($v = 30\text{–}100\text{ km/h}$, szűk kanyarok + szlalom):** gyors tranziens $\text{LLTD}(t)$, magas $\zeta_\varphi$ és alacsony tömeg ($\Delta m$) döntő; a $(\sigma_{h_{\text{ride}}}, \sigma_{\Delta F_z})$ kompromisszum középső zónája az optimális.
- **Endurance ($22\text{ km}$, gumikopás, hőterhelés, kerékvetők):** ISO B–C úthibák és kerékvetők miatt $\sigma_{\Delta F_z}$ (tapadás és gumikímélés), a $K_{\text{warp}}$ kerékvető-elnyelése és a **100%-os megbízhatóság (zéró DNF)** dominál.
- **Acceleration ($75\text{ m}$, $0 \to 100\text{ km/h}$):** kizárólag a hosszirányú tapadás, a bólintás/squat kontroll ($\text{AS}$) és a **minimális tömeg** számít — itt minden plusz kilogramm tiszta veszteség.

![V3-7.1. ábra](../figures/fig_v3_7_1.png)

**V3-7.1. ábra:** Elérhető modális terek és Pareto-frontok: (a) $(K_h, K_\varphi)$ merevségi tér a negatív ARB zónával; (b) $(\zeta_h, \zeta_\varphi)$ csillapítási tér az aero ( .41; 0.92) és grip ( .24; 0.37) optimumokkal; (c) $(\sigma_{h,\text{ride}}, \sigma_{\Delta F_z})$ Pareto-frontok ISO B útfelületen 4-sarkos, 2-módusú decoupled és 4-módusú HIS rendszerekre.

---

## 7.2 Kvantitatív döntési módszertan 5 architektúrára és a veszteségi küszöbök

### 7.2.1 Tömeg-, súrlódás- és termikus drift-kompenzált döntési módszertan

Egy szétválasztott vagy hidraulikus futómű elméleti Pareto-előnye csak akkor váltódik valós Formula Student pontokra, ha felülmúlja a **többlettömeg**, a **parazita súrlódás**, a **termikus/légtelenítési degradáció** és a **megbízhatósági (DNF) kockázat** költségét. A kvantitatív architektúra-választáshoz a **nettó köridő-egyenleg** ($\Delta t_{\text{net}} < 0$ jelent javulást a 4-sarkos + ARB referenciához képest) minimalizálását írjuk fel az $\mathcal{A} \in \{\mathcal{A}_1,\dots,\mathcal{A}_5\}$ diszkrét halmazon:

$$\Delta t_{\text{net}}(\mathcal{A}) = \underbrace{\Delta t_{\text{aero}}\!\bigl(\Delta\sigma_{h_{\text{ride}}}, \Delta\varphi\bigr)}_{\le 0\text{ (platform-nyereség)}} + \underbrace{\Delta t_{\text{grip}}\!\bigl(\Delta\sigma_{\Delta F_z}, \text{LLTD}(t), F_{\text{warp}}\bigr)}_{\le 0\text{ (tapadás/tranziens)}} + \underbrace{\alpha_m\,\Delta m(\mathcal{A})}_{\ge 0\text{ (tömegbüntetés)}} + \underbrace{\alpha_f\,\Delta F_{\text{fric}}(\mathcal{A})}_{\ge 0\text{ (súrlódás)}} + \underbrace{\Delta t_{\text{deg}}(\alpha_{\text{air}}, \Delta T, \Delta\text{US}_{\text{kerb}})}_{\ge 0\text{ (hidr. veszteség)}} \tag{V3-7.3}$$

ahol egy $\sim 250\text{ kg}$-os Formula Student autón (tipikus $60\text{ s}$-os Autocross / Endurance körön) a lineáris érzékenységi tényezők nagyságrendje:
- **Tömegérzékenység:** $\alpha_m \approx 0.06\text{–}0.08\text{ s/(kg}\cdot\text{kör)}$ (azaz $+1.24\text{ kg}$ mechanikus szétválasztott többlettömeg $\approx +0.08\text{–}0.10\text{ s/kör}$, míg $+3.0\text{ kg}$ 4-módusú HIS $\approx +0.18\text{–}0.24\text{ s/kör}$ hátrányból indul!).
- **Tömeg-kompenzált FS összpontszám-kritérium:** a versenyhétvégi várható pontnyereség csak akkor pozitív, ha $\mathbb{E}[\Delta \text{Pont}(\mathcal{A})] = P_{\text{finish}}(\mathcal{A})\,\Delta \text{Pont}_{\text{din}}(\Delta t_{\text{net}}) - \bigl(1 - P_{\text{finish}}(\mathcal{A})\bigr)\,\text{Pont}_{\text{Endurance}} > 0$ — ahol az Endurance $250\text{–}325$ pontos súlya miatt már egy $5\%$-os hidraulikus szivárgási/DNF-kockázat is $12\text{–}16$ várható pontot emészt fel!

#### Végrehajtható 5 lépéses mérnöki kiválasztási munkafolyamat
1. **1. lépés — Aero- és pálya-audit:** Határozzuk meg az autó valós $C_L A$-ját, a $\delta_{\text{clr}} / \delta_{\text{aero}}$ kereteket, a Skidpad roll-platót és a versenyhelyszín út-érdességét (ISO A–C, kerékvetők aránya).
2. **2. lépés — Elérhető tér tesztje:** Ellenőrizzük a $K_\varphi \ge \frac{1}{4} K_h T^2$ és $c_\varphi = \frac{1}{2} c_h T^2$ korlátokat! Ha a célpont a 4-sarkos tartományon belül van és $\zeta_\varphi \ge 0.35$ mellett $\zeta_{\text{hop}} < 1$, a 4-sarkos + ARB marad a racionális bázis.
3. **3. lépés — Nettó $\Delta t_{\text{net}}$ és tömeg/súrlódás érzékenység:** Számítsuk ki a 7-DOF Pareto-nyereséget ($\Delta t_{\text{aero}} + \Delta t_{\text{grip}}$), majd vonjuk le az $\alpha_m \Delta m$ és $\alpha_f \Delta F_{\text{fric}}$ büntetéseket mind az 5 architektúrára.
4. **4. lépés — Üzemeltetési és megbízhatósági kapu (*Gate*):** Ellenőrizzük a csapat gyártási, tesztelési és vákuumos légtelenítési kapacitását (van-e próbapad, tartalék alkatrész, nyomás-telemetria?); ha nincs, a HIS architektúrák automatikusan kizárandók.
5. **5. lépés — Topológia-szinergia ellenőrzés (DAA vs. 5-linkes Multilink):** A kiválasztott rugó–csillapító architektúrát hangoljuk össze a kerékfelfüggesztés topológiájával: szétválasztott/HIS rendszer mellett a **DAA** egyszerűbb, könnyebb és kisebb csomagolású, míg az **5-linkes Multilink** akkor indokolt, ha az alacsonyabb $h_{RC}$ (kisebb jacking), a virtuális királycsapszeg-eltolás és a független camber/toe compliance kontroll további abroncspotenciált szabadít fel (részletes optimalizálás: 9.3. alfejezet).

### 7.2.2 Explicit kvantitatív veszteségi küszöbök: mikor veszít nettó teljesítményt a szétválasztott vagy hidraulikus rendszer FS-ben?

Peixoto (2026, Ch. 8.3.3, p. 158), Ventura Lecha (2025, Ch. 3.3), Xu et al. (2025, Sec. 5–6) és Carlomagno (2020, Ch. 4.5 & 5) eredményeit szintetizálva öt **kemény, számszerűsített veszteségi küszöb** rögzíthető, amelyek megsértésekor a komplexebb architektúra **nettó teljesítményt veszít** egy jól hangolt 4-sarkos + ARB futóművel szemben:

1. **Alacsony aerodinamikai leszorítóerő ($C_L A < 1.5\text{–}2.0\text{ m}^2$):** Aerocsomag nélküli vagy kis $C_L A$-jú FS autón nincs szükség merev heave-rugózásra, így a $K_\varphi \ge \frac{1}{4} K_h T^2$ korlát nem feszül be. Ekkor a szétválasztott mechanizmus $+1.2\text{–}3.5\text{ kg}$ többlettömege és csomagolási ára **nem térül meg** (Peixoto, 2026, p. 158; Xu et al., 2025: aero nélküli, $310\text{ kg}$-os FSAE autón csak $0.91g$ mért $a_{y,\max}$).
2. **Túlzott rendszertömeg-növekedés ($\Delta m > 2.5\text{ kg}$ mechanikusnál, $\Delta m > 4.0\text{ kg}$ HIS-nél):** E küszöb felett az $\alpha_m \Delta m > 0.18\text{–}0.30\text{ s/kör}$ tömegbüntetés még közepes aerocsomag mellett is elviszi a modális csillapítási nyereséget, és jelentősen rontja az Acceleration időt.
3. **Magas parazita súrlódás ($F_{\text{fric,wheel}} > 25\text{–}40\text{ N}$, vagy a kis-sebességű csillapítóerő $>10\%$-a):** Ha a bellcrank forgáspontban tűgörgős csapágy helyett gömbcsukló van ($20\%$ erőveszteség; Peixoto, 2026, p. 135), vagy ha a HIS munkahengerek tömítéssúrlódása nagy, a futómű „beragad” kis úthibákon, megnövelve $\sigma_{\Delta F_z}$-t.
4. **Elégtelen vázbekötési merevség ($K_{\text{attach}} < 15\text{ kN/mm}$):** A 3.3.2. alfejezet szerint a monocoque bekötések rugalmassága elnyeli a központi heave/roll elemek pontosan hangolt merevségét és compliance-steer hibát okoz.
5. **Légtelenítési, termikus és kerékvető-hangolási hiba (HIS):** $\alpha_{\text{air}} > 0.5\text{–}1.0\%$ légtartalom összeomlasztja $\beta_{\text{eff}}$-et; a finomhangolatlan zéró warp-merevség kerékvetős/dőlt kanyarokban alulkormányozottsági köridő-veszteséget okoz (Carlomagno, 2020: $+0.19\text{ s}$ `SportCar`-on); egyetlen olajcsepp pedig IN7/T10 kizáráshoz vezet.

| Paraméter / Kritérium | (1) 4-sarkos + ARB | (2) 3-elemű (*Third Spring*) | (3) 2-módusú mechanikus *Decoupled* | (4) 2-módusú roll-síkú *HIS* / Hibrid | (5) 4-módusú passzív *HIS* (pl. AMZ) |
|---|---|---|---|---|---|
| **Elérhető $(K_h, K_\varphi)$ tér** | Félsík ($K_\varphi \ge \frac{1}{4}K_h T^2$) | Teljes síknegyed | **Teljes síknegyed** | Teljes síknegyed | Teljes 4D tér ($K_{\text{warp}} \to 0$) |
| **Elérhető $(\zeta_h, \zeta_\varphi)$ tér** | 1D görbe ($c_\varphi = \frac{1}{2}c_h T^2$) | Alsó félsík ($\zeta_\varphi$ nem nő) | **Teljes 2D régió** ($\zeta_{\text{hop}}<1$) | Teljes 2D régió | Teljes 4D (rotációs warp-damperrel!) |
| **Warp / $\text{CLT}$ elnyomás** | Nincs (nagy $\text{CLT}$) | Nincs (nagy $\text{CLT}$) | Nincs (tengelyszintű) | **Igen** ($K_{\text{warp}} \approx 0$) | **Teljes** ($K_{\text{warp}} \approx 0, c_{\text{warp}}$) |
| **Tömegtöbblet $\Delta m$ (FS)** | $0\text{ kg}$ *(bázis: ~4.1 kg)* | $+0.5\text{–}0.9\text{ kg}$ | $+1.1\text{–}1.5\text{ kg}$ *(~5.4 kg)* | $+1.8\text{–}2.5\text{ kg}$ | $+2.2\text{–}3.5\text{ kg}$ |
| **Ideális FS alkalmazási tartomány** | $C_L A < 2.0\text{ m}^2$, kezdő/közepes csapat, futamközi gyors hangolás | $C_L A = 2.0\text{–}3.2\text{ m}^2$, ha $K_h$ növelés a fő cél, kis tömeggel | **$C_L A \ge 2.8\text{ m}^2$, sima/közepes pálya, erős monocoque** *(FS sweet spot!)* | Durva/kerékvetős pálya + közepes aero, hidraulikus tapasztalattal | $C_L A \ge 3.5\text{ m}^2$ + durva pálya + csúcsszintű hidraulikus próbapad/csapat |
| **Veszteségi küszöb (mikor bukik?)** | $C_L A > 3.0\text{ m}^2$-nél $\zeta_\varphi$ összeomlik ($\sim 0.17$) | Ha nagy $\zeta_\varphi$ és független tranziens $\text{LLTD}(t)$ kell | $C_L A < 2.0\text{ m}^2$, $\Delta m > 2.5\text{ kg}$, $K_{\text{attach}} < 15\text{ kN/mm}$ | $\alpha_{\text{air}} > 1\%$, magas tömítéssúrlódás, finomhangolatlan kerb-US | $\Delta m > 4\text{ kg}$, vákuumos légtelenítés/telemetria hiánya, DNF-kockázat |
| **DAA vs. Multilink szinergia** | DAA bázis; Multilink csak nagy erőforrással | DAA optimális (kis tömeg) | **DAA (tömeg/csomag) vagy Multilink (alacsony $h_{RC}$, compliance)** | DAA előnyös (csővezetés helyigénye) | DAA erősen ajánlott (tömeg- és komplexitás-korlát) |

*7.1. táblázat: Az 5 fő futómű-architektúra kvantitatív Formula Student döntési mátrixa, elérhető modális tere, veszteségi küszöbei és DAA vs. Multilink szinergiája (Peixoto, 2026; Ventura Lecha, 2025; Carlomagno, 2020; Xu et al., 2025 alapján).*

![V3-7.2. ábra](../figures/fig_v3_7_2.png)

**V3-7.2. ábra:** Kvantitatív nettó köridő-egyenleg ($\Delta t_{\text{net}}$, FS ~250 kg modell): (a) 2-módusú mechanikus decoupled vs. 4-sarkos + ARB $\Delta t_{\text{net}}(C_L A, \Delta m)$ kontúrtérkép a megtérülési határvonallal és a Peixoto (2026) munkaponttal; (b) 4-módusú HIS érzékenysége az útfelületre (ISO A–C) és a tömítési súrlódásra ($F_{\text{fric}}$).

---

## 7.3 Fejezet-összefoglaló

1. **A szétválasztás igazi oka a csillapítási egyenlőség:** Míg a 4-sarkos merevségi korlát ($K_\varphi \ge \frac{1}{4} K_h T^2$) célfüggő (nagy $C_L A$-nál dől meg), a csillapítási egyenlőség ($c_\varphi = \frac{1}{2} c_h T^2$) univerzális: nagy aero-merevségnél a 4-sarkos futómű vagy alulcsillapított dőlésbe ($\zeta_\varphi = 0.17$), vagy túlcsillapított kerék-ugrálásba ($\zeta_{\text{hop}} = 1.53\text{–}1.74$) kényszerül, és nem éri el sem az aero- ($\sigma_{h_{\text{ride}}}$), sem a tapadás- ($\sigma_{\Delta F_z}$) Pareto-optimumot.
2. **Az FS *Sweet Spot*:** A legtöbb versenyképes, nagy leszorítóerejű ($C_L A \ge 2.8\text{ m}^2$) Formula Student csapat számára a **2-módusú mechanikus szétválasztott futómű** (DAA vagy optimalizált Multilink topológiával) adja a legjobb nettó köridő- és megbízhatósági egyensúlyt ($\Delta m \approx +1.2\text{ kg}$, zéró szivárgási/légtelenítési kockázat).
3. **Kvantitatív veszteségi küszöbök:** $C_L A < 1.5\text{–}2.0\text{ m}^2$, $\Delta m > 2.5\text{–}4.0\text{ kg}$, $F_{\text{fric,wheel}} > 25\text{–}40\text{ N}$, $K_{\text{attach}} < 15\text{ kN/mm}$ vagy elégtelen hidraulikus légtelenítési infrastruktúra esetén a szétválasztott/HIS architektúra **nettó teljesítményt veszít** a 4-sarkos + ARB rendszerrel szemben.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 4.5, Ch. 5).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 4.10, Ch. 8.2–8.4).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 3.2–3.3).
- **Xu, H., Xu, J., Cui, X., Zhou, Y., Sun, X., & Wang, Z. (2025).** Handling stability analysis of decoupling suspension for formula racing. *Bulletin of the Polish Academy of Sciences: Technical Sciences*, 73(3), e153829 (Sec. 4–6).
