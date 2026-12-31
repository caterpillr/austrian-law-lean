import AustrianLawLean.OoGemUnfallVO.Abfindung
import AustrianLawLean.OoGemUnfallVO.Voraussetzungen

/-!
# Fragen: Abfindung von Versehrtenrenten in Oberösterreich (Gemeinden)

Beispielfragen an die Module `OoGemUnfallVO.Abfindung` (Verordnung, Gesetzesnummer 10000096) und
`OoGemUnfallVO.Voraussetzungen` (§ 29 Gemeinde-Unfallfürsorgegesetz, Gesetzesnummer 10000089). Beträge in Cent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoGemUnfallVO

open AustrianLawLean.OoGemUnfallVO AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind als Gemeindebedienstete oder Gemeindebediensteter in Oberösterreich nach einem Dienstunfall
    mit einer Versehrtenrente von höchstens 25 Prozent der Vollrente und wollen sie 2026 abfinden lassen. Gilt dafür
    noch die Tabelle der oberösterreichischen Abfindungsverordnung?
    **Antwort:** Nein. Seit 1. Oktober 2009 ist sinngemäß die Bundesverordnung BGBl. II Nr. 245/1999 anzuwenden
    (§ 29 Abs 3 Oö. Gemeinde-Unfallfürsorgegesetz). -/
theorem frage_tabelle_heute :
    massstab ⟨2026, 6, 1⟩ 2000 = some .bgbl245aus1999 ∧
      abfindungCent 100000 ⟨1990, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 6, 1⟩ = none := by
  decide

/-- **Frage:** Sie waren 33 Jahre alt, Ihr Dienstunfall bei einer Gemeinde in Oberösterreich lag drei Jahre zurück,
    Ihre Versehrtenrente betrug ohne Zuschüsse und Wohnungsbeihilfe 1.000 Euro im Monat, und Sie haben der Abfindung im Juni 2008 zugestimmt. Betrug das
    Abfindungskapital 119.000 Euro?
    **Antwort:** Ja. Das sind 14 Monatsrenten mal 8,5 nach der damals maßgebenden Tabelle (§ 1 der Oö.
    Abfindungsverordnung). -/
theorem frage_abfindung_2008 :
    abfindungCent 100000 ⟨1975, 1, 1⟩ ⟨2005, 1, 1⟩ ⟨2008, 6, 1⟩ = some 11900000 := by
  decide

/-- **Frage:** Kann eine Gemeinde in Oberösterreich Ihre Versehrtenrente von 20 Prozent der Vollrente ohne Ihre
    Zustimmung mit einer Einmalzahlung abfinden?
    **Antwort:** Nein. Bis 25 Prozent der Vollrente geht das nur mit Ihrer Zustimmung (§ 29 Abs 3 Oö.
    Gemeinde-Unfallfürsorgegesetz). -/
theorem frage_oogemunfallvo_ohne_zustimmung :
    abfindbar ⟨2026, 6, 1⟩ 2000 false false .offen = some .ausgeschlossen := by
  decide

/-- **Frage:** Ihre Versehrtenrente als Gemeindebedienstete oder Gemeindebediensteter in Oberösterreich wurde 2015
    abgefunden. Nun sind Sie durch die Unfallfolgen seit mehr als drei Monaten um weitere 10 Prozentpunkte in der
    Erwerbsfähigkeit gemindert. Lebt ein Rentenanspruch trotz der Abfindung auf?
    **Antwort:** Ja. Eine Änderung um mindestens 10 Prozent durch mehr als drei Monate ist wesentlich; die neue Rente
    wird um den abgefundenen Teil gekürzt (§ 29 Abs 5 Oö. Gemeinde-Unfallfürsorgegesetz). -/
theorem frage_verschlimmerung :
    renteTrotzAbfindung ⟨2015, 1, 1⟩ ⟨2026, 6, 1⟩ 1000 true false = some .ja := by
  decide

/-- **Frage:** Verlieren Ihre Hinterbliebenen in Oberösterreich ihre Ansprüche, weil Sie Ihre Versehrtenrente als
    Gemeindebedienstete oder Gemeindebediensteter abfinden lassen?
    **Antwort:** Nein. Die Ansprüche der Hinterbliebenen werden durch die Abfindung nicht berührt (§ 29 Abs 6 Oö.
    Gemeinde-Unfallfürsorgegesetz). -/
theorem frage_hinterbliebene :
    unberuehrt ⟨2026, 6, 1⟩ .hinterbliebene = some true := by
  decide

end AustrianLawLean.Fragen.OoGemUnfallVO
