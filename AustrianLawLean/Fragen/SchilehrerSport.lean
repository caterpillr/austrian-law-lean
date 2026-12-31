import AustrianLawLean.KtnSSchV.Ausbildung
import AustrianLawLean.KtnSSchV.Befugnis
import AustrianLawLean.WrUnterweisung.Lehrberechtigung
import AustrianLawLean.WrUnterweisung.Helmpflicht
import AustrianLawLean.StmkLSportG.Helmpflicht
import AustrianLawLean.StmkLSportG.Foerderung

/-!
# Fragen: Schilehrer, Wintersport und Sportförderung in Kärnten, Wien und der Steiermark

Beispielfragen an die Module `KtnSSchV/` (Kärntner Schischulenverordnung), `WrUnterweisung/` (Wiener Gesetz über die
Unterweisung in Wintersportarten) und `StmkLSportG/` (Steiermärkisches Landessportgesetz 2015). Wo der Text schweigt,
ist die Antwort offen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchilehrerSport

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie möchten in Kärnten die Ausbildung zum Schilehrer-Anwärter beginnen. Sie werden am 1. Juni 2025 15 Jahre alt und melden sich am 2. Juni 2025 an; die übrigen Voraussetzungen sind erfüllt. Ist das möglich?
    **Antwort:** Ja, wenn alles zusammenkommt: 15 Jahre (mit dem Geburtstag erreicht), EU- oder EWR-Staatsbürgerschaft, Deutschkenntnisse, Schikönnen und körperliche Eignung, bezahlte Kursgebühr und Verlässlichkeit (§ 9 Kärntner Schischulgesetz, § 1 Abs 3 Kärntner Schischulenverordnung). Zur Abschlussprüfung dürfen Sie erst ab dem 16. Geburtstag. -/
theorem frage_kaernten_anwaerter_ja :
    AustrianLawLean.KtnSSchV.Ausbildung.zulassungAnwaerter
      AustrianLawLean.KtnSSchV.Ausbildung.musterBewerber = ja := by
  decide

/-- **Frage:** In Kärnten haben Sie die Anwärterprüfung bestanden, aber erst fünf Tage als Lehrkraft an einer Schischule gearbeitet. Dürfen Sie gleich den Kurs für den Landesschilehrer erster Teil beginnen?
    **Antwort:** Das ist offen, wenn Sie mindestens 15 sind, EU-Bürger oder gleichgestellt sind und Ihr Können einen Abschluss erwarten lässt. Die Verordnung verlangt zwei Wochen Tätigkeit als Lehrkraft an einer Schischule (§ 10 Abs 1 Kärntner Schischulenverordnung). Das Gesetz sagt dagegen, dass Sie zuzulassen sind (§ 9 Abs 2 Kärntner Schischulgesetz). Stellen Sie den Antrag, und verlangen Sie bei einer Ablehnung eine Begründung. -/
theorem frage_kaernten_ls1_zu_kurz :
    AustrianLawLean.KtnSSchV.Ausbildung.zulassungLS1
      { AustrianLawLean.KtnSSchV.Ausbildung.musterBewerber with taetigkeitTage := 5 } = offen := by
  decide

/-- **Frage:** Dürfen Sie in Kärnten als Schilehrer-Anwärter Schiunterricht im freien Schiraum geben?
    **Antwort:** Nein. Anwärter dürfen nur auf geöffneten Pisten unterrichten (§ 22 Abs 2 der Kärntner Schischulenverordnung). -/
theorem frage_kaernten_anwaerter_schiraum :
    AustrianLawLean.KtnSSchV.Befugnis.darf AustrianLawLean.KtnSSchV.Befugnis.Stufe.anwaerter
      AustrianLawLean.KtnSSchV.Befugnis.Gelaende.freierSchiraum = false := by
  decide

/-- **Frage:** Sie haben die Prüfung in Kärnten abgelegt und in einem Fach „nicht genügend“ erhalten, in den anderen „gut“. Haben Sie bestanden?
    **Antwort:** Nein. Die Prüfung gilt nur dann als mit Erfolg abgelegt, wenn kein Gegenstand schlechter als genügend bewertet ist (§ 19 Abs 3 der Kärntner Schischulenverordnung). -/
theorem frage_kaernten_pruefung_nicht_genuegend :
    AustrianLawLean.KtnSSchV.Ausbildung.gesamtbeurteilung
      [AustrianLawLean.KtnSSchV.Ausbildung.Note.gut, AustrianLawLean.KtnSSchV.Ausbildung.Note.nichtGenuegend] =
      AustrianLawLean.KtnSSchV.Ausbildung.Erfolg.nichtBestanden := by
  decide

/-- **Frage:** Sie sind in Wien 19 Jahre alt und möchten die Ausbildung zum Diplomschilehrer beginnen. Ist das möglich?
    **Antwort:** Nein. Dafür muss das 20. Lebensjahr vollendet sein (§ 11 Abs 1 Z 2 des Wiener Gesetzes über die Unterweisung in Wintersportarten). -/
theorem frage_wien_diplom_alter :
    AustrianLawLean.WrUnterweisung.Lehrberechtigung.zulassungDiplom
      { AustrianLawLean.WrUnterweisung.Lehrberechtigung.musterAntrag with
        geburt := ⟨2006, 3, 10⟩, antrag := ⟨2025, 3, 11⟩ } = nein := by
  decide

/-- **Frage:** Sie haben in Wien die Schiführerausbildung abgeschlossen. Berechtigt Sie die allein, gegen Bezahlung Schiunterricht zu geben?
    **Antwort:** Nein. Die Schiführerausbildung selbst berechtigt nur zur alpinen Tourenführung (§ 10 Abs 2 Z 3 des Wiener Gesetzes über die Unterweisung in Wintersportarten). Für Unterricht braucht es eine Ausbildung mit Unterweisungsberechtigung, etwa die Diplomschilehrer- oder die Landesschilehrerausbildung (§ 10 Abs 2). -/
theorem frage_wien_fuehrer_kein_unterricht :
    AustrianLawLean.WrUnterweisung.Lehrberechtigung.berechtigung
      AustrianLawLean.WrUnterweisung.Lehrberechtigung.Ausbildung.schiFuehrer ≠
      AustrianLawLean.WrUnterweisung.Lehrberechtigung.Berechtigung.unterweisung
        AustrianLawLean.WrUnterweisung.Lehrberechtigung.Sparte.schilauf :=
  AustrianLawLean.WrUnterweisung.Lehrberechtigung.fuehrer_nicht_unterweisung _ _ (Or.inl rfl)

/-- **Frage:** Ihr Sohn ist 14 Jahre alt und fährt in Wien auf einer Schipiste Ski. Muss er einen Helm tragen, und wer muss dafür sorgen?
    **Antwort:** Ja. Die Erziehungsberechtigten und Aufsichtspersonen müssen sicherstellen, dass er bis zum vollendeten 15. Lebensjahr einen Helm trägt (§ 3 Abs 1 des Wiener Gesetzes über die Unterweisung in Wintersportarten). -/
theorem frage_wien_helm_erziehungsberechtigte :
    AustrianLawLean.WrUnterweisung.Helmpflicht.helmPflichtErziehungsberechtigte
      ⟨2011, 3, 10⟩ ⟨2025, 7, 1⟩ AustrianLawLean.Grundlagen.Wertung.Wertung.ja = ja := by
  decide

/-- **Frage:** Ihre Tochter ist in der Steiermark am 1. Juni 2025 genau 15 Jahre alt geworden. Am 2. Juni 2025 fährt sie auf einer Schiroute Ski. Muss sie einen Helm tragen?
    **Antwort:** Nein. Die Helmpflicht des Steiermärkischen Landessportgesetzes endet mit dem vollendeten 15. Lebensjahr (§ 12); am Geburtstag selbst ist das offen. -/
theorem frage_stmk_helm_fuenfzehn :
    AustrianLawLean.StmkLSportG.Helmpflicht.helmPflichtKind
      ⟨2010, 6, 1⟩ ⟨2025, 6, 2⟩ AustrianLawLean.Grundlagen.Wertung.Wertung.ja
      AustrianLawLean.Grundlagen.Wertung.Wertung.ja = nein := by
  decide

/-- **Frage:** Ein Sportverein in der Steiermark richtet eine Veranstaltung aus, bei der er erwerbsmäßig Sport betreibt. Kann das Land sie dennoch fördern?
    **Antwort:** Das ist offen. Die Förderung darf nach § 3 Abs 3 nur „grundsätzlich“ nicht erwerbsmäßig betriebenen Sport erfassen, und das Gesetz nennt keine Ausnahme. Einen Anspruch gibt es ohnehin nicht (§ 3 Abs 1). -/
theorem frage_stmk_erwerb_offen :
    AustrianLawLean.StmkLSportG.Foerderung.zulaessig
      ⟨nein, ja, ja, ja, nein, nein⟩ = offen := by
  decide

/-- **Frage:** In der Steiermark soll das Land eine Skihütte mitfinanzieren, die vor allem Touristen dient. Ist das zulässig?
    **Antwort:** Nein. Mittel der Sportförderung dürfen nicht für Anlagen verwendet werden, die primär dem Tourismus dienen (§ 3 Abs 2 des Steiermärkischen Landessportgesetzes 2015). -/
theorem frage_stmk_tourismus_nein :
    AustrianLawLean.StmkLSportG.Foerderung.zulaessig
      ⟨ja, nein, ja, ja, nein, nein⟩ = nein := by
  decide

end AustrianLawLean.Fragen.SchilehrerSport
