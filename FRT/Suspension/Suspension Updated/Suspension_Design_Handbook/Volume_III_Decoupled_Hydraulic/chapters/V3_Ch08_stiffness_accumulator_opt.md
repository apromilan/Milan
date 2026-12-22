# 8. fejezet: Modális merevség, rugóméretezés és hidraulikus akkumulátor-optimalizálás
*(Modal Stiffness, Spring Sizing and Hydraulic Accumulator Optimization)*

> **Kereszthivatkozások és folytonosság:** A hagyományos rugómerevség-optimalizálást és a soros abroncs/váz rugalmassági láncot a **II. kötet 5.3., 6.2–6.3. és 8.2. alfejezete**, a 6-MR virtuális munka összefüggéseket a **III. kötet 2. fejezete**, a gázakkumulátorok politróp termodinamikáját ($P V^n = \text{const}$) és kavitációs mechanikáját a **4. fejezet**, az aerodinamikai elmozdulás-kereteket ($\delta_{\text{clr}}, \delta_{\text{aero}}$) és a segédrugók fizikáját pedig a **6. fejezet** tárgyalta. Jelen fejezet a 7. fejezetben kiválasztott architektúrához megadja a **mechanikus modális rugók és segédrugók**, valamint a **hidraulikus munkahengerek és gázakkumulátorok** exakt nemlineáris optimalizálási (NLP) formulációját.
>
> **Jelölés- és konvenció-normalizálás:** Minden egyenlet az egységes ISO 8855 konvenciót követi ($+X$ előre, $+Y$ balra, $+Z$ felfelé, $MR = \Delta z_{\text{kerék}} / \Delta x_{\text{elem}}$, $\varphi$ = roll, $\theta$ = pitch):
> - **Ventura Lecha (2025, Ch. 5 & 7.2)** inverz áttételét ($MR_{\text{VL}} = 1/MR$), felcserélt roll/pitch jelölését ($K_\theta$ roll-gradiens, $K_\varphi$ pitch-gradiens) és $\text{AD}$ (aerodinamikai elosztás) jelölését teljes egészében normalizáltuk ($MR$, $d\varphi/dn_y$, $d\theta/dn_x$, $\text{CoP}$).
> - **Peixoto (2026, Ch. 4)** $RR/WR$ és $\eta_F$ jelöléseit $K_r, K_w$ és $\text{CoP}$ formára írtuk át.
> - **Járműosztály-skálázás:** Carlomagno (2020, Table 2.1, p. 49) hidraulikus méretei az **$1554.2\text{ kg}$-os** `SportCar` referenciára vonatkoznak ($A_{\text{wheel}} = 133\text{ cm}^2$, $V_0 = 1000\text{ cm}^3$, $P_0 = 8\text{ bar}$); a 8.2.1. alfejezetben egzaktul levezetjük a **$\sim 250\text{ kg}$-os Formula Student** skálázást.

---

## 8.1 Célérték-kaszkád vs. közvetlen többcélú optimalizálás mechanikus rendszerekre

### 8.1.1 Aero-kényszer célérték-kaszkád vs. közvetlen numerikus optimalizálás; érzékenységelemzés

Egy mechanikus szétválasztott (2-módusú) vagy 3-elemű Formula Student futómű merevség-méretezésekor a pálya fizikai mozgatórugója kettős: (1) a nagysebességű egyenes végi fékezés és kanyarodás alatt megőrizni az aerodinamikai platformot ($\delta_{\text{aero}}, \delta_{\text{clr}}, \varphi_{\max}$), miközben (2) a rugók, az áttételek ($MR$) és az anti-geometriák ($\text{AD}, \text{AL}$) a legkisebb tömeggel, vázterheléssel és abroncs-kompressziós veszteséggel teljesítik a T2.2 szabályzati rugóutat.

#### Közvetlen nemlineáris többcélú optimalizálási (NLP) formuláció
A mechanikus modális merevség-optimalizálás döntési változóvektora:

$$\mathbf{x}_{\text{mec}} = \bigl[\,K_{s,h,F},\; K_{s,h,R},\; K_{s,r,F},\; K_{s,r,R},\; MR_h,\; MR_r,\; \text{AD},\; \text{AL}\,\bigr]^T \tag{V3-8.1}$$

ahol a virtuális munka elve (2.2. alfejezet) összeköti a rugómerevségeket a kerék- és tengelymerevségekkel: $K_{w,h,i} = 2 K_{s,h,i} / MR_h^2$, $K_{r,i} = K_{w,h,i} K_{\text{tire}} / (K_{w,h,i} + K_{\text{tire}})$, valamint $K_{\varphi,\text{susp},i} = K_{s,r,i} T_i^2 / MR_r^2$. A többcélú célfüggvény:

$$\min_{\mathbf{x}_{\text{mec}}} \; J_{\text{mec}}(\mathbf{x}_{\text{mec}}) = w_1 \left(\frac{\sigma_{h_{\text{ride}}}}{\sigma_{h,\text{ref}}}\right)^2 + w_2 \left(\frac{\sigma_{\Delta F_z}}{\sigma_{F_z,\text{ref}}}\right)^2 + w_3 \frac{\Delta C_L A_{\text{loss}}(\varphi,\theta)}{C_L A_{\text{nom}}} + w_4 \frac{m_{\text{spr}}(\mathbf{x}_{\text{mec}})}{m_{\text{ref}}} \tag{V3-8.2}$$

az alábbi egyenlőtlenségi kényszerek mellett:
1. **Hasmagasság- és aero-korlátok:** $\delta_{h,F}^{\text{aero}} \le \delta_{\text{aero}}$, $\delta_{h,R}^{\text{aero}} \le \delta_{\text{aero}}$, valamint csúcsfékezésnél $\delta_{h,F}^{\text{br}}(\text{AD}) \le \delta_{\text{clr}}$ (Peixoto, 2026, Eq. 4.13).
2. **Dőlés- és egyensúlykorlát:** $\varphi(a_{y,\max}) \le \varphi_{\text{plateau}}$ (pl. $1.5^\circ$), valamint cél $\text{LLTD}_F \in [\text{LLTD}_{\min}, \text{LLTD}_{\max}]$ (pl. $45\text{–}52\%$).
3. **Bólintási $\text{CoP}$-vándorlási korlát:** Peixoto (2026, Ch. 4.8, Eq. 4.39, pp. 83–84) levezette a bólintási szög okozta aerodinamikai egyensúly-érzékenységet:
   $$\frac{\partial \text{CoP}}{\partial \theta} = -a\,\frac{\partial \text{CoP}}{\partial h_F} + b\,\frac{\partial \text{CoP}}{\partial h_R} = 10.2\text{ százalékpont/}^\circ \tag{V3-8.3}$$
   ($1.8g$ fékezésnél $\theta = 0.92^\circ \implies +9.4$ százalékpont $\text{CoP}$-előrevándorlás, $56.5\% \to 66\%$). Ha a stabilitás érdekében korlátozni kívánjuk a tranziens $\text{CoP}$-eltolódást, előírható $\theta_{\text{br}} \le \theta_{\max}$.
4. **Kinematikai áttétel- és löketkorlátok:** $MR_h \ge 2 w_{\text{tot}} / S_h$ (Peixoto, Eq. 4.10: $w_{\text{tot}} = 55\text{ mm}, S_h = 50\text{ mm} \implies MR_h \ge 2.20$), és $MR_r \ge 2 (T \varphi_{\max}/2) / S_{r,\text{half}}$ (fél-löket $\pm 25\text{ mm}$ az *anti-tension* miatt).
5. **Anti-geometria gyakorlati korlátai:** $\text{AD} \le 50\%$ (túlzott fék-jacking és lengőkar-dőlés elkerülése; Peixoto, p. 60), és $\text{AL} \ge \text{AL}_{\min}$ a hátsó rugó-elemelkedés ellen.

#### Célérték-vezérelt alternatívák és kritikai összehasonlítás
A közvetlen NLP mellett a gyakorlatban két célérték-kaszkád terjedt el:
1. **Aero-kényszer célérték-kaszkád (Peixoto, 2026, Ch. 4.1–4.5):** $\delta_{\text{aero}} \to K_r \to K_w \to MR_{h,\min} \to K_{s,h}$; $\delta_{\text{clr}} \to \text{AD}$; Skidpad plató $\to d\varphi/dn_y \to K_{\varphi,\text{susp}} \to K_{s,r}, MR_r$. *Előny:* zárt alakú, $1.7\%$-on belül egyezik a 7-DOF tranziens válasszal (Table 4.18, p. 86), és azonnali érzékenységi gradienseket ad ($\partial \text{AD}/\partial \delta_{\text{clr}} = -6.9\%/\text{mm}$, $\partial K_{\varphi,\text{susp}}/\partial (d\varphi/dn_y)$ soros abroncs-túlélési hányada $84\% \to 64\%$). *Korlát:* a $\delta_{\text{aero}} = \frac{1}{2}\delta_{\text{clr}}$ felosztás önkényes, és nem optimalizálja egyszerre a durva úti $\sigma_{\Delta F_z}$-t.
2. **Frekvencia-vezérelt célérték-kaszkád (Ventura Lecha, 2025, Ch. 5.1–5.2, pp. 46–51):** ha a tervezés fázisában még nincs megbízható CFD-aerotérkép, a csapat $f_{h,F} = 3.3\text{ Hz}, f_{h,R} = 3.5\text{ Hz}$ célfrekvenciából indul ki ($K_{r,i} = (2\pi f_{h,i})^2 m_{SM,i}$), majd alacsonyabb Roll Centerekkel ($h_{RC,F} = 12.1\text{ mm}, h_{RC,R} = 42.0\text{ mm}$, amely $+10\%$ $K_\varphi$-t igényel, de csökkenti a jackinget és növeli a roll-damper terhelését) állítja be a $0.66^\circ/g$ roll-gradienst és a $45.6\%$-os első $\text{LLTD}$-t. *Korlát:* aerodinamikai hasmagasság-ütközés csak utólagos ellenőrzéssel derül ki.

### 8.1.2 Csavarrugó- és segédrugó (*helper spring*) optimalizálása kombinált rugóút-kényszerekkel

Szétválasztott futóműnél a heave- és roll-elem egymástól független, ezért egy kerék roll-irányban akkor is tovább mozdulhat, amikor a heave-elem már végállásban van. A kombinált rugóút-korlát kezelésére két módszer létezik:
- **Súrlódási ellipszis + sebesség-skálázott aero burkoló (Peixoto, 2026, Ch. 4.9.1, Eq. 4.40, Table 4.16, p. 85):** $\bigl(n_x / n_{x,\max}\bigr)^2 + \bigl(n_y / n_{y,\max}\bigr)^2 = 1$, ahol a leszorítóerőt az adott kanyarhoz tartozó sebesség négyzetével ($v^2$) skálázzuk ($42\text{ km/h}$-s Skidpadon az aero-erő mindössze $1/6$-a a $100\text{ km/h}$-s egyenes véginek!). Emiatt a **mértékadó eset az egyenes vonalú csúcsfékezés** ($30.5\text{ mm}$ kerékút, $35.5\text{ mm}$ heave-elem löket vs. $50\text{ mm}$), míg a kombinált kanyar-fékezés kisebb össz-elmozdulást ad ($17.2\text{–}20.6\text{ mm}$).
- **Konzervatív additív burkoló (Ventura Lecha, 2025, Ch. 5.2.5, Table 11, pp. 51–52):** a csúcsfékezés ($10.5\text{ mm}$), a $2.2g$-s roll ($9.6\text{ mm}$) és a $20\text{ m/s}$-os aero ($8.4\text{ mm}$) összege ($28.5\text{ mm}$ jounce, $-20.7\text{ mm}$ rebound $\to$ $35\text{ mm} / 25\text{ mm}$ szerelési burkoló). Nagy biztonsági tartalékot ad, de túltervezheti a lengőkar- és féltengely-hézagokat.

#### Csavarrugó- és segédrugó-optimalizálási feladat
Ha katalógusrugó nem fedi le a szükséges $K_{s,h}$ értéket, a körkeresztmetszetű csavarrugó ($d$ huzalátmérő, $D_m$ közepes átmérő, $n_a \in 0.5\mathbb{Z}^+$ aktív menetszám) tömeg-minimalizálása a Wahl-féle feszültségkorrekcióval ($C = D_m / d$, $K_W = \frac{4C-1}{4C-4} + \frac{0.615}{C}$; Peixoto, 2026, Eq. 4.19, p. 67):

$$\min_{d,\, n_a} \; m_{\text{rugó}}(d, n_a) \quad \text{mellett} \quad K_s = \frac{G\,d^4}{8\,D_m^3\,n_a} \approx K_{s,\text{req}}\;(\pm 1.5\%), \quad \tau_{\max} = K_W \frac{8 F_{\max} D_m}{\pi d^3} \le \tau_{\text{adm}}, \quad L_{\text{solid}} + S_{\max} + \Delta_{\text{bind}} \le L_{\text{free}} \tag{V3-8.4}$$

Ahol a statikus heave-összenyomódás kisebb a geometriai kirugózási útnál ($\delta_{h,\text{stat}} < \delta_{\text{droop}}$), a **segédrugó** ($K_{\text{hlp}}, d_{\text{hlp}}$) optimalizálásának három egzakt kényszere van (Ventura Lecha, 2025, Eq. 46–47, pp. 77–78, ISO $MR_h$-ra normalizálva):
1. **Üzemi összeülés (zéró merevség-rontás statikus helyzetben):** $K_{\text{hlp}}\,d_{\text{hlp}} < F_{s,h,\text{stat}} = \frac{1}{2} MR_h (F_{z,\text{ax}} - 2 m_{NSM} g) - F_{\text{gas}}$ (statikus terhelésnél a segédrugó már teljesen összeült!).
2. **Pozitív előfeszítés és kirugózási kontaktus:** $x_{\text{pre}} = \bigl(\delta_{h,\text{stat}} + d_{\text{hlp}} (1 - K_{\text{hlp}}/K_m)\bigr) - \delta_{\text{droop}} \ge x_{\text{pre,min}}$ (pl. $\ge 3\text{–}5\text{ mm}$, CAT17x-en $10.7\text{ mm}$).
3. **Teljes összeülés-mentesség csúcs-berugózáskor:** $L_{\text{solid,main}} + L_{\text{solid,hlp}} + S_{\text{bump,max}} \le L_{\text{max,damper}}$.

---

## 8.2 Hidraulikus paraméter- és akkumulátor-optimalizálás

### 8.2.1 Hidraulikus NLP-formuláció és járműosztály-skálázás (`SportCar` $\to$ Formula Student)

Passzív hidraulikusan összekapcsolt futóműben (2-módusú roll-síkú HIS, hibrid úszó emelőkaros HIS vagy 4-módusú AMZ-típusú HIS) a rugómerevség, a roll-elosztás és a kerékvető-elnyelés egyszerre függ a hidraulikus elemek méretétől és a gázakkumulátor politróp állapotegyenletétől. A hidraulikus döntési változóvektor:

$$\mathbf{x}_{\text{hyd}} = \bigl[\,A_{\text{wheel}},\; A_{\text{central}},\; P_0,\; V_0,\; A_{\text{orif}},\; \lambda_L\,\bigr]^T \tag{V3-8.5}$$

ahol $A_{\text{wheel}}$ a kerék-munkahenger, $A_{\text{central}}$ a központi kettős működésű henger dugattyúfelülete, $P_0, V_0$ a gázakkumulátor előtöltési nyomása és gáztérfogata, $A_{\text{orif}}$ az akkumulátor előtti csillapító fojtás keresztmetszete, $\lambda_L = b_L / (a_L + b_L) \in (0.35, 0.65)$ pedig a központi úszó emelőkar karhossz-aránya (amely közvetlenül meghatározza az első/hátsó roll-merevség elosztást; Carlomagno, 2020, Eq. 2.5–2.6, p. 47).

A hidraulikus áttétel a dugattyúfelületek arányából adódik ($i_{\text{hyd}} = A_{\text{wheel}} / A_{\text{central}}$; Carlomagno, 2020, p. 44 rámutat, hogy tiszta rollban az $1:1$ átvitelhez $A_{\text{central}}$-t enyhén kisebbre kell választani $A_{\text{wheel}}$-nél, hogy kompenzálja az akkumulátorokba elszivárgó kis térfogatáramot). A többcélú célfüggvény az aero-squat hiba, a kerékvető-ütési normálerő-csúcs és a hidraulikus rendszertömeg/térfogat minimalizálása:

$$\min_{\mathbf{x}_{\text{hyd}}} \; J_{\text{hyd}}(\mathbf{x}_{\text{hyd}}) = w_1 \left(\frac{\delta_{\text{aero}} - \delta_{\text{aero,target}}}{\delta_{\text{aero,target}}}\right)^2 + w_2 \left(\frac{F_{z,\text{kerb,peak}}(\mathbf{x}_{\text{hyd}})}{F_{z,\text{ref}}}\right)^2 + w_3 \frac{m_{\text{hyd}}(A_{\text{wheel}}, V_0, P_{\max})}{m_{\text{hyd,ref}}} \tag{V3-8.6}$$

#### Járműosztály-skálázás: Carlomagno (2020) `SportCar` ($1554\text{ kg}$) $\to$ Formula Student ($\sim 250\text{ kg}$)
Carlomagno (2020, Table 2.1, p. 49) Simscape-modellje egy $1554.2\text{ kg}$-os sportautóra méretezett. Ha a sarki erőket ($F_w \propto m$), a kerékutat ($S \approx 150\text{ mm} \to 50\text{ mm}$) és a megengedhető üzemi nyomást ($P_{\text{sys}} \approx 20\text{–}40\text{ bar}$) FS-re skálázzuk, a hidraulikus méretek nagyságrenddel csökkennek:

| Hidraulikus paraméter | Carlomagno (2020) `SportCar` ($1554\text{ kg}$) | Formula Student skálázott tartomány ($\sim 250\text{ kg}$) | Skálázási törvény / fizikai ok |
|---|---|---|---|
| **Kerék-munkahenger $A_{\text{wheel}}$** | $133\text{ cm}^2$ ($d_p \approx 130\text{ mm}$) | **$4\text{–}8\text{ cm}^2$** ($d_p \approx 22\text{–}32\text{ mm}$) | $A \propto F_w / P_{\text{sys}}$; kis dugattyú $\to$ kis olajtömeg, kompakt csomagolás |
| **Központi henger $A_{\text{central}}$** | $130\text{ cm}^2$ ($i_{\text{hyd}} \approx 1.02$) | **$3.8\text{–}7.8\text{ cm}^2$** ($i_{\text{hyd}} \approx 1.02\text{–}1.05$) | Akkumulátor-térfogatveszteség kompenzálása rollban |
| **Löket $S$** | $150\text{ mm}$ ($\pm 75\text{ mm}$) | **$50\text{–}60\text{ mm}$** ($\pm 25\text{–}30\text{ mm}$) | FSG T2.2 minimum $50.8\text{ mm}$ kerékút ($MR \approx 1.0\text{–}1.2$) |
| **Akkumulátor gáztérfogat $V_0$** | $1000\text{ cm}^3$ ($1.0\text{ L}$ / sarok) | **$40\text{–}100\text{ cm}^3$** ($0.04\text{–}0.10\text{ L}$) | $\Delta V_{\max} = A_{\text{wheel}} \cdot S/2 \approx 10\text{–}20\text{ cm}^3 \implies V_0 \ge 3\text{–}5\,\Delta V_{\max}$ |
| **Előtöltési nyomás $P_0$** | $8\text{ bar}$ | **$15\text{–}25\text{ bar}$** | Magasabb $P_0$ szükséges a kavitáció elkerüléséhez és $\alpha_{\text{air}}$ összenyomásához |
| **Kerékvető csúcsnyomás $P_{\max}$** | $283\text{–}368\text{ bar}$ | **$80\text{–}150\text{ bar}$** | Kisebb $m_{NSM}$ és kisebb kerékvető-sebesség, PTFE/acélfonatos tömlőhatár |

### 8.2.2 Kavitációs nyomáspadló, csúcsnyomás-korlát és termikus drift-korlát integrálása

A $(P_0, V_0)$ gázakkumulátor-tervezési térben **négy aktív nemlineáris egyenlőtlenségi kényszer** vágja ki a fizikailag megengedhető tervezési ablakot (*feasible design window*):

1. **Kavitációs nyomáspadló (teljes kirugózás + gyors kerékvető-lefutás):**
   $$P_{\min}(\mathbf{x}_{\text{hyd}}) = P_0 \left(\frac{V_0}{V_0 + \Delta V_{\text{reb}}}\right)^{n_{\text{ad}}} - \frac{\rho_{\text{oil}}}{2}\left(\frac{A_{\text{wheel}}\,v_{\text{reb,max}}}{C_d\,A_{\text{orif}}}\right)^2 \;\ge\; P_{\text{vap}} + \Delta P_{\text{safe}} \tag{V3-8.7}$$
   ahol $\Delta V_{\text{reb}} = A_{\text{wheel}} x_{\text{reb,max}}$, $n_{\text{ad}} = 1.4$ ($\text{N}_2$ gyors tranziensben), és $\Delta P_{\text{safe}} \ge 3\text{–}5\text{ bar}$ biztonsági tartalék. Ez a kényszer **alsó határt szab $P_0$-ra** és **felső határt $A_{\text{wheel}}/A_{\text{orif}}$-ra**!
2. **Csúcsnyomás-korlát (nagysebességű kerékvető-ütés):**
   $$P_{\max}(\mathbf{x}_{\text{hyd}}) = P_0 \left(\frac{V_0}{V_0 - \Delta V_{\text{bump}}}\right)^{n_{\text{ad}}} + \frac{\rho_{\text{oil}}}{2}\left(\frac{A_{\text{wheel}}\,v_{\text{bump,max}}}{C_d\,A_{\text{orif}}}\right)^2 \;\le\; \frac{P_{\text{rated}}}{SF_P} \tag{V3-8.8}$$
   FS-ben $P_{\text{rated}}/SF_P \approx 150\text{–}200\text{ bar}$. Ez **felső határt szab $P_0$-ra** és **alsó határt $V_0$-ra** (túl kicsi $V_0$-nál a $V_0 / (V_0 - \Delta V_{\text{bump}})^{1.4}$ tag exponenciálisan megugrik!).
3. **Gáztérfogat-felülési (membránvédelmi) korlát:** $V_0 - \Delta V_{\text{bump}} \ge V_{\min} \approx 0.15\,V_0$.
4. **Termikus hasmagasság-drift korlát (Endurance melegedés $\Delta T_{\text{gas}} = +25\text{ K}$):**
   Ideális gáztörvényből $P(T) \propto T_{\text{gas}}$, így az egyensúlyi hasmagasság-eltolódás a statikus $K_{\text{acc}}(x_{\text{stat}}) = n_{\text{iso}} P_{\text{sys}} A_{\text{wheel}}^2 / V_{\text{stat}}$ merevséggel:
   $$\bigl|\Delta h_{\text{therm}}\bigr| \approx \frac{A_{\text{wheel}}\,P_{\text{sys}}\,(\Delta T_{\text{gas}} / T_0)}{K_{w,\text{eff}}} \;\le\; \Delta h_{\text{therm,max}} \quad (\text{tipikusan } \le 1.5\text{ mm}) \tag{V3-8.9}$$

#### Végrehajtható 6 lépéses merevség- és akkumulátor-optimalizálási munkafolyamat
1. **Aero- vagy frekvencia-bázis rögzítése:** CFD megléte esetén $\delta_{\text{aero}}, \delta_{\text{clr}}, \varphi_{\text{plateau}}$ (Peixoto-kaszkád); hiányában $f_{h,F}, f_{h,R}, d\varphi/dn_y$ (Ventura Lecha-kaszkád).
2. **Soros gumiabroncs-kompenzáció és $MR$-ablak:** $K_w = K_r K_{\text{tire}}/(K_{\text{tire}} - K_r)$, majd $MR_{h,\min} = 2w/S_h$ és $MR_r$ meghatározása a katalógusrugókból.
3. **Anti-geometria és kombinált burkoló:** $\text{AD}_{\text{req}}, \text{AL}_{\min}$ kiszámítása, majd a kombinált rugóút ellenőrzése súrlódási ellipszisen (sebesség-skálázott aeróval).
4. **Segédrugó- és előfeszítés-zárás (mechanikus):** Ha $\delta_{h,\text{stat}} < \delta_{\text{droop}}$, $(K_{\text{hlp}}, d_{\text{hlp}})$ NLP megoldása az összeülési és előfeszítési kényszerekkel.
5. **Hidraulikus ablak-optimalizálás (HIS):** A $(P_0, V_0, A_{\text{wheel}}, A_{\text{orif}})$ NLP megoldása a kavitációs padló, a $150\text{ bar}$-os csúcsnyomás és a $\le 1.5\text{ mm}$-es termikus drift metszetében.
6. **Érzékenységi verifikáció:** $\pm 5\%$ CFD-bizonytalanságra és $\pm 25\text{ K}$ hőmérséklet-ingadozásra futtatott robusztussági ellenőrzés.

| Optimalizálási szempont | 4-sarkos + ARB | 3-elemű (*Third Spring*) | 2-módusú mechanikus *Decoupled* | 2-módusú roll-síkú / Hibrid *HIS* | 4-módusú passzív *HIS* |
|---|---|---|---|---|---|
| **Fő döntési változók** | $K_s, MR, K_{\text{ARB}}, \text{AD}$ | $K_s, K_{\text{3rd}}, MR, \text{AD}$ | $K_{s,h}, K_{s,r}, MR_h, MR_r, K_{\text{hlp}}, \text{AD}, \text{AL}$ | $K_{s,h}, A_{\text{wheel}}, A_{\text{central}}, P_0, V_0, \lambda_L$ | $A_{\text{wheel}}, A_{\text{central}}, P_{0,i}, V_{0,i}, A_{\text{orif}}, \lambda_L$ |
| **Kritikus aktív kényszer** | $K_\varphi \ge \frac{1}{4}K_h T^2$ | Heave/roll rugóút-ütközés | $\delta_{\text{clr}}$, $\text{AD}$ érzékenység ($6.9\%/\text{mm}$), előfeszítés | Kavitációs padló ($P_{\min}$) vs. csúcsnyomás ($P_{\max}$) | $P_{\min}, P_{\max}$, termikus drift ($\Delta T_{\text{gas}}$), $V_{\min}$ |
| **Soros $K_{\text{tire}}$ hatása** | Erős (roll & ride) | Erős (heave-nél) | **Kritikus** ($84\% \to 64\%$ roll túlélés $0.94 \to 0.4^\circ/g$) | Kritikus + $\beta_{\text{eff}}$ olaj/tömlő soros veszteség | Kettős soros veszteség ($K_{\text{tire}}$ + $\beta_{\text{eff}}(\alpha_{\text{air}})$) |
| **Segédrugó / előtöltés szerepe** | Opcionális (droop) | 3. elemnél gyakori | **Gyakran kötelező** (hátsó heave $\delta_{\text{stat}} < \delta_{\text{droop}}$) | Előtöltési nyomás $P_0$ látja el a funkciót | $P_0$ és $V_0$ egyszerre állítja a statikus egyensúlyt |
| **DAA vs. Multilink hatás** | DAA egyszerűbb; Multilink csak RC/camber miatt | DAA optimális | **Multilink** segíti az alacsony $h_{RC}$ + állandó $\text{AD}(z)$ tartását | DAA ajánlott (munkahenger-csomagolás) | DAA erősen ajánlott (tömeg és csővezetés) |

*8.1. táblázat: Mechanikus és hidraulikus merevség-optimalizálási összefoglaló, aktív kényszerek és DAA vs. Multilink topológia-hatás az 5 architektúrára (Peixoto, 2026; Ventura Lecha, 2025; Carlomagno, 2020 alapján).*

![V3-8.1. ábra](../figures/fig_v3_8_1.png)

**V3-8.1. ábra:** Hidraulikus és mechanikus rugóméretezési tervezési ablakok: (a) FS hidraulikus $(P_0, V_0)$ akkumulátor-ablak a négy aktív korláttal (kavitáció, csúcsnyomás, membrán-felülés, termikus drift) és az FS optimummal; (b) CAT17x bilineáris főrugó + segédrugó $F(x)$ karakterisztika ($K_m = 61.3\text{ N/mm}$, $K_{\text{hlp}} = 12\text{ N/mm}$).

---

## 8.3 Fejezet-összefoglaló

1. **Mechanikus merevség-optimalizálás:** Nagy $C_L A$-jú FS autón az aero-kényszer célérték-kaszkád ($\delta_{\text{aero}}, \delta_{\text{clr}}, \varphi_{\text{plateau}}$) kiváló kiindulópont, míg a közvetlen NLP képes egyszerre kezelni a $\pm 5\%$ CFD-bizonytalanságot, a $\partial \text{CoP}/\partial \theta = 10.2\%/^\circ$ bólintási vándorlást és a soros gumiabroncs-veszteséget. A kombinált rugóutat a súrlódási ellipszis sebesség-skálázott aero-burkolóján célszerű ellenőrizni, a kirugózási elemelkedést pedig kétfokozatú **segédrugóval** ($K_{\text{hlp}} d_{\text{hlp}} < F_{s,h,\text{stat}}$) kell kizárni.
2. **Hidraulikus akkumulátor-optimalizálás és FS-skálázás:** Carlomagno ($1554\text{ kg}$) sportautó-paraméterei ($133\text{ cm}^2, 1000\text{ cm}^3, 8\text{ bar}$) Formula Studentre skálázva $A_{\text{wheel}} \approx 4\text{–}8\text{ cm}^2$, $V_0 \approx 40\text{–}100\text{ cm}^3$ és $P_0 \approx 15\text{–}25\text{ bar}$ tartományba esnek; a $(P_0, V_0)$ tervezési ablakot szigorúan a kavitációs padló ($P_{\min}$), a kerékvető-csúcsnyomás ($P_{\max}$), a membrán-felülés és a termikus hasmagasság-drift metszi ki.

---

### Fejezet-specifikus irodalomjegyzék
- **Carlomagno, F. (2020).** *Modelling and simulation of a hydraulic interconnected suspension system for automotive applications.* MSc Thesis, Politecnico di Torino (Ch. 2.1–2.2, Table 2.1, Ch. 3.3.1).
- **Peixoto, G. (2026).** *Design of a Roll-Heave Decoupled Suspension for a Formula Student Prototype.* MSc Dissertation, FEUP – Universidade do Porto (Ch. 4.1–4.5, 4.8–4.9).
- **Ventura Lecha, M. (2025).** *Design and Optimization of a Mode-Decoupled Suspension System for a Formula Student Single-Seater.* BSc Thesis, ETSEIB – UPC (Ch. 5.1–5.2, Ch. 7.2).
