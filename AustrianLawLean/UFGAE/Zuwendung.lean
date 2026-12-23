import AustrianLawLean.UFGAE.Beguenstigte

/-!
# Unterstützungsfondsgesetz – Alleinerziehende: Höhe und Einkommen (§§ 5, 6 UFG-AE)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Bundesrecht, „Unterstützungsfondsgesetz – Alleinerziehende“, BGBl. I Nr. 44/2026, Fassung vom
23. 12. 2026 (Abfrage über das RIS, CC BY 4.0). Dokumentnummern: § 5 NOR40278809, § 6 NOR40278810, § 23 NOR40278827.

**Zeitraum:** Das Gesetz gilt seit 1. 7. 2026 (§ 23), und gewährt wird frühestens ab dem Monat des Antrags (§ 9 Abs 2).
`monatsbetrag` und `zuwendungMonat` rechnen nur die Höhe und prüfen kein Datum; `zuwendungImMonat` gibt für Monate
ohne Antrag oder vor dem frühesten Beginn keinen Betrag. Die Einkommensgrenze von 2 768 Euro ist der Gesetzesbetrag
(Stand 23. 12. 2026) und wird jährlich angepasst (§ 6 Abs 3).

Wortlaut, Auszüge:
- § 5 Abs 1: „in Höhe des halben Richtsatzes für pensionsberechtigte Halbwaisen gemäß § 293 Abs. 1 lit. c sublit. aa
  erster Fall ASVG“, vervielfacht mit dem Anpassungsfaktor nach § 108f ASVG; 12-mal jährlich pro Kind.
- § 6 Abs 2: Zuwendungen können gewährt werden, wenn das monatliche Netto-Gesamteinkommen „einen Betrag von
  2 768 Euro pro Monat 12-mal nicht übersteigt“.
- § 6 Abs 4: Übersteigt das Einkommen die Grenze um weniger als den doppelten Betrag der wiederkehrenden Leistung,
  ist die Leistung um den halben Differenzbetrag zu verringern. Bei einer Zuwendungshöhe von weniger als 10 Euro
  ist keine Zuwendung zu gewähren.

Alle Beträge in Cent (Nat). Der Richtsatz ist eine Eingabe: Das Gesetz verweist auf den ASVG-Richtsatz und auf die
Anpassung nach § 108f ASVG; beides steht nicht im Gesetzestext dieser Datei.

## Rechtsprechung

Keine Rechtsprechung gefunden, abgefragt am 23. 12. 2026 über das RIS (Justiz, Vwgh, Vfgh; Rechtssätze und
Entscheidungstexte), jeweils 0 Treffer zum Gesetzesnamen. Das Gesetz gilt seit 1. 7. 2026.

## Befunde

* **Einkommensgrenze und Abschmelzung** (`monatsbetrag`, `zuwendungMonat`): Ohne Befreiung nach § 6 Abs 6 gilt bis zur
  Grenze (Gesetzesbetrag 2 768 Euro, Stand 23. 12. 2026, jährlich angepasst) die volle Leistung (ab 10 Euro); darüber
  sinkt sie um die Hälfte des Überschusses, ab einem Überschuss in Höhe des doppelten Betrags bleibt nichts. Mit
  Befreiung (etwa Bezug von Ausgleichszulage oder Sozialhilfe, Befreiung von der Rezeptgebühr) entfällt die Grenze.
* **Die Mindestgrenze** (`monatsbetrag`): Eine Zuwendung unter 10 Euro entfällt ganz, und zwar nach dem ungerundeten
  Wert: Bei 250 Euro Leistung bleiben bei 480,00 Euro Überschuss genau 10 Euro, bei 480,01 Euro wären es 9,995 Euro,
  also nichts.
* **Monotonie** (`monatsbetrag_antiton`): Ein höheres Einkommen führt nie zu einer höheren Zuwendung.
* **Einkommen** (`Geldleistung`, `anrechenbar`): Jede der vierzehn Ausnahmen des § 6 Abs 1 Z 1 bis 14 ist ein eigener
  Konstruktor; anrechenbar ist nur der Ertrag aus dauernden Ertragsquellen. Das Beispiel zeigt drei der Ausnahmen.

## Lesarten

* **Rundung der Abschmelzung** (Lesart): Im ausgezahlten Betrag wird der halbe Differenzbetrag auf ganze Cent
  abgerundet (`(einkommen - grenze) / 2`). Der Gesetzestext sagt nichts zur Rundung. Die 10-Euro-Grenze wird mit dem
  ungerundeten Wert geprüft und hängt daran nicht.
* **10-Euro-Grenze** (Lesart, `mindest`): § 6 Abs 4 Satz 2 steht beim Fall der Kürzung. Das Modell wendet ihn auch auf
  eine ungekürzte Leistung und bei der Befreiung nach Abs 6 an; bei den Beträgen des § 5 Abs 1 kommt es darauf nicht an.
* **Zusatzzuwendungen** (Lesart, `jahresbetrag`): § 5 Abs 1 Satz 2 gibt Begünstigten nach § 4 Abs 2 Z 2 „zusätzlich
  zwei Zuwendungen jährlich“. Das Modell rechnet jede als eine Monatsrate. Der Wortlaut lässt offen, ob die beiden
  Zuwendungen eine andere Höhe haben.
* **Einkommen als Monatswert** (Lesart, `monatlichesEinkommen`): Bei schwankendem Einkommen gilt nach § 6 Abs 2
  Satz 2 ein Zwölftel des Kalenderjahreseinkommens; das Modell rundet auf ganze Cent ab. An der 10-Euro-Grenze kann
  das um Bruchteile eines Cents zugunsten der Person wirken.

## Nicht modelliert

* Die Indexierung: § 6 Abs 3 vervielfacht die Grenze jährlich mit dem Anpassungsfaktor nach § 108f ASVG. Die
  Konstante `grenzeCent` ist der Betrag des Gesetzestextes, Stand 23. 12. 2026. Ab welchem Jahr er angepasst gilt und
  auf welchen Betrag, rechnet das Modell nicht; eine angepasste Grenze wird als Eingabe `grenze` übergeben.
* Der Richtsatz (§ 5 Abs 1) ist eine Eingabe; sein Betrag steht nicht im Modell.
* Mehrere Kinder: Die Abschmelzung wirkt auf die Summe der Monatsleistungen oder je Kind; der Wortlaut sagt es nicht.
  Das Modell rechnet die Abschmelzung für ein Kind.
* Starthilfe (§ 5 Abs 2) und Härtefälle (§ 5 Abs 3): Ermessen, nicht modelliert.
* Der Nachweis (§ 6 Abs 5) und die Auszahlung: nicht modelliert.
* Das Ende der Befristung (§ 5 Abs 1, § 9 Abs 2; die Höchstdauer steht in `Beguenstigte.befristungZulaessig`) und
  Teilmonate: `jahresbetrag` rechnet zwölf volle Monate.
* Die Anrechnung (§ 5 Abs 5): siehe Kopf von `Beguenstigte`.
* Befreiung nach § 6 Abs 6: Die Tatsache `befreit` ist eine Eingabe; die Liste der Nachweise ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6 UFG-AE | `monatsbetrag_antiton`, `monatsbetrag_voll`, `zuwendungMonat`, `zuwendungImMonat`

namespace AustrianLawLean.UFGAE.Zuwendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.UFGAE.Beguenstigte (fruehestensAb)

/-- § 6 Abs 2 Satz 1: Einkommensgrenze, 2 768 Euro monatlich, in Cent, Betrag der Fassung vom 23. 12. 2026. Die
    jährliche Anpassung nach § 6 Abs 3 ist keine Änderung dieser Konstante, sondern eine andere Grenze: Die Funktionen
    nehmen die Grenze als Eingabe `grenze`. -/
def grenzeCent : Nat := 276800

/-- § 6 Abs 4 Satz 2: Eine Zuwendung unter 10 Euro (1 000 Cent) wird nicht gewährt. -/
def mindest (r : Nat) : Nat := if r < 1000 then 0 else r

/-- § 6 Abs 2 und 4: die monatliche Zuwendung für ein Kind. Bis zur Grenze die Leistung; darüber um den halben
    Differenzbetrag verringert, null unter 10 Euro. Die 10-Euro-Grenze wird mit dem ungerundeten Wert geprüft
    (`2 * leistung - Überschuss < 2000`, in halben Cent); ab einem Überschuss von `2 * leistung` ist das immer erfüllt.
    `leistung` ist die Leistung nach § 5 Abs 1 als Eingabe in Cent, `einkommen` das monatliche Netto-Gesamteinkommen.
-/
def monatsbetrag (grenze leistung einkommen : Nat) : Nat :=
  if einkommen ≤ grenze then mindest leistung
  else if 2 * leistung - (einkommen - grenze) < 2000 then 0
  else leistung - (einkommen - grenze) / 2

/-- § 6 Abs 6: Wer den Bezug einer der genannten Leistungen nachweist (ORF-Befreiung, Ausgleichszulage, Sozialhilfe
    u. a.), ist von der Voraussetzung des Abs 2 befreit. Die Abschmelzung entfällt dann; es bleibt die Mindestgrenze.
    `befreit` ist eine Tatsache-Eingabe. -/
def zuwendungMonat (befreit : Bool) (grenze leistung einkommen : Nat) : Nat :=
  if befreit = true then mindest leistung else monatsbetrag grenze leistung einkommen

/-- §§ 9 Abs 2, 23: die Höhe für einen Monat (`monat` ist ein beliebiger Tag darin). `none`, wenn kein Antrag gestellt
    ist oder der Monat vor dem frühesten Beginn (`fruehestensAb`) liegt: Dafür gibt es keine Zuwendung. Die übrigen
    Voraussetzungen (`Beguenstigte.beguenstigt`), das Ende der Befristung und die Entscheidung des Fonds (kein
    Rechtsanspruch, § 5 Abs 4) sind damit nicht geprüft. -/
def zuwendungImMonat (antrag : Option Datum) (monat : Datum) (befreit : Bool) (grenze leistung einkommen : Nat) :
    Option Nat :=
  match fruehestensAb antrag with
  | none => none
  | some ab => if Datum.lt monat ab then none else some (zuwendungMonat befreit grenze leistung einkommen)

/-! ## Sätze -/

/-- Ohne Antrag gibt es für keinen Monat einen Betrag (§ 9 Abs 1). -/
theorem ohne_antrag_kein_betrag (monat : Datum) (befreit : Bool) (g l e : Nat) :
    zuwendungImMonat none monat befreit g l e = none := rfl

/-- Beispiele: Antrag am 23. 12. 2026. Für November 2026 kein Betrag, für Dezember 2026 und Jänner 2027 der Betrag;
    ein Antrag im März 2026 bringt für Juni 2026 nichts und ab Juli 2026 den Betrag. -/
example :
    zuwendungImMonat (some ⟨2026, 12, 23⟩) ⟨2026, 11, 30⟩ false grenzeCent 25000 280000 = none ∧
    zuwendungImMonat (some ⟨2026, 12, 23⟩) ⟨2026, 12, 1⟩ false grenzeCent 25000 280000 = some 23400 ∧
    zuwendungImMonat (some ⟨2026, 12, 23⟩) ⟨2027, 1, 15⟩ false grenzeCent 25000 280000 = some 23400 ∧
    zuwendungImMonat (some ⟨2026, 3, 1⟩) ⟨2026, 6, 30⟩ false grenzeCent 25000 280000 = none ∧
    zuwendungImMonat (some ⟨2026, 3, 1⟩) ⟨2026, 7, 1⟩ false grenzeCent 25000 280000 = some 23400 ∧
    zuwendungImMonat (some ⟨2026, 3, 1⟩) ⟨2026, 7, 1⟩ true grenzeCent 25000 280000 = some 25000 := by decide

/-- Bis zur Grenze und mindestens 10 Euro: die volle Leistung. -/
theorem monatsbetrag_voll (g l e : Nat) (hl : 1000 ≤ l) (he : e ≤ g) : monatsbetrag g l e = l := by
  simp [monatsbetrag, mindest, he, show ¬ (l < 1000) by omega]

/-- Wegen der Abrundung des halben Differenzbetrags (Lesart) kostet ein Cent über der Grenze im ausgezahlten Betrag
    nichts, sofern die Leistung mehr als 10 Euro beträgt. -/
theorem monatsbetrag_grenze_plus_eins (g l : Nat) (hl : 1001 ≤ l) : monatsbetrag g l (g + 1) = l := by
  have h1 : ¬ (g + 1 ≤ g) := by omega
  have h2 : ¬ (2 * l - (g + 1 - g) < 2000) := by omega
  unfold monatsbetrag
  simp only [h1, h2, ite_false]
  omega

/-- Monotonie: Ein höheres Einkommen führt nie zu einer höheren Zuwendung. -/
theorem monatsbetrag_antiton (g l e₁ e₂ : Nat) (h : e₁ ≤ e₂) : monatsbetrag g l e₂ ≤ monatsbetrag g l e₁ := by
  unfold monatsbetrag mindest
  repeat' split
  all_goals omega

/-- Beispiele zu den Sätzen mit dem Betrag des Gesetzes. -/
example : monatsbetrag grenzeCent 25000 200000 = 25000 := monatsbetrag_voll _ _ _ (by decide) (by decide)

example : monatsbetrag grenzeCent 25000 (grenzeCent + 1) = 25000 := monatsbetrag_grenze_plus_eins _ _ (by decide)

example : monatsbetrag grenzeCent 25000 290000 ≤ monatsbetrag grenzeCent 25000 280000 :=
  monatsbetrag_antiton _ _ _ _ (by decide)

/-- Beispiel: Bei genau 10 Euro Leistung und einem Cent Überschuss wären es 9,995 Euro: nichts. -/
example : monatsbetrag grenzeCent 1000 (grenzeCent + 1) = 0 := by decide

/-- Beispiel mit der Leistung 250 Euro (Beispielbetrag, kein Richtsatz) und 2 Cent Überschuss: die Leistung sinkt um
    1 Cent. -/
example : monatsbetrag grenzeCent 25000 (grenzeCent + 2) = 24999 := by decide

/-- Beispiel: Eine Kürzung auf genau 10 Euro bleibt bestehen. -/
example : monatsbetrag grenzeCent 25000 (grenzeCent + 48000) = 1000 := by decide

/-- Beispiel: Ein Überschuss von 48 001 Cent ließe 999,5 Cent: keine Zuwendung. -/
example : monatsbetrag grenzeCent 25000 (grenzeCent + 48001) = 0 := by decide

/-- Beispiel: Der doppelte Betrag der Leistung nimmt sie vollständig weg. -/
example : monatsbetrag grenzeCent 25000 (grenzeCent + 50000) = 0 := by decide

/-- Beispiel: 2 800 Euro Einkommen bei 250 Euro Leistung (Beispielbetrag): 32 Euro Überschuss, die Hälfte davon
    (16 Euro) wird abgezogen, es bleiben 234 Euro. -/
example : monatsbetrag grenzeCent 25000 280000 = 23400 := by decide

/-- Beispiel mit der Grenze: volle Leistung. -/
example : monatsbetrag grenzeCent 25000 grenzeCent = 25000 := by decide

/-- Beispiel an der Grenze des Gesetzes (2 768 Euro): bei 10 Euro Leistung dort voll, einen Cent darüber nichts. -/
example : monatsbetrag grenzeCent 1000 276800 = 1000 ∧ monatsbetrag grenzeCent 1000 276801 = 0 := by decide

/-! ## Höhe pro Jahr (§ 5 Abs 1) -/

/-- Die Zuwendung für ein Jahr: zwölf Monatsraten, bei Begünstigten nach § 4 Abs 2 Z 2 zwei weitere
    (Lesart: jede eine Monatsrate). -/
def jahresbetrag (monatlich : Nat) (zusatz : Bool) : Nat :=
  12 * monatlich + (if zusatz = true then 2 * monatlich else 0)

/-- Beispiel: Ohne Zusatz zwölf Raten, mit Zusatz vierzehn. -/
example : jahresbetrag 25000 false = 300000 ∧ jahresbetrag 25000 true = 350000 := by decide

/-! ## Einkommen (§ 6 Abs 1, Abs 2 Satz 2) -/

/-- Die Geldleistungen des § 6 Abs 1: der Ertrag aus dauernden Ertragsquellen, und die vierzehn Ausnahmen Z 1 bis 14
    als eigene Konstruktoren. -/
inductive Geldleistung where
  /-- Geldleistungen aus dauernden Ertragsquellen (§ 6 Abs 1 Satz 1). -/
  | ertrag
  /-- Z 1: Pflegegeld oder vergleichbare Leistungen. -/
  | pflegegeld
  /-- Z 2: Leistungen aufgrund einer Behinderung. -/
  | behinderung
  /-- Z 3: Sonderzahlungen. -/
  | sonderzahlung
  /-- Z 4: Familienbeihilfe (§ 8 FLAG). -/
  | familienbeihilfe
  /-- Z 5: Mehrkindzuschlag (§ 9 FLAG). -/
  | mehrkindzuschlag
  /-- Z 6: Kinderabsetzbetrag (§ 33 Abs 3 EStG 1988). -/
  | kinderabsetzbetrag
  /-- Z 7: Familienbonus Plus (§ 33 Abs 3a EStG 1988). -/
  | familienbonusPlus
  /-- Z 8: Kindermehrbetrag (§ 33 Abs 7 EStG 1988). -/
  | kindermehrbetrag
  /-- Z 9: Alleinerzieherabsetzbetrag (§ 33 Abs 4 Z 2 EStG 1988). -/
  | alleinerzieherabsetzbetrag
  /-- Z 10: Kinderbetreuungsgeld nach dem KBGG. -/
  | kinderbetreuungsgeld
  /-- Z 11: Studienbeihilfe nach dem StudFG. -/
  | studienbeihilfe
  /-- Z 12: Wohnbeihilfen. -/
  | wohnbeihilfe
  /-- Z 13: Familienförderungen nach landesgesetzlichen Vorschriften. -/
  | landesFamilienfoerderung
  /-- Z 14: Leistungen zur Abdeckung krisenbedingter Sonder- und Mehrbedarfe. -/
  | krisenbedingt
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Nur der Ertrag aus dauernden Ertragsquellen zählt zum anrechenbaren Einkommen; alle vierzehn
    Ausnahmen zählen nicht. -/
def anrechenbar : Geldleistung → Bool
  | .ertrag => true
  | _ => false

/-- Ausgewiesen (folgt aus der Definition): Anrechenbar ist genau der Ertrag, keine der vierzehn Ausnahmen. -/
theorem anrechenbar_gdw (g : Geldleistung) : anrechenbar g = true ↔ g = .ertrag := by
  cases g <;> simp [anrechenbar]

/-- Das anrechenbare Einkommen aus Geldleistungen mit ihrem Betrag in Cent (§ 6 Abs 1). -/
def anrechenbaresEinkommen (xs : List (Geldleistung × Nat)) : Nat :=
  ((xs.filter (fun p => anrechenbar p.1)).map (fun p => p.2)).foldl (· + ·) 0

/-- § 6 Abs 2 Satz 2: Bei schwankendem Einkommen gilt ein Zwölftel des Jahreseinkommens als Monatswert
    (Lesart: ganzzahlig in Cent). -/
def monatlichesEinkommen (jahreseinkommen : Nat) : Nat := jahreseinkommen / 12

/-- Beispiel: Die Ausnahmen zählen nicht; nur der Ertrag von 2 000 Euro (in Cent) ist das anrechenbare Einkommen. -/
example :
    anrechenbaresEinkommen [(.ertrag, 200000), (.pflegegeld, 50000), (.familienbeihilfe, 15000),
      (.kinderbetreuungsgeld, 30000)] = 200000 := by
  decide

/-- Beispiel: Mit Befreiung nach § 6 Abs 6 bleibt die Leistung voll, auch bei hohem Einkommen. -/
example : zuwendungMonat true grenzeCent 25000 (grenzeCent + 50000) = 25000 := by decide

/-- Beispiel: Ein Jahreseinkommen von 3 360 Euro ergibt 280 Euro im Monat. -/
example : monatlichesEinkommen 336000 = 28000 := by decide

/-- Beispiele zu § 6 Abs 6: Ohne Befreiung wird gekürzt; auch mit Befreiung gibt es unter 10 Euro nichts. -/
example :
    zuwendungMonat false grenzeCent 25000 280000 = 23400 ∧ zuwendungMonat true grenzeCent 999 0 = 0 ∧
    zuwendungMonat true grenzeCent 1000 0 = 1000 := by decide

end AustrianLawLean.UFGAE.Zuwendung
