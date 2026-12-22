import AustrianLawLean.EStG.KapitalertragsteuerAbfuhr

/-!
# Abfuhr der Kapitalertragsteuer (§ 96 EStG 1988): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.KapitalertragsteuerAbfuhr` für **alle** gültigen Tage der Einbehaltung ab 2000 und alle Beträge, wo das Ausgangsmodul einzelne
Werte mit `decide` prüft. Es ändert keine Definition. Wortlaut, Dokumentnummer (§ 96: `NOR40254918`) und Fassungsdatum (geltende Fassung 15. Dezember 2026) stehen im Kopf von
`EStG.KapitalertragsteuerAbfuhr`; neue wörtliche Zitate enthält dieses Modul nicht.

Alle Sätze gelten für das **Modell**: Die Termine sind die rechnerischen Kalendertage des Textes (ohne Verschiebung über Samstag, Sonntag oder Feiertag; § 96 sagt dazu nichts, siehe
„Wortlautfragen“ im Ausgangsmodul), und die Rundung der Jahressteuer und der Vorauszahlung nach unten ist eine Annahme des Ausgangsmoduls.

## Rechtsprechung

Keine eigene Abfrage: Das Ausgangsmodul nennt zu § 96 nur OGH RS0076083 (Finanzstrafrecht, nicht Teil dieser Sätze). Alle Sätze dieses Moduls sind Eigenschaften des Modells, keine
Rechtsprechungssätze.

## Befunde

* **Abfuhr nach lit d und Z 2: Der Termin hängt nur vom Monat der Einbehaltung ab, ist immer ein 15. und liegt 43 bis 76 Tage nach der Einbehaltung
  (`termin_litd_fuenfzehnter`, `termin_litd_tage`, `termin_litd_tage_scharf`):** Für jeden gültigen Tag ab 2000 ist der Termin der 15. des übernächsten Monats; die Schranken 43 (Einbehaltung am
  31. Jänner 2027) und 76 Tage (am 1. Dezember 2026) werden erreicht. Die Abfuhr ist also nie früher als sechs Wochen und einen Tag nach der Einbehaltung fällig.
* **lit d ist für jeden Monat genau einen Monat später als § 101 Abs 1 (`termin_litd_ein_monat_nach_101`):** Der Satz `lit_d_einen_monat_nach_101` des Ausgangsmoduls zeigt das an zwei Monaten;
  hier gilt es für jeden Monat und jedes Jahr, einschließlich Dezember und November (Jahreswechsel).
* **Kein früheres Zufließen führt zu einem späteren Termin (`termin_mono`):** Für jede Ertragsart mit einem einzelnen Termin ist der Termin in der Zeit der Einbehaltung bzw. des Zufließens nicht fallend
  (gleich ist möglich: alle Tage eines Monats haben bei lit d denselben Termin).
* **Eine Woche (lit a) sind sieben Tage (`termin_lita_sieben_tage`), lit c und Z 3 liegen 46 bis 411 Tage nach der Einbehaltung (`termin_jahresende_tage`, `termin_jahresende_tage_scharf`):**
  Einbehaltung am 31. Dezember: 46 Tage; am 1. Jänner eines Schaltjahres: 411 Tage.
* **Vorauszahlung und Rest (Lesart: Rundung der Vorauszahlung nach unten) (`vorauszahlung_plus_rest`, `rest_positiv`, `vorauszahlung_rest_mono`; ausgewiesen: Entfaltung der Definitionen, der Rest ist Lesart):**
  Vorauszahlung und Rest ergeben genau die Jahressteuer; der Rest ist ein Zehntel der Jahressteuer, aufgerundet auf ganze Cent (Folge der Abrundung der Vorauszahlung); bei positiver Jahressteuer
  bleibt immer ein Rest für den 30. September des Folgejahres. Beide Teile wachsen mit der Jahressteuer nie fallend. Der Rest als Rechengröße ist eine Lesart dieses Moduls (`restzahlung`).
* **Die Schätzung der Jahressteuer (Lesart des Ausgangsmoduls) wächst in jedem der drei Werte nie fallend (`jahressteuer_mono`)** und der um 15 Prozent erhöhte Zinsaufwand ist der Zinsaufwand plus 15 Prozent davon, abgerundet
  (`aufschlag_gleich`, ausgewiesen: folgt aus der Definition). Die Verknüpfung der drei Werte ist eine Lesart des Ausgangsmoduls; der Satz gilt für diese Lesart.
* **Die Termine der Vorauszahlung liegen in jedem Jahr nach den Stichtagen des Zinssatzes und des Zinsaufwands (der Bestand hat keinen Stichtag) und vor dem Restbetrag (`stichtage_vor_vorauszahlung`).**
* **Anmeldung (`anmeldung_ohne_maengel_gdw`, `anmeldung_maengel_einzeln`; ausgewiesen: Wiedergaben der Definition):** Die Anmeldung hat keinen Mangel genau dann, wenn sie elektronisch und rechtzeitig übermittelt ist und
  entweder ein Steuerabzug vorzunehmen war oder das Unterbleiben begründet ist; der Mangel ‚Begründung fehlt‘ besteht genau dann, wenn weder abgezogen noch begründet ist.
* **Bescheinigung (`bescheinigungspflicht_entfaellt_gdw`):** Die Pflicht entfällt genau dann, wenn beide Voraussetzungen vorliegen (alle vier Fälle der beiden Eingaben, ausgewiesen:
  das Ausgangsmodul prüft sie als `decide`-Beispiel).

**Annahmen:** Beträge in ganzen Cent; Tage ab 2000 (die Tageszählung `Datum.toTag` ist ab 2000 definiert); die Termine ohne Verschiebung auf einen Werktag.

## Mutationstest

Von Hand (die Sätze des Ausgangsmoduls zuvor entfernt, damit nur die Sätze dieses Moduls töten können): 14 Mutanten der Definitionen von `abfuhrTermin`, `vorauszahlung`,
`erhoehterZinsaufwand`, `anmeldungMaengel`, `bescheinigungspflicht`, `vorauszahlungTermin`; 13 getötet, einer (Termin der Vorauszahlung am 31. statt am 15. Dezember)
überlebte und wird nun von `stichtage_vor_vorauszahlung` getötet. `tools/mutiere.py` zählt mit den Sätzen des Ausgangsmoduls zusammen (111 Mutanten, alle gültigen getötet), sagt also über die Sätze dieses Moduls nichts.

## Nicht modelliert

Wie im Ausgangsmodul `EStG.KapitalertragsteuerAbfuhr`; dieses Modul fügt keine Bestimmung hinzu. Die Sätze über die Termine folgen aus den dort mit `@key` bezeichneten Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 96 EStG 1988 (Allaussagen zu Abfuhrterminen, Vorauszahlung, Anmeldung) | `termin_litd_tage`, `termin_litd_ein_monat_nach_101`, `termin_mono`, `vorauszahlung_plus_rest`

namespace AustrianLawLean.EStG.KapitalertragsteuerAbfuhr

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-! ## Termine -/

/-- **Satz (lit a, ausgewiesen: folgt aus der Definition):** Für jeden Tag des Zufließens ist der Termin genau sieben Tage danach (eine Woche; Lesart des Ausgangsmoduls: Fristbeginn am Tag
    des Zufließens, Ende am Tag derselben Benennung). -/
theorem termin_lita_sieben_tage (d : Datum) :
    ∃ t, abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter d = some t ∧ toTag t = toTag d + 7 :=
  ⟨d.plusTage 7, rfl, toTag_plusTage d 7⟩

/-- **Beispiel zu `termin_lita_sieben_tage`:** Zufließen am 10. März 2027 ergibt den 17. März 2027, sieben Tage später. -/
example : ∃ t, abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter ⟨2027, 3, 10⟩ = some t ∧ t = ⟨2027, 3, 17⟩ :=
  ⟨_, rfl, by decide +kernel⟩

/-- Hilfssatz: Der 15. eines Monats ist in jedem Monat ein gültiger Tag. -/
theorem fuenfzehnter_gueltig (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    (⟨j, m, 15⟩ : Datum).gueltig = true := by
  have := tageImMonat_28_31 j m h1 h2
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- **Satz (lit d und Z 2: immer ein 15., der des übernächsten Monats):** Für jeden gültigen Tag der Einbehaltung ist der Termin ein gültiger Tag mit der Tagesnummer 15, und sein Monatsindex
    (`12 * Jahr + Monat`) liegt zwei über dem der Einbehaltung. Er hängt also nur vom Monat der Einbehaltung ab, nicht vom Tag. -/
theorem termin_litd_fuenfzehnter (d : Datum) (hd : d.gueltig = true) :
    ∃ t, abfuhrTermin .uebrigeUeberlassung d = some t ∧ t.gueltig = true ∧ t.tag = 15 ∧
      12 * t.jahr + t.monat = 12 * d.jahr + d.monat + 2 := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, _⟩, _⟩ := hd'
  refine ⟨plusMonate ⟨d.jahr, d.monat, 15⟩ 2, rfl, (plusMonate_klemmt _ 2 (fuenfzehnter_gueltig _ _ h1 h2)).1, ?_, ?_⟩
  · have hk := tageImMonat_28_31 (d.jahr + (d.monat - 1 + 2) / 12) ((d.monat - 1 + 2) % 12 + 1) (by omega) (by omega)
    simp only [plusMonate]
    omega
  · simp only [plusMonate]
    omega

/-- **Satz (Z 2 ist wie lit d, ausgewiesen: folgt aus der Definition):** Für Derivate und Wertsteigerungen gilt derselbe Termin wie für lit d. -/
theorem termin_z2_wie_litd (d : Datum) : abfuhrTermin .wertsteigerungDerivate d = abfuhrTermin .uebrigeUeberlassung d := rfl

/-- **Satz (lit d liegt für jeden Monat einen Monat nach § 101 Abs 1):** Für jeden Monat `m` (1 bis 12) und jedes Jahr und jeden Tag der Einbehaltung ist der Termin nach lit d der 15. des Monats, den
    `Abzugsteuer.abfuhrMonat` ein zweites Mal anwendet: Wo § 101 Abs 1 den 15. des Folgemonats nennt, nennt § 96 Abs 1 Z 1 lit d den 15. des Monats danach. Das gilt auch beim Jahreswechsel (November, Dezember). -/
theorem termin_litd_ein_monat_nach_101 (j m t : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    abfuhrTermin .uebrigeUeberlassung ⟨j, m, t⟩ =
      some ⟨(AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat (AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat j m).1
          (AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat j m).2).1,
        (AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat (AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat j m).1
          (AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat j m).2).2, 15⟩ := by
  have hk := tageImMonat_28_31 (j + (m - 1 + 2) / 12) ((m - 1 + 2) % 12 + 1) (by omega) (by omega)
  simp only [abfuhrTermin, plusMonate, AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat, Option.some.injEq, Datum.mk.injEq]
  have hmin : min 15 (tageImMonat (j + (m - 1 + 2) / 12) ((m - 1 + 2) % 12 + 1)) = 15 := by omega
  rw [hmin]
  by_cases h12 : m = 12
  · subst h12; simp
  · by_cases h11 : m = 11
    · subst h11; simp
    · have h3 : m + 1 ≠ 12 := by omega
      simp only [h12, h3, ite_false]
      refine ⟨by omega, by omega, trivial⟩

/-- **Beispiel zu `termin_litd_ein_monat_nach_101`:** Einbehaltung am 20. November 2026: § 101 Abs 1 nennt den 15. Dezember 2026, lit d den 15. Jänner 2027. -/
example : abfuhrTermin .uebrigeUeberlassung ⟨2026, 11, 20⟩ = some ⟨2027, 1, 15⟩ := by decide +kernel

/-- **Satz (lit d: 43 bis 76 Tage nach der Einbehaltung):** Für jeden gültigen Tag der Einbehaltung ab 2000 liegt der Termin nach lit d (und Z 2) mindestens 43 und höchstens 76 Tage nach diesem Tag. -/
theorem termin_litd_tage (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    ∃ t, abfuhrTermin .uebrigeUeberlassung d = some t ∧ toTag d + 43 ≤ toTag t ∧ toTag t ≤ toTag d + 76 := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, _⟩ := hd'
  have hg := fuenfzehnter_gueltig d.jahr d.monat h1 h2
  have hl := monate_laenge ⟨d.jahr, d.monat, 15⟩ 2 hg h2000
  have h31 := tag_le_31 d hd
  refine ⟨plusMonate ⟨d.jahr, d.monat, 15⟩ 2, rfl, ?_⟩
  simp only [monateUntergrenze, monateObergrenze, monateUntergrenzeRest, monateObergrenzeRest, toTag] at hl ⊢
  omega

/-- **Beide Schranken von `termin_litd_tage` werden erreicht:** Einbehaltung am 31. Jänner 2027: Termin 15. März 2027, 43 Tage; am 1. Dezember 2026: Termin 15. Februar 2027, 76 Tage. -/
theorem termin_litd_tage_scharf :
    (∃ t, abfuhrTermin .uebrigeUeberlassung ⟨2027, 1, 31⟩ = some t ∧ toTag t = toTag ⟨2027, 1, 31⟩ + 43) ∧
    (∃ t, abfuhrTermin .uebrigeUeberlassung ⟨2026, 12, 1⟩ = some t ∧ toTag t = toTag ⟨2026, 12, 1⟩ + 76) := by
  refine ⟨⟨⟨2027, 3, 15⟩, rfl, ?_⟩, ⟨⟨2027, 2, 15⟩, rfl, ?_⟩⟩ <;> decide +kernel

/-- **Satz (lit c und Z 3: 46 bis 411 Tage nach der Einbehaltung):** Für jeden gültigen Tag der Einbehaltung ab 2000 liegt der Termin mindestens 46 und
    höchstens 411 Tage nach diesem Tag. Dass er der 15. Februar des Folgejahres ist, folgt aus der Definition; die Aussage nennt nur die Schranken. -/
theorem termin_jahresende_tage (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (∃ t, abfuhrTermin .zinsenBeschraenkt d = some t ∧ toTag d + 46 ≤ toTag t ∧ toTag t ≤ toTag d + 411) ∧
    (∃ t, abfuhrTermin .krypto d = some t ∧ toTag d + 46 ≤ toTag t ∧ toTag t ≤ toTag d + 411) := by
  have hi := tageImJahr_le d hd
  have hs := tageVorJahr_succ d.jahr h2000
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, _⟩, h3⟩, _⟩ := hd'
  have hm : 0 ≤ tageVorMonat d.jahr d.monat := Nat.zero_le _
  have h2 : tageVorMonat (d.jahr + 1) 2 = 31 := by simp [tageVorMonat]
  refine ⟨⟨⟨d.jahr + 1, 2, 15⟩, rfl, ?_⟩, ⟨⟨d.jahr + 1, 2, 15⟩, rfl, ?_⟩⟩ <;>
    (simp only [toTag, h2]
     by_cases hsj : schaltjahr d.jahr = true
     · simp only [hsj, ite_true] at hs hi; omega
     · simp only [hsj, ite_false, Bool.false_eq_true] at hs hi; omega)

/-- **Beide Schranken von `termin_jahresende_tage` werden erreicht:** Einbehaltung am 31. Dezember 2026: 46 Tage bis 15. Februar 2027; am 1. Jänner 2028 (ein Schaltjahr): 411 Tage bis zum 15. Februar 2029. -/
theorem termin_jahresende_tage_scharf :
    (∃ t, abfuhrTermin .zinsenBeschraenkt ⟨2026, 12, 31⟩ = some t ∧ toTag t = toTag ⟨2026, 12, 31⟩ + 46) ∧
    (∃ t, abfuhrTermin .krypto ⟨2028, 1, 1⟩ = some t ∧ toTag t = toTag ⟨2028, 1, 1⟩ + 411) := by
  refine ⟨⟨⟨2027, 2, 15⟩, rfl, ?_⟩, ⟨⟨2029, 2, 15⟩, rfl, ?_⟩⟩ <;> decide +kernel

/-- Hilfssatz: Liegt `a` nicht nach `b` (beide gültig, `a` ab 2000), so liegt die Tageszahl von `a` nicht über der von `b`. -/
theorem toTag_mono_le (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (h2000 : 2000 ≤ a.jahr)
    (hle : a.le b = true) : toTag a ≤ toTag b := by
  by_cases heq : a = b
  · rw [heq]; exact Nat.le_refl _
  · have hlt : a.lt b = true := by
      obtain ⟨j, m, t⟩ := a
      obtain ⟨j', m', t'⟩ := b
      simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle ⊢
      have : ¬ (j = j' ∧ m = m' ∧ t = t') := fun ⟨h1, h2, h3⟩ => heq (by subst h1 h2 h3; rfl)
      omega
    exact Nat.le_of_lt (toTag_lt a b ha hb h2000 hlt)

/-- **Satz (Monotonie der Termine):** Für jede Ertragsart mit einem einzelnen Termin gilt: Liegt der Tag der Einbehaltung (bei lit a: des Zufließens) von `a` nicht nach dem von `b`
    (beide gültig, ab 2000), so liegt auch der Termin von `a` nicht nach dem von `b`. Gleich sein können die Termine (alle Tage eines Monats bei lit d). -/
theorem termin_mono (e : Ertragsart) (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h2000 : 2000 ≤ a.jahr) (hle : a.le b = true) (ta tb : Datum)
    (hta : abfuhrTermin e a = some ta) (htb : abfuhrTermin e b = some tb) : toTag ta ≤ toTag tb := by
  have hab := hle
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hab
  have hja : a.jahr ≤ b.jahr := by omega
  have ha' := ha
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
  have hmono : ∀ e', (e' = .zinsenBeschraenkt ∨ e' = .krypto) → abfuhrTermin e' a = some ta →
      abfuhrTermin e' b = some tb → toTag ta ≤ toTag tb := by
    intro e' he hta htb
    have : ta = ⟨a.jahr + 1, 2, 15⟩ ∧ tb = ⟨b.jahr + 1, 2, 15⟩ := by
      rcases he with rfl | rfl <;> simp only [abfuhrTermin, Option.some.injEq] at hta htb <;> exact ⟨hta.symm, htb.symm⟩
    obtain ⟨rfl, rfl⟩ := this
    have := tageVorJahr_mono (a.jahr + 1) (b.jahr + 1) (by omega) (by omega)
    have e2 : ∀ y, tageVorMonat y 2 = 31 := by intro y; simp [tageVorMonat]
    simp only [toTag, e2]
    omega
  cases e with
  | zinsenKreditinstitut => simp [abfuhrTermin] at hta
  | ueberlassungSchuldnerAbzugsverpflichteter =>
    simp only [abfuhrTermin, Option.some.injEq] at hta htb
    subst hta htb
    simp only [toTag_plusTage]
    have := toTag_mono_le a b ha hb h2000 hle
    omega
  | zinsenBeschraenkt => exact hmono _ (Or.inl rfl) hta htb
  | krypto => exact hmono _ (Or.inr rfl) hta htb
  | uebrigeUeberlassung =>
    simp only [abfuhrTermin, Option.some.injEq] at hta htb
    subst hta htb
    exact plusMonate_mono ⟨a.jahr, a.monat, 15⟩ ⟨b.jahr, b.monat, 15⟩ 2
      (fuenfzehnter_gueltig _ _ ha'.1.1.1 ha'.1.1.2) (fuenfzehnter_gueltig _ _ hb'.1.1.1 hb'.1.1.2) h2000
      (by simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]; omega)
  | wertsteigerungDerivate =>
    simp only [abfuhrTermin, Option.some.injEq] at hta htb
    subst hta htb
    exact plusMonate_mono ⟨a.jahr, a.monat, 15⟩ ⟨b.jahr, b.monat, 15⟩ 2
      (fuenfzehnter_gueltig _ _ ha'.1.1.1 ha'.1.1.2) (fuenfzehnter_gueltig _ _ hb'.1.1.1 hb'.1.1.2) h2000
      (by simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]; omega)

/-- **Beispiel zu `termin_mono`:** Zufließen am 28. Februar und am 1. März 2027 (lit a): die Termine sind der 7. und der 8. März 2027. -/
example : abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter ⟨2027, 2, 28⟩ = some ⟨2027, 3, 7⟩ ∧
    abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter ⟨2027, 3, 1⟩ = some ⟨2027, 3, 8⟩ := by decide +kernel

/-! ## Vorauszahlung und Rest -/

/-- Lesart zu § 96 Abs 1 Z 1 lit b Schlussteil Satz 2: Der Rest ist die Jahressteuer ohne die (abgerundete) Vorauszahlung, in ganzen Cent. Das Ausgangsmodul
    nennt den Rest nicht; der Text sagt nur „die restliche Kapitalertragsteuer“. -/
def restzahlung (jahressteuer : Nat) : Nat := jahressteuer - vorauszahlung jahressteuer

/-- **Satz (Vorauszahlung und Rest ergeben die Jahressteuer; Rest = Zehntel aufgerundet; ausgewiesen: Entfaltung der Definitionen, der Rest ist Lesart):** Für jede Jahressteuer ist Vorauszahlung plus Rest gleich der Jahressteuer,
    und der Rest ist ein Zehntel der Jahressteuer, aufgerundet. -/
theorem vorauszahlung_plus_rest (s : Nat) : vorauszahlung s + restzahlung s = s ∧ restzahlung s = (s + 9) / 10 := by
  unfold restzahlung vorauszahlung
  omega

/-- **Satz (bei positiver Jahressteuer bleibt ein Rest; ausgewiesen: Entfaltung, Lesart):** Ist die Jahressteuer positiv, ist die Vorauszahlung kleiner als die Jahressteuer und der Rest mindestens ein Cent
    (Lesart: Rundung der Vorauszahlung nach unten). -/
theorem rest_positiv (s : Nat) (h : 0 < s) : vorauszahlung s < s ∧ 1 ≤ restzahlung s := by
  unfold restzahlung vorauszahlung
  omega

/-- **Satz (Monotonie, ausgewiesen: Entfaltung):** Vorauszahlung und Rest wachsen mit der Jahressteuer nicht fallend. -/
theorem vorauszahlung_rest_mono (s s' : Nat) (h : s ≤ s') :
    vorauszahlung s ≤ vorauszahlung s' ∧ restzahlung s ≤ restzahlung s' := by
  unfold restzahlung vorauszahlung
  omega

/-- **Beispiel zu `vorauszahlung_plus_rest`:** Bei einer Jahressteuer von 787,50 Euro sind es 708,75 Euro Vorauszahlung und 78,75 Euro Rest; bei einem Cent ist die Vorauszahlung 0 und der Rest ein Cent. -/
example : vorauszahlung 78750 = 70875 ∧ restzahlung 78750 = 7875 ∧ vorauszahlung 1 = 0 ∧ restzahlung 1 = 1 := by decide

/-- **Satz (Zinsaufschlag, ausgewiesen: folgt aus der Definition):** Der um 15 % erhöhte Zinsaufwand ist der Zinsaufwand plus 15 Prozent davon, abgerundet; er ist nie kleiner als der Zinsaufwand. -/
theorem aufschlag_gleich (a : Nat) : erhoehterZinsaufwand a = a + a * 15 / 100 ∧ a ≤ erhoehterZinsaufwand a := by
  unfold erhoehterZinsaufwand
  omega

/-- **Satz (Monotonie der Jahressteuer-Lesart):** Die Schätzung `jahressteuerSchaetzung` (Lesart des Ausgangsmoduls) wächst in Bestand, Zinssatz und Zinsaufwand je nicht fallend. -/
theorem jahressteuer_mono (b b' z z' a a' : Nat) (hb : b ≤ b') (hz : z ≤ z') (ha : a ≤ a') :
    jahressteuerSchaetzung b z a ≤ jahressteuerSchaetzung b' z' a' := by
  unfold jahressteuerSchaetzung erhoehterZinsaufwand
  have h1 : b * z / 10000 ≤ b' * z' / 10000 := Nat.div_le_div_right (Nat.mul_le_mul hb hz)
  have h2 : a * 115 / 100 ≤ a' * 115 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right 115 ha)
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 25 (Nat.add_le_add h1 h2))

/-- **Beispiel zu `jahressteuer_mono`:** Mehr Bestand (100 000 gegen 200 000 Euro bei 2 %) ergibt nicht weniger Jahressteuer. -/
example : jahressteuerSchaetzung 10000000 200 100000 ≤ jahressteuerSchaetzung 20000000 200 100000 := by decide

/-- **Satz (Reihenfolge der Termine, für jedes Jahr):** In jedem Kalenderjahr liegen der Stichtag des Zinsaufwands (30. Oktober) und der des Zinssatzes (1. Dezember) vor dem Termin der
    Vorauszahlung (15. Dezember), und der Termin des Rests (30. September des Folgejahres) liegt nach ihm. Die Konjunkte über die Daten sind ausgewiesen (Konstantenrechnung): der erste Vergleich je Zeile hängt zusätzlich an `stichtag`, der letzte an `restzahlungTermin`. -/
theorem stichtage_vor_vorauszahlung (j : Nat) :
    (∃ t, stichtag j .zinsaufwand = some t ∧ t.lt (vorauszahlungTermin j) = true) ∧
    (∃ t, stichtag j .zinssatz = some t ∧ t.lt (vorauszahlungTermin j) = true) ∧
    (vorauszahlungTermin j).lt (restzahlungTermin j) = true ∧ vorauszahlungTermin j = ⟨j, 12, 15⟩ := by
  refine ⟨⟨_, rfl, ?_⟩, ⟨_, rfl, ?_⟩, ?_, rfl⟩ <;> simp [Datum.lt, vorauszahlungTermin, restzahlungTermin]

/-! ## Anmeldung und Bescheinigung -/

/-- **Satz (Anmeldung ohne Mangel genau dann, wenn alles erfüllt ist):** Die Mängelliste ist leer genau dann, wenn die Anmeldung elektronisch übermittelt wurde, nicht nach der
    Frist eingereicht wurde und entweder ein Steuerabzug vorzunehmen war oder das Unterbleiben begründet ist. -/
theorem anmeldung_ohne_maengel_gdw (el : Bool) (eingereicht frist : Datum) (abzug begruendet : Bool) :
    anmeldungMaengel el eingereicht frist abzug begruendet = [] ↔
      (el = true ∧ eingereicht.le frist = true ∧ (abzug = true ∨ begruendet = true)) := by
  unfold anmeldungMaengel
  cases el <;> cases abzug <;> cases begruendet <;> cases h : eingereicht.le frist <;> simp

/-- **Satz (jeder Mangel einzeln):** `begruendungFehlt` steht in der Liste genau dann, wenn weder abgezogen noch begründet ist; `verspaetet` genau dann, wenn die Einreichung nach der Frist liegt;
    `nichtElektronisch` genau dann, wenn nicht elektronisch übermittelt wurde. -/
theorem anmeldung_maengel_einzeln (el : Bool) (eingereicht frist : Datum) (abzug begruendet : Bool) :
    (Mangel.begruendungFehlt ∈ anmeldungMaengel el eingereicht frist abzug begruendet ↔ (abzug = false ∧ begruendet = false)) ∧
    (Mangel.verspaetet ∈ anmeldungMaengel el eingereicht frist abzug begruendet ↔ eingereicht.le frist = false) ∧
    (Mangel.nichtElektronisch ∈ anmeldungMaengel el eingereicht frist abzug begruendet ↔ el = false) := by
  unfold anmeldungMaengel
  cases el <;> cases abzug <;> cases begruendet <;> cases h : eingereicht.le frist <;> simp

/-- **Satz (Bescheinigung entfällt genau dann, wenn beides vorliegt, ausgewiesen):** Für alle vier Belegungen der beiden Eingaben: keine Pflicht genau dann, wenn ein Kreditinstitut
    für Rechnung zahlt und eine gleichartige Bestätigung erteilt wird. -/
theorem bescheinigungspflicht_entfaellt_gdw (k b : Bool) : bescheinigungspflicht k b = false ↔ (k = true ∧ b = true) := by
  cases k <;> cases b <;> simp [bescheinigungspflicht]

end AustrianLawLean.EStG.KapitalertragsteuerAbfuhr
