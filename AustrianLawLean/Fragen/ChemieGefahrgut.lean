import AustrianLawLean.SprengmG.Besitz
import AustrianLawLean.FGasG.Strafen

/-!
# Fragen: Sprengmittel und fluorierte Treibhausgase

Beispielfragen an die Module `SprengmG.Besitz` (Sprengmittelgesetz 2010, Sprengmittel-Teil) und `FGasG.Strafen`
(Fluorierte Treibhausgase-Gesetz 2009). Die Antworten gelten für Österreich; die Tatfragen sind als Annahme gesetzt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ChemieGefahrgut

open AustrianLawLean.SprengmG.Besitz AustrianLawLean.FGasG.Strafen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie besitzen in Österreich Sprengmittel und haben dafür keinen Sprengmittelschein. Werden Sie bestraft?
    **Antwort:** Ja. Wer ohne erforderliche Bewilligung Sprengmittel besitzt, wird vom ordentlichen Gericht mit Freiheitsstrafe bis zu einem
    Jahr oder Geldstrafe bis zu 360 Tagessätzen bestraft (§ 43 Abs 1 Z 2 Sprengmittelgesetz 2010; schon Fahrlässigkeit genügt). -/
theorem frage_besitz_ohne_schein :
    gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .strafbar := by
  decide

/-- **Frage:** Sie haben in Österreich einen gültigen Sprengmittelschein und geben Sprengmittel an eine Person weiter, die dazu befugt ist. Werden Sie bestraft?
    **Antwort:** Nein, nach § 43 nicht. Die Weitergabe an eine befugte Person erfüllt den Tatbestand des § 43 Abs 1 Z 3 nicht. -/
theorem frage_weitergabe_befugt :
    gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ = .keinTatbestand := by
  decide

/-- **Frage:** Sie haben in Österreich Sprengmittel ohne Schein besessen und übergeben sie freiwillig der Behörde, bevor diese von Ihrer Tat erfährt. Werden Sie nach § 43 gerichtlich bestraft?
    **Antwort:** Nein. Nach § 43 Abs 2 ist nicht zu bestrafen, wer die Sprengmittel freiwillig übergibt, bevor die Strafverfolgungsbehörde
    von seinem Verschulden erfahren hat. -/
theorem frage_freiwillige_uebergabe :
    gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .ja⟩ = .straflosFreiwillig := by
  decide

/-- **Frage:** Sie sind in Österreich über 21 Jahre alt, verlässlich, haben die Fachkenntnisse, ein berechtigtes Interesse und eine sichere Lagerung. Bekommen Sie einen Sprengmittelschein?
    **Antwort:** Ja. Sind alle vier Voraussetzungen des § 24 Abs 2 erfüllt, ist der Schein auszustellen. Die Höchstmenge und die Auflagen
    nach § 24 Abs 3 sind hier nicht geprüft. -/
theorem frage_schein_voraussetzungen :
    anspruchSprengmittelschein ⟨.verlaesslich, .ja, .ja, .ja, .ja⟩ = .ja := by
  decide

/-- **Frage:** Darf in Österreich die Gültigkeit Ihres Sprengmittelscheins für den Erwerb bis zum 2. Jänner 2032 reichen, wenn sie am 1. Jänner 2027 beginnt?
    **Antwort:** Nein. Die Gültigkeit für den Erwerb ist auf höchstens fünf Jahre zu befristen (§ 24 Abs 3). Bis zum 1. Jänner 2032 ist die
    Frist eingehalten, bis zum 2. Jänner 2032 nicht (Lesart: Jahrestag). -/
theorem frage_befristung_fuenf_jahre :
    befristungEingehalten ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = true ∧ befristungEingehalten ⟨2027, 1, 1⟩ ⟨2032, 1, 2⟩ = false := by
  decide

/-- **Frage:** Sie haben in Österreich gegen eine Pflicht des Sprengmittelgesetzes verstoßen, die nicht in § 44 Abs 1 genannt ist, und die Tat ist kein Gerichtsdelikt. Kann eine Verwaltungsstrafe verhängt werden?
    **Ja**, eine Geldstrafe bis zu 3 600 Euro (§ 44 Abs 1a Sprengmittelgesetz 2010). Eine Untergrenze gibt es nicht. -/
theorem frage_sprengmittel_verwaltungsstrafe :
    verwaltung ⟨⟨2026, 3, 1⟩, .nein, .ja, .keinTatbestand⟩ = .verwaltung1a := by
  decide

/-- **Frage:** Sie haben am 1. März 2013 Sprengmittel ohne Schein besessen. Gilt dieselbe Strafe wie heute?
    **Antwort:** Das ist offen. Für § 43 gilt vor dem 1. Jänner 2014 eine frühere Fassung, und für § 44 vor dem 1. Jänner 2017 ebenso. Die
    früheren Fassungen sind nicht geprüft. -/
theorem frage_tat_2015 :
    gerichtlich ⟨⟨2013, 3, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nichtModelliert := by
  decide

/-- **Frage:** Sie wollen in Österreich Erzeugnisse mit fluorierten Treibhausgasen anbieten, können aber nicht nachweisen, dass sie vor dem Verbotsdatum erstmals in Verkehr gebracht wurden. Dürfen Sie sie anbieten?
    **Antwort:** Nein, wenn das Erzeugnis im Anhang III der Verordnung (EU) Nr. 517/2014 steht. Dann ist das Anbieten und der Verkauf nach § 6b
    Fluorierte Treibhausgase-Gesetz 2009 verboten. Ob ein Erzeugnis im Anhang steht, ist im Einzelfall festzustellen. -/
theorem frage_verkaufsverbot_ohne_nachweis :
    verkaufsverbot ⟨⟨2026, 3, 1⟩, .ja, .nein⟩ = .verboten := by
  decide

/-- **Frage:** Kann für eine im Jahr 2026 in Österreich unterlassene Dichtheitsprüfung eine Geldstrafe von mindestens 360 Euro verhängt werden?
    **Antwort:** Ja, mindestens 360 Euro bis höchstens 19 000 Euro (§ 7 Abs 1 Fluorierte Treibhausgase-Gesetz 2009). Im Wiederholungsfall bis
    38 000 Euro. -/
theorem frage_treibhausgas_strafe :
    strafrahmen ⟨⟨2026, 3, 1⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 36000, 1900000⟩ := by
  decide

/-- **Frage:** Sie haben 2026 in Österreich gegen eine Durchführungsverordnung verstoßen, und der Verstoß fällt nicht unter Abs 1. Gibt es eine Mindeststrafe?
    **Antwort:** Nein. Ein solcher Verstoß nach § 7 Abs 2 wird mit Geldstrafe bis zu 9 000 Euro bestraft, ohne Untergrenze. -/
theorem frage_treibhausgas_keine_mindeststrafe :
    strafrahmen ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein⟩ = .strafbar ⟨none, 900000⟩ := by
  decide

end AustrianLawLean.Fragen.ChemieGefahrgut
