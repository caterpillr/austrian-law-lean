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
    **Antwort (angenommen: keine Ausnahme nach § 2 Abs 1 und 2, keine Pyrotechnik, kein besonderes Gefahrenpotenzial):** Nein, angemeldet werden muss es nicht (250 liegen unter den Schwellen des § 4 Abs 1, und Musik im Freien ist nur bei geplanter
    Überschreitung der Grenzwerte anmeldepflichtig). Aber anzeigen muss der Verein es: Musikdarbietungen im Freien, die nicht anmeldepflichtig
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
    anmeldepflichtig (hier angenommen: allgemein zugänglich, keine Pyrotechnik, kein besonderes Gefahrenpotenzial, keine Ausnahme nach § 2). -/
theorem frage_keller_125 :
    ({ muster with gleichzeitigUnterErdgeschoss := 125 }.anmeldepflichtW = .ja) ∧
    ({ muster with gleichzeitigUnterErdgeschoss := 119 }.anmeldepflichtW = .nein) := by
  decide

/-! ## Fristen und Sperrzeit -/

open WrVG.Verfahren in
/-- **Frage:** Mein Straßenfest mit Live-Musik im Freien soll am 20. Juni 2027 beginnen. Bis wann muss ich es der Behörde anzeigen?
    **Antwort (angenommen: das Fest ist anzeigepflichtig, etwa weil es unter den Schwellen bleibt und die Eignung der Stätte nie festgestellt wurde):** Mindestens eine Woche vorher (§ 23 Abs 8 Wr. VG): Eine Anzeige am 13. Juni 2027 wahrt die Frist, am 14. Juni nicht mehr. Das gilt
    nach der Lesart des Modells (Tag der Anzeige plus 7 Tage nicht nach dem Tag des Beginns); das Gesetz nennt keine Zählregel. -/
theorem frage_anzeige_eine_woche :
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 13⟩ ⟨2027, 6, 20⟩ = true ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 14⟩ ⟨2027, 6, 20⟩ = false := by
  decide

open WrVG.Betrieb Grundlagen in
/-- **Frage:** Mein öffentliches Gartenfest im Freien (kein Lokal, kein Volksbelustigungsort, nicht Silvester) ist um 22:30 Uhr noch nicht
    zu Ende. Ist das erlaubt?
    **Antwort:** Nein, im Freien oder in Zelten müssen Veranstaltungen um 22 Uhr beendet sein (§ 24 Abs 1 Wr. VG); 22:00 Uhr ist noch
    in Ordnung. In Räumen gilt 2 Uhr. Die Behörde kann im Einzelfall auf Antrag eine andere Sperrzeit festlegen (§ 24 Abs 4; nicht modelliert). -/
theorem frage_gartenfest_22_uhr :
    (sperrzeit .freiesOderZelt ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 22 30) = some false ∧
    (sperrzeit .freiesOderZelt ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 22 0) = some true := by
  decide

/-! ## Strafen und Spielautomaten -/

open WrVG.Betrieb in
/-- **Frage:** Wie hoch kann die Geldstrafe sein, wenn ich ein anmeldepflichtiges Fest ohne die Anmeldung nach § 16 Wr. VG durchführe?
    **Antwort:** Bis zu 8 000 Euro, im Nichteinbringungsfall bis zu vier Wochen Ersatzfreiheitsstrafe (§ 43 Abs 2 Z 6 Wr. VG). Fehlt nur die
    Anmeldung im vereinfachten Verfahren nach § 17 (Stätte schon als geeignet festgestellt), sind es bis zu 4 000 Euro und zwei Wochen
    (§ 43 Abs 3 Z 5). Das ist der Rahmen; die Strafe im Einzelfall und das Verschulden bemisst die Behörde. -/
theorem frage_strafe_ohne_anmeldung :
    hoechststrafe .ohneAnmeldungVoll = ⟨8000, 672⟩ ∧ hoechststrafe .ohneAnmeldungVereinfacht = ⟨4000, 336⟩ := by
  decide

open WrVG.Spielapparate in
/-- **Frage:** Ein Spielautomat in einem Wiener Lokal kostet 1 Euro pro Spiel und gibt Tickets aus, die man sammelt und gegen eine Ware im
    Wert von 24 Euro tauscht. Ist das ein zulässiger Unterhaltungsspielapparat?
    **Antwort:** Nein, nach dem Rechtssatz des VwGH (Ra 2021/02/0172), der einen ähnlichen Fall betraf: Die Tickets sind Wertgutscheine, und der
    Weg über sie umgeht die Wertgrenze von 5 Euro (§ 15 Abs 2 Wr. VG). Angenommen: kein Glücksspielapparat. Eine Ware bis 5 Euro bei höchstens
    1 Euro Einsatz wäre zulässig (Modell: Anwendung des Rechtssatzes auf diesen Fall). -/
theorem frage_spielautomat_tickets :
    einsatzZulaessig 100 (.ware 2400) = false ∧ einsatzZulaessig 100 .geldOderWertgutschein = false ∧
    einsatzZulaessig 100 (.ware 500) = true := by
  decide

end AustrianLawLean.Fragen.Veranstaltungen
