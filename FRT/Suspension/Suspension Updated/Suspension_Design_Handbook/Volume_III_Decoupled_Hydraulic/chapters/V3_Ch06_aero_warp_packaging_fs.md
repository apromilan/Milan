# 6. fejezet: Aerodinamikai platformkontroll, warp–gumiabroncs kölcsönhatás és FS csomagolási realitások
*(Aerodynamic Platform Control, Warp-Tire Interaction and FS Packaging Realities)*

> **Kereszthivatkozások és folytonosság:** Az aerodinamikai leszorítóerő és hasmagasság-érzékenység alapjait az **I. kötet 4.1–4.2. alfejezete**, a pályaspecifikus célfüggvények és merevség-optimalizálás alapjait a **II. kötet 1.3. és 6.2. alfejezete**, míg a szétválasztott és hidraulikus futóművek kinematikai, modális, folyadékmechanikai és csillapítási elméletét a **III. kötet 1–5. fejezete** tárgyalta. Jelen fejezet az **I. rész (Elmélet)** zárófejezeteként összekapcsolja az elméleti modális szabadságot a valós Formula Student alkalmazás három döntő határterületével: (1) az **aerodinamikai platformkontroll** elmozdulás- és dőléskereteivel, (2) a **warp-erő elimináció és a keresztirányú terhelésátadás ($\text{CLT}$)** gumiabroncs-kölcsönhatásával, valamint (3) a **monocoque-csomagolási, kilátási, tömeg- és üzemeltetési realitásokkal**.
>
> **Jelölés- és konvenció-normalizálás:** Minden forrásegyenletet az egységes ISO 8855 rendszerbe ($+X$ előre, $+Y$ balra, $+Z$ felfelé, $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$) transzformáltunk:
> - **Peixoto (2026)** eredetileg $X$ = oldalirány, $Y$ = hosszirány, $RR/WR$ merevség-jelöléseket, $\eta_F$ aerodinamikai egyensúlyt és negatív $C_l < 0$ leszorítóerő-tényezőt használ; ezeket $K_r, K_w$, $\text{CoP}$ (%) és pozitív $C_L A > 0$ alakban egységesítettük.
> - **Ventura Lecha (2025)** inverz áttételt ($MR_{\text{VL}} = \Delta x_{\text{elem}} / \Delta z_{\text{kerék}} = 1/MR$) és $\text{AD}$ jelölést alkalmaz az aerodinamikai elosztásra; jelen szövegben minden előfeszítési képletet a mi $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$ definíciónkra írtunk át, az aerodinamikai elosztást pedig $\text{CoP}$-vel jelöljük az Anti-Dive ($\text{AD}$) ütközésének elkerülése érdekében.
> - **Járműosztály-skálázás:** Carlomagno (2020) kerékvetős és köridő-szimulációs eredményei az **$1554.2\text{ kg}$-os** közúti sportautó-referenciára (`SportCar`, $L = 2740\text{ mm}$, $T \approx 1680\text{ mm}$) vonatkoznak; minden esetben explicit megadjuk a **$\sim 250\text{ kg}$-os Formula Student** prototípusra történő skálázást.

---

## 6.1 Aerodinamikai platformkontroll és elmozdulás-keretek

### 6.1.1 Aerodinamikai elmozdulás-keretek ($\delta_{\text{clr}}, \delta_{\text{aero}}$), fékezési $\text{CoP}$-vándorlás és a Skidpad roll-aerotérkép platója

Nagy leszorítóerejű, talajhatásos (*ground-effect*) versenyautóknál — a Formula 1-től a modern, teljes aerocsomaggal szerelt Formula Student prototípusokig — a hagyományos, cél-sajátfrekvenciából ($f_r$) kiinduló rugóméretezés már nem elegendő: egy látszólag kedvező sajátfrekvencia önmagában nem garantálja, hogy az első szárny és a padlólemez diffúzor-belépője az aerodinamikai működési ablakon belül marad, illetve nem ér le az aszfaltra (Katz, 1995; Newey, 2017; Peixoto, 2026, Ch. 4.1, p. 59).

Az **aerodinamika-vezérelt méretezési filozófia** két, egymástól élesen elválasztott függőleges elmozdulás-keretre épül (Peixoto, 2026, Ch. 4.1.1, Eq. 4.1, pp. 59–60):

1. **Hasmagasság-tartalék (*Clearance Displacement Limit*, $\delta_{\text{clr}}$):** a statikus hasmagasságból ($h_{\text{ride},0}$) levonva a kerékvetők, úthibák és dinamikus túllövés biztonsági tartalékát ($\Delta h_{\text{margin}}$):
   $$\delta_{\text{clr}} = h_{\text{ride},0} - \Delta h_{\text{margin}} \tag{V3-6.1}$$
   Peixoto (2026, p. 59–60) FS-referenciáján $h_{\text{ride},0} = 37.5\text{ mm}$ és $\Delta h_{\text{margin}} = 7.5\text{ mm} \implies \delta_{\text{clr}} = 30.0\text{ mm}$. Ez abszolút geometriai korlát, amely ellen az egyenes végi csúcsfékezést ellenőrizzük.
2. **Aerodinamikai süllyedési keret (*Aerodynamic Displacement Budget*, $\delta_{\text{aero}}$):** ha a teljes $\delta_{\text{clr}}$ keretet felemésztené a stacionárius aerodinamikai leszorítóerő, nem maradna rugóút-tartalék fékezésre, kerékvetőre és a dőlés szuperpozíciójára. Ezért a keret felét allokáljuk az állandósult aero-terhelésre:
   $$\delta_{\text{aero}} = \frac{1}{2}\,\delta_{\text{clr}} = 15.0\text{ mm} \tag{V3-6.2}$$

Az adott $v$ sebességhez tartozó teljes aerodinamikai leszorítóerő $F_{z,\text{aero}} = \frac{1}{2}\rho v^2 C_L A$, amely az első és hátsó tengely között az aerodinamikai nyomásközéppont ($\text{CoP}$) szerint oszlik meg:

$$F_{z,\text{aero},F} = \text{CoP} \cdot F_{z,\text{aero}}, \qquad F_{z,\text{aero},R} = (1 - \text{CoP})\,F_{z,\text{aero}} \tag{V3-6.3}$$

*(Megjegyzés: Ventura Lecha, 2025, Ch. 2.3.3, Eq. 7–8, pp. 26–27 rámutat, hogy a $(x_{\text{CoP}}, z_{\text{CoP}})$ ponton átmenő, $C_L / C_D$ meredekségű hatásvonalat a talajra vetítve kapott $\text{CoP}_0 = 1 - x_{\text{CoP},0}/L$ százalékos arány sebességtől független marad, ami jelentősen leegyszerűsíti a merevség-optimalizálást.)*

Az elvárt tengelyszintű *ride rate* ($K_r$) és — a véges $K_{\text{tire}}$ soros kompenzálásával — a kerékmerevség ($K_w$) közvetlenül az aerodinamikai keretből adódik (Peixoto, 2026, Eq. 4.4–4.5, p. 62):

$$K_{r,F} = \frac{F_{z,\text{aero},F}^{\text{nom}}}{2\,\delta_{\text{aero}}}, \qquad K_{r,R} = \frac{F_{z,\text{aero},R}^{\text{nom}}}{2\,\delta_{\text{aero}}}, \qquad K_w = \frac{K_r\,K_{\text{tire}}}{K_{\text{tire}} - K_r} \tag{V3-6.4}$$

Peixoto (2026, Table 4.1–4.2, p. 61) $v = 100\text{ km/h}$-s referenciapontján ($C_L A^{\text{nom}} = 3.67\text{ m}^2$, $\text{CoP}^{\text{nom}} = 46.3\%$, $F_{z,\text{aero}}^{\text{nom}} = 1737.9\text{ N}$, $K_{\text{tire}} = 125.3\text{ N/mm}$) ebből $K_{r,F} = 26.8\text{ N/mm}$, $K_{r,R} = 31.1\text{ N/mm}$, illetve $K_{w,F} = 34.1\text{ N/mm}$ és $K_{w,R} = 41.4\text{ N/mm}$ adódik (a rugózási sajátfrekvencia nem bemenet, hanem utólagos eredmény: $f_r \approx 3.57\text{ Hz}$).

#### Fékezési bólintás okozta $\text{CoP}$-vándorlás és az Anti-Dive érzékenysége

A statikus és az egyenes végi fékezési állapot közötti különbség drámai a talajhatás miatt. Peixoto (2026, App. B.1, Table B.1, pp. 171–172) $5\times 5$-ös egyenes vonalú CFD-aerotérképe igazolja, hogy az első hasmagasság csökkenésével nemcsak a teljes leszorítóerő nő meg ($|C_L|: 3.34 \to 3.72$, növekvő rake mellett akár $3.91$-ig), hanem **az aerodinamikai nyomásközéppont meredeken előrevándorol**: $\text{CoP}: 45.3\% \to \mathbf{57.7\%}$ (nagy rake-nél $64.4\%$-ig)! Emiatt $100\text{ km/h}$-s csúcsfékezés kezdetén ($a_{x,b} = 1.8g$) az első tengelyre ható leszorítóerő $804.8\text{ N}$-ról **$1116.9\text{ N}$-ra** ugrik, így minden esetben az **első tengely** válik a kritikus hasmagasság-korláttá.

Mivel $K_{r,F}$-et már rögzítette a $\delta_{\text{aero}}$ feltétel, a geometriai **Anti-Dive ($\text{AD}$)** nem szabad paraméter többé, hanem a $\delta_{\text{clr}}$ betartásából zárt alakban adódik (Peixoto, 2026, Eq. 4.13, p. 64):

$$\text{AD}_{\text{req}} = 1 - \frac{2\,\delta_{\text{clr}}\,K_{r,F} - F_{z,\text{aero},F}^{\text{br}}}{\Delta F_{z,x,b}}, \qquad \Delta F_{z,x,b} = \frac{m_{SM}\,a_{x,b}\,h_{SM}}{L} \tag{V3-6.5}$$

A fenti paraméterekkel ($\Delta F_{z,x,b} = 775.6\text{ N}$) $\text{AD}_{\text{req}} = \mathbf{36.4\%}$. A képlet deriváltjai azonban súlyos tervezési érzékenységre figyelmeztetnek (Peixoto, 2026, Table 4.3, p. 64–65):
- $\partial \text{AD}_{\text{req}} / \partial \delta_{\text{clr}} = -2 K_{r,F} / \Delta F_{z,x,b} \approx \mathbf{-6.9\text{ százalékpont/mm}}$ (egyetlen milliméter hasmagasság-tartalék elvesztése közel 7% AD-többletet követel);
- $\partial \text{AD}_{\text{req}} / \partial F_{z,\text{aero},F}^{\text{br}}$: **$+1.4\text{ százalékpont}$ minden $+1\%$ leszorítóerő-eltérésre** — azaz egy mindössze $\pm 5\%$-os CFD-bizonytalanság $\pm 7$ százalékponttal tolja el az elvárt Anti-Dive értéket ($29.3\%\text{–}43.6\%$)!
- **Kinematikai buktató:** Ventura Lecha (2025, Ch. 2.2.8 & 4.1, Fig. 15–16, pp. 23, 43) a CAT16x vizsgálatával kimutatta, hogy ha a csomagolási kényszerek miatt az alsó lengőkar vázbekötései túl távol kerülnek egymástól, a bólintás (berugózás) során az **Anti-Dive meredeken visszaesik**, ami közvetlenül az első szárny leéréséhez vezet kemény féktávon.

A hátsó tengelyen eközben nem a berugózás, hanem a **kirugózási (rugó-elemelkedési) korlát** a mértékadó: alacsony sebességű, aero nélküli $1.8g$-s fékezéskor legalább $5\text{ mm}$ ($10\%$ löket) maradék heave-rugó összenyomódást előírva $\text{AL}_{\min} = 4.6\%$ adódik, míg $\text{AS}_{\min} = 0\%$ (Peixoto, 2026, Eq. 4.16–4.17, pp. 65–66).

#### A Skidpad roll-aerotérkép platója (*Roll Aeromap Plateau*) és a soros gumiabroncs-csapda

A dőlésgradiens ($d\varphi / d n_y$) célértékét nem önkényesen, hanem a **Skidpad roll-aerotérkép** ($\Delta C_L A(\varphi)$) alakjából célszerű levezetni. Peixoto (2026, Ch. 4.5.2, Table 4.5 & App. B.2, Table B.2, pp. 67–68, 173–174) $R = 9.125\text{ m}$ sugarú, $v = 11.61\text{ m/s}$ ($a_y = 1.51g$) Skidpad CFD-sorozata karakterisztikus, nem-monoton lefutást mutat:

| Dőlésszög $\varphi$ [$^\circ$] | $0.0$ | $0.5$ | $1.0$ | $1.5$ | $2.0$ | $2.5$ |
|---|---:|---:|---:|---:|---:|---:|
| Relatív leszorítóerő-változás $\Delta C_L A$ [%] | $0.0$ | $+1.5$ | $-7.1$ | **$-7.7$** | $-11.1$ | $-10.4$ |
| Aerodinamikai egyensúly $\text{CoP}$ [%] | $57.4$ | $58.6$ | $54.6$ | **$53.9$** | $54.2$ | $54.4$ |

Látható, hogy $0.5^\circ$ és $1.0^\circ$ között meredek ($8.6$ százalékpontos) esés következik be, **$1.0^\circ$ és $1.5^\circ$ között azonban lapos aerodinamikai plató** alakul ki (mindössze $0.6$ százalékpont további veszteség), amelyet $1.5^\circ$ felett újabb meredek romlás követ ($-11.1\%$ $2.0^\circ$-nál). Mérnökileg értelmetlen a célértéket a plató belsejére szorítani: a felső perem ($\varphi_{\max} = 1.5^\circ$ a $n_y = 1.6g$ tervezési oldalgyorsuláson) rögzíti a cél-dőlésgradienst:

$$\frac{d\varphi}{d n_y} = \frac{\varphi_{\max}}{n_y} = \frac{1.5^\circ}{1.6g} = 0.94^\circ/g \quad \Longrightarrow \quad K_{\varphi,\text{total}} = M_\varphi \left(1 + \frac{1}{d\varphi/d n_y}\right) = 489.6\text{ Nm/}^\circ \tag{V3-6.6}$$

ahol $M_\varphi = m_{SM} g \Delta h_{\text{roll}} = 451.6\text{ Nm/}g$, az „$+1$” tag pedig a rugózott tömeg oldalirányú súlypont-eltolódásából származó destabilizáló billentőnyomatékot ($M_\varphi \varphi$) veszi figyelembe (Peixoto, 2026, Eq. 4.22–4.24, p. 68).

**A soros gumiabroncs-merevség csapdája (*Diminishing Returns*):** Ha megkíséreljük a dőlésgradienst $0.94^\circ/g$-ról $0.60^\circ/g$-ra szigorítani (Peixoto, 2026, Table 4.9, p. 71), mindössze **$1.3$ százalékpont** leszorítóerőt nyerünk vissza, miközben a mechanikai roll-rugómerevséget **$+73\%$-kal** ($289.9 \to 501.4\text{ Nm/}^\circ$/tengely) kell megnövelni! $0.50^\circ/g$-nál már **$+121\%$** merevségnövelés kell $4.0$ százalékpontért, mert a tengelyenkénti $K_{\varphi,\text{tire}} = \frac{1}{2} K_{\text{tire}} T^2 = 1575\text{ Nm/}^\circ$ soros abroncsmerevség miatt a mechanikai merevség „túlélési hányada” (*series yield*) $84\%$-ról **$71\%$-ra** (és $0.40^\circ/g$-nál $64\%$-ra) zuhan — a többlet rugómerevség növekvő részét a gumiabroncs nyeli el, miközben az elérhető $\zeta_\varphi$ roll-csillapítás is romlik.

### 6.1.2 Független heave/pitch és roll platformkontroll előnye nagy $C_L A$-jú FS autón

A hagyományos 4-sarkos + ARB elrendezés és a szétválasztott architektúra platformkontroll-képessége közötti lényegi különbséget az állítási érzékenységi mátrix (Peixoto, 2026, Ch. 8.2.3, Table 8.4, p. 156) mutatja meg a legtisztábban:

| Architektúra | $+10\%$ változtatás a(z) … elemen | Dőlésgradiens ($d\varphi/d n_y$) változása | Rugózási frekvencia ($f_r$) változása | Roll csillapítási tényező ($\zeta_\varphi$) mellékhatása |
|---|---|---|---|---|
| **4-sarkos + ARB** *(FSFEUP03, 29% ARB-hányad)* | Sarokrugók ($K_s$) | $-6.6\%$ | $+4.9\%$ | Változik ($\propto 1/\sqrt{K_\varphi}$) |
| **4-sarkos + ARB** *(FSFEUP03)* | Stabilizátor ($K_{\text{ARB}}$) | $-2.8\%$ | $0\%$ | **Romlik!** (ARB nem ad csillapítást; $\zeta_\varphi / \zeta_h = 0.843$) |
| **Szétválasztott (*Decoupled*)** | Heave elem ($K_h$) | **$0\%$** | $+4.9\%$ | **$0\%$** (teljesen független) |
| **Szétválasztott (*Decoupled*)** | Roll elem ($K_r$) | **$-9.1\%$** *(3× hatásfok!)* | **$0\%$** | **Függetlenül állítható** (saját roll-damper) |

Nagy $C_L A$-jú Formula Student autón ($C_L A \ge 3.0\text{–}4.0\text{ m}^2$) a szétválasztott rendszer két strukturális előnyt biztosít a platformkontrollban:
1. **Hasmagasság-stabilitás túlmerevített roll nélkül:** a heave-út önállóan tartja $\delta_{\text{aero}}$-t és fékezési $\delta_{\text{clr}}$-t anélkül, hogy a 4-sarkos $K_\varphi \ge \frac{1}{4} K_h T^2$ korlát miatt túlzottan megkeményítené a dőlést vagy lerontaná a $\zeta_\varphi$ csillapítást.
2. **Háromszoros roll-hangolási autoritás mellékhatás nélkül:** mivel a roll-elem a teljes $K_\varphi$-t hordozza (nem csupán az ARB $29\%$-os hányadát), $+10\%$ merevségváltozás $-9.1\%$-os dőlésgradiens-csökkenést ad, miközben a heave- és pitch-platform ($h_{\text{ride},F}, h_{\text{ride},R}, \text{CoP}$) változatlan marad.

---

## 6.2 Warp-erő elimináció és keresztirányú terhelésátadás (*Cross Load Transfer — CLT*)

### 6.2.1 Warp-erő elimináció vs. kerékvetős / dőlt kanyar közbeni alulkormányozottsági eltolódás

Az 1. fejezetben láttuk, hogy a **warp (csavarodási) módus** ($q_w = \frac{1}{2}(z_{FL} - z_{FR} - z_{RL} + z_{RR})$) tökéletesen sík pályán zéró; kizárólag útegyenetlenségek, kerékvetők (*kerbs*), illetve dőlt (*banked*) kanyarok és emelkedő/lejtő átmenetek gerjesztik (Carlomagno, 2020, Ch. 1.1, pp. 10–11). A négy kerék normálerejéből számított átlós **warp-erő**:

$$F_{\text{warp}} = (F_{z,FL} + F_{z,RR}) - (F_{z,FR} + F_{z,RL}) = 2\,K_{\text{warp,eff}}\,q_w \tag{V3-6.7}$$

Hagyományos 4-sarkos és első–hátsó összekapcsolás nélküli 2-módusú szétválasztott futóműveknél $K_{\text{warp,eff}}$ a roll-merevségek és a váz torziós merevsége ($K_{\text{ch}}$) soros eredőjéhez kötött. Kerékvetőre hajtva a nagy $K_{\text{warp,eff}}$ hatalmas átlós kerékterhelés-ingadozást kelt, amely a gumiabroncs degresszív terhelésérzékenysége miatt rontja az össztapadást (vagy akár el is emeli az átlós kereket).

**A lágy warp-módus váratlan mellékhatása — a kerékvetős/dőlt kanyar közbeni alulkormányozottsági eltolódás (*Kerbed/Banked Mid-Corner Understeer Shift*):**
Carlomagno (2020, Ch. 4.4–4.5 & Ch. 5, pp. 105–122) Simscape–VI-CarRealTime ko-szimulációval vizsgálta egy $1554.2\text{ kg}$-os sportautó (`SportCar`) hagyományos és $+70\%$ roll-merevségű, $K_{\text{warp}} \approx 0$ hidraulikus (HIS) változatát:
1. **Egykerekes kerékvető-teszt** ($4\text{ cm}$ magas, $75\text{ cm}$ széles akadály $65\text{ km/h}$-nál; Carlomagno, 2020, Ch. 4.4, pp. 105–112): a központi úszó emelőkar szabad elfordulása elnyelte az ütést, a roll-rugó gyakorlatilag nem deformálódott, és a kerék-rugóerő csúcsok jelentősen csökkentek (miközben a hidraulikus vezetékekben $283\text{ bar}$ első és $368\text{ bar}$ hátsó nyomáscsúcs, valamint $\sim 10\text{ Hz}$-es rugózatlan oszcilláció lépett fel).
2. **Köridő-szimuláció valós 3D pályán** (`Vi-Track`, Catalunya magasságprofil, $2.5^\circ$-os kanyardőlés, $1\text{ m}$ széles, $15\%$-os háromszög-kerékvetők; Carlomagno, 2020, Ch. 4.5, Table 5.1, Fig. 4.66–4.73, pp. 112–120): a lágy warp-módusú HIS jármű meglepő módon **$0.19\text{ s}$-mal lassabb lett** ($58.02\text{ s}$ vs. $57.83\text{ s}$, $+0.33\%$)!
   - **Fizikai magyarázat:** A hosszú, dőlt és kerékvetős 3. és 5. kanyarban a zéró warp-merevségű hidraulikus kör aktívan **kiegyenlítette a négy sarok normálerejét**, ami a nem sík útfelületen a hagyományos autóhoz képest **megnövelte az első tengelyre jutó dinamikus terheléseloszlást / effektív első $\text{LLTD}$-t**. Ennek következtében a jármű alulkormányozottsági szöge ($\delta_{\text{US}} = \delta - \beta_{\text{ss}}$, illetve $\alpha_F - \alpha_R$) markánsan megnőtt, a kanyarcsúcsi oldalgyorsulás ($g\text{–}g$ diagram) visszaesett — jóllehet az oldalkúszási stabilitás ($\beta$) mindvégig jobb maradt.

**Skálázás Formula Studentre ($\sim 250\text{ kg}$):** FS pályákon (Autocross, Endurance) a kanyarok ritkán dőltek ($<1^\circ$), de a belső kerékvetők és aszfalt-egyenetlenségek valósak. Ha egy csapat 4-módusú, $K_{\text{warp}} \approx 0$ HIS-t alkalmaz, **nem hagyhatja változatlanul a sík pályára hangolt első–hátsó roll-elosztást**: a központi emelőkar $b_L / (a_L + b_L)$ áttételét enyhén hátsó irányba (kisebb alap első $\text{LLTD}$-re) kell hangolni, és a 5.3. alfejezetben tárgyalt **rotációs warp-csillapítóval** meg kell fogni a $15\text{–}18\text{ Hz}$-es kerék-ugrálási rezgést.

### 6.2.2 Keresztirányú terhelésátadás (*Cross Load Transfer — CLT*) elmélete és kormányszög-érzékenysége

A kerekek bekormányzásakor a királycsapszeg-dőlés ($\text{KPI} = \sigma$) és az utánfutás ($\text{Caster} = \tau$) miatt az abroncsok felfekvési pontja a vázhoz képest függőlegesen elmozdul: tipikus FS geometrián a **belső első kerék a talaj felé nyomódik** (berugózik), míg a **külső első kerék elemelkedik** (kirugózik; Ventura Lecha, 2025, Ch. 2.3.2, pp. 25–26). Mivel a talaj merev, ez a kormányzás indukálta $\Delta z_{\text{steer},F}(\delta)$ magasságkülönbség **tisztán warp-gerjesztésként** jelenik meg a járműben, amely átlós kerékterhelés-eltolódást — **keresztirányú terhelésátadást (*Cross Load Transfer — CLT*)** — kelt:

$$\text{CLT}(\delta) = (F_{z,FL} + F_{z,RR}) - (F_{z,FR} + F_{z,RL}) = 2\,\Delta F_{z,\text{CLT}}(\delta) \tag{V3-6.8}$$

Lineáris közelítésben, az első tengely, a hátsó tengely és a váz torziós merevsége ($K_{\text{ch}}$) soros eredőjét alkotó effektív warp-merevséggel:

$$\frac{1}{K_{\text{warp,eff}}} = \frac{1}{K_{\varphi,F,\text{ax}}} + \frac{1}{K_{\varphi,R,\text{ax}}} + \frac{1}{K_{\text{ch}}}, \qquad \Delta F_{z,\text{CLT}}(\delta) \approx \frac{2\,K_{\text{warp,eff}}}{T_F\,T_R}\,\Delta z_{\text{steer},F}(\delta) \tag{V3-6.9}$$

A képlet rávilágít a futómű-architektúrák közötti alapvető különbségre:
- **4-sarkos és 2-módusú (tengelyenként szétválasztott) FS futóműnél** $K_{\text{warp,eff}}$ nagy (mert nincs első–hátsó hidraulikus összekapcsolás). Ventura Lecha (2025, Fig. 19–21, pp. 25–26) négy kerékmérlegen végzett műhelyméréssel igazolta a CAT16x prototípuson, hogy $75^\circ$-os kormányszögnél a kormányzás okozta $\text{CLT}$ a $2g$-s kanyarodás ($\Delta F_{z,\text{total}} \approx 1400\text{ N}$) mellett a névleges **$48.0\%$-os első $\text{LLTD}$-t $46.5\%$-ra csökkenti** ($-1.5$ százalékpont!), ami szűk Formula Student hajtűkanyarokban érzékelhető túlkormányozottsági eltolódást okoz — és ezt a klasszikus, kormányszöget elhanyagoló Milliken-féle $\text{LLTD}$-képlet egyáltalán nem mutatja ki!
- **4-módusú, warp-szabad HIS rendszernél** $K_{\text{warp,eff}} \to 0 \implies \text{CLT}(\delta) \to 0$: a királycsapszeg-geometria által keltett függőleges kerékelmozdulást az első és hátsó hengerek közötti szabad olajáramlás feszültségmentesen kiegyenlíti, így a $\text{LLTD}$ független marad a kormányszögtől.

![V3-6.1. ábra](../figures/fig_v3_6_1.png)

**V3-6.1. ábra:** Aerodinamikai roll-érzékenység és keresztterhelés (CLT): (a) Skidpad roll-aerotérkép platója ($\Delta(C_L A)$ a 1.0–1.5°-os zónában) és a soros gumiabroncs-túlélési hányad; (b) a keresztterhelés ($\text{CLT}$) okozta effektív első LLTD-eltolódás kormányszög függvényében 4-sarkos, 2-módusú decoupled és 4-módusú HIS esetén.

---

## 6.3 Formula Student csomagolási, tömeg- és üzemeltetési realitások

### 6.3.1 Monocoque függőleges csomagolás és a pilóta kilátási vonalai (*Driver Sightlines*)

A szétválasztott és hidraulikus futóművek egyik legkeményebb, elméleti modellekben gyakran láthatatlan korlátja a **térfogat- és kilátásigény**:

1. **Központi keresztirányú térfogatigény:** Míg egy 4-sarkos futómű a váz oldalfalai mentén, az orrkúp belső üregét szabadon hagyva csomagolható, addig egy mechanikus roll–heave szétválasztott elrendezésnél mind a heave, mind a roll elem **teljes szélességben átível a két oldali bellcrank között** — egyik elem sincs közvetlenül a vázhoz rögzítve, minden terhelést a kétoldali bellcrank-csapágyazás (Peixoto, 2026, Ch. 7.1.1, Fig. 7.1, pp. 138–139: $195\text{ mm}$ csapágytávolság, $-35$ és $+160\text{ mm}$ a heave-tengelytől) ad át a monocoque-nak. Ez a keresztirányú térfogat véglegesen elvész az első bulkhead feletti övezetben (Peixoto, 2026, Ch. 8.3.1, p. 157).
2. **Pilóta kilátási vonalak (*Driver Sightlines*):** A roll-csillapító és az *anti-tension* szerkezet ferde vagy egymás fölé rétegzett elhelyezése jelentős **függőleges magasságot** emészt fel az orr-részen, ami közvetlenül **kitakarhatja a pilóta előre-lefelé irányuló látóterét** (Ventura Lecha, 2025, Ch. 3.3.3, Fig. 34, pp. 39–40). Szűk, bójákkal kijelölt FS-pályákon a csökkentett közeli kilátás (és az FSG/FSAE láthatósági előírások) súlyos köridő- és gépátvételi kockázatot jelentenek.
3. **Pullrod vs. 4WD első hajtás konfliktusa:** A felső kilátási konfliktus elvileg feloldható **pullrod** (alsó) elrendezéssel, amely a váz alá viszi a modális elemeket — azonban négykerék-meghajtású (4WD) elektromos FS autókon az első agymotorok, inverterkábelek, kormánymű és pedálsor közelsége miatt az alsó tér is zsúfolt (Ventura Lecha, 2025, p. 40). Ennek tipikus következménye a rendkívül szűk dinamikus szerelési hézag: Peixoto (2026, Ch. 7.1.2, Fig. 7.3, pp. 140–141) teljes rugóút-ütközésvizsgálatán a legkisebb mért hézag mindössze **$2.5\text{ mm}$** volt (heave-elem és bal bellcrank teljes kirugózáskor) és **$3.0\text{ mm}$** (első felső lengőkar és motorház teljes berugózáskor).
4. **Aszimmetrikus CFD-költség és monocoque bekötés-geometria:** Az aszimmetrikus bellcrank-elrendezés megtöri az autó hossztengelyre vett szimmetriáját, ezért külső áramlástani szimulációknál **mindkét oldalt (teljes autót) hálózni kell** (Ventura Lecha, 2025, Ch. 3.3.1, p. 39). A lengőkar-bekötéseknél a monocoque falától mért kinyúlás $14\text{ mm}$-re csökkentése (a gömbcsukló mozgástere által szabott minimumig) $20\%$-kal csökkentette a bekötési tömeget ($-0.1\text{ kg}$), miközben drasztikusan növelte a merevséget (Ventura Lecha, 2025, Ch. 7.1.4, p. 76).

### 6.3.2 Tömegmérlegek, additív/CNC bellcrankok és segédrugók (*Helper Springs*)

#### Kvantitatív tömegmérleg: hol keletkezik valójában a többlettömeg?
Peixoto (2026, Ch. 7.1.3 & 8.3.1, Table 7.2 & 8.5, pp. 141, 156–157) CAD-alapú, teljes komponensszintű összevetése egy hagyományos 4-sarkos + Z/U-bar FS futóművel (FSFEUP03) megcáfol két elterjedt tévhitet:
- **Teljes összeállítás tömege:** **$5.37\text{ kg}$** ($2.75\text{ kg}$ elöl, $2.63\text{ kg}$ hátul) a hagyományos **$4.13\text{ kg}$** ($1.88\text{ kg}$ elöl, $2.25\text{ kg}$ hátul) ellenében $\implies$ **$+1.24\text{ kg}$ ($+30\%$)** többlet (mind rugózott tömeg!), amelynek közel háromnegyede ($+0.87\text{ kg}$) az első tengelyen jelenik meg (részben a merevebb aero-rugók miatt: $34.1$ vs. $23.7\text{ N/mm}$).
- **Alkatrészszám:** nem nő drámaian — mindkét autó 4 csillapítót, 4 rugót és 4 bellcrankot használ; a szétválasztott elhagyja az első Z-bart, a hátsó U-bart és a 4 droplinket, de bevezeti az *anti-tension* szerkezetet és a masszívabb bellcrank-hidat.
- **Kritikus tömegeloszlási tanulság:** a 4 bellcrank együtt mindössze **$0.96\text{ kg}$** ($256\text{ g}$ elöl, $224\text{ g}$ hátul — a teljes rendszer **kevesebb mint $18\%$-a**!), míg a heave-elemek ($1.51\text{ kg}$) és a roll-elemek + *anti-tension* ($2.31\text{ kg}$) adják a tömeg zömét. Emiatt a bellcrankok agresszív könnyítése szinte alig csökkenti a rendszertömeget, viszont rontja a 3.3. alfejezetben bizonyított **merevség-vezérelt** roll-útvonalat!

#### CNC 7075-T6 vs. topológia-optimalizált additív bellcrankok
- **Forgácsolt 7075-T6 (Peixoto, 2026, Ch. 6.5–6.6, pp. 133–135):** $312.6\text{ MPa}$ csúcsfeszültségnél az Al 6061-T6 ($\sigma_y = 276\text{ MPa}$) megfolyna, a 2024-T351 csak $SF = 1.04$-et adna; kizárólag a **7075-T6** ($\sigma_y = 503\text{ MPa}$, $SF = 1.61$, eloxálva a feszültségkorrózió ellen) teljesíti az $SF \ge 1.5$ követelményt. A forgáspontban **tűgörgős csapágy** kötelező: kis sebességnél egy gömbcsukló a csillapítóerő **$20\%$-át** emésztené fel súrlódással, míg a tűgörgős csapágy csupán **$0.5\%$-át** (Peixoto, 2026, p. 135; csapágyfészek felületi érdesség $R_a 0.4$, furatok $R_a 0.8$).
- **Additív gyártás + topológia-optimalizálás (Ventura Lecha, 2025, Ch. 7.2.4, pp. 79–80):** Az aszimmetrikus, 3D-ben eltolt bekötésű szétválasztott bellcrankok hagyományos 3-tengelyes CNC-vel nehezen merevíthetők; fém 3D-nyomtatással (pl. AlSi10Mg / Ti-6Al-4V) és a **teljes rugóút mentén forgó erővektorokat** figyelembe vevő topológia-optimalizálással nagyobb fajlagos merevség érhető el — ugyanakkor a 4.2. alfejezet biztonsági elve szerint célszerű gyorsan forgácsolható tartalék (*backup*) bellcrank-tervet is tartani a versenyhétvégére.

#### Rugó-előfeszítés (*Preload*) és a segédrugók (*Helper Springs*) fizikája

A központi heave-rugó statikus üzemi erejét az ISO $MR_h = \Delta z_w / \Delta x_h$ konvencióra normalizálva (Ventura Lecha, 2025, Ch. 7.2.2, Eq. 46, p. 78):

$$F_{s,h,\text{stat}} = \frac{1}{2}\,MR_h\,(F_{z,\text{ax}} - 2\,m_{NSM}\,g) - F_{\text{gas}} \tag{V3-6.10}$$

ahol $F_{\text{gas}}$ a csillapító gáztöltetének kinyomó ereje (Multimatic egységeknél $F_{\text{gas}} \approx 20\text{ N}$). Ha a statikus rugó-összenyomódás ($\delta_{h,\text{stat}} = F_{s,h,\text{stat}} / K_m$) **kisebb**, mint a csillapító teljesen kinyújtott állapota és a statikus hasmagasság közötti geometriai út ($\delta_{\text{droop}}$), akkor a főrugó kirugózáskor elemelkedne a rugótányérról (negatív előfeszítés fizikailag nem létezik!).

A megoldás a főrugóval ($K_m$) sorba kötött, lágy **segédrugó (*helper spring*, merevség $K_{\text{hlp}}$, blokk-elmozdulás $d_{\text{hlp}}$)**, amely kétfokozatú erő–elmozdulás karakterisztikát hoz létre (Ventura Lecha, 2025, Eq. 47, p. 78):

$$F(x) = \begin{cases} \dfrac{K_m\,K_{\text{hlp}}}{K_m + K_{\text{hlp}}}\,x, & \text{ha } F \le K_{\text{hlp}}\,d_{\text{hlp}} \quad \text{(segédrugó aktív, kirugózási tartomány)} \\[10pt] K_m\,(x - d_{\text{hlp}}) + K_{\text{hlp}}\,d_{\text{hlp}}, & \text{ha } F > K_{\text{hlp}}\,d_{\text{hlp}} \quad \text{(segédrugó összeült, üzemi tartomány)} \end{cases} \tag{V3-6.11}$$

A CAT17x hátsó tengelyén ($K_m = 61.29\text{ N/mm}$) egy $K_{\text{hlp}} = 12\text{ N/mm}$, $d_{\text{hlp}} = 15\text{ mm}$ segédrugó beépítése a szükséges statikus rugóutat $28.8\text{ mm}$-re növelte, biztosítva a **$10.7\text{ mm}$-es pozitív előfeszítést** — így normál menet közben a segédrugó teljesen összeülve (merev távtartóként) nem rontja a $K_m$ merevséget, kirugózáskor viszont megakadályozza a főrugó lötyögését és az ütésszerű visszazáródást.

### 6.3.3 Hidraulikus üzemeltetési realitások Formula Student versenyhétvégén

A 4. fejezetben levezetett folyadékmechanikai nemidealitások a versenypályán közvetlen üzemeltetési és megbízhatósági kihívásokká alakulnak:

1. **Vákuumos légtelenítés (*Vacuum Bleeding*):** A 4.3.1. alfejezetből tudjuk, hogy FS üzemi nyomáson ($P_{\text{sys}} \approx 20\text{–}40\text{ bar}$) már $\alpha_{\text{air}} = 1\%$ bennrekedt levegő $50\%$ felett rontja a $\beta_{\text{eff}}$ kompressziós modulust, „szivacsos” dőlésválaszt és holtjátékot okozva. A gyakorlatban ez vákuumszivattyús feltöltő-állomást, minden henger- és elosztóblokk-tetőponton elhelyezett légtelenítőcsavart, valamint verseny előtti kötelező merevség-ellenőrzést igényel.
2. **Tömítettség, szivárgás és szabályzati kizárás (IN7 / T10):** Egy 4-módusú HIS rendszer $8\text{–}12$ dinamikus rúd-/dugattyútömítést és $16\text{–}24$ nagynyomású csatlakozót tartalmaz. Már $1\text{–}2\text{ cm}^3$ olajveszteség észrevehetően megváltoztatja a statikus hasmagasságot és a kavitációs küszöb közelébe ejti $P_{\text{sys}}$-t; ráadásul bármely látható olajszivárgás az FSG/FSAE gépátvételen (**IN7**, **T10**) azonnali kizárást vagy fekete zászlót von maga után.
3. **Nyomás- és hőmérséklet-felügyelet:** Endurance futam közben a gázakkumulátorok felmelegedése ($\Delta T_{\text{gas}} = +20\text{ K}$) $\sim +6.8\%$-kal emeli a nyomást és megemeli a hasmagasságot, míg az olaj viszkozitásesése ($\eta_{\text{oil}}(T)$) elhangolja a lamináris csőellenállást. A megbízható FS üzemeltetés alapfeltétele a körönkénti miniatűr nyomásérzékelők ($P_1 \dots P_4$) és olajhőmérséklet-szenzorok telemetriai naplózása.
4. **Állíthatóság és csúcsnyomás-biztonság:** Míg a pengés ARB szerszám nélkül, futamok között állítható, a mechanikus szétválasztott rendszer roll-rugócseréje bontást igényel (Peixoto, 2026, Ch. 8.3.2, p. 157; kivéve cserélhető bellcrank-furat vagy rugó nélküli roll-damper + ARB hibrid alkalmazásakor; Ventura Lecha, 2025, p. 40–41). Hidraulikus rendszernél a kerékvető-ütések (sportautón $283\text{–}368\text{ bar}$, FS-re skálázva $80\text{–}150\text{ bar}$) miatt tanúsított PTFE/acélfonatos tömlők, biztonsági nyomáshatárolás és gyorscsatlakozós tartalék-modulok szükségesek.

| Értékelési szempont | 4-sarkos + ARB *(Referencia)* | 2-módusú mechanikus *Decoupled* | 4-módusú passzív *HIS* (pl. AMZ) |
|---|---|---|---|
| **Összeállítás tömege (FS)** | **$\sim 4.1\text{ kg}$** *(bázis)* | $\sim 5.4\text{ kg}$ ($+1.24\text{ kg}$, $+30\%$) | $\sim 6.0\text{–}7.5\text{ kg}$ ($+2\text{–}3.5\text{ kg}$, olaj + csövek + akkumulátor) |
| **Függőleges csomagolás & pilóta kilátás** | Kiváló (középvonal szabad) | **Kritikus elöl** (keresztirányú elemek + *anti-tension* magassága) | Rugalmas (a központi egység hátra/alulra helyezhető, de csővezetés kell) |
| **Keresztirányú terhelésátadás ($\text{CLT}$)** | Magas ($-1.5\%$ első $\text{LLTD}$ $75^\circ$-nál) | Magas (nincs F–R warp-szétcsatolás) | **$\approx 0$** (warp-szabad, de dőlt/kerékvetős kanyarban alulkormányozottságra hajlamos!) |
| **Monocoque bekötési merevség** | Mérsékelt | **Nagyon szigorú** ($19.4 / 25.9\text{ kN/mm}$) | Szigorú a kerék-munkahenger bekötéseknél ($80\text{–}150\text{ bar}$ lökések) |
| **Futamok közötti állíthatóság** | **Gyors** (pengés ARB szerszám nélkül, de rontja $\zeta_\varphi$-t) | Lassabb (roll-rugócsere, de 3× autoritás, zéró mellékhatás) | Közepes (emelőkar-áttétel + gáznyomás $P_0$, de légtelenítés-érzékeny) |
| **Versenyhétvégi megbízhatóság** | Nagyon magas | Magas (tűgörgős csapágy + segédrugó kell) | **Kockázatos** (vákuumos légtelenítés, tömítésszivárgás, termikus drift, T10/IN7) |

*6.1. táblázat: Teljes Formula Student tömeg-, csomagolási, kilátási, állíthatósági és üzemeltetési mérleg három fő futómű-architektúrára (Peixoto, 2026; Ventura Lecha, 2025; Carlomagno, 2020 alapján).*

---

## 6.4 Fejezet-összefoglaló

1. **Aerodinamikai platformkontroll:** Nagy $C_L A$-jú FS autón a rugómerevséget a $\delta_{\text{clr}} / \delta_{\text{aero}}$ elmozdulás-keretek, az Anti-Dive-ot az egyenes végi $\text{CoP}$-előrevándorlás ($46\% \to 58\%$, $6.9\%/\text{mm}$ érzékenységgel), a roll-gradienst pedig a Skidpad aerotérkép platója ($1.0^\circ\text{–}1.5^\circ \implies 0.94^\circ/g$) rögzíti. A soros gumiabroncs-merevség miatt a plató alá szorított roll-cél exponenciális merevségbüntetéssel jár ($+73\text{–}121\%$).
2. **Warp–gumiabroncs és $\text{CLT}$ kölcsönhatás:** A királycsapszeg-geometria által keltett $\text{CLT}$ nem-warp-szabad FS autón $-1.5$ százalékponttal csökkenti az első $\text{LLTD}$-t szűk kanyarban. A 4-módusú HIS eliminálja a $\text{CLT}$-t és a warp-erőket, ám kerékvetős/dőlt kanyarokban **alulkormányozottsági eltolódást** okozhat (Carlomagno: $+0.19\text{ s}$ köridőveszteség sportautón), amelyet a központi emelőkar-arány és rotációs warp-csillapító összehangolásával kell kompenzálni.
3. **FS csomagolási és üzemeltetési realitások:** A mechanikus szétválasztott elrendezés $+1.24\text{ kg}$ többlettömeggel, szigorú elülső pilóta-kilátási és $2.5\text{–}3.0\text{ mm}$-es dinamikus hézagkorlátokkal, valamint hátsó segédrugó-igénnyel jár; a 4-módusú HIS a csomagolási rugalmasságért cserébe vákuumos légtelenítést, szigorú szivárgásmentességet (IN7/T10) és folyamatos nyomás-/hőmérséklet-felügyeletet követel.

Ezzel lezárult a III. kötet **I. része (Elmélet és Fizika)**. A **II. rész (7–10. fejezet)** ezen első elvekre építve bemutatja a kvantitatív architektúra-választás, a modális merevség-/akkumulátor-optimalizálás, a 16-változós fekete-dobozos bellcrank- és csillapítás-optimalizálás, valamint a zárt hurkú verifikáció és pályateszt-validáció módszertanát.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 1.1, 1.2.3, 4.4–4.5, Ch. 5).
- **Katz, J. (1995).** *Race Car Aerodynamics: Designing for Speed.* Robert Bentley Publishers (Ch. 5–6: Ground Effect & Ride-Height Sensitivity).
- **Newey, A. (2017).** *How to Build a Car.* HarperCollins (Third Spring, Heave Control & Kerb Compliance).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 4.1–4.5, 6.5–6.6, 7.1, 8.2–8.3, App. B).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 2.2.8, 2.3.2–2.3.3, 3.3, 4.1–4.2, 7.1.4, 7.2).
