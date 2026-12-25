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
    **Antwort:** Nein. Der Grund liegt nur vor, wenn der Streitwert den Schwellenwert „unter- oder überschreitet“ (§ 6 Abs 6 Z 3 AStG); genau
    50 Euro liegen nicht darunter. Bei 49,99 Euro wäre die Ablehnung möglich, im Modell unter der Annahme, dass der Grund den Zugang
    zum Verfahren nicht erheblich beeinträchtigt (letzter Satz). -/
theorem frage_streitwert_an_der_grenze :
    let regeln : Ablehnung.Beschwerde :=
      { Ablehnung.muster with
        vorgesehen := fun g => g == .streitwert, untergrenzeCent := some 5000, obergrenzeCent := none }
    Ablehnung.ablehnbar ⟨2027, 3, 1⟩ { regeln with streitwertCent := 5000 } = some .nein ∧
    Ablehnung.ablehnbar ⟨2027, 3, 1⟩ { regeln with streitwertCent := 4999 } = some .ja := by decide +kernel

/-- **Frage:** Die Stelle verlangt von mir als Verbraucher bei Einleitung einen Beitrag, den ihre Verfahrensregeln vorsehen. Muss ich
    zahlen, wenn er nicht geringfügig ist?
    **Antwort:** Nein. Die Teilnahme ist kostenlos, außer Gesetz oder Verfahrensregeln „im Einklang mit § 6 Abs. 5“ sehen etwas anderes vor,
    und Abs 5 erlaubt nur einen geringfügigen Beitrag (§§ 6 Abs 5, 13 AStG). Ob der konkrete Beitrag geringfügig ist, ist eine Wertung. -/
theorem frage_beitrag :
    Ablehnung.kostenpflichtig ⟨2027, 3, 1⟩ .verbraucher false true true .nein = some .nein ∧
    Ablehnung.kostenpflichtig ⟨2027, 3, 1⟩ .verbraucher false true true .ja = some .ja ∧
    Ablehnung.kostenpflichtig ⟨2027, 3, 1⟩ .verbraucher false true true .offen = some .offen := by decide

/-- **Frage:** Der Händler erklärt, beim Schlichtungsverfahren nicht weiter mitzumachen. Wird das Verfahren dann geschlossen?
    **Antwort:** Ja. Das Verfahren ist zu schließen, wenn der Unternehmer nicht teilnimmt oder erklärt, das Verfahren nicht fortsetzen zu
    wollen (§ 17 Abs 1 Z 2 AStG). Ob er vertraglich oder gesetzlich zur Teilnahme verpflichtet ist (§ 12 Abs 7), ändert daran nach dem
    Wortlaut nichts; welche Folgen ein Verstoß gegen eine solche Pflicht hat, sagt das Modell nicht. -/
theorem frage_unternehmer_steigt_aus :
    Ablehnung.zuSchliessen ⟨2027, 3, 1⟩ { Ablehnung.laufend with unternehmerSteigtAus := true } = some .ja := by decide

/-- **Frage:** Brauche ich für das Schlichtungsverfahren einen Rechtsanwalt?
    **Antwort:** Nein. Eine Vertretung ist in jedem Stadium zulässig, „aber nicht verpflichtend“ (§ 12 Abs 3 AStG). -/
theorem frage_rechtsanwalt :
    Parteien.vertretungZulaessig ⟨2027, 3, 1⟩ .niemand = some .ja ∧
    Parteien.vertretungZulaessig ⟨2027, 3, 1⟩ .rechtsanwalt = some .ja := by decide

/-- **Frage:** Der Internet Ombudsmann meint, er brauche etwas aus meinem Verfahren für seine gesetzlichen Aufgaben. Darf der Schlichter
    die Verschwiegenheit deshalb brechen, wenn wir nichts anderes vereinbart haben?
    **Antwort:** Nein, im Modell. Die Ausnahme des § 15 Abs 3 AStG nennt nur die Stellen der Z 1 bis 4 des § 4 Abs 1; der Internet
    Ombudsmann ist Z 6. Andere gesetzliche Offenlegungspflichten prüft das Modell nicht. -/
theorem frage_verschwiegenheit :
    Parteien.verschwiegen ⟨2027, 3, 1⟩ .internetOmbudsmann false .internetOmbudsmann .ja = some .ja ∧
    Parteien.verschwiegen ⟨2027, 3, 1⟩ .energieControl false .energieControl .ja = some .nein := by decide

/-- **Frage:** Reicht es, einen Schlichter vom 1. Jänner 2027 bis 30. Dezember 2029 zu bestellen?
    **Antwort:** Nein. Er ist „auf mindestens drei Jahre“ zu bestellen (§ 10 Abs 2 AStG); in der Lesart des Modells (erster und letzter Tag
    der Bestellung) reicht erst ein Ende am 31. Dezember 2029. -/
theorem frage_bestellungsdauer :
    Stellen.bestellungsdauerGenuegt ⟨2027, 1, 1⟩ (some ⟨2029, 12, 30⟩) = some false ∧
    Stellen.bestellungsdauerGenuegt ⟨2027, 1, 1⟩ (some ⟨2029, 12, 31⟩) = some true := by decide +kernel

end AustrianLawLean.Fragen.AStGStellen
