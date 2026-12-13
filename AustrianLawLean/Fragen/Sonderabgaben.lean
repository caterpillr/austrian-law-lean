import AustrianLawLean.LandesAbg.SonderabgabenAllaussagen

/-!
# Fragen: Landes-Sonderabgaben für alle Eingaben (ORF-Zuschlag, Motorbootabgabe, Seuchenvorsorge, Bauabgabe)

Beispielfragen zu `LandesAbg.SonderabgabenAllaussagen`. Die Antworten gelten im Modell von `LandesAbg.Sonderabgaben` (Stand 7. 12. 2026; Rundungen und die Werte ab 2027 als dort beschriebene Lesart).
Jede Frage fragt nach allen Fällen und nennt ein Zahlenbeispiel. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sonderabgaben

open LandesAbg.Sonderabgaben LandesAbg.SonderabgabenAllaussagen

/-! ## Landesabgabe zum ORF-Beitrag: Steiermark gegen Kärnten -/

/-- **Frage:** Kann ein Haushalt mit einem oder mehreren ORF-Beiträgen in der Steiermark weniger an Landesabgabe zum ORF-Beitrag zahlen als in Kärnten?
    **Antwort:** Nein, im Modell nicht: Für jede Zahl von mindestens einem ORF-Beitrag ist die steirische Abgabe (4,70 Euro je Beitrag) höher als die Kärntner (30 vH von 15,30 Euro, auf zehn Cent gerundet).
    Beispiel: ein Beitrag 4,70 gegen 4,60 Euro, hundert Beiträge 470 gegen 459 Euro. In Tirol (20 vH) ist sie für jede Zahl nie höher als in Kärnten. -/
theorem frage_orf_steiermark_kaernten :
    (∀ n, 1 ≤ n → prozentAbgabe 30 (n * ORFBeitrG.Beitragspflicht.beitragMonat) < n * 470) ∧
    orfLandesabgabe .steiermark 1 = some 470 ∧ orfLandesabgabe .kaernten 1 = some 460 ∧
    orfLandesabgabe .steiermark 100 = some 47000 ∧ orfLandesabgabe .kaernten 100 = some 45900 := by
  exact ⟨fun n h => orf_kaernten_lt_steiermark n h, by decide⟩

/-! ## Kärntner Motorbootabgabe zum Jahreswechsel 2027 -/

/-- **Frage:** Wird die Kärntner Motorbootabgabe mit dem Jahreswechsel 2027 für ein Boot (jede Leistung, jede Antriebsart) niedriger?
    **Antwort:** Nein, im Modell nicht: Für jede Leistung und jede Antriebsart ist der Monatsbetrag 2027 nicht niedriger als der geltende Wert 2026 (Verordnung LGBl. Nr. 93/2024), und zwar bei jeder der beiden Stufen 2027 (Betrag des Gesetzes oder geltender Wert; Lesart: das Gesetz nennt die Beträge ab 2027 selbst, eine spätere Verordnung wurde nicht gefunden).
    Beispiel: 20 kW ohne Elektroantrieb 49,80 Euro 2026, 74,80 Euro ab 2027. Befreit bleibt, wer unter 1 kW (E-Antrieb unter 4,4 kW) hat, in beiden Jahren. -/
theorem frage_motorboot_2027 :
    (∀ s elektro k, betragCent (motorboot .stichtag2026 .geltend elektro k) ≤ betragCent (motorboot .ab2027 s elektro k)) ∧
    betragCent (motorboot .stichtag2026 .geltend false 200) = 4980 ∧ betragCent (motorboot .ab2027 .geltend false 200) = 7480 := by
  exact ⟨fun s elektro k => motorboot_2027_nicht_niedriger .geltend s elektro k, by decide⟩

/-! ## Niederösterreichische Seuchenvorsorgeabgabe bei größerem Müllbehälter -/

/-- **Frage:** Steigt die Niederösterreichische Seuchenvorsorgeabgabe bei einem Restmüllbehältervolumen von mehr als 3.500 Litern mit jeweils weiteren angefangenen 1.000 Litern um denselben Betrag?
    **Antwort:** Ja, im Modell: Ab 3.500 Litern kostet jede weiteren 1.000 Liter gleich viel mehr (2026 4,40 Euro; bewiesen ist die gleiche Stufenhöhe für jedes Volumen ab 3.500 Litern, die Rechnung je angefangene 1.000 Liter ist die Definition im Modell).
    Beispiel 2026: 3.500 Liter 15,00 Euro, 4.500 Liter 19,40 Euro, 5.500 Liter 23,80 Euro. -/
theorem frage_seuche_stufen :
    (∀ l, 3500 ≤ l → seuche .stichtag2026 .geltend (l + 1000) = seuche .stichtag2026 .geltend l + (seuche .stichtag2026 .geltend 4500 - seuche .stichtag2026 .geltend 3500)) ∧
    seuche .stichtag2026 .geltend 3500 = 1500 ∧ seuche .stichtag2026 .geltend 4500 = 1940 ∧ seuche .stichtag2026 .geltend 5500 = 2380 := by
  exact ⟨fun l h => seuche_schritt .stichtag2026 .geltend h, by decide⟩

/-! ## Steirische Bauabgabe: Erdgeschoss gegen Obergeschoss -/

/-- **Frage:** Wird die Steirische Bauabgabe niedriger, wenn ich Bruttogeschoßfläche vom Obergeschoss ins Erdgeschoss verlege?
    **Antwort:** Nein: Das Erdgeschoss zählt zur Gänze, die übrigen Geschosse zur Hälfte (§ 15 Baugesetz); Fläche im Erdgeschoss ist nie billiger als dieselbe Fläche in einem übrigen Geschoss.
    Beispiel (Einheitssatz der Verordnung, 13,04 Euro je m²): 100 m² übriges Geschoss 652 Euro, 100 m² Erdgeschoss 1.304 Euro. -/
theorem frage_bau_erdgeschoss :
    (∀ s e u x, bauabgabe s e (u + x) ≤ bauabgabe s (e + x) u) ∧
    bauabgabe .geltend 0 100 = 65200 ∧ bauabgabe .geltend 100 0 = 130400 := by
  exact ⟨fun s e u x => bauabgabe_erdgeschoss_teurer s e u x, by decide⟩

end AustrianLawLean.Fragen.Sonderabgaben
