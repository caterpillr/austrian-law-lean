import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.HG.Fristen

/-!
# Hochschulgesetz 2005: Beurlaubung, Erlöschen bei außerordentlichen Studien, Wartezeit, Ausscheiden aus dem Dienst (§§ 36, 52, 58, 59, 61 HG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 36 (`NOR40232412`), § 52 (`NOR40261651`), § 58 (`NOR40232444`), § 59 (`NOR40282030`),
§ 61 (`NOR40282031`), § 80 (`NOR40282034`).

Zitate:
* **§ 36 Sätze 1 und 2 HG:** „Das Studienjahr beginnt am 1. Oktober und endet am 30. September des Folgejahres. Es
  besteht aus dem Wintersemester, das am 1. Oktober beginnt und am 28. bzw. 29. Februar endet, und dem
  Sommersemester, das am 1. März beginnt und am 30. September endet, jeweils einschließlich der
  lehrveranstaltungsfreien Zeiten.“
* **§ 52 Abs 6 letzter Satz HG (Auszug):** „ist eine neuerliche Zulassung zu diesem Studium an derselben
  Pädagogischen Hochschule oder bei gemeinsam eingerichteten Studien an denselben beteiligten Bildungseinrichtungen
  erst nach Ablauf von zwei Studienjahren zulässig.“
* **§ 58 Abs 1 HG:** „Studierende sind auf Antrag für ein oder mehrere Semester wegen 1. Leistung eines Präsenz-,
  Ausbildungs- oder Zivildienstes oder 2. Erkrankung, die nachweislich am Studienfortschritt hindert, oder 3.
  Schwangerschaft oder 4. Kinderbetreuungspflichten oder anderen gleichartigen Betreuungspflichten oder 5.
  Ableistung eines freiwilligen sozialen Jahres oder 6. vorübergehende Beeinträchtigung im Zusammenhang mit einer
  Behinderung bescheidmäßig zu beurlauben. Weitere Gründe können in der Satzung festgelegt werden.“
* **§ 58 Abs 2 HG:** „Die Beurlaubung ist bis längstens zum Beginn des jeweiligen Semesters zu beantragen. Bei
  unvorhergesehenem und unabwendbarem Eintritt eines Beurlaubungsgrundes gemäß Abs. 1 Z 2 bis 4 und 6 kann die
  Beurlaubung auch während des Semesters beantragt werden. Bis zum Zeitpunkt der Beurlaubung erbrachte
  Studienleistungen (insbesondere abgeschlossene Lehrveranstaltungen und Prüfungen) bleiben gültig.“
* **§ 58 Abs 3 HG (Auszug):** „Während der Beurlaubung bleibt die Zulassung zum Studium aufrecht. Die Teilnahme an
  Lehrveranstaltungen, die Ablegung von Prüfungen sowie die Einreichung und Beurteilung wissenschaftlicher sowie
  künstlerischer Arbeiten ist unzulässig.“
* **§ 61 Abs 1 HG (Auszug):** „6. die im Curriculum eines Hochschullehrganges festgelegte Höchststudiendauer
  überschreitet“ und „8. im Hochschullehrgang für Absolventinnen und Absolventen für das Lehramt Sekundarstufe
  (Allgemeinbildung) aus dem Dienstverhältnis als Lehrerin oder Lehrer ausscheidet mit Ausnahme des Falls der
  Beendigung eines auf bestimmte Zeit eingegangenen Dienstverhältnisses durch Zeitablauf“; „die Zulassung erlischt mit Ende des Semesters des
  Ausscheidens, bei vorzeitiger Auflösung gemäß § 34 Abs. 3 des Vertragsbedienstetengesetzes 1948 jedoch mit dem
  Zeitpunkt der Auflösung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 80 Abs 20 Z 2 und 4 HG: § 58 Abs 2 in der Fassung BGBl. I Nr. 93/2021 und § 52 Abs 6 gelten ab dem Studienjahr
2022/23 (`neuesRechtAb` = 1. Oktober 2022). Die frühere Fassung von § 58 Abs 2 (`NOR40232437`) ließ den Antrag bei
jedem gesetzlichen Grund (Z 1 bis 6) bis zum Ende der Nachfrist des Semesters zu. § 80 Abs 27 HG: § 59 Abs 1 Z 9 und § 61 Abs 1 Z 8 in der Fassung BGBl. I Nr. 105/2026 gelten ab dem
3. Dezember 2026 (`ausscheidenNeuAb`). Davor (`NOR40237296`, `NOR40237322`) erlosch die Zulassung nur beim Ausscheiden
„aufgrund einer vorzeitigen Auflösung (Entlassung) oder einer Kündigung durch den Dienstgeber“.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, Rechtssätze): „HG §58“ und „HG §61“ bei VwGH und VfGH 0
Treffer, beim BVwG zu § 58 eine Entscheidung.

* BVwG 14. 9. 2026, W208 2350516-1 (ECLI:AT:BVWG:2026:W208.2350516.1.00): § 58 sehe bei Zivildienst eine
  bescheidmäßige Beurlaubung auf Antrag vor, in der die Hochschule den Studienplatz zu erhalten habe (Wiedergabe,
  nicht wörtlich). Das Modell folgt dem Wortlaut; die Entscheidung bestätigt ihn nur.

## Lesarten

* **„Zwei Studienjahre“ (§ 52 Abs 6):** Ob das laufende Studienjahr, in dem die Zulassung erlischt, schon zählt,
  sagt der Text nicht. Bis zum 1. Oktober zwei Jahre nach Beginn dieses Studienjahres ist die neue Zulassung
  jedenfalls gesperrt, ab dem 1. Oktober drei Jahre danach jedenfalls möglich, dazwischen `offen`.
* **Antrag „bis längstens zum Beginn“:** Der erste Tag des Semesters (1. Oktober bzw. 1. März, § 36) zählt noch als
  rechtzeitig; ob der Antrag an einem freien Tag auch später eingebracht werden kann, ist hier nicht gerechnet, das
  Modell gibt an den folgenden Tagen bis zum nächsten Werktag `offen`.

## Befunde

* **Vor dem 3. Dezember 2026 kostet die eigene Kündigung die Zulassung nicht (`eigene_kuendigung_alt_neu`):** Beim
  Ausscheiden aus dem Dienst nach § 59 Abs 1 Z 9 und § 61 Abs 1 Z 8 hat BGBl. I Nr. 105/2026 den Tatbestand
  erweitert. `Erloeschen.gruende` rechnet die neue Fassung und nimmt das Ausscheiden als Tatsache; für Fälle vor dem
  3. Dezember 2026 muss die Eingabe nach `ausscheidenLoescht` gesetzt werden.

## Nicht modelliert

* Die weiteren Beurlaubungsgründe der Satzung im Einzelnen (Eingabe `satzung`).
* Ob ein Grund unvorhergesehen und unabwendbar ist, ob eine Erkrankung hindert und ob eine Beeinträchtigung
  vorübergehend ist: Eingaben.
* Der Zeitpunkt des Erlöschens beim Ausscheiden aus dem Dienst (§ 61 Abs 1 Z 8: Ende des Semesters, bei vorzeitiger
  Auflösung sofort).
* § 61 Abs 2 außer der Mitteilungspflicht (Feststellungsbescheid auf Antrag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 52, 58, 59, 61 HG | `wehrdienst_nicht_waehrend`, `wartezeit_grenzen`, `eigene_kuendigung_alt_neu`, `zeitablauf_nie`

namespace AustrianLawLean.HG.Beurlaubung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HG.Fristen (Semesterart bisStichtag)

/-- § 80 Abs 20 Z 4 HG: Beginn des Studienjahres 2022/23. -/
def neuesRechtAb : Datum := ⟨2022, 10, 1⟩

/-! ## § 36: Semester -/

/-- § 36 Satz 2 HG: erster Tag des Semesters im Kalenderjahr `j` (1. Oktober bzw. 1. März). -/
def semesterBeginn : Semesterart → Nat → Datum
  | .winter, j => ⟨j, 10, 1⟩
  | .sommer, j => ⟨j, 3, 1⟩

/-- § 36 Satz 2 HG: letzter Tag des Semesters, das im Kalenderjahr `j` beginnt (28. bzw. 29. Februar des
    Folgejahres oder 30. September). -/
def semesterEnde : Semesterart → Nat → Datum
  | .winter, j => ⟨j + 1, 2, Datum.tageImMonat (j + 1) 2⟩
  | .sommer, j => ⟨j, 9, 30⟩

/-- § 36 Sätze 1 und 2 HG: Kalenderjahr, in dem das Studienjahr beginnt, zu dem der Tag `d` gehört. -/
def studienjahrBeginn (d : Datum) : Nat := if 10 ≤ d.monat then d.jahr else d.jahr - 1

example : studienjahrBeginn ⟨2026, 10, 1⟩ = 2026 ∧ studienjahrBeginn ⟨2027, 9, 30⟩ = 2026 ∧
    studienjahrBeginn ⟨2027, 2, 28⟩ = 2026 := by decide

/-! ## § 58 Abs 1 und 2: Gründe und Antrag -/

/-- Die Beurlaubungsgründe des § 58 Abs 1 und ein Grund der Satzung. -/
inductive Grund where
  | praesenzZivildienst
  | erkrankung
  | schwangerschaft
  | betreuung
  | freiwilligesSozialjahr
  | behinderung
  | satzung
  deriving DecidableEq

/-- § 58 Abs 2 Satz 2 HG: Gründe, bei denen der Antrag auch während des Semesters möglich ist (Z 2 bis 4 und 6). -/
def Grund.waehrendMoeglich : Grund → Bool
  | .erkrankung | .schwangerschaft | .betreuung | .behinderung => true
  | .praesenzZivildienst | .freiwilligesSozialjahr | .satzung => false

/-- § 58 Abs 1 Z 1 bis 6 HG (frühere Fassung `NOR40232437`): gesetzliche Gründe vor dem Studienjahr 2022/23. -/
def Grund.gesetzlichAlt : Grund → Bool
  | .praesenzZivildienst | .erkrankung | .schwangerschaft | .betreuung | .freiwilligesSozialjahr | .behinderung => true
  | .satzung => false

/-- Angaben zum Antrag auf Beurlaubung. -/
structure Antrag where
  /-- Der Grund. -/
  grund : Grund
  /-- Das Semester, für das beurlaubt werden soll. -/
  semester : Semesterart
  /-- Kalenderjahr, in dem das Semester beginnt. -/
  jahr : Nat
  /-- Tag der Antragstellung. -/
  antrag : Datum
  /-- Der Grund trat unvorhergesehen und unabwendbar ein. -/
  unvorhergesehen : Wertung

/-- § 58 Abs 2 HG: Ist der Antrag rechtzeitig? Bis zum Semesterbeginn `ja`; danach nur bei unvorhergesehenem Grund
    nach Z 2 bis 4 oder 6 und nur während des Semesters. Vor dem Studienjahr 2022/23 lief die Frist bei gesetzlichen
    Gründen bis zum Ende der Nachfrist; deren damalige Dauer ist nicht gelesen (`offen` bis zum Semesterende). Für Gründe
    der Satzung nach Semesterbeginn sagt Abs 2 nichts (`nein` für den Weg während des Semesters). -/
def rechtzeitig (a : Antrag) : Wertung :=
  let beginn := semesterBeginn a.semester a.jahr
  if Datum.le a.antrag beginn then .ja
  else if Datum.le neuesRechtAb beginn then
    let spaet := bisStichtag beginn a.antrag
    if a.grund.waehrendMoeglich && Datum.le a.antrag (semesterEnde a.semester a.jahr)
    then spaet.oder a.unvorhergesehen else spaet
  else if a.grund.gesetzlichAlt then
    if Datum.le a.antrag (semesterEnde a.semester a.jahr) then .offen else .nein
  else .nein

/-- **Satz (Allaussage):** Ein Antrag bis zum Semesterbeginn ist immer rechtzeitig, für jeden Grund. -/
theorem bis_beginn_rechtzeitig (a : Antrag) (h : Datum.le a.antrag (semesterBeginn a.semester a.jahr) = true) :
    rechtzeitig a = .ja := by
  simp [rechtzeitig, h]

/-- **Befund:** Wer Wehr- oder Zivildienst leistet, kann die Beurlaubung nach neuem Recht nicht während des Semesters
    beantragen: Am 2. November 2026 ist der Antrag zu spät, wie überraschend die Einberufung auch war. -/
theorem wehrdienst_nicht_waehrend (u : Wertung) :
    rechtzeitig ⟨.praesenzZivildienst, .winter, 2026, ⟨2026, 11, 2⟩, u⟩ = .nein := by
  cases u <;> decide +kernel

/-- Beispiele: bis 1. Oktober `ja`; später bei Erkrankung nur, wenn unvorhergesehen; bei Sozialjahr nie (ab
    nächstem Werktag); nach altem Recht (2021) im Semester `offen`. -/
theorem beispiel_antrag :
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2026, 10, 1⟩, .nein⟩ = .ja ∧
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2026, 11, 2⟩, .ja⟩ = .ja ∧
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2026, 11, 2⟩, .nein⟩ = .nein ∧
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2026, 11, 2⟩, .offen⟩ = .offen ∧
    rechtzeitig ⟨.freiwilligesSozialjahr, .winter, 2026, ⟨2026, 11, 2⟩, .ja⟩ = .nein ∧
    rechtzeitig ⟨.praesenzZivildienst, .winter, 2021, ⟨2021, 10, 29⟩, .ja⟩ = .offen ∧
    rechtzeitig ⟨.praesenzZivildienst, .winter, 2021, ⟨2022, 3, 1⟩, .ja⟩ = .nein ∧
    rechtzeitig ⟨.behinderung, .winter, 2021, ⟨2021, 10, 29⟩, .ja⟩ = .offen ∧
    rechtzeitig ⟨.satzung, .winter, 2021, ⟨2021, 10, 29⟩, .ja⟩ = .nein ∧
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2027, 2, 26⟩, .ja⟩ = .ja ∧
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2027, 5, 3⟩, .ja⟩ = .nein := by decide +kernel

/-! ## § 58 Abs 3: Wirkung -/

/-- § 58 Abs 3 Satz 3 HG: Sind Teilnahme an Lehrveranstaltungen, Prüfungen und die Einreichung oder Beurteilung
    wissenschaftlicher oder künstlerischer Arbeiten zulässig? Während der Beurlaubung `nein`; ohne Beurlaubung sagt
    § 58 nichts (`offen`). -/
def studienleistungZulaessig (beurlaubt : Bool) : Wertung := if beurlaubt then .nein else .offen

example : studienleistungZulaessig true = .nein ∧ studienleistungZulaessig false = .offen := by decide

/-- § 58 Abs 2 Satz 3 HG: Bis zur Beurlaubung erbrachte Leistungen bleiben gültig. -/
def leistungGueltig (erbracht beurlaubungAb : Datum) : Wertung :=
  if Datum.le erbracht beurlaubungAb then .ja else .offen

example : leistungGueltig ⟨2026, 10, 20⟩ ⟨2026, 11, 2⟩ = .ja ∧ leistungGueltig ⟨2026, 11, 3⟩ ⟨2026, 11, 2⟩ = .offen := by
  decide

/-! ## § 52 Abs 6 letzter Satz: Wartezeit nach Z 2a -/

/-- § 52 Abs 6 letzter Satz HG: Ist nach dem Erlöschen nach § 59 Abs 1 Z 2a am Tag `erloschen` eine neue Zulassung
    zu demselben Studium an derselben Hochschule am Tag `antrag` gesperrt? `ja` vor dem 1. Oktober zwei Jahre nach
    Beginn des Studienjahres des Erlöschens, `nein` ab dem 1. Oktober drei Jahre danach, dazwischen `offen` (Lesart).
    `offen` auch bei einem Erlöschen vor dem 1. Oktober 2022 (§ 52 Abs 6 gilt ab 2022/23) und bei einem Antrag vor dem
    Erlöschen.
    Für die Sperre nach den anderen Gründen siehe `HG.Zulassung`. -/
def gesperrtNachMindestleistung (erloschen antrag : Datum) : Wertung :=
  let j := studienjahrBeginn erloschen
  if Datum.lt erloschen neuesRechtAb || Datum.lt antrag erloschen then .offen
  else if Datum.lt antrag ⟨j + 2, 10, 1⟩ then .ja
  else if Datum.lt antrag ⟨j + 3, 10, 1⟩ then .offen
  else .nein

/-- **Befund:** Die Zulassung erlischt am 1. November 2026 (Studienjahr 2026/27): bis 30. September 2028 gesperrt,
    vom 1. Oktober 2028 bis 30. September 2029 offen, ab 1. Oktober 2029 nicht mehr gesperrt. -/
theorem wartezeit_grenzen :
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2028, 9, 30⟩ = .ja ∧
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2028, 10, 1⟩ = .offen ∧
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2029, 9, 30⟩ = .offen ∧
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2029, 10, 1⟩ = .nein ∧
    gesperrtNachMindestleistung ⟨2027, 4, 1⟩ ⟨2028, 9, 30⟩ = .ja ∧
    gesperrtNachMindestleistung ⟨2020, 3, 1⟩ ⟨2021, 3, 1⟩ = .offen ∧
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2026, 10, 1⟩ = .offen := by decide

/-! ## § 59 Abs 1 Z 9 und § 61 Abs 1 Z 8: Ausscheiden aus dem Dienstverhältnis -/

/-- § 80 Abs 27 HG: Tag, ab dem die erweiterte Fassung (BGBl. I Nr. 105/2026) gilt. -/
def ausscheidenNeuAb : Datum := ⟨2026, 12, 3⟩

/-- Wie das Dienstverhältnis als Lehrerin oder Lehrer endet. -/
inductive Beendigung where
  /-- Vorzeitige Auflösung (Entlassung). -/
  | entlassung
  /-- Kündigung durch den Dienstgeber. -/
  | kuendigungDienstgeber
  /-- Kündigung durch die Lehrerin oder den Lehrer selbst. -/
  | eigeneKuendigung
  /-- Einvernehmliche Lösung. -/
  | einvernehmlich
  /-- Ein befristetes Dienstverhältnis endet durch Zeitablauf. -/
  | zeitablaufBefristet
  deriving DecidableEq

/-- § 80 Abs 21 Z 1 HG: § 59 Abs 1 Z 9 und § 61 Abs 1 Z 8 in der Fassung BGBl. I Nr. 177/2021 traten mit
    1. Oktober 2021 in Kraft. -/
def ausscheidenAb : Datum := ⟨2021, 10, 1⟩

/-- § 59 Abs 1 Z 9 und § 61 Abs 1 Z 8 HG: Löst die Beendigung am Tag `tag` das Erlöschen aus? Vorausgesetzt ist, dass
    das Studium unter die Ziffer fällt (Z 9: Bachelorstudium Sekundarstufe (Berufsbildung) in den dort genannten
    Fachbereichen oder ergänzende Studien; Z 8: Hochschullehrgang für das Lehramt Sekundarstufe (Allgemeinbildung)).
    Seit dem 3. Dezember 2026 jede außer dem Zeitablauf; davor nur Entlassung und Kündigung durch den Dienstgeber.
    `none` vor dem 1. Oktober 2021. -/
def ausscheidenLoescht (tag : Datum) (b : Beendigung) : Option Bool :=
  if Datum.lt tag ausscheidenAb then none
  else if Datum.le ausscheidenNeuAb tag then some (b != .zeitablaufBefristet)
  else some (b == .entlassung || b == .kuendigungDienstgeber)

/-- **Befund:** Die eigene Kündigung löst am 2. Dezember 2026 kein Erlöschen aus, am 3. Dezember schon. -/
theorem eigene_kuendigung_alt_neu :
    ausscheidenLoescht ⟨2026, 12, 2⟩ .eigeneKuendigung = some false ∧
    ausscheidenLoescht ⟨2026, 12, 3⟩ .eigeneKuendigung = some true := by decide

/-- **Satz (Allaussage):** Der Zeitablauf löst zu keinem Zeitpunkt ein Erlöschen aus. -/
theorem zeitablauf_nie (d : Datum) : ausscheidenLoescht d .zeitablaufBefristet ≠ some true := by
  unfold ausscheidenLoescht
  split
  · simp
  · split <;> decide

/-- **Satz (Allaussage):** Was vor dem 3. Dezember 2026 zum Erlöschen führte, führt auch danach dazu. -/
theorem neu_umfasst_alt (b : Beendigung) (alt neu : Datum) (ha : Datum.le ausscheidenNeuAb alt = false)
    (hn : Datum.le ausscheidenNeuAb neu = true) (hab : Datum.lt neu ausscheidenAb = false)
    (h : ausscheidenLoescht alt b = some true) : ausscheidenLoescht neu b = some true := by
  unfold ausscheidenLoescht at *
  split at h
  · simp at h
  · rw [ha] at h
    rw [hab, hn]
    cases b <;> simp_all

example : ausscheidenLoescht ⟨2026, 12, 2⟩ .entlassung = some true ∧
    ausscheidenLoescht ⟨2026, 12, 2⟩ .einvernehmlich = some false ∧
    ausscheidenLoescht ⟨2026, 12, 3⟩ .einvernehmlich = some true ∧
    ausscheidenLoescht ⟨2025, 1, 1⟩ .kuendigungDienstgeber = some true ∧
    ausscheidenLoescht ⟨2021, 9, 30⟩ .entlassung = none := by decide

/-! ## § 61 Abs 1: Erlöschen bei außerordentlichen Studien -/

/-- Die Gründe des § 61 Abs 1. -/
inductive Grund61 where
  | abmeldung
  | meldungUnterlassen
  | letzteWiederholung
  | ordentlichesStudiumErloschen
  | abschluss
  | hoechststudiendauer
  | ausschluss
  | ausscheidenDienst
  deriving DecidableEq

/-- Die Tatsachen für § 61 Abs 1. -/
structure Ausserordentlich where
  /-- Z 1. -/
  abgemeldet : Bool
  /-- Z 2. -/
  meldungUnterlassen : Bool
  /-- Z 3. -/
  letzteWiederholungNegativ : Bool
  /-- Z 4: gleichzeitig ordentlich zugelassen (§ 52f Abs 2 letzter Satz) und dort erloschen nach § 59 Abs 1 Z 1, 2,
      3, 4, 5, 7, 8, 9 oder Abs 2. -/
  ordentlichErloschen : Bool
  /-- Z 5. -/
  abgeschlossen : Bool
  /-- Z 6: Semester im Hochschullehrgang. -/
  semester : Nat
  /-- Z 6: im Curriculum festgelegte Höchststudiendauer in Semestern, `none`, wenn keine festgelegt ist. -/
  hoechstdauer : Option Nat
  /-- Z 7. -/
  ausgeschlossen : Bool
  /-- Z 8: Ende des Dienstverhältnisses, wenn im betreffenden Hochschullehrgang, mit Tag. -/
  dienstende : Option (Datum × Beendigung)

/-- § 61 Abs 1 HG: die erfüllten Gründe, soweit das Modell sie feststellt (ein Ausscheiden vor dem 1. Oktober 2021 wird
    nicht beurteilt). Der Zeitpunkt des Erlöschens ist nicht gerechnet. -/
def gruende61 (s : Ausserordentlich) : List Grund61 :=
  (if s.abgemeldet then [Grund61.abmeldung] else []) ++
  (if s.meldungUnterlassen then [Grund61.meldungUnterlassen] else []) ++
  (if s.letzteWiederholungNegativ then [Grund61.letzteWiederholung] else []) ++
  (if s.ordentlichErloschen then [Grund61.ordentlichesStudiumErloschen] else []) ++
  (if s.abgeschlossen then [Grund61.abschluss] else []) ++
  (if s.hoechstdauer.any (fun h => decide (h < s.semester)) then [Grund61.hoechststudiendauer] else []) ++
  (if s.ausgeschlossen then [Grund61.ausschluss] else []) ++
  (if s.dienstende.any (fun p => ausscheidenLoescht p.1 p.2 == some true) then [Grund61.ausscheidenDienst] else [])

/-- § 61 Abs 2 HG: Ist das Erlöschen aus diesem Grund schriftlich mitzuteilen? Für Z 3, 4, 6 und 8 `some true`; zu den
    anderen Gründen sagt Abs 2 nichts (`none`). -/
def mitteilungspflichtig : Grund61 → Option Bool
  | .letzteWiederholung | .ordentlichesStudiumErloschen | .hoechststudiendauer | .ausscheidenDienst => some true
  | .abmeldung | .meldungUnterlassen | .abschluss | .ausschluss => none

/-- **Satz (Allaussage, ausgewiesen):** Mitzuteilen sind jedenfalls die vier genannten Gründe. -/
theorem mitteilung_61 (g : Grund61) : mitteilungspflichtig g = some true ↔
    g = .letzteWiederholung ∨ g = .ordentlichesStudiumErloschen ∨ g = .hoechststudiendauer ∨
    g = .ausscheidenDienst := by
  cases g <;> simp [mitteilungspflichtig]

/-- Beispiele: genau die Höchstdauer genügt nicht, ein Semester darüber schon; ohne festgelegte Höchstdauer nie;
    eigene Kündigung erst ab 3. Dezember 2026. -/
theorem beispiel_61 :
    gruende61 ⟨false, false, false, false, false, 4, some 4, false, none⟩ = [] ∧
    gruende61 ⟨false, false, false, false, false, 5, some 4, false, none⟩ = [.hoechststudiendauer] ∧
    gruende61 ⟨false, false, false, false, false, 9, none, false, none⟩ = [] ∧
    gruende61 ⟨true, false, false, false, false, 1, none, false, some (⟨2026, 12, 2⟩, .eigeneKuendigung)⟩ = [.abmeldung] ∧
    gruende61 ⟨false, false, false, false, false, 1, none, false, some (⟨2026, 12, 3⟩, .eigeneKuendigung)⟩ =
      [.ausscheidenDienst] ∧
    gruende61 ⟨false, true, true, true, true, 1, none, true, none⟩ =
      [.meldungUnterlassen, .letzteWiederholung, .ordentlichesStudiumErloschen, .abschluss, .ausschluss] := by decide

end AustrianLawLean.HG.Beurlaubung
