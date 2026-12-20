/-!
# Umsatzsteuersätze (§ 10 UStG 1994)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. UStG 1994 § 10 (`NOR40278068`).

Zitate:
* **§ 10 Abs 1 UStG:** „Die Steuer beträgt für jeden steuerpflichtigen Umsatz 20% der
  Bemessungsgrundlage (§§ 4 und 5).“
* **§ 10 Abs 1a UStG:** „Die Steuer ermäßigt sich auf 4,9% für die Lieferungen und die Einfuhr der in
  Anlage 3 aufgezählten Gegenstände.“
* **§ 10 Abs 2 UStG (Auszug):** „Ist der Steuersatz nach Abs. 1a nicht anzuwenden, ermäßigt sich die
  Steuer auf 10% für 1. a) die Lieferungen und die Einfuhr der in der Anlage 1 aufgezählten
  Gegenstände; b) die Abgabe von in der Anlage 1 genannten Speisen und Getränken im Rahmen einer
  sonstigen Leistung (Restaurationsumsätze);“ sowie „3. a) die Vermietung (Nutzungsüberlassung) von
  Grundstücken für Wohnzwecke, ausgenommen eine als Nebenleistung erbrachte Lieferung von Wärme;“ „c)
  die Beherbergung in eingerichteten Wohn- und Schlafräumen und die regelmäßig damit verbundenen
  Nebenleistungen (einschließlich Beheizung)“ „6. die Beförderung von Personen mit Verkehrsmitteln
  aller Art, soweit nicht § 6 Abs. 1 Z 3 oder § 10 Abs. 3 Z 9 anzuwenden ist.“ „10.
  Reparaturdienstleistungen (einschließlich Ausbesserung und Änderung) betreffend Fahrräder, Schuhe,
  Lederwaren, Kleidung oder Haushaltswäsche.“
* **§ 10 Abs 3 UStG (Auszug):** „Ist der Steuersatz nach Abs. 1a oder Abs. 2 nicht anzuwenden,
  ermäßigt sich die Steuer auf 13% für“ „4. die Umsätze aus der Tätigkeit als Künstler;“ „9. die
  Beförderung von Personen mit Luftverkehrsfahrzeugen, soweit nicht § 6 Abs. 1 Z 3 anzuwenden ist.“
  „12. die Eintrittsberechtigungen für sportliche Veranstaltungen.“
* **§ 10 Abs 4 Satz 1 UStG:** „Die Steuer ermäßigt sich auf 19% für die in den Gebieten Jungholz und
  Mittelberg bewirkten Umsätze im Sinne des § 1 Abs. 1 Z 1 und 2 durch Unternehmer, die einen Wohnsitz
  (Sitz), gewöhnlichen Aufenthalt oder eine Betriebsstätte in diesen Gebieten haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** UStR 2000 Rz 1161 und 1162 (BMF-Findok, Fassung 23 ab 25. 11. 2026, GZ 2026-0.986.140; Abschnitte 10.1 und 10.1a, Kapitelfassung jeweils ab 25. 11. 2026; abgerufen am 14. 12. 2026; Quelle: Bundesministerium für Finanzen, Findok):
* **UStR 2000 Rz 1161** (Register-Id `bmf-findok/ustr-2000/rz-1161`): „Der Normalsteuersatz beträgt 20% und gilt für Lieferungen, sonstige Leistungen, Einfuhr, Eigenverbrauch und innergemeinschaftliche Erwerbe.“ Verhältnis zum modellierten Gesetz (§ 10 Abs 1 UStG 1994, `NOR40278068`): **deckt** den Satz von 20 % (`Satz.normal`); die Richtlinie zählt die Umsatzarten auf, die das Gesetz allgemein als steuerpflichtige Umsätze erfasst.
* **UStR 2000 Rz 1162** (Register-Id `bmf-findok/ustr-2000/rz-1162`): „Seit 1.7.2026 unterliegen Lieferungen und Einfuhren von ausgewählten Nahrungsmitteln dem ermäßigten Steuersatz von 4,9%“. Und: „Der ermäßigte Steuersatz findet für sonstige Leistungen (zB Restaurationsumsatz, Catering vgl. Abschnitt 28.2.1. Gastronomie Rz 3542) keine Anwendung.“ Verhältnis zum modellierten Gesetz (§ 10 Abs 1a UStG 1994, `NOR40278068`): **deckt** den Satz von 4,9 % und den Beginn am 1. 7. 2026 (RIS-Fassung vom 30. 6. 2026 ohne Abs 1a, vom 1. 7. 2026 mit Abs 1a, mit `--datum` abgefragt) sowie den Ausschluss sonstiger Leistungen (Abs 1a erfasst nur Lieferungen und Einfuhr). Die Richtlinie spricht allgemein von ausgewählten Nahrungsmitteln, das Gesetz verweist auf die Gegenstände der Anlage 3; die Anlage ist nicht modelliert (**offen**).

## Rechtsprechung

Abfrage: `ris.py judikatur "UStG 1994 §10" --gericht Vwgh` (99 Treffer, die ersten zehn gesehen).
VwGH 24.6.2025, Ro 2024/15/0006, ECLI:AT:VWGH:2025:RO2024150006.J04 (Stammrechtssatz): »Besteht eine
einheitliche Leistung aus einer Hauptleistung und einer Nebenleistung, so teilt die Nebenleistung das
steuerliche Schicksal der Hauptleistung.« Das Modell nimmt die Zuordnung zu den Leistungsarten als
gegeben (Parameter `Leistung`); die Abgrenzung von Haupt- und Nebenleistung nicht.

## Befunde

* **Die Sätze sind gestaffelt (`vorrang_niedrigster`):** Abs 1a geht Abs 2 vor, Abs 2 geht Abs 3 vor,
  Abs 3 geht dem Normalsatz vor; ergibt sich also ein ermäßigter Satz, gilt der niedrigste der
  zutreffenden („Ist der Steuersatz nach Abs. 1a nicht anzuwenden“); bewiesen ist, dass das Ergebnis
  nie über dem Satz einer zutreffenden Ziffer und nie über 20 % liegt.
* **Ein Wohnungsmietvertrag trägt 10 % (`miete_wohnzweck_10`), eine Beratungsleistung 20 %
  (`beratung_20`), ein Konzert 13 % (`kuenstler_13`).**
* **Von brutto zu netto (`netto_plus_steuer_brutto`):** Das abgerundete Entgelt und die Steuer aus dem
  Bruttobetrag ergeben zusammen genau den Bruttobetrag. In Cent können Steuer aus dem Entgelt und Steuer
  aus dem Brutto auseinanderfallen (Beispiel am Ende: 1 Cent brutto bei 20 % sind 1 Cent Steuer,
  1 Cent Entgelt aber 0 Cent).
* **Mehr Entgelt, nie weniger Steuer (`steuer_monoton`), niedrigerer Satz, nie mehr Steuer
  (`steuer_satz_monoton`).**
* **Die Wahl der Rundung ändert einen Betrag um höchstens einen Cent (`rundung_quotient_ein_cent`):** Die
  kaufmännische Rundung liegt nie unter der Abrundung und höchstens einen Cent darüber. Zwei Positionen zum selben
  Satz weichen bei kaufmännischer Rundung in beide Richtungen um höchstens einen Cent von der Rundung der Summe ab
  (`steuer_kaufmaennisch_zwei_positionen`). Das gilt im Modell; das Gesetz schreibt keine Methode vor.

**Annahmen:** Beträge in Cent. Das UStG enthält keine Vorschrift zur Rundung der Steuer auf ganze Cent
(Volltextsuche in der Gesamtfassung ohne Treffer). Die Rundung ist deshalb eine Eingabe (`Rundung`: abschneiden
oder ab einem halben Cent aufrunden), die auch die Module `UStG.Vorsteuer` (Raten), `UStG.Anzahlungsabgleich` und
`UStG.Rechnungsbetraege` verwenden; `steuer` ist die Rundung nach unten. Zur Rechnungsstellung gehören § 11 Abs 5
(Steuerbeträge nach Sätzen getrennt, `UStG.Rechnungsbetraege`) und § 20 Abs 6 (Umrechnung von Fremdwährung,
ebenda), soweit dort modelliert; diesem Modul gehören sie nicht. Satz in Promille: 49,
100, 130, 190, 200. Die Zuordnung zu `Leistung` ersetzt nicht die Anlagen 1 bis 3.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026): 61 Mutanten, 59 gültig, 53 getötet, 6 überlebt, 2 ungültig. Die sechs überlebenden Mutanten betreffen `Leistung.satz` (vorbestehend, nicht Gegenstand von #1183); die neue `Rundung` ist vollständig gebunden. `ermaessigt_nie_hoeher` hat keinen brechenden Mutanten.

## Nicht modelliert

* Die Anlagen 1 (10 %), 2 (13 %) und 3 (4,9 %) mit ihren Positionen der Kombinierten Nomenklatur, die
  weiteren Ziffern des Abs 2 und 3 (Gemeinnützige, Rundfunk, Müllabfuhr, Krankenanstalten, Schwimmbäder,
  Theater, Filmvorführungen, Zirkus, Wein ab Hof …).
* Steuerbefreiungen (§ 6), Bemessungsgrundlage (§§ 4, 5), Ort der Leistung (§ 3, § 3a), Entstehung der
  Steuerschuld (§ 19 Abs 2), Istbesteuerung (§ 17), Kleinunternehmerregelung (`UStG.Kleinunternehmer`,
  anderes Paket). Jungholz und Mittelberg (19 %) stehen als Satz, nicht in der Zuordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 UStG 1994 | `vorrang_niedrigster`, `steuer_monoton`, `steuer_satz_monoton`, `netto_plus_steuer_brutto`, `rundung_quotient_ein_cent`, `steuer_kaufmaennisch_zwei_positionen`

namespace AustrianLawLean.UStG.Steuersatz

/-- Die Steuersätze des § 10. -/
inductive Satz where
  /-- § 10 Abs 1: 20 %. -/
  | normal
  /-- § 10 Abs 3: 13 %. -/
  | dreizehn
  /-- § 10 Abs 2: 10 %. -/
  | zehn
  /-- § 10 Abs 1a: 4,9 % (Anlage 3). -/
  | viereinhalbNeun
  /-- § 10 Abs 4: 19 % in Jungholz und Mittelberg. -/
  | jungholzMittelberg
  deriving DecidableEq, Repr

/-- Der Satz in Promille. -/
def Satz.promille : Satz → Nat
  | .normal => 200
  | .dreizehn => 130
  | .zehn => 100
  | .viereinhalbNeun => 49
  | .jungholzMittelberg => 190

/-- Die Steuer in Cent auf ein Entgelt (Bemessungsgrundlage) in Cent, abgerundet. -/
def steuer (s : Satz) (entgelt : Nat) : Nat := entgelt * s.promille / 1000

/-- Das Entgelt samt Umsatzsteuer, in Cent. -/
def brutto (s : Satz) (entgelt : Nat) : Nat := entgelt + steuer s entgelt

/-- § 10 Abs 1a, 2, 3: Vorrang. `a1a`, `a2`, `a3`: Die Voraussetzungen des Abs 1a, 2 bzw. 3 sind
    erfüllt. Abs 2 gilt nur, wenn Abs 1a nicht anzuwenden ist, Abs 3 nur, wenn weder Abs 1a noch
    Abs 2 anzuwenden sind. Sonst der Normalsatz. -/
def anzuwenden (a1a a2 a3 : Bool) : Satz :=
  if a1a then .viereinhalbNeun else if a2 then .zehn else if a3 then .dreizehn else .normal

/-- Leistungen, deren Satz das Modell kennt (Auszug aus Abs 2 und 3). -/
inductive Leistung where
  /-- Abs 2 Z 1 lit a: Lieferung von Gegenständen der Anlage 1 (Lebensmittel), auch Z 1 lit b. -/
  | lebensmittelAnlage1
  /-- Abs 2 Z 3 lit a: Vermietung von Grundstücken für Wohnzwecke. -/
  | wohnungsmiete
  /-- Abs 2 Z 3 lit c: Beherbergung. -/
  | beherbergung
  /-- Abs 2 Z 6: Personenbeförderung mit Verkehrsmitteln (Bahn, Bus, Taxi). -/
  | personenbefoerderung
  /-- Abs 2 Z 10: Reparatur von Fahrrädern, Schuhen, Kleidung, Haushaltswäsche. -/
  | reparaturFahrrad
  /-- Abs 3 Z 4: Umsätze aus der Tätigkeit als Künstler. -/
  | kuenstler
  /-- Abs 3 Z 9: Personenbeförderung mit Luftverkehrsfahrzeugen. -/
  | flugbefoerderung
  /-- Abs 3 Z 12: Eintrittsberechtigungen für sportliche Veranstaltungen. -/
  | sportEintritt
  /-- Alles, was in keiner Ziffer steht, etwa Beratung oder Werbung: Normalsatz nach Abs 1. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Satz je Leistungsart. -/
def Leistung.satz : Leistung → Satz
  | .lebensmittelAnlage1 => .zehn
  | .wohnungsmiete => .zehn
  | .beherbergung => .zehn
  | .personenbefoerderung => .zehn
  | .reparaturFahrrad => .zehn
  | .kuenstler => .dreizehn
  | .flugbefoerderung => .dreizehn
  | .sportEintritt => .dreizehn
  | .sonstige => .normal

/-! ## Sätze -/

theorem miete_wohnzweck_10 : Leistung.wohnungsmiete.satz = .zehn := rfl
theorem beratung_20 : Leistung.sonstige.satz = .normal := rfl
theorem kuenstler_13 : Leistung.kuenstler.satz = .dreizehn := rfl

/-- Bei einem Entgelt von 1 000 Euro: 200, 130, 100 und 49 Euro Umsatzsteuer, Brutto 1 200 Euro bei
    20 %. -/
example : steuer .normal 100000 = 20000 ∧ steuer .dreizehn 100000 = 13000 ∧
    steuer .zehn 100000 = 10000 ∧ steuer .viereinhalbNeun 100000 = 4900 ∧
    steuer .jungholzMittelberg 100000 = 19000 ∧ brutto .normal 100000 = 120000 := by decide

/-- Vorrang: Der Satz, der sich ergibt, ist nie höher als der Normalsatz und nie höher als der Satz
    jeder zutreffenden Ziffer (4,9 % bei Abs 1a, 10 % bei Abs 2, 13 % bei Abs 3); trifft Abs 1a zu,
    gilt 4,9 % auch dann, wenn zugleich Abs 2 und 3 zutreffen. -/
theorem vorrang_niedrigster (a1a a2 a3 : Bool) :
    (anzuwenden a1a a2 a3).promille ≤ Satz.normal.promille ∧
    (a1a = true → (anzuwenden a1a a2 a3).promille ≤ Satz.viereinhalbNeun.promille) ∧
    (a2 = true → (anzuwenden a1a a2 a3).promille ≤ Satz.zehn.promille) ∧
    (a3 = true → (anzuwenden a1a a2 a3).promille ≤ Satz.dreizehn.promille) ∧
    (a1a = true → anzuwenden a1a a2 a3 = .viereinhalbNeun) := by
  cases a1a <;> cases a2 <;> cases a3 <;> decide

/-- Jeder Ausgang kommt vor. -/
example : anzuwenden true true true = .viereinhalbNeun ∧ anzuwenden false true true = .zehn ∧
    anzuwenden false false true = .dreizehn ∧ anzuwenden false false false = .normal := by decide

/-- Ein ermäßigter Satz ist nie höher als der Normalsatz. -/
theorem ermaessigt_nie_hoeher (s : Satz) : s.promille ≤ Satz.normal.promille := by
  cases s <;> decide

/-- Die Steuer wächst mit dem Entgelt. -/
theorem steuer_monoton (s : Satz) {a b : Nat} (h : a ≤ b) : steuer s a ≤ steuer s b := by
  unfold steuer
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Ermäßigte Sätze sind nie teurer: Bei gleichem Entgelt ist die Steuer beim Satz mit den
    niedrigeren Promille nie höher. -/
theorem steuer_satz_monoton {s t : Satz} (h : s.promille ≤ t.promille) (e : Nat) :
    steuer s e ≤ steuer t e := by
  unfold steuer
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Die Steuer, die im Bruttobetrag steckt: Ist `b` der Bruttobetrag, ist das Entgelt
    `b * 1000 / (1000 + promille)` (abgerundet) und die Steuer der Rest. -/
def steuerAusBrutto (s : Satz) (b : Nat) : Nat := b - b * 1000 / (1000 + s.promille)

/-- Beispiel: 120 Euro brutto bei 20 % sind 100 Euro netto und 20 Euro Steuer. -/
example : steuerAusBrutto .normal 12000 = 2000 ∧ brutto .normal (12000 - steuerAusBrutto .normal 12000) = 12000 := by
  decide

/-- Das Entgelt (abgerundet) und die Steuer aus dem Bruttobetrag zerlegen diesen genau. -/
theorem netto_plus_steuer_brutto (s : Satz) (b : Nat) :
    b * 1000 / (1000 + s.promille) + steuerAusBrutto s b = b := by
  unfold steuerAusBrutto
  have : b * 1000 / (1000 + s.promille) ≤ b := by
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm]
    exact Nat.mul_le_mul_right b (by omega)
  omega

/-- Rundung: Aus 1 Cent brutto bei 20 % wird 1 Cent Steuer, aus dem Entgelt von 1 Cent aber 0 Cent.
    Die beiden Rechenwege (Steuer aus dem Entgelt, Steuer aus dem Brutto) können in Cent
    auseinanderfallen. -/
example : steuerAusBrutto .normal 1 = 1 ∧ steuer .normal 1 = 0 := by decide

/-! ## Rundung je Position oder für die Summe

Das UStG schreibt keine Rundung auf ganze Cent vor. Die Wahl der Methode ist deshalb eine Eingabe (`Rundung`) und keine
Voreinstellung. Dieselbe Eingabe verwenden die Module `UStG.Vorsteuer` (Raten), `UStG.Anzahlungsabgleich` und
`UStG.Rechnungsbetraege`. Die Sätze dieses Abschnitts entscheiden keine Frage des Steuerausweises; sie zeigen, wie weit
die beiden Methoden auseinanderliegen können. -/

/-- Die Rundung auf ganze Cent ist eine Rechenannahme des Modells, keine Vorschrift des UStG. -/
inductive Rundung where
  /-- Den Bruchteil eines Cents weglassen. -/
  | abschneiden
  /-- Ab einem halben Cent aufrunden, sonst abrunden. -/
  | kaufmaennisch
  deriving DecidableEq, Repr

/-- Der Quotient `zaehler / nenner` in ganzen Cent nach der gewählten Rundung. Bei der kaufmännischen Rundung
    ist der Bruchteil ab genau einem halben Cent aufzurunden (`(2 · zähler + nenner) / (2 · nenner)`). -/
def Rundung.quotient : Rundung → Nat → Nat → Nat
  | .abschneiden, z, n => z / n
  | .kaufmaennisch, z, n => (2 * z + n) / (2 * n)

/-- Die Steuer in Cent auf ein Entgelt in Cent nach der gewählten Rundung. -/
def Rundung.steuer (r : Rundung) (s : Satz) (entgelt : Nat) : Nat :=
  r.quotient (entgelt * s.promille) 1000

/-- Ab einem halben Cent aufrunden, sonst abrunden (die Rundung `Rundung.kaufmaennisch`, ausgeschrieben). -/
def steuerKaufmaennisch (s : Satz) (entgelt : Nat) : Nat :=
  (entgelt * s.promille + 500) / 1000

/-- `Rundung.abschneiden` ist die bestehende Funktion `steuer` (Verbindung der beiden Schreibweisen). -/
theorem rundung_abschneiden_steuer (s : Satz) (e : Nat) : Rundung.abschneiden.steuer s e = steuer s e := rfl

/-- `Rundung.kaufmaennisch` ist `steuerKaufmaennisch` (Verbindung der beiden Schreibweisen). -/
theorem rundung_kaufmaennisch_steuer (s : Satz) (e : Nat) :
    Rundung.kaufmaennisch.steuer s e = steuerKaufmaennisch s e := by
  unfold Rundung.steuer steuerKaufmaennisch
  simp only [Rundung.quotient]
  have h : 2 * (e * s.promille) + 1000 = 2 * (e * s.promille + 500) := by omega
  rw [h]
  exact Nat.mul_div_mul_left _ _ (by omega)

/-- Die kaufmännische Rundung liegt nie unter der Abrundung und höchstens einen Cent darüber: Die Wahl der
    Methode verschiebt einen Betrag um höchstens einen Cent. -/
theorem rundung_quotient_ein_cent (z n : Nat) (hn : 0 < n) :
    Rundung.abschneiden.quotient z n ≤ Rundung.kaufmaennisch.quotient z n ∧
    Rundung.kaufmaennisch.quotient z n ≤ Rundung.abschneiden.quotient z n + 1 := by
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < n ∧ z = n * q + r :=
    ⟨z / n, z % n, Nat.mod_lt _ hn, (Nat.div_add_mod z n).symm⟩
  have h1 : (n * q + r) / n = q := by
    rw [Nat.mul_add_div hn, Nat.div_eq_of_lt hr, Nat.add_zero]
  have h2 : (2 * (n * q + r) + n) / (2 * n) = q + (2 * r + n) / (2 * n) := by
    have : 2 * (n * q + r) + n = 2 * n * q + (2 * r + n) := by
      rw [Nat.mul_add, ← Nat.mul_assoc, Nat.add_assoc]
    rw [this, Nat.mul_add_div (by omega)]
  simp only [Rundung.quotient]
  rw [h1, h2]
  have h3 : (2 * r + n) / (2 * n) < 2 := by
    rw [Nat.div_lt_iff_lt_mul (by omega)]; omega
  generalize (2 * r + n) / (2 * n) = d at h3 ⊢
  omega

/-- Beide Methoden wachsen mit dem Zähler. -/
theorem rundung_quotient_monoton (r : Rundung) (n : Nat) {a b : Nat} (h : a ≤ b) :
    r.quotient a n ≤ r.quotient b n := by
  cases r
  · exact Nat.div_le_div_right h
  · exact Nat.div_le_div_right (by omega)

/-- Wird ein Betrag durch seinen eigenen Nenner geteilt, bleibt bei beiden Methoden kein Rest. -/
theorem rundung_quotient_voll (r : Rundung) (v g : Nat) (hg : 0 < g) : r.quotient (v * g) g = v := by
  cases r
  · exact Nat.mul_div_cancel v hg
  · simp only [Rundung.quotient]
    have : 2 * (v * g) + g = 2 * g * v + g := by
      simp only [Nat.mul_comm, Nat.mul_assoc]
    rw [this, Nat.mul_add_div (by omega), Nat.div_eq_of_lt (by omega)]
    rfl

/-- Der Mehrbetrag der kaufmännischen Rundung gegenüber der Abrundung ist genau dann ein Cent, wenn der Rest
    mindestens einen halben Cent ausmacht. Der Satz verbindet die beiden Rechenwege `steuer` und
    `steuerKaufmaennisch`; er bildet nicht die Definition ab, denn er nennt den Rest modulo 1000. -/
theorem steuer_kaufmaennisch_rest (s : Satz) (e : Nat) :
    steuerKaufmaennisch s e =
      steuer s e + if e * s.promille % 1000 ≥ 500 then 1 else 0 := by
  unfold steuerKaufmaennisch steuer
  split <;> omega

/-- Auch bei kaufmännischer Rundung wächst die Steuer monoton mit dem Entgelt. -/
theorem steuer_kaufmaennisch_monoton (s : Satz) {a b : Nat} (h : a ≤ b) :
    steuerKaufmaennisch s a ≤ steuerKaufmaennisch s b :=
  Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_right _ h) _)

/-- Zwei Positionen zum selben Satz: Bei Abrundung ist die Steuer auf die Summe
    höchstens einen Cent höher als die Summe der beiden Steuerbeträge und nie niedriger. -/
theorem steuer_zwei_positionen (s : Satz) (a b : Nat) :
    steuer s a + steuer s b ≤ steuer s (a + b) ∧
    steuer s (a + b) ≤ steuer s a + steuer s b + 1 := by
  unfold steuer
  rw [Nat.add_mul]
  omega

/-- Bei kaufmännischer Rundung kann der Unterschied in beide Richtungen gehen: Die Steuer auf die Summe
    liegt höchstens einen Cent über und höchstens einen Cent unter der Summe der Einzelsteuern. -/
theorem steuer_kaufmaennisch_zwei_positionen (s : Satz) (a b : Nat) :
    steuerKaufmaennisch s a + steuerKaufmaennisch s b ≤ steuerKaufmaennisch s (a + b) + 1 ∧
    steuerKaufmaennisch s (a + b) ≤ steuerKaufmaennisch s a + steuerKaufmaennisch s b + 1 := by
  unfold steuerKaufmaennisch
  rw [Nat.add_mul]
  omega

/-- Genau ein halber Cent und die beiden Richtungen der Abweichung bei zwei Positionen: Bei 20 % ergeben die
    Entgelte 2 und 2 je 0 Cent Steuer (zusammen 0), das Entgelt 4 aber 1 Cent; die Entgelte 3 und 3 ergeben je
    1 Cent (zusammen 2), das Entgelt 6 aber 1 Cent. -/
example :
    steuer .zehn 5 = 0 ∧ steuerKaufmaennisch .zehn 5 = 1 ∧
    steuerKaufmaennisch .normal 2 + steuerKaufmaennisch .normal 2 = 0 ∧ steuerKaufmaennisch .normal 4 = 1 ∧
    steuerKaufmaennisch .normal 3 + steuerKaufmaennisch .normal 3 = 2 ∧ steuerKaufmaennisch .normal 6 = 1 := by decide

/-- Die gemeinsame Rundung an einem Beispiel: 1 Cent Entgelt bei 10 % sind abgeschnitten 0 und kaufmännisch 0
    Cent, 5 Cent sind 0 und 1 Cent. -/
example : Rundung.abschneiden.steuer .zehn 5 = 0 ∧ Rundung.kaufmaennisch.steuer .zehn 5 = 1 ∧
    Rundung.abschneiden.steuer .zehn 4 = 0 ∧ Rundung.kaufmaennisch.steuer .zehn 4 = 0 := by decide

end AustrianLawLean.UStG.Steuersatz
