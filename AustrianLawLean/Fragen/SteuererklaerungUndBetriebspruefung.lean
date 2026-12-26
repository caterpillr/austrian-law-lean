import AustrianLawLean.BAO.Aussenpruefung147
import AustrianLawLean.BAO.Beistand158
import AustrianLawLean.BAO.Erklaerung133
import AustrianLawLean.BAO.Nachschau144
import AustrianLawLean.BAO.Offenlegung138

/-!
# Fragen: Steuererklärung und Betriebsprüfung

Beispielfragen an die Module zu den §§ 133 bis 160 BAO. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuererklaerungUndBetriebspruefung

/-! ## Steuererklärung -/

open AVG.Fristen BAO.Erklaerung133 in
/-- **Frage:** Bis wann müssen Sie Ihre Einkommensteuererklärung für 2026 ohne Steuerberatung abgeben?
    **Antwort:** Auf Papier bis Freitag, 30. April 2027, über FinanzOnline bis Mittwoch, 30. Juni 2027 (§ 134 Abs 1
    BAO). -/
theorem frage_erklaerungsfrist_2026 :
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2026 false none = some (tagNr 2027 4 30) ∧
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2026 true none = some (tagNr 2027 6 30) := by
  decide

open AVG.Fristen BAO.Erklaerung133 in
/-- **Frage:** Ihr Antrag auf Fristverlängerung wird Ihnen am Montag, 3. Mai 2027, abgewiesen, und das Finanzamt gibt
    Ihnen nur Zeit bis Freitag, 7. Mai. Reicht diese Nachfrist?
    **Antwort:** Nein. Die Nachfrist muss mindestens eine Woche betragen, also bis Montag, 10. Mai 2027, reichen
    (§ 134 Abs 2 BAO). Wann die Frist dann endet, sagt der Text nicht. -/
theorem frage_nachfrist_zu_kurz :
    bao_nachfristGenuegt kalender2026 ⟨2027, 5, 3⟩ (tagNr 2027 5 7) = false ∧
    bao_nachfristGenuegt kalender2026 ⟨2027, 5, 3⟩ (tagNr 2027 5 10) = true ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ (some (tagNr 2027 5 7))) = none := by
  decide

open AVG.Fristen BAO.Erklaerung133 in
/-- **Frage:** Ihre Steuerberatung hat Sie zur Quote angemeldet. Bis wann muss die Einkommensteuererklärung 2025
    eingereicht sein?
    **Antwort:** Bis Mittwoch, 31. März 2027, mit einheitlicher Verlängerung durch das Finanzamt bis Mittwoch,
    30. Juni 2027 (§ 134a BAO). Das gilt nicht, wenn Sie nur Lohneinkünfte erklären oder die Erklärung abberufen wurde. -/
theorem frage_quote_2025 :
    bao_quotenfrist kalender2026 bao_quoteMuster none = some (tagNr 2027 3 31) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with verlaengert := true } none = some (tagNr 2027 6 30) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with nurLohnsteuereinkuenfte := true } none = none ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with abberufen := true } none = none := by
  decide

open AVG.Fristen BAO.Offenlegung138 in
/-- **Frage:** Sie merken nach der Abgabe, dass eine Einnahme fehlt und die Steuer deshalb zu niedrig sein kann. Die
    Verjährung läuft noch. Müssen Sie das melden?
    **Antwort:** Ja, unverzüglich (§ 139 BAO). Ob die Anzeige zugleich als Selbstanzeige vor Strafe schützt, ist eine
    eigene Frage nach § 29 FinStrG. -/
theorem frage_fehler_nachtraeglich :
    bao_anzeigepflicht139 bao_erkenntnisMuster = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with erkannt := 101 } = .nein := by
  decide

/-! ## Betriebsprüfung -/

open AVG.Fristen BAO.Aussenpruefung147 in
/-- **Frage:** Das Jahr 2023 wurde schon einmal geprüft. Darf das Finanzamt es ohne Ihre Zustimmung noch einmal
    prüfen?
    **Antwort:** Nein, außer es gibt einen Grund nach § 148 Abs 3 BAO, etwa die Voraussetzungen einer Wiederaufnahme
    oder eine neue Abgabenart. -/
theorem frage_zweite_pruefung :
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 15) false true false none none = false ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 15) false true false (some .wiederaufnahmeVoraussetzungen) none
      = true ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 15) false true false (some .neueAbgabenart) none = true := by
  decide

open AVG.Fristen BAO.Aussenpruefung147 in
/-- **Frage:** Der Prüfer kündigt die Außenprüfung erst drei Tage vorher an. Ist das schon ein Rechtsverstoß?
    **Antwort:** Offen. Der Auftrag soll ‚tunlichst eine Woche vorher‘ angekündigt werden (§ 148 Abs 5 BAO); ein kürzerer
    Abstand ist nach dem Modell kürzer, aber nicht allein deshalb ein Verstoß. -/
theorem frage_ankuendigung_kurz :
    bao_ankuendigung (some (tagNr 2027 3 1)) (tagNr 2027 3 4) .nein = .kuerzer ∧
    bao_ankuendigung (some (tagNr 2027 2 25)) (tagNr 2027 3 4) .nein = .eineWocheVorher := by
  decide

open BAO.Nachschau144 in
/-- **Frage:** Ein Organ der Abgabenbehörde kommt zur Nachschau. Darf es Ihre Schränke durchsuchen oder Unterlagen
    mitnehmen?
    **Antwort:** Nein, nicht nach § 144 BAO. Erlaubt sind dort Betreten, Besichtigen, die Vorlage zu verlangen und
    Einsicht zu nehmen. -/
theorem frage_nachschau_durchsuchen :
    bao_erlaubt144 .durchsuchen = false ∧ bao_erlaubt144 .unterlagenMitnehmen = false ∧
    bao_erlaubt144 .einsichtNehmen = true ∧ bao_erlaubt144 .unterlagenVerlangen = true := by
  decide

/-! ## Grundbuch -/

open BAO.Beistand158 in
/-- **Frage:** Kann Ihr Grundstückskauf ohne Unbedenklichkeitsbescheinigung ins Grundbuch?
    **Antwort:** Ja, wenn stattdessen eine Erklärung nach § 12 GrEStG (Selbstberechnung) vorliegt (§ 160 Abs 1 BAO).
    Ohne beides nicht. -/
theorem frage_grundbuch_ohne_bescheinigung :
    bao_eintragung160 { bao_eintragMuster with selbstberechnungsErklaerung := true } = true ∧
    bao_eintragung160 bao_eintragMuster = false := by
  decide

end AustrianLawLean.Fragen.SteuererklaerungUndBetriebspruefung
