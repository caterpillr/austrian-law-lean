import AustrianLawLean.EStG.KapitalertragsteuerAbfuhrAllaussagen

/-!
# Fragen: Abfuhr der Kapitalertragsteuer (§ 96 EStG 1988)

Beispielfragen an `EStG.KapitalertragsteuerAbfuhr` und `EStG.KapitalertragsteuerAbfuhrAllaussagen`. Die Antworten gelten im Modell (Termine als Kalendertage des Textes, ohne Verschiebung
auf einen Werktag; siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KapitalertragsteuerAbfuhr

open AustrianLawLean.EStG.KapitalertragsteuerAbfuhr
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (toTag)

/-- **Frage:** Eine Bank hat im Jänner 2027 Kapitalertragsteuer auf Gewinne aus dem Verkauf von Wertpapieren einbehalten. Hängt der Zahlungstermin davon ab, an welchem Tag im Jänner das war?
    **Antwort:** Nein. Nach § 96 Abs 1 Z 2 EStG ist die Steuer spätestens am 15. Tag nach Ablauf des folgenden Kalendermonats abzuführen; im Modell ist das für jeden Tag der Einbehaltung im selben
    Monat derselbe Tag, hier der 15. März 2027 (`termin_litd_fuenfzehnter`: immer ein 15., der des übernächsten Monats). -/
theorem frage_termin_hangt_nicht_vom_tag :
    (∀ t : Nat, 1 ≤ t → t ≤ 31 → abfuhrTermin .wertsteigerungDerivate ⟨2027, 1, t⟩ = some ⟨2027, 3, 15⟩) := by
  intro t _ _
  show some (Datum.plusMonate ⟨2027, 1, 15⟩ 2) = _
  decide

/-- **Frage:** Bleiben der Bank nach dem Einbehalten auf Gewinne aus Wertpapierverkäufen (Z 2; ebenso lit d) immer mehr als sechs Wochen bis zum Zahlungstermin? **Antwort:** Ja, im Modell (nur Z 2 und lit d; bei lit a ist es eine Woche): mindestens 43 Tage (Einbehaltung am 31. Jänner 2027,
    Termin 15. März 2027), höchstens 76 Tage (Einbehaltung am 1. Dezember 2026, Termin 15. Februar 2027); sechs Wochen sind 42 Tage (`termin_litd_tage`, `termin_litd_tage_scharf`). Ob der Termin bei
    einem Samstag, Sonntag oder Feiertag später ist, sagt § 96 nicht; das Modell rechnet den Kalendertag. -/
theorem frage_mehr_als_sechs_wochen (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    ∃ t, abfuhrTermin .wertsteigerungDerivate d = some t ∧ toTag d + 42 < toTag t := by
  obtain ⟨t, ht, h1, _⟩ := termin_litd_tage d hd h2000
  exact ⟨t, ht, by omega⟩

/-- **Frage:** Eine Bank hat im November 2026 Steuer einbehalten. Wann ist sie nach § 96 Abs 1 Z 1 lit d EStG abzuführen, und wann nach der verwandten Regel des § 101 Abs 1 EStG? **Antwort:** Nach lit d
    bis 15. Jänner 2027, nach § 101 Abs 1 bis 15. Dezember 2026 (der 15. steht im Text des § 101; der Satz unten beweist dafür nur den Monat). Der Unterschied von einem Monat gilt im Modell für jeden Monat (`termin_litd_ein_monat_nach_101`). -/
theorem frage_lit_d_gegen_101 :
    abfuhrTermin .uebrigeUeberlassung ⟨2026, 11, 3⟩ = some ⟨2027, 1, 15⟩ ∧
    AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat 2026 11 = (2026, 12) := by decide +kernel

/-- **Frage:** Die Jahressteuer auf Zinsen aus Spareinlagen beträgt 787,50 Euro. Bleibt neben der Vorauszahlung am 15. Dezember immer noch etwas für den 30. September des Folgejahres? **Antwort:** Ja im Modell:
    Vorauszahlung 708,75 Euro, Rest 78,75 Euro. Bei jeder positiven Jahressteuer bleibt mindestens ein Cent (`rest_positiv`); das gilt unter zwei Annahmen zugleich: Der Rest wird als Jahressteuer minus Vorauszahlung gerechnet (`restzahlung`), und die Vorauszahlung wird auf ganze Cent abgerundet (der
    Text sagt dazu nichts: bei Aufrundung wäre der Rest bei einem Cent Jahressteuer null). -/
theorem frage_rest_bleibt :
    vorauszahlung 78750 = 70875 ∧ restzahlung 78750 = 7875 ∧ (∀ s : Nat, 0 < s → 1 ≤ restzahlung s) :=
  ⟨by decide, by decide, fun s h => (rest_positiv s h).2⟩

end AustrianLawLean.Fragen.KapitalertragsteuerAbfuhr
