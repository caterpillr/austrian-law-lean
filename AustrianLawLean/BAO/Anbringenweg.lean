import AustrianLawLean.Grundlagen.Datum

/-!
# Eingaben an die Abgabenbehörde: schriftlich, E-Mail zählt nicht (§§ 85 und 86a BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 85 (`NOR40104644`), § 86a (`NOR40254846`).

Zitate:
* **§ 85 Abs 1 BAO:** „Anbringen zur Geltendmachung von Rechten oder zur Erfüllung von Verpflichtungen (insbesondere Erklärungen, Anträge, Beantwortungen von Bedenkenvorhalten, Rechtsmittel) sind vorbehaltlich der Bestimmungen des Abs. 3 schriftlich einzureichen (Eingaben).“
* **§ 86a Abs 1 BAO:** „Anbringen können im Wege automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise eingereicht werden, soweit es durch Verordnung des Bundesministers für Finanzen zugelassen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "BAO §86a" --suchworte "E-Mail" --gericht Vwgh` (14 Treffer, die
ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen vier Treffer und andere Gerichte.
* **VwGH Ra 2015/15/0007** (27. 4. 2017): »Da § 85 und § 86a BAO und die auf Grund § 86a BAO ergangenen Verordnungen die Einbringung von Anbringen mittels E-Mail nicht vorsehen, kommt einer E-Mail die Eigenschaft einer Eingabe auch dann nicht zu, wenn das Finanzamt ein derartiges Anbringen (zunächst) in Bearbeitung nimmt«
* **VwGH Ra 2023/16/0016** (17. 4. 2023): Außer der Abgabe persönlich oder durch die Post ist nur, was die FinanzOnline-Verordnung und die Telekopie-Verordnung zulassen; »Einer E-Mail kommt die Eigenschaft eines Anbringens oder einer Eingabe nicht zu«

## Lesart

Welche elektronischen Wege die Verordnungen zulassen, ist nicht gelesen; das Modell kennt nur Post, persönliche
Abgabe, FinanzOnline und Telefax (nach der Rechtsprechung) und die E-Mail. Mündliche Anbringen (§ 85 Abs 3) sind
nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85 Abs 1, 86a BAO, VwGH Ra 2015/15/0007 (E-Mail ist keine Eingabe) | `email_keine_eingabe`

/-! @nicht-modelliert 10003940/p85/abs2: Mängelbehebung.
    @nicht-modelliert 10003940/p85/abs3: mündliche Anbringen.
    @nicht-modelliert 10003940/p85/abs4: Vollmacht.
    @nicht-modelliert 10003940/p85/abs5: Übersetzungen.
    @nicht-modelliert 10003940/p86a/abs1/satz2: Übermittlungsstellen.
    @nicht-modelliert 10003940/p86a/abs1/satz3: Unterschrift bei zugelassenen Wegen.
    @nicht-modelliert 10003940/p86a/abs1/satz4: unterschriebene Bestätigung.
    @nicht-modelliert 10003940/p86a/abs2: Verordnungsermächtigung.
    @nicht-modelliert 10003940/p86a/abs3: Online-Identifikation. -/

namespace AustrianLawLean.BAO.Anbringenweg

/-- Der Weg, auf dem ein Anbringen an die Abgabenbehörde gelangt. -/
inductive Weg where
  | postOderPersoenlich
  | finanzOnline
  | telefax
  | email
  deriving DecidableEq, Repr

/-- § 85 Abs 1, § 86a Abs 1 Satz 1 mit den Verordnungen: Ist es eine Eingabe? FinanzOnline und Telefax sind nach der
    Rechtsprechung durch Verordnung zugelassen, die E-Mail ist es nicht (VwGH Ra 2015/15/0007).
    @key 10003940/p85/abs1
    @key 10003940/p86a/abs1/satz1 -/
def istEingabe : Weg → Bool
  | .postOderPersoenlich | .finanzOnline | .telefax => true
  | .email => false

/-- Die E-Mail ist keine Eingabe, die anderen Wege schon. -/
theorem email_keine_eingabe :
    istEingabe .email = false ∧ istEingabe .finanzOnline = true ∧ istEingabe .postOderPersoenlich = true ∧
    istEingabe .telefax = true := by decide

end AustrianLawLean.BAO.Anbringenweg
