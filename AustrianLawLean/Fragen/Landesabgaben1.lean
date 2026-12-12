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

/-! ## Die Vorarlberger Zweitwohnungsabgabe für große Wohnungen -/

open LandesAbg.Wohnsitzabgaben in
/-- **Frage:** Ist in einer Vorarlberger Gemeinde, in der bei mehr als 30 % der Wohnungen keine Hauptwohnsitzmeldung vorliegt, nach den Beträgen des Gesetzes der Höchstbetrag der Zweitwohnungsabgabe für eine Wohnung mit 200 m² Geschoßfläche höher als für eine mit 150 m²?
    **Antwort:** Nein: § 5 Abs 1 des Zweitwohnungsabgabegesetzes erlaubt dort höchstens 18,50 Euro je m² und zusätzlich höchstens 2.775 Euro im Jahr; 150 m² mal 18,50 Euro sind schon 2.775 Euro. Für beide Wohnungen ist der Höchstbetrag 2.775 Euro, ein Cent mehr liegt darüber.
    Legt die Gemeinde einen niedrigeren Satz je m² fest (etwa 12 Euro), ist die Abgabe für 200 m² (2.400 Euro) trotzdem höher als für 150 m² (1.800 Euro); beide liegen im Rahmen.
    Das gilt für die Beträge im Gesetz; die Beträge nach der jährlichen Indexänderung (§ 5 Abs 3) sind im Modell nicht gelesen. -/
theorem frage_vorarlberg_150 :
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .a, 0⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .a, 0⟩ = .rahmen ⟨0, 277500⟩ ∧
    pruefe .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .a, 0⟩ 277501 = .ausserhalb ∧
    pruefe .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .a, 0⟩ 180000 = .innerhalb ∧
    pruefe .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .a, 0⟩ 240000 = .innerhalb := by
  decide

/-! ## Die Tiroler Mindestbeträge bei größeren Freizeitwohnsitzen -/

open LandesAbg.Wohnsitzabgaben in
/-- **Frage:** Kann ein Jahresbetrag von 200 Euro für einen Tiroler Freizeitwohnsitz mit 30 m² Nutzfläche zulässig sein, für einen mit 31 m² aber nicht?
    **Antwort:** Ja: Bis 30 m² liegt der Rahmen bei 115 bis 309 Euro (§ 4 Abs 3 lit a TFLAG, Höchstbetrag nach der Verordnung LGBl. Nr. 85/2025), von mehr als 30 m² bis 60 m² verlangt lit b mindestens 230 Euro.
    In Tirol steigt mit der Fläche auch der Mindestbetrag. Außerhalb der Tiroler Freizeitwohnsitzabgabe gibt es im Modell keinen Mindestbetrag; dort bleibt ein Betrag, der für eine Wohnung im Rahmen liegt, für dieselbe Wohnung mit größerer Fläche im Rahmen (`innerhalb_bleibt_ausser_tirol`, für Länder, für die das Modell einen Rahmen liefert; in Vorarlberg nach den Beträgen des Gesetzes). -/
theorem frage_tirol_mindestbetrag :
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, 0⟩ 20000 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨31, 12, false, .c, 0⟩ 20000 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨31, 12, false, .c, 0⟩ 23000 = .innerhalb := by
  decide

/-! ## Die Salzburger Anpassung der Höchstbeträge ab 2027 -/

open LandesAbg.Wohnsitzabgaben in
/-- **Frage:** Ergeben sich die Salzburger Höchstbeträge der Zweitwohnsitz- und der Leerstandsabgabe ab 2027 aus denen ab 2025 mit einer Erhöhung um 5 % und kaufmännischer Rundung auf ganze Euro?
    **Antwort:** Ja: Jeder Betrag der Verordnung LGBl. Nr. 114/2026, für sonstige Wohnungen wie für Neubauwohnungen, ist der Betrag der Verordnung ab 2025 mal 1,05, auf ganze Euro gerundet (für mehr als 70 bis 100 m² werden aus 1.050 Euro 1.102,50 Euro, gerundet 1.103 Euro).
    Einen Faktor nennt die Verordnung nicht; er ist nachgerechnet und auf vier Kommastellen der einzige, der passt (gerundete Beträge lassen ein schmales Intervall um 1,05 offen). -/
theorem frage_salzburg_fuenf_prozent :
    sbg2026.map (anpassenEuro · 105 100) = sbg2027 ∧
    (sbg2026.map (· * 2)).map (anpassenEuro · 105 100) = sbg2027Neubau ∧ anpassenEuro 105000 105 100 = 110300 := by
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
