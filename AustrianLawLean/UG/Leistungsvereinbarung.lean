import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistungsvereinbarung, Schlichtungskommission und Entwicklungsplan (§§ 13 bis 13b UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 13 (`NOR40269920`), § 13a (`NOR40269695`), § 13b (`NOR40261540`).

Zitate:
* **§ 13 UG:**
  * § 13 Abs 1 Satz 2: „Sie ist zwischen den einzelnen Universitäten und dem Bund im Rahmen der Gesetze für jeweils drei Jahre abzuschließen.“
  * § 13 Abs 3 Satz 1: „Die Leistungsvereinbarung kann bei gravierenden Veränderungen der ihr zugrunde liegenden Rahmenbedingungen sowie für besondere Finanzierungserfordernisse, zB für bestimmte Vorhaben zur Schaffung oder Unterstützung eines nationalen Hochschulraumes, einvernehmlich abgeändert werden.“
  * § 13 Abs 3 Satz 2: „Kommt es zu keiner einvernehmlichen Abänderung, kann die Schlichtungskommission (§ 13a) angerufen werden.“
  * § 13 Abs 3 Satz 3: „Liegt eine gravierende Veränderung der zugrunde liegenden Rahmenbedingungen vor, hat die Schlichtungskommission unter sinngemäßer Anwendung des Abs. 8 eine abgeänderte Leistungsvereinbarung zu erlassen.“
  * § 13 Abs 6 Satz 1: „Das Rektorat hat dem Universitätsrat bis 30. April jeden Jahres eine Wissensbilanz über das abgelaufene Kalenderjahr vorzulegen.“
  * § 13 Abs 6 Satz 2: „Der Universitätsrat hat die Wissensbilanz innerhalb von vier Wochen zu genehmigen und an die Bundesministerin oder den Bundesminister weiterzuleiten.“
  * § 13 Abs 6 Satz 3: „Erfolgt bis zu diesem Zeitpunkt keine Genehmigung, ist die Wissensbilanz mit einer entsprechenden Stellungnahme dennoch weiterzuleiten.“
  * § 13 Abs 7 Satz 1: „Im dritten Jahr einer Leistungsperiode hat die Universität der Bundesministerin oder dem Bundesminister bis 30. April einen Entwurf für die nächste Leistungsvereinbarung vorzulegen.“
  * § 13 Abs 7 Satz 2: „Die Bundesministerin oder der Bundesminister hat bis 31. August dazu Stellung zu nehmen.“
  * § 13 Abs 7 Satz 3: „Die Verhandlungen über die Leistungsvereinbarung sind bis 31. Dezember abzuschließen.“
  * § 13 Abs 7a Satz 1: „Spätestens bis 31. Dezember des zweiten Jahres jeder Leistungsvereinbarungsperiode haben die Universitäten der Bundesministerin oder dem Bundesminister zum Zweck der Vorbereitungen der Verhandlungen der jeweiligen Leistungsvereinbarungen gemäß Abs. 1 eine Planungsübersicht, basierend auf dem jeweiligen Entwicklungsplan, insbesondere hinsichtlich der gemäß § 13b Abs. 3 enthaltenen Entwicklungsziele und Strategien, vorzulegen.“
  * § 13 Abs 8 Satz 1: „Kommt eine Leistungsvereinbarung nicht rechtzeitig zustande, bestimmt die Schlichtungskommission (§ 13a) auf Antrag der Bundesministerin oder des Bundesministers oder der betreffenden Universität im Rahmen der Bestimmungen dieses Bundesgesetzes unter Abwägung der wechselseitigen Interessen und auf der Grundlage des bisherigen Verhandlungsstandes den Inhalt der Leistungsvereinbarung durch Bescheid.“
  * § 13 Abs 8 Satz 2: „Bis zur Rechtskraft dieses Bescheides gilt die Leistungsvereinbarung der vorhergehenden Leistungsperiode provisorisch weiter.“
  * § 13 Abs 8 Satz 4: „Er steht dem späteren einvernehmlichen Abschluss einer Leistungsvereinbarung nach Abs. 1 nicht entgegen und tritt mit dem Abschluss einer solchen Vereinbarung außer Kraft.“
  * § 13 Abs 9 Satz 1: „Die Bundesministerin oder der Bundesminister stellt von Amts wegen oder auf Antrag jener Universität, die Vertragspartner einer Leistungsvereinbarung nach Abs. 1 ist, durch Bescheid die Gültigkeit oder allfällige Ungültigkeit dieser Leistungsvereinbarung fest.“
  * § 13 Abs 9 Satz 2: „Dies gilt nicht für jene Leistungsvereinbarungen, die durch Bescheid der Schlichtungskommission errichtet wurden.“
  * § 13 Abs 9 Satz 3: „Die Universität hat in diesem Verfahren Parteistellung sowie das Recht, gegen den das Verfahren abschließenden Bescheid vor dem Bundesverwaltungsgericht Beschwerde zu führen.“
  * § 13 Abs 10 Satz 2: „Die Universität hat in diesem Verfahren Parteistellung sowie das Recht, gegen den das Verfahren abschließenden Bescheid vor dem Verwaltungsgerichtshof Beschwerde zu führen.“
* **§ 13a UG:**
  * § 13a Abs 2 Satz 1: „Die Schlichtungskommission besteht aus einer Richterin oder einem Richter des Aktivstands als Vorsitzender oder Vorsitzendem und vier Beisitzern.“
  * § 13a Abs 2 Satz 2: „Die oder der Vorsitzende und eine Stellvertreterin oder ein Stellvertreter für den Fall der Verhinderung sind von der Bundesministerin oder dem Bundesminister auf Vorschlag der Präsidentin oder des Präsidenten des Obersten Gerichtshofes für die Dauer einer Funktionsperiode von fünf Jahren zu bestellen.“
  * § 13a Abs 2 Satz 4: „Je zwei Beisitzer werden im Einzelfall vom Rektorat im Einvernehmen mit dem Universitätsrat der beteiligten Universität und von der Bundesministerin oder dem Bundesminister über Aufforderung der oder des Vorsitzenden für die Dauer des laufenden Verfahrens entsendet.“
  * § 13a Abs 2 Satz 5: „Die Schlichtungskommission ist beschlussfähig, wenn alle Mitglieder anwesend sind.“
  * § 13a Abs 2 Satz 6: „Sie fasst ihre Beschlüsse mit Stimmenmehrheit; eine Stimmenthaltung ist nicht zulässig.“
  * § 13a Abs 3 Satz 1: „Die Beisitzer müssen eine entsprechende Tätigkeit in der wissenschaftlichen Lehre und Forschung oder im Universitätsmanagement aufweisen, die zur sachkundigen Beurteilung von Fragen der Steuerung und Finanzierung von Universitäten qualifiziert.“
  * § 13a Abs 3 Satz 2: „Die Mitglieder der Schlichtungskommission dürfen keine Mitarbeiterinnen oder Mitarbeiter des für die Angelegenheiten der Universitäten zuständigen Bundesministeriums und keine Universitätsangehörigen gemäß § 94 der beteiligten Universität sein.“
  * § 13a Abs 3 Satz 3: „Sie dürfen nicht Mitglieder der Bundesregierung oder einer Landesregierung, Mitglieder des Nationalrats, des Bundesrats oder eines sonstigen allgemeinen Vertretungskörpers und Funktionäre einer politischen Partei sowie Personen, die eine dieser Funktionen in den letzten vier Jahren ausgeübt haben, sein.“
  * § 13a Abs 3 Satz 4: „Ferner müssen sie die Gewähr der Unabhängigkeit und Unparteilichkeit gegenüber den Parteien des Verfahrens erfüllen.“
  * § 13a Abs 4 Satz 5: „Vor der Erlassung eines Bescheides hat die Schlichtungskommission auf den Abschluss oder die einvernehmliche Abänderung einer Leistungsvereinbarung innerhalb einer vierwöchigen Frist ab Antragstellung hinzuwirken.“
  * § 13a Abs 6 Satz 3: „Gegen die Entscheidung ist die Anrufung des Bundesverwaltungsgerichts durch jede der beiden Parteien zulässig.“
* **§ 13b UG:**
  * § 13b Abs 2: „Der Entwicklungsplan ist jedenfalls alle sechs Jahre zu erstellen und jeweils spätestens bis 31. Dezember des zweiten Jahres jeder zweiten Leistungsvereinbarungsperiode der Bundesministerin oder dem Bundesminister vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 13 Abs 7a seit 2025 (§ 143 Abs 104 Z 1) und § 13b seit 2024 (§ 143 Abs 95 Z 1); ihre Fristen rechnen erst ab der Periode 2025 bis 2027. Die übrigen Fristen sind ohne Tag gerechnet und geben die heutige Fassung wieder; ältere Fassungen sind nicht verglichen.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Gelesen sind Rechtssätze, nicht die Volltexte. Zu § 13b keine Treffer.

* **OGH 2 Ob 92/11k**, RS0128455 (30. August 2012): Die Leistungsvereinbarung ist ein zweiseitiges Abkommen und nicht zivilrechtlich, sondern als öffentlich-rechtlicher Vertrag konzipiert. Passt zum Gerichtsweg in `beschwerdeGericht`.
* VfGH: zu § 13 drei Treffer (V5/2014 zur Zulassungsbeschränkung, G 359/02 zur Organisation, A13/09 zum klinischen Mehraufwand); keiner betrifft die hier gerechneten Sätze.

## Spannungen

### § 13 Abs 10 UG: Die konsolidierte Fassung nennt den Verwaltungsgerichtshof, die Novelle das Bundesverwaltungsgericht
**Art:** Novelle

**Wortlaut:** § 13 Abs 10 Satz 2 in der heutigen Fassung (`NOR40269920`): „… vor dem Verwaltungsgerichtshof Beschwerde zu führen.“ Ebenso seit der Fassung ab 1. Jänner 2016 (`NOR40175792`).

**Novelle:** BGBl I 79/2013 Art I Z 1: „… in § 13 Abs. 9 und 10, § 43 Abs. 7 und § 45 Abs. 7 wird jeweils das Wort „Verwaltungsgerichtshof“ durch das Wort „Bundesverwaltungsgericht“ ersetzt“ (in Kraft 1. Jänner 2014, § 143 Abs 35). Die Fassung ab 1. Jänner 2014 (`NOR40153052`) nennt in Abs 10 das Bundesverwaltungsgericht. Eine spätere Änderungsanordnung zu § 13 Abs 10 wurde in den gesichteten Novellen (bis BGBl I 133/2026 nicht erschöpfend) nicht gefunden. Abs 9 Satz 3 nennt heute das Bundesverwaltungsgericht; über Beschwerden gegen Bescheide erkennen seit 2014 die Verwaltungsgerichte (Art 130 Abs 1 Z 1 B-VG), der Verwaltungsgerichtshof über Revisionen (Art 133 Abs 1 B-VG).

**Modell:** `UG.Leistungsvereinbarung.beschwerdeGericht .verpflichtungen = .offen`.

## Befunde

* **Kommt die neue Leistungsvereinbarung nicht rechtzeitig zustande, gilt die alte vorläufig weiter (`uni_schlichtung`).**
* **Welches Gericht gegen die Feststellung der Verpflichtungen angerufen wird, rechnet das Modell nicht (`beschwerdeGericht .verpflichtungen = .offen`).**

## Annahmen

* Fristen am Wochenende: beide Lesarten, dazwischen offen.
* § 13a Abs 2: Stimmengleichheit ist bei fünf Mitgliedern ohne Enthaltung nicht möglich.

## Nicht modelliert

* @nicht-modelliert 20002128/p13/abs1/satz1: Rechtsnatur als öffentlich-rechtlicher Vertrag (RS0128455), ohne Rechenschritt.
* @nicht-modelliert 20002128/p13/abs2: Inhalt der Leistungsvereinbarung; Pflichten ohne Maß für Einzelne.
* @nicht-modelliert 20002128/p13/abs3/satz4: Anmerkung zur Aufhebung.
* @nicht-modelliert 20002128/p13/abs6/satz4: Einleitung des Inhalts der Wissensbilanz.
* @nicht-modelliert 20002128/p13/abs6/z1: Inhalt der Wissensbilanz (Verordnung).
* @nicht-modelliert 20002128/p13/abs6/z2: Inhalt der Wissensbilanz.
* @nicht-modelliert 20002128/p13/abs6/z3: Inhalt der Wissensbilanz.
* @nicht-modelliert 20002128/p13/abs6/s1: Berichtsteil, Prognose und Verordnung über die Wissensbilanz.
* @nicht-modelliert 20002128/p13/abs7a/satz2: Inhalt der Planungsübersicht.
* @nicht-modelliert 20002128/p13/abs7a/satz3: Zuständigkeit und Information (Organisation).
* @nicht-modelliert 20002128/p13/abs7a/satz4: Verordnung zur Gestaltung.
* @nicht-modelliert 20002128/p13/abs8/satz3: Wirkung des Bescheids; `vorherigeGiltWeiter` rechnet die Zeit davor und danach.
* @nicht-modelliert 20002128/p13/abs10/satz1: Feststellung der Verpflichtungen auf Antrag oder von Amts wegen; den Rechtsschutz siehe `beschwerdeGericht` und die Spannung.
* @nicht-modelliert 20002128/p13a/abs1: Errichtung der Kommission.
* @nicht-modelliert 20002128/p13a/abs2/satz3: Wiederbestellung ohne Grenze zulässig.
* @nicht-modelliert 20002128/p13a/abs4/satz1: Anwendung des AVG (Verweis).
* @nicht-modelliert 20002128/p13a/abs4/satz2: Informationspflicht der Parteien.
* @nicht-modelliert 20002128/p13a/abs4/satz3: Sachverständige.
* @nicht-modelliert 20002128/p13a/abs4/satz4: Geschäftsordnung durch Verordnung.
* @nicht-modelliert 20002128/p13a/abs5: Enthebung des Vorsitzes mit Bescheid und Vertretung; Ermessen über unbestimmte Gründe.
* @nicht-modelliert 20002128/p13a/abs6/satz1: Weisungsfreiheit.
* @nicht-modelliert 20002128/p13a/abs6/satz2: Keine Aufhebung im Verwaltungsweg; der Rechtsschutz steht in Satz 3.
* @nicht-modelliert 20002128/p13a/abs7: Vergütung durch Verordnung.
* @nicht-modelliert 20002128/p13b/abs1: Zweck und Verfahren des Entwicklungsplans.
* @nicht-modelliert 20002128/p13b/abs3: Inhalt des Plans.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 13–13b UG: Fristen, Schlichtung, Rechtsschutz, Entwicklungsplan | `uni_lv_fristen`, `uni_schlichtung`, `uni_schlichtungskommission`

set_option autoImplicit false

namespace AustrianLawLean.UG.Leistungsvereinbarung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 13 Abs 7a ist in der heutigen Fassung seit BGBl I 28/2025 (§ 143 Abs 104 Z 1) in Kraft. -/
def planungsuebersichtAb : Nat := 2025

/-- § 13b in der heutigen Fassung seit 1. Mai 2024 (§ 143 Abs 95 Z 1); die Frist rechnet ab der Periode 2025 bis 2027. -/
def abPeriodeEntwicklungsplan : Nat := 2025

/-- § 13 Abs 1 Satz 2: Die Leistungsvereinbarung wird für jeweils drei Jahre abgeschlossen.
    * @key 20002128/p13/abs1/satz2 -/
def periodenEnde (beginnJahr : Nat) : Datum := ⟨beginnJahr + 2, 12, 31⟩

/-- § 13 Abs 3 Satz 1 und 2: Kommt es zu keiner einvernehmlichen Abänderung, kann die Schlichtungskommission angerufen
    werden. `anlass`: gravierende Veränderung der Rahmenbedingungen oder besonderes Finanzierungserfordernis (Satz 1). Ohne
    festgestellten Anlass `offen`.
    * @key 20002128/p13/abs3/satz1
    * @key 20002128/p13/abs3/satz2 -/
def schlichtungAnrufbar (anlass : Wertung) (einvernehmen : Bool) : Wertung :=
  if einvernehmen then .nein else if anlass == .ja then .ja else .offen

/-- § 13 Abs 3 Satz 3: Liegt eine gravierende Veränderung vor, hat die angerufene Kommission eine abgeänderte
    Leistungsvereinbarung zu erlassen. Ohne Anrufung und ohne festgestellte gravierende Veränderung sagt Satz 3 nichts
    (`offen`).
    * @key 20002128/p13/abs3/satz3 -/
def schlichtungErlassungspflicht (gravierend : Wertung) (angerufen einvernehmen : Bool) : Wertung :=
  if einvernehmen then .nein else if angerufen && gravierend == .ja then .ja else .offen

/-- § 13 Abs 6 Satz 1 und § 16 Abs 4 Satz 1: Das Rektorat legt Wissensbilanz und Rechnungsabschluss dem Universitätsrat bis
    30. April vor. `jahr`: das abgelaufene Kalender- oder Rechnungsjahr.
    * @key 20002128/p13/abs6/satz1
    * @key 20002128/p16/abs4/satz1 -/
def vorlageBisApril (jahr : Nat) (tag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 4, 30⟩ tag

/-- § 13 Abs 6 Satz 2 und 3, § 16 Abs 5: Der Universitätsrat genehmigt innerhalb von vier Wochen; ohne fristgerechte Genehmigung
    ist dennoch mit Stellungnahme weiterzuleiten.
    * @key 20002128/p13/abs6/satz2
    * @key 20002128/p13/abs6/satz3
    * @key 20002128/p16/abs5/satz1
    * @key 20002128/p16/abs5/satz2 -/
def weiterleitungMitStellungnahme (vorlage heute : Datum) (genehmigt : Option Datum) : Wertung :=
  if heute.lt vorlage then .offen
  else
    let inFrist (t : Datum) := rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 28) t
    match genehmigt with
    | some t => if t.lt vorlage || heute.lt t then .offen else (inFrist t).nicht
    | none => (inFrist heute).nicht

/-- § 13 Abs 7 Satz 1: Im dritten Jahr legt die Universität bis 30. April den Entwurf vor.
    * @key 20002128/p13/abs7/satz1 -/
def entwurfRechtzeitig (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨periodenBeginn + 2, 4, 30⟩ tag

/-- § 13 Abs 7 Satz 2: Stellungnahme der Bundesministerin oder des Bundesministers bis 31. August.
    * @key 20002128/p13/abs7/satz2 -/
def stellungnahmeRechtzeitig (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨periodenBeginn + 2, 8, 31⟩ tag

/-- § 13 Abs 7 Satz 3: Verhandlungen bis 31. Dezember abzuschließen.
    * @key 20002128/p13/abs7/satz3 -/
def verhandlungRechtzeitig (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨periodenBeginn + 2, 12, 31⟩ tag

/-- § 13 Abs 7a Satz 1: Planungsübersicht bis 31. Dezember des zweiten Jahres jeder Periode.
    * @key 20002128/p13/abs7a/satz1 -/
def planungsuebersichtRechtzeitig (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  if decide (periodenBeginn < planungsuebersichtAb) then .offen
  else rechtzeitigMitOderOhneVerschiebung ⟨periodenBeginn + 1, 12, 31⟩ tag

/-- § 13 Abs 8 Satz 1: Kommt die Leistungsvereinbarung nicht rechtzeitig zustande, bestimmt die Schlichtungskommission den
    Inhalt auf Antrag durch Bescheid. `periodenBeginn`: erstes Jahr der laufenden Periode, an deren Ende die Verhandlungen
    abzuschließen sind (Abs 7 Satz 3); solange diese Frist läuft, `nein`. Ohne Antrag sagt der Satz nichts (`offen`).
    * @key 20002128/p13/abs8/satz1 -/
def schlichtungOhneEinigung (zustandeGekommen antrag : Bool) (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  if zustandeGekommen then .nein
  else match verhandlungRechtzeitig periodenBeginn tag with
    | .ja => .nein
    | .offen => .offen
    | .nein => if antrag then .ja else .offen

/-- § 13 Abs 8 Satz 2 bis 4: Kommt die neue Vereinbarung nicht rechtzeitig zustande, gilt die alte bis zur Rechtskraft des
    Bescheids vorläufig weiter; mit einer späteren Einigung gilt diese. `periodenBeginnAlt`: erstes Jahr der alten Periode.
    Bis zu deren Ende gilt die alte Vereinbarung von selbst (nicht „vorläufig“, `offen`). `einigung`: Tag des Abschlusses
    der neuen Vereinbarung.
    * @key 20002128/p13/abs8/satz2
    * @key 20002128/p13/abs8/satz4 -/
def vorherigeGiltWeiter (periodenBeginnAlt : Nat) (bescheidRechtskraft einigung : Option Datum) (tag : Datum) : Wertung :=
  if tag.le (periodenEnde periodenBeginnAlt) then .offen
  else if (match einigung with | some e => e.le tag | none => false) then .nein
  else match bescheidRechtskraft with
    | none => .ja
    | some r => ofBool (tag.lt r)

/-- § 13 Abs 9 und 10: Welche Art Bescheid. -/
inductive Feststellung where
  /-- Gültigkeit der Vereinbarung. -/
  | gueltigkeit
  /-- Verpflichtungen aus der Vereinbarung. -/
  | verpflichtungen
  /-- Entscheidung der Schlichtungskommission. -/
  | schlichtung
  deriving DecidableEq, Repr

inductive Gericht where
  | bundesverwaltungsgericht
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 9 Satz 3 und Abs 10 Satz 2, § 13a Abs 6 Satz 3: das Gericht, bei dem die Universität Beschwerde führt (bei der
    Schlichtung beide Parteien). Für die Verpflichtungen (Abs 10) nennt die konsolidierte Fassung den
    Verwaltungsgerichtshof, obwohl BGBl I 79/2013 das Bundesverwaltungsgericht eingesetzt hat und seit 2014 über
    Bescheidbeschwerden die Verwaltungsgerichte erkennen (Art 130 Abs 1 Z 1 B-VG); deshalb `offen`, siehe Spannungen.
    * @key 20002128/p13/abs9/satz3
    * @key 20002128/p13/abs10/satz2
    * @key 20002128/p13a/abs6/satz3 -/
def beschwerdeGericht : Feststellung → Gericht
  | .gueltigkeit | .schlichtung => .bundesverwaltungsgericht
  | .verpflichtungen => .offen

/-- § 13 Abs 9 Satz 1 und 2: Feststellung der Gültigkeit von Amts wegen oder auf Antrag der Universität, nicht für
    Vereinbarungen, die durch Bescheid der Schlichtungskommission entstanden sind.
    * @key 20002128/p13/abs9/satz1
    * @key 20002128/p13/abs9/satz2 -/
def gueltigkeitsfeststellungZulaessig (durchSchlichtungsbescheid : Bool) : Wertung := if durchSchlichtungsbescheid then .nein else .ja

/-- § 13a Abs 2: eine Richterin oder ein Richter des Aktivstands im Vorsitz und vier Beisitzer, je zwei von Rektorat (mit
    Universitätsrat) und Ministerium.
    * @key 20002128/p13a/abs2/satz1
    * @key 20002128/p13a/abs2/satz4 -/
def kommissionRichtig (richterImVorsitz : Bool) (beisitzerUniversitaet beisitzerMinisterium : Nat) : Bool :=
  richterImVorsitz && beisitzerUniversitaet == 2 && beisitzerMinisterium == 2

/-- § 13a Abs 2 Satz 2 und 3: Vorsitz für fünf Jahre, Wiederbestellung zulässig. Ergebnis: letzter Tag.
    * @key 20002128/p13a/abs2/satz2 -/
def vorsitzEnde (bestellt : Datum) : Datum := (bestellt.plusJahre 5).vortag

/-- § 13a Abs 2 Satz 5 und 6: beschlussfähig nur vollzählig (fünf), Mehrheit ohne Stimmenthaltung.
    * @key 20002128/p13a/abs2/satz5
    * @key 20002128/p13a/abs2/satz6 -/
def schlichtungBeschluss (anwesende ja nein enthaltung : Nat) : Wertung :=
  if anwesende != 5 then .nein else if enthaltung != 0 then .offen else ofBool (decide (nein < ja) && ja + nein == 5)

/-- § 13a Abs 3: Ausschlüsse für Mitglieder: Ministeriumsmitarbeit, Universitätsangehörigkeit der beteiligten Universität,
    Regierung, Vertretungskörper, Parteifunktion, auch in den letzten vier Jahren.
    * @key 20002128/p13a/abs3/satz2
    * @key 20002128/p13a/abs3/satz3 -/
def mitgliedAusgeschlossen (ministerium universitaetsangehoerig politischJetztOderInVierJahren : Bool) : Wertung :=
  if ministerium || universitaetsangehoerig || politischJetztOderInVierJahren then .ja else .offen

/-- § 13a Abs 3 Satz 1 und 4: einschlägige Tätigkeit und Unabhängigkeit; fehlt eines, ist die Person nicht geeignet.
    * @key 20002128/p13a/abs3/satz1
    * @key 20002128/p13a/abs3/satz4 -/
def beisitzerGeeignet (taetigkeit unabhaengig : Wertung) : Wertung :=
  if taetigkeit == .nein || unabhaengig == .nein then .nein else .offen

/-- § 13a Abs 4 Satz 5: Vor dem Bescheid wirkt die Kommission auf eine Einigung innerhalb von vier Wochen ab Antragstellung hin.
    * @key 20002128/p13a/abs4/satz5 -/
def einigungsfristEnde (antrag : Datum) : Datum := antrag.plusTage 28

/-- § 13b Abs 2: Der Entwicklungsplan wird alle sechs Jahre erstellt und bis 31. Dezember des zweiten Jahres jeder zweiten
    Periode vorgelegt. `periodenBeginn`: erstes Jahr einer Periode, in deren zweitem Jahr die Frist läuft.
    * @key 20002128/p13b/abs2 -/
def entwicklungsplanRechtzeitig (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  if decide (periodenBeginn < abPeriodeEntwicklungsplan) then .offen
  else rechtzeitigMitOderOhneVerschiebung ⟨periodenBeginn + 1, 12, 31⟩ tag

/-- **Fristen der Wissensbilanz, des Entwurfs und der Verhandlungen.** -/
theorem uni_lv_fristen :
    periodenEnde 2025 = ⟨2027, 12, 31⟩ ∧ vorlageBisApril 2026 ⟨2027, 4, 30⟩ = .ja ∧ vorlageBisApril 2026 ⟨2027, 5, 4⟩ = .nein ∧
    entwurfRechtzeitig 2025 ⟨2027, 4, 30⟩ = .ja ∧ entwurfRechtzeitig 2025 ⟨2027, 5, 4⟩ = .nein ∧
    stellungnahmeRechtzeitig 2025 ⟨2027, 8, 31⟩ = .ja ∧ stellungnahmeRechtzeitig 2025 ⟨2027, 9, 2⟩ = .nein ∧
    verhandlungRechtzeitig 2025 ⟨2027, 12, 31⟩ = .ja ∧ verhandlungRechtzeitig 2025 ⟨2028, 1, 4⟩ = .nein ∧
    planungsuebersichtRechtzeitig 2025 ⟨2026, 12, 31⟩ = .ja ∧ planungsuebersichtRechtzeitig 2025 ⟨2027, 1, 5⟩ = .nein ∧
    planungsuebersichtRechtzeitig 2024 ⟨2025, 1, 1⟩ = .offen ∧
    weiterleitungMitStellungnahme ⟨2027, 4, 1⟩ ⟨2027, 4, 29⟩ none = .nein ∧
    weiterleitungMitStellungnahme ⟨2027, 4, 1⟩ ⟨2027, 4, 30⟩ none = .ja ∧
    weiterleitungMitStellungnahme ⟨2027, 4, 1⟩ ⟨2027, 5, 30⟩ (some ⟨2027, 4, 29⟩) = .nein ∧
    weiterleitungMitStellungnahme ⟨2027, 4, 1⟩ ⟨2027, 5, 30⟩ (some ⟨2027, 4, 30⟩) = .ja ∧
    weiterleitungMitStellungnahme ⟨2027, 4, 1⟩ ⟨2027, 4, 5⟩ (some ⟨2027, 4, 6⟩) = .offen ∧
    weiterleitungMitStellungnahme ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ none = .offen ∧
    einigungsfristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ ∧
    vorlageBisApril 2026 ⟨2027, 5, 1⟩ = .nein ∧ entwurfRechtzeitig 2025 ⟨2027, 5, 1⟩ = .nein ∧
    stellungnahmeRechtzeitig 2025 ⟨2027, 9, 1⟩ = .nein ∧ verhandlungRechtzeitig 2025 ⟨2028, 1, 1⟩ = .nein ∧
    planungsuebersichtRechtzeitig 2025 ⟨2027, 1, 1⟩ = .nein ∧ entwicklungsplanRechtzeitig 2025 ⟨2027, 1, 1⟩ = .nein ∧
    entwicklungsplanRechtzeitig 2024 ⟨2024, 1, 1⟩ = .offen := by decide +kernel

/-- **Schlichtung und Rechtsschutz.** -/
theorem uni_schlichtung :
    schlichtungAnrufbar .ja false = .ja ∧ schlichtungAnrufbar .nein false = .offen ∧ schlichtungAnrufbar .offen false = .offen ∧
    schlichtungAnrufbar .ja true = .nein ∧
    schlichtungErlassungspflicht .ja true false = .ja ∧ schlichtungErlassungspflicht .nein true false = .offen ∧
    schlichtungErlassungspflicht .offen true false = .offen ∧ schlichtungErlassungspflicht .ja false false = .offen ∧
    schlichtungErlassungspflicht .ja true true = .nein ∧
    schlichtungOhneEinigung false true 2025 ⟨2028, 1, 4⟩ = .ja ∧ schlichtungOhneEinigung false true 2025 ⟨2027, 12, 31⟩ = .nein ∧
    schlichtungOhneEinigung false true 2026 ⟨2029, 1, 2⟩ = .offen ∧ schlichtungOhneEinigung false false 2025 ⟨2028, 1, 4⟩ = .offen ∧
    schlichtungOhneEinigung true true 2025 ⟨2028, 1, 4⟩ = .nein ∧
    vorherigeGiltWeiter 2025 none none ⟨2028, 1, 1⟩ = .ja ∧ vorherigeGiltWeiter 2025 none none ⟨2027, 12, 31⟩ = .offen ∧
    vorherigeGiltWeiter 2025 (some ⟨2028, 6, 1⟩) none ⟨2028, 5, 31⟩ = .ja ∧
    vorherigeGiltWeiter 2025 (some ⟨2028, 6, 1⟩) none ⟨2028, 6, 1⟩ = .nein ∧
    vorherigeGiltWeiter 2025 none (some ⟨2028, 6, 1⟩) ⟨2028, 6, 1⟩ = .nein ∧
    vorherigeGiltWeiter 2025 none (some ⟨2028, 6, 1⟩) ⟨2028, 5, 31⟩ = .ja ∧
    vorherigeGiltWeiter 2025 none (some ⟨2027, 11, 1⟩) ⟨2028, 1, 1⟩ = .nein ∧
    beschwerdeGericht .gueltigkeit = .bundesverwaltungsgericht ∧ beschwerdeGericht .verpflichtungen = .offen ∧
    beschwerdeGericht .schlichtung = .bundesverwaltungsgericht ∧
    gueltigkeitsfeststellungZulaessig true = .nein ∧ gueltigkeitsfeststellungZulaessig false = .ja := by decide +kernel

/-- **Schlichtungskommission:** fünf, vollzählig, keine Enthaltung. -/
theorem uni_schlichtungskommission :
    kommissionRichtig true 2 2 = true ∧ kommissionRichtig false 2 2 = false ∧ kommissionRichtig true 3 2 = false ∧
    kommissionRichtig true 2 1 = false ∧ vorsitzEnde ⟨2027, 3, 1⟩ = ⟨2032, 2, 29⟩ ∧
    schlichtungBeschluss 5 3 2 0 = .ja ∧ schlichtungBeschluss 5 2 3 0 = .nein ∧ schlichtungBeschluss 4 4 0 0 = .nein ∧
    schlichtungBeschluss 5 3 1 1 = .offen ∧ schlichtungBeschluss 5 3 1 0 = .nein ∧
    mitgliedAusgeschlossen true false false = .ja ∧ mitgliedAusgeschlossen false true false = .ja ∧
    mitgliedAusgeschlossen false false true = .ja ∧ mitgliedAusgeschlossen false false false = .offen ∧
    beisitzerGeeignet .nein .ja = .nein ∧ beisitzerGeeignet .ja .nein = .nein ∧ beisitzerGeeignet .ja .ja = .offen ∧
    entwicklungsplanRechtzeitig 2025 ⟨2026, 12, 31⟩ = .ja ∧ entwicklungsplanRechtzeitig 2025 ⟨2027, 1, 5⟩ = .nein ∧
    entwicklungsplanRechtzeitig 2023 ⟨2024, 1, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.UG.Leistungsvereinbarung
