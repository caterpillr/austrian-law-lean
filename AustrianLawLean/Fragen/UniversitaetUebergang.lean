import AustrianLawLean.UG.Betriebsrat
import AustrianLawLean.UG.Budgetuebergang
import AustrianLawLean.UG.UebergangStudien
import AustrianLawLean.UG.Uebergangsfristen
import AustrianLawLean.UG.UeberleitungOrganisation
import AustrianLawLean.UG.Personalueberleitung

/-!
# Fragen: Universität, Übergangsrecht und Betriebsrat

Beispielfragen zu den §§ 122, 124, 131, 135, 141 und 143 des Universitätsgesetzes 2002. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UniversitaetUebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

open UG.UebergangStudien in
/-- **Frage:** Ich habe in Österreich vor 2006 ein Magisterstudium abgeschlossen. Darf ich mich Master nennen?
    **Antwort:** Offen, das hängt vom Curriculum ab. Legt es für Ihr Studium die neuen Grade fest, dürfen Sie stattdessen den Master führen, wenn Sie den Grad vor der Novelle 2006 erworben haben. Die Universität, die den Grad verliehen hat, stellt Ihnen darüber auf Antrag eine Bestätigung aus. Für ein Diplomstudium sagt diese Regel nichts. -/
theorem frage_magister_als_master :
    neuenGradFuehren true .magisterstudium true = .ja ∧ neuenGradFuehren true .magisterstudium false = .offen ∧
    neuenGradFuehren true .diplomstudium true = .offen ∧ bestaetigungAusstellen true .ja true = .ja := by decide

open UG.UebergangStudien in
/-- **Frage:** Kann ich an einer österreichischen Universität 2027 in ein Doktorat aufgenommen werden, das nur zwei Jahre dauert?
    **Antwort:** Nein. Seit dem Studienjahr 2009/10 ist die Zulassung zu einem Doktoratsstudium mit weniger als drei Jahren Mindeststudiendauer nicht mehr zulässig. Ob Sie in ein längeres aufgenommen werden, hängt von den sonstigen Voraussetzungen ab. -/
theorem frage_kurzes_doktorat :
    zulassungDoktoratKurzeDauer 24 ⟨2027, 10, 1⟩ = .nein ∧ zulassungDoktoratKurzeDauer 36 ⟨2027, 10, 1⟩ = .offen := by
  decide +kernel

open UG.Uebergangsfristen in
/-- **Frage:** Ich studiere in Österreich einen alten Lehramtsmaster in nur einem Unterrichtsfach, der laut Curriculum zwei Jahre dauert. Kann ich ihn noch im Sommer 2033 abschließen?
    **Antwort:** Ja, wenn Sie bis 30. September 2029 zugelassen wurden. Sie haben ab dem 1. Oktober 2029 die doppelte Studienzeit, hier vier Jahre. Ein Abschluss nach dem 1. Oktober 2033 ist zu spät. -/
theorem frage_einfach_master_abschluss :
    abschlussEinFachMaster ⟨2027, 10, 1⟩ 24 ⟨2033, 7, 1⟩ = .ja ∧
    abschlussEinFachMaster ⟨2027, 10, 1⟩ 24 ⟨2033, 10, 2⟩ = .nein ∧
    zulassungEinFachMaster ⟨2029, 10, 1⟩ = .nein := by decide +kernel

open UG.UeberleitungOrganisation in
/-- **Frage:** Ich bin in Österreich Universitätsdozent aus der Zeit vor 2004 und habe meine Lehrbefugnis. Darf ich an meiner Universität noch Lehrveranstaltungen halten?
    **Antwort:** Ja. Sie dürfen lehren und wissenschaftliche Arbeiten betreuen. Ob Sie auch an einer anderen Universität lehren dürfen, hängt davon ab, ob Ihr Fach dort vertreten ist und die Räume es zulassen. -/
theorem frage_alte_dozentur_lehren :
    lehrrecht .lehren true true false false = .ja ∧ lehrrecht .arbeitenBetreuen false true false false = .ja ∧
    lehrrecht .anAndererUniversitaet true true false true = .offen := by decide

open UG.Personalueberleitung in
/-- **Frage:** Ich war 2003 in Österreich beim Bund, bin an die Universität übergeleitet worden und wohne weiter in meiner Dienstwohnung. Habe ich dadurch einen Mietvertrag?
    **Antwort:** Nein. Durch die Weiternutzung entsteht kein Bestandverhältnis. Für die Wohnung gelten die Regeln für Dienstwohnungen des Bundes sinngemäß. -/
theorem frage_dienstwohnung_mietvertrag :
    bestandverhaeltnisAnDienstwohnung true true = .nein := by decide

open UG.Betriebsrat in
/-- **Frage:** Ich bin Ärztin an einer österreichischen Medizinuniversität und arbeite ausschließlich im Spital. Wähle ich den Betriebsrat für das allgemeine Personal?
    **Antwort:** Nein, Sie wählen den Betriebsrat für das wissenschaftliche und künstlerische Personal. Das gilt, obwohl Sie zum allgemeinen Personal gehören. -/
theorem frage_betriebsrat_spitalsaerztin :
    zustaendigerBetriebsrat .arztNurKrankenanstalt = some .wissenschaftlich := by decide

open UG.Budgetuebergang in
/-- **Frage:** Darf eine österreichische Universität meine Daten aus einem Aufnahmeverfahren für Statistiken verwenden?
    **Antwort:** Ja, für die im Bildungsdokumentationsgesetz genannten Daten, wenn sie anonymisiert und zusammengefasst werden, und nur für Statistik und Evaluierung. Für andere Zwecke erlaubt diese Regel nichts. Andere Rechtsgründe bleiben möglich. -/
theorem frage_aufnahmedaten_statistik :
    datenNachAbs2 true true true .statistik = .ja ∧ datenNachAbs2 true true true .anderer = .offen ∧
    datenNachAbs2 true true false .statistik = .offen := by decide

end AustrianLawLean.Fragen.UniversitaetUebergang
