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
/-- **Frage:** Ihr Sohn ist 16 und hat den Antrag auf Schulbeihilfe selbst unterschrieben. Wird er deshalb sofort
    zurückgewiesen?
    **Antwort:** Nein. Für Minderjährige müssen die Erziehungsberechtigten den Antrag stellen. Fehlt das, muss die Behörde
    Gelegenheit geben, es nachzuholen. Der Verwaltungsgerichtshof hat das für die Berufung entschieden (VwGH 95/10/0195), für den
    Antrag nehmen wir dasselbe an. -/
theorem frage_minderjaehrig_selbst : antragsform true .schueler = .maengelbehebung := by decide

open SchBG.Verfahren in
/-- **Frage:** Die Behörde hat Ihren Antrag zur Ergänzung zurückgeschickt. Das Unterrichtsjahr endet am Freitag, 2. Juli 2027.
    Reicht es, wenn Sie am Montag danach ergänzen?
    **Antwort:** Nein. Nach diesem Freitag gilt der Antrag als zurückgezogen. Angenommen ist, dass das Unterrichtsjahr an diesem Tag
    endet. -/
theorem frage_ergaenzung_zu_spaet :
    antragsstand false (some ⟨2027, 7, 5⟩) ⟨2027, 7, 2⟩ ⟨2027, 7, 6⟩ = some .zurueckgezogen := by decide +kernel

open SchBG.Aenderung in
/-- **Frage:** Ihre Tochter bricht im Jänner 2027 die Schule ab, für die sie 1 250 Euro Schulbeihilfe bekommen hat. Darf sie alles
    behalten?
    **Antwort:** Nein, 625 Euro sind zurückzuzahlen. Die Beihilfe steht nur bis zum Ende des Abbruchmonats zu, das sind fünf
    Zehntel. Angenommen ist: rechtzeitig beantragt und eine Schule mit ganzen Schuljahren statt Semestern. Es ist außerdem kein
    Wechsel innerhalb desselben Bildungswegs. -/
theorem frage_abbruch_januar :
    cent 1250 (zehntel .vorBeginn (some 5)) = 62500 ∧
    SchBG.Rueckzahlung.rueckzahlungCent .minderungOderWegfall 125000 62500 = some 62500 := by decide

open SchBG.Aenderung in
/-- **Frage:** Im Dezember 2026 wird Ihr Vater arbeitslos und Ihr Familieneinkommen sinkt stark. Wie viel Beihilfe bekommen Sie
    noch nachgezahlt, wenn die erhöhte Jahresbeihilfe 2 000 Euro wäre?
    **Antwort:** 1 200 Euro, abzüglich der für Jänner bis Juni schon gezahlten gleichen Beihilfe. Das ist je ein Zehntel für jeden
    dieser sechs Monate. Sie müssen die Erhöhung beantragen, und für dieses Schuljahr muss schon angesucht worden sein.
    Vorausgesetzt sind eine wesentliche Einkommensminderung und voller Unterricht in jedem dieser Monate. -/
theorem frage_vater_arbeitslos :
    erhoehungBeantragbar .arbeitslosigkeitOderGleichSchwer .elternteil .ja true false ⟨2026, 12, 10⟩ = some .ja ∧
    erhoehungCent false 2000 0 4 alleMonate = some 120000 ∧
    erhoehungCent false 2000 20000 4 alleMonate = some 100000 := by decide +kernel

open SchBG.Rueckzahlung in
/-- **Frage:** Sie haben aus Versehen ein Einkommen nicht angegeben. Die Behörde will Geld zurück, und für nächstes Jahr haben Sie
    wieder Anspruch. Müssen Sie sofort alles zahlen?
    **Antwort:** Nein, wenn Sie die Beihilfe nicht durch bewusste Täuschung bekommen haben. Dann wird das Geld mit der neuen
    Beihilfe verrechnet, wenn das möglich und angebracht ist. Sonst bekommen Sie bis zu ein Jahr Aufschub oder dürfen in Raten
    zahlen. -/
theorem frage_vergessenes_einkommen :
    einbringung .nein true .ja = .aufrechnung ∧ einbringung .nein true .nein = .stundungOderRaten := by decide

open SchBG.Rueckzahlung in
/-- **Frage:** Die letzte zu viel gezahlte Rate kam im Juni 2026, und Sie haben nie im Ausland gelebt. Kann die Behörde das Geld
    2030 noch verlangen?
    **Antwort:** Nein. Die drei Jahre beginnen am 1. Jänner 2027 und enden mit 31. Dezember 2029. Angenommen ist, dass noch kein
    Bescheid über die Rückzahlung ergangen ist und nichts die Frist unterbrochen hat. -/
theorem frage_verjaehrung_2030 : verjaehrt ⟨2026, 6, 15⟩ ⟨2030, 1, 1⟩ 0 = some .ja := by decide +kernel

open SchBG.Rueckzahlung in
/-- **Frage:** Sie helfen jemandem wissentlich, mit falschen Angaben eine Schülerbeihilfe zu bekommen. Ist das strafbar?
    **Antwort:** Ja. Es ist eine Verwaltungsübertretung mit Geldstrafe bis 2 180 Euro oder Freiheitsstrafe bis sechs Wochen. Sieht
    ein anderes Gesetz für die Tat eine strengere Strafe vor, etwa wegen Beitrags zum Betrug, gilt dieses. -/
theorem frage_hilfe_strafbar :
    strafbar true true .ja .nein ⟨2026, 10, 1⟩ = some .ja ∧ strafbar true true .ja .ja ⟨2026, 10, 1⟩ = some .nein ∧
    strafrahmen ⟨2026, 10, 1⟩ = some ⟨2180, 6⟩ := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeVerfahren
