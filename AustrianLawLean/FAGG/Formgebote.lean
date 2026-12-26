import AustrianLawLean.Grundlagen.Datum

/-!
# Form beim Online- und Telefongeschäft (§§ 8, 9 und 13 FAGG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (Gesetzesnummer `20008847`): § 8 (`NOR40279254`), § 9 (`NOR40192492`), § 13 (`NOR40162339`).

Zitate:
* **§ 8 Abs 2 FAGG:** „Der Unternehmer hat dafür zu sorgen, dass der Verbraucher bei der Bestellung ausdrücklich bestätigt, dass die Bestellung mit einer Zahlungsverpflichtung verbunden ist.“ und „Kommt der Unternehmer den Pflichten nach diesem Absatz nicht nach, so ist der Verbraucher an den Vertrag oder seine Vertragserklärung nicht gebunden.“
* **§ 9 Abs 2 FAGG:** „Bei einem Fernabsatzvertrag über eine Dienstleistung, der während eines vom Unternehmer eingeleiteten Anrufs ausgehandelt wurde, ist der Verbraucher erst gebunden, wenn der Unternehmer dem Verbraucher eine Bestätigung seines Vertragsanbots auf einem dauerhaften Datenträger zur Verfügung stellt und der Verbraucher dem Unternehmer hierauf eine schriftliche Erklärung über die Annahme dieses Anbots auf einem dauerhaften Datenträger übermittelt.“
* **§ 13 Abs 1 FAGG:** „Die Erklärung des Rücktritts ist an keine bestimmte Form gebunden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

‚Schriftliche Erklärung auf einem dauerhaften Datenträger‘ (§ 9 Abs 2) ist nicht die Unterschrift des § 886 ABGB; das
Modell liest sie als Text, etwa eine E-Mail (Lesart, keine Rechtsprechung abgefragt). Nicht modelliert: die
Ausnahmen vom Anwendungsbereich (§ 1) und die Rechtsfolge eines Vertrags, der auf andere Weise zustande kommt.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 9 Abs 2, 13 Abs 1 FAGG (Bestellknopf, Telefonvertrag, formloser Rücktritt) | `ohne_bestaetigung_nicht_gebunden`, `telefon_erst_mit_beiden`

/-! @nicht-modelliert 20008847/p8/abs1: Informationspflicht vor der Bestellung.
    @nicht-modelliert 20008847/p8/abs3: Angaben zu Lieferbeschränkungen und Zahlungsmitteln.
    @nicht-modelliert 20008847/p8/abs4: Geltung für weitere Verträge des § 1 Abs 2.
    @nicht-modelliert 20008847/p9/abs1: Offenlegung zu Beginn des Anrufs.
    @nicht-modelliert 20008847/p9/abs3: Geltung für weitere Verträge des § 1 Abs 2.
    @nicht-modelliert 20008847/p13/abs1/satz2: Muster-Widerrufsformular.
    @nicht-modelliert 20008847/p13/abs1/satz3: Fristwahrung durch Absenden, siehe `FAGG.Ruecktrittsfrist`.
    @nicht-modelliert 20008847/p13/abs2: Rücktritt über die Website. -/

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

/-- § 13 Abs 1 Satz 1: Der Rücktritt ist an keine bestimmte Form gebunden.
    @key 20008847/p13/abs1/satz1 -/
def ruecktrittForm : Formvorgabe := .keine

/-- Ohne die ausdrückliche Bestätigung der Zahlungspflicht bindet die Online-Bestellung nicht. -/
theorem ohne_bestaetigung_nicht_gebunden : onlineGebunden false = some false ∧ onlineGebunden true = none := by decide

/-- Erst Angebot und Annahme auf Datenträger binden. -/
theorem telefon_erst_mit_beiden :
    telefonGebunden false false = false ∧ telefonGebunden true false = false ∧ telefonGebunden false true = false ∧
    telefonGebunden true true = true := by decide

/-- Für den Rücktritt gibt das Gesetz keine Form vor. -/
theorem ruecktritt_formfrei : ruecktrittForm = .keine := rfl

end AustrianLawLean.FAGG.Formgebote
