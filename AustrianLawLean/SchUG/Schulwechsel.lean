import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Von einer Schule in die andere: Mittelschule, Gymnasium, berufsbildende Schulen (§§ 28 bis 31 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 28 (`NOR40275513`), § 29 (`NOR40245005`), § 30 (`NOR40230637`), § 30a (`NOR40235398`), § 31 (`NOR40067435`).

Ab 1. August 2027 gilt § 30a neu (`NOR40275511`, hier ohne Änderung in der Sache).

Welche Noten das Gymnasium selbst verlangt, rechnen `SchOG.Zugang` und `SchOG.Uebertritt`.

* **Nach der Volksschule:** Das Zeugnis der vierten Klasse darf kein „Nicht genügend“ enthalten. Wer die Klasse wiederholt, darf eines haben, wenn das Fach davor mindestens „Befriedigend“ war.
* **Nach der achten Schulstufe:** Ein „Nicht genügend“ in Latein, in der zweiten lebenden Fremdsprache oder in Geometrischem Zeichnen schadet nicht.
* **Wechsel mitten in der Schulzeit:** Aus Fächern, die an der neuen Schule schon unterrichtet wurden und die der Schüler nicht hatte, ist eine Aufnahmsprüfung nötig. Wer sie nicht besteht, darf sie wiederholen.
* **Polytechnische Schule:** Der Wechsel aus einer mittleren oder höheren Schule ist während des Schuljahres nur bis 31. Dezember möglich.
* **Von der Fachschule in die höhere Lehranstalt:** schon nach dem ersten Semester, wenn alle zählenden Noten mindestens „Befriedigend“ sind.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). § 28: beim VwGH je drei Treffer, beim BVwG fünf. § 29: beim VwGH je einer, beim BVwG einer. §§ 30, 30a und 31: keiner. Beim VfGH zu keinem.

* **VwGH 2011/10/0173, 27. 3. 2014** (`ECLI:AT:VWGH:2014:2011100173.X01`): Bei Kindern mit sonderpädagogischem Förderbedarf entfallen die Voraussetzungen des § 28 Abs 1 nur bei einer Aufnahme auf Grund des § 8a Abs 1 des Schulpflichtgesetzes. Nach dem zweiten Rechtssatz (`ECLI:AT:VWGH:2014:2011100173.X02`) kommt es darauf an, »ob der sonderpädagogische Förderbedarf in der angestrebten Schule gedeckt werden kann«.
* **VwGH Ra 2022/10/0092, 20. 1. 2026** (`ECLI:AT:VWGH:2026:RA2022100092.L01`): Für die Externistenprüfung kann der Abschluss der achten Schulstufe »nur durch das Zeugnis einer in § 28 Abs. 3 bis 5 angeführten Schule erbracht werden«.

## Zweifel

* **Nicht beurteiltes Fach (§ 29 Abs 2):** Das Gesetz spricht nur vom „Nicht genügend“. Fehlt in einem zählenden Fach die Note, ist der Übertritt in die höhere Stufe `offen`.
* **Zwei „Nicht genügend“ beim Wiederholen (§ 29 Abs 2):** Eines darf der Schüler haben, wenn das Fach vor der Wiederholung mindestens „Befriedigend“ war. Ob das auch gilt, wenn ein weiteres „Nicht genügend“ den Übertritt ohnehin nicht hindert oder eine Note fehlt, ist `offen`.
* **Besuchte Freigegenstände (§ 29 Abs 5):** Nur § 29 Abs 5b und § 31 Abs 1 stellen sie Pflichtgegenständen gleich. Ob ein besuchter Freigegenstand sonst die Aufnahmsprüfung erspart, ist `offen`.
* **Fristen an freien Tagen (§ 29 Abs 5a und 8, § 30 Abs 2):** Ob § 74 Abs 4 hier den nächsten Werktag gibt, ist `offen`.
* **Beginn der zwei Monate (§ 29 Abs 5a):** Das Gesetz nennt den Beginn nicht. Annahme: der Tag der nicht bestandenen Prüfung.
* **Ausgleichsprüfung wiederholen (§ 30 Abs 3):** Das Gesetz erlaubt es, wenn es noch keine Semesterprüfung im Fach gab. Für den anderen Fall sagt es nichts: `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p28/abs1/satz2: Weitere Voraussetzungen des Gymnasiums; das rechnet `SchOG.Zugang`.
* @nicht-modelliert 10009600/p28/abs4: Zeugnisse von Sonderschulen mit Lehrplan der Mittelschule zählen wie deren Zeugnisse.
* @nicht-modelliert 10009600/p28/abs5: Eine Prüfung über häuslichen Unterricht zählt wie ein Zeugnis.
* @nicht-modelliert 10009600/p29/abs1: Welche Wechsel § 29 regelt.
* @nicht-modelliert 10009600/p29/abs2/satz3: Einstufung beim Wechsel vom Gymnasium in die Mittelschule.
* @nicht-modelliert 10009600/p29/abs2a: Semestrierte Oberstufe: Aufsteigen nach § 25 Abs 10, Semesterprüfungen nach § 23a.
* @nicht-modelliert 10009600/p29/abs4: Für eine niedrigere Stufe gilt die freiwillige Wiederholung sinngemäß; siehe `SchUG.Wiederholen`.
* @nicht-modelliert 10009600/p29/abs5/satz2: Aufschub der Aufnahmsprüfung aus rücksichtswürdigen Gründen.
* @nicht-modelliert 10009600/p29/abs5/satz4: Entfall der Prüfung durch gute Mitarbeit.
* @nicht-modelliert 10009600/p29/abs5/satz5: Wer das feststellt.
* @nicht-modelliert 10009600/p29/abs5/satz6: Darauf gibt es keinen Anspruch.
* @nicht-modelliert 10009600/p29/abs5c: Wechsel von der Mittelschule ins Gymnasium; das rechnet `SchOG.Uebertritt`.
* @nicht-modelliert 10009600/p29/abs6: Verordnung über den Übertritt.
* @nicht-modelliert 10009600/p29/abs7: Die Schulbehörde bestimmt die Stufe beim Wechsel in die Sonderschule oder zurück.
* @nicht-modelliert 10009600/p30/abs2/satz2: Teilnahme am Unterricht der höheren Stufe bis zur Ausgleichsprüfung.
* @nicht-modelliert 10009600/p30/abs3/satz2: Prüfer.
* @nicht-modelliert 10009600/p30/abs1: An der neuen Schule gelten die Regeln der ganzjährigen Oberstufe.
* @nicht-modelliert 10009600/p30/abs4: Termine in der letzten Schulstufe; die Ausgleichsprüfung ist dort `offen`.
* @nicht-modelliert 10009600/p30/abs5: Leistungen bei einem Wechsel während des Jahres.
* @nicht-modelliert 10009600/p30/abs6: Prüfungen aus der Zeit vor der Novelle 2021.
* @nicht-modelliert 10009600/p30a/abs1: An der neuen Schule gelten die Regeln der semestrierten Oberstufe.
* @nicht-modelliert 10009600/p30a/abs3: Wechsel während des Schuljahres.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 28 bis 31 SchUG: Aufnahme nach der Volksschule und nach der 8. Schulstufe, Übertritt in eine andere Schulart, Aufnahmsprüfung, Wechsel mit semestrierter Oberstufe | `latein_schadet_nicht`, `uebertritt_hoehere_stufe`, `aufnahmspruefung_faecher`, `poly_bis_jahresende`, `fachschule_nach_einem_semester`

namespace AustrianLawLean.SchUG.Schulwechsel

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende
open AustrianLawLean.SchUG.Aufsteigen

/-! ### Nach der Volksschule und nach der 8. Schulstufe (§ 28) -/

/-- § 28 Abs 1 Satz 1 und Abs 6: Ist eine Schulstufe mit diesem Zeugnis erfolgreich abgeschlossen? Eine Zustimmung der Klassenkonferenz hilft hier nicht. Beim Wiederholen schadet ein „Nicht genügend“ nicht, wenn das Fach davor mindestens „Befriedigend“ war.
    * @key 10009600/p28/abs1/satz1
    * @key 10009600/p28/abs6 -/
def abgeschlossen (wiederholt : Bool) (z : Zeugnis) : Bool :=
  (alleBeurteilt z && decide (anzahlNG z = 0)) || abs1Satz3 ⟨.grundschule, wiederholt, false, .keiner⟩ z

/-- Eine Aufnahme nach der 4. Klasse Volksschule. -/
structure NachVolksschule where
  /-- Mittelschule, sonst Gymnasium. -/
  inMittelschule : Bool
  wiederholt : Bool
  zeugnis : Zeugnis
  /-- Aufnahme eines Kindes mit sonderpädagogischem Förderbedarf auf Grund des § 8a Abs 1 des Schulpflichtgesetzes. -/
  aufnahmeMitFoerderbedarf : Bool
  /-- Abs 2: Das Kind ist wegen Deutsch außerordentlicher Schüler, und die Schulkonferenz stellt fest, dass die Mittelschule besser ist. -/
  schulkonferenzBeiDeutschfoerderung : Wertung
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Reicht der Abschluss der Volksschule für die Aufnahme? Das Gymnasium verlangt nach § 40 Abs 1 des Schulorganisationsgesetzes noch mehr.
    * @key 10009600/p28/abs1/satz3
    * @key 10009600/p28/abs2 -/
def NachVolksschule.abschlussReicht (a : NachVolksschule) : Wertung :=
  if a.aufnahmeMitFoerderbedarf || abgeschlossen a.wiederholt a.zeugnis then .ja
  else und (ofBool a.inMittelschule) a.schulkonferenzBeiDeutschfoerderung

/-- Fächer, die § 28 Abs 3 Z 1 unterscheidet. -/
inductive Fachart where
  | gewoehnlich
  /-- Latein oder zweite lebende Fremdsprache. -/
  | lateinOderZweiteFremdsprache
  | geometrischesZeichnen
  /-- Zusätzliches Pflichtfach, das die Schule selbst eingeführt hat. -/
  | schulautonomZusaetzlich
  /-- Besonderes Pflichtfach an einer Schule mit musischem oder sportlichem Schwerpunkt. -/
  | besondererSchwerpunkt
  deriving DecidableEq, Repr

/-- Womit der Schüler den Abschluss der 8. Schulstufe nachweist. -/
inductive Nachweis8 where
  /-- Z 1: Zeugnis der 8. Stufe der Volksschule, der 4. Klasse Mittelschule oder der 4. oder 5. Klasse Gymnasium. -/
  | jahreszeugnis (wiederholt : Bool) (faecher : List (Fachart × Pflichtgegenstand))
  /-- Z 2: Schule im Ausland. `deutschNachgewiesen`: positiver Abschluss in Deutsch im Zeugnis oder durch Externistenprüfung. -/
  | ausland (schuljahre : Nat) (erfolgreich deutschNachgewiesen : Bool)
  /-- Schlusssatz: 7. Schulstufe, danach die Polytechnische Schule. -/
  | polytechnischNachSiebter (siebteErfolgreich polyErfolgreich : Bool)
  /-- Mit sonderpädagogischem Förderbedarf in die einjährige Fachschule für wirtschaftliche Berufe. -/
  | foerderbedarfEinjaehrigeFachschule
  deriving DecidableEq, Repr

/-- § 28 Abs 3 und 6: Ist die 8. Schulstufe erfolgreich abgeschlossen, sodass der Schüler in die erste Stufe einer mittleren oder höheren Schule kann?
    * @key 10009600/p28/abs3/satz1
    * @key 10009600/p28/abs3/z1
    * @key 10009600/p28/abs3/z2
    * @key 10009600/p28/abs3/s1
    * @key 10009600/p28/abs6 -/
def Nachweis8.reicht : Nachweis8 → Bool
  | .jahreszeugnis wiederholt faecher => abgeschlossen wiederholt ((faecher.filter (·.1 == .gewoehnlich)).map (·.2))
  | .ausland schuljahre erfolgreich deutschNachgewiesen => decide (8 ≤ schuljahre) && erfolgreich && deutschNachgewiesen
  | .polytechnischNachSiebter siebteErfolgreich polyErfolgreich => siebteErfolgreich && polyErfolgreich
  | .foerderbedarfEinjaehrigeFachschule => true

/-! ### Übertritt in eine andere Schulart (§ 29) -/

/-- Ein Pflichtgegenstand im Jahreszeugnis, gesehen von der neuen Schule. -/
structure Wechselfach where
  /-- `none`: nicht beurteilt. -/
  note : Option Note
  /-- In den vorigen Stufen der neuen Schulart steht das Fach im Lehrplan. -/
  anNeuerSchuleVorgesehen : Bool
  /-- „Nicht genügend“ nach dem höheren Leistungsniveau. -/
  hoeheresNiveau : Bool
  /-- Eine Wiederholungsprüfung nach § 23 Abs 2 oder 3 ist bestanden. -/
  pruefungBestanden : Bool
  vorWiederholungMindestensBefriedigend : Bool
  deriving DecidableEq, Repr

/-- Hindert dieses Fach den Übertritt in die höhere Stufe? Ohne Note ist es offen. -/
def Wechselfach.hindert (f : Wechselfach) : Wertung :=
  if !f.anNeuerSchuleVorgesehen || f.pruefungBestanden then .nein
  else match f.note with
    | none => .offen
    | some n => ofBool (n == .nichtGenuegend && !f.hoeheresNiveau)

/-- § 25 Abs 1 Satz 3 beim Übertritt: Der Schüler hat die Stufe wiederholt, alle Fächer sind beurteilt, das einzige „Nicht genügend“ war vor der Wiederholung mindestens „Befriedigend“. -/
def ausnahmeBeimWiederholen (wiederholt : Bool) (fs : List Wechselfach) : Bool :=
  wiederholt && fs.all (·.note.isSome) &&
    match fs.filter (fun f => f.note == some .nichtGenuegend) with
    | [f] => f.vorWiederholungMindestensBefriedigend
    | _ => false

/-- § 29 Abs 2: Erlauben die Noten den Wechsel in eine höhere Stufe einer anderen Schulart? Kein Fach, das an der neuen Schule schon vorkam, darf „Nicht genügend“ sein. Beim Wechsel in die Allgemeine Sonderschule gilt diese Bedingung nicht. Eine Aufnahmsprüfung nach Abs 5 kommt dazu (`aufnahmspruefungNoetig`). Für die 11. und höhere Stufen mit semestrierter Oberstufe gilt Abs 2a, nicht diese Funktion.
    * @key 10009600/p29/abs2/satz1
    * @key 10009600/p29/abs2/satz2 -/
def notenFuerHoehereStufe (inAllgemeineSonderschule wiederholt : Bool) (fs : List Wechselfach) : Wertung :=
  let ohneAusnahme := (fs.map fun f => nicht f.hindert).foldr und .ja
  let hindernde := fs.filter fun f => f.hindert == .ja
  if inAllgemeineSonderschule || ausnahmeBeimWiederholen wiederholt fs then .ja
  else if wiederholt && hindernde.length == 1 && hindernde.all (·.vorWiederholungMindestensBefriedigend) then .offen
  else ohneAusnahme

/-- § 29 Abs 3: Ist die Voraussetzung für den Wechsel in die gleiche Stufe einer anderen Schulart erfüllt? Ja, wenn er die Stufe mit diesem Zeugnis wiederholen dürfte: weil er nicht aufsteigen darf, oder freiwillig (`freiwillig`: Ergebnis von `SchUG.Wiederholen`, auch für die semestrierte Oberstufe). Eine Aufnahmsprüfung nach Abs 5 kommt dazu.
    * @key 10009600/p29/abs3/satz1
    * @key 10009600/p29/abs3/satz2 -/
def voraussetzungGleicheStufe (w : Wiederholung) (freiwillig : Wertung) : Wertung :=
  match w with
  | .darfWiederholen => .ja
  | .verbotenHoechstdauer => .nein
  | .nichtErforderlich => freiwillig
  | .ausserhalbDesModells => .offen

/-- Wie der Schüler ein Fach bisher besucht hat. -/
inductive Besuch where
  | pflichtgegenstand
  | freigegenstand
  | garNicht
  deriving DecidableEq, Repr

/-- Ein Fach, das in den vorigen Stufen der neuen Schule Pflichtgegenstand war. -/
structure Aufnahmefach where
  bisher : Besuch
  /-- Der Schüler hatte das Fach in annähernd gleichem Umfang. -/
  umfangAnnaehernd : Bool
  /-- Werkerziehung, einschließlich Technisches und Textiles Werken. -/
  werken : Bool
  deriving DecidableEq, Repr

/-- Die Art des Wechsels, soweit sie für die Aufnahmsprüfung zählt. -/
inductive Wechselart where
  | allgemein
  /-- § 29 Abs 5b: in eine andere Form des Gymnasiums oder in einen anderen Schwerpunkt der Mittelschule. `werkenKommtNochVor`: Ein Fach aus der Werkerziehung ist in einer höheren Stufe der neuen Form Pflicht. -/
  | andereFormOderSchwerpunkt (werkenKommtNochVor : Bool)
  /-- § 31 Abs 1: von der berufsbildenden mittleren Schule in die nächste Stufe einer vergleichbaren höheren. -/
  | mittlereInHoehere
  deriving DecidableEq, Repr

/-- § 29 Abs 5 und 5b, § 31 Abs 1: Ist aus diesem Fach grundsätzlich eine Aufnahmsprüfung nötig? Bei guter Mitarbeit kann sie entfallen (Abs 5 Satz 4). Ein besuchter Freigegenstand genügt sicher bei den beiden besonderen Wechseln, sonst ist es offen.
    * @key 10009600/p29/abs5/satz1
    * @key 10009600/p29/abs5b
    * @key 10009600/p31/abs1 -/
def aufnahmspruefungNoetig (w : Wechselart) (f : Aufnahmefach) : Wertung :=
  if f.werken && w == .andereFormOderSchwerpunkt false then .nein
  else if !f.umfangAnnaehernd then .ja
  else match f.bisher with
    | .garNicht => .ja
    | .pflichtgegenstand => .nein
    | .freigegenstand => if w = .allgemein then .offen else .nein

/-- § 29 Abs 5 Satz 3: So viele halbe Unterrichtsjahre darf eine aufgeschobene Aufnahmsprüfung höchstens warten: eines je nachzuholender Schulstufe.
    * @key 10009600/p29/abs5/satz3 -/
def aufschubErlaubt (nachzuholendeStufen halbeUnterrichtsjahre : Nat) : Bool := decide (halbeUnterrichtsjahre ≤ nachzuholendeStufen)

/-- § 29 Abs 5a: Liegt die Wiederholung der nicht bestandenen Aufnahmsprüfung in der Frist? Der Schulleiter muss den Schüler innerhalb von zwei Monaten zulassen. Annahme: Sie laufen ab dem Tag der nicht bestandenen Prüfung.
    * @key 10009600/p29/abs5a/satz1
    * @key 10009600/p29/abs5a/satz2 -/
def wiederholungInDerFrist (nichtBestandenAm termin : Datum) : Wertung :=
  (Rueckwaertsfrist.mitOderOhneVerlaengerung (nichtBestandenAm.plusMonate 2).toTag).rechtzeitig termin.toTag

/-- § 29 Abs 8: Ist an diesem Tag der Wechsel aus einer mittleren oder höheren Schule in die Polytechnische Schule im laufenden Schuljahr noch möglich? Geprüft ist nur der Tag. `beginnjahr`: das Jahr, in dem das Schuljahr begonnen hat.
    * @key 10009600/p29/abs8 -/
def polytechnischeNochMoeglich (beginnjahr : Nat) (tag : Datum) : Wertung :=
  (Rueckwaertsfrist.mitOderOhneVerlaengerung (Datum.toTag ⟨beginnjahr, 12, 31⟩)).rechtzeitig tag.toTag

/-! ### Wechsel mit semestrierter Oberstufe (§§ 30 und 30a) -/

/-- § 30 Abs 2 Satz 1: Liegt die Ausgleichsprüfung an der neuen Schule in der Frist? Geprüft ist nur der Tag. Der Schüler muss außerdem aus der semestrierten Oberstufe kommen und dort zur Semesterprüfung berechtigt gewesen sein. Bis 30. November des Jahres, in dem der Schüler gewechselt hat. `letzteStufe`: Er wechselt während der letzten Schulstufe; dann gilt der eigene Termin des Abs 4 und das Ergebnis ist offen.
    * @key 10009600/p30/abs2/satz1 -/
def ausgleichspruefungRechtzeitig (letzteStufe : Bool) (wechsel pruefung : Datum) : Wertung :=
  if letzteStufe then .offen else (Rueckwaertsfrist.mitOderOhneVerlaengerung (Datum.toTag ⟨wechsel.jahr, 11, 30⟩)).rechtzeitig pruefung.toTag

/-- § 30 Abs 3 Satz 1: Darf der Schüler die Ausgleichsprüfung einmal wiederholen? Ja, wenn er im Fach noch keine Semesterprüfung hatte. Sonst sagt der Absatz nichts.
    * @key 10009600/p30/abs3/satz1 -/
def ausgleichspruefungWiederholen (schonSemesterpruefung : Bool) : Wertung := if schonSemesterpruefung then .offen else .ja

/-- Was ein Fach in der Semesterprüfung umfasst. -/
inductive Stoff where
  | ganzesSchuljahr
  | zweitesSemester
  deriving DecidableEq, Repr

/-- § 30a Abs 2: Wechselt der Schüler am Ende des Jahres in eine Schule mit semestrierter Oberstufe, macht er in jedem negativen Fach eine Semesterprüfung. Je Fach: War es auch in der Schulnachricht negativ, geht sie über das ganze Jahr. Das gilt bei höchstens zwei negativen Fächern; `none`: Für mehr sagt § 30a nichts.
    * @key 10009600/p30a/abs2/satz1
    * @key 10009600/p30a/abs2/satz2 -/
def semesterpruefungen (auchInDerSchulnachrichtNegativ : List Bool) : Option (List Stoff) :=
  if auchInDerSchulnachrichtNegativ.length ≤ 2 then
    some (auchInDerSchulnachrichtNegativ.map fun b => if b then .ganzesSchuljahr else .zweitesSemester)
  else none

/-! ### Von der mittleren in die höhere berufsbildende Schule (§ 31 Abs 2) -/

/-- Fächer in der Schulnachricht der berufsbildenden mittleren Schule. -/
inductive Fachgruppe where
  | allgemeinbildend
  | bewegungUndSport
  | fachtheoretisch
  /-- Praktischer Unterricht. -/
  | fachpraktisch
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Ist der Wechsel in die vergleichbare höhere Schule schon nach dem ersten Semester der ersten Stufe möglich? Alle allgemeinbildenden und fachtheoretischen Noten müssen mindestens „Befriedigend“ sein, Sport und Praxis zählen nicht. `umfangEntspricht`: Die Fächer sind annähernd gleich umfangreich; ein besuchter Freigegenstand kann ein fehlendes Pflichtfach ersetzen.
    * @key 10009600/p31/abs2/satz1
    * @key 10009600/p31/abs2/satz2 -/
def nachErstemSemester (noten : List (Fachgruppe × Note)) (umfangEntspricht : Wertung) : Wertung :=
  und (ofBool (noten.all fun p => p.1 == .bewegungUndSport || p.1 == .fachpraktisch || decide (p.2.wert ≤ 3))) umfangEntspricht

/-! ### Sätze -/

/-- **Nach der Volksschule:** Ein Fünfer verhindert die Aufnahme in Mittelschule und Gymnasium. Beim Wiederholen schadet er nicht, wenn das Fach davor mindestens „Befriedigend“ war. Die Schulkonferenz kann bei Deutschförderung nur in die Mittelschule helfen. -/
theorem nach_der_volksschule :
    (⟨true, false, lauterGenuegend, false, .nein⟩ : NachVolksschule).abschlussReicht = .ja ∧
    (⟨true, false, einFuenfer, false, .nein⟩ : NachVolksschule).abschlussReicht = .nein ∧
    (⟨false, true, [{ pg "Deutsch" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }], false, .nein⟩ : NachVolksschule).abschlussReicht = .ja ∧
    (⟨false, false, [{ pg "Deutsch" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }], false, .nein⟩ : NachVolksschule).abschlussReicht = .nein ∧
    (⟨true, false, einFuenfer, false, .ja⟩ : NachVolksschule).abschlussReicht = .ja ∧
    (⟨false, false, einFuenfer, false, .ja⟩ : NachVolksschule).abschlussReicht = .nein ∧
    (⟨false, false, einFuenfer, true, .nein⟩ : NachVolksschule).abschlussReicht = .ja ∧
    (⟨true, false, [⟨"Deutsch", none, false, true, false, false⟩], false, .nein⟩ : NachVolksschule).abschlussReicht = .nein := by decide

/-- **Nach der 8. Schulstufe:** Ein Fünfer in Latein oder Geometrischem Zeichnen schadet nicht, einer in Mathematik schon. Mit einem Zeugnis aus dem Ausland braucht es acht Schuljahre und einen Nachweis in Deutsch. -/
theorem latein_schadet_nicht :
    (Nachweis8.jahreszeugnis false [(.gewoehnlich, pg "Mathematik" .genuegend), (.lateinOderZweiteFremdsprache, pg "Latein" .nichtGenuegend),
      (.geometrischesZeichnen, pg "Geometrisches Zeichnen" .nichtGenuegend), (.schulautonomZusaetzlich, pg "Informatik" .nichtGenuegend),
      (.besondererSchwerpunkt, pg "Chor" .nichtGenuegend)]).reicht = true ∧
    (Nachweis8.jahreszeugnis false [(.gewoehnlich, pg "Mathematik" .nichtGenuegend), (.lateinOderZweiteFremdsprache, pg "Latein" .gut)]).reicht = false ∧
    (Nachweis8.jahreszeugnis true [(.gewoehnlich, { pg "Mathematik" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true })]).reicht = true ∧
    (Nachweis8.ausland 8 true true).reicht = true ∧ (Nachweis8.ausland 7 true true).reicht = false ∧ (Nachweis8.ausland 8 true false).reicht = false ∧
    (Nachweis8.ausland 9 false true).reicht = false ∧ (Nachweis8.polytechnischNachSiebter true true).reicht = true ∧
    (Nachweis8.polytechnischNachSiebter true false).reicht = false ∧ (Nachweis8.polytechnischNachSiebter false true).reicht = false ∧
    Nachweis8.foerderbedarfEinjaehrigeFachschule.reicht = true := by decide

/-- Beispiel: ein Fünfer in einem Fach, das es an der neuen Schule auch schon gab. -/
def beispielHindernd : Wechselfach := ⟨some .nichtGenuegend, true, false, false, false⟩

/-- **Übertritt in eine höhere Stufe:** Ein Fünfer schadet nicht, wenn es das Fach an der neuen Schule bisher nicht gab, die Prüfung bestanden ist oder er im höheren Leistungsniveau steht. -/
theorem uebertritt_hoehere_stufe :
    notenFuerHoehereStufe false false [beispielHindernd] = .nein ∧ notenFuerHoehereStufe false false [{ beispielHindernd with anNeuerSchuleVorgesehen := false }] = .ja ∧
    notenFuerHoehereStufe false false [{ beispielHindernd with hoeheresNiveau := true }] = .ja ∧ notenFuerHoehereStufe false false [{ beispielHindernd with pruefungBestanden := true }] = .ja ∧
    notenFuerHoehereStufe true false [beispielHindernd] = .ja ∧ notenFuerHoehereStufe false false [{ beispielHindernd with note := some .genuegend }] = .ja ∧
    notenFuerHoehereStufe false false [{ beispielHindernd with note := none }] = .offen ∧ notenFuerHoehereStufe false false [{ beispielHindernd with note := none }, beispielHindernd] = .nein ∧
    notenFuerHoehereStufe false true [{ beispielHindernd with vorWiederholungMindestensBefriedigend := true }, { beispielHindernd with note := some .gut }] = .ja ∧
    notenFuerHoehereStufe false true [beispielHindernd] = .nein ∧ notenFuerHoehereStufe false false [{ beispielHindernd with vorWiederholungMindestensBefriedigend := true }] = .nein ∧
    notenFuerHoehereStufe false true [{ beispielHindernd with vorWiederholungMindestensBefriedigend := true }, { beispielHindernd with note := none }] = .offen ∧
    notenFuerHoehereStufe false true [{ beispielHindernd with vorWiederholungMindestensBefriedigend := true }, { beispielHindernd with anNeuerSchuleVorgesehen := false }] = .offen ∧
    notenFuerHoehereStufe false true [beispielHindernd, { beispielHindernd with anNeuerSchuleVorgesehen := false }] = .nein ∧ notenFuerHoehereStufe false true [{ beispielHindernd with note := some .gut }, { beispielHindernd with note := some .gut }] = .ja ∧
    notenFuerHoehereStufe false true [{ beispielHindernd with vorWiederholungMindestensBefriedigend := true }, { beispielHindernd with vorWiederholungMindestensBefriedigend := true }] = .nein := by decide

example : voraussetzungGleicheStufe .darfWiederholen .nein = .ja ∧ voraussetzungGleicheStufe .verbotenHoechstdauer .ja = .nein ∧ voraussetzungGleicheStufe .nichtErforderlich .ja = .ja ∧
    voraussetzungGleicheStufe .nichtErforderlich .nein = .nein ∧ voraussetzungGleicheStufe .ausserhalbDesModells .ja = .offen := by decide

/-- Beispiel, fünf Fächer der neuen Schule: Mathematik gehabt, Latein nie, Informatik als Freigegenstand, Werken nie, Englisch viel weniger Stunden. -/
def beispielFaecher : List Aufnahmefach :=
  [⟨.pflichtgegenstand, true, false⟩, ⟨.garNicht, true, false⟩, ⟨.freigegenstand, true, false⟩, ⟨.garNicht, false, true⟩, ⟨.pflichtgegenstand, false, false⟩]

/-- **Aufnahmsprüfung:** nur aus Fächern, die der Schüler nicht oder viel kürzer hatte. Bei einem Wechsel innerhalb des Gymnasiums oder von der mittleren in die höhere berufsbildende Schule genügt auch der Freigegenstand, sonst ist das offen. -/
theorem aufnahmspruefung_faecher :
    beispielFaecher.map (aufnahmspruefungNoetig .allgemein) = [.nein, .ja, .offen, .ja, .ja] ∧
    beispielFaecher.map (aufnahmspruefungNoetig (.andereFormOderSchwerpunkt false)) = [.nein, .ja, .nein, .nein, .ja] ∧
    beispielFaecher.map (aufnahmspruefungNoetig (.andereFormOderSchwerpunkt true)) = [.nein, .ja, .nein, .ja, .ja] ∧
    beispielFaecher.map (aufnahmspruefungNoetig .mittlereInHoehere) = [.nein, .ja, .nein, .ja, .ja] := by decide

example : aufschubErlaubt 2 2 = true ∧ aufschubErlaubt 2 3 = false := by decide

/-- **Zweiter Versuch:** Nach einer am 10. September 2027 nicht bestandenen Aufnahmsprüfung muss die Wiederholung bis 10. November möglich sein. Endet die Frist an einem Sonntag, ist der Montag offen. -/
theorem aufnahmspruefung_wiederholen :
    wiederholungInDerFrist ⟨2027, 9, 10⟩ ⟨2027, 11, 10⟩ = .ja ∧ wiederholungInDerFrist ⟨2027, 9, 10⟩ ⟨2027, 11, 11⟩ = .nein ∧
    wiederholungInDerFrist ⟨2027, 9, 14⟩ ⟨2027, 11, 15⟩ = .offen ∧ wiederholungInDerFrist ⟨2027, 9, 14⟩ ⟨2027, 11, 16⟩ = .nein := by decide +kernel

/-- **In die Polytechnische Schule** kann man im Schuljahr 2027/28 bis Freitag, 31. Dezember 2027, wechseln. Im Jahr 2028 ist der 31. Dezember ein Sonntag; der 2. Jänner 2029 ist offen. -/
theorem poly_bis_jahresende :
    polytechnischeNochMoeglich 2027 ⟨2027, 12, 31⟩ = .ja ∧ polytechnischeNochMoeglich 2027 ⟨2028, 1, 3⟩ = .nein ∧
    polytechnischeNochMoeglich 2028 ⟨2029, 1, 2⟩ = .offen ∧ polytechnischeNochMoeglich 2028 ⟨2029, 1, 3⟩ = .nein := by decide +kernel

/-- **Ausgleichsprüfung:** bis 30. November. Wiederholen darf man sie einmal, wenn es an der alten Schule noch keine Semesterprüfung im Fach gab. -/
theorem ausgleichspruefung_bis_november :
    ausgleichspruefungRechtzeitig false ⟨2027, 9, 6⟩ ⟨2027, 11, 30⟩ = .ja ∧ ausgleichspruefungRechtzeitig false ⟨2027, 9, 6⟩ ⟨2027, 12, 1⟩ = .nein ∧
    ausgleichspruefungRechtzeitig false ⟨2030, 9, 2⟩ ⟨2030, 12, 2⟩ = .offen ∧ ausgleichspruefungRechtzeitig false ⟨2030, 9, 2⟩ ⟨2030, 12, 3⟩ = .nein ∧
    ausgleichspruefungRechtzeitig true ⟨2027, 11, 3⟩ ⟨2028, 3, 1⟩ = .offen ∧ ausgleichspruefungWiederholen false = .ja ∧ ausgleichspruefungWiederholen true = .offen := by decide +kernel

example : semesterpruefungen [true, false] = some [.ganzesSchuljahr, .zweitesSemester] ∧ semesterpruefungen [true, true, true] = none ∧ semesterpruefungen [] = some [] := by decide

/-- **Von der Fachschule in die höhere Lehranstalt nach einem Semester:** Ein Vierer in Englisch oder in einem fachtheoretischen Fach verhindert es, einer in Sport oder in der Werkstätte nicht. -/
theorem fachschule_nach_einem_semester :
    nachErstemSemester [(.allgemeinbildend, .befriedigend), (.fachtheoretisch, .befriedigend), (.bewegungUndSport, .genuegend), (.fachpraktisch, .genuegend)] .ja = .ja ∧
    nachErstemSemester [(.allgemeinbildend, .genuegend)] .ja = .nein ∧ nachErstemSemester [(.fachtheoretisch, .genuegend)] .ja = .nein ∧
    nachErstemSemester [(.allgemeinbildend, .gut)] .nein = .nein := by decide

end AustrianLawLean.SchUG.Schulwechsel
