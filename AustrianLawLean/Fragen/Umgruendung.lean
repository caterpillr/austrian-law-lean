import AustrianLawLean.UmgrStG.Einbringung
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.UmgrStG.Umwandlung
import AustrianLawLean.UmgrStG.Grunderwerbsteuer
import AustrianLawLean.UmwG.Umwandlung
import AustrianLawLean.UmwG.Ablauf
import AustrianLawLean.UmwG.Errichtung

/-!
# Fragen: Umgründungen

Beispielfragen an die Module zum Umgründungssteuergesetz und zum Umwandlungsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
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
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 10, 1⟩, false⟩ = .nein ∧
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 9, 30⟩, false⟩ = .ja := by
  decide +kernel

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
    pruefe false 89000 0 100000 true false = some (.nichtMoeglich .wenigerAlsNeunZehntel) ∧ pruefe false 90000 0 100000 true false = some .moeglich := by
  decide

open AustrianLawLean.UmwG.Ablauf AustrianLawLean.Grundlagen.Fristende AustrianLawLean.ZPO.UebergangRegel in
/-- **Frage:** Unsere GmbH wurde auf den Mehrheitsgesellschafter umgewandelt, und ich habe dafür gestimmt. Jetzt finde ich meine Abfindung zu niedrig. Kann ich sie noch prüfen lassen? **Antwort:** Ja, wenn die Frist noch läuft. Auch wer zugestimmt hat, kann das Gericht
    anrufen (§ 2 Abs 3 Z 3 UmwG), aber nur einen Monat lang ab der Eintragung im Firmenbuch. Wurde am 2. März 2026 eingetragen, muss der Antrag am 2. April 2026 bei Gericht sein. Haben Sie schriftlich verzichtet, geht es nicht mehr. -/
theorem frage_umwandlung_abfindung_pruefen :
    antragUeberpruefung (.gesellschafter true) false = .besteht ∧ antragUeberpruefung (.gesellschafter true) true = .ausgeschlossen ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 3) (kt 2026 4 3) true = some .nein := by
  decide +kernel

open AustrianLawLean.UmwG.Ablauf in
/-- **Frage:** Die Umwandlung unserer GmbH ist schon im Firmenbuch eingetragen. Der Beschluss war aber fehlerhaft. Kann ich sie noch rückgängig machen lassen? **Antwort:** Nein, nach der Eintragung ist das ausgeschlossen, auch bei schweren Fehlern
    (OGH 6 Ob 210/19d). Schadenersatz bleibt möglich. Die Abfindung können Sie nur binnen eines Monats prüfen lassen. Offen lässt der OGH, was bei einem Beschluss gilt, der auf einer Straftat beruht. -/
theorem frage_umwandlung_rueckgaengig :
    klageNachEintragung ⟨2026, 3, 3⟩ .rechtsprechung true = some .ausgeschlossen ∧ antragUeberpruefung (.gesellschafter false) false = .besteht ∧ verweisung .aktg226bis232 = .besteht := by
  decide

open AustrianLawLean.UmwG.Umwandlung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Die Umwandlung wurde am 2. März 2026 ins Firmenbuch eingetragen. Wann bekomme ich meine Abfindung, und wie lange kann ich sie einklagen? **Antwort:** Fällig ist sie zwei Monate später, am 2. Mai 2026 (§ 2 Abs 2 Z 3 UmwG). Zinsen gibt es
    ab dem Tag nach dem Beschluss. Einklagen können Sie sie in der Regel bis 2. Mai 2029, danach ist sie verjährt. -/
theorem frage_umwandlung_abfindung_faellig :
    faelligkeit ⟨2026, 3, 2⟩ = ⟨2026, 5, 2⟩ ∧ 0 < zinsen 1000000 153 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 2⟩ false = some .nein ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 3⟩ false = some .ja := by
  decide +kernel

open AustrianLawLean.UmwG.Errichtung AustrianLawLean.Grundlagen.Fristende AustrianLawLean.ZPO.UebergangRegel in
/-- **Frage:** Uns gehört eine GmbH zu 60 und 40 Prozent. Ich will sie in eine KG umwandeln, mein Partner war bei der Abstimmung nicht dabei. Geht das ohne ihn? **Antwort:** Nein, weil niemand neun Zehntel hält, müssen alle zustimmen
    (§ 5 Abs 2 UmwG). Er kann das drei Monate lang nachholen, mit beglaubigter Unterschrift. -/
theorem frage_umwandlung_kg_zustimmung :
    genugZustimmung 60 0 100 60 = some false ∧ genugZustimmung 60 0 100 100 = some true ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 4 30) (kt 2026 4 30) true = some .ja ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 4 30) (kt 2026 4 30) false = some .nein ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 5 5) (kt 2026 5 5) true = some .nein := by
  decide +kernel

open AustrianLawLean.UmwG.Errichtung in
/-- **Frage:** Ich bin alleiniger Gesellschafter einer GmbH mit 35 000 Euro Stammkapital und will sie in eine KG umwandeln. Kann ich die Einlage dabei auf 10 000 Euro senken? **Antwort:** Nein, nach der Rechtsprechung müssen die Einlagen so hoch sein wie
    das Stammkapital (OGH 6 Ob 235/07p). Die Erläuterungen zum Gesetz sehen das anders. Außerdem brauchen Sie mindestens einen weiteren Gesellschafter; er darf höchstens ein Zehntel bekommen. -/
theorem frage_umwandlung_kg_einlage :
    einlagenGenuegen .rechtsprechung 3500000 1000000 = .nein ∧ einlagenGenuegen .materialien 3500000 1000000 = .ja ∧
    personenzahlGenuegt 1 0 = false ∧ personenzahlGenuegt 1 1 = true ∧
    UmwG.Umwandlung.personengesellschaftZulaessig 100 90 10 = some true ∧ UmwG.Umwandlung.personengesellschaftZulaessig 100 89 11 = some false := by
  decide

end AustrianLawLean.Fragen.Umgruendung
