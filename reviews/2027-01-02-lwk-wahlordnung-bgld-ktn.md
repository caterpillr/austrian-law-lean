# Semantische Gegenprüfung: K-LWKWO 1991 (Kärnten), `KtnLWKWO` und Fragen `WahlkammernKaernten`

Unabhängiges Review nur durch Lesen (kein lake, kein Gate, kein RIS). Quellen: `Krnt-10000145.txt`, `Krnt-20001044.txt` und `INDEX.md` aus dem Themenordner. Das Burgenland ist trotz des Dateinamens nicht Teil des geprüften Pakets.

## Funde

Klasse 1: falsche Antwort für Bürger. Klasse 2: Wortlaut oder Lesart. Klasse 3: Form.

* `KtnLWKWO/Wahlrecht.lean`, `wahlvorschlagEingebracht` (mit Docstring und `listeZulaessig`) | **1** | Nach § 40 Abs 1 werden bei mehr als doppelt so vielen Bewerbern die überzähligen gestrichen; als nicht eingebracht gilt ein Vorschlag nach § 34 Abs 6 (Beitrag) und § 37 Abs 2 (Unterschriften), nicht wegen einer zu langen Liste. | Bei 73 Bewerbern kommt `some false`, also „nicht eingebracht“. | `listeZulaessig` aus der Konjunktion nehmen (samt Parameter `bewerber` und „eine zulässige Liste enthält“), eigene Funktion für die Streichung nach § 40 Abs 1 (`min bewerber 72`), Satz für 73 Bewerber: eingebracht, 72 bleiben.
* `Fragen/WahlkammernKaernten.lean`, `frage_ktn_paechter_zwei_hektar` | **1** | § 17 Abs 1 Z 1 lit c verlangt für die Pacht mehr als zwei Hektar; lit d erfasst aber, wer hauptberuflich auf eigene Rechnung wirtschaftet, ohne unter lit a bis c zu fallen (dazu lit e bis g). | Antwort: „Nein“, Sie dürfen nicht wählen. Ein Pächter mit genau zwei Hektar im Hauptberuf ist nach lit d wahlberechtigt. | „Aus der Pacht allein (lit c) nicht; wer die Land- und Forstwirtschaft hauptberuflich auf eigene Rechnung ausübt, kann nach lit d wahlberechtigt sein.“ Den Satz als Aussage über lit c benennen.
* ebenda, Fragetext | **1** | Wer Eigentümer ist, ist schon ab einem Hektar wahlberechtigt (lit a). | „Sie besitzen … einen Betrieb … und führen ihn als Pächter“: Wer „besitzen“ als Eigentum liest, bekommt ein falsches „Nein“. | „Sie haben in Kärnten einen Betrieb von genau zwei Hektar gepachtet …“.
* `Wahlrecht.lean`, `grundlageAmStichtag` (Parameter `paechter`) | **1** | lit a und lit c stehen nebeneinander: Eigentum ab 1 ha oder Pacht über 2 ha. | `paechter = true` schaltet lit a ab, und es gibt nur eine Fläche. Wer 1,5 ha besitzt und daneben pachtet, bekommt `false`, wenn er `paechter` bejaht. | Zwei Eingaben (`eigentumM2`, `pachtM2`), Ergebnis `10000 ≤ eigentumM2 ∨ 20000 < pachtM2 ∨ sonstige`.
* `Wahlrecht.lean`, Parameter `landtagWahlrecht` (`wahlberechtigtNatuerlich`, Docstring `waehlbar`, „Nicht modelliert“) | **1** | § 17 Abs 1 Z 1: „ohne Unterschied der Staatsbürgerschaft“ und „vom Wahlrecht zum Kärntner Landtag nicht ausgeschlossen wären“. Gemeint sind Ausschlussgründe, nicht der Besitz des Landtagswahlrechts. | Name und Docstring („Landtagswahlrecht … erfüllt“) verlangen das Landtagswahlrecht; wer danach für eine Nichtösterreicherin `false` eingibt, erhält `.nein`. | In `nichtVomLandtagswahlrechtAusgeschlossen` umbenennen und Docstrings anpassen.
* `Fristen.lean`, Zählweise (und alle Fristfunktionen) | **2** | § 69 Abs 1: Sonn- und Ruhetage behindern Beginn und Lauf nicht; die Behörden sorgen vor. Vom Samstag steht nichts da, auch nicht „keine Verschiebung“. | „§ 69 Abs 1 sagt ausdrücklich …, das Modell rechnet daher das kalendarische Datum“; ein Fristende am Samstag (z. B. 20. 2. 2027) gilt ohne Hinweis als letzter Tag. | „ausdrücklich“ streichen, als Lesart benennen; Samstag (und ob § 33 Abs 2 AVG daneben gilt) als offene Frage nennen.
* `Fristen.lean`, „Nicht modelliert“ (Pauschale) | **2** | § 71 Abs 2 und 3; die Verordnung 20001044 enthält im gelesenen Text nur Präambel und „§ 0“, keine Beträge. | Behauptet, die Verordnung „setzt diese Beträge neu“. Das ist nicht gelesen. Dass keine Pauschale gerechnet wird, ist richtig; die 240 Euro des § 34 Abs 6 sind nicht betroffen. | „betrifft nach Titel und Präambel diese Vergütungssätze; Beträge nicht gelesen“.
* `Wahlrecht.lean` und `Fristen.lean`, `## Rechtsprechung` | **2** | Laut `INDEX.md` war es eine Titelsuche (VwGH, LVwG, VfGH; OGH nicht genannt). | „Das RIS führt … keine Rechtssätze“ sagt mehr als die Suche. | „Eine Titelsuche (VwGH, LVwG, VfGH) fand keine Rechtssätze.“
* `Wahlrecht.lean`, `zurueckziehungRechtzeitig`, Docstring | **2** | § 41 Abs 1: schriftliche Erklärung, gefertigt von mindestens der Hälfte der seinerzeitigen Unterzeichner; Abs 2: Verzicht aller Wahlwerber. Eine „Zustimmung“ gibt es nicht. | „(Erklärung, Zustimmung oder Verzicht)“; das Hälfte-Erfordernis fehlt auch unter „Nicht modelliert“. | „(Erklärung nach Abs 1 oder Verzicht nach Abs 2)“ und „nur die Frist; Unterschriften nicht modelliert“.
* `Wahlrecht.lean`, „Nicht modelliert“ | **3** | § 34 Abs 2 Satz 3 (Zurückziehung einzelner Unterschriften, zehnter Tag vor der Wahl), § 34 Abs 4 Z 1 und 3, Abs 5, § 35 (Abs 3: Vorschlag kann als nicht eingebracht gelten), § 36, § 39, § 41 Abs 3. | Nicht genannt, obwohl `wahlvorschlagEingebracht` als Gesamturteil auftritt. | Ergänzen; im Docstring „soweit hier geprüft“.
* `Fristen.lean`, Abschnitt „Frühjahr 2020“, `einsichtsfristEnde` | **3** | entfällt | „Jede Funktion dieser Datei antwortet mit `none`“, `einsichtsfristEnde` liefert aber immer ein Datum. | „Jede Funktion mit `Option`-Ergebnis“.
* `Fristen.lean`, „Nicht modelliert“ | **3** | § 26 Abs 1 Satz 1 (Verständigung binnen 24 Stunden), § 28 Abs 1 Satz 2 (Stellungnahme des Beschwerdegegners binnen zwei Tagen). | Nicht genannt. | Ergänzen.
* `Fristen.lean`, Überschrift, `-- Modultabelle`, Zitatliste | **3** | § 12 Abs 1 | § 12 wird gerechnet (`vierzehnTageNachStichtag`) und hat eine Dokumentnummer, fehlt aber in Überschrift, Modultabelle und Zitaten. | Ergänzen, dann `module_erzeugen.py`.
* `Fristen.lean`, `mandateAm`, Docstring | **3** | § 66 Abs 4 | Das innere `none` wird nur mit Gleichstand erklärt; es kommt auch bei leerer Liste oder lauter Nullstimmen. | Ergänzen.
* `Fragen`, `frage_ktn_berichtigung_20_februar` | **3** | § 25 Abs 2: „einlangen“. | „Sie geben … ab“ lässt offen, ob der Antrag an dem Tag einlangt. | „Ihr Berichtigungsantrag langt am 20. Februar 2027 beim Gemeindeamt ein.“

## Geprüft ohne Befund

* `mitglieder` (36), `fassung2016`, `fassung2018`, `fassung2025` und die Fassungsdaten gegen `INDEX.md`.
* `alterErreicht`, Wahlalter 16 und Wählbarkeitsalter 18 samt `offen` am Geburtstag nach der Wahl; § 17 Abs 2 (Stichtag); Flächengrenzen `10000 ≤` und `20000 <` in Quadratmetern; `waehlbar` (Hauptwohnsitz).
* `wahltagZulaessig` (6 = Sonntag), `wahlvorschlagRechtzeitig` (37 Tage, 13 Uhr), `unterschriftenAusreichend` (50), `kostenbeitragCent` (240 Euro), `ergaenzungRechtzeitig` und `zurueckziehungRechtzeitig` (24 Tage, einschließlich), `wahlkarteRechtzeitig` (3 Tage).
* `vierzehnTageNachStichtag`, `ersteSitzungRechtzeitig`, `auflageRechtzeitig` (14, 28, 32, einschließlich), `einsichtsfristEnde` und `berichtigungRechtzeitig` (Lesart erster Tag zählt, ausgewiesen), `einwendungRechtzeitig` (4), `entscheidungsfristBis` (6), `beschwerdeRechtzeitig` (2), `anfechtungRechtzeitig` (7), `abschlussZulaessig` (23 bis 21), `vorgezogeneStimmabgabeTag` (9).
* Vergleich der Fristfunktionen untereinander: vom Wahltag, vom Stichtag und von Zustellung oder Verlautbarung wird jeweils gleich gezählt.
* `mandateAm` mit `LWKammer.Wahlzahl.mandate`: D'Hondt nach § 66 Abs 2 bis 4, Gleichstand an der Grenze `none`.
* Die stichprobenartig verglichenen Zitate im Kopf (§§ 17, 28, 34, 66, 69) entsprechen dem Text.

## Eigene Antworten auf die vier Fragen (nur aus dem Gesetz)

1. 19. März 2027, 14 Uhr: nicht rechtzeitig (37. Tag vor dem Wahltag bis 13 Uhr).
2. Ergänzung am 1. April 2027: rechtzeitig (24. Tag vor dem Wahltag).
3. Berichtigungsantrag am 20. Februar 2027: rechtzeitig, wenn er an dem Tag einlangt (zehn Tage ab 11. Februar, erster Tag mitgezählt).
4. Pacht von genau zwei Hektar: nach lit c nein; nach lit d (hauptberuflich) oder lit e bis g möglich, als Eigentümer nach lit a ja.

## Grenztage (Wahltag 25. April 2027, Stichtag 10. Jänner 2027)

Zählregel: „am N. Tag vor dem Wahltag“ = Wahltag minus N Kalendertage, dieser Tag zählt noch. „N. Tag nach dem Stichtag“ = Stichtag plus N. „binnen N Tagen nach“ = der Ereignistag zählt nicht, letzter Tag ist Ereignis plus N. „Durch zehn Tage“ = erster Tag zählt. Keine Verschiebung.

* Vom Wahltag: § 34 Abs 1 19. 3. (13 Uhr); § 38 und § 41 1. 4.; § 40 2. 4. bis 4. 4.; § 34 Abs 2 (Unterschriften) 15. 4.; § 57a 16. 4.; § 31 22. 4.
* Vom Stichtag: §§ 11 und 12 24. 1. (Sonntag); § 14 7. 2. (Sonntag); § 24 11. 2.; Einsicht bis 20. 2. (Samstag); § 27 26. 2.
* § 67, Beispiel Verlautbarung 25. 4.: 2. 5. (Sonntag).

Alle diese Tage stimmen mit dem Modell überein (beim Einspruchsbeispiel und den übrigen Sätzen durch Lesen, nicht durch Ausführen geprüft).

## Erledigung

Geprüft gegen den Wortlaut (§ 40 Abs 1, § 17 Abs 1 Z 1, § 69, § 41 Abs 1, RIS-Volltext und Titelsuche) vor der Änderung.

| Fund | Erledigung |
| --- | --- |
| Klasse 1: `Wahlrecht.wahlvorschlagEingebracht` stellt einen Wahlvorschlag mit zu vielen Bewerbern als nicht eingebracht dar | behoben: die Liste geht nicht mehr in die Konjunktion ein; § 40 Abs 1 (Streichung) im Docstring; `listeZulaessig` bleibt als Obergrenze |
| Klasse 1: Frage „Pächter zwei Hektar“ mit pauschalem „Nein“ (lit d übersehen) | behoben: Frage und Antwort auf Pacht allein beschränkt, Hinweis auf lit d |
| Klasse 1: Frage sagt „als Pächter“ bei eigenem Betrieb | behoben: „gepachtet … Ihnen gehört keine Fläche“ |
| Klasse 1: `grundlageAmStichtag` mit einer Fläche, Pacht schaltet lit a ab | behoben: getrennt `eigentumM2` und `pachtM2`, oder-verknüpft; Theoreme und Frage angepasst |
| Klasse 1: Parameter `landtagWahlrecht` heißt wie ein Wahlrecht, Nichtösterreicher `.nein` | behoben: umbenannt in `nichtAusgeschlossen`, Docstring mit dem Wortlaut des Eingangs von § 17 Abs 1 Z 1 |
| Klasse 2: § 69 „ausdrücklich“ zum Samstag | behoben: als Lesart benannt |
| Klasse 2: Verordnung 20001044 „setzt neu“ nicht gelesen | behoben: „dürfte“, Inhalt nicht gelesen |
| Klasse 2: Rechtsprechung „keine Rechtssätze“ nur aus Titelsuche | behoben: Titelsuche und Normabfrage (Vwgh 0, Vfgh 0, Lvwg 8) getrennt angegeben; die acht Lvwg-Entscheidungen sind offen |
| Klasse 2: Zurücknahme „Zustimmung“ | behoben: „schriftliche Erklärung nach Abs 1 oder Verzicht nach Abs 2“; Unterschriftenerfordernis als ungeprüft genannt |
| Klasse 3: fehlende Nicht-modelliert-Angaben (§ 34 Abs 2 Satz 3, Abs 4, Abs 5, §§ 35, 36, 39, 41 Abs 3; § 26 Abs 1 Satz 1, § 28 Abs 1 Satz 2) | ergänzt |
| Klasse 3: „jede Funktion none“ | Satz präzisiert: nur Funktionen, die ein Datum oder eine Frist prüfen |
| Klasse 3: § 12 fehlt in Überschrift | ergänzt |
| Klasse 3: inneres `none` bei leerer Liste | im Docstring von `mandateAm` genannt |
| Klasse 3: Frage 20. Februar „geben ab“ | behoben: „langt ein“ |
| Hinweis: Burgenland nicht im Paket | nicht behoben: siehe PR.md (offene Punkte) |

Hinweis zum Review-Prozess: Die Fragen-Antworten des Reviewers (1 nein, 2 ja, 3 ja bei rechtzeitigem Einlangen, 4 nach lit c nein) stimmen mit dem überarbeiteten Modell überein.
