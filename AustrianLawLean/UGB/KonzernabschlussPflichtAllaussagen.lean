import AustrianLawLean.UGB.KonzernabschlussPflicht

/-!
# Allaussagen zu §§ 244 bis 246 UGB: Stimmrechtsmehrheit, Minderheitsschwellen, Größenmerkmale

Fassung: dieselben Normen und Fassungen wie `UGB.KonzernabschlussPflicht` (RIS, geltende Fassung vom 16. Dezember 2026, UGB, Gesetzesnummer `10001702`: § 244 `NOR40275564`, § 245 `NOR40275565`, § 246 `NOR40167681`). Dieses Modul liest keinen neuen Normtext und ändert keine Definition des Ausgangsmoduls; es beweist, was dort an einzelnen Werten (`decide`) geprüft ist, für alle Eingaben.

Die Sätze beziehen sich auf das Modell des Ausgangsmoduls (Annahmen dort); „jede“ und „nie“ gelten im Modell, nicht für das ganze UGB.

## Was dazukommt

* **§ 244 Abs 2 Z 1 mit Abs 4 und 5:** genau die Hälfte der Stimmrechte ist keine Mehrheit (für jede Stimmenzahl); mehr eigene oder zugerechnete Stimmen und weniger abzuziehende erhalten die Mehrheit; zwei Mutterunternehmen mit nur eigenen Stimmrechten haben nie beide die Mehrheit.
* **§ 245 Abs 1 Z 1 lit c und Z 2:** Die Minderheitsschwelle der Drittland-Variante ist nie strenger als die der EU-Variante; ab 14 Millionen Euro Nennkapital entscheidet bei beiden allein der Eurobetrag (1 400 000 bzw. 700 000 Euro), darunter der Prozentsatz.
* **§ 245 Abs 2:** die fünf Voraussetzungen zusammen: `ja` genau bei fünf `ja`, `nein` sobald eine `nein` ist, auch wenn andere offen sind (Feststehend schlägt offen).
* **§ 246 Abs 1:** zwei von drei Merkmalen sind genau dann erfüllt, wenn mindestens zwei Merkmale einzeln eingehalten sind; die Schwellen ab 2024 sind für jede Kennzahl höher als die bis 2023, die der Nettomethode für jede Kennzahl niedriger als die der Bruttomethode; kleinere Kennzahlen und höhere Schwellen erhalten die Befreiung.
* **§ 246 Abs 2 (Lesart nach RS0125598, wie im Ausgangsmodul):** Der Stand der Befreiung wechselt nur nach zwei übereinstimmenden Stichtagen; ein einzelner abweichender Stichtag ändert nichts; nach zwei gleichen Stichtagen ist der Stand unabhängig vom bisherigen.

Quelle der Rechtssätze: siehe `UGB.KonzernabschlussPflicht` (RS0125598, OGH 6Ob134/09p, ECLI:AT:OGH0002:2009:RS0125598). Dieses Modul zitiert keinen Wortlaut neu.

## Rechtsprechung

Keine neue; die des Ausgangsmoduls (`UGB.KonzernabschlussPflicht`, Abschnitt `## Rechtsprechung`). `wirksamBefreit_wechsel_nur_nach_zwei_gleichen` setzt die dort als Lesart geführte Auslegung von RS0125598 voraus; es ist ein Satz über das Modell, kein Rechtsprechungssatz.

## Befunde

* **Genau die Hälfte der Stimmrechte ist keine Mehrheit (`mehrheit_haelfte_nie`), und zwei Mutterunternehmen mit nur eigenen Stimmrechten haben nie beide die Mehrheit (`mehrheit_nicht_beide`).** Im Modell gilt das für jede Stimmenzahl.
* **Ab 14 Millionen Euro Nennkapital zählt bei der qualifizierten Minderheit nur der Eurobetrag (`minderheit_eu_ab_14_millionen`, `minderheit_drittland_ab_14_millionen`).** Darunter entscheidet der Prozentsatz, sofern er nicht den Eurobetrag unterschreitet (`minderheit_eu_prozent`).
* **Die Drittland-Schwelle ist nie strenger als die EU-Schwelle (`minderheit_eu_dann_drittland`)**, die Umkehrung gilt nicht (`minderheit_drittland_nicht_eu`).
* **Die Schwellen ab 2024 sind je Kennzahl höher als bis 2023 (`schwellen_2024_hoeher_brutto`, `schwellen_2024_hoeher_netto`)**, die der Nettomethode je Kennzahl niedriger als die der Bruttomethode (`netto_unter_brutto_bis2023`, `netto_unter_brutto_ab2024`): Wer nach der Nettomethode die Merkmale einhält, hält sie nach der Bruttomethode mit denselben Zahlen ein (`netto_zutreffend_dann_brutto`).
* **Ein einzelner abweichender Stichtag ändert den Stand der Befreiung nie (`wirksamBefreit_abweichend_bleibt`)**; ein Wechsel setzt zwei übereinstimmende Stichtage voraus (`wirksamBefreit_wechsel_nur_nach_zwei_gleichen`).

**Annahmen:** wie im Ausgangsmodul; insbesondere die Schwellen als Eingabe, die Lesart zu § 246 Abs 2 und die Behandlung der Stichtage als dieselbe Folge.

## Nicht modelliert

Alles, was das Ausgangsmodul nicht modelliert; dieses Modul fügt keine Stelle hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 244 bis 246 UGB (Allaussagen) | `mehrheit_haelfte_nie`, `mehrheit_nicht_beide`, `minderheit_eu_dann_drittland`, `netto_zutreffend_dann_brutto`, `wirksamBefreit_wechsel_nur_nach_zwei_gleichen`

namespace AustrianLawLean.UGB.KonzernabschlussPflicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 244 Abs 2 Z 1: Mehrheit der Stimmrechte -/

/-- **Satz (genau die Hälfte ist keine Mehrheit, für jede Stimmenzahl):** Hält das Mutterunternehmen eigene Stimmrechte in Höhe der Hälfte aller Stimmrechte (ohne Zurechnung und Abzüge), liegt keine Mehrheit vor. -/
theorem mehrheit_haelfte_nie (n : Nat) : (Stimmrechte.mk n 0 0 0 (2 * n) 0).mehrheit = false := by
  unfold Stimmrechte.mehrheit; simp

/-- **Satz (Mehrheit genau bei mehr als der Hälfte der bereinigten Gesamtzahl):** Ganzzahlform von Abs 2 Z 1 mit Abs 4 und 5 Satz 1 (ausgewiesen: folgt aus der Definition; er dient den folgenden Sätzen). -/
theorem mehrheit_gdw (s : Stimmrechte) :
    s.mehrheit = true ↔ ((s.gesamt : Int) - s.ausEigenenAnteilen) < 2 * ((s.eigene : Int) + s.zugerechnet - s.fuerRechnungAnderer - s.alsSicherheit) := by
  unfold Stimmrechte.mehrheit; simp

/-- **Satz (mehr eigene Stimmen erhalten die Mehrheit):** Steigen die dem Mutterunternehmen unmittelbar zustehenden Stimmrechte, bleibt eine bestehende Mehrheit bestehen. -/
theorem mehrheit_mono_eigene (s : Stimmrechte) (k : Nat) (h : s.mehrheit = true) :
    ({ s with eigene := s.eigene + k } : Stimmrechte).mehrheit = true := by
  rw [mehrheit_gdw] at h ⊢; simp only; omega

/-- **Satz (mehr abzuziehende Stimmrechte nehmen die Mehrheit nur):** Steigen die nach Abs 4 Z 1 abzuziehenden Rechte, kann eine Mehrheit nur verloren, nie gewonnen werden: Besteht sie danach, bestand sie auch vorher. -/
theorem mehrheit_mono_abzug (s : Stimmrechte) (k : Nat)
    (h : ({ s with fuerRechnungAnderer := s.fuerRechnungAnderer + k } : Stimmrechte).mehrheit = true) : s.mehrheit = true := by
  rw [mehrheit_gdw] at h ⊢; simp only at h; omega

/-- **Satz (mehr eigene Anteile des Tochterunternehmens erhalten die Mehrheit):** Steigen die nach Abs 5 Satz 1 von der Gesamtzahl abzuziehenden Stimmrechte, bleibt eine Mehrheit bestehen. -/
theorem mehrheit_mono_eigeneAnteile (s : Stimmrechte) (k : Nat) (h : s.mehrheit = true) :
    ({ s with ausEigenenAnteilen := s.ausEigenenAnteilen + k } : Stimmrechte).mehrheit = true := by
  rw [mehrheit_gdw] at h ⊢; simp only; omega

/-- **Satz (zwei Mutterunternehmen mit eigenen Stimmrechten haben nie beide die Mehrheit):** Haben zwei Unternehmen nur eigene, einander nicht überschneidende Stimmrechte (Summe höchstens die bereinigte Gesamtzahl), hat höchstens eines die Mehrheit. -/
theorem mehrheit_nicht_beide (a b g e : Nat) (h : a + b + e ≤ g) :
    ¬ ((Stimmrechte.mk a 0 0 0 g e).mehrheit = true ∧ (Stimmrechte.mk b 0 0 0 g e).mehrheit = true) := by
  intro ⟨h1, h2⟩
  rw [mehrheit_gdw] at h1 h2; simp only at h1 h2; omega

/-- **Beispiel zu `mehrheit_haelfte_nie` und `mehrheit_nicht_beide`:** 50 von 100 Stimmrechten sind keine Mehrheit, 51 sind eine; zwei Gesellschafter mit 51 und 49 Stimmen: nur der erste. -/
example : (Stimmrechte.mk 50 0 0 0 100 0).mehrheit = false ∧ (Stimmrechte.mk 51 0 0 0 100 0).mehrheit = true ∧
    (Stimmrechte.mk 49 0 0 0 100 0).mehrheit = false := by decide

/-! ## § 245 Abs 1 Z 1 lit c und Z 2: qualifizierte Minderheit -/

/-- **Satz (Drittland-Schwelle nie strenger als EU-Schwelle):** Genügt ein Anteil für die EU-Variante (10 vom Hundert oder 1 400 000 Euro), genügt er für die Drittland-Variante (5 vom Hundert oder 700 000 Euro). -/
theorem minderheit_eu_dann_drittland (a n : Nat) (h : qualifizierteMinderheit .euOderEwr a n = true) :
    qualifizierteMinderheit .drittland a n = true := by
  unfold qualifizierteMinderheit at *; simp at *; omega

/-- **Gegenbeispiel (die Umkehrung gilt nicht):** Ein Anteil von 5 vom Hundert genügt im Drittland, aber nicht bei Sitz in EU oder EWR. -/
theorem minderheit_drittland_nicht_eu :
    qualifizierteMinderheit .drittland 5 100 = true ∧ qualifizierteMinderheit .euOderEwr 5 100 = false := by decide

/-- **Satz (Mehr Anteil, gleiche Wirkung):** Die Schwellen sind für jeden Sitz monoton im Anteil. -/
theorem minderheit_mono (sitz : Sitz) (a b n : Nat) (hab : a ≤ b) (h : qualifizierteMinderheit sitz a n = true) :
    qualifizierteMinderheit sitz b n = true := by
  cases sitz <;> (unfold qualifizierteMinderheit at *; simp at *; omega)

/-- **Satz (ab 14 Millionen Euro Nennkapital zählt bei Sitz in EU oder EWR nur der Eurobetrag):** Bei einem Nennkapital ab 14 Millionen Euro (1 400 000 000 Cent) genügt der Anteil genau dann, wenn er 1 400 000 Euro erreicht (der Prozentsatz ist dann nie günstiger). -/
theorem minderheit_eu_ab_14_millionen (a n : Nat) (hn : 1400000000 ≤ n) :
    qualifizierteMinderheit .euOderEwr a n = true ↔ 140000000 ≤ a := by
  unfold qualifizierteMinderheit; simp; omega

/-- **Satz (ab 14 Millionen Euro Nennkapital zählt bei Sitz im Drittland nur der Eurobetrag):** Ebenso: Der Anteil genügt genau dann, wenn er 700 000 Euro erreicht. -/
theorem minderheit_drittland_ab_14_millionen (a n : Nat) (hn : 1400000000 ≤ n) :
    qualifizierteMinderheit .drittland a n = true ↔ 70000000 ≤ a := by
  unfold qualifizierteMinderheit; simp; omega

/-- **Satz (unter 14 Millionen Euro Nennkapital entscheidet der Prozentsatz, solange er unter dem Eurobetrag liegt):** Bei Sitz in EU oder EWR und einem Nennkapital unter 14 Millionen Euro genügt der Anteil genau dann, wenn er 10 vom Hundert des Nennkapitals erreicht (der Eurobetrag ist dann höher). -/
theorem minderheit_eu_prozent (a n : Nat) (hn : n < 1400000000) :
    qualifizierteMinderheit .euOderEwr a n = true ↔ n ≤ 10 * a := by
  unfold qualifizierteMinderheit; simp; omega

/-- **Beispiel zu den Minderheitssätzen:** Bei 20 Millionen Euro Nennkapital genügen im EU-Fall 1 400 000 Euro, einen Cent weniger nicht; bei 10 Millionen Euro entscheiden 10 vom Hundert (1 000 000 Euro). -/
example : qualifizierteMinderheit .euOderEwr 140000000 2000000000 = true ∧ qualifizierteMinderheit .euOderEwr 139999999 2000000000 = false ∧
    qualifizierteMinderheit .euOderEwr 100000000 1000000000 = true ∧ qualifizierteMinderheit .euOderEwr 99999999 1000000000 = false := by decide

/-! ## § 245 Abs 2: fünf Voraussetzungen -/

/-- **Satz (Abs 2: `ja` nur bei fünf `ja`):** Die fünf Voraussetzungen zusammen sind genau dann `ja`, wenn jede `ja` ist. -/
theorem voraussetzungenAbs2_ja_gdw (a b c d e : Wertung) :
    voraussetzungenAbs2 a b c d e = .ja ↔ (a = .ja ∧ b = .ja ∧ c = .ja ∧ d = .ja ∧ e = .ja) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- **Satz (Abs 2: ein feststehendes `nein` schlägt offene Wertungen):** Ist eine der fünf Voraussetzungen `nein`, ist das Ergebnis `nein`, gleich was die anderen sind, auch `offen`. -/
theorem voraussetzungenAbs2_nein_wenn_eine_nein (a b c d e : Wertung) (h : a = .nein ∨ b = .nein ∨ c = .nein ∨ d = .nein ∨ e = .nein) :
    voraussetzungenAbs2 a b c d e = .nein := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all [voraussetzungenAbs2, Wertung.und]

/-- **Beispiel:** Vier `ja` und ein `offen` ergeben `offen`; tritt ein `nein` hinzu, `nein`. -/
example : voraussetzungenAbs2 .ja .ja .offen .ja .ja = .offen ∧ voraussetzungenAbs2 .ja .nein .offen .ja .ja = .nein := by decide

/-! ## § 246 Abs 1 und 4: Merkmale und Schwellen -/

/-- **Satz (zwei von drei, für alle Eingaben):** Die Merkmale „treffen zu“ genau dann, wenn mindestens zwei der drei einzeln eingehalten sind. -/
theorem merkmaleZutreffen_gdw (s : Schwellen) (b u a : Nat) :
    merkmaleZutreffen s b u a = true ↔
      ((b ≤ s.bilanzsumme ∧ u ≤ s.umsatz) ∨ (b ≤ s.bilanzsumme ∧ a ≤ s.arbeitnehmer) ∨ (u ≤ s.umsatz ∧ a ≤ s.arbeitnehmer)) := by
  unfold merkmaleZutreffen; simp only [decide_eq_true_eq]
  by_cases h1 : b ≤ s.bilanzsumme <;> by_cases h2 : u ≤ s.umsatz <;> by_cases h3 : a ≤ s.arbeitnehmer <;> simp [h1, h2, h3]

/-- **Satz (kleinere Kennzahlen erhalten die Merkmale):** Sinkt eine Kennzahl, bleibt „zutreffend“ erhalten. -/
theorem merkmaleZutreffen_mono_kennzahlen (s : Schwellen) (b u a b' u' a' : Nat) (hb : b' ≤ b) (hu : u' ≤ u) (ha : a' ≤ a)
    (h : merkmaleZutreffen s b u a = true) : merkmaleZutreffen s b' u' a' = true := by
  rw [merkmaleZutreffen_gdw] at h ⊢; omega

/-- **Satz (höhere Schwellen erhalten die Merkmale):** Steigt jede Schwelle, bleibt „zutreffend“ erhalten (Abs 4: Anpassung durch Verordnung). -/
theorem merkmaleZutreffen_mono_schwellen (s t : Schwellen) (hb : s.bilanzsumme ≤ t.bilanzsumme) (hu : s.umsatz ≤ t.umsatz)
    (ha : s.arbeitnehmer ≤ t.arbeitnehmer) (b u a : Nat) (h : merkmaleZutreffen s b u a = true) : merkmaleZutreffen t b u a = true := by
  rw [merkmaleZutreffen_gdw] at h ⊢; omega

/-- **Satz (Schwellen ab 2024 höher, Bruttomethode; ausgewiesen: Tabellenwerte):** Jede Schwelle ab 2024 ist so hoch wie die bis 2023 oder höher; wer die Merkmale bis 2023 einhält, hält sie mit denselben Zahlen ab 2024 ein. -/
theorem schwellen_2024_hoeher_brutto (b u a : Nat) (h : merkmaleZutreffen bruttoBis2023 b u a = true) :
    merkmaleZutreffen bruttoAb2024 b u a = true :=
  merkmaleZutreffen_mono_schwellen _ _ (by decide) (by decide) (by decide) b u a h

/-- **Satz (Schwellen ab 2024 höher, Nettomethode; ausgewiesen: Tabellenwerte).** -/
theorem schwellen_2024_hoeher_netto (b u a : Nat) (h : merkmaleZutreffen nettoBis2023 b u a = true) :
    merkmaleZutreffen nettoAb2024 b u a = true :=
  merkmaleZutreffen_mono_schwellen _ _ (by decide) (by decide) (by decide) b u a h

/-- **Satz (Nettoschwellen unter den Bruttoschwellen, bis 2023; ausgewiesen: Tabellenwerte).** -/
theorem netto_unter_brutto_bis2023 :
    nettoBis2023.bilanzsumme ≤ bruttoBis2023.bilanzsumme ∧ nettoBis2023.umsatz ≤ bruttoBis2023.umsatz ∧ nettoBis2023.arbeitnehmer ≤ bruttoBis2023.arbeitnehmer := by decide

/-- **Satz (Nettoschwellen unter den Bruttoschwellen, ab 2024; ausgewiesen: Tabellenwerte).** -/
theorem netto_unter_brutto_ab2024 :
    nettoAb2024.bilanzsumme ≤ bruttoAb2024.bilanzsumme ∧ nettoAb2024.umsatz ≤ bruttoAb2024.umsatz ∧ nettoAb2024.arbeitnehmer ≤ bruttoAb2024.arbeitnehmer := by decide

/-- **Satz (Netto zutreffend, dann Brutto zutreffend):** Mit denselben Zahlen: Treffen die Merkmale nach den Nettoschwellen zu, treffen sie nach den Bruttoschwellen desselben Zeitraums zu (bis 2023 und ab 2024). -/
theorem netto_zutreffend_dann_brutto (b u a : Nat) :
    (merkmaleZutreffen nettoBis2023 b u a = true → merkmaleZutreffen bruttoBis2023 b u a = true) ∧
    (merkmaleZutreffen nettoAb2024 b u a = true → merkmaleZutreffen bruttoAb2024 b u a = true) :=
  ⟨merkmaleZutreffen_mono_schwellen _ _ (by decide) (by decide) (by decide) b u a,
   merkmaleZutreffen_mono_schwellen _ _ (by decide) (by decide) (by decide) b u a⟩

/-- **Gegenbeispiel (die Umkehrung gilt nicht):** 22 Millionen Euro Bilanzsumme, 45 Millionen Euro Umsatz, 300 Arbeitnehmer: nach den Bruttoschwellen bis 2023 treffen zwei Merkmale zu, nach den Nettoschwellen nur eines. -/
theorem brutto_nicht_netto :
    merkmaleZutreffen bruttoBis2023 2200000000 4500000000 300 = true ∧ merkmaleZutreffen nettoBis2023 2200000000 4500000000 300 = false := by decide

/-- **Satz (Befreiung nach beiden Stichtagen, für alle Eingaben):** `befreitNachMerkmalen` ist genau dann wahr, wenn an beiden Stichtagen eine der beiden Methoden zutrifft; ein einzelner Stichtag genügt nie (Abs 1: Abschlussstichtag und vorhergehender). -/
theorem befreitNachMerkmalen_gdw (ba bv na nv : Bool) :
    befreitNachMerkmalen ba bv na nv = true ↔ ((ba = true ∧ bv = true) ∨ (na = true ∧ nv = true)) := by
  cases ba <;> cases bv <;> cases na <;> cases nv <;> decide

/-- **Satz (ein Stichtag allein genügt nie):** Trifft nur am aktuellen Stichtag zu (am vorhergehenden nach keiner Methode), besteht keine Befreiung. -/
theorem befreitNachMerkmalen_nur_aktuell_nie (ba na : Bool) : befreitNachMerkmalen ba false na false = false := by
  cases ba <;> cases na <;> decide

/-! ## § 246 Abs 2: Stufe der Befreiung (Lesart nach RS0125598, wie im Ausgangsmodul) -/

/-- **Satz (ein abweichender Stichtag ändert nichts):** Treffen die Merkmale am vorhergehenden und am aktuellen Stichtag verschieden zu, bleibt der bisherige Stand. -/
theorem wirksamBefreit_abweichend_bleibt (bisher zv zj : Bool) (h : zv ≠ zj) : wirksamBefreit bisher zv zj = bisher := by
  unfold wirksamBefreit; simp [h]

/-- **Satz (Wechsel nur nach zwei gleichen Stichtagen):** Ändert sich der Stand, stimmen beide Stichtage überein und der neue Stand ist deren gemeinsamer Wert. -/
theorem wirksamBefreit_wechsel_nur_nach_zwei_gleichen (bisher zv zj : Bool) (h : wirksamBefreit bisher zv zj ≠ bisher) :
    zv = zj ∧ wirksamBefreit bisher zv zj = zj := by
  unfold wirksamBefreit at *
  by_cases hz : zv = zj <;> simp_all

/-- **Satz (nach zwei gleichen Stichtagen unabhängig vom bisherigen Stand):** Stimmen beide Stichtage überein, ist der Stand deren Wert, gleich welcher Stand vorher galt. -/
theorem wirksamBefreit_gleich_unabhaengig (b1 b2 z : Bool) : wirksamBefreit b1 z z = wirksamBefreit b2 z z := by
  unfold wirksamBefreit; simp

/-- **Beispiel:** Bisher befreit; am vorhergehenden Stichtag trafen die Merkmale nicht zu, am aktuellen wieder: Stand bleibt „befreit“. Zwei Jahre nicht zutreffend: nicht mehr befreit. -/
example : wirksamBefreit true false true = true ∧ wirksamBefreit true false false = false ∧ wirksamBefreit false true true = true := by decide

end AustrianLawLean.UGB.KonzernabschlussPflicht
