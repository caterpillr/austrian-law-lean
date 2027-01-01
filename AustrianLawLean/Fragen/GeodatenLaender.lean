import AustrianLawLean.GeoDIG.Gemeinsam
import AustrianLawLean.OoeGeoDIG.Zugang
import AustrianLawLean.OoeGeoDIG.Entgelt
import AustrianLawLean.VlbgGeoDIG.Entgelt

/-!
# Fragen: Geodaten der Länder Oberösterreich und Vorarlberg

Beispielfragen an die Module `OoeGeoDIG.Zugang`, `OoeGeoDIG.Entgelt` und `VlbgGeoDIG.Entgelt` (Geodateninfrastrukturgesetze, Fassung
ab 1. Jänner 2027). Beträge sind hier Beispiele in Cent. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GeodatenLaender

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- **Frage:** Sie suchen im Geodatenportal des Landes Oberösterreich nach Karten und Datensätzen. Darf das Land dafür Geld verlangen?
    **Antwort:** Nein. Suchdienste und Darstellungsdienste muss das Land der Öffentlichkeit grundsätzlich unentgeltlich anbieten; für die
    Darstellung darf es nur ein Entgelt verlangen, das die Wartung sichert (§ 9 Abs 1 und 2 Oö. Geodateninfrastrukturgesetz). Für die Suche
    gibt es keine solche Ausnahme. -/
theorem frage_ooe_suche_unentgeltlich :
    AustrianLawLean.OoeGeoDIG.entgeltErlaubt .suche offen offen 0 0 0 = nein := by
  decide

/-- **Frage:** Sie laden beim Land Vorarlberg ein Geodaten-Dokument herunter, und keine andere Vorschrift macht den Download unentgeltlich
    oder billiger. Darf das Land mehr verlangen als die Grenzkosten des Dokuments, zum Beispiel 11 Euro bei 10 Euro Grenzkosten?
    **Antwort:** Nein. Das Entgelt für einen Download ist auf die Kosten beschränkt, die durch Anonymisierung, Vervielfältigung,
    Bereitstellung und Verbreitung des Dokuments zusätzlich entstehen. 10 Euro bei 10 Euro Grenzkosten sind zulässig (§ 10 Abs 3
    Landes-Geodateninfrastrukturgesetz Vorarlberg). -/
theorem frage_vlbg_download_grenzkosten :
    AustrianLawLean.VlbgGeoDIG.entgeltErlaubt .download nein nein 1000 1000 = ja ∧
    AustrianLawLean.VlbgGeoDIG.entgeltErlaubt .download nein nein 1100 1000 = nein := by
  decide

/-- **Frage:** Sie möchten in Oberösterreich Karten zu Emissionen in die Umwelt ansehen. Darf das Land den Zugang allein deshalb
    sperren, weil darin personenbezogene Daten stehen?
    **Antwort:** Nein. Bei Emissionen darf das Land die Sperre nicht auf die Vertraulichkeit personenbezogener Daten oder auf den
    Umweltschutz stützen. Andere Gründe, etwa die öffentliche Sicherheit, bleiben möglich (§ 8 Abs 5 Oö. Geodateninfrastrukturgesetz). -/
theorem frage_ooe_emission_personenbezug :
    AustrianLawLean.OoeGeoDIG.beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein⟩ = nein := by
  decide

end AustrianLawLean.Fragen.GeodatenLaender
