# Review: TirKKMG Stufen, Notfallpläne, Kräfte, Lagebild, Vergütung, Strafen, Fragen (30. 12. 2026)

Geprüft gegen den Volltext (Stand 29. 12. 2026) und `.ris-cache`, ohne RIS-Abruf und ohne Lake-Build (Ausgaben aus dem Code hergeleitet). Die Kopfzitate der fünf Module stehen wörtlich im Text. Pfade unter `AustrianLawLean/`.

## Hoch

1. **Falsche Rechtsgeschichte, falsches `offen`.** `TirKKMG/Verguetung.lean` 32, 153–156: „LTI40052139 hatte nur Abs 1, 3 bis 6“, „vor dem 1. September 2025 kannte § 26 diesen Absatz nicht“. `LTI40052139` (1. 5. bis 31. 8. 2025) enthält Abs 2 wortgleich; neu sind nur in Abs 4 die Nennung von Abs 2 und die Jahresfrist. `kommissionAnspruch ⟨2025,8,31⟩ .barauslagen false` = `offen`, richtig `ja`. Befund, Docstring und Beispiel (`… 2025,8,31 … = .offen`) korrigieren; Stichtag des Anspruchs 1. 5. 2025 (die Jahresfrist darf am 1. 9. bleiben).
2. **§ 13 Abs 1: Bundesausnahme fehlt.** `Notfallplaene.lean` 143. Text: „hat, sofern der Betrieb nicht in die Gesetzgebungszuständigkeit des Bundes fällt, spätestens drei Monate vor …“. Weder Eingabe noch Annahme noch „Nicht modelliert“. Ein Betrieb in Bundeskompetenz, Start 1. 7. 2026, Vorlage 2. 4.: Modell `nein` (zu spät), richtig: keine Pflicht nach diesem Gesetz. Ebenso `frage_tir_interner_plan` (Fragen 47).
3. **Frage zur Sperre antwortet zu weit.** Fragen 55: „durch Verordnung gesperrt … Gilt die Sperre am 1. August noch? Nein.“ § 20 Abs 2 befristet nur die nach Abs 1 (Gefahr im Verzug, Rundfunk, Lautsprecher, Amtstafel, Internet) „so kundgemachten“ Verordnungen. Die Frage nennt das nicht; eine regulär kundgemachte Sperre nach § 18 Abs 2 lit d tritt nicht nach drei Monaten außer Kraft. Voraussetzung in die Frage aufnehmen.
4. **Monatsende-Lesart ist toter Code.** `Notfallplaene.lean` 139: Der `else`-Zweig wird nur bei `r.tag = letzter` erreicht und liefert dann `r`; also immer `spaet = r`. Kopf (44–45) und Docstring (135) behaupten das Gegenteil; das Beispiel „31. Mai“ hat keinen „späteren Tag des Monats“. Gemeint ist vermutlich `d` Monatsletzter und `r` nicht: Start 30. 6. 2026, Übermittlung 31. 3. 2026 (31. 3. plus drei Monate = 30. 6.): Modell `nein`, nach der eigenen Kopf-Lesart `offen`.

## Mittel

5. **§ 4 Abs 4: sitzendes Mitglied wird widerrufen.** `Kraefte.lean` 136, 162: Feld „Gehört schon einer behördlichen Einsatzleitung an“ statt „einer anderen/weiteren“. `widerrufPflicht .einsatzleitung ⟨.ja,.ja,false,false,true⟩` = `ja` für jemanden, der nur der eigenen Einsatzleitung angehört; richtig `nein`.
6. **§ 4 Abs 4: Lesart nicht benannt.** Der Text sagt „zu Mitgliedern einer **weiteren** behördlichen Einsatzleitung“. Ob „weiteren“ auch die Angehörigen der Bundespolizei einschränkt, ist sprachlich nicht eindeutig. `Kraefte.lean` 146 („sind nie …“) und `frage_tir_polizei` lassen „weiteren“ weg. Als Lesart mit Gegenlesart nennen.
7. **§ 26 Abs 4 Satz 3: Mühewaltung.** `Verguetung.lean` 169: Der Text nennt als Fristbeginn nur „Eintritt des Verdienstentganges bzw. … Entstehen der Barauslagen“. Für die Vergütung für Mühewaltung schweigt er; die Funktion hat keinen Posten und gibt nach Jahresablauf `nein` (Befund: „ab Entstehen“ für alle). Richtig: `offen`.
8. **Scheinparameter.** `Verguetung.lean` 154: `_posten` wird nicht gelesen (AGENTS 3.2). Die Schulungsposten setzen „Teilnahme an Schulungen nach § 15“ ungeprüft voraus.
9. **Vor Inkrafttreten.** `Notfallplaene.lean` 214: `ueberpruefungUeberfaellig` hat keinen Stichtag, obwohl der Kopf „Ereignisse davor … `offen`“ zusagt: `⟨2020,1,1⟩ ⟨2024,1,1⟩ false` = `ja`.
10. **§ 25 Abs 2 lit a: „öffentlicher“ fehlt.** `Lagebild.lean` 94: `.krankenanstalt` ergibt stets `ja`; der Text nennt nur „Träger öffentlicher Krankenanstalten“. Eine private Anstalt bekäme `ja`. Die Voraussetzung steht weder am Konstruktor noch als Eingabe.

## Niedrig

- `Kraefte.lean` 59: „Nicht modelliert“ nennt § 15 Abs 1, 2, 3, 5; **Abs 4** (Teilnahmepflicht) ist aber auch nicht modelliert, obwohl der Titel § 15 führt. Ebenso fehlen § 17 Abs 1, § 19 Abs 1, § 24 Abs 4 lit a und Abs 5 (nur als Strafbarkeit in `Strafen`).
- `Kraefte.lean` 159: `imAmt` ohne Satz und Beispiel (§ 6 Abs 2 nicht abgesichert).
- `Kraefte.lean` 185: `zulaessig` prüft Umfang und Dauer nicht; nach AGENTS 3.2 besser „berechtigt …“.
- `Verguetung.lean` 47: „§ 25 … nicht modelliert“ ist überholt (`Lagebild`).
- Übersichten: Jahresfrist Lawinenkommission, Gebäude-Notfallplan (3 Monate) und § 24 Abs 1 (Verständigung) fehlen in `site/beitraege/` (`fristen`, `meldepflichten`).

Ohne Befund: Schwellen § 2 Abs 3, Stufen und Behörden (§§ 2, 3), § 12 Abs 1, 2, 9, § 28-Zuordnung und Strafrahmen, § 25-Dauergrenze, Neufassung `LTI40056622` (nur lit e neu verwiesen).

## Grenzfälle, unabhängig aus dem Text gerechnet

| Fall | erwartet | Modell |
| --- | --- | --- |
| 8 h / 101 Personen; 9 h / 100; 7 h / 101 | ja; nein; nein | gleich |
| Störung Flughafen 60 / 61 Minuten | nein / ja | gleich |
| Interner Plan, Start 1. 7. 2026, am 1. 4. / 2. 4. (Landeskompetenz) | ja / nein | gleich |
| Start 5. 10. 2026; rechnerisch So 5. 7.; Abgabe 3. / 5. / 6. 7. | ja / offen / nein | gleich |
| Änderung 1. 12. 2026, vier Wochen: 29. / 30. 12. | ja / nein | gleich |
| Betriebsaufnahme 30. 11. 2026, § 14: So 28. 2. / Mo 1. 3. 2027 | ja / offen | gleich |
| Verordnung in Kraft 30. 11. 2025: 28. 2. / 1. 3. 2026 | offen (Ablauftag) / nein | gleich |
| Barauslagen 31. 12. 2025: Antrag Do 31. 12. 2026 / 1. 1. 2027 | ja / nein | gleich |
| Barauslagen am 31. 8. 2025, Anspruch dem Grunde nach | ja | **offen** (1) |
| Start 30. 6. 2026, Abgabe 31. 3. (Monatsende-Lesart) | offen | **nein** (4) |
| Mitglied nur der eigenen Einsatzleitung: Widerruf? | nein | **ja** (5) |

## Erledigung

* 1: bestätigt (`LTI40052139` enthält Abs 2); Anspruch ab 1. Mai 2025, Text berichtigt, Jahresfrist bleibt ab 1. September 2025.
* 2: `internerPlanRechtzeitig` mit Bundesausnahme (`none`), Frage angepasst. 3: Frage nennt Gefahr im Verzug und Amtstafel.
* 4: Monatsende-Lesart greift jetzt (Stichtag Monatsletzter), mit Beispiel 30. Juni / 31. März.
* 5, 6: Feld heißt `andereEinsatzleitung`; Gegenlesart zu ‚weiteren‘ als `bestellbarGegenlesart` mit Beispiel.
* 7, 8: Mühewaltung nach Jahresablauf `offen`; der Posten wird gelesen, lit b verlangt die Schulungsteilnahme.
* 9, 10: Stichtag in `ueberpruefungUeberfaellig`; lit a nur für öffentliche Krankenanstalten.
* Niedrig: „Nicht modelliert“ ergänzt, `imAmt` mit Beispiel. `zulaessig` behält den Namen (Docstring nennt die Grenze). Übersichtsseiten: siehe Vorschlag an die Integration, nicht in diesem Zweig.
