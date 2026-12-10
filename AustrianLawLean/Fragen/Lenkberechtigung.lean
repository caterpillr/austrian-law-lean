import AustrianLawLean.FSG.Gutachten
import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.FSGGV.Sehen
import AustrianLawLean.FSGGV.Zucker

/-!
# Fragen: Lenkberechtigung, Gutachten und Fahrprüfung

Beispielfragen an die Module von AP 179 (Führerscheingesetz und Führerscheingesetz-Gesundheitsverordnung). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Lenkberechtigung

/-! ## Gutachten und Befristung -/

open FSG.Gutachten in
/-- **Frage:** Meine Lenkberechtigung war bis 5. Juni befristet, den Verlängerungsantrag habe ich am 20. Mai gestellt, aber der Termin bei der Amtsärztin ist erst im August. Darf ich bis dahin fahren?
    **Antwort:** Ja, wenn die rechtzeitige Verlängerung ohne Ihr Verschulden nicht möglich war: Sie dürfen für längstens drei weitere Monate nach Ablauf der Befristung im Bundesgebiet Kraftfahrzeuge der
    entsprechenden Klasse lenken (§ 8 Abs 5 FSG). Der letzte Tag wäre der 5. September; ab 6. September nicht mehr, wie der VwGH in 2001/11/0165 gezählt hat. Ein abweisender Bescheid beendet die Berechtigung sofort. -/
theorem frage_weiterlenken :
    weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 8, 12⟩ .ja false = .ja ∧
    weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 9, 5⟩ .ja false = .ja ∧
    weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 9, 6⟩ .ja false = .nein := by
  decide

open FSG.Gutachten in
/-- **Frage:** Mein ärztliches Gutachten für die Erteilung stammt vom 10. Juni 2025, die Behörde entscheidet am 10. Dezember 2026. Ist es noch gültig?
    **Antwort:** Ja, nach dem Modell: Das Gutachten darf im Zeitpunkt der Entscheidung nicht älter als 18 Monate sein (§ 8 Abs 1 FSG). Das Modell zählt den 10. Dezember 2026 als letzten Tag; am 11. Dezember wäre
    es zu alt. Der Gesetzeswortlaut sagt nicht, welcher Tag der letzte ist, das Modell zählt wie eine Monatsfrist. -/
theorem frage_gutachten_alter :
    gutachtenAktuell ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = true ∧ gutachtenAktuell ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = false := by
  decide

open FSGGV.Zucker in
/-- **Frage:** Ich muss Insulin spritzen und habe die befürwortende fachärztliche Stellungnahme. Muss meine Lenkberechtigung der Klasse B befristet werden?
    **Antwort:** Ja, bei Behandlung mit Insulin darf die Lenkberechtigung der Gruppe 1 nur für höchstens fünf Jahre unter der Auflage ärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen erteilt oder
    belassen werden (§ 11 Abs 1 und 2 FSG-GV). Für die Gruppe 2 (etwa Klasse C) sind es höchstens drei Jahre, und eine schwere Hypoglykämie in den letzten 12 Monaten schließt sie aus (§ 11 Abs 3). -/
theorem frage_insulin_befristung :
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, wiederholteSchwereHypoglykaemieWach := .nein } =
      .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, keineSchwereHypoglykaemie12Monate := .nein } =
      .nichtErteilbar := by
  decide

open FSGGV.Zucker in
/-- **Frage:** Mein Bescheid verlangt bei fünfjähriger Befristung jedes Jahr eine ärztliche Kontrolluntersuchung. Muss die Behörde das näher begründen?
    **Antwort:** Ja, nach dem VwGH (Ra 2020/11/0052) schreibt § 11 Abs 2 FSG-GV implizit mindestens zwei Kontrolluntersuchungen im Zeitabstand von 2,5 Jahren vor; häufigere Kontrolluntersuchungen oder andere Zeitabstände
    bedürfen einer näheren Begründung. Zwei Untersuchungen im Abstand von 30 Monaten brauchen nach dem Umkehrschluss keine *nähere* Begründung; der VwGH sagt das nicht ausdrücklich, und nach seinem Stammrechtssatz (Ra 2020/11/0152) sind Zeitabstände allgemein nachvollziehbar zu begründen. -/
theorem frage_kontrollen_begruendung :
    begruendungNoetig 60 4 12 = true ∧ begruendungNoetig 60 2 30 = false := by
  decide

/-! ## Sehvermögen -/

open FSGGV.Sehen in
/-- **Frage:** Ich sehe mit Brille beidäugig 0,5. Reicht das für die Lenkberechtigung der Klasse B, und für die Klasse C?
    **Antwort:** Ja für die Klasse B, soweit es den Visus betrifft (Gesichtsfeld und die übrigen Voraussetzungen sind eigene Fragen): Für Gruppe 1 genügt ein Visus von mindestens 0,5 beim beidäugigen Sehen, mit oder ohne Korrektur (§ 7 Abs 2 Z 1 lit a FSG-GV); wird er nur mit Brille erreicht, ist die Brille
    vorzuschreiben (§ 8 Abs 1). Für Klasse C (Gruppe 2) reicht es nicht: Dort sind mindestens 0,8 auf einem Auge und 0,1 auf dem anderen verlangt (lit b). Mit 0,49 wäre auch die Klasse B nicht erreicht. -/
theorem frage_visus :
    visusGenuegt .eins 50 50 50 = true ∧ visusGenuegt .eins 49 49 49 = false ∧ visusGenuegt .zwei 50 50 50 = false := by
  decide

/-! ## Fahrprüfung -/

open FSG.Pruefung in
/-- **Frage:** Ich habe die praktische Fahrprüfung am 10. Dezember nicht bestanden. Ab wann kann ich sie wiederholen?
    **Antwort:** Nach dem Modell ab 23. Dezember: Der nicht bestandene Prüfungsteil darf nicht vor Ablauf von zwölf Tagen wiederholt werden (§ 11 Abs 6 FSG); das Modell zählt den Tag der Prüfung nicht mit, am 22. Dezember geht
    es noch nicht. Die theoretische Prüfung gilt dafür nur, wenn die praktische innerhalb von 18 Monaten danach bestanden wird. -/
theorem frage_wiederholung :
    wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 22⟩ = false ∧ wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ = true := by
  decide

end AustrianLawLean.Fragen.Lenkberechtigung
