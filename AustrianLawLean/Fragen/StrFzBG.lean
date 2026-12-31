import AustrianLawLean.StrFzBG.Bussgeld

/-!
# Fragen: Straßenfahrzeug-Beschaffungsgesetz

Beispielfragen zu sauberen Straßenfahrzeugen bei öffentlichen Auftraggebern (§§ 5, 8, 9 StrFzBG). Die Antworten gelten im
Modell (Lesart je Kategorie, Zählweise wie im Dateikopf von `StrFzBG/Mindestanteile.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrFzBG

open AustrianLawLean.StrFzBG

/-- **Frage:** Eine Stadt in Österreich hat im Jahr 2027 zwanzig Busse der Klasse M3 mit einem Zuschlag im Jahr 2027 beschafft, die nicht nach
§ 4 Z 2 ausgenommen sind. Dreizehn davon sind sauber, aber keiner ist emissionsfrei. Erfüllt die Stadt den Mindestanteil für den zweiten Bezugszeitraum (2026 bis 2030)?
**Antwort:** Nein. Der Satz für Busse ist 65 Prozent, die Hälfte davon, also 32,5 Prozent, muss emissionsfrei sein
(sieben von zwanzig). Der Teil der emissionsfreien Busse ist verfehlt (§ 5 Abs 4 StrFzBG). -/
theorem frage_busse_emissionsfrei :
    ergebnis .zweiter ⟨0, 0, 0, 0, 20, 13, 0⟩ = .verfehlt := by decide

/-- **Frage:** Darf die Behörde in Österreich am 3. Jänner 2029 noch eine Geldbuße wegen des ersten Bezugszeitraums verhängen?
**Antwort:** Nein. Die Frist des § 9 Abs 5 StrFzBG endet rechnerisch am Sonntag, 31. Dezember 2028. Am 2. Jänner 2029 ist
sie noch offen. Am 3. Jänner 2029 ist sie in jedem Fall abgelaufen. -/
theorem frage_frist_3_jaenner_2029 :
    verhaengungsFrist ⟨2025, 12, 31⟩ ⟨2029, 1, 3⟩ = .nein := by decide

/-- **Frage:** Darf die Behörde in Österreich am 2. Jänner 2029 noch eine Geldbuße wegen des ersten Bezugszeitraums verhängen?
**Antwort:** Das ist offen. Ob die Frist vom Sonntag, 31. Dezember 2028, auf den Dienstag, 2. Jänner 2029, rückt (§ 33 Abs 2
AVG), ist im Gesetz nicht geregelt. -/
theorem frage_frist_2_jaenner_2029 :
    verhaengungsFrist ⟨2025, 12, 31⟩ ⟨2029, 1, 2⟩ = .offen := by decide

/-- **Frage:** Eine Stadt in Österreich verfehlt den Anteil für leichte Fahrzeuge. Muss sie wegen dieses Anteils eine Geldbuße zahlen, wenn sie mit einer
anderen Stadt vor Ende des Bezugszeitraums eine Erfassungsgemeinschaft gebildet hat, die den Anteil gemeinsam erreicht?
**Antwort:** Nein. Eine Vereinbarung über diesen Anteil, die die Parteien erreichen, schließt die Geldbuße aus (§ 9 Abs 2
und § 5 Abs 2 StrFzBG). -/
theorem frage_erfassungsgemeinschaft :
    { verfahrenBeispiel with erfassungsgemeinschaftErreicht := true }.lage = .keineBusse := by decide

/-- **Frage:** Darf die Behörde in Österreich bei zwei fehlenden leichten Fahrzeugen und einem fehlenden emissionsfreien Bus mehr als
275 000 Euro verhängen?
**Antwort:** Nein. Die Höchstgrenze ist 275 000 Euro: 2 mal 25 000 Euro und 225 000 Euro (§ 9 Abs 4 StrFzBG). -/
theorem frage_strfzbg_hoechstgrenze :
    Fehlend.hoechstgrenze { leicht := 2, schwerN := 0, m3 := 0, m3Emissionsfrei := 1 } = 27500000 := by
  decide

end AustrianLawLean.Fragen.StrFzBG
