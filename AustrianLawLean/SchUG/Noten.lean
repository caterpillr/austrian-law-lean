import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Noten: Prüfungen, Beurteilung, Verhalten, Volksschule ohne Noten (§§ 18, 18a, 18b, 21 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 18 (`NOR40275506`), § 18a (`NOR40212048`), § 18b (`NOR40230636`), § 21 (`NOR40019408`).

Ab 1. September 2027 gilt § 18 neu (`NOR40281988`).

* **Mehr als die Hälfte „Nicht genügend“:** Eine Schularbeit oder ein Test muss mit neuen Aufgaben einmal wiederholt werden. Für jeden zählt die bessere Arbeit.
* **Schummeln:** Eine vorgetäuschte Leistung wird nicht beurteilt. Ab 1. September 2027 reicht es, dass ein nicht erlaubtes Hilfsmittel einsatzbereit ist, etwa ein eingeschaltetes Handy.
* **Volksschule ohne Noten:** Das Klassenforum kann es in den ersten neun Wochen festlegen, höchstens bis zum Ende des ersten Semesters der zweiten Schulstufe. Eltern können zusätzlich Noten verlangen.
* **Turnen, Musik, Kunst, Technik:** Fehlende Anlagen dürfen einem Kind, das sich bemüht, nicht schaden.
* **Verhaltensnote:** Sie beschließt die Klassenkonferenz auf Antrag des Klassenvorstands.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Beim VwGH: § 18: 21 und 17 Treffer, sonst keine. Beim VfGH: § 18: 1 Treffer, zurückgewiesen. Beim BVwG: § 18: 62, § 18a: 1, § 21: 2. Beim BVwG sind 42 Entscheidungen zu §§ 18 bis 24 seit Juni 2025 geladen und nach Stichworten durchgesehen; ausgewertet sind die hier und in den Nachbarmodulen genannten.

* **VwGH Ra 2026/10/0212, 6. 11. 2026** (`ECLI:AT:VWGH:2026:RA2026100212.L01`): Grundlage der Note ist »ausschließlich die Leistung des Schülers«. Auf die Gesundheit ist nur in dem Rahmen Rücksicht zu nehmen, den § 18 Abs 6 und die Verordnung ziehen.
* **VwGH 91/10/0160, 31. 1. 1992** (`ECLI:AT:VWGH:1992:1991100160.X01`): Der Tausch von Deutsch und Muttersprache (§ 18 Abs 12) setzt »das Vorhandensein eines entsprechenden Lehrplanes in der Muttersprache des Schülers« voraus. Ohne ihn ist `pruefungMoeglich` zu verneinen.
* **BVwG W128 2334538-1, 12. 2. 2026** (`ECLI:AT:BVWG:2026:W128.2334538.1.00`): Eine Behinderung nach § 18 Abs 6 dauert voraussichtlich länger als sechs Monate und muss nachgewiesen sein. Die »bloße[n] Mitteilung einer Diagnose ohne weitere Nachweise« genügt nicht, dort ADS und Leseschwäche.
* **BVwG W277 2317463-1, 28. 8. 2025** (`ECLI:AT:BVWG:2025:W277.2317463.1.00`): Gegen die Verhaltensnote gibt es kein Rechtsmittel: Es besteht »keine Möglichkeit des Widerspruchs gegen sie«.

## Zweifel

* **Noten in der Volksschule später verlangen (§ 18a Abs 6):** Das Gesetz nennt nur das Bewertungsgespräch des ersten Semesters. Ob die Schule das Zeugnis auch schuldet, wenn die Eltern es erst später verlangen, ist `offen`.
* **Einsatzbereites Hilfsmittel (§ 18 Abs 4 neu):** Wann ein Gerät „einsatzbereit“ ist und als Hilfsmittel taugt, entscheidet der Einzelfall. Das ist die Eingabe `verbotenesHilfsmittelBereit`.
* **Körperlich oder auch psychisch (§ 18 Abs 6):** Der Text sagt „körperlichen Behinderung“ und „gesundheitlich gefährdet“. Das Bundesverwaltungsgericht legt einen weiteren Begriff zugrunde, der auch psychische Beeinträchtigungen umfasst. Das ist die Eingabe `hindernis`.

## Nicht modelliert

* @nicht-modelliert 10009600/p18/abs1: Woraus die Note entsteht (Mitarbeit und Prüfungen) und dass der Lehrplan der Maßstab ist.
* @nicht-modelliert 10009600/p18/abs2/satz1: Die fünf Noten stehen als Typ in `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p18/abs2/satz4: Anmerkung des RIS, kein Gesetzestext.
* @nicht-modelliert 10009600/p18/abs3: Was die Noten beurteilen.
* @nicht-modelliert 10009600/p18/abs5: Das Verhalten darf nicht in die Leistungsnote einfließen.
* @nicht-modelliert 10009600/p18/abs7: Verordnung zur äußeren Form.
* @nicht-modelliert 10009600/p18/abs9: Rücksicht auf Sprachschwierigkeiten außerordentlicher Schüler.
* @nicht-modelliert 10009600/p18/abs10: Leistungsbeurteilungsverordnung.
* @nicht-modelliert 10009600/p18/abs12/satz2: Dasselbe für Fächer wie Textverarbeitung.
* @nicht-modelliert 10009600/p18/abs12/satz3: Vermerk im Jahreszeugnis.
* @nicht-modelliert 10009600/p18/abs14/satz2: Wie der Test gestaltet ist.
* @nicht-modelliert 10009600/p18/abs14/z1: Ergebnis des Tests: ordentlicher Schüler ohne Förderung.
* @nicht-modelliert 10009600/p18/abs14/z2: Ergebnis des Tests: Deutschförderkurs.
* @nicht-modelliert 10009600/p18/abs14/z3: Ergebnis des Tests: Deutschförderklasse.
* @nicht-modelliert 10009600/p18/abs14/s1: Schlusswort der Aufzählung.
* @nicht-modelliert 10009600/p18a/abs2: Form der Semester- und Jahresinformation.
* @nicht-modelliert 10009600/p18a/abs3: Inhalt des Bewertungsgesprächs.
* @nicht-modelliert 10009600/p18a/abs4: Welche Regeln über Noten sinngemäß gelten.
* @nicht-modelliert 10009600/p18a/abs5: Die Information hat nur Informationscharakter.
* @nicht-modelliert 10009600/p18a/abs6/satz2: Grundlage der verlangten Noten.
* @nicht-modelliert 10009600/p18a/abs7: Verordnung.
* @nicht-modelliert 10009600/p18b/abs1/satz1: Prüfungen können elektronisch stattfinden; die Bedingungen rechnet `elektronischErlaubt`.
* @nicht-modelliert 10009600/p21/abs1: Verordnung, wo es Verhaltensnoten gibt.
* @nicht-modelliert 10009600/p21/abs3: Maßstab der Verhaltensnote.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 18, 18a, 18b, 21 SchUG: Noten, wiederholte Schularbeit, Schummeln, Volksschule ohne Noten, Verhaltensnote | `schularbeit_wiederholen`, `handy_ab_2027`, `volksschule_ohne_noten`

namespace AustrianLawLean.SchUG.Noten

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open AustrianLawLean.SchUG.Aufsteigen (Note)

/-! ### Noten mit Erläuterung (§ 18 Abs 2) -/

/-- Schularten, soweit § 18 Abs 2 sie unterscheidet. -/
inductive Schulart where
  | volksschule
  /-- Sonderschule, Primarstufe. -/
  | sonderschulePrimar
  /-- Sonderschule, Sekundarstufe I. -/
  | sonderschuleSekundar
  | mittelschule
  | andere
  deriving DecidableEq, Repr

/-- § 18 Abs 2: Muss zur Note eine schriftliche Erläuterung kommen? `beschluss`: Das Klassenforum oder das Schulforum hat es beschlossen.
    * @key 10009600/p18/abs2/satz2
    * @key 10009600/p18/abs2/satz3 -/
def erlaeuterungNoetig (s : Schulart) (beschluss : Bool) : Bool :=
  match s with
  | .volksschule | .sonderschulePrimar => true
  | .sonderschuleSekundar | .mittelschule => beschluss
  | .andere => false

/-! ### Schummeln und verbotene Hilfsmittel (§ 18 Abs 4) -/

/-- Ab diesem Tag gilt die neue Fassung des § 18 (`NOR40281988`). -/
def neueFassungAb : Datum := ⟨2027, 9, 1⟩

/-- Was bei einer Leistungsfeststellung geschehen ist. -/
structure Vorfall where
  /-- Die Leistung ist vorgetäuscht. -/
  vorgetaeuscht : Wertung
  /-- Es liegt ein Gegenstand einsatzbereit bereit, der als Hilfsmittel taugt und nicht zugelassen ist, etwa ein eingeschaltetes Handy. -/
  verbotenesHilfsmittelBereit : Wertung
  deriving DecidableEq, Repr

/-- § 18 Abs 4: Wird diese Leistung beurteilt? Eine vorgetäuschte Leistung nie. Seit der neuen Fassung genügt schon das einsatzbereite Hilfsmittel, auch ohne dass es verwendet wurde.
    * @key 10009600/p18/abs4 -/
def wirdBeurteilt (tag : Datum) (v : Vorfall) : Wertung :=
  if Datum.lt tag neueFassungAb then nicht v.vorgetaeuscht
  else und (nicht v.vorgetaeuscht) (nicht v.verbotenesHilfsmittelBereit)

/-! ### Mehr als die Hälfte negativ (§ 18 Abs 11) -/

/-- § 18 Abs 11 Satz 1: Muss die Schularbeit oder der Test mit neuer Aufgabe wiederholt werden? Nur bei schriftlichen oder grafischen Arbeiten, wenn mehr als die Hälfte „Nicht genügend“ wäre, und nur einmal.
    * @key 10009600/p18/abs11/satz1 -/
def wiederholen (schriftlichOderGrafisch schonWiederholt : Bool) (schueler nichtGenuegend : Nat) : Bool :=
  schriftlichOderGrafisch && !schonWiederholt && decide (schueler < 2 * nichtGenuegend)

/-- § 18 Abs 11 Satz 2: Von beiden Arbeiten zählt die bessere.
    * @key 10009600/p18/abs11/satz2 -/
def zaehlt (erste zweite : Note) : Note := if zweite.wert < erste.wert then zweite else erste

/-! ### Rücksicht auf Behinderung, Anlagen und Sprache (§ 18 Abs 6, 8, 9, 12) -/

/-- § 18 Abs 6: Wird nach dem erreichbaren Stand beurteilt statt nach dem vollen Lehrplan? `hindernis`: Eine körperliche Behinderung verhindert die Leistung, oder die Prüfung würde die Gesundheit gefährden. `zielErreicht`: Das Bildungsziel des Faches wird grundsätzlich erreicht. An der Höheren Lehranstalt für Pflege und Sozialbetreuung gilt das nicht (§ 20 Abs 11).
    * @key 10009600/p18/abs6 -/
def erreichbarerMassstab (pflegeLehranstalt : Bool) (hindernis zielErreicht : Wertung) : Wertung :=
  und (ofBool (!pflegeLehranstalt)) (und hindernis zielErreicht)

/-- Fächer, soweit § 18 Abs 8 sie unterscheidet. -/
inductive Fach where
  | musik
  | kunstUndGestaltung
  | technikUndDesign
  | bewegungUndSport
  | anderes
  deriving DecidableEq, Repr

/-- § 18 Abs 8: Zählen fehlende Anlagen oder körperliche Fähigkeiten zugunsten des Schülers? In den vier genannten Fächern ja, wenn der Leistungswille erwiesen ist. Für andere Fächer sagt der Absatz nichts (`offen`). Nicht, wenn das Fach für die Schulart besonders wichtig ist, etwa Sport am Sportgymnasium.
    * @key 10009600/p18/abs8/satz1
    * @key 10009600/p18/abs8/satz2 -/
def anlagenBeruecksichtigen (f : Fach) (leistungswille fachBesondersWichtig : Wertung) : Wertung :=
  match f with
  | .anderes => .offen
  | _ => und leistungswille (nicht fachBesondersWichtig)

/-- § 18 Abs 12: ein Antrag, Deutsch als Fremdsprache und die Muttersprache an Stelle von Deutsch zu beurteilen. -/
structure Sprachtausch where
  antrag : Bool
  /-- Die Muttersprache ist nicht die Unterrichtssprache. -/
  andereMuttersprache : Bool
  /-- Eine lebende Fremdsprache ist in dieser Schulstufe Pflichtgegenstand. -/
  fremdspracheIstPflicht : Bool
  /-- Prüfungen in der Muttersprache sind möglich. -/
  pruefungMoeglich : Wertung
  /-- Bildungsanstalt für Elementarpädagogik oder für Sozialpädagogik. -/
  bildungsanstalt : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 12: Muss der Schulleiter den Tausch bestimmen? Danach muss der Schüler in der Muttersprache leisten, was sonst in Deutsch verlangt wird.
    * @key 10009600/p18/abs12/satz1
    * @key 10009600/p18/abs12/satz4 -/
def Sprachtausch.zuBewilligen (a : Sprachtausch) : Wertung :=
  und (ofBool (a.antrag && a.andereMuttersprache && a.fremdspracheIstPflicht && !a.bildungsanstalt)) a.pruefungMoeglich

/-! ### Was keine Note bekommt (§ 18 Abs 13) -/

/-- Unterrichtsveranstaltungen, soweit § 18 Abs 13 sie unterscheidet. -/
inductive Veranstaltung where
  | pflichtgegenstand
  | pflichtpraktikum
  /-- Praktikum außerhalb des Unterrichts, das nicht Pflicht ist. -/
  | anderesPraktikum
  /-- Verbindliche, unverbindliche, therapeutische oder funktionelle Übung. -/
  | uebung
  /-- Kurs zur Feststellung des sonderpädagogischen Förderbedarfs. -/
  | foerderbedarfKurs
  deriving DecidableEq, Repr

/-- § 18 Abs 13: Gibt es dafür eine Note? Pflichtpraktika werden nur an der Höheren Lehranstalt für Pflege und Sozialbetreuung beurteilt.
    * @key 10009600/p18/abs13/satz1
    * @key 10009600/p18/abs13/satz2 -/
def gibtNote (pflegeLehranstalt : Bool) : Veranstaltung → Bool
  | .pflichtgegenstand => true
  | .pflichtpraktikum => pflegeLehranstalt
  | .anderesPraktikum | .uebung | .foerderbedarfKurs => false

/-! ### Deutschtest (§ 18 Abs 14 bis 16) -/

/-- Warum der Deutschtest stattfinden soll. -/
inductive Testanlass where
  /-- Ende des zweiten Semesters. -/
  | semesterende
  /-- Antrag; `schonGetestet`: In diesem Unterrichtsjahr gab es schon einen Test auf Antrag. -/
  | antrag (schonGetestet : Bool)
  /-- Anordnung der Schulbehörde. -/
  | anordnung
  /-- Nach der Sommerschule; `tag`: der wievielte Tag des neuen Schuljahres. -/
  | nachSommerschule (tag : Nat)
  deriving DecidableEq, Repr

/-- § 18 Abs 14 bis 16: Wie es um den Test steht. -/
inductive Testlage where
  | muss
  | kann
  /-- Das Gesetz sieht ihn aus diesem Anlass nicht vor. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- § 18 Abs 14 bis 16: Findet aus diesem Anlass ein Deutschtest statt? Eine Anordnung der Behörde nennt das Gesetz nur für die Förderklasse. Nach der Sommerschule ist ein neuer Test bis zu zwei Wochen nach Beginn des Schuljahres möglich.
    * @key 10009600/p18/abs14/satz1
    * @key 10009600/p18/abs15
    * @key 10009600/p18/abs16 -/
def testlage (foerderklasse : Bool) : Testanlass → Testlage
  | .semesterende => .muss
  | .antrag schonGetestet => if schonGetestet then .nichtVorgesehen else .muss
  | .anordnung => if foerderklasse then .muss else .nichtVorgesehen
  | .nachSommerschule tag => if tag ≤ 14 then .kann else .nichtVorgesehen

/-! ### Volksschule ohne Noten (§ 18a) -/

/-- Ein Abschnitt der ersten beiden Klassen der Volks- oder Sonderschule. -/
inductive Abschnitt where
  | ersteSchulstufe
  /-- Zweite Schulstufe, erstes Semester. -/
  | zweiteWintersemester
  /-- Zweite Schulstufe, zweites Semester. -/
  | zweiteSommersemester
  | spaeter
  deriving DecidableEq, Repr

/-- § 18a Abs 1: Bekommen die Kinder statt Noten eine Information über ihre Lern- und Entwicklungssituation? `beschlussWoche`: In welcher Woche des Schuljahres das Klassenforum das festgelegt hat. Es muss in den ersten neun Wochen sein.
    * @key 10009600/p18a/abs1/satz1
    * @key 10009600/p18a/abs1/satz2
    * @key 10009600/p18a/abs1/satz3 -/
def informationStattNoten (a : Abschnitt) (beschlussWoche : Option Nat) : Bool :=
  match beschlussWoche with
  | none => false
  | some w => decide (1 ≤ w ∧ w ≤ 9) &&
      match a with
      | .ersteSchulstufe | .zweiteWintersemester => true
      | .zweiteSommersemester | .spaeter => false

/-- § 18a Abs 6: Muss die Schule zusätzlich ein Zeugnis mit Noten ausstellen? Die Eltern müssen es im Bewertungsgespräch des ersten Semesters verlangen. Ob ein späterer Wunsch genügt, sagt das Gesetz nicht (`offen`).
    * @key 10009600/p18a/abs6/satz1
    * @key 10009600/p18a/abs6/satz3 -/
def notenAufVerlangen (verlangt imGespraechDesErstenSemesters : Bool) : Wertung :=
  if !verlangt then nein else if imGespraechDesErstenSemesters then ja else offen

/-! ### Prüfung am Bildschirm (§ 18b) -/

/-- § 18b: Darf eine Prüfung elektronisch von zu Hause stattfinden? `lehrerSchliesstAus`: Die Lehrkraft kann eine Täuschung mit an Sicherheit grenzender Wahrscheinlichkeit ausschließen. `schuelerMachtGlaubhaft`: Der Schüler macht das für seinen Raum glaubhaft.
    * @key 10009600/p18b/abs1/satz2
    * @key 10009600/p18b/abs2/satz1
    * @key 10009600/p18b/abs2/satz2 -/
def elektronischErlaubt (lehrerSchliesstAus schuelerMachtGlaubhaft : Wertung) : Wertung :=
  und lehrerSchliesstAus schuelerMachtGlaubhaft

/-! ### Verhaltensnote (§ 21) -/

/-- § 21 Abs 2: die vier Noten für das Verhalten, von der besten zur schlechtesten.
    * @key 10009600/p21/abs2 -/
inductive Verhaltensnote where
  | sehrZufriedenstellend
  | zufriedenstellend
  | wenigZufriedenstellend
  | nichtZufriedenstellend
  deriving DecidableEq, Repr

/-- § 21 Abs 4: Welche Verhaltensnote gilt? Sie braucht einen Antrag des Klassenvorstands und den Beschluss der Klassenkonferenz.
    * @key 10009600/p21/abs4 -/
def verhaltensnote (antragDesKlassenvorstands : Bool) (beschluss : Option Verhaltensnote) : Option Verhaltensnote :=
  if antragDesKlassenvorstands then beschluss else none

/-! ### Sätze -/

/-- **Mehr als die Hälfte negativ:** Bei 24 Schülern wird die Schularbeit ab 13 „Nicht genügend“ wiederholt, bei genau 12 nicht. Eine zweite Wiederholung gibt es nicht. Mündliche Prüfungen sind ausgenommen. -/
theorem schularbeit_wiederholen :
    wiederholen true false 24 13 = true ∧ wiederholen true false 24 12 = false ∧
    wiederholen true true 24 20 = false ∧ wiederholen false false 24 20 = false ∧ wiederholen true false 1 1 = true := by decide

/-- **Die bessere Arbeit zählt,** egal welche zuerst war. -/
theorem bessere_arbeit_zaehlt (a b : Note) : (zaehlt a b).wert ≤ a.wert ∧ (zaehlt a b).wert ≤ b.wert := by
  cases a <;> cases b <;> decide

example : zaehlt .nichtGenuegend .gut = .gut ∧ zaehlt .genuegend .nichtGenuegend = .genuegend := by decide

/-- **Das Handy bei der Schularbeit:** Bis 31. August 2027 verliert nach diesem Gesetz nur die Note, wer die Leistung vortäuscht. Ab 1. September 2027 genügt es, dass ein verbotenes Hilfsmittel einsatzbereit dabei ist. -/
theorem handy_ab_2027 :
    wirdBeurteilt ⟨2027, 8, 31⟩ ⟨.nein, .ja⟩ = .ja ∧ wirdBeurteilt ⟨2027, 9, 1⟩ ⟨.nein, .ja⟩ = .nein ∧
    wirdBeurteilt ⟨2027, 8, 31⟩ ⟨.ja, .nein⟩ = .nein ∧ wirdBeurteilt ⟨2027, 9, 1⟩ ⟨.ja, .nein⟩ = .nein ∧
    wirdBeurteilt ⟨2027, 9, 1⟩ ⟨.nein, .nein⟩ = .ja ∧ wirdBeurteilt ⟨2027, 9, 1⟩ ⟨.nein, .offen⟩ = .offen := by decide

/-- **Nach der neuen Fassung wird nie mehr beurteilt als vorher.** -/
theorem neue_fassung_nie_milder (v : Vorfall) (h : wirdBeurteilt neueFassungAb v = .ja) : wirdBeurteilt ⟨2027, 8, 31⟩ v = .ja := by
  rcases v with ⟨a, b⟩; cases a <;> cases b <;> revert h <;> decide

/-- **Volksschule ohne Noten:** Beschließt das Klassenforum bis zur neunten Woche, gibt es bis zum Ende des ersten Semesters der zweiten Schulstufe keine Noten. Das Jahreszeugnis der zweiten Schulstufe hat wieder Noten. -/
theorem volksschule_ohne_noten :
    informationStattNoten .ersteSchulstufe (some 9) = true ∧ informationStattNoten .ersteSchulstufe (some 10) = false ∧
    informationStattNoten .ersteSchulstufe (some 1) = true ∧ informationStattNoten .ersteSchulstufe (some 0) = false ∧
    informationStattNoten .zweiteWintersemester (some 3) = true ∧ informationStattNoten .zweiteSommersemester (some 3) = false ∧
    informationStattNoten .spaeter (some 3) = false ∧ informationStattNoten .ersteSchulstufe none = false ∧
    notenAufVerlangen true true = .ja ∧ notenAufVerlangen true false = .offen ∧ notenAufVerlangen false true = .nein := by decide

example : erlaeuterungNoetig .volksschule false = true ∧ erlaeuterungNoetig .sonderschulePrimar false = true ∧
    erlaeuterungNoetig .mittelschule true = true ∧ erlaeuterungNoetig .mittelschule false = false ∧
    erlaeuterungNoetig .sonderschuleSekundar true = true ∧ erlaeuterungNoetig .andere true = false := by decide

example : erreichbarerMassstab false .ja .ja = .ja ∧ erreichbarerMassstab false .ja .nein = .nein ∧
    erreichbarerMassstab false .nein .ja = .nein ∧ erreichbarerMassstab true .ja .ja = .nein := by decide

/-- **Schlechte Anlagen im Turnunterricht** dürfen nicht schaden, wenn das Kind sich sichtlich bemüht, außer an einer Schule mit Schwerpunkt Sport. -/
theorem anlagen_im_turnen :
    anlagenBeruecksichtigen .bewegungUndSport .ja .nein = .ja ∧ anlagenBeruecksichtigen .bewegungUndSport .ja .ja = .nein ∧
    anlagenBeruecksichtigen .musik .nein .nein = .nein ∧ anlagenBeruecksichtigen .anderes .ja .nein = .offen := by decide

example : Sprachtausch.zuBewilligen ⟨true, true, true, .ja, false⟩ = .ja ∧ Sprachtausch.zuBewilligen ⟨true, true, true, .nein, false⟩ = .nein ∧
    Sprachtausch.zuBewilligen ⟨false, true, true, .ja, false⟩ = .nein ∧ Sprachtausch.zuBewilligen ⟨true, false, true, .ja, false⟩ = .nein ∧
    Sprachtausch.zuBewilligen ⟨true, true, false, .ja, false⟩ = .nein ∧ Sprachtausch.zuBewilligen ⟨true, true, true, .ja, true⟩ = .nein := by decide

example : gibtNote false .pflichtgegenstand = true ∧ gibtNote false .pflichtpraktikum = false ∧ gibtNote true .pflichtpraktikum = true ∧
    gibtNote true .anderesPraktikum = false ∧ gibtNote true .uebung = false ∧ gibtNote true .foerderbedarfKurs = false := by decide

/-- **Deutschtest auf Antrag:** einmal je Unterrichtsjahr, dazu jedenfalls am Ende des zweiten Semesters. -/
theorem deutschtest_auf_antrag :
    testlage true (.antrag false) = .muss ∧ testlage false (.antrag false) = .muss ∧ testlage true (.antrag true) = .nichtVorgesehen ∧
    testlage false .semesterende = .muss ∧ testlage true .anordnung = .muss ∧ testlage false .anordnung = .nichtVorgesehen ∧
    testlage true (.nachSommerschule 14) = .kann ∧ testlage true (.nachSommerschule 15) = .nichtVorgesehen := by decide

example : elektronischErlaubt .ja .ja = .ja ∧ elektronischErlaubt .ja .nein = .nein ∧ elektronischErlaubt .nein .ja = .nein := by decide

example : verhaltensnote true (some .zufriedenstellend) = some .zufriedenstellend ∧ verhaltensnote false (some .zufriedenstellend) = none ∧
    verhaltensnote true none = none := by decide

end AustrianLawLean.SchUG.Noten
