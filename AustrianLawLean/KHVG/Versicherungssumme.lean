import AustrianLawLean.EKHG.Haftung

/-!
# Gesetzliche Versicherungssumme der Kfz-Haftpflicht (§§ 9, 10 KHVG 1994)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (eine künftige Fassung mit `--datum 2027-06-01`
ist nicht kundgemacht: dieselbe Dokumentnummer), CC BY 4.0. Kraftfahrzeug-Haftpflichtversicherungs-
gesetz 1994, Gesetzesnummer 10012323: § 9 (`NOR40256446`), § 10 (`NOR12154635`).

Zitate:
* **§ 9 Abs 1 KHVG:** „Der Versicherer hat, unbeschadet einer darüber hinausgehenden Vereinbarung, in
  jedem Versicherungsfall Versicherungsleistungen bis zu dem sich aus den folgenden Bestimmungen
  ergebenden Betrag zu erbringen (gesetzliche Versicherungssumme).“
* **§ 9 Abs 2 KHVG:** „Vorbehaltlich der Abs. 5 und 6 ist die gesetzliche Versicherungssumme eine
  Pauschalversicherungssumme, die Personenschäden und Sachschäden umfasst.“
* **§ 9 Abs 3 KHVG:** „Die Pauschalversicherungssumme beträgt 1. für Omnibusse mit nicht mehr als 19
  Plätzen (Sitz- und Stehplätzen) außer dem Lenkerplatz sowie Lastkraftwagen mit mehr als acht,
  jedoch nicht mehr als 19 Plätzen außer dem Lenkerplatz 15 580 000 Euro, 2. für Omnibusse und
  Lastkraftwagen mit mehr als 19 Plätzen für je weitere angefangene fünf Plätze zusätzlich 3 900 000
  Euro, 3. für Omnibusanhänger mit nicht mehr als zehn Plätzen 7 790 000 Euro und für je weitere
  angefangene fünf Plätze zusätzlich 3 900 000 Euro, 4. für alle anderen Fahrzeuge 7 790 000 Euro.“
* **§ 9 Abs 4 KHVG:** „Innerhalb der Pauschalversicherungssumme sind jedenfalls 1. alle Personenschäden
  a) bei Omnibussen mit nicht mehr als 19 Plätzen (Sitz- und Stehplätzen) außer dem Lenkerplatz sowie
  Lastkraftwagen mit mehr als acht, jedoch nicht mehr als 19 Plätzen außer dem Lenkerplatz bis zu
  14 240 000 Euro, b) bei Omnibussen und Lastkraftwagen mit mehr als 19 Plätzen für je weitere
  angefangene fünf Plätze bis zu 3 900 000 Euro, c) bei Omnibusanhängern mit nicht mehr als zehn
  Plätzen bis zu 6 450 000 Euro und für je weitere angefangene fünf Plätze zusätzlich bis zu 3 900 000
  Euro, d) bei allen anderen Fahrzeugen bis zu 6 450 000 Euro, 2. alle Sachschäden bis zu 1 340 000
  Euro voll zu decken.“
* **§ 9 Abs 5 KHVG:** „Zusätzlich zur Pauschalversicherungssumme beträgt die gesetzliche
  Versicherungssumme für bloße Vermögenschäden 80 000 Euro.“
* **§ 9 Abs 6 KHVG:** „Für Fahrzeuge, mit denen gefährliche Güter gemäß den in § 2 Z 1 des
  Gefahrgutbeförderungsgesetzes, BGBl. I Nr. 145/1998, angeführten Vorschriften befördert werden und
  die gemäß diesen Vorschriften zu kennzeichnen sind, beträgt die gesetzliche Versicherungssumme 1.
  für die Tötung oder Verletzung einer Person 7 790 000 Euro, 2. für die Tötung oder Verletzung
  mehrerer Personen 15 580 000 Euro, 3. für Sachschäden insgesamt 15 580 000 Euro, 4. für bloße
  Vermögenschäden 80 000 Euro.“
* **§ 9 Abs 7 Satz 3 KHVG:** „Setzt sich eine Pauschalversicherungssumme aus Personen- und
  Sachschäden zusammen, muss die Pauschalversicherungssumme jener aus Personen- und Sachschäden
  mindestens entsprechen.“
* **§ 10 KHVG:** „Hat der Versicherer Rentenzahlungen zu leisten und übersteigt der Kapitalwert der
  Rente die Versicherungssumme oder den nach Abzug sonstiger Leistungen aus demselben
  Versicherungsfall noch verbleibenden Restbetrag der Versicherungssumme, so gebührt die Rente nur im
  Verhältnis der Versicherungssumme oder ihres Restbetrages zum Kapitalwert der Rente.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. (Die Beträge stehen im RIS
mit Leerzeichen als Tausendertrennung; das Modell rechnet nichts hoch. Die Verordnung nach § 9 Abs 7
Satz 1 und 2 ist nicht Teil des Modells.)

## Rechtsprechung

Abgefragt: `ris.py judikatur "KHVG §9" --gericht Justiz` und `"KHVG §7"` (OGH).
* **OGH RS0114799** (Auszug): „Die Betragsgrenzen [...] (§7 Abs 1 KHVG 1994) sind absolute Obergrenzen
  der Leistungsfreiheit. Eine Reduktion der vereinbarten
  Höchstversicherungssumme bzw der Mindestversicherungssumme ist nicht möglich.“ (Gehört zu § 7, siehe
  `KHVG/Obliegenheit.lean`.)

## Befunde

* **Pauschalsumme = Personen- plus Sachschadenteil (`pauschal_ist_summe_der_teile`):** Für jedes
  Fahrzeug, das nicht unter Abs 6 fällt, ist die Pauschalversicherungssumme genau der Personenschadenteil
  (Abs 4 Z 1) plus der Sachschadenteil (Abs 4 Z 2). Das ist die Mindestanforderung des Abs 7 Satz 3, sogar
  mit Gleichheit (`pauschal_mindestens_teile`).
* **Anschluss an das EKHG (`pkw_teile_wie_ekhg`, `ekhg_einzelhoechstbetrag_gedeckt`):** Für „alle anderen
  Fahrzeuge“ sind Personenteil (6 450 000 Euro) und Sachteil (1 340 000 Euro) dieselben Beträge wie die
  Gesamthöchstbeträge des § 15 Abs 3 Z 1 und § 16 Abs 1 Z 1 EKHG (`EKHG.Haftung.gesamtHoechstPersonenCent`,
  `sachHoechstCent`). Der Kapitalhöchstbetrag je Verletzten (§ 15 Abs 1 Z 1 EKHG) liegt unter dem
  Personenteil jeder Versicherungssumme: Die Halterhaftung nach dem EKHG ist bei Mindestversicherung für
  Personen im Rahmen der Summe gedeckt.
* **Innerhalb der Teile voll gedeckt (`innerhalb_teile_voll_gedeckt`):** Bleiben Personen- und Sachschäden
  unter ihren Teilbeträgen, leistet der Versicherer den ganzen Schaden (ohne Gefahrgut).
* **Rente (`rente_nie_mehr_als_vereinbart`, `rente_voll_wenn_kapitalwert_passt`):** Die gekürzte Rente
  übersteigt die Rente nie und ist die volle Rente, solange der Kapitalwert die Restsumme nicht übersteigt.

**Annahmen:** (1) Beträge in ganzen Cent. (2) Die Plätze zählen „außer dem Lenkerplatz“; „je weitere
angefangene fünf Plätze“ heißt `(Plätze − Grenze + 4) / 5` Stufen. (3) Abs 4 Z 1 lit b nennt den
Grundbetrag nicht ausdrücklich; das Modell nimmt wie in Abs 3 Z 2 den Grundbetrag der lit a und
rechnet die Stufen zusätzlich (**Lesart**, keine Rechtsprechung dazu gefunden). (4) Ob ein Fahrzeug
Gefahrgut befördert, das zu kennzeichnen ist, ist ein Parameter.

## Nicht modelliert

* Die Verordnung der Justizministerin nach § 9 Abs 7 Satz 1 und 2 (Anpassung an die delegierten
  Rechtsakte der Kommission) und die dort genannte Anpassung der EKHG-Höchstbeträge.
* § 9 Abs 6 mit Verteilung auf mehrere Personen (der Aufrufer gibt Beträge je Kategorie), vertragliche
  Höherversicherung, der Kapitalwert der Rente (Sterbetafel, 3 vH nach § 10 Satz 2).
* Die Verteilung der Versicherungssumme auf mehrere Geschädigte; die Sonderfälle von Anhängern (§ 8).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KHVG.Versicherungssumme

/-! ## Fahrzeugarten und Summen (§ 9 Abs 3 bis 6) -/

/-- Fahrzeugart für die Summe nach § 9 Abs 3 und 4. -/
inductive Art where
  /-- Omnibus. -/
  | omnibus
  /-- Lastkraftwagen. -/
  | lkw
  /-- Omnibusanhänger. -/
  | omnibusanhaenger
  /-- Alle anderen Fahrzeuge (etwa Pkw, Motorrad, Traktor). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Das Fahrzeug mit Art, Plätzen (ohne Lenkerplatz) und Gefahrgut. -/
structure Fahrzeug where
  art : Art
  /-- Sitz- und Stehplätze außer dem Lenkerplatz. -/
  plaetze : Nat := 0
  /-- § 9 Abs 6: befördert gefährliche Güter und ist zu kennzeichnen. -/
  gefahrgut : Bool := false
  deriving DecidableEq, Repr

/-- „je weitere angefangene fünf Plätze“ über `grenze` hinaus (§ 9 Abs 3 Z 2 und 3). -/
def stufen (plaetze grenze : Nat) : Nat := (plaetze - grenze + 4) / 5

/-- Welche Zeile des Abs 3: Z 1, Z 2, Z 3 oder Z 4. -/
inductive Zeile where
  | z1 | z2 | z3 | z4
  deriving DecidableEq, Repr

/-- § 9 Abs 3: die Zeile, unter die das Fahrzeug fällt. Omnibusse bis 19 Plätze und Lkw mit 9 bis 19
    Plätzen: Z 1; Omnibusse und Lkw mit mehr als 19 Plätzen: Z 2; Omnibusanhänger: Z 3; alles andere
    (auch ein Lkw mit höchstens acht Plätzen): Z 4. -/
def zeile (f : Fahrzeug) : Zeile :=
  match f.art with
  | .omnibus => if f.plaetze ≤ 19 then .z1 else .z2
  | .lkw => if f.plaetze ≤ 8 then .z4 else if f.plaetze ≤ 19 then .z1 else .z2
  | .omnibusanhaenger => .z3
  | .sonstiges => .z4

/-- Anzahl der „je weitere angefangene fünf Plätze“, die zusätzlich zählen: bei Z 2 die über 19, bei
    Z 3 die über zehn Plätze (`a` und `b` sind die jeweiligen Stufen), sonst keine. -/
def zusatzStufen (z : Zeile) (a b : Nat) : Nat :=
  match z with
  | .z2 => a
  | .z3 => b
  | _ => 0

/-- § 9 Abs 3: der feste Teil der Pauschalversicherungssumme je Zeile in Cent. -/
def pauschalGrund : Zeile → Nat
  | .z1 => 1558000000
  | .z2 => 1558000000
  | .z3 => 779000000
  | .z4 => 779000000

/-- § 9 Abs 3: die Pauschalversicherungssumme je Zeile in Cent; jede weitere angefangene Fünfergruppe
    bringt 3 900 000 Euro (390 000 000 Cent) zusätzlich. -/
def pauschalZ (z : Zeile) (a b : Nat) : Nat := pauschalGrund z + 390000000 * zusatzStufen z a b

/-- § 9 Abs 3: die Pauschalversicherungssumme des Fahrzeugs in Cent (ohne Gefahrgut). -/
def pauschal (f : Fahrzeug) : Nat := pauschalZ (zeile f) (stufen f.plaetze 19) (stufen f.plaetze 10)

/-- § 9 Abs 4 Z 1: der feste Teil des Personenschadenteils je Zeile in Cent. -/
def personenGrund : Zeile → Nat
  | .z1 => 1424000000
  | .z2 => 1424000000
  | .z3 => 645000000
  | .z4 => 645000000

/-- § 9 Abs 4 Z 1: der Personenschadenteil je Zeile, der innerhalb der Pauschalsumme jedenfalls voll
    zu decken ist, in Cent. -/
def personenTeilZ (z : Zeile) (a b : Nat) : Nat := personenGrund z + 390000000 * zusatzStufen z a b

/-- § 9 Abs 4 Z 1: der Personenschadenteil des Fahrzeugs in Cent (ohne Gefahrgut). -/
def personenTeil (f : Fahrzeug) : Nat :=
  personenTeilZ (zeile f) (stufen f.plaetze 19) (stufen f.plaetze 10)

/-- § 9 Abs 4 Z 2: der Sachschadenteil in Cent: 1 340 000 Euro. -/
def sachTeil : Nat := 134000000

/-- § 9 Abs 5 und Abs 6 Z 4: die zusätzliche Summe für bloße Vermögenschäden in Cent: 80 000 Euro. -/
def vermoegenSumme : Nat := 8000000

/-- § 9 Abs 6: Summen für Gefahrgutfahrzeuge in Cent. -/
structure GefahrgutSummen where
  /-- Z 1: Tötung oder Verletzung einer Person. -/
  einePerson : Nat := 779000000
  /-- Z 2: mehrere Personen. -/
  mehrerePersonen : Nat := 1558000000
  /-- Z 3: Sachschäden insgesamt. -/
  sachInsgesamt : Nat := 1558000000
  /-- Z 4: bloße Vermögenschäden. -/
  vermoegen : Nat := 8000000
  deriving DecidableEq, Repr

/-- Die gesetzlichen Summen des Abs 6. -/
def gefahrgutSummen : GefahrgutSummen := {}

/-- Gesamte gesetzliche Versicherungssumme ohne Gefahrgut: Pauschalsumme (Abs 3) zuzüglich Summe für
    bloße Vermögenschäden (Abs 5). -/
def gesamtsumme (f : Fahrzeug) : Nat := pauschal f + vermoegenSumme

/-- Befund (§ 9 Abs 7 Satz 3): Die Pauschalsumme ist genau der Personen- plus der Sachschadenteil. -/
theorem pauschal_ist_summe_der_teile (f : Fahrzeug) :
    pauschal f = personenTeil f + sachTeil := by
  unfold pauschal personenTeil pauschalZ personenTeilZ sachTeil
  generalize zeile f = z
  generalize zusatzStufen z (stufen f.plaetze 19) (stufen f.plaetze 10) = a
  have h : pauschalGrund z = personenGrund z + 134000000 := by cases z <;> rfl
  omega

/-- Befund (§ 9 Abs 7 Satz 3): Die Pauschalsumme entspricht mindestens jener aus Personen- und
    Sachschäden. -/
theorem pauschal_mindestens_teile (f : Fahrzeug) : personenTeil f + sachTeil ≤ pauschal f :=
  Nat.le_of_eq (pauschal_ist_summe_der_teile f).symm

/-! ## Deckung -/

/-- Deckung des Versicherers für einen Versicherungsfall ohne Gefahrgut: Personen- und Sachschäden
    zusammen bis zur Pauschalsumme (§ 9 Abs 2), bloße Vermögenschäden bis 80 000 Euro (Abs 5). -/
def gedeckt (f : Fahrzeug) (personen sach vermoegen : Nat) : Nat :=
  min (personen + sach) (pauschal f) + min vermoegen vermoegenSumme

/-- Befund (§ 9 Abs 4): Bleiben die Personenschäden unter dem Personenteil, die Sachschäden unter dem
    Sachteil und die Vermögenschäden unter 80 000 Euro, ist alles gedeckt. -/
theorem innerhalb_teile_voll_gedeckt (f : Fahrzeug) (personen sach vermoegen : Nat)
    (hp : personen ≤ personenTeil f) (hs : sach ≤ sachTeil) (hv : vermoegen ≤ vermoegenSumme) :
    gedeckt f personen sach vermoegen = personen + sach + vermoegen := by
  have h := pauschal_ist_summe_der_teile f
  unfold gedeckt
  omega

/-- Befund (Anschluss EKHG): Für „alle anderen Fahrzeuge“ sind Personen- und Sachschadenteil des § 9
    Abs 4 genau die Gesamthöchstbeträge des § 15 Abs 3 Z 1 und § 16 Abs 1 Z 1 EKHG. -/
theorem pkw_teile_wie_ekhg :
    personenTeil { art := .sonstiges } = EKHG.Haftung.gesamtHoechstPersonenCent ∧
    sachTeil = EKHG.Haftung.sachHoechstCent :=
  ⟨rfl, rfl⟩

/-- Befund (Anschluss EKHG): Der Kapitalhöchstbetrag für einen einzelnen Verletzten (§ 15 Abs 1 Z 1
    EKHG) liegt unter dem Personenschadenteil jeder Fahrzeugart. -/
theorem ekhg_einzelhoechstbetrag_gedeckt (f : Fahrzeug) :
    EKHG.Haftung.kapitalHoechstCent ≤ personenTeil f := by
  unfold personenTeil personenTeilZ EKHG.Haftung.kapitalHoechstCent
  generalize zeile f = z
  generalize zusatzStufen z (stufen f.plaetze 19) (stufen f.plaetze 10) = a
  have h : 645000000 ≤ personenGrund z := by cases z <;> decide
  omega

/-! ## Rente (§ 10) -/

/-- § 10 Satz 1: Die Rente gebührt, wenn ihr Kapitalwert die Restsumme übersteigt, nur im Verhältnis
    der Restsumme zum Kapitalwert (Rundung nach unten; das Gesetz sagt dazu nichts). Der Kapitalwert
    (Sterbetafel, 3 vH, Satz 2) ist ein Parameter; bei Kapitalwert 0 gilt die volle Rente. -/
def gekuerzteRente (kapitalwert restsumme rente : Nat) : Nat :=
  if kapitalwert ≤ restsumme then rente else rente * restsumme / kapitalwert

/-- Die gekürzte Rente übersteigt die Rente nie. -/
theorem rente_nie_mehr_als_vereinbart (kw rest rente : Nat) :
    gekuerzteRente kw rest rente ≤ rente := by
  unfold gekuerzteRente
  split
  · exact Nat.le_refl _
  · rename_i h
    have h' : rest ≤ kw := by omega
    calc rente * rest / kw ≤ rente * kw / kw := Nat.div_le_div_right (Nat.mul_le_mul_left _ h')
      _ = rente := Nat.mul_div_cancel _ (by omega)

/-- Übersteigt der Kapitalwert die Restsumme nicht, gebührt die volle Rente. -/
theorem rente_voll_wenn_kapitalwert_passt (kw rest rente : Nat) (h : kw ≤ rest) :
    gekuerzteRente kw rest rente = rente := by
  simp [gekuerzteRente, h]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Pkw: Pauschalsumme 7 790 000 Euro, Gesamtsumme mit Vermögenschäden 7 870 000 Euro. -/
example : pauschal { art := .sonstiges } = 779000000 ∧
    gesamtsumme { art := .sonstiges } = 787000000 := by decide

/-- Omnibus mit 19 Plätzen: Z 1; mit 20 Plätzen eine Stufe mehr; mit 25 Plätzen zwei Stufen (20 bis 24
    ist die erste „angefangene“ Fünfergruppe über 19, 25 die zweite). -/
example : zeile { art := .omnibus, plaetze := 19 } = .z1 ∧
    pauschal { art := .omnibus, plaetze := 19 } = 1558000000 ∧
    pauschal { art := .omnibus, plaetze := 20 } = 1558000000 + 390000000 ∧
    pauschal { art := .omnibus, plaetze := 24 } = 1558000000 + 390000000 ∧
    pauschal { art := .omnibus, plaetze := 25 } = 1558000000 + 780000000 := by decide

/-- Lkw: bis acht Plätze Z 4, neun bis 19 Z 1, mehr Z 2; Omnibusanhänger mit elf Plätzen: Z 3, eine
    Stufe. -/
example : zeile { art := .lkw, plaetze := 3 } = .z4 ∧ zeile { art := .lkw, plaetze := 9 } = .z1 ∧
    zeile { art := .lkw, plaetze := 30 } = .z2 ∧
    pauschal { art := .omnibusanhaenger, plaetze := 11 } = 779000000 + 390000000 := by decide

/-- Pkw: Personenschaden 180 000 Euro, Sachschaden 3000 Euro, Vermögenschaden 100 000 Euro: gedeckt
    sind die 183 000 Euro und von den bloßen Vermögenschäden nur 80 000 Euro. -/
example : gedeckt { art := .sonstiges } 18000000 300000 10000000 = 18300000 + 8000000 := by decide

/-- Gesamtschaden über der Pauschalsumme (Personen 8 000 000 Euro): nur die Pauschalsumme. -/
example : gedeckt { art := .sonstiges } 800000000 0 0 = 779000000 := by decide

/-- Rente: Kapitalwert 400 000 Euro bei Restsumme 300 000 Euro, Rente 1000 Euro im Monat (100 000
    Cent): gebührt sind 75 000 Cent; passt der Kapitalwert, gebührt die volle Rente. -/
example : gekuerzteRente 40000000 30000000 100000 = 75000 ∧
    gekuerzteRente 20000000 30000000 100000 = 100000 := by decide

end AustrianLawLean.KHVG.Versicherungssumme
