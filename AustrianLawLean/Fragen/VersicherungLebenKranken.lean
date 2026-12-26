import AustrianLawLean.VersVG.Bezugsrecht
import AustrianLawLean.VersVG.KrankenAnpassung
import AustrianLawLean.VersVG.Rueckkauf
import AustrianLawLean.VersVG.RuecktrittLeben

/-!
# Fragen: Lebens- und Krankenversicherung

Beispielfragen zu `VersVG.Leben`, `VersVG.Bezugsrecht`, `VersVG.Rueckkauf`, `VersVG.RuecktrittLeben`, `VersVG.Kranken` und `VersVG.KrankenAnpassung` (§§ 159 bis 178n VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungLebenKranken

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Leben in
/-- **Frage:** Jemand will eine Ablebensversicherung auf Ihr Leben abschließen. Geht das ohne Sie? **Antwort:** Nein, Sie müssen schriftlich zustimmen, sonst ist der Vertrag ungültig. Ausnahme: Es sind nur die gewöhnlichen Kosten der Beerdigung versichert. Fragt der Versicherer nach Ihrer Gesundheit, müssen auch Sie richtig antworten. -/
theorem frage_leben_zustimmung :
    einwilligungNoetig ⟨true, 10000000, none, 800000, some 900000⟩ = true ∧ zustimmungGenuegt true .keineSchriftliche = .nein ∧ zustimmungGenuegt true .selbst = .ja ∧
    einwilligungNoetig ⟨true, 800000, none, 800000, some 900000⟩ = false := by decide

open VersVG.Bezugsrecht in
/-- **Frage:** Sie haben sich getrennt. In Ihrer Lebensversicherung steht noch der frühere Partner. Bekommt er das Geld, wenn Sie sterben? **Antwort:** Ja, der Versicherer zahlt in der Regel an die Person, die ihm genannt wurde. Ob sie das Geld nach einer Scheidung behalten darf, ist nicht geklärt. Verlassen Sie sich nicht darauf: Nennen Sie dem Versicherer jemand anderen, am besten schriftlich. Das geht immer, außer die Begünstigung ist ausdrücklich unwiderruflich. -/
theorem frage_bezugsrecht_trennung :
    zahlungBefreit false .nichts = .ja ∧ darfBehalten .nichts = .offen ∧ darfAendern .keine = true ∧ darfAendern .unwiderruflich = false := by decide

open VersVG.Leben in
/-- **Frage:** Ein Angehöriger mit Lebensversicherung ist gestorben, und Sie sollen das Geld bekommen. Wie schnell müssen Sie das melden? **Antwort:** Schicken Sie die Meldung binnen drei Tagen nach dem Tod ab. Haben Sie erst später davon erfahren, melden Sie es dann sofort. Auf Verlangen müssen Sie auch Auskunft geben und Belege beschaffen. -/
theorem frage_tod_melden :
    meldepflichtiger true true = .berechtigter ∧ rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 9⟩ false = .ja ∧ rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 10⟩ false = .nein ∧
    rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ true = .ja := by decide +kernel

open VersVG.Rueckkauf in
/-- **Frage:** Sie wollen aus Ihrer Lebensversicherung aussteigen, in die Sie jeden Monat einzahlen. Geht das? **Antwort:** Ja, meist zum Ende des laufenden Monats. Ist eine Jahresprämie in Raten vereinbart, erst zum Ende des Versicherungsjahres. Eine geförderte Zukunftsvorsorge bindet Sie zehn Jahre. Wer sie mit 50 oder später beantragt hat, kann bis zur Pension gebunden sein. Muss der Versicherer das Kapital sicher einmal zahlen, bekommen Sie den Rückkaufswert. Einen Abzug darf er nur machen, wenn er vereinbart und angemessen ist. Sie können auch verlangen, dass keine Prämien mehr zu zahlen sind und die Versicherung kleiner weiterläuft. Stellen Sie die Zahlung nicht einfach ein, sonst können Sie den Schutz verlieren. -/
theorem frage_leben_kuendigen :
    kuendbar true true = true ∧ wirktZum ⟨2026, 10, 6⟩ ⟨2026, 10, 31⟩ ⟨2026, 11, 30⟩ = ⟨2026, 10, 31⟩ ∧ wirktZum ⟨2026, 10, 6⟩ ⟨2027, 2, 28⟩ ⟨2028, 2, 29⟩ = ⟨2027, 2, 28⟩ ∧
    nochGebunden ⟨2016, 10, 4⟩ ⟨2026, 10, 3⟩ (.jahre 10) = some true ∧ nochGebunden ⟨2016, 10, 4⟩ ⟨2028, 10, 3⟩ (.bisPension none) = some true ∧
    rueckkaufswertGebuehrt true .kuendigung = true ∧ rueckkaufswertGebuehrt true .kuendigungPraemienverzug = false ∧ wert ⟨2024, 3, 1⟩ 500000 0 50000 ⟨false, false, .nein⟩ = some (.fest 500000) ∧
    umwandlung ⟨2024, 3, 1⟩ 1400000 none = some (.praemienfrei 1400000) := by decide

open VersVG.RuecktrittLeben in
/-- **Frage:** Sie haben 2005 eine Lebensversicherung abgeschlossen und nie erfahren, dass Sie zurücktreten dürfen. Geht das noch? **Antwort:** Ja, wenn Sie den Vertrag als Verbraucher geschlossen haben und er kein Gruppenvertrag ist, sogar nach seinem Ende. Sie bekommen Ihre Prämien zurück, ohne Versicherungssteuer, ohne den Teil für den Todesfallschutz und ohne das, was Sie schon ausgezahlt bekamen. Rechnen Sie vorher nach, denn oft ist der Vertrag inzwischen mehr wert. Belehrt Sie der Versicherer jetzt doch noch, kann eine kurze Frist laufen, je nach Vertragsjahr zwei Wochen oder 30 Tage. Lassen Sie sich dann sofort beraten. -/
theorem frage_leben_spaet_zurueck :
    let f : Fall := { beispiel with vertrag := ⟨2005, 3, 1⟩, belehrt := none, abgesendet := ⟨2026, 11, 3⟩, zugegangen := ⟨2026, 11, 4⟩ }
    wirksam f = some .ja ∧ wirksam { f with gruppe := true } = some .nein ∧ wirksam { f with belehrt := some ⟨2026, 9, 1⟩ } = some .offen ∧
    (frist f).2 = 30 ∧ (frist { f with vertrag := ⟨2003, 3, 4⟩ }).2 = 14 ∧
    rueckzahlung 2600000 [(.versicherungssteuer, 100000), (.risikopraemie, 10000), (.schonAusgezahlt, 1700000)] = 790000 := by decide +kernel

open VersVG.Kranken in
/-- **Frage:** Sie sind krank geworden und brauchen teure Behandlungen. Kann Ihre private Krankenversicherung Sie deswegen kündigen? **Antwort:** Nein, der Vertrag läuft auf Lebenszeit. Ausnahmen gibt es für Gruppenverträge und für die Versicherung Ihres Verdienstausfalls. Zahlen Sie Prämien trotz Mahnung nicht, kann der Versicherer kündigen. Haben Sie beim Abschluss etwas falsch angegeben, kann er deswegen nur drei Jahre lang aussteigen, bei Arglist auch später. -/
theorem frage_kranken_kuendigung :
    ordentlichKuendbar ⟨2015, 5, 5⟩ .kosten false false = false ∧ ordentlichKuendbar ⟨2015, 5, 5⟩ .kosten true false = true ∧ ordentlichKuendbar ⟨2015, 5, 5⟩ .krankengeld false false = true ∧
    nochAufloesbar ⟨2020, 10, 6⟩ ⟨2023, 10, 7⟩ .nein = some .nein ∧ nochAufloesbar ⟨2020, 10, 6⟩ ⟨2023, 10, 7⟩ .ja = some .ja := by decide +kernel

open VersVG.KrankenAnpassung in
/-- **Frage:** Ihre private Krankenversicherung wird teurer. Müssen Sie das hinnehmen? **Antwort:** Nur, wenn der Vertrag die Erhöhung vorsieht und einer der Gründe aus dem Gesetz vorliegt, etwa mehr Behandlungen bei allen Versicherten Ihres Tarifs. Dass Sie älter oder kränker geworden sind, reicht nicht. Die Erhöhung gilt nie rückwirkend. Sie können verlangen, dass die Prämie gleich bleibt und dafür die Leistung angemessen sinkt. -/
theorem frage_kranken_teurer :
    grundErlaubt false .inanspruchnahme = true ∧ grundErlaubt false .alter = false ∧ grundErlaubt false .gesundheit = false ∧ wirktAb ⟨2026, 10, 6⟩ ⟨2026, 9, 1⟩ = ⟨2026, 11, 1⟩ ∧
    mussAnbieten true true = true := by decide

open VersVG.Kranken in
/-- **Frage:** Sie bekommen ein Kind und sind privat krankenversichert. Ist das Kind mitversichert? **Antwort:** Nicht von selbst. Sind Sie voll privat versichert, können Sie binnen zwei Monaten ab der Geburt verlangen, dass der Versicherer das Kind ab der Geburt aufnimmt, ohne Wartezeit. Bei einem höheren Risiko darf er einen angemessenen Zuschlag verlangen. Haben Sie nur eine Zusatzversicherung, gibt es dieses Recht nicht. -/
theorem frage_kranken_kind :
    kindAufnehmen ⟨2020, 3, 3⟩ true ⟨2026, 10, 6⟩ ⟨2026, 12, 7⟩ = some .ja ∧ kindAufnehmen ⟨2020, 3, 3⟩ true ⟨2026, 10, 6⟩ ⟨2026, 12, 9⟩ = some .nein ∧
    kindAufnehmen ⟨2020, 3, 3⟩ false ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = some .nein := by decide +kernel

open VersVG.KrankenAnpassung in
/-- **Frage:** Sie sind über die Firma privat krankenversichert und gehen in Pension. Können Sie die Versicherung behalten? **Antwort:** Ja, meist als einzelne Versicherung. Sie müssen beim Eintritt in die Gruppe versicherbar gewesen sein, und der Versicherer darf Sie nicht wegen einer Vertragsverletzung gekündigt haben. Erklären Sie es ihm binnen eines Monats ab dem Ausscheiden. Hat er Sie erst später auf dieses Recht hingewiesen, zählt der Monat ab dem Hinweis, ohne Hinweis läuft keine Frist. Ihre Erklärung sollte in dieser Zeit bei ihm ankommen. Eine neue Gesundheitsprüfung gibt es nicht. Für die Prämie zählt Ihr Alter beim Eintritt in die Gruppe, wenn das 1995 oder später war. -/
theorem frage_kranken_pension :
    weiterEinzeln ⟨⟨2026, 9, 1⟩, some ⟨2026, 10, 6⟩, true, false, ⟨2026, 11, 6⟩, ⟨2026, 11, 6⟩⟩ = .ja ∧ weiterEinzeln ⟨⟨2026, 9, 1⟩, some ⟨2026, 10, 6⟩, true, false, ⟨2026, 11, 6⟩, ⟨2026, 11, 7⟩⟩ = .offen ∧
    weiterEinzeln ⟨⟨2026, 9, 1⟩, some ⟨2026, 10, 6⟩, true, false, ⟨2026, 11, 7⟩, ⟨2026, 11, 7⟩⟩ = .nein ∧ weiterEinzeln ⟨⟨2026, 9, 1⟩, some ⟨2026, 10, 6⟩, false, false, ⟨2026, 11, 6⟩, ⟨2026, 11, 6⟩⟩ = .nein ∧
    weiterEinzeln ⟨⟨2026, 9, 1⟩, some ⟨2026, 10, 6⟩, true, true, ⟨2026, 11, 6⟩, ⟨2026, 11, 6⟩⟩ = .nein ∧ weiterEinzeln ⟨⟨2026, 9, 1⟩, none, true, false, ⟨2029, 5, 8⟩, ⟨2029, 5, 8⟩⟩ = .ja ∧ alterFuerPraemie ⟨1996, 3, 4⟩ 30 false = some 30 := by decide +kernel

end AustrianLawLean.Fragen.VersicherungLebenKranken
