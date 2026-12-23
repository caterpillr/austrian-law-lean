import AustrianLawLean.HBeG.Betreuung
import AustrianLawLean.HBeG.Foerderung
import AustrianLawLean.KSchG.Heimvertrag

/-!
# Fragen: Pflege zu Hause und im Heim

Beispielfragen an die Module von AP 52. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pflege

/-! ## Pflege zu Hause und im Heim: 24-Stunden-Betreuung und Heimvertrag -/

open HBeG.Betreuung in
/-- **Frage:** Meine Mutter hat Pflegegeld der Stufe 2 und eine Demenzdiagnose, rund um die Uhr ist
    jemand nötig. Ich will eine Betreuungskraft anstellen, die 14 Tage bei ihr wohnt und dann 14 Tage
    frei hat (48 Stunden pro Woche vereinbart). Gelten dafür die Sonderregeln des Hausbetreuungsgesetzes?
    **Antwort:** Ja, nach § 1 Abs 2 Z 2 lit b HBeG genügt Pflegegeld der Stufe 1 oder 2, wenn wegen einer
    nachweislichen Demenzerkrankung ein ständiger Betreuungsbedarf besteht. Ohne Demenz bräuchte es
    mindestens Stufe 3. -/
theorem frage_demenz_stufe_2 :
    gilt { arbeitgeber := .angehoeriger, pflegestufe := 2, demenzStaendigerBedarf := true } = true ∧
    gilt { arbeitgeber := .angehoeriger, pflegestufe := 2 } = false := by
  decide

open HBeG.Betreuung in
/-- **Frage:** Unsere Betreuerin arbeitet in der Woche täglich neun Stunden einschließlich
    Arbeitsbereitschaft, also 63 Stunden, und das zwei Wochen lang (126 Stunden). Ist das mit dem
    Hausbetreuungsgesetz vereinbar?
    **Antwort:** Ja, nach § 3 Abs 2 HBeG dürfen es in zwei aufeinander folgenden Wochen 128 Stunden sein.
    Das Arbeitszeitgesetz gilt für diese Arbeitsverhältnisse nicht (§ 1 Abs 2 Z 4 AZG); nur zum
    Vergleich: nach dessen Maßstab läge eine Woche mit 63 Stunden über der Höchstgrenze von 60
    Stunden. -/
theorem frage_126_stunden :
    zweiWochenZulaessig (2 * 63 * 60) 0 = true ∧
    AZG.Arbeitszeit.hoechstgrenzenVerstoesse [9, 9, 9, 9, 9, 9, 9]
      = [AZG.Arbeitszeit.Verstoss.wochenarbeitszeit] := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Mein Vater war zehn Tage im Spital, sein Heimplatz blieb bestehen. Muss das Heim in
    dieser Zeit das Entgelt mindern, wenn es sich pro Tag 15 Euro erspart?
    **Antwort:** Ja, nach § 27f Satz 2 KSchG mindert sich das Entgelt um die ersparten Leistungen,
    bei zehn Tagen Abwesenheit im Beispiel um 150 Euro (Lesart A: für die ganze Abwesenheit). Nach
    Lesart B (nur die Tage ab dem vierten) wären es 105 Euro; offen. Bei einer Abwesenheit von nur drei Tagen sieht
    das Modell keine Minderung vor (Lesart: mehr als drei Tage insgesamt). -/
theorem frage_spital_zehn_tage :
    abwesenheitsMinderung 10 1500 = 15000 ∧ abwesenheitsMinderung 3 1500 = 0 ∧
    abwesenheitsMinderungAbVierterTag 10 1500 = 10500 := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Das Heim verlangt als Kaution vier Monatsentgelte zu je 3 200 Euro. Ist das erlaubt?
    **Antwort:** Nein, nach § 27g Abs 1 KSchG darf die Kaution höchstens ein Monatsentgelt betragen
    (3 200 Euro), wird das Entgelt ganz oder teilweise vom Träger der Sozialhilfe geleistet, höchstens 300
    Euro. -/
theorem frage_kaution :
    kautionZulaessig false 320000 (4 * 320000) = false ∧
    kautionZulaessig false 320000 320000 = true ∧
    kautionZulaessig true 320000 30000 = true ∧
    kautionZulaessig true 320000 320000 = false := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Meine Mutter hat im Heim einen Monat lang das Entgelt nicht bezahlt. Darf das Heim ihr
    schon kündigen?
    **Antwort:** Nein, nach § 27i Abs 1 Z 4 KSchG braucht es einen Rückstand von mindestens zwei
    Monaten und eine ordnungsgemäße Ermahnung nach § 27e Abs 2 KSchG (Ladung von Vertreter und
    Vertrauensperson mit eingeschriebenem Brief, Abschrift). Mit beidem kündigt das Heim mit einem Monat
    Frist zum Monatsende. -/
theorem frage_zahlungsverzug :
    pruefeKuendigung { grund := .zahlungsverzug, abhilfeErgriffen := false, ermahnung := some ermahnungOk, verzugMonate := 1,
                       kuendigungsMonat := 5 } = .keinWichtigerGrund ∧
    pruefeKuendigung { grund := .zahlungsverzug, abhilfeErgriffen := false, ermahnung := some ermahnungOk, verzugMonate := 2,
                       kuendigungsMonat := 5 } = .zulaessigZumEnde 6 := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Mein Vater ist am zehnten Tag des Monats gestorben, das Heimentgelt von 3 000 Euro
    für den ganzen Monat (30 Tage) war schon vorausbezahlt. Bekommen wir etwas zurück?
    **Antwort:** Ja, nach § 27h Abs 2 KSchG wird der Heimvertrag durch den Tod aufgehoben, und das im
    Voraus gezahlte Entgelt ist dem Rechtsnachfolger anteilig zu erstatten: im Beispiel 2 000 Euro für
    die 20 Tage nach dem Tod. -/
theorem frage_tod_vorauszahlung :
    erstattungBeiTod 300000 30 10 = 200000 := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Mein Vater stört den Heimbetrieb schwer. Das Heim hat ihn ermahnt und mit ihm gesprochen, aber keine
    zumutbare Behandlung organisiert. Darf es trotzdem kündigen?
    **Antwort:** Nein, nicht wegen der Störung (§ 27i Abs 1 Z 3 KSchG), unter der Annahme, dass die Behandlung dem Heim
    zumutbar war: Der OGH (3 Ob 268/09x; 7 Ob 102/16z, nach ErläutRV 202 BlgNR XXII. GP) verlangt, dass der Träger alle ihm zumutbaren Maßnahmen ergriffen hat. Dass er im Allgemeinen
    auch für eine entsprechende medizinische, psychotherapeutische oder psychologische Behandlung zu sorgen hat, hält der
    Justizausschuss fest (AB 377 BlgNR XXII. GP). Andere Kündigungsgründe (etwa Z 2 oder Z 4) betrifft die Antwort nicht. -/
theorem frage_stoerung_massnahme_unterlassen (w : Grundlagen.Wertung.Wertung) :
    grundLiegtVorW
      { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true, alleZumutbarenErgriffen := .nein,
        unzumutbar := w, kuendigungsMonat := 5 } = .nein :=
  unterlassene_massnahme_kein_grund _ rfl rfl

open KSchG.Heimvertrag in
/-- **Frage:** Es gab gegen die Störungen gar keine Maßnahme, die dem Heim zumutbar gewesen wäre. Kann es kündigen, obwohl
    es keine ergriffen hat?
    **Antwort:** Offen. Nach dem OGH (3 Ob 268/09x, 7 Ob 102/16z) und den Materialien kommt es darauf an, dass alle zumutbaren Maßnahmen ergriffen wurden; der Wortlaut spricht
    von ‚ergriffenen‘ Maßnahmen. Eine Entscheidung dazu fand sich nicht. Die übrigen Voraussetzungen sind im Beispiel
    angenommen. -/
theorem frage_stoerung_keine_massnahme_moeglich :
    pruefeKuendigung
      { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := false, alleZumutbarenErgriffen := .ja,
        ohnePflegezusage := .ja, unzumutbar := .ja, kuendigungsMonat := 5 } = .wichtigerGrundOffen := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Das Heim hat sich meiner Mutter gegenüber vertraglich zu besonderen Pflegeleistungen verpflichtet. Darf es ihr kündigen, weil sie den Heimbetrieb schwer stört?
    **Antwort:** Nein, unter der Annahme, dass es eine solche Verpflichtung zu besonderen Pflegeleistungen ist: Nach OGH 7 Ob 102/16z (und ErläutRV 202 BlgNR XXII. GP) kann sich der
    Träger dann nicht auf § 27i Abs 1 Z 3 berufen. Im Wortlaut steht das nicht, und der OGH hat den Satz dort nur
    wiedergegeben, nicht angewendet. Andere Kündigungsgründe (etwa Z 2 oder Z 4)
    betrifft die Antwort nicht. -/
theorem frage_stoerung_pflegezusage :
    pruefeKuendigung
      { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true, alleZumutbarenErgriffen := .ja,
        ohnePflegezusage := .nein, unzumutbar := .ja, kuendigungsMonat := 5 } = .keinWichtigerGrund := by
  decide

end AustrianLawLean.Fragen.Pflege
