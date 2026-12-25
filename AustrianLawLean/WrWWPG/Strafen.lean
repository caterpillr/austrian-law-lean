import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): alle Strafbestimmungen (§ 31)

Fassung: RIS, Landesrecht Wien, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `20000277`. Dokumentnummer
§ 31 `LWI40005184`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 31 Abs 1 WWPG:** „Eine Verwaltungsübertretung begeht und ist vom Magistrat mit einer Geldstrafe bis zu 20 000 Euro, im Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen, zu bestrafen, wer:“
* **§ 31 Abs 2 WWPG:** „Eine Verwaltungsübertretung begeht und ist vom Magistrat mit einer Geldstrafe bis zu 10 000 Euro, im Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu drei Wochen, zu bestrafen, wer:“
* **§ 31 Abs 3 WWPG:** „Eine Verwaltungsübertretung nach den vorstehenden Bestimmungen liegt nicht vor, wenn die Tat den Tatbestand einer in die Zuständigkeit der ordentliche Gerichte fallenden strafbaren Handlung bildet.“
* **§ 31 Abs 4 WWPG:** „Entgegen § 27 angenommene Vermögensvorteile sind für verfallen zu erklären. Ist ein Verfall nicht möglich, so ist über den Täter eine Verfallsersatzstrafe zu verhängen, deren Höhe dem Wert des gewährten Vermögensvorteiles entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Zahlen sind Höchstbeträge; eine Mindeststrafe nennt § 31 nicht.
(2) ‚Sechs Wochen‘ und ‚drei Wochen‘ sind hier in Tagen (42 und 21) angegeben.
(3) Abs 3: Ob die Tat ein gerichtlich strafbarer Tatbestand ist, ist eine Wertung.

## Geltungsbeginn

Das Dokument des § 31 führt das RIS ab dem 1. Jänner 2014; frühere Fassungen sind nicht geprüft. Die Funktion mit Datum
antwortet davor nicht (`none`). Die Verjährung nach § 31 VStG gilt neben dem Gesetz und ist hier nicht modelliert.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026): ‚Wiener Wohn- und Pflegeheimgesetz‘ und ‚WWPG‘, VwGH (Entscheidungstexte, drei Treffer) und
LVwG (ein Treffer, zum Apothekengesetz). Einschlägig:
VwGH 27. Juni 2017, Ra 2015/10/0118 (ECLI:AT:VWGH:2017:RA2015100118.L00), zu § 4 Abs 1, Abs 2 Z 1 und § 31 Abs 2 Z 5 WWPG,
tragend: Wird das Recht einer Bewohnerin auf fachgerechte Pflege im Einzelfall nicht beachtet, folgt daraus allein noch nicht,
dass der Heimträger seine Pflicht zur organisatorischen Vorsorge nach § 4 Abs 1 verletzt hat.
Darum ist für § 4 Abs 1 die Feststellung zur Vorsorge Eingabe (`abs1Tatbestand`).

## Befunde

* **Gerichtsdelikt verdrängt die Verwaltungsstrafe (`wwpg_subsidiaritaet`).**
* **Verfallsersatz in Höhe des Werts (`verfallsersatz_nur_ohne_verfall`):** Nur, wenn der Verfall nicht möglich ist.
* **Die höhere Stufe trifft die Aufsicht und die Untersagung (`stufe_eins_bei_aufsicht`).**

## Nicht modelliert

Die Widmung der Erlöse (§ 31 Abs 5), das Verwaltungsstrafverfahren und die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 31 Abs 1 bis 4 WWPG (Landesrecht Wien) | `wwpg_subsidiaritaet`, `stufe_eins_bei_aufsicht`, `verfallsersatz_nur_ohne_verfall`, `wwpg_einzelfall_genuegt_nicht`

namespace AustrianLawLean.WrWWPG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht)

/-- Die Tatbestände des § 31. -/
inductive Tat where
  /-- Abs 1 Z 1: die Aufsicht nach § 28 Abs 3 nicht ermöglicht. -/
  | aufsichtNichtErmoeglicht
  /-- Abs 1 Z 2: den ungehinderten Kontakt mit den Bewohnern verwehrt. -/
  | kontaktVerwehrt
  /-- Abs 1 Z 3: Mangel nicht in der Frist behoben. -/
  | mangelNichtBehoben
  /-- Abs 1 Z 4: Heim trotz rechtskräftiger Untersagung betrieben. -/
  | betriebTrotzUntersagung
  /-- Abs 1 Z 5: anzeigepflichtige Maßnahme trotz rechtskräftiger Untersagung. -/
  | massnahmeTrotzUntersagung
  /-- Abs 1 Z 6: Modell oder Projekt ohne Bewilligung oder trotz Zurücknahme. -/
  | modellOhneBewilligung
  /-- Abs 2 Z 1 bis 3: Betriebsbeschreibung, Heimordnung oder Personalkonzept nicht erstellt oder geändert. -/
  | unterlagenFehlen
  /-- Abs 2 Z 4: Anzeigepflicht verletzt. -/
  | anzeigepflicht
  /-- Abs 2 Z 5: sonstige Pflicht aus den dort genannten Bestimmungen verletzt. -/
  | sonstigePflicht
  /-- Abs 2 Z 6: Verschwiegenheitspflicht (§ 25 Abs 1) verletzt. -/
  | verschwiegenheit
  /-- Abs 2 Z 7: Vermögensvorteil entgegen § 27 angenommen. -/
  | vermoegensvorteil
  /-- Abs 2 Z 8: Verordnung nach § 30 zuwidergehandelt. -/
  | verordnung
deriving DecidableEq

/-- Gehört der Tatbestand zur höheren Stufe (Abs 1)? -/
def Tat.stufeEins : Tat → Bool
  | .aufsichtNichtErmoeglicht | .kontaktVerwehrt | .mangelNichtBehoben | .betriebTrotzUntersagung | .massnahmeTrotzUntersagung
  | .modellOhneBewilligung => true
  | _ => false

/-- Höchstbetrag der Geldstrafe in Euro. -/
def hoechstEuro (t : Tat) : Nat := if t.stufeEins then 20000 else 10000

/-- Höchste Ersatzfreiheitsstrafe in Tagen (Annahme 2). -/
def hoechstErsatzTage (t : Tat) : Nat := if t.stufeEins then 42 else 21

/-- **Aufsicht und Kontakt stehen in der höheren Stufe, Verschwiegenheit und Vermögensannahme in der niedrigeren.** -/
theorem stufe_eins_bei_aufsicht :
    hoechstEuro .aufsichtNichtErmoeglicht = 20000 ∧ hoechstEuro .kontaktVerwehrt = 20000 ∧ hoechstEuro .anzeigepflicht = 10000 ∧
      hoechstEuro .verschwiegenheit = 10000 ∧ hoechstEuro .vermoegensvorteil = 10000 ∧
      hoechstErsatzTage .mangelNichtBehoben = 42 ∧ hoechstErsatzTage .verordnung = 21 := by decide

/-- **Die zweite Stufe ist immer die Hälfte** der ersten, bei der Geldstrafe und bei der Ersatzfreiheitsstrafe. -/
theorem zweite_stufe_halb (s t : Tat) (hs : s.stufeEins = true) (ht : t.stufeEins = false) :
    2 * hoechstEuro t = hoechstEuro s ∧ 2 * hoechstErsatzTage t = hoechstErsatzTage s := by
  simp [hoechstEuro, hoechstErsatzTage, hs, ht]

example : Tat.stufeEins .modellOhneBewilligung = true ∧ Tat.stufeEins .unterlagenFehlen = false ∧
    Tat.stufeEins .massnahmeTrotzUntersagung = true ∧ Tat.stufeEins .betriebTrotzUntersagung = true ∧
    Tat.stufeEins .sonstigePflicht = false := by decide

/-- Was zur Pflicht nach § 4 Abs 1 festgestellt ist. -/
inductive Feststellung4 where
  /-- Nur die Verletzung eines Rechts im Einzelfall. -/
  | nurEinzelfall
  /-- Der Heimträger hat die organisatorische Vorsorge unterlassen. -/
  | vorsorgeUnterlassen
  /-- Die organisatorische Vorsorge war getroffen. -/
  | vorsorgeGetroffen
deriving DecidableEq

/-- § 31 Abs 2 Z 5 mit § 4 Abs 1 (VwGH Ra 2015/10/0118): Ist der Tatbestand erfüllt? Die Verletzung im Einzelfall allein genügt
    nicht: Dann ist offen, ob die Vorsorge fehlte. -/
def abs1Tatbestand : Feststellung4 → Wertung
  | .nurEinzelfall => .offen
  | .vorsorgeUnterlassen => .ja
  | .vorsorgeGetroffen => .nein

/-- **Einzelfall allein keine Übertretung:** Die Verletzung eines Bewohnerrechts im Einzelfall macht den Heimträger nicht zum
    Täter nach § 4 Abs 1. -/
theorem wwpg_einzelfall_genuegt_nicht (g : Wertung) : abs1Tatbestand .nurEinzelfall ≠ .ja ∧
    und (abs1Tatbestand .vorsorgeGetroffen) (nicht g) = .nein := by
  cases g <;> decide

/-- Beispiel: Anwendung ohne gerichtliche Strafbarkeit. -/
example : und (abs1Tatbestand .vorsorgeGetroffen) (nicht .nein) = .nein := (wwpg_einzelfall_genuegt_nicht .nein).2

example : abs1Tatbestand .nurEinzelfall = .offen ∧ abs1Tatbestand .vorsorgeUnterlassen = .ja ∧
    abs1Tatbestand .vorsorgeGetroffen = .nein := by decide

/-- § 31 Abs 3: Eine Verwaltungsübertretung liegt nicht vor, wenn die Tat eine gerichtlich strafbare Handlung bildet
    (`gerichtlichStrafbar`, Annahme 3). `tatbestandErfuellt`: eine der Ziffern des Abs 1 oder 2 ist verwirklicht. -/
def verwaltungsuebertretung (tatbestandErfuellt gerichtlichStrafbar : Wertung) : Wertung :=
  und tatbestandErfuellt (nicht gerichtlichStrafbar)

/-- **Gerichtsdelikt verdrängt:** Ist die Tat gerichtlich strafbar, liegt nach § 31 keine Verwaltungsübertretung vor, gleich was
    sonst festgestellt ist. -/
theorem wwpg_subsidiaritaet (t : Wertung) : verwaltungsuebertretung t .ja = .nein := by cases t <;> rfl

example : verwaltungsuebertretung .ja .nein = .ja ∧ verwaltungsuebertretung .ja .offen = .offen ∧
    verwaltungsuebertretung .nein .offen = .nein := by decide

/-- Ab diesem Tag ist das Dokument des § 31 WWPG geprüft. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- Der Strafrahmen (Geldstrafe in Euro) am `tat`-Tag, sonst `none`. -/
def hoechstEuroAm (tat : Datum) (t : Tat) : Option Nat :=
  if Datum.lt tat giltAb then none else some (hoechstEuro t)

example : hoechstEuroAm ⟨2013, 12, 31⟩ .anzeigepflicht = none ∧ hoechstEuroAm ⟨2014, 1, 1⟩ .anzeigepflicht = some 10000 := by
  decide +kernel

/-- § 31 Abs 4: Verfallsersatzstrafe in Cent. Sie wird nur verhängt, wenn der Verfall nicht möglich ist, und entspricht dem Wert
    des Vorteils. -/
def verfallsersatz (verfallMoeglich : Bool) (wertCent : Nat) : Nat := if verfallMoeglich then 0 else wertCent

/-- **Nur ohne Verfall, dann der ganze Wert.** -/
theorem verfallsersatz_nur_ohne_verfall (w : Nat) : verfallsersatz true w = 0 ∧ verfallsersatz false w = w := ⟨rfl, rfl⟩

example : verfallsersatz false 25000 = 25000 := by decide

end AustrianLawLean.WrWWPG.Strafen
