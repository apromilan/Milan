# III. kötet — Nomenklatúra-kiegészítés (*Volume III Nomenclature Addendum*)
## Modális, Szétválasztott (*Decoupled*) és Hidraulikus (*HIS*) Jelölésrendszer

> **Konzisztencia-garancia:** Jelen kiegészítés 100%-ban megőrzi az I. és II. kötet [nomenclature.md](../../_research/nomenclature.md) dokumentumában rögzített ISO 8855 jobbsodrású koordinátarendszerét ($+X$ előre, $+Y$ balra, $+Z$ felfelé), kerékállási előjelkonvencióit és minden alapszimbólumát.
> **Zéró ütközés (*Zero Symbol Clash*) szabály:** Az alábbi szimbólumok egyetlen I./II. kötetes jelöléssel sem ütköznek:
> - A levegősűrűség ($\rho$) és a bólintási tehetetlenségi arány ($\rho = I_{yy}/(m_{SM}ab)$) megőrzése érdekében a hidraulikaolaj sűrűsége **$\rho_{\text{oil}}$**.
> - A gumiabroncs súrlódási tényezője ($\mu_x, \mu_y$) megőrzése érdekében az olaj dinamikai viszkozitása **$\eta_{\text{oil}}$**, kinematikai viszkozitása **$\nu_{\text{oil}}$**.
> - A gumiabroncs kúszási szöge ($\alpha$) megőrzése érdekében a bezárt levegő térfogathányada **$\alpha_{\text{air}}$**.
> - A kerékdőlés ($\gamma$) megőrzése érdekében a gázok adiabatikus/politróp kitevője **$n$** (speciálisan $n_{\text{iso}} = 1.0$, $n_{\text{ad}} = 1.4$ nitrogénre).
> - A gumiabroncs töltőnyomása ($p_{\text{infl}}$, kis $p$) és a járműsebesség ($v$, kis $v$) megőrzése érdekében minden hidraulikus és gáznyomás **nagybetűs $P$**, minden térfogat **nagybetűs $V$**.
> - A királycsapszeg-dőlés ($\sigma$) és a kerékterhelés-szórás ($\sigma_{F_z}$) megőrzése érdekében a szerkezeti egyenértékű feszültség **$\sigma_{\text{vM}}$**.

---

## 1. Modális dekompozíció és szétválasztási metrikák

| Szimbólum | Mértékegység | Fizikai jelentés |
|---|---|---|
| $\mathbf{z}_w = [z_{FL}, z_{FR}, z_{RL}, z_{RR}]^T$ | m (vagy mm) | Négy kerék függőleges elmozdulásvektora (pozitív = berugózás) |
| $\mathbf{q}_m = [q_h, q_p, q_r, q_w]^T$ | m (vagy mm) | Négy ortogonális modális koordináta: **Heave ($h$)**, **Pitch ($p$)**, **Roll ($r$)**, **Warp ($w$)** |
| $\mathbf{T}_m \in \mathbb{R}^{4\times 4}$ | $-$ | Ortogonális ($4\times 4$ Hadamard-típusú) modális transzformációs mátrix: $\mathbf{q}_m = \mathbf{T}_m \mathbf{z}_w$, $\mathbf{T}_m^T \mathbf{T}_m = \mathbf{I}_4$ |
| $\mathbf{F}_w, \mathbf{Q}_m$ | N | Kerékoldali erők vektora és modális általánosított erők vektora ($\mathbf{Q}_m = \mathbf{T}_m \mathbf{F}_w$) |
| $\mathbf{K}_w, \mathbf{K}_m$ | N/m | Kerékoldali és modális ($4\times 4$) merevségi mátrix: $\mathbf{K}_m = \mathbf{T}_m \mathbf{K}_w \mathbf{T}_m^T$ |
| $\mathbf{C}_w, \mathbf{C}_m$ | Ns/m | Kerékoldali és modális ($4\times 4$) csillapítási mátrix: $\mathbf{C}_m = \mathbf{T}_m \mathbf{C}_w \mathbf{T}_m^T$ |
| $K_{\text{heave}}, K_{\text{pitch}}, K_{\text{roll}}, K_{\text{warp}}$ | N/m (vagy Nm/$^\circ$) | Független modális merevségek (diagonális elemek $\mathbf{K}_m$-ben; szögmértékű megfelelőik $K_\theta, K_\varphi$) |
| $c_{\text{heave}}, c_{\text{pitch}}, c_{\text{roll}}, c_{\text{warp}}$ | Ns/m (vagy Nms/rad) | Független modális csillapítási tényezők |
| $\zeta_{\text{heave}}, \zeta_{\text{pitch}}, \zeta_{\text{roll}}, \zeta_{\text{warp}}$ | $-$ | Négy független modális relatív csillapítási tényező (egyes forrásokban $\xi_h, \xi_\varphi$ jelöléssel; jelen kötetben az I–II. kötettel összhangban $\zeta$, ill. $\zeta_{\text{hop}}$ a kerék-ugrálásra) |
| $MR_{\text{heave}}, MR_{\text{roll}}, MR_{\text{pitch}}, MR_{\text{warp}}$ | $-$ | Modális áttételi viszonyok: $MR_j = \Delta z_{\text{kerék},j} / \Delta x_{\text{elem},j}$ (konzisztens az I. kötettel!) |
| $\text{CLT}$ | N (vagy %) | Keresztirányú / átlós terhelésátadás (*Cross Load Transfer*) |
| $\delta_{\text{clr}}, \delta_{\text{aero}}$ | mm | Használható hasmagasság-tartalék (*clearance budget*) és aerodinamikai süllyedési keret (*aero displacement budget*) |
| $\alpha_A = A_a / A_p$ | $-$ | Kettős működésű hidraulikus munkahenger gyűrűs/teljes dugattyú-felületaránya (megkülönböztetve a gumiabroncs $\alpha$ kúszási szögétől!) |
| $\eta_{\text{dec}}$ | % (vagy $-$) | Szétválasztási hatásfok (*decoupling efficiency*): $1 - |\Delta x_{\text{parazita}} / \Delta x_{\text{aktív}}|$ |
| $\varepsilon_{\text{xtalk}}$ | mm (vagy %) | Kinematikai keresztcsatolási hiba (*cross-talk error*): a nem aktív modális elem parazita elmozdulása |
| $K_{\text{attach}}, K_{\text{rocker}}$ | N/mm | Vázbekötési (*pickup/attachment*) és himbakar-útvonal szerkezeti merevség |
| $\sigma_{\text{vM}}$ | MPa | Von Mises egyenértékű feszültség (bellcrank / hidraulikus blokk VEM-méretezés) |

---

## 2. Hidraulikus futómű (*HIS*) folyadékmechanikai és termodinamikai jelölései

| Szimbólum | Mértékegység | Fizikai jelentés |
|---|---|---|
| $A_p, A_r, A_a$ | $\text{m}^2$ (vagy $\text{mm}^2$) | Munkahenger teljes dugattyúfelülete ($A_p$), dugattyúrúd-felülete ($A_r$) és gyűrűs felülete ($A_a = A_p - A_r$) |
| $\mathbf{A}_H$ | $\text{m}^2$ | Hidraulikus csatolási / térfogatáram-elrendezési mátrix ($\mathbf{Q}_{\text{circ}} = \mathbf{A}_H \dot{\mathbf{z}}_w$) |
| $Q, Q_i$ | $\text{m}^3/\text{s}$ (vagy L/min) | Térfogatáram (*volumetric flow rate*) a hidraulikus kör $i$-edik ágában |
| $P, P_i, \Delta P$ | Pa (vagy bar) | Pillanatnyi folyadéknyomás, $i$-edik kamra nyomása, ill. nyomásesés szelepen/fojtáson |
| $P_0, V_0$ | bar, $\text{cm}^3$ (vagy $\text{m}^3$) | Gázakkumulátor előtöltési nyomása (*pre-charge pressure*) és kezdeti gáztérfogata |
| $P_{\text{sys}}, V_{\text{stat}}$ | bar, $\text{cm}^3$ | Statikus (járműsúllyal terhelt) üzemi rendszernyomás és statikus gáztérfogat |
| $P_{\text{vap}}, P_{\min}$ | bar | Hidraulikaolaj gőznyomása (kavitációs küszöb) és megengedett minimális kamranyomás |
| $n$ | $-$ | Politróp gázállapot-változási kitevő ($P V^n = \text{const}$; $n_{\text{iso}} = 1.0$, $n_{\text{ad}} = 1.4$ $\text{N}_2$-re) |
| $K_{\text{acc}}(x)$ | N/mm | Gázakkumulátor nemlineáris ekvivalens rugómerevsége elmozdulás függvényében |
| $\beta_{\text{oil}}, \beta_{\text{eff}}, \beta_{\text{hose}}$ | MPa (vagy GPa) | Tiszta olaj kompressziós modulusa (*bulk modulus*), effektív rendszermodulus és tömlő tágulási modulusa |
| $\alpha_{\text{air}}$ | $-$ (%) | Folyadékban oldott / bezárt levegő térfogathányada (*entrained air fraction*) |
| $C_H$ | $\text{m}^3/\text{Pa}$ | Hidraulikus kapacitás (*hydraulic capacitance*): $C_H = V / \beta_{\text{eff}}$ |
| $I_H$ | $\text{kg}/\text{m}^4$ | Csővezeték hidraulikus tehetetlensége (*fluid inertance*): $I_H = \rho_{\text{oil}} L_{\text{pipe}} / A_{\text{pipe}}$ |
| $R_H$ | $\text{Pa}\cdot\text{s}/\text{m}^3$ | Lamináris csőellenállás (Hagen–Poiseuille): $R_H = 128\,\eta_{\text{oil}} L_{\text{pipe}} / (\pi d_{\text{pipe}}^4)$ |
| $\rho_{\text{oil}}, \eta_{\text{oil}}, \nu_{\text{oil}}$ | $\text{kg/m}^3$, $\text{Pa}\cdot\text{s}$, $\text{m}^2/\text{s}$ | Hidraulikaolaj sűrűsége, dinamikai és kinematikai viszkozitása (hőmérsékletfüggő: $\eta_{\text{oil}}(T_{\text{oil}})$) |
| $T_{\text{oil}}, T_{\text{gas}}$ | $^\circ\text{C}$ (vagy K) | Hidraulikaolaj és akkumulátor-töltőgáz üzemi hőmérséklete |
| $C_d, A_{\text{orif}}$ | $-$, $\text{mm}^2$ | Fojtás/szelep kifolyási tényezője (*discharge coefficient*) és nyitási keresztmetszete |
| $P_{\text{crack}}$ | bar | Lemezrugós szelepcsomag (*shim stack*) nyitási (*blow-off / cracking*) nyomása |
| $F_{\text{seal}}, F_{\text{fric}}$ | N | Munkahenger tömítési súrlódási ereje (Coulomb + Stribeck + nyomásfüggő tag) |
| $d_{\text{pipe}}, L_{\text{pipe}}$ | mm, m | Hidraulikus csővezeték belső átmérője és hossza |
| $\text{Re}$ | $-$ | Reynolds-szám a csővezetékben/fojtásban: $\text{Re} = \rho_{\text{oil}} v_{\text{flow}} d_{\text{pipe}} / \eta_{\text{oil}}$ |
