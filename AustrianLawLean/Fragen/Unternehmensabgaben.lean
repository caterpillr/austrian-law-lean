import AustrianLawLean.WerbeAbgG.Abgabe
import AustrianLawLean.DigiStG.Steuer
import AustrianLawLean.StabAbgG.Abgabe
import AustrianLawLean.MinBestG.Ergaenzungssteuer
import AustrianLawLean.EStG.Abzugsteuer
import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.UGB.GeschaefteAufbewahrung

/-!
# Fragen: Unternehmensabgaben des Bundes

Beispielfragen an die Module von AP 123 (Werbeabgabe, Digitalsteuer, Stabilitätsabgabe, Mindeststeuer, Abzugsteuer bei beschränkter Steuerpflicht). Die Antworten gelten im Modell (siehe Dateikopf der Module; die Freigrenze der Werbeabgabe ist eine Lesart),
Stand 7.12.2026. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: fünf Fragen zu Unternehmensabgaben (Werbeabgabe, Digitalsteuer, Stabilitätsabgabe, Ergänzungssteuer, Abzugsteuer) | `frage_zeitung_werbeabgabe`, `frage_digitalsteuer_schwelle`, `frage_stabilitaetsabgabe`, `frage_ergaenzungssteuer`, `frage_abzugsteuer_beratung`

namespace AustrianLawLean.Fragen.Unternehmensabgaben

/-! ## Anzeigen in einer Zeitung und die Werbeabgabe -/

open WerbeAbgG.Abgabe in
/-- **Frage:** Ich bin Verleger einer gedruckten Zeitung im Inland. Im Jahr 2026 habe ich Anzeigen für 8 000 Euro Entgelt für die Veröffentlichung verkauft, dazu 4 000 Euro für die Gestaltung der Anzeigen. Muss ich Werbeabgabe zahlen?
    **Antwort:** Nein: Bemessungsgrundlage ist nur das Entgelt für die Veröffentlichung (8 000 Euro, nicht die Gestaltung), und erreicht die Summe der Entgelte im Jahr nicht 10 000 Euro, fällt keine Abgabe an (Lesart: Freigrenze, nicht Freibetrag). Mit 12 000 Euro Entgelt für die Veröffentlichung wären es 5 Prozent von 12 000 Euro, also 600 Euro. -/
theorem frage_zeitung_werbeabgabe :
    abgabeFuer [(⟨.druckwerk, true, true, false, false, false, false⟩, ⟨800000, 400000⟩)] = 0 ∧
    abgabeFuer [(⟨.druckwerk, true, true, false, false, false, false⟩, ⟨1200000, 400000⟩)] = 60000 := by
  decide

/-! ## Werbeplätze auf einer Internetseite und die Digitalsteuer -/

open DigiStG.Steuer in
/-- **Frage:** Mein Unternehmen verkauft Werbeplätze auf unserer Internetseite. Der weltweite Umsatz der Gruppe beträgt 500 Millionen Euro, davon 30 Millionen Euro Onlinewerbeumsatz in Österreich. Schulde ich Digitalsteuer für ein Banner, das ein inländischer Kunde um 1 000 000 Euro bucht?
    **Antwort:** Nein: Digitalsteuer schuldet nur, wessen Gruppe weltweit mindestens 750 Millionen Euro und im Inland mindestens 25 Millionen Euro Umsatz aus Onlinewerbeleistungen hat (§ 2 Abs 1 DiStG 2020). Hier fehlt die weltweite Schwelle; das Ergebnis ist nicht steuerbar, nicht null Euro Steuer. Bei 750 Millionen Euro weltweit wären es 5 Prozent von 1 000 000 Euro (ohne Vorleistungen), also 50 000 Euro. -/
theorem frage_digitalsteuer_schwelle :
    ergebnis ⟨true, 50000000000, 3000000000, 0⟩ ⟨true, none, true, true, true, 100000000, 0⟩
      = .nichtSteuerbar .keinOnlinewerbeleister ∧
    ergebnis ⟨true, 75000000000, 3000000000, 0⟩ ⟨true, none, true, true, true, 100000000, 0⟩ = .steuer 5000000 := by
  decide

/-! ## Eine kleine Bank und die Stabilitätsabgabe -/

open StabAbgG.Abgabe in
/-- **Frage:** Unsere Bank hat im Jahr 2026 eine Bemessungsgrundlage (durchschnittliche Bilanzsumme nach den Abzügen) von 250 Millionen Euro. Müssen wir Stabilitätsabgabe zahlen?
    **Antwort:** Nein: Die Staffel der Stabilitätsabgabe beginnt erst über 300 Millionen Euro Bemessungsgrundlage; bis dahin ist der Betrag null (§ 3 StabAbgG). Bei einer Bemessungsgrundlage von 10 Milliarden Euro wären es 2026 vor den Begrenzungen 3 201 000 Euro (0,033 Prozent des Teils über 300 Millionen Euro). -/
theorem frage_stabilitaetsabgabe :
    rohAbgabe 2026 25000000000 = some 0 ∧ rohAbgabe 2026 1000000000000 = some 320100000 := by
  decide

/-! ## Eine große Unternehmensgruppe und die Ergänzungssteuer -/

open MinBestG.Ergaenzungssteuer in
/-- **Frage:** Unsere Unternehmensgruppe (über 750 Millionen Euro Umsatz) hat in Österreich 100 Millionen Euro Mindeststeuer-Nettogewinn und 10 Millionen Euro angepasste erfasste Steuern, der Substanzfreibetrag ist 20 Millionen Euro. Müssen wir in Österreich eine Ergänzungssteuer zahlen?
    **Antwort:** Ja: Der Effektivsteuersatz ist 10 Prozent, unter dem Mindeststeuersatz von 15 Prozent; die Ergänzungssteuer ist 5 Prozentpunkte mal dem Übergewinn von 80 Millionen Euro (Gewinn nach Substanzfreibetrag), also 4 Millionen Euro. Bei 15 Millionen Euro Steuern wären es null, bei Verzicht auf den Substanzfreibetrag 5 Millionen Euro. -/
theorem frage_ergaenzungssteuer :
    ergebnis ⟨10000000000, 1000000000, 2000000000, 0, 0, 0⟩ = .betrag 400000000 ∧
    ergebnis ⟨10000000000, 1500000000, 2000000000, 0, 0, 0⟩ = .keineErgaenzungssteuer ∧
    ergebnis ⟨10000000000, 1000000000, 0, 0, 0, 0⟩ = .betrag 500000000 := by
  decide

/-! ## Ein ausländischer Berater und der Steuerabzug -/

open EStG.Abzugsteuer in
/-- **Frage:** Ich zahle einem im Ausland ansässigen Berater 10 000 Euro für eine kaufmännische Beratung, die er im Inland ausübt. Muss ich Steuer einbehalten?
    **Antwort:** Ja, nach dem Gesetz ohne Doppelbesteuerungsabkommen (die das Modell nicht kennt und die den Abzug ausschließen oder die Steuer an der Quelle entlasten können): Für Einkünfte aus im Inland ausgeübter kaufmännischer oder technischer Beratung beschränkt Steuerpflichtiger gilt der Steuerabzug nach § 99 Abs 1 Z 5 EStG; er beträgt 20 Prozent, hier 2 000 Euro (von den vollen 10 000 Euro; der Abzug von Ausgaben setzt nach § 99 Abs 2 Z 2 eine EU- oder EWR-Ansässigkeit und eine schriftliche Mitteilung vor dem Zufließen voraus). Der Schuldner der Einkünfte haftet für Einbehaltung und Abfuhr (§ 100 Abs 2 EStG), die Abfuhr ist bis zum 15. des Folgemonats fällig (§ 101 Abs 1). -/
theorem frage_abzugsteuer_beratung :
    steuer 2026 false false false 0 .beratung 1000000 = some 200000 ∧
    inanspruchnahme false false false false = .schuldnerHaftet ∧
    abfuhrMonat 2026 5 = (2026, 6) := by
  decide

open BAO.AufzeichnungenUndKasse UGB.GeschaefteAufbewahrung in
/-- **Frage:** Wie lange müssen Sie als Unternehmer Ihre Rechnungen aufheben?
    **Antwort:** Sieben Jahre. Für das Finanzamt zählt die Frist ab dem Ende des Jahres, auf das sich die Rechnung bezieht: Eine Rechnung aus 2019 dürfen Sie also nach dem 31. Dezember 2026 entsorgen, wenn kein Verfahren mehr läuft. Läuft ein Verfahren, für das sie wichtig ist, müssen Sie sie länger aufheben. Für Grundstücke gelten längere Fristen. -/
theorem frage_rechnungen_aufheben :
    status [.baoBeleg 2019] 2026 ⟨.nein, .nein⟩ = .aufbewahren ∧
    status [.baoBeleg 2019] 2027 ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    status [.baoBeleg 2019] 2027 ⟨.ja, .nein⟩ = .aufbewahren ∧
    fristende ⟨2026, 12, 25⟩ (.geschaeftsbrief 2019) = some ⟨2026, 12, 31⟩ := by
  decide

end AustrianLawLean.Fragen.Unternehmensabgaben
