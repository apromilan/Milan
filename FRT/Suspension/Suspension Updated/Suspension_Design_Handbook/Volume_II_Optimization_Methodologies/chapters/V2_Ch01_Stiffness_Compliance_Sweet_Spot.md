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

![V2-1.1. ábra](../figures/fig_v2_1_1.png)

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

![V2-1.2. ábra](../figures/fig_v2_1_2.png)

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
