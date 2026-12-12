import AustrianLawLean.HOPFRG.Anspruch
import AustrianLawLean.HOPFRG.Hoehe
import AustrianLawLean.HOPFRG.Verfahren

/-!
# Fragen: Heimopferrente

Beispielfragen an die Module `HOPFRG/Anspruch.lean`, `HOPFRG/Hoehe.lean` und `HOPFRG/Verfahren.lean`. Die Antworten gelten im
Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Rechnungen und die Betragsrechnung, die keine
Kundmachung der Jahresbeträge ist). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heimopferrente

open AustrianLawLean.Grundlagen.Wertung

open HOPFRG.Anspruch in
/-- **Frage:** Ich wurde 1972 als Kind in einem Kinderheim misshandelt und habe dafür vom Heimträger eine Entschädigung bekommen.
    Ich bin 58 und noch im Beruf. Habe ich schon Anspruch auf die Heimopferrente? **Antwort:** Nein, noch nicht. Der Anspruch
    entsteht ab der Zuerkennung einer Eigenpension, spätestens mit dem Monat nach Erreichen des Regelpensionsalters (§ 1 Abs 1 HOG).
    Gleichgestellt sind nur die Fälle des Abs 3 und 3a (etwa Mindestsicherung bei dauerhafter Arbeitsunfähigkeit). Das Modell setzt
    die Unterbringung als entschieden („ja“) voraus. -/
theorem frage_noch_im_beruf :
    pruefen { gewaltAm := ⟨1972, 5, 1⟩, weg := .entschaedigung, alsKindOderJugendlicher := true, pension := ohnePension,
              unterbringung := .ja } = .keineRentenvoraussetzung := by decide

open HOPFRG.Anspruch in
/-- **Frage:** Ich war 1999 in einem Heim, die Gewalt war am 31. Dezember 1999. Zählt das noch? **Antwort:** Ja, der
    31. Dezember 1999 ist der letzte Tag des Zeitraums, der 1. Jänner 2000 nicht mehr (§ 1 Abs 1 HOG: „bis zum 31. Dezember 1999“).
    Gleiches gilt am Anfang: erst der 10. Mai 1945 zählt, nicht der 9. Mai 1945. -/
theorem frage_ende_des_zeitraums :
    imZeitraum ⟨1999, 12, 31⟩ = true ∧ imZeitraum ⟨2000, 1, 1⟩ = false ∧
    imZeitraum ⟨1945, 5, 10⟩ = true ∧ imZeitraum ⟨1945, 5, 9⟩ = false := by decide

open HOPFRG.Hoehe in
/-- **Frage:** Wie hoch ist die Heimopferrente 2026? **Antwort:** Nach der Rechnung des § 2 HOG (300 € ab 2017, jedes Jahr
    mit dem ASVG-Anpassungsfaktor vervielfacht und auf 10 Cent gerundet, für 2018 der Faktor 1,022 nach § 19a) ergeben sich im Modell
    410,20 € monatlich. Das ist eine Rechnung aus dem Gesetzestext; eine Kundmachung der Jahresbeträge ist im RIS nicht gefunden. -/
theorem frage_hoehe_2026 : betragJahr 2026 = some 41020 := by decide

open HOPFRG.Hoehe in
/-- **Frage:** Ich bekomme nach dem Verbrechensopfergesetz (VOG) einen Ersatz des Verdienstentganges von 150 € im Monat. Wie viel
    Heimopferrente bleibt 2026? **Antwort:** Im Modell 260,20 €: Der VOG-Ersatz wird angerechnet (§ 2 Abs 1 Satz 2 HOG). Liegt er
    bei 410,20 € oder darüber, bleibt nichts. Dass die Anrechnung ein Abzug vom Betrag ist, ist eine Lesart. -/
theorem frage_vog_anrechnung :
    (betragJahr 2026).map (fun b => rente b 15000) = some 26020 ∧
    (betragJahr 2026).map (fun b => rente b 41020) = some 0 := by decide

open HOPFRG.Verfahren in
/-- **Frage:** Ich beantrage die Rente am 2. Juli 2018. Ab wann bekomme ich sie? **Antwort:** Ab 1. August 2018. Die Jahresfrist
    ab Inkrafttreten (1. Juli 2017) endete im Modell am 30. Juni 2018 (Lesart); später Beantragte bekommen die Rente mit dem
    Monat nach dem Antrag (§ 5 Abs 1 HOG). Wer am 30. Juni 2018 beantragt hatte, bekam sie ab 1. Juli 2017. -/
theorem frage_antrag_juli_2018 :
    beginn inkrafttreten inkrafttreten ⟨2018, 7, 2⟩ = ⟨2018, 8, 1⟩ ∧
    beginn inkrafttreten inkrafttreten ⟨2018, 6, 30⟩ = ⟨2017, 7, 1⟩ := by decide

open HOPFRG.Verfahren in
/-- **Frage:** Ich beziehe die Heimopferrente und muss eine Freiheitsstrafe verbüßen; ich darf sie im elektronisch überwachten
    Hausarrest verbüßen. Ruht meine Rente? **Antwort:** Nein. Der Anspruch ruht für die Dauer der Verbüßung einer Freiheitsstrafe, nicht aber bei
    Anhaltung im elektronisch überwachten Hausarrest (§ 5 Abs 6 HOG). Bei der Verbüßung in der Anstalt ruht er. -/
theorem frage_hausarrest : ruhen .hausarrest = .ruhtNichtAusdruecklich ∧ ruhen .freiheitsstrafe = .ruht := by decide

end AustrianLawLean.Fragen.Heimopferrente
