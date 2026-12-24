import AustrianLawLean.KMG.Prospektpflicht
import AustrianLawLean.KMG.Prospektverfahren
import AustrianLawLean.KMG.ProspektVO
import AustrianLawLean.WAG.Beratung
import AustrianLawLean.BoerseG.Beteiligungen
import AustrianLawLean.VAG.Grossrisiken

/-!
# Fragen: Kapitalmarkt und Versicherungsaufsicht

Beispielfragen an die Module von AP 142 (KMG 2019, Verordnung (EU) 2017/1129, WAG 2018, BörseG 2018, VAG 2016). Die Antworten gelten im Modell (siehe Dateikopf der Module); Zahlen und Personen sind angenommen. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: sieben Fragen zu Prospektpflicht, Prospektfrist, Zertifikat ohne Beratung, Beteiligungsmeldung, Großrisiko | `frage_prospekt_zwei_millionen`, `frage_prospekt_frist`, `frage_mitarbeiteraktien`, `frage_mindeststueckelung`, `frage_zertifikat_ohne_beratung`, `frage_beteiligung_fuenf_prozent`, `frage_grossrisiko`

namespace AustrianLawLean.Fragen.Kapitalmarkt

set_option maxRecDepth 8192 in
open AustrianLawLean.KMG.Prospektpflicht in
/-- **Frage:** Ich will Aktien meiner AG für genau 2 000 000 Euro öffentlich anbieten, und zwar in Österreich an 200 Privatleute, die keine Profi-Anleger sind. Niemand muss 100 000 Euro oder mehr anlegen, auch eine Aktie kostet weniger, keine andere Ausnahme greift, in den letzten zwölf Monaten habe ich nichts ohne Prospekt angeboten, und alle Angebote dieser zwölf Monate bleiben unter zwölf Millionen Euro. Brauche ich einen Prospekt?
    **Antwort:** Ja, einen vereinfachten Prospekt. Ohne Prospekt geht es nur unter zwei Millionen Euro, und genau zwei Millionen sind nicht darunter. Schon bei einem Cent weniger brauchen Sie keinen. -/
theorem frage_prospekt_zwei_millionen :
    prospektpflichtWertpapierMitVO ⟨.wertpapier, 200000000, 0, 0, 200000000, false, 0, 0, false, 200⟩ .offen .nein = .prospektAnlageD ∧
    prospektpflichtWertpapierMitVO ⟨.wertpapier, 199999999, 0, 0, 199999999, false, 0, 0, false, 200⟩ .offen .nein = .befreit .unterZweiMillionen := by
  decide

open AustrianLawLean.KMG.ProspektVO in
/-- **Frage:** Meine AG will ihren Beschäftigten am 24. Dezember 2026 Aktien anbieten und gibt ihnen ein Dokument über Anzahl und Art der Aktien sowie Gründe und Einzelheiten des Angebots. Ist dieses Angebot von der Prospektpflicht der Verordnung (EU) 2017/1129 ausgenommen?
    **Antwort:** Ja: Art 1 Abs 4 lit. i nimmt Angebote an derzeitige oder ehemalige Führungskräfte oder Beschäftigte durch den Arbeitgeber oder ein verbundenes Unternehmen aus, wenn ein solches Dokument zur Verfügung gestellt wird. Das sagt nur etwas über die Verordnung: Ob damit auch die Pflicht zum vereinfachten Prospekt nach § 12 Abs 3 KMG 2019 entfällt, ist offen. -/
theorem frage_mitarbeiteraktien :
    litI true true = .ja ∧ ({ i := litI true true } : Weitere).tatfrage ⟨2026, 12, 24⟩ = .ja ∧ litI true false = .nein := by
  decide

set_option maxRecDepth 8192 in
open AustrianLawLean.KMG.Prospektpflicht in
/-- **Frage:** Meine AG bietet Aktien für acht Millionen Euro mit einer Mindeststückelung von 100 000 Euro an (keine anderen Angebote). Steht fest, dass ich nach § 12 Abs 3 KMG 2019 einen vereinfachten Prospekt erstellen muss?
    **Antwort:** Nein, es ist offen: Die Verordnung nimmt ein solches Angebot von ihrer eigenen Prospektpflicht aus (Art 1 Abs 4 lit. c). Ob das auch die Pflicht zum vereinfachten Prospekt nach dem KMG beseitigt, ist nicht entschieden; der Wortlaut des § 12 Abs 3 sieht keine solche Ausnahme vor. -/
theorem frage_mindeststueckelung :
    befreiungNachVOTatfrage ⟨.wertpapier, 800000000, 0, 0, 800000000, false, 0, 10000000, false, 300⟩ = .ja ∧
    prospektpflichtWertpapierMitVO ⟨.wertpapier, 800000000, 0, 0, 800000000, false, 0, 10000000, false, 300⟩ = .anlageDVorbehaltlichVO := by
  decide

set_option maxRecDepth 8192 in
open AustrianLawLean.KMG.Prospektverfahren in
/-- **Frage:** Mein Prospekt für ein Angebot von Veranlagungen liegt der FMA am Montag, 4. Jänner 2027, zur Billigung vor; ich habe noch nie Veranlagungen angeboten. Muss die FMA bis spätestens Dienstag, 2. Februar 2027, entscheiden (Feiertag am 6. Jänner)?
    **Antwort:** Ja: Ab dem 1. Jänner 2027 entscheidet die FMA binnen 20 Arbeitstagen, wenn der Emittent noch keine Veranlagungen angeboten hat (sonst binnen zehn Arbeitstagen; § 7 Abs 1 und 2 KMG 2019); gezählt werden hier die Arbeitstage Montag bis Freitag ohne den Feiertag (Lesart: das Gesetz sagt „Arbeitstage“, ohne den Kalender festzulegen). Für einen am 9. Dezember 2026 vorgelegten Prospekt gäbe es diese Frist nicht: Bis 31. Dezember 2026 gibt es für die Kontrolle durch den Prospektkontrollor keine gesetzliche Frist. -/
theorem frage_prospekt_frist :
    prospektEntscheidungSpaetestens [⟨2027, 1, 6⟩] .ab2027 true ⟨2027, 1, 4⟩ = some ⟨2027, 2, 2⟩ ∧
    prospektEntscheidungSpaetestens [] .stand2026 true ⟨2026, 12, 9⟩ = none := by
  decide

open AustrianLawLean.WAG.Beratung in
/-- **Frage:** Ich will über meine Bank ein komplexes Zertifikat kaufen, ohne Beratung und auf meine eigene Veranlassung. Darf die Bank den Auftrag ohne jede Prüfung ausführen?
    **Antwort:** Nein: Die Ausnahme für reine Ausführung (§ 58 WAG 2018) gilt nur für nicht komplexe Finanzinstrumente; bei einem komplexen Zertifikat prüft die Bank die Angemessenheit nach § 57. Hält sie das Produkt für nicht angemessen, muss sie den Kunden warnen; ein Verbot, den Auftrag auszuführen, steht in § 57 nicht. Fehlen die Angaben des Kunden zu seinen Kenntnissen und Erfahrungen, muss sie warnen, dass sie die Angemessenheit nicht beurteilen kann. -/
theorem frage_zertifikat_ohne_beratung :
    pruefart .ausfuehrungOderUebermittlung ⟨false, true, true, true⟩ = .angemessenheit ∧
    angemessenheitWarnung true false = .nichtAngemessen ∧
    angemessenheitWarnung false true = .angabenFehlen := by
  decide

open AustrianLawLean.BoerseG.Beteiligungen in
/-- **Frage:** Ich halte 4 990 von 100 000 Stimmrechten (4,99 vH) einer börsennotierten AG mit Sitz in Österreich und erwerbe am Freitag, dem 4. Dezember 2026, weitere zehn Aktien mit je einem Stimmrecht, sodass ich 5 000 Stimmrechte (genau 5 vH) halte. Muss ich das melden, und bis wann?
    **Antwort:** Ja: Das Erreichen von 5 vH ist eine Meldeschwelle (§ 130 Abs 1 BörseG 2018); gemeldet wird unverzüglich, spätestens nach zwei Handelstagen, an die FMA, das Börseunternehmen und den Emittenten. Hat man am Freitag Kenntnis erlangt, endet die Frist am Dienstag, dem 8. Dezember 2026 (Lesart: Handelstage als Montag bis Freitag; ist der 8. Dezember kein Handelstag, am Mittwoch, dem 9. Dezember). -/
theorem frage_beteiligung_fuenf_prozent :
    schwellenAktien false 4990 5000 100000 = [5] ∧
    meldefristEnde [] ⟨2026, 12, 4⟩ = ⟨2026, 12, 8⟩ ∧
    meldefristEnde [⟨2026, 12, 8⟩] ⟨2026, 12, 4⟩ = ⟨2026, 12, 9⟩ := by
  decide

open AustrianLawLean.VAG.Grossrisiken in
/-- **Frage:** Ein Industrieunternehmen mit 7 Millionen Euro Bilanzsumme, 14 Millionen Euro Nettoumsatz und 200 Arbeitnehmern versichert ein Risiko des Zweigs Z 8 der Anlage A. Ist das nach dem VAG 2016 ein Großrisiko?
    **Antwort:** Ja: Mit der Bilanzsumme (über 6,6 Millionen Euro) und dem Nettoumsatz (über 13,6 Millionen Euro) sind zwei von drei Obergrenzen überschritten (§ 5 Z 34 lit c VAG 2016); die Arbeitnehmerzahl (nicht über 250) allein reicht nicht, ist aber auch nicht nötig. Hätte das Unternehmen nur die Bilanzsumme überschritten, wäre es kein Großrisiko. -/
theorem frage_grossrisiko :
    einstufung 8 false ⟨700000000, 1400000000, 200⟩ none = .ueberSchwellen ∧
    einstufung 8 false ⟨700000000, 1000000000, 200⟩ none = .unterSchwellen := by
  decide

end AustrianLawLean.Fragen.Kapitalmarkt
