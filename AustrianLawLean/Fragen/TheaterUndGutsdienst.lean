import AustrianLawLean.TAG.Gastvertrag
import AustrianLawLean.TAG.Beschaeftigung
import AustrianLawLean.GutsAG.Dienstwohnung
import AustrianLawLean.GutsAG.Selbstkuendigung
import AustrianLawLean.GutsAG.Ersatz

/-!
# Fragen zu Gastverträgen am Theater und zum Gutsdienst (Theaterarbeitsgesetz, Gutsangestelltengesetz)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TheaterUndGutsdienst

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie wirken an einem Theater in Österreich im Spieljahr 2026/27 an vier Aufführungen mit und werden nicht mit einem Monatsgehalt bezahlt; haben Sie einen Gastvertrag?
    **Antwort:** Ja. Bis fünf Aufführungen in einem Spieljahr liegt ein Gastvertrag vor, egal wie hoch Ihr Entgelt ist (§ 41 Abs 1 Z 1 und Abs 3 Theaterarbeitsgesetz). -/
example : TAG.Gastvertrag.gastvertrag ⟨2026, 9, 1⟩ 4 false true .nein .offen = some .ja := by decide

/-- **Frage:** Sie spielen in Österreich nur an einem Abend, werden aber mit einem Monatsgehalt bezahlt, Vertragsbeginn September 2026; sind Sie Gast?
    **Antwort:** Nein. Wer mit Monatsbruttogehalt entlohnt wird, ist kein Gast (§ 41 Abs 3 Theaterarbeitsgesetz). -/
example : TAG.Gastvertrag.gastvertrag ⟨2026, 9, 1⟩ 1 true true .ja .ja = some .nein := by decide

/-- **Frage:** Ihr Theater in Österreich beschäftigt Sie trotz wiederholter Bitten nicht angemessen; dürfen Sie den Vertrag sofort auflösen, ohne schriftlich eine Frist gesetzt zu haben?
    **Antwort:** Nein. Zuerst müssen Sie schriftlich eine Frist zur Nachholung setzen und diese muss ohne Erfolg ablaufen (§ 18 Abs 3 Theaterarbeitsgesetz). -/
example : TAG.Beschaeftigung.aufloesungZulaessig ⟨2025, 9, 1⟩ false true .ja false .ja .ja false = some .nein := by decide

/-- **Frage:** Sie haben bei der letzten Aufführung am 2. März 2026 in Österreich eigene Sachen auf der Bühne gebraucht und holen sie am 10. März ab; haftet das Theater noch dafür?
    **Antwort:** Nein. Die Haftung erlischt, wenn die Sachen nicht binnen sieben Tagen nach der letzten Aufführung abgeholt werden (§ 21 Abs 3 Theaterarbeitsgesetz). -/
example : TAG.Beschaeftigung.rechtzeitigAbgeholt ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel

/-- **Frage:** Eine Angestellte eines Gutsbetriebs in Österreich mit eigenem Haushalt stirbt am 9. März 2026; müssen Sie als Angehörige die Dienstwohnung bis 9. April räumen?
    **Antwort:** Ja, bei eigenem Haushalt beträgt die Frist einen Monat ab dem Tod. Das Gericht kann sie auf Antrag verlängern, wenn Ihnen sonst Obdachlosigkeit droht (§ 23 Abs 1 und 2 Gutsangestelltengesetz). Haben Sie mit der verstorbenen Person im gemeinsamen Haushalt gelebt und droht Obdachlosigkeit, kann das Bezirksgericht auf Antrag verlängern; für Kranke und Wöchnerinnen gilt ein Schutz, und einen Teil für die Nachfolge kann der Betrieb früher verlangen, soweit das zumutbar ist (§ 23 Abs 2 bis 4). -/
example : GutsAG.Dienstwohnung.raeumungNachTod ⟨2026, 3, 9⟩ true = some (.am (Datum.toTag ⟨2026, 4, 9⟩)) := by decide +kernel

/-- **Frage:** Ihr Dienstverhältnis auf einem Gut in Österreich wird am 9. März 2026 vorzeitig aufgelöst und Sie führen keinen eigenen Haushalt; haben Sie zwei Wochen Zeit für die Dienstwohnung?
    **Antwort:** Nein. Ohne eigenen Haushalt sind es nur drei Tage, hier bis zum 12. März (§ 27 Gutsangestelltengesetz). -/
example : GutsAG.Dienstwohnung.raeumungNachAufloesung ⟨2026, 3, 9⟩ false = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) := by decide +kernel

/-- **Frage:** Sie kündigen 2027 als Frau nach zwölf Jahren auf einem Gut in Österreich, nachdem Sie 60 geworden sind, und haben noch die Abfertigung alten Rechts; bekommen Sie die Abfertigung?
    **Antwort:** Ja. Ab zehn Jahren Dauer und nach Vollendung des 60. Lebensjahres besteht der Anspruch auch bei eigener Kündigung (§ 22a Abs 1 Gutsangestelltengesetz). -/
example : GutsAG.Selbstkuendigung.anspruchAbs1 ⟨2027, 3, 31⟩ true .alter 144
    (GutsAG.Selbstkuendigung.altersfall false ⟨1966, 1, 10⟩ ⟨2027, 3, 31⟩) = some .ja := by decide +kernel

/-- **Frage:** Ihre mindestens dreimonatige Karenz als Angestellte eines Guts in Österreich endet am 15. September 2026 und Sie wollen mit Abfertigung austreten; reicht eine Erklärung am 1. Juli?
    **Antwort:** Nein. Bei einer Karenz ab drei Monaten muss der Austritt spätestens drei Monate vor deren Ende erklärt sein, hier bis 15. Juni (§ 22a Abs 3 Gutsangestelltengesetz). -/
example : GutsAG.Selbstkuendigung.austrittRechtzeitig ⟨2026, 9, 15⟩ false ⟨2026, 7, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihr Gutsbetrieb in Österreich hat Sie zu Unrecht entlassen und das ordentliche Ende wäre erst nach fünf Monaten gewesen; bekommen Sie alle fünf Monatsentgelte sofort und ohne Abzug?
    **Antwort:** Nein. Sofort und ohne Abzug können Sie höchstens drei Monatsentgelte verlangen, den Rest zur üblichen Zeit und gekürzt um das, was Sie inzwischen verdienen oder sparen (§ 29 Gutsangestelltengesetz). -/
example : GutsAG.Ersatz.sofortOhneAbzugCent 5 300000 = 900000 := by decide

/-- **Frage:** Ihr Anspruch wegen einer Entlassung vom Gut in Österreich war am 2. März 2027 fällig; können Sie am 3. September 2027 noch klagen?
    **Antwort:** Nein. Ersatzansprüche wegen vorzeitiger Entlassung müssen binnen sechs Monaten gerichtlich geltend gemacht werden, hier bis 2. September (§ 34 Gutsangestelltengesetz). -/
example : GutsAG.Ersatz.klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 3⟩ false = some .nein := by decide +kernel

end AustrianLawLean.Fragen.TheaterUndGutsdienst
