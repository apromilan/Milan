# 0. RÉSZ — BEVEZETÉS ÉS MODÁLIS ALAPOK

# 1. fejezet: Modális alapok, a négy-sarkos futómű korlátai és a szétválasztott / hidraulikus futóművek taxonómiája
*(Modal Foundations, Four-Corner Limits and Taxonomy of Decoupled & Hydraulic Suspensions)*

> **Kereszthivatkozások és folytonosság:** Jelen fejezet az **I. kötet** (1.1.3. alfejezet: FS szabályzati peremfeltételek; 6.3. alfejezet: 2-rugós vs. 3-rugós alapok; 7.1. alfejezet: ARB és Z-bar működési elve) és a **II. kötet** (1.3. alfejezet: Merevség–Rugalmasság *Sweet Spot*; 8.1. és 9.1. alfejezetek: merevségi és csillapítási architektúrák bevezetése) elméleti eredményeire épít. A gumiabroncs-mechanika, a biciklimodell és a konvencionális terhelésátadás alapegyenleteit nem ismételjük meg; a teljes fókusz arra irányul, hogy **mi változik meg és milyen új tervezési terek nyílnak meg**, amikor elhagyjuk a hagyományos négy-sarkos (*four-corner*) futóművet.
>
> **Jelölés- és konvenció-normalizálás:** A szétválasztott és hidraulikus futóművek szakirodalma eltérő koordinátarendszereket és áttétel-definíciókat alkalmaz. Jelen kötetben minden levezetést és szakirodalmi képletet maradéktalanul az I–II. kötet egységes **ISO 8855 jobbsodrású rendszerére** ($+X$ előre, $+Y$ balra, $+Z$ felfelé; dőlés/roll $\varphi$ az $X$-tengely körül, bólintás/pitch $\theta$ az $Y$-tengely körül, legyezés/yaw $\psi$ a $Z$-tengely körül; áttételi viszony $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$; relatív csillapítási tényező $\zeta$) transzformálunk:
> - *Peixoto (2026):* eredetileg $X$ keresztirányú, $Y$ hosszirányú, $\xi$ csillapítási tényező, $MR = \Delta z_w / \Delta x_s$ (megegyezik a mi $MR$-ünkkel) $\to$ jelen kötetben ISO $(X,Y,Z)$ és $\zeta$.
> - *Ventura Lecha (2025):* eredetileg $\theta$ a roll, $\varphi$ a pitch (felcserélve az ISO-hoz képest), és reciprok $MR_{\text{VL}} = \Delta x_s / \Delta z_w = 1/MR$ $\to$ jelen kötetben $\varphi$ = roll, $\theta$ = pitch, és $MR = \Delta z_w / \Delta x_s$ ($K_w = K_s / MR^2$).
> - *Carlomagno (2020):* eredetileg $[x_{FR}, x_{FL}, x_{RR}, x_{RL}]^T$ keréksorrend $\to$ jelen kötetben egységesen $\mathbf{z}_w = [z_{FL}, z_{FR}, z_{RL}, z_{RR}]^T$.
> - *Xu et al. (2025):* eredetileg ADAMS/Car koordináták ($+X$ hátra, $+Y$ jobbra) $\to$ jelen kötetben ISO $(+X\text{ előre}, +Y\text{ balra}, +Z\text{ felfelé})$.

---

## 1.1 Fizikai intuíció: miért eleve kompromisszumos minden négy-sarkos futómű?

Egy versenyautó futóművének egyszerre két, egymásnak feszülő fizikai feladatot kell megoldania: (1) az aerodinamikai platform (hasmagasság, *rake*, dőlésszög) szigorú stabilizálását a leszorítóerő és a nyomásközéppont ($\text{CoP}$) megőrzése érdekében, valamint (2) a négy gumiabroncs kontaktfolt-terhelésének ($F_z$) kis szórású ($\sigma_{F_z}$) megtartását egyenetlen aszfalton és kerékvetőkön (Carlomagno, 2020, Ch. 1.1, p. 9; II. kötet 1.3. alfejezet).

Egy hagyományos négy-sarkos (*four-corner*) futóműben mind a négy keréknél egyetlen sarokrugó és egyetlen sarok-lengéscsillapító reagál minden kerékmozgásra. Mivel a jármű négy kereke valójában négy, fizikailag teljesen eltérő szerepű **futómű-módust** (*suspension modes*) gerjeszt — **függőleges lengést (*heave*)**, **bólintást (*pitch*)**, **dőlést (*roll*)** és **átlós csavarodást (*warp* / *articulation*)** —, a sarok-elemek beállítása matematikai szükségszerűséggel összecsatolja ezeket a módusokat:

1. **Heave (szimmetrikus berugózás):** Mind a négy kerék azonos fázisban mozdul el a vázhoz képest. Ez viseli a jármű statikus súlyát és a sebesség négyzetével növő aerodinamikai leszorítóerőt ($F_{z,\text{aero}} \propto v^2$). Nagy leszorítóerejű Formula Student (FS) és formula-versenyautókon merev heave-módus szükséges a hasmagasság-vesztés (*aero squat*) és a diffúzor-áramlásleválás elkerülésére (Peixoto, 2026, Ch. 2.4.1, p. 26; Carlomagno, 2020, Ch. 1.1, p. 10).
2. **Pitch (bólintás):** Az első és a hátsó tengely kerekei egymással ellentétes fázisban mozdulnak el fékezéskor (*dive*) és gyorsításkor (*squat*). Versenyautón az aerodinamikai $\text{CoP}$-vándorlás korlátozása miatt merev, jól csillapított pitch-módus a cél, míg közúti autón a kényelmes úthullám-elnyelés miatt lágy pitch kívánatos (Carlomagno, 2020, Ch. 1.1, p. 11).
3. **Roll (oldaldőlés):** A bal és jobb oldali kerekek ellentétes fázisban mozdulnak el kanyarodáskor. A kerékdőlés-veszteség (*camber loss*) és az aerodinamikai oldaldőlési veszteség korlátozása miatt merev, lineáris és szimmetrikus roll-módus, valamint az első–hátsó roll-merevség elosztásával ($\text{LLTD}$) precízen hangolható egyensúly szükséges (Peixoto, 2026, Ch. 2.4.2, p. 26).
4. **Warp (átlós csavarodás / artikuláció):** Az egyik átló kerekei (pl. $FL$ és $RR$) felfelé, a másik átlóéi ($FR$ és $RL$) lefelé mozdulnak el. Ideálisan sík pályán a warp-módus egyáltalán nem gerjesztődik; kizárólag útegyenetlenségek, kerékvetők és dőlt kanyarátmenetek (*banking*) hozzák létre. **Az ideális warp-módus teljesen szabad ($K_{\text{warp}} \to 0$)**, hogy a négy kerék egyenlőtlen talajon is egyenletesen ossza meg a függőleges terhelést, és kanyarodás közbeni kerékvető-áthaladáskor ne borítsa fel az első–hátsó tapadási egyensúlyt (Carlomagno, 2020, Ch. 1.1, p. 11).

A hagyományos négy-sarkos futómű alapvető tragédiája, hogy a négy független fizikai követelményt mindössze két sarok-rugóval, (esetleg) két stabilizátorral (ARB) és két sarok-csillapítóval próbálja kielégíteni. A következőkben szigorú lineáris algebrával és energiamegmaradással bizonyítjuk e kompromisszum egzakt matematikai határait.

---

## 1.2 Négy-módusú dekompozíció, a Fontdecaba-mátrix és az Ortiz-osztályozás

### 1.2.1 Ortogonális $4\times 4$-es modális bázistranszformáció és a Fontdecaba-mátrix

Jelölje $\mathbf{z}_w = [z_{FL}, z_{FR}, z_{RL}, z_{RR}]^T$ a négy kerék vázhoz viszonyított függőleges berugózási vektorát (pozitív = berugózás), és $\mathbf{F}_w = [F_{FL}, F_{FR}, F_{RL}, F_{RR}]^T$ a kerekeken ébredő függőleges rugóerők vektorát. A négy ortogonális modális koordinátát — $\mathbf{q}_m = [q_h, q_p, q_r, q_w]^T$ (heave, pitch, roll, warp) — a normalizált, szimmetrikus Hadamard-típusú ortogonális transzformációs mátrix ($\mathbf{T}_m$) definiálja (Fontdecaba, 2002; Carlomagno, 2020, Ch. 1.3.1, Eq. 1.1, p. 26 — a mi $[FL, FR, RL, RR]$ sorrendünkre normalizálva):

$$\mathbf{q}_m = \mathbf{T}_m \mathbf{z}_w, \qquad \mathbf{T}_m = \frac{1}{2}\mathbf{H}_4 = \frac{1}{2} \begin{bmatrix} 1 & 1 & 1 & 1 \\ 1 & 1 & -1 & -1 \\ 1 & -1 & 1 & -1 \\ 1 & -1 & -1 & 1 \end{bmatrix} \tag{V3-1.1}$$

Mivel $\mathbf{T}_m^T = \mathbf{T}_m$ és $\mathbf{T}_m^T \mathbf{T}_m = \mathbf{I}_4$, a transzformáció energiatartó (ortogonális), így az általánosított modális erők vektora $\mathbf{Q}_m = \mathbf{T}_m \mathbf{F}_w$, a kerékoldali ($\mathbf{K}_w$) és modális ($\mathbf{K}_m$) merevségi mátrixok közötti pontos kapcsolat pedig:

$$\mathbf{F}_w = \mathbf{K}_w \mathbf{z}_w \iff \mathbf{Q}_m = \mathbf{K}_m \mathbf{q}_m, \qquad \mathbf{K}_w = \mathbf{T}_m^T \mathbf{K}_m \mathbf{T}_m = \frac{1}{4}\mathbf{H}_4 \mathbf{K}_m \mathbf{H}_4 \tag{V3-1.2}$$

*Megjegyzés a konvenció-fordításról:* Carlomagno (2020, Eq. 1.1, p. 26) a nem normalizált $\mathbf{H}_4$ mátrixszal dolgozik, ahol $\mathbf{H}_4^{-1} = \frac{1}{4}\mathbf{H}_4$ jelenik meg a kifejezés előtt. Az ortogonális $\mathbf{T}_m = \frac{1}{2}\mathbf{H}_4$ használata azért előnyösebb, mert közvetlenül megőrzi a rugalmas potenciális energia alakját ($V = \frac{1}{2}\mathbf{z}_w^T \mathbf{K}_w \mathbf{z}_w = \frac{1}{2}\mathbf{q}_m^T \mathbf{K}_m \mathbf{q}_m$).

**1. eset — Szimmetrikus első–hátsó futómű (ideális Fontdecaba-mátrix):**
Ha a négy módus teljesen független és elöl–hátul szimmetrikus, akkor $\mathbf{K}_m = \operatorname{diag}(K_H, K_P, K_R, K_X)$ (ahol $K_H, K_P, K_R, K_X$ a keréksíkra redukált heave, pitch, roll és warp merevségek). Egy hagyományos, szimmetrikus négy-sarkos futóműnél ($K_w$ sarok-kerékmerevség + $K_{\text{ARB},w}$ kerékre redukált stabilizátor-merevség) a modális merevségi mátrix (Carlomagno, 2020, Eq. 1.2, p. 26):

$$\mathbf{K}_{m,\text{4-sarkos}} = \begin{bmatrix} K_w & 0 & 0 & 0 \\ 0 & K_w & 0 & 0 \\ 0 & 0 & K_w + 2 K_{\text{ARB},w} & 0 \\ 0 & 0 & 0 & K_w + 2 K_{\text{ARB},w} \end{bmatrix} \tag{V3-1.3}$$

Ebből azonnal leolvasható két alapvető fizikai kötöttség: (i) $K_H \equiv K_P = K_w$, valamint (ii) **$K_X \equiv K_R = K_w + 2 K_{\text{ARB},w}$**, azaz egy hagyományos futóműben **a warp-merevség hajszálpontosan megegyezik a roll-merevséggel**! Minden alkalommal, amikor keményebb stabilizátorral csökkentjük a dőlést, pontosan ugyanannyival rontjuk el az egyenetlen útfelületi kerék-követést.

Ezzel szemben egy ideális, zéró warp-merevségű ($K_X = 0$) összekapcsolt rendszernél $\mathbf{K}_{m,\text{ideal}} = \operatorname{diag}(K_w,\, K_w,\, K_w + 2 K_{\text{ARB},w},\, 0)$. Visszatranszformálva a kerékoldali mátrixba ($\mathbf{K}_w = \mathbf{T}_m \mathbf{K}_m \mathbf{T}_m$), egyetlen kerék ($z_{FL} = z$, többi kerék rögzített) bukkanó-merevsége a diagonális elemből adódik (Carlomagno, 2020, Eq. 1.4, p. 27):

$$K_{w,\text{1-kerék}} = \frac{1}{4}\left(K_H + K_P + K_R + K_X\right) \tag{V3-1.4}$$

- Hagyományos négy-sarkos + ARB rendszerben ($K_X = K_R$):
  $$K_{w,\text{1-kerék}}^{\text{4-sarkos}} = \frac{1}{4}\left(K_w + K_w + (K_w + 2 K_{\text{ARB},w}) + (K_w + 2 K_{\text{ARB},w})\right) = K_w + K_{\text{ARB},w} \tag{V3-1.5}$$
- Zéró warp-merevségű ($K_X = 0$) rendszerben azonos heave, pitch és roll merevség mellett:
  $$K_{w,\text{1-kerék}}^{\text{warp-free}} = \frac{1}{4}\left(K_w + K_w + (K_w + 2 K_{\text{ARB},w}) + 0\right) = \frac{3}{4}K_w + \frac{1}{2}K_{\text{ARB},w} \tag{V3-1.6}$$

**Kvantitatív következtetés:** Pusztán a warp-módus szabaddá tételével ($K_X = 0$) egyetlen kerék bukkanón ébredő ütésmerevsége **25%-kal (ARB nélkül) és akár 50%-kal (domináns ARB esetén)** csökken — miközben a jármű heave-, pitch- és roll-merevsége egyetlen százalékot sem gyengül!

**2. eset — Aszimmetrikus első–hátsó merevség (valós versenyautó-általánosítás):**
Valós Formula Student és sportautókon az első ($F$) és hátsó ($R$) tengely merevsége eltér a tömegeloszlás, az aerodinamikai $\text{CoP}$ és a kívánt $\text{LLTD}$ miatt. Ekkor a modális mátrix blokk-diagonális szerkezetet vesz fel, amelyben megjelennek a heave–pitch és a roll–warp keresztcsatolási tagok (Carlomagno, 2020, App. A.2, Eq. A.5–A.7, p. 128):

$$\mathbf{K}_m = \begin{bmatrix} K_{H,(F+R)} & K_{H,(F-R)} & 0 & 0 \\ K_{P,(F-R)} & K_{P,(F+R)} & 0 & 0 \\ 0 & 0 & K_{R,(F+R)} & K_{R,(F-R)} \\ 0 & 0 & K_{X,(F-R)} & K_{X,(F+R)} \end{bmatrix} \tag{V3-1.7}$$

ahol a szimmetrikus $(h,p)$ blokk és az antiszimmetrikus $(r,w)$ blokk **egymástól pontosan elválik** (zéró $2\times 2$-es off-diagonális blokkok), az elemek pedig hagyományos futóműnél:
$$K_{H,(F\pm R)} = \frac{1}{2}(K_{w,F} \pm K_{w,R}), \qquad K_{R,(F\pm R)} = K_{X,(F\pm R)} = \frac{1}{2}\Big[(K_{w,F} + 2 K_{\text{ARB},F}) \pm (K_{w,R} + 2 K_{\text{ARB},R})\Big] \tag{V3-1.8}$$

A blokk-struktúra kulcsfontosságú következménye: a **heave–pitch** csatolás az első és hátsó tengely merevség-különbségéből ($K_{w,F} \neq K_{w,R}$), a **roll–warp** csatolás pedig az első és hátsó roll-merevség eltéréséből fakad. Ha viszont egy központi hidraulikus vagy mechanikus emelőkarral $K_X \to 0$-t valósítunk meg, akkor a jobb alsó blokkban a warp-sor és -oszlop eltűnik, így az aszimmetrikus $\text{LLTD}$ megőrzése mellett is megszűnik az átlós bukkanó-érzékenység.

### 1.2.2 Az Ortiz-féle kerékpár-összekapcsolási mátrix

Minden passzív mechanikus vagy hidraulikus kétkerekes összekapcsolás két alapvető működési típusra bontható (Ortiz, idézi Carlomagno, 2020, Ch. 1.1, Table 1, p. 12):
- **Anti-szinkron (*anti-synchronous*) összekapcsolás (Z-bar elv):** az azonos fázisú (*in-phase*) kerékmozgást merevíti, az ellentétes fázisút szabadon hagyja.
- **Anti-oppozíciós (*anti-oppositional*) összekapcsolás (U-bar elv):** az ellentétes fázisú (*out-of-phase*) kerékmozgást merevíti, az azonos fázisút szabadon hagyja.

Az 1.1. táblázat összefoglalja, hogy a hat lehetséges kerékpár-összekapcsolás mely futómű-módusokat merevíti, és melyeket hagyja érintetlenül.

| Összekapcsolt kerékpár | Kapcsolás típusa | Heave ($q_h$) | Pitch ($q_p$) | Roll ($q_r$) | Warp ($q_w$) | Tipikus mérnöki megvalósítás |
|---|---|:-:|:-:|:-:|:-:|---|
| **Keresztirányú** ($FL\leftrightarrow FR$, $RL\leftrightarrow RR$) | U-bar (anti-oppozíciós) | — | — | **Merevít** | **Merevít** | Hagyományos stabilizátor (ARB) |
| **Keresztirányú** ($FL\leftrightarrow FR$, $RL\leftrightarrow RR$) | Z-bar (anti-szinkron) | **Merevít** | **Merevít** | — | — | 3. elem (Heave-rugó / Z-bar, F1, FS) |
| **Hosszirányú** ($FL\leftrightarrow RL$, $FR\leftrightarrow RR$) | U-bar (anti-oppozíciós) | — | **Merevít** | — | **Merevít** | Anti-pitch rúd (UGent Racing, FRIC pitch-ág) |
| **Hosszirányú** ($FL\leftrightarrow RL$, $FR\leftrightarrow RR$) | Z-bar (anti-szinkron) | **Merevít** | — | **Merevít** | — | Citroën 2CV, Allison torziós rúd, Moulton Hydragas |
| **Átlós** ($FL\leftrightarrow RR$, $FR\leftrightarrow RL$) | U-bar (anti-oppozíciós) | — | **Merevít** | **Merevít** | — | **Ideális warp-szabad roll/pitch csatolás** (pl. Kinetic H2 hidraulikus megfelelője) |
| **Átlós** ($FL\leftrightarrow RR$, $FR\leftrightarrow RL$) | Z-bar (anti-szinkron) | **Merevít** | — | — | **Merevít** | Ritka (csak warp-merevítésre, nem kívánatos versenyautón) |

*1.1. táblázat: Az Ortiz-féle kétkerekes összekapcsolási mátrix (Carlomagno, 2020, Ch. 1.1, p. 12 alapján, ISO modális bázisban).*

Az 1.1. táblázat mély fizikai üzenete, hogy **egyetlen tengelyen belüli** (keresztirányú) elemekkel a Heave–Pitch pár elválasztható a Roll–Warp pártól, de a **Roll és a Warp elválasztása kizárólag az első és a hátsó tengely összekapcsolásával** (hosszirányú vagy átlós mechanikus/hidraulikus kapcsolattal) lehetséges!

---

## 1.3 A négy-sarkos futómű matematikai korlátai: merevségi határ és a feltörhetetlen csillapítási egyenlőség

Vizsgáljunk egyetlen tengelyt (nyomtáv $T$), amelynek két oldalán azonos, kerékre redukált $k = K_w$ merevségű sarokrugók és $c_h$ (kerékenkénti!) csillapítási tényezőjű sarok-lengéscsillapítók működnek, kiegészítve egy $K_{\text{ARB}} \ge 0$ dőlésmerevségű passzív stabilizátorral (Peixoto, 2026, Ch. 4.10.1–4.10.3, pp. 87–91).

Kis dőlésszögek ($\varphi_w$) és tengelyszintű heave-elmozdulás ($z_w$) mellett a bal és jobb kerék relatív berugózása (ISO 8855 rendszerben, $+Y$ balra, pozitív $\varphi_w$ bal oldal berugózása):

$$d_L = z_w + \frac{T}{2}\varphi_w, \qquad d_R = z_w - \frac{T}{2}\varphi_w \tag{V3-1.9}$$

### 1.3.1 A merevségi alsó határ ($K_{\varphi,\text{susp}} \ge \frac{1}{4} K_h T^2$)

A két sarokrugó és a stabilizátor összes rugalmas potenciális energiája:

$$V = \frac{1}{2}k d_L^2 + \frac{1}{2}k d_R^2 + \frac{1}{2}K_{\text{ARB}}\varphi_w^2 = \frac{1}{2}(2k)z_w^2 + \frac{1}{2}\left(\frac{1}{2}k T^2 + K_{\text{ARB}}\right)\varphi_w^2 \tag{V3-1.10}$$

Bevezetve a tengelyszintű heave-merevséget ($K_h = 2k = 2 K_w$, amellyel $k = K_h / 2$), a mechanikai tengelyszintű roll-merevség (Nm/rad egységben):

$$K_{\varphi,\text{susp}} = \frac{1}{4} K_h T^2 + K_{\text{ARB}}, \qquad \text{mivel } K_{\text{ARB}} \ge 0 \implies \boxed{K_{\varphi,\text{susp}} \ge \frac{1}{4} K_h T^2} \tag{V3-1.11}$$

**Fizikai jelentés:** A $(K_h, K_{\varphi,\text{susp}})$ síkon a négy-sarkos futómű kizárólag a $T^2/4$ meredekségű origón átmenő egyenes **feletti** zárt félsíkba juthat el (Peixoto, 2026, Ch. 4.10.2, Fig. 4.7, p. 88). Ha az aerodinamikai hasmagasság-követelmény nagy $K_h$-t kényszerít ki, miközben a mechanikai tapadás mérsékelt roll-gradienst igényel, a sarokrugók önmagukban **túlteljesítik** a kívánt roll-merevséget, és az egyenlet fizikailag megvalósíthatatlan **negatív stabilizátort** ($K_{\text{ARB}} < 0$) követelne!

> **Konkrét Formula Student számpélda (Peixoto, 2026, Table 4.20, p. 89):**
> Egy $T = 1.20\text{ m}$ nyomtávú ($T^2/4 = 0.36\text{ m}^2$) aero-FS autón a hasmagasság-keret elöl $K_{h,F} = 68.3\text{ N/mm}$, hátul $K_{h,R} = 82.8\text{ N/mm}$ tengelyszintű heave-merevséget követel. Egy négy-sarkos futómű sarokrugói önmagukban $429.0\text{ Nm/}^\circ$ (elöl) és $520.0\text{ Nm/}^\circ$ (hátul) roll-merevséget adnak, ami **48%-kal, ill. 79%-kal túllépi** a $0.94^\circ/g$ roll-gradienshez szükséges $290\text{ Nm/}^\circ$-os célértéket. A cél eléréséhez elöl $-139.1\text{ Nm/}^\circ$, hátul $-230.1\text{ Nm/}^\circ$ *negatív* ARB kellene — ami passzív négy-sarkos futóművel lehetetlen. (Csak szigorúbb, $<0.67^\circ/g$ első / $<0.58^\circ/g$ hátsó roll-cél esetén lépne be a rendszer a pozitív ARB tartományba.)

### 1.3.2 A feltörhetetlen csillapítási egyenlőség ($c_\varphi = \frac{1}{2} c_h T^2$)

Míg a merevségi korlát egy *egyenlőtlenség* (az ARB egy irányban tágítja a teret), a csillapítási oldalon **nincs korrigáló elem** — nincs a gyakorlatban elterjedt passzív „anti-roll damper” egy négy-sarkos futóműben (Peixoto, 2026, Ch. 4.10.3, p. 89). A két sarok-lengéscsillapító Rayleigh-féle disszipációs függvénye:

$$\mathcal{D} = \frac{1}{2}c_h \dot{d}_L^2 + \frac{1}{2}c_h \dot{d}_R^2 = \frac{1}{2}(2 c_h)\dot{z}_w^2 + \frac{1}{2}\left(\frac{1}{2}c_h T^2\right)\dot{\varphi}_w^2 \tag{V3-1.12}$$

Ebből következik a négy-sarkos futómű **feltörhetetlen csillapítási egyenlősége**:

$$\boxed{c_\varphi = \frac{1}{2} c_h T^2} \qquad \left(\text{vagy tengelyszintű } C_h = 2 c_h \text{ jelöléssel: } c_\varphi = \frac{1}{4} C_h T^2\right) \tag{V3-1.13}$$

> **Kritikus figyelmeztetés a 2-es szorzóról a szakirodalomban:** Peixoto (2026, Eq. 4.43, p. 89) a *kerékenkénti* heave-csillapítást ($c_h$) használja, ezért $c_\varphi = \frac{1}{2} c_h T^2$. Ventura Lecha (2025, Ch. 3.2.3, p. 37) viszont a *tengelyszintű* heave-csillapítást ($c_{wH} = 2 c_h$) írja fel, ezért nála $c_{wR} = c_{wH} T^2 / 4$ szerepel. A két egyenlet fizikailag **teljesen azonos**!

**Miért ez a szétválasztott futómű legerősebb, célfüggvény-független érve?**
Mivel $c_\varphi = \frac{1}{2} c_h T^2$ egzakt egyenlőség, egy négy-sarkos futómű a $(\zeta_h, \zeta_\varphi)$ csillapítási síkon **egyetlen egydimenziós görbére van bezárva**, míg egy szétválasztott futómű a **teljes kétdimenziós tartományt** bejárja! Ezt két független FS 7-DOF esettanulmány is drámaian igazolja:
- **Alulcsillapított roll + túlcsillapított kerék-ugrálás (Peixoto, 2026, Ch. 4.10.3, pp. 89–90):** Azonos heave-csillapítás mellett ($c_{h,F} = 1.80\text{ kNs/m}$) a négy-sarkos elrendezés a roll-módust mindössze **$\zeta_\varphi = 0.17$**-en hagyja ($f_\varphi = 6.64\text{ Hz}$, erősen lengő dőlésválasz!), miközben az egyik kerék-ugrálási módus már **$\zeta_{\text{hop}} = 1.74$**-re túlcsillapítottá válik. Ezzel szemben a roll–heave szétválasztott elrendezés ugyanazon a járművön **$\zeta_h = 0.46$, $\zeta_p = 0.43$, $\zeta_\varphi = 0.46$** értékeket ér el úgy, hogy minden kerék-ugrálási módus a kritikus határ ($\zeta_{\text{hop}} < 1$) alatt marad.
- **Túlcsillapított roll + rossz lépcsőválasz (Ventura Lecha, 2025, Ch. 3.2.3, Tables 6–7, pp. 37–38):** Egy másik, kisebb $I_{xx} = 14.5\text{ kg}\cdot\text{m}^2$ tehetetlenségű FS autón (CAT16x) a heave/pitch-re optimált négy-sarkos beállítás ($\zeta_h = 0.87, \zeta_p = 0.84$) a roll-módust $\zeta_\varphi = 1.08$-ra túlcsillapítja, míg a roll-ra optimált négy-sarkos beállítás ($\zeta_\varphi = 0.61$) a heave/pitch-et $\zeta_h = 0.49$-re rontja. A szétválasztott rendszer egyidejűleg megvalósítja a $(\zeta_h, \zeta_p, \zeta_\varphi) = (0.87, 0.84, 0.61)$ optimumot.

Ráadásul a négy-sarkos futóműben az első/hátsó roll-csillapítás elosztása ($c_{\varphi,F}/c_{\varphi,R}$) rögzítve van a heave-csillapítások arányához, így **elveszik a tranziens kanyarbejárati/kijárati $\text{LLTD}(t)$ független hangolásának szabadságfoka** (lásd 5. fejezet).

![V3-1.1. ábra](../figures/fig_v3_1_1.png)

**V3-1.1. ábra:** A négy-sarkos futómű matematikai korlátai: (a) az elérhető $(K_h, K_{\varphi,\text{susp}})$ merevségi sík ($T = 1.20\text{ m}$) a negatív ARB zónával és a Formula Student első ($68.3\text{ N/mm}$, $290\text{ Nm/}^\circ$) és hátsó ($82.8\text{ N/mm}$, $290\text{ Nm/}^\circ$) munkapontokkal; (b) a 7-DOF $(\zeta_h, \zeta_\varphi)$ csillapítási sík a négy-sarkos 1D kényszergörbével és a szétválasztott 2D tartománnyal (Peixoto, 2026 alapján).

---

## 1.4 Szétválasztott és hidraulikus futómű-architektúrák teljes taxonómiája

A modális szétválasztás mélysége és a közvetítő közeg (mechanikus rudazat vs. hidraulikus folyadék) alapján öt fő architektúra-osztályt különböztetünk meg.

### 1.4.1 Mechanikus szétválasztott architektúrák

1. **Három-elemű (*3-Element*) futómű (sarokrugók + 3. heave-elem + ARB):**
   A hagyományos négy sarokrugó és ARB mellett tengelyenként egy harmadik, csak szimmetrikus berugózásra aktiválódó heave rugó–csillapító (Z-bar elv) kerül beépítésre (pl. Formula 1, LMP1, TU Brno Dragon 8). Előnye, hogy nagy sebességnél függetlenül merevíti a heave/pitch módust; hátránya a megnövekedett tömeg (pl. TU Brno Dragon 8 két tengelyének összes tömege $9.70\text{ kg}$ volt; Urban, idézi Peixoto, 2026, Ch. 2.6, p. 31), a sarok-csillapítók megmaradó csatolása és a nagy alkatrészszám.
2. **Teljesen szétválasztott 2-módusú (*Roll–Heave Decoupled*) mechanikus architektúrák:**
   Elhagyják a sarokrugókat és a hagyományos ARB-t: tengelyenként **egyetlen központi heave-elem** (heave + pitch) és **egyetlen központi roll-elem** (roll) látja el az összes rugózási és csillapítási feladatot. Két fő konstrukciós családja alakult ki:
   - **Aszimmetrikus himbakaros (*Asymmetric Bellcrank*) elrendezés:** Két párhuzamos forgástengelyű, aszimmetrikus himbakar között a heave-rugóstag vízszintesen (azonos oldali bekötésekkel), a roll-rugóstag pedig átlósan (egyik oldalon felül, másikon alul bekötve) helyezkedik el (Peixoto, 2026, Ch. 2.5.3; Ventura Lecha, 2025, Ch. 3.1). Mivel a roll-elem bal és jobb kanyarban ellentétes irányba mozdul, a csavarrugó kizárólagos nyomó igénybevételéhez vagy külső ***anti-tension* szerkezet**, vagy integrált kétirányú roll-csillapító (pl. Multimatic) szükséges. Sikeres FS példák: TU Brno Dragon 9 ($6.20\text{ kg}$ — $3.5\text{ kg}$ tömegmegtakarítás a 3-elemű Dragon 8-hoz képest!), BCN eMotorsport CAT17x, FSFEUP, Running Snail, Lions Racing, municHMotorsport, FS Team Lausanne; közúti szupersportautó-példa a **Mercedes-AMG One** (Peixoto, 2026, Ch. 2.6, pp. 30–33; Carlomagno, 2020, Ch. 1.2.1, p. 16).
   - **Lépcsős tengelyes (*Stepped-Shaft*) elrendezés:** A hagyományos lapos himbakarokat egy-egy kétkarú, vázra csapágyazott lépcsős tengely váltja ki, amely közvetlenül működteti a vízszintes (pitch/heave) és a ferde (roll) rugóstagot (Xu et al., 2025, Sec. 2.1, pp. 2–3). Előnye a kompakt síkbeli elrendezés és a nagyon alacsony ($0.04\text{–}0.06\text{ mm}$) kinematikai keresztcsatolás; hátránya a lépcsős tengely torziós/hajlító merevségi igénye.
   - **T-bar / Z-bar és Anti-Pitch-Bar kiegészítések:** A hosszirányú pitch-merevítésre egyes FS csapatok (pl. UGent Racing) mechanikus *anti-pitch* rudat alkalmaznak, míg a warp lágyítására T-bar kapcsolható az első és hátsó ARB közé — utóbbi azonban tömeg- és helyigénye miatt ritka FS-ben (Peixoto, 2026, Ch. 2.4.4, p. 27; Ventura Lecha, 2025, Fig. 24, p. 31).

### 1.4.2 Hibrid folyadék–mechanikai és hidraulikusan összekapcsolt (*HIS*) architektúrák

A négy módus (különösen a **roll és a warp**) teljes szétválasztásához az első és a hátsó tengelyt össze kell kapcsolni. Mechanikus rudazattal ez a karosszéria teljes hosszán átfutó csuklóláncot igényelne (mint a korai Citroën 2CV vagy Allison torziós összekapcsolása), ami nagy súlyú és nehezen csomagolható. A **hidraulikusan összekapcsolt futóművek (*Hydraulic Interconnected Suspensions — HIS*)** a merev rudazatot vékony, flexibilis vagy merev csővezetékekben áramló hidraulikaolajjal helyettesítik (Carlomagno, 2020, Ch. 1.2.2–1.2.3, pp. 17–25):

1. **Pitch-síkú hidropneumatikus rendszerek (Moulton Hydragas):** Azonos oldal első és hátsó munkahengereit cső köti össze egy nitrogén-membrános gázakkumulátorral. Pitch és warp esetén az olaj akadálytalanul átáramlik az első és hátsó kamra között (lágy pitch/warp), míg heave és roll esetén az olaj összenyomja a gázakkumulátort (merev heave/roll).
2. **Roll-síkú passzív HIS — Tenneco Kinetic KDSS és H2:**
   - **KDSS (*Kinetic Dynamic Suspension System*):** Két kettős működésű munkahengerrel és akkumulátorral hidraulikusan összeköti az első és hátsó ARB-t. Sík úton kanyarodva az olaj nem áramlik (az ARB-k teljes merevséggel működnek), míg átlós warp-gerjesztésnél az olaj átáramlik elölről hátulra, **kikapcsolva az ARB-ket** és drasztikusan megnövelve a kerék-artikulációt (Carlomagno, 2020, Ch. 1.2.3, pp. 20–21).
   - **Kinetic H2:** Két oldal-szimmetrikus hidraulikus kör, 4 kettős működésű kerék-munkahenger, 10 csillapító szelep és 2 nitrogén-akkumulátor. A statikus súlyt hagyományos rugók viselik, míg a H2 kör roll-módusban az akkumulátorokba és roll-szelepekbe kényszeríti az olajat (magas roll-merevség és roll-csillapítás), pitch és warp módusban viszont az olaj csak a kamrák között kering (zéró extra warp-merevség!). A dugattyúrúd térfogat-aszimmetriája miatt heave-módusban kis többlet-térfogatáram jut az akkumulátorba (Carlomagno, 2020, Ch. 1.2.3, pp. 22–23).
3. **Szemi-aktív HIS — McLaren Proactive Chassis Control (PCC):** A Tenneco H2 továbbfejlesztése 4 gázakkumulátorral és elektronikusan vezérelt mágnesszelepes tűszelepekkel (pl. McLaren 720S), amelyek folyamatosan hangolják a nyomó/húzó csillapítást a lágy warp-módus megőrzése mellett (Carlomagno, 2020, p. 24). *(Megjegyzés: Formula Studentben az aktív/szemi-aktív rendszerekre a T2.2.1 legalacsonyabb állású hasmagasság-szabálya vonatkozik, a legtöbb csapat azonban a szabályzati egyszerűség és tömeg miatt passzív HIS-t épít.)*
4. **Hibrid folyadék–mechanikai architektúrák (Smith–Walker KCM, Carlomagno 2020 központi úszó emelőkar):**
   A négy kerék hidraulikus munkahengereiből érkező olaj egy központi egységben mechanikus mechanizmust (Smith & Walker *Kinematic Constraint Mechanism — KCM*, vagy Carlomagno 2020 két tengelyes heave/pitch egysége + központi úszó emelőkarja) hajt meg. A központi úszó emelőkar (*central floating lever arm*) egyszerre biztosítja a **zéró warp-merevséget** és a karhossz-aránnyal ($a/b$) fokozatmentesen állítható első–hátsó roll-merevség elosztást ($\text{LLTD}$) (Carlomagno, 2020, Ch. 2.1 & App. A.2.2, pp. 39–48, 129).
5. **4-módusú passzív HIS versenyautókban — AMZ ETH Zürich FS, Zapletal, Fontdecaba, F1 FRIC:**
   - **AMZ ETH Zürich (2017 Formula Student):** A legismertebb FS megvalósítás! A pushrodok négy hidraulikus munkahengert hajtanak, amelyek csöveken keresztül egy központi, négy kettős működésű hengerből álló egységbe továbbítják az olajat. Ez három lineáris levegős rugó–csillapító elemet működtet a **heave, pitch és roll** módusokra, a warp-módust pedig egy központi emelőkar teszi szabaddá (egyúttal beállítva a roll-balanszt), míg a nagyfrekvenciás abroncs-eredetű warp-oszcillációt egy dedikált **rotációs warp-csillapító** fojtja el (Carlomagno, 2020, Ch. 1.2.3, pp. 19–20; Ventura Lecha, 2025, Fig. 24, p. 31).
   - **F1 FRIC (*Front-Rear Interconnected Suspension*, 2013–2014) és WRC/Dakar HIS:** A Mercedes W05 és a Red Bull F1 autók hidraulikus első–hátsó összekapcsolással merevítették a pitch-módust az aerodinamikai hasmagasság-ablak stabilizálására (2014-ben az FIA mozgó aerodinamikai eszközként betiltotta, ahogy a WRC/Dakar HIS-t is 2006-ban; Carlomagno, 2020, pp. 24–25).

| Architektúra-osztály | Függetlenül hangolható módusok | Warp-viselkedés ($K_{\text{warp}}$) | Első–hátsó csatolás | Tipikus FS tömegváltozás ($\Delta m$ vs. 4-sarkos) | Fő erősség | Fő gyengeség / valós veszteség |
|---|---|---|---|---|---|---|
| **1. Hagyományos 4-sarkos + ARB** | Heave (korlátos), Roll ($\ge \frac{1}{4}K_h T^2$) | Magas ($K_{\text{warp}} \equiv K_{\text{roll}}$) | Nincs (csak $K_{\text{ch}}$-n át) | Referencia ($0\text{ kg}$) | Egyszerű, kis súrlódás, gyors szerelés | $c_\varphi = \frac{1}{2}c_h T^2$ csillapítási béklyó; kemény warp |
| **2. 3-elemű (4 sarok + 3. heave + ARB)** | Heave/Pitch (felfelé), Roll (felfelé) | Magas | Nincs | $+1.5\text{–}3.5\text{ kg}$ | Független aero-heave merevítés | Nagy tömeg/alkatrészszám; csatolt roll-csillapítás |
| **3. 2-módusú mechanikus decoupled** (Bellcrank / Stepped-shaft) | Heave+Pitch (teljes), Roll (teljes, $\zeta_h \perp \zeta_\varphi$) | Mérsékelt ($K_{w,1\text{k}} = \frac{1}{4}(K_h+K_r)$) | Nincs | $-3.5\text{ kg}$ (vs. 3-elemű) / $+0.8\text{–}1.5\text{ kg}$ (vs. 4-sarkos) | Független $\zeta_h, \zeta_\varphi$, kompakt síkban, nincs olajkör | Függőleges csomagolás (kilátás!), compliance-érzékeny bellcrank, csuklósúrlódás |
| **4. Hibrid folyadék–mechanikai** (KCM / központi úszókar) | Heave, Pitch, Roll, Warp (4 módus) | **Szabad ($K_{\text{warp}} \approx 0$)** | Hidraulikus | $+2.0\text{–}4.0\text{ kg}$ | Teljes 4-módus + mechanikus rugók (kisebb termikus drift) | Tömítéssúrlódás, $\beta_{\text{eff}}$ és $\alpha_{\text{air}}$ légtelenítés, csomagolás |
| **5. 4-módusú passzív HIS** (AMZ / H2 / FRIC) | Heave, Pitch, Roll, Warp (teljes 4 módus) | **Szabad ($K_{\text{warp}} \approx 0$)** + rotációs warp-damper | Hidraulikus | $+2.5\text{–}4.5\text{ kg}$ | Maximális elméleti modális szabadság, progresszív $\text{N}_2$ rugó | Légtelenítés, tömítéssúrlódás, termikus drift, 250–370 bar csúcsnyomás, kavitáció |

*1.2. táblázat: A futómű-architektúrák összehasonlító taxonómiája Formula Student szemszögből (Carlomagno, 2020; Peixoto, 2026; Ventura Lecha, 2025; Xu et al., 2025 adatai alapján).*

![V3-1.2. ábra](../figures/fig_v3_1_2.png)

**V3-1.2. ábra:** Futómű-architektúrák rendszerszintű elvi kapcsolási vázlata: (a) 4-sarkos + ARB; (b) 2-módusú mechanikus szétválasztás (aszimmetrikus bellcrank + *anti-tension* / lépcsős tengely); (c) roll-síkú Kinetic H2 kétkörös HIS; (d) 4-módusú AMZ / hibrid központi úszókaros HIS, színkódolt modális erőfolyamokkal.

---

## 1.5 Járműosztály-skálázás: sportautó / SUV vs. 250 kg-os Formula Student prototípus

A hidraulikus összekapcsolt futóművek szakirodalmának jelentős része — így Carlomagno (2020) `SportCar` referenciamodellje, a Tenneco Kinetic H2/KDSS és a McLaren PCC is — nagyméretű, **$1400\text{–}2200\text{ kg}$-os** közúti sportautókra vagy terepjárókra vonatkozik. E paraméterek közvetlen átvétele egy **$\sim 250\text{–}280\text{ kg}$-os** (pilótával együtt) Formula Student versenyautóra súlyos méretezési hibákhoz vezet.

Az 1.3. táblázat összeveti Carlomagno (2020, Table 3.1, pp. 53–55) nagyteljesítményű sportautó-modelljét egy tipikus aero-FS prototípussal (Peixoto, 2026; Ventura Lecha, 2025), és bemutatja a hidraulikus komponensek fizikai skálázási törvényeit.

| Paraméter | Referencia sportautó (Carlomagno, 2020 `SportCar`) | Tipikus aero-FS prototípus (Peixoto, 2026 / Ventura Lecha, 2025) | Skálázási arány (FS / Sportautó) | Hidraulikus tervezési következmény FS-ben |
|---|---|---|---|---|
| **Teljes tömeg ($m$) / Rugózott ($m_{SM}$)** | $1554.2\text{ kg}$ / $1360\text{ kg}$ | $250\text{–}280\text{ kg}$ / $210\text{–}224\text{ kg}$ | $\sim 1/6$ | $6\times$ kisebb statikus kerékterhelés ($F_z \approx 650\text{ N}$ vs. $3800\text{ N}$) |
| **Tengelytáv ($L$) / Nyomtáv ($T$)** | $2740\text{ mm}$ / $1678\text{–}1691\text{ mm}$ | $1530\text{–}1560\text{ mm}$ / $1180\text{–}1220\text{ mm}$ | $\sim 0.56$ / $\sim 0.71$ | Rövidebb hidraulikus csövek ($L_{\text{pipe}} \downarrow \Rightarrow I_H, R_H \downarrow$), szűkebb csomagolás |
| **Súlypontmagasság ($h_{CG}$)** | $456\text{ mm}$ | $270\text{–}300\text{ mm}$ | $\sim 0.62$ | Kisebb roll-nyomaték, de $1.6\text{–}2.0g$ csúcs $a_y$ + magas aero-terhelés |
| **Ride frekvencia ($f_{r,F} / f_{r,R}$)** | $1.72 / 2.04\text{ Hz}$ | $3.3\text{–}3.6 / 3.4\text{–}4.7\text{ Hz}$ | $\sim 2\times$ | Szűkebb $f_{\text{unsprung}}/f_r \approx 5$ frekvencia-elválás $\to$ kötöttebb csillapítási plafon |
| **Roll-gradiens / Teljes $K_\varphi$** | $2.55^\circ/g$ / $2915\text{ Nm/}^\circ$ | $0.94^\circ/g$ / $580\text{–}1165\text{ Nm/}^\circ$ | $\sim 1/3$ | Kisebb abszolút nyomaték, de magasabb fajlagos szögfrekvencia ($f_\varphi \approx 5.5\text{–}8.7\text{ Hz}$) |
| **Használható kerékút ($\Delta z_w$)** | $\pm 70\text{–}90\text{ mm}$ | $\pm 25\text{–}30\text{ mm}$ | $\sim 1/3$ | Kisebb löket $\Rightarrow$ kis elmozdított olajtérfogat ($\Delta V = A_p \Delta x$) |
| **Munkahenger dugattyúfelület ($A_p$)** | $\sim 700\text{–}1200\text{ mm}^2$ ($d_p \approx 30\text{–}40\text{ mm}$) | $\sim 150\text{–}350\text{ mm}^2$ ($d_p \approx 14\text{–}21\text{ mm}$) | $\sim 1/3\text{–}1/4$ | Azonos üzemi nyomáshoz ($P_{\text{sys}} \approx 20\text{–}40\text{ bar}$) kis átmérőjű hengerek kellenek |
| **Akkumulátor gáztérfogat ($V_0$)** | $\sim 250\text{–}500\text{ cm}^3$ | $\sim 30\text{–}80\text{ cm}^3$ | $\sim 1/6\text{–}1/8$ | **Kritikus érzékenység:** $1\text{ cm}^3$ bennrekedt levegő ($\alpha_{\text{air}}$) FS-ben $6\text{–}8\times$ nagyobb merevségvesztést okoz! |

*1.3. táblázat: Sportautó (Carlomagno, 2020) és Formula Student prototípus (Peixoto, 2026; Ventura Lecha, 2025) paraméter- és hidraulikus skálázási összevetése.*

**A skálázás rejtett csapdája Formula Studentben:** Míg a kerékterhelés $6\times$-osan csökken, a hidraulikus tömítések súrlódása ($F_{\text{seal}} \propto d_p$, nem pedig $d_p^2$!) csak $\sim 2\times$-esen csökken! Így a **súrlódás/kerékterhelés arány ($F_{\text{seal}}/F_z$) egy FS autón $2.5\text{–}3\times$ rosszabb**, mint egy sportautón, és a kis olajtérfogat miatt a tömlőtágulás ($\beta_{\text{hose}}$) és a minimális légtelenítési hiba ($\alpha_{\text{air}}$) sokkal nagyobb relatív merevség- és fázishibát okoz (lásd 4. és 7. fejezet).

---

## 1.6 Valós veszteségek és Formula Student szabályzati keretrendszer

Egyetlen szétválasztott vagy hidraulikus architektúra sem szünteti meg a fizikai kompromisszumokat — **áthelyezi** őket a járműdinamikai csatolásból a mechanikai és folyadékmechanikai realizáció területére (Peixoto, 2026, Ch. 2.5.3, p. 30). A III. kötet minden további fejezetében számszerűsítendő fő valós veszteségforrások:
1. **Csukló- és tömítéssúrlódás (*stiction & seal friction*):** extra gömbfejek, *anti-tension* vezetékek vagy hidraulikus dugattyútömítések hiszterézist és kis amplitúdójú *stick-slip* tapadásvesztést okoznak.
2. **Szerkezeti és folyadék-rugalmasság (*compliance & bulk modulus*):** a himbakarok, vázbekötések ($K_{\text{attach}}$), flexibilis tömlők ($\beta_{\text{hose}}$) és bennrekedt levegő ($\alpha_{\text{air}}$) soros rugóként lerontják a névleges modális merevséget.
3. **Kavitáció és kerékvető-nyomáscsúcsok:** hidraulikus rendszereknél a nagysebességű húzóütem $P < P_{\text{vap}}$ kavitációt, a kerékvető-ütés pedig $250\text{–}370\text{ bar}$-os tranziens nyomáscsúcsokat kelthet.
4. **Termikus drift:** a 22 km-es Endurance során melegedő olaj viszkozitásesése ($\eta_{\text{oil}}(T)$) és a nitrogén hőtágulása ($\Delta P_{\text{gas}} \propto \Delta T_{\text{gas}}$) eltolja a hasmagasságot és a csillapítást.

### 1.6.1 Formula Student szabályzati követelmények (FS Rules 2026 v1.1)

A szétválasztott és hidraulikus futóművek tervezését szigorú szabályzati korlátok (Peixoto, 2026, Ch. 2.7, pp. 33–35) határolják be, amelyeket az 1.4. táblázat foglal össze:

| Szabálypont | Előírás lényege (FS Rules 2026 v1.1) | Specifikus következmény szétválasztott (*Decoupled*) és hidraulikus (*HIS*) futóművekre |
|---|---|---|
| **T2.2 (T2.2.1)** *Ground Clearance* | Min. **$30\text{ mm}$** statikus hasmagasság pilótával (kivéve abroncsok); aktív rendszernél a legalacsonyabb állítható pozícióban mérve. | Hidraulikus gázakkumulátornál a hideg/meleg termikus drift nem csökkentheti a hasmagasságot $30\text{ mm}$ alá; aktív/szemi-aktív HIS-nél a legalsó állásnak is meg kell felelnie. |
| **T2.5 (T2.5.1)** *Suspension* | Működőképes első és hátsó futómű lengéscsillapítókkal; **$\ge 50\text{ mm}$** használható kerékút, amelyből **$\ge 25\text{ mm}$ berugózás (*jounce*)** pilótával. | **Kritikus szétválasztottnál:** mivel nincs sarok-ütköző, a kombinált heave + roll löketet úgy kell méretezni, hogy mind párhuzamos heave-ben, mind egykerekes próbán igazolható legyen a $\ge 25\text{ mm}$ jounce és $\ge 50\text{ mm}$ teljes út ütközés nélkül! |
| **T2.9 (T2.9.1–3)** *Wheelbase, Track & Rollover* | $L \ge 1525\text{ mm}$; kisebb nyomtáv $\ge 75\%$ a nagyobbnak; felborulási stabilitás igazolása az **IN7** billentőteszten. | A központi heave/roll/hidraulikus egységek függőleges csomagolása nem emelheti meg kritikusan a $h_{CG}$-t és nem akadályozhatja a pilóta kilátását (orrkúp-sablon szabály!). |
| **T3.4 (T3.4.4)** *Additive Manufacturing* | Kormány-, fék- és futóműalkatrészek nem készülhetnek anizotróp additív eljárással (pl. hobbi FDM); additív gyártás csak igazolt izotróp szilárdság (pl. fém SLM/DMLS utókezeléssel) esetén engedélyezett. | Topológia-optimalizált aszimmetrikus bellcrankoknál és hidraulikus elosztóblokkoknál (*manifold*) kötelező a CNC forgácsolás (pl. 7075-T6) vagy igazolt izotróp fém 3D-nyomtatás. |
| **T10 (T10.1–10.2)** *Critical Fasteners* | Kritikus kötőelemek: min. **M4, 8.8 acél** (ISO 4017/4014/4762), **pozitív biztosítás** (drótbiztosítás, sasszeg, önzáró anya $\le 80^\circ\text{C}$, DIN 980, biztosítólemez; ragasztó/előfeszítés önmagában tilos!), min. 2 menet túlnyúlás; minden gömbfej/csukló **kettős nyírásban (*double shear*)** vagy biztosító alátéttel/csavarfejjel elfogva (T10.2.5). | Aszimmetrikus bellcrankok, *anti-tension* szerkezetek és lépcsős tengelyek megnövelt csuklószáma miatt minden extra csuklónál kötelező a kettős nyírás / elfogás és pozitív biztosítás; nagynyomású hidraulikus akkumulátoroknál a nyomástartó edényekre és tömlőrögzítésekre vonatkozó biztonsági igazolás is szükséges. |
| **IN7 (IN7.1.3)** *Tilt Test* | **$60^\circ$-os billentőpadon** nem történhet **semmilyen folyadékszivárgás**, és mind a négy keréknek a billentőfelületen kell maradnia. | **HIS-nél sorsdöntő gépátvételi szűrő:** a hidraulikus körök, csatlakozók, légtelenítő csavarok és munkahenger-tömítések $60^\circ$-os dőlés és üzemi előtöltés alatt abszolút szivárgásmentesek kell legyenek; a lágy warp-módus ugyanakkor segíti mind a 4 kerék kontaktusának megőrzését. |

*1.4. táblázat: Formula Student Rules 2026 (v1.1) kulcsszabályainak leképezése szétválasztott és hidraulikus futóművekre (Peixoto, 2026, Ch. 2.7, pp. 33–35 alapján).*

---

## 1.7 Fejezet-összefoglaló

1. A négy futómű-módus (Heave, Pitch, Roll, Warp) az ortogonális $\mathbf{T}_m = \frac{1}{2}\mathbf{H}_4$ mátrixszal egzaktul szétbontható. Hagyományos négy-sarkos + ARB futóműben **$K_{\text{warp}} \equiv K_{\text{roll}}$**; a warp-módus szabaddá tétele ($K_X = 0$) **25–50%-kal csökkenti** az egykerekes bukkanó-merevséget a többi módus gyengítése nélkül.
2. Egy négy-sarkos futómű merevségben a **$K_{\varphi,\text{susp}} \ge \frac{1}{4} K_h T^2$** félsíkra, csillapításban pedig a feltörhetetlen **$c_\varphi = \frac{1}{2} c_h T^2$** egydimenziós görbére szorul — ez a szétválasztott architektúrák célfüggvény-független matematikai létjogosultsága.
3. A 2-módusú mechanikus rendszerek (bellcrank / stepped-shaft) tengelyen belül tökéletesen szétválasztják a heave/pitch és a roll módust, míg a **roll és a warp szétválasztása** az Ortiz-mátrix értelmében első–hátsó (hibrid vagy 4-módusú hidraulikus) összekapcsolást igényel.
4. A sportautó-skálájú ($1554\text{ kg}$) HIS-megoldások $\sim 250\text{ kg}$-os FS autóra való leskálázása drasztikusan felerősíti a tömítéssúrlódás, a légtelenítési hiba ($\alpha_{\text{air}}$) és a szabályzati megfelelés (T2.5, T10, IN7) jelentőségét.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 1.1–1.3.1, Ch. 3.2.1, App. A.2).
- **Dixon, J. C. (1996).** *Tires, Suspension and Handling* (2nd ed.). SAE International (Ch. 4.10).
- **Guiggiani, M. (2014).** *The Science of Vehicle Dynamics.* Springer (Ch. 8.8).
- **Kőfalusi, P. (2014).** *Futómű rendszerek mechatronikája.* TÁMOP-4.1.2 (3.4.4, 3.6.2. alfejezet).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 2.4–2.7, Ch. 4.10).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 3.1–3.3).
- **Xu, H., Xu, J., Cui, X., Zhou, Y., Sun, X., & Wang, Z. (2025).** Handling stability analysis of decoupling suspension for formula racing. *Bulletin of the Polish Academy of Sciences: Technical Sciences*, 73(3), e153829 (Sec. 1–2.1).
