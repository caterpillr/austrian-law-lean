import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Ruhestandsbeamte und Verfahren vor dem Bundesverwaltungsgericht (§§ 133, 135 bis 135c BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 133 (`NOR40047303`), § 135 (`NOR40215922`), § 135a (`NOR40250371`), § 135b (`NOR40274155`), § 135c (`NOR40185502`).

Geltung: Text, wie er am 1. Jänner 2027 gilt. Personenkreis: Beamtinnen und Beamte des Bundes (§§ 133, 135: des Ruhestandes); nicht
Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter. § 134 (Strafen im Ruhestand) steht in `Disziplinar`, § 134a in
`DisziplinarFolgen`.

Ergänzend gelesen (nicht unter Fassung): § 20 Abs 1 BDG (`NOR40265544`).

Zitate:
* **§ 133 BDG:** „Beamte des Ruhestandes sind nach den Bestimmungen dieses Bundesgesetzes wegen einer im Dienststand begangenen Dienstpflichtverletzung
  oder wegen gröblicher Verletzung der ihnen im Ruhestand obliegenden Verpflichtungen zur Verantwortung zu ziehen.“
* **§ 135a Abs 1 BDG:** „In Angelegenheiten des § 20 Abs. 1 Z 2 und 3, des § 38, des § 40 und des § 41 Abs. 2 hat die Entscheidung des
  Bundesverwaltungsgerichts durch einen Senat zu erfolgen.“
* **§ 135a Abs 3 Z 2 lit b BDG:** „in dem eine Geldbuße ausgesprochen wurde und der Einzelrichter nach Prüfung der Angelegenheit zu der Auffassung
  gelangt, dass die Disziplinarstrafe der Entlassung verhängt werden könnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 133 und 135 bis 135c wurde nicht abgefragt.

## Spannungen

### § 135a: Beschwerde gegen eine Entlassung
**Art:** Wortlaut. **Wortlaut:** Abs 1 verlangt einen Senat in Angelegenheiten des § 20 Abs 1 Z 3 (Entlassung); Abs 3 regelt Beschwerden gegen
Disziplinarerkenntnisse und nennt beim Beschuldigten nur den Verlust aller Rechte und Ansprüche. Ob die Beschwerde der oder des Beschuldigten gegen
die disziplinäre Entlassung eine Angelegenheit der Z 3 ist, sagt der Wortlaut nicht ausdrücklich. **Modell:** offen.

## Befunde

## Nicht modelliert

* Die Nominierungs- und Organisationsregeln des § 135b ohne Frist oder Zahl; bei den Stellen je mit Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133, 135 bis 135c BDG (Ruhestandsbeamte, Senate des BVwG, Laienrichter, Entscheidungsfristen) | `bdg_senat_bei_verlust_aller_rechte`

namespace AustrianLawLean.BDG.DisziplinarRuhestand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ruhestandsbeamte (§§ 133, 135) -/

/-- § 133: Zur Verantwortung zu ziehen ist wegen einer im Dienststand begangenen Dienstpflichtverletzung oder gröblicher Verletzung der
    Ruhestandspflichten. @key p133/t1 -/
def ruhestandsVerantwortung (imDienststandBegangen : Wertung) (groeblicheVerletzungImRuhestand : Wertung) : Wertung :=
  Wertung.oder imDienststandBegangen groeblicheVerletzungImRuhestand

/-- § 135 Satz 1: Zuständig ist auch für Ruhestandsbeamte die Bundesdisziplinarbehörde (in der Parlamentsgruppe die Disziplinarkommission,
    § 104a Abs 3). @key p135/t1/satz1 -/
def zustaendigeBehoerdeIstDisziplinarbehoerde : Bool := true

/- @nicht-modelliert p135/t1/satz2: Zuständig ist der Senat, der im Dienststand zuständig wäre; Verweis auf die Geschäftsverteilung, kein eigenes
   Merkmal -/

/-! ## Senate des Bundesverwaltungsgerichts (§ 135a) -/

/-- Worüber das BVwG entscheidet. -/
inductive Angelegenheit where
  /-- § 20 Abs 1 Z 2 (Kündigung) außerhalb eines Disziplinarverfahrens. -/
  | kuendigung
  /-- § 20 Abs 1 Z 3 (Entlassung), ohne Disziplinarerkenntnis. -/
  | entlassungSonstige
  /-- Beschwerde der oder des Beschuldigten gegen ein Disziplinarerkenntnis auf Entlassung. -/
  | beschwerdeGegenDisziplinarEntlassung
  /-- § 38 (Versetzung). -/
  | versetzung
  /-- § 40 (Verwendungsänderung). -/
  | verwendungsaenderung
  /-- § 41 Abs 2. -/
  | paragraph41Abs2
  /-- § 14 (Ruhestand wegen Dienstunfähigkeit). -/
  | ruhestandsversetzung (vonAmtsWegen : Bool)
  /-- Beschwerde gegen Erkenntnis auf Verlust aller Rechte und Ansprüche. -/
  | beschwerdeGegenRechteverlust
  /-- Beschwerde der Disziplinaranwaltschaft gegen ein Erkenntnis: Strafe strenger als Geldbuße. -/
  | anwaltGegenStrengereStrafe
  /-- Beschwerde der Disziplinaranwaltschaft: Geldbuße; Auffassung des Einzelrichters, ob Entlassung möglich ist. -/
  | anwaltGegenBuesse (entlassungMoeglich : Wertung)
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Besetzung des Gerichts. -/
inductive Besetzung where
  /-- Senat mit Laienrichtern. -/
  | senat
  /-- Offen. -/
  | offen
  /-- § 135a ordnet keinen Senat an; es gilt das allgemeine Recht. -/
  | nichtNachParagraph135a
  deriving DecidableEq, Repr

/-- § 135a: Wann ein Senat entscheidet. @key p135a/abs1 @key p135a/abs2 @key p135a/abs3/satz1 @key p135a/abs3/z1 @key p135a/abs3/z2/satz1
    @key p135a/abs3/z2/lita @key p135a/abs3/z2/litb -/
def besetzung (a : Angelegenheit) : Besetzung :=
  match a with
  | .kuendigung | .entlassungSonstige | .versetzung | .verwendungsaenderung | .paragraph41Abs2 => .senat
  | .beschwerdeGegenDisziplinarEntlassung => .offen
  | .ruhestandsversetzung vonAmtsWegen => if vonAmtsWegen then .senat else .nichtNachParagraph135a
  | .beschwerdeGegenRechteverlust | .anwaltGegenStrengereStrafe => .senat
  | .anwaltGegenBuesse w =>
      match w with
      | .ja => .senat
      | .nein => .nichtNachParagraph135a
      | .offen => .offen
  | .sonstige => .nichtNachParagraph135a

/-- Befund: Beschwerden gegen den Verlust aller Rechte und Ansprüche gehören vor den Senat. -/
theorem bdg_senat_bei_verlust_aller_rechte : besetzung .beschwerdeGegenRechteverlust = .senat := rfl

/-! ## Fachkundige Laienrichter (§ 135b)

@nicht-modelliert p135b/abs2: Nominierung der Dienstgebervertreter durch den Bundeskanzler; Bestellweg
@nicht-modelliert p135b/abs3/satz1: Nominierung der Dienstnehmervertreter durch die Gewerkschaft Öffentlicher Dienst; Bestellweg
@nicht-modelliert p135b/abs3/satz2: Ersatznominierung durch den Bundeskanzler, wenn nicht rechtzeitig; ohne bestimmte Frist im Text
-/

/- @nicht-modelliert p135b/abs4: Im PTA-Bereich nominiert die Gewerkschaft der Post- und Fernmeldebediensteten; Bestellweg ohne Rechtsfolge für
   die Besetzung -/

/-- § 135b Abs 1: Senat richtig mit Laienrichtern besetzt. @key p135b/abs1 -/
def senatMitLaienrichtern (dienstgeberVertretung dienstnehmerVertretung : Nat) : Bool :=
  dienstgeberVertretung == 1 && dienstnehmerVertretung == 1

/-- § 135b Abs 5: Nominierbar nur rechtskundige Bundesbedienstete mit mindestens fünf Jahren Berufserfahrung im Bundesdienst, ohne anhängiges
    Disziplinar- oder Kündigungsverfahren (§ 30 Abs 1 Z 5 oder 9 VBG) und nicht im Ruhestand. @key p135b/abs5/satz1 @key p135b/abs5/satz2
    @key p135b/abs5/satz3 -/
def nominierbar (rechtskundigBundesbediensteter : Bool) (berufserfahrungJahre : Nat) (verfahrenAnhaengig ruhestand : Bool) : Bool :=
  rechtskundigBundesbediensteter && decide (5 ≤ berufserfahrungJahre) && !verfahrenAnhaengig && !ruhestand

/-- Anlässe des Ruhens und des Endes des Laienrichteramts. -/
inductive Amtsanlass where
  /-- Einleitung eines Disziplinarverfahrens bis zum rechtskräftigen Abschluss. -/
  | disziplinarverfahren
  /-- (Vorläufige) Suspendierung. -/
  | suspendierung
  /-- Außerdienststellung. -/
  | ausserdienststellung
  /-- Urlaub; `laengerAlsEinJahr`. -/
  | urlaub (laengerAlsEinJahr : Bool)
  /-- Rechtskräftige Disziplinarstrafe. -/
  | disziplinarstrafe
  /-- Versetzung ins Ausland. -/
  | versetzungAusland
  /-- Ausscheiden aus dem Bundesdienst. -/
  | ausscheiden
  /-- Versetzung oder Übertritt in den Ruhestand. -/
  | ruhestand
  deriving DecidableEq, Repr

/-- Wirkung auf das Amt. -/
inductive Amtswirkung where
  /-- Das Amt ruht. -/
  | ruht
  /-- Das Amt endet. -/
  | endet
  /-- Keine dieser Folgen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 135b Abs 6. @key p135b/abs6/satz1 @key p135b/abs6/satz2 -/
def amtswirkung (a : Amtsanlass) : Amtswirkung :=
  match a with
  | .disziplinarverfahren | .suspendierung | .ausserdienststellung => .ruht
  | .urlaub l => if l then .ruht else .keine
  | .disziplinarstrafe | .versetzungAusland | .ausscheiden | .ruhestand => .endet

/-! ## Entscheidungsfristen (§ 135c) -/

/-- Art der Angelegenheit für die Entscheidungsfrist. -/
inductive Fristgruppe where
  /-- Angelegenheiten des § 135a. -/
  | paragraph135a
  /-- Angelegenheiten der §§ 112, 118 Abs 1 und 123 Abs 2. -/
  | suspendierungEinstellungEinleitung
  deriving DecidableEq, Repr

/-- § 135c: Letzter Tag der Entscheidung des BVwG nach Vorlage der Beschwerde: drei Monate, in den Fällen der §§ 112, 118 Abs 1 und 123 Abs 2 sechs
    Wochen. Folgen einer Überschreitung nennt die Bestimmung nicht. @key p135c/t1/satz1 @key p135c/z1 @key p135c/z2 @key p135c/s1 -/
def entscheidungsfristEnde (g : Fristgruppe) (vorlage : Datum) : Datum :=
  match g with
  | .paragraph135a => vorlage.plusMonate 3
  | .suspendierungEinstellungEinleitung => vorlage.plusTage 42

example :
    ruhestandsVerantwortung .ja .nein = .ja ∧ ruhestandsVerantwortung .nein .ja = .ja ∧ ruhestandsVerantwortung .nein .nein = .nein ∧
    ruhestandsVerantwortung .nein .offen = .offen ∧ zustaendigeBehoerdeIstDisziplinarbehoerde = true ∧
    besetzung .kuendigung = .senat ∧ besetzung .entlassungSonstige = .senat ∧ besetzung .beschwerdeGegenDisziplinarEntlassung = .offen ∧
    besetzung .versetzung = .senat ∧ besetzung .verwendungsaenderung = .senat ∧ besetzung .paragraph41Abs2 = .senat ∧
    besetzung (.ruhestandsversetzung true) = .senat ∧ besetzung (.ruhestandsversetzung false) = .nichtNachParagraph135a ∧
    besetzung .anwaltGegenStrengereStrafe = .senat ∧ besetzung (.anwaltGegenBuesse .ja) = .senat ∧
    besetzung (.anwaltGegenBuesse .nein) = .nichtNachParagraph135a ∧ besetzung (.anwaltGegenBuesse .offen) = .offen ∧
    besetzung .sonstige = .nichtNachParagraph135a := by
  decide

example :
    senatMitLaienrichtern 1 1 = true ∧
    senatMitLaienrichtern 2 1 = false ∧ senatMitLaienrichtern 1 0 = false ∧ nominierbar true 5 false false = true ∧
    nominierbar true 4 false false = false ∧ nominierbar false 9 false false = false ∧ nominierbar true 9 true false = false ∧
    nominierbar true 9 false true = false ∧ amtswirkung .disziplinarverfahren = .ruht ∧ amtswirkung .suspendierung = .ruht ∧
    amtswirkung .ausserdienststellung = .ruht ∧ amtswirkung (.urlaub true) = .ruht ∧ amtswirkung (.urlaub false) = .keine ∧
    amtswirkung .disziplinarstrafe = .endet ∧ amtswirkung .versetzungAusland = .endet ∧ amtswirkung .ausscheiden = .endet ∧
    amtswirkung .ruhestand = .endet := by
  decide

example :
    entscheidungsfristEnde .paragraph135a ⟨2027, 1, 31⟩ = ⟨2027, 4, 30⟩ ∧
    entscheidungsfristEnde .suspendierungEinstellungEinleitung ⟨2027, 1, 31⟩ = ⟨2027, 3, 14⟩ := by
  decide +kernel

/- Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): 38 Mutanten, 36 gültig, 35 getötet; der Überlebende vertauscht die Argumente von `Wertung.oder` und ist gleichwertig. -/

end AustrianLawLean.BDG.DisziplinarRuhestand
