import AustrianLawLean.LandesAbg.NaturabgabenAllaussagen

/-!
# Fragen: Naturschutz- und Landschaftsabgaben der Länder (Aussagen für alle Eingaben)

Beispielfragen an `AustrianLawLean.LandesAbg.NaturabgabenAllaussagen` (Ergänzung zu `AustrianLawLean.Fragen.Landesabgaben1`). Die Antworten gelten im
Modell (siehe Dateikopf von `AustrianLawLean.LandesAbg.Naturabgaben`; Stand 7. 12. 2026, Rechenregel: Menge mal Satz, auf ganze Cent abgerundet).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Naturabgaben

open LandesAbg.Naturabgaben
open LandesAbg.NaturabgabenAllaussagen

/-! ## Schottergrube in Niederösterreich: mehrere Vorschreibungen -/

/-- **Frage:** Zwei Abbaubetreiber in Niederösterreich fördern zusammen 300 Tonnen Kies; zahlen sie, wenn sie getrennt abrechnen (zwei Mengen), mehr als bei gemeinsamer Abrechnung?
    **Antwort:** Nein, nach dem Modell nie mehr, höchstens einen Cent weniger bei einer Teilung in zwei Mengen (die Wahl der Vorschreibungseinheit ist nicht modelliert, in Wirklichkeit entsteht die Schuld je Betreiber im Vierteljahr): Der Betrag für eine Menge ist Menge mal Satz, abgerundet auf ganze Cent (Annahme 2 des Ausgangsmoduls; das Gesetz regelt die Rundung des Betrags nicht). Bei 24,6 Cent je Tonne (Landschaftsabgabeverordnung 2024) sind 300 Tonnen 73,80 Euro; eine Tonne allein 24 Cent. Beispiel: 2 × 1 Tonne kosten 24 + 24 = 48 Cent, zusammen 49 Cent; bewiesen ist die Grenze von einem Cent für zwei Teile. -/
theorem frage_noe_aufteilen :
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 300 = .cent 7380 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 1 = .cent 24 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 2 = .cent 49 ∧
    (∀ a b, ∃ x y z, betrag .niederoesterreich .stichtag2026 .geltend .lockergestein a = .cent x ∧
      betrag .niederoesterreich .stichtag2026 .geltend .lockergestein b = .cent y ∧
      betrag .niederoesterreich .stichtag2026 .geltend .lockergestein (a + b) = .cent z ∧ x + y ≤ z ∧ z ≤ x + y + 1) := by
  refine ⟨by decide, by decide, by decide, fun a b => betrag_zerlegt _ _ _ _ a b 2460 rfl⟩

/-! ## Der Satz im Gesetz und der Satz der Verordnung -/

/-- **Frage:** Kann es sein, dass in einem Land der Satz der Naturabgabe im Gesetz höher steht als der Satz, der nach der Verordnung der Landesregierung gilt?
    **Antwort:** Nein, nicht für die Sätze je Mengeneinheit des Abbaus in den gelesenen Rechtsquellen (Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg, Tirol): überall, wo Gesetzesbetrag und geltender Wert gelesen sind, liegt der geltende Wert nicht unter dem Betrag im Gesetz (Aussage über die gelesenen Zahlen, nicht über das Gesetz; die Tiroler Vorhaben außer Sportanlage sind nicht bewiesen). Beispiel Oberösterreich je Tonne: Gesetz 15,95 Cent, 2026 geltend 20,74 Cent. In Vorarlberg ist der geltende Wert nicht gelesen. -/
theorem frage_gesetz_gegen_verordnung :
    satz .oberoesterreich .stichtag2026 .grundbetrag .lockergestein = .satz 1595 ∧
    satz .oberoesterreich .stichtag2026 .geltend .lockergestein = .satz 2074 ∧
    satz .vorarlberg .stichtag2026 .geltend .lockergestein = .geltenderWertNichtGelesen ∧
    (∀ l f st g v, satz l f .grundbetrag st = .satz g → satz l f .geltend st = .satz v → g ≤ v) :=
  ⟨by decide, by decide, by decide, fun l f st g v hg hv => geltend_nicht_unter_grundbetrag l f st g v hg hv⟩

/-! ## Tiroler Sportanlage -/

/-- **Frage:** Wie groß muss eine Tiroler Sportanlage sein, damit die Naturschutzabgabe 2026 den Höchstbetrag erreicht?
    **Antwort:** Bei Flächen in ganzen m² (wie im Modell) mit 40 014 m²: Die Verordnung für 2026 setzt 1,17 Euro je m² und den Höchstbetrag 46 815,56 Euro fest; 40 013 m² ergeben 46 815,21 Euro, 40 014 m² würden 46 816,38 Euro ergeben und werden auf den Höchstbetrag gekappt (nach dem Gesetz mit 1,10 Euro und 44 000 Euro schon ab 40 000 m²; 39 999 m² ergeben dort 43 998,90 Euro). Gerechnet ist mit der bewilligten Fläche (Analogie zu VwGH Ra 2023/13/0005, der von der bewilligten Abbaumenge spricht) und mit dem Satz 2026 (Lesart, Annahme 5 des Ausgangsmoduls). -/
theorem frage_tirol_sportanlage :
    tirolVorhaben .stichtag2026 .geltend .sportanlage 40013 = .cent 4681521 ∧
    tirolVorhaben .stichtag2026 .geltend .sportanlage 40014 = .cent 4681556 ∧
    tirolVorhaben .stichtag2026 .grundbetrag .sportanlage 39999 = .cent 4399890 ∧
    tirolVorhaben .stichtag2026 .grundbetrag .sportanlage 40000 = .cent 4400000 ∧
    (∀ m, 40014 ≤ m → tirolVorhaben .stichtag2026 .geltend .sportanlage m = .cent 4681556) :=
  ⟨by decide, by decide, by decide, by decide, fun m h => (tirol_sport_grenze_geltend m).2 h⟩

/-! ## Bagatellgrenzen -/

/-- **Frage:** Ein Abbaubetrieb schuldet in einem Kalendervierteljahr in Niederösterreich 29,99 Euro Landschaftsabgabe. Muss er zahlen?
    **Antwort:** Nein, die Abgabe fällt nach der Bagatellgrenze nicht an (Schuld im Kalendervierteljahr unter 30 Euro, § 5 NÖ Landschaftsabgabegesetz 2007): bei 30,00 Euro schon (Oberösterreich: unter 120 Euro im Kalenderjahr). In Salzburg liegt die Grenze anders: keine Pflicht bei einer Jahressumme bis einschließlich 36 Euro, ab 36,01 Euro fällt sie an. -/
theorem frage_bagatelle :
    faelltAn .niederoesterreich 2999 = false ∧ faelltAn .niederoesterreich 3000 = true ∧
    faelltAn .oberoesterreich 11999 = false ∧ faelltAn .oberoesterreich 12000 = true ∧
    faelltAn .salzburg 3600 = false ∧ faelltAn .salzburg 3601 = true := by
  decide

end AustrianLawLean.Fragen.Naturabgaben
