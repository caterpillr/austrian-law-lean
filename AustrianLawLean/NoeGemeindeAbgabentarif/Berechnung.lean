import AustrianLawLean.NoeGemeindeAbgabentarif.Tarif
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Gemeinde-Verwaltungsabgaben: Höchstbetrag, zusammengesetzte Posten, Entstehen und Pflicht

Keine Rechtsauskunft. Siehe README.

Fassung: NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz (Gesetzesnummer 20000568), § 1 (`LNO40004112`), § 2 (`LNO40063399`),
§ 4 (`LNO40004115`), § 5 (`LNO40004116`), § 8 (`LNO40004119`), geltende Fassung am 31. 12. 2026; Tarife wie in `Tarif`.

Zitate (Wortlaut RIS):
* § 1 Abs 1 (`LNO40004112`): „Die Parteien haben in den Angelegenheiten der Landes- und Gemeindeverwaltung für die Verleihung von
  Berechtigungen und sonstige auch in ihrem Privatinteresse liegende Amtshandlungen der Behörden Verwaltungsabgaben zu entrichten,
  soferne die Freiheit von derlei Abgaben nicht ausdrücklich durch Gesetz festgesetzt ist.“
* § 2 Abs 1 (`LNO40063399`): „Die Abgabe darf im einzelnen Falle € 1.000,–“ (Fortsetzung für besondere Angelegenheiten); der
  Betrag ist für die Gemeinden 1.417 Euro (2026) bzw. 1.462 Euro (2027).
* § 4 Abs 1 (`LNO40004115`): „Die Verpflichtung zur Entrichtung der Verwaltungsabgabe tritt in dem Zeitpunkt ein, in dem die
  Berechtigung rechtskräftig verliehen ist oder die Amtshandlung vorgenommen wird.“
* § 4 Abs 2: „Eine im voraus entrichtete Verwaltungsabgabe ist rückzuerstatten, wenn die Berechtigung nicht verliehen wird oder die
  Amtshandlung unterbleibt.“
* § 5 Abs 1 (`LNO40004116`): „so sind die festgesetzten Verwaltungsabgaben nebeneinander zu entrichten.“ Abs 2: „so ist die
  Verwaltungsabgabe nur einmal zu entrichten, doch sind die Parteien Gesamtschuldner.“
* § 8 (`LNO40004119`): „Die Verwaltungsabgabe ist nur soweit einzuheben, als dadurch der notwendige Unterhalt des Beteiligten und
  der Personen, für die sie nach dem Gesetze zu sorgen hat, nicht gefährdet wird.“

## Geltungsbeginn

§ 1 und § 4 gelten in der Fassung vom 1. 1. 2015, § 2 in der Fassung vom 8. 11. 2022 (LGBl. Nr. 70/2022), §§ 5 und 8 seit
1. 1. 2015. Die Tarife 2026 und 2027 gelten im jeweiligen Kalenderjahr; maßgebend ist der Tag, an dem die Pflicht entsteht
(`entstehtAm`). § 11 Abs 2 ließ die Tarife 2022 bis zur ersten Änderung fortgelten; für 2026 und 2027 ohne Wirkung. Funktionen mit
`stichtag` liefern außerhalb von 2026 und 2027 nichts.

## Rechtsprechung

* LVwG NÖ LVwG-AV-412/001-2026 vom 7. 7. 2026 (ECLI:AT:LVWGNI:2026:LVwG.AV.412.001.2026, zu § 1 Abs 1): »woraus sich noch deutlicher als aus § 14 TP 6 GebG ergibt, dass ein teilweises Privatinteresse für die Vorschreibung der Verwaltungsabgabe ausreichend ist«. `Fall.privatinteresse` ist daher schon bei teilweisem Privatinteresse `ja`.
* VwGH Ra 2019/02/0041 vom 14. 6. 2019 (ECLI:AT:VWGH:2019:RA2019020041.L00, zu § 5): »Für die Frage, ob mehrere Bewilligungen
  gegeben sind, kommt es darauf an, ob das rechtliche Schicksal der beantragten Bewilligungen verschieden sein kann. Ferner ist
  maßgeblich, ob die Bewilligungen unabhängig voneinander in Anspruch genommen werden können«. Umgesetzt in `mehrereBewilligungen`.
* Die Abfrage „LGdVwAbgG NÖ 1975“ mit §§ 4 und 8 beim VwGH und LVwG ergab am 31. 12. 2026 keinen Rechtssatz.

## Befunde

* **Tarifpost 29 ist 2027 enger:** Sie nennt ‚Neu- und Zubauten von Gebäuden‘, 2026 nur ‚Neu- und Zubauten‘.
* **Der Höchstbetrag deckelt auch die Baubewilligung je Quadratmeter** (Lesart: ‚im einzelnen Falle‘ ist die einzelne Abgabe nach
  einer Tarifpost). Ab 2437 m² neuer Geschoßfläche (2027) sind es 1.462,00 Euro, ab dort kostet die nachträgliche Bewilligung eines
  konsenslosen Gebäudes (doppelter Ansatz) dasselbe wie die rechtzeitige (`nachtraeglich_wie_regulaer`); das Doppelte erreicht den
  Deckel schon ab 1219 m².
* **Zwei Drittel bei Änderungen großer Veranstaltungsstätten gehen nicht auf:** Über 500 Personen sind es 2027 zwei Drittel von
  131 Euro und 2026 von 127 Euro; der Tarif sagt nicht, wie zu runden ist (`aenderung_gross_offen`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Tarifpost 14: lit b nennt das Abstellen fahrunfähiger Fahrzeuge ‚für länger als 3 Tage‘, lit d ‚alle anderen Tatbestände‘. Für
  kürzeres Abstellen gäbe der Wortlaut den höheren Satz der lit d oder, wenn dafür nichts zu bewilligen ist, keine Abgabe. Das
  Modell lässt es offen (`abstellen`).
* Tarifpost 29: ‚für jeden Quadratmeter‘ sagt nichts zu Bruchteilen; das Modell antwortet bei Bruchteilen nur, wenn sie den Betrag
  nicht ändern.
* Tarifposten 29 und 31 (2027): Nr. 31 nennt jede Bewilligung im vereinfachten Verfahren; ein Gebäude in diesem Verfahren könnte
  unter beide fallen. Die Zuordnung ist Eingabe.

## Annahmen

* Straßenarbeiten: Der erste Tag der Befristung zählt mit (1. 3. bis 7. 3. ist eine Woche, bis 8. 3. länger; ein Monat ab 1. 3.
  reicht bis 31. 3.). Zählt man wie bei Fristen ab dem Tag nach dem ersten, verschieben sich die Grenzen um einen Tag. Fehlt
  der entsprechende Tag im Zielmonat (ab 29. 1. bis 28. 2.), bleibt der Betrag offen, wenn die beiden Zählungen verschieden ausgehen.

## Nicht modelliert

* § 1 Abs 1a (Absehen von der Vorschreibung bei Notstand, Ermessen der Behörde), § 1 Abs 2 (Begriffe), § 2 Abs 2 bis 4, § 3
  (Einhebung), §§ 6, 7, 9 bis 11 (Verfahren, Vollstreckung, Übergang der Tarife 2022).
* Die anderen Höchstbeträge des § 2 Abs 1 (Naturschutz, Glücksspiel, Ausländergrundverkehr).
* Ob eine Vorauszahlung verlangt wird (§ 4 Abs 2 Satz 1).
-/

/-!
@nicht-modelliert 20000568/p1/abs1a: Absehen von der Vorschreibung bei Notstand, Ermessen der Behörde
@nicht-modelliert 20000568/p1/abs2: Begriff der Landes- und Gemeinde-Verwaltungsabgaben
@nicht-modelliert 20000568/p2/abs1/satz1: Ermächtigung und Vorgaben für die Tarifverordnung
@nicht-modelliert 20000568/p2/abs2: Abstufung bei der Staatsbürgerschaft (Landestarif)
@nicht-modelliert 20000568/p2/abs3: Bemessung bei statischen Berechnungen, Vorgabe für den Tarif
@nicht-modelliert 20000568/p2/abs4: Fortbestand der Pflicht bei Änderung einer im Tarif genannten Vorschrift; ob der Tatbestand unverändert blieb, ist eine Frage des Einzelfalls
@nicht-modelliert 20000568/p4/abs2/satz1: Pflicht zur Vorauszahlung nach Zweckmäßigkeit (Ermessen)
-/

-- Modultabelle: NÖ Gemeinde-Verwaltungsabgaben: Höchstbetrag 1.417 und 1.462 Euro, Baubewilligung je m² mit Mindestbetrag, doppelte und halbe Ansätze, zwei Drittel, Arbeiten an der Straße je Monat, Feilbietung 1,5 %, §§ 1, 4, 5, 8 NÖ LGVwAbgG; VwGH Ra 2019/02/0041 | `nachtraeglich_wie_regulaer`, `aenderung_gross_offen`, `feilbietung_grenzen`

namespace AustrianLawLean.NoeGemeindeAbgabentarif

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Ein Ergebnis in Cent, oder warum es keinen Betrag gibt. -/
inductive Gebuehr where
  | cent (n : Nat)
  /-- Die Tarifpost ist im Tarif des Jahres entfallen. -/
  | keinePost
  /-- Der Tarif gibt keinen eindeutigen Betrag (Rundung, Lesart) oder die Eingabe ist unmöglich. -/
  | offen
  deriving DecidableEq, Repr

/-- Höchstbetrag im einzelnen Fall für Gemeinde-Verwaltungsabgaben in Cent (Tarif I. der Kundmachung, § 2 Abs 1 des Gesetzes). -/
def hoechstbetrag : Jahr → Nat
  | .j2026 => 141700
  | .j2027 => 146200

/-- Der Deckel des § 2 Abs 1 auf eine einzelne Abgabe (Lesart, Dateikopf).

    @key 20000568/p2/abs1/satz2 -/
def gedeckelt (j : Jahr) (n : Nat) : Nat := min n (hoechstbetrag j)

/-- Der feste Ansatz als Gebühr, mit dem Deckel. -/
def gebuehr (j : Jahr) (p : Post) : Gebuehr :=
  match ansatz j p with
  | none => .keinePost
  | some n => .cent (gedeckelt j n)

/-- **Satz:** Kein fester Ansatz beider Tarife übersteigt den Höchstbetrag; der Deckel ändert hier nichts. -/
theorem ansaetze_unter_hoechstbetrag (j : Jahr) (p : Post) (n : Nat) (h : ansatz j p = some n) : gebuehr j p = .cent n := by
  have : n ≤ hoechstbetrag j := by cases j <;> cases p <;> simp [ansatz] at h <;> subst h <;> decide
  simp only [gebuehr, h, gedeckelt, Nat.min_eq_left this]

example : gebuehr .j2027 .tp8a = .cent 70100 := ansaetze_unter_hoechstbetrag _ _ _ rfl

/-- Ein fester Ansatz nach dem Tarif des Tages, an dem die Pflicht entsteht (`stichtag`); außerhalb von 2026 und 2027 nichts. -/
def gebuehrAm (stichtag : Datum) (p : Post) : Option Gebuehr := (jahrZu stichtag).map fun j => gebuehr j p

example : gebuehrAm ⟨2027, 1, 1⟩ .tp1 = some (.cent 1160) ∧ gebuehrAm ⟨2025, 12, 31⟩ .tp1 = none := by decide

/-- Mindestbetrag der Tarifpost 29. -/
def mindest29 : Jahr → Nat
  | .j2026 => 12000
  | .j2027 => 12400

/-- Der Ansatz der Tarifpost 29 (Neu- und Zubauten) ohne Deckel: 0,60 Euro je Quadratmeter neuer Geschoßfläche, mindestens
    `mindest29`. -/
def ansatz29 (j : Jahr) (quadratmeter : Nat) : Nat := max (60 * quadratmeter) (mindest29 j)

/-- Eine Abgabe aus dem Ansatz der Tarifpost 29 für eine Fläche in Hundertstel Quadratmetern. Bruchteile eines Quadratmeters
    bleiben offen, außer der Betrag ist für die auf- und die abgerundete Fläche derselbe (Mindest- oder Höchstbetrag); eine Fläche 0
    ist keine neue Geschoßfläche. -/
def flaechenGebuehr (j : Jahr) (f : Nat → Nat) (flaeche : Nat) : Gebuehr :=
  if flaeche = 0 then .offen
  else if gedeckelt j (f (ansatz29 j (flaeche / 100))) = gedeckelt j (f (ansatz29 j ((flaeche + 99) / 100))) then
    .cent (gedeckelt j (f (ansatz29 j (flaeche / 100))))
  else .offen

/-- Tarifpost 29: Neu- und Zubauten (2027: ‚von Gebäuden‘). -/
def neubau (j : Jahr) (flaeche : Nat) : Gebuehr := flaechenGebuehr j id flaeche

/-- Tarifpost 34 zu Nr. 29: die doppelten Ansätze für konsenslose Bauwerke; der Deckel gilt für die eine Abgabe (Lesart). -/
def neubauNachtraeglich (j : Jahr) (flaeche : Nat) : Gebuehr := flaechenGebuehr j (2 * ·) flaeche

/-- Tarifpost 34: die doppelten Ansätze der Posten 29 bis 33 für konsenslose Bauwerke, hier für die festen Posten 30 bis 33. -/
def nachtraeglich (j : Jahr) (p : Post) : Gebuehr :=
  if p = .tp30 ∨ p = .tp31 ∨ p = .tp32 ∨ p = .tp33 then
    match ansatz j p with
    | none => .keinePost
    | some n => .cent (gedeckelt j (2 * n))
  else .offen

/-- Tarifpost 35: die halben Ansätze der Posten 29 bis 32 (nicht 33) für die Verlängerung der Ausführungsfrist, für die festen
    Posten 30 bis 32. -/
def verlaengerung (j : Jahr) (p : Post) : Gebuehr :=
  if p = .tp30 ∨ p = .tp31 ∨ p = .tp32 then
    match ansatz j p with
    | none => .keinePost
    | some n => if n % 2 = 0 then .cent (n / 2) else .offen
  else .offen

/-- Tarifpost 35 zu Nr. 29: die Hälfte des Ansatzes, dann der Deckel. -/
def verlaengerung29 (j : Jahr) (flaeche : Nat) : Gebuehr := flaechenGebuehr j (· / 2) flaeche

example : verlaengerung29 .j2027 30000 = .cent 9000 ∧ verlaengerung29 .j2027 500000 = .cent 146200 := by decide

/-- **Satz:** Die Hälften der festen Posten 30 bis 32 gehen in beiden Jahren in ganzen Cent auf. -/
theorem verlaengerung_geht_auf (j : Jahr) (p : Post) (h : p = .tp30 ∨ p = .tp31 ∨ p = .tp32) :
    verlaengerung j p ≠ .offen := by
  rcases h with h | h | h <;> subst h <;> cases j <;> decide

example : verlaengerung .j2027 .tp30 = .cent 4075 ∧ verlaengerung .j2027 .tp32 = .keinePost ∧ verlaengerung .j2027 .tp33 = .offen := by
  decide
example : verlaengerung .j2027 .tp30 ≠ .offen := verlaengerung_geht_auf _ _ (Or.inl rfl)

/-- **Satz (Schwelle des Deckels, 2027):** Die rechtzeitige Bewilligung bleibt bis 2436 m² unter dem Höchstbetrag, die
    nachträgliche bis 1218 m². -/
theorem deckel_schwellen :
    neubau .j2027 243600 = .cent 146160 ∧ neubau .j2027 243700 = .cent 146200 ∧
    neubauNachtraeglich .j2027 121800 = .cent 146160 ∧ neubauNachtraeglich .j2027 121900 = .cent 146200 := by decide

/-- **Satz:** Ab 2437 m² (2027) kostet die nachträgliche Bewilligung genauso viel wie die rechtzeitige, nämlich den
    Höchstbetrag. -/
theorem nachtraeglich_wie_regulaer (m : Nat) (h : 2437 ≤ m) :
    neubauNachtraeglich .j2027 (100 * m) = neubau .j2027 (100 * m) ∧ neubau .j2027 (100 * m) = .cent 146200 := by
  have h0 : 100 * m ≠ 0 := by omega
  have hd : 100 * m / 100 = m := by omega
  have hu : (100 * m + 99) / 100 = m := by omega
  have e : ∀ n, 146200 ≤ n → gedeckelt .j2027 n = 146200 := fun n hn => Nat.min_eq_right hn
  have a : 146200 ≤ ansatz29 .j2027 m := by simp only [ansatz29, mindest29]; omega
  have b : 146200 ≤ 2 * ansatz29 .j2027 m := by omega
  simp [neubau, neubauNachtraeglich, flaechenGebuehr, h0, hd, hu, e _ a, e _ b]

example : neubauNachtraeglich .j2027 300000 = neubau .j2027 300000 := (nachtraeglich_wie_regulaer 3000 (by omega)).1

/-- Kleine Flächen zahlen den Mindestbetrag (2027: bis 206 m²); Bruchteile bleiben nur offen, wo sie den Betrag ändern. -/
example : neubau .j2027 100 = .cent 12400 ∧ neubau .j2027 20600 = .cent 12400 ∧ neubau .j2027 20700 = .cent 12420 ∧
    neubau .j2026 20000 = .cent 12000 ∧ neubau .j2027 20050 = .cent 12400 ∧ neubau .j2027 20650 = .offen ∧ neubau .j2027 300050 = .cent 146200 ∧ neubau .j2027 0 = .offen ∧
    verlaengerung29 .j2027 100 = .cent 6200 ∧ nachtraeglich .j2027 .tp31 = .cent 10200 ∧ nachtraeglich .j2027 .tp32 = .keinePost ∧
    nachtraeglich .j2027 .tp1 = .offen := by decide

/-- Die Genehmigung einer Änderung einer Veranstaltungsbetriebsstätte kostet zwei Drittel der für die Genehmigung zu entrichtenden
    Abgabe (Nr. 11 a: bis 500 Personen, b: darüber). Geht die Rechnung nicht auf ganze Cent auf, ist der Betrag offen: Der Tarif
    nennt keine Rundung. -/
def veranstaltungsAenderung (j : Jahr) (personen : Nat) : Gebuehr :=
  if personen = 0 then .offen
  else
    match ansatz j (if personen ≤ 500 then .tp11a else .tp11b) with
    | none => .keinePost
    | some n => if 2 * n % 3 = 0 then .cent (2 * n / 3) else .offen

/-- **Satz:** Bis 500 Personen geht die Rechnung in beiden Jahren auf (66,00 und 68,00 Euro), darüber in keinem. -/
theorem aenderung_gross_offen (j : Jahr) (p : Nat) (h : 500 < p) : veranstaltungsAenderung j p = .offen := by
  have h0 : p ≠ 0 := by omega
  have h1 : ¬ p ≤ 500 := by omega
  cases j <;> simp [veranstaltungsAenderung, h0, h1, ansatz]

example : veranstaltungsAenderung .j2027 500 = .cent 6800 ∧ veranstaltungsAenderung .j2026 500 = .cent 6600 := by decide
example : veranstaltungsAenderung .j2027 501 = .offen := aenderung_gross_offen _ _ (by omega)

/-- Höchstbetrag der Tarifpost 17 lit b. -/
def hoechstens17b : Jahr → Nat
  | .j2026 => 35400
  | .j2027 => 36500

/-- Die Zahl der angefangenen Monate der Befristung vom Tag `von` bis einschließlich `bis`: die kleinste Zahl `n`, für die der Tag
    `n` Monate nach `von` nach `bis` liegt (Annahme im Dateikopf). `none`, wenn `bis` vor `von` liegt oder
    die Befristung länger als 50 Jahre ist. -/
def angefangeneMonate (von bis : Datum) : Option Nat :=
  if bis.lt von then none else (List.range' 1 600).find? fun n => bis.lt (von.plusMonate n)

/-- Der entsprechende Tag fehlt im Zielmonat und die Befristung endet am Monatsletzten (29. 1. bis 28. 2.): Ob damit noch der
    vorige Monat endet oder schon der nächste angefangen ist, sagt der Tarif nicht. -/
def monatsendeOffen (von bis : Datum) (m : Nat) : Bool :=
  decide ((von.plusMonate (m - 1)).tag < von.tag ∧ bis = von.plusMonate (m - 1))

/-- Tarifpost 17: Bewilligung für Arbeiten auf oder neben der Straße, befristet vom Tag `von` bis einschließlich `bis`. Bis zu einer
    Woche (7 Tage) gilt lit a, sonst lit b je angefangenen Monat bis zum Höchstbetrag. -/
def strassenarbeiten (j : Jahr) (von bis : Datum) : Gebuehr :=
  if von.gueltig = false ∨ bis.gueltig = false ∨ von.jahr < 2000 ∨ bis.lt von then .offen
  else if bis.toTag - von.toTag + 1 ≤ 7 then gebuehr j .tp17a
  else
    match ansatz j .tp17b, angefangeneMonate von bis with
    | none, _ => .keinePost
    | _, none => .offen
    | some n, some m =>
      if monatsendeOffen von bis m = true ∧
          gedeckelt j (min (n * (m - 1)) (hoechstens17b j)) ≠ gedeckelt j (min (n * m) (hoechstens17b j)) then .offen
      else .cent (gedeckelt j (min (n * m) (hoechstens17b j)))

/-- Dieselbe Abgabe mit dem Tarif des Tages, an dem die Pflicht entsteht (`stichtag`); außerhalb von 2026 und 2027 nichts. -/
def strassenarbeitenAm (stichtag von bis : Datum) : Option Gebuehr := (jahrZu stichtag).map fun j => strassenarbeiten j von bis

/-- Grenzen: 7 Tage zahlen lit a, 8 Tage lit b. Vom 1. 3. bis 31. 7. sind es fünf angefangene Monate (305 Euro), bis 1. 8. sechs
    (2027 Höchstbetrag 365 Euro, 2026 354 Euro). -/
theorem strassenarbeiten_grenzen :
    strassenarbeiten .j2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ = .cent 2470 ∧ strassenarbeiten .j2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .cent 6100 ∧
    strassenarbeiten .j2027 ⟨2027, 3, 1⟩ ⟨2027, 7, 31⟩ = .cent 30500 ∧
    strassenarbeiten .j2027 ⟨2027, 3, 1⟩ ⟨2027, 8, 1⟩ = .cent 36500 ∧
    strassenarbeiten .j2026 ⟨2026, 3, 1⟩ ⟨2026, 8, 1⟩ = .cent 35400 ∧
    strassenarbeiten .j2027 ⟨2027, 3, 8⟩ ⟨2027, 3, 1⟩ = .offen ∧
    strassenarbeitenAm ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ = some (.cent 2400) ∧
    strassenarbeitenAm ⟨2025, 12, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ = none := by decide +kernel

/-- **Satz (Deckel):** Jede Befristung von mehr als einer Woche mit mindestens sechs angefangenen Monaten kostet den Höchstbetrag
    der lit b, in beiden Jahren. -/
theorem strassenarbeiten_deckel (j : Jahr) (von bis : Datum) (m : Nat) (hv : von.gueltig = true) (hb : bis.gueltig = true)
    (hj : ¬ von.jahr < 2000) (hl : bis.lt von = false) (ht : ¬ bis.toTag - von.toTag + 1 ≤ 7) (hm : angefangeneMonate von bis = some m)
    (h6 : 6 ≤ m) (he : monatsendeOffen von bis m = false) : strassenarbeiten j von bis = .cent (hoechstens17b j) := by
  cases j <;> simp [strassenarbeiten, hv, hb, hj, hl, ht, hm, he, ansatz, hoechstens17b, gedeckelt, hoechstbetrag] <;> omega

example : strassenarbeiten .j2027 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = .cent 36500 :=
  strassenarbeiten_deckel .j2027 _ _ 12 (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by omega) (by decide +kernel)

/-- 2026 sind sechs Monate genau 354 Euro; bei sieben greift der Höchstbetrag sichtbar. -/
example : strassenarbeiten .j2026 ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = .cent 35400 := by decide +kernel

/-- Monatsende: Vom 29. 1. bis 28. 2. 2027 kann man einen oder zwei angefangene Monate zählen, das Ergebnis ist offen. -/
example : strassenarbeiten .j2027 ⟨2027, 1, 29⟩ ⟨2027, 2, 28⟩ = .offen ∧
    strassenarbeiten .j2027 ⟨2027, 1, 29⟩ ⟨2027, 2, 27⟩ = .cent 6100 := by decide +kernel

/-- Mindestbetrag der Tarifpost 37. -/
def mindest37 : Jahr → Nat
  | .j2026 => 1900
  | .j2027 => 1960

/-- Tarifpost 37: freiwillige Feilbietung, 1,5 % des Schätzwertes (in Cent), mindestens `mindest37`, mit dem Deckel des § 2 Abs 1.
    Ergibt der Prozentsatz über dem Mindestbetrag und unter dem Deckel keine ganzen Cent, ist der Betrag offen. -/
def feilbietung (j : Jahr) (schaetzwert : Nat) : Gebuehr :=
  if 15 * schaetzwert ≤ 1000 * mindest37 j then .cent (mindest37 j)
  else if 1000 * hoechstbetrag j ≤ 15 * schaetzwert then .cent (hoechstbetrag j)
  else if 15 * schaetzwert % 1000 = 0 then .cent (15 * schaetzwert / 1000)
  else .offen

/-- **Satz (Grenzen, 2027):** Bis 1.306,66 Euro Schätzwert gilt der Mindestbetrag von 19,60 Euro, ab 97.466,67 Euro der
    Höchstbetrag von 1.462 Euro. -/
theorem feilbietung_grenzen :
    feilbietung .j2027 130666 = .cent 1960 ∧ feilbietung .j2027 140000 = .cent 2100 ∧
    feilbietung .j2027 9746600 = .cent 146199 ∧ feilbietung .j2027 9746667 = .cent 146200 ∧
    feilbietung .j2027 130700 = .offen ∧ feilbietung .j2026 126666 = .cent 1900 := by decide

/-- Tarifpost 14 lit b: Abstellen fahrunfähiger oder kennzeichenloser Fahrzeuge, von Anhängern ohne Zugfahrzeug und unbespannten
    Fuhrwerken; der Satz gilt ab dem vierten Tag. Für kürzeres Abstellen ist das Ergebnis offen (Wortlautfrage im Dateikopf). -/
def abstellen (j : Jahr) (tage : Nat) : Gebuehr :=
  if tage ≤ 3 then .offen else gebuehr j .tp14b

example : abstellen .j2027 3 = .offen ∧ abstellen .j2027 4 = .cent 3640 := by decide

/-- Art des Ereignisses, an dem die Abgabepflicht entsteht, mit seinem Tag (`none`: noch nicht geschehen). -/
inductive Vorgang where
  /-- Verleihung einer Berechtigung; der Tag, an dem sie rechtskräftig verliehen ist. -/
  | berechtigung (rechtskraeftigAm : Option Datum)
  /-- Sonstige Amtshandlung; der Tag, an dem sie vorgenommen wird. -/
  | amtshandlung (vorgenommenAm : Option Datum)
  deriving DecidableEq, Repr

/-- Der Tag, an dem die Verpflichtung eintritt; der Tag des Antrags ist keine Eingabe.

    @key 20000568/p4/abs1/satz1 -/
def entstehtAm : Vorgang → Option Datum
  | .berechtigung d => d
  | .amtshandlung d => d

/-- Die Abgabe einer festen Post nach dem Tarif des Entstehungstags; `none`, solange nichts entstanden ist oder der Tag außerhalb
    der beiden Tarifjahre liegt. -/
def abgabe (v : Vorgang) (p : Post) : Option Gebuehr :=
  (entstehtAm v).bind fun stichtag => gebuehrAm stichtag p

/-- **Satz:** Wird eine 2026 beantragte Bewilligung erst am 1. 1. 2027 rechtskräftig, gilt der Tarif 2027; am 31. 12. 2026 der
    Tarif 2026. Solange sie nicht rechtskräftig ist, ist nichts geschuldet. -/
theorem noegemeindeabgabentarif_jahreswechsel :
    abgabe (.berechtigung (some ⟨2026, 12, 31⟩)) .tp1 = some (.cent 1120) ∧
    abgabe (.berechtigung (some ⟨2027, 1, 1⟩)) .tp1 = some (.cent 1160) ∧
    abgabe (.amtshandlung (some ⟨2027, 1, 1⟩)) .tp20a = some (.cent 14800) ∧
    abgabe (.berechtigung none) .tp1 = none ∧ abgabe (.berechtigung (some ⟨2028, 1, 1⟩)) .tp1 = none := by decide

/-- § 4 Abs 2 Satz 2: Eine im voraus entrichtete Abgabe ist rückzuerstatten, wenn die Berechtigung nicht verliehen wird oder die
    Amtshandlung unterbleibt. `unterbleibt` ist `offen`, solange das nicht feststeht; Ergebnis in Cent, `none` dann offen.

    @key 20000568/p4/abs2/satz2 -/
def erstattung (vorausbezahlt : Nat) (unterbleibt : Wertung) : Option Nat :=
  if vorausbezahlt = 0 then some 0
  else match unterbleibt with
    | .ja => some vorausbezahlt
    | .nein => some 0
    | .offen => none

example : erstattung 5000 .ja = some 5000 ∧ erstattung 5000 .nein = some 0 ∧ erstattung 5000 .offen = none ∧ erstattung 0 .offen = some 0 := by
  decide

/-- Sachverhalt zur Abgabepflicht (§ 1 und § 5 Abs 2 des Gesetzes). -/
structure Fall where
  /-- Die Amtshandlung liegt (auch nur teilweise, LVwG-AV-412/001-2026) im Privatinteresse der Partei oder verleiht eine Berechtigung. -/
  privatinteresse : Wertung
  /-- Ein Gesetz setzt die Freiheit von der Abgabe ausdrücklich fest. -/
  gesetzlichFrei : Wertung
  /-- Sachverständigengebühren, Rechtsbelehrung, Aktenkopie oder Vollziehung von VStG, VVG oder BAO (§ 1 Abs 3). -/
  befreiterGegenstand : Bool
  /-- Die Partei ist zur Vollziehung der Gesetze berufen und die Amtshandlung ist unmittelbare Voraussetzung dieser Vollziehung. -/
  vollziehungsVoraussetzung : Wertung
  /-- Die Abgabe flösse der als Partei einschreitenden Gebietskörperschaft selbst zu. -/
  fliesstDerParteiZu : Bool

/-- Ob eine Gemeinde-Verwaltungsabgabe zu entrichten ist: `ja`, `nein` oder offen. Feststehende Befreiungen gehen offenen
    Wertungen vor.

    @key 20000568/p1/abs1
    @key 20000568/p1/abs3 -/
def pflicht (f : Fall) : Wertung :=
  if f.befreiterGegenstand || f.fliesstDerParteiZu then .nein
  else Wertung.und f.privatinteresse (Wertung.und (Wertung.nicht f.gesetzlichFrei) (Wertung.nicht f.vollziehungsVoraussetzung))

/-- Der Regelfall einer Bewilligung auf Antrag, als Ausgangspunkt für Beispiele. -/
def musterFall : Fall :=
  { privatinteresse := .ja, gesetzlichFrei := .nein, befreiterGegenstand := false, vollziehungsVoraussetzung := .nein,
    fliesstDerParteiZu := false }

/-- **Satz:** Ein befreiter Gegenstand und eine Abgabe an sich selbst schließen die Pflicht aus, auch wenn alles andere offen ist. -/
theorem befreit_vor_offen (f : Fall) (h : f.befreiterGegenstand = true ∨ f.fliesstDerParteiZu = true) : pflicht f = .nein := by
  rcases h with h | h <;> simp [pflicht, h]

example : pflicht musterFall = .ja ∧ pflicht { musterFall with gesetzlichFrei := .offen } = .offen ∧
    pflicht { musterFall with gesetzlichFrei := .ja } = .nein ∧ pflicht { musterFall with privatinteresse := .nein } = .nein ∧
    pflicht { musterFall with vollziehungsVoraussetzung := .ja } = .nein := by decide
example : pflicht { musterFall with befreiterGegenstand := true, privatinteresse := .offen } = .nein :=
  befreit_vor_offen _ (Or.inl rfl)

/-- Die Grenze des § 8: bis zu welchem Betrag die Einhebung den notwendigen Unterhalt nicht gefährdet. -/
inductive Unterhaltsgrenze where
  /-- Der Unterhalt ist auch bei voller Einhebung nicht gefährdet. -/
  | nichtGefaehrdet
  /-- Ohne Gefährdung kann höchstens dieser Betrag in Cent eingehoben werden. -/
  | hoechstens (betrag : Nat)
  /-- Nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- Der einzuhebende Betrag (§ 8): „nur soweit“.

    @key 20000568/p8 -/
def einzuheben (abgabeCent : Nat) : Unterhaltsgrenze → Option Nat
  | .nichtGefaehrdet => some abgabeCent
  | .hoechstens n => some (min abgabeCent n)
  | .offen => if abgabeCent = 0 then some 0 else none

/-- **Satz:** Mehr als die Abgabe wird nie eingehoben. -/
theorem einzuheben_le (a : Nat) (g : Unterhaltsgrenze) (n : Nat) (h : einzuheben a g = some n) : n ≤ a := by
  cases g with
  | nichtGefaehrdet => simp [einzuheben] at h; omega
  | hoechstens m => simp [einzuheben] at h; omega
  | offen =>
    simp [einzuheben] at h
    omega

example : einzuheben 8150 (.hoechstens 2000) = some 2000 ∧ einzuheben 8150 .nichtGefaehrdet = some 8150 ∧
    einzuheben 8150 (.hoechstens 9000) = some 8150 ∧ einzuheben 8150 .offen = none := by decide
example : 2000 ≤ 8150 := einzuheben_le 8150 (.hoechstens 2000) 2000 rfl

/-- § 5 Abs 1 mit VwGH Ra 2019/02/0041: Mehrere Bewilligungen liegen vor, wenn ihr rechtliches Schicksal verschieden sein kann und
    sie unabhängig voneinander in Anspruch genommen werden können; fehlt beides, ist es eine. Stimmen die Merkmale nicht überein,
    lässt der Rechtssatz es offen.

    @key 20000568/p5/abs1 -/
def mehrereBewilligungen (verschiedenesSchicksal unabhaengigNutzbar : Wertung) : Wertung :=
  match verschiedenesSchicksal, unabhaengigNutzbar with
  | .ja, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

example : mehrereBewilligungen .ja .ja = .ja ∧ mehrereBewilligungen .nein .nein = .nein ∧ mehrereBewilligungen .ja .nein = .offen := by decide

/-- § 5 Abs 1: Die Abgaben mehrerer Berechtigungen oder zugleich vorgenommener Amtshandlungen sind nebeneinander zu entrichten.
    Ausgewiesen: die Summe. -/
def nebeneinander (betraege : List Nat) : Nat := betraege.sum

/-- § 5 Abs 2: Bei gemeinsamer Verleihung an mehrere Personen ist die Abgabe nur einmal zu entrichten; jede Person haftet für den
    ganzen Betrag (Gesamtschuld; das Ergebnis nennt nur den einmaligen Betrag). `personen = 0` ist unmöglich.

    @key 20000568/p5/abs2 -/
def gemeinsamGesamt (betrag personen : Nat) : Option Nat := if personen = 0 then none else some betrag

/-- **Satz:** Zwei Berechtigungen kosten die Summe, zwei Personen mit einer Berechtigung zahlen sie einmal. -/
theorem mehrfach_und_gemeinsam (a b p : Nat) (h : 0 < p) :
    nebeneinander [a, b] = a + b ∧ gemeinsamGesamt a p = some a := by
  have : p ≠ 0 := by omega
  simp [nebeneinander, gemeinsamGesamt, this]

example : nebeneinander [8150, 1160] = 9310 ∧ gemeinsamGesamt 8150 3 = some 8150 ∧ gemeinsamGesamt 8150 0 = none := by decide
example : nebeneinander [8150, 1160] = 8150 + 1160 := (mehrfach_und_gemeinsam 8150 1160 2 (by omega)).1

end AustrianLawLean.NoeGemeindeAbgabentarif
