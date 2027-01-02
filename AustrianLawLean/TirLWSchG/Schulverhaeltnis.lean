import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Tiroler Landwirtschaftliches Schulgesetz 2012: Noten, Aufsteigen, Fernbleiben, Ausschluss und Rechtsmittel

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Landwirtschaftliches Schulgesetz 2012, Gesetzesnummer `20000515`, abgerufen am 30. Dezember 2026,
Stand 31. Dezember 2026. Fassung: § 5 (`LTI40043189`), § 81 (`LTI40044752`), § 88 (`LTI40034000`), § 89 (`LTI40044754`), § 90 (`LTI40034002`),
§ 91 (`LTI40041368`), § 102 (`LTI40034014`), § 106 (`LTI40044762`), § 115 (`LTI40035589`), § 117 (`LTI40046294`),
§ 117a (`LTI40035592`).

Zitate:
* **§ 89 Abs 1**: „in keinem Pflichtgegenstand die Note „Nicht genügend“ enthält“
* **§ 89 Abs 2**: „in höchstens einem Pflichtgegenstand die Note „Nicht genügend“ enthält und dieser Pflichtgegenstand vor der
  Wiederholung der Schulstufe zumindest mit „Befriedigend“ beurteilt wurde.“
* **§ 89 Abs 3 lit b**: „ausgenommen an Berufsschulen“
* **§ 89 Abs 4**: „Diese Rechtsfolgen treten im Fall des § 71 Abs. 7 und 8 nicht ein.“
* **§ 88 Abs 1**: „in einem oder zwei Pflichtgegenständen mit „Nicht genügend“ beurteilt, so darf der Schüler zu Beginn des folgenden
  Schuljahres eine Wiederholungsprüfung ablegen.“
* **§ 90 Abs 3**: „In einer Berufs- oder Fachschule darf insgesamt höchstens einmal eine Schulstufe wiederholt werden.“
* **§ 102 Abs 5**: „Bleibt ein Schüler einer Fachschule länger als eine Woche dem Unterricht fern, ohne das Fernbleiben zu
  rechtfertigen“, „gilt der Schüler als vom Schulbesuch abgemeldet.“
* **§ 106 Abs 4**: „Die Suspendierung darf mit höchstens vier Wochen bemessen werden.“
* **§ 115 Abs 1**: „nicht jedoch mit E-Mail, innerhalb von fünf Tagen bei der Schule einzubringen.“
* **§ 117a Abs 1**: „die Beschwerde an das Landesverwaltungsgericht innerhalb von fünf Tagen bei der Schule einzubringen.“
* **§ 117 Abs 2**: „spätestens aber vier Wochen nach deren Einlangen“

## Geltungsbeginn

Alle Funktionen mit einem Tag geben vor dem 1. September 2023 `none` (`ab`). Das deckt die jüngste der hier verwendeten Fassungen
und die Zeit ab, in der nach § 129a eine COVID-19-Verordnung Fristen und Regeln über das Aufsteigen ändern konnte (auch rückwirkend).
Auch die Fristenunterbrechung im Frühjahr 2020 (COVID-19-VwBG) liegt vor `ab`.
Dass nach dem 31. August 2023 keine solche Verordnung mehr wirkt, ist eine Annahme (nicht im Landesgesetzblatt nachgelesen).
Frühere Fassungen der §§ 81, 89, 91 und 106 sind nicht gelesen.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (Titel des Gesetzes; Verwaltungsgerichtshof, Landesverwaltungsgerichte, Verfassungsgerichtshof): kein
Rechtssatz gefunden. Das Modell folgt deshalb dem Wortlaut.

## Befunde

* **Für die Beschwerde bleiben nur fünf Tage** (`beschwerde_kurz`): § 117a Abs 1, statt der sonst üblichen vier Wochen; in Salzburg
  sind es zwei Wochen.
* **Wer wiederholt, steigt auch mit einem „Nicht genügend“ auf** (`wiederholer_mit_einem_nichtGenuegend`), wenn der Gegenstand vor
  der Wiederholung mindestens „Befriedigend“ war; die Klassenkonferenz wird dafür nicht gefragt.
* **Fernbleiben gilt nur in der Fachschule als Abmeldung** (`berufsschule_keine_abmeldung`).

## Wortlautfragen ohne eigenen Rechtssatz

* **Nachfrist der Erziehungsberechtigten:** § 5 Abs 4 lässt ihre Befugnis erst mit dem Fristablauf entstehen. Ob sie schon davor
  handeln können, und wie die drei Werktage zählen, ist offen.
* **Nachgeholtes Pflichtpraktikum:** § 89 Abs 4 nimmt nur § 71 Abs 7 und 8 aus, nicht die Bewilligung nach § 71 Abs 6, das Praktikum
  bis ein Jahr nach der höchsten Schulstufe nachzuholen. Das Modell gibt dort `offen`.
* **Wann eine Abmeldung wirkt:** Die Woche der Aufforderung läuft nach dem Modell ab ihrer Zustellung (Lesart); der Text sagt „binnen
  einer weiteren Woche“. Fällt ihr Ende auf einen freien Tag, ist bis zum nächsten Werktag `offen`.
* **Fünf Tage beim Widerspruch:** Ob ein Ende an einem freien Tag verschoben wird, ist offen (das AVG gilt für die Schulorgane nicht
  ausdrücklich); dazwischen `offen`. Für die Beschwerde rechnet das Modell nach § 33 Abs 2 AVG.

## Nicht modelliert

* Vorläufiger Besuch der nächsten Stufe (§ 117 Abs 3 und 4), Übergang der Zuständigkeit (§ 117 Abs 2) und Wiederaufnahme nach
  einer Abmeldung (§ 102 Abs 5 Satz 2).
* @nicht-modelliert 20000515/p5/abs1: allgemeine Vertretung durch Erziehungs- und Lehrberechtigte
* @nicht-modelliert 20000515/p5/abs2: Volljährigkeit; als Eingabe `volljaehrig` beim Antrag, sonst ändert sie kein abgebildetes Ergebnis
* @nicht-modelliert 20000515/p81/abs1: Maßstab der Leistungsbeurteilung, Wertung der Lehrperson
* @nicht-modelliert 20000515/p81/abs2: Anlass und Verständigung der Feststellungsprüfung
* @nicht-modelliert 20000515/p81/abs4: Prüfung nach versäumtem praktischem Unterricht („wesentliche“ Bereiche)
* @nicht-modelliert 20000515/p81/abs5: Aufzeichnungspflicht der Lehrperson
* @nicht-modelliert 20000515/p81/abs6: Termin der Klassenkonferenz und Bekanntgabe ihrer Entscheidung
* @nicht-modelliert 20000515/p81/abs7: Termin der Klassenkonferenz an lehrgangsmäßigen Berufsschulen
* @nicht-modelliert 20000515/p81/abs8: sinngemäße Geltung für Privatschulen mit Öffentlichkeitsrecht
* @nicht-modelliert 20000515/p88/abs2: Termine der Wiederholungsprüfung
* @nicht-modelliert 20000515/p88/abs3: Ablegung nach einem Schulwechsel und Vermerk im Zeugnis
* @nicht-modelliert 20000515/p88/abs5: Stoff und Form der Wiederholungsprüfung
* @nicht-modelliert 20000515/p88/abs6: Prüfer, Beisitzer und Aufzeichnungen
* @nicht-modelliert 20000515/p88/abs7: sinngemäße Geltung für Privatschulen mit Öffentlichkeitsrecht
* @nicht-modelliert 20000515/p102/abs1: Fälle des zulässigen Fernbleibens; die Rechtfertigung ist Eingabe von `abgemeldet`
* @nicht-modelliert 20000515/p102/abs2: Beispiele der gerechtfertigten Verhinderung („insbesondere“), Wertung im Einzelfall
* @nicht-modelliert 20000515/p102/abs3: Benachrichtigung der Schule und ärztliches Zeugnis
* @nicht-modelliert 20000515/p102/abs4: Erlaubnis zum Fernbleiben aus wichtigen Gründen, Ermessen
* @nicht-modelliert 20000515/p106/abs1/lita: Versetzung in eine Parallelklasse oder einen anderen Lehrgang
* @nicht-modelliert 20000515/p106/abs3: Verfahren über den Ausschlussantrag, Rüge und Bescheid
* @nicht-modelliert 20000515/p106/abs5: Reichweite des Ausschlusses; daneben sperrt § 91 Abs 4 die Aufnahme in Fachschulen gleicher Fachrichtung
* @nicht-modelliert 20000515/p106/abs6: Einschränkung oder Aufhebung eines Ausschlusses, Ermessen
* @nicht-modelliert 20000515/p106/abs7: Folgen für das Schülerheim
* @nicht-modelliert 20000515/p115/abs3: Wirkung des Widerspruchs und Erledigung mit Bescheid
* @nicht-modelliert 20000515/p115/abs4: Inhalt der Bescheide
* @nicht-modelliert 20000515/p117/abs5: Hemmung in den Ferien; die Fristen zur Entscheidung stehen nur als Dauer da
* @nicht-modelliert 20000515/p117a/abs3: Durchführung der kommissionellen Prüfung
* @nicht-modelliert 20000515/p117a/abs4: Bescheid über das Prüfungsergebnis
* @nicht-modelliert 20000515/p5/abs3/lita: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litb: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litc: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litd: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/lite: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litf: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/lith: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/liti: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litj: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litk: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p5/abs3/litl: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit g gerechnet
* @nicht-modelliert 20000515/p88/abs1/satz2: Die Berechtigung zum Aufsteigen bleibt trotz Wiederholungsprüfung erhalten; die Prüfung ist keine Eingabe von `aufsteigen`
* @nicht-modelliert 20000515/p90/abs2/satz3: Ausstellung des Jahreszeugnisses über die wiederholte Schulstufe
* @nicht-modelliert 20000515/p102/abs5/satz2: Wiederaufnahme nach einer Abmeldung, Bewilligung der Schulbehörde
* @nicht-modelliert 20000515/p102/abs5/satz3: Information der Verantwortlichen an Berufsschulen
* @nicht-modelliert 20000515/p106/abs1/satz1: Einleitung; die Maßnahmen stehen in lit a und b
* @nicht-modelliert 20000515/p106/abs2/satz2: Anhörung vor dem Beschluss, Verfahren
* @nicht-modelliert 20000515/p106/abs4/satz4: Auskunft über den Lehrstoff während der Suspendierung
* @nicht-modelliert 20000515/p106/abs4/satz5: Feststellungsprüfung nach einer Suspendierung
* @nicht-modelliert 20000515/p115/abs1/satz3: Weiterleitung des Widerspruchs
* @nicht-modelliert 20000515/p117/abs2/satz2: Übergang der Zuständigkeit auf die Schulbehörde bei Säumnis, Verfahren
* @nicht-modelliert 20000515/p117/abs2/satz3: Übergang der Zuständigkeit auf die Schulbehörde bei Säumnis, Verfahren
* @nicht-modelliert 20000515/p117/abs2/satz4: Übergang der Zuständigkeit auf die Schulbehörde bei Säumnis, Verfahren
* @nicht-modelliert 20000515/p117/abs3/satz2: Besuch des Unterrichts bis zur Entscheidung über den Widerspruch
* @nicht-modelliert 20000515/p117/abs4/satz2: Besuch des Unterrichts bis zur Entscheidung des Landesverwaltungsgerichtes
* @nicht-modelliert 20000515/p117a/abs1/satz2: Vorlage der Beschwerde, keine Beschwerdevorentscheidung
* § 91 Abs 1 bis 6 außer der Abmeldung nach § 102 Abs 5; § 106 Abs 1 lit a (Versetzung in eine Parallelklasse).
* §§ 114 und 116 (Parteien, Zustellung); §§ 57 bis 63 (Aufnahme, Übertritt); §§ 79, 80, 82, 83 und 84 (Unterricht, Verhalten,
  Zeugnisse).
* Leistungsbeurteilungsverordnung für land- und forstwirtschaftliche Berufs- und Fachschulen (`20000568`): Text nicht gelesen.
* Landwirtschaftliche Schulveranstaltungs-Verordnung (`20000052`): Ihr § 11 Abs 4 regelt den Ausschluss von einer Veranstaltung,
  nicht von der Schule.
* Verordnung über die Verwandtstellung von Lehrberufen und die Anrechnung von Lehrzeiten (`20000061`): betrifft die Lehre, ändert
  hier kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 3 und 4, 81 Abs 3, 88 bis 90, 102 Abs 5, 106, 115, 117 und 117a Tiroler Landwirtschaftliches Schulgesetz 2012 (Aufsteigen, Wiederholen, Abmeldung, Ausschluss, Rechtsmittel) | `wiederholer_mit_einem_nichtGenuegend`, `berufsschule_keine_abmeldung`

namespace AustrianLawLean.TirLWSchG.Schulverhaeltnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung Ende argKalender Regel)

/-- Ab diesem Tag rechnet das Modell (siehe „Geltungsbeginn“). -/
def ab : Datum := ⟨2023, 9, 1⟩

/-- `a` ab `ab`, davor `none`. -/
def geltend {α : Type} (tag : Datum) (a : α) : Option α := AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag ab tag a

/-! ## Aufsteigen (§ 89) -/

/-- Das Jahreszeugnis und was § 89 sonst verlangt. -/
structure Zeugnis where
  /-- § 89 Abs 1: Beurteilung in allen Pflichtgegenständen. -/
  alleBeurteilt : Bool
  /-- Zahl der Pflichtgegenstände mit „Nicht genügend“. -/
  nichtGenuegend : Nat
  /-- § 89 Abs 2: Die Schulstufe wird wiederholt. -/
  wiederholt : Bool
  /-- § 89 Abs 2: Der Gegenstand mit „Nicht genügend“ war vor der Wiederholung mindestens „Befriedigend“. -/
  vorherBefriedigend : Bool
  /-- § 89 Abs 3 lit a: „Nicht genügend“ im selben Pflichtgegenstand schon im Jahreszeugnis davor. -/
  vorjahrGleicherGegenstand : Bool
  /-- § 89 Abs 3 lit b: Der Gegenstand ist in einer höheren Schulstufe vorgesehen. -/
  hoeherVorgesehen : Bool
  /-- § 89 Abs 3 lit b: Berufsschule (sonst Fachschule). -/
  berufsschule : Bool
  /-- § 89 Abs 3 lit c: Feststellung der Klassenkonferenz. -/
  konferenz : Wertung
  /-- § 89 Abs 4: Das vorgeschriebene Pflichtpraktikum der Fachschule wurde nicht zurückgelegt. -/
  praktikumFehlt : Bool
  /-- § 71 Abs 7 oder 8: Praktikum umgewandelt, befreit oder entfallen. -/
  praktikumEntfallen : Bool
  /-- § 71 Abs 6: Nachholen bewilligt. -/
  nachholenBewilligt : Bool
  /-- § 90 Abs 2 Satz 4: Dies ist das Jahreszeugnis einer freiwillig wiederholten Schulstufe. -/
  freiwilligWiederholt : Bool

/-- Ergebnis der Berechtigung zum Aufsteigen. -/
inductive Aufstieg where
  /-- Berechtigt (bzw. letzte Stufe erfolgreich abgeschlossen). -/
  | berechtigt
  /-- Nicht berechtigt. -/
  | nichtBerechtigt
  /-- Der Text entscheidet es nicht oder die Klassenkonferenz hat noch nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 89 Abs 1 bis 3 ohne das Praktikum. -/
def nachNoten (z : Zeugnis) : Aufstieg :=
  if 2 ≤ z.nichtGenuegend then .nichtBerechtigt
  else if z.nichtGenuegend = 0 then
    if z.alleBeurteilt then .berechtigt else if z.wiederholt then .offen else .nichtBerechtigt
  else if z.wiederholt && z.vorherBefriedigend then (if z.alleBeurteilt then .berechtigt else .offen)
  else if z.vorjahrGleicherGegenstand then .nichtBerechtigt
  else if !z.berufsschule && !z.hoeherVorgesehen then .nichtBerechtigt
  else match z.konferenz with
    | .ja => if z.alleBeurteilt then .berechtigt else .offen
    | .nein => .nichtBerechtigt
    | .offen => .offen

/-- Berechtigung zum Aufsteigen (§ 89): das fehlende Pflichtpraktikum der Fachschule geht vor (Abs 4).

Wer freiwillig wiederholt, durfte schon aufsteigen; das günstigere Zeugnis davor bleibt maßgeblich, die Berechtigung also
bestehen (§ 90 Abs 2 Satz 4).

@key 20000515/p90/abs2/satz4
@key 20000515/p89/abs1
@key 20000515/p89/abs2
@key 20000515/p89/abs3
@key 20000515/p89/abs4 -/
def aufsteigen (z : Zeugnis) : Aufstieg :=
  if z.freiwilligWiederholt then .berechtigt
  else if !z.berufsschule && z.praktikumFehlt && !z.praktikumEntfallen then
    if z.nachholenBewilligt && nachNoten z != .nichtBerechtigt then .offen else .nichtBerechtigt
  else nachNoten z

/-- `aufsteigen` am Tag des Zeugnisses. -/
def aufsteigenAm (tag : Datum) (z : Zeugnis) : Option Aufstieg := geltend tag (aufsteigen z)

/-- Muster: Fachschule, alles beurteilt, ein „Nicht genügend“, in höherer Stufe vorgesehen, Konferenz bejaht. -/
def muster : Zeugnis := ⟨true, 1, false, false, false, true, false, .ja, false, false, false, false⟩

example : aufsteigen muster = .berechtigt := by decide
example : aufsteigen { muster with nichtGenuegend := 0, konferenz := .nein } = .berechtigt := by decide
example : aufsteigen { muster with nichtGenuegend := 2 } = .nichtBerechtigt := by decide
example : aufsteigen { muster with konferenz := .offen } = .offen := by decide
example : aufsteigen { muster with konferenz := .nein } = .nichtBerechtigt := by decide
example : aufsteigen { muster with vorjahrGleicherGegenstand := true } = .nichtBerechtigt := by decide
example : aufsteigen { muster with hoeherVorgesehen := false } = .nichtBerechtigt := by decide
example : aufsteigen { muster with hoeherVorgesehen := false, berufsschule := true } = .berechtigt := by decide
example : aufsteigen { muster with wiederholt := true, vorherBefriedigend := true, konferenz := .nein } = .berechtigt := by decide
example : aufsteigen { muster with alleBeurteilt := false } = .offen := by decide
example : aufsteigen { muster with alleBeurteilt := false, nichtGenuegend := 0 } = .nichtBerechtigt := by decide
/- Ist ein Gegenstand nicht beurteilt und scheiden Abs 2 und 3 aus, steht das Nein fest. -/
example : aufsteigen { muster with alleBeurteilt := false, vorjahrGleicherGegenstand := true } = .nichtBerechtigt := by decide
example : aufsteigen { muster with alleBeurteilt := false, konferenz := .nein } = .nichtBerechtigt := by decide
example : aufsteigen { muster with alleBeurteilt := false, hoeherVorgesehen := false } = .nichtBerechtigt := by decide
example : aufsteigen { muster with alleBeurteilt := false, wiederholt := true, vorherBefriedigend := true, konferenz := .nein }
    = .offen := by decide
example : aufsteigen { muster with praktikumFehlt := true } = .nichtBerechtigt := by decide
example : aufsteigen { muster with praktikumFehlt := true, praktikumEntfallen := true } = .berechtigt := by decide
example : aufsteigen { muster with praktikumFehlt := true, nachholenBewilligt := true } = .offen := by decide
example : aufsteigen { muster with praktikumFehlt := true, berufsschule := true } = .berechtigt := by decide
example : aufsteigenAm ⟨2023, 8, 31⟩ muster = none := by decide
example : aufsteigenAm ⟨2023, 9, 1⟩ muster = some .berechtigt := by decide

/-- Wer die Stufe wiederholt und nur in einem Gegenstand „Nicht genügend“ hat, der vorher mindestens „Befriedigend“ war, steigt
    auf, ohne dass es auf die Klassenkonferenz ankommt (§ 89 Abs 2). -/
theorem wiederholer_mit_einem_nichtGenuegend (z : Zeugnis) (hb : z.alleBeurteilt = true) (hn : z.nichtGenuegend = 1)
    (hw : z.wiederholt = true) (hv : z.vorherBefriedigend = true) (hp : z.praktikumFehlt = false) :
    aufsteigen z = .berechtigt := by
  simp [aufsteigen, nachNoten, hb, hn, hw, hv, hp]

example : aufsteigen { muster with wiederholt := true, vorherBefriedigend := true, konferenz := .offen } = .berechtigt :=
  wiederholer_mit_einem_nichtGenuegend _ rfl rfl rfl rfl rfl

/-- Mit zwei oder mehr „Nicht genügend“ steigt niemand auf, außer nach einer freiwilligen Wiederholung. -/
theorem zwei_nichtGenuegend (z : Zeugnis) (h : 2 ≤ z.nichtGenuegend) (hf : z.freiwilligWiederholt = false) :
    aufsteigen z = .nichtBerechtigt := by
  have : nachNoten z = .nichtBerechtigt := by simp [nachNoten, h]
  unfold aufsteigen
  simp only [hf]
  split <;> simp_all

example : aufsteigen { muster with nichtGenuegend := 3 } = .nichtBerechtigt := zwei_nichtGenuegend _ (by decide) rfl
example : aufsteigen { muster with nichtGenuegend := 2, freiwilligWiederholt := true } = .berechtigt := by decide

/-! ## Wiederholungsprüfung (§ 88) und Nachtragsprüfung (§ 81 Abs 3) -/

/-- Darf eine Wiederholungsprüfung in den Pflichtgegenständen abgelegt werden? (§ 88 Abs 1: ein oder zwei „Nicht genügend“.)

@key 20000515/p88/abs1/satz1 -/
def wiederholungspruefung (nichtGenuegend : Nat) : Bool := decide (1 ≤ nichtGenuegend) && decide (nichtGenuegend ≤ 2)

/-- Darf sie auch in Freigegenständen abgelegt werden? (§ 88 Abs 4: in einem oder zwei.)

@key 20000515/p88/abs4 -/
def wiederholungspruefungFrei (nichtGenuegendFrei : Nat) : Bool := wiederholungspruefung nichtGenuegendFrei

example : wiederholungspruefung 0 = false := by decide
example : wiederholungspruefung 1 = true := by decide
example : wiederholungspruefung 2 = true := by decide
example : wiederholungspruefung 3 = false := by decide
example : wiederholungspruefungFrei 2 = true := by decide

/-- Ist die Dauer der Stundung zulässig (Satz 1)? Mindestens acht und höchstens zwölf Wochen, in Tagen. `bisLehrgang` ist bei
    lehrgangsmäßigen Berufsschulen die Zahl der Tage bis zum Beginn des nächsten der Schulstufe entsprechenden
    Lehrganges, sonst `none`; länger darf dort nicht gestundet werden. Ob dieser Beginn neben oder statt der zwölf Wochen begrenzt,
    sagt der Text nicht deutlich (dazwischen `offen`), ebenso nicht, was gilt, wenn er vor Ablauf von acht Wochen liegt. Geprüft wird
    nur die Dauer, nicht „ohne eigenes Verschulden“ und nicht die Erfolgsaussicht.

@key 20000515/p81/abs3/satz1 -/
def stundungZulaessig (tage : Nat) (bisLehrgang : Option Nat) : Wertung :=
  match bisLehrgang with
  | none => if 56 ≤ tage && tage ≤ 84 then .ja else .nein
  | some g =>
    if g < tage then .nein
    else if 56 ≤ tage then (if tage ≤ 84 then .ja else .offen)
    else if g < 56 then .offen else .nein

example : stundungZulaessig 55 none = .nein := by decide
example : stundungZulaessig 56 none = .ja := by decide
example : stundungZulaessig 84 none = .ja := by decide
example : stundungZulaessig 85 none = .nein := by decide
example : stundungZulaessig 84 (some 70) = .nein := by decide
example : stundungZulaessig 70 (some 70) = .ja := by decide
example : stundungZulaessig 85 (some 200) = .offen := by decide
example : stundungZulaessig 55 (some 200) = .nein := by decide
example : stundungZulaessig 40 (some 40) = .offen := by decide

/-- Der `n`-te Tag nach `t`, der nicht `frei` ist (höchstens `fuel` Tage geprüft). -/
def nterWerktag (frei : Nat → Bool) : Nat → Nat → Nat → Nat
  | 0, _, t => t
  | _, 0, t => t
  | fuel + 1, n + 1, t => nterWerktag frei fuel (if frei (t + 1) then n + 1 else n) (t + 1)

/-- Wer den Antrag auf Wiederholung der Nachtragsprüfung wann stellt. -/
structure Antrag where
  /-- Tag der nicht bestandenen Nachtragsprüfung. -/
  pruefung : Datum
  /-- Tag des Antrags. -/
  eingang : Datum
  /-- Die Schülerin oder der Schüler ist volljährig (§ 5 Abs 2). -/
  volljaehrig : Bool
  /-- Den Antrag stellen die Erziehungsberechtigten. -/
  vonEltern : Bool
  /-- § 5 Abs 3: Die Kenntnisnahme durch die Erziehungsberechtigten ist nachgewiesen (bedeutsam nur beim eigenen Antrag
  Minderjähriger). -/
  kenntnisnahme : Bool

/-- Nachfrist der Erziehungsberechtigten (§ 5 Abs 4): ihre Befugnis entsteht mit dem Fristablauf und erlischt nach drei
    Werktagen. Gezählt wird ab dem rechnerischen oder dem verschobenen Fristablauf, mit und ohne Samstag; dazwischen `offen`.
    Solange die Frist der Schülerin oder des Schülers noch läuft oder laufen kann, ist `offen`, ob die Eltern schon handeln
    können. Vor 2000 `offen` (die Tageszählung beginnt 2000). -/
def nachfristEltern (pruefung eingang : Datum) : Wertung :=
  if pruefung.jahr < 2000 then .offen else
  let ende := Datum.plusTage pruefung 3
  if rechtzeitigMitOderOhneVerschiebung ende eingang != .nein then .offen
  else
    let k := argKalender .offen
    let frueh := nterWerktag (Regel.abgb903.frei k true) 60 3 ende.toTag
    let spaet := nterWerktag (Regel.avg33.frei k true) 60 3 (fristendeAvg33 ende).toTag
    (Ende.aus frueh spaet).rechtzeitig eingang.toTag

/-- Ist der Antrag auf Wiederholung einer nicht bestandenen Nachtragsprüfung rechtzeitig? „spätestens am dritten Tag nach der
    Ablegung“ (§ 81 Abs 3 Satz 2); ob ein Ende an einem freien Tag verschoben wird, ist offen. Bei Minderjährigen kommt die
    Nachfrist der Erziehungsberechtigten dazu; ohne nachgewiesene Kenntnisnahme ist der eigene Antrag nicht sicher wirksam.

@key 20000515/p81/abs3/satz2
@key 20000515/p5/abs3/satz1
@key 20000515/p5/abs3/litg
@key 20000515/p5/abs4 -/
def antragNachtragRechtzeitig (a : Antrag) : Option Wertung :=
  geltend a.pruefung <|
    if a.vonEltern then
      if a.volljaehrig then .nein else nachfristEltern a.pruefung a.eingang
    else
      let w := rechtzeitigMitOderOhneVerschiebung (Datum.plusTage a.pruefung 3) a.eingang
      if !a.volljaehrig && !a.kenntnisnahme then Wertung.und .offen w else w

/-- Muster: Prüfung am Montag, 8. Juni 2026, eigener Antrag einer minderjährigen Person mit Kenntnisnahme. -/
def musterAntrag : Antrag := ⟨⟨2026, 6, 8⟩, ⟨2026, 6, 11⟩, false, false, true⟩

example : antragNachtragRechtzeitig musterAntrag = some .ja := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with eingang := ⟨2026, 6, 12⟩ } = some .nein := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with pruefung := ⟨2026, 6, 1⟩, eingang := ⟨2026, 6, 5⟩ } = some .offen := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with kenntnisnahme := false } = some .offen := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with eingang := ⟨2026, 6, 12⟩, kenntnisnahme := false } = some .nein := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true } = some .offen := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, eingang := ⟨2026, 6, 15⟩ } = some .ja := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, eingang := ⟨2026, 6, 16⟩ } = some .offen := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, eingang := ⟨2026, 6, 17⟩ } = some .nein := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, volljaehrig := true } = some .nein := by
  decide +kernel

/-! ## Wiederholen und Höchstdauer (§ 90) -/

/-- Darf die Schulstufe wiederholt werden? -/
inductive Wiederholen where
  /-- Ja (§ 90 Abs 1 und 3). -/
  | darf
  /-- Nicht: die eine Wiederholung ist verbraucht und nicht verlängert. -/
  | darfNicht
  /-- Nach der bewilligten Verlängerung der Höchstdauer: Ob eine zweite Wiederholung erlaubt ist, sagt § 90 Abs 3 nicht. -/
  | offen
  /-- Wer zum Aufsteigen berechtigt ist, wiederholt nur auf bewilligtes Ansuchen (§ 90 Abs 2). -/
  | nurAufAnsuchen
  deriving DecidableEq, Repr

/-- Wiederholen ohne Aufstiegsberechtigung; `bisher` sind die schon wiederholten Schulstufen (die freiwillige zählt mit, Lesart
    nach Abs 2 Satz 2), `verlaengert` die bewilligte Verlängerung um ein Schuljahr (Abs 3 Satz 2).

@key 20000515/p90/abs1
@key 20000515/p90/abs3/satz1
@key 20000515/p90/abs3/satz2 -/
def wiederholen (aufstiegsberechtigt : Bool) (bisher : Nat) (verlaengert : Bool) : Wiederholen :=
  if aufstiegsberechtigt then .nurAufAnsuchen
  else if bisher = 0 then .darf
  else if bisher = 1 && verlaengert then .offen
  else .darfNicht

example : wiederholen false 0 false = .darf := by decide
example : wiederholen false 1 false = .darfNicht := by decide
example : wiederholen false 1 true = .offen := by decide
example : wiederholen false 2 true = .darfNicht := by decide
example : wiederholen true 0 false = .nurAufAnsuchen := by decide

/-- Die Schulleitung kann nur verlängern, wenn der längere Besuch durch Krankheit, eine freiwillige Wiederholung oder gleichwertige
    Gründe bedingt ist; sonst darf sie nicht. Ob sie dann verlängert, steht in ihrem Ermessen (`offen`). -/
def verlaengerungMoeglich (krankheit freiwilligWiederholt gleichwertig : Bool) : Wertung :=
  if krankheit || freiwilligWiederholt || gleichwertig then .offen else .nein

example : verlaengerungMoeglich false false false = .nein := by decide
example : verlaengerungMoeglich true false false = .offen := by decide
example : verlaengerungMoeglich false true false = .offen := by decide
example : verlaengerungMoeglich false false true = .offen := by decide

/-- Muss die Schulbehörde die freiwillige Wiederholung bewilligen (§ 90 Abs 2)? Sie „hat zu bewilligen“, wenn ein Rückstand aus
    den genannten Gründen aufgeholt werden soll und die Einordnung in die neue Klasse zu erwarten ist, nur einmal im Bildungsgang
    und nur, wenn eine Wiederholung nach Abs 3 nicht ausgeschlossen ist (`wiederholen`). Gefragt ist das Ansuchen einer zum
    Aufsteigen berechtigten Person.

@key 20000515/p90/abs2/satz1
@key 20000515/p90/abs2/satz2 -/
def freiwilligBewilligen (rueckstandGrund einordnung : Wertung) (schonFreiwillig : Bool) (bisher : Nat)
    (verlaengert : Bool) : Wertung :=
  if schonFreiwillig || wiederholen false bisher verlaengert == .darfNicht then .nein
  else if wiederholen false bisher verlaengert == .offen then Wertung.und .offen (Wertung.und rueckstandGrund einordnung)
  else Wertung.und rueckstandGrund einordnung

example : freiwilligBewilligen .ja .ja false 0 false = .ja := by decide
example : freiwilligBewilligen .ja .offen false 0 false = .offen := by decide
example : freiwilligBewilligen .nein .offen false 0 false = .nein := by decide
example : freiwilligBewilligen .ja .ja true 0 false = .nein := by decide
example : freiwilligBewilligen .ja .ja false 1 false = .nein := by decide
example : freiwilligBewilligen .ja .ja false 1 true = .offen := by decide
example : freiwilligBewilligen .ja .ja false 2 true = .nein := by decide

/-! ## Abmeldung durch Fernbleiben (§ 102 Abs 5) -/

/-- Lage beim unentschuldigten Fernbleiben. -/
structure Fernbleiben where
  /-- Fachschule (sonst Berufsschule). -/
  fachschule : Bool
  /-- Tage des Fernbleibens in Folge. -/
  tage : Nat
  /-- Gerechtfertigt im Sinn des Abs 3. -/
  gerechtfertigt : Bool
  /-- Tag, an dem die schriftliche Aufforderung zuging. -/
  aufforderung : Datum
  /-- Tag, an dem die Mitteilung eintraf; `none`: keine. -/
  mitteilung : Option Datum

/-- Gilt der Schüler am Tag `heute` als abgemeldet? Nur in der Fachschule, nur nach mehr als einer Woche ohne Rechtfertigung, und
    nur, wenn binnen einer weiteren Woche nach der Aufforderung keine Mitteilung eintrifft. Endet diese Woche an einem freien Tag, ist
    bis zum nächsten Werktag `offen`.

@key 20000515/p102/abs5/satz1 -/
def abgemeldet (f : Fernbleiben) (heute : Datum) : Option Wertung :=
  geltend f.aufforderung <|
    if !f.fachschule || f.gerechtfertigt || decide (f.tage ≤ 7) then .nein
    else
      let ende := Datum.plusTage f.aufforderung 7
      let spaet := fristendeAvg33 ende
      match f.mitteilung with
      | some m => if Datum.le m ende then .nein else if Datum.lt spaet m then .ja else .offen
      | none => if Datum.le heute ende then .nein else if Datum.lt spaet heute then .ja else .offen

/-- Muster: acht Tage ohne Entschuldigung, Aufforderung am Montag, 1. Juni 2026. -/
def musterFern : Fernbleiben := ⟨true, 8, false, ⟨2026, 6, 1⟩, none⟩

example : abgemeldet musterFern ⟨2026, 6, 8⟩ = some .nein := by decide +kernel
example : abgemeldet musterFern ⟨2026, 6, 9⟩ = some .ja := by decide +kernel
example : abgemeldet { musterFern with tage := 7 } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel
example : abgemeldet { musterFern with gerechtfertigt := true } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel
example : abgemeldet { musterFern with mitteilung := some ⟨2026, 6, 8⟩ } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel
example : abgemeldet { musterFern with mitteilung := some ⟨2026, 6, 9⟩ } ⟨2026, 6, 30⟩ = some .ja := by decide +kernel
/- Aufforderung am Samstag, 6. Juni 2026: die Woche endet am Samstag, 13. Juni, das Ende kann auf Montag, 15. Juni rücken. -/
example : abgemeldet { musterFern with aufforderung := ⟨2026, 6, 6⟩ } ⟨2026, 6, 15⟩ = some .offen := by decide +kernel
example : abgemeldet { musterFern with aufforderung := ⟨2026, 6, 6⟩ } ⟨2026, 6, 16⟩ = some .ja := by decide +kernel

/-- In der Berufsschule führt kein Fernbleiben zur Abmeldung; dort sind nur die Verantwortlichen zu informieren. -/
theorem berufsschule_keine_abmeldung (f : Fernbleiben) (heute : Datum) (h : f.fachschule = false)
    (w : Wertung) (hw : abgemeldet f heute = some w) : w = .nein := by
  unfold abgemeldet geltend AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag at hw
  split at hw <;> simp_all

example : abgemeldet { musterFern with fachschule := false } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

/-! ## Ausschluss, Suspendierung, Internat (§ 106) -/

/-- Darf die Schulkonferenz den Antrag auf Ausschluss beschließen (§ 106 Abs 2)? Voraussetzung ist, dass mit Versetzung oder
    Internatsausschluss nicht das Auslangen gefunden werden kann (`mildereReichenNicht`). Die schwere Pflichtverletzung bei
    erfolglosen Erziehungsmitteln und die dauernde Gefährdung sind genannte Gründe dafür („insbesondere weil“); die Lesart ist, dass
    ein festgestellter Grund die offene Frage beantwortet, aber nicht die festgestellte Eignung der gelinderen Maßnahme verdrängt.

@key 20000515/p106/abs2/satz1 -/
def ausschlussAntrag (schwereVerletzung mittelErfolglos dauerndeGefaehrdung mildereReichenNicht : Wertung) : Wertung :=
  if mildereReichenNicht = .nein then .nein
  else Wertung.oder (Wertung.oder (Wertung.und schwereVerletzung mittelErfolglos) dauerndeGefaehrdung) mildereReichenNicht

/-- Reicht eine gelindere Maßnahme, wird kein Antrag beschlossen. -/
theorem kein_antrag_wenn_milderes_reicht (a b c : Wertung) : ausschlussAntrag a b c .nein = .nein := rfl

example : ausschlussAntrag .ja .ja .ja .nein = .nein := kein_antrag_wenn_milderes_reicht _ _ _
example : ausschlussAntrag .ja .ja .nein .offen = .ja := by decide
example : ausschlussAntrag .ja .nein .nein .offen = .offen := by decide
example : ausschlussAntrag .nein .nein .ja .offen = .ja := by decide
example : ausschlussAntrag .nein .nein .nein .ja = .ja := by decide
example : ausschlussAntrag .nein .nein .nein .offen = .offen := by decide

/-- Suspendierung nur bei Gefahr in Verzug und höchstens vier Wochen (§ 106 Abs 4), in Tagen.

@key 20000515/p106/abs4/satz1
@key 20000515/p106/abs4/satz2
@nicht-modelliert 20000515/p106/abs4/satz3: Aufhebung der Suspendierung, sobald die Gefahr wegfällt -/
def suspendierung (gefahrInVerzug : Wertung) (tage : Nat) : Wertung :=
  if 28 < tage then .nein else gefahrInVerzug

example : suspendierung .ja 28 = .ja := by decide
example : suspendierung .ja 29 = .nein := by decide
example : suspendierung .nein 1 = .nein := by decide
example : suspendierung .offen 28 = .offen := by decide

/-- Ausschluss aus dem Internat durch die Schulleitung: bis zu vier Wochen, wenn er aus erzieherischen Gründen notwendig ist (Abs 1
    lit b).

@key 20000515/p106/abs1/litb -/
def internatAusschluss (erzieherischNotwendig : Wertung) (tage : Nat) : Wertung :=
  if 28 < tage then .nein else erzieherischNotwendig

example : internatAusschluss .ja 28 = .ja := by decide
example : internatAusschluss .ja 29 = .nein := by decide

/-! ## Rechtsmittel (§§ 115, 117a) und Entscheidungsfristen (§ 117) -/

/-- Wie der Widerspruch eingebracht wird. -/
inductive Form where
  /-- Schriftlich, nicht mit E-Mail. -/
  | schriftlich
  /-- Mit E-Mail: ausgeschlossen. -/
  | email
  /-- Bloß mündlich. -/
  | muendlich
  deriving DecidableEq, Repr

/-- Ist der Widerspruch rechtzeitig und in der Form zulässig? `beginn` ist die mündliche Verkündung oder, bei schriftlicher
    Ausfertigung, die Zustellung (Abs 2).

@key 20000515/p115/abs1/satz1
@key 20000515/p115/abs1/satz2
@key 20000515/p115/abs2 -/
def widerspruch (beginn eingebracht : Datum) (f : Form) : Option Wertung :=
  geltend beginn <|
    match f with
    | .schriftlich => rechtzeitigMitOderOhneVerschiebung (Datum.plusTage beginn 5) eingebracht
    | _ => .nein

example : widerspruch ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ .schriftlich = some .offen := by decide +kernel
example : widerspruch ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ .schriftlich = some .nein := by decide +kernel
example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .schriftlich = some .ja := by decide +kernel
example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .email = some .nein := by decide +kernel
example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .muendlich = some .nein := by decide +kernel
example : widerspruch ⟨2023, 8, 31⟩ ⟨2023, 9, 1⟩ .schriftlich = none := by decide +kernel

/-- Fünf Tage für den Widerspruch: Bei Beginn am 8. Juni 2026 ist der 12. Juni rechtzeitig, mit E-Mail ist er es nicht. -/
theorem tir_widerspruch_fuenf_tage : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .schriftlich = some .ja ∧
    widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 12⟩ .email = some .nein := by decide +kernel

/-- Beschwerde an das Landesverwaltungsgericht: fünf Tage ab Zustellung, bei der Schule; ein Ende an einem freien Tag rückt nach
    § 33 Abs 2 AVG. `eingebracht` ist der Tag des Einlangens bei der Schule oder, bei Versand mit der
    Post an die Schule, der Tag der Aufgabe (§ 33 Abs 3 AVG, § 17 VwGVG).

@key 20000515/p117a/abs1/satz1 -/
def beschwerde (zustellung eingebracht : Datum) : Option Wertung :=
  geltend zustellung (Wertung.ofBool (Datum.le eingebracht (fristendeAvg33 (Datum.plusTage zustellung 5))))

example : beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel
example : beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ = some .ja := by decide +kernel
/- Zustellung am Dienstag, 9. Juni 2026: der fünfte Tag ist Sonntag, 14. Juni, das Ende Montag, 15. Juni. -/
example : beschwerde ⟨2026, 6, 9⟩ ⟨2026, 6, 15⟩ = some .ja := by decide +kernel
example : beschwerde ⟨2026, 6, 9⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel

/-- Die Beschwerdefrist ist nach fünf Tagen um (ein freier letzter Tag verschiebt sie): Bei Zustellung am 8. Juni 2026 ist der
    13. Juni noch rechtzeitig, der achte Tag danach (16. Juni) nicht mehr. -/
theorem beschwerde_kurz : beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ = some .nein ∧ beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ = some .ja := by
  decide +kernel

/-- Wer entscheidet worüber. -/
inductive Sache where
  /-- Ansuchen einer Partei in einer Angelegenheit des § 113. -/
  | ansuchen
  /-- Widerspruch gegen eine Entscheidung nach § 113 lit c oder i (Prüfung nicht bestanden, kein Aufsteigen). -/
  | widerspruchNoten
  /-- Sonstiger Widerspruch. -/
  | widerspruch
  /-- Beschwerde beim Landesverwaltungsgericht in Fällen der lit c oder i. -/
  | beschwerdeNoten
  /-- Sonstige Beschwerde. -/
  | beschwerde
  deriving DecidableEq, Repr

/-- Höchste Entscheidungsfrist. -/
inductive Dauer where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Spätestens binnen dieser Frist nach dem Einlangen ist zu entscheiden (§ 117 Abs 1 bis 4).

@key 20000515/p117/abs1
@key 20000515/p117/abs2/satz1
@key 20000515/p117/abs3/satz1
@key 20000515/p117/abs4/satz1 -/
def entscheidungsfrist : Sache → Dauer
  | .ansuchen => .wochen 4
  | .widerspruchNoten => .wochen 3
  | .widerspruch => .monate 3
  | .beschwerdeNoten => .wochen 3
  | .beschwerde => .monate 3

example : entscheidungsfrist .ansuchen = .wochen 4 := by decide
example : entscheidungsfrist .widerspruchNoten = .wochen 3 := by decide
example : entscheidungsfrist .widerspruch = .monate 3 := by decide
example : entscheidungsfrist .beschwerdeNoten = .wochen 3 := by decide
example : entscheidungsfrist .beschwerde = .monate 3 := by decide

/-- Was die Unterlagen zur Note „Nicht genügend“ zeigen. -/
inductive Unterlagen where
  | unrichtig
  | richtig
  | reichenNicht
  deriving DecidableEq, Repr

/-- Was das Landesverwaltungsgericht tut (§ 117a Abs 2). -/
inductive Erkenntnis where
  /-- Stattgeben und die Note neu festsetzen. -/
  | noteNeu
  /-- Abweisen. -/
  | abweisen
  /-- Zulassung zu einer kommissionellen Prüfung anordnen. -/
  | pruefung
  deriving DecidableEq, Repr

/-- @key 20000515/p117a/abs2 -/
def erkenntnis : Unterlagen → Erkenntnis
  | .unrichtig => .noteNeu
  | .richtig => .abweisen
  | .reichenNicht => .pruefung

example : erkenntnis .unrichtig = .noteNeu := by decide
example : erkenntnis .richtig = .abweisen := by decide
example : erkenntnis .reichenNicht = .pruefung := by decide

end AustrianLawLean.TirLWSchG.Schulverhaeltnis
