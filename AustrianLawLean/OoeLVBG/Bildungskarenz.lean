import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Bildungskarenz und Bildungsteilzeit (§ 48a Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
30. Dezember 2026, CC BY 4.0. § 48a (`LOO40014675`, seit 1. Jänner 2014). Die Fassung davor (`LOO40005760`) wurde gelesen: Sie
verlangte drei Jahre Dienst und kannte keine Bildungsteilzeit.

Zitate:
* **§ 48a Abs 1**: „Sofern das Dienstverhältnis ununterbrochen mindestens sechs Monate gedauert hat“
* **§ 48a Abs 1**: „frühestens nach vier Jahren nach Antritt der letzten Bildungskarenz oder Bildungsteilzeit gewährt werden.“
* **§ 48a Abs 2**: „Die Dauer der Bildungskarenz beträgt mindestens zwei Monate und höchstens ein Jahr.“
* **§ 48a Abs 3**: „mindestens ein Viertel und darf höchstens die Hälfte betragen, wobei zehn Wochenstunden nicht unterschritten
  werden dürfen.“

## Geltungsbeginn

`gewaehrbar` gibt für einen Antritt vor dem 1. Jänner 2014 `none`.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (‚Oö. LVBG §48a‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Mindestens 13 Stunden 20 Minuten** (`bildungsteilzeit_mindestausmass`): Weil um mindestens ein Viertel herabgesetzt werden muss
  und zehn Stunden bleiben müssen, steht die Bildungsteilzeit erst ab einem Ausmaß von 13 Stunden 20 Minuten offen.
* **Wartezeit vor Abwägung** (`wartezeit_schlaegt_offen`): Vor sechs Monaten Dienst ist die Gewährung ausgeschlossen, auch solange
  die dienstlichen Interessen nicht abgewogen sind. Einen Anspruch kennt § 48a nicht: Die Gewährung liegt im Ermessen.

## Lesarten

* Die sechs Monate und die vier Jahre zählen bis zum Antritt.
* „Zehn Wochenstunden nicht unterschritten“ meint das herabgesetzte Ausmaß. Nach der anderen Lesart (die Herabsetzung selbst) wäre
  auch ein kleines Restausmaß zulässig, dafür keine Herabsetzung um weniger als zehn Stunden (etwa von 26 Stunden 40 Minuten auf
  20 Stunden); das Modell folgt ihr nicht.
* Die Dauer läuft vom Antritt bis zum letzten Tag: Der Tag danach liegt mindestens bzw. höchstens die genannte Zahl von Monaten nach
  dem Antritt (Monatsende: der letzte Tag des Zielmonats).

## Nicht modelliert

* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020 (keine Verfahrensfrist).
* Der Verbrauch in Teilen (ein weiterer Teil ergibt `none`), Abs 3 Satz 3 (keine Karenz und Freistellung während der
  Bildungsteilzeit), Abs 4 (Unwirksamkeit: `OoeLVBG.Familienfreistellung`; Abfertigung: `OoeLVBG.Abfertigung`; die übrige
  Gleichstellung).
* Der Bildungsinhalt ist keine Voraussetzung nach dem Wortlaut.
* Die Anwendbarkeit (§ 2) ist vorausgesetzt; Abs 8 wendet § 48a auch auf einige ausgenommene Gruppen sinngemäß an.
-/

-- Modultabelle: § 48a Abs 1 bis 3 Oö. LVBG (Bildungskarenz und Bildungsteilzeit: Wartezeit, Abstand, Dauer, Herabsetzung) | `bildungsteilzeit_mindestausmass`, `wartezeit_schlaegt_offen`

namespace AustrianLawLean.OoeLVBG.Bildungskarenz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Was beantragt wird. Stunden sind Wochenminuten. -/
inductive Art where
  | karenz
  | teilzeit (bisherMin neuMin : Nat)
  deriving DecidableEq, Repr

structure Ansuchen where
  art : Art
  dienstbeginn : Datum
  antritt : Datum
  /-- Letzter Tag der beantragten Zeit. -/
  letzterTag : Datum
  /-- Antritt der letzten früheren Bildungskarenz oder Bildungsteilzeit. -/
  letzterAntritt : Option Datum
  /-- Ein weiterer Teil einer schon gewährten Bildungskarenz oder -teilzeit. -/
  weitererTeil : Bool
  dienstlicheInteressenEntgegen : Wertung
  deriving Repr

inductive Grund where
  | wartezeit
  | abstand
  | dauer
  | herabsetzung
  | dienstlicheInteressen
  deriving DecidableEq, Repr

inductive Ergebnis where
  | ausgeschlossen (grund : Grund)
  | imErmessen
  | offen
  deriving DecidableEq, Repr

/-- § 48a Abs 3 Satz 2: ob die Herabsetzung von `bisher` auf `neu` Wochenminuten zulässig ist.
@key 10000420/p48a/abs3/satz2 -/
def herabsetzungZulaessig (bisher neu : Nat) : Bool :=
  decide (neu ≤ bisher ∧ bisher ≤ 4 * (bisher - neu) ∧ 2 * (bisher - neu) ≤ bisher ∧ 600 ≤ neu)

/-- Die Mindest- und Höchstdauer in Monaten (Abs 2 Satz 1, Abs 3 Satz 1). -/
def monatsGrenzen : Art → Nat × Nat
  | .karenz => (2, 12)
  | .teilzeit _ _ => (4, 24)

/-- § 48a Abs 2 und 3: ob die Dauer vom Antritt bis zum letzten Tag im Rahmen liegt.
@key 10000420/p48a/abs2/satz1
@key 10000420/p48a/abs3/satz1 -/
def dauerZulaessig (art : Art) (antritt letzterTag : Datum) : Bool :=
  Datum.le (antritt.plusMonate (monatsGrenzen art).1) letzterTag.folgetag &&
    Datum.le letzterTag.folgetag (antritt.plusMonate (monatsGrenzen art).2)

/-- § 48a Abs 1 bis 3: ob die Bildungskarenz oder -teilzeit gewährt werden kann. `none` für frühere Fassungen und weitere Teile.
@key 10000420/p48a/abs1
@nicht-modelliert 10000420/p48a/abs2/satz2: Verbrauch in Teilen; ein weiterer Teil ergibt `none`
@nicht-modelliert 10000420/p48a/abs3/satz3: keine weitere Freistellung während der Bildungsteilzeit, nicht ausgearbeitet
@nicht-modelliert 10000420/p48a/abs4: Folgen während und nach der Zeit; Satz 1 und 5 behandeln `OoeLVBG.Familienfreistellung` und
`OoeLVBG.Abfertigung`, die übrigen Sätze sind nicht ausgearbeitet -/
def gewaehrbar (a : Ansuchen) : Option Ergebnis :=
  let stichtag := a.antritt
  if Datum.lt stichtag ⟨2014, 1, 1⟩ || a.weitererTeil then none
  else some <|
    if Datum.lt a.antritt (a.dienstbeginn.plusMonate 6) then .ausgeschlossen .wartezeit
    else if (a.letzterAntritt.map fun l => Datum.lt a.antritt (l.plusJahre 4)).getD false then .ausgeschlossen .abstand
    else if !dauerZulaessig a.art a.antritt a.letzterTag then .ausgeschlossen .dauer
    else if (match a.art with | .karenz => false | .teilzeit b n => !herabsetzungZulaessig b n) then .ausgeschlossen .herabsetzung
    else match a.dienstlicheInteressenEntgegen with
      | .ja => .ausgeschlossen .dienstlicheInteressen
      | .offen => .offen
      | .nein => .imErmessen

/-- § 48a Abs 3: Eine zulässige Herabsetzung setzt mindestens 800 Wochenminuten (13 Stunden 20 Minuten) voraus. -/
theorem bildungsteilzeit_mindestausmass (bisher neu : Nat) (h : herabsetzungZulaessig bisher neu = true) : 800 ≤ bisher := by
  unfold herabsetzungZulaessig at h
  rw [decide_eq_true_eq] at h
  omega

/-- Anwendung: von 40 auf 20 Stunden. -/
example : 800 ≤ 2400 := bildungsteilzeit_mindestausmass 2400 1200 (by decide)

/-- § 48a Abs 1: Vor sechs Monaten Dienst ist die Gewährung ausgeschlossen, auch wenn die dienstlichen Interessen noch offen sind. -/
theorem wartezeit_schlaegt_offen (a : Ansuchen) (hf : Datum.lt a.antritt ⟨2014, 1, 1⟩ = false) (ht : a.weitererTeil = false)
    (hw : Datum.lt a.antritt (a.dienstbeginn.plusMonate 6) = true) :
    gewaehrbar a = some (.ausgeschlossen .wartezeit) := by
  unfold gewaehrbar
  simp [hf, ht, hw]

/-- Karenz vom 1. März 2027 bis 30. April 2027, im Dienst seit 1. September 2026. -/
def musterKarenz : Ansuchen :=
  { art := .karenz, dienstbeginn := ⟨2026, 9, 1⟩, antritt := ⟨2027, 3, 1⟩, letzterTag := ⟨2027, 4, 30⟩, letzterAntritt := none,
    weitererTeil := false, dienstlicheInteressenEntgegen := .nein }

/-- Wartezeit, Abstand und Dauer auf beiden Seiten der Grenze. -/
theorem ooelvbg_karenz_grenzen :
    gewaehrbar musterKarenz = some .imErmessen ∧
    gewaehrbar { musterKarenz with dienstbeginn := ⟨2026, 9, 2⟩ } = some (.ausgeschlossen .wartezeit) ∧
    gewaehrbar { musterKarenz with letzterAntritt := some ⟨2023, 3, 1⟩ } = some .imErmessen ∧
    gewaehrbar { musterKarenz with letzterAntritt := some ⟨2023, 3, 2⟩ } = some (.ausgeschlossen .abstand) ∧
    gewaehrbar { musterKarenz with letzterTag := ⟨2027, 4, 29⟩ } = some (.ausgeschlossen .dauer) ∧
    gewaehrbar { musterKarenz with letzterTag := ⟨2028, 2, 29⟩ } = some .imErmessen ∧
    gewaehrbar { musterKarenz with letzterTag := ⟨2028, 3, 1⟩ } = some (.ausgeschlossen .dauer) ∧
    gewaehrbar { musterKarenz with weitererTeil := true } = none ∧
    gewaehrbar { musterKarenz with antritt := ⟨2013, 12, 31⟩ } = none ∧
    gewaehrbar { musterKarenz with dienstlicheInteressenEntgegen := .ja } = some (.ausgeschlossen .dienstlicheInteressen) ∧
    gewaehrbar { musterKarenz with dienstlicheInteressenEntgegen := .offen } = some .offen := by
  decide +kernel

/-- Anwendung: Dienst seit 2. September 2026, Antritt am 1. März 2027, die Interessen noch offen. -/
example : gewaehrbar { musterKarenz with dienstbeginn := ⟨2026, 9, 2⟩, dienstlicheInteressenEntgegen := .offen } =
    some (.ausgeschlossen .wartezeit) :=
  wartezeit_schlaegt_offen _ (by decide) rfl (by decide +kernel)

/-- Bildungsteilzeit: Herabsetzung und Dauer auf beiden Seiten. -/
theorem teilzeit_grenzen :
    herabsetzungZulaessig 2400 1800 = true ∧ herabsetzungZulaessig 2400 1801 = false ∧
    herabsetzungZulaessig 2400 1200 = true ∧ herabsetzungZulaessig 2400 1199 = false ∧
    herabsetzungZulaessig 800 600 = true ∧ herabsetzungZulaessig 799 599 = false ∧
    gewaehrbar { musterKarenz with art := .teilzeit 2400 1200, letzterTag := ⟨2027, 6, 30⟩ } = some .imErmessen ∧
    gewaehrbar { musterKarenz with art := .teilzeit 2400 1200, letzterTag := ⟨2027, 6, 29⟩ } = some (.ausgeschlossen .dauer) ∧
    gewaehrbar { musterKarenz with art := .teilzeit 2400 1200, letzterTag := ⟨2029, 2, 28⟩ } = some .imErmessen ∧
    gewaehrbar { musterKarenz with art := .teilzeit 2400 1200, letzterTag := ⟨2029, 3, 1⟩ } = some (.ausgeschlossen .dauer) ∧
    gewaehrbar { musterKarenz with art := .teilzeit 2400 2000, letzterTag := ⟨2027, 6, 30⟩ } =
      some (.ausgeschlossen .herabsetzung) := by
  decide +kernel

end AustrianLawLean.OoeLVBG.Bildungskarenz
