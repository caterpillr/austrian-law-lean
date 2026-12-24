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
* **Fordert der Träger Geld vom Personal zurück, gelten sechs Monate (`rueckersatzVerjaehrt24`); die Klage gegen den Bund verjährt nach dem Amtshaftungsgesetz (`bundVerjaehrt`).**
* **Der Rückersatz gegen Bedienstete ist auf Vorsatz und grobe Fahrlässigkeit beschränkt (`heimaufg_rueckersatz_nur_grob`).**

**Annahmen und Lesarten:** ‚nach Maßgabe des Amtshaftungsgesetzes‘ rechnet `AHG.Haftung.pruefe` (mit § 2 Abs 2 AHG: Rechtsmittel). Ob ein leichtes Organisationsverschulden allein den Bund zum Rückgriff auf den Träger berechtigt, ist offen (der Satz „Dies gilt insbesondere auch“ kann Fälle des Vorsatzes oder der groben Fahrlässigkeit beispielhaft nennen oder einen eigenen Haftungsgrund). Vor dem 26. April 2017 gab es den Satz nicht; für frühere Schäden zählt nur Vorsatz oder grobe Fahrlässigkeit. Der Schaden ist der Tag, an dem er zugefügt wurde.

**Verjährung:** § 6 Abs 1 AHG für den Anspruch gegen den Bund (`bundVerjaehrt`, § 24 Abs 1 ‚nach Maßgabe des Amtshaftungsgesetzes‘); § 6 Abs 2 AHG (sechs Monate) für den Rückersatz des Trägers gegen die Bedienstete oder den Bediensteten (`rueckersatzVerjaehrt24`, § 24 Abs 3 Satz 2). Wessen Anerkennung oder Verurteilung den Lauf auslöst, sagt § 24 nicht (nach § 6 Abs 2 AHG ist es die des Rechtsträgers gegenüber dem Geschädigten, sinngemäß auch die des Trägers gegenüber dem Bund); den Tag wählt, wer das Modell befragt.

**Offene Frage (nicht entschieden):** Art 7 PersFrBVG (Gesetzesnummer `10000950`, `NOR12012292`) gibt „Anspruch auf volle Genugtuung einschließlich des Ersatzes nicht vermögensrechtlichen Schadens“, wer rechtswidrig festgenommen oder angehalten wurde, und zu Art 5 Abs 5 EMRK sagt OGH RS0037896 (`ECLI:AT:OGH0002:1975:RS0037896`), es gebe bei Entziehung der Freiheit »durch Festnahme oder Haft durch einen Träger öffentlicher Gewalt« dafür »vom Verschulden der Organe unabhängige Schadenersatzansprüche«. Ob eine Freiheitsbeschränkung nach dem HeimAufG ein solches Festnehmen oder Anhalten ist, ist nach unserer Suche nicht entschieden (Volltextsuche der Entscheidungen nach HeimAufG und Art 5 Abs 5: 0 Treffer, 24. Dezember 2026). Das Modell verbindet § 24 daher nicht mit `PersFrBVG.Genugtuung`; die hier gerechnete Haftung setzt Verschulden voraus.

## Nicht modelliert

Die Zuständigkeit des Gerichts: § 24 regelt nichts Eigenes; sie folgt allein dem AHG (§ 9 Abs 1, `AHG.Haftung.zustaendig`; für die Klage auf Rückersatz § 9 Abs 3 AHG mit dem Arbeits- und Sozialgerichtsgesetz), ohne eine Voraussetzung des HeimAufG, die zu rechnen wäre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 HeimAufG (Amtshaftung des Bundes, Rückersatz gegen Träger und Bedienstete) | `heimaufg_haftung_bedienstete_nie`, `heimaufg_rueckersatz_nur_grob`, `heimaufg_rueckersatz_verjaehrt_wie_ahg`

namespace AustrianLawLean.HeimAufG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.HeimAufG.Geltung (inkrafttreten paragraf24Neu)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)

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

/-- **§ 24 Abs 2:** Haftet der Träger dem Bund für die erbrachten Leistungen (in Cent)? Bei Vorsatz oder grober Fahrlässigkeit ja; seit dem 26. April 2017 auch bei einem Organisationsverschulden (Wertung), wobei offen ist, ob leichtes genügt. Vor dem 1. Juli 2005 `none`.
    * @key 20003231/p24/abs2/satz1
    * @key 20003231/p24/abs2/satz2 -/
def traegerHaftung (schadenTag : Datum) (verschulden : Verschuldensgrad) (organisationsverschulden : Wertung) (leistungenCent : Nat) : Option Rueckgriff :=
  if schadenTag.lt inkrafttreten then none else
  some (if verschulden.mindestensGrob then .ersatz leistungenCent
    else if organisationsverschulden ≠ .nein ∧ schadenTag.lt paragraf24Neu = false then .offen
    else .keiner)

/-- **§ 24 Abs 3 Satz 1:** Kann der Träger vom Bediensteten oder Beauftragten Rückersatz begehren? Nur bei Vorsatz oder grober Fahrlässigkeit dieser Person, höchstens für die nach Abs 2 erbrachten Leistungen.
    * @key 20003231/p24/abs3/satz1 -/
def rueckersatz (verschuldenBediensteter : Verschuldensgrad) (leistungenNachAbs2Cent : Nat) : Rueckgriff :=
  if AHG.Haftung.regress verschuldenBediensteter then .ersatz leistungenNachAbs2Cent else .keiner

/-- **§ 24 Abs 3 Satz 2:** Die Regeln des AHG zum Rückersatz: Bei grober Fahrlässigkeit kann das Gericht mäßigen.
    * @key 20003231/p24/abs3/satz2 -/
def maessigungImRueckersatz (verschuldenBediensteter : Verschuldensgrad) : Bool := AHG.Haftung.maessigungMoeglich verschuldenBediensteter

/-! ## Verjährung (§ 24 Abs 1 und Abs 3 Satz 2, § 6 AHG) -/

/-- Ergebnis zur Verjährung des Anspruchs gegen den Bund. -/
inductive Frist24 where
  /-- Nach § 6 Abs 1 AHG, mit diesem Ergebnis (`ja` verjährt). -/
  | nachAhg (verjaehrt : Wertung)
  /-- Nicht in Vollziehung dieses Bundesgesetzes: § 24 erfasst den Schaden nicht. -/
  | nichtNachParagraf24
  /-- Die Abgrenzung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 mit § 6 Abs 1 AHG:** Ist der Anspruch gegen den Bund am Tag `klage` verjährt? `none` vor dem 1. Juli 2005 (Tag der Entstehung des Schadens) oder wo `AHG.Haftung.verjaehrt` nicht rechnet. -/
def bundVerjaehrt (inVollziehung : Wertung) (v : AHG.Haftung.Verjaehrung) (r : Regel) (k : Fristkalender) (klage : Tag) : Option Frist24 :=
  if v.entstehung.lt inkrafttreten then none else
  match inVollziehung with
  | .ja => (AHG.Haftung.verjaehrt v r k klage).map .nachAhg
  | .nein => some .nichtNachParagraf24
  | .offen => some .offen

/-- **§ 24 Abs 3 Satz 2 mit § 6 Abs 2 AHG:** Ist der Rückersatzanspruch des Trägers gegen die Bedienstete oder den Bediensteten am Tag `klage` verjährt? Sechs Monate ab dem Tag der Anerkennung oder rechtskräftigen Verurteilung (`anerkanntOderVerurteilt`, siehe Kopf). Vor dem 1. Juli 2005 `none`.
    * @key 20003231/p24/abs3/satz2 -/
def rueckersatzVerjaehrt24 (anerkanntOderVerurteilt : Datum) (r : Regel) (k : Fristkalender) (klage : Tag) : Option Wertung :=
  if anerkanntOderVerurteilt.lt inkrafttreten then none else AHG.Haftung.rueckersatzVerjaehrt anerkanntOderVerurteilt r k klage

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

/-- Ab dem Inkrafttreten gilt für den Rückersatz die Sechsmonatsfrist des § 6 Abs 2 AHG, ohne Abweichung. -/
theorem heimaufg_rueckersatz_verjaehrt_wie_ahg (d : Datum) (h : d.lt inkrafttreten = false) (r : Regel) (k : Fristkalender) (t : Tag) :
    rueckersatzVerjaehrt24 d r k t = AHG.Haftung.rueckersatzVerjaehrt d r k t := by
  simp [rueckersatzVerjaehrt24, h]

/-- Rückgriff: je Grad, mit Organisationsverschulden vor und nach dem 26. April 2017. -/
theorem heimaufg_rueckgriff_beispiele :
    traegerHaftung ⟨2026, 3, 2⟩ .grob .nein 1000 = some (.ersatz 1000) ∧ traegerHaftung ⟨2026, 3, 2⟩ .vorsatz .nein 1000 = some (.ersatz 1000) ∧
    traegerHaftung ⟨2026, 3, 2⟩ .leicht .nein 1000 = some .keiner ∧ traegerHaftung ⟨2026, 3, 2⟩ .leicht .ja 1000 = some .offen ∧
    traegerHaftung ⟨2026, 3, 2⟩ .leicht .offen 1000 = some .offen ∧
    traegerHaftung ⟨2017, 4, 25⟩ .leicht .ja 1000 = some .keiner ∧ traegerHaftung ⟨2017, 4, 26⟩ .leicht .ja 1000 = some .offen ∧
    traegerHaftung ⟨2017, 4, 25⟩ .grob .ja 1000 = some (.ersatz 1000) ∧ traegerHaftung ⟨2005, 6, 30⟩ .grob .nein 1000 = none ∧
    traegerHaftung ⟨2005, 7, 1⟩ .grob .nein 1000 = some (.ersatz 1000) ∧
    rueckersatz .leicht 500 = .keiner ∧ rueckersatz .keines 500 = .keiner ∧ rueckersatz .grob 500 = .ersatz 500 ∧ rueckersatz .vorsatz 500 = .ersatz 500 ∧
    maessigungImRueckersatz .grob = true ∧ maessigungImRueckersatz .vorsatz = false := by decide

/-- Verjährung: Klage gegen den Bund und Rückersatz, mit den Ausgängen und dem Grenztag 1. Juli 2005. Anerkannt am 2. März 2026: Ende der sechs Monate am 2. September 2026 (Mittwoch). -/
theorem heimaufg_verjaehrung_beispiele :
    rueckersatzVerjaehrt24 ⟨2026, 3, 2⟩ .zivilrecht (argKalender .offen) (tagNr 2026 9 2) = some .nein ∧
    rueckersatzVerjaehrt24 ⟨2026, 3, 2⟩ .zivilrecht (argKalender .offen) (tagNr 2026 9 3) = some .ja ∧
    rueckersatzVerjaehrt24 ⟨2005, 6, 30⟩ .zivilrecht (argKalender .offen) (tagNr 2026 9 2) = none ∧
    bundVerjaehrt .ja { kenntnis := some ⟨2026, 3, 2⟩, entstehung := ⟨2026, 3, 2⟩, strafbar := .nein } .zivilrecht (argKalender .offen) (tagNr 2029 3 2) = some (.nachAhg .nein) ∧
    bundVerjaehrt .ja { kenntnis := some ⟨2026, 3, 2⟩, entstehung := ⟨2026, 3, 2⟩, strafbar := .nein } .zivilrecht (argKalender .offen) (tagNr 2029 3 6) = some (.nachAhg .ja) ∧
    bundVerjaehrt .nein { kenntnis := some ⟨2026, 3, 2⟩, entstehung := ⟨2026, 3, 2⟩ } .zivilrecht (argKalender .offen) (tagNr 2027 3 2) = some .nichtNachParagraf24 ∧
    bundVerjaehrt .offen { kenntnis := some ⟨2026, 3, 2⟩, entstehung := ⟨2026, 3, 2⟩ } .zivilrecht (argKalender .offen) (tagNr 2027 3 2) = some .offen ∧
    bundVerjaehrt .ja { kenntnis := some ⟨2005, 6, 30⟩, entstehung := ⟨2005, 6, 30⟩ } .zivilrecht (argKalender .offen) (tagNr 2027 3 2) = none := by decide

end AustrianLawLean.HeimAufG.Haftung
