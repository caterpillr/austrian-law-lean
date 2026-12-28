import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Straßengesetz 1999: Sondernutzung, Hauszufahrt und Auflassung von Landesstraßen (§§ 5 Abs 3 und 18)

Fassung: RIS, Landesrecht Niederösterreich, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000791.
Geltende Dokumente: § 5 `LNO40014564` (seit 9. 6. 2015), § 18 `LNO40007548` (seit 1. 1. 2015).
Zitate (RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791):
* **§ 5 Abs 3:** „Die Auflassung bestehender Landesstraßen oder von Teilen derselben ist nur zulässig, wenn - dadurch kein Ortsbereich im Sinne des § 1 Abs. 1 Z 12 des NÖ Raumordnungsgesetzes 2014, LGBl. Nr. 3/2015, seine direkte Verbindung mit dem Straßennetz des Landes oder des Bundes verliert oder - diese ein anderer Straßenerhalter in seine Erhaltung übernimmt oder - ein Verkehrsbedürfnis (§ 4 Z 10) nicht mehr besteht.“
* **§ 18 Abs 1:** „Jede über den Gemeingebrauch hinausgehende Benützung von öffentlichen Straßen ist eine Sondernutzung und bedarf der Zustimmung der Straßenverwaltung. Sie wird in Form einer schriftlichen Vereinbarung zwischen Straßenverwaltung und Sondernutzer erteilt. Durch eine Sondernutzung werden keine Rechte ersessen .“
* **§ 18 Abs 2:** „Für den Anschluss von Haus- und Grundstücksausfahrten an die Straße ist eine Vereinbarung nach Abs. 1 nicht erforderlich, wenn - die Ausführung des Anschlusses im Einvernehmen mit der Straßenverwaltung hergestellt wird und - die Straßenverwaltung auf den Abschluss einer Vereinbarung verzichtet.“
* **§ 18 Abs 4:** „Soferne nichts anderes vereinbart ist, gehen die Rechte und Pflichten aus der abgeschlossenen Vereinbarung auf den Rechtsnachfolger über.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 18 gilt in dieser Fassung seit 1. 1. 2015, § 5 seit 9. 6. 2015; die Funktionen mit Stichtag beginnen einheitlich am 9. 6. 2015. Die Vorfassung des § 5 (`LNO40007530`, gelesen zum 1. 5. 2015) hat in Abs 3
dieselben drei Voraussetzungen. § 26 Abs 1 lässt Bescheide aus der Zeit vor dem Gesetz bestehen; Bewilligungen nach § 5 Abs 2 und 3 des früheren NÖ Landesstraßengesetzes
sind nach der bisherigen Rechtslage zu behandeln. Für so bewilligte Benützungen sagt das Modell nichts (das alte Recht ist nicht gelesen).

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 5 Abs 3:** Die drei Voraussetzungen sind durch ‚oder‘ verbunden: eine genügt. Die erste ist verneinend formuliert (kein Ortsbereich
  verliert seine direkte Verbindung), sodass sie auch bei Straßen ohne angeschlossenen Ortsbereich erfüllt ist. Ob das gewollt ist, ist nicht
  untersucht.
* **§ 18 Abs 2:** Die beiden Bedingungen stehen durch ‚und‘; die Ausnahme befreit nur von der Vereinbarung, nicht von der StVO.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚NÖ StraßenG 1999‘ §§ 5, 16 (VwGH) sowie §§ 6, 15, 17, 18 (auch ‚StraßenG NÖ 1999‘): 0 Treffer; Wortsuche ‚Straßengesetz Niederösterreich Sondernutzung Hauszufahrt‘ (VwGH, Justiz): 0. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000791/p18/abs3: Inhalt der Vereinbarung (Liste ohne Rechtsfolge bei Lücken)
* @nicht-modelliert 20000791/p18/abs1/satz3: kein Ersitzen durch Sondernutzung; ein Verbot ohne Eingaben, hier nicht gerechnet
* Was Gemeingebrauch im Einzelfall ist (§ 4 Z 5 ist eine Wertung), § 5 Abs 1 und 2 (Verzeichnis, Aufnahme neuer Straßen).
* @nicht-modelliert 20000791/p5/abs1: Landesstraßenverzeichnis als Verordnung
* @nicht-modelliert 20000791/p5/abs2: Voraussetzungen der Aufnahme neuer Landesstraßen ins Verzeichnis, Verfahren
-/

-- Modultabelle: §§ 5 Abs 3, 18 NÖ Straßengesetz 1999 (Sondernutzung, Hauszufahrt, Auflassung) | `hauszufahrt_braucht_beides`, `auflassung_eine_genuegt`

namespace AustrianLawLean.NOeStrG.Sondernutzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 18: Sondernutzung -/

/-- Braucht die Benützung eine Vereinbarung? -/
inductive Bedarf where
  /-- Gemeingebrauch: keine Sondernutzung. -/
  | gemeingebrauch
  /-- Haus- oder Grundstücksausfahrt nach Abs 2 ohne Vereinbarung. -/
  | ausgenommen
  /-- Sondernutzung: schriftliche Vereinbarung erforderlich. -/
  | vereinbarungNoetig
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Benützung. -/
structure Benuetzung where
  /-- Geht sie über den Gemeingebrauch hinaus? -/
  ueberGemeingebrauchHinaus : Wertung
  /-- Ist es der Anschluss einer Haus- oder Grundstücksausfahrt? -/
  ausfahrtAnschluss : Bool
  /-- Wird der Anschluss im Einvernehmen mit der Straßenverwaltung hergestellt? -/
  imEinvernehmen : Bool
  /-- Verzichtet die Straßenverwaltung auf die Vereinbarung? -/
  verzichtet : Bool

/-- **§ 18 Abs 1 und 2**: Braucht die Benützung eine Vereinbarung? Die Ausnahme für Ausfahrten steht fest, auch wenn offen ist, ob sie über den
    Gemeingebrauch hinausgehen (ohne Sondernutzung bräuchte es sie ebenso nicht).
    @key 20000791/p18/abs1/satz1
    @key 20000791/p18/abs1/satz2
    @key 20000791/p18/abs2 -/
def vereinbarungsbedarf (b : Benuetzung) : Bedarf :=
  if b.ueberGemeingebrauchHinaus = nein then .gemeingebrauch
  else if b.ausfahrtAnschluss && b.imEinvernehmen && b.verzichtet then .ausgenommen
  else match b.ueberGemeingebrauchHinaus with
    | .offen => .offen
    | _ => .vereinbarungNoetig

/-- Eine Ausfahrt im Einvernehmen mit Verzicht (Beispiel). -/
def beispiel : Benuetzung := ⟨ja, true, true, true⟩

/-- **Ohne eine der beiden Bedingungen ist die Ausfahrt nicht ausgenommen.** -/
theorem hauszufahrt_braucht_beides (e v : Bool) (h : e = false ∨ v = false) :
    vereinbarungsbedarf ⟨ja, true, e, v⟩ = .vereinbarungNoetig := by
  rcases h with h | h <;> subst h
  · cases v <;> rfl
  · cases e <;> rfl

example : vereinbarungsbedarf beispiel = .ausgenommen
    ∧ vereinbarungsbedarf { beispiel with verzichtet := false } = .vereinbarungNoetig
    ∧ vereinbarungsbedarf { beispiel with imEinvernehmen := false } = .vereinbarungNoetig
    ∧ vereinbarungsbedarf { beispiel with ausfahrtAnschluss := false } = .vereinbarungNoetig
    ∧ vereinbarungsbedarf { beispiel with ueberGemeingebrauchHinaus := nein } = .gemeingebrauch
    ∧ vereinbarungsbedarf { beispiel with ueberGemeingebrauchHinaus := offen } = .ausgenommen
    ∧ vereinbarungsbedarf { beispiel with ueberGemeingebrauchHinaus := offen, verzichtet := false } = .offen := by decide
example : vereinbarungsbedarf ⟨ja, true, true, false⟩ = .vereinbarungNoetig := hauszufahrt_braucht_beides true false (.inr rfl)

/-- **§ 18 Abs 4**: Gehen Rechte und Pflichten aus der Vereinbarung auf den Rechtsnachfolger über? Ja, soweit nichts anderes vereinbart ist;
    sonst sagt die Vereinbarung, was gilt (`none`).
    @key 20000791/p18/abs4 -/
def gehtAufNachfolgerUeber (andersVereinbart : Bool) : Option Bool := if andersVereinbart then none else some true

example : gehtAufNachfolgerUeber false = some true ∧ gehtAufNachfolgerUeber true = none := by decide

/-! ## § 5 Abs 3: Auflassung von Landesstraßen -/

/-- **§ 5 Abs 3**: Liegt eine der Voraussetzungen vor, ohne die die Auflassung unzulässig ist (‚nur zulässig, wenn‘)? `ja` heißt nur das; die
    Auflassung selbst verfügt die Verordnung nach Abs 1. Die Voraussetzungen: kein Ortsbereich verliert seine direkte Verbindung,
    oder ein anderer Straßenerhalter übernimmt, oder ein Verkehrsbedürfnis besteht nicht mehr.
    @key 20000791/p5/abs3 -/
def auflassungVoraussetzung (keinOrtsbereichVerliert uebernimmtAndererErhalter keinVerkehrsbeduerfnis : Wertung) : Wertung :=
  Wertung.oder keinOrtsbereichVerliert (Wertung.oder uebernimmtAndererErhalter keinVerkehrsbeduerfnis)

/-- **Jede Voraussetzung genügt für sich.** -/
theorem auflassung_eine_genuegt (a b c : Wertung) (h : a = ja ∨ b = ja ∨ c = ja) : auflassungVoraussetzung a b c = ja := by
  cases a <;> cases b <;> cases c <;> first | rfl | (simp at h)

example : auflassungVoraussetzung nein nein nein = nein ∧ auflassungVoraussetzung nein ja nein = ja ∧ auflassungVoraussetzung offen nein nein = offen
    := by decide
example : auflassungVoraussetzung nein nein ja = ja := auflassung_eine_genuegt _ _ _ (.inr (.inr rfl))

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2015, 6, 9⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_noe_sondernutzung {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 18 Abs 1 und 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def vereinbarungsbedarfAm (stichtag : Datum) (b : Benuetzung) : Option (Bedarf) := amStichtag stichtag (vereinbarungsbedarf b)

/-- **§ 18 Abs 4**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def gehtAufNachfolgerUeberAm (stichtag : Datum) (andersVereinbart : Bool) : Option (Bool) := (amStichtag stichtag (gehtAufNachfolgerUeber andersVereinbart)).join

/-- **§ 5 Abs 3**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def auflassungVoraussetzungAm (stichtag : Datum) (keinOrtsbereichVerliert uebernimmtAndererErhalter keinVerkehrsbeduerfnis : Wertung) : Option (Wertung) := amStichtag stichtag (auflassungVoraussetzung keinOrtsbereichVerliert uebernimmtAndererErhalter keinVerkehrsbeduerfnis)

example : vereinbarungsbedarfAm ⟨2015, 6, 8⟩ beispiel = none ∧ vereinbarungsbedarfAm ⟨2015, 6, 9⟩ beispiel = some (Bedarf.ausgenommen) := by decide
example : gehtAufNachfolgerUeberAm ⟨2015, 6, 8⟩ false = none ∧ gehtAufNachfolgerUeberAm ⟨2015, 6, 9⟩ false = some (true) := by decide
example : auflassungVoraussetzungAm ⟨2015, 6, 8⟩ .ja .nein .nein = none ∧ auflassungVoraussetzungAm ⟨2015, 6, 9⟩ .ja .nein .nein = some (Wertung.ja) := by decide

end AustrianLawLean.NOeStrG.Sondernutzung
