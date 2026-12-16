import AustrianLawLean.NoVAG.Tarif

/-!
# Allaussagen zum NoVA-Tarif (Ergänzung zu `NoVAG/Tarif.lean`)

Fassung: wie `NoVAG/Tarif.lean` (RIS, geltende Fassung vom 5. Dezember 2026, NoVAG § 6 `NOR40279854`, § 2 `NOR40273765`; die Wortlaute stehen im Kopf von
`NoVAG/Tarif.lean`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. `NoVAG/Tarif.lean` prüft einzelne Fahrzeuge und beweist die
Monotonie in CO2 und Jahr; hier stehen Aussagen **für alle CO2-Werte, Bemessungsgrundlagen, Hubräume und Jahre**, vor allem die **scharfen Stellen**, an denen
sich ein Ergebnis ändert.

Wortlaut, auf den sich die Sätze beziehen: § 6 Abs 2 („(CO2-Emissionswert in g/km minus 112 (CO2-Abzugsbetrag) g/km) dividiert durch fünf. Die errechneten Steuersätze
sind auf volle Prozentsätze auf- bzw. abzurunden.“, „Der Höchststeuersatz beträgt 50%.“, „Die Berechnung kann zu keiner Steuergutschrift führen.“), § 6 Abs 1
(„(CO2-Emissionswert in g/km minus 55 (CO2-Abzugsbetrag) g/km) dividiert durch vier.“, „Der Höchststeuersatz beträgt 30%.“), § 6 Abs 6 Z 1 („Die errechneten
Steuersätze sind auf volle Prozentsätze auf- bzw. abzurunden.“), § 6 Abs 7 („Auf Fahrzeuge, für die ein unwiderruflicher schriftlicher Kaufvertrag vor dem 1. Dezember
eines Jahres abgeschlossen wurde und deren Lieferung gemäß § 1 Z 1 oder deren innergemeinschaftlicher Erwerb gemäß § 1 Z 2 vor dem 1. April des Folgejahres erfolgt,
können die bis zum 31. Dezember eines Jahres geltenden Werte weiter angewendet werden.“).

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen)

* **Pkw-Satz:** Der Satz ist genau bis zu `Abzugsbetrag + 2` g/km null (`satzPkw_null_gdw`), das Höchststeuersatz-Dach wird genau ab `Abzugsbetrag + 5 · Höchstsatz − 2`
  g/km erreicht (`satzPkw_hoechst_gdw`), und der Satz ist nie größer als der Höchststeuersatz (`satzPkw_hoechstens`). Ab dem Jahr 2024 liegt der Satz **unter der
  Malusgrenze** nie über 31 % und erreicht den Höchststeuersatz dort nie (`satzPkw_unter_malusgrenze`).
* **Pkw-Steuer:** wächst mit der Bemessungsgrundlage (`steuerPkw_monoton_bmg`); ist genau dann null, wenn Satzbetrag und Malus zusammen höchstens den Abzugsposten
  von 350 Euro ergeben (`steuerPkw_null_gdw`), unter der Malusgrenze genau bei `Bemessungsgrundlage · Satz < 3 500 100` (`steuerPkw_null_gdw_ohne_malus`); jedes
  weitere g/km über der Malusgrenze kostet mindestens den Malusbetrag (`steuerPkw_malus_je_gramm`); die Steuer übersteigt nie Satzbetrag plus Malus
  (`steuerPkw_hoechstens`).
* **Krafträder mit CO2-Wert:** Satz null genau bis `Abzugsbetrag + 1` (`satzKraftrad_null_gdw`), Höchstsatz 30 % genau ab `Abzugsbetrag + 118` (`satzKraftrad_dreissig_gdw`);
  jedes g/km über 150 kostet mindestens 20 Euro mehr (`steuerKraftrad_je_gramm`).
* **Krafträder ohne CO2-Wert:** Satz null genau bis 124 ccm, 30 % genau ab 1 575 ccm, dazwischen nie fallend (`satzKraftradOhneCo2_null_gdw`,
  `satzKraftradOhneCo2_dreissig_gdw`, `satzKraftradOhneCo2_monoton`).
* **Altwerte (Abs 7 letzter Satz):** Für Vertragsmonate 1 bis 12 und Liefermonate 1 bis 12 sind sie genau dann anwendbar, wenn der Vertrag nicht im Dezember
  geschlossen wurde und die Lieferung im selben Jahr oder bis März des Folgejahres erfolgt (`altwerte_gdw`).
* **Jahreswerte:** Der Pkw-Abzugsbetrag sinkt von 2024 bis 2056 jedes Jahr um genau 3 und ist im Modell ab 2057 null (`abzugPkw_schritt`, `abzugPkw_ab_2057_null`); der
  Kraftrad-Abzugsbetrag bleibt innerhalb eines Zweijahresschritts gleich und sinkt dann um 2 (`abzugKraftrad_zweijahresschritt`).

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `NoVAG/Tarif.lean` (VwGH, 14 Treffer, nur zur Vergütung nach § 6 Abs 9). Die Sätze dieses Moduls sind Aussagen über das
Modell (Rechnung mit ganzen Zahlen), keine Rechtsprechungssätze.

## Befunde

* **Der Pkw-Satz hat scharfe Randstellen** (`satzPkw_null_gdw`, `satzPkw_hoechst_gdw`; bewiesen sind Nullgrenze, Höchstgrenze, Dach und Monotonie, die Stufen dazwischen nur an Beispielen): Der Satz ist null, solange der CO2-Wert höchstens 2 g/km über dem Abzugsbetrag
  liegt (2026: null bis 93 g/km, 1 % ab 94 g/km, `satzPkw_hoechst_beispiele`). Das Höchststeuersatz-Dach (2026: 80 %) wird erst bei 489 g/km erreicht (`satzPkw_hoechst_beispiele`);
  **Lesart:** das „Auf- bzw. Abrunden“ ist wie in `Tarif.gerundet` kaufmännisch gelesen (halbe Prozent aufwärts), der Wortlaut sagt es nicht. Beim Pkw-Satz (Zähler durch fünf) hat sie keine Folge, weil nie genau ein halbes Prozent entsteht; bei den Schwellen für Krafträder (Zähler durch vier: `Abzugsbetrag + 1`, `+ 118`) und beim Hubraum (124/125, 1 575 ccm) **entscheidet** sie, dort gelten die Schwellen nur in dieser Lesart. Außerdem gilt der Hubraum-Satz nach § 2 Abs 1 Z 1 nur für Krafträder „mit einem Hubraum von mehr als 125 Kubikzentimetern“; die Grenze 124/125 ccm ist eine Eigenschaft der Formel, nicht des Anwendungsbereichs.
* **Unter der Malusgrenze greift der Höchststeuersatz nie** (`satzPkw_unter_malusgrenze`): Mit den Werten ab 2024 (Malusgrenze 155 g/km, Höchstsatz 80 %) ist der Satz bei 155 g/km
  höchstens 31 %; das Dach wirkt nur weit über der Malusgrenze. Gilt für die angewendeten Werte des Modells, nicht für Jahre mit anderen Schritten (2022, 2023). Die 31 % sind nur eine Schranke für alle Jahre; tatsächlich erreicht werden sie erst am Rand des Modells (2056, Abzugsbetrag 1); 2026 sind es 13 %. Ab 2057 gilt die Schranke nur, weil die `Nat`-Subtraktion den Abzugsbetrag bei null abschneidet (ohne Abschneiden wären es 2058 schon 32 %).
* **Die 350 Euro Abzugsposten machen die Steuer bei kleinem Satz zur Schwelle** (`steuerPkw_null_gdw_ohne_malus`): Bei 1 % Satz ist die Steuer null bis zu einer Bemessungsgrundlage von
  35 000,99 Euro und ab 35 001,00 Euro 1 Cent (`steuerPkw_schwelle_beispiel`).
* **Jedes g/km über der Malusgrenze kostet mindestens den Malusbetrag** (`steuerPkw_malus_je_gramm`), 2026 also mindestens 80 Euro, sobald überhaupt Steuer anfällt; steigt dabei der
  Satz, kommt dessen Anteil hinzu (Beispiel `steuerPkw_malus_beispiel`: 80 Euro Unterschied zwischen 180 und 181 g/km bei 30 000 Euro Bemessungsgrundlage, Satz in beiden Fällen 18 %).
* **Das Modell hat einen Rand im Jahr 2057** (`abzugPkw_ab_2057_null`): Der Abzugsbetrag sinkt jährlich um 3 (Abs 7), die Subtraktion in `Nat` schneidet bei null ab. Abs 7 nennt kein Ende der
  Absenkung und sagt nicht, was bei null geschieht; das Abschneiden bei null ist eine Annahme des Modells, es ist dort **nicht** als Gesetzesaussage zu lesen.
* **Altwerte:** Die Dezember-Grenze und die Aprilgrenze sind scharf (`altwerte_gdw`). Annahme: Das Modell prüft nicht, dass die Lieferung nach dem Vertrag liegt (`altwerteAnwendbar` ist für
  `lieferJahr = vertragJahr` mit früherem Liefermonat auch wahr); der Wortlaut verlangt ohnehin einen Vertrag vor der Lieferung. **Bei Lieferung im Vertragsjahr** ist die Funktion zwar wahr, die „bis zum 31. Dezember eines Jahres geltenden Werte“ sind dann aber die laufenden Werte; `werteJahr` (Vorjahr) ist nur für eine Lieferung im Folgejahr gedacht, sonst entstünden falsche Vorjahreswerte.

## Nicht modelliert

* Alles, was in `NoVAG/Tarif.lean` unter »Nicht modelliert« steht (Entstehung der Steuerschuld, Wohnmobile, NEFZ-Faktor, Gebrauchtfahrzeuge, Nachweis des CO2-Werts, Fassungen vor 2022).
* Die Jahre vor 2024 für Aussagen, die ausdrücklich ab 2024 gelten (`satzPkw_unter_malusgrenze`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NoVAG.TarifAllaussagen

open AustrianLawLean.NoVAG.Tarif

/-- Hilfssatz: Der Höchststeuersatz für Pkw ist immer mindestens 50 (Ausgangswert in § 6 Abs 2, ab dort nur Erhöhungen nach Abs 7). -/
theorem hoechstsatzPkw_ab_50 (j : Nat) : 50 ≤ hoechstsatzPkw j := by
  unfold hoechstsatzPkw; omega

/-- Hilfssatz: Ab dem Jahr 2024 sind die drei Schritte des Abs 7 Satz 2 vollzogen; Höchststeuersatz 80, Malusgrenze 155, Malusbetrag 80 Euro. -/
theorem werte_ab_2024 (j : Nat) (h : 2024 ≤ j) :
    hoechstsatzPkw j = 80 ∧ malusgrenzePkw j = 155 ∧ malusbetragPkw j = 80 := by
  unfold hoechstsatzPkw malusgrenzePkw malusbetragPkw schritte
  omega

/-- Hilfssatz: Das kaufmännische Runden ist monoton im Zähler. -/
theorem gerundet_monoton {a b : Nat} (n : Nat) (h : a ≤ b) : gerundet a n ≤ gerundet b n := by
  unfold gerundet
  exact Nat.div_le_div_right (by omega)

/-! ## Der Pkw-Satz (§ 6 Abs 2) -/

/-- § 6 Abs 2 (Satz bei Pkw): Der Satz ist genau dann null, wenn der CO2-Wert höchstens 2 g/km über dem Abzugsbetrag liegt (dividiert durch fünf, kaufmännisch gerundet:
    0,4 ergibt 0, 0,6 ergibt 1). Für jedes Jahr und jeden CO2-Wert. -/
theorem satzPkw_null_gdw (j c : Nat) : satzPkw j c = 0 ↔ c ≤ abzugPkw j + 2 := by
  have := hoechstsatzPkw_ab_50 j
  unfold satzPkw gerundet
  omega

/-- § 6 Abs 2 (Höchststeuersatz): Der Satz erreicht den Höchststeuersatz genau dann, wenn der Zähler `c - Abzugsbetrag` mindestens `5 · Höchstsatz − 2` beträgt (der Rest der
    kaufmännischen Rundung). Für jedes Jahr und jeden CO2-Wert. -/
theorem satzPkw_hoechst_gdw (j c : Nat) :
    satzPkw j c = hoechstsatzPkw j ↔ 5 * hoechstsatzPkw j ≤ (c - abzugPkw j) + 2 := by
  have := hoechstsatzPkw_ab_50 j
  unfold satzPkw gerundet
  omega

/-- § 6 Abs 2 (Höchststeuersatz): Der Satz übersteigt den Höchststeuersatz nie. -/
theorem satzPkw_hoechstens (j c : Nat) : satzPkw j c ≤ hoechstsatzPkw j := by
  unfold satzPkw
  omega

/-- 2026: Der Satz beginnt bei 94 g/km (1 %), der Höchststeuersatz von 80 % wird bei 489 g/km erreicht (488 g/km: 79 %). -/
theorem satzPkw_hoechst_beispiele :
    satzPkw 2026 93 = 0 ∧ satzPkw 2026 94 = 1 ∧ satzPkw 2026 488 = 79 ∧ satzPkw 2026 489 = 80 ∧
    satzPkw 2026 1000 = 80 := by
  decide

/-- § 6 Abs 2 mit Abs 7: Ab dem Jahr 2024 ist der Satz unter und an der Malusgrenze (155 g/km) höchstens 31 % und damit weit unter dem Höchststeuersatz von 80 %. Gilt für jedes Jahr ab 2024
    (für 2022 und 2023 liegen Höchstsatz und Malusgrenze anders). -/
theorem satzPkw_unter_malusgrenze (j c : Nat) (hj : 2024 ≤ j) (hc : c ≤ malusgrenzePkw j) :
    satzPkw j c ≤ 31 ∧ satzPkw j c < hoechstsatzPkw j := by
  have ⟨h1, h2, _⟩ := werte_ab_2024 j hj
  unfold satzPkw gerundet
  rw [h1]
  rw [h2] at hc
  omega

/-! ## Die Pkw-Steuer -/

/-- Hilfssatz: Der Satz wächst mit dem CO2-Wert. -/
theorem satzPkw_monoton (j : Nat) {c d : Nat} (h : c ≤ d) : satzPkw j c ≤ satzPkw j d := by
  have := gerundet_monoton (n := 5) (a := c - abzugPkw j) (b := d - abzugPkw j) (by omega)
  unfold satzPkw
  omega

/-- § 6 Abs 2: Eine höhere Bemessungsgrundlage ergibt nie weniger NoVA (gleiches Jahr, gleicher CO2-Wert). -/
theorem steuerPkw_monoton_bmg (j c : Nat) {b b' : Nat} (h : b ≤ b') :
    steuerPkw j c b ≤ steuerPkw j c b' := by
  have := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_right (satzPkw j c) h)
  unfold steuerPkw
  omega

/-- § 6 Abs 2 Satz 5 und 6 („Die Berechnung kann zu keiner Steuergutschrift führen“): Die Steuer ist genau dann null, wenn Satzbetrag und Malus zusammen höchstens den Abzugsposten
    von 350 Euro (35 000 Cent) ergeben. -/
theorem steuerPkw_null_gdw (j c b : Nat) :
    steuerPkw j c b = 0 ↔
      b * satzPkw j c / 100 + 100 * malusbetragPkw j * (c - malusgrenzePkw j) ≤ 100 * abzugspostenEuro := by
  unfold steuerPkw
  omega

/-- Unter oder an der Malusgrenze (kein Malus) ist die Steuer genau dann null, wenn `Bemessungsgrundlage · Satz < 3 500 100` ist (Bemessungsgrundlage in Cent, Satz in Prozent). -/
theorem steuerPkw_null_gdw_ohne_malus (j c b : Nat) (hc : c ≤ malusgrenzePkw j) :
    steuerPkw j c b = 0 ↔ b * satzPkw j c < 3500100 := by
  rw [steuerPkw_null_gdw]
  have : c - malusgrenzePkw j = 0 := by omega
  rw [this]
  unfold abzugspostenEuro
  omega

/-- 2026, 94 g/km (Satz 1 %): bei einer Bemessungsgrundlage von 35 000,99 Euro keine Steuer, bei 35 001,00 Euro 1 Cent. -/
theorem steuerPkw_schwelle_beispiel :
    satzPkw 2026 94 = 1 ∧ steuerPkw 2026 94 3500099 = 0 ∧ steuerPkw 2026 94 3500100 = 1 := by
  decide

/-- § 6 Abs 2 Satz 4 (Malus): Liegt der CO2-Wert an oder über dem Malusgrenzwert und ist schon Steuer zu zahlen, kostet jedes weitere g/km mindestens den Malusbetrag (in Cent
    `100 · Malusbetrag`); der steigende Satz kommt hinzu. Voraussetzung ist `0 < Steuer` (bei null Steuer verschwindet der Malus im Abzugsposten). Für jedes Jahr, jeden CO2-Wert und jede Bemessungsgrundlage. -/
theorem steuerPkw_malus_je_gramm (j c b : Nat) (hc : malusgrenzePkw j ≤ c) (hpos : 0 < steuerPkw j c b) :
    steuerPkw j c b + 100 * malusbetragPkw j ≤ steuerPkw j (c + 1) b := by
  have h1 := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_left b (satzPkw_monoton j (by omega : c ≤ c + 1)))
  have h2 : c + 1 - malusgrenzePkw j = (c - malusgrenzePkw j) + 1 := by omega
  unfold steuerPkw at hpos ⊢
  rw [h2, Nat.mul_add, Nat.mul_one]
  omega

/-- 2026: 180 g/km kosten bei 30 000 Euro Bemessungsgrundlage 7 050 Euro, 181 g/km 7 130 Euro; der Unterschied (80 Euro) ist mindestens der Malusbetrag. -/
theorem steuerPkw_malus_beispiel :
    steuerPkw 2026 180 3000000 = 705000 ∧ steuerPkw 2026 181 3000000 = 713000 := by
  decide

/-- Die Steuer übersteigt nie Satzbetrag plus Malus (der Abzugsposten kann sie nur senken). -/
theorem steuerPkw_hoechstens (j c b : Nat) :
    steuerPkw j c b ≤ b * hoechstsatzPkw j / 100 + 100 * malusbetragPkw j * (c - malusgrenzePkw j) := by
  have h := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_left b (satzPkw_hoechstens j c))
  unfold steuerPkw
  omega

/-! ## Krafträder (§ 6 Abs 1 und Abs 6 Z 1) -/

/-- § 6 Abs 1: Der Satz für Krafträder ist genau dann null, wenn der CO2-Wert höchstens 1 g/km über dem Abzugsbetrag liegt (dividiert durch vier, kaufmännisch gerundet: 0,25 ergibt 0, 0,5 ergibt 1). -/
theorem satzKraftrad_null_gdw (j c : Nat) : satzKraftrad j c = 0 ↔ c ≤ abzugKraftrad j + 1 := by
  unfold satzKraftrad gerundet
  omega

/-- § 6 Abs 1 („Der Höchststeuersatz beträgt 30%“): Der Höchstsatz wird genau ab `Abzugsbetrag + 118` g/km erreicht (117 g/km darüber: 29 %); kein Satz übersteigt 30 %. -/
theorem satzKraftrad_dreissig_gdw (j c : Nat) :
    satzKraftrad j c = 30 ↔ abzugKraftrad j + 118 ≤ c := by
  unfold satzKraftrad gerundet
  omega

/-- Kein Satz für Krafträder übersteigt 30 %. -/
theorem satzKraftrad_hoechstens (j c : Nat) : satzKraftrad j c ≤ 30 := by
  unfold satzKraftrad
  omega

/-- 2026 (Abzugsbetrag 51): Satz null bis 52 g/km, 1 % ab 53 g/km, 30 % ab 169 g/km (168 g/km: 29 %). -/
theorem satzKraftrad_beispiele :
    satzKraftrad 2026 52 = 0 ∧ satzKraftrad 2026 53 = 1 ∧ satzKraftrad 2026 168 = 29 ∧
    satzKraftrad 2026 169 = 30 := by
  decide

/-- Hilfssatz: Der Satz für Krafträder wächst mit dem CO2-Wert. -/
theorem satzKraftrad_monoton (j : Nat) {c d : Nat} (h : c ≤ d) : satzKraftrad j c ≤ satzKraftrad j d := by
  have := gerundet_monoton (n := 4) (a := c - abzugKraftrad j) (b := d - abzugKraftrad j) (by omega)
  unfold satzKraftrad
  omega

/-- § 6 Abs 1 letzter Satz („erhöht sich die Steuer für den die Grenze von 150 g/km übersteigenden CO2-Ausstoß um 20 Euro je g/km“): Ab 150 g/km kostet jedes weitere g/km mindestens 20 Euro
    (2 000 Cent) mehr; der steigende Satz kommt hinzu. Für jedes Jahr, jeden CO2-Wert und jede Bemessungsgrundlage. -/
theorem steuerKraftrad_je_gramm (j c b : Nat) (hc : 150 ≤ c) :
    steuerKraftrad j c b + 2000 ≤ steuerKraftrad j (c + 1) b := by
  have h1 := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_left b (satzKraftrad_monoton j (by omega : c ≤ c + 1)))
  unfold steuerKraftrad
  have h2 : c + 1 - 150 = (c - 150) + 1 := by omega
  rw [h2]
  omega

/-- 2026, Motorrad bei 10 000 Euro Bemessungsgrundlage: 150 g/km ergeben 25 % (2 500 Euro), 151 g/km ebenfalls 25 % und dazu 20 Euro für das erste g/km über 150. -/
theorem steuerKraftrad_je_gramm_beispiel :
    steuerKraftrad 2026 150 1000000 = 250000 ∧ steuerKraftrad 2026 151 1000000 = 252000 := by
  decide

/-- § 6 Abs 6 Z 1: Der Satz für Krafträder ohne CO2-Wert ist genau dann null, wenn der Hubraum höchstens 124 ccm beträgt ((Hubraum − 100) · 0,02 ergibt unter 0,5). -/
theorem satzKraftradOhneCo2_null_gdw (h : Nat) : satzKraftradOhneCo2 h = 0 ↔ h ≤ 124 := by
  unfold satzKraftradOhneCo2 gerundet
  omega

/-- § 6 Abs 6 Z 1 („Der Höchststeuersatz beträgt 30%“): Er wird genau ab 1 575 ccm erreicht (1 574 ccm: 29 %). -/
theorem satzKraftradOhneCo2_dreissig_gdw (h : Nat) : satzKraftradOhneCo2 h = 30 ↔ 1575 ≤ h := by
  unfold satzKraftradOhneCo2 gerundet
  omega

/-- Mehr Hubraum ergibt nie einen niedrigeren Satz. -/
theorem satzKraftradOhneCo2_monoton {h h' : Nat} (hh : h ≤ h') :
    satzKraftradOhneCo2 h ≤ satzKraftradOhneCo2 h' := by
  unfold satzKraftradOhneCo2 gerundet
  omega

/-- Beispiele an beiden Seiten der Grenzen: 124 ccm 0 %, 125 ccm 1 %; 1 574 ccm 29 %, 1 575 ccm 30 %. -/
theorem satzKraftradOhneCo2_beispiele :
    satzKraftradOhneCo2 124 = 0 ∧ satzKraftradOhneCo2 125 = 1 ∧ satzKraftradOhneCo2 1574 = 29 ∧
    satzKraftradOhneCo2 1575 = 30 := by
  decide

/-- `steuer` wählt die Rechnung nach Klasse und CO2-Wert (§ 6 Abs 1, 2 und 6): Pkw mit CO2-Wert (Abs 2), Pkw ohne Wert mit dem Zweifachen der Nennleistung (Abs 6 Z 2), Kraftrad mit CO2-Wert (Abs 1),
    Kraftrad ohne Wert nach Hubraum (Abs 6 Z 1); jeweils für 2026 und eine Bemessungsgrundlage von 10 000 Euro, dazu die Kraftrad-Abzugsbeträge vor 2024 (Ausgangswert 55). -/
theorem steuer_klassen_beispiele :
    steuer 2026 { klasse := .pkw, co2 := some 130, bemessungsgrundlage := 1000000 } = 45000 ∧
    steuer 2026 { klasse := .pkw, co2 := none, leistungKw := 65, bemessungsgrundlage := 1000000 } = 45000 ∧
    steuer 2026 { klasse := .kraftrad, co2 := some 100, bemessungsgrundlage := 1000000 } = 120000 ∧
    steuer 2026 { klasse := .kraftrad, co2 := none, hubraum := 600, bemessungsgrundlage := 1000000 } = 100000 ∧
    abzugKraftrad 2022 = 55 ∧ abzugKraftrad 2023 = 55 ∧ abzugKraftrad 2024 = 53 := by
  decide

/-! ## Altwerte (§ 6 Abs 7 letzter Satz) und Jahreswerte -/

/-- § 6 Abs 7 letzter Satz: Für Monate 1 bis 12 sind die Altwerte genau dann anwendbar, wenn der Vertrag vor dem 1. Dezember geschlossen wurde (Monat höchstens 11) und die Lieferung im selben Jahr oder
    im Folgejahr bis einschließlich März erfolgt. -/
theorem altwerte_gdw (vj vm lj lm : Nat) (h1 : 1 ≤ vm) (h2 : vm ≤ 12) (h3 : 1 ≤ lm) (h4 : lm ≤ 12) :
    altwerteAnwendbar vj vm lj lm = true ↔ vm ≤ 11 ∧ (lj = vj ∨ (lj = vj + 1 ∧ lm ≤ 3)) := by
  unfold altwerteAnwendbar
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiele zu `altwerte_gdw`: Vertrag im November 2026, Lieferung im März 2027 ja, im April 2027 nein; Vertrag im Dezember nie; Lieferung im Dezember desselben Jahres ist für die Funktion wahr (Altwerte wären dann die laufenden Werte, siehe Befund). -/
theorem altwerte_beispiele :
    altwerteAnwendbar 2026 11 2027 3 = true ∧ altwerteAnwendbar 2026 11 2027 4 = false ∧
    altwerteAnwendbar 2026 12 2027 1 = false ∧ altwerteAnwendbar 2026 3 2026 12 = true := by
  decide

/-- § 6 Abs 2 mit Abs 7 Satz 3 („Die jährliche Absenkung des CO2-Abzugsbetrages gemäß Abs. 2 wird ab 1. Jänner 2025 mit dem Wert 3 fortgesetzt“): Von 2024 bis 2056 sinkt der Pkw-Abzugsbetrag
    jedes Jahr um genau 3. -/
theorem abzugPkw_schritt (j : Nat) (h1 : 2024 ≤ j) (h2 : j ≤ 2055) :
    abzugPkw (j + 1) + 3 = abzugPkw j := by
  unfold abzugPkw schritte
  omega

/-- Rand des Modells: Der Abzugsbetrag nach `Nat`-Subtraktion ist ab 2057 null (2056: 1 g/km). Das Gesetz sagt über Jahre so weit in der Zukunft nichts. -/
theorem abzugPkw_ab_2057_null (j : Nat) (h : 2057 ≤ j) : abzugPkw j = 0 := by
  unfold abzugPkw schritte
  omega

/-- § 6 Abs 1 mit Abs 7 Satz 1 („alle zwei Jahre jeweils um den Wert 2 abgesenkt“): Vom Jahr 2024 an bleibt der Kraftrad-Abzugsbetrag im zweiten Jahr eines Schritts gleich und sinkt im
    nächsten Schritt um 2 (Schritte 2024/25, 2026/27, …; `k ≤ 25` heißt bis 2076, danach schneidet die `Nat`-Subtraktion ab). Der erste Schritt (2023 auf 2024, von 55 auf 53) steht in `steuer_klassen_beispiele`. -/
theorem abzugKraftrad_zweijahresschritt (k : Nat) (hk : k ≤ 25) :
    abzugKraftrad (2024 + 2 * k + 1) = abzugKraftrad (2024 + 2 * k) ∧
    abzugKraftrad (2024 + 2 * k + 2) + 2 = abzugKraftrad (2024 + 2 * k) := by
  unfold abzugKraftrad
  constructor <;> (split <;> split <;> omega)

end AustrianLawLean.NoVAG.TarifAllaussagen
