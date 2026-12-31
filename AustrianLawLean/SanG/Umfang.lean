import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Umfang der Ausbildungen und Abschlussprüfung (§§ 30, 32, 34, 35, 39, 40, 42, 43, 44, 47)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer `20001744`, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 30 (`NOR40027471`), § 32 (`NOR40027473`), § 34 (`NOR40027475`), § 35 (`NOR40027476`),
§ 39 (`NOR40027480`), § 40 (`NOR40027481`), § 42 (`NOR40027483`), § 43 (`NOR40221521`), § 44 (`NOR40027485`),
§ 47 (`NOR40027488`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 30 Abs 2**: „Die Kommission ist beschlussfähig, wenn 1. alle Kommissionsmitglieder vom Vorsitzenden ordnungsgemäß geladen wurden und
  2. neben diesem oder dessen Stellvertreter mindestens ein weiteres Mitglied oder dessen Stellvertreter anwesend ist.“
* **§ 30 Abs 3**: „Die Kommission entscheidet mit einfacher Stimmenmehrheit. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden.“
* **§ 32**: „Die Ausbildung zum Rettungssanitäter erfolgt in Modul 1 und umfasst eine theoretische Ausbildung im Umfang von 100 Stunden und
  eine praktische Ausbildung im Umfang von 160 Stunden im Rettungs- und Krankentransportsystem.“
* **§ 34 Abs 1**: „Personen, die 1. ein Studium der Medizin, 2. eine Ausbildung im gehobenen Dienst für Gesundheits- und Krankenpflege oder
  3. eine Ausbildung in der Pflegehilfe erfolgreich abgeschlossen haben, sind berechtigt, eine verkürzte Ausbildung zum Rettungssanitäter zu
  absolvieren.“
* **§ 35 Abs 2**: „Die Ausbildung im Modul 2 umfasst insgesamt 480 Stunden, und zwar 1. eine theoretische Ausbildung im Umfang von 160
  Stunden, 2. ein Praktikum in einer fachlich geeigneten Krankenanstalt im Umfang von 40 Stunden sowie 3. eine praktische Ausbildung in
  Notarztsystemen im Umfang von 280 Stunden, wovon 120 Stunden in einer fachlich geeigneten Krankenanstalt absolviert werden können.“
* **§ 39**: „Die Ausbildung zur allgemeinen Notfallkompetenz Arzneimittellehre umfasst eine vertiefende theoretische Ausbildung im Umfang von
  40 Stunden“.
* **§ 40 Abs 1**: „Die Ausbildung zur allgemeinen Notfallkompetenz Venenzugang und Infusion umfasst insgesamt 50 Stunden, und zwar 1. eine
  theoretische Ausbildung im Umfang von 10 Stunden sowie 2. ein Praktikum in einer fachlich geeigneten Krankenanstalt im Umfang von 40
  Stunden.“
* **§ 42 Abs 1**: „Die Ausbildung zur besonderen Notfallkompetenz Beatmung und Intubation umfasst insgesamt 110 Stunden, und zwar 1. eine
  theoretische Ausbildung im Umfang von 30 Stunden sowie 2. ein Intensivpraktikum in einer fachlich geeigneten Krankenanstalt im Umfang von
  80 Stunden.“
* **§ 43 Abs 2**: „Das Berufsmodul umfasst eine theoretische Ausbildung von 40 Stunden in folgenden durch Einzelprüfungen abzuschließenden
  Fächern“.
* **§ 44 Abs 1 und 2**: „Angehörige von Gesundheitsberufen, deren Ausbildung die Inhalte gemäß § 43 Abs. 2 umfassen, sind von der
  Absolvierung des Berufsmoduls befreit.“ und „Angehörige von Gesundheitsberufen, deren Ausbildung mindestens die Hälfte der Inhalte gemäß
  § 43 Abs. 2 umfassen, sind berechtigt, eine verkürzte Ausbildung im Berufsmodul zu absolvieren.“
* **§ 47 Abs 2**: „In der Ausbildung tätige Sanitäter („Lehrsanitäter“) müssen weiters mindestens folgende Voraussetzungen erfüllen: 1.
  abgeschlossene Ausbildung zum Sanitäter in der zu unterrichtenden Stufe, 2. eine mindestens zweijährige Praxis im jeweiligen
  Tätigkeitsbereich und 3. die Absolvierung von 40 Stunden einschlägiger Fortbildung innerhalb von fünf Jahren.“

## Geltungsbeginn

Modelliert ist die Fassung vom 30. Dezember 2026; die Stundenzahlen der §§ 32 bis 44 und die Kommission haben seit dem 1. Juli 2002 die
genannten Dokumentnummern (§ 43 seit 22. März 2020 `NOR40221521`, Abs 2 davor `NOR40027484`, nicht verglichen; das Modell gilt für § 43 erst ab dem
22. März 2020). Die Funktionen ohne Tag (Ja-Nein-Prüfungen zu Verkürzung, Berufsmodul, Lehrsanitäter, Kommission) gelten für die heutige
Fassung.

## Lesarten

* **§ 35 Abs 2 Z 3:** „wovon 120 Stunden in einer fachlich geeigneten Krankenanstalt absolviert werden können“ wird als Höchstzahl gelesen:
  Krankenanstaltsstunden zählen bis 120 auf die 280 (Lesart).
* **§ 44:** Ob die Ausbildung die Inhalte „umfasst“, ist eine Wertung je Stufe (ganz oder mindestens zur Hälfte); welche Gesundheitsberufe das
  sind, bestimmt eine Verordnung (§ 44 Abs 3).
* **§ 47 Abs 2 Z 3:** Die 40 Stunden „innerhalb von fünf Jahren“ sind eine Eingabe der Stunden im Zeitraum; wie der Zeitraum liegt, sagt der
  Text nicht.

## Rechtsprechung

Abgefragt am 30. 12. 2026 unter ‚SanG‘ (VwGH 3 Rechtssätze, LVwG 12 Treffer, davon 10 gezeigt, Justiz 0):
keine Entscheidung zu den Stundenzahlen und zur Prüfungskommission.

## Befunde

* **Die Summen des Gesetzes stimmen** (`stundensummen`, ausgewiesen: reine Zahlenrechnung): Modul 2 160 + 40 + 280 = 480, Venenzugang 10 + 40 = 50, Intubation 30 + 80 = 110.
* **Zwei von drei Mitgliedern genügen nur, wenn alle geladen wurden und der Vorsitz (oder sein Stellvertreter) dabei ist**
  (`ohne_vorsitz_nicht_beschlussfaehig`, `ungeladen_nicht_beschlussfaehig`).

## Nicht modelliert

* **§ 30 Abs 1 und 4 (Zusammensetzung, Beobachter), § 31 (Zeugnisse), § 33, § 37, § 34 Abs 2 und 3 (Fächer und Verordnung), § 45, § 46.**
* **§ 47 Abs 1** (fachliche und pädagogische Eignung) ist nicht modelliert; `lehrsanitaeterMindestens` prüft nur notwendige Bedingungen.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p30/abs1: Zusammensetzung der Kommission: nur die Zahl der Mitglieder geht in `beschlussfaehig` und `abstimmen` ein.
* @nicht-modelliert p30/abs4: Berechtigung, der Prüfung beizuwohnen: ohne Rechtsfolge für das Ergebnis.
* @nicht-modelliert p34/abs2: Inhalt der verkürzten Ausbildung: Katalog.
* @nicht-modelliert p34/abs3: Verordnungsermächtigung.
* @nicht-modelliert p44/abs3: Verordnungsermächtigung.
* @nicht-modelliert p35/abs1: Aufbau auf der Ausbildung zum Rettungssanitäter; die Zulassung steht in `SanG.Zulassung`.
* @nicht-modelliert p39/z1: Lehrstoff: Katalog.
* @nicht-modelliert p39/z2: Lehrstoff: Katalog.
* @nicht-modelliert p39/z3: Lehrstoff: Katalog.
* @nicht-modelliert p43/abs2/z1: Lehrstoff: Katalog.
* @nicht-modelliert p43/abs2/z2: Lehrstoff: Katalog.
* @nicht-modelliert p43/abs2/z3: Lehrstoff: Katalog.
* @nicht-modelliert p40/abs2: Vertiefende Ausbildung im Praktikum: Lehrstoff, Katalog.
* @nicht-modelliert p40/abs3: Bestätigung über das Praktikum: Nachweis ohne eigene Bedingung.
* @nicht-modelliert p42/abs2: Bestätigung über das Praktikum: Nachweis ohne eigene Bedingung.
* @nicht-modelliert p43/abs1: Berufsmodul als Voraussetzung der berufsmäßigen Ausübung: diese ist nicht aufgenommen.
* @nicht-modelliert p43/abs3: Entfall des Berufsmoduls bei einer Pandemie: in diesem Paket nicht aufgenommen.
* @nicht-modelliert p47/abs1: Fachliche und pädagogische Eignung der Lehrenden: Wertung ohne Maßstab.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30, 32, 34, 35, 39, 40, 42 bis 44, 47 SanG (Stunden, Prüfung) | `ohne_vorsitz_nicht_beschlussfaehig`

namespace AustrianLawLean.SanG.Umfang

open AustrianLawLean.Grundlagen

/-- Absolvierte Stunden einer Person. Alle Angaben in ganzen Stunden. -/
structure Stunden where
  theorie : Nat
  krankenanstalt : Nat
  praxis : Nat

/-- § 32: Rettungssanitäter (`praxis` im Rettungs- und Krankentransportsystem).

@key p32 -/
def rettungssanitaeterStunden (s : Stunden) : Bool := decide (100 ≤ s.theorie) && decide (160 ≤ s.praxis)

/-- § 35 Abs 2: Modul 2. `krankenanstalt` ist das Praktikum (Z 2), `praxis` die Zeit in Notarztsystemen,
`notarztInKrankenanstalt` die auf Z 3 anrechenbare Krankenanstaltszeit (Lesart: höchstens 120).

@key p35/abs2 -/
def modul2Stunden (s : Stunden) (notarztInKrankenanstalt : Nat) : Bool :=
  decide (160 ≤ s.theorie) && decide (40 ≤ s.krankenanstalt) &&
    decide (280 ≤ s.praxis + min notarztInKrankenanstalt 120)

/-- § 39: Arzneimittellehre.

@key p39/t1 -/
def arzneimittellehreStunden (s : Stunden) : Bool := decide (40 ≤ s.theorie)

/-- § 40 Abs 1: Venenzugang und Infusion.

@key p40/abs1 -/
def venenzugangStunden (s : Stunden) : Bool := decide (10 ≤ s.theorie) && decide (40 ≤ s.krankenanstalt)

/-- § 42 Abs 1: Beatmung und Intubation.

@key p42/abs1 -/
def intubationStunden (s : Stunden) : Bool := decide (30 ≤ s.theorie) && decide (80 ≤ s.krankenanstalt)

/-- § 43 Abs 2: Berufsmodul (Theorie); erst ab 22. März 2020 (Fassung `NOR40221521`).

@key p43/abs2/satz1 -/
def berufsmodulStunden (stichtag : Datum) (theorie : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 3, 22⟩ then none else some (decide (40 ≤ theorie))

/-- § 34 Abs 1: die Vorbildungen, die zur verkürzten Ausbildung zum Rettungssanitäter berechtigen. -/
inductive Vorbildung where
  | medizinstudium
  | gesundheitsKrankenpflege
  | pflegehilfe
  | andere
  deriving DecidableEq, Repr

/-- § 34 Abs 1: berechtigt zur verkürzten Ausbildung.

@key p34/abs1 -/
def verkuerztBerechtigt : Vorbildung → Bool
  | .andere => false
  | _ => true

/-- Folge des § 44 für das Berufsmodul. -/
inductive Berufsmodul where
  | befreit
  | verkuerzt
  | ganz
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1 und 2: `alle` = die Ausbildung umfasst die Inhalte des § 43 Abs 2, `haelfte` = mindestens die Hälfte.
Wer keinem Gesundheitsberuf angehört, hat für die berufsmäßige Ausübung (§ 43 Abs 1) das ganze Berufsmodul zu machen.

@key p44/abs1
@key p44/abs2 -/
def berufsmodul (gesundheitsberuf : Bool) (alle haelfte : Wertung.Wertung) : Berufsmodul :=
  if !gesundheitsberuf then .ganz
  else if alle = .ja then .befreit
  else if alle = .nein && haelfte = .ja then .verkuerzt
  else if haelfte = .nein then .ganz
  else .offen

/-- § 47 Abs 2: die Mindestvoraussetzungen für Lehrsanitäter; `true` heißt nicht, dass die Person geeignet ist
(§ 47 Abs 1). `praxisMonate` = Praxis im Tätigkeitsbereich in Monaten.

@key p47/abs2 -/
def lehrsanitaeterMindestens (ausbildungInDerStufe : Bool) (praxisMonate fortbildungStunden : Nat) : Bool :=
  ausbildungInDerStufe && decide (24 ≤ praxisMonate) && decide (40 ≤ fortbildungStunden)

/-! ## Prüfungskommission (§ 30) -/

/-- Anwesenheit und Ladung der drei Mitglieder; „oder Stellvertreter“ ist in `vorsitzAnwesend` enthalten. -/
structure Kommission where
  alleGeladen : Bool
  vorsitzAnwesend : Bool
  /-- Zahl der anwesenden weiteren Mitglieder oder Stellvertreter (0 bis 2). -/
  weitere : Nat

/-- § 30 Abs 2. Mehr als zwei weitere Mitglieder gibt es nicht: `none`.

@key p30/abs2 -/
def beschlussfaehig (k : Kommission) : Option Bool :=
  if 2 < k.weitere then none
  else some (k.alleGeladen && k.vorsitzAnwesend && decide (1 ≤ k.weitere))

/-- Ergebnis einer Abstimmung. -/
inductive Beschluss where
  | angenommen
  | abgelehnt
  deriving DecidableEq, Repr

/-- § 30 Abs 3: einfache Mehrheit, bei Gleichstand die Stimme des Vorsitzes. `vorsitzJa` ist seine Stimme.
Die Zahlen enthalten die Stimme des Vorsitzes; `none`, wenn dessen Stimme nicht gezählt sein kann oder mehr als
drei Stimmen gezählt werden (§ 30 Abs 1: drei Mitglieder).

@key p30/abs3 -/
def abstimmen (ja nein : Nat) (vorsitzJa : Bool) : Option Beschluss :=
  if (vorsitzJa && ja = 0) || (!vorsitzJa && nein = 0) || 3 < ja + nein then none
  else some <|
    if nein < ja then .angenommen
    else if ja < nein then .abgelehnt
    else if vorsitzJa then .angenommen else .abgelehnt

/-! ## Beispiele an beiden Seiten der Grenzen -/

example : rettungssanitaeterStunden ⟨100, 0, 160⟩ = true := by decide
example : rettungssanitaeterStunden ⟨99, 0, 160⟩ = false := by decide
example : rettungssanitaeterStunden ⟨100, 0, 159⟩ = false := by decide

example : modul2Stunden ⟨160, 40, 160⟩ 120 = true := by decide
/-- Mehr als 120 Krankenanstaltsstunden zählen nicht weiter: 159 + 120 = 279. -/
example : modul2Stunden ⟨160, 40, 159⟩ 500 = false := by decide
example : modul2Stunden ⟨159, 40, 280⟩ 0 = false := by decide
example : modul2Stunden ⟨160, 39, 280⟩ 0 = false := by decide
example : modul2Stunden ⟨160, 40, 280⟩ 0 = true := by decide
example : modul2Stunden ⟨160, 40, 279⟩ 0 = false := by decide

example : arzneimittellehreStunden ⟨40, 0, 0⟩ = true := by decide
example : arzneimittellehreStunden ⟨39, 0, 0⟩ = false := by decide
example : venenzugangStunden ⟨10, 40, 0⟩ = true := by decide
example : venenzugangStunden ⟨9, 40, 0⟩ = false := by decide
example : venenzugangStunden ⟨10, 39, 0⟩ = false := by decide
example : intubationStunden ⟨30, 80, 0⟩ = true := by decide
example : intubationStunden ⟨29, 80, 0⟩ = false := by decide
example : intubationStunden ⟨30, 79, 0⟩ = false := by decide
example : berufsmodulStunden ⟨2027, 1, 1⟩ 40 = some true := by decide
example : berufsmodulStunden ⟨2027, 1, 1⟩ 39 = some false := by decide
example : berufsmodulStunden ⟨2020, 3, 21⟩ 40 = none := by decide

example : verkuerztBerechtigt .pflegehilfe = true := by decide
example : verkuerztBerechtigt .andere = false := by decide
example : berufsmodul true .ja .offen = .befreit := by decide
example : berufsmodul true .nein .ja = .verkuerzt := by decide
example : berufsmodul true .nein .nein = .ganz := by decide
example : berufsmodul true .offen .ja = .offen := by decide
example : berufsmodul false .ja .ja = .ganz := by decide

example : lehrsanitaeterMindestens true 24 40 = true := by decide
example : lehrsanitaeterMindestens true 23 40 = false := by decide
example : lehrsanitaeterMindestens true 24 39 = false := by decide
example : lehrsanitaeterMindestens false 99 99 = false := by decide

example : beschlussfaehig ⟨true, true, 1⟩ = some true := by decide
example : beschlussfaehig ⟨true, true, 0⟩ = some false := by decide
example : beschlussfaehig ⟨false, true, 2⟩ = some false := by decide
example : beschlussfaehig ⟨true, true, 3⟩ = none := by decide
example : abstimmen 1 1 true = some .angenommen := by decide
example : abstimmen 1 1 false = some .abgelehnt := by decide
example : abstimmen 2 1 false = some .angenommen := by decide
example : abstimmen 1 2 true = some .abgelehnt := by decide
example : abstimmen 0 2 true = none := by decide
example : abstimmen 3 0 true = some .angenommen := by decide
example : abstimmen 4 0 true = none := by decide

/-! ## Sätze -/

/-- Ausgewiesen (Zahlenrechnung). § 35 Abs 2, § 40 Abs 1, § 42 Abs 1: Die Gesamtzahlen des Gesetzes sind die Summen der Teile, und wer die Teile
genau erreicht, erfüllt die jeweilige Ausbildung. -/
theorem stundensummen :
    160 + 40 + 280 = 480 ∧ 10 + 40 = 50 ∧ 30 + 80 = 110 ∧
      modul2Stunden ⟨160, 40, 280⟩ 0 = true ∧ venenzugangStunden ⟨10, 40, 0⟩ = true ∧
      intubationStunden ⟨30, 80, 0⟩ = true := by decide

/-- § 30 Abs 2 Z 2: Ohne den Vorsitz oder dessen Stellvertreter ist die Kommission nie beschlussfähig, auch wenn beide
anderen anwesend sind. -/
theorem ohne_vorsitz_nicht_beschlussfaehig (g : Bool) (w : Nat) (h : w ≤ 2) :
    beschlussfaehig ⟨g, false, w⟩ = some false := by
  simp [beschlussfaehig, show ¬ 2 < w from by omega]

example : beschlussfaehig ⟨true, false, 2⟩ = some false := ohne_vorsitz_nicht_beschlussfaehig true 2 (by decide)

/-- § 30 Abs 2 Z 1: Sind nicht alle geladen, ist die Kommission nicht beschlussfähig, gleich wer anwesend ist. -/
theorem ungeladen_nicht_beschlussfaehig (v : Bool) (w : Nat) (h : w ≤ 2) :
    beschlussfaehig ⟨false, v, w⟩ = some false := by
  simp [beschlussfaehig, show ¬ 2 < w from by omega]

example : beschlussfaehig ⟨false, true, 2⟩ = some false := ungeladen_nicht_beschlussfaehig true 2 (by decide)

/-- § 30 Abs 3: Bei Stimmengleichheit geht es so aus, wie der Vorsitz gestimmt hat. -/
theorem gleichstand_folgt_vorsitz (n : Nat) (h : 0 < n) (h2 : n + n ≤ 3) (v : Bool) :
    abstimmen n n v = some (if v then .angenommen else .abgelehnt) := by
  have hn : n ≠ 0 := by omega
  have h3 : ¬ 3 < n + n := by omega
  cases v <;> simp [abstimmen, hn, h3]

example : abstimmen 1 1 true = some .angenommen := gleichstand_folgt_vorsitz 1 (by decide) (by decide) true

end AustrianLawLean.SanG.Umfang
