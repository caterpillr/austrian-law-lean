import AustrianLawLean.UbG.Geltung
import AustrianLawLean.ABGB.KindEinwilligung

/-!
# Datenverarbeitung bei Minderjährigen: Erziehungsberechtigte, Jugendhilfe, Schule (§§ 40f, 40g UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 40f (`NOR40254153`), § 40g (`NOR40245900`); vor dem 14. Juli 2023: § 40f (`NOR40245899`).

Zitate:
* **§ 40f UbG:** Abs 1: „Der Arzt (§ 8 Abs. 1), der Abteilungsleiter und das Gericht sind ermächtigt, dem Erziehungsberechtigten und dem Kinder- und Jugendhilfeträger für die Betreuung des Minderjährigen erforderliche Informationen zur Identität der betroffenen Person sowie über die Krankheit des Minderjährigen und dessen Betreuungsbedarf zu erteilen.“ Abs 2: „Der Abteilungsleiter hat im Rahmen seiner Bemühung um eine angemessene soziale und psychiatrische Betreuung des Minderjährigen außerhalb der psychiatrischen Abteilung (§ 10 Abs. 5 und § 32b Abs. 1), soweit dies zweckmäßig und verhältnismäßig ist, den Kinder- und Jugendhilfeträger anzuhören.“
* **§ 40g UbG:** Abs 1: „Soweit dies zweckmäßig und verhältnismäßig ist, hat der Abteilungsleiter mit Zustimmung des Erziehungsberechtigten oder, soweit der Minderjährige entscheidungsfähig ist, mit dessen Einwilligung mit der Schule, dem Kindergarten oder einer anderen Betreuungseinrichtung des Minderjährigen die für dessen weitere Betreuung erforderlichen Rahmenbedingungen zu erörtern und dazu Informationen über dessen Krankheit und Betreuungsbedarf zu erteilen.“ Abs 2: „Die in Abs. 1 genannten Einrichtungen dürfen diese Informationen nur zur Betreuung des Minderjährigen verarbeiten und müssen diese, soweit sie personenbezogene Daten enthalten, spätestens nach Beendigung der Betreuung löschen. Sonstige Aufbewahrungs- und Löschungspflichten bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 40f: die Erteilung braucht keine Zustimmung. Zu § 40g: Zustimmung der Erziehungsberechtigten oder Einwilligung des entscheidungsfähigen Minderjährigen.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm „UbG §40f“ und „UbG §40g“: keine Rechtssätze.

## Spannungen

### Ob bei der Schule die Zustimmung der Eltern für ein entscheidungsfähiges Kind genügt
**Art:** Materialien

**Wortlaut:** § 40g Abs 1: „… mit Zustimmung des Erziehungsberechtigten oder, soweit der Minderjährige entscheidungsfähig ist, mit dessen Einwilligung …“ (`NOR40245900`). Eine Lesart: Es sind zwei selbständige Wege, die Zustimmung der Eltern genügt immer.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 40g: Sie wiederholen das ‚oder‘ und betonen den Einklang mit § 39c Abs 3, wo bei Entscheidungsfähigen nur die eigene Einwilligung zählt. Das spricht für die Gegenlesart: Ist das Kind entscheidungsfähig, kommt es auf seine Einwilligung an.

**Modell:** `schuleErörtern` gibt bei Zustimmung der Erziehungsberechtigten ohne eigene Einwilligung des entscheidungsfähigen Minderjährigen `.offen` (`ubgMjDaten_schule_nur_eltern_offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 40f Abs 2 verweist auf § 32b Abs 1.** Die Betreuungsbemühung steht in § 32b Abs 3; Abs 1 regelt das Gespräch. BGBl. I Nr. 77/2023 hat denselben Verweis in § 39c Abs 3 berichtigt, in § 40f Abs 2 nicht.
  Die Funktion rechnet die Anhörung unabhängig vom Verweis (`site/fehler/ubg-40f-abs-2-verweis-32b.md`).

## Befunde

* **Die Schule erfährt ohne jede Zustimmung nichts nach § 40g** (`ubgMjDaten_schule_ohne_zustimmung`).
* **Kann das Kind selbst entscheiden und hat nicht eingewilligt, ist offen, ob die Zustimmung der Eltern reicht** (`ubgMjDaten_schule_nur_eltern_offen`).

**Annahmen:**

* Übergang nach § 42 Abs 5 Z 4 (Datenverarbeitung). Die Fassung vor dem 14. Juli 2023 (ohne „erforderliche“) wird für § 40f Abs 1 nicht gerechnet.
* „mit Zustimmung des Erziehungsberechtigten oder … mit dessen Einwilligung“: Die eigene Einwilligung des Entscheidungsfähigen und die Zustimmung für das nicht entscheidungsfähige Kind tragen sicher;
  die Zustimmung allein für ein entscheidungsfähiges Kind ist offen (Spannung oben).

## Nicht modelliert

* Die Informationen, die nach anderen Gesetzen weitergegeben werden dürfen oder müssen; die Unberührtheitsklausel des § 40g Abs 2 Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40f, 40g UbG (Auskünfte an Erziehungsberechtigte, Jugendhilfe, Schule) | `ubgMjDaten_auskunft`, `ubgMjDaten_anhoeren`, `ubgMjDaten_schule_ohne_zustimmung`, `ubgMjDaten_schule_nur_eltern_offen`, `ubgMjDaten_schule_beispiele`, `ubgMjDaten_einrichtung`

namespace AustrianLawLean.UbG.MinderjaehrigeDaten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Geltung (Zeitlich anwendenDaten inKraft2023)
open AustrianLawLean.ABGB.KindEinwilligung (entscheidungsfaehigkeit)

/-- Wer erteilt (§ 40f Abs 1). -/
inductive Erteilender where
  /-- Der Arzt (§ 8 Abs 1). -/
  | arzt
  /-- Der Abteilungsleiter. -/
  | abteilungsleiter
  /-- Das Gericht. -/
  | gericht
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer die Informationen bekommt. -/
inductive Empfaenger where
  /-- Der Erziehungsberechtigte. -/
  | erziehungsberechtigter
  /-- Der Kinder- und Jugendhilfeträger. -/
  | jugendhilfe
  /-- Eine andere Person oder Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- § 40f Abs 1 (Fassung ab 14. Juli 2023): Ermächtigung zur Auskunft, soweit für die Betreuung erforderlich; `.offen`: nicht nach dieser Bestimmung geregelt.
    `tag` ist der Tag der Erteilung; davor gibt es keine Antwort (`none`).

    @key 10002936/p40f/abs1 -/
def auskunft40f (tag : Datum) (wer : Erteilender) (an : Empfaenger) (erforderlich : Wertung) : Zeitlich (Option Wertung) :=
  anwendenDaten (some tag) (if inKraft2023 tag = false then none else some (match wer, an with
    | .andere, _ => .offen
    | _, .andere => .offen
    | _, _ => erforderlich))

/-- § 40f Abs 2: Der Abteilungsleiter hat die Jugendhilfe anzuhören, soweit zweckmäßig und verhältnismäßig.

    @key 10002936/p40f/abs2 -/
def jugendhilfeAnhoeren (verarbeitung : Option Datum) (zweckmaessig verhaeltnismaessig : Wertung) : Zeitlich Wertung :=
  anwendenDaten verarbeitung (Wertung.und zweckmaessig verhaeltnismaessig)

/-- § 40g Abs 1: Hat der Abteilungsleiter mit der Einrichtung zu erörtern und dazu zu informieren? Zustimmung des Erziehungsberechtigten oder Einwilligung des entscheidungsfähigen
    Minderjährigen, und zweckmäßig und verhältnismäßig. Stimmt nur der Erziehungsberechtigte zu, obwohl das Kind entscheidungsfähig ist und nicht eingewilligt hat: `.offen` (zwei Lesarten).

    @key 10002936/p40g/abs1 -/
def schuleErörtern (verarbeitung : Option Datum) (alter : Nat) (ef : Wertung) (erziehungsberechtigterStimmtZu minderjaehrigerWilligtEin : Bool)
    (zweckmaessig verhaeltnismaessig : Wertung) : Zeitlich Wertung :=
  let fk := entscheidungsfaehigkeit alter ef
  let kind := Wertung.ofBool minderjaehrigerWilligtEin
  anwendenDaten verarbeitung (Wertung.und (Wertung.und zweckmaessig verhaeltnismaessig)
    (Wertung.oder (Wertung.und fk kind)
      (Wertung.und (Wertung.ofBool erziehungsberechtigterStimmtZu) (Wertung.oder (Wertung.oder fk.nicht kind) .offen))))

/-- Was die Einrichtung nach § 40g Abs 2 Satz 1 zu tun hat. -/
structure Einrichtung where
  /-- Verarbeitung nur zur Betreuung. -/
  nurZurBetreuung : Bool
  /-- Die personenbezogenen Daten sind jetzt zu löschen. -/
  loeschen : Bool
  deriving DecidableEq, Repr

/-- § 40g Abs 2 Satz 1: Zweckbindung; Löschung der personenbezogenen Daten spätestens nach Beendigung der Betreuung.

    @key 10002936/p40g/abs2/satz1 -/
def einrichtungPflichten (verarbeitung : Option Datum) (personenbezogen betreuungBeendet : Bool) : Zeitlich Einrichtung :=
  anwendenDaten verarbeitung ⟨true, personenbezogen && betreuungBeendet⟩

/-! ## Sätze und Beispiele -/

/-- Der Tag, an dem die Beispiele verarbeiten. -/
def tag : Option Datum := some ⟨2024, 3, 4⟩

/-- § 40f Abs 1: Arzt, Abteilungsleiter und Gericht an Erziehungsberechtigte und Jugendhilfe, soweit erforderlich; vor dem 14. Juli 2023 keine Antwort. -/
theorem ubgMjDaten_auskunft :
    auskunft40f ⟨2024, 1, 8⟩ .arzt .erziehungsberechtigter .ja = .geprueft (some .ja) ∧ auskunft40f ⟨2024, 1, 8⟩ .gericht .jugendhilfe .nein = .geprueft (some .nein) ∧
    auskunft40f ⟨2024, 1, 8⟩ .abteilungsleiter .andere .ja = .geprueft (some .offen) ∧ auskunft40f ⟨2024, 1, 8⟩ .andere .jugendhilfe .ja = .geprueft (some .offen) ∧
    auskunft40f ⟨2023, 7, 13⟩ .arzt .jugendhilfe .ja = .geprueft none ∧ auskunft40f ⟨2023, 7, 14⟩ .arzt .jugendhilfe .ja = .geprueft (some .ja) ∧
    auskunft40f ⟨2023, 6, 30⟩ .arzt .jugendhilfe .ja = .nichtNeueFassung := by
  decide

/-- § 40f Abs 2: Anhörung soweit zweckmäßig und verhältnismäßig. -/
theorem ubgMjDaten_anhoeren :
    jugendhilfeAnhoeren tag .ja .ja = .geprueft .ja ∧ jugendhilfeAnhoeren tag .ja .nein = .geprueft .nein ∧ jugendhilfeAnhoeren tag .offen .ja = .geprueft .offen ∧
    jugendhilfeAnhoeren none .ja .ja = .uebergangOffen := by
  decide

/-- § 40g Abs 1: Ohne Zustimmung des Erziehungsberechtigten und ohne Einwilligung keine Erörterung. -/
theorem ubgMjDaten_schule_ohne_zustimmung (alter : Nat) (ef z v : Wertung) :
    schuleErörtern tag alter ef false false z v = .geprueft .nein := by
  have hr : Geltung.datenRegime tag = .ja := by decide
  unfold schuleErörtern anwendenDaten
  rw [hr]
  cases z <;> cases v <;> cases entscheidungsfaehigkeit alter ef <;> simp <;> rfl

/-- § 40g Abs 1: Die Zustimmung allein genügt sicher nur, wenn das Kind nicht entscheidungsfähig ist; kann es entscheiden und hat nicht eingewilligt, ist das Ergebnis offen. -/
theorem ubgMjDaten_schule_nur_eltern_offen :
    schuleErörtern tag 15 .ja true false .ja .ja = .geprueft .offen ∧ schuleErörtern tag 10 .ja true false .ja .ja = .geprueft .offen ∧
    schuleErörtern tag 15 .nein true false .ja .ja = .geprueft .ja ∧ schuleErörtern tag 10 .offen true false .ja .ja = .geprueft .offen := by
  decide

/-- § 40g Abs 1: die übrigen Ausgänge. -/
theorem ubgMjDaten_schule_beispiele :
    schuleErörtern tag 10 .nein true false .ja .ja = .geprueft .ja ∧ schuleErörtern tag 15 .offen false true .ja .ja = .geprueft .ja ∧
    schuleErörtern tag 15 .ja true true .ja .ja = .geprueft .ja ∧ schuleErörtern tag 10 .offen true true .ja .ja = .geprueft .ja ∧
    schuleErörtern tag 10 .nein false true .ja .ja = .geprueft .nein ∧ schuleErörtern tag 10 .offen false true .ja .ja = .geprueft .offen ∧
    schuleErörtern tag 15 .ja true true .nein .ja = .geprueft .nein := by
  decide

/-- § 40g Abs 2: Löschung nach Ende der Betreuung, nur personenbezogene Daten. -/
theorem ubgMjDaten_einrichtung :
    einrichtungPflichten tag true true = .geprueft ⟨true, true⟩ ∧ einrichtungPflichten tag true false = .geprueft ⟨true, false⟩ ∧
    einrichtungPflichten tag false true = .geprueft ⟨true, false⟩ := by
  decide

/- @nicht-modelliert 10002936/p40g/abs2/satz2: Unberührtheitsklausel für andere Aufbewahrungs- und Löschungspflichten -/

end AustrianLawLean.UbG.MinderjaehrigeDaten
