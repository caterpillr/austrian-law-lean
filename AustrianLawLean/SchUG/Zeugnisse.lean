import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zeugnisse und Information der Eltern: Schulnachricht, Frühwarnung, ausgezeichneter und guter Erfolg (§§ 19, 22, 22a, 22b, 24 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 19 (`NOR40244994`), § 19a (`NOR40136250`), § 22 (`NOR40275507`), § 22a (`NOR40264625`), § 22b (`NOR40264626`), § 24 (`NOR40196948`).

Ab 1. August 2027 gilt § 22a neu (`NOR40275508`).

* **Ausgezeichneter Erfolg:** mindestens die Hälfte „Sehr gut“, der Rest „Gut“. Jedes „Befriedigend“ braucht ein weiteres „Sehr gut“.
* **Guter Erfolg:** nichts schlechter als „Befriedigend“ und mindestens so viele „Sehr gut“ wie „Befriedigend“.
* **Frühwarnung:** Droht in einem Pflichtfach zum Semesterende ein „Nicht genügend“, muss die Schule es sofort mitteilen. Bei Volljährigen erfährt es der Schüler, nicht die Eltern. Fehlt die Warnung, bleibt die Note trotzdem gültig.
* **Semestrierte Oberstufe:** Eine Schule kann sie bis 1. Februar für das nächste Schuljahr einführen, wenn der Schulgemeinschaftsausschuss zustimmt.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Beim VwGH: § 19: 12 und 11 Treffer, § 22: 2 und 1, § 24: 1 und 1. Beim VfGH: §§ 19, 22 und 22a je 1, keiner zu den hier gerechneten Regeln. Beim BVwG: § 19: 29, § 22: 9. Beim BVwG sind 42 Entscheidungen zu §§ 18 bis 24 seit Juni 2025 geladen und nach Stichworten durchgesehen; ausgewertet sind die hier und in den Nachbarmodulen genannten.

* **VwGH 2012/10/0009, 5. 11. 2014** (`ECLI:AT:VWGH:2014:2012100009.X02`): Hat die Schule nicht nach § 19 Abs 3a gewarnt, kann damit »eine Rechtswidrigkeit der Leistungsbeurteilung nicht aufgezeigt werden«.
* **VwGH 99/10/0240, 20. 12. 1999** (`ECLI:AT:VWGH:1999:1999100240.X02`), zur Verständigung nach § 19 Abs 4: Wird sie unterlassen, hat das »nicht die Unzulässigkeit einer negativen Beurteilung im Jahreszeugnis zur Folge«. VwGH 2012/10/0009 hält das für auf § 19 Abs 3a übertragbar.
* **BVwG W227 2349009-1, 8. 9. 2026** (`ECLI:AT:BVWG:2026:W227.2349009.1.00`): Auch ein „Befriedigend“ im Halbjahr hilft nicht. Daraus »lässt sich nicht ableiten, dass sie mit einer positiven Jahresbeurteilung rechnen konnte«.

## Zweifel

* **Verständigung bei kurzen Lehrgängen (§ 19 Abs 4 Satz 3):** „diese Verständigungspflicht“ liest das Modell als die Pflicht gegenüber dem Lehrbetrieb. Die Eltern sind auch dort zu verständigen.
* **„innerhalb der ersten beiden Monate“ (§ 24 Abs 2):** Das Modell rechnet ab dem Beginn des Schulbesuchs, nicht ab dem Schuljahr.
* **Nicht beurteilte Fächer (§ 22 Abs 2 lit h):** Der Text schließt den guten Erfolg nur bei schlechteren Noten aus. Das Modell verlangt auch hier in jedem Pflichtfach eine Note, weil die Schulstufe sonst nicht erfolgreich abgeschlossen ist (§ 25 Abs 1).
* **Fristen der Schule an freien Tagen (§ 19 Abs 5, § 22a Abs 1):** Ob § 74 Abs 4 auch ihr den nächsten Werktag gibt, ist `offen` (`SchUG.Rueckwaertsfrist`).

## Nicht modelliert

* @nicht-modelliert 10009600/p19/abs1: Sprechtage und Sprechstunden.
* @nicht-modelliert 10009600/p19/abs1a: Gespräche in Volks-, Sonder- und Mittelschule.
* @nicht-modelliert 10009600/p19/abs1b: Gespräch in der Polytechnischen Schule.
* @nicht-modelliert 10009600/p19/abs2/satz7: Inhalt der Schulnachricht: Noten.
* @nicht-modelliert 10009600/p19/abs2/satz8: Inhalt der Schulnachricht: Leistungsniveau.
* @nicht-modelliert 10009600/p19/abs2/satz9: Vermerk nach § 31c.
* @nicht-modelliert 10009600/p19/abs2/satz10: Vermerk bei anderem Lehrplan.
* @nicht-modelliert 10009600/p19/abs2/satz11: Verhaltensnote.
* @nicht-modelliert 10009600/p19/abs2/satz12: Teilnahmevermerke bei Übungen.
* @nicht-modelliert 10009600/p19/abs2/satz13: Entwicklungsstand statt Noten bei erhöhtem Förderbedarf.
* @nicht-modelliert 10009600/p19/abs2/satz14: Leistungsbeschreibung in der Mittelschule.
* @nicht-modelliert 10009600/p19/abs3: Kontakt mit den Eltern bei nachlassenden Leistungen.
* @nicht-modelliert 10009600/p19/abs3a/satz2: Inhalt des Gesprächs.
* @nicht-modelliert 10009600/p19/abs3a/satz3: Frühwarnung in Klassen ohne Noten.
* @nicht-modelliert 10009600/p19/abs3a/satz5: Individuelle Lernbegleitung als Thema des Gesprächs.
* @nicht-modelliert 10009600/p19/abs4/satz2: Inhalt des Gesprächs.
* @nicht-modelliert 10009600/p19/abs7: Nur Informationscharakter; die Folge für das Aufsteigen zeigt `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p19/abs8/satz2: Nachweis, dass die Eltern von der Information wissen.
* @nicht-modelliert 10009600/p19/abs8/satz3: Schriftliche Information als Ersatz.
* @nicht-modelliert 10009600/p19/abs8/satz4: Beratung in der Konferenz.
* @nicht-modelliert 10009600/p19/abs9: Kontakt mit den Eltern bei auffälligem Fernbleiben.
* @nicht-modelliert 10009600/p19a: Individuelle Lernbegleitung ab der 10. Schulstufe.
* @nicht-modelliert 10009600/p22/abs1a: Leistungsbeschreibung in der Mittelschule.
* @nicht-modelliert 10009600/p22/abs2/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p22/abs2/lita: Angaben zur Schule.
* @nicht-modelliert 10009600/p22/abs2/litb: Angaben zum Schüler.
* @nicht-modelliert 10009600/p22/abs2/litc: Schulstufe und Klasse.
* @nicht-modelliert 10009600/p22/abs2/litd: Fächer und Noten.
* @nicht-modelliert 10009600/p22/abs2/lite: Verhaltensnote.
* @nicht-modelliert 10009600/p22/abs2/litf: Vermerke über Aufsteigen und Wiederholungsprüfung.
* @nicht-modelliert 10009600/p22/abs2/liti: Vermerk bei anderem Lehrplan.
* @nicht-modelliert 10009600/p22/abs2/litk: Vermerk über das Ende der Schulpflicht.
* @nicht-modelliert 10009600/p22/abs2/litl: Datum, Unterschrift, Siegel.
* @nicht-modelliert 10009600/p22/abs3: Teilnahmevermerke.
* @nicht-modelliert 10009600/p22/abs4: Entwicklungsstand statt Noten bei erhöhtem Förderbedarf.
* @nicht-modelliert 10009600/p22/abs5: Vorläufiges Zeugnis bei Nachtragsprüfung.
* @nicht-modelliert 10009600/p22/abs6: Neues Zeugnis nach der Wiederholungsprüfung; das rechnet `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p22/abs8: Abschlusszeugnis.
* @nicht-modelliert 10009600/p22/abs9: Verordnung über das Formular.
* @nicht-modelliert 10009600/p22/abs9a: Daten an die Lehrlingsstellen.
* @nicht-modelliert 10009600/p22/abs10: Schulbesuchsbestätigung beim Ausscheiden während des Jahres.
* @nicht-modelliert 10009600/p22/abs11/satz1: Wann außerordentliche Schüler die Bestätigung bekommen.
* @nicht-modelliert 10009600/p22/abs11/satz2: Inhalt der Bestätigung.
* @nicht-modelliert 10009600/p22/abs11/z1: Inhalt der Bestätigung: Noten.
* @nicht-modelliert 10009600/p22/abs11/z2: Inhalt der Bestätigung: Information statt Noten.
* @nicht-modelliert 10009600/p22a/abs1/satz3: Die Festlegung gilt nur aufsteigend.
* @nicht-modelliert 10009600/p22a/abs2/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p22a/abs2/z1: Schuljahr und Semester.
* @nicht-modelliert 10009600/p22a/abs2/z2: Angaben zur Schule.
* @nicht-modelliert 10009600/p22a/abs2/z3: Angaben zum Schüler.
* @nicht-modelliert 10009600/p22a/abs2/z4: Schulstufe und Klasse.
* @nicht-modelliert 10009600/p22a/abs2/z6: Verhaltensnote.
* @nicht-modelliert 10009600/p22a/abs2/z7: Vermerke über Aufsteigen und Semesterprüfung.
* @nicht-modelliert 10009600/p22a/abs2/z10: Vermerk über das Ende der Schulpflicht.
* @nicht-modelliert 10009600/p22a/abs2/z11: Datum, Unterschrift, Siegel.
* @nicht-modelliert 10009600/p22a/abs3: Teilnahmevermerke.
* @nicht-modelliert 10009600/p22a/abs4: Vorläufiges Semesterzeugnis.
* @nicht-modelliert 10009600/p22a/abs5: Beiblatt mit den nicht erreichten Teilen des Lehrstoffs.
* @nicht-modelliert 10009600/p22a/abs6: Verordnung über das Formular.
* @nicht-modelliert 10009600/p22a/abs7: Schulbesuchsbestätigung beim Ausscheiden.
* @nicht-modelliert 10009600/p22b/abs1: Zeugnis über den Besuch eines höheren Semesters.
* @nicht-modelliert 10009600/p24/abs1: Schulbesuchsbestätigung auf Verlangen.
* @nicht-modelliert 10009600/p24/abs2/satz2: Inhalt der Bestätigung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 19, 22, 22a, 22b, 24 SchUG: Schulnachricht, Frühwarnung, ausgezeichneter und guter Erfolg, Semesterzeugnis | `ausgezeichnet_braucht_haelfte`, `ausgezeichnet_ist_gut`, `fruehwarnung_empfaenger`

namespace AustrianLawLean.SchUG.Zeugnisse

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.SchUG.Aufsteigen (Note)

/-! ### Schulnachricht am Ende des ersten Semesters (§ 19 Abs 2) -/

/-- Klassen, soweit § 19 Abs 2 und § 22 Abs 1 sie unterscheiden. -/
inductive Klasse where
  | vorschulstufe
  /-- Volks- oder Sonderschule mit Information statt Noten (§ 18a). `notenVerlangt`: Die Eltern haben zusätzlich ein Zeugnis verlangt (§ 18a Abs 6). -/
  | informationStattNoten (notenVerlangt : Bool)
  /-- Berufsschule in Lehrgängen oder Saisonen. -/
  | lehrgangsberufsschule
  /-- 10. bis 13. Schulstufe an einer Schule mit semestrierter Oberstufe. -/
  | semestrierteOberstufe
  /-- Letzte Klasse einer AHS mit ganzjähriger Oberstufe. -/
  | maturaklasseAhsGanzjaehrig
  | andere
  deriving DecidableEq, Repr

/-- § 19 Abs 2: Gibt es am Ende des ersten Semesters eine Schulnachricht? Die Ausnahme für unterbrochene Lehrgänge rechnet `schulnachrichtBeiUnterbrechung`.
    * @key 10009600/p19/abs2/satz1
    * @key 10009600/p19/abs2/satz2
    * @key 10009600/p19/abs2/satz3
    * @key 10009600/p19/abs2/satz4
    * @key 10009600/p19/abs2/satz5 -/
def schulnachricht : Klasse → Bool
  | .informationStattNoten notenVerlangt => notenVerlangt
  | .vorschulstufe | .lehrgangsberufsschule | .semestrierteOberstufe | .maturaklasseAhsGanzjaehrig => false
  | .andere => true

/-- § 19 Abs 2: Muss die lehrgangsmäßige Berufsschule doch eine Schulnachricht ausstellen? Wenn der Schüler sie verlangt und der Lehrgang nach mindestens der Hälfte unterbrochen wird.
    * @key 10009600/p19/abs2/satz6 -/
def schulnachrichtBeiUnterbrechung (verlangt : Bool) (lehrgangstage besucht : Nat) : Bool :=
  verlangt && decide (lehrgangstage ≤ 2 * besucht ∧ besucht < lehrgangstage)

/-- § 22 Abs 1: Gibt es am Ende des Jahres oder Lehrgangs ein Jahreszeugnis? In der semestrierten Oberstufe gibt es stattdessen ein Semesterzeugnis. Die Vorschulstufe ist nicht ausgenommen: Auch dort gibt es ein Zeugnis, nur ohne Noten (§ 20 Abs 7).
    * @key 10009600/p22/abs1/satz1
    * @key 10009600/p22/abs1/satz2
    * @key 10009600/p22/abs1/satz3
    * @key 10009600/p22/abs1/satz4 -/
def jahreszeugnis : Klasse → Wertung
  | .informationStattNoten notenVerlangt => ofBool notenVerlangt
  | .semestrierteOberstufe => .nein
  | .vorschulstufe | .lehrgangsberufsschule | .maturaklasseAhsGanzjaehrig | .andere => .ja

/-! ### Wen die Schule verständigt (§ 19 Abs 3 bis 6) -/

/-- Anlässe, bei denen sich die Schule von sich aus melden muss. -/
inductive Anlass where
  /-- Frühwarnung: In einem Pflichtgegenstand droht zum Semesterende ein „Nicht genügend“. -/
  | nichtGenuegendDroht
  /-- Frühinformation: auffälliges Verhalten oder schwere Pflichtverletzung. -/
  | verhalten
  deriving DecidableEq, Repr

/-- Schulen, soweit § 19 Abs 3a und 4 sie unterscheiden. -/
inductive Schule where
  /-- Berufsschule; bei Lehrgängen deren Dauer in Wochen. -/
  | berufsschule (lehrgangswochen : Option Nat)
  | andere
  deriving DecidableEq, Repr

/-- Wen die Schule verständigen muss. -/
structure Empfaenger where
  eltern : Bool
  /-- Der Schüler selbst an Stelle der Eltern. -/
  schuelerStattEltern : Bool
  lehrbetrieb : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 3a, 4 und 6: Wen muss die Schule verständigen? Bei Volljährigen den Schüler selbst. Bei Berufsschulen auch den Lehrbetrieb, beim Verhalten aber nicht, wenn der Lehrgang kürzer als acht Wochen ist. Ob in diesem Fall die Eltern zu verständigen sind, liest das Modell so: „diese Verständigungspflicht“ meint nur die gegenüber dem Lehrbetrieb.
    * @key 10009600/p19/abs3a/satz1
    * @key 10009600/p19/abs3a/satz4
    * @key 10009600/p19/abs4/satz1
    * @key 10009600/p19/abs4/satz3
    * @key 10009600/p19/abs6 -/
def empfaenger (a : Anlass) (s : Schule) (volljaehrig : Bool) : Empfaenger where
  eltern := !volljaehrig
  schuelerStattEltern := volljaehrig
  lehrbetrieb := match s, a with
    | .andere, _ => false
    | .berufsschule _, .nichtGenuegendDroht => true
    | .berufsschule none, .verhalten => true
    | .berufsschule (some wochen), .verhalten => decide (8 ≤ wochen)

/-- § 19 Abs 5 mit § 74: Bis wann die Schule ein anderes Leistungsniveau mitteilen muss: eine Woche nach dem Wechsel. Ist das ein freier Tag, ist offen, ob der nächste Werktag noch reicht. -/
def mitteilungsendeNiveau (wechsel : Datum) : Ende := Rueckwaertsfrist.mitOderOhneVerlaengerung (wechsel.toTag + 7)

/-- § 19 Abs 5: Wurde der Wechsel des Leistungsniveaus rechtzeitig mitgeteilt?
    * @key 10009600/p19/abs5 -/
def niveauRechtzeitigMitgeteilt (wechsel mitteilung : Datum) : Wertung := (mitteilungsendeNiveau wechsel).rechtzeitig mitteilung.toTag

/-- § 19 Abs 8: Muss die Schule die Eltern über den empfehlenswerten weiteren Bildungsweg informieren? In der 4. Schulstufe (außer an Sonderschulen mit eigenem Lehrplan) und in der 8., in der Mittelschule auch in der 7.
    * @key 10009600/p19/abs8/satz1 -/
def bildungswegInformation (schulstufe : Nat) (mittelschule sonderschuleEigenerLehrplan : Bool) : Bool :=
  (schulstufe == 4 && !sonderschuleEigenerLehrplan) || schulstufe == 8 || (schulstufe == 7 && mittelschule)

/-! ### Ausgezeichneter und guter Erfolg (§ 22 Abs 2 lit g und h) -/

/-- Eine Note in einem Pflichtgegenstand, wie sie für den Erfolg zählt. Fächer, von denen der Schüler befreit ist, gehören nicht in die Liste. -/
structure Fachnote where
  /-- `none`: nicht beurteilt. -/
  note : Option Note
  /-- In einem Fach mit Leistungsniveaus: Wurde nach dem höheren beurteilt? `none`: Fach ohne Niveaus. -/
  hoeheresNiveau : Option Bool
  /-- Berufsschule: Fach mit erweitertem oder vertieftem Angebot, das kein zusätzlicher Pflichtgegenstand ist. -/
  vertieft : Bool
  deriving DecidableEq, Repr

/-- § 22 Abs 2 lit g und h, letzter Halbsatz: In einem vertieften Fach der Berufsschule zählt „Befriedigend“ als „Gut“ und „Gut“ als „Sehr gut“. -/
def Fachnote.gewertet (f : Fachnote) : Option Note :=
  match f.vertieft, f.note with
  | true, some .befriedigend => some .gut
  | true, some .gut => some .sehrGut
  | _, n => n

/-- Wie oft eine Note zählt. -/
def anzahl (n : Note) (z : List Fachnote) : Nat := (z.filter fun f => f.gewertet == some n).length

/-- Alle Fächer sind beurteilt, keines schlechter als „Befriedigend“, in Fächern mit Leistungsniveaus nach dem höheren. -/
def grundbedingung (z : List Fachnote) : Bool :=
  z.all fun f => f.hoeheresNiveau != some false &&
    match f.gewertet with
    | some n => decide (n.wert ≤ 3)
    | none => false

/-- § 22 Abs 2 lit g: Hat der Schüler die Schulstufe mit ausgezeichnetem Erfolg abgeschlossen? Mindestens die Hälfte „Sehr gut“, sonst „Gut“. Jedes „Befriedigend“ braucht ein zusätzliches „Sehr gut“ über die Hälfte hinaus. `feststellungVorgesehen`: In der Volksschule und den meisten Sonderschulen gibt es diese Feststellung nicht.
    * @key 10009600/p22/abs2/litg -/
def ausgezeichnet (feststellungVorgesehen : Bool) (z : List Fachnote) : Bool :=
  feststellungVorgesehen && !z.isEmpty && grundbedingung z &&
    decide (z.length + 2 * anzahl .befriedigend z ≤ 2 * anzahl .sehrGut z)

/-- § 22 Abs 2 lit h: Hat er sie mit gutem Erfolg abgeschlossen? Nichts schlechter als „Befriedigend“ und mindestens so viele „Sehr gut“ wie „Befriedigend“.
    * @key 10009600/p22/abs2/lith -/
def guterErfolg (feststellungVorgesehen : Bool) (z : List Fachnote) : Bool :=
  feststellungVorgesehen && !z.isEmpty && grundbedingung z && decide (anzahl .befriedigend z ≤ anzahl .sehrGut z)

/-- § 22a Abs 2 Z 8 und 9: Im Semesterzeugnis gilt dasselbe, aber nur, wenn alle früheren Semesterzeugnisse in allen Pflichtgegenständen positiv sind. Leistungsniveaus und die Aufwertung der Berufsschule gibt es dort nicht: Sie sind in `z` nicht zu setzen.
    * @key 10009600/p22a/abs2/z8
    * @key 10009600/p22a/abs2/z9 -/
def semestererfolg (fruehereAllePositiv : Bool) (z : List Fachnote) : Bool × Bool :=
  (fruehereAllePositiv && ausgezeichnet true z, fruehereAllePositiv && guterErfolg true z)

/-! ### Semestrierte Oberstufe (§§ 22a, 22b) -/

/-- § 22a Abs 1: Eine Festlegung der Schule, die semestrierte Oberstufe einzuführen oder aufzuheben. -/
structure Festlegung where
  /-- Aufhebung einer früheren Festlegung, sonst Einführung. -/
  aufhebung : Bool
  /-- Mittlere oder höhere Schule mit mindestens drei Schulstufen. -/
  mindestensDreijaehrig : Bool
  /-- Der Schulgemeinschaftsausschuss hat zugestimmt. -/
  zustimmungAusschuss : Bool
  erlassen : Datum
  /-- Jahr, in dessen September das erste betroffene Schuljahr beginnt. -/
  abSchuljahr : Nat
  /-- Es gibt einen semestrierten Lehrplan, dem die Schulbehörde zugestimmt hat (verlangt erst ab 1. August 2027). -/
  semestrierterLehrplan : Bool
  deriving DecidableEq, Repr

/-- § 22a Abs 1: Ist die Festlegung wirksam? Sie muss bis 1. Februar vor dem betroffenen Schuljahr erlassen sein. Fällt dieser Tag auf ein Wochenende, ist der nächste Werktag `offen`. Ab 1. August 2027 (`NOR40275508`) braucht die Einführung auch einen genehmigten semestrierten Lehrplan, die Aufhebung nicht.
    * @key 10009600/p22a/abs1/satz1
    * @key 10009600/p22a/abs1/satz2 -/
def Festlegung.wirksam (f : Festlegung) : Wertung :=
  und (ofBool (f.mindestensDreijaehrig && f.zustimmungAusschuss && (f.aufhebung || Datum.lt f.erlassen ⟨2027, 8, 1⟩ || f.semestrierterLehrplan)))
    ((Rueckwaertsfrist.mitOderOhneVerlaengerung (Datum.toTag ⟨f.abSchuljahr, 2, 1⟩)).rechtzeitig f.erlassen.toTag)

/-- § 22a Abs 2 Z 5 lit c und e: Welche Note steht im Semesterzeugnis, wenn die Schulstufe wiederholt wurde? Die bessere, wenn das Fach vorher mindestens „Befriedigend“ war. An Schulen mit einer Festlegung nach § 36a Abs 1a immer die bessere.
    * @key 10009600/p22a/abs2/z5 -/
def noteNachWiederholung (festlegung36a : Bool) (vorher nachher : Note) : Note :=
  if vorher.wert < nachher.wert ∧ (festlegung36a ∨ vorher.wert ≤ 3) then vorher else nachher

/-- § 22b Abs 2: Welche Note gilt, wenn ein Fach nochmals besucht wurde, ohne die Schulstufe zu wiederholen? Eine bessere ersetzt die alte, eine schlechtere nicht.
    * @key 10009600/p22b/abs2 -/
def noteNachErneutemBesuch (alt neu : Note) : Note := if neu.wert < alt.wert then neu else alt

/-! ### Außerordentliche Schüler (§ 22 Abs 11, § 24) -/

/-- § 22 Abs 11, Schlussteil: Muss die Schulbesuchsbestätigung eines schulpflichtigen außerordentlichen Schülers eine Note in diesem Fach enthalten? Nicht, wenn und soweit er sie wegen fehlender Deutschkenntnisse nicht erreicht.
    * @key 10009600/p22/abs11/s1 -/
def noteFuerAusserordentliche (wegenDeutschAufgenommen : Bool) (leistungFehltWegenSprache : Wertung) : Wertung :=
  nicht (und (ofBool wegenDeutschAufgenommen) leistungFehltWegenSprache)

/-- § 24 Abs 2 mit § 74 Abs 2 und 4: Bis wann ein nicht schulpflichtiger außerordentlicher Schüler Noten beantragen kann: zwei Monate ab dem Beginn des Schulbesuchs. Der Text sagt „innerhalb der ersten beiden Monate“; das Modell liest das als Monate des Schulbesuchs. -/
def notenantragEnde (besuchsbeginn : Datum) : Ende := Regel.art5.ende argKalender (besuchsbeginn.plusMonate 2).toTag

/-- § 24 Abs 2 Satz 1: Kommt der Antrag auf Noten rechtzeitig?
    * @key 10009600/p24/abs2/satz1 -/
def notenantragRechtzeitig (besuchsbeginn antrag : Datum) : Wertung := (notenantragEnde besuchsbeginn).rechtzeitig antrag.toTag

/-! ### Sätze -/

/-- Zeugnis mit so vielen Einsern, Zweiern und Dreiern. -/
def zeugnis (einser zweier dreier : Nat) : List Fachnote :=
  List.replicate einser ⟨some .sehrGut, none, false⟩ ++ List.replicate zweier ⟨some .gut, none, false⟩ ++ List.replicate dreier ⟨some .befriedigend, none, false⟩

/-- **Ausgezeichneter Erfolg:** Bei zwölf Fächern reichen sechs Einser, wenn der Rest Zweier sind. Ein Dreier verlangt sieben Einser, zwei Dreier acht. Bei elf Fächern ohne Dreier braucht es ebenfalls sechs. Ein Vierer schließt ihn aus. -/
theorem ausgezeichnet_braucht_haelfte :
    ausgezeichnet true (zeugnis 6 6 0) = true ∧ ausgezeichnet true (zeugnis 5 7 0) = false ∧
    ausgezeichnet true (zeugnis 7 4 1) = true ∧ ausgezeichnet true (zeugnis 6 5 1) = false ∧
    ausgezeichnet true (zeugnis 8 2 2) = true ∧ ausgezeichnet true (zeugnis 7 3 2) = false ∧
    ausgezeichnet true (zeugnis 6 5 0) = true ∧ ausgezeichnet true (zeugnis 5 6 0) = false ∧
    ausgezeichnet true (⟨some .genuegend, none, false⟩ :: zeugnis 11 0 0) = false ∧
    ausgezeichnet true (⟨none, none, false⟩ :: zeugnis 11 0 0) = false ∧
    ausgezeichnet false (zeugnis 12 0 0) = false ∧ ausgezeichnet true [] = false := by decide

/-- **Guter Erfolg:** so viele Einser wie Dreier, kein Vierer. Lauter Zweier reichen. -/
theorem guter_erfolg_beispiele :
    guterErfolg true (zeugnis 3 6 3) = true ∧ guterErfolg true (zeugnis 2 7 3) = false ∧ guterErfolg true (zeugnis 0 12 0) = true ∧
    guterErfolg true (⟨some .genuegend, none, false⟩ :: zeugnis 11 0 0) = false ∧ guterErfolg false (zeugnis 12 0 0) = false ∧
    guterErfolg true [] = false := by decide

/-- **Wer ausgezeichneten Erfolg hat, erfüllt immer auch die Bedingungen des guten Erfolgs.** -/
theorem ausgezeichnet_ist_gut (v : Bool) (z : List Fachnote) (h : ausgezeichnet v z = true) : guterErfolg v z = true := by
  simp only [ausgezeichnet, guterErfolg, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have := h.2
  omega

example : ausgezeichnet true (zeugnis 6 6 0) = true := by decide

/-- **Mittelschule:** Ein Fach nach dem niedrigeren Leistungsniveau schließt beide Feststellungen aus. **Berufsschule:** Im vertieften Fach zählt ein Dreier als Zweier. -/
theorem niveau_und_berufsschule :
    ausgezeichnet true (⟨some .sehrGut, some false, false⟩ :: zeugnis 11 0 0) = false ∧
    guterErfolg true (⟨some .sehrGut, some false, false⟩ :: zeugnis 11 0 0) = false ∧
    ausgezeichnet true (⟨some .sehrGut, some true, false⟩ :: zeugnis 11 0 0) = true ∧
    ausgezeichnet true [⟨some .befriedigend, none, true⟩, ⟨some .gut, none, true⟩] = true ∧
    ausgezeichnet true [⟨some .befriedigend, none, false⟩, ⟨some .gut, none, true⟩] = false ∧
    ausgezeichnet true [⟨some .gut, none, false⟩, ⟨some .gut, none, false⟩] = false := by decide

example : semestererfolg true (zeugnis 6 6 0) = (true, true) ∧ semestererfolg false (zeugnis 6 6 0) = (false, false) ∧
    semestererfolg true (zeugnis 3 6 3) = (false, true) := by decide

/-- **Wer die Frühwarnung bekommt:** bei Minderjährigen die Eltern, bei Volljährigen der Schüler selbst, an Berufsschulen auch der Lehrbetrieb. -/
theorem fruehwarnung_empfaenger :
    empfaenger .nichtGenuegendDroht .andere false = ⟨true, false, false⟩ ∧ empfaenger .nichtGenuegendDroht .andere true = ⟨false, true, false⟩ ∧
    empfaenger .nichtGenuegendDroht (.berufsschule (some 5)) false = ⟨true, false, true⟩ ∧
    empfaenger .verhalten (.berufsschule (some 7)) false = ⟨true, false, false⟩ ∧ empfaenger .verhalten (.berufsschule (some 8)) false = ⟨true, false, true⟩ ∧
    empfaenger .verhalten (.berufsschule none) true = ⟨false, true, true⟩ ∧ empfaenger .verhalten .andere false = ⟨true, false, false⟩ := by decide

example : schulnachricht .andere = true ∧ schulnachricht .vorschulstufe = false ∧ schulnachricht (.informationStattNoten true) = true ∧
    schulnachricht (.informationStattNoten false) = false ∧ schulnachricht .lehrgangsberufsschule = false ∧ schulnachricht .semestrierteOberstufe = false ∧
    schulnachricht .maturaklasseAhsGanzjaehrig = false ∧ jahreszeugnis .andere = .ja ∧ jahreszeugnis .maturaklasseAhsGanzjaehrig = .ja ∧
    jahreszeugnis .lehrgangsberufsschule = .ja ∧ jahreszeugnis .semestrierteOberstufe = .nein ∧ jahreszeugnis (.informationStattNoten false) = .nein ∧
    jahreszeugnis (.informationStattNoten true) = .ja ∧ jahreszeugnis .vorschulstufe = .ja := by decide

example : schulnachrichtBeiUnterbrechung true 50 25 = true ∧ schulnachrichtBeiUnterbrechung true 50 24 = false ∧
    schulnachrichtBeiUnterbrechung false 50 30 = false ∧ schulnachrichtBeiUnterbrechung true 50 50 = false := by decide

example : niveauRechtzeitigMitgeteilt ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ niveauRechtzeitigMitgeteilt ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    niveauRechtzeitigMitgeteilt ⟨2027, 4, 28⟩ ⟨2027, 5, 5⟩ = .ja ∧ niveauRechtzeitigMitgeteilt ⟨2027, 4, 29⟩ ⟨2027, 5, 7⟩ = .offen ∧
    niveauRechtzeitigMitgeteilt ⟨2027, 4, 29⟩ ⟨2027, 5, 8⟩ = .nein := by decide +kernel

example : bildungswegInformation 4 false false = true ∧ bildungswegInformation 4 false true = false ∧ bildungswegInformation 8 false false = true ∧
    bildungswegInformation 7 true false = true ∧ bildungswegInformation 7 false false = false ∧ bildungswegInformation 5 true false = false := by decide

/-- **Semestrierte Oberstufe:** Für das Schuljahr ab September 2028 muss die Schule bis 1. Februar 2028 entscheiden und einen genehmigten semestrierten Lehrplan haben. Aufheben kann sie die Semestrierung auch ohne ihn. -/
theorem semestrierung_bis_februar :
    Festlegung.wirksam ⟨false, true, true, ⟨2028, 2, 1⟩, 2028, true⟩ = .ja ∧ Festlegung.wirksam ⟨false, true, true, ⟨2028, 2, 2⟩, 2028, true⟩ = .nein ∧
    Festlegung.wirksam ⟨false, true, true, ⟨2028, 2, 1⟩, 2028, false⟩ = .nein ∧ Festlegung.wirksam ⟨false, true, true, ⟨2027, 2, 1⟩, 2027, false⟩ = .ja ∧
    Festlegung.wirksam ⟨false, true, true, ⟨2027, 7, 31⟩, 2028, false⟩ = .ja ∧ Festlegung.wirksam ⟨false, true, true, ⟨2027, 8, 1⟩, 2028, false⟩ = .nein ∧
    Festlegung.wirksam ⟨false, true, false, ⟨2027, 2, 1⟩, 2027, true⟩ = .nein ∧ Festlegung.wirksam ⟨false, false, true, ⟨2027, 2, 1⟩, 2027, true⟩ = .nein ∧
    [1, 2, 3].map (fun t => Festlegung.wirksam ⟨false, true, true, ⟨2026, 2, t⟩, 2026, false⟩) = [.ja, .offen, .nein] ∧
    Festlegung.wirksam ⟨true, true, true, ⟨2028, 2, 1⟩, 2028, false⟩ = .ja ∧ Festlegung.wirksam ⟨true, true, true, ⟨2028, 2, 2⟩, 2028, false⟩ = .nein := by decide +kernel

example : noteNachWiederholung false .befriedigend .genuegend = .befriedigend ∧ noteNachWiederholung false .genuegend .nichtGenuegend = .nichtGenuegend ∧
    noteNachWiederholung true .genuegend .nichtGenuegend = .genuegend ∧ noteNachWiederholung false .befriedigend .gut = .gut ∧
    noteNachWiederholung true .gut .gut = .gut ∧
    noteNachErneutemBesuch .genuegend .gut = .gut ∧ noteNachErneutemBesuch .gut .genuegend = .gut := by decide

example : noteFuerAusserordentliche true .ja = .nein ∧ noteFuerAusserordentliche false .ja = .ja ∧ noteFuerAusserordentliche true .nein = .ja := by decide

/-- **Noten für nicht schulpflichtige außerordentliche Schüler:** Beginnt der Besuch am 7. September 2026, ist der 7. November ein Samstag; der Antrag geht noch am Montag, 9. November. -/
theorem notenantrag_zwei_monate :
    notenantragRechtzeitig ⟨2026, 9, 7⟩ ⟨2026, 11, 9⟩ = .ja ∧ notenantragRechtzeitig ⟨2026, 9, 7⟩ ⟨2026, 11, 10⟩ = .nein ∧
    notenantragRechtzeitig ⟨2026, 9, 14⟩ ⟨2026, 11, 16⟩ = .ja ∧ notenantragRechtzeitig ⟨2026, 9, 14⟩ ⟨2026, 11, 17⟩ = .nein := by decide +kernel

end AustrianLawLean.SchUG.Zeugnisse
