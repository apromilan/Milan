# 4. fejezet: Aerodinamika – futómű kölcsönhatás

Az 1–3. fejezetekben felépítettük a jármű mechanikai alapmodelljét: a gumiabroncs nemlineáris erőgenerálását, a terhelésérzékenységet ($\mu(F_z)$ csökkenése) és a csatolt roll–pitch–yaw terhelésátadást. Egy modern, teljes aerodinamikai csomaggal (első és hátsó szárny, oldalsó elemek, talajhatású padlólemez és diffúzor) felszerelt Formula Student versenyautón azonban a futómű feladata már nem pusztán a kerekek úton tartása: **a futóműnek stabil aerodinamikai platformot (*aerodynamic platform*) kell biztosítania**, amely a teljes sebességtartományban, fékezéskor, kanyarodáskor és útegyenetlenségeken is az optimális hasmagasság- és bólintásiszög-ablakban tartja a karosszériát.

Az aerodinamika és a futómű kapcsolata **kétirányú (zárt visszacsatolású) fizikai rendszer**: a sebességgel négyzetesen növekvő leszorítóerő összenyomja a rugókat és a gumiabroncsokat (*aero squat*), ami megváltoztatja az első és hátsó hasmagasságot ($h_{\text{ride},F}, h_{\text{ride},R}$), a bólintási szöget (*rake*) és a dinamikus Roll Center magasságot ($h_{RC,\text{dyn}}$); ez a helyzetváltozás viszont közvetlenül visszahat magára a leszorítóerőre ($C_L A$) és a nyomásközéppontra ($\text{CoP}$). Ebben a fejezetben első elvekből levezetjük ezt a csatolást, bemutatjuk a talajhatású aero-térképek fizikáját, és megadjuk a heave–roll szétválasztás (*decoupling*) kvantitatív mérnöki indoklását.

---

## 4.1 Aerodinamikai térképek, hasmagasság- és rake-érzékenység

### 4.1.1 Leszorítóerő, légellenállás és nyomásközéppont ($\text{CoP}$)

**Fizikai szemlélet:** A jármű körül áramló levegő a karosszéria és a szárnyprofilok felületén nyomás- és nyírófeszültség-eloszlást hoz létre. Mivel versenyautóknál a nyomáserők dominálnak a felületi súrlódással szemben (Dixon, 1996, Ch. 3.6, p. 165), az eredő aerodinamikai erők arányosak a levegő dinamikus nyomásával ($q_{\text{dyn}} = \frac{1}{2}\rho v^2$) és a jármű karakterisztikus felületével. A gumiabroncsok tapadási köre (*friction circle*) a normálerő növelésével arányosan tágul anélkül, hogy a jármű tehetetlen tömege ($m$) nőne — Katz (1995, Ch. 5, Fig. 5-6, p. 151) szemléletesen mutatja, hogy amikor a leszorítóerő eléri a jármű saját súlyát ($F_{z,\text{aero}} = m g$), az elérhető kanyarodási és fékezési gyorsulás (a terhelésérzékenység korrekciójától eltekintve) közel megduplázódik!

**Matematikai levezetés:** Állandó levegősűrűség ($\rho$), szélcsendes közeg ($v_{\text{rel}} = v$) és kis Mach-szám ($Ma < 0.14$, azaz $v < 48\text{ m/s}$, ahol a Prandtl-féle összenyomhatósági korrekció $<1\%$; Dixon, 1996, Ch. 3.4, p. 156) feltételezésével az eredő aerodinamikai leszorítóerő ($F_{z,\text{aero}} > 0$ lefelé, a kerékterhelést növelő előjellel) és a légellenállási erő ($F_{x,\text{drag}}$):

$$F_{z,\text{aero}} = \frac{1}{2}\rho v^2\, C_L A, \qquad F_{x,\text{drag}} = \frac{1}{2}\rho v^2\, C_D A$$

ahol $C_L A$ [$\text{m}^2$] a leszorítóerő-felület szorzat (*downforce area*, a szakirodalomban $-C_z A$ jelöléssel is szerepel), $C_D A$ [$\text{m}^2$] pedig a légellenállás-felület szorzat (*drag area*). A $C_L A$ szorzat használata azért előnyös a külön $C_L$ és $A$ megadással szemben, mert különböző szárnybeállításoknál a homlokfelület ($A$) is változik, így a $C_L A$ közvetlenül, referenciaterület-torzítás nélkül hasonlítható össze (Dixon, 1996, Ch. 3.4, p. 155).

A járműdinamikai elemzésben a teljes leszorítóerő és az $Y$-tengely körüli aerodinamikai bólintónyomaték ($M_{y,\text{aero}}$) helyett célszerű közvetlenül az **első és hátsó tengelyre jutó effektív leszorítóerő-komponensekkel** dolgozni (Dixon, 1996, Ch. 3.5, pp. 160–161; OptimumG, *OptimumDynamics Documentation*, p. 28). Ha a légellenállási erő ($F_{x,\text{drag}}$) támadáspontja a talajtól $h_{\text{drag}}$ magasságban van, az $F_{x,\text{drag}} h_{\text{drag}}$ hátrabillentő (orr-emelő) nyomatékot kelt, amely csökkenti az első és növeli a hátsó tengely normálterhelését. Ezt is beleszámítva az effektív tengelyszintű leszorítóerők:

$$F_{z,\text{aero},F} = \text{CoP} \cdot F_{z,\text{aero}} - \frac{h_{\text{drag}}}{L}\, F_{x,\text{drag}}, \qquad F_{z,\text{aero},R} = (1 - \text{CoP}) \cdot F_{z,\text{aero}} + \frac{h_{\text{drag}}}{L}\, F_{x,\text{drag}}$$

ahol $\text{CoP} \in [0, 1]$ (vagy százalékban $0\text{–}100\%$) az aerodinamikai **nyomásközéppont (*Center of Pressure*)** első tengelyre eső hányada:

$$\text{CoP} = \frac{x_{\text{CoP,R}}}{L} = \frac{F_{z,\text{aero},F,\text{tiszta}}}{F_{z,\text{aero}}}$$

*(Megjegyzés: ha a szélcsatorna- vagy CFD-kiértékelés az erőket a talaj síkjában definiált tengelyrendszerre redukálja, ahogyan azt Dixon, 1996, p. 160 és az OptimumDynamics FRD módja is ajánlja, a légellenállás bólintó hatása már automatikusan beépül az effektív $\text{CoP}_{\text{eff}}$ értékbe, így egyszerűen $F_{z,\text{aero},F} = \text{CoP}_{\text{eff}}\, F_{z,\text{aero}}$.)*

**Sebességfüggő egyensúlyeltolódás (*Aero Balance vs. Mechanical Balance*):** Mi történik a jármű alul- vagy túlkormányozottságával a sebesség növekedésével? A 3.3.1. alfejezetből ismert, hogy egy tengely oldalerő-kapacitása közel arányos a normálterhelésével (a terhelésérzékenység figyelembevételével szublineárisan növekvő). Az első tengely teljes dinamikus normálterhelési hányada egyenes vagy állandósult kanyarodás közben:

$$w_{F,\text{eff}}(v) = \frac{m g\, w_F + \text{CoP} \cdot \frac{1}{2}\rho v^2 C_L A}{m g + \frac{1}{2}\rho v^2 C_L A}$$

Vizsgáljuk meg $w_{F,\text{eff}}(v)$ sebesség szerinti deriváltját:

$$\frac{d w_{F,\text{eff}}}{d v} = \frac{m g\, \rho v\, C_L A}{\left(m g + \frac{1}{2}\rho v^2 C_L A\right)^2} \cdot (\text{CoP} - w_F)$$

Ebből az egyszerű, de alapvető egyenletből közvetlen tervezési törvény adódik (Adams, 1993, Ch. 14, p. 105):
- Ha **$\text{CoP} > w_F$** (a nyomásközéppont a súlypont *előtt* van): növekvő sebességnél az első tengely terhelési hányada nő $\rightarrow$ az autó a sebességgel egyre **túlkormányozottabbá** válik (veszélyes nagysebességű kanyarokban!).
- Ha **$\text{CoP} < w_F$** (a nyomásközéppont a súlypont *mögött* van): növekvő sebességnél a hátsó tengely kap arányosan több tapadást $\rightarrow$ az autó nagy sebességnél egyre **alulkormányozottabb (stabilabb)** lesz.
- Ha **$\text{CoP} \approx w_F$** (vagy enyhén mögötte, pl. $\text{CoP} = w_F - 1\text{–}3\%$): a kanyarodási egyensúly a teljes Formula Student sebességtartományban ($35\text{–}110\text{ km/h}$) konzisztens marad, és a pilóta bizalommal támadhatja a gyors sikánokat és szlalomokat.

*Fontos finomítás (nyomásközéppont vs. aerodinamikai középpont):* Dixon (1996, Ch. 3.5, pp. 162–163) felhívja a figyelmet arra, hogy állandósult egyensúlynál a teljes erő támadáspontja ($\text{CoP}$) határozza meg a trim-állapotot, míg a dinamikus stabilitást (pl. oldalszél-lökés vagy hirtelen bólintás esetén) az **erőnövekmény támadáspontja** (az aerodinamikai középpont, *aerodynamic center*, $\partial M / \partial F$) szabja meg. Ha bólintáskor az első szárny jóval gyorsabban veszít vagy nyer leszorítóerőt, mint a hátsó, akkor a $\text{CoP}$ hirtelen előre- vagy hátraugrik — ezt írják le az aero-térképek.

---

### 4.1.2 Talajhatás (*Ground Effect*) és aero-térképek: $C_L A(h_F, h_R)$ és $\text{CoP}(h_F, h_R)$

**Fizikai szemlélet:** Formula Student autóknál a szabályzati méretkorlátok miatt a leszorítóerő jelentős részét ($35\text{–}55\%$) a talajhoz rendkívül közel ($h_{\text{ride}} \approx 20\text{–}35\text{ mm}$) dolgozó **első szárny** és a **padlólemez–diffúzor (Venturi-csatorna)** állítja elő. A talaj és az alváz közötti keskeny résben az áramlás felgyorsul, így a Bernoulli-egyenlet értelmében erős szívóhatás (negatív nyomástényező, $C_p < 0$) alakul ki. A hátsó diffúzor feladata e nagy sebességű, alacsony nyomású áramlás fokozatos lassítása és nyomás-visszanyerése (*pressure recovery*) a környezeti légnyomásra anélkül, hogy az áramlás leválna a diffúzor faláról (Katz, 1995, Ch. 6, pp. 202–205).

Katz (1995, Ch. 6, Figs. 6-32, 6-37 és 6-38, pp. 202–205) három alapvető kísérleti megfigyelése közvetlenül meghatározza a futóműtervezési követelményeket:
1. **Extrém hasmagasság-érzékenység:** A padlólemez alatti szívócsúcs ($C_p$) meredeken függ a talajréstől: Katz (1995, Fig. 6-32, p. 202) szélcsatorna-adatain a rés $h = 7\text{ mm}$-ről $h = 60\text{ mm}$-re növelése közel negyedére ejti a szívónyomás-csúcsot ($C_p \approx -1.4 \to -0.35$).
2. **Örvénystabilizálás és kritikus *stall*-határ:** A padlólemez oldaléleinél beáramló levegő koncentrált hosszirányú örvényeket (*side vortices*) hoz létre, amelyek energiát közölnek a határréteggel és segítenek a diffúzorban tartani az áramlást (Katz, 1995, p. 203). Ha azonban a hasmagasság egy kritikus $h_{\text{stall}}$ küszöb alá csökken (jellemzően $h_{\text{ride}} < 10\text{–}15\text{ mm}$ FS-ben), a viszkózus határrétegek összeérnek a padlólemez és a mozgó aszfalt között, az áramlás megfojtódik (*choking*) vagy hirtelen leválik (*diffuser / front-wing stall*), ami drámai és nemlineáris leszorítóerő-összeomláshoz vezet!
3. **Elemek csatolása (szárny–diffúzor szinergia):** A hátsó szárny alatti alacsony nyomású zóna „szívja” a diffúzor kilépő keresztmetszetét, megnövelve az alváz alatti tömegáramot és szívóhatást (Katz, 1995, Fig. 6-38, p. 205); ugyanakkor a központi vagy rosszul elhelyezett elemek örvénynyoma (*wake*) leárnyékolhatja a hátsó szárnyat (Katz, 1995, Fig. 6-63, p. 225).

**Aero-térképek matematikai reprezentációja:** Mivel az aerodinamikai tényezők erősen nemlineáris függvényei az első és hátsó dinamikus hasmagasságnak ($h_F, h_R$), korszerű járműdinamikai szimulációban (pl. OptimumG, *OptimumDynamics Documentation*, pp. 29–30) állandó skalárok helyett **kétváltozós aero-térképekkel (*aero maps*)** dolgozunk:

$$C_L A = f_L(h_F, h_R), \qquad C_D A = f_D(h_F, h_R), \qquad \text{CoP} = f_{\text{CoP}}(h_F, h_R)$$

(Teljes 3D-s elemzésben a dőlésszög $\varphi$, az áramlási legyezési szög $\beta_{\text{aero}}$ és a kormányzott kerékszög $\delta$ is kiegészítő dimenzióként jelenik meg; Dixon, 1996, p. 170.) Egy adott $(h_{F0}, h_{R0})$ munkapont környezetében a kis platform-elmozdulások ($\Delta h_F, \Delta h_R$) hatása elsőrendű Taylor-sorfejtéssel (érzékenységi deriváltakkal) jellemezhető:

$$\Delta (C_L A) \approx \frac{\partial (C_L A)}{\partial h_F}\,\Delta h_F + \frac{\partial (C_L A)}{\partial h_R}\,\Delta h_R, \qquad \Delta \text{CoP} \approx \frac{\partial \text{CoP}}{\partial h_F}\,\Delta h_F + \frac{\partial \text{CoP}}{\partial h_R}\,\Delta h_R$$

A futóműtervező számára e parciális deriváltak két kulcsfontosságú szabadságfokra bonthatók át: az átlagos hasmagasságra (**heave**, $\bar{h} = \frac{h_F + h_R}{2}$) és a tengelyek közötti hasmagasság-különbségre (**rake**, $\Delta h_{\text{rake}} = h_R - h_F$, ill. bólintási szög $\theta_{\text{rake}} \approx \frac{h_R - h_F}{L}$).

![4.1. ábra](../figures/fig_4_1.png)

**4.1. ábra:** Tipikus Formula Student aerodinamikai térkép ($C_L A$ és $\text{CoP}$ szintvonalas felület a $h_F$–$h_R$ síkon), bejelölve a statikus beállítási pontot ($30/30\text{ mm}$), a nagysebességű egyenesbeli lesüllyedési pályát (*aero squat trajectory*), a fékezési bólintási pályát és az alacsony hasmagasságú áramlásleválási (*stall / bottoming*, $h < 10\text{ mm}$) tiltott zónát.

---

### 4.1.3 Bólintási szög (*Rake*), roll-érzékenység és $\text{CoP}$-vándorlás

**Fizikai szemlélet — a *Rake* hatása:** Pozitív *rake* esetén az autó orra alacsonyabban, a hátulja magasabban áll ($h_R > h_F$, azaz az ISO-koordinátarendszerben pozitív statikus $\theta > 0$ bólintási szög). Miért alkalmaznak a versenyautó-tervezők (köztük Adrian Newey a Williams FW18 és a Red Bull F1 autók sorozatán; Newey, 2017, Ch. 49 & Ch. 65) tudatosan pozitív rake-et?
1. **Első szárny talajhatása:** A kisebb $h_F$ közelebb viszi az első szárny főprofilját az aszfalthoz, növelve az első leszorítóerőt.
2. **Diffúzor-térfogat növelése:** A megemelt hátsó hasmagasság ($h_R$) megnöveli a padlólemez és a diffúzor effektív expanziós arányát (az egész padlólemez enyhe diffúzorként működik).
3. **A *CG-magasság vs. leszorítóerő* kompromisszum:** Newey (2017, Ch. 49) rámutat, hogy a magas rake-nek komoly mechanikai ára van: mivel az orr-hasmagasság a felülés (*bottoming*) miatt nem csökkenthető tovább, a hátsó rész megemelése **megemeli a jármű súlypontmagasságát ($h_{CG}$)**, növelve a mechanikai terhelésátadást! Newey csapata valós pályateszten a bukókeretre szerelt ólomsúlyokkal mérte ki a $h_{CG}$-érzékenységet, és igazolta, hogy nagy leszorítóerejű pályákon a plusz aerodinamikai leszorítóerő köridő-nyeresége felülmúlja a megemelkedett $h_{CG}$ veszteségét — ugyanakkor a szűk, alacsonyabb átlagsebességű Formula Student pályákon (különösen Skidpadon) ez a mérleg sokkal szorosabb, ezért FS-ben jellemzően mérsékelt statikus rake ($0\text{–}6\text{ mm}$, azaz $0\text{–}0.22^\circ$) az optimális!

**Dinamikus $\text{CoP}$-vándorlás fékezéskor (*pitch sensitivity*):** Fékezéskor ($a_x < 0$) a hosszirányú terhelésátadás ($\Delta F_{z,x} = m |a_x| h_{CG} / L$) összenyomja az első és kirugóztatja a hátsó felfüggesztést ($\Delta h_F < 0, \Delta h_R > 0$), megnövelve a dinamikus rake-et:

$$\Delta\theta_{\text{fék}} = \frac{m |a_x| h_{CG}}{L}\left(\frac{1 - \text{AD}}{K_{\text{heave},F}\, L} + \frac{1 - \text{AL}}{K_{\text{heave},R}\, L}\right) + \frac{m |a_x| h_{CG}}{2 L^2}\left(\frac{1}{K_{\text{tire},F}} + \frac{1}{K_{\text{tire},R}}\right)$$

ahol $\text{AD}$ az első Anti-Dive, $\text{AL}$ pedig a hátsó Anti-Lift hányad (lásd 9.3.4. alfejezet). Ennek két veszélyes következménye lehet kanyarbejáraton:
- **Mérsékelt fékezési bólintás:** az első szárny közelebb kerül a talajhoz $\rightarrow$ a $\text{CoP}$ előrevándorol ($\Delta\text{CoP} > 0$), ami a hosszirányú mechanikai tehermentesüléssel együtt fokozza a kanyarbejárati túlkormányozottságot (*entry oversteer*).
- **Extrém fékezési bólintás ($h_F < h_{\text{stall}}$):** az első szárny áramlása leválik (*front wing stall*) vagy a splitter leér az aszfaltra $\rightarrow$ a $\text{CoP}$ hirtelen **hátraugrik**, a pilóta elveszíti az első tapadást (*entry understeer* / első kerék blokkolás), miközben a hátsó diffúzor megemelkedése miatt a hátsó leszorítóerő is csökkenhet!

**Dőlés (*Roll*) és áramlási legyezés (*Yaw*) hatása:** Bár közúti autóknál a kis dőlésszög aerodinamikai hatása elhanyagolható (Dixon, 1996, Ch. 3.4, p. 159), egy széles, talajközeli padlólemezzel és $1.2\text{–}1.5\text{ m}$ fesztávú első szárnnyal felszerelt FS versenyautónál $\varphi = 1.5^\circ$ vázdőlés a $b_{\text{wing}}/2 = 0.70\text{ m}$-es szárnyvégnél már $\Delta z_{\text{tip}} = 700 \cdot \sin(1.5^\circ) = \mathbf{18.3\text{ mm}}$ magasságeltérést okoz a külső és belső oldal között! Ez a külső szárnyvég leéréséhez, a padlólemez belső élének „kinyílásához” (nyomásvesztés a diffúzorban) és aszimmetrikus leszorítóerő-veszteséghez vezet. Ezért szabja meg a csapat `sd_params_io.m` modellje a szigorú **`PHI_RANGE_DEG = [0.60, 1.20] deg`** dőlési célablakot $2.0\,g$-nél ($\Delta z_{\text{tip}} \le 14.7\text{ mm}$).

![4.2. ábra](../figures/fig_4_2.png)

**4.2. ábra:** Sebességfüggő mechanikai vs. aerodinamikai egyensúlyeltolódás ($w_{F,\text{eff}}(v)$ görbék $\text{CoP} < w_F$, $\text{CoP} = w_F$ és $\text{CoP} > w_F$ esetekre) és a $1.5^\circ$-os vázdőlés okozta szárnyvég-süllyedés geometriai ábrája.

### 4.1.4 Esettanulmány: A csapat 2026-os 4D CFD aero-térképének futómű-kiértékelése

A fenti elméleti jelenségek közvetlenül és számszerűen megfigyelhetők a csapat saját 2026-os 4D CFD aero-térképében (`4D_aero_values_2026.xlsx`; $\sim 39\text{ millió}$ poly-hexcore cella, $k\text{–}\omega$ SST turbulenciamodell, $\rho = 1.1841\text{ kg/m}^3$, $L = 1540\text{ mm}$, $m = 246\text{ kg}$, $h_{\text{static}} = 33\text{ mm}$):

1. **Komponens-megoszlás ($v = 12.5\text{ m/s}$, $\varphi = 0^\circ$):** A teljes $490.7\text{ N}$ leszorítóerőből az első szárny **$178.9\text{ N}$-t ($36.5\%$)**, a hátsó szárny **$162.7\text{ N}$-t ($33.2\%$)**, az oldalsó diffúzor + padlólemez + oldalszárny együttesen **$107.8\text{ N}$-t ($22.0\%$)** ad — vagyis a leszorítóerő közel **$60\%$-a** talajhatásra érzékeny alsó/első elemekről származik!
2. **Valós hasmagasság-küszöb és áramlásleválás (*Stall*):** A sebesség növekedésével a $33\text{ mm}$-ről induló hasmagasság csökkenésével $C_L A$ először javul ($5.0\text{ m/s}$-nél $4.76\text{ m}^2 \rightarrow 12.5\text{ m/s}$-nél $5.42\text{ m}^2 \rightarrow 15.0\text{ m/s}$-nél csúcs: **$5.45\text{ m}^2$** $h_F/h_R = 23.7/26.9\text{ mm}$-nél). Azonban $v = 21.8 \to 24.0\text{ m/s}$ ($78.5 \to 86.4\text{ km/h}$) között, ahogy az első dinamikus hasmagasság $13.64\text{ mm}$-ről **$12.35\text{ mm}$-re** süllyed, **$C_L A$ hirtelen $5.41\text{ m}^2$-ről $4.80\text{ m}^2$-re ($-11.3\%$) zuhan**, miközben a $\text{CoP}$ előreugrik $53.23\% \to \mathbf{54.33\%}$-ra! A korábbi $150\text{ lbs/in}$ ($MR_F = 1.262$) első rugóval $v \ge 28.5\text{ m/s}$ ($102.6\text{ km/h}$) felett az orr teljesen felül. Ez kísérletileg igazolja a csapat `H_MIN_MM = 10–13 mm` alsó hasmagasság-korlátjának fizikai szükségességét!
3. **Roll-érzékenység ($\varphi = 0^\circ \to 1.1^\circ$, $v = 12.5\text{ m/s}$):** Bár az össz-$C_L A$ alig változik ($5.30 \to 5.34\text{ m}^2$), a dőlés hatására a hátsó szárny leszorítóereje csökken ($162.7 \to 154.5\text{ N}$), míg az első szárnyé és az oldalsó diffúzoré nő — emiatt a **$\text{CoP}$ $+2.6\%$-ponttal előrevándorol ($50.51\% \to 53.11\%$)**, a keresztirányú nyomásközéppont ($Y_{\text{CoP}}$) pedig **$29.5\text{ mm}$-rel** ($4.85\%$) eltolódik a berugózott oldal felé!
4. **Legyezési szög (*Yaw*) és ívmeneti görbület hatása:** $\beta_{\text{aero}} = 0^\circ \to 15^\circ$ tartományban $C_L A$ $5.32\text{ m}^2$-ről $4.24\text{ m}^2$-re ($-20.4\%$) csökken. Skidpadon ($R = 9.125\text{ m}$) $C_L A = 5.18\text{ m}^2$ ($-4.4\%$ az egyeneshez képest), és a $\text{CoP}$ $53.34\%$-ról **$55.17\%$-ra** ($R = 25\text{ m}$-nél $59.48\%$-ra!) tolódik előre — ezért kulcsfontosságú a vázdőlés szigorú korlátozása (`PHI_RANGE_DEG = [0.60, 1.20] deg`) és a mechanikai TLLTD összehangolása a kanyarodási $\text{CoP}$-vel.

#### 4.1. táblázat — Aerodinamikai platform-paraméterek trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Statikus hasmagasság csökkentése ($h_{\text{static}} \downarrow$)** | Nagyobb talajhatású $C_L A$ az első szárnyon és diffúzoron (Katz, 1995, Fig. 6-32) | Drasztikusan nő a felülés (*bottoming*) és az aero-stall kockázata bukkanón/fékezéskor | Keményebb heave-merevséget ($K_{\text{heave}}$) és szigorúbb $H_{\min}$ tartalékot követel meg |
| **Statikus rake ($h_R - h_F > 0$)** | Hatékonyabb első szárny és nagyobb effektív diffúzor-expanzió; élesebb nagysebességű orr | Megemeli a súlypontmagasságot ($h_{CG} \uparrow$, Newey, 2017); fékezéskor nagyobb a hátsó diffúzor-érzékenység | A magasabb $h_{CG}$ növeli a mechanikai terhelésátadást lassú kanyarokban (Skidpad!) |
| **Aerodinamikai $\text{CoP}$ előretolása ($\text{CoP} > w_F$)** | Erősebb nagysebességű bekormányzás (élesebb orr gyors sikánokban) | Sebességgel növekvő túlkormányozottsági hajlam ($d w_{F,\text{eff}}/dv > 0$) | Kompenzáláshoz magasabb mechanikai TLLTD vagy nagyobb hátsó toe-in szükséges |
| **Teljes $C_L A$ növelése** | Magasabb kanyarsebesség és fékezési lassulás ($a_{\max} \uparrow$, Katz, 1995, Fig. 5-6) | Nagyobb légellenállás ($C_D A \uparrow$) és négyzetesen növekvő aero squat ($\Delta h_{\text{aero}} \propto C_L A$) | Növeli a gumiabroncs-összenyomódást ($x_{\text{tire}}$) és a minimálisan szükséges rugó/Z-bar merevséget |

---

## 4.2 Aero squat (felfüggesztés + gumiabroncs süllyedés) és platformkontroll

### 4.2.1 Teljes aerodinamikai süllyedés és dinamikus RC/CG csatolás

**Fizikai szemlélet:** Nagy sebességnél a leszorítóerő a karosszériát (rugózott tömeget) lefelé nyomja a rugókon keresztül, a teljes tengelyerő pedig a két gumiabroncson át jut a talajra. Mivel a felfüggesztés és a gumiabroncs **sorba kötött rugórendszert** alkot, a karosszéria talajtól mért tényleges hasmagasság-csökkenése — az **aero squat ($\Delta h_{\text{aero}}$)** — két fizikai komponens összege: a felfüggesztés berugózásából ($x_{\text{susp}}$) és a két gumiabroncs függőleges összenyomódásából ($x_{\text{tire}}$) áll (FRT Technical Documentation, 2026, Ch. 3.4, Eq. 3.7, p. 13).

**Matematikai levezetés:** Állandó (lineáris) tengelyszintű heave-merevség ($K_{\text{heave},i} = 2 K_{w,i} + K_{\text{Z-bar},i}/MR_{\text{Z-bar},i}^2$) és lineáris gumiabroncs-merevség ($K_{\text{tire},i}$) esetén az $i \in \{F, R\}$ tengelyen ébredő $F_{z,\text{aero},i}(v)$ leszorítóerő hatására:

$$x_{\text{susp},i}(v) = \frac{F_{z,\text{aero},i}(v)}{K_{\text{heave},i}}, \qquad x_{\text{tire},i}(v) = \frac{F_{z,\text{aero},i}(v)}{2\, K_{\text{tire},i}}$$

$$\Delta h_{\text{aero},i}(v) = x_{\text{susp},i}(v) + x_{\text{tire},i}(v) = F_{z,\text{aero},i}(v)\left(\frac{1}{K_{\text{heave},i}} + \frac{1}{2\, K_{\text{tire},i}}\right) = \frac{F_{z,\text{aero},i}(v)}{K_{\text{ride,ax},i}}$$

Progresszív vagy nemlineáris áttételi görbe ($MR(z_w)$, $MR_{\text{Z-bar}}(z_w)$) esetén a felfüggesztési komponens nem egyszerű osztás, hanem az integrált tengelyerő inverze (ahogyan a csapat `sd_core_model.m` kódjának `aero_defl` függvénye számolja):

$$F_{z,\text{aero},i}(v) = \int_{0}^{x_{\text{susp},i}} \left(\frac{2 K_{s,i}}{MR_i(z)^2} + \frac{K_{\text{Z-bar},i}}{MR_{\text{Z-bar},i}(z)^2}\right) dz$$

A dinamikus hasmagasság $v$ sebességnél egyenes menetben:

$$h_{\text{ride},i}(v) = h_{\text{static},i} - \Delta h_{\text{aero},i}(v) \ge H_{\min}$$

**Csatolás a jacking-hatással és a dinamikus Roll Centerrel:** Kanyarodáskor ($a_y > 0$, $v = v_{\text{corner}}$) két ellentétes függőleges hatás szuperponálódik: az aero squat lefelé húzza a vázat ($-x_{\text{susp}}, -x_{\text{tire}}$), míg a talaj feletti Roll Center miatti jacking-erő ($F_{\text{jack},i} = m_{SM}\, w_{i}\, a_y\, \frac{h_{RC,\text{dyn},i}}{T_i/2}$) felfelé emeli a felfüggesztést ($\Delta h_{\text{jack},i} = F_{\text{jack},i}/K_{\text{heave},i}$; fontos, hogy a szimmetrikus kerékterhelés-átadás miatt a jacking *nem* változtatja a tengely átlagos gumi-összenyomódását!). Mivel a váz és a futómű elmozdulása megváltoztatja a lengőkarok szögét, a dinamikus Roll Center magassága is elmozdul a $k_{RC,i} = \partial h_{RC,i} / \partial h_{\text{chassis}}$ kinematikai érzékenységgel:

$$h_{RC,\text{dyn},i} = h_{RC,i} + k_{RC,i}\left(\Delta h_{\text{jack},i} - x_{\text{susp},i}\right) - x_{\text{tire},i}$$

*(Figyeljük meg a finom fizikai különbséget: a felfüggesztés berugózása $k_{RC,i} \approx 1.05$ szorzóval mozdítja el az RC-t a lengőkarok elfordulása miatt, míg a gumiabroncs összenyomódása $x_{\text{tire},i}$ merevtestként, pontosan $1.0$-szeres aránnyal viszi közelebb a talajhoz az egész tengelyt és vele az RC-t!)* A dinamikus rugózott súlypontmagasság-változás:

$$\Delta z_{CG} = \left[w_F \Delta h_{\text{jack},F} + (1 - w_F)\Delta h_{\text{jack},R}\right] - \left[w_F (x_{\text{susp},F} + x_{\text{tire},F}) + (1 - w_F)(x_{\text{susp},R} + x_{\text{tire},R})\right]$$

Mivel $h_{RC,\text{dyn},i}$ függ $\Delta h_{\text{jack},i}$-től és viszont, az egyenletrendszert gyorsan konvergáló (jellemzően 6 lépéses) fixpont-iterációval oldjuk meg (FRT Technical Documentation, 2026, Ch. 3.5, Eq. 3.8, p. 14).

---

**Számpélda a csapat alapmodelljére (`sd_params_io.m`, $MR_0 = 1.00$, Z-bar nélkül):**
- **Paraméterek:** $\rho = 1.2\text{ kg/m}^3$, $C_L A = 5.0\text{ m}^2$, $\text{CoP} = 50\%$, $m = 254.47\text{ kg}$ ($m g = 2496.4\text{ N}$), $L = 1.54\text{ m}$, $h_{\text{static},F} = h_{\text{static},R} = 30.0\text{ mm}$, $H_{\min} = 10.0\text{ mm}$.
- **Merevségek:** $K_{s,F} = 200\text{ lbs/in} = 35.03\text{ N/mm} \Rightarrow K_{\text{heave},F} = 70.05\text{ N/mm}$; $K_{s,R} = 225\text{ lbs/in} = 39.40\text{ N/mm} \Rightarrow K_{\text{heave},R} = 78.81\text{ N/mm}$; $K_{\text{tire}} = 588\text{ lbs/in} = 102.98\text{ N/mm} \Rightarrow 2 K_{\text{tire}} = 205.95\text{ N/mm}$.

1. **Kanyarsebességen ($v_{\text{corner}} = 45\text{ km/h} = 12.50\text{ m/s}$):**
   - $F_{z,\text{aero}} = 0.5 \cdot 1.2 \cdot 12.50^2 \cdot 5.0 = \mathbf{468.8\text{ N}}$ (a jármű súlyának $18.8\%$-a; tengelyenként $234.4\text{ N}$).
   - Elöl: $x_{\text{susp},F} = 234.4 / 70.05 = 3.35\text{ mm}$, $x_{\text{tire},F} = 234.4 / 205.95 = 1.14\text{ mm} \Rightarrow \Delta h_{\text{aero},F} = \mathbf{4.49\text{ mm}}$ ($h_{\text{ride},F} = 25.51\text{ mm}$).
   - Hátul: $x_{\text{susp},R} = 234.4 / 78.81 = 2.97\text{ mm}$, $x_{\text{tire},R} = 1.14\text{ mm} \Rightarrow \Delta h_{\text{aero},R} = \mathbf{4.11\text{ mm}}$ ($h_{\text{ride},R} = 25.89\text{ mm}$).
   - Indukált dinamikus rake: $+0.38\text{ mm}$ ($\approx +0.014^\circ$, elhanyagolható eltolódás).

2. **Végsebességen ($v_{\max} = 120\text{ km/h} = 33.33\text{ m/s}$):**
   - $F_{z,\text{aero}} = 0.5 \cdot 1.2 \cdot 33.33^2 \cdot 5.0 = \mathbf{3333.3\text{ N}}$ (a jármű saját súlyának **$133.5\%$-a**; tengelyenként $1666.7\text{ N}$!).
   - **Gumiabroncs squat önmagában:** $x_{\text{tire},F} = x_{\text{tire},R} = 1666.7 / 205.95 = \mathbf{8.09\text{ mm}}$!
   - **Felfüggesztés squat (Z-bar nélkül):** $x_{\text{susp},F} = 1666.7 / 70.05 = \mathbf{23.79\text{ mm}}$, $x_{\text{susp},R} = 1666.7 / 78.81 = \mathbf{21.15\text{ mm}}$.
   - **Teljes aero squat:** $\Delta h_{\text{aero},F} = 23.79 + 8.09 = \mathbf{31.88\text{ mm}} > 30.0\text{ mm}$ $\Rightarrow$ **AZ ELSŐ PADLÓLEMEZ LEÉR AZ ASZFALTRA ($h_{\text{ride},F} < 0$, *bottoming* + diffúzor *stall*)!** Hátul $\Delta h_{\text{aero},R} = 29.24\text{ mm}$ ($h_{\text{ride},R} = 0.76\text{ mm} \ll H_{\min} = 10\text{ mm}$).

*Kritikus mérnöki tanulság:* A fenti számpélda látványosan igazolja, miért végzetes hiba a gumiabroncs-squat ($x_{\text{tire}}$) elhanyagolása (FRT Technical Documentation, 2026, S3 audit pont, p. 13): $120\text{ km/h}$-nál a gumiabroncsok önmagukban **$8.1\text{ mm}$-t** vesznek el a $30\text{ mm}$-es statikus hasmagasságból — vagyis a rendelkezésre álló $20\text{ mm}$-es hasznos süllyedési tartomány ($h_{\text{static}} - H_{\min}$) több mint **$40\%$-át** pusztán a gumi rugalmassága felemészti! Ráadásul $x_{\text{tire}}$ a rugókkal **nem csökkenthető**, kizárólag a gumiabroncs töltőnyomásának ($p_{\text{infl}}$, lásd 2.3.2. alfejezet) növelésével vagy magasabb statikus hasmagassággal kezelhető.

![4.3. ábra](../figures/fig_4_3.png)

**4.3. ábra:** Az aero squat ($\Delta h_{\text{aero}}$) és a dinamikus hasmagasság ($h_{\text{ride}}$) alakulása $0\text{–}120\text{ km/h}$ között a csapat alapmodelljére: külön jelölve a felfüggesztés ($x_{\text{susp}}$) és a gumiabroncs ($x_{\text{tire}}$) hozzájárulását, valamint a $H_{\min} = 10\text{ mm}$-es biztonsági határt Z-bar nélkül vs. Z-barral.

---

### 4.2.2 Miért nem elég kemény főrugókkal megoldani a platformkontrollt?

A fenti $v_{\max} = 120\text{ km/h}$-s felülés láttán kézenfekvőnek tűnhet a megoldás: *„egyszerűen duplázzuk meg a főrugók merevségét!”* Nézzük meg kvantitatívan, miért vezet ez súlyos zsákutcába egy hagyományos 2-rugós futóművön:

Ahhoz, hogy $v_{\max} = 120\text{ km/h}$-nál az első tengely tartsa a $H_{\min} = 10.0\text{ mm}$-es minimális hasmagasságot ($h_{\text{static},F} = 30.0\text{ mm}$, $x_{\text{tire},F} = 8.09\text{ mm}$ mellett), a felfüggesztés süllyedése legfeljebb $x_{\text{susp},F} \le 30.0 - 10.0 - 8.09 = 11.91\text{ mm}$ lehet. Ehhez a szükséges első heave-merevség:

$$K_{\text{heave},F,\text{req}} = \frac{1666.7\text{ N}}{11.91\text{ mm}} = \mathbf{139.9\text{ N/mm}} \quad \Longrightarrow \quad K_{w,F} = 70.0\text{ N/mm} \; (\approx 400\text{ lbs/in}\text{ @ }MR=1.0)$$

Ennek **három egyidejű, romboló mellékhatása** van:
1. **Ride-frekvencia elszállása és telítődése:** Az első sarki rugózott tömegre ($m_{1F} = 53.17\text{ kg}$) a soros ride-merevség $K_{r,F} = \frac{70.0 \cdot 103.0}{70.0 + 103.0} = 41.68\text{ N/mm}$-re ugrik, amivel a ride sajátfrekvencia $f_{r,F} = \mathbf{3.53\text{ Hz}}$-ről **$\mathbf{4.46\text{ Hz}}$-re** emelkedik — túllépve a csapat `F_RIDE_RANGE_F = [3.3, 4.3] Hz` határát! Ráadásul $K_w$ egyre közelebb kerül $K_{\text{tire}}$-hez, így a rugózási mozgás egyre nagyobb részét a csillapítatlan gumiabroncs karkasza veszi át (lásd 5.1.3. alfejezet).
2. **Mechanikai tapadás ($A_{RMS}$) romlása egyenetlen aszfalton:** A túl kemény sarki kerékmerevség ($K_w$) bukkanón és kerékvetőn felnagyítja a függőleges kerékterhelés-ingadozást ($A_{RMS} \uparrow$), ami a 2.2. alfejezetben bizonyított terhelésérzékenység miatt közvetlenül csökkenti az átlagos tapadást a lassú, $35\text{–}55\text{ km/h}$-s kanyarokban (ahol az aero még alig dolgozik: $45\text{ km/h}$-nál $F_{z,\text{aero}}$ csupán $18.8\%$-a a járműsúlynak!).
3. **Roll-merevség és TLLTD kényszercsatolása:** A főrugók kétszeresére keményítése megduplázza a rugókból származó roll-merevséget ($\frac{1}{2} K_w T^2$) is, csökkentve a stabilizátor (ARB) finomhangolási tartományát és rontva az egykerekes bukkanó-elnyelést (warp merevség).

### 4.2.3 A Heave és Roll merevség szétválasztásának (*Decoupling*) motivációja

A mechanikai tapadás és az aerodinamikai platformkontroll alapkonfliktusa csak akkor oldható fel tisztán, ha a két függőleges szabadságfokot — a **szimmetrikus berugózást (*heave / pitch*)** és az **antiszimmetrikus dőlést (*roll*)** — egymástól függetlenül tudjuk hangolni:

- **2-rugós + ARB architektúra (szimmetrikusnál lágy, dőlésnél kemény):** Akkor ideális, ha az aero-terhelés kicsi (aero nélküli FS autó), mert a főrugókat puhán tarthatjuk a mechanikai tapadáshoz, a roll-merevséget pedig az ARB adja. Nagy leszorítóerőnél ($C_L A \ge 3.5\text{–}5.0\text{ m}^2$) azonban az ARB *nem* segít az aero squat ellen, mert szimmetrikus terheléskor szabadon elfordul!
- **3-rugós (Heave rugó / Z-bar) vagy teljesen szétválasztott (*decoupled*) architektúra:** Egy olyan harmadik elem (Z-bar vagy központi heave-rugó, részletes kinematikája a 6.3. és 7.1.3. alfejezetekben) beépítése, amely **kizárólag szimmetrikus heave/pitch mozgáskor** fejt ki $K_{\text{heave,stab}}$ merevséget, tiszta dőléskor viszont nulla ellenállást mutat. A fenti számpéldában egy $K_{\text{Z-bar},F} = 70.0\text{ N/mm}$-es első heave-elem beépítésével a főrugó maradhat $200\text{ lbs/in}$ ($35.0\text{ N/mm}$), így kanyarodáskor a roll-merevség és az ARB-hangolhatóság változatlan marad, miközben $120\text{ km/h}$-nál a hasmagasság biztonságosan tartja a $H_{\min} = 10.0\text{ mm}$-t!
- **Progresszív $MR(z_w)$ mint kiegészítő eszköz:** Ha a csomagolási tér vagy tömeglimit nem engedi meg a 3. elemet, enyhén progresszív rugó-áttétel ($dMR/dz_w < 0$, azaz berugózáskor növekvő $K_w(z)$) mérsékelheti a nagysebességű süllyedést úgy, hogy kis kerékútnál puha marad — de ekkor számolni kell a kerékúttal változó csillapítási tényezővel ($\zeta(z)$, lásd 6.2.2. alfejezet).

![4.4. ábra](../figures/fig_4_4.png)

**4.4. ábra:** Mechanikai tapadás ($A_{RMS}$) vs. aerodinamikai platformstabilitás ($\Delta h_{\text{aero}}$ $120\text{ km/h}$-nál) Pareto-kompromisszum görbe: 2-rugós hagyományos vs. 3-rugós (Z-bar / decoupled) rendszer eltolódása az optimális irányba.

#### 4.2. táblázat — Platformkontroll és heave-merevség trade-off mátrixa

| Ha növeljük… | Előnyök (Pros) | Hátrányok (Cons) | Csatolt futómű-hatások (Coupled effects) |
|---|---|---|---|
| **Tengelyszintű heave-merevség ($K_{\text{heave}}$ főrugóval)** | Kisebb aero squat ($\Delta h_{\text{aero}} \downarrow$), stabilabb $\text{CoP}$, kisebb fékezési pitch | Romlik az $A_{RMS}$ (kerékterhelés-ingadozás nő), nő a ride frekvencia ($f_r \uparrow$), csökken a lassú kanyarodási tapadás | Együtt növeli a roll-merevséget ($K_{\varphi,\text{susp}} \uparrow$), beszűkítve az ARB-hangolhatóságot |
| **Dedikált heave-elem (Z-bar / 3. rugó, $K_{\text{Z-bar}}$)** | Aero squat és fékezési pitch kontrollálása a roll-merevség megváltoztatása nélkül | Plusz tömeg, csomagolási helyigény, több csukló/súrlódás (*stiction*) | Szimmetrikus bukkanón és egykerekes kerékvetőn is növeli a függőleges kerékmerevséget! |
| **Gumiabroncs töltőnyomás ($p_{\text{infl}} \uparrow \Rightarrow K_{\text{tire}} \uparrow$)** | Csökkenti az elkerülhetetlen gumiabroncs aero squat-ot ($x_{\text{tire}} \downarrow$) | Kisebb kontaktfolt, alacsonyabb csúcstapadás ($\mu_{\max} \downarrow$), romló $A_{RMS}$ | Növeli a soros roll-merevséget ($K_{\varphi,\text{tire}} \uparrow$) és a ride frekvenciát (lásd 2.3.2. alfejezet) |
| **Progresszív $MR(z_w)$ ($dMR/dz_w < 0$)** | Kis $v$-nél puha rugózás, nagy $v$-nél felkeményedés a felülés ellen | Berugózáskor változó $\zeta(z)$ csillapítási tényező és nemlineáris roll-merevség | Kanyarodáskor a külső (berugózott) kerék keményebb lesz a belsőnél (aszimmetria) |

> **Kapcsolat a csapat MATLAB tervezőláncával (`Suspension 2027`):**
> A 4.2. alfejezet teljes aero-platform modellje közvetlenül a [Suspension 2027/lib/sd_core_model.m](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L153-L184) (`model_mech`) és (`aero_defl`, [L250-L255](file:///c:/Users/Milán/Desktop/FRT/GitHub/Milan/FRT/Suspension/Suspension%20Updated/Suspension%202027/lib/sd_core_model.m#L250-L255)) függvényekben valósul meg: a rendszer nemlineáris `cumtrapz` + `pchip` integrálással számítja a rugó+Z-bar süllyedést ($x_{\text{susp}}$), hozzáadja a gumiabroncs-squatot ($x_{\text{tire}} = F_{z,\text{aero}} / (2 K_{\text{tire}})$), majd 6 lépéses fixpont-iterációval frissíti a dinamikus Roll Center ($h_{RC,\text{dyn}}$) és súlypont ($h_{SM}$) magasságot. A `sd_params_io.m` hárompilléres (`Pro3Pillar`) célfüggvényében az **Aero Platform pillér $50\%$-os súllyal** (`W_AERO_PLAT = 0.50`, `AERO_DROP_REF_MM = 15 mm`, `RAKE_REF_MM = 3.0 mm`, `H_MIN_MM = 10 mm`) egyensúlyozza a mechanikai tapadás (`W_GRIP_ARMS = 0.30`) és a tranziens válasz (`W_TRANS_RESP = 0.20`) pilléreit. A `STAB_SETUP` paraméterrel (`roll-roll`, `roll-heave`, `heave-roll`, `heave-heave`) közvetlenül összehasonlítható a hagyományos 2-rugós és a Z-bar-ral kiegészített architektúra.

---

### Hivatkozott források (4. fejezet)
- **Adams, H. (1993):** *Chassis Engineering*, HPBooks — Ch. 14: Aerodynamic Downforce (pp. 98–105).
- **Dixon, J. C. (1996):** *Tires, Suspension and Handling* (2nd ed.), SAE International — Ch. 3: Aerodynamics (pp. 145–180).
- **FRT Suspension Team (2026):** *Suspension Updated — Műszaki Dokumentáció*, Ch. 3.4–3.5 (pp. 13–14).
- **Katz, J. (1995):** *Race Car Aerodynamics: Designing for Speed*, Bentley Publishers — Ch. 5 (p. 151) & Ch. 6: Underbody Channels & Race Car Wings (pp. 202–205, 225).
- **Newey, A. (2017):** *How to Build a Car*, HarperCollins — Ch. 49 (High-rake philosophy & CG height trade-off) & Ch. 65 (Front wing ground clearance & aeroelastics).
- **OptimumG (2015):** *OptimumDynamics — Computational Vehicle Dynamics Help File*, Vehicle Design: Aerodynamics & Aerodynamics Map (pp. 28–30).
