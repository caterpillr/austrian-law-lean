import AustrianLawLean.FSG.Mindestalter6

/-!
# Mopedführerschein (Klasse AM, § 18 FSG)

Was für den Mopedführerschein nötig ist: Alter, sechs Theorieeinheiten mit Prüfung, praktische Schulung, Verkehrszuverlässigkeit, unter 16 die Einwilligung eines Erziehungsberechtigten, ab 20 ein ärztliches Gutachten.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 18 (`NOR40277408`) FSG, Gesetzesnummer `10012723`. Gerechnet ab dem 1. März 2017 (§ 43 Abs 25); Personen, die davor den Antrag gestellt haben, sind nicht
erfasst (§ 41 Abs 13). Davor `offen`.

§ 18 Abs 1 Z 8 und 9 FSG: „eine Einwilligungserklärung eines Erziehungsberechtigten vorlegt, sofern er das 16. Lebensjahr noch nicht vollendet hat und“ / „ein ärztliches Gutachten gemäß § 8 Abs. 1 beibringt, sofern
der Antrag auf Erteilung einer Lenkberechtigung für die Klasse AM nach der Vollendung des 20. Lebensjahres gestellt wird.“

§ 18 Abs 1 FSG (Schlussteil Satz 6): „Die in Z 4 genannte praktische Schulung kann zugunsten der in Z 5 genannten Schulung verkürzt werden, sofern die Dauer der gesamten praktischen Schulung pro Kandidat nicht weniger
als acht Unterrichtseinheiten beträgt.“

§ 18 Abs 5 FSG: „Vor Vollendung des 20. Lebensjahres darf ein Motorfahrrad und ein vierrädriges Leichtkraftfahrzeug nur in Betrieb genommen und gelenkt werden, wenn der Alkoholgehalt des Blutes nicht mehr als 0,1 g/l
(0,1 Promille) oder der Alkoholgehalt der Atemluft nicht mehr als 0,05 mg/l beträgt.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §18“ und OGH „FSG §18“ (je 0 Treffer).

## Annahmen

* ‚eines Erziehungsberechtigten‘: eine Einwilligung genügt, auch bei gemeinsamer Obsorge.
* Die Alkoholgrenze gilt für Motorfahrrad und vierrädriges Leichtkraftfahrzeug, zusätzlich zu den Grenzen in `StVO/Alkohol`.

## Nicht modelliert

* @nicht-modelliert 10012723/p18/abs1/satz1: Einleitung der Ziffern.
* @nicht-modelliert 10012723/p18/abs1/s1/satz1: Inhalt der Ausbildung (Risikokompetenz nach KDV).
* @nicht-modelliert 10012723/p18/abs1/s1/satz4: § 3 Abs 1 ist nicht anzuwenden.
* @nicht-modelliert 10012723/p18/abs1/s1/satz5: die Einheit hat 50 Minuten; die Einheiten sind hier Zahlen.
* @nicht-modelliert 10012723/p18/abs2/satz1: Prüfung und Eintragung durch Fahrschule oder Verein.
* @nicht-modelliert 10012723/p18/abs2/satz2: Feststellung der Identität.
* @nicht-modelliert 10012723/p18/abs2/satz3: andere Identitätsnachweise nur bei der Behörde.
* @nicht-modelliert 10012723/p18/abs2/satz4: vorläufiger Führerschein; die Erteilung mit seiner Ausstellung rechnet `FSG/Pruefung`.
* @nicht-modelliert 10012723/p18/abs2/satz5: Erteilung mit dem vorläufigen Führerschein.
* @nicht-modelliert 10012723/p18/abs2/satz6: Verfahren bei den Vereinen.
* @nicht-modelliert 10012723/p18/abs2/satz7: Duplikat oder Umtausch des Mopedausweises bei der Behörde.
* @nicht-modelliert 10012723/p18/abs2/satz8: Berechtigungsumfang wie der Mopedausweis.
* @nicht-modelliert 10012723/p18/abs2/satz9: Mopedausweis verliert die Gültigkeit.
* @nicht-modelliert 10012723/p18/abs3/satz4: Ausdehnung auf die andere Kategorie (wie Satz 3).
* @nicht-modelliert 10012723/p18/abs4/satz1: wer die Schulung durchführen darf.
* @nicht-modelliert 10012723/p18/abs4/satz2: Leitung durch Fahrlehrer oder Instruktor.
* @nicht-modelliert 10012723/p18/abs4/satz3: Kenntnisse der Instruktoren.
* @nicht-modelliert 10012723/p18/abs4/satz4: höchstens zwei Kandidaten beim Begleiten.
* @nicht-modelliert 10012723/p18/abs6: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 FSG (Mopedführerschein: Voraussetzungen, Kursbeginn, Einwilligung, Gutachten, Kategorien, 0,1 Promille) | `fsg_moped_voraussetzungen`, `fsg_moped_alter_grenzen`, `fsg_moped_kategorien`, `fsg_moped_alkohol`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Moped18

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StVO.Alkohol (Messung uebersteigt)

/-- Die Ausbildung. -/
structure Ausbildung where
  /-- Theorieeinheiten in Fahrschule, Verein oder Schule. -/
  theorie : Nat
  /-- Theorieprüfung bestanden, nicht im Rahmen des Theoriekurses abgehalten. -/
  pruefungAusserhalbKurs : Bool
  /-- Einheiten am Übungsplatz. -/
  platz : Nat
  /-- Einheiten im öffentlichen Verkehr. -/
  verkehr : Nat
  /-- Fahrzeugbeherrschung gegenüber Instruktor oder Fahrlehrer nachgewiesen. -/
  beherrschung : Bool

/-- § 18 Abs 1 Z 2 bis 6 samt Schlussteil Satz 3 und 6: Genügt die Ausbildung? Sechs Theorieeinheiten, Prüfung, zwei Einheiten im Verkehr und zusammen mindestens acht praktische (die sechs am Übungsplatz dürfen zugunsten der
    Verkehrsfahrt verkürzt werden), Beherrschung.

* @key 10012723/p18/abs1/z2
* @key 10012723/p18/abs1/z3
* @key 10012723/p18/abs1/z4
* @key 10012723/p18/abs1/z5
* @key 10012723/p18/abs1/z6
* @key 10012723/p18/abs1/s1/satz3
* @key 10012723/p18/abs1/s1/satz6 -/
def ausbildungGenuegt (a : Ausbildung) : Bool :=
  decide (6 ≤ a.theorie) && a.pruefungAusserhalbKurs && decide (2 ≤ a.verkehr) && decide (8 ≤ a.platz + a.verkehr) && a.beherrschung

/-- § 18 Abs 1 Schlussteil Satz 7: höchstens acht Einheiten pro Tag.

* @key 10012723/p18/abs1/s1/satz7 -/
def tagZulaessig (einheitenAmTag : Nat) : Bool := decide (einheitenAmTag ≤ 8)

/-- § 18 Abs 1 Schlussteil Satz 2: Darf die Ausbildung am `tag` beginnen? Zwei Monate vor dem 15. Geburtstag (Rechnung wie in `FSG/Mindestalter6`).

* @key 10012723/p18/abs1/s1/satz2 -/
def kursDarfBeginnen (geburt tag : Datum) : Wertung := Mindestalter6.ausbildungAlterErfuellt geburt tag .AM {} false

/-- § 18 Abs 1 Z 8: Braucht es die Einwilligung eines Erziehungsberechtigten? Wenn das 16. Lebensjahr am Erteilungstag nicht vollendet ist.

* @key 10012723/p18/abs1/z8 -/
def einwilligungNoetig (geburt tag : Datum) : Bool := !Datum.vollendetAmAnfang geburt tag 16

/-- § 18 Abs 1 Z 9: Braucht es ein ärztliches Gutachten? Wenn der Antrag nach der Vollendung des 20. Lebensjahres gestellt wird.

* @key 10012723/p18/abs1/z9 -/
def gutachtenNoetig (geburt antrag : Datum) : Bool := Datum.vollendetAmAnfang geburt antrag 20

/-- § 18 Abs 1: Darf die Klasse AM erteilt werden? Alle Ziffern; `verkehrszuverlaessig` ist eine Wertung.

* @key 10012723/p18/abs1/z1
* @key 10012723/p18/abs1/z7 -/
def darfErteilt (geburt antrag tag : Datum) (a : Ausbildung) (verkehrszuverlaessig : Wertung) (einwilligung gutachten : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2017, 3, 1⟩ tag
    (und (ofBool (Datum.vollendetAmAnfang geburt tag 15 && ausbildungGenuegt a && (!einwilligungNoetig geburt tag || einwilligung) && (!gutachtenNoetig geburt antrag || gutachten)))
      verkehrszuverlaessig)

/-- § 18 Abs 3 Satz 5: Für ein einspuriges Fahrzeug ist jedenfalls die Schulung im öffentlichen Verkehr nötig (mit den zwei Einheiten nach Z 5).

* @key 10012723/p18/abs3/satz1
* @key 10012723/p18/abs3/satz5 -/
def einspurigBerechtigt (motorfahrradGewaehlt : Bool) (verkehr : Nat) : Bool := motorfahrradGewaehlt && decide (2 ≤ verkehr)

/-- § 18 Abs 3 Satz 2, 3 und 6: Zahlencode, wenn nur eine der beiden Fahrzeugkategorien erworben wird; bei beiden braucht jede ihre Schulung am Übungsplatz.

* @key 10012723/p18/abs3/satz2
* @key 10012723/p18/abs3/satz3
* @key 10012723/p18/abs3/satz6 -/
def zahlencodeNoetig (motorfahrrad vierraedrig : Bool) : Bool := motorfahrrad != vierraedrig

/-- § 18 Abs 3 Satz 3: Beide Kategorien verlangen die Schulung am Übungsplatz auf Fahrzeugen jeder Kategorie. -/
def platzschulungJeKategorie (motorfahrrad vierraedrig platzMofa platzVierrad : Bool) : Bool :=
  (!motorfahrrad || platzMofa) && (!vierraedrig || platzVierrad)

/-- § 18 Abs 5: Verstößt man vor dem 20. Geburtstag mit Moped oder Mopedauto? Mehr als 0,1 Promille oder 0,05 mg/l.

* @key 10012723/p18/abs5 -/
def verletztAlkoholGrenze (geburt tag : Datum) (m : Messung) : Bool :=
  !Datum.vollendetAmAnfang geburt tag 20 && uebersteigt m .nullKommaEins

/-- Die Beispielausbildung: sechs Einheiten Theorie, Prüfung, sechs am Platz, zwei im Verkehr. -/
def beispiel : Ausbildung := ⟨6, true, 6, 2, true⟩

/-- Jede Ziffer ist nötig; Verkürzung des Platzes nur bei zusammen acht. -/
theorem fsg_moped_voraussetzungen :
    ausbildungGenuegt beispiel = true ∧ ausbildungGenuegt { beispiel with theorie := 5 } = false ∧ ausbildungGenuegt { beispiel with pruefungAusserhalbKurs := false } = false ∧
    ausbildungGenuegt { beispiel with verkehr := 1, platz := 7 } = false ∧ ausbildungGenuegt { beispiel with platz := 5, verkehr := 3 } = true ∧
    ausbildungGenuegt { beispiel with platz := 5, verkehr := 2 } = false ∧ ausbildungGenuegt { beispiel with beherrschung := false } = false ∧
    tagZulaessig 8 = true ∧ tagZulaessig 9 = false ∧
    darfErteilt ⟨2011, 1, 15⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .ja true false = .ja ∧
    darfErteilt ⟨2011, 1, 15⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .ja false false = .nein ∧
    darfErteilt ⟨2011, 1, 15⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .nein true false = .nein ∧
    darfErteilt ⟨2011, 1, 15⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .offen true false = .offen ∧
    darfErteilt ⟨2011, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .ja true false = .nein ∧
    darfErteilt ⟨1990, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .ja false false = .nein ∧
    darfErteilt ⟨1990, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ beispiel .ja false true = .ja ∧
    darfErteilt ⟨2000, 1, 1⟩ ⟨2017, 2, 28⟩ ⟨2017, 2, 28⟩ beispiel .ja true true = .offen := by
  decide +kernel

/-- Kursbeginn zwei Monate vor 15; Einwilligung bis zum 16. Geburtstag; Gutachten ab dem 20. Geburtstag. -/
theorem fsg_moped_alter_grenzen :
    kursDarfBeginnen ⟨2012, 1, 15⟩ ⟨2026, 11, 15⟩ = .ja ∧ kursDarfBeginnen ⟨2012, 1, 15⟩ ⟨2026, 11, 14⟩ = .nein ∧
    einwilligungNoetig ⟨2011, 1, 15⟩ ⟨2027, 1, 14⟩ = true ∧ einwilligungNoetig ⟨2011, 1, 15⟩ ⟨2027, 1, 15⟩ = false ∧
    gutachtenNoetig ⟨2006, 5, 10⟩ ⟨2026, 5, 9⟩ = false ∧ gutachtenNoetig ⟨2006, 5, 10⟩ ⟨2026, 5, 10⟩ = true := by
  decide +kernel

/-- Einspurig nur mit zwei Verkehrseinheiten; Zahlencode bei nur einer Kategorie; beide brauchen beide Platzschulungen. -/
theorem fsg_moped_kategorien :
    einspurigBerechtigt true 2 = true ∧ einspurigBerechtigt true 1 = false ∧ einspurigBerechtigt false 2 = false ∧
    zahlencodeNoetig true false = true ∧ zahlencodeNoetig false true = true ∧ zahlencodeNoetig true true = false ∧
    platzschulungJeKategorie true true true true = true ∧ platzschulungJeKategorie true true true false = false ∧
    platzschulungJeKategorie true true false true = false ∧ platzschulungJeKategorie true false true false = true ∧ platzschulungJeKategorie false true false true = true := by
  decide

/-- Bis zum 20. Geburtstag ist 0,1 Promille die Grenze; genau 0,1 ist erlaubt. -/
theorem fsg_moped_alkohol :
    verletztAlkoholGrenze ⟨2007, 5, 1⟩ ⟨2027, 4, 30⟩ (.blut 11) = true ∧ verletztAlkoholGrenze ⟨2007, 5, 1⟩ ⟨2027, 4, 30⟩ (.blut 10) = false ∧
    verletztAlkoholGrenze ⟨2007, 5, 1⟩ ⟨2027, 4, 30⟩ (.atemluft 6) = true ∧ verletztAlkoholGrenze ⟨2007, 5, 1⟩ ⟨2027, 5, 1⟩ (.blut 11) = false := by
  decide +kernel

/-- Am 1. März 2017 beginnt die Antwort. -/
theorem fsg_moped_stichtag : darfErteilt ⟨2000, 1, 1⟩ ⟨2017, 3, 1⟩ ⟨2017, 3, 1⟩ beispiel .ja false false = .ja := by
  decide +kernel

end AustrianLawLean.FSG.Moped18
