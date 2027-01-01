import AustrianLawLean.StmkKSG.Notfallplaene
import AustrianLawLean.WrKHG.Notfallplaene
import AustrianLawLean.WrKHG.Unterkunft

/-!
# Fragen: Notfallpläne in Wien und der Steiermark, Unterkünfte und Daten in Wien

Beispielfragen an die Module `WrKHG.Notfallplaene`, `StmkKSG.Notfallplaene` und `WrKHG.Unterkunft`.
Lesarten stehen in den Köpfen der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NotfallplaeneLaender

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Nach einem Brand in Wien hat die Behörde Ihre leere Wohnung mit Bescheid für Betroffene in Anspruch genommen. Die
    Einsatzmaßnahmen endeten am 1. März 2027. Müssen Sie die Wohnung auch am 2. September 2027 noch zur Verfügung stellen?
    **Antwort:** Nein. Die Inanspruchnahme mit Bescheid erlischt spätestens sechs Monate nach dem Ende der Einsatzmaßnahmen, also
    mit dem 1. September 2027 (§ 20 Abs 4 Wiener Katastrophenhilfe- und Krisenmanagementgesetz). -/
theorem frage_wien_unterkunft_dauer :
    WrKHG.Unterkunft.besteht .mitBescheid (some ⟨2027, 3, 1⟩) ⟨2027, 9, 1⟩ = .ja ∧
    WrKHG.Unterkunft.besteht .mitBescheid (some ⟨2027, 3, 1⟩) ⟨2027, 9, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Wien hat die Behörde bei Gefahr im Verzug ohne Verfahren Ihr Haus als Unterkunft genommen. Die Einsatzmaßnahmen
    sind seit gestern beendet. Darf das Haus weiter belegt bleiben?
    **Antwort:** Nein, nicht auf dieser Grundlage. Die Inanspruchnahme ohne Verfahren erlischt spätestens mit der Beendigung der
    Einsatzmaßnahmen (§ 20 Abs 4 Wiener Katastrophenhilfe- und Krisenmanagementgesetz). -/
theorem frage_wien_unterkunft_gefahr :
    WrKHG.Unterkunft.besteht .gefahrImVerzug (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie wurden bei einem Katastropheneinsatz in Wien als Betroffener erfasst. Eine Hilfsorganisation hat Ihre Daten
    erhalten. Muss sie Ihre Daten nach drei Jahren ab Beginn des Ereignisses löschen?
    **Antwort:** Ja, wenn dem keine andere gesetzliche Pflicht entgegensteht. Für Empfänger gilt bei den Daten von Betroffenen die
    kürzere Frist von drei Jahren, während die Behörde selbst zehn Jahre Zeit hat (§ 24 Abs 6 Wiener Katastrophenhilfe- und
    Krisenmanagementgesetz). -/
theorem frage_wien_loeschung :
    WrKHG.Unterkunft.loeschungUeberfaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .betroffene .empfaenger .nein = .ja ∧
    WrKHG.Unterkunft.loeschungUeberfaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .betroffene .behoerde .nein = .nein := by
  decide +kernel

/-- **Frage:** In der Steiermark soll Ihr neuer Seveso-Betrieb der oberen Klasse am 15. Juni 2027 in Betrieb gehen. Reicht es,
    der Bezirksverwaltungsbehörde die Informationen am 16. März 2027 zu liefern?
    **Antwort:** Nein. Die Informationen für den externen Notfallplan sind spätestens drei Monate vor der Inbetriebnahme zu liefern,
    also bis 15. März 2027 (§ 8 Abs 4 Steiermärkisches Katastrophenschutzgesetz). -/
theorem frage_stmk_informationen :
    StmkKSG.Notfallplaene.informationenRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    StmkKSG.Notfallplaene.informationenRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja := by
  decide +kernel

/-- **Frage:** In der Steiermark hat die Bezirksverwaltungsbehörde per Brief mitgeteilt, dass für einen Betrieb der oberen Klasse
    kein externer Notfallplan nötig sei, ohne Bescheid. Muss der Plan trotzdem erstellt werden?
    **Antwort:** Ja. Von dem Plan kann nur mit begründetem Bescheid abgesehen werden (§ 8 Abs 9 Steiermärkisches
    Katastrophenschutzgesetz). -/
theorem frage_stmk_ohne_bescheid :
    StmkKSG.Notfallplaene.planNoetig true false (.entschieden false .ja) true = .ja := by
  decide

end AustrianLawLean.Fragen.NotfallplaeneLaender
