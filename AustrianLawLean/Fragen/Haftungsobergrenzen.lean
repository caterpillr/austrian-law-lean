import AustrianLawLean.BgldGHOG.Haftungsobergrenze
import AustrianLawLean.SbgGHOG.Haftungsobergrenze

/-!
# Fragen: Gemeinde-Haftungsobergrenzen in Burgenland und Salzburg

Beispielfragen an die Module `BgldGHOG` und `SbgGHOG`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Beträge in Cent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Haftungsobergrenzen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Darf eine Gemeinde im Burgenland eine Haftung übernehmen, die nicht befristet ist, obwohl der Betrag feststeht
und das besondere Interesse der Gemeinde bejaht ist?
    **Antwort:** Nein. Nach § 4 Abs 1 Z 2 des Burgenländischen Gemeinde-Haftungsobergrenzengesetzes 2018 muss die Haftung befristet
    sein und einen ziffernmäßig bestimmten Betrag haben; fehlt die Befristung, ist sie unzulässig. -/
theorem frage_befristung_bgld :
    AustrianLawLean.BgldGHOG.voraussetzungenErfuellt
      { befristet := false, betragZiffernmaessig := true, besonderesInteresse := ja,
        verzinsungTilgungNachgewiesen := offen } = nein := by
  decide

/-- **Frage:** Verlangt das Gemeinde-Haftungsobergrenzengesetz 2018 (Salzburg) für eine neue Haftung eine Befristung?
    **Antwort:** Nein, dieses Gesetz nicht (§ 4 Abs 1). Daneben gelten aber die sonst für Haftungen geltenden Bestimmungen, etwa
    der Gemeindeordnung; was diese verlangen, ist hier nicht geprüft. -/
theorem frage_befristung_sbg :
    AustrianLawLean.SbgGHOG.voraussetzungenErfuellt ja ja ja = ja := by
  decide

/-- **Frage:** Müssen die Gemeinden im Burgenland ihre Haftungen sofort verringern, wenn die gemeinsame Obergrenze nur durch eine
Umklassifizierung nach ESVG 2010 überschritten wurde?
    **Antwort:** Nein, sofort nicht: Das gilt nach § 5 Abs 2 nicht als Überschreitung. Eine Verringerung unter die Obergrenze ist
    aber nach Maßgabe der wirtschaftspolitischen Möglichkeiten binnen angemessener Frist anzustreben. Auch sonstige
    Passivüberschreitungen sind so ausgenommen; andere Überschreitungen sind ohne unnötigen Verzug zurückzuführen. -/
theorem frage_umklassifizierung_bgld :
    AustrianLawLean.BgldGHOG.reduktionspflichtig 2027 100 100 true = some false ∧
    AustrianLawLean.BgldGHOG.reduktionspflichtig 2027 100 100 false = some true := by
  decide

/-- **Frage:** Gilt die gesetzliche Haftungsobergrenze für die Gemeinden im Burgenland schon für das Rechnungsjahr 2018?
    **Antwort:** Nein. Das Gesetz ist nach § 7 auf die Rechnungsjahre ab 2019 anzuwenden. Was davor galt, ist hier nicht geprüft. -/
theorem frage_geltung_bgld : AustrianLawLean.BgldGHOG.einhaltung 2018 0 1000000000 false = none := by
  decide

/-- **Frage:** Ist in Salzburg die Haftungsobergrenze eingehalten, wenn die Haftungen aller Gemeinden zusammen einen Cent darüber
liegen und das nicht auf einer Umklassifizierung oder Passivüberschreitung beruht?
    **Antwort:** Nein. Die Summe darf die Obergrenze nicht übersteigen (§ 2 Abs 1). Bis sie wieder erreicht ist, dürfen von den
    frei werdenden Haftungen nur 20 % neu vergeben werden (§ 5 Abs 1). -/
theorem frage_obergrenze_sbg :
    AustrianLawLean.SbgGHOG.einhaltung 2018 750000001 1000000000 false = some nein := by
  decide

end AustrianLawLean.Fragen.Haftungsobergrenzen
