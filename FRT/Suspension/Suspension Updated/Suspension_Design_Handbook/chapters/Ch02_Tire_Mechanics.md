# 2. fejezet: Gumiabroncs-mechanika és gumiadat-elemzési módszertan (Alapozás)

Egy versenyautó teljesítményének fizikai felső korlátját az a négy, tenyérnyi méretű gumi–aszfalt érintkezési felület (*contact patch*) szabja meg, amelyen keresztül minden gyorsító-, fék- és kanyarodóerő átadódik az útra (Hallum, 1998, SAE 983028, p. 3; Szűcs, 2015, 2. fej., 7. o.). A futómű egyetlen feladata e négy kontaktfolt normálterhelésének ($F_z$), dőlésszögének ($\gamma$), kúszási szögének ($\alpha$), hosszirányú csúszásának ($\kappa$) és termikus állapotának optimális tartományban tartása. Ezért a futóműtervezés első tartalmi lépése **nem a lengőkar-geometria**, hanem a gumiabroncs nemlineáris erőgeneráló mechanizmusainak, terhelésérzékenységének, merevségének és a TTC-mérési adatoknak a mélyreható megértése.

---

## 2.1 A gumiabroncs mint nemlineáris erőgenerátor (Erők, nyomatékok, kúszás)

### 2.1.1 Kúszási definíciók és a kefe-modell (*Brush Model*) fizikai szemlélete

Egy gumikerék csak akkor képes vízszintes erőket ($F_x, F_y$) létrehozni, ha a futófelület gumi-elemei a talajhoz képest elasztikusan deformálódnak, majd a kontaktfolt hátsó részén mikroszkopikus csúszásba mennek át. Ezt a kinematikai eltérést két dimenziótlan kúszási mennyiség írja le (Pacejka, 2006, Ch. 2.2; Guiggiani, 2014, Ch. 2.7, pp. 26–31; Szűcs, 2015, 2.1.1. fej., 7–8. o.):

- **Oldalkúszási szög (*Slip Angle*, $\alpha$):** A kerék középsíkja és a kerékközéppont haladási sebességvektora közötti szög:
  $$\alpha = -\arctan\!\left(\frac{v_y}{v_x}\right)$$
  *(ISO-konvencióban pozitív $\alpha$ pozitív $+Y$ irányú oldalerőt $F_y > 0$ generál.)*
- **Hosszirányú csúszás (*Longitudinal Slip Ratio*, $\kappa$):** A kerék kerületi sebességének és haladási sebességének relatív különbsége:
  $$\kappa = \frac{\Omega R_{\text{eff}} - v_x}{v_x}$$
  ahol $\Omega$ a kerék forgási szögsebessége, $R_{\text{eff}}$ a hatásos gördülési sugár. Tiszta gördülésnél $\kappa = 0$, hajtáskor $\kappa > 0$, fékezéskor $\kappa < 0$ (blokkolt keréknél $\kappa = -1$).

**A kefe-modell (*Brush Model*) levezetése (Pacejka, 2006, Ch. 3.2.1, pp. 96–101):**
A kontaktfolt fizikájának megértéséhez modellezzük a futófelületet $2a_c$ hosszúságú, egymástól független, $c_{py}$ egységnyi hosszra eső oldalirányú merevségű elasztikus „sörték” sorozataként, parabolikus normál-nyomáseloszlással ($q_z(x) = \frac{3 F_z}{4 a_c}\left(1 - \frac{x^2}{a_c^2}\right)$, ahol $x \in [-a_c, +a_c]$, $+a_c$ a belépő él).

1. **Tapadási zóna (*adhesion zone*):** A belépő élen ($x = a_c$) talajra érő sörte elmozdulása zérus, majd hátrafelé haladva lineárisan elhajlik: $v_{\text{def}}(x) = (a_c - x)\tan\alpha$. A helyi nyíróerő-sűrűség $q_y(x) = c_{py}(a_c - x)\tan\alpha$.
2. **Csúszási határ (*breakaway point*, $x_t$):** A sörte addig tapad, amíg $q_y(x) \le \mu q_z(x)$. Kis kúszási szögnél a tapadási zóna dominál; a csúszás a kilépő élnél ($x = -a_c$) indul meg, és $\alpha$ növelésével a $x_t$ határpont előre vándorol. Bevezetve a dimenziótlan kúszási paramétert:
   $$\theta_y = \frac{2 c_{py} a_c^2}{3 \mu F_z}, \qquad \sigma_y = \tan\alpha$$
   teljes csúszás a $\sigma_{y,\text{sl}} = 1/\theta_y$ kritikus kúszásnál következik be.
3. **Eredő oldalerő és visszaállító nyomaték ($\vert\sigma_y\vert \le \sigma_{y,\text{sl}}$ tartományban):** A $q_y(x)$ és $x \cdot q_y(x)$ integrálása a tapadási és csúszási zónán zárt alakban adja (Pacejka, 2006, Ch. 3.2.1):
   $$F_y(\alpha) = \mu F_z \left[ 3\theta_y\sigma_y - 3(\theta_y\sigma_y)^2 + (\theta_y\sigma_y)^3 \right]$$
   $$M_z(\alpha) = -\mu F_z a_c \left[ \theta_y\sigma_y - 3(\theta_y\sigma_y)^2 + 3(\theta_y\sigma_y)^3 - (\theta_y\sigma_y)^4 \right]$$

*Kritikus fizikai következmény — a pneumatikus utánfutás ($t_p$) eltűnése:*
Mivel $M_z = -t_p F_y$, kis szögnél ($\sigma_y \to 0$) a kezdeti kanyarodási merevség $C_\alpha = \left.\frac{\partial F_y}{\partial \alpha}\right|_{\alpha=0} = 2 c_{py} a_c^2$, a kezdeti pneumatikus utánfutás pedig $t_{p,0} = \frac{a_c}{3}$. Ahogy $\alpha$ növekszik, a csúszási zóna levágja a kontaktfolt hátsó részének erőkarját: **$t_p(\alpha)$ monoton csökken, ezért $M_z$ már jóval a csúcs $F_y$ elérése előtt (versenyguminál $\alpha \approx 1\text{–}3^\circ$-nál!) eléri maximumát, majd a csúszáshatár közelében nullára esik és előjelet is válthat** (Hallum, 1998, p. 3; Szűcs, 2015, 2.1.1. fej., 9. o.). Ez adja a pilóta számára a „kormány el könnyülésének” természetes figyelmeztető jelét a tapadási határ előtt — amelyet a 9. fejezetben a mechanikai utánfutással ($t_m$) hangolunk össze!

### 2.1.2 A Magic Formula, kombinált csúszás és kerékdőlési tolóerő (*Camber Thrust*)

Valós gumiabroncsoknál a kefe-modell idealizációit (karkasz-hajlás, hőmérséklet, csúszási súrlódás visszaesése) a félempirikus **Pacejka Magic Formula** váltja ki (Pacejka, 2006, Ch. 4.3; Guiggiani, 2014, Ch. 2.10, p. 38):

$$Y(X) = D \sin\!\Big(C \arctan\!\big[B X - E\big(B X - \arctan(B X)\big)\big]\Big) + S_V, \qquad X = x + S_H$$

ahol:
- **$D$ (Peak factor):** a görbe csúcsértéke (pl. $D_y = \mu_y F_z$);
- **$C$ (Shape factor):** a görbe alakja és a csúcs utáni visszaesés meredeksége (tipikusan $C_y \approx 1.3$, $C_x \approx 1.65$);
- **$B$ (Stiffness factor):** a kezdeti meredekség a három paraméter szorzata: **$B C D = C_\alpha$** (ill. $C_\kappa$);
- **$E$ (Curvature factor):** a csúcs helyét ($\alpha_{\text{peak}}$) és a csúcs körüli görbületet finomhangolja;
- **$S_H, S_V$:** eltolások a kónikusság (*conicity*) és öv-kormányzás (*ply-steer*) modellezésére (Dixon, 1996, Ch. 2.14, p. 112).

**Kombinált csúszás (*Combined Slip*):**
Kanyarbejáraton (fékezés + kanyarodás) és kanyarkijáraton (gyorsítás + kanyarodás) egyszerre hat $\alpha$ és $\kappa$. Mivel a futófelület ugyanabból az adhéziós kapacitásból táplálkozik, a két erő a **súrlódási ellipszis** (*friction ellipse*) korlátján belül marad (Szűcs, 2015, 2.1.4. fej., 12–13. o.; Pacejka, 2006, Ch. 4.2.2):

$$\left(\frac{F_x}{F_{x,\max}(F_z)}\right)^2 + \left(\frac{F_y}{F_{y,\max}(F_z)}\right)^2 \le 1$$

Ha egy keréken $\kappa$-t növeljük (pl. erős kigyorsítás vagy fékblokkolás), az elérhető $F_y$ drasztikusan leesik — ezért kritikus 4WD FS autónál a nyomatékvektorozás és kipörgésgátlás optimális slip-ablakban tartása ($\kappa \approx 0.04\text{–}0.06$, Szűcs, 2015, 19. o.).

**Kerékdőlési tolóerő (*Camber Thrust*, $F_{y,\gamma}$) és szerkezeti függése:**
Megdöntött keréknél a futófelület kúp-szerű görbülése miatt már $\alpha = 0$-nál is oldalirányú erő ébred: $F_{y,\gamma} \approx C_\gamma \gamma$. A **karkasz szerkezete** alapvetően meghatározza a camber-érzékenységet (Dixon, 1996, Ch. 2.14, pp. 113–114):
- **Diagonál (*bias-ply*) versenygumi** (pl. sok Hoosier FS slick): magas camber-együttható ($C_\gamma / F_z \approx 0.018\text{ /}^\circ$, $C_\gamma / C_\alpha \approx 0.15$).
- **Radiál (*radial-ply*) gumi:** alacsonyabb camber-együttható ($C_\gamma / F_z \approx 0.008\text{ /}^\circ$, $C_\gamma / C_\alpha \approx 0.05$), viszont ~40%-kal nagyobb kanyarodási merevség ($C_\alpha$).

Nagy kúszási szögnél a camber-tolóerő „lecseng” (*roll-off* hatás), és míg oldalirányban az enyhén negatív dőlés ($\gamma \approx -1.5^\circ \dots -3.5^\circ$ a külső keréken) kompenzálja a karkasz oldalirányú torzulását és növeli $F_{y,\max}$-ot, **hosszirányban ($F_x$) a maximális erő mindig $\gamma \approx 0^\circ$ körül jelentkezik** (Lamers, 2008, Ch. 2.3, Fig. 2.2, p. 11; Szűcs, 2015, 2.1.3. fej., 11. o.). Ez indokolja, hogy a futómű-kinematika (9. fejezet) ne statikus extrém camberrel, hanem dinamikus roll- és steer-camber nyereséggel dolgozzon!

![2.1. ábra](../figures/fig_2_1.png)

**2.1. ábra:** Kefe-modell nyírófeszültség-eloszlása a kontaktfoltban (tapadási vs. csúszási zóna), $F_y(\alpha)$ és $M_z(\alpha)$ görbék a $t_p$ eltűnésével, valamint Hoosier FS gumi súrlódási ellipszise kombinált csúszásnál.

---

## 2.2 Terhelésérzékenység (*Load Sensitivity*) — a futómű-hangolás fizikai kulcsa

### 2.2.1 A nemlineáris $\mu(F_z)$ törvény fizikai eredete

Az elemi Coulomb-súrlódással ellentétben a gumiabroncs súrlódási tényezője **nem állandó**, hanem a normálerő növekedésével monoton csökken (*load sensitivity*). Fizikai oka a gumi viszkoelasztikus érintkezési mechanikája: a növekvő fajlagos nyomásnál a valós mikroszkopikus érintkezési felület nem nő arányosan $F_z$-vel, emellett a vastagabb deformáció nagyobb belső hiszterézis- és lokális hőterhelést okoz a futófelület felületi rétegében (Dixon, 1996, Ch. 2.16, pp. 119–125; Milliken & Milliken, 1995, Ch. 2).

Dixon (1996, p. 119) hatványfüggvényes közelítése szerint:

$$\mu_y(F_z) = \mu_{y,0} \left(\frac{F_z}{F_{z,0}}\right)^{-p}, \qquad F_{y,\max}(F_z) = \mu_{y,0} F_{z,0}^p \, F_z^{1-p}$$

ahol közúti gumiknál $p \approx 0.15$, míg **puha keverékű versenyabroncsoknál $p \approx 0.20\text{–}0.25$** (tehát a versenyabroncsok *erősebben* terhelésérzékenyek!).

### 2.2.2 Tengelyszintű tapadásveszteség terhelésátadáskor — analitikus levezetés

Tekintsünk egy tengelyt, amelynek teljes függőleges terhelése állandó ($2 F_{z,0}$), és kanyarodás hatására $\Delta F_z$ oldalirányú terhelésátadás lép fel a belső és külső kerék között:

$$F_{z,\text{out}} = F_{z,0}(1 + e_V), \qquad F_{z,\text{in}} = F_{z,0}(1 - e_V), \qquad e_V = \frac{\Delta F_z}{F_{z,0}} \in [0, 1]$$

Modellezzük az egy kerék csúcs-oldalerejét a $F_{z,0}$ munkapont környezetében másodfokú (konkáv) közelítéssel (Dixon, 1996, Ch. 2.16, pp. 124–125):

$$F_y(F_z) = F_{y,0} \left[ 1 + (1 - C_V)\,\frac{F_z - F_{z,0}}{F_{z,0}} - C_V \left(\frac{F_z - F_{z,0}}{F_{z,0}}\right)^2 \right]$$

ahol $C_V > 0$ a dimenziótlan terhelésérzékenységi paraméter (tipikusan $C_V \approx 0.20\text{–}0.35$). Összeadva a külső ($+e_V$) és belső ($-e_V$) kerék oldalerejét, **a lineáris tagok pontosan kiejtik egymást**, és tisztán négyzetes tapadásveszteség marad:

$$F_{y,\text{tengely}}(\Delta F_z) = F_y(F_{z,\text{out}}) + F_y(F_{z,\text{in}}) = 2 F_{y,0} \left(1 - C_V \, e_V^2\right) = 2 F_{y,0} \left[1 - C_V \left(\frac{\Delta F_z}{F_{z,0}}\right)^2\right]$$

*Kvantitatív következmény a csapat alapmodelljére (`sd_params_io.m`):*
A csapat $m = 254.47\text{ kg}$-os 4WD autóján statikusan $F_{z,0} = 624.1\text{ N}$/kerék. $a_y = 2.0\,g$ oldalgyorsulásnál ($h_{CG} = 0.273\text{ m}$, $T = 1.20\text{ m}$) a teljes oldalirányú terhelésátadás $\Delta F_{z,y,\text{tot}} = 1135.9\text{ N}$, ami egyenletes $50/50\%$ elosztásnál $\Delta F_z = 568.0\text{ N}$/tengely ($e_V = 0.91$). Ha $C_V = 0.30$:
- $50/50\%$ TLLTD esetén: mindkét tengelyen $e_V = 0.91 \Rightarrow$ $24.8\%$ tapadásveszteség a terhelésátadás nélküli ideálishoz képest.
- Ha a TLLTD-t $60/40\%$-ra toljuk el (elöl keményebb ARB): elöl $e_{V,F} = 1.0$ (belső kerék elemelkedik!), a veszteség nő $\rightarrow$ **az első tengely hamarabb éri el tapadási határát $\Rightarrow$ alulkormányozottság (*understeer*)**; míg hátul $e_{V,R} = 0.73$, a hátsó tengely tapadása nő!

**Ez az egyetlen négyzetes összefüggés ($\Delta F_{y,\text{veszt}} \propto -\Delta F_z^2$) az egész futómű-egyensúlyozás (LLTD, ARB, rugómerevség-arány, Roll Center magasság) fizikai alapja.** Terhelésérzékenység nélkül ($C_V = 0$) a roll-merevség elosztása egyáltalán nem befolyásolná az állandósult alul-/túlkormányozottságot!

![2.2. ábra](../figures/fig_2_2.png)

**2.2. ábra:** A gumiabroncs konkáv $F_{y,\max}(F_z)$ görbéje és $\mu_y(F_z)$ csökkenése; két kerék terhelésátadásának grafikus bizonyítása (húr a görbe alatt) és a $2 F_{y,0}(1 - C_V e_V^2)$ veszteséggörbe $e_V$ függvényében.

---

## 2.3 Gumiabroncs-merevség, töltőnyomás-kompromisszumok és TTC adatelemzés

### 2.3.1 Függőleges ($K_{\text{tire}}$) és oldalirányú ($K_{\text{tire,lat}}$) karkaszmerevség

A gumiabroncs egyszerre **erőgenerátor** és **sorba kötött rugóelem** a talaj és a rugózatlan tömeg között. Egy túlnyomással megtámasztott toroidális karkasz függőleges merevsége két részből áll: a karkasz/oldalfal szerkezeti merevségéből ($K_{\text{struct}}$) és a belső levegőnyomásból származó pneumatikus merevségből (Hallum, 1998, p. 5; Dixon, 1996, Ch. 2.15):

$$K_{\text{tire}}(p_{\text{infl}}) \approx K_{\text{struct}} + c_p \, p_{\text{infl}}$$

Formula Student slick gumiknál (pl. 16" Hoosier / Continental) a tipikus üzemi töltőnyomás $p_{\text{infl}} \approx 0.75\text{–}0.95\text{ bar}$ ($11\text{–}14\text{ psi}$), amelyhez $K_{\text{tire}} \approx 90\text{–}125\text{ N/mm}$ függőleges merevség tartozik (a csapat `sd_params_io.m` modelljében `K_Tire_lbs = 588 lbs/in` $= 102.98\text{ N/mm}$). Nagy sebességnél a futófelület talajra csapódó impulzusa (*tread momentum*) enyhén tovább növeli a dinamikus $K_{\text{tire}}$ értéket (Hallum, 1998, p. 6).

### 2.3.2 A csatolt töltőnyomás-kompromisszum (*Inflation Pressure Trade-off Chain*)

A töltőnyomás ($p_{\text{infl}}$) megválasztása az egyik legkomplexebb **többtartományú csatolt kompromisszum** a járműdinamikában, mert egyidejűleg avatkozik be a soros rugó–roll dinamikába, a kontaktfolt geometriájába és a gumik termikus viselkedésébe (Dixon, 1996, Ch. 2.15.7 & 2.16, pp. 117–121; Lamers, 2008, Fig. 2.5, p. 13):

1. **Soros rugó- és roll-merevségi lánc:** $p_{\text{infl}} \uparrow \Rightarrow K_{\text{tire}} \uparrow$. Mivel a gumiabroncs sorba van kötve a felfüggesztéssel mind függőlegesen ($K_r = \frac{K_w K_{\text{tire}}}{K_w + K_{\text{tire}}}$), mind dőlésben ($K_{\varphi,\text{tire}} = \frac{1}{2} K_{\text{tire}} T^2$, $K_{\varphi,\text{ax}} = \frac{K_{\varphi,\text{susp}} K_{\varphi,\text{tire}}}{K_{\varphi,\text{susp}} + K_{\varphi,\text{tire}}}$):
   - A csapat alapmodelljében ($T = 1.20\text{ m}$, $K_{\text{tire}} = 102.98\text{ N/mm}$) a két gumiabroncs eredő roll-merevsége $K_{\varphi,\text{tire}} = 1294.0\text{ Nm/}^\circ$. Ha elöl a töltőnyomást megemeljük úgy, hogy $K_{\text{tire},F}$ $+15\%$-kal nő ($118.4\text{ N/mm}$), akkor $K_{\varphi,\text{tire},F} = 1488.1\text{ Nm/}^\circ$-ra emelkedik $\Rightarrow$ **a felfüggesztés érintése nélkül is megnő az első tengely effektív roll-merevsége ($K_{\varphi,\text{ax},F} \uparrow$), eltolva a TLLTD-t előre (alulkormányozottság felé)**, miközben nő a ride frekvencia és romlik (nő) a 2-DOF $A_{RMS}$ kerékterhelés-ingadozás!
2. **Kontaktfolt és nyomáseloszlás:** Túl alacsony nyomásnál az oldalfal merevsége a futófelület két szélét (vállát) terheli túl; túl magas nyomásnál a kontaktfolt hossza lerövidül, a középső sáv kidudorodik, romlik az aszfalt-érdességhez való idomulás, és csökken a csúcs $\mu_{\max}$ (Dixon, 1996, p. 121).
3. **Kanyarodási merevség és hőháztartás:** Mérsékelt nyomásnövelés feszíti a karkaszt, növeli $C_\alpha$-t (élesebb kormányválasz, kisebb hiszterézis-deformáció $\rightarrow$ lassabb bemelegedés, alacsonyabb Endurance csúcshőmérséklet), de egy optimum fölött a kontaktfolt rövidülése miatt $C_\alpha$ és $M_z$ is visszaesik (Dixon, 1996, p. 117). Üzem közben a gumi belső nyomása tipikusan $+15\text{–}20\%$-kal megemelkedik; **száraz levegő vagy nitrogén** használata elengedhetetlen a vízgőz okozta nyomás-drift csökkentéséhez (Dixon, 1996, p. 118).

![2.3. ábra](../figures/fig_2_3.png)

**2.3. ábra:** A töltőnyomás ($p_{\text{infl}}$) csatolt hatásláncának blokkdiagramja: $p_{\text{infl}} \to K_{\text{tire}} \to \{K_r, K_{\varphi,\text{ax}}, \text{LLTD}, A_{RMS}\}$ vs. $p_{\text{infl}} \to \{\text{kontaktfolt-hossz}, C_\alpha, T_{\text{gumi}}, \mu_{\max}\}$.

### 2.3.3 Gumiabroncs-tranziens: relaxációs hossz ($\sigma_\alpha$)

A kormányszög hirtelen megváltozásakor az oldalerő nem azonnal, hanem a karkasz oldalirányú feltöltődésének megfelelően, egy **$\sigma_\alpha$ relaxációs hossz** megtétele után épül fel (Pacejka, 2006, Ch. 5; Besselink, 2014, Ch. 3, p. 65):

$$\frac{\sigma_\alpha}{v_x}\,\dot{\alpha}_{\text{eff}} + \alpha_{\text{eff}} = \alpha_{\text{kin}}, \qquad \sigma_\alpha \approx \frac{C_\alpha}{K_{\text{tire,lat}}}$$

A gumi időállandója tehát $\tau_{\text{tire}} = \sigma_\alpha / v_x$. Tipikus FS gumiabroncsnál $\sigma_\alpha \approx 0.25\text{–}0.45\text{ m}$: alacsony sebességű szlalomban ($v_x = 10\text{ m/s}$) ez $\tau_{\text{tire}} \approx 25\text{–}45\text{ ms}$ fáziskésést jelent, ami közvetlenül hozzáadódik a futómű roll-késéséhez! Magasabb oldalirányú karkaszmerevség (pl. szélesebb felni: $C_\alpha \propto W_{\text{rim}}^{0.5}$, Dixon, 1996, p. 117) gyorsabb tranziens választ ad.

### 2.3.4 Szisztematikus FS gumiadat-elemzési (TTC) és kiválasztási munkafolyamat

A Formula SAE Tire Test Consortium (TTC) Calspan sík-szalagos (*flat-track*, 3M Safety-Walk felület) mérései alapján a szisztematikus gumiadat-elemzés 6 kötelező lépésből áll (Lamers, 2008, Ch. 2.3–2.5, pp. 11–18; Szűcs, 2015, 2.2. fej., 14–20. o.):

1. **Adattisztítás és kondicionálás szűrése:** A nyers Calspan fájlokból el kell különíteni a bejáratási (*break-in* / *mold sheen* lekopása) és kondicionálási meneteket; a szalag- és hőmérséklet-hiszterézist oda-vissza $\alpha$-sweep átlagolással kell kezelni (Lamers, 2008, Fig. 2.3, p. 11; Dixon, 1996, p. 111).
2. **Üzemi $F_z$ tartomány kijelölése:** A csapat $m = 254.47\text{ kg}$-os aero autójánál a releváns tartomány **$F_z \in [100, 1500\text{–}2000]\text{ N}$** (kanyarodás + $120\text{ km/h}$ aero leszorítóerő). A $2000\text{ N}$ feletti tartományt nem szabad túl nagy súllyal illeszteni!
3. **Magic Formula (MF 5.2 / 6.1) illesztés és validálás:** Külön figyelmet igényel a **camber hatása $F_x$-re** (amely FS slick gumiknál sokkal erősebb, mint személyautó-gumiknál, ezért az alapértelmezett illesztési korlátokat tágítani kell — Lamers, 2008, p. 11), valamint a **skálázási tényezők** ($\lambda_{\mu y}, \lambda_{\mu x} \approx 0.65\text{–}0.75$) alkalmazása, mivel a 3M Safety-Walk csiszolópapír tapadása jelentősen meghaladja a valós aszfaltét!
4. **Többszempontú gumiválasztás:** (i) Csúcs $F_y$ és $\mu_y$ az üzemi $F_z$-ben ($\sim 3.5\times$ súlyozással $F_x$-hez képest, lásd 1.1.2.); (ii) **$F_y(F_z)$ degresszivitás** (alacsonyabb terhelésérzékenység = kisebb átterhelődési veszteség, pl. Hoosier R25B vs. LC0, Szűcs, 2015, 19. o.); (iii) csúcs utáni görbe lapossága (pilótabarát viselkedés határon, Lamers, 2008, p. 16); (iv) kanyarodási merevség $C_\alpha$ (agilitás és kisebb kanyarodási gördülési ellenállás Efficiency-ben); (v) **felniszélesség** (7" felni kevésbé degresszív és nagyobb $C_\alpha$-jú, mint a 6" felni, Szűcs, 2015, 19–20. o.); (vi) **felniméret (10" vs. 13")** kompromisszuma (kisebb $m_{NSM}$ és $I_{zz}$ vs. nagyobb belső fék-/agymotor- és lengőkar-packaging tér, Lamers, 2008, p. 15).
5. **$K_{\text{tire}}(p_{\text{infl}})$ kinyerése:** A mért terhelt sugár ($R_l(F_z)$) meredekségéből közvetlenül kinyerhető a függőleges rugómerevség a `Suspension 2027` számára.
6. **Pályateszt-kalibrálás:** Az aszfalt hőmérsékletéhez és felületéhez igazított $\lambda_\mu$ skálázás és a meleg üzemi nyomás rögzítése.

#### 2.1. táblázat — Gumiabroncs-paraméterek érzékenységi és csatolt trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Töltőnyomás ($p_{\text{infl}}$)** | Nő $K_{\text{tire}}$ és mérsékelten $C_\alpha$ (élesebb bekormányzás); kevesebb oldalfal-munka és túlmelegedés Endurance-on | Rövidebb kontaktfolt, romló útfelület-követés, csökkenő csúcs $\mu_{\max}$ és kisebb $M_z$ visszajelzés | Nő a soros $K_{\varphi,\text{tire}}$ és $K_r$ $\rightarrow$ eltolódik a TLLTD, nő az $A_{RMS}$ (romlik a mechanikai tapadás bukkanón) |
| **Felniszélesség ($W_{\text{rim}}$, pl. 6" $\to$ 7")** | Nő $C_\alpha$ ($\propto W_{\text{rim}}^{0.5}$); kevésbé degresszív $F_y(F_z)$ görbe (kisebb terhelésátadási veszteség) | Nagyobb felnitömeg ($m_{NSM} \uparrow$, $I_{zz} \uparrow$); nehezebb csomagolás a felni-burkolóban | Kisebb gumi-oldalfal hajlás $\rightarrow$ pontosabb kinematikai camber-átvitel, gyorsabb relaxációs válasz ($\sigma_\alpha \downarrow$) |
| **Negatív kerékdőlés ($\vert\gamma\vert$)** | Nagyobb kanyarodási csúcs $F_y$ a külső keréken (kompenzálja a karkasz-torzulást) | Csökken a fékezési/gyorsítási csúcs $F_x$; egyenetlen belső váll-melegedés | Statikus camber helyett dinamikus camber-gain (FVSA) és Caster használata csökkenti a kompromisszumot |
| **Felniméret (10" $\to$ 13")** | Nagyobb belső tér féknek/agymotornak; nagyobb függőleges gömbfej-távolság $\rightarrow$ kisebb lengőkar-erők; nagyobb $C_\alpha$ | Nagyobb $m_{NSM}$ és forgó tehetetlenség ($I_w, I_{zz} \uparrow$); magasabb $h_{NSM}$ és $h_{CG}$ | Nő a rugózatlan azonnali terhelésátadás ($\propto h_{NSM} m_{NSM}$) és romlik a 2-DOF $A_{RMS}$ |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027` & `KinematicTools`):**
> A 2. fejezet közvetlen paraméter-átadása a `Suspension 2027/lib/sd_params_io.m` felé a `K_Tire_lbs` ($588\text{ lbs/in} = 102.98\text{ N/mm}$) függőleges merevség és a `h_CG_NSM` ($0.193\text{ m}$) dinamikus gördülési sugár — amelyek a `sd_core_model.m`-ben egyszerre határozzák meg a soros ride merevséget ($K_r$), a soros roll-merevséget ($K_{\varphi,\text{tire}}$), az aero gumi-squatot ($x_{\text{tire}}$) és a 2-DOF $A_{RMS}$ tapadási mutatót. A TTC-adatokból meghatározott optimális üzemi camber- és slip-angle ablak pedig a 9. fejezetben az `Optimalization` modul camber- és Ackermann-célgörbéit definiálja!

---

### Hivatkozott források (2. fejezet)
- **Besselink, I. J. M. (2014):** *Vehicle Dynamics 4L150* (TU/e Lecture Notes) — Ch. 3–6 (pp. 65–183).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 2.12–2.17 (pp. 106–128).
- **Guiggiani, M. (2014):** *The Science of Vehicle Dynamics*, Springer — Ch. 2 (pp. 7–44).
- **Hallum, C. (1998):** *Understanding Race Tires* (SAE Technical Paper 983028), in *Racing Chassis and Suspension Design* (SAE PT-90), pp. 3–14.
- **Lamers, W.-J. (2008):** *Development and analysis of a multi-link suspension for racing applications* (MSc Thesis, TU/e, DCT 2008.077) — Ch. 2.3–2.5 (pp. 11–18).
- **Milliken, W. F. & Milliken, D. L. (1995):** *Race Car Vehicle Dynamics*, SAE International — Ch. 2.
- **Pacejka, H. B. (2006):** *Tyre and Vehicle Dynamics* (2nd ed.), Butterworth-Heinemann — Ch. 2.2, Ch. 3.2 (pp. 93–118), Ch. 4.2–4.3 (pp. 157–190), Ch. 5.
- **Szűcs, G. (2015):** *Formula versenyautó futóműparamétereinek meghatározása* (Diplomaterv, BME) — 2. fej. (7–20. o.).
