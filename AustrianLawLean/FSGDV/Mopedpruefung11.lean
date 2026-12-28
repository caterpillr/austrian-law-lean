import AustrianLawLean.FSG.Stichtag

/-!
# Die Mopedprüfung (§ 11 FSG-DV)

Bestehensgrenze, Wiederholung, Reihenfolge der Ausbildung, Aufsicht.

**Befund:** Bestanden ist mit 80 vH der Fragen, nicht der Punkte; wiederholt werden darf frühestens nach zwei Wochen (`fsgdv_moped_pruefung`).

**Befund:** Ab wann die drei Jahre für die Aufzeichnungen der Fahrschule laufen, sagt § 11 nicht; das Modell antwortet dazwischen `offen` (`fsgdv_moped_aufbewahrung`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 11 (`NOR40274492`) FSG-DV, Gesetzesnummer `10012724`. Gerechnet ab dem 1. August 2024 (inhaltsgleiche Fassung `NOR40264490` bis 23. Dezember 2025), davor `offen`.

§ 11 Abs 2 (Satz 5): „Die Kenntnisse gelten als ausreichend, wenn zumindest 80 vH der Fragen richtig beantwortet werden.“

§ 11 Abs 2 (Satz 6): „Eine Wiederholung der Prüfung darf frühestens in zwei Wochen erfolgen.“

§ 11 Abs 2 (Satz 4): „Die Prüfung ist unter Aufsicht der Fahrschule, des ausbildenden Vereines der Kraftfahrzeuglenker oder der Schule von einer der in Abs. 4 zweiter Satz genannten Personen abzuhalten.“ Abs 4 zweiter Satz ist der Satz nach den Ziffern: „Die Aufsicht im Rahmen der Prüfung darf nur von geeignetem Personal der jeweiligen Stelle, die die Prüfung abnimmt, durchgeführt werden.“

§ 11 Abs 6 (Satz 3): „Kann diese Bestätigung für den Kandidaten nicht ausgestellt werden, ist die in § 18 Abs.1 Z 4 FSG genannte Ausbildung erneut zu absolvieren.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH zur Norm „FSG-DV 1997 §11“ (0), LVwG „FSG-DV 1997 §11“ (1 Treffer), OGH „FSG-DV §11“ (0).

* LVwG Kärnten 28. 4. 2016, ECLI:AT:LVWGKA:2016:KLVwG.2435.2436.14.2015: Eine Fahrschule verletzte § 18 Abs 2 FSG in Verbindung mit § 11 FSG-DV: »Sie hat die Prüfungsbogen als Gruppenarbeit bearbeiten lassen und hat ihre Prüfungsaufsicht nur mangelhaft ausgeübt.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* „frühestens in zwei Wochen“ sagt nicht, ob der 14. Tag nach der Prüfung schon zählt. Das Modell lässt ihn zu.
* § 11 Abs 4 Z 5 nennt die ‚Bundesgendarmerie‘, die es nicht mehr gibt.
* § 11 Abs 5 Satz 2 nennt drei Jahre, aber keinen Beginn. Das Modell verlangt sie, solange die Frist in jeder Lesart läuft, verneint sie erst, wenn sie auch vom späteren Tag aus abgelaufen ist, und sagt dazwischen `offen`.

## Annahmen

* Ob eine Manipulation oder unzulässige Unterstützung nachgewiesen ist, ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10012724/p11/abs5/satz1: Aufzeichnungen über die praktische Ausbildung auf Formularen der KDV (Vordruck).
* @nicht-modelliert 10012724/p11/abs1/z1: Katalog Vorschriften und Verkehrszeichen (Lehrinhalt).
* @nicht-modelliert 10012724/p11/abs1/z2: Katalog Verhalten und Gefahren, ebenso.
* @nicht-modelliert 10012724/p11/abs1/z3: Katalog Jugendthemen, ebenso.
* @nicht-modelliert 10012724/p11/abs2/satz2: Prüfung mit genehmigten Unterlagen in IT-Form, technisch.
* @nicht-modelliert 10012724/p11/abs2/satz3: elektronische Signatur der aufsichtführenden Person.
* @nicht-modelliert 10012724/p11/abs3/satz1: Räume, die einen ungestörten Ablauf gewährleisten.
* @nicht-modelliert 10012724/p11/abs3/satz2: sinngemäße Anwendung des § 3 Abs 6 FSG-PV (mündliche Prüfung), siehe `AustrianLawLean.FSGPV`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 FSG-DV (Mopedprüfung, Wiederholung, Ausbildungsfolge, Aufsicht) | `fsgdv_moped_pruefung`, `fsgdv_moped_ausbildung`, `fsgdv_moped_grenzen`, `fsgdv_moped_aufbewahrung`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.Mopedpruefung11

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Stichtag der gelesenen Fassung. -/
def stand : Datum := ⟨2024, 8, 1⟩

/-- § 11 Abs 2 Satz 1 und 5: zumindest 80 vH der Fragen richtig. `none`: ohne Fragen oder mit mehr richtigen Antworten als Fragen (unmögliche Eingabe).

* @key 10012724/p11/abs2/satz1
* @key 10012724/p11/abs2/satz5 -/
def bestanden (tag : Datum) (richtig fragen : Nat) : Option Wertung :=
  if fragen = 0 ∨ fragen < richtig then none else some (FSG.Stichtag.seit stand tag (ofBool (decide (80 * fragen ≤ 100 * richtig))))

/-- § 11 Abs 1 Satz 1: Die Klasse AM darf nur erteilt werden, wenn ausreichende Kenntnisse nachgewiesen sind. `ja`: schon die Kenntnisse stehen entgegen; `nein` heißt nur, dass dieser Satz nicht entgegensteht.

* @key 10012724/p11/abs1/satz1 -/
def klasseAmNichtErteilbar (tag : Datum) (richtig fragen : Nat) : Option Wertung := (bestanden tag richtig fragen).map Wertung.nicht

/-- § 11 Abs 2 Satz 6: Wiederholung frühestens zwei Wochen nach der Prüfung (ab dem 14. Tag danach).

* @key 10012724/p11/abs2/satz6 -/
def wiederholungErlaubt (pruefung tag : Datum) : Wertung :=
  FSG.Stichtag.seit stand pruefung (ofBool (Datum.le (pruefung.plusTage 14) tag))

/-- § 11 Abs 2 Satz 4: Aufsicht durch eine in Abs 4 zweiter Satz genannte Person (`darfAufsicht`) unter der Stelle.

* @key 10012724/p11/abs2/satz4 -/
def pruefungOrdentlich (stelleHaeltAuf : Bool) (aufsicht : Wertung) : Wertung := und (ofBool stelleHaeltAuf) aufsicht

/-- § 11 Abs 2 Satz 7: Bei nachgewiesener Manipulation oder unzulässiger Hilfe durch die Aufsicht ist ihr die Aufsicht für mindestens zwei Jahre zu untersagen; die Dauer `none`, wenn nichts nachgewiesen ist.

* @key 10012724/p11/abs2/satz7 -/
def aufsichtsverbotJahre (nachgewiesen : Bool) : Option Nat := if nachgewiesen then some 2 else none

/-- Personen des § 11 Abs 4 für die theoretische Ausbildung. -/
inductive Lehrperson where
  | sachverstaendige34a | fahrschullehrer | instruktor4a | lehrerMitSeminarUndUnterricht | verkehrssicherheitsErfahrung | strassenaufsicht | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 4: Wer die Theorie unterrichten darf. Bei Z 4 nur mit besonderer Unterweisung, Tätigkeit bei einer zur Prüfung befugten Stelle und drei Jahren Erfahrung; bei Z 5 mit besonderer Erfahrung. Ob die Unterweisung ‚besonders‘ war und die Erfahrung ‚besondere‘ ist, sind Wertungen.

* @key 10012724/p11/abs4/satz1
* @key 10012724/p11/abs4/z1
* @key 10012724/p11/abs4/z2
* @key 10012724/p11/abs4/z2a
* @key 10012724/p11/abs4/z3
* @key 10012724/p11/abs4/z4
* @key 10012724/p11/abs4/z5 -/
def darfTheorie (p : Lehrperson) (jahreErfahrung : Nat) (besondersUnterwiesen : Wertung) (beiBefugterStelle : Bool) (besondereErfahrung : Wertung) : Wertung :=
  match p with
  | .sachverstaendige34a | .fahrschullehrer | .instruktor4a | .lehrerMitSeminarUndUnterricht => .ja
  | .verkehrssicherheitsErfahrung => und (ofBool (decide (3 ≤ jahreErfahrung) && beiBefugterStelle)) besondersUnterwiesen
  | .strassenaufsicht => besondereErfahrung
  | .sonstige => .nein

/-- § 11 Abs 4 Satz 2: Aufsicht nur durch geeignetes Personal der prüfenden Stelle.

* @key 10012724/p11/abs4/s1 -/
def darfAufsicht (geeignet : Wertung) (vonDerPruefendenStelle : Bool) : Wertung := und geeignet (ofBool vonDerPruefendenStelle)

/-- § 11 Abs 5 Satz 2: Sind die Aufzeichnungen am `tag` noch aufzubewahren (drei Jahre lang)? § 11 sagt nicht, ab wann; `ausbildung` und `pruefung` sind die beiden in Betracht kommenden Tage.
`ja`: auch vom früheren Tag aus läuft die Frist noch; `nein`: auch vom späteren aus ist sie abgelaufen; dazwischen `offen`.

* @key 10012724/p11/abs5/satz2 -/
def aufbewahrungNoetig (ausbildung pruefung tag : Datum) : Wertung :=
  let frueh := if Datum.le ausbildung pruefung then ausbildung else pruefung
  let spaet := if Datum.le ausbildung pruefung then pruefung else ausbildung
  if Datum.le tag (frueh.plusJahre 3) then .ja else if Datum.lt (spaet.plusJahre 3) tag then .nein else .offen

/-- § 11 Abs 6 Satz 1 bis 3: Die praktische Schulung im Verkehr (§ 18 Abs 1 Z 5 FSG) erst nach den Schritten Z 2 bis 4 und der schriftlichen Bestätigung der Fahrzeugbeherrschung.

* @key 10012724/p11/abs6/satz1
* @key 10012724/p11/abs6/satz2 -/
def verkehrsschulungErlaubt (schritteZ2bis4 bestaetigungSchriftlich : Bool) : Bool := schritteZ2bis4 && bestaetigungSchriftlich

/-- § 11 Abs 6 Satz 3: Ohne die Bestätigung ist die Ausbildung nach Z 4 zu wiederholen.

* @key 10012724/p11/abs6/satz3 -/
def platzausbildungWiederholen (bestaetigungMoeglich : Bool) : Bool := !bestaetigungMoeglich

/-- § 11 Abs 6 Satz 4: Während Z 4 und 5 ein Fahrzeug der Kategorie, die man erwerben will.

* @key 10012724/p11/abs6/satz4 -/
def fahrzeugPassend (verfuegbar passendeKategorie : Bool) : Bool := verfuegbar && passendeKategorie

/-- Bestehensgrenze, Wiederholung und Aufsichtsverbot an den Grenzen. -/
theorem fsgdv_moped_pruefung :
    bestanden ⟨2026, 1, 1⟩ 16 20 = some .ja ∧ bestanden ⟨2026, 1, 1⟩ 15 20 = some .nein ∧ bestanden ⟨2026, 1, 1⟩ 0 0 = none ∧ bestanden ⟨2026, 1, 1⟩ 30 20 = none ∧
    bestanden ⟨2026, 1, 1⟩ 20 20 = some .ja ∧ bestanden ⟨2024, 7, 31⟩ 20 20 = some .offen ∧
    klasseAmNichtErteilbar ⟨2026, 1, 1⟩ 15 20 = some .ja ∧ klasseAmNichtErteilbar ⟨2026, 1, 1⟩ 16 20 = some .nein ∧ klasseAmNichtErteilbar ⟨2026, 1, 1⟩ 0 0 = none ∧
    wiederholungErlaubt ⟨2026, 3, 1⟩ ⟨2026, 3, 14⟩ = .nein ∧ wiederholungErlaubt ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = .ja ∧
    wiederholungErlaubt ⟨2024, 7, 31⟩ ⟨2026, 3, 1⟩ = .offen ∧
    pruefungOrdentlich true .ja = .ja ∧ pruefungOrdentlich true .nein = .nein ∧ pruefungOrdentlich false .ja = .nein ∧ pruefungOrdentlich true .offen = .offen ∧
    aufsichtsverbotJahre true = some 2 ∧ aufsichtsverbotJahre false = none ∧
    darfAufsicht .ja true = .ja ∧ darfAufsicht .nein true = .nein ∧ darfAufsicht .ja false = .nein ∧ darfAufsicht .offen true = .offen := by
  decide +kernel

/-- Lehrpersonen und Ausbildungsfolge. -/
theorem fsgdv_moped_ausbildung :
    darfTheorie .sachverstaendige34a 0 .nein false .nein = .ja ∧ darfTheorie .fahrschullehrer 0 .nein false .nein = .ja ∧
    darfTheorie .instruktor4a 0 .nein false .nein = .ja ∧ darfTheorie .lehrerMitSeminarUndUnterricht 0 .nein false .nein = .ja ∧
    darfTheorie .verkehrssicherheitsErfahrung 3 .ja true .nein = .ja ∧ darfTheorie .verkehrssicherheitsErfahrung 2 .ja true .nein = .nein ∧
    darfTheorie .verkehrssicherheitsErfahrung 3 .nein true .nein = .nein ∧ darfTheorie .verkehrssicherheitsErfahrung 3 .offen true .nein = .offen ∧
    darfTheorie .verkehrssicherheitsErfahrung 3 .ja false .nein = .nein ∧
    darfTheorie .strassenaufsicht 0 .nein false .ja = .ja ∧ darfTheorie .strassenaufsicht 0 .nein false .nein = .nein ∧ darfTheorie .strassenaufsicht 0 .nein false .offen = .offen ∧
    darfTheorie .sonstige 10 .ja true .ja = .nein ∧
    verkehrsschulungErlaubt true true = true ∧ verkehrsschulungErlaubt false true = false ∧ verkehrsschulungErlaubt true false = false ∧
    platzausbildungWiederholen false = true ∧ platzausbildungWiederholen true = false ∧
    fahrzeugPassend true true = true ∧ fahrzeugPassend false true = false ∧ fahrzeugPassend true false = false := by
  decide +kernel

/-- Die Bestehensgrenze bei anderen Fragenzahlen und der erste Tag des Stichtags. -/
theorem fsgdv_moped_grenzen :
    bestanden ⟨2024, 8, 1⟩ 80 100 = some .ja ∧ bestanden ⟨2024, 8, 1⟩ 79 100 = some .nein ∧ bestanden ⟨2026, 1, 1⟩ 80 101 = some .nein := by
  decide +kernel

/-- Die Aufbewahrung in drei Stufen; die Reihenfolge der beiden Tage ist gleichgültig. -/
theorem fsgdv_moped_aufbewahrung :
    aufbewahrungNoetig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧ aufbewahrungNoetig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2029, 3, 2⟩ = .offen ∧
    aufbewahrungNoetig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2029, 9, 1⟩ = .offen ∧ aufbewahrungNoetig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2029, 9, 2⟩ = .nein ∧
    aufbewahrungNoetig ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧ aufbewahrungNoetig ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 9, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.FSGDV.Mopedpruefung11
