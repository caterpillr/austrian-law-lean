import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Landespersonalvertretungsgesetz 1999: Dienstfreistellung der Landespersonalvertretung (§ 22 Abs 3 bis 5)

@key p22/abs3 @key p22/abs4 @key p22/abs5

@nicht-modelliert p22/abs1: Ehrenamt und Tätigkeit als dienstliche Verrichtung (Wortlaut ohne Rechtsfolge über die Freistellung)
@nicht-modelliert p22/abs2: Anspruch auf die erforderliche Zeit unter Fortzahlung der Bezüge; Entlastung bei der Diensteinteilung
@nicht-modelliert p22/abs6: Anspruch auf einen gleichwertigen Dienstposten nach der Freistellung; Zustimmung bei Verwendung außerhalb des Dienstortes
@nicht-modelliert p22/abs7: Sonderurlaub für Aus- und Weiterbildung (`im erforderlichen Ausmaß`, unbestimmter Begriff)

Keine Rechtsauskunft. Siehe README.

Fassung: § 22 (`LST40007307`, seit 1. Juli 1999, im Index ohne frühere Fassung), Gesetzesnummer `20000444`, abgefragt am 1. Jänner 2027 (Stand
der Gesamtfassung). CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juli 1999 (§ 45 Abs 1); § 22 steht im Index ohne frühere Fassung. `freistellungen` nimmt den Tag `stichtag` als
Eingabe und gibt davor `none`. Die Zahl hängt an der Zahl der Bediensteten (Abs 3), dem Antrag, den Fraktionen und ihren Mandaten (Abs 4, 5).

## Zitate

* **§ 22 Abs 3:** „Auf Antrag der Landespersonalvertretung sind bei einer Anzahl bis zu 5000 Bedienstete drei Mitglieder und für je weitere angefangene tausend Bedienstete jeweils ein weiteres Mitglied der Landespersonalvertretung zur Gänze vom Dienst freizustellen.“
* **§ 22 Abs 4:** „Jede in der Landespersonalvertretung vertretende Fraktion hat nach Maßgabe der nach Abs. 3 ermittelten Dienstfreistellungen und in der Reihenfolge der Anzahl der auf sie entfallenden Stimmen Anspruch darauf, daß eines ihrer Mitglieder zur Gänze vom Dienst freigestellt wird. Bei Stimmengleichheit entscheidet das Los.“
* **§ 22 Abs 5 (Einleitung):** „Sofern die Zahl der nach Abs. 3 ermittelten Dienstfreistellungen die Zahl der in der Landespersonalvertretung vertretenen Fraktionen übersteigt, ist die verbleibende Anzahl der zu vergebenden Dienstfreistellungen mittels Kennzahl wie folgt auf die Fraktionen zu verteilen (d’Hondtsches Verfahren):“
* **§ 22 Abs 5 Z 1:** „Unter Abzug zweier Mandate pro Fraktion für jede nach Abs. 4 zustehende Dienstfreistellung werden die für die Fraktionen verbleibenden Mandate nebeneinander geschrieben, unter jede Mandatszahl die Hälfte, darunter das Drittel und nach Bedarf die weiterfolgenden Teilzahlen.“
* **§ 22 Abs 5 Z 3:** „Haben nach dieser Berechnung mehrere Fraktionen Anspruch auf eine oder mehrere zu vergebende Dienstfreistellungen, so entscheidet das Los, das von dem an Jahren jüngsten anwesenden Mitglied der Landespersonalvertretung zu ziehen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Zitate sind mit dem Gesetzestext vom 1. Jänner 2027 abgeglichen.

## Die Lesarten

* **Zahl der Bediensteten (Abs 3):** Gezählt werden die Bediensteten im Sinn des § 1 (Zahl als Eingabe). Ob der Antrag der Landespersonalvertretung gestellt ist, ist eine Eingabe `antrag`; ohne Antrag gibt es keine Freistellung nach Abs 3 (`.nein` ergibt keine, `.offen` ergibt `none`).
* **Stufen (Abs 3):** ‚bis zu 5000‘ heißt höchstens 5 000 (5 000 ergibt drei). Die erste angefangene Tausendergrenze über 5 000 ergibt ein weiteres Mitglied, also 5 001 bis 6 000 vier, 6 001 bis 7 000 fünf. Das ist eine Lesart von ‚für je weitere angefangene tausend‘.
* **Abzug zweier Mandate (Abs 5 Z 1):** Jede Fraktion, die nach Abs 4 eine Freistellung bekommt, verliert zwei Mandate für die Verteilung. ‚Die verbleibende Anzahl‘ und ‚die zu vergebenden‘ Freistellungen werden als die Zahl nach Abs 3 abzüglich der Freistellungen nach Abs 4 gelesen.
* **Mögliche Eingaben (§ 4 Abs 2 und 3):** Die Landespersonalvertretung hat 17 Mitglieder, und eine Fraktion braucht mindestens zwei Mandate. Eine Fraktion mit weniger als zwei Mandaten oder mehr als 17 Mandate zusammen sind unmöglich (`none`). Ab 19 001 Bediensteten ergäbe Abs 3 mehr als 17 Freistellungen; dann wird nichts verteilt (`none`).
* **Mehr Freistellungen als Mandate (offen):** Die Rechnung nach Abs 5 kann einer Fraktion mehr Freistellungen zuweisen, als sie Mandate hat (etwa 6 001 Bedienstete, Mandate 3 und 2). Freigestellt werden Mitglieder; was dann gilt, sagt der Text nicht: `none`.
* **Verteilung (Abs 5):** Die Verteilung wird als d’Hondtsches Verfahren mit fortlaufenden Teilern gerechnet (Quotient `v / (k + 1)` nach `k` bisherigen Zuteilungen). Das ist dieselbe Zahl wie die Kennzahl des Gesetzestextes (die `r`-te größte Zahl der Tabelle, die Zahl der Fraktionsquotienten darüber), weil `floor (v / K)` die Zahl der Teiler `d` mit `v / d ≥ K` ist. Stehen an der Spitze mehr Fraktionen gleich, als Freistellungen offen sind, entscheidet das Los (Abs 5 Z 3): das Modul gibt dann `none` zurück. Passen alle Gleichstehenden, bekommt jede eine.
* **Reihenfolge (Abs 4):** Die Fraktionen kommen in der Reihenfolge der Stimmen in die Liste (Eingabe). Gleichstand der Stimmen ist ebenfalls Los und wird hier nicht entschieden: die Eingabe muss die Reihenfolge nach der Entscheidung des Loses sein.

## Rechtsprechung

Abfragen am 1. Jänner 2027 beim RIS mit den Suchworten ‚Landespersonalvertretung Freistellung‘ bei Justiz, VwGH, VfGH und
Landesverwaltungsgerichten, je in den Rechtssätzen und in den Entscheidungstexten: kein Treffer. Das Modul stützt sich daher nur
auf den Wortlaut.

## Befunde

* Die Zahl der Freistellungen hängt an der Zahl der Bediensteten in Stufen von je 1 000 über 5 000 (Abs 3).
* Bei Gleichstand an der Spitze der d'Hondt-Reihe entscheidet das Los, sobald es mehr Gleichstehende als offene Sitze gibt (Abs 5 Z 3);
  sonst bekommt jeder Gleichstehende einen Sitz. Ob das Los nach Abs 4 letzter Satz und Abs 5 Z 3 gezogen wird, rechnet das Modul nicht nach.
* Die Rechnung nach Abs 5 kann über die Mandate einer Fraktion hinausgehen; dieser Fall ist offen (siehe oben).

## Nicht modelliert

* Das Los (Abs 4 letzter Satz, Abs 5 Z 3): das Modul sagt nur, dass es nötig ist (`none`), und rechnet das Los nicht nach.
* Wer von den Mitgliedern freigestellt wird, und die Zuteilung innerhalb einer Fraktion; Ruhen und Erlöschen des Mandats (§ 35).
* Wer als Bediensteter zählt (§ 1 Abs 2 nimmt etwa bestimmte Betriebe und Lehrer aus): Die Zahl ist eine Eingabe.
* Die Bildung der Fraktionen (§ 4 Abs 3); geprüft wird nur die Mindestzahl von zwei Mandaten und die Gesamtzahl von 17 (§ 4 Abs 2).
-/

-- Modultabelle: § 22 Abs 3 bis 5 Landespersonalvertretungsgesetz 1999, Steiermark (Dienstfreistellung, d'Hondt) | `stmklpvg_freistellung_stufen`, `freistellungen`

namespace AustrianLawLean.StmkLPVG.Freistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gilt § 22 (§ 45 Abs 1 des Gesetzes); davor gibt `freistellungen` `none`. -/
def inkraft : Datum := ⟨1999, 7, 1⟩

/-- § 22 Abs 3: Zahl der Mitglieder der Landespersonalvertretung, die bei `n` Bediensteten zur Gänze vom Dienst freizustellen sind,
    auf Antrag. `n` ist die Zahl der Bediensteten (eine Eingabe).
    @key p22/abs3 -/
def landesFreigestellt (n : Nat) : Nat :=
  if n ≤ 5000 then 3 else 3 + (n - 5000 + 999) / 1000

/-- Der Quotient `v / (k + 1)` der Fraktion `i` als Paar `(v, k + 1)`; `v` ist der Rest nach Abzug, `k` die bisherigen Zuteilungen. -/
def quot (vs ss : List Nat) (i : Nat) : Nat × Nat := (vs.getD i 0, ss.getD i 0 + 1)

/-- `a > b` für die Brüche `a.1 / a.2` und `b.1 / b.2` (Kreuzmultiplikation). -/
def GrGt (a b : Nat × Nat) : Bool := a.1 * b.2 > b.1 * a.2

/-- Der größte Quotient unter allen Fraktionen. -/
def besterQuot (vs ss : List Nat) : Option (Nat × Nat) :=
  (List.range vs.length).foldl (fun b i =>
    match b with
    | none => some (quot vs ss i)
    | some p => if GrGt (quot vs ss i) p then some (quot vs ss i) else some p) none

/-- Alle Fraktionen, die den größten Quotienten haben. Leer, wenn die Zahl an der Spitze 0 ist (die Kennzahl wäre 0, keine Teilung möglich). -/
def spitzenIdx (vs ss : List Nat) : List Nat :=
  match besterQuot vs ss with
  | none => []
  | some p =>
    if p.1 = 0 then []
    else (List.range vs.length).filter fun i => !GrGt (quot vs ss i) p && !GrGt p (quot vs ss i)

/-- d'Hondt: `r` Sitze nacheinander, jeder an den größten Quotienten `v / (k + 1)`. Sind an der Spitze `m` Fraktionen gleich und
    passen `m` in die noch offenen Sitze, bekommen sie alle einen (eine nach der anderen, die Reihenfolge ist dann gleichgültig).
    Sind es mehr, als Sitze offen sind, entscheidet das Los (Abs 5 Z 3): `none`.
    Beispiel: Reste 10 und 10 bei zwei offenen Sitzen ergeben je einen; bei einem offenen Sitz `none`. -/
def dHondt (vs : List Nat) : Nat → List Nat → Option (List Nat)
  | 0, ss => some ss
  | r + 1, ss =>
    match spitzenIdx vs ss with
    | [] => none
    | i :: rest => if rest.length + 1 ≤ r + 1 then dHondt vs r (ss.set i (ss.getD i 0 + 1)) else none

/-- § 22 Abs 3 bis 5 am Tag `stichtag` für `n` Bedienstete, `antrag` (Eingabe) und Fraktionen mit den Mandaten `mandate` in der Reihenfolge
    ihrer Stimmen. Ergebnis: je Fraktion die Zahl der vollen Freistellungen (Abs 4 und Abs 5 zusammen); ist der Antrag nicht gestellt
    (`.nein`), lauter Nullen. `none`: vor dem 1. Juli 1999; unmögliche Eingabe (Fraktion mit weniger als zwei Mandaten, mehr als 17
    Mandate, § 4 Abs 2 und 3); offener Antrag; mehr als 17 Freistellungen nach Abs 3; Los; keine Teilzahl mehr (alle Reste null, etwa
    `[2, 2]`); leere Liste mit Antrag; mehr Freistellungen als Mandate einer Fraktion.
    @key p22/abs4 @key p22/abs5 -/
def freistellungen (stichtag : Datum) (n : Nat) (antrag : Wertung) (mandate : List Nat) : Option (List Nat) :=
  let f := mandate.length
  let z := landesFreigestellt n
  if Datum.lt stichtag inkraft then none else
  if mandate.any (· < 2) || 17 < mandate.sum then none else
  match antrag with
  | .offen => none
  | .nein => some (List.replicate f 0)
  | .ja =>
    if 17 < z then none
    else if z ≤ f then some ((List.range f).map fun i => if i < z then 1 else 0)
    else (dHondt (mandate.map (· - 2)) (z - f) (List.replicate f 0)).bind fun ks =>
      let anteile := ks.map (· + 1)
      if (anteile.zip mandate).any (fun p => p.2 < p.1) then none else some anteile

/-- Die Stufen des Abs 3: 5 000 Bedienstete ergeben drei, 5 001 ergeben vier, 6 000 vier, 6 001 fünf (Lesart, siehe Kopf).
    @key p22/abs3 -/
theorem stmklpvg_freistellung_stufen :
    landesFreigestellt 5000 = 3 ∧ landesFreigestellt 5001 = 4 ∧ landesFreigestellt 6000 = 4 ∧ landesFreigestellt 6001 = 5 := by
  decide

/-- **Mehr Bedienstete, nie weniger Freistellungen:** die Zahl nach Abs 3 ist in der Zahl der Bediensteten nicht fallend. -/
theorem stmklpvg_freistellung_monoton (n m : Nat) (h : n ≤ m) : landesFreigestellt n ≤ landesFreigestellt m := by
  unfold landesFreigestellt
  split <;> split <;> omega

/-- Beispiel: 5 000 Bedienstete, zwei Fraktionen mit 10 und 5 Mandaten, Antrag gestellt. Abs 4 gibt jeder Fraktion eine Freistellung,
    Abs 5 die dritte an die Fraktion mit 10 Mandaten (8 gegen 3 nach Abzug). Ergebnis `[2, 1]`. -/
example : freistellungen ⟨2027, 1, 1⟩ 5000 .ja [10, 5] = some [2, 1] := by decide

/-- Beispiel ohne Verteilung nach Abs 5: 3 000 Bedienstete ergeben drei Freistellungen; von fünf Fraktionen bekommen die drei mit den
    meisten Stimmen je eine. -/
example : freistellungen ⟨2027, 1, 1⟩ 3000 .ja [5, 4, 4, 2, 2] = some [1, 1, 1, 0, 0] := by decide

example : freistellungen ⟨2027, 1, 1⟩ 3000 .offen [5, 4, 4, 2, 2] = none := by decide

example : freistellungen ⟨2027, 1, 1⟩ 3000 .nein [10, 5] = some [0, 0] := by decide

/-- Beispiel Abs 5 mit drei Fraktionen: 5 001 Bedienstete (vier), Mandate 5, 4, 3. Abs 4 gibt drei Fraktionen je eine Freistellung, Abs 5
    die vierte an die Fraktion mit dem größten Rest. Ergebnis `[2, 1, 1]`. -/
example : freistellungen ⟨2027, 1, 1⟩ 5001 .ja [5, 4, 3] = some [2, 1, 1] := by decide

/-- Gleichstand, der ohne Los aufgeht: 5 001 Bedienstete, Mandate 8 und 8. Jede Fraktion bekommt eine weitere. -/
example : freistellungen ⟨2027, 1, 1⟩ 5001 .ja [8, 8] = some [2, 2] := by decide

/-- Gleichstand mit Los: 5 000 Bedienstete, Mandate 8 und 8, eine Freistellung nach Abs 5 für zwei Fraktionen. -/
example : freistellungen ⟨2027, 1, 1⟩ 5000 .ja [8, 8] = none := by decide

/-- Beide Reste null: keine Teilzahl, keine Verteilung nach dem Text. -/
example : freistellungen ⟨2027, 1, 1⟩ 5000 .ja [2, 2] = none := by decide

/-- Mehr Freistellungen als Mandate (offen). -/
example : freistellungen ⟨2027, 1, 1⟩ 6001 .ja [3, 2] = none := by decide

/-- Unmögliche Eingaben: eine Fraktion mit einem Mandat, mehr als 17 Mandate. -/
example : freistellungen ⟨2027, 1, 1⟩ 3000 .ja [10, 5, 1] = none := by decide

example : freistellungen ⟨2027, 1, 1⟩ 3000 .ja [12, 12] = none := by decide

example : landesFreigestellt 4000 ≤ landesFreigestellt 7000 := stmklpvg_freistellung_monoton _ _ (by decide)

/-- Vergleich mit der Kennzahl des Textes: Reste 8 und 3, eine Freistellung: Die größte Zahl der Tabelle ist 8. -/
example : dHondt [8, 3] 1 [0, 0] = some [1, 0] := by decide

/-- Reste 8 und 3, drei Freistellungen: Tabelle 8, 4, 2,67 und 3; Kennzahl 3, also 2 und 1 (8/3 liegt darunter). -/
example : dHondt [8, 3] 3 [0, 0] = some [2, 1] := by decide

end AustrianLawLean.StmkLPVG.Freistellung
