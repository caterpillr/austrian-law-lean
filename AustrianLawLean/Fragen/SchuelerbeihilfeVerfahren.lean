import AustrianLawLean.SchBG.Verfahren
import AustrianLawLean.SchBG.Aenderung
import AustrianLawLean.SchBG.Rueckzahlung

/-!
# Fragen: Schülerbeihilfe, Antrag, Änderungen, Rückzahlung

Beispielfragen an `SchBG/Verfahren.lean`, `SchBG/Aenderung.lean` und `SchBG/Rueckzahlung.lean`. Die Antworten gelten
im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuelerbeihilfeVerfahren

open SchBG.Verfahren in
/-- **Frage:** Mein Sohn ist 16 und hat den Antrag auf Schulbeihilfe selbst unterschrieben. Wird er deshalb sofort zurückgewiesen?
    **Antwort:** Nein. Anträge eines Minderjährigen bringen die Erziehungsberechtigten ein (§ 14 Abs 2 SchBG); fehlt das, ist es ein Formgebrechen, und die Behörde hat die Verbesserung aufzutragen. Der Verwaltungsgerichtshof hat das für die Berufung entschieden (VwGH 95/10/0195); für den Antrag nehmen wir dasselbe an. -/
theorem frage_minderjaehrig_selbst : antragsform true .schueler = .maengelbehebung := by decide

open SchBG.Verfahren in
/-- **Frage:** Die Behörde hat unseren Antrag zur Ergänzung zurückgeschickt. Das Unterrichtsjahr endet am Freitag, 2. Juli 2027. Reicht es, wenn wir am Montag danach ergänzen?
    **Antwort:** Nein, nach diesem Tag gilt der Antrag als zurückgezogen (§ 14 Abs 4 SchBG). Annahme: Das Unterrichtsjahr endet an diesem Freitag. -/
theorem frage_ergaenzung_zu_spaet :
    antragsstand false (some ⟨2027, 7, 5⟩) ⟨2027, 7, 2⟩ ⟨2027, 7, 6⟩ = some .zurueckgezogen := by decide +kernel

open SchBG.Aenderung in
/-- **Frage:** Unsere Tochter bricht im Jänner 2027 die Schule ab, für die sie 1 250 Euro Schulbeihilfe bekommen hat. Darf sie alles behalten?
    **Antwort:** Nein. Die Beihilfe gebührt nur bis zum Ende des Abbruchmonats, also fünf Zehntel oder 625 Euro (§ 18 Abs 2 SchBG); 625 Euro sind zurückzuzahlen (§ 21 Abs 1 Z 2). Annahmen: rechtzeitig beantragt, keine Semesterform; es ist ein Abbruch des Schulbesuchs und kein Wechsel im selben Bildungsgang (vgl. BVwG W227 2167869-1). -/
theorem frage_abbruch_januar :
    cent 1250 (zehntel .vorBeginn (some 5)) = 62500 ∧
    SchBG.Rueckzahlung.rueckzahlungCent .minderungOderWegfall 125000 62500 = some 62500 := by decide

open SchBG.Aenderung in
/-- **Frage:** Im Dezember 2026 wird mein Vater arbeitslos und unser Einkommen sinkt wesentlich. Wie viel Beihilfe bekommen wir noch nachgezahlt, wenn die erhöhte Jahresbeihilfe 2 000 Euro wäre?
    **Antwort:** Offen, denn es hängt davon ab, was schon gezahlt wurde: Es sind 1 200 Euro (sechs Zehntel, Jänner bis Juni) abzüglich der für diese Monate schon gezahlten Beihilfe gleicher Art (§ 17 Abs 2 SchBG). Annahmen: Für dieses Schuljahr wurde angesucht und die Erhöhung wird beantragt, das Ereignis war im Dezember, der Unterricht lief jeden Monat voll, die Verminderung ist wesentlich. -/
theorem frage_vater_arbeitslos :
    erhoehungBeantragbar .arbeitslosigkeitOderGleichSchwer .elternteil .ja true false ⟨2026, 12, 10⟩ = some .ja ∧
    erhoehungCent false 2000 0 4 alleMonate = some 120000 := by decide +kernel

open SchBG.Rueckzahlung in
/-- **Frage:** Wir haben aus Versehen ein Einkommen vergessen; die Behörde will die Beihilfe zurück, und für das nächste Jahr gibt es wieder einen Anspruch. Müssen wir sofort alles zahlen?
    **Antwort:** Nein. Ohne Erschleichung wird die Forderung gegen den neuen Anspruch aufgerechnet, wenn das möglich und tunlich ist, sonst gibt es Stundung bis zu einem Jahr oder Teilbeträge (§ 21 Abs 2 SchBG). Annahme: nicht erschlichen. -/
theorem frage_vergessenes_einkommen :
    einbringung .nein true .ja = .aufrechnung ∧ einbringung .nein true .nein = .stundungOderRaten := by decide

open SchBG.Rueckzahlung in
/-- **Frage:** Die letzte zu viel gezahlte Rate kam im Juni 2026, wir haben nie im Ausland gelebt. Kann die Behörde das Geld 2030 noch verlangen?
    **Antwort:** Nein. Die drei Jahre laufen ab dem 1. Jänner 2027 und enden mit 31. Dezember 2029 (§ 21 Abs 5 SchBG). Annahmen: Es ist noch kein Rückzahlungsbescheid ergangen (ein vollstreckbarer Bescheid ist Exekutionstitel, § 21 Abs 6); nichts hat die Verjährung unterbrochen oder gehemmt. -/
theorem frage_verjaehrung_2030 : verjaehrt ⟨2026, 6, 15⟩ ⟨2030, 1, 1⟩ 0 = some .ja := by decide +kernel

open SchBG.Rueckzahlung in
/-- **Frage:** Ist es strafbar, wenn ich jemandem wissentlich helfe, mit falschen Angaben eine Schülerbeihilfe zu bekommen?
    **Antwort:** Ja. Ist die Tat anderswo strenger bedroht, etwa als Beitrag zu einem Betrug (§§ 12, 146 StGB), wird nach dieser strengeren Bestimmung bestraft; sonst ist es eine Verwaltungsübertretung mit Geldstrafe bis 2 180 Euro oder Freiheitsstrafe bis sechs Wochen (§ 23 SchBG). Annahmen: Die Angaben sind unwahr, die Beihilfe wird erlangt oder gesucht, und es ist nicht anderswo strenger bedroht. -/
theorem frage_hilfe_strafbar :
    strafbar true true .ja .nein ⟨2026, 10, 1⟩ = some .ja ∧ strafrahmen ⟨2026, 10, 1⟩ = some ⟨2180, 6⟩ := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeVerfahren
