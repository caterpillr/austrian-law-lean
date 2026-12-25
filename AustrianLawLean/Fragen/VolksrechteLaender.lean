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
/-- **Frage:** Darf die Kurzbezeichnung Ihres Kärntner Volksbegehrens vier Worte haben?
**Antwort:** Nein. Höchstens drei Worte sind erlaubt. -/
theorem frage_kaernten_kurzbezeichnung :
    kurzbezeichnungZulaessig 4 = false ∧ kurzbezeichnungZulaessig 3 = true := by
  decide

open KtnVbegG.Eintragung in
/-- **Frage:** Sie haben in Kärnten für ein Volksbegehren eine Unterstützungserklärung abgegeben. Dürfen Sie sich im Eintragungszeitraum
noch einmal eintragen?
**Antwort:** Nein. Ihre Unterstützungserklärung zählt schon als Eintragung. -/
theorem frage_kaernten_nochmals :
    berechtigt ⟨2027, 3, 1⟩ ⟨true, true, true, false, true⟩ = some false := by
  decide +kernel

open KtnVbegG.Eintragung in
/-- **Frage:** Können Sie sich am letzten Tag des Kärntner Eintragungszeitraums genau um 20 Uhr noch online eintragen?
**Antwort:** Offen. Ob diese Minute noch zählt, sagt das Gesetz nicht. Um 19.59 Uhr geht es noch, um 20.01 Uhr nicht mehr. -/
theorem frage_kaernten_online :
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1200 false = .offen ∧
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1199 false = .ja ∧
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1201 false = .nein := by
  decide +kernel

open KtnVbegG.Ergebnis in
/-- **Frage:** Reichen in Kärnten 7 499 Unterstützer und Eingetragene zusammen für ein Volksbegehren?
**Antwort:** Nein. Es braucht 7 500. -/
theorem frage_kaernten_ergebnis :
    liegtVor ⟨2027, 3, 1⟩ 7499 = some false ∧ liegtVor ⟨2027, 3, 1⟩ 7500 = some true := by
  decide +kernel

/-! ## Salzburg -/

open SbgVAVbG.Volksabstimmung in
/-- **Frage:** In Ihrem Stimmkuvert liegen bei einer Salzburger Volksabstimmung ein Zettel mit ‚ja‘ und einer mit ‚nein‘. Zählt eine
der Stimmen?
**Antwort:** Nein. Das Kuvert zählt als eine ungültige Stimme. -/
theorem frage_salzburg_kuvert :
    kuvert [.ja, .nein] = .ungueltig := by
  decide

open SbgVAVbG.Volksabstimmung in
/-- **Frage:** Bei einer Salzburger Volksabstimmung über einen Gesetzesbeschluss steht es unentschieden. Wird das Gesetz
kundgemacht?
**Antwort:** Nein. Dafür braucht es mehr Ja- als Nein-Stimmen. -/
theorem frage_salzburg_gleichstand :
    wirkung ⟨2027, 6, 6⟩ .gesetzesbeschluss ⟨100, 100, 0, 0, 0⟩ = some .keineKundmachung := by
  decide +kernel

open SbgVAVbG.Antrag in
/-- **Frage:** Ihrem Salzburger Volksbegehren fehlen gültige Unterstützungserklärungen. Sie reichen sie nach. Rettet das den Antrag?
**Antwort:** Nein, nach der hier gewählten Auslegung. Ein Mangel bei den Unterstützungserklärungen lässt sich nicht beheben. -/
theorem frage_salzburg_verbesserung :
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨false, true, true, true⟩] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [] = some .ja := by
  decide +kernel

/-! ## Wien -/

open WrVbegG.Antrag in
/-- **Frage:** Sie unterschreiben eine Wiener Volksbegehrenserklärung persönlich beim Magistrat, haben aber keinen Lichtbildausweis
dabei. Bekommen Sie die Bestätigung?
**Antwort:** Nein, nach der hier gewählten Auslegung. Beim persönlichen Erscheinen ist der Nachweis mit Lichtbildausweis verlangt. -/
theorem frage_wien_ausweis :
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with lichtbildausweis := false } = some .verweigern := by
  decide +kernel

open WrVbegG.Antrag in
/-- **Frage:** Sie stehen noch nicht in der Wiener Wählerevidenz, legen aber beim Unterschreiben Belege für Ihre Eintragung vor. Bekommen
Sie eine Bestätigung?
**Antwort:** Ja, aber nur gleichzeitig mit Ihrer Eintragung. Die übrigen Voraussetzungen müssen erfüllt sein. -/
theorem frage_wien_eintragung :
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with inEvidenz := false, belegeVorgelegt := true } = some .bestaetigenMitEintragung := by
  decide +kernel

end AustrianLawLean.Fragen.VolksrechteLaender
