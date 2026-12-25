import AustrianLawLean.FHG.Zugang
import AustrianLawLean.FHG.Beitrag
import AustrianLawLean.FHG.Anerkennung
import AustrianLawLean.FHG.Pruefungen
import AustrianLawLean.FHG.Studium
import AustrianLawLean.FHG.Abschluss
import AustrianLawLean.FHG.Antritte

/-!
# Fragen: Studieren an der Fachhochschule

Beispielfragen an die Module zum Fachhochschulgesetz (`FHG/Zugang.lean`, `FHG/Beitrag.lean`, `FHG/Anerkennung.lean`,
`FHG/Pruefungen.lean`,
`FHG/Studium.lean`, `FHG/Abschluss.lean`, `FHG/Antritte.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fachhochschule

/-! ## Studieren an der Fachhochschule -/

open FHG.Beitrag in
/-- **Frage:** Darf mir eine Fachhochschule als ordentlicher Studierender aus Österreich 363,37 Euro Studienbeitrag je Semester verrechnen?
    **Antwort:** Nein, § 2 Abs 2 FHG erlaubt höchstens 363,36 Euro je Semester; 363,36 Euro sind noch zulässig. -/
theorem frage_studienbeitrag :
    pruefe beispielInland 36336 = .zulaessig ∧ pruefe beispielInland 36337 = .unzulaessig := by decide

open FHG.Anerkennung in
/-- **Frage:** Ich habe in der HTL Prüfungen im Umfang von 60 ECTS abgelegt und kann berufliche Kompetenzen im Umfang von 60 ECTS nachweisen.
    Kann sich die Fachhochschule beides anrechnen, also 120 ECTS?
    **Antwort:** Nein, nach § 12 Abs 3 FHG sind diese Anerkennungen zusammen nur bis 90 ECTS zulässig (je Art bis 60). -/
theorem frage_anerkennung_120 :
    zulaessig 60 60 = false ∧ zulaessig 30 60 = true := by decide

open FHG.Zugang in
/-- **Frage:** Ich habe keine Matura, aber eine Lehre samt einschlägiger Berufserfahrung. Komme ich in einen Bachelorstudiengang?
    **Antwort:** Offen, es hängt daran, ob die berufliche Qualifikation einschlägig ist; steht das fest, ja, und zwar mit Zusatzprüfungen, wenn das
    Ausbildungsziel sie erfordert (§ 4 Abs 4 und 7 FHG). Ohne einschlägige Qualifikation nein. -/
theorem frage_ohne_matura :
    bachelor .nein .ja true = .mitZusatzpruefungen ∧ bachelor .nein .offen true = .offen ∧
    bachelor .nein .nein true = .nichtErfuellt := by decide

open FHG.Zugang in
/-- **Frage:** Ich studiere berufsbegleitend und muss Zusatzprüfungen nachweisen. Bis wann, wenn das Curriculum die Verlängerung vorsieht?
    **Antwort:** Höchstens bis Ende des dritten Semesters; ohne vorgesehene Verlängerung jedenfalls vor dem zweiten Studienjahr, also höchstens bis Ende des zweiten
    Semesters (§ 4 Abs 8 FHG, Studienjahr im Modell zwei Semester); das Curriculum kann eine frühere Frist setzen, das Modell sagt dazu nichts. -/
theorem frage_zusatzpruefungen_frist :
    innerhalbHoechstfrist true true 3 = true ∧ innerhalbHoechstfrist true true 4 = false ∧
    innerhalbHoechstfrist true false 3 = false := by decide

open FHG.Pruefungen in
/-- **Frage:** Wie oft kann ich eine nicht bestandene abschließende Prüfung einer Lehrveranstaltung wiederholen?
    **Antwort:** Zweimal, die zweite Wiederholung ist eine kommissionelle Prüfung (§ 18 Abs 1 FHG); die Satzung kann zusätzliche Wiederholungen vorsehen.
    Nach zwei negativen Antritten steht die zweite Wiederholung offen, nach dem dritten sieht § 18 keine weitere vor. -/
theorem frage_wiederholung :
    lage 2 0 = .zweiteWiederholung ∧ lage 3 0 = .keineMehr ∧ lage 3 1 = .zusaetzlichLautSatzung := by decide

open FHG.Studium in
/-- **Frage:** Darf ein berufsbegleitender Masterstudiengang einem Studienjahr weniger als 60 ECTS zuteilen?
    **Antwort:** Ja, für ein Studienjahr seit 1. Oktober 2021 (§ 3 Abs 2 Z 2 FHG). Davor nannte das Gesetz nur Bachelorstudiengänge.
    Ob es damals auch für den Master galt, ist offen. -/
theorem frage_berufsbegleitend_ects :
    jahresEctsZulaessig .master true false 45 ⟨2026, 10, 1⟩ = some .ja ∧
    jahresEctsZulaessig .master true false 45 ⟨2021, 9, 30⟩ = some .offen := by
  decide

open FHG.Studium in
/-- **Frage:** Kann eine Fachhochschule einen Bachelorstudiengang mit 150 ECTS führen?
    **Antwort:** Nur, wenn der Zugang auf eine Zielgruppe mit Berufserfahrung beschränkt ist (§ 4 Abs 4 FHG). Dann darf der Umfang um bis
    zu 60 ECTS kleiner sein. Steht der Zugang allen offen, sind es 180 ECTS. -/
theorem frage_bachelor_150 :
    ectsZulaessig .bachelor 150 false ⟨2026, 10, 1⟩ = some .nein ∧ ectsZulaessig .bachelor 150 true ⟨2026, 10, 1⟩ = some .ja := by
  decide

open FHG.Abschluss in
/-- **Frage:** Ich habe meine Masterarbeit abgeliefert und möchte, dass sie fünf Jahre nicht benützt werden darf. Muss die Fachhochschule das bewilligen?
    **Antwort:** Ja, wenn Sie glaubhaft machen, dass wichtige rechtliche oder wirtschaftliche Interessen gefährdet sind (§ 19 Abs 3 FHG).
    Den Antrag stellen Sie, wenn Sie die positiv beurteilte Arbeit abliefern. Länger als fünf Jahre ab der Ablieferung geht nicht. -/
theorem frage_sperre_masterarbeit :
    sperre true true ⟨2026, 9, 1⟩ ⟨2031, 9, 1⟩ .offen = some .offen ∧ sperre true true ⟨2026, 9, 1⟩ ⟨2031, 9, 1⟩ .ja = some .stattgeben ∧
    sperre true true ⟨2026, 9, 1⟩ ⟨2031, 9, 2⟩ .ja = some .laengerAlsZulaessig := by decide

open FHG.Abschluss in
/-- **Frage:** Kann ich zur abschließenden Gesamtprüfung antreten, wenn meine Masterarbeit noch nicht approbiert ist?
    **Antwort:** Nein. Die Approbation ist Voraussetzung (§ 19 Abs 2 FHG). -/
theorem frage_ohne_approbation : zulassungGesamtpruefung false = .nein := by decide

open FHG.Antritte in
/-- **Frage:** Ich bin ohne ausreichende Begründung nicht zur Prüfung erschienen und habe schon zwei negative Antritte. Habe ich noch einen?
    **Antwort:** Nein, bei einer Prüfung am Ende der Lehrveranstaltung zählt das Fehlen als Antritt (§ 13 Abs 5 FHG). Nach drei Antritten
    gibt es ohne eine Regel in der Satzung keinen weiteren (§ 18 Abs 1 FHG). Ob Sie das Studienjahr wiederholen können, ist eine andere
    Frage (§ 18 Abs 4). -/
theorem frage_nicht_angetreten :
    weitererAntritt [.negativ, .negativ, .nichtAngetreten true .nein] 0 ⟨2026, 10, 1⟩ = .nein := by decide

open FHG.Antritte in
/-- **Frage:** Meine zweite Wiederholung wurde auf meine Beschwerde hin aufgehoben. Zählt sie?
    **Antwort:** Nein. Ein aufgehobener Antritt wird nicht angerechnet (§ 21 Satz 5 FHG). -/
theorem frage_aufgehoben : weitererAntritt [.negativ, .negativ, .aufgehoben] 0 ⟨2026, 10, 1⟩ = .ja := by decide

open FHG.Antritte in
/-- **Frage:** Bei meiner Online-Prüfung ist ohne mein Verschulden die Verbindung ausgefallen. Verliere ich den Antritt?
    **Antwort:** Nein. Fällt die Technik ohne Ihr Verschulden aus, wird die Prüfung abgebrochen und nicht angerechnet (§ 13a Z 3 FHG, seit
    1. Oktober 2021). -/
theorem frage_online_abbruch : verbraucht (.technischAbgebrochen .ja ⟨2026, 10, 1⟩) = .nein := by decide

open FHG.Antritte in
/-- **Frage:** Habe ich ein Recht darauf, die Multiple-Choice-Fragen meiner Prüfung zu fotokopieren?
    **Antwort:** Nein. Multiple-Choice-Fragen samt Antwortmöglichkeiten dürfen Sie nicht kopieren (§ 13 Abs 6 FHG). Von den übrigen
    Unterlagen schon, wenn Sie die Einsicht binnen sechs Monaten verlangen. -/
theorem frage_kopie :
    kopierRecht .geschlossen true ⟨2026, 10, 1⟩ = .nein ∧ kopierRecht .sonstige true ⟨2026, 10, 1⟩ = .ja := by decide

open FHG.Antritte in
/-- **Frage:** Ich wurde nach der letzten Wiederholung vom Studiengang ausgeschlossen. Kann ich denselben Studiengang noch einmal beginnen?
    **Antwort:** Nein, denselben Studiengang können Sie nicht noch einmal beginnen (§ 18 Abs 5 FHG). Zu einem anderen Studiengang sagt die
    Bestimmung nichts. -/
theorem frage_neuaufnahme : neuaufnahme true true = .nein ∧ neuaufnahme true false = .offen := by decide

end AustrianLawLean.Fragen.Fachhochschule
