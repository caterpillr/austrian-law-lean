import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ausbildung und Aufnahme zum medizinischen Masseur (§§ 17, 18 Medizinischer Masseur- und Heilmasseurgesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Medizinischer Masseur- und Heilmasseurgesetz (MMHmG),
Gesetzesnummer `20002351`. Dokumentnummern: § 17 `NOR40037427` (in Kraft seit 1. 4. 2003; das RIS führt keine spätere Fassung), § 18 `NOR40078491`
(in Kraft seit 24. 6. 2006), § 26 `NOR40168331` (in Kraft seit
1. 9. 2015; § 26 Abs 2 gilt nach § 89 Abs 7 für Ausbildungen, die ab 1. 3. 2015 begonnen werden).

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 17 Abs 1:** „Die Ausbildung zum medizinischen Masseur umfasst 1. einen theoretischen Unterricht einschließlich praktischer
  Übungen in der Dauer von insgesamt 815 Stunden sowie 2. eine praktische Ausbildung in der Dauer von 875 Stunden, somit
  insgesamt 1 690 Stunden.“
* **§ 17 Abs 3:** „Die Ausbildung zum medizinischen Masseur ist längstens innerhalb von drei Jahren abzuschließen. Wird die
  Ausbildung nicht innerhalb von drei Jahren abgeschlossen, ist die Ausbildung neu zu beginnen.“
* **§ 18 Abs 1:** „Voraussetzungen für die Aufnahme zur Ausbildung zum medizinischen Masseur sind: 1. ein Lebensalter von mindestens
  17 Jahren, 2. die zur Erfüllung der Berufspflichten notwendige gesundheitliche Eignung, 3. die zur Erfüllung der
  Berufspflichten erforderliche Vertrauenswürdigkeit (§ 8 Abs. 5) und 4. die positive Absolvierung der 9. Schulstufe.“
* **§ 18 Abs 2:** „Vom Erfordernis des Abs. 1 Z 4 kann in Einzelfällen abgesehen werden, wenn die Person, die sich um die
  Aufnahme bewirbt, ein solches Maß an Allgemeinbildung sowie an physischer und psychischer Reife nachweist, das erwarten lässt,
  dass sie der theoretischen und praktischen Ausbildung zu folgen vermag.“
* **§ 26 Abs 1:** „Personen, die 1. zur Ausübung des Gewerbes der Massage gemäß § 94 Z 48 GewO 1994, ausgenommen ganzheitlich in
  sich geschlossener Systeme im Sinne der Massage-Verordnung BGBl. II Nr. 68/2003, berechtigt sind oder die Befähigungsprüfung
  nach dem 1. Oktober 1986 erfolgreich abgeschlossen haben und 2. die zur Erfüllung der Berufspflichten als medizinischer Masseur
  erforderliche gesundheitliche Eignung sowie Vertrauenswürdigkeit besitzen, sind berechtigt, eine verkürzte Ausbildung zum
  medizinischen Masseur zu absolvieren.“
* **§ 26 Abs 2:** „Die Ausbildung besteht aus einer praktischen Ausbildung im Rahmen der Ausbildung zum medizinischen Masseur im
  Gesamtumfang von 580 Stunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Ausbildungsdauer (§ 17 Abs 1 und 3) gilt unverändert seit 1. 4. 2003. Die Aufnahme (§ 18) gilt in der Fassung seit 24. 6. 2006
(`NOR40078491`); die Fassung vom 1. 4. 2003 (`NOR40037428`, am 2005-06-01 gelesen) verlangte statt „gesundheitlicher Eignung“ eine
„körperliche und geistige Eignung (§ 8 Abs. 3 und 4)“. Alter (Z 1) und Schulstufe (Z 4) standen schon dort. `aufnahmeVoraussetzungenW` gibt für
einen Stichtag vor dem 24. 6. 2006 `offen`.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: `ris.py judikatur "MMHmG §18"` bei Vwgh, je als Rechtssatz und als Entscheidungstext: 0 Treffer. Titelsuche „Medizinischer Masseur- und Heilmasseurgesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz. Abgefragt auch `ris.py judikatur "MMHmG §17"` bei Vwgh, als Rechtssatz und als Entscheidungstext: 0 Treffer (Dreijahresfrist und Dauer). „Keine Treffer“ heißt hier nur: unter dieser Abfrage nichts verzeichnet.

## Lesarten

* **Drei Jahre (§ 17 Abs 3):** Der Beginn ist eine Eingabe; die Frist endet am gleich bezeichneten Tag drei Jahre später. Ob
  sich ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag verschiebt, sagt das Gesetz nicht: das Modell
  gibt dazwischen `offen`. Unterbrechungen (Karenz, Krankheit) nennt der Text nicht.
* **Alter (§ 18 Abs 1 Z 1):** 17 Jahre sind am 17. Geburtstag erreicht. Für am 29. Februar Geborene gibt das Modell am
  28. Februar eines Nichtschaltjahres `offen`.
* **Reife (§ 18 Abs 2):** „kann … abgesehen werden“ ist eine Befugnis. Ist die Reife nachgewiesen, bleibt das Ergebnis `offen`.
* **Voraussetzungen, keine Aufnahme:** Über die Aufnahme entscheidet der Träger (§ 18 Abs 3 und 4). „ja“ heißt nur, dass die
  Voraussetzungen des Abs 1 erfüllt sind.

## Befunde

* **Die Stunden gehen auf (`stunden_summe`, ausgewiesen):** 815 und 875 Stunden sind 1 690.
* **Ohne 9. Schulstufe nie ein sicheres „ja“ (`ohne_schulstufe_nie_ja`):** Auch ein Reifenachweis eröffnet nur Ermessen.

## Nicht modelliert

* @nicht-modelliert 20002351/p17/abs2: Ausbildungsverhältnis oder Dienstverhältnis und Teilzeit: keine Rechtsfolge, die das Modell
  verändert.
* @nicht-modelliert 20002351/p17/abs3/satz3: Anrechnung absolvierter Inhalte nach §§ 21 und 22 durch die Ausbildungsleitung.
* @nicht-modelliert 20002351/p18/abs1/z2: die gesundheitliche Eignung nur als Eingabe; ob sie vorliegt, prüft das Modell nicht.
* @nicht-modelliert 20002351/p18/abs1/z3: Vertrauenswürdigkeit nur als Eingabe; die Merkmale des § 8 Abs 5 stehen in `MMHmG.Berechtigung`.
* @nicht-modelliert 20002351/p18/abs3: die Entscheidung über die Aufnahme durch den Träger.
* @nicht-modelliert 20002351/p18/abs4: Auswahlkriterien der Bewerber (Ermessen, Wertung ohne Zahl).
* @nicht-modelliert 20002351/p18/abs5: Blindheit schließt die Aufnahme nicht aus; das Modell führt Blindheit nicht als Merkmal.
* @nicht-modelliert 20002351/p26/abs3: das Zeugnis über die verkürzte Ausbildung (Ausstellung durch die Leitung).
* @nicht-modelliert 20002351/p19: Ausschluss von der Ausbildung (Verfahren, Anhörung).
* Modul A und B (§§ 20 bis 25 und 28), Ausbildungsleitung, kommissionelle Prüfung, Anrechnungen, Verordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 17, 18, 26 Medizinischer Masseur- und Heilmasseurgesetz | `ohne_schulstufe_nie_ja`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende

namespace AustrianLawLean.MMHmG.Ausbildung

/-- § 17 Abs 1 Z 1: Unterricht einschließlich praktischer Übungen, Stunden. -/
def stundenTheorie : Nat := 815

/-- § 17 Abs 1 Z 2: praktische Ausbildung, Stunden. -/
def stundenPraxis : Nat := 875

/-- @key 20002351/p17/abs1

§ 17 Abs 1: die beiden Teile ergeben 1 690 Stunden (ausgewiesen: rechnet nur die Zahlen des Gesetzes zusammen). -/
theorem stunden_summe : stundenTheorie + stundenPraxis = 1690 := by decide

/-- Inkrafttreten des § 17 (`NOR40037427`). -/
def ausbildungAb : Datum := ⟨2003, 4, 1⟩

/-- @key 20002351/p17/abs3

§ 17 Abs 3: Abschluss „längstens innerhalb von drei Jahren“; bei einem freien Tag als Ende bis zum nächsten Werktag `offen`. Bei Beginn vor dem
1. 4. 2003 und bei Abschluss vor Beginn ebenfalls `offen`. -/
def abschlussRechtzeitigW (beginn abschluss : Datum) : Wertung :=
  if Datum.le ausbildungAb beginn ∧ Datum.le beginn abschluss then
    rechtzeitigMitOderOhneVerschiebung (beginn.plusJahre 3) abschluss
  else offen

example : abschlussRechtzeitigW ⟨2003, 3, 31⟩ ⟨2004, 1, 1⟩ = offen ∧
    abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2026, 1, 1⟩ = offen := by decide

/-- Werktag als Ende: 10. 1. 2030 ja, 11. 1. 2030 nein. -/
example : abschlussRechtzeitigW ⟨2027, 1, 10⟩ ⟨2030, 1, 10⟩ = ja ∧
    abschlussRechtzeitigW ⟨2027, 1, 10⟩ ⟨2030, 1, 11⟩ = nein := by decide

/-- Samstag als Ende (12. 1. 2030): am Montag offen, am Dienstag nein. -/
example : abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 12⟩ = ja ∧
    abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 14⟩ = offen ∧
    abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 15⟩ = nein := by decide

/-- @key 20002351/p18/abs1/z1

§ 18 Abs 1 Z 1: „mindestens 17 Jahren“. -/
def alterW (geburt stichtag : Datum) : Wertung :=
  if geburt.monat = 2 ∧ geburt.tag = 29 ∧ stichtag = geburt.plusJahre 17 ∧ stichtag.tag = 28 then offen
  else ofBool (Datum.le (geburt.plusJahre 17) stichtag)

example : alterW ⟨2010, 3, 15⟩ ⟨2027, 3, 15⟩ = ja ∧ alterW ⟨2010, 3, 15⟩ ⟨2027, 3, 14⟩ = nein := by decide
example : alterW ⟨2008, 2, 29⟩ ⟨2025, 2, 27⟩ = nein ∧ alterW ⟨2008, 2, 29⟩ ⟨2025, 2, 28⟩ = offen ∧
    alterW ⟨2008, 2, 29⟩ ⟨2025, 3, 1⟩ = ja := by decide

/-- Eingaben nach § 18 Abs 1 und 2, ohne Voreinstellung. -/
structure Bewerbung where
  /-- § 18 Abs 1 Z 1: Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Aufnahme. -/
  stichtag : Datum
  /-- § 18 Abs 1 Z 2: gesundheitliche Eignung (Eingabe). -/
  gesundheitlichGeeignet : Bool
  /-- § 18 Abs 1 Z 3: Vertrauenswürdigkeit nach § 8 Abs 5 (`MMHmG.Berechtigung.vertrauenswuerdigW`). -/
  vertrauenswuerdig : Wertung
  /-- § 18 Abs 1 Z 4: positive Absolvierung der 9. Schulstufe. -/
  neunteSchulstufe : Bool
  /-- § 18 Abs 2: Maß an Allgemeinbildung und Reife nachgewiesen. -/
  reifeNachgewiesen : Wertung

/-- @key 20002351/p18/abs1/z4

§ 18 Abs 1 Z 4 mit Abs 2: mit Schulstufe `ja`; sonst höchstens `offen`, weil Abs 2 nur ein Kann ist. -/
def schulbildungW (b : Bewerbung) : Wertung :=
  if b.neunteSchulstufe then ja else und b.reifeNachgewiesen offen

/-- Inkrafttreten der gelesenen Fassung des § 18 (`NOR40078491`). -/
def fassungAb : Datum := ⟨2006, 6, 24⟩

/-- @key 20002351/p18/abs2

§ 18 Abs 1 und 2 zum Tag der Aufnahme; vor dem 24. 6. 2006 `offen`. -/
def aufnahmeVoraussetzungenW (b : Bewerbung) : Wertung :=
  if Datum.le fassungAb b.stichtag then
    und (alterW b.geburt b.stichtag)
      (und (ofBool b.gesundheitlichGeeignet) (und b.vertrauenswuerdig (schulbildungW b)))
  else offen

/-- Muster: 17. Geburtstag, Schulabschluss. -/
def musterAufnahme : Bewerbung :=
  { geburt := ⟨2010, 3, 15⟩, stichtag := ⟨2027, 3, 15⟩, gesundheitlichGeeignet := true,
    vertrauenswuerdig := ja, neunteSchulstufe := true, reifeNachgewiesen := offen }

example : aufnahmeVoraussetzungenW musterAufnahme = ja := by decide
example : aufnahmeVoraussetzungenW { musterAufnahme with neunteSchulstufe := false, reifeNachgewiesen := nein } = nein ∧
    aufnahmeVoraussetzungenW { musterAufnahme with neunteSchulstufe := false, reifeNachgewiesen := ja } = offen := by decide
example : aufnahmeVoraussetzungenW { musterAufnahme with geburt := ⟨1980, 1, 1⟩, stichtag := ⟨2006, 6, 23⟩ } = offen ∧
    aufnahmeVoraussetzungenW { musterAufnahme with geburt := ⟨1980, 1, 1⟩, stichtag := ⟨2006, 6, 24⟩ } = ja := by decide

/-- Ohne 9. Schulstufe gibt es nie ein sicheres „ja“, auch nicht mit Reifenachweis (§ 18 Abs 2 „kann“). -/
theorem ohne_schulstufe_nie_ja (b : Bewerbung) (h : b.neunteSchulstufe = false) : aufnahmeVoraussetzungenW b ≠ ja := by
  unfold aufnahmeVoraussetzungenW schulbildungW
  rw [h]
  cases alterW b.geburt b.stichtag <;> cases b.gesundheitlichGeeignet <;>
    cases b.vertrauenswuerdig <;> cases b.reifeNachgewiesen <;>
    cases Datum.le fassungAb b.stichtag <;> decide

example : aufnahmeVoraussetzungenW { musterAufnahme with neunteSchulstufe := false, reifeNachgewiesen := ja } ≠ ja :=
  ohne_schulstufe_nie_ja _ rfl

/-- Stichtag, ab dem die gelesene Fassung des § 26 gilt (`NOR40168331`). -/
def verkuerztAb : Datum := ⟨2015, 9, 1⟩

/-- § 89 Abs 7: § 26 Abs 2 gilt für Ausbildungen, die ab diesem Tag begonnen werden. -/
def verkuerztStundenAb : Datum := ⟨2015, 3, 1⟩

/-- @key 20002351/p26/abs1

§ 26 Abs 1: Zulassung zur verkürzten Ausbildung am `stichtag`; vor dem 1. 9. 2015 `offen`. Z 1 hat zwei Wege: die Berechtigung
zum Massagegewerbe nach § 94 Z 48 GewO 1994, ausgenommen ganzheitlich in sich geschlossene Systeme (`gewerbe`), oder die nach
dem 1. 10. 1986 erfolgreich abgeschlossene Befähigungsprüfung (`pruefung`). -/
def verkuerztZulassungW (stichtag : Datum) (gewerbe pruefung gesundheitlichGeeignet : Bool) (vertrauenswuerdig : Wertung) : Wertung :=
  if Datum.le verkuerztAb stichtag then
    und (ofBool (gewerbe || pruefung)) (und (ofBool gesundheitlichGeeignet) vertrauenswuerdig)
  else offen

/-- @key 20002351/p26/abs2

§ 26 Abs 2: praktische Stunden der verkürzten Ausbildung; `none` für Ausbildungen, die vor dem 1. 3. 2015 begonnen wurden
(dann gilt eine frühere Fassung, die das Modell nicht führt). -/
def verkuerztStunden (beginn : Datum) : Option Nat :=
  if Datum.le verkuerztStundenAb beginn then some 580 else none

example : verkuerztStunden ⟨2015, 2, 28⟩ = none ∧ verkuerztStunden ⟨2015, 3, 1⟩ = some 580 := by decide
example : verkuerztZulassungW ⟨2015, 8, 31⟩ true false true ja = offen ∧
    verkuerztZulassungW ⟨2015, 9, 1⟩ true false true ja = ja ∧ verkuerztZulassungW ⟨2026, 12, 29⟩ false true true ja = ja ∧
    verkuerztZulassungW ⟨2026, 12, 29⟩ false false true ja = nein ∧
    verkuerztZulassungW ⟨2026, 12, 29⟩ true true false ja = nein ∧
    verkuerztZulassungW ⟨2026, 12, 29⟩ true true true offen = offen := by decide

end AustrianLawLean.MMHmG.Ausbildung
