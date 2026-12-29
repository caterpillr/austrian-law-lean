import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berechtigung zur Ausübung eines medizinischen Assistenzberufs (§ 14 Medizinische Assistenzberufe-Gesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Medizinische Assistenzberufe-Gesetz (MABG), Gesetzesnummer `20007997`.
Dokumentnummer von § 14: `NOR40204903` (in Kraft seit 1. 7. 2018); Übergangsrecht § 35 `NOR40142508`, § 37
`NOR40142510`. Die Fassung vom 1. 1. 2013 bis 30. 6. 2018 (`NOR40142487`,
am 2017-06-01 gelesen) kennt keine Handlungsfähigkeit in Z 1a und nennt die gesundheitliche Eignung als eigene Z 1.

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 14 Abs 1 (Eingang):** „Zur Ausübung eines medizinischen Assistenzberufs sind Personen berechtigt, die“, mit den Z 1 bis 4:
  „die zur Berufsausübung erforderliche gesundheitliche Eignung besitzen“, „handlungsfähig in allen Belangen im Hinblick auf die
  Berufsausübung sind“, „die zur Berufsausübung erforderliche Vertrauenswürdigkeit besitzen“, „über die für die
  Berufsausübung erforderlichen Kenntnisse der deutschen Sprache verfügen“ und „einen Qualifikationsnachweis in dem
  entsprechenden medizinischen Assistenzberuf (§§ 15 ff.) erbringen“.
* **§ 14 Abs 2:** „Nicht vertrauenswürdig ist jedenfalls, 1. wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer
  Handlungen zu einer Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist, und 2. wenn nach der
  Eigenart der strafbaren Handlung die Begehung der gleichen oder einer ähnlichen strafbaren Handlung bei der Ausübung des
  Berufs zu befürchten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 14 gilt in der Fassung seit 1. 7. 2018. Die ältere Fassung (2013 bis 2018, `NOR40142487`) hatte keine „handlungsfähig“-Regel
in Z 1a; das Modell wertet deshalb nur die Fassung seit 1. 7. 2018 aus. `berechtigtW` gibt für einen früheren Stichtag
`offen`.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: `ris.py judikatur "MABG §14"` bei Vwgh (Rechtssätze): 0 Treffer. Zum gleich gebauten § 27 Abs 2
Gesundheits- und Krankenpflegegesetz (**Analogie**, andere Norm, mit zusätzlicher Mindeststrafe) hat das LVwG Tirol die
Vertrauenswürdigkeit auch dann geprüft, wenn die Z 1 nicht erfüllt war (LVwG-2024/37/1302-37 vom 4. 9. 2024). Das passt zur
Lesart, dass „jedenfalls“ andere Gründe zulässt; ein Höchstgericht ist das nicht.

## Lesarten

* **Voraussetzungen, nicht Berechtigung:** Das Modell liefert „ja“ nur, wenn alle genannten Voraussetzungen vorliegen.
* **Berechtigt ist nicht überall tätig:** Nach § 18 darf der Beruf nur im Dienstverhältnis zu den dort genannten Stellen
  ausgeübt werden. `berechtigtW` sagt darüber nichts.
* **Z 1 und Z 2 gelten zusammen:** § 14 Abs 2 verbindet sie mit „und“, und Z 2 spricht von „der strafbaren Handlung“ der Z 1.
* **„Jedenfalls“:** Der Fall des Abs 2 ist nicht abschließend. Andere Gründe sind die Wertung `sonstUnvertrauenswuerdig`, die
  der Aufrufer ausdrücklich setzt.
* **Übergangsrecht (§§ 35 bis 37):** Frühere Sanitätshilfsdienste und der medizinisch-technische Fachdienst sind teils ohne den
  Qualifikationsnachweis berechtigt, mit eigenen Bedingungen („sofern und soweit“, Anträge mit Frist). `berechtigtW` sagt für sie
  `offen`.

## Befunde

* **Verurteilung allein schließt nicht aus (`verurteilung_allein_genuegt_nicht`).**
* **Verurteilung mit Befürchtung schließt immer aus (`verurteilung_mit_gefahr_schliesst_aus`).**
* **Ein fehlendes Merkmal entscheidet allein (`fehlend_schlaegt_offen`).**

## Nicht modelliert

* @nicht-modelliert 20007997/p14/abs1/z4: der konkrete Qualifikationsnachweis (§§ 15 bis 17) ist eine Eingabe, keine Prüfung.
* @nicht-modelliert 20007997/p14/abs1/z1: die gesundheitliche Eignung ist eine Eingabe, die das Modell nicht prüft.
* @nicht-modelliert 20007997/p35: Übergangsrecht der §§ 35 bis 37 im Einzelnen (nur als Weg `uebergang` mit `offen`).
* @nicht-modelliert 20007997/p18: Berufsausübung, Anordnungen des Arztes und der Berufspflichten (Pflichten nach der Berechtigung).
* @nicht-modelliert 20007997/p19: Entziehung der Berufsberechtigung (Verfahren, Behörde).
* @nicht-modelliert 20007997/p41: Verwaltungsübertretungen (Geldstrafen bis 5 000 Euro). Die Verjährung nach dem VStG ist
  nicht gelesen; daher kein Strafmodell.
* Operationstechnische Assistenz, Trainingstherapie, weitere Übergangsbestimmungen
  (§§ 38 bis 40a): eigene Berufe und Übergangsfristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 14 Medizinische Assistenzberufe-Gesetz | `verurteilung_allein_genuegt_nicht`, `verurteilung_mit_gefahr_schliesst_aus`, `fehlend_schlaegt_offen`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MABG.Berechtigung

/-- Die Tatsachen und Wertungen des § 14 Abs 1 und 2. Alle Felder sind Pflichtfelder, ohne Voreinstellung. -/
structure Person where
  /-- § 14 Abs 1 Z 1: gesundheitliche Eignung (Eingabe). -/
  gesundheitlichGeeignet : Bool
  /-- § 14 Abs 1 Z 1a: handlungsfähig in allen Belangen. -/
  handlungsfaehig : Bool
  /-- § 14 Abs 1 Z 3: Kenntnisse der deutschen Sprache. -/
  sprachkenntnisse : Bool
  /-- § 14 Abs 1 Z 4: Qualifikationsnachweis in dem Assistenzberuf. -/
  qualifikationsnachweis : Bool
  /-- § 14 Abs 2 Z 1: nicht getilgte Freiheitsstrafe wegen einer Vorsatztat. -/
  verurteiltNichtGetilgt : Bool
  /-- § 14 Abs 2 Z 2: Befürchtung einer ähnlichen Tat bei Ausübung (Prognose). -/
  wiederholungBefuerchtet : Wertung
  /-- Andere Gründe fehlender Vertrauenswürdigkeit („jedenfalls“). -/
  sonstUnvertrauenswuerdig : Wertung

/-- @key 20007997/p14/abs2

§ 14 Abs 2 Z 1 **und** Z 2, daneben andere Gründe. -/
def nichtVertrauenswuerdigW (p : Person) : Wertung :=
  oder (und (ofBool p.verurteiltNichtGetilgt) p.wiederholungBefuerchtet) p.sonstUnvertrauenswuerdig

/-- § 14 Abs 1 Z 2: das Gegenteil. -/
def vertrauenswuerdigW (p : Person) : Wertung := nicht (nichtVertrauenswuerdigW p)

/-- @key 20007997/p14/abs1

§ 14 Abs 1 Z 1 bis 4. -/
def voraussetzungenW (p : Person) : Wertung :=
  und (ofBool p.gesundheitlichGeeignet)
    (und (ofBool p.handlungsfaehig)
      (und (ofBool p.sprachkenntnisse)
        (und (ofBool p.qualifikationsnachweis) (vertrauenswuerdigW p))))

/-- Auf welchem Weg jemand den Beruf ausüben will. -/
inductive Weg where
  /-- § 14. -/
  | qualifikation
  /-- §§ 35 bis 37: frühere Sanitätshilfsdienste und medizinisch-technischer Fachdienst. -/
  | uebergang
  deriving DecidableEq, Repr

/-- Inkrafttreten der gelesenen Fassung des § 14 (`NOR40204903`). -/
def fassungAb : Datum := ⟨2018, 7, 1⟩

/-- Berechtigung zu einem Stichtag: vor dem 1. 7. 2018 `offen`; Übergangsweg `offen`. -/
def berechtigtW (stichtag : Datum) (w : Weg) (p : Person) : Wertung :=
  if Datum.le fassungAb stichtag then
    match w with
    | .qualifikation => voraussetzungenW p
    | .uebergang => offen
  else offen

/-- Vor dem Inkrafttreten der gelesenen Fassung gibt das Modell kein „ja“ und kein „nein“ aus. -/
theorem vor_fassung_offen (d : Datum) (w : Weg) (p : Person) (h : Datum.lt d fassungAb = true) :
    berechtigtW d w p = offen := by
  simp [berechtigtW, Datum.le_eq_false_of_lt fassungAb d h]

/-- Muster: alle Tatsachen erfüllt, keine Verurteilung, keine anderen Gründe. -/
def musterErfuellt : Person :=
  { gesundheitlichGeeignet := true, handlungsfaehig := true, sprachkenntnisse := true,
    qualifikationsnachweis := true, verurteiltNichtGetilgt := false, wiederholungBefuerchtet := nein,
    sonstUnvertrauenswuerdig := nein }

/-- Verurteilt und Wiederholung zu befürchten. -/
def musterVerurteiltMitGefahr : Person :=
  { musterErfuellt with verurteiltNichtGetilgt := true, wiederholungBefuerchtet := ja }

example : voraussetzungenW musterErfuellt = ja := by decide
example : voraussetzungenW { musterVerurteiltMitGefahr with wiederholungBefuerchtet := offen } = offen := by decide
example : berechtigtW ⟨2018, 6, 30⟩ .qualifikation musterErfuellt = offen ∧
    berechtigtW ⟨2018, 7, 1⟩ .qualifikation musterErfuellt = ja ∧
    berechtigtW ⟨2026, 12, 29⟩ .uebergang musterErfuellt = offen := by decide

/-- Eine Verurteilung ohne Befürchtung und ohne andere Gründe macht nicht vertrauensunwürdig. -/
theorem verurteilung_allein_genuegt_nicht (p : Person) (h1 : p.wiederholungBefuerchtet = nein)
    (h2 : p.sonstUnvertrauenswuerdig = nein) : vertrauenswuerdigW p = ja := by
  cases hv : p.verurteiltNichtGetilgt <;>
    simp [vertrauenswuerdigW, nichtVertrauenswuerdigW, nicht, und, oder, ofBool, hv, h1, h2]

example : vertrauenswuerdigW { musterErfuellt with verurteiltNichtGetilgt := true } = ja :=
  verurteilung_allein_genuegt_nicht _ rfl rfl

/-- Verurteilung und Befürchtung zusammen schließen aus, gleich welche anderen Gründe vorliegen. -/
theorem verurteilung_mit_gefahr_schliesst_aus (p : Person) (h1 : p.verurteiltNichtGetilgt = true)
    (h2 : p.wiederholungBefuerchtet = ja) : vertrauenswuerdigW p = nein := by
  cases hs : p.sonstUnvertrauenswuerdig <;>
    simp [vertrauenswuerdigW, nichtVertrauenswuerdigW, nicht, und, oder, ofBool, h1, h2, hs]

example : vertrauenswuerdigW musterVerurteiltMitGefahr = nein := verurteilung_mit_gefahr_schliesst_aus _ rfl rfl

/-- Fehlen die Sprachkenntnisse, ist das Ergebnis „nein“, auch bei offenen Wertungen. -/
theorem fehlend_schlaegt_offen (p : Person) (h : p.sprachkenntnisse = false) : voraussetzungenW p = nein := by
  cases hf : p.handlungsfaehig <;> cases hg : p.gesundheitlichGeeignet <;>
    cases hq : p.qualifikationsnachweis <;> cases hv : vertrauenswuerdigW p <;>
    simp [voraussetzungenW, und, ofBool, h, hf, hg, hq, hv]

example : voraussetzungenW { musterErfuellt with sprachkenntnisse := false, sonstUnvertrauenswuerdig := offen } = nein :=
  fehlend_schlaegt_offen _ rfl

end AustrianLawLean.MABG.Berechtigung
