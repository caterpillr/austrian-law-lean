import AustrianLawLean.MarkSchG.Eintragung
import AustrianLawLean.MarkSchG.Loeschung
import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.MarkSchG.Schranken
import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.UebertragungLizenz

/-!
# Fragen: Marke anmelden, erneuern, lizenzieren und den eigenen Namen verwenden

Fragen von Privatpersonen und kleinen Betrieben in Österreich zu Marken: ob sich ein Name schützen lässt, ob Firmenname oder
Domain genügen, was die Anmeldung kostet, wie man verlängert, wer klagen darf, ob der eigene Name frei bleibt, was beim Verkauf der
Marke gilt und ob die Eintragung vor älteren Rechten schützt (MSchG 1970, Patentamtsgebührengesetz, Gebührengesetz 1957). Die
Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Marke

open AustrianLawLean.Grundlagen (Datum)

open MarkSchG.Schutz MarkSchG.Eintragung in
/-- **Frage:** Kann ich meinen Namen als Marke in Österreich schützen lassen? **Antwort:** Das ist offen. Wörter und auch Personennamen
    können Marken sein (§ 1 MSchG), aber das Zeichen muss Waren oder Dienstleistungen eines Unternehmens von anderen unterscheiden
    können. Bloß beschreibende oder übliche Zeichen sind ausgeschlossen, außer sie haben sich vor der Anmeldung in den beteiligten
    Verkehrskreisen durchgesetzt (§ 4). Auch geschützte Hoheitszeichen darf die Marke nicht ohne Befugnis enthalten (§ 5). -/
theorem frage_name_als_marke :
    let gut : Zeichen := {
      unterscheidungsgeeignet := .ja
      darstellbar := .ja
      ohneUnterscheidungskraft := .nein
      beschreibend := .nein
      ueblich := .nein
      sittenwidrig := .nein
      taeuschend := .nein
      sonstigerAusschluss := .nein }
    eintragbarSamtParagraf5 {} .nein = .offen ∧ eintragbarSamtParagraf5 gut .nein = .ja ∧
    eintragbarSamtParagraf5 gut .ja = .nein ∧ eintragbarSamtParagraf5 gut .offen = .offen ∧
    eintragbarSamtParagraf5 { gut with beschreibend := .ja, verkehrsdurchgesetzt := .nein } .nein = .nein ∧
    eintragbarSamtParagraf5 { gut with beschreibend := .ja, verkehrsdurchgesetzt := .ja } .nein = .ja := by decide

open MarkSchG.Schutz MarkSchG.Loeschung in
/-- **Frage:** Reicht es, dass ich meinen Firmennamen oder meine Domain verwende, um in Österreich ein Markenrecht zu haben? **Antwort:**
    Nein, das eingetragene Markenrecht entsteht erst mit der Eintragung in das Markenregister (§ 2 Abs 1 MSchG). Ihr nicht eingetragenes
    Zeichen kann aber zur Löschung einer jüngeren Marke führen, wenn es bei deren Anmeldung in den beteiligten Kreisen schon als Ihr
    Kennzeichen für gleiche oder ähnliche Waren galt (§ 31). Das gilt auch für Ihren Namen oder Ihre Firma als Unternehmer, wenn Sie sie
    vorher in Österreich benutzt haben, eine Marke sie ohne Zustimmung enthält und Verwechslungen drohen (§ 32). Beides hat Ausnahmen,
    etwa wenn Sie die Marke fünf Jahre geduldet haben. -/
theorem frage_firmenname_oder_domain_genuegt :
    markenrechtBesteht false = false ∧ markenrechtBesteht true = true ∧
    loeschung31 .ja .ja .nein .nein .nein .nein = .ja ∧ loeschung31 .ja .ja .nein .nein .ja .nein = .nein ∧
    loeschung32 .ja .ja .ja .ja .nein .nein = .ja ∧ loeschung32 .ja .nein .ja .ja .nein .nein = .nein ∧
    loeschung32 .ja .ja .ja .ja .nein .ja = .nein := by decide

open MarkSchG.Schutzdauer in
/-- **Frage:** Kann ich meine österreichische Marke noch erneuern, wenn die Schutzdauer schon abgelaufen ist? **Antwort:** Ja, sechs Monate
    lang mit 20 % Zuschlag, bei einer Einzelmarke meist 840 statt 700 Euro, bei älteren Marken kann es bei der nächsten Erneuerung
    weniger sein (§ 24 Patentamtsgebührengesetz). Das Ende steht im Markenregister: Die zehn Jahre zählen ab der Anmeldung, bei vor
    September 2018 eingetragenen Marken für die erste Fälligkeit seither aber noch ab dem Ende des Monats der Eintragung (§§ 19, 77d
    MSchG). Die Zahlung zählt mit der Gutschrift beim Patentamt und ist frühestens ein Jahr vor dem Ende möglich. -/
theorem frage_marke_nach_ablauf_erneuern :
    let f : Grundlagen.Fristende.Fristfunktion := .handlung .keine
    let k := Grundlagen.Fristende.argKalender
    let alt : Datum := ⟨2027, 7, 31⟩
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2026, 12, 31⟩ = some alt ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 7, 1⟩ ⟨2026, 12, 31⟩ = some ⟨2029, 3, 5⟩ ∧
    zahlung f k alt ⟨2026, 7, 30⟩ = .zuFrueh ∧
    faelligerBetragCent .einzelmarke 0 (zahlung f k alt alt) = some 70000 ∧
    faelligerBetragCent .einzelmarke 0 (zahlung f k alt ⟨2028, 1, 31⟩) = some 84000 ∧
    faelligerBetragCent .einzelmarke 10 (zahlung f k alt ⟨2028, 1, 31⟩) = some 75600 ∧
    zahlung f k alt ⟨2028, 2, 1⟩ = .zuSpaet := by decide +kernel

open MarkSchG.Schutzdauer in
/-- **Frage:** Kostet eine Markenanmeldung in Österreich für jede Warenklasse extra? **Antwort:** Nein, bis zu drei Klassen kosten gleich
    viel: bei einer Einzelmarke elektronisch 250 Euro, schriftlich 270 Euro Anmeldegebühr (§ 22 Patentamtsgebührengesetz). Ab der vierten
    Klasse kommen 75 Euro je Klasse dazu. Außerdem fallen je Anmeldung 44 Euro Schriftengebühr an (Gebührengesetz). -/
theorem frage_anmeldung_je_klasse :
    anmeldegebuehrCent .einzelmarke true 1 = 25000 ∧ anmeldegebuehrCent .einzelmarke true 3 = 25000 ∧
    anmeldegebuehrCent .einzelmarke false 3 = 27000 ∧ anmeldegebuehrCent .einzelmarke true 4 = 32500 ∧
    anmeldegebuehrCent .einzelmarke true 3 + schriftengebuehrAnmeldungCent = 29400 := by decide

open MarkSchG.UebertragungLizenz in
/-- **Frage:** Darf jemand, dem ich meine Marke lizenziert habe, selbst in Österreich wegen einer Verletzung klagen? **Antwort:** Nein, nicht
    ohne Ihre Zustimmung (§ 14 Abs 3 MSchG). Eine Ausnahme gilt für den ausschließlichen Lizenznehmer, wenn Sie nach ausdrücklicher
    Aufforderung nicht in angemessener Frist selbst klagen; ob der Lizenzvertrag das ausschließen kann, ist offen. Einer von Ihnen
    erhobenen Klage kann jeder Lizenznehmer beitreten. -/
theorem frage_lizenznehmer_klagt_selbst :
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨false, false, true, .ja, false⟩ = .nein ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨false, true, true, .ja, false⟩ = .ja ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨true, false, true, .ja, false⟩ = .ja ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨true, false, true, .ja, true⟩ = .offen ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨true, false, false, .ja, false⟩ = .nein ∧
    beitrittZurKlageDesInhabers ⟨2027, 1, 4⟩ .eingetragen true true = .ja := by decide

open MarkSchG.Schranken in
/-- **Frage:** Eine Firma hat meinen Familiennamen als Marke eintragen lassen. Darf ich ihn in meinem Geschäft in Österreich weiter verwenden?
    **Antwort:** Ja, wenn Sie selbst diesen Namen tragen und ihn so verwenden, wie es den anständigen Gepflogenheiten in Gewerbe oder
    Handel entspricht (§ 10 Abs 3 MSchG). Ob das zutrifft, hängt vom Einzelfall ab. Eine GmbH oder andere juristische Person kann sich auf
    diese Ausnahme nicht berufen. -/
theorem frage_eigener_name_trotz_marke :
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse true) .ja = .ja ∧
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse true) .nein = .nein ∧
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse true) .offen = .offen ∧
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse false) .ja = .nein := by decide

open MarkSchG.UebertragungLizenz MarkSchG.Schutzdauer in
/-- **Frage:** Kann ich meine Einzelmarke in Österreich ohne meinen Betrieb verkaufen, und was gilt bis zur Umschreibung? **Antwort:** Ja, die
    Marke kann unabhängig vom Unternehmen ganz oder teilweise übertragen werden (§ 11 Abs 1 MSchG). Solange sie nicht umgeschrieben ist, kann
    der Käufer das Markenrecht vor dem Patentamt nicht geltend machen, und Zustellungen an Sie als Eingetragenen wirken gegen ihn (§ 11
    Abs 3). Führt der Übergang offensichtlich zu Täuschungen, wird nur mit eingeschränktem Warenverzeichnis oder gar nicht umgeschrieben.
    Die Umschreibung kostet 88 Euro je Marke und 59 Euro Schriftengebühr je Antrag, für eine Marke zusammen 147 Euro;
    im Gesetz stehen noch 85 Euro, das Patentamt verlangt aber den 2014 durch Verordnung erhöhten Betrag. -/
theorem frage_marke_verkaufen :
    auswahlAusVerzeichnis [9, 35] [9, 35] = true ∧ auswahlAusVerzeichnis [9, 35] [9] = true ∧
    vorUmschreibung false = ⟨.nein, .ja⟩ ∧ umschreibung .ja false = .abweisen ∧ umschreibung .ja true = .mitEinschraenkung ∧
    registerGebuehrCent .inhaberLizenzPfand 1 = 8800 ∧ registerGesamtCent .inhaberLizenzPfand 1 = 14700 := by decide

open MarkSchG.Eintragung MarkSchG.Loeschung in
/-- **Frage:** Bin ich nach der Eintragung meiner Marke in Österreich vor älteren Rechten anderer sicher? **Antwort:** Nein, die Rechte aus der
    Marke gelten nur vorbehaltlich älterer Rechte (§ 10 Abs 1 MSchG). Inhaber früher angemeldeter Marken, nicht eingetragener Zeichen und
    von Unternehmensnamen können unter Voraussetzungen die Löschung Ihrer Marke beantragen (§§ 30 bis 32). Die Auskunft des Patentamts nach
    § 22 ist kein Eintragungshindernis, suchen Sie daher vor der Anmeldung selbst nach ähnlichen Marken. -/
theorem frage_nach_eintragung_sicher :
    sicherVorAelterenRechten .offen ≠ .ja ∧ sicherVorAelterenRechten .nein ≠ .ja ∧ sicherVorAelterenRechten .ja = .nein ∧
    loeschung31 .ja .ja .nein .nein .nein .nein = .ja ∧ loeschung32 .ja .ja .ja .ja .nein .nein = .ja ∧
    loeschung33 .sonstig .ja .nein = .ja := by decide

end AustrianLawLean.Fragen.Marke
