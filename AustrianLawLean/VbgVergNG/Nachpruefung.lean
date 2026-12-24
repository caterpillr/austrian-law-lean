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

Das Gesetz trat am 1. Jänner 2003 in Kraft (§ 25 Abs 1). Die §§ 7 und 21 stehen in der Fassung LGBl. Nr. 41/2018, laut RIS seit dem
21. August 2018 (`inkraft`); davor galt im Unterschwellenbereich eine Frist von sieben Tagen. Bereits eingeleitete Vergabeverfahren sind
nach der Rechtslage bei ihrer Einleitung zu Ende zu führen (§ 25 Abs 11). Für ein vor dem 21. August 2018 eingeleitetes Verfahren gibt
das Modell kein Ergebnis (`none`).

## Lesarten

* **Beginntag (§ 7 Abs 1 lit a und b):** „Die Frist beginnt an dem Tag, an dem die Mitteilung übermittelt bzw. bereitgestellt wird“
  (lit a) und „Die Frist beginnt am Tag der Veröffentlichung“ (lit b). Wird dieser Tag mitgezählt, endet die Frist einen Tag früher
  als nach § 32 Abs 1 AVG, wonach er nicht zählt. Das Modell führt beide Lesarten und gibt das Ende als Spanne (`ende`).
* **Ausschreibung ohne Schwelle (§ 7 Abs 2):** Anders als in Kärnten, Salzburg, Burgenland und der Steiermark nennt Vorarlberg keine
  Schwelle von 17 oder 22 Tagen. Ob die Frist des Abs 1 als Untergrenze daneben steht, sagt der Wortlaut („jedenfalls“) nicht; das
  Modell führt beide Lesarten (`ausschreibungTage`, Untergrenze in Lesart B die zehn Tage der elektronischen Mitteilung) und
  entscheidet nicht. Bei weniger als zehn Tagen Angebotsfrist liegt der zehnte Tag der Lesart B nach deren Ablauf. Für eine Angebotsfrist unter sieben Tagen gibt es kein Ergebnis.
* **Entscheidungsfrist (§ 21 Abs 2):** Das Modell stellt nur fest, ob die Entscheidung innerhalb liegt; die Fundstelle nennt keine
  Rechtsfolge. Ob der Auftrag im Unterschwellenbereich liegt, ist die Eingabe `unterschwelle`.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Lvwg, Suchworte ‚Vergabenachprüfungsgesetz Vorarlberg‘, zehn Treffer): Die Treffer betreffen die
Zuständigkeit und die Antragslegitimation (§§ 3, 5) oder das BVergG 2018; keiner betrifft § 7 Abs 1 oder Abs 2 oder § 21 Abs 2.
Analogie (nicht Rechtsprechung zu diesem Gesetz): VwGH Ro 2021/04/0035, ECLI:AT:VWGH:2023:RO2021040035.J04, sagt zum Salzburger Gesetz:
»Für die Anfechtung von Ausschreibungsunterlagen sollte in der Regel ein längerer Zeitraum eingeräumt werden«. Ob das auf § 7 Abs 2 Vorarlberg
übertragbar ist, entscheidet das Modell nicht.

## Befunde

* **Der Beginntag bleibt offen (`veroeffentlichung_zwei_lesarten`):** Bei Veröffentlichung am Montag, 2. März 2026, endet die Frist
  nach der einen Lesart am 11., nach der anderen am 12. März 2026.
* **Keine Schwelle bei der Ausschreibung (`ausschreibung_ohne_schwelle`):** Ab sieben Tagen Angebotsfrist gibt es für jede Länge die
  zwei Werte der Lesarten, anders als bei der Schwelle der anderen vier Länder.

## Nicht modelliert

* Die Frist des § 8 (Feststellungsverfahren, 30 Tage ab Kenntnis; sechs Monate nach dem Zuschlag) und das Wechseln des Verfahrens (§ 19).
* Die Antragslegitimation (§ 3), die Arten der Verfahren (§ 4) und der Inhalt der Anträge (§ 5).
* Die einstweilige Verfügung und die Entscheidungsfrist dafür (§ 21 Abs 1: zehn Werktage; Werktage sind hier nicht gerechnet).
* Die Mutwillensstrafen (§ 22) und die Gebühren (§ 23).
* Die Widerrufsentscheidung und ihre Frist nach der Anlage (§ 25 Abs 6) sowie § 7 Abs 1 lit c (Vergabe ohne Bekanntmachung: bis zur Zuschlagserteilung oder zehn Tage nach Veröffentlichung der Zuschlagsentscheidung).
-/

-- Modultabelle: § 7 Abs 1 lit a, b und Abs 2, § 21 Abs 2 Vergabenachprüfungsgesetz: Fristen nach Mitteilungsart, Ausschreibung ohne Schwelle, Entscheidungsfrist | `veroeffentlichung_zwei_lesarten`, `ausschreibung_ohne_schwelle`

namespace AustrianLawLean.VbgVergNG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Die §§ 7 und 21 in der Fassung LGBl. Nr. 41/2018, laut RIS seit dem 21. August 2018. -/
def inkraft : Datum := ⟨2018, 8, 21⟩

/-- Wie die Entscheidung bekannt wird (§ 7 Abs 1 lit a und b). -/
inductive Mitteilungsart where
  /-- persönlich mitgeteilt, nicht elektronisch und nicht per Telefax (lit a) -/
  | persoenlich
  /-- elektronisch oder per Telefax mitgeteilt (lit a) -/
  | elektronischOderTelefax
  /-- durch Veröffentlichung bekanntgemacht (lit b) -/
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- § 7 Abs 1 lit a und b: die Frist in Tagen. -/
def fristTage : Mitteilungsart → Nat
  | .persoenlich => 15
  | .elektronischOderTelefax => 10
  | .veroeffentlichung => 10

/-- § 7 Abs 1 lit a und b: das Ende der Frist ab dem Tag `tag` (Übermittlung, Bereitstellung oder Veröffentlichung), als Spanne
zwischen der Lesart, dass dieser Tag mitzählt, und der Lesart, dass er nicht mitzählt. -/
def ende (eingeleitet tag : Datum) (art : Mitteilungsart) : Option Fristende.Ende :=
  abInkraft inkraft eingeleitet
    (Fristende.Ende.aus (fristende tag (fristTage art - 1)).frueh (fristende tag (fristTage art)).spaet)

/-- § 7 Abs 2: der letzte Tag, gezählt in Tagen der Angebotsfrist (`angebotsfrist`), nach Lesart A (nur Abs 2) und Lesart B
(mindestens zehn Tage). -/
def ausschreibungTage (eingeleitet : Datum) (angebotsfrist : Nat) : Option (Nat × Nat) :=
  if 7 ≤ angebotsfrist then
    abInkraft inkraft eingeleitet (angebotsfrist - 7, max (fristTage .elektronischOderTelefax) (angebotsfrist - 7))
  else none

/-- § 21 Abs 2: Liegt die Entscheidung innerhalb von zwei Monaten, im Unterschwellenbereich innerhalb eines Monats? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) (unterschwelle : Bool) : Option Wertung.Wertung :=
  abInkraft inkraft eingeleitet
    (innerhalbMonate einlangen entscheidung (if unterschwelle then 1 else 2))

/-- Übergang (§ 25 Abs 11): Am 21. August 2018 eingeleitet gilt die Fassung, am Tag davor gibt das Modell kein Ergebnis. -/
theorem geltungsbeginn_grenze :
    ausschreibungTage ⟨2018, 8, 20⟩ 30 = none ∧ ausschreibungTage ⟨2018, 8, 21⟩ 30 = some (23, 23) := by
  decide +kernel

/-- § 7 Abs 1 lit b: Veröffentlichung am Montag, 2. März 2026; das Ende liegt am 11. oder am 12. März 2026. -/
theorem veroeffentlichung_zwei_lesarten :
    ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .veroeffentlichung =
      some (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag) := by
  decide +kernel

/-- § 7 Abs 2: Für jede Angebotsfrist ab sieben Tagen der siebte Tag vor ihrem Ablauf (Lesart A) und mindestens der zehnte
(Lesart B). -/
theorem ausschreibung_ohne_schwelle (a : Nat) (h : 7 ≤ a) :
    ausschreibungTage ⟨2026, 1, 5⟩ a = some (a - 7, max 10 (a - 7)) := by
  have hd : Datum.le inkraft ⟨2026, 1, 5⟩ = true := by decide
  simp [ausschreibungTage, abInkraft, fristTage, h, hd]

/-- Bei zehn Tagen der dritte oder der zehnte Tag; bei sechs Tagen kein Ergebnis. -/
example : ausschreibungTage ⟨2026, 1, 5⟩ 10 = some (3, 10) ∧ ausschreibungTage ⟨2026, 1, 5⟩ 6 = none := by
  decide +kernel

/-- § 7 Abs 1 lit a: persönlich mitgeteilt am 2. März 2026; das Ende liegt am 16. oder 17. März 2026. -/
example : ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .persoenlich =
    some (.offen (⟨2026, 3, 16⟩ : Datum).toTag (⟨2026, 3, 17⟩ : Datum).toTag) := by
  decide +kernel

/-- § 21 Abs 2: Einlangen am 2. März 2026. Der Monat endet am Donnerstag, 2. April, einem Werktag; am 3. April ist die Frist vorbei.
Die zwei Monate enden rechnerisch am Samstag, 2. Mai; ob sie bis Montag, 4. Mai, reichen, ist offen. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ true = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ true = some .nein ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ false = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ false = some .offen := by
  decide +kernel

end AustrianLawLean.VbgVergNG.Nachpruefung
