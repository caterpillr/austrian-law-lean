import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.FAGG.Geltungsbereich

/-!
# Form beim Online- und Telefongeschäft (§§ 8, 9 und 13 FAGG)

Fassung: RIS, geltende Fassung vom 1. Jänner 2027, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (Gesetzesnummer `20008847`): § 8 (`NOR40279254`), § 9 (`NOR40192492`), § 13 (`NOR40162339`).

Zitate:
* **§ 8 Abs 2 FAGG:** „Der Unternehmer hat dafür zu sorgen, dass der Verbraucher bei der Bestellung ausdrücklich bestätigt, dass die Bestellung mit einer Zahlungsverpflichtung verbunden ist.“ und „Kommt der Unternehmer den Pflichten nach diesem Absatz nicht nach, so ist der Verbraucher an den Vertrag oder seine Vertragserklärung nicht gebunden.“
* **§ 9 Abs 2 FAGG:** „Bei einem Fernabsatzvertrag über eine Dienstleistung, der während eines vom Unternehmer eingeleiteten Anrufs ausgehandelt wurde, ist der Verbraucher erst gebunden, wenn der Unternehmer dem Verbraucher eine Bestätigung seines Vertragsanbots auf einem dauerhaften Datenträger zur Verfügung stellt und der Verbraucher dem Unternehmer hierauf eine schriftliche Erklärung über die Annahme dieses Anbots auf einem dauerhaften Datenträger übermittelt.“
* **§ 13 Abs 1 FAGG:** „Die Erklärung des Rücktritts ist an keine bestimmte Form gebunden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

‚Schriftliche Erklärung auf einem dauerhaften Datenträger‘ (§ 9 Abs 2) ist nicht die Unterschrift des § 886 ABGB; das
Modell liest sie als Text, etwa eine E-Mail (Lesart, keine Rechtsprechung abgefragt). Nicht modelliert: ob eine
Beschriftung ‚gleichartig‘ ist, und die Rechtsfolge eines Vertrags, der auf andere Weise zustande kommt.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9 und 13 FAGG: Bestellknopf, Hinweise, Telefonvertrag, formloser Rücktritt und Rücktritt über die Website | `ohne_bestaetigung_nicht_gebunden`, `telefon_erst_mit_beiden`

/-! @nicht-modelliert 20008847/p13/abs1/satz3: Fristwahrung durch Absenden, siehe `FAGG.Ruecktrittsfrist`. -/

namespace AustrianLawLean.FAGG.Formgebote

/-- § 8 Abs 2: Ist der Verbraucher bei einer Online-Bestellung gebunden? `ausdruecklichBestaetigt`: Die Zahlungspflicht
    wurde ausdrücklich bestätigt und eine Schaltfläche, falls nötig, richtig beschriftet. Sonst nicht; sind die Pflichten
    erfüllt, sagt Abs 2 über weitere Voraussetzungen nichts (`none`).
    @key 20008847/p8/abs2 -/
def onlineGebunden (ausdruecklichBestaetigt : Bool) : Option Bool :=
  if ausdruecklichBestaetigt then none else some false

/-- § 9 Abs 2: Bei einer Dienstleistung, die in einem vom Unternehmer begonnenen Anruf ausgehandelt wurde, bindet erst
    die Bestätigung des Angebots und die Annahme, beide auf dauerhaftem Datenträger.
    @key 20008847/p9/abs2 -/
def telefonGebunden (angebotAufDatentraeger annahmeAufDatentraeger : Bool) : Bool :=
  angebotAufDatentraeger && annahmeAufDatentraeger

/-- Ob das Gesetz für eine Erklärung eine Form vorgibt. -/
inductive Formvorgabe where
  | keine
  | bestimmte
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Satz 1 und 2: Der Rücktritt ist an keine bestimmte Form gebunden; das Muster-Widerrufsformular darf verwendet werden, muss aber nicht.
    * @key 20008847/p13/abs1/satz1
    * @key 20008847/p13/abs1/satz2 -/
def ruecktrittForm : Formvorgabe := .keine

/-- § 8 Abs 1: Bei einem elektronisch, aber nicht nur per E-Mail oder gleichartiger Nachricht geschlossenen Fernabsatzvertrag mit Zahlungspflicht: Ist unmittelbar vor der Erklärung klar und hervorgehoben auf die Angaben
    nach § 4 Abs 1 Z 1, 4, 5, 12a, 14 und 15 hinzuweisen? Die Z 12a gehört für Verträge nach dem 26. September 2026 dazu (§ 20 Abs 6).
    @key 20008847/p8/abs1 -/
def hinweisVorBestellung (elektronisch nurEmail zahlungspflicht : Bool) : Bool := elektronisch && !nurEmail && zahlungspflicht

/-- § 8 Abs 3: Auf Websites für den elektronischen Geschäftsverkehr spätestens bei Beginn des Bestellvorgangs Lieferbeschränkungen und Zahlungsmittel angeben. `angabeTag` ist der Zeitpunkt der Angabe.
    @key 20008847/p8/abs3 -/
def lieferAngabeRechtzeitig (klarUndDeutlich : Bool) (angabeZeit bestellbeginnZeit : Nat) : Bool := klarUndDeutlich && decide (angabeZeit ≤ bestellbeginnZeit)

/-- Welche Regel der §§ 8 und 9 für Verträge außerhalb des Gesetzes weitergilt. -/
inductive Regel where
  | paragraph8Abs1und3
  | paragraph8Abs2Satz1
  | paragraph8Abs2Satz2und3
  | paragraph9
  deriving DecidableEq, Repr

/-- § 8 Abs 4, § 9 Abs 3: Gilt die Regel auch für einen Vertrag, den § 1 Abs 2 ausnimmt? Abs 1 bis 3 auch für Pauschalreisen (Z 8, ab 1. Juli 2015), § 8 Abs 2 Satz 2 und 3 auch für soziale und Gesundheitsdienste (Z 2, 3) bei Abschluss wie in Abs 1;
    § 9 auch für Z 8 (ab 1. Juli 2018).
    * @key 20008847/p8/abs4
    * @key 20008847/p9/abs3 -/
def giltTrotzAusnahme (r : Regel) (a : Geltungsbereich.Ausnahme) (wieAbs1Geschlossen : Bool) (vertrag : Grundlagen.Datum) : Bool :=
  match a, r with
  | .pauschalreise, .paragraph9 => !vertrag.lt ⟨2018, 7, 1⟩
  | .pauschalreise, _ => !vertrag.lt ⟨2015, 7, 1⟩
  | .sozialeDienste, .paragraph8Abs2Satz2und3 | .gesundheitsdienste, .paragraph8Abs2Satz2und3 => wieAbs1Geschlossen && !vertrag.lt ⟨2015, 7, 1⟩
  | _, _ => false

/-- § 9 Abs 1: Zu Beginn eines Ferngesprächs zum Abschluss: Name oder Firma, gegebenenfalls Auftraggeber, geschäftlicher Zweck.
    @key 20008847/p9/abs1 -/
def anrufOffenlegung (nameOderFirma imAuftrag auftraggeberGenannt zweck : Bool) : Bool := nameOderFirma && (!imAuftrag || auftraggeberGenannt) && zweck

/-- § 13 Abs 2: Wenn der Unternehmer das Ausfüllen auf der Website anbietet (er kann) und der Verbraucher so zurücktritt: Ist die Pflicht zur unverzüglichen Eingangsbestätigung auf dauerhaftem Datenträger erfüllt?
    Ohne Erklärung über die Website entsteht sie nicht.
    * @key 20008847/p13/abs2/satz1
    * @key 20008847/p13/abs2/satz2 -/
def websiteBestaetigungErfuellt (ueberWebsiteErklaert aufDatentraeger unverzueglich : Bool) : Bool :=
  !ueberWebsiteErklaert || (aufDatentraeger && unverzueglich)

/-- §§ 8, 9 und 13: je beide Seiten. -/
theorem fagg_form_beispiele2 :
    hinweisVorBestellung true false true = true ∧ hinweisVorBestellung true true true = false ∧ hinweisVorBestellung false false true = false ∧ hinweisVorBestellung true false false = false ∧
    lieferAngabeRechtzeitig true 10 10 = true ∧ lieferAngabeRechtzeitig true 11 10 = false ∧ lieferAngabeRechtzeitig false 1 10 = false ∧
    anrufOffenlegung true false false true = true ∧ anrufOffenlegung true true false true = false ∧ anrufOffenlegung true true true true = true ∧
    anrufOffenlegung false false false true = false ∧ anrufOffenlegung true false false false = false ∧
    websiteBestaetigungErfuellt false false false = true ∧ websiteBestaetigungErfuellt true true true = true ∧ websiteBestaetigungErfuellt true false true = false ∧
    websiteBestaetigungErfuellt true true false = false := by
  decide

/-- § 8 Abs 4, § 9 Abs 3: Grenztage und Reichweite. -/
theorem fagg_form_ausnahmen :
    giltTrotzAusnahme .paragraph8Abs1und3 .pauschalreise false ⟨2015, 6, 30⟩ = false ∧ giltTrotzAusnahme .paragraph8Abs1und3 .pauschalreise false ⟨2015, 7, 1⟩ = true ∧
    giltTrotzAusnahme .paragraph8Abs2Satz1 .pauschalreise false ⟨2027, 1, 1⟩ = true ∧ giltTrotzAusnahme .paragraph9 .pauschalreise false ⟨2018, 6, 30⟩ = false ∧
    giltTrotzAusnahme .paragraph9 .pauschalreise false ⟨2018, 7, 1⟩ = true ∧ giltTrotzAusnahme .paragraph8Abs2Satz2und3 .sozialeDienste true ⟨2027, 1, 1⟩ = true ∧
    giltTrotzAusnahme .paragraph8Abs2Satz2und3 .gesundheitsdienste true ⟨2027, 1, 1⟩ = true ∧ giltTrotzAusnahme .paragraph8Abs2Satz2und3 .sozialeDienste false ⟨2027, 1, 1⟩ = false ∧
    giltTrotzAusnahme .paragraph8Abs2Satz1 .sozialeDienste true ⟨2027, 1, 1⟩ = false ∧ giltTrotzAusnahme .paragraph9 .sozialeDienste true ⟨2027, 1, 1⟩ = false ∧
    giltTrotzAusnahme .paragraph8Abs1und3 .liegenschaft true ⟨2027, 1, 1⟩ = false ∧ giltTrotzAusnahme .paragraph9 .haeufigeHauslieferung true ⟨2027, 1, 1⟩ = false := by
  decide

/-- Ohne die ausdrückliche Bestätigung der Zahlungspflicht bindet die Online-Bestellung nicht. -/
theorem ohne_bestaetigung_nicht_gebunden : onlineGebunden false = some false ∧ onlineGebunden true = none := by decide

/-- Erst Angebot und Annahme auf Datenträger binden. -/
theorem telefon_erst_mit_beiden :
    telefonGebunden false false = false ∧ telefonGebunden true false = false ∧ telefonGebunden false true = false ∧
    telefonGebunden true true = true := by decide

/-- Für den Rücktritt gibt das Gesetz keine Form vor. -/
theorem ruecktritt_formfrei : ruecktrittForm = .keine := rfl

/-- §§ 8 und 9 bei sozialen und Gesundheitsdiensten: Grenztag 1. Juli 2015. -/
theorem fagg_ausnahmen_grenztag :
    giltTrotzAusnahme .paragraph8Abs2Satz2und3 .sozialeDienste true ⟨2015, 6, 30⟩ = false ∧ giltTrotzAusnahme .paragraph8Abs2Satz2und3 .sozialeDienste true ⟨2015, 7, 1⟩ = true ∧
    giltTrotzAusnahme .paragraph8Abs2Satz2und3 .gesundheitsdienste true ⟨2015, 6, 30⟩ = false ∧ giltTrotzAusnahme .paragraph8Abs2Satz2und3 .gesundheitsdienste true ⟨2015, 7, 1⟩ = true := by
  decide

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): keine Überlebenden nach `fagg_ausnahmen_grenztag`. -/

end AustrianLawLean.FAGG.Formgebote
