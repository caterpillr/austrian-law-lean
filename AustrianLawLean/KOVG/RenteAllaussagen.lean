import AustrianLawLean.KOVG.Rente
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Grundrente und Erhöhung: Aussagen für alle Rohwerte und alle Geburtsdaten (§ 11 Abs 1 und 2 KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 14. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer `10008166`: § 11 (`NOR40094969`) und § 9 (`NOR40094968`), beide seit 1. 1. 2008 (von § 9 nur Abs 1 Mitumfassung und Abs 2 Erwerbsunfähigkeit; Wortlaut in `KOVG/Minderung.lean`). Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0. Das Modul ergänzt `KOVG/Rente.lean`, dessen Sätze einzelne Werte prüfen und eine Monotonie nur über
die Stufenliste zeigen.

Zitate:
* **§ 11 Abs 1 KOVG:** „Für die Beschädigten mit einer Minderung der Erwerbsfähigkeit von 20 v.H. bis 80 v.H. ist die
  Grundrente aus den folgenden Hundertsätzen des jeweiligen Betrages der Grundrente für erwerbsunfähige Schwerbeschädigte zu
  berechnen“
* **§ 11 Abs 2 KOVG:** „Die Grundrente nach Abs. 1 ist vom Ersten des Monates an, der im Falle von männlichen
  Schwerbeschädigten auf die Vollendung des 60., im Falle von weiblichen Schwerbeschädigten auf die Vollendung des 55.
  Lebensjahres folgt, um 16,93 € (Anm. 1) zu erhöhen.“

## Geltungsbeginn

§ 11 gilt in dieser Fassung seit 1. 1. 2008; seit 1. 2. 2017 erfolgen keine Erhöhungen mehr (§ 113j Abs 1 Z 4). Die Sätze dieses Moduls
über `voraussetzungenAbs2` betreffen nur die Voraussetzungen des § 11 Abs 2; ob die Erhöhung gebührt, steht in
`KOVG/Leistungsbetrag.lean`.

## Rechtsprechung

Keine eigene. Die Abfrage `KOVG §11` (VwGH) findet keine Entscheidung zu den Hundertsätzen oder zur Erhöhung nach Abs 2
(siehe `KOVG/Rente.lean`, Abschnitt Rechtsprechung). Die Sätze sind Folgerungen aus dem Modell, keine Rechtsprechungssätze.

## Befunde

* **Hundertsatz im Modell nur für Rohwerte in Fünferschritten (`grundrente_genau`; ausgewiesen: `decide` über die Tabelle von `grundrentenProzent`):** Für jeden Rohwert bis 100 vH gibt es eine
  Grundrente (im Modell) genau dann, wenn er mindestens 20 beträgt und durch fünf teilbar ist. Das ist die Lesart des
  Wortlauts von § 9 Abs 1 aus `KOVG/Minderung.lean` (Mitumfassung nur der Wert fünf unter der Stufe). `none` hat drei
  Bedeutungen: unter 20 vH steht fest, dass es keine Grundrente gibt (§ 7 Abs 1, § 9 Abs 1 Satz 3); über 100 vH ist es
  keine Minderung (Eingabefehler); bei Zwischenwerten wie 22 ist es nicht geregelt (Lesart, `rente_ohne_grundrentenstufe`).
* **Monotonie für alle Rohwerte (`satz_mono`):** Von zwei Rohwerten in Fünferschritten zwischen 20 und 100 vH hat der höhere
  nie einen niedrigeren Hundertsatz. `KOVG/Rente.lean` zeigt das nur für die neun Stufen.
* **Zwei Sprungstellen von 20 Punkten (`sprung_stellen`; ausgewiesen: `decide` über die Tabelle):** Der Hundertsatz wächst von einem Rohwert (in Fünferschritten)
  zum nächsten um 0, 10 oder 20 Punkte, um 20 genau von 70 auf 75 vH und von 80 auf 85 vH.
* **Voller Satz ab 85 vH (`voll_genau`, `erwerbsunfaehig_gdw_hundert`; ausgewiesen: `decide` über die Tabelle):** Unter den Rohwerten in Fünferschritten gilt der Satz 100 genau ab dem Rohwert 85 (Stufe 90,
  erwerbsunfähig nach § 9 Abs 2) und stimmt mit `Minderung.erwerbsunfaehig` überein.
* **Die Erhöhung hängt an der Vollendung des Lebensjahres am Monatsersten (`voraussetzungenAbs2_iff`):** Für jedes gültige
  Geburts- und Stichtagsdatum gilt: Die Voraussetzungen des Abs 2 sind am Stichtag genau dann erfüllt, wenn der Beschädigte
  schwerbeschädigt ist und das 60. (Männer) bzw. 55. (Frauen) Lebensjahr am Ersten des Stichtagsmonats vollendet ist (Lesart:
  Vollendung mit Ablauf des Vortags des Geburtstags; bei Geburt am Monatsersten sind die Voraussetzungen ab dem Geburtstag selbst erfüllt). Das gilt auch für den 29. Februar.
* **Folgerungen:** Die Bedingung der Erhöhung nach Abs 2 bleibt an jedem späteren Stichtag erfüllt (`voraussetzungenAbs2_mono_stichtag`; ab 65 tritt
  nach Abs 3 ein anderer Betrag an die Stelle des Betrags nach Abs 2, `Leistungsbetrag.stufeAbs3`); wer früher geboren ist, erfüllt die Voraussetzungen nie später
  (`beginn_mono_geburt`); Frauen erfüllen sie bei gleichem Geburtsdatum genau fünf Jahre früher
  (`beginn_frau_fuenf_frueher`); die Voraussetzungen sind nie vor der Vollendung erfüllt (`voraussetzungenAbs2_nach_vollendung`) und für Schwerbeschädigte
  spätestens vom Ersten des Monats nach dem Tag der Vollendung (`erhoehung_spaetestens_naechster_monat`).
* **Lesart am Monatsersten (`lesarten_geburt_monatserster`):** Bei Geburt am 1. 12. 1966 sind die Voraussetzungen im Modell ab dem
  1. 12. 2026; mit Vollendung erst nach Ablauf des Geburtstags (`Datum.vollendetNachAblauf`) wäre sie an diesem Tag noch nicht
  erreicht.

**Annahmen:** (1) Die Hundertsätze wie in `KOVG/Rente.lean`; Rohwerte über 100 vH sind keine Minderung und haben keinen Hundertsatz. (2) Lesart: Das
Lebensjahr ist mit Ablauf des Vortags des Geburtstags vollendet (Konvention von `Grundlagen/Lebensalter.lean` nach VwGH
19. 3. 1996, 95/08/0240, ECLI:AT:VWGH:1996:1995080240.X02; im Modell `Datum.vollendetAmAnfang`, der Beginn des Geburtstags ist
derselbe Zeitpunkt). Wer am Monatsersten geboren ist, hat es daher noch im Vormonat vollendet, und die Voraussetzungen sind ab dem
Geburtstag selbst erfüllt (1. 12. 1966 führt auf den 1. 12. 2026). Nach VwGH 13. 3. 1985, 84/03/0354 (ECLI:AT:VWGH:1985:1984030354.X01,
zu § 4 VStG; im Erkenntnis: Vollendung am Geburtstag selbst) fiele die Vollendung in den Dezember, und die Voraussetzungen wären erst im
Folgemonat erfüllt (1. 1. 2027); `Grundlagen/Lebensalter.lean` führt diese Frage als offen. Den Unterschied zeigt
`lesarten_geburt_monatserster`; für alle anderen Geburtstage gehen beide Lesarten gleich aus (der Erste des Folgemonats). Wer an einem 29. Februar geboren ist, feiert den Geburtstag in einem Nicht-Schaltjahr am 28. Februar. (3) Die
Datumsangaben müssen gültige Kalendertage sein.

## Nicht modelliert

* Die Beträge in € (§ 11 Abs 1 Satz 1 und Abs 2) und die Erhöhung nach Abs 3 (65 bis 80 Jahre), die ab 65 an die Stelle des Betrags nach Abs 2 tritt.
* Schwerbeschädigung als Tatsache bleibt Eingabe (`schwer`), wie in `KOVG/Rente.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 Abs 1 und 2 KOVG | `satz_mono`, `voraussetzungenAbs2_iff`

namespace AustrianLawLean.KOVG.RenteAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.KOVG.Rente

/-- Hilfsdefinition (ausgewiesen): Der Hundertsatz der Grundrente nach § 11 Abs 1 KOVG für einen Rohwert, `0`, wo das Modell
keine Grundrente kennt (`grundrentenProzent m = none`). Nur zum Vergleichen von Werten; `0` heißt nicht „kein Anspruch“. -/
def satz (m : Nat) : Nat := (grundrentenProzent m).getD 0

/-- Ausgewiesen (`decide` über die Tabelle): Der Hilfswert `satz m` ist genau dann `0`, wenn das Modell für den Rohwert keine Grundrente kennt (jeder Hundertsatz der Tabelle ist positiv). -/
theorem satz_null_gdw : ∀ m, m ≤ 100 → (satz m = 0 ↔ grundrentenProzent m = none) := by decide

/-- § 11 Abs 1 KOVG, Hilfssatz zu `satz_mono`: Von einem Rohwert (Fünferschritt, mindestens 20) zum nächsten sinkt der Hundertsatz
nie. Geprüft für alle Rohwerte bis 100 vH. -/
theorem satz_schritt : ∀ m, m < 100 → 20 ≤ m → m % 5 = 0 → satz m ≤ satz (m + 5) := by decide

/-- § 11 Abs 1 KOVG: Für alle Rohwerte in Fünferschritten von 20 bis 100 vH gilt: ein höherer Rohwert hat nie einen niedrigeren
Hundertsatz der Grundrente (Verallgemeinerung von `Rente.prozent_mono_tabelle`, das nur die neun Stufen betrifft). -/
theorem satz_mono (a b : Nat) (ha : 20 ≤ a) (ha5 : a % 5 = 0) (hb5 : b % 5 = 0) (hab : a ≤ b) (hb : b ≤ 100) :
    satz a ≤ satz b := by
  obtain ⟨k, hk⟩ : ∃ k, b = a + 5 * k := ⟨(b - a) / 5, by omega⟩
  subst hk
  induction k with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    have h1 := ih (by omega) (by omega) (by omega)
    have h2 := satz_schritt (a + 5 * n) (by omega) (by omega) (by omega)
    have : a + 5 * (n + 1) = a + 5 * n + 5 := by omega
    rw [this]
    exact Nat.le_trans h1 h2

/-- Ausgewiesen (`decide` über die endliche Tabelle von `grundrentenProzent`, keine Aussage über das Gesetz hinaus):
§ 11 Abs 1 mit § 9 Abs 1 Satz 2 und 3 KOVG (Lesart `Minderung.mitumfasst`): Für jeden Rohwert bis 100 vH kennt das Modell eine
Grundrente genau dann, wenn er mindestens 20 beträgt und auf 0 oder 5 endet; bei den übrigen Werten kennt das Modell keinen Hundertsatz (unter 20: keine Grundrente; Zwischenwerte wie 22: nicht geregelt, Lesart; über 100: keine Minderung). -/
theorem grundrente_genau : ∀ m, m ≤ 100 →
    ((grundrentenProzent m).isSome = true ↔ 20 ≤ m ∧ (m % 10 = 0 ∨ m % 10 = 5)) := by decide

/-- § 11 Abs 1 KOVG: Der volle Hundertsatz 100 gilt unter den Rohwerten bis 100 vH mit Grundrente genau ab 85 vH (Stufe 90). -/
theorem voll_genau : ∀ m, m ≤ 100 → (grundrentenProzent m).isSome = true →
    (grundrentenProzent m = some 100 ↔ 85 ≤ m) := by decide

/-- § 9 Abs 2 mit § 11 Abs 1 KOVG: Für jeden Rohwert von 20 bis 100 vH ist der Beschädigte nach `Minderung.erwerbsunfaehig` genau
dann erwerbsunfähig, wenn sein Hundertsatz 100 beträgt (Abstimmung der Module `KOVG/Minderung` und `KOVG/Rente`). -/
theorem erwerbsunfaehig_gdw_hundert : ∀ m, m ≤ 100 → 20 ≤ m →
    (AustrianLawLean.KOVG.Minderung.erwerbsunfaehig m = some true ↔ grundrentenProzent m = some 100) := by decide

/-- Ausgewiesen (`decide` über die endliche Tabelle von `grundrentenProzent`): § 11 Abs 1 KOVG: Von einem Rohwert (Fünferschritt, 20 bis 95 vH) zum nächsten wächst der Hundertsatz um 0, 10 oder 20 Punkte;
um 20 genau von 70 auf 75 vH (Hundertsatz 60 auf 80) und von 80 auf 85 vH (80 auf 100). -/
theorem sprung_stellen : ∀ m, m ≤ 95 → 20 ≤ m → m % 5 = 0 →
    ((satz (m + 5) = satz m ∨ satz (m + 5) = satz m + 10 ∨ satz (m + 5) = satz m + 20) ∧
    (satz (m + 5) = satz m + 20 ↔ (m = 70 ∨ m = 80))) := by decide

/-- § 11 Abs 2 KOVG (Lesart: Vollendung des Lebensjahres mit Ablauf des Vortags des Geburtstags, im Modell `Datum.vollendetAmAnfang` am Ersten des Stichtagsmonats; bei Geburt am Monatsersten sind die Voraussetzungen ab dem Geburtstag selbst erfüllt): Für jedes gültige
Geburtsdatum und jeden gültigen Stichtag sind die Voraussetzungen des Abs 2 genau dann erfüllt, wenn der Beschädigte schwerbeschädigt ist und das
60. (männlich) bzw. 55. (weiblich) Lebensjahr am Ersten des Stichtagsmonats vollendet ist („vom Ersten des Monates an, der … auf
die Vollendung … folgt“). Das schließt den 29. Februar ein. -/
theorem voraussetzungenAbs2_iff (geb d : Datum) (maennlich schwer : Bool)
    (hg : geb.gueltig = true) (hd : d.gueltig = true) :
    voraussetzungenAbs2 geb d maennlich schwer = true ↔
      schwer = true ∧ Datum.vollendetAmAnfang geb ⟨d.jahr, d.monat, 1⟩ (if maennlich then 60 else 55) = true := by
  have hgt := hg
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgt
  have hpos : ∀ j, 28 ≤ Datum.tageImMonat (geb.jahr + j) geb.monat := by
    intro j
    have h1 := hgt.1.1.1
    have h2 := hgt.1.1.2
    match hm : geb.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [Datum.tageImMonat]
    | 4 | 6 | 9 | 11 => simp [Datum.tageImMonat]
    | 2 => simp [Datum.tageImMonat]; split <;> omega
    | 0 => omega
    | k + 13 => omega
  have hp60 := hpos 60
  have hp55 := hpos 55
  have hm12 := hgt.1.1.2
  have hm1 := hgt.1.1.1
  have htag := hgt.1.2
  have hdt : 1 ≤ d.tag ∧ 1 ≤ d.monat ∧ d.monat ≤ 12 := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
    exact ⟨hd.1.2, hd.1.1.1, hd.1.1.2⟩
  have h12a : 28 ≤ Datum.tageImMonat (geb.jahr + 55) 12 := by simp [Datum.tageImMonat]
  have h12b : 28 ≤ Datum.tageImMonat (geb.jahr + 60) 12 := by simp [Datum.tageImMonat]
  cases maennlich <;> cases schwer <;>
  simp only [voraussetzungenAbs2, Bool.and_eq_true, Datum.vollendetAmAnfang, Datum.geburtstag, erhoehungBeginn, Datum.le,
    Bool.false_and, Bool.true_and, Bool.false_eq_true, false_and, true_and, ite_true, ite_false, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] <;>
  by_cases ht : geb.tag = 1 <;> by_cases h12 : geb.monat = 12 <;>
  simp [ht, h12] <;> omega

/-- § 11 Abs 2 KOVG: Ist die Bedingung der Erhöhung nach Abs 2 (Alter und Schwerbeschädigung) an einem Stichtag erfüllt, ist sie an jedem
späteren erfüllt (im Modell; Wegfall der Schwerbeschädigung ist als Tatsache eingegeben, nicht modelliert). Ab dem 65. Lebensjahr tritt nach
§ 11 Abs 3 an die Stelle des Betrags nach Abs 2 ein anderer Betrag (`Leistungsbetrag.stufeAbs3`); der Satz sagt nur etwas über die Bedingung von Abs 2. -/
theorem voraussetzungenAbs2_mono_stichtag (geb d1 d2 : Datum) (m s : Bool) (h : voraussetzungenAbs2 geb d1 m s = true)
    (h12 : Datum.le d1 d2 = true) : voraussetzungenAbs2 geb d2 m s = true := by
  simp only [voraussetzungenAbs2, Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  have := h.2
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at this h12 ⊢
  omega

/-- § 11 Abs 2 KOVG: Wer früher (oder am selben Tag) geboren ist, erfüllt die Voraussetzungen des Abs 2 nie später (gleiches Geschlecht). -/
theorem beginn_mono_geburt (a b : Datum) (m : Bool) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (hab : Datum.le a b = true) :
    Datum.le (erhoehungBeginn a m) (erhoehungBeginn b m) = true := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  simp only [erhoehungBeginn, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hab ⊢
  cases m <;>
  by_cases h1 : a.tag = 1 <;> by_cases h2 : b.tag = 1 <;> by_cases h3 : a.monat = 12 <;> by_cases h4 : b.monat = 12 <;>
  simp [h1, h2, h3, h4] <;> omega

/-- § 11 Abs 2 KOVG: Bei gleichem Geburtsdatum sind die Voraussetzungen für Frauen (55.) genau fünf Jahre früher erfüllt als für Männer (60.),
sonst am selben Monatsersten. -/
theorem beginn_frau_fuenf_frueher (geb : Datum) :
    (erhoehungBeginn geb false).jahr + 5 = (erhoehungBeginn geb true).jahr ∧
    (erhoehungBeginn geb false).monat = (erhoehungBeginn geb true).monat ∧
    (erhoehungBeginn geb false).tag = (erhoehungBeginn geb true).tag := by
  by_cases h1 : geb.tag = 1 <;> by_cases h2 : geb.monat = 12 <;> simp [erhoehungBeginn, h1, h2] <;> omega

/-- § 11 Abs 2 KOVG: Die Voraussetzungen sind nie vor der Vollendung erfüllt; das gilt für den Beginn vor der Vollendung des Lebensjahres (Lesart wie bei `voraussetzungenAbs2_iff`). -/
theorem voraussetzungenAbs2_nach_vollendung (geb d : Datum) (m s : Bool) (hg : geb.gueltig = true) (hd : d.gueltig = true)
    (h : voraussetzungenAbs2 geb d m s = true) :
    Datum.vollendetAmAnfang geb d (if m then 60 else 55) = true := by
  have := (voraussetzungenAbs2_iff geb d m s hg hd).1 h
  have h2 := this.2
  simp only [Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h2 ⊢
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  omega

/-- § 11 Abs 2 KOVG: Ist das Lebensjahr an einem Tag `d` vollendet, sind die Voraussetzungen des Abs 2 für Schwerbeschädigte (`s = true`) spätestens
ab dem Ersten des folgenden Monats erfüllt (im Modell, Lesart wie bei `voraussetzungenAbs2_iff`; gerechnet ab dem Tag der Vollendung, nicht ab dem
Geburtstag). -/
theorem erhoehung_spaetestens_naechster_monat (geb d : Datum) (m s : Bool) (hg : geb.gueltig = true)
    (hd : d.gueltig = true) (hs : s = true)
    (h : Datum.vollendetAmAnfang geb d (if m then 60 else 55) = true) :
    voraussetzungenAbs2 geb (if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩) m s = true := by
  have hd' : (if d.monat = 12 then (⟨d.jahr + 1, 1, 1⟩ : Datum) else ⟨d.jahr, d.monat + 1, 1⟩).gueltig = true := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
    by_cases h12 : d.monat = 12
    · simp [h12, Datum.gueltig, Datum.tageImMonat]
    · simp only [h12, ite_false, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
      have : 28 ≤ Datum.tageImMonat d.jahr (d.monat + 1) := by
        have h1 := hd.1.1.1
        have h2 := hd.1.1.2
        match hm : d.monat + 1 with
        | 2 => simp [Datum.tageImMonat]; split <;> omega
        | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 => simp [Datum.tageImMonat]
        | 0 => omega
        | 1 => omega
        | k + 13 => omega
      omega
  rw [voraussetzungenAbs2_iff geb _ m s hg hd']
  refine ⟨hs, ?_⟩
  simp only [Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h ⊢
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  by_cases h12 : d.monat = 12 <;> simp [h12] <;> omega

/-- Lesart (§ 11 Abs 2 KOVG, Vollendung des Lebensjahres), Unterschied an einem Beispiel: Geburt am 1. 12. 1966 (Mann,
schwerbeschädigt). Am 1. 12. 2026 ist das 60. Lebensjahr nach der Lesart des Modells (`Datum.vollendetAmAnfang`, Ablauf des
Vortags, VwGH 95/08/0240) vollendet und die Voraussetzungen sind erfüllt; nach der Gegenlesart (Vollendung im Lauf des Geburtstags, vgl. VwGH
84/03/0354; im Modell `Datum.vollendetNachAblauf`, das erst ab dem Folgetag gilt) fällt die Vollendung in den Dezember 2026, die
Voraussetzungen wären erst am 1. 1. 2027 erfüllt. Bei Geburt
am 14. 12. 1966 sind beide Lesarten am 1. 1. 2027 erfüllt und am 1. 12. 2026 nicht. -/
theorem lesarten_geburt_monatserster :
    voraussetzungenAbs2 ⟨1966, 12, 1⟩ ⟨2026, 12, 1⟩ true true = true ∧
    Datum.vollendetAmAnfang ⟨1966, 12, 1⟩ ⟨2026, 12, 1⟩ 60 = true ∧
    Datum.vollendetNachAblauf ⟨1966, 12, 1⟩ ⟨2026, 12, 1⟩ 60 = false ∧
    Datum.vollendetNachAblauf ⟨1966, 12, 1⟩ ⟨2027, 1, 1⟩ 60 = true ∧
    Datum.vollendetAmAnfang ⟨1966, 12, 14⟩ ⟨2026, 12, 1⟩ 60 = false ∧
    Datum.vollendetNachAblauf ⟨1966, 12, 14⟩ ⟨2026, 12, 1⟩ 60 = false ∧
    Datum.vollendetAmAnfang ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ 60 = true ∧
    Datum.vollendetNachAblauf ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ 60 = true := by decide

/-! ## Beispiele zu den Sätzen -/

/-- Beispiel zu `voraussetzungenAbs2_iff`: Geburt am 14. 12. 1966 (Mann, schwerbeschädigt). Am 1. 12. 2026 ist das 60. Lebensjahr noch nicht
vollendet, am 1. 1. 2027 schon; die Voraussetzungen sind am 31. 12. 2026 noch nicht erfüllt, am 31. 1. 2027 schon. -/
theorem beispiel_voraussetzungen_iff :
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2026, 12, 31⟩ true true = false ∧
    Datum.vollendetAmAnfang ⟨1966, 12, 14⟩ ⟨2026, 12, 1⟩ 60 = false ∧
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2027, 1, 31⟩ true true = true ∧
    Datum.vollendetAmAnfang ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ 60 = true := by decide

/-- Beispiele zu `satz_mono`, `grundrente_genau`, `voll_genau`, `erwerbsunfaehig_gdw_hundert` und `sprung_stellen`: Der Rohwert 25 hat
20 Prozent (Stufe 30), 75 hat 80 (Stufe 80), 85 hat 100; die Sprünge um 20 Punkte liegen bei 70 auf 75 und 80 auf 85. -/
theorem beispiele_hundertsaetze :
    satz 25 = 20 ∧ satz 75 = 80 ∧ satz 25 ≤ satz 75 ∧ satz 85 = 100 ∧ satz 80 = 80 ∧ satz 70 = 60 ∧
    grundrentenProzent 85 = some 100 ∧ grundrentenProzent 80 = some 80 ∧
    AustrianLawLean.KOVG.Minderung.erwerbsunfaehig 85 = some true ∧
    (grundrentenProzent 22).isSome = false ∧ (grundrentenProzent 105).isSome = false := by decide

/-- Grenze des Modells (Gegenbeispiel): Der Rohwert 22 vH gibt Anspruch auf Beschädigtenrente (§ 7 Abs 1, ab 20 vH), aber das Modell
kennt dafür keinen Hundertsatz der Grundrente (`none`, „nicht geregelt“, nicht „0 Prozent“), weil § 9 Abs 1 nur den Wert fünf unter einer
Stufe mitumfasst (Lesart, siehe die Spannung in `KOVG/Minderung.lean`). -/
theorem rente_ohne_grundrentenstufe :
    AustrianLawLean.KOVG.Minderung.rentenAnspruch 22 = true ∧ grundrentenProzent 22 = none := by decide

/-- Beispiele zu `voraussetzungenAbs2_mono_stichtag`, `beginn_mono_geburt`, `beginn_frau_fuenf_frueher`, `voraussetzungenAbs2_nach_vollendung` und
`erhoehung_spaetestens_naechster_monat`: Wer am 1. 12. 1966 geboren ist, erfüllt die Voraussetzungen (Mann) ab 1. 12. 2026, wer am
14. 12. 1966 geboren ist, vom 1. 1. 2027; dieselbe Geburt als Frau ergibt dieselben Monatsersten fünf Jahre früher.
Geburt am 29. 2. 1968: Voraussetzungen für den Mann ab 1. 3. 2028, für die Frau ab 1. 3. 2023 (Geburtstag 28. 2. 2023). -/
theorem beispiele_erhoehung :
    erhoehungBeginn ⟨1966, 12, 1⟩ true = ⟨2026, 12, 1⟩ ∧ erhoehungBeginn ⟨1966, 12, 14⟩ true = ⟨2027, 1, 1⟩ ∧
    Datum.le (erhoehungBeginn ⟨1966, 12, 1⟩ true) (erhoehungBeginn ⟨1966, 12, 14⟩ true) = true ∧
    erhoehungBeginn ⟨1966, 12, 14⟩ false = ⟨2022, 1, 1⟩ ∧
    erhoehungBeginn ⟨1968, 2, 29⟩ true = ⟨2028, 3, 1⟩ ∧ erhoehungBeginn ⟨1968, 2, 29⟩ false = ⟨2023, 3, 1⟩ ∧
    voraussetzungenAbs2 ⟨1968, 2, 29⟩ ⟨2023, 2, 28⟩ false true = false ∧ voraussetzungenAbs2 ⟨1968, 2, 29⟩ ⟨2023, 3, 1⟩ false true = true ∧
    Datum.vollendetAmAnfang ⟨1966, 12, 14⟩ ⟨2026, 12, 14⟩ 60 = true ∧
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true true = true ∧
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true false = false := by decide

end AustrianLawLean.KOVG.RenteAllaussagen
