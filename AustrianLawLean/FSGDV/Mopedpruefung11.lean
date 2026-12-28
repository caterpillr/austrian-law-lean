import AustrianLawLean.FSG.Stichtag

/-!
# Die Mopedprüfung (§ 11 FSG-DV)

Bestehensgrenze, Wiederholung, Reihenfolge der Ausbildung, Aufsicht.

**Befund:** Bestanden ist mit 80 vH der Fragen, nicht der Punkte; wiederholt werden darf frühestens nach zwei Wochen (`fsgdv_moped_pruefung`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 11 (`NOR40274492`) FSG-DV, Gesetzesnummer `10012724`. Gerechnet ab dem 1. August 2024 (inhaltsgleiche Fassung `NOR40264490` bis 23. Dezember 2025), davor `offen`.

§ 11 Abs 2 (Satz 5): „Die Kenntnisse gelten als ausreichend, wenn zumindest 80 vH der Fragen richtig beantwortet werden.“

§ 11 Abs 2 (Satz 6): „Eine Wiederholung der Prüfung darf frühestens in zwei Wochen erfolgen.“

§ 11 Abs 6 (Satz 3): „Kann diese Bestätigung für den Kandidaten nicht ausgestellt werden, ist die in § 18 Abs.1 Z 4 FSG genannte Ausbildung erneut zu absolvieren.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH zur Norm „FSG-DV 1997 §11“ (0), LVwG „FSG-DV 1997 §11“ (1 Treffer), OGH „FSG-DV §11“ (0).

* LVwG Kärnten 28. 4. 2016, ECLI:AT:LVWGKA:2016:KLVwG.2435.2436.14.2015: Eine Fahrschule verletzte § 18 Abs 2 FSG in Verbindung mit § 11 FSG-DV: »Sie hat die Prüfungsbogen als Gruppenarbeit bearbeiten lassen und hat ihre Prüfungsaufsicht nur mangelhaft ausgeübt.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* „frühestens in zwei Wochen“ sagt nicht, ob der 14. Tag nach der Prüfung schon zählt. Das Modell lässt ihn zu.
* § 11 Abs 4 Z 5 nennt die ‚Bundesgendarmerie‘, die es nicht mehr gibt.

## Annahmen

* Ob eine Manipulation oder unzulässige Unterstützung nachgewiesen ist, ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10012724/p11/abs1/satz1: Sachgebiete als Rahmen, Kenntnisse sind zu prüfen (§ 11 Abs 2).
* @nicht-modelliert 10012724/p11/abs1/z1: Katalog Vorschriften und Verkehrszeichen (Lehrinhalt).
* @nicht-modelliert 10012724/p11/abs1/z2: Katalog Verhalten und Gefahren, ebenso.
* @nicht-modelliert 10012724/p11/abs1/z3: Katalog Jugendthemen, ebenso.
* @nicht-modelliert 10012724/p11/abs2/satz2: Prüfung mit genehmigten Unterlagen in IT-Form, technisch.
* @nicht-modelliert 10012724/p11/abs2/satz3: elektronische Signatur der aufsichtführenden Person.
* @nicht-modelliert 10012724/p11/abs3/satz1: Räume, die einen ungestörten Ablauf gewährleisten.
* @nicht-modelliert 10012724/p11/abs3/satz2: sinngemäße Anwendung des § 3 Abs 6 FSG-PV (mündliche Prüfung), siehe `AustrianLawLean.FSGPV`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 FSG-DV (Mopedprüfung, Wiederholung, Ausbildungsfolge, Aufsicht) | `fsgdv_moped_pruefung`, `fsgdv_moped_ausbildung`, `fsgdv_moped_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.Mopedpruefung11

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Stichtag der gelesenen Fassung. -/
def stand : Datum := ⟨2024, 8, 1⟩

/-- § 11 Abs 2 Satz 1 und 5: zumindest 80 vH der Fragen richtig. Ohne Fragen `offen`.

* @key 10012724/p11/abs2/satz1
* @key 10012724/p11/abs2/satz5 -/
def bestanden (tag : Datum) (richtig fragen : Nat) : Wertung :=
  FSG.Stichtag.seit stand tag (if fragen = 0 then .offen else ofBool (decide (80 * fragen ≤ 100 * richtig)))

/-- § 11 Abs 2 Satz 6: Wiederholung frühestens zwei Wochen nach der Prüfung (ab dem 14. Tag danach).

* @key 10012724/p11/abs2/satz6 -/
def wiederholungErlaubt (pruefung tag : Datum) : Wertung :=
  FSG.Stichtag.seit stand pruefung (ofBool (Datum.le (pruefung.plusTage 14) tag))

/-- § 11 Abs 2 Satz 4: Aufsicht durch eine in Abs 4 genannte Person unter der Stelle.

* @key 10012724/p11/abs2/satz4 -/
def pruefungOrdentlich (stelleHaeltAuf personNachAbs4 : Bool) : Bool := stelleHaeltAuf && personNachAbs4

/-- § 11 Abs 2 Satz 7: Bei nachgewiesener Manipulation oder unzulässiger Hilfe durch die Aufsicht ist ihr die Aufsicht für mindestens zwei Jahre zu untersagen; die Dauer `none`, wenn nichts nachgewiesen ist.

* @key 10012724/p11/abs2/satz7 -/
def aufsichtsverbotJahre (nachgewiesen : Bool) : Option Nat := if nachgewiesen then some 2 else none

/-- Personen des § 11 Abs 4 für die theoretische Ausbildung. -/
inductive Lehrperson where
  | sachverstaendige34a | fahrschullehrer | instruktor4a | lehrerMitSeminarUndUnterricht | verkehrssicherheitsErfahrung | strassenaufsicht | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 4: Wer die Theorie unterrichten darf. Bei Z 4 nur mit besonderer Unterweisung, Tätigkeit bei einer zur Prüfung befugten Stelle und drei Jahren Erfahrung; bei Z 5 mit besonderer Erfahrung.

* @key 10012724/p11/abs4/satz1
* @key 10012724/p11/abs4/z1
* @key 10012724/p11/abs4/z2
* @key 10012724/p11/abs4/z2a
* @key 10012724/p11/abs4/z3
* @key 10012724/p11/abs4/z4
* @key 10012724/p11/abs4/z5 -/
def darfTheorie (p : Lehrperson) (jahreErfahrung : Nat) (besondersUnterwiesen beiBefugterStelle besondereErfahrung : Bool) : Bool :=
  match p with
  | .sachverstaendige34a | .fahrschullehrer | .instruktor4a | .lehrerMitSeminarUndUnterricht => true
  | .verkehrssicherheitsErfahrung => decide (3 ≤ jahreErfahrung) && besondersUnterwiesen && beiBefugterStelle
  | .strassenaufsicht => besondereErfahrung
  | .sonstige => false

/-- § 11 Abs 4 Schlussteil: Aufsicht nur durch geeignetes Personal der prüfenden Stelle.

* @key 10012724/p11/abs4/s1 -/
def darfAufsicht (geeignet vonDerPruefendenStelle : Bool) : Bool := geeignet && vonDerPruefendenStelle

/-- § 11 Abs 5: Die Aufzeichnungen sind drei Jahre aufzubewahren (ab wann, sagt § 11 nicht; hier ab der Ausbildung).

* @key 10012724/p11/abs5/satz1
* @key 10012724/p11/abs5/satz2 -/
def aufzubewahrenBis (ausbildung : Datum) : Datum := ausbildung.plusJahre 3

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
    bestanden ⟨2026, 1, 1⟩ 16 20 = .ja ∧ bestanden ⟨2026, 1, 1⟩ 15 20 = .nein ∧ bestanden ⟨2026, 1, 1⟩ 0 0 = .offen ∧ bestanden ⟨2024, 7, 31⟩ 20 20 = .offen ∧
    wiederholungErlaubt ⟨2026, 3, 1⟩ ⟨2026, 3, 14⟩ = .nein ∧ wiederholungErlaubt ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = .ja ∧
    wiederholungErlaubt ⟨2024, 7, 31⟩ ⟨2026, 3, 1⟩ = .offen ∧
    pruefungOrdentlich true true = true ∧ pruefungOrdentlich true false = false ∧ pruefungOrdentlich false true = false ∧
    aufsichtsverbotJahre true = some 2 ∧ aufsichtsverbotJahre false = none ∧
    darfAufsicht true true = true ∧ darfAufsicht false true = false ∧ darfAufsicht true false = false := by
  decide +kernel

/-- Lehrpersonen und Ausbildungsfolge. -/
theorem fsgdv_moped_ausbildung :
    darfTheorie .sachverstaendige34a 0 false false false = true ∧ darfTheorie .fahrschullehrer 0 false false false = true ∧
    darfTheorie .instruktor4a 0 false false false = true ∧ darfTheorie .lehrerMitSeminarUndUnterricht 0 false false false = true ∧
    darfTheorie .verkehrssicherheitsErfahrung 3 true true false = true ∧ darfTheorie .verkehrssicherheitsErfahrung 2 true true false = false ∧
    darfTheorie .verkehrssicherheitsErfahrung 3 false true false = false ∧ darfTheorie .verkehrssicherheitsErfahrung 3 true false false = false ∧
    darfTheorie .strassenaufsicht 0 false false true = true ∧ darfTheorie .strassenaufsicht 0 false false false = false ∧
    darfTheorie .sonstige 10 true true true = false ∧
    aufzubewahrenBis ⟨2026, 3, 1⟩ = ⟨2029, 3, 1⟩ ∧
    verkehrsschulungErlaubt true true = true ∧ verkehrsschulungErlaubt false true = false ∧ verkehrsschulungErlaubt true false = false ∧
    platzausbildungWiederholen false = true ∧ platzausbildungWiederholen true = false ∧
    fahrzeugPassend true true = true ∧ fahrzeugPassend false true = false ∧ fahrzeugPassend true false = false := by
  decide +kernel

/-- Die Bestehensgrenze bei anderen Fragenzahlen und der erste Tag des Stichtags. -/
theorem fsgdv_moped_grenzen :
    bestanden ⟨2024, 8, 1⟩ 80 100 = .ja ∧ bestanden ⟨2024, 8, 1⟩ 79 100 = .nein ∧ bestanden ⟨2026, 1, 1⟩ 80 101 = .nein := by
  decide +kernel

end AustrianLawLean.FSGDV.Mopedpruefung11
