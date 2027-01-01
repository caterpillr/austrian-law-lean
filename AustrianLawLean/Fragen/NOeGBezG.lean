import AustrianLawLean.NOeGBezG.Option
import AustrianLawLean.NOeGBezG.Verjaehrung

/-!
# Fragen: Bezüge und Pension niederösterreichischer Bürgermeister aus der Zeit vor 1998

Beispielfragen an die Module `NOeGBezG.Pension`, `NOeGBezG.Option` und `NOeGBezG.Verjaehrung` (NÖ Gemeinde-Bezügegesetz,
Gesetzesnummer 20000131). Beträge in Cent, Zeiten in Monaten, Alter in Lebensmonaten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeGBezG

open AustrianLawLean.NOeGBezG.Pension AustrianLawLean.NOeGBezG.Option AustrianLawLean.NOeGBezG.Verjaehrung
  AustrianLawLean.Grundlagen Grundlagen.Wertung

/-- **Frage:** Sie waren bis zum 30. Juni 1998 zehn Jahre Bürgermeister einer niederösterreichischen Gemeinde ohne eigenes Statut
    und sind im Jänner 2008 mit 61 Jahren und 6 Monaten aus dem Amt geschieden. Steht Ihnen die Bürgermeisterpension nach dem
    alten Gesetz zu?
    **Antwort:** Ja, sie beginnt mit dem folgenden Monatsersten. Machen Sie Ihre Ansprüche bei der Gemeinde rechtzeitig geltend,
    sie verjähren nach drei Jahren (§§ 12 Abs 1, 16 Abs 1, 22 Abs 1 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_pension :
    stellung false true 120 none = some .altfall ∧
      beginn .altfall 120 236 ⟨2008, 1, 31⟩ 738 = some (.besteht .monatNachAusscheiden) ∧
      verjaehrt ⟨2023, 1, 2⟩ ⟨2027, 1, 4⟩ .nein = .ja := by
  decide +kernel

/-- **Frage:** Sie beziehen in Niederösterreich seit 2008 die Bürgermeisterpension nach dem alten Gesetz (Gemeinde ohne eigenes
    Statut) und haben nichts gehemmt oder unterbrochen. Können Sie im Jänner 2027 eine fehlende Monatsrate von Dezember 2022
    oder von Dezember 2026 nachfordern?
    **Antwort:** Die Rate von 2022 nicht, sie ist verjährt. Bei der Rate von 2026 ist offen, ob die Dreijahresfrist für jede
    Rate läuft oder für den ganzen Anspruch seit 2008. Machen Sie fehlende Zahlungen sofort bei der Gemeinde geltend (§ 16
    Abs 1 NÖ Gemeinde-Bezügegesetz, § 11 NÖ Gemeindebeamtengehaltsordnung 1976). -/
theorem frage_noe_gbezg_rueckstand :
    rueckstandVerjaehrt ⟨2008, 2, 1⟩ ⟨2022, 12, 1⟩ ⟨2027, 1, 4⟩ .nein = .ja ∧
      rueckstandVerjaehrt ⟨2008, 2, 1⟩ ⟨2026, 12, 1⟩ ⟨2027, 1, 4⟩ .nein = .offen := by
  decide +kernel

/-- **Frage:** Sie waren am 30. Juni 1998 erst fünf Jahre Bürgermeister einer niederösterreichischen Gemeinde ohne eigenes Statut und haben bis Ende 1998 schriftlich
    erklärt, dass für Sie weiter das alte Gesetz gelten soll. Bleiben Sie darin, und kommt es auf die Jahre nach 1998 bei der
    Höhe der Pension an?
    **Antwort:** Ja, Sie bleiben darin und brauchen insgesamt zehn Amtsjahre. Für die Höhe zählen nur die Monate bis Juni 1998:
    Aus genau 60 Monaten ergeben sich 24,96 Prozent des letzten Amtsbezugs (§§ 23, 24 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_option :
    stellung false true 60 (some ⟨1998, 12, 1⟩) = some .optiert ∧
      beginn .optiert 60 113 ⟨2008, 1, 31⟩ 738 = some .keiner ∧ optionsTausendstelProzent 60 = 24960 := by
  decide

/-- **Frage:** Sie waren am 30. Juni 1998 Bürgermeister einer niederösterreichischen Gemeinde ohne eigenes Statut, noch keine neuneinhalb Jahre, und haben nichts erklärt.
    Gilt für die Zeit danach noch das alte NÖ Gemeinde-Bezügegesetz?
    **Antwort:** Nein. An seine Stelle tritt das NÖ Landes- und Gemeindebezügegesetz 1997, ebenso für alle, die erst nach dem
    30. Juni 1998 erstmals Bürgermeister wurden (§§ 21, 25 Abs 1 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_neues_recht :
    stellung false true 60 none = some .gesetz1997 ∧ stellung true false 0 none = some .gesetz1997 := by
  decide

/-- **Frage:** Der Bürgermeister einer niederösterreichischen Gemeinde ohne eigenes Statut, mit Pensionsanspruch, ist im Jahr
    1990 gestorben. Bekommt die Witwe oder der Witwer eine Hinterbliebenenpension nach dem NÖ Gemeinde-Bezügegesetz?
    **Antwort:** Nein. Wer vor dem 9. März 1991 gestorben ist, hinterlässt keine Hinterbliebenenpension (§ 20 Abs 5 NÖ
    Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_hinterbliebene (person weitere : Wertung) :
    hinterbliebeneNachTod ⟨1985, 5, 1⟩ ⟨1990, 5, 1⟩ .altfall true person weitere = .nein := by
  cases person <;> cases weitere <;> decide

end AustrianLawLean.Fragen.NOeGBezG
