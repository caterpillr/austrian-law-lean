import AustrianLawLean.AStG.Ablehnung
import AustrianLawLean.AStG.Stellen
import AustrianLawLean.AStG.Parteien

/-!
# Fragen: Ablehnung, Kosten und Rechte im Schlichtungsverfahren (Alternative-Streitbeilegung-Gesetz)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, AStG (Gesetzesnummer `20009242`): § 6 (`NOR40173787`), § 10
(`NOR40173791`), § 12 (`NOR40173793`), § 13 (`NOR40173794`), § 15 (`NOR40173796`), § 16 (`NOR40173797`), § 17 (`NOR40173798`).

Die Antworten gelten im Modell und für Tage ab dem 9. Jänner 2016 (§ 31 Abs 1). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: AStG: sechs Fragen (Bagatellgrenze, Beitrag, Unternehmer steigt aus, Rechtsanwalt, Verschwiegenheit, Bestellung des Schlichters) | `frage_streitwert_an_der_grenze`, `frage_beitrag`, `frage_unternehmer_steigt_aus`

namespace AustrianLawLean.Fragen.AStGStellen

open AustrianLawLean.AStG
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Die Verfahrensregeln der Schlichtungsstelle sehen vor, dass Streitwerte unter 50 Euro abgelehnt werden, sonst keinen Grund.
    Es geht um genau 50 Euro. Darf sie mich deshalb abweisen?
    **Antwort:** Nein. Abgelehnt werden darf nur, wenn der Streitwert den Schwellenwert „unter- oder überschreitet“ (§ 6
    Abs 6 Z 3 AStG), und genau 50 Euro liegen nicht darunter. Bei 49,99 Euro dürfte die Stelle ablehnen. Das gilt, solange der
    Grund den Zugang zum Verfahren nicht erheblich erschwert. -/
theorem frage_streitwert_an_der_grenze :
    let regeln : Ablehnung.Beschwerde :=
      { Ablehnung.muster with
        vorgesehen := fun g => g == .streitwert, untergrenzeCent := some 5000, obergrenzeCent := none }
    Ablehnung.ablehnbar ⟨2027, 3, 1⟩ { regeln with streitwertCent := 5000 } = some .nein ∧
    Ablehnung.ablehnbar ⟨2027, 3, 1⟩ { regeln with streitwertCent := 4999 } = some .ja := by decide +kernel

/-- **Frage:** Die Stelle verlangt von mir als Verbraucher bei Einleitung einen Beitrag, den ihre Verfahrensregeln vorsehen. Muss ich
    zahlen, wenn er nicht geringfügig ist?
    **Antwort:** Nein. Die Teilnahme ist für Sie kostenlos, außer Gesetz oder Verfahrensregeln sehen „im Einklang mit § 6 Abs.
    5“ etwas anderes vor (§ 13 AStG). Verlangt werden darf nur ein geringfügiger Beitrag (§ 6 Abs 5). Ob ein Betrag noch geringfügig
    ist, hängt vom Einzelfall ab. -/
theorem frage_beitrag :
    Ablehnung.kostenpflichtig ⟨2027, 3, 1⟩ .verbraucher false true true .nein = some .nein ∧
    Ablehnung.kostenpflichtig ⟨2027, 3, 1⟩ .verbraucher false true true .ja = some .ja ∧
    Ablehnung.kostenpflichtig ⟨2027, 3, 1⟩ .verbraucher false true true .offen = some .offen := by decide

/-- **Frage:** Der Händler erklärt, beim Schlichtungsverfahren nicht weiter mitzumachen. Wird das Verfahren dann geschlossen?
    **Antwort:** Ja. Das Verfahren ist zu schließen, wenn der Unternehmer nicht teilnimmt oder nicht weitermachen will
    (§ 17 Abs 1 Z 2 AStG). Ob er zur Teilnahme verpflichtet war, ändert daran nichts. Welche Folgen ein Verstoß gegen eine solche
    Pflicht hat, ist hier nicht geprüft. -/
theorem frage_unternehmer_steigt_aus :
    Ablehnung.zuSchliessen ⟨2027, 3, 1⟩ { Ablehnung.laufend with unternehmerSteigtAus := true } = some .ja := by decide

/-- **Frage:** Brauche ich für das Schlichtungsverfahren einen Rechtsanwalt?
    **Antwort:** Nein. Sie dürfen sich in jedem Stadium vertreten lassen, „aber nicht verpflichtend“ (§ 12 Abs 3 AStG). -/
theorem frage_rechtsanwalt :
    Parteien.vertretungZulaessig ⟨2027, 3, 1⟩ .niemand = some .ja ∧
    Parteien.vertretungZulaessig ⟨2027, 3, 1⟩ .rechtsanwalt = some .ja := by decide

/-- **Frage:** Der Internet Ombudsmann meint, er brauche etwas aus meinem Verfahren für seine gesetzlichen Aufgaben. Darf der Schlichter
    die Verschwiegenheit deshalb brechen, wenn wir nichts anderes vereinbart haben?
    **Antwort:** Nein. Ausgenommen sind nur bestimmte Stellen, nämlich die Nummern 1 bis 4 des § 4 Abs 1 AStG. Der Internet
    Ombudsmann ist die Nummer 6 und gehört nicht dazu (§ 15 Abs 3 AStG). Andere gesetzliche Pflichten zur Weitergabe sind hier nicht
    geprüft. -/
theorem frage_verschwiegenheit :
    Parteien.verschwiegen ⟨2027, 3, 1⟩ .internetOmbudsmann false .internetOmbudsmann .ja = some .ja ∧
    Parteien.verschwiegen ⟨2027, 3, 1⟩ .energieControl false .energieControl .ja = some .nein := by decide

/-- **Frage:** Reicht es, einen Schlichter vom 1. Jänner 2027 bis 30. Dezember 2029 zu bestellen?
    **Antwort:** Nein. Ein Schlichter ist „auf mindestens drei Jahre“ zu bestellen (§ 10 Abs 2 AStG). Zählt man den ersten
    und den letzten Tag mit, reicht erst ein Ende am 31. Dezember 2029. -/
theorem frage_bestellungsdauer :
    Stellen.bestellungsdauerGenuegt ⟨2027, 1, 1⟩ (some ⟨2029, 12, 30⟩) = some false ∧
    Stellen.bestellungsdauerGenuegt ⟨2027, 1, 1⟩ (some ⟨2029, 12, 31⟩) = some true := by decide +kernel

end AustrianLawLean.Fragen.AStGStellen
