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
/-- **Frage:** Das Gesundheitsministerium hat mir wegen Contergan einmalig Geld gezahlt. In Deutschland habe ich keinen Anspruch
    nach dem Conterganstiftungsgesetz. Steht das einer österreichischen Rente entgegen?
    **Antwort:** Nein, ein Ausschlussgrund aus § 1 CHlG greift nicht. Die Rente ist nach § 3 zu beantragen; ihre Höhe entspricht
    der Grundrente bei 80 vH (§ 2), unabhängig von der eigenen Minderung. -/
theorem frage_contergan_kein_deutscher_anspruch :
    anspruchslage ⟨true, .nein⟩ = .keinHindernis := rfl

open CHlG.Hilfeleistungen in
/-- **Frage:** Ein Anspruch nach dem deutschen Conterganstiftungsgesetz liegt bei mir vor. Schließt das die österreichische Rente aus?
    **Antwort:** Ja, ein Anspruch nach dem deutschen Gesetz schließt sie aus (§ 1 CHlG). -/
theorem frage_contergan_deutscher_anspruch :
    anspruchslage ⟨true, .ja⟩ = .ausgeschlossen := rfl

open CHlG.Hilfeleistungen in
/-- **Frage:** Ich habe nie eine einmalige Zuwendung vom Gesundheitsministerium bekommen, habe aber eine Schädigung. Bekomme ich die Rente,
    wenn in Deutschland noch nichts entschieden ist?
    **Antwort:** Nein. Ohne die Zuwendung schließt § 1 CHlG aus, auch wenn der deutsche Anspruch noch offen ist. -/
theorem frage_contergan_ohne_zuwendung :
    anspruchslage ⟨false, .offen⟩ = .ausgeschlossen := rfl

open CHlG.Hilfeleistungen in
/-- **Frage:** Ich stelle den Antrag auf die Conterganrente am 2. Juli 2016. Bekomme ich sie ab dem 1. Juli 2015?
    **Antwort:** Nein, nicht ab dem 1. Juli 2015. Ein Antrag ab dem 2. Juli 2016 führt zur Leistung ab dem ersten Tag des
    Folgemonats, hier ab dem 1. August 2016 (§ 3 Abs 1; die Jahresfrist endet am 1. Juli 2016). -/
theorem frage_contergan_antrag_nach_frist :
    rentenBeginn ⟨2016, 7, 2⟩ = .ab ⟨2016, 8, 1⟩ := by decide

open CHlG.Hilfeleistungen in
/-- **Frage:** Meine Mutter ist am 14. Februar 2030 gestorben und hat die Conterganrente bezogen. Bekommen wir noch die Rente für Februar?
    **Antwort:** Ja, die Leistung erlischt erst mit dem Ende des Sterbemonats, also am 28. Februar 2030 (§ 3 Abs 1). -/
theorem frage_contergan_sterbemonat :
    letzterLeistungstag ⟨2030, 2, 14⟩ = ⟨2030, 2, 28⟩ := by decide

/-! ## Tuberkulose -/

open TBG.Tuberkulose in
/-- **Frage:** Mein Arzt behandelt mich 2027 wegen eines Verdachts auf Tuberkulose, ich komme zur weiteren Abklärung. Muss er mich
    melden?
    **Antwort:** Ja, nach § 11 Abs 1 TBG meldet der behandelnde Arzt Sie der Bezirksverwaltungsbehörde. Eine Meldung nach § 3 Z 2
    ist es nicht: Diese setzt voraus, dass man sich der Abklärung entzieht. -/
theorem frage_tbc_verdacht_ohne_entzug :
    behandlerMeldet ⟨2027, 3, 1⟩ false true false = .ja ∧
    meldepflichtig ⟨false, true, false, false, false⟩ = false := by decide

open TBG.Tuberkulose in
/-- **Frage:** Im Labor wurde ein Tuberkuloseerreger nachgewiesen, ohne dass jemand Krankheitszeichen hat. Ist das zu melden?
    **Antwort:** Ja, der positive Nachweis eines Erregers ist allein meldepflichtig (§ 3 Z 4 TBG). -/
theorem frage_tbc_erreger_allein :
    meldepflichtig { erkrankung := false, verdacht := false, entzieht := false,
                     todesfallMitErkrankung := false, erregerNachweis := true } = true := by
  decide

/-! ## Meldefrist bei Tuberkulose -/

open TBG.Meldeverordnung in
/-- **Frage:** Die Diagnose wurde am Mittwoch, 10. Juni 2026, gestellt. Ist eine Meldung am Montag, 15. Juni 2026, noch rechtzeitig?
    **Antwort:** Ja. Die drei Tage enden rechnerisch am Samstag, 13. Juni; das Ende rückt auf Montag, den 15. Juni (§ 1 Abs 1
    TBG-MeldeV; Art 5 EuFrÜb als Lesart). -/
theorem frage_tbc_meldung_wochenende :
    meldung ⟨2026, 6, 10⟩ ⟨2026, 6, 15⟩ = .ja := by decide

/-! ## AIDS -/

open AIDSG in
/-- **Frage:** Ich bin HIV-positiv, habe aber keine AIDS-Erkrankung. Muss mein Arzt das der Behörde melden?
    **Antwort:** Nein. Meldepflichtig ist nur die manifeste Erkrankung an AIDS (§ 2 Abs 1 Z 1 AIDS-Gesetz 1993). -/
theorem frage_aids_nur_manifest :
    meldepflichtig .hivOhneAids = false := rfl

open AIDSG in
/-- **Frage:** Ein angestellter Arzt im Spital stellt bei einer Patientin AIDS fest. Muss er selbst die Meldung machen?
    **Antwort:** Nein, nach dem Wortlaut meldet in Krankenanstalten der ärztliche Leiter (§ 2 Abs 2 Z 2 AIDS-Gesetz 1993). -/
theorem frage_aids_spitalsarzt :
    meldeberechtigtePflicht .angestellterArzt = false := rfl

open AIDSG in
/-- **Frage:** Ich arbeite gewerbsmäßig im Bereich sexueller Dienstleistungen. Meine letzte Untersuchung war am 1. März 2027. Ist
    die Untersuchung am 2. Juni 2027 noch rechtzeitig?
    **Antwort:** Nein. Die nächste Untersuchung ist spätestens drei Monate nach der letzten fällig, hier am 1. Juni 2027 (§ 4 Abs 2
    AIDS-Gesetz 1993; die Frist als Höchstabstand gelesen). -/
theorem frage_aids_untersuchung_spaet :
    untersuchungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by decide

open AIDSG in
/-- **Frage:** Ich bin zum zweiten Mal innerhalb von drei Jahren wegen Verstoßes gegen § 9 Abs 1 bestraft worden. Droht mir beim dritten Mal
    Freiheitsstrafe?
    **Antwort:** Ja, wenn auch beim dritten Verstoß beide früheren Bestrafungen innerhalb der letzten drei Jahre liegen: dann droht Freiheitsstrafe bis zu sechs Wochen oder Geldstrafe bis 7 260 Euro (§ 9 Abs 2 AIDS-Gesetz 1993). -/
theorem frage_aids_dritter_verstoss :
    strafrahmenAbs1 2 = .freiheitOderGeld 6 726000 := by decide

/-! ## Geschlechtskrankheiten -/

open GeschlKG in
/-- **Frage:** Ich bin nicht krankenversichert und mittellos. Zahlt nach dem Gesetz der Fürsorgeverband
    die Behandlung einer anzeigepflichtigen Geschlechtskrankheit?
    **Antwort:** Ja, nach dem Wortlaut der örtlich zuständige Fürsorgeverband (§ 10 Abs 1 GeschlKG). Das ist eine Einrichtung aus der
    Zeit des Gesetzes von 1945; wer heute an ihre Stelle tritt, sagt das Modell nicht. -/
theorem frage_gkg_mittellos :
    kostentraeger true false true = .fuersorgeverband := rfl

open GeschlKG in
/-- **Frage:** Ich bin als Angehöriger krankenversichert. Die Kasse lehnt eine Leistung im Einzelfall ab. Muss sie trotzdem die
    Kosten der Behandlung übernehmen?
    **Antwort:** Ja, der Sozialversicherungsträger trägt die Kosten, auch wenn im Einzelfall kein Anspruch besteht (§ 10 Abs 2 GeschlKG;
    die Krankheit muss anzeigepflichtig sein). -/
theorem frage_gkg_versichert_angehoerig :
    kostentraeger true true false = .sozialversicherung := by decide

open GeschlKG in
/-- **Frage:** Ich wurde am 1. Oktober 2026 mit einer Geschlechtskrankheit aus dem Bundesheer entlassen. Der Nachweis einer Behandlung kommt am 16. Oktober. Reicht das?
    **Antwort:** Nein. Die Frist von zwei Wochen endete am 15. Oktober; danach erstattet die Militärbehörde Anzeige an die
    Sanitätsbehörde (§ 7 GeschlKG). -/
theorem frage_gkg_militaer_spaet :
    militaerNachweisRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 16⟩ = .nein := by decide

end AustrianLawLean.Fragen.Seuchen
