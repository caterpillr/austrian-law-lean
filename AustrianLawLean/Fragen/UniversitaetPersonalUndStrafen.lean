import AustrianLawLean.UG.Befristung
import AustrianLawLean.UG.Arbeitszeit
import AustrianLawLean.UG.BehoerdenVerfahren
import AustrianLawLean.UG.Pruefungsverfahren
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Fragen: Arbeiten an der Universität und Beschwerden gegen Bescheide der Universität

Beispielfragen zu den §§ 46, 109 und 110 des Universitätsgesetzes 2002, samt Fristen des VwGVG. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UniversitaetPersonalUndStrafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Befristung und Arbeitszeit -/

open UG.Befristung in
/-- **Frage:** Darf eine österreichische Universität meinen Vertrag mehr als einmal befristen?
    **Antwort:** Ja, wenn Sie wissenschaftlich arbeiten: bis zu drei befristete Verträge mit zusammen höchstens acht Jahren; beim allgemeinen Personal in der Regel nur einer bis sechs Jahre. Drittmittelverträge zählen nicht für die Zahl, wohl aber für die Jahre. Studentische Mitarbeit und bis zu vier Jahre Doktorat zählen gar nicht. Zeiten vor Oktober 2021 zählen bei den Jahren grundsätzlich mit. Für den Wechsel auf eine Professur, für Ersatzkräfte und für reine Lehre gelten eigene Regeln. -/
theorem frage_wie_oft_befristen :
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 12, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 12, zeit 12, zeit 12] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 13) [zeit 72, zeit 12] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 72) [] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [zeit 12] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich { zeit 12 with drittmittel := true } [zeit 12, zeit 12, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.wechselZurProfessur false) (zeit 72) [zeit 72, zeit 24] 0 0 = .ja := by decide

open UG.Befristung in
/-- **Frage:** Zählen Studienassistenz, Doktorat und Zeiten vor Oktober 2021 bei der Befristung an einer österreichischen Universität mit?
    **Antwort:** Offen, das hängt von der Art der Zeit ab. Studentische Mitarbeit zählt nie, Doktoratsverträge zählen erst über vier Jahre hinaus. Zeiten vor Oktober 2021 zählen bei der Höchstdauer grundsätzlich mit, bei einem neuen Vertrag nur für die Lehre aber nicht. Ob alte Verträge auch für die Zahl der Befristungen zählen, ist nicht sicher. Alte Drittmittelzeiten bleiben bis vier Jahre außer Betracht, wenn der neue Vertrag wieder ein Drittmittelvertrag ist. -/
theorem frage_zaehlen_alte_zeiten :
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 12 with studentisch := true }, { zeit 48 with doktorat := true }] = 0 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 49 with doktorat := true }] = 1 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 24 with vorOktober2021 := true }, zeit 12] = 36 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ true false [{ zeit 24 with vorOktober2021 := true }, zeit 12] = 12 ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [{ zeit 12 with vorOktober2021 := true }] 0 0 = .offen ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false true [{ zeit 60 with drittmittel := true, vorOktober2021 := true }] = 12 := by decide

open UG.Befristung in
/-- **Frage:** Ist mein Arbeitsverhältnis unbefristet, wenn mein befristeter Vertrag an einer österreichischen Universität länger dauert oder öfter verlängert wurde als erlaubt?
    **Antwort:** Ja, wenn Sie das ohne Aufschub geltend machen; eine feste Frist gibt es dafür nicht. Das folgt aus der Rechtsprechung: Das Gesetz nennt den Arbeitsvertrag unwirksam, nach den Gerichten ist es aber nur die Befristung. Sind Dauer und Zahl eingehalten, kann die Befristung trotzdem aus anderen Gründen unzulässig sein, das ist hier offen. Lassen Sie sich rasch beraten, etwa bei der Arbeiterkammer. -/
theorem frage_zu_lange_befristet :
    unbefristetDurchsetzbar .nein .ja = .ja ∧ unbefristetDurchsetzbar .nein .nein = .nein ∧ unbefristetDurchsetzbar .nein .offen = .offen ∧
    unbefristetDurchsetzbar .ja .ja = .offen := by decide

open UG.Arbeitszeit in
/-- **Frage:** Darf eine österreichische Universität mich als Assistentin länger als 12 Stunden am Tag arbeiten lassen?
    **Antwort:** Ja, bis zu 13 Stunden. Das gilt für wissenschaftliches Personal ohne Krankenanstalten-Arbeitszeitgesetz. In der einzelnen Woche sind höchstens 60 Stunden erlaubt, im Schnitt von bis zu 17 Wochen 48 Stunden. Ein Kollektivvertrag kann den Zeitraum auf zwölf Monate dehnen. Für allgemeines Personal gilt stattdessen das Arbeitszeitgesetz. -/
theorem frage_arbeitszeit_assistenz :
    gilt110 ⟨2027, 1, 1⟩ .wissenschaftlich = .ja ∧ gilt110 ⟨2027, 1, 1⟩ .allgemein = .nein ∧
    tagEingehalten 780 = true ∧ tagEingehalten 781 = false ∧
    wochenEingehalten [3600, 2160] false false = .ja ∧ wochenEingehalten [3601] false false = .nein ∧
    wochenEingehalten (List.replicate 52 2400) true true = .ja := by decide

/-! ## Beschwerde -/

open UG.BehoerdenVerfahren in
/-- **Frage:** Muss ich die Beschwerde gegen einen Bescheid meiner österreichischen Universität in Studienangelegenheiten bei der Universität selbst einbringen?
    **Antwort:** Ja, bei dem Organ, das den Bescheid erlassen hat, und zwar in der Regel binnen vier Wochen ab der Zustellung. Die Universität hat vier Monate für eine Beschwerdevorentscheidung, nicht nur zwei. Ist die Beschwerde weder unzulässig noch verspätet, legt das Organ sie mit dem Akt dem Senat vor, der ein Gutachten erstellen kann. -/
theorem frage_beschwerde_studium :
    UG.Pruefungsverfahren.beschwerdeBeimBescheidorgan true = .ja ∧
    VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    vorentscheidungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ senatVorlegen .nein .nein = .ja := by decide +kernel

open UG.BehoerdenVerfahren VwGVG.Vorverfahren in
/-- **Frage:** Kann eine österreichische Universität auch nach vier Monaten noch selbst über meine Studienbeschwerde entscheiden?
    **Antwort:** Nein, die vier Monate für die Beschwerdevorentscheidung sind dann abgelaufen. Entscheidet die Universität nicht selbst, hat sie die Beschwerde mit den Akten dem Bundesverwaltungsgericht vorzulegen. Kommt die Entscheidung rechtzeitig und sind Sie damit nicht einverstanden, können Sie binnen zwei Wochen ab Zustellung beantragen, dass die Beschwerde dem Bundesverwaltungsgericht vorgelegt wird. -/
theorem frage_vorentscheidung_vier_monate :
    vorentscheidungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧
    vorlageBeiAbsehen true = some true ∧
    (∀ k z e, e ≤ z + 14 → vorlageantragRechtzeitig k z e = true) :=
  ⟨by decide +kernel, rfl, binnen_14_tagen_rechtzeitig⟩

open UG.BehoerdenVerfahren in
/-- **Frage:** Kann ich mit 16 Jahren selbst einen Antrag an einer österreichischen Universität stellen?
    **Antwort:** Ja, wenn es um ein studienrechtliches Verfahren geht und Sie studieren oder sich für ein Studium bewerben. Ab 16 sind Sie dort selbst verfahrensfähig. Für jüngere und für andere Verfahren regelt das Universitätsgesetz es nicht. -/
theorem frage_uni_mit_sechzehn :
    verfahrensfaehig ⟨2027, 1, 1⟩ true true 16 = .ja ∧ verfahrensfaehig ⟨2027, 1, 1⟩ true true 15 = .offen ∧
    verfahrensfaehig ⟨2027, 1, 1⟩ false true 17 = .offen := by decide

end AustrianLawLean.Fragen.UniversitaetPersonalUndStrafen
