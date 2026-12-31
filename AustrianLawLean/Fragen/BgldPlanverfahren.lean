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

/-- Die Gemeinde hat im Burgenland den neuen Flächenwidmungsplan am 3. März 2025 vollständig zur Genehmigung vorgelegt, und die
    Landesregierung hat bis 27. Mai nichts entschieden. Gilt der Plan als genehmigt?

    Ja, mit Ablauf der zwölf Wochen gilt die Genehmigung als erteilt (§ 42a Abs 2 Bgld. RPG 2019). -/
theorem schweigen_genehmigt_widmungsplan :
    Widmungsverfahren.genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) none ⟨2025, 5, 27⟩ = some .genehmigtDurchFristablauf := by
  decide +kernel

/-- Und wenn es im Burgenland um das Örtliche Entwicklungskonzept geht: Gilt es nach Monaten ohne Antwort als genehmigt?

    Nein, das Konzept braucht einen Genehmigungsbescheid der Landesregierung (§ 29 Abs 11 Bgld. RPG 2019). -/
theorem konzept_braucht_bescheid :
    Widmungsverfahren.genehmigung .oek (some ⟨2025, 3, 3⟩) none ⟨2027, 3, 3⟩ = some .bescheidNoetig := by
  decide +kernel

/-- In Ihrer burgenländischen Gemeinde liegt der Entwurf des Flächenwidmungsplans bis 13. April 2026 auf, und Sie haben
    Bedenken. Dürfen Sie noch am letzten Tag schriftlich Einwände einbringen, auch ohne Grundstück in der Gemeinde?

    Ja, innerhalb der Auflagefrist ist dazu jedermann berechtigt; die Einwände müssen begründet und schriftlich sein
    (§ 42 Abs 4 Bgld. RPG 2019). -/
theorem einwand_am_letzten_tag :
    Entwicklungskonzept.erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ ⟨2026, 4, 13⟩ = some .ja := by decide +kernel

/-- Sie bauen in Österreich, im Burgenland, und haben seit 4. März 2024 eine rechtskräftige Baubewilligung, die dem
    Flächenwidmungsplan widerspricht. Kann sie am 5. März 2026 noch für nichtig erklärt werden?

    Nein, das geht nur innerhalb von zwei Jahren nach der Rechtskraft (§ 45 Abs 6 Bgld. RPG 2019). -/
theorem baubescheid_nach_zwei_jahren :
    Bebauungsplan.nichtigerklaerungInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein := by decide +kernel

/-- Darf die Gemeinde im Burgenland den Bebauungsplan einfach aufheben, ohne ihn zu ersetzen?

    Nein, eine ersatzlose Aufhebung ist nicht zulässig (§ 49 Abs 5 Bgld. RPG 2019). -/
theorem bebauungsplan_ersatzlos (b : Wertung) :
    Bebauungsplan.aufhebungZulaessig ⟨2026, 3, 2⟩ b false = some .nein := rfl

/-- Sie möchten im Burgenland Grünland rasch als Bauland widmen lassen, die Fläche ist 2 000 Quadratmeter groß. Ist das
    vereinfachte Verfahren wegen der Grenze von 1 500 Quadratmetern sicher ausgeschlossen?

    Nein, sicher ausgeschlossen ist es nicht: Die Grenze gilt für den genannten Fall des dringenden Wohn- oder Baubedarfs, und die
    Fälle sind nur Beispiele; ob ein anderer Fall vorliegt, ist offen. Diese Regel gilt nur bis Ende 2027, und mit einem
    rechtskräftigen Entwicklungskonzept gibt es für bestimmte Baulandarten ein Verfahren ohne Flächengrenze (§§ 44 Abs 2, 44a Bgld. RPG 2019). -/
theorem grosse_flaeche_offen :
    VereinfachtesVerfahren.beruecksichtigungswuerdig (.bauland 1 2000 .ja .ja) = .offen := by decide

end AustrianLawLean.Fragen.BgldPlanverfahren
