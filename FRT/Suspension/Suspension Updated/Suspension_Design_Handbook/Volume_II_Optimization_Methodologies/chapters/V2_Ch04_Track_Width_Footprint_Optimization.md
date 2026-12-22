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

![V2-4.1. ábra](../figures/fig_v2_4_1.png)

**V2-4.1. ábra:** A Formula Student nyomtáv-paradoxon: a stabilizáló oldalgyorsulási határ ($a_{y,\max}(T)$) és a szlalom effektív ívsugár ($R_{\text{eff}}(T)$) szembenállása, valamint a normalizált versenyszám-köridők és összpontszám alakulása a nyomtáv ($T$) függvényében.

---

### Hivatkozott források (4. fejezet)

- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.6 (*Body Inertia*).
- **Goodman, E. J. (2009):** *Race Car Vehicle Dynamics & Design Applied to Formula Student*, MPhil Thesis, Aston University — Wheelbase & Track Width Analysis.
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Bentley Publishers — Wheel Wake & Sidepod Interaction.
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics (RCVD)*, SAE International — Ch. 18 (*Load Transfer & Inertia*).
- **Rouelle, C. (2015):** *Kinematics Modeling for Formula Student Car Design*, OptimumG / Formula Student Symposium Győr — Slides 1–6 (*Wheelbase, Track & Yaw MOI*).
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása*, Diplomaterv, BME — Ch. 4 (*Tengelytáv, nyomtáv, Tilt Test, helykihasználás a pályán és inercia*, pp. 27–48).
