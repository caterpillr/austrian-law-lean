import AustrianLawLean.NOeGBezG.Option

/-!
# Fragen: Bezüge und Pension niederösterreichischer Bürgermeister aus der Zeit vor 1998

Beispielfragen an die Module `NOeGBezG.Amtsbezug`, `NOeGBezG.Pension` und `NOeGBezG.Option` (NÖ Gemeinde-Bezügegesetz,
Gesetzesnummer 20000131). Beträge in Cent, Zeiten in Monaten, Alter in Lebensmonaten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeGBezG

open AustrianLawLean.NOeGBezG.Amtsbezug AustrianLawLean.NOeGBezG.Pension AustrianLawLean.NOeGBezG.Option
  AustrianLawLean.Grundlagen Grundlagen.Wertung

/-- **Frage:** Ihre Gemeinde in Niederösterreich hat 1.200 Einwohner. Darf der Gemeinderat den Amtsbezug des Bürgermeisters mit
    40 Prozent des dafür maßgeblichen Beamtengehalts festsetzen, oder mit 55 Prozent, wenn es um einen Altfall nach dem alten Gesetz geht?
    **Antwort:** Ja für 40 Prozent, nein für 55 Prozent: Bei 1.001 bis 2.500 Einwohnern reicht die Spanne von 35 bis 50 Prozent (§ 4 Abs 2
    NÖ Gemeinde-Bezügegesetz). Für Bürgermeister, die erstmals nach dem 30. Juni 1998 betraut wurden, gilt dagegen das NÖ Landes- und
    Gemeindebezügegesetz 1997 (§ 25 Abs 1). -/
theorem frage_noe_gbezg_festsetzung :
    festsetzbar 1200 40 = .ja ∧ festsetzbar 1200 55 = .nein := by
  decide

/-- **Frage:** Sie waren bis zum 30. Juni 1998 zehn Jahre Bürgermeister einer Gemeinde in Niederösterreich und sind im Jänner
    2008 mit 61 Jahren und 6 Monaten aus dem Amt geschieden. Steht Ihnen die Bürgermeisterpension nach dem alten Gesetz zu?
    **Antwort:** Ja, sie beginnt mit dem folgenden Monatsersten (§§ 12 Abs 1, 22 Abs 1 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_pension :
    stellung false true 120 none = some .altfall ∧
      beginn .altfall 120 236 ⟨2008, 1, 31⟩ 738 = some (.besteht .monatNachAusscheiden) := by
  decide

/-- **Frage:** Sie waren am 30. Juni 1998 erst fünf Jahre Bürgermeister in Niederösterreich und haben bis Ende 1998 schriftlich
    erklärt, dass für Sie weiter das alte Gesetz gelten soll. Bleiben Sie darin, und kommt es auf die Jahre nach 1998 bei der
    Höhe der Pension an?
    **Antwort:** Ja, Sie bleiben darin und brauchen insgesamt zehn Amtsjahre. Für die Höhe zählen nur die Monate bis Juni 1998:
    Aus genau 60 Monaten ergeben sich 24,96 Prozent des letzten Amtsbezugs (§§ 23, 24 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_option :
    stellung false true 60 (some ⟨1998, 12, 1⟩) = some .optiert ∧
      beginn .optiert 60 113 ⟨2008, 1, 31⟩ 738 = some .keiner ∧ optionsTausendstelProzent 60 = 24960 := by
  decide

/-- **Frage:** Sie waren am 30. Juni 1998 Bürgermeister in Niederösterreich, noch keine neuneinhalb Jahre, und haben nichts erklärt.
    Gilt für die Zeit danach noch das alte NÖ Gemeinde-Bezügegesetz?
    **Antwort:** Nein. An seine Stelle tritt das NÖ Landes- und Gemeindebezügegesetz 1997, ebenso für alle, die erst nach dem
    30. Juni 1998 erstmals Bürgermeister wurden (§§ 21, 25 Abs 1 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_neues_recht :
    stellung false true 60 none = some .gesetz1997 ∧ stellung true false 0 none = some .gesetz1997 := by
  decide

/-- **Frage:** Sie sind nach fünf Amtsjahren als Bürgermeister in Niederösterreich vor dem 1. Juli 1998 und nach dem 30. Juni
    1974 ausgeschieden und hatten keinen Pensionsanspruch. Steht Ihnen eine Abfindung zu?
    **Antwort:** Ja, das Vierfache des monatlichen Amtsbezugs, dazu ein Anteil der Sonderzahlungen; ein Rest ab sechs Monaten
    zählt als ganzes Jahr. Der Anspruch entfällt, wenn die Wählbarkeit wegen einer gerichtlichen Verurteilung verloren geht oder ginge
    (§ 15 Abs 2). Das folgt dem heutigen Wortlaut (§§ 11 Abs 1, 19 NÖ Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_abfindung :
    abfindung ⟨1997, 3, 31⟩ 60 = some 4 ∧ abfindung ⟨1997, 3, 31⟩ 54 = some 4 ∧ abfindung ⟨1997, 3, 31⟩ 53 = none := by
  decide

/-- **Frage:** Ein Bürgermeister aus Niederösterreich mit Pensionsanspruch ist im Jahr 1990 gestorben. Bekommt die Witwe oder
    der Witwer eine Hinterbliebenenpension nach dem NÖ Gemeinde-Bezügegesetz?
    **Antwort:** Nein. Wer vor dem 9. März 1991 gestorben ist, hinterlässt keine Hinterbliebenenpension (§ 20 Abs 5 NÖ
    Gemeinde-Bezügegesetz). -/
theorem frage_noe_gbezg_hinterbliebene :
    hinterbliebeneNachTod ⟨1985, 5, 1⟩ ⟨1990, 5, 1⟩ .altfall true = .nein := by
  decide

end AustrianLawLean.Fragen.NOeGBezG
