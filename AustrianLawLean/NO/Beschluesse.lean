import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Notare: Beschlüsse von Kollegium und Kammer (§§ 125b, 126, 135 bis 137 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 125b (`NOR40244403`) seit 1. Juli 2022, § 126 (`NOR40015786`), § 135 (`NOR40244405`) seit 1. Juli 2022, § 136 (`NOR40015796`), § 137 (`NOR40156011`).
Die Funktionen antworten ab 1. Juli 2022; davor `none`.

Zitate:
* **§ 125b NO:**
  * § 125b Abs 1 Satz 1: „Beschlussfassungen der Notariatskollegien in dringlichen Angelegenheiten nach § 125 Abs. 2 Z 4 und Abs. 4 Z 1 bis 4 und 7 sowie § 125a NO können über Anordnung des Präsidenten der Notariatskammer auch durch schriftliche Abstimmung erfolgen.“
  * § 125b Abs 1 Satz 2: „Zu einem in schriftlicher Abstimmung herbeigeführten Beschluss ist die Beteiligung zumindest der Hälfte aller Stimmberechtigten und die einfache Mehrheit aller gültigen Stimmen erforderlich.“
  * § 125b Abs 2 Satz 1: „Kann auch durch ein Vorgehen nach Abs. 1 eine Beschlussfassung der Notariatskollegien in angemessener Zeit nicht bewerkstelligt werden, so kann der Präsident der Notariatskammer eine Beschlussfassung durch die Notariatskammer anordnen.“
  * § 125b Abs 2 Satz 2: „Die Mitglieder des Notariatskollegiums sind davon und dem Ergebnis der Beschlussfassung umgehend zu informieren.“
* **§ 126 NO:**
  * § 126 Abs 1 Satz 1: „Die Versammlung der Notarengruppe und die gemeinsame Versammlung beider Gruppen beruft der Präsident der Notariatskammer oder die Notariatskammer ein.“
  * § 126 Abs 1 Satz 2: „In diesen Versammlungen führt der Präsident den Vorsitz.“
  * § 126 Abs 2 Satz 1: „Die Kandidatengruppe wählt aus den von ihr in die Kammer entsendeten Mitgliedern den Vorsitzenden dieser Gruppe.“
  * § 126 Abs 2 Satz 2: „Die erste Versammlung der Kandidatengruppe hat der Präsident der Notariatskammer einzuberufen.“
  * § 126 Abs 2 Satz 3: „Die folgenden Versammlungen beruft das zum Vorsitzenden der Kandidatengruppe gewählte Kammermitglied oder die Notariatskammer ein.“
  * § 126 Abs 3 Satz 1: „Versammlungen des Kollegiums und der Gruppen sind nach Bedarf einzuberufen.“
  * § 126 Abs 3 Satz 2: „Binnen Monatsfrist muß eine Versammlung einberufen werden, wenn ein Drittel der Mitglieder es verlangt oder die Notariatskammer es beschließt.“
  * § 126 Abs 3 Satz 3: „Zur Beschlußfähigkeit ist die Anwesenheit wenigstens eines Drittels der Mitglieder erforderlich.“
  * § 126 Abs 4 Satz 1: „Die Versammlungen fassen ihre Beschlüsse mit der Mehrheit der abgegebenen Stimmen.“
  * § 126 Abs 4 Satz 2: „Der Vorsitzende ist stimmberechtigt, bei Stimmengleichheit gibt seine Stimme den Ausschlag.“
  * § 126 Abs 4 Satz 3: „Für die Abberufung des Präsidenten ist eine Mehrheit von zwei Dritteln der in geheimer Wahl mit Stimmzetteln abgegebenen Stimmen erforderlich.“
  * § 126 Abs 5 Satz 1: „Zur Teilnahme an der gemeinsamen Versammlung beider Gruppen und zur Abstimmung in dieser Versammlung sind nur jene Kandidaten berechtigt, die die Notariatsprüfung abgelegt haben.“
  * § 126 Abs 5 Satz 2: „Überdies sind in einer solchen Versammlung nie mehr Kandidaten stimmberechtigt, als der Hälfte der abstimmenden Notare entspricht; als überzählig gelten jene, die die kürzeste anrechenbare Praxis aufzuweisen haben.“
  * § 126 Abs 5 Satz 3: „Über das Stimmrecht entscheidet endgültig der Vorsitzende.“
  * § 126 Abs 6 Satz 1: „Die Bestimmung des Absatzes 5, Satz 2, findet nicht Anwendung, wenn an der gemeinsamen Versammlung nur ein Notar oder Notare überhaupt nicht teilnehmen.“
  * § 126 Abs 6 Satz 2: „Den Vorsitz führt in diesem Falle der Vorsitzende der Kandidatengruppe (Absatz 2).“
* **§ 135 NO:**
  * § 135 Abs 1 Satz 1: „Die Kammer versammelt sich auf Einladung des Präsidenten in der Regel einmal im Monate, sonst nach Bedarf.“
  * § 135 Abs 1 Satz 2: „Den Vorsitz führt der Präsident.“
  * § 135 Abs 2 Satz 1: „Zu Beschlüssen über Anträge und Gutachten in Angelegenheiten der Gesetzgebung und der Organisation (§ 134, Absatz 2, Z 7) sowie zur Wahl der Notarenrichter (§ 134, Absatz 2, Z 11) ist die Anwesenheit von zwei Dritteln, zu anderen Beschlüssen die Anwesenheit der Hälfte sämtlicher Kammermitglieder nebst dem Vorsitzenden erforderlich.“
  * § 135 Abs 2 Satz 2: „Ist die Mitgliederzahl durch zwei oder drei nicht teilbar, so gilt die nächst höhere Zahl.“
  * § 135 Abs 3 Satz 1: „Die Kammer faßt ihre Beschlüsse mit der Mehrheit der Stimmen.“
  * § 135 Abs 3 Satz 2: „Der Vorsitzende ist stimmberechtigt; bei Stimmengleichheit gibt seine Stimme den Ausschlag.“
  * § 135 Abs 3 Satz 3: „Jedes Kammermitglied kann sich bei der Beratung und Abstimmung durch ein anderes Kammermitglied, das hiezu einer schriftlichen Vollmacht bedarf, vertreten lassen.“
  * § 135 Abs 3 Satz 4: „Ein Kammermitglied darf nicht mehr als ein anderes Kammermitglied vertreten.“
  * § 135 Abs 4: „Die Vorschriften des § 127, Absatz 3 und 4, finden Anwendung.“
  * § 135 Abs 4a: „Auf Anordnung des Präsidenten der Notariatskammer können Sitzungen der Notariatskammer auch im Weg einer Videokonferenz abgehalten werden, sofern für alle Kammermitglieder eine Teilnahmemöglichkeit mittels einer akustischen und optischen Zweiweg-Verbindung in Echtzeit besteht; für die Beschlussfassungen gelten die Abs. 2 bis 4.“
  * § 135 Abs 5 Satz 1: „Beschlussfassungen der Notariatskammer können über Anordnung des Präsidenten der Notariatskammer auch durch schriftliche Abstimmung erfolgen.“
  * § 135 Abs 5 Satz 2: „Zu einem in schriftlicher Abstimmung herbeigeführten Beschluss bedarf es der einfachen Mehrheit der Kammermitglieder.“
* **§ 136 NO:**
  * § 136 Satz 1: „Zur Beschlußfassung in Disziplinarsachen der Notare (§ 134 Abs. 2 Z 2), über die Erstellung von Gutachten über Fähigkeit und Verwendung von Notaren und über die Erledigung der Berichte über die Amtsuntersuchungen der Notariatskanzleien (§ 154) ist außer dem Vorsitzenden die Anwesenheit von der Hälfte der Mitglieder aus der Notarengruppe erforderlich.“
  * § 136 Satz 2: „An den Beratungen und Beschlußfassungen in diesen Angelegenheiten dürfen sich die von der Kandidatengruppe entsendeten Mitglieder der Kammer nicht beteiligen, doch können sie in den diesbezüglichen Sitzungen anwesend sein; ist keiner anwesend gewesen, so ist ihnen auf ihr Verlangen das Ergebnis solcher Amtshandlungen schriftlich mitzuteilen.“
* **§ 137 NO:**
  * § 137 Abs 1 Satz 1: „Der Präsident führt die Geschäfte mit Hilfe der Kammermitglieder.“
  * § 137 Abs 1 Satz 2: „Er ist befugt, in dringenden und minder wichtigen laufenden Angelegenheiten die Geschäfte der Notariatskammer in deren Vertretung zu erledigen.“
  * § 137 Abs 1 Satz 3: „Er hat aber nachträglich der Kammer zu berichten.“
  * § 137 Abs 2 Satz 1: „(2) Der Beschlussfassung der Kammer vorbehalten sind jedoch in allen Fällen“
  * § 137 Abs 2 Z 1: „die Entscheidungen in Disziplinarsachen,“
  * § 137 Abs 2 Z 2: „die in § 6 Abs. 4, § 13, § 21, § 22, § 23, § 31, § 35 Abs. 2, § 95 Abs. 3, § 97 Abs. 2, § 103 Abs. 2, § 132 Abs. 3, § 134 Abs. 2 Z 7, 11, 12, 13 und 15 sowie § 146 Abs. 3 angeführten Angelegenheiten,“
  * § 137 Abs 2 Z 3: „die Vorschläge zur Besetzung von Notarstellen und“
  * § 137 Abs 2 Z 4: „die Abgabe von Gutachten über Fähigkeit und Verwendung von Notaren und Notariatskandidaten,“
  * § 137 Abs 2 Schlussteil: „wobei die Notariatskammer in den Fällen der Z 2, in denen eine bescheidförmige Erledigung ergeht, den Präsidenten mit der Durchführung des Verfahrens betrauen und ihn ermächtigen kann, in ihrem Namen zu entscheiden; auch in einem solchen Fall kommt die Befugnis zur Erlassung einer Beschwerdevorentscheidung (§ 14 VwGVG) der Notariatskammer zu.“
  * § 137 Abs 3: „der Präsident hat für die Vorbereitung der Beschlußfassung der Kammer zu sorgen.“
  * § 137 Abs 4 Satz 1: „Die Notariatskammer kann den Kollegiumsmitgliedern Informationen auch im Wege elektronischer Post übermitteln.“
  * § 137 Abs 4 Satz 2: „Massensendungen an ihre Kollegiumsmitglieder, die der Erfüllung der der Notariatskammer übertragenen Aufgaben dienen, bedürfen keiner Einwilligung der Empfänger nach § 107 TKG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §125b`, `§126`, `§135`, `§136`, `§137` (Justiz, nur Rechtssätze): je 0 Treffer. VwGH und VfGH nicht je Paragraph abgefragt.

## Befunde

* Kandidaten stimmen in der gemeinsamen Versammlung nur mit abgelegter Notariatsprüfung, und nie mehr als halb so viele, wie Notare abstimmen; überzählig sind die mit der kürzesten Praxis (`kandidaten_126`).
* In Disziplinarsachen und zu den anderen in § 136 genannten Gegenständen stimmen die Kandidatenmitglieder nicht mit (`disziplinsachen_136`).

## Annahmen

* § 126 Abs 5: ‚nie mehr‘ als die Hälfte heißt bei ungerader Zahl der abstimmenden Notare abgerundet (bei fünf Notaren höchstens zwei Kandidaten).
* § 135 Abs 5: ob der Präsident zu den ‚Kammermitgliedern‘ zählt, ist offen; beantwortet wird nur, was beide Lesarten gleich sehen.
* § 135 Abs 2 Satz 2 und § 137 Abs 1 Satz 2 haben je zwei Lesarten (Rundung; Verbindung von ‚dringend‘, ‚minder wichtig‘, ‚laufend‘); ausgegeben wird nur, was
  beide gleich sehen (`kammerBeschlussfaehig135`, `praesidentAllein137`).
* Die Zahlen sind Kopfzahlen; die Voraussetzungen der Stimmberechtigung sonst sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10001677/p126/abs1/satz1: Wer die Versammlungen einberuft.
* @nicht-modelliert 10001677/p126/abs1/satz2: Vorsitz des Präsidenten.
* @nicht-modelliert 10001677/p126/abs2/satz1: Wahl des Vorsitzenden der Kandidatengruppe.
* @nicht-modelliert 10001677/p126/abs2/satz2: Einberufung der ersten Versammlung.
* @nicht-modelliert 10001677/p126/abs2/satz3: Einberufung der folgenden Versammlungen.
* @nicht-modelliert 10001677/p126/abs3/satz1: Versammlungen nach Bedarf.
* @nicht-modelliert 10001677/p135/abs1/satz1: Sitzungsrhythmus, ‚in der Regel‘ monatlich.
* @nicht-modelliert 10001677/p135/abs1/satz2: Vorsitz des Präsidenten.
* @nicht-modelliert 10001677/p135/abs4: Verweis auf § 127 Abs 3 und 4 (gerechnet in `NO.Kollegium.ausgeschlossen127`).
* @nicht-modelliert 10001677/p137/abs1/satz1: Geschäftsführung mit Hilfe der Kammermitglieder.
* @nicht-modelliert 10001677/p137/abs3: Vorbereitungspflicht des Präsidenten.
* @nicht-modelliert 10001677/p137/abs4/satz1: Befugnis zur Information per E-Mail.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125b, 126, 135 bis 137 NO (schriftliche Abstimmung, Quoren und Mehrheiten, Kandidatenstimmrecht, Disziplinarsachen, Präsident allein) | `kandidaten_126`, `quorum_135`, `disziplinsachen_136`

namespace AustrianLawLean.NO.Beschluesse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab wann die Funktionen antworten. -/
def abBeschluesse (stichtag : Datum) : Bool := Datum.le ⟨2022, 7, 1⟩ stichtag

/-- Aufgerundete Hälfte, Drittel und zwei Drittel (§ 135 Abs 2 Satz 2 rundet auf die nächst höhere Zahl). -/
def haelfteAuf (n : Nat) : Nat := (n + 1) / 2
def drittelAuf (n : Nat) : Nat := (n + 2) / 3
def zweiDrittelAuf (n : Nat) : Nat := (2 * n + 2) / 3
/-- Wortlautlesart des § 135 Abs 2 Satz 2: die Mitgliederzahl auf die nächst höhere durch drei teilbare erhöhen, davon zwei Drittel. -/
def zweiDrittelErhoeht (n : Nat) : Nat := 2 * drittelAuf n

/-- Einfache Mehrheit der abgegebenen Stimmen; bei Gleichstand entscheidet die Stimme des Vorsitzenden. -/
def mehrheitMitStichentscheid (ja abgegeben : Nat) (vorsitzDafuer : Bool) : Bool :=
  if abgegeben < 2 * ja then true else if 2 * ja < abgegeben then false else vorsitzDafuer

/-- Ein Gegenstand der Versammlungen, für § 125b. -/
inductive Gegenstand125b where
  | kollektivvertraege
  | voranschlag
  | beitraege
  | kammerrechnung
  | wohlfahrt
  | institute
  | beitragsordnung
  | anderer
  deriving DecidableEq, Repr

/-- § 125b Abs 1 Satz 1 NO: Darf der Präsident die schriftliche Abstimmung anordnen? In dringlichen Angelegenheiten der genannten Gegenstände; zu anderen
    Gegenständen sagt die Stelle nichts.
    @key 10001677/p125b/abs1/satz1 -/
def schriftlichZulaessig125b (stichtag : Datum) (g : Gegenstand125b) (dringlich : Wertung) : Option Wertung :=
  if !abBeschluesse stichtag then none else some (if g = .anderer then .offen else dringlich)

/-- § 125b Abs 1 Satz 2 NO: Ist der schriftliche Beschluss zustande gekommen? Beteiligung der Hälfte aller Stimmberechtigten und einfache Mehrheit der gültigen.
    @key 10001677/p125b/abs1/satz2 -/
def schriftlichAngenommen125b (stichtag : Datum) (stimmberechtigte beteiligt gueltig ja : Nat) : Option Bool :=
  if !abBeschluesse stichtag then none else some (decide (stimmberechtigte ≤ 2 * beteiligt) && decide (gueltig < 2 * ja))

/-- Die Informationspflichten des § 125b Abs 2 Satz 2. -/
inductive Pflichten125b where
  | keine
  | informieren (pflichten : List String)
  /-- Nur, wenn die Kammer überhaupt beschließen durfte (offen). -/
  | wennZulaessig (pflichten : List String)
  deriving DecidableEq, Repr

/-- § 125b Abs 2 NO: Darf der Präsident die Kammer beschließen lassen, und wen muss er informieren? Darf: wenn auch schriftlich keine Beschlussfassung in
    angemessener Zeit möglich ist. Die Informationspflicht knüpft an die angeordnete Beschlussfassung an.
    @key 10001677/p125b/abs2/satz1
    @key 10001677/p125b/abs2/satz2 -/
def kammerStattKollegium125b (stichtag : Datum) (schriftlichInAngemessenerZeitUnmoeglich : Wertung) (kammerBeschlussAngeordnet : Bool) :
    Option (Wertung × Pflichten125b) :=
  if !abBeschluesse stichtag then none
  else
    let p := ["Mitglieder des Kollegiums informieren", "Ergebnis mitteilen"]
    some (schriftlichInAngemessenerZeitUnmoeglich,
      if !kammerBeschlussAngeordnet then .keine
      else match schriftlichInAngemessenerZeitUnmoeglich with
        | .ja => .informieren p
        | .offen => .wennZulaessig p
        | .nein => .keine)

/-- Ergebnis zur Monatsfrist. -/
inductive Einberufung126 where
  /-- Weder ein Drittel noch ein Kammerbeschluss: keine Monatsfrist (Satz 1: nach Bedarf). -/
  | keinFristAnlass
  | frist (rechtzeitig : Wertung)
  deriving DecidableEq, Repr

/-- § 126 Abs 3 Satz 2 NO: Muss die Versammlung bis zu diesem Tag einberufen sein? Ein Drittel der Mitglieder verlangt sie oder die Kammer beschließt sie;
    Frist ein Monat. Fällt das Ende auf einen freien Tag, ist die Verschiebung offen. `ja`: rechtzeitig.
    @key 10001677/p126/abs3/satz2 -/
def einberufenRechtzeitig126 (k : Fristende.Fristkalender) (stichtag : Datum) (mitglieder verlangen : Nat) (kammerBeschluss : Bool)
    (verlangtAm einberufenAm : Datum) : Option Einberufung126 :=
  if !abBeschluesse stichtag then none
  else if !(decide (mitglieder ≤ 3 * verlangen) || kammerBeschluss) then some .keinFristAnlass
  else some (.frist (MaterielleFrist.inFristVerschiebungOffen k (verlangtAm.plusMonate 1) einberufenAm))

/-- § 126 Abs 3 Satz 3 NO: Beschlussfähigkeit: wenigstens ein Drittel der Mitglieder anwesend.
    @key 10001677/p126/abs3/satz3 -/
def versammlungBeschlussfaehig126 (stichtag : Datum) (mitglieder anwesend : Nat) : Option Bool :=
  if !abBeschluesse stichtag then none else some (decide (drittelAuf mitglieder ≤ anwesend))

/-- § 126 Abs 4 Satz 1 und 2 NO: Ist der Antrag angenommen?
    @key 10001677/p126/abs4/satz1
    @key 10001677/p126/abs4/satz2 -/
def versammlungAngenommen126 (stichtag : Datum) (ja abgegeben : Nat) (vorsitzDafuer : Bool) : Option Bool :=
  if !abBeschluesse stichtag then none else some (mehrheitMitStichentscheid ja abgegeben vorsitzDafuer)

/-- § 126 Abs 4 Satz 3 NO: Abberufung des Präsidenten: zwei Drittel der abgegebenen Stimmen in geheimer Wahl mit Stimmzetteln.
    @key 10001677/p126/abs4/satz3 -/
def praesidentAbberufen126 (stichtag : Datum) (ja abgegeben : Nat) (geheimMitStimmzettel : Bool) : Option Bool :=
  if !abBeschluesse stichtag then none else some (geheimMitStimmzettel && decide (2 * abgegeben ≤ 3 * ja) && decide (0 < abgegeben))

/-- Der Kandidat in der gemeinsamen Versammlung. -/
structure KandidatStimme126 where
  notariatspruefung : Bool
  /-- Kandidaten mit längerer anrechenbarer Praxis. -/
  laengere : Nat
  /-- Weitere mit genau gleicher Praxis. -/
  gleiche : Nat
  /-- Abstimmende Notare (Abs 5 Satz 2). -/
  abstimmendeNotare : Nat
  /-- An der Versammlung teilnehmende Notare (Abs 6). -/
  teilnehmendeNotare : Nat

/-- § 126 Abs 5 und 6 NO: Ist dieser Kandidat stimmberechtigt? Ohne Notariatsprüfung nie; nimmt höchstens ein Notar teil (Abs 6), gilt die Deckelung nicht;
    sonst zählen die mit der längsten Praxis bis zur Hälfte der abstimmenden Notare (‚nie mehr‘: abgerundet). Gleiche Praxis an der Grenze und unmögliche
    Angaben (mehr Abstimmende als Teilnehmende) sind `offen`.
    @key 10001677/p126/abs5/satz1
    @key 10001677/p126/abs5/satz2
    @key 10001677/p126/abs6/satz1 -/
def kandidatStimmberechtigt126 (stichtag : Datum) (k : KandidatStimme126) : Option Wertung :=
  if !abBeschluesse stichtag then none
  else some (
    if !k.notariatspruefung then .nein
    else if k.teilnehmendeNotare < k.abstimmendeNotare then .offen
    else if k.teilnehmendeNotare ≤ 1 then .ja
    else if k.laengere + k.gleiche < k.abstimmendeNotare / 2 then .ja
    else if k.abstimmendeNotare / 2 ≤ k.laengere then .nein
    else .offen)

/-- § 126 Abs 5 Satz 3 NO: Wer entscheidet endgültig über das Stimmrecht?
    @key 10001677/p126/abs5/satz3 -/
def entscheidetStimmrecht126 (stichtag : Datum) : Option String :=
  if !abBeschluesse stichtag then none else some "Vorsitzender"

/-- § 126 Abs 6 Satz 2 NO: Wer führt den Vorsitz? Nimmt höchstens ein Notar teil, der Vorsitzende der Kandidatengruppe, sonst der Präsident (Abs 1).
    @key 10001677/p126/abs6/satz2 -/
def vorsitz126 (stichtag : Datum) (teilnehmendeNotare : Nat) : Option String :=
  if !abBeschluesse stichtag then none else some (if teilnehmendeNotare ≤ 1 then "Vorsitzender der Kandidatengruppe" else "Präsident")

/-- Die Art des Kammerbeschlusses für das Anwesenheitsquorum. -/
inductive Beschlussart135 where
  /-- § 134 Abs 2 Z 7 und Z 11. -/
  | gesetzgebungOrganisationRichterwahl
  | anderer
  deriving DecidableEq, Repr

/-- § 135 Abs 2 NO: Sind genug Mitglieder anwesend? Der Vorsitzende muss anwesend sein, dazu zwei Drittel bzw. die Hälfte der übrigen Kammermitglieder.
    Zur Rundung bei nicht teilbarer Zahl (Satz 2) gibt es zwei **Lesarten**: das Ergebnis aufrunden, oder die Mitgliederzahl auf die nächst höhere
    teilbare erhöhen und davon rechnen (10 Mitglieder, zwei Drittel: 7 oder 8). Ausgegeben wird nur, was beide gleich sehen.
    @key 10001677/p135/abs2/satz1
    @key 10001677/p135/abs2/satz2 -/
def kammerBeschlussfaehig135 (stichtag : Datum) (a : Beschlussart135) (vorsitzAnwesend : Bool) (mitgliederOhneVorsitz anwesendOhneVorsitz : Nat) : Option Wertung :=
  if !abBeschluesse stichtag then none
  else
    let (knapp, streng) := match a with
      | .gesetzgebungOrganisationRichterwahl => (zweiDrittelAuf mitgliederOhneVorsitz, zweiDrittelErhoeht mitgliederOhneVorsitz)
      | .anderer => (haelfteAuf mitgliederOhneVorsitz, haelfteAuf mitgliederOhneVorsitz)
    some (if !vorsitzAnwesend || anwesendOhneVorsitz < knapp then .nein
      else if streng ≤ anwesendOhneVorsitz then .ja
      else .offen)

/-- § 135 Abs 3 Satz 1 und 2 NO: Ist der Antrag in der Kammer angenommen?
    @key 10001677/p135/abs3/satz1
    @key 10001677/p135/abs3/satz2 -/
def kammerAngenommen135 (stichtag : Datum) (ja abgegeben : Nat) (vorsitzDafuer : Bool) : Option Bool :=
  if !abBeschluesse stichtag then none else some (mehrheitMitStichentscheid ja abgegeben vorsitzDafuer)

/-- § 135 Abs 3 Satz 3 und 4 NO: Ist die Vertretung zulässig? Schriftliche Vollmacht; höchstens ein Vertretener je Mitglied.
    @key 10001677/p135/abs3/satz3
    @key 10001677/p135/abs3/satz4 -/
def vertretungZulaessig135 (stichtag : Datum) (schriftlicheVollmacht : Bool) (schonVertretene : Nat) : Option Bool :=
  if !abBeschluesse stichtag then none else some (schriftlicheVollmacht && decide (schonVertretene = 0))

/-- § 135 Abs 4a NO: Videokonferenz zulässig? Auf Anordnung des Präsidenten, wenn alle Mitglieder mit akustischer und optischer Echtzeit-Verbindung teilnehmen können.
    @key 10001677/p135/abs4a -/
def videoZulaessig135 (stichtag : Datum) (angeordnet alleHabenZweiwegVerbindung : Bool) : Option Bool :=
  if !abBeschluesse stichtag then none else some (angeordnet && alleHabenZweiwegVerbindung)

/-- § 135 Abs 5 NO: Ist der schriftliche Kammerbeschluss zustande gekommen (einfache Mehrheit der Kammermitglieder)? Offen, wenn es auf den Präsidenten ankommt.
    @key 10001677/p135/abs5/satz1
    @key 10001677/p135/abs5/satz2 -/
def kammerSchriftlich135 (stichtag : Datum) (angeordnet : Bool) (mitgliederOhneVorsitz ja : Nat) : Option Wertung :=
  if !abBeschluesse stichtag then none
  else some (
    if !angeordnet then .nein
    else if mitgliederOhneVorsitz + 1 < 2 * ja then .ja
    else if 2 * ja ≤ mitgliederOhneVorsitz then .nein
    else .offen)

/-- § 136 Satz 1 NO: Sind in Disziplinarsachen und bei Gutachten über Notare genug da? Vorsitzender und Hälfte der Mitglieder aus der Notarengruppe.
    @key 10001677/p136/t1/satz1 -/
def faehigDisziplin136 (stichtag : Datum) (vorsitzAnwesend : Bool) (notarMitglieder anwesend : Nat) : Option Bool :=
  if !abBeschluesse stichtag then none else some (vorsitzAnwesend && decide (haelfteAuf notarMitglieder ≤ anwesend))

/-- § 136 Satz 2 NO: Kandidatenmitglieder: keine Teilnahme an Beratung und Beschluss; anwesend sein dürfen sie; war keiner da, erfährt es, wer es verlangt.
    Die ersten beiden Werte sind feste Aussagen des Satzes, nur der dritte hängt an den Eingaben.
    Ergebnis: (darf mitstimmen, darf anwesend sein, Mitteilung auf Verlangen).
    @key 10001677/p136/t1/satz2 -/
def kandidatenmitglieder136 (stichtag : Datum) (keinerAnwesend verlangt : Bool) : Option (Bool × Bool × Bool) :=
  if !abBeschluesse stichtag then none else some (false, true, keinerAnwesend && verlangt)

/-- Die Angelegenheit, die der Präsident erledigen will. -/
inductive Angelegenheit137 where
  | disziplinarsache
  /-- § 137 Abs 2 Z 2 (u.a. §§ 6 Abs 4, 13, 132 Abs 3, § 134 Abs 2 Z 7, 11, 12, 13, 15). -/
  | vorbehaltenZ2 (bescheidfoermig ermaechtigt : Bool)
  | stellenbesetzung
  | gutachten
  | andere (dringend minderWichtig laufend : Wertung)
  deriving DecidableEq, Repr

/-- § 137 Abs 1 und 2 NO: Darf der Präsident allein erledigen? Vorbehaltene Angelegenheiten nicht, außer in einem Bescheidverfahren der Z 2, wenn die Kammer
    ihn ermächtigt hat (Schlussteil: er entscheidet in ihrem Namen). Sonst ‚dringende und minder wichtige laufende‘ Angelegenheiten. Zwei **Lesarten**:
    alle drei Merkmale zusammen, oder dringend, oder minder wichtig und laufend. Ausgegeben wird nur, was beide gleich sehen.
    @key 10001677/p137/abs1/satz2
    @key 10001677/p137/abs2/satz1
    @key 10001677/p137/abs2/z1
    @key 10001677/p137/abs2/z2
    @key 10001677/p137/abs2/z3
    @key 10001677/p137/abs2/z4
    @key 10001677/p137/abs2/s1 -/
def praesidentAllein137 (stichtag : Datum) (a : Angelegenheit137) : Option Wertung :=
  if !abBeschluesse stichtag then none
  else some (match a with
    | .andere d m l =>
      let zusammen := Wertung.und d (Wertung.und m l)
      let getrennt := Wertung.oder d (Wertung.und m l)
      if zusammen = getrennt then zusammen else .offen
    | .vorbehaltenZ2 bescheid ermaechtigt => .ofBool (bescheid && ermaechtigt)
    | _ => .nein)

/-- § 137 Abs 1 Satz 3 NO: Muss der Präsident nachträglich berichten? Für die allein erledigten Geschäfte.
    @key 10001677/p137/abs1/satz3 -/
def berichtspflicht137 (stichtag : Datum) (alleinErledigt : Bool) : Option (List String) :=
  if !abBeschluesse stichtag then none else some (if alleinErledigt then ["Bericht an die Kammer"] else [])

/-- Ermächtigung des Präsidenten nach dem Schlussteil des § 137 Abs 2. -/
inductive Delegation137 where
  /-- Fall der Z 2: `moeglich` bei bescheidförmiger Erledigung; die Beschwerdevorentscheidung bleibt bei `bvE`. -/
  | z2 (moeglich : Bool) (bvE : String)
  /-- Andere vorbehaltene Angelegenheit: keine Ermächtigung (‚in den Fällen der Z 2‘). -/
  | keine
  /-- Keine vorbehaltene Angelegenheit: der Schlussteil betrifft sie nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 137 Abs 2 Schlussteil NO: Kann die Kammer den Präsidenten zur Entscheidung ermächtigen (und wer entscheidet die Beschwerdevorentscheidung)? Nur in den Fällen
    der Z 2 mit Bescheid; die Beschwerdevorentscheidung bleibt bei der Kammer.
    @key 10001677/p137/abs2/s1 -/
def delegation137 (stichtag : Datum) (a : Angelegenheit137) : Option Delegation137 :=
  if !abBeschluesse stichtag then none
  else some (match a with
    | .vorbehaltenZ2 bescheid _ => .z2 bescheid "Notariatskammer"
    | .disziplinarsache | .stellenbesetzung | .gutachten => .keine
    | .andere _ _ _ => .nichtErfasst)

/-- § 137 Abs 4 Satz 2 NO: Braucht eine Massensendung der Kammer eine Einwilligung nach § 107 TKG? Nein, wenn sie der Aufgabenerfüllung dient; sonst sagt die
    Stelle nichts. Verweis: Die gelesenen §§ 212 bis 217 TKG 2021 ordnen nicht an, dass ‚§ 107 TKG‘ nun § 174 TKG 2021 (‚Unerbetene Nachrichten‘) meint
    (§ 213 gilt nur für Verweise im TKG 2021 selbst); § 174 ist der Sache nach der Nachfolger. Gerechnet wird nur die Ausnahme.
    @key 10001677/p137/abs4/satz2 -/
def einwilligungEntbehrlich137 (stichtag : Datum) (massensendungAnMitglieder dientAufgaben : Bool) : Option Wertung :=
  if !abBeschluesse stichtag then none else some (if massensendungAnMitglieder && dientAufgaben then .ja else .offen)

/-- Die schriftliche Abstimmung braucht die Hälfte aller Stimmberechtigten und die Mehrheit der gültigen Stimmen. -/
theorem schriftlich_125b :
    schriftlichZulaessig125b ⟨2026, 1, 1⟩ .voranschlag .ja = some .ja ∧ schriftlichZulaessig125b ⟨2026, 1, 1⟩ .anderer .ja = some .offen ∧
    schriftlichZulaessig125b ⟨2026, 1, 1⟩ .beitragsordnung .nein = some .nein ∧
    schriftlichAngenommen125b ⟨2026, 1, 1⟩ 100 50 40 21 = some true ∧ schriftlichAngenommen125b ⟨2026, 1, 1⟩ 100 49 40 30 = some false ∧
    schriftlichAngenommen125b ⟨2026, 1, 1⟩ 100 50 40 20 = some false ∧ schriftlichAngenommen125b ⟨2022, 6, 30⟩ 100 50 40 21 = none ∧
    kammerStattKollegium125b ⟨2026, 1, 1⟩ .ja true = some (.ja, .informieren ["Mitglieder des Kollegiums informieren", "Ergebnis mitteilen"]) ∧
    kammerStattKollegium125b ⟨2026, 1, 1⟩ .ja false = some (.ja, .keine) ∧ kammerStattKollegium125b ⟨2026, 1, 1⟩ .nein true = some (.nein, .keine) ∧
    kammerStattKollegium125b ⟨2026, 1, 1⟩ .offen true = some (.offen, .wennZulaessig ["Mitglieder des Kollegiums informieren", "Ergebnis mitteilen"]) ∧
    kammerStattKollegium125b ⟨2022, 6, 30⟩ .ja true = none := by
  decide

/-- Versammlung: Drittel, Mehrheit mit Stichentscheid, Abberufung mit zwei Dritteln, Monatsfrist. -/
theorem versammlung_126 :
    versammlungBeschlussfaehig126 ⟨2026, 1, 1⟩ 10 4 = some true ∧ versammlungBeschlussfaehig126 ⟨2026, 1, 1⟩ 10 3 = some false ∧
    versammlungBeschlussfaehig126 ⟨2026, 1, 1⟩ 9 3 = some true ∧
    versammlungAngenommen126 ⟨2026, 1, 1⟩ 6 10 false = some true ∧ versammlungAngenommen126 ⟨2026, 1, 1⟩ 5 10 true = some true ∧
    versammlungAngenommen126 ⟨2026, 1, 1⟩ 5 10 false = some false ∧ versammlungAngenommen126 ⟨2026, 1, 1⟩ 4 10 true = some false ∧
    praesidentAbberufen126 ⟨2026, 1, 1⟩ 6 9 true = some true ∧ praesidentAbberufen126 ⟨2026, 1, 1⟩ 5 9 true = some false ∧
    praesidentAbberufen126 ⟨2026, 1, 1⟩ 9 9 false = some false ∧ praesidentAbberufen126 ⟨2026, 1, 1⟩ 0 0 true = some false ∧
    einberufenRechtzeitig126 Fristende.kalender2026 ⟨2026, 3, 2⟩ 9 3 false ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some (.frist .ja) ∧
    einberufenRechtzeitig126 Fristende.kalender2026 ⟨2026, 3, 2⟩ 9 3 false ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some (.frist .nein) ∧
    einberufenRechtzeitig126 Fristende.kalender2026 ⟨2026, 3, 2⟩ 9 2 false ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .keinFristAnlass ∧
    einberufenRechtzeitig126 Fristende.kalender2026 ⟨2026, 3, 2⟩ 9 0 true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some (.frist .ja) := by
  decide

/-- Kandidatenstimmrecht in der gemeinsamen Versammlung: Prüfung, Deckelung auf die Hälfte, Ausnahme bei höchstens einem Notar. -/
theorem kandidaten_126 :
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨false, 0, 0, 0, 0⟩ = some .nein ∧ kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 5, 0, 1, 1⟩ = some .ja ∧
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 1, 0, 4, 4⟩ = some .ja ∧ kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 2, 0, 4, 4⟩ = some .nein ∧
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 1, 0, 5, 5⟩ = some .ja ∧ kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 2, 0, 5, 5⟩ = some .nein ∧
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 0, 3, 4, 4⟩ = some .offen ∧
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 0, 0, 1, 3⟩ = some .nein ∧ kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 0, 0, 0, 1⟩ = some .ja ∧
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 0, 0, 3, 2⟩ = some .offen ∧
    kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 1, 1, 5, 5⟩ = some .offen ∧
    vorsitz126 ⟨2026, 1, 1⟩ 1 = some "Vorsitzender der Kandidatengruppe" ∧ vorsitz126 ⟨2026, 1, 1⟩ 2 = some "Präsident" ∧
    entscheidetStimmrecht126 ⟨2026, 1, 1⟩ = some "Vorsitzender" := by
  decide

/-- Zwei Drittel für Gesetzgebung und Richterwahl, sonst die Hälfte, jeweils aufgerundet, mit Vorsitzendem. -/
theorem quorum_135 :
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 9 6 = some .ja ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 9 5 = some .nein ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 10 8 = some .ja ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 10 7 = some .offen ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 10 6 = some .nein ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .anderer true 9 5 = some .ja ∧ kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .anderer true 9 4 = some .nein ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .anderer false 9 9 = some .nein ∧
    kammerAngenommen135 ⟨2026, 1, 1⟩ 3 6 true = some true ∧ kammerAngenommen135 ⟨2026, 1, 1⟩ 3 6 false = some false ∧
    vertretungZulaessig135 ⟨2026, 1, 1⟩ true 0 = some true ∧ vertretungZulaessig135 ⟨2026, 1, 1⟩ false 0 = some false ∧
    vertretungZulaessig135 ⟨2026, 1, 1⟩ true 1 = some false ∧ videoZulaessig135 ⟨2026, 1, 1⟩ true true = some true ∧
    videoZulaessig135 ⟨2026, 1, 1⟩ false true = some false ∧ videoZulaessig135 ⟨2026, 1, 1⟩ true false = some false := by
  decide

/-- Schriftlich braucht es die Mehrheit der Mitglieder; ob der Präsident mitzählt, bleibt offen. -/
theorem kammerSchriftlich_135 :
    kammerSchriftlich135 ⟨2026, 1, 1⟩ true 9 6 = some .ja ∧ kammerSchriftlich135 ⟨2026, 1, 1⟩ true 9 5 = some .offen ∧
    kammerSchriftlich135 ⟨2026, 1, 1⟩ true 9 4 = some .nein ∧ kammerSchriftlich135 ⟨2026, 1, 1⟩ false 9 9 = some .nein := by
  decide

/-- Disziplinarsachen: Hälfte der Notarmitglieder; Kandidaten stimmen nicht mit. -/
theorem disziplinsachen_136 :
    faehigDisziplin136 ⟨2026, 1, 1⟩ true 7 4 = some true ∧ faehigDisziplin136 ⟨2026, 1, 1⟩ true 7 3 = some false ∧
    faehigDisziplin136 ⟨2026, 1, 1⟩ false 7 7 = some false ∧
    kandidatenmitglieder136 ⟨2026, 1, 1⟩ true true = some (false, true, true) ∧ kandidatenmitglieder136 ⟨2026, 1, 1⟩ false true = some (false, true, false) ∧
    kandidatenmitglieder136 ⟨2026, 1, 1⟩ true false = some (false, true, false) := by
  decide

/-- Der Präsident allein nur bei dringend und minder wichtig und nicht bei Vorbehalten; danach Bericht. -/
theorem praesident_137 :
    praesidentAllein137 ⟨2026, 1, 1⟩ (.andere .ja .ja .ja) = some .ja ∧ praesidentAllein137 ⟨2026, 1, 1⟩ (.andere .nein .nein .ja) = some .nein ∧
    praesidentAllein137 ⟨2026, 1, 1⟩ (.andere .ja .nein .ja) = some .offen ∧ praesidentAllein137 ⟨2026, 1, 1⟩ (.andere .ja .ja .nein) = some .offen ∧
    praesidentAllein137 ⟨2026, 1, 1⟩ (.andere .nein .ja .nein) = some .nein ∧ praesidentAllein137 ⟨2026, 1, 1⟩ (.andere .nein .ja .ja) = some .offen ∧
    praesidentAllein137 ⟨2026, 1, 1⟩ .disziplinarsache = some .nein ∧
    praesidentAllein137 ⟨2026, 1, 1⟩ (.vorbehaltenZ2 true false) = some .nein ∧ praesidentAllein137 ⟨2026, 1, 1⟩ (.vorbehaltenZ2 true true) = some .ja ∧
    praesidentAllein137 ⟨2026, 1, 1⟩ (.vorbehaltenZ2 false true) = some .nein ∧ praesidentAllein137 ⟨2026, 1, 1⟩ .stellenbesetzung = some .nein ∧
    praesidentAllein137 ⟨2026, 1, 1⟩ .gutachten = some .nein ∧
    berichtspflicht137 ⟨2026, 1, 1⟩ true = some ["Bericht an die Kammer"] ∧ berichtspflicht137 ⟨2026, 1, 1⟩ false = some [] ∧
    delegation137 ⟨2026, 1, 1⟩ (.vorbehaltenZ2 true false) = some (.z2 true "Notariatskammer") ∧ delegation137 ⟨2026, 1, 1⟩ (.vorbehaltenZ2 false false) = some (.z2 false "Notariatskammer") ∧
    delegation137 ⟨2026, 1, 1⟩ .disziplinarsache = some .keine ∧ delegation137 ⟨2026, 1, 1⟩ (.andere .ja .ja .ja) = some .nichtErfasst ∧
    delegation137 ⟨2022, 6, 30⟩ .gutachten = none ∧
    einwilligungEntbehrlich137 ⟨2026, 1, 1⟩ true true = some .ja ∧ einwilligungEntbehrlich137 ⟨2026, 1, 1⟩ true false = some .offen ∧
    einwilligungEntbehrlich137 ⟨2026, 1, 1⟩ false true = some .offen := by
  decide

/-- Die Stichtage: vor Juli 2022 keine Antwort. -/
theorem stichtage_beschluesse :
    abBeschluesse ⟨2022, 7, 1⟩ = true ∧ abBeschluesse ⟨2022, 6, 30⟩ = false ∧
    versammlungBeschlussfaehig126 ⟨2022, 6, 30⟩ 9 9 = none ∧ versammlungAngenommen126 ⟨2022, 6, 30⟩ 9 9 true = none ∧
    praesidentAbberufen126 ⟨2022, 6, 30⟩ 9 9 true = none ∧ kammerBeschlussfaehig135 ⟨2022, 6, 30⟩ .anderer true 9 9 = none ∧
    kammerAngenommen135 ⟨2022, 6, 30⟩ 9 9 true = none ∧ vertretungZulaessig135 ⟨2022, 6, 30⟩ true 0 = none ∧
    videoZulaessig135 ⟨2022, 6, 30⟩ true true = none ∧ faehigDisziplin136 ⟨2022, 6, 30⟩ true 7 7 = none := by
  decide

/-- Randwerte der Zahlen: Rundung, Drittel, eine Stimme, zwei Notare, schriftliche Mehrheit. -/
theorem randwerte_beschluesse :
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 5 3 = some .nein ∧
    kammerBeschlussfaehig135 ⟨2026, 1, 1⟩ .gesetzgebungOrganisationRichterwahl true 7 5 = some .offen ∧
    einberufenRechtzeitig126 Fristende.kalender2026 ⟨2026, 3, 2⟩ 12 3 false ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .keinFristAnlass ∧
    praesidentAbberufen126 ⟨2026, 1, 1⟩ 1 1 true = some true ∧ kandidatStimmberechtigt126 ⟨2026, 1, 1⟩ ⟨true, 5, 0, 2, 2⟩ = some .nein ∧
    kammerSchriftlich135 ⟨2026, 1, 1⟩ true 8 5 = some .ja ∧ kammerSchriftlich135 ⟨2026, 1, 1⟩ true 8 4 = some .nein := by
  decide

end AustrianLawLean.NO.Beschluesse
