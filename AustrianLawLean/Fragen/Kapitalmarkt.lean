import AustrianLawLean.KMG.Prospektpflicht
import AustrianLawLean.KMG.Prospektverfahren
import AustrianLawLean.WAG.Beratung
import AustrianLawLean.BoerseG.Beteiligungen
import AustrianLawLean.VAG.Grossrisiken

/-!
# Fragen: Kapitalmarkt und Versicherungsaufsicht

Beispielfragen an die Module von AP 142 (KMG 2019, WAG 2018, BörseG 2018, VAG 2016). Die Antworten gelten im Modell (siehe Dateikopf der Module); Zahlen und Personen sind angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kapitalmarkt

set_option maxRecDepth 8192 in
open AustrianLawLean.KMG.Prospektpflicht in
/-- **Frage:** Ich will Aktien meiner AG im Gesamtwert von genau 2 000 000 Euro öffentlich anbieten (andere befreite Angebote gab es in den letzten zwölf Monaten nicht, die Emission insgesamt bleibt unter zwölf Millionen Euro). Brauche ich nach dem KMG 2019 einen Prospekt?
    **Antwort:** Nach dem Wortlaut ja, einen vereinfachten Prospekt nach Anlage D (§ 12 Abs 3 KMG 2019): Die Befreiung des § 12 Abs 2 gilt nur für weniger als zwei Millionen Euro, bei genau zwei Millionen Euro greift sie nicht. Bei 1 999 999,99 Euro wäre das Angebot befreit. Ab zwölf Millionen Euro in zwölf Monaten ist die Verordnung (EU) 2017/1129 maßgebend; das ist nicht modelliert. Ob die Befreiungen der Verordnung (zum Beispiel weniger als 150 Personen je Mitgliedstaat) auch die Pflicht zum vereinfachten Prospekt beseitigen, ist offen (Issue #144, Wortlaut der Verordnung nicht geprüft). Das spielt nur eine Rolle, wenn das Angebot überhaupt eine solche Befreiung hat: Richtet es sich an 200 nicht qualifizierte Personen je Staat (wie hier angenommen) und nicht nur an qualifizierte Anleger, liegt keine vor, und `prospektpflichtWertpapierMitVO` gibt `prospektAnlageD` aus, die Pflicht nach dem Wortlaut (Issue #780: ein feststehender Mangel schlägt Offen). Bei 149 Personen je Staat läge eine Befreiung vor, und das Ergebnis bliebe, solange die Rechtsfrage offen ist, `anlageDVorbehaltlichVO`, also weder „Pflicht“ noch „keine Pflicht“. -/
theorem frage_prospekt_zwei_millionen :
    prospektpflicht ⟨.wertpapier, 200000000, 0, 0, 200000000, false, 0, 0, false, 200⟩ = .prospektAnlageD ∧
    prospektpflichtWertpapierMitVO ⟨.wertpapier, 200000000, 0, 0, 200000000, false, 0, 0, false, 200⟩ = .prospektAnlageD ∧
    prospektpflichtWertpapierMitVO ⟨.wertpapier, 200000000, 0, 0, 200000000, false, 0, 0, false, 149⟩ = .anlageDVorbehaltlichVO ∧
    prospektpflicht ⟨.wertpapier, 199999999, 0, 0, 199999999, false, 0, 0, false, 200⟩ = .befreit .unterZweiMillionen := by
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
