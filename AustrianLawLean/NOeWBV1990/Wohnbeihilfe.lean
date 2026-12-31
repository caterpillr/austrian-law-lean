import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NOeWBV1990.Tabelle

/-!
# Niederösterreichische Wohnbeihilfenverordnung 1990 (Gesetzesnummer 20000784)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Wohnbeihilfenverordnung 1990 (Gesetzesnummer `20000784`), Stand 31. Dezember 2026.
Dokumentnummern je Paragraph: § 1 `LNO40007477`, § 2 `LNO40007478`, § 3 `LNO40007479`, § 4 `LNO40007480`, § 5 `LNO40007481`,
§ 6 `LNO40007482`, Anlage 1 `LNO40007483`. Das RIS nennt für diese Bestimmungen keine frühere Fassung. Die Tabelle der Anlage 1
steht in `AustrianLawLean/NOeWBV1990/Tabelle.lean` (erzeugt aus dem RIS-Text).

**Geltungsbereich:** Die Verordnung gilt nur für Altförderungen: Wohnbeihilfe wird Personen bewilligt, die in Förderungsobjekten nach § 44 Abs 3
NÖ WFG (dem früheren Gesetz) wohnen (§ 1 Abs 1). Das NÖ Wohnungsförderungsgesetz 2005 (Gesetzesnummer `20000782`) hat dieses Gesetz
ersetzt (§ 20); für Förderungsansuchen, die bis zum 31. Mai 2005 eingebracht wurden, und spätere Abänderungen solcher Ansuchen gelten die
früheren Bestimmungen weiter (§ 19 Abs 1; Abs 2 nimmt unerledigte Ansuchen für Mehrfamilienhäuser und Wohnheime aus). Ob heute noch
neue Jahresanträge auf Wohnbeihilfe gestellt werden können, sagt keine dieser Bestimmungen. Für Förderungen ab dem 1. Juni 2005 gilt das
NÖ WFG 2005 mit seinen Richtlinien (§ 4 Abs 3 und 4, § 7; die Richtlinien sind nicht gelesen).

Zitate (wörtlich in „…“, aus der Fassung oben):
* **§ 1 Abs 3:** „Die Wohnbeihilfe wird nicht bewilligt, wenn der errechnete Beihilfenbetrag monatlich € 7,– oder weniger beträgt.“
* **§ 1 Abs 4:** „die Differenz zwischen dem auf die angemessene Nutzfläche umgelegten anrechenbaren Aufwand und dem zumutbaren
  Aufwand zum Wohnen“.
* **§ 1 Abs 5:** „für jede weitere im Haushalt lebende nahestehende Person: höchstens + 10 m 2“; für die Haushaltsgröße von einer
  Person „höchstens 50 m2“.
* **§ 2 Abs 3:** „€ 440,–/m 2 angemessener Nutzfläche“; Darlehen nur, wenn „bis zur Erteilung der baubehördlichen
  Benützungsbewilligung aufgenommen worden sind“.
* **§ 2 Abs 7:** „vermindert sich sein Anspruch auf Wohnbeihilfe in diesem Verhältnis“.
* **§ 3 Abs 1:** „jener Betrag, der sich aufgrund der Haushaltsgröße und dem Haushaltseinkommen aus der Tabelle in der Anlage ergibt“.
* **§ 3 Abs 2:** Der Tabellenbetrag „vermindert sich“ um 30 % bei lit a (Jungfamilien) und lit b (Familien mit mindestens drei
  Kindern, für die Familienbeihilfe bezogen wird), um 40 % bei lit c (Minderung der Erwerbsfähigkeit von mindestens 55 %, behindertes
  Kind mit erhöhter Familienbeihilfe).
* **§ 4:** „höchstens auf jeweils ein Jahr bewilligt werden“.
* **§ 5:** „nur dann, wenn das Ausmaß der Änderung mehr als € 20,– beträgt“.
* **§ 6:** „tritt am 1. Jänner 1990 in Kraft“.

## Rechtsprechung

* VwGH 27. 2. 1996, 93/05/0231 (ECLI:AT:VWGH:1996:1993050231.X00): gibt § 2 Abs 4 (LGBl 8304/2-0) wieder; der Bescheid wurde wegen
  Verletzung von Verfahrensvorschriften aufgehoben, ausgelegt wird Abs 4 nicht.
* VwGH 27. 2. 1996, 93/05/0230 (ECLI:AT:VWGH:1996:1993050230.X00): nennt die in § 4 geregelte Höchstbewilligungsdauer von einem Jahr
  und hält es deshalb für sachgerecht, einen einmaligen Bezug auf die Periode aufzuteilen.
* VwGH 27. 4. 1999, 99/05/0062 (ECLI:AT:VWGH:1999:1999050062.X00): führt als Norm § 5 Abs 2 der Verordnung an, den die geltende
  Fassung nicht hat.

Annahmen:
* **Eingaben zum Geltungsbereich:** `altfoerderung` (das Objekt ist eines nach § 44 Abs 3 NÖ WFG und unterliegt noch den früheren
  Bestimmungen) und `antragsberechtigt` (§ 1 Abs 2: Eigentümerin oder Eigentümer eines Eigenheims oder einer Eigentumswohnung, sonst
  Mieterin, Mieter oder nutzungsberechtigt). Fehlt eine, gibt es nach dieser Verordnung keine Beihilfe.
* Beträge in Cent (`Nat`), Einkommen als monatliches Haushaltseinkommen im Sinn des § 3 Z 4 NÖ WFG (Eingabe, nicht gerechnet).
* Der anrechenbare Aufwand nach § 2 Abs 1 und 2 (NÖ WFG, Wohnungsförderungsverordnung) ist Eingabe. Die Obergrenzen des § 2 Abs 2 stehen
  nicht in dieser Verordnung.
* **Lesart (Umlegung, § 1 Abs 4):** Ist die tatsächliche Nutzfläche größer als die angemessene, wird der Aufwand im Verhältnis
  angemessen zu tatsächlich umgelegt; sonst bleibt er unverändert. Der Text sagt nur „umgelegt“.
* **Lesart (Sonderfall gesamter Aufwand):** Die Zeile „*“ (gesamter Aufwand zum Wohnen zumutbar) gibt eine Beihilfe von 0; die Zeile
  „-“ (kein Aufwand zum Wohnen zumutbar) lässt den ganzen umgelegten Aufwand als Beihilfe.
* **Rundung:** Der Text rundet nicht. Ist ein Tabellenbetrag nach der Minderung nicht ganzzahlig in Cent, gibt das Modell `none`.
* Treffen zwei Gründe des § 3 Abs 2 zu, ist die Kombination nicht geregelt (`Minderung.mehrere` gibt `none`).
* Die Haushaltsgröße für die Tabelle ist die Zahl aller Personen im Haushalt; „nahestehende“ Personen (§ 1 Abs 5) sind eine eigene Eingabe.
* Für mehr als elf Personen ist die Tabelle nicht ausgewiesen; die Fußnote „o)“ der Anlage 1 ist nicht modelliert: `none`.

## Geltungsbeginn

Die Verordnung tritt am 1. Jänner 1990 in Kraft (§ 6). Das RIS weist die hier modellierten Bestimmungen mit Euro-Beträgen erst seit 1. Jänner
2015 aus und keine frühere Fassung. Für Stichtage vor 2015 geben `bewilligtAm` und `tabelleAm` `none`; die übrigen Funktionen haben keinen Stichtag
und gelten nur für die Fassung ab 2015.

## Spannungen

Keine.

## Befunde

* Der Tabellenbetrag lässt sich um 30 % genau dann ohne Rundung mindern, wenn er auf volle 10 Cent endet; um 40 % genau dann,
  wenn er auf volle 5 Cent endet (`minderung30_exakt`, `minderung40_exakt`). Der Text regelt den Rest nicht.
* Die Beihilfe ist nie höher als der umgelegte Aufwand (Satz `beihilfe_hoechstens_aufwand`): der Tabellenbetrag zieht nur ab.
* Die Darlehensgrenze von 440 Euro je m² begrenzt das anrechenbare Darlehen nach oben (Satz `darlehen_begrenzt`); ein Darlehen nach der Benützungsbewilligung zählt mit 0.

## Nicht modelliert

* Die Voraussetzungen hinter den Eingaben `altfoerderung` (welches Objekt unter § 44 Abs 3 des früheren NÖ WFG fällt) und
  `antragsberechtigt` (§ 1 Abs 2) werden nicht selbst geprüft; der Wortlaut des § 44 Abs 3 NÖ WFG ist nicht gelesen.
* § 1 Abs 2 Satz 2 (Mehrfamilienhaus, Gruppenwohnbau) und § 2 Abs 2 (Obergrenzen nach der NÖ Wohnungsförderungsverordnung 1990): nicht im Text
  dieser Verordnung.
* § 2 Abs 4 (Höchstverzinsung; die Mindestlaufzeit steht in `tilgungsdauerJahre`), Abs 5 und 6 (zwei Wohnungen im Eigenheim): Berechnung des anrechenbaren Aufwands nach dem NÖ WFG.
* § 2 Abs 7: Anteil der tatsächlich geleisteten Zahlung. Der Text sagt die Verhältnismäßigkeit, nicht die Rundung.
* Anlage 1, Fußnote „o)“ (bei jeder weiteren Person ab 12 Personen, Erhöhung um je 1 %): nicht ausgewiesen; mehr als elf Personen gibt `none`.
* § 4 (Bewilligungsdauer): nur als Obergrenze `bewilligungsdauerZulaessig`; die Dauer der Bewilligung selbst ist Ermessen der Behörde.

-/

-- Modultabelle: §§ 1 bis 6 NÖ Wohnbeihilfenverordnung 1990: Beihilfe, Minderung, Darlehen | `beihilfe_hoechstens_aufwand`, `darlehen_begrenzt`

namespace AustrianLawLean.NOeWBV1990

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Minderung des Tabellenbetrags nach § 3 Abs 2. -/
inductive Minderung where
  /-- Keiner der Gründe trifft zu. -/
  | keine
  /-- Lit a (Jungfamilien, Einzelpersonen unter 35 mit Kind) oder lit b (drei Kinder mit Familienbeihilfe): um 30 %. -/
  | um30
  /-- Lit c (Erwerbsfähigkeit um mindestens 55 % gemindert, behindertes Kind mit erhöhter Familienbeihilfe): um 40 %. -/
  | um40
  /-- Zwei Gründe zugleich: der Text regelt die Kombination nicht. -/
  | mehrere
  deriving DecidableEq, Repr

/-- Zumutbarer Aufwand zum Wohnen nach § 3 Abs 1 und 2 (Cent). -/
inductive Zumutbar where
  /-- Ein Betrag in Cent. -/
  | betrag (cents : Nat)
  /-- Gesamter Aufwand zum Wohnen zumutbar (Zeile „*“). -/
  | gesamt
  /-- Kein Aufwand zum Wohnen zumutbar (Zeile „-“). -/
  | keiner
  deriving DecidableEq, Repr

/-- Das Tabellenfeld für ein Haushaltseinkommen in Cent und `personen` Personen (§ 3 Abs 1, Anlage 1). `none` außerhalb der Tabelle
    (Einkommen unter 439,74 oder über 2 678,05 Euro, mehr als elf Personen, null Personen). -/
def tabellenFeld (einkommen personen : Nat) : Option Zelle :=
  if personen = 0 || 11 < personen then none else
    let trifft := fun (s : Nat × Nat) => decide (s.1 ≤ einkommen ∧ einkommen ≤ s.2)
    match tabelle.find? (fun b => (b.spalten.findIdx? trifft).isSome) with
    | none => none
    | some b =>
      match b.spalten.findIdx? trifft with
      | none => none
      | some i => ((b.zeilen.getD (personen - 1) []).drop i).head?

example : tabellenFeld 43974 1 = some (.betrag 440) := by decide
example : tabellenFeld 43973 1 = none := by decide
example : tabellenFeld 85000 2 = some (.betrag 2518) := by decide
example : tabellenFeld 200000 1 = some .gesamt := by decide
example : tabellenFeld 300000 1 = none := by decide
example : tabellenFeld 60000 12 = none := by decide

/-- Zumutbarer Aufwand nach § 3 Abs 1 und 2. Eine Minderung wird nur ausgerechnet, wenn sie ohne Rest geht; sonst `none`. -/
def zumutbar (einkommen personen : Nat) (minderung : Minderung) : Option Zumutbar :=
  match tabellenFeld einkommen personen with
  | none => none
  | some .keinAufwand => some .keiner
  | some .gesamt => some .gesamt
  | some (.betrag c) =>
    match minderung with
    | .keine => some (.betrag c)
    | .um30 => if (c * 70) % 100 = 0 then some (.betrag (c * 70 / 100)) else none
    | .um40 => if (c * 60) % 100 = 0 then some (.betrag (c * 60 / 100)) else none
    | .mehrere => none

/-- **Satz (Minderung um 30 % ohne Rest):** Der Tabellenbetrag lässt sich genau dann ohne Rundung um 30 % mindern, wenn er auf volle
    10 Cent endet. -/
theorem minderung30_exakt (c : Nat) : (c * 70) % 100 = 0 ↔ c % 10 = 0 := by
  omega

/-- **Satz (Minderung um 40 % ohne Rest):** Der Tabellenbetrag lässt sich genau dann ohne Rundung um 40 % mindern, wenn er auf volle
    5 Cent endet. -/
theorem minderung40_exakt (c : Nat) : (c * 60) % 100 = 0 ↔ c % 5 = 0 := by
  omega

example : zumutbar 43974 1 .keine = some (.betrag 440) := by decide
example : zumutbar 43974 1 .um30 = some (.betrag 308) := by decide
example : zumutbar 43974 1 .um40 = some (.betrag 264) := by decide
example : zumutbar 47970 1 .um30 = some (.betrag 308) := by decide
example : zumutbar 47971 1 .um30 = none := by decide
example : zumutbar 43974 1 .mehrere = none := by decide

/-- Höchstfläche der angemessenen Nutzfläche in m² nach § 1 Abs 5: 50 m² für eine Person, je weitere nahestehende Person höchstens
    10 m² mehr. -/
def hoechstflaeche (nahestehend : Nat) : Nat := 50 + 10 * nahestehend

example : hoechstflaeche 0 = 50 := by decide
example : hoechstflaeche 3 = 80 := by decide

/-- Anrechenbarer Aufwand auf die angemessene Fläche umgelegt (§ 1 Abs 4, Lesart: nur bei größerer tatsächlicher Fläche). `none`, wenn
    die Umlegung nicht ohne Rest geht. -/
def umgelegt (aufwand angemessen tatsaechlich : Nat) : Option Nat :=
  if tatsaechlich ≤ angemessen then some aufwand
  else if (aufwand * angemessen) % tatsaechlich = 0 then some (aufwand * angemessen / tatsaechlich) else none

example : umgelegt 50000 50 100 = some 25000 := by decide
example : umgelegt 50000 50 40 = some 50000 := by decide
example : umgelegt 50001 50 100 = none := by decide

/-- Beihilfe in Cent nach § 1 Abs 4: umgelegter Aufwand minus zumutbarer Aufwand. Ohne Altförderung (§ 1 Abs 1) oder Antragsberechtigung
    (§ 1 Abs 2) ist nach dieser Verordnung nichts zu berechnen (`none`). Der Wert kann negativ sein, wenn der Aufwand unter dem zumutbaren liegt;
    das Modell kappt nicht (die Bewilligung verlangt mehr als 7 Euro, siehe `bewilligt`). Bei „*“ (gesamter Aufwand zumutbar) 0, bei „-“
    der ganze umgelegte Aufwand (Lesart). `none`, wenn eine Rechnung nicht ohne Rest geht, das Einkommen nicht in der Tabelle steht oder mehr nahestehende Personen angegeben
    sind, als neben der antragstellenden Person im Haushalt leben können (unmögliche Eingabe). -/
def beihilfe (altfoerderung antragsberechtigt : Bool) (aufwand einkommen personen nahestehend tatsaechlich : Nat)
    (minderung : Minderung) : Option Int :=
  if !(altfoerderung && antragsberechtigt) || personen ≤ nahestehend then none else
    match umgelegt aufwand (hoechstflaeche nahestehend) tatsaechlich, zumutbar einkommen personen minderung with
    | some u, some (.betrag z) => some ((u : Int) - z)
    | some _, some .gesamt => some 0
    | some u, some .keiner => some (u : Int)
    | _, _ => none

/-- **Satz (Beihilfe höchstens der umgelegte Aufwand):** Die Beihilfe überschreitet den umgelegten Aufwand nie. -/
theorem beihilfe_hoechstens_aufwand (altf ab : Bool) (aufwand einkommen personen nahestehend tatsaechlich : Nat) (minderung : Minderung)
    (u : Nat) (hu : umgelegt aufwand (hoechstflaeche nahestehend) tatsaechlich = some u)
    (b : Int) (hb : beihilfe altf ab aufwand einkommen personen nahestehend tatsaechlich minderung = some b) :
    b ≤ (u : Int) := by
  unfold beihilfe at hb
  rw [hu] at hb
  split at hb
  · cases hb
  · cases hz : zumutbar einkommen personen minderung with
    | none => simp [hz] at hb
    | some z =>
      cases z with
      | betrag c => simp [hz] at hb; omega
      | gesamt => simp [hz] at hb; omega
      | keiner => simp [hz] at hb; omega

/-- Ob die Beihilfe nach dieser Verordnung bewilligt wird: nur bei Altförderung und Antragsberechtigung (§ 1 Abs 1 und 2), und nicht bei
    7 Euro oder weniger (§ 1 Abs 3). `none`, wenn die Beihilfe nicht berechnet werden kann. -/
def bewilligt (altfoerderung antragsberechtigt : Bool) (aufwand einkommen personen nahestehend tatsaechlich : Nat)
    (minderung : Minderung) : Option Bool :=
  if !(altfoerderung && antragsberechtigt) then some false else
    (beihilfe altfoerderung antragsberechtigt aufwand einkommen personen nahestehend tatsaechlich minderung).map (fun b => decide (700 < b))

example : beihilfe true true 50000 43974 1 5 40 .keine = none := by decide
example : beihilfe true true 50000 43974 1 1 40 .keine = none := by decide
example : beihilfe false true 50000 43974 1 0 40 .keine = none := by decide
example : beihilfe true false 50000 43974 1 0 40 .keine = none := by decide
example : bewilligt true true 50000 43974 1 0 40 .keine = some true := by decide
example : bewilligt false true 50000 43974 1 0 40 .keine = some false := by decide
example : bewilligt true false 50000 43974 1 0 40 .keine = some false := by decide
example : bewilligt true true 50000 43974 1 0 40 .um30 = some true := by decide
example : bewilligt true true 1140 43974 1 0 40 .keine = some false := by decide
example : bewilligt true true 1141 43974 1 0 40 .keine = some true := by decide

/-- Eine Änderung der Beihilfe wirkt nur, wenn sie mehr als 20 Euro beträgt (§ 5). -/
def aenderungWirksam (alt neu : Int) : Bool := 2000 < (alt - neu).natAbs

example : aenderungWirksam 10000 7999 = true := by decide
example : aenderungWirksam 10000 8000 = false := by decide

/-- Bewilligung für einen Stichtag (Tag der Entscheidung): die Fassung ab 1. Jänner 2015 im RIS; davor `none`. -/
def bewilligtAm (stichtag : Datum) (altfoerderung antragsberechtigt : Bool) (aufwand einkommen personen nahestehend tatsaechlich : Nat)
    (minderung : Minderung) : Option Bool :=
  if Datum.le ⟨2015, 1, 1⟩ stichtag then
    bewilligt altfoerderung antragsberechtigt aufwand einkommen personen nahestehend tatsaechlich minderung
  else none

example : bewilligtAm ⟨2014, 12, 31⟩ true true 50000 43974 1 0 40 .keine = none := by decide
example : bewilligtAm ⟨2015, 1, 1⟩ true true 50000 43974 1 0 40 .keine = some true := by decide
example : bewilligtAm ⟨2015, 1, 1⟩ false true 50000 43974 1 0 40 .keine = some false := by decide

/-- Die Bewilligung gilt höchstens ein Jahr (§ 4). Lesart: die Zeit endet vor dem Jahrestag des Beginns. -/
def bewilligungsdauerZulaessig (von bis : Datum) : Bool := Datum.le von bis && Datum.lt bis (Datum.plusJahre von 1)

example : bewilligungsdauerZulaessig ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = true := by decide
example : bewilligungsdauerZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = false := by decide
example : bewilligungsdauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by decide

/-- Laufzeit, mit der die Rückzahlung berechnet wird (§ 2 Abs 4): die tatsächliche, mindestens jedoch 20 Jahre. -/
def tilgungsdauerJahre (tatsaechlich : Nat) : Nat := max tatsaechlich 20

example : tilgungsdauerJahre 15 = 20 := by decide
example : tilgungsdauerJahre 25 = 25 := by decide

/-- Anrechenbares Darlehen für ein Eigenheim in Cent (§ 2 Abs 3): höchstens 440 Euro je m² angemessener Nutzfläche. Der Text lässt nur
    Darlehen zu, die bis zur Benützungsbewilligung aufgenommen wurden; ein späteres wird der Berechnung nicht zugrunde gelegt, also `0`. -/
def darlehenAnrechenbar (darlehen flaeche : Nat) (vorBenuetzungsbewilligung : Bool) : Option Nat :=
  if vorBenuetzungsbewilligung then some (min darlehen (44000 * flaeche)) else some 0

/-- **Satz (Darlehensgrenze):** Ein anrechenbares Darlehen überschreitet 440 Euro je m² nie. -/
theorem darlehen_begrenzt (d f : Nat) :
    ∀ x, darlehenAnrechenbar d f true = some x → x ≤ 44000 * f := by
  intro x hx
  unfold darlehenAnrechenbar at hx
  simp at hx
  omega

example : darlehenAnrechenbar 30000000 100 true = some 4400000 := by decide
example : darlehenAnrechenbar 30000000 100 false = some 0 := by decide

end AustrianLawLean.NOeWBV1990
