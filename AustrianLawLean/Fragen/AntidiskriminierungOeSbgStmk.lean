import AustrianLawLean.OoeGlBG.Fristen
import AustrianLawLean.OoeGlBG.Entgelttransparenz
import AustrianLawLean.SbgGlBG.Entschaedigung
import AustrianLawLean.SbgGlBG.Fristen
import AustrianLawLean.StmkLGlBG.Entschaedigung
import AustrianLawLean.StmkLGlBG.Fristen

/-!
# Fragen: Gleichbehandlung im Landesdienst in Oberösterreich, Salzburg und der Steiermark

Beispielfragen an `OoeGlBG.Fristen`, `OoeGlBG.Entgelttransparenz`, `SbgGlBG.Entschaedigung`,
`SbgGlBG.Fristen`, `StmkLGlBG.Entschaedigung` und `StmkLGlBG.Fristen`. Die Antworten gelten in den Fassungen vom 31. Dezember 2026 und
unter den genannten Annahmen (Zählweise, Hemmung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntidiskriminierungOeSbgStmk

open AustrianLawLean.Grundlagen

/-- **Frage:** Sie arbeiten bei einer Gemeinde in Oberösterreich. Sie haben am 2. März 2027 schriftlich erfahren, dass Ihre Bewerbung um
einen Posten wegen Ihres Alters abgelehnt wurde. Können Sie Ihre Ansprüche rechnerisch bis zum
2. Juni 2027 beim Dienstgeber geltend machen?
    **Antwort:** Ja. Die Frist beträgt drei Monate ab dem Tag nach der schriftlichen Kenntnis (§ 19 Abs 1 Oö. GlBG 2021). Danach
    müssen Sie klagen: binnen weiterer drei Monate, wenn der Dienstgeber binnen drei Monaten nicht antwortet oder ablehnt. -/
theorem frage_ooe_antrag_dienstgeber :
    AustrianLawLean.OoeGlBG.Fristen.endeVon .dienstgeberDreiMonate ⟨2027, 3, 2⟩ = ⟨2027, 6, 2⟩ := by
  decide +kernel

/-- **Frage:** Sie führen eine Gemeinde in Oberösterreich mit 180 Bediensteten. Müssen Sie den ersten Entgeltbericht bis zum
7. Juni 2027 erstellen und danach nur alle drei Jahre?
    **Antwort:** Ja. Die Pflicht trifft Dienstgeberinnen und Dienstgeber mit 150 bis 249
    Bediensteten (§ 8c Abs 4 Oö. GlBG 2021); bei 250 und mehr ist der Bericht jährlich fällig. -/
theorem frage_ooe_entgeltbericht :
    AustrianLawLean.OoeGlBG.Entgelttransparenz.berichtFuer 180 =
      some (⟨2027, 6, 7⟩, .alleDreiJahre) := by
  decide +kernel

/-- **Frage:** Sie bewerben sich bei einem Salzburger Landesdienstgeber um eine Stelle, die Sie bei diskriminierungsfreier Auswahl bekommen
hätten. Ihr Monatsbezug wäre 3 000 Euro. Beträgt Ihr Ersatzanspruch mindestens 9 000 Euro?
    **Antwort:** Ja, mindestens drei Monatsbezüge. Dieser Betrag umfasst den Vermögensschaden und die Entschädigung zusammen
    (§ 12 Abs 1 Sbg. GlBG). -/
theorem frage_sbg_bewerbung_mindestens :
    AustrianLawLean.SbgGlBG.Entschaedigung.bewerbungsersatz .haetteStelleErhalten 300000 =
      .mindestens 900000 := rfl

/-- **Frage:** Sie möchten in Salzburg wegen einer Diskriminierung beim beruflichen Aufstieg die Gleichbehandlungskommission anrufen. Sie
haben am 1. Februar 2027 davon erfahren. Können Sie den Antrag rechnerisch bis zum 1. August 2027 stellen?
    **Antwort:** Ja, sechs Monate ab Kenntnis (§ 36 Abs 4 Z 1 lit a Sbg. GlBG). Der 1. August 2027 ist ein Sonntag; ob auch noch der
    Montag genügt, ist offen. Bei Belästigung wären es drei Jahre. -/
theorem frage_sbg_kommission_antrag :
    AustrianLawLean.SbgGlBG.Fristen.gutachtenAntragFrist .diskriminierung ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ ∧
    AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ⟨2027, 8, 1⟩ ⟨2027, 8, 2⟩ = .offen := by
  decide +kernel

/-- **Frage:** Sie wurden in der Steiermark bei einer Bewerbung diskriminiert. Die Stelle hätten Sie ohne Diskriminierung bekommen, Ihr
Monatsbezug wäre 2 800 Euro. Beträgt Ihr Ersatzanspruch mindestens 16 800 Euro?
    **Antwort:** Ja, mindestens sechs Monatsbezüge; der Betrag umfasst Vermögensschaden und Entschädigung zusammen (§ 17 StLGBG 2023). -/
theorem frage_stmk_bewerbung_mindestens :
    AustrianLawLean.StmkLGlBG.Entschaedigung.ersatzHaetteStelle 280000 = .mindestens 1680000 := rfl

/-- **Frage:** Die Ablehnung Ihrer Bewerbung beim Land Steiermark wurde Ihnen am 15. Jänner 2027 zugestellt, die Klagefrist liefe bis zum
15. Juli 2027. Am 1. März 2027 stellen Sie einen Antrag an die Gleichbehandlungskommission, und am 1. Juli 2027 teilt der Dienstgeber mit,
ob die Vorschläge des Gutachtens verwirklicht wurden. Können Sie noch am 15. November 2027 klagen?
    **Antwort:** Ja. Der Antrag hemmt die Frist, die Hemmung endet mit der Mitteilung, und der Rest läuft weiter (§ 27 Abs 9 StLGBG 2023).
    Wie der Rest läuft, sagt das Gesetz nicht; hier ist angenommen, dass er ab dem Tag des Antrags zählt. Dann endet die Frist am
    14. November 2027, einem Sonntag, und der Montag genügt. -/
theorem frage_stmk_hemmung_ende :
    AustrianLawLean.StmkLGlBG.Fristen.endeNachHemmung ⟨2027, 1, 16⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ ⟨2027, 7, 15⟩ = some ⟨2027, 11, 14⟩ ∧
    AustrianLawLean.StmkLGlBG.Fristen.rechtzeitigMitHemmung ⟨2027, 11, 14⟩ ⟨2027, 11, 15⟩ .nein = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.AntidiskriminierungOeSbgStmk
