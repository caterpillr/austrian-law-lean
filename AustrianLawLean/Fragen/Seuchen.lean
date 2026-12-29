import AustrianLawLean.CHlG.Hilfeleistungen
import AustrianLawLean.TBG.Tuberkulose
import AustrianLawLean.TBG.Meldeverordnung
import AustrianLawLean.AIDSG.AIDS
import AustrianLawLean.GeschlKG.Geschlechtskrankheiten

/-!
# Fragen: Seuchen, Meldepflichten und Conterganhilfe

Beispielfragen an die Module zum CHlG, TBG (§ 3), zur TBG-Meldeverordnung, zum AIDSG und zum GeschlKG. Die Antworten gelten im
Modell (siehe Dateikopf der Module); die Lesarten dort gelten auch hier. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Seuchen

/-! ## Conterganhilfe -/

open CHlG.Hilfeleistungen in
/-- **Frage:** Das Gesundheitsministerium hat Ihnen in Österreich wegen Contergan einmalig Geld gezahlt, und in Deutschland haben Sie keinen Anspruch. Steht das einer österreichischen Rente entgegen?
    **Antwort:** Nein. Sie müssen die Rente beantragen; sie entspricht der Grundrente bei 80 Prozent Minderung, unabhängig von Ihrer eigenen Minderung (§§ 1 bis 3 CHlG). -/
theorem frage_contergan_kein_deutscher_anspruch :
    anspruchslage ⟨true, .nein⟩ = .keinHindernis := rfl

open CHlG.Hilfeleistungen in
/-- **Frage:** Sie haben einen Anspruch nach dem deutschen Conterganstiftungsgesetz. Schließt das die österreichische Rente aus?
    **Antwort:** Ja. Ein Anspruch nach dem deutschen Gesetz schließt sie aus (§ 1 CHlG). -/
theorem frage_contergan_deutscher_anspruch :
    anspruchslage ⟨true, .ja⟩ = .ausgeschlossen := rfl

open CHlG.Hilfeleistungen in
/-- **Frage:** Sie haben eine Schädigung durch Contergan, aber vom österreichischen Gesundheitsministerium nie eine einmalige Zuwendung bekommen. Bekommen Sie die Rente, wenn in Deutschland noch nichts entschieden ist?
    **Antwort:** Nein. Ohne die Zuwendung gibt es keine Rente, auch wenn der deutsche Anspruch noch offen ist (§ 1 CHlG). -/
theorem frage_contergan_ohne_zuwendung :
    anspruchslage ⟨false, .offen⟩ = .ausgeschlossen := rfl

open CHlG.Hilfeleistungen in
/-- **Frage:** Sie stellen den Antrag auf die österreichische Conterganrente am 2. Juli 2016. Bekommen Sie sie ab dem 1. Juli 2015?
    **Antwort:** Nein. Die Jahresfrist endete am 1. Juli 2016. Sie bekommen die Rente ab dem 1. August 2016 (§ 3 Abs 1 CHlG). -/
theorem frage_contergan_antrag_nach_frist :
    rentenBeginn ⟨2016, 7, 2⟩ = .ab ⟨2016, 8, 1⟩ := by decide

open CHlG.Hilfeleistungen in
/-- **Frage:** Ihre Mutter in Österreich ist am 14. Februar 2030 gestorben und hat die Conterganrente bezogen. Gibt es die Rente noch für den Februar?
    **Antwort:** Ja. Die Leistung endet erst mit dem Ende des Sterbemonats, also am 28. Februar 2030 (§ 3 Abs 1 CHlG). -/
theorem frage_contergan_sterbemonat :
    letzterLeistungstag ⟨2030, 2, 14⟩ = ⟨2030, 2, 28⟩ := by decide

/-! ## Tuberkulose -/

open TBG.Tuberkulose in
/-- **Frage:** Ein Arzt in Österreich behandelt Sie 2027 wegen eines Verdachts auf Tuberkulose, und Sie kommen zur Abklärung. Muss er Sie melden?
    **Antwort:** Ja. Der behandelnde Arzt meldet Sie der Bezirksverwaltungsbehörde (§ 11 Abs 1 Tuberkulosegesetz). Die allgemeine Meldepflicht wegen des Verdachts gilt dagegen nur, wenn sich jemand der Abklärung entzieht (§ 3 Z 2). -/
theorem frage_tbc_verdacht_ohne_entzug :
    behandlerMeldet ⟨2027, 3, 1⟩ false true false = .ja ∧
    meldepflichtig ⟨false, true, false, false, false⟩ = false := by decide

open TBG.Tuberkulose in
/-- **Frage:** In einem österreichischen Labor wird ein Tuberkuloseerreger nachgewiesen, ohne dass Sie Krankheitszeichen haben. Ist das zu melden?
    **Antwort:** Ja. Schon der Nachweis des Erregers ist meldepflichtig (§ 3 Z 4 Tuberkulosegesetz). -/
theorem frage_tbc_erreger_allein :
    meldepflichtig { erkrankung := false, verdacht := false, entzieht := false,
                     todesfallMitErkrankung := false, erregerNachweis := true } = true := by
  decide

/-! ## Meldefrist bei Tuberkulose -/

open TBG.Meldeverordnung in
/-- **Frage:** Die Diagnose Tuberkulose wird in Österreich am Mittwoch, 10. Juni 2026, gestellt. Ist Ihre Meldung am Montag, 15. Juni 2026, noch rechtzeitig?
    **Antwort:** Ja. Die drei Tage enden am Samstag, 13. Juni, und das Ende rückt wahrscheinlich auf Montag, den 15. Juni. Das Gesetz selbst sagt zum Wochenende nichts. -/
theorem frage_tbc_meldung_wochenende :
    meldung ⟨2026, 6, 10⟩ ⟨2026, 6, 15⟩ = .ja := by decide

/-! ## AIDS -/

open AIDSG in
/-- **Frage:** Sie sind in Österreich HIV-positiv, aber nicht an AIDS erkrankt. Muss Ihr Arzt das der Behörde melden?
    **Antwort:** Nein. Meldepflichtig ist nur die ausgebrochene AIDS-Erkrankung (§ 2 Abs 1 Z 1 AIDS-Gesetz). -/
theorem frage_aids_nur_manifest :
    meldepflichtig .hivOhneAids = false := rfl

open AIDSG in
/-- **Frage:** Sie sind angestellter Arzt in einem österreichischen Spital und stellen AIDS fest. Müssen Sie selbst die Meldung machen?
    **Antwort:** Nein. In Krankenanstalten meldet der ärztliche Leiter (§ 2 Abs 2 Z 2 AIDS-Gesetz). -/
theorem frage_aids_spitalsarzt :
    meldeberechtigtePflicht .angestellterArzt = false := rfl

open AIDSG in
/-- **Frage:** Sie bieten in Österreich gewerbsmäßig sexuelle Dienstleistungen an und waren zuletzt am 1. März 2027 bei der Untersuchung. Ist eine Untersuchung am 2. Juni 2027 noch rechtzeitig?
    **Antwort:** Nein. Die nächste Untersuchung ist spätestens drei Monate nach der letzten fällig, hier am 1. Juni 2027 (§ 4 Abs 2 AIDS-Gesetz). -/
theorem frage_aids_untersuchung_spaet :
    untersuchungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by decide

open AIDSG in
/-- **Frage:** Sie sind in Österreich schon zweimal nach dem AIDS-Gesetz bestraft worden. Droht Ihnen beim dritten Verstoß Haft?
    **Antwort:** Ja, wenn beide Strafen in den letzten drei Jahren vor dem dritten Verstoß liegen. Dann drohen bis zu sechs Wochen Haft oder bis zu 7 260 Euro Geldstrafe (§ 9 Abs 2). -/
theorem frage_aids_dritter_verstoss :
    strafrahmenAbs1 2 = .freiheitOderGeld 6 726000 := by decide

/-! ## Geschlechtskrankheiten -/

open GeschlKG in
/-- **Frage:** Sie sind in Österreich nicht krankenversichert und mittellos. Wer zahlt die Behandlung einer anzeigepflichtigen Geschlechtskrankheit?
    **Antwort:** Nach dem Wortlaut der örtlich zuständige Fürsorgeverband (§ 10 Abs 1 Geschlechtskrankheitengesetz). Diese Einrichtung stammt aus der Zeit des Gesetzes von 1945; wer heute an ihre Stelle tritt, sagt das Gesetz nicht. -/
theorem frage_gkg_mittellos :
    kostentraeger true false true = .fuersorgeverband := rfl

open GeschlKG in
/-- **Frage:** Sie sind in Österreich als Angehörige mitversichert, und die Kasse lehnt eine Leistung ab. Muss sie die Behandlung einer anzeigepflichtigen Geschlechtskrankheit trotzdem zahlen?
    **Antwort:** Ja. Der Sozialversicherungsträger trägt die Kosten, auch wenn im Einzelfall kein Anspruch besteht (§ 10 Abs 2 Geschlechtskrankheitengesetz). -/
theorem frage_gkg_versichert_angehoerig :
    kostentraeger true true false = .sozialversicherung := by decide

open GeschlKG in
/-- **Frage:** Sie wurden in Österreich am 1. Oktober 2026 mit einer Geschlechtskrankheit aus dem Bundesheer entlassen und weisen die Behandlung am 16. Oktober nach. Reicht das?
    **Antwort:** Nein. Die Frist von zwei Wochen endete am 15. Oktober, danach erstattet die Militärbehörde Anzeige (§ 7 Geschlechtskrankheitengesetz). -/
theorem frage_gkg_militaer_spaet :
    militaerNachweisRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 16⟩ = .nein := by decide

end AustrianLawLean.Fragen.Seuchen
