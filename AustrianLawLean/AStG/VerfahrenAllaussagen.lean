import AustrianLawLean.AStG.Verfahren
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# AStG: Fristen für alle Eingaben (Löschzeitraum, Einreichfrist, Verständigung, Ergebnis)

`AStG.Verfahren` rechnet die Fristen des Alternative-Streitbeilegung-Gesetzes (AStG, Gesetzesnummer 20009242) an einzelnen Daten
durch. Dieses Modul sagt zu denselben Definitionen, was für **jedes** gültige Datum ab 2000 gilt: in wie viele Tage die
Löschfrist des § 8 Abs 2 und die Einreichfrist des § 6 Abs 6 Z 4 fallen, dass eine spätere Eingabe die Lage nie verbessert, und
wo die Grenzen scharf sind. Es ändert keine Definition und keinen Satz des Moduls `AStG.Verfahren`; der Wortlaut steht dort im Kopf
(Fassung vom 13. Dezember 2026, `NOR40173787` für § 6, `NOR40202322` für § 8, `NOR40173795` für § 14).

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
`Datum.plusMonate`, keine Verschiebung über freie Tage; Lesarten siehe Kopf von `AStG.Verfahren`) und für gültige Daten ab 2000.

* **Der Löschzeitraum beginnt 1096 oder 1097 Tage nach der Mitteilung und ist 89 bis 92 Tage lang**
  (`loeschzeitraum_beginn_tage`, `loeschzeitraum_laenge`). Drei Jahre sind 1095 oder 1096 Tage (`jahre_laenge`), drei Monate 89
  bis 92 Tage (`monate_laenge`). Die Beispiele `loeschzeitraum_schranken_erreicht` erreichen jede dieser Schranken.
* **Sicher in der Lage ist ein Tag nur außerhalb eines schmalen Bandes** (`loeschlage_sicher`): Bis 1095 Tage nach der Mitteilung ist
  die Löschung nie fällig, von 1097 bis 1184 Tagen danach nie anders als „im Zeitraum“, nach mehr als 1188 Tagen nie anders als überfällig.
  Dazwischen (1096 und 1185 bis 1188 Tage) hängt die Lage vom Datum der Mitteilung ab (`loeschlage_band_beispiele`; die Schranke 1184 wird im Beispiel mit Beginn 2098 erreicht; ob sie außerhalb der Jahrhundertjahre-Lücke von 2100 höher liegt, ist nicht bewiesen).
* **Die Lage der Löschung geht nie zurück** (`loeschlage_rang_mono`, `ueberfaellig_bleibt`): Was an einem Tag überfällig ist, bleibt
  es an jedem späteren Tag; der Zeitraum ist nie leer (`loeschzeitraum_nie_leer`).
* **Einreichfrist in Tagen** (`nicht_ablehnbar_binnen_365_tagen`, `ablehnbar_nach_obergrenze`, `ablehnbar_zwoelf_monate_nach_366`):
  Eine Beschwerde, die höchstens 365 Tage nach dem Vorbringen eingeht, wird nie wegen der Einreichfrist abgelehnt, gleich welche
  Frist die Verfahrensregeln setzen. Bei zwölf Monaten ist sie nach mehr als 366 Tagen immer ablehnbar; der 366. Tag ist es je nach Datum, beide Fälle kommen vor
  (`einreichfrist_schranken_erreicht`). Ein späterer Eingang macht die Ablehnbarkeit nie rückgängig
  (`ablehnbar_spaeter_bleibt`); ein späteres Vorbringen verschiebt sie nie nach vorn (`ablehnbar_spaeteres_vorbringen`).
* **Verständigung und Ergebnis** (`verstaendigung_rechtzeitig_gdw`, `verstaendigung_frueher_bleibt`, `ergebnislage_eingang_mono`,
  `ergebnislage_mitteilung_mono`): Je früher mitgeteilt wird, desto weniger kann verspätet sein; ein späterer Eingang der Beschwerde schiebt
  das Ende der 90 Tage nie nach vorn. Beginnen die drei Wochen des § 6 Abs 7 und die 90 Tage des § 14 am selben Tag (**Annahme**: das
  Gesetz knüpft die eine an die „vollständigen Unterlagen“, die andere an die „vollständige Beschwerde“), ist eine rechtzeitige Verständigung
  über die Ablehnung auch innerhalb der 90 Tage (`verstaendigung_vor_ergebnisfrist`).

## Rechtsprechung

Keine: zu §§ 6, 8 und 14 AStG gibt es nach `AStG.Verfahren` keine Entscheidung; die Sätze hier sind Rechnung, keine Rechtsprechungssätze.

## Nicht modelliert

* Was `AStG.Verfahren` auslässt (Verschiebung über freie Tage, Zugangsbeschränkung nach § 6 Abs 6 letzter Satz, Verlängerung nach § 14 Abs 2
  ohne Grenze).
* Daten vor 2000 und ungültige Daten: die Sätze setzen gültige Daten ab 2000 voraus, wo die Rechnung der Tage gilt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AStG.VerfahrenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AStG.Verfahren

/-! ## § 8 Abs 2: Löschzeitraum in Tagen -/

/-- Hilfssatz: Der Ablauf der drei Jahre ist ein gültiges Datum ab 2000 und liegt 1095 bis 1096 Tage nach der Mitteilung
    (`Datum.jahre_laenge` mit `k = 3`). -/
theorem plusJahre_drei (m : Datum) (hd : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) :
    (Datum.plusJahre m 3).gueltig = true ∧ 2000 ≤ (Datum.plusJahre m 3).jahr ∧
    Datum.toTag m + 1095 ≤ Datum.toTag (Datum.plusJahre m 3) ∧
    Datum.toTag (Datum.plusJahre m 3) ≤ Datum.toTag m + 1096 := by
  have h := Datum.jahre_laenge m 3 hd h2000 (by decide)
  have e1 : Datum.jahreUntergrenze 3 = 1095 := by decide
  have e2 : Datum.jahreObergrenze 3 = 1096 := by decide
  rw [e1, e2] at h
  refine ⟨(Datum.plusMonate_klemmt m (12 * 3) hd).1, ?_, h.1, h.2⟩
  simp only [Datum.plusJahre, Datum.plusMonate]
  omega

/-- **Satz (Beginn des Löschzeitraums; § 8 Abs 2 Satz 2, Rechnung des Modells):** Für jede gültige Mitteilung ab 2000 beginnt der
    Zeitraum von drei Monaten 1096 oder 1097 Tage nach dem Tag der Mitteilung (der Tag nach dem Ablauf von 1095 oder 1096 Tagen). -/
theorem loeschzeitraum_beginn_tage (m : Datum) (hd : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) :
    Datum.toTag m + 1096 ≤ Datum.toTag (loeschzeitraumBeginn m) ∧
    Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag m + 1097 := by
  obtain ⟨hg, hj, hu, ho⟩ := plusJahre_drei m hd h2000
  have := Datum.toTag_folgetag _ hg hj
  unfold loeschzeitraumBeginn
  omega

/-- **Satz (Länge des Löschzeitraums; § 8 Abs 2 Satz 2):** Der Zeitraum von drei Monaten reicht vom Beginn bis zu einem Ende, das 88 bis
    91 Tage nach dem Beginn liegt, er umfasst also (beide Enden mitgezählt) 89 bis 92 Tage. Beide Schranken werden erreicht
    (`loeschzeitraum_schranken_erreicht`). -/
theorem loeschzeitraum_laenge (m : Datum) (hd : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) :
    Datum.toTag (loeschzeitraumBeginn m) + 88 ≤ Datum.toTag (loeschzeitraumEnde m) ∧
    Datum.toTag (loeschzeitraumEnde m) ≤ Datum.toTag (loeschzeitraumBeginn m) + 91 := by
  obtain ⟨hg, hj, hu, ho⟩ := plusJahre_drei m hd h2000
  have h3 := Datum.monate_laenge (Datum.plusJahre m 3) 3 hg hj
  have e1 : Datum.monateUntergrenze 3 = 89 := by decide
  have e2 : Datum.monateObergrenze 3 = 92 := by decide
  rw [e1, e2] at h3
  have := Datum.toTag_folgetag _ hg hj
  unfold loeschzeitraumBeginn loeschzeitraumEnde
  omega

/-- **Satz (der Zeitraum ist nie leer):** Der Beginn liegt nicht nach dem Ende; am ersten Tag des Zeitraums ist die Löschung also
    „im Zeitraum“ (nicht überfällig). -/
theorem loeschzeitraum_nie_leer (m : Datum) (hd : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) :
    Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag (loeschzeitraumEnde m) ∧
    loeschlage m (loeschzeitraumBeginn m) = .imZeitraum := by
  have h := loeschzeitraum_laenge m hd h2000
  have hle : Datum.toTag (loeschzeitraumBeginn m) ≤ Datum.toTag (loeschzeitraumEnde m) := by omega
  refine ⟨hle, ?_⟩
  unfold loeschlage
  simp [hle]

/-- **Satz (Lage genau dann; ausgewiesen: Entfaltung der Definition):** Die drei Lagen sind durch die Tageszahl von `heute`
    gegenüber Beginn und Ende bestimmt, sofern der Beginn nicht nach dem Ende liegt (das gilt für jede gültige Mitteilung ab 2000,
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

/-- **Satz (sichere Bereiche der Lage, § 8 Abs 2 Satz 2):** Für jede gültige Mitteilung ab 2000 und jeden Tag `h`, gezählt in Tagen
    nach dem Tag der Mitteilung: Bis 1095 Tage danach ist die Löschung noch nicht fällig; von 1097 bis 1184 Tagen danach ist sie im
    Zeitraum; nach mehr als 1188 Tagen ist sie überfällig. Dazwischen hängt die Lage vom Datum der Mitteilung ab
    (`loeschlage_band_beispiele`). -/
theorem loeschlage_sicher (m h : Datum) (hd : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) :
    (Datum.toTag h ≤ Datum.toTag m + 1095 → loeschlage m h = .nochNichtFaellig) ∧
    (Datum.toTag m + 1097 ≤ Datum.toTag h → Datum.toTag h ≤ Datum.toTag m + 1184 → loeschlage m h = .imZeitraum) ∧
    (Datum.toTag m + 1188 < Datum.toTag h → loeschlage m h = .ueberfaellig) := by
  obtain ⟨hg, hj, hu, ho⟩ := plusJahre_drei m hd h2000
  have hb := loeschzeitraum_beginn_tage m hd h2000
  have hl := loeschzeitraum_laenge m hd h2000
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

/-- **Satz (die Lage geht nie zurück):** Liegt `h` nicht nach `h'`, so ist die Lage an `h'` nicht „früher“ als an `h`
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
    zwölf Monaten trägt die Ablehnung ohnehin nicht, Lesart in `AStG.Verfahren`). Für ein gültiges Vorbringen ab 2000. -/
theorem nicht_ablehnbar_binnen_365_tagen (v e : Datum) (m : Nat) (hd : v.gueltig = true) (h2000 : 2000 ≤ v.jahr)
    (h : Datum.toTag e ≤ Datum.toTag v + 365) : ablehnbarWegenFrist v e m = false := by
  by_cases hm : 12 ≤ m
  · have hl := (Datum.monate_laenge v m hd h2000).1
    have hu : 365 ≤ Datum.monateUntergrenze m := by
      unfold Datum.monateUntergrenze
      have : 1 ≤ m / 12 := by omega
      omega
    cases hab : ablehnbarWegenFrist v e m
    · rfl
    · have := (ablehnbar_gdw v e m).1 hab
      omega
  · exact unzulaessige_frist_nie_ablehnbar v e m (by omega)

/-- **Satz (nach der scharfen Obergrenze immer ablehnbar; Folgerung aus `Datum.monate_obergrenze_scharf`):** Bei einer zulässigen Frist von `m` Monaten ist die Beschwerde immer
    ablehnbar, wenn sie mehr als `Datum.monateObergrenzeScharf m` Tage nach dem Vorbringen eingeht (Daten ab 2000). -/
theorem ablehnbar_nach_obergrenze (v e : Datum) (m : Nat) (hd : v.gueltig = true) (h2000 : 2000 ≤ v.jahr)
    (hm : 12 ≤ m) (h : Datum.toTag v + Datum.monateObergrenzeScharf m < Datum.toTag e) :
    ablehnbarWegenFrist v e m = true := by
  have := Datum.monate_obergrenze_scharf v m hd h2000
  exact (ablehnbar_gdw v e m).2 ⟨hm, by omega⟩

/-- **Satz (zwölf Monate: nach 367 Tagen immer ablehnbar, bis 365 Tage nie):** Bei einer Einreichfrist von zwölf Monaten liegt die
    Grenze zwischen dem 365. und dem 367. Tag nach dem Vorbringen: der 366. Tag hängt davon ab, ob die Frist einen
    29. Februar enthält (`einreichfrist_schranken_erreicht`). -/
theorem ablehnbar_zwoelf_monate_nach_366 (v e : Datum) (hd : v.gueltig = true) (h2000 : 2000 ≤ v.jahr) :
    (Datum.toTag e ≤ Datum.toTag v + 365 → ablehnbarWegenFrist v e 12 = false) ∧
    (Datum.toTag v + 366 < Datum.toTag e → ablehnbarWegenFrist v e 12 = true) := by
  refine ⟨nicht_ablehnbar_binnen_365_tagen v e 12 hd h2000, fun h => ?_⟩
  have e12 : Datum.monateObergrenzeScharf 12 = 366 := by decide
  exact ablehnbar_nach_obergrenze v e 12 hd h2000 (by omega) (by omega)

/-- **Satz (späterer Eingang macht nie nicht ablehnbar):** Ist die Beschwerde bei Eingang am Tag `e` ablehnbar, dann auch bei jedem
    späteren Eingang (ausgewiesen: folgt aus der Definition). -/
theorem ablehnbar_spaeter_bleibt (v e e' : Datum) (m : Nat) (hle : Datum.toTag e ≤ Datum.toTag e')
    (h : ablehnbarWegenFrist v e m = true) : ablehnbarWegenFrist v e' m = true := by
  have := (ablehnbar_gdw v e m).1 h
  exact (ablehnbar_gdw v e' m).2 ⟨this.1, by omega⟩

/-- **Satz (ein späteres Vorbringen verschiebt die Ablehnbarkeit nie nach vorn):** Ist die Beschwerde bei Vorbringen am Tag `v'` ablehnbar
    und liegt `v` nicht nach `v'`, dann ist sie bei Vorbringen am Tag `v` auch ablehnbar (aus `Datum.plusMonate_mono`). -/
theorem ablehnbar_spaeteres_vorbringen (v v' e : Datum) (m : Nat) (hv : v.gueltig = true) (hv' : v'.gueltig = true)
    (h2000 : 2000 ≤ v.jahr) (hle : Datum.le v v' = true) (h : ablehnbarWegenFrist v' e m = true) :
    ablehnbarWegenFrist v e m = true := by
  have hm := Datum.plusMonate_mono v v' m hv hv' h2000 hle
  have := (ablehnbar_gdw v' e m).1 h
  exact (ablehnbar_gdw v e m).2 ⟨this.1, by omega⟩

/-! ## § 6 Abs 7 und § 14: Verständigung und Ergebnis -/

/-- **Satz (Verständigung genau bis zum 21. Tag; ausgewiesen: Entfaltung der Definition):** Rechtzeitig genau dann, wenn
    die Verständigung spätestens 21 Tage nach dem Eingang der vollständigen Unterlagen erfolgt. -/
theorem verstaendigung_rechtzeitig_gdw (u v : Datum) :
    verstaendigungRechtzeitig u v = true ↔ Datum.toTag v ≤ Datum.toTag u + 21 := by
  simp [verstaendigungRechtzeitig, verstaendigungsfristEnde, Datum.toTag_plusTage]

/-- **Satz (früher verständigen schadet nie; ausgewiesen: folgt aus der Definition):** Ist die Verständigung am Tag `v'` rechtzeitig und liegt `v` nicht nach `v'`, ist auch
    die Verständigung am Tag `v` rechtzeitig. -/
theorem verstaendigung_frueher_bleibt (u v v' : Datum) (hle : Datum.toTag v ≤ Datum.toTag v')
    (h : verstaendigungRechtzeitig u v' = true) : verstaendigungRechtzeitig u v = true := by
  have := (verstaendigung_rechtzeitig_gdw u v').1 h
  exact (verstaendigung_rechtzeitig_gdw u v).2 (by omega)

/-- **Satz (Ergebnis: früher mitteilen schadet nie; ausgewiesen: folgt aus der Definition):** Ist die Mitteilung am Tag `m'` rechtzeitig und liegt `m` nicht nach `m'`, ist
    auch die Mitteilung am Tag `m` rechtzeitig, für jede Verlängerung und jede Wertung. -/
theorem ergebnislage_mitteilung_mono (eingang m m' : Datum) (v : Bool) (w : Wertung)
    (hle : Datum.toTag m ≤ Datum.toTag m') (h : ergebnislage eingang m' v w = .rechtzeitig) :
    ergebnislage eingang m v w = .rechtzeitig := by
  have := (mitteilung_rechtzeitig_gdw eingang m' v w).1 h
  exact (mitteilung_rechtzeitig_gdw eingang m v w).2 (by omega)

/-- **Satz (Ergebnis: ein späterer Eingang schiebt das Fristende nie nach vorn; ausgewiesen: folgt aus der Definition):** Ist die Mitteilung bei Eingang der Beschwerde am Tag `e`
    rechtzeitig und liegt `e` nicht nach `e'`, ist sie bei Eingang am Tag `e'` auch rechtzeitig. -/
theorem ergebnislage_eingang_mono (e e' m : Datum) (v : Bool) (w : Wertung)
    (hle : Datum.toTag e ≤ Datum.toTag e') (h : ergebnislage e m v w = .rechtzeitig) :
    ergebnislage e' m v w = .rechtzeitig := by
  have := (mitteilung_rechtzeitig_gdw e m v w).1 h
  exact (mitteilung_rechtzeitig_gdw e' m v w).2 (by omega)

/-- **Satz (Anwendung auf beide Fristen bei gleichem Beginn; Annahme: Eingang der vollständigen Unterlagen und Eingang der vollständigen
    Beschwerde fallen auf denselben Tag):** Wer rechtzeitig nach § 6 Abs 7 verständigt, teilt auch rechtzeitig nach § 14 Abs 1 mit,
    mit jeder Verlängerung und jeder Wertung; der Abstand der beiden Fristenden beträgt 69 Tage. -/
theorem verstaendigung_vor_ergebnisfrist (eingang tag : Datum) (v : Bool) (w : Wertung)
    (h : verstaendigungRechtzeitig eingang tag = true) :
    ergebnislage eingang tag v w = .rechtzeitig ∧
    Datum.toTag (ergebnisfristEnde eingang) = Datum.toTag (verstaendigungsfristEnde eingang) + 69 := by
  refine ⟨(mitteilung_rechtzeitig_gdw eingang tag v w).2 ?_, ?_⟩
  · have := (verstaendigung_rechtzeitig_gdw eingang tag).1 h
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

/-- Der allgemeine Satz `loeschlage_sicher` an Daten: Mitteilung am 15. März 2027; 1095 Tage danach (14. März 2030) ist die Löschung
    nicht fällig, 1097 Tage danach (16. März 2030) im Zeitraum, 1189 Tage danach (16. Juni 2030, einen Tag nach dem Ende am 15. Juni 2030) überfällig. -/
example : loeschlage ⟨2027, 3, 15⟩ ⟨2030, 3, 14⟩ = .nochNichtFaellig ∧
    loeschlage ⟨2027, 3, 15⟩ ⟨2030, 3, 16⟩ = .imZeitraum ∧ loeschlage ⟨2027, 3, 15⟩ ⟨2030, 6, 16⟩ = .ueberfaellig := by
  have hd : (⟨2027, 3, 15⟩ : Datum).gueltig = true := by decide
  have h := loeschlage_sicher ⟨2027, 3, 15⟩ ⟨2030, 3, 14⟩ hd (by decide)
  have h' := loeschlage_sicher ⟨2027, 3, 15⟩ ⟨2030, 3, 16⟩ hd (by decide)
  have h'' := loeschlage_sicher ⟨2027, 3, 15⟩ ⟨2030, 6, 16⟩ hd (by decide)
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

/-- Die allgemeinen Sätze der Einreichfrist an Daten: Vorbringen am 20. Mai 2027, Eingang 365 Tage später (19. Mai 2028): nie ablehnbar,
    bei jeder Frist; Eingang am 22. Mai 2028 (368 Tage danach) bei zwölf Monaten sicher ablehnbar. -/
example : (∀ m, ablehnbarWegenFrist ⟨2027, 5, 20⟩ ⟨2028, 5, 19⟩ m = false) ∧
    ablehnbarWegenFrist ⟨2027, 5, 20⟩ ⟨2028, 5, 22⟩ 12 = true := by
  have hd : (⟨2027, 5, 20⟩ : Datum).gueltig = true := by decide
  refine ⟨fun m => nicht_ablehnbar_binnen_365_tagen _ _ m hd (by decide) (by decide +kernel), ?_⟩
  exact (ablehnbar_zwoelf_monate_nach_366 _ _ hd (by decide)).2 (by decide +kernel)

/-- Die Fristenden der Verständigung und des Ergebnisses liegen bei gleichem Beginn 69 Tage auseinander: Beginn am 4. Jänner 2027,
    Verständigung bis 25. Jänner, Ergebnis bis 4. April 2027; eine Verständigung am 25. Jänner ist rechtzeitig und
    die Mitteilung am selben Tag auch. -/
example : verstaendigungsfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 25⟩ ∧ ergebnisfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 4, 4⟩ ∧
    ergebnislage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ false .nein = .rechtzeitig := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  exact (verstaendigung_vor_ergebnisfrist _ _ false .nein (by decide +kernel)).1

end AustrianLawLean.AStG.VerfahrenAllaussagen
