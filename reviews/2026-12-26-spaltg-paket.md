# Bericht: Spaltungsgesetz vollständig, 26. 12. 2026

Branch `spaltg-paket`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Das Spaltungsgesetz war bisher nicht im Repo; nur die Steuerseite stand in `UmgrStG/Spaltung.lean` (unverändert). Jetzt sind alle Paragraphen abgedeckt. Was keine Berechnung hergibt, steht unter ‚Nicht modelliert‘.

## Was dazukommt

* `SpaltG/Spaltungsplan.lean` (§§ 1 bis 3): Aufspaltung und Abspaltung, Inhalt des Plans, Zuzahlung, Schlussbilanz, Kapital, Haftung der Organe.
* `SpaltG/Vorbereitung.lean` (§§ 4 bis 7, 16a): Bericht, Prüfung, Verzicht, Veröffentlichung, Unterlagen, Zwischenbilanz.
* `SpaltG/Beschluss.lean` (§§ 8, 10): drei Viertel, neun Zehntel, Zustimmung aller, Nachreichen, Sonderrechte.
* `SpaltG/Barabfindung.lean` (§§ 9, 11): Austritt gegen Geld, Annahme, Zahlung, Überprüfung.
* `SpaltG/Eintragung.lean` (§§ 12 bis 14, 16): Anmeldung, Beilagen, Wirkungen, Klagen danach, Auskunft.
* `SpaltG/Glaeubiger.lean` (§ 15): Mithaftung, Sicherheit, unbeschränkte Haftung ab der Klage, Anleihen.
* `SpaltG/Aufnahme.lean` (§§ 17, 19): Spaltung zur Aufnahme, Übergangsrecht.
* `Fragen/Spaltung.lean`: 5 Fragen. Zwei Fehlerseiten: § 3 Abs 5 und § 17 Z 3a.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `angebotInOrdnung` | § 2 Abs 1 Z 3, Abs 3 | zehn Prozent des anteiligen Nennkapitals; Dritte beglaubigt |
| `kapitalErhalten` | § 3 Abs 1, 2 | Summe der Nennkapitalien mindestens; gebundene Rücklagen; insoweit bei ordentlicher Herabsetzung |
| `verzichtWirksam` | § 17 Z 5 Satz 2 | bei Beteiligung einer Aktiengesellschaft sämtliche Anteilsinhaber aller Gesellschaften |
| `gesellschafterUnterrichten` | § 17 Z 5 Satz 3, § 221a Abs 5 AktG | vor der Beschlussfassung; jede wesentliche Veränderung |
| `entbehrlich` | §§ 4 Abs 2, 5 Abs 6, 6 Abs 2, 16a | schriftlich oder zur Niederschrift; gesonderte Erklärung; verhältniswahrend |
| `veroeffentlicht` | § 7 Abs 1, 1a | mindestens einen Monat vor dem Tag der Beschlussfassung |
| `kleineGruppe` | § 8 Abs 3 Z 1, 2 | insgesamt nicht mehr als ein Zehntel; überwiegend |
| `austrittsrecht` | §§ 9 Abs 1, 11 | nicht zugestimmt; Widerspruch zur Niederschrift |
| `annahmeRechtzeitig` | § 9 Abs 1, 2 | binnen zwei Monaten; einen Monat nach der letzten Bekanntmachung |
| `anmeldbarBoerse` | § 12 Abs 3 | Beendigung oder vergleichbare Auswirkungen; nur bei der Aufnahme |
| `zuKlagen`, `umstellen` | § 14 Abs 3 | gegen die neuen Gesellschaften, bei der Abspaltung gegen alle |
| `haftung`, `unbeschraenkt` | § 15 Abs 1, 3 | bis zur Höhe des Nettoaktivvermögens; gerichtlich geltend gemacht |
| `eintragungNachWartezeit` | § 17 Z 7 | ein Monat; 14 Tage |
| `neueFassung` | § 19 | Beschluss, Bestellung, Einberufung, Bereitstellung |

## Zweifel

* **Alte Mindestbeteiligung (§ 3 Abs 5):** Für kleine Beteiligungen `offen`.
* **§ 15 Abs 1, Tag der Eintragung selbst:** Gesetz ‚bis zur Eintragung‘, OGH ‚vor dem Tag‘. Das Modell sagt `offen`.
* **§ 9 Abs 2, erst annehmen, dann überprüfen lassen:** folgt aus dem Text („die das Angebot nach Abs. 1 angenommen haben“); die Folge ist hart, weil dafür nur ein Monat bleibt.
* **§ 19 Abs 4, 7 und 8:** ohne Übergangsregel; gewählt ist der Tag der Eintragung oder der Anmeldung.
* **§ 18 (bis 31. Dezember 2015):** Der alte Straftatbestand ist nicht nachgebaut, nur sein Ende.

## Gesucht

Rechtssätze nach Norm zu §§ 1 bis 19 (Justiz, VwGH, VfGH), abgefragt am 25. Dezember 2026, nach dem Review noch einmal ohne `AND` am 26. Dezember 2026. Materialien: 32 BlgNR XX. GP, 1334 BlgNR XXII. GP, 1252 BlgNR XXIV. GP.

Neu aus dem RIS geholt: das ganze Spaltungsgesetz samt alten Fassungen. Der `.ris-cache` muss vor dem Gate kopiert werden.

## Nach dem Review von #1415

Die Befunde zum Umwandlungsgesetz wurden auch hier gesucht und behoben, bevor dieser PR offen war:

* `kapitalGenuegt` kennt eigene Anteile: Müssen alle zustimmen, fehlen sie nicht (`spaltg_alle`).
* Eine zurückgenommene Klage erspart das Warten auf das Monatsende nicht.
* `anmeldungVollstaendig` verlangt mindestens eine neue Gesellschaft.
* `vertragFormUndZeit` (früher `vertragInOrdnung`) verspricht im Namen nicht mehr, als geprüft wird.

## Prüfungen

* `lake build --wfail` für die sieben Module in `SpaltG/` und `Fragen.Spaltung`: Exit 0.
* `tools/stellen.py --streng` (87 Absätze, 190 Sätze), `tools/hinweise.py`, `check_sources.sh --ohne-tests`, `hash_gate`, `kernlogik`, `test_ris`, `test_gesetze`, `test_rechtsprechung`: Exit 0. `zitate_gate` meldet nur `BVG/Gleichheit.lean`, das dieser Branch nicht ändert.

Mutationen (`tools/mutiere.py -j 1`). Nach dem ersten Lauf wurden Funktionen und Beispiele ergänzt und die geänderten Funktionen neu geprüft:

| Datei | erster Lauf: gültig / getötet | geänderte Funktionen danach: gültig / getötet |
|---|---|---|
| `Spaltungsplan.lean` | 71 / 62 | 41 / 41 |
| `Vorbereitung.lean` | 53 / 53 | – |
| `Beschluss.lean` | 66 / 64 | 23 / 23, nach dem Review 23 / 23 |
| `Barabfindung.lean` | 44 / 43 | 13 / 13 |
| `Eintragung.lean` | 53 / 53 | nach dem Review 10 / 10 |
| `Glaeubiger.lean` | 55 / 54 | 23 / 23 |
| `Aufnahme.lean` | 72 / 72 | nach dem Review 4 / 4 |

Nach dem Review von #1417 (nur die geänderten Funktionen):

| Datei | gültig / getötet | überlebt |
|---|---|---|
| `SpaltG/Aufnahme.lean` | 18 / 17 | gleichwertig: zwei Glieder eines ‚oder‘ vertauscht |
| `SpaltG/Barabfindung.lean` | 52 / 51 | Verfahrensende am Tag der Bekanntmachung; Beispiel danach ergänzt |
| `SpaltG/Eintragung.lean` | 11 / 11 | – |
| `SpaltG/Glaeubiger.lean` | 37 / 36 | gleichwertig: zwei Glieder eines ‚und‘ vertauscht |
| `SpaltG/Spaltungsplan.lean` | 15 / 15 | – |
| `SpaltG/Vorbereitung.lean` | 41 / 41 | – |
| `GmbHG/Verschmelzung96.lean` | 2 / 2 | – |
| `UmgrStG/Gesellschaftsrecht.lean` | 7 / 6 | gleichwertig: Karfreitag im Kalender, den `Regel.keine` nicht verwendet |
