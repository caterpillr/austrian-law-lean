import AustrianLawLean.KFG.Beleuchtung
import AustrianLawLean.StVO.Aufstellen
import AustrianLawLean.StVO.BesondereAnlagen
import AustrianLawLean.StVO.Bodenmarkierungen
import AustrianLawLean.StVO.Einsatzfahrzeug
import AustrianLawLean.StVO.Fahrmanoever
import AustrianLawLean.StVO.Geltungsbereich
import AustrianLawLean.StVO.Vorrangverzicht

/-!
# Fragen: Verkehrsregeln im Alltag

Beispielfragen zu den Fahrregeln der StVO (§§ 1 bis 26a). Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verkehrsregeln

open AustrianLawLean.Grundlagen.Wertung.Wertung

open StVO.Geltungsbereich in
/-- **Frage:** Gilt die Straßenverkehrsordnung auch auf einer Privatstraße? **Antwort:** Ja, wenn alle sie frei benützen können. Wem der Grund gehört, ist in Österreich egal, und eine Tafel wie „Privatstraße“ oder „Nur für Anrainer“ ändert daran nichts. Auf einem abgesperrten Gelände gelten die Regeln, soweit der Betreiber oder ein anderes Gesetz nichts anderes bestimmt. Die Verkehrspolizei darf dort aber nicht nach der Straßenverkehrsordnung einschreiten. -/
theorem frage_verkehr_privatstrasse :
    oeffentlicherVerkehr ja [.privateigentum, .tafelPrivatstrasse, .nurFuerBestimmteGruppen] = ja ∧ geltung ja true = .unmittelbar ∧ geltung nein false = .soweitNichtsAnderes ∧
    geltung nein true = .verdraengt ∧ behoerdenbefugnis nein false = nein := by decide

open StVO.BesondereAnlagen in
/-- **Frage:** Dürfen Sie mit dem Rad auf dem Gehsteig fahren, wenn dort niemand geht? **Antwort:** Nein. In Österreich dürfen Sie den Gehsteig mit dem Rad nur überqueren, und zwar an einer dafür vorgesehenen Stelle und ohne jemanden zu gefährden oder zu behindern. Kleine Kinderräder, die höchstens 5 km/h schaffen und deren Felgen höchstens 30 cm messen, gelten nicht als Fahrzeug und fallen nicht unter das Verbot. -/
theorem frage_verkehr_gehsteig :
    benuetzungVerboten .gehsteig true laengsfahrt = ja ∧ benuetzungVerboten .gehsteig true { laengsfahrt with ueberqueren := true, vorgeseheneStelle := true } = nein ∧
    benuetzungVerboten .gehsteig true { laengsfahrt with ueberqueren := true, vorgeseheneStelle := true, gefaehrdetOderBehindert := ja } = ja ∧
    StVO.Geltungsbereich.istFahrzeug ⟨2026, 12, 26⟩ (.spielzeug 300 5) = nein := by decide

open StVO.Bodenmarkierungen in
/-- **Frage:** Sie stehen irrtümlich auf dem Fahrstreifen mit dem Pfeil nach links. Dürfen Sie trotzdem geradeaus weiterfahren? **Antwort:** Nein. In Österreich müssen Sie dorthin fahren, wohin der Pfeil zeigt, auch wenn Sie sich falsch eingeordnet haben. Eine Ausnahme gibt es nur für Fahrräder und Linienbusse, und nur, wenn ein Hinweiszeichen sie erlaubt. -/
theorem frage_verkehr_pfeil :
    weiterfahrtErlaubt [.links] .geradeaus false false = false ∧ weiterfahrtErlaubt [.links] .geradeaus false true = false ∧ weiterfahrtErlaubt [.links] .links false false = true ∧
    weiterfahrtErlaubt [.links] .geradeaus true true = true ∧ weiterfahrtErlaubt [.links] .geradeaus true false = false := by decide

open StVO.Fahrmanoever in
/-- **Frage:** Dürfen Sie im Ort auf einer Vorrangstraße umkehren? **Antwort:** Nein, außer an einer geregelten Kreuzung, also mit einer Ampel, die nicht bloß gelb blinkt, oder mit einem Verkehrspolizisten. Auch dort dürfen Sie in Österreich niemanden gefährden oder behindern, und es darf kein anderes Verbot gelten, etwa bei starkem Verkehr, an engen Stellen oder durch Pfeile auf der Fahrbahn. -/
theorem frage_verkehr_umkehren :
    Umkehren.erlaubt { freieStrasse with vorrangstrasse := true } = nein ∧ Umkehren.erlaubt { freieStrasse with vorrangstrasse := true, geregelteKreuzung := true } = ja ∧
    Umkehren.erlaubt { freieStrasse with vorrangstrasse := true, geregelteKreuzung := true, gefaehrdetOderBehindert := ja } = nein ∧
    Umkehren.erlaubt { freieStrasse with vorrangstrasse := true, geregelteKreuzung := true, starkerVerkehr := ja } = nein ∧
    Umkehren.erlaubt { freieStrasse with vorrangstrasse := true, geregelteKreuzung := true, andereBestimmung := true } = nein ∧
    StVO.Geltungsbereich.geregelteKreuzung .lichtzeichen = true ∧ StVO.Geltungsbereich.geregelteKreuzung .verkehrsposten = true ∧
    StVO.Geltungsbereich.geregelteKreuzung .gelbBlinkend = false := by decide

open StVO.Fahrmanoever in
/-- **Frage:** Ist es strafbar, andere mit der Lichthupe vor einer Radarkontrolle zu warnen? **Antwort:** Nein, nach der österreichischen Straßenverkehrsordnung nicht, solange Sie niemanden blenden. Das hat der Verwaltungsgerichtshof 2006 entschieden. Nach dem Kraftfahrgesetz dürfen Sie aber nur kurz blinken. Blendet das den Gegenverkehr, ist es im Ort und bei Dunkelheit auch danach verboten. Unnötiges Hupen ist ebenfalls verboten. -/
theorem frage_verkehr_lichthupe :
    warnzeichenVerboten .blinkzeichen nein none nein = nein ∧ warnzeichenVerboten .blinkzeichen nein none ja = ja ∧ warnzeichenVerboten .hupe nein none nein = ja ∧
    KFG.Beleuchtung.lichthupe KFG.Beleuchtung.tagsStadt ja = ja ∧ KFG.Beleuchtung.lichthupe KFG.Beleuchtung.tagsStadt nein = nein ∧
    KFG.Beleuchtung.lichthupe { KFG.Beleuchtung.tagsStadt with ruecksicht := some .gegenverkehr } ja = nein ∧ KFG.Beleuchtung.lichthupe { KFG.Beleuchtung.nachtsFreiland with ruecksicht := some .gegenverkehr } ja = nein := by decide

open StVO.Vorrangverzicht in
/-- **Frage:** Ein Auto mit Vorrang bleibt vor der Kreuzung stehen. Dürfen Sie fahren? **Antwort:** Ja, denn wer stehen bleibt, verzichtet in Österreich auf den Vorrang, egal warum er hält. Er muss aber noch stehen, wenn Sie ihn sehen; langsamer werden genügt nicht. Der Verzicht gilt nur für dieses eine Auto. Kommt noch jemand mit Vorrang, müssen Sie weiter warten. Für eine Straßenbahn in der Haltestelle gilt das nicht. -/
theorem frage_verkehr_verzicht :
    Zeichen.verzicht .bleibtStehen = true ∧ Zeichen.verzicht .undeutlich = false ∧ Zeichen.verzicht .faehrtSchonWieder = false ∧ alleVerzichten [.bleibtStehen, .nichts] = false ∧
    Zeichen.verzicht .schienenfahrzeugInHaltestelle = false := by decide

open StVO.Einsatzfahrzeug in
/-- **Frage:** Sie haben Grün, und von der Seite kommt ein Rettungsauto mit Blaulicht. Wer hat Vorrang? **Antwort:** An der Ampel haben Sie bei Grün auch gegenüber dem Rettungsauto Vorrang. Es muss bei Rot anhalten und darf erst fahren, wenn es niemanden gefährdet. Sobald Sie es bemerken können, müssen Sie ihm in Österreich aber Platz machen. Tun Sie das nicht, verstoßen Sie gegen das Gesetz, obwohl Sie Grün haben. -/
theorem frage_verkehr_blaulicht :
    vorrangVorQuerverkehr true true = false ∧ darfHinwegsetzen .rotesLicht fahrt = nein ∧
    darfHinwegsetzen .rotesLicht { fahrt with angehalten := true, ueberzeugt := true } = ja ∧ abs5Verboten .nichtPlatzMachen = true := by decide

open StVO.Einsatzfahrzeug in
/-- **Frage:** Darf ein Paketdienst im Halteverbot stehen, während er zustellt? **Antwort:** Ja, wenn es für die Zustellung nötig ist und den übrigen Verkehr nicht wesentlich stört. Das gilt in Österreich für Post- und Paketdienste und für Firmen, die in ihrem Auftrag fahren. Wer nur eigene Waren ausliefert, etwa ein Möbelhaus, hat dieses Recht nicht. -/
theorem frage_verkehr_paketdienst :
    abs4Befreit .postPaketTelekom true ja nein = ja ∧ abs4Befreit .imAuftrag true ja nein = ja ∧ abs4Befreit .postPaketTelekom true ja ja = nein ∧
    abs4Befreit .postPaketTelekom false ja nein = nein ∧ abs4Befreit .andere true ja nein = nein := by decide

open StVO.Aufstellen in
/-- **Frage:** Dürfen Sie Ihren Anhänger ohne Auto auf der Straße abstellen? **Antwort:** Nein, grundsätzlich auch dann nicht, wenn dort Parken erlaubt ist. Auf der Fahrbahn darf er in Österreich nur stehen, während Sie ihn be- oder entladen. Danach darf er dort nur bleiben, wenn Sie ihn nicht sofort entfernen können, das Entfernen wirtschaftlich unzumutbar wäre oder ein anderer wichtiger Grund vorliegt. Haben Sie gar nicht geladen, ist auch das nicht sicher. -/
theorem frage_verkehr_anhaenger :
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, nein, nein, nein⟩ = nein ∧ aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug true ⟨true, nein, nein, nein⟩ = ja ∧
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, ja, nein, nein⟩ = ja ∧ aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, nein, ja, nein⟩ = ja ∧
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, nein, nein, ja⟩ = ja ∧
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨false, nein, nein, ja⟩ = offen := by decide

end AustrianLawLean.Fragen.Verkehrsregeln
