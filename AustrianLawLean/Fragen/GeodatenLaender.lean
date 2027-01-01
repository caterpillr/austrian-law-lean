import AustrianLawLean.GeoDIG.Gemeinsam
import AustrianLawLean.OoeGeoDIG.Zugang
import AustrianLawLean.OoeGeoDIG.Entgelt
import AustrianLawLean.TirGeoDIG.Zugang
import AustrianLawLean.TirGeoDIG.Entgelt
import AustrianLawLean.VlbgGeoDIG.Zugang
import AustrianLawLean.VlbgGeoDIG.Entgelt

/-!
# Fragen: Geodaten der Länder Oberösterreich, Tirol und Vorarlberg

Beispielfragen an die Module `AustrianLawLean.GeoDIG`, `AustrianLawLean.OoeGeoDIG`, `AustrianLawLean.TirGeoDIG` und
`AustrianLawLean.VlbgGeoDIG` (Geodateninfrastrukturgesetze der drei Länder, Fassung ab 1. Jänner 2027). Die Antworten
setzen die Fassung ab 1. Jänner 2027 voraus. Beträge sind hier Beispiele in Cent. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GeodatenLaender

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- **Frage:** Darf das Land Oberösterreich für das Herunterladen von Geodaten Geld verlangen, auch wenn es mehr einnimmt als die Kosten?
    **Antwort:** Ja, soweit keine andere Vorschrift die Unentgeltlichkeit oder geringere Entgelte vorsieht: Die Einnahmen insgesamt
    dürfen die Kosten zuzüglich einer angemessenen Gewinnspanne nicht übersteigen (§ 9 Abs 3 Oö. Geodateninfrastrukturgesetz). Das Beispiel: 1 100 Euro bei 1 000 Euro Kosten und 100 Euro Spanne ja, 1 101 Euro nein. -/
theorem frage_ooe_download_deckel :
    AustrianLawLean.OoeGeoDIG.entgeltErlaubt .download nein nein 110000 100000 10000 = ja ∧
    AustrianLawLean.OoeGeoDIG.entgeltErlaubt .download nein nein 110100 100000 10000 = nein := by
  decide

/-- **Frage:** Darf das Land Oberösterreich die Suche im Geodatenportal kostenpflichtig machen?
    **Antwort:** Nein. Suchdienste sind unentgeltlich zur Verfügung zu stellen (§ 9 Abs 1 Oö. Geodateninfrastrukturgesetz). -/
theorem frage_ooe_suche_unentgeltlich :
    AustrianLawLean.OoeGeoDIG.entgeltErlaubt .suche offen offen 0 0 0 = nein := by
  decide

/-- **Frage:** Darf das Land Oberösterreich den öffentlichen Zugang zu Emissionsdaten über die Netzdienste nur deshalb beschränken, weil darin personenbezogene Daten stehen?
    **Antwort:** Nein. Bei Emissionen dürfen die Gründe der Vertraulichkeit personenbezogener Daten und des Umweltschutzes nicht für eine Beschränkung
    herangezogen werden (§ 8 Abs 5 Oö. Geodateninfrastrukturgesetz). -/
theorem frage_ooe_emission_personenbezug :
    AustrianLawLean.OoeGeoDIG.beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein⟩ = nein := by
  decide

/-- **Frage:** Darf das Land Tirol die Nutzung von Geodaten durch eine Landesbehörde ausschließen, wenn dadurch ein laufendes Gerichtsverfahren gefährdet würde?
    **Antwort:** Ja (§ 10 Abs 2 lit a Tiroler Geodateninfrastrukturgesetz). Das gilt für Gerichtsverfahren und für strafrechtliche Untersuchungen. -/
theorem frage_tirol_nutzung_gericht :
    AustrianLawLean.TirGeoDIG.nutzungAusgeschlossen ⟨ja, nein, nein, nein, nein⟩ = ja := by
  decide

/-- **Frage:** Muss das Land Tirol einen neu gesammelten Geodatensatz binnen zwei Jahren interoperabel verfügbar machen?
    **Antwort:** Ja, binnen 24 Monaten nach Erlassung der Durchführungsbestimmungen (§ 5 Abs 2 und 3 lit a Tiroler Geodateninfrastrukturgesetz; die Nutzung durch andere Behörden regelt § 10 ohne Frist).
    Wann diese Erlassung war, ist in diesem Modell nicht angegeben. Bestehende Datensätze haben sieben Jahre (84 Monate). -/
theorem frage_tirol_zwei_jahre :
    interoperabilitaetMonate ja = some 24 ∧ interoperabilitaetMonate nein = some 84 := by
  decide

/-- **Frage:** Darf das Land Vorarlberg für das Herunterladen eines Dokuments mehr verlangen als die Grenzkosten?
    **Antwort:** Nein. Das Entgelt für einen Download ist auf die Grenzkosten des Dokuments beschränkt (§ 10 Abs 3 Landes-Geodateninfrastrukturgesetz
    Vorarlberg). Das Beispiel: 10 Euro bei 10 Euro Grenzkosten ja, 11 Euro nein. -/
theorem frage_vlbg_download_grenzkosten :
    AustrianLawLean.VlbgGeoDIG.entgeltErlaubt .download nein nein 1000 1000 = ja ∧
    AustrianLawLean.VlbgGeoDIG.entgeltErlaubt .download nein nein 1100 1000 = nein := by
  decide

/-- **Frage:** Darf das Land Vorarlberg den öffentlichen Zugang zu Emissionsdaten (außer in Suchdiensten) wegen eines überwiegenden Geheimhaltungsinteresses von Personen beschränken?
    **Antwort:** Ja, wenn die Abwägung im Einzelfall das ergibt. Der Personenbezug bleibt bei Emissionen ein Grund, wenn ein überwiegendes
    Geheimhaltungsinteresse besteht (§ 9 Abs 2 lit e, Abs 3 und 4 Landes-Geodateninfrastrukturgesetz Vorarlberg). -/
theorem frage_vlbg_emission_personenbezug :
    AustrianLawLean.VlbgGeoDIG.beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein, nein⟩ = ja := by
  decide

/-- **Frage:** Darf das Land Vorarlberg Daten über Emissionen mit dem Hinweis auf ein Geschäftsgeheimnis zurückhalten?
    **Antwort:** Nein. Bei Emissionen kann sich die Beschränkung nicht auf das Geschäftsgeheimnis berufen
    (§ 9 Abs 4 Landes-Geodateninfrastrukturgesetz Vorarlberg, der lit c ausnimmt). -/
theorem frage_vlbg_emission_geschaeft :
    AustrianLawLean.VlbgGeoDIG.beschraenkt .download ja ⟨nein, nein, nein⟩ ⟨nein, nein, ja, nein, nein, nein, nein⟩ = nein := by
  decide

end AustrianLawLean.Fragen.GeodatenLaender
