import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.SchUG.Wiederholungspruefung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Widerspruch gegen schulische Entscheidungen (§§ 70, 71, 74 SchUG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026 (CC BY 4.0). Schulunterrichtsgesetz (Gesetzesnummer
10009600): § 70 (`NOR40264633`), § 71 (`NOR40256599`), § 74 (`NOR12124161`, geprüft am 27. Dezember 2026). § 71 hat ab 1. September 2027 eine schon
kundgemachte neue Fassung (`NOR40282002`, BGBl. I Nr. 105/2026, Inkrafttreten § 82 Abs 31 Z 3, `NOR40282004`): In Abs 7a
entfallen „erster Instanz“ (zweimal) und „wegen vorgetäuschter Leistungen“ (Abs 7a ist nicht modelliert). Alle übrigen
Absätze, auch die zitierten, sind wörtlich gleich; hier ist die geltende Fassung modelliert.

Zitate:
* **§ 70 Abs 1 lit j SchUG:** „Soweit zur Durchführung von Verfahren andere Organe als die Schulbehörden
  berufen sind, finden die allgemeinen Verfahrensbestimmungen des AVG keine Anwendung und sind in den
  nachstehend angeführten Angelegenheiten die Absätze 2 bis 4 anzuwenden: […] j) Fernbleiben von der
  Schule (§ 45) […]“
* **§ 71 Abs 1 SchUG:** „Gegen Entscheidungen in den Angelegenheiten des § 70 Abs. 1 ist Widerspruch an
  die zuständige Schulbehörde zulässig. Der Widerspruch ist schriftlich (in jeder technisch möglichen
  Form, nicht jedoch mit E-Mail) innerhalb von fünf Tagen bei der Schule, im Falle der
  Externistenprüfungen bei der Prüfungskommission, einzubringen.“
* **§ 71 Abs 2 lit c SchUG** (Auszug): „Gegen die Entscheidung, […] c) dass der Schüler aufgrund einer
  Entscheidung aa) gemäß § 20 Abs. 6, 8 und 10, bb) nach Ablegung von einer oder zwei
  Wiederholungsprüfungen, cc) nach Ablegung der Wiederholung der Semesterprüfung über einen
  Pflichtgegenstand, oder dd) nach Ablegung einer Ausgleichsprüfung über einen Pflichtgegenstand gemäß
  § 30 Abs. 1 bis 5 oder deren Wiederholung, jeweils in Verbindung mit § 25, zum Aufsteigen nicht
  berechtigt ist oder die letzte Stufe der besuchten Schulart nicht erfolgreich abgeschlossen hat, […]
  ist ein Widerspruch an die zuständige Schulbehörde zulässig.“
* **§ 71 Abs 2a SchUG:** „Mit Einbringen des Widerspruches tritt die (provisoriale) Entscheidung der
  Organe in den Angelegenheiten des § 70 Abs. 1 und des § 71 Abs. 2 außer Kraft. In diesen Fällen hat
  die zuständige Schulbehörde das Verwaltungsverfahren einzuleiten und die Entscheidung mit Bescheid zu
  treffen.“
* **§ 71 Abs 3 SchUG:** „Die Frist für die Einbringung des Widerspruchs beginnt im Falle der mündlichen
  Verkündung der Entscheidung mit dieser, im Falle der schriftlichen Ausfertigung der Entscheidung jedoch
  mit der Zustellung.“
* **§ 71 Abs 4 SchUG:** „Die zuständige Schulbehörde hat in den Fällen des Abs. 2, insoweit sich der
  Widerspruch auf behauptete unrichtige Beurteilungen mit „Nicht genügend“ stützt, diese zu überprüfen.
  Wenn die Unterlagen nicht zur Feststellung, daß eine auf „Nicht genügend“ lautende Beurteilung
  unrichtig oder richtig war, ausreichen, ist das Verfahren zu unterbrechen und der Widerspruchswerber zu
  einer kommissionellen Prüfung (Abs. 5) zuzulassen. Die Überprüfung der Beurteilungen bzw. die Zulassung
  zur kommissionellen Prüfung hat auch dann zu erfolgen, wenn deren Ergebnis keine Grundlage für eine
  Änderung der angefochtenen Entscheidung gibt.“
* **§ 71 Abs 6 SchUG:** „Der dem Widerspruch stattgebenden oder diesen abweisenden Entscheidung ist die
  Beurteilung zugrunde zu legen, die die Behörde nach der Überprüfung bzw. die Prüfungskommission nach
  der Durchführung der Prüfung für richtig hält. Sofern diese Beurteilung nicht auf „Nicht genügend“
  lautet, ist ein Zeugnis auszustellen, das diese Beurteilung enthält.“
* **§ 71 Abs 9 SchUG:** „Gegen andere als in Abs. 1 und 2 genannte Entscheidungen von schulischen Organen
  ist ein Widerspruch an die zuständige Schulbehörde nicht zulässig.“
* **§ 71 Abs 2 lit a, b und f SchUG** (Auszug): „Gegen die Entscheidung, a) daß die Einstufungs-, Aufnahms- oder
  Eignungsprüfung nicht bestanden worden ist (§§ 3, 8, 28 bis 31), b) betreffend den Wechsel von Schulstufen
  (§ 17 Abs. 5), […] f) daß eine Reifeprüfung, eine Reife- und Diplomprüfung, eine Diplomprüfung, eine
  Abschlußprüfung, eine Zusatzprüfung oder eine Externistenprüfung nicht bestanden worden ist (§§ 38, 41, 42), […]“
* **§ 74 Abs 1 SchUG:** „Bei der Berechnung von Fristen, die nach Tagen bestimmt sind, wird der Tag nicht
  mitgerechnet, in den der Zeitpunkt oder das Ereignis fällt, nach dem sich der Anfang der Frist richten soll.“
* **§ 74 Abs 3 bis 5 SchUG:** „(3) Der Beginn und Lauf einer Frist wird durch Sonn- oder Feiertage nicht behindert.
  (4) Fällt das Ende einer Frist auf einen Samstag, Sonn- oder Feiertag, so ist der nächste Werktag als letzter
  Tag der Frist anzusehen. (5) Die Tage des Postlaufes werden in die Frist nicht eingerechnet.“
* **§ 9 Abs 6 Satz 2 SchPflG:** „Die Entscheidung des Klassenlehrers (Klassenvorstandes) bzw. des
  Schulleiters ist durch Widerspruch nicht anfechtbar.“ (Erlaubnis zum Fernbleiben für Schulpflichtige;
  `NOR40197109`.)
* **§ 20 Abs 6 Satz 2 SchUG:** siehe `SchUG/Aufsteigen.lean` (`NOR40247612`): Die Entscheidung über die
  Nichtberechtigung zum Aufsteigen ist „spätestens am folgenden Tag unter Angabe der Gründe und
  Beifügung einer Belehrung über die Widerspruchsmöglichkeit dem Schüler bekanntzugeben“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2023/10/0437 (2024-02-12), Rechtssatz** (`ECLI:AT:VWGH:2024:RA2023100437.L01`): Ein Schüler, der nur zur Wiederholungsprüfung antritt und die Entscheidung der Klassenkonferenz am Ende des Unterrichtsjahres nach § 25 Abs 2 nicht mit Widerspruch bekämpft, muss sich »die Unabänderlichkeit der ersten Entscheidung der Klassenkonferenz samt Begründung entgegenhalten lassen« (der VwGH nennt das »eine Art von "Teilrechtskraft"«). **Anwendung:** Wer im Juni genau ein
  „Nicht genügend“ hat und die Klassenkonferenz das Aufsteigen nach § 25 Abs 2 verneint, sollte schon
  diese Entscheidung bekämpfen und nicht nur auf die Wiederholungsprüfung setzen. Das Modell bildet
  diese Bindung nicht ab; in Fall 2.1 (zwei „Nicht genügend“ im Juni) stellt sich die Frage nicht,
  weil § 25 Abs 2 dort im Juni nicht greift.

* **VfGH G 250/2023 (2024-03-04), VfSlg 20.667** (`ECLI:AT:VFGH:2024:G250.2023`, zu § 71 Abs 1) und **VfGH G 31/2024
  (2024-03-12)** (`ECLI:AT:VFGH:2024:G31.2024`, zu § 71 Abs 2): Die fünf Tage sind verfassungsgemäß: »Kein Verstoß gegen den Gleichheitsgrundsatz und das Rechtsstaatsprinzip durch die fünftägige
  Widerspruchsfrist gegen Entscheidungen der Schule im Provisorialverfahren nach dem SchUG«. Der Leitsatz begründet das auch
  damit, dass schon ein »form- und begründungslose[s] Widerspruchsschreiben[]« die Entscheidung außer Kraft setzt.
  Die Anträge hatte das BVwG gestellt, beide sind abgewiesen.
* **BVwG L511 2271736-1 (2024-03-28)** (`ECLI:AT:BVWG:2024:L511.2271736.1.00`): Die Frist begann am Mittwoch, 5. April 2023,
  und endete rechnerisch am Ostersonntag, 9. April; »Als letzter Tag der Frist ist daher der darauf folgende nächste
  Werktag Dienstag 11.04.2023, bis 24:00 Uhr anzusehen.« (`praxis_fristende`)
* **BVwG W227 2320375-1 (2025-10-10)** (`ECLI:AT:BVWG:2025:W227.2320375.1.00`): zugestellt durch Hinterlegung am 1. Juli 2025;
  »Da der Fristablauf auf Sonntag, den 6. Juli 2025, fiel, war Montag, der 7. Juli 2025, der letzte Tag der Frist.«
* **BVwG L511 2286633-1 (2024-04-15)** (`ECLI:AT:BVWG:2024:L511.2286633.1.01`): Die Frist begann am Samstag, 13. Jänner 2024, und
  endete am Mittwoch, 17. Jänner: Ein Wochenende am Beginn verlängert sie nicht.
* **BVwG L523 2290968-1 (2024-05-02)** (`ECLI:AT:BVWG:2024:L523.2290968.1.00`): Nennt die Belehrung der Schule irrtümlich eine
  längere Frist (dort zwei Wochen), gilt der Widerspruch »entsprechend § 61 Abs. 3 AVG auch dann als rechtzeitig
  eingebracht, wenn es innerhalb dieser längeren Frist bei der Schule eingebracht wurde«. Das ist eine einzelne Entscheidung,
  das Modell sagt in diesem Fall `offen` (`falsche_belehrung`).

## Befunde

* **Ein Wochenende am Ende verlängert die Frist (`sechster_tag_je_nach_wochentag`):** Fällt der fünfte Tag auf einen Samstag,
  Sonntag oder Feiertag, zählt noch der nächste Werktag. Der 24. Dezember verschiebt nichts, beim Karfreitag ist es offen.
* **Fünf Tage, schriftlich, nicht per E-Mail, bei der Schule (`zulaessigkeit_beispiele`):** Jede der drei
  Formvoraussetzungen und die Frist sind einzeln entscheidend. Bei Externistenprüfungen geht er an die Prüfungskommission. Die Frist läuft ab der mündlichen
  Verkündung, bei schriftlicher Ausfertigung ab der Zustellung (Abs 3).
* **Nicht jede Entscheidung ist anfechtbar (`erlaubnis_nicht_anfechtbar`):** Die Entscheidung über eine
  Erlaubnis zum Fernbleiben eines Schulpflichtigen ist nach § 9 Abs 6 SchPflG nicht anfechtbar, sonstige
  schulische Entscheidungen nach § 71 Abs 9 nicht. Anfechtbar sind alle Angelegenheiten des § 70 Abs 1 und die Fälle des
  § 71 Abs 2 (`anfechtbare_entscheidungen`).
* **Der Widerspruch hebt die Entscheidung auf Zeit auf (`provisorial_ausser_kraft`):** Mit dem
  Einbringen tritt die Entscheidung der Schule außer Kraft, die Schulbehörde entscheidet mit Bescheid.
* **Die Note entscheidet (`widerspruch_beispiele`):** Wird die „Nicht genügend“-Note bestätigt, bleibt die
  Entscheidung (`richtig_aendert_nichts`); wird sie auf eine positive Note berichtigt (durch Überprüfung
  oder kommissionelle Prüfung), ist ein Zeugnis auszustellen und das Aufsteigen neu zu prüfen: Aus zwei
  Fünfern, davon einem bestätigten, wird so eine Berechtigung nach § 25 Abs 2 oder, bei beiden
  berichtigten, der erfolgreiche Abschluss.

## Spannungen

### Wer nur die Wiederholungsprüfung ablegt, ist an die Entscheidung der Klassenkonferenz vom Juni gebunden
**Art:** Höchstgericht

**Wortlaut:** § 71 Abs 2 lit c SchUG: Gegen die Entscheidung, dass der Schüler aufgrund einer Entscheidung „bb) nach Ablegung von einer oder zwei Wiederholungsprüfungen“ zum Aufsteigen nicht berechtigt ist, „ist ein Widerspruch an die zuständige Schulbehörde zulässig“ (`NOR40256599`). Eine Einschränkung auf die Gründe der ersten Entscheidung steht nicht im Text.

**Rechtsprechung:** VwGH Ra 2023/10/0437, 12.2.2024 (`ECLI:AT:VWGH:2024:RA2023100437.L01`): Der VwGH hält an seiner Rechtsprechung fest, „dass sich ein Schüler, der ausschließlich den Weg der Wiederholungsprüfung beschritten hat, ohne die am Ende des Unterrichtsjahres ergangene Entscheidung der Klassenkonferenz, wonach er zum Aufsteigen in die nächste Schulstufe mangels Erfüllung der Voraussetzungen des § 25 Abs. 2 (dort: lit. c) SchUG 1986 nicht berechtigt sei, zu bekämpfen, die Unabänderlichkeit der ersten Entscheidung der Klassenkonferenz samt Begründung entgegenhalten lassen müsse (eine Art von "Teilrechtskraft").“ Im Fall hatte die Klassenkonferenz im Juni das Aufsteigen verneint (dort wegen § 25 Abs 2 lit a), der Schüler nur die Wiederholungsprüfung abgelegt (Note wieder „Nicht genügend“); das Gericht ging von einer „Verschweigung hinsichtlich des Nichtvorliegens der Voraussetzung“ aus.

**Modell:** Das Modell folgt dem Wortlaut: `aufsteigenNachWH` lässt die Klassenkonferenz nach der Wiederholungsprüfung neu feststellen, unabhängig davon, was sie im Juni festgestellt hat. Nach dem VwGH bliebe die Verneinung vom Juni in diesem Fall bindend. Lean: `spannung_teilrechtskraft_modell` (das Modell berechtigt, obwohl die Konferenz im Juni verneint hat und der Schüler nichts bekämpft hat).

**Annahmen:** (1) Das Fristende richtet sich nach § 74 SchUG, nicht nach § 33 AVG: Der 24. Dezember verschiebt es nicht. Ob der
Karfreitag nach Art 5 EuFrÜb wie ein Feiertag zählt, ist offen (`Grundlagen.Fristende`). Der Eingang ist der Tag, an dem der
Widerspruch bei der Schule einlangt, bei Aufgabe zur Post an die Schule der Aufgabetag (§ 74 Abs 5). Vor 2014 gab es
die Berufung, dann ist das Ergebnis `altesRecht`. Nicht gerechnet ist das Frühjahr 2020. (2) Das Ergebnis der Überprüfung
(Behörde oder Kommission) ist Eingabe: pädagogische Beurteilung ist nicht Sache des Modells.

## Nicht modelliert

* Wer Widerspruch erheben darf: die Eltern oder der eigenberechtigte Schüler (§§ 67, 68 SchUG). § 71 sagt dazu nichts.
* Abs 7a im Einzelnen, die Zuständigkeit der Schulbehörde und das Verfahren nach dem AVG
  (Bescheid, Beschwerde an das Bundesverwaltungsgericht).
* Die kommissionelle Prüfung selbst (Zusammensetzung, § 71 Abs 5); der Verfahrensablauf nach § 70
  Abs 2 bis 4 (Gehör, Ausfertigung, Belehrung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70, 71, 74 SchUG, § 9 Abs 6 SchPflG | `praxis_fristende`, `sechster_tag_je_nach_wochentag`, `anfechtbare_entscheidungen`, `falsche_belehrung`, `erlaubnis_nicht_anfechtbar`, `richtig_aendert_nichts`, `widerspruch_beispiele`

namespace AustrianLawLean.SchUG.Widerspruch

open AustrianLawLean.SchUG.Aufsteigen
open AustrianLawLean.SchUG.Wiederholungspruefung (aufsteigenNachWH)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-- Die Art der angefochtenen Entscheidung. -/
inductive Entscheidung where
  /-- § 71 Abs 2 lit c aa mit § 20 Abs 6: Die Klassenkonferenz verneint das Aufsteigen, oder der Schüler hat die letzte Stufe der Schule nicht erfolgreich abgeschlossen (nicht die Matura). -/
  | nichtAufsteigenKonferenz
  /-- § 71 Abs 2 lit c bb: Nach einer oder zwei Wiederholungsprüfungen besteht keine Berechtigung
      zum Aufsteigen, oder die letzte Stufe der Schule ist nicht erfolgreich abgeschlossen. -/
  | nichtAufsteigenNachWH
  /-- § 71 Abs 2 lit c cc: Wiederholung der Semesterprüfung nicht bestanden, deshalb kein Aufsteigen oder kein Abschluss der letzten Stufe. -/
  | nichtAufsteigenNachSemesterpruefung
  /-- § 71 Abs 2 lit c dd: Ausgleichsprüfung nicht bestanden, deshalb kein Aufsteigen oder kein Abschluss der letzten Stufe. -/
  | nichtAufsteigenNachAusgleichspruefung
  /-- § 71 Abs 2 lit a: Einstufungs-, Aufnahms- oder Eignungsprüfung nicht bestanden. -/
  | aufnahmspruefungNichtBestanden
  /-- § 71 Abs 2 lit b: Wechsel der Schulstufe (§ 17 Abs 5). -/
  | stufenwechsel
  /-- § 71 Abs 2 lit d: Aufnahmsprüfung nach § 31b Abs 3 nicht bestanden. -/
  | aufnahmspruefungLeistungsniveau
  /-- § 71 Abs 2 lit e: Unterricht nach einem anderen Leistungsniveau in der nächsten Schulstufe. -/
  | anderesLeistungsniveau
  /-- § 71 Abs 2 lit g: Ansuchen nach § 26a (Überspringen) nicht voll bewilligt. -/
  | ueberspringen
  /-- § 71 Abs 2 lit h: letzter Antritt zu einer Ausgleichsprüfung nach § 30 Abs 6 nicht bestanden. -/
  | letzteAusgleichspruefung
  /-- § 71 Abs 2 lit f: Reife-, Diplom-, Abschluss-, Zusatz- oder Externistenprüfung nicht bestanden. -/
  | abschlusspruefungNichtBestanden
  /-- § 70 Abs 1 lit a: Aufnahme in die Schule, Übertritt in eine andere Schulart. -/
  | aufnahme
  /-- § 70 Abs 1 lit b: Zulassung zur Aufnahms- oder Eignungsprüfung. -/
  | zulassungAufnahmspruefung
  /-- § 70 Abs 1 lit c: Besuch von Gegenständen, etwa Befreiung, Freigegenstand, Förderunterricht, Nachmittagsbetreuung (§§ 11, 12, 12a). -/
  | gegenstaende
  /-- § 70 Abs 1 lit d: besondere Maßnahmen im Lehrplan bei sonderpädagogischem Förderbedarf. -/
  | lehrplanmassnahmen
  /-- § 70 Abs 1 lit e: Beurteilungsgrundlagen nach § 18 Abs 12. -/
  | beurteilungsgrundlagen
  /-- § 70 Abs 1 lit f: Stundung einer Feststellungsprüfung. -/
  | stundungFeststellungspruefung
  /-- § 70 Abs 1 lit g: Begabungsförderung, Unterricht in einem anderen Semester oder einer anderen Schulstufe. -/
  | begabungsfoerderung
  /-- § 70 Abs 1 lit h: Verlängerung der Höchstdauer des Schulbesuches. -/
  | verlaengerungHoechstdauer
  /-- § 70 Abs 1 lit i: Zulassung zu abschließenden Prüfungen und Externistenprüfungen. -/
  | zulassungAbschlusspruefung
  /-- § 70 Abs 1 lit k: Versetzung in eine Parallelklasse oder einen anderen Lehrgang. -/
  | parallelklasse
  /-- § 70 Abs 1 lit j: Entscheidung über das Fernbleiben nach § 45 SchUG (nicht Schulpflichtige). -/
  | fernbleibenSchUG
  /-- Erlaubnis zum Fernbleiben Schulpflichtiger nach § 9 Abs 6 SchPflG. -/
  | fernbleibenErlaubnisSchulpflichtige
  /-- Andere Entscheidungen schulischer Organe (§ 71 Abs 9). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Gibt es gegen diese Entscheidung einen Widerspruch (§ 71 Abs 1 und 2, Abs 9; § 9 Abs 6 SchPflG)? -/
def anfechtbar : Entscheidung → Bool
  | .fernbleibenErlaubnisSchulpflichtige | .sonstige => false
  | _ => true

/-- § 71 Abs 1 und 2 mit § 74 Abs 1, 3 und 4: Das Ende der fünf Tage ab `beginn` (Tag der mündlichen Verkündung oder der
    Zustellung, § 71 Abs 3; er zählt nicht mit). An einem Samstag, Sonntag oder gesetzlichen Feiertag ist der nächste Werktag
    der letzte Tag; beim Karfreitag offen. -/
def fristende (beginn : Datum) : Ende := Regel.art5.ende argKalender (beginn.toTag + 5)

/-- **Die fünf Tage der Gerichte:** Beginn mit Verkündung oder Zustellung am 4. April 2023 (Ende Dienstag nach Ostern, 11. April),
    am 1. Juli 2025 (Ende Montag, 7. Juli) und am 12. Jänner 2024 (Ende Mittwoch, 17. Jänner). -/
theorem praxis_fristende :
    fristende ⟨2023, 4, 4⟩ = .am (Datum.toTag ⟨2023, 4, 11⟩) ∧
    fristende ⟨2025, 7, 1⟩ = .am (Datum.toTag ⟨2025, 7, 7⟩) ∧
    fristende ⟨2024, 1, 12⟩ = .am (Datum.toTag ⟨2024, 1, 17⟩) := by decide +kernel

/-- Verkündet am Samstag, 19. Dezember 2026: Der 24. Dezember ist der letzte Tag. Zugestellt am Sonntag, 21. März 2027: Der fünfte Tag
    ist der Karfreitag; ob die Frist erst am Dienstag nach Ostern endet, ist offen. -/
theorem heiligabend_und_karfreitag :
    fristende ⟨2026, 12, 19⟩ = .am (Datum.toTag ⟨2026, 12, 24⟩) ∧
    fristende ⟨2027, 3, 21⟩ = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) := by decide +kernel

/-- Ein Widerspruch. -/
structure Widerspruch where
  /-- Tag der mündlichen Verkündung, bei schriftlicher Ausfertigung der Zustellung (§ 71 Abs 3). -/
  beginn : Datum
  /-- Tag, an dem der Widerspruch bei der Schule einlangt oder an sie zur Post gegeben wird (§ 74 Abs 5). -/
  eingang : Datum
  /-- Schriftlich eingebracht. -/
  schriftlich : Bool := true
  /-- Per E-Mail eingebracht (ausgeschlossen). -/
  perEMail : Bool := false
  /-- Bei der richtigen Stelle eingebracht: bei der Schule, bei Externistenprüfungen bei der Prüfungskommission (§ 71 Abs 1 und 2). -/
  beiDerSchule : Bool := true
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung der Zulässigkeit. -/
inductive Zulaessigkeit where
  | zulaessig
  /-- Gegen diese Entscheidung gibt es keinen Widerspruch. -/
  | nichtAnfechtbar
  /-- Die Frist von fünf Tagen ist abgelaufen. -/
  | verfristet
  /-- Verkündung oder Zustellung vor 1. Jänner 2014: Damals gab es die Berufung, hier nicht gerechnet. -/
  | altesRecht
  /-- Form verfehlt: nicht schriftlich, per E-Mail oder nicht bei der Schule. -/
  | formfehler
  /-- Nicht sicher zu beantworten: Der fünfte Tag ist ein Karfreitag und der Widerspruch kommt danach, oder die Schule hat eine längere Frist genannt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 71 Abs 1 und 3, §§ 70, 74, § 9 Abs 6 SchPflG: Zulässigkeit eines Widerspruchs. Feststehende Mängel gehen offenen Fragen vor.
    `laengereFristGenannt`: Die Belehrung der Schule nennt irrtümlich eine längere Frist, und der Widerspruch kommt innerhalb dieser Frist. -/
def zulaessigkeit (e : Entscheidung) (w : Widerspruch) (laengereFristGenannt : Bool := false) : Zulaessigkeit :=
  if !anfechtbar e then .nichtAnfechtbar
  else if Datum.lt w.beginn ⟨2014, 1, 1⟩ then .altesRecht
  else if (fristende w.beginn).rechtzeitig w.eingang.toTag = .nein ∧ laengereFristGenannt = false then .verfristet
  else if !(w.schriftlich && !w.perEMail && w.beiDerSchule) then .formfehler
  else if (fristende w.beginn).rechtzeitig w.eingang.toTag = .ja then .zulaessig
  else .offen

/-- Befund: Die Erlaubnis zum Fernbleiben für Schulpflichtige ist durch Widerspruch nie anfechtbar. -/
theorem erlaubnis_nicht_anfechtbar (w : Widerspruch) (b : Bool) :
    zulaessigkeit .fernbleibenErlaubnisSchulpflichtige w b = .nichtAnfechtbar := by
  simp [zulaessigkeit, anfechtbar]

/-- Gegen alle Entscheidungen nach § 70 Abs 1 und § 71 Abs 2 gibt es den Widerspruch, auch wenn die Schule eine Befreiung, den Förderunterricht oder die Abmeldung von der Betreuung ablehnt. -/
theorem anfechtbare_entscheidungen :
    [Entscheidung.nichtAufsteigenKonferenz, .nichtAufsteigenNachWH, .nichtAufsteigenNachSemesterpruefung, .nichtAufsteigenNachAusgleichspruefung, .aufnahmspruefungNichtBestanden,
      .aufnahmspruefungLeistungsniveau, .anderesLeistungsniveau, .ueberspringen, .letzteAusgleichspruefung, .stufenwechsel, .abschlusspruefungNichtBestanden, .aufnahme,
      .zulassungAufnahmspruefung, .gegenstaende, .lehrplanmassnahmen, .beurteilungsgrundlagen, .stundungFeststellungspruefung, .begabungsfoerderung, .verlaengerungHoechstdauer,
      .zulassungAbschlusspruefung, .parallelklasse, .fernbleibenSchUG].all anfechtbar = true ∧
    anfechtbar .sonstige = false := by decide

/-- Nennt die Schule irrtümlich zwei Wochen, ist der Widerspruch nach acht Tagen nicht sicher verspätet (BVwG L523 2290968-1). Eine E-Mail reicht auch dann nicht. Vor 2014 gilt altes Recht. -/
theorem falsche_belehrung :
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 17⟩, true, false, true⟩ true = .offen ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 17⟩, true, false, true⟩ = .verfristet ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 17⟩, true, true, true⟩ true = .formfehler ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 14⟩, true, false, true⟩ true = .zulaessig ∧
    zulaessigkeit .stufenwechsel ⟨⟨2013, 12, 31⟩, ⟨2014, 1, 2⟩, true, false, true⟩ = .altesRecht ∧
    zulaessigkeit .stufenwechsel ⟨⟨2014, 1, 1⟩, ⟨2014, 1, 2⟩, true, false, true⟩ = .zulaessig := by
  decide +kernel

/-- § 71 Abs 2a: Ist die Entscheidung der Schule noch in Kraft? Nicht mehr, sobald ein Widerspruch
    eingebracht ist. -/
def entscheidungInKraft (widerspruchEingebracht : Bool) : Bool := !widerspruchEingebracht

theorem provisorial_ausser_kraft : entscheidungInKraft true = false ∧ entscheidungInKraft false = true := by
  decide

/-- Beispiele für alle Ausgänge. Verkündet am Mittwoch, 9. September 2026: Der fünfte Tag ist Montag, 14. September. -/
theorem zulaessigkeit_beispiele :
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 14⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenNachWH ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 9⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 15⟩, true, false, true⟩ = .verfristet ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 11⟩, true, true, true⟩ = .formfehler ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 11⟩, false, false, true⟩ = .formfehler ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 11⟩, true, false, false⟩ = .formfehler ∧
    zulaessigkeit .aufnahmspruefungNichtBestanden ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .stufenwechsel ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .abschlusspruefungNichtBestanden ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .aufnahme ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .fernbleibenSchUG ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .sonstige ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, false, true⟩ = .nichtAnfechtbar ∧
    zulaessigkeit .stufenwechsel ⟨⟨2027, 3, 21⟩, ⟨2027, 3, 29⟩, true, false, true⟩ = .offen ∧
    zulaessigkeit .stufenwechsel ⟨⟨2027, 3, 21⟩, ⟨2027, 3, 29⟩, true, true, true⟩ = .formfehler := by
  decide +kernel

/-- **Der sechste Tag kann noch reichen:** Bei Verkündung am Mittwoch, 9. September 2026, ist der sechste Tag zu spät. Bei Verkündung am
    Dienstag, 8. September, ist der fünfte Tag ein Sonntag und der sechste, ein Montag, der letzte Tag der Frist. -/
theorem sechster_tag_je_nach_wochentag :
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 15⟩, true, false, true⟩ = .verfristet ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 8⟩, ⟨2026, 9, 14⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 8⟩, ⟨2026, 9, 15⟩, true, false, true⟩ = .verfristet := by
  decide +kernel

/-! ## Überprüfung der Note (§ 71 Abs 4 bis 6) -/

/-- Der Ausgang der Überprüfung der „Nicht genügend“-Note. -/
inductive Ausgang where
  /-- Die Behörde hält die Note für richtig (Abs 4, 6). -/
  | richtig
  /-- Die Behörde hält die Note nach Überprüfung der Unterlagen für unrichtig und eine andere Note für
      richtig. -/
  | berichtigt (neu : Note)
  /-- Die Unterlagen reichen nicht aus; die kommissionelle Prüfung (Abs 4, 5) ergibt die Note `neu`. -/
  | kommission (neu : Note)
  deriving DecidableEq, Repr

/-- § 71 Abs 6 Satz 1: Die zugrunde zu legende Beurteilung. -/
def Ausgang.note : Ausgang → Note
  | .richtig => .nichtGenuegend
  | .berichtigt n => n
  | .kommission n => n

/-- § 71 Abs 6 Satz 2: Ein Zeugnis ist auszustellen, wenn die Beurteilung nicht „Nicht genügend“ lautet. -/
def Ausgang.zeugnisAusstellen (a : Ausgang) : Bool := a.note != .nichtGenuegend

/-- Das Zeugnis nach dem Widerspruch: Die „Nicht genügend“-Note des angefochtenen Gegenstands wird
    durch die Beurteilung nach Abs 6 ersetzt. -/
def ersetze (z : Zeugnis) (fach : String) (n : Note) : Zeugnis :=
  z.map fun g => if istNG g && g.name == fach then { g with note := some n } else g

/-- Aufsteigen nach der Entscheidung über den Widerspruch (§ 71 Abs 6 mit § 25): Das Zeugnis trägt die
    Beurteilung nach Abs 6; die Klassenkonferenz stellt gegebenenfalls (Abs 2 lit c) neu fest. -/
def nachWiderspruch (ctx : Kontext) (z : Zeugnis) (fach : String) (a : Ausgang) (konferenz : Bool) :
    Aufstieg :=
  aufsteigen ctx (ersetze z fach a.note) konferenz

/-- Befund: Wird die „Nicht genügend“-Note bestätigt, ändert sich am Zeugnis nichts. -/
theorem richtig_aendert_nichts (z : Zeugnis) (fach : String) : ersetze z fach Ausgang.richtig.note = z := by
  unfold ersetze Ausgang.note
  induction z with
  | nil => rfl
  | cons g gs ih =>
    simp only [List.map_cons, ih]
    by_cases h : istNG g && g.name == fach
    · have hg : g.note = some .nichtGenuegend := by
        simp only [Bool.and_eq_true, istNG, beq_iff_eq] at h
        exact h.1
      simp only [h, ite_true]
      cases g
      simp_all
    · simp [h]

/-- Befund: Eine bestätigte Note kann das Aufsteigen nicht verbessern (das Zeugnis bleibt gleich). -/
theorem bestaetigt_gleiches_ergebnis (ctx : Kontext) (z : Zeugnis) (fach : String) (k : Bool) :
    nachWiderspruch ctx z fach .richtig k = aufsteigen ctx z k := by
  unfold nachWiderspruch
  rw [richtig_aendert_nichts]

/-- Beispiele: Ein Zeugnis mit zwei „Nicht genügend“ (Mathematik, Latein) in einer AHS. Wird eine
    Note bestätigt, bleibt es bei der Nichtberechtigung; wird eine berichtigt, bleibt ein „Nicht
    genügend“ und die Klassenkonferenz entscheidet (§ 25 Abs 2); werden beide berichtigt, ist die
    Stufe erfolgreich; eine bestätigte, die andere nach kommissioneller Prüfung „Genügend“. -/
theorem widerspruch_beispiele :
    nachWiderspruch ahs zweiFuenfer "Mathematik" .richtig true = .nichtBerechtigt ∧
    nachWiderspruch ahs zweiFuenfer "Mathematik" (.berichtigt .genuegend) true
      = .berechtigtMitEinemNG ∧
    nachWiderspruch ahs zweiFuenfer "Mathematik" (.berichtigt .genuegend) false
      = .nichtBerechtigt ∧
    nachWiderspruch ahs (ersetze zweiFuenfer "Mathematik" .genuegend) "Latein" (.kommission .genuegend)
      false = .erfolgreich ∧
    nachWiderspruch ahs einFuenfer "Mathematik" (.kommission .gut) false = .erfolgreich ∧
    (Ausgang.richtig).zeugnisAusstellen = false ∧
    (Ausgang.kommission .genuegend).zeugnisAusstellen = true ∧
    (Ausgang.berichtigt .nichtGenuegend).zeugnisAusstellen = false := by
  decide

/-- Spannung (VwGH Ra 2023/10/0437): Mit einem „Nicht genügend“ verneint die Klassenkonferenz im Juni
    das Aufsteigen (`kVorher = false`), die Schülerin legt nur die Wiederholungsprüfung ab (wieder
    „Nicht genügend“). Das Modell lässt die Konferenz danach neu feststellen (`kNachher = true`) und
    berechtigt; nach der „Teilrechtskraft“ des VwGH bliebe es bei der Verneinung. -/
theorem spannung_teilrechtskraft_modell :
    aufsteigenNachWH ahs einFuenfer false true [("Mathematik", .nichtGenuegend)] =
      .berechtigtMitEinemNG ∧
    aufsteigen ahs einFuenfer false = .nichtBerechtigt := by
  decide

end AustrianLawLean.SchUG.Widerspruch
