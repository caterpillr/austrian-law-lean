import AustrianLawLean.LandesAbg.WindkraftAllaussagen

/-!
# Fragen: Burgenländische Windkraft- und Photovoltaikabgabe für alle Anlagen

Beispielfragen zu `LandesAbg.WindkraftAllaussagen`. Die Antworten gelten im Modell von `LandesAbg.Windkraft` (§ 22e Bgld. RPG 2019 und Verordnung zur Bemessungsgrundlage,
geltende Fassung vom 7. 12. 2026; die Erhöhung ab 2026 ist dort nicht gelesen und daher kein Wert). Jede Frage nennt ein Zahlenbeispiel.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Windkraftabgabe

open LandesAbg.Windkraft LandesAbg.WindkraftAllaussagen

/-- **Frage:** Zahlt eine ältere Windkraftanlage (schon vor LGBl. Nr. 42/2022 genehmigt und fertiggestellt) je Megawatt jemals mehr als eine neue Anlage?
    **Antwort:** Nein, im Modell nicht: Im selben Jahr der Entrichtung zahlt sie nie mehr, und ab dem fünften Jahr der Abgabenpflicht genau gleich viel (Verordnung § 2 Abs 2 und 3, Staffel von 800 bis 3 000 Euro vor der Erhöhung).
    Beispiel 2025: zweites Jahr 1 844,23 Euro, achtes Jahr 4 098,30 Euro je Megawatt, die Neuanlage 4 098,30 Euro. -/
theorem frage_altanlage_nie_mehr :
    (∀ (a : Anlage) (j : Nat), 1 ≤ j → ∀ jahr x y, centJeMW a (.bestand j) jahr = .cent x → centJeMW a .neu jahr = .cent y → x ≤ y) ∧
    (∀ (a : Anlage) (j jahr : Nat), 5 ≤ j → centJeMW a (.bestand j) jahr = centJeMW a .neu jahr) ∧
    centJeMW .wind (.bestand 2) 2025 = .cent 184423 ∧ centJeMW .wind (.bestand 8) 2025 = .cent 409830 ∧ centJeMW .wind .neu 2025 = .cent 409830 :=
  ⟨fun a _ h1 jahr x y hx hy => bestand_nie_mehr_als_neu a h1 jahr x y hx hy,
   fun a j jahr h => bestand_ab_fuenf_gleich_neu a j jahr h, by decide⟩

/-- **Frage:** Gibt es für eine Neuanlage 2026 schon einen Betrag je Megawatt, etwa weil die Abgabe „gleich bleibt“?
    **Antwort:** Nein, im Modell nicht: Einen Betrag kennt das Modell nur für 2025 (Windkraft und Photovoltaik) sowie für Windkraft 2023 und 2024. Für jedes andere Jahr ist es eine Lücke:
    Die jährliche marktpreisabhängige Erhöhung (§ 22e Abs 6) für 2026 ist im RIS nicht gelesen, und „unverändert“ wäre eine Annahme.
    Beispiel: Windkraft 2025 4 098,30 Euro je Megawatt, 2026 kein Wert. -/
theorem frage_betrag_2026 :
    (∀ (a : Anlage) (jahr : Nat), (∃ c, centJeMW a .neu jahr = .cent c) ↔ (jahr = 2025 ∨ (a = .wind ∧ (jahr = 2023 ∨ jahr = 2024)))) ∧
    centJeMW .wind .neu 2025 = .cent 409830 ∧ centJeMW .wind .neu 2026 = .luecke .erhoehungNichtGelesen :=
  ⟨betrag_gelesen_gdw, by decide⟩

/-- **Frage:** Bekommt eine Gemeinde für ein ganzes Megawatt Windkraft einer Neuanlage 2025 mehr als das Land?
    **Antwort:** Nein, im Modell nicht (nur Neuanlagen; Altanlagen haben eigene Gemeindestufen, nicht modelliert; Lesart: die Gemeindebeträge des § 22e Abs 2 gelten ohne weitere Verordnung): Die Gemeinde bekommt genau 1 500 Euro je Megawatt, das Land den Rest von 2 598,30 Euro; bei Photovoltaik 700 gegen 1 212,54 Euro.
    Beispiel: 3 Megawatt Windkraft 2025: Gemeinde 4 500 Euro, Land 7 794,90 Euro. -/
theorem frage_gemeinde_land :
    (∀ (a : Anlage) (mw : Nat), 1 ≤ mw → ∃ gem land, verteilung a .neu 2025 (1000 * mw) = .geteilt gem land ∧ gem < land) ∧
    verteilung .wind .neu 2025 3000 = .geteilt 450000 779490 :=
  ⟨fun a mw h => land_mehr_als_gemeinde a mw h, by decide⟩

/-- **Frage:** Wird die erste Abgabe für eine im Oktober fertiggestellte Anlage erst im nächsten Jahr fällig?
    **Antwort:** Ja, im Modell (Lesart: Ende des dritten Folgemonats, § 22e Abs 4): Bei Fertigstellung im Oktober, November oder Dezember fällt die erste Fälligkeit ins Folgejahr, bei Fertigstellung bis September nicht.
    Beispiel: September 2025: Ende Dezember 2025, Oktober 2025: Ende Jänner 2026. -/
theorem frage_erste_faelligkeit :
    (∀ jahr monat, 1 ≤ monat → monat ≤ 12 → ((erstfaelligkeit jahr monat).1 = jahr + 1 ↔ 10 ≤ monat)) ∧
    erstfaelligkeit 2025 9 = (2025, 12) ∧ erstfaelligkeit 2025 10 = (2026, 1) :=
  ⟨fun jahr monat h1 h2 => erstfaelligkeit_folgejahr_gdw jahr monat h1 h2, by decide⟩

end AustrianLawLean.Fragen.Windkraftabgabe
