import AustrianLawLean.Grundlagen.Datum

/-!
# Klage ohne Anwalt mündlich zu Protokoll (§ 434 ZPO, § 39 ASGG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Zivilprozessordnung (`10001699`): § 434 (`NOR40030263`),
§ 465 (`NOR40124568`), § 520 (`NOR40124574`); Arbeits- und Sozialgerichtsgesetz (`10000813`): § 39 (`NOR40124905`).

Zitate:
* **§ 434 Abs 1 ZPO:** „Die Klage, sowie alle außerhalb der mündlichen Verhandlung vorzubringenden Gesuche, Anträge und Mittheilungen können die Parteien, wenn sie nicht durch Rechtsanwalt vertreten sind, zu Protokoll anbringen.“
* **§ 39 Abs 2 Z 2 ASGG** (Auszug): „die Bestimmungen über die Möglichkeit des Anbringens zu Protokoll (§§ 434, ZPO)“
* **§ 465 ZPO:** „Die Berufung wird durch Überreichung eines vorbereitenden Schriftsatzes (Berufungsschrift) bei dem Processgerichte erster Instanz erhoben.“
* **§ 520 Abs 1 Satz 1 ZPO** (Auszug): „Der Recurs wird durch Überreichung eines Schriftsatzes (Recursschrift) bei dem Gerichte erhoben, dessen Beschluss angefochten wird“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Modelliert ist nur die Klage beim Bezirksgericht und vor dem Arbeits- und Sozialgericht; ob eine Partei zusätzlich
vertreten ist (ASGG: qualifizierte Person), ist nicht unterschieden. Rechtsmittel (Berufung, Rekurs) sind nicht
Gegenstand: §§ 465 und 520 ZPO nennen den Schriftsatz; Ausnahmen dazu sind nicht geprüft. Keine Rechtsprechung
abgefragt. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 434 ZPO, § 39 ASGG (Klage ohne Anwalt mündlich zu Protokoll) | `protokoll_nur_ohne_anwalt`

namespace AustrianLawLean.Formvorschriften.Protokollanbringen

/-- Das Gericht, bei dem geklagt wird. -/
inductive Gericht where
  | bezirksgericht
  | arbeitsSozialgericht
  deriving DecidableEq, Repr

/-- § 434 Abs 1 ZPO, § 39 Abs 2 Z 2 ASGG: Kann die Klage mündlich zu Protokoll angebracht werden? -/
def klageZuProtokoll (_ : Gericht) (durchRechtsanwaltVertreten : Bool) : Bool := !durchRechtsanwaltVertreten

/-- **Befund:** Zu Protokoll klagen kann nur, wer nicht durch einen Anwalt vertreten ist, an beiden Gerichten. -/
theorem protokoll_nur_ohne_anwalt :
    klageZuProtokoll .bezirksgericht false = true ∧ klageZuProtokoll .arbeitsSozialgericht false = true ∧
    klageZuProtokoll .bezirksgericht true = false ∧ klageZuProtokoll .arbeitsSozialgericht true = false := by decide

end AustrianLawLean.Formvorschriften.Protokollanbringen
