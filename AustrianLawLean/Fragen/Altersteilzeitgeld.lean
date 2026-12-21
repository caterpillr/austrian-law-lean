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
    **Antwort:** Für das zusätzliche Entgelt selbst: nein (Abs 5 Satz 1: abgegolten wird ein Lohnausgleich „in der Höhe von 50 vH des Unterschiedsbetrages“). Sobald das zusätzliche Entgelt den
    Mindest-Lohnausgleich (halber Unterschiedsbetrag, in ganzen Cent aufgerundet) erreicht, ändert im Modell jedes weitere nichts am Lohnausgleichs-Aufwand, bei gleichen Dienstgeberbeiträgen.
    Ob höhere Dienstgeberbeiträge auf den Überschuss zählen, entscheidet das Modell nicht: Sie sind Eingabe, ebenso der Sozialversicherungs-Mehraufwand. -/
theorem frage_hoeherer_lohnausgleich (z z' dgb o u : Nat) (hz : lohnausgleichMindestens o u ≤ z) (hz' : lohnausgleichMindestens o u ≤ z') :
    lohnausgleichAufwand z dgb o u = lohnausgleichAufwand z' dgb o u :=
  lohnausgleichAufwand_hoeher_ohne_wirkung z z' dgb o u hz hz'

/-- **Frage:** Ich war bisher 385 Zehntelstunden je Woche (38,5 Stunden) beschäftigt (gleich der Normalarbeitszeit) und gehe auf weniger als 154 (weniger als 40 vH, zum Beispiel 134, das sind 13,4 Stunden).
    Kann die Voraussetzung der Arbeitszeit nach Abs 2 Z 2 trotzdem noch offen sein?
    **Antwort:** Vorbehalt zuerst: Eine Durchrechnungsvereinbarung nach Abs 3 (sechs Monate, 20 bis 80 vH, Schwankungen ausgeglichen) ist im Anspruch nicht verdrahtet und hier nicht berücksichtigt;
    ob eine feste Quote unter 40 vH darunter fallen kann, lässt der Text offen. Für Z 2 allein ist die Antwort im Modell nein, nicht offen: Unter 40 vH der bisherigen Arbeitszeit ist Z 2 nein, und bei 154 (40 vH) ist es ja.
    Der dritte Teil des Satzes gilt auch bei anderer gesetzlicher oder kollektivvertraglicher Normalarbeitszeit; das folgt aus der Lesart des Ausgangsmoduls, das Band auf die bisherige Arbeitszeit zu beziehen
    (ob bei einer bisherigen Arbeitszeit über der gesetzlichen oder kollektivvertraglichen diese die Bezugsgröße ist, sagt der Text nicht). -/
theorem frage_unter_vierzig_vh :
    (∀ neu : Nat, neu < 154 → arbeitszeitVerringert 385 385 neu = .nein) ∧ arbeitszeitVerringert 385 385 154 = .ja ∧
    (∀ kv neu : Nat, neu < 154 → arbeitszeitVerringert 385 kv neu = .nein) :=
  ⟨fun neu h => arbeitszeitVerringert_nein_ausserhalb_band 385 385 neu (by omega), by decide,
    fun kv neu h => arbeitszeitVerringert_nein_ausserhalb_band 385 kv neu (by omega)⟩

/-- **Frage:** Mir fehlt eine Woche an den 884 Wochen Beschäftigung, und ob meine Arbeitszeit-Verringerung ausreicht, ist unklar. Bleibt dann der Anspruch offen?
    **Antwort:** Nein: Mit weniger als 884 Wochen ist der Anspruch dem Grunde nach für jede Eingabe nein (hier für jede Wochenzahl unter 884 bei sonst festen Eingaben); mit 884 Wochen bleibt er bei
    denselben Eingaben offen. Offen bleibt er nur, wenn alles andere feststeht (im Modell). -/
theorem frage_883_wochen :
    (∀ w : Nat, w < 884 →
      anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ w false 400 400 385 160 1000 4000 4000 2000 true true false = .nein) ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 400 400 385 160 1000 4000 4000 2000 true true false = .offen :=
  ⟨fun _ h => anspruch_nein_wenn_wochen_fehlen _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ h, by decide +kernel⟩

end AustrianLawLean.Fragen.Altersteilzeitgeld
