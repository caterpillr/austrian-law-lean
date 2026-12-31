import AustrianLawLean.KtnJG.Verwertung

/-!
# Fragen: Jagdpacht und Gemeindejagd in Kärnten

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdpachtKaernten

open AustrianLawLean
open AustrianLawLean.Grundlagen.Wertung.Wertung

open KtnJG.Pacht in
/-- **Frage:** Sie jagen in Kärnten seit zwei Jahren und wollen ein Revier pachten. Geht das schon?
    **Antwort:** Nein. Es braucht eine gültige Jagdkarte durch drei volle Jahre ohne Unterbrechung; früher erworbene drei Jahre
    zählen auch (§ 18 Abs 1 lit b Kärntner Jagdgesetz 2000). -/
theorem ktn_pacht_drei_jahre_jagdkarte :
    geeignet ⟨2027, 1, 10⟩ false
      { geburt := ⟨1990, 5, 1⟩, karteVon := ⟨2025, 1, 1⟩, karteBis := ⟨2027, 12, 31⟩, karteZuVerweigern := nein,
        ewrOderOesterreich := true, genehmigungLandesregierung := false, ausgeschlossen := nein } = some nein := by decide +kernel

open KtnJG.Pacht in
/-- **Frage:** Dürfen in einem 300 ha großen Kärntner Revier ohne überwiegenden Bestand an Rot- oder Gamswild sechs Jäger
    ständig jagen?
    **Antwort:** Ja: je 50 ha eine Person. Ein für dieses Jagdgebiet bestelltes und angelobtes Jagdschutzorgan zählt nicht dazu
    (§ 19 Kärntner Jagdgesetz 2000). -/
theorem ktn_jaegerzahl_dreihundert_hektar :
    hoechstzahl 3000000 nein = some 6 ∧ hoechstzahlMitOrganen 3000000 nein 1 = some 7 := by decide

open KtnJG.Pacht in
/-- **Frage:** Der Pächter stirbt. Müssen die Erben den Kärntner Jagdpachtvertrag bis zum Ende der zehn Jahre weiterführen?
    **Antwort:** Nein. Erben und Verpächter können mit halbjähriger Frist zum Jahresende kündigen, also bis 30. Juni
    (§ 22 Kärntner Jagdgesetz 2000). -/
theorem ktn_pacht_tod_kuendigung :
    todKuendigungRechtzeitig 2027 ⟨2027, 6, 30⟩ = ja ∧ todKuendigungRechtzeitig 2027 ⟨2027, 7, 1⟩ = nein := by decide +kernel

open KtnJG.Pacht in
/-- **Frage:** Ihr Kärntner Jagdgebiet ist um genau ein Fünftel kleiner geworden. Können Sie als Pächter deshalb kündigen?
    **Antwort:** Nein, allein wegen der Fläche nicht: Dafür muss es mehr als ein Fünftel sein. Macht die Verkleinerung das
    Pachtverhältnis wirtschaftlich unzumutbar, kann trotzdem gekündigt werden; der Vertrag kann Abweichendes bestimmen
    (§ 23 Abs 5 und 6 Kärntner Jagdgesetz 2000). -/
theorem ktn_pacht_kuendigung_ein_fuenftel :
    kuendigungWegenFlaeche 1000000 800000 false = nein ∧ kuendigungWegenFlaeche 1000000 799999 false = ja ∧
    paechterDarfKuendigen nein ja = ja := by decide

open KtnJG.Verwertung in
/-- **Frage:** Sie sind Grundeigentümer in einer Kärntner Gemeindejagd. Die Gemeinde verständigt Sie nachweislich, an wen, zu
    welchem Zins und wie lange sie ohne Versteigerung verpachten will, setzt Ihnen eine angemessene Frist und weist auf die Folge
    des Schweigens hin. Sie sagen nichts. Zählt Ihr Schweigen als Zustimmung?
    **Antwort:** Ja. Wer sich nicht persönlich vor dem Gemeindeamt dagegen ausspricht, gilt als zustimmend
    (§ 33 Abs 3 Kärntner Jagdgesetz 2000). -/
theorem ktn_schweigen_ist_zustimmung :
    zustimmendeAusWiderspruechen true 3 0 = some 3 ∧ eigentuemerZustimmung ⟨3, 3, 300, 300⟩ = some true := by decide

open KtnJG.Verwertung in
/-- **Frage:** Darf eine Kärntner Gemeinde ihre Jagd ohne Versteigerung an den bisherigen Pächter vergeben, wenn sein
    Pachtzins im Vergleich mit den Gemeindejagden des Bezirks unverhältnismäßig niedrig ist?
    **Antwort:** Nein. Ein unverhältnismäßig niedriger Pachtzins widerspricht den Interessen der Land- und Forstwirtschaft
    (§ 33 Abs 1a Kärntner Jagdgesetz 2000). -/
theorem ktn_freie_hand_zins_zu_niedrig :
    freieHandVoraussetzungen ⟨2027, 1, 1⟩
      { geordneterBetrieb := ja, zinsUnverhaeltnismaessigNiedrig := ja, sonstigerWiderspruch := nein, eignung := ja,
        bisherigerPaechter := true,
        eigentuemerZugestimmt := true, ewr := true } = some nein := by decide

open KtnJG.Verwertung in
/-- **Frage:** Ihr Anteil am Pachtzins der Kärntner Gemeindejagd beträgt genau 9,50 Euro. Bekommen Sie das Geld?
    **Antwort:** Nein. Anteile bis 10 Euro verfallen zugunsten der Gemeinde (§ 35 Abs 4 Kärntner Jagdgesetz 2000). -/
theorem ktn_kleiner_anteil_verfaellt :
    verfaellt ⟨2027, 1, 10⟩ 100000 0 1 100 = some true := by decide

open KtnJG.Verwertung in
/-- **Frage:** Die Bezirkshauptmannschaft genehmigt die Vergabe der Gemeindejagd ohne Versteigerung nicht, und zwar nur wegen
    eines Verfahrensfehlers. Muss jetzt versteigert werden?
    **Antwort:** Das ist offen: Der Wortlaut lässt zwei Lesarten zu
    (§ 33 Abs 6 Kärntner Jagdgesetz 2000). -/
theorem ktn_versteigerung_nach_verfahrensfehler_offen :
    versteigerungNachVersagung false true = offen := by decide

end AustrianLawLean.Fragen.JagdpachtKaernten
