import AustrianLawLean.SbgBSFG.Befugnis
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Salzburger Bergsportführergesetz: allgemeine Pflichten und Fortbildung (§§ 7 und 12)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000715`, Fassung vom 26. Dezember 2026 (Abruf). § 7 (`LSB40012266`),
§ 12 (`LSB40012271`).

## Geltungsbeginn

Das Gesetz trat am 1. April 2011 in Kraft (§ 32 Abs 1); jede Funktion antwortet davor mit `none`. Die §§ 7 und 12 lauten in der
Fassung vom 1. Mai 2011 (verglichen am 26. Dezember 2026) gleich.

## Wortlaut

* **§ 7 Abs 1 Z 2:** „den Gästen die erforderliche Hilfe zu leisten, es sei denn, dass die Hilfeleistung nur unter Todesgefahr oder der
  Gefahr einer schweren Körperverletzung oder schweren Gesundheitsschädigung möglich wäre, und“
* **§ 7 Abs 2 Satz 2:** „Sie haben die Führung von Personen abzulehnen, die mangelhaft ausgerüstet oder den Schwierigkeiten der
  geplanten Unternehmung offensichtlich nicht gewachsen sind.“
* **§ 7 Abs 4:** „Bergsportführer haben Unternehmungen abzubrechen, wenn Umstände eintreten, bei denen die körperliche Sicherheit
  eines Gastes gefährdet erscheint. Sie dürfen einen Gast im alpinen Gelände nur dann allein lassen, wenn dies unbedingt erforderlich
  ist, um Hilfe herbeizuholen.“
* **§ 12 Abs 2:** „Kann ein Bergsportführer aus gesundheitlichen, beruflichen oder sonstigen triftigen Gründen jene
  Fortbildungsveranstaltung nicht besuchen, an der er zur Erfüllung seiner Verpflichtung nach Abs 2 teilnehmen müsste, hat er an der
  nächsten Fortbildungsveranstaltung teilzunehmen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. 12. 2026 (siehe `SbgBSFG.Umfang`): keine Entscheidung zum Salzburger Gesetz. Kein Rechtssatz in diesem Modul.

## Befunde

* **Die Hilfepflicht endet bei der Gefahr für den Führer (`hilfe_grenze`):** Todesgefahr, schwere Körperverletzung oder schwere
  Gesundheitsschädigung heben sie auf, eine leichte Verletzungsgefahr nicht.
* **Einer der beiden Mängel genügt zum Ablehnen (`ablehnung_grenze`):** mangelhafte Ausrüstung oder offensichtliches Nichtgewachsensein.
* **§ 12 Abs 2 verweist auf sich selbst.** Er nennt die „Verpflichtung nach Abs 2“, obwohl Abs 1 die Pflicht zur Teilnahme begründet.
  Die Fassung vom 1. Mai 2011 hat denselben Wortlaut. **Lesart:** gemeint ist Abs 1; das Modell liest ihn so.

## Nicht modelliert

* @nicht-modelliert p7/abs1/satz1: Einleitungssatz der Pflichten; die Ziffern sind einzeln geführt.
* @nicht-modelliert p7/abs1/z1: Pflicht, die Sicherheit der Gäste nicht zu gefährden; ihre Verletzung ist eine Wertung des Einzelfalls.
* @nicht-modelliert p7/abs1/z3: Erste-Hilfe-Material mitzuführen; Tatsache ohne Rechenregel.
* @nicht-modelliert p7/abs2/satz1: Ausrüstung der Gäste prüfen; Wertung.
* @nicht-modelliert p7/abs2/satz3: Höchstzahl der Gäste nach Leistungsfähigkeit und Schwierigkeit; Wertung.
* @nicht-modelliert p7/abs3: Aufklärung über Gefahren und Risiken; Wertung.
* @nicht-modelliert p7/abs4/satz1: Abbruch, wenn die Sicherheit gefährdet erscheint; die Bedingung ist selbst die Wertung.
* Ein Verstoß gegen § 7 ist nach § 30 Abs 1 Z 4 eine Verwaltungsübertretung; den Rahmen gibt `SbgBSFG.Befugnis.strafrahmen`.
* @nicht-modelliert p7/abs4/satz3: § 7 Abs 4 Satz 3 (bestmögliche Sicherung des Zurückbleibenden): Wertung.
* Die zivilrechtliche Haftung des Führers und die gerichtliche Strafbarkeit.
* Fortbildungsintervall: ob ‚alle zwei Jahre‘ Kalenderjahre oder zwei Jahre seit der letzten Teilnahme meint, sagt § 12 Abs 1 nicht;
  die Teilnahme im Intervall ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 und 12 Salzburger Bergsportführergesetz | `hilfe_grenze`, `ablehnung_grenze`, `alleinlassen_nur_zur_hilfe`, `fortbildung_ausgaenge`

namespace AustrianLawLean.SbgBSFG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgBSFG.Befugnis (ab inkraft)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Allgemeine Pflichten (§ 7) -/

/-- Welche Gefahr die Hilfeleistung für den Führer selbst brächte. -/
inductive Helfergefahr where
  /-- keine. -/
  | keine
  /-- leichte Körperverletzung oder leichte Gesundheitsschädigung. -/
  | leicht
  /-- schwere Körperverletzung oder schwere Gesundheitsschädigung. -/
  | schwer
  /-- Todesgefahr. -/
  | tod
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 2: Ist die erforderliche Hilfe zu leisten? Nur eine Hilfeleistung, die allein unter Todesgefahr oder der Gefahr
schwerer Verletzung möglich wäre, ist ausgenommen.
@key p7/abs1/z2 -/
def hilfeGeschuldet (stichtag : Datum) (g : Helfergefahr) : Option Bool :=
  ab stichtag (match g with | .keine | .leicht => true | .schwer | .tod => false)

/-- Beide Seiten der Grenze und der Geltungsbeginn. -/
theorem hilfe_grenze :
    hilfeGeschuldet ⟨2026, 1, 1⟩ .keine = some true ∧ hilfeGeschuldet ⟨2026, 1, 1⟩ .leicht = some true ∧
    hilfeGeschuldet ⟨2026, 1, 1⟩ .schwer = some false ∧ hilfeGeschuldet ⟨2026, 1, 1⟩ .tod = some false ∧
    hilfeGeschuldet ⟨2011, 3, 31⟩ .keine = none := by decide

/-- § 7 Abs 2 Satz 2: Muss der Führer die Führung ablehnen?
@key p7/abs2/satz2 -/
def ablehnenPflicht (stichtag : Datum) (mangelhaftAusgeruestet offensichtlichNichtGewachsen : Bool) : Option Bool :=
  ab stichtag (mangelhaftAusgeruestet || offensichtlichNichtGewachsen)

/-- Jeder der beiden Gründe allein genügt; ohne sie nicht. -/
theorem ablehnung_grenze :
    ablehnenPflicht ⟨2026, 1, 1⟩ false false = some false ∧ ablehnenPflicht ⟨2026, 1, 1⟩ true false = some true ∧
    ablehnenPflicht ⟨2026, 1, 1⟩ false true = some true := by decide

/-- Ob ein Gast nach § 7 Abs 4 Satz 2 allein gelassen werden darf. -/
inductive Alleinlassen where
  /-- Die Bedingung des Satzes 2 ist erfüllt. Sie ist notwendig („nur dann“); Satz 3 verlangt zusätzlich, für die Sicherheit des
  Zurückbleibenden bestmöglich zu sorgen. -/
  | zulaessigNachSatz2
  | unzulaessig
  /-- außerhalb des alpinen Geländes sagt § 7 Abs 4 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 2: Im alpinen Gelände nur, wenn es unbedingt erforderlich ist, um Hilfe herbeizuholen. Ob die Sorge für den
Zurückbleibenden nach Satz 3 erfüllt ist, prüft die Funktion nicht.
@key p7/abs4/satz2 -/
def alleinLassen (stichtag : Datum) (alpinesGelaende unbedingtErforderlich zumHilfeHolen : Bool) : Option Alleinlassen :=
  ab stichtag (if !alpinesGelaende then .nichtGeregelt
    else if unbedingtErforderlich && zumHilfeHolen then .zulaessigNachSatz2 else .unzulaessig)

/-- Im alpinen Gelände nur zur Hilfe und nur, wenn unbedingt erforderlich. -/
theorem alleinlassen_nur_zur_hilfe :
    alleinLassen ⟨2026, 1, 1⟩ true true true = some .zulaessigNachSatz2 ∧
    alleinLassen ⟨2026, 1, 1⟩ true false true = some .unzulaessig ∧
    alleinLassen ⟨2026, 1, 1⟩ true true false = some .unzulaessig ∧
    alleinLassen ⟨2026, 1, 1⟩ false false false = some .nichtGeregelt := by decide

/-! ## Fortbildung (§ 12) -/

/-- Lage in einem Fortbildungsintervall von zwei Jahren. -/
structure Intervall where
  /-- § 12 Abs 1: Teilnahme an einer Veranstaltung des Salzburger Bergsportführerverbands. -/
  verbandsveranstaltung : Bool
  /-- § 12 Abs 3: Teilnahme an einer anderen Veranstaltung im vorgeschriebenen Intervall. -/
  andereVeranstaltung : Bool
  /-- § 12 Abs 3: Gleichwertigkeit der anderen Veranstaltung. -/
  gleichwertig : Wertung.Wertung
  /-- § 12 Abs 2: triftiger Grund (gesundheitlich, beruflich oder sonst). -/
  triftigerGrund : Wertung.Wertung
  deriving DecidableEq

/-- Ergebnis für ein Intervall. -/
inductive Fortbildung where
  /-- Pflicht erfüllt. -/
  | erfuellt
  /-- an der nächsten Fortbildungsveranstaltung teilzunehmen (§ 12 Abs 2). -/
  | naechsteTeilnehmen
  /-- versäumt. -/
  | versaeumt
  /-- offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Das Ergebnis eines Intervalls ohne den Geltungsbeginn. -/
def fortbildungErgebnis (verband andere : Bool) (gleichwertig grund : Wertung.Wertung) : Fortbildung :=
  if verband then .erfuellt
  else
    match andere, gleichwertig with
    | true, .ja => .erfuellt
    | true, .offen => .offen
    | _, _ =>
      match grund with
      | .ja => .naechsteTeilnehmen
      | .nein => .versaeumt
      | .offen => .offen

/-- Flacher Ergebnistyp: nur `offen` wird verfeinert. -/
instance : Verfeinerbar Fortbildung := Verfeinerbar.flach Fortbildung.offen

/-- **Satz (Monotonie):** Verfeinert man Gleichwertigkeit und triftigen Grund, bleibt `offen` oder das Ergebnis ändert sich nicht. -/
theorem fortbildung_monoton (verband andere : Bool) :
    Monoton (fun t : Wertung.Wertung × Wertung.Wertung => fortbildungErgebnis verband andere t.1 t.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  change a = .offen ∨ a = a' at ha
  change b = .offen ∨ b = b' at hb
  show _ = Fortbildung.offen ∨ _ = _
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> subst ha <;> subst hb <;> cases verband <;> cases andere <;>
    (try cases a) <;> (try cases a') <;> (try cases b) <;> (try cases b') <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- § 12 Abs 1 bis 3: Die Pflicht ist durch die Veranstaltung des Verbands oder durch eine gleichwertige andere erfüllt; bei triftigem
Grund verschiebt sie sich auf die nächste Veranstaltung.
@key p12/abs1
@key p12/abs2
@key p12/abs3 -/
def fortbildung (stichtag : Datum) (i : Intervall) : Option Fortbildung :=
  ab stichtag (fortbildungErgebnis i.verbandsveranstaltung i.andereVeranstaltung i.gleichwertig i.triftigerGrund)

/-- Ein Intervall ohne jede Teilnahme und ohne Grund. -/
def beispielIntervall : Intervall :=
  { verbandsveranstaltung := false, andereVeranstaltung := false, gleichwertig := .nein, triftigerGrund := .nein }

/-- Jeder Ausgang einmal; eine nicht gleichwertige andere Veranstaltung zählt nicht. -/
theorem fortbildung_ausgaenge :
    fortbildung ⟨2026, 1, 1⟩ beispielIntervall = some .versaeumt ∧
    fortbildung ⟨2026, 1, 1⟩ { beispielIntervall with verbandsveranstaltung := true } = some .erfuellt ∧
    fortbildung ⟨2026, 1, 1⟩ { beispielIntervall with andereVeranstaltung := true, gleichwertig := .ja } = some .erfuellt ∧
    fortbildung ⟨2026, 1, 1⟩ { beispielIntervall with andereVeranstaltung := true } = some .versaeumt ∧
    fortbildung ⟨2026, 1, 1⟩ { beispielIntervall with andereVeranstaltung := true, gleichwertig := .offen } = some .offen ∧
    fortbildung ⟨2026, 1, 1⟩ { beispielIntervall with triftigerGrund := .ja } = some .naechsteTeilnehmen ∧
    fortbildung ⟨2026, 1, 1⟩ { beispielIntervall with triftigerGrund := .offen } = some .offen ∧
    fortbildung ⟨2011, 3, 31⟩ beispielIntervall = none := by decide

end AustrianLawLean.SbgBSFG.Pflichten
