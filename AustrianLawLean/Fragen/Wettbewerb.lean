import AustrianLawLean.UWG.Geschaeftspraktik
import AustrianLawLean.UWG.Ansprueche
import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.MarkSchG.Verletzung
import AustrianLawLean.BVergG.Schwellenwerte
import AustrianLawLean.BVergG.Direktvergabe
import AustrianLawLean.BVergG.Zuschlag

/-!
# Fragen: Wettbewerb, Marken und Vergabe

Beispielfragen an die Module von AP 33 (UWG, Markenschutzgesetz, BVergG 2018). Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wettbewerb

/-! ## Werbung und unlauterer Wettbewerb -/

open UWG.Geschaeftspraktik in
/-- **Frage:** Ich verkaufe in meinem Online-Shop eine Jacke um 89 Euro. In der Anzeige stehen
    Beschreibung, meine Anschrift, der Preis und das Widerrufsrecht, aber nicht, dass noch 7 Euro
    Versandkosten dazukommen. Ist das unlauter? **Antwort:** Ja, im Modell ist das eine irreführende
    Geschäftspraktik: Bei einer Aufforderung zum Kauf zählen die Fracht-, Liefer- und Zustellkosten zu
    den wesentlichen Informationen (§ 2 Abs 6 Z 4 UWG), wenn die Auslassung Verbraucher zu einer
    Entscheidung veranlasst, die sie sonst nicht getroffen hätten (im Modell ein Parameter). Dass die Angabe der Versandkosten
    fehlt, steht fest; ob darüber hinaus noch andere wesentliche Informationen fehlen (eine Wertung), ändert daran nichts. -/
theorem frage_versandkosten :
    fehlendeInfos anzeigeOhneVersandkosten = [.zusatzkosten] ∧
    einordnung anzeigeOhneVersandkosten = .irrefuehrend := by
  decide

open UWG.Geschaeftspraktik UWG.Ansprueche in
/-- **Frage:** Ein Händler bewirbt ein Handy als „gratis“, verlangt aber nachher 4,90 Euro im Monat
    für einen Pflichtvertrag, der nicht zur Lieferung gehört. Habe ich als Kunde Schadenersatz, wenn
    ich deshalb bestellt habe? **Antwort:** Ja, die Beschreibung als „gratis“ trotz weitergehender
    Kosten steht in der schwarzen Liste (Z 20 des Anhangs) und gilt jedenfalls als irreführend (§ 2
    Abs 2 UWG); wer deshalb eine Entscheidung trifft, die er sonst nicht getroffen hätte, hat nach § 16
    Abs 1 UWG Anspruch auf Ersatz des positiven Schadens. Das entspricht der Entscheidung 4 Ob 102/21k
    (Mobiltelefon um 0 Euro; nach 4 Ob 76/24s Rn 21 wegen Z 20 beanstandet); ob schon ein bloßes
    Kopplungsangebot („Gratis-Kaffee“ nur zum Menü) unter Z 20 fällt, hängt nach 4 Ob 76/24s Rn 27 vom
    Gesamteindruck der Ankündigung ab; nach 4 Ob 102/21k Rn 25 sind gekoppelte Angebote mit einem als
    Gratisleistung beworbenen Teil nicht grundsätzlich verboten, verboten sind „im Gesamtangebot versteckte
    Kosten“ (Preisaufschlag auf die Hauptware ohne Kenntlichmachung). Für Speisen und Getränke ist das nicht
    entschieden. Das gilt unabhängig davon, ob die Werbung die berufliche Sorgfalt verletzt (eine Wertung): Bei einer
    Praktik des Anhangs steht der Anspruch fest. -/
theorem frage_gratis :
    einordnung { anhangZiffer := some ⟨20, 0⟩ } = .schwarzeListeIrrefuehrend ∧
    verbraucherersatzW { anhangZiffer := some ⟨20, 0⟩ } true = .ja := by
  decide

/-! ## Marken -/

open MarkSchG.Schutz in
/-- **Frage:** Meine Wortmarke ist seit Jänner 2019 eingetragen. Ich habe das Zeichen zuletzt im
    Dezember 2019 für meine Waren benutzt, seither nicht. Kann ein Konkurrent im Dezember 2026 die
    Löschung beantragen? **Antwort:** Ja, nach § 33a Abs 1 MSchG kann „jedermann“ die Löschung
    beantragen, wenn die Marke fünf Jahre lang nicht ernsthaft benutzt wurde, außer ich kann die
    Nichtbenutzung rechtfertigen. Die ersten fünf Jahre nach dem Ende der Widerspruchsfrist sind
    geschützt, hier sind sie vorbei (`MarkSchG.Verfall`). Hätte ich sie im Februar 2023 noch benutzt, wäre die Löschung
    nicht möglich (Monate ab Jänner 2019 gezählt: Dezember 2019 ist Monat 11, Februar 2023 Monat 49,
    Dezember 2026 Monat 95). -/
theorem frage_marke_nicht_benutzt :
    loeschbarWegenNichtbenutzung 95 [⟨11, false⟩] false = true ∧
    loeschbarWegenNichtbenutzung 95 [⟨11, false⟩, ⟨49, false⟩] false = false ∧
    loeschbarWegenNichtbenutzung 95 [⟨11, false⟩] true = false := by
  decide

open MarkSchG.Verletzung in
/-- **Frage:** Meine Bäckerei heißt „Sonnenbrot“, die Wortmarke ist für Backwaren registriert. Nebenan
    eröffnet jemand „Sonnenbrod“ und verkauft Brot. Kann ich ihm das verbieten? **Antwort:** Ja, wenn
    für das Publikum Verwechslungsgefahr besteht (ob das so ist, ist eine Wertung, im Modell ein
    `Grundlagen.Wertung.Wertung`-Parameter): Ein ähnliches Zeichen für gleiche Waren verbietet
    § 10 Abs 1 Z 2 MSchG. Ohne Verwechslungsgefahr gibt es kein Verbot nach diesen Tatbeständen, sofern
    die Marke auch nicht im Inland bekannt ist (§ 10 Abs 2). **Angenommen (Tatsachen/Voreinstellungen):**
    Durch die Bäckerei nebenan sind geschäftlicher Verkehr im Inland (`geschaeftlichInland := true`),
    fehlende Zustimmung (`zugestimmt := false`) und fehlende Erschöpfung (`imEwrInVerkehrGebracht := false`)
    getragen. **Angenommen (Wertung):** Im ersten Fall
    `verwechslungsgefahr := .ja` (übrige Wertungen offen); im zweiten Fall `verwechslungsgefahr := .nein`
    und `bekannt := .nein` (`ausnutzungOderBeeintraechtigung` bleibt offen); ohne Entscheidung über die
    Verwechslungsgefahr liefert das Modell `tatbestandOffen`. -/
theorem frage_sonnenbrod :
    verbot { zeichen := .aehnlich, waren := .gleich, verwechslungsgefahr := .ja }
      = .verwechslungsgefahr ∧
    verbot { zeichen := .aehnlich, waren := .gleich, verwechslungsgefahr := .nein,
             bekannt := .nein } = .keinVerbotNachDiesenTatbestaenden ∧
    verbot { zeichen := .aehnlich, waren := .gleich } = .tatbestandOffen := by
  decide

/-! ## Öffentliche Aufträge -/

open BVergG.Schwellenwerte BVergG.Direktvergabe in
/-- **Frage:** Eine Gemeinde will den Umbau der Schulküche (Bauauftrag, geschätzt 180 000 Euro ohne
    Umsatzsteuer) direkt vergeben. Darf sie das? **Antwort:** Ja, nach § 46 Abs 2 Z 1 BVergG 2018 in
    der Fassung seit 1. März 2026 ist die Direktvergabe bei Bauaufträgen unter 200 000 Euro zulässig;
    bei einer Lieferung mit 150 000 Euro wäre das nicht mehr möglich (die Grenze ist der Betrag des
    § 12 Abs 1 Z 1, ab 2026 140 000 Euro). Übersteigt der Wert 50 000 Euro, soll sie sich um drei Angebote bemühen. -/
theorem frage_direktvergabe_bau :
    form schwellen2026 .bau 180000 = .direktvergabe ∧
    form schwellen2026 .lieferung 150000 = .keineDirektvergabe ∧
    dreiAngeboteEinholen 180000 false = true := by
  decide

open BVergG.Zuschlag in
/-- **Frage:** Ein Auftraggeber schickt allen Bietern die Mitteilung der Zuschlagsentscheidung per
    E-Mail und erteilt dem Gewinner nur sieben Tage später den Zuschlag. Ist das in Ordnung?
    **Antwort:** Nein, die Stillhaltefrist beträgt bei elektronischer Übermittlung 10 Tage; ein
    Zuschlag davor ist „bei sonstiger absoluter Nichtigkeit“ verboten (§ 144 Abs 1 BVergG 2018). Bei
    einer Leistung aufgrund einer Rahmenvereinbarung gäbe es keine Stillhaltefrist. -/
theorem frage_stillhaltefrist :
    zuschlag false .elektronisch 0 7 = .absolutNichtig ∧
    zuschlag false .rahmenvereinbarungOderDBS 0 7 = .zulaessig := by
  decide

end AustrianLawLean.Fragen.Wettbewerb
