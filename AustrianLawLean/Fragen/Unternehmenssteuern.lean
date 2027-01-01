import AustrianLawLean.FLAG.BeitragsAusnahmen
import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.KStG.Vergleich
import AustrianLawLean.EStG.Kapitalertraege
import AustrianLawLean.UStG.Rechnung
import AustrianLawLean.UStG.Vorsteuer
import AustrianLawLean.KommStG.Kommunalsteuer
import AustrianLawLean.FLAG.Dienstgeberbeitrag

/-!
# Fragen: Unternehmenssteuern und Rechnung

Beispielfragen an die Module von AP 22. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Unternehmenssteuern

/-! ## Körperschaftsteuer der GmbH -/

open KStG.Koerperschaftsteuer in
/-- **Frage:** Meine GmbH hat im Jahr 2026 einen Verlust gemacht. Zahlt sie trotzdem
    Körperschaftsteuer?
    **Antwort:** Ja, die Mindeststeuer. Die tatsächliche Körperschaftsteuer ist bei einem Verlust null
    (§ 22 Abs 1 KStG, 23 % vom Einkommen), aber nach § 24 Abs 4 Z 1 KStG ist je volles Kalendervierteljahr
    ein Viertel von 5 % des gesetzlichen Mindeststammkapitals zu entrichten: 125 Euro, im vollen Jahr
    500 Euro. Sie wird später auf die Steuer angerechnet, soweit diese die Mindeststeuer übersteigt. -/
theorem frage_verlustjahr :
    steuer 23 (einkommen 0 20000000) = 0 ∧ mindeststeuer 4 = 50000 ∧
    (abrechnung 0 (mindeststeuer 4) 0).zahlung = 50000 ∧
    (abrechnung 0 (mindeststeuer 4) 0).vortrag = 50000 := by
  decide

/-! ## Gewinn ausschütten -/

open KStG.Vergleich in
/-- **Frage:** Meine GmbH hat 100 000 Euro Gewinn gemacht und schüttet ihn voll an mich als einzige
    Gesellschafterin aus. Bleibt mir mehr als die Hälfte?
    **Antwort:** Ja, 55 825 Euro. Von den 100 000 Euro bleiben nach 23 % Körperschaftsteuer 77 000 Euro,
    und davon behält die GmbH 27,5 % Kapitalertragsteuer (§ 27a Abs 1 Z 2 EStG) ein: 21 175 Euro. Die
    Gesamtbelastung ist höchstens 44,175 %. Die Kapitalertragsteuer ist durch den Abzug abgegolten
    (§ 97 Abs 1 EStG), auf Antrag gilt der Tarif (Regelbesteuerungsoption). -/
theorem frage_ausschuettung_100000 :
    gmbhAusgeschuettet 23 10000000 = 5582500 ∧
    EStG.Kapitalertraege.kest .dividende 7700000 = some 2117500 := by
  decide

open KStG.Vergleich in
/-- **Frage:** Wäre ich als Einzelunternehmerin bei 100 000 Euro Gewinn besser dran als mit der GmbH?
    **Antwort:** Ja, im Modell: Mit dem Einkommensteuertarif 2026 bleiben 66 182 Euro, mit der GmbH bei
    voller Ausschüttung 55 825 Euro. Bei 280 000 Euro Gewinn dreht es sich: Dann bleibt mit der GmbH mehr,
    weil die Einkommensteuer dann im Durchschnitt mehr als die 44,175 % der GmbH ausmacht (der Satz von
    50 % gilt nur für den Teil über rund 105 000 Euro). Nicht ausgeschüttet bleiben
    in der GmbH 77 000 Euro. Das Modell kennt weder Sozialversicherung noch Gewinnfreibetrag. -/
theorem frage_gmbh_oder_einzelunternehmen :
    gmbhNettoGenau 23 10000000 < einzelNettoGenau EStG.Tarif.tarif2026 10000000 ∧
    einzelNettoGenau EStG.Tarif.tarif2026 28000000 < gmbhNettoGenau 23 28000000 := by
  decide

/-! ## Rechnung und Vorsteuer -/

open UStG.Rechnung in
/-- **Frage:** Muss auf meiner Rechnung über 300 Euro meine Umsatzsteuer-Identifikationsnummer stehen?
    **Antwort:** Nein. Bis 400 Euro Gesamtbetrag genügt eine Kleinbetragsrechnung (§ 11 Abs 6 UStG):
    Name und Anschrift des Leistenden, Leistung, Leistungstag oder -zeitraum, Entgelt und Steuer in einer
    Summe, Steuersatz und Ausstellungsdatum. Über 400 Euro an einen Unternehmer wäre die UID des
    Leistenden Pflicht, wenn er zum Vorsteuerabzug berechtigende Leistungen erbringt (§ 11 Abs 1 Z 3
    lit i), und über 10 000 Euro die des Empfängers. -/
theorem frage_uid_300 :
    mangel { sonderfall := .keiner, anUnternehmer := true, vorsteuerabzugsrecht := true }
      { gesamtbetrag := 30000, nummer := false, empfaenger := false, uidLeistender := false } = [] ∧
    mangel { sonderfall := .keiner, anUnternehmer := true, vorsteuerabzugsrecht := true }
      { gesamtbetrag := 50000, uidLeistender := false } = [.uidLeistenderFehlt] := by
  decide

open UStG.Vorsteuer UStG.Rechnung in
/-- **Frage:** Darf ich die Vorsteuer aus einer Eingangsrechnung abziehen, auf der das Leistungsdatum
    fehlt?
    **Antwort:** Nein, im Modell. Der Liefer- oder Leistungszeitraum ist ein Rechnungsmerkmal, dessen
    Fehlen eine formal mangelhafte Rechnung begründet (VwGH Ra 2026/13/0071); der Abzug nach § 12 Abs 1
    Z 1 lit a UStG setzt die in einer Rechnung (§ 11) ausgewiesene Steuer voraus. Ob eine Berichtigung
    der Rechnung den Abzug später ermöglicht, ist nicht modelliert; mit Leistungsdatum ist die Vorsteuer
    abziehbar. -/
theorem frage_vorsteuer_ohne_leistungsdatum :
    abzug { rechnung := { gesamtbetrag := 120000, uidLeistender := true, leistungsdatum := false },
            umstaende := { sonderfall := .keiner, anUnternehmer := true, vorsteuerabzugsrecht := true }, steuer := 20000 } =
      .nichtAbziehbar .rechnungMangelhaft ∧
    abzug { rechnung := { gesamtbetrag := 120000, uidLeistender := true },
            umstaende := { sonderfall := .keiner, anUnternehmer := true, vorsteuerabzugsrecht := true }, steuer := 20000 } =
      .abziehbar 20000 := by
  decide

open UStG.Rechnung in
/-- **Frage:** Reicht für eine innergemeinschaftliche Lieferung um 100 Euro die vereinfachte Rechnung über
    Kleinbeträge?
    **Antwort:** Nein. Art 11 Abs 5 des Anhangs (Binnenmarkt) zum UStG 1994 schließt § 11 Abs 6 für Rechnungen
    über innergemeinschaftliche Lieferungen aus, bei jedem Betrag. Die Rechnung nennt auch beide
    Umsatzsteuer-Identifikationsnummern (Art 11 Abs 2). Angenommen ist, dass die Lieferung steuerfrei nach Art 7
    ist und es nicht um neue Fahrzeuge geht. -/
theorem frage_kleinbetrag_innergemeinschaftlich :
    let u : Umstaende := { sonderfall := .innergemeinschaftlicheLieferung }
    kleinbetrag u { gesamtbetrag := 10000 } = false ∧
    mangel u { gesamtbetrag := 10000 } = [.uidEmpfaengerFehlt, .uidLeistenderFehlt] := by
  decide

open UStG.Rechnung in
/-- **Frage:** Ich erbringe als inländischer Subunternehmer eine Bauleistung im Inland um 300 Euro, die Steuer schuldet der
    Auftraggeber. Darf ich die vereinfachte Rechnung verwenden?
    **Antwort:** Ja, in der Lesart des Modells: § 11 Abs 6 schließt die Fälle des § 19 Abs 1 zweiter Satz und
    Abs 1c aus, die Bauleistungen des § 19 Abs 1a nennt er nicht. Angenommen ist ein Leistender mit
    Unternehmen im Inland; fehlt dieses und eine beteiligte Betriebsstätte, kann zugleich § 19 Abs 1 zweiter
    Satz vorliegen, und die vereinfachte Rechnung ist ausgeschlossen. Die UID des Auftraggebers und der Hinweis
    auf seine Steuerschuld müssen trotzdem darauf stehen, ein Steuerbetrag nicht (§ 11 Abs 1a). -/
theorem frage_kleinbetrag_bauleistung :
    let r : Rechnung :=
      { gesamtbetrag := 30000, uidEmpfaenger := true, hinweisSteuerschuldnerschaft := true,
        steuerbetrag := false }
    kleinbetrag { sonderfall := .keiner, reverseCharge := true } r = true ∧ mangel { sonderfall := .keiner, reverseCharge := true } r = [] := by
  decide

/-! ## Lohnnebenkosten der Geschäftsführerin -/

open KommStG.Kommunalsteuer FLAG.Dienstgeberbeitrag in
/-- **Frage:** Ich bin mit 50 % an meiner GmbH beteiligt und bekomme 4 000 Euro im Monat als
    Geschäftsführerin. Muss die GmbH dafür Kommunalsteuer und Dienstgeberbeitrag zahlen?
    **Antwort:** Ja. Als an der Kapitalgesellschaft wesentlich (über 25 %) beteiligte Person im Sinne
    des § 22 Z 2 EStG sind Sie Dienstnehmerin nach § 2 lit a KommStG und § 41 Abs 2 FLAG. Im Monat sind es
    120 Euro Kommunalsteuer (3 %, § 9 KommStG; 2026 und 2027) und an Dienstgeberbeitrag 148 Euro 2026 (3,7 %,
    § 41 Abs 5 FLAG), 144,60 Euro 2027 (3,615 %), 104,60 Euro 2028 und 2029 (2,615 %) und 108 Euro ab 2030 (2,7 %). -/
theorem frage_gf_lohnnebenkosten :
    steuer 2026 (bemessung (.beteiligt 5000) 400000) = 12000 ∧
    steuer 2027 (bemessung (.beteiligt 5000) 400000) = 12000 ∧
    FLAG.Dienstgeberbeitrag.istDienstnehmer (.beteiligt 5000) = true ∧
    beitrag 2026 400000 false none = some 14800 ∧ beitrag 2027 400000 false none = some 14460 ∧
    beitrag 2028 400000 false none = some 10460 ∧ beitrag 2030 400000 false none = some 10800 := by
  decide

/-- **Frage:** Unsere Firma hat zwei Angestellte mit je 1 000 € im Monat. Wird die Beitragsgrundlage beim Dienstgeberbeitrag um
    1 095 € verringert?
    **Antwort:** Nein. Ab 2027 gibt es den Abzug nicht mehr. Bis 2026 misst die Freigrenze von 1 460 € die Summe aller Arbeitslöhne des Monats (§ 41 Abs 3 und 4 FLAG); 2 000 €
    liegen darüber. Der Beitrag 2026 ist 74 €, 2027 sind es 72,30 €. -/
theorem frage_zwei_angestellte :
    FLAG.BeitragsAusnahmen.beitragCent 2026
      [⟨[(.lohn, 100000)], false, false, true⟩, ⟨[(.lohn, 100000)], false, false, true⟩] .nein = some 7400 ∧
    FLAG.BeitragsAusnahmen.beitragCent 2027
      [⟨[(.lohn, 100000)], false, false, true⟩, ⟨[(.lohn, 100000)], false, false, true⟩] .nein = some 7230 := by decide

end AustrianLawLean.Fragen.Unternehmenssteuern
