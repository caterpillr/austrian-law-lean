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
    AustrianLawLean.BgldGHOG.zulaessig
      { befristet := false, betragZiffernmaessig := true, besonderesInteresse := ja } = nein := by
  decide

/-- **Frage:** Verlangt das Gemeinde-Haftungsobergrenzengesetz 2018 (Salzburg) für eine neue Haftung eine Befristung?
    **Antwort:** Nein, eine Befristung nennt § 4 Abs 1 nicht als Voraussetzung. Die Zulassung hängt an der Maßgabe des Gesetzes und
    an der nachhaltig geordneten Finanzierung; ist beides bejaht, ist sie zulässig. -/
theorem frage_befristung_sbg :
    AustrianLawLean.SbgGHOG.zulaessig AustrianLawLean.Grundlagen.Wertung.Wertung.ja
      AustrianLawLean.Grundlagen.Wertung.Wertung.ja = AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide

/-- **Frage:** Muss meine Gemeinde im Burgenland die Obergrenze sofort wieder unterschreiten, wenn sie nur durch eine Umklassifizierung
nach ESVG 2010 überschritten wurde?
    **Antwort:** Nein, eine Umklassifizierung gilt nach § 5 Abs 2 nicht als Überschreitung; die Pflicht zur Rückführung nach § 5 Abs 1
    besteht dann nicht. Ohne Umklassifizierung ist die Überschreitung ohne unnötigen Verzug zurückzuführen. -/
theorem frage_umklassifizierung_bgld :
    AustrianLawLean.BgldGHOG.reduktionspflichtig 100 50 true = false := by
  decide

/-- **Frage:** Gilt die Haftungsobergrenze im Burgenland schon für das Rechnungsjahr 2018?
    **Antwort:** Nein. Das Gesetz ist nach § 7 auf die Rechnungsjahre ab 2019 anzuwenden; für 2018 hat das Modell keine Antwort
    (nicht geregelt). -/
theorem frage_geltung_bgld : AustrianLawLean.BgldGHOG.einhaltung 2018 0 1000000000 = none := by
  decide

/-- **Frage:** Darf eine Gemeinde in Salzburg eine Haftung übernehmen, die das Rechnungsjahr 2018 betrifft, wenn die Summe der
Haftungen die Obergrenze um einen Cent übersteigt?
    **Antwort:** Nein. Nach § 2 Abs 1 darf die Summe die Obergrenze nicht übersteigen; ab dem Rechnungsjahr 2018 (§ 8 Abs 1) gilt das
    ohne Rundung. Bei 10 Millionen Euro Bemessung ist die Grenze 7,5 Millionen Euro. -/
theorem frage_obergrenze_sbg :
    AustrianLawLean.SbgGHOG.einhaltung 2018 750000001 1000000000 = some nein := by
  decide

end AustrianLawLean.Fragen.Haftungsobergrenzen
