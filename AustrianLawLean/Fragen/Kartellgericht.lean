import AustrianLawLean.KartG.Kartellgericht
import AustrianLawLean.KartG.Laienrichter
import AustrianLawLean.KartG.Bundeskartellanwalt
import AustrianLawLean.KartG.Uebergangsrecht

/-!
# Fragen: Wer entscheidet in Kartellsachen, und welches Recht gilt für alte Fälle?

Beispielfragen zu §§ 58 bis 96 KartG (Kartellgericht, Laienrichter, Bundeskartellanwalt, Kronzeugen, Übergangsrecht). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Daten und Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kartellgericht

/-! ## Gericht und Laienrichter -/

open KartG.Kartellgericht in
/-- **Frage:** Ihre Firma stellt Dünger her und soll mit anderen Herstellern Preise abgesprochen haben. Entscheidet im Kartellgericht auch jemand mit, den die Arbeiterkammer vorgeschlagen hat?
    **Antwort:** Nein. Bei Dünger kommt eine Person von den Landwirtschaftskammern und eine von der Wirtschaftskammer, dazu zwei Richter. Geht das Verfahren zum Obersten Gerichtshof und entscheidet er mit Laienrichtern, sitzt dort jemand von der Arbeiterkammer statt von den Landwirtschaftskammern. (§ 59 Abs 1 bis 3 und Anlage KartG) -/
theorem frage_kartellgericht_duenger :
    inAnlage 3102 = .ja ∧ laienrichterAus .kartellgericht true false false = [[.landwirtschaftskammern, .wirtschaftskammer]] ∧ Senat.kartellgericht.besetzung = .senat 2 2 ∧ laienrichterAus .kartellobergericht true false false = [[.arbeiterkammer, .wirtschaftskammer]] := by
  decide

open KartG.Kartellgericht in
/-- **Frage:** Sie führen ein Verfahren vor dem Kartellgericht und wollen, dass die Vorsitzende allein entscheidet. Geht das?
    **Antwort:** Ja, wenn alle anderen Parteien zustimmen. Stimmt eine nicht zu, entscheiden zwei Richter und zwei Laienrichter. Zwischenschritte erledigt die Vorsitzende immer allein. (§ 62 Abs 1 KartG) -/
theorem frage_kartellgericht_vorsitz_allein :
    (Erledigung.endentscheidung true true).durch = .einzelrichter ∧ (Erledigung.endentscheidung true false).durch = .senat 2 2 ∧ Erledigung.zwischenerledigung.durch = .einzelrichter := by
  decide

open KartG.Laienrichter ZPO.UebergangRegel in
/-- **Frage:** Sie sind Laienrichterin am Kartellgericht und am 1. Jänner 1965 geboren. Sind Sie im Jahr 2030 noch im Amt?
    **Antwort:** Offen. Das Amt endet mit dem Jahr, in dem Sie 65 werden. Es ist nicht geklärt, ob das bei Ihnen schon der letzte Tag des Jahres 2029 ist oder erst der 1. Jänner 2030. Wären Sie einen Tag später geboren, blieben Sie bis Ende 2030. (§ 69 KartG) -/
theorem frage_kartellgericht_laienrichterin_65 :
    jahrDesAmtsendes (kt 1965 1 1) = (2029, 2030) ∧ jahrDesAmtsendes (kt 1965 1 2) = (2030, 2030) := by
  decide

/-! ## Bundeskartellanwalt und Kronzeugen -/

open KartG.Bundeskartellanwalt ZPO.UebergangRegel in
/-- **Frage:** Sie haben Wirtschaft studiert, zehn Jahre bei einer Wettbewerbsbehörde gearbeitet und waren bis 1. März 2023 Staatssekretärin. Dürfen Sie am 1. März 2026 Bundeskartellanwältin werden?
    **Antwort:** Nein. Wer in den letzten vier Jahren in der Regierung war, darf nicht bestellt werden, und bei Ihnen sind es erst drei. Ein Jahr später, etwa im April 2027, ginge es. Ihr Studium und Ihre Erfahrung genügen; für das Amt geeignet müssen Sie außerdem sein. (§ 77 KartG) -/
theorem frage_kartellanwaeltin_nach_regierung :
    let b : Bewerbung := ⟨.ja, .wirtschaftswissenschaft, 10, .nein, some (kt 2023 3 1)⟩
    b.bestellbar (kt 2026 3 1) = some .nein ∧ b.bestellbar (kt 2027 4 1) = some .ja ∧ { b with geeignet := .nein }.bestellbar (kt 2027 4 1) = some .nein := by
  decide

open KartG.Bundeskartellanwalt ZPO.UebergangRegel Grundlagen.Fristende in
/-- **Frage:** Sie haben den Kauf einer Firma angemeldet. Die Bundeswettbewerbsbehörde hat den Bundeskartellanwalt gefragt, ob er auf eine Prüfung verzichtet, und er hat das Schreiben am 7. September 2026 bekommen. Kann er am 22. September noch Nein sagen?
    **Antwort:** Nein. Antwortet er nicht innerhalb von 14 Tagen, gilt das als Verzicht. Bis 21. September hätte er Nein sagen können. Die Prüfung kann trotzdem noch kommen: Die Bundeswettbewerbsbehörde kann sie in ihrer eigenen Frist selbst beantragen. (§ 11 Abs 1, § 82 Abs 1 KartG) -/
theorem frage_kartellanwalt_schweigt :
    (Antwort.verzichtetNicht (kt 2026 9 22)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .ja ∧ (Antwort.schweigtBis (kt 2026 9 22)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .ja ∧ (Antwort.verzichtetNicht (kt 2026 9 21)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .nein := by
  decide +kernel

open KartG.Bundeskartellanwalt ZPO.UebergangRegel in
/-- **Frage:** Ihre Firma hat als Kronzeugin ein Kartell aufgedeckt. Darf das Kartellgericht Ihre Erklärung an die deutsche Wettbewerbsbehörde schicken, obwohl Sie nicht zustimmen?
    **Antwort:** Nur in einem Fall: wenn Sie dort schon eine Erklärung zum selben Verstoß abgegeben haben und sie nicht mehr zurückziehen können. Haben Sie dort nichts erklärt, brauchen die Behörden Ihre Zustimmung. (§ 83a KartG) -/
theorem frage_kronzeugin_erklaerung_ausland :
    austausch .behoerdeEuEwr (kt 2026 3 2) false .ja .nein = some .besteht ∧ austausch .behoerdeEuEwr (kt 2026 3 2) false .ja .ja = some .ausgeschlossen ∧ austausch .behoerdeEuEwr (kt 2026 3 2) false .nein .nein = some .ausgeschlossen ∧ austausch .behoerdeEuEwr (kt 2026 3 2) true .nein .nein = some .besteht := by
  decide

/-! ## Alte Fälle -/

open KartG.Uebergangsrecht ZPO.UebergangRegel in
/-- **Frage:** Ihre Tischlerei hat von 2010 bis 2016 mit einer anderen die Preise abgesprochen. Zusammen hatten Sie 4 Prozent Marktanteil in Österreich und 20 Prozent in Ihrer Region. War das nach dem österreichischen Kartellgesetz erlaubt?
    **Antwort:** Ja. Für Kartelle aus der Zeit vor März 2013, die vor 25. April 2017 beendet waren, gilt die alte Ausnahme für kleine Kartelle. Ihre Grenzen waren 5 Prozent in Österreich und 25 Prozent in der Region, und sie galt auch für Preise. Hätten Sie Ende April 2017 noch weitergemacht, wäre das nicht mehr ausgenommen. (§ 86 Abs 4 KartG, § 2 Abs 2 Z 1 KartG in der Fassung bis 28. Februar 2013) -/
theorem frage_altes_preiskartell_tischlerei :
    bagatellregel (kt 2010 5 3) (some (kt 2016 9 30)) (kt 2014 5 5) = some .alt ∧ bagatellAlt 40 (some 200) = true ∧ bagatellAlt 51 (some 200) = false ∧ bagatellAlt 40 (some 251) = false ∧ bagatellregel (kt 2010 5 3) (some (kt 2017 4 30)) (kt 2017 4 28) = some .neu ∧
    (KartG.Kartellverbot.bagatellAnteile .horizontal [20, 20] && !(⟨true, false, false⟩ : KartG.Kartellverbot.Kernbeschraenkung).irgendeine) = false := by
  decide

open KartG.Uebergangsrecht ZPO.UebergangRegel in
/-- **Frage:** Eine Tochterfirma hat sich von Mai 2019 bis Mai 2022 an einem Kartell beteiligt. Gelten für die Geldbuße der Muttergesellschaft schon die Regeln vom 10. September 2021?
    **Antwort:** Offen. Die neuen Regeln gelten für Verstöße, die ab diesem Tag begangen werden. Ob das auch für einen Verstoß gilt, der vorher begonnen hat, ist nicht geklärt. Hätte er vorher geendet, gälten sie nicht. (§ 86 Abs 12 Satz 2 KartG) -/
theorem frage_geldbusse_muttergesellschaft_alt :
    Regel.geldbusse2021.gilt (kt 2019 5 6) (kt 2022 5 6) = .offen ∧ Regel.geldbusse2021.gilt (kt 2021 9 10) (kt 2022 5 6) = .ja ∧ Regel.geldbusse2021.gilt (kt 2019 5 6) (kt 2021 9 9) = .nein := by
  decide

end AustrianLawLean.Fragen.Kartellgericht
