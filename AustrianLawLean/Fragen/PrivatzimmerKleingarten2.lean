import AustrianLawLean.OoeSammlG.Sammlung
import AustrianLawLean.SbgKGV.Bauten
import AustrianLawLean.TirPVG.Vermietung
import AustrianLawLean.TirBLV.Bauzeiten
import AustrianLawLean.GewO.Gastgewerbe111

/-!
# Fragen: Sammeln, Kleingarten, Privatzimmer und Baulärm in Oberösterreich, Salzburg und Tirol

Beispielfragen an die Module `OoeSammlG/Sammlung.lean`, `SbgKGV/Bauten.lean`, `TirPVG/Vermietung.lean` und `TirBLV/Bauzeiten.lean`.
Die Antworten gelten im Modell und nur für die modellierten Fassungen (siehe Dateikopf der Module); wo der Text schweigt oder
eine Lesart nötig ist, steht „offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PrivatzimmerKleingarten2

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Sammeln in Oberösterreich -/

open AustrianLawLean.OoeSammlG.Sammlung in
/-- **Frage:** Darf ich in Oberösterreich als Privatperson ohne Bewilligung von Haus zu Haus Geld für einen guten Zweck sammeln, ohne
    etwas dafür zu geben?
    **Antwort:** Nein. Dafür brauchen Sie vorher eine Bewilligung (§ 2 Abs 1 Oö. Sammlungsgesetz 1996). Ohne Bewilligung dürfen das Bund,
    Land und Gemeinden; Parteien, Kirchen, Rettungsorganisationen und Feuerwehren nur für ihre eigenen Aufgaben; für Schulen gilt eine
    eigene Ausnahme (§ 1 Abs 2). -/
theorem frage_sammeln_ohne_bewilligung :
    sammlungsbegriff true true true ja .hausZuHaus = ja ∧ ausgenommen .andere offen = nein ∧ ausgenommen .oeffentlich offen = ja ∧
    ausgenommen .partei nein = nein ∧ ausgenommen .feuerwehr ja = ja := by decide

open AustrianLawLean.OoeSammlG.Sammlung in
/-- **Frage:** Brauche ich in Oberösterreich eine Bewilligung, wenn ich auf meiner Webseite oder auf einem Spendenportal um Geld bitte?
    **Antwort:** Nein, nicht nach dem Oö. Sammlungsgesetz 1996. Es erfasst nur die persönliche Aufforderung von Haus zu Haus oder an
    öffentlichen Orten von Person zu Person (§ 1 Abs 1). Bitten Sie dort persönlich, brauchen Sie die Bewilligung. Andere Regeln, etwa zu
    Datenschutz und Steuern, sind hier nicht geprüft. -/
theorem frage_netzaufruf_oe :
    sammlungsbegriff true true true ja .internet = nein ∧ sammlungsbegriff true true true ja .strasse = ja := by decide

open AustrianLawLean.OoeSammlG.Sammlung AustrianLawLean.Grundlagen in
/-- **Frage:** Ich habe vor zwei Jahren einen Konkurs gehabt, das Verfahren ist abgeschlossen. Darf ich in Oberösterreich
    trotzdem eine Sammlung veranstalten?
    **Antwort:** Nein. Ein rechtskräftig beendeter Konkurs schließt aus, wenn er innerhalb der letzten drei Jahre endete
    (§ 2 Abs 7 Z 2). Ob ein Verfahren, das schon beendet ist, nach Z 1 ausschließt, ist offen, weil der Wortlaut dort keine
    Frist nennt. -/
theorem frage_konkurs_drei_jahre :
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2025, 6, 1⟩) = ja ∧
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2023, 12, 31⟩) = nein := by decide

open AustrianLawLean.OoeSammlG.Sammlung in
/-- **Frage:** Kann eine Sammlung ohne Bewilligung in Oberösterreich mehr als 2 200 Euro kosten?
    **Antwort:** Ja, möglich. Die Geldstrafe geht bis 2 200 Euro (§ 6 Abs 2). Zusätzlich kann das gesammelte Geld für verfallen erklärt
    werden, wenn das im Verhältnis zur Schuld angemessen ist (§ 6 Abs 3). Das gilt für Personen ab 14 Jahren. -/
theorem frage_strafe_oe :
    hoechststrafeEuro ⟨2027, 1, 1⟩ = some 2200 ∧
    verfallZulaessig (uebertretung ⟨2000, 1, 1⟩ ⟨2027, 1, 1⟩ ja false true nein nein) ja = ja := by decide

/-! ## Kleingarten in Salzburg -/

open AustrianLawLean.SbgKGV.Bauten in
/-- **Frage:** Ich will im Salzburger Kleingartengebiet eine Holzhütte für Gartengeräte mit 16 m² Grundfläche aufstellen.
    Ist das erlaubt?
    **Antwort:** Nein. Eine Hütte zum Aufenthalt und für Geräte darf höchstens 14 m² Standfläche haben; eine Veranda zählt
    nicht mit, darf aber nicht mehr als 10 m² haben (§ 2 Abs 1 Z 3 lit b und c Kleingartengebietsverordnung). -/
theorem frage_huette_salzburg :
    stehtNichtEntgegen { beispielAufenthalt with standflaecheCm2 := 160000 } = false ∧
    stehtNichtEntgegen beispielAufenthalt = true := by decide

open AustrianLawLean.SbgKGV.Bauten in
/-- **Frage:** Darf ich im Salzburger Kleingartengebiet ein Gewächshaus mit 10 m² Grundfläche aufstellen?
    **Antwort:** Die Kleingartengebietsverordnung verbietet es nicht, wenn es eingeschoßig und nicht beheizt ist und höchstens 10 m² hat
    (§ 2 Abs 1). Ob Sie nach dem Baupolizeigesetz eine Bewilligung oder Anzeige brauchen und was Ihr Pachtvertrag sagt, ist hier nicht
    geprüft. -/
theorem frage_gewaechshaus_salzburg :
    stehtNichtEntgegen beispielGewaechshaus = true ∧
    stehtNichtEntgegen { beispielGewaechshaus with standflaecheCm2 := 100001 } = false ∧
    ergebnis false ⟨2027, 1, 1⟩ beispielGewaechshaus = none := by decide

/-! ## Privatzimmer in Tirol -/

open AustrianLawLean.TirPVG.Vermietung AustrianLawLean.GewO.Gastgewerbe111 in
/-- **Frage:** Ich vermiete in Tirol in meiner Wohnung elf Betten an Feriengäste. Darf ich das?
    **Antwort:** Nicht als Privatzimmervermietung: diese endet bei zehn Betten (§ 2 Abs 1 lit b Privatzimmervermietungsgesetz). Mit mehr
    als zehn Betten brauchen Sie in Tirol in der Regel eine Gewerbeberechtigung (§ 111 Gewerbeordnung). Bei bis zu zehn Betten müssen Sie
    die Vermietung vor Beginn schriftlich dem Bürgermeister anzeigen (§ 4 Abs 1); außerdem müssen die Räume zu Ihrem Haushalt gehören,
    geeignet sein, und Sie dürfen nur mit Haushaltsmitgliedern arbeiten. -/
theorem frage_zehn_betten :
    stehtNichtEntgegen { beispielVermietung with betten := 11 } = some nein ∧
    stehtNichtEntgegen { beispielVermietung with betten := 10 } = some ja ∧
    einstufung ⟨2027, 1, 1⟩ (.beherbergung .ja) (.fruehstueckspension 11 true) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    anzeigePflicht ja true false = ja := by decide

open AustrianLawLean.TirPVG.Vermietung in
/-- **Frage:** Muss ich Privatzimmer in Tirol anmelden?
    **Antwort:** Ja. Zeigen Sie die Vermietung vor Beginn schriftlich beim Bürgermeister an, und erneut, wenn sich wesentliche Umstände
    ändern (§ 4 Abs 1 und 4 Privatzimmervermietungsgesetz). Sonst droht ab 14 Jahren eine Geldstrafe bis 600 Euro (§ 8). Das gilt, wenn Sie
    als häusliche Nebenbeschäftigung an Gäste vermieten, die zur Erholung vorübergehend bleiben (§ 1). -/
theorem frage_anzeige_tirol :
    anzeigePflicht ja true false = ja ∧ anzeigePflicht ja false true = ja ∧
    uebertretung ⟨2000, 1, 1⟩ ⟨2027, 3, 1⟩ ja false false = ja ∧ hoechststrafeEuro ⟨2027, 1, 1⟩ = some 600 := by decide

/-! ## Baulärm in Tirol -/

open AustrianLawLean.TirBLV.Bauzeiten in
/-- **Frage:** Darf in Tirol am Samstag ab 22 Uhr oder am Sonntag neben Wohnhäusern laut gebaut werden?
    **Antwort:** Nein, nicht ohne Ausnahmebewilligung. Die Sonntagsregel beginnt schon am Samstag um 22 Uhr. Das gilt für Bauarbeiten an
    einem baurechtlichen Bauvorhaben in der Nähe von Gebäuden mit Aufenthaltsräumen. Anders ist es, wenn sich in den betroffenen Gebäuden
    nachweislich niemand dauerhaft aufhält (§ 5). Ob begonnene Abschlussarbeiten auch dann fertiggestellt werden dürfen, lässt der Text offen
    (§§ 2 und 3 Baulärmverordnung 2016). -/
theorem frage_sonntag_tirol :
    ergebnis true true .hoch ⟨⟨2027, 1, 2⟩, 22, false, false, false⟩ 6000 .nein .nein .nein = some .nurAusnahme ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 3⟩, 10, false, false, false⟩ 6000 .nein .nein .nein = some .nurAusnahme ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 3⟩, 10, false, false, false⟩ 6000 .ja .nein .nein = some .uneingeschraenkt ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 3⟩, 10, false, false, false⟩ 6000 .nein .ja .ja = some .offen := by
  decide

open AustrianLawLean.TirBLV.Bauzeiten in
/-- **Frage:** Ich habe in Tirol eine Baustelle 60 Meter von einem Wohnhaus entfernt. Darf dort an einem Werktag um 20 Uhr gebaut werden?
    **Antwort:** Ja, aber nur mit Maßnahmen zur Lärmminderung. Das gilt für Bauarbeiten an einem baurechtlichen Bauvorhaben am Abend bei
    Wohnhäusern in 50 bis 100 Meter Abstand (§ 3 Abs 1 lit b Baulärmverordnung 2016). Hält sich dort nachweislich niemand dauerhaft auf,
    entfällt diese Pflicht (§ 5). -/
theorem frage_abend_tirol :
    ergebnis true true .hoch ⟨⟨2027, 1, 4⟩, 20, false, false, false⟩ 6000 .nein .nein .nein = some .mitLaermminderung ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 4⟩, 20, false, false, false⟩ 6000 .ja .nein .nein = some .uneingeschraenkt := by
  decide

end AustrianLawLean.Fragen.PrivatzimmerKleingarten2
