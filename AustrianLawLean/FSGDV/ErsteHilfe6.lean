import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Lastwagen20
import AustrianLawLean.FSG.Stichtag

/-!
# Erste-Hilfe-Unterweisung zum Führerschein (§ 6 FSG-DV)

Wer sie braucht, wie lange sie dauert, wer die Bescheinigung ausstellt und was sie ersetzt.

**Befund:** Seit dem 1. Jänner 2026 reichen drei statt vier Stunden Übungen, und das Online-Programm darf drei statt zwei Stunden Theorie ersetzen (`fsgdv_erstehilfe_grenzen`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 6 (`NOR40274491`), § 16 (`NOR40274495`) FSG-DV, Gesetzesnummer `10012724`. Frühere Fassung: § 6 (`NOR40228842`, 1. 1. 2021 bis 31. 12. 2025). Gerechnet ab dem
1. Jänner 2021, davor `offen`.

§ 6 Abs 1 (Satz 1): „Die Unterweisung in lebensrettenden Sofortmaßnahmen hat den Bewerbern um eine Lenkberechtigung für alle Klassen mit Ausnahme der Klasse AM und D(DE) durch theoretische Unterweisung von mindestens einer Stunde und praktischen Übungen von mindestens drei Stunden die Grundzüge der Erstversorgung von Unfallverletzten im Straßenverkehr zu vermitteln; die Gesamtdauer der Unterweisung in lebensrettenden Sofortmaßnahmen darf jedoch sechs Stunden nicht unterschreiten.“

§ 6 Abs 4: „Bei mangelnder Mitarbeit des Bewerbers um eine Lenkberechtigung bei der Unterweisung in lebensrettenden Sofortmaßnahmen ist keine Bescheinigung auszustellen.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH zur Norm „FSG-DV 1997 §6“ (1 Treffer, nicht zum Inhalt des § 6), LVwG „FSG-DV 1997 §6“ und OGH „FSG-DV §6“ (je 0 Treffer). Mit den Suchworten „Erste-Hilfe-Kurs FSG-DV“ im Entscheidungstext: VwGH 0.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 6 Abs 6 nennt ‚Pflegehilfe‘, eine überholte Berufsbezeichnung.

## Befunde

* Die Ersatznachweise des Abs 6 tragen weder eine Altersgrenze noch eine Gültigkeitsdauer.

## Annahmen

* „Stunde“ ist als 60 Minuten gerechnet; § 6 sagt nicht Unterrichtseinheit.
* Ärzte sind die Regel; wann keine zur Verfügung stehen (Abs 5 Satz 3), ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10012724/p6/abs1/satz2: Einleitung der Sachgebiete.
* @nicht-modelliert 10012724/p6/abs1/z1: Sachgebiet Selbstschutz (Lehrinhalt, keine Rechenregel).
* @nicht-modelliert 10012724/p6/abs1/z2: Sachgebiet Rettung aus akuter Gefahr, ebenso.
* @nicht-modelliert 10012724/p6/abs1/z3: Sachgebiet Notruf, ebenso.
* @nicht-modelliert 10012724/p6/abs1/z4: Sachgebiet Wiederbelebung, ebenso.
* @nicht-modelliert 10012724/p6/abs1/z5: Sachgebiet Blutstillung, ebenso.
* @nicht-modelliert 10012724/p6/abs1/z6: Sachgebiet Betreuung, ebenso.
* @nicht-modelliert 10012724/p6/abs5/satz2: Einvernehmen über Ärzte mit Ärztekammer und Kraftfahrvereinigung, Verfahren der Organisationen.
* @nicht-modelliert 10012724/p6/abs5/satz4: Ausbildung der nichtärztlichen Personen nach Richtlinien der Organisationen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 FSG-DV (Erste-Hilfe-Unterweisung, Online-Theorie, Bescheinigung, Ersatz) | `fsgdv_erstehilfe_grenzen`, `fsgdv_erstehilfe_bescheinigung`, `fsgdv_erstehilfe_stichtage`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.ErsteHilfe6

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 6 Abs 1: Braucht die Klasse die Unterweisung? Nicht für AM, D und DE (für D verlangt § 3 Abs 1 Z 5 FSG eine Ausbildung in Erster Hilfe, `FSG.Lastwagen20.ersteHilfeNoetig`).

* @key 10012724/p6/abs1/satz1 -/
def unterweisungNoetig (k : Klasse) : Bool := k != .AM && k != .D && k != .DE

/-- § 6 Abs 1: Reicht der Umfang? Minuten für Theorie, Übungen und insgesamt. Ab 1. Jänner 2026 Theorie mindestens 1 Stunde, Übungen mindestens 3, zusammen mindestens 6; 2021 bis 2025 Übungen mindestens 4; davor `offen`. -/
def umfangGenuegt (tag : Datum) (theorieMin uebungMin gesamtMin : Nat) : Wertung :=
  FSG.Stichtag.seit ⟨2021, 1, 1⟩ tag
    (ofBool (decide (60 ≤ theorieMin) && decide ((if Datum.lt tag ⟨2026, 1, 1⟩ then 240 else 180) ≤ uebungMin) && decide (360 ≤ gesamtMin) &&
      decide (theorieMin + uebungMin ≤ gesamtMin)))

/-- § 6 Abs 1a: Darf ein E-learning-Programm Theorie ersetzen? Höchstens 3 Stunden (2021 bis 2025: 2), nur wenn es alle wesentlichen Inhalte der theoretischen Unterweisung behandelt, und nur mit Identifikation, Dokumentation und bestandenem Abschlusstest.

* @key 10012724/p6/abs1a/satz1
* @key 10012724/p6/abs1a/satz2
* @key 10012724/p6/abs1a/z1
* @key 10012724/p6/abs1a/z2
* @key 10012724/p6/abs1a/z3 -/
def elearningZulaessig (tag : Datum) (ersetzteMin : Nat) (alleWesentlichenInhalte : Wertung) (identifikation dokumentation abschlusstest : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2021, 1, 1⟩ tag
    (und alleWesentlichenInhalte
      (ofBool (decide (ersetzteMin ≤ (if Datum.lt tag ⟨2026, 1, 1⟩ then 120 else 180)) && identifikation && dokumentation && abschlusstest)))

/-- Wer die Unterweisung durchgeführt hat (§ 6 Abs 2). -/
inductive Institution where
  | rotesKreuz | arbeiterSamariterBund | malteser | aerztekammer | gebietskoerperschaftRettung | johanniter | sanitaeterModul
  deriving DecidableEq, Repr

/-- Die in Z 1, 2, 3 und 6 genannten Institutionen: bei ihnen wird die Befugnis vermutet. -/
def befugnisVermutet : Institution → Bool
  | .rotesKreuz | .arbeiterSamariterBund | .malteser | .johanniter => true
  | _ => false

/-- § 6 Abs 2: Ist die Bescheinigung anzuerkennen? EWR-Niederlassung und Befugnis am Ort; bei Z 4, 5 und 8 nur mit Nachweis der Befugnis, sonst `nein` (zwingend zu versagen). Außerhalb des EWR sagt § 6 nichts.

* @key 10012724/p6/abs2/satz1
* @key 10012724/p6/abs2/z1
* @key 10012724/p6/abs2/z2
* @key 10012724/p6/abs2/z3
* @key 10012724/p6/abs2/z4
* @key 10012724/p6/abs2/z5
* @key 10012724/p6/abs2/z6
* @key 10012724/p6/abs2/z8
* @key 10012724/p6/abs2/s1/satz1
* @key 10012724/p6/abs2/s1/satz2 -/
def bescheinigungAnzuerkennen (i : Institution) (imEWR befugtAmOrt befugnisNachgewiesen : Bool) : Wertung :=
  if !imEWR then .offen
  else if !befugtAmOrt then .nein
  else ofBool (befugnisVermutet i || befugnisNachgewiesen)

/-- § 6 Abs 2 Schlussteil Satz 3: Der Befugnisnachweis enthält Name, Kontaktdaten und Rechtsgrundlage.

* @key 10012724/p6/abs2/s1/satz3 -/
def befugnisnachweisVollstaendig (name kontakt rechtsgrundlage : Bool) : Bool := name && kontakt && rechtsgrundlage

/-- § 6 Abs 1, 3 und 4: Steht der Bescheinigung etwas entgegen? `ja`: weder der Umfang (`umfangGenuegt`) noch die Angaben noch mangelnde Mitarbeit stehen entgegen. Ob die Stelle eine ausstellen muss, sagt § 6 nicht.

* @key 10012724/p6/abs3/satz1
* @key 10012724/p6/abs3/z1
* @key 10012724/p6/abs3/z2
* @key 10012724/p6/abs3/z3
* @key 10012724/p6/abs3/z4
* @key 10012724/p6/abs4 -/
def bescheinigungAuszustellen (umfang mitarbeitAusreichend : Wertung) (teilnehmerDaten ausbildnerUnterschrift organisationBestaetigt ausstellungsdatum : Bool) : Wertung :=
  und umfang (und mitarbeitAusreichend (ofBool (teilnehmerDaten && ausbildnerUnterschrift && organisationBestaetigt && ausstellungsdatum)))

/-- § 6 Abs 5 Satz 1 und 3: Ärzte, sonst (wenn keine verfügbar sind) besonders ausgebildete Angehörige der Organisationen. Beim E-learning entfällt die Frage.
`besondersAusgebildet` ist eine Wertung.

* @key 10012724/p6/abs5/satz1
* @key 10012724/p6/abs5/satz3 -/
def darfUnterweisen (arzt aerzteVerfuegbar angehoerigerDerOrganisation : Bool) (besondersAusgebildet : Wertung) : Wertung :=
  oder (ofBool arzt) (und (ofBool (!aerzteVerfuegbar && angehoerigerDerOrganisation)) besondersAusgebildet)

/-- Die Nachweise, die nach § 6 Abs 6 die Bescheinigung ersetzen. -/
inductive Ersatz where
  | doktoratHeilkunde | ersteHilfeAusbildungOrganisation | sozialversicherungsKurs | berufsausbildungOderKurs120 | bundesheerSanitaetsgrundausbildung
  | zivilschutzSelbstschutz | medizinVorlesung | feuerwehrLehrgang | pharmazieVorlesung | leibeserziehungLehrgang | bundesheerErsteHilfeKurs
  | johanniterKurs | zivildienstGrundlehrgang | wasserrettung
  deriving DecidableEq, Repr

/-- § 6 Abs 6: Jeder dieser Nachweise ersetzt die Bescheinigung; Fristen oder Altersgrenzen nennt der Absatz nicht. Ohne Nachweis aus der Liste sagt Abs 6 nichts (`offen`).

* @key 10012724/p6/abs6/satz1
* @key 10012724/p6/abs6/z1
* @key 10012724/p6/abs6/z2
* @key 10012724/p6/abs6/z3
* @key 10012724/p6/abs6/z4
* @key 10012724/p6/abs6/z6
* @key 10012724/p6/abs6/z7
* @key 10012724/p6/abs6/z8
* @key 10012724/p6/abs6/z9
* @key 10012724/p6/abs6/z10
* @key 10012724/p6/abs6/z11
* @key 10012724/p6/abs6/z12
* @key 10012724/p6/abs6/z13
* @key 10012724/p6/abs6/z14
* @key 10012724/p6/abs6/z15 -/
def ersetztBescheinigung (nachweis : Option Ersatz) : Wertung :=
  match nachweis with
  | some _ => .ja
  | none => .offen

/-- § 16 Abs 15 Satz 2: Bescheinigungen der früheren Z 7 aus der Zeit vor dem 1. September 2019 sind weiter anzuerkennen; spätere nach diesem Satz nicht (`offen`).

* @key 10012724/p16/abs15/satz2 -/
def alteZ7Anzuerkennen (ausgestellt : Datum) : Wertung := if Datum.lt ausgestellt ⟨2019, 9, 1⟩ then .ja else .offen

/-- Umfang und Online-Theorie an den Grenzen. -/
theorem fsgdv_erstehilfe_grenzen :
    unterweisungNoetig .B = true ∧ unterweisungNoetig .A1 = true ∧ unterweisungNoetig .C = true ∧ unterweisungNoetig .AM = false ∧
    unterweisungNoetig .D = false ∧ unterweisungNoetig .DE = false ∧
    umfangGenuegt ⟨2026, 1, 1⟩ 60 180 360 = .ja ∧ umfangGenuegt ⟨2025, 12, 31⟩ 60 180 360 = .nein ∧ umfangGenuegt ⟨2025, 12, 31⟩ 60 240 360 = .ja ∧
    umfangGenuegt ⟨2026, 1, 1⟩ 59 301 360 = .nein ∧ umfangGenuegt ⟨2026, 1, 1⟩ 181 179 360 = .nein ∧ umfangGenuegt ⟨2026, 1, 1⟩ 60 180 359 = .nein ∧
    umfangGenuegt ⟨2026, 1, 1⟩ 200 200 360 = .nein ∧ umfangGenuegt ⟨2020, 12, 31⟩ 60 240 360 = .offen ∧
    elearningZulaessig ⟨2026, 1, 1⟩ 180 .ja true true true = .ja ∧ elearningZulaessig ⟨2026, 1, 1⟩ 181 .ja true true true = .nein ∧
    elearningZulaessig ⟨2025, 12, 31⟩ 121 .ja true true true = .nein ∧ elearningZulaessig ⟨2025, 12, 31⟩ 120 .ja true true true = .ja ∧
    elearningZulaessig ⟨2026, 1, 1⟩ 60 .ja false true true = .nein ∧ elearningZulaessig ⟨2026, 1, 1⟩ 60 .ja true false true = .nein ∧
    elearningZulaessig ⟨2026, 1, 1⟩ 60 .ja true true false = .nein ∧ elearningZulaessig ⟨2026, 1, 1⟩ 60 .nein true true true = .nein ∧
    elearningZulaessig ⟨2026, 1, 1⟩ 60 .offen true true true = .offen := by
  decide

/-- Bescheinigung, Anerkennung, Unterweisende und Ersatz. -/
theorem fsgdv_erstehilfe_bescheinigung :
    bescheinigungAnzuerkennen .rotesKreuz true true false = .ja ∧ bescheinigungAnzuerkennen .malteser true true false = .ja ∧
    bescheinigungAnzuerkennen .arbeiterSamariterBund true true false = .ja ∧ bescheinigungAnzuerkennen .johanniter true true false = .ja ∧
    bescheinigungAnzuerkennen .aerztekammer true true false = .nein ∧ bescheinigungAnzuerkennen .gebietskoerperschaftRettung true true false = .nein ∧
    bescheinigungAnzuerkennen .sanitaeterModul true true true = .ja ∧ bescheinigungAnzuerkennen .rotesKreuz false true true = .offen ∧
    bescheinigungAnzuerkennen .rotesKreuz true false true = .nein ∧
    befugnisnachweisVollstaendig true true true = true ∧ befugnisnachweisVollstaendig true false true = false ∧
    bescheinigungAuszustellen .ja .ja true true true true = .ja ∧ bescheinigungAuszustellen .ja .nein true true true true = .nein ∧
    bescheinigungAuszustellen .nein .ja true true true true = .nein ∧ bescheinigungAuszustellen .offen .ja true true true true = .offen ∧
    bescheinigungAuszustellen .ja .offen true true true true = .offen ∧ bescheinigungAuszustellen .ja .ja true true true false = .nein ∧
    darfUnterweisen true true false .nein = .ja ∧ darfUnterweisen false true true .ja = .nein ∧ darfUnterweisen false false true .ja = .ja ∧
    darfUnterweisen false false true .nein = .nein ∧ darfUnterweisen false false false .ja = .nein ∧ darfUnterweisen false false true .offen = .offen ∧
    ersetztBescheinigung (some .zivildienstGrundlehrgang) = .ja ∧ ersetztBescheinigung none = .offen ∧
    alteZ7Anzuerkennen ⟨2019, 8, 31⟩ = .ja ∧ alteZ7Anzuerkennen ⟨2019, 9, 1⟩ = .offen := by
  decide

/-- Die Stichtage und die Übungsminuten an ihren Grenzen. -/
theorem fsgdv_erstehilfe_stichtage :
    umfangGenuegt ⟨2021, 1, 1⟩ 60 240 360 = .ja ∧ umfangGenuegt ⟨2025, 1, 1⟩ 60 239 360 = .nein ∧ umfangGenuegt ⟨2026, 1, 1⟩ 180 180 360 = .ja ∧
    elearningZulaessig ⟨2021, 1, 1⟩ 120 .ja true true true = .ja ∧ elearningZulaessig ⟨2020, 12, 31⟩ 120 .ja true true true = .offen := by
  decide

end AustrianLawLean.FSGDV.ErsteHilfe6
