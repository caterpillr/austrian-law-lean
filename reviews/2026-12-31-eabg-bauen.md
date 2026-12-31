# Paket „EABG-Bauen“ (31. Dezember 2026)

Ab 1. Jänner 2027 geht das EABG (20013209) dem Landesrecht vor; Kärnten war das Muster.

## Am Normtext gelesen

EABG § 2 (`NOR40278860`), § 5 Z 8, 9, 16, 23, 35 (`NOR40278863`), § 13 (`NOR40278871`), § 14 (`NOR40278872`), § 62
(`NOR40278932`), § 63 (`NOR40278922`), Anhang 1 (`NOR40278923`; die Spalten an der HTML-Tabelle geprüft).

## Geändert

1. **Solaranlage, acht weitere Länder.** Neues Modul `Bauordnung/DiagrammSolar2027.lean` mit dem gemeinsamen Zweig ab
   2027 (über `EABG.Verfahren.verfahren`); Kärnten nutzt ihn auch. Die bisherigen Landesbäume heißen `pvAlt` und gelten
   bis 31. Dezember 2026. Tirol hat jetzt ein Bild: für 2026 bleibt das Ergebnis offen (§ 28 TBO 2022, `LTI40055071`),
   ab 2027 gilt der gemeinsame Zweig. `Bauordnung.verfahrenAm` gibt ab 2027 für Photovoltaik keine Antwort des Landes.
   Neuer Monotonie-Satz `photovoltaik_kleiner_nie_strenger_am`. Querschnitt-Köpfe, Seiten `bauen-<land>-diagramm.md`,
   Bilder und `bauen-diagramme.md` nachgezogen.
2. **Fragen, Fälle, Befunde.** `TirOBG.Verfahren.solarfiktion` antwortet für Ansuchen ab 2027 `offen`; die
   Ortsbild-Fragen rechnen mit Ansuchen 2026, neu `frage_tir_solar_2027`. Fragen zu Photovoltaik in Wien nennen beide
   Zeiträume. Hinweise in `Faelle/Gartenhaus`, `Faelle/Stromvertrag`, `StmkOBG/Bewilligung`, `TirOBG/Bewilligung`,
   `site/befunde.md`. Ohne Änderung nach Durchsicht: Fragen/Energiegemeinschaften, Fragen/Strom,
   Faelle/Energiegemeinschaften, Faelle/Flaechenwidmung, `WEG/Aenderung`, `Pruefungen/Wohnungseigentumsvertrag` (nur
   Zustimmung der Eigentümer und Bauordnung bei anderem als Solar), `site/wohnen-und-miete.md`, `site/fristen.md`.
3. **Elektrizitätsrecht der Länder.** Eigene Module dazu gibt es nicht. Pflichten nach dem WElWG 2005 stehen nur im
   Kopf der Wiener Bauordnung, in den Bäumen für Wien und Burgenland (jetzt im Zweig bis 2026) und auf Länderseiten
   (mit Datum versehen).
4. **Erdwärme und Wärmepumpen.** `EABG.Verfahren` um Wasser-Wärmepumpe, Flachkollektor und Erdsonde erweitert (Anhang 1
   Z 13 bis 15), Satz `waermepumpen_erdreich`. Befunde in `WRG/Erdwaerme31c`, `Fragen/GewaesserReinhalten` und
   `site/befunde.md` um 2027 ergänzt.
5. **GewO.** `DiagrammBetriebsanlage`, `Genehmigungspflicht74` und die Seite bekamen einen Hinweis zu § 13 EABG.
   `Altanlagen376` unverändert.
6. **Freifläche.** Absatz in `bauen-diagramme.md`: was im Grünland gilt (§ 13 Abs 4 mit Anhang 1 Z 8 und 9).
7. `CORRECTIONS.md`, `Aenderungen.lean` (`test_eabg_photovoltaik_laender_2027`, `test_eabg_tirol_solarfiktion_2027`),
   `stand/EABG-20013209.json` (neues Modul bei den zitierten Bestimmungen).

## Prüfungen

- Bau aller geänderten Module, ihrer Importeure und der Importe von `tools/DotExport.lean` mit `--wfail`: erfolgreich.
- Mutation (`-j 1`): `EABG/Verfahren` 218 Mutanten, 211 gültig, 201 getötet, 10 überlebt (alle in den Werten des
  Musterfalls `hausdach`, die am Ergebnis nichts ändern); `Bauordnung.verfahrenAm` 6, 1 gültig, 1 getötet, 5 ungültig
  (die Funktion ist damit durch Mutation kaum geprüft, nur durch die Sätze); `DiagrammSolar2027` 20, 15 gültig, 15
  getötet; `TirOBG.Verfahren.solarfiktion` 39, 32 gültig, 32 getötet.
- `stellen.py` 0 Fehler; `--streng` 199 Fehler wie auf main; `check_sources.sh` 0; Übersichtstests, `hinweise.py`
  (0 Fehler, keine Hinweise zu geänderten Dateien), `kernlogik.py`, `zitate_gate.py` ohne neue Befunde.

## Offen und nicht geprüft

- Kein Gate, kein Push.
- Die Bilder wurden nicht am Bildschirm angesehen.
- Die Stände der Landesbäume („Stand 30. Dezember 2026“) wurden nicht neu gelesen.
- Ob weitere Landesgesetze (Elektrizitäts-, Naturschutz-, Raumordnungsrecht) Anzeigepflichten für Solaranlagen kennen,
  wurde nur in den vorhandenen Modulen und Seiten gesucht, nicht in den Landesrechtstexten.

## Gate

Volles Gate am 31. Dezember 2026 auf `e0cd5fc6d` (gemeinsam mit Spitalsbeitrag im Burgenland, in Niederösterreich und in Wien): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
