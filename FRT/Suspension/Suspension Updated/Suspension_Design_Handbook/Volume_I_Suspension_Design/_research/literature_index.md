# Irodalmi Index (`Könyvek/`)

> Automatikusan generálva a Phase 0 indexelő szkripttel (`Suspension_Design_Handbook/_scripts/index_literature.m`).
> Összesen **33** forrásfájl.

## Gyors áttekintő táblázat

| # | Fájlnév | Formátum | Méret [MB] | Oldalszám |
|---|---|---|---:|---:|
| 1 | `2006-01-3617.pdf` | `.pdf` | 0.16 | 11 |
| 2 | `2011-0042_futomu_rendszerek_mechatronikaja.pdf` | `.pdf` | 22.42 | 454 |
| 3 | `2011-0042_kozuti_jarmurendszerek_szerkezettana.pdf` | `.pdf` | 27.05 | 589 |
| 4 | `Adrian-Newey-How-to-Build-a-Car.pdf` | `.pdf` | 9.39 | 446 |
| 5 | `Chassis Engineering  Конструирование шасси (Adams H.) (Z-Library).pdf` | `.pdf` | 92.68 | 142 |
| 6 | `Competition_Car_Suspension.pdf` | `.pdf` | 44.59 | 263 |
| 7 | `Copy of TUE_VehicleDynamics_4L150_2014_v1.pdf` | `.pdf` | 6.85 | 123 |
| 8 | `Diplomaterv_Szűcs Gergely - Formula versenyautó futóműparamétereinek meghatározása.pdf` | `.pdf` | 17.09 | 191 |
| 9 | `Effect of ackermann steering on performance.pdf` | `.pdf` | 2.82 | 22 |
| 10 | `Engineer to Win Understanding Race Car Dynamics (Carroll Smith) (Z-Library).pdf` | `.pdf` | 152.6 | 268 |
| 11 | `Ezt_majd_a_programhoz_nezzem_meg.pdf` | `.pdf` | 3.78 | 81 |
| 12 | `feismo.com-carroll-smith-tune-to-win-pr_e2978ca1e01197472abb1475edee155f.pdf` | `.pdf` | 16.82 | 174 |
| 13 | `gecimeleg.pdf` | `.pdf` | 13.09 | 103 |
| 14 | `gecimeleg_v2.pdf` | `.pdf` | 4.87 | 100 |
| 15 | `ilide.info-claude-fss-1-w-methodology-for-formula-student-suspension-kinematics-design-pr_1a5e789ca7c974926834466ef7a92a93.pdf` | `.pdf` | 3.05 | 55 |
| 16 | `Milliken_&_Milliken_-_(1995)_-_Race_Car_Vehicle_Dynamics.pdf` | `.pdf` | 83.13 | 465 |
| 17 | `MMT-5link-2002.pdf` | `.pdf` | 0.39 | 19 |
| 18 | `MPhil_EJ_Goodman_2009_reduced.pdf` | `.pdf` | 55.92 | 230 |
| 19 | `multink_analyzer_method.pdf` | `.pdf` | 0.84 | 18 |
| 20 | `mutlilink_kingpin_params.pdf` | `.pdf` | 1.05 | 14 |
| 21 | `OptimumDynamics_Documentation.pdf` | `.pdf` | 4.22 | 70 |
| 22 | `OptimumKinematics_Case_Study_Generic_Formula_Student_Car.pdf` | `.pdf` | 15.06 | 277 |
| 23 | `pdfcoffee.com_tires-suspension-and-handling-1-56091-831-4-pdf-free.pdf` | `.pdf` | 12.32 | 638 |
| 24 | `Race Car Aerodynamics_ Designing for Speed (Engineering and Performance) ( PDFDrive ).pdf másolata` | `.pdf másolata` | 23.21 | 279 |
| 25 | `racing-chassis-and-suspension-design-pt-90-0768011205-9780768011203_compress.pdf` | `.pdf` | 17.43 | 349 |
| 26 | `Szűcs_2018_IOP_Conf._Ser.__Mater._Sci._Eng._393_012128.pdf` | `.pdf` | 1.77 | 11 |
| 27 | `Szücsi - Járműdinamika - FormulaStudent.pdf` | `.pdf` | 22.29 | 414 |
| 28 | `THE AUTOMOTIVE CHASSISENGINEERING PRINCIPLES SECOND EDITION (J.REIMPELL,H.STOLL AND J.W.BETZLER) (Z-Library).pdf` | `.pdf` | 49.72 | 455 |
| 29 | `The_Science_of_Vehicle_Dynamics.pdf` | `.pdf` | 7.41 | 364 |
| 30 | `Theory of ground vehicles.pdf` | `.pdf` | 130.62 | 558 |
| 31 | `Tyre and Vehicle Dynamics.pdf` | `.pdf` | 5.56 | 657 |
| 32 | `Vehicle Dynamics and Control.pdf` | `.pdf` | 21.81 | 497 |
| 33 | `Vehicle_Dynamics2007_(1)_Mitchell.pdf` | `.pdf` | 0.27 | 6 |

---

## Részletes Tartalomjegyzékek és Kivonatok

### 1. `2006-01-3617.pdf` (11 oldal, 0.16 MB)

```text
SAE TECHNICAL
PAPER SERIES
2006-01-3617
Force-Based Roll Centers and an
Improved Kinematic Roll Center
Wm. C. Mitchell
Wm. C. Mitchell Software
Motorsports Engineering Conference & Exhibition
Dearborn, Michigan
December 5-7, 2006
400 Commonwealth Drive, Warrendale, PA 15096-0001 U.S.A.   Tel: (724) 776-4841  Fax: (724) 776-0790   Web: www.sae.org
The Engineering Meetings Board has approved this paper for publication.  It has successfully completed
---
ABSTRACT
Roll Centers are an important tuning tool but their
importance is often misunderstood. The roll center has
too often become a mysterious concept rather than a
simple descriptive parameter. Roll Centers may be
determined from forces (the Force-Based Roll Center) or
the more familiar kinematic method. This paper will
explain and reconcile the difference between these roll
centers. That explanation will show how the roll center
should be used in understanding the behavior of a
vehicle.
Terry Satchell describes the roll center in Chapter 17 of
Race Car Vehicle Dynamics. “The roll center establishes
the force coupling point between the unsprung and
sprung masses. When a car corners, the centrifugal
force at the center of gravity is reacted by the tires. The
lateral force at the CG can be translated to the roll
center if the appropriate force and moment (about the
roll center) are shown.” [3]
The most familiar roll centers are for independent front
suspensions with two a-arms or wishbones, also known
as SLA or Short Long Arm suspensions. For these
suspensions this paper will derive a method to construct
a more accurate kinematic roll center which explains the
differences between the Force-Based Roll Center
(FBRC) and the Kinematic Roll Center (KRC).
Both of these definitions are based on forces rather than
geometry or kinematics.
THE KINEMATIC INSTANT CENTER
Locating a roll center begins with the kinematic instant
center.
The common kinematic roll center is based on four links
between the upright/spindle/wheel/tire and the sprung
mass of the chassis. But there are five links between
those parts: the missing link is the steering tie-rod. The
steering link accounts for the differences between FBRC
and KRC. Proper accounting for the forces on the
steering link explains the differences.
Satchell continues in Race Car Vehicle Dynamics:
“When we connect a line between the ball joint and the
control arm bushing and project it across the plane both
for the upper and lower control arms they will usually
intersect at some point. The intersection is an
instantaneous linkage center. If you do the projection in
the front view the instant center defines the camber
change rate, part of the roll center information, scrub
motion, and data needed to determine the steer
characteristics.” [3]
The difference between FBRC and KRC would be more
significant but the following analysis will show that
minimizing bump steer reduces the difference. The
practical desire to eliminate bump steer minimizes the
theoretical difference between FBRC and KRC.
This is an example of a four-bar linkage consisting of the
chassis, the upright/spindle/wheel, an upper link and the
lower link. This is a two dimensional object and the
upper and lower links are the intersection of the planes
containing the a-arms (or wishbones) and the transverse
vertical plane through wheel centers.
DEFINITION OF THE ROLL CENTER
SAE defines the roll center as “The point in the
transverse vertical plane through any pair of wheel
centers at which lateral forces may be applied to the
the kinematic roll center. The kinematic instant center is
defined by wheel centers. It describes movement of the
rigid wheel, which is connected to the rigid chassis with
rigid links, and ignores the less rigid tire with a contact
point that moves with camber and toe changes.
The second 4-bar application treats the lines from tire
contact points to the kinematic instant centers as solid
links. It requires the tires be pinned to the track. We
```

### 2. `2011-0042_futomu_rendszerek_mechatronikaja.pdf` (454 oldal, 22.42 MB)

```text
Futómű rendszerek mechatronikája
Kőfalusi, Pál
Created by XMLmind XSL-FO Converter.
Futómű rendszerek mechatronikája
írta Kőfalusi, Pál
Publication date 2014
Szerzői jog © 2014 Kőfalusi Pál
A tananyag a TÁMOP-4.1.2.A/1-11/1-2011-0042 azonosító számú „Mechatronikai mérnök MSc tananyagfejlesztés” projekt keretében
készült. A tananyagfejlesztés az Európai Unió támogatásával és az Európai Szociális Alap társfinanszírozásával valósult meg.
Kézirat lezárva: 2014 január
Lektorálta: Dr. Lakatos István
További közreműködők: Dr. Arad iPetra, Dr. Lipovszki György, Dr. Ábrahám György, Czmerk András, Gräff József
---
Tartalom
1. Tengelykapcsolók működtetésének mechatronikáj  ................................a.......................................  1
1. A gépjárművek tengelykapcsolóinak feladata  .......................................................................  1
2. A gépjárműveknél alkalmazott tengelykapcsoló  ................................k.................................  1
3. A mechatronika alkalmazásának fontosabb területei a tengelykapcsoló működtetésén  .....él  3
3.1. Elektromechanikus tengelykapcsoló működtetés  .....................................................  3
3.2. Elektrohidraulikus tengelykapcsoló működtetés  ......................................................  7
3.3. Elektromechanikus tengelykapcsoló működtetés lineáris motor r ........................al  12
4. A tengelykapcsoló pedálnál alkalmazott érzékelők  ............................................................  13
5. Elektro-pneumatikus tengelykapcsoló működtetés  .............................................................  14
2. A kerekek geometriai beállítása és megvezetése  ..........................................................................  17
1. A kerékgeometriával kapcsolatos alapfogalmak  .................................................................  17
1.1. A kerék középsíkja  .................................................................................................  17
1.2. A kerék felfekvési pontja  ........................................................................................  17
1.3. A gépkocsi hosszanti középvonala  .........................................................................  17
1.4. Geometriai menettengely  ........................................................................................  17
1.5. Keréktávolság, vagy tengelytávolság  .....................................................................  18
1.6. Nyomtáv  .................................................................................................................  18
2. A futóművek kinematikjai ellemzői   ....................................................................................  18
2.1. Kerékösszetartás (δ)  ................................................................................................  18
2.2. Utánfutás (n, τ  ................................).......................................................................  19
2.3. A zavaró erő karja (rSt)  ..........................................................................................  19
2.4. Kormánylegördülési sugár (rs)  ...............................................................................  19
2.5. Kerékdőlés ( γ................................).........................................................................  20
2.6. Csapterpesztés (σ  ................................)...................................................................  20
2.7. Kanyarodási szögeltérés  .........................................................................................  22
2.8. A gépkocsi tényleges haladási iránya, vagy geometriai menettengely  ...................  22
3. Elaszto-kinematika  ..............................................................................................................  23
4. A futóművek műszeres ellenő  ................................rzése .....................................................  24
4.1. Futómű ellenőrző műszerek csopor to ................................sítása............................  24
4.1.1. Működésük szerint   .....................................................................................  24
4.1.2. Mérési elv szerint  .......................................................................................  25
4.1.3. A mérőfejek száma szerin  ................................t.........................................  27
4.1.4. A berendezés szolgáltatása szerint  .............................................................  27
3. Rugózás és stabilizátorok  .............................................................................................................  28
1. Futómű a biztonsázáglo ga  ..................................................................................................  28
1.1. A futóművek feladatai sokrétű e ................................k............................................  28
1.2. Egy adott futómű tulajdonsági  ................................a..............................................  29
2. A személygépkocsik rugózása  ............................................................................................  29
2.1. A gépkocsi, mint két tömegű lengőren d ................................szer ...........................  29
2.2. A személygépkocsiknál menet közben kialakuló lengések  ....................................  31
2.3. Rugózott és rugózatlan tömegek  .............................................................................  32
3. A gépjárműveknél alkalmazott rugó fajták  .........................................................................  33
4. Stabilizátor kialakítása és feladata  ......................................................................................  34
4.1. Aktív és félig aktív stabilizátorok  ...........................................................................  35
4.2. Porsche Cayenne és VW Touareg –nél alkalmazott aktív stabilizátor ....................  35
4.3. BMW „Dynamic Drive” aktív stabilizátor  .............................................................  37
4.4. Teneco Kinetic  ........................................................................................................  38
5. Személygépkocsik légrugózással  ........................................................................................  39
5.1. VW Passat légrugózással és elektronikus szintszabályzással  .................................  40
5.1.1. A légrugó  ...................................................................................................  40
5.1.2. Kompresszor és elektronika  .......................................................................  40
5.1.3. Szintérzékelő  ..............................................................................................  41
5.1.4. A tengelyterhelés függő fékerő módosító mű  k................................ödése .  41
5.1.5. A személygépkocsiknál alkalmazott légrugók  ...........................................  41
5.2. Audi A6 légrugós futóműv  el..................................................................................  43
5.2.1. Sűrített levegő ellátás  .................................................................................  43
iii
Created by XMLmind XSL-FO Converter.
Futómű rendszerek mechatronikáj  a
5.2.2. HALL elemes szint érzékelő  ......................................................................  44
5.3. Audi Allroad Qattro  ................................................................................................  47
5.3.1. Sűrített levegő ellátó egysé g ......................................................................  48
5.3.2. Szint érzékelő  .............................................................................................  50
6. Aktív kerékfelfüggesztés  .....................................................................................................  52
6.1. Mitsubishi Galant szemi-aktív kerékfelfüggesztés  .................................................  54
6.2. Citroën hidraktív kerékfelfüggesztés  ......................................................................  55
6.3. Mercedes Activ Body Controll (ABC)  ...................................................................  64
7. Haszonjárművek elektronikus légrugózá  s................................a.........................................  73
7.1. A fejlesztések főbb célj  ai........................................................................................  73
7.2. A haszonjárműveknél alkalmazott légrug ó ................................k...........................  73
```

### 3. `2011-0042_kozuti_jarmurendszerek_szerkezettana.pdf` (589 oldal, 27.05 MB)

```text
Közúti járműrendszerek
szerkezettana
Kádár, Lehel
Dr. Varga, Ferenc
Kőfalusi, Pál
Created by XMLmind XSL-FO Converter.
Közúti járműrendszerek szerkezettana
írta Kádár, Lehel, Dr. Varga, Ferenc, és Kőfalusi, Pál
Publication date 2014
Szerzői jog ©  2014 Kádár Lehel, Dr. Varga Ferenc, Kőfalusi Pál
A tananyag a TÁMOP-4.1.2.A/1-11/1-2011-0042 azonosító számú „Mechatronikai mérnök MSc tananyagfejlesztés” projekt keretében
készült. A tananyagfejlesztés az Európai Unió támogatásával és az Európai Szociális Alap társfinanszírozásával valósult meg.
---
Tartalom
1. Közúti járművek általános szerkezeti felépítése, a különböző rendszerek jármű specifikus ismertetése
1
1. A közúti jármű definíciója, faj tái ..........................................................................................  1
2. A közúti járművek történe  ................................te..................................................................  2
3. A közúti járművek szerkezeti felépítés  ................................e................................................  3
4. A közúti járművek hajtása, erőátviteli rendsze  ................................rek ................................  5
2. Futómű rendszerek szerkezeti tagolása, leírása  ..............................................................................  8
1. Futómű általános szerkezeti felépítés  ................................e..................................................  8
2. A futóművek szerkezeti leírása  ...........................................................................................  10
2.1. Gumiabroncs  ...........................................................................................................  10
2.1.1. Követelmények és szerkezeti felépítés  .......................................................  10
2.1.2. A gumiabroncsok jellemző adatai   ..............................................................  15
2.2. Keréktárcsa  .............................................................................................................  19
2.2.1. Kerékpánt  ...................................................................................................  20
2.3. Kerékfelfüggesztés  .................................................................................................  31
2.3.1. Lengőkarok, rud ak .....................................................................................  31
2.3.2. Gömbcsuklók  .............................................................................................  37
2.3.3. Gumiperselyek, szilentblokkok  ..................................................................  41
2.3.4. A felfüggesztés állító elemei  ......................................................................  44
2.4. Rugózás és elemei  ..................................................................................................  46
2.4.1. A rugózási rendszer felépítése, dinamikai jellemzői   ..................................  46
2.4.2. A rugózás szerkezeti elemei  .......................................................................  57
3. Futóművek általános feladatai, követelményrendszere .................................................................  90
1. Erőhatások az út és a jármű kö  ................................zött: .....................................................  90
2. A kerekeket leszorító erő  ....................................................................................................  91
3. Tapadási tényező  .................................................................................................................  93
4. Lengéskényelem  ..................................................................................................................  94
5. A dinamikus tényező  ...........................................................................................................  94
6. Futóművek aktivitása, önszabályozá ................................sa................................................  95
4. A futóművek jellemzői paraméter  ei...........................................................................................  100
1. Alapparaméterek  ...............................................................................................................  100
1.1. Kerékdőlés ( γ................................).......................................................................  100
1.2. Kerékösszetartás  ...................................................................................................  103
1.3. Csapgeometria  ......................................................................................................  105
2. Leszármaztatott paraméterek .............................................................................................  112
2.1. Billenési momentán centrum  ................................................................................  112
2.2. Billenési momentán tengely  .................................................................................  116
2.3. Bólintási centrum  ..................................................................................................  119
2.4. A kerékdőlés változá  ................................s...........................................................  122
2.5. Összetartás változás  ..............................................................................................  122
2.6. Nyomtávváltozás  ..................................................................................................  124
5. Futóművek korszerű jellemző típusai, azok anal  ................................ízise.................................  127
1. Merevhidas futóműv e................................k......................................................................  128
1.1. Laprugós merevhidas futóműv e ................................k.........................................  130
1.2. Tekercsrugós merevhidas futóműv e ................................k...................................  132
1.3. Légrugós merevhidas hátsó futóműv e ................................k................................  136
2. Csatolt hosszlengőkaros futómű  ................................vek..................................................  140
3. Független kerékfelfüggesztésű futóműv e ................................k........................................  141
3.1. Hosszlengőkaros futómű  ................................vek .................................................  141
3.2. Ferde tengelyű hosszlengőkaros futóm ű ................................vek .........................  143
3.3. Háromszög – trapéz keresztlengőkaros futómű  ................................vek ..............  144
3.4. McPherson típusú futóműv ek ...............................................................................  147
3.5. Wiessach típusú futóműv ek ..................................................................................  152
3.6. Multilink futóműv e ................................k.............................................................  154
3.6.1. Duplacsuklós futóműv e ................................k..........................................  154
3.6.2. Többlengőrudas futómű  ................................vek.....................................  159
iii
Created by XMLmind XSL-FO Converter.
Közúti járműrendszerek
szerkezettana
6. Futóművek fejlesztésének irányai, intelligens futómű  ................................vek..........................  164
1. A futóművek fejlesztésének általános kérdései  .................................................................  164
2. A gépjármű futóművek járműmozgás szabályzó f u ................................nkciója ..............  167
3. Intelligens kerék  ................................................................................................................  167
3.1. Gumiabroncs nyomás közvetett ellenőrzé s ................................e.........................  168
3.2. Gumiabroncs nyomás közvetlen mérése  ...............................................................  168
4. Intelligens felfüggesztés  ....................................................................................................  171
4.1. Felfüggesztés önszabályozással  ............................................................................  171
4.1.1. Elmozdulás szabályozás  ...........................................................................  172
4.1.2. Erőszabályozá  ................................s.........................................................  172
```

### 4. `Adrian-Newey-How-to-Build-a-Car.pdf` (446 oldal, 9.39 MB)

```text
COPYRIGHT
HarperCollinsPublishers
1 London Bridge Street
London SE1 9GF
www.harpercollins.co.uk
First published by HarperCollinsPublishers 2017
FIRST EDITION
Text and illustrations © Adrian Newey 2017
Cover layout design © HarpercollinsPublishers 2017
Cover illustrations © Adrian Newey 2017
A catalogue record of this book is available from the British Library
Adrian Newey asserts the moral right to be identiàed as the author of this work
---
CONTENTS
COVER
TITLE PAGE
COPYRIGHT
PROLOGUE
ON THE GRID
CHAPTER 1
CHAPTER 2
CHAPTER 3
CHAPTER 4
CHAPTER 5
CHAPTER 6
CHAPTER 7
Turn One
HOW TO BUILD A MARCH 83G
CHAPTER 8
CHAPTER 9
CHAPTER 10
CHAPTER 11
CHAPTER 12
Turn Two
HOW TO BUILD A MARCH 86C
CHAPTER 13
CHAPTER 14
CHAPTER 15
CHAPTER 16
CHAPTER 17
CHAPTER 18
CHAPTER 19
CHAPTER 20
CHAPTER 21
Turn Three
HOW TO BUILD AN 881
CHAPTER 22
CHAPTER 23
CHAPTER 24
CHAPTER 25
CHAPTER 26
CHAPTER 27
CHAPTER 28
CHAPTER 29
CHAPTER 30
Turn Four
HOW TO BUILD AN FW14
CHAPTER 31
CHAPTER 32
CHAPTER 33
CHAPTER 34
CHAPTER 35
CHAPTER 36
CHAPTER 37
Turn Five
HOW TO BUILD AN FW16
CHAPTER 38
CHAPTER 39
CHAPTER 40
CHAPTER 41
CHAPTER 42
CHAPTER 43
CHAPTER 44
CHAPTER 45
CHAPTER 46
CHAPTER 47
CHAPTER 48
Turn Six
HOW TO BUILD AN FW18
CHAPTER 49
CHAPTER 50
CHAPTER 51
Turn Seven
HOW TO BUILD AN MP4 13
```

### 5. `Chassis Engineering  Конструирование шасси (Adams H.) (Z-Library).pdf` (142 oldal, 92.68 MB)

```text
,­
BODY ROLL
I
f ,t, ~:;,~~"
WHEEL
AOUNTING
:UAFACE
,,~\-'\E'E.Lep..5E.
GH1' Ol51RIBUilON
rnoNT1R€.AR \NE.\
BY HERB ADAMS
\/ v
---
Contents
INTRODUCTION
VI
1
1 '-IRE CHARACTERISTICS
2 WEIGHT DISTRIBUTION & DYNAMICS
6
13
3 ROLL ANGLE & ROLL FORCE DISTRIBUTION
19
4 BUSHINGS & DEFLECTIONS
25
5 SPRINGS & SHOCKS
37
6 TYPES OF FRONT SUSPENSION
43
7 FRONT SUSPENSION DESIGN
8 BUILDING A FRONT SUSPENSION
55
9 LIVE AXLE REAR SUSPENSION DESIGN
60
10 INDEPENDENT REAR SUSPENSION DESIGN
73
11 BUILDING REAR SUSPENSIONS
79
12 FRAME DESIGN
85
94
13 BUILDING A FRAME
14 AERODYNAMIC DOWNFORCE
98
15 ROTATING INERTIA
106
110
16 VEHICLE TESTING & TUNING
126
INDEX
INTRODUCTION
T some he purpose of the of this v chassis book is engineering to explain
aspects related to the design, build
and testing of high performance auto­
mobiles. One area of race car performance that
still seems difficult to explain is suspension and
handling. Although many enthusiasts can tell
you what changes will produce what results,
they may not be able to tell you why these
changes produce these results . In order to
understand the whys of suspension and han­
dling, you need to study the physics involved.
Since not all enthusiasts have an engineering or
physics background , this book will attempt to
discuss suspensions and handling in terms the
layperson can understand .
Good handling could be described as going
around corners faster while improving driver
control. Suspensions are involved in the han­
dling equation because they control how the
tires work against the track.
Because the tires are the only
link between the car and
vi
age mechanical skills should be able to make
significant improvements in the cornering per­
formance of their car, regardless of the type or
application, be it street, circle track or road rac­
ing. Because of the many different types of vehi­
cles and racing applications, it would be nearly
impossible to do a true "how-to" book. The idea
is to present the information in a universal man­
ner, so it can be applied to suit any need.
The information contained in this book was
```

### 6. `Competition_Car_Suspension.pdf` (263 oldal, 44.59 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 7. `Copy of TUE_VehicleDynamics_4L150_2014_v1.pdf` (123 oldal, 6.85 MB)

```text
Vehicle Dynamics 4L150
Eindhoven University of Technology
Mechanical Engineering - Dynamics & Control
Dr. Ir. I.J.M. Besselink
lecture notes 2014
F
y2
F
y1
r
α
1
---
Contents
1. Introducing Vehicle Dynamics ................................. 4
Vehicle dynamics ................................................................................ 5
Vehicle motions .................................................................................. 9
Tyre forces/moments ........................................................................ 20
2. Single track vehicle model ..................................... 27
Equations of motion .......................................................................... 28
Steady-state cornering ...................................................................... 31
Dynamics .......................................................................................... 44
3. Validation of the single track vehicle model .......... 53
Vehicle tests ..................................................................................... 54
Tyre relaxation effects ....................................................................... 65
Handling diagram .............................................................................. 71
4. Assessment of tyre characteristics ........................ 84
Force and Moment testing ................................................................ 88
Sign conventions ............................................................................ 117
5. The brush tyre model ........................................... 120
Tyre modeling in general ................................................................ 121
Pure side slip .................................................................................. 127
Pure longitudinal slip ....................................................................... 136
Combined slip ................................................................................. 140
Limitations/enhancements .............................................................. 145
6. The Magic Formula .............................................. 148
Tyre models in full vehicle simulations ............................................ 149
Magic Formula basics ..................................................................... 153
Practical aspects ............................................................................. 177
Rolling resistance ........................................................................... 180
7. Two track vehicle model including body roll ........ 184
Effective axle characteristics ........................................................... 185
The roll centre ................................................................................. 195
Roll-axis vehicle model ................................................................... 199
8. Two track vehicle model validation ...................... 214
MATLAB/Simulink model development ........................................... 215
Validation ........................................................................................ 218
Braking ........................................................................................... 231
VEHICLE DYNAMICS 4L150
20141111
3
© TUE/W/Dynamics & Control
1. Introducing Vehicle Dynamics
contents:
• introduction to vehicle dynamics
• equations of motion
• forces acting on the vehicle
• tyre behaviour basics
VEHICLE DYNAMICS 4L150
20141111
4
© TUE/W/Dynamics & Control
Vehicle dynamics
study of vehicle behaviour (motions, vibrations) for
various driving conditions
subjects:
• “ride”, e.g. comfort on uneven roads
• “handling”, e.g. response to steering inputs
• (dynamic) stability, e.g. vehicle roll-over
VEHICLE DYNAMICS 4L150
20141111
5
consequences:
• shift towards “virtual prototyping”:
computer simulations are becoming an integral
part of the design process.
• introduction of very sophisticated control
systems to improve vehicle behaviour
© TUE/W/Dynamics & Control
relevant vehicle components:
• suspension
• steering system
• braking system
• tyres
```

### 8. `Diplomaterv_Szűcs Gergely - Formula versenyautó futóműparamétereinek meghatározása.pdf` (191 oldal, 17.09 MB)

```text
SZŰCS GERGELY
DIPLOMATERV
BUDAPESTI MŰSZAKI ÉS GAZDASÁGTUDOMÁNYI EGYETEM
GÉPÉSZMÉRNÖKI KAR
MŰSZAKI MECHANIKAI TANSZÉK
DIPLOMATERVEK
ii
BUDAPESTI MŰSZAKI ÉS GAZDASÁGTUDOMÁNYI EGYETEM
GÉPÉSZMÉRNÖKI KAR
MŰSZAKI MECHANIKAI TANSZÉK
SZŰCS GERGELY
DIPLOMATERV
---
TARTALOMJEGYZÉK
Jelölések jegyzéke ................................................................................................................... xiii
1. Bevezetés ................................................................................................................................ 1
1.1. A Formula Student ......................................................................................................... 1
1.2. Célkitűzések ................................................................................................................... 3
1.3. Az FREC-005 alapkoncepciója...................................................................................... 3
1.3.1. Hajtás, futómű: ..................................................................................................... 3
1.3.2. Váz ........................................................................................................................ 5
1.3.3. Elektronika ............................................................................................................ 5
1.4. Áttekintés ....................................................................................................................... 6
2. A gumiabroncs ........................................................................................................................ 7
2.1. A gumiabroncs tulajdonságai ......................................................................................... 7
2.1.1. Erő, nyomaték, kúszás (slip) ................................................................................. 7
2.1.2. A normálerő hatása  ............................................................................................. 10
2.1.3. A kerékdőlés hatása  ............................................................................................ 11
2.1.4. Kombinált eset .................................................................................................... 12
2.2. Versenygumi kiválasztása ............................................................................................ 14
2.2.1. Az összehasonlítási szempontok ......................................................................... 16
2.2.2. A kiválasztás lépései ........................................................................................... 17
3. Alapvető paraméterek hatása a köridőr e.............................................................................. 21
3.1. A modell felépítése ...................................................................................................... 22
3.2. A szimuláció eredményei ............................................................................................. 23
4. Tengelytáv, nyomtáv ............................................................................................................ 27
4.1. Szabályzat .................................................................................................................... 27
4.2. Más csapatok adatai (FSG 2011-2014) ........................................................................ 27
4.3. Tengelytáv, nyomtáv méretének hatása az autó menettulajdonságaira ....................... 28
4.4. Tengelytávot befolyásoló tényezők................................ ............................................. 30
4.4.1. Stabilitás ............................................................................................................. 30
ix
4.4.2. Hosszanti átterhelődés ......................................................................................... 33
4.4.3. Helykihasználás a pályán .................................................................................... 36
4.5. Nyomtávot befolyásoló tényező................................k ................................................. 37
4.5.1. Tilt test................................................................................................................. 37
4.5.2. Oldalirányú átterhelődés ..................................................................................... 37
4.5.3. Helykihasználás a pályán .................................................................................... 40
4.6. Súlypontmagasság és inercia hatása ............................................................................. 41
4.6.1. Súlypontmagasság ............................................................................................... 41
4.6.2. Legyező inercia –y aw inertia ............................................................................. 44
4.7. Döntési mátrix, tengelytáv és nyomtáv véglegesítése .................................................. 47
5. További járműdinamikai vizsgálatok – MRA moment method................................ ............ 49
5.1. A modell matematikai felépítése .................................................................................. 51
5.1.1. Az modell geometriai paraméterei ...................................................................... 52
5.1.2. A kerekeken ébredő erők ..................................................................................... 53
5.1.2.1. Normálerők...................................................................................................54
5.1.2.2. Kúszási szögek ............................................................................................. 54
5.1.3. Az oldalgyorsulás és szöggyorsulás felírása ....................................................... 56
5.1.4. A számítás numerikus úton ................................................................................. 56
5.2. A különböző paraméterek összehasonlítása MMM diagram segítségével  ................... 57
6. Motor nyomaték- és teljesítményigény felmérése motorválasztáshoz ................................. 61
6.1. Az oldalirányú átterhelődés esete ................................................................................. 61
6.2. Az hosszirányú átterhelődés esete ................................................................................ 62
6.3. A hossz-, illetve oldalgyorsulás kombinált esete ......................................................... 63
7. Futóműkinematika ................................................................................................................ 65
7.1. Csapgeometria .............................................................................................................. 65
7.1.1. Kormánylegördülési sugár (Scrub) ..................................................................... 66
7.1.2. Utánfutás (Caster) ............................................................................................... 68
7.1.3. Csapdőlés (KPI)  .................................................................................................. 69
7.1.4. Csap hátradöntés (Caster Angle) ......................................................................... 70
7.2. Kormányzás .................................................................................................................. 72
7.2.1. Pro Ackerman – Anti ackerman .......................................................................... 72
x
7.2.2. Kerékösszetartás, Önkormányzás ....................................................................... 74
7.3. Lengőkarok .................................................................................................................. 76
7.3.1. A kettős keresztlengőkaros futómű felépíté ................................se .................... 78
7.3.2. A lengőkarhosszok és bekötési pontok hatása az autó menettulajdonságaira .... 79
7.3.2.1. Instant center (IC) ........................................................................................ 79
7.3.2.2. Roll Center (RC) .......................................................................................... 81
7.3.2.3. Pitch Center (PC) ......................................................................................... 89
7.4. A csapgeometria és bekötési pontok meghatározása ................................................... 91
7.4.1. A program kiválasztása ....................................................................................... 91
7.4.2. Csapgeometria megtervezése .............................................................................. 93
```

### 9. `Effect of ackermann steering on performance.pdf` (22 oldal, 2.82 MB)

```text
Vehicle System Dynamics
International Journal of Vehicle Mechanics and Mobility
ISSN: 0042-3114 (Print) 1744-5159 (Online) Journal homepage: https://www.tandfonline.com/loi/nvsd20
The effect of Ackermann steering on the
performance of race cars
M. Veneri & M. Massaro
To cite this article: M. Veneri & M. Massaro (2020): The effect of Ackermann steering on the
performance of race cars, Vehicle System Dynamics, DOI: 10.1080/00423114.2020.1730917
To link to this article:  https://doi.org/10.1080/00423114.2020.1730917
Published online: 20 Feb 2020.
Submit your article to this journal
Article views: 14
---
ABSTRACT
While several papers dealing with the kinematic of mechanisms
that approximatethe well-knownAckermann steeringare available,
apparently there are no contributions related to the effect of Ack-
ermann steering on vehicle performance. This work focuses on the
effect of Ackermann steering and parallel steering on the perfor-
mance of a racing car, after a discussion on the different definitions
of Ackermannsteeringratioavailableintheliterature.Three scenar-
ios are considered: steadyturning, slalom anda circuit lap. Nonlinear
optimal control techniques are employed to assess the maximum
performance. AFormulaSAEcarmodelisusedandvalidated against
experimental data in acceleration, steady turning and slalom. Then
the same model is employed to investigate the effect of different
steering layouts.
ARTICLE HISTORY
Received 16July 2019
Revised7 December 2019
Accepted 11 February 2020
KEYWORDS
Ackermann steering;parallel
steering; minimum time; race
car; optimisation;optimal
control; car dynamics
1. Introduction
In 1759, Erasmus Darwin proposed a novel carriage steering mechanism based on steer-
ing each wheel rather than the entire front axle – the common practice at the time. This
novel system improves comfort and safety and, due to the larger steering angle of the inner
tyre, promotes a lower tyre scuffing [ 1,2]. A few years later, the same idea was proposed
in G. Lankensperger and patented by R. Ackermann in 1818. In 1878, C. Jeantaud pro-
posed a four-bar linkage mechanism that approximates the Darwin’s (or Ackermann’s)
steering geometry [2–4]. Nowadays different linkages are usually employed, whose char-
acteristics are often compared against the Ackermann in terms of angle differences, angle
ratios, etc. The Ackermann steering system is discussed in most vehicle dynamics books,
see e.g. [2,5–8]. It is also well known that the exact Ackermann steering may not be the
ideal steering in many scenarios – indeed it was developed under the assumption of zero
tyre slippage, which is not the case realised unless very low speeds are considered.
There are several contributions in the literature related to mechanisms capable of
approximating the Ackermann steering geometry. In [9], the first analytical design of a
planar Ackermann linkage is devised. The synthesis equations of a four-bar linkage are
combined with the desired steering characteristics of the vehicle through an approximated
CONTACT M.Massaro
matteo.massaro@unipd.it
© 2020 Informa UK Limited, trading as Taylor & Francis Group
2
M. VENERIAND M.MASSARO
relationship. In [10], the effect of the error related to the Ackermann steering approxima-
tion is investigated in relation to the tyre wear measured in trucks. More recently, in [ 11]the
optimisation of an Ackermann linkage is carried out, together with the analysis of different
target functions and the related parametric analysis. In [12], a novel Ackermann steering
definition is proposed, with the aim of enhancing the Jeantaud approximation by includ-
ing the effect of the steering tie-rod. The cornering performance of a four-wheel-steering
vehicle model with independent front steering system is evaluated in [13]. At low lateral
accelerations, an Ackermann steering is deemed optimal, while at high lateral accelerations
the outer wheel steering may need to be increased to enhance the cornering performance.
The aim of this work is (i) to summarise and compare the most widespread definitions
of Ackermann steering ratio reported in the literature and (ii) to assess the effect of such
ratios on the performance of a race car. An FSAE car model is employed. Such model is
validatedagainsttheroadtests andthenusedtoassessthe performanceofthe Ackermann
steering, parallel steering and baseline steering configurations. A nonlinear optimal control
approach is employed to assess the maximum performance. Under this framework, the
driver has perfect knowledge of the vehicle, tyre and road characteristics and is thus capable
of reaching the physical limits. The nonlinear optimal control approach to the maximum
performance of vehicles has been extensively discussed in the literature [2,14–30].
This work is organised as follows. In Section 2, different definitions of Ackermann
steering ratio reported in the literature are summarised and compared. In Section3,the
numerical vehicle and tyre models employed in this study are described and the related
equations are reported. In Section 4, the nonlinear optimal control problem is built. In
Section 5, the validation of the model against the road tests is shown. In Section 6,the
effect of steering on the performance of the race car is investigated.
2. Steering geometrydefinitions
The terms ‘Ackermann steering’ or ‘Ackermann geometry’ refer to the
```

### 10. `Engineer to Win Understanding Race Car Dynamics (Carroll Smith) (Z-Library).pdf` (268 oldal, 152.6 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 11. `Ezt_majd_a_programhoz_nezzem_meg.pdf` (81 oldal, 3.78 MB)

```text
Development of Kinematic Analysis
Methods for Spatial Multi-link Road
Vehicle Suspensions
Master’s thesis in Automotive Engineering and Applied Mechanics
RON GEORGE
SIDHANT RAY
Department of Mechanics and Maritime Sciences
CHALMERS UNIVERSITY OF TECHNOLOGY
otebGorg, Sweden 2018
MASTER’S THESIS IN AUTOMOTIVE ENGINEERING AND APPLIED MECHANICS
Development of Kinematic Analysis Methods for Spatial Multi-link Road
Vehicle Suspensions
---
Abstract
The fast moving, globalized vehicle industry has put extreme pressures to be able to develop new vehicles at a
quicker rate while still being able to keep a high quality of the product. This has made the need for complete
understanding of vehicle systems more important while having easy to use tools to make decisions crucial to be
able to perform efficiently in this market.
The focus of this thesis is to find and compare various methods of analyzing complex spatial multi-link
suspensions and to get a better understanding of these. It also looks into the various parameters of suspension
design that affect vehicle dynamic behaviour. These parameters are studied and methods to analyze them
for spatial suspension are discussed. The differences between planar suspensions and spatial suspensions in
analysis methods are also reviewed. Instantaneous Screw axis is an important concept that is explained and
used to understand the behaviour of the spatial suspension and its complex three dimensional motion. The
instantaneous screw axis for the chassis is also considered in a specific case.
Basic graphical methods based on Kennedy’s theorem are applied for simple planar suspension analysis
and to find the roll center. It is found that these simple methods cannot be used for spatial suspensions which
do not have a motion in one plane. Thus, ∆ Y / ∆ Z method, Virtual Position Method and Screw Axis Offset
Method are found to be accurate methods to find the roll centers for these types of suspensions. They all give
the value for the roll center which is defined as Moment Center (MC) of the chassis in this thesis and a force
passing through it does not rotate the chassis. These methods define the spatial motion of the suspensions in a
plane (wheel planes) for analysis. The Screw Axis Offset Method gives a clear understanding and reasoning for
the differences of the roll center in spatial suspensions compared to one that can be erroneously found through
approaches similar to those used in planar methods. These are also verified using various multibody models
and a model of a production vehicle suspensions.
Finally the instantaneous screw axis for a chassis is also looked into in brief. The instantaneous screw
axis of the chassis with and without steering input is studied and a difference in instantaneous screw axis
between the two is found.
Keywords: multi-link, suspension, screw axis, spatial suspension, instant screw theory, kinematics, roll center,
instantaneous center, Arnold Kennedy theorem, suspension design
i
ii
Acknowledgements
First of all we would like to thank our supervisors at the Department of Mechanics and Maritime Sciences,
Chalmers University of Technology, Prof. Mathias Lidberg, Division of Vehicle Engineering and Autonomous
Systems and Prof. Peter Folkow, Division of Dynamics, who have supported us on a daily basis throughout the
entire project.
We would also like to thank Jan Hellberg at CEVT AB, Jonas Alfredsson at DsenseD Technology AB
and Gunnar Olsson at AF ̊ Automotive AB for their guidance and invaluable suggestions. The superb image
representing MSC Adams Car model of rear subframe and suspension system has also been provided by Jan.
We would like to express our sincere gratitude to administrators and non-teaching staffs at VEAS division,
Chalmers University of Technology in providing us a better work place.
We are also grateful to Prof. Bengt Jacobson for granting us opportunity for poster presentation at the
SVEA seminar, Model Fidelity for Vehicle Motion Predictions, held in Johanneberg Science Park, Gothenburg.
Finally, we are fortunate to meet our hearty colleagues at VEAS project room catering to explore an efficient
work-life balance.
iii
iv
Nomenclature
List of Symbols
α
∆ F zi
δ
δl
δr
s ̇
γ
̊
̇i
ω
pl r
n
ωb
a
e x
e y
e z
F
I
L
o
p
r
r IA
```

### 12. `feismo.com-carroll-smith-tune-to-win-pr_e2978ca1e01197472abb1475edee155f.pdf` (174 oldal, 16.82 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 13. `gecimeleg.pdf` (103 oldal, 13.09 MB)

```text
Eindhoven University of Technology
MASTER
Design and analysis of a multi-link suspension for a 4WD Formula Student racing car
Rensen, B.
Award date:
2019
Link to publication
Disclaimer
This document contains a student thesis (bachelor's or master's), as authored by a student at Eindhoven University of Technology. Student
theses are made available in the TU/e repository upon obtaining the required degree. The grade received is not published on the document
as presented in the repository. The required complexity or quality of research of student theses may vary by program, and the required
minimum study period may vary in duration.
---
Abstract
Most racing cars, and a range of premium passenger cars, are equipped with an independent double
wishbone suspension. A more complex extension of the double wishbone suspension is the multi-link or
5-link suspension. This type of suspension offers more kinematic freedom and flexibility, which could re-
sult in improved packaging and setup advantages. However, due to the lack of expertise and complexity,
the multi-link suspension is seldom used for racing purposes.
The goal of this research project is to design a multi-link suspension aiming to improve performance,
handling and driver feedback of a Formula Student race car. Formula Student is a yearly international
competition for student teams from around the world, in which they compete with self built race cars.
University Racing Eindhoven is participating for the fourteenth time this season. In the past a couple of
URE vehicles where equipped with a multi-link suspension design. Due to lack of proper knowledge and
experience of the multi-link layout, a double wishbone is used for the last six years. The emphasis of
this thesis is on the review and analyzes of a multi-link. To fulfill this objective, a multi-link suspension
is designed and compared with the current double wishbone layout of the URE13 vehicle.
The performance of a vehicle depends on the suspension kinematics and characteristics. An impor-
tant aspect is the kinematic behavior of the front and rear suspension when a steer or bump motion
is applied. To analyze the suspension kinematics a multi-body model is created using matlab and
simulink software. For a given set of vehicle parameters, suspension hard-points and suspension layout,
the relevant kinematics are determined. The kinematic model is also able to identify critical collision
points for the complete steer and bump range. A second kinematic model is used to investigate the influ-
ence of mechanical free-play on the kinematics for different load cases, such as concerning, braking and
bump. This model is also used to analyze the steering moment for various levels of lateral acceleration
and steering angles.
The development of a new multi-link suspension is accomplished by iteratively optimizing the location
of the suspension hard-points and overall layout. Based on the kinematic results a new design for the
front and rear suspension is obtained. In this thesis report only the final multi-link design is reviewed,
a detailed description of the iterative process is not treated. In comparison with a double wishbone
suspension layout the multi-link offers more optimization possibilities. Due to the virtual steering axis
of a multi-link layout, the kingpin axis can have almost any orientation and position. As result, the
suspension kinematics are less restricted by the packaging of the in-wheel motors. The main advantage
of a multi-link suspension is the reduction of unwanted effects due to suspension play and compliance.
The change in toe and camber angle, due to this suspension play and compliance can be reduced or even
eliminated. This results in better driving performance and handling. However, the complexity and extra
development time can be a limiting factor for the selection of a multi-link, instead of a double wishbone
suspension.
TU/e Mechanical Engineering
iii
Sign conventions
For the definition of vehicle cordinates and suspension kinematics, a sign convention is required. It is
beneficial to distinguish the movements of a vehicle and tire based on the degrees of freedom. In order
to have a clear and explicit coordinate system the ISO 8855 [1], respectively DIN 70000, sign convention
is used throughout this thesis report.
0.1
Vehicle coordinate system
Since the motion of the wheel and the suspension links are related to the motion of vehicle body,
most vehicle suspensions are usually designed on the assumption that the vehicle body is rigid. The
translational motions of the vehicle are defined using a vehicle fixed and right-handed orthogonal axis
system. The base of the body fixed x-y-z vehicle coordinate system is located at the center of gravity
of the vehicle, see Figure 1. The x-axis is parallel to the longitudinal plane of symmetry of the vehicle,
pointing in the driving direction. The corresponding rotation around the x-axis is defined as the roll
angle φ. The y-axis is perpendicular to the driving direction and parallel to the road plane, pointing to
the left. Rotation around the y-axis is defined as the pitch angle θ. The z-axis is pointing upwards and
normal to the road surface. Rotation around the z-axis is described by the yaw angle ψ.
z
Driving direction ψ
trear
hCG
tfront
lwheelbase
y
θ
φ
x
Figure 1: Vehicle coordinate system, ISO 8855 / DIN 70000 sign convention.
The point where the tire has contact with the road surface is defined as the tire contact point. The
wheelbase lwheelbase, front track-width tfront and rear track-width trear are prescribed by the distances
between the four individual tire contact points. The wheelbase lwheelbase is characterized by the distance
along the x-axis, between the front and rear axle. The front track-width tfront and rear track-width
trear are prescribed by the distance in y-direction, between the centers of both front, or rear, tire contact
points. The center of gravity height hCG is defined as the vertical distance normal to the road plane,
between the road surface and center of gravity location of the vehicle.
```

### 14. `gecimeleg_v2.pdf` (100 oldal, 4.87 MB)

```text
Developmentandanalysis
ofamulti-linksuspension
forracingapplications
W. Lamers
DCT 2008.077
Master’s thesis
Coach:
dr. ir. I.J.M.Besselink (Tu/e)
Supervisor:
Prof. dr. H.Nijmeijer (Tu/e)
Committeemembers: dr. ir. R.M.vanDruten (Tu/e)
ir. H.Vun(PDE Automotive)
---
Abstract
University teams from around the world compete in the Formula SAE competition with prototype
formula vehicles. The vehicles have to be developed, build and tested by the teams. The University
Racing Eindhoven team from the Eindhoven University of Technology in The Netherlands competes
with the URE04 vehicle in the 2007-2008 season. A new multi-link suspension has to be developed
to improve handling, driver feedback and performance.
Tyres play a crucial role in vehicle dynamics and therefore are tyre models fitted onto tyre measure-
mentdata suchthat theycanbe usedto chosethetyre withthe bestcharacteristics, andtodevelop the
suspension kinematics of the vehicle.
These tyre models are also used for an analytic vehicle model to analyse the influence of vehicle pa-
rameters suchas itsmass and centre of gravityheighttodevelopadesignstrategy. Loweringthecentre
of gravityheightisnecessarytoimprove performance during cornering and braking.
The development of the suspension kinematics is done by using numerical optimization techniques.
The suspension kinematic objectives have to be approached as close as possible by relocating the sus-
pension coordinates. The most important improvements of the suspension kinematics are firstly the
harmonization of camber dependant kinematics which result in the optimal camber angles of the
tyres duringdriving. The suspensionis designed to have a steady ride height during cornering which
causes the suspension to operate in the intended region. The driver feedback is improved by means
of the suspension kinematicsand steering wheel forces. The vehicle characteristics are validated with
a dynamic vehicle model.
Reference: vehicledynamics,kinematicsuspensiondesign,tyremodels,multi-bodyvehiclemodels,numerical
optimization
ii
Preface
The last challenge of my study is the master’s thesis. After careful consideration about the thesis
subject, I started late 2006 with the development of a racing suspension for the University Racing
Eindhoven team. It is a real challenge to design the complete vehicle dynamic characteristics of a
vehicle, one which is not easy to find externally. And even so important: the design will be build and
tested inpractisewhichgivesacomplete picture of the design proces.
The first choice in the proces was to analyse tyre behaviour. Mainly because the tyres are a very fun-
damental aspect of vehicle dynamics. I did this partly at the Automotive department of TNO which is
locatedinHelmond,theNetherlands. HereIhadtheopportunity tofitthetyremeasurement dataon
the latest tyre model of TNO Automotive: Delft-Tyre. Therefore I want to thank Antoine Schmeitz for
helping me doing this.
The next subject was to analyze the steady state vehicle behaviour of a racing vehicle and to find out
what the influence of basic vehicle parameters is on the vehicle performance. It appeared to be quite
anextensivejob, butaveryusefulone. Thelastandmajorpartofthethesiswastodesignthesuspen-
sionitself. Thiswasareallyinterestingsubject. WhenIlookbacktothethesisIhavetosaythatIhad
a very pleasant time doing this, while working in a truly unique environment: the University Racing
Eindhoven team!
Then I want to thank the people who have helped and supported me during my master’s thesis. Igo
Besselink for his theoretical input and coaching, Henk Nijmeijer for his supervising role, Roell van
Druten and Hans Vun for participating in the committee and the University Racing Eindhoven team
where I could fulfill this challenge. Than I want to thank my family for their support and finally my
girlfriend Patricia van Dongen for her support, patience and the corrections she suggested for this
report.
Willem-Jan Lamers, May 2008
iii
Contents
Abstract
ii
Preface
iii
Sign conventions and symbols
1
1
Introduction
1.1 Background . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
1.2 Objectiveandthesisoutline . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5
5
6
2 Modeling a racing tyre
2.1 Introduction . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2.2 Tyremeasurementdata . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2.3 Fittingthemeasurementdata . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2.4 Validationofthetyremodel . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2.5 Tyrechoice . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
8
8
9
```

### 15. `ilide.info-claude-fss-1-w-methodology-for-formula-student-suspension-kinematics-design-pr_1a5e789ca7c974926834466ef7a92a93.pdf` (55 oldal, 3.05 MB)

```text
Kinematics Modeling
For Formula Student Car Design
FS Symposium Gyor, HU    31 March 2015
FS Symposium Gyor, HU 31 March 2015                                                                  Kinematics Modeling   1
Step by Step Suspension Kinematics Design
• Guidelines to determine:
1. Wheelbase and Tracks
2. Scrub Radius and Mechanical Trail
3. Caster angle and KPI Angle
4. Outboard pickup points
5. Front view VSAL, front view IC height, roll center height
6. Side view VSAL, side view IC height, pitch center height
7. Inboard wishbone pickup points
8. Steering Rack position, inboard and outboard toe link position
FS Symposium Gyor, HU 31 March 2015                                                                  Kinematics Modeling   2
Kinematics Modeling
1. wheelbase and Front and Rear Track
Things to consider:
1.  Inertia
2. Circuit
3. Driver Skills
4. Tire Characteristics
5. Rules
6. Weight Target
7. Roll over
FS Symposium Gyor, HU 31 March 2015                                                                  Kinematics Modeling   3
Chassis Measurements
Double A-Arm – Inertia of Dampers
￿￿￿￿￿￿=4×3￿×1.3 [] 2 2
=20.3 [￿.] 2
FS Symposium Gyor, HU 31 March 2015                                                                  Kinematics Modeling   4
Chassis Measurements
McPherson- Inertia of Dampers
￿￿￿￿￿￿=4×3[￿]×1.612 2[] 2
=31.2 [￿.] 2
54% more inertia!
In this example, we assumed the damper’s weight to be
the same for a pushrod or McPherson actuation. The
McPherson damper are generally heavier!
FS Symposium Gyor, HU 31 March 2015                                                                  Kinematics Modeling   5
NSM and Engine Contribution to Yaw MOI
b=732mm a=793mm
FS Example
Engine
CG
δeng
. - CG
Wheelbase=1525mm
δeng. -200 CG.0 mm
NSM 9.0 kg
Engine Mass 50.0 kg
Distance To Front NSM 1.0 m
Distance To Rear NSM 0.9 m
Contri buti on to the  Yaw Ine rti a of  1 Front NSM
Contri buti on to the  Yaw Ine rti a of  1 Re ar NSM
Contri buti on to the  Yaw Ine rti a of  ALL 4 NSMs
Contri buti on to the  Yaw Ine rti a of  the  Engi ne
8.4
7.1
30.9
2.0
kg*m^2
kg*m^2
kg*m^2
kg*m^2
FS Symposium Gyor, HU 31 March 2015                                                                  Kinematics Modeling   6
Track Rear = 1000mm
Track Front = 1100mm
Kinematics Modeling
2. Caster Trail and Scrub Radius
Inclination/KPI
Angle
Caster
Angle
Vertical Axis
```

### 16. `Milliken_&_Milliken_-_(1995)_-_Race_Car_Vehicle_Dynamics.pdf` (465 oldal, 83.13 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 17. `MMT-5link-2002.pdf` (19 oldal, 0.39 MB)

```text
Mechanism and Machine Theory 37 (2002) 815–832
www.elsevier.com/locate/mechmt
Synthesis and analysis of the five-link rear suspension
system used in automobiles
P.A. Simionescu *, D. Beale
Department of Mechanical Engineering, Auburn University, 202 Ross Hall, Auburn, Al 36849, USA
Abstract
The paper deals with the optimum kinematic synthesis and analysis of the five-link independent sus-
pension system (also known as ‘‘multilink’’ suspension, mechanism commonly symbolized 5S–5S). The
synthesis goal is fulfilling a minimum variation of the wheel track, toe angle and camber angle during
jounce and rebound of the wheel. Two solutions obtained by synthesis are analyzed and compared to an
existing solution, and the displacement, velocity and acceleration of the wheel carrier relative to the car
body are determined, together with the variation of the momentary screw axis and the rear axle roll-center
height. Both the kinematic synthesis and the analysis are performed in a simplified, easy to program
manner, using a fictitious mechanism that has all the links dismounted from their joints.
 2002 Elsevier Science Ltd. All rights reserved.
Keywords: Rigid body guidance; Suspension linkage; Constraint equations; Optimization algorithm
1. Introduction
The five-link suspension mechanism was first introduced by Deimler-Benz on their W201 and
W124 series under the name ‘‘multilink suspension’’ (Fig. 1a). Ever since has been successfully
implemented both in independent suspension systems and in rear axle guiding mechanisms by
many automobile manufacturers. Due to the larger number of design parameters, it has the ca-
pability of fulfilling better the complex kinematic and dynamic requirements imposed on sus-
pension systems of today’s automobiles. It is however much more difficult to synthesize than any
other suspension mechanism, due to its general spatial configuration. In case of multilink front
suspension, the design problem is even more complex due to the fact that the kingpin is a virtual
*Corresponding author. Tel.: +1-334-844-5867; fax: +1-334-844-5865.
E-mail addresses: pasimi@eng.auburn.edu (P.A. Simionescu), dbeale@eng.auburn.edu (D. Beale).
0094-114X/02/$ - see front matter  2002 Elsevier Science Ltd. All rights reserved.
PII: S0094- 114X(02)00037-X
816
P.A. Simionescu, D. Beale / Mechanism and Machine Theory 37 (2002) 815–832
Fig. 1. Multilink independent suspension mechanism (a) and its kinematic diagram (b).
one [1,2] corresponding to the momentary screwaxis of the wheel carrier performing the steering
motion relative to the chassis.
The rear independent wheel or axle guiding mechanism(s) are, in the sense of mechanism
theory, spatial motion generators (also known as rigid body guidance mechanisms). Research on
motion generators synthesis and analysis has been carried out on both abstract and applied
mechanisms by many researchers in the past. A general formulation of the mechanism synthesis
problemfor path,function andrigid bodyguidance basedon optimization techniquesis proposed
by Aviles et al. [3]. According to the authors, a global error function to be minimized is defined as
a weighted-sum of some local error functions, previously minimized with respect to the Cartesian
coordinates of the ‘‘basic points’’ of the mechanism. The so-called basic points are the centers of
the joints and the points of the links required to generate certain paths throughout the working
range of the mechanism. Although the method is general in its formulation, the main disad-
vantagelays in thelarge number of variables required todefine the objective function, aswell as in
not including the ground joint coordinates among the design parameters.
An extension of the approach of Aviles et al. to the synthesis of spatial linkages is given by
Jimenez et al. [4]. However, the main drawback of an excessive number of design variables re-
quired in formulating the synthesis problem was maintained. In the example presented of syn-
thesizing a 5S–5S suspension mechanism for only three prescribed positions of the wheel carrier,
an objective function of 64 variables was defined.
Suh [5] synthesized a double-wishbone suspension mechanism (an RSSR-SS spatial motion
generator), which can be considered a particular embodiment of the five-link suspension [1], in a
mixed approach, with two finite and instantaneous exact positions, using displacement matrices
and constraint equations.
A combination of exact and approximate synthesis is performed by Sandor et al. [6] for the
same RSSR-SS motion generating mechanism. The authors considered part of the positions
imposedto thewheel carrieras exactpositions and solvedthe correspondingset of equations.The
free choices in these equations were further considered design variables in an objective function,
penalized with the conditions of avoiding branching, achieving correct sequence of prescribed
positions and observing the shortest and longest links to be within prescribed limits in the re-
maining imposed positions.
P.A. Simionescu, D. Beale / Mechanism and Machine Theory 37 (2002) 815–832
817
The method detailed in the present paper for kinematic synthesis of the 5S–5S rigid body
guidance mechanism considers the guided body (the wheel carrier) released from its joints and
movinginsuccessive positionsalongtheideal trajectory.The synthesisproblem thusbecomes that
of finding the joint disposition for which the distances between the homologous released joints
(the pair joints that in the real mechanism are connected by binary links) vary as little as possible.
Essentially this is a numerical implementation of the finite-position spatial theory of kinematic
synthesis the object of which is determining those points which lie on special loci: spheres, cyl-
inders, circles, lines, etc. [7–9].
The same approach of considering the wheel carrier released from its joints was applied for
displacement analysis of the same mechanism. The interested reader can find this procedure di-
```

### 18. `MPhil_EJ_Goodman_2009_reduced.pdf` (230 oldal, 55.92 MB)

```text
Race Car Vehicle Dynamics & Design
Applied to Formula Student
Aston University
May 2009
Edward James Goodman
Master of Philosophy
Acknowledgements
David Smith has been running the Formula Students project at Aston University since 2001. His
tireless dedication to promoting the project within Aston University, securing funding and
ensuring its future has given many students the opportunity to get involved firsthand in
motorsport. His support, technical advice and hard work have been key to the knowledge and
enjoyment gained by everyone involved. The Formula Student project created the opportunity
---
Table of Contents
E PROUAR cco el er s  e e e n 1
2 Ge el i a ei oe .
Rt SOP EB Se tar co. Alveec ye Seip ar re Rene ee CSTE TOF note er mmmrre non AN, Sores pt rere Omran See 4
a eis het ss i ee 7
i wi eh heist ee 7
elie ite ee ans 8
iia acca hao deed ts eee spades ee ree cere ten 8
Pe Nios cass dc sack ee sont dae nr tp neces esr cdscec ones 10
PRT or han ie gus sone iva evan cod over ets she kz
6 a ii ets hn ieee os dks LZ
arr eek sthtgo deere ie pecan 13
hice cite heed sus osama dir sinneds theed ess conse oso wns 13
i ag alee re vag wo cock cuanto erie Catto v eee 14
7 Te ic hence ip tees sd oe ens 15
TER ie een Reese ee 15
7 ee te a a ess iss eee iis i ee si 16
Tr rt BIND a kee ces a i 17
TL i as a a tes Sense be sop co scrip tony eens Rea) 18
Fe nis i ce 19
te A is a a i ee ee i]
ik he i 19
i iain gaa ice ck beak eee vss iesten ee cceridecs Z)
i a as ee gs Ze
OF ci a ees preted ans pence eens on
Toler ithe ee plaoe aes Nir ts aesssrss ie 22
risk ek got pected ee 25
Re TR RN ic acs cases gece senesced ects tee cee 26
7559 POWE. COnstpuon (Sup Almre MOUCed UBS) ©. ccce. ccc cstecereicscsenrhecrectsvenestaeereestocse 26
“TE RTE LI sce hee coh ig Sen chestrussses dey neato eve es eee 27
TRE ree occas a Ay ees ic cincegd i Es gi td Saas omens to 28
PaPed PRIMED TRUE ccs osdecepires oc scseseysersiesies tcc dees stats Got ness etsan eA Fein Sar Ce coksues 27
TFT A ooo aioe averages eee seer es colev sn Re Ree 29
a WOO og ie ss kcesPr rics abe Seo oe he phen isccons tees eae cerns 29
ee ge ga es rh eens Bp ae 30
I A i acess ee 21
Bre a I CME i or psc os ventas Blo sss enc es ig secdedesguncesUbestGscavahe regs Aa
Raat PN oe basi ase is saad gh scecs cba ise aes nee petar tg tole ae
BF AU UI FO onions ca senses oni a AT a ee a 32
Be re oh hence ee en ee 32
RD oes ec cas sss ieee eer hie Asn oe 34
el SO a a ag cls alas veces cia hbase nn aces sina=ss sotpes Vora earns 35
BL A arpa lsh etic ise sce 36
Orroroo is cca ne sake ces ope et 37
OP RCTMNIOE UES yin cg chersdn yim sleds ais ese ere i eee el 39
AL ee ee es i ee 40
TEN ROO Gar OVE PCOS S AEC pki hcl cine is cs onsite coe erg ee aes 41
FF AN le enacted cds ssa ces dines plicohsasuamecscinagss-cgiktcoeds tas aste ee 42
Dk ee er IRIN SUCRE AT cols cges sents coc hap esthetic devas gessuyssesseckcssvlerugas gles forts ranay uleesuosrioere 43
eT
i
Ae
iii
og
OD TTA 1 re eet Or ee I EC ois ssc igi ores vias 0s cepavc scan ste ak onaetsc te ons 44
OP ee he aii i ie cis sn oon aes 44
is ask i i eee ee eee i 45
Se ra hh es eed ices ai 8. esd 46
Oy ee naa he ers ei asl Ba 47
FF ica oes cdecse riences beecege cing sens se trons siesstercaete ass ovedn anes 48
OG tee ee 49
OS a A i ee nce 49
Oe a es ivi i cei os nines di 50
oka eid 50
gene ka ese sen cae cos ose tangas nsnignl 50
ee a he iis en as S|
10 Vi i ses ee sii 52
OT i ei rents 2
i ah ie in 52
Be i i i ee ites 54
10.1 3 Dareete OF. Wheelbase on Lateral ACCC rath tg ois consns iver ceesce tdesanpsoeniviosecandbenscios ota oa
```

### 19. `multink_analyzer_method.pdf` (18 oldal, 0.84 MB)

```text
Downloaded from SAE International by University of Michigan, Monday, September 17, 2018
SA E TECHNICAL
PAPER SERIES
A Method to Analyze "The Imaginary Kingpin
Axis" in Multi-Link Type Suspension Systems
Lee Unkoo and Ahn Byeongeui
Hyundai Motor Co.
Reprinted From:
Vehicle Suspension and Steering Systems
(SP-952)
and Sea Air *A =For The Engineering Society Advancing and Space, Mobility
International Congress and Exposition
Detroit, Michigan
March 1-5,1993
400 Commonwealth Drive, Warrendale, PA 15096-0001 U.S.A. Tel: (412)776-4841 Fax:(412)776-5760
Downloaded from SAE International by University of Michigan, Monday, September 17, 2018
The appearanceof the ISSN code at the bottom of this page indicates SAPS consent
that copies of the paper may be made for personal or internal use of specific clients.
This consent is given on the condition, however, that thecopierpaya$5.00perarticle
copy fee through the Copyright Clearance Center, Inc. Operations Center, 27
Congress St., Salem, MA 01970 for copying beyond that permitted by Sections 107
or 108 of !he U.S. Copyright Law. This consent does not extend to other kinds of
copying such as copying for general distribution, for advertising or promotional
purposes, for creating new collective works, or for resale.
SAE routinely stocks printed papers for a period of three years following date
of publication. Direct your orders to SAE Customer Sales and Satisfaction Depart-
ment.
Quantity reprint rates can be obtained from the Customer Sales and Satisfaction
Department.
To request permission to reprint a technical paper or permission to use copyrighted
SAE publications in other works, contact the SAE Publications Group.
All SAEpapets, standads, and selected
books are abstracted and indexed in the
SAE Global Mobility Database.
No part of this publication may by reproduced in any form, in an electronic retrieval
system or otherwise, without the prior written permission of the publisher.
ISSN 0148-7191
Copyright 1993 Society of Automotive Engineers, Inc.
Positions and opinions advanced in this paper are those of the author@) and not
necessarily those of SAE. The author is solely responsible for the content of the
paper. A process is available by which discussions will be printed with the paper if
it is published in SAE transactions. For permission to publish this paper in full or in
part, contact the SAE Publications Group.
Persons wishing to submit papers to be considered for presentation or publication
through SAE should send the manuscript or a 300 word abstract of a proposed
manuscript to: Secretary, Engineering Activity Board, SAE.
Printed in USA
90120381~~
Downloaded from SAE International by University of Michigan, Monday, September 17, 2018
A Method to Analyze "The Imaginary Kingpin
Axis" in Multi-Link Type Suspension Systems
Lee Unkoo and Ahn Byeongeui
Hyundai Motor Co.
[Dl21 ; Displacement matrix which means
the displacement frun ' I' posi-
tion to '2' position.
[R] ; Rotation part of [Dl21 or rotaion
matrix.
[Dl ; Differential displacement matr ix
or velocity matrix;
C~I ; Rotation part of [Dl or differ-
ential rotation matrix in terms
of the factors of the, in2tan-
taneous screw axis, U, @, S and
Po.
dy ; The chany i ng increment of steer-
ing rack stroke.'
ctz ; The changing increment of the
wheel bounci ng stroke.
The purpose of this paper is to introduce
a method to analyze the imaginary kingpin axis
in mu1 ti-1 ink type suspension mechanisms by
using the Displacement Matrix method, the
instantaneous screw axis theory, and the
nonlinear equation solver "DESIGN".[Il[21
```

### 20. `mutlilink_kingpin_params.pdf` (14 oldal, 1.05 MB)

```text
Proceedings of the Institution of Mechanical
Engineers, Part D: Journal of Automobile
Engineering
http://pid.sagepub.com/
Development of a method to compute the kingpin axis using screw axis theory based on
suspension-parameter-measuring device data
J-H Heo, U-K Lee and S-H Lee
Proceedings of the Institution of Mechanical Engineers, Part D: Journal of Automobile Engineering 2009 223: 519
DOI: 10.1243/09544070JAUTO1004
The online version of this article can be found at:
http://pid.sagepub.com/content/223/4/519
Published by:
---
Abstract: Kingpin geometry is one of the most important design features in vehicle
development, as it determines the steering feeling of drivers, the handling performance, and
the steering stability of a vehicle.
The idea of a geometric kingpin axis has been used to design a relatively simple suspension
mechanism such as a double-wishbone type, and various techniques have been developed to
design the kingpin axis of multi-link suspensions. However, a kingpin axis for a real vehicle has
been unknown so far because there has been no method to measure or compute it.
This paper presents the development of a method to compute the kingpin axis of a vehicle
using screw theory and suspension-parameter-measuring device (SPMD) data. SPMD data,
such as the wheel centre displacement, toe, camber, and side view angles, are used to derive
the finite displacement matrix of the wheel. The finite screw axis is computed on the basis of
the displacement matrix, and its compatibility with the kingpin axis is verified by an in-house
kinematic analysis program and ADAMS/Car.
The result of the finite screw axis method (FSAM) is also verified indirectly by comparing
suspension parameters such as the caster trail with the SPMD test result. Both verification
results show that the FSAM can successfully compute the kingpin axis of a real vehicle.
Keywords:
kingpin axis, screw axis theory, suspension-parameter-measuring device
1
INTRODUCTION
concept is inadequate for multi-link suspensions,
which emerged because of the development of high-
power engines and customers’ strong demands for
vehicle ride and handling performance.
In fact, a multi-link suspension can offer much
more design flexibility than other suspensions such
as the McPherson strut type. The grip force of each
tyre can be maximized with an optimized wheel
trajectory of multi-link suspensions. Kingpin offset
and scrub radius can be minimized in order to
improve the steering feeling, and to reduce the
steering effort. The wheel base and tread change can
be minimized for a more compact chassis layout.
Suspension design in a projected two-dimensional
plane is also inadequate for multi-link suspensions,
and the idea of a planar instantaneous centre should
be expanded to the instantaneous axis in space.
Moreover, it becomes almost impossible to find a
common instantaneous axis of multi-link suspen-
Kingpin geometry is one of the most important des-
ign features in vehicle development because it deter-
mines the steering feeling of drivers, the handling
performance, and the steering stability of the veh-
icle. Steering system compliance characteristics,
steering effort,steeringreturnability, vehiclestraight-
forward stability, and steering sensitivity are good
examples of performance indices that are largely
influenced by kingpin geometry.
The geometric kingpin concept [1, 2] (Fig. 1) was
adequate for a relatively simple suspension mechan-
ism such as a double-wishbone type. However, this
*Corresponding author: Chassis Platform Development Team 2,
Hyundai Motor Company, 772-1 Jangduk-Dong, Hwaseong-Si,
Gyeonggi-Do, 445-706, Republic of Korea. email: thrustu@
gmail.com; thrustu@paran.com
JAUTO1004 F IMechE 2009
Proc. IMechE Vol. 223 Part D: J. Automobile Engineering
Downloaded from pid.sagepub.com at PENNSYLVANIA STATE UNIV on August 10, 2014
520
J-H Heo, U-K Lee, and S-H Lee
Fig. 1 Kingpin (steer) axis of suspensions
chassis analysis code (CAC) and ADAMS/Car. The
verification result shows that the kingpin axis can be
successfully computed by the FSAM.
In order to verify the result in real vehicles, kingpin
parameters of the four-link and five-link types of
suspension are computed by FSAM based on SPMD
data. Suspension parameters such as the spindle
offset and wheel centre trail obtained by the FSAM
show good agreement with the SPMD test results.
The kingpin axis surfaces of the suspensions are
```

### 21. `OptimumDynamics_Documentation.pdf` (70 oldal, 4.22 MB)

```text
OptimumDynamics
Computational Vehicle Dynamics – Help File
Corporate
OptimumG, LL C
8801 E Hampden Ave
#210 Denver, CO 80231
(30 3) 752-1562
www.optimumg.com
Welcome
Thank you for purchasing OptimumDynamics, the newest benchmark in computational vehicle
dynamic analysis software. This help file contains information regarding the features, functions
and general usage of OptimumDynamics.
Feedback
OptimumDynamics is a continually evolving program and we give high regard to any
suggestions, comments or complaints that you might have. Please contact us at
softwaresupport@optimumg.com and we will endeavor to improve OptimumDynamics based
on your feedback. You also have the option to report feedback by selecting ‘bug reporting’ from
the file menu within OptimumDynamics.
Document Overview
The help file can be navigated by clicking on the various section links in the document. At the
bottom of each sub-section there is also a link that will bring you back to the beginning of that
section. If you are new to OptimumDynamics then you should start by reading through the
Getting Started guide.
Section
Getting Started
Detailed Guide
Additional Information
Sub-section
Hardware/ Software Requirements
Installation
Licensing
Starting a Project
Vehicle design
Simulation
Analysis
Document Manager / Workspac e
Importing/ Exporting Data
Defining Simulations
Designing a Non-Linear Suspension
Frequently Asked Questions (FAQ )
Page
4
5
6
7
14
32
39
53
55
59
62
69
OptimumDynamics - Help
2
Getting Started
This section of the help file will help you with the initial installation and opening of
OptimumDynamics. The following topics are covered:
Hardware/ Software Requirements
Installation
Licensing
Starting a Project
 Document Overview
OptimumDynamics - Help
3
Hardware/ Software Requirements
Section
Operating
System
Minimum
Windows® XP (32/64-bit)
Windows® Vista (32/64-bit)
Windows® 7 (32/64-bit)
Windows® 8 (32/64-bit)
Intel® Pentium 4TM
```

### 22. `OptimumKinematics_Case_Study_Generic_Formula_Student_Car.pdf` (277 oldal, 15.06 MB)

```text
OptimumKinematics
Generic FSAE Case Study
Prepared for Formula Students Teams by OptimumG
May 2015
OptimumG –Vehicle Dynamics Solutions 1
Contents
1. Study Description
3
2. Coordinate and Motion Conventions
8
3. Suspension Layout
21
4. Input Motions
37
5. Output Options
46
6. Analysis of Concept_One
58
7. Summary
238
OptimumG –Vehicle Dynamics Solutions 2
1. Study Description
OptimumG –Vehicle Dynamics Solutions 3
Study Description
Kinematic investigation of generic FSAE car using
OptimumKinematics software
Benefits of using OptimumKinematics
• Rapid iteration through kinematic concepts
• Tools designed to gain deep understanding of implications
• Advanced simultaneous motion simulation
OptimumG –Vehicle Dynamics Solutions 4
Compliance and Limitations
OptimumKinematics does not account for compliance
Experience shows compliance amplifies kinematic issues
Common sources of compliance include
• Tire (largest contribution)
• Bushings
• Rim
• Suspension Elements
• Chassis
Good quality kinematics critical as a starting point
OptimumG –Vehicle Dynamics Solutions 5
Vehicle Description
Generic FSAE
Front Geometry:
• Double A-Arm
• Actuation: Pullrod
• ARB: U-bar attached to rocker
Rear Geometry:
• Double A-Arm
• Actuation: Pullrod
• ARB: U-bar attached to rocker
OptimumG –Vehicle Dynamics Solutions 6
Assumed Values
In absence of missing data this information has
been assumed for the following analysis
Sprung Mass [kg]
SM Position(x,y,z) [mm]
Non Sprung Mass [kg]
NSM FL (x,y,z) [mm]
NSM FR (x,y,z) [mm]
NSM RL (x,y,z) [mm]
NSM RR (x,y,z) [mm]
212
-796,0,173.6
20 F, 24 R
0,460,240
0,-460,240
-1550,460,260
-1550,-460,260
Sprung Mass Pitch Inertia [kg m^2]
Sprung Mass Roll Inertia [kg m^2]
Front Mass Distribution %
F Spring Rate [N/mm]
R Spring Rate [N/mm]
```

### 23. `pdfcoffee.com_tires-suspension-and-handling-1-56091-831-4-pdf-free.pdf` (638 oldal, 12.32 MB)

```text
Tires. Suspension
Second : E d i ti on
John C. Dixon
Tires, Suspension
and Handling
Second Edition
John C. Dixon
Senior Lecturer in Engineering Mechanics
The Open University, Great Britain
Society of Automotive Engineers, Inc.
Warrendale, Pa.
A member of the Hodder Headline Group
---
Contents
Preface to Second Edition.. xi
Preface to First Edition xiii
1 Introduction 1
1.1 Introduction and History 1
1.2 Control, Stability and Handling 6
1.3 Axis Systems and Notation 7
1.4 Vehicle Forces and Notation 12
1.5 Body Stiffness 15
1.6 Body Inertia 17
1.7 Loads .29
1.8 Engine and Brakes 32
1.9 Differentials ...36
1.10 Wheels 41
1.11 Roads 46
1.12 Drivers... ..52
1.13 Testing 54
1.14 Problems.... .....61
1.15 Bibliography 64
v
2 The Tire 67
2.1 Introduction.... 67
2.2 Construction 68
2.3 Rubber 72
2.4 Axes and Notation 76
2.5 Tire Radius 80
2.6 Speed Limitations 83
2.7 Rolling Resistance 85
2.8 Tire Models 87
2.9 Slip Angle and Cornering Force.......... 90
2.10 Non-Dimensionalization 101
2.11 Improved Friction Model 104
2.12 Camber Angle and Camber Force 106
2.13 Experimental Measurements 109
2.14 Stiffness Measurements 111
2.15 Stiffness – Design Variables 116
2.16 Friction Forces – Design Variables 118
2.17 Longitudinal Forces...... 125
2.18 Combined Forces.... 129
2.19 Wet Surfaces 131
2.20 Tire Models 136
2.21 Tire Transients.. 137
2.22 Problems.... 138
2.23 Bibliography 143
3 Aerodynamics ...145
3.1 Introduction 145
3.2 Atmospheric Properties 146
3.3 Wind and Turbulence 150
3.4 Principles 154
3.5 Forces and Moments 159
3.6 Coefficient Values 165
3.7 Competition Vehicles 171
3.8 Problems 178
3.9 Bibliography ....180
vi
4 Suspension Components 181
4.1 Introduction 181
4.2 Mobility Analysis 182
4.3 Straight-Line Mechanisms 185
4.4 Two-Dimensional Analysis 192
4.5 Independent Systems 194
4.6 Dependent Systems 199
4.7 Compliant Link Systems 202
4.8 Spring Types 204
4.9 Spring Linkage Geometry 206
4.10 Roll and Pitch Springing 209
4.11 Damper Types 211
4.12 Damper Characteristics 215
4.13 Parasitic Friction 219
4.14 Inertia 221
4.15 Gyroscopic Effects 223
```

### 24. `Race Car Aerodynamics_ Designing for Speed (Engineering and Performance) ( PDFDrive ).pdf másolata` (279 oldal, 23.21 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 25. `racing-chassis-and-suspension-design-pt-90-0768011205-9780768011203_compress.pdf` (349 oldal, 17.43 MB)

```text
RACING CHASSIS AND
SUSPENSION DESIGN
Other SAE books of interest:
Chassis Design - Principles and Analysis
(Order No. R-206)
Edited by William F. Milliken and Douglas L. Milliken
Hands-On Race Car Engineer
(Order No. R-323)
Edited by John H. Glimmerveen
Race Car Vehicle Dynamics
(Order No. R-146)
Edited by William F. Milliken and Douglas L. Milliken
---
TABLE OF CONTENTS
Preface .••••...••••...•••....•••....•••....••••....•••...••••....•••...••••....•••....••••...••••....•••....•••....•••....••••.
v
About the Editor .••••...••••....•••....••••....••....••••....•••...••••....•••....•••....••••...••••....•••...••••....••
ix
Chapter 1 -Racing Tires
Understanding Race Tires (983028) ..•••....••••....•••....•••....•••....•••....••••...••••....••••..••••....•••
Chuck Hallum
3
How to Work Race Tires on NASCAR Ovals (2000-01-3571) ....................................... 15
Chuck Hallum
Tire Model and Vehicle Handling (885009) •••....••••...•••...•••....••••...••••...••••....••••....••....•••
P. Ratti
27
The Magic of the Drag Tire (942484) ..•••....••••....•••....•••....•••....•••....••••...••••....••••...•••....•
Chuck Hallum
37
An Efficient Method for Treating Race Tire
Force-Moment Data (942536) ..••••...••••...••••...••••...••••....•••...•••••....••••...•••....••••...••••...•••
Hugo S. Radt, Jr.
45
Chapter 2 - Suspension Design
Effects of Suspension Geometry and Stiffness
Asymmetries n Wheel Loads During Steady
Cornering for a Winston Cup Car (962531) •....•••....•••....••••....•••...••••....•••....•••....•••....•••
Kent A. Day and E. H. Law
59
The Effects of Local Spring Perch Flexibility on
Suspension Geometry of a Winston Cup
Race Car (983032) •••...••••....••....••••....•••...••••....•••...••••....•••...•••••....••••...•••....••••...••••...•••
Lonny L. Thompson, Gregory P. Herrick
and E. Harry Law
77
The Effects of Chassis Flexibility on Roll Stiffness
of a Winston Cup Race Car (983051) •••....••••...•••....••••...••••...••••...••••....•••....••••...••••...•••
Lonny L. Thompson, Pipasu H. Soni,
Srikanth Raju and E. Harry Law
93
The Effect of Chassis Stiffness on Race Car
Handling Balance (2000-01-3554) •...••••....••••..••••....••••..••••....••••...••••...••••....•••...••••....•
Andrew Deakin, David Crolla, Juan Pablo Ramirez
and Ray Hanley
107
Design of a Single Seater Racing Car
Suspension System (983020) ....••••...••••..••••...••••...••••....•••...•••••....••••...•••....••••...••••...•
Andrew Deakin, Andrew Shovlin,
Peter Brooks and David Crolla
115
Design of a Winston Cup Chassis for
Torsional Stiffness (983053) •••...••••....•••..••••....•••...••••....••••...••••...••••...••••....•••...••••....•
Lonny L. Thompson, Srikanth Raju
and E. Harry Law
121
An Investigation into the Effects of Suspension
Tuning on the Cornering of a Winston Cup
Race Car (2000-01-3569) ....••••...••••..•••....••••....•••....••••...••••...••••...••••...••••....•••...••••....•
Robert W Haubenreich and E. Harry Law
135
Modeling Steady-State Suspension Kinematics and
Vehicle Dynamics of Road Racing Cars. Part II:
Examples (942506) ••....••••....•••..•••....••••....•••....•••....••••...•••....••••...•••....••••....•••....••••...•
Thomas C. Crahan
147
Modeling Steady-State Suspension Kinematics and
Vehicle Dynamics of Road Racing Cars. Part 1:
Theory & Methodology (942505) •••...••••....••••.••••...••••....•••....••••....•••...••••....•••...••••....•
Thomas C. Crahan
169
Suspension System Testing and Tuning with
the Use of a Four-Post Rig (983023) •••....••••...•••....••••...••••...••••...••••...••••....•••...••••....•
Danilo Cambiaghi, Marco Gadola
```

### 26. `Szűcs_2018_IOP_Conf._Ser.__Mater._Sci._Eng._393_012128.pdf` (11 oldal, 1.77 MB)

```text
IOP Conference Series:
Materials Science and
Engineering
PAPER • OPEN ACCESS
Generating MMM diagram for defining the safety
margin of self driving cars
You may also like
- A vehicle hybrid path-planning algorithm
based on a* and an environment-adaptive
potential field for icy and snowy roads
Yuanhang Jiang and Xianbin Wang
- Research on the Equivalent Criterion for
---
Abstract. Autonomous driving, is considered as the future of mobility, and research on this
topics growing exponentially. On the one hand, these vehicles must be controllable, making
rapid maneuvers possible, in case of a sudden accident situation, while on the other hand their
motion must be stable, to maintain directional stability under disturbances. It is important to
specify the so called “safety margin”, the range of  possible motions that the vehicle can
produce with keeping its stability. The limits of the possible movement of a vehicle depend on
its parameters. The aim of our study is to determine which parameters affect the controllability
and stability of a vehicle. To find this, we used the "MRA moment method" to create the “Yaw
Moment Diagram” in our simulation environment. This  method is usually used to map the
possible range of motion and judge the stability and controllability of a possible motion state.
Here we will use a two track vehicle model, with nonlinear tire characteristics, and complete
model of suspension linkage to create the MMM diagram of a vehicle with given parameters.
1.  Introduction
This paper aims to understand how car parameters can effect to behaviour of an autonomous vehicle
and determine which parameters affect the controllability and stability the car. It is important while a
self-drive vehicle must avoid an accident because of an unexpected event, for example a pedestrian
suddenly steps in front of the car.
By understanding how to control a vehicle at its limits, this knowledge can be applied to design
better driver systems [1]. For instance, future systems could constantly and seamlessly provide
combinations of steering, throttle, and brake to ensure that the autonomous driver remains in control of
the vehicle at all times and can follow the designed path [2]. It is important to specify the so called
“safety margin”, the range of possible motions that  the vehicle can produce with keeping its stability
[3]. To map the limit of the car MRA moment method [4] can be useful.
2.  MRA moment method (MMM) [4]
The MRA Moment Method (MMM) is a quasi-static vehicle dynamical test method to get a picture of
control and stability at constant speed. MMM can be used to evaluate the effect of a number of
parameters, for example weight, center of gravity, downforce, weight distribution, etc.
To get the yaw moment diagram we have to maintain the velocity of the car at constant, while
changing the body slip angle and steering angle to calculate the lateral force and yaw moment applied
to the vehicle in each condition. The result is the yaw moment diagram which shows the received yaw
moment - lateral force or yaw acceleration – latera l acceleration points. These related points are
depicted on the diagram which draws the limit of the car, and also we can get information about its
Content from this work may be used under the terms of theCreativeCommonsAttribution 3.0 licence. Any further distribution
ofthis work must maintain attribution to the author(s) and the title of the work, journal citation and DOI.
Published under licence by IOP Publishing Ltd 1
KOD 2018  IOP Publishing
IOP Conf. Series: Materials Science and Engineering 393 (2018) 012128 1234567890‘’“” doi:10.1088/1757-899X/393/1/012128
Figure 1. Exemplifying the oversteer behaviour in the yaw moment diagram.
under- or oversteer information. The limit of the car is the area of the diamond-like region shown in
Figure 1. The information of under- or oversteering can be seen at the right (or left) corner of the
diagram which is detailed in Figure 1.
The yaw moment diagram of oversteer car can be seen in Figure 1. There is two points at the right
corner of the diagram. At “ Point A” the yaw acceleration is zero, so in this point th e car is neutral. There
is a spare at front tires while the rear tires are at their limits. At “ Point B” the car reaches the maximum
lateral acceleration because the spare of the front tires are used, but the car has yaw acceleration with it.
If we want to drive this car at maximum lateral acceleration which can available (Point B) we will have
undesired yaw acceleration which turns more than we want, so the car is oversteer.
The under-, or oversteer behaviour depends on the position of the right tip compared to the yaw
moment equal to zero line.
If the right tip of the diagram (Point B) is...
 above the yaw acceleration equal to zero line, the car is oversteer,
 at the yaw acceleration equal to zero line, the car is neutral,
 below the yaw acceleration equal to zero line, the car is understeer.
Figure 2. MMM diagram of an oversteer, neutral and understeer car.
3.  Grip, balance, control and stability at MMM diagram [5]
The physical contents of the following introduced metrics are based on a controversial rather than an
absolute correct theory. However, it is extremely useful if we want to tune the control, stability and
balance of the car or raise the overall grip.
2
KOD 2018  IOP Publishing
IOP Conf. Series: Materials Science and Engineering 393 (2018) 012128 1234567890‘’“” doi:10.1088/1757-899X/393/1/012128
Figure 3. Definition of grip and balance.
With this theory we can also tell how the parameters can influence to the behaviour of the car. The
degree of grip and balance is best seen at the tip of the right side of the MMM chart. It is shown at
Figure 3.
The degree of grip is can be defined by the maximum lateral acceleration at the tip, while the
balance of the car is characterized by its yaw moment of this point. The positive balance means that
the car is oversteer (see Figure 1), the car is neutral if the balance is zero and understeer when the
balance is negative. The control is the yaw moment which generated by 1 degree turning of the
steering wheel (see Figure 4).
Figure 4. Defining of control [Claude Rouelle:
```

### 27. `Szücsi - Járműdinamika - FormulaStudent.pdf` (414 oldal, 22.29 MB)

```text
Járműdinamika
Szűcs Gergely
2024.10.27.
1
Bemutatkozás
BME FRT
BME Motorsport
2013 - 2021
2021 - 202?
2
Bemutatkozás
Zengő
M1RA
Zengő
Szabadúszó
2017
2018 - 2019
2020 - 2022
2023 - 2024
ETCC / WTCC
TCR Europe
WTCR / ETCR
F4, GT open, TCR Italy, TCR Spain...
3
Áttekintés
Ma:
Inkább bevezető jellegű előadás
1. Szemléletmód - FS vs F1
2. Versenyautó fizika alapok
3. Tömegpont modell
4. Átterhelődések
5. Gumiabroncs fizika
6. Autó egyensúly - balance, setup
6. oldal
54. oldal
98. oldal
144. oldal
182. oldal
252. oldal
4
Áttekintés
További tervezett előadások a jövőben:
- Gumiabroncs fizika 2
- Balance 2 (biciklimodell)
- Futóműtervezés:
- Kerékoldali bekötési pontok - Utánfutás, Kerékdőlés...
- Váz felőli bekötési pontok - Roll Center, Dőlésváltozás
- Rugók, Lengéscsillapítók, Stabilizátorok
- Átterhelődések 2
- MRA method - Tapadás, Egyensúly, Stabilitás vizsgálata
- Fékezés és hajtás
- Csapatműködés, szervezettség, bevált processzek, Tesztek
5
Szemléletmód
6
Mi mennyit számít?
Kezdjük F1-el... SZERINTETEK...
1.
Melyik a “rossz” autó?
RedBull                    Mercedes                   McLaren                  Ferrari                   Aston Martin
Alpine                     Alpha Tauri                   Haas                     Williams                 Alfa Romeo
2.
Mennyit számít 1% javulás az élet bármely területén, ez sok vagy kevés?
3.
Hány másodpercet számít az 1% javulás a Forma1-ben? Ez hány pozíciót jelent?
7
Mennyit számít 1%?
8
Mennyit számít 1%?
9
Mennyit számít 1%?
1 % javulással 7-8 pozíció
nyerhető
Középmezőnyből az élre
lehet kerülni!
```

### 28. `THE AUTOMOTIVE CHASSISENGINEERING PRINCIPLES SECOND EDITION (J.REIMPELL,H.STOLL AND J.W.BETZLER) (Z-Library).pdf` (455 oldal, 49.72 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 29. `The_Science_of_Vehicle_Dynamics.pdf` (364 oldal, 7.41 MB)

```text
TheScience of Vehicle Dynamics
Massimo Guiggiani
The Science of Vehicle
Dynamics
Handling, Braking,and Rideof Road
andRace Cars
Massimo Guiggiani
Dip.diIngegneria Civile e Industriale
Università diPisa
Pisa, Italy
ISBN 978-94-017-8532-7
DOI 10.1007/978-94-017-8533-4
---
Contents
1
Introduction ............................... 1
1.1 VehicleDefinition ......................... 2
1.2 VehicleBasic Scheme ....................... 3
References ................................ 6
Mechanicsof theWheelwithTire ................... 7
2.1 TheTireas aVehicleComponent ................. 8
2.2 Rim PositionandMotion . . . .................. 9
2.3 Carcass Features ......................... 12
2.4 ContactPatch ........................... 13
2.5 FootprintForce .......................... 14
2.5.1 Perfectly FlatRoadSurface16................
TireGlobalMechanicalBehavior ................. 17
2.6.1 TireTransientBehavior ..................17
2.6.2 TireSteady-StateBehavior ................ 18
2.6.3 RollingResistance . . .................. 20
2.6.4 SpeedIndependence(Almost) .............. 21
2.6.5 PureRolling(notFreeRolling) .............. 21
2.7 TireSlips . ............................ 26
2.7.1 RollingVelocity ...................... 27
2.7.2 Definitionof TireSlips .................. 27
2.7.3 SlipAngle ......................... 30
2.8 GripForcesandTireSlips . ...................31
2.9 TireTesting ............................ 33
2.9.1 PureLongitudinalSlip ..................34
2.9.2 PureLateralSlip ..................... 35
2.10 MagicFormula .......................... 38
2.11 Mechanicsof WheelswithTire .................. 39
2.12 Summary ............................. 43
2.13 List ofSomeRelevantConcepts ................. 44
References ................................ 44
2
2.6
vii
viii
Contents
3
VehicleModelforHandlingandPerformance ............ 47
3.1 MathematicalFramework .....................48
3.2 VehicleCongruence(Kinematic)Equations . . . ........ 48
3.2.1 Velocities ......................... 48
3.2.2 YawAngleandTrajectory ................49
3.2.3 VelocityCenter ...................... 51
3.2.4 FundamentalRatios . . .................. 52
3.2.5 Accelerations and Radii of Curvature . . ........ 53
3.2.6 AccelerationCenter . . .................. 54
3.2.7 TireKinematics(TireSlips56) ...............
3.3 VehicleConstitutive(Tire) Equations ............... 58
3.4 VehicleEquilibriumEquations .................. 59
3.5 ForcesActingontheVehicle . ..................59
3.5.1 Weight ........................... 60
3.5.2 AerodynamicForce . . .................. 60
3.5.3 Road-TireFrictionForces ................. 61
3.5.4 Road-Tire Vertical Forces ................. 63
3.6 VehicleEquilibriumEquations(more ExplicitForm) ...... 63
3.7 LoadTransfers .......................... 65
3.7.1 LongitudinalLoad Transfe65r................
3.7.2 LateralLoadTransfers ..................66
3.7.3 VerticalLoadsonEachTire ............... 66
SuspensionFirst-Order Analysis ................. 67
3.8.1 SuspensionReferenceConfiguration . . . ........ 67
3.8.2 SuspensionInternalCoordinates ............. 68
3.8.3 CamberVariation ..................... 69
3.8.4 VehicleInternalCoordinat70es ...............
3.8.5 RollandVerticalStiffness71es ...............
3.8.6 SuspensionInternalEquilibrium ............. 73
3.8.7 Effects of aLateralForce .................74
3.8.8 No-rollCentersandNo-rol75lAxis .............
3.8.9 ForcesattheNo-rollCente77rs ...............
3.8.10 SuspensionJacking . . .................. 78
```

### 30. `Theory of ground vehicles.pdf` (558 oldal, 130.62 MB)

_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._

### 31. `Tyre and Vehicle Dynamics.pdf` (657 oldal, 5.56 MB)

```text
Tyre and Vehicle Dynamics
This Page Intentionally Left Blank
Tyre and Vehicle
Dynamics
Second edition
Hans B. Pacejka
Professor Emeritus
Delft University of Technology
Consultant TNO Automotive Helmond
The Netherlands
AMSTERDAM y BOSTON y HEIDELBERG y LONDON y NEW YORK y OXFORD
PARIS y SAN DIEGO y SAN FRANCISCO y SINGAPORE y SYDNEY y TOKYO
---
Contents
1. Tyre Characteristics and Vehicle Handling and Stability 1
1.1. Introduction 1
1.2. Tyre and Axle Characteristics 2
1.2.1. Introduction to Tyre Characteristics 2
1.2.2. Effective Axle Cornering Characteristics 7
1.3. Vehicle Handling and Stability 16
1.3.1. Differential Equations for Plane Vehicle Motions 17
1.3.2. Linear Analysis of the Two-Degree of Freedom Model 23
1.3.3. Non-Linear Steady-State Cornering Solutions 37
1.3.4. The Vehicle at Braking or Driving 51
1.3.5. The Moment Method 53
1.3.6. The Car-Trailer Combination 55
1.3.7. Vehicle Dynamics at More Complex Tyre Slip Conditions 60
2. Basic Tyre Modelling Considerations 61
2.1. Introduction 61
2.2. Definition of Tyre Input Quantities 63
2.3. Assessment of Tyre Input Motion Components 71
2.4. Fundamental Differential Equations for a Rolling and Slipping
Body
2.5. Tyre Models (Introductory Discussion)
3. Theory of Steady-State Slip Force and Moment Generation
3.1. Introduction
3.2. Tyre Brush Model
3.2.1. Pure Side Slip
3.2.2. Pure Longitudinal Slip
3.2.3. Interaction between Lateral and Longitudinal Slip
3.2.4. Camber and Turning (Spin)
3.3. The Tread Simulation Model
3.4. Application: Vehicle Stability at Braking up to Wheel Lock
4. Semi-Empirical Tyre Models
4.1. Introduction
4.2. The Similarity Method
4.2.1. Pure Slip Conditions
4.2.2. Combined Slip Conditions
4.2.3. Combined Slip Conditions with F as Input Variable
x
75
84
90
90
93
96
101
104
118
134
148
156
156
157
158
164
170
x
CONTENTS
4.3. The Magic Formula Tyre Model
4.3.1. Model Description
4.3.2. Full Set of Equations
4.3.3. Extension of the Model for Turn Slip
4.3.4. Ply-Steer and Conicity
4.3.5. The Overturning Couple
4.3.6. Comparison with Experimental Data for a Car Tyre and
for a Truck Tyre
5. Non-Steady-State Out-of-Plane String-Based Tyre Models
5.1. Introduction
5.2. Review of Earlier Research
5.3. The Stretched String Model
5.3.1. Model Development
5.3.2. Step and Steady-State Response of the String Model
5.3.3. Frequency Response Functions of the String Model
```

### 32. `Vehicle Dynamics and Control.pdf` (497 oldal, 21.81 MB)

```text
Mechanical Engineering Series
Frederick F. Ling
Editor-in-Chief
Mechanical Engineering Series
J. Angeles, Fundamentals of Robotic Mechanical Systems:
Theory, Methods, and Algorithms, 2nd ed.
P. Basu, C. Kefa, and L. Jestin, Boilers and Burners: Design and Theory
J.M. Berthelot, Composite Materials:
Mechanical Behavior and Structural Analysis
I.J. Busch-Vishniac, Electromechanical Sensors and Actuators
J. Chakrabarty, Applied Plasticity
K.K. Choi and N.H. Kim, Structural Sensitivity Analysis and Optimization 1:
---
Contents
...
v111
xix ix
xxvxxi
1
Dedication
Preface
Acknowledgments
1. INTRODUCTION
2
1.1 Driver Assistance Systems
2
1.2 Active Stability Control Systems
4
1.3 Ride Quality
5
1.4 Technologies for Addressing Traffic Congestion
6
1.4.1 Automated highway systems
6
1.4.2 Traffic friendly adaptive cruise control
7
1.4.3 Narrow tilt-controlled comuuter vehicles
9
1.5 Emissions and Fuel Economy
10
1.5.1 Hybrid electric vehicles
11
1 .5.2 Fuel cell vehicles
xii
VEHICLE DYNAMICS AND CONTROL
References
11
2. LATERAL VEHICLE DYNAMICS
15
2.1 Lateral Systems Under Commercial Development
15
2.1.1 Lane departure warning
16
2.1.2 Lane keeping systems
17
2.1.3 Yaw stability control systems
18
2.2 Kinematic Model of Lateral Vehicle Motion
20
2.3 Bicycle Model of Lateral Vehicle Dynamics
27
3 3
2.4 Motion of Particle Relative to a rotating Frame
2.5 Dynamic Model in Terms of Error with Respect to Road
3 5
2.6 Dynamic Model in Terms of Yaw Rate and Slip Angle
3 9
4 1
2.7 From Body-Fixed to Global Coordinates
2.8 Road Model
43
2.9 Chapter Summary
46
Nomenclature
47
References
48
3. STEERING CONTROL FOR AUTOMATED LANE KEEPING
5 1
3.1 State Feedback
5 1
5 5
3.2 Steady State Error from Dynamic Equations
3.3 Understanding Steady State Cornering
```

### 33. `Vehicle_Dynamics2007_(1)_Mitchell.pdf` (6 oldal, 0.27 MB)

```text
Roll Center - Myths and Reality
Roll Center
Myths and Reality
by Wm. C. Mitchell
Wm. C. Mitchell
The Roll Center
“Roll Center” is the most misunderstood term in vehicle dynamics. A fairly simple
concept - how much lateral force applied at the tire contact patch is transformed into
vertical force - has generated a remarkable number of myths. The “roll center” is a simple
measure, derived from symmetric production car design, extrapolated to asymmetric
racing cars, which overwhelmed the underlying reality. The vary name “roll center”
implies much more than it delivers.
Tires generate forces which produce lateral and longitudinal acceleration. This process
involves complex concepts ranging from molecular adhesion to the conformity of a soft
tire to an irregular road surface. But the result is simple: a force in the plane of the road
surface and a vertical force perpendicular to the road surface. The best analogy, due to
tire author Paul Haney, involves a broom. If you hold the handle of the broom low it may
glide over a washer lying on the ground. If you raise the handle it becomes harder to push
but there is more vertical force pushing the bristles into the ground and more likely to
dislodge that washer.
The reality of this analogy is the angle of the broom handle, not the height of the end. Cut
the broom handle in half but maintain the angle and the effect is the same: the height of
the end is irrelevant. “Roll center” is a measure of the height of the broom handle, not the
angle. Reality is the angle snf the resulting forces.
The History
Most of vehicle dynamics theory was developed around production cars simply because
there were many more production car engineers than racing engineers (and there still
are). Production car suspensions are usually symmetric with the center of gravity near the
centerline of the car.
Production cars are rarely subject to large lateral forces (outside of racing applications).
Few drivers use more than 0.3g even in emergency situations. Consequently production
car analysis is usually limited to low lateral forces. Under this assumption chassis roll
and subsequent suspension movement can be ignored and the roll center is treated as a
static point. Good vehicle dynamics texts, including Dixon and Gillespie, mention this.
The roll center height is a useful concept because it defines the moment arm - the
distance from roll center to center of gravity - acting to overturn the car.  John C. Dixon
writes: “... the roll-centre is a very useful idea, because the roll-centre height concisely
summarizes the effect of the links. With known roll-centre heights it is easy to calculate
the roll angle and the load transfer at each of the front and rear axles.”
Date 3/19/2007 1:55:39 PM
Page 1
Roll Center - Myths and Reality
Wm. C. Mitchell
<<< Illustration 1: The moment arm is the distance from RC to CG >>>
The Kinematic Instant Center
Kinematic analysis gives us the four bar theory of movement which defines instant
centers of motion.  Applied to the double wishbone suspension four-bar theory
establishes an instant center. The four bars are the two wishbones, the chassis, and the
upright/hub/wheel/tire assembly. The upright/hub/wheel/tire assembly rotates about this
instant center. This is a very useful concept because it explains camber change (for small
displacements). We will later show it also explains jacking force. The instant center
corresponds to the end of the broom handle in the earlier analogy.
<<< Illustration 2: The Kinematic Instant center  >>>
The Kinematic Roll Center
The familiar roll center, shown in Illustration 1, is the intersection of lines drawn from
the suspension instant centers to the tire contact patches. This is an application of 4-bar
theory applied twice. The second application treats the theoretical lines from the
kinematic instant centers to the tire contact patches as solid links. The other two links are
the chassis (connecting the two instant centers) and the ground. The instant center of this
mechanism gives the rotation point which minimizes tread change in reaction to chassis
roll. This would be important if we were rolling the chassis in the shop where every bit of
scrub would be expressed with the same screech you hear in car parks. But we are
dealing with moving vehicles where tread change becomes a small toe change. The
kinematic roll center is easily drawn (in two dimensions) and understood but analyzing
the resulting movement is complex and leads to myths which are often wrong.
Date 3/19/2007 1:55:39 PM
Page 2
Roll Center - Myths and Reality
Wm. C. Mitchell
Why a Roll Center?
Important vehicle dynamics quantities including the loads on individual tires, the chassis
roll angle, and roll couple depend on overturning moment. This depends on the forces
operating through the suspension links and is measured by the roll center. As Dixon says
“... the roll-centre height may be used as a summary of the load transfer characteristics of
a suspension found by a detailed suspension analysis, or as the input specification for a
```

