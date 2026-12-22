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

![6.1. ábra](../figures/fig_6_1.png)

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

![6.2. ábra](../figures/fig_6_2.png)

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

![6.3. ábra](../figures/fig_6_3.png)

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
> A működtetési tervezés mindhárom modulon átível: (1) a `Suspension 2027` ([sd_params_io.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_params_io.m)) meghatározza a célzott másodfokú $MR(z_w)$ polinomot (`MR_M0_SPRING = [0.90, 1.35]`, `MR_M1_RANGE = [-0.015, +0.015]`) és a stabilizátor-architektúrát (`STAB_SETUP`: `roll-roll`, `heave-roll`, `heave-heave`); (2) az `Optimalization` 2. fázisa ([opt_run_rocker.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Optimalization/lib/opt_run_rocker.m)) 9 szabadságfokú himbakar-optimalizálással keresi meg a 3D csomópontokat, amelyek pontosan reprodukálják a célgörbét; (3) a `KinematicTools` ([kt_rocker_solve.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/KinematicTools/lib/kt_rocker_solve.m)) Rodrigues-forgatással ellenőrzi a teljes heave × steer × roll tartományon a valós $MR(z_w)$ görbét, a damper-löketet és a pushrod/rocker ütközésmentességét.

---

### Hivatkozott források (6. fejezet)
- **Deakin, A., Shovlin, A., Brooks, P. & Crolla, D. (1998):** *Design of a Single Seater Racing Car Suspension System* (SAE 983020), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 115–120.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.9–4.10: Spring Linkage Geometry & Roll/Pitch Springing (pp. 206–211).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.8 & Ch. 4.5 (pp. 16–20).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 16.3: Installation Ratios (pp. 595–600).
- **OptimumG (2015a):** *OptimumKinematics — Generic FSAE Case Study*, Ch. 3: Suspension Layout & Actuation (pp. 21–36).
- **OptimumG (2015b):** *OptimumDynamics — Computational Vehicle Dynamics Help File*, Designing a Non-Linear Suspension (pp. 62–68).
