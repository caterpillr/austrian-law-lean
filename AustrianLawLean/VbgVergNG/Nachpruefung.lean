import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Vorarlberger Vergabenachprüfungsgesetz: Fristen der Nichtigerklärung nach Mitteilungsart, Ausschreibung, Entscheidungsfrist (§§ 7, 21)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000369, Gesamtfassung vom 23. Dezember 2026 (Fassung LGBl. Nr. 17/2010,
42/2012, 44/2013, 41/2018). Dokumentnummern: § 7 `LVB40036008`, § 21 `LVB40036015`, § 4 `LVB40036005`, § 8 `LVB40036009`.
Die übrigen Zitate stehen im Modul `LandesVergabe.Nachpruefung` (Kopf).

**§ 7 Abs 1 lit a Vergabenachprüfungsgesetz** (Auszug): „bei Entscheidungen, die dem Unternehmer persönlich mitgeteilt werden:
binnen 15 Tagen, bei elektronischer Mitteilung der Entscheidung oder Mitteilung per Telefax binnen zehn Tagen; die Frist beginnt an
dem Tag, an dem die Mitteilung übermittelt bzw. bereitgestellt wird;“

**§ 7 Abs 1 lit b**: „bei Entscheidungen, die dem Unternehmer durch Veröffentlichung bekanntgemacht werden: binnen zehn Tagen; die
Frist beginnt am Tag der Veröffentlichung;“

**§ 7 Abs 1 lit c** (Auszug): „bei der Wahl eines Vergabeverfahrens ohne Bekanntmachung: bis zur Zuschlagserteilung; … bis zehn
Tage nach der Veröffentlichung.“

**§ 7 Abs 2** (Auszug): „Anträge auf Nichtigerklärung der Ausschreibungs- oder Wettbewerbsunterlage, der sonstigen Entscheidungen
während der Angebotsfrist, der Aufforderung zur Angebotsabgabe und der Aufforderung zur Abgabe von Teilnahmeanträgen können
jedenfalls bis zum siebten Tag vor Ablauf der Angebotsfrist, der Frist zur Vorlage von Wettbewerbsarbeiten oder der Frist für den
Eingang von Teilnahmeanträgen eingebracht werden.“

**§ 21 Abs 2**: „Über Anträge auf Nichtigerklärung von Entscheidungen eines Auftraggebers ist spätestens zwei Monate, bei
Vergabeverfahren im Unterschwellenbereich spätestens einen Monat nach Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Gesetz von 2003 trat am 1. Jänner 2003 in Kraft (§ 25 Abs 1); die Fassung, die hier abgebildet ist, ist die Gesamtfassung vom
23. Dezember 2026 mit den Änderungen bis LGBl. Nr. 41/2018. Die einzelnen Änderungsdaten sind im Modell nicht geprüft: Ob die Fristen des § 7 in
einer früheren Fassung anders lauteten, ist ungeklärt und wird hier nicht behauptet. Für Verfahren, die vor dem Inkrafttreten der
abgebildeten Fassung eingeleitet wurden, gibt das Modell kein Ergebnis (`none`). Übergang (§ 25): Nachprüfungsverfahren für Vergabeverfahren, die vor LGBl. Nr. 17/2010 eingeleitet wurden, folgen der Fassung vor
LGBl. Nr. 17/2010 (Abs 7); bis zum 31. März 2014 gelten für Anträge die Regeln des Abs 9 (Unabhängiger Verwaltungssenat). Die
Übergangsregel von 2002 (Abs 3) betrifft das Vergabegesetz 1998. Das Modell gibt für diese Verfahren kein Ergebnis nach § 7.

## Lesarten

* **Zwei Beginn-Lesarten bei der Veröffentlichung (§ 7 Abs 1 lit b):** „Die Frist beginnt am Tag der Veröffentlichung.“ Wird der
  Tag mitgezählt, endet die Frist einen Tag früher als bei der Lesart, dass der Tag des Beginns nicht zählt (wie § 32 Abs 2 AVG).
  Das Modell führt beide Lesarten und gibt das Ende als Spanne (`veroeffentlichungEnde`).
* **Ausschreibung ohne Schwelle (§ 7 Abs 2):** Anders als in Kärnten, Salzburg, Burgenland und der Steiermark nennt Vorarlberg keine
  Angebotsfrist-Schwelle von 17 oder 22 Tagen; das Wort „jedenfalls“ spricht dafür, dass die Grenze unabhängig von der Länge der
  Angebotsfrist gilt. Ob § 7 Abs 1 als Untergrenze daneben steht, sagt der Wortlaut nicht; das Modell führt beide Lesarten
  (`ausschreibungLesartA`, `ausschreibungLesartB`) und entscheidet nicht.
* **Entscheidungsfrist (§ 21 Abs 2):** Die Frist ist eine Ordnungsfrist; das Modell stellt nur fest, ob die Entscheidung
  innerhalb liegt. Welche der beiden Fristen gilt, hängt davon ab, ob der Auftrag im Unterschwellenbereich liegt (Tatsache,
  Eingabe `unterschwelle`).

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Lvwg, Suchworte ‚Vergabenachprüfungsgesetz Vorarlberg‘, zehn Treffer): Die Treffer betreffen die
Zuständigkeit und die Antragslegitimation (§§ 3, 5) oder das BVergG 2018; keiner betrifft § 7 Abs 1 oder Abs 2 oder § 21 Abs 2.
Analogie (nicht Rechtsprechung zu diesem Gesetz): VwGH Ro 2021/04/0035, ECLI:AT:VWGH:2023:RO2021040035.J04, sagt zum Salzburger Gesetz:
»Für die Anfechtung von Ausschreibungsunterlagen sollte in der Regel ein längerer Zeitraum eingeräumt werden«. Ob das auf § 7 Abs 2 Vorarlberg
übertragbar ist, entscheidet das Modell nicht.

## Befunde

* **Vorarlberg unterscheidet die Mitteilungsart fein (`vorarlberg_persoenlich_fuenfzehn`):** Persönlich mitgeteilte Entscheidungen
  haben 15 Tage, elektronisch mitgeteilte und per Telefax 10 Tage, veröffentlichte 10 Tage. Der Unterschied zwischen persönlicher
  Mitteilung und elektronischer Mitteilung ist im Gesetz eine eigene Stufe, nicht die Postweg-Regel der anderen Länder.
* **Die Ausschreibungsfrist folgt in Vorarlberg nicht der Schwelle (`vorarlberg_ausschreibung_ohne_schwelle`):** Bei einer Angebotsfrist
  von 10 Tagen endet die Frist nach Lesart A am dritten Tag; in den übrigen vier Ländern (Schwelle 17 Tage bzw. 22 Tage) gilt die
  Frist des Abs 1 (zehn Tage elektronisch).
* **Die Lesarten zur Veröffentlichung sind verschieden (`veroeffentlichung_zwei_lesarten`):** Am Montag, 2. März 2026, beginnt die Frist;
  nach der einen Lesart endet sie am Donnerstag, 12. März 2026, nach der anderen am Mittwoch, 11. März 2026. Das Modell gibt die Spanne
  an und entscheidet nicht.

## Nicht modelliert

* Die Frist des § 8 (Feststellungsverfahren, 30 Tage ab Kenntnis; sechs Monate nach dem Zuschlag) und das Wechseln des Verfahrens (§ 19).
* Die Antragslegitimation (§ 3), die Arten der Verfahren (§ 4) und der Inhalt der Anträge (§ 5).
* Die einstweilige Verfügung und die Entscheidungsfrist dafür (§ 21 Abs 1: zehn Werktage; Werktage sind hier nicht gerechnet).
* Die Mutwillensstrafen (§ 22) und die Gebühren (§ 24).
* Die Widerrufsentscheidung und ihre Frist nach der Anlage (§ 25 Abs 6) sowie § 7 Abs 1 lit c (Vergabe ohne Bekanntmachung: bis zur Zuschlagserteilung oder zehn Tage nach Veröffentlichung der Zuschlagsentscheidung).
-/

-- Modultabelle: § 7 Abs 1 lit a bis c und Abs 2, § 21 Abs 2 Vergabenachprüfungsgesetz: Fristen nach Mitteilungsart, Ausschreibung ohne Schwelle, Entscheidungsfrist | `vorarlberg_persoenlich_fuenfzehn`, `vorarlberg_ausschreibung_ohne_schwelle`, `veroeffentlichung_zwei_lesarten`

namespace AustrianLawLean.VbgVergNG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Geltungsbeginn (Eingabe `inkraft` = Inkrafttreten der hier abgebildeten Novelle, nicht des Stammgesetzes von 2003): die Fristen des § 7 gelten für Verfahren, die ab `inkraft` eingeleitet wurden (`stichtag`); davor gibt das Modell kein
Ergebnis. Das Inkrafttreten der hier abgebildeten Fassung ist eine Eingabe, weil ihr Datum im Abruf nicht steht. -/
def antragsfristFuer (inkraft stichtag : Datum) (w : Zustellweg) : Option Nat :=
  antragsfristAb inkraft stichtag w


/-- § 7 Abs 1 lit a: Die persönlich mitgeteilte Entscheidung ist mit 15 Tagen anzufechten. Für `antragsfristFuer` ist das der Zustellweg
`postOderAnders`. -/
def persoenlichTage : Nat := 15

/-- § 7 Abs 1 lit a: Die elektronisch mitgeteilte Entscheidung oder die Mitteilung per Telefax ist mit zehn Tagen anzufechten. Telefax
ist der Zustellweg `elektronischOderBekanntmachung`, nicht „anderer Weg“ (sonst fielen 15 Tage an). -/
def elektronischTage : Nat := 10

/-- § 7 Abs 1 lit b: die veröffentlichte Entscheidung ist mit zehn Tagen anzufechten (Beginn: Tag der Veröffentlichung). -/
def veroeffentlichungTage : Nat := 10

/-- § 7 Abs 1 lit a (persönliche Mitteilung), Lesart: der Beginntag zählt nicht mit. Die Gegenlesart (Beginntag mitgezählt, wie bei lit b) ist hier
nicht gerechnet; nur lit b hat die Spanne `veroeffentlichungEnde`. Das Fristende nach § 33 Abs 2 AVG bzw. Art 5
EuFrÜb (`fristende`). -/
def persoenlichEnde (tag : Datum) : Fristende.Ende :=
  fristende tag persoenlichTage

/-- § 7 Abs 1 lit b: Das Ende der Frist ab der Veröffentlichung. Lesart A: der Tag der Veröffentlichung zählt nicht mit (zehn
Tage). Lesart B: er zählt mit (neun Tage). Die beiden Enden bilden die Spanne `Ende.aus` (früher, später). -/
def veroeffentlichungEnde (tag : Datum) : Fristende.Ende :=
  let a := fristende tag veroeffentlichungTage
  let b := fristende tag (veroeffentlichungTage - 1)
  Fristende.Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- § 7 Abs 2 Lesart A: die Ausschreibung kann bis zum siebten Tag vor Ablauf der Angebotsfrist angefochten werden, ohne Schwelle. -/
def ausschreibungLesartA (angebotsfrist : Nat) : Nat :=
  angebotsfrist - 7

/-- § 7 Abs 2 Lesart B: wie Lesart A, aber mindestens die Frist des § 7 Abs 1 lit a für die elektronische Mitteilung (zehn Tage). -/
def ausschreibungLesartB (angebotsfrist : Nat) : Nat :=
  max elektronischTage (angebotsfrist - 7)

/-- § 21 Abs 2: die Entscheidungsfrist im Oberschwellenbereich (zwei Monate) bzw. im Unterschwellenbereich (einen Monat). -/
def entscheidungsfristInnerhalb (einlangen entscheidung : Datum) (unterschwelle : Bool) : Bool :=
  if unterschwelle then innerhalbMonate einlangen entscheidung 1 else innerhalbMonate einlangen entscheidung 2

/-- Ohne Schwelle: Lesart A gibt bei einer Angebotsfrist von zehn Tagen den dritten Tag, die Frist des Abs 1 gälte bis zum zehnten Tag. -/
theorem vorarlberg_ausschreibung_ohne_schwelle :
    ausschreibungLesartA 10 = 3 ∧ ausschreibungLesartB 10 = 10 := by
  decide

/-- Die persönliche Mitteilung läuft fünf Tage länger als die elektronische (ausgewiesen: entfaltet nur die Zahlen des § 7 Abs 1 lit a). -/
theorem vorarlberg_persoenlich_fuenfzehn : persoenlichTage = elektronischTage + 5 := by
  decide

/-- Beispiel: Veröffentlichung am Montag, 2. März 2026. Lesart A endet am Donnerstag, 12. März 2026, Lesart B am Mittwoch,
11. März 2026. Das Ende ist also eine Spanne zwischen zwei Tagen. -/
theorem veroeffentlichung_zwei_lesarten : veroeffentlichungEnde ⟨2026, 3, 2⟩ = .offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist: Einlangen am 2. März 2026; im Unterschwellenbereich ist die Frist ein Monat (bis 2. April),
im Oberschwellenbereich zwei Monate. Eine Entscheidung am 3. April 2026 ist außerhalb der Unterschwellenfrist, aber innerhalb der
Oberschwellenfrist. -/
example : entscheidungsfristInnerhalb ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ true = false ∧
    entscheidungsfristInnerhalb ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ false = true := by
  decide +kernel

end AustrianLawLean.VbgVergNG.Nachpruefung
