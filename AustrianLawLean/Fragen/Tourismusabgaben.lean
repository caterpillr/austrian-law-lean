import AustrianLawLean.TourismusAbg.Naechtigungsabgabe
import AustrianLawLean.TourismusAbg.NaechtigungsabgabeAllaussagen
import AustrianLawLean.TourismusAbg.Tourismusbeitrag

/-!
# Fragen: Tourismusabgaben der Länder

Beispielfragen an die Module von AP 125 (Nächtigungsabgaben der neun Länder, Tourismusbeiträge und Pflichtbeiträge der Unternehmen).
Die Antworten gelten im Modell (siehe Dateikopf der Module; die Altersgrenzen „bis zum vollendeten N. Lebensjahr“ sind Lesarten, die Beträge sind Grundbeträge im Gesetz, geltende Werte nach Verordnung oder Kundmachung wurden nur teilweise gefunden), Stand 7.12.2026, Fassung ab 1.1.2027 (Oberösterreich mit der Kundmachung LGBl. Nr. 100/2026). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: fünf Fragen zu Tourismusabgaben (Jugendlicher in Kärnten und Tirol, Wiener Ortstaxe für Kinder, Satz im Gebiet eines Tiroler Tourismusverbandes, Interessentenbeitrag in Niederösterreich, Mindestbetrag der Kärntner Tourismusabgabe) | `frage_jugendlicher`, `frage_wien_kind`, `frage_tirol_satz`, `frage_noe_interessentenbeitrag`, `frage_kaernten_mindestens`

namespace AustrianLawLean.Fragen.Tourismusabgaben

/-! ## Ein Jugendlicher auf Urlaub -/

open TourismusAbg.Naechtigungsabgabe in
/-- **Frage:** Ich bin 15 Jahre alt (geboren am 1. August 2011) und übernachte am 1. Februar 2027 mit meinen Eltern in einer Pension in Kärnten. Bin ich dort von der Aufenthaltsabgabe befreit?
    **Antwort:** Ja: In Kärnten sind Gäste bis zum Ende des Kalenderjahres befreit, in dem sie das 16. Lebensjahr vollenden (Lesart des Wortlauts). In Tirol endet die Befreiung mit dem Kalenderjahr, in dem das 15. Lebensjahr vollendet wird, dort zahlst du im Februar 2027 die 2,60 Euro je Nacht (Betrag im Gesetz). -/
theorem frage_jugendlicher :
    jeNachtPerson .kaernten 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2011, 8, 1⟩, false, none⟩ = .befreit .alter ∧
    jeNachtPerson .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2011, 8, 1⟩, false, none⟩ = .betrag 260 0 := by
  decide

/-! ## Kinder und die Wiener Ortstaxe -/

open TourismusAbg.Naechtigungsabgabe in
/-- **Frage:** Mein Kind ist acht Jahre alt. Muss für das Kind bei einem Aufenthalt in Wien Ortstaxe bezahlt werden?
    **Antwort:** Ja: Die Wiener Ortstaxe bemisst sich als Hundertsatz des Entgelts und kennt im gelesenen Gesetz keine Altersbefreiung (in Tirol und Kärnten wäre das Kind befreit); befreit sind nur Minderjährige zum Schulbesuch, zur Berufsausbildung und in Jugendherbergen (§ 11 Abs 3). Sie beträgt bis 30. Juni 2027 5 vH, ab 1. Juli 2027 8 vH des Entgelts ohne Umsatzsteuer: bei 300 Euro im Februar 2027 15 Euro, im August 2027 24 Euro. -/
theorem frage_wien_kind :
    altersBefreit (abgabe .wien).altersgrenze ⟨2018, 9, 1⟩ ⟨2027, 2, 1⟩ = false ∧
    altersBefreit (abgabe .tirol).altersgrenze ⟨2018, 9, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    wienOrtstaxe 202702 30000 = 1500 ∧ wienOrtstaxe 202708 30000 = 2400 := by
  decide

/-! ## Der Satz für das Gebiet eines Tourismusverbandes -/

open TourismusAbg.Naechtigungsabgabe in
/-- **Frage:** Darf die Aufenthaltsabgabe für das Gebiet eines Tiroler Tourismusverbandes auf 5,50 Euro je Nächtigung festgesetzt werden?
    **Antwort:** Nein: Nach dem Gesetz beträgt die Abgabe 2,60 Euro, die Landesregierung kann sie durch Verordnung für das Gebiet eines Tourismusverbandes höchstens mit 5 Euro festsetzen, wenn das zur Erfüllung der Aufgaben des Verbandes erforderlich ist (§ 6 Abs 2). 3,50 Euro wären zulässig. Welche Verordnung gilt, wurde nicht gelesen. -/
theorem frage_tirol_satz :
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 550) = .satzUnzulaessig ∧
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 350) = .betrag 350 0 := by
  decide

/-! ## Der Interessentenbeitrag in Niederösterreich -/

open TourismusAbg.Tourismusbeitrag in
/-- **Frage:** Ich führe ein Unternehmen in Niederösterreich. Muss ich dort einen Interessentenbeitrag an den Tourismus zahlen?
    **Antwort:** Nein: Das NÖ Tourismusgesetz 2023 hat den Interessentenbeitrag abgeschafft (in Kraft seit 1. Jänner 2024). Auch das gelesene Wiener Tourismusförderungsgesetz enthält keinen Pflichtbeitrag (der Verband wird aus der Ortstaxe finanziert; das ist ein Befund aus dem gelesenen Text, kein Beweis). In den anderen sieben Ländern gibt es einen Beitrag nach dem Umsatz. -/
theorem frage_noe_interessentenbeitrag :
    rahmen .niederoesterreich = none ∧ rahmen .wien = none ∧ (rahmen .tirol).isSome = true ∧ (rahmen .kaernten).isSome = true := by
  decide

/-! ## Der Mindestbetrag der Kärntner Tourismusabgabe -/

open TourismusAbg.Tourismusbeitrag in
/-- **Frage:** Mein Unternehmen in Kärnten (Abgabegruppe G) hatte im zweitvorangegangenen Jahr nur 10 000 Euro Umsatz. Muss ich trotzdem Tourismusabgabe zahlen?
    **Antwort:** Ja: Der Satz von 0,29 bis 0,32 Promille ergäbe unter 4 Euro, die Abgabe beträgt aber mindestens 16,35 Euro (§ 6 Abs 1 K-TAG, unabhängig von der Gruppe). Die Zuordnung deines Berufs zur Abgabegruppe wurde nicht gelesen. -/
theorem frage_kaernten_mindestens :
    ktagBeitrag 7 0 1000000 = 1635 ∧ ktagBeitrag 7 2 1000000 = 1635 := by
  decide

/-! ## Letzter Tag des Jahres des 15. Geburtstags: Tirol und Niederösterreich -/

open TourismusAbg.Naechtigungsabgabe in
/-- **Frage:** Mein Kind ist am 1. Jänner 2011 geboren und übernachtet zu Silvester 2026 (31. Dezember) in einer Pension (Annahme: kein Hauptwohnsitz in der Gemeinde, kein Befreiungsgrund). Ist es in Tirol von der Aufenthaltsabgabe befreit?
    **Antwort:** Ja (Tirol rechnet die Altersbefreiung bis zum Ende des Kalenderjahres, am 31. Dezember 2026 ist das Kind 15 Jahre und 364 Tage alt, der 15. Geburtstag war der 1. Jänner 2026): Tirol befreit Nächtigungen „bis zum Ende des Kalenderjahres, in dem sie das 15. Lebensjahr vollenden“, hier 2026. In Niederösterreich (Befreiung „bis zum vollendeten 15. Lebensjahr“, nach der Lesart des Modells: noch nicht 15 Jahre alt) wäre es am 31. Dezember 2026 mit genau 15 Jahren nicht mehr befreit.
    Die Tiroler Grenze ist nie strenger als die niederösterreichische (`TourismusAbg.NaechtigungsabgabeAllaussagen.kalenderjahr_nie_strenger`). Die Lesart der niederösterreichischen Grenze ist nicht durch eine Entscheidung belegt. -/
theorem frage_silvester_tirol_noe :
    altersBefreit (abgabe .tirol).altersgrenze ⟨2011, 1, 1⟩ ⟨2026, 12, 31⟩ = true ∧
    altersBefreit (abgabe .niederoesterreich).altersgrenze ⟨2011, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by
  decide

/-! ## Gemeindesatz in Salzburg -/

open TourismusAbg.Naechtigungsabgabe in
/-- **Frage:** Darf eine Salzburger Gemeinde ohne Tourismusverband im Jänner 2027 eine allgemeine Nächtigungsabgabe von 0,60 Euro je Nacht festsetzen?
    **Antwort:** Nein: Der Höchstbetrag beträgt ab 1. Oktober 2026 3,50 Euro, und „20 % des in Betracht kommenden Höchstbetrages dürfen nicht unterschritten werden“, also mindestens 0,70 Euro. Bis 30. September 2026 waren 0,60 Euro zulässig (Untergrenze 20 % von 3,00 Euro).
    Das gilt nach dem Höchstbetrag im Gesetz; wie sich dazu die Verordnung LGBl. Nr. 83/2023 (1,95 Euro) verhält, ist ungeklärt (nach ihr wären 0,60 Euro erlaubt). Dazu kommt der Mobilitätsbeitrag von 0,50 Euro je Nächtigung (ab 1. Mai 2027 1,10 Euro). -/
theorem frage_salzburg_untergrenze :
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz (some 60) = .satzUnzulaessig ∧
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz (some 70) = .betrag 70 50 ∧
    betragOhneBefreiung .salzburg 202609 .beherbergung .gesetz (some 60) = .betrag 60 50 := by
  decide

/-! ## Eine Familie in Tirol -/

open TourismusAbg.Naechtigungsabgabe in
/-- **Frage:** Zwei Erwachsene und ein achtjähriges Kind übernachten im Februar 2027 drei Nächte in einer Pension in Tirol (Annahme: kein Hauptwohnsitz in der Gemeinde, kein Befreiungsgrund). Zahlen sie insgesamt mehr als 15 Euro Aufenthaltsabgabe?
    **Antwort:** Ja: 15,60 Euro. Das Kind ist befreit (Tirol: bis zum Ende des Kalenderjahres, in dem das 15. Lebensjahr vollendet wird), die zwei Erwachsenen zahlen je Nacht 2,60 Euro (Betrag im Gesetz, ohne Verordnung für das Gebiet des Tourismusverbandes; welche Verordnung gilt, wurde nicht gelesen; hebt eine Verordnung der Landesregierung für das Gebiet des Tourismusverbandes (§ 6 Abs 2) den Satz an, bis höchstens 5 Euro, ist der Betrag höher, die Antwort „mehr als 15 Euro“ bliebe wahr).
    Die Abgabe für drei Nächte ist das Dreifache der Abgabe für eine Nacht (`TourismusAbg.NaechtigungsabgabeAllaussagen.summe_linear_in_naechten`). -/
theorem frage_tirol_familie :
    summe .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ 3
      [⟨⟨1985, 1, 1⟩, false, none⟩, ⟨⟨1987, 1, 1⟩, false, none⟩, ⟨⟨2018, 9, 1⟩, false, none⟩] = some 1560 := by
  decide

/-! ## Mindestbeitrag in Oberösterreich ab 2027 -/

open TourismusAbg.Tourismusbeitrag in
/-- **Frage:** Sie führen in Oberösterreich ein kleines Unternehmen der Beitragsgruppe 1 in einer Gemeinde der Ortsklasse A und
haben nur 1.000 Euro beitragspflichtigen Umsatz. Ihr Betrieb besteht das ganze Jahr 2027 (kein Anfangs- oder Beendigungsjahr), und in Ihrem Tourismusverband gilt kein Anhebungsbeschluss nach § 43 Abs. 5. Wie hoch ist Ihr Tourismusbeitrag für 2027: noch 69 Euro?
    **Antwort:** Nein, der Mindestbeitrag ist für 2027 auf 75,50 Euro gestiegen (§ 43 Oö. Tourismusgesetz 2018). -/
theorem frage_ooe_mindestbeitrag_2027 : ooeBeitragJahr 2027 .a [(1, 100000)] = some 7550 := by decide

end AustrianLawLean.Fragen.Tourismusabgaben
