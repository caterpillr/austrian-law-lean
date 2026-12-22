import AustrianLawLean.EStG.AbfuhrHaftung

/-!
# Allaussagen zu Abfuhr, Haftung und Bauleistungen (§§ 79 bis 82a EStG 1988)

Fassung: wie `EStG.AbfuhrHaftung` (RIS, geltende Fassung vom 15. Dezember 2026, EStG 1988, Gesetzesnummer `10004570`: § 79 `NOR40217571`,
§ 80 `NOR40217572`, § 81 `NOR40217573`, § 82 `NOR40123071`, § 82a `NOR40274898`). Der Wortlaut steht im Kopf von `EStG.AbfuhrHaftung`; dieses Modul
zitiert keinen Gesetzestext neu, es beweist Aussagen über **alle** Eingaben, wo `EStG.AbfuhrHaftung` einzelne Werte prüft.

Was `EStG.AbfuhrHaftung` an Einzelwerten zeigt und dieses Modul für alle Eingaben beweist:
* **Fälligkeit (§ 79 Abs 1 Satz 1):** Das Modell rechnet „15. Tag nach Ablauf des Kalendermonates“ als den 15. des Folgemonats. `faelligkeit_ist_15_tage_nach_monatsende`
  beweist für jeden Monat ab dem Jahr 2000, dass das dasselbe Datum ist wie 15 Tage nach dem letzten Tag des Monats (Äquivalenzsatz zur Wortlaut-Formulierung);
  `faelligkeit_streng_monoton` zeigt, dass sich die Fälligkeitstage verschiedener Monate nie überholen.
* **Zuordnung zum Kalendermonat (§ 79 Abs 1 Satz 2):** `einbehaltungsmonat_faelligkeit_nicht_vor_zahlung` beweist für jede Auszahlung, dass die Abfuhr nie vor der
  Auszahlung fällig wird; `einbehaltungsmonat_vormonat_gdw` beweist, wann (und nur dann) der Vormonat zählt.
* **Vorjahresbezüge (§ 79 Abs 2 Satz 1):** `vorjahresbezug_fenster` zeigt für jedes Datum im Jahr der Auszahlung das Fenster 16. Jänner bis 15. Februar.
* **Haftbarmachung (§ 79 Abs 3):** `haftbar_machen_faelle` und die Sätze danach beweisen für alle Eingaben ‚feststehend schlägt offen‘.
* **Betriebsstätte (§ 81):** `mehr_als_ein_monat_tage` bindet die Monatsschwelle an Tage (weniger als 28 Tage Abstand genügen nicht, 31 Tage und mehr genügen immer).
* **Haftung des Auftraggebers (§ 82a):** Der Höchstbetrag ist monoton, die Rundung scharf (`hoechstbetrag_rundung_scharf`), die Teilung des Werklohns in zwei Teilleistungen ändert ihn um höchstens
  einen Cent (`hoechstbetrag_teilung`); `haftungEntfaellt` und `haftungGeltendMachbar` liefern nie `.nein` (`haftung_entfaellt_gdw`, `haftung_geltend_machbar_gdw`); die
  Aufteilung der Haftungsbeträge verliert keinen Cent (`aufteilung_erhaelt_betrag`) und die Verrechnung ebenso (`lohnabgaben_verrechnung_summe`).

**Lesarten und Annahmen:** (0) Die Zählweise der Betriebsstätte (§ 81) rechnet beide Tage mit (`plusMonate von 1 ≤ bis`; ob der letzte Tag mitzählt, sagt der Text nicht, siehe `Spannungen` in `EStG.AbfuhrHaftung`): 1. 2. bis 1. 3. 2027 ist im Modell ‚mehr als ein Monat‘, zählte der letzte Tag nicht mit, wäre es genau ein Monat. (0b) Die Rundung der Aufteilung nach § 82a Abs 5 (80 und 20 vH) sagt der Text nicht; das Modell rundet den ASVG-Anteil ab, der Rest geht an die Lohnsteuer (beim Aufrunden wäre ihr Anteil bei 1 001 Cent 200 statt 201). (1) Das Abrunden des Höchstbetrags auf ganze Cent ist die Lesart von `EStG.AbfuhrHaftung.haftungsHoechstbetragCent` (der Text nennt keine Rundung;
`hoechstbetrag_rundung_scharf` zeigt, wie weit sie reicht). (2) Die Datumsätze gelten für gültige Daten ab dem Jahr 2000 (Tageszählung der Grundlagen). (3) Die Sätze zur Fälligkeit gelten für den rechnerischen Tag, hier ohne Verschiebung
gerechnet; nach § 210 Abs 3 BAO verschiebt sich eine Fälligkeit an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag.

Rechtsprechung: keine eigene; die Sätze betreffen den Wortlaut (die Rechtssätze zu § 82 stehen im Kopf von `EStG.AbfuhrHaftung`; zu § 82a nennt es 0 Treffer).

## Befunde

* **Der 15. des Folgemonats ist der 15. Tag nach Ablauf des Kalendermonats, in jedem Monat (`faelligkeit_ist_15_tage_nach_monatsende`).** Gilt für jeden Monat ab 2000
  im rechnerischen Sinn (ohne Verschiebung bei freien Tagen); die Fälligkeitstage aufeinanderfolgender Monate stehen in strenger Reihenfolge.
* **Die Abfuhr ist nie vor der Auszahlung fällig (`einbehaltungsmonat_faelligkeit_nicht_vor_zahlung`; Auszahlung ab 2000, Monat 1 bis 12, rechnerischer Tag).** Auch wenn ein regelmäßiger Bezug für den Vormonat in den Vormonat gezogen wird, endet
  die Abfuhrfrist am 15. des Zahlungsmonats, also nicht vor einer Auszahlung bis zum 15.
* **Haftbarmachung: ‚feststehend schlägt offen‘ für alle Eingaben (`haftbar_machen_faelle`; Lesart: die Erinnerung gehört zu beiden Fällen).** Ohne erfolglose Erinnerung ist das Ergebnis des Modells `nein` (die Pflicht nach Abs 3 tritt nicht ein; ob eine Inanspruchnahme auf anderem Weg offen bleibt, sagt Abs 3 nicht und führt das Modell nicht), gleich wie offen die Wertung
  „auffallend gering“ ist; bei unterbleibender Abfuhr und erfolgloser Erinnerung ist es `ja`.
* **Höchstbetrag der Haftung des Auftraggebers: monoton, im Modell um weniger als einen Cent abgerundet, bei Teilung des Werklohns höchstens ein Cent Unterschied
  (`hoechstbetrag_rundung_scharf`, `hoechstbetrag_teilung`; Annahme: Abrunden ist die Lesart des Modells).** Die Haftung selbst ist nie höher als die Abgaben und nie höher als
  der Höchstbetrag (`abfuhr_haftung_hoechstens`).
* **Aufteilung der Haftungsbeträge verliert nie einen Cent (`aufteilung_erhaelt_betrag`).** Im Modell (Rundung als Lesart 0b) geht der Rest an die Lohnsteuer; ohne Verrechnungsweisung und mit ASVG-Pflichten ist deren Anteil nie kleiner als 20 % (`aufteilung_lohnsteueranteil`).

## Nicht modelliert

* § 79 Abs 1 Satz 1: die Verschiebung der Fälligkeit nach § 210 Abs 3 BAO; hier ohne Verschiebung gerechnet.
* Alle übrigen Stellen der Paragraphen stehen im Ausgangsmodul `EStG.AbfuhrHaftung`; dieses Modul fügt ihnen keine hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79 bis 82a EStG 1988 (Allaussagen zu Abfuhr, Haftung und Bauleistungen) | `faelligkeit_ist_15_tage_nach_monatsende`, `einbehaltungsmonat_faelligkeit_nicht_vor_zahlung`, `hoechstbetrag_teilung`, `aufteilung_erhaelt_betrag`

namespace AustrianLawLean.EStG.AbfuhrHaftungAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.AbfuhrHaftung

/-! ## Fälligkeit (§ 79 Abs 1, § 80 Abs 1 Satz 2) -/

/-- Ausgewiesen als Entfaltung von `abfuhrFaelligkeit`: Die Fälligkeit ist ein gültiges Datum (für jede Monatszahl): der 15. liegt in jedem Monat. -/
theorem faelligkeit_gueltig (j m : Nat) :
    (abfuhrFaelligkeit j m).gueltig = true := by
  have h := Datum.tageImMonat_28_31 (j + m / 12) (m % 12 + 1) (by omega) (by omega)
  have e : abfuhrFaelligkeit j m = ⟨j + m / 12, m % 12 + 1, 15⟩ := rfl
  rw [e]
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- **Äquivalenzsatz zum Wortlaut „am 15. Tag nach Ablauf des Kalendermonates“.** Für jeden Monat ab dem Jahr 2000 ist die
    Fälligkeit des Modells (der 15. des Folgemonats) dasselbe Datum wie 15 Tage nach dem letzten Tag des Kalendermonats
    (Tageszählung der Grundlagen). Das Modell rechnet den 15. des Folgemonats, der Text sagt „15. Tag nach Ablauf“: Der Satz zeigt, dass beides
    für alle Monate und Jahre übereinstimmt (rechnerischer Tag, ohne Verschiebung bei freien Tagen). -/
theorem faelligkeit_ist_15_tage_nach_monatsende (j m : Nat) (hj : 2000 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    abfuhrFaelligkeit j m = Datum.plusTage ⟨j, m, Datum.tageImMonat j m⟩ 15 := by
  have hl := Datum.tageImMonat_28_31 j m h1 h2
  have hv : (⟨j, m, Datum.tageImMonat j m⟩ : Datum).gueltig = true := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
    omega
  have hf := Datum.toTag_folgetag _ hv hj
  have hg := faelligkeit_gueltig j m
  have hk : Datum.toTag (abfuhrFaelligkeit j m) = Datum.toTag ⟨j, m, Datum.tageImMonat j m⟩ + 15 := by
    by_cases hm : m < 12
    · have e1 : Datum.folgetag ⟨j, m, Datum.tageImMonat j m⟩ = ⟨j, m + 1, 1⟩ := by
        simp [Datum.folgetag, hm]
      rw [e1] at hf
      have e2 : abfuhrFaelligkeit j m = ⟨j, m + 1, 15⟩ := by
        simp only [abfuhrFaelligkeit, fuenfzehnterDesFolgemonats]
        have a1 : m / 12 = 0 := by omega
        have a2 : m % 12 = m := by omega
        rw [a1, a2]
        rfl
      rw [e2]
      simp only [Datum.toTag] at hf ⊢
      omega
    · have hm' : m = 12 := by omega
      subst hm'
      have e1 : Datum.folgetag ⟨j, 12, Datum.tageImMonat j 12⟩ = ⟨j + 1, 1, 1⟩ := by
        simp [Datum.folgetag]
      rw [e1] at hf
      have e2 : abfuhrFaelligkeit j 12 = ⟨j + 1, 1, 15⟩ := by
        simp [abfuhrFaelligkeit, fuenfzehnterDesFolgemonats]
      rw [e2]
      simp only [Datum.toTag] at hf ⊢
      omega
  have := Datum.ofTag_toTag _ hg (by simp only [abfuhrFaelligkeit, fuenfzehnterDesFolgemonats]; omega)
  unfold Datum.plusTage
  rw [← hk, this]

/-- Die Fälligkeitstage verschiedener Monate überholen sich nie: Liegt der Monat `(j, m)` vor dem Monat `(j', m')`, so liegt auch seine
    Fälligkeit streng vor der des späteren (für jede Monatszahl; gemeint sind die Monate 1 bis 12). Beispiel: Fälligkeit für November 2026 am 15. 12. 2026 vor der für Dezember 2026 am
    15. 1. 2027. -/
theorem faelligkeit_streng_monoton (j m j' m' : Nat) (h : 12 * j + m < 12 * j' + m') :
    Datum.lt (abfuhrFaelligkeit j m) (abfuhrFaelligkeit j' m') = true := by
  apply Datum.lt_of_monatsindex <;> simp only [abfuhrFaelligkeit, fuenfzehnterDesFolgemonats] <;> omega

example : Datum.lt (abfuhrFaelligkeit 2026 11) (abfuhrFaelligkeit 2026 12) = true ∧
    abfuhrFaelligkeit 2026 11 = ⟨2026, 12, 15⟩ ∧ abfuhrFaelligkeit 2026 12 = ⟨2027, 1, 15⟩ ∧
    abfuhrFaelligkeit 2028 2 = Datum.plusTage ⟨2028, 2, 29⟩ 15 := by decide +kernel

/-- Rechtzeitigkeit ist nach unten abgeschlossen: Wer an einem Tag rechtzeitig abführt, war an jedem früheren Tag rechtzeitig (für beliebige Datumswerte;
    die Ordnung ist die kalendarische). Beispiel: Abfuhr am 15. 6. 2026 für Mai ist rechtzeitig, also auch die am 1. 6. 2026. -/
theorem abfuhr_rechtzeitig_abwaerts (j m : Nat) (d d' : Datum) (hle : Datum.le d' d = true) (h : abfuhrRechtzeitig j m d = true) :
    abfuhrRechtzeitig j m d' = true := by
  simp only [abfuhrRechtzeitig, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle h ⊢
  omega

example : abfuhrRechtzeitig 2026 5 ⟨2026, 6, 15⟩ = true ∧ abfuhrRechtzeitig 2026 5 ⟨2026, 6, 1⟩ = true ∧
    abfuhrRechtzeitig 2026 5 ⟨2026, 5, 31⟩ = true ∧ abfuhrRechtzeitig 2026 5 ⟨2026, 6, 16⟩ = false := by decide

/-! ## Zuordnung zum Kalendermonat (§ 79 Abs 1 Satz 2) -/

/-- Der Einbehaltungsmonat ist ein Monat von 1 bis 12 (für jedes Datum mit Monat von 1 bis 12 und Jahr ab 2000). -/
theorem einbehaltungsmonat_monat (z : Datum) (f : Bool) (h1 : 1 ≤ z.monat) (h2 : z.monat ≤ 12) :
    1 ≤ (einbehaltungsmonat z f).2 ∧ (einbehaltungsmonat z f).2 ≤ 12 := by
  unfold einbehaltungsmonat
  by_cases hc : (f && decide (z.tag ≤ 15)) = true <;> by_cases hm : z.monat = 1 <;> simp [hc, hm] <;> omega

/-- Der Vormonat zählt genau dann, wenn der Bezug regelmäßig wiederkehrend für den Vormonat ist und bis zum 15. ausgezahlt wird (Monat 1 bis 12):
    sonst bleibt es im Modell beim Monat der Auszahlung (der Text nennt nur den Fall des Vormonats). Beispiel: Auszahlung am 15. Jänner 2027, regelmäßig für den Vormonat: Dezember 2026; am 16. Jänner: Jänner 2027. -/
theorem einbehaltungsmonat_vormonat_gdw (z : Datum) (f : Bool) (h1 : 1 ≤ z.monat) (h2 : z.monat ≤ 12) :
    einbehaltungsmonat z f ≠ (z.jahr, z.monat) ↔ (f = true ∧ z.tag ≤ 15) := by
  unfold einbehaltungsmonat
  cases f <;> by_cases ht : z.tag ≤ 15 <;> by_cases hm : z.monat = 1 <;> simp [ht, hm] <;> omega

example : einbehaltungsmonat ⟨2027, 1, 15⟩ true = (2026, 12) ∧ einbehaltungsmonat ⟨2027, 1, 16⟩ true = (2027, 1) ∧
    einbehaltungsmonat ⟨2027, 1, 15⟩ false = (2027, 1) := by decide

/-- Wird die Lohnsteuer nach Satz 2 dem Vormonat zugerechnet, ist sie am 15. des Zahlungsmonats fällig. -/
theorem einbehaltungsmonat_faelligkeit_vormonat (z : Datum) (hj : 2000 ≤ z.jahr) (h1 : 1 ≤ z.monat) (h2 : z.monat ≤ 12)
    (ht : z.tag ≤ 15) :
    abfuhrFaelligkeit (einbehaltungsmonat z true).1 (einbehaltungsmonat z true).2 = ⟨z.jahr, z.monat, 15⟩ := by
  simp only [einbehaltungsmonat, abfuhrFaelligkeit, fuenfzehnterDesFolgemonats, ht, Bool.true_and, decide_true, ite_true]
  by_cases hm : z.monat = 1
  · simp [hm]; omega
  · have : z.monat - 1 < 12 := by omega
    simp only [hm, ite_false]
    have a1 : (z.monat - 1) / 12 = 0 := by omega
    have a2 : (z.monat - 1) % 12 + 1 = z.monat := by omega
    rw [a1, a2]
    rfl

/-- **Die Abfuhr wird nie vor der Auszahlung fällig.** Für jede Auszahlung (gültiges Datum ab 2000) und jede Zuordnung nach Satz 2 liegt die Fälligkeit des
    Einbehaltungsmonats am oder nach dem Tag der Auszahlung. Auch beim Vormonatsbezug bis zum 15. endet die Frist am 15. des Zahlungsmonats, nicht früher.
    Beispiel: Auszahlung am 15. 5. 2026, regelmäßig für den Vormonat: fällig am 15. 5. 2026, am selben Tag. -/
theorem einbehaltungsmonat_faelligkeit_nicht_vor_zahlung (z : Datum) (f : Bool) (hj : 2000 ≤ z.jahr)
    (h1 : 1 ≤ z.monat) (h2 : z.monat ≤ 12) :
    Datum.le z (abfuhrFaelligkeit (einbehaltungsmonat z f).1 (einbehaltungsmonat z f).2) = true := by
  by_cases hf : f = true ∧ z.tag ≤ 15
  · obtain ⟨rfl, ht⟩ := hf
    rw [einbehaltungsmonat_faelligkeit_vormonat z hj h1 h2 ht]
    simp [Datum.le, ht]
  · have hne : einbehaltungsmonat z f = (z.jahr, z.monat) := by
      by_cases hc : einbehaltungsmonat z f = (z.jahr, z.monat)
      · exact hc
      · exact absurd ((einbehaltungsmonat_vormonat_gdw z f h1 h2).1 hc) hf
    rw [hne]
    by_cases hm : z.monat < 12
    · have a : z.monat % 12 = z.monat := Nat.mod_eq_of_lt hm
      simp [abfuhrFaelligkeit, fuenfzehnterDesFolgemonats, Datum.le, a, hm]
    · simp [abfuhrFaelligkeit, fuenfzehnterDesFolgemonats, Datum.le, show 12 ≤ z.monat by omega]

example : einbehaltungsmonat ⟨2026, 5, 15⟩ true = (2026, 4) ∧ abfuhrFaelligkeit 2026 4 = ⟨2026, 5, 15⟩ ∧
    Datum.le ⟨2026, 5, 15⟩ (abfuhrFaelligkeit 2026 4) = true ∧
    Datum.le ⟨2026, 5, 16⟩ (abfuhrFaelligkeit 2026 4) = false := by decide

/-! ## Vorjahresbezüge (§ 79 Abs 2 Satz 1) -/

/-- Das Fenster der Vorjahresbezüge, für jedes Datum im Jahr der Auszahlung `kj`: im Jänner ab dem 16., im Februar bis zum 15. (jeweils bei einem Bezug für das Vorjahr);
    ab März sagt Abs 2 nichts (`none`); bei Bezügen nicht für das Vorjahr gibt es im Jänner und Februar nie den 15. Februar.
    Beispiel: 16. 1. 2027 und 15. 2. 2027 sind im Fenster, der 15. 1. und der 16. 2. nicht. -/
theorem vorjahresbezug_fenster (kj : Nat) (a : Datum) (f : Bool) (hj : a.jahr = kj) :
    (a.monat = 1 → (abfuhrVorjahresbezug kj a f = some ⟨kj, 2, 15⟩ ↔ f = true ∧ 15 < a.tag)) ∧
    (a.monat = 2 → (abfuhrVorjahresbezug kj a f = some ⟨kj, 2, 15⟩ ↔ f = true ∧ a.tag ≤ 15)) ∧
    (3 ≤ a.monat → abfuhrVorjahresbezug kj a f = none) := by
  subst hj
  refine ⟨fun hm => ?_, fun hm => ?_, fun hm => ?_⟩
  · simp only [abfuhrVorjahresbezug, Datum.lt, Datum.le, hm]
    cases f <;> by_cases ht : 15 < a.tag <;> simp [ht] <;> omega
  · simp only [abfuhrVorjahresbezug, Datum.lt, Datum.le, hm]
    cases f <;> by_cases ht : a.tag ≤ 15 <;> simp [ht] <;> omega
  · simp only [abfuhrVorjahresbezug, Datum.lt, Datum.le]
    cases f <;> simp <;> omega

example : abfuhrVorjahresbezug 2027 ⟨2027, 1, 16⟩ true = some ⟨2027, 2, 15⟩ ∧ abfuhrVorjahresbezug 2027 ⟨2027, 1, 15⟩ true = none ∧
    abfuhrVorjahresbezug 2027 ⟨2027, 2, 15⟩ true = some ⟨2027, 2, 15⟩ ∧ abfuhrVorjahresbezug 2027 ⟨2027, 2, 16⟩ true = none ∧
    abfuhrVorjahresbezug 2027 ⟨2027, 3, 1⟩ true = none := by decide

/-! ## Haftbarmachung (§ 79 Abs 3) -/

/-- **Feststehend schlägt offen, für alle Eingaben (die drei Fälle, zusammen alle Eingaben; keine Äquivalenz, ausgewiesen als Tabelle von `haftbarMachen`).** Ohne erfolglose Erinnerung ist das Ergebnis `nein`, gleich wie die Wertung „auffallend gering“ ausfällt; mit
    erfolgloser Erinnerung und unterbleibender Abfuhr ist es `ja`, gleich wie die Wertung ausfällt; sonst hängt es allein an der Wertung.
    **Lesart des Ausgangsmoduls:** Die erfolglose Erinnerung gehört zu beiden Fällen; liest man sie nur zur auffallend geringen Abfuhr, käme es bei unterbliebener Abfuhr auf sie nicht an. -/
theorem haftbar_machen_faelle (u : Bool) (g : Wertung) (e : Bool) :
    (e = false → haftbarMachen u g e = .nein) ∧ (e = true ∧ u = true → haftbarMachen u g e = .ja) ∧
    (e = true ∧ u = false → haftbarMachen u g e = g) := by
  cases u <;> cases e <;> cases g <;> decide

/-- Das Ergebnis ist nur dann `ja`, wenn die Erinnerung erfolglos blieb. Beispiel: unterbleibende Abfuhr, Erinnerung erfolgreich: `nein`. -/
theorem haftbar_machen_ja_voraussetzung (u : Bool) (g : Wertung) (e : Bool) (h : haftbarMachen u g e = .ja) : e = true := by
  cases u <;> cases e <;> cases g <;> simp_all [haftbarMachen, Wertung.und, Wertung.oder, Wertung.ofBool]

example : haftbarMachen true .offen false = .nein ∧ haftbarMachen true .offen true = .ja ∧ haftbarMachen false .offen true = .offen := by decide

/-! ## Lohnsteueranmeldung (§ 80) -/

/-- Ausgewiesen als Entfaltung von `anmeldung`: Die Anmeldung ist nur auf Verlangen abzugeben: `nichtAngefordert` genau dann, wenn das Finanzamt sie nicht verlangt hat, gleich wie hoch die einzubehaltende Lohnsteuer ist.
    Beispiel: nicht verlangt, 1 000 Cent: `nichtAngefordert`; verlangt, 0 Cent: Nullmeldung. -/
theorem anmeldung_nicht_angefordert_gdw (v : Bool) (c : Nat) : anmeldung v c = .nichtAngefordert ↔ v = false := by
  cases v <;> simp [anmeldung] <;> split <;> simp

example : anmeldung false 1000 = .nichtAngefordert ∧ anmeldung true 0 = .nullmeldung := by decide

/-! ## Betriebsstätte (§ 81) -/

/-- **Die Monatsschwelle in Tagen (im Modell zählen beide Tage mit, Lesart 0).** Für jede gültige Zeitspanne ab 2000: Liegt das Ende weniger als 28 Tage nach dem Beginn, ist die Anlage nicht ‚mehr als einen Monat‘
    unterhalten; liegt es 31 Tage nach dem Beginn oder später, ist sie es immer. Dazwischen (28 bis 30 Tage Abstand) hängt es vom Monat ab (`Grundlagen.Datum`: die Monatsfrist ist 28 bis 31 Tage lang).
    Beispiel: 1. 2. 2027 bis 1. 3. 2027 (28 Tage Abstand): ja; 1. 1. 2027 bis 31. 1. 2027 (30 Tage Abstand): nein; 27 Tage Abstand (1. 2. bis 28. 2. 2027): nein; 31 Tage Abstand (1. 1. bis 1. 2. 2027): ja. -/
theorem mehr_als_ein_monat_tage (von bis : Datum) (hv : von.gueltig = true) (hb : bis.gueltig = true)
    (hj : 2000 ≤ von.jahr) (hj' : 2000 ≤ bis.jahr) :
    (Datum.toTag bis < Datum.toTag von + 28 → mehrAlsEinMonat von bis = false) ∧
    (Datum.toTag von + 31 ≤ Datum.toTag bis → mehrAlsEinMonat von bis = true) := by
  obtain ⟨h28, h31⟩ := Datum.monatsfrist_laenge von hv hj
  obtain ⟨hg, -⟩ := Datum.plusMonate_klemmt von 1 hv
  have hpj : 2000 ≤ (Datum.plusMonate von 1).jahr := by simp only [Datum.plusMonate]; omega
  constructor
  · intro h
    have hl := Datum.lt_of_toTag_lt bis (Datum.plusMonate von 1) hb hg hpj (by omega)
    have := Datum.le_eq_false_of_lt _ _ hl
    simpa [mehrAlsEinMonat] using this
  · intro h
    refine Classical.byContradiction fun hc => ?_
    have hf : Datum.le (Datum.plusMonate von 1) bis = false := by simpa [mehrAlsEinMonat] using hc
    have hl : Datum.lt bis (Datum.plusMonate von 1) = true := by
      have a1 := Datum.le_iff_schluessel (Datum.plusMonate von 1) bis hg hb
      have a2 := Datum.lt_iff_schluessel bis (Datum.plusMonate von 1) hb hg
      have a3 : ¬ ((Datum.plusMonate von 1).schluessel ≤ bis.schluessel) := fun h' => by
        have := a1.2 h'
        simp_all
      exact a2.2 (by omega)
    have := Datum.toTag_lt bis _ hb hg hj' hl
    omega

example : mehrAlsEinMonat ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = true ∧ mehrAlsEinMonat ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = false ∧
    mehrAlsEinMonat ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ = false ∧ mehrAlsEinMonat ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    Datum.toTag ⟨2027, 3, 1⟩ = Datum.toTag ⟨2027, 2, 1⟩ + 28 ∧ Datum.toTag ⟨2027, 1, 31⟩ = Datum.toTag ⟨2027, 1, 1⟩ + 30 := by
  decide +kernel

/-! ## Haftung nach § 82 -/

/-- Ausgewiesen als Entfaltung von `haftungsbetragCent` (Subtraktion in `Nat`): Der Haftungsbetrag ist nie höher als die einzubehaltende Lohnsteuer, null genau dann, wenn alles abgeführt ist, und zusammen mit dem Abgeführten deckt er die
    einzubehaltende Lohnsteuer (soweit nicht mehr abgeführt als einzubehalten war). Beispiel: 10 000 einzubehalten, 4 000 abgeführt: 6 000. -/
theorem haftungsbetrag_gdw (e a : Nat) :
    haftungsbetragCent e a ≤ e ∧ (haftungsbetragCent e a = 0 ↔ e ≤ a) ∧ (a ≤ e → haftungsbetragCent e a + a = e) := by
  simp only [haftungsbetragCent]
  omega

/-- Der Haftungsbetrag wächst mit der einzubehaltenden und fällt mit der abgeführten Lohnsteuer. -/
theorem haftungsbetrag_mono (e e' a a' : Nat) (he : e ≤ e') (ha : a' ≤ a) :
    haftungsbetragCent e a ≤ haftungsbetragCent e' a' := by
  simp only [haftungsbetragCent]
  omega

example : haftungsbetragCent 10000 4000 = 6000 ∧ haftungsbetragCent 10000 4000 + 4000 = 10000 ∧
    haftungsbetragCent 10000 12000 = 0 ∧ haftungsbetragCent 10000 3999 ≤ haftungsbetragCent 10000 3998 := by decide

/-! ## Haftung des Auftraggebers bei Bauleistungen (§ 82a) -/

/-- Der Höchstbetrag wächst mit dem Werklohn (je Leistungsart), und bei Arbeitskräfteüberlassung ist er nie niedriger als bei Bauleistung (8 % gegen 5 %).
    Beispiel: 100 000 Cent: 5 000 gegen 8 000. -/
theorem hoechstbetrag_mono (w w' : Nat) (l : Leistung) (h : w ≤ w') :
    haftungsHoechstbetragCent w l ≤ haftungsHoechstbetragCent w' l ∧
    haftungsHoechstbetragCent w .bauleistung ≤ haftungsHoechstbetragCent w .arbeitskraefteueberlassung := by
  constructor
  · cases l <;> simp only [haftungsHoechstbetragCent] <;> omega
  · simp only [haftungsHoechstbetragCent]
    omega

/-- **Die Rundung ist scharf.** Das Abrunden auf ganze Cent (Lesart des Modells, der Text nennt keine Rundung) ändert den Höchstbetrag um weniger als einen Cent: Mit
    dem Prozentsatz `p` (5 oder 8) gilt `100 * betrag ≤ p * werklohn < 100 * betrag + 100`. Beispiel: 5 % von 19 Cent sind 0,95 Cent, im Modell 0 Cent; 8 % von
    1 250 Cent sind genau 100 Cent. -/
theorem hoechstbetrag_rundung_scharf (w : Nat) :
    (100 * haftungsHoechstbetragCent w .bauleistung ≤ 5 * w ∧ 5 * w < 100 * haftungsHoechstbetragCent w .bauleistung + 100) ∧
    (100 * haftungsHoechstbetragCent w .arbeitskraefteueberlassung ≤ 8 * w ∧
      8 * w < 100 * haftungsHoechstbetragCent w .arbeitskraefteueberlassung + 100) := by
  simp only [haftungsHoechstbetragCent]
  omega

example : haftungsHoechstbetragCent 100000 .bauleistung = 5000 ∧ haftungsHoechstbetragCent 100000 .arbeitskraefteueberlassung = 8000 ∧
    haftungsHoechstbetragCent 19999 .bauleistung ≤ haftungsHoechstbetragCent 20000 .bauleistung := by decide

example : haftungsHoechstbetragCent 19 .bauleistung = 0 ∧ haftungsHoechstbetragCent 20 .bauleistung = 1 ∧
    haftungsHoechstbetragCent 1250 .arbeitskraefteueberlassung = 100 ∧ haftungsHoechstbetragCent 1249 .arbeitskraefteueberlassung = 99 := by decide

/-- **Teilung des Werklohns.** Wird der geleistete Werklohn in zwei Teilleistungen gezahlt und je Teilleistung abgerundet, ist die Summe der beiden Höchstbeträge nie höher
    als der Höchstbetrag auf die Summe und um höchstens einen Cent niedriger (Lesart: der Text sagt nicht, ob je Teilleistung oder insgesamt gerundet wird; Abs 2 Satz 3
    rechnet jede Teilleistung als Leistung). Beispiel: 2 × 10 Cent bei 5 %: 0 + 0, zusammen 20 Cent: 1. -/
theorem hoechstbetrag_teilung (a b : Nat) (l : Leistung) :
    haftungsHoechstbetragCent a l + haftungsHoechstbetragCent b l ≤ haftungsHoechstbetragCent (a + b) l ∧
    haftungsHoechstbetragCent (a + b) l ≤ haftungsHoechstbetragCent a l + haftungsHoechstbetragCent b l + 1 := by
  cases l <;> simp only [haftungsHoechstbetragCent] <;> omega

example : haftungsHoechstbetragCent 10 .bauleistung + haftungsHoechstbetragCent 10 .bauleistung = 0 ∧
    haftungsHoechstbetragCent 20 .bauleistung = 1 ∧ haftungsHoechstbetragCent 50 .bauleistung + haftungsHoechstbetragCent 50 .bauleistung = 4 ∧
    haftungsHoechstbetragCent 100 .bauleistung = 5 := by decide

/-- Die Haftung ist nie höher als die Abgaben und nie höher als der Höchstbetrag, sie erreicht den kleineren von beiden, und sie wächst mit den Abgaben und dem Werklohn.
    Beispiel: Abgaben 3 000, Werklohn 100 000 (Höchstbetrag 5 000): 3 000; Abgaben 9 000: 5 000. -/
theorem abfuhr_haftung_hoechstens (w : Nat) (l : Leistung) (b b' w' : Nat) (hb : b ≤ b') (hw : w ≤ w') :
    haftungCent w l b ≤ b ∧ haftungCent w l b ≤ haftungsHoechstbetragCent w l ∧
    (b ≤ haftungsHoechstbetragCent w l → haftungCent w l b = b) ∧
    (haftungsHoechstbetragCent w l ≤ b → haftungCent w l b = haftungsHoechstbetragCent w l) ∧
    haftungCent w l b ≤ haftungCent w' l b' := by
  have hm := (hoechstbetrag_mono w w' l hw).1
  simp only [haftungCent] at *
  omega

example : haftungCent 100000 .bauleistung 3000 = 3000 ∧ haftungCent 100000 .bauleistung 9000 = 5000 ∧
    haftungCent 100000 .arbeitskraefteueberlassung 9000 = 8000 ∧ haftungCent 100000 .bauleistung 5000 = 5000 := by decide

/-- Nach unten abgeschlossen: Umfasst das Modell eine Abgabe mit Fälligkeit `f`, umfasst es auch jede früher fällige (Lesart des Ausgangsmoduls: Abs 2 nennt nur das Ende ‚bis zum 15. Tag nach Ablauf des
    Kalendermonats‘; ob lange vor der Zahlung fällige Rückstände erfasst sind, ist nicht geprüft). Beispiel: Werklohn im November 2026: Abgabe fällig am 15. 12. 2026 umfasst, am 16. 12. nicht. -/
theorem haftung_umfasst_abwaerts (j m : Nat) (f f' : Datum) (hle : Datum.le f' f = true) (h : haftungUmfasstAbgabe j m f = true) :
    haftungUmfasstAbgabe j m f' = true := by
  simp only [haftungUmfasstAbgabe, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle h ⊢
  omega

example : haftungUmfasstAbgabe 2026 11 ⟨2026, 12, 15⟩ = true ∧ haftungUmfasstAbgabe 2026 11 ⟨2026, 12, 16⟩ = false ∧
    haftungUmfasstAbgabe 2026 11 ⟨2026, 12, 1⟩ = true := by decide

/-- **Die Haftung entfällt oder nicht: nie ein feststehendes Nein.** Der Text nennt zwei Gründe (HFU-Liste, Überweisung des Haftungsbetrags gleichzeitig an das
    Dienstleistungszentrum). Die Haftung selbst ordnet Abs 1 an; die Funktion des Ausgangsmoduls prüft nur die Ausnahmen und gibt `ja`, wenn einer der Gründe feststeht, sonst `offen`, nie `nein`.
    Abs 3 erklärt außerdem die beiden letzten Sätze des § 67a Abs 3 ASVG für entsprechend anwendbar; sie sind hier nicht gelesen.
    Beispiel: ein Cent zu wenig überwiesen: `offen`. -/
theorem haftung_entfaellt_gdw (hfu : Bool) (ue w : Nat) (l : Leistung) (g d : Bool) :
    (haftungEntfaellt hfu ue w l g d = .ja ↔ (hfu = true ∨ (ue = haftungsbetragZ2Cent w l ∧ g = true ∧ d = true))) ∧
    haftungEntfaellt hfu ue w l g d ≠ .nein := by
  unfold haftungEntfaellt
  by_cases h1 : hfu = true
  · simp [h1]
  · have h1' : hfu = false := by simpa using h1
    by_cases h2 : ue = haftungsbetragZ2Cent w l <;> cases g <;> cases d <;> simp [h1', h2]

example : haftungEntfaellt false 4999 100000 .bauleistung true true = .offen ∧ haftungEntfaellt false 5000 100000 .bauleistung true true = .ja := by decide

/-- Zum Teil ausgewiesen als Entfaltung von `haftungGeltendMachbar` (`ja`-Teil); der Teil ‚nie ein feststehendes Nein‘ ist die Aussage: Auch die Geltendmachung liefert nie ein feststehendes Nein: `ja` genau dann, wenn die Exekution erfolglos war oder ein Insolvenztatbestand vorliegt, sonst `offen`.
    Beispiel: weder Exekution noch Insolvenztatbestand: `offen`. -/
theorem haftung_geltend_machbar_gdw (e i : Bool) :
    (haftungGeltendMachbar e i = .ja ↔ (e = true ∨ i = true)) ∧ haftungGeltendMachbar e i ≠ .nein := by
  cases e <;> cases i <;> simp [haftungGeltendMachbar]

example : haftungGeltendMachbar false false = .offen ∧ haftungGeltendMachbar true false = .ja := by decide

/-- Ausgewiesen als Entfaltung von `schuldNachHaftungsbetragCent`: Die Schuld des beauftragten Unternehmens sinkt durch den Haftungsbetrag nie unter null und nie über die bisherige Schuld; sie ist null genau dann, wenn der
    Haftungsbetrag die Schuld deckt (Annahme des Modells: Minderung um den Betrag, `schuldNachHaftungsbetragCent`). -/
theorem schuld_nach_haftungsbetrag (s h : Nat) :
    schuldNachHaftungsbetragCent s h ≤ s ∧ (schuldNachHaftungsbetragCent s h = 0 ↔ s ≤ h) ∧
    (h ≤ s → schuldNachHaftungsbetragCent s h + h = s) := by
  simp only [schuldNachHaftungsbetragCent]
  omega

example : schuldNachHaftungsbetragCent 10000 5000 + 5000 = 10000 ∧ schuldNachHaftungsbetragCent 3000 5000 = 0 := by decide

/-- **Die Aufteilung der Haftungsbeträge verliert keinen Cent.** Liefert sie ein Ergebnis, ist die Summe der beiden Anteile gleich dem eingelangten Betrag. Das Ergebnis fehlt
    (`none`) genau in den Fällen, in denen der Text nichts sagt: Verrechnungsweisung bei fehlenden ASVG-Pflichten (Abs 5 Z 3 und Weisung treffen zusammen) oder Weisung, deren Summe vom
    Betrag abweicht.
    Beispiel: 1 001 Cent ohne Weisung: 800 und 201; Weisung 300 und 600 bei 1 000: kein Ergebnis. -/
theorem aufteilung_erhaelt_betrag (b : Nat) (w : Option (Nat × Nat)) (k : Bool) (x y : Nat)
    (h : aufteilung b w k = some (x, y)) : x + y = b := by
  unfold aufteilung at h
  cases k <;> cases w <;> simp at h
  · omega
  · rename_i p
    obtain ⟨a, l⟩ := p
    by_cases hs : a + l = b <;> simp [hs] at h
    omega
  · omega

/-- Ausgewiesen als Entfaltung von `aufteilung`: Das Ergebnis fehlt genau dann, wenn eine Verrechnungsweisung mit fehlenden ASVG-Pflichten zusammentrifft oder ihre Summe vom Betrag abweicht. -/
theorem aufteilung_none_gdw (b : Nat) (w : Option (Nat × Nat)) (k : Bool) :
    aufteilung b w k = none ↔
      (k = true ∧ w.isSome = true) ∨ (k = false ∧ ∃ a l, w = some (a, l) ∧ a + l ≠ b) := by
  unfold aufteilung
  cases k <;> cases w <;> simp
  · rename_i p
    obtain ⟨a, l⟩ := p
    by_cases hs : a + l = b
    · simp [hs]
    · simp only [hs]
      simp
      exact ⟨a, l, ⟨rfl, rfl⟩, hs⟩

/-- Ohne Weisung und mit ASVG-Pflichten geht der Rest der Abrundung an die Lohnsteuer: Der ASVG-Anteil ist höchstens 80 % (um höchstens 0,8 Cent abgerundet:
    `5 * a ≤ 4 * b ≤ 5 * a + 4`), der Lohnsteueranteil mindestens 20 % (`b ≤ 5 * l`). Beispiel: 1 001 Cent: 800 für ASVG, 201 für die Lohnsteuer (20,08 %). -/
theorem aufteilung_lohnsteueranteil (b : Nat) :
    ∃ a l, aufteilung b none false = some (a, l) ∧ 5 * a ≤ 4 * b ∧ 4 * b ≤ 5 * a + 4 ∧ b ≤ 5 * l := by
  refine ⟨b * 80 / 100, b - b * 80 / 100, by simp [aufteilung], ?_⟩
  omega

example : aufteilung 1001 none false = some (800, 201) ∧ aufteilung 1000 (some (300, 600)) false = none ∧
    aufteilung 1000 none true = some (0, 1000) ∧ aufteilung 1000 (some (300, 700)) true = none := by decide

/-- Ausgewiesen als Entfaltung von `verrechnung`, aber mit der Aussage über den Cent: **Die Verrechnung verliert keinen Cent.** Der auf fällige Lohnabgaben verrechnete Teil und der Rest ergeben zusammen den Haftungsbetrag; der erste Teil ist nie höher als die fälligen
    Lohnabgaben; der Rest ist null genau dann, wenn die fälligen Lohnabgaben den Haftungsbetrag decken. Beispiel: 5 000 gegen 3 000 fällige: 3 000 und 2 000. -/
theorem lohnabgaben_verrechnung_summe (h f : Nat) :
    (verrechnung h f).1 + (verrechnung h f).2 = h ∧ (verrechnung h f).1 ≤ f ∧ ((verrechnung h f).2 = 0 ↔ h ≤ f) := by
  simp only [verrechnung]
  omega

example : verrechnung 5000 3000 = (3000, 2000) ∧ verrechnung 5000 5000 = (5000, 0) ∧ verrechnung 5000 4999 = (4999, 1) := by decide

end AustrianLawLean.EStG.AbfuhrHaftungAllaussagen
