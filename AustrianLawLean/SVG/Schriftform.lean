import AustrianLawLean.Grundlagen.Datum

/-!
# Elektronische Signatur und Schriftform (§ 4 Signatur- und Vertrauensdienstegesetz)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Signatur- und Vertrauensdienstegesetz (Gesetzesnummer `20009585`): § 4 (`NOR40184733`).

Zitate:
* **§ 4 Abs 1 SVG:** „Eine qualifizierte elektronische Signatur erfüllt das rechtliche Erfordernis der Schriftlichkeit im Sinne des § 886 ABGB. Andere gesetzliche Formerfordernisse, insbesondere solche, die die Beiziehung eines Notars oder eines Rechtsanwalts vorsehen, sowie vertragliche Vereinbarungen über die Form bleiben unberührt.“
* **§ 4 Abs 2 SVG:** „Letztwillige Verfügungen können in elektronischer Form nicht wirksam errichtet werden.“ und „Folgende Willenserklärungen können nur dann in elektronischer Form wirksam abgefasst werden, wenn das Dokument über die Erklärung die Bestätigung eines Notars oder eines Rechtsanwalts enthält, dass er den Signator über die Rechtsfolgen seiner Signatur aufgeklärt hat:“
  * Z 1: „Willenserklärungen des Familien- und Erbrechts, die an die Schriftform oder ein strengeres Formerfordernis gebunden sind;“
  * Z 2: „eine Bürgschaftserklärung (§ 1346 Abs. 2 ABGB), die von Personen außerhalb ihrer gewerblichen, geschäftlichen oder beruflichen Tätigkeit abgegeben wird.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Die Funktion sagt nur, ob die qualifizierte elektronische Signatur die Schriftlichkeit (§ 886 ABGB) erfüllt. Ein
Geschäft, das mehr verlangt (Notar, eigenhändig), ist damit nicht erfüllt (Abs 1 Satz 2). Keine Rechtsprechung
abgefragt. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Signatur- und Vertrauensdienstegesetz (qualifizierte Signatur statt Unterschrift, Ausnahmen) | `testament_nie_elektronisch`, `buergschaft_privat_nur_mit_bestaetigung`

/-! @nicht-modelliert 20009585/p4/abs1/satz2: andere Formerfordernisse (Notar, Rechtsanwalt, Vertrag) bleiben unberührt.
    @nicht-modelliert 20009585/p4/abs3: Vertragsklauseln zwischen Unternehmen und Verbrauchern über die Form von Anzeigen. -/

namespace AustrianLawLean.SVG.Schriftform

/-- Die Erklärung, die elektronisch abgegeben werden soll. -/
inductive Erklaerung where
  /-- Eine letztwillige Verfügung (Testament). -/
  | letztwillig
  /-- Eine Erklärung des Familien- oder Erbrechts, die Schriftform oder mehr verlangt. -/
  | familienErbrechtFormgebunden
  /-- Eine Bürgschaftserklärung außerhalb der gewerblichen, geschäftlichen oder beruflichen Tätigkeit. -/
  | buergschaftPrivat
  /-- Jede andere Erklärung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 1 und Abs 2: Erfüllt die qualifizierte elektronische Signatur die Schriftlichkeit? `bestaetigt`: Das
    Dokument enthält die Bestätigung eines Notars oder Rechtsanwalts, dass über die Folgen der Signatur aufgeklärt wurde.
    @key 20009585/p4/abs1/satz1
    @key 20009585/p4/abs2 -/
def signaturGenuegt : Erklaerung → (bestaetigt : Bool) → Bool
  | .letztwillig, _ => false
  | .familienErbrechtFormgebunden, b => b
  | .buergschaftPrivat, b => b
  | .andere, _ => true

/-- Ein Testament kann elektronisch nie wirksam errichtet werden, auch nicht mit Bestätigung. -/
theorem testament_nie_elektronisch (b : Bool) : signaturGenuegt .letztwillig b = false := rfl

/-- Die private Bürgschaft und die formgebundene Erklärung des Familien- oder Erbrechts brauchen die Bestätigung. -/
theorem buergschaft_privat_nur_mit_bestaetigung :
    signaturGenuegt .buergschaftPrivat false = false ∧ signaturGenuegt .buergschaftPrivat true = true ∧
    signaturGenuegt .familienErbrechtFormgebunden false = false ∧ signaturGenuegt .familienErbrechtFormgebunden true = true := by
  decide

/-- Für alle übrigen Erklärungen genügt die qualifizierte Signatur. -/
theorem sonst_genuegt (b : Bool) : signaturGenuegt .andere b = true := rfl

end AustrianLawLean.SVG.Schriftform
