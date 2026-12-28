import AustrianLawLean.NWG.Notweg
import AustrianLawLean.AnerbG.Anerbenrecht

/-!
# Fragen: Notweg, Frist für die Entschädigung und Anerbenrecht

Beispielfragen an die Module `NWG.Notweg` (Notwegegesetz) und `AnerbG.Anerbenrecht` (Anerbengesetz), Fassung am 28. Dezember 2026. Die Antworten gelten im Modell; sie sind keine Auskunft über
einen konkreten Fall. Die Wertungen (überwiegender Vorteil, besondere Härte, Sorglosigkeit) sind im Beispiel gesetzt und im Antwortsatz genannt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HoefeNotwege

open AustrianLawLean.NWG.Notweg
open AustrianLawLean.AnerbG.Anerbenrecht (auszahlungsfristW nachtragserbteilungW geltungsbereich versorgungMinderjaehrigW)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Mein Grundstück hat keine Zufahrt zur Straße. Kann ich über das Grundstück meines Nachbarn einen Notweg verlangen?
    **Antwort:** Offen. Im Beispiel fehlt die Zufahrt, es gibt keine Enteignung und kein Gebäude im Weg, und der Vorteil überwiegt die Nachteile.
    Dann spricht nach § 1 und § 2 Abs 1 und § 4 nichts gegen das Begehren (`ja`); ob das Gericht den Notweg einräumt, bleibt offen. -/
theorem frage_zufahrt :
    begehrbarW ⟨true, .offen, .nein⟩ ⟨false, .ja, false, .nein⟩ ⟨false, false, false, .nein, .nein⟩ = .ja := by
  decide

/-- **Frage:** Die Entschädigung ist rechtskräftig festgesetzt. Die Rechtskraft ist am Samstag, dem 28. Februar 2026. Bis wann muss ich zahlen?
    **Antwort:** Ja, bis Montag, den 30. März 2026. Die Leistungsfrist beträgt vier Wochen ab Rechtskraft (§ 14 Satz 1); der 28. März ist ein Samstag und
    rückt nach Art 5 EuFrÜb auf den nächsten Werktag. Die Zählweise (der Tag der Rechtskraft zählt nicht mit) ist eine Annahme des Modells. -/
theorem frage_leistungsfrist :
    leistungsfristEndeFuer (tagDatum 2026 3 1) (tagDatum 2026 2 28) = some (.am (tagDatum 2026 3 30).toTag) := by
  decide

/-- **Frage:** Fällt das Ende der Leistungsfrist auf Karfreitag 2026 (3. April), bis wann muss ich zahlen?
    **Antwort:** Offen, zwischen dem 3. April und dem 7. April 2026. Ob der Karfreitag als gesetzlicher Feiertag gilt, ist im Modell eine offene
    Wertung (`Fristkalender`); gilt er nicht, endet die Frist am 3. April, sonst am Dienstag, dem 7. April (Ostermontag ist ein Feiertag). -/
theorem frage_karfreitag :
    leistungsfristEndeFuer (tagDatum 2026 3 1) (tagDatum 2026 3 6) =
      some (.offen (tagDatum 2026 4 3).toTag (tagDatum 2026 4 7).toTag) := by
  decide

/-- **Frage:** Kann das Gericht die Leistungsfrist auf drei Jahre verlängern, wenn ich eine besondere Härte geltend mache?
    **Antwort:** Nein, wenn die verlängerte Frist mehr als drei Jahre ab Rechtskraft reicht (hier nach dem 1. März 2029); bis zu drei Jahren ist es nur auf Antrag und bei besonderer
    Härte möglich (§ 14 Satz 2). Ob die Härte vorliegt, ist im Modell offen. -/
theorem frage_verlaengerung :
    verlaengerungNichtAusgeschlossenW true .offen (tagDatum 2026 3 1) (tagDatum 2029 3 1) = .offen ∧
      verlaengerungNichtAusgeschlossenW true .ja (tagDatum 2026 3 1) (tagDatum 2029 3 2) = .nein := by
  decide

/-- **Frage:** Der Anerbe soll den Erbhof übernehmen, die Abfindung der Geschwister soll später ausgezahlt werden. Wie lange darf das Gericht die Auszahlung
    hinausschieben?
    **Antwort:** Offen. Bis zu fünf Jahren ab dem Todestag, wenn die sofortige Auszahlung die Leistungsfähigkeit des Erbhofs erheblich beeinträchtigt (§ 12
    Abs 1); verlangt der Anerbe es, muss die Frist mindestens drei Jahre betragen. Die Beeinträchtigung ist im Modell offen. -/
theorem frage_auszahlungsfrist :
    auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2025 6 1) .offen false = .offen ∧
      auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2025 6 2) .ja false = .nein ∧
      auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2023 5 31) .nein true = .nein := by
  decide

/-- **Frage:** Der Anerbe verkauft den Erbhof zehn Jahre und einen Tag nach dem Tod des Erblassers. Muss er den Mehrbetrag herausgeben?
    **Antwort:** Nein, die Zehnjahresfrist des § 18 Abs 1 ist dann abgelaufen (Annahme: am Tag zehn Jahre nach dem Tod ist es noch rechtzeitig). Ob ein
    Mehrbetrag entsteht, ist eine Wertung. -/
theorem frage_nachtragserbteilung :
    nachtragserbteilungW (tagDatum 2020 6 1) (tagDatum 2030 6 2) false .ja = .nein ∧
      nachtragserbteilungW (tagDatum 2020 6 1) (tagDatum 2030 6 1) false .ja = .ja := by
  decide

/-- **Frage:** Gilt das Anerbengesetz für einen Erbhof in Tirol?
    **Antwort:** Nein. Nach § 21 gilt es in den Ländern Kärnten und Tirol nicht; dort gibt es eigene Höferechtsgesetze, die hier nicht modelliert sind. -/
theorem frage_tirol :
    geltungsbereich true (tagDatum 2025 1 1) = .nein := by
  decide

/-- **Frage:** Mein minderjähriges Kind lebt auf dem Erbhof und kann sich nicht selbst erhalten. Hat es einen Versorgungsanspruch?
    **Antwort:** Ja, bis zur Volljährigkeit, also bis zum 18. Geburtstag (§ 13 Abs 1; Annahme zur Volljährigkeit). Am Geburtstag endet der Anspruch. -/
theorem frage_versorgung :
    versorgungMinderjaehrigW (tagDatum 2008 5 10) (tagDatum 2026 5 9) true true .nein = .ja ∧
      versorgungMinderjaehrigW (tagDatum 2008 5 10) (tagDatum 2026 5 10) true true .nein = .nein := by
  decide

end AustrianLawLean.Fragen.HoefeNotwege
