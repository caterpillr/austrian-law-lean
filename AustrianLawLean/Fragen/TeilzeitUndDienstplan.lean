import AustrianLawLean.AZG.Teilzeit19d
import AustrianLawLean.AZG.Zeitguthaben19e

/-!
# Fragen: Teilzeit, Dienstplan und Plusstunden

Beispielfragen zu §§ 19c bis 19f AZG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.TeilzeitUndDienstplan

open AZG.Teilzeit19d in
/-- **Frage:** Sie arbeiten Teilzeit und bleiben länger. Bekommen Sie dafür einen Zuschlag?
    **Antwort:** Nicht unbedingt. Grundsätzlich sind es 25 Prozent. Er entfällt, wenn Sie die Stunden im selben Kalendervierteljahr
    1:1 als Zeitausgleich bekommen. Kollektivvertrag und Gleitzeit können anderes ergeben. -/
theorem zuschlag_in_teilzeit :
    zuschlagProzent false .nein none [] = some 25 ∧
    ausgleichImDreimonatszeitraum ⟨2027, 1, 15⟩ ⟨2027, 3, 31⟩ true none = .ja ∧
    zuschlagProzent false .ja none [] = some 0 ∧
    zuschlagProzent false .nein (some 0) [] = some 0 ∧
    gleitzeitZuschlagspflichtig 4800 4800 0 = 0 := by
  decide +kernel

open AZG.Teilzeit19d in
/-- **Frage:** Sie arbeiten Teilzeit und sollen heute länger bleiben. Müssen Sie das?
    **Antwort:** Nicht unbedingt. Gesetz, Kollektivvertrag oder Ihr Vertrag müssen Mehrarbeit vorsehen. Außerdem braucht es mehr
    Arbeit als sonst oder Vor- und Abschlussarbeiten. Sprechen wichtige Gründe auf Ihrer Seite dagegen, müssen Sie nicht. -/
theorem mehrarbeit_in_teilzeit :
    let kein : AZG.Ueberstunden7.Notfall := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.nein, .ja, .nein, .nein, kein⟩ = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.ja, .nein, .nein, .nein, kein⟩ = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.ja, .nein, .ja, .nein, kein⟩ = .ja ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.ja, .ja, .nein, .ja, kein⟩ = .nein := by
  decide +kernel

open AZG.Dienstplan19b in
/-- **Frage:** Darf Ihr Chef Ihre Arbeitszeiten für nächste Woche ändern?
    **Antwort:** Nein, im Normalfall nicht. Sie müssen die neuen Zeiten zwei Wochen vor der Woche erfahren. Eine Ausnahme gibt es bei
    einem unvorhersehbaren Notfall oder wenn ein Kollektivvertrag oder eine Betriebsvereinbarung eine eigene Frist vorsieht. -/
theorem dienstplan_naechste_woche :
    let kurz := { musterAenderung with mitgeteilt := ⟨2027, 3, 8⟩ }
    einseitigeAenderung ⟨2027, 3, 8⟩ muster false kurz = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 8⟩ muster false { kurz with eilfall := ⟨.ja, .ja, .ja⟩ } = .zulaessig ∧
    einseitigeAenderung ⟨2027, 3, 8⟩ muster false { kurz with kollektivfrist := ⟨.ja, .ja⟩ } = .zulaessig := by
  decide +kernel

open AZG.Zeitguthaben19e in
/-- **Frage:** Sie kündigen und haben noch Plusstunden. Bekommen Sie die abgegolten?
    **Antwort:** Ja, grundsätzlich schon. Für normale Arbeitszeit gibt es 50 Prozent Zuschlag, außer Sie treten ohne wichtigen Grund
    vorzeitig aus; der Grundlohn bleibt auch dann. Ein Kollektivvertrag kann den Zuschlag anders regeln oder stattdessen die
    Kündigungsfrist verlängern. -/
theorem plusstunden_bei_kuendigung :
    abzugeltendeMinuten 600 false 0 = 600 ∧
    zuschlagNormal ⟨2027, 1, 1⟩ muster .sonstige none = some 50 ∧
    zuschlagNormal ⟨2027, 1, 1⟩ muster (.vorzeitigerAustritt .nein) none = some 0 ∧
    abgeltungCent 2000 600 0 = 20000 ∧ zuschlagNormal ⟨2027, 1, 1⟩ muster .sonstige (some 0) = some 0 ∧
    abzugeltendeMinuten 600 true 600 = 0 := by
  decide +kernel

open AZG.Teilzeit19d in
/-- **Frage:** Sie arbeiten regelmäßig mehr als vereinbart. Zählt das beim Weihnachtsgeld mit?
    **Antwort:** Ja, wenn das Weihnachtsgeld nach dem Ausmaß der Arbeitszeit bemessen wird. Dann ist die regelmäßige Mehrarbeit zu
    berücksichtigen. Ein Anspruch auf Weihnachtsgeld entsteht dadurch aber nicht. -/
theorem weihnachtsgeld_mit_mehrarbeit :
    bemessungsMinuten true 1200 240 = some 1440 ∧ bemessungsMinuten false 1200 240 = none := by
  decide

open AZG.Teilzeit19d in
/-- **Frage:** Im Betrieb wird eine Stelle mit mehr Stunden frei. Muss Ihr Chef Sie als Teilzeitkraft darüber informieren?
    **Antwort:** Ja. Ein gut zugänglicher Aushang oder eine elektronische Nachricht genügt. Unterbleibt die Information, stehen Ihnen
    100 Euro Schadenersatz zu, wenn der Kollektivvertrag nichts anderes regelt. -/
theorem stelle_mit_mehr_stunden :
    informationVerletzt ⟨2027, 1, 1⟩ ⟨true, false, .ja, .keine⟩ = .ja ∧
    informationVerletzt ⟨2027, 1, 1⟩ ⟨true, false, .ja, .allgemeinImBetrieb true true⟩ = .nein ∧
    informationVerletzt ⟨2027, 1, 1⟩ ⟨true, false, .ja, .elektronisch true⟩ = .nein ∧
    schadenersatz ⟨2027, 1, 1⟩ 1 false = .cent 10000 ∧ schadenersatz ⟨2027, 1, 1⟩ 1 true = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.TeilzeitUndDienstplan
