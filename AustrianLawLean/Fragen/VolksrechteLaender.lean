import AustrianLawLean.KtnVbegG.Anmeldung
import AustrianLawLean.KtnVbegG.Eintragung
import AustrianLawLean.KtnVbegG.Ergebnis
import AustrianLawLean.SbgVAVbG.Antrag
import AustrianLawLean.SbgVAVbG.Volksabstimmung
import AustrianLawLean.WrVbegG.Antrag

/-!
# Fragen: Volksrechte in Kärnten, Salzburg und Wien (Anmeldung, Eintragung, Stimmzettel, Antrag)

Beispielfragen an die Module `KtnVbegG.Anmeldung`, `KtnVbegG.Eintragung`, `KtnVbegG.Ergebnis`, `SbgVAVbG.Antrag`, `SbgVAVbG.Volksabstimmung`
und `WrVbegG.Antrag`. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksrechteLaender

open AustrianLawLean.Grundlagen

/-! ## Kärnten -/

open KtnVbegG.Anmeldung in
/-- **Frage:** Darf die Kurzbezeichnung meines Kärntner Volksbegehrens vier Worte haben?
    **Antwort:** Nein, höchstens drei (§ 3 Abs 2 Z 2 Kärntner K-VbegG 2023); drei sind zulässig. -/
theorem frage_kaernten_kurzbezeichnung :
    kurzbezeichnungZulaessig 4 = false ∧ kurzbezeichnungZulaessig 3 = true := by
  decide

open KtnVbegG.Eintragung in
/-- **Frage:** Ich habe in Kärnten für ein Volksbegehren eine Unterstützungserklärung abgegeben. Darf ich mich im Eintragungszeitraum noch einmal
    eintragen?
    **Antwort:** Nein. Die Unterstützungserklärung gilt als Eintragung (§ 6 Abs 5 und § 10 Abs 2 Kärntner K-VbegG 2023); im Beispiel mit einem
    Einleitungsantrag am 1. März 2027. -/
theorem frage_kaernten_nochmals :
    berechtigt ⟨2027, 3, 1⟩ ⟨true, true, true, false, true⟩ = some false := by
  decide +kernel

open KtnVbegG.Eintragung in
/-- **Frage:** Kann ich mich am letzten Tag des Kärntner Eintragungszeitraums um 20.00 Uhr noch online eintragen?
    **Antwort:** Offen: § 12 Abs 1 Z 1 Kärntner K-VbegG 2023 sagt „bis um 20 Uhr“, § 8 Abs 4 deaktiviert die Möglichkeit „um 20 Uhr“. Um 19.59 Uhr geht
    es noch, um 20.01 Uhr nicht mehr. -/
theorem frage_kaernten_online :
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1200 false = .offen ∧
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1199 false = .ja ∧
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1201 false = .nein := by
  decide +kernel

open KtnVbegG.Ergebnis in
/-- **Frage:** Reichen in Kärnten insgesamt 7 499 Personen (Unterstützer und Eingetragene zusammen) für ein Volksbegehren?
    **Antwort:** Nein, es braucht 7 500 (§ 15 Abs 2 Kärntner K-VbegG 2023 mit Art 31 Abs 2 K-LVG); mit 7 500 liegt eines vor. -/
theorem frage_kaernten_ergebnis :
    liegtVor ⟨2027, 3, 1⟩ 7499 = some false ∧ liegtVor ⟨2027, 3, 1⟩ 7500 = some true := by
  decide +kernel

/-! ## Salzburg -/

open SbgVAVbG.Volksabstimmung in
/-- **Frage:** In meinem Stimmkuvert liegen bei einer Salzburger Volksabstimmung ein Zettel mit ‚ja‘ und einer mit ‚nein‘. Zählt eine der
    Stimmen?
    **Antwort:** Nein, das Kuvert zählt als ein ungültiger Stimmzettel (§ 12 Abs 2 Salzburger VAVbG). -/
theorem frage_salzburg_kuvert :
    kuvert [.ja, .nein] = .ungueltig := by
  decide

open SbgVAVbG.Volksabstimmung in
/-- **Frage:** Bei einer Salzburger Volksabstimmung über einen Gesetzesbeschluss steht es unentschieden. Wird das Gesetz trotzdem kundgemacht?
    **Antwort:** Nein, die Kundmachung unterbleibt, weil die Frage nicht überwiegend bejaht wurde (§ 17 Abs 1 Salzburger VAVbG). -/
theorem frage_salzburg_gleichstand :
    wirkung ⟨2027, 6, 6⟩ .gesetzesbeschluss ⟨100, 100, 0, 0, 0⟩ = some .keineKundmachung := by
  decide +kernel

open SbgVAVbG.Antrag in
/-- **Frage:** Kann ich bei einem Salzburger Volksbegehren nachträglich fehlende Unterstützungserklärungen als Mangel beheben?
    **Antwort:** Nein. Ein Mangel, der die Unterstützungserklärungen betrifft, ist nicht behebbar (§ 19 Abs 1 Salzburger VAVbG); nachgereichte Erklärungen heilen
    den Mangel nicht. Im Beispiel ist derselbe Antrag ohne diesen Mangel ein Volksbegehren, mit ihm nicht. -/
theorem frage_salzburg_verbesserung :
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨false, true, true, true⟩] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [] = some .ja := by
  decide +kernel

/-! ## Wien -/

open WrVbegG.Antrag in
/-- **Frage:** Schadet es in Wien, wenn dem Gesetzentwurf meines Volksbegehrens die Promulgations- und Vollzugsklausel fehlen?
    **Antwort:** Nein, das ist unbeachtlich (§ 5 Wiener WVBegG). -/
theorem frage_wien_klausel :
    antragVollstaendig beispielAntrag = true ∧ antragVollstaendig { beispielAntrag with klauseln := true } = true := by
  decide

open WrVbegG.Antrag in
/-- **Frage:** Ich unterschreibe eine Wiener Volksbegehrenserklärung persönlich beim Magistrat, habe aber keinen Lichtbildausweis dabei. Bekomme
    ich die Bestätigung?
    **Antwort:** Nein (Lesart: § 7 Abs 1 Satz 3 Wiener WVBegG verlangt beim persönlichen Erscheinen den Nachweis mit Lichtbildausweis). -/
theorem frage_wien_ausweis :
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with lichtbildausweis := false } = some .verweigern := by
  decide +kernel

open WrVbegG.Antrag in
/-- **Frage:** Ich bin noch nicht in der Wiener Wählerevidenz eingetragen, lege aber beim Unterschreiben die Belege für die Eintragung vor.
    Bekomme ich eine Bestätigung?
    **Antwort:** Ja, wenn die Belege zur Eintragung führen und die übrigen Voraussetzungen erfüllt sind, und nur gleichzeitig mit der
    Eintragung in die Wählerevidenz (§ 8 Abs 2 Wiener WVBegG). -/
theorem frage_wien_eintragung :
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with inEvidenz := false, belegeVorgelegt := true } = some .bestaetigenMitEintragung := by
  decide +kernel

end AustrianLawLean.Fragen.VolksrechteLaender
