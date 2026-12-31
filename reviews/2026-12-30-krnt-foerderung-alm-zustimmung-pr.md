# Review: Kärnten, K-WFG § 9 und § 35 Abs 3, K-LWG § 6b Abs 3

Gegenprüfung nach `.agents/skills/semantische-pruefung`. Keine Rechtsauskunft.

**Blinde Gegenrechnung:** 800 000 Euro Ja, genau 750 000 Euro Nein, 4,9 ha und 2,9 ha Futterfläche Nein, 5 ha ohne geprüfte Eignung
offen, 15. 12. 2020 ungeklärt und 16. 12. 2020 Mindestfläche: alle wie im Modell. Die Abweichungen unten betreffen Fälle außerhalb der Fragen.
Die Wortlaut-Zitate der Modulköpfe stimmen (mit Auge verglichen). Kein Fund der Klasse 1.

## Klasse 2

1. **Falscher Geltungsbeginn des § 9.** `KrntWFG/Foerderung.lean`, Kopf und `## Geltungsbeginn`: „§ 9 gilt seit 15. April 1993 unverändert“.
   § 9 Abs 2 im selben Dokument knüpft an den „mit 31. Dezember 1998 maßgeblichen Diskontsatz“ an; dieser Wortlaut kann 1993 nicht gegolten
   haben. Das Datum ist nur die RIS-Angabe zur Dokumentfassung. Eingabe: Förderung aus 1994, `verzinsung` liefert Basiszinssatz plus 4, den
   es damals nicht gab. Behebung: Satz streichen; schreiben, dass der heutige Wortlaut frühestens auf eine Änderung um 1999 zurückgehen kann,
   frühere Fassungen nicht gelesen sind und `verzinsung`/`verzinsungAusgeloest` nur für die heutige Fassung gelten (oder Stichtag mit `none`).
   Ebenso die Zeile „keine spätere Änderung im RIS“ ergänzen.
2. **Fehlende Voraussetzung „Einzelförderung“.** `zustimmungLitA`, `zustimmungErforderlich`, `zustimmungErforderlichAm`: § 35 Abs 3 lit a
   gilt „zu Einzelförderungen, die einen Förderungsbetrag von 750.000 Euro überschreiten“. Die Funktionen nehmen nur einen Betrag. Eingabe:
   800 000 Euro als Summe mehrerer Förderungen oder Volumen einer Förderungsaktion ergibt sicher `ja`. Weder Eingabe noch „Nicht modelliert“.
   Behebung: Eingabe `einzelfoerderung : Wertung` (lit a = und) oder als Annahme im Kopf und Docstring: `betragCent` ist der Betrag einer
   Einzelförderung.

## Klasse 3

3. **Übergangsrecht falsch zugeordnet.** `## Nicht modelliert` sagt, die Fundstelle der Schilling-Regel sei „nicht eindeutig zugeordnet“. Der
   Volltext sagt: Art. II LGBl. Nr. 48/2000, Abs 2. Das Prüfblatt schreibt die Regel § 39 Abs 2 zu; § 39 Abs 2 ordnet etwas anderes an
   („Förderungen, die vor dem Inkrafttreten dieses Gesetzes beantragt worden sind“: bisheriges Recht) und fehlt im Modul. Behebung: beides
   richtig nennen.
4. **§ 35 Abs 8 gibt es nicht.** `## Nicht modelliert`: „§ 35 Abs 1, 2, 2a, 4 und 8 (… Evaluierung)“. § 35 (`LKT40020086`) hat Abs 1, 2, 2a,
   3, 4. Behebung: „und 8“ und „Evaluierung“ streichen, ebenso im Prüfblatt.
5. **Ungenaue Umschreibungen.** Kopf zu § 9 Abs 1 lit b: „nicht rechtzeitig oder nicht zumutbar durchgeführt“; Text: „nicht innerhalb eines
   zumutbaren Zeitraumes oder nicht rechtzeitig“, und nur „durch ein Verschulden“. Lit c: nicht jede Auflage, sondern „den Erfolg der geförderten
   Maßnahme … sichernde Auflagen, Bedingungen oder Befristungen“. § 35 Abs 3 lit c: es fehlt „hinsichtlich eines Kuratoriumsmitgliedes“
   (Eingabe `befangen` so beschreiben).
6. **Befunde aus der Definition.** `verzinsung_mindestens_referenz`, `verzinsung_mindestens_basis_plus_vier` (Eigenschaften von `max`) und
   `alm_flaeche_fehlt_nein` (Zweig des `if`) stehen unter `## Befunde`. Behebung: dort streichen oder als Entfaltung der Definition ausweisen.
7. **Übersichtszeile** (`site/beitraege/befunde/APneu.md`): „Das Modell zeigt, wo die Gesetze offen lassen: der Basiszinssatz ist eine Eingabe“.
   Der Basiszinssatz ist in § 9 Abs 2 und 3 geregelt, nur nicht nachgerechnet. Ebenso fehlen „Organmitglied/Befangenheit“ neben der Schwelle
   und die Eignung neben der Almfläche. Behebung: „nicht nachgerechnet“ statt „offen“, Bedingungen ergänzen.
8. **Frage zur Eignung** (`frage_alm_eignung_offen`): „Kulturfläche … und sie ist eine landwirtschaftliche Kulturfläche“ doppelt; die Antwort
   nennt Entfernung und Höhenlage, nicht die „verkürzten Vegetationsperioden“.
9. **Prüfblatt** (Arbeitsunterlage): K-LWG § 19 hat die Überschrift „Inkrafttreten“ (1. 7. 1997; Abs 1a: § 5 erst 2001), nicht „fehlt, nicht
   gelesen“. Tabelle 3 führt die Normsuchen noch als „offen: Reader angefordert“, die Modulköpfe berichten sie als gelaufen. § 19 bis § 21
   nachgelesen: kein Einfluss auf § 6b. Abfrage „Kärntner Landwirtschaftsgesetz § 6b“ (Vwgh, Rechtssätze) wiederholt: 0 Treffer.

## Erledigung (30. Dezember 2026)

Befunde 1 bis 8 behoben: falsches Datum zu § 9 gestrichen (1), Eingabe `einzel` für Einzelförderungen mit Satz
`keine_einzelfoerderung_nein` (2), Übergangsregeln richtig zugeordnet (3), „Abs 8“ gestrichen (4), Umschreibungen am Wortlaut
(5), Entfaltungen ausgewiesen (6), Befundzeile und Frage zur Eignung neu gefasst (7, 8). Befund 9 betrifft nur eine
Arbeitsunterlage.
