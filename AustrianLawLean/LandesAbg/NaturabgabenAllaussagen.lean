import AustrianLawLean.LandesAbg.Naturabgaben

/-!
# Naturschutz- und Landschaftsabgaben der Länder: Aussagen für alle Eingaben

Fassung: wie `AustrianLawLean.LandesAbg.Naturabgaben` (RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026; die
Gesetzestexte, Dokumentnummern, Verordnungen, Quellen und die Rechtsprechung stehen im Kopf von `AustrianLawLean.LandesAbg.Naturabgaben`).
Dieses Modul ändert keine Definition und fügt keinen Gesetzestext hinzu; jeder Satz handelt vom Modell.

## Was hier steht

Das Ausgangsmodul prüft Beträge an einzelnen Mengen (1000 Tonnen, 1000 m³) und die Bagatellgrenzen an einzelnen Summen. Hier stehen
Aussagen für **alle** Eingaben:

* **Rundung (Annahme 2 des Ausgangsmoduls):** `betrag_zerlegt` (wer die Menge auf zwei Vorschreibungen aufteilt, zahlt höchstens
  einen Cent weniger, nie mehr, als bei einer Vorschreibung), `betrag_mono` (mehr Menge ist nie billiger).
* **Grundbetrag und geltender Wert:** `geltend_nicht_unter_grundbetrag` (in jedem Land, jeder Fassung und für jeden Stoff, für den
  beide Sätze gelesen sind, liegt der geltende Satz nicht unter dem Gesetzesbetrag), `betrag_geltend_nicht_unter_grundbetrag`
  (dasselbe für jeden Betrag), `geltend_2027_nicht_unter_2026` (der Satz ab 2027 liegt im Modell nicht unter dem von 2026; gelesene 2027-Werte gibt es in Niederösterreich, Oberösterreich und Tirol, sonst ist der Wert 2026 fortgeschrieben).
* **Niederösterreich:** `noe_z1_z2_gleich`, `noe_z3_z4_gleich`, `noe_kalkzement_billiger` (die Ziffern 3 und 4 sind in jeder
  Fassung und Stufe niedriger als die Ziffern 1 und 2, jeweils mit gleichem Satz innerhalb des Paares).
* **Vorarlberg:** `vbg_steine_halb_allgemein` (Steine zahlen für jede Menge die Hälfte von Sand und Kies, bis auf die Abrundung, beidseitig; nur für die Gesetzesbeträge nach § 13 Abs 2, nicht für die jährlich nach Abs 4 angepassten Sätze; deren Rechenregel steht in `AustrianLawLean.LandesAbg.NaturabgabenIndex`).
* **Tirol (Sportanlage):** `tirol_sport_grenze_geltend`, `tirol_sport_grenze_grund` (ab welcher Fläche die Höchstbeträge greifen,
  beidseitig), `tirol_sport_geltend_nicht_unter_grund`, `tirol_sport_mono`.
* **Bagatellgrenzen:** `faelltAn_mono` (eine höhere Schuld lässt die Pflicht nie entfallen), `faelltAn_noe_gdw`,
  `faelltAn_ooe_gdw`, `faelltAn_sbg_gdw` (genau ab welcher Summe), `ueberweisung_nur_wenn_faelltAn`.
* **Gemeindeanteil:** `anteilGemeinde_le` (nie mehr als der Ertrag), `anteilGemeinde_mono`, `anteilGemeinde_zerlegt`.

Die Sätze `…_gdw` entfalten Definitionen und sind »ausgewiesen«; die Folgerungen daneben (Rundung, Monotonie, Rangfolge der Sätze, Grenzflächen)
sind der Inhalt. Annahmen und Lesarten des Ausgangsmoduls (Annahmen 1 bis 7) gelten unverändert. Keiner dieser Sätze ist ein
Rechtsprechungssatz; das Ausgangsmodul nennt die Rechtsprechung und stellt fest, dass es zu den Zahlen keine gibt.

## Befunde

Annahme für alle Befunde: die Rechenregel des Ausgangsmoduls (Menge mal Satz, auf ganze Cent abgerundet, Annahme 2). Das Gesetz
regelt die Rundung des Betrags nicht; was hier über Cent gesagt wird, gilt für diese Lesart.

* **Aufteilen spart höchstens einen Cent je Teilung (`betrag_zerlegt`, für zwei Teile bewiesen):** Für jedes Land, jede Fassung, Stufe und jeden Stoff, für den ein Satz
  gelesen ist, liegt der Betrag für `a + b` Einheiten um null oder einen Cent über der Summe der Beträge für `a` und für `b`. Wer
  seine Menge in mehreren Vorschreibungen abrechnet, zahlt also nie mehr, aber bis zu einen Cent weniger je Teilung.
* **Der geltende Satz liegt in den gelesenen Quellen nie unter dem Gesetzesbetrag (`geltend_nicht_unter_grundbetrag`):** In allen gelesenen Ländern, Fassungen und
  für alle Stoffe, bei denen beide Sätze gelesen sind (Vorarlberg hat keinen gelesenen geltenden Wert, Steiermark und Wien
  keinen Satz), ist der Satz der Verordnung oder Kundmachung mindestens so hoch wie der Grundbetrag im Gesetz.
* **Niederösterreich: Kalkstein für Zement und bergfreie Rohstoffe zahlen weniger als Kies und Steine
  (`noe_kalkzement_billiger`):** in jeder Fassung und Stufe (Aussage über die Sätze; für die Beträge folgt daraus bei gleicher Menge, dass sie nicht höher sind, wegen der Monotonie der Division; kein eigener Satz).
* **Vorarlberg: Steine zahlen die Hälfte (`vbg_steine_halb_allgemein`):** Beim Gesetzesbetrag (§ 13 Abs 2: 20,70 und 41,40 Cent je Tonne, Grundbetrag) liegt der Betrag für Sand, Kies und Schutt für jede Menge zwischen dem
  Doppelten des Betrags für Steine und diesem Wert plus einem Cent (Abrundung). Der geltende Satz ändert sich nach Abs 4 jährlich mit dem Baukostenindex; dort ist der Satz für Steine „die Hälfte dieses abgerundeten Abgabensatzes“ für Sand, Kies und Schutt, der verlautbarte Wert steht nicht im gelesenen Landesrecht (`geltenderWertNichtGelesen`). Die Hälfte für die nach Abs 4 gerechneten Sätze zeigt `LandesAbg.NaturabgabenIndex.vbg_haelfte`.
* **Tirol, Sportanlage (Fläche in ganzen m², wie im Modell): Höchstbetrag ab 40 000 m² (Gesetz) bzw. 40 014 m² (Verordnung 2026):** `tirol_sport_grenze_grund` und
  `tirol_sport_grenze_geltend`: unter der Grenze gilt Fläche mal Satz, ab der Grenze der Höchstbetrag.
* **Die Bagatellgrenzen sind für jede Summe genau (`faelltAn_noe_gdw`, `faelltAn_ooe_gdw`, `faelltAn_sbg_gdw`):** Niederösterreich ab 30 Euro, Oberösterreich
  ab 120 Euro (je einschließlich), Salzburg erst über 36 Euro; aus der Überweisungspflicht folgt nie Abgabefreiheit (`ueberweisung_nur_wenn_faelltAn`; Kärnten befreit nur von der Überweisung, `kaernten_bagatelle` im Ausgangsmodul).

## Nicht modelliert

Wie im Ausgangsmodul (Fälligkeit, Aufteilung auf Gewinnungsstätten, Indexanpassung in diesem Modul, Abgrenzung von Abraum und Seitenentnahmen).
Nicht modelliert ist außerdem, ob die Länder die Rundung des Betrags wie das Modell vornehmen (Annahme 2 des Ausgangsmoduls); dasselbe gilt für die Rundung des Gemeindeanteils (`anteilGemeinde`, im Ausgangsmodul nur im Docstring als „abgerundet“ gesetzt). Mengen und Flächen sind im Modell natürliche Zahlen; bei Bruchteilen von m² oder Tonnen beginnt eine Kappung früher (Tirol 2026 bei rund 40 013,3 m²). Die Aufteilung einer Menge auf mehrere Vorschreibungen ist nicht modelliert (`betrag_zerlegt` zeigt nur die Rundungswirkung für zwei Teile).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ergänzung zu `LandesAbg/Naturabgaben.lean` (Quellen und Rechtsprechung dort) | `betrag_zerlegt`, `geltend_nicht_unter_grundbetrag`, `vbg_steine_halb_allgemein`, `tirol_sport_grenze_geltend`, `faelltAn_mono`, `anteilGemeinde_zerlegt`

namespace AustrianLawLean.LandesAbg.NaturabgabenAllaussagen

open AustrianLawLean.LandesAbg.Naturabgaben
open AustrianLawLean.LandesAbg.Wohnsitzabgaben (Land Fassung Stufe)

/-! ## Rundung und Menge -/

/-- Rundung: Wer die Menge `a + b` auf zwei Vorschreibungen aufteilt, zahlt nach der Abrundung des Modells nie mehr und höchstens
    einen Cent weniger als bei einer einzigen (Folge von Annahme 2 des Ausgangsmoduls). -/
theorem betrag_zerlegt (l : Land) (f : Fassung) (s : Stufe) (st : Stoff) (a b h : Nat)
    (hs : satz l f s st = .satz h) :
    ∃ x y z, betrag l f s st a = .cent x ∧ betrag l f s st b = .cent y ∧ betrag l f s st (a + b) = .cent z ∧
      x + y ≤ z ∧ z ≤ x + y + 1 := by
  refine ⟨a * h / 100, b * h / 100, (a + b) * h / 100, ?_, ?_, ?_, ?_, ?_⟩
  · simp [betrag, hs]
  · simp [betrag, hs]
  · simp [betrag, hs]
  · rw [Nat.add_mul]; omega
  · rw [Nat.add_mul]; omega

/-- Mehr Menge ist nie billiger: Wo ein Satz gelesen ist, steigt der Betrag (in Cent) mit der Menge. -/
theorem betrag_mono (l : Land) (f : Fassung) (s : Stufe) (st : Stoff) (a b h : Nat)
    (hs : satz l f s st = .satz h) (hab : a ≤ b) :
    ∃ x y, betrag l f s st a = .cent x ∧ betrag l f s st b = .cent y ∧ x ≤ y := by
  refine ⟨a * h / 100, b * h / 100, by simp [betrag, hs], by simp [betrag, hs], ?_⟩
  exact Nat.div_le_div_right (Nat.mul_le_mul_right h hab)

/-- Beispiel: Zweimal 150 Tonnen Kies in Niederösterreich (geltend 2026, 24,6 Cent je Tonne) kosten 2 × 36,90 Euro; zusammen
    300 Tonnen 73,80 Euro: kein Unterschied. Bei zweimal 1 Tonne sind es 2 × 24 Cent gegen 49 Cent: ein Cent Unterschied. -/
theorem betrag_zerlegt_beispiel :
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 150 = .cent 3690 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 300 = .cent 7380 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 1 = .cent 24 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 2 = .cent 49 := by decide

/-! ## Grundbetrag und geltender Wert -/

/-- Wo für ein Land, eine Fassung und einen Stoff der Grundbetrag und der geltende Wert gelesen sind, liegt der geltende Satz nicht
    unter dem Gesetzesbetrag. (Aussage über die gelesenen Rechtsquellen; sie folgt nicht aus dem Gesetz, sondern aus den
    Zahlen von Gesetz und Verordnungen.) -/
theorem geltend_nicht_unter_grundbetrag (l : Land) (f : Fassung) (st : Stoff) (g v : Nat)
    (hg : satz l f .grundbetrag st = .satz g) (hv : satz l f .geltend st = .satz v) : g ≤ v := by
  cases l <;> cases f <;> cases st <;> simp [satz] at hg hv <;> omega

/-- Dasselbe für jeden Betrag: Für jede Menge ist der Betrag nach dem geltenden Satz nicht niedriger als nach dem Gesetz. -/
theorem betrag_geltend_nicht_unter_grundbetrag (l : Land) (f : Fassung) (st : Stoff) (m g v : Nat)
    (hg : betrag l f .grundbetrag st m = .cent g) (hv : betrag l f .geltend st m = .cent v) : g ≤ v := by
  unfold betrag at hg hv
  cases h1 : satz l f .grundbetrag st <;> cases h2 : satz l f .geltend st <;> simp [h1, h2] at hg hv
  rename_i a b
  subst hg hv
  exact Nat.div_le_div_right (Nat.mul_le_mul_left m (geltend_nicht_unter_grundbetrag l f st a b h1 h2))

/-- Wo der geltende Satz für 2026 und der ab 2027 im Modell stehen, liegt der zweite nicht unter dem ersten. Gelesene 2027-Werte aus einer
    Kundmachung oder Verordnung gibt es für Niederösterreich, Oberösterreich und Tirol; in den übrigen Ländern trägt das Modell den Wert 2026 fort
    (dort ist die Aussage eine Folge der Fortschreibung, kein Befund über Rechtsquellen). -/
theorem geltend_2027_nicht_unter_2026 (l : Land) (st : Stoff) (v w : Nat)
    (h26 : satz l .stichtag2026 .geltend st = .satz v) (h27 : satz l .ab2027 .geltend st = .satz w) : v ≤ w := by
  cases l <;> cases st <;> simp [satz] at h26 h27 <;> omega

/-- Beispiele für beide Sätze: Oberösterreich Gesetz 15,95, 2026 geltend 20,74, ab 2027 21,46 Cent (je Tonne), Tirol ab 2027
    30 Cent je m³; in Vorarlberg gibt es keinen gelesenen geltenden Wert, der Satz sagt das und nennt keine Zahl. -/
theorem geltend_beispiele :
    satz .oberoesterreich .stichtag2026 .grundbetrag .lockergestein = .satz 1595 ∧
    satz .oberoesterreich .stichtag2026 .geltend .lockergestein = .satz 2074 ∧
    satz .oberoesterreich .ab2027 .geltend .lockergestein = .satz 2146 ∧
    satz .vorarlberg .stichtag2026 .geltend .lockergestein = .geltenderWertNichtGelesen ∧
    satz .tirol .ab2027 .geltend .lockergestein = .satz 3000 := by decide

/-! ## Niederösterreich -/

/-- Niederösterreich: Z 1 und Z 2 (Lockergestein und Festgestein) haben in jeder Fassung und Stufe denselben Satz (Definitionssatz, »ausgewiesen«; die Verordnung nennt für beide denselben Hebesatz). -/
theorem noe_z1_z2_gleich (f : Fassung) (s : Stufe) :
    satz .niederoesterreich f s .lockergestein = satz .niederoesterreich f s .festgestein := by
  cases f <;> cases s <;> rfl

/-- Niederösterreich: Z 3 und Z 4 (Kalkstein für Zement und bergfreie Rohstoffe) haben in jeder Fassung und Stufe denselben Satz (Definitionssatz, »ausgewiesen«). -/
theorem noe_z3_z4_gleich (f : Fassung) (s : Stufe) :
    satz .niederoesterreich f s .kalkZement = satz .niederoesterreich f s .bergfrei := by
  cases f <;> cases s <;> rfl

/-- Niederösterreich: In jeder Fassung und Stufe ist der Satz für Z 3 und Z 4 niedriger als der für Z 1 und Z 2. -/
theorem noe_kalkzement_billiger (f : Fassung) (s : Stufe) :
    ∃ a b, satz .niederoesterreich f s .kalkZement = .satz a ∧ satz .niederoesterreich f s .lockergestein = .satz b ∧ a < b := by
  cases f <;> cases s <;> exact ⟨_, _, rfl, rfl, by decide⟩

/-! ## Vorarlberg -/

/-- Vorarlberg, **Gesetzesbetrag** (§ 13 Abs 2: 20,70 Cent für Steine, 41,40 Cent für Sand, Kies und Schutt je Tonne; Abs 4 zweiter Satz verlangt für die angepassten Sätze dieselbe Hälfte, 
    im Ausgangsmodul nur als Paraphrase im Befund Vorarlberg wiedergegeben, nicht wörtlich zitiert): Steine zahlen für jede Menge die Hälfte des Betrags für Sand, Kies und
    Schutt, bis auf die Abrundung auf ganze Cent: der Betrag für Sand liegt um höchstens einen Cent über dem Doppelten
    des Betrags für Steine, nie darunter. Bewiesen nur für `Stufe.grundbetrag`; der geltende Satz ist im Modell nicht gelesen. -/
theorem vbg_steine_halb_allgemein (m : Nat) :
    ∃ x y, betrag .vorarlberg .stichtag2026 .grundbetrag .festgestein m = .cent x ∧
      betrag .vorarlberg .stichtag2026 .grundbetrag .lockergestein m = .cent y ∧
      2 * x ≤ y ∧ y ≤ 2 * x + 1 := by
  refine ⟨m * 2070 / 100, m * 4140 / 100, by simp [betrag, satz], by simp [betrag, satz], ?_, ?_⟩ <;> omega

/-- Beispiel: 1 Tonne Steine 20,70 Cent, also 20 Cent; 1 Tonne Sand 41,40 Cent, also 41 Cent: ein Cent mehr als das Doppelte. -/
theorem vbg_steine_halb_allgemein_beispiel :
    betrag .vorarlberg .stichtag2026 .grundbetrag .festgestein 1 = .cent 20 ∧
    betrag .vorarlberg .stichtag2026 .grundbetrag .lockergestein 1 = .cent 41 := by decide

/-! ## Tirol: Sportanlage -/

/-- Tirol, Sportanlage nach dem Gesetz: bis 40 000 m² gilt Fläche mal 1,10 Euro, ab 40 000 m² der Höchstbetrag von 44 000 Euro
    (beidseitig; 40 000 m² ergeben den Höchstbetrag zugleich als Produkt). -/
theorem tirol_sport_grenze_grund (menge : Nat) :
    (menge < 40000 → tirolVorhaben .stichtag2026 .grundbetrag .sportanlage menge = .cent (menge * 110)) ∧
    (40000 ≤ menge → tirolVorhaben .stichtag2026 .grundbetrag .sportanlage menge = .cent 4400000) := by
  constructor <;> intro h <;> simp [tirolVorhaben] <;> omega

/-- Tirol, Sportanlage nach der Verordnung für 2026: bis 40 013 m² gilt Fläche mal 1,17 Euro, ab 40 014 m² der Höchstbetrag von 46 815,56
    Euro (40 013 m² ergeben 46 815,21 Euro, 40 014 m² 46 816,38 Euro, also gekappt). -/
theorem tirol_sport_grenze_geltend (menge : Nat) :
    (menge ≤ 40013 → tirolVorhaben .stichtag2026 .geltend .sportanlage menge = .cent (menge * 117)) ∧
    (40014 ≤ menge → tirolVorhaben .stichtag2026 .geltend .sportanlage menge = .cent 4681556) := by
  constructor <;> intro h <;> simp [tirolVorhaben] <;> omega

/-- Tirol, Sportanlage: Der Betrag 2026 liegt für jede Fläche nicht unter dem Betrag nach dem Gesetz (die Monotonie in der Fläche steht in `tirol_sport_mono`). -/
theorem tirol_sport_geltend_nicht_unter_grund (menge : Nat) :
    ∃ g v, tirolVorhaben .stichtag2026 .grundbetrag .sportanlage menge = .cent g ∧
      tirolVorhaben .stichtag2026 .geltend .sportanlage menge = .cent v ∧ g ≤ v := by
  refine ⟨min (menge * 110) 4400000, min (menge * 117) 4681556, rfl, rfl, ?_⟩
  omega

/-- Tirol, Sportanlage: mehr Fläche ist nie billiger (beide Stufen, 2026). -/
theorem tirol_sport_mono (a b : Nat) (hab : a ≤ b) :
    (∃ x y, tirolVorhaben .stichtag2026 .geltend .sportanlage a = .cent x ∧
      tirolVorhaben .stichtag2026 .geltend .sportanlage b = .cent y ∧ x ≤ y) ∧
    (∃ x y, tirolVorhaben .stichtag2026 .grundbetrag .sportanlage a = .cent x ∧
      tirolVorhaben .stichtag2026 .grundbetrag .sportanlage b = .cent y ∧ x ≤ y) :=
  ⟨⟨_, _, rfl, rfl, by omega⟩, ⟨_, _, rfl, rfl, by omega⟩⟩

/-- Beispiele an beiden Seiten der Grenzen: 40 013 und 40 014 m² (Verordnung), 39 999 und 40 000 m² (Gesetz). -/
theorem tirol_sport_grenzbeispiele :
    tirolVorhaben .stichtag2026 .geltend .sportanlage 40013 = .cent 4681521 ∧
    tirolVorhaben .stichtag2026 .geltend .sportanlage 40014 = .cent 4681556 ∧
    tirolVorhaben .stichtag2026 .grundbetrag .sportanlage 39999 = .cent 4399890 ∧
    tirolVorhaben .stichtag2026 .grundbetrag .sportanlage 40000 = .cent 4400000 := by decide

/-- Beispiele zu `tirol_sport_geltend_nicht_unter_grund` für die übrigen Tiroler Vorhaben (Verordnung LGBl. Nr. 84/2025 § 1 lit b, d, e; Gesetz § 19 Abs 3 lit b, d, e): Schneeanlage 1 000 m³ jährliche
    Wasserentnahme 35,11 Euro (Gesetz 33 Euro), Stromerzeugung je Sekundenliter 1,17 Euro (Gesetz 1,10 Euro), Seilbahn je Meter Trasse 2,34 Euro (Gesetz 2,20 Euro). -/
theorem tirol_vorhaben_sonstige_beispiele :
    tirolVorhaben .stichtag2026 .geltend .schnee 1 = .cent 3511 ∧ tirolVorhaben .stichtag2026 .grundbetrag .schnee 1 = .cent 3300 ∧
    tirolVorhaben .stichtag2026 .geltend .strom 1 = .cent 117 ∧ tirolVorhaben .stichtag2026 .grundbetrag .strom 1 = .cent 110 ∧
    tirolVorhaben .stichtag2026 .geltend .seilbahn 1 = .cent 234 ∧ tirolVorhaben .stichtag2026 .grundbetrag .seilbahn 1 = .cent 220 := by decide

/-! ## Bagatellgrenzen -/

/-- Eine höhere Schuld lässt die Pflicht nach den Bagatellgrenzen nie entfallen: Fällt die Abgabe bei einer Summe an, dann auch
    bei jeder größeren (für jedes Land des Modells). -/
theorem faelltAn_mono (l : Land) (a b : Nat) (hab : a ≤ b) (h : faelltAn l a = true) : faelltAn l b = true := by
  cases l <;> simp [faelltAn] at h ⊢ <;> omega

/-- Niederösterreich (Kalendervierteljahr): Die Abgabe fällt genau bei einer Schuld ab 30 Euro (3000 Cent) an (Definitionssatz, »ausgewiesen«). -/
theorem faelltAn_noe_gdw (summe : Nat) : faelltAn .niederoesterreich summe = true ↔ 3000 ≤ summe := by
  simp [faelltAn]

/-- Oberösterreich (Kalenderjahr): genau ab 120 Euro (12 000 Cent) (Definitionssatz, »ausgewiesen«). -/
theorem faelltAn_ooe_gdw (summe : Nat) : faelltAn .oberoesterreich summe = true ↔ 12000 ≤ summe := by
  simp [faelltAn]

/-- Salzburg (Kalenderjahr): genau bei einer Jahressumme über 36 Euro (3600 Cent) (Definitionssatz, »ausgewiesen«). -/
theorem faelltAn_sbg_gdw (summe : Nat) : faelltAn .salzburg summe = true ↔ 3600 < summe := by
  simp [faelltAn]

/-- Wo überwiesen werden muss, fällt die Abgabe an (für jedes Land): Aus der Überweisungspflicht folgt nie Abgabefreiheit; Kärnten
    befreit nur von der Überweisung, nicht von der Schuld. -/
theorem ueberweisung_nur_wenn_faelltAn (l : Land) (summe : Nat) (h : ueberweisungPflicht l summe = true) :
    faelltAn l summe = true := by
  cases l <;> simp [ueberweisungPflicht, faelltAn] at h ⊢ <;> exact h

/-! ## Gemeindeanteil -/

/-- Der Gemeindeanteil übersteigt nie den Ertrag, für jedes Land und jeden Ertrag (jeder feste Anteil ist höchstens 100 %). -/
theorem anteilGemeinde_le (l : Land) (ertrag a : Nat) (h : anteilGemeinde l ertrag = some a) : a ≤ ertrag := by
  cases l <;> simp [anteilGemeinde, gemeindeAnteil] at h <;> omega

/-- Ein höherer Ertrag gibt der Gemeinde nie weniger. -/
theorem anteilGemeinde_mono (l : Land) (e1 e2 a1 a2 : Nat) (he : e1 ≤ e2)
    (h1 : anteilGemeinde l e1 = some a1) (h2 : anteilGemeinde l e2 = some a2) : a1 ≤ a2 := by
  cases l <;> simp [anteilGemeinde, gemeindeAnteil] at h1 h2 <;> omega

/-- Wer den Ertrag teilt, verteilt höchstens einen Cent weniger an die Gemeinde: Der Anteil am Gesamtertrag liegt zwischen der Summe der
    Anteile an den Teilen und dieser Summe plus einem Cent (Abrundung nach dem Docstring von `anteilGemeinde`; das Gesetz regelt die Rundung des Anteils nicht). -/
theorem anteilGemeinde_zerlegt (l : Land) (e1 e2 a1 a2 a : Nat)
    (h1 : anteilGemeinde l e1 = some a1) (h2 : anteilGemeinde l e2 = some a2)
    (h : anteilGemeinde l (e1 + e2) = some a) : a1 + a2 ≤ a ∧ a ≤ a1 + a2 + 1 := by
  cases l <;> simp [anteilGemeinde, gemeindeAnteil] at h1 h2 h <;> omega

/-- Beispiel: Niederösterreich (10 %): Ertrag 5 Cent ergibt 0, zweimal 5 Cent zusammen 10 Cent ergeben 1 Cent. -/
theorem anteilGemeinde_beispiel :
    anteilGemeinde .niederoesterreich 5 = some 0 ∧ anteilGemeinde .niederoesterreich 10 = some 1 := by decide

end AustrianLawLean.LandesAbg.NaturabgabenAllaussagen
