import os
import glob

def rendez_pts_fajlok():
    # 1. Kényszerítjük, hogy pontosan abban a mappában keressen, ahol a script is van!
    script_mappa = os.path.dirname(os.path.abspath(__file__))
    kereses_minta = os.path.join(script_mappa, "*.pts")
    pts_fajlok = glob.glob(kereses_minta)
    
    if not pts_fajlok:
        print(f"[-] Nem található .pts fájl a következő mappában:\n    {script_mappa}")
        return

    print(f"[+] Összesen {len(pts_fajlok)} darab .pts fájl feldolgozása indul...\n")

    for fajl in pts_fajlok:
        with open(fajl, 'r', encoding='utf-8') as f:
            sorok = f.readlines()

        if not sorok:
            continue

        fejlec_sorok = []
        feldolgozott_adatok = []
        
        # 2. Intelligens fejléc és adat szétválasztás
        for sor in sorok:
            tisztitott_sor = sor.strip()
            
            # Üres sorok lekezelése
            if not tisztitott_sor:
                if not feldolgozott_adatok:
                    fejlec_sorok.append(sor.rstrip())
                continue

            elemek = tisztitott_sor.split()
            try:
                # Megpróbáljuk számmá alakítani az első értéket (X koordináta)
                x_ertek = float(elemek[0])
                # Ha sikerült, ez egy adatsor! Mentsük el a számot és a nyers sort is.
                feldolgozott_adatok.append((x_ertek, sor.rstrip()))
            except ValueError:
                # Ha szöveg (pl. "Coordinates", "CARTESIAN", "X"), akkor ez fejléc
                fejlec_sorok.append(sor.rstrip())

        # 3. Rendezés az X érték (0. index) alapján, szigorúan növekvő sorrendbe
        feldolgozott_adatok.sort(key=lambda item: item[0])

        # 4. Fájl felülírása a rendezett adatokkal
        with open(fajl, 'w', encoding='utf-8') as f:
            # A több soros fejléc visszaírása
            for fejlec_sor in fejlec_sorok:
                f.write(fejlec_sor + '\n')
            
            # A már növekvő sorrendbe rakott koordináták visszaírása
            for _, eredeti_sor in feldolgozott_adatok:
                f.write(eredeti_sor + '\n')

        fajl_nev = os.path.basename(fajl)
        print(f"  -> Sikeresen rendezve: {fajl_nev} ({len(feldolgozott_adatok)} pont)")

    print("\n[+] Minden fájl feldolgozása hibátlanul befejeződött!")

if __name__ == "__main__":
    rendez_pts_fajlok()
    
    # Ablak nyitva tartása a futás után
    input("\nNyomj egy ENTER-t a kilépéshez...")