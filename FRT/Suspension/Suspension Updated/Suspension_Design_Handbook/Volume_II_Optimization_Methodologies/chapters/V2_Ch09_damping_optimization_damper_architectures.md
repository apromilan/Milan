# 9. fejezet: Csillapítás-optimalizálás és lengéscsillapító-elrendezési architektúrák (Kiemelt mélyelemzés)
*(Damping Optimization & Damper Layout Architectures — Mandatory Deep Dive)*

> **Folytonosság az I. kötettel és az 1–8. fejezettel:** Az I. kötet **8.1–8.2.** alfejezeteiben levezettük a 2-DOF negyedautó-modell $A_{RMS}$ dinamikus kerékterhelés-mutatóját, a nyomó/húzó aszimmetria alapjait és a szlalom terhelésátadási fáziskésés ($\phi_{\text{lag}}$) egyenleteit. A II. kötet **5–8. fejezeteiben** meghatároztuk a váz/bekötési átviteli hatásfokot ($\eta_{\text{stiff}}$), a nemlineáris $MR(z_w)$ görbét, a Guiggiani-féle $(\rho, \eta)$ modális csomópontokat, valamint a 3. heave-elem és az ARB merevségi felosztását. Ezeket az alapösszefüggéseket nem ismételjük meg; jelen kiemelt mélyelemző fejezetben **a négy fő lengéscsillapító-architektúra modális csillapítási mátrixait, az $MR(z_w)$-függő kétsebességű szelepelési skálázást, és a 4-sarkos korlátot áttörő szétválasztott csillapítás-optimalizálási módszertant** vezetjük le teljes mélységben.

---

## 9.1 Lengéscsillapító-elrendezési architektúrák rendszerszintű elemzése és kiválasztása

### 9.1.1 Hagyományos 4-sarkos független csillapítók (*4-Corner Independent Dampers*) és a modális csatolás korlátja

Egy hagyományos 4-sarkos futóműben mind a négy kerékhez egy-egy független lengéscsillapító ($c_{w,F}$ elöl, $c_{w,R}$ hátul kerékre redukálva) tartozik. Ha a tengely négy keréksebességét ($\dot{\mathbf{z}}_w = [\dot{z}_{FL}, \dot{z}_{FR}, \dot{z}_{RL}, \dot{z}_{RR}]^T$) áttesszük a jármű négy globális **modális koordinátájába** ($\dot{\mathbf{q}} = [\dot{z}_h,\; \dot{\theta},\; \dot{\varphi},\; \dot{w}]^T$: *heave, pitch, roll, warp*) a $\dot{\mathbf{z}}_w = \mathbf{T}\,\dot{\mathbf{q}}$ kinematikai mátrixszal, akkor a modális csillapítási mátrix:

$$\mathbf{C}_{\text{modal}} = \mathbf{T}^T\,\mathbf{C}_{\text{damper}}\,\mathbf{T}$$

Egy adott tengelyen (nyomtáv $T$, sarki kerékcsillapítás $c_w$) a szimmetrikus heave- és az antiszimmetrikus roll-csillapítás **kényszerítetten össze van csatolva**:

$$C_{\text{heave}} = 2\,c_w, \qquad C_{\text{roll}} = \frac{1}{2}\,c_w\, T^2 \quad \Longrightarrow \quad \frac{\zeta_{\text{roll}}}{\zeta_{\text{heave}}} = \frac{T^2}{4}\sqrt{\frac{K_{\text{heave,tot}}\, m_{\text{ax}}}{K_{\varphi,\text{susp}}\, I_{xx,\text{ax}}}}$$

**A 4-sarkos elrendezés alapvető fizikai csapdája (MATLAB-igazolás egy 3-rugós aero-FS első tengelyre: $m_{\text{ax},F} = 100.8\text{ kg}$, $I_{xx,F} = 16.8\text{ kg}\cdot\text{m}^2$, $T_F = 1.20\text{ m}$, $K_{\text{heave,tot}} = 110\text{ N/mm}$, $K_{\varphi,\text{susp}} = 600\text{ Nm/}^\circ$):**
- **Ha $c_w = 1400\text{ Ns/m}$-re állítjuk** a 2-DOF negyedautó tapadási optimumához ($A_{RMS,\min} = \mathbf{109.80\text{ N/mm}}$): $\zeta_{\text{roll}} = \mathbf{0.663}$ (kiváló dőléscsillapítás), **DE** a kemény 3. heave-rugó miatt $\zeta_{\text{heave}} = \mathbf{0.420}$ — az aero-platform heave/pitch módusa alulcsillapított marad és beleng bukkanókon!
- **Ha $c_w = 2400\text{ Ns/m}$-re emeljük** a $\zeta_{\text{heave}} = \mathbf{0.721}$ aero-kontroll eléréséhez: $\zeta_{\text{roll}}$ elszáll **$\mathbf{1.137}$-re** (túlcsillapított, lomha bekormányzás!), miközben $A_{RMS}$ $111.75\text{ N/mm}$-re romlik ($c_w = 3200\text{ Ns/m}$-nél már $\zeta_{\text{roll}} = 1.516$ és $A_{RMS} = 115.17\text{ N/mm}$!).

A 4-sarkos rendszer tehát a $(\zeta_{\text{heave}}, \zeta_{\text{roll}}, \sigma_{F_z})$ térben **egyetlen egydimenziós görbére kényszerül** — ha az egyik módus optimális, a másik szükségszerűen kompromisszumos!

---

### 9.1.2 3-elemű / 3-damperes rendszerek (*3-Element / 3-Damper Systems*)

A 8. fejezetben bevezetett 3. heave-rugóval párhuzamosan egy **dedikált 3. heave-lengéscsillapítót** ($c_{\text{heave},3}$) építünk be a két himbakar közé (vagy alternatívaként dedikált 3. roll-dampert). Ekkor a tengely modális csillapítási mátrixa:

$$C_{\text{heave}} = 2\,c_w + c_{\text{heave},3}, \qquad C_{\text{roll}} = \frac{1}{2}\,c_w\, T^2$$

**Hogyan töri át a 4-sarkos korlátot?** A fenti FS számpéldában a sarki dampereket az $A_{RMS}$- és roll-optimumon tartjuk ($c_w = 1800\text{ Ns/m} \Rightarrow \zeta_{\text{roll}} = \mathbf{0.853}$, $A_{RMS} = 109.99\text{ N/mm}$), és hozzáadunk egy $c_{\text{heave},3} = 1200\text{ Ns/m}$-es központi heave-dampert: ezzel $\zeta_{\text{heave}}$ **$0.541$-ről $\mathbf{0.721}$-re ugrik**, miközben $\zeta_{\text{roll}}$ **pontosan változatlan marad**! Ráadásul a 3. heave-damper kis sebességű (LS) szelepelése agresszívan fékezi a fékezési bólintást és az aero-süllyedést, míg a sarki damperek nagysebességű (HS) *blow-off* szelepei puhán elnyelik az egykerekes kerékvetőket (Newey, 2017; Guiggiani, 2014, Ch. 8.8, p. 268).

---

### 9.1.3 Teljesen szétválasztott modális elrendezések (*Fully Decoupled Modal Layouts*)

Ha a sarki lengéscsillapítókat teljesen elhagyjuk ($c_w = 0$), és tengelyenként egy **dedikált heave-dampert** ($c_H$) valamint egy **dedikált roll-dampert** ($c_R$) hajtunk meg T-bar / Z-bar / himbakaros mechanizmussal (2 damper/tengely; Staniforth, 1988; Dixon, 1996, Ch. 4.10, p. 210), akkor a tengely modális mátrixa tisztán diagonális:

$$\mathbf{C}_{\text{ax,decoupled}} = \begin{bmatrix} c_H & 0 \\ 0 & c_R \end{bmatrix}$$

- **Előny:** A teljes $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ sík szabadon bejárható (pl. magas $\zeta_{\text{heave}} = 0.75$ az aero-platformhoz és alacsonyabb $\zeta_{\text{roll}} = 0.55$ az éles szlalom-reakcióhoz, amely 3-damperes rendszerrel sem érhető el, ha $c_w$ már önmagában túllépi $\zeta_{\text{roll}}$-t!).
- **Korlát és tömeg/súrlódási ár:** (1) Egykerekes *wheel-hop* ($10\text{–}18\text{ Hz}$) módban a kerék egyszerre mozdítja a heave- és a roll-mechanizmust, így az egykerekes csillapítás $c_{w,\text{1-wheel}} = \frac{1}{4} c_H + c_R/T^2$ továbbra is csatolt; (2) A T-bar/Z-bar csuklóinak többlet mechanikai súrlódása (*stiction*) és rugalmassága (*compliance*) könnyen rontja a kis amplitúdójú talajkövetést (Dixon, 1996, Ch. 4.13, p. 219). A **4-módusú (heave/roll/pitch/warp) teljes szétcsatolás** elvben megvalósítható, de FS tömeg- és csomagolási korlátok mellett túl bonyolult.

---

### 9.1.4 Mechanikusan és hidraulikusan összekapcsolt rendszerek (*Interconnected / FRIC*) és az *Inerter*

- **Első–hátsó hidraulikus keresztcsatolás (Tenneco Kinetic & F1 FRIC-elv):** Kőfalusi (2014, 3.4.4. fej., pp. 38–39) részletezi a Tenneco Kinetic rendszert, ahol az első és hátsó hidraulikus munkahengerek keresztbe kötött olajterei átlós *warp* mozgásnál szabadon átengedik az olajat ($K_{\text{warp}}, C_{\text{warp}} \to 0$ — tökéletes kerékvető-elnyelés!), tiszta dőléskor (*roll*) vagy bólintáskor (*pitch*) viszont az ellentétes nyomások hidraulikusan összezárnak, nagy roll-/pitch-merevséget és -csillapítást adva! Az F1-es **FRIC** (*Front-to-Rear Interconnected Suspension*) ugyanezt az elvet alkalmazta a fékezési bólintás csökkentésére és az aero-platform szintezésére (Guiggiani, 2014, Ch. 8.8, pp. 267–268).
- **Az *Inerter* (J-damper) mint nagyfrekvenciás tapadás-optimalizáló:** Az inerter relatív gyorsulással arányos erőt fejt ki ($F_b = b(\ddot{z}_1 - \ddot{z}_2)$), így a frekvenciatartományban a rugómerevség $K_w \to K_w - b\Omega^2$ alakban módosul (Guiggiani, 2014, Ch. 8.2.1 & 8.3.3, pp. 243–251). Statikus és lassú aero-terheléseknél ($\Omega \approx 0$) megmarad a teljes kemény rugómerevség, a $10\text{–}20\text{ Hz}$-es kerék-ugrálási sávban viszont az inerter „lágyítja” a futóművet, drasztikusan csökkentve $\sigma_{F_z}$-t (jellemzően $10\text{–}20\%$-kal keményebb rugót enged meg tapadásvesztés nélkül!).

![V2-9.1. ábra](../figures/fig_v2_9_1.png)

**V2-9.1. ábra:** A négy fő Formula Student lengéscsillapító-architektúra (klasszikus 4-sarkos, 3-damperes +Heave, 2-damperes teljesen szétválasztott, hidraulikus *interconnected*) modális erőfolyam-sémája (*Heave/Pitch*, *Roll*, *Warp*) és összehasonlító értékelése.

---

### 9.1.5 Működtetési és csomagolási hatások: $MR(z_w)$-skálázás, *compliance*, *stiction* és hőterhelés

1. **A nemlineáris $MR(z_w)$ kettős skálázási hatása és a *blow-off* töréspont vándorlása:** A keréksebesség és a dugattyúsebesség kapcsolata $v_d = v_w / MR(z_w)$, a kerékre redukált csillapítóerő pedig $F_w(v_w) = F_d\!\left(v_w / MR(z_w)\right) / MR(z_w)$. Egy kétsebességű degresszív dampernél ($v_{d,\text{knee}} = 50\text{ mm/s}$, $c_{LS} = 2500\text{ Ns/m}$, $c_{HS} = 900\text{ Ns/m}$):
   - A kerékszintű meredekség **$1/MR^2$-rel** skálázódik ($MR = 0.90 \to 1.35$ változásra $c_{w,LS}$ **$3086.4 \to 1371.7\text{ Ns/m}$-re, azaz $-55.6\%$-kal zuhan!**).
   - A szelepnyitási töréspont (*blow-off knee*) **lineárisan** eltolódik: $v_{w,\text{knee}} = MR(z_w)\,v_{d,\text{knee}}$ ($45.0 \to 67.5\text{ mm/s}$, **$+50\%$ eltolódás!**).
   - **Kritikus tervezési szabály:** Túl nagy $MR$ ($MR > 1.35\text{–}1.50$, azaz túl rövid damper-löket a kerékúthoz képest) drasztikusan lecsökkenti a dugattyúsebességet ($v_d \downarrow$), így a kis sebességű tartományban a gömbfej-holtjáték és a tömítés-rugalmasság elnyeli a finom csillapítást! Optimális tartomány: $MR_0 \in [0.95, 1.15]$ (közvetlen *direct-acting* vs. pushrod/pullrod összehasonlításban a himbakaros elrendezés teszi lehetővé az optimális $MR_0$ beállítását).
2. **Beépítési rugalmasság (*installation compliance*) és *boulevard jerk*:** Ha a himbakar-tartó vagy pushrod rugalmassága (5. fejezet) sorosan kapcsolódik a damperrel, a nagyfrekvenciás útgerjesztést a csillapítatlan konzol-hajlás „rövidre zárja” (*series spring softening* a damper előtt). A csuklók és tömítések Coulomb-súrlódása (*stiction*) kis erőknél összezárja a futóművet (*boulevard jerk*: a kasztni és a kerék egy tömbként pattog a csillapítatlan gumin; Dixon, 1996, Ch. 4.13, p. 219).
3. **Termikus konzisztencia (22 km Endurance) és kavitáció:** A disszipált mozgási energia közvetlenül melegíti a damperolajat ($c_p \approx 2.5\text{ J/(g}\cdot\text{K)}$, egyetlen löket akár $+0.5^\circ\text{C}$ lokális hőmérséklet-emelkedést okoz; Dixon, 1996, Ch. 4.12, p. 218). Rövid löketű (nagy $MR$-ű), kis olajtérfogatú FS dampereknél Endurance-on az olaj viszkozitásesése (*thermal fade*) elhangolja a kis sebességű csillapítást — ezt nagy viszkozitási indexű olajjal, külső tartályos (*remote reservoir*) egycsöves (*monotube*) nitrogéntöltésű ($p_{\text{gas}} \approx 1.5\text{–}2.5\text{ MPa}$) kivitellel előzzük meg, amely egyben meggátolja a $100\text{ kPa}$ alatti kavitációt és olajhabosodást is (Dixon, 1996, p. 215; Milliken & Milliken, 1995, Ch. 22.6, p. 823).
4. **DAA vs. 5-linkes Multilink (ML) topológia hatása:** 5-linkes ML futóművön a $+4$ extra gömbfej/sarok megnöveli a parazita súrlódást (*stiction*), a kerékagyra kötött pushrod pedig kormányzáskor enyhén módosítja $MR(\delta)$-t — ezért ML esetén alacsony súrlódású, precíziós teflonbetétes gömbfejek és $MR_0 \approx 1.00$ körüli himbakar-áttétel kiemelten fontos!

![V2-9.2. ábra](../figures/fig_v2_9_2.png)

**V2-9.2. ábra:** A nemlineáris áttételi viszony ($MR(z_w)$) négyzetes csillapítási skálázása és a $v_{w,\text{knee}}$ töréspont eltolódása kerékszinten, valamint a soros beépítési merevség ($K_{\text{install}}$) okozta nagyfrekvenciás csillapítási hatékonyságvesztés a 13 Hz-es kerék-hop tartományban.

---

## 9.2 Kétsebességű, aszimmetrikus és modális csillapítás-optimalizálás

### 9.2.1 Kis sebességű tartomány (*Low-Speed*, $v_d < 50\text{–}100\text{ mm/s}$: LSC / LSR)
A kis dugattyúsebességeket a karosszéria-mozgások ($1\text{–}4\text{ Hz}$: roll, pitch, heave) dominálják. Mivel az I. kötet 8.2.3. alfejezetében igazoltuk, hogy egy merev aero-FS autón a szlalom fáziskésése ($\phi_{\text{lag}}$) önmagában kicsi ($< 0.5^\circ$), az LSC és LSR valódi optimalizálási szerepe:
1. **Tranziens kanyarbejárati/kijárati $\text{LLTD}$-irányítás:** A bekormányzás első $0.1\text{–}0.25\text{ s}$-ában az első LSC és a hátsó LSR növelése gyorsítja az első tengely terhelésátadását (stabilabb, kevésbé túlkormányozott bejárat), míg a hátsó LSC / első LSR növelése élesebb bejáratot és lassabb fékezés-végi orr-emelkedést (*pitch-back*) ad az állandósult apex-$\text{TLLTD}$ megváltoztatása nélkül (Smith, 1978).
2. **Aero-platform sebesség-kontroll:** A 3. heave-damper kis sebességű csillapítása ($\zeta_{\text{heave,LS}} \approx 0.65\text{–}0.85$) csillapítja a féktávon fellépő bólintási túllendülést, megőrizve a $\text{CoP}$-stabilitást (Cambiaghi & Gadola, 1998, SAE 983023).

### 9.2.2 Nagy sebességű tartomány (*High-Speed*, $v_d > 100\text{–}300\text{ mm/s}$: HSC / HSR)
A nagy dugattyúsebességeket az útfelületi egyenetlenségek (ISO C PSD), a $10\text{–}18\text{ Hz}$-es kerék-ugrálás (*wheel-hop*) és a $25\text{–}40\text{ mm}$-es kerékvetők ($v_w > 0.5\text{ m/s}$) keltik. A passzív futómű alap-kompromisszuma miatt (Rajamani, 2006, Ch. 10.6–10.8, pp. 305–315; Milliken & Milliken, 1995, Ch. 22.4, p. 811) a nagy sebességű szelepelésnek **degresszívnek (*blow-off*)** kell lennie ($c_{HS} \approx 0.30\text{–}0.45\, c_{LS}$), hogy a $5\text{–}12\text{ Hz}$-es sávban ne zárja hidraulikusan össze a kereket a vázzal, miközben a $15\text{–}18\text{ Hz}$-es kerék-ugrálási csúcsot $\zeta_{\text{unsprung}} \approx 0.35\text{–}0.50$ értékkel elnyomja.

### 9.2.3 Nyomó/húzó aszimmetria (*Bump/Rebound*) és arányos csillapítás
- **Optimális $c_{\text{comp}}/c_{\text{reb}}$ arány:** Dixon (1996, Ch. 4.12, pp. 216–217) alapján a teljes csillapítás $60\text{–}70\%$-a húzó (*rebound*), $30\text{–}40\%$-a nyomó (*bump*) irányban ideális (azaz $c_{\text{reb}}/c_{\text{comp}} \approx 1.5\text{–}2.3$). Ha $c_{\text{reb}}/c_{\text{comp}} > 2.5\text{–}3.0$, egyenetlen pályán **damper jacking** lép fel: a húzóirányú nettó átlagerő behúzza a karosszériát a rugóútba, csökkentve $h_{\text{dyn}}$-t a *stall*-határ felé!
- **Guiggiani-féle arányos csillapítási feltétel:** A 6. fejezetben meghatározott fix, szinkron pitch–heave modális csomópontok fenntartásához az első és hátsó tengely kis sebességű heave-csillapításának követnie kell a soros ride merevségek arányát (Guiggiani, 2014, Ch. 8.5.3 & 8.7, Eqs. 8.67, p. 257):
  $$\frac{c_{\text{heave},F}}{K_{r,\text{ax},F}} \approx \frac{c_{\text{heave},R}}{K_{r,\text{ax},R}} = \beta$$

---

## 9.3 Kvantitatív optimalizálási módszertan és architektúra-választási keretrendszer

### 9.3.1 Explicit matematikai optimalizálási feladat mind a 4 architektúrára

- **Döntési változók (architektúra-függő dimenzióval):**
  $$\mathbf{x}_{\text{damp}} = \begin{bmatrix} \mathbf{c}_{LS,c},\; \mathbf{c}_{LS,r},\; \mathbf{c}_{HS,c},\; \mathbf{c}_{HS,r},\; \mathbf{v}_{\text{knee}} \end{bmatrix}^T$$
  *(4-sarkosnál: elöl/hátul sarki damperek; 3-damperesnél: +3. heave-damper; teljesen szétválasztottnál: külön heave- és roll-damper vektor; összekapcsoltnál: +keresztcsatorna-szelep és opcionális $b$ inertancia.)*
- **Pályasúlyozott többkritériumú célfüggvény:**
  $$\min_{\mathbf{x}_{\text{damp}}} \; J_{\text{damp}} = w_{\text{grip}} \frac{\sigma_{F_z}^2(\mathbf{x}_{\text{damp}})}{\sigma_{F_z,\text{ref}}^2} + w_{\text{trans}} \left[\left(\frac{\phi_{\text{lag}}}{\phi_{\text{ref}}}\right)^2 + \left(\frac{\Delta\text{LLTD}_{\text{trans}}}{\Delta\text{LLTD}_{\text{ref}}}\right)^2\right] + w_{\text{aero}} \frac{\int_0^T \left(\Delta h_{\text{heave}}^2 + L^2\theta^2\right) dt}{H_{\text{ref}}^2} + w_{\text{kerb}} \frac{F_{z,\text{peak,kerb}}}{F_{\text{ref}}}$$
  *(Endurance/Autocross aero-FS súlyok: $w_{\text{grip}} = 0.40$, $w_{\text{aero}} = 0.30$, $w_{\text{trans}} = 0.15$, $w_{\text{kerb}} = 0.15$.)*
- **Fizikai és üzemi kényszerek:**
  1. **Kavitációs határ:** $p_{\min}(v_{d,\max}) = p_{\text{gas}} - \Delta p_{\text{valve}} > 100\text{ kPa}$ (Dixon, 1996, p. 215).
  2. ***Damper jacking* korlát:** $c_{\text{reb}} / c_{\text{comp}} \in [1.3,\; 2.4]$ és $|\overline{\Delta z}_{\text{jack,PSD}}| \le 1.5\text{ mm}$ ISO C pályán.
  3. **Arányos csillapítási tűrés:** $\left|\frac{c_{\text{heave},F}/K_{r,\text{ax},F}}{c_{\text{heave},R}/K_{r,\text{ax},R}} - 1\right| \le 0.15$.
  4. **Termikus Endurance-korlát:** $\Delta T_{\text{oil}}(22\text{ km}) \le 45^\circ\text{C}$ (viszkozitás-stabilitás).
  5. **Rendszertömeg és csomagolás:** $m_{\text{damp,sys}} \le m_{\max}$.

![V2-9.3. ábra](../figures/fig_v2_9_3.png)

**V2-9.3. ábra:** Elérhető $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ modális csillapítási tartományok és a tapadás-ingadozás ($\sigma_{F_z}/F_{z0}$) vs. dőlés-beállási idő ($t_{\text{settle}}$) Pareto-front összevetése 4-sarkos, 3-damperes és teljesen szétválasztott (*decoupled*) architektúrákra.

---

### 9.3.2 Célérték-alternatíva, döntési fa és összehasonlító mátrixok

**Célérték-alapú alternatíva és összehasonlítás:**
A célérték-módszer modális relatív csillapítási célokat tűz ki: $\zeta_{\text{heave,LS}} \approx 0.65\text{–}0.80$, $\zeta_{\text{roll,LS}} \approx 0.60\text{–}0.75$, $\zeta_{\text{unsprung,HS}} \approx 0.35\text{–}0.50$ ($c_{\text{comp}}/c_{\text{reb}} \approx 0.55\text{–}0.65$), és az 1-DOF kritikus csillapításból számolja ki $c_d = \zeta\, c_{\text{crit}}\, MR_0^2$-t.
- **Konvergencia:** Aero nélküli, 2-rugós FS autón a célérték-módszer közel optimális 4-sarkos klikk-beállítást ad.
- **Divergencia:** 3-rugós aero-autón, kétsebességű degresszív szelepelésnél és nemlineáris $MR(z_w)$ mellett a lineáris 1-DOF célérték nem kezeli sem a $v_{w,\text{knee}}$ eltolódását, sem az ISO C spektrális $\sigma_{F_z}$-t, sem a *damper jacking* nemlinearitását — ezeket a többcélú optimalizáló oldja meg egzaktul.

**Formula Student lengéscsillapító-architektúra döntési algoritmus (lépésről lépésre):**
1. **Aero- és rugó-architektúra ellenőrzése:** Ha az autó 2-rugós ($C_L A < 3.0\text{ m}^2$) $\to$ **4-sarkos, 4-utas (LSC/LSR/HSC/HSR) állítható damper** (legkisebb tömeg és *stiction*).
2. **Nagy aero + 3. heave-rugó esetén ($C_L A \ge 3.5\text{ m}^2$):** Ellenőrizzük a 4-sarkos csatolási arányt ($\zeta_{\text{roll}}/\zeta_{\text{heave}}$). Ha az $A_{RMS}$-optimális sarki dampernél $\zeta_{\text{heave}} < 0.55$ $\to$ válasszuk a **3-damperes rendszert** (elöl dedikált 3. heave-damperrel, hátul 2 sarki damperrel — a legjobb teljesítmény/komplexitás arány FS-ben!).
3. **Csúcsszintű monocoque + dedikált 4-post/K&C validáció esetén:** Vizsgáljuk a **teljesen szétválasztott (2 damper/tengely)** vagy **inerterrel kiegészített** 3. elemet, szigorú *stiction*-méréssel ($< 30\text{ N}$ keréken).
4. **Szelepelés és $MR$ hangolás:** Rögzítsük $MR_0 \in [0.95, 1.15]$-re (kerülve a túl nagy $MR$-t!), állítsuk be a $v_{d,\text{knee}} \approx 40\text{–}60\text{ mm/s}$ töréspontot, ellenőrizzük az arányos csillapítást ($\beta_F \approx \beta_R$) és a $c_{\text{reb}}/c_{\text{comp}} \le 2.4$ korlátot, majd validáljuk dinamométeren és pályateszten (olajhőmérséklet-méréssel!).

#### 9.1. táblázat: A 4 fő lengéscsillapító-architektúra teljes körű összehasonlítása Formula Student alkalmazásra

| Szempont | 1. 4-sarkos független | 2. 3-elemű / 3-damperes (Sarok + 3. Heave) | 3. Teljesen szétválasztott (Heave + Roll, 2/tengely) | 4. Összekapcsolt (FRIC / Kinetic) + Inerter |
|---|---|---|---|---|
| **Független csillapított módusok** | 2 (elöl/hátul, heave–roll csatolt!) | **3–4** (roll + kerék-hop külön a heave-től) | **4** (heave és roll 100% független elöl/hátul) | **4 + frekvencia-szelektív** (warp = 0, inerter) |
| **Elérhető $(\zeta_{\text{heave}}, \zeta_{\text{roll}})$ tér** | 1D egyenes (erős kompromisszum!) | Félsík ($\zeta_{\text{heave}} \ge \zeta_{\text{heave,corner}}$) | **Teljes 2D sík** | **Teljes 4D modális tér** |
| **Kerék-ugrálás ($\sigma_{F_z}$) & kerékvető** | Jó (ha nem túl kemény az aero miatt) | **Kiváló** (lágy sarki HSC + kemény 3. LS!) | Közepes–jó (mechanizmus-*stiction* korlátoz!) | **Elméleti legjobb** (zéró warp + inerter) |
| **Tömeg, csomagolás, *stiction*** | **Legjobb** (4 egység, min. súrlódás) | Jó (+1–2 kis heave-damper, alacsony *stiction*) | Közepes–rossz (T-bar/Z-bar csuklósúrlódás) | Legrosszabb (hidraulika, tömítések, légtelenítés) |
| **FS megtérülés és ajánlás** | **Ideális kis/közepes aero-hoz** | **Legjobb választás nagy aero-FS autóhoz!** | Csak precíziós CNC-vel és K&C padon ajánlott | Kutatási/csúcskategória (FS szabályzat-ellenőrzés!) |

#### 9.2. táblázat: Csillapítási paraméterek érzékenységi és hibamód-mátrixa

| Paraméter / Hiba | Előnyök (*Pros*) | Hátrányok (*Cons*) | Csatolt mellékhatás / Tipikus FS hibamód |
|---|---|---|---|
| **Túl nagy $MR_0$ ($> 1.40$)** | Rövidebb damper-löket, könnyebb csomagolás | Kicsi dugattyúsebesség ($v_d = v_w/MR$), $1/MR^2$ csillapításvesztés | Holtjáték-dominancia, rossz LS szelepfelbontás, gyors rövid-löketű olajmelegedés! |
| **Nem-arányos csillapítás ($\beta_F \neq \beta_R$)** | — (gyakran véletlen elhangolás eredménye) | Megszűnnek a fix pitch–heave csomópontok | Vándorló csomópontok bukkanó után $\to$ bizonytalan aero-CoP és pilóta-érzet (Guiggiani, 2014) |
| **Túlzott rebound ($c_{\text{reb}}/c_{\text{comp}} > 2.5$)** | Megfogja a rugó-visszarúgást sima pályán | ***Damper jacking*** egyenetlen aszfalton (Dixon, 1996) | Az autó „behúzza magát” a rugóútba $\to$ hasmagasság-vesztés és váratlan diffúzor-*stall* |
| **Túl magas HSC / elmaradó *blow-off*** | Nagy ütés-ellenállás felülés ellen | Hidraulikus összezárás $5\text{–}15\text{ Hz}$-en (Rajamani, 2006) | Kerék elpattogása kerékvetőn, drasztikus $\sigma_{F_z}$ növekedés és tapadásvesztés |
| **Szétválasztott mechanizmus *stiction*** | — | Coulomb-súrlódási holtsáv (*boulevard jerk*) | Kis amplitúdójú bukkanókon merev futómű, kereszt-tömegeloszlási hiszterézis ($\pm 2\%$) |

---

### Hivatkozott források (9. fejezet)

- **Cambiaghi, D. & Gadola, M. (1998):** *Suspension System Testing and Tuning with the Use of a Four-Post Rig* (SAE Technical Paper 983023), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 187–196.
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 4.10–4.13 (*Roll/Pitch Springing, Damper Types, Valving Stages, Thermal Capacity & Parasitic Friction*, pp. 209–221).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics: Handling, Braking, and Ride of Road and Race Cars*, Springer — Ch. 8.2–8.8 (*Road Holding Optimization, Inerter, Proportional vs. Non-Proportional Damping & Interconnected Suspensions*, pp. 243–269).
- **Kőfalusi, P. (2014):** *Futómű rendszerek mechatronikája*, TÁMOP-4.1.2 — 3.4.4. fejezet (*Tenneco Kinetic hidraulikus összeköttetés*, pp. 38–39).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 22.4 & Ch. 22.6 (*Racing Application, Load Fluctuation Rate, Monotube Pressurization & Aerodynamics-Critical Damping*, pp. 810–811, 822–823).
- **Newey, A. (2017):** *How to Build a Car*, HarperCollins — *Third Spring / Heave Damper & Kerb Compliance Principles*.
- **Rajamani, R. (2006):** *Vehicle Dynamics and Control*, Springer — Ch. 10.6–10.8 (*Sprung/Unsprung Mode Damping Trade-Offs & High-Frequency Harshness*, pp. 305–315).
- **Smith, C. (1978):** *Tune to Win*, Aero Publishers — *Shock Absorbers & Practical Transient Balance Tuning*.
- **Staniforth, A. (1988):** *Competition Car Suspension: Design, Construction, Tuning*, Haynes — *Monoshock & Decoupled Damper Layouts*.
