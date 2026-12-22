import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Eigentum
import AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag

/-!
# Inkrafttreten und Vollziehung des WGG (Art. IV, Stammfassung und Novellen)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): Art. 4 (`NOR40268887`). Im Bundesgesetz steht die Bestimmung als Art. IV (so nennt sie Art 4 Z 3).

Zitate:
* **Art. 4 WGG, Abs 1 (Ziffern):**
  * Art 4 Z 1: „Dieses Bundesgesetz tritt mit Ausnahme der §§ 13, 14, 15, 18, 19, 21 und 22 sowie des Art. II, die mit 1. Jänner 1980 in Kraft treten, am 31. März 1979 in Kraft.“
  * Art 4 Z 2: „Eine Verordnung gemäß § 13 Abs. 3 kann nach Kundmachung dieses Bundesgesetzes erlassen werden, tritt aber frühestens am 1. Jänner 1980 in Kraft.“
  * Art 4 Z 3: „§ 2 Z 2, § 14 Abs. 1, 2 und 5, §§ 14a, 14b und 14c, § 19 Abs. 1, § 20 Abs. 3, § 22 Abs. 1 Z 2, 5 und 6, § 22 Abs. 4 und 5, § 39 Abs. 9 und Art. IV Abs. 2 Z 1 in der Fassung des Bundesgesetzes BGBl. Nr. 520/1981 treten mit 1. Jänner 1982 in Kraft.“
  * Art 4 Z 4: „§ 2 Z 1 bis 3, § 7 Abs. 1 und Abs. 3 Z 5, § 13 Abs. 3, § 14 Abs. 2, § 14d, § 16 Abs. 2, § 17 Abs. 4, § 19 Abs. 1, § 22 Abs. 1 Z 6 und 7, § 28 Abs. 8 und 9, § 29 Abs. 6, § 30 Abs. 3 und Art. IV Abs. 2 Z 1 in der Fassung des Bundesgesetzes BGBl. Nr. 482/1984 treten mit 1. Jänner 1985 in Kraft.“
  * Art 4 Z 5: „§ 14 Abs. 1 Z 7, § 14 Abs. 3 bis 8, § 14a Abs. 3, § 14b Z 3a, § 14c Abs. 2 und 4, § 14d, § 19, § 20, § 22 Abs. 1 Z 2 und 7 und § 39 Abs. 3 und 9 in der Fassung des Bundesgesetzes BGBl. Nr. 559/1985 treten mit 1. Jänner 1986 in Kraft.“
  * Art 4 Z 6: „§ 13 Abs. 4, § 14 Abs. 2, 7 und 9, § 15 Abs. 1, § 19 Abs. 1, § 20, § 22 Abs. 1 und 5, § 28 Abs. 8 Z 5 und 6 sowie Art. IV Abs. 2 Z 1 in der Fassung des Bundesgesetzes BGBl. Nr. 340/1987 treten mit 25. Juli 1987 in Kraft.“
  * Art 4 Z 7: „§ 20, § 22 Abs. 1 Z 4, 11 bis 13 und Abs. 2, § 23, § 27 Z 1, § 28 Abs. 3, § 39 Abs. 18 und Art. IV Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. Nr. 68/1991 treten mit 1. März 1991 in Kraft.“
  * Art 4 Z 8: „§ 14 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 606/1991 tritt mit Ablauf des 30. September 1992 in Kraft.“
  * Art 4 Z 9: „§ 14 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 827/1992 tritt mit 1. Oktober 1992, § 30 Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 827/1992 tritt mit dem Inkrafttreten des Abkommens über den Europäischen Wirtschaftsraum in Kraft.“
  * Art 4 Z 10: „§ 1, § 7 Abs. 1, Abs. 3 Z 5 und Abs. 6, § 10 Abs. 2 und 3, § 11 Abs. 1 und 3, § 28 Abs. 7 und Abs. 8 Z 6, § 36 Abs. 1, § 36a und § 39 Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 253/1993 sowie § 39 Absatz 17a treten mit 21. April 1993 in Kraft.“
  * Art 4 Z 11: „§ 2 Z 1 bis 3, § 3 Abs. 2, § 5 Abs. 2, § 6 Abs. 1 und 2, § 7 Abs. 1 und Abs. 3 Z 4a und Z 9, § 8 Abs. 3, § 9, § 9a, § 9b, § 10 Abs. 1, § 10a, § 11 Abs. 4, § 13 Abs. 2 und Abs. 2a bis 2c, § 13 Abs. 3 und Abs. 5 bis 7, § 14 Abs. 1 bis 3, Abs. 3a und Abs. 5 sowie Abs. 7 bis 9, § 14a Abs. 3, § 14b Abs. 1 und 3, § 14c Abs. 2, § 14d Abs. 1 bis 5 sowie Abs. 7 und 9, § 15a, § 15b, § 15c, § 16, § 17 Abs. 4 und 6, § 18, § 19 Abs. 1, § 20 Abs. 1 Z 1, Abs. 2 Z 1 und 2, Abs. 5 Z 3, § 21 Abs. 1 Z 1 und Abs. 4, § 22 Abs. 1 Z 2a, 6, 6a, 7, 10 und 11a, § 22 Abs. 2 und 3, § 23 Abs. 4a und 5, § 26, § 28 Abs. 8 Z 6, § 29 Abs. 5, § 33 Abs. 2, § 36a, § 39 Abs. 4a, Abs. 8 Z 1, Abs. 9, 10 und 14, § 39 Abs. 18 Z 2 bis 4, § 39 Abs. 19 und 20, § 40, Art. II, III und IV Abs. 2 Z 1 und 2 in der Fassung des Bundesgesetzes BGBl. Nr. 800/1993 treten mit 1. Jänner 1994 in Kraft.“
* **Art. 4 WGG, Abs 1a bis 1x (Zeitpunkte):**
  * Art 4 Abs 1a: „§ 19 Abs. 3, § 20 Abs. 1 Z 1 lit. a und b, § 22 Abs. 4 Z 2 und 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 treten mit 1. März 1997 in Kraft.“
  * Art 4 Abs 1d Satz 1: „Die Aufhebung des § 30 Abs. 3 tritt mit Ablauf des 31. Dezember 1997 in Kraft.“
  * Art 4 Abs 1e Satz 1: „§ 30 samt Überschrift tritt mit Ablauf des 31. Mai 2000 außer Kraft.“
  * Art 4 Abs 1f Satz 1: „§ 7 Abs. 3 Z 6a, § 7 Abs. 4b, § 9b, § 20 Abs. 1 Z 3, § 39 Abs. 6a bis 6d und § 39 Abs. 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 treten mit 1. Jänner 2001 in Kraft.“
  * Art 4 Abs 1h: „§ 6 Abs. 1 und 2, § 14d Abs. 2 Z 1 und § 38 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 136/2001 treten mit 1. Jänner 2002 in Kraft.“
  * Art 4 Abs 1i: „§ 7 Abs. 3 Z 6a, § 7 Abs. 3 Z 12, § 7 Abs. 4b, § 7 Abs. 6 und 6a, § 13 Abs. 1, § 15 Abs. 1, § 15a, § 15b, § 15c lit. b, §§ 15d bis f, § 17a, § 17b, § 18 Abs. 3 und Abs. 3a, § 23 Abs. 4b und Abs. 4c, § 39 Abs. 6e, 6f, 21 bis 21c in der Fassung des Bundesgesetzes BGBl. I Nr. 162/2001 treten mit 1. Jänner 2002 in Kraft.“
  * Art 4 Abs 1j: „§ 15c lit. a in der Fassung des Bundesgesetzes BGBl. I Nr. 162/2001 tritt mit 1. Juli 2000 in Kraft.“
  * Art 4 Abs 1k: „§ 14d Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2002 tritt mit 1. Jänner 2002 in Kraft.“
  * Art 4 Abs 1l: „§ 15e Abs. 3 und 4, § 16 Abs. 2 bis 4 und 5a, § 21 Abs. 3, § 22 Abs. 3 und § 23 Abs. 4c in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2002 treten mit 1. Juli 2002 in Kraft.“
  * Art 4 Abs 1m: „§ 7 Abs. 5, § 11 Abs. 2, § 13 Abs. 7, § 14 Abs. 1a, 2b und 3b, § 14a Abs. 1 und 2, § 14c Abs. 1a, § 14d Abs. 1a, 4 und 8a, § 14e, § 14f, § 15 Abs. 1, § 15e Abs. 3a, § 15f, § 17b, § 18 Abs. 2 und 4, §§ 19a bis19d, § 20 Abs. 1 Z 2 bis 2b, § 20 Abs. 3a, § 20 Abs. 5 Z 2, 4 und 4a, § 22, § 23 Abs. 4c und 4d, § 27 Z 1, § 28 Abs. 7, § 33 Abs. 2, § 34 Abs. 1, § 35 Abs. 1, § 36, § 37 Abs. 3 und § 39 Abs. 29 bis 31 in der Fassung der Wohnrechtsnovelle 2006, BGBl. I Nr. 124, treten mit 1. Oktober 2006 in Kraft.“
  * Art 4 Abs 1n: „§ 7 Abs. 1 und § 14d Abs. 1a in der Fassung BGBl. I Nr. 25/2009 treten mit 1. Jänner 2009 in Kraft.“
  * Art 4 Abs 1o: „§ 9a in der Fassung des Bundesgesetzes, BGBl. I Nr. 135/2009, tritt mit 1. Jänner 2010 in Kraft.“
  * Art 4 Abs 1p Satz 1: „§ 14a Abs. 2 Z 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2014 tritt mit 1. Jänner 2015 in Kraft.“
  * Art 4 Abs 1q: „§ 1 Abs. 3, § 3, § 6 Abs. 2, § 7 Abs. 1, Abs. 3 Z 6 und Z 10, Abs. 3a, 4 bis 4d, Abs. 5 und 6, § 9 Abs. 1 und 3, § 9a Abs. 2 bis 3 sowie Abs. 5 und 6, § 9b, § 10 Abs. 1, 5 und 6, § 10a Abs. 1 und 2, § 10b, § 13 Abs. 4a und 4b, § 14 Abs. 1, 2 bis 3a, 5 und 8, § 14a, § 14b, § 14c Abs. 1 und 1a, § 14d Abs. 1a, 3 bis 5, § 15g, § 17 Abs. 1 und 3, § 17b, 17c, § 18 Abs. 3, § 19 Abs. 1, § 19d Abs. 1 Z 2, § 20 Abs. 1 Z 1 und Abs. 4, § 22 Abs. 1 Z 12, 12a, 13a und 14, § 23 Abs. 2, 4, 4c und 4e, § 24, § 28 Abs. 3, § 33 Abs. 2, § 36 Abs. 1 bis 3, § 39 Abs. 20 und Abs. 32 bis 35 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2015 treten mit 1. Jänner 2016 in Kraft, § 14c Abs. 1a jedoch mit der Maßgabe, dass die Neuregelung im Hinblick auf Maßnahmen iSd § 14a Abs. 2 Z 2b nur auf Mietverträge anzuwenden ist, die nach dem 31. Dezember 2015 geschlossen worden sind, § 13 Abs. 4a und 4b jedoch mit der Maßgabe, dass die Neuregelungen nur auf Mietverträge anzuwenden sind, die nach dem 31. Dezember 2015 geschlossen worden sind; § 13 Abs. 6, § 14 Abs. 7a, § 14d Abs. 2 und § 39 Abs. 18 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2015 treten mit 1. Juli 2016 – ungeachtet bisheriger vertraglicher Vereinbarungen – in Kraft.“
  * Art 4 Abs 1s: „§ 10a tritt mit xx. xx. xxxx in Kraft, wobei sich der zeitliche Anwendungsbereich gemäß § 8 ABGB bestimmt.“
  * Art 4 Abs 1t: „§ 7 Abs. 1a, 2 und 3 erster Satz, Abs. 3 Z 4 und 6, Abs. 4d, 4e und 7, § 8 Abs. 1, 3 bis 6, § 10a Abs. 1 lit. d und e, § 10a Abs. 2 erster Satz, Abs. 2 lit. c und d, § 10b Abs. 1 und 2, § 13 Abs. 2b, 2c und 7, § 14 Abs. 1 erster Satz, Abs. 1 Z 4, Abs. 2, Abs. 2b Z 1 bis 3, Abs. 7 Z 2a, Abs. 7a, die Überschrift vor § 14a, § 14a Abs. 2 Z 5, § 14c Abs. 1 Z 2, § 14d Abs. 1 und 5, § 15b Abs. 1 lit. b, der Einleitungssatz des § 15c lit. a, § 15c lit. a Z 2, § 15e Abs. 1, § 15f, § 15g Abs. 1 und 2, § 15h, § 17a Abs. 3, § 17b Abs. 1, § 17c, § 19 Abs. 1, § 20 Abs. 1 Z 1 lit.b und c, Abs. 1 Z 2a und 3, § 22 Abs. 1 Z 9, § 24 Abs. 1, § 25 samt Überschrift, § 26 samt Überschrift, § 30 samt Überschrift, § 33 Abs. 2, § 35 Abs. 3, § 35a, § 36b samt Überschrift, § 37 Abs. 2, § 39 Abs. 3, 3a, 36 und 37 und Artikel IV Abs. 2 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 85/2019 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * Art 4 Abs 1u: „Die §§ 9a Abs. 2, 10a, 15h, 15i samt Überschrift, 22 Abs. 1 Z 12a, 24a samt Überschrift, 27 Z 6 und 39 Abs. 38 in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2022 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * Art 4 Abs 1v: „Die §§ 5 Abs. 1 und 20 Abs. 1 Z 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2022 treten mit dem der Kundmachung folgenden Tag in Kraft, wobei sich der zeitliche Anwendungsbereich gemäß § 8 ABGB bestimmt.“
  * Art 4 Abs 1w: „Die §§ 13 Abs. 6, 14 Abs. 7a, 14d Abs. 2, 39 Abs. 18 Z 2 und Abs. 39 in der Fassung des Bundesgesetzes BGBl. I Nr. 176/2023 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * Art 4 Abs 1x Satz 1: „Die §§ 13 Abs. 6, 14 Abs. 7a, 14d Abs. 2, 39 Abs. 18 Z 2 und Abs. 40 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2025 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * Art 4 Abs 1x Satz 2: „Die durch das 3. Mietrechtliche Inflationslinderungsgesetz, BGBl. I Nr. 176/2023, für den 1. April 2025 vorgesehene Veränderung der Beträge entfällt.“
* **Art. 4 WGG, Abs 2 und 3 (Vollziehung):**
  * Art 4 Abs 2 Satz 1: „Mit der Vollziehung sind betraut:“
  * Art 4 Abs 2 Z 1: „der Bundesminister für Justiz hinsichtlich des § 9a Abs. 1, des § 10a, soweit er die Rechtsunwirksamkeit von Vereinbarungen betrifft, des § 13 Abs. 4, 5 und 6, des § 14 Abs. 1 bis 6, der §§ 14a, 14b, 14c und 14d, des § 15 Abs. 1, der §§ 15a und 15b, des § 15c, der §§ 15g bis 22, des § 37 Abs. 1 und 2, des § 39 Abs. 4, 8 bis 13, 16, 18 Z 1 bis 4 und 10 sowie Abs. 19;“
  * Art 4 Abs 2 Z 2: „der Bundesminister für Finanzen hinsichtlich des § 36a;“
  * Art 4 Abs 2 Z 3: „der Bundesminister für Justiz im Einvernehmen mit dem Bundesminister für Finanzen hinsichtlich des § 30;“
  * Art 4 Abs 2 Z 4: „die Landesregierungen, unbeschadet des Abs. 3, hinsichtlich der übrigen Bestimmungen.“
  * Art 4 Abs 3: „Die Erlassung von Durchführungsverordnungen – ausgenommen die Verordnungen gemäß § 7 Abs. 6a und § 39 Abs. 18 Z 6 – und die Wahrnehmung der Rechte des Bundes gemäß Art. 15 Abs. 8 B-VG obliegt dem Bundesminister für wirtschaftliche Angelegenheiten, wobei die Verordnungen gemäß § 19 Abs. 3 und § 23 Abs. 4 im Einvernehmen mit dem Bundesminister für Justiz zu erlassen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Zeitpunkte sind Daten: je Zeile ein Beginn, gelesen von der einen Funktion `beginnEingetreten`. Sie sagt nur, ob der genannte Beginn
eingetreten ist, nicht, ob die Fassung am Tag noch gilt. Die Ablösung durch eine spätere Fassung ist nur dort gerechnet, wo die Tabelle sie selbst
zeigt (`abgeloest`: Z 8 durch Z 9). Anwendungsregeln (welche Fälle die neue Fassung erfasst, auch Abs 1s und 1v gemäß § 8 ABGB) stehen in
`WGG.AnwendungSchlussbestimmung`; die Übergangsbestimmungen der Änderungsgesetze in `WGG.UebergangNovellen`.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): ‚WGG Art4‘ (0 Treffer) und die Volltextsuche ‚Art IV WGG Verfahren anhängig bisherige Vorschriften‘ (0 Treffer).
0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 1s lautet im RIS-Text „§ 10a tritt mit xx. xx. xxxx in Kraft“: Ein Tag ist nicht genannt, die Zeile ist offen.
* Abs 2 Z 3 nennt den § 30 für die Bundesminister für Justiz und Finanzen; Abs 1e hebt den damaligen § 30 samt Überschrift mit Ablauf des 31. Mai 2000 auf
  und Abs 1t setzt einen § 30 samt Überschrift neu. Ob die Zuweisung auch den heutigen § 30 trifft, ist offen (Eingabe).
* Abs 1 Z 9 setzt das Inkrafttreten des § 30 Abs 3 an das Inkrafttreten des Abkommens über den Europäischen Wirtschaftsraum; einen Tag nennt der Text nicht.
* Abs 2 Z 1 nennt bei § 14 die Absätze 1 bis 6 und bei § 13 die Absätze 4, 5 und 6; das Modell zählt eingeschobene Absätze innerhalb eines Bereichs
  (etwa § 14 Abs 3a) mit, einen neben einer Aufzählung eingeschobenen (§ 13 Abs 4a) nicht.

## Befunde

* **Inkrafttretensstichtage (`inkrafttreten4_grenztage`):** Jede datierte Zeile gilt am Tag davor noch nicht und an ihrem Tag.
* **Ablösung (`inkrafttreten4_z8_abgeloest`):** § 14 Abs 1 idF BGBl. Nr. 606/1991 ist ab dem Tag, an dem sein Beginn eintritt, durch die Fassung
  BGBl. Nr. 827/1992 abgelöst (beide mit 1. Oktober 1992).
* **Verknüpfung (`inkrafttreten4_abs1q_wie_vorkaufsrecht`, `inkrafttreten4_abs1t_wie_eigentum`):** Die Tage der Novellen 2015 und 2019 stimmen mit den
  Stichtagen der Module zu § 39 überein (2019 unter der Annahme der Kundmachung am 31. Juli 2019).

**Annahmen:** (1) ‚Mit Ablauf des‘ Tages wirkt ab dem Folgetag. (2) Kundmachungstage stehen nicht im Text und sind Eingabe. (3) Die Tabelle führt
je Absatz bzw. Ziffer nur den Zeitpunkt; welche Bestimmungen die Zeile nennt, steht im Zitat.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026, erster Stand: 570 Mutanten, 563 gültig, 561 getötet, 2 überlebt, 7 ungültig; überlebt in
`verordnung13Abs3Beginn` 2. statt 1. Jänner 1980 und ‚bis‘ statt ‚vor‘ (gleichwertig: am 1. Jänner 1980 ergeben beide Zweige diesen Tag). Nachlauf
der nach dem Review geänderten Definitionen (`-j 1`): `beginnEingetreten`, `abloesendeZeile`, `abgeloest`, `wertsicherung2016BeginnEingetreten`,
`start`, `betragNachInflationslinderung` ohne Überlebende; `verordnungsressort` nach Ergänzung des Satzes 58 gültige, alle getötet.

## Nicht modelliert

* Die Ablösung einer Fassung durch spätere Fassungen (außer Z 8 durch Z 9): `beginnEingetreten` bleibt für abgelöste Fassungen `.ja`,
  `abgeloest` ist offen. Außerkrafttreten ist nur bei den Aufhebungen der Abs 1d und 1e erfasst.
* Der zeitliche Anwendungsbereich der Abs 1s und 1v gemäß § 8 ABGB steht in `WGG.AnwendungSchlussbestimmung`.
* Die Wahrnehmung der Rechte des Bundes gemäß Art. 15 Abs. 8 B-VG (Abs 3): ein fester Zuständigkeitssatz ohne Voraussetzung.
* Die heutige Bezeichnung der Bundesministerien.
* @nicht-modelliert art4@NOR40268887/abs1f/satz2: RIS-Anmerkung, dass Abs 1g vom VfGH aufgehoben wurde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 4 WGG (Inkrafttreten, Vollziehung) | `inkrafttreten4_grenztage`, `inkrafttreten4_stammfassung`, `vollziehung4_justiz`, `vollziehung4_laender`, `verordnung4_ausnahmen`

namespace AustrianLawLean.WGG.Inkrafttreten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abs 1: Stammfassung -/

/-- Abs 1 Z 1: Das Bundesgesetz tritt am 31. März 1979 in Kraft, die §§ 13, 14, 15, 18, 19, 21 und 22 sowie Art. II am 1. Jänner 1980. Die
    Ausnahme nennt die Paragraphen ohne Buchstabenzusatz.

    @key art4@NOR40268887/z1 -/
def stammfassungBeginn (paragraf : Nat) (artikelII : Bool) : Datum :=
  if artikelII || decide (paragraf ∈ [13, 14, 15, 18, 19, 21, 22]) then ⟨1980, 1, 1⟩ else ⟨1979, 3, 31⟩

/-- Abs 1 Z 2: Frühester Beginn einer Verordnung gemäß § 13 Abs 3: Ein früherer gewollter Beginn verschiebt sich auf den 1. Jänner 1980.

    @key art4@NOR40268887/z2 -/
def verordnung13Abs3Beginn (gewollt : Datum) : Datum :=
  if Datum.lt gewollt ⟨1980, 1, 1⟩ then ⟨1980, 1, 1⟩ else gewollt

/-- Abs 1 Z 2: Die Verordnung kann nach Kundmachung des Gesetzes erlassen werden; zu früheren Erlassungstagen sagt der Satz nichts (offen).

    @key art4@NOR40268887/z2 -/
def verordnung13Abs3Erlassbar (kundmachung erlassen : Datum) : Wertung :=
  if Datum.lt kundmachung erlassen then .ja else .offen

/-! ## Zeitpunkte der Novellen -/

/-- Die Art des genannten Beginns. -/
inductive Start where
  /-- Mit diesem Tag. -/
  | ab (tag : Datum)
  /-- Mit Ablauf dieses Tages (auch Aufhebungen). -/
  | mitAblauf (tag : Datum)
  /-- Mit dem der Kundmachung folgenden Tag. -/
  | tagNachKundmachung
  /-- Mit dem Inkrafttreten des Abkommens über den Europäischen Wirtschaftsraum. -/
  | mitEwr
  /-- Der Text nennt keinen Tag. -/
  | ohneTag
  deriving DecidableEq, Repr

/-- Die Zeilen des Abs 1 (Ziffern 3 bis 11) und der Absätze 1a bis 1x mit Zeitpunkt. Abs 1 Z 9 nennt zwei (9a: § 14 Abs 1, 9b: § 30 Abs 3);
    Abs 1d und 1e sind Aufhebungen. Abs 1q nennt zwei Tage (qa: 1. Jänner 2016; qb: § 13 Abs 6, § 14 Abs 7a, § 14d Abs 2 und § 39 Abs 18,
    1. Juli 2016, ‚ungeachtet bisheriger vertraglicher Vereinbarungen‘). -/
inductive Zeile where
  | z3 | z4 | z5 | z6 | z7 | z8 | z9a | z9b | z10 | z11
  | abs1a | abs1d | abs1e | abs1f | abs1h | abs1i | abs1j | abs1k | abs1l | abs1m | abs1n | abs1o | abs1p | abs1qa | abs1qb
  | abs1s | abs1t | abs1u | abs1v | abs1w | abs1x
  deriving DecidableEq, Repr

/-- Der genannte Beginn je Zeile.

    @key art4@NOR40268887/z3 art4@NOR40268887/z4 art4@NOR40268887/z5 art4@NOR40268887/z6 art4@NOR40268887/z7 art4@NOR40268887/z8
    @key art4@NOR40268887/z9 art4@NOR40268887/z10 art4@NOR40268887/z11 art4@NOR40268887/abs1a art4@NOR40268887/abs1d/satz1
    @key art4@NOR40268887/abs1e/satz1 art4@NOR40268887/abs1f/satz1 art4@NOR40268887/abs1h art4@NOR40268887/abs1i art4@NOR40268887/abs1j
    @key art4@NOR40268887/abs1k art4@NOR40268887/abs1l art4@NOR40268887/abs1m art4@NOR40268887/abs1n art4@NOR40268887/abs1o
    @key art4@NOR40268887/abs1p/satz1 art4@NOR40268887/abs1q art4@NOR40268887/abs1s art4@NOR40268887/abs1t art4@NOR40268887/abs1u
    @key art4@NOR40268887/abs1v art4@NOR40268887/abs1w art4@NOR40268887/abs1x/satz1 -/
def start : Zeile → Start
  | .z3 => .ab ⟨1982, 1, 1⟩
  | .z4 => .ab ⟨1985, 1, 1⟩
  | .z5 => .ab ⟨1986, 1, 1⟩
  | .z6 => .ab ⟨1987, 7, 25⟩
  | .z7 => .ab ⟨1991, 3, 1⟩
  | .z8 => .mitAblauf ⟨1992, 9, 30⟩
  | .z9a => .ab ⟨1992, 10, 1⟩
  | .z9b => .mitEwr
  | .z10 => .ab ⟨1993, 4, 21⟩
  | .z11 => .ab ⟨1994, 1, 1⟩
  | .abs1a => .ab ⟨1997, 3, 1⟩
  | .abs1d => .mitAblauf ⟨1997, 12, 31⟩
  | .abs1e => .mitAblauf ⟨2000, 5, 31⟩
  | .abs1f => .ab ⟨2001, 1, 1⟩
  | .abs1h => .ab ⟨2002, 1, 1⟩
  | .abs1i => .ab ⟨2002, 1, 1⟩
  | .abs1j => .ab ⟨2000, 7, 1⟩
  | .abs1k => .ab ⟨2002, 1, 1⟩
  | .abs1l => .ab ⟨2002, 7, 1⟩
  | .abs1m => .ab ⟨2006, 10, 1⟩
  | .abs1n => .ab ⟨2009, 1, 1⟩
  | .abs1o => .ab ⟨2010, 1, 1⟩
  | .abs1p => .ab ⟨2015, 1, 1⟩
  | .abs1qa => .ab ⟨2016, 1, 1⟩
  | .abs1qb => .ab ⟨2016, 7, 1⟩
  | .abs1s => .ohneTag
  | .abs1t => .tagNachKundmachung
  | .abs1u => .tagNachKundmachung
  | .abs1v => .tagNachKundmachung
  | .abs1w => .tagNachKundmachung
  | .abs1x => .tagNachKundmachung

/-- **Die eine Funktion:** Ist der genannte Beginn am Tag eingetreten (bei Aufhebungszeilen: ist die Aufhebung wirksam)? Ob die Fassung am Tag
    noch gilt, sagt sie nicht (siehe `abgeloest`). Ohne Kundmachungstag, beim Abkommen über den EWR und ohne Tag ist das Ergebnis offen. -/
def beginnEingetreten (z : Zeile) (kundmachung : Option Datum) (tag : Datum) : Wertung :=
  match start z with
  | .ab d => Wertung.ofBool (Datum.le d tag)
  | .mitAblauf d => Wertung.ofBool (Datum.lt d tag)
  | .tagNachKundmachung =>
    match kundmachung with
    | none => .offen
    | some k => Wertung.ofBool (Datum.lt k tag)
  | .mitEwr => .offen
  | .ohneTag => .offen

/-- Die Zeile, die die Fassung einer Zeile ablöst, soweit die Tabelle das selbst zeigt: Z 8 und Z 9 betreffen beide § 14 Abs 1. Für die anderen
    Zeilen ist die Ablösung nicht gerechnet (`none`). -/
def abloesendeZeile : Zeile → Option Zeile
  | .z8 => some .z9a
  | _ => none

/-- Ist die Fassung der Zeile am Tag durch die spätere Fassung abgelöst? Wo die Tabelle keine spätere zeigt, ist das offen.

    @key art4@NOR40268887/z8 art4@NOR40268887/z9 -/
def abgeloest (z : Zeile) (kundmachung : Option Datum) (tag : Datum) : Wertung :=
  match abloesendeZeile z with
  | some spaeter => beginnEingetreten spaeter kundmachung tag
  | none => .offen

/-- Abs 1q letzter Halbsatz: Ist der Beginn der Wertsicherungsbestimmungen (§ 13 Abs 6, § 14 Abs 7a, § 14d Abs 2, § 39 Abs 18 idF
    BGBl. I Nr. 157/2015) eingetreten? Aus der Zeile `abs1qb` der Tabelle.

    @key art4@NOR40268887/abs1q -/
def wertsicherung2016BeginnEingetreten (tag : Datum) : Wertung :=
  beginnEingetreten .abs1qb none tag

/-- Abs 1x Satz 2: Die für den 1. April 2025 vom 3. MILG vorgesehene Veränderung der Beträge entfällt; der bisherige Betrag bleibt. Zu anderen
    Terminen ist nichts geregelt (`none`).

    @key art4@NOR40268887/abs1x/satz2 -/
def betragNachInflationslinderung (termin : Datum) (bisher : Nat) : Option Nat :=
  if termin = ⟨2025, 4, 1⟩ then some bisher else none

/-! ## Abs 2: Vollziehung -/

/-- Nummer eines Absatzes mit Buchstabenzusatz (§ 14 Abs 3a: 3, ‚a‘). -/
structure Absatz where
  nr : Nat
  zusatz : String
  deriving DecidableEq, Repr

/-- Eine Bestimmung des WGG: Paragraph, Buchstabenzusatz, Absatz und Ziffer (`none`: nicht näher bestimmt). -/
structure Bestimmung4 where
  paragraf : Nat
  zusatz : String
  absatz : Option Absatz
  ziffer : Option Nat
  deriving DecidableEq, Repr

/-- Wer nach Abs 2 zuständig ist. -/
inductive Ressort where
  | justiz
  | finanzen
  | justizEinvernehmlichMitFinanzen
  /-- Die Landesregierungen (unbeschadet des Abs 3). -/
  | landesregierungen
  /-- Nicht entschieden: Absatz bzw. Ziffer unbekannt oder die Reichweite ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Zuordnung nach dem Absatz: `justizAbsaetze` sagt, ob der Absatz genannt ist; ohne Absatz offen, sonst die Auffangregel. § 13 Abs 4a geht
    wörtlich an die Länder, weil ‚§ 13 Abs. 4, 5 und 6‘ eine Aufzählung ist; anders § 14 Abs 3a, der in den Bereich ‚1 bis 6‘ fällt. -/
def nachAbsatz (b : Bestimmung4) (justizAbsatz : Absatz → Bool) : Ressort :=
  match b.absatz with
  | none => .offen
  | some a => if justizAbsatz a then .justiz else .landesregierungen

/-- § 39 Abs 2 Z 1 Art IV: die genannten Absätze des § 39 (Abs 4, 8 bis 13, 16, 18 Z 1 bis 4 und 10, 19). -/
def vollziehung39 (b : Bestimmung4) : Ressort :=
  match b.absatz with
  | none => .offen
  | some a =>
    if a.zusatz == "" && decide (a.nr ∈ [4, 8, 9, 10, 11, 12, 13, 16, 19]) then .justiz
    else if a.nr == 18 && a.zusatz == "" then
      match b.ziffer with
      | none => .offen
      | some z => if decide (z ∈ [1, 2, 3, 4, 10]) then .justiz else .landesregierungen
    else .landesregierungen

/-- Abs 2: die Zuständigkeit je Bestimmung. `unwirksamkeit`: der Teil des § 10a, der die Rechtsunwirksamkeit von Vereinbarungen betrifft
    (‚soweit‘). `par30Lesart`: ob die Zuweisung des § 30 (Z 3) die angefragte Bestimmung trifft; offen, weil der § 30 später neu gefasst wurde. Die
    Landesregierungen sind Auffangregel nur für die übrigen Bestimmungen.

    @key art4@NOR40268887/abs2/satz1 art4@NOR40268887/abs2/z1 art4@NOR40268887/abs2/z2 art4@NOR40268887/abs2/z3
    @key art4@NOR40268887/abs2/z4 -/
def vollziehung (b : Bestimmung4) (unwirksamkeit : Bool) (par30Lesart : Wertung) : Ressort :=
  if b.paragraf == 36 && b.zusatz == "a" then .finanzen
  else if b.paragraf == 30 && b.zusatz == "" then
    match par30Lesart with
    | .ja => .justizEinvernehmlichMitFinanzen
    | .nein => .landesregierungen
    | .offen => .offen
  else if b.paragraf == 9 && b.zusatz == "a" then nachAbsatz b (fun a => a == ⟨1, ""⟩)
  else if b.paragraf == 10 && b.zusatz == "a" then (if unwirksamkeit then .justiz else .landesregierungen)
  else if b.paragraf == 13 && b.zusatz == "" then nachAbsatz b (fun a => a.zusatz == "" && decide (a.nr ∈ [4, 5, 6]))
  else if b.paragraf == 14 && b.zusatz == "" then nachAbsatz b (fun a => decide (a.nr ≤ 6))
  else if b.paragraf == 14 && decide (b.zusatz ∈ ["a", "b", "c", "d"]) then .justiz
  else if b.paragraf == 15 && b.zusatz == "" then nachAbsatz b (fun a => a == ⟨1, ""⟩)
  else if b.paragraf == 15 && decide (b.zusatz ∈ ["a", "b", "c", "g", "h", "i"]) then .justiz
  else if decide (16 ≤ b.paragraf) && decide (b.paragraf ≤ 22) then .justiz
  else if b.paragraf == 37 && b.zusatz == "" then nachAbsatz b (fun a => a.zusatz == "" && decide (a.nr ∈ [1, 2]))
  else if b.paragraf == 39 && b.zusatz == "" then vollziehung39 b
  else .landesregierungen

/-! ## Abs 3: Durchführungsverordnungen -/

/-- Wer die Durchführungsverordnung erlässt. -/
inductive Verordnungsressort where
  | wirtschaft
  | wirtschaftEinvernehmlichMitJustiz
  /-- Die Verordnungen der § 7 Abs 6a und § 39 Abs 18 Z 6 sind vom Satz ausgenommen. -/
  | ausgenommen
  | offen
  deriving DecidableEq, Repr

/-- Abs 3: Erlassung von Durchführungsverordnungen durch den Bundesminister für wirtschaftliche Angelegenheiten, die der § 19 Abs 3 und
    § 23 Abs 4 im Einvernehmen mit dem Bundesminister für Justiz. Ohne Absatz offen bei §§ 7, 19, 23 und 39, weil dort der Absatz das Ergebnis
    ändert; ebenso bei § 39 Abs 18 ohne Ziffer.

    @key art4@NOR40268887/abs3 -/
def verordnungsressort (b : Bestimmung4) : Verordnungsressort :=
  if b.zusatz == "" && b.absatz == none && decide (b.paragraf ∈ [7, 19, 23, 39]) then .offen
  else if b.paragraf == 7 && b.zusatz == "" && b.absatz == some ⟨6, "a"⟩ then .ausgenommen
  else if b.paragraf == 39 && b.zusatz == "" && b.absatz == some ⟨18, ""⟩ then
    match b.ziffer with
    | none => .offen
    | some z => if z == 6 then .ausgenommen else .wirtschaft
  else if b.zusatz == "" && ((b.paragraf == 19 && b.absatz == some ⟨3, ""⟩) || (b.paragraf == 23 && b.absatz == some ⟨4, ""⟩)) then
    .wirtschaftEinvernehmlichMitJustiz
  else .wirtschaft

/-! ## Sätze -/

/-- Stammfassung: die genannten Paragraphen 1980, die übrigen 1979, Art. II 1980; Verordnungsbeginn frühestens 1980. -/
theorem inkrafttreten4_stammfassung :
    stammfassungBeginn 13 false = ⟨1980, 1, 1⟩ ∧ stammfassungBeginn 14 false = ⟨1980, 1, 1⟩ ∧ stammfassungBeginn 15 false = ⟨1980, 1, 1⟩ ∧
    stammfassungBeginn 18 false = ⟨1980, 1, 1⟩ ∧ stammfassungBeginn 19 false = ⟨1980, 1, 1⟩ ∧ stammfassungBeginn 21 false = ⟨1980, 1, 1⟩ ∧
    stammfassungBeginn 22 false = ⟨1980, 1, 1⟩ ∧ stammfassungBeginn 20 false = ⟨1979, 3, 31⟩ ∧ stammfassungBeginn 1 false = ⟨1979, 3, 31⟩ ∧
    stammfassungBeginn 1 true = ⟨1980, 1, 1⟩ ∧ verordnung13Abs3Beginn ⟨1979, 12, 31⟩ = ⟨1980, 1, 1⟩ ∧
    verordnung13Abs3Beginn ⟨1980, 1, 1⟩ = ⟨1980, 1, 1⟩ ∧ verordnung13Abs3Beginn ⟨1981, 5, 1⟩ = ⟨1981, 5, 1⟩ ∧ verordnung13Abs3Beginn ⟨1980, 6, 1⟩ = ⟨1980, 6, 1⟩ ∧
    verordnung13Abs3Erlassbar ⟨1979, 4, 1⟩ ⟨1979, 4, 2⟩ = .ja ∧ verordnung13Abs3Erlassbar ⟨1979, 4, 1⟩ ⟨1979, 4, 1⟩ = .offen := by decide

/-- Die Zeilen, ihr Tag und der Tag davor. -/
def grenzfaelle : List (Zeile × Datum × Datum) :=
  [(.z3, ⟨1981, 12, 31⟩, ⟨1982, 1, 1⟩), (.z4, ⟨1984, 12, 31⟩, ⟨1985, 1, 1⟩), (.z5, ⟨1985, 12, 31⟩, ⟨1986, 1, 1⟩),
    (.z6, ⟨1987, 7, 24⟩, ⟨1987, 7, 25⟩), (.z7, ⟨1991, 2, 28⟩, ⟨1991, 3, 1⟩), (.z8, ⟨1992, 9, 30⟩, ⟨1992, 10, 1⟩),
    (.z9a, ⟨1992, 9, 30⟩, ⟨1992, 10, 1⟩), (.z10, ⟨1993, 4, 20⟩, ⟨1993, 4, 21⟩), (.z11, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
    (.abs1a, ⟨1997, 2, 28⟩, ⟨1997, 3, 1⟩), (.abs1d, ⟨1997, 12, 31⟩, ⟨1998, 1, 1⟩), (.abs1e, ⟨2000, 5, 31⟩, ⟨2000, 6, 1⟩),
    (.abs1f, ⟨2000, 12, 31⟩, ⟨2001, 1, 1⟩), (.abs1h, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩), (.abs1i, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩),
    (.abs1j, ⟨2000, 6, 30⟩, ⟨2000, 7, 1⟩), (.abs1k, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩), (.abs1l, ⟨2002, 6, 30⟩, ⟨2002, 7, 1⟩),
    (.abs1m, ⟨2006, 9, 30⟩, ⟨2006, 10, 1⟩), (.abs1n, ⟨2008, 12, 31⟩, ⟨2009, 1, 1⟩), (.abs1o, ⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (.abs1p, ⟨2014, 12, 31⟩, ⟨2015, 1, 1⟩), (.abs1qa, ⟨2015, 12, 31⟩, ⟨2016, 1, 1⟩), (.abs1qb, ⟨2016, 6, 30⟩, ⟨2016, 7, 1⟩)]

/-- Bei jeder datierten Zeile ist der Beginn am Tag davor noch nicht, am genannten Tag aber eingetreten; ohne Tag und beim EWR ist er offen; bei den
    Kundmachungszeilen ohne Kundmachungstag offen und ab dem Folgetag eingetreten. Der zweite Tag jedes Grenzfalls ist der Folgetag des ersten. -/
theorem inkrafttreten4_grenztage :
    (∀ f ∈ grenzfaelle, f.2.1.folgetag = f.2.2 ∧ beginnEingetreten f.1 none f.2.1 = .nein ∧ beginnEingetreten f.1 none f.2.2 = .ja) ∧
    start .z9b = .mitEwr ∧ start .abs1s = .ohneTag ∧
    (∀ z ∈ [Zeile.z9b, .abs1s], beginnEingetreten z none ⟨2026, 12, 22⟩ = .offen) ∧
    (∀ z ∈ [Zeile.abs1t, .abs1u, .abs1v, .abs1w, .abs1x],
      beginnEingetreten z none ⟨2026, 1, 1⟩ = .offen ∧ beginnEingetreten z (some ⟨2019, 7, 31⟩) ⟨2019, 7, 31⟩ = .nein ∧
      beginnEingetreten z (some ⟨2019, 7, 31⟩) ⟨2019, 8, 1⟩ = .ja) := by decide

/-- Die Wertsicherungsbestimmungen beginnen erst am 1. Juli 2016. -/
theorem inkrafttreten4_wertsicherung :
    wertsicherung2016BeginnEingetreten ⟨2016, 6, 30⟩ = .nein ∧ wertsicherung2016BeginnEingetreten ⟨2016, 7, 1⟩ = .ja := by decide

/-- Z 8 ist am Tag vor dem 1. Oktober 1992 nicht und ab diesem Tag abgelöst, sobald ihr Beginn eintritt; bei anderen Zeilen ist die Ablösung
    offen. -/
theorem inkrafttreten4_z8_abgeloest :
    abgeloest .z8 none ⟨1992, 9, 30⟩ = .nein ∧ abgeloest .z8 none ⟨1992, 10, 1⟩ = .ja ∧ beginnEingetreten .z8 none ⟨1992, 10, 1⟩ = .ja ∧
    abgeloest .z8 none ⟨2026, 12, 22⟩ = .ja ∧ abgeloest .z9a none ⟨2026, 12, 22⟩ = .offen ∧
    abgeloest .z3 none ⟨2026, 12, 22⟩ = .offen := by decide

/-- Die entfallene Veränderung: nur für den 1. April 2025 ist der bisherige Betrag geregelt. -/
theorem inkrafttreten4_abs1x :
    betragNachInflationslinderung ⟨2025, 4, 1⟩ 100 = some 100 ∧ betragNachInflationslinderung ⟨2025, 3, 31⟩ 100 = none ∧
    betragNachInflationslinderung ⟨2025, 4, 2⟩ 100 = none ∧ betragNachInflationslinderung ⟨2026, 4, 1⟩ 100 = none := by decide

/-- Der Beginn der Novelle 2015 ist an genau den Tagen eingetreten, die `WGG.VorkaufsrechtDifferenzbetrag` als Inkrafttreten führt. -/
theorem inkrafttreten4_abs1q_wie_vorkaufsrecht (k : Option Datum) (d : Datum) :
    beginnEingetreten .abs1qa k d =
      Wertung.ofBool (Datum.le AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag.inkrafttreten157von2015 d) := rfl

/-- Bei Kundmachung am 31. Juli 2019 (Annahme; der Text nennt den Tag nicht) ist der Beginn der Novelle 2019 für jeden gültigen Tag genau wie nach
    `WGG.Eigentum.nachInkrafttreten2019` eingetreten. -/
theorem inkrafttreten4_abs1t_wie_eigentum (d : Datum) (h : d.gueltig = true) :
    beginnEingetreten .abs1t (some ⟨2019, 7, 31⟩) d = Wertung.ofBool (AustrianLawLean.WGG.Eigentum.nachInkrafttreten2019 d) := by
  have e : Datum.lt ⟨2019, 7, 31⟩ d = Datum.le ⟨2019, 8, 1⟩ d := by
    obtain ⟨j, m, t⟩ := d
    simp only [Datum.gueltig, Datum.tageImMonat, Bool.and_eq_true, decide_eq_true_eq] at h
    apply Bool.eq_iff_iff.mpr
    simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    have h31 : m = 7 → t ≤ 31 := by
      intro hm
      subst hm
      simp at h
      omega
    omega
  simp [beginnEingetreten, start, AustrianLawLean.WGG.Eigentum.nachInkrafttreten2019, e]

/-- Justiz: die genannten Bestimmungen, ‚soweit‘ beim § 10a, Ziffern beim § 39 Abs 18; ohne Absatz offen. -/
theorem vollziehung4_justiz :
    vollziehung ⟨9, "a", some ⟨1, ""⟩, none⟩ false .offen = .justiz ∧ vollziehung ⟨9, "a", none, none⟩ false .offen = .offen ∧
    vollziehung ⟨9, "a", some ⟨2, ""⟩, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨10, "a", none, none⟩ true .offen = .justiz ∧ vollziehung ⟨10, "a", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨13, "", some ⟨4, ""⟩, none⟩ false .offen = .justiz ∧ vollziehung ⟨13, "", some ⟨6, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨13, "", some ⟨4, "a"⟩, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨13, "", some ⟨3, ""⟩, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨14, "", some ⟨1, ""⟩, none⟩ false .offen = .justiz ∧ vollziehung ⟨14, "", some ⟨3, "a"⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨14, "", some ⟨6, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨14, "", some ⟨7, ""⟩, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨14, "d", none, none⟩ false .offen = .justiz ∧ vollziehung ⟨15, "", some ⟨1, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨15, "", some ⟨2, ""⟩, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨15, "c", none, none⟩ false .offen = .justiz ∧ vollziehung ⟨15, "g", none, none⟩ false .offen = .justiz ∧
    vollziehung ⟨16, "", none, none⟩ false .offen = .justiz ∧ vollziehung ⟨22, "", none, none⟩ false .offen = .justiz ∧
    vollziehung ⟨20, "a", none, none⟩ false .offen = .justiz ∧
    vollziehung ⟨37, "", some ⟨2, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨4, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨8, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨13, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨19, ""⟩, none⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨18, ""⟩, some 1⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨18, ""⟩, some 10⟩ false .offen = .justiz ∧
    vollziehung ⟨39, "", some ⟨18, ""⟩, none⟩ false .offen = .offen ∧ vollziehung ⟨39, "", none, none⟩ false .offen = .offen := by
  decide

/-- Die in § 39 Abs 2 Z 1 genannten Absätze und Ziffern des § 39 und ihre Nachbarn, die nicht genannt sind; ebenso die Ränder bei §§ 13, 14,
    15 und 37. -/
theorem vollziehung4_aufzaehlungen :
    (∀ n ∈ [4, 8, 9, 10, 11, 12, 13, 16, 19], vollziehung ⟨39, "", some ⟨n, ""⟩, none⟩ false .offen = .justiz) ∧
    (∀ n ∈ [3, 5, 7, 14, 15, 17, 20], vollziehung ⟨39, "", some ⟨n, ""⟩, none⟩ false .offen = .landesregierungen) ∧
    (∀ z ∈ [1, 2, 3, 4, 10], vollziehung ⟨39, "", some ⟨18, ""⟩, some z⟩ false .offen = .justiz) ∧
    (∀ z ∈ [5, 9, 11], vollziehung ⟨39, "", some ⟨18, ""⟩, some z⟩ false .offen = .landesregierungen) ∧
    (∀ n ∈ [4, 5, 6], vollziehung ⟨13, "", some ⟨n, ""⟩, none⟩ false .offen = .justiz) ∧
    vollziehung ⟨13, "", some ⟨7, ""⟩, none⟩ false .offen = .landesregierungen ∧
    (∀ s ∈ ["a", "b", "c", "d"], vollziehung ⟨14, s, none, none⟩ false .offen = .justiz) ∧
    (∀ s ∈ ["a", "b", "c", "g", "h", "i"], vollziehung ⟨15, s, none, none⟩ false .offen = .justiz) ∧
    (∀ n ∈ [1, 2], vollziehung ⟨37, "", some ⟨n, ""⟩, none⟩ false .offen = .justiz) ∧
    vollziehung ⟨37, "", some ⟨1, "a"⟩, none⟩ false .offen = .landesregierungen := by decide

/-- Finanzen, § 30 und die Auffangregel der Landesregierungen. -/
theorem vollziehung4_laender :
    vollziehung ⟨36, "a", none, none⟩ false .offen = .finanzen ∧ vollziehung ⟨36, "b", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨30, "", none, none⟩ false .ja = .justizEinvernehmlichMitFinanzen ∧
    vollziehung ⟨30, "", none, none⟩ false .nein = .landesregierungen ∧ vollziehung ⟨30, "", none, none⟩ false .offen = .offen ∧
    vollziehung ⟨15, "d", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨14, "e", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨15, "f", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨23, "", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨12, "", none, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨39, "", some ⟨17, "a"⟩, none⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨39, "", some ⟨18, ""⟩, some 5⟩ false .offen = .landesregierungen ∧
    vollziehung ⟨37, "", some ⟨3, ""⟩, none⟩ false .offen = .landesregierungen := by decide

/-- Abs 3: die Ausnahmen, das Einvernehmen mit der Justiz und die Grundregel. -/
theorem verordnung4_ausnahmen :
    verordnungsressort ⟨7, "", some ⟨6, "a"⟩, none⟩ = .ausgenommen ∧ verordnungsressort ⟨7, "", some ⟨6, ""⟩, none⟩ = .wirtschaft ∧
    verordnungsressort ⟨39, "", some ⟨18, ""⟩, some 6⟩ = .ausgenommen ∧
    verordnungsressort ⟨39, "", some ⟨18, ""⟩, some 2⟩ = .wirtschaft ∧
    verordnungsressort ⟨39, "", some ⟨18, ""⟩, none⟩ = .offen ∧
    verordnungsressort ⟨19, "", some ⟨3, ""⟩, none⟩ = .wirtschaftEinvernehmlichMitJustiz ∧
    verordnungsressort ⟨23, "", some ⟨4, ""⟩, none⟩ = .wirtschaftEinvernehmlichMitJustiz ∧
    verordnungsressort ⟨19, "", some ⟨2, ""⟩, none⟩ = .wirtschaft ∧
    verordnungsressort ⟨19, "", some ⟨4, ""⟩, none⟩ = .wirtschaft ∧ verordnungsressort ⟨23, "", some ⟨3, ""⟩, none⟩ = .wirtschaft ∧
    verordnungsressort ⟨4, "", some ⟨4, ""⟩, none⟩ = .wirtschaft ∧ verordnungsressort ⟨5, "", some ⟨18, ""⟩, some 6⟩ = .wirtschaft ∧
    verordnungsressort ⟨39, "a", some ⟨18, ""⟩, some 6⟩ = .wirtschaft ∧ verordnungsressort ⟨39, "", some ⟨5, ""⟩, some 6⟩ = .wirtschaft ∧ verordnungsressort ⟨13, "", some ⟨3, ""⟩, none⟩ = .wirtschaft ∧
    (∀ p ∈ [7, 19, 23, 39], verordnungsressort ⟨p, "", none, none⟩ = .offen ∧ verordnungsressort ⟨p, "a", none, none⟩ = .wirtschaft) ∧
    (∀ p ∈ [6, 8, 18, 20, 22, 24, 38, 40], verordnungsressort ⟨p, "", none, none⟩ = .wirtschaft) := by
  decide

end AustrianLawLean.WGG.Inkrafttreten
