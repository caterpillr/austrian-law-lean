import AustrianLawLean.LandesAbg.SonderabgabenAllaussagen

/-!
# Fragen: Landes-Sonderabgaben für alle Eingaben (ORF-Zuschlag, Motorbootabgabe, Seuchenvorsorge, Bauabgabe)

Beispielfragen zu `LandesAbg.SonderabgabenAllaussagen`. Die Antworten gelten im Modell von `LandesAbg.Sonderabgaben` (Stand 7. 12. 2026, die Vorschreibung der Bauabgabe 24. 12. 2026; Rundungen und die Werte ab 2027 als dort beschriebene Lesart).
Jede Frage fragt nach allen Fällen und nennt ein Zahlenbeispiel. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sonderabgaben

open LandesAbg.Sonderabgaben LandesAbg.SonderabgabenAllaussagen

/-! ## Landesabgabe zum ORF-Beitrag: Steiermark gegen Kärnten -/

/-- **Frage:** Kann ein Haushalt mit einem oder mehreren ORF-Beiträgen in der Steiermark weniger an Landesabgabe zum ORF-Beitrag zahlen als in Kärnten?
    **Antwort:** Nein, im Modell nicht: Für jede Zahl von mindestens einem ORF-Beitrag ist die steirische Abgabe (4,70 Euro je Beitrag) höher als die Kärntner (30 vH von 15,30 Euro, auf zehn Cent gerundet).
    Beispiel: ein Beitrag 4,70 gegen 4,60 Euro, hundert Beiträge 470 gegen 459 Euro. In Tirol (20 vH) ist sie für jede Zahl nie höher als in Kärnten (`orf_tirol_le_kaernten`). -/
theorem frage_orf_steiermark_kaernten :
    (∀ n, 1 ≤ n → prozentAbgabe 30 (n * ORFBeitrG.Beitragspflicht.beitragMonat) < n * 470) ∧
    orfLandesabgabe .steiermark 1 = some 470 ∧ orfLandesabgabe .kaernten 1 = some 460 ∧
    orfLandesabgabe .steiermark 100 = some 47000 ∧ orfLandesabgabe .kaernten 100 = some 45900 := by
  exact ⟨fun n h => orf_kaernten_lt_steiermark n h, by decide⟩

/-! ## Kärntner Motorbootabgabe zum Jahreswechsel 2027 -/

/-- **Frage:** Wird die Kärntner Motorbootabgabe mit dem Jahreswechsel 2027 für ein Boot (jede Leistung, jede Antriebsart) niedriger?
    **Antwort:** Nein, im Modell nicht: Für jede Leistung und jede Antriebsart ist der Monatsbetrag 2027 nicht niedriger als der geltende Wert 2026 (Verordnung LGBl. Nr. 93/2024), und zwar bei jeder der beiden Stufen 2027 (Betrag des Gesetzes oder geltender Wert; Lesart: das Gesetz nennt die Beträge ab 2027 selbst, eine spätere Verordnung wurde nicht gefunden).
    Beispiel: 20 kW ohne Elektroantrieb 49,80 Euro 2026, 74,80 Euro ab 2027. Befreit bleibt, wer unter 1 kW (E-Antrieb unter 4,4 kW) hat, in beiden Jahren (`motorboot_befreit_gdw`). -/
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

/-- **Frage:** Ich reiße mein altes Haus in der Steiermark ab und baue 2026 ein gleich großes. Für das alte Haus wurde nie eine Bauabgabe oder ein
    Aufschließungsbeitrag vorgeschrieben, und es ist auch kein früherer Anspruch darauf verjährt. Muss ich die Bauabgabe zahlen?
    **Antwort:** Ja, nach der Rechtsprechung des VwGH: Der Wortlaut des § 15 Abs 8 Z 1 Stmk. BauG („Wiedererrichtung von Gebäuden für dasselbe
    Ausmaß“) ließe die Abgabe entfallen, der VwGH wendet ihn aber nur an, wenn für das alte Gebäude schon eine Abgabe entrichtet wurde (2005/17/0005). War ein Anspruch aus der Zeit vor der
    Bauordnungsnovelle 1988 verjährt, hilft das nicht (2002/17/0005); bei nur vorgeschriebener, nicht gezahlter Abgabe oder bei einem an die Baubewilligung
    anknüpfenden, verjährten Anspruch lässt das Modell den Fall offen. Beispiel: je 100 m² Erdgeschoss und Obergeschoss, Zustellung der Bewilligung am 2. 3. 2026: 1.956 Euro. -/
theorem frage_bau_wiedererrichtung :
    let f : BauFlaechen := ⟨⟨100, 100⟩, ⟨0, 0⟩⟩
    bauabgabeVorschreibung ⟨2026, 3, 2⟩ (.wiedererrichtung f f .keinBeitrag) 0 = .betrag 195600 0 ∧
    bauabgabeVorschreibung ⟨2026, 3, 2⟩ (.wiedererrichtung f f .verjaehrtVorNovelle1988) 0 = .betrag 195600 0 ∧
    bauabgabeVorschreibung ⟨2026, 3, 2⟩ (.wiedererrichtung f f .verjaehrtNachBaubewilligung) 0 = .offen ∧
    bauabgabeVorschreibung ⟨2026, 3, 2⟩ (.wiedererrichtung f f .entrichtet) 0 = .entfaellt := by decide

/-- **Frage:** Ich habe eine steirische Baubewilligung nicht genützt und die vorgeschriebene Bauabgabe schon bezahlt. Bekomme ich sie zurück, wenn ich
    später auf demselben Grundstück kleiner baue?
    **Antwort:** Nein: Sie wird nicht erstattet, sondern bei der späteren Bewilligung angerechnet (§ 15 Abs 1 Satz 3; VwGH 2007/17/0084). Im Modell bleibt
    ein nicht verbrauchter Rest anrechenbar (Lesart). Beispiel: Bezahlt sind 1.956 Euro (je 100 m² Erdgeschoss und Obergeschoss); gebaut werden je 80 m²,
    die neue Abgabe ist 1.564,80 Euro: nichts zu zahlen, 391,20 Euro bleiben. -/
theorem frage_bau_anrechnung :
    errechnet 1304 ⟨⟨100, 100⟩, ⟨0, 0⟩⟩ = 195600 ∧
    bauabgabeVorschreibung ⟨2026, 3, 2⟩ (.neubau ⟨⟨80, 80⟩, ⟨0, 0⟩⟩) 195600 = .betrag 0 39120 := by decide

end AustrianLawLean.Fragen.Sonderabgaben
