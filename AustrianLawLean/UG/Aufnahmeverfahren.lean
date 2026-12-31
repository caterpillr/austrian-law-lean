import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UG.Studierende

/-!
# Zugangsregelungen: Aufnahme- und Auswahlverfahren (§§ 71a, 71b, 71d, 71e UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`).
§ 71a (`NOR40200476`), § 71b (`NOR40237380`), § 71d (`NOR40200479`), § 71e (`NOR40261580`). Die
gemeinsamen Regeln des § 71b Abs 7 und 9 gelten auch für § 71c (Modul `UG/Numerusclausus.lean`).

Zitate:
* **§ 71b Abs 4 Sätze 1 bis 3 UG (Auszug):** „… ist das Rektorat jeder Universität, an der das betreffende
  Studium eingerichtet ist, berechtigt, die Zulassung zu diesem Studium durch Verordnung entweder durch ein
  Aufnahmeverfahren vor der Zulassung oder durch die Auswahl der Studierenden bis längstens ein Semester nach der
  Zulassung zu regeln … Vor der Festlegung des Aufnahme- oder Auswahlverfahrens durch das Rektorat ist dem Senat
  die Möglichkeit zur Stellungnahme innerhalb von sechs Wochen zu geben. Die Festlegung durch das Rektorat hat
  bis spätestens 30. April zu erfolgen, um ab dem darauffolgenden Studienjahr wirksam zu werden.“
* **§ 71b Abs 6 Sätze 2 und 3 UG:** „Das Verfahren darf nur dann durchgeführt werden, wenn die Anzahl der
  registrierten Studienwerberinnen und -werber die in der Leistungsvereinbarung … festgelegte Anzahl an
  Studienplätzen … übersteigt. Bleibt die Anzahl der registrierten Studienwerberinnen und -werber unter der …
  Anzahl an Studienplätzen …, so sind diese registrierten Studienwerberinnen und -werber bei Vorliegen der
  allgemeinen Voraussetzungen gemäß § 63 jedenfalls zuzulassen.“
* **§ 71b Abs 7 Z 3 UG:** „rechtzeitige und kostenlose Zurverfügungstellung des Prüfungsstoffes auf der
  Homepage der Universität (bei Aufnahmeverfahren vor der Zulassung spätestens vier Monate vor dem
  Prüfungstermin, bei Auswahlverfahren nach der Zulassung spätestens zu Beginn des betreffenden Semesters)“
* **§ 71b Abs 9 Sätze 1 und 2 UG:** „Wird eine Studienwerberin oder ein Studienwerber nach Durchführung des
  Aufnahmeverfahrens nicht zum Studium zugelassen, so ist ihr oder ihm auf ihr oder sein Verlangen vom Rektorat
  ein diesbezüglicher Bescheid auszustellen. Die Studienwerberin oder der Studienwerber hat das Recht, gegen
  diesen Bescheid vor dem Bundesverwaltungsgericht Beschwerde zu führen.“
* **§ 71e Abs 4 und 5 UG:** „Abs. 1 bis 3 gelten nicht für jene Masterstudien, die als Voraussetzung für die
  Ausübung eines reglementierten Berufes zu absolvieren sind.“ und „Es ist sicherzustellen, dass die
  Absolvierung eines Bachelorstudiums an der jeweiligen Universität jedenfalls ohne weitere Voraussetzungen zur
  Zulassung zu mindestens einem fachlich in Frage kommenden Masterstudium … berechtigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Nach § 143 Abs 42 UG treten die §§ 71a bis 71d mit Ablauf des 31. Dezember 2027 außer Kraft. Die
heutige Fassung gilt für § 71b seit 1. Oktober 2021, für § 71e seit 1. Mai 2024 (ohne Ablaufdatum). Für
§ 71d gilt nach § 143 Abs 50 UG: Die Fassung 2018 trat zwar am 1. Mai 2018 in Kraft, ist aber erstmals für
Zulassungen zum Wintersemester 2019/20 anzuwenden; für das Wintersemester 2018/19 und das Sommersemester 2019
gilt die alte Fassung. Damit kein Tag, der noch zu einer Zulassung für 2018/19 gehören kann, eine Antwort
bekommt, rechnet das Modell § 71d erst ab 1. Oktober 2019. Außerhalb dieser Zeiträume antworten die Funktionen
mit Tag offen (auch die Frage, ob eine Festlegung ab einem Studienjahr wirkt, das erst nach dem Außerkrafttreten
beginnt); eine Verlängerung nach dem 31. Dezember 2027 kann durch Novelle kommen. Der Tag ist der Tag des
Verfahrens, der Festlegung oder der Entscheidung; bei den Kennzahlen des § 71d Abs 3 der Tag, für den die
Nachfrage beurteilt wird. Das Studienjahr 2027/28 reicht über Ende 2027 hinaus: eine Festlegung bis 30. April
2027 wirkt ab 1. Oktober 2027, die Ermächtigung endet aber am 31. Dezember 2027. § 143 Abs 92 UG enthält bis Ende 2027 weitere Ermächtigungen für einzelne Studienfelder an
einzelnen Universitäten (nicht modelliert).

## Rechtsprechung

* VfGH 27. 9. 2014, ECLI:AT:VFGH:2014:V5.2014 (Vorgängerrecht, § 124b UG), zur Auswertung des Medizintests
  getrennt nach Geschlecht für das Studienjahr 2012/13: nicht verfassungswidrig, als von vornherein begrenzte
  Übergangsregelung. Das berührt § 71b Abs 7 Z 2 (keine Diskriminierung nach Geschlecht). Über eine dauerhafte
  Auswertung nach Geschlecht sagt die Entscheidung nichts.
* BVwG 1. 8. 2024, ECLI:AT:BVWG:2024:W203.2292434.1.00, zum Bescheid nach § 71b Abs 9 (Beschwerde abgewiesen):
  Die Bewertung des Aufnahmetests unterliege nur einer »bloßen Exzesskontrolle, im Sinne des § 79 Abs. 1 UG«,
  anfechtbar bei einem schweren Mangel. Das betrifft den Prüfungsumfang, nicht den Anspruch auf den Bescheid.
* Gesichtet (Stand 31. Dezember 2026): 12 Treffer des BVwG zu »§ 71b« und »Aufnahmeverfahren«, 13 zu »§ 71c«,
  11 des VwGH zu »Aufnahmeverfahren« und Universitätsgesetz; im Wortlaut ausgewertet nur die hier und in
  `UG/Numerusclausus.lean` genannten, die anderen BVwG-Treffer nur nach Spruch und Auszügen, die übrigen
  VwGH-Treffer nur nach Normen. VfGH-Volltextsuche »§ 71b« und Universitätsgesetz: 0 Treffer (die Entscheidung
  V5/2014 betrifft § 124b).

## Spannungen

**Reine Wortlautfragen:**

* **Pharmazie (§ 71b Abs 1):** Die Tabelle heißt „Mindestanzahl“, bei Pharmazie steht „bis zu 1.370“. Das
  Modell gibt für Pharmazie eine Obergrenze aus, keine Mindestzahl.
* **Zeitpunkt nach dem 30. April:** Der Text sagt, wann die Festlegung erfolgen muss, um im nächsten
  Studienjahr zu wirken. Dass eine spätere Festlegung erst ein Jahr danach wirkt, ist Lesart des Modells.

## Befunde

* **Nur bei mehr Anmeldungen als Plätzen (`kein_verfahren_bei_wenigen`).**
* **Prüfungsstoff vier Monate vorher (`stoff_vier_monate`).**
* **Stichtag 30. April (`festlegung_bis_april`).**

## Annahmen

1. „Vier Monate vor dem Prüfungstermin“ wird vorwärts und rückwärts gerechnet; weichen die beiden Zählweisen ab,
   ist das Ergebnis offen.
2. Die sechs Wochen des Senats laufen ab der Zuleitung; läuft die Frist am Tag der Festlegung noch, hatte der Senat
   die Gelegenheit nicht, außer er hat schon Stellung genommen.
3. Die 200, 500 und 25 bzw. 50 Prozent des § 71d Abs 3 Z 2 meinen den neuen Stand nach zwei Studienjahren.

## Nicht modelliert

* @nicht-modelliert 20002128/p71a/t1: Zielbestimmung ohne Rechtsfolge.
* @nicht-modelliert 20002128/p71b/abs2: Aufteilung der Plätze in der Leistungsvereinbarung.
* @nicht-modelliert 20002128/p71b/abs3/satz1: Kriterien der Aufteilung, Ermessen.
* @nicht-modelliert 20002128/p71b/abs6/satz1: Gestaltungspflicht (Registrierung mit Frist der Verordnung); welche Folge fehlende Registrierung hat, sagt der Satz nicht.
* @nicht-modelliert 20002128/p71b/abs7/satz1: Einleitung der Aufzählung; die Vorgaben der Z 1 bis 5 sind einzeln behandelt.
* @nicht-modelliert 20002128/p71b/abs7/z1: Gestaltungsvorgabe (leistungsbezogene Kriterien).
* @nicht-modelliert 20002128/p71b/abs7/z5/satz3: Unterstützungsmaßnahmen „bei Bedarf“.
* @nicht-modelliert 20002128/p71b/abs7/s1/satz1: Verweis auf § 41 B-GlBG.
* @nicht-modelliert 20002128/p71b/abs7/s1/satz2: Ermächtigung, die Wiederholung in der Verordnung zu regeln.
* @nicht-modelliert 20002128/p71b/abs7/s1/satz3: Ausschluss des § 58 Abs 8.
* @nicht-modelliert 20002128/p71b/abs8: Abstimmungspflicht zwischen Einrichtungen „nach Möglichkeit“.
* @nicht-modelliert 20002128/p71b/abs9/satz3: Verweis auf § 46 Abs 2 (Verfahren vor dem Gericht).
* @nicht-modelliert 20002128/p71d/abs4/satz1: Nachweispflicht der Universität.
* @nicht-modelliert 20002128/p71d/abs4/satz2: Inhalt dieses Nachweises.
* @nicht-modelliert 20002128/p71d/abs4/satz3: Möglichkeit der Ministerin oder des Ministers, Lösungen zu erwirken.
* @nicht-modelliert 20002128/p71d/abs5: Die Umrechnung der gewichteten Indikatoren in Plätze steht in der Verordnung; die Gewichte allein ergeben keine Zahl.
* @nicht-modelliert 20002128/p71d/abs6: Festlegungen der Verordnung (Richtwerte, Definitionen).
* @nicht-modelliert 20002128/p71e/abs1/satz1: Feststellung der starken Nachfrage in der Leistungsvereinbarung; als Eingabe gerechnet.
* @nicht-modelliert 20002128/p71e/abs2/satz1: Kriterien der Feststellung, „insbesondere“.
* @nicht-modelliert 20002128/p71e/abs2/satz2: Vorlagepflicht der Universität.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71b, 71d, 71e UG | `kein_verfahren_bei_wenigen`, `stoff_vier_monate`, `festlegung_bis_april`, `ausser_kraft_offen`

namespace AustrianLawLean.UG.Aufnahmeverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.UG.Studierende (anspruchAbweichendeMethode)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-! ## Geltung -/

/-- Auf welcher Grundlage die Zulassung beschränkt wird. -/
inductive Regelung where
  /-- § 71b: österreichweit besonders stark nachgefragt. -/
  | stark71b
  /-- § 71c Abs 1: vom deutschen Numerus clausus betroffen. -/
  | numerusclausus71c
  /-- § 71c Abs 6: sonstige medizinische und veterinärmedizinische Studien. -/
  | sonstige71c6
  /-- § 71d: an einer Universität besonders stark nachgefragt. -/
  | universitaet71d
  /-- § 71e: an einer Universität besonders stark nachgefragte Masterstudien. -/
  | master71e
  deriving DecidableEq, Repr

/-- § 143 Abs 42: Gilt die heutige Fassung der Regelung an diesem Tag? §§ 71a bis 71d enden mit dem
    31. Dezember 2027. -/
def gilt (r : Regelung) (tag : Datum) : Bool :=
  match r with
  | .stark71b => Datum.le ⟨2021, 10, 1⟩ tag && Datum.le tag ⟨2027, 12, 31⟩
  | .numerusclausus71c | .sonstige71c6 => Datum.le ⟨2025, 11, 1⟩ tag && Datum.le tag ⟨2027, 12, 31⟩
  | .universitaet71d => Datum.le ⟨2019, 10, 1⟩ tag && Datum.le tag ⟨2027, 12, 31⟩
  | .master71e => Datum.le ⟨2024, 5, 1⟩ tag

/-- § 71b Abs 6: Gilt er für diese Regelung? Für §§ 71b, 71d (Abs 7) und 71e (Abs 3); § 71c verweist nicht
    darauf. -/
def abs6Gilt : Regelung → Bool
  | .numerusclausus71c | .sonstige71c6 => false
  | _ => true

/-! ## Mindestzahlen (§ 71b Abs 1 bis 3) -/

/-- Die Studienfelder der Tabelle. -/
inductive Studienfeld where
  | architektur
  | biologie
  | erziehungswissenschaft
  | fremdsprachen
  | informatik
  | wirtschaft
  | pharmazie
  | publizistik
  | recht
  deriving DecidableEq, Repr

/-- Eine gesetzliche Platzzahl und was sie bedeutet. -/
inductive Platzzahl where
  /-- Zahl der Tabelle ohne Zusatz. -/
  | anzahl (n : Nat)
  | mindestens (n : Nat)
  | hoechstens (n : Nat)
  deriving DecidableEq, Repr

/-- § 71b Abs 1: Österreichweite Zahl der Studienplätze für Anfängerinnen und Anfänger pro Studienjahr.
    `ausgenommen` heißt: Studium an einer der drei Kunstuniversitäten (Architektur) oder mit eigener
    Zugangsregelung nach § 124b (2015) oder § 71c (Biologie); für die anderen Felder ohne Bedeutung.
    * @key 20002128/p71b/abs1 -/
def studienplaetze (tag : Datum) (ausgenommen : Bool) (f : Studienfeld) : Option Platzzahl :=
  if !gilt .stark71b tag then none
  else match f with
    | .architektur => if ausgenommen then none else some (.mindestens 2020)
    | .biologie => if ausgenommen then none else some (.mindestens 3700)
    | .erziehungswissenschaft => some (.mindestens 1460)
    | .fremdsprachen => some (.mindestens 3020)
    | .informatik => some (.mindestens 2800)
    | .wirtschaft => some (.mindestens 10630)
    | .pharmazie => some (.hoechstens 1370)
    | .publizistik => some (.mindestens 1530)
    | .recht => some (.mindestens 4300)

/-- § 71b Abs 3 Satz 2: Liegt die österreichweit verteilte Zahl innerhalb der Abweichung von 20 Prozent von der
    Mindestzahl?
    * @key 20002128/p71b/abs3/satz2 -/
def abweichungInnerhalbZwanzigProzent (mindestzahl verteilt : Nat) : Bool :=
  decide (4 * mindestzahl ≤ 5 * verteilt ∧ 5 * verteilt ≤ 6 * mindestzahl)

/-! ## Verordnung: Art, Senat, Zeitpunkt -/

/-- Bis zu wie vielen Semestern nach der Zulassung darf ausgewählt werden? Beim deutschen Numerus clausus zwei,
    sonst eines. -/
def maxSemester : Regelung → Nat
  | .numerusclausus71c => 2
  | _ => 1

/-- § 71b Abs 4 Satz 1 und die Parallelstellen: Liegt die Auswahl nach der Zulassung noch im erlaubten
    Zeitraum? Später ist sie nicht erlaubt.
    * @key 20002128/p71b/abs4/satz1
    * @key 20002128/p71b/abs5/satz1
    * @key 20002128/p71d/abs1/satz1
    * @key 20002128/p71d/abs2/satz1 -/
def auswahlZeitpunkt (r : Regelung) (tag : Datum) (semesterNachZulassung : Nat) : Wertung :=
  if gilt r tag && decide (maxSemester r < semesterNachZulassung) then .nein else .offen

/-- § 71b Abs 4 Satz 2 und die Parallelstellen: Hatte der Senat die Gelegenheit zur Stellungnahme binnen sechs
    Wochen, bevor das Rektorat festlegt? `nein`, wenn er noch nicht geantwortet hat und die Frist am Tag der
    Festlegung noch läuft. § 71c Abs 6 nennt keine Stellungnahme des Senats; dort bleibt es offen.
    * @key 20002128/p71b/abs4/satz2
    * @key 20002128/p71b/abs5/satz2
    * @key 20002128/p71d/abs1/satz2
    * @key 20002128/p71d/abs2/satz2
    * @key 20002128/p71e/abs1/satz3
    * @key 20002128/p71c/abs1/satz2 -/
def senatGelegenheit (r : Regelung) (zugeleitet festgelegt : Datum) (stellungnahmeEingegangen : Bool) : Wertung :=
  if !gilt r festgelegt || r == .sonstige71c6 || Datum.lt festgelegt zugeleitet then .offen
  else if stellungnahmeEingegangen then .ja
  else Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (zugeleitet.plusTage 42) festgelegt)

/-- § 71b Abs 4 Satz 3 und die Parallelstellen: Wirkt eine Festlegung schon ab dem Studienjahr, das im Herbst
    `jahr` beginnt? Sie muss bis 30. April `jahr` erfolgt sein. Gilt die Ermächtigung am Tag der Festlegung oder am
    1. Oktober `jahr` nicht, ist das Ergebnis offen. § 71c nennt keinen solchen Stichtag, auch dort bleibt es
    offen. Ob die Festlegung über das Außerkrafttreten hinaus gilt, sagt diese Funktion nicht.
    * @key 20002128/p71b/abs4/satz3
    * @key 20002128/p71b/abs5/satz3
    * @key 20002128/p71d/abs1/satz3
    * @key 20002128/p71d/abs2/satz3
    * @key 20002128/p71e/abs1/satz4 -/
def wirksamAbStudienjahr (r : Regelung) (festgelegt : Datum) (jahr : Nat) : Wertung :=
  if !gilt r festgelegt || !gilt r ⟨jahr, 10, 1⟩ || r == .numerusclausus71c || r == .sonstige71c6 then .offen
  else if festgelegt.jahr < jahr then .ja
  else if jahr < festgelegt.jahr then .nein
  else rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 30⟩ festgelegt

/-! ## Verfahren (§ 71b Abs 6 und 7) -/

/-- § 71b Abs 6 Satz 2: Darf das Verfahren durchgeführt werden? Nur bei mehr registrierten Bewerbungen als
    Plätzen; dass es durchgeführt werden darf, folgt aus dieser Voraussetzung allein nicht.
    * @key 20002128/p71b/abs6/satz2
    * @key 20002128/p71d/abs7
    * @key 20002128/p71e/abs3 -/
def verfahrenDurchfuehrbar (r : Regelung) (tag : Datum) (registrierte plaetze : Nat) : Wertung :=
  if gilt r tag && abs6Gilt r && decide (registrierte ≤ plaetze) then .nein else .offen

/-- § 71b Abs 6 Satz 3: Bleiben die Registrierungen unter der Zahl der Plätze, sind alle Registrierten mit den
    Voraussetzungen des § 63 jedenfalls zuzulassen.
    * @key 20002128/p71b/abs6/satz3 -/
def jedenfallsZuzulassen (r : Regelung) (tag : Datum) (registriert : Bool) (registrierte plaetze : Nat)
    (voraussetzungen63 : Wertung) : Wertung :=
  if gilt r tag && abs6Gilt r && registriert && decide (registrierte < plaetze) && voraussetzungen63 == .ja then .ja else .offen

/-- § 71b Abs 6 Satz 4: Bleiben die Registrierungen unter der Zahl der Plätze (Satz 3), sind „darüber hinaus“ bis
    zu dieser Zahl auch die zuzulassen, die schon an einer anderen Universität für ein entsprechendes Studium
    registriert sind. `registrierte` ist die Zahl der an dieser Universität Registrierten, `belegtePlaetze` die
    Zahl der bereits vergebenen Plätze.
    * @key 20002128/p71b/abs6/satz4 -/
def anderswoRegistrierteZuzulassen (r : Regelung) (tag : Datum) (andereRegistriert : Bool)
    (registrierte belegtePlaetze plaetze : Nat) (voraussetzungen63 : Wertung) : Wertung :=
  if gilt r tag && abs6Gilt r && andereRegistriert && decide (registrierte < plaetze) &&
      decide (belegtePlaetze < plaetze) && voraussetzungen63 == .ja then .ja
  else .offen

/-- Aufnahmeverfahren vor oder Auswahlverfahren nach der Zulassung. -/
inductive Verfahren where
  | aufnahmeVorZulassung
  | auswahlNachZulassung
  deriving DecidableEq, Repr

/-- § 71b Abs 7 Z 3: Wurde der Prüfungsstoff rechtzeitig und kostenlos bereitgestellt? `bezugstag` ist der
    Prüfungstermin (Aufnahmeverfahren) oder der Semesterbeginn (Auswahlverfahren); `veroeffentlicht` ist der Tag,
    an dem der Prüfungsstoff auf der Homepage der Universität steht.
    * @key 20002128/p71b/abs7/z3
    * @key 20002128/p71c/abs4/satz1
    * @key 20002128/p71c/abs6/satz2 -/
def pruefungsstoffRechtzeitig (r : Regelung) (tag : Datum) (verfahren : Verfahren)
    (veroeffentlicht bezugstag : Datum) (kostenlos : Bool) : Wertung :=
  if !gilt r tag then .offen
  else if !kostenlos then .nein
  else match verfahren with
    | .auswahlNachZulassung => .ofBool (Datum.le veroeffentlicht bezugstag)
    | .aufnahmeVorZulassung =>
      let vor := Datum.le (veroeffentlicht.plusMonate 4) bezugstag
      let zurueck := Datum.le veroeffentlicht (monateZurueck bezugstag 4)
      if vor && zurueck then .ja else if !vor && !zurueck then .nein else .offen

/-- § 71b Abs 7 Z 2: Führt das Verfahren zu keiner Diskriminierung nach Geschlecht oder sozialer Herkunft?
    Andere Merkmale prüft diese Ziffer nicht.
    * @key 20002128/p71b/abs7/z2 -/
def keineVerboteneDiskriminierung (r : Regelung) (tag : Datum) (geschlecht sozialeHerkunft : Wertung) : Wertung :=
  if !gilt r tag then .offen else Wertung.und (Wertung.nicht geschlecht) (Wertung.nicht sozialeHerkunft)

/-- § 71b Abs 7 Z 4: Verstößt die Stufung gegen die Vorgaben? Bei §§ 71b, 71d, 71e muss das Verfahren mehrstufig
    sein, Mündliches darf nicht am Anfang stehen und nicht allein entscheiden. Für § 71c gilt Z 4 nicht.
    * @key 20002128/p71b/abs7/z4/satz1
    * @key 20002128/p71b/abs7/z4/satz2
    * @key 20002128/p71b/abs7/z4/satz3 -/
def stufungZulaessig (r : Regelung) (tag : Datum) (mehrstufig muendlichAmBeginn muendlichAlleinEntscheidend : Bool) :
    Wertung :=
  if !gilt r tag || r == .numerusclausus71c || r == .sonstige71c6 then .offen
  else if !mehrstufig || muendlichAmBeginn || muendlichAlleinEntscheidend then .nein
  else .offen

/-- § 71b Abs 7 Z 5: Recht, im Verfahren eine abweichende Prüfungsmethode zu beantragen und durch das
    Ausbildungsziel begrenzt; dieselbe Rechnung wie § 59 Abs 1 Z 12.
    * @key 20002128/p71b/abs7/z5/satz1
    * @key 20002128/p71b/abs7/z5/satz2 -/
def abweichendeMethodeImVerfahren (r : Regelung) (tag : Datum) (behinderung : Bool)
    (unmoeglich zielErreichbar : Wertung) : Wertung :=
  if gilt r tag then anspruchAbweichendeMethode behinderung unmoeglich zielErreichbar else .offen

/-- § 71b Abs 9 Sätze 1 und 2: Wer nach einem Aufnahmeverfahren nicht zugelassen wird, erhält auf Verlangen einen
    Bescheid, gegen den die Beschwerde an das Bundesverwaltungsgericht möglich ist. Gemeint ist das
    Aufnahmeverfahren nach §§ 71b bis 71e, nicht eine Eignungsprüfung (künstlerisch, sportlich, Lehramt).
    * @key 20002128/p71b/abs9/satz1
    * @key 20002128/p71b/abs9/satz2 -/
def bescheidAufVerlangen (r : Regelung) (tag : Datum) (verfahrenDurchgefuehrt zugelassen verlangt : Bool) :
    Wertung :=
  if gilt r tag && verfahrenDurchgefuehrt && !zugelassen && verlangt then .ja else .offen

/-! ## Universität (§ 71d) und Master (§ 71e) -/

/-- § 71d Abs 3 Z 1: Betreuungsrelation (Fünfjahresschnitt, in Hundertsteln) über dem 1,75-Fachen des Richtwerts
    und österreichweit mehr als 500 prüfungsaktive Studien im Schnitt.
    * @key 20002128/p71d/abs3/z1 -/
def nachfrageZ1 (tag : Datum) (relationHundertstel richtwertHundertstel pruefungsaktive : Nat) : Wertung :=
  if !gilt .universitaet71d tag then .offen
  else .ofBool (decide (175 * richtwertHundertstel < 100 * relationHundertstel ∧ 500 < pruefungsaktive))

/-- § 71d Abs 3 Z 2: Anfängerinnen und Anfänger in zwei Studienjahren um mehr als 50 Prozent und auf mehr als 200,
    prüfungsaktive Studien um mehr als 25 Prozent und auf mehr als 500 gestiegen. Aus Null gibt es keinen
    Prozentsatz.
    * @key 20002128/p71d/abs3/z2 -/
def nachfrageZ2 (tag : Datum) (anfaengerAlt anfaengerNeu aktiveAlt aktiveNeu : Nat) : Wertung :=
  if !gilt .universitaet71d tag || anfaengerAlt = 0 || aktiveAlt = 0 then .offen
  else .ofBool (decide (3 * anfaengerAlt < 2 * anfaengerNeu ∧ 200 < anfaengerNeu ∧
    5 * aktiveAlt < 4 * aktiveNeu ∧ 500 < aktiveNeu))

/-- § 71d Abs 3: Ist das Studium besonders stark nachgefragt? Eine der beiden Ziffern genügt; ihre Tage setzen die
    Geltung schon voraus.
    * @key 20002128/p71d/abs3/satz1 -/
def besondersStarkNachgefragt (z1 z2 : Wertung) : Wertung := Wertung.oder z1 z2

/-- § 71e Abs 1 Satz 2 und Abs 4: Greift die Ermächtigung, ein Masterstudium zu beschränken? Nicht bei
    Studien, die Voraussetzung für einen reglementierten Beruf sind; sonst, wenn die Leistungsvereinbarung die
    starke Nachfrage feststellt.
    * @key 20002128/p71e/abs1/satz2
    * @key 20002128/p71e/abs4 -/
def masterBeschraenkbar (tag : Datum) (reglementierterBeruf inLeistungsvereinbarungFestgestellt : Bool) : Wertung :=
  if !gilt .master71e tag then .offen
  else if reglementierterBeruf then .nein
  else if inLeistungsvereinbarungFestgestellt then .ja else .offen

/-- § 71e Abs 5: Ist nach dem Bachelorabschluss an dieser Universität mindestens ein fachlich in Frage kommender
    Master dort ohne weitere Voraussetzungen zugänglich? Welcher, sagt das Gesetz nicht.
    * @key 20002128/p71e/abs5 -/
def einMasterSichergestellt (tag : Datum) (bachelorDieserUniversitaet abgeschlossen : Bool) : Wertung :=
  if gilt .master71e tag && bachelorDieserUniversitaet && abgeschlossen then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Höchstens so viele Anmeldungen wie Plätze: kein Verfahren. -/
theorem kein_verfahren_bei_wenigen :
    verfahrenDurchfuehrbar .stark71b ⟨2027, 7, 1⟩ 300 300 = .nein ∧
      verfahrenDurchfuehrbar .stark71b ⟨2027, 7, 1⟩ 301 300 = .offen := by decide +kernel

/-- Der Stoff muss vier Monate vor dem Test veröffentlicht sein. -/
theorem stoff_vier_monate :
    pruefungsstoffRechtzeitig .stark71b ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ true = .ja ∧
      pruefungsstoffRechtzeitig .stark71b ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 3, 2⟩ ⟨2027, 7, 1⟩ true = .nein ∧
      pruefungsstoffRechtzeitig .stark71b ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ false = .nein := by
  decide +kernel

/-- Bis 30. April festgelegt wirkt es im selben Herbst, danach nicht (30. April 2027 ist ein Freitag). -/
theorem festlegung_bis_april :
    wirksamAbStudienjahr .stark71b ⟨2027, 4, 30⟩ 2027 = .ja ∧ wirksamAbStudienjahr .stark71b ⟨2027, 5, 1⟩ 2027 = .nein ∧
      wirksamAbStudienjahr .stark71b ⟨2026, 5, 1⟩ 2027 = .ja ∧ wirksamAbStudienjahr .stark71b ⟨2027, 1, 5⟩ 2026 = .nein ∧
      wirksamAbStudienjahr .stark71b ⟨2027, 5, 1⟩ 2028 = .offen := by
  decide +kernel

/-- 2028 gibt das Modell zu § 71b keine Zahl mehr. -/
theorem ausser_kraft_offen :
    studienplaetze ⟨2027, 12, 31⟩ false .recht = some (.mindestens 4300) ∧
      studienplaetze ⟨2028, 1, 1⟩ false .recht = none := by decide +kernel

example : wirksamAbStudienjahr .stark71b ⟨2022, 4, 30⟩ 2022 = .ja ∧
    wirksamAbStudienjahr .stark71b ⟨2022, 5, 1⟩ 2022 = .offen ∧ wirksamAbStudienjahr .stark71b ⟨2022, 5, 3⟩ 2022 = .nein ∧
    wirksamAbStudienjahr .stark71b ⟨2021, 9, 30⟩ 2022 = .offen ∧ wirksamAbStudienjahr .master71e ⟨2027, 5, 1⟩ 2028 = .ja ∧
    wirksamAbStudienjahr .numerusclausus71c ⟨2027, 5, 3⟩ 2027 = .offen ∧
    wirksamAbStudienjahr .sonstige71c6 ⟨2027, 5, 3⟩ 2027 = .offen ∧
    wirksamAbStudienjahr .universitaet71d ⟨2027, 5, 3⟩ 2027 = .nein := by
  decide +kernel

example : gilt .stark71b ⟨2021, 10, 1⟩ = true ∧ gilt .stark71b ⟨2021, 9, 30⟩ = false ∧
    gilt .stark71b ⟨2027, 12, 31⟩ = true ∧ gilt .stark71b ⟨2028, 1, 1⟩ = false ∧
    gilt .numerusclausus71c ⟨2025, 11, 1⟩ = true ∧ gilt .numerusclausus71c ⟨2025, 10, 31⟩ = false ∧
    gilt .numerusclausus71c ⟨2028, 1, 1⟩ = false ∧ gilt .sonstige71c6 ⟨2027, 12, 31⟩ = true ∧
    gilt .universitaet71d ⟨2019, 10, 1⟩ = true ∧ gilt .universitaet71d ⟨2019, 9, 30⟩ = false ∧
    gilt .universitaet71d ⟨2028, 1, 1⟩ = false ∧ gilt .master71e ⟨2024, 5, 1⟩ = true ∧
    gilt .master71e ⟨2024, 4, 30⟩ = false ∧ gilt .master71e ⟨2030, 1, 1⟩ = true := by decide +kernel

example : studienplaetze ⟨2027, 3, 1⟩ false .architektur = some (.mindestens 2020) ∧
    studienplaetze ⟨2027, 3, 1⟩ true .architektur = none ∧
    studienplaetze ⟨2027, 3, 1⟩ false .biologie = some (.mindestens 3700) ∧
    studienplaetze ⟨2027, 3, 1⟩ true .biologie = none ∧
    studienplaetze ⟨2027, 3, 1⟩ false .erziehungswissenschaft = some (.mindestens 1460) ∧
    studienplaetze ⟨2027, 3, 1⟩ false .fremdsprachen = some (.mindestens 3020) ∧
    studienplaetze ⟨2027, 3, 1⟩ false .informatik = some (.mindestens 2800) ∧
    studienplaetze ⟨2027, 3, 1⟩ false .wirtschaft = some (.mindestens 10630) ∧
    studienplaetze ⟨2027, 3, 1⟩ false .pharmazie = some (.hoechstens 1370) ∧
    studienplaetze ⟨2027, 3, 1⟩ false .publizistik = some (.mindestens 1530) := by decide +kernel

example : abweichungInnerhalbZwanzigProzent 1000 800 = true ∧ abweichungInnerhalbZwanzigProzent 1000 799 = false ∧
    abweichungInnerhalbZwanzigProzent 1000 1200 = true ∧ abweichungInnerhalbZwanzigProzent 1000 1201 = false := by
  decide

example : auswahlZeitpunkt .stark71b ⟨2027, 3, 1⟩ 1 = .offen ∧ auswahlZeitpunkt .stark71b ⟨2027, 3, 1⟩ 2 = .nein ∧
    auswahlZeitpunkt .numerusclausus71c ⟨2027, 3, 1⟩ 2 = .offen ∧
    auswahlZeitpunkt .numerusclausus71c ⟨2027, 3, 1⟩ 3 = .nein ∧
    auswahlZeitpunkt .sonstige71c6 ⟨2027, 3, 1⟩ 2 = .nein ∧ auswahlZeitpunkt .stark71b ⟨2028, 3, 1⟩ 2 = .offen := by
  decide +kernel

example : senatGelegenheit .stark71b ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ false = .nein ∧
    senatGelegenheit .stark71b ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ false = .ja ∧
    senatGelegenheit .stark71b ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ true = .ja ∧
    senatGelegenheit .stark71b ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ true = .offen ∧
    senatGelegenheit .stark71b ⟨2027, 1, 2⟩ ⟨2027, 2, 15⟩ false = .offen ∧
    senatGelegenheit .stark71b ⟨2028, 1, 4⟩ ⟨2028, 1, 11⟩ true = .offen ∧
    senatGelegenheit .numerusclausus71c ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ true = .ja ∧
    senatGelegenheit .sonstige71c6 ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ true = .offen := by decide +kernel

example : abs6Gilt .stark71b = true ∧ abs6Gilt .universitaet71d = true ∧ abs6Gilt .master71e = true ∧
    abs6Gilt .numerusclausus71c = false ∧ abs6Gilt .sonstige71c6 = false := by decide

example : verfahrenDurchfuehrbar .numerusclausus71c ⟨2027, 3, 1⟩ 5 5 = .offen ∧
    jedenfallsZuzulassen .numerusclausus71c ⟨2027, 3, 1⟩ true 299 300 .ja = .offen ∧
    anderswoRegistrierteZuzulassen .sonstige71c6 ⟨2027, 3, 1⟩ true 1 1 300 .ja = .offen := by decide +kernel

example : verfahrenDurchfuehrbar .master71e ⟨2027, 3, 1⟩ 5 5 = .nein ∧
    verfahrenDurchfuehrbar .stark71b ⟨2028, 3, 1⟩ 5 5 = .offen := by decide +kernel

example : jedenfallsZuzulassen .stark71b ⟨2027, 3, 1⟩ true 299 300 .ja = .ja ∧
    jedenfallsZuzulassen .stark71b ⟨2027, 3, 1⟩ true 300 300 .ja = .offen ∧
    jedenfallsZuzulassen .stark71b ⟨2027, 3, 1⟩ false 299 300 .ja = .offen ∧
    jedenfallsZuzulassen .stark71b ⟨2027, 3, 1⟩ true 299 300 .offen = .offen ∧
    jedenfallsZuzulassen .stark71b ⟨2028, 3, 1⟩ true 299 300 .ja = .offen := by decide +kernel

example : anderswoRegistrierteZuzulassen .stark71b ⟨2027, 3, 1⟩ true 299 299 300 .ja = .ja ∧
    anderswoRegistrierteZuzulassen .stark71b ⟨2027, 3, 1⟩ true 300 299 300 .ja = .offen ∧
    anderswoRegistrierteZuzulassen .stark71b ⟨2027, 3, 1⟩ true 299 300 300 .ja = .offen ∧
    anderswoRegistrierteZuzulassen .stark71b ⟨2027, 3, 1⟩ false 200 200 300 .ja = .offen ∧
    anderswoRegistrierteZuzulassen .stark71b ⟨2027, 3, 1⟩ true 200 200 300 .nein = .offen ∧
    anderswoRegistrierteZuzulassen .stark71b ⟨2028, 3, 1⟩ true 200 200 300 .ja = .offen := by decide +kernel

example : pruefungsstoffRechtzeitig .stark71b ⟨2027, 10, 1⟩ .auswahlNachZulassung ⟨2027, 10, 1⟩ ⟨2027, 10, 1⟩ true = .ja ∧
    pruefungsstoffRechtzeitig .stark71b ⟨2027, 10, 1⟩ .auswahlNachZulassung ⟨2027, 10, 2⟩ ⟨2027, 10, 1⟩ true = .nein ∧
    pruefungsstoffRechtzeitig .stark71b ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 10, 31⟩ ⟨2028, 2, 29⟩ true = .offen ∧
    pruefungsstoffRechtzeitig .stark71b ⟨2028, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ false = .offen := by
  decide +kernel

example : keineVerboteneDiskriminierung .stark71b ⟨2027, 3, 1⟩ .nein .nein = .ja ∧
    keineVerboteneDiskriminierung .stark71b ⟨2027, 3, 1⟩ .ja .nein = .nein ∧
    keineVerboteneDiskriminierung .stark71b ⟨2027, 3, 1⟩ .nein .ja = .nein ∧
    keineVerboteneDiskriminierung .stark71b ⟨2027, 3, 1⟩ .nein .offen = .offen ∧
    keineVerboteneDiskriminierung .stark71b ⟨2028, 3, 1⟩ .nein .nein = .offen := by decide +kernel

example : stufungZulaessig .stark71b ⟨2027, 3, 1⟩ true false false = .offen ∧
    stufungZulaessig .stark71b ⟨2027, 3, 1⟩ false false false = .nein ∧
    stufungZulaessig .stark71b ⟨2027, 3, 1⟩ true true false = .nein ∧
    stufungZulaessig .stark71b ⟨2027, 3, 1⟩ true false true = .nein ∧
    stufungZulaessig .numerusclausus71c ⟨2027, 3, 1⟩ false true true = .offen ∧
    stufungZulaessig .sonstige71c6 ⟨2027, 3, 1⟩ false true true = .offen ∧
    stufungZulaessig .stark71b ⟨2028, 3, 1⟩ false true true = .offen := by decide +kernel

example : abweichendeMethodeImVerfahren .stark71b ⟨2027, 3, 1⟩ true .ja .ja = .ja ∧
    abweichendeMethodeImVerfahren .stark71b ⟨2027, 3, 1⟩ false .ja .ja = .nein ∧
    abweichendeMethodeImVerfahren .stark71b ⟨2027, 3, 1⟩ true .ja .nein = .nein ∧
    abweichendeMethodeImVerfahren .stark71b ⟨2028, 3, 1⟩ true .ja .ja = .offen := by decide +kernel

example : bescheidAufVerlangen .numerusclausus71c ⟨2027, 9, 1⟩ true false true = .ja ∧
    bescheidAufVerlangen .numerusclausus71c ⟨2027, 9, 1⟩ true true true = .offen ∧
    bescheidAufVerlangen .numerusclausus71c ⟨2027, 9, 1⟩ true false false = .offen ∧
    bescheidAufVerlangen .numerusclausus71c ⟨2027, 9, 1⟩ false false true = .offen ∧
    bescheidAufVerlangen .numerusclausus71c ⟨2028, 9, 1⟩ true false true = .offen := by decide +kernel

example : nachfrageZ1 ⟨2027, 3, 1⟩ 3501 2000 501 = .ja ∧ nachfrageZ1 ⟨2027, 3, 1⟩ 3500 2000 501 = .nein ∧
    nachfrageZ1 ⟨2027, 3, 1⟩ 3501 2000 500 = .nein ∧ nachfrageZ1 ⟨2028, 3, 1⟩ 3501 2000 501 = .offen := by
  decide +kernel

example : nachfrageZ2 ⟨2027, 3, 1⟩ 100 201 400 501 = .ja ∧ nachfrageZ2 ⟨2027, 3, 1⟩ 150 225 400 501 = .nein ∧
    nachfrageZ2 ⟨2027, 3, 1⟩ 100 200 400 501 = .nein ∧ nachfrageZ2 ⟨2027, 3, 1⟩ 100 201 400 500 = .nein ∧
    nachfrageZ2 ⟨2027, 3, 1⟩ 100 201 401 501 = .nein ∧ nachfrageZ2 ⟨2027, 3, 1⟩ 0 201 400 501 = .offen ∧
    nachfrageZ2 ⟨2027, 3, 1⟩ 100 201 0 501 = .offen ∧ nachfrageZ2 ⟨2028, 3, 1⟩ 100 201 400 501 = .offen := by
  decide +kernel

example : besondersStarkNachgefragt .ja .nein = .ja ∧ besondersStarkNachgefragt .nein .ja = .ja ∧
    besondersStarkNachgefragt .nein .nein = .nein ∧ besondersStarkNachgefragt .nein .offen = .offen := by decide

example : masterBeschraenkbar ⟨2027, 3, 1⟩ false true = .ja ∧ masterBeschraenkbar ⟨2027, 3, 1⟩ true true = .nein ∧
    masterBeschraenkbar ⟨2027, 3, 1⟩ false false = .offen ∧ masterBeschraenkbar ⟨2024, 5, 1⟩ false true = .ja ∧
    masterBeschraenkbar ⟨2024, 4, 30⟩ false true = .offen := by decide +kernel

example : einMasterSichergestellt ⟨2027, 3, 1⟩ true true = .ja ∧
    einMasterSichergestellt ⟨2027, 3, 1⟩ false true = .offen ∧
    einMasterSichergestellt ⟨2027, 3, 1⟩ true false = .offen ∧
    einMasterSichergestellt ⟨2024, 4, 30⟩ true true = .offen := by decide +kernel

example : gilt .universitaet71d ⟨2027, 12, 31⟩ = true ∧
    studienplaetze ⟨2022, 3, 1⟩ false .recht = some (.mindestens 4300) ∧
    senatGelegenheit .stark71b ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ false = .nein ∧
    senatGelegenheit .stark71b ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true = .ja := by decide +kernel

example : nachfrageZ2 ⟨2027, 3, 1⟩ 200 310 400 501 = .ja ∧ nachfrageZ2 ⟨2027, 3, 1⟩ 100 201 300 500 = .nein ∧
    nachfrageZ2 ⟨2027, 3, 1⟩ 100 201 480 600 = .nein := by decide +kernel

example : wirksamAbStudienjahr .stark71b ⟨2021, 10, 1⟩ 2021 = .nein := by decide +kernel

end AustrianLawLean.UG.Aufnahmeverfahren
