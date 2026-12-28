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
* **Fristende:** Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (Art 5 EuFrÜb, den der VwGH
  14. 12. 1995, 95/18/0786, auf materiellrechtliche Fristen des Verwaltungsrechts anwendet). Die Anwendung auf diese Meldefrist ist
  eine Lesart; die Verordnung selbst sagt dazu nichts.
* **Diagnose:** „Stellung der Diagnose“ ist der Tag, den der Befund nennt (Tatsache der Eingabe).
* **Zählweise:** drei Kalendertage nach dem Tag der Diagnose; der Diagnosetag selbst zählt nicht.
* **Zeitlicher Geltungsbereich:** § 5 Abs 1 TBG (`NOR40185411`, ab 31. Juli 2016) ordnet für die Meldung drei Tage nach der Diagnose
  an; § 1 Abs 1 der Verordnung wiederholt das für die Meldung nach § 3. `meldung` rechnet darum ab Diagnosen vom 31. Juli 2016.

## Geltungsbeginn

Die Verordnung gilt seit 1. Mai 2017 (§ 2 gelesen; die Durchführungsverordnung von 1969 tritt mit Ablauf des 30. April 2017
außer Kraft). Die Frist von drei Tagen steht seit 31. Juli 2016 in § 5 Abs 1 TBG. Für Diagnosen davor gibt `meldung` `offen`; die
frühere Regel ist nicht gelesen.

## Befunde

* **Ein Samstag als letzter Tag rückt auf den Montag.** Diagnose am 10. Juni 2026 (Mittwoch): das rechnerische Ende ist der 13. Juni
  (Samstag); eine Meldung am 15. Juni ist rechtzeitig, am 16. Juni nicht (`samstag_ende_montag`).
* **Ein Freitag als letzter Tag gilt ohne Verschiebung.** Am Samstag danach ist die Meldung nicht mehr rechtzeitig
  (`freitag_ende_nein_am_samstag`).
* **Vor dem 31. Juli 2016 nichts Sicheres** (`vor_inkraft_offen`).

## Nicht modelliert

* **Zuständige Bezirksverwaltungsbehörde** (Wohnsitz oder Aufenthalt, kein Wohnsitz in Österreich): Zuständigkeit, nicht gerechnet.
* **Meldeweg** (§ 1 Abs 2 bis 4: schriftlich mit Formular der Anlage, elektronisch in das Register nach § 4 EpiG 1950, Labors):
  Wahlrecht bzw. Pflicht zum Register, nicht geprüft; die Anlage (Formular, PDF) ist nicht gelesen.
* **Datensicherheit** (§ 4 Abs 12 bis 14 EpiG 1950): nicht gelesen.
* **Vorgängerverordnung von 1969** (Durchführungsverordnung): nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 1 und § 2 TBG-MeldeV | `meldung`, `samstag_ende_montag`

namespace AustrianLawLean.TBG.Meldeverordnung

open AustrianLawLean.Grundlagen

/-- Der Tag, ab dem die Dreitagesfrist gilt (§ 5 Abs 1 TBG: 31. Juli 2016; die Verordnung wiederholt sie ab 1. Mai 2017). -/
def fristGiltAb : Datum := ⟨2016, 7, 31⟩

/-- § 1 Abs 1: drei Tage nach der Stellung der Diagnose. -/
def meldefristTage : Nat := 3

/-- Ob eine Meldung am Tag `eingang` rechtzeitig ist, wenn die Diagnose am Tag `diagnose` gestellt wurde (§ 5 Abs 1 TBG, § 1 Abs 1
TBG-MeldeV). Ein freier letzter Tag rückt nach Art 5 EuFrÜb (Lesart, siehe Kopf). Diagnosen vor dem 31. Juli 2016: `offen`. -/
def meldung (diagnose eingang : Datum) : Wertung.Wertung :=
  if !Datum.le fristGiltAb diagnose then .offen
  else ((Fristende.Fristfunktion.handlung .art5).ende Fristende.argKalender
    (Datum.plusTage diagnose meldefristTage).toTag).rechtzeitig eingang.toTag

/-! ## Sätze -/

/-- Diagnose am Mittwoch, 10. Juni 2026: das rechnerische Ende ist Samstag, der 13. Juni. Am Montag, 15. Juni, ist die Meldung
rechtzeitig, am 16. Juni nicht. -/
theorem samstag_ende_montag : meldung ⟨2026, 6, 10⟩ ⟨2026, 6, 15⟩ = .ja ∧ meldung ⟨2026, 6, 10⟩ ⟨2026, 6, 16⟩ = .nein := by decide

/-- Freitag als letzter Tag (kein freier Tag): am Samstag danach ist die Meldung verspätet. Diagnose am 9. Juni 2026, Ende Freitag
12. Juni, Meldung Samstag 13. Juni. -/
theorem freitag_ende_nein_am_samstag : meldung ⟨2026, 6, 9⟩ ⟨2026, 6, 13⟩ = .nein := by decide

/-- Am letzten Tag der Frist ist die Meldung rechtzeitig (Freitag 12. Juni, Diagnose 9. Juni). -/
theorem freitag_ende_ja : meldung ⟨2026, 6, 9⟩ ⟨2026, 6, 12⟩ = .ja := by decide

/-- Diagnose am 30. Juli 2016: `offen`; ab dem 31. Juli 2016 gilt die Frist. -/
theorem vor_inkraft_offen :
    meldung ⟨2016, 7, 30⟩ ⟨2016, 8, 1⟩ = .offen ∧ meldung ⟨2016, 7, 31⟩ ⟨2016, 8, 1⟩ = .ja := by decide

end AustrianLawLean.TBG.Meldeverordnung
