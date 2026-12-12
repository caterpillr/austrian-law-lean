import AustrianLawLean.MinStG.Agrardiesel
import AustrianLawLean.MinStG.Steuerschuld
import AustrianLawLean.NEHG.Entlastung
import AustrianLawLean.NEHG.Inverkehrbringen
import AustrianLawLean.NEHG.Literpreis
import AustrianLawLean.NEHG.Preis

/-!
# Fragen: Kraftstoff, Mineralölsteuer und CO2-Preis

Beispielfragen an die Module `MinStG.Steuersaetze`, `MinStG.Steuerschuld`, `MinStG.Agrardiesel`, `NEHG.Preis`,
`NEHG.Inverkehrbringen`, `NEHG.Entlastung` und `NEHG.Literpreis` (AP 115). Die Antworten gelten im Modell (siehe Dateikopf der
Module); Stand: geltende Fassung vom 7. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kraftstoff

/-! ## Kraftstoff: Steuer, CO2-Preis und Entlastungen -/

open MinStG.Steuerschuld in
/-- **Frage:** Ich tanke Diesel an einer Tankstelle in Österreich. Schulde ich dann Mineralölsteuer?
    **Antwort:** Nein, bei Diesel und Benzin aus einem Steuerlager ist nach § 22 Abs 1 Z 1 MinStG 2022 der Inhaber des Steuerlagers
    Steuerschuldner, nicht Sie als Tankkunde; die Steuer steckt im Preis, wenn sie der Verkäufer weitergibt. Auch den CO2-Preis nach
    dem NEHG 2022 schuldet nur der Handelsteilnehmer, also derselbe Steuerschuldner (§ 3 Abs 1 Z 4 NEHG). -/
theorem frage_tankkunde_schuldner :
    schuldner .entnahmeSteuerlager false false = [.steuerlagerInhaber] ∧
    Person.verwender ∉ schuldner .entnahmeSteuerlager false false ∧
    Person.verwender ∉ NEHG.Inverkehrbringen.handelsteilnehmer .entnahmeSteuerlager false false := by
  decide

open NEHG.Literpreis in
/-- **Frage:** Im Dezember 2026 tanke ich 40 Liter Diesel, der Preis ohne Steuern und CO2-Kosten wären 32 Euro. Was zahle ich
    brutto, und was ändert sich im Jänner 2027?
    **Antwort:** Im Dezember 2026 zahlen Sie 63,33 Euro: 32 Euro Produktpreis, 15,28 Euro Mineralölsteuer (382 Euro je 1 000 l nach
    der Treibstoffpreisabfederungsverordnung für Dezember 2026), 5,50 Euro CO2-Kosten (55 Euro je Tonne) und 10,55 Euro Umsatzsteuer
    auf die Summe von 52,78 Euro. Im Jänner 2027 steigt die Mineralölsteuer auf 15,88 Euro (397 Euro je 1 000 l, § 64 läuft mit
    31. Dezember 2026 aus), die CO2-Kosten bleiben gleich: 64,05 Euro. Das setzt voraus, dass der Verkäufer die Kosten
    in voller Höhe weitergibt. -/
theorem frage_diesel_vierzig_liter :
    bruttoCent diesel40Dezember = 6333 ∧ moestCent diesel40Dezember = 1528 ∧ co2Cent diesel40Dezember = 550 ∧
    ustCent diesel40Dezember = 1055 ∧ bruttoCent diesel40Jaenner = 6405 := by
  decide

open NEHG.Preis in
/-- **Frage:** Wie viel kostet eine Tonne CO2 beim nationalen Emissionszertifikatehandel in den Jahren 2026 und 2027, und was gilt
    danach?
    **Antwort:** 55 Euro je Tonne in beiden Jahren: § 10 Abs 1 NEHG 2022 nennt Beträge nur bis 2025 (55 Euro), und für die
    Fortsetzung des Handels bis 31. Dezember 2027 (§ 9) ordnet § 19 Satz 2 den Wert für 2025 an. Für 2028 sieht das NEHG keinen
    Betrag mehr vor; § 1 nennt als Ziel die Überführung in das EU ETS II ab 2028. -/
theorem frage_co2_preis_2026 :
    ausgabewert 2026 6 = some 5500 ∧ ausgabewert 2027 6 = some 5500 ∧ ausgabewert 2028 1 = none ∧
    ausgabewert 2025 6 = some 5500 := by
  decide

open MinStG.Agrardiesel in
/-- **Frage:** Ich bin Landwirt und habe 2026 Diesel für meine Traktoren verbraucht. Bekomme ich die Agrardieselvergütung von 7 Cent
    je Liter nach § 7 MinStG?
    **Antwort:** Nein, § 7 MinStG 2022 nennt nur drei Vergütungszeiträume (zweites Halbjahr 2023, 2024 und 2025). Für 2026 und 2027 gibt es
    die Entlastung der Land- und Forstwirtschaft nach § 25 NEHG 2022, die auf Antrag (Mehrfachantrag bei der AMA) zusteht; der Betrag je
    Liter wird nach § 25 Abs 3 durch Verordnung festgelegt und steht im RIS (Stand 7. Dezember 2026) nicht. Für 2025 waren es
    16,50 Cent je Liter. -/
theorem frage_agrardiesel_2026 :
    zeitraum 2026 1 = none ∧ zeitraum 2025 12 = some .drei ∧ centJeLiter = 7 ∧
    NEHG.Entlastung.mehrbelastung 2026 = none ∧ NEHG.Entlastung.mehrbelastung 2025 = some 1650 := by
  decide

open MinStG.Steuerschuld in
/-- **Frage:** Ich tanke in Deutschland und bringe zusätzlich einen Kanister Benzin nach Österreich mit. Ist das steuerfrei?
    **Antwort:** Nein, nach § 43 Abs 1 MinStG 2022 ist Mineralöl, das eine Privatperson für den eigenen Bedarf in einem anderen
    Mitgliedstaat im steuerrechtlich freien Verkehr erwirbt und selbst mitbringt, nur steuerfrei, wenn es im Hauptbehälter oder im
    Reservebehälter des Fahrzeugs befördert wird; im Kanister ist es nicht steuerfrei (Heizöl nie). -/
theorem frage_kanister_aus_deutschland :
    privatSteuerfrei true false .hauptbehaelter = true ∧ privatSteuerfrei true false .reservebehaelter = true ∧
    privatSteuerfrei true false .anderes = false ∧ privatSteuerfrei true true .hauptbehaelter = false := by
  decide

open NEHG.Preis in
/-- **Frage:** Die Energiepreise für Haushalte steigen in einem Jahr um genau 12,5 Prozent. Wird der Anstieg des CO2-Preises für das
    nächste Jahr dann nach dem Preisstabilitätsmechanismus halbiert?
    **Antwort:** Nein, § 10 Abs 2 NEHG 2022 (`NOR40262181`) verlangt, dass die durchschnittliche Veränderung 12,5 Prozent „überschreitet“; genau
    12,5 Prozent lösen nichts aus, erst ein höherer Anstieg halbiert den Erhöhungsbetrag (im Beispiel ein Index von 800 auf 900
    bzw. 901). So war es 2022: Der Wert für 2023 sank dadurch von 35 auf 32,50 Euro je Tonne. -/
theorem frage_preisstabilitaet_genau_12_5 :
    ausgang 800 900 = .unveraendert ∧ ausgang 800 901 = .halbiert ∧ angepasst 2022 .halbiert = some 3250 := by
  decide

open NEHG.Preis in
/-- **Frage:** Wenn die Energiepreise 2025 stark steigen, kann der Preisstabilitätsmechanismus den CO2-Preis für 2026 senken?
    **Antwort:** Nein, im Modell nicht: Der Mechanismus wirkt auf den „Erhöhungsbetrag“, die Differenz zweier Werte der Tabelle
    des § 10 Abs 1, und die Tabelle endet mit 2025. Für 2026 und 2027 gilt nach § 19 Satz 2 der Wert für 2025, 55 Euro je Tonne.
    Das gilt nach beiden Lesarten des § 19 Satz 2, unter der Annahme, dass der Wert für 2025 nicht angepasst wurde (eine
    Kundmachung dazu ist im RIS nicht gefunden, die konsolidierte Fassung trägt nur die Anmerkung für 2023). -/
theorem frage_preisstabilitaet_2026 :
    erhoehungsbetrag 2025 = none ∧
    (∀ l a, jahreswert l (fun j => if j = 2025 then a else bekannt j) 2026 = some 5500) := by
  refine ⟨rfl, ?_⟩
  intro l a
  rw [(ab_2025_ohne_wirkung l _ bekannt (fun j hj => by simp [show j ≠ 2025 by omega]) 2026).1]
  cases l <;> decide

open NEHG.Entlastung in
/-- **Frage:** Für die Entlastung der Land- und Forstwirtschaft stehen 2026 höchstens 50 Mio. Euro zur Verfügung. Beantragen die
    Betriebe zusammen mehr, können die ausgezahlten Beträge zusammen die 50 Mio. Euro trotzdem übersteigen?
    **Antwort:** Nein, § 24 Abs 2 NEHG 2022 kürzt dann jeden Betrag aliquot; im Modell (jeder gekürzte Betrag auf ganze Cent
    abgerundet) sind die gekürzten Beträge zusammen für jede Zahl von Anträgen höchstens die Obergrenze. Bei 60 Mio. Euro Anträgen
    bekommt ein Antrag über 600 Euro 500 Euro. -/
theorem frage_entlastung_obergrenze :
    (∀ betraege : List Nat, (kuerzeAlle 5000000000 betraege).sum ≤ 5000000000) ∧
    gekuerzt 6000000000 5000000000 60000 = 50000 :=
  ⟨fun b => summe_gekuerzt_hoechstens_grenze _ b, by decide⟩

end AustrianLawLean.Fragen.Kraftstoff
