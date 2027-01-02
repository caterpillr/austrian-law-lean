import AustrianLawLean.AerzteG.Disziplinarstrafen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Veröffentlichung, Vollzug, Tilgung, Mitteilungsverbot (§§ 185 bis 194)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 185 (`NOR40150169`), § 186 (`NOR40114461`), § 188 (`NOR40150170`), § 189 (`NOR40150171`), § 190 (`NOR12142828`),
§ 191 (`NOR12142829`), § 194 (`NOR40150172`). §§ 187, 192 und 193 gibt es nicht mehr.

Zitate:
* **§ 188** (Auszug): „… erklärt es innerhalb von drei Tagen nach der Verkündung des Disziplinarerkenntnisses durch das
  Verwaltungsgericht des Landes schriftlich gegenüber der Österreichischen Ärztekammer …“
* **§ 189 Abs 3** (Auszug): „… § 169 Abs. 1 ist sinngemäß anzuwenden.“
* **§ 194 Satz 2:** „Das Kammermitglied, auf das sich das Disziplinarverfahren bezogen hat, darf jedoch über den Ausgang des
  Disziplinarverfahrens soweit berichten, als es damit nicht seine berufliche Verschwiegenheitspflicht verletzt.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 unter ‚ÄrzteG 1998 §N‘ bei VwGH und VfGH (§§ 185, 186, 188 bis 191: kein Treffer; § 194: 1 VwGH-Treffer); Justiz
keiner.
* **VwGH Ra 2022/09/0145** (2023-10-12, Rechtssatz): betrifft das Disziplinarrecht der Zahnärzte; die dortige Aussage zum
  gleichlautenden § 136 Abs 1 Z 1 ÄrzteG steht in `Disziplinarvergehen`. Zu § 194 selbst enthält er keine Aussage.

## Spannungen

### Verweis auf einen aufgehobenen Paragraphen

**Art:** Wortlaut. **Wortlaut:** § 189 Abs 3 Satz 3 ordnet die sinngemäße Anwendung des § 169 Abs 1 an; §§ 168 bis 184 gehören
nicht mehr zum geltenden Gesetz.
**Modell:** Der Verweis wird nicht angewandt.

### Tilgung einer bedingt nachgesehenen Geldstrafe

**Art:** Lücke. **Wortlaut:** Nach § 190 Z 2 läuft die Frist bei der Geldstrafe „ab der vollständigen Zahlung oder der Feststellung der
Uneinbringlichkeit“. Wird die Geldstrafe bedingt nachgesehen und nie gezahlt (§ 139 Abs 3 und 9), nennt das Gesetz keinen Beginn.
**Modell:** Ohne `beginn` rechnet `gemeinsamesEnde` kein Ende; ob dann etwa der Ablauf der Probezeit zählt, entscheidet das Modell nicht.

## Annahmen

* Die Tilgung tritt mit dem Tag nach dem Ende der Frist ein; ein freier Tag verschiebt das Ende nicht, weil niemand handeln
  muss.
* Bei mehreren Strafen zählt die Zahl aller noch nicht getilgten rechtskräftigen Verurteilungen, die letzte mitgezählt.
* § 188 verlangt die Erklärung „innerhalb von drei Tagen nach der Verkündung“; ob eine frühere genügt, bleibt offen.
* Das Mitteilungsverbot nennt keinen Adressaten; ob es auch Patientinnen, Patienten und Medien trifft, bleibt offen.

## Nicht modelliert

* `@nicht-modelliert 10011138/p189/abs3/satz3: Verweis auf § 169 Abs 1, den es nicht mehr gibt`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 185 bis 194 ÄrzteG (Register, Aufschub des Vollzugs, Tilgung, Mitteilungsverbot) | `aerzteg_tilgungsfristen`, `aerzteg_streichung_vollzug_aufgeschoben`, `aerzteg_mehrere_strafen_verlaengern`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Disziplinarvollzug

open AustrianLawLean.AerzteG.Disziplinarstrafen (Strafe)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Veröffentlichung und Register (§§ 185, 186) -/

/-- @key 10011138/p185/t1
    § 185: Die entscheidungswesentlichen Inhalte rechtskräftiger Erkenntnisse des Disziplinarrates und des Verwaltungsgerichtes
    sind regelmäßig in Rechtssatzform in der Ärztezeitung zu veröffentlichen. -/
def rechtssatzZuVeroeffentlichen (rechtskraeftig : Bool) : Wertung := if rechtskraeftig then .ja else .offen

/-- Wer eine Nachricht über die Strafe bekommt. -/
inductive Meldung where
  /-- Eintrag ins Disziplinarregister. -/
  | register
  /-- Abschrift an den Präsidenten der Kammer im Land. -/
  | praesidentLandeskammer
  /-- Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  /-- Amt der Landesregierung. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- @key 10011138/p186/t1/satz1, 10011138/p186/t1/satz2, 10011138/p186/t1/satz3
    § 186: Jede rechtskräftige Disziplinarstrafe kommt ins Register, die Kammer im Land erhält eine Abschrift; von der
    (rechtskräftigen) befristeten Untersagung und Streichung werden Bezirksverwaltungsbehörde und Amt der Landesregierung
    verständigt. Ohne Rechtskraft löst § 186 nichts aus. -/
def meldungen (rechtskraeftig : Bool) (s : Strafe) : List Meldung :=
  if !rechtskraeftig then []
  else match s with
    | .verweis | .geldstrafe _ => [.register, .praesidentLandeskammer]
    | .untersagung _ | .streichung => [.register, .praesidentLandeskammer, .bezirksverwaltungsbehoerde, .landesregierung]

/-! ## Vollzug der Streichung (§ 188) -/

/-- Die Schritte nach der Verkündung des Erkenntnisses des Verwaltungsgerichts. -/
structure Aufschub where
  /-- Rechtskräftige Streichung. -/
  streichung : Bool
  /-- Mitglied einer Ärztekammer. -/
  kammermitglied : Bool
  /-- Tag der Verkündung. -/
  verkuendung : Datum
  /-- Tag der schriftlichen Erklärung an die Österreichische Ärztekammer (Beschwerde oder Revision samt Antrag auf
      aufschiebende Wirkung). -/
  erklaerung : Option Datum
  /-- Die rechtzeitige Erhebung ist durch eine Gleichschrift nachgewiesen; `offen`, solange das noch geschehen kann. -/
  erhebungNachgewiesen : Wertung
  /-- Die aufschiebende Wirkung wurde nicht zuerkannt oder die Verfahren sind beendet. -/
  ohneAufschiebendeWirkungOderBeendet : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p188/t1
    § 188: Das Streichungserkenntnis darf bei rechtzeitiger Erklärung (drei Tage ab Verkündung) und Nachweis erst vollzogen
    werden, wenn VfGH oder VwGH die aufschiebende Wirkung nicht zuerkannt hat oder das Verfahren beendet ist. `ja`, wenn
    vollzogen werden darf; `offen`, wenn die Erklärung erst nach dem dritten Tag an einem verschobenen Fristende oder schon vor der Verkündung kam oder der Nachweis noch
    aussteht. Für andere Strafen, ohne Rechtskraft oder ohne Kammermitgliedschaft sagt § 188 nichts (`offen`). -/
def darfVollzogenWerden (a : Aufschub) : Wertung :=
  if !(a.streichung && a.kammermitglied) then .offen
  else if a.ohneAufschiebendeWirkungOderBeendet then .ja
  else match a.erklaerung with
    | none => .ja
    | some e =>
      let rechtzeitig : Wertung :=
        if Datum.lt e a.verkuendung then .offen else rechtzeitigMitOderOhneVerschiebung (a.verkuendung.plusTage 3) e
      (rechtzeitig.und a.erhebungNachgewiesen).nicht

/-! ## Tilgung (§§ 189 bis 191) -/

/-- @key 10011138/p190/t1/satz1, 10011138/p190/z1, 10011138/p190/z2, 10011138/p190/z3, 10011138/p190/z4
    § 190: Tilgungsfrist in Jahren: Verweis ein Jahr, Geldstrafe fünf, befristete Untersagung zehn, Streichung fünfzehn. -/
def tilgungsJahre : Strafe → Nat
  | .verweis => 1
  | .geldstrafe _ => 5
  | .untersagung _ => 10
  | .streichung => 15

/-- Eine eingetragene Disziplinarstrafe. `beginn`: bei der Geldstrafe der Tag der vollständigen Zahlung oder der Feststellung
    der Uneinbringlichkeit, sonst der Tag der Rechtskraft; `none`, solange noch nicht bezahlt. -/
structure Eintrag where
  /-- Art der Strafe. -/
  strafe : Strafe
  /-- Beginn der Frist. -/
  beginn : Option Datum
  deriving DecidableEq, Repr

/-- @key 10011138/p190/z2
    Letzter Tag der Einzelfrist; `none`, solange sie nicht läuft. -/
def einzelEnde (e : Eintrag) : Option Datum := e.beginn.map fun b => b.plusJahre (tilgungsJahre e.strafe)

/-- @key 10011138/p191/t1/satz1, 10011138/p191/t1/satz2, 10011138/p191/t1/satz3
    § 191: Mehrere Disziplinarstrafen oder eine neue vor Ablauf der Frist werden nur gemeinsam getilgt: nach der am spätesten
    endenden Einzelfrist, verlängert um so viele Jahre, wie ungetilgte Verurteilungen vorliegen (die letzte mitgezählt). Bei
    nur einer Strafe gilt ihre Frist. `none`, solange eine Frist nicht läuft oder nichts eingetragen ist. Die Liste enthält die
    noch nicht getilgten Strafen. -/
def gemeinsamesEnde (e : List Eintrag) : Option Datum :=
  if e.isEmpty || e.any (fun x => x.beginn.isNone) then none
  else
    let enden := e.filterMap einzelEnde
    let spaetestes := enden.foldl (fun m d => if Datum.le m d then d else m) ⟨1900, 1, 1⟩
    some (if e.length ≤ 1 then spaetestes else spaetestes.plusJahre e.length)

/-- @key 10011138/p189/abs1
    § 189 Abs 1: Die Tilgung tritt nach Ablauf der Frist kraft Gesetzes ein. -/
def getilgt (e : List Eintrag) (heute : Datum) : Bool :=
  match gemeinsamesEnde e with
  | none => false
  | some ende => Datum.lt ende heute

/-- @key 10011138/p189/abs2
    § 189 Abs 2: Getilgte Strafen dürfen im Disziplinarverfahren weder berücksichtigt noch erwähnt werden. -/
def darfBeruecksichtigtWerden (istGetilgt : Bool) : Wertung := if istGetilgt then .nein else .offen

/-- @key 10011138/p189/abs3/satz1, 10011138/p189/abs3/satz2
    § 189 Abs 3: Der Bestrafte kann beim Disziplinarrat die Feststellung der Tilgung beantragen; darüber entscheidet ein
    Beschluss. -/
def feststellungsantragZulaessig (bestrafterSelbst beimDisziplinarrat : Bool) : Wertung :=
  if !bestrafterSelbst then .offen else Wertung.ofBool beimDisziplinarrat

/-! ## Mitteilungen an die Öffentlichkeit (§ 194) -/

/-- Wer etwas über das Verfahren veröffentlicht. -/
inductive Mitteiler where
  /-- Das Kammermitglied, auf das sich das Verfahren bezog. -/
  | betroffenerArzt
  /-- Disziplinarrat, Kammern und ihre Organe, Anwalt und Vertrauenspersonen. -/
  | verfahrensbeteiligter
  /-- Patientinnen, Patienten, Anzeiger, Medien. -/
  | dritter
  deriving DecidableEq, Repr

/-- @key 10011138/p194/t1/satz1, 10011138/p194/t1/satz2
    § 194: Mitteilungen über Verlauf, Ergebnis, Akten, Verhandlung und Entscheidung sind verboten, solange das Verfahren nicht
    öffentlich ist; ausgenommen die Veröffentlichung nach § 139 Abs 10. Auch die Rechtssätze, die § 185 zu veröffentlichen aufträgt, sind
    nicht verboten (`gesetzlicheVeroeffentlichung`). Der betroffene Arzt darf über den Ausgang berichten, soweit er keine
    Verschwiegenheit verletzt. `ja` heißt: § 194 verbietet es nicht. Ob das Verbot Dritte trifft, sagt der Text nicht. -/
def mitteilungErlaubt (wer : Mitteiler) (verfahrenOeffentlich gesetzlicheVeroeffentlichung nurAusgang : Bool)
    (verschwiegenheitVerletzt : Wertung) : Wertung :=
  if gesetzlicheVeroeffentlichung then .ja
  else if verfahrenOeffentlich then .offen
  else match wer with
    | .betroffenerArzt => if nurAusgang then verschwiegenheitVerletzt.nicht else .nein
    | .verfahrensbeteiligter => .nein
    | .dritter => .offen

/-! ## Sätze und Beispiele -/

/-- Die Fristen: Verweis ein Jahr, Geldstrafe fünf Jahre ab Zahlung, Untersagung zehn, Streichung fünfzehn Jahre. -/
theorem aerzteg_tilgungsfristen :
    getilgt [⟨.verweis, some ⟨2027, 3, 1⟩⟩] ⟨2028, 3, 1⟩ = false ∧ getilgt [⟨.verweis, some ⟨2027, 3, 1⟩⟩] ⟨2028, 3, 2⟩ = true ∧
    getilgt [⟨.geldstrafe 100, some ⟨2027, 3, 1⟩⟩] ⟨2032, 3, 2⟩ = true ∧ getilgt [⟨.geldstrafe 100, none⟩] ⟨2100, 1, 1⟩ = false ∧
    getilgt [⟨.untersagung 3, some ⟨2027, 3, 1⟩⟩] ⟨2037, 3, 1⟩ = false ∧
    getilgt [⟨.streichung, some ⟨2027, 3, 1⟩⟩] ⟨2042, 3, 2⟩ = true := by decide +kernel

/-- Zwei Verweise: Ende der spätesten Einzelfrist, verlängert um zwei Jahre. -/
theorem aerzteg_mehrere_strafen_verlaengern :
    gemeinsamesEnde [⟨.verweis, some ⟨2027, 1, 1⟩⟩, ⟨.verweis, some ⟨2027, 6, 1⟩⟩] = some ⟨2030, 6, 1⟩ ∧
    gemeinsamesEnde [⟨.verweis, some ⟨2027, 6, 1⟩⟩, ⟨.geldstrafe 100, some ⟨2027, 1, 1⟩⟩] = some ⟨2034, 1, 1⟩ ∧
    gemeinsamesEnde [⟨.verweis, some ⟨2027, 1, 1⟩⟩] = some ⟨2028, 1, 1⟩ ∧ gemeinsamesEnde [] = none := by decide +kernel

/-- Eine rechtzeitige Erklärung mit Nachweis schiebt den Vollzug der Streichung auf. -/
theorem aerzteg_streichung_vollzug_aufgeschoben :
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 4⟩, .ja, false⟩ = .nein ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 5⟩, .ja, false⟩ = .ja ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 4⟩, .offen, false⟩ = .offen ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 4⟩, .nein, false⟩ = .ja := by decide +kernel

example : rechtssatzZuVeroeffentlichen true = .ja ∧ rechtssatzZuVeroeffentlichen false = .offen := by decide
example : meldungen true .verweis = [.register, .praesidentLandeskammer] ∧
    meldungen true (.geldstrafe 1) = [.register, .praesidentLandeskammer] ∧
    meldungen true .streichung = [.register, .praesidentLandeskammer, .bezirksverwaltungsbehoerde, .landesregierung] ∧
    meldungen true (.untersagung 1) = meldungen true .streichung ∧ meldungen false .streichung = [] := by decide
example : darfVollzogenWerden ⟨false, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 2⟩, .ja, false⟩ = .offen ∧
    darfVollzogenWerden ⟨true, false, ⟨2027, 3, 1⟩, some ⟨2027, 3, 2⟩, .ja, false⟩ = .offen ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 2⟩, .ja, true⟩ = .ja ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, none, .ja, false⟩ = .ja ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 2, 28⟩, .ja, false⟩ = .offen ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 2, 28⟩, .nein, false⟩ = .ja ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 5⟩, .offen, false⟩ = .ja ∧
    darfVollzogenWerden ⟨true, true, ⟨2027, 3, 4⟩, some ⟨2027, 3, 8⟩, .ja, false⟩ = .offen := by decide +kernel
example : einzelEnde ⟨.geldstrafe 5, none⟩ = none ∧ einzelEnde ⟨.verweis, some ⟨2028, 2, 29⟩⟩ = some ⟨2029, 2, 28⟩ := by
  decide +kernel
example : darfBeruecksichtigtWerden true = .nein ∧ darfBeruecksichtigtWerden false = .offen ∧
    feststellungsantragZulaessig true true = .ja ∧ feststellungsantragZulaessig true false = .nein ∧
    feststellungsantragZulaessig false true = .offen := by decide
example : mitteilungErlaubt .betroffenerArzt false false true .nein = .ja ∧
    mitteilungErlaubt .betroffenerArzt false false true .ja = .nein ∧
    mitteilungErlaubt .betroffenerArzt false false false .nein = .nein ∧
    mitteilungErlaubt .verfahrensbeteiligter false false true .nein = .nein ∧
    mitteilungErlaubt .dritter false false true .nein = .offen ∧
    mitteilungErlaubt .verfahrensbeteiligter true false true .nein = .offen ∧
    mitteilungErlaubt .verfahrensbeteiligter false true true .nein = .ja := by decide

example : darfVollzogenWerden ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 1⟩, .ja, false⟩ = .nein ∧
    getilgt [⟨.untersagung 3, some ⟨2027, 3, 1⟩⟩] ⟨2037, 3, 2⟩ = true ∧
    getilgt [⟨.streichung, some ⟨2027, 3, 1⟩⟩] ⟨2042, 3, 1⟩ = false ∧ getilgt [⟨.streichung, some ⟨2027, 3, 1⟩⟩] ⟨2042, 3, 2⟩ = true := by
  decide +kernel

end AustrianLawLean.AerzteG.Disziplinarvollzug
