import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz: Versorgungsauftrag der Gemeinde und Sonderformen (§§ 17a, 19a)

Wortlaut aus dem RIS (Gesetzesnummer 20000229), CC BY 4.0. § 17a Dokumentnummer LKT40011277 (seit 1. Jänner 2017), § 19a
Dokumentnummer LKT40017860 (seit 1. September 2023).

§ 19a Abs 1: „Jede Gemeinde hat bedarfsgerecht dafür Sorge zu tragen, dass für jedes Kind, das den Hauptwohnsitz innerhalb
ihres Gemeindegebietes hat, ein Platz in einer Kindertagesstätte oder einem Kindergarten ab dem der Vollendung des ersten
Lebensjahres des Kindes folgenden Kindergartenjahr innerhalb der Gemeinde oder außerhalb derselben (gemeindeübergreifend) im
Ausmaß von zumindest 20 Stunden an mindestens vier Tagen pro Woche zur Verfügung steht. […] Aus dem Versorgungsauftrag ist,
ausgenommen im verpflichtenden Kindergartenjahr gemäß § 21, kein Rechtsanspruch ableitbar.“

§ 19a Abs 3: „Als Teil des bedarfsgerechten Angebots hat die Trägerin einer Kinderbildungs- und -betreuungseinrichtung in
Gruppen, die länger als bis 13 Uhr offengehalten werden, ein Mittagessen für die Kinder anzubieten.“

§ 19a Abs 4: „Die Gemeinde hat jährlich bis spätestens 31. März des laufenden Kindergartenjahres ausgehend vom Bestand an
Plätzen in Kinderbildungs- und -betreuungseinrichtungen, die für Kinder, die mit Hauptwohnsitz in der Gemeinde zur Verfügung
stehen, den zukünftigen Bedarf an Plätzen in Kinderbildungs- und -betreuungseinrichtungen innerhalb der vom
Versorgungsauftrag gemäß Abs. 1 erfassten Altersgrenzen für den Zeitraum der jeweils folgenden drei Jahre zu erheben. Auf
Basis des zukünftigen Bedarfs ist jährlich bis zum 15. Mai des laufenden Kindergartenjahres ein Entwicklungskonzept
festzulegen.“

§ 19a Abs 6: „Zur Gewährleistung des Versorgungsauftrages nach Abs. 1 hat die Gemeinde ab Kenntnis, dass sie aufgrund des
erhobenen Bedarfs nach Abs. 4 dem Versorgungsauftrag nicht nachkommen kann, zeitgerecht, jedoch jedenfalls zumindest drei
Monate vor einer beabsichtigten Umsetzung von einschlägigen Bau- und Entwicklungsvorhaben die Landesregierung zu
informieren.“

§ 17a Abs 3: „Die Bewilligung zur Erprobung einer Sonderform ist zu erteilen, wenn die Sonderform von den Bestimmungen der
§§ 5, 10 und 11 Abs. 2 nur insofern abweicht, als dies im Hinblick auf die Erprobung der Sonderform unbedingt erforderlich
ist, die Aufgaben einer Kinderbildungs- und -betreuungseinrichtung gemäß § 2 nicht gefährdet werden und die Sicherheit und das
Wohl der betreuten Kinder und der Mitarbeiterinnen gewährleistet sind.“

§ 17a Abs 3a: „Auf Antrag der Trägerin der Kinderbildungs- und -betreuungseinrichtung ist die Bewilligung nach einer
Erprobungsdauer von mindestens fünf Jahren unbefristet zu erteilen, wenn die Aufgaben einer Kinderbildungs- und
-betreuungseinrichtung innerhalb der Erprobungsdauer vollständig erfüllt wurden und die Voraussetzungen des Abs. 3 weiter
gegeben sind.“

§ 17a Abs 4: „Die Förderung darf die im 4. Abschnitt geregelte Förderung von Kinderbildungs- und -betreuungseinrichtungen nicht
übersteigen.“

## Befunde

* **Platzanspruch nur im Pflichtjahr.** Außerhalb des verpflichtenden Kindergartenjahres lässt sich aus dem Versorgungsauftrag
  kein Rechtsanspruch ableiten (`ohne_pflichtjahr_kein_anspruch`).
* **Geburtstag am 2. September: ein ganzes Jahr später.** Wer am 1. September geboren ist, hat das erste Lebensjahr mit Ablauf
  des 31. August vollendet; das folgende Kindergartenjahr beginnt am 1. September. Wer am 2. September geboren ist, wartet ein
  Jahr länger (`zweiter_september_ein_jahr_spaeter`).

## Geltungsbeginn

Die Unterbrechung von Fristen im Frühjahr 2020 spielt keine Rolle, weil § 19a in dieser Fassung erst seit 2023 gilt.
§ 19a gilt in dieser Fassung seit 1. September 2023, § 17a seit 1. Jänner 2017. Die Funktionen mit Datum geben für frühere Tage
`offen`, `none` oder `nichtGeregelt`. Art II Abs 12 LGBl. Nr. 13/2023 betraf nur den Nachweis der Vereinbarung nach § 19a Abs 2
im Kindergartenjahr 2023/24 bei der Förderung.

## Lesart

* **Vollendung des ersten Lebensjahres:** mit Ablauf des Tages vor dem ersten Geburtstag.
* **„kein Rechtsanspruch ableitbar“, „ausgenommen im verpflichtenden Kindergartenjahr“:** Im Pflichtjahr wird ein Anspruch durch
  Abs 1 nicht ausgeschlossen; ob und in welcher Form er durchgesetzt werden kann, sagt der Text nicht.
* **Vor dem Kindergartenjahr:** Eine Erhebung oder ein Konzept vor dem 1. September des laufenden Jahres ist `offen`.
* **31. März und 15. Mai** sind Höchstfristen der Gemeinde. Fällt der Tag auf einen freien Tag, ist die Zeit bis zum nächsten
  Werktag `offen`.
* **Drei Monate** (Abs 6): drei Monate vor der beabsichtigten Umsetzung; zwischen dem vorangehenden Werktag und dem
  rechnerischen Tag `offen`, am Monatsletzten auch bis zum letzten Tag des Zielmonats. „zeitgerecht“ ist eine zusätzliche Wertung.

## Rechtsprechung

RIS-Suche nach dem Gesetzestitel bei VwGH, LVwG und VfGH (29. 12. 2026): keine Rechtssätze.
Ebenso ohne Treffer: die Abfragen nach den Normkürzeln ‚K-KBBG‘ und ‚K-KBG‘ bei VwGH, LVwG und VfGH (29. 12. 2026). Die Wortsuche ‚Versorgungsauftrag Kindergarten‘ (LVwG, VwGH, VfGH, OGH) ergab nur eine VwGH-Entscheidung zum
Salzburger Recht (nicht gelesen).

## Nicht modelliert

* Ob die Einrichtung in den Anwendungsbereich fällt (§ 1 Abs 3: etwa Praxiskindergärten, ganztägige Schulen, bloß stundenweise
  Betreuung): Die Funktionen setzen eine Einrichtung nach § 1 voraus.
* § 19a Abs 1 Satz 2 (Ausbau nach den finanziellen Möglichkeiten der Gemeinde), Abs 2 (Heranziehung privater Trägerinnen),
  Abs 4 Sätze 4 bis 6 (Inhalt der Erhebung) und Abs 5.
* § 17a Abs 2 (Inhalt der Beschreibung), Abs 3 Satz 2 (Befristung, Auflagen), Abs 3b (Feststellung des Ausmaßes der Abweichung).
* Die Höhe der Förderung nach dem 4. Abschnitt (`KKBBG.Foerderung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17a, 19a K-KBBG (Kärnten): Versorgungsauftrag, Platz ab dem folgenden Kindergartenjahr, Mittagessen, Bedarfserhebung, Sonderformen | `ersterAnspruch`, `versorgung`, `sonderformBewilligung`

namespace AustrianLawLean.KKBBG.Versorgung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Erster Tag der Fassung LKT40017860 des § 19a. -/
def modellBeginn : Datum := ⟨2023, 9, 1⟩

/-- Erster Tag der Fassung LKT40011277 des § 17a. -/
def sonderformBeginn : Datum := ⟨2017, 1, 1⟩

/-! ## § 19a Abs 1 -/

/-- § 19a Abs 1: das Kalenderjahr, in dem das erste vom Versorgungsauftrag erfasste Kindergartenjahr beginnt: das Kindergartenjahr
nach der Vollendung des ersten Lebensjahres. -/
def ersterAnspruch (geburt : Datum) : Nat :=
  let vollendet := (geburt.plusJahre 1).vortag
  if vollendet.monat ≤ 8 then vollendet.jahr else vollendet.jahr + 1

/-- Stellung eines Kindes im Versorgungsauftrag. -/
inductive Stand where
  /-- Kein Auftrag der Gemeinde (kein Hauptwohnsitz oder zu jung). -/
  | keinAuftrag
  /-- Die Gemeinde hat zu sorgen, ein Rechtsanspruch ist nicht ableitbar. -/
  | auftragOhneAnspruch
  /-- Pflichtjahr: Ein Anspruch wird durch Abs 1 nicht ausgeschlossen. -/
  | anspruchNichtAusgeschlossen
  /-- Schulpflichtiges Kind: Abs 1 nennt keine obere Altersgrenze, Abs 4 spricht aber von erfassten Altersgrenzen. -/
  | obereGrenzeOffen
  /-- Vor der Fassung. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 19a Abs 1: Stand des Kindes im Kindergartenjahr, das im Kalenderjahr `jahr` beginnt. -/
def versorgung (jahr : Nat) (geburt : Datum) (hauptwohnsitzInGemeinde pflichtjahr schulpflichtig : Bool) : Stand :=
  if jahr < 2023 then .nichtGeregelt
  else if !hauptwohnsitzInGemeinde || jahr < ersterAnspruch geburt then .keinAuftrag
  else if schulpflichtig then .obereGrenzeOffen
  else if pflichtjahr then .anspruchNichtAusgeschlossen
  else .auftragOhneAnspruch

/-- § 19a Abs 1: Genügt ein Platz mit `stunden` an `tage` Tagen pro Woche? -/
def platzGenuegt (stunden tage : Nat) : Bool := decide (20 ≤ stunden) && decide (4 ≤ tage)

/-- § 19a Abs 3: Ist ein Mittagessen anzubieten? Gruppe länger als bis 13 Uhr offen, `oeffnetBis` in Minuten ab Mitternacht. -/
def mittagessenPflicht (oeffnetBis : Nat) : Bool := decide (13 * 60 < oeffnetBis)

/-! ## § 19a Abs 4 und 6 -/

/-- § 19a Abs 4: Ist eine Handlung am `tag` bis `frist` rechtzeitig? Höchstfrist mit offener Verschiebung an freien Tagen. -/
def bisSpaetestens (frist tag : Datum) : Wertung :=
  if frist.jahr < 2000 || tag.jahr < 2000 then .offen else
  let f := Datum.toTag frist
  (Ende.aus f (Regel.art5.ende argKalender f).spaet).rechtzeitig (Datum.toTag tag)

/-- § 19a Abs 4: Bedarfserhebung bis 31. März des laufenden Kindergartenjahres, das in `jahr` begonnen hat. -/
def erhebungRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if jahr < 2023 || Datum.lt tag ⟨jahr, 9, 1⟩ then .offen else bisSpaetestens ⟨jahr + 1, 3, 31⟩ tag

/-- § 19a Abs 4: Entwicklungskonzept bis 15. Mai des laufenden Kindergartenjahres. -/
def konzeptRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if jahr < 2023 || Datum.lt tag ⟨jahr, 9, 1⟩ then .offen else bisSpaetestens ⟨jahr + 1, 5, 15⟩ tag

/-- § 19a Abs 6: Ist die Information der Landesregierung am `information` rechtzeitig? `umsetzung` ist der beabsichtigte Beginn des
Bau- oder Entwicklungsvorhabens; `zeitgerecht` ist die Wertung „zeitgerecht“ ab Kenntnis. -/
def informationRechtzeitig (information umsetzung : Datum) (zeitgerecht : Wertung) : Wertung :=
  if Datum.lt information modellBeginn || umsetzung.jahr < 2000 then .offen
  else
    let z := monateZurueck umsetzung 3
    -- Am Monatsletzten liegt eine zweite Lesart beim letzten Tag des Zielmonats.
    let monatsende := if umsetzung.tag == Datum.tageImMonat umsetzung.jahr umsetzung.monat
      then Datum.toTag ⟨z.jahr, z.monat, Datum.tageImMonat z.jahr z.monat⟩ else Datum.toTag z
    zeitgerecht.und ((Ende.aus (vorangehenderWerktag argKalender (Datum.toTag z)) monatsende).rechtzeitig (Datum.toTag information))

/-! ## § 17a: Sonderformen -/

/-- Die Voraussetzungen der Erprobungsbewilligung nach § 17a Abs 3. -/
structure Erprobung where
  /-- § 17a Abs 2: vor Aufnahme des Betriebes beantragt? -/
  antragVorBetrieb : Bool
  /-- Weicht die Sonderform von anderen Bestimmungen als §§ 5, 10, 11 Abs 2 ab? -/
  weitereAbweichungen : Bool
  nurUnbedingtErforderlich : Wertung := .offen
  aufgabenNichtGefaehrdet : Wertung := .offen
  sicherheitUndWohl : Wertung := .offen

/-- § 17a Abs 2 und 3: Ist die Bewilligung zur Erprobung zu erteilen? Über Abweichungen von anderen Bestimmungen als §§ 5, 10,
11 Abs 2 sagt Abs 3 nichts: dann nie ein sicheres `ja`, aber auch kein `nein` allein deswegen. -/
def sonderformBewilligung (stichtag : Datum) (e : Erprobung) : Wertung :=
  if Datum.lt stichtag sonderformBeginn then .offen
  else (Wertung.ofBool e.antragVorBetrieb).und
    ((if e.weitereAbweichungen then Wertung.offen else Wertung.ja).und
      (e.nurUnbedingtErforderlich.und (e.aufgabenNichtGefaehrdet.und e.sicherheitUndWohl)))

/-- § 17a Abs 3a: Ist die Bewilligung unbefristet zu erteilen? `erprobungJahre` sind die vollen Jahre der Erprobung. Von `e`
zählen nur die Voraussetzungen des Abs 3; der Antrag vor Betriebsaufnahme (Abs 2) betrifft die Erprobungsbewilligung. -/
def unbefristetBewilligung (stichtag : Datum) (antrag : Bool) (erprobungJahre : Nat) (aufgabenVollstaendigErfuellt : Wertung)
    (e : Erprobung) : Wertung :=
  if Datum.lt stichtag sonderformBeginn then .offen
  else (Wertung.ofBool (antrag && decide (5 ≤ erprobungJahre))).und
    (aufgabenVollstaendigErfuellt.und (sonderformBewilligung stichtag { e with antragVorBetrieb := true }))

/-- § 17a Abs 4: Übersteigt die Förderung einer Sonderform die Förderung des 4. Abschnitts nicht? Beträge in Cent. -/
def sonderformFoerderungZulaessig (foerderung regelfoerderung : Nat) : Bool := decide (foerderung ≤ regelfoerderung)

/-! ## Sätze -/

/-- Ohne Pflichtjahr lässt sich aus dem Versorgungsauftrag nie ein Anspruch ableiten. -/
theorem ohne_pflichtjahr_kein_anspruch (j : Nat) (g : Datum) (w s : Bool) :
    versorgung j g w false s ≠ .anspruchNichtAusgeschlossen := by
  unfold versorgung
  split
  · decide
  · split
    · decide
    · split
      · decide
      · simp

/-- Ein Kind, das am 2. September geboren ist, kommt ein Kindergartenjahr später in den Versorgungsauftrag als eines vom 1.
September (Jahrgänge 2024 und 2025 als Beispiele). -/
theorem zweiter_september_ein_jahr_spaeter :
    ersterAnspruch ⟨2025, 9, 1⟩ = 2026 ∧ ersterAnspruch ⟨2025, 9, 2⟩ = 2027 ∧
    ersterAnspruch ⟨2024, 9, 1⟩ = 2025 ∧ ersterAnspruch ⟨2024, 9, 2⟩ = 2026 := by
  decide

/-! ## Beispiele -/

example : versorgung 2026 ⟨2025, 9, 1⟩ true false false = .auftragOhneAnspruch ∧
    versorgung 2026 ⟨2025, 9, 2⟩ true false false = .keinAuftrag ∧
    versorgung 2026 ⟨2025, 9, 1⟩ false false false = .keinAuftrag ∧
    versorgung 2026 ⟨2021, 3, 1⟩ true true false = .anspruchNichtAusgeschlossen ∧
    versorgung 2026 ⟨2010, 1, 1⟩ true false true = .obereGrenzeOffen ∧
    versorgung 2022 ⟨2020, 1, 1⟩ true true false = .nichtGeregelt := by decide
example : versorgung 2026 ⟨2025, 1, 1⟩ true false false ≠ .anspruchNichtAusgeschlossen :=
  ohne_pflichtjahr_kein_anspruch _ _ _ _
example : platzGenuegt 20 4 = true ∧ platzGenuegt 19 5 = false ∧ platzGenuegt 30 3 = false := by decide
example : mittagessenPflicht (13 * 60) = false ∧ mittagessenPflicht (13 * 60 + 1) = true := by decide
-- 31. 3. 2027 ist ein Mittwoch; 15. 5. 2027 ist ein Samstag, verschoben offen bis Dienstag, 18. 5. (Pfingstmontag).
example : erhebungRechtzeitig 2026 ⟨2027, 3, 31⟩ = .ja ∧ erhebungRechtzeitig 2026 ⟨2027, 4, 1⟩ = .nein ∧
    erhebungRechtzeitig 2022 ⟨2023, 3, 1⟩ = .offen ∧ erhebungRechtzeitig 2026 ⟨2025, 3, 1⟩ = .offen := by decide
example : konzeptRechtzeitig 2026 ⟨2027, 5, 15⟩ = .ja ∧ konzeptRechtzeitig 2026 ⟨2027, 5, 18⟩ = .offen ∧
    konzeptRechtzeitig 2026 ⟨2027, 5, 19⟩ = .nein := by decide
-- Umsetzung am 1. 6. 2027: spätestens 1. 3. 2027 (Montag).
example : informationRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .ja = .ja ∧
    informationRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ .ja = .nein ∧
    informationRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .offen = .offen ∧
    informationRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .nein = .nein := by decide
-- Umsetzung am 28. 2. 2027 (Monatsletzter): 28. 11. ist ein Samstag, bis 30. 11. offen.
example : informationRechtzeitig ⟨2026, 11, 28⟩ ⟨2027, 2, 28⟩ .ja = .ja ∧
    informationRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ .ja = .offen ∧
    informationRechtzeitig ⟨2026, 12, 1⟩ ⟨2027, 2, 28⟩ .ja = .nein := by decide
example : sonderformBewilligung ⟨2026, 1, 1⟩ ⟨true, false, .ja, .ja, .ja⟩ = .ja ∧
    sonderformBewilligung ⟨2026, 1, 1⟩ ⟨false, false, .ja, .ja, .ja⟩ = .nein ∧
    sonderformBewilligung ⟨2026, 1, 1⟩ ⟨true, true, .ja, .ja, .ja⟩ = .offen ∧
    sonderformBewilligung ⟨2026, 1, 1⟩ ⟨true, false, .nein, .ja, .ja⟩ = .nein ∧
    sonderformBewilligung ⟨2016, 12, 31⟩ ⟨true, false, .ja, .ja, .ja⟩ = .offen := by decide
example : unbefristetBewilligung ⟨2026, 1, 1⟩ true 5 .ja ⟨true, false, .ja, .ja, .ja⟩ = .ja ∧
    unbefristetBewilligung ⟨2026, 1, 1⟩ true 4 .ja ⟨true, false, .ja, .ja, .ja⟩ = .nein ∧
    unbefristetBewilligung ⟨2026, 1, 1⟩ false 9 .ja ⟨true, false, .ja, .ja, .ja⟩ = .nein ∧
    unbefristetBewilligung ⟨2026, 1, 1⟩ true 5 .ja ⟨false, false, .ja, .ja, .ja⟩ = .ja := by decide
example : sonderformFoerderungZulaessig 100 100 = true ∧ sonderformFoerderungZulaessig 101 100 = false := by decide

end AustrianLawLean.KKBBG.Versorgung
