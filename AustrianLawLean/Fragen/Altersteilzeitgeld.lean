import AustrianLawLean.AlVG.AltersteilzeitgeldAllaussagen

/-!
# Fragen: Altersteilzeitgeld des Arbeitgebers (§§ 27 und 28 AlVG)

Beispielfragen an `AlVG.AltersteilzeitgeldAllaussagen`. Die Antworten gelten im Modell (Lesarten und Annahmen siehe die Köpfe von `AlVG.Altersteilzeitgeld` und
`AlVG.AltersteilzeitgeldAllaussagen`); Beträge in Cent. Stand 18. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Altersteilzeitgeld

open AustrianLawLean.AlVG.Altersteilzeitgeld
open AustrianLawLean.AlVG.AltersteilzeitgeldAllaussagen

/-- **Frage:** Mein Arbeitgeber zahlt mir als Lohnausgleich mehr als die Hälfte des Unterschiedsbetrags zwischen meinem früheren und meinem jetzigen Entgelt. Bekommt er dafür mehr
    Altersteilzeitgeld?
    **Antwort:** Im Modell steigt der Aufwand für das zusätzliche Entgelt nicht (ob höhere Beiträge auf den Überschuss mehr Aufwand ergeben, entscheidet das Modell nicht): Sobald das zusätzliche Entgelt den Mindest-Lohnausgleich (halber Unterschiedsbetrag, in ganzen Cent aufgerundet) erreicht, ändert jedes weitere nichts am Lohnausgleichs-Aufwand (für alle Beträge, im Modell; Dienstgeberbeiträge und Sozialversicherungs-Mehraufwand sind Eingaben und hier nicht berührt;
    der Text: Abgegolten wird ein Lohnausgleich „in der Höhe von 50 vH des Unterschiedsbetrages“). -/
theorem frage_hoeherer_lohnausgleich (z z' dgb o u : Nat) (hz : lohnausgleichMindestens o u ≤ z) (hz' : lohnausgleichMindestens o u ≤ z') :
    lohnausgleichAufwand z dgb o u = lohnausgleichAufwand z' dgb o u :=
  lohnausgleichAufwand_hoeher_ohne_wirkung z z' dgb o u hz hz'

/-- **Frage:** Ich war bisher 385 Zehntelstunden je Woche (38,5 Stunden) beschäftigt (gleich der Normalarbeitszeit) und gehe auf 134 (13,4 Stunden), das sind weniger als 40 vH. Kann die Voraussetzung der Arbeitszeit (Z 2) trotzdem noch ‚offen‘ sein?
    **Antwort:** Nein: Unter 40 vH der bisherigen Arbeitszeit ist Z 2 `nein`, nicht offen, im Modell auch dann, wenn die gesetzliche oder kollektivvertragliche Normalarbeitszeit anders ist (das folgt aus der Lesart des Ausgangsmoduls, das Band auf die bisherige Arbeitszeit zu beziehen; ob bei einer bisherigen Arbeitszeit über der gesetzlichen oder kollektivvertraglichen diese die Bezugsgröße ist, sagt der Text nicht; eine Durchrechnungsvereinbarung nach Abs 3 ist hier nicht berücksichtigt); bei 154 (40 vH) ist es `ja`. -/
theorem frage_unter_vierzig_vh :
    arbeitszeitVerringert 385 385 134 = .nein ∧ arbeitszeitVerringert 385 385 154 = .ja ∧
    (∀ kv : Nat, arbeitszeitVerringert 385 kv 134 = .nein) :=
  ⟨by decide, by decide, fun kv => arbeitszeitVerringert_nein_ausserhalb_band 385 kv 134 (by omega)⟩

/-- **Frage:** Mir fehlt eine Woche an den 884 Wochen Beschäftigung, und ob meine Arbeitszeit-Verringerung ausreicht, ist unklar. Bleibt dann der Anspruch offen?
    **Antwort:** Nein: Mit weniger als 884 Wochen ist der Anspruch dem Grunde nach für jede Eingabe `nein` (hier für jede Wochenzahl unter 884 bei sonst festen Eingaben); offen bleibt er nur, wenn alles andere feststeht (im Modell). -/
theorem frage_883_wochen :
    ∀ w : Nat, w < 884 →
      anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ w false 400 400 385 160 1000 4000 4000 2000 true true false = .nein :=
  fun _ h => anspruch_nein_wenn_wochen_fehlen _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ h

end AustrianLawLean.Fragen.Altersteilzeitgeld
