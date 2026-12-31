import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Wiener Pflanzenschutzmittelgesetz: Maßnahmen, Beschlagnahme und Verfall (§§ 10c bis 10e)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer `20000418`), § 10c (`LWI40007431`), § 10d (`LWI40007432`),
§ 10e (`LWI40007433`), alle seit 1. Jänner 2014.

Zitate (wörtlich):
* **§ 10c Abs 3:** „Die Kosten der angeordneten Maßnahmen hat der bzw. die Verfügungsberechtigte zu tragen.“
* **§ 10c Abs 4:** „oder einer nach Abs. 1 angeordneten Maßnahme entweder nicht oder nicht innerhalb der festgesetzten Frist
  nachgekommen worden sein, ist beim Magistrat Anzeige zu erstatten.“
* **§ 10d Abs 1:** „Die Aufsichtsorgane haben Pflanzenschutzmittel einschließlich ihrer Verpackungen und Etiketten vorläufig zu
  beschlagnahmen, wenn einer nach § 10c Abs. 1 angeordneten Maßnahme zur Mängelbehebung oder Risikoausschaltung nicht oder nicht
  innerhalb der festgesetzten Frist Folge geleistet wurde.“
* **§ 10d Abs 2:** „Der Magistrat hat binnen vier Wochen nach deren Durchführung die Beschlagnahme mit Bescheid anzuordnen.
  Andernfalls tritt die vorläufige Beschlagnahme außer Kraft.“
* **§ 10e Abs 1:** „Der Magistrat hat beschlagnahmte Gegenstände einschließlich ihrer Verpackungen nach Maßgabe des § 17 VStG 1991,
  BGBl. Nr. 52, für verfallen zu erklären, soferne“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Frist des § 10d Abs 2 wird für Beschlagnahmen ab dem 1. Jänner 2014 gerechnet, davor `offen`. Die übrigen Funktionen haben
keinen Stichtag.

## Rechtsprechung

Abgefragt im RIS (Titel „Wiener Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026; Suchworte zu Aufzeichnungen, Bescheinigung und Beschlagnahme bei Lvwg und Vwgh,
31. 12. 2026): keine Entscheidung mit diesem
Gesetz als Fundstelle.

## Lesarten

* **Vier Wochen:** Ende am 28. Tag nach der Durchführung; fällt er auf einen freien Tag, ist der nächste Werktag `offen`.
* **§ 10e Abs 1 Z 2 (Wortlautfrage ohne Rechtssatz):** Nach dem Wortlaut wird für verfallen erklärt, wenn Wert oder Folgen „in
  keinem Verhältnis“ zu Tat oder Vorwurf stehen. Die Gegenlesart, dass dann vom Verfall abzusehen ist, liegt nahe, steht aber nicht
  da. Bei einem (möglichen) Missverhältnis antwortet das Modell darum `offen`.
* **§ 17 VStG:** Ob dessen Voraussetzungen vorliegen, ist eine Eingabe.

## Befunde

* **Ohne Bescheid binnen vier Wochen fällt die vorläufige Beschlagnahme weg** (§ 10d Abs 2 Satz 3; ausgewiesen in
  `beschlagnahme_ohne_bescheid_erloschen`).

## Nicht modelliert

* **§ 10c Abs 1 und 2:** Welche Maßnahme angeordnet wird und ob sie verhältnismäßig ist.
* **§ 10d Abs 3 und 4, § 10e Abs 2:** Verfügungsrecht, Verwahrung, Verwertung.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p10c/abs1: Ermessen der Aufsichtsorgane, welche Maßnahme sie anordnen.
* @nicht-modelliert p10c/abs2: Verhältnismäßigkeit (Ermessen ohne eigene Rechtsfolge).
* @nicht-modelliert p10d/abs3: Verfügungsrecht über beschlagnahmte Gegenstände.
* @nicht-modelliert p10d/abs4: Verwahrung und Kennzeichnung.
* @nicht-modelliert p10e/abs2: Verwertung und Erlös.
-/

-- Modultabelle: §§ 10c bis 10e Wr. PSMG (Kosten, Anzeige, vorläufige Beschlagnahme, vier Wochen, Verfall) | `beschlagnahmeInKraft`, `verfallen`

namespace AustrianLawLean.WrPSMG.Massnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)
open AustrianLawLean.Grundlagen (Datum)

/-- Wer die Kosten angeordneter Maßnahmen trägt. -/
inductive Kostentraeger where
  | verfuegungsberechtigter
  deriving DecidableEq, Repr

/-- **Anzeige beim Magistrat** (§ 10c Abs 4): Verpflichtungen verletzt oder die Maßnahme nicht fristgerecht befolgt.

@key p10c/abs4 -/
def anzeigeZuErstatten (pflichtVerletzt massnahmeNichtFristgerecht : Wertung) : Wertung :=
  oder pflichtVerletzt massnahmeNichtFristgerecht

/-- **Wer zahlt** (§ 10c Abs 3): Kosten angeordneter Maßnahmen trägt der Verfügungsberechtigte.

@key p10c/abs3 -/
def kostentraeger (angeordnet : Bool) : Option Kostentraeger := if angeordnet then some .verfuegungsberechtigter else none

/-- **Vorläufig zu beschlagnahmen** (§ 10d Abs 1), wenn eine angeordnete Maßnahme nicht fristgerecht befolgt wurde.

@key p10d/abs1 -/
def vorlaeufigZuBeschlagnahmen (angeordnet : Bool) (nichtFristgerecht : Wertung) : Wertung :=
  if angeordnet then nichtFristgerecht else .nein

/-- **Ist die vorläufige Beschlagnahme am Tag `t` noch in Kraft?** (§ 10d Abs 2) `bescheid` ist der Tag der Erlassung des
    Bescheids (Zustellung oder mündliche Verkündung, nicht das Datum der Unterschrift). Mit rechtzeitigem Bescheid gilt von da an der Bescheid (`ja`).
    `nein` betrifft nur die vorläufige Beschlagnahme; ob ein verspätet erlassener Bescheid selbst wirkt, entscheidet die
    Funktion nicht.

@key p10d/abs2 -/
def beschlagnahmeInKraft (durchfuehrung : Datum) (bescheid : Option Datum) (t : Datum) : Wertung :=
  let frist := GrundverkehrFrist.behoerdenfrist durchfuehrung (durchfuehrung.plusTage 28)
  if Datum.lt durchfuehrung ⟨2014, 1, 1⟩ then .offen
  else match bescheid with
    | none => frist t
    | some b => if Datum.le b t then frist b else frist t

/-- **Verfall** (§ 10e Abs 1) nach Maßgabe des § 17 VStG: Ohne Missverhältnis (Z 2) entscheidet die fehlende Gewähr für die
    Einhaltung (Z 1). Mit Missverhältnis gehen Wortlaut (Verfall) und Gegenlesart (kein Verfall) auseinander: `offen`.

@key p10e/abs1 -/
def verfallen (vstg17 einhaltungGewaehrleistet missverhaeltnis : Wertung) : Wertung :=
  und vstg17 (match missverhaeltnis with
    | .nein => einhaltungGewaehrleistet.nicht
    | _ => .offen)

/-- Ausgewiesen (entfaltet nur die Definition): Kommt kein Bescheid und ist die Frist auch mit Verschiebung vorbei, ist die vorläufige Beschlagnahme erloschen. -/
theorem beschlagnahme_ohne_bescheid_erloschen (d t : Datum) (hd : Datum.lt d ⟨2014, 1, 1⟩ = false)
    (h : GrundverkehrFrist.behoerdenfrist d (d.plusTage 28) t = .nein) : beschlagnahmeInKraft d none t = .nein := by
  unfold beschlagnahmeInKraft
  simp [hd, h]

/-- Beschlagnahme am Montag, 1. März 2027: das Ende der vier Wochen fällt auf den Ostermontag, 29. März; geprüft sind der 26. und der 31. März. -/
example : beschlagnahmeInKraft ⟨2027, 3, 1⟩ none ⟨2027, 3, 26⟩ = .ja ∧
    beschlagnahmeInKraft ⟨2027, 3, 1⟩ none ⟨2027, 3, 31⟩ = .nein := by decide +kernel

/-- Beschlagnahme am 1. Juni 2027 (Dienstag): 29. Juni. -/
example : beschlagnahmeInKraft ⟨2027, 6, 1⟩ none ⟨2027, 6, 29⟩ = .ja ∧
    beschlagnahmeInKraft ⟨2027, 6, 1⟩ none ⟨2027, 6, 30⟩ = .nein ∧
    beschlagnahmeInKraft ⟨2027, 6, 1⟩ (some ⟨2027, 6, 20⟩) ⟨2027, 9, 1⟩ = .ja ∧
    beschlagnahmeInKraft ⟨2027, 6, 1⟩ (some ⟨2027, 7, 5⟩) ⟨2027, 9, 1⟩ = .nein := by decide +kernel

example : beschlagnahmeInKraft ⟨2027, 6, 1⟩ none ⟨2027, 7, 1⟩ = .nein :=
  beschlagnahme_ohne_bescheid_erloschen _ _ (by decide) (by decide +kernel)

example : beschlagnahmeInKraft ⟨2013, 12, 31⟩ none ⟨2014, 1, 2⟩ = .offen := by decide

example : anzeigeZuErstatten .nein .ja = .ja ∧ anzeigeZuErstatten .nein .nein = .nein ∧ anzeigeZuErstatten .ja .nein = .ja ∧
    anzeigeZuErstatten .offen .nein = .offen ∧ kostentraeger true = some .verfuegungsberechtigter ∧
    kostentraeger false = none ∧ vorlaeufigZuBeschlagnahmen true .ja = .ja ∧
    vorlaeufigZuBeschlagnahmen false .ja = .nein := by decide

example : verfallen .ja .nein .nein = .ja ∧ verfallen .ja .ja .ja = .offen ∧ verfallen .ja .ja .nein = .nein ∧
    verfallen .nein .nein .ja = .nein ∧ verfallen .ja .nein .offen = .offen ∧ verfallen .ja .offen .nein = .offen := by decide

end AustrianLawLean.WrPSMG.Massnahmen
