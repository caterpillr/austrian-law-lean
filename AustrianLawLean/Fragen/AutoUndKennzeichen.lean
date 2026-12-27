import AustrianLawLean.KFG.Probefahrten
import AustrianLawLean.KFG.Ueberstellung
import AustrianLawLean.KFG.Kennzeichentafeln
import AustrianLawLean.KFG.Meldungen
import AustrianLawLean.KFG.Zulassungsevidenz
import AustrianLawLean.KFG.Zulassungsschein
import AustrianLawLean.KFG.Abmeldung
import AustrianLawLean.KFG.Verwendung
import AustrianLawLean.KFG.Zulassungskosten

/-!
# Fragen: Auto abmelden, Kennzeichen, Probefahrt

Alltagsfragen zu den §§ 36 bis 52 KFG in Österreich. Die Antworten gelten im Modell (siehe Dateikopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AutoUndKennzeichen

open AustrianLawLean.KFG

open Verwendung in
/-- **Frage:** Mein Auto ist abgemeldet. Darf ich es in Österreich auf der Straße stehen lassen?
    **Antwort:** Nein, nicht auf einer Straße mit öffentlichem Verkehr. Dort zählt Parken wie Fahren (§ 36 KFG). In einer abgeschlossenen Garage oder einem abgesperrten Hof darf das Auto stehen. Bei einer privaten Fläche, auf der vielleicht auch andere fahren dürfen, kommt es auf den Einzelfall an. -/
theorem frage_abgemeldetes_auto_parken :
    erlaubt .parken .oeffentlicheStrasse { meinAuto with status := .keine } = .nein ∧ erlaubt .fahren .oeffentlicheStrasse { meinAuto with status := .keine } = .nein ∧
    erlaubt .parken .abgeschlossenerPrivatgrund { meinAuto with status := .keine } = .ja ∧ erlaubt .parken .unklar { meinAuto with status := .keine } = .offen := by decide

open Abmeldung in
/-- **Frage:** Ich habe mein Auto in Österreich am 10. März 2027 verkauft und übergeben. Reicht es, wenn ich es am nächsten Tag abmelde?
    **Antwort:** Nein, das ist zu spät. Sie müssen das Auto spätestens am Tag der Übergabe abmelden, hier am 10. März (§ 43 Abs 4 KFG, VwGH 86/03/0201). Der Käufer kann das nicht für sich erledigen, denn abmelden darf nur der Zulassungsbesitzer. Die Zulassung endet erst, wenn auch Zulassungsschein und Kennzeichentafeln abgegeben sind. -/
theorem frage_verkauft_naechster_tag_abmelden :
    rechtzeitigAbgemeldet ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = false ∧ rechtzeitigAbgemeldet ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧ darfAbmelden .kaeufer = false ∧ darfAbmelden .zulassungsbesitzer = true ∧
    zulassungErloschen true .abgeliefert .nichtAbgeliefert = false ∧ zulassungErloschen true .nichtAbgeliefert .abgeliefert = false ∧ zulassungErloschen true .abgeliefert .abgeliefert = true := by decide

open Abmeldung in
/-- **Frage:** Ich lasse mein Auto in Österreich verschrotten. Brauche ich zum Abmelden einen Verwertungsnachweis?
    **Antwort:** Ja, bei einem Pkw, einem Lkw bis 3,5 Tonnen und einem dreirädrigen Kraftfahrzeug (§ 43 Abs 1a KFG). Für ein Motorrad, auch mit drei Rädern, brauchen Sie ihn nicht. Auch wenn Sie das Auto nur verkaufen, ist keiner nötig. -/
theorem frage_verschrotten_nachweis :
    verwertungsnachweisNoetig .m1 true = true ∧ verwertungsnachweisNoetig .n1 true = true ∧ verwertungsnachweisNoetig .dreiraedrig true = true ∧ verwertungsnachweisNoetig .andere true = false ∧ verwertungsnachweisNoetig .m1 false = false := by decide

open Abmeldung in
/-- **Frage:** Mein Typenschein ist weg. Bekomme ich in Österreich ein Duplikat?
    **Antwort:** Ja, wenn Sie den Verlust glaubhaft machen. Stehen alle Daten in der Genehmigungsdatenbank und spricht nach der Abfrage nichts dagegen, macht es die Zulassungsstelle (§ 37 Abs 2c KFG). Fehlen dort Daten, ist der Aussteller des alten Dokuments zuständig. -/
theorem frage_typenschein_verloren :
    duplikat true true true = .zulassungsstelle ∧ duplikat true false true = .aussteller ∧ duplikat false true true = .keines ∧ duplikat true true false = .keines := by decide

open Kennzeichentafeln in
/-- **Frage:** Mir wurden am 5. März 2027 in Österreich die Kennzeichentafeln gestohlen. Darf ich weiterfahren?
    **Antwort:** Ja, aber nur mit einer Ersatztafel, die der echten möglichst gleicht, und nur eine Woche lang (§ 51 Abs 3 KFG). Zeigen Sie den Diebstahl sofort bei der Polizei an. Sicher erlaubt ist das bis 11. März. Beim 12. März ist nicht sicher, ob er noch zählt, danach ist es verboten. Ohne Tafel oder mit einem Zettel hinter der Scheibe dürfen Sie gar nicht fahren. -/
theorem frage_tafeln_gestohlen :
    fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 11⟩ = some .ja ∧ fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 12⟩ = some .offen ∧ fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 13⟩ = some .nein ∧
    fahrenNachVerlust .nichts ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = some .nein ∧ fahrenNachVerlust .zettel ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = some .nein ∧ Meldungen.verlustFrist = .unverzueglich := by decide +kernel

open Kennzeichentafeln in
/-- **Frage:** Ich habe am 12. November 2026 in Österreich meine Kennzeichentafeln hinterlegt. Muss ich sie irgendwann wieder abholen?
    **Antwort:** Ja, wenn Sie die Zulassung behalten wollen: spätestens am 12. November 2027 (§ 52 Abs 1 KFG). Sie können sie bis dahin auch neu hinterlegen, dann läuft wieder ein Jahr. Tun Sie nichts, ist die Zulassung ab 13. November erloschen. Eine neue Versicherungsbestätigung brauchen Sie beim Abholen nur, wenn die alte widerrufen wurde. So lesen wir das Gesetz, sein Wortlaut ist unklar. -/
theorem frage_tafeln_hinterlegt :
    zulassungAufrecht ⟨2026, 11, 12⟩ (.abgeholt ⟨2027, 11, 12⟩) ⟨2027, 11, 13⟩ = .ja ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 11, 12⟩) ⟨2028, 11, 13⟩ = .ja ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 11, 12⟩) ⟨2028, 11, 14⟩ = .nein ∧ zulassungAufrecht ⟨2026, 11, 12⟩ .nichts ⟨2027, 11, 12⟩ = .ja ∧ zulassungAufrecht ⟨2026, 11, 12⟩ .nichts ⟨2027, 11, 13⟩ = .nein ∧
    neueBestaetigungNoetig ⟨2027, 11, 12⟩ true = true ∧ neueBestaetigungNoetig ⟨2027, 11, 12⟩ false = false := by decide +kernel

open Kennzeichentafeln in
/-- **Frage:** Mein Fahrradträger verdeckt das hintere Kennzeichen. Muss ich in Österreich etwas tun?
    **Antwort:** Ja. Auf den Träger muss die hintere Kennzeichentafel oder eine rote Tafel mit demselben Kennzeichen (§ 49 Abs 8 KFG). Die rote Tafel bekommt der Zulassungsbesitzer auf Antrag, ohne die Fahrten erklären zu müssen. Bleibt das Kennzeichen sichtbar, ist nichts zu tun. -/
theorem frage_fahrradtraeger_kennzeichen :
    amFahrradtraeger true = .hintereOderRoteTafel ∧ roteTafel .traegerAmHeck false = true ∧ amFahrradtraeger false = .keineNoetig := by decide

open Kennzeichentafeln in
/-- **Frage:** Darf ich in Österreich eine Folie über mein Kennzeichen kleben?
    **Antwort:** Nein. Auf die Tafel dürfen Sie nichts kleben, und zuschneiden dürfen Sie sie auch nicht (§ 50 Abs 1 KFG). Auch eine Abdeckung davor ist verboten, wenn sie das Lesen stören kann, etwa weil sie spiegelt. Es genügt, dass sie das kann. -/
theorem frage_folie_auf_kennzeichen : verboten50 .vorrichtungKannVerdecken = .ja ∧ verboten50 .tafelAendern = .ja := by decide

open Zulassungsevidenz in
/-- **Frage:** Ein fremdes Auto steht in Österreich auf meinem Parkplatz. Sagt mir die Behörde, wem es gehört?
    **Antwort:** Ja, wenn Sie das Kennzeichen nennen und die Störung mit Unterlagen belegen (§ 47 Abs 2a KFG). Sie bekommen dann Namen und Anschrift des Zulassungsbesitzers, soweit die Datenbank das technisch zulässt. Ohne Belege oder nur mit einer Beschreibung des Autos bekommen Sie nichts. Ein Rechtsanwalt darf den Antrag für Sie stellen, ein Detektiv nicht (VwGH Ra 2025/11/0065). -/
theorem frage_halter_auf_parkplatz :
    halterauskunft parkplatz = .ja ∧ halterauskunft { parkplatz with glaubhaft := false } = .nein ∧ halterauskunft { parkplatz with angabe := .nurBeschreibung } = .nein ∧
    darfAntragStellen .rechtsanwalt = .ja ∧ darfAntragStellen .detektivFuerKunden = .nein := by decide

open Probefahrten in
/-- **Frage:** Ein Händler in Österreich gibt mir ein Auto für eine Probefahrt übers Wochenende mit. Ist das erlaubt?
    **Antwort:** Ja. Hat das Auto Probekennzeichen, darf er es Ihnen höchstens 72 Stunden überlassen, wenn es bis 3 500 kg wiegt (§ 45 Abs 1 KFG). Für schwerere Fahrzeuge ist es nicht geklärt. Der Händler muss Ihnen eine Bescheinigung über Beginn und Ende mitgeben. Parken Sie das Auto auf der Straße, muss sie gut sichtbar hinter der Windschutzscheibe liegen. -/
theorem frage_probefahrt_wochenende :
    probekennzeichenErlaubt true true (.kaufinteressent 1900 72) .ja = .ja ∧ probekennzeichenErlaubt true true (.kaufinteressent 1900 73) .ja = .nein ∧ probekennzeichenErlaubt true true (.kaufinteressent 5000 48) .ja = .offen ∧
    bescheinigung false false true true = [.beginnUndEnde] ∧ beimParken true true true = some .hinterWindschutzscheibe := by decide

open Probefahrten in
/-- **Frage:** Bekomme ich in Österreich als Privatperson ein blaues Probekennzeichen, um mein abgemeldetes Auto zu fahren?
    **Antwort:** Nein. Die Bewilligung bekommen nur bestimmte Betriebe und Sachverständige, etwa Händler und Werkstätten (§ 45 Abs 3 KFG). Nur um das Auto an einen anderen Ort zu bringen, gibt es Überstellungskennzeichen, die höchstens drei Wochen gelten (§ 46 KFG). Dafür müssen Sie die Überstellung glaubhaft machen und eine Versicherungsbestätigung vorlegen. Ist das Pickerl abgelaufen, brauchen Sie auch ein positives Gutachten. -/
theorem frage_probekennzeichen_privat (n v : Bool) (w : Grundlagen.Wertung.Wertung) :
    bewilligung .andere n v w = .nein ∧ bewilligung .handel true true .ja = .ja ∧ bewilligung .erzeugungInstandsetzung true true .ja = .ja ∧ Ueberstellung.dauerTage 60 = 21 ∧
    Ueberstellung.bewilligen .imInland Ueberstellung.gebrauchtwagen true [.versicherungsbestaetigung] ⟨2027, 3, 1⟩ = some true ∧ Ueberstellung.bewilligen .imInland Ueberstellung.gebrauchtwagen false [.versicherungsbestaetigung] ⟨2027, 3, 1⟩ = some false ∧
    Ueberstellung.unterlagen .imInland { Ueberstellung.gebrauchtwagen with pruefungAbgelaufen := true } = [.pruefgutachten, .versicherungsbestaetigung] :=
  ⟨private_bekommen_keine n v w, by decide, by decide, by decide, by decide, by decide, by decide⟩

open Ueberstellung in
/-- **Frage:** Ich habe in Deutschland ein Auto gekauft. Bekomme ich österreichische Überstellungskennzeichen, um es heimzufahren?
    **Antwort:** Nein, als Privatperson in der Regel nicht. Für die Fahrt vom Ausland nach Österreich verlangt § 46 Abs 1b KFG ein Zertifikat der Zollbehörde als zugelassener Wirtschaftsbeteiligter. Ohne dieses Zertifikat gibt es die Bewilligung für kein Fahrzeug. Ob Sie mit einem ausländischen Kennzeichen fahren dürfen, steht in § 82 KFG und wird hier nicht beantwortet. -/
theorem frage_auto_aus_deutschland (f : Fahrzeug) (n : Bool) (v : List Unterlage) (h : v.contains .zollzertifikat = false) (d : Grundlagen.Datum) (hd : Grundlagen.Datum.lt d ⟨2023, 11, 6⟩ = false) : bewilligen .ausDemAusland f n v d = some false := by
  cases hb : bewilligen .ausDemAusland f n v d with
  | none => simp [bewilligen, hd] at hb
  | some b => cases b with
    | false => rfl
    | true => rw [einfuhr_nur_mit_zollzertifikat f n v d hb] at h; cases h

open Zulassungsschein in
/-- **Frage:** Ich habe meinen Zulassungsschein verloren und in Österreich einen neuen bekommen. Jetzt ist der alte wieder da. Darf ich ihn behalten?
    **Antwort:** Nein. Der alte Schein gilt nicht mehr, sobald der neue ausgestellt ist, und Sie müssen ihn unverzüglich abliefern (§ 41 Abs 4 KFG). Nach einem Ersatz gilt nur die Scheckkarte mit der höchsten Seriennummer. -/
theorem frage_alter_zulassungsschein : neuBeantragen ⟨true, false, false⟩ = true ∧ alterSchein true = .abliefern ∧ gueltigeKarte [1204, 1318] = some 1318 := by decide

open Zulassungskosten in
/-- **Frage:** Darf die Zulassungsstelle in Österreich fürs Abmelden meines Autos Geld verlangen?
    **Antwort:** Nein, keinen eigenen Kostenersatz. Das Abmelden ist mit dem Kostenersatz für die Zulassung schon bezahlt (§ 40b Abs 7 KFG). Dieser beträgt seit 7. April 2025 höchstens 65,60 Euro. Kennzeichentafeln, Pickerl und Scheckkarte werden extra verrechnet. -/
theorem frage_abmelden_kosten :
    kostenersatzCent .abmeldung ⟨2026, 12, 27⟩ = some 0 ∧ kostenersatzCent .zulassung ⟨2026, 12, 27⟩ = some 6560 ∧ kostenersatzCent .zulassung ⟨2025, 4, 7⟩ = some 6560 ∧
    gesondertVerrechnet .kennzeichentafeln = true ∧ gesondertVerrechnet .plakette = true ∧ gesondertVerrechnet .scheckkarte = true := by decide

end AustrianLawLean.Fragen.AutoUndKennzeichen
