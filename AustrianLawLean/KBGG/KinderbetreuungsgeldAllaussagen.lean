import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Kinderbetreuungsgeld (KBGG): Konto, Partnerschaftsbonus, einkommensabhängiger Tagesbetrag und Ruhen für alle Eingaben

Fassung: wie `AustrianLawLean.KBGG.Kinderbetreuungsgeld` (RIS, geltende Fassung am 4. Dezember 2026; § 3 `NOR40269655`,
§ 5 `NOR40182277`, § 5b `NOR40255886`, § 6 `NOR40272467`, § 24a `NOR40269656`, § 24d `NOR40269657`, § 51 `NOR40280964`).
Dieses Modul ändert keine Definition; es beweist für alle Eingaben (Abschnitte Rundung, Höchstdauer, Bonus,
Tagesbetrag, Ruhen), was dort nur an einzelnen Werten mit `decide` geprüft ist, und bindet die Zahlen des Gesetzes an
beiden Seiten ihrer Grenze mit Beispielen (`zahlen_des_gesetzes`, `konto_dauer_grenzen`, `konto_max_raender`,
`bezug_grenzen`, `einkuenfte_grenzen`; das sind `decide`-Beispiele, keine Allaussagen). Beim Bezugsplan (`bezug_grenzen`) sind die 91 unübertragbaren Tage und die Verknüpfung von Blöcken und Tagen nicht modelliert. Das Modell rechnet nur § 24a Abs 1
Z 1 (Wochengeldbezieherin), nicht Z 2 bis 5.

Quellen (wörtlich wie im Kopf von `Kinderbetreuungsgeld`):
* **§ 5b Satz 1 und 2 KBGG:** „Haben die Eltern das Kinderbetreuungsgeld für dasselbe Kind zu annähernd gleichen Teilen,
  mindestens jedoch im Ausmaß von je 124 Tagen, beansprucht“ […] „Zu annähernd gleichen Teilen im Sinne dieses
  Bundesgesetzes beziehen Eltern nur dann, wenn der eine Elternteil mindestens 40 % und der andere Elternteil maximal
  60 % bezieht.“
* **§ 24a Abs 2 KBGG:** „Das Kinderbetreuungsgeld nach Abs. 1 beträgt in jedem Fall mindestens den Tagsatz nach Abs. 1
  Z 5, höchstens jedoch 80,12 Euro täglich.“
* **§ 24d Abs 1 Satz 1 KBGG:** „Liegt der nach § 24a Abs. 1 ermittelte Tagesbetrag unter 41,14 Euro“ […] „so gebührt bei Erfüllung sämtlicher anderer Anspruchsvoraussetzungen auf Antrag des Elternteiles ein Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens in Höhe von 41,14 Euro täglich.“
* **§ 6 Abs 1 KBGG:** „Der Anspruch auf Kinderbetreuungsgeld ruht, sofern ein Anspruch auf Wochengeld gemäß § 162 ASVG
  oder Sonderwochengeld gemäß § 163 ASVG oder vergleichbare Leistungen nach anderen österreichischen oder ausländischen
  Rechtsvorschriften besteht, in der Höhe des Wochengeldes, des Sonderwochengeldes oder vergleichbarer Leistungen.“

## Befunde

Alle Befunde gelten für die **Modellregeln** von `Kinderbetreuungsgeld` (Beträge nach dem Gesetzestext, weil § 51 Abs 1
KBGG die Valorisierung für 2026 bis 2028 ausschließt) und unter den dort genannten Annahmen, insbesondere der
**Lesart**, dass der Tagesbetrag des Kontos der abgerundete Gesamtbetrag durch die Tage ist (das Gesetz sagt nur „im
gleichen Verhältnis“) und dass die 80 % des Wochengeldes abgerundet werden.

* **Das Konto verliert durch die Rundung insgesamt weniger als einen Cent je Tag der Dauer** (`konto_rundungsverlust`): Der Gesamtbetrag
  (15 016,10 Euro) minus Tagesbetrag mal Dauer ist kleiner als die Dauer in Tagen, für jede Dauer über 0. Bei 851 Tagen sind
  das 446 Cent (Beispiel nach `konto_rundungsverlust`). Ob das Gesetz so rundet, ist offen (Lesart). Die Informationsseite
  des Bundeskanzleramts zum Kinderbetreuungsgeld-Konto (Verwaltungsinformation ohne Datum, keine Rechtsquelle, abgerufen am
  17. 12. 2026) nennt für die längste Variante ‚17,65 Euro täglich‘, rundet also nicht ab; mit 17,65 Euro ergäben 851 Tage
  4,05 Euro mehr als den Gesamtbetrag (`konto_851_rundung_vergleich`).
* **Der Tagesbetrag des Kontos liegt für jede gültige Dauer zwischen 17,64 und 41,14 Euro**
  (`konto_tagesbetrag_bereich`) und ist nur bei 365 Tagen 41,14 Euro (`konto_tagesbetrag_365_gdw`). Die Untergrenze 17,64 Euro
  gilt für die abgerundete Lesart; die Informationsseite des Bundeskanzleramts nennt 17,65 Euro (siehe oben).
* **Die Höchstdauer mit Wechsel** (`kontoMaxMitPartner`) steigt mit der Dauer, ist für jede gültige Dauer 456 bis 1063
  Tage (`konto_max_bereich`) und übersteigt die Dauer um mindestens 91 und höchstens 212 Tage (`konto_max_zuschlag`).
  Das Gesetz nennt nur die Endpunkte 456 und 1063; die Werte dazwischen sind die **Lesart** „verhältnismäßig“
  (91 · d / 365, abgerundet).
* **Der Partnerschaftsbonus der Modellformel ist genau: je mindestens 124 Tage, keiner über 60 % (Lesart)** (`bonus_gdw_hoechstens_60`; § 5b Satz 2 sagt „nur dann, wenn“, also eine notwendige Bedingung; Antrag und übrige Voraussetzungen sind nicht geprüft): Die Modellformel
  (jeder mindestens 40 %) und die **Lesart** des Gesetzestextes („wenn der eine Elternteil mindestens 40 % und der andere Elternteil maximal 60 % bezieht“) als
  ‚keiner über 60 %‘ (symmetrisch, für beide Elternteile) sagen für alle Tage dasselbe; wörtlich („der eine … der andere“) gelesen wäre die Bedingung fast immer erfüllt. Bis zu 310 gemeinsamen Tagen entscheidet allein die 124-Tage-Grenze (`bonus_bis_310_nur_124`); darüber
  kann die 40-%-Grenze den Bonus verhindern: Wer 124 Tage bezieht, darf den Bonus nur behalten, wenn der andere
  höchstens 186 Tage bezieht (`bonus_bei_124_gdw`).
* **Der Bonus setzt mindestens 248 gemeinsame Tage voraus** (`bonus_mindestens_248`) und ist bei jeder gültigen Dauer des
  Kontos mit einem zulässigen Bezugsplan erreichbar (`bonus_plan_jede_dauer`).
* **Einkommensabhängig: Die Knickstellen liegen bei 51,43 und 100,15 Euro Wochengeld-Tagsatz**
  (`eae_mindestsatz_gdw`, `eae_hoechstsatz_gdw`, `eae_dazwischen_80_prozent`): Bis 51,43 Euro gilt der Mindestsatz von
  41,14 Euro, ab 100,15 Euro der Höchstsatz von 80,12 Euro, dazwischen 80 % (abgerundet). Die Stelle 51,43 gilt für die abgerundeten 80 % (Lesart; ohne Abrunden läge sie bei
  51,425 Euro), die Stelle 100,15 ist rundungsfrei (80 % von 100,15 Euro sind genau 80,12 Euro); der Mindestsatz gilt nach
  § 24d Abs 1 auf Antrag.
* **Ruhen bei Wochengeld (Anwendung auf dasselbe Wochengeld):** An einem Tag, an dem Wochengeld besteht und der Tagesbetrag um ein Wochengeld in derselben Höhe
  vermindert wird, bleibt genau dann nichts übrig, wenn das Wochengeld mindestens 41,14 Euro am Tag beträgt
  (`ruhen_eae_gdw`); übrig bleibt nie mehr als 41,14 Euro (`ruhen_eae_hoechstens_mindestsatz`). Das ist eine
  **Anwendung**: Sie nimmt an, dass das Wochengeld, das den Tagesbetrag nach § 24a Abs 1 Z 1 bestimmt, dasselbe ist wie
  das, in dessen Höhe der Anspruch nach § 6 Abs 1 ruht, und dass beide an denselben Tagen gelten. Das Ruhen trifft nur die Tage mit Wochengeld; danach gebührt der Tagesbetrag
  voll (die Tage selbst sind nicht modelliert).

## Nicht modelliert

Was in `Kinderbetreuungsgeld` nicht modelliert ist (Einkünfte im Einzelnen, Selbständige nach § 24a Abs 1 Z 5, Mehrlinge,
Härtefälle, gleichzeitiger Bezug, Valorisierung nach 2028), bleibt es. Keine Aussage über die Auslegung durch Gerichte;
Rechtsprechung dazu steht im Kopf von `Kinderbetreuungsgeld`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 5b, 6, 24a, 24d, 51 KBGG (Allaussagen zu `KBGG/Kinderbetreuungsgeld.lean`) | `konto_rundungsverlust`, `konto_tagesbetrag_bereich`, `bonus_gdw_hoechstens_60`, `bonus_bei_124_gdw`, `eae_mindestsatz_gdw`, `ruhen_eae_gdw`

namespace AustrianLawLean.KBGG.KinderbetreuungsgeldAllaussagen

open AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-! ## Die Zahlen des Gesetzestextes an beiden Seiten ihrer Grenze (Beispiele als Sätze) -/

/-- Die Beträge und Zahlen der Modellregeln, wie sie im Kopf von `Kinderbetreuungsgeld` aus § 3 Abs 1, § 3 Abs 2 und
    § 24b Abs 2, § 5b und § 24d Abs 1 zitiert sind: 41,14 Euro, 365 mal, 500 Euro Bonus, 426 Tage. -/
theorem zahlen_des_gesetzes :
    kontoTagesbetrag365Cent = 4114 ∧ kontoGesamtCent = 365 * 4114 ∧ partnerschaftsbonusCent = 50000 ∧
    eaeMaxMitPartner = 426 := by
  decide

/-- Gültige Dauer des Kontos: 365 und 851 Tage ja, 364 und 852 nein (§ 3 Abs 1, § 5 Abs 1). -/
theorem konto_dauer_grenzen :
    kontoDauerGueltig 364 = false ∧ kontoDauerGueltig 365 = true ∧
    kontoDauerGueltig 851 = true ∧ kontoDauerGueltig 852 = false := by
  decide

/-- Höchstdauer mit Partner an den Rändern: 456 bei 365 Tagen, 1063 bei 851 Tagen (Gesetz); 454 bei 364 und 1064 bei 852
    Tagen sind nur Werte der Modellformel außerhalb der gültigen Dauer, kein Gesetzesinhalt; die Werte dazwischen sind Lesart. -/
theorem konto_max_raender :
    kontoMaxMitPartner 364 = 454 ∧ kontoMaxMitPartner 365 = 456 ∧ kontoMaxMitPartner 851 = 1063 ∧
    kontoMaxMitPartner 852 = 1064 := by
  decide

/-- Zulässiger Bezugsplan an beiden Seiten jeder Grenze (§ 3 Abs 2 und 5, § 5 Abs 2): zusammen höchstens die Höchstdauer mit Partner (456 ja, 457 nein), jeder Elternteil
    höchstens `d` Tage (365 ja, 366 nein), höchstens zwei Wechsel (zwei ja, drei nein), Blöcke von mindestens 61 Tagen (61 ja, 60 nein),
    mit Wechsel müssen beide Elternteile beziehen, ohne Wechsel nur einer. -/
theorem bezug_grenzen :
    bezugGueltig 365 ⟨200, 256, 1, 100⟩ = true ∧ bezugGueltig 365 ⟨200, 257, 1, 100⟩ = false ∧
    bezugGueltig 365 ⟨91, 365, 1, 91⟩ = true ∧ bezugGueltig 365 ⟨90, 366, 1, 90⟩ = false ∧
    bezugGueltig 365 ⟨366, 90, 1, 90⟩ = false ∧ bezugGueltig 365 ⟨200, 200, 2, 61⟩ = true ∧
    bezugGueltig 365 ⟨200, 200, 2, 60⟩ = false ∧ bezugGueltig 365 ⟨200, 200, 3, 61⟩ = false ∧
    bezugGueltig 365 ⟨200, 0, 0, 200⟩ = true ∧ bezugGueltig 365 ⟨0, 200, 0, 200⟩ = true ∧
    bezugGueltig 365 ⟨1, 200, 0, 61⟩ = false ∧ bezugGueltig 365 ⟨200, 1, 0, 61⟩ = false ∧
    bezugGueltig 365 ⟨0, 200, 1, 200⟩ = false ∧ bezugGueltig 365 ⟨200, 0, 1, 200⟩ = false ∧
    bezugGueltig 365 ⟨1, 1, 1, 61⟩ = true := by
  decide

/-- Anspruchsprüfung an den Einkommensgrenzen (§ 2 Abs 1 Z 3, § 24 Abs 1 Z 3): Konto 18 000 Euro ungekürzt, 18 001 Euro um 1 Euro
    gekürzt (außer mit höherem individuellem Grenzbetrag), einkommensabhängig 8 600 Euro ungekürzt, 8 601 Euro um 1 Euro. -/
theorem einkuenfte_grenzen :
    pruefung .konto ⟨true, true, true, 18000, false, false⟩ = .anspruch ∧
    pruefung .konto ⟨true, true, true, 18001, false, false⟩ = .gekuerzt 1 ∧
    pruefung .konto ⟨true, true, true, 18001, false, false⟩ 18001 = .anspruch ∧
    pruefung .konto ⟨true, true, true, 18002, false, false⟩ 18001 = .gekuerzt 1 ∧
    pruefung .einkommensabhaengig ⟨true, true, true, 8600, true, false⟩ = .anspruch ∧
    pruefung .einkommensabhaengig ⟨true, true, true, 8601, true, false⟩ = .gekuerzt 1 := by
  decide

/-! ## Konto: Rundung und Bereich des Tagesbetrags (§§ 3, 5) -/

/-- Der Gesamtbetrag des Kontos in Cent als Zahl (365 Tage zu 41,14 Euro). -/
theorem konto_gesamt_wert : kontoGesamtCent = 1501610 := by decide

/-- **Rundungsverlust (Lesart: abgerundeter Tagesbetrag):** Für jede Dauer `d > 0` fehlen am Gesamtbetrag nach
    `d` Tagen weniger als `d` Cent, also weniger als ein Cent je Tag. -/
theorem konto_rundungsverlust (d : Nat) (h : 0 < d) :
    kontoGesamtCent - d * kontoTagesbetragCent d < d := by
  unfold kontoTagesbetragCent
  have h1 := Nat.div_add_mod kontoGesamtCent d
  have h2 := Nat.mod_lt kontoGesamtCent h
  generalize kontoGesamtCent / d = q at *
  generalize kontoGesamtCent % d = r at *
  omega

/-- Anwendung von `konto_rundungsverlust`: Bei 365 Tagen geht nichts verloren, bei 851 Tagen 446 Cent (4,46 Euro),
    bei 400 Tagen 10 Cent. -/
example :
    kontoGesamtCent - 365 * kontoTagesbetragCent 365 = 0 ∧
    kontoGesamtCent - 851 * kontoTagesbetragCent 851 = 446 ∧
    kontoGesamtCent - 400 * kontoTagesbetragCent 400 = 10 := by
  decide

/-- **Vergleich mit der veröffentlichten Zahl (Lesart gegen Verwaltungsinformation):** Bei 851 Tagen gibt das Modell
    (abgerundet) 17,64 Euro, 4,46 Euro unter dem Gesamtbetrag; die Informationsseite des Bundeskanzleramts nennt 17,65 Euro
    (einen Cent mehr), und damit ergäben 851 Tage 4,05 Euro über dem Gesamtbetrag. Welche Rundung gilt, sagt § 5 Abs 1 nicht
    („im gleichen Verhältnis“). -/
theorem konto_851_rundung_vergleich :
    kontoTagesbetragCent 851 = 1764 ∧ kontoGesamtCent = 851 * kontoTagesbetragCent 851 + 446 ∧
    851 * (kontoTagesbetragCent 851 + 1) = kontoGesamtCent + 405 := by
  decide

/-- Für jede gültige Dauer (365 bis 851 Tage, § 3 Abs 1, § 5 Abs 1) liegt der Tagesbetrag des Kontos zwischen
    17,64 und 41,14 Euro. **Lesart „abgerundet“:** Die Untergrenze 17,64 Euro (1764 Cent) gilt für den abgerundeten Tagesbetrag; mit der Rundung auf 17,65 Euro,
    die die Informationsseite des Bundeskanzleramts nennt, läge sie bei 1765 Cent (siehe `konto_851_rundung_vergleich`). -/
theorem konto_tagesbetrag_bereich (d : Nat) (h : kontoDauerGueltig d = true) :
    1764 ≤ kontoTagesbetragCent d ∧ kontoTagesbetragCent d ≤ 4114 := by
  simp only [kontoDauerGueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold kontoTagesbetragCent
  rw [konto_gesamt_wert]
  constructor
  · exact (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
  · exact Nat.div_le_of_le_mul (by omega)

/-- Bei gültiger Dauer beträgt der Tagesbetrag des Kontos genau dann 41,14 Euro, wenn die Dauer 365 Tage ist (§ 3
    Abs 1 Satz 2: eine kürzere Inanspruchnahme erhöht ihn nicht; jede längere senkt ihn). -/
theorem konto_tagesbetrag_365_gdw (d : Nat) (h : kontoDauerGueltig d = true) :
    kontoTagesbetragCent d = 4114 ↔ d = 365 := by
  simp only [kontoDauerGueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold kontoTagesbetragCent
  rw [konto_gesamt_wert]
  constructor
  · intro h1
    by_cases hd : d = 365
    · exact hd
    · exfalso
      have h2 : 1501610 / d < 4114 := (Nat.div_lt_iff_lt_mul (by omega)).2 (by omega)
      omega
  · intro h1
    subst h1
    decide

/-! ## Konto: Höchstdauer mit Wechsel des Elternteils (§ 3 Abs 2, § 5 Abs 2) -/

/-- **Lesart:** `kontoMaxMitPartner` wächst mit der gewählten Dauer. -/
theorem konto_max_monoton (d d' : Nat) (h : d ≤ d') : kontoMaxMitPartner d ≤ kontoMaxMitPartner d' := by
  unfold kontoMaxMitPartner
  omega

/-- Für jede gültige Dauer liegt die Höchstdauer mit Partner zwischen 456 und 1063 Tagen (den beiden Werten, die das
    Gesetz nennt). -/
theorem konto_max_bereich (d : Nat) (h : kontoDauerGueltig d = true) :
    456 ≤ kontoMaxMitPartner d ∧ kontoMaxMitPartner d ≤ 1063 := by
  simp only [kontoDauerGueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold kontoMaxMitPartner
  omega

/-- Für jede gültige Dauer übersteigt die Höchstdauer mit Partner die Dauer um mindestens 91 (die dem anderen
    Elternteil vorbehaltenen Tage bei 365 Tagen) und höchstens 212 Tage. -/
theorem konto_max_zuschlag (d : Nat) (h : kontoDauerGueltig d = true) :
    d + 91 ≤ kontoMaxMitPartner d ∧ kontoMaxMitPartner d ≤ d + 212 := by
  simp only [kontoDauerGueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold kontoMaxMitPartner
  omega

/-- Anwendung: 365 Tage ergeben 456, 600 Tage 749 und 851 Tage 1063 (der mittlere Wert ist Lesart). -/
example : kontoMaxMitPartner 365 = 456 ∧ kontoMaxMitPartner 600 = 749 ∧ kontoMaxMitPartner 851 = 1063 := by
  decide

/-! ## Partnerschaftsbonus (§ 5b) -/

/-- **Äquivalenz zur symmetrischen Lesart des Gesetzestextes:** Die Modellformel (jeder mindestens 40 % der gemeinsamen Tage) ist für alle Tage
    gleichwertig mit ‚keiner über 60 %‘, jeweils mit mindestens 124 Tagen. Dass § 5b („der eine Elternteil mindestens 40 % und der andere Elternteil maximal 60 %“) so gemeint ist,
    ist eine **Lesart**. -/
theorem bonus_gdw_hoechstens_60 (a b : Nat) :
    partnerschaftsbonus a b = true ↔
      124 ≤ a ∧ 124 ≤ b ∧ 100 * a ≤ 60 * (a + b) ∧ 100 * b ≤ 60 * (a + b) := by
  simp only [partnerschaftsbonus, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Wer den Bonus erhält, hat zusammen mit dem anderen Elternteil mindestens 248 Tage bezogen. -/
theorem bonus_mindestens_248 (a b : Nat) (h : partnerschaftsbonus a b = true) : 248 ≤ a + b := by
  have := (bonus_gdw_hoechstens_60 a b).1 h
  omega

/-- Bis zu 310 gemeinsamen Tagen entscheidet allein die Grenze von je 124 Tagen; die Prozentgrenze kann dort nie
    verhindern, was die 124 Tage zulassen. -/
theorem bonus_bis_310_nur_124 (a b : Nat) (h : a + b ≤ 310) :
    partnerschaftsbonus a b = true ↔ 124 ≤ a ∧ 124 ≤ b := by
  rw [bonus_gdw_hoechstens_60]
  omega

/-- Wer genau 124 Tage bezieht, behält den Bonus genau dann, wenn der andere Elternteil zwischen 124 und 186 Tage
    bezieht (186 sind 60 % von 310). -/
theorem bonus_bei_124_gdw (b : Nat) :
    partnerschaftsbonus 124 b = true ↔ 124 ≤ b ∧ b ≤ 186 := by
  rw [bonus_gdw_hoechstens_60]
  omega

/-- Anwendung von `bonus_bei_124_gdw` an beiden Seiten der 60-%-Grenze: 124 zu 186 Tagen ja (genau 60 %), 124 zu 187
    nein; 124 zu 123 nein (die 124-Tage-Grenze), 124 zu 124 ja. -/
example :
    partnerschaftsbonus 124 186 = true ∧ partnerschaftsbonus 124 187 = false ∧
    partnerschaftsbonus 124 123 = false ∧ partnerschaftsbonus 124 124 = true := by
  decide

/-- Bei jeder gültigen Dauer des Kontos gibt es einen zulässigen Bezugsplan (ein Wechsel, Blöcke von je 124 Tagen), der
    den Bonus erreicht. -/
theorem bonus_plan_jede_dauer (d : Nat) (h : kontoDauerGueltig d = true) :
    bezugGueltig d ⟨124, 124, 1, 124⟩ = true ∧ partnerschaftsbonus 124 124 = true := by
  refine ⟨?_, by decide⟩
  have h1 := konto_max_bereich d h
  simp only [kontoDauerGueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [bezugGueltig, kontoDauerGueltig, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-! ## Einkommensabhängiger Tagesbetrag (§ 24a Abs 1 Z 1, Abs 2, § 24d Abs 1) -/

/-- Der Mindestsatz von 41,14 Euro gilt genau bis zu einem Wochengeld-Tagsatz von 51,43 Euro (5143 Cent). Die Grenze gilt
    für die abgerundeten 80 % (Lesart). -/
theorem eae_mindestsatz_gdw (w : Nat) : eaeTagesbetragCent w = 4114 ↔ w ≤ 5143 := by
  unfold eaeTagesbetragCent
  omega

/-- Der Höchstsatz von 80,12 Euro gilt genau ab einem Wochengeld-Tagsatz von 100,15 Euro (10015 Cent). -/
theorem eae_hoechstsatz_gdw (w : Nat) : eaeTagesbetragCent w = 8012 ↔ 10015 ≤ w := by
  unfold eaeTagesbetragCent
  omega

/-- Dazwischen sind es 80 % des Tagsatzes, abgerundet. -/
theorem eae_dazwischen_80_prozent (w : Nat) (h1 : 5143 < w) (h2 : w < 10015) :
    eaeTagesbetragCent w = 80 * w / 100 := by
  unfold eaeTagesbetragCent
  omega

/-- Anwendung an den Knickstellen: 51,43 Euro ergeben 41,14 Euro (Mindestsatz), 51,44 Euro schon 41,15 Euro; 100,14
    Euro ergeben 80,11 Euro, 100,15 Euro 80,12 Euro (Höchstsatz). -/
example :
    eaeTagesbetragCent 5143 = 4114 ∧ eaeTagesbetragCent 5144 = 4115 ∧
    eaeTagesbetragCent 10014 = 8011 ∧ eaeTagesbetragCent 10015 = 8012 := by
  decide

/-! ## Ruhen bei Wochengeld (§ 6 Abs 1) -/

/-- **Anwendung (siehe Kopf):** Wird der einkommensabhängige Tagesbetrag um ein Wochengeld in derselben Höhe vermindert,
    bleibt genau dann nichts übrig, wenn das Wochengeld mindestens 41,14 Euro täglich beträgt. -/
theorem ruhen_eae_gdw (w : Nat) :
    ausgezahltBeiWochengeld (eaeTagesbetragCent w) w = 0 ↔ 4114 ≤ w := by
  unfold ausgezahltBeiWochengeld eaeTagesbetragCent
  omega

/-- Was nach dem Ruhen übrig bleibt, ist nie mehr als der Mindestsatz von 41,14 Euro. -/
theorem ruhen_eae_hoechstens_mindestsatz (w : Nat) :
    ausgezahltBeiWochengeld (eaeTagesbetragCent w) w ≤ 4114 := by
  unfold ausgezahltBeiWochengeld eaeTagesbetragCent
  omega

/-- Anwendung: Bei 30 Euro Wochengeld täglich bleiben 11,14 Euro, bei 41,13 Euro noch 1 Cent, ab 41,14 Euro nichts;
    bei 90 Euro (Tagesbetrag 72 Euro) bleibt nichts. -/
example :
    ausgezahltBeiWochengeld (eaeTagesbetragCent 3000) 3000 = 1114 ∧
    ausgezahltBeiWochengeld (eaeTagesbetragCent 4113) 4113 = 1 ∧
    ausgezahltBeiWochengeld (eaeTagesbetragCent 4114) 4114 = 0 ∧
    ausgezahltBeiWochengeld (eaeTagesbetragCent 9000) 9000 = 0 := by
  decide

end AustrianLawLean.KBGG.KinderbetreuungsgeldAllaussagen
