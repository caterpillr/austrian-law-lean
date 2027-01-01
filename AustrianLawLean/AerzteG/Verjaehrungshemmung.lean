import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Hemmung der Verjährung von Schadenersatz durch Verhandlung und Vermittlung (§ 58a)

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer `10011138`: § 58a (`NOR40190744`).

RIS, geltende Fassung am 1. Jänner 2027 (CC BY 4.0), in Kraft seit 1. Dezember 2016.

* **§ 58a Abs 1:** Nach schriftlich erhobener Forderung ist der Fortlauf der Verjährungsfrist von dem Tag an gehemmt, an dem die Schädigerin
  oder der Schädiger, die Vertretung, der Haftpflichtversicherer oder der Rechtsträger der Krankenanstalt „schriftlich erklärt hat, zur
  Verhandlung über eine außergerichtliche Regelung der Angelegenheit bereit zu sein“.
* **§ 58a Abs 2:** Wird eine Patientenanwaltschaft oder ärztliche Schlichtungsstelle „schriftlich um Vermittlung ersucht“, ist die Frist „von dem
  Tag an, an welchem dieses Ersuchen … einlangt, gehemmt“.
* **§ 58a Abs 3:** Die Hemmung endet mit der schriftlichen Erklärung, dass die Vergleichsverhandlungen gescheitert sind, „spätestens aber 18
  Monate nach Beginn des Laufes dieser Hemmungsfrist“.

## Geltungsbeginn

Die gelesene Fassung gilt seit 1. Dezember 2016. Davor antworten die Funktionen `offen`.

## Annahmen

* Die Bestimmung betrifft Forderungen gegen Ärztinnen und Ärzte (`arztSache`). Für andere Berufe (etwa Zahnärzte oder Pflege) ist sie nicht
  geprüft.
* 18 Monate enden am Monatstag des Beginns 18 Monate später (Monatsletzter, wenn es ihn nicht gibt). Wie sich die Hemmung auf die
  Restfrist auswirkt (ABGB), rechnet das Modul nicht.

## Rechtsprechung

RIS-Abfrage am 1. Jänner 2027 (`ris.py judikatur "ÄrzteG §58a"`, nur Rechtssätze): OGH drei Treffer, alle gelesen; VwGH kein Treffer; VfGH
nicht abgefragt; Entscheidungstexte nicht durchsucht.

* RS0121579 (OGH, 10Ob57/06i): »dass die Hemmung ab ihrem Eintritt höchstens 18 Monate dauern darf« (`hemmungEnde`).
* RS0131988 (OGH, 9Ob64/17b, zu Abs 1 in der Fassung BGBl I Nr 110/2001): Die Erklärung der Schädigerin oder des Schädigers gegenüber der
  Schlichtungsstelle beendet die Hemmung erst mit dem »Zugang dieser Erklärung beim vermeintlich Geschädigten«. Daher ist `gescheitert` der Tag
  dieses Zugangs.
* RS0121580 (OGH, 10Ob57/06i): Eine bloß im Protokoll festgehaltene Meinung eines Vorsitzenden ist keine solche Erklärung (Eingabe
  `gescheitert`).

## Nicht modelliert

* Die Verjährung selbst (§ 1489 ABGB: `ABGB.VerjaehrungSchadenersatz`) und die Verrechnung der gehemmten Zeit.
-/

-- Modultabelle: § 58a Ärztegesetz 1998: Hemmung der Verjährung durch Verhandlung und Vermittlung, höchstens 18 Monate | `hemmung_endet_spaetestens_nach_18_monaten`

namespace AustrianLawLean.AerzteG.Verjaehrungshemmung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten der gelesenen Fassung. -/
def fassungStichtag : Datum := ⟨2016, 12, 1⟩

/-- Beginn einer Hemmung. -/
inductive Beginn where
  /-- Die Verjährungsfrist ist ab diesem Tag gehemmt. -/
  | ab (d : Datum)
  /-- Dieser Weg hemmt nicht. -/
  | keine
  /-- Nicht entschieden (Fassung nicht gelesen oder Stelle nicht genannt). -/
  | offen
  deriving DecidableEq, Repr

/-- Wer die Verhandlungsbereitschaft erklärt (§ 58a Abs 1 Z 1 bis 4). -/
inductive Erklaerende where
  | schaedigerin
  | vertretung
  | haftpflichtversicherer
  | krankenanstaltsTraeger
  | andere
  deriving DecidableEq, Repr

/-- § 58a Abs 1: Nach schriftlich erhobener Forderung hemmt die schriftliche Erklärung, zur Verhandlung bereit zu sein, ab ihrem Tag
`erklaert`. Ohne schriftliche Forderung oder ohne schriftliche Erklärung hemmt dieser Weg nicht; erklärt jemand anderer, ist der Weg nicht
geregelt (`offen`).
    @key 10011138/p58a/abs1/satz1
    @key 10011138/p58a/abs1/z1-4
    @key 10011138/p58a/abs1/s1 -/
def beginnDurchVerhandlung (arztSache forderungSchriftlich erklaerungSchriftlich : Bool) (wer : Erklaerende) (erklaert : Datum) : Beginn :=
  if !arztSache then .offen
  else if Datum.lt erklaert fassungStichtag then .offen
  else if !forderungSchriftlich || !erklaerungSchriftlich then .keine
  else match wer with
    | .andere => .offen
    | _ => .ab erklaert

/-- Wen man um Vermittlung ersucht (§ 58a Abs 2). -/
inductive Vermittlungsstelle where
  | patientenanwaltschaft
  | aerztlicheSchlichtungsstelle
  | andere
  deriving DecidableEq, Repr

/-- § 58a Abs 2: Ein schriftliches Ersuchen um Vermittlung an die Patientenanwaltschaft oder eine ärztliche Schlichtungsstelle hemmt ab dem
Tag des Einlangens `einlangen`. Ein mündliches Ersuchen hemmt nach dieser Bestimmung nicht; bei anderen Stellen ist nichts geregelt (`offen`).
Ersuchen darf die geschädigte oder die schädigende Person oder ihre Vertretung (hier vorausgesetzt).
    @key 10011138/p58a/abs2 -/
def beginnDurchVermittlung (arztSache ersuchenSchriftlich : Bool) (stelle : Vermittlungsstelle) (einlangen : Datum) : Beginn :=
  if !arztSache then .offen
  else if Datum.lt einlangen fassungStichtag then .offen
  else match stelle with
    | .andere => .offen
    | _ => if ersuchenSchriftlich then .ab einlangen else .keine

/-- § 58a Abs 3: Ende der Hemmung: die schriftliche Erklärung, dass die Verhandlungen gescheitert sind (`gescheitert`; von Geschädigter oder
Geschädigtem, Schädigerin oder Schädiger, Vertretung, Patientenanwaltschaft oder Schlichtungsstelle), spätestens 18 Monate nach dem Beginn.
Eine Erklärung vor dem Beginn zählt nicht. `gescheitert` ist
der Tag, an dem die Erklärung zugeht (siehe Rechtsprechung).
    @key 10011138/p58a/abs3/satz1
    @key 10011138/p58a/abs3/z1
    @key 10011138/p58a/abs3/z2
    @key 10011138/p58a/abs3/s1 -/
def hemmungEnde (beginn : Datum) (gescheitert : Option Datum) : Datum :=
  let spaetestens := Datum.plusMonate beginn 18
  match gescheitert with
  | some g => if Datum.le beginn g && Datum.lt g spaetestens then g else spaetestens
  | none => spaetestens

/-- § 58a Abs 4: Wirkt die versicherte Person bei bestehender Haftpflichtversicherung an der objektiven Sachverhaltsfeststellung mit, ist das
keine Obliegenheitsverletzung, die den Versicherer leistungsfrei macht (`nein`). Sonst `offen`.
    @key 10011138/p58a/abs4 -/
def obliegenheitsverletzung (haftpflichtBesteht mitgewirkt : Wertung) : Wertung :=
  match haftpflichtBesteht, mitgewirkt with
  | .ja, .ja => .nein
  | _, _ => .offen

/-- Die Hemmung dauert nie länger als 18 Monate. -/
theorem hemmung_endet_spaetestens_nach_18_monaten (b : Datum) :
    hemmungEnde b none = Datum.plusMonate b 18 := rfl

/-- **Beispiele:** Ersuchen am 1. Dezember 2016 hemmt, am 30. November ist die Fassung nicht gelesen; mündlich hemmt nicht. -/
theorem beispiel_vermittlung :
    beginnDurchVermittlung true true .patientenanwaltschaft ⟨2016, 12, 1⟩ = .ab ⟨2016, 12, 1⟩ ∧
      beginnDurchVermittlung true true .aerztlicheSchlichtungsstelle ⟨2027, 3, 2⟩ = .ab ⟨2027, 3, 2⟩ ∧
      beginnDurchVermittlung true false .patientenanwaltschaft ⟨2027, 3, 2⟩ = .keine ∧
      beginnDurchVermittlung true true .andere ⟨2027, 3, 2⟩ = .offen ∧
      beginnDurchVermittlung false true .patientenanwaltschaft ⟨2027, 3, 2⟩ = .offen ∧
      beginnDurchVermittlung true true .patientenanwaltschaft ⟨2016, 11, 30⟩ = .offen := by
  decide +kernel

theorem beispiel_verhandlung :
    beginnDurchVerhandlung true true true .schaedigerin ⟨2027, 3, 2⟩ = .ab ⟨2027, 3, 2⟩ ∧
      beginnDurchVerhandlung true true true .vertretung ⟨2016, 12, 1⟩ = .ab ⟨2016, 12, 1⟩ ∧
      beginnDurchVerhandlung true true true .haftpflichtversicherer ⟨2027, 3, 2⟩ = .ab ⟨2027, 3, 2⟩ ∧
      beginnDurchVerhandlung true true true .krankenanstaltsTraeger ⟨2027, 3, 2⟩ = .ab ⟨2027, 3, 2⟩ ∧
      beginnDurchVerhandlung true true true .andere ⟨2027, 3, 2⟩ = .offen ∧
      beginnDurchVerhandlung true false true .schaedigerin ⟨2027, 3, 2⟩ = .keine ∧
      beginnDurchVerhandlung true true false .schaedigerin ⟨2027, 3, 2⟩ = .keine ∧
      beginnDurchVerhandlung false true true .schaedigerin ⟨2027, 3, 2⟩ = .offen ∧
      beginnDurchVerhandlung true true true .schaedigerin ⟨2016, 11, 30⟩ = .offen := by
  decide +kernel

theorem beispiel_ende :
    hemmungEnde ⟨2027, 3, 2⟩ none = ⟨2028, 9, 2⟩ ∧ hemmungEnde ⟨2027, 3, 2⟩ (some ⟨2027, 5, 1⟩) = ⟨2027, 5, 1⟩ ∧
      hemmungEnde ⟨2027, 3, 2⟩ (some ⟨2027, 3, 2⟩) = ⟨2027, 3, 2⟩ ∧ hemmungEnde ⟨2027, 3, 2⟩ (some ⟨2027, 3, 1⟩) = ⟨2028, 9, 2⟩ ∧
      hemmungEnde ⟨2027, 3, 2⟩ (some ⟨2028, 9, 2⟩) = ⟨2028, 9, 2⟩ ∧ hemmungEnde ⟨2027, 3, 2⟩ (some ⟨2029, 1, 1⟩) = ⟨2028, 9, 2⟩ := by
  decide +kernel

example : obliegenheitsverletzung .ja .ja = .nein ∧ obliegenheitsverletzung .ja .nein = .offen ∧ obliegenheitsverletzung .nein .ja = .offen ∧
    obliegenheitsverletzung .offen .ja = .offen := by decide

end AustrianLawLean.AerzteG.Verjaehrungshemmung
