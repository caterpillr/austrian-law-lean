import AustrianLawLean.ASVG.Zuschlaege113
import AustrianLawLean.Grundlagen.Datum

/-!
# GSVG: Anpassung der Pensionen (§§ 49 bis 54)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`.
§ 49 (`NOR12098524`), § 50 (`NOR40269763`), § 51 (`NOR40021915`), § 52 (`NOR12098527`), § 53 (`NOR40198872`),
§ 53a (`NOR12098529`), § 54 (`NOR40066215`).

Die §§ 47 und 48 stehen in `GSVG.Beitragsgrundlage`. Die Anpassungen 2023 bis 2027 folgen Sonderregeln (§§ 401, 409,
416, 421, 427, `GSVG.Pensionsanpassung`); die Regel des § 50 wird hier für Anpassungsjahre ab 2028 gerechnet, für die am
31. Dezember 2026 keine Sonderregel kundgemacht ist.

Personenkreis: Bezieher einer Pension aus der Pensionsversicherung nach dem GSVG, Anpassung zum 1. Jänner ab 2028.

*§ 53b (BGBl. I Nr. 147/2026, ab 1. Jänner 2028, im RIS noch nicht eingearbeitet) bestimmt das Gesamtpensionseinkommen für
die Anpassung: Das Gesamtpensionseinkommen einer Person ist die Summe aller ihrer Pensionen aus der gesetzlichen
Pensionsversicherung, auf die nach den am 31. Dezember des der Wirksamkeit der Anpassung vorangehenden Jahres in Geltung
stehenden Vorschriften Anspruch besteht, jedoch vor Anwendung von Ruhens- und Wegfallsbestimmungen sowie der Bestimmungen
nach § 55 Abs. 2 Z 2 dritter und vierter Satz. Er nennt Ausnahmen (etwa Kinderzuschüsse und Ausgleichszulage) und weitere
Bezüge und wirkt erst, wenn eine Regel das Gesamtpensionseinkommen verwendet. Er wird hier nicht gerechnet.*

Zitate:
* **§ 50 Abs 1 GSVG:** „mit dem Anpassungsfaktor (§ 47) zu vervielfachen.“ „Lit. b ist nicht anzuwenden, wenn der Stichtag für die Pension des Verstorbenen gleichfalls am 1. Jänner dieses Jahres liegt.“
* **§ 50 Abs 1a GSVG:** „mit 50% jenes Erhöhungsbetrages zu erhöhen sind, der sich aus der Anwendung des Anpassungsfaktors ergeben würde.“ „ist der Stichtag dieser Leistung maßgebend.“
* **§ 50 Abs 2a GSVG:** „die mit dem Hundertsatz von 60 bemessene Pension der Anpassung nach Abs. 1 zugrunde zu legen.“
* **§ 51 GSVG:** „wird jedoch der feste Betrag mit 1. Jänner eines Jahres in Geltung gesetzt, so ist dieser Betrag zur Vervielfachung heranzuziehen.“
* **§ 54 GSVG:** „entstehen in dem Zeitpunkt, in dem die hiefür vorgesehenen Voraussetzungen erfüllt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. Justiz, Rechtssätze: `GSVG §50` 1 Treffer, `GSVG §54` 1 Treffer, `GSVG §51` und
`GSVG §53a` 0 Treffer; VwGH, Rechtssätze: `GSVG §51` 0 Treffer; VfGH, Rechtssätze: `GSVG §50` 3 Treffer. Entscheidungstexte
nicht durchsucht, BVwG nicht abgefragt, die übrigen Paragrafen nicht abgefragt.

* **RS0120129** (`ECLI:AT:OGH0002:2005:RS0120129`, 10 ObS 34/05f): »Der Oberste Gerichtshof hegt keine Bedenken gegen die
  Verfassungsmäßigkeit des § 50 Abs 2 GSVG.«
* VfGH 4. 12. 2023, G197/2023 ua (`ECLI:AT:VFGH:2023:G197.2023`): Anträge auf Aufhebung der Halbierung der ersten Anpassung
  (§ 50 Abs 1a in der Fassung BGBl. I Nr. 28/2021) abgewiesen; kein Verstoß gegen den Gleichheitssatz. Dieselbe Regel wird
  in `halbiert50` gerechnet.
* RS0119517 (`ECLI:AT:OGH0002:2004:RS0119517`) betrifft einen zweiten Satz des § 54 in der Fassung 1997, den der Text heute
  nicht mehr hat; nicht angewandt.

## Befunde

* Eine Pension mit Stichtag im Vorjahr wird nur um die Hälfte erhöht; bei abgeleiteten Hinterbliebenenpensionen zählt der
  Stichtag der Stammpension (`gsvg_50_erste_anpassung`).
* Die Hinterbliebenenpension mit Stichtag am 1. Jänner wird nur angepasst, wenn die Stammpension nicht selbst an diesem Tag
  begann (`gsvg_50_hinterbliebene_1_jaenner`).

## Annahmen und Lesarten

* Beträge in Cent, Anpassungsfaktor in Tausendsteln. Die Rundung auf Cent ist kaufmännisch: § 51 Satz 2 nennt sie für
  vervielfachte feste Beträge, für Pensionen ist sie angenommen. Die halbe Erhöhung wird vom gerundeten Erhöhungsbetrag
  gerundet.
* Die Pension ist der Anspruch am 31. Dezember des Vorjahres ohne Kinderzuschüsse, Ausgleichszulage und Bonus, vor Ruhens-
  und Wegfallsbestimmungen (Abs 2); diese Größen sind Eingaben.
* Teilpension nach § 4a APG: § 108h Abs 1a ASVG nennt dafür den Stichtag der Teilpension; § 50 GSVG sagt dazu nichts. Die
  Funktion rechnet mit dem eingegebenen Stichtag.
* Lit b spricht von der Pension, auf die der Verstorbene Anspruch hatte, Abs 1a von einer bereits zuerkannten Leistung; beide
  werden mit derselben Eingabe `stammStichtag` geführt. Gegenlesart: Ein Anspruch ohne Zuerkennung löst die Halbierung nach
  dem Stichtag der Hinterbliebenenpension aus.
* § 50 Abs 1: Eine künftige Sonderregel für ein Jahr ab 2028 geht vor.

## Nicht modelliert

@nicht-modelliert p49: Kundmachung der Höchstbeitragsgrundlage, Behördenpflicht; die kundgemachten Werte sind Eingaben bei § 48
@nicht-modelliert p51/t1/satz3: Kundmachung der vervielfachten Beträge, Behördenpflicht
@nicht-modelliert p52: Die Anpassung geschieht von Amts wegen: kein Antrag nötig, keine Frist; keine Rechnung
@nicht-modelliert p53: Aufgehoben durch BGBl. I Nr. 101/2000
@nicht-modelliert p53a/abs1: Aufwertungszahl 1992, erledigt; wirkt nur bei Berechnungen für 1992
@nicht-modelliert p53a/abs2: Höchstbeitragsgrundlage 1992, erledigt
@nicht-modelliert p54: Der Anspruch entsteht mit den Voraussetzungen, nicht erst mit Antrag oder Bescheid; die Voraussetzungen rechnen die Anspruchsmodule, der Anfall ist nach § 55 getrennt

## Mutationstest

`tools/mutiere.py`, 1. Jänner 2027. Gleichwertig und darum nicht tötbar: Monat oder Tag 0 im Vergleichsdatum von `erfasst50` (es
gibt sie nicht) und die vertauschten Argumente von `festerBetrag` in `angepasst50` und `vervielfacht51` (ein Produkt; damit hat
`vervielfacht51` keinen anderen Mutanten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49 bis 54 GSVG (Anpassung der Pensionen, erste Anpassung), VfGH G197/2023, OGH RS0120129 | `gsvg_50_erste_anpassung`, `gsvg_50_hinterbliebene_1_jaenner`, `gsvg_50_abs2a`, `gsvg_50_bemessungsgrundlage`, `gsvg_51_fester_betrag`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Anpassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ASVG.Zuschlaege113 (festerBetrag)

/-- § 50 Abs 1 lit a und b mit Schlussteil Satz 2: Wird die Pension zum 1. Jänner des Jahres `jahr` angepasst? Lit a: Stichtag
    vor diesem Tag. Lit b: Hinterbliebenenpension mit Stichtag genau an diesem Tag, bemessen von einer Pension, auf die der
    Verstorbene am Todestag Anspruch hatte (`stammStichtag`: deren Stichtag; `none`: nicht so bemessen), außer deren Stichtag
    ist derselbe 1. Jänner.
    @key p50/abs1/satz1
    @key p50/abs1/lita
    @key p50/abs1/litb
    @key p50/abs1/s1/satz2 -/
def erfasst50 (jahr : Nat) (stichtag : Datum) (hinterblieben : Bool) (stammStichtag : Option Datum) : Bool :=
  Datum.lt stichtag ⟨jahr, 1, 1⟩ ||
    (hinterblieben && decide (stichtag = ⟨jahr, 1, 1⟩) &&
      (match stammStichtag with
        | some s => decide (s ≠ ⟨jahr, 1, 1⟩)
        | none => false))

/-- § 50 Abs 1a: Ist es die erstmalige Anpassung mit nur der Hälfte? Maßgebend ist der Stichtag im Vorjahr, bei
    Hinterbliebenenpensionen aus einer bereits zuerkannten Leistung deren Stichtag (`stammStichtag`).
    @key p50/abs1a/satz2 -/
def halbiert50 (jahr : Nat) (stichtag : Datum) (hinterblieben : Bool) (stammStichtag : Option Datum) : Bool :=
  let s := match hinterblieben, stammStichtag with
    | true, some s => s
    | _, _ => stichtag
  decide (s.jahr + 1 = jahr)

/-- § 50 Abs 2 und 2a: Welcher Betrag liegt der Anpassung zugrunde? Bei einer Hinterbliebenenpension, für die sich am
    31. Dezember durch § 145 Abs 2 oder 6a kein Auszahlungsbetrag ergibt, die mit 60 vH bemessene Pension, sonst der Anspruch.
    @key p50/abs2/satz1
    @key p50/abs2a -/
def grundlage50 (hinterblieben ohneAuszahlung145 : Bool) (anspruch anspruch60 : Nat) : Nat :=
  if hinterblieben && ohneAuszahlung145 then anspruch60 else anspruch

/-- § 50 Abs 1 und 1a, Abs 2 Satz 2: die angepasste Pension (alle Bestandteile) in Cent. Für Jahre vor 2028 `none` (Sonderregeln,
    `GSVG.Pensionsanpassung`), ebenso bei einem Faktor unter 1,000 (nicht gerechnet). Nicht erfasste Pensionen bleiben gleich.
    @key p50/abs1/s1/satz1
    @key p50/abs1a/satz1
    @key p50/abs2/satz2 -/
def angepasst50 (jahr : Nat) (stichtag : Datum) (hinterblieben : Bool) (stammStichtag : Option Datum)
    (faktorTausendstel betrag : Nat) : Option Nat :=
  if jahr < 2028 ∨ faktorTausendstel < 1000 then none
  else if !erfasst50 jahr stichtag hinterblieben stammStichtag then some betrag
  else
    let neu := festerBetrag betrag faktorTausendstel
    if halbiert50 jahr stichtag hinterblieben stammStichtag then some (betrag + (neu - betrag + 1) / 2)
    else some neu

/-- § 50 Abs 1 bis 3: Die Pension nach der Anpassung mit den hinzutretenden Kinderzuschüssen, der Ausgleichszulage und dem Bonus
    nach § 156a (nach deren eigenen Vorschriften, Eingaben). Ergebnis vor Ruhens- und Wegfallsbestimmungen; im Fall des Abs 2a ist
    es die angepasste 60-vH-Pension, § 145 ist nicht erneut angewandt.
    @key p50/abs3 -/
def mitZuschlaegen50 (jahr : Nat) (stichtag : Datum) (hinterblieben : Bool) (stammStichtag : Option Datum)
    (faktorTausendstel : Nat) (ohneAuszahlung145 : Bool)
    (anspruch anspruch60 kinderzuschuss ausgleichszulage bonus : Nat) : Option Nat :=
  (angepasst50 jahr stichtag hinterblieben stammStichtag faktorTausendstel
    (grundlage50 hinterblieben ohneAuszahlung145 anspruch anspruch60)).map
    (· + kinderzuschuss + ausgleichszulage + bonus)

/-- § 50 Abs 4 Satz 3: Der Anpassungsfaktor für 1990 ist das Produkt von 1,030 und 1,010, hier in Zehntausendsteln.
    @key p50/abs4/satz3 -/
def faktor1990 : Nat := 10300 * 10100 / 10000

/-- § 50 Abs 4 Satz 1 und 2, Abs 5: Die Bemessungsgrundlage aus einem früheren Versicherungsfall (auch bei § 148) wird mit den
    Anpassungsfaktoren vervielfacht, die auf die entzogene oder erloschene Pension anzuwenden gewesen wären, jeweils auf dem
    Betrag des Vorjahres (Faktoren in Zehntausendsteln, in zeitlicher Folge).
    @key p50/abs4/satz1
    @key p50/abs4/satz2
    @key p50/abs5 -/
def bemessungFortgeschrieben50 (betrag : Nat) (faktorenZehntausendstel : List Nat) : Nat :=
  faktorenZehntausendstel.foldl (fun b f => (b * f + 5000) / 10000) betrag

/-- § 51 Satz 1 und 2: ein fester Betrag (Cent) mit Aufwertungszahl oder Anpassungsfaktor (Tausendstel) vervielfacht und auf Cent
    gerundet. `mit1Jaenner`: der feste Betrag, der mit 1. Jänner in Geltung gesetzt wird; sonst `none`, dann gilt der Betrag vom
    31. Dezember.
    @key p51/t1/satz1
    @key p51/t1/satz2 -/
def vervielfacht51 (am3112 : Nat) (mit1Jaenner : Option Nat) (faktorTausendstel : Nat) : Nat :=
  festerBetrag (mit1Jaenner.getD am3112) faktorTausendstel

/-! ## Sätze -/

/-- Stichtag im Vorjahr: nur die Hälfte; ein Jahr früher: voll. Bei abgeleiteten Hinterbliebenenpensionen zählt der Stichtag
    der Stammpension; die eigene Pension beachtet ihn nicht. -/
theorem gsvg_50_erste_anpassung :
    angepasst50 2028 ⟨2027, 12, 1⟩ false none 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2027, 1, 1⟩ false none 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2026, 12, 1⟩ false none 1030 200000 = some 206000 ∧
    angepasst50 2028 ⟨2027, 7, 1⟩ true (some ⟨2025, 3, 1⟩) 1030 200000 = some 206000 ∧
    angepasst50 2028 ⟨2027, 7, 1⟩ true (some ⟨2027, 3, 1⟩) 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2027, 7, 1⟩ true none 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2027, 7, 1⟩ false (some ⟨2025, 3, 1⟩) 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2027, 7, 1⟩ false none 1001 100 = some 100 ∧
    angepasst50 2028 ⟨2026, 7, 1⟩ false none 1001 500 = some 501 ∧
    angepasst50 2028 ⟨2027, 7, 1⟩ false none 1001 500 = some 501 ∧
    angepasst50 2027 ⟨2025, 7, 1⟩ false none 1030 200000 = none ∧
    angepasst50 2028 ⟨2025, 7, 1⟩ false none 999 200000 = none ∧
    angepasst50 2028 ⟨2025, 7, 1⟩ false none 1000 200000 = some 200000 := by decide +kernel

/-- Lit a und b: Stichtag am 1. Jänner: nur die von einer früheren Pension bemessene Hinterbliebenenpension wird angepasst. -/
theorem gsvg_50_hinterbliebene_1_jaenner :
    erfasst50 2028 ⟨2027, 12, 1⟩ false none = true ∧ erfasst50 2028 ⟨2028, 1, 1⟩ false none = false ∧
    erfasst50 2028 ⟨2028, 1, 1⟩ true (some ⟨2020, 5, 1⟩) = true ∧
    erfasst50 2028 ⟨2028, 1, 1⟩ true (some ⟨2028, 1, 1⟩) = false ∧
    erfasst50 2028 ⟨2028, 1, 1⟩ true none = false ∧
    erfasst50 2028 ⟨2028, 1, 1⟩ false (some ⟨2020, 5, 1⟩) = false ∧
    erfasst50 2028 ⟨2028, 2, 1⟩ true (some ⟨2020, 5, 1⟩) = false ∧
    angepasst50 2028 ⟨2028, 1, 1⟩ true (some ⟨2027, 5, 1⟩) 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2028, 1, 1⟩ false none 1030 200000 = some 200000 := by decide +kernel

/-- Ohne Auszahlungsbetrag wird die mit 60 vH bemessene Pension angepasst, sonst der Anspruch; Zuschüsse und Bonus treten dazu. -/
theorem gsvg_50_abs2a :
    grundlage50 true true 0 60000 = 60000 ∧ grundlage50 true false 50000 60000 = 50000 ∧
    grundlage50 false true 50000 60000 = 50000 ∧
    mitZuschlaegen50 2028 ⟨2020, 1, 1⟩ true none 1030 true 0 100000 1000 2000 300 = some 106300 ∧
    mitZuschlaegen50 2028 ⟨2020, 1, 1⟩ true none 1030 false 50000 100000 0 0 0 = some 51500 ∧
    mitZuschlaegen50 2027 ⟨2020, 1, 1⟩ false none 1030 false 50000 0 0 0 0 = none ∧
    mitZuschlaegen50 2028 ⟨2028, 1, 1⟩ true (some ⟨2020, 1, 1⟩) 1030 false 100000 0 0 0 0 = some 103000 := by decide +kernel

/-- Abs 4: Jeder Faktor wirkt auf den gerundeten Vorjahresbetrag; 1990 ist er 1,0403. -/
theorem gsvg_50_bemessungsgrundlage :
    faktor1990 = 10403 ∧ bemessungFortgeschrieben50 100000 [] = 100000 ∧
    bemessungFortgeschrieben50 100000 [faktor1990, 10300] = 107151 ∧
    bemessungFortgeschrieben50 1 [15000, 15000] = 3 ∧ bemessungFortgeschrieben50 1 [4999] = 0 := by decide

/-- § 51: Ein mit 1. Jänner gesetzter Betrag ersetzt den vom 31. Dezember; die Rundung ist kaufmännisch. -/
theorem gsvg_51_fester_betrag :
    vervielfacht51 100000 none 1030 = 103000 ∧ vervielfacht51 100000 (some 110000) 1030 = 113300 ∧
    vervielfacht51 5 none 1100 = 6 ∧ vervielfacht51 4 none 1100 = 4 := by decide

end AustrianLawLean.GSVG.Anpassung
