import AustrianLawLean.UmgrStG.Einbringung
import AustrianLawLean.UmgrStG.Zusammenschluss
import AustrianLawLean.UmgrStG.Spaltung
import AustrianLawLean.UmgrStG.Umwandlung
import AustrianLawLean.UmgrStG.Grunderwerbsteuer
import AustrianLawLean.UmgrStG.Allgemein
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.UmwG.Umwandlung

/-!
# Fall: Die Bäckerei am Marktplatz (Einbringung, Umwandlung und Spaltung)

Der Fall ist frei erfunden (fiktiv); Personen, Firmen und Zahlen sind angenommen.

## Sachverhalt

Maria führt als Einzelunternehmerin eine Bäckerei mit zwei Filialen. Die Filiale „Süd“ ist ein Teilbetrieb mit eigener Bilanz: Buchwert 400 000 Euro, gemeiner Wert 1 000 000 Euro. Sie will ihn mit Einbringungsstichtag
31. Dezember 2025 und Vertrag vom 15. September 2026 in die neue „Süd Backwaren GmbH“ einbringen und dafür neue Anteile erhalten. Zum Teilbetrieb gehört das Gebäude der Filiale: Grundstückswert 400 000 Euro, gemeiner
Wert 1 000 000 Euro. Die Anmeldung zum Firmenbuch langt am 30. September 2026 ein. Hätte sie zusätzlich 300 000 Euro bar verlangt (der Gesamtnennbetrag der neuen Anteile beträgt 1 000 000 Euro; eine Zuzahlung ist nur zur Rundung und nur bis zehn Prozent zulässig), wäre die Einbringung im Modell nicht steuerneutral.

Marias Bruder Paul will mit ihr die zweite Filiale in eine offene Gesellschaft (Zusammenschluss) bringen. Marias Schwester Anna hält 95 000 von 100 000 Anteilen an der „Mühle Anna GmbH“ und will deren Unternehmen auf sich
übertragen (Umwandlung); angenommen, das Besteuerungsrecht Österreichs an den Anteilen entsteht erst durch die Umwandlung (Voraussetzung der Sondersteuer), beträgt der Unterschiedsbetrag für die Sondersteuer des § 9 Abs 1 Z 3 UmgrStG, die erst bei einer späteren Realisierung der Anteile anfällt, 1 500 000 Euro. Für die übrigen 5 % ist eine Barabfindung von 200 000 Euro zu zahlen; der Beschluss ist vom 1. Jänner 2026,
die Eintragung gilt am 11. Februar 2026 als bekannt gemacht, der Basiszinssatz beträgt 3 %.

Die Familiengesellschaft „Mehl Holding AG“ wird aufgespalten; ein Gesellschafter hat Anteile mit einem Buchwert von 1 000 000 Euro, die im Wertverhältnis 3 : 1 auf zwei neue Gesellschaften verteilt werden. Bei einer nicht
verhältniswahrenden Spaltung will ein Gesellschafter einem anderen 300 000 Euro zuzahlen, der Anteile im Wert von 900 000 Euro empfängt.

Bleibt die Einbringung steuerneutral, bei welcher Anmeldung wäre sie es nicht mehr, was kostet die Grunderwerbsteuer, wie hoch ist die Sondersteuer für Annas Umwandlung (bei späterer Realisierung der Anteile) und was ist die Zuzahlung?

## Was der Fall zeigt

* **Einbringung (`maria_einbringung`):** Mit Bilanz, positivem Verkehrswert am Stichtag und am Vertragstag, neuen Anteilen als Gegenleistung und rechtzeitiger Anmeldung ist sie anwendbar (§ 12, § 13 Abs 1, § 19 UmgrStG):
  keine stillen Reserven werden aufgedeckt, die Anschaffungskosten der neuen Anteile sind 400 000 Euro, in den Anteilen stecken 600 000 Euro stille Reserven. Mit einer Barzahlung von 300 000 Euro neben den Anteilen ist sie
  missglückt, und 600 000 Euro werden aufgedeckt.
* **Die Frist (`maria_frist`):** Die Meldung am 30. September 2026 wahrt die Frist von neun Monaten; am 1. Oktober 2026 wäre sie versäumt, mit der Meldung des Ersatzstichtags binnen neun Monaten nach dem Vertrag (hier bis 15. Juni 2027)
  gilt der Tag des Vertragsabschlusses als Stichtag (§ 13 Abs 1).
* **Grunderwerbsteuer (`maria_grunderwerbsteuer`):** Ohne Immobiliengesellschaft 0,5 % vom Grundstückswert: 2 000 Euro; wäre die „Süd Backwaren GmbH“ eine Immobiliengesellschaft mit nicht nahestehenden Gesellschaftern, wären es 3,5 % vom gemeinen
  Wert: 35 000 Euro (§ 4 Abs 4, § 7 Abs 1 Z 2 lit c GrEStG).
* **Zusammenschluss (`paul_zusammenschluss`):** Ein Teilbetrieb gegen Gesellschafterrechte ist anwendbar; ein Kapitalanteil allein nicht (§ 23 Abs 2), neben dem Teilbetrieb aber ja (VwGH Ra 2025/13/0080).
* **Umwandlung (`anna_umwandlung`):** 95 000 von 100 000 Anteilen sind mehr als neun Zehntel (§ 2 Abs 1 UmwG). Die Sondersteuer (unter der genannten Annahme) beträgt bei Stichtag 31. Dezember 2027 345 000 Euro, ab 1. Jänner 2028 350 000 Euro; die Zinsen der Barabfindung
  für die ersten 100 Tage betragen 2 739,72 Euro (§ 2 Abs 2 Z 3 UmwG).
* **Spaltung (`holding_spaltung`):** Der Buchwert der alten Anteile wird auf die neuen Anteile im Wertverhältnis verteilt: 750 000 und 250 000 Euro. Die Zuzahlung von 300 000 Euro bei 900 000 Euro empfangenen Anteilen ist nicht wesentlich, aber Veräußerungsentgelt
  (§ 37 Abs 4 UmgrStG).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Umgründungssteuergesetz § 9 (`NOR40241741`, ab 1. Jänner 2028 `NOR40279852`), § 12 (`NOR40254340`), § 13 (`NOR40254341`), § 19 (`NOR40254344`),
§ 23 (`NOR40072175`), § 32 (`NOR40254346`), § 37 (`NOR40254350`); Umwandlungsgesetz § 2 (`NOR40254320`); GrEStG § 4 (`NOR40273537`), § 7 (`NOR40273540`).

## Nicht modelliert

* Die Besteuerung der Gewinne aus der missglückten Einbringung bei Maria (Einkommensteuer, Tarif), der Basiszinssatz im Einzelfall, die Angemessenheit der Barabfindung, ein Praxisfall nach Rechtsprechung mit Zahlen
  (das RIS enthält dazu keinen gefestigten Rechtssatz mit Zahlen), der Umgründungsplan bei mehreren Umgründungen (§ 39) und der Missbrauch (§ 44).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Bäckerei am Marktplatz: Einbringung eines Teilbetriebs mit Frist und Ersatzstichtag, Grunderwerbsteuer, Zusammenschluss, Umwandlung auf die Hauptgesellschafterin mit Sondersteuer in zwei Fassungen, Spaltung mit Zuzahlung | `maria_einbringung`, `maria_frist`, `maria_grunderwerbsteuer`, `paul_zusammenschluss`, `anna_umwandlung`, `holding_spaltung`

namespace AustrianLawLean.Faelle.Umgruendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.UmgrStG

/-- Teil 1 (Marias Einbringung): Alle Voraussetzungen sind erfüllt; die Einbringung ist anwendbar, ohne Aufdeckung, die Anschaffungskosten sind 400 000 Euro und in den neuen Anteilen stecken 600 000 Euro stille Reserven.
    Mit 300 000 Euro Barzahlung neben den Anteilen (bei Nennbetrag 1 000 000 Euro) ist sie missglückt; 600 000 Euro werden aufgedeckt. -/
theorem maria_einbringung :
    Einbringung.pruefe ⟨.betriebOderTeilbetrieb true, true, true, 100000000, 100000000, .neueAnteile,
      Einbringung.stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 30⟩ none true⟩ = .anwendbar ∧
    Einbringung.aufdeckungsgewinn .anwendbar 40000000 100000000 = 0 ∧
    Einbringung.anschaffungskosten 40000000 0 = 40000000 ∧
    100000000 - Einbringung.anschaffungskosten 40000000 0 = 60000000 ∧
    Einbringung.pruefe ⟨.betriebOderTeilbetrieb true, true, true, 100000000, 100000000,
      .neueAnteileMitRundungszuzahlung 30000000 100000000, .gilt⟩ = .missglueckt .gegenleistungUnzulaessig ∧
    Einbringung.aufdeckungsgewinn (.missglueckt .gegenleistungUnzulaessig) 40000000 100000000 = 60000000 := by
  decide

/-- Teil 2 (die Frist): Meldung am 30. September 2026 wahrt den Stichtag; am 1. Oktober 2026 nicht, ohne Ersatzmeldung ist der Stichtag versäumt, mit Ersatzmeldung am 15. Juni 2027 gilt der Vertragsabschluss als Stichtag. -/
theorem maria_frist :
    Einbringung.stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 30⟩ none true = .gilt ∧
    Einbringung.stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ none true = .versaeumt ∧
    Einbringung.stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ (some ⟨2027, 6, 15⟩) true = .ersatzstichtag := by
  decide

/-- Teil 3 (Grunderwerbsteuer): Ohne Immobiliengesellschaft 2 000 Euro; mit Immobiliengesellschaft und nicht nahestehenden Gesellschaftern 35 000 Euro; mit nahestehenden Gesellschaftern wieder 2 000 Euro. -/
theorem maria_grunderwerbsteuer :
    Grunderwerbsteuer.steuer ⟨40000000, 100000000, .nein, false⟩ ⟨2026, 9, 30⟩ = some 200000 ∧
    Grunderwerbsteuer.steuer ⟨40000000, 100000000, .ja, false⟩ ⟨2026, 9, 30⟩ = some 3500000 ∧
    Grunderwerbsteuer.steuer ⟨40000000, 100000000, .ja, true⟩ ⟨2026, 9, 30⟩ = some 200000 := by
  decide

/-- Teil 4 (Pauls Zusammenschluss): Der Teilbetrieb gegen Gesellschafterrechte mit Bilanz und gültigem Stichtag ist anwendbar; ein Kapitalanteil von 100 Prozent allein nicht, neben dem Teilbetrieb aber schon (VwGH Ra 2025/13/0080);
    bei der Einbringung gilt derselbe Anteil als begünstigt. -/
theorem paul_zusammenschluss :
    Zusammenschluss.pruefe ⟨[.betriebOderTeilbetrieb true], true, true, true, .gilt⟩ = .anwendbar ∧
    Zusammenschluss.pruefe ⟨[.kapitalanteil 1000 true], true, true, true, .gilt⟩ = .nichtAnwendbar .vermoegenZaehltNicht ∧
    Zusammenschluss.pruefe ⟨[.betriebOderTeilbetrieb true, .kapitalanteil 1000 true], true, true, true, .gilt⟩ = .anwendbar ∧
    Einbringung.beguenstigt (.kapitalanteil 1000 true) = true := by
  decide

/-- Teil 5 (Annas Umwandlung): 95 000 von 100 000 Anteilen genügen für die Umwandlung auf den Hauptgesellschafter; die Sondersteuer beträgt bei Stichtag 31. Dezember 2027 345 000 Euro, ab 1. Jänner 2028 350 000 Euro; die Zinsen der Barabfindung
    von 200 000 Euro bei 3 % Basiszinssatz und 100 Tagen betragen abgerundet 2 739,72 Euro. -/
theorem anna_umwandlung :
    UmwG.Umwandlung.pruefe false 95000 0 100000 true false = some .moeglich ∧
    Umwandlung.massgeblich ⟨2027, 12, 31⟩ 150000000 = 34500000 ∧
    Umwandlung.massgeblich ⟨2028, 1, 1⟩ 150000000 = 35000000 ∧
    UmwG.Umwandlung.zinsen 20000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ = 273972 := by
  decide

/-- Teil 6 (Mehl Holding AG, Spaltung): Die Buchwerte werden im Wertverhältnis 3 : 1 verteilt (750 000 und 250 000 Euro); die Zuzahlung von 300 000 Euro bei 900 000 Euro empfangenem Anteilswert ist nicht wesentlich, aber Veräußerungsentgelt;
    300 000,01 Euro wären wesentlich. -/
theorem holding_spaltung :
    Spaltung.buchwertZuordnung 100000000 0 3 1 = (75000000, 25000000) ∧
    Spaltung.tauschBehandlung 30000000 90000000 = .zuzahlungIstVeraeusserungsentgelt ∧
    Spaltung.tauschBehandlung 30000001 90000000 = .veraeusserung := by
  decide

end AustrianLawLean.Faelle.Umgruendung
