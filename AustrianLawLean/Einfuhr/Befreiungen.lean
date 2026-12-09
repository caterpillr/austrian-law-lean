import AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer

/-!
# Steuerbefreiungen der Einfuhr: Reisefreimengen, Kleinsendungen (historisch), Rückwaren, Sonderregelung, Binnenmarkt (§ 6 Abs 4 bis 6 UStG 1994, Art. 6 Abs 3 Anhang)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (unverändert in der Fassung vom 1. Juni 2028), CC BY 4.0. Umsatzsteuergesetz 1994 (UStG 1994, BGBl. Nr. 663/1994,
Gesetzesnummer 10004873) § 6 (`NOR40273856`; bis 30. Juni 2021 `NOR40240451`, mit der Kleinsendungsbefreiung der Z 9), Anhang (Binnenmarkt; im RIS ein eigenes Gesetz, Gesetzesnummer 10004929) Art. 6 (`NOR40263812`).
§ 5 UStG regelt die Bemessungsgrundlage der Einfuhr (`Einfuhr.Einfuhrumsatzsteuer`), die Befreiungen der Einfuhr stehen in § 6 Abs 4 bis 6.

Zitate:
* **§ 6 Abs 4 Z 8 UStG:** „der Gegenstände, die nach den Art. 203 bis 207 des Zollkodex als Rückwaren frei von Einfuhrabgaben eingeführt werden können. Die Ausnahme von der Befreiung nach
  Art. 204 des Zollkodex gilt nicht. Die Steuerfreiheit ist ausgeschlossen, wenn der eingeführte Gegenstand a) vor der Einfuhr geliefert worden ist, b) auf Grund einer Hilfsgüterlieferung ins Ausland
  von der Umsatzsteuer entlastet worden ist oder c) im Rahmen einer steuerfreien Lieferung aus dem Gemeinschaftsgebiet ausgeführt worden ist. Dieser Ausschluß gilt nicht, wenn derjenige, der die
  Lieferung bewirkt hat, den Gegenstand zurückerhält und hinsichtlich dieses Gegenstandes in vollem Umfang zum Vorsteuerabzug berechtigt ist;“
* **§ 6 Abs 4 Z 9 UStG, geltende Fassung:** „der Gegenstände, für die die Umsatzsteuer im Rahmen der Sonderregelung gemäß § 25b zu erklären ist und für die spätestens bei der Abgabe der
  Einfuhrzollanmeldung die, für die Anwendung dieser Sonderregelung zu erteilende, Identifikationsnummer des Lieferers der zuständigen Zollstelle vorgelegt wurde.“
* **§ 6 Abs 4 Z 9 UStG, Fassung bis 30. Juni 2021 (`NOR40240451`):** „der Gegenstände, deren Gesamtwert 22 Euro nicht übersteigt. Von der Befreiung ausgenommen sind alkoholische Erzeugnisse, Parfums und
  Toilettewasser sowie Tabak und Tabakwaren. Bei der Berechnung des Gesamtwertes sind die Gegenstände, die nach anderen Bestimmungen innerhalb bestimmter Wertgrenzen oder Freimengen befreit sind,
  einzubeziehen.“
* **§ 6 Abs 5 lit a UStG:** „Tabakwaren für jeden Reisenden – ausgenommen in den Fällen der lit. b – bis zu folgenden Höchstmengen: – 200 Zigaretten oder – 100 Zigarillos oder – 50 Zigarren oder –
  250 Gramm Rauchtabak. Die Befreiung kann bei einem Reisenden auf jede Kombination der genannten Tabakwaren angewandt werden, sofern die ausgeschöpften prozentuellen Anteile der einzelnen Tabakwaren
  insgesamt 100% nicht übersteigen;“
* **§ 6 Abs 5 lit b UStG:** „Tabakwaren, die von Reisenden direkt von der schweizerischen Enklave Samnauntal eingeführt werden, für jeden Reisenden nur bis zu folgenden Höchstmengen: – 40 Zigaretten oder –
  20 Zigarillos oder – 10 Zigarren oder – 50 Gramm Rauchtabak.“
* **§ 6 Abs 5 lit c, d, e UStG:** „1 Liter Alkohol und alkoholische Getränke mit einem Alkoholgehalt von mehr als 22% vol oder unvergällter Ethylalkohol mit einem Alkoholgehalt von 80% vol oder mehr oder –
  2 Liter Alkohol und alkoholische Getränke mit einem Alkoholgehalt von höchstens 22% vol. Die Befreiung kann bei einem Reisenden auf jede Kombination der genannten Arten von Alkohol und alkoholischen
  Getränken angewandt werden, sofern die ausgeschöpften prozentuellen Anteile der einzelnen Arten insgesamt 100% nicht übersteigen; d) 4 Liter nicht schäumender Wein für jeden Reisenden; e) 16 Liter Bier
  für jeden Reisenden;“
* **§ 6 Abs 5 lit g UStG:** „andere als die in lit. a bis f genannten Waren, deren Gesamtwert 300 Euro je Reisenden nicht übersteigt; für Flugreisende beträgt dieser Schwellenwert 430 Euro. Flugreisende
  sind Passagiere, die im Luftverkehr mit Ausnahme der privaten nichtgewerblichen Luftfahrt reisen. Für Reisende unter 15 Jahren verringert sich dieser Schwellenwert generell auf 150 Euro. Der Wert einer
  Ware darf bei Anwendung der Schwellenwerte nicht aufgeteilt werden.“ Weiter: „Die Befreiungen nach lit. a bis e gelten nicht für Reisende unter 17 Jahren.“
* **§ 6 Abs 5 vorletzter Satz UStG:** „Einfuhren gelten als nichtgewerblich im Sinne dieser Bestimmung, wenn sie – gelegentlich erfolgen, – sich ausschließlich aus Waren zusammensetzen, die zum persönlichen
  Ge- oder Verbrauch des Reisenden oder seiner Familienangehörigen oder als Geschenk bestimmt sind und – Art und Menge der Waren nicht darauf schließen lassen, dass die Einfuhr aus gewerblichen Gründen erfolgt.“
* **§ 6 Abs 6 lit e UStG:** „andere als die in lit. a bis d genannten Waren, deren Gesamtwert 40 Euro nicht übersteigt.“ (für Personen mit gewöhnlichem Wohnsitz im Grenzgebiet, Grenzarbeitnehmer und Besatzungen)
* **Art. 6 Abs 3 Anhang UStG:** „Steuerfrei ist die Einfuhr der Gegenstände, die vom Anmelder im Anschluß an die Einfuhr unmittelbar zur Ausführung von innergemeinschaftlichen Lieferungen (Art. 7) verwendet
  werden; der Anmelder hat das Vorliegen der Voraussetzungen des Art. 7 buchmäßig nachzuweisen. Die Befreiung ist nur anzuwenden, wenn derjenige, für dessen Unternehmen der Gegenstand eingeführt worden ist,
  die anschließende innergemeinschaftliche Lieferung tätigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "UStG 1994 §6" --gericht Vwgh --text` ergab keine Entscheidung zu den Befreiungen der Einfuhr (§ 6 Abs 4 bis 6); die Treffer betreffen die Befreiungen des Abs 1 für inländische Umsätze.
Für die Einfuhr gilt nach VwGH Ro 2022/15/0002 (siehe `Einfuhr.Einfuhrumsatzsteuer`), dass der Tatbestand der Einfuhr nach dem Wortlaut des § 1 Abs 1 Z 3 zu bestimmen ist. Gefestigte Rechtsprechung zu den
Reisefreimengen liegt nicht vor; die Zahlen des Falls und der Beispiele sind Gesetzestext.

## Befunde

* **Steuerfrei, nicht nicht steuerbar:** Die Einfuhr ist nach § 1 Abs 1 Z 3 steuerbar; die Befreiungen des § 6 Abs 4 bis 6 nehmen sie von der Steuer aus (`eust_mit_befreiung`). Bei befreiter Einfuhr
  ist die Steuer 0, der abziehbare Betrag aus der Einfuhr ist daher 0 (`befreite_einfuhr_kein_abzug`).
* **Reisefreimengen sind Kombinationsgrenzen:** Die Anteile der Tabakwaren und die Anteile des Alkohols summieren sich je Gruppe bis höchstens 100 Prozent (`tabakBefreit`, `alkoholBefreit`); 100 Zigaretten
  und 25 Zigarren sind genau 100 Prozent. Wein (4 Liter) und Bier (16 Liter) sind je eigene Mengen.
* **Die Wertgrenze der anderen Waren hängt von Alter und Verkehrsmittel ab (`schwelle`):** 300 Euro, für Flugreisende 430 Euro, unter 15 Jahren 150 Euro (auch für Flugreisende, „generell“); unter 17 Jahren
  gibt es keine Mengenbefreiung für Tabak, Alkohol, Wein und Bier (`unter17_keine_mengenbefreiung`).
* **Die Kleinsendungsgrenze von 22 Euro ist seit 1. Juli 2021 aufgehoben (`kleinsendungBefreit`, `kleinsendung_nie_nach_juni_2021`):** Bis 30. Juni 2021 waren Gegenstände bis 22 Euro Gesamtwert steuerfrei, ausgenommen alkoholische Erzeugnisse,
  Parfums, Toilettewasser und Tabak; ab 1. Juli 2021 gibt es sie nicht mehr, auch nicht für den Wert von 21,99 Euro.
* **Rückwaren:** Die Steuerfreiheit ist ausgeschlossen, wenn der Gegenstand vor der Einfuhr geliefert wurde, durch Hilfsgüterlieferung entlastet war oder in einer steuerfreien Lieferung ausgeführt wurde; diese
  Ausschlüsse gelten nicht, wenn der Lieferer den Gegenstand zurückerhält und voll zum Vorsteuerabzug berechtigt ist (`rueckwareBefreit`).

**Annahmen und Lesarten:**
(1) Bei den anderen Waren (lit g) sind zwei Lesarten möglich, welche gilt, ist offen. *Alles oder nichts* (`andereWarenBefreit`): Die Waren sind nur befreit, wenn ihr Gesamtwert die Schwelle nicht übersteigt („Waren, deren Gesamtwert … nicht übersteigt“).
*Teilbefreiung der Reihe nach* (`teilbefreit`): Die Waren werden bis zur Schwelle befreit, eine einzelne Ware wird nicht aufgeteilt. Für die zweite Lesart spricht der Satz „Der Wert einer Ware darf bei Anwendung der Schwellenwerte nicht aufgeteilt werden“: Er hätte
bei „alles oder nichts“ keinen Anwendungsfall. Für die erste spricht der Anfang des Satzes („Waren, deren Gesamtwert … nicht übersteigt“). Der Wortlaut entscheidet es nicht; Rechtsprechung dazu fand sich nicht, amtliche Hinweise (BMF, oesterreich.gv.at) sagen nur, dass bei Überschreiten angemeldet werden muss
(Issue-Kandidat, siehe Review zu AP 120). (2) Die Einfuhr gilt als nichtgewerblich nur, wenn alle drei Merkmale vorliegen (`Nichtgewerblich`). (3) Ob jemand zu den Personen des Abs 6 zählt (Grenzgebiet, Grenzarbeitnehmer,
Besatzung) und ob der Nachweis nach dem vorletzten Satz des Abs 6 gelingt, ist Eingabe (`abs6Regel`).
(4) Die Gegenstände der Verordnung (EG) Nr. 1186/2009 (Z 4) und die Verwendung im Zollrecht (Z 5, 7) sind Eingaben, nicht Inhalt der Datenbank des RIS.

## Nicht modelliert

Z 1 bis 3a, 6, 10, 11, die Verordnung (EG) Nr. 1186/2009 im Einzelnen (Z 4 lit a bis o), die Befreiungen der Z 5 und 7 (Verweise auf Zollrecht), die Höchstmengen des Abs 6 lit a bis d (Alternativen
„oder“; ob sie sich kombinieren lassen, sagt der Wortlaut nicht), Kraftstoff (Abs 5 lit f), persönliches Gepäck im Einzelnen, Arzneimittel und das vorübergehend eingeführte Gepäck (außer Ansatz), der Nachweis
in der Zollanmeldung, die Vertretung nach Art. 6 Abs 3 lit a bis c Anhang im Einzelnen (nur als Bedingungen), Art. 6 Abs 2 Anhang (innergemeinschaftlicher Erwerb), die Einfuhr von Gold und die Sonderregelung
des § 25b im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Einfuhr.Befreiungen

open AustrianLawLean.Einfuhr.Zoll (monat)
open AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer (Gegenstand einfuhrumsatzsteuer vorsteuerAbzug Abzug)

/-! ## Steuerbar, aber steuerfrei -/

/-- § 1 Abs 1 Z 3 mit den Befreiungen des § 6 Abs 4 bis 6: Ist die Einfuhr befreit, ist die Steuer 0; sonst die Steuer nach `Einfuhr.Einfuhrumsatzsteuer.einfuhrumsatzsteuer`. -/
def eustMitBefreiung (befreit : Bool) (g : Gegenstand) : Nat := if befreit then 0 else einfuhrumsatzsteuer g

/-- Definitionssatz, ausgewiesen: Befreit gibt 0, nicht befreit gibt die volle Steuer. -/
theorem eust_mit_befreiung (g : Gegenstand) :
    eustMitBefreiung true g = 0 ∧ eustMitBefreiung false g = einfuhrumsatzsteuer g := by
  simp [eustMitBefreiung]

/-- Bei befreiter Einfuhr ist die Steuer 0: Der Vorsteuerabzug aus der Einfuhr (§ 12 Abs 1 Z 2) ist höchstens die Steuer, also ist ein abziehbarer Betrag 0. -/
theorem befreite_einfuhr_kein_abzug (a e v : Bool) (n : Nat) (g : Bool) (f : AustrianLawLean.UStG.Vorsteuer.Fahrzeug) (x : Nat)
    (h : vorsteuerAbzug 0 a e v n g f = .abziehbar x) : x = 0 := by
  have := Einfuhr.Einfuhrumsatzsteuer.abzug_hoechstens_einfuhrumsatzsteuer 0 a e v n g f x h
  omega

/-! ## Reisefreimengen (§ 6 Abs 5) -/

/-- Die Merkmale der nichtgewerblichen Einfuhr (§ 6 Abs 5 vorletzter Satz): alle drei sind nötig. -/
structure Nichtgewerblich where
  /-- Die Einfuhr erfolgt gelegentlich. -/
  gelegentlich : Bool
  /-- Die Waren sind zum persönlichen Ge- oder Verbrauch des Reisenden, seiner Familienangehörigen oder als Geschenk bestimmt. -/
  persoenlicherGebrauch : Bool
  /-- Art und Menge der Waren lassen nicht auf gewerbliche Gründe schließen. -/
  keinGewerblicherSchluss : Bool
  deriving DecidableEq, Repr

/-- Alle drei Merkmale liegen vor. -/
def Nichtgewerblich.ok (n : Nichtgewerblich) : Bool := n.gelegentlich && n.persoenlicherGebrauch && n.keinGewerblicherSchluss

/-- Fehlt eines der drei Merkmale, ist die Einfuhr nicht nichtgewerblich. -/
theorem nichtgewerblich_alle_drei (n : Nichtgewerblich) :
    n.ok = true ↔ (n.gelegentlich = true ∧ n.persoenlicherGebrauch = true ∧ n.keinGewerblicherSchluss = true) := by
  rcases n with ⟨a, b, c⟩
  cases a <;> cases b <;> cases c <;> decide

/-- Tabakwaren eines Reisenden. -/
structure Tabak where
  zigaretten : Nat
  zigarillos : Nat
  zigarren : Nat
  /-- Rauchtabak in Gramm. -/
  rauchtabakGramm : Nat
  deriving DecidableEq, Repr

/-- Der ausgeschöpfte Anteil der Höchstmengen in Promille (Abs 5 lit a: 200, 100, 50 Stück, 250 Gramm; lit b, Samnauntal: 40, 20, 10 Stück, 50 Gramm). -/
def tabakPromille (samnaun : Bool) (t : Tabak) : Nat :=
  if samnaun then 25 * t.zigaretten + 50 * t.zigarillos + 100 * t.zigarren + 20 * t.rauchtabakGramm
  else 5 * t.zigaretten + 10 * t.zigarillos + 20 * t.zigarren + 4 * t.rauchtabakGramm

/-- § 6 Abs 5 lit a, b: Die Tabakwaren sind befreit, wenn die ausgeschöpften Anteile insgesamt 100 Prozent nicht übersteigen (Kombinationsregel). -/
def tabakBefreit (samnaun : Bool) (t : Tabak) : Bool := decide (tabakPromille samnaun t ≤ 1000)

/-- Zigaretten allein: 200 Stück sind genau 100 Prozent, 201 Stück übersteigen es; 100 Zigaretten und 25 Zigarren sind genau 100 Prozent, ein Gramm Rauchtabak mehr nicht;
    über das Samnauntal sind 40 Zigaretten genau 100 Prozent, 41 nicht. -/
example : tabakBefreit false ⟨200, 0, 0, 0⟩ = true ∧ tabakBefreit false ⟨201, 0, 0, 0⟩ = false ∧
    tabakBefreit false ⟨100, 0, 25, 0⟩ = true ∧ tabakBefreit false ⟨100, 0, 25, 1⟩ = false ∧
    tabakBefreit true ⟨40, 0, 0, 0⟩ = true ∧ tabakBefreit true ⟨41, 0, 0, 0⟩ = false := by decide

/-- Wer 100 Prozent bereits mit Zigaretten ausschöpft (200 Stück), darf kein Gramm Rauchtabak dazunehmen. -/
theorem tabak_kombination (n : Nat) (h : 200 ≤ n) : tabakBefreit false ⟨n, 0, 0, 1⟩ = false := by
  simp only [tabakBefreit, tabakPromille]
  simp
  omega

/-- Alkohol: Milliliter über 22 Prozent vol (oder unvergällter Ethylalkohol ab 80 Prozent vol) und bis 22 Prozent vol. -/
structure Alkohol where
  starkMl : Nat
  schwachMl : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 5 lit c: 1 Liter stark oder 2 Liter schwach, in beliebiger Kombination bis insgesamt 100 Prozent: `2 * stark + schwach ≤ 2000` Milliliter. -/
def alkoholBefreit (a : Alkohol) : Bool := decide (2 * a.starkMl + a.schwachMl ≤ 2000)

/-- § 6 Abs 5 lit d: 4 Liter nicht schäumender Wein. -/
def weinBefreit (ml : Nat) : Bool := decide (ml ≤ 4000)

/-- § 6 Abs 5 lit e: 16 Liter Bier. -/
def bierBefreit (ml : Nat) : Bool := decide (ml ≤ 16000)

example : alkoholBefreit ⟨1000, 0⟩ = true ∧ alkoholBefreit ⟨1001, 0⟩ = false ∧ alkoholBefreit ⟨0, 2000⟩ = true ∧
    alkoholBefreit ⟨500, 1000⟩ = true ∧ alkoholBefreit ⟨500, 1001⟩ = false ∧
    weinBefreit 4000 = true ∧ weinBefreit 4001 = false ∧ bierBefreit 16000 = true ∧ bierBefreit 16001 = false := by decide

/-- Die Schwelle für andere Waren in Cent (§ 6 Abs 5 lit g): 300 Euro, für Flugreisende 430 Euro, für Reisende unter 15 Jahren generell 150 Euro. -/
def schwelle (alter : Nat) (flugreisender : Bool) : Nat :=
  if alter < 15 then 15000 else if flugreisender then 43000 else 30000

/-- Die Schwelle eines Reisenden unter 15 Jahren ist 150 Euro, auch für Flugreisende, sonst 300 oder 430 Euro. -/
example : schwelle 14 true = 15000 ∧ schwelle 14 false = 15000 ∧ schwelle 15 true = 43000 ∧ schwelle 15 false = 30000 ∧ schwelle 40 false = 30000 := by decide

/-- Die Schwelle ist nie höher als 430 Euro und nie niedriger als 150 Euro. -/
theorem schwelle_zwischen (alter : Nat) (f : Bool) : 15000 ≤ schwelle alter f ∧ schwelle alter f ≤ 43000 := by
  unfold schwelle
  split <;> (try split) <;> omega

/-- § 6 Abs 5 lit g, Lesart „alles oder nichts“ (Annahme 1): Die anderen Waren sind befreit, wenn ihr Gesamtwert die Schwelle nicht übersteigt und die Einfuhr nichtgewerblich ist. -/
def andereWarenBefreit (n : Nichtgewerblich) (alter : Nat) (flugreisender : Bool) (werte : List Nat) : Bool :=
  n.ok && decide (werte.sum ≤ schwelle alter flugreisender)

/-- Ein Reisender (40 Jahre, kein Flugreisender): Waren 200 und 100 Euro sind genau an der Schwelle befreit (300 Euro), 200 und 101 Euro nicht; als Flugreisender sind es 430 Euro. Ohne Nichtgewerblichkeit nie. -/
example : andereWarenBefreit ⟨true, true, true⟩ 40 false [20000, 10000] = true ∧
    andereWarenBefreit ⟨true, true, true⟩ 40 false [20000, 10101] = false ∧
    andereWarenBefreit ⟨true, true, true⟩ 40 true [20000, 10101] = true ∧
    andereWarenBefreit ⟨true, true, true⟩ 40 true [30000, 13001] = false ∧
    andereWarenBefreit ⟨true, true, false⟩ 40 false [100] = false := by decide

/-- Ein Reisender unter 15 Jahren: ab 150 Euro Gesamtwert keine Befreiung, auch im Flugzeug. -/
example : andereWarenBefreit ⟨true, true, true⟩ 14 true [15000] = true ∧ andereWarenBefreit ⟨true, true, true⟩ 14 true [15001] = false := by decide

/-- Ein Schritt der Zuteilung in der Lesart der Teilbefreiung (Annahme 1): Die Ware wird befreit, wenn der bisher befreite Wert mit ihr die Schwelle nicht übersteigt; sonst ist sie steuerpflichtig.
    Die Ware wird nicht aufgeteilt. Das Paar ist (befreiter Wert, steuerpflichtiger Wert). -/
def schritt (schwelle : Nat) (p : Nat × Nat) (w : Nat) : Nat × Nat :=
  if p.1 + w ≤ schwelle then (p.1 + w, p.2) else (p.1, p.2 + w)

/-- Lesart der Teilbefreiung: Waren der Reihe nach (in der Reihenfolge der Anmeldung) befreien, bis die Schwelle erreicht ist. Gibt (befreiter Wert, steuerpflichtiger Wert). -/
def teilbefreit (schwelle : Nat) (werte : List Nat) : Nat × Nat := werte.foldl (schritt schwelle) (0, 0)

private theorem teilbefreit_aux (s : Nat) (l : List Nat) : ∀ p : Nat × Nat, p.1 ≤ s →
    (l.foldl (schritt s) p).1 ≤ s ∧ (l.foldl (schritt s) p).1 + (l.foldl (schritt s) p).2 = p.1 + p.2 + l.sum := by
  induction l with
  | nil => intro p hp; simp [hp]
  | cons w l ih =>
    intro p hp
    simp only [List.foldl_cons, List.sum_cons]
    by_cases h : p.1 + w ≤ s
    · have h1 := ih (p.1 + w, p.2) h
      simp only [schritt, h, ite_true] at h1 ⊢
      refine ⟨h1.1, ?_⟩
      omega
    · have h1 := ih (p.1, p.2 + w) hp
      simp only [schritt, h, ite_false] at h1 ⊢
      refine ⟨h1.1, ?_⟩
      omega

/-- In der Lesart der Teilbefreiung ist der befreite Wert nie höher als die Schwelle. -/
theorem teilbefreit_hoechstens_schwelle (s : Nat) (l : List Nat) : (teilbefreit s l).1 ≤ s := by
  have := teilbefreit_aux s l (0, 0) (Nat.zero_le _)
  exact this.1

/-- Befreiter und steuerpflichtiger Wert ergeben zusammen den Gesamtwert (nichts geht verloren). -/
theorem teilbefreit_summe (s : Nat) (l : List Nat) : (teilbefreit s l).1 + (teilbefreit s l).2 = l.sum := by
  have := teilbefreit_aux s l (0, 0) (Nat.zero_le _)
  unfold teilbefreit
  simpa using this.2

/-- Liegt der Gesamtwert unter der Schwelle, ist alles befreit; beide Lesarten stimmen dann überein (Beispiel). Darüber unterscheiden sie sich:
    Waren zu 200, 150 und 50 Euro bei der Schwelle von 300 Euro: „alles oder nichts“: nichts befreit; Teilbefreiung 200 und 50 Euro befreit (250), 150 Euro steuerpflichtig. -/
example : teilbefreit 30000 [10000, 5000] = (15000, 0) ∧ teilbefreit 30000 [20000, 15000, 5000] = (25000, 15000) ∧
    andereWarenBefreit ⟨true, true, true⟩ 40 false [20000, 15000, 5000] = false := by decide

/-- Reisende unter 17 Jahren: Die Befreiungen nach lit. a bis e (Tabak, Alkohol, Wein, Bier) gelten nicht; die Menge ist die Eingabe, das Ergebnis ist immer „nicht befreit“. -/
def mengenBefreit (alter : Nat) (mengeInnerhalbHoechstmenge : Bool) : Bool := decide (17 ≤ alter) && mengeInnerhalbHoechstmenge

theorem unter17_keine_mengenbefreiung (alter : Nat) (b : Bool) (h : alter < 17) : mengenBefreit alter b = false := by
  simp [mengenBefreit]
  omega

example : mengenBefreit 16 true = false ∧ mengenBefreit 17 true = true ∧ mengenBefreit 17 false = false := by decide

/-- § 6 Abs 6 lit e (Grenzgebiet, Grenzarbeitnehmer, Besatzungen): andere Waren bis 40 Euro Gesamtwert (4000 Cent) statt der Schwelle des Abs 5. `abs6Regel` ist die Eingabe,
    ob die Person zu diesem Kreis zählt und der Nachweis des vorletzten Satzes nicht gelingt (Annahme 3). -/
def schwelleAbs6 (abs6Regel : Bool) (alter : Nat) (flugreisender : Bool) : Nat :=
  if abs6Regel then 4000 else schwelle alter flugreisender

example : schwelleAbs6 true 40 false = 4000 ∧ schwelleAbs6 false 40 false = 30000 ∧ schwelleAbs6 false 40 true = 43000 := by decide

/-! ## Kleinsendungen: 22 Euro bis 30. Juni 2021 (historisch) -/

/-- § 6 Abs 4 Z 9 in der Fassung bis 30. Juni 2021 (`NOR40240451`): Gegenstände bis 22 Euro Gesamtwert (2200 Cent) waren steuerfrei, ausgenommen alkoholische Erzeugnisse, Parfums, Toilettewasser, Tabak
    und Tabakwaren; bei der Berechnung des Gesamtwerts sind anderweitig befreite Gegenstände einzubeziehen. Ab 1. Juli 2021 gibt es die Befreiung nicht mehr. `m` ist der Monat (`monat jahr mon`),
    `ausgenommeneWare`: eine der ausgenommenen Warenarten. -/
def kleinsendungBefreit (m : Nat) (gesamtwert : Nat) (ausgenommeneWare : Bool) : Bool :=
  decide (m ≤ monat 2021 6) && decide (gesamtwert ≤ 2200) && !ausgenommeneWare

/-- Ab Juli 2021 nie befreit, gleich wie klein der Wert ist. -/
theorem kleinsendung_nie_nach_juni_2021 (m w : Nat) (a : Bool) (h : monat 2021 7 ≤ m) : kleinsendungBefreit m w a = false := by
  have h' : ¬ (m ≤ monat 2021 6) := by
    unfold monat at *
    omega
  simp [kleinsendungBefreit, h']

/-- Jeder Ausgang: 22 Euro im Juni 2021 befreit; 22,01 Euro nicht; Parfum nicht; derselbe Wert im Juli 2021 nicht mehr. -/
example : kleinsendungBefreit (monat 2021 6) 2200 false = true ∧ kleinsendungBefreit (monat 2021 6) 2201 false = false ∧
    kleinsendungBefreit (monat 2021 6) 1000 true = false ∧ kleinsendungBefreit (monat 2021 7) 2199 false = false := by decide

/-! ## Rückwaren (§ 6 Abs 4 Z 8) -/

/-- § 6 Abs 4 Z 8: Rückwaren sind steuerfrei, wenn sie nach den Art. 203 bis 207 des Zollkodex als Rückwaren abgabenfrei eingeführt werden können (Eingabe `zollrechtlichRueckware`) und kein Ausschluss
    (lit a bis c) vorliegt; der Ausschluss gilt nicht, wenn der Lieferer den Gegenstand zurückerhält und voll zum Vorsteuerabzug berechtigt ist. -/
def rueckwareBefreit (zollrechtlichRueckware geliefertVorEinfuhr hilfsgueterEntlastet steuerfreiAusgefuehrt lieferantErhaeltZurueck vollerVorsteuerabzug : Bool) : Bool :=
  zollrechtlichRueckware && (!(geliefertVorEinfuhr || hilfsgueterEntlastet || steuerfreiAusgefuehrt) || (lieferantErhaeltZurueck && vollerVorsteuerabzug))

/-- Ohne die zollrechtliche Rückwarenbefreiung nie. -/
theorem rueckware_braucht_zollrecht (a b c d e : Bool) : rueckwareBefreit false a b c d e = false := by
  simp [rueckwareBefreit]

/-- Jeder Ausgang: ohne Ausschluss befreit; vor der Einfuhr geliefert nicht; der Ausschluss entfällt bei Rückerhalt mit vollem Vorsteuerabzug; Rückerhalt ohne vollen Vorsteuerabzug hilft nicht. -/
example : rueckwareBefreit true false false false false false = true ∧ rueckwareBefreit true true false false false false = false ∧
    rueckwareBefreit true true false false true true = true ∧ rueckwareBefreit true true false false true false = false ∧
    rueckwareBefreit true false false true false false = false := by decide

/-! ## Sonderregelung § 25b (§ 6 Abs 4 Z 9, geltende Fassung) -/

/-- § 6 Abs 4 Z 9: steuerfrei sind Gegenstände, für die die Umsatzsteuer in der Sonderregelung des § 25b zu erklären ist und für die spätestens bei der Abgabe der Einfuhrzollanmeldung die Identifikationsnummer des
    Lieferers der Zollstelle vorgelegt wurde. Das Ergebnis ist die Eingabe `Einfuhr.Zoll.Sendung.mwStBefreitNachSonderregelung` für die Pauschale. -/
def sonderregelungBefreit (sonderregelungZuErklaeren identifikationsnummerRechtzeitigVorgelegt : Bool) : Bool :=
  sonderregelungZuErklaeren && identifikationsnummerRechtzeitigVorgelegt

/-- Beide Voraussetzungen sind nötig; die Nummer erst nach der Anmeldung genügt nicht. -/
example : sonderregelungBefreit true true = true ∧ sonderregelungBefreit true false = false ∧ sonderregelungBefreit false true = false := by decide

/-! ## Einfuhr vor innergemeinschaftlicher Lieferung (Art. 6 Abs 3 Anhang) -/

/-- Art. 6 Abs 3 Anhang: Steuerfrei ist die Einfuhr von Gegenständen, die der Anmelder anschließend unmittelbar zu einer innergemeinschaftlichen Lieferung verwendet; Voraussetzungen: buchmäßiger Nachweis des Art. 7,
    die anschließende Lieferung tätigt der, für dessen Unternehmen eingeführt wurde, und der Schuldner liefert zum Zeitpunkt der Einfuhr die Umsatzsteuer-Identifikationsnummer (inländische oder des Steuervertreters), die
    des Abnehmers in einem anderen Mitgliedstaat und den Nachweis der Beförderung ins übrige Gemeinschaftsgebiet. -/
def binnenmarktBefreit (unmittelbarFuerIGL buchmaessigerNachweis lieferantIstImporteur uidInland uidAbnehmer nachweisBefoerderung : Bool) : Bool :=
  unmittelbarFuerIGL && buchmaessigerNachweis && lieferantIstImporteur && uidInland && uidAbnehmer && nachweisBefoerderung

/-- Fehlt eine einzige Voraussetzung, ist die Einfuhr nicht befreit (Beispiel für jede). -/
example : binnenmarktBefreit true true true true true true = true ∧ binnenmarktBefreit false true true true true true = false ∧
    binnenmarktBefreit true false true true true true = false ∧ binnenmarktBefreit true true false true true true = false ∧
    binnenmarktBefreit true true true false true true = false ∧ binnenmarktBefreit true true true true false true = false ∧
    binnenmarktBefreit true true true true true false = false := by decide

/-- Die Befreiung gilt nur mit Nachweis der Beförderung ins übrige Gemeinschaftsgebiet. -/
theorem binnenmarkt_braucht_befoerderungsnachweis (a b c d e : Bool) : binnenmarktBefreit a b c d e false = false := by
  simp [binnenmarktBefreit]

/-- Ein Beispielgegenstand: Zollwert 100 Euro, Zoll 5 Euro, Normalsatz. Befreit nach Art. 6 Abs 3 Anhang: Steuer 0; sonst 21 Euro (ohne Nebenkosten). -/
example : eustMitBefreiung true { zollwert := 10000, abgabenAusland := 0, zoll := 500, verbrauchsteuern := 0, nebenkosten := 0, satz := .normal } = 0 ∧
    eustMitBefreiung false { zollwert := 10000, abgabenAusland := 0, zoll := 500, verbrauchsteuern := 0, nebenkosten := 0, satz := .normal } = 2100 := by decide

end AustrianLawLean.Einfuhr.Befreiungen
