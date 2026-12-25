import AustrianLawLean.KtnSHG.Lebensunterhalt

/-!
# K-SHG 2021 § 12: Allaussagen zu Pro-Kopf-Anteil, Stufenformel und Alleinerziehenden-Zuschlag

Ergänzt `AustrianLawLean.KtnSHG.Lebensunterhalt`. Dort steht der Pro-Kopf-Vergleich nur als Zahlenbeispiel
(`pro_kopf_drei_gegen_zwei`); hier gilt er für jede Personenzahl. Keine Definition des
Grundmoduls wird geändert.

Fassung: wie im Grundmodul, K-SHG 2021 (Gesetzesnummer 20000380), § 12 (`LKT40019897`, Fassung ab 1. Jänner 2025). Der Wortlaut der
Z 1 bis 4 steht im Kopf des Grundmoduls. Drei Rechenwege sind Lesarten des Wortlauts: **Z 2 lit a und b** (je 70 v. H. für die ersten zwei,
45 v. H. ab der dritten volljährigen Person; im Grundmodul als Lesart gekennzeichnet), **Z 3** (21 v. H. je minderjähriger Person; der Text sagt bei
Z 3 nicht ‚pro‘ wie bei Z 2 lit a) und **Z 4** (die Zuschläge der Stufen lit a bis d werden für die Kinder in der Reihenfolge ihrer
Zählung zusammengerechnet, also 12, 21, 27, 30 …; nur für alleinerziehende Personen, nie für Paare). Die Gegenlesart zu Z 4 zeigt ein `example`
bei `alleinerziehend_gegen_paar` (die zu Z 3 wird nicht gezeigt). Dass der Anteil ‚je Person‘ der Prozentsatz geteilt durch die Zahl der volljährigen
leistungsberechtigten Personen ist, folgt aus § 12 Abs 4 Satz 1 (gleichmäßige Aufteilung der Summe nach Abs 2 Z 2; hier nur auf die Zahl der
Erwachsenen bezogen, ohne die Frage, wer ‚leistungsberechtigt‘ ist). Die Deckelung nach § 13 Abs 1 (`LKT40018062`, Stand 22. Dezember 2026: 175 v. H. des Richtsatzes je
Haushaltsgemeinschaft für die Geldleistungen der volljährigen Personen) steht in `KtnSHG.Zuschlaege` und ist hier nicht eingerechnet; bei drei und mehr Erwachsenen (185 v. H. und mehr) greift sie, soweit keine Ausnahme des § 13 gilt.

## Rechtsprechung

Keine; das Grundmodul nennt die Abfrage vom 17. 12. 2026 (0 Treffer beim Vwgh und beim Lvwg). Hier nicht erneut abgefragt.

## Befunde

* **Je Person nie mehr (`pro_kopf_nicht_steigend`, `pro_kopf_ab_zwei_streng`):** Im Modell steigt der Anteil je volljähriger Person
  (Prozentsatz geteilt durch Personenzahl) nie, wenn eine volljährige Person dazukommt: von einer auf zwei volljährige Personen der Z 2 bleibt er bei 70 v. H.
  (gleich; der Übergang von der alleinstehenden Person der Z 1 mit 100 v. H. zum Paar gehört nicht dazu), ab zwei Personen sinkt er streng (zwei auf drei: 70 auf 61,7 v. H.). Gilt für die Prozentstufen der Z 2 nach der Lesart
  des Grundmoduls, ohne minderjährige Personen und ohne Rundung. Die Ungleichung ist ganzzahlig über Kreuzmultiplikation ausgedrückt. Ohne Deckelung nach § 13: ab drei Erwachsenen (185 v. H.) liegt die Summe über der Grenze von 175 v. H.
* **Hilfssatz (ausgewiesen, nur Entfaltung der Definition; `haushalt_ab_zwei`):** Ab zwei volljährigen Personen sind es `45 · n + 50` v. H.
* **Zuwachs je Kind bei Alleinerziehenden (ausgewiesen als Entfaltung: `alleinerziehend_zuwachs`, `zuwachs_grenzen`):** Jedes weitere Kind erhöht den Prozentsatz um
  21 v. H. (Z 3) plus die Stufe der Z 4 (12, 9, 6, danach 3 v. H.), also um 33, 30, 27, danach 24 v. H.; der Zuwachs liegt immer zwischen
  24 und 33 v. H. und steigt nie, wenn ein Kind dazukommt (`zuwachs_nicht_steigend`; er sinkt von 33 auf 30, 27, 24 und bleibt dann gleich).
* **Folge der Lesart, kein Wortlaut (`alleinerziehend_gegen_paar`):** Eine alleinerziehende Person mit `k` Kindern erhält höchstens so
  viel wie zwei volljährige Personen mit denselben `k` Kindern (140 + 21 · k v. H.) genau dann, wenn `k ≤ 7`; ab acht Kindern liegt der
  Prozentsatz der Alleinerziehenden darüber (Zuschlag 42 v. H. gegen den Unterschied von 40 v. H. zwischen 140 und 100). Das Gesetz vergleicht beide
  Haushaltstypen nicht (die Zuschläge der Z 4 gibt es nur für Alleinerziehende, nicht für Paare); der Satz zeigt nur, wo die Rechenwege der Z 1 bis 4 sich im Modell kreuzen. Ohne Deckelung nach § 13 (siehe `KtnSHG.Zuschlaege`).
* **Rundung (`summe_abgerundet`, `summe_zerlegung`):** Die Summe in Cent ist abgerundet und weicht um weniger als einen Cent vom exakten
  Wert ab. Setzt man die Summe aus Teilsummen zusammen (Erwachsene, Kinder), ist das Ergebnis aus zwei Teilsummen höchstens um einen Cent
  kleiner als die Summe der Gesamtrechnung (ausgewiesen: Rechenregel der Abrundung). Das Gesetz sagt nichts zur Rundung; für Richtsätze in vollen Euro geht die Rechnung ohne Rest auf
  (`summe_voller_euro`), und Teilsummen ergeben dann genau die Gesamtsumme (`summe_zerlegung_voller_euro`). Lesart: Rundung nach unten.

## Nicht modelliert

Wie im Grundmodul (Richtsatz, Haushaltsgemeinschaft). Zuschläge Z 5 bis 7, Deckelung, Wohnbeihilfe und stationäre Abdeckung stehen
in `KtnSHG.Zuschlaege`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 K-SHG 2021 (Allaussagen) | `pro_kopf_nicht_steigend`, `alleinerziehend_gegen_paar`, `pro_kopf_ab_zwei_streng`

namespace AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen

open AustrianLawLean.KtnSHG.Lebensunterhalt

/-- Geschlossene Form der Lesart von Z 2 lit a und b: Ab zwei volljährigen Personen sind es `45 · n + 50` v. H. (Entfaltung der Definition
    `haushaltErwachsenPct`, hier ausgewiesen als Hilfssatz). -/
theorem haushalt_ab_zwei (n : Nat) (h : 2 ≤ n) : haushaltErwachsenPct n = 45 * n + 50 := by
  match n, h with
  | 2, _ => decide
  | n + 3, _ => show 140 + 45 * (n + 1) = 45 * (n + 3) + 50; omega

/-- **Je Person nie mehr** (für jede Personenzahl `n ≥ 1`, Lesart des Grundmoduls): Kommt eine volljährige Person dazu, steigt der Anteil
    je Person nicht: `p(n+1) / (n+1) ≤ p(n) / n`, als Kreuzmultiplikation. Ohne minderjährige Personen, ohne Rundung. -/
theorem pro_kopf_nicht_steigend (n : Nat) (h : 1 ≤ n) :
    haushaltErwachsenPct (n + 1) * n ≤ haushaltErwachsenPct n * (n + 1) := by
  match n, h with
  | 1, _ => decide
  | n + 2, _ =>
    rw [haushalt_ab_zwei (n + 2 + 1) (by omega), haushalt_ab_zwei (n + 2) (by omega)]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
    omega

/-- **Ab zwei Personen streng:** Ab der zweiten volljährigen Person sinkt der Anteil je Person bei jeder weiteren streng. -/
theorem pro_kopf_ab_zwei_streng (n : Nat) (h : 2 ≤ n) :
    haushaltErwachsenPct (n + 1) * n < haushaltErwachsenPct n * (n + 1) := by
  match n, h with
  | n + 2, _ =>
    rw [haushalt_ab_zwei (n + 2 + 1) (by omega), haushalt_ab_zwei (n + 2) (by omega)]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
    omega

/-- Anwendung (Beispiel für `pro_kopf_ab_zwei_streng`): von zwei auf drei Personen 185 · 2 = 370 < 420 = 140 · 3; von vier auf fünf
    275 · 4 = 1 100 < 1 150 = 230 · 5. -/
example : haushaltErwachsenPct 3 * 2 < haushaltErwachsenPct 2 * 3 ∧
    haushaltErwachsenPct 5 * 4 < haushaltErwachsenPct 4 * 5 := by
  decide

/-- Zwischen einer und zwei Personen bleibt der Anteil je Person gleich (70 v. H.): die Ungleichung ist dort scharf (Gleichheit). -/
theorem pro_kopf_eins_zwei_gleich : haushaltErwachsenPct 2 * 1 = haushaltErwachsenPct 1 * 2 := by
  decide

/-- **Zuwachs je Kind bei Alleinerziehenden** (Z 1, 3 und 4, für jede Kinderzahl `k`): Das `k`-te weitere Kind erhöht den Prozentsatz um
    21 v. H. (Z 3) plus 12, 9, 6 für das erste, zweite, dritte Kind, danach 3 v. H. (Z 4 lit a bis d). -/
theorem alleinerziehend_zuwachs (k : Nat) :
    alleinerziehendPct (k + 1) = alleinerziehendPct k + 21 +
      (if k = 0 then 12 else if k = 1 then 9 else if k = 2 then 6 else 3) := by
  match k with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | k + 3 =>
    unfold alleinerziehendPct minderjaehrigPct
    match k with
    | 0 => decide
    | k + 1 =>
      show 100 + 21 * (k + 1 + 3 + 1) + (27 + 3 * (k + 1 + 1)) = 100 + 21 * (k + 1 + 3) + (27 + 3 * (k + 1)) + 21 + 3
      omega

/-- Der Zuwachs je Kind liegt immer zwischen 24 und 33 v. H. -/
theorem zuwachs_grenzen (k : Nat) :
    24 ≤ alleinerziehendPct (k + 1) - alleinerziehendPct k ∧ alleinerziehendPct (k + 1) - alleinerziehendPct k ≤ 33 := by
  rw [alleinerziehend_zuwachs]
  match k with
  | 0 | 1 | 2 => simp <;> omega
  | k + 3 => simp <;> omega

/-- Der Zuwachs je Kind steigt nie, wenn ein Kind dazukommt (Stufen 33, 30, 27, dann 24: er sinkt, bis er bei 24 gleich bleibt). -/
theorem zuwachs_nicht_steigend (k : Nat) :
    alleinerziehendPct (k + 2) - alleinerziehendPct (k + 1) ≤ alleinerziehendPct (k + 1) - alleinerziehendPct k := by
  rw [alleinerziehend_zuwachs (k + 1), alleinerziehend_zuwachs k]
  match k with
  | 0 | 1 | 2 => simp <;> omega
  | k + 3 => simp <;> omega

/-- **Folge der Lesart** (kein Wortlaut, das Gesetz vergleicht die Haushaltstypen nicht): Eine alleinerziehende Person mit `k` Kindern
    hat höchstens den Prozentsatz zweier volljähriger Personen mit denselben Kindern (140 + 21 · k) genau dann, wenn `k ≤ 7`. -/
theorem alleinerziehend_gegen_paar (k : Nat) :
    alleinerziehendPct k ≤ haushaltErwachsenPct 2 + minderjaehrigPct k ↔ k ≤ 7 := by
  unfold alleinerziehendPct minderjaehrigPct alleinstehendPct
  match k with
  | 0 | 1 | 2 | 3 => decide
  | k + 4 =>
    show 100 + 21 * (k + 4) + (27 + 3 * (k + 1)) ≤ 140 + 21 * (k + 4) ↔ k + 4 ≤ 7
    omega

/-- Beispiel zu `alleinerziehend_gegen_paar`: bei sieben Kindern 100 + 147 + 39 = 286 gegen 140 + 147 = 287 v. H.; bei acht Kindern
    100 + 168 + 42 = 310 gegen 308 v. H. -/
example : alleinerziehendPct 7 = 286 ∧ haushaltErwachsenPct 2 + minderjaehrigPct 7 = 287 ∧
    alleinerziehendPct 8 = 310 ∧ haushaltErwachsenPct 2 + minderjaehrigPct 8 = 308 := by
  decide

/-- **Gegenlesart zu Z 4** (Beispiel, kein Wortlaut): Zählte man als Zuschlag der Z 4 nur die Stufe der letzten Person (12, 9, 6, 3
    statt 12, 21, 27, 30), wären es bei drei Kindern 6 statt 27 v. H.; dann läge die Alleinerziehende bei acht Kindern mit 100 + 168 + 3 = 271
    v. H. unter dem Paar mit 308 v. H., die Kippstelle von `alleinerziehend_gegen_paar` hinge also an der kumulativen Lesart. -/
example : 100 + minderjaehrigPct 8 + 3 < haushaltErwachsenPct 2 + minderjaehrigPct 8 ∧ alleinerziehendZuschlagPct 3 = 27 := by
  decide

/-- **Rundung:** Die Summe in Cent ist abgerundet: `100 · summe ≤ Richtsatz · Prozent < 100 · summe + 100`. -/
theorem summe_abgerundet (r p : Nat) : summe r p * 100 ≤ r * p ∧ r * p < summe r p * 100 + 100 := by
  unfold summe; omega

/-- Zerlegung: Die Summe aus Teilsummen (etwa Erwachsene und Kinder je für sich) ist höchstens einen Cent kleiner als die Summe der
    Gesamtrechnung und nie größer. Lesart: Rundung nach unten; das Gesetz regelt die Rundung nicht. -/
theorem summe_zerlegung (r a b : Nat) :
    summe r a + summe r b ≤ summe r (a + b) ∧ summe r (a + b) ≤ summe r a + summe r b + 1 := by
  unfold summe
  rw [Nat.mul_add]
  omega

/-- Beispiel zu `summe_zerlegung`: bei 101 Cent Richtsatz und je 50 v. H. sind die Teilsummen je 50 Cent (100), die Gesamtsumme 101. -/
example : summe 101 50 + summe 101 50 = 100 ∧ summe 101 (50 + 50) = 101 := by decide

/-- Bei einem Richtsatz in vollen Euro (durch 100 teilbar) geht die Rechnung ohne Rest auf: `summe = (Richtsatz / 100) · Prozent`. -/
theorem summe_voller_euro (r p : Nat) (h : r % 100 = 0) : summe r p = r / 100 * p := by
  unfold summe
  have : r = 100 * (r / 100) := by omega
  rw [this, Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 100)]
  simp [Nat.mul_div_cancel_left _ (by decide : 0 < 100)]

/-- Bei Richtsatz in vollen Euro ist die Zerlegung exakt: Teilsummen ergeben genau die Gesamtsumme. -/
theorem summe_zerlegung_voller_euro (r a b : Nat) (h : r % 100 = 0) :
    summe r a + summe r b = summe r (a + b) := by
  rw [summe_voller_euro r a h, summe_voller_euro r b h, summe_voller_euro r (a + b) h, Nat.mul_add]

/-- Beispiel zu `summe_voller_euro`: 1 000 Euro Richtsatz (100 000 Cent) und 185 v. H. sind 185 000 Cent. -/
example : summe 100000 185 = 1000 * 185 := by decide

/-! ## Anwendungen der allgemeinen Sätze auf Daten -/

example := haushalt_ab_zwei 4 (by decide)
example := pro_kopf_nicht_steigend 5 (by decide)
example := pro_kopf_ab_zwei_streng 2 (by decide)
example := alleinerziehend_zuwachs 3
example := zuwachs_grenzen 3
example := zuwachs_nicht_steigend 2
example := (alleinerziehend_gegen_paar 7).2 (by decide)
example := summe_abgerundet 101 50
example := summe_zerlegung 101 50 50
example := summe_voller_euro 100000 185 (by decide)
example := summe_zerlegung_voller_euro 100000 140 45 (by decide)

end AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen
