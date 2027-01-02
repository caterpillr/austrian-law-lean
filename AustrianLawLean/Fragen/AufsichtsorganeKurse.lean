import AustrianLawLean.StmkFischKursV.Kurs
import AustrianLawLean.StmkJagdKursV.Kurs
import AustrianLawLean.OoNaturwacheV.Eignung

/-!
# Fragen: Aufsichtsorgane, Kurse und Bestellung in der Steiermark und in Oberösterreich

Beispielfragen an die Module `StmkFischKursV/Kurs`, `StmkJagdKursV/Kurs` und `OoNaturwacheV/Eignung`. Die Antworten gelten mit den
Annahmen in den Dateiköpfen und nur nach den dort genannten Geltungstagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufsichtsorganeKurse

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Steiermark: Fischereiaufseherkurs -/

open StmkFischKursV.Kurs in
/-- **Frage:** Der Fischereiaufseherkurs in der Steiermark findet am 2. Juni 2025 statt, und Sie zahlen dafür 160 Euro. Darf der Kursbeitrag so hoch sein?
    **Antwort:** Ja. Seit dem 1. Juni 2025 darf der Kostenbeitrag einschließlich der Kursunterlagen für den Fischereiaufseherkurs höchstens
    160 Euro betragen (§ 8). -/
theorem frage_fisch_beitrag_2025 : kostenbeitragZulaessig .aufseher ⟨2025, 6, 2⟩ 16000 = some true := by decide +kernel

open StmkFischKursV.Kurs in
/-- **Frage:** Sie haben am 10. Juni 2025 beim Abschlusstest des Fischereiaufseherkurses in der Steiermark 15 von 20 Fragen richtig beantwortet. Haben Sie bestanden?
    **Antwort:** Nein. Ein positiver Test verlangt mindestens 16 richtige Antworten (§ 5 Abs 1). -/
theorem frage_fisch_test_nein : testErgebnis ⟨2025, 6, 10⟩ 15 = some false := by decide +kernel

open StmkFischKursV.Kurs in
/-- **Frage:** Sie haben den Test in der Steiermark am 15. Oktober 2025 nicht bestanden. Dürfen Sie ihn am 30. Dezember 2025 ohne neuen Kurs wiederholen?
    **Antwort:** Nein. Die Wiederholung ohne Kurs geht nur innerhalb von zwei Monaten, und das ist bis zum 15. Dezember 2025 (§ 5 Abs 1). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, rückt es auf den nächsten Werktag (Lesart). -/
theorem frage_fisch_wiederholung_nein : wiederholungOhneKurs ⟨2025, 10, 15⟩ ⟨2025, 12, 30⟩ 0 = some nein := by decide +kernel

/-! ## Steiermark: Weiterbildungskurs für Jagdaufsichtsorgane -/

open StmkJagdKursV.Kurs in
/-- **Frage:** Ihre steirische Aufsichtsjägerprüfung war am 1. März 2021. Sie sollen am 2. März 2026 als Jagdaufsichtsorgan bestellt werden. Gilt für Sie die Verordnung über den Weiterbildungskurs, wenn Sie noch nicht bestellt sind?
    **Antwort:** Ja. Die Prüfung liegt am Tag der beabsichtigten Bestellung länger als fünf Jahre zurück (§ 1 Abs 2); für bereits bestellte Organe ist der Satzbau offen. Ob Sie den Kurs für die Bestellung brauchen, regelt das Jagdgesetz (§ 34 Abs 5, Modul `StmkJagdG/Jagdschutz`). -/
theorem frage_jagd_geltung_ja : imSinneDerVerordnung false ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some ja := by decide +kernel

open StmkJagdKursV.Kurs in
/-- **Frage:** Der Weiterbildungskurs für Jagdaufsichtsorgane in der Steiermark soll 85 Euro kosten. Ist das zulässig?
    **Antwort:** Nein. Der Kostenbeitrag darf höchstens 80 Euro betragen (§ 6). -/
theorem frage_jagd_beitrag_nein : kostenbeitragZulaessig ⟨2026, 1, 1⟩ 8500 = some false := by decide +kernel

/-! ## Oberösterreich: Naturwacheorgane -/

open OoNaturwacheV.Eignung in
/-- **Frage:** Sie sind österreichische Staatsbürgerin und am 1. Januar 2027 20 Jahre alt. Können Sie als Naturwacheorgan bestellt werden?
    **Antwort:** Nein. Man muss am Tag der Bestellung das 21. Lebensjahr vollendet haben (§ 1 Abs 1 Z 2). Das Alter sagt nichts über Ihre
    Eignung aus; die Frage ist damit mit „nein“ beantwortet, auch wenn alles andere passt. -/
theorem frage_ooe_alter_nein :
    bestellbar true false ⟨2006, 1, 2⟩ ⟨2027, 1, 1⟩ ja ja ja ja = some nein := by decide +kernel

open OoNaturwacheV.Eignung in
/-- **Frage:** Sie sind nicht österreichische Staatsbürgerin, 41 Jahre alt, und über Ihre Eignung und Prüfung in Oberösterreich ist noch nicht entschieden. Können Sie als Naturwacheorgan bestellt werden?
    **Antwort:** Nein. Die Staatsbürgerschaft fehlt, und das genügt für ein „nein“, auch wenn die übrigen Voraussetzungen offen sind (§ 1 Abs 1 Z 1). -/
theorem frage_ooe_staatsbuergerschaft_nein :
    bestellbar false false ⟨1986, 1, 1⟩ ⟨2027, 1, 1⟩ offen offen offen offen = some nein := by decide +kernel

open OoNaturwacheV.Eignung in
/-- **Frage:** Sie sind 31 Jahre alt, österreichische Staatsbürgerin, nicht wegen einer der in § 54 Abs 4 Oö. NSchG genannten Straftaten verurteilt, und Ihre Eignung und Verlässlichkeit sind festgestellt. Die Prüfung ist noch offen. Können Sie bestellt werden?
    **Antwort:** Das ist offen. Solange das Ergebnis der schriftlichen oder mündlichen Prüfung aussteht, kann die Bestellung nicht festgestellt werden; „nein“ ist die Antwort nicht, weil die übrigen Voraussetzungen erfüllt sein können (§ 1 Abs 2). -/
theorem frage_ooe_pruefung_offen :
    bestellbar true false ⟨1996, 1, 1⟩ ⟨2027, 1, 1⟩ ja ja offen offen = some offen := by decide +kernel

end AustrianLawLean.Fragen.AufsichtsorganeKurse
