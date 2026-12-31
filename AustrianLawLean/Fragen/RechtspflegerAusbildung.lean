import AustrianLawLean.RPflG.Zulassung
import AustrianLawLean.RPflG.Pruefung
import AustrianLawLean.RPflG.Exekution

/-!
# Fragen: Rechtspfleger werden, Prüfung bestehen und Exekutionssachen

Beispielfragen an die Module `RPflG.Zulassung`, `RPflG.Pruefung` und `RPflG.Exekution`. Die Antworten gelten für die Fassungen vom
30. Dezember 2026 (Stichtage im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RechtspflegerAusbildung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.RPflG.Zulassung
open AustrianLawLean.RPflG.Pruefung
open AustrianLawLean.RPflG.Exekution
open AustrianLawLean.RPflG.Verlassenschaft (musterOhneVorbehalt)

/-- **Frage:** Sie arbeiten in Österreich bei einem Gericht und erfüllen die Voraussetzungen für den Gehobenen Dienst (A 2). Kein Ablehnungsgrund liegt vor. Müssen Sie zur Rechtspflegerausbildung zugelassen werden?
    **Antwort:** Ja, wenn voraussichtlich Bedarf besteht, die Zulassung dienstlich möglich ist und Ihnen die Eignung nicht offenbar fehlt. Fehlt nur eines davon, wird der Antrag abgelehnt (§§ 23 und 24 Abs 2 RPflG).
-/
theorem frage_zulassung :
    antragsausgang ⟨2027, 1, 4⟩ .ja ⟨.nein, .nein, .nein⟩ = .zuzulassen ∧
    antragsausgang ⟨2027, 1, 4⟩ .ja ⟨.ja, .nein, .nein⟩ = .abzulehnen := by
  decide

/-- **Frage:** Sie sind in Österreich schon Rechtspfleger und möchten ein weiteres Arbeitsgebiet. Müssen Sie den Grundlehrgang wiederholen?
    **Antwort:** Nein, der Grundlehrgang und seine Prüfung entfallen. Die Ausbildung dauert dann zwei statt drei Jahre (§ 26 RPflG).
-/
theorem frage_weiteres_gebiet :
    grundlehrgangNoetig .weiteresArbeitsgebiet = false ∧ dauerMonate .weiteresArbeitsgebiet = 24 ∧
    dauerMonate .erstausbildung = 36 := by
  decide

/-- **Frage:** Sie haben in Österreich während eines Ausbildungsjahres als Rechtspflegeranwärter 40 Arbeitstage wegen Krankheit gefehlt. Zählen alle diese Tage zur Ausbildungszeit?
    **Antwort:** Nein, bis zu 30 Arbeitstage im Ausbildungsjahr zählen mit, die übrigen 10 nicht. Erholungs- und Prüfungsurlaub werden dabei nicht mitgerechnet (§ 28 Abs 1 RPflG).
-/
theorem frage_abwesenheit :
    nichtBeruecksichtigteTage 40 = 10 ∧ nichtBeruecksichtigteTage 30 = 0 := by
  decide

/-- **Frage:** Sie haben in einem Lehrgang für Rechtspfleger in Österreich mit 200 vorgesehenen Vortragsstunden 51 Stunden versäumt. Dürfen Sie den Lehrgang fortsetzen?
    **Antwort:** Nein, mehr als ein Viertel der Stunden darf man nicht versäumen. Sie können aber neu zu einem Lehrgang zugelassen werden (§ 32 Abs 3 RPflG).
-/
theorem frage_versaeumte_stunden :
    teilnahmeFortsetzbar 200 51 = some false ∧ teilnahmeFortsetzbar 200 50 = some true := by
  decide

/-- **Frage:** Bei Ihrer Prüfung als Rechtspfleger in Österreich sagt ein Prüfer „nicht genügend“, die beiden anderen „gut“. Sind Sie durchgefallen?
    **Antwort:** Nein, die Mehrheit sagt „gut“, und Sie haben bestanden. Durchgefallen sind Sie nur, wenn mindestens zwei der drei Stimmen „nicht genügend“ lauten (§ 41 Abs 2 und 3 RPflG).
-/
theorem frage_eine_stimme :
    bestanden .nichtGenuegend .gut .gut = true ∧ ergebnis .nichtGenuegend .gut .gut = .gut ∧
    bestanden .nichtGenuegend .nichtGenuegend .gut = false := by
  decide

/-- **Frage:** Sie sind in Österreich zweimal durch dieselbe Rechtspflegerprüfung gefallen. Dürfen Sie noch ein drittes Mal antreten?
    **Antwort:** Nein, eine zweite Wiederholung ist nicht zulässig. Nach dem ersten Fehlschlag geht die Wiederholung nur nach neuerlicher Teilnahme am Lehrgang (§ 42 RPflG).
-/
theorem frage_rechtspflegerausbildung_dritter_antritt :
    antrittZulaessig 2 true = false ∧ antrittZulaessig 1 true = true ∧ antrittZulaessig 1 false = false := by
  decide

/-- **Frage:** In Österreich wird Ihr Lohn oder Ihr Auto wegen einer Geldforderung gepfändet (Exekution auf das bewegliche Vermögen). Entscheidet darüber ein Rechtspfleger?
    **Antwort:** Ja, das gehört zum Wirkungskreis des Rechtspflegers, solange kein Vorbehalt greift, etwa ausländisches Recht oder ein ausländischer Titel, der noch nicht rechtskräftig für vollstreckbar erklärt ist (§§ 16 Abs 2 und 17 Abs 2 und 3 RPflG). Der Richter kann die Sache aber auch an sich ziehen.
-/
theorem frage_rechtspflegerausbildung_pfaendung :
    zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, true, musterOhneVorbehalt⟩ = .richter := by
  decide

end AustrianLawLean.Fragen.RechtspflegerAusbildung
