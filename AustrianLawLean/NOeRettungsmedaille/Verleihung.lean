import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreichische Rettungsmedaille: Voraussetzungen der Verleihung, Ausschlussgrund, Spange (§§ 1, 3, 4, 5 Abs 2, 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 2. Jänner 2027 (Gesetzesnummer 20000019). Fassung: § 1 (`LNO40000162`), § 3 (`LNO40000161`),
§ 4 (`LNO40000163`), § 5 (`LNO40000164`), § 9 (`LNO40000131`). Das RIS führt alle Paragraphen seit dem 1. Jänner 2015. Frühere Fassungen sind hier nicht gelesen;
das Modell nimmt an, dass die Tatbestandsmerkmale auch für ältere Taten so gelten (Annahme, nicht geprüft). § 9 nennt den Stichtag 1. Jänner 1953.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 1 Abs 1** (`LNO40000162`): „Für eine unter großer Gefahr für das eigene Leben oder die eigene Gesundheit durchgeführte Errettung von Menschen aus Lebensgefahr wird ein Ehrenzeichen geschaffen.“
* **§ 3 Abs 1** (`LNO40000161`): „Für die Verleihung des Ehrenzeichens kommen jene Personen in Betracht, die im Bundesland Niederösterreich erfolgreich eine Rettung aus Lebensgefahr durchgeführt haben.“
* **§ 4** (`LNO40000163`): „… können von einer Verleihung des Ehrenzeichens ausgenommen werden.“
* **§ 9** (`LNO40000131`): „Das Ehrenzeichen wird nur für solche Rettungstaten verliehen, die nach dem 1. Jänner 1953 vollbracht wurden.“

## Geltungsbeginn

Die Verleihung hängt an der Rettungstat (`tat`, Tag der Errettung), nicht an der Verleihung. Für ältere Taten wird die frühere Fassung nicht gelesen (siehe oben).

## Annahmen

* **Große Gefahr** (§ 1 Abs 1) ist eine Wertung (`grosseGefahr`), keine Tatsache; das Modell rechnet sie nicht.
* **„Kommen in Betracht“** (§ 3 Abs 1): Die Vorschrift begründet keinen Anspruch. Das Ergebnis ist daher nie `ja`.
* **Ausnahme nach § 4** ist Ermessen („können“), kein Zwang. Das Modell gibt dafür keinen Ausschluss mit `ja` aus, sondern `offen`; Verurteilung ist
  Eingabe (`verurteilt`), die Ermessensübung ist nicht geregelt.
* **Spange** (§ 5 Abs 2): „mit der entsprechenden Zahl“. Lesart: die Zahl ist die Anzahl der Verleihungen; eine Spange gibt es ab der zweiten Verleihung.
  Der Text sagt das nicht ausdrücklich.
* **Alter** (§ 6): ohne Bedeutung für die Verleihung, deshalb keine Eingabe.

## Nicht modelliert

* § 1 Abs 2 (Name des Ehrenzeichens) und § 2 (Rangfolge vor der Katastropheneinsatzmedaille, Band, Gestaltung der Medaille): keine Rechtsfolge mit Zahl
  oder Bedingung.
* § 3 Abs 2 und 3 (Rettungstat für einen unbestimmten Personenkreis; mehrere Handlungen als eine Tat): Auslegungsfragen, nicht gerechnet. Der Eingang wird als
  Tatsache gemeldet.
* § 5 Abs 1 (Verleihung durch die Landesregierung) und Abs 3 (Urkunde des Landeshauptmanns): Zuständigkeit und Verfahren; Abs 1 trägt den Tatbestand der Wertung `grosseGefahr` nicht.
* § 7 (Eigentum an der Medaille): keine Rechtsfolge mit Zahl.
* § 8 (Geldbelohnung nach Ermessen, Ausmaß durch die Landesregierung): Ermessen ohne Betrag im Gesetz.

## Rechtsprechung

Im RIS nach „Ehrenzeichen Rettung“ und „Ehrenzeichen“ bei OGH, VwGH, VfGH und LVwG gesucht (2. 1. 2027): kein Treffer.

## Befunde

* **Nie eine Verleihung „ja“ (`verleihung_nie_ja`)**: § 3 Abs 1 sagt „kommen in Betracht“. Auch die Voraussetzungen erfüllt, bleibt die Entscheidung `offen`.
* **Vor dem 1. Jänner 1953 nie (`rettung_vor_1953_nein`)**: § 9 schließt Rettungstaten aus, auch am 1. Jänner 1953 selbst (Wortlaut „nach dem 1. Jänner 1953“).
* **Verurteilung schließt nicht aus (`verurteilung_nur_offen`)**: § 4 gibt eine Ermessensmöglichkeit; ohne Verurteilung fehlt der Ausschlussgrund.

-/

-- Modultabelle: NÖ. Rettungsmedaille §§ 1, 3, 4, 9 (Rettungstat nach 1953, Betracht nie ja, Ermessen bei Verurteilung) | `verleihungMoeglich`, `rettung_vor_1953_nein`

namespace AustrianLawLean.NOeRettungsmedaille.Verleihung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Stichtag des § 9: nur Rettungstaten nach dem 1. Jänner 1953.

    @key 20000019/p9@LNO40000131 -/
def nachStichtag1953 (tat : Datum) : Bool := Datum.lt ⟨1953, 1, 1⟩ tat

/-- § 3 Abs 1 und § 1 Abs 1 (Wertung): Kommt die Person für die Verleihung in Betracht? `nein`, wenn die Tat nicht nach dem 1. Jänner 1953 lag (§ 9), die Tat nicht im
    Land erfolgte, die Rettung nicht erfolgreich war (§ 3 Abs 1) oder keine große Gefahr bestand (`grosseGefahr = .nein`, § 1 Abs 1). Sonst `offen`
    (Ermessen der Landesregierung, § 5 Abs 1). Nie `ja`: § 3 Abs 1 begründet keinen Anspruch.

    @key 20000019/p1@LNO40000162/abs1
    @key 20000019/p3@LNO40000161/abs1
    @key 20000019/p5@LNO40000164/abs1
    @nicht-modelliert 20000019/p1@LNO40000162/abs2: Name des Ehrenzeichens, keine Rechtsfolge
    @nicht-modelliert 20000019/p2@LNO40000160: Rangfolge, Band und Gestaltung der Medaille, keine Rechtsfolge mit Zahl
    @nicht-modelliert 20000019/p3@LNO40000161/abs2: Rettungstat für einen unbestimmten Personenkreis, Auslegung
    @nicht-modelliert 20000019/p3@LNO40000161/abs3: mehrere zusammenhängende Handlungen als eine Tat, Auslegung
    @nicht-modelliert 20000019/p5@LNO40000164/abs3: Urkunde des Landeshauptmanns, Verfahren
    @nicht-modelliert 20000019/p6@LNO40000165: Alter ohne Bedeutung, deshalb keine Eingabe
    @nicht-modelliert 20000019/p7@LNO40000166: Eigentum an der Medaille, keine Rechtsfolge mit Zahl
    @nicht-modelliert 20000019/p8@LNO40000167/abs1: Geldbelohnung nach Ermessen, kein Betrag im Gesetz
    @nicht-modelliert 20000019/p8@LNO40000167/abs2: Ausmaß durch die Landesregierung, kein Betrag im Gesetz -/
def verleihungMoeglich (tat : Datum) (imLand erfolgreich : Bool) (grosseGefahr : Wertung) : Wertung :=
  if !nachStichtag1953 tat then .nein
  else if !imLand || !erfolgreich then .nein
  else if grosseGefahr = .nein then .nein
  else .offen

/-- § 4: die Verurteilung wegen eines Verbrechens oder eines der genannten Vergehen (Diebstahl, Veruntreuung, Teilnahme daran, Betrug) macht einen
    Ausschluss möglich, er ist Ermessen („können“). Ohne Verurteilung fehlt der Ausschlussgrund, `nein`. Eine Verurteilung ergibt `offen`, nie `ja`.

    @key 20000019/p4@LNO40000163 -/
def ausschlussMoeglich (verurteilt : Bool) : Wertung :=
  if verurteilt then .offen else .nein

/-- § 5 Abs 2: die Spange mit der Zahl der Verleihungen. Lesart (siehe Annahmen): Ab der zweiten Verleihung die Anzahl, sonst keine Spange.

    @key 20000019/p5@LNO40000164/abs2 -/
def spange (anzahl : Nat) : Option Nat :=
  if 2 ≤ anzahl then some anzahl else none

/-! ## Sätze und Beispiele -/

/-- Die Verleihung ist nie ein sicheres „ja“: § 3 Abs 1 sagt „kommen in Betracht“. -/
theorem verleihung_nie_ja (tat : Datum) (imLand erfolgreich : Bool) (g : Wertung) :
    verleihungMoeglich tat imLand erfolgreich g ≠ .ja := by
  unfold verleihungMoeglich
  split <;> (try split) <;> (try split) <;> (try split) <;> simp

/-- Vor dem 1. Jänner 1953 gibt es keine Verleihung, auch nicht am 1. Jänner 1953 selbst (§ 9). -/
theorem rettung_vor_1953_nein (tat : Datum) (h : nachStichtag1953 tat = false) (imLand erfolgreich : Bool) (g : Wertung) :
    verleihungMoeglich tat imLand erfolgreich g = .nein := by
  unfold verleihungMoeglich
  simp [h]

/-- Eine Verurteilung macht die Entscheidung nicht `nein`, sie lässt sie offen (§ 4: „können“). -/
theorem verurteilung_nur_offen : ausschlussMoeglich true = .offen ∧ ausschlussMoeglich false = .nein := by
  unfold ausschlussMoeglich
  simp

example : verleihungMoeglich ⟨1952, 12, 31⟩ true true .offen = .nein := by decide
example : verleihungMoeglich ⟨1953, 1, 1⟩ true true .offen = .nein := by decide
example : verleihungMoeglich ⟨1953, 1, 2⟩ true true .offen = .offen := by decide
example : verleihungMoeglich ⟨2026, 5, 5⟩ false true .offen = .nein := by decide
example : verleihungMoeglich ⟨2026, 5, 5⟩ true true .nein = .nein := by decide
example : verleihungMoeglich ⟨2026, 5, 5⟩ true true .ja = .offen := by decide
example : spange 1 = none := by decide
example : spange 3 = some 3 := by decide

end AustrianLawLean.NOeRettungsmedaille.Verleihung
