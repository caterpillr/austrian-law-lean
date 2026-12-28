import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Leichenhalle, Aufbahrung, Überführung (§§ 17, 18, 22, 23)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 17 (`LSB40011365`), § 18 (`LSB12005879`), § 22 (`LSB40005715`), § 23 (`LSB12005884`). Frühere Fassungen, gelesen: § 17 am
27. Dezember 2009 (`LSB12005878`), § 22 am 31. Dezember 2003 (`LSB12005883`).

* **§ 17 Abs 3:** „Außerdem ist in Orten mit mehr als 5000 Einwohnern, in denen keine allgemeine öffentliche Krankenanstalt besteht, bei
  der Neuerrichtung oder Erweiterung von Leichenhallen (Leichenkammern) ein Raum vorzusehen, der für die Vornahme behördlich
  angeordneter Obduktionen von Leichen ausgestattet ist.“
* **§ 18:** „Im Sterbehaus oder sonst außerhalb der Leichenhalle (Leichenkammer) kann eine Leiche nur mit Zustimmung des
  Totenbeschauers aufgebahrt werden, wobei diese Zustimmung nur versagt werden darf, wenn sanitätspolizeiliche Bedenken gegen eine
  solche Aufbahrung bestehen.“
* **§ 22 Abs 2:** „Leichen dürfen nur von gewerberechtlich befugten Leichenbestattungsunternehmen überführt werden.“ und „Das die
  Leichenüberführung vornehmende Leichenbestattungsunternehmen hat die Verwaltung des Friedhofs bzw der Feuerbestattungsanlage, wohin
  die Leiche überführt wird, rechtzeitig vom Eintreffen der Leiche zu verständigen.“
* **§ 23 Abs 3:** „Sollen eine enterdigte Leiche oder Leichenreste überführt werden, gelten die Bestimmungen des § 22 mit der Maßgabe,
  daß die Bewilligung der Bezirksverwaltungsbehörde auch in jenen Fällen erforderlich ist, in denen eine Überführung nur innerhalb des
  Gebietes der Gemeinde (des Gesundheitssprengels) einschließlich der hieran angrenzenden Gemeinden stattfindet.“

## Geltungsbeginn

§ 17 gilt in dieser Fassung seit 28. Dezember 2009, §§ 18 und 23 seit 1. Oktober 1986, § 22 seit 1. Jänner 2004. Weil § 23 Abs 3
auf § 22 verweist und nur dessen Fassung ab 2004 modelliert ist, beginnt `bewilligungNachEnterdigung` erst 2004. Davor verlangte
§ 22 eine Bewilligung bei Überführung außerhalb des Landes und bei im Totenbeschaubefund vermerkten sanitätspolizeilichen
Bedenken; für frühere Tage geben die Funktionen `none`.

## Rechtsprechung

Keine Entscheidung angeführt. Abfragen der RIS-Rechtssätze (VwGH, LVwG, VfGH, Justiz, 28. Dezember 2026): 0 Treffer. Die Suche ist noch nicht verlässlich: abgefragt wurde unter dem vollen Gesetzesnamen, nicht unter der Kurzbezeichnung, die das RIS bei
Entscheidungen führt.

## Lesarten

* **Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 23 Abs 3 verlangt die Bewilligung „auch“ für den
  Nahbereich. § 22 ordnet seit 2004 selbst keine Bewilligung mehr an; ob außerhalb des Nahbereichs eine nötig ist, sagt der Text
  daher nur mittelbar. Eine zweite Lesart schließt aus „auch in jenen Fällen“, dass außerhalb erst recht eine nötig ist. Das Modell
  gibt dort `offen`, im Nahbereich `ja`.

## Nicht modelliert

* § 17 Abs 1, 2 und 4 (Vorhandensein, Errichtungspflicht, Bewilligung der Halle durch die Bezirksverwaltungsbehörde mit sinngemäßer
  Anwendung von § 25 Abs 1, 3, 3a und 4).
* § 22 Abs 1 (Anforderungen der Verordnung an Sarg und Fahrzeug), § 23 Abs 1 und 2 (`SbgLBG.Grab.enterdigung`), Abs 4
  (Ausnahmen für die Kriegsgräberfürsorge: Ermessen).
-/

-- Modultabelle: §§ 17, 18, 22, 23 Abs 3 Salzburger Leichen- und Bestattungsgesetz 1986, Leichenhalle und Überführung | `zustimmung_nur_bei_bedenken`

namespace AustrianLawLean.SbgLBG.Ueberfuehrung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung Wertung

/-- Gibt `f` nur für Stichtage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

def inKraft1986 : Datum := ⟨1986, 10, 1⟩
def inKraft17 : Datum := ⟨2009, 12, 28⟩
def inKraft22 : Datum := ⟨2004, 1, 1⟩

/-- § 17 Abs 3: Muss bei einer Neuerrichtung oder Erweiterung der Halle ein Obduktionsraum vorgesehen werden? -/
def obduktionsraumVorsehen (stichtag : Datum) (einwohner : Nat) (allgemeinesKrankenhaus neuOderErweiterung : Bool) : Option Bool :=
  ab inKraft17 stichtag (decide (5000 < einwohner) && !allgemeinesKrankenhaus && neuOderErweiterung)

/-- § 18: Darf eine Leiche außerhalb der Halle aufgebahrt werden? Nur „nach durchgeführter Totenbeschau“ und mit Zustimmung des
    Totenbeschauers. -/
def aufbahrungAusserhalb (stichtag : Datum) (beschauDurchgefuehrt zustimmung : Bool) : Option Bool :=
  ab inKraft1986 stichtag (beschauDurchgefuehrt && zustimmung)

/-- § 18: Darf die Zustimmung versagt werden? „nur … wenn“: ohne sanitätspolizeiliche Bedenken nein; mit Bedenken sagt der Text
    nicht, dass versagt werden muss oder darf (`offen`). -/
def versagungZulaessig (stichtag : Datum) (bedenken : Wertung) : Option Wertung :=
  ab inKraft1986 stichtag (und bedenken .offen)

/-- § 22 Abs 2: Überführung „nur“ durch befugte Unternehmen: ohne Befugnis nein; mit Befugnis gelten die übrigen Anforderungen
    weiter (`offen`). -/
def darfUeberfuehren (stichtag : Datum) (befugt : Bool) : Option Wertung :=
  ab inKraft22 stichtag (und (ofBool befugt) .offen)

/-- § 22 Abs 2 Satz 2: Die Verständigung muss „rechtzeitig“ erfolgen; wann das ist, ist eine Wertung. -/
def verstaendigungErfuellt (stichtag : Datum) (verstaendigt : Bool) (rechtzeitig : Wertung) : Option Wertung :=
  ab inKraft22 stichtag (und (ofBool verstaendigt) rechtzeitig)

/-- § 23 Abs 3: Braucht die Überführung einer enterdigten Leiche die Bewilligung der Bezirksverwaltungsbehörde? -/
def bewilligungNachEnterdigung (stichtag : Datum) (imNahbereich : Bool) : Option Wertung :=
  ab inKraft22 stichtag (if imNahbereich then .ja else .offen)

/-- § 17 Abs 3 an der Grenze (ausgewiesen: Beispiele zur Definition). -/
theorem halle_grenze :
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 5001 false true = some true ∧
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 5000 false true = some false ∧
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 9000 true true = some false ∧
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 9000 false false = some false ∧
    obduktionsraumVorsehen ⟨2009, 12, 28⟩ 9000 false true = some true ∧
    obduktionsraumVorsehen ⟨2009, 12, 27⟩ 9000 false true = none := by decide

/-- **§ 18:** Ohne Bedenken darf die Zustimmung nicht versagt werden. -/
theorem zustimmung_nur_bei_bedenken (d : Datum) (h : Datum.le inKraft1986 d = true) :
    versagungZulaessig d .nein = some .nein ∧ aufbahrungAusserhalb d true false = some false := by
  simp [versagungZulaessig, aufbahrungAusserhalb, ab, h, und]

example : versagungZulaessig ⟨2026, 1, 1⟩ .nein = some .nein := (zustimmung_nur_bei_bedenken _ (by decide)).1

/-- **§ 18:** Vor der Totenbeschau hilft keine Zustimmung (ausgewiesen: entfaltet die Definition). -/
theorem aufbahrung_erst_nach_beschau (d : Datum) (z : Bool) (h : Datum.le inKraft1986 d = true) :
    aufbahrungAusserhalb d false z = some false := by
  simp [aufbahrungAusserhalb, ab, h]

example : aufbahrungAusserhalb ⟨2026, 1, 1⟩ false true = some false := aufbahrung_erst_nach_beschau _ _ (by decide)

theorem ueberfuehrung_faelle :
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ true true = some true ∧ versagungZulaessig ⟨2026, 1, 1⟩ .ja = some .offen ∧
    darfUeberfuehren ⟨2026, 1, 1⟩ false = some .nein ∧ darfUeberfuehren ⟨2004, 1, 1⟩ true = some .offen ∧
    darfUeberfuehren ⟨2003, 12, 31⟩ true = none ∧
    verstaendigungErfuellt ⟨2026, 1, 1⟩ false .ja = some .nein ∧ verstaendigungErfuellt ⟨2026, 1, 1⟩ true .ja = some .ja ∧
    verstaendigungErfuellt ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    bewilligungNachEnterdigung ⟨2026, 1, 1⟩ true = some .ja ∧ bewilligungNachEnterdigung ⟨2026, 1, 1⟩ false = some .offen ∧
    bewilligungNachEnterdigung ⟨2003, 12, 31⟩ true = none := by decide

end AustrianLawLean.SbgLBG.Ueberfuehrung
