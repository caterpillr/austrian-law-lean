import AustrianLawLean.LandesAbg.Wohnsitzabgaben
import AustrianLawLean.LandesAbg.Naturabgaben
import AustrianLawLean.LandesAbg.Sonderabgaben

/-!
# Fragen: Landesabgaben, Rest, Teil 1 (Zweitwohnsitz, Naturschutz, Sonderabgaben)

Beispielfragen an die Module von AP 128a. Die Antworten gelten im Modell (siehe Dateikopf der Module): Bei den Wohnsitzabgaben ist der Satz der Gemeinde Eingabe und das Landesgesetz
(oder die Verordnung der Landesregierung) gibt den Rahmen; bei den Landesabgaben gibt das Land den Satz selbst. Wo kein Landesgesetz gefunden wurde, steht „nicht gefunden“, nicht „gibt es nicht“.
Stand 7.12.2026; Änderungen ab 1.1.2027 sind als eigene Fassung modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesabgaben1

/-! ## Die Tiroler Freizeitwohnsitzabgabe für 80 m² -/

open LandesAbg.Wohnsitzabgaben in
/-- **Frage:** Darf eine Tiroler Gemeinde für einen Freizeitwohnsitz mit 80 m² Nutzfläche 900 Euro im Jahr verlangen?
    **Antwort:** Nein: Für Freizeitwohnsitze mit mehr als 60 bis 90 m² liegt der Rahmen bei mindestens 340 Euro und höchstens 810 Euro (§ 4 Abs 3 lit c des Tiroler Freizeitwohnsitz- und Leerstandsabgabegesetzes).
    Die Landesregierung hat den Höchstbetrag mit der Verordnung LGBl. Nr. 85/2025 ab 1. 1. 2026 auf 893 Euro angehoben; auch das reicht nicht für 900 Euro. 893 Euro sind gerade noch zulässig. -/
theorem frage_tirol_freizeitwohnsitz :
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨80, 12, false, .c, 0⟩ 90000 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨80, 12, false, .c, 0⟩ 89300 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨80, 12, false, .c, 0⟩ 81000 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨80, 12, false, .c, 0⟩ 81001 = .ausserhalb := by
  decide

/-! ## Die Kärntner Zweitwohnungsabgabe ab 2027 -/

open LandesAbg.Wohnsitzabgaben in
/-- **Frage:** Kann in Kärnten eine Wohnung, an der 14 Wochen im Jahr keine Hauptwohnsitzmeldung vorliegt, der Zweitwohnungsabgabe unterliegen?
    **Antwort:** Ja, ab 1. 1. 2027: Nach § 2 des Kärntner Zweitwohnungsabgabegesetzes 2027 liegt eine Zweitwohnung vor, wenn in Summe mehr als zwölf Wochen im Abgabenzeitraum keine Meldung als Hauptwohnsitz besteht
    (vorbehaltlich der Ausnahmen des § 3). Das bis 31. 12. 2026 geltende K-ZWAG kennt keine solche Wochenschwelle; es stellt auf die Verwendung als Zweitwohnsitz ab. Zwölf Wochen genügen nicht. -/
theorem frage_kaernten_schwelle :
    ueberSchwelle .kaernten .zweitwohnsitz .ab2027 14 = some true ∧ ueberSchwelle .kaernten .zweitwohnsitz .ab2027 12 = some false ∧
    ueberSchwelle .kaernten .zweitwohnsitz .stichtag2026 14 = none := by
  decide

/-! ## Die Salzburger Leerstandsabgabe für eine Neubauwohnung ab 2027 -/

open LandesAbg.Wohnsitzabgaben in
/-- **Frage:** Darf eine Salzburger Gemeinde ab 2027 für eine leerstehende Neubauwohnung mit 100 m² 2.206 Euro im Jahr verlangen (das Doppelte von 1.103 Euro)?
    **Antwort:** Nein: Die Verordnung der Landesregierung LGBl. Nr. 114/2026 setzt den Höchstbetrag für Neubauwohnungen mit mehr als 70 bis 100 m² auf 2.205 Euro; die Neubaubeträge sind ab 2027 nicht überall das Doppelte der Beträge
    für sonstige Wohnungen. 2.205 Euro sind gerade noch zulässig. -/
theorem frage_salzburg_neubau :
    pruefe .salzburg .leerstand .ab2027 .geltend ⟨100, 12, true, .c, 0⟩ 220600 = .ausserhalb ∧
    pruefe .salzburg .leerstand .ab2027 .geltend ⟨100, 12, true, .c, 0⟩ 220500 = .innerhalb ∧
    pruefe .salzburg .leerstand .ab2027 .geltend ⟨100, 12, false, .c, 0⟩ 110300 = .innerhalb := by
  decide

/-! ## Die Niederösterreichische Landschaftsabgabe für 1.000 Tonnen Kies -/

open LandesAbg.Naturabgaben in
/-- **Frage:** Beträgt die Niederösterreichische Landschaftsabgabe für 1.000 Tonnen gewonnenen Kies 180 Euro?
    **Antwort:** Nein: Das Gesetz nennt 0,18 Euro je Tonne (§ 6 Abs 2 des NÖ Landschaftsabgabegesetzes 2007), die Landschaftsabgabeverordnung 2024 setzt für ab 1. 1. 2024 gewonnene Rohstoffe 0,246 Euro fest;
    das sind 246 Euro für 1.000 Tonnen. Ab 1. 1. 2027 setzt die Verordnung (LGBl. Nr. 62/2026) 0,262 Euro fest, also 262 Euro für 1.000 Tonnen. -/
theorem frage_noe_landschaftsabgabe :
    betrag .niederoesterreich .stichtag2026 .grundbetrag .lockergestein 1000 = .cent 18000 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 1000 = .cent 24600 ∧
    betrag .niederoesterreich .ab2027 .geltend .lockergestein 1000 = .cent 26200 := by
  decide

/-! ## Der Wiener Sportförderungsbeitrag -/

open LandesAbg.Sonderabgaben in
/-- **Frage:** Beträgt der Wiener Sportförderungsbeitrag für ein Spiel mit 10.000 Euro Eintrittsentgelt (ohne Umsatzsteuer) noch 1.000 Euro (10 vH)?
    **Antwort:** Nein: Seit 1. 3. 2026 beträgt er 12,5 vH des Entgelts (§ 3 des Wiener Sportförderungsbeitragsgesetzes 2012, LGBl. Nr. 3/2026), das sind 1.250 Euro; ermäßigt werden kann er auf 6 vH (600 Euro).
    Bis 28. 2. 2026 waren es 10 vH. -/
theorem frage_wien_sport :
    sportBeitrag .abMaerz2026 false 1000000 0 = 125000 ∧ sportBeitrag .abMaerz2026 true 1000000 0 = 60000 ∧
    sportBeitrag .bisFebruar2026 false 1000000 0 = 100000 := by
  decide

end AustrianLawLean.Fragen.Landesabgaben1
