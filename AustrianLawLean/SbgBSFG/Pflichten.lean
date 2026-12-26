import AustrianLawLean.SbgBSFG.Befugnis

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
* **Eine der beiden Mängel genügt zum Ablehnen (`ablehnung_grenze`):** mangelhafte Ausrüstung oder offensichtliches Nichtgewachsensein.
* **§ 12 Abs 2 verweist auf sich selbst.** Er nennt die „Verpflichtung nach Abs 2“, obwohl Abs 1 die Pflicht zur Teilnahme begründet.
  Die Fassung vom 1. Mai 2011 hat denselben Wortlaut. **Lesart:** gemeint ist Abs 1; das Modell liest ihn so.

## Nicht modelliert

* § 7 Abs 1 Z 1 (Pflicht, die Sicherheit nicht zu gefährden) und Abs 1 Z 3 (Erste-Hilfe-Material) sind Pflichten, deren Verletzung
  nur festgestellt wird (`Verstoss`); Abs 2 Satz 1 und 3 (Ausrüstung prüfen, Höchstzahl der Gäste nach Leistungsfähigkeit und
  Schwierigkeit) und Abs 3 (Aufklärung über Gefahren) sind Wertungen des Einzelfalls ohne Rechenregel.
* § 7 Abs 4 Satz 3 (bestmögliche Sicherung des Zurückbleibenden): Wertung.
* Die zivilrechtliche Haftung des Führers und die gerichtliche Strafbarkeit.
* Fortbildungsintervall: ob ‚alle zwei Jahre‘ Kalenderjahre oder zwei Jahre seit der letzten Teilnahme meint, sagt § 12 Abs 1 nicht;
  die Teilnahme im Intervall ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 und 12 Salzburger Bergsportführergesetz | `hilfe_grenze`, `ablehnung_grenze`, `alleinlassen_nur_zur_hilfe`, `fortbildung_ausgaenge`

namespace AustrianLawLean.SbgBSFG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgBSFG.Befugnis (ab inkraft Tatbestand Strafrahmen strafrahmen)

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
def hilfeGeschuldet (tag : Datum) (g : Helfergefahr) : Option Bool :=
  ab tag (match g with | .keine | .leicht => true | .schwer | .tod => false)

/-- Beide Seiten der Grenze und der Geltungsbeginn. -/
theorem hilfe_grenze :
    hilfeGeschuldet ⟨2026, 1, 1⟩ .keine = some true ∧ hilfeGeschuldet ⟨2026, 1, 1⟩ .leicht = some true ∧
    hilfeGeschuldet ⟨2026, 1, 1⟩ .schwer = some false ∧ hilfeGeschuldet ⟨2026, 1, 1⟩ .tod = some false ∧
    hilfeGeschuldet ⟨2011, 3, 31⟩ .keine = none := by decide

/-- § 7 Abs 2 Satz 2: Muss der Führer die Führung ablehnen?
@key p7/abs2/satz2 -/
def ablehnenPflicht (tag : Datum) (mangelhaftAusgeruestet offensichtlichNichtGewachsen : Bool) : Option Bool :=
  ab tag (mangelhaftAusgeruestet || offensichtlichNichtGewachsen)

/-- Jeder der beiden Gründe allein genügt; ohne sie nicht. -/
theorem ablehnung_grenze :
    ablehnenPflicht ⟨2026, 1, 1⟩ false false = some false ∧ ablehnenPflicht ⟨2026, 1, 1⟩ true false = some true ∧
    ablehnenPflicht ⟨2026, 1, 1⟩ false true = some true := by decide

/-- § 7 Abs 4 Satz 1: Muss die Unternehmung abgebrochen werden? Es genügt, dass die Sicherheit eines Gastes gefährdet *erscheint*.
@key p7/abs4/satz1 -/
def abbruchPflicht (tag : Datum) (sicherheitErscheintGefaehrdet : Bool) : Option Bool :=
  ab tag sicherheitErscheintGefaehrdet

/-- Beide Seiten. -/
theorem abbruch_grenze :
    abbruchPflicht ⟨2026, 1, 1⟩ true = some true ∧ abbruchPflicht ⟨2026, 1, 1⟩ false = some false := by decide

/-- Ob ein Gast allein gelassen werden darf. -/
inductive Alleinlassen where
  | zulaessig
  | unzulaessig
  /-- außerhalb des alpinen Geländes sagt § 7 Abs 4 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 2: Im alpinen Gelände nur, wenn es unbedingt erforderlich ist, um Hilfe herbeizuholen.
@key p7/abs4/satz2 -/
def alleinLassen (tag : Datum) (alpinesGelaende unbedingtErforderlich zumHilfeHolen : Bool) : Option Alleinlassen :=
  ab tag (if !alpinesGelaende then .nichtGeregelt
    else if unbedingtErforderlich && zumHilfeHolen then .zulaessig else .unzulaessig)

/-- Im alpinen Gelände nur zur Hilfe und nur, wenn unbedingt erforderlich. -/
theorem alleinlassen_nur_zur_hilfe :
    alleinLassen ⟨2026, 1, 1⟩ true true true = some .zulaessig ∧
    alleinLassen ⟨2026, 1, 1⟩ true false true = some .unzulaessig ∧
    alleinLassen ⟨2026, 1, 1⟩ true true false = some .unzulaessig ∧
    alleinLassen ⟨2026, 1, 1⟩ false false false = some .nichtGeregelt := by decide

/-! ## Verstöße und Strafe (§ 30 Abs 1 Z 4) -/

/-- Ein Verstoß gegen ein Gebot des § 7, den der Aufrufer festgestellt hat. -/
inductive Verstoss where
  | sicherheitGefaehrdet
  | hilfeUnterlassen
  | ersteHilfeMaterialFehlt
  | ausruestungNichtGeprueft
  | fuehrungNichtAbgelehnt
  | gefahrenNichtErklaert
  | nichtAbgebrochen
  | gastAlleinGelassen
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Z 4: Wer als Bergsportführer den Geboten und Verboten nicht nachkommt, begeht eine Verwaltungsübertretung mit dem
Rahmen des § 30 Abs 2 (`Befugnis.strafrahmen`); gerichtlich strafbare Taten sind ausgenommen.
@key p7/abs1
@key p7/abs2
@key p7/abs3
@key p7/abs4 -/
def pflichtverstossStrafrahmen (tattag : Datum) (_v : Verstoss) (gerichtlich : Bool) : Option Strafrahmen :=
  strafrahmen tattag .pflichtverletzung gerichtlich

/-- Ein festgestellter Verstoß hat den Rahmen bis 5 000 Euro und bis zu einer Woche Ersatzfreiheitsstrafe; ist die Tat
gerichtlich strafbar, gibt es keinen. -/
theorem pflichtverstoss_rahmen (v : Verstoss) :
    pflichtverstossStrafrahmen ⟨2026, 1, 1⟩ v false = some ⟨500000, 7⟩ ∧
    pflichtverstossStrafrahmen ⟨2026, 1, 1⟩ v true = none := by
  cases v <;> decide

example : pflichtverstossStrafrahmen ⟨2026, 1, 1⟩ .hilfeUnterlassen false = some ⟨500000, 7⟩ :=
  (pflichtverstoss_rahmen .hilfeUnterlassen).1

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

/-- § 12 Abs 1 bis 3: Die Pflicht ist durch die Veranstaltung des Verbands oder durch eine gleichwertige andere erfüllt; bei triftigem
Grund verschiebt sie sich auf die nächste Veranstaltung.
@key p12/abs1
@key p12/abs2
@key p12/abs3 -/
def fortbildung (tag : Datum) (i : Intervall) : Option Fortbildung :=
  ab tag <|
    if i.verbandsveranstaltung then .erfuellt
    else
      match i.andereVeranstaltung, i.gleichwertig with
      | true, .ja => .erfuellt
      | true, .offen => .offen
      | _, _ =>
        match i.triftigerGrund with
        | .ja => .naechsteTeilnehmen
        | .nein => .versaeumt
        | .offen => .offen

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
