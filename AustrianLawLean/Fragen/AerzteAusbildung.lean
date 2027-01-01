import AustrianLawLean.AerzteG.Berufsausuebung
import AustrianLawLean.AerzteG.Anerkennung
import AustrianLawLean.AerzteG.Facharztausbildung
import AustrianLawLean.AerzteG.Ausbildungsqualitaet
import AustrianLawLean.AerzteG.Anrechnung

/-!
# Fragen: Ärztliche Ausbildung und Berufsausübung

Beispielfragen an die Module `AerzteG/Berufsausuebung`, `AerzteG/Facharztausbildung`, `AerzteG/Anerkennung`,
`AerzteG/Ausbildungsqualitaet` und `AerzteG/Anrechnung` (Ärztegesetz 1998, §§ 1 bis 15). Wo der Text schweigt, ist die
Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AerzteAusbildung

open AustrianLawLean.AerzteG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Behandlung und Aufsicht -/

/-- **Frage:** Sie sind in Österreich Turnusärztin und sollen ohne Aufsicht gleichzeitig für zwei Abteilungen zuständig sein. Dürfen Sie das?
    **Antwort:** Nein. Ohne Aufsicht dürfen Turnusärztinnen auch vorübergehend nicht für mehr als eine Abteilung gleichzeitig tätig sein (§ 3 Abs 3 Ärztegesetz 1998). Eine Ausnahme gibt es für Notarzteinsätze unter eigenen Voraussetzungen. -/
theorem frage_turnus_zwei_abteilungen :
    Berufsausuebung.turnusTaetigkeit .ausbildungsstaette false
      { Berufsausuebung.ohneAufsichtErfuellt with nurEineEinheit := false } false false = .nein := by
  decide

/-- **Frage:** Eine Bekannte ohne ärztliche Berechtigung will Sie gegen Bezahlung ärztlich behandeln. Darf sie das in Österreich?
    **Antwort:** Nein. Wer nicht zu den Ärztinnen und Ärzten des § 1 Z 1 gehört, darf den ärztlichen Beruf nicht ausüben (§ 3 Abs 4 Ärztegesetz 1998). Für Erste Hilfe im Notfall und für andere Gesundheitsberufe gelten eigene Regeln. -/
theorem frage_aerzt_ohne_berechtigung :
    Berufsausuebung.ausuebungVerboten .keine false false = .ja := by
  decide

/-! ## Ausbildung zum Facharzt -/

/-- **Frage:** Sie beginnen im Juli 2026 in Österreich die Basisausbildung und wollen Facharzt für Allgemeinmedizin und Familienmedizin werden. Reichen danach 6 Monate Schwerpunktausbildung?
    **Antwort:** Ja. Für einen Beginn zwischen 1. Juni 2026 und 31. Mai 2027 genügen 6 Monate Schwerpunktausbildung nach 33 Monaten Grundausbildung (§§ 7 Abs 1, 257 Ärztegesetz 1998). Dazu kommen die Basisausbildung und die fachärztliche Prüfung. § 7 Abs 1 nennt daneben eine Gesamtdauer von 51 Monaten, die so nicht erreicht wird; die Antwort geht davon aus, dass die Übergangsregel des § 257 auch insoweit vorgeht. Fragen Sie vor dem Abschluss die Ärztekammer. -/
theorem frage_schwerpunkt_2026 :
    Facharztausbildung.ausbildungAllgemeinmedizin ⟨2026, 7, 1⟩ false true Facharztausbildung.grundMinimum 6 true = .ja := by
  decide

/-- **Frage:** Sie haben in Österreich in Ihrem Sonderfach je 27 Monate Grund- und Schwerpunktausbildung gemacht. Ist die Ausbildung damit fertig?
    **Antwort:** Nein. Insgesamt sind nach der Basisausbildung mindestens 63 Monate vorgeschrieben, wenn die Verordnung nichts anderes bestimmt (§ 8 Abs 1 Ärztegesetz 1998). -/
theorem frage_sonderfach_54_monate :
    Facharztausbildung.ausbildungSonderfach false false false true 27 27 none true = .nein := by
  decide

/-! ## Teilzeit, Anerkennung, Anrechnung -/

/-- **Frage:** Sie wollen in der ärztlichen Ausbildung in Österreich nur 10 Stunden pro Woche arbeiten. Geht das?
    **Antwort:** Nein. Die vereinbarte Teilzeit muss mindestens zwölf Stunden pro Woche betragen (§ 11 Abs 9 Ärztegesetz 1998). Mit Teilzeit verlängert sich die Ausbildung entsprechend. In einer Lehrpraxis darf die Wochendienstzeit höchstens auf die Hälfte sinken (§ 12 Abs 7). -/
theorem frage_teilzeit_zehn_stunden :
    Ausbildungsqualitaet.teilzeitVereinbarungZulaessig true 10 .ja = .nein := by
  decide

/-- **Frage:** Sie wollen in Österreich Ärztin werden, haben ein Drittlanddiplom, dürfen in Deutschland selbständig als Ärztin arbeiten und haben dort zwei Jahre tatsächlich gearbeitet. Wird das Diplom nach dieser Regel anerkannt?
    **Antwort:** Nein, nicht nach dieser Regel: Sie verlangt drei Jahre rechtmäßige Berufsausübung in diesem Staat und eine Bescheinigung darüber (§ 5a Abs 6 Ärztegesetz 1998). Andere Wege wie die Anrechnung von Zeiten bleiben davon unberührt. -/
theorem frage_aerzt_drittland_zwei_jahre :
    Anerkennung.drittlanddiplomNachAbs6 true 2 = false := by
  decide

/-- **Frage:** Sie haben in Österreich Zivildienst geleistet und beantragen die Anrechnung auf Ihre Facharztausbildung. Wird er angerechnet?
    **Antwort:** Das ist offen. Angerechnet wird er nur, wenn er gleichwertig ist (§ 14 Abs 1 Ärztegesetz 1998). Ob das zutrifft, beurteilt die Ärztekammer. -/
theorem frage_zivildienst_anrechnung :
    Anrechnung.anzurechnen .zivildienst true false false .offen = .offen := by
  decide

end AustrianLawLean.Fragen.AerzteAusbildung
