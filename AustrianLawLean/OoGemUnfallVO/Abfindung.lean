import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Abfindung von Versehrtenrenten nach dem O.ö. Gemeinde-Unfallfürsorgegesetz (Verordnung)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 10000096 (Oberösterreich, Verordnung). Geltende Fassung am 31. Dezember 2026, RIS-Dokumente
`LOO12001071` (§ 1), `LOO12001072` (§ 2), `LOO12001073` (§ 3). Keine frühere Fassung
im RIS (§ 1 seit 3. Februar 1972 unverändert).

Wortlaut (RIS, Landesrecht):
* § 1 Z 1 (Tabelle, Zehntel-Faktoren): „Das Abfindungskapital für das Jahresausmaß 1 der Versehrtenrente beträgt …“
* § 1 Z 2: „Als Jahresausmaß der Rente im Sinne der Z. 1 gilt der vierzehnfache Monatsbetrag der Versehrtenrente
  einschließlich der Zusatzrente für Schwerversehrte, jedoch ohne Zuschüsse und ohne Wohnungsbeihilfe.“
* § 2: „Als Stichtag für die Feststellung des Alters des Versehrten und der seit dem Unfall verflossenen Zeit gilt
  der Tag der Zustimmung des Versehrten gemäß § 29 Abs. 1 … beziehungsweise der Tag der Antragstellung gemäß § 29 Abs. 2 …“

Die Tabelle ist aus dem HTML des RIS übernommen; Zeilen und Spalten sind dort eindeutig. Die Zeile „unter 25
Jahren“ endet nach der Spalte ‚mehr als 6 Jahre‘. Das Landesgesetzblatt Nr. 3/1972 selbst ist nicht gelesen.

## Geltungsbeginn

§ 3: Die Verordnung tritt mit dem Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt für Oberösterreich in
Kraft; das RIS führt sie ab 3. Februar 1972. Angewendet wurde sie als Verordnung zu § 29 des Gemeinde-
Unfallfürsorgegesetzes (Gesetzesnummer 10000089). Seit 1. Oktober 2009 (LGBl. Nr. 68/2009) verweist § 29 Abs 3
(`LOO40009783`) nicht mehr auf eine Verordnung der Landesregierung, sondern auf BGBl. II Nr. 245/1999, und die
Absätze 1 und 2, die die Verordnung nennt, regeln heute die Neufestsetzung. `abfindungCent` rechnet
daher nur für Stichtage vom 3. Februar 1972 bis 30. September 2009; `faktorZehntel` liest bloß die Tabelle. Die Verordnung steht im RIS weiter als geltend;
das Übergangsrecht der Novelle ist nicht gelesen (Näheres in `OoGemUnfallVO.Voraussetzungen`).

## Modell

* Alter: vollendete Lebensjahre am Stichtag, nach `Datum.lebensalter` (ab Beginn des Geburtstags; Lesart des
  Geburtstags nach § 903 ABGB, siehe `Grundlagen/Lebensalter.lean`).
* Verflossene Zeit: Kalenderjahre seit dem Unfall (`Datum.plusJahre`; ist der Tag im Zieljahr nicht vorhanden,
  endet das Jahr am letzten Tag des Monats). Grenzen ‚mehr als 2 Jahre‘ usw. sind Lesart.
* Stichtag ist Eingabe: der Tag der Zustimmung (§ 29 Abs 1) oder der Antragstellung (§ 29 Abs 2), jeweils in der
  Fassung bis 30. September 2009. Die Voraussetzungen prüft `OoGemUnfallVO.abfindbar`.
* Jahresausmaß: 14 × Monatsbetrag ohne Zuschüsse und Wohnungsbeihilfe (§ 1 Z 2); der Monatsbetrag ist Eingabe
  in Cent.
* Rundung: Der Text sieht keine Rundung vor. Ergibt sich kein ganzer Cent, ist das Ergebnis `none` (nicht gerundet).

## Die Tabelle (§ 1 Z 1)

Zehntel-Faktoren: `7.0` ist `70`. Eine Zahl `none` bedeutet: die Tabelle nennt für diese Zeile und Spalte nichts.

## Rechtsprechung

Keine. Die Suche nach dem Titel *Verordnung über die Abfindung von Versehrtenrenten nach dem O.ö.
Gemeinde-Unfallfürsorgegesetz* hat bei Vwgh, Lvwg und Vfgh keinen Rechtssatz gefunden (Stand 30. 12. 2026).

## Befunde

* Die Abfindung ist nur für die Tabellenzahlen gerechnet, die der RIS-Text nennt. Die Zeile „unter 25 Jahren“ nennt
  nur vier Zahlen; für 8 bis 10 Jahre und für mehr als 10 Jahre seit dem Unfall gibt das Modell `none`. Ob die
  Verordnung dort keine Zahl vorsieht oder ob die Kundmachung anders lautet, ist ohne das Landesgesetzblatt
  nicht zu entscheiden (offen).
* Die Verordnung ist seit 1. Oktober 2009 nicht mehr der Maßstab des Gesetzes, obwohl das RIS sie weiter als geltend
  führt (§ 29 Abs 3 in der Fassung ab 1. Oktober 2009; das Modell rechnet danach keinen Betrag).
* Die Faktoren nehmen mit dem Alter nicht zu (`spalte_alter_nicht_steigend`) und mit der Zeit nicht ab
  (`zeile_zeit_nicht_fallend`), für alle Zahlen, die der Text nennt.

## Nicht modelliert

* Der Stichtag ist Eingabe (§ 2). Voraussetzungen und Wirkung der Abfindung stehen in
  `OoGemUnfallVO.Voraussetzungen`; BGBl. II Nr. 245/1999, der Maßstab seit 1. Oktober 2009 für Renten bis 25 %, ist gelesen (Kundmachung
  vom 23. Juli 1999), aber nicht gerechnet; spätere Änderungen sind nicht geprüft.
* Zuschüsse und Wohnungsbeihilfe sowie die Zusatzrente für Schwerversehrte: nur als Teil des Monatsbetrags
  (Eingabe), nicht selbst berechnet.
* Die Berechnung der Versehrtenrente selbst (Gemeinde-Unfallfürsorgegesetz, nicht in diesem Paket).

@nicht-modelliert 10000096/p3: Inkrafttreten mit Kundmachung im LGBl. (Geltungsbeginn im Kopf).
@nicht-modelliert 10000096/p2: Stichtag ist Eingabe; die Regel selbst (Tag der Zustimmung oder Antragstellung) wird
  als Anwendungsregel genannt und im Modell als Parameter `stichtag` geführt.
-/

-- Modultabelle: §§ 1 bis 3 der Oö. Verordnung über die Abfindung von Versehrtenrenten (Gemeinden): Tabelle, Jahresausmaß, Stichtag | `zeile_zeit_nicht_fallend`, `spalte_alter_nicht_steigend`

namespace AustrianLawLean.OoGemUnfallVO

open AustrianLawLean.Grundlagen

/-- Zeilen der Tabelle in § 1 Z 1: Alter des Versehrten am Stichtag. -/
inductive Altersklasse where
  | unter25 | v25 | v30 | v35 | v40 | v45 | v50 | v55 | v60 | v65
  deriving DecidableEq, Repr

/-- Spalten der Tabelle in § 1 Z 1: seit dem Unfall verflossene Zeit. -/
inductive Zeitklasse where
  | bis2 | bis4 | bis6 | bis8 | bis10 | mehr10
  deriving DecidableEq, Repr

/-- Alle Zeilen in der Reihenfolge der Tabelle. -/
def altersklassen : List Altersklasse :=
  [.unter25, .v25, .v30, .v35, .v40, .v45, .v50, .v55, .v60, .v65]

/-- Index der Spalte (0 bis 5). -/
def Zeitklasse.idx : Zeitklasse → Nat
  | .bis2 => 0
  | .bis4 => 1
  | .bis6 => 2
  | .bis8 => 3
  | .bis10 => 4
  | .mehr10 => 5

/-- Die Zeilen der Tabelle in Zehnteln, je sechs Spalten. `none`: der Text nennt dort keine Zahl.
    Die Zeile „unter 25 Jahren“ nennt im RIS-Text nur vier Zahlen (Spalten bis 8 Jahre). -/
def zeile : Altersklasse → List (Option Nat)
  | .unter25 => [some 70, some 90, some 110, some 130, none, none]
  | .v25 => [some 69, some 88, some 106, some 124, some 142, some 160]
  | .v30 => [some 68, some 85, some 101, some 117, some 134, some 150]
  | .v35 => [some 67, some 82, some 96, some 111, some 126, some 140]
  | .v40 => [some 66, some 79, some 92, some 105, some 118, some 130]
  | .v45 => [some 65, some 76, some 87, some 98, some 109, some 120]
  | .v50 => [some 63, some 72, some 80, some 89, some 97, some 105]
  | .v55 => [some 61, some 67, some 73, some 79, some 85, some 90]
  | .v60 => [some 59, some 63, some 66, some 69, some 72, some 75]
  | .v65 => [some 57, some 58, some 58, some 59, some 59, some 60]

/-- Zeitklasse seit dem Unfall am Stichtag (§ 2). Vor dem Unfall: `none`. Grenzen: ‚bis zwei Jahre‘ ist
    `stichtag ≤ unfall + 2 Jahre`, ‚mehr als 2 bis 4‘ ist `unfall + 2 Jahre < stichtag ≤ unfall + 4 Jahre` usw.
    (Die Zählung der Jahre ist Lesart, siehe Kopf.) -/
def zeitklasse (unfall stichtag : Datum) : Option Zeitklasse :=
  if Datum.lt stichtag unfall then none
  else if Datum.le stichtag (unfall.plusJahre 2) then some .bis2
  else if Datum.le stichtag (unfall.plusJahre 4) then some .bis4
  else if Datum.le stichtag (unfall.plusJahre 6) then some .bis6
  else if Datum.le stichtag (unfall.plusJahre 8) then some .bis8
  else if Datum.le stichtag (unfall.plusJahre 10) then some .bis10
  else some .mehr10

/-- Zeile der Tabelle für das Alter `alter` (Vollendung am Stichtag): unter 25, dann je fünf Jahre, ab 65 die letzte Zeile. -/
def altersklasse (alter : Nat) : Altersklasse :=
  altersklassen.getD (if alter < 25 then 0 else min 9 (1 + (alter - 25) / 5)) .v65

/-- Der Faktor der Tabelle in Zehnteln (§ 1 Z 1), `none` wenn der Text für diese Zeile und Spalte nichts nennt
    der Stichtag vor dem Unfall oder der Unfall vor der Geburt liegt.

    @key 10000096/p1/z1 -/
def faktorZehntel (geb unfall stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag geb || Datum.lt unfall geb then none else
  match zeitklasse unfall stichtag with
  | none => none
  | some z => (zeile (altersklasse (Datum.lebensalter geb stichtag))).getD z.idx none

/-- Erster Tag, an dem das RIS die Verordnung führt. -/
def verordnungBeginn : Datum := ⟨1972, 2, 3⟩

/-- War die Verordnung am Stichtag der Maßstab des Gesetzes? Vom 3. Februar 1972 bis 30. September 2009. -/
def tabelleIstMassstab (stichtag : Datum) : Bool :=
  Datum.le verordnungBeginn stichtag && Datum.lt stichtag ⟨2009, 10, 1⟩

/-- Abfindungskapital in Cent für das Jahresausmaß 1 (§ 1 Z 1 und Z 2): `14 × Monatsbetrag × Faktor / 10`.
    Nur ganze Cent; ergibt sich ein Bruchteil, ist das Ergebnis `none`, weil der Text keine Rundung vorsieht.
    `none` auch für Stichtage vor dem 3. Februar 1972 und ab dem 1. Oktober 2009 (siehe Kopf).
    Der Monatsbetrag ist ohne Zuschüsse und ohne Wohnungsbeihilfe anzugeben (§ 1 Z 2). Den Grundsatz des § 1 (Eingangssatz) trägt diese Funktion.

    @key 10000096/p1/z2
    @key 10000096/p1/t1 -/
def abfindungCent (monatsbetragCent : Nat) (geb unfall stichtag : Datum) : Option Nat :=
  if !tabelleIstMassstab stichtag then none else
  match faktorZehntel geb unfall stichtag with
  | none => none
  | some f =>
    if (14 * monatsbetragCent * f) % 10 = 0 then some (14 * monatsbetragCent * f / 10) else none

/-- Spalte `j` der Tabelle über alle Zeilen (von `unter 25` bis `65 und mehr`). -/
def spalte (j : Nat) : List (Option Nat) :=
  altersklassen.map (fun a => (zeile a).getD j none)

/-! ## Beispiele

Geburt 1. 1. 1975, Unfall 1. 1. 2005, Stichtag 1. 6. 2008: 33 Jahre, mehr als 2 bis 4 Jahre seit dem Unfall → Zeile 30 bis 35, Spalte 2 bis 4 → 8,5 × 14 × 100 000 Cent / 10 = 11 900 000 Cent (119 000 Euro bei 1 000 Euro Monatsbetrag). -/

example : abfindungCent 100000 ⟨1975, 1, 1⟩ ⟨2005, 1, 1⟩ ⟨2008, 6, 1⟩ = some 11900000 := by decide

/- Beispiel: 65 Jahre und mehr, mehr als zehn Jahre seit dem Unfall → Faktor 6,0 → 14 × 1 000 Euro × 6,0 = 84 000 Euro (8 400 000 Cent). -/
example : abfindungCent 100000 ⟨1930, 1, 1⟩ ⟨1980, 1, 1⟩ ⟨2008, 12, 31⟩ = some 8400000 := by decide

/- Die Grenzen: letzter Tag des Maßstabs und erster Tag danach, erster Tag laut RIS und der Tag davor. -/
example : abfindungCent 100000 ⟨1975, 1, 1⟩ ⟨2005, 1, 1⟩ ⟨2009, 9, 30⟩ ≠ none := by decide
example : abfindungCent 100000 ⟨1975, 1, 1⟩ ⟨2005, 1, 1⟩ ⟨2009, 10, 1⟩ = none := by decide
example : abfindungCent 100000 ⟨1940, 1, 1⟩ ⟨1970, 1, 1⟩ ⟨1972, 2, 3⟩ ≠ none := by decide
example : abfindungCent 100000 ⟨1940, 1, 1⟩ ⟨1970, 1, 1⟩ ⟨1972, 2, 2⟩ = none := by decide

/- Beispiel für eine Zelle ohne Zahl: 23 Jahre alt, mehr als zehn Jahre seit dem Unfall; die Zeile
    „unter 25 Jahren“ nennt dafür keine Zahl → `none`, nicht null. -/
example : faktorZehntel ⟨2000, 1, 1⟩ ⟨2013, 1, 1⟩ ⟨2023, 6, 1⟩ = none := by decide

/- Beispiel für Rundung: 1 Cent Monatsbetrag, Faktor 6,8 → 14 × 68 / 10 = 95,2 Cent, also `none`. -/
example : abfindungCent 1 ⟨1975, 1, 1⟩ ⟨2008, 1, 1⟩ ⟨2009, 6, 1⟩ = none := by decide

/-! ## Sätze -/

/-- Konsistenzsatz der Tabelle: In jeder Zeile nimmt der Faktor mit der verflossenen Zeit nicht ab (über die
Zahlen, die der Text nennt). Das ist eine Eigenschaft der Tabelle, kein Rechtssatz. -/
theorem zeile_zeit_nicht_fallend :
    ∀ a ∈ altersklassen, List.Pairwise (· ≤ ·) ((zeile a).filterMap id) := by
  decide

/-- Konsistenzsatz der Tabelle: In jeder Spalte nimmt der Faktor mit dem Alter nicht zu (über die Zahlen,
    die der Text nennt). Das ist eine Eigenschaft der Tabelle, kein Rechtssatz. -/
theorem spalte_alter_nicht_steigend :
    ∀ j, j < 6 → List.Pairwise (· ≥ ·) ((spalte j).filterMap id) := by
  decide

/-- Vor dem Unfall gibt es keine Zeitklasse: der Stichtag liegt vor dem Unfall, also kein Faktor. -/
theorem faktor_vor_unfall (geb unfall stichtag : Datum) (h : Datum.lt stichtag unfall = true) :
    faktorZehntel geb unfall stichtag = none := by
  simp [faktorZehntel, zeitklasse, h]

/-- Ausgewiesen (entfaltet die Definition): Ab dem 1. Oktober 2009 rechnet das Modell für keinen Menschen, keinen Unfall und keinen Betrag nach der
    Tabelle. -/
theorem abfindungCent_seit_2009 (betrag : Nat) (geb unfall stichtag : Datum)
    (h : Datum.lt stichtag ⟨2009, 10, 1⟩ = false) : abfindungCent betrag geb unfall stichtag = none := by
  simp [abfindungCent, tabelleIstMassstab, h]

example : abfindungCent 100000 ⟨1990, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2023, 6, 1⟩ = none :=
  abfindungCent_seit_2009 _ _ _ _ (by decide)

end AustrianLawLean.OoGemUnfallVO
