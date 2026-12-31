import AustrianLawLean.BgldRPG.VereinfachtesVerfahren
import AustrianLawLean.BgldRPG.Bebauungsplan

/-!
# Fragen: Flächenwidmung und Bebauungsplan im Burgenland

Zum Verfahren nach dem Bgld. RPG 2019, Stand 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BgldPlanverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BgldRPG

/-- **Frage:** Ihre burgenländische Gemeinde hat den neuen Flächenwidmungsplan am 3. März 2025 mit allen Unterlagen zur Genehmigung vorgelegt
    (ordentliches Verfahren). Die Landesregierung hat bis 27. Mai 2025 nichts entschieden. Ist der Plan genehmigt?
    **Antwort:** Ja. Nach zwölf Wochen ohne Entscheidung gilt die Genehmigung als erteilt. Die Frist läuft erst, wenn die Unterlagen
    vollständig sind. Im vereinfachten Verfahren sind es nur sechs Wochen (§§ 42a Abs 2, 44 Abs 8 des Burgenländischen
    Raumplanungsgesetzes 2019). -/
theorem frage_bgld_plan_schweigen :
    Widmungsverfahren.genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) none ⟨2025, 5, 27⟩ = some .genehmigtDurchFristablauf ∧
    Widmungsverfahren.genehmigung .widmungsplan none none ⟨2025, 5, 27⟩ = some .fristNichtBegonnen ∧
    Widmungsverfahren.genehmigung .vereinfacht (some ⟨2025, 3, 3⟩) none ⟨2025, 4, 15⟩ = some .genehmigtDurchFristablauf := by
  decide +kernel

/-- **Frage:** Ihre burgenländische Gemeinde hat das Örtliche Entwicklungskonzept vorgelegt und seit Monaten keine Antwort der
    Landesregierung. Gilt es dadurch als genehmigt?
    **Antwort:** Nein. Das Konzept ist erst mit einem Genehmigungsbescheid der Landesregierung genehmigt; die Gemeinde muss auf den Bescheid
    warten oder ihn verlangen (§ 29 Abs 11 des Burgenländischen Raumplanungsgesetzes 2019). -/
theorem frage_bgld_konzept_bescheid :
    Widmungsverfahren.genehmigung .oek (some ⟨2025, 3, 3⟩) none ⟨2027, 3, 3⟩ = some .bescheidNoetig := by
  decide +kernel

/-- **Frage:** In Ihrer burgenländischen Gemeinde liegt der Entwurf des Flächenwidmungsplans bis 13. April 2026 auf, und Sie haben
    Bedenken. Können Sie noch am letzten Tag Einwände einbringen, auch ohne Grundstück in der Gemeinde?
    **Antwort:** Ja. Während der Auflage kann jedermann Erinnerungen einbringen. Sie müssen schriftlich und begründet sein (§ 42 Abs 4 des
    Burgenländischen Raumplanungsgesetzes 2019). -/
theorem frage_bgld_einwand :
    Entwicklungskonzept.erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ ⟨2026, 4, 13⟩ = some .ja := by decide +kernel

/-- **Frage:** Eine Baubewilligung in Ihrer burgenländischen Gemeinde widerspricht dem Flächenwidmungsplan. Sie ist seit 4. März 2024
    rechtskräftig. Kann sie am 5. März 2026 noch für nichtig erklärt werden?
    **Antwort:** Nein. Eine Nichtigerklärung ist nur innerhalb von zwei Jahren nach der Rechtskraft möglich (§ 45 Abs 6 des
    Burgenländischen Raumplanungsgesetzes 2019). -/
theorem frage_bgld_nichtig :
    Bebauungsplan.nichtigerklaerungInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf Ihre burgenländische Gemeinde den Bebauungsplan aufheben, ohne ihn zu ersetzen?
    **Antwort:** Nein. Eine ersatzlose Aufhebung ist nicht zulässig. Mit Ersatz darf die Gemeinde den Plan in begründeten Fällen aufheben
    (§ 49 Abs 5 des Burgenländischen Raumplanungsgesetzes 2019). -/
theorem frage_bgld_aufhebung (b : Wertung) :
    Bebauungsplan.aufhebungZulaessig ⟨2026, 3, 2⟩ b false = some .nein ∧
    Bebauungsplan.aufhebungZulaessig ⟨2026, 3, 2⟩ .ja true = some .ja := ⟨rfl, rfl⟩

/-- **Frage:** Sie möchten im Burgenland rasch 2 000 m² Grünland als Bauland widmen lassen. Ist das vereinfachte Verfahren wegen der
    Grenze von 1 500 m² sicher ausgeschlossen?
    **Antwort:** Nein, sicher ausgeschlossen ist es nicht. Die Grenze gilt für den genannten Fall eines dringenden Wohn- oder Baubedarfs;
    die Fälle sind nur Beispiele. Ob ein anderer Fall vorliegt, ist offen. Dieses Verfahren gibt es nur bis Ende 2027. Hat die Gemeinde
    ein rechtskräftiges Entwicklungskonzept, gibt es für bestimmte Baulandarten ein Verfahren ohne Flächengrenze (§§ 44 Abs 2 und 44a des
    Burgenländischen Raumplanungsgesetzes 2019). -/
theorem frage_bgld_grosse_flaeche :
    VereinfachtesVerfahren.beruecksichtigungswuerdig (.bauland 1 1500 .ja .ja) = .ja ∧
    VereinfachtesVerfahren.beruecksichtigungswuerdig (.bauland 1 2000 .ja .ja) = .offen ∧
    VereinfachtesVerfahren.voraussetzungen44 VereinfachtesVerfahren.muster44 ⟨2028, 1, 1⟩ = none ∧
    VereinfachtesVerfahren.voraussetzungen44a (.bauland 1) true .nein .nein ⟨2026, 3, 2⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.BgldPlanverfahren
