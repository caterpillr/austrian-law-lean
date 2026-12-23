import AustrianLawLean.UmgrStG.Einbringung
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.UmgrStG.Umwandlung
import AustrianLawLean.UmgrStG.Grunderwerbsteuer
import AustrianLawLean.UmwG.Umwandlung

/-!
# Fragen: Umgründungen

Beispielfragen an die Module von AP 144 (Umgründungssteuergesetz und Umwandlungsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Umgruendung

open AustrianLawLean.UmgrStG.Einbringung in
/-- **Frage:** Ich bringe meinen Teilbetrieb (Buchwert 400 000 Euro, gemeiner Wert 1 000 000 Euro) in eine neue GmbH ein und bekomme neben den neuen Anteilen 300 000 Euro bar; der Gesamtnennbetrag der neuen Anteile beträgt 1 000 000 Euro. Bleibt die Einbringung
    steuerneutral? **Antwort:** Nein, neben den Anteilen ist nur eine Zuzahlung zur Rundung auf volle Beteiligungsprozentsätze und nur bis zu zehn Prozent des Gesamtnennbetrags der neuen Anteile zulässig (§ 19 Abs 2 Z 3 UmgrStG); hier sind es 300 000 Euro,
    also dreißig Prozent. Die Einbringung ist dann im Modell „missglückt“ (Lesart: die ganze Einbringung, nicht nur der Mehrbetrag), die stillen Reserven von 600 000 Euro werden aufgedeckt. -/
theorem frage_barzahlung_neben_anteilen :
    pruefe ⟨.betriebOderTeilbetrieb true, true, true, 100000000, 100000000, .neueAnteileMitRundungszuzahlung 30000000 100000000, .gilt⟩ =
      .missglueckt .gegenleistungUnzulaessig ∧
    aufdeckungsgewinn (.missglueckt .gegenleistungUnzulaessig) 40000000 100000000 = 60000000 := by
  decide

open AustrianLawLean.UmgrStG.Gesellschaftsrecht in
/-- **Frage:** Die Schlussbilanz für meine Verschmelzung ist auf den 31. Dezember 2025 aufgestellt; die Anmeldung zum Firmenbuch langt am 1. Oktober 2026 ein. Ist die Frist eingehalten? **Antwort:** Nein, die
    Schlussbilanz darf höchstens neun Monate vor der Anmeldung liegen (§ 220 Abs 3 AktG); das Fristende war der 30. September 2026. Am 30. September 2026 wäre die Anmeldung rechtzeitig gewesen. -/
theorem frage_verschmelzung_frist :
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 10, 1⟩, false⟩ = false ∧
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 9, 30⟩, false⟩ = true := by
  decide

open AustrianLawLean.UmgrStG.Umwandlung in
/-- **Frage:** Ich wandle meine GmbH in ein Unternehmen um; das Besteuerungsrecht Österreichs an den Anteilen entsteht erst durch die Umwandlung, ich bin die natürliche Person als Rechtsnachfolgerin, und der Unterschiedsbetrag für die Sondersteuer des § 9 Abs 1 Z 3 UmgrStG beträgt 1 500 000 Euro. Wird die Steuer bei der späteren Realisierung der Anteile mit Umwandlungsstichtag 1. Jänner 2028
    höher als mit Stichtag 31. Dezember 2027? **Antwort:** Ja, nach der Fassung ab 1. Jänner 2028 (3. Teil Z 42 UmgrStG: Stichtag nach dem 31. Dezember 2027) sind es 23 % bis 1 000 000 Euro und 24 % darüber, zusammen 350 000 Euro;
    bis 31. Dezember 2027 sind es 23 %, also 345 000 Euro. Der Unterschied beträgt 5 000 Euro. -/
theorem frage_sondersteuer_stichtag :
    massgeblich ⟨2027, 12, 31⟩ 150000000 = 34500000 ∧ massgeblich ⟨2028, 1, 1⟩ 150000000 = 35000000 := by
  decide

open AustrianLawLean.UmgrStG.Grunderwerbsteuer in
/-- **Frage:** Ich bringe ein Zinshaus (Grundstückswert 400 000 Euro, gemeiner Wert 1 000 000 Euro) in eine Gesellschaft ein, deren Schwerpunkt die Vermietung von Grundstücken ist; die Gesellschafter sind keine
    Angehörigen. Zahle ich nur 0,5 Prozent Grunderwerbsteuer vom Grundstückswert? **Antwort:** Nein, bei einer Immobiliengesellschaft wird vom gemeinen Wert mit 3,5 % gerechnet (§ 4 Abs 4, § 7 Abs 1 Z 2 lit c
    GrEStG, über § 22 Abs 5 UmgrStG): 35 000 Euro statt 2 000 Euro. Gehören alle Gesellschafter zum Personenkreis des § 26a Abs 1 Z 1 GGG (Angehörige), sind es 2 000 Euro. -/
theorem frage_zinshaus_immobiliengesellschaft :
    steuer ⟨40000000, 100000000, .ja, false⟩ ⟨2026, 3, 1⟩ = some 3500000 ∧
    steuer ⟨40000000, 100000000, .ja, true⟩ ⟨2026, 3, 1⟩ = some 200000 := by
  decide

open AustrianLawLean.UmwG.Umwandlung in
/-- **Frage:** Eine Gesellschafterin hält 89 000 von 100 000 Anteilen an einer GmbH. Kann die Generalversammlung die Umwandlung durch Übertragung des Unternehmens auf sie beschließen? **Antwort:** Nein, der
    Hauptgesellschafter muss Anteilsrechte an mindestens neun Zehnteln halten (§ 2 Abs 1 UmwG); 90 000 Anteile genügen, 89 000 nicht. -/
theorem frage_hauptgesellschafter :
    pruefe 89000 100000 true false = .nichtMoeglich .wenigerAlsNeunZehntel ∧ pruefe 90000 100000 true false = .moeglich := by
  decide

end AustrianLawLean.Fragen.Umgruendung
