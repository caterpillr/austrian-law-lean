import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Außerordentliche Studien: Universitäts- und Vorbereitungslehrgänge (§§ 56, 57, 70, 71 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`).
§ 56 (`NOR40237376`), § 57 (`NOR40196453`), § 70 (`NOR40261570`), § 71 (`NOR40196468`).

Zitate:
* **§ 56 Abs 2 Sätze 2 bis 4 UG (Auszug):** „… Der Arbeitsaufwand für außerordentliche Bachelorstudien hat 180
  ECTS-Anrechnungspunkte und für außerordentliche Masterstudien 120 ECTS-Anrechnungspunkte zu betragen. Der
  Arbeitsaufwand für ein außerordentliches Masterstudium kann in Ausnahmefällen weniger ECTS-Anrechnungspunkte
  betragen, wenn dieses in Umfang und Anforderungen mit mehreren fachlich in Frage kommenden ausländischen
  Masterstudien vergleichbar ist.“
* **§ 56 Abs 5 Satz 3 UG:** „Teilnehmerinnen und Teilnehmern, die gleichzeitig ein ordentliches Studium an
  derselben Universität belegen und die eine Studienbeihilfe beziehen, ist auf Antrag unter Bedachtnahme auf
  ihre Leistungsfähigkeit eine Ermäßigung oder Erlassung des Lehrgangsbeitrags zu gewähren.“
* **§ 57 Satz 2 UG:** „Für Vorbereitungslehrgänge ist kein Lehrgangsbeitrag und kein Studienbeitrag
  einzuheben.“
* **§ 70 Abs 1 Z 3 Satz 1 UG:** „Voraussetzung für die Zulassung zu einem außerordentlichen Masterstudium ist
  der Abschluss eines fachlich in Frage kommenden Bachelorstudiums, eines anderen fachlich in Frage kommenden
  Studiums mindestens desselben hochschulischen Bildungsniveaus an einer anerkannten inländischen oder
  ausländischen postsekundären Bildungseinrichtung oder ein im Curriculum des Universitätslehrganges definiertes
  Studium mit mindestens 180 ECTS-Anrechnungspunkten und eine mehrjährige einschlägige Berufserfahrung.“
* **§ 70 Abs 2 Satz 1 UG:** „Die Zulassung zu den Vorbereitungslehrgängen ist längstens bis zur Vollendung des
  20. Lebensjahres möglich.“
* **§ 70 Abs 3 UG:** „Nach dem Erlöschen der Zulassung wegen der negativen Beurteilung bei der letzten
  zulässigen Wiederholung einer Prüfung ist die neuerliche Zulassung für diesen Universitätslehrgang
  ausgeschlossen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 70 Abs 1 Z 1 bis 4 gilt seit 1. Juli 2024 (§ 143 Abs 95 UG), § 56 in der heutigen Fassung seit
1. Oktober 2021 (Abs 86), § 71 seit 1. Oktober 2017. Die Funktionen mit Tag antworten für frühere Tage offen; die
übrigen beschreiben die Fassung vom 31. Dezember 2026. Nach § 143 Abs 96 UG ist die Zulassung zu einem
Universitätslehrgang gemäß § 70 Abs 1 Z 3 letzter Satz in der Fassung 2021 längstens bis 30. September 2024
zulässig; `masterLehrgangZulassung` antwortet deshalb bis 30. September 2024 offen. Für Lehrgänge, die nach
dem Recht davor eingerichtet oder begonnen wurden (§ 143 Abs 87 bis 89 und 96), gelten die alten Regeln; die
Fristen dafür rechnet `UG.Uebergangsfristen`.

## Rechtsprechung

* VwGH 4. 2. 2026, ECLI:AT:VWGH:2026:RA2025100167.L00, zu § 70 Abs 1 Z 3 UG (Fassung BGBl. I Nr. 50/2024): Wer kein Studium »mit mindestens 180 ECTS-Anrechnungspunkten« hat, kann nicht zugelassen werden. Die Revision wurde zurückgewiesen.
  Er verweist auf die Materialien (ErlRV 2504 BlgNR 27. GP zu Z 59 und 74): alle Studien, die zur Zulassung
  berechtigen, müssen mindestens 180 ECTS-Punkte umfassen. Der VfGH hatte die Behandlung der Beschwerde
  abgelehnt (E 1532/2025).

## Spannungen

### 180 ECTS gelten nach den Materialien für alle drei Studien
**Art:** Materialien

**Wortlaut:** Die Worte „mit mindestens 180 ECTS-Anrechnungspunkten“ stehen hinter dem dritten Fall der
Aufzählung.

**Rechtsprechung:** VwGH 4. 2. 2026, ECLI:AT:VWGH:2026:RA2025100167.L00; ebenso die Materialien.

**Modell:** `masterLehrgangZulassung` verlangt 180 ECTS für jedes Studium.

## Befunde

* **Ein außerordentliches Masterstudium braucht Studium und Berufserfahrung (`master_ohne_studium`).** Ausnahme
  sind MBA und Executive MBA, wenn das Curriculum die Erfahrung allein genügen lässt und die Vergleichbarkeit
  nachgewiesen ist.
* **Vorbereitungslehrgänge kosten nichts (`vorbereitung_ohne_beitrag`).**

## Annahmen

1. „Mehrjährig“, „einschlägig“, „fachlich in Frage kommend“ und die Vergleichbarkeit sind Wertungen.
2. Der Tag bei Lehrgängen ist der Tag der Zulassung; „bis zur Vollendung“ des Lebensjahres meint: am 20.
   Geburtstag ist es vollendet.
3. § 71 Abs 2 Satz 2 („auf Antrag einen Feststellungsbescheid“) wird nur für die Fälle mit Mitteilungspflicht
   bejaht; für die anderen ist es offen.
4. § 56 Abs 2 Satz 4 („kann in Ausnahmefällen weniger … betragen, wenn dieses … vergleichbar ist“) lässt zwei
   Lesarten: Die Vergleichbarkeit macht den Ausnahmefall aus, oder ein Ausnahmefall kommt dazu. Das Modell bejaht
   nur, wenn beides vorliegt, verneint nur ohne Vergleichbarkeit und antwortet sonst offen.

## Nicht modelliert

* @nicht-modelliert 20002128/p56/abs1/satz1: Einrichtungsberechtigung ohne Tatbestand.
* @nicht-modelliert 20002128/p56/abs1/satz2: Einbindung in die Qualitätssicherung.
* @nicht-modelliert 20002128/p56/abs1/satz3: Qualifikation des Lehrpersonals, Organisation.
* @nicht-modelliert 20002128/p56/abs2/satz1: Zulässigkeit, Lehrgänge auch als außerordentliche Studien einzurichten.
* @nicht-modelliert 20002128/p56/abs3: Zulässige Durchführungsformen, ohne Rechtsfolge.
* @nicht-modelliert 20002128/p56/abs4/satz1: Erlaubnis zur Zusammenarbeit.
* @nicht-modelliert 20002128/p56/abs4/satz3: Inhalt der Kooperationsverträge.
* @nicht-modelliert 20002128/p56/abs4/satz4: Veröffentlichungspflicht der Verträge.
* @nicht-modelliert 20002128/p56/abs5/satz2: Festsetzung der Höhe durch das Rektorat nach den Kosten.
* @nicht-modelliert 20002128/p70/abs1/z2/satz3: Festlegung des Rektorats, welche Ergänzungsprüfungen vor welchen Prüfungen nötig sind.
* @nicht-modelliert 20002128/p70/abs1/z3/satz2: Ermächtigung zu weiteren Voraussetzungen; als Eingabe in Z 3 Satz 1 erfasst.
* @nicht-modelliert 20002128/p70/abs1/z3/satz3: Ermächtigung zu Ergänzungsprüfungen, Ermessen.
* @nicht-modelliert 20002128/p70/abs1/z3/satz4: Festlegung des Rektorats zum Zeitpunkt der Ergänzungsprüfungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 57, 70, 71 UG | `master_ohne_studium`, `vorbereitung_ohne_beitrag`, `mitteilung_nur_drei_faelle`

namespace AustrianLawLean.UG.Ausserordentliche

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)

/-- Seit wann § 56 in der heutigen Fassung gilt. -/
def fassung56 : Datum := ⟨2021, 10, 1⟩

/-- Seit wann § 70 Abs 1 Z 1 bis 4 gilt. -/
def fassung70 : Datum := ⟨2024, 7, 1⟩

/-- Ab diesem Tag gibt es keine Zulassung mehr nach § 70 Abs 1 Z 3 letzter Satz alt (§ 143 Abs 96). -/
def endeAltfassung70 : Datum := ⟨2024, 10, 1⟩

/-- Seit wann § 71 in der heutigen Fassung gilt. -/
def fassung71 : Datum := ⟨2017, 10, 1⟩

/-! ## Lehrgänge (§§ 56, 57) -/

/-- Art eines außerordentlichen Angebots. -/
inductive Lehrgangsart where
  | universitaetslehrgang
  | aoBachelor
  | aoMaster
  | lehrerFortbildungOeffentlich
  | vorbereitungslehrgang
  deriving DecidableEq, Repr

/-- § 56 Abs 2 Satz 2: Ist das außerordentliche Studium dem ordentlichen gleichwertig? Ein Recht zur Zulassung
    folgt daraus nur „nach Maßgabe der weiteren gesetzlichen Bestimmungen“.
    * @key 20002128/p56/abs2/satz2 -/
def gleichwertigMitOrdentlichem (tag : Datum) : Lehrgangsart → Wertung
  | .aoBachelor | .aoMaster => if Datum.le fassung56 tag then .ja else .offen
  | _ => .offen

/-- § 56 Abs 2 Satz 3: Passen die ECTS-Punkte eines außerordentlichen Bachelorstudiums? Genau 180.
    * @key 20002128/p56/abs2/satz3 -/
def bachelorEctsPassen (ects : Nat) : Bool := decide (ects = 180)

/-- § 56 Abs 2 Sätze 3 und 4: Passen die ECTS-Punkte eines außerordentlichen Masterstudiums? 120; weniger nur
    im Ausnahmefall (`ausnahmefall`, siehe Annahme 4) bei Vergleichbarkeit mit mehreren ausländischen Masterstudien. Bei MBA-Lehrgängen, die nach
    § 70 Abs 1 Z 4 allein die Berufserfahrung verlangen, entfällt diese Ausnahme (Z 4 Satz 3).
    * @key 20002128/p56/abs2/satz4
    * @key 20002128/p70/abs1/z4/satz3 -/
def masterEctsPassen (ects : Nat) (zugangNachZ4 : Bool) (ausnahmefall vergleichbar : Wertung) : Wertung :=
  if ects = 120 then .ja
  else if 120 < ects then .nein
  else if zugangNachZ4 || vergleichbar = .nein then .nein
  else if ausnahmefall = .ja && vergleichbar = .ja then .ja
  else .offen

/-- Der akademische Grad, um den es geht. -/
inductive Professional where
  | bachelorProfessional
  | masterProfessional
  | anderer
  deriving DecidableEq, Repr

/-- § 56 Abs 4 Satz 2: Braucht der Lehrgang eine erweiterte Zusammenarbeit mit einer außerhochschulischen
    Bildungseinrichtung? Bei „Professional“-Graden.
    * @key 20002128/p56/abs4/satz2 -/
def kooperationNoetig : Professional → Bool
  | .anderer => false
  | _ => true

/-- § 56 Abs 5 Satz 1 und Abs 6, § 57 Satz 2: Ist ein Lehrgangsbeitrag zu entrichten?
    * @key 20002128/p56/abs5/satz1
    * @key 20002128/p56/abs6
    * @key 20002128/p57/t1/satz2 -/
def lehrgangsbeitrag : Lehrgangsart → Wertung
  | .lehrerFortbildungOeffentlich | .vorbereitungslehrgang => .nein
  | _ => .ja

/-- § 56 Abs 5 Satz 3: Muss der Beitrag ermäßigt oder erlassen werden? Wer gleichzeitig ordentlich an derselben
    Universität studiert, Studienbeihilfe bezieht und beantragt; um welchen Teil, hängt von der
    Leistungsfähigkeit ab.
    * @key 20002128/p56/abs5/satz3 -/
def ermaessigungZuGewaehren (gleichzeitigOrdentlichSelbeUni studienbeihilfe antrag : Bool) : Wertung :=
  if gleichzeitigOrdentlichSelbeUni && studienbeihilfe && antrag then .ja else .offen

/-- § 56 Abs 7: Ist die im Curriculum vorgesehene Höchststudiendauer zulässig? Mindestens die Studienzeit
    zuzüglich zwei Semester.
    * @key 20002128/p56/abs7 -/
def hoechststudiendauerZulaessig (vorgesehenSemester hoechstSemester : Nat) : Bool :=
  decide (vorgesehenSemester + 2 ≤ hoechstSemester)

/-- § 57 Satz 1: Darf die Universität einen Vorbereitungslehrgang einrichten? Die Kunstuniversitäten für ein
    künstlerisches Bachelor- oder Diplomstudium.
    * @key 20002128/p57/t1/satz1 -/
def vorbereitungslehrgangEinrichtbar (kunstuniversitaet kuenstlerischBachelorOderDiplom : Bool) : Wertung :=
  if kunstuniversitaet && kuenstlerischBachelorOderDiplom then .ja else .offen

/-! ## Zulassung zu außerordentlichen Studien (§ 70) -/

/-- § 70 Abs 1 Satz 1: Fehlt eine im Curriculum des Universitätslehrgangs geforderte Voraussetzung, gibt es
    keine Zulassung. Dass sie gelingt, folgt daraus nicht.
    * @key 20002128/p70/abs1/satz1 -/
def lehrgangZulassung (curriculumErfuellt : Wertung) : Wertung :=
  if curriculumErfuellt = .nein then .nein else .offen

/-- § 70 Abs 1 Satz 2, Z 1 und Z 2: Außerordentliches Bachelorstudium. Ohne „Bachelor Professional“ braucht es die
    Voraussetzungen des Curriculums und mehrjährige einschlägige Berufserfahrung (Z 1). Mit „Bachelor Professional“
    genügt eine einschlägige berufliche Qualifikation oder die Berufserfahrung, dazu weitere Voraussetzungen, wenn
    das Curriculum sie verlangt (Z 2); `curriculumErfuellt` meint dort diese weiteren Voraussetzungen. Zu
    „Master Professional“ (kein Bachelorstudium) ist das Ergebnis offen.
    * @key 20002128/p70/abs1/satz2
    * @key 20002128/p70/abs1/z1
    * @key 20002128/p70/abs1/z2/satz1
    * @key 20002128/p70/abs1/z2/satz2 -/
def bachelorLehrgangZulassung (tag : Datum) (grad : Professional) (curriculumErfuellt qualifikation
    berufserfahrung : Wertung) : Wertung :=
  if Datum.lt tag fassung70 then .offen
  else match grad with
    | .anderer => if Wertung.und curriculumErfuellt berufserfahrung = .nein then .nein else .offen
    | .bachelorProfessional =>
      if Wertung.und (Wertung.oder qualifikation berufserfahrung) curriculumErfuellt = .nein then .nein else .offen
    | .masterProfessional => .offen

/-- Was die Bewerberin oder der Bewerber für ein außerordentliches Masterstudium mitbringt. -/
structure Vorbildung where
  /-- Abgeschlossenes Studium: ECTS-Punkte (0, wenn keines). -/
  ects : Nat
  fachlichInFrage : Wertung
  imCurriculumDefiniert : Bool
  berufserfahrung : Wertung
  weitereErfuellt : Wertung
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Z 3 Satz 1: Außerordentliches Masterstudium: ein passendes Studium mit mindestens 180 ECTS
    (VwGH, Materialien) und mehrjährige Berufserfahrung, dazu die weiteren Voraussetzungen des Curriculums.
    Bei MBA und Executive MBA kann das Curriculum nach Z 4 die Berufserfahrung genügen lassen, wenn die
    Vergleichbarkeit nachgewiesen ist.
    * @key 20002128/p70/abs1/z3/satz1
    * @key 20002128/p70/abs1/z4/satz1
    * @key 20002128/p70/abs1/z4/satz2 -/
def masterLehrgangZulassung (tag : Datum) (mbaNurErfahrung : Bool) (vergleichbar : Wertung) (v : Vorbildung) :
    Wertung :=
  if Datum.lt tag endeAltfassung70 then .offen
  else if Wertung.und v.berufserfahrung v.weitereErfuellt = .nein then .nein
  else if mbaNurErfahrung && vergleichbar != .nein then .offen
  else if v.ects < 180 then .nein
  else if v.fachlichInFrage = .nein && !v.imCurriculumDefiniert then .nein
  else .offen

/-- § 70 Abs 2: Ist jemand in diesem Alter zum Vorbereitungslehrgang zulassbar? Längstens bis zur Vollendung des
    20. Lebensjahres. Die Universitäten gemäß § 6 Abs 1 Z 16 bis 21 (Kunstuniversitäten) dürfen im Curriculum ein
    Alter bis 25 vorsehen, „wenn dies auf Grund der Studieninhalte erforderlich ist“ (`erforderlich`). Überschritten:
    nein; sonst sagt das Alter allein kein Ja.
    * @key 20002128/p70/abs2/satz1
    * @key 20002128/p70/abs2/satz2 -/
def vorbereitungslehrgangAlter (geboren tag : Datum) (kunstuniversitaet curriculumBis25 : Bool)
    (erforderlich : Wertung) : Wertung :=
  if vollendetAmAnfang geboren tag 25 then .nein
  else if vollendetAmAnfang geboren tag 20 && !(kunstuniversitaet && curriculumBis25 && erforderlich != .nein) then
    .nein
  else .offen

/-- § 70 Abs 3: Neuerliche Zulassung zu demselben Universitätslehrgang nach dem Erlöschen wegen der letzten
    negativen Wiederholung: ausgeschlossen.
    * @key 20002128/p70/abs3 -/
def neuerlicheLehrgangsZulassung (erloschenWegenLetzterWiederholung : Bool) : Wertung :=
  if erloschenWegenLetzterWiederholung then .nein else .offen

/-! ## Erlöschen (§ 71) -/

/-- Die Gründe des § 71 Abs 1. -/
inductive Grund where
  | abmeldung
  | keineFortsetzungsmeldung
  | letzteWiederholungNegativ
  | verlustOrdentlichesStudiumHg
  | abgeschlossen
  | hoechststudiendauer
  | ausschlussGefaehrdung
  deriving DecidableEq, Repr

/-- § 71 Abs 1: Erlischt die Zulassung zum außerordentlichen Studium? Beim Verlust des ordentlichen Studiums nur
    bei gemeinsam eingerichteten Lehrgängen nach § 39 Abs 1 HG.
    * @key 20002128/p71/abs1/satz1
    * @key 20002128/p71/abs1/z1
    * @key 20002128/p71/abs1/z2
    * @key 20002128/p71/abs1/z3
    * @key 20002128/p71/abs1/z4
    * @key 20002128/p71/abs1/z5
    * @key 20002128/p71/abs1/z6
    * @key 20002128/p71/abs1/z7 -/
def erlischt (tag : Datum) (gemeinsamNachHg : Bool) (g : Grund) : Wertung :=
  if Datum.lt tag fassung71 then .offen
  else match g with
    | .verlustOrdentlichesStudiumHg => if gemeinsamNachHg then .ja else .offen
    | _ => .ja

/-- § 71 Abs 2 Satz 1: Muss das Erlöschen schriftlich mitgeteilt werden? Bei Z 3, 4 und 6 (Z 4 nur bei gemeinsam
    eingerichteten Lehrgängen); für die anderen nennt diese Stelle keine Pflicht.
    * @key 20002128/p71/abs2/satz1 -/
def mitteilungPflicht (tag : Datum) (gemeinsamNachHg : Bool) : Grund → Wertung
  | .letzteWiederholungNegativ | .hoechststudiendauer => if Datum.lt tag fassung71 then .offen else .ja
  | .verlustOrdentlichesStudiumHg => if Datum.lt tag fassung71 || !gemeinsamNachHg then .offen else .ja
  | _ => .offen

/-- § 71 Abs 2 Satz 2: Feststellungsbescheid auf Antrag.
    * @key 20002128/p71/abs2/satz2 -/
def feststellungsbescheidAufAntrag (tag : Datum) (antrag gemeinsamNachHg : Bool) (g : Grund) : Wertung :=
  if antrag then mitteilungPflicht tag gemeinsamNachHg g else .offen

/-! ## Sätze und Beispiele -/

/-- Ohne 180 ECTS-Studium keine Zulassung zum außerordentlichen Masterstudium, außer im MBA-Fall. -/
theorem master_ohne_studium :
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨0, .ja, true, .ja, .ja⟩ = .nein ∧
      masterLehrgangZulassung ⟨2027, 3, 1⟩ true .ja ⟨0, .ja, true, .ja, .ja⟩ = .offen ∧
      masterLehrgangZulassung ⟨2027, 3, 1⟩ true .nein ⟨0, .ja, true, .ja, .ja⟩ = .nein := by decide

/-- Vorbereitungslehrgänge und die öffentliche Lehrerfortbildung kosten keinen Lehrgangsbeitrag. -/
theorem vorbereitung_ohne_beitrag :
    lehrgangsbeitrag .vorbereitungslehrgang = .nein ∧ lehrgangsbeitrag .lehrerFortbildungOeffentlich = .nein ∧
      lehrgangsbeitrag .universitaetslehrgang = .ja ∧ lehrgangsbeitrag .aoMaster = .ja := by decide

/-- Schriftlich mitgeteilt wird nur in drei Fällen. -/
theorem mitteilung_nur_drei_faelle :
    mitteilungPflicht ⟨2027, 3, 1⟩ true .letzteWiederholungNegativ = .ja ∧
      mitteilungPflicht ⟨2027, 3, 1⟩ true .verlustOrdentlichesStudiumHg = .ja ∧
      mitteilungPflicht ⟨2027, 3, 1⟩ true .hoechststudiendauer = .ja ∧
      mitteilungPflicht ⟨2027, 3, 1⟩ true .abmeldung = .offen ∧
      mitteilungPflicht ⟨2027, 3, 1⟩ true .keineFortsetzungsmeldung = .offen ∧
      mitteilungPflicht ⟨2027, 3, 1⟩ true .abgeschlossen = .offen ∧
      mitteilungPflicht ⟨2027, 3, 1⟩ true .ausschlussGefaehrdung = .offen := by decide

example : gleichwertigMitOrdentlichem ⟨2027, 3, 1⟩ .aoBachelor = .ja ∧
    gleichwertigMitOrdentlichem ⟨2027, 3, 1⟩ .aoMaster = .ja ∧
    gleichwertigMitOrdentlichem ⟨2027, 3, 1⟩ .universitaetslehrgang = .offen ∧
    gleichwertigMitOrdentlichem ⟨2021, 10, 1⟩ .aoBachelor = .ja ∧
    gleichwertigMitOrdentlichem ⟨2021, 9, 30⟩ .aoBachelor = .offen := by decide

example : bachelorEctsPassen 180 = true ∧ bachelorEctsPassen 179 = false ∧ bachelorEctsPassen 181 = false := by
  decide

example : masterEctsPassen 120 true .nein .nein = .ja ∧ masterEctsPassen 121 false .ja .ja = .nein ∧
    masterEctsPassen 119 false .ja .ja = .ja ∧ masterEctsPassen 119 false .ja .nein = .nein ∧
    masterEctsPassen 119 false .nein .ja = .offen ∧ masterEctsPassen 119 false .offen .ja = .offen ∧
    masterEctsPassen 119 false .ja .offen = .offen ∧ masterEctsPassen 119 true .ja .ja = .nein := by decide

example : kooperationNoetig .bachelorProfessional = true ∧ kooperationNoetig .masterProfessional = true ∧
    kooperationNoetig .anderer = false := by decide

example : ermaessigungZuGewaehren true true true = .ja ∧ ermaessigungZuGewaehren false true true = .offen ∧
    ermaessigungZuGewaehren true false true = .offen ∧ ermaessigungZuGewaehren true true false = .offen := by
  decide

example : hoechststudiendauerZulaessig 4 6 = true ∧ hoechststudiendauerZulaessig 4 5 = false := by decide

example : vorbereitungslehrgangEinrichtbar true true = .ja ∧ vorbereitungslehrgangEinrichtbar false true = .offen ∧
    vorbereitungslehrgangEinrichtbar true false = .offen := by decide

example : lehrgangZulassung .nein = .nein ∧ lehrgangZulassung .ja = .offen ∧ lehrgangZulassung .offen = .offen := by
  decide

example : bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .anderer .nein .ja .ja = .nein ∧
    bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .anderer .ja .ja .nein = .nein ∧
    bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .anderer .ja .nein .ja = .offen ∧
    bachelorLehrgangZulassung ⟨2024, 7, 1⟩ .anderer .nein .ja .ja = .nein ∧
    bachelorLehrgangZulassung ⟨2024, 6, 30⟩ .anderer .nein .ja .ja = .offen := by decide

example : bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .bachelorProfessional .ja .nein .nein = .nein ∧
    bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .bachelorProfessional .ja .ja .nein = .offen ∧
    bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .bachelorProfessional .ja .nein .ja = .offen ∧
    bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .bachelorProfessional .nein .ja .ja = .nein ∧
    bachelorLehrgangZulassung ⟨2027, 3, 1⟩ .masterProfessional .nein .nein .nein = .offen ∧
    bachelorLehrgangZulassung ⟨2024, 6, 30⟩ .bachelorProfessional .nein .nein .nein = .offen := by decide

example : masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨180, .ja, false, .ja, .ja⟩ = .offen ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨179, .ja, false, .ja, .ja⟩ = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨180, .nein, false, .ja, .ja⟩ = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨180, .nein, true, .ja, .ja⟩ = .offen ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨180, .ja, false, .nein, .ja⟩ = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ true .offen ⟨0, .nein, false, .ja, .nein⟩ = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ true .offen ⟨0, .nein, false, .ja, .ja⟩ = .offen ∧
    masterLehrgangZulassung ⟨2024, 10, 1⟩ false .offen ⟨0, .ja, true, .ja, .ja⟩ = .nein ∧
    masterLehrgangZulassung ⟨2024, 9, 30⟩ false .offen ⟨0, .ja, true, .ja, .ja⟩ = .offen := by decide

example : vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ false false .nein = .nein ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 2⟩ ⟨2027, 3, 1⟩ false false .nein = .offen ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true true .ja = .offen ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true true .offen = .offen ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true true .nein = .nein ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ false true .ja = .nein ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true false .ja = .nein ∧
    vorbereitungslehrgangAlter ⟨2002, 3, 1⟩ ⟨2027, 3, 1⟩ true true .ja = .nein ∧
    vorbereitungslehrgangAlter ⟨2002, 3, 2⟩ ⟨2027, 3, 1⟩ true true .ja = .offen := by decide

example : neuerlicheLehrgangsZulassung true = .nein ∧ neuerlicheLehrgangsZulassung false = .offen := by decide

example : erlischt ⟨2027, 3, 1⟩ false .abmeldung = .ja ∧ erlischt ⟨2027, 3, 1⟩ false .abgeschlossen = .ja ∧
    erlischt ⟨2027, 3, 1⟩ false .verlustOrdentlichesStudiumHg = .offen ∧
    erlischt ⟨2027, 3, 1⟩ true .verlustOrdentlichesStudiumHg = .ja ∧
    erlischt ⟨2017, 10, 1⟩ false .abmeldung = .ja ∧ erlischt ⟨2017, 9, 30⟩ false .abmeldung = .offen := by decide

example : feststellungsbescheidAufAntrag ⟨2027, 3, 1⟩ true false .hoechststudiendauer = .ja ∧
    feststellungsbescheidAufAntrag ⟨2027, 3, 1⟩ false false .hoechststudiendauer = .offen ∧
    feststellungsbescheidAufAntrag ⟨2027, 3, 1⟩ true false .abmeldung = .offen ∧
    feststellungsbescheidAufAntrag ⟨2017, 10, 1⟩ true false .hoechststudiendauer = .ja ∧
    feststellungsbescheidAufAntrag ⟨2017, 9, 30⟩ true false .hoechststudiendauer = .offen := by decide

example : mitteilungPflicht ⟨2027, 3, 1⟩ false .verlustOrdentlichesStudiumHg = .offen ∧
    mitteilungPflicht ⟨2027, 3, 1⟩ false .letzteWiederholungNegativ = .ja ∧
    mitteilungPflicht ⟨2017, 9, 30⟩ true .letzteWiederholungNegativ = .offen ∧
    mitteilungPflicht ⟨2017, 9, 30⟩ true .verlustOrdentlichesStudiumHg = .offen := by decide

example : mitteilungPflicht ⟨2017, 10, 1⟩ true .verlustOrdentlichesStudiumHg = .ja ∧
    feststellungsbescheidAufAntrag ⟨2027, 3, 1⟩ true true .verlustOrdentlichesStudiumHg = .ja ∧
    feststellungsbescheidAufAntrag ⟨2027, 3, 1⟩ true false .verlustOrdentlichesStudiumHg = .offen := by decide

end AustrianLawLean.UG.Ausserordentliche
