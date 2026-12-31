import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.UG.Studium

/-!
# Beurlaubung, Mindeststudienleistung, Studieneingangsphase und Erlöschen (§§ 59a, 59b, 66, 67, 68 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026.
§ 59a (`NOR40261561`), § 59b (`NOR40232359`), § 66 (`NOR40261568`), § 67 (`NOR40232360`), § 68 (`NOR40261569`).
Ergänzt `UG/Studium.lean` (Mindeststudienleistung, Gründe des Erlöschens) und `UG/Pruefungen.lean`
(Wiederholungen).

Zitate:
* **§ 67 Abs 2 Z 1 und 2 UG:** „Die Beurlaubung ist bis längstens zum Beginn des jeweiligen Semesters zu
  beantragen.“ „Bei unvorhergesehenem und unabwendbarem Eintritt eines Beurlaubungsgrundes gemäß Abs. 1 Z 2 bis 4
  und 6 kann die Beurlaubung auch während des Semesters beantragt werden.“
* **§ 67 Abs 3 Satz 3 UG:** „Die Teilnahme an Lehrveranstaltungen, die Ablegung von Prüfungen sowie die Einreichung
  und Beurteilung wissenschaftlicher sowie künstlerischer Arbeiten ist unzulässig.“
* **§ 143 Abs 78 UG (sinngemäß):** §§ 59a, 59b und 68 Abs 1 Z 2a in der Fassung BGBl. I Nr. 93/2021 gelten für
  Studierende, die ab dem Wintersemester 2022/23 zu einem Bachelor- oder Diplomstudium zugelassen werden.
* **§ 143 Abs 41 UG (sinngemäß):** § 66 in der Fassung BGBl. I Nr. 131/2015 tritt mit Ablauf des 31. Dezember 2027
  außer Kraft.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 59a und § 66 und § 68 stehen in dieser Fassung seit 1. Mai 2024, § 59b und § 67 seit 28. Mai 2021. Die
Mindeststudienleistung trifft nur Studierende, die ab dem Wintersemester 2022/23 zu einem Bachelor- oder
Diplomstudium zugelassen wurden.

## Rechtsprechung

Die tragenden Stellen gelesen (Bundesverwaltungsgericht):
* ECLI:AT:BVWG:2026:W129.2319133.1.00 zur Frist der Mindeststudienleistung: »Die dafür vorgesehene Frist stellt demnach unter Heranziehung der vom Verwaltungsgerichtshof aufgezeigten und unter 3.2. zitierten Kriterien zur Unterscheidung zwischen verfahrensrechtlichen und materiell-rechtlichen Fristen eine materiellrechtliche Frist dar.«
  Eine Wiedereinsetzung wegen Krankheit gibt es darum nicht.
* ECLI:AT:BVWG:2024:W128.2260303.3.00 zur Beurlaubung wegen Betreuungspflichten im laufenden Semester: »kommt ein Antrag während des laufenden Semesters gemäß § 67 Abs. 2 Z 2 UG nicht in Betracht, da das hierfür notwendige Erfordernis eines unvorhergesehenen und unabwendbaren Eintritts des Beurlaubungsgrundes nicht vorliegt.«
  Dort hatte der Vater nur vorgebracht, dass er Vater geworden war.

VwGH und VfGH: Volltextsuche nach ‚Mindeststudienleistung‘ am 31. Dezember 2026 ohne Treffer; beim BVwG vier.
Der VwGH-Treffer Ra 2021/10/0147 (Suche ‚Beurlaubung UND Universitätsgesetz‘, sechs Treffer) betrifft das Erlöschen
nach § 68 Abs 1 Z 3 und steht dem Modell nicht entgegen; die übrigen fünf betreffen Fremden- und Beitragsrecht.

## Spannungen

### Ende der Frist für die Beurlaubung (§ 67 Abs 2 Z 1)

**Art:** Ergänzung.
**Wortlaut:** „bis längstens zum Beginn des jeweiligen Semesters“.
**Rechtsprechung:** Zum Tag des Semesterbeginns hier keine gelesen.
**Modell:** Vor dem 1. Oktober bzw. 1. März ist der Antrag rechtzeitig. Am Tag des Beginns selbst und, wenn er
auf Samstag, Sonntag oder Feiertag fällt, bis zum nächsten Werktag, ist offen, ob er noch reicht.

### Außerkrafttreten der Studieneingangs- und Orientierungsphase (§ 143 Abs 41)

**Art:** Ergänzung.
**Wortlaut:** § 66 in der Fassung BGBl. I Nr. 131/2015 tritt mit Ablauf des 31. Dezember 2027 außer Kraft.
**Rechtsprechung:** Keine.
**Modell:** Ob das auch die seither geänderte Fassung trifft, ist nicht ausdrücklich geregelt. Für Tage ab dem
1. Jänner 2028 antworten `steopVorgesehen`, `steopTermineGenuegen`, `weiterfuehrend` und `erstesSemesterGenuegt`
offen. Die bloßen Schwellen in `UG/Studium.lean` (§ 66 Abs 1 Satz 2 und Abs 3) haben keinen Tag. Die Folge in
`UG/Pruefungen.lean` (Erlöschen nach der letzten Wiederholung) hat keinen, weil sie auch aus § 68 Abs 1 Z 3 folgt
(„bei einer für ihr oder sein Studium vorgeschriebenen Prüfung“).

### Weiterstudieren ohne positiven Abschluss der Studieneingangsphase (§ 66 Abs 2 und 3)

**Art:** Ergänzung.
**Wortlaut:** Der positive Erfolg „berechtigt zur Absolvierung der weiteren Lehrveranstaltungen und Prüfungen“ (Abs 2
Satz 3); vorher kann das Curriculum weiterführende bis 22 ECTS erlauben (Abs 3).
**Rechtsprechung:** Keine.
**Modell:** Aus beiden zusammen: ohne positiven Abschluss und ohne solche Regel oder über 22 ECTS nicht.

### Wiedereinsetzung bei der Mindeststudienleistung

**Art:** Ergänzung.
**Wortlaut:** § 59a Abs 2 und 4 sagen zur Wiedereinsetzung nichts.
**Rechtsprechung:** ECLI:AT:BVWG:2026:W129.2319133.1.00 (materiellrechtliche Frist, oben).
**Modell:** `wiedereinsetzungStatthaft` sagt nur für diese Frist nein, sonst offen.

## Annahmen

* Ob eine Erkrankung nachweislich am Studienfortschritt hindert und ob ein Grund unvorhergesehen und unabwendbar
  eingetreten ist, sind Wertungen.
* „Studienjahr“ der Zulassung nennt das Jahr seines Beginns (§ 52).

## Nicht modelliert

* @nicht-modelliert 20002128/p59b/abs2: Hinweis auf Beratung im Zusammenhang mit der Information, Pflicht der Universität ohne eigene Folge.
* @nicht-modelliert 20002128/p59b/abs3/satz2: Näheres zur Vereinbarung regelt die Satzung.
* @nicht-modelliert 20002128/p66/abs1/satz3: Bedachtnahme auf den Bedarf Berufstätiger.
* @nicht-modelliert 20002128/p66/abs2/satz1: Verweis auf §§ 59 und 72 bis 79.
* @nicht-modelliert 20002128/p66/abs3b: Monitoring durch die Universität.
* @nicht-modelliert 20002128/p66/abs5: Zweckbestimmung ohne Tatbestand.
* @nicht-modelliert 20002128/p67/abs1/s1/satz2: Weitere Gründe legt die Satzung fest; die Funktion nimmt sie als Grund `satzung` mit Wertung.
* @nicht-modelliert 20002128/p67/abs3/satz2: Die Zulassung bleibt während der Beurlaubung aufrecht; bedingungslos, eine Funktion wäre konstant.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59a, 59b, 66, 67, 68 UG: Beurlaubung, Antragsfrist, Mindeststudienleistung und Übergangsrecht, StEOP, Erlöschen an Kunstuniversitäten | `beurlaubung_bis_semesterbeginn`, `waehrend_des_semesters_nur_unvorhergesehen`, `mindestleistung_ab_2022`, `pruefungen_waehrend_beurlaubung`

namespace AustrianLawLean.UG.Beurlaubung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.UG.Studium (Semesterart MindestStatus mindestStatus)

/-! ## Mindeststudienleistung und Übergangsrecht (§ 59a, § 143 Abs 78) -/

/-- § 143 Abs 78: Gelten §§ 59a, 59b und § 68 Abs 1 Z 2a? Nur bei Zulassung ab dem Wintersemester 2022/23 zu einem
    Bachelor- oder Diplomstudium. `studienjahr` ist das Jahr, in dem das Studienjahr der Zulassung begann. -/
def mindestleistungGilt (bachelorOderDiplom : Bool) (studienjahr : Nat) : Bool :=
  bachelorOderDiplom && decide (2022 ≤ studienjahr)

/-- § 59a Abs 1 und 4 mit § 143 Abs 78: Stand der Mindeststudienleistung. Gilt die Regel nicht, ist der Ausgang
    `ausgenommen`; sonst rechnet `UG.Studium.mindestStatus`.
    * @key 20002128/p59a/abs1/satz1
    * @key 20002128/p59a/abs4 -/
def mindeststand (bachelorOderDiplom : Bool) (studienjahr semester ects : Nat) (behinderung : Bool) : MindestStatus :=
  if mindestleistungGilt bachelorOderDiplom studienjahr then mindestStatus semester ects behinderung
  else .ausgenommen

/-- § 59b Abs 1: Muss die Universität über das drohende Erlöschen informieren? Wer in den ersten beiden Semestern
    nicht mindestens 12 ECTS absolviert hat.
    * @key 20002128/p59b/abs1 -/
def informationPflicht (gilt : Bool) (ectsErsteZweiSemester : Nat) : Bool :=
  gilt && decide (ectsErsteZweiSemester < 12)

/-- § 59b Abs 3 Satz 1: Darf die Universität eine „Vereinbarung über die Studienleistung“ anbieten? Ab 120 ECTS in
    einem Bachelor- oder Diplomstudium bei Prüfungsinaktivität im vorangegangenen Studienjahr. Sonst folgt aus
    diesem Satz nichts.
    * @key 20002128/p59b/abs3/satz1 -/
def vereinbarungAnbietbar (gilt : Bool) (ects : Nat) (pruefungsinaktivVorjahr : Bool) : Wertung :=
  if gilt && decide (120 ≤ ects) && pruefungsinaktivVorjahr then .ja else .offen

/-- § 59b Abs 3 Satz 3 mit Z 1 bis 3: Hat die Vereinbarung die Mindestinhalte: Unterstützung der Universität,
    Verpflichtungen der Studierenden, Folgen bei Nichterfüllung?
    * @key 20002128/p59b/abs3/satz3
    * @key 20002128/p59b/abs3/z1
    * @key 20002128/p59b/abs3/z2
    * @key 20002128/p59b/abs3/z3 -/
def vereinbarungVollstaendig (unterstuetzung verpflichtungen sanktionen : Bool) : Bool :=
  unterstuetzung && verpflichtungen && sanktionen

/-! ## Studieneingangs- und Orientierungsphase (§ 66) -/

/-- Studium für die Frage, ob eine StEOP vorgesehen ist. -/
inductive Studium66 where
  /-- Bachelor- oder Diplomstudium. -/
  | diplomOderBachelor
  /-- Bachelor Sekundarstufe (Berufsbildung); `ausnahmefach`: Information und Kommunikation, Mode und Design oder
      Ernährung. -/
  | sekundarBerufsbildung (ausnahmefach : Bool)
  | sonstiges
  deriving DecidableEq, Repr

/-- § 66 Abs 1 Satz 1 und 4: Ist eine StEOP als Teil des Studiums vorgesehen? Nicht im Bachelor Sekundarstufe
    (Berufsbildung) außerhalb der drei Fachbereiche und nicht an Kunstuniversitäten; bei gemeinsam eingerichteten
    Lehramtsstudien jedenfalls. Für Medizin, Zahnmedizin, Psychologie und Veterinärmedizin kann das Rektorat durch
    Verordnung absehen. Für Tage ab 2028 offen (§ 143 Abs 41).
    * @key 20002128/p66/abs1/satz1
    * @key 20002128/p66/abs1/satz4 -/
def steopVorgesehen (tag : Datum) (s : Studium66) (kunstuniversitaet gemeinsamesLehramt medizinPsychologie abgesehen :
    Bool) : Wertung :=
  if Datum.le ⟨2028, 1, 1⟩ tag then .offen
  else if medizinPsychologie && abgesehen then .nein
  else if gemeinsamesLehramt then .ja
  else match s with
    | .diplomOderBachelor => if kunstuniversitaet then .nein else .ja
    | .sekundarBerufsbildung ausnahmefach => if ausnahmefach && !kunstuniversitaet then .ja else .nein
    | .sonstiges => .offen

/-- § 66 Abs 2 Satz 2: Gibt es mindestens zwei Prüfungen mit mindestens zwei Terminen in jedem Semester? Die Liste
    nennt je Prüfung die Termine im Semester. Ab 2028 offen (§ 143 Abs 41).
    * @key 20002128/p66/abs2/satz2 -/
def steopTermineGenuegen (tag : Datum) (termine : List Nat) : Wertung :=
  if Datum.le ⟨2028, 1, 1⟩ tag then .offen
  else Wertung.ofBool (decide (2 ≤ (termine.filter (fun n => decide (2 ≤ n))).length))

/-- § 66 Abs 2 Satz 3 und Abs 3: Darf in einem Studium mit StEOP weiterstudiert werden? Mit positivem Abschluss aller
    StEOP-Leistungen ja; vorher nur, wenn das Curriculum es erlaubt und die nicht anerkannten ECTS höchstens 22 sind,
    sonst nein. Anerkannte ECTS zählen nicht mit; mehr anerkannte als absolvierte ist unmöglich (offen). Ab 2028 offen.
    * @key 20002128/p66/abs2/satz3
    * @key 20002128/p66/abs3 -/
def weiterfuehrend (tag : Datum) (allesPositiv curriculumErlaubt : Bool) (absolviert anerkannt : Nat) : Wertung :=
  if Datum.le ⟨2028, 1, 1⟩ tag then .offen
  else if allesPositiv then .ja
  else if absolviert < anerkannt then .offen
  else Wertung.ofBool (UG.Studium.weiterfuehrendVorSteopZulaessig curriculumErlaubt (absolviert - anerkannt))

/-- § 66 Abs 3a: Ist im ersten Semester das Erreichen von 30 ECTS möglich? Ab 2028 offen.
    * @key 20002128/p66/abs3a -/
def erstesSemesterGenuegt (tag : Datum) (angeboteneEcts : Nat) : Wertung :=
  if Datum.le ⟨2028, 1, 1⟩ tag then .offen else Wertung.ofBool (decide (30 ≤ angeboteneEcts))

/-! ## Beurlaubung (§ 67) -/

/-- Die Gründe des § 67 Abs 1. -/
inductive Grund where
  /-- Z 1: Präsenz-, Ausbildungs- oder Zivildienst. -/
  | dienst
  /-- Z 2: Erkrankung. -/
  | erkrankung
  /-- Z 3: Schwangerschaft. -/
  | schwangerschaft
  /-- Z 4: Kinderbetreuungs- oder gleichartige Betreuungspflichten. -/
  | betreuung
  /-- Z 5: freiwilliges soziales Jahr. -/
  | freiwilligesSozialesJahr
  /-- Z 6: vorübergehende Beeinträchtigung im Zusammenhang mit einer Behinderung. -/
  | behinderung
  /-- Weiterer Grund aus der Satzung. -/
  | satzung
  deriving DecidableEq, Repr

/-- § 67 Abs 2 Z 2: Welche Gründe erlauben den Antrag auch während des Semesters? -/
def auchWaehrendDesSemesters : Grund → Bool
  | .erkrankung | .schwangerschaft | .betreuung | .behinderung => true
  | _ => false

/-- Erster Tag des Semesters im Studienjahr `jahr`. -/
def semesterbeginn (jahr : Nat) : Semesterart → Datum
  | .winter => ⟨jahr, 10, 1⟩
  | .sommer => ⟨jahr + 1, 3, 1⟩

/-- Erster Tag nach dem Semester (§ 52: Winter bis Ende Februar, Sommer bis 30. September). -/
def semesterende (jahr : Nat) : Semesterart → Datum
  | .winter => ⟨jahr + 1, 3, 1⟩
  | .sommer => ⟨jahr + 1, 10, 1⟩

/-- § 67 Abs 2 Z 1 und 2: Ist der Antrag rechtzeitig? Vor dem Semesterbeginn ja; während des Semesters nur bei
    unvorhergesehenem und unabwendbarem Eintritt eines Grundes nach Z 2 bis 4 oder 6 (Wertung). Ein Satzungsgrund
    während des Semesters ist offen. Nach Semesterende nein. Vor dem 28. Mai 2021 ist offen.
    * @key 20002128/p67/abs2/satz1
    * @key 20002128/p67/abs2/z1
    * @key 20002128/p67/abs2/z2 -/
def antragRechtzeitig (k : Fristkalender) (g : Grund) (jahr : Nat) (s : Semesterart) (antrag : Datum)
    (unvorhergesehenUnabwendbar : Wertung) : Wertung :=
  if jahr < 2021 then .offen
  else if Datum.lt antrag (semesterbeginn jahr s) then .ja
  else if Datum.le (semesterende jahr s) antrag then .nein
  else
    let waehrend : Wertung :=
      if auchWaehrendDesSemesters g then unvorhergesehenUnabwendbar
      else if g = .satzung then .offen else .nein
    if inFristVerschiebungOffen k (semesterbeginn jahr s) antrag = .nein then waehrend
    else Wertung.oder .offen waehrend

/-- § 67 Abs 1: Ist auf den Antrag zu beurlauben? Der Grund liegt vor (bei Erkrankung: nachweislich am
    Studienfortschritt hindernd) und der Antrag ist rechtzeitig. Die Beurlaubung ist dann Pflicht („sind … zu
    beurlauben“).
    * @key 20002128/p67/abs1/satz1
    * @key 20002128/p67/abs1/z1
    * @key 20002128/p67/abs1/z2
    * @key 20002128/p67/abs1/z3
    * @key 20002128/p67/abs1/z4
    * @key 20002128/p67/abs1/z5
    * @key 20002128/p67/abs1/z6
    * @key 20002128/p67/abs1/s1/satz1 -/
def zuBeurlauben (k : Fristkalender) (g : Grund) (grundLiegtVor hindertAmStudium : Wertung) (jahr : Nat)
    (s : Semesterart) (antrag : Datum) (unvorhergesehenUnabwendbar : Wertung) : Wertung :=
  let grund := if g = .erkrankung then Wertung.und grundLiegtVor hindertAmStudium else grundLiegtVor
  Wertung.und grund (antragRechtzeitig k g jahr s antrag unvorhergesehenUnabwendbar)

/-- § 67 Abs 2 Z 3: Bleibt die Studienleistung gültig? Was bis zur Beurlaubung erbracht wurde, ja; später
    Erbrachtes ist nach diesem Satz offen.
    * @key 20002128/p67/abs2/z3 -/
def leistungBleibtGueltig (erbracht beurlaubung : Datum) : Wertung :=
  if Datum.le erbracht beurlaubung then .ja else .offen

/-- § 67 Abs 3 Satz 1: Wirkt die Beurlaubung auf ein Studium? Auf alle Studien der Einrichtung des Antrags, bei
    gemeinsam eingerichteten Studien auch auf alle Studien der beteiligten Einrichtungen.
    * @key 20002128/p67/abs3/satz1 -/
def wirktFuer (dieselbeEinrichtung beteiligtAmGemeinsamen : Bool) : Bool := dieselbeEinrichtung || beteiligtAmGemeinsamen

/-- Tätigkeiten während einer Beurlaubung. -/
inductive Taetigkeit where
  | lehrveranstaltung
  | pruefung
  | arbeitEinreichen
  | arbeitBeurteilen
  | andere
  deriving DecidableEq, Repr

/-- § 67 Abs 3 Satz 3: Ist die Tätigkeit während der Beurlaubung zulässig? Lehrveranstaltungen, Prüfungen und das
    Einreichen und Beurteilen wissenschaftlicher oder künstlerischer Arbeiten nein; anderes (etwa die Bibliothek) regelt
    dieser Satz nicht.
    * @key 20002128/p67/abs3/satz3 -/
def zulaessigWaehrend : Taetigkeit → Wertung
  | .andere => .offen
  | _ => .nein

/-! ## Versäumte Frist der Mindeststudienleistung -/

/-- Welche Frist versäumt wurde. -/
inductive Fristsache where
  | mindeststudienleistung
  | andere
  deriving DecidableEq, Repr

/-- Kann eine Wiedereinsetzung helfen? Bei der Mindeststudienleistung nein, weil die Frist materiellrechtlich ist
    (ECLI:AT:BVWG:2026:W129.2319133.1.00, Lesart des Bundesverwaltungsgerichts). Für andere Fristen sagt das Modell
    nichts. -/
def wiedereinsetzungStatthaft : Fristsache → Wertung
  | .mindeststudienleistung => .nein
  | .andere => .offen

/-! ## Erlöschen an Kunstuniversitäten und Mitteilung (§ 68 Abs 2 und 3) -/

/-- § 68 Abs 2: Erlischt die Zulassung an einer Universität nach § 6 Abs 1 Z 16 bis 21? Nur, wenn die Satzung das
    vorsieht und mehr als drei Semester lang das zentrale künstlerische Fach nicht besucht wurde.
    * @key 20002128/p68/abs2 -/
def kunstErlischt (satzungSiehtVor : Bool) (semesterOhneBesuch : Nat) : Bool :=
  satzungSiehtVor && decide (3 < semesterOhneBesuch)

/-- Die Fälle, an die § 68 Abs 3 die schriftliche Mitteilung knüpft. -/
inductive Mitteilungsfall where
  /-- § 68 Abs 1 Z 3: negative letzte Wiederholung. -/
  | letzteWiederholung
  /-- § 68 Abs 1 Z 7: negatives Praktikum. -/
  | praktikum
  /-- § 68 Abs 2: Kunstuniversität. -/
  | kunstSatzung
  | anderer
  deriving DecidableEq, Repr

/-- § 68 Abs 3 Satz 1: Ist das Erlöschen schriftlich mitzuteilen? Bei Z 3, Z 7 und Abs 2; sonst sagt der Satz
    nichts.
    * @key 20002128/p68/abs3/satz1 -/
def schriftlicheMitteilung (f : Mitteilungsfall) : Wertung := if f = .anderer then .offen else .ja

/-- § 68 Abs 3 Satz 2: Muss auf Antrag ein Feststellungsbescheid erlassen werden? Jedenfalls bei Z 3, Z 7 und Abs 2
    (die der Satz davor nennt); ob auch in den anderen Fällen, ist offen.
    * @key 20002128/p68/abs3/satz2 -/
def feststellungsbescheid (antrag : Bool) (f : Mitteilungsfall) : Wertung :=
  if antrag && f != .anderer then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- **Mindeststudienleistung erst ab 2022/23:** Wer im Studienjahr 2021 zugelassen wurde oder ein Masterstudium
    betreibt, ist ausgenommen; ab 2022 gilt die Regel. -/
theorem mindestleistung_ab_2022 :
    mindeststand true 2022 4 15 false = .zulassungErloschen ∧ mindeststand true 2021 4 15 false = .ausgenommen ∧
    mindeststand false 2022 4 15 false = .ausgenommen ∧ mindeststand true 2022 4 16 false = .erfuellt ∧
    mindeststand true 2022 3 0 false = .nochOffen ∧ mindestleistungGilt true 2022 = true ∧
    mindestleistungGilt true 2021 = false ∧ mindestleistungGilt false 2022 = false := by decide

example : informationPflicht true 11 = true ∧ informationPflicht true 12 = false ∧ informationPflicht false 0 = false ∧
    vereinbarungAnbietbar true 120 true = .ja ∧ vereinbarungAnbietbar true 119 true = .offen ∧
    vereinbarungAnbietbar true 120 false = .offen ∧ vereinbarungAnbietbar false 120 true = .offen ∧
    vereinbarungVollstaendig true true true = true ∧ vereinbarungVollstaendig false true true = false ∧
    vereinbarungVollstaendig true false true = false ∧ vereinbarungVollstaendig true true false = false := by decide

example :
    steopVorgesehen ⟨2027, 12, 31⟩ .diplomOderBachelor false false false false = .ja ∧
    steopVorgesehen ⟨2028, 1, 1⟩ .diplomOderBachelor false false false false = .offen ∧
    steopVorgesehen ⟨2026, 10, 1⟩ .diplomOderBachelor true false false false = .nein ∧
    steopVorgesehen ⟨2026, 10, 1⟩ (.sekundarBerufsbildung false) false false false false = .nein ∧
    steopVorgesehen ⟨2026, 10, 1⟩ (.sekundarBerufsbildung true) false false false false = .ja ∧
    steopVorgesehen ⟨2026, 10, 1⟩ (.sekundarBerufsbildung true) true false false false = .nein ∧
    steopVorgesehen ⟨2026, 10, 1⟩ (.sekundarBerufsbildung false) false true false false = .ja ∧
    steopVorgesehen ⟨2026, 10, 1⟩ .diplomOderBachelor true true false false = .ja ∧
    steopVorgesehen ⟨2026, 10, 1⟩ .diplomOderBachelor false false true true = .nein ∧
    steopVorgesehen ⟨2026, 10, 1⟩ .diplomOderBachelor false false true false = .ja ∧
    steopVorgesehen ⟨2026, 10, 1⟩ .diplomOderBachelor false false false true = .ja ∧
    steopVorgesehen ⟨2026, 10, 1⟩ .sonstiges false false false false = .offen := by decide

example :
    let t : Datum := ⟨2027, 12, 31⟩
    let n : Datum := ⟨2028, 1, 1⟩
    steopTermineGenuegen t [2, 2] = .ja ∧ steopTermineGenuegen t [2] = .nein ∧ steopTermineGenuegen t [2, 1] = .nein ∧
    steopTermineGenuegen t [3, 2, 1] = .ja ∧ steopTermineGenuegen n [2, 2] = .offen ∧
    erstesSemesterGenuegt t 30 = .ja ∧ erstesSemesterGenuegt t 29 = .nein ∧ erstesSemesterGenuegt n 30 = .offen ∧
    weiterfuehrend t true false 90 0 = .ja ∧ weiterfuehrend t false true 22 0 = .ja ∧ weiterfuehrend t false true 23 0 = .nein ∧
    weiterfuehrend t false true 25 3 = .ja ∧ weiterfuehrend t false false 1 0 = .nein ∧ weiterfuehrend t false true 1 2 = .offen ∧
    weiterfuehrend t false true 5 5 = .ja ∧ weiterfuehrend n true true 0 0 = .offen ∧
    wiedereinsetzungStatthaft .mindeststudienleistung = .nein ∧ wiedereinsetzungStatthaft .andere = .offen := by
  decide +kernel

/-- Vor 2028 sagen die Schwelle aus `UG/Studium.lean` und `weiterfuehrend` dasselbe. -/
theorem weiterfuehrend_wie_schwelle (c : Bool) (ects : Nat) :
    weiterfuehrend ⟨2027, 10, 1⟩ false c ects 0 = Wertung.ofBool (UG.Studium.weiterfuehrendVorSteopZulaessig c ects) := by
  have h : ¬ Datum.le ⟨2028, 1, 1⟩ ⟨2027, 10, 1⟩ = true := by decide
  simp [weiterfuehrend, h]

/-- **Antrag bis Semesterbeginn:** Am 30. September 2028 rechtzeitig. Der 1. Oktober 2028 ist ein Sonntag: bis
    zum 2. offen, ob noch rechtzeitig; ein Zivildienst danach ist zu spät. -/
theorem beurlaubung_bis_semesterbeginn :
    antragRechtzeitig argKalender .dienst 2028 .winter ⟨2028, 9, 30⟩ .nein = .ja ∧
    antragRechtzeitig argKalender .dienst 2028 .winter ⟨2028, 10, 2⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .dienst 2028 .winter ⟨2028, 10, 3⟩ .nein = .nein ∧
    antragRechtzeitig argKalender .dienst 2028 .winter ⟨2029, 2, 28⟩ .ja = .nein ∧
    antragRechtzeitig argKalender .dienst 2028 .sommer ⟨2029, 2, 28⟩ .nein = .ja ∧
    antragRechtzeitig argKalender .dienst 2020 .winter ⟨2020, 9, 1⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .dienst 2021 .winter ⟨2021, 9, 1⟩ .nein = .ja := by
  decide +kernel

/-- **Während des Semesters:** Nur Erkrankung, Schwangerschaft, Betreuung oder Behinderung, und nur unvorhergesehen
    und unabwendbar; freiwilliges Jahr nicht, ein Satzungsgrund bleibt offen. Nach Semesterende nein. -/
theorem waehrend_des_semesters_nur_unvorhergesehen :
    antragRechtzeitig argKalender .erkrankung 2028 .winter ⟨2028, 11, 15⟩ .ja = .ja ∧
    antragRechtzeitig argKalender .schwangerschaft 2028 .winter ⟨2028, 11, 15⟩ .ja = .ja ∧
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .nein = .nein ∧
    antragRechtzeitig argKalender .behinderung 2028 .winter ⟨2028, 11, 15⟩ .offen = .offen ∧
    antragRechtzeitig argKalender .freiwilligesSozialesJahr 2028 .winter ⟨2028, 11, 15⟩ .ja = .nein ∧
    antragRechtzeitig argKalender .satzung 2028 .winter ⟨2028, 11, 15⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .erkrankung 2028 .winter ⟨2029, 2, 28⟩ .ja = .ja ∧
    antragRechtzeitig argKalender .erkrankung 2028 .winter ⟨2029, 3, 1⟩ .ja = .nein ∧
    antragRechtzeitig argKalender .erkrankung 2028 .sommer ⟨2029, 9, 30⟩ .ja = .ja ∧
    antragRechtzeitig argKalender .erkrankung 2028 .sommer ⟨2029, 10, 1⟩ .ja = .nein := by
  decide +kernel

example : zuBeurlauben argKalender .dienst .ja .nein 2028 .winter ⟨2028, 9, 1⟩ .nein = .ja ∧
    zuBeurlauben argKalender .erkrankung .ja .nein 2028 .winter ⟨2028, 9, 1⟩ .nein = .nein ∧
    zuBeurlauben argKalender .erkrankung .ja .ja 2028 .winter ⟨2028, 9, 1⟩ .nein = .ja ∧
    zuBeurlauben argKalender .erkrankung .nein .ja 2028 .winter ⟨2028, 9, 1⟩ .nein = .nein ∧
    zuBeurlauben argKalender .satzung .offen .ja 2028 .winter ⟨2028, 9, 1⟩ .nein = .offen ∧
    zuBeurlauben argKalender .betreuung .ja .ja 2028 .winter ⟨2028, 11, 1⟩ .nein = .nein := by
  decide +kernel

/-- **Keine Prüfungen:** Wer beurlaubt ist, darf weder Lehrveranstaltungen besuchen noch Prüfungen ablegen noch
    Arbeiten einreichen oder beurteilen lassen. -/
theorem pruefungen_waehrend_beurlaubung :
    [Taetigkeit.lehrveranstaltung, .pruefung, .arbeitEinreichen, .arbeitBeurteilen].all
      (fun t => zulaessigWaehrend t == .nein) = true ∧ zulaessigWaehrend .andere = .offen := by decide

example : leistungBleibtGueltig ⟨2028, 10, 1⟩ ⟨2028, 10, 1⟩ = .ja ∧ leistungBleibtGueltig ⟨2028, 10, 2⟩ ⟨2028, 10, 1⟩ = .offen ∧
    wirktFuer true false = true ∧ wirktFuer false true = true ∧ wirktFuer false false = false ∧
    kunstErlischt true 4 = true ∧ kunstErlischt true 3 = false ∧ kunstErlischt false 9 = false ∧
    schriftlicheMitteilung .letzteWiederholung = .ja ∧ schriftlicheMitteilung .praktikum = .ja ∧
    schriftlicheMitteilung .kunstSatzung = .ja ∧ schriftlicheMitteilung .anderer = .offen ∧
    feststellungsbescheid true .letzteWiederholung = .ja ∧ feststellungsbescheid false .praktikum = .offen ∧
    feststellungsbescheid true .anderer = .offen := by decide

/-- Semesterbeginn: Der Antrag am ersten Tag ist offen; fällt der Beginn auf ein Wochenende, rückt er auf den
    nächsten Werktag (1. Oktober 2022 ein Samstag, 1. März 2025 ein Samstag). -/
example : antragRechtzeitig argKalender .dienst 2029 .winter ⟨2029, 10, 1⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .dienst 2028 .sommer ⟨2029, 3, 1⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .dienst 2022 .winter ⟨2022, 10, 3⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .dienst 2024 .sommer ⟨2025, 3, 3⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.UG.Beurlaubung
