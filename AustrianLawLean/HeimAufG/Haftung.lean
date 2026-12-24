import AustrianLawLean.AHG.Haftung
import AustrianLawLean.HeimAufG.Geltung

/-!
# Haftung und Rückersatz (§ 24 HeimAufG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer `20003231`): § 24 (`NOR40192841`), BGBl. I Nr. 59/2017, im RIS seit 26. April 2017. Vorfassung `NOR40050338` (2005 bis 25. April 2017): wortgleich ohne Abs 2 Satz 2.

Zitate:
* **§ 24 Abs 1 HeimAufG:** „Der Bund haftet nach Maßgabe des Amtshaftungsgesetzes, BGBl. Nr. 20/1949, für den Schaden am Vermögen oder an der Person, den ein Bediensteter oder Beauftragter einer Einrichtung in Vollziehung dieses Bundesgesetzes durch ein rechtswidriges Verhalten wem immer schuldhaft zugefügt hat. Der Bedienstete oder Beauftragte haftet dem Geschädigten nicht.“
* **§ 24 Abs 2 HeimAufG:** „Der Träger der Einrichtung haftet dem Bund für die nach Abs. 1 erbrachten Leistungen, sofern der Schaden vorsätzlich oder grob fahrlässig verursacht worden ist. Dies gilt insbesondere auch, wenn der Schaden auf ein Organisationsverschulden zurückzuführen ist.“
* **§ 24 Abs 3 HeimAufG:** „Der Träger der Einrichtung kann vom Bediensteten oder Beauftragten für die nach Abs. 2 erbrachten Leistungen Rückersatz begehren, sofern dieser den Schaden vorsätzlich oder grob fahrlässig verursacht hat. Auf diesen Anspruch und seine Geltendmachung sind die Bestimmungen des Amtshaftungsgesetzes über den Rückersatz anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `HeimAufG §24` (Justiz): 0 Treffer. Volltextsuche der Entscheidungen (Justiz) nach den Wortfolgen § 24 HeimAufG, HeimAufG UND Amtshaftung, Amtshaftung UND Freiheitsbeschränkung UND Heim, Heimaufenthaltsgesetz UND Haftung UND Sturz: je 0 Treffer. Damit ist keine Entscheidung zur Abgrenzung zwischen der Vollziehung dieses Bundesgesetzes und der gewöhnlichen Pflegehaftung (etwa ein Sturz) gefunden; VwGH und VfGH: je 0 Rechtssätze zum HeimAufG, die Volltextsuche dort nur nach dem Kürzel. 7 Ob 20/15i erwähnt beiläufig, dass der Bund für Maßnahmen nach dem HeimAufG gemäß § 24 Abs 1 nach dem Amtshaftungsgesetz einzustehen hat.

## Befunde

* **Der Bund haftet, die Bedienstete oder der Bedienstete nicht (`heimaufg_haftung_bedienstete_nie`).** Voraussetzung ist ‚in Vollziehung dieses Bundesgesetzes‘; ob eine Pflegehandlung darunter fällt, ist offen.
* **Der Rückersatz gegen Bedienstete ist auf Vorsatz und grobe Fahrlässigkeit beschränkt (`heimaufg_rueckersatz_nur_grob`).**

**Annahmen und Lesarten:** ‚nach Maßgabe des Amtshaftungsgesetzes‘ rechnet `AHG.Haftung.pruefe` (mit § 2 Abs 2 AHG: Rechtsmittel). Ob ein leichtes Organisationsverschulden allein den Bund zum Rückgriff auf den Träger berechtigt, ist offen (der Satz „Dies gilt insbesondere auch“ kann Fälle des Vorsatzes oder der groben Fahrlässigkeit beispielhaft nennen oder einen eigenen Haftungsgrund). Vor dem 26. April 2017 gab es den Satz nicht; für frühere Schäden zählt nur Vorsatz oder grobe Fahrlässigkeit. Der Schaden ist der Tag, an dem er zugefügt wurde.

## Nicht modelliert

Die Verjährung der Ansprüche (§ 6 AHG, `AHG.Haftung`) und die Zuständigkeit des Gerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 HeimAufG (Amtshaftung des Bundes, Rückersatz gegen Träger und Bedienstete) | `heimaufg_haftung_bedienstete_nie`, `heimaufg_rueckersatz_nur_grob`

namespace AustrianLawLean.HeimAufG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.HeimAufG.Geltung (inkrafttreten paragraf24Neu)

/-! ## Haftung des Bundes (§ 24 Abs 1) -/

/-- Ergebnis zur Haftung nach Abs 1. -/
inductive Bundeshaftung where
  /-- Nach dem AHG zu prüfen, mit diesem Ergebnis. -/
  | nachAhg (e : AHG.Haftung.Ergebnis)
  /-- Nicht in Vollziehung dieses Bundesgesetzes: § 24 erfasst den Schaden nicht. -/
  | nichtNachParagraf24
  /-- Die Abgrenzung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 Satz 1:** Haftet der Bund? `inVollziehung`: in Vollziehung des HeimAufG (Abgrenzung zur gewöhnlichen Pflege: Wertung). Die Voraussetzungen „rechtswidrig“, Verschulden und Schaden prüft `AHG.Haftung.pruefe`; `vollziehung` des Sachverhalts muss dabei die Vollziehung nach diesem Gesetz bedeuten und wird durch `inVollziehung` ersetzt. Vor dem 1. Juli 2005 `none`.
    * @key 20003231/p24/abs1/satz1 -/
def bundeshaftung (tag : Datum) (inVollziehung : Wertung) (s : AHG.Haftung.Sachverhalt) : Option Bundeshaftung :=
  if tag.lt inkrafttreten then none else
  some (match inVollziehung with
    | .ja => .nachAhg (AHG.Haftung.pruefe { s with vollziehung := true })
    | .nein => .nichtNachParagraf24
    | .offen => .offen)

/-- Ergebnis zur Haftung der Bediensteten gegenüber der geschädigten Person. -/
inductive Organhaftung where
  /-- Keine Haftung dem Geschädigten gegenüber. -/
  | keine
  /-- § 24 Abs 1 Satz 2 sagt dazu nichts. -/
  | nichtGeregelt
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 Satz 2:** Haftet die oder der Bedienstete oder Beauftragte der geschädigten Person? Bei Handeln in Vollziehung nicht.
    * @key 20003231/p24/abs1/satz2 -/
def bediensteteHaftung (inVollziehung : Wertung) : Organhaftung :=
  match inVollziehung with
  | .ja => .keine
  | .nein => .nichtGeregelt
  | .offen => .offen

/-! ## Rückgriff (§ 24 Abs 2 und 3) -/

/-- Ergebnis des Rückgriffs. -/
inductive Rueckgriff where
  /-- Ersatz in Cent, höchstens die erbrachten Leistungen. -/
  | ersatz (cent : Nat)
  /-- Die Voraussetzungen liegen nicht vor. -/
  | keiner
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 24 Abs 2:** Haftet der Träger dem Bund für die erbrachten Leistungen (in Cent)? Bei Vorsatz oder grober Fahrlässigkeit ja; seit dem 26. April 2017 auch bei einem Organisationsverschulden, wobei offen ist, ob leichtes genügt. Vor dem 1. Juli 2005 `none`.
    * @key 20003231/p24/abs2/satz1
    * @key 20003231/p24/abs2/satz2 -/
def traegerHaftung (schadenTag : Datum) (verschulden : Verschuldensgrad) (organisationsverschulden : Bool) (leistungenCent : Nat) : Option Rueckgriff :=
  if schadenTag.lt inkrafttreten then none else
  some (if verschulden.mindestensGrob then .ersatz leistungenCent
    else if organisationsverschulden && !schadenTag.lt paragraf24Neu then .offen
    else .keiner)

/-- **§ 24 Abs 3 Satz 1:** Kann der Träger vom Bediensteten oder Beauftragten Rückersatz begehren? Nur bei Vorsatz oder grober Fahrlässigkeit dieser Person, höchstens für die nach Abs 2 erbrachten Leistungen.
    * @key 20003231/p24/abs3/satz1 -/
def rueckersatz (verschuldenBediensteter : Verschuldensgrad) (leistungenNachAbs2Cent : Nat) : Rueckgriff :=
  if AHG.Haftung.regress verschuldenBediensteter then .ersatz leistungenNachAbs2Cent else .keiner

/-- **§ 24 Abs 3 Satz 2:** Die Regeln des AHG zum Rückersatz: Bei grober Fahrlässigkeit kann das Gericht mäßigen.
    * @key 20003231/p24/abs3/satz2 -/
def maessigungImRueckersatz (verschuldenBediensteter : Verschuldensgrad) : Bool := AHG.Haftung.maessigungMoeglich verschuldenBediensteter

/-! ## Sätze und Beispiele -/

/-- Handelt die Person in Vollziehung dieses Gesetzes, haftet sie der geschädigten Person nicht. -/
theorem heimaufg_haftung_bedienstete_nie : bediensteteHaftung .ja = .keine := by rfl

/-- Rückersatz gegen Bedienstete gibt es nur ab grober Fahrlässigkeit. -/
theorem heimaufg_rueckersatz_nur_grob (g : Verschuldensgrad) (n c : Nat) (h : rueckersatz g n = .ersatz c) :
    g.mindestensGrob = true ∧ c = n := by
  unfold rueckersatz AHG.Haftung.regress at h
  split at h
  · cases h; exact ⟨by assumption, rfl⟩
  · cases h

/-- Haftung: in Vollziehung nach dem AHG, außerhalb nicht nach § 24, offen; Grenztag 1. Juli 2005. -/
theorem heimaufg_bundeshaftung_beispiele :
    bundeshaftung ⟨2026, 3, 2⟩ .ja AHG.Haftung.grundfall = some (.nachAhg (AHG.Haftung.pruefe AHG.Haftung.grundfall)) ∧
    bundeshaftung ⟨2026, 3, 2⟩ .nein AHG.Haftung.grundfall = some .nichtNachParagraf24 ∧
    bundeshaftung ⟨2026, 3, 2⟩ .offen AHG.Haftung.grundfall = some .offen ∧
    bundeshaftung ⟨2005, 6, 30⟩ .ja AHG.Haftung.grundfall = none ∧
    bediensteteHaftung .nein = .nichtGeregelt ∧ bediensteteHaftung .offen = .offen := by decide

/-- Rückgriff: je Grad, mit Organisationsverschulden vor und nach dem 26. April 2017. -/
theorem heimaufg_rueckgriff_beispiele :
    traegerHaftung ⟨2026, 3, 2⟩ .grob false 1000 = some (.ersatz 1000) ∧ traegerHaftung ⟨2026, 3, 2⟩ .vorsatz false 1000 = some (.ersatz 1000) ∧
    traegerHaftung ⟨2026, 3, 2⟩ .leicht false 1000 = some .keiner ∧ traegerHaftung ⟨2026, 3, 2⟩ .leicht true 1000 = some .offen ∧
    traegerHaftung ⟨2017, 4, 25⟩ .leicht true 1000 = some .keiner ∧ traegerHaftung ⟨2017, 4, 26⟩ .leicht true 1000 = some .offen ∧
    traegerHaftung ⟨2017, 4, 25⟩ .grob true 1000 = some (.ersatz 1000) ∧ traegerHaftung ⟨2005, 6, 30⟩ .grob false 1000 = none ∧
    traegerHaftung ⟨2005, 7, 1⟩ .grob false 1000 = some (.ersatz 1000) ∧
    rueckersatz .leicht 500 = .keiner ∧ rueckersatz .keines 500 = .keiner ∧ rueckersatz .grob 500 = .ersatz 500 ∧ rueckersatz .vorsatz 500 = .ersatz 500 ∧
    maessigungImRueckersatz .grob = true ∧ maessigungImRueckersatz .vorsatz = false := by decide

end AustrianLawLean.HeimAufG.Haftung
