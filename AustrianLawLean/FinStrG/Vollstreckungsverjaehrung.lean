import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StGB.Verjaehrungsablauf

/-!
# Verjährung der Vollstreckbarkeit (§ 32 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 32 `NOR40161302` (seit 1. März 2014).

* **§ 32 Abs 1:** „Die Vollstreckbarkeit von Strafen wegen Finanzvergehen erlischt durch Verjährung. Die Frist für die Verjährung beginnt mit der Rechtskraft der Entscheidung, in der auf die zu vollstreckende Strafe erkannt worden ist. Sie beträgt fünf Jahre.“
* **§ 32 Abs 2:** „Wird gegen den Bestraften in der Verjährungsfrist auf eine neue Strafe wegen eines Finanzvergehens erkannt, so tritt die Verjährung der Vollstreckbarkeit nicht ein, bevor nicht auch die Vollstreckbarkeit dieser Strafe erloschen ist.“
* **§ 32 Abs 3:** „In die Verjährungsfrist werden nicht eingerechnet: a) die Probezeit im Fall einer bedingten Nachsicht der Strafe oder im Fall einer bedingten Entlassung; b) Zeiten, für die dem Bestraften ein Aufschub des Vollzuges einer Freiheitsstrafe, es sei denn wegen Vollzugsuntauglichkeit, oder der Zahlung einer Geldstrafe oder eines Wertersatzes gewährt worden ist; c) Zeiten, in denen der Bestrafte auf behördliche Anordnung angehalten worden ist; d) Zeiten, in denen sich der Bestrafte im Ausland aufgehalten hat; e) Zeiten von der Einbringung einer Beschwerde an den Verfassungsgerichtshof oder einer Revision an den Verwaltungsgerichtshof bezüglich des Strafverfahrens bis zu deren Erledigung.“ Lit e gibt es seit 1. Jänner 2008 (`NOR40088713`, davor `NOR12043063`).
* **§ 32 Abs 4:** „Der Vollzug der Freiheitsstrafe unterbricht die Verjährung. Hört die Unterbrechung auf, ohne daß der Bestrafte endgültig entlassen wird, so beginnt die Verjährungsfrist unbeschadet der Bestimmungen des Abs. 3 von neuem zu laufen.“
* **§ 32 Abs 5:** „Die Bestimmungen der Abs. 1 und 3 gelten dem Sinne nach auch für den Haftungsbeteiligten (§ 76 lit. b).“

## Rechtsprechung

Abfrage am 23. Dezember 2026 nach Norm § 32: Justiz 4, VwGH 5 Treffer; in den Rechtssätzen der Justiz ‚§ 32 FinStrG UND Vollstreckbarkeit‘ 0 Treffer. Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0086521:** Freiheitsstrafe, Geldstrafe und Wertersatz nebeneinander verjähren »gesondert«. **OGH RS0086526:** § 32 FinStrG geht den §§ 59, 60 StGB als lex specialis et posterior vor.
* **VwGH 2012/16/0229:** Kann die Geldstrafe wegen Verjährung nicht mehr vollzogen werden, darf auch die Ersatzfreiheitsstrafe nicht vollstreckt werden.

## Befunde

* **Immer fünf Jahre** (`fuenf_statt_fuenfzehn`): Eine Freiheitsstrafe von zwei Jahren wegen eines Finanzvergehens verjährt in fünf Jahren, dieselbe Strafe nach dem StGB in fünfzehn.
* **Jede Strafe für sich** (`jede_strafe_gesondert`): Ein Zahlungsaufschub hält nur die Geldstrafe offen.

**Lesarten:**
* **Letzter Tag:** Fällt er auf einen Samstag, Sonntag oder Feiertag, sagt § 32 nicht, ob die Frist erst am nächsten Werktag endet. Bis zum rechnerischen Tag ist die Strafe vollstreckbar, nach dem verschobenen nicht mehr, dazwischen ist das Ergebnis `offen` (`letzter_tag_am_wochenende`).
* **„in der Verjährungsfrist“ (Abs 2):** Die Frist beginnt mit der Rechtskraft; eine neue Strafe davor verlängert nicht. Hat die Frist nach einer Unterbrechung von neuem begonnen (Abs 4), zählt hier auch eine neue Strafe aus der Zeit zwischen Rechtskraft und Neubeginn. Gegenlesart: nur eine Strafe
  in der neuen Frist (`neue_strafe_vor_neubeginn`).

**Annahmen:** Rechtskraft ab 1995 (ein früheres Jahr braucht das Modul nicht). Nicht eingerechnete Zeiten sind volle Tage ohne Überschneidung. Die Fassung vor 2008 zählt die Zeit beim Höchstgericht mit; ob lit e auch Zeiten vor 2008 erfasst, sagt § 265 nicht, der Parameter `recht` ist deshalb eine Eingabe.

## Nicht modelliert

* Ob der Vollzug der Ersatzfreiheitsstrafe die Verjährung der Geldstrafe unterbricht (Abs 4 spricht nur vom „Vollzug der Freiheitsstrafe“).
* Die Vollziehung selbst (`Geldstrafenvollzug`, `Strafvollzug`), der Verfall (`Verfall`), die Löschung aus dem Strafregister (`Tilgung`). Die Verjährung der Strafbarkeit steht in `Verjaehrung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 FinStrG (Verjährung der Vollstreckbarkeit: fünf Jahre, neue Strafe, nicht eingerechnete Zeiten, Unterbrechung, Haftungsbeteiligte), §§ 59, 60 StGB, OGH RS0086521, RS0086526, VwGH 2012/16/0229 | `fuenf_statt_fuenfzehn`, `jede_strafe_gesondert`, `vollstreckung_ablauf`, `haftungsbeteiligter_ohne_abs2`

namespace AustrianLawLean.FinStrG.Vollstreckungsverjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebungBao)
open AustrianLawLean.StGB.AllgemeinerTeil (Verjaehrung)
open Geltung (seit)

/-- § 32 Abs 3: nicht eingerechnete Zeiten in Tagen. -/
structure Zeiten where
  /-- lit a: Probezeit. -/
  probezeit : Nat
  /-- lit b: Aufschub des Vollzugs (aus anderen Gründen als Vollzugsuntauglichkeit) oder der Zahlung. -/
  aufschub : Nat
  /-- lit b: Aufschub des Vollzugs wegen Vollzugsuntauglichkeit; diese Zeit wird eingerechnet und verlängert nicht. -/
  vollzugsuntauglich : Nat
  /-- lit c: auf behördliche Anordnung angehalten. -/
  angehalten : Nat
  /-- lit d: Aufenthalt im Ausland. -/
  ausland : Nat
  /-- lit e: Verfahren beim Verfassungs- oder Verwaltungsgerichtshof. -/
  hoechstgericht : Nat
  deriving DecidableEq, Repr

/-- Keine Hemmung. -/
def keineZeiten : Zeiten := ⟨0, 0, 0, 0, 0, 0⟩

/-- § 32 Abs 3: Tage, die nicht eingerechnet werden; lit e seit 2008. -/
def hemmungstage (recht : Datum) (z : Zeiten) : Nat := z.probezeit + z.aufschub + z.angehalten + z.ausland + (if seit .auslieferung2008 recht then z.hoechstgericht else 0)

/-- Jeder Buchstabe verlängert um seine Tage; Vollzugsuntauglichkeit nicht, lit e vor 2008 nicht. -/
theorem hemmung_je_buchstabe :
    hemmungstage ⟨2024, 3, 1⟩ { keineZeiten with probezeit := 10 } = 10 ∧ hemmungstage ⟨2024, 3, 1⟩ { keineZeiten with aufschub := 10 } = 10 ∧ hemmungstage ⟨2024, 3, 1⟩ { keineZeiten with vollzugsuntauglich := 10 } = 0 ∧
    hemmungstage ⟨2024, 3, 1⟩ { keineZeiten with angehalten := 10 } = 10 ∧ hemmungstage ⟨2024, 3, 1⟩ { keineZeiten with ausland := 10 } = 10 ∧ hemmungstage ⟨2008, 1, 1⟩ { keineZeiten with hoechstgericht := 10 } = 10 ∧
    hemmungstage ⟨2007, 12, 31⟩ { keineZeiten with hoechstgericht := 10 } = 0 := by
  decide +kernel

/-- Die zu vollstreckende Strafe. Nur der Vollzug der Freiheitsstrafe unterbricht (Abs 4), deshalb hat nur sie eine Unterbrechung. -/
inductive Strafe where
  /-- `unterbrechungEnde`: Tag, an dem ihr Vollzug ohne endgültige Entlassung aufgehört hat. -/
  | freiheitsstrafe (unterbrechungEnde : Option Datum)
  | geldstrafeOderWertersatz
  deriving DecidableEq, Repr

/-- § 32 Abs 4: Tag, an dem die Frist von neuem begonnen hat, falls es einen gibt. -/
def neubeginn : Strafe → Option Datum
  | .freiheitsstrafe u => u
  | .geldstrafeOderWertersatz => none

/-- § 32 Abs 1, 3 und 4: Rechnerisch letzter Tag der Frist ohne neue Strafe. -/
def grundfrist (recht rechtskraft : Datum) (s : Strafe) (z : Zeiten) : Datum :=
  Datum.plusTage (Datum.plusJahre ((neubeginn s).getD rechtskraft) 5) (hemmungstage recht z)

/-- **Satz:** Die Grundfrist ist die Rechnung des § 60 StGB mit einer Frist von fünf Jahren. -/
theorem grundfrist_wie_stgb (recht rechtskraft : Datum) (s : Strafe) (z : Zeiten) :
    StGB.Verjaehrungsablauf.vollstreckbarBis (.jahre 5) rechtskraft (neubeginn s) (hemmungstage recht z) = some (grundfrist recht rechtskraft s z) := rfl

/-- Neue Strafe wegen eines Finanzvergehens (§ 32 Abs 2). `ende`: letzter Tag, an dem sie vollstreckt werden kann. -/
structure NeueStrafe where
  erkanntAm : Datum
  ende : Datum
  deriving DecidableEq, Repr

/-- § 32 Abs 2: Ist die neue Strafe „in der Verjährungsfrist“ erkannt, die mit der Rechtskraft beginnt und rechnerisch am Tag `ende` endet? -/
def inDerFrist (rechtskraft ende erkanntAm : Datum) : Wertung := Wertung.und (Wertung.ofBool (Datum.le rechtskraft erkanntAm)) (rechtzeitigMitOderOhneVerschiebungBao ende erkanntAm)

/-- § 32 Abs 1 bis 4: Rechnerisch letzter Tag, an dem die Strafe vollstreckt werden kann. `none`: Es hängt davon ab, ob sich das Fristende von einem freien Tag auf den nächsten Werktag verschiebt. -/
def vollstreckbarBis (recht rechtskraft : Datum) (s : Strafe) (z : Zeiten) (neue : Option NeueStrafe) : Option Datum :=
  let g := grundfrist recht rechtskraft s z
  match neue with
  | none => some g
  | some n => match inDerFrist rechtskraft g n.erkanntAm with
    | .ja => some (StGB.Verjaehrungsablauf.spaeter g n.ende)
    | .nein => some g
    | .offen => none

/-- § 32 Abs 5: Beim Haftungsbeteiligten gelten nur Abs 1 und 3: keine Verlängerung durch eine neue Strafe, keine Unterbrechung. -/
def haftungVollstreckbarBis (recht rechtskraft : Datum) (z : Zeiten) : Datum := grundfrist recht rechtskraft .geldstrafeOderWertersatz z

/-- Darf die Strafe am Tag `heute` noch vollstreckt werden, wenn die Frist rechnerisch am Tag `ende` endet? Ist `ende` ein freier Tag, bleibt es bis zum nächsten Werktag `offen`. -/
def vollstreckbar (ende : Option Datum) (heute : Datum) : Wertung :=
  match ende with
  | none => .offen
  | some e => rechtzeitigMitOderOhneVerschiebungBao e heute

/-- Rechtskraft am 10. März 2021: vollstreckbar bis 10. März 2026 (Dienstag). Eine neue Strafe vom Tag der Rechtskraft bis zum letzten Tag verlängert bis zu deren Ende, eine frühere oder spätere nicht; eine kürzer laufende auch nicht. Nach abgebrochenem Vollzug der
    Freiheitsstrafe fünf neue Jahre. -/
theorem vollstreckung_ablauf :
    let bis := vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩
    bis .geldstrafeOderWertersatz keineZeiten none = some ⟨2026, 3, 10⟩ ∧ vollstreckbar (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ = .ja ∧ vollstreckbar (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ = .nein ∧
    bis .geldstrafeOderWertersatz keineZeiten (some ⟨⟨2026, 3, 10⟩, ⟨2031, 4, 20⟩⟩) = some ⟨2031, 4, 20⟩ ∧ bis .geldstrafeOderWertersatz keineZeiten (some ⟨⟨2026, 3, 11⟩, ⟨2031, 4, 20⟩⟩) = some ⟨2026, 3, 10⟩ ∧
    bis .geldstrafeOderWertersatz keineZeiten (some ⟨⟨2021, 3, 10⟩, ⟨2031, 4, 20⟩⟩) = some ⟨2031, 4, 20⟩ ∧ bis .geldstrafeOderWertersatz keineZeiten (some ⟨⟨2021, 3, 9⟩, ⟨2031, 4, 20⟩⟩) = some ⟨2026, 3, 10⟩ ∧
    bis .geldstrafeOderWertersatz { keineZeiten with ausland := 365 } (some ⟨⟨2021, 4, 1⟩, ⟨2026, 5, 1⟩⟩) = some ⟨2027, 3, 10⟩ ∧
    bis (.freiheitsstrafe (some ⟨2023, 6, 1⟩)) keineZeiten none = some ⟨2028, 6, 1⟩ ∧ bis (.freiheitsstrafe none) keineZeiten none = some ⟨2026, 3, 10⟩ := by
  decide +kernel

/-- **Lesart mit Gegenlesart:** Rechtskraft am 14. März 2021, letzter Tag ist Samstag, 14. März 2026. Am Samstag noch vollstreckbar, am Montag `offen`, am Dienstag nicht mehr. Ob eine neue Strafe vom Montag verlängert, ist ebenso offen. -/
theorem letzter_tag_am_wochenende :
    let bis := vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 14⟩ .geldstrafeOderWertersatz keineZeiten
    vollstreckbar (bis none) ⟨2026, 3, 14⟩ = .ja ∧ vollstreckbar (bis none) ⟨2026, 3, 16⟩ = .offen ∧ vollstreckbar (bis none) ⟨2026, 3, 17⟩ = .nein ∧
    bis (some ⟨⟨2026, 3, 16⟩, ⟨2031, 4, 20⟩⟩) = none ∧ vollstreckbar (bis (some ⟨⟨2026, 3, 16⟩, ⟨2031, 4, 20⟩⟩)) ⟨2027, 1, 4⟩ = .offen := by
  decide +kernel

/-- **Lesart mit Gegenlesart (Abs 2 und 4):** Eine neue Strafe von 2022, vollstreckbar bis 2029, verlängert auch dann, wenn die Frist erst am 1. Juni 2023 neu begonnen hat. Nach der Gegenlesart endete sie am 1. Juni 2028. -/
theorem neue_strafe_vor_neubeginn :
    vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ (.freiheitsstrafe (some ⟨2023, 6, 1⟩)) keineZeiten (some ⟨⟨2022, 5, 5⟩, ⟨2029, 1, 8⟩⟩) = some ⟨2029, 1, 8⟩ ∧ grundfrist ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ (.freiheitsstrafe (some ⟨2023, 6, 1⟩)) keineZeiten = ⟨2028, 6, 1⟩ := by
  decide +kernel

/-- **Befund:** Dieselbe neue Strafe verlängert beim Bestraften, beim Haftungsbeteiligten nicht (§ 32 Abs 5); Hemmung gilt für beide. -/
theorem haftungsbeteiligter_ohne_abs2 :
    haftungVollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ keineZeiten = ⟨2026, 3, 10⟩ ∧ vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ .geldstrafeOderWertersatz keineZeiten (some ⟨⟨2025, 5, 5⟩, ⟨2030, 5, 5⟩⟩) = some ⟨2030, 5, 5⟩ ∧
    haftungVollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ { keineZeiten with aufschub := 31 } = ⟨2026, 4, 10⟩ := by
  decide +kernel

/-- **Befund (OGH RS0086526):** Zwei Jahre Freiheitsstrafe, rechtskräftig am 10. März 2021: nach § 32 FinStrG bis 10. März 2026 vollstreckbar, nach § 59 StGB bis 10. März 2036. -/
theorem fuenf_statt_fuenfzehn :
    vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ (.freiheitsstrafe none) keineZeiten none = some ⟨2026, 3, 10⟩ ∧ StGB.Verjaehrungsablauf.vollstreckbarBis (StGB.Verjaehrungsablauf.frist59 false (.freiheitsstrafe 24)) ⟨2021, 3, 10⟩ none 0 = some ⟨2036, 3, 10⟩ := by
  decide +kernel

/-- **Befund (OGH RS0086521):** Im selben Urteil Geldstrafe (Zahlungsaufschub 100 Tage) und Freiheitsstrafe (kein Aufschub): Am 1. April 2026 ist nur noch die Geldstrafe vollstreckbar. -/
theorem jede_strafe_gesondert :
    vollstreckbar (vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ .geldstrafeOderWertersatz { keineZeiten with aufschub := 100 } none) ⟨2026, 4, 1⟩ = .ja ∧ vollstreckbar (vollstreckbarBis ⟨2024, 3, 1⟩ ⟨2021, 3, 10⟩ (.freiheitsstrafe none) keineZeiten none) ⟨2026, 4, 1⟩ = .nein := by
  decide +kernel

/-- VwGH 2012/16/0229: Die Ersatzfreiheitsstrafe darf nur vollstreckt werden, solange die Geldstrafe vollstreckbar ist; `geldstrafeUneinbringlich` nach § 20 Abs 1. -/
def ersatzfreiheitsstrafeVollstreckbar (geldstrafeEnde : Option Datum) (heute : Datum) (geldstrafeUneinbringlich : Bool) : Wertung := if geldstrafeUneinbringlich then vollstreckbar geldstrafeEnde heute else .nein

/-- Am letzten Tag noch, am Tag danach nicht mehr; ist die Geldstrafe einbringlich, nie. -/
theorem ersatzfreiheitsstrafe_faellt_mit :
    ersatzfreiheitsstrafeVollstreckbar (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ true = .ja ∧ ersatzfreiheitsstrafeVollstreckbar (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ true = .nein ∧ ersatzfreiheitsstrafeVollstreckbar (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ false = .nein := by
  decide +kernel

end AustrianLawLean.FinStrG.Vollstreckungsverjaehrung
