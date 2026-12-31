import AustrianLawLean.GSVG.PvUeberweisung
import AustrianLawLean.GSVG.Sozialhilfeersatz
import AustrianLawLean.GSVG.Schadenersatz

/-!
# Fragen: Unfall mit fremdem Verschulden, Wechsel ins Beamtenverhältnis und Pflegeheim für Selbständige (GSVG)

Beispielfragen an die Module `GSVG/Schadenersatz.lean`, `GSVG/PvUeberweisung.lean` und `GSVG/Sozialhilfeersatz.lean`. Wo der
Text schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichSchadenUndWechsel

open AustrianLawLean.GSVG
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verletzung durch einen anderen -/

/-- **Frage:** Sie sind in Österreich selbständig und wurden durch die Schuld eines anderen verletzt. Holt sich die Versicherung das Geld beim Schädiger, und was bleibt Ihnen?
    **Antwort:** Ja, soweit Sie vom Schädiger Ersatz verlangen können und die Versicherung Leistungen erbringen muss, geht Ihr Anspruch auf sie über (§ 190 Abs 1 GSVG). Das Schmerzengeld bleibt Ihnen. Haben Sie Mitschuld, bekommt nach der Rechtsprechung zuerst die Versicherung ihre Leistungen aus dem gekürzten Ersatz. -/
theorem frage_regress_selbstaendig :
    Schadenersatz.uebergang190 true .heilungskosten (ASVG.Legalzession332.anspruchNachQuote 1000 1 2) 400 = some 400 ∧
    Schadenersatz.bleibt190 true .heilungskosten (ASVG.Legalzession332.anspruchNachQuote 1000 1 2) 400 = some 100 ∧
    Schadenersatz.uebergang190 true .schmerzengeld 1000 400 = some 0 ∧
    Schadenersatz.uebergang190 true .verdienstentgang 500 600 = some 500 := by decide

/-- **Frage:** Der Schädiger in Österreich hat Ihnen schon Geld gezahlt, ohne zu wissen, dass Ihr Anspruch auf die Versicherung übergegangen ist. Was passiert damit?
    **Antwort:** Die Versicherung kann das Gezahlte ganz oder zum Teil auf Ihre Leistungen anrechnen. Soweit sie das tut, erlischt ihr Anspruch gegen den Schädiger (§ 190 Abs 2 GSVG). Ob sie anrechnet, entscheidet sie. -/
theorem frage_zahlung_an_sie :
    Schadenersatz.anspruchNachAnrechnung190 500 300 1000 true = 200 ∧
    Schadenersatz.anspruchNachAnrechnung190 500 300 300 false = 500 := by decide

/-- **Frage:** Ihr Angehöriger hat in Österreich den Unfall verursacht, bei dem Sie verletzt wurden. Kann die Versicherung von ihm Geld zurückverlangen?
    **Antwort:** Ja, wenn das Geld nur aus seiner Haftpflichtversicherung kommt und dadurch der Familienunterhalt nicht geschmälert wird. Das sagt die Rechtsprechung zur gleichlautenden Regel für Angestellte. Sonst ist es offen. -/
theorem frage_angehoeriger_schaediger :
    Schadenersatz.regressGegenAngehoerigen true true = ja ∧ Schadenersatz.regressGegenAngehoerigen true false = offen := by
  decide

/-! ## Wechsel und Pflegeheim -/

/-- **Frage:** Sie waren in Österreich selbständig und wurden Beamtin oder Beamter. Was geschieht mit Ihren Versicherungsmonaten in der Pensionsversicherung?
    **Antwort:** Die Versicherung zahlt Ihrem Dienstgeber auf Antrag einen Überweisungsbetrag für die Monate, die er anrechnet, bei Aufnahme nach 2004 mit ASVG- oder APG-Dienstrecht für alle Monate (§ 172 GSVG). Mit der Zahlung erlöschen die Ansprüche aus diesen Monaten (§ 174 GSVG). Ob eine Ausnahme des Gesetzes für Sie gilt, hängt vom Einzelfall ab. -/
theorem frage_wechsel_beamte :
    PvUeberweisung.monate nein true 6 2 24 12 = .fuer 6 2 ∧ PvUeberweisung.monate ja false 0 0 24 12 = .fuer 24 12 ∧
    PvUeberweisung.abs1a ⟨2005, 1, 1⟩ true false nein = ja ∧ PvUeberweisung.abs1a ⟨2004, 12, 31⟩ true false nein = nein ∧
    PvUeberweisung.abs1a ⟨2005, 1, 1⟩ true false offen = offen ∧ PvUeberweisung.anspruecheAusMonat174 true = nein := by
  decide +kernel

/-- **Frage:** Sie wechseln in Österreich in ein Beamtenverhältnis und hatten früher Zeiten nachgekauft. Bekommen Sie das Geld zurück?
    **Antwort:** Ja, auf Antrag, wenn die Zeiten vor dem Stichtag liegen und ein Überweisungsbetrag zu zahlen ist. Das gilt auch, wenn nichts gezahlt wird, weil der Dienstgeber keinen Monat anrechnet (§ 172 Abs 3 GSVG). Offen ist es, wenn Sie vor dem 1. Juli 1996 aufgenommen wurden oder nach 2004 in ein Dienstverhältnis, für das das Pensionsrecht des ASVG oder APG gilt, etwa beim Bund. -/
theorem frage_nachkauf_zurueck :
    PvUeberweisung.erstattung ⟨2020, 1, 1⟩ nein .nachkauf true true .zuLeisten = ja ∧
    PvUeberweisung.erstattung ⟨2020, 1, 1⟩ nein .nachkauf true true .nichtsAngerechnet = ja ∧
    PvUeberweisung.erstattung ⟨2020, 1, 1⟩ nein .nachkauf false true .zuLeisten = nein ∧
    PvUeberweisung.erstattung ⟨2020, 1, 1⟩ ja .nachkauf true true .zuLeisten = offen ∧
    PvUeberweisung.erstattung ⟨1996, 6, 30⟩ nein .nachkauf true true .zuLeisten = offen := by decide +kernel

/-- **Frage:** Sie beziehen in Österreich eine Pension aus Ihrer Selbständigkeit und ziehen ins Pflegeheim, das Land zahlt mit. Wie viel Ihrer Pension bleibt Ihnen?
    **Antwort:** Mindestens ein Fünftel geht nicht auf die Sozialhilfe über. Höchstens gehen die Kosten der Verpflegung über, bei gesetzlicher Unterhaltspflicht für Angehörige höchstens 50 Prozent und je weiterem Angehörigen 10 Prozentpunkte weniger (§ 185 Abs 3 GSVG). Nach dem Recht Ihres Bundeslandes können weitere Beiträge dazukommen. -/
theorem frage_heim_selbstaendig (l : ASVG.Sozialhilfeersatz324.Lesart) (jahr pension kosten : Nat) (a : List (Nat × Nat))
    (x : Nat) (h : Sozialhilfeersatz.restPension185 l jahr pension kosten a = some x) :
    pension - pension * 80 / 100 ≤ x ∧
    Sozialhilfeersatz.restPension185 .grenze 2026 150000 300000 [] = some 30000 ∧
    Sozialhilfeersatz.uebergang185 .grenze 2026 150000 50000 [] = some 50000 ∧
    ASVG.Sozialhilfeersatz324.grenzeProzent 1 = 50 ∧ ASVG.Sozialhilfeersatz324.grenzeProzent 2 = 40 :=
  ⟨Sozialhilfeersatz.gsvg_heim_mindestens_ein_fuenftel l jahr pension kosten a x h, by decide, by decide, by decide, by decide⟩

end AustrianLawLean.Fragen.GewerblichSchadenUndWechsel
