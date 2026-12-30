import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Pflichtschulorganisationsgesetz 1992: ganztägige Schulformen (§ 3a Abs 4 bis 6)

Keine Rechtsauskunft. Siehe README.

Fassung: § 3a (`LOO40012416`), Gesetzesnummer `10000353`.

Wortlaut aus dem RIS (Landesrecht Oberösterreich, Gesetzesnummer 10000353), Fassung `LOO40012416` (in Kraft seit 1. September
2011, Anmerkung „LGBl.Nr. 60/2012“ zu Abs 4 bis 6 steht in diesem Dokument). Die früheren Fassungen (1. September
2006 bis 31. August 2011 und 1992 bis 2006) sind nicht modelliert: `pflichtBeginn`, `abs5Befugt` und `einstellenPflicht`
geben für jeden Stichtag vor dem 1. September 2011 `none`.

§ 3a Abs 4: „Die Bewilligung nach § 37 verpflichtet den gesetzlichen Schulerhalter zur Führung der Pflichtschule als ganztägige
Schule, wenn“ 1. „für die Tagesbetreuung mindestens 15 Schülerinnen und Schüler“ (auch klassen-, schulstufen-, schul- oder
schulartenübergreifend), 2. „bei sonstigem Nichtzustandekommen der schulischen Tagesbetreuung auch bei schulartenübergreifender
Führung mindestens 12 Schülerinnen und Schüler“ zu Beginn eines Schuljahres angemeldet sind und die personellen Voraussetzungen
hiefür gegeben sind. „Sinkt die Zahl der teilnehmenden Schülerinnen und Schüler während des Schuljahres auf unter 15 bzw. 12,
darf die ganztägige Führung beibehalten bleiben, sofern die Zahl der teilnehmenden Schülerinnen und Schüler 10 bzw. 8 nicht
unterschreitet und die personellen Voraussetzungen weiterhin gegeben sind.“

§ 3a Abs 5: „Sind zu Beginn eines Schuljahres für die Tagesbetreuung weniger als 15, aber mindestens 10 Schülerinnen und
Schüler, bei sonstigem Nichtzustandekommen der schulischen Tagesbetreuung auch bei schulartenübergreifender Führung weniger als
12, aber mindestens 8 Schülerinnen und Schüler am vorgesehenen Standort gemeldet, kann die Pflichtschule in diesem Schuljahr als
ganztägige Schule geführt werden, sofern die personellen Voraussetzungen (Lehrerinnen und Lehrer, Erzieherinnen und Erzieher, Freizeitpädagoginnen und -pädagogen) hiefür gegeben sind.“

§ 3a Abs 6: „Sinkt die Zahl der an der Tagesbetreuung teilnehmenden Schülerinnen und Schüler während des Schuljahres auf weniger
als die im Abs. 5 festgelegten Werte, ist die Tagesbetreuung jedenfalls für dieses Schuljahr einzustellen.“

## Lesarten (nicht im Wortlaut entschieden)

* **Bewilligung auch für Abs 5.** § 37 Abs 1 verlangt die Bewilligung der Bildungsdirektion für jede Bestimmung als ganztägige
  Schule. Abs 5 nennt sie nicht. Das Modell setzt sie auch für Abs 5 voraus (Eingabe `bewilligt`); ohne sie gibt es keine Befugnis.
  Nach § 37 Abs 3 Z 1 wird nur bei 15 bzw. 12 Anmeldungen bewilligt; bei 8 bis 11 kann also nur eine früher erteilte Bewilligung
  gemeint sein.
* **Untergrenze während des Jahres.** 10 oder 8 ordnet der Wortlaut den Werten 15 und 12 zu. Ob die Schule nach den Werten ohne
  Zusatz (15, 10) oder nach denen „bei sonstigem Nichtzustandekommen“ (12, 8) geführt wird, ist die Eingabe `zweiterWeg`; das
  gilt für Schulen, die nach Abs 4 oder nach Abs 5 begonnen haben.
* **Personelle Voraussetzungen** sind Tatsachen (Eingabe, ohne Voreinstellung). Ob sie vorliegen, beurteilt das Modell nicht.
* **Abs 6 gilt für Schulen, die nach Abs 4 oder 5 geführt werden.** Das Modell prüft nur die Zahl; die Vorfrage, ob die Schule
  so begonnen hat, ist eine Eingabe des Aufrufers.

## Geltungsbeginn

Die Funktionen gelten für Stichtage ab 1. September 2011 (Fassung `LOO40012416`). Ob die Zahlen 15, 12, 10 und 8 schon in dieser
Fassung stehen oder erst mit LGBl. Nr. 60/2012 hineingekommen sind, ist aus dem RIS allein nicht ablesbar; offen, bis die
Änderungsnorm gelesen ist.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Vwgh, Lvwg, Vfgh; Worte ‚Tagesbetreuung‘ und ‚ganztägige‘ mit dem
Gesetzestitel): keine Entscheidung zu § 3a gefunden; der einzige Treffer beim Vwgh (Ra 2024/10/0040) führt § 53 des Gesetzes an und
ist nicht gelesen.

## Befunde

* **Die Pflicht beginnt bei 15, ausnahmsweise bei 12.** Die Zwölfer-Grenze gilt nur, wenn die Tagesbetreuung sonst nicht zustande
  käme. Ohne diese Bedingung dürfen 10 bis 14 angemeldete Kinder ganztägig geführt werden, müssen aber nicht (§ 3a Abs 4 und 5).
* **Während des Jahres genügen 10 (oder 8) Kinder.** Ab dieser Zahl darf die ganztägige Führung bleiben, sofern das Personal da
  ist (Abs 4 Satz 2); darunter ist sie einzustellen (Abs 6).

## Nicht modelliert

* § 3a Abs 1 bis 3 (Gliederung, verschränkte Abfolge mit Anmeldung aller Schüler und Zustimmung von zwei Dritteln, Gruppen).
* § 37 (Antrag, Bewilligungsvoraussetzungen): nur die Bewilligung als Eingabe.
* Die Anmeldung „am vorgesehenen Standort“ und das Schuljahr als Zeitraum: die Zahl ist eine Eingabe.
* Schulerhaltung und Beiträge (§§ 4 und 5).
* Übergangs- und Inkrafttretensbestimmungen der Novelle LGBl. Nr. 60/2012: nicht gelesen.
-/
-- Modultabelle: § 3a Abs 4 bis 6 Oö. Pflichtschulorganisationsgesetz 1992 (ganztägige Schulform) | `pflichtBeginn`, `abs5Befugt`, `einstellenPflicht`

namespace AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

open AustrianLawLean.Grundlagen

/-- Beginn der modellierten Fassung `LOO40012416` (§ 3a, 1. September 2011). -/
def fassungBeginn : Datum := ⟨2011, 9, 1⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Pflicht nach § 3a Abs 4 (Schulbeginn): Bewilligung, Anmeldungen zu Beginn des Schuljahres (15, oder 12 bei
Nichtzustandekommen sonst) und personelle Voraussetzungen. Ein `false` heißt nur: Abs 4 begründet keine Pflicht. -/
def pflichtBeginnFestgestellt (bewilligt : Bool) (anmeldungen : Nat) (sonstNichtZustande personell : Bool) : Bool :=
  bewilligt && (decide (15 ≤ anmeldungen) || (sonstNichtZustande && decide (12 ≤ anmeldungen))) && personell

/-- Befugnis nach § 3a Abs 5 (Schulbeginn unter der Pflichtgrenze): Zahl 10 bis unter 15, oder 8 bis unter 12 bei
Nichtzustandekommen sonst. `false` heißt nur: Abs 5 erlaubt es nicht (kein Verbot). Mit `true` und einer Zahl von 12 bis 14
besteht zugleich die Befugnis nach Abs 5 und, mit der Zwölfer-Alternative, die Pflicht nach Abs 4 Z 2: beide Aussagen gelten
nebeneinander, Abs 4 geht vor, wo die Zwölfer-Alternative greift. -/
def abs5BefugtFestgestellt (bewilligt : Bool) (anmeldungen : Nat) (sonstNichtZustande personell : Bool) : Bool :=
  bewilligt && personell &&
    ((decide (10 ≤ anmeldungen) && decide (anmeldungen < 15)) ||
      (sonstNichtZustande && decide (8 ≤ anmeldungen) && decide (anmeldungen < 12)))

/-- Untergrenze während des Schuljahres: 10, oder 8 nach den Werten bei sonstigem Nichtzustandekommen (`zweiterWeg`, Abs 4 und 5). -/
def untergrenze (zweiterWeg : Bool) : Nat := if zweiterWeg then 8 else 10

/-- Befugnis nach § 3a Abs 4 Satz 2: Führung darf bleiben, wenn die Zahl die Untergrenze nicht unterschreitet
und die personellen Voraussetzungen weiter gegeben sind. `false` heißt nur: diese Befugnis fehlt (kein Verbot, das Jahr
bleibt nach Abs 6 zu prüfen). -/
def fortfuehrungErlaubtFestgestellt (zweiterWeg : Bool) (anmeldungen : Nat) (personell : Bool) : Bool :=
  decide (untergrenze zweiterWeg ≤ anmeldungen) && personell

/-- Einstellungspflicht nach § 3a Abs 6: Zahl unter den Werten des Abs 5. `false` heißt nur: keine Einstellung nach Abs 6
(die Befugnis des Abs 4 Satz 2 kann trotzdem fehlen). -/
def einstellenPflichtFestgestellt (zweiterWeg : Bool) (anmeldungen : Nat) : Bool :=
  decide (anmeldungen < untergrenze zweiterWeg)

/-- Pflicht nach Abs 4 am Stichtag; `none`, wenn der Stichtag vor der modellierten Fassung liegt. -/
def pflichtBeginn (stichtag : Datum) (bewilligt : Bool) (anmeldungen : Nat) (sonstNichtZustande personell : Bool) :
    Option Bool :=
  if inFassung stichtag then some (pflichtBeginnFestgestellt bewilligt anmeldungen sonstNichtZustande personell)
  else none

/-- Befugnis nach Abs 5 am Stichtag; `none` vor der modellierten Fassung. -/
def abs5Befugt (stichtag : Datum) (bewilligt : Bool) (anmeldungen : Nat) (sonstNichtZustande personell : Bool) :
    Option Bool :=
  if inFassung stichtag then some (abs5BefugtFestgestellt bewilligt anmeldungen sonstNichtZustande personell)
  else none

/-- Einstellungspflicht nach Abs 6 am Stichtag; `none` vor der modellierten Fassung. -/
def einstellenPflicht (stichtag : Datum) (zweiterWeg : Bool) (anmeldungen : Nat) : Option Bool :=
  if inFassung stichtag then some (einstellenPflichtFestgestellt zweiterWeg anmeldungen) else none

-- Beispiele: beide Seiten jeder Grenze

example : pflichtBeginnFestgestellt true 15 false true = true := by decide
example : pflichtBeginnFestgestellt true 14 false true = false := by decide
example : pflichtBeginnFestgestellt true 12 true true = true := by decide
example : pflichtBeginnFestgestellt true 12 false true = false := by decide
example : abs5BefugtFestgestellt true 10 false true = true := by decide
example : abs5BefugtFestgestellt true 9 false true = false := by decide
example : abs5BefugtFestgestellt true 9 true true = true := by decide
example : abs5BefugtFestgestellt true 12 false true = true := by decide
example : abs5BefugtFestgestellt true 8 false true = false := by decide
example : abs5BefugtFestgestellt true 8 true true = true := by decide
example : einstellenPflichtFestgestellt false 9 = true := by decide
example : einstellenPflichtFestgestellt false 10 = false := by decide
example : einstellenPflichtFestgestellt true 7 = true := by decide
example : einstellenPflichtFestgestellt true 8 = false := by decide
example : pflichtBeginn ⟨2011, 8, 31⟩ true 20 false true = none := by decide
example : pflichtBeginn ⟨2026, 12, 30⟩ true 15 false true = some true := by decide

-- Sätze

/-- Ausgewiesen (entfaltet die Definition): Ohne die Zwölfer-Alternative verlangt Abs 4 mindestens 15 Anmeldungen: unter 15 entsteht ohne Fallback keine Pflicht. -/
theorem pflicht_unter_15_ohne_fallback (b p : Bool) (n : Nat) (h : n < 15) :
    pflichtBeginnFestgestellt b n false p = false := by
  have h15 : ¬ (15 ≤ n) := by omega
  simp [pflichtBeginnFestgestellt, h15]

/-- Ausgewiesen (entfaltet die Definition): 9 Kinder erlauben das Bleiben nur bei der Untergrenze 8. -/
theorem neun_nur_auf_zweitem_weg (p : Bool) :
    fortfuehrungErlaubtFestgestellt false 9 p = false ∧ fortfuehrungErlaubtFestgestellt true 9 p = p := by
  cases p <;> decide

/-- Ausgewiesen (entfaltet die Definition): ab 15 Anmeldungen und ohne Zwölfer-Alternative besteht keine Befugnis nach Abs 5. -/
theorem abs5_und_pflicht_schliessen_aus (b p : Bool) (n : Nat) (h : 15 ≤ n) :
    abs5BefugtFestgestellt b n false p = false := by
  have h15 : ¬ (n < 15) := by omega
  simp [abs5BefugtFestgestellt, h15]

/-- Beispiel zu `abs5_und_pflicht_schliessen_aus`: 15 Anmeldungen sind Pflicht, keine Befugnis. -/
example : pflichtBeginnFestgestellt true 15 false true = true ∧ abs5BefugtFestgestellt true 15 false true = false := by
  decide

end AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung
