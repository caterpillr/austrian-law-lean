import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tuberkulose-Meldeverordnung: die Frist von drei Tagen (§ 1 Abs 1 TBG-MeldeV)

Fassung: RIS, Tuberkulosegesetz-Meldeverordnung (Gesetzesnummer 20009847), geltende Fassung vom 28. Dezember 2026.
Verordnung der Bundesministerin für Gesundheit und Frauen, BGBl. II Nr. 101/2017, in Kraft seit 1. Mai 2017 (§ 2). Sie
ersetzt die Durchführungsverordnung zum Tuberkulosegesetz vom 25. Februar 1969 (BGBl. Nr. 273/1969, in der Fassung BGBl. Nr. 731/1994),
die mit Ablauf des 30. April 2017 außer Kraft tritt. Dokumentnummern: § 1 `NOR40192285`, § 2 `NOR40192286`, beide ab 1. Mai 2017.

Zitat (wörtlich, RIS):
* **§ 1 Abs 1 TBG-MeldeV:** „Die im § 3 des Tuberkulosegesetzes vorgeschriebene Meldung ist innerhalb von drei Tagen nach
  Stellung der Diagnose an die Bezirksverwaltungsbehörde zu erstatten, in deren Sprengel die kranke, krankheitsverdächtige
  oder verstorbene Person ihren Wohnsitz hat bzw. hatte.“
* **§ 2 TBG-MeldeV:** „Diese Verordnung tritt mit 1. Mai 2017 in Kraft.“

Rechtsprechung: Zur Verordnung wurde im RIS keine Entscheidung gefunden (OGH, VwGH, VfGH und BVwG: 0 Treffer zum Titel).

Lesarten des Modells:
* **Fristende:** Der Text sagt nichts dazu, ob ein Ende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt.
  Die Meldung ist keine Verfahrenshandlung, daher ist offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt, und ob überhaupt verschoben
  wird. Das Modell rechnet beides (`Fristende.rechtzeitigMitOderOhneVerschiebung`) und gibt zwischen den beiden Enden `offen`.
* **Diagnose:** „Stellung der Diagnose“ ist der Tag, den der Befund nennt (Tatsache der Eingabe).
* **Zählweise:** drei Kalendertage nach dem Tag der Diagnose; der Diagnosetag selbst zählt nicht.
* **Zeitlicher Geltungsbereich:** Für Diagnosen vor dem 1. Mai 2017 sagt diese Verordnung nichts; das Ergebnis ist dann `offen`
  (die Vorgängerverordnung von 1969 ist nicht gelesen).
* **§ 5 Abs 1 TBG** (`NOR40185411`, Fassung ab 31. Juli 2016) nennt ebenfalls drei Tage nach der Diagnose für „die Meldung“, ohne
  § 3 oder § 4 zu nennen. Ob diese Meldung dieselbe ist wie die der Verordnung, sagt der Text nicht. Deshalb bleibt die Zeit vom
  31. Juli 2016 bis 30. April 2017 `offen`; das Modell rechnet § 5 nicht als eigene Regel.

## Geltungsbeginn

Die Verordnung gilt seit 1. Mai 2017 (§ 2 gelesen; die Durchführungsverordnung von 1969 tritt mit Ablauf des 30. April 2017
außer Kraft). Für Diagnosen davor gibt `meldung` `offen`; die Vorgängerregel ist nicht gelesen.

## Befunde

* **Ein Samstag als letzter Tag ist offen, kein Ja.** Diagnose am 10. Juni 2026 (Mittwoch): das rechnerische Ende ist der 13. Juni
  (Samstag). Eine Meldung am 13. Juni ist nach beiden Lesarten rechtzeitig; eine am 15. Juni (Montag) ist offen (`samstag_ende_offen`).
* **Ein Freitag als letzter Tag gilt ohne Verschiebung.** Am Samstag danach ist die Meldung nicht mehr rechtzeitig
  (`freitag_ende_nein_am_samstag`).
* **Vor dem Inkrafttreten nichts Sicheres** (`vor_inkraft_offen`).

## Nicht modelliert

* **Zuständige Bezirksverwaltungsbehörde** (Wohnsitz oder Aufenthalt, kein Wohnsitz in Österreich): Zuständigkeit, nicht gerechnet.
* **Meldeweg** (§ 1 Abs 2 bis 4: schriftlich mit Formular der Anlage, elektronisch in das Register nach § 4 EpiG 1950, Labors):
  Wahlrecht bzw. Pflicht zum Register, nicht geprüft; die Anlage (Formular, PDF) ist nicht gelesen.
* **Datensicherheit** (§ 4 Abs 12 bis 14 EpiG 1950): nicht gelesen.
* **Vorgängerverordnung von 1969** (Durchführungsverordnung): nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 1 und § 2 TBG-MeldeV | `meldung`, `samstag_ende_offen`

namespace AustrianLawLean.TBG.Meldeverordnung

open AustrianLawLean.Grundlagen

/-- Der Tag, ab dem die Verordnung gilt (§ 2: 1. Mai 2017). -/
def inkrafttreten : Datum := ⟨2017, 5, 1⟩

/-- § 1 Abs 1: drei Tage nach der Stellung der Diagnose. -/
def meldefristTage : Nat := 3

/-- Ob eine Meldung am Tag `eingang` rechtzeitig ist, wenn die Diagnose am Tag `diagnose` gestellt wurde (§ 1 Abs 1).
Für Diagnosen vor dem 1. Mai 2017 ist das Ergebnis `offen`: die Verordnung gilt dann nicht, die Vorgängerregel ist nicht gelesen. -/
def meldung (diagnose eingang : Datum) : Wertung.Wertung :=
  if !Datum.le inkrafttreten diagnose then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage diagnose meldefristTage) eingang

/-! ## Sätze -/

/-- Diagnose am Mittwoch, 10. Juni 2026: das rechnerische Ende ist der Samstag, 13. Juni. Am Montag, 15. Juni, ist die Meldung
offen: das hängt davon ab, ob das Ende verschoben wird. -/
theorem samstag_ende_offen : meldung ⟨2026, 6, 10⟩ ⟨2026, 6, 15⟩ = .offen := by decide

/-- Freitag als letzter Tag: am Samstag danach ist die Meldung nach beiden Lesarten verspätet (ohne Verschiebung, da der
Freitag kein freier Tag ist). Diagnose am 9. Juni 2026, Ende Freitag 12. Juni, Meldung Samstag 13. Juni. -/
theorem freitag_ende_nein_am_samstag : meldung ⟨2026, 6, 9⟩ ⟨2026, 6, 13⟩ = .nein := by decide

/-- Am letzten Tag der Frist ist die Meldung rechtzeitig (Freitag 12. Juni, Diagnose 9. Juni). -/
theorem freitag_ende_ja : meldung ⟨2026, 6, 9⟩ ⟨2026, 6, 12⟩ = .ja := by decide

/-- Vor dem Inkrafttreten (Diagnose am 30. April 2017) ist das Ergebnis offen; am 1. Mai 2017 gilt die Verordnung. -/
theorem vor_inkraft_offen : meldung ⟨2017, 4, 30⟩ ⟨2017, 5, 1⟩ = .offen := by decide

end AustrianLawLean.TBG.Meldeverordnung
