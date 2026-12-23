/-!
# Wiener Garagengesetz 2008: Behindertenstellplätze, Aufstiegshilfe, Ladepunkte und Bäume (§§ 3, 4, 6, 7, 8 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 22. Dezember 2026:
§ 2 `LWI40018223`, § 3 `LWI40018224`, § 4 `LWI40016498`, § 6 `LWI40018225`, § 7 `LWI40001277`, § 8 `LWI40014388`.

Zitate:
* **§ 8 Abs 1:** „Bei Anlagen zum Einstellen von mehr als 30 Kraftfahrzeugen ist für jeweils angefangene 50 Stellplätze ein Stellplatz für Personenkraftwagen von behinderten Menschen (Behindertenstellplatz) herzustellen.“
* **§ 8 Abs 2:** „Hat eine Garage mehr als 30 Stellplätze, muss sie entweder einen barrierefrei erreichbaren, direkt oder über einen barrierefreien Verbindungsgang ins Freie führenden Aufzug oder eine mit einer maschinellen Aufstiegshilfe ausgestattete, direkt ins Freie führende Stiege haben.“
* **§ 6 Abs 3a:** „Beim Neubau von Nicht-Wohngebäuden, die über mehr als fünf Stellplätze verfügen, ist für jeden fünften Stellplatz mindestens ein Ladepunkt zu errichten“
* **§ 6 Abs 3d:** „Beim Neubau von Bürogebäuden, die über mehr als fünf Stellplätze verfügen, […] ist abweichend von Abs. 3a erster Satz mindestens ein Ladepunkt je zwei Stellplätze zu errichten.“
* **§ 6 Abs 2:** „Stellplätze im Freien müssen von Fenstern ins Freie, die zur Belichtung von Aufenthaltsräumen erforderlich sind, allseitig einen Abstand von mindestens 2,0 m aufweisen.“
* **§ 4 Abs 7:** „Bei der Herstellung von Anlagen zum Einstellen von Kraftfahrzeugen im Freien ist innerhalb der Stellplatzfläche für jeden fünften Stellplatz ein großkroniger Baum mit einem Stammumfang von zumindest 35 cm in verschulter Qualität zu pflanzen.“
* **§ 3 Abs 5:** „Bei Anlagen zum Einstellen von Kraftfahrzeugen mit einer Nutzfläche von mehr als 1600 m² ist zur Erteilung einer Bewilligung nach Abs. 1 vom Planverfasser darzulegen, dass die Bedürfnisse einer ungehinderten, sicheren und alltagstauglichen Benützung für unterschiedliche soziale Nutzergruppen, insbesondere für Kinder, Frauen, Familien und Senioren, berücksichtigt wurden.“
* **§ 7 Abs 1:** „Kraftbetriebene Türen und Tore von Anlagen zum Einstellen von Kraftfahrzeugen mit einer Nutzfläche von mehr als 250 m² bedürfen vor der ersten Inbetriebnahme einer Abnahmeprüfung durch einen Berechtigten oder eine Berechtigte gemäß § 15.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert sind die Zahlen- und Grenzregeln, die sich aus dem Wortlaut ohne Auslegung ergeben. Zählt eine
Anlage Stellplätze, wird die Anzahl als Eingabe in ganzen Stück übergeben. Ob eine Anlage eine Garage,
ein Nicht-Wohngebäude oder ein Bürogebäude ist, ist eine Eingabe (Tatsache); das Modell entscheidet es nicht.

**Geltungsbeginn:** §§ 2, 3 und 6 in der Fassung LGBl. Nr. 25/2026 seit 15. Juli 2026, § 4 seit 14. Dezember 2023, § 7 seit
1. Jänner 2014, § 8 seit 14. Oktober 2020; für Sachverhalte davor ist nicht modelliert.

**Übergang 2026:** Art. V LGBl. Nr. 25/2026: ‚Für alle zur Zeit des Inkrafttretens dieses Gesetzes anhängigen Verfahren gelten die
bisherigen Bestimmungen.‘ Die Funktionen zu §§ 3 und 6 verlangen die Angabe `anhaengig` (Verfahren am 15. Juli 2026 anhängig) und
geben dann `none`; das frühere Recht ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt in den Rechtssätzen beim LVwG Wien mit `"WGarG"` (2 Treffer, beide zu § 50) und beim VwGH mit `"GaragenG Wr 2008"`
(40 Treffer, zehn gesehen). Zu §§ 3, 4, 6, 7 und 8 wurde in den gesehenen Texten nichts verwendet; die übrigen Treffer und die
Entscheidungstexte sind nicht durchsucht.

## Befunde

* **Behindertenstellplätze wachsen erst ab 31 Stellplätzen (`behindertenStellplaetze_grenze`):** Bei 30 Stellplätzen
  ist keiner verlangt, bei 31 einer, bei 51 zwei. Die Zählung „für jeweils angefangene 50“ ist an beiden Enden genau.
* **Die Aufstiegshilfe gilt nur für Garagen (`aufstiegshilfe_nur_garage`):** Eine Freianlage mit 31 Stellplätzen
  verlangt keinen Aufzug, eine Garage mit 31 Stellplätzen schon. Ob ein Bauwerk eine Garage ist, sagt § 2 Abs 6
  (Eingabe in diesem Modul).
* **Die Büroregel verlangt nie weniger als die allgemeine (`buero_mindestens_wie_allgemein`):** Beim Neubau ersetzt § 6 Abs 3d den
  ersten Satz des Abs 3a „abweichend“ und verlangt je zwei statt je fünf Stellplätze einen Ladepunkt. Für jede Zahl
  von Stellplätzen ist die Büro-Mindestzahl also nie kleiner als die allgemeine; bei sechs Stellplätzen sind es drei
  gegenüber einem (`buero_sechs_stellplaetze`).
* **Ladepunkte nach Abs 3a beginnen bei sechs Stellplätzen (`ladepunkte_grenze`):** Ein Nicht-Wohngebäude mit fünf Stellplätzen
  hat keine Ladepunkt-Pflicht nach Abs 3a, eines mit sechs eine, eines mit zehn zwei.
* **Die Pflicht zu Bäumen bei Freianlagen (`baeume_jeder_fuenfte`):** Lesart: Der Wortlaut „für jeden fünften
  Stellplatz“ zählt die vollen Fünfergruppen (der fünfte, der zehnte …), nicht aufgerundete Gruppen. Vier Stellplätze
  verlangen keinen Baum, fünf genau einen.

## Nicht modelliert

* **Renovierungen** nach § 6 Abs 3a und 3d (Kostenschwelle von zehn vH der Renovierungskosten, Stellplätze im oder am Gebäude): nicht modelliert; das Modell gilt nur für den Neubau.
* **§ 6 Abs 3b und 3c** (Wohngebäude mit mehr als drei Stellplätzen: Vorverkabelung; Nicht-Wohngebäude mit mehr als 20
  Stellplätzen: Ladepunkt je zehn oder Leitung für 50 vH bis zum 1. Jänner 2027, also in der laufenden Frist): nicht
  modelliert, auch wegen der Wahl zwischen zwei Pflichten. **§ 6 Abs 3e** (öffentliche Einrichtungen bis 1. Jänner 2033),
  **§ 6 Abs 3f** (intelligentes Laden, bidirektional) und **§ 61a** (Umsetzung der Richtlinie (EU) 2024/1275): nicht modelliert.
* **§ 6 Abs 3a, übrige Pflichten** (Vorverkabelung für mindestens 50 vH der Stellplätze, Leitungsinfrastruktur für die übrigen).
* **§ 6 Abs 3b letzter Satz** (Wohngebäude mit mehr als drei Stellplätzen: mindestens ein Ladepunkt), **§ 5**, **§ 4 Abs 1, 2
  und 10** und **§ 62 Abs 8**.
* **§ 6 Abs 1** (Gefährdung, Zumutbarkeit der Belästigungen): unbestimmte Begriffe (Wertungen). **§ 6 Abs 3** (Leerverrohrung).
* **§ 8 Abs 1a** (Ladepunkt auf einem Behindertenstellplatz) und die Anforderungen an den Aufzug in **§ 8 Abs 2**
  (barrierefrei erreichbar, Verbindungsgang): in der Eingabe `vorhanden` enthalten, nicht geprüft.
* **§ 4 Abs 3 bis 6, 8 und 9** (Lage auf Liegenschaften, Versickerung, Flugdächer mit Fotovoltaik): nicht modelliert.
* **§ 3 Abs 1 bis 4 und Abs 5** (Bewilligungspflicht, Planverfasser-Darlegung): nur die Schwelle von 1600 m² in
  `darlegungPflicht`; die Darlegung selbst ist ein Inhalt, den das Modell nicht prüft.
* **§ 7 Abs 2 und die Prüffristen** (24 Monate, Überschreitung um höchstens drei Monate): nicht modelliert.
* **§§ 9 bis 62** (kraftbetriebene Parkeinrichtungen, Unterlagen, Abnahmeprüfung, Strafen). Die Übergangsbestimmungen
  § 62 Abs 1 bis 5 (anhängige Verfahren, bestehende Bewilligungen) sind gelesen, nicht modelliert.
-/
-- Modultabelle: §§ 3 Abs 5, 4 Abs 7, 6 Abs 2, 6 Abs 3a und 3d, 7 Abs 1, 8 Abs 1 und 2 Wiener Garagengesetz 2008 | `behindertenStellplaetze_monoton`, `behindertenStellplaetze_grenze`, `buero_mindestens_wie_allgemein`

namespace AustrianLawLean.WrGarG.Ausstattung

/-- § 8 Abs 1: über 30 Kraftfahrzeuge ein Behindertenstellplatz je angefangene 50 Stellplätze. -/
def behindertenStellplaetze (n : Nat) : Nat :=
  if 30 < n then (n + 49) / 50 else 0

/-- § 8 Abs 2: die Aufstiegshilfe ist Pflicht nur für Garagen mit mehr als 30 Stellplätzen. -/
def aufstiegshilfePflicht (garage : Bool) (n : Nat) : Bool :=
  garage && decide (30 < n)

/-- § 8 Abs 2: erfüllt, wenn keine Pflicht besteht oder ein barrierefreier Aufzug bzw. eine Stiege
mit Aufstiegshilfe vorhanden ist (`vorhanden` ist eine Eingabe). -/
def aufstiegshilfeErfuellt (garage : Bool) (n : Nat) (vorhanden : Bool) : Bool :=
  !(aufstiegshilfePflicht garage n) || vorhanden

/-- § 6 Abs 3a: beim Neubau eines Nicht-Wohngebäudes mit mehr als fünf Stellplätzen je fünfter Stellplatz ein Ladepunkt.
**Lesart:** Die Mindestzahl ist die volle Zahl der fünften Stellplätze (`rundung_lesart`). -/
def ladepunkteNichtWohn (anhaengig : Bool) (n : Nat) : Option Nat :=
  if anhaengig then none else some (if 5 < n then n / 5 else 0)

/-- § 6 Abs 3d: beim Neubau eines Bürogebäudes mit mehr als fünf Stellplätzen, „abweichend von Abs. 3a erster Satz“:
je zwei Stellplätze ein Ladepunkt. **Lesart:** nur volle Zweiergruppen, wie bei Abs 3a (`rundung_lesart`). -/
def ladepunkteBuero (anhaengig : Bool) (n : Nat) : Option Nat :=
  if anhaengig then none else some (if 5 < n then n / 2 else 0)

/-- § 4 Abs 7: Freianlagen, je fünfter Stellplatz ein großkroniger Baum. **Lesart:** nur volle Fünfergruppen
(`rundung_lesart`). -/
def baeumePflanzen (n : Nat) : Nat := n / 5

/-- § 6 Abs 2: Abstand zu Fenstern mindestens 2,0 m, in ganzen Zentimetern gerechnet. -/
def abstandFensterErfuellt (anhaengig : Bool) (cm : Nat) : Option Bool :=
  if anhaengig then none else some (decide (200 ≤ cm))

/-- § 3 Abs 5: Darlegung der Benützbarkeit bei mehr als 1600 m² Nutzfläche. **Annahme:** Die Fläche wird in ganzen m²
eingegeben, Bruchteile aufgerundet (1600,4 m² sind mehr als 1600 m²). -/
def darlegungPflicht (anhaengig : Bool) (nutzflaecheM2 : Nat) : Option Bool :=
  if anhaengig then none else some (decide (1600 < nutzflaecheM2))

/-- § 7 Abs 1: Abnahmeprüfung kraftbetriebener Türen und Tore bei mehr als 250 m² Nutzfläche (ganze m², Bruchteile
aufgerundet, wie bei `darlegungPflicht`). Nur kraftbetriebene Türen und Tore. -/
def tuerPruefpflicht (kraftbetrieben : Bool) (nutzflaecheM2 : Nat) : Bool := kraftbetrieben && decide (250 < nutzflaecheM2)

/-! ## Sätze -/

/-- Die Lesart „volle Gruppen“ gegen die Gegenlesart „angefangene Gruppen“: Bei sieben Stellplätzen sind es drei statt
vier Ladepunkte im Büro, einer statt zwei im anderen Nicht-Wohngebäude und ein Baum statt zwei. -/
theorem rundung_lesart :
    ladepunkteBuero false 7 = some 3 ∧ (7 + 1) / 2 = 4 ∧ ladepunkteNichtWohn false 7 = some 1 ∧ baeumePflanzen 7 = 1 ∧ (7 + 4) / 5 = 2 := by
  decide

/-- Der Behindertenstellplatz sinkt mit der Zahl der Stellplätze nie. -/
theorem behindertenStellplaetze_monoton (n m : Nat) (h : n ≤ m) :
    behindertenStellplaetze n ≤ behindertenStellplaetze m := by
  unfold behindertenStellplaetze
  split <;> split <;> omega

/-- Grenze: 30 Stellplätze ohne Pflicht, 31 mit einem, 51 mit zwei (je angefangene 50). -/
theorem behindertenStellplaetze_grenze :
    behindertenStellplaetze 30 = 0 ∧ behindertenStellplaetze 31 = 1 ∧
      behindertenStellplaetze 50 = 1 ∧ behindertenStellplaetze 51 = 2 := by
  decide

/-- (ausgewiesen: entfaltet die Definition) Die Aufstiegshilfe gilt nur für Garagen: eine Freianlage mit 31 Stellplätzen ist ohne Aufzug erfüllt,
eine Garage mit 31 Stellplätzen ist es nur mit Aufzug oder Stiege. -/
theorem aufstiegshilfe_nur_garage :
    aufstiegshilfeErfuellt false 31 false = true ∧
      aufstiegshilfeErfuellt true 31 false = false ∧
      aufstiegshilfeErfuellt true 31 true = true := by
  decide

/-- Grenze der Aufstiegshilfe: 30 Stellplätze in einer Garage verlangen noch nichts. -/
theorem aufstiegshilfe_grenze :
    aufstiegshilfeErfuellt true 30 false = true ∧ aufstiegshilfeErfuellt true 31 false = false := by
  decide

/-- Der Ladepunkt nach § 6 Abs 3a: sechs Stellplätze verlangen einen, fünf keinen. -/
theorem ladepunkte_grenze :
    ladepunkteBuero false 5 = some 0 ∧ ladepunkteNichtWohn false 5 = some 0 ∧ ladepunkteNichtWohn false 6 = some 1 ∧
      ladepunkteNichtWohn false 9 = some 1 ∧ ladepunkteNichtWohn false 10 = some 2 := by
  decide

/-- Die Büroregel des § 6 Abs 3d ist nie kleiner als die allgemeine des Abs 3a, sobald sie gilt. -/
theorem buero_mindestens_wie_allgemein (n a b : Nat) (ha : ladepunkteNichtWohn false n = some a)
    (hb : ladepunkteBuero false n = some b) : a ≤ b := by
  simp only [ladepunkteNichtWohn, ladepunkteBuero, Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at ha hb
  subst ha hb
  split <;> omega

/-- Bei einem am 15. Juli 2026 anhängigen Verfahren gibt es zu §§ 3 und 6 keine Antwort. -/
theorem anhaengig_ohne_antwort :
    ladepunkteBuero true 6 = none ∧ ladepunkteNichtWohn true 6 = none ∧ abstandFensterErfuellt true 200 = none ∧
      darlegungPflicht true 1601 = none := by
  decide

/-- Ein Bürogebäude mit sechs Stellplätzen braucht drei Ladepunkte, ein anderes Nicht-Wohngebäude mit sechs einen. -/
theorem buero_sechs_stellplaetze :
    ladepunkteBuero false 6 = some 3 ∧ ladepunkteNichtWohn false 6 = some 1 := by
  decide

/-- Vier Stellplätze verlangen keinen Baum, fünf einen (§ 4 Abs 7). -/
theorem baeume_jeder_fuenfte : baeumePflanzen 4 = 0 ∧ baeumePflanzen 5 = 1 := by
  decide

/-- Grenze des Fensterabstands: 200 cm erfüllen, 199 cm nicht. (ausgewiesen: entfaltet die Definition) -/
theorem abstand_fenster_grenze :
    abstandFensterErfuellt false 200 = some true ∧ abstandFensterErfuellt false 199 = some false := by
  decide

/-- Grenze der Darlegung (§ 3 Abs 5): 1600 m² genügen ohne Darlegung, 1601 m² nicht. -/
theorem darlegung_grenze :
    darlegungPflicht false 1600 = some false ∧ darlegungPflicht false 1601 = some true := by
  decide

/-- Grenze der Abnahmeprüfung (§ 7 Abs 1): 250 m² nicht, 251 m² ja. -/
theorem tuer_grenze :
    tuerPruefpflicht true 250 = false ∧ tuerPruefpflicht true 251 = true ∧ tuerPruefpflicht false 251 = false := by
  decide

end AustrianLawLean.WrGarG.Ausstattung
