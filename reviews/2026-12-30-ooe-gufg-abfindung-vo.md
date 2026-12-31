# Gegenprüfung: OÖ Verordnung über die Abfindung von Versehrtenrenten (Gesetzesnummer 10000096), 30. 12. 2026

Geprüft: `AustrianLawLean/OoGemUnfallVO/Abfindung.lean`, `AustrianLawLean/Fragen/OoGemUnfallVO.lean`, Eintrag in `site/beitraege/befunde/APneu.md`.

## Eigene Lesart vor dem Modell (nur Gesetzestext)

(a) 33 Jahre, 3 Jahre: 8,5. (b) 65, 27 Jahre: 6,0. (c) 22, 11 Jahre: der Text nennt keine Zahl. (d) Stichtag am Unfallstag: Spalte „bis zwei Jahre“.
(e) Zeilen: Alter am Stichtag (§ 2). Spalten: bis 2; mehr als 2, 4, 6, 8, 10 Jahre seit dem Unfall. Zeile „unter 25“: nur 7,0 9,0 11,0 13,0.

## Verglichen und ohne Befund

Alle Tabellenzahlen (10 Zeilen), Zeilenzuordnung 25/30/…/65, Spaltenzuordnung, 14-facher Monatsbetrag, Zehntel, die Zahlen der Beispiele.
Nachgerechnet: Stichtag am Unfallstag und am 2. Jahrestag → erste Spalte, Tag danach → zweite; 29. Februar geklemmt wie beschrieben.
Nicht nachgeprüft: „seit 3. Februar 1972 unverändert“ und die Suche nach Rechtsprechung (Vwgh, Lvwg, Vfgh).

## Befunde

### Klasse 1 (falsches Ergebnis)

1. `Fragen.OoGemUnfallVO`, Frage zu `frage_unter25_offen`: „Ich war 22 Jahre alt, als ich … verletzt wurde. Der Unfall war vor mehr als zehn Jahren“, Antwort „Offen“.
   Das ist falsch. Maßgeblich ist das Alter am Stichtag (§ 2), diese Person ist dann mindestens 32. Der Faktor steht in der Tabelle
   (Geburt 1. 1. 1991, Unfall 1. 1. 2013, Stichtag 1. 6. 2023: `faktorZehntel` = `some 150`).
   Der Satz rechnet einen anderen Fall (Geburt 2001, also 22 am Stichtag und 12 beim Unfall). Richtig wäre „Ich bin heute 22“; ein lebensnäheres Alter beim Unfall wäre gut.

### Klasse 2 (falsche Aussage im Text)

2. Modulkopf `Abfindung.lean`: „Die Tabelle steht im RIS-Text ohne Zeilen- und Spaltentrennung.“ Das RIS-HTML setzt jede Zeile als eigenen
   vorformatierten Absatz, die Spalten sind mit Leerzeichen ausgerichtet. Nur der Textauszug verliert das. Die vier Zahlen „unter 25“ stehen dort unter den ersten vier Spalten.
3. Modulkopf, Befunde: „Die Faktoren nehmen mit dem Alter ab und mit der Zeit zu. Der Satz über die Spalten prüft das“. In der Zeile 65+ stehen 5,8 5,8 und 5,9 5,9
   (kein strenges Zunehmen). Die Zeitrichtung beweist `zeile_zeit_nicht_fallend` (nur „nicht fallend“), `spalte_alter_nicht_steigend` betrifft nur das Alter.
   Ebenso `APneu.md`: „steigt mit der Zeit“ → „sinkt nicht“.
4. `APneu.md`: „für mehr als acht Jahre seit dem Unfall gibt das Modell keine Abfindung“. `none` heißt „der Text nennt keine Zahl“, nicht „keine Abfindung“.
   Der Satz muss auch sagen, dass er nur für unter 25-Jährige gilt und dass die Frage offen ist.

### Klasse 3 (Formulierung, Form)

5. Fragen 2 und 3 sowie `zeile_zeit_nicht_fallend`, `spalte_alter_nicht_steigend`, `faktor_vor_unfall` und drei Beispiele beginnen mit `/-` statt `/--` (Beispiele: Kommentar ist unschädlich).
   Fragen und Sätze haben so keinen Doc-Kommentar. Der erste Kommentar „Konsistenzsatz …“ steht im Abschnitt `/-! ## Sätze`, nicht am Satz.
6. `faktorZehntel` fängt unmögliche Eingaben nicht ab: Geburt nach Stichtag oder Unfall liefert eine Zahl (Geburt 2030, Unfall 2020, Stichtag 2021: `some 70`).
7. Modulkopf, „Geltungsbeginn“: „setzt keinen früheren Stichtag voraus“ ist unverständlich; das Modell prüft keinen Geltungsbeginn und rechnet für jeden Stichtag. Das RIS nennt LGBl. Nr. 3/1972, der Kopf nicht.
8. Keine Zeile `-- Modultabelle:` im Modul.
9. **Das Gate schlägt fehl:** `python3 tools/stellen.py` meldet `FEHLER` für `Abfindung.lean`: der Einleitungssatz von § 1 (`10000096/p1/t1`) hat weder `@key`
   noch `@nicht-modelliert` (dazu zwei Warnungen für Satz 1 und 2).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| K1 Frage 2 (Alter beim Unfall statt heute) | Frage umformuliert: „heute 22 Jahre alt … vor mehr als zehn Jahren verletzt“ |
| K2 Kopf: RIS-Text ohne Trennung | Kopf korrigiert: Text-Export ohne Trennung, HTML mit Spalten |
| K2 „Faktoren nehmen mit der Zeit zu“ | auf „nicht ab“ präzisiert |
| K3 unmögliche Eingabe (Geburt nach Stichtag) | `faktorZehntel` liefert `none` |
| K3 `tools/stellen.py` § 1 p1/t1 | Schlüssel `10000096/p1/t1` am Grundsatz-Satz gesetzt |
| K3 Modultabelle, Geltungsbeginn | offen gelassen: keine Tabellenzeile; Geltungsbeginn im Kopf |
| Nicht nachgeprüft: 1. 1972 | offen: nur aus dem Index der Nacht |
| `APneu.md` (fremde Datei) | nicht geändert, kein Befund dieses Pakets |
