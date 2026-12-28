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

§ 17 gilt in dieser Fassung seit 28. Dezember 2009, §§ 18 und 23 seit 1. Oktober 1986, § 22 seit 1. Jänner 2004. Davor verlangte
§ 22 eine Bewilligung bei Überführung außerhalb des Landes; für frühere Tage geben die Funktionen `none`.

## Rechtsprechung

Keine: 0 Treffer der Rechtssatzabfragen (VwGH, LVwG, VfGH, Justiz, 28. Dezember 2026).

## Lesarten

* **Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 23 Abs 3 verlangt die Bewilligung „auch“ für den
  Nahbereich. § 22 ordnet seit 2004 selbst keine Bewilligung mehr an; ob außerhalb des Nahbereichs eine nötig ist, sagt der Text
  daher nur mittelbar. Das Modell gibt dort `offen`, im Nahbereich `ja`.

## Nicht modelliert

* § 17 Abs 1, 2 und 4 (Vorhandensein, Errichtungspflicht, Bewilligung der Halle: die Bewilligung nach § 25 in `SbgLBG.Anlagen`).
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

/-- § 18: Darf eine Leiche außerhalb der Halle aufgebahrt werden? Nur mit Zustimmung des Totenbeschauers. -/
def aufbahrungAusserhalb (stichtag : Datum) (zustimmung : Bool) : Option Bool :=
  ab inKraft1986 stichtag zustimmung

/-- § 18: Darf die Zustimmung versagt werden? Nur bei sanitätspolizeilichen Bedenken. -/
def versagungZulaessig (stichtag : Datum) (bedenken : Wertung) : Option Wertung :=
  ab inKraft1986 stichtag bedenken

/-- § 22 Abs 2: Überführung nur durch befugtes Unternehmen. `false` heißt: dieses Unternehmen darf nicht überführen. -/
def darfUeberfuehren (stichtag : Datum) (befugt : Bool) : Option Bool :=
  ab inKraft22 stichtag befugt

/-- § 22 Abs 2 Satz 2: Die Verständigung muss „rechtzeitig“ erfolgen; wann das ist, ist eine Wertung. -/
def verstaendigungErfuellt (stichtag : Datum) (verstaendigt : Bool) (rechtzeitig : Wertung) : Option Wertung :=
  ab inKraft22 stichtag (und (ofBool verstaendigt) rechtzeitig)

/-- § 23 Abs 3: Braucht die Überführung einer enterdigten Leiche die Bewilligung der Bezirksverwaltungsbehörde? -/
def bewilligungNachEnterdigung (stichtag : Datum) (imNahbereich : Bool) : Option Wertung :=
  ab inKraft22 stichtag (if imNahbereich then .ja else .offen)

theorem halle_grenze :
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 5001 false true = some true ∧
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 5000 false true = some false ∧
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 9000 true true = some false ∧
    obduktionsraumVorsehen ⟨2026, 1, 1⟩ 9000 false false = some false ∧
    obduktionsraumVorsehen ⟨2009, 12, 28⟩ 9000 false true = some true ∧
    obduktionsraumVorsehen ⟨2009, 12, 27⟩ 9000 false true = none := by decide

/-- **§ 18:** Ohne Bedenken darf die Zustimmung nicht versagt werden. -/
theorem zustimmung_nur_bei_bedenken (d : Datum) (h : Datum.le inKraft1986 d = true) :
    versagungZulaessig d .nein = some .nein ∧ aufbahrungAusserhalb d false = some false := by
  simp [versagungZulaessig, aufbahrungAusserhalb, ab, h]

example : versagungZulaessig ⟨2026, 1, 1⟩ .nein = some .nein := (zustimmung_nur_bei_bedenken _ (by decide)).1

theorem ueberfuehrung_faelle :
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ true = some true ∧ versagungZulaessig ⟨2026, 1, 1⟩ .ja = some .ja ∧
    darfUeberfuehren ⟨2026, 1, 1⟩ false = some false ∧ darfUeberfuehren ⟨2004, 1, 1⟩ true = some true ∧
    darfUeberfuehren ⟨2003, 12, 31⟩ true = none ∧
    verstaendigungErfuellt ⟨2026, 1, 1⟩ false .ja = some .nein ∧ verstaendigungErfuellt ⟨2026, 1, 1⟩ true .ja = some .ja ∧
    verstaendigungErfuellt ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    bewilligungNachEnterdigung ⟨2026, 1, 1⟩ true = some .ja ∧ bewilligungNachEnterdigung ⟨2026, 1, 1⟩ false = some .offen ∧
    bewilligungNachEnterdigung ⟨2003, 12, 31⟩ true = none := by decide

end AustrianLawLean.SbgLBG.Ueberfuehrung
