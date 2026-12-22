import AustrianLawLean.StGB.KorruptionAllaussagen

/-!
# Fragen: Strafrahmen bei Korruptionsdelikten (§§ 304 bis 309 StGB)

Beispielfragen an das Modul `StGB.KorruptionAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `StGB.Korruption`; Fassung vom 13. Dezember 2026);
sie betreffen den Strafrahmen nach dem Wert des Vorteils, nicht die Strafzumessung im Einzelfall. Sie gelten für Taten unter der geltenden Fassung; ältere Fassungen sind nicht modelliert (§§ 1 und 61 StGB). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KorruptionAllaussagen

open AustrianLawLean.StGB.Korruption AustrianLawLean.StGB.KorruptionAllaussagen

/-- **Frage:** Ein Amtsträger lässt sich für ein pflichtwidriges Amtsgeschäft genau 3 000 Euro versprechen. Gilt schon der höhere Strafrahmen „über 3 000 Euro“?
**Antwort:** Nein. Der höhere Rahmen setzt voraus, dass der Wert des Vorteils 3 000 Euro übersteigt (§ 304 Abs 2: „3.000 Euro übersteigenden Wert des Vorteils“); bei genau 3 000 Euro bleibt es im Modell bei Freiheitsstrafe bis zu drei Jahren,
bei einem Cent mehr sind es sechs Monate bis fünf Jahre. Für jeden anderen Wert wechselt der Rahmen nicht: Er ändert sich im Modell beim Schritt auf den nächsten Cent nur bei 3 000, 50 000 und 300 000 Euro
(`rahmen_wechsel_pflichtwidrig`). -/
theorem frage_genau_3000_euro :
    rahmenNachWert staffelPflichtwidrig 300000 = ⟨0, 36⟩ ∧ rahmenNachWert staffelPflichtwidrig 300001 = ⟨6, 60⟩ ∧
    (∀ w : Nat, rahmenNachWert staffelPflichtwidrig (w + 1) ≠ rahmenNachWert staffelPflichtwidrig w ↔
      (w = grenze3000 ∨ w = grenze50000 ∨ w = grenze300000)) :=
  ⟨by decide, by decide, rahmen_wechsel_pflichtwidrig⟩

/-- **Frage:** Kann es sein, dass ein höherer Wert des Vorteils zu einem milderen Strafrahmen führt, etwa wegen der Staffelung?
**Antwort:** Nein, im Modell in keiner der drei Staffeln (§ 304 Abs 2, § 305 Abs 3, § 308 Abs 3 StGB und die entsprechenden Absätze der übrigen Tatbestände): Bei einem höheren Wert sind Untergrenze und
Obergrenze der Freiheitsstrafe nie kleiner (`rahmen_monoton_pflichtwidrig`, `rahmen_monoton_pflichtgemaess`, `rahmen_monoton_intervention`). Beispiel: 2 000 Euro gegen 60 000 Euro bei § 304: bis zu drei Jahren
gegen ein bis zehn Jahre. Die Aussage gilt für das Modell der Staffeln, nicht für die Strafzumessung im Einzelfall. -/
theorem frage_hoeherer_wert_nie_milder :
    (∀ a b : Nat, a ≤ b → nichtMilder (rahmenNachWert staffelPflichtwidrig b) (rahmenNachWert staffelPflichtwidrig a)) ∧
    (∀ a b : Nat, a ≤ b → nichtMilder (rahmenNachWert staffelPflichtgemaess b) (rahmenNachWert staffelPflichtgemaess a)) ∧
    (∀ a b : Nat, a ≤ b → nichtMilder (rahmenNachWert staffelIntervention b) (rahmenNachWert staffelIntervention a)) ∧
    rahmenNachWert staffelPflichtwidrig 200000 = ⟨0, 36⟩ ∧ rahmenNachWert staffelPflichtwidrig 6000000 = ⟨12, 120⟩ :=
  ⟨rahmen_monoton_pflichtwidrig, rahmen_monoton_pflichtgemaess, rahmen_monoton_intervention, by decide, by decide⟩

/-- **Frage:** Ein Unternehmer schenkt einem Amtsträger für ein pflichtwidriges Amtsgeschäft nacheinander drei Vorteile, die jeder für sich unter 3 000 Euro bleiben. Zählt jedes für sich?
**Antwort:** Nein, im Modell nicht, wenn sie aus einem einheitlichen Anlass stammen: Dann ist der Gesamtwert die Summe (Lesart nach OGH RS0096174, die für §§ 304, 305 und 307 den Zusammenrechnungsgrundsatz des § 29 ablehnt, aber bei einheitlichem Vorsatz, demselben Anlass und demselben Geschenkgeber zusammenzählt; `gesamtwert_cons`), und ein weiterer
Vorteil macht den Rahmen nie milder (`rahmen_mit_weiterem_vorteil`). Beispiel: 3 × 1 500 Euro ergeben 4 500 Euro, also sechs Monate bis fünf Jahre statt höchstens drei Jahre.
Das setzt voraus, dass die drei Vorteile aus einem einheitlichen Vorsatz vom selben Geber stammen. Stammen sie aus verschiedenen Anlässen, rechnet das Modell nicht zusammen (nicht modelliert). -/
theorem frage_mehrere_geschenke :
    gesamtwert [150000, 150000, 150000] = 450000 ∧
    rahmenNachWert staffelPflichtwidrig (gesamtwert [150000, 150000, 150000]) = ⟨6, 60⟩ ∧
    rahmenNachWert staffelPflichtwidrig 150000 = ⟨0, 36⟩ ∧
    (∀ (v : Nat) (vs : List Nat), nichtMilder (rahmenNachWert staffelPflichtwidrig (gesamtwert (v :: vs)))
        (rahmenNachWert staffelPflichtwidrig (gesamtwert vs))) :=
  ⟨by decide, by decide, by decide, rahmen_mit_weiterem_vorteil⟩

end AustrianLawLean.Fragen.KorruptionAllaussagen
