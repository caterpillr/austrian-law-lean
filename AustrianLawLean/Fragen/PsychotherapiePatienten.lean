import AustrianLawLean.PsychThG.Einwilligung
import AustrianLawLean.PsychThG.Entbindung

/-!
# Fragen: Psychotherapie, Einwilligung, Verschwiegenheit (§§ 40, 43 bis 46 PThG 2024)

Beispielfragen an die Module `PsychThG.Einwilligung` und `PsychThG.Entbindung`. Die Antworten gelten im
Modell (Fassung 27. Dezember 2026). Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Psychotherapiegesetz 2024 (Gesetzesnummer `20012578`): § 40 (`NOR40261811`),
§ 43 (`NOR40261814`), § 44 (`NOR40261815`), § 45 (`NOR40261816`), § 46 (`NOR40261817`).
-/

namespace AustrianLawLean.Fragen.PsychotherapiePatienten

open AustrianLawLean.PsychThG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich bin 15 und möchte eine Psychotherapie. Brauche ich die Unterschrift meiner Eltern?
**Antwort:** Nein, wenn Sie verstehen, worum es geht, aufgeklärt wurden und selbst einwilligen. Die Behandlung darf Sie außerdem
nicht gewöhnlich schwer beeinträchtigen. Ab 14 wird das Verstehen im Zweifel vermutet (§ 46 Abs 2 PThG 2024 mit § 173 ABGB).
Wer die Therapie bezahlt, ist eine andere Frage. -/
theorem frage_therapie_mit_15 :
    Einwilligung.minderjaehrigReicht Einwilligung.muster = some .ja ∧
    Einwilligung.minderjaehrigReicht { Einwilligung.muster with faehig := .offen } = some .ja := by
  constructor <;> decide

/-- **Frage:** Meine Tochter (15) will keine Therapie, ich schon. Kann ich für sie einwilligen?
**Antwort:** Nein, wenn Ihre Tochter versteht, worum es geht, und keine Gefahr in Verzug besteht. Dann zählt ihre eigene
Einwilligung (§ 46 Abs 2 und 4 PThG 2024 mit § 173 ABGB). -/
theorem frage_eltern_statt_kind :
    Einwilligung.minderjaehrigReicht
      { Einwilligung.muster with kindWilligtEin := false, elternWilligenEin := true, elternAufgeklaert := true } = some .nein := by
  decide

/-- **Frage:** Mein Sohn ist 9. Die Eltern sind sich nicht einig. Darf die Therapie beginnen, wenn einer zustimmt?
**Antwort:** Das ist offen, wenn Sie als zustimmender Elternteil aufgeklärt sind und Ihr Sohn noch nicht selbst entscheiden kann.
Das Gesetz sagt nicht, ob eine Zustimmung reicht; die Erläuterungen sehen bei widersprechenden Erklärungen keine Einwilligung. In
manchen Fällen entscheidet das Gericht (§ 46 Abs 2 PThG 2024, § 181 ABGB). -/
theorem frage_eltern_uneinig :
    Einwilligung.minderjaehrigReicht
      { Einwilligung.muster with
        alter := 9, faehig := .nein, elternWilligenEin := true, elternAufgeklaert := true, uneinig := true } = some .offen := by
  decide

/-- **Frage:** Darf mein Therapeut die Sitzung aufnehmen, wenn ich nur mündlich Ja gesagt habe?
**Antwort:** Nein. Ton- und Bildaufnahmen brauchen vorher Ihre schriftliche Einwilligung (§ 44 Abs 5 PThG 2024). -/
theorem frage_aufnahme_muendlich : Einwilligung.aufnahmeZulaessig true false true = false := by decide

/-- **Frage:** Ich habe meine Therapeutin vor Jahren besucht. Endet ihre Schweigepflicht mit meinem Tod?
**Antwort:** Nein, die Schweigepflicht gilt über Ihren Tod hinaus. Ihre Erben können nur für Vermögensinteressen der Erbschaft oder
zur Durchsetzung Ihres letzten Willens entbinden. Ob Sie selbst schon zu Lebzeiten ausdrücklich und nachweislich für den Todesfall
entbinden können, ist offen: Die Erläuterungen sehen das vor, das Gesetz sagt dazu nichts (§ 45 Abs 1 und 3 PThG 2024). -/
theorem frage_schweigen_nach_tod :
    Entbindung.offenbarenErlaubt { Entbindung.musterOffen with patientinTot := true } = .nein ∧
    Entbindung.entbindung { Entbindung.muster with wer := .rechtsnachfolger, tot := true } = .nein ∧
    Entbindung.entbindung { Entbindung.muster with tot := true, fuerTodesfall := true } = .offen := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- **Frage:** Ich bin Erwachsenenvertreterin meines Vaters, der nicht mehr entscheidungsfähig ist. Kann ich seine Therapeutin von der
Schweigepflicht entbinden?
**Antwort:** Ja, nach dem Wortlaut, wenn alle Voraussetzungen des § 250 ABGB vorliegen (§ 45 Abs 3 PThG 2024). In wichtigen
Angelegenheiten der Personensorge brauchen Sie dafür die Genehmigung des Gerichts, außer bei Gefahr im Verzug. Die Erläuterungen
sagen allerdings, die Vertretung könne gar nicht entbinden. -/
theorem frage_erwachsenenvertretung :
    Entbindung.entbindung { Entbindung.muster with wer := .vertretungVolljaehrig, faehig := .nein } = .ja := by decide

/-- **Frage:** Mein Therapeut wird von mir verklagt. Darf er dem Gericht aus den Sitzungen berichten?
**Antwort:** Ja, aber nur, soweit es für seine Verteidigung unbedingt notwendig ist (§ 45 Abs 8 PThG 2024). -/
theorem frage_verklagt :
    Entbindung.offenbarenErlaubt { Entbindung.musterOffen with eigeneSache := true, notwendig := .ja } = .ja ∧
    Entbindung.offenbarenErlaubt { Entbindung.musterOffen with eigeneSache := true } = .nein := by
  constructor <;> decide

end AustrianLawLean.Fragen.PsychotherapiePatienten
