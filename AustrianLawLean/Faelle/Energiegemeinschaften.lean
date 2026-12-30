import AustrianLawLean.EAG.Gemeinschaft
import AustrianLawLean.EAG.Marktpraemie
import AustrianLawLean.EAG.Foerdermittel
import AustrianLawLean.EAG.Herkunftsnachweis
import AustrianLawLean.EAG.Steuerfolgen
import AustrianLawLean.EAG.Strafen

/-!
# Fall: Die Energiegemeinschaft „Sonnenstrom Hinterbach“

**Fiktiver Fall.** Alle Personen, Vereine, Unternehmen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.

## Sachverhalt

Der Verein „Sonnenstrom Hinterbach“ (ohne Gewinnzweck, die Satzung hält das fest) will eine Erneuerbare-Energie-Gemeinschaft betreiben. Mitglieder sind
40 Haushalte, die Gemeinde und eine Bäckerei (kleines Unternehmen, die Teilnahme ist nicht ihre Haupttätigkeit). Ein Möbelhandel mit 600
Beschäftigten (Großunternehmen) möchte ebenfalls beitreten. Die Gemeinschaft betreibt eine Photovoltaikanlage mit 80 kWp auf dem Dach der Turnhalle. Im Jahr 2026 hat
sie 85 000 kWh erzeugt, die Mitglieder haben davon 60 000 kWh selbst verbraucht oder zugeordnet bekommen, und 30 000 kWh hat die Gemeinschaft
vermarktet und eingespeist. Der anzulegende Wert beträgt 10 Cent je kWh (1 000 Hundertstel Cent), der Referenzmarktwert im Monat Mai 7 Cent
(700 Hundertstel Cent), im Monat Juli 11,5 Cent (1 150 Hundertstel Cent). Die erzeugte Energie vom 20. Juni 2026 wird mit einem Herkunftsnachweis
bestätigt. Ein Mitglied, Herr Berger (Haushalt, kein Befreiungsgrund), zahlt Erneuerbaren-Förderpauschale und Förderbeitrag von insgesamt 79,02 Euro im Jahr 2026
bei einem Haushalts-Nettoeinkommen unter dem Richtsatz. Frau Weber (Mitglied) hat am 12. Februar 2026 Module für eine 6-kWp-Anlage auf ihrem Wohnhaus um
6 000 Euro Entgelt gekauft und liefern lassen (Vertrag am selben Tag); sie speist 4 500 kWh im Jahr ein.

Fragen: Darf der Möbelhandel beitreten, und ist die Gemeinschaft mit den bisherigen Mitgliedern zulässig? Für wie viele kWh bekommt sie die Förderung, und wie hoch ist die
Marktprämie im Mai und im Juli? Wie lange gilt der Herkunftsnachweis? Was zahlt Herr Berger? Was ist mit Frau Webers Umsatzsteuer und Einkommensteuer?

## Was der Fall zeigt

* **Die Gemeinschaft ist zulässig, der Möbelhandel kann nicht beitreten (`gemeinschaft_zulaessig`, `moebelhandel_nicht`):** Haushalte, Gemeinde und kleines
  Unternehmen (Teilnahme nicht Haupttätigkeit) sind zulässig, die Rechtsform ist ein Verein; ein Großunternehmen als Mitglied ist nie zulässig (§ 79 Abs 2 EAG).
* **Gefördert werden 25 000 kWh (`foerdermenge_2026`):** Der unverbrauchte Rest der Erzeugung (85 000 minus 60 000 kWh) beträgt 25 000 kWh, die Hälfte der
  Erzeugung 42 500 kWh; eingespeist wurden 30 000 kWh: das Minimum ist 25 000 kWh (§ 80 Abs 2 EAG).
* **Mai: Marktprämie, Juli: null (`praemie_mai_juli`):** Im Mai liegt der Referenzmarktwert unter dem anzulegenden Wert: 300 Hundertstel Cent je kWh; im Juli darüber: bei einer
  kleinen Anlage (Photovoltaik unter 5 MW) wird der Wert mit null festgesetzt (§ 11 Abs 5 EAG); eine Rückvergütung gibt es nur bei großen Anlagen. Für 25 000 kWh im Mai
  wären das 7 500 000 Hundertstel Cent, also 750 Euro.
* **Der Herkunftsnachweis gilt bis 19. Juni 2027 (`herkunftsnachweis_gueltig`):** Zwölf Monate ab der Erzeugung am 20. Juni 2026 (§ 83 Abs 2 EAG).
* **Herr Berger zahlt 75 Euro (`berger_zahlt`):** Als Haushalt mit gedeckeltem Betrag zahlt er höchstens 75 Euro; 4,02 Euro tragen die übrigen Verbraucher an der
  Netzebene 7 (§ 72a Abs 1 und 4 EAG).
* **Frau Weber: 20 Prozent Umsatzsteuer, Einspeisung steuerfrei (`weber_steuer`):** Die Lieferung am 12. Februar 2026 liegt nach dem Zeitraum des Nullsteuersatzes
  (§ 28 Abs 62 UStG): Steuer 20 Prozent von 6 000 Euro, also 1 200 Euro. Die Einkünfte aus der Einspeisung von 4 500 kWh sind nach § 3 Abs 1 Z 39 EStG
  befreit (natürliche Person, 6 kWp, bis 12 500 kWh); über 12 500 kWh bliebe nach dem PV-Erlass des BMF (ein Erlass, der die Gerichte nicht bindet) ein Freibetrag, siehe `EAG.Steuerfolgen`.
* **Eine fehlende Registrierung ist ohne Mahnung nach § 98 nicht strafbar (`ohne_mahnung_keine_strafe`):** Hätte der Verein die Registrierung in der
  Herkunftsnachweisdatenbank unterlassen, wäre das nach § 98 Abs 3 Z 2 EAG ohne vorangegangene Mahnung der Regulierungsbehörde nicht strafbar; die Pflicht
  zur Registrierung (§ 81 Abs 2 EAG) bestünde trotzdem, andere Strafbestimmungen sind nicht geprüft.

## Verwendete Normen

RIS, Stand 30. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: EAG § 5 (`NOR40283079`), § 11 (`NOR40249497`), § 72
(`NOR40259306`), § 72a (`NOR40259307`), § 73 (`NOR40259295`), § 79 (`NOR40242346`), § 80 (`NOR40236734`), § 82 (`NOR40249534`), § 83 (`NOR40236737`), § 98 (`NOR40236752`);
EStG 1988 § 3 (`NOR40275479`); UStG 1994 § 28 (`NOR40279898`).

## Nicht modelliert

* Die Beitrittsverfahren, die Satzung im Einzelnen und die Zuordnung der Mitglieder zu den Zählpunkten; die Messdaten der Viertelstunden.
* Die Bemessung der Marktprämie je Monat (Mengen je Viertelstunde, negative Stunden); die Akontierung mit Ausgleich bis 31. März des Folgejahres gibt es nur bei Biomasse und Biogas.
* Die Sonderfälle des Mehrfachbezugs der Förderung, Netzentgelte und Abgaben der Gemeinschaft, Ertragsteuern des Vereins.
* Die Einkommensteuer von Frau Weber im Übrigen: der Überschuss, die Zuordnung der Anlage; die Umsatzsteuer der Gemeinschaft selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Energiegemeinschaft „Sonnenstrom Hinterbach“ (EAG §§ 11, 72a, 79, 80, 83, 98; EStG § 3 Z 39; UStG § 28 Abs 62) | `gemeinschaft_zulaessig`, `moebelhandel_nicht`, `foerdermenge_2026`, `praemie_mai_juli`, `herkunftsnachweis_gueltig`, `berger_zahlt`, `weber_steuer`, `ohne_mahnung_keine_strafe`

namespace AustrianLawLean.Faelle.Energiegemeinschaften

open Grundlagen
open EAG

/-- Die Gemeinschaft: 40 Haushalte (hier eine natürliche Person je Art), die Gemeinde und die Bäckerei, als Verein ohne Gewinnzweck. -/
def verein : Gemeinschaft.Gemeinschaft :=
  { mitglieder := [.natuerlichePerson, .gemeinde, .kmu false], form := .verein, hauptzweckGewinn := false,
    formSchliesstGewinnAus := true, satzungHaeltFest := true }

/-- Die Gemeinschaft ist zulässig; mit dem Möbelhandel (Großunternehmen) als Mitglied wäre sie es nie. -/
theorem gemeinschaft_zulaessig :
    Gemeinschaft.pruefe verein = .zulaessig := by
  decide

theorem moebelhandel_nicht :
    Gemeinschaft.pruefe { verein with mitglieder := verein.mitglieder ++ [.grossunternehmen] } = .unzulaessigesMitglied := by
  decide

/-- Gefördert werden 25 000 kWh. -/
theorem foerdermenge_2026 :
    Gemeinschaft.foerdermenge 85000 60000 30000 = 25000 := by
  decide

/-- Marktprämie im Mai 300 Hundertstel Cent je kWh (für 25 000 kWh: 7 500 000 Hundertstel Cent, 750 Euro); im Juli bei der kleinen Anlage null gesetzt. -/
theorem praemie_mai_juli :
    Marktpraemie.ergebnis .photovoltaik 80000 1000 700 = .praemie 300 ∧
    Marktpraemie.betragHCent 25000 (Marktpraemie.ergebnis .photovoltaik 80000 1000 700) = 7500000 ∧
    Marktpraemie.ergebnis .photovoltaik 80000 1000 1150 = .nullGesetzt := by
  decide

/-- Der Herkunftsnachweis für den 20. Juni 2026 gilt noch am 19. Juni 2027, am 20. Juni 2027 nicht mehr. -/
theorem herkunftsnachweis_gueltig :
    Herkunftsnachweis.gueltigAm ⟨2026, 6, 20⟩ ⟨2027, 6, 19⟩ = true ∧
    Herkunftsnachweis.gueltigAm ⟨2026, 6, 20⟩ ⟨2027, 6, 20⟩ = false := by
  decide

/-- Herr Berger zahlt 7 500 Cent; 402 Cent tragen die übrigen Verbraucher an der Netzebene 7. -/
theorem berger_zahlt :
    Foerdermittel.zuEntrichtenCent false true 7902 = 7500 ∧ (Foerdermittel.verteilung 7902).verbraucherNetzebene7 = 402 := by
  decide

/-- Die Leistung an Frau Weber: Lieferung und Vertrag am 12. Februar 2026, 6 kWp, Wohnhaus, Betreiberin. -/
def weberLeistung : Steuerfolgen.Leistung :=
  { ausfuehrung := ⟨2026, 2, 12⟩, vertrag := ⟨2026, 2, 12⟩, anBetreiber := true, engpassWp := 6000,
    nutzung := .wohnzwecke, standort := .aufGebaeude, zuschussAntragBis2023 := false, vor2024InBetrieb := false }

/-- Frau Weber: 20 Prozent Umsatzsteuer, das sind 120 000 Cent auf 600 000 Cent; die Einspeisung von 4 500 kWh ist befreit. -/
theorem weber_steuer :
    Steuerfolgen.satz weberLeistung = .paragraf10 ∧ Steuerfolgen.steuerCent weberLeistung 600000 = 120000 ∧
    Steuerfolgen.einspeisung true 6000 6000 4500 = .voll := by
  decide

/-- Hätte der Verein die Registrierung in der Herkunftsnachweisdatenbank unterlassen, wäre das ohne Mahnung nach § 98 nicht strafbar. -/
theorem ohne_mahnung_keine_strafe :
    Strafen.folge (.registrierung false) false = .keineStrafe := by
  decide

end AustrianLawLean.Faelle.Energiegemeinschaften
