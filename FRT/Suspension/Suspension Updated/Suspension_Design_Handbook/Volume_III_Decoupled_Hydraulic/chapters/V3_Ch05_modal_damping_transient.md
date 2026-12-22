# 5. fejezet: Modális csillapítás, nemlineáris szelepdinamika és tranziens terhelésátadás
*(Modal Damping, Non-Linear Valve Dynamics and Transient Load Transfer)*

> **Kereszthivatkozások és folytonosság:** Az 1-DOF/2-DOF csillapítási alapokat ($A_{RMS}$, alap bump/rebound aszimmetria, szlalom fáziskésés) az **I. kötet 8.1–8.2. alfejezete**, a négy fő csillapító-elrendezés összehasonlítását a **II. kötet 9.1–9.2. alfejezete**, a 7-DOF modális csillapítási plafont ($\zeta_h \le 0.524$) pedig a **III. kötet 3. fejezete** már levezette. Jelen fejezet a **nemlineáris és aszimmetrikus modális csillapítók modellezésére**, a **központi heave-csillapító megduplázott erőigényére**, a **shim-stack vs. DSSV tolattyús szelepekre**, a **tranziens $\text{LLTD}(t)$ és fékezési bólintás-túllövés szabályozására**, valamint a **hidraulikus ~10 Hz-es rugózatlan warp-rezonanciára és a rotációs warp-csillapításra** fókuszál.
>
> **Konvenció-normalizálás:** Ventura Lecha (2025, Ch. 8) eredetileg $\theta$-val jelöli a roll- és $\varphi$-vel a pitch-szöget; jelen fejezetben minden egyenletet és eredményt egységesen ISO 8855 rendszerre ($\varphi$ = roll, $\theta$ = pitch) és $\zeta$ csillapítási tényezőre transzformáltunk. Carlomagno (2020) ~10 Hz-es rugózatlan rezonanciaadatai az $1554\text{ kg}$-os `SportCar` referenciamodellre vonatkoznak; külön megadjuk a $\sim 250\text{ kg}$-os FS skálázást ($\sim 15\text{–}18\text{ Hz}$).

---

## 5.1 Egzakt sajátérték-követés, nemlineáris damper-modellezés és a központi heave-elem megduplázott erőigénye

### 5.1.1 Egzakt sajátérték-követés vs. modális projekciós hiba

A 3.2.2. alfejezetben már láttuk, hogy a 7-DOF futóműmodellben a csillapítási mátrix ($\mathbf{C}$) nem arányos $\mathbf{M}$-mel és $\mathbf{K}$-val. Ha a gyakorlatban elterjedt egyszerűsítéssel elhanyagoljuk a modális csillapítási mátrix $\mathbf{C}^* = \mathbf{U}^T \mathbf{C} \mathbf{U}$ mellékátlós elemeit ($\zeta_i^{\text{proj}} = C^*_{ii}/(2\sqrt{M^*_{ii} K^*_{ii}})$), rendszerszintű hiba lép fel: Peixoto (2026, Table 4.12, p. 78) mérése alapján a modális projekció **$3\text{–}8\%$-kal eltér a rugózott, és akár $15\%$-kal a kerék-ugrálási módusokon**, továbbá képtelen kezelni a túlcsillapított ($\zeta > 1$) valós sajátérték-párokat.

Emiatt a paraméter-söpréseknél (pl. $c_h$ vagy $c_\varphi$ növelésekor) **egzakt komplex sajátérték-követést (*exact eigenvalue tracking / continuation*)** kell alkalmazni: a csillapítatlan rendszerből indulva kis lépésekben növeljük a csillapítást, és minden lépésben a sajátvektor-alak (*mode shape*) legközelebbi szomszédja alapján párosítjuk a módusokat (nem a frekvenciasorrend alapján!), így a görbék a túlcsillapított módus-kereszteződéseken át is folytonosak maradnak (Peixoto, 2026, Ch. 4.7.1, p. 76).

### 5.1.2 Sebesség-transzformációs + táblázatos (*Lookup-Table*) modellezés nemlineáris csillapítókra

Valódi versenylengéscsillapítók erő–sebesség ($F\text{–}v$) görbéje erősen **degresszív** (nagy kis-sebességű csillapítás a testkontrollhoz, laposabb nagysebességű ág a kerékvető-elnyeléshez) és **aszimmetrikus** (eltérő nyomó és húzó ág).

**Miért hibás a közvetlen mátrixos megközelítés? (Carlomagno, 2020, App. A.3.1, pp. 131–132):**
Ha a nemlineáris $c(v)$ értékeket közvetlenül beírjuk a $4\times 4$-es Fontdecaba-mátrixba, egy egykerekes bukkanónál (ahol a jobb kerék nagy sebességgel a lapos high-speed ágban, a bal kerék pedig kis sebességgel a meredek low-speed ágban mozog) a mátrix **egyetlen tengelyszintű átlagos $c$-re** kényszerítené a két oldalt — ami fizikailag hamis!

A pontos megoldás a **sebesség-transzformációs + táblázatos (*velocity-transformation + lookup-table*)** módszer (Carlomagno, 2020, Eq. A.11–A.14, pp. 132–134; Ventura Lecha, 2025, Ch. 8.1.2, pp. 82–83):
1. **Hidraulikus / összekapcsolt modellben (Carlomagno):** A keréksebességekből egységmátrixos szűrővel előállítjuk a korrigált heave/pitch sebességeket ($\dot{\mathbf{z}}_{w,hp} = \mathbf{T}_m \operatorname{diag}(1,1,0,0)\mathbf{T}_m \dot{\mathbf{z}}_w$), amelyeket kerékenként nemlineáris lookup-táblával ($F_{\text{LUT},hp}$) szorzunk, majd a központi úszókar sebességéből ($\dot{x}_O$) külön szimmetrikus roll lookup-táblával adjuk hozzá a roll-erőt a tengely-elosztás szerint ($\%F, \%R$).
2. **Mechanikus szétválasztott modellben (Ventura Lecha):** A keréksebességeket a modális áttételekkel ($MR_h, MR_r$) áttranszformáljuk az elemek dugattyúsebességévé ($v_h = (\dot{z}_L + \dot{z}_R)/MR_h$, $v_r = (\dot{z}_L - \dot{z}_R)/MR_r$), kiértékeljük a gyártói $F_{\text{LUT}}(v_{\text{elem}})$ táblázatot, majd a virtuális munka elvével visszavetítjük a kerékre. **Kritikus részlet a roll-dampernél:** az *anti-tension* szerkezet miatt negatív roll-szögnél ($\varphi < 0$) mind a sebesség, mind az erő előjelét invertálni kell ($\operatorname{sgn}(\varphi)$), hogy a nyomó ág *mindig* a $|\varphi|$ növekedését, a húzó ág pedig *mindig* a $|\varphi|$ csökkenését fékezze!

### 5.1.3 A központi heave-csillapító megduplázott erőigénye és szelep-architektúrák (*Shim Stack* vs. *DSSV*)

A 2.3.1. alfejezet virtuális munka levezetése a csillapításra is érvényes (Peixoto, 2026, Ch. 4.7.4, Eq. 4.38, pp. 79–80):

$$c_{\text{el},h} = \frac{1}{2} c_h MR_h^2, \qquad c_{\text{el},r} = c_\varphi \frac{MR_r^2}{T^2} \tag{V3-5.1}$$

Bár a központi heave-csillapító dugattyúja $2/MR_h \approx 0.91\,v_w$ sebességgel mozog, **egyetlen elem viseli mindkét kerék teljes csillapítási teljesítményét**, ami **megduplázza az elemre jutó erőigényt**! Peixoto (2026, Table 4.15, p. 80) számpéldáján ($v_{\text{ref}} = 0.25\text{ m/s}$):
- Első / hátsó központi heave-elem igény: **$4356\text{ Ns/m}$ ($1089\text{ N}$)** és **$5051\text{ Ns/m}$ ($1263\text{ N}$)** (egy négy-sarkos autón ez csak $545\text{ N}$ és $631\text{ N}$/sarok lenne!).
- Roll-elem igény: mindössze **$1499\text{ Ns/m}$ ($375\text{ N}$)**!
- **Hardver-következmény:** Egyetlen szabványos szelepelés nem fedi le mindkét utat — a KW V5 Racing FS csillapítóból a heave-útra a kemény **#S2FS06** ($2480\text{–}7120\text{ Ns/m}$), a roll-útra pedig a lágy **#S2FS05** ($670\text{–}2360\text{ Ns/m}$) szelepcsomag szükséges.

| Szelep-architektúra | Működési elv | Előnyök szétválasztott / HIS futóműben | Korlátok / valós veszteségek |
|---|---|---|---|
| **Lemezrugós szelepcsomag (*Shim Stack*, pl. KW V5 / Öhlins)** | Rugalmas acéllemezek elhajlása nyitja a megkerülő keresztmetszetet $P_{\text{crack}}$ felett | Rugalmasan átszelepelhető, alacsonyabb beszerzési költség, jól ismert FS-ben | Hiszterézis, előfeszítési/gyártási szórás, erősebb olajviszkozitás- ($\eta_{\text{oil}}(T)$) drift, klikk-számlálás hibaveszélye |
| **Tolódugattyús szelep (*Multimatic DSSV Spool Valve*)** | Precíziósan megmunkált hengeres tolattyú-nyílások szabályozzák a $\Delta P(Q)$ görbét | Rendkívül determinisztikus és ismételhető ($\pm 2\%$ Specfinder pontosság), minimális hiszterézis, vizuális C0–C11/R0–R11 skála, integrált roll *anti-tension* | Magas költség ($\sim 6570\text{ EUR}$/szett), a szelepcsalád (pl. VC01 heave / VC03 roll) gyártáskor fixált |

*5.1. táblázat: Lemezrugós (*shim stack*) és tolattyús (*DSSV spool valve*) csillapító-architektúrák összehasonlítása (Peixoto, 2026, Ch. 4.7.4; Ventura Lecha, 2025, Ch. 6.2.3 & 8.1.1 alapján).*

---

## 5.2 Tranziens terhelésátadás ($\text{LLTD}(t)$), szlalom erőcsúcsok és fékezési bólintás-túllövés

### 5.2.1 A tranziens $\text{LLTD}(t)$ független hangolása és az elöl–hátul roll-csillapítás elosztása

Állandósult kanyarodásban ($\dot{\varphi} = 0$) a csillapítók nem adnak erőt, a $\text{LLTD}$-t kizárólag a roll-merevségek és a Roll Centerek határozzák meg. **Tranziens kanyarbejáraton és -kijáraton** azonban, amikor a dőlésszög épül vagy csökken ($\dot{\varphi} \neq 0$), a roll-csillapítók pillanatnyi nyomatéka dominál (amikor a rugók még alig nyomódtak össze; Ventura Lecha, 2025, Fig. 85, p. 89)!

Peixoto (2026, Ch. 4.7.5, Fig. 4.4, pp. 80–82) 7-DOF szimulációja egzaktul kimutatta, hogy állandó össz-rollcsillapítás ($c_{\varphi,F} + c_{\varphi,R} = \text{const}$) mellett az elöl/hátul elosztás megváltoztatása **egyetlen sajátfrekvenciát és csillapítási tényezőt sem módosít**, miközben a tranziens első $\text{LLTD}(t)$ csúcseltérését lineárisan tolja el:
- **Érzékenység:** **$\sim 0.70$ százalékpont $\text{LLTD}$-eltolódás** minden 1 százalékpont első roll-csillapítási hányadváltozásra ($30\%$ első roll-csillapításnál a tranziens első $\text{LLTD}$ $35.9\%$-ra esik a $50\%$-os állandósult értékről — $-14.1$ százalékpontos eltérés $\sim 0.2\text{ s}$ lecsengéssel; $70\%$ első elosztásnál pontosan $+14.1$ pont!).

### 5.2.2 Kanyarbejárat vs. kanyarkijárat független hangolása és a szlalom erőcsúcsok

Mivel az *anti-tension* vagy integrált roll-damper nyomó ága *kizárólag* kanyarbejáraton, a húzó ága pedig *kizárólag* kanyarkijáraton dolgozik, két független hangolási szabály adódik (Ventura Lecha, 2025, Ch. 8.2.2, Table 23, pp. 87–89):
1. **Nyomó (*Compression*) állítás:** Egy tengely roll-nyomó csillapításának növelése felgyorsítja az oldalirányú terhelésátadás felépülését azon a tengelyen $\to$ csökkenti annak tapadását **kanyarbejáraton** (pl. keményebb hátsó compression $\to$ élesebb bekormányzás!).
2. **Húzó (*Rebound*) állítás:** Egy tengely roll-húzó csillapításának növelése felgyorsítja a terhelésátadás leépülését $\to$ növeli annak tapadását **kanyarkijáraton** (pl. keményebb első rebound $\to$ kisebb kijárati alulkormányozottság).

**A szlalom erőcsúcs (*slalom force spike*) csapdája:** Ventura Lecha (2025, Fig. 83–84, pp. 88–89) megfigyelte, hogy ha mindkét tengelyen erősen aszimmetrikus beállítást használunk (pl. induló **C3 R8** elöl és hátul), akkor a gyors bal–jobb szlalom-átmenet pillanatában a csillapító azonnal húzásról (R8) nyomásra (C3) vált, ami **éles erőcsúcsokat és oszcilláló $\text{LLTD}(t)$-t** okoz, ráadásul negatív meredekségű $\text{LLTD}$-t (bejárati alulkormányozottság + kijárati túlkormányozottság) eredményez! Az optimált, tengelyenként szimmetrikus, de elöl–hátul eltérő beállítás (**Elöl C3 R3, Hátul C8 R8** — VC03 szeleppel) teljesen eltünteti a szlalom erőcsúcsot, és az FS pályára ideális, bejáraton agilis, kijáraton stabil $\text{LLTD}(t)$ görbét ad.

### 5.2.3 Fékezési bólintás-túllövés (*Braking Pitch Overshoot*) szabályozása

A heave-csillapítók fékezési bólintás-lépcsőre ($600\text{ Nm}$ pitch-lépcső, VC01 szelep) adott válaszának optimalizálása (Ventura Lecha, 2025, Ch. 8.3.2, Table 24, pp. 92–95: induló C5 R10 $\to$ optimált **Elöl C7 R9, Hátul C7 R10**) rávilágít a két fékező tengely finom aszimmetriájára:
- Mind az **első heave nyomó**, mind a **hátsó heave húzó** csillapítás növelése csökkenti a bólintási és hosszirányú terhelésátadási túllövést.
- **Fizikai különbség:** az első *compression* növelése az **első tengely terhelés-felépülését gyorsítja**, míg a hátsó *rebound* növelése a **hátsó tengely gyorsabb tehermentesülését** okozza (túlzásba vive hátsó kerékblokkolást idézhet elő féktávon!). Kigyorsításkor ugyanez fordítva érvényesül (első rebound vs. hátsó compression).

![V3-5.1. ábra](../figures/fig_v3_5_1.png)

**V3-5.1. ábra:** Tranziens terhelésátadás és bólintás-csillapítás (Peixoto, 2026; Ventura Lecha, 2025 alapján): (a) tranziens első $\text{LLTD}(t)$ három roll-damper elosztásra (30/70, 50/50, 70/30) és a C3 R8 aszimmetrikus szlalom erőcsúcs vs. szimmetrikus C3 R3 / C8 R8; (b) fékezési bólintási válasz $\theta(t)$ $600\text{ Nm}$ lépcsőre induló és optimált szelepeléssel.

---

## 5.3 Hidraulikus ~10 Hz-es rugózatlan warp-rezonancia és rotációs warp-csillapítás

A 4-módusú hidraulikus összekapcsolás (Carlomagno, 2020) legnagyobb ígérete a zéró warp-merevség ($K_{\text{warp}} \approx 0$). Carlomagno (2020, Ch. 4.3 & 4.4, pp. 97, 105) szinuszos egyoldali úthullám-tesztje ($15\text{ mm}$ amplitúdó, $2L$ hullámhossz, $1554\text{ kg}$-os `SportCar`) és jobb oldali bukkanótesztje azonban kritikus dinamikai mellékhatást tárt fel:
- Bár a $+70\%$-kal nagyobb roll-merevségű HIS-autó drámaian csökkenti a diagonális warp-erőket ($F_{\text{warp}} = (F_{z,FL}+F_{z,RR}) - (F_{z,FR}+F_{z,RL})$), a karosszéria-gyorsulást és a dőlésszöget, a kerék-elmozdulásokban és a gumiabroncs normálerejében erős, csillapítatlan oszcillációk jelennek meg **$\sim 10\text{ Hz}$-en** — pontosan a rugózatlan tömeg warp-módusú sajátfrekvenciáján ($f_{\text{warp,hop}} = \frac{1}{2\pi}\sqrt{K_{\text{tire}}/m_{NSM}}$)!
- **Skálázás Formula Studentre ($\sim 250\text{ kg}$):** Mivel FS autón $K_{\text{tire}} \approx 125\text{ N/mm}$ és $m_{NSM} \approx 10\text{–}14\text{ kg}$, ugyanez a csillapítatlan hidraulikus warp-rezonancia **$f_{\text{warp,hop}} \approx 15\text{–}18\text{ Hz}$-re** tolódik fel!
- **Fizikai ok:** Ha a warp-módusban az olaj ellenállás nélkül áramlik és a központi emelőkar szabadon elfordul, a warp-módus csillapítási tényezője közel nulla ($\zeta_{\text{warp,hop}} \to 0$).
- **Mérnöki megoldás:**
  1. **Rotációs warp-csillapító (*Rotary Warp Damper* — AMZ ETH Zürich FS megoldás; Carlomagno, 2020, Ch. 1.2.3, p. 20):** A központi úszó emelőkar forgáspontjára szerelt kis, kompakt rotációs hidraulikus/viszkózus csillapító (rugó nélkül!). Statikusan és lassú úthullámon megőrzi a $K_{\text{warp}} = 0$ szabadságot, ám a $10\text{–}18\text{ Hz}$-es nagyfrekvenciás kerék-ugrálási oszcillációt hatékonyan elfojtja ($\zeta_{\text{warp,hop}} \approx 0.25\text{–}0.35$).
  2. **Alternatíva:** Kis sarki mikro-csillapítók vagy a kompenzációs ágakban kalibrált fojtószelepek (Carlomagno, 2020, p. 97) — ezek azonban részben visszacsatolják a nagysebességű warp-erőket.

![V3-5.2. ábra](../figures/fig_v3_5_2.png)

**V3-5.2. ábra:** Hidraulikus warp-rezonancia és rotációs warp-csillapítás: (a) normalizált warp kerékterhelés-átviteli függvény $|G_{F_z,\text{warp}}(f)|$ csillapítatlan HIS (~10 Hz sportautó / ~17.5 Hz FS) és rotációs warp-damper ($\zeta_{\text{warp}} = 0.30$) esetén; (b) egykerekes kerékvető-ütés utáni $F_z(t)$ lecsengés.

---

## 5.4 Fejezet-összefoglaló

1. Nem-arányos 7-DOF rendszerekben a modális projekció $3\text{–}15\%$ hibát okoz; az egzakt komplex sajátérték-követés, nemlineáris csillapítóknál pedig a **sebesség-transzformációs + lookup-táblás** modellezés (rollnál $\operatorname{sgn}(\varphi)$ előjel-inverzióval) ad fizikailag pontos eredményt.
2. A központi heave-csillapító **megduplázott erőigénye** ($c_{\text{el},h} = \frac{1}{2} c_h MR_h^2$) eltérő szelepelést kényszerít ki a heave- és roll-útra; a **DSSV tolattyús szelepek** kisebb hiszterézist és $\pm 2\%$ ismételhetőséget nyújtanak a lemezrugós *shim-stack*-kel szemben.
3. A szétválasztott roll-csillapítás $0.70\% / 1\%$ érzékenységgel, a sajátfrekvenciák megváltoztatása nélkül szabályozza a tranziens $\text{LLTD}(t)$-t; a túl nagy nyomó/húzó aszimmetria szlalom erőcsúcsot kelt, míg az elöl/hátul eltérő, de tengelyenként kiegyensúlyozott beállítás (pl. C3 R3 / C8 R8) független kanyarbejárati/kijárati hangolást ad.
4. A warp-szabad HIS rendszerekben kialakuló **~10 Hz-es (FS skálán ~15–18 Hz-es) rugózatlan warp-rezonanciát** a központi emelőkarra szerelt **rotációs warp-csillapító** (AMZ-megoldás) fojtja el a $K_{\text{warp}} = 0$ szabadság megőrzése mellett.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 1.2.3, 3.3.2, 4.3–4.4, App. A.3).
- **Dixon, J. C. (1996).** *Tires, Suspension and Handling* (2nd ed.). SAE International (Ch. 4.11–4.13).
- **Guiggiani, M. (2014).** *The Science of Vehicle Dynamics.* Springer (Ch. 8.6–8.8).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 4.7.1–4.7.5).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 6.2.3, Ch. 8.1–8.3).
