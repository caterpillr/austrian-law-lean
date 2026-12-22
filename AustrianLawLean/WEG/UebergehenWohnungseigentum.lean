import AustrianLawLean.WEG.VorlaeufigesWohnungseigentum

/-!
# Übergehen in Wohnungseigentum (§ 51 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 51 (`NOR40029936`).

Zitate:
* **§ 51 WEG 2002:**
  * § 51 Satz 1: „Sobald eine andere Person als der Alleineigentümer Miteigentum an der Liegenschaft erwirbt, geht das vorläufige Wohnungseigentum - unbeschadet der Unwirksamkeit von Festlegungen gemäß § 49 - in Wohnungseigentum über.“
  * § 51 Satz 2: „Jeder Wohnungseigentümer kann die dem entsprechende Berichtigung des Grundbuchsstandes beantragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 51 (0 Treffer unter der Norm; ob Entscheidungen die Bestimmung anders
zitieren, ist nicht geprüft). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 51 verlangt nur eine andere Person als den Alleineigentümer, nicht wie §§ 46 und 47 eine nicht nahestehende.
* § 51 Satz 2 gibt das Antragsrecht jedem Wohnungseigentümer; für andere sagt der Satz nichts.

## Befunde

* **Auch Nahestehende (`uebergang51_beispiele`):** Im Modell tritt der Übergang unabhängig vom Naheverhältnis ein, anders als der Fristbeginn nach § 46.

**Annahmen:** Der Erwerb ist als vollzogen (verbüchert oder sonst wirksam) vorausgesetzt; wann er das ist, entscheidet anderes Recht.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 8 Mutanten, 8 gültig, 8 getötet. `naheverhaeltnis_ohne_einfluss51` ist eine Unabhängigkeitsaussage; ein
gezielter Mutant (Übergang nur ohne familiäres Verhältnis) scheitert.

## Nicht modelliert

* Das Verfahren zur Berichtigung des Grundbuchs.
* Die Unwirksamkeit der Festlegungen nach § 49, die unberührt bleibt, steht in `WEG.VorlaeufigesWohnungseigentum`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 51 WEG 2002 | `uebergang51_beispiele`, `berichtigungsantrag51_beispiele`

namespace AustrianLawLean.WEG.UebergehenWohnungseigentum

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WEG.VorlaeufigesWohnungseigentum (Erwerb fristbeginn46)

/-- Die Rechtsform an der Liegenschaft. -/
inductive Form51 where
  | vorlaeufig
  | wohnungseigentum
  deriving DecidableEq, Repr

/-- § 51 Satz 1: Sobald eine andere Person als der Alleineigentümer Miteigentum erwirbt, geht das vorläufige Wohnungseigentum in Wohnungseigentum über
    (die Unwirksamkeit der Festlegungen nach § 49 bleibt unberührt).

    @key p51/t1/satz1 -/
def form51 (erwerb : Option Erwerb) : Form51 :=
  match erwerb with
  | some e => if e.verschieden then .wohnungseigentum else .vorlaeufig
  | none => .vorlaeufig

/-- Anderer Erwerber: Übergang; derselbe oder keiner: nicht. -/
theorem uebergang51_beispiele :
    form51 (some ⟨⟨2026, 1, 1⟩, true, .nein, .nein⟩) = .wohnungseigentum ∧ form51 (some ⟨⟨2026, 1, 1⟩, false, .nein, .nein⟩) = .vorlaeufig ∧
    form51 none = .vorlaeufig := by decide

/-- § 51 Satz 1 verlangt kein fehlendes Naheverhältnis: Die Form hängt nicht davon ab. -/
theorem naheverhaeltnis_ohne_einfluss51 (e : Erwerb) (f w : Wertung) :
    form51 (some { e with familiaer := f, wirtschaftlich := w }) = form51 (some e) := rfl

/-- Gegenprobe zu § 46: Ein Erwerb durch eine familiär verbundene Person lässt das vorläufige Wohnungseigentum übergehen, setzt aber die Frist
    nicht in Gang. -/
theorem familiaer_uebergang_ohne_fristbeginn (d : AustrianLawLean.Grundlagen.Datum) :
    form51 (some ⟨d, true, .ja, .nein⟩) = .wohnungseigentum ∧ fristbeginn46 (some ⟨d, true, .ja, .nein⟩) = .nochNicht := ⟨rfl, rfl⟩

/-- § 51 Satz 2: Jeder Wohnungseigentümer kann die Berichtigung des Grundbuchsstandes beantragen; zu anderen Personen sagt der Satz nichts.

    @key p51/t1/satz2 -/
def berichtigungsantrag51 (wohnungseigentuemer : Bool) : Wertung := if wohnungseigentuemer then .ja else .offen

/-- Wohnungseigentümer ja, andere offen. -/
theorem berichtigungsantrag51_beispiele : berichtigungsantrag51 true = .ja ∧ berichtigungsantrag51 false = .offen := by decide

end AustrianLawLean.WEG.UebergehenWohnungseigentum
