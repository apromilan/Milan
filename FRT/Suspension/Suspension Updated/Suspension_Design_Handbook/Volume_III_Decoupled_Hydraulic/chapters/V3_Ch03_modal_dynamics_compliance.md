# 3. fejezet: 7-DOF modális dinamika, soros gumiabroncs-korlátok és szerkezeti rugalmassági keret (*Compliance Budget*)
*(7-DOF Modal Dynamics, Series Tire Limits and Structural Compliance Budget)*

> **Kereszthivatkozások és folytonosság:** Az 1-DOF/2-DOF negyedautó-rezgéstan, a soros gumiabroncs-merevség alapegyenlete ($K_r = K_w K_{\text{tire}}/(K_w + K_{\text{tire}})$), a váz torziós merevségének ($K_{\text{ch}}$) 2-csomópontos modellje és az általános *Compliance Budget* hierarchia az **I. kötet 3.2., 5.1–5.2. és 8.1. alfejezeteiben**, valamint a **II. kötet 5.1–5.2. alfejezeteiben** már szerepel. Jelen fejezet kifejezetten a **szétválasztott futóművek teljes 7-DOF modális dinamikáját**, a véges $K_{\text{tire}}$ miatti **modális csillapítási plafont ($\zeta_h \le 0.52$)**, a **warp-jellegű kerék-ugrálási csillapítás kockázatát**, valamint a **merevség-vezérelt bellcrank-tervezést és zárt alakú monocoque bekötési rugalmassági keretet** vezeti le.
>
> **Konvenció-normalizálás:** Minden mátrixot és tehetetlenségi nyomatékot az egységes ISO 8855 rendszerbe transzformálunk ($+X$ előre $\to$ roll $\varphi$, $I_{xx}$; $+Y$ balra $\to$ pitch $\theta$, $I_{yy}$; $+Z$ felfelé $\to$ heave $z$). Peixoto (2026) eredetileg $I_{yy}$-nel jelöli a roll és $I_p$-vel a pitch tehetetlenséget, Ventura Lecha (2025) pedig $\theta$-val a rollt és $\varphi$-vel a pitchet; ezeket jelen fejezetben következetesen ISO jelölésre és $\zeta$ csillapítási tényezőre fordítottuk.

---

## 3.1 Fizikai intuíció: miért kevés a negyedautó-modell szétválasztott futóműnél?

Egy hagyományos négy-sarkos futómű előzetes hangolásához gyakran elegendő a 2-DOF negyedautó-modell (I. kötet 8.1.2. alfejezet), mivel minden sarok azonos elven reagál minden módusra. Egy roll–heave szétválasztott futóműnél azonban a negyedautó-modell **vak a rendszer lényegére**: nem látja sem a roll-módus független rugóját és csillapítóját, sem a négy rugózatlan kerék közötti antiszimmetrikus (roll- és warp-jellegű) csatolást.

A teljes viselkedés feltárásához **7 szabadságfokú (7-DOF) teljes járműmodellre** van szükség: 3 rugózott módus ($z$ heave, $\theta$ pitch, $\varphi$ roll) + 4 rugózatlan sarki tömeg ($z_{u,FL}, z_{u,FR}, z_{u,RL}, z_{u,RR}$). A 7-DOF modell két olyan kritikus fizikai jelenséget tár fel, amelyet az 1-DOF közelítés teljesen elfed:
1. Nagy leszorítóerejű FS autón a merev heave-rugók miatt a rugózott ($3.4\text{–}3.6\text{ Hz}$) és a rugózatlan ($17.6\text{–}18.8\text{ Hz}$) sajátfrekvenciák aránya mindössze $\sim 5:1$ (szemben a közúti autók $8\text{–}12:1$ arányával). Emiatt a gumiabroncs soros rugalmassága **abszolút fizikai plafont szab a modális csillapításra ($\zeta_h \le 0.52$)** — a tankönyvi $\zeta = 0.70$ elérhetetlen!
2. A szétválasztott architektúrában a négy kerék-ugrálási módus kettészakad: a szimmetrikus párokat a heave-damper, az antiszimmetrikus (különösen a **warp-jellegű kerékvető-módust**) viszont **kizárólag a roll-damper ($c_\varphi$) csillapítja**.

---

## 3.2 Blokk-diagonális 7-DOF modális dinamika ($\mathbf{M}, \mathbf{C}, \mathbf{K}$)

### 3.2.1 Általánosított koordináták és a szimmetrikus mátrix-összeállítás

Definiáljuk a 7 elemű általánosított koordinátavektort ISO 8855 rendszerben (Peixoto, 2026, Ch. 4.6.2 & App. C, Eq. C.1–C.5, pp. 73–75, 175–176; Ventura Lecha, 2025, App. A, Eq. 54–58, p. 106):

$$\mathbf{x} = \left[\, z,\; \theta,\; \varphi,\; z_{u,FL},\; z_{u,FR},\; z_{u,RL},\; z_{u,RR} \,\right]^T \tag{V3-3.1}$$

ahol $z$ felfelé, $\theta$ orr-lefelé (fékezési bólintás), $\varphi$ bal-oldal-berugózás irányban pozitív. A tömegmátrix diagonális:

$$\mathbf{M} = \operatorname{diag}\!\left(m_{SM},\; I_{yy},\; I_{xx},\; m_{NSM,F},\; m_{NSM,F},\; m_{NSM,R},\; m_{NSM,R}\right) \tag{V3-3.2}$$

Kis szögelfordulások mellett a négy tengelyszintű relatív deformáció — $\mathbf{d} = [z_{w,F},\; z_{w,R},\; \varphi_{w,F},\; \varphi_{w,R}]^T$ — lineáris leképezéssel adódik $\mathbf{x}$-ből:

$$\mathbf{d} = \mathbf{T}_7 \mathbf{x}, \qquad \mathbf{T}_7 = \begin{bmatrix} 1 & -a & 0 & -\tfrac{1}{2} & -\tfrac{1}{2} & 0 & 0 \\ 1 & b & 0 & 0 & 0 & -\tfrac{1}{2} & -\tfrac{1}{2} \\ 0 & 0 & 1 & -\tfrac{1}{T_F} & \tfrac{1}{T_F} & 0 & 0 \\ 0 & 0 & 1 & 0 & 0 & -\tfrac{1}{T_R} & \tfrac{1}{T_R} \end{bmatrix} \tag{V3-3.3}$$

A rugalmas potenciális energia ($V$) és a Rayleigh-féle disszipációs függvény ($\mathcal{D}$) kvadratikus alakjából (a heave-tagok előtti $2$-es szorzó azért jelenik meg, mert $K_{w,F/R}$ és $c_{h,F/R}$ *kerékenkénti*, míg $K_{\varphi,F/R}$ és $c_{\varphi,F/R}$ *tengelyszintű* mennyiségek):

$$\mathbf{K} = \mathbf{T}_7^T \operatorname{diag}\!\left(2 K_{w,F},\; 2 K_{w,R},\; K_{\varphi,F},\; K_{\varphi,R}\right)\mathbf{T}_7 + \operatorname{diag}\!\left(0,\; 0,\; 0,\; K_{\text{tire},F},\; K_{\text{tire},F},\; K_{\text{tire},R},\; K_{\text{tire},R}\right) \tag{V3-3.4}$$

$$\mathbf{C} = \mathbf{T}_7^T \operatorname{diag}\!\left(2 c_{h,F},\; 2 c_{h,R},\; c_{\varphi,F},\; c_{\varphi,R}\right)\mathbf{T}_7 \tag{V3-3.5}$$

**A blokk-struktúra szerkezeti bizonyítása:** Kifejtve a $\mathbf{K}$ és $\mathbf{C}$ mátrixok bal felső $3\times 3$-as (rugózott) blokkját:

$$\mathbf{K}_{SM} = \begin{bmatrix} 2(K_{w,F}+K_{w,R}) & -2 K_{w,F} a + 2 K_{w,R} b & 0 \\ -2 K_{w,F} a + 2 K_{w,R} b & 2 K_{w,F} a^2 + 2 K_{w,R} b^2 & 0 \\ 0 & 0 & K_{\varphi,F} + K_{\varphi,R} \end{bmatrix} \tag{V3-3.6}$$

A $z\text{–}\theta$ blokk kizárólag a heave-elemektől ($K_w, c_h$), a $\varphi$ blokk pedig kizárólag a roll-elemektől ($K_\varphi, c_\varphi$) függ — a kettő között **egzaktul zéró csatolás** áll fenn! Ha emellett teljesül a $K_{r,F} a = K_{r,R} b$ feltétel (Peixoto, 2026, Ch. 4.6.3, p. 75: $K_{r,F}/K_{r,R} = 0.863$ vs. $b/a = 0.862$), a heave és a pitch is gyakorlatilag szétcsatolódik.

### 3.2.2 Egzakt állapotteres sajátérték-feladat és a 7 futómű-módus

Mivel a $\mathbf{C}$ csillapítási mátrix nem arányos $\mathbf{M}$-mel és $\mathbf{K}$-val (a gumiabroncsok csillapítatlanok), az egyszerű modális projekció ($\zeta_i \approx C^*_{ii}/(2\sqrt{M^*_{ii} K^*_{ii}})$) $3\text{–}8\%$-kal felülbecsüli a rugózott, és akár $15\%$-kal a kerék-ugrálási csillapítási tényezőket, ráadásul túlcsillapított ($\zeta > 1$) módusokat egyáltalán nem tud kezelni (Peixoto, 2026, Ch. 4.7.2 & App. C, Eq. C.6–C.7, pp. 78, 176). Az egzakt megoldást a 14-dimenziós állapotteres egyenlet adja:

$$\dot{\mathbf{q}} = \mathbf{A}\mathbf{q}, \qquad \mathbf{q} = \begin{bmatrix}\mathbf{x}\\ \dot{\mathbf{x}}\end{bmatrix}, \qquad \mathbf{A} = \begin{bmatrix}\mathbf{0} & \mathbf{I}_7 \\ -\mathbf{M}^{-1}\mathbf{K} & -\mathbf{M}^{-1}\mathbf{C}\end{bmatrix} \tag{V3-3.7}$$

Minden módushoz egy $(\lambda_a, \lambda_b)$ sajátérték-pár tartozik, amelyből a sajátfrekvencia és a csillapítási tényező alul- és túlcsillapított esetben is egzaktul számítható:

$$\omega_{n,i} = \sqrt{\lambda_a \lambda_b}, \qquad \zeta_i = -\frac{\lambda_a + \lambda_b}{2\omega_{n,i}} \tag{V3-3.8}$$

| Módus | Karakter | $f_n$ [Hz] | $\zeta_{\text{egzakt}}$ (névleges) | $\zeta$ ($c_\varphi = 0$) | $\zeta$ ($c_h = 0$) | Domináns csillapítási útvonal |
|---|---|---:|---:|---:|---:|---|
| **1. Pitch** | Rugózott, szimmetrikus | 3.40 | 0.43 | 0.43 | **0.00** | Kizárólag Heave ($c_h$) |
| **2. Heave** | Rugózott, szimmetrikus | 3.57 | 0.46 | 0.46 | **0.00** | Kizárólag Heave ($c_h$) |
| **3. Roll** | Rugózott, antiszimmetrikus | 5.51 | 0.46 | **0.00** | 0.46 | Kizárólag Roll ($c_\varphi$) |
| **4. Wheel hop (warp-jellegű)** | Rugózatlan, elöl–hátul antiszimm. | 17.59 | **0.26–0.29** | **0.00** | 0.26 | **Kizárólag Roll ($c_\varphi$)!** |
| **5. Wheel hop (roll-jellegű)** | Rugózatlan, bal–jobb antiszimm. | 17.77 | 0.33 | **0.00** | 0.33 | Kizárólag Roll ($c_\varphi$) |
| **6. Wheel hop (pitch-jellegű)** | Rugózatlan, elöl–hátul ellentétes | 18.33 | 0.81 | 0.81 | **0.00** | Kizárólag Heave ($c_h$) |
| **7. Wheel hop (in-phase)** | Rugózatlan, szimmetrikus | 18.75 | **0.93** | 0.93 | **0.00** | Kizárólag Heave ($c_h$) |

*3.1. táblázat: A 7-DOF szétválasztott FS modell sajátfrekvenciái és egzakt modális csillapítási tényezői a két csillapítási útvonal külön-külön történő kikapcsolásával (Peixoto, 2026, Tables 4.10, 4.12 & 4.14, pp. 75, 78–79).*

---

## 3.3 Soros gumiabroncs-korlátok, a modális csillapítási plafon és a warp kerék-ugrálási kockázat

### 3.3.1 A gumiabroncs soros merevségi „túlélési hányada” ($\eta_{\varphi,\text{tire}}$)

Mivel a mechanikus roll-rugó sorosan kapcsolódik a gumiabroncs tengelyszintű roll-merevségével ($K_{\varphi,\text{tire}} = \frac{1}{2} K_{\text{tire}} T^2$, pl. $1575\text{ Nm/}^\circ$ tengelyenként Peixoto 2026-nál), a jármű által ténylegesen látott roll-merevség „túlélési hányada” (*series yield*):

$$\eta_{\varphi,\text{tire}} = \frac{K_{\varphi,\text{ax}}}{K_{\varphi,\text{susp}}} = \frac{K_{\varphi,\text{tire}}}{K_{\varphi,\text{susp}} + K_{\varphi,\text{tire}}} \tag{V3-3.9}$$

A roll-gradiens szigorításával $\eta_{\varphi,\text{tire}}$ meredeken zuhan (Peixoto, 2026, Table 4.9, p. 71):
- $1.2^\circ/g$-nél $\eta_{\varphi,\text{tire}} = 88\%$ ($K_{\varphi,\text{susp}} = 218.8\text{ Nm/}^\circ$);
- $0.94^\circ/g$-nél (névleges) $\eta_{\varphi,\text{tire}} = 84\%$ ($289.9\text{ Nm/}^\circ$);
- $0.50^\circ/g$-nél $\eta_{\varphi,\text{tire}} = 71\%$ ($641.1\text{ Nm/}^\circ$ — $+121\%$ mechanikus rugómerevség mindössze $+4\%$ Skidpad leszorítóerőért!);
- $0.40^\circ/g$-nél $\eta_{\varphi,\text{tire}} = 64\%$ ($889.7\text{ Nm/}^\circ$ — a többlet rugómerevség több mint egyharmadát elnyeli a gumiabroncs!).

### 3.3.2 A modális csillapítási plafon ($\zeta_h \le 0.52$)

Ha a heave-csillapítást ($c_h$) növeljük a véges $K_{\text{tire}}$ jelenlétében, a lengéscsillapító fokozatosan **összezárja a rugózatlan és a rugózott tömeget**. A határértékben ($c_h \to \infty$) a teljes autó egyetlen merev testként pattog a csillapítatlan gumiabroncsokon, így a rugózott módusok csillapítási tényezője **maximumot ér el, majd visszaesik nullára** (Peixoto, 2026, Ch. 4.7.1, Fig. 4.3, pp. 76–77):

- **Heave plafon:** $\zeta_{h,\max} = 0.524$ (elöl $c_{h,F} \approx 2.16\text{ kNs/m}$ értéknél).
- **Pitch plafon:** $\zeta_{p,\max} = 0.490$ ($c_{h,F} \approx 2.20\text{ kNs/m}$ értéknél).
- **Kötő korlát a kerék-ugrálástól:** Mielőtt még a heave elérné az $0.524$-es plafont, a legmagasabb kerék-ugrálási módus (*in-phase wheel hop*) már **$c_{h,F} = 1.89\text{ kNs/m}$**-nél eléri a kritikus csillapítást ($\zeta_{\text{hop}} = 1.0$, ahol $\zeta_h = 0.48$). E fölött a kerék már nem követi az útegyenetlenséget, nő a $\sigma_{F_z}$. Ezért a gyakorlati munkapont ($c_{h,F} = 1.80\text{ kNs/m} \Rightarrow \zeta_h = 0.46, \zeta_{\text{hop}} = 0.93$) kényszerből jóval az 1-DOF tankönyvi $0.70$ alatt marad (míg az 1-DOF képlettel számolt „sarki” $\zeta_{\text{corner}} = c_w/(2\sqrt{K_r m_{1}}) = 0.76$ megtévesztően a hagyományos sávba esik!).

### 3.3.3 A warp-jellegű kerék-ugrálási csillapítás kockázata ($c_\varphi$ útvonal)

A 3.1. táblázat legfontosabb gyakorlati figyelmeztetése a **4. módus (*warp-like wheel hop*, $17.59\text{ Hz}$)**: a $c_\varphi = 0$ oszlop egzaktul bizonyítja, hogy egy roll–heave szétválasztott futóműben az antiszimmetrikus kerék-ugrálási módusokat **kizárólag a roll-csillapító ($c_\varphi$)** csillapítja! Névleges beállításon ez a legkevésbé csillapított módus ($\zeta_{\text{warp,hop}} = 0.26\text{–}0.29$), és pontosan ezt gerjeszti minden egyes **egykerekes kerékvető-ütés**. Következésképpen: ha pályateszten lágyítjuk a roll-dampert (pl. esős pályára vagy gyorsabb kanyarbejáratra), kötelező újraellenőrizni a warp kerék-ugrálási csillapítást, különben a kerékvetőkön elpattogó kerék elveszíti a tapadást!

![V3-3.1. ábra](../figures/fig_v3_3_1.png)

**V3-3.1. ábra:** 7-DOF modális dinamikai korlátok (Peixoto, 2026 alapján): (a) modális csillapítási tényezők ($\zeta_{\text{heave}}, \zeta_{\text{pitch}}, \zeta_{\text{hop,max}}$) a kerékre redukált $c_{h,F}$ függvényében a $\zeta_{h,\max} = 0.524$ plafonnal és a $\zeta_{\text{hop}} = 1.0$ határral; (b) a soros gumiabroncs-túlélési hányad ($\eta_{\varphi,\text{tire}}$) és a szükséges $K_{\varphi,\text{susp}}$ a roll-gradiens célérték függvényében.

---

## 3.4 Merevség-vezérelt bellcrank-tervezés és zárt alakú szerkezeti *Compliance Budget*

### 3.4.1 Miért a merevség (és nem a feszültség!) méretezi a szétválasztott bellcrankot?

Mivel a himbakar sorosan helyezkedik el a rugóval és a gumiabronccsal, a kerékre redukált $K_e$ szerkezeti merevség okozta relatív ride-rate veszteség ($p = \Delta K_r / K_r$):

$$\frac{1}{K_{r,\text{eff}}} = \frac{1}{K_r} + \frac{1}{K_e} \implies \boxed{K_e \ge K_r \frac{1 - p}{p}} \tag{V3-3.10}$$

A pushrod bekötési pontra átszámítva (ahol VEM-mel közvetlenül mérjük a lehajlást): $K_{pr} = K_e (F_{pr}/F_w)^2$ (Peixoto, 2026, Ch. 6.1.3, Eq. 6.3–6.5, pp. 117–119). A megengedett veszteség aszimmetrikus: a heave-útvonalra **$p = 1\%$** (szigorú aero-hasmagasság!), a roll-útvonalra **$p = 2\%$** ($0.03^\circ$ roll-növekedés $1.6g$-nél).

Peixoto (2026, Ch. 6.4.5–6.4.7, Tables 6.9–6.11, pp. 128–133) Abaqus VEM- és Brown–Miller fáradásvizsgálata alapvető konstrukciós törvényszerűséget tárt fel a 7075-T6 alumínium szétválasztott bellcrankokról:
- **Szilárdság és fáradás nem mértékadó:** A legterheltebb hátsó-jobb himbakar csúcsfeszültsége $\sigma_{\text{vM}} = 312.6\text{ MPa}$ ($SF = 1.6$ a $503\text{ MPa}$ folyáshatárra; a másik három $155\text{–}185\text{ MPa}$), a Brown–Miller kritikus-síkú fáradási élettartam pedig $1.3\times 10^6\text{–}3.3\times 10^9$ autocross kör (3–6 nagyságrenddel az $585$ körös élettartam-igény felett!).
- **A roll-útvonal rugalmassága szabja meg a tömeget:** Míg a heave-útvonal $4\text{–}7\times$ merevebb a követelménynél ($K = 25\,400\text{–}34\,300\text{ N/mm}$, mindössze $0.15\text{–}0.24\%$ veszteség), addig a **roll-útvonal** ($K = 1854\text{–}2169\text{ N/mm}$) a teljes $2\%$-os keret **$75\text{–}100\%$-át ($1.5\text{–}2.0\%$)** felemészti! Ennek geometriai oka, hogy a heave-elem és a pushrod egy síkban fekszik a csapágynál, míg az eltolt roll-bekötés a himbakar testét **hajlításra és csavarásra** terheli a teljes hosszán (ahol a merevség a keresztmetszet 4. hatványával arányos).

### 3.4.2 Zárt alakú rúd-, végződés- és monocoque bekötési *Compliance Budget*

Castigliano tételével mind a lengőkar- és pushrod-csövek, mind a monocoque bekötési pontok (*pickups*) hozzájárulása a függőleges kerékmerevséghez zárt alakban felírható (Peixoto, 2026, Ch. 7.2–7.3, Eq. 7.2–7.3, pp. 142–146):

$$\frac{1}{K_{\text{links}}} = \sum_j \frac{t_j^2 L_j}{E_j A_j}, \qquad \frac{1}{K_{\text{att}}} = \sum_j \frac{t_j^2}{k_j} \tag{V3-3.11}$$

ahol $t_j$ az egységnyi függőleges kerékerőre jutó erő az $j$-edik rúdban vagy vázbekötésben. A négyzetes $t_j^2$ súlyozás két drámai eredményt ad (3.2. táblázat):
1. **A rudak között a pushrod dominál:** a pushrod egymaga a teljes cső-rugalmasság **86%-át (elöl) és 89%-át (hátul)** adja ($t_{pr} = -1.224$ elöl, $-1.419$ hátul), mert ez a leghosszabb és egyetlen $t_j > 1$ rúd a függőleges erőútban.
2. **A vázbekötéseknél egyetlen pont dominál:** a heave-elemhez közelebbi **bellcrank csapágytartó** a pushrod és a heave-elem összeadódó erőit viseli ($t_j = 2.581$ elöl, $2.774$ hátul), így egymaga a **teljes váz-eredetű ride-rate veszteség 91.2–91.3%-áért felelős**! Mind az 5 lengőkar- és kormányrúd-bekötés együttesen $<5\%$-ot tesz ki.

| Rugalmassági komponens (Heave-út) | Első tengely veszteség [%] | Hátsó tengely veszteség [%] | Domináns alkatrész / Követelmény |
|---|---:|---:|---|
| **Bellcrank** (mért VEM) | 0.25 | 0.25 | Roll-útvonal hajlítás/csavarás a mértékadó ($1.5\text{–}2.0\%$ roll-veszteség) |
| **CFRP rudak** ($16\times 14\text{ mm}$, $EA = 9.60\text{ MN}$) | 0.24 | 0.33 | **Pushrod: 86% (elöl) / 89% (hátul)**; $K_{\text{links}} = 11\,261 / 9356\text{ N/mm}$ |
| **Ragasztott betétek és gömbfejek** | 0.25 | 0.25 | Követelmény: $K_{\text{term}} \ge 10\,732 / 12\,444\text{ N/mm}$ |
| **Monocoque bekötések ($K_{\text{att}}$)** | 1.00 | 1.00 | **Közelibb pivot-tartó: 91.2–91.3%!** Egységes cél: **$19\,400$ / $25\,900\text{ N/mm}$** |
| **Összes ride-rate veszteség** | **1.74%** | **1.83%** | Cél: **$< 2.0\%$** ($f_{r,F}: 3.57 \to 3.54\text{ Hz}$, $\Delta h_{\text{aero}}: +0.3\text{ mm}$) |

*3.2. táblázat: Teljes zárt alakú szerkezeti Compliance Budget a heave erőútra (Peixoto, 2026, Tables 7.4–7.6, pp. 143–145).*

### 3.4.3 Camber- és toe-compliance: a lengőkarcsövek és vázbekötések hatása

A skaláris ride-rate mellett a bekötések és a lengőkarcsövek rugalmassága kerékdőlés- (*camber*) és kerékösszetartás-változást (*compliance steer*) okoz kanyarodás és fékezés alatt:
- **Monocoque bekötések ($k = 19\,400\text{ N/mm}$, Peixoto, 2026, Ch. 7.3.2, pp. 147–149):** A camber-compliance mindössze $0.019^\circ/\text{kN}$ ($0.035^\circ$ $1.6g$-nél — két nagyságrenddel kisebb a $4^\circ$-os kinematikai camber-nyereségnél). A **toe-compliance ($0.0136^\circ/\text{kN}$)** viszont csak $4\times$ kisebb a teljes rugóútra minimalizált kinematikai *bump steernél*, és **$k < 5000\text{ N/mm}$ alatt már felül is múlja azt**! Ezért a toe-compliance a legkisebb tartalékkal rendelkező szerkezeti metrika.
- **CFRP lengőkarcsövek és integrált betétek (Ventura Lecha, 2025, Ch. 7.1.2–7.1.3, pp. 72–75):** A cső keresztmetszetének növelésével a camber/toe-compliance **$A \approx 70\text{ mm}^2$** körül töréspontot mutat ($20\times 16\text{ mm}$ és $17\times 14\text{ mm}$ CFRP csövek, kihajlási $SF \ge 2$). A hagyományos menetes gömbfejek (*rod-end*) helyett közvetlenül a ragasztott betétbe integrált M6 gömbcsuklókkal (előre $\pm 0.1\text{ mm}$ pontossággal méretre vágott csövekkel) jelentősen csökkenthető a menet-rugalmasság, a holtjáték és a kilazulás kockázata.

![V3-3.2. ábra](../figures/fig_v3_3_2.png)

**V3-3.2. ábra:** Szerkezeti *Compliance Budget* elemzés (Peixoto, 2026, Ch. 7.3 alapján): (a) zárt alakú Castigliano ride-rate érzékenység ($K_{r,\text{eff}}$ és relatív veszteség) a monocoque bekötési merevség ($k_{\text{att}}$) függvényében a $19\,400\text{ N/mm}$-es követelménnyel; (b) a heave erőút rugalmassági keretének megoszlása a 91.2%-os pivot-tartó dominancia kiemelésével.

---

## 3.5 Fejezet-összefoglaló

1. A szétválasztott futómű 7-DOF $\mathbf{K}$ és $\mathbf{C}$ mátrixa **blokk-diagonális**: a heave–pitch és a roll módus egzaktul szétválik, a 7 sajátmódus pontos csillapítását a 14-állapotú $\mathbf{A}$ mátrix komplex sajátértékei adják.
2. A véges $K_{\text{tire}}$ és a szűk ($5.1:1$) frekvencia-elválás miatt a modális heave-csillapítás **$\zeta_h \le 0.524$ plafonba ütközik**, és a kerék-ugrálás már $\zeta_h = 0.48$-nál eléri a kritikus csillapítást; a **warp-jellegű kerék-ugrálást kizárólag $c_\varphi$ csillapítja** ($\zeta = 0.26\text{–}0.29$).
3. A szétválasztott bellcrank **merevség-vezérelt** (a roll-útvonal hajlítása/csavarása dominál a $313\text{ MPa}$ feszültség felett); a $<2\%$ ride-rate veszteséghez a rúd-oldalon a pushrod ($86\text{–}89\%$), a vázon pedig a heave-oldali **pivot-tartó ($91.2\text{–}91.3\%$, $k \ge 19.4\text{–}25.9\text{ kN/mm}$)** a döntő, míg bekötés-rugalmasságra a **toe-compliance** a legérzékenyebb.

---

### Fejezet-specifikus irodalomjegyzék
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 4.5.5, 4.6–4.7.3, 6.1.3, 6.4.5–6.4.7, 7.2–7.3, App. C).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 7.1.2–7.1.3, App. A).
