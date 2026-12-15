# KinematicTools

Egységes felfüggesztés-kinematikai szimulációs és kiértékelő környezet (Double A-arm és Multilink: negyedautó, tengely és teljes jármű).

## Mappastruktúra

```
KinematicTools/
├── KinematicTools_App.m          <-- EGYSÉGES MATLAB APP (minden szimuláció, szerkesztés, eredménynézegető)
├── Quarter_DAA_Front.m           <-- Önálló indító script (bal első DAA negyedautó)
├── Quarter_DAA_Rear.m            <-- Önálló indító script (bal hátsó DAA negyedautó)
├── Quarter_Multilink_Front.m     <-- Önálló indító script (bal első Multilink negyedautó)
├── Quarter_Multilink_Rear.m      <-- Önálló indító script (bal hátsó Multilink negyedautó)
├── Axle_DAA_Front.m              <-- Önálló indító script (első DAA tengely, L + R)
├── Axle_DAA_Rear.m               <-- Önálló indító script (hátsó DAA tengely, L + R)
├── Axle_Multilink_Front.m        <-- Önálló indító script (első Multilink tengely, L + R)
├── Axle_Multilink_Rear.m         <-- Önálló indító script (hátsó Multilink tengely, L + R)
├── Full_Vehicle.m                <-- Önálló indító script (teljes autó: Front + Rear)
├── View_Results.m                <-- Verziózott .mat eredménynézegető
├── Inputs/
│   ├── Points/                   <-- Rúdpontok Excel fájljai (Name | X | Y | Z)
│   ├── Rocker/                   <-- Pushrod / Rocker / Damper Excel fájljai (Name | X | Y | Z)
│   └── ARB/                      <-- Stabilizátor Excel fájljai (Name | X | Y | Z)
├── Output/
│   ├── View_Results.m            <-- Közvetlenül az Output mappából is indítható nézegető
│   └── *.mat                     <-- Verziózott szimulációs eredmények (<név>_<mód>_v001_YYYYMMDD_HHMMSS.mat)
└── lib/
    └── kt_*.m                    <-- Közös kinematikai, GUI, rajzoló és segédfüggvények
```

## Gyors indítás

- **Egységes App indítása**: írd be a MATLAB Command Window-ba: `KinematicTools_App`
- **Önálló scriptek indítása**: pl. `Quarter_DAA_Front`, `Axle_Multilink_Rear`, `Full_Vehicle` (headless módban: `res = Quarter_DAA_Front(true)`).
