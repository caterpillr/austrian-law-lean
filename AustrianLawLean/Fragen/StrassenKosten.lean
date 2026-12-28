import AustrianLawLean.KtnStrG.Kostentragung
import AustrianLawLean.KtnStrG.Einreihung
import AustrianLawLean.KtnStrG.Laerm
import AustrianLawLean.VbgStrG.Tunnel

/-!
# Fragen: Straßenkosten, Öffentlichkeit, Lärmkarten und Tunnelvideo in Kärnten und Vorarlberg

Beispielfragen an die Module `KtnStrG.Kostentragung`, `KtnStrG.Einreihung`, `KtnStrG.Laerm`, `KtnStrG.Tunnel` und
`VbgStrG.Tunnel`. Die Antworten gelten im Modell (siehe Dateikopf der Module), Stand der Landesgesetze laut RIS am 28. 12. 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenKosten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ihre Gemeinde in Kärnten und das Land einigen sich nicht über die Kosten einer Bushaltestelle an einer Landesstraße.
Muss die Gemeinde alles zahlen (§ 16 Abs 4)?
**Antwort:** Nein. Ohne Einigung und ohne alten Schlüssel zahlen seit 1. Juli 2023 Land und Gemeinde je die Hälfte. -/
theorem frage_ktn_haltestelle :
    AustrianLawLean.KtnStrG.Kostentragung.haltestelleGemeinde ⟨2026, 6, 1⟩ none 10_000_000 = some 5_000_000 := by decide +kernel

/-- **Frage:** Eine Landesstraße in Kärnten wird im Ortsgebiet wegen eines Gehsteigs in Herstellung teurer, ohne dass die Gemeinde eine besondere Ausführung verlangt hat. Trägt die Gemeinde diese
Mehrkosten ganz (§ 26 Abs 2)?
**Antwort:** Nein. Seit 1. Juli 2023 trägt sie diese Mehrkosten zur Hälfte; davor trug sie sie ganz. -/
theorem frage_ktn_ortsmehrkosten :
    AustrianLawLean.KtnStrG.Kostentragung.ortsMehrkostenGemeinde ⟨2026, 6, 1⟩ false 8_000_000 = some 4_000_000 := by decide +kernel

/-- **Frage:** Darf eine Kärntner Gemeinde Anlieger zu den Kosten einer Verbindungsstraße heranziehen, wenn deren Verkehrsbedürfnis
das öffentliche Interesse nicht übersteigt (§ 25 Abs 1)?
**Antwort:** Nein. Dieser Überschuss ist eine der beiden Voraussetzungen. -/
theorem frage_ktn_anlieger :
    AustrianLawLean.KtnStrG.Kostentragung.anliegerHeranziehbar ⟨2026, 6, 1⟩ .nein .ja = some .nein := by decide

/-- **Frage:** Sie haben in Kärnten am 1. Juni 2026 beantragt, die Öffentlichkeit eines Weges festzustellen. Darf der Bürgermeister
mit dem Bescheid bis Weihnachten warten (§ 60 Abs 1)?
**Antwort:** Nein. Die Höchstfrist von sechs Monaten ist mit dem 1. Dezember 2026 abgelaufen. -/
theorem frage_ktn_bescheid :
    AustrianLawLean.KtnStrG.Einreihung.bescheidInHoechstfrist ⟨2026, 6, 1⟩ ⟨2026, 12, 23⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihr Weg wird in Kärnten als öffentlich festgestellt, der Grund bleibt Ihrer. Können Sie die Ablöse verlangen
(§ 60 Abs 2)?
**Antwort:** Ja. Der Privateigentümer kann die Ablösung des Grunds verlangen. -/
theorem frage_ktn_abloese : AustrianLawLean.KtnStrG.Einreihung.abloeseVerlangbar true true = true := by decide

/-- **Frage:** Eine Straße in Kärnten hat genau drei Millionen Kraftfahrzeuge im Jahr. Ist sie eine Hauptverkehrsstraße im Sinn
des Lärmteils (§ 66 lit g)?
**Antwort:** Nein. Das Gesetz verlangt mehr als drei Millionen. -/
theorem frage_ktn_hauptverkehrsstrasse :
    AustrianLawLean.KtnStrG.Laerm.hauptverkehrsstrasse true 3_000_000 = false := by decide

/-- **Frage:** Ein Videobild aus einem Tunnel auf einer Kärntner Landesstraße wurde vor vier Tagen aufgezeichnet, es gab keine
Gefahr. Darf es noch erkennbar gespeichert sein (§ 63a Abs 3)?
**Antwort:** Nein. Nach 72 Stunden ist es zu löschen oder Personen und Kennzeichen sind unkenntlich zu machen. -/
theorem frage_ktn_tunnelvideo :
    AustrianLawLean.KtnStrG.Tunnel.speicherung ⟨2026, 6, 5⟩ (96 * 60) false .nein = some .loeschenOderUnkenntlich := by decide

/-- **Frage:** Darf in Vorarlberg der Erhalter einer Gemeindestraße ihren Tunnel mit Video überwachen (§ 40 Abs 1)?
**Antwort:** Ja, wenn das zur Beurteilung und Beseitigung von Gefahrensituationen erforderlich ist. -/
theorem frage_vbg_gemeindetunnel :
    AustrianLawLean.VbgStrG.Tunnel.ueberwachenErlaubt ⟨2026, 6, 1⟩ .gemeindestrasse .ja = some .ja := by decide

/-- **Frage:** Eine Videoaufzeichnung in einem Vorarlberger Tunnel ist 72 Stunden und eine Minute alt und wurde nie wegen einer
Gefahr verarbeitet. Genügt es, die Gesichter unkenntlich zu machen (§ 40 Abs 5)?
**Antwort:** Nein. Vorarlberg nennt nur das Löschen; das Unkenntlichmachen steht im Kärntner Gesetz. -/
theorem frage_vbg_loeschen :
    AustrianLawLean.VbgStrG.Tunnel.speicherung ⟨2026, 6, 1⟩ (72 * 60 + 1) false .nein = some .loeschen := by decide

end AustrianLawLean.Fragen.StrassenKosten
