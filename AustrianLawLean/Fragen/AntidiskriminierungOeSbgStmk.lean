import AustrianLawLean.OoeGlBG.Fristen
import AustrianLawLean.OoeGlBG.Entgelttransparenz
import AustrianLawLean.OoeAntidiskrVerfV.Bestellung
import AustrianLawLean.SbgGlBG.Entschaedigung
import AustrianLawLean.SbgGlBG.Fristen
import AustrianLawLean.StmkLGlBG.Entschaedigung
import AustrianLawLean.StmkLGlBG.Fristen

/-!
# Fragen: Gleichbehandlung im Landesdienst in Oberösterreich, Salzburg und der Steiermark

Beispielfragen an `OoeGlBG.Fristen`, `OoeGlBG.Entgelttransparenz`, `OoeAntidiskrVerfV.Bestellung`, `SbgGlBG.Entschaedigung`,
`SbgGlBG.Fristen`, `StmkLGlBG.Entschaedigung` und `StmkLGlBG.Fristen`. Die Antworten gelten in den Fassungen vom 31. Dezember 2026 und
unter den genannten Annahmen (Zählweise, Hemmung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntidiskriminierungOeSbgStmk

open AustrianLawLean.Grundlagen

/-- **Frage:** Sie arbeiten bei einer Gemeinde in Oberösterreich. Sie haben am 2. März 2027 schriftlich erfahren, dass Ihre Bewerbung um
einen Posten wegen Ihres Alters abgelehnt wurde. Bis wann müssen Sie den Anspruch beim Dienstgeber schriftlich geltend machen?
    **Antwort:** Bis zum 2. Juni 2027. Die Frist beträgt drei Monate ab dem Tag nach der schriftlichen Kenntnis (§ 19 Abs 1 Oö. GlBG 2021). -/
theorem frage_ooe_antrag_dienstgeber :
    AustrianLawLean.OoeGlBG.Fristen.endeVon .dienstgeberDreiMonate ⟨2027, 3, 2⟩ = ⟨2027, 6, 2⟩ := by
  decide +kernel

/-- **Frage:** Ihr Arbeitgeber ist das Land Oberösterreich, bei dem 180 Bedienstete arbeiten. Müssen Sie den ersten Entgeltbericht bis zum
7. Juni 2027 erstellen, und wie oft danach?
    **Antwort:** Ja, bis zum 7. Juni 2027, danach alle drei Jahre. Die Pflicht trifft Dienstgeberinnen und Dienstgeber mit 150 bis 249
    Bediensteten (§ 8c Abs 4 Oö. GlBG 2021); bei 250 und mehr ist der Bericht jährlich fällig. -/
theorem frage_ooe_entgeltbericht :
    AustrianLawLean.OoeGlBG.Entgelttransparenz.berichtFuer 180 =
      some (⟨2027, 6, 7⟩, .alleDreiJahre) := by
  decide +kernel

/-- **Frage:** Die Leitung der Oberösterreichischen Antidiskriminierungsstelle scheidet am 15. Juni 2033 vorzeitig aus. Bis wann muss die
Stelle die Funktion ausschreiben?
    **Antwort:** Die Ausschreibung hat spätestens am 13. Juli 2033 zu erfolgen, also innerhalb von vier Wochen (§ 1 Abs 1 Satz 3 der
    Verordnung). Das Gesetz knüpft an eine verspätete Ausschreibung keine Folge; die Frist ist eine Ordnungsvorschrift. -/
theorem frage_ooe_ausschreibung_ende :
    AustrianLawLean.OoeAntidiskrVerfV.ausschreibungEnde ⟨2033, 6, 15⟩ = ⟨2033, 7, 13⟩ := by
  decide +kernel

/-- **Frage:** Sie bewerben sich bei einem Salzburger Landesdienstgeber um eine Stelle, die Sie bei diskriminierungsfreier Auswahl bekommen
hätten. Ihr Monatsbezug wäre 3 000 Euro. Wie viel Schadenersatz steht Ihnen mindestens zu?
    **Antwort:** Mindestens 9 000 Euro, also drei Monatsbezüge (§ 12 Abs 1 Z 1 Sbg. GlBG). Dazu kommt der Ersatz des Vermögensschadens,
    der hier nicht gerechnet ist. -/
theorem frage_sbg_bewerbung_mindestens :
    AustrianLawLean.SbgGlBG.Entschaedigung.bewerbungsersatz .haetteStelleErhalten 300000 =
      .mindestens 900000 := rfl

/-- **Frage:** Ihnen wurde am 1. Jänner 2020 in Salzburg mitgeteilt, dass Sie nicht beruflich aufsteigen. Bis wann können Sie gerichtlich
klagen?
    **Antwort:** Bis zum 16. November 2020. Die Frist beträgt neun Monate (§ 20 Abs 1 Z 1 Sbg. GlBG); weil sie am 16. März 2020 noch lief,
    hemmt die COVID-19-Regel des § 55 Abs 1 Z 2 sie um die 46 Tage bis zum 30. April 2020. Ob dieser Zeitraum rückwirkend für Ereignisse
    vor dem Inkrafttreten am 4. April 2020 gilt, folgt nach dem Wortlaut der Vorschrift; es ist eine Lesart. -/
theorem frage_sbg_covid_frist :
    AustrianLawLean.SbgGlBG.Fristen.fristEndeCovid ⟨2020, 1, 1⟩ AustrianLawLean.SbgGlBG.Fristen.neunMonate = ⟨2020, 11, 16⟩ := by
  decide +kernel

/-- **Frage:** Sie möchten in Salzburg wegen einer Diskriminierung beim beruflichen Aufstieg die Gleichbehandlungskommission anrufen. Sie
haben am 1. Februar 2027 davon erfahren. Bis wann können Sie den Antrag stellen?
    **Antwort:** Bis zum 1. August 2027. Bei Diskriminierung gilt eine Frist von sechs Monaten ab Kenntnis (§ 36 Abs 4 Z 1 lit a
    Sbg. GlBG). Bei Belästigung wären es drei Jahre. -/
theorem frage_sbg_kommission_antrag :
    AustrianLawLean.SbgGlBG.Fristen.gutachtenAntragFrist .diskriminierung ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ := by
  decide +kernel

/-- **Frage:** Sie wurden in der Steiermark bei einer Bewerbung diskriminiert. Die Stelle hätten Sie ohne Diskriminierung bekommen, Ihr
Monatsbezug wäre 2 800 Euro. Wie viel Ersatz steht Ihnen mindestens zu?
    **Antwort:** Mindestens 16 800 Euro, also sechs Monatsbezüge (§ 17 Abs 2 Z 1 StLGBG 2023). -/
theorem frage_stmk_bewerbung_mindestens :
    AustrianLawLean.StmkLGlBG.Entschaedigung.ersatzHaetteStelle 280000 = .mindestens 1680000 := rfl

/-- **Frage:** Sie stellen am 1. März 2027 einen Antrag an die Gleichbehandlungskommission in der Steiermark. Ihre Bewerbung wurde Ihnen am
15. Jänner 2027 zugestellt, die Klagefrist wäre am 15. Juli 2027 abgelaufen. Die Kommission übermittelt am 1. Juni 2027 ihr Gutachten, und die
Dienstgeberin teilt am 1. Juli 2027 mit, ob die Vorschläge verwirklicht wurden. Bis wann können Sie jetzt klagen?
    **Antwort:** Bis zum 14. November 2027. Der Antrag hemmt die Frist (§ 27 Abs 9 StLGBG 2023); die Hemmung endet mit der Mitteilung der
    Dienstgeberin nach § 40 Abs 10, und der Rest der Frist läuft ab dann weiter. Das Gesetz sagt nicht ausdrücklich, wie der Rest läuft. -/
theorem frage_stmk_hemmung_ende :
    AustrianLawLean.StmkLGlBG.Fristen.endeNachHemmung ⟨2027, 1, 16⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ ⟨2027, 7, 15⟩ = some ⟨2027, 11, 14⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.AntidiskriminierungOeSbgStmk
