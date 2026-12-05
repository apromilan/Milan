# 2D aerodinamikai szimuláció – dokumentáció

BME FRT, Aerodynamics-2027 · `4_Concepts/twod_simulation/`

Ez a dokumentum a 2D-s CFD folyamatot írja le: a fizikai hátteret, az Ansysban elvégzett lépéseket és azok okát, valamint az eredmények értelmezését. A konkrét beállítások a repóban lévő `Scripts/2d.jou` journalból és egy 2026-08-29-i Fluent futás transcriptjéből (`Fluent/fluent-20260829-162155-5164.trn`) származnak.

---

## 1. Cél

A 2D szimuláció az autó hosszmetszetét (az aero elemek profiljait) vizsgálja egy végtelen széles, síkbeli áramlásban. Gyors (egy futás kb. 1,5 perc 14 magon), ezért arra jó, hogy sok koncepciót (profilok, állásszögek, elemek helyzete) összehasonlítsunk, mielőtt a drága 3D szimulációra kerül sor. Abszolút értékekre nem alkalmas, csak trendekre és relatív összehasonlításra (lásd 2.6).

---

## 2. Tudományos háttér

### 2.1 Az áramlás jellemzői

| Mennyiség | Érték | Megjegyzés |
|---|---|---|
| Szabadáramlási sebesség, $U_\infty$ | 12,5 m/s (45 km/h) | `2d.jou`, inlet |
| Sűrűség, $\rho$ | 1,1841 kg/m³ | levegő, 25 °C |
| Dinamikai viszkozitás, $\mu$ | 1,7894·10⁻⁵ Pa·s | Fluent alapérték |
| Dinamikus nyomás, $q_\infty = \tfrac12 \rho U_\infty^2$ | 92,5 Pa | |
| Mach-szám, $Ma = U_\infty / a$ | ≈ 0,036 | $a \approx 343$ m/s |
| Reynolds-szám, $Re = \rho U_\infty L / \mu$ | ≈ 2,5·10⁵ (0,3 m-es húr) … 1,3·10⁶ (1,53 m tengelytáv) | |

Következmények:
- **$Ma < 0{,}3$, ezért az áramlás összenyomhatatlannak tekinthető**, a sűrűség állandó (`constant 1.1841` a journalban). Energiaegyenletet nem kell megoldani.
- **$Re \sim 10^5 – 10^6$, ezért az áramlás turbulens** (legalábbis a profilok nagy részén), turbulenciamodell kell.

### 2.2 Kormányzó egyenletek

A Fluent a Navier–Stokes-egyenletek időátlagolt alakját (RANS, Reynolds-Averaged Navier–Stokes) oldja meg. Minden mennyiséget átlagra és ingadozásra bontunk: $u_i = \bar u_i + u_i'$.

Kontinuitás (tömegmegmaradás), összenyomhatatlan esetben:

$$\frac{\partial \bar u_i}{\partial x_i} = 0$$

Impulzusegyenlet (stacionárius):

$$\rho\,\bar u_j \frac{\partial \bar u_i}{\partial x_j} = -\frac{\partial \bar p}{\partial x_i} + \frac{\partial}{\partial x_j}\left[\mu\left(\frac{\partial \bar u_i}{\partial x_j} + \frac{\partial \bar u_j}{\partial x_i}\right) - \rho\,\overline{u_i' u_j'}\right]$$

Az utolsó tag, a $-\rho\,\overline{u_i'u_j'}$ **Reynolds-feszültség**, ismeretlen. Ezt modellezni kell, ezért kell turbulenciamodell.

### 2.3 Turbulenciamodell: k-ω SST

A Boussinesq-hipotézis szerint a Reynolds-feszültség egy turbulens viszkozitással ($\mu_t$) kifejezhető:

$$-\rho\,\overline{u_i'u_j'} = \mu_t\left(\frac{\partial \bar u_i}{\partial x_j} + \frac{\partial \bar u_j}{\partial x_i}\right) - \frac23 \rho k\,\delta_{ij}$$

A k-ω SST (Menter, 1994) két transzportegyenletet old meg:
- $k$: turbulens kinetikus energia [m²/s²],
- $\omega$: fajlagos disszipáció [1/s].

$$\frac{\partial(\rho k)}{\partial t} + \frac{\partial(\rho k \bar u_j)}{\partial x_j} = P_k - \beta^* \rho k \omega + \frac{\partial}{\partial x_j}\left[(\mu + \sigma_k \mu_t)\frac{\partial k}{\partial x_j}\right]$$

$$\frac{\partial(\rho \omega)}{\partial t} + \frac{\partial(\rho \omega \bar u_j)}{\partial x_j} = \frac{\gamma}{\nu_t}P_k - \beta \rho \omega^2 + \frac{\partial}{\partial x_j}\left[(\mu + \sigma_\omega \mu_t)\frac{\partial \omega}{\partial x_j}\right] + 2(1-F_1)\frac{\rho\,\sigma_{\omega2}}{\omega}\frac{\partial k}{\partial x_j}\frac{\partial \omega}{\partial x_j}$$

$$\mu_t = \frac{\rho\, a_1 k}{\max(a_1 \omega,\; S F_2)}$$

Miért ez a modell?
- A fal közelében k-ω-ként viselkedik, ami pontosan írja le a határréteget a falig (nincs szükség falfüggvényre, ha a háló elég finom).
- A faltól távol k-ε-ra vált (az $F_1$ keverőfüggvény), így nem érzékeny a szabadáramlási $\omega$ értékére.
- A $\mu_t$ korlátozása (az $F_2$-es tag) jobban jelzi az **ellenkező nyomásgradiens melletti leválást**. Ez a szárnyprofiloknál, a szárnyelemek közötti réseknél és a diffúzornál kulcsfontosságú.

Ez a motorsport-aerodinamikában a legelterjedtebb RANS modell.

### 2.4 Határréteg és y+

A fal melletti első cella méretét a dimenziótlan faltávolsággal jellemezzük:

$$y^+ = \frac{\rho\, u_\tau\, y}{\mu}, \qquad u_\tau = \sqrt{\tau_w / \rho}$$

k-ω SST-nél a cél **$y^+ \approx 1$** a profilokon, mert így a modell a viszkózus alréteget is felbontja. Ennek becslése sík lemezre:

$$C_f \approx \frac{0{,}026}{Re_x^{1/7}}, \quad \tau_w = \tfrac12 C_f \rho U_\infty^2, \quad y_1 = \frac{y^+ \mu}{\rho\, u_\tau}$$

0,3 m-es húrhossznál, 12,5 m/s-nál: $C_f \approx 0{,}0044$, $u_\tau \approx 0{,}59$ m/s, ezért **$y_1 \approx 0{,}025$ mm**. Ez az inflation első rétegének magassága. A ténylegesen kapott $y^+$-t futás után ellenőrizni kell (Fluent: Contours → Turbulence → Wall Yplus).

### 2.5 Hogyan keletkezik a leszorítóerő?

- **Szárnyprofil:** a fordítva felszerelt profil alsó oldalán gyorsabb az áramlás, ezért a Bernoulli-egyenlet szerint ($p + \tfrac12\rho U^2 = \text{áll.}$ áramvonal mentén) ott kisebb a nyomás. A nyomáskülönbség a lefelé irányuló erő. Ezzel egyenértékű megfogalmazás a Kutta–Zsukovszkij-tétel: $L' = \rho U_\infty \Gamma$, ahol $\Gamma$ a profil körüli cirkuláció.
- **Többelemes szárny:** az elemek közötti résen átáramló nagy energiájú levegő "felfrissíti" a következő elem határrétegét, így az nagyobb állásszögön is leválás nélkül működik.
- **Talajhatás (ground effect):** a talaj közelében lévő elemek (padló, diffúzor, `sb`) alatt az áramlás beszűkül és felgyorsul (Venturi-hatás), ezért ott nagyon alacsony a nyomás. A repóban lévő példa-eredményben ez adja a leszorítóerő ~70%-át (lásd 4.3).

### 2.6 A 2D egyszerűsítés korlátai

- A modell végtelen fesztávú szárnyakat feltételez, ezért **nincsenek szárnyvégörvények és indukált ellenállás**. A 2D leszorítóerő és L/D emiatt nagyobb a valóságosnál.
- Nincs keresztirányú áramlás (oldalról beáramló levegő a padló alá, örvénygenerátorok, endplate-ek hatása).
- A kerekek a zónalistában nem szerepelnek falként, tehát a modellben nincsenek benne. A valóságban a kerék és a nyomában kialakuló áramlás erősen hat az első és hátsó szárnyra.
- Stacionárius RANS: leválásos, instacionárius áramlást csak átlagosan, közelítően ír le.

Ezért a 2D eredményeket **koncepciók egymáshoz viszonyított rangsorolására** használjuk, nem abszolút értékként.

---

## 3. Munkafolyamat az Ansysban

```
SpaceClaim (geometria)  →  Meshing (háló)  →  Fluent (megoldás)  →  CFD-Post / Python (kiértékelés)
   Geom.scdoc              mesh_template.wbpj    2d.jou               cfd_post.txt, results.py
                           → *.msh               → simu.cas/dat.h5    → Results/*.out, képek
```

### 3.1 Geometria (SpaceClaim)

A 2D számításhoz a **levegőt** kell modellezni, nem az autót. Ezért:

1. **FLOWSPACE**: nagy téglalap, a számítási tartomány. Oldalai lesznek a peremfeltételek (inlet, outlet, ground, symmetry). Méretezési ökölszabály: az inlet az autó előtt ≥ 3–5 autóhossz, az outlet mögötte ≥ 10 autóhossz, a felső perem ≥ 5 autóhossz távolságra legyen, hogy a peremek ne torzítsák az áramlást.
2. **BOI_1, BOI_2** (Body of Influence): kisebb, egymásba ágyazott tartományok az autó körül. A hálózó itt kisebb cellaméretet használ. A BOI_2 a legszűkebb és legfinomabb, a BOI_1 átmeneti zóna, a FLOWSPACE többi része durva. Így a cellaszám ott nagy, ahol a gradiensek nagyok (profilok, nyomdokok), máshol kicsi.
3. **Kivágás (Combine):** az autó profiljait ki kell vágni abból a tartományból, amelyben fekszenek. A profil helyén lyuk marad, a lyuk határa lesz a fal. Ha a régi kivágás marad, a régi geometriát szimuláljuk.
4. **Share Topology:** a FLOWSPACE, a BOI_1 és a BOI_2 közös éleken csatlakozzon, hogy a háló folytonos (konform) legyen, és ne kelljen interface.
5. **Named Selections:** a peremek és falak nevei. A journal és a kiértékelő script ezekre hivatkozik, ezért **pontosan ezeket a neveket kell használni**:

| Név | Típus | Mi ez |
|---|---|---|
| `inlet` | velocity-inlet | belépő perem (bal oldal) |
| `outlet` | pressure-outlet | kilépő perem (jobb oldal) |
| `symmetry` | symmetry | felső perem |
| `ground-fs`, `ground-boi1`, `ground-boi2` | wall (mozgó) | talaj, a tartományok szerint szétvágva |
| `fw` | wall | első szárny (front wing) |
| `rw` | wall | hátsó szárny (rear wing) |
| `sb-boi1`, `sb-boi2` | wall | `sb` elem, két BOI határán szétvágva* |
| `sw` | wall | `sw` elem* |

\* Az `sb` és `sw` rövidítések pontos jelentését a csapattal érdemes egyeztetni (a STEP fájlnevekben pl. `beluga-sb`, `gross-sw` szerepel).

Ha egy alkatrész két BOI határán fekszik, két zónára bomlik (pl. `sb-boi1` és `sb-boi2`). A `results.py` ezeket összeadja.

### 3.2 Hálózás (Workbench Meshing)

A transcriptben szereplő példa háló (`levi_proba.msh`): **86 862 cella** (vegyes: háromszög + négyszög), 3 cellazóna (`fs`, `boi1`, `boi2`).

Fő beállítások és szerepük:

| Beállítás | Mire jó | Irányérték |
|---|---|---|
| Body sizing a BOI_2-n | finom háló az autó körül | a profilok húrjának ~1–2%-a |
| Body sizing a BOI_1-en | átmenet | a BOI_2-es méret ~2–4-szerese |
| Edge sizing a profilokon | a profil ívének pontos leírása, a belépő- és kilépőél felbontása | sűrítés a be- és kilépőélnél |
| Inflation a profilokon | négyszögcellás rétegek a határrétegben | első réteg ≈ 0,025 mm ($y^+ \approx 1$), növekedés ≤ 1,2, a rétegek fedjék le a teljes határréteget |
| Inflation a talajon (BOI-kban) | a mozgó talaj határrétege, a talajhatás | hasonló, mint a profiloknál |

Minőségi mutatók (Mesh → Statistics → Mesh Metric):
- **Orthogonal Quality**: minimum > 0,1 legyen (0,01 alatt a Fluent figyelmeztet).
- **Skewness**: maximum < 0,9 (0,95 felett a megoldás instabil lehet).
- **Aspect ratio**: az inflation rétegekben nagy érték normális, a magtartományban kerülendő.

A háló exportja: File → Export → Fluent Input File (`.msh`).

### 3.3 Fluent beállítások (`Scripts/2d.jou`)

| Lépés | Journal parancs | Miért |
|---|---|---|
| Háló beolvasása | `/file/read-case "...msh"` | |
| Turbulenciamodell | `/define/models/viscous/kw-sst? yes` | lásd 2.3 |
| Anyag | `air`, állandó sűrűség 1,1841 kg/m³ | összenyomhatatlan áramlás, lásd 2.1 |
| Inlet | velocity-inlet, 12,5 m/s | megadott szabadáramlási sebesség. A turbulencia a Fluent alapértéke marad (5% intenzitás, viszkozitásarány 10), mert a journal nem állítja. |
| Outlet | pressure-outlet, 0 Pa túlnyomás | referencianyomás a kilépésnél |
| Felső perem | symmetry | súrlódásmentes fal: a normális sebesség és a gradiensek nullák |
| Talaj | mozgó fal, 12,5 m/s, irány (1, 0) | Az autóhoz rögzített rendszerben az út az áramlással együtt, azonos sebességgel mozog. Álló talajon mesterséges határréteg keletkezne, ami elrontaná a talajhatást. |
| Profilok | álló, csúszásmentes fal (alapérték) | $\bar u = 0$ a falon |
| Reportok | `drag`, `downforce`, `my` zónánként | lásd 4. fejezet |
| Relaxáció | `p-v-controls 0.1 0.2`, `pseudo-relaxation-factor density 0.7` | a konvergencia stabilizálása |
| Konvergencia-ellenőrzés | kikapcsolva | fix számú iteráció fut, a residualok nem állítják le |
| Inicializálás | hibrid (`hyb-initialization`) | Laplace-egyenlettel becsült kezdeti sebesség- és nyomásmezőt ad, ami gyorsabb és stabilabb kezdést jelent, mint az állandó mező. |
| Iteráció | 600 | |
| Mentés | `simu.cas.h5`, `simu.dat.h5` | a CFD-Post kiértékeléshez |

**Talajmozgás iránya:** a geometriában az első szárny van az origóhoz közel (bal oldalon), az áramlás tehát +x irányú. Ezért a `2d.jou`-ban szereplő `12.5 1 0` a helyes. A `Scripts/2d_template.txt`-ben `12.5 -1 0` szerepel, ami az áramlással szemben mozgatná a talajt.

**Ellenőrizendő a Fluentben:** a journal nem állítja be a megoldó típusát és a diszkretizációs sémákat, ezek a Fluent alapértékei maradnak. A Solution Methods panelen érdemes ellenőrizni, hogy a nyomás, az impulzus, a $k$ és az $\omega$ is **másodrendű** sémával fut-e, mert az elsőrendű séma numerikus diffúziót okoz, ami pontatlanabb leválást és erőket ad.

### 3.4 Konvergencia

Akkor tekinthető egy futás konvergáltnak, ha:
1. a residualok legalább 3–4 nagyságrendet csökkentek és ellaposodtak,
2. **a monitorozott erők (drag, downforce, my) már nem változnak** (pl. az utolsó 100 iterációban < 0,1%-ot),
3. a tömegáram-mérleg (inlet − outlet) közel nulla.

A 2. pont a legfontosabb, mert minket az erők érdekelnek. A példa-futásban a 599. és 600. iteráció értékei hat értékes jegyig egyeznek. Ha az erők periodikusan ingadoznak, az instacionárius leválást jelez: ilyenkor az utolsó N iteráció átlagát kell venni, vagy tranziens számítás kell.

---

## 4. Eredmények és értelmezésük

### 4.1 Report fájl

A Fluent a `Results/res.out` fájlba iterációnként egy sort ír zónánként a három mennyiséggel. Az utolsó sor a végeredmény.

| Mennyiség | Definíció (`2d.jou`) | Előjel |
|---|---|---|
| `drag` | erő az $(1, 0)$ irányban | + = hátrafelé ható ellenállás |
| `downforce` | erő a $(0, -1)$ irányban | + = lefelé ható (jó) leszorítóerő |
| `my` | nyomaték az origó körül (2D-ben a síkra merőleges $z$ tengely) | + = óramutatóval ellentétes |

Mindegyik tartalmazza a nyomásból és a súrlódásból származó részt is.

**Mértékegység:** a `scaled no` miatt nyers erő, és mivel 2D-ről van szó, **egységnyi (1 m) mélységre vonatkozik: N/m, illetve N·m/m**. Ez nem az autó valós leszorítóereje.

### 4.2 Dimenziótlan tényezők

$$C_L = \frac{L'}{q_\infty\, c}, \qquad C_D = \frac{D'}{q_\infty\, c}, \qquad C_M = \frac{M'}{q_\infty\, c^2}$$

ahol $L'$, $D'$ az egységnyi mélységre vett erő, $c$ a referenciahossz. A $c$ választása (szárnyhúr, tengelytáv stb.) önkényes, ezért a csapaton belül egységesen kell rögzíteni. Koncepciók összehasonlításához elég az azonos $q_\infty$ melletti nyers N/m érték is.

**Hatásfok:** $L/D = L'/D'$. Megmutatja, mennyi leszorítóerőt kapunk egységnyi ellenállásért.

### 4.3 Példa: a repóban lévő `Results/res.out` (600. iteráció)

| Zóna | Drag [N/m] | Downforce [N/m] | my [N·m/m] |
|---|---:|---:|---:|
| `fw` | 2,08 | 77,70 | 45,40 |
| `rw` | 51,37 | 162,87 | −309,77 |
| `sb` (boi1 + boi2) | 31,41 | 593,56 | −403,48 |
| `sw` | 0,31 | 13,20 | −12,22 |
| **Összesen** | **85,17** | **847,33** | **−680,07** |

- $L/D \approx 9{,}9$.
- A leszorítóerő ~70%-át az `sb` elem adja, ami a talaj közelében fekvő elemre jellemző (talajhatás, 2.5).
- A drag ~60%-a a hátsó szárnyon keletkezik: a nagy állásszögű, többelemes szárny ellenállása nagy.

### 4.4 Nyomásközéppont és aero balance

A nyomaték az origó körül $M_z = x F_y - y F_x$. Mivel $F = (D', -L')$:

$$M_z = -x\,L' - y\,D' \quad\Rightarrow\quad x_{cp} = -\frac{M_z + y\,D'}{L'}$$

Ha a drag nyomatékát elhanyagoljuk ($y D' \approx 0$): $x_{cp} \approx -M_z / L'$. A példában:
- `fw`: −0,58 m (az origó előtt, tehát az origó az első tengely közelében van),
- `rw`: ≈ 1,9 m (ez a hátsó szárny drag-jének nagy magassága miatt felülbecslés),
- teljes autó: $x_{cp} \approx 0{,}80$ m az első tengely mögött.

Az **aero balance** (az első tengelyre jutó leszorítóerő aránya), $b$ tengelytávval:

$$\text{Balance}_{\text{első}} = 1 - \frac{x_{cp}}{b}$$

$b = 1{,}53$ m feltételezésével (ezt a valós tengelytávval ellenőrizni kell) ≈ 48%. A balance-ot a jármű tömegeloszlásához szokás igazítani. Az origó pontos helyét (az első kerék talppontja) a SpaceClaimben érdemes ellenőrizni.

### 4.5 CFD-Post képek (`Scripts/cfd_post.txt`)

| Kép | Definíció | Hogyan olvasd |
|---|---|---|
| Nyomástényező, $C_p$ | $\dfrac{p - p_{inlet}}{\tfrac12 \rho U_{inlet}^2}$ | $C_p = 1$: torlópont (belépőél). $C_p < 0$: szívás. A profil alsó oldalán erős negatív $C_p$ = leszorítóerő. A kilépőél felé emelkedő $C_p$ ellenkező nyomásgradienst jelent, ott leválhat az áramlás. |
| Össznyomás-tényező | $\dfrac{p + \tfrac12\rho U^2}{\tfrac12 \rho \langle U^2 \rangle_{inlet}}$ | A zavartalan áramlásban ≈ 1. Ahol < 1, ott energiaveszteség van: határréteg, nyomdok, leválás. A nyomdok vastagsága és mélysége az ellenállással arányos. |
| Sebesség, $U/U_{inlet}$ | | > 1: gyorsuló áramlás (szívóoldal, padló alatt). ≈ 0 vagy visszaáramlás: leválási buborék. |
| Turbulens kinetikus energia | $\dfrac{k}{\tfrac12 U_{inlet}^2}$ | Nagy érték a nyírórétegekben és nyomdokokban. Ha egy szárny egy másik elem turbulens nyomdokában dolgozik, rosszabbul teljesít. |

A Python szkriptek: `results.py` összesíti a `.out` fájlokat (a `-boi` zónákat összevonja), `view_results.py` a képeket jeleníti meg egymás mellett.

### 4.6 Hálófüggetlenségi vizsgálat

Az eredmény csak akkor megbízható, ha nem függ érdemben a hálótól. Menete:

1. Készíts legalább 3 hálót azonos topológiával, egyre finomabb mérettel. A finomítási arány $r = h_{durva}/h_{finom} \geq 1{,}3$ legyen (2D-ben $h \approx \sqrt{A_{tartomány}/N_{cella}}$).
2. Futtasd le mindet azonos beállításokkal, és jegyezd fel a teljes drag-et és downforce-ot.
3. Ábrázold az erőket a cellaszám függvényében. Ha a két legfinomabb háló közti eltérés < 1–2%, a közepes háló elég a további munkához.
4. Pontosabb értékeléshez a Grid Convergence Index (Roache; Celik et al., 2008):

$$p = \frac{\ln\left|\dfrac{f_3 - f_2}{f_2 - f_1}\right|}{\ln r}, \qquad GCI_{21} = \frac{1{,}25\,\left|\dfrac{f_2 - f_1}{f_1}\right|}{r^p - 1}$$

ahol $f_1$ a legfinomabb, $f_3$ a legdurvább háló eredménye, $p$ a megfigyelt konvergenciarend. A $GCI_{21}$ a finom háló eredményének becsült numerikus hibasávja.

Fontos, hogy a hálófinomítás közben az inflation első rétegét ($y^+$) **ne** változtasd, csak a cellaméreteket, különben két hatás keveredik.

---

## 5. Ellenőrző lista egy futás előtt

- [ ] A FLOWSPACE / BOI-k az **aktuális** geometria szerint vannak kivágva, nem maradt régi lyuk.
- [ ] Share Topology lefutott.
- [ ] A named selection nevek pontosan egyeznek a 3.1 táblázattal.
- [ ] Háló: min. Orthogonal Quality > 0,1, max. Skewness < 0,9.
- [ ] A journalban a helyes `.msh` útvonal és kimeneti fájlnév szerepel.
- [ ] A talaj iránya `1 0` (az áramlással egyező).
- [ ] Futás után: az erők beálltak, a residualok csökkentek, $y^+ \approx 1$ a profilokon.

## 6. Nyitott kérdések

- Az `sb` és `sw` rövidítések pontos jelentése.
- A csapat által használt referenciahossz a $C_L$, $C_D$ számításához.
- A pontos tengelytáv és az origó helye a balance számításhoz.
- A megoldó és a diszkretizációs sémák tényleges beállítása (3.3).

## Források

- F. R. Menter: *Two-Equation Eddy-Viscosity Turbulence Models for Engineering Applications*, AIAA Journal 32(8), 1994.
- Ansys Fluent Theory Guide, 2024 R2 (RANS, k-ω SST, falkezelés).
- I. B. Celik et al.: *Procedure for Estimation and Reporting of Uncertainty Due to Discretization in CFD Applications*, J. Fluids Eng. 130(7), 2008.
- J. Katz: *Race Car Aerodynamics*, Bentley Publishers, 1995.
