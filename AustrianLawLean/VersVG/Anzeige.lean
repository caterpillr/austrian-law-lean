import AustrianLawLean.Grundlagen.Meldefrist

/-!
# VersVG: Anzeige des Versicherungsfalls (§ 33)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. VersVG § 33 (`NOR12026448`). Gesetzesnummer `10001979`.

Zitate:
* **§ 33 Abs 1 VersVG** (`NOR12026448`): „Der Versicherungsnehmer hat den Eintritt des Versicherungsfalles, nachdem er von ihm
  Kenntnis erlangt hat, unverzüglich dem Versicherer anzuzeigen.“
* **§ 33 Abs 2 VersVG** (`NOR12026448`): „Auf eine Vereinbarung, nach welcher der Versicherer von der Verpflichtung zur
  Leistung frei sein soll, wenn der Pflicht zur Anzeige des Versicherungsfalles nicht genügt wird, kann sich der Versicherer
  nicht berufen, sofern er in anderer Weise von dem Eintritt des Versicherungsfalles rechtzeitig Kenntnis erlangt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt; das Modul setzt den Wortlaut um.

## Befunde

* **Befund:** Den Schaden meldet man, sobald man davon weiß, unverzüglich; weiß der Versicherer rechtzeitig auf anderem Weg
  davon, kann er sich auf eine vereinbarte Leistungsfreiheit nicht berufen (`leistungsfreiheit_beispiele`).

## Nicht modelliert

* Die Folgen der Verletzung im Übrigen und vertragliche Obliegenheiten (`VersVG.Obliegenheit`).

## Stellen

Nur die genannten Regeln sind modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 VersVG | `versicherungsfall_unverzueglich`, `leistungsfreiheit_beispiele`

namespace AustrianLawLean.VersVG.Anzeige

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 33 Abs 1: Frist der Anzeige nach Kenntnis vom Versicherungsfall.
    @key p33/abs1 -/
def anzeigeFrist : Meldefrist := .unverzueglich

/-- § 33 Abs 2: Kann sich der Versicherer auf eine vereinbarte Leistungsfreiheit wegen unterbliebener Anzeige berufen?
    `nein`, wenn er anders rechtzeitig Kenntnis erlangt hat (mehr sagt Abs 2 nicht).
    @key p33/abs2 -/
def berufungAusgeschlossen (andersRechtzeitigBekannt : Bool) : Bool := andersRechtzeitigBekannt

theorem versicherungsfall_unverzueglich : anzeigeFrist = .unverzueglich := by decide

theorem leistungsfreiheit_beispiele :
    berufungAusgeschlossen true = true ∧ berufungAusgeschlossen false = false := by decide

end AustrianLawLean.VersVG.Anzeige
