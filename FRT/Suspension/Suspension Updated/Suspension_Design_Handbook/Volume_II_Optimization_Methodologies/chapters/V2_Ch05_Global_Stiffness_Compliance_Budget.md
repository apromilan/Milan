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

![V2-5.1. ábra](../figures/fig_v2_5_1.png)

**V2-5.1. ábra:** A váz csavarási merevségének ($K_{\text{ch}}$) csökkenő hozadék töréspontja (*knee*, $K_{\text{ch}}/K_{\varphi,\text{tot}} \approx 5\text{–}8$) a TLLTD-hangolhatóságra, valamint a tömegkötött Lagrange-optimális *Compliance Budget* szétosztása az alrendszerek között.

---

### Hivatkozott források (5. fejezet)

- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 4 (*Bushings & Deflections*) & Ch. 12 (*Frame Design*).
- **Deakin, A., Crolla, D., Ramirez, J. P. & Hanley, R. (2000):** *The Effect of Chassis Stiffness on Race Car Handling Balance* (SAE Technical Paper 2000-01-3554), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 107–114.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 1.5 (*Body Stiffness*, pp. 15–17) & Ch. 1.10 (*Wheels*, pp. 45–46).
- **OptimumG (2015b):** *OptimumKinematics — Generic FSAE Case Study*, OptimumG LLC — p. 5 (*Compliance Hierarchy*).
- **Thompson, L. L., Herrick, G. P. & Law, E. H. (1998):** *The Effects of Local Spring Perch Flexibility on Suspension Geometry of a Winston Cup Race Car* (SAE Technical Paper 983032), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 77–92.
- **Thompson, L. L., Soni, P. H., Raju, S. & Law, E. H. (1998):** *The Effects of Chassis Flexibility on Roll Stiffness of a Winston Cup Race Car* (SAE 983051 & SAE 983053), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 93–106, 121–134.
