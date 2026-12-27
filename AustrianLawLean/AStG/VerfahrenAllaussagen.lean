import AustrianLawLean.AStG.Verfahren
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# AStG: Fristen für alle Eingaben (Löschzeitraum, Einreichfrist, Verständigung, Ergebnis)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AStG (Gesetzesnummer `20009242`): § 6 (`NOR40173787`), § 8 (`NOR40202322`), § 14 (`NOR40173795`).

`AStG.Verfahren` rechnet die Fristen des Alternative-Streitbeilegung-Gesetzes (AStG, Gesetzesnummer 20009242) an einzelnen Daten
durch. Dieses Modul sagt zu denselben Definitionen, was für **jedes** gültige Datum ab 1600 gilt: in wie viele Tage die
Löschfrist des § 8 Abs 2 und die Einreichfrist des § 6 Abs 6 Z 4 fallen, dass die Lage der Löschung mit dem Tag nie zurückgeht, und
wo die Grenzen scharf sind. Es ändert keine Definition und keinen Satz des Moduls `AStG.Verfahren`; der Wortlaut steht dort im Kopf.

**Umgesetzte Sätze** (wörtlich in `AStG.Verfahren`):

* § 8 Abs 2 Satz 2 AStG: „Die Löschung dieser Daten ist in einem Zeitraum von drei Monaten nach Ablauf von drei Jahren ab der
  Mitteilung des Ergebnisses eines Verfahrens vorzunehmen.“
* § 6 Abs 6 Z 4 AStG: „[…] der Verbraucher die Beschwerde nicht innerhalb einer in den Verfahrensregeln festgesetzten Frist von
  zumindest einem Jahr ab dem Zeitpunkt, zu dem er die Beschwerde beim Unternehmer vorgebracht hat, bei der AS-Stelle eingereicht hat“
* § 6 Abs 7 AStG: „[…] innerhalb von drei Wochen nach Eingang der vollständigen Unterlagen“
* § 14 Abs 1 AStG: „Das Ergebnis des Verfahrens ist den Parteien binnen 90 Tagen nach Eingang der vollständigen Beschwerde […]
  mitzuteilen.“

## Befunde

Alle Befunde gelten für die Rechnung des Modells (Tagesfrist ohne Eingangstag, Monats- und Jahresfrist mit Klemmregel nach
`Datum.plusMonate`, **keine Verschiebung über freie Tage**; Lesarten siehe Kopf von `AStG.Verfahren`) und für gültige Daten ab 1600. Ob ein Fristende auf einem
Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (§ 903 Satz 3 ABGB, Art 5 EuFrÜb), ist in `AStG.Verfahren` offen; ‚nie‘, ‚immer‘ und ‚sicher‘ meinen hier
daher die rechnerischen Enden. Bei einem Ende an einem freien Tag kann das tatsächliche Ende nach einer Lesart später liegen. Das betrifft die Aussagen
‚nach mehr als … Tagen immer abgelaufen‘ (Löschfrist und Einreichfrist); die Aussagen ‚bis … Tage nie abgelaufen‘ bleiben dabei richtig. Beispiele in den Fragen wählen Daten, deren Enden Werktage sind.

* **Der Löschzeitraum beginnt 1096 oder 1097 Tage nach der Mitteilung und ist 89 bis 92 Tage lang**
  (`loeschzeitraum_beginn_tage`, `loeschzeitraum_laenge`). Drei Jahre sind 1095 oder 1096 Tage (`jahre_laenge`), drei Monate 89
  bis 92 Tage (`monate_laenge`). Die Beispiele `loeschzeitraum_schranken_erreicht` erreichen jede dieser Schranken.
* **Sicher in der Lage ist ein Tag nur außerhalb eines schmalen Bandes** (`loeschlage_sicher`): Bis 1095 Tage nach der Mitteilung ist
  die Löschung nie fällig, von 1097 bis 1184 Tagen danach nie anders als ‚im Zeitraum‘, nach mehr als 1188 Tagen nie anders als überfällig (alles ohne Verschiebung).
  Dazwischen (1096 und 1185 bis 1188 Tage) kann die Lage vom Datum der Mitteilung abhängen (`loeschlage_band_beispiele` belegt beide Ausgänge nur bei 1096, bei 1185 und 1188 je einen; die Schranke 1184 wird im Beispiel mit der Mitteilung am 31. Jänner 2098 erreicht; ob sie außerhalb der Jahrhundertjahre-Lücke von 2100 höher liegt, ist nicht bewiesen).
* **Die Lage der Löschung geht nie zurück** (`loeschlage_rang_mono`, `ueberfaellig_bleibt`): Was an einem Tag überfällig ist, bleibt
  es an jedem späteren Tag; der Zeitraum ist nie leer (`loeschzeitraum_nie_leer`).
* **Einreichfrist in Tagen** (`nicht_ablehnbar_binnen_365_tagen`, `ablehnbar_nach_obergrenze`, `ablehnbar_zwoelf_monate_nach_366`):
  Eine Beschwerde, die höchstens 365 Tage nach dem Vorbringen eingeht, trägt nie eine Ablehnung wegen der Einreichfrist, welche zulässige
  Frist (mindestens zwölf Monate) die Verfahrensregeln auch setzen (**Lesart des Moduls** `AStG.Verfahren`: eine kürzere Frist trägt keine Ablehnung; der Wortlaut lässt offen, ob sie stattdessen als ein Jahr gilt). Bei zwölf Monaten ist sie nach mehr als 366 Tagen im Modell (ohne Verschiebung) immer ablehnbar; der 366. Tag ist es je nach Datum, beide Fälle kommen vor
  (`einreichfrist_schranken_erreicht`). Ein späteres Vorbringen verschiebt sie nie nach vorn (`ablehnbar_spaeteres_vorbringen`).

**Ausgewiesene Sätze** (entfalten Definitionen oder folgen aus ausgewiesenen Sätzen; keine Befunde): `loeschlage_gdw`, `ablehnbar_gdw` und
`verstaendigung_vor_ergebnisfrist`. Der letzte sagt: Beginnen die drei Wochen des § 6 Abs 7 und die 90 Tage des § 14 am selben Tag (**Annahme**: das
Gesetz knüpft die eine an die „vollständigen Unterlagen“, die andere an die „vollständige Beschwerde“), liegen die rechnerischen Fristenden 69 Tage
auseinander, und eine feststehend rechtzeitige Verständigung ist auch innerhalb der 90 Tage.

## Rechtsprechung

Keine: zu §§ 6, 8 und 14 AStG gibt es nach `AStG.Verfahren` keine Entscheidung; die Sätze hier sind Rechnung, keine Rechtsprechungssätze.

## Nicht modelliert

* Was `AStG.Verfahren` auslässt (Verschiebung über freie Tage, Zugangsbeschränkung nach § 6 Abs 6 letzter Satz, Verlängerung nach § 14 Abs 2
  ohne Grenze).
* Daten vor 2000 und ungültige Daten: die Sätze setzen gültige Daten ab 1600 voraus, wo die Rechnung der Tage gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 6 Z 4 und Abs 7, 8 Abs 2, 14 Abs 1 AStG (Ergänzung zu `AStG/Verfahren.lean`; keine Rechtsprechung im RIS) | `loeschzeitraum_laenge`, `loeschlage_sicher`, `loeschlage_rang_mono`, `nicht_ablehnbar_binnen_365_tagen`, `ablehnbar_zwoelf_monate_nach_366`

namespace AustrianLawLean.AStG.VerfahrenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AStG.Verfahren

/-! ## § 8 Abs 2: Löschzeitraum in Tagen -/

/-- Hilfssatz: Der Ablauf der drei Jahre ist ein gültiges Datum ab 1600 und liegt 1095 bis 1096 Tage nach der Mitteilung
    (`Datum.jahre_laenge` mit `k = 3`). -/
theorem plusJahre_drei (m : Datum) (hd : m.gueltig = true) (h1600 : 1600 ≤ m.jahr) :
    (Datum.plusJahre m 3).gueltig = true ∧ 1600 ≤ (Datum.plusJahre m 3).jahr ∧
    Datum.toTag m + 1095 ≤ Datum.toTag (Datum.plusJahre m 3) ∧
    Datum.toTag (Datum.plusJahre m 3) ≤ Datum.toTag m + 1096 := by
  have h := Datum.jahre_laenge m 3 hd h1600 (by decide)
  have e1 : Datum.jahreUntergrenze 3 = 1095 := by decide
  have e2 : Datum.jahreObergrenze 3 = 1096 := by decide
  rw [e1, e2] at h
  refine ⟨(Datum.plusMonate_klemmt m (12 * 3) hd).1, ?_, h.1, h.2⟩
  simp only [Datum.plusJahre, Datum.plusMonate]
  omega

/-- **Satz (Beginn des Löschzeitraums; § 8 Abs 2 Satz 2, Rechnung des Modells):** Für jede gültige Mitteilung ab 1600 beginnt der
    Zeitraum von drei Monaten 1096 oder 1097 Tage nach dem Tag der Mitteilung (der Tag nach dem Ablauf von 1095 oder 1096 Tagen). -/
theorem loeschzeitraum_beginn_tage (m : Datum) (hd : m.gueltig = true) (h1600 : 1600 ≤ m.jahr) :
    Datum.toTag m + 1096 ≤ Datum.toTag (loeschzeitraumBeginn m) ∧
    Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag m + 1097 := by
  obtain ⟨hg, hj, hu, ho⟩ := plusJahre_drei m hd h1600
  have := Datum.toTag_folgetag _ hg hj
  unfold loeschzeitraumBeginn
  omega

/-- **Satz (Länge des Löschzeitraums; § 8 Abs 2 Satz 2):** Der Zeitraum von drei Monaten reicht vom Beginn bis zu einem Ende, das 88 bis
    91 Tage nach dem Beginn liegt, er umfasst also (beide Enden mitgezählt) 89 bis 92 Tage. Beide Schranken werden erreicht
    (`loeschzeitraum_schranken_erreicht`). -/
theorem loeschzeitraum_laenge (m : Datum) (hd : m.gueltig = true) (h1600 : 1600 ≤ m.jahr) :
    Datum.toTag (loeschzeitraumBeginn m) + 88 ≤ Datum.toTag (loeschzeitraumEnde m) ∧
    Datum.toTag (loeschzeitraumEnde m) ≤ Datum.toTag (loeschzeitraumBeginn m) + 91 := by
  obtain ⟨hg, hj, hu, ho⟩ := plusJahre_drei m hd h1600
  have h3 := Datum.monate_laenge (Datum.plusJahre m 3) 3 hg hj
  have e1 : Datum.monateUntergrenze 3 = 89 := by decide
  have e2 : Datum.monateObergrenze 3 = 92 := by decide
  rw [e1, e2] at h3
  have := Datum.toTag_folgetag _ hg hj
  unfold loeschzeitraumBeginn loeschzeitraumEnde
  omega

/-- **Satz (der Zeitraum ist nie leer):** Der Beginn liegt nicht nach dem Ende; am ersten Tag des Zeitraums ist die Löschung also
    ‚im Zeitraum‘ (nicht überfällig). -/
theorem loeschzeitraum_nie_leer (m : Datum) (hd : m.gueltig = true) (h1600 : 1600 ≤ m.jahr) :
    Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag (loeschzeitraumEnde m) ∧
    loeschlage m (loeschzeitraumBeginn m) = .imZeitraum := by
  have h := loeschzeitraum_laenge m hd h1600
  have hle : Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag (loeschzeitraumEnde m) := by omega
  refine ⟨hle, ?_⟩
  unfold loeschlage
  simp [hle]

/-- **Satz (Lage genau dann; ausgewiesen: Entfaltung der Definition):** Die drei Lagen sind durch die Tageszahl von `heute`
    gegenüber Beginn und Ende bestimmt, sofern der Beginn nicht nach dem Ende liegt (das gilt für jede gültige Mitteilung ab 1600,
    `loeschzeitraum_laenge`; ohne die Voraussetzung stimmt die dritte Aussage nicht). -/
theorem loeschlage_gdw (m h : Datum)
    (hne : Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag (loeschzeitraumEnde m)) :
    (loeschlage m h = .nochNichtFaellig ↔ Datum.toTag h < Datum.toTag (loeschzeitraumBeginn m)) ∧
    (loeschlage m h = .imZeitraum ↔
      Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag h ∧ Datum.toTag h ≤ Datum.toTag (loeschzeitraumEnde m)) ∧
    (loeschlage m h = .ueberfaellig ↔ Datum.toTag (loeschzeitraumEnde m) < Datum.toTag h) := by
  by_cases h1 : Datum.toTag h < Datum.toTag (loeschzeitraumBeginn m)
  · have e : loeschlage m h = .nochNichtFaellig := by simp [loeschlage, h1]
    rw [e]
    refine ⟨?_, ?_, ?_⟩ <;> simp <;> omega
  · by_cases h2 : Datum.toTag h ≤ Datum.toTag (loeschzeitraumEnde m)
    · have e : loeschlage m h = .imZeitraum := by simp [loeschlage, h1, h2]
      rw [e]
      refine ⟨?_, ?_, ?_⟩ <;> simp <;> omega
    · have e : loeschlage m h = .ueberfaellig := by simp [loeschlage, h1, h2]
      rw [e]
      refine ⟨?_, ?_, ?_⟩ <;> simp <;> omega

/-- **Satz (sichere Bereiche der Lage, § 8 Abs 2 Satz 2):** Für jede gültige Mitteilung ab 1600 und jeden Tag `h`, gezählt in Tagen
    nach dem Tag der Mitteilung: Bis 1095 Tage danach ist die Löschung noch nicht fällig; von 1097 bis 1184 Tagen danach ist sie im
    Zeitraum; nach mehr als 1188 Tagen ist sie überfällig. Dazwischen kann die Lage vom Datum der Mitteilung abhängen
    (`loeschlage_band_beispiele`; beide Ausgänge sind dort nur für den 1096. Tag belegt). Alles nach der Rechnung des Modells ohne Verschiebung: Endet der Ablauf der drei Jahre oder der
    Zeitraum an einem freien Tag und rückt das Ende nach einer offenen Lesart auf den nächsten Werktag, kann die Lage an einzelnen Tagen anders sein (`AStG.Verfahren`). -/
theorem loeschlage_sicher (m h : Datum) (hd : m.gueltig = true) (h1600 : 1600 ≤ m.jahr) :
    (Datum.toTag h ≤ Datum.toTag m + 1095 → loeschlage m h = .nochNichtFaellig) ∧
    (Datum.toTag m + 1097 ≤ Datum.toTag h → Datum.toTag h ≤ Datum.toTag m + 1184 → loeschlage m h = .imZeitraum) ∧
    (Datum.toTag m + 1188 < Datum.toTag h → loeschlage m h = .ueberfaellig) := by
  obtain ⟨hg, hj, hu, ho⟩ := plusJahre_drei m hd h1600
  have hb := loeschzeitraum_beginn_tage m hd h1600
  have hl := loeschzeitraum_laenge m hd h1600
  have hgdw := loeschlage_gdw m h (by omega)
  refine ⟨fun a => ?_, fun a b => ?_, fun a => ?_⟩
  · exact hgdw.1.2 (by omega)
  · exact hgdw.2.1.2 (by omega)
  · exact hgdw.2.2.2 (by omega)

/-- Rang der Lage in der Reihenfolge der Zeit. -/
def rang : Loeschlage → Nat
  | .nochNichtFaellig => 0
  | .imZeitraum => 1
  | .ueberfaellig => 2

/-- Die Reihenfolge der Ränge ist streng (nicht fällig vor im Zeitraum vor überfällig); sonst wäre `loeschlage_rang_mono` leer (eine konstante Rangfunktion erfüllte es). Die Zahlenwerte selbst
    sind belanglos: Nur die Ordnung zählt (eine Rangfunktion mit anderen, gleich geordneten Zahlen ist gleichwertig; ausgewiesen). -/
theorem rang_streng : rang .nochNichtFaellig < rang .imZeitraum ∧ rang .imZeitraum < rang .ueberfaellig := by
  decide

/-- **Satz (die Lage geht nie zurück):** Liegt `h` nicht nach `h'`, so ist die Lage an `h'` nicht ‚früher‘ als an `h`
    (nicht fällig, im Zeitraum, überfällig in dieser Reihenfolge), für jede Mitteilung und ohne weitere Voraussetzung. -/
theorem loeschlage_rang_mono (m h h' : Datum) (hle : Datum.toTag h ≤ Datum.toTag h') :
    rang (loeschlage m h) ≤ rang (loeschlage m h') := by
  by_cases a1 : Datum.toTag h < Datum.toTag (loeschzeitraumBeginn m)
  · simp [loeschlage, a1, rang]
  · by_cases a2 : Datum.toTag h ≤ Datum.toTag (loeschzeitraumEnde m)
    · have b1 : ¬ Datum.toTag h' < Datum.toTag (loeschzeitraumBeginn m) := by omega
      by_cases b2 : Datum.toTag h' ≤ Datum.toTag (loeschzeitraumEnde m)
      · simp [loeschlage, a1, a2, b1, b2, rang]
      · simp [loeschlage, a1, a2, b1, b2, rang]
    · have b1 : ¬ Datum.toTag h' < Datum.toTag (loeschzeitraumBeginn m) := by omega
      have b2 : ¬ Datum.toTag h' ≤ Datum.toTag (loeschzeitraumEnde m) := by omega
      simp [loeschlage, a1, a2, b1, b2]

/-- **Satz (überfällig bleibt überfällig):** Was an einem Tag überfällig ist, ist es an jedem späteren Tag. -/
theorem ueberfaellig_bleibt (m h h' : Datum) (hle : Datum.toTag h ≤ Datum.toTag h')
    (hu : loeschlage m h = .ueberfaellig) : loeschlage m h' = .ueberfaellig := by
  have := loeschlage_rang_mono m h h' hle
  rw [hu] at this
  cases hl : loeschlage m h' <;> simp [rang, hl] at this ⊢

/-! ## § 6 Abs 6 Z 4: Einreichfrist in Tagen -/

/-- **Satz (Ablehnbarkeit genau dann; ausgewiesen: Entfaltung der Definition):** Wegen der Einreichfrist ist die Beschwerde
    ablehnbar genau dann, wenn die Frist zulässig ist (mindestens zwölf Monate) und das rechnerische Ende vor dem Eingang liegt. -/
theorem ablehnbar_gdw (v e : Datum) (m : Nat) :
    ablehnbarWegenFrist v e m = true ↔
      12 ≤ m ∧ Datum.toTag (Datum.plusMonate v m) < Datum.toTag e := by
  simp [ablehnbarWegenFrist, einreichfristZulaessig]

/-- **Satz (365 Tage reichen immer; § 6 Abs 6 Z 4):** Geht die Beschwerde höchstens 365 Tage nach dem Vorbringen beim Unternehmer
    ein, ist sie nie wegen der Einreichfrist ablehnbar, welche Frist die Verfahrensregeln auch setzen (mit Fristen unter
    zwölf Monaten trägt die Ablehnung ohnehin nicht, Lesart in `AStG.Verfahren`). Für ein gültiges Vorbringen ab 1600. -/
theorem nicht_ablehnbar_binnen_365_tagen (v e : Datum) (m : Nat) (hd : v.gueltig = true) (h1600 : 1600 ≤ v.jahr)
    (h : Datum.toTag e ≤ Datum.toTag v + 365) : ablehnbarWegenFrist v e m = false := by
  by_cases hm : 12 ≤ m
  · have hl := (Datum.monate_laenge v m hd h1600).1
    have hu : 365 ≤ Datum.monateUntergrenze m := by
      unfold Datum.monateUntergrenze
      have : 1 ≤ m / 12 := by omega
      omega
    cases hab : ablehnbarWegenFrist v e m
    · rfl
    · have := (ablehnbar_gdw v e m).1 hab
      omega
  · exact unzulaessige_frist_nie_ablehnbar v e m (by omega)

/-- **Satz (nach der scharfen Obergrenze immer ablehnbar; Folgerung aus `Datum.monate_obergrenze_scharf`):** Bei einer zulässigen Frist von `m` Monaten ist die Beschwerde im Modell immer
    ablehnbar, wenn sie mehr als `Datum.monateObergrenzeScharf m` Tage nach dem Vorbringen eingeht (Daten ab 1600). **Ohne Verschiebung:** Das rechnerische Ende ist `Datum.plusMonate`; rückt es nach
    einer offenen Lesart (Art 5 EuFrÜb, § 903 Satz 3 ABGB) von einem freien Tag auf den nächsten Werktag, ist die Beschwerde in den Tagen dazwischen noch rechtzeitig (`AStG.Verfahren`). -/
theorem ablehnbar_nach_obergrenze (v e : Datum) (m : Nat) (hd : v.gueltig = true) (h1600 : 1600 ≤ v.jahr)
    (hm : 12 ≤ m) (h : Datum.toTag v + Datum.monateObergrenzeScharf m < Datum.toTag e) :
    ablehnbarWegenFrist v e m = true := by
  have := Datum.monate_obergrenze_scharf v m hd h1600
  exact (ablehnbar_gdw v e m).2 ⟨hm, by omega⟩

/-- **Satz (zwölf Monate: ab dem 367. Tag im Modell immer ablehnbar, bis 365 Tage nie):** Bei einer Einreichfrist von zwölf Monaten liegt die
    Grenze zwischen dem 365. und dem 367. Tag nach dem Vorbringen: der 366. Tag hängt davon ab, ob die Frist einen
    29. Februar enthält (`einreichfrist_schranken_erreicht`). Das ‚immer‘ der zweiten Aussage gilt ohne Verschiebung des rechnerischen Endes über freie Tage (offen, siehe `ablehnbar_nach_obergrenze`);
    die erste Aussage (bis 365 Tage nie ablehnbar) bleibt auch mit Verschiebung richtig, denn eine Verschiebung rückt ein Ende nie nach vorn (`Verfahren.verschobenesEnde_nie_frueher`). -/
theorem ablehnbar_zwoelf_monate_nach_366 (v e : Datum) (hd : v.gueltig = true) (h1600 : 1600 ≤ v.jahr) :
    (Datum.toTag e ≤ Datum.toTag v + 365 → ablehnbarWegenFrist v e 12 = false) ∧
    (Datum.toTag v + 366 < Datum.toTag e → ablehnbarWegenFrist v e 12 = true) := by
  refine ⟨nicht_ablehnbar_binnen_365_tagen v e 12 hd h1600, fun h => ?_⟩
  have e12 : Datum.monateObergrenzeScharf 12 = 366 := by decide
  exact ablehnbar_nach_obergrenze v e 12 hd h1600 (by omega) (by omega)

/-- **Satz (ein späteres Vorbringen verschiebt die Ablehnbarkeit nie nach vorn):** Ist die Beschwerde bei Vorbringen am Tag `v'` ablehnbar
    und liegt `v` nicht nach `v'`, dann ist sie bei Vorbringen am Tag `v` auch ablehnbar (aus `Datum.plusMonate_mono`). -/
theorem ablehnbar_spaeteres_vorbringen (v v' e : Datum) (m : Nat) (hv : v.gueltig = true) (hv' : v'.gueltig = true)
    (h1600 : 1600 ≤ v.jahr) (hle : Datum.le v v' = true) (h : ablehnbarWegenFrist v' e m = true) :
    ablehnbarWegenFrist v e m = true := by
  have hm := Datum.plusMonate_mono v v' m hv hv' h1600 hle
  have := (ablehnbar_gdw v' e m).1 h
  exact (ablehnbar_gdw v e m).2 ⟨this.1, by omega⟩

/-! ## § 6 Abs 7 und § 14: Abstand der beiden Fristenden -/

/-- **Satz (beide Fristen bei gleichem Beginn):** Annahme: Der Eingang der vollständigen Unterlagen (§ 6 Abs 7) und der Eingang der vollständigen
    Beschwerde (§ 14 Abs 1) fallen auf denselben Tag `eingang`. Ausgewiesen: Der Satz folgt aus `Verfahren.verstaendigung_gdw` und
    `Verfahren.mitteilung_rechtzeitig_gdw`; der Teil über die 69 Tage gilt auch ohne die Voraussetzung `h`. Ist die Verständigung über die Ablehnung nach § 6 Abs 7 feststehend rechtzeitig
    (`Verfahren.verstaendigung_gdw`), dann ist eine Mitteilung am selben Tag auch nach § 14 Abs 1 feststehend rechtzeitig, mit jeder Verlängerung und
    jeder Wertung zu ‚hochkomplex‘ (`Verfahren.mitteilung_rechtzeitig_gdw`); die rechnerischen Fristenden liegen 69 Tage auseinander (drei Wochen
    gegenüber 90 Tagen). -/
theorem verstaendigung_vor_ergebnisfrist (eingang tag : Datum) (v : Bool) (w : Wertung)
    (h : verstaendigungRechtzeitig eingang tag = .ja) :
    ergebnislage eingang tag v w = .rechtzeitig ∧
    Datum.toTag (ergebnisfristEnde eingang) = Datum.toTag (verstaendigungsfristEnde eingang) + 69 := by
  refine ⟨(mitteilung_rechtzeitig_gdw eingang tag v w).2 ?_, ?_⟩
  · have := (verstaendigung_gdw eingang tag).1.1 h
    omega
  · unfold ergebnisfristEnde verstaendigungsfristEnde
    rw [Datum.toTag_plusTage, Datum.toTag_plusTage]

/-! ## Beispiele -/

/-- Die Schranken von `loeschzeitraum_beginn_tage` und `loeschzeitraum_laenge` werden erreicht: Mitteilung am 1. Jänner 2025
    (drei Jahre 1095 Tage, Beginn 1096 Tage danach), am 1. März 2025 (drei Jahre mit dem Schalttag 2028: 1096 Tage, Beginn nach 1097 Tagen); Mitteilung am
    31. Jänner 2027 (die drei Monate ab dem 31. Jänner 2030 enden am 30. April 2030, 89 Tage, das Ende liegt 88 Tage nach dem Beginn) und am
    1. Juli 2027 (die drei Monate ab dem 1. Juli 2030 enden am 1. Oktober 2030, 92 Tage, das Ende liegt 91 Tage nach dem Beginn). -/
theorem loeschzeitraum_schranken_erreicht :
    Datum.toTag (loeschzeitraumBeginn ⟨2025, 1, 1⟩) = Datum.toTag ⟨2025, 1, 1⟩ + 1096 ∧
    Datum.toTag (loeschzeitraumBeginn ⟨2025, 3, 1⟩) = Datum.toTag ⟨2025, 3, 1⟩ + 1097 ∧
    Datum.toTag (loeschzeitraumEnde ⟨2027, 1, 31⟩) = Datum.toTag (loeschzeitraumBeginn ⟨2027, 1, 31⟩) + 88 ∧
    Datum.toTag (loeschzeitraumEnde ⟨2027, 7, 1⟩) = Datum.toTag (loeschzeitraumBeginn ⟨2027, 7, 1⟩) + 91 := by
  decide +kernel

/-- Der allgemeine Satz `loeschlage_sicher` an Daten: Mitteilung am Freitag, 12. März 2027; 1095 Tage danach (11. März 2030) ist die Löschung
    nicht fällig, 1097 Tage danach (13. März 2030) im Zeitraum, 1189 Tage danach (13. Juni 2030, einen Tag nach dem Ende am Mittwoch, 12. Juni 2030) überfällig.
    Der Ablauf der drei Jahre (Dienstag, 12. März 2030) und das Ende des Zeitraums sind Werktage; die Beispiele hängen daher nicht an einer Verschiebung über freie Tage. -/
example : loeschlage ⟨2027, 3, 12⟩ ⟨2030, 3, 11⟩ = .nochNichtFaellig ∧
    loeschlage ⟨2027, 3, 12⟩ ⟨2030, 3, 13⟩ = .imZeitraum ∧ loeschlage ⟨2027, 3, 12⟩ ⟨2030, 6, 13⟩ = .ueberfaellig := by
  have hd : (⟨2027, 3, 12⟩ : Datum).gueltig = true := by decide
  have h := loeschlage_sicher ⟨2027, 3, 12⟩ ⟨2030, 3, 11⟩ hd (by decide)
  have h' := loeschlage_sicher ⟨2027, 3, 12⟩ ⟨2030, 3, 13⟩ hd (by decide)
  have h'' := loeschlage_sicher ⟨2027, 3, 12⟩ ⟨2030, 6, 13⟩ hd (by decide)
  refine ⟨h.1 (by decide +kernel), h'.2.1 (by decide +kernel) (by decide +kernel), h''.2.2 (by decide +kernel)⟩

/-- Das schmale Band von `loeschlage_sicher`: 1096 Tage nach der Mitteilung ist die Löschung bei einer Mitteilung am 1. Jänner 2025 im
    Zeitraum (Beginn 1096 Tage danach), bei einer Mitteilung am 1. März 2025 noch nicht fällig (Beginn 1097 Tage danach); bei einer Mitteilung am 31. Jänner 2098 endet der Zeitraum nach 1184 Tagen
    (die drei Jahre 2098 bis 2100 haben keinen Schalttag, 2100 ist kein Schaltjahr; der Tag 1185 ist überfällig), bei einer Mitteilung am
    1. März 2025 nach 1188 Tagen (noch im Zeitraum). Die Schranke 1184 wird hier erreicht; ob andere Beginne sie auch erreichen, ist nicht bewiesen. -/
theorem loeschlage_band_beispiele :
    Datum.toTag ⟨2028, 1, 2⟩ = Datum.toTag ⟨2025, 1, 1⟩ + 1096 ∧
    loeschlage ⟨2025, 1, 1⟩ ⟨2028, 1, 2⟩ = .imZeitraum ∧
    Datum.toTag ⟨2028, 3, 1⟩ = Datum.toTag ⟨2025, 3, 1⟩ + 1096 ∧
    loeschlage ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩ = .nochNichtFaellig ∧
    Datum.toTag ⟨2101, 4, 30⟩ = Datum.toTag ⟨2098, 1, 31⟩ + 1184 ∧
    loeschlage ⟨2098, 1, 31⟩ ⟨2101, 4, 30⟩ = .imZeitraum ∧
    loeschlage ⟨2098, 1, 31⟩ ⟨2101, 5, 1⟩ = .ueberfaellig ∧
    Datum.toTag ⟨2028, 6, 1⟩ = Datum.toTag ⟨2025, 3, 1⟩ + 1188 ∧
    loeschlage ⟨2025, 3, 1⟩ ⟨2028, 6, 1⟩ = .imZeitraum := by
  decide +kernel

/-- Einreichfrist von zwölf Monaten, die Grenze in Tagen: Vorbringen am 15. März 2026, Ende am 15. März 2027 nach 365 Tagen
    (am 365. Tag nicht, am 366. Tag ablehnbar); Vorbringen am 15. März 2027, Ende am 15. März 2028 nach 366 Tagen (am 366. Tag
    nicht, am 367. Tag ablehnbar). -/
theorem einreichfrist_schranken_erreicht :
    Datum.toTag (Datum.plusMonate ⟨2026, 3, 15⟩ 12) = Datum.toTag ⟨2026, 3, 15⟩ + 365 ∧
    ablehnbarWegenFrist ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ 12 = false ∧ ablehnbarWegenFrist ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ 12 = true ∧
    Datum.toTag (Datum.plusMonate ⟨2027, 3, 15⟩ 12) = Datum.toTag ⟨2027, 3, 15⟩ + 366 ∧
    ablehnbarWegenFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ 12 = false ∧ ablehnbarWegenFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ 12 = true := by
  decide +kernel

/-- Die allgemeinen Sätze der Einreichfrist an Daten: Vorbringen am Dienstag, 18. Mai 2027, Eingang 365 Tage später (17. Mai 2028): nie ablehnbar,
    bei jeder Frist; Eingang am Montag, 22. Mai 2028 (370 Tage danach) bei zwölf Monaten ablehnbar im Modell. Das rechnerische Ende ist Donnerstag, der 18. Mai 2028, ein Werktag:
    mit und ohne Verschiebung über freie Tage ist der Eingang am 22. Mai verspätet. -/
example : (∀ m, ablehnbarWegenFrist ⟨2027, 5, 18⟩ ⟨2028, 5, 17⟩ m = false) ∧
    ablehnbarWegenFrist ⟨2027, 5, 18⟩ ⟨2028, 5, 22⟩ 12 = true := by
  have hd : (⟨2027, 5, 18⟩ : Datum).gueltig = true := by decide
  refine ⟨fun m => nicht_ablehnbar_binnen_365_tagen _ _ m hd (by decide) (by decide +kernel), ?_⟩
  exact (ablehnbar_zwoelf_monate_nach_366 _ _ hd (by decide)).2 (by decide +kernel)

/-- Die Fristenden der Verständigung und des Ergebnisses liegen bei gleichem Beginn 69 Tage auseinander: Beginn am 4. Jänner 2027,
    Verständigung bis 25. Jänner, Ergebnis bis 4. April 2027; eine Verständigung am 25. Jänner ist feststehend rechtzeitig und
    die Mitteilung am selben Tag auch. -/
example : verstaendigungsfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 25⟩ ∧ ergebnisfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 4, 4⟩ ∧
    verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = .ja ∧
    ergebnislage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ false .nein = .rechtzeitig := by
  have h : verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = .ja := by decide +kernel
  exact ⟨by decide +kernel, by decide +kernel, h, (verstaendigung_vor_ergebnisfrist _ _ false .nein h).1⟩

end AustrianLawLean.AStG.VerfahrenAllaussagen
