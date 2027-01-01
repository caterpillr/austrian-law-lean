import AustrianLawLean.SbgPSGPruefV.Ueberpruefung
import AustrianLawLean.KrntKWG2020.Weinbau
import AustrianLawLean.BgldWeinbauSchutzG.Weinbaukulturen
import AustrianLawLean.NOeWeinbauG.Weinbau

/-!
# Fragen: Pflanzenschutzgeräte in Salzburg, Weinbau in Kärnten, Niederösterreich und im Burgenland

Beispielfragen zur Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016 (Gesetzesnummer 20001054), zum Kärntner
Weinbaugesetz 2020 (20000379), zum NÖ Weinbaugesetz 2019 (20001272) und zum Burgenländischen Weinbaukulturenschutzgesetz 2024
(20001468), jeweils in der Fassung vom 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflanzenschutzSalzburgKaernten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ja nein offen)
open AustrianLawLean.SbgPSGPruefV.Ueberpruefung
open AustrianLawLean.KrntKWG2020.Weinbau

/-- **Frage (Salzburg):** Auf der Prüfplakette Ihrer beruflich verwendeten Feldspritze steht als Ende des Überprüfungsintervalls März 2027. Gilt die Plakette
noch am 31. Mai 2027?
**Antwort:** Ja, wenn sie lesbar ist und nicht für ungültig erklärt wurde. Sie läuft erst mit Ende des zweiten Monats nach dem
angegebenen Monat ab, ab 1. Juni 2027 gilt sie nicht mehr (§ 6 Abs 6 der Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016). -/
theorem frage_sbg_plakette_mai_2027 :
    plaketteWirkt ⟨⟨2027, 3, 15⟩, ja, false⟩ ⟨2027, 5, 31⟩ = ja ∧ plaketteWirkt ⟨⟨2027, 3, 15⟩, ja, false⟩ ⟨2027, 6, 1⟩ = nein :=
  ⟨rfl, rfl⟩

/-- **Frage (Salzburg):** Ihre beruflich verwendete Feldspritze ist bis 15. Juni 2027 überprüft, und Sie lassen sie schon am 20. März 2027 wieder prüfen.
Verlieren Sie dadurch die restliche Zeit?
**Antwort:** Nein, wenn das Gerät die Prüfung besteht und sie nicht von der Behörde angeordnet wurde. Bei einer Prüfung in den letzten
vier Monaten beginnt die neue Frist erst mit dem Ende der alten
(§ 4 Abs 2 der Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016). -/
theorem frage_sbg_vier_monate_alter_termin :
    naechsterBeginn ⟨2027, 6, 15⟩ ⟨2027, 3, 20⟩ = ⟨2027, 6, 15⟩ := rfl

/-- **Frage (Salzburg):** Ihre beruflich verwendete Feldspritze war bis 15. Juni 2027 überprüft, und Sie lassen sie erst am 1. Juli 2027 prüfen. Beginnt die
neue Frist rückwirkend am 15. Juni?
**Antwort:** Nein. Nach dem Ende der alten Frist beginnt die neue erst mit dem Prüftag
(§ 4 Abs 1 der Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016). -/
theorem frage_sbg_spaete_pruefung_neuer_beginn :
    naechsterBeginn ⟨2027, 6, 15⟩ ⟨2027, 7, 1⟩ = ⟨2027, 7, 1⟩ := rfl

/-- **Frage (Kärnten):** Sie wollen in Kärnten erst am 16. Februar 2027 die Genehmigung für zusätzliche
Weinreben (Neuauspflanzung) beantragen. Geht das noch?
**Antwort:** Nein. Anträge auf Neuauspflanzung sind nur vom 15. Jänner bis zum 15. Februar möglich
(§ 3 Abs 2 K-WG 2020). -/
theorem frage_krnt_antrag_16_februar :
    antragZeit 2027 ⟨2027, 2, 16⟩ = some nein ∧ antragZeit 2027 ⟨2027, 2, 15⟩ = some ja :=
  ⟨rfl, rfl⟩

/-- **Frage (Kärnten):** Sie haben in Kärnten 499 Quadratmeter Reben nur für den eigenen Haushalt. Kommt die Fläche in den
Weinbaukataster?
**Antwort:** Nein. Flächen unter 500 Quadratmetern nur zur Selbstversorgung sind davon ausgenommen
(§ 2 Z 2 und § 11 Abs 5 K-WG 2020). -/
theorem frage_krnt_kleinflaeche_kataster :
    imKatasterAufgenommen ⟨499, false, true⟩ = false ∧ imKatasterAufgenommen ⟨500, false, true⟩ = true :=
  ⟨rfl, rfl⟩

/-- **Frage (Niederösterreich):** Sie haben in Niederösterreich 2025 eine Genehmigung für neue Reben bekommen und nutzen sie bis zu
ihrem Ablauf nicht, weil Sie lange krank waren. Schützt Sie die Krankheit vor einer Strafe?
**Antwort:** Offen. Nach dem Landesgesetz ist die eigene Krankheit keine höhere Gewalt, nach dem Unionsrecht kann die Behörde bei
längerer Berufsunfähigkeit auf Antrag von der Strafe absehen
(§ 14 Abs 7 NÖ Weinbaugesetz 2019; Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013). -/
theorem frage_noe_krankheit :
    NOeWeinbauG.Weinbau.nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 0
      .krankheitDesInhabers = offen := rfl

/-- **Frage (Niederösterreich):** Sie wollen in Niederösterreich 2 000 Quadratmeter Reben zum Verkauf der Trauben außerhalb jeder
Weinbauflur neu setzen, ohne dass ein Teil der Parzelle in der Flur liegt. Ist das erlaubt?
**Antwort:** Nein. Solche Flächen dürfen nur innerhalb einer Weinbauflur bepflanzt werden; ausgenommen sind vor allem kleine Flächen für
den Haushalt und alte Bepflanzungen bis 27. Jänner 2015 in ihrem damaligen Umfang (§§ 3 und 17 NÖ Weinbaugesetz 2019). -/
theorem frage_noe_ausserhalb_der_flur :
    NOeWeinbauG.Weinbau.flurStehtNichtEntgegen NOeWeinbauG.Weinbau.musterBepflanzung ⟨2027, 1, 1⟩ = some nein := rfl

/-- **Frage (Burgenland):** Sie haben im Burgenland Netze gegen Stare mit 40 mm Maschenweite aus der Zeit der alten Verordnung. Dürfen Sie
diese 2027 noch verwenden?
**Antwort:** Nein. Alte Netze durften nur bis 1. März 2026 verwendet werden, seither sind höchstens 25 mal 25 mm erlaubt
(§ 15 Abs 1 Bgld. Weinbaukulturenschutzgesetz 2024). -/
theorem frage_bgld_alte_netze :
    BgldWeinbauSchutzG.Weinbaukulturen.netzGeeignet true (.rechteck 40 40) true ⟨2027, 8, 1⟩ = some false := rfl

/-- **Frage (Burgenland):** Sie wollen im Burgenland als berechtigte Person am 10. Juli Stare in Ihrem Weingarten in Rust zur Vergrämung
abschießen. Geht das schon?
**Antwort:** Nein. Abschüsse sind erst vom 15. Juli bis 15. November möglich, und auch dann nur unter weiteren Voraussetzungen
(§ 11 Abs 1 Bgld. Weinbaukulturenschutzgesetz 2024). -/
theorem frage_bgld_abschuss_10_juli :
    BgldWeinbauSchutzG.Weinbaukulturen.abschussErlaubt BgldWeinbauSchutzG.Weinbaukulturen.musterAbschuss ⟨2027, 7, 10⟩ = some nein := by
  decide +kernel

end AustrianLawLean.Fragen.PflanzenschutzSalzburgKaernten
