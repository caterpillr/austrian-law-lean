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
    **Antwort:** Nicht unbedingt. In der Regel sind es 25 Prozent, über der normalen Tages- oder Wochenarbeitszeit sind es Überstunden mit 50 Prozent.
    Der Zuschlag entfällt, wenn Sie die Stunden im selben Kalendervierteljahr oder in einem festgelegten Zeitraum von drei Monaten 1:1
    freibekommen. Kollektivvertrag und Gleitzeit können anderes ergeben. Ob Europarecht Teilzeitkräften darüber hinaus mehr gibt, ist offen. -/
theorem zuschlag_in_teilzeit :
    let t : Grundlagen.Datum := ⟨2027, 1, 1⟩
    let m := AZG.Dienstplan19b.muster
    zuschlagProzent t m false .nein none [] = some 25 ∧ ueberstundenMinuten 480 [600] = 120 ∧
    ausgleichImDreimonatszeitraum ⟨2027, 1, 15⟩ ⟨2027, 3, 31⟩ true none = .ja ∧
    zuschlagProzent t m false .ja none [] = some 0 ∧
    zuschlagProzent t m false .nein (some 0) [] = some 0 ∧
    gleitzeitZuschlagspflichtig 4800 4800 0 = 0 := by
  decide +kernel

open AZG.Teilzeit19d in
/-- **Frage:** Sie arbeiten Teilzeit und sollen heute länger bleiben. Müssen Sie das?
    **Antwort:** Nicht unbedingt. Gesetz, Kollektivvertrag oder Ihr Vertrag müssen Mehrarbeit vorsehen, und es braucht mehr Arbeit als sonst oder
    Vor- und Abschlussarbeiten. Sprechen wichtige Gründe auf Ihrer Seite dagegen, müssen Sie nicht. In einem Notfall fallen die ersten beiden
    Voraussetzungen weg, Ihre wichtigen Gründe zählen aber auch dann. -/
theorem mehrarbeit_in_teilzeit :
    let kein : AZG.Ueberstunden7.Notfall := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩
    let not' : AZG.Ueberstunden7.Notfall := ⟨.ja, .ja, .ja, .ja, .nein, .nein, .nein⟩
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.nein, .ja, .nein, .nein, kein⟩ = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.ja, .nein, .nein, .nein, kein⟩ = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.ja, .nein, .ja, .nein, kein⟩ = .ja ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.ja, .ja, .nein, .ja, kein⟩ = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.nein, .nein, .nein, .nein, not'⟩ = .ja ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false ⟨.nein, .nein, .nein, .ja, not'⟩ = .nein := by
  decide +kernel

open AZG.Dienstplan19b in
/-- **Frage:** Darf Ihr Chef Ihre Arbeitszeiten für nächste Woche ändern?
    **Antwort:** Nein, im Normalfall nicht. Sie müssen die neuen Zeiten zwei Wochen vor der Woche erfahren, außer in einem unvorhersehbaren
    Notfall oder bei einer eingehaltenen eigenen Frist aus Kollektivvertrag oder Betriebsvereinbarung. Auch dann braucht es ein vereinbartes
    Änderungsrecht und einen sachlichen Grund in der Arbeit, und weder wichtige Gründe von Ihnen noch eine Abmachung dürfen dagegenstehen.
    Bleiben Sie nicht ohne Rat einfach weg. -/
theorem dienstplan_naechste_woche :
    let kurz := { musterAenderung with mitgeteilt := ⟨2027, 3, 8⟩ }
    einseitigeAenderung ⟨2027, 3, 8⟩ muster false kurz = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 8⟩ muster false { kurz with eilfall := ⟨.ja, .ja, .ja⟩ } = .zulaessig ∧
    einseitigeAenderung ⟨2027, 3, 8⟩ muster false { kurz with kollektivfrist := ⟨.ja, .ja⟩ } = .zulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with vorbehalt := .nein } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with sachlich := .nein } = .unzulaessig := by
  decide +kernel

open AZG.Zeitguthaben19e in
/-- **Frage:** Sie kündigen und haben noch Plusstunden. Bekommen Sie die abgegolten?
    **Antwort:** Ja, grundsätzlich schon. Für normale Arbeitszeit gibt es 50 Prozent Zuschlag, außer Sie treten ohne wichtigen Grund vorzeitig aus.
    Der Kollektivvertrag kann den Zuschlag anders regeln oder die Kündigungsfrist verlängern, dann entfällt die Zahlung nur für Stunden, die
    Sie in dieser Zeit verbrauchen. Im Landes- oder Gemeindedienst und in einigen Berufen gelten andere Regeln. Machen Sie den Anspruch rasch
    geltend, er kann verfallen oder verjähren. -/
theorem plusstunden_bei_kuendigung :
    let t : Grundlagen.Datum := ⟨2027, 1, 1⟩
    abzugeltendeMinuten t muster 600 false 0 = some 600 ∧
    zuschlagNormal t muster .sonstige none = some 50 ∧
    zuschlagNormal t muster (.vorzeitigerAustritt .nein) none = some 0 ∧
    abgeltungCent 2000 600 0 = 20000 ∧ zuschlagNormal t muster .sonstige (some 0) = some 0 ∧
    abzugeltendeMinuten t muster 600 true 200 = some 400 ∧ abzugeltendeMinuten t muster 600 true 600 = some 0 ∧
    abzugeltendeMinuten t ⟨.landGemeindeOderVerband, [], []⟩ 600 false 0 = none := by
  decide +kernel

open AZG.Teilzeit19d in
/-- **Frage:** Sie arbeiten regelmäßig mehr als vereinbart. Zählt das beim Weihnachtsgeld mit?
    **Antwort:** Ja, wenn das Weihnachtsgeld nach dem Ausmaß der Arbeitszeit bemessen wird. Dann ist die regelmäßige Mehrarbeit zu
    berücksichtigen. Ein Anspruch auf Weihnachtsgeld entsteht dadurch aber nicht. -/
theorem weihnachtsgeld_mit_mehrarbeit :
    bemessungsMinuten ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster true 1200 240 = some 1440 ∧
    bemessungsMinuten ⟨2027, 1, 1⟩ AZG.Dienstplan19b.muster false 1200 240 = none := by
  decide +kernel

open AZG.Teilzeit19d in
/-- **Frage:** Im Betrieb wird eine Stelle mit mehr Stunden frei. Muss Ihr Chef Sie als Teilzeitkraft darüber informieren?
    **Antwort:** Ja, wenn die Stelle ausgeschrieben wird. Ein gut zugänglicher Aushang oder eine elektronische Nachricht genügt. Unterbleibt die
    Information, stehen Ihnen 100 Euro Schadenersatz zu, wenn der Kollektivvertrag nichts anderes regelt. Für Landes- und Gemeindebedienstete
    gilt das nicht. -/
theorem stelle_mit_mehr_stunden :
    let t : Grundlagen.Datum := ⟨2027, 1, 1⟩
    let m := AZG.Dienstplan19b.muster
    informationVerletzt t m ⟨true, false, true, .ja, .keine⟩ = .ja ∧
    informationVerletzt t m ⟨true, false, true, .ja, .allgemeinImBetrieb true true⟩ = .nein ∧
    informationVerletzt t m ⟨true, false, true, .ja, .elektronisch true⟩ = .nein ∧
    informationVerletzt t ⟨.landGemeindeOderVerband, [], []⟩ ⟨true, false, true, .ja, .keine⟩ = .offen ∧
    schadenersatz t m 1 false = .cent 10000 ∧ schadenersatz t m 1 true = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.TeilzeitUndDienstplan
