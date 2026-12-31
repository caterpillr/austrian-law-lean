import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UG.Universitaetsreife

/-!
# Voraussetzungen der Zulassung zu ordentlichen Studien, neuerliche Zulassung, Sprachkenntnisse, Master und Doktorat (§§ 63, 63a UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026.
§ 63 (`NOR40261563`), § 63a (`NOR40261564`).

Fassung: RIS, Universitäts- und Hochschulstatistik- und Bildungsdokumentationsverordnung (Gesetzesnummer `20011989`), § 10
(`NOR40246707`).

Zitate:
* **§ 63 Abs 7 Satz 5 UG:** „Erlischt bei einem Studium die Zulassung aufgrund des § 68 Abs. 1 Z 2a, ist eine
  neuerliche Zulassung zu diesem Studium an derselben Universität oder bei gemeinsam eingerichteten Studien an
  denselben beteiligten Bildungseinrichtungen erst nach Ablauf von zwei Studienjahren zulässig.“
* **§ 63 Abs 9 UG (Auszug):** „Die Ablegung von Prüfungen und anderen Studienleistungen für ein Studium an einer
  anderen österreichischen Universität oder Pädagogischen Hochschule als jener der Zulassung ist nur zulässig, wenn
  1. das Curriculum […] dies vorsieht oder 2. das für die studienrechtlichen Angelegenheiten zuständige Organ die
  Ablegung der Prüfung oder anderen Studienleistung an der anderen Universität oder Pädagogischen Hochschule im
  Voraus genehmigt, weil die Ablegung der betreffenden Prüfung oder anderen Studienleistung an der Universität
  […] nicht möglich ist.“
* **§ 63 Abs 10b Satz 2 UG:** „Die Vorschreibung dieser Ergänzungsprüfung setzt Kenntnisse der deutschen Sprache im
  Zeitpunkt der Antragstellung für das Studium zumindest im Ausmaß des Niveaus A2 des Gemeinsamen Europäischen
  Referenzrahmens für Sprachen (GeR) des Europarats voraus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 63 steht in dieser Fassung seit 1. Mai 2024, § 63a seit 1. Oktober 2024. Die Sprachregeln (§ 63 Abs 10 bis 10b)
in der Fassung BGBl. I Nr. 56/2018 gelten nach § 143 Abs 55 für Anträge zu Studien ab dem Sommersemester 2019.
Die Altersgrenze des Sprachdiploms und die Sperre nach § 68 Abs 1 Z 2a wirken auf heutige Anträge.

## Spannungen

### Zwei Studienjahre nach dem Erlöschen (§ 63 Abs 7 Satz 5)

**Art:** Ergänzung.
**Wortlaut:** Neuerliche Zulassung „erst nach Ablauf von zwei Studienjahren“.
**Rechtsprechung:** Bundesverwaltungsgericht nebenbei: ECLI:AT:BVWG:2026:W129.2319133.1.00 »Der Beschwerdeführer ist daher nicht dauerhaft vom Studium ausgeschlossen, sondern kann das gegenständliche Studium an der WU Wien ab dem Jahr 2027 wieder aufnehmen.«
Dort war die Zulassung mit 1. April 2025 erloschen. Drei Lesarten: Das Studienjahr des Erlöschens zählt mit (ab
1. Oktober 2026), zwei volle Studienjahre nach ihm (ab 1. Oktober 2027) oder zwei Jahre ab dem Erlöschen (ab 1. April
2027). Zum „Jahr 2027“ passen die zweite und die dritte, nicht die früheste; die Bemerkung trägt die Entscheidung
nicht.
**Modell:** Vor dem 1. Oktober des zweiten Jahres nach Beginn des Erlöschensjahrs ist die Zulassung jedenfalls
unzulässig, ab dem 1. Oktober des dritten jedenfalls nicht mehr gesperrt, dazwischen offen (das deckt alle drei
Lesarten).

### Sechssemestriges Lehramtsstudium (§ 63a Abs 3 Satz 5)

**Art:** Ergänzung.
**Wortlaut:** „Dies gilt auch für den Abschluss eines facheinschlägigen sechssemestrigen Lehramtsstudiums an
Pädagogischen Hochschulen“; die Sätze davor handeln zuletzt von Ergänzungsprüfungen.
**Modell:** Ob das „dies“ die Zulassung selbst (Satz 1) oder nur die Ergänzungsprüfungen meint, bleibt offen.

## Annahmen

* Künstlerische und sportliche Eignung, Eignungsüberprüfung und Kenntnisse sind Wertungen oder Eingaben.
* Ob eine Verordnung des Rektorats eine Eignungsüberprüfung verlangt, ist Eingabe (§ 63 Abs 1 Z 6).

## Nicht modelliert

* @nicht-modelliert 20002128/p63/abs1/z6/satz2: Förderpflicht für nicht-traditionelle Studienwerberinnen im Verfahren.
* @nicht-modelliert 20002128/p63/abs1/z6/satz3: Stellungnahmerecht des Senats vor der Verordnung.
* @nicht-modelliert 20002128/p63/abs2: Vorlage der Abgangsbescheinigung, Unterlagenpflicht.
* @nicht-modelliert 20002128/p63/abs4: Ermächtigung des Senats, die Zulassungszahl für Drittstaaten zu begrenzen; ob sie vertretbar ist, ist in Abs 3 Eingabe.
* @nicht-modelliert 20002128/p63/abs10/satz3: Verordnungsermächtigung für weitere Sprachnachweise; die Kenntnis ist Eingabe.
* @nicht-modelliert 20002128/p63/abs10b/satz3: Die anerkannten Sprachdiplome legt das Rektorat fest; das Niveau A2 ist Eingabe.
* @nicht-modelliert 20002128/p63a/abs3/satz6: Anmerkung zur Aufhebung des Abs 4.
* @nicht-modelliert 20002128/p63a/abs1: Ermächtigung zu qualitativen Zulassungsbedingungen im Curriculum.
* @nicht-modelliert 20002128/p63a/abs3/satz3: Ergänzungsprüfungen im Masterstudium, Vorschreibung im Einzelfall.
* @nicht-modelliert 20002128/p63a/abs3/satz4: Festlegung des Rektorats, welche Ergänzungsprüfungen Voraussetzung sind.
* @nicht-modelliert 20002128/p63a/abs7: Ermächtigung zu Bedingungen für das Doktoratsstudium.
* @nicht-modelliert 20002128/p63a/abs7a: Auftrag an die Curricula für kombinierte Studien.
* @nicht-modelliert 20002128/p63a/abs8: Verfahren für fremdsprachige Master- und Doktoratsstudien, Befugnis des Rektorats mit Stichtag für die Universität.
* @nicht-modelliert 20002128/p63a/abs9: Verweis auf § 71b Abs 7 für das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63, 63a UG: Voraussetzungen der Zulassung, befristete Zulassung, neuerliche Zulassung nach dem Erlöschen, Sprachkenntnisse, Master Lehramt | `sperre_zwei_studienjahre`, `doppelzulassung_unzulaessig`, `andere_universitaet_ohne_grund`, `sprachpruefung_braucht_a2`

namespace AustrianLawLean.UG.Zulassungsvoraussetzungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Voraussetzungen (§ 63 Abs 1 und 1a) -/

/-- Die für die Zulassung nach Abs 1 nötige Sprache. -/
inductive Sprache where
  | deutsch
  | englisch
  /-- Die Sprache, in der das Doktoratsstudium abgehalten wird. -/
  | studiensprache
  deriving DecidableEq, Repr

/-- § 63 Abs 1 Z 3: Welche Kenntnisse sind verlangt? Im Doktoratsstudium die der Studiensprache, sonst Deutsch oder,
    bei einem Studium in englischer Sprache, Englisch.
    * @key 20002128/p63/abs1/z3 -/
def verlangteSprache (doktorat englischsprachig : Bool) : Sprache :=
  if doktorat then .studiensprache else if englischsprachig then .englisch else .deutsch

/-- Welche besonderen Eignungen ein Studium verlangt. -/
structure Studienart where
  /-- Studium an einer Universität nach § 6 Abs 1 Z 16 bis 21 (Kunstuniversität). -/
  kunstuniversitaet : Bool
  sportwissenschaftlich : Bool
  bachelorOderDiplom : Bool
  /-- Eine Verordnung des Rektorats verlangt die Eignungsüberprüfung (Studium ohne besondere Zugangsregeln). -/
  eignungsverordnung : Bool
  deriving DecidableEq, Repr

/-- Die Nachweise, die vorliegen. -/
structure Nachweise where
  allgemeineReife : Wertung
  besondereReife : Wertung
  sprachkenntnis : Wertung
  kuenstlerischeEignung : Wertung
  sportlicheEignung : Wertung
  /-- Nachweis, das Eignungsüberprüfungsverfahren durchlaufen zu haben. -/
  verfahrenDurchlaufen : Wertung
  deriving DecidableEq, Repr

private def nurWenn (verlangt : Bool) (w : Wertung) : Wertung := if verlangt then w else .ja

/-- § 63 Abs 1: Erfüllt die Person die Voraussetzungen dieses Absatzes? Das sagt nur, dass nichts davon fehlt, nicht
    dass zuzulassen ist (besondere Zugangsverfahren bleiben unberührt).
    * @key 20002128/p63/abs1/satz1
    * @key 20002128/p63/abs1/z1
    * @key 20002128/p63/abs1/z2
    * @key 20002128/p63/abs1/z4
    * @key 20002128/p63/abs1/z5
    * @key 20002128/p63/abs1/z6/satz1 -/
def voraussetzungenAbs1 (s : Studienart) (n : Nachweise) : Wertung :=
  Wertung.und n.allgemeineReife <| Wertung.und n.besondereReife <| Wertung.und n.sprachkenntnis <|
    Wertung.und (nurWenn s.kunstuniversitaet n.kuenstlerischeEignung) <|
    Wertung.und (nurWenn s.sportwissenschaftlich n.sportlicheEignung)
      (nurWenn (s.bachelorOderDiplom && s.eignungsverordnung) n.verfahrenDurchlaufen)

/-- § 63 Abs 1a: Lehramtsstudium und Studium für elementarpädagogische Berufe: statt Abs 1 die beiden Reifen,
    Deutschkenntnisse für den Beruf und die Eignung für Studium und Beruf.
    * @key 20002128/p63/abs1a/satz1
    * @key 20002128/p63/abs1a/z1
    * @key 20002128/p63/abs1a/z2
    * @key 20002128/p63/abs1a/z3
    * @key 20002128/p63/abs1a/z4 -/
def voraussetzungenLehramt (allgemeineReife besondereReife deutsch eignung : Wertung) : Wertung :=
  Wertung.und allgemeineReife <| Wertung.und besondereReife <| Wertung.und deutsch eignung

/-! ## Unbefristet und befristet (§ 63 Abs 3, 5, 6) -/

/-- Staatsangehörigkeit für die Zulassung. -/
inductive Person where
  | oesterreich
  | euEwr
  | personengruppe
  /-- Anderer Drittstaat oder staatenlos. -/
  | drittstaat
  deriving DecidableEq, Repr

/-- Weshalb eine befristete Zulassung in Betracht kommt (§ 63 Abs 5). -/
inductive Zweck where
  | ordentlich
  /-- Z 1: bewilligte Teilnahme an einem Mobilitäts- oder gemeinsamen Studienprogramm. -/
  | mobilitaet
  /-- Z 2: ausschließlich Fernstudienangebote nach einem Kooperationsvertrag. -/
  | fernstudium
  /-- Z 3: nach ausländischen Studien im Umfang der ersten Diplomprüfung oder eines Bachelors. -/
  | nachAuslandsstudium
  deriving DecidableEq, Repr

/-- Die Art der Zulassung. -/
inductive Zulassungsart where
  | unbefristet
  /-- Befristet; `semester`: Höchstdauer, `none` = für die Dauer der bewilligten Teilnahme. Keine Verlängerung. -/
  | befristet (semester : Option Nat)
  /-- Befristung setzt einen Kooperationsvertrag voraus (Abs 6). -/
  | kooperationsvertragFehlt
  /-- Drittstaat ohne vertretbare Studienbedingungen oder sie sind noch offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 63 Abs 3, 5 und 6 bei nachgewiesener allgemeiner und besonderer Reife. Der Zweck geht vor: ein befristeter
    Zweck macht die Zulassung auch bei Österreicherinnen befristet. Z 3 gilt nur für Drittstaaten.
    * @key 20002128/p63/abs3/satz1
    * @key 20002128/p63/abs3/z1
    * @key 20002128/p63/abs3/z2
    * @key 20002128/p63/abs3/z3
    * @key 20002128/p63/abs3/z4
    * @key 20002128/p63/abs5/satz1
    * @key 20002128/p63/abs5/z1
    * @key 20002128/p63/abs5/z2
    * @key 20002128/p63/abs5/z3
    * @key 20002128/p63/abs5/s1
    * @key 20002128/p63/abs6/satz1 -/
def zulassungsart (p : Person) (z : Zweck) (vertretbar : Wertung) (kooperationsvertrag : Bool) : Zulassungsart :=
  match z with
  | .mobilitaet => if kooperationsvertrag then .befristet none else .kooperationsvertragFehlt
  | .fernstudium => if kooperationsvertrag then .befristet (some 2) else .kooperationsvertragFehlt
  | .nachAuslandsstudium =>
      if p = .drittstaat then .befristet (some 2) else .unbefristet
  | .ordentlich =>
      match p with
      | .drittstaat => if vertretbar = .ja then .unbefristet else .offen
      | _ => .unbefristet

/-- § 63 Abs 6 Satz 2: Mit der Nominierung durch die Partnereinrichtung gelten beide Universitätsreifen als
    nachgewiesen.
    * @key 20002128/p63/abs6/satz2 -/
def reifeDurchNominierung (nominiert : Bool) : Wertung := if nominiert then .ja else .offen

/-! ## Neuerliche Zulassung und gleichzeitige Zulassung (§ 63 Abs 7 und 8) -/

/-- Warum die Zulassung erloschen war, soweit § 63 Abs 7 daran knüpft. -/
inductive Erloschen where
  /-- Negative letzte zulässige Wiederholung (Satz 1); `gleichePruefungVerlangt`: das neue Studium verlangt
      dieselbe Prüfung. -/
  | letztePruefung (gleichePruefungVerlangt : Bool)
  /-- Praktikum im Lehramt (§ 68 Abs 1 Z 7). -/
  | praktikum
  /-- Ausschluss wegen Gefährdung (§ 68 Abs 1 Z 8). -/
  | ausschluss
  /-- Mindeststudienleistung (§ 68 Abs 1 Z 2a). -/
  | mindestleistung
  /-- Ein anderer Grund, an den Abs 7 nichts knüpft. -/
  | anderer
  deriving DecidableEq, Repr

/-- Der Antrag auf neuerliche Zulassung. -/
structure NeuerAntrag where
  /-- Gleiche Universität oder, bei gemeinsam eingerichteten Studien, dieselben Einrichtungen. -/
  dieselbeEinrichtung : Bool
  /-- Dasselbe Studium wie das erloschene. -/
  dasselbeStudium : Bool
  lehramtsstudium : Bool
  /-- Lehramt Sekundarstufe (Allgemeinbildung): nur Fächer und Spezialisierungen ohne die nicht bestandene Prüfung. -/
  lehramtOhneDiePruefung : Bool
  /-- Ist eine Gefährdung nicht mehr festzustellen (Z 8)? -/
  gefaehrdungWeg : Wertung
  deriving DecidableEq, Repr

/-- § 63 Abs 7: Steht diese Bestimmung einer neuerlichen Zulassung am Tag `tag` entgegen? `ja`: sie steht nicht
    entgegen (andere Voraussetzungen bleiben); `nein`: unzulässig. `erloschen` ist der Tag des Erlöschens.
    * @key 20002128/p63/abs7/satz1
    * @key 20002128/p63/abs7/satz2
    * @key 20002128/p63/abs7/satz3
    * @key 20002128/p63/abs7/satz4
    * @key 20002128/p63/abs7/satz5 -/
def keinHindernisAbs7 (grund : Erloschen) (a : NeuerAntrag) (erloschen tag : Datum) : Wertung :=
  match grund with
  | .letztePruefung verlangt =>
      if a.dieselbeEinrichtung && verlangt && !a.lehramtOhneDiePruefung then .nein else .ja
  | .praktikum => if a.lehramtsstudium then .nein else .ja
  | .ausschluss => a.gefaehrdungWeg
  | .mindestleistung =>
      if a.dieselbeEinrichtung && a.dasselbeStudium then
        let beginn := if 10 ≤ erloschen.monat then erloschen.jahr else erloschen.jahr - 1
        if Datum.lt tag ⟨beginn + 2, 10, 1⟩ then .nein
        else if Datum.lt tag ⟨beginn + 3, 10, 1⟩ then .offen
        else .ja
      else .ja
  | .anderer => .ja

/-- § 63 Abs 8 Satz 1 und 2: Ist eine weitere Zulassung zum selben Studium an einer anderen Universität oder
    Pädagogischen Hochschule unzulässig (mit Nichtigkeit bedroht, von Amts wegen für nichtig zu erklären)?
    * @key 20002128/p63/abs8/satz1
    * @key 20002128/p63/abs8/satz2 -/
def weitereZulassungNichtig (dasselbeStudium andereEinrichtung : Bool) : Bool := dasselbeStudium && andereEinrichtung

/-- § 63 Abs 8 Satz 3: Im Lehramt Sekundarstufe (Allgemeinbildung) liegt dasselbe Studium vor, wenn ein
    Unterrichtsfach oder eine Spezialisierung ident ist.
    * @key 20002128/p63/abs8/satz3 -/
def dasselbeLehramtsstudium (a b : List Nat) : Bool := a.any (fun f => b.contains f)

/-- § 10 UHSBV: Gehört die Person auch dieser Einrichtung an? Mit der Zulassung zu einem gemeinsam eingerichteten
    Studium ja, für alle beteiligten Einrichtungen (amtswegige Mitbelegung). -/
def angehoerig (zugelassenHier beteiligtAmGemeinsamen : Bool) : Bool := zugelassenHier || beteiligtAmGemeinsamen

/-! ## Prüfungen an einer anderen Universität (§ 63 Abs 9) -/

/-- § 63 Abs 9: Ist die Ablegung an einer anderen österreichischen Universität oder Pädagogischen Hochschule schon
    ausgeschlossen? Ohne Curriculumsregel und ohne im Voraus erteilte Genehmigung, weil am eigenen Ort nicht
    möglich, ja.
    * @key 20002128/p63/abs9/satz1
    * @key 20002128/p63/abs9/z1
    * @key 20002128/p63/abs9/z2 -/
def andereUniversitaetAusgeschlossen (curriculumSiehtVor genehmigtImVoraus amEigenenOrtNichtMoeglich : Bool) :
    Bool :=
  !curriculumSiehtVor && !(genehmigtImVoraus && amEigenenOrtNichtMoeglich)

/-! ## Kenntnisse der Sprache (§ 63 Abs 10 bis 11) -/

/-- Wann oder ob die Ergänzungsprüfung Deutsch abzulegen ist. -/
inductive Sprachpruefung where
  /-- Keine Vorschreibung: Erstsprache ist die Studiensprache oder der Nachweis ist erbracht. -/
  | nichtNoetig
  /-- Vor der Zulassung. -/
  | vorZulassung
  /-- Künstlerisches Studium mit Curriculumsregel: vor der Meldung für das dritte Semester. -/
  | vorDrittemSemester
  /-- Die Vorschreibung setzt A2 bei Antragstellung voraus; das fehlt. -/
  | nichtVorschreibbar
  /-- Studium in einer anderen Sprache: Nachweis der Studiensprache (Abs 10), keine Ergänzungsprüfung Deutsch. -/
  | nachweisStudiensprache
  deriving DecidableEq, Repr

/-- § 63 Abs 10, 10a, 10b Satz 1 und 2, Abs 11: Lage beim Nachweis der Sprachkenntnisse. `studieInDeutsch`: die
    Studiensprache ist Deutsch; sonst gilt nur Abs 10 (das Rektorat kann Nachweise festlegen). `nachweis`: die
    erforderlichen Kenntnisse sind nachgewiesen (etwa Reifeprüfungszeugnis auf Grund des Unterrichts in der
    Sprache), `a2`: A2 ist bei Antragstellung belegt. Ohne A2 darf die Ergänzungsprüfung nicht vorgeschrieben werden,
    auch wenn ein Curriculum sie nach Abs 11 aufschiebt; von A2 befreit nur Abs 10b Satz 6.
    * @key 20002128/p63/abs10/satz1
    * @key 20002128/p63/abs10/satz2
    * @key 20002128/p63/abs10a/satz1
    * @key 20002128/p63/abs10a/satz2
    * @key 20002128/p63/abs10b/satz1
    * @key 20002128/p63/abs10b/satz2
    * @key 20002128/p63/abs10b/satz6
    * @key 20002128/p63/abs11 -/
def sprachpruefung (studieInDeutsch erstspracheIstStudiensprache nachweis a2 kuenstlerisch curriculumAbs11
    abweichendeFormVerordnet : Bool) : Sprachpruefung :=
  if erstspracheIstStudiensprache || nachweis then .nichtNoetig
  else if !studieInDeutsch then .nachweisStudiensprache
  else if !a2 && !(kuenstlerisch && abweichendeFormVerordnet) then .nichtVorschreibbar
  else if kuenstlerisch && curriculumAbs11 then .vorDrittemSemester
  else .vorZulassung

/-- § 63 Abs 10b Satz 4 und 5: Gilt das Sprachdiplom? Niveau mindestens A2 und bei Vorlage nicht älter als zwei
    Jahre.
    * @key 20002128/p63/abs10b/satz4
    * @key 20002128/p63/abs10b/satz5 -/
def sprachdiplomGilt (niveauMindestensA2 : Bool) (ausgestellt vorgelegt : Datum) : Bool :=
  niveauMindestensA2 && Datum.le vorgelegt ⟨ausgestellt.jahr + 2, ausgestellt.monat, ausgestellt.tag⟩

/-! ## Master- und Doktoratsstudien (§ 63a) -/

/-- § 63a Abs 2 Satz 1 und 2: Berechtigt der Bachelor derselben Universität ohne weitere Voraussetzungen zu diesem
    Masterstudium? Gesichert nur, wenn es das einzige fachlich in Frage kommende Masterstudium ist (mindestens eines
    ist sicherzustellen); an Kunstuniversitäten ist auch die künstlerische Eignung nachzuweisen.
    * @key 20002128/p63a/abs2/satz1
    * @key 20002128/p63a/abs2/satz2 -/
def bachelorOhneWeiteres (anzahlFachlicherMaster : Nat) (kunstuniversitaet : Bool) : Wertung :=
  if anzahlFachlicherMaster = 1 && !kunstuniversitaet then .ja else .offen

/-- Vorbildung für ein Masterstudium Lehramt Sekundarstufe (Allgemeinbildung). -/
inductive Lehramtsvorbildung where
  | bachelorLehramtSekundar
  | auslandFacheinschlaegig
  /-- Sechssemestriges Lehramtsstudium an einer Pädagogischen Hochschule nach altem Recht. -/
  | sechsSemestrigPH
  | primarBachelorUndMaster
  | primarNurBachelor
  | andere
  deriving DecidableEq, Repr

/-- § 63a Abs 3 Satz 1 und 5, Abs 5: Reicht die Vorbildung für die Zulassung zum Master Lehramt Sekundarstufe
    (neben § 63 Abs 1a)? Wer Primarstufe studiert hat, braucht Bachelor und Master.
    * @key 20002128/p63a/abs3/satz1
    * @key 20002128/p63a/abs3/satz5
    * @key 20002128/p63a/abs5 -/
def lehramtMasterVorbildung : Lehramtsvorbildung → Wertung
  | .bachelorLehramtSekundar | .auslandFacheinschlaegig | .primarBachelorUndMaster => .ja
  | .sechsSemestrigPH => .offen
  | .primarNurBachelor | .andere => .nein

/-- § 63a Abs 3 Satz 2: Fächer, die in Erweiterungsstudien zum Bachelorstudium Lehramt absolviert wurden, können im
    Master Lehramt Sekundarstufe gewählt werden.
    * @key 20002128/p63a/abs3/satz2 -/
def fachWaehlbar (erweiterungsstudium : Bool) : Wertung := if erweiterungsstudium then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- **Sperre nach der Mindeststudienleistung:** Erloschen am 1. November 2026: bis 30. September 2028 nicht, ab
    1. Oktober 2029 wieder zulässig, dazwischen offen. An einer anderen Universität oder für ein anderes Studium
    gilt die Sperre nicht. -/
theorem sperre_zwei_studienjahre :
    let a : NeuerAntrag := ⟨true, true, false, false, .offen⟩
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2028, 9, 30⟩ = .nein ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2028, 10, 1⟩ = .offen ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2029, 9, 30⟩ = .offen ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2029, 10, 1⟩ = .ja ∧
    keinHindernisAbs7 .mindestleistung a ⟨2027, 4, 1⟩ ⟨2028, 9, 30⟩ = .nein ∧
    keinHindernisAbs7 .mindestleistung a ⟨2027, 4, 1⟩ ⟨2028, 10, 1⟩ = .offen ∧
    keinHindernisAbs7 .mindestleistung { a with dieselbeEinrichtung := false } ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧
    keinHindernisAbs7 .mindestleistung { a with dasselbeStudium := false } ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ = .ja := by
  decide +kernel

example : keinHindernisAbs7 (.letztePruefung true) ⟨true, true, false, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2035, 1, 1⟩ = .nein ∧
    keinHindernisAbs7 (.letztePruefung false) ⟨true, true, false, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    keinHindernisAbs7 (.letztePruefung true) ⟨false, true, false, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    keinHindernisAbs7 (.letztePruefung true) ⟨true, true, true, true, .offen⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    keinHindernisAbs7 .praktikum ⟨true, false, true, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2035, 1, 1⟩ = .nein ∧
    keinHindernisAbs7 .praktikum ⟨true, false, false, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    keinHindernisAbs7 .ausschluss ⟨true, true, false, false, .nein⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    keinHindernisAbs7 .ausschluss ⟨true, true, false, false, .ja⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    keinHindernisAbs7 .anderer ⟨true, true, false, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2026, 11, 2⟩ = .ja := by
  decide +kernel

/-- **Gleichzeitige Zulassung:** Dasselbe Studium an einer zweiten Universität ist unzulässig; ein anderes nicht
    nach diesem Absatz. Im Lehramt genügt ein gemeinsames Fach. -/
theorem doppelzulassung_unzulaessig :
    weitereZulassungNichtig true true = true ∧ weitereZulassungNichtig false true = false ∧
    weitereZulassungNichtig true false = false ∧ dasselbeLehramtsstudium [1, 2] [2, 3] = true ∧
    dasselbeLehramtsstudium [1, 2] [3, 4] = false ∧ dasselbeLehramtsstudium [] [1] = false ∧
    angehoerig false true = true ∧ angehoerig true false = true ∧ angehoerig false false = false := by decide

/-- **Andere Universität:** Ohne Curriculumsregel und ohne vorherige Genehmigung mit Grund ist die Ablegung
    ausgeschlossen; eine Genehmigung ohne Grund genügt nicht. -/
theorem andere_universitaet_ohne_grund :
    andereUniversitaetAusgeschlossen false false true = true ∧ andereUniversitaetAusgeschlossen false true false = true ∧
    andereUniversitaetAusgeschlossen false true true = false ∧ andereUniversitaetAusgeschlossen true false false = false := by
  decide

/-- **Deutschprüfung:** Ohne A2 beim Antrag darf sie nicht vorgeschrieben werden, auch nicht mit Curriculumsregel; mit
    A2 ist sie vor der Zulassung abzulegen. Für ein Studium in anderer Sprache gibt es sie nicht. -/
theorem sprachpruefung_braucht_a2 :
    sprachpruefung true false false false false false false = .nichtVorschreibbar ∧
    sprachpruefung true false false true false false false = .vorZulassung ∧
    sprachpruefung true true false false false false false = .nichtNoetig ∧
    sprachpruefung true false true false false false false = .nichtNoetig ∧
    sprachpruefung true false false false true true false = .nichtVorschreibbar ∧
    sprachpruefung true false false true true true false = .vorDrittemSemester ∧
    sprachpruefung true false false false true true true = .vorDrittemSemester ∧
    sprachpruefung true false false false true false true = .vorZulassung ∧
    sprachpruefung true false false false true false false = .nichtVorschreibbar ∧
    sprachpruefung true false false false false true true = .nichtVorschreibbar ∧
    sprachpruefung false false false false false false false = .nachweisStudiensprache ∧
    sprachpruefung false false false true true true true = .nachweisStudiensprache ∧
    sprachpruefung false true false false false false false = .nichtNoetig := by decide

example : sprachdiplomGilt true ⟨2026, 9, 1⟩ ⟨2028, 9, 1⟩ = true ∧ sprachdiplomGilt true ⟨2026, 9, 1⟩ ⟨2028, 9, 2⟩ = false ∧
    sprachdiplomGilt false ⟨2026, 9, 1⟩ ⟨2026, 9, 2⟩ = false ∧ verlangteSprache true true = .studiensprache ∧
    verlangteSprache false true = .englisch ∧ verlangteSprache false false = .deutsch := by decide

/-- **Voraussetzungen nach Abs 1:** Fehlt eine der verlangten Voraussetzungen, steht das fest; nicht verlangte
    Eignungen zählen nicht. -/
example :
    let n : Nachweise := ⟨.ja, .ja, .ja, .nein, .nein, .nein⟩
    voraussetzungenAbs1 ⟨false, false, true, false⟩ n = .ja ∧ voraussetzungenAbs1 ⟨true, false, true, false⟩ n = .nein ∧
    voraussetzungenAbs1 ⟨false, true, true, false⟩ n = .nein ∧ voraussetzungenAbs1 ⟨false, false, true, true⟩ n = .nein ∧
    voraussetzungenAbs1 ⟨false, false, false, true⟩ n = .ja ∧
    voraussetzungenAbs1 ⟨false, false, true, false⟩ { n with sprachkenntnis := .offen } = .offen ∧
    voraussetzungenAbs1 ⟨false, false, true, false⟩ { n with allgemeineReife := .nein } = .nein ∧
    voraussetzungenAbs1 ⟨false, false, true, false⟩ { n with besondereReife := .nein } = .nein ∧
    voraussetzungenLehramt .ja .ja .ja .ja = .ja ∧ voraussetzungenLehramt .ja .ja .ja .nein = .nein ∧
    voraussetzungenLehramt .ja .ja .nein .ja = .nein ∧ voraussetzungenLehramt .ja .nein .ja .ja = .nein ∧
    voraussetzungenLehramt .nein .ja .ja .ja = .nein := by decide

example : zulassungsart .oesterreich .ordentlich .nein false = .unbefristet ∧
    zulassungsart .euEwr .ordentlich .offen false = .unbefristet ∧
    zulassungsart .personengruppe .ordentlich .nein false = .unbefristet ∧
    zulassungsart .drittstaat .ordentlich .ja false = .unbefristet ∧
    zulassungsart .drittstaat .ordentlich .offen false = .offen ∧
    zulassungsart .drittstaat .ordentlich .nein false = .offen ∧
    zulassungsart .oesterreich .mobilitaet .ja true = .befristet none ∧
    zulassungsart .oesterreich .mobilitaet .ja false = .kooperationsvertragFehlt ∧
    zulassungsart .drittstaat .fernstudium .ja true = .befristet (some 2) ∧
    zulassungsart .drittstaat .fernstudium .ja false = .kooperationsvertragFehlt ∧
    zulassungsart .drittstaat .nachAuslandsstudium .ja false = .befristet (some 2) ∧
    zulassungsart .oesterreich .nachAuslandsstudium .ja false = .unbefristet ∧
    reifeDurchNominierung true = .ja ∧ reifeDurchNominierung false = .offen := by decide

example : bachelorOhneWeiteres 1 false = .ja ∧ bachelorOhneWeiteres 2 false = .offen ∧
    bachelorOhneWeiteres 0 false = .offen ∧ bachelorOhneWeiteres 1 true = .offen ∧
    lehramtMasterVorbildung .bachelorLehramtSekundar = .ja ∧ lehramtMasterVorbildung .auslandFacheinschlaegig = .ja ∧
    lehramtMasterVorbildung .primarBachelorUndMaster = .ja ∧ lehramtMasterVorbildung .sechsSemestrigPH = .offen ∧
    lehramtMasterVorbildung .primarNurBachelor = .nein ∧ lehramtMasterVorbildung .andere = .nein ∧
    fachWaehlbar true = .ja ∧ fachWaehlbar false = .offen := by decide

/-- Die Matura weist die allgemeine Reife nicht für ein Master- oder Doktoratsstudium nach: keine Zusage nach Abs 1. -/
example : voraussetzungenAbs1 ⟨false, false, false, false⟩
    ⟨UG.Universitaetsreife.reifeNachgewiesen .masterOderDoktorat .reifezeugnis .nein, .ja, .ja, .ja, .ja, .ja⟩ = .offen := by
  decide

/-- Das Studienjahr des Erlöschens wechselt am 1. Oktober: Erlöschen am 30. September 2026 zählt zu 2025/26, am
    1. Oktober 2026 zu 2026/27. -/
example : keinHindernisAbs7 .mindestleistung ⟨true, true, false, false, .offen⟩ ⟨2026, 9, 30⟩ ⟨2027, 10, 1⟩ = .offen ∧
    keinHindernisAbs7 .mindestleistung ⟨true, true, false, false, .offen⟩ ⟨2026, 10, 1⟩ ⟨2027, 10, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.UG.Zulassungsvoraussetzungen
