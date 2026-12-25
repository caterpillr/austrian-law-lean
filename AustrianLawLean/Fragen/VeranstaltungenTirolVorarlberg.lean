import AustrianLawLean.TirVAG.Veranstalter
import AustrianLawLean.TirVAG.Untersagung
import AustrianLawLean.TirVAG.Betriebsanlage
import AustrianLawLean.TirVAG.Filmalter
import AustrianLawLean.VbgVAG.Pflichten

/-!
# Fragen: Veranstalterpflichten in Tirol und Vorarlberg

Beispielfragen an `TirVAG.Veranstalter`, `TirVAG.Untersagung`, `TirVAG.Betriebsanlage`, `TirVAG.Filmalter` und `VbgVAG.Pflichten`.
Die Antworten gelten im Modell (Tatsachen als Eingaben, Lesarten in den Dateiköpfen) für das Jahr 2027 in den am 25. Dezember 2026
geltenden Fassungen. Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VeranstaltungenTirolVorarlberg

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Veranstalterpflichten in Tirol und Vorarlberg -/

/-- **Frage:** Sie wurden in Tirol dreimal wegen Übertretungen von Jugendschutzvorschriften bestraft. Dürfen Sie ein
    Fest anmelden?
    **Antwort:** Nein. Wer wenigstens dreimal so bestraft wurde, gilt nach dem Tiroler Veranstaltungsgesetz
    jedenfalls als nicht verlässlich. Vorausgesetzt ist, dass alle drei Strafen noch zählen; ob eine schon getilgt
    ist, ist hier nicht geprüft. Für Straßenmusik gilt diese Voraussetzung nicht. -/
theorem frage_tirol_dreimal_bestraft :
    TirVAG.Veranstalter.darfAnmelden TirVAG.Veranstalter.beispielTag
      { TirVAG.Veranstalter.musterPerson with strafenVorschriften := 3 } false false = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind 17 und wollen in Tirol Straßenmusik machen. Dürfen Sie das selbst anmelden?
    **Antwort:** Ja, wenn Sie die Veranstaltung überblicken und entsprechend handeln können. Für Straßenmusik
    verlangt das Tiroler Veranstaltungsgesetz weder Volljährigkeit noch Verlässlichkeit. Die Anmeldefrist und die
    übrigen Vorschriften bleiben. -/
theorem frage_tirol_strassenmusik_minderjaehrig :
    TirVAG.Veranstalter.darfAnmelden TirVAG.Veranstalter.beispielTag
      { TirVAG.Veranstalter.musterPerson with volljaehrig := false } false true = some .ja := by
  decide +kernel

/-- **Frage:** Zu Ihrem Konzert in Tirol werden 3.500 Besucher gleichzeitig erwartet. Muss die Behörde einen
    Ordnerdienst vorschreiben?
    **Antwort:** Ja. Nach dem Tiroler Veranstaltungsgesetz ist das bei mehr als 3.000 gleichzeitig erwarteten
    Besuchern Pflicht. -/
theorem frage_tirol_ordnerdienst :
    TirVAG.Veranstalter.ordnerdienstVorzuschreiben TirVAG.Veranstalter.beispielTag 3500 .nein .nein = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben Ihre Veranstaltung in Tirol zu spät angemeldet, die Behörde kann sie aber noch prüfen. Muss
    sie die Veranstaltung deshalb verbieten?
    **Antwort:** Nein. Wegen der Verspätung wird nur verboten, wenn die Behörde die Voraussetzungen nicht mehr
    ausreichend beurteilen kann. So hat es das Landesverwaltungsgericht Tirol gesehen. Andere Verbotsgründe bleiben. -/
theorem frage_tirol_verspaetet :
    TirVAG.Untersagung.mussUntersagen TirVAG.Untersagung.beispielBeginn
      { TirVAG.Untersagung.musterAnmeldung with rechtzeitig := .nein } = some .nein := by
  decide +kernel

/-- **Frage:** Ihre GmbH meldet in Tirol ein Fest an, aber Ihr Geschäftsführer ist nicht verlässlich. Muss die
    Behörde das Fest verbieten?
    **Antwort:** Das ist offen. Die Regel für Geschäftsführer steht seit 2025 in einem neuen Absatz des Tiroler
    Veranstaltungsgesetzes, auf den die Vorschrift über das Verbot nicht verweist. Dass die GmbH die Voraussetzung
    nicht erfüllt, bleibt. -/
theorem frage_tirol_geschaeftsfuehrer :
    TirVAG.Untersagung.mussUntersagen TirVAG.Untersagung.beispielBeginn
      { TirVAG.Untersagung.musterAnmeldung with juristischePerson := .nein } = some .offen := by
  decide +kernel

/-- **Frage:** Sie haben in Tirol eine ständige Veranstaltung angemeldet und seit dem 15. Juni 2025 nicht mehr
    durchgeführt. Besteht Ihre Berechtigung am 16. Juni 2027 noch?
    **Antwort:** Nein. Sie ist erloschen, weil sie mehr als zwei Jahre nicht genutzt wurde (Tiroler
    Veranstaltungsgesetz). Am 15. Juni 2027 bestand sie noch. -/
theorem frage_tirol_staendig :
    TirVAG.Untersagung.erloschen { jahr := 2027, monat := 6, tag := 16 } (.staendig { jahr := 2025, monat := 6, tag := 15 })
      = some .ja := by
  decide +kernel

/-- **Frage:** Ihr Kind ist 9, und ein Film ist in Tirol ab 12 freigegeben. Darf es mit Ihnen ins Kino?
    **Antwort:** Das ist offen. Das Tiroler Veranstaltungsgesetz erlaubt begleiteten Kindern Filme mit höchstens
    drei Jahre höherer Altersstufe, sagt aber nicht, höher als was. Zählt man ab dem Alter, darf es mit; zählt man
    ab seiner Stufe 6, nicht. Ab 10 Jahren darf es jedenfalls mit. -/
theorem frage_tirol_kino_begleitet :
    TirVAG.Filmalter.besuchErlaubt (some 12) none { jahr := 2018, monat := 6, tag := 15 } TirVAG.Filmalter.beispielTag .ja true
      = some .offen := by
  decide +kernel

/-- **Frage:** Ein Film hat keine Altersfreigabe. Darf Ihr 15-jähriger Sohn ihn in Tirol mit Ihnen sehen?
    **Antwort:** Nein. Ohne Freigabe dürfen ihn nach dem Tiroler Veranstaltungsgesetz erst Personen ab 16 sehen. Die
    Begleitung ändert daran nichts, weil sie nur bei Freigaben bis 14 hilft. -/
theorem frage_tirol_kino_ohne_freigabe :
    TirVAG.Filmalter.besuchErlaubt none none { jahr := 2011, monat := 6, tag := 16 } TirVAG.Filmalter.beispielTag .nein true
      = some .nein := by
  decide +kernel

/-- **Frage:** Eine Überprüfung in Tirol hat ergeben, dass Ihre Anlage erheblich beeinträchtigt ist, und Sie haben
    sie außer Betrieb genommen und den Mangel selbst behoben. Dürfen Sie sofort wieder aufsperren?
    **Antwort:** Nein. Nach dem Tiroler Veranstaltungsgesetz ist erst eine neue Überprüfung durch eine befugte
    Stelle nötig. -/
theorem frage_tirol_wiederinbetriebnahme :
    TirVAG.Betriebsanlage.wiederInbetriebnahme TirVAG.Betriebsanlage.beispielTag true true false = some false := by
  decide +kernel

/-- **Frage:** Sie planen in Vorarlberg ein Fest, für das keine Bewilligung nötig ist, und eine erhebliche Gefahr
    ist zu befürchten, die sich durch Auflagen nicht beheben lässt. Muss die Gemeinde das Fest verbieten?
    **Antwort:** Ja. Wenn Anordnungen nicht ausreichen, muss die Gemeinde die Veranstaltung nach dem Vorarlberger
    Veranstaltungsgesetz untersagen. Reichen Anordnungen aus, erlässt sie diese. -/
theorem frage_vorarlberg_untersagung :
    VbgVAG.Pflichten.massnahme VbgVAG.Pflichten.beispielTag
      { VbgVAG.Pflichten.musterLage with befuerchtet := .ja, anordnungenGenuegen := .nein } = some .mussUntersagen := by
  decide +kernel

/-- **Frage:** Sie haben in Vorarlberg die Auflagen Ihrer Veranstaltungsbewilligung mehrmals missachtet. Ist die
    Bewilligung zu widerrufen?
    **Antwort:** Ja. Nach dem Vorarlberger Veranstaltungsgesetz ist sie bei wiederholter Missachtung von Auflagen zu
    widerrufen. -/
theorem frage_vorarlberg_veranstaltung_widerruf :
    VbgVAG.Pflichten.widerrufPflicht VbgVAG.Pflichten.beispielTag .nein .nein .ja .nein = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.VeranstaltungenTirolVorarlberg
