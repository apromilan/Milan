# I. RÉSZ — ELSŐ ELVEKBŐL FELÉPÍTETT ELMÉLET ÉS FIZIKA (*VOLUME I MIRROR*)

# 2. fejezet: Mechanikus szétválasztott futóművek kinematikája és a hat-áttételes (*Six-Motion-Ratio*) keretrendszer
*(Kinematics of Mechanical Decoupled Suspensions and the Six-Motion-Ratio Framework)*

> **Kereszthivatkozások és folytonosság:** A pushrod/pullrod erőfelbontás, a hagyományos himbakar-geometria ($MR = \Delta z_w / \Delta x_s$) és a 3D lengőkar-kinematika (IC, RC, camber gain, bump steer) alapjait az **I. kötet 6.1–6.2. és 9.2–9.3. alfejezetei** már levezették. Jelen fejezet kizárólag arra fókuszál, ami a **mechanikus roll–heave szétválasztott futóművek** kinematikájában megváltozik: az aszimmetrikus himbakaros és lépcsős tengelyes mechanizmusokra, a **teljes 3D Newton–Raphson kinematikai megoldóra**, az *anti-tension* szerkezet vs. integrált roll-csillapító gépészeti és szimulációs mechanikájára, a **hat-áttételes (*Six-Motion-Ratio*) keretrendszerre** és egyéni roll-$MR$ görbeformálásra, a másodrendű elasztikus jackingre, valamint a kombinált rugóút-határokra és végállás-védelemre.
>
> **Kritikus konvenció-normalizálás ($MR$ irány):** A teljes kötetben az I–II. kötettel és Peixoto (2026) munkájával összhangban a
> $$MR = \frac{\Delta z_{\text{kerék}}}{\Delta x_{\text{elem}}} \tag{V3-2.1}$$
> definíciót használjuk (tehát $K_w \propto 1/MR^2$; kisebb $MR$ nagyobb elem-elmozdulást és lágyabb kerékmerevséget jelent adott rugónál). **Ventura Lecha (2025)** ezzel pontosan ellentétes, reciprok definíciót használ ($MR_{\text{VL}} = \Delta x_{\text{elem}} / \Delta z_{\text{kerék}} = 1/MR$, így nála $k_w = k_s \cdot MR_{\text{VL}}^2$). Jelen fejezetben minden Ventura Lecha-eredményt és tervezési irányt a mi egységes $MR = \Delta z_w / \Delta x_{\text{elem}}$ konvenciónkra fordítottunk át, ahol a „csökkenő $MR_{\text{VL}}$” = „növekvő ISO $MR$”.

---

## 2.1 Fizikai intuíció: hogyan választja szét egy mechanizmus a szimmetrikus és antiszimmetrikus mozgást?

Egy hagyományos négy-sarkos futómű himbakarja (*bellcrank*) pusztán irányt vált és áttételez: a kerék mozgását a vázhoz rögzített rugóstagra viszi át. Ezzel szemben egy **mechanikus roll–heave szétválasztott futóműben** a rugó–csillapító elemek **nem a vázhoz**, hanem a **bal és jobb oldali himbakarok közé** csatlakoznak (Peixoto, 2026, Ch. 3.7, p. 53; Ventura Lecha, 2025, Ch. 3.1, p. 32). A váz kizárólag a himbakarok forgástengelyeinek csapágyreakcióit viseli!

A szétválasztás geometriai kulcsa egyszerű és elegáns:
- **Heave-útvonal (szimmetrikus bekötés):** A heave rugó–csillapító mindkét himbakar azonos oldalára (pl. mindkettő felső karjára) csatlakozik, vízszintesen. Ha mindkét kerék egyszerre berugózik (*heave*), a két himbakar egymással szembe fordul $\to$ a heave-elem mindkét vége befelé mozdul, **összenyomva a heave-elemet**. Ha a jármű dől (*roll*: egyik kerék fel, másik le), a két himbakar azonos irányba fordul $\to$ a heave-elem merevtestként eltolódik oldalra, **hossza elvileg változatlan marad**.
- **Roll-útvonal (antiszimmetrikus / átlós bekötés):** A roll rugó–csillapító az egyik himbakar felső, a másik himbakar alsó karjára csatlakozik (átlósan). Szimmetrikus *heave* mozgáskor a két bekötési pont azonos irányba (fel–le vagy oldalra) mozdul el, így a roll-elem csak elfordul, **hossza változatlan marad**. Antiszimmetrikus *roll* mozgáskor viszont a két bekötési pont egymás felé vagy egymástól távolodva mozdul el, **aktiválva a roll-elemet**.

---

## 2.2 Mechanikus topológiák, *anti-tension* mechanika és a 3D kinematikai megoldó

### 2.2.1 Aszimmetrikus bellcrank vs. lépcsős tengelyes (*stepped-shaft*) elrendezés és Pushrod vs. Pullrod 4WD integráció

A szétválasztás elve Formula Studentben két fő mechanikai topológiával valósítható meg:

1. **Aszimmetrikus kettős himbakaros (*Asymmetric Bellcrank*) elrendezés (Peixoto, 2026; Ventura Lecha, 2025):**
   A két himbakar forgástengelye párhuzamos a jármű hossztengelyével ($+X$ irány), ami **kizárja a tengelyirányú (*axial*) parazita erőket** a himbakar-csapágyakon (Ventura Lecha, 2025, Ch. 6.2.1, p. 62). Ehhez a pushrodnak a $Y\text{–}Z$ keresztmetszeti síkban kell feküdnie ($X_{\text{alsó}} = X_{\text{felső}}$). Mivel a roll-elem átlósan fut, a bal és jobb himbakar geometriailag **aszimmetrikus** (pl. Ventura Lecha, 2025, Table 19, p. 68: az első tengelyen a bal himbakar forgástengelye $Z_L = 625\text{ mm}$, $L_{PL} = 32.28\text{ mm}$, míg a jobb oldali $Z_R = 602\text{ mm}$, $L_{PR} = 39.86\text{ mm}$). Ez a *geometriai* aszimmetria kifejezetten azt a célt szolgálja, hogy a *funkcionális* viselkedés (a bal és jobb kerék egyéni áttétele) $<0.5\%$-on belül szimmetrikus legyen!

2. **Lépcsős tengelyes (*Stepped-Shaft*) elrendezés (Xu et al., 2025, Sec. 2.1–2.3, Tables 3–4, pp. 2–5):**
   A hagyományos síkbeli himbakarokat a váz két oldalán hosszirányban csapágyazott, egy-egy **kétkarú lépcsős tengely** helyettesíti. Xu et al. (2025, Tables 3–4, p. 5) FSAE-megvalósításában a két csapágyazott tengelysík **$L_{\text{span}} = 80\text{ mm}$-rel** van eltolva hosszirányban ($X = 10.77\text{ mm}$ és $90.77\text{ mm}$ elöl, ill. $1525\text{ mm}$ és $1605\text{ mm}$ hátul): a hátsó síkban a pushrod és a vízszintes (heave/pitch) rugóstag, az elülső síkban pedig a ferde (roll) rugóstag kapcsolódik (elöl $Z = 387.7 \to 454.4\text{ mm}$, hátul $Z = 175.4 \to 242.6\text{ mm}$).
   - *Kinematikai erősség:* ADAMS/Car optimalizálással $\pm 30\text{ mm}$ kerékút mellett mindössze **$0.04\text{–}0.06\text{ mm}$** keresztcsatolási hiba ($\eta_{\text{dec}} \approx 99.8\%$), alacsony építési magasság és könnyen gyártható alkatrészek.
   - *Gépészeti kockázat — torziós rugalmasság:* Mivel a pushrod és a roll-rugóstag $L_{\text{span}} = 80\text{ mm}$-rel eltolt síkokban támad, a lépcsős tengelynek a teljes roll-nyomatékot ($M_t = F_{\text{roll}} L_R$) csavarásra kell átvinnie. Egy $d_o$ külső, $d_i$ belső átmérőjű üreges tengely torziós merevsége:
     $$K_{\text{torz}} = \frac{G\,J_p}{L_{\text{span}}} = \frac{\pi G (d_o^4 - d_i^4)}{32\,L_{\text{span}}} \tag{V3-2.2}$$
     amely a kerékre redukálva soros merevségként rontja $K_{\varphi,\text{susp}}$-ot: $\Delta K_\varphi / K_\varphi \approx (F_{\text{roll}} L_R^2) / (K_{\text{torz}}\,\delta_r)$. Ezért a lépcsős tengelyt nagy $d_o$ átmérőjű, vékonyfalú acél vagy 7075-T6 csőtengelyként kell méretezni (lásd 3.4. alfejezet compliance-kerete).

| Jellemző | Aszimmetrikus bellcrank + külső *anti-tension* (Peixoto, 2026) | Aszimmetrikus bellcrank + integrált roll-damper (Ventura Lecha, 2025) | Lépcsős tengelyes (*stepped-shaft*, Xu et al., 2025) |
|---|---|---|---|
| **Csúszó/csukló súrlódás (*stiction*)** | Közepes–magas (külső gyűrűk + párhuzamos rudak) | Alacsony (integrált tolattyús/belső mechanizmus) | Alacsony–közepes (4 tengelycsapágy, nincs külső gyűrű) |
| **Függőleges csomagolási igény** | Magas (átlós roll-elem + külső rúdkeret) | Közepes–magas (átlós roll-damper) | Alacsony (kompakt, vízszintes tengelyek) |
| **Elérhető szétválasztási hatásfok ($\eta_{\text{dec}}$)** | $98.5\text{–}99.0\%$ (teljes úton), $>99.5\%$ üzemi tartományban | $>99\%$ (DEFT-Funnel optimalizált) | $\sim 99.8\%$ ($0.04\text{–}0.06\text{ mm}$ hiba $\pm 30\text{ mm}$-en) |
| **Költség és házon belüli gyárthatóság** | Alacsony (szabványos FS damper + CNC *anti-tension*) | Magas ($\sim 6570\text{ EUR}$/szett Multimatic) | Alacsony (CNC tengelyek + szabványos damperek) |
| **Fő szerkezeti kockázat** | *Anti-tension* vezeték akadás / holtjáték; bellcrank compliance | Bellcrank compliance; fix $211\text{ mm}$ beépítési hossz | Lépcsős tengely torziós rugalmassága ($G J_p / L_{\text{span}}$) |

*2.1. táblázat: Mechanikus roll–heave szétválasztó elrendezések összehasonlítása Formula Student alkalmazásban.*

#### Pushrod vs. Pullrod megvalósíthatóság 4WD elektromos FS autóban
Bár a **pullrod** (alsó) elrendezés elméletben alacsonyabb súlypontot ($h_{CG}$) ad és teljesen felszabadítja az orrkúp feletti pilóta-kilátási sávot, 4WD elektromos FS prototípuson szigorú csomagolási konfliktusba ütközik (Ventura Lecha, 2025, Ch. 3.3.3 & 6.2, pp. 40, 62; Peixoto, 2026, Ch. 7.1.2, p. 141):

| Szempont | Pushrod (felső elrendezés) | Pullrod (alsó elrendezés) |
|---|---|---|
| **4WD első agymotor / inverter / féltengely** | **Konfliktusmentes** (a rúd felfelé távolodik a kerékagytól; felső lengőkar–motorház hézag $\ge 3\text{ mm}$) | **Súlyos ütközésveszély** az első agymotorral, kormányművel és hűtőcsövekkel |
| **Pedáldoboz-sablon & pilóta kilátás** | Kritikus elöl (a keresztirányú elemek + *anti-tension* magassága csökkenti a látóteret) | **Kiváló kilátás** és alacsonyabb orrkúp, de ütközik a pedáldoboz padlójával |
| **Szerelhetőség és futamközi állítás** | **Gyors felső hozzáférés** (orrkúp levételével damper-klikk és rugócsere) | **Körülményes** (az autót fel kell emelni és a padlólemezt meg kell bontani) |
| **Rúd terhelése és tömege** | Nyomásra méretezett (Euler-kihajlás miatt nagyobb $d_o$ CFRP cső kell) | Húzásra terhelt (karcsúbb rúd, kisebb tömeg) |

*2.2. táblázat: Pushrod vs. Pullrod elrendezés mérnöki összevetése 4WD elektromos, szétválasztott Formula Student prototípuson.*

---

### 2.2.2 Kétirányú roll-működtetés: *anti-tension* gépészet, szimulációs logika és dyno-adapterezés

Mivel bal és jobb kanyarban a két himbakar relatív elmozdulása ($\delta_r$) előjelet vált, a roll-elem egyik irányban összenyomódna, a másikban megnyúlna. A csavarrugók azonban nem viselnek húzást. Erre két konstrukciós megoldás létezik:

#### 1. Külső lebegő gyűrűs (*floating collar*) + párhuzamos rudas *anti-tension* szerkezet (Peixoto, 2026, Ch. 3.7, Fig. 3.19, pp. 53–55)
A szabványos csillapító és rugó két lebegő támasztógyűrű ($C_1, C_2$) között ül, amelyeket két külső, párhuzamos rúd köt össze a szemközti végpontokkal ($E_1, E_2$).
- **Nyomó ütem ($\delta_r > 0$, a két bellcrank közelít):** $E_1$ közvetlenül nyomja $C_1$-et, $E_2$ közvetlenül támasztja $C_2$-t; a külső párhuzamos rudak tehermentesek (szabadon elcsúsznak a perselyben). A rugó és a csillapító $\delta_r$-rel összenyomódik.
- **Húzó ütem ($\delta_r < 0$, a két bellcrank távolodik):** $E_1$ a párhuzamos rudakon keresztül **befelé húzza $C_2$-t**, míg $E_2$ a belső rúd/test segítségével **befelé húzza $C_1$-et** — így a rugó és a csillapító **ezúttal is $|\delta_r|$-rel összenyomódik**!
- **Nulla-átmeneti tűrésérzékenység (kritikus gyártási szabály!):**
  - Ha a két lebegő gyűrű között $\delta_{\text{clear}} > 0$ **axiális hézag** marad semleges helyzetben, akkor $|\delta_r| < \delta_{\text{clear}}$ tartományban **zéró roll-merevségű holtsáv (*deadband*)** alakul ki egyenesfutás körül (pontatlan kormányközép!).
  - Ha viszont $F_{\text{pre}} > 0$ **előfeszítést** alkalmazunk a gyűrűkön, akkor a nulla-átmenetnél **$\pm F_{\text{pre}}$ lépcsős erőugrás (*breakaway step*)** jelenik meg: a kerékterhelés hirtelen megugrik bal–jobb átmenetnél! Ezért az *anti-tension* szerkezetet **zéró előfeszítéssel és $< 0.05\text{ mm}$ hézaggal** (precíziós hézagoló alátétekkel) kell összeszerelni.
- **Belső súrlódás, persely-akadás (*binding*) és rúd-kihajlás:** Ha a két külső párhuzamos rúd nem pontosan szimmetrikus vagy a szemesfej excentrikusan terhel ($e$ excentricitás), a lebegő gyűrű megbillen a csillapító testen. Az önzáró akadás (*self-locking binding*) elkerüléséhez a perselyhossz ($L_{\text{bush}}$) és a csúszósúrlódási tényező ($\mu_{\text{bush}}$) eleget kell tegyen a
  $$\frac{L_{\text{bush}}}{2\,e} > \mu_{\text{bush}} \cdot SF_{\text{bind}} \qquad (SF_{\text{bind}} \ge 2.5) \tag{V3-2.3}$$
  feltételnek (PTFE/IGUS perselyeknél $\mu_{\text{bush}} \approx 0.06\text{–}0.10$), a külső rudakat pedig a csúcs húzó/nyomó roll-erőre ($F_{r,\max} \approx 1.5\text{–}2.5\text{ kN}$) és Euler-kihajlásra is ellenőrizni kell.

#### 2. Integrált kétirányú roll-csillapító (Ventura Lecha, 2025, Ch. 3.1.2 & 6.2.3, pp. 32, 65–66)
A **Multimatic DSSV** modális roll-damper ($211\text{ mm}$ szemtávolság, $\pm 37\text{ mm}$ szimmetrikus löket; heave párja $229.3\text{ mm}$, $75\text{ mm}$ névleges / $65\text{ mm}$ effektív löket) belső hidraulikus és mechanikus kétirányú mechanizmussal váltja ki a külső *anti-tension* keretet, megszüntetve a külső csúszó súrlódást — ára a magas beszerzési költség ($\sim 6570\text{ EUR}$ / szett).

#### 3. Szimulációs nulla-átmeneti előjel-inverzió és numerikus simítás (MATLAB/Simulink)
Mivel az *anti-tension* (és integrált roll-damper) nyomó ága *mindig* a $|\varphi|$ növekedését (kanyarbejárat), húzó ága pedig *mindig* a $|\varphi|$ csökkenését (kanyarkijárat) csillapítja, negatív roll-szögnél ($\varphi < 0$) mind a dugattyúsebesség, mind a visszaadott erő előjelét invertálni kell (Ventura Lecha, 2025, Ch. 8.1.2, Fig. 73, p. 83):

$$v_{\text{elem},r} = s(\varphi)\,\frac{\dot{z}_L - \dot{z}_R}{MR_r}, \qquad F_{\text{elem},r} = s(\varphi)\,F_{\text{LUT}}\!\left(v_{\text{elem},r}\right) \tag{V3-2.4}$$

ahol az ideális $s(\varphi) = \operatorname{sgn}(\varphi)$ függvény numerikus ODE-integrátorokban (pl. `ode45`, `ode15s`) **chattering**-et (végtelen kapcsolgatást) okoz $\varphi = 0$ körül, ezért szimulációban folytonos hiperbolikus tangens simítást kell használni:

$$s(\varphi) = \tanh\!\left(\frac{\varphi}{\varphi_\epsilon}\right), \qquad \varphi_\epsilon \approx 0.01^\circ\text{–}0.03^\circ \tag{V3-2.5}$$

#### 4. Próbapadi (*Dyno*) adapterezés kihívásai
Egy szabványos lineáris lengéscsillapító-próbapad (pl. Roehrig / CTW) szinuszos mozgást végez egy középhelyzet körül. Ha a roll-csillapítót *külső anti-tension kerettel együtt* mérjük, a nulla-átmeneti átkapcsolásnál a pad hirtelen erőirány-váltást és csúszógyűrű-ütközést lát, ami eltorzítja a kis-sebességű $F\text{–}v$ görbét. **Gyakorlati protokoll:** (1) Először a csupasz roll-csillapítót mérjük ki hagyományos egytengelyű befogással a szelepelés ($\pm 2\%$) igazolására; (2) ezután szereljük fel az *anti-tension* kerettel és egy **alacsony frekvenciás ($0.2\text{–}0.5\text{ Hz}$) trianguláris ciklussal** mérjük ki a nulla-átmeneti holtsávot ($< 0.1\text{ mm}$) és a keret tiszta súrlódási hiszterézisét ($F_{\text{stiction}}$).

---

### 2.2.3 Teljes 3D kinematikai megoldó (Rodrigues-forgatás és 2-lépcsős Newton–Raphson hurok)

A 9.2. fejezetben alkalmazott 16-változós DEFT-Funnel bellcrank-optimalizálás alapja egy gyors, egzakt 3D merevtest-kinematikai megoldó (Ventura Lecha, 2025, Ch. 6.2.1–6.2.2, pp. 62–65). Egyetlen tengely oldalankénti megoldása két lépcsőben történik:

**1. Előszámított lengőkar-pálya és 3D Rodrigues-forgatásmátrix:**
A lengőkar-kinematikából (I. kötet 9.2. alfejezet) előre kiszámítjuk és táblázatba (*LUT*) mentjük a felső lengőkar külső gömbcsuklójának ($P_{UA}(z_w)$) helyzetét a teljes kerékúton. Bármely $\mathbf{p}$ pontnak egy $\mathbf{p}_0$ ponton átmenő, $\hat{\mathbf{u}}$ egységvektorú tengely körüli $\vartheta$ szögű 3D elforgatását a Rodrigues-formula adja:

$$\mathbf{p}'(\vartheta) = \mathbf{p}_0 + \mathbf{R}(\hat{\mathbf{u}}, \vartheta)\,(\mathbf{p} - \mathbf{p}_0), \qquad \mathbf{R}(\hat{\mathbf{u}}, \vartheta) = \mathbf{I}_3 + \sin\vartheta\,[\hat{\mathbf{u}}]_\times + (1 - \cos\vartheta)\,[\hat{\mathbf{u}}]_\times^2 \tag{V3-2.6}$$

ahol $[\hat{\mathbf{u}}]_\times$ a keresztszorzat ferdeszimmetrikus mátrixa.
- *1. Newton–Raphson lépcső:* Megkeressük a felső lengőkar $\vartheta_{\text{wb}}$ forgásszögét, amelyre $\mathbf{p}_{UA}(\vartheta_{\text{wb}}) = \mathbf{p}_{UA,\text{LUT}}(z_w)$, majd ugyanezzel a $\mathbf{R}(\hat{\mathbf{u}}_{\text{wb}}, \vartheta_{\text{wb}})$ mátrixszal megkapjuk a pushrod alsó bekötési pontját: $\mathbf{P}_J(z_w)$.

**2. Bellcrank forgásszög megoldása a pushrod-hossz kényszerből (analitikus Jakobival):**
Mivel a bellcrank forgástengelye párhuzamos $+X$-szel ($\hat{\mathbf{u}}_{\text{bc}} = [1, 0, 0]^T$, tengelypont $\mathbf{O}_{\text{bc}} = [X_{\text{ax}}, Y_{\text{ax}}, Z_{\text{ax}}]^T$), a pushrod felső bekötése ($\mathbf{P}_{JR}(\phi_{\text{bc}})$) körpályán mozog, és a merev pushrod hossza állandó ($L_{\text{push}} = \|\mathbf{P}_{JR,0} - \mathbf{P}_{J,0}\|$). A skaláris kényszeregyenlet és egzakt deriváltja:

$$f(\phi_{\text{bc}}) = \bigl\|\mathbf{P}_{JR}(\phi_{\text{bc}}) - \mathbf{P}_J(z_w)\bigr\|^2 - L_{\text{push}}^2 = 0 \tag{V3-2.7}$$

$$f'(\phi_{\text{bc}}) = 2\,\bigl(\mathbf{P}_{JR}(\phi_{\text{bc}}) - \mathbf{P}_J(z_w)\bigr)^T \cdot \Bigl(\hat{\mathbf{u}}_{\text{bc}} \times \bigl(\mathbf{P}_{JR}(\phi_{\text{bc}}) - \mathbf{O}_{\text{bc}}\bigr)\Bigr) \tag{V3-2.8}$$

A Newton–Raphson frissítés ($\phi_{\text{bc}}^{(k+1)} = \phi_{\text{bc}}^{(k)} - f(\phi_{\text{bc}}^{(k)}) / f'(\phi_{\text{bc}}^{(k)})$) **3–4 iteráció alatt gépi pontosságra ($<10^{-10}\text{ rad}$) konvergál**, és azonnal megadja a heave- és roll-elem bekötési pontjainak ($\mathbf{P}_H, \mathbf{P}_R$) pontos 3D koordinátáit!

**3. Véges differenciás 6-MR kinyerés:**
Kis $\Delta z = 0.1\text{ mm}$ kerék-elmozdulással a numerikus ISO áttételek:
- Heave: $z_L = z_R = +\Delta z \implies MR_h(z_w) = \dfrac{2\,\Delta z}{\|\mathbf{P}_{H,L} - \mathbf{P}_{H,R}\|_0 - \|\mathbf{P}_{H,L} - \mathbf{P}_{H,R}\|_{\Delta z}}$.
- Roll: $z_L = +\Delta z, z_R = -\Delta z \implies MR_r(\varphi) = \dfrac{2\,\Delta z}{\bigl|\,\|\mathbf{P}_{R,L} - \mathbf{P}_{R,R}\|_{\Delta z} - \|\mathbf{P}_{R,L} - \mathbf{P}_{R,R}\|_0\,\bigr|}$, míg a szög-áttétel ($\text{rad/mm}$) az $\Delta\varphi = \arctan(2\Delta z / T)$ konverzióval adódik (Ventura Lecha, 2025, p. 65).

---

## 2.3 A hat-áttételes (*Six-Motion-Ratio*) keretrendszer és a virtuális munka elve

Egy hagyományos négy-sarkos futóművet tengelyenként egyetlen $MR$ jellemez. Egy szétválasztott futóműben azonban a bal és jobb himbakar geometriailag aszimmetrikus lehet, és két független rugózó elem működik — ezért a rendszer teljes kinematikai leírásához **hat áttételi viszony** szükséges, amelyek közül **négy független** (Peixoto, 2026, Ch. 3.8, pp. 54–57; Ventura Lecha, 2025, Ch. 3.1.3, pp. 33–34):

1. **Négy egyéni áttétel (*Individual Motion Ratios*)** — egyetlen kerék $z_i$ elmozdulására vonatkoztatva, miközben az ellentétes kerék rögzített:
   - Bal és jobb egyéni heave-áttétel: $MR_{h,L} = \dfrac{\partial z_L}{\partial \delta_h}\Big|_{z_R=0}$, $\quad MR_{h,R} = \dfrac{\partial z_R}{\partial \delta_h}\Big|_{z_L=0}$.
   - Bal és jobb egyéni roll-áttétel: $MR_{r,L} = \dfrac{\partial z_L}{\partial \delta_r}\Big|_{z_R=0}$, $\quad MR_{r,R} = -\dfrac{\partial z_R}{\partial \delta_r}\Big|_{z_L=0}$.

2. **Szuperpozíció és a két modális áttétel (*Modal Motion Ratios*):**
   Kis elmozdulásokra a heave ($\delta_h$) és roll ($\delta_r$) elemek hosszváltozása a két kerék hozzájárulásának összege, ill. különbsége (Peixoto, 2026, Eq. 3.1–3.2, p. 56):
   $$\delta_h = \frac{z_L}{MR_{h,L}} + \frac{z_R}{MR_{h,R}}, \qquad \delta_r = \frac{z_L}{MR_{r,L}} - \frac{z_R}{MR_{r,R}} \tag{V3-2.9}$$
   Szimmetrikus heave-mozgásnál ($z_L = z_R = z$) $\delta_h = 2z / MR_h$, antiszimmetrikus roll-mozgásnál ($z_L = +z, z_R = -z$) $\delta_r = 2z / MR_r$, ahonnan a két modális áttétel az egyéni áttételek **harmonikus közepe**:
   $$MR_h = \frac{2}{\dfrac{1}{MR_{h,L}} + \dfrac{1}{MR_{h,R}}}, \qquad MR_r = \frac{2}{\dfrac{1}{MR_{r,L}} + \dfrac{1}{MR_{r,R}}} \tag{V3-2.10}$$
   Szimmetrikus funkcionális viselkedés esetén $MR_{h,L} = MR_{h,R} = MR_h$ és $MR_{r,L} = MR_{r,R} = MR_r$.

### 2.3.1 A virtuális munka elve és a 2-es szorzó ($K_w = 2 K_h / MR_h^2$)

**Kritikus eltérés a hagyományos futóműtől:** Mivel a központi heave-elemet *mindkét kerék egyszerre* nyomja össze, az elem elmozdulása $\delta_h = 2\,\delta z / MR_h$, miközben a két kerék együtt $2 F_w \delta z$ virtuális munkát végez (Peixoto, 2026, Ch. 4.3, Eq. 4.6–4.9, pp. 62–63):

$$2 F_w \,\delta z = F_h \,\delta_h \quad \text{ahol} \quad F_w = K_w \delta z, \quad F_h = K_h \delta_h, \quad \delta_h = \frac{2\,\delta z}{MR_h} \tag{V3-2.11}$$

Behelyettesítve:
$$2 K_w (\delta z)^2 = K_h \left(\frac{2\,\delta z}{MR_h}\right)^2 = \frac{4 K_h}{MR_h^2}(\delta z)^2 \implies \boxed{K_w = \frac{2 K_h}{MR_h^2}} \tag{V3-2.12}$$

*(Peixoto 2026 jelölésében $WR = 2K/MR^2$; a hagyományos egy-rugó/kerék $K_w = K_s / MR^2$ képlethez képest megjelenő **2-es szorzó** közvetlenül abból adódik, hogy két kerék osztozik egyetlen központi rugón!)*

Ugyanez a levezetés antiszimmetrikus roll-mozgásra ($z_L = +z, z_R = -z$, $\varphi = 2z/T$, $M_\varphi = F_w T = K_{\varphi,\text{susp}}\varphi$, $\delta_r = 2z / MR_r$):

$$K_{w,r} = \frac{2 K_r}{MR_r^2}, \qquad \boxed{K_{\varphi,\text{susp}} = \frac{1}{2} K_{w,r} T^2 = \frac{K_r T^2}{MR_r^2}} \implies MR_r = T \sqrt{\frac{K_r}{K_{\varphi,\text{susp}}}} \tag{V3-2.13}$$

### 2.3.2 Kinematikai alsó korlát és a pushrod-karhossz kompromisszum ($L_P, L_H, L_R$)

A heave-elemnek be kell fogadnia a teljes $w_{\text{tot}}$ kerékutat a rendelkezésre álló $S$ rugó-/csillapítólöketen belül ($\delta_{h,\max} = 2 w_{\text{tot}} / MR_h \le S$), ami egzakt **kinematikai alsó korlátot** szab a heave-áttételre (Peixoto, 2026, Eq. 4.10–4.12, pp. 63–64):

$$MR_h \ge \frac{2 w_{\text{tot}}}{S} \tag{V3-2.14}$$

Például $w_{\text{tot}} = 55\text{ mm}$ ($50\text{ mm}$ T2.5 szabályzati minimum + $5\text{ mm}$ ráhagyás) és $S = 50\text{ mm}$ szabványos damper-löket mellett **$MR_h \ge 2.20$**! A statikus sarki rugózott súly ($W_c$) alatti heave-elem összenyomódás $\delta_{h,\text{stat}} = \frac{2 W_c}{MR_h K_w}$, míg a kerékre redukált kirugózási tartalék ($z_{\text{reb}} = W_c / K_w$) független $MR_h$-tól.

**A pushrod-karhossz alapkompromisszumának egzakt egyenletei:**
Jelölje $i_{pr} = F_{pr}/F_w = \Delta z_w / \Delta s_{pr}$ a külső lengőkar–pushrod erőáttételét (tipikusan $i_{pr} \approx 1.22\text{–}1.42$; Peixoto, 2026, Ch. 6.1 & 7.2), és $L_{P,\perp}, L_{H,\perp}, L_{R,\perp}$ a bellcrank forgástengelyétől mért merőleges erőkarokat. Nyomatékegyensúlyból:

$$MR_h = i_{pr}\,\frac{L_{P,\perp}}{L_{H,\perp}}, \qquad MR_r = i_{pr}\,\frac{L_{P,\perp}}{L_{R,\perp}} \quad \Longrightarrow \quad \frac{L_{R,\perp}}{L_{H,\perp}} = \frac{MR_h}{MR_r} \tag{V3-2.15}$$

- A heave-elem mindkét kerék útját látja, ezért magas $MR_h \approx 2.20$-t (kis $L_{H,\perp} \approx 24\text{–}30\text{ mm}$ kart) vagy hosszú löketű ($75\text{ mm}$) heave-dampert igényel.
- A roll-elem kis ($1.0\text{–}1.5^\circ$) dőlésszögnél dolgozik, és az *anti-tension* megduplázza a használható löketét, ezért optimális dugattyúsebességhez **nagyobb $L_{R,\perp} \approx 34\text{–}46\text{ mm}$ kart** (kisebb ISO $MR_r$-t) preferál (Ventura Lecha, 2025, Table 19–20, p. 68; Peixoto, 2026, Ch. 3.8.1, p. 57). Mivel a heave- és roll-kar hossza egymástól függetlenül választható a bellcrankon, a szétválasztott architektúra **egyetlen alkatrészben feloldja** a pushrod-pozíció ellentétes igényeit!

### 2.3.3 Egyéni roll-$MR$ görbeformálás (*Individual Roll-MR Shaping*) matematikai levezetése

A 6-MR keretrendszer egyik legfinomabb, hagyományos futóművel elérhetetlen előnye az **egyéni roll-$MR$ független formálása** (Ventura Lecha, 2025, Ch. 3.2.1 & 6.2.6, pp. 34–35, 69–70; Peixoto, 2026, Ch. 3.8.1, pp. 56–57).

Fejezzük ki a külső (berugózó, $z_{\text{out}} > 0$) és a belső (kirugózó, $z_{\text{in}} < 0$) kerék pillanatnyi roll-áttételét a statikus pont körül elsőrendű közelítéssel (ISO konvenció!):

$$MR_{r,\text{out}}(z_{\text{out}}) = MR_{r,0} + \alpha_{MR}\,z_{\text{out}}, \qquad MR_{r,\text{in}}(z_{\text{in}}) = MR_{r,0} + \alpha_{MR}\,z_{\text{in}}, \qquad \alpha_{MR} = \frac{d MR_{r,i}}{dz_i} \tag{V3-2.16}$$

- **Hagyományos négy-sarkos futóműnél** a progresszív heave-hez $\alpha_{MR} < 0$ (berugózáskor csökkenő ISO $MR$, növekvő $K_w$) szükséges. Kanyarodáskor ekkor a külső kerék $K_{w,\text{out}} > K_{w,\text{in}}$ lesz $\implies$ azonos $\pm \Delta F_z$ terhelésátadás mellett a külső kerék kevesebbet rugózik be, mint amennyit a belső kirugózik:
  $$\Delta z_{\text{jack,el}} = \frac{1}{2}\bigl(z_{\text{out}} + z_{\text{in}}\bigr) = \frac{\Delta F_z}{2}\left(\frac{1}{K_{w,\text{in}}} - \frac{1}{K_{w,\text{out}}}\right) > 0 \quad (\text{karosszéria emelkedése!}) \tag{V3-2.17}$$
- **Szétválasztott futóműnél** a heave-áttétel maradhat progresszív ($\frac{d MR_h}{dz} < 0$, $8\text{–}10\%$ merevedés $20\text{ mm}$ berugózásnál), miközben az egyéni roll-áttételre **$\alpha_{MR} > 0$** (berugózáskor növekvő ISO $MR_r$, azaz Ventura Lecha reciprok jelölésében csökkenő $MR_{\text{VL,roll}}$) görbét írunk elő! Ennek **kettős matematikai eredménye**:
  1. **Negatív (jacking-ellenes) elasztikus elmozdulás és nagyobb külső tapadás:** $K_{w,r,\text{out}} < K_{w,r,\text{in}}$, így $\Delta z_{\text{jack,el}} < 0$ — közvetlenül **ellensúlyozza a geometriai jackinget** és lágyabban, jobb abroncskövetéssel tartja a legnagyobb oldalirányú erőt átadó külső kereket.
  2. **Dinamikus bólintás-vezérelt $\text{LLTD}$-eltolás:** Fékezési bólintáskor az első tengely berugózik ($z_{h,F} > 0 \implies MR_{r,F} \uparrow \implies K_{\varphi,F} \propto MR_{r,F}^{-2} \downarrow$), míg a hátsó tengely kirugózik ($K_{\varphi,R} \uparrow$). Így a **$\text{LLTD}_F$ féktávon automatikusan hátrafelé tolódik** (agilisebb bekormányzás!), kigyorsításkor pedig **előrefelé** (stabilabb kanyarkijárat!).

---

## 2.4 Szétválasztási hatásfok, másodrendű elasztikus jacking és kombinált rugóút-határok

### 2.4.1 Szétválasztási hatásfok ($\eta_{\text{dec}} > 98\%$) és a másodrendű elasztikus jacking fizikája

Véges himbakar-szögelfordulásoknál a mechanizmus nemlinearitása miatt tiszta heave-mozgás közben a roll-elem, tiszta roll-mozgás közben pedig a heave-elem is elmozdul egy apró $\varepsilon_{\text{xtalk}}$ parazita értékkel. A **szétválasztási hatásfok** (Peixoto, 2026, Ch. 5.5, Table 5.6, pp. 99–101):

$$\eta_{\text{dec}} = 1 - \left|\frac{\Delta x_{\text{parazita}}}{\Delta x_{\text{aktív}}}\right| \tag{V3-2.18}$$

Peixoto (2026) MSC ADAMS/Car modellje teljes rugóúton elöl $0.383/39.9\text{ mm}$ ($99.04\%$) és hátul $0.400/40.4\text{ mm}$ ($99.01\%$) heave-szétválasztást, valamint elöl $0.282/28.75\text{ mm}$ ($99.02\%$) és hátul $0.446/29.00\text{ mm}$ ($98.46\%$) roll-szétválasztást igazolt — az üzemi tartományban a keresztcsatolás **$0.5\%$ alatt** marad.

**Honnan ered ez a maradék csatolás? (Másodrendű elasztikus jacking levezetése):**
Fejtsük Taylor-sorba a heave-elem elmozdulását a két kerék elmozdulása szerint a statikus munkapont körül:

$$\delta_h(z_L, z_R) = \frac{z_L}{MR_{h,L}} + \frac{z_R}{MR_{h,R}} + \frac{1}{2}\kappa_{h,L} z_L^2 + \frac{1}{2}\kappa_{h,R} z_R^2 + \mathcal{O}(z^3) \tag{V3-2.19}$$

ahol $\kappa_h = -\frac{MR_h'}{MR_h^2}$ a Motion Ratio görbületéből eredő másodrendű együttható. Szimmetrikus tengely ($MR_{h,L} = MR_{h,R}, \kappa_{h,L} = \kappa_{h,R} = \kappa_h$) és tiszta roll-gerjesztés ($z_L = +z, z_R = -z$) esetén az elsőrendű tagok pontosan kiesnek, a **másodrendű páros tagok azonban összeadódnak**:

$$\delta_{h,\text{parazita}}(\varphi) = \kappa_h z^2 = \frac{1}{4}\kappa_h T^2 \varphi^2 \tag{V3-2.20}$$

Ez a **másodrendű elasztikus jacking (*2nd-order elastic jacking*)**: mivel $\delta_{h,\text{parazita}}$ páros függvénye $\varphi$-nek (szimmetrikus parabola a statikus pontban), a jármű **mindkét irányú** dőlése enyhén összenyomja a heave-elemet, ami felfelé emeli a karosszériát! Peixoto (2026, p. 100–101) esetében $\varphi = 1.5^\circ$-nál ez elöl $13.4\text{ N}$, hátul $16.2\text{ N}$ parazita heave-erőt (szemben az $1134\text{ N}$ és $1315\text{ N}$ statikus erővel), azaz mindössze **$+0.2\text{ mm}$** vázemelkedést okoz — ami elhanyagolható a $15\text{ mm}$-es aero-kerethez képest, de jól megkülönböztethető diagnosztikai jel: ha a parazita görbe *páratlan* (lineáris átmenet az origón), az bal–jobb geometriai aszimmetriát jelez, ha *páros* parabola, akkor a tengely szimmetrikus (Peixoto, 2026, Ch. 5.5.1, p. 103).

### 2.4.2 Kombinált rugóút-határok, végállás-ütközők és féltengely-ellenőrzés

Egy szétválasztott futómű egyik legfontosabb biztonsági különbsége a négy-sarkossal szemben, hogy **nincs közös sarki végállás-ütköző (*No Mechanical End-Stop Guarantee*)**: miután a heave-elem elérte a teljes löketét, a kerék roll-irányban továbbra is elmozdulhat, ami lengőkar-, féltengely- vagy gumi–karosszéria ütközést okozhat (Ventura Lecha, 2025, Ch. 3.3.2, p. 39; Peixoto, 2026, Ch. 4.9.1, p. 84).

Két szintű méretezési megközelítés alkalmazható:
1. **Konzervatív szuperpozíciós burkoló (Ventura Lecha, 2025, Table 11, pp. 51–52):** Az elszigetelt szélső esetek (fékezés $10.5\text{ mm}$ + roll $9.6\text{ mm}$ + aero $8.4\text{ mm} = 28.5\text{ mm}$ jounce; fékezési rebound + roll $= -20.7\text{ mm}$) közvetlen összeadása, majd bukkanó-ráhagyással $35\text{ mm}$ jounce / $25\text{ mm}$ rebound ütközésvizsgálati burkoló definiálása.
2. **Fizikai súrlódási ellipszis + $v^2$ aero-skálázás (Peixoto, 2026, Eq. 4.40, Table 4.16, p. 85):** Mivel a maximális fékezés ($n_{x,\max} = 1.80g$, nagy sebességű egyenes végén, $100\text{ km/h}$) és a maximális oldalgyorsulás ($n_{y,\max} = 1.51g$, lassú Skidpad kanyarban, $42\text{ km/h}$, ahol az aero-leszorítóerő csak $1/6$-a a végsebességinak!) nem léphet fel egyszerre, a valós sarki elmozdulást a súrlódási ellipszis mentén kell kiértékelni:
   $$\left(\frac{n_x}{n_{x,\max}}\right)^2 + \left(\frac{n_y}{n_{y,\max}}\right)^2 = 1, \qquad F_{z,\text{aero}}(v) \propto v^2 \tag{V3-2.21}$$
   A 2.3. táblázat mutatja, hogy lassú kanyarok által dominált FS pályán a **tiszta egyenes fékezés** ($30.5\text{ mm}$ sarki út, $35.5\text{ mm}$ heave-elem) a mértékadó eset, nem pedig a kombinált kanyarodás ($20.6\text{ mm}$ sarki út)!

| Üzemállapot ($n_x, n_y$) | Dive / Aero süllyedés [mm] | Roll kerékút [mm] | Teljes külső sarki út [mm] | Heave-elem / Roll-elem löket [mm] |
|---|---:|---:|---:|---:|
| **Egyenes fékezés** ($1.80g, 0.00g$, $100\text{ km/h}$) | **30.5** | 0.0 | **30.5** (mértékadó) | **35.5** / 0.0 (határ: 50 / $\pm 25$) |
| **Kombinált fékezés** ($1.16g, 1.16g$) | 8.7 | 11.4 | 20.1 | 19.8 / 10.9 |
| **Kombinált bekormányzás** ($0.90g, 1.31g$) | 7.8 | 12.8 | 20.6 | 19.0 / 12.4 |
| **Tiszta Skidpad** ($0.00g, 1.51g$, $42\text{ km/h}$) | 3.6 | **14.8** | 18.5 | 15.6 / **14.3** |

*2.3. táblázat: Külső első kerék és modális elemek elmozdulása a súrlódási ellipszis mentén sebesség-skálázott aerodinamikai terheléssel (Peixoto, 2026, Table 4.16, p. 85 alapján).*

#### Gyakorlati végállás-ütköző, féltengely-kihúzódás és ütközés-ellenőrzési protokoll
Mivel egy kombinált nagysebességű kerékvető-ütésnél a külső kerék elérheti a $z_{\max} = z_{h,\max} + z_{r,\max}$ határt (pl. $38\text{–}45\text{ mm}$), négy kötelező mechanikai ellenőrzés szükséges:
1. **Progresszív felütőgumi (*bump-stop*) a heave- és roll-elemen:** A Multimatic $75\text{ mm}$-es heave-löketéből $10\text{ mm}$-t puha progresszív poliuretán (PU) felütőgumi számára kell fenntartani (Ventura Lecha, 2025, p. 66), a roll-elem pedig $\pm 25\text{–}37\text{ mm}$ végén viseli a saját ütközőjét — extrém esetben a bellcrank vázra ütköző, elasztomerrel bélelt mechanikus végállása védi a gömbfejeket a kifordulástól.
2. **Féltengely-kihúzódás (*driveshaft plunge*) és CV-csuklószög:** A teljes kombinált $(z_{\text{jounce}}, z_{\text{rebound}}, \delta_{\text{steer}})$ sarokpontokban ellenőrizni kell a tripod/CV csukló axiális mozgását ($\Delta L_{\text{shaft}} \le \Delta L_{\text{plunge,max}} - 3\text{ mm}$) és a csuklószöget ($\beta_{\text{CV}} \le \beta_{\text{max}} - 2^\circ$, tipikusan $\le 18^\circ\text{–}20^\circ$).
3. **Gömbcsukló-elfordulási tartalék (*misalignment angle*):** Minden lengőkar- és pushrod-csuklónál legalább $+3^\circ$ tartalék szükséges a kombinált végállásban.
4. **3D CAD dinamikus ütközésvizsgálat (Peixoto, 2026, Ch. 7.1.2, Fig. 7.3, pp. 140–141):** Minimális elfogadható dinamikus hézag $\ge 3\text{ mm}$ (Peixoto modelljén a két legszűkebb pont a heave-elem és a bal bellcrank közötti **$2.5\text{ mm}$** teljes kirugózáskor, valamint az első felső lengőkar és a motorház közötti **$3.0\text{ mm}$** teljes berugózáskor — minden későbbi revízió első ellenőrzési pontjai!).

![V3-2.1. ábra](../figures/fig_v3_2_1.png)

**V3-2.1. ábra:** Mechanikus szétválasztott futómű kinematikai elemzése: (a) 6-MR görbék ($MR_h(z_w)$, $MR_r(\varphi)$ és egyéni roll-MR görbeformálás); (b) másodrendű elasztikus jacking parabola és szétválasztási hatásfok ($\eta_{\text{dec}} > 98.5\%$); (c) egykerekes gerjesztés bal/jobb szimmetria-ellenőrzése; (d) sebesség-skálázott ($v^2$) kombinált súrlódási ellipszis kerékút-burkolója a naiv lineáris összeggel összevetve.

![V3-2.2. ábra](../figures/fig_v3_2_2.png)

**V3-2.2. ábra:** Mechanikus szétválasztás mélyelemzése: (a) a kétlépcsős 3D Newton–Raphson pushrod-kényszer konvergenciája ($< 10^{-10}$); (b) külső *anti-tension* szerkezet nulla-átmeneti karakterisztikája (ideális vs. $0.5\text{ mm}$ holtsáv vs. $150\text{ N}$ előfeszítés és $\tanh$ simítás); (c) egyéni roll-MR görbeformálás ($\alpha_{MR} > 0$ vs. $\alpha_{MR} < 0$) hatása az elasztikus jackingre és a dinamikus LLTD-eltolásra.

---

## 2.5 Fejezet-összefoglaló

1. Mechanikus roll–heave szétválasztásnál a két rugó–csillapító elem a bal és jobb himbakar (vagy $80\text{ mm}$ csapágytávolságú lépcsős tengely) **között** feszül; 4WD elektromos FS autón a felső **pushrod** elrendezés elkerüli az agymotor-ütközést és gyors futamközi állítást ad.
2. A kétirányú roll-terhelést külső lebegő gyűrűs *anti-tension* szerkezet (zéró előfeszítés és $<0.05\text{ mm}$ hézag kötelező a holtsáv/erőugrás ellen, $L_{\text{bush}}/(2e) > 2.5\,\mu_{\text{bush}}$ akadásvédelemmel, $\tanh(\varphi/\varphi_\epsilon)$ szimulációs simítással) vagy integrált Multimatic roll-damper alakítja tiszta nyomássá.
3. A **3D Rodrigues + 2-lépcsős Newton–Raphson** kinematikai megoldó analitikus Jakobival 3–4 iteráció alatt gépi pontosságú 6-MR görbéket ad; a virtuális munka elve a **$K_w = 2K_h / MR_h^2$**, **$K_{\varphi,\text{susp}} = K_r T^2 / MR_r^2$** és $MR_h \ge 2 w_{\text{tot}}/S$ összefüggéseket adja, míg a független $L_H / L_R$ karhossz feloldja a pushrod-pozíció alapkonfliktusát.
4. Az egyéni roll-$MR$ görbeformálás ($\alpha_{MR} > 0$) lágyítja a terhelt külső kereket (csökkentve a jackinget) és kedvező dinamikus $\text{LLTD}$-eltolást ad fékezés/gyorsítás közben; a kombinált rugóút-ütközéseket a súrlódási ellipszis mentén, progresszív felütőgumival és féltengely-kihúzódási ellenőrzéssel kell lezárni.

---

### Fejezet-specifikus irodalomjegyzék
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 3.7–3.8, 4.3, 4.5.4, 4.9.1, 5.3–5.5, 7.1.2).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 3.1–3.3, 5.1.3, 5.2.4–5.2.5, 6.2, 8.1.2).
- **Xu, H., Xu, J., Cui, X., Zhou, Y., Sun, X., & Wang, Z. (2025).** Handling stability analysis of decoupling suspension for formula racing. *Bulletin of the Polish Academy of Sciences: Technical Sciences*, 73(3), e153829 (Sec. 2.1–2.3, Tables 3–4).
