import AustrianLawLean.ZDG.Widerruf
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Zivildienstpflicht erlöschen lassen, um Polizist oder Soldat zu werden (§ 6b ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `10005603`: § 6b (`NOR40282450`). Zum Vergleich: die vom 1. Jänner 2019
bis 28. Dezember 2026 geltende Fassung (`NOR40211679`). BGBl. I Nr. 126/2026 lässt auch einen Dienst nach § 12c Abs 1 genügen und hebt Z 2
(rechtskundiger Dienst beim Bundesamt für Fremdenwesen und Asyl) auf.

Zitate:
* **§ 6b Abs 1 Satz 1:** „Der Zivildienstpflichtige kann nach Ableistung des ordentlichen Zivildienstes oder eines Dienstes nach § 12c Abs. 1 insgesamt
  zwei Mal das Erlöschen seiner Zivildienstpflicht beantragen, um Dienst als 1. Organ des öffentlichen Sicherheitsdienstes gemäß § 5 Abs. 2 des
  Sicherheitspolizeigesetzes (SPG), BGBl. Nr. 566/1991, oder (Anm.: Z 2 aufgehoben durch Art. 1 Z 10, BGBl. I Nr. 126/2026) 3. Soldat, der dem Bundesheer auf Grund eines Dienstverhältnisses oder als Präsenz- oder
  Ausbildungsdienstleistender angehört, oder 4. Angehöriger eines sonstigen Wachkörpers oder 5. sonstiger öffentlich Bediensteter, zu
  dessen Dienstausübung das Führen einer Schusswaffe erforderlich ist, versehen zu können.“
* **§ 6b Abs 1 Satz 2:** „Dazu muss er glaubhaft machen, dass er Dienst in einer von den Z 1 bis 5 umfassten Verwendungen nur deshalb nicht
  versehen kann, weil er Zivildienst geleistet hat, und erklären, dass er es nicht mehr aus Gewissensgründen ablehnt, Waffengewalt gegen
  Menschen anzuwenden.“
* **§ 6b Abs 2:** „Der Antrag ist schriftlich bei der Zivildienstserviceagentur einzubringen und hat die Erklärung nach Abs. 1 zu
  enthalten. Weiters hat der Zivildienstpflichtige gemäß Abs. 1 Z 1, 2, 4 und 5 eine von der für die zukünftige Verwendung zuständigen
  personalführenden Stelle gefertigte Erklärung über die Eignung für die Aufnahme in die angestrebte Verwendung vorzulegen.“
* **§ 6b Abs 3 Satz 1 und 2:** „Die Zivildienstserviceagentur hat das Erlöschen der Zivildienstpflicht für die Dauer von zwölf Monaten mit
  Bescheid festzustellen, wenn die in Abs. 1 und 2 angeführten Voraussetzungen vorliegen. Mit Rechtskraft des Bescheides wird der
  Betreffende wehrpflichtig.“
* **§ 6b Abs 4 Satz 1 und 2:** „Die tatsächliche Aufnahme in eine der in Abs. 1 Z 1 bis 5 angeführten Verwendungen innerhalb der Frist des
  Abs. 3 ist der Zivildienstserviceagentur nachzuweisen. Andernfalls wird der Betroffene wieder zivildienstpflichtig.“
* **§ 6b Abs 5 Satz 1:** „Von Wehrpflichtigen nach Abs. 3 ist kein Grundwehrdienst zu leisten.“

Frühere Fassung: Bis 31. Dezember 2018 (`NOR40141477`) war der Antrag nur „einmalig“ möglich, und die Frist war auf Antrag um bis zu zwölf
Monate zu verlängern, wenn die Aufnahme aus nicht zu vertretenden Gründen unterblieb. Die Funktionen geben für einen Stichtag, der vor dem 1. Jänner 2019 liegt,
`none`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "ZDG §6b" --gericht Vwgh` (0 Treffer); am 28. Dezember 2026 dieselbe Norm beim BVwG (drei
Entscheidungen, alle gelesen). Keine davon bindet wie ein Höchstgericht.
* **BVwG 8. 7. 2025, W208 2312557-1** (`ECLI:AT:BVWG:2025:W208.2312557.1.00`, Revision zugelassen): Ein Dienst bei der Polizei eines anderen
  Staates fällt nicht unter Abs 1; es ging dem Gesetzgeber darum, »ehemaligen Zivildienern die Möglichkeit zu eröffnen in den österreichischen
  Polizeidienst einzutreten«. Eine solche Verwendung ist `andere`. Ob der Verwaltungsgerichtshof entschieden hat, wurde nicht geprüft.
* **BVwG 6. 7. 2018, W208 2198045-1** (`ECLI:AT:BVWG:2018:W208.2198045.1.00`, zur Fassung bis 2018): Der Betroffene wird wieder
  zivildienstpflichtig, »wenn er den oa. Nachweis nicht erbringt«. Die Erläuterungen 871 BlgNR 24. GP zur Einführung des § 6b, im Erkenntnis
  W208 2312557-1 wiedergegeben, sagen dagegen: ‚Nur für den Fall der Nichtaufnahme in eine der im Gesetz genannten Verwendungen wird der
  Betroffene erneut zivildienstpflichtig‘. Ob ‚Andernfalls‘ auch am Nachweis hängt, bleibt deshalb `offen`.
* **BVwG 29. 6. 2017, W122 2149933-1** (`ECLI:AT:BVWG:2017:W122.2149933.1.00`): gekürzte Ausfertigung ohne Begründung.
Zur Frage, ob ein abgelehnter Antrag mitzählt, hat keine der drei etwas Tragendes.

## Geltungsbeginn

Modelliert ist § 6b in der seit 1. Jänner 2019 geltenden Fassung (Abs 1 und 4: § 76c Abs 37 ZDG; Abs 2, 3 und 5: BGBl. I Nr. 83/2010,
§ 76c Abs 26; gelesen in `NOR40270926`; Änderung durch BGBl. I Nr. 126/2026 seit 29. Dezember 2026, siehe
`ZDG.Verlaengerung`). Für frühere Stichtage geben `voraussetzungen` und `wiederZivildienstpflichtig` `none`. Die übrigen
Funktionen sind Bausteine dieser Fassung ohne eigenen Stichtag.

## Befunde

* **Soldaten brauchen keine Eignungserklärung** (`soldat_ohne_eignungserklaerung`): Die Erklärung der personalführenden Stelle verlangt
  Abs 2 nur für die Z 1, 2, 4 und 5.
* **Zwei Mal, nicht öfter** (`drittes_mal_nein`): Nach zwei Feststellungen scheitert jeder weitere Antrag, gleich wie gut er begründet ist.
* **Ohne Grundwehrdienst** (`erloeschen_ohne_grundwehrdienst`): Anders als nach Widerruf oder Aufhebung (mindestens vier Monate) ist nach
  dem Erlöschen nach § 6b kein Grundwehrdienst zu leisten.

## Annahmen und Lesarten

* Die zwölf Monate des Abs 3 beginnen mit der Rechtskraft des Bescheides (**Lesart**; Eingabe `beginn`). Ob ein Ende an einem freien Tag
  auf den nächsten Werktag rückt, ist offen.
* ‚wegen des Zivildienstes nicht versehen‘ ist eine Wertung (glaubhaft machen).
* ‚zwei Mal … beantragen‘: Ob ein abgelehnter Antrag mitzählt, ist offen (der Wortlaut nennt das Beantragen, der Zweck spricht für die
  Feststellungen).

## Nicht modelliert

* Die Verständigung des Militärkommandos (Abs 3 Satz 3, Abs 4 Satz 3) und die Verordnung zur Anrechnung des Zivildienstes (Abs 5 Satz 2).
* Die Bescheiderlassung und das Verfahren.

* @nicht-modelliert 10005603/p6b/abs3/satz2: Eintritt der Wehrpflicht mit Rechtskraft des Bescheides; keine eigene Funktion.
* @nicht-modelliert 10005603/p6b/abs3/satz3: Verständigung des Militärkommandos.
* @nicht-modelliert 10005603/p6b/abs4/satz3: Feststellungsbescheid über den Beginn der Zivildienstpflicht, Verfahren.
* @nicht-modelliert 10005603/p6b/abs5/satz2: Verordnungsermächtigung zur Anrechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6b ZDG (Erlöschen für den Dienst mit Waffe) | `soldat_ohne_eignungserklaerung`, `drittes_mal_nein`, `erloeschen_ohne_grundwehrdienst`

namespace AustrianLawLean.ZDG.Erloeschen

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZDG.Widerruf (abNovelle2019 grundwehrdienstRest grundwehrdienst_mindestens_vier)

/-- § 6b Abs 1: die angestrebte Verwendung. -/
inductive Verwendung where
  /-- Z 1: Organ des öffentlichen Sicherheitsdienstes (Polizei). -/
  | sicherheitsdienst
  /-- Z 2: rechtskundiger Dienst beim BFA mit Befehls- und Zwangsgewalt. -/
  | bfaRechtskundig
  /-- Z 3: Soldatin oder Soldat. -/
  | soldat
  /-- Z 4: sonstiger Wachkörper. -/
  | wachkoerper
  /-- Z 5: sonstiger öffentlich Bediensteter, der eine Schusswaffe führen muss. -/
  | mitSchusswaffe
  /-- Eine andere Verwendung, auch ein Polizeidienst in einem anderen Staat (BVwG 8. 7. 2025, W208 2312557-1). -/
  | andere
  deriving DecidableEq, Repr

/-- § 6b Abs 1 Z 1 bis 5: die erfassten Verwendungen.
    @key 10005603/p6b/abs1/z1
    @key 10005603/p6b/abs1/z3
    @key 10005603/p6b/abs1/z4
    @key 10005603/p6b/abs1/z5 -/
def erfasst : Verwendung → Bool
  | .andere => false
  | _ => true

/-- § 6b Abs 1 am Tag `stichtag`: seit 29. Dezember 2026 ohne Z 2 (rechtskundiger Dienst beim BFA). -/
def erfasstAm (stichtag : Datum) (v : Verwendung) : Bool :=
  erfasst v && !(decide (v = .bfaRechtskundig) && !Datum.lt stichtag Verlaengerung.abNovelle2026)

/-- § 6b Abs 2 Satz 2: Ist eine Eignungserklärung der personalführenden Stelle vorzulegen?
    @key 10005603/p6b/abs2/satz2 -/
def eignungserklaerungNoetig : Verwendung → Bool
  | .sicherheitsdienst | .bfaRechtskundig | .wachkoerper | .mitSchusswaffe => true
  | .soldat | .andere => false

/-- Der Antrag nach § 6b. -/
structure Antrag where
  /-- Abs 1: Der ordentliche Zivildienst ist abgeleistet. -/
  abgeleistet : Bool
  /-- Abs 1: Wie oft wurde das Erlöschen schon festgestellt? -/
  bisher : Nat
  /-- Abs 1: Wie oft wurde ein Antrag schon abgelehnt? -/
  abgelehnt : Nat
  /-- Abs 1: die angestrebte Verwendung. -/
  verwendung : Verwendung
  /-- Abs 1 Satz 2: glaubhaft, dass nur der geleistete Zivildienst im Weg steht (Wertung). -/
  nurWegenZivildienst : Wertung
  /-- Abs 1 Satz 2: erklärt, Waffengewalt nicht mehr aus Gewissensgründen abzulehnen. -/
  erklaerung : Bool
  /-- Abs 2: schriftlich bei der Zivildienstserviceagentur eingebracht. -/
  schriftlich : Bool
  /-- Abs 2 Satz 2: Eignungserklärung liegt bei. -/
  eignungserklaerung : Bool
  /-- Abs 1 seit 29. Dezember 2026: ein Dienst nach § 12c Abs 1 ist abgeleistet. -/
  dienst12c : Bool

/-- § 6b Abs 1 bis 3: Liegen die Voraussetzungen für die Feststellung des Erlöschens vor? `none` vor 2019.
    @key 10005603/p6b/abs1/satz1
    @key 10005603/p6b/abs2/satz1
    @key 10005603/p6b/abs3/satz1
    @key 10005603/p6b/abs1/s1/satz1
    @key 10005603/p6b/abs1/s1/satz2
    @key 10005603/p6b/abs1/s1/satz1
    @key 10005603/p6b/abs1/s1/satz2 -/
def voraussetzungen (a : Antrag) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2019 then none
  else some (((Wertung.ofBool ((a.abgeleistet || (a.dienst12c && !Datum.lt stichtag Verlaengerung.abNovelle2026)) && decide (a.bisher < 2) &&
    erfasstAm stichtag a.verwendung && a.erklaerung && a.schriftlich &&
    (!eignungserklaerungNoetig a.verwendung || a.eignungserklaerung))).und a.nurWegenZivildienst).und
    (if a.bisher + a.abgelehnt < 2 then .ja else .offen))

/-- Befund: Wer Soldatin oder Soldat werden will, braucht keine Eignungserklärung: Das Ergebnis hängt nicht davon ab. -/
theorem soldat_ohne_eignungserklaerung (a : Antrag) (t : Datum) (h : a.verwendung = .soldat) (e : Bool) :
    voraussetzungen { a with eignungserklaerung := e } t = voraussetzungen a t := by
  simp [voraussetzungen, h, eignungserklaerungNoetig]

example : voraussetzungen ⟨true, 0, 0, .soldat, .ja, true, true, false, false⟩ ⟨2027, 1, 4⟩ =
    voraussetzungen ⟨true, 0, 0, .soldat, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ :=
  soldat_ohne_eignungserklaerung ⟨true, 0, 0, .soldat, .ja, true, true, true, false⟩ _ rfl false

/-- Befund: Ein dritter Antrag scheitert. -/
theorem drittes_mal_nein (a : Antrag) (t : Datum) (h : 2 ≤ a.bisher) (ht : Datum.lt t abNovelle2019 = false) :
    voraussetzungen a t = some .nein := by
  have : ¬ a.bisher < 2 := by omega
  simp only [voraussetzungen, ht, Bool.false_eq_true, ite_false, decide_eq_false this, Bool.and_false, Bool.false_and]
  cases a.nurWegenZivildienst <;> split <;> rfl

example : voraussetzungen ⟨true, 2, 0, .sicherheitsdienst, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .nein :=
  drittes_mal_nein _ _ (by decide) (by decide)

/-- Beispiel zur Lesart: Eine Feststellung und eine Ablehnung liegen zurück: Ob noch ein Antrag möglich ist, bleibt offen. -/
example : voraussetzungen ⟨true, 1, 1, .soldat, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .offen := by decide

/-- Beispiele: Polizei mit Eignungserklärung ja, ohne sie nein; das zweite Mal geht; vor Ableistung nein; bei offener Wertung offen. -/
example :
    voraussetzungen ⟨true, 0, 0, .sicherheitsdienst, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    voraussetzungen ⟨true, 0, 0, .sicherheitsdienst, .ja, true, true, false, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    voraussetzungen ⟨true, 1, 0, .wachkoerper, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    voraussetzungen ⟨false, 0, 0, .soldat, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    voraussetzungen ⟨true, 0, 0, .andere, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    voraussetzungen ⟨true, 0, 0, .bfaRechtskundig, .offen, true, true, true, false⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    voraussetzungen ⟨true, 0, 0, .bfaRechtskundig, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    voraussetzungen ⟨false, 0, 0, .soldat, .ja, true, true, true, true⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    voraussetzungen ⟨false, 0, 0, .soldat, .ja, true, true, true, true⟩ ⟨2026, 12, 28⟩ = some .nein ∧
    voraussetzungen ⟨true, 0, 0, .mitSchusswaffe, .ja, false, true, true, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    voraussetzungen ⟨true, 0, 0, .soldat, .ja, true, false, true, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    voraussetzungen ⟨true, 0, 0, .soldat, .ja, true, true, true, false⟩ ⟨2018, 12, 31⟩ = none := by decide

/-- § 6b Abs 3 und 4: Ist die Person wieder zivildienstpflichtig, weil die Aufnahme in eine der Verwendungen nicht rechtzeitig erfolgt ist?
    `beginn`: Rechtskraft des Bescheides (Lesart), `aufnahme`: Tag der tatsächlichen Aufnahme, `none`: (noch) keine; `nachgewiesen`: Die
    Aufnahme ist der Zivildienstserviceagentur nachgewiesen. `ja`: wieder zivildienstpflichtig. Fehlt nur der Nachweis, ist es innerhalb der
    Frist des Abs 3 `nein` (sie läuft noch), danach `offen`: Ob ‚Andernfalls‘ auch am Nachweis hängt, sagt der Text nicht. `none` vor 2019.
    @key 10005603/p6b/abs4/satz1
    @key 10005603/p6b/abs4/satz2 -/
def wiederZivildienstpflichtig (beginn : Datum) (aufnahme : Option Datum) (nachgewiesen : Bool) (heute : Datum) : Option Wertung :=
  if Datum.lt beginn abNovelle2019 then none
  else
    let ende := beginn.plusMonate 12
    match aufnahme with
    | some a => some ((rechtzeitigMitOderOhneVerschiebung ende a).nicht.oder (if nachgewiesen then .nein else (rechtzeitigMitOderOhneVerschiebung ende heute).nicht.und .offen))
    | none => some (rechtzeitigMitOderOhneVerschiebung ende heute).nicht

/-- Beispiele: Rechtskraft am 1. März 2027: Aufnahme am 1. März 2028 rechtzeitig, am 2. März 2028 zu spät; ohne Aufnahme ist die Person nach
    dem Ablauf wieder zivildienstpflichtig, vorher nicht. -/
example :
    wiederZivildienstpflichtig ⟨2027, 3, 1⟩ (some ⟨2028, 3, 1⟩) true ⟨2028, 6, 1⟩ = some .nein ∧
    wiederZivildienstpflichtig ⟨2027, 3, 1⟩ (some ⟨2028, 3, 2⟩) true ⟨2028, 6, 1⟩ = some .ja ∧
    wiederZivildienstpflichtig ⟨2027, 3, 1⟩ none true ⟨2027, 12, 1⟩ = some .nein ∧
    wiederZivildienstpflichtig ⟨2027, 3, 1⟩ none true ⟨2028, 3, 2⟩ = some .ja ∧
    wiederZivildienstpflichtig ⟨2018, 3, 1⟩ none true ⟨2028, 3, 2⟩ = none := by
  decide +kernel

/-- Beispiel: Rechtzeitig aufgenommen, aber nicht nachgewiesen: während der Frist nicht wieder zivildienstpflichtig, danach offen. -/
example : wiederZivildienstpflichtig ⟨2027, 3, 1⟩ (some ⟨2027, 6, 1⟩) false ⟨2027, 7, 1⟩ = some .nein ∧
    wiederZivildienstpflichtig ⟨2027, 3, 1⟩ (some ⟨2027, 6, 1⟩) false ⟨2028, 6, 1⟩ = some .offen := by
  decide +kernel

/-- Die drei Wege aus der Zivildienstpflicht. -/
inductive Weg where
  | widerruf
  | aufhebung
  | erloeschen6b
  deriving DecidableEq, Repr

/-- § 6 Abs 5 und § 6b Abs 5: Monate Grundwehrdienst, die danach noch zu leisten sind.
    @key 10005603/p6b/abs5/satz1 -/
def grundwehrdienstNach (w : Weg) (dauer geleistet : Nat) : Nat :=
  match w with
  | .widerruf | .aufhebung => grundwehrdienstRest dauer geleistet
  | .erloeschen6b => 0

/-- Befund: Nur das Erlöschen nach § 6b führt ohne Grundwehrdienst in die Wehrpflicht; nach Widerruf und Aufhebung sind es immer mindestens
    vier Monate. -/
theorem erloeschen_ohne_grundwehrdienst (w : Weg) (d z : Nat) : grundwehrdienstNach w d z = 0 ↔ w = .erloeschen6b := by
  cases w <;> simp [grundwehrdienstNach]
  all_goals
    have := grundwehrdienst_mindestens_vier d z
    omega

example : grundwehrdienstNach .erloeschen6b 6 9 = 0 := (erloeschen_ohne_grundwehrdienst _ _ _).2 rfl

example : grundwehrdienstNach .widerruf 6 0 = 6 ∧ grundwehrdienstNach .aufhebung 6 9 = 4 := by decide

/-- Beispiel: Ein Bescheid, der am 1. Jänner 2019 rechtskräftig wird, fällt schon unter die geltende Fassung. -/
example : wiederZivildienstpflichtig ⟨2019, 1, 1⟩ none true ⟨2019, 6, 1⟩ = some .nein := by
  decide +kernel

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : erfasstAm ⟨2026, 12, 29⟩ .bfaRechtskundig = false ∧
    voraussetzungen ⟨false, 0, 0, .soldat, .ja, true, true, true, true⟩ ⟨2026, 12, 29⟩ = some .ja := by decide

end AustrianLawLean.ZDG.Erloeschen
