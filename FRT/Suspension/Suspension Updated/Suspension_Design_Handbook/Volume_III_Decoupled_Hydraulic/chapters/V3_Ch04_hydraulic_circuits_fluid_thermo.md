# 4. fejezet: Hidraulikusan összekapcsolt futóművek: körtopológiák, folyadékmechanika és termodinamika
*(Hydraulic Interconnected Suspensions: Circuit Topologies, Fluid Mechanics and Thermodynamics)*

> **Kereszthivatkozások és folytonosság:** A soros rugalmassági lánc elveit az **I. kötet 5.2. alfejezete**, a négy futómű-módus $\mathbf{T}_m$ dekompozícióját és a HIS-architektúrák rendszerszintű taxonómiáját pedig a **III. kötet 1. fejezete** alapozta meg. Jelen fejezet teljes egészében új folyadékmechanikai és termodinamikai elméletet épít fel: a hidraulikus körtopológiáktól és a csatolt mechanikai–hidraulikus differenciálegyenletektől a politróp gázakkumulátorokon és az $R\text{–}I\text{–}C$ impedancia-analógián át a valós nemidealitásokig (kompresszibilitás, tömítéssúrlódás, termikus drift, kavitáció és $250\text{–}370\text{ bar}$-os kerékvető-nyomáscsúcsok).
>
> **Jelölés- és konvenció-normalizálás:** Az I–II. kötettel való ütközésmentesség érdekében (lásd `vol3_nomenclature_addendum.md`): a kettős működésű henger gyűrűs/teljes dugattyú-felületaránya **$\alpha_A = A_a / A_p$** (Carlomagno 2020, p. 29 eredetileg $\beta$-val jelöli, ami nálunk a kompressziós modulus!), az olaj sűrűsége **$\rho_{\text{oil}}$**, dinamikai viszkozitása **$\eta_{\text{oil}}$**, a bezárt levegő térfogathányada **$\alpha_{\text{air}}$**, a gáz politróp kitevője **$n$**, minden nyomás nagybetűs **$P$**, minden térfogat nagybetűs **$V$**.
>
> **Járműosztály-skálázás:** Carlomagno (2020) szimulációs adatai egy **$1554.2\text{ kg}$-os** közúti sportautóra (`SportCar`, $L = 2740\text{ mm}$, $T = 1678\text{–}1691\text{ mm}$) vonatkoznak; minden számszerű hivatkozásnál külön megadjuk a **$\sim 250\text{ kg}$-os Formula Student** autóra való leskálázást.

---

## 4.1 Fizikai intuíció: a hidraulikaolaj mint hajlékony, elágaztatható mechanikus rudazat

Az 1. fejezetben igazoltuk (Ortiz-mátrix), hogy a **roll és a warp módus szétválasztása** kizárólag az első és a hátsó tengely összekapcsolásával lehetséges. A hidraulikusan összekapcsolt futómű (*Hydraulic Interconnected Suspension — HIS*) lényege, hogy a kerekek függőleges sebességét ($\dot{z}_w$) munkahengerek segítségével **térfogatárammá ($Q = A \dot{x}$)** alakítja, majd vékony csővezetékeken át összeadja vagy kivonja a négy sarok áramait.

A rendszer működését négy fizikai alaptörvény kormányozza:
1. **Térfogat-folytonosság:** amelyik módusban a kamrák térfogatváltozásainak előjeles összege zéró (pl. warp-módusban), az olaj zárt hurokban átáramlik a kamrák között anélkül, hogy rugót vagy akkumulátort feszítene ($K_{\text{warp}} \approx 0$).
2. **Nyomás–erő egyensúly:** amelyik módusban az olaj elmozdított térfogata csak egy gázakkumulátorba vagy központi rugós munkahengerbe távozhat (pl. roll-módusban), ott nyomás ($P$) épül fel, amely $\mathbf{F}_w = \mathbf{A}_H^T \mathbf{P}$ szerint visszaállító nyomatékot kelt.
3. **Politróp gázrugózás:** a nitrogéntöltésű akkumulátorok természetes progresszív rugóként ($P V^n = \text{const}$) viselkednek.
4. **Valós nemidealitások:** az olaj és a tömlők véges rugalmassága ($\beta_{\text{eff}}$), a bennrekedt levegő ($\alpha_{\text{air}}$), a tömítéssúrlódás, a cső-tehetetlenség ($I_H$) és a kavitáció szabja meg az elméleti és a valós teljesítmény közötti különbséget.

---

## 4.2 Hidraulikus körtopológiák és csatolt mechanikai–hidraulikus egyenletek

### 4.2.1 Három meghatározó passzív HIS körtopológia

1. **Roll-síkú kétkörös HIS (Tenneco Kinetic H2 és KDSS):**
   A Kinetic H2 két oldal-szimmetrikus, egymástól független hidraulikus körből, 4 kettős működésű kerék-munkahengerből, 10 szelepből és 2 nitrogén-akkumulátorból áll (Carlomagno, 2020, Ch. 1.2.3, Fig. 17–18, pp. 22–23). Az 1. kör a bal felső ($FL_{\text{top}}, RL_{\text{top}}$) és jobb alsó ($FR_{\text{bot}}, RR_{\text{bot}}$) kamrákat, a 2. kör a jobb felső és bal alsó kamrákat köti össze:
   - *Roll:* az egyik körben mind a négy kamra kiszorítja, a másikban beszívja az olajat $\to$ az áramlás kizárólag a roll-szelepeken át a két akkumulátorba jut (magas $K_\varphi$ és $c_\varphi$).
   - *Pitch és Warp:* az egyik kerék felső kamrájából kiszorított olajat az ellentétesen mozgó kerék alsó/felső kamrája elnyeli $\to$ az akkumulátorok nem terhelődnek ($K_{\text{warp}} \approx 0$).
   - *Heave:* a dugattyúrúd keresztmetszete ($A_r > 0$) miatt a felső ($A_p$) és alsó ($A_a = A_p - A_r$) kamra térfogata eltér ($\alpha_A = A_a / A_p < 1$), így a különbségi áram $(A_p - A_a)\dot{z}_w = A_r \dot{z}_w$ a roll-akkumulátorba jut, gyenge heave-csillapítást és -merevséget adva.
   A **KDSS** ugyanezt az elvet két, az első és hátsó ARB-hez kötött kettős működésű munkahengerrel valósítja meg: rollnál az olaj mozdulatlan (ARB aktív), warpnál átáramlik (ARB kikapcsol; Carlomagno, 2020, p. 20–21).

2. **Hibrid folyadék–mechanikai architektúra központi úszó emelőkarral (*Central Floating Lever Arm* — Carlomagno, 2020, Ch. 2.1, pp. 39–48):**
   Az első és hátsó tengely heave/pitch mozgását egy-egy hagyományos központi mechanikus Z-bar rugó–csillapító viseli, míg a négy kerék-munkahenger ($A_{\text{wheel}}$) két központi, szimmetrikus kettős működésű hengerbe ($A_{\text{central},A} = A_{\text{central},B}$) juttatja az olajat, négy kompenzációs gázakkumulátor és fojtószelep kíséretében (amelyek a heave/pitch során kiszorított olajat tárolják, különben a rendszer hidraulikusan lezárna!). A két központi henger dugattyúrúdja ($A$ és $B$ pont) egy **úszó emelőkaron** (karhosszak $a_L, b_L$) keresztül hajtja a központi mechanikus roll rugó–csillapítót ($C$ pont):
   $$x_C = \frac{b_L x_A + a_L x_B}{a_L + b_L}, \qquad F_A = \frac{b_L}{a_L + b_L} F_C, \qquad F_B = \frac{a_L}{a_L + b_L} F_C, \qquad \theta_{\text{kar}} = \arctan\!\left(\frac{x_A - x_B}{a_L + b_L}\right) \tag{V3-4.1}$$
   - *Tiszta roll* ($x_A = x_B$): az emelőkar tisztán eltolódik, összenyomva a központi roll-elemet; az első–hátsó roll-merevség elosztás ($\text{LLTD}$) pusztán a $b_L / (a_L + b_L)$ karhossz-aránnyal hangolható (Carlomagno, 2020, Eq. 2.1–2.6, pp. 46–47: $43.64\% / 56.36\%$).
   - *Tiszta warp* ($x_A = -x_B$): az emelőkar elfordul $C$ körül, $x_C \approx 0$ $\to$ a roll-rugó nem aktiválódik, **$K_{\text{warp}} \approx 0$**!

3. **4-módusú passzív FDE (*AMZ ETH Zürich Formula Student*):**
   Négy pushrod által hajtott kerék-munkahenger négy központi kettős működésű hengert táplál, amelyek három lineáris levegős rugó–csillapítót működtetnek a **heave, pitch és roll** módusokra, míg a warp-módust egy központi emelőkar teszi szabaddá és egy dedikált **rotációs warp-csillapító** csillapítja (Carlomagno, 2020, Ch. 1.2.3, pp. 19–20).

### 4.2.2 Folytonossági egyenletek, dugattyú-felületarány ($\alpha_A$) és csatolt ODE-rendszer

Egy kettős működésű munkahenger felső (teljes, $A_p$) és alsó (gyűrűs, $A_a = A_p - A_r = \alpha_A A_p$) kamrájára felírt térfogat-folytonossági egyenlet a folyadék összenyomhatóságát ($\beta_{\text{eff}}$) is figyelembe véve:

$$Q_{\text{be}} - Q_{\text{ki}} = A \dot{x} + \frac{V(x)}{\beta_{\text{eff}}} \dot{P} \tag{V3-4.2}$$

A teljes járműre kiterjesztve, W. A. Smith et al. csatolt mechanikai–hidraulikus állapotegyenlet-rendszere (Carlomagno, 2020, Ch. 1.3.2, pp. 31–32):

$$\mathbf{M}\ddot{\mathbf{z}} + \mathbf{C}\dot{\mathbf{z}} + \mathbf{K}\mathbf{z} = \mathbf{D}_H \mathbf{A}_H \mathbf{P}(t) + \mathbf{F}_{\text{ext}}(t) \tag{V3-4.3}$$
$$\mathbf{Q}(t) = \mathbf{A}_H \mathbf{D}_H^T \dot{\mathbf{z}}(t) + \mathbf{V}_C(\mathbf{z}, \mathbf{P})\,\dot{\mathbf{P}}(t) \tag{V3-4.4}$$

ahol $\mathbf{z}$ a jármű szabadságfok-vektora, $\mathbf{D}_H$ a kerék–munkahenger kinematikai áttétel-mátrixa, $\mathbf{A}_H$ a dugattyúfelület- és csatolási mátrix, $\mathbf{P}(t)$ a kamranyomások vektora, $\mathbf{V}_C = \operatorname{diag}(V_i / \beta_{\text{eff},i})$ pedig az időben változó hidraulikus kapacitásmátrix. Az első egyenlet a hidraulikus nyomásokat kapcsolja vissza a járműdinamikába, a második pedig a keréksebességeket fordítja térfogatárammá és nyomásderiválttá.

---

## 4.3 Gázakkumulátorok termodinamikája és az $R\text{–}I\text{–}C$ impedancia-analógia

### 4.3.1 Politróp gázakkumulátor ($P V^n = \text{const}$) és természetes progresszív merevség

A hidraulikus körökben a rugózó energiát (és/vagy kompenzációs térfogatot) membránnal vagy úszódugattyúval elválasztott **nitrogéntöltésű ($\text{N}_2$) gázakkumulátor** biztosítja. A gáz állapotváltozása politróp törvényt követ (Carlomagno, 2020, Ch. 1.3.2, pp. 29–30; Dixon, 1996, Ch. 4.8):

$$P V^n = P_0 V_0^n = P_{\text{sys}} V_{\text{stat}}^n \tag{V3-4.5}$$

ahol $P_0, V_0$ a terheletlen előtöltési nyomás és gáztérfogat, $P_{\text{sys}}, V_{\text{stat}}$ a statikus üzemi munkapont, $n$ pedig a **politróp kitevő**:
- **Izotermikus határeset ($n = 1.0$):** lassú, állandósult terhelésváltozás (pl. hosszú elnyújtott kanyar, lassú hőcsere a környezettel).
- **Adiabatikus határeset ($n = 1.4$ kétatomos $\text{N}_2$-re):** gyors dinamikus gerjesztés (bukkanó, kerékvető, szlalom $>1\text{ Hz}$), ahol nincs idő hőcserére. Emiatt egy gázrugó **dinamikus merevsége önmagában 40%-kal nagyobb a statikus merevségénél**!

Ha egy $A_p$ felületű dugattyú $x$ elmozdulással $\Delta V = A_p x$ olajat szorít az akkumulátorba ($V(x) = V_{\text{stat}} - A_p x$), a dugattyúerő és a differenciális (nemlineáris) rugómerevség:

$$F(x) = A_p P(x) = A_p P_{\text{sys}} \left(1 - \frac{A_p x}{V_{\text{stat}}}\right)^{-n} \tag{V3-4.6}$$

$$\boxed{K_{\text{acc}}(x) = \frac{dF}{dx} = n P_{\text{sys}} \frac{A_p^2}{V_{\text{stat}}} \left(1 - \frac{A_p x}{V_{\text{stat}}}\right)^{-(n+1)}} \tag{V3-4.7}$$

A munkaponti ($x = 0$) linearizált merevség $K_{\text{acc},0} = n P_{\text{sys}} A_p^2 / V_{\text{stat}}$, míg nagy berugózásnál ($A_p x \to V_{\text{stat}}$) a $(1 - A_p x / V_{\text{stat}})^{-(n+1)}$ tényező **természetes, sima progresszív felkeményedést** ad — tökéletesen illeszkedve a $v^2$-tel növő aerodinamikai leszorítóerőhöz! Két, roll-síkban ellentétesen kapcsolt akkumulátor (Liu-modell, Carlomagno, 2020, p. 30) dőlési nyomatéka $M_\varphi(\varphi) = (F_L - F_R)\frac{T}{2}$, amelyből a szimmetrikus progresszív roll-merevség $K_\varphi(\varphi) = dM_\varphi / d\varphi$ zárt alakban adódik.

### 4.3.2 Lamináris csőveszteség, turbulens fojtás és az $R\text{–}I\text{–}C$ impedancia-analógia

A csővezetékekben és fojtószelepekben fellépő nyomásesést két alapvető áramlási rezsim kormányozza (Carlomagno, 2020, Ch. 1.3.2, pp. 29, 32):
1. **Lamináris csőáramlás ($\text{Re} < 2300$, Hagen–Poiseuille):**
   $$\Delta P_{\text{pipe}} = R_H Q, \qquad R_H = \frac{128\,\eta_{\text{oil}} L_{\text{pipe}}}{\pi d_{\text{pipe}}^4} \tag{V3-4.8}$$
   Figyeljük meg a **$d_{\text{pipe}}^{-4}$ negyedik hatványú** érzékenységet: a csőátmérő $20\%$-os csökkentése **$2.44\times$-esére** növeli a lamináris csőellenállást és hőtermelést!
2. **Turbulens fojtószelep-áramlás (*orifice*):**
   $$\Delta P_{\text{orif}} = \frac{\rho_{\text{oil}}}{2 C_d^2 A_{\text{orif}}^2} Q|Q| \tag{V3-4.9}$$
   ahol $C_d \approx 0.6\text{–}0.9$ a kifolyási tényező (Carlomagno, 2020, Table 2.1: $C_d = 0.9$). A sebesség-négyzetes jelleg nagy csúcssebességnél meredek nyomásemelkedést okoz, ezért valódi versenyszelepekben nyomáshatároló lemezrugók (*shim stack*) nyitnak megkerülő keresztmetszetet (5. fejezet).

Frekvenciatartományban a hidraulikus csővezeték egy elektromos **$R\text{–}I\text{–}C$ távvezeték** pontos analógiája (Zhang et al., idézi Carlomagno, 2020, Fig. 22, p. 32):
- **Hidraulikus ellenállás ($R_H$):** $\Delta P = R_H Q$ (energia-disszipáció / csillapítás).
- **Hidraulikus tehetetlenség (*fluid inertance*, $I_H$):** $\Delta P = I_H \dot{Q}$, ahol $I_H = \dfrac{\rho_{\text{oil}} L_{\text{pipe}}}{A_{\text{pipe}}}$ (az olajoszlop gyorsítási tehetetlensége, amely nagy frekvencián **akaratlan hidraulikus inerterként** viselkedik!).
- **Hidraulikus kapacitás ($C_H$):** $Q = C_H \dot{P}$, ahol $C_H = \dfrac{V_{\text{fluid}}}{\beta_{\text{eff}}}$ (az olaj és a tömlő rugalmas tárolóképessége).
A csőág komplex hidraulikus impedanciája $Z_H(j\omega) = R_H + j\omega I_H + (j\omega C_H)^{-1}$, amelynek sajátfrekvenciája $f_H = \frac{1}{2\pi\sqrt{I_H C_H}}$ a hidraulikus nyomáshullám-rezonanciát (*pressure ripple*) adja.

![V3-4.1. ábra](../figures/fig_v3_4_1.png)

**V3-4.1. ábra:** Hidraulikusan összekapcsolt futóművek kapcsolási és impedancia-elemzése: (a) a Carlomagno (2020) hibrid folyadék–mechanikai úszókaros HIS és a Kinetic H2 keresztkötésű körtopológia elvi kapcsolási vázlata; (b) az $R\text{–}I\text{–}C$ hidraulikus impedancia-analógia frekvenciafüggő $|Z_H(f)|$ spektruma az $I_H\text{–}C_H$ rezonanciával.

---

## 4.4 Valós hidraulikus nemidealitások: kompresszibilitás, súrlódás, termikus drift, kavitáció és 250–370 bar csúcsnyomások

Egy ideális (összenyomhatatlan, súrlódásmentes) HIS-modell veszélyesen optimista képet ad. A valós Formula Student üzemben öt parazita fizikai jelenség korlátozza a rendszert:

1. **Effektív kompressziós modulus ($\beta_{\text{eff}}$) — a bezárt levegő és a tömlő hatása:**
   A tiszta ásványi hidraulikaolaj kompressziós modulusa magas ($\beta_{\text{oil}} \approx 1.4\text{–}1.7\text{ GPa}$), ám a flexibilis tömlők falának tágulása ($\beta_{\text{hose}}$) és a körben maradt **$\alpha_{\text{air}}$ térfogathányadú levegőbuborékok** sorosan rontják a merevséget:
   $$\frac{1}{\beta_{\text{eff}}(P)} = \frac{1}{\beta_{\text{oil}}} + \frac{1}{\beta_{\text{hose}}} + \frac{\alpha_{\text{air}}}{n P} \tag{V3-4.10}$$
   **Drámai számpélda:** $P_{\text{sys}} = 20\text{ bar}$ ($2\text{ MPa}$) üzemi nyomáson mindössze **$\alpha_{\text{air}} = 1\%$** ($0.01$) bennrekedt levegő $\frac{\alpha_{\text{air}}}{1.4 P} = \frac{0.01}{2.8\text{ MPa}} = 3.57\times 10^{-3}\text{ MPa}^{-1}$ tagot ad, ami $\beta_{\text{eff}}$-et $1500\text{ MPa}$-ról **$235\text{ MPa}$-ra (több mint $6\times$-osára!)** omlasztja össze! Ezért FS-ben kötelező a **PTFE belsőjű, acélfonatos (*braided stainless*) tömlő** (vagy merev alumínium/acél cső) és a **vákuumos légtelenítés** ($\alpha_{\text{air}} < 0.2\text{–}0.5\%$).

2. **Tömítéssúrlódás (*Stribeck + Coulomb + nyomásfüggő súrlódás*):**
   A munkahengerek tömítései nemlineáris súrlódási erőt keltenek (Carlomagno, 2020, Ch. 2.1.1, p. 43):
   $$F_{\text{seal}}(v, P) = \left[F_C + (F_{\text{brk}} - F_C)\exp\!\left(-\left(\frac{v}{v_s}\right)^2\right) + k_P P\right]\operatorname{sgn}(v) + c_v v \tag{V3-4.11}$$
   A letapadási csúcs ($F_{\text{brk}}$) kis kerékmozgásoknál *stick-slip* holtsávot okoz (rontja a finom útkövetést), míg a nyomásfüggő $k_P P$ tag nagy terhelésnél emeli a hiszterézist. Ahogy az 1.5. alfejezetben bizonyítottuk, a $\sim 250\text{ kg}$-os FS skálán az $F_{\text{seal}}/F_z$ arány $2.5\text{–}3\times$ kritikusabb, mint egy $1554\text{ kg}$-os sportautón — ezért kis súrlódású PTFE/Turcon tömítések és csiszolt dugattyúrudak kötelezőek.

3. **Termikus drift ($\Delta T_{\text{gas}}, \Delta T_{\text{oil}}$):**
   Az ideális gáztörvényből állandó térfogatnál a gáznyomás arányos az abszolút hőmérséklettel:
   $$\frac{\Delta P_{\text{gas}}}{P_{\text{sys}}} = \frac{\Delta T_{\text{gas}}}{T_{\text{gas},0}} \tag{V3-4.12}$$
   Egy 22 km-es Endurance során fellépő $\Delta T_{\text{gas}} = +30\text{ K}$ ($293 \to 323\text{ K}$) melegedés **$+10.2\%$-kal emeli meg a gáznyomást és a munkaponti rugómerevséget**, miközben a statikus hasmagasságot is megemeli! Ha a jármű hidegen pontosan a $30\text{ mm}$-es T2.2.1 szabályzati határon áll, hűléskor szabálytalan, melegedéskor pedig elhangolt aero-platformot kapunk.

4. **Kavitáció ($P \le P_{\text{vap}}$) és 250–370 bar-os kerékvető-nyomáscsúcsok:**
   - **Kavitáció:** Gyors húzó/kirugózási ütemben, ha a fojtás és a csőellenállás nyomásesése meghaladja az előfeszítési nyomást ($P_{\text{sys}} - \Delta P_{\text{orif}} - \Delta P_{\text{pipe}} \le P_{\text{vap}}$), az olajból gőzbuborékok válnak ki. A folyadékoszlop elszakad, a csillapítás és a merevség pillanatnyilag összeomlik, majd a buborékok beroppanása mikrokavitációs eróziót és ütésszerű erőcsúcsot okoz. A védelem a megfelelően magas előtöltési nyomás ($P_0, P_{\text{sys}}$) és a nagysebességű *blow-off* szelepelés.
   - **250–370 bar-os kerékvető-nyomáscsúcsok:** Carlomagno (2020, Ch. 4.4, Fig. 4.61, p. 109) jobb oldali $4\text{ cm} \times 75\text{ cm}$-es bukkanótesztjén ($65\text{ km/h}$, $1554\text{ kg}$-os `SportCar`) a hidraulikus vezetékekben elöl **$283\text{ bar}$**, hátul pedig **$368\text{ bar}$** csúcsnyomás lépett fel a kompenzációs akkumulátorok és fojtószelepek ellenére! Ennek oka, hogy hirtelen nagysebességű ütésnél a turbulens fojtás ($\Delta P \propto Q^2$) és a folyadék-tehetetlenség ($I_H \dot{Q}$) dinamikusan „felkeményíti” a csőágat. Formula Student skálán ($250\text{ kg}$, $A_p \approx 2\text{–}3\text{ cm}^2$, $40\text{ mm}$-es kerékvető $50\text{–}70\text{ km/h}$-nál) a statikus nyomás $20\text{–}40\text{ bar}$, de a tranziens ütéscsúcsok könnyen elérhetik a **$150\text{–}280\text{ bar}$-t** — ezért a tömlők, csatlakozók (AN-3 / AN-4 acélfonatos PTFE) és munkahengerek névleges üzemi nyomását legalább **$250\text{–}350\text{ bar}$-ra** kell méretezni (repesztési biztonság $\ge 3\times$)!

| Paraméter | Carlomagno (2020) `SportCar` ($1554\text{ kg}$) | Skálázott FS prototípus ($\sim 250\text{ kg}$) | Fő méretezési szempont / kockázat FS-ben |
|---|---|---|---|
| **Kerék-munkahenger felület ($A_{\text{wheel}}$)** | $133\text{ cm}^2$ (Simscape ref.) | $1.5\text{–}3.5\text{ cm}^2$ ($d_p \approx 14\text{–}21\text{ mm}$) | Kisebb $A_p \to$ nagyobb nyomás (kavitáció ellen), de nagyobb $F_{\text{seal}}/F_z$ |
| **Központi henger felület ($A_{\text{central}}$)** | $130\text{ cm}^2$ ($0.977\,A_{\text{wheel}}$) | $1.45\text{–}3.4\text{ cm}^2$ | Akkumulátor-veszteség kompenzálása $1:1$ roll-áttételhez |
| **Munkahenger löket** | $150\text{ mm}$ ($\pm 75\text{ mm}$) | $55\text{–}65\text{ mm}$ ($\pm 27.5\text{–}32.5\text{ mm}$) | T2.5 ($\ge 50\text{ mm}$ kerékút) + bukkanó-tartalék |
| **Akkumulátor gáztérfogat ($V_0$)** | $1000\text{ cm}^3$ ($1\text{ L}$) | $30\text{–}80\text{ cm}^3$ | Kis $V_0$ miatt $\alpha_{\text{air}} < 0.5\%$ kritikus! |
| **Előtöltési / üzemi nyomás ($P_0 / P_{\text{sys}}$)** | $8\text{ bar}$ (kompenzációs) | $15\text{–}25\text{ bar}$ / $25\text{–}45\text{ bar}$ | Kavitáció-védelem + kompakt akkumulátor-méret |
| **Kerékvető nyomáscsúcs ($P_{\max}$)** | **$283\text{ bar}$ (elöl) / $368\text{ bar}$ (hátul)** | $150\text{–}280\text{ bar}$ (ütésfüggő) | Min. $250\text{–}350\text{ bar}$ névleges tömlő/csatlakozó + IN7 szivárgásmentesség |
| **Csőátmérő ($d_{\text{pipe}}$)** | $8\text{–}10\text{ mm}$ | $4\text{–}6\text{ mm}$ (AN-3 / AN-4 PTFE) | $R_H \propto d^{-4}$ vs. olajtömeg és hajlítási sugár |

*4.1. táblázat: Hidraulikus komponensek méretezési és skálázási összehasonlítása a Carlomagno (2020) `SportCar` referencia és egy ~250 kg-os Formula Student prototípus között.*

![V3-4.2. ábra](../figures/fig_v3_4_2.png)

**V3-4.2. ábra:** Hidraulikus folyadékmechanikai és termodinamikai jelenségek (FS skála): (a) nitrogén gázakkumulátor progresszív $K_{\text{acc}}(x)$ merevsége izotermikus ($n=1.0$) és adiabatikus ($n=1.4$) esetben; (b) az effektív kompressziós modulus ($\beta_{\text{eff}}(P)$) zuhanása bezárt levegő ($\alpha_{\text{air}}$) és gumi vs. PTFE tömlő mellett; (c) kerékvető-ütés tranziens csúcsnyomása és kavitációs nyomáspadlója.

---

## 4.5 Fejezet-összefoglaló

1. A passzív HIS-topológiák (Kinetic H2, hibrid központi úszó emelőkaros rendszer, AMZ 4-módusú FDE) a térfogat-folytonosság révén választják szét a négy módust; a központi úszó emelőkar egyszerre biztosítja a **$K_{\text{warp}} \approx 0$** artikulációt és a karhossz-aránnyal állítható $\text{LLTD}$-t.
2. A gázakkumulátorok politróp ($P V^n = \text{const}$) működése $40\%$-os statikus–dinamikus merevségugrást ($n = 1.0 \to 1.4$) és természetes progresszív rugókarakterisztikát ($K_{\text{acc}}(x) \propto (1 - A_p x / V_{\text{stat}})^{-(n+1)}$) ad; a csővezetékek dinamikáját az $R_H\text{–}I_H\text{–}C_H$ impedancia-analógia írja le.
3. Formula Student skálán ($\sim 250\text{ kg}$, $V_0 \approx 30\text{–}80\text{ cm}^3$) a valós korlátokat az **$\alpha_{\text{air}}$ légtelenítési hiba** ($1\%$ levegő $>6\times$ $\beta_{\text{eff}}$-esést okoz!), a **Stribeck/nyomásfüggő tömítéssúrlódás**, a **$+10\%$-os termikus nyomásdrift**, a **kavitáció** és a **$250\text{–}370\text{ bar}$-os kerékvető-nyomáscsúcsok** jelentik.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 1.2.2–1.3.2, Ch. 2.1–2.2, Ch. 4.4, App. A.2).
- **Dixon, J. C. (1996).** *Tires, Suspension and Handling* (2nd ed.). SAE International (Ch. 4.8, 4.11).
- **Kőfalusi, P. (2014).** *Futómű rendszerek mechatronikája.* TÁMOP-4.1.2 (3.4.4, 3.6.2. alfejezet).
