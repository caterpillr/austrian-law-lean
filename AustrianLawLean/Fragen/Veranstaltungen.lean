import AustrianLawLean.WrVG.Anmeldung
import AustrianLawLean.WrVG.Verfahren
import AustrianLawLean.WrVG.Spielapparate
import AustrianLawLean.WrVG.Betrieb

/-!
# Fragen: Veranstaltungen in Wien

Beispielfragen an die Module des Wiener Veranstaltungsgesetzes 2020 (`WrVG`). Die Antworten gelten im Modell (siehe Dateikopf der
Module); wo eine Zählregel eine Lesart ist, sagt die Frage es. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Veranstaltungen

/-! ## Feiern, Feste und Konzerte -/

open WrVG.Anmeldung Veranstaltung in
/-- **Frage:** Ich feiere in Wien meinen 40. Geburtstag mit 350 geladenen Gästen aus Familie und Freundeskreis im gemieteten Festsaal.
    Muss ich die Feier vorher bei der Behörde anmelden?
    **Antwort:** Nein, wenn es eine Familienfeier ist: Nach § 1 Abs 3 Wr. VG sind Familienfeiern „jedenfalls“ nicht öffentlich, das Gesetz
    gilt dann nicht, auch bei 350 Gästen (die Schwelle des § 4 Abs 1 Z 1 sind 300). Eine Feier mit Freunden, die weder Familienfeier noch
    eine Feier im privaten Haushalt ist, wird nur dann öffentlich, wenn sie allgemein zugänglich, öffentlich beworben ist oder die Mitgliedschaft nur zum Zweck der Teilnahme erworben wurde; wer nur
    persönlich einlädt, bleibt (Lesart, Dateikopf `WrVG.Anmeldung`) außerhalb des Gesetzes. -/
theorem frage_geburtstag_350_gaeste :
    let feier : Veranstaltung := { muster with familienfeier := true, gleichzeitigGesamt := 350 }
    feier.oeffentlich = false ∧ feier.anmeldepflichtW = .nein ∧
    { muster with allgemeinZugaenglich := false, beworben := false, gleichzeitigGesamt := 350 }.anmeldepflichtW = .nein := by
  decide

open WrVG.Anmeldung Veranstaltung in
/-- **Frage:** Der Verein veranstaltet ein öffentliches Hoffest im Freien mit Live-Musik für höchstens 250 Personen; die Lärmgrenzwerte
    des § 23 Abs 3 sollen nicht überschritten werden, die Eignung des Hofs ist nie festgestellt worden. Muss das Fest angemeldet werden?
    **Antwort (angenommen: keine Ausnahme und keine Befreiung nach § 2, keine Pyrotechnik, kein besonderes Gefahrenpotenzial, keine
    besonderen Sachkenntnisse nötig, keine Straßenkunst nach § 35):** Nein, angemeldet werden muss es nicht (250 liegen unter den Schwellen des § 4 Abs 1, und für Musik im Freien nennt § 4 Abs 2 Z 4 die
    geplante Überschreitung der Grenzwerte, die hier nicht vorliegt). Aber anzeigen muss der Verein es: Musikdarbietungen im Freien, die nicht anmeldepflichtig
    sind und für deren Stätte die Eignung nicht festgestellt wurde, sind nach § 5 Z 1 Wr. VG anzuzeigen. Ab 300 Personen wäre es umgekehrt: Dann
    muss es angemeldet werden, eine Anzeige entfällt. -/
theorem frage_hoffest_musik_im_freien :
    let fest : Veranstaltung := { muster with musikImFreienOderZelt := true, gleichzeitigGesamt := 250 }
    fest.anmeldepflichtW = .nein ∧ fest.anzeigepflichtW = .ja ∧
    { fest with gleichzeitigGesamt := 300 }.anmeldepflichtW = .ja ∧ { fest with gleichzeitigGesamt := 300 }.anzeigepflichtW = .nein := by
  decide

open WrVG.Anmeldung Veranstaltung in
/-- **Frage:** Ein Kellerlokal (unter dem Erdgeschoß) fasst bei einem Konzert 125 Personen. Ist das Konzert anmeldepflichtig?
    **Antwort:** Ja, die Schwelle für Räume unter dem Erdgeschoß liegt bei 120 Personen (§ 4 Abs 1 Z 3 Wr. VG); bei 119 wäre es nicht
    anmeldepflichtig (hier angenommen: allgemein zugänglich, keine Pyrotechnik, kein besonderes Gefahrenpotenzial, keine besonderen
    Sachkenntnisse nötig, keine unzumutbare Belästigung durch Musik, keine Ausnahme oder Befreiung nach § 2). -/
theorem frage_keller_125 :
    let keller : Nat → Veranstaltung := fun n =>
      { muster with gleichzeitigGesamt := n, gleichzeitigInRaeumenOderZelten := n, gleichzeitigUnterErdgeschoss := n }
    (keller 125).anmeldepflichtW = .ja ∧ (keller 119).anmeldepflichtW = .nein := by
  decide

/-! ## Fristen und Sperrzeit -/

open WrVG.Verfahren in
/-- **Frage:** Mein Straßenfest mit Live-Musik im Freien soll am Sonntag, 20. Juni 2027, beginnen. Genügt eine Anzeige am Sonntag,
    13. Juni?
    **Antwort (angenommen: das Fest ist anzeigepflichtig):** Offen. § 23 Abs 8 Wr. VG verlangt die Anzeige mindestens eine Woche vorher und
    nennt keine Zählregel. Zurückgerechnet ist der 13. Juni der letzte Tag, ein Sonntag; nach der anderen Lesart (§ 33 Abs 2 AVG
    spiegelbildlich, Samstag und Sonntag frei) muss die Anzeige schon am Freitag, 11. Juni, vorliegen. Am 11. Juni ist sie sicher
    rechtzeitig, am 12. Juni offen, am 14. Juni verspätet. -/
theorem frage_anzeige_eine_woche :
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 13⟩ ⟨2027, 6, 20⟩ = .offen ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 11⟩ ⟨2027, 6, 20⟩ = .ja ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 12⟩ ⟨2027, 6, 20⟩ = .offen ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 14⟩ ⟨2027, 6, 20⟩ = .nein := by
  decide

open WrVG.Betrieb Grundlagen in
/-- **Frage:** Mein öffentliches Gartenfest im Freien (kein Lokal, kein Volksbelustigungsort, nicht Silvester) ist um 22:30 Uhr noch nicht
    zu Ende. Ist das erlaubt?
    **Antwort:** Nein, im Freien oder in Zelten müssen Veranstaltungen um 22 Uhr beendet sein (§ 24 Abs 1 Wr. VG); 22:00 Uhr ist noch
    in Ordnung. In Räumen gilt 2 Uhr. Angenommen ist, dass keine abweichende Sperrzeit festgelegt ist (§ 24 Abs 4 und 5; nicht modelliert), das
    Fest keine Heurigenmusik ist (23 Uhr, an Freitagen und Samstagen 23:30 Uhr) und vor 6 Uhr des folgenden Tages endet. -/
theorem frage_gartenfest_22_uhr :
    (sperrzeit ⟨2027, 6, 19⟩ .freies ohneSonderfall .werktag .werktag).bind (·.eingehalten (Uhrzeit.um 22 30)) = some false ∧
    (sperrzeit ⟨2027, 6, 19⟩ .freies ohneSonderfall .werktag .werktag).bind (·.eingehalten (Uhrzeit.um 22 0)) = some true := by
  decide

/-! ## Strafen und Spielautomaten -/

open WrVG.Betrieb in
/-- **Frage:** Kann die Geldstrafe über 4 000 Euro liegen, wenn ich ein anmeldepflichtiges Fest ohne die Anmeldung nach § 16 Wr. VG
    durchführe?
    **Antwort:** Ja, bis zu 8 000 Euro, im Nichteinbringungsfall bis zu vier Wochen Ersatzfreiheitsstrafe (§ 43 Abs 2 Z 6 Wr. VG). Fehlt nur die
    Anmeldung im vereinfachten Verfahren nach § 17 (Stätte schon als geeignet festgestellt), sind es bis zu 4 000 Euro und zwei Wochen
    (§ 43 Abs 3 Z 5). Ist eine veranstaltungsrechtliche Geschäftsführung bestellt, trifft die Strafe nach § 43 Abs 11 sie (die Veranstalterin daneben nur bei Vorwissen oder mangelnder Sorgfalt). Das ist der Rahmen; die Strafe im Einzelfall und das Verschulden bemisst die Behörde. -/
theorem frage_strafe_ohne_anmeldung :
    hoechststrafe ⟨2027, 6, 19⟩ .ohneAnmeldungVoll = some ⟨8000, 672⟩ ∧
    hoechststrafe ⟨2027, 6, 19⟩ .ohneAnmeldungVereinfacht = some ⟨4000, 336⟩ := by
  decide

open WrVG.Spielapparate in
/-- **Frage:** Ein Spielautomat in einem Wiener Lokal kostet 1 Euro pro Spiel und gibt Tickets aus, die man sammelt und gegen eine Ware im
    Wert von 24 Euro tauscht. Halten Einsatz und Gewinn die Grenzen für Unterhaltungsspielapparate ein?
    **Antwort (angenommen: kein Glücksspielapparat):** Nein. Nach dem VwGH (Ra 2021/02/0172) sind solche Tickets Wertgutscheine, und der
    Weg über sie umgeht die Wertgrenze von 5 Euro (§ 15 Abs 2 Wr. VG). Eine unmittelbar ausgegebene Ware bis 5 Euro hielte die Grenzen
    ein; ob das Gerät auch die übrigen Voraussetzungen des § 15 erfüllt, ist damit nicht beantwortet. -/
theorem frage_spielautomat_tickets :
    grenzenEingehalten ⟨2027, 1, 1⟩ 100 (.ticketsGegenWare 2400) = .nein ∧ grenzenEingehalten ⟨2027, 1, 1⟩ 100 (.ware 500) = .ja := by
  decide

end AustrianLawLean.Fragen.Veranstaltungen
