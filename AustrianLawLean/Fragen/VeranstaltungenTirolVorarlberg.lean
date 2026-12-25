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

/-- **Frage:** Ich bin in Tirol dreimal wegen Übertretungen des Jugendschutzes bestraft worden. Gelte ich noch als verlässlich und darf
ich ein Fest anmelden?
    **Antwort:** Nein. Wer wenigstens dreimal wegen solcher Übertretungen bestraft worden ist, gilt jedenfalls als nicht verlässlich
    (§ 5 Abs 2 lit b Tiroler Veranstaltungsgesetz 2003). Vorausgesetzt ist, dass alle drei Strafen noch zählen; ob eine schon getilgt
    ist, ist hier nicht geprüft. Für Straßenmusik gilt diese Voraussetzung nicht. -/
theorem frage_tirol_dreimal_bestraft :
    TirVAG.Veranstalter.darfAnmelden TirVAG.Veranstalter.beispielTag
      { TirVAG.Veranstalter.musterPerson with strafenVorschriften := 3 } false false = some .nein := by
  decide +kernel

/-- **Frage:** Ich bin 17 und will in Tirol Straßenmusik machen. Darf ich die Veranstaltung selbst anmelden?
    **Antwort:** Ja, sofern Sie entscheidungsfähig sind: Volljährigkeit und Verlässlichkeit gelten für Straßenmusik nicht (§ 5 Abs 3).
    Anmeldefrist und übrige Vorschriften bleiben. -/
theorem frage_tirol_strassenmusik_minderjaehrig :
    TirVAG.Veranstalter.darfAnmelden TirVAG.Veranstalter.beispielTag
      { TirVAG.Veranstalter.musterPerson with volljaehrig := false } false true = some .ja := by
  decide +kernel

/-- **Frage:** Zu meinem Konzert in Tirol werden 3.500 Besucher gleichzeitig erwartet. Muss die Behörde einen Ordnerdienst
vorschreiben?
    **Antwort:** Ja: ab mehr als 3.000 Besuchern (§ 18 Abs 2 lit a). -/
theorem frage_tirol_ordnerdienst :
    TirVAG.Veranstalter.ordnerdienstVorzuschreiben TirVAG.Veranstalter.beispielTag 3500 .nein .nein = some .ja := by
  decide +kernel

/-- **Frage:** Meine Anmeldung in Tirol war verspätet, die Behörde kann das Vorhaben aber noch prüfen. Muss sie deshalb untersagen?
    **Antwort:** Nein, so das Landesverwaltungsgericht Tirol (LVwG-2022/30/1696-5): Untersagt wird wegen der Verspätung nur, wenn die
    Voraussetzungen nicht mehr hinreichend beurteilt werden können (§ 7 Abs 2 lit a). Andere Gründe bleiben unberührt. -/
theorem frage_tirol_verspaetet :
    TirVAG.Untersagung.mussUntersagen TirVAG.Untersagung.beispielBeginn
      { TirVAG.Untersagung.musterAnmeldung with rechtzeitig := .nein } = some .nein := by
  decide +kernel

/-- **Frage:** Der Geschäftsführer der GmbH, die in Tirol ein Fest anmeldet, ist nicht verlässlich. Muss die Behörde nach dem
Untersagungskatalog untersagen?
    **Antwort:** Offen: Die Voraussetzung steht seit 2025 in § 5 Abs 4, § 7 Abs 2 lit b nennt nur Abs 1 bis 3 (siehe den Befund in
    `TirVAG.Untersagung`). Dass die Gesellschaft die Voraussetzung nicht erfüllt, steht fest. -/
theorem frage_tirol_geschaeftsfuehrer :
    TirVAG.Untersagung.mussUntersagen TirVAG.Untersagung.beispielBeginn
      { TirVAG.Untersagung.musterAnmeldung with juristischePerson := .nein } = some .offen := by
  decide +kernel

/-- **Frage:** Ich habe in Tirol eine ständige Veranstaltung angemeldet und sie seit dem 15. Juni 2025 nicht mehr durchgeführt. Ist
die Berechtigung am 16. Juni 2027 erloschen?
    **Antwort:** Ja: Sie wurde durch mehr als zwei Jahre nicht ausgeübt (§ 9 Abs 1 lit c). Am 15. Juni 2027 bestand sie noch. -/
theorem frage_tirol_staendig :
    TirVAG.Untersagung.erloschen { jahr := 2027, monat := 6, tag := 16 } (.staendig { jahr := 2025, monat := 6, tag := 15 })
      = some .ja := by
  decide +kernel

/-- **Frage:** Mein Kind ist 9 und der Film ist ab 12 freigegeben. Darf es in Tirol mit mir ins Kino?
    **Antwort:** Ja: in Begleitung eines Erziehungsberechtigten, weil die Stufe nur um drei Jahre höher ist und nicht über 14 liegt
    (§ 21 Abs 2). Vorausgesetzt ist, dass es als Kind gilt. -/
theorem frage_tirol_kino_begleitet :
    TirVAG.Filmalter.besuchErlaubt (some 12) none { jahr := 2018, monat := 6, tag := 15 } TirVAG.Filmalter.beispielTag .ja true
      = some .ja := by
  decide +kernel

/-- **Frage:** Ein Film hat keine Altersfreigabe. Darf ein 15-Jähriger ihn in Tirol mit seiner Mutter sehen?
    **Antwort:** Nein: Ohne Freigabe nur ab dem vollendeten 16. Lebensjahr (§ 21 Abs 1); die Begleitung hilft nur bis zur Stufe 14
    (Abs 2). -/
theorem frage_tirol_kino_ohne_freigabe :
    TirVAG.Filmalter.besuchErlaubt none none { jahr := 2011, monat := 6, tag := 16 } TirVAG.Filmalter.beispielTag .nein true
      = some .nein := by
  decide +kernel

/-- **Frage:** Eine Überprüfung in Tirol hat einen Mangel meiner Anlage festgestellt, und ich habe ihn selbst behoben. Darf ich
sofort wieder aufsperren?
    **Antwort:** Nein: erst nach einer neuerlichen Überprüfung durch ein befugtes Organ (§ 14 Abs 2). -/
theorem frage_tirol_wiederinbetriebnahme :
    TirVAG.Betriebsanlage.wiederInbetriebnahme TirVAG.Betriebsanlage.beispielTag true true false = some false := by
  decide +kernel

/-- **Frage:** In Vorarlberg ist bei meinem bewilligungsfreien Fest eine erhebliche Gefahr zu befürchten, die sich durch Auflagen
nicht beheben lässt. Muss die Gemeinde es untersagen?
    **Antwort:** Ja (§ 3 Abs 2 Satz 1). Lässt sich die Gefahr durch Anordnungen beheben, sind diese zu erlassen (Abs 1). -/
theorem frage_vorarlberg_untersagung :
    VbgVAG.Pflichten.massnahme VbgVAG.Pflichten.beispielTag
      { VbgVAG.Pflichten.musterLage with befuerchtet := .ja, anordnungenGenuegen := .nein } = some .mussUntersagen := by
  decide +kernel

/-- **Frage:** Ich habe in Vorarlberg die Auflagen meiner Bewilligung mehrmals missachtet. Ist die Bewilligung zu widerrufen?
    **Antwort:** Ja: bei wiederholter Missachtung (§ 7 Satz 2). -/
theorem frage_vorarlberg_veranstaltung_widerruf :
    VbgVAG.Pflichten.widerrufPflicht VbgVAG.Pflichten.beispielTag .nein .nein .ja .nein = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.VeranstaltungenTirolVorarlberg
