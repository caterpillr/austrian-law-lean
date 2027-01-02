import AustrianLawLean.AerzteG.Facharztausbildung
import AustrianLawLean.AerzteG.UebergangAusbildung
import AustrianLawLean.AerzteG.UebergangBerechtigungen

/-!
# Fragen: Ärzte im Übergang (Ausbildung, alte Berechtigungen, Hausapotheke)

Fragen von Ärztinnen, Ärzten und Lehrpraxen in Österreich zu den Übergangsbestimmungen des Ärztegesetzes 1998 (§§ 205 bis 263). Die
Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `AerzteG/`. Auskunft geben die Ärztekammer und der
Landeshauptmann.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AerzteUebergang

open AerzteG.UebergangAusbildung AerzteG.UebergangBerechtigungen AerzteG.Facharztausbildung

/-- **Frage:** Ich habe in Österreich die Ausbildung zum Arzt für Allgemeinmedizin vor Juni 2026 begonnen. Bis wann muss ich fertig sein? **Antwort:** Nach altem Recht bis 31. Mai 2032, wenn Sie mit der Basisausbildung begonnen haben und eingetragen sind (§ 260 ÄrzteG). Das gilt nur für Beginne ab 1. Juni 2015. Wer früher begonnen hat und eingetragen wurde, schließt nach der Fassung BGBl. I Nr. 46/2014 ab, bei der Ausbildungsordnung 2006 bis 30. Juni 2030 (§ 235 Abs 3). Fragen Sie Ihre Ärztekammer, welches Recht für Sie gilt. -/
theorem frage_allgemeinmedizin_vor_juni_2026_bis_wann :
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2025, 1, 1⟩) false .bisherigesRecht ⟨2032, 5, 31⟩ = .ja ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2025, 1, 1⟩) false .bisherigesRecht ⟨2032, 6, 1⟩ = .nein ∧
    anwendbaresRecht (muster .allgemeinmedizin ⟨2015, 5, 31⟩) = .fassung46aus2014 ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2015, 5, 31⟩) true .bisherigesRecht ⟨2030, 7, 1⟩ = .nein := by
  decide

/-- **Frage:** Ich mache in Österreich die alte Ausbildung zum Arzt für Allgemeinmedizin. Kann ich in die neue Ausbildung wechseln? **Antwort:** Ja, ab 1. Juni 2026 dürfen Sie in die Ausbildung nach der Fassung BGBl. I Nr. 21/2024 übertreten (§ 260 Z 2 ÄrzteG). Voraussetzung ist, dass Sie bis 31. Mai 2026 mit der Basisausbildung begonnen haben und eingetragen sind. Wie lange dann Ihre Schwerpunktausbildung dauert, sagt das Gesetz für einen früheren Beginn nicht. Sie können auch die alte Ausbildung abschließen und danach bis 31. Mai 2032 die neue Facharztbezeichnung beantragen, mit Berufserfahrung oder Prüfung (§ 262). Besprechen Sie den Wechsel mit Ihrer Ärztekammer. -/
theorem frage_wechsel_in_neue_ausbildung :
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2026, 5, 31⟩) false .uebertritt ⟨2026, 6, 1⟩ = .ja ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2026, 5, 31⟩) false .uebertritt ⟨2026, 5, 31⟩ = .offen ∧
    schwerpunktMonate ⟨2025, 1, 1⟩ = none := by
  decide

/-- **Frage:** Ich habe in Österreich eine Hausapotheke als Arzt. Muss ich das melden, und bis wann? **Antwort:** Ja, wenn Sie zur selbständigen Berufsausübung berechtigt sind und am 1. Juli 2026 eine Bewilligung nach § 29 Apothekengesetz hatten (§ 254b Abs 1 ÄrzteG). Melden Sie es bis spätestens 30. Juni 2027 der Österreichischen Ärztekammer. -/
theorem frage_hausapotheke_melden :
    hausapothekeZuMelden true true = true ∧ hausapothekeZuMelden true false = false ∧
    hausapothekenMeldungRechtzeitig ⟨2027, 6, 30⟩ = .ja ∧ hausapothekenMeldungRechtzeitig ⟨2027, 7, 1⟩ = .nein := by
  decide

/-- **Frage:** Ich bin Arzt aus der Ukraine und habe in Österreich nur eine befristete Krisenberechtigung. Wie lange darf ich noch arbeiten? **Antwort:** Offen, denn das Ärztegesetz nennt die Ukraine nicht. Hatten Sie am 31. Juli 2024 eine Berechtigung nach § 36b in der Fassung BGBl. I Nr. 16/2020, arbeiten Sie in Österreich als Arzt, fehlt Ihnen die Nostrifizierung und haben Sie diese bis 31. Dezember 2024 beantragt, dürfen Sie sich bis 1. August 2028 eintragen und in Zusammenarbeit mit selbständig berechtigten Ärzten arbeiten (§ 250). Diese Frist wird nicht verlängert. Andere Wege sind die volle Eintragung nach § 4, sobald Sie alle Erfordernisse erfüllen, oder eine neue Krisenverordnung nach § 36b. Treiben Sie die Nostrifizierung voran und fragen Sie die Österreichische Ärztekammer. -/
theorem frage_arzt_aus_der_ukraine :
    ausuebungNach250 muster250 ⟨2028, 8, 1⟩ true true = .ja ∧
    ausuebungNach250 muster250 ⟨2028, 8, 2⟩ true true = .offen ∧
    paragraph250Traegt { muster250 with nostrifizierungAntrag := none } ⟨2027, 1, 1⟩ = false ∧
    paragraph250Traegt { muster250 with erfuellt4Abs3 := true } ⟨2027, 1, 1⟩ = false := by
  decide

/-- **Frage:** Ich bin Ärztin in Österreich. Mein Notarztlehrgang stammt aus der Zeit vor der Reform. Darf ich noch als Notarzt arbeiten? **Antwort:** Ja, wenn Sie ihn bis 30. Juni 2022 begonnen, abgeschlossen und die Fortbildungen regelmäßig absolviert haben (§ 241 Abs 1 ÄrzteG). Auch eine beim Inkrafttreten 2019 bestehende Berechtigung im Rettungsdienst bleibt (Abs 2). Haben Sie eine Fortbildung versäumt, ist die Antwort offen, dann kommt die Prüfung wieder in Betracht (§ 40 Abs 8). -/
theorem frage_alter_notarztlehrgang :
    altNotarzt (some (⟨2022, 6, 30⟩, true)) false .ja = .ja ∧ altNotarzt (some (⟨2022, 7, 1⟩, true)) false .ja = .offen ∧
    altNotarzt none true .ja = .ja ∧ altNotarzt (some (⟨2022, 6, 30⟩, true)) false .nein = .offen := by
  decide

/-- **Frage:** Ich führe in Österreich eine Lehrpraxis für Allgemeinmedizin. Gilt sie auch für die neue Facharztausbildung? **Antwort:** Ja, bis 31. Mai 2029, wenn Sie bis 31. Mai 2027 die Anerkennung nach der neuen Fassung beantragt haben (§ 261 Abs 3 ÄrzteG). Für die alte Ausbildung zum Arzt für Allgemeinmedizin gilt Ihre Anerkennung weiter (Abs 1). Stellen Sie den Antrag bis 31. Mai 2027. -/
theorem frage_lehrpraxis_fuer_neue_ausbildung :
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 5, 31⟩) ⟨2029, 5, 31⟩ = .ja ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2026, 5, 31⟩) ⟨2028, 1, 1⟩ = .offen ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 6, 1⟩) ⟨2028, 1, 1⟩ = .offen ∧
    weiterFuerAllgemeinmedizin true ⟨2027, 1, 1⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.AerzteUebergang
