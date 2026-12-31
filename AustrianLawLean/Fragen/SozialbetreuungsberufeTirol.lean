import AustrianLawLean.TirSBBG.Zulassung
import AustrianLawLean.TirSBBAV.Ausbildung
import AustrianLawLean.TirSBBAV.Abschluss
import AustrianLawLean.TirSBBAV.Aufschulung

/-!
# Fragen: Sozialbetreuungsberufe in Tirol

Beispielfragen an die Module `TirSBBG.Zulassung` (Tiroler Sozialbetreuungsberufegesetz) und `TirSBBAV.Ausbildung`
(Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung). Fassung am 29. Dezember 2026, Stellen seit 24. Mai 2025 bzw.
31. Mai 2025; für frühere Stichtage antworten `altersErfuellt` und `darfFuehren` mit `offen`. Die Antworten gelten für Tirol.
Die Fragen zu Prüfungen beziehen sich auf die geltende Verordnung (§§ 22, 23 in der Fassung seit 31. Mai 2025), die zur
Aufschulung auf § 52 Tiroler SBBG.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialbetreuungsberufeTirol

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind am 1. März 2007 geboren. Dürfen Sie am 1. Juni 2025 in Tirol die Bezeichnung
    ‚Fach-Sozialbetreuerin‘ führen, was das Alter angeht?
    **Antwort:** Ja, das Alter stimmt: Sie haben am 1. März 2025 das 18. Lebensjahr vollendet (§ 8 lit a Tiroler SBBG).
    Ob Sie die Bezeichnung führen dürfen, hängt auch an Ausbildung, Eignung und Vertrauenswürdigkeit. -/
theorem frage_tir_alter_fach :
    TirSBBG.altersErfuellt .fach ⟨2007, 3, 1⟩ ⟨2025, 6, 1⟩ = .ja := by decide

/-- **Frage:** Sie wollen als Heimhelferin in Tirol arbeiten. Wie viele Stunden Fortbildung müssen Sie in zwei Jahren nachweisen?
    **Antwort:** Mindestens 16 Stunden innerhalb von zwei Jahren (§ 45 Abs 2 lit a Tiroler SBBG). -/
theorem frage_tir_heimhelfer_fortbildung :
    TirSBBG.fortbildungStunden .heimhelfer = 16 := by decide

/-- **Frage:** Ihr Strafregisterauszug wurde am 30. November 2026 ausgestellt. Können Sie ihn in Tirol am 1. März 2027 noch vorlegen?
    **Antwort:** Das ist offen. Bis zum 28. Februar 2027 ist er sicher nicht älter als drei Monate. Ob der 1. März noch dazugehört, sagt
    das Gesetz nicht: Der Februar hat keinen 30. Tag, und der 28. Februar 2027 ist ein Sonntag (§ 13 Abs 3 Tiroler SBBG). -/
theorem frage_tir_strafregister_frist :
    TirSBBG.nachweisFrist ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .offen := by decide

/-- **Frage:** Jemand führt in Tirol ohne Berechtigung die Bezeichnung ‚Diplom-Sozialbetreuerin‘. Wie hoch kann die Geldstrafe sein?
    **Antwort:** Bis zu 500 Euro (§ 59 Abs 1 lit a Tiroler SBBG). Wer einen Ausbildungslehrgang ohne Bewilligung anbietet,
    zahlt bis zu 5 000 Euro (§ 59 Abs 2). -/
theorem frage_tir_strafe_fuehren :
    TirSBBG.hoechstbetragCent .fuehrenOhne = 50000 ∧ TirSBBG.hoechstbetragCent .ausbildungOhne = 500000 := by decide

/-- **Frage:** Wie viele Unterrichtseinheiten umfasst die Ausbildung zur Fach-Sozialbetreuerin mit Schwerpunkt Altenarbeit (A) oder
    Behindertenarbeit (BA) in Tirol, und wie viele davon sind außerhalb der integrierten Ausbildung Pflicht?
    **Antwort:** Insgesamt zumindest 1 200 Unterrichtseinheiten theoretisch (§ 20 Abs 1 lit a Tiroler SBBG), davon mindestens
    400 außerhalb der integrierten Pflegeassistenz (§ 2 Abs 3 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung). -/
theorem frage_tir_fach_ue :
    TirSBBG.theorieUE .fach = 1200 ∧ TirSBBAV.fachTheorieAusserhalbUE = 400 := by decide

/-- **Frage:** Sie machen in Tirol eine Ausbildung in der Sozialbetreuung und fallen bei einer Einzelprüfung durch. Dürfen Sie
    die Prüfung wiederholen?
    **Antwort:** Ja, einmal, frühestens nach zwei Wochen (§ 19 Abs 1 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung). -/
theorem frage_tir_einzelpruefung_wiederholen :
    TirSBBAV.pruefungWiederholbar true 0 = true ∧ TirSBBAV.pruefungWiederholbar true 1 = false ∧
      TirSBBAV.wiederholungNachZweiWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben in Tirol in Ihrer Sozialbetreuungs-Ausbildung 300 von 1 200 Theorieeinheiten krank versäumt. Müssen
    Sie den Lehrgang wiederholen?
    **Antwort:** Ja, außer die Lehrgangsleitung sieht auf Ihren Antrag davon ab: Die Grenze sind 20 Prozent, also 240 Einheiten
    (§ 33 Abs 3 und 5 Tiroler Sozialbetreuungsberufegesetz). -/
theorem frage_tir_fehlzeiten :
    TirSBBAV.ausbildungWiederholen { TirSBBAV.musterStand with versaeumteUE := 300 } = .wiederholen ∧
    TirSBBAV.ausbildungWiederholen { TirSBBAV.musterStand with versaeumteUE := 300, abgesehen := .ja } = .keinGrund := by decide

/-- **Frage:** Sie sind am Tag Ihrer Einzelprüfung in Tirol ohne wichtigen Grund nicht erschienen. Ist die Prüfung damit
    nicht bestanden?
    **Antwort:** Ja. Sie wird mit ‚nicht genügend‘ beurteilt; krank oder aus einem anderen berücksichtigungswürdigen Grund
    hätten Sie nachholen dürfen (§ 20 Abs 1 und 3 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung). -/
theorem frage_tir_nichtantreten :
    TirSBBAV.nichtantretenFolge .nein = .nichtGenuegend ∧ TirSBBAV.nichtantretenFolge .ja = .nachholen := by decide

/-- **Frage:** Sie haben die mündliche Fachprüfung in Tirol am 1. Juni 2026 nicht bestanden. Müssen Sie bis 27. Juli 2026 zum
    ersten Mal wiederholen?
    **Antwort:** Ja, die Frist sind acht Wochen und endet am Montag, dem 27. Juli 2026 (§ 22 Abs 5 Tiroler
    Sozialbetreuungsberufe-Ausbildungsverordnung). -/
theorem frage_tir_fachpruefung_wiederholung :
    TirSBBAV.ersteWiederholungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 7, 27⟩ = .ja ∧
    TirSBBAV.ersteWiederholungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 7, 28⟩ = .nein := by decide

/-- **Frage:** Sie haben in Tirol die Diplomprüfung in Sozialbetreuung bestanden und dabei eine zusätzliche
    Teilprüfung in einem Ausbildungsgegenstand wiederholen müssen. Können Sie noch mit ausgezeichnetem Erfolg bestehen?
    **Antwort:** Nein. Höchstens ‚mit Erfolg bestanden‘ ist möglich. Die Wiederholung der Diplomprüfung selbst nennt diese
    Sperre nicht (§ 26 Abs 2 Tiroler
    Sozialbetreuungsberufe-Ausbildungsverordnung). -/
theorem frage_tir_auszeichnung_nach_wiederholung :
    TirSBBAV.stufeZulaessig .ausgezeichnet true false = false ∧ TirSBBAV.stufeZulaessig .gut true false = false ∧
      TirSBBAV.stufeZulaessig .erfolg true false = true := by decide

/-- **Frage:** Sie sind in Tirol Behindertenbetreuerin und machen den Aufschulungslehrgang zum Fach-Sozialbetreuer BB. Wird
    Ihre Berufstätigkeit auf die Praxis angerechnet?
    **Antwort:** Ja, bis zu 200 Stunden von 360 (§ 52 Abs 1 lit b Tiroler Sozialbetreuungsberufegesetz), soweit die Anrechnung beantragt ist und das Ausbildungsziel gewährleistet bleibt. -/
theorem frage_tir_aufschulung_anrechnung :
    TirSBBAV.praxisNachAnrechnung .bb 500 = some 160 ∧ TirSBBAV.praxisNachAnrechnung .bb 100 = some 260 := by decide

end AustrianLawLean.Fragen.SozialbetreuungsberufeTirol
