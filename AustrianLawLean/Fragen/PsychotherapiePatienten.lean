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
**Antwort:** Nein, im Modell nicht, wenn Sie verstehen, worum es geht, aufgeklärt wurden, selbst einwilligen und die Behandlung nicht
gewöhnlich schwer beeinträchtigt. Ab 14 wird das Verstehen im Zweifel vermutet (§ 46 Abs 2 mit § 173 ABGB, `vermutung_ab_14`). Wer die
Therapie bezahlt, ist eine andere Frage. -/
theorem frage_therapie_mit_15 :
    Einwilligung.minderjaehrigReicht Einwilligung.muster = some .ja ∧
    Einwilligung.minderjaehrigReicht { Einwilligung.muster with faehig := .offen } = some .ja := by
  constructor <;> decide

/-- **Frage:** Meine Tochter (15) will keine Therapie, ich schon. Kann ich für sie einwilligen?
**Antwort:** Nein, wenn sie behandlungsbezogen entscheidungsfähig ist und nicht Gefahr in Verzug besteht (§ 46 Abs 2 und 4 mit § 173
ABGB). Das gilt für jeden solchen Fall (`kind_faehig_ohne_eigene_einwilligung`). -/
theorem frage_eltern_statt_kind :
    Einwilligung.minderjaehrigReicht
      { Einwilligung.muster with kindWilligtEin := false, elternWilligenEin := true, elternAufgeklaert := true } = some .nein := by
  decide

/-- **Frage:** Mein Sohn ist 9. Die Eltern sind sich nicht einig. Darf die Therapie beginnen, wenn einer zustimmt?
**Antwort:** Offen, wenn diese Person aufgeklärt ist. In den Fällen des § 181 ABGB entscheidet das Gericht (§ 46 Abs 2); sonst sagt der Wortlaut nicht, ob „eine“
Zustimmung reicht. Die Materialien sehen bei gleichzeitig widersprechenden Erklärungen keine Einwilligung. Annahme: Das Kind ist
noch nicht entscheidungsfähig. -/
theorem frage_eltern_uneinig :
    Einwilligung.minderjaehrigReicht
      { Einwilligung.muster with
        alter := 9, faehig := .nein, elternWilligenEin := true, elternAufgeklaert := true, uneinig := true } = some .offen := by
  decide

/-- **Frage:** Darf mein Therapeut die Sitzung aufnehmen, wenn ich nur mündlich Ja gesagt habe?
**Antwort:** Nein. Ton- und Bildaufnahmen brauchen die vorherige schriftliche Einwilligung (§ 44 Abs 5, `aufnahme_gdw`). -/
theorem frage_aufnahme_muendlich : Einwilligung.aufnahmeZulaessig true false true = false := by decide

/-- **Frage:** Ich habe meine Therapeutin vor Jahren besucht. Endet ihre Schweigepflicht mit meinem Tod?
**Antwort:** Nein. Sie gilt über den Tod der Patientin hinaus (§ 45 Abs 1); Rechtsnachfolger können nur für Vermögensinteressen der
Erbschaft oder zur Durchsetzung des letzten Willens entbinden (§ 45 Abs 3, `rechtsnachfolger_nur_zwei_gruende`). -/
theorem frage_schweigen_nach_tod :
    Entbindung.offenbarenErlaubt { Entbindung.musterOffen with patientinTot := true } = .nein ∧
    Entbindung.entbindung { Entbindung.muster with wer := .rechtsnachfolger, tot := true } = .nein := by
  constructor <;> decide

/-- **Frage:** Ich bin Erwachsenenvertreterin meines Vaters, der nicht mehr entscheidungsfähig ist. Kann ich seine Therapeutin von der
Schweigepflicht entbinden?
**Antwort:** Ja, nach dem Wortlaut, wenn alle Voraussetzungen des § 250 ABGB vorliegen (§ 45 Abs 3 Satz 2). Dazu gehört in
wichtigen Angelegenheiten der Personensorge die Genehmigung des Gerichts, außer bei Gefahr im Verzug (§ 250 Abs 3 ABGB). Die
Materialien sagen, die Vertretung könne gar nicht entbinden; das Modell folgt dem Wortlaut. -/
theorem frage_erwachsenenvertretung :
    Entbindung.entbindung { Entbindung.muster with wer := .vertretungVolljaehrig, faehig := .nein } = .ja := by decide

/-- **Frage:** Mein Therapeut wird von mir verklagt. Darf er dem Gericht aus den Sitzungen berichten?
**Antwort:** Ja, aber nur soweit es für seine Verteidigung unbedingt notwendig ist (§ 45 Abs 8, `eigene_sache_nur_notwendig`). -/
theorem frage_verklagt :
    Entbindung.offenbarenErlaubt { Entbindung.musterOffen with eigeneSache := true, notwendig := .ja } = .ja ∧
    Entbindung.offenbarenErlaubt { Entbindung.musterOffen with eigeneSache := true } = .nein := by
  constructor <;> decide

end AustrianLawLean.Fragen.PsychotherapiePatienten
