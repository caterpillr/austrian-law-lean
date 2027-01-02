import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Salzburger Landwirtschaftliches Schulgesetz 2018: Noten, Aufsteigen, Fernbleiben, Ausschluss und Rechtsmittel

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Landwirtschaftliches Schulgesetz 2018, Gesetzesnummer `20001169`, abgerufen am
30. Dezember 2026, Stand 31. Dezember 2026. Fassung: § 54 (`LSB40022343`), § 57 (`LSB40021180`), § 58 (`LSB40022345`),
§ 59 (`LSB40021182`), § 60 (`LSB40021183`), § 61 (`LSB40021184`), § 72 (`LSB40021195`), § 76 (`LSB40021199`), § 94 (`LSB40021217`), § 97
(`LSB40021220`), § 99 (`LSB40021222`), § 100 (`LSB40021223`).

Zitate:
* **§ 58 Abs 1**: „in keinem Pflichtgegenstand die Note “Nicht genügend” enthält.“
* **§ 58 Abs 2 lit b**: „der betreffende Pflichtgegenstand in einer höheren Schulstufe lehrplanmäßig vorgesehen ist.“
* **§ 58 Abs 4**: „Diese Rechtsfolgen treten im Fall des § 45 Abs 2 und 3 nicht ein.“
* **§ 57 Abs 4**: „Eine Wiederholungsprüfung ist nicht zulässig, wenn die Note auf dem Ergebnis einer Nachtragsprüfung (§ 54
  Abs 3) beruht.“
* **§ 54 Abs 4**: „mehr als 20 vH des auf den praktischen Unterricht entfallenden Unterrichtes eines Pflichtgegenstandes“
* **§ 60 Abs 2**: „In einer Berufs- oder Fachschule darf insgesamt höchstens einmal eine Schulstufe wiederholt werden.“
* **§ 72 Abs 6**: „nach Absolvierung der allgemeinen Schulpflicht länger als eine Woche dem Unterricht fernbleiben“
* **§ 76 Abs 1**: „Bei Schülerinnen und Schülern, die der allgemeinen Schulpflicht unterliegen, ist ein Ausschluss außerdem nur
  zulässig, wenn die Erfüllung der Schulpflicht gesichert ist.“
* **§ 97 Abs 1**: „innerhalb von fünf Werktagen bei der Schule einzubringen.“
* **§ 100 Abs 1**: „innerhalb von zwei Wochen bei der Schule einzubringen.“
* **§ 99 Abs 2**: „spätestens aber vier Wochen nach deren Einlangen zu entscheiden.“

## Geltungsbeginn

Alle Funktionen mit einem Tag geben vor dem 1. September 2023 `none` (`ab`). Das deckt die jüngste hier verwendete Fassung (seit
1. April 2019) und die Schuljahre 2019/20 bis 2022/23, für die nach § 133b eine Verordnung Fristen und das Aufsteigen ändern
durfte. Frühere Fassungen der §§ 54 und 58 (bis 31. März 2019) sind nicht gelesen. Nach § 134 Abs 4 laufen die beim Inkrafttreten
anhängigen Verfahren nach altem Recht; das liegt vor `ab`. Auch die Fristenunterbrechung im Frühjahr 2020 (COVID-19-VwBG) liegt
vor `ab`; die Fristfunktionen geben dort `none`.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (Titel des Gesetzes; Verwaltungsgerichtshof, Landesverwaltungsgerichte, Verfassungsgerichtshof): kein
Rechtssatz gefunden. Das Modell folgt deshalb dem Wortlaut.

## Befunde

* **Auch an Berufsschulen muss der Gegenstand höher vorgesehen sein** (`berufsschule_braucht_hoehere_stufe`): § 58 Abs 2 lit b
  nimmt die Berufsschulen nicht aus (in Tirol schon), und eine Klassenkonferenz wird nicht verlangt.
* **Ausschluss ist hier zwingend, bei Schulpflichtigen nur mit gesicherter Schulpflicht** (`schulpflichtige_ohne_sicherung`).
* **Abmeldung durch Fernbleiben nur nach der allgemeinen Schulpflicht** (`schulpflichtige_keine_abmeldung`).

## Wortlautfragen ohne eigenen Rechtssatz

* **Nachfrist der Erziehungsberechtigten:** § 94 Abs 4 lässt ihre Befugnis erst mit dem Fristablauf entstehen. Ob sie schon davor
  handeln können, ist offen.
* **Fünf Werktage:** Ob der Samstag mitzählt, sagt der Text nicht. Das Modell rechnet beide Zählungen; dazwischen `offen`.
* **Die zwei Wochen** der Beschwerde rechnet das Modell nach § 33 Abs 2 AVG (Verfahren vor dem Landesverwaltungsgericht).
* **Die Woche nach der Aufforderung** läuft ab ihrer Zustellung (§ 61 Abs 2 lit c); endet sie an einem freien Tag, ist bis zum
  nächsten Werktag `offen`.

## Nicht modelliert

* Vorläufiger Besuch der nächsten Stufe (§ 99 Abs 3 und 4), Übergang der Zuständigkeit (§ 99 Abs 2) und Wiederaufnahme nach
  einer Abmeldung (§ 72 Abs 6 Satz 2).
* @nicht-modelliert 20001169/p94/abs1: allgemeine Vertretung durch Erziehungs- und Lehrberechtigte
* @nicht-modelliert 20001169/p94/abs3: Volljährigkeit; als Eingabe `volljaehrig` beim Antrag, sonst ändert sie kein abgebildetes Ergebnis
* @nicht-modelliert 20001169/p54/abs1: Maßstab der Leistungsbeurteilung, Wertung der Lehrperson
* @nicht-modelliert 20001169/p54/abs2: Anlass und Verständigung der Feststellungsprüfung
* @nicht-modelliert 20001169/p54/abs5: Aufzeichnungen und weitere Regeln zu den Prüfungen
* @nicht-modelliert 20001169/p54/abs6: Termin und Beratung der Klassenkonferenz
* @nicht-modelliert 20001169/p54/abs7: Termin der Klassenkonferenz an Berufsschulen
* @nicht-modelliert 20001169/p57/abs2: Termine der Wiederholungsprüfung
* @nicht-modelliert 20001169/p57/abs3: Termine der Wiederholungsprüfung an Berufsschulen
* @nicht-modelliert 20001169/p57/abs5: Ablegung nach einem Schulwechsel und Vermerk im Zeugnis
* @nicht-modelliert 20001169/p57/abs7: Stoff der Wiederholungsprüfung und Verordnung dazu
* @nicht-modelliert 20001169/p57/abs8: Prüfer, Beisitzer und Aufzeichnungen
* @nicht-modelliert 20001169/p58/abs3: gleichgehaltene Prüfung über einen gleichwertigen Unterricht
* @nicht-modelliert 20001169/p60/abs1: längster zulässiger Besuch der Berufsschule (Ende des Unterrichtsjahres, in dem die Lehre endet)
* @nicht-modelliert 20001169/p61/abs1: Ende des Schulbesuches durch erfolgreichen Abschluss
* @nicht-modelliert 20001169/p61/abs3: Vermerk über die Beendigung im Zeugnis
* @nicht-modelliert 20001169/p61/abs4: weitere Beendigungsgründe an Privatschulen
* @nicht-modelliert 20001169/p61/abs5: Aufnahmesperre an Fachschulen gleicher Fachrichtung nach Ende wegen der Höchstdauer
* @nicht-modelliert 20001169/p61/abs6: Verständigung bei noch Schulpflichtigen
* @nicht-modelliert 20001169/p72/abs1: Fälle des zulässigen Fernbleibens; die Rechtfertigung ist Eingabe von `abgemeldet`
* @nicht-modelliert 20001169/p72/abs2: Gründe der gerechtfertigten Verhinderung, Wertung im Einzelfall
* @nicht-modelliert 20001169/p72/abs3: Benachrichtigung der Schule und ärztliches Zeugnis
* @nicht-modelliert 20001169/p72/abs4: häusliche und landwirtschaftliche Arbeiten rechtfertigen nicht; die Rechtfertigung ist Eingabe
* @nicht-modelliert 20001169/p72/abs5: Erlaubnis zum Fernbleiben aus wichtigen Gründen, Ermessen
* @nicht-modelliert 20001169/p76/abs2: Verfahren vor dem Antrag auf Ausschluss
* @nicht-modelliert 20001169/p76/abs4: Entscheidung der Schulbehörde im Ausschlussverfahren
* @nicht-modelliert 20001169/p76/abs5: Reichweite des Ausschlusses
* @nicht-modelliert 20001169/p76/abs6: Aufnahmesperre nach einem Ausschluss
* @nicht-modelliert 20001169/p76/abs7: Einschränkung oder Aufhebung eines Ausschlusses, Ermessen
* @nicht-modelliert 20001169/p76/abs8: Ausschluss bei allgemeiner Schulpflicht, Verfahren
* @nicht-modelliert 20001169/p76/abs9: Folgen für das Schülerheim
* @nicht-modelliert 20001169/p97/abs3: Wirkung des Widerspruchs und Erledigung mit Bescheid
* @nicht-modelliert 20001169/p97/abs4: Inhalt der Bescheide
* @nicht-modelliert 20001169/p99/abs5: Hemmung in den Ferien; die Fristen zur Entscheidung stehen nur als Dauer da
* @nicht-modelliert 20001169/p100/abs3: Durchführung der kommissionellen Prüfung
* @nicht-modelliert 20001169/p100/abs4: Bescheid über das Prüfungsergebnis
* @nicht-modelliert 20001169/p94/abs2/satz1: Einleitung der Liste; die Einschränkung durch die Erziehungsberechtigten ist Eingabe `eingeschraenkt`
* @nicht-modelliert 20001169/p94/abs2/lita: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litb: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litc: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litd: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/lite: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litg: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/lith: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/liti: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litj: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litk: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litl: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litm: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litn: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/lito: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p94/abs2/litp: andere Angelegenheit, in der Minderjährige selbst handeln dürfen; hier nur der Antrag nach lit f gerechnet
* @nicht-modelliert 20001169/p54/abs4/satz2: Nachholen als Ferialpraxis und späterer Prüfungstermin
* @nicht-modelliert 20001169/p54/abs4/satz3: keine Beurteilung bei schuldhaftem Versäumnis
* @nicht-modelliert 20001169/p57/abs4/satz1: Die Berechtigung zum Aufsteigen bleibt trotz Wiederholungsprüfung erhalten; die Prüfung ist keine Eingabe von `aufsteigen`
* @nicht-modelliert 20001169/p59/abs2/satz3: Ausstellung des Jahreszeugnisses über die wiederholte Schulstufe
* @nicht-modelliert 20001169/p61/abs2/satz1: Einleitung; die Fälle stehen in lit a bis e
* @nicht-modelliert 20001169/p72/abs6/satz2: Wiederaufnahme nach einer Abmeldung, Bewilligung der Schulbehörde
* @nicht-modelliert 20001169/p72/abs6/satz3: Information der Erziehungs- und Lehrberechtigten
* @nicht-modelliert 20001169/p76/abs3/satz3: Information über den Lehrstoff während der Suspendierung
* @nicht-modelliert 20001169/p76/abs3/satz4: Feststellungsprüfung nach einer Suspendierung
* @nicht-modelliert 20001169/p97/abs1/satz1: zuständiges Organ für den Widerspruch
* @nicht-modelliert 20001169/p97/abs1/satz3: Weiterleitung des Widerspruchs
* @nicht-modelliert 20001169/p99/abs2/satz2: Übergang der Zuständigkeit auf die Schulbehörde bei Säumnis, Verfahren
* @nicht-modelliert 20001169/p99/abs2/satz3: Übergang der Zuständigkeit auf die Schulbehörde bei Säumnis, Verfahren
* @nicht-modelliert 20001169/p99/abs2/satz4: Übergang der Zuständigkeit auf die Schulbehörde bei Säumnis, Verfahren
* @nicht-modelliert 20001169/p99/abs3/satz2: Besuch des Unterrichts bis zur Entscheidung über den Widerspruch
* @nicht-modelliert 20001169/p99/abs4/satz2: Besuch des Unterrichts bis zur Entscheidung des Landesverwaltungsgerichtes
* @nicht-modelliert 20001169/p100/abs1/satz2: Vorlage der Beschwerde, keine Beschwerdevorentscheidung
* §§ 35 bis 40 (Aufnahme, Eignungsprüfungen), §§ 51 bis 53, 55 und 56 (Unterricht, Verhalten, Zeugnisse), §§ 96 und 98.
* Landwirtschaftliche Eignungs- und Einstufungsprüfungsverordnung (`20001380`): betrifft die Aufnahme, nicht modelliert.
* Landwirtschaftliche Schulveranstaltungsverordnung 2025 (`20001554`): Ihr § 7 Abs 5 regelt den Ausschluss von einer
  Veranstaltung, nicht von der Schule.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 57 bis 61, 72, 76, 94, 97, 99 und 100 Salzburger Landwirtschaftliches Schulgesetz 2018 (Aufsteigen, Wiederholen, Abmeldung, Ausschluss, Rechtsmittel) | `berufsschule_braucht_hoehere_stufe`, `schulpflichtige_ohne_sicherung`

namespace AustrianLawLean.SbgLWSchG.Schulverhaeltnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung Ende argKalender Regel)

/-- Ab diesem Tag rechnet das Modell (siehe „Geltungsbeginn“). -/
def ab : Datum := ⟨2023, 9, 1⟩

/-- `a` ab `ab`, davor `none`. -/
def geltend {α : Type} (tag : Datum) (a : α) : Option α := AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag ab tag a

/-! ## Aufsteigen (§ 58) -/

/-- Das Jahreszeugnis und was § 58 sonst verlangt. -/
structure Zeugnis where
  /-- § 58 Abs 1: Beurteilung in allen Pflichtgegenständen. -/
  alleBeurteilt : Bool
  /-- Zahl der Pflichtgegenstände mit „Nicht genügend“. -/
  nichtGenuegend : Nat
  /-- § 58 Abs 2 lit a: „Nicht genügend“ im selben Pflichtgegenstand schon im Jahreszeugnis davor. -/
  vorjahrGleicherGegenstand : Bool
  /-- § 58 Abs 2 lit b: Der Gegenstand ist in einer höheren Schulstufe vorgesehen. -/
  hoeherVorgesehen : Bool
  /-- Fachschule (sonst Berufsschule), für § 58 Abs 4. -/
  fachschule : Bool
  /-- § 58 Abs 4: Das vorgeschriebene Pflichtpraktikum wurde nicht absolviert. -/
  praktikumFehlt : Bool
  /-- § 45 Abs 2 oder 3: Nachholen bestimmt, Betriebspraktikum genehmigt oder befreit. -/
  praktikumAusnahme : Bool
  /-- § 59 Abs 2 Satz 4: Dies ist das Jahreszeugnis einer freiwillig wiederholten Schulstufe. -/
  freiwilligWiederholt : Bool

/-- Ergebnis der Berechtigung zum Aufsteigen. -/
inductive Aufstieg where
  | berechtigt
  | nichtBerechtigt
  /-- Ein Gegenstand ist nicht beurteilt, und der Text entscheidet diesen Fall für § 58 Abs 2 nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 58 Abs 1 und 2 ohne das Praktikum. -/
def nachNoten (z : Zeugnis) : Aufstieg :=
  if 2 ≤ z.nichtGenuegend then .nichtBerechtigt
  else if z.nichtGenuegend = 0 then (if z.alleBeurteilt then .berechtigt else .nichtBerechtigt)
  else if z.vorjahrGleicherGegenstand || !z.hoeherVorgesehen then .nichtBerechtigt
  else if z.alleBeurteilt then .berechtigt else .offen

/-- Berechtigung zum Aufsteigen (§ 58); das fehlende Pflichtpraktikum der Fachschule geht vor (Abs 4).

Wer freiwillig wiederholt, durfte schon aufsteigen; das günstigere Zeugnis davor bleibt maßgeblich, die Berechtigung also
bestehen (§ 59 Abs 2 Satz 4).

@key 20001169/p59/abs2/satz4
@key 20001169/p58/abs1
@key 20001169/p58/abs2
@key 20001169/p58/abs4 -/
def aufsteigen (z : Zeugnis) : Aufstieg :=
  if z.freiwilligWiederholt then .berechtigt
  else if z.fachschule && z.praktikumFehlt && !z.praktikumAusnahme then .nichtBerechtigt else nachNoten z

/-- `aufsteigen` am Tag des Zeugnisses. -/
def aufsteigenAm (tag : Datum) (z : Zeugnis) : Option Aufstieg := geltend tag (aufsteigen z)

/-- Muster: Fachschule, alles beurteilt, ein „Nicht genügend“, in höherer Stufe vorgesehen. -/
def muster : Zeugnis := ⟨true, 1, false, true, true, false, false, false⟩

example : aufsteigen muster = .berechtigt := by decide
example : aufsteigen { muster with nichtGenuegend := 0 } = .berechtigt := by decide
example : aufsteigen { muster with nichtGenuegend := 2 } = .nichtBerechtigt := by decide
example : aufsteigen { muster with vorjahrGleicherGegenstand := true } = .nichtBerechtigt := by decide
example : aufsteigen { muster with hoeherVorgesehen := false } = .nichtBerechtigt := by decide
example : aufsteigen { muster with alleBeurteilt := false } = .offen := by decide
example : aufsteigen { muster with alleBeurteilt := false, nichtGenuegend := 0 } = .nichtBerechtigt := by decide
example : aufsteigen { muster with praktikumFehlt := true } = .nichtBerechtigt := by decide
example : aufsteigen { muster with praktikumFehlt := true, praktikumAusnahme := true } = .berechtigt := by decide
example : aufsteigen { muster with praktikumFehlt := true, fachschule := false } = .berechtigt := by decide
example : aufsteigenAm ⟨2023, 8, 31⟩ muster = none := by decide
example : aufsteigenAm ⟨2023, 9, 1⟩ muster = some .berechtigt := by decide

/-- Auch an der Berufsschule berechtigt ein „Nicht genügend“ nicht zum Aufsteigen, wenn der Gegenstand höher nicht vorgesehen ist. -/
theorem berufsschule_braucht_hoehere_stufe (z : Zeugnis) (hf : z.fachschule = false) (hn : z.nichtGenuegend = 1)
    (hh : z.hoeherVorgesehen = false) (hw : z.freiwilligWiederholt = false) : aufsteigen z = .nichtBerechtigt := by
  simp [aufsteigen, nachNoten, hf, hn, hh, hw]

example : aufsteigen { muster with fachschule := false, hoeherVorgesehen := false } = .nichtBerechtigt :=
  berufsschule_braucht_hoehere_stufe _ rfl rfl rfl rfl

/-! ## Wiederholungsprüfung (§ 57), Nachtragsprüfung und Praxisprüfung (§ 54) -/

/-- Darf in den Pflichtgegenständen eine Wiederholungsprüfung abgelegt werden? `ausNachtrag` zählt jene „Nicht genügend“, die auf
    einer Nachtragsprüfung beruhen; in diesen ist sie nicht zulässig. `none`: mehr solche als „Nicht genügend“.

@key 20001169/p57/abs1
@key 20001169/p57/abs4/satz2 -/
def wiederholungspruefung (nichtGenuegend ausNachtrag : Nat) : Option Bool :=
  if nichtGenuegend < ausNachtrag then none
  else some (decide (nichtGenuegend ≤ 2) && decide (ausNachtrag < nichtGenuegend))

/-- Auch in einem oder zwei Freigegenständen (§ 57 Abs 6).

@key 20001169/p57/abs6 -/
def wiederholungspruefungFrei (nichtGenuegendFrei : Nat) : Bool :=
  decide (1 ≤ nichtGenuegendFrei) && decide (nichtGenuegendFrei ≤ 2)

example : wiederholungspruefung 0 0 = some false := by decide
example : wiederholungspruefung 1 0 = some true := by decide
example : wiederholungspruefung 2 0 = some true := by decide
example : wiederholungspruefung 2 1 = some true := by decide
example : wiederholungspruefung 1 1 = some false := by decide
example : wiederholungspruefung 3 0 = some false := by decide
example : wiederholungspruefung 1 2 = none := by decide
example : wiederholungspruefungFrei 2 = true := by decide
example : wiederholungspruefungFrei 3 = false := by decide

/-- Ist die Dauer der Stundung zulässig (Satz 1)? Mindestens acht und höchstens zwölf Wochen, in Tagen. `bisLehrgang` ist bei
    lehrgangsmäßigen Berufsschulen die Zahl der Tage bis zum Beginn des nächsten der Schulstufe entsprechenden
    Lehrganges, sonst `none`; länger darf dort nicht gestundet werden. Ob dieser Beginn neben oder statt der zwölf Wochen begrenzt,
    sagt der Text nicht deutlich (dazwischen `offen`), ebenso nicht, was gilt, wenn er vor Ablauf von acht Wochen liegt. Geprüft wird
    nur die Dauer, nicht „ohne eigenes Verschulden“ und nicht die Erfolgsaussicht.

@key 20001169/p54/abs3/satz1 -/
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

/-- Ist eine Handlung am `n`-ten Werktag nach `beginn` noch rechtzeitig? Zwei Zählungen: der Samstag zählt mit (frei sind Sonntag
    und Feiertag, `Regel.abgb903`) oder nicht (`Regel.avg33`). `ja` bis zum früheren, `nein` nach dem späteren Ende.
    Vor 2000 `offen` (die Tageszählung beginnt 2000). Annahme: Die Zählung ohne Samstag lässt auch den Karfreitag und den
    24. Dezember aus (`Regel.avg33`); um diese Tage bleibt mehr `offen`. -/
def werktagsfrist (n : Nat) (beginn handlung : Datum) : Wertung :=
  if beginn.jahr < 2000 then .offen else
  let k := argKalender .offen
  let mit_ := nterWerktag (Regel.abgb903.frei k true) 60 n beginn.toTag
  let ohne := nterWerktag (Regel.avg33.frei k true) 60 n beginn.toTag
  (Ende.aus mit_ ohne).rechtzeitig handlung.toTag

/- Beginn Montag, 8. Juni 2026: fünfter Werktag mit Samstag ist Samstag, 13. Juni, ohne Samstag Montag, 15. Juni. -/
example : werktagsfrist 5 ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ = .ja := by decide +kernel
example : werktagsfrist 5 ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ = .offen := by decide +kernel
example : werktagsfrist 5 ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ = .nein := by decide +kernel

/-- Wer den Antrag auf Wiederholung der Nachtragsprüfung wann stellt. -/
structure Antrag where
  /-- Tag der nicht bestandenen Nachtragsprüfung. -/
  pruefung : Datum
  /-- Tag des Antrags. -/
  eingang : Datum
  /-- Die Schülerin oder der Schüler ist volljährig (§ 94 Abs 3). -/
  volljaehrig : Bool
  /-- Den Antrag stellen die Erziehungsberechtigten. -/
  vonEltern : Bool
  /-- § 94 Abs 2: Die Erziehungsberechtigten haben die Handlungsfähigkeit durch Erklärung gegenüber der Schule eingeschränkt
  (bedeutsam nur bei Minderjährigen). -/
  eingeschraenkt : Bool

/-- Antrag der Erziehungsberechtigten einer minderjährigen Person. Ohne Einschränkung entsteht ihre Befugnis erst mit dem
    Fristablauf und erlischt nach drei Werktagen (§ 94 Abs 4); solange die Frist noch läuft oder laufen kann, ist `offen`. Mit
    Einschränkung vertreten sie von Anfang an (Abs 1); ob die Nachfrist dann auch gilt, ist `offen`. Beide Zählungen der Werktage
    zusammen ergeben sechs Werktage nach der Prüfung. -/
def antragEltern (eingeschraenkt : Bool) (pruefung eingang : Datum) : Wertung :=
  let frist := werktagsfrist 3 pruefung eingang
  let nachfrist := werktagsfrist 6 pruefung eingang
  if eingeschraenkt then (if frist = .ja then .ja else if nachfrist = .nein then .nein else .offen)
  else (if frist = .nein then nachfrist else .offen)

/-- Ist der Antrag auf Wiederholung einer nicht bestandenen Nachtragsprüfung rechtzeitig? „spätestens am dritten Werktag“
    (§ 54 Abs 3 Satz 2). Bei Minderjährigen kommt die Nachfrist der Erziehungsberechtigten dazu; ist die Handlungsfähigkeit
    eingeschränkt, ist der eigene Antrag nicht sicher wirksam.

@key 20001169/p54/abs3/satz2
@key 20001169/p94/abs2/litf
@key 20001169/p94/abs4 -/
def antragNachtragRechtzeitig (a : Antrag) : Option Wertung :=
  geltend a.pruefung <|
    if a.vonEltern then
      if a.volljaehrig then .nein else antragEltern a.eingeschraenkt a.pruefung a.eingang
    else
      let w := werktagsfrist 3 a.pruefung a.eingang
      if !a.volljaehrig && a.eingeschraenkt then Wertung.und .offen w else w

/-- Muster: Prüfung am Mittwoch, 10. Juni 2026, eigener Antrag einer minderjährigen Person. Dritter Werktag Samstag, 13. Juni,
    ohne Samstag Montag, 15. Juni. -/
def musterAntrag : Antrag := ⟨⟨2026, 6, 10⟩, ⟨2026, 6, 13⟩, false, false, false⟩

example : antragNachtragRechtzeitig musterAntrag = some .ja := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with eingang := ⟨2026, 6, 15⟩ } = some .offen := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with eingang := ⟨2026, 6, 16⟩ } = some .nein := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with eingeschraenkt := true } = some .offen := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true } = some .offen := by decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, eingang := ⟨2026, 6, 16⟩ } = some .ja := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, eingang := ⟨2026, 6, 19⟩ } = some .nein := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, eingeschraenkt := true } = some .ja := by
  decide +kernel
example : antragNachtragRechtzeitig { musterAntrag with vonEltern := true, volljaehrig := true } = some .nein := by
  decide +kernel

/-- Prüfung wegen versäumten praktischen Unterrichts (§ 54 Abs 4): mehr als 20 vH ohne eigenes Verschulden versäumt und durch
    facheinschlägige Praxis nachgeholt. Anteil in Hundertsteln Prozent (`2000` = 20 vH).

@key 20001169/p54/abs4/satz1 -/
def praxispruefung (versaeumtHundertstel : Nat) (ohneVerschulden nachgeholt : Bool) : Bool :=
  decide (2000 < versaeumtHundertstel) && ohneVerschulden && nachgeholt

example : praxispruefung 2000 true true = false := by decide
example : praxispruefung 2001 true true = true := by decide
example : praxispruefung 3000 false true = false := by decide
example : praxispruefung 3000 true false = false := by decide

/-! ## Wiederholen und Höchstdauer (§§ 59, 60) -/

inductive Wiederholen where
  | darf
  | darfNicht
  /-- Wer zum Aufsteigen berechtigt ist, wiederholt nur auf bewilligtes Ansuchen (§ 59 Abs 2). -/
  | nurAufAnsuchen
  deriving DecidableEq, Repr

/-- Wiederholen (§ 59 Abs 1 und 3, § 60 Abs 2); `bisher` sind die schon wiederholten Schulstufen (die freiwillige zählt mit,
    Lesart nach § 60 Abs 2 Satz 2), `verlaengert` die bewilligte Verlängerung um ein Schuljahr.

@key 20001169/p59/abs1
@key 20001169/p59/abs3
@key 20001169/p60/abs2 -/
def wiederholen (aufstiegsberechtigt : Bool) (bisher : Nat) (verlaengert : Bool) : Wiederholen :=
  if aufstiegsberechtigt then .nurAufAnsuchen
  else if bisher = 0 then .darf
  else if bisher = 1 && verlaengert then .darf
  else .darfNicht

example : wiederholen false 0 false = .darf := by decide
example : wiederholen false 1 false = .darfNicht := by decide
example : wiederholen false 1 true = .darf := by decide
example : wiederholen false 2 true = .darfNicht := by decide
example : wiederholen true 0 false = .nurAufAnsuchen := by decide

/-- Die Höchstdauer kann nur verlängert werden, wenn der längere Schulbesuch durch Krankheit, eine Wiederholung nach § 59 Abs 2
    oder gleichwertige Gründe bedingt ist; ob dann verlängert wird, ist hier nicht entschieden (`offen`).

@key 20001169/p60/abs2 -/
def verlaengerungMoeglich (krankheit freiwilligWiederholt gleichwertig : Bool) : Wertung :=
  if krankheit || freiwilligWiederholt || gleichwertig then .offen else .nein

example : verlaengerungMoeglich false false false = .nein := by decide
example : verlaengerungMoeglich true false false = .offen := by decide
example : verlaengerungMoeglich false true false = .offen := by decide
example : verlaengerungMoeglich false false true = .offen := by decide

/-- Die Schulleitung muss die freiwillige Wiederholung bewilligen, wenn ein Rückstand aus den genannten Gründen aufgeholt werden
    soll und die Einordnung zu erwarten ist (§ 59 Abs 2); nur einmal im Bildungsgang und nur, wenn eine Wiederholung nach Abs 3
    nicht ausgeschlossen ist (`wiederholen`). Gefragt ist das Ansuchen einer zum Aufsteigen berechtigten Person.

@key 20001169/p59/abs2/satz1
@key 20001169/p59/abs2/satz2 -/
def freiwilligBewilligen (rueckstandGrund einordnung : Wertung) (schonFreiwillig : Bool) (bisher : Nat)
    (verlaengert : Bool) : Wertung :=
  if schonFreiwillig || wiederholen false bisher verlaengert != .darf then .nein else Wertung.und rueckstandGrund einordnung

example : freiwilligBewilligen .ja .ja false 0 false = .ja := by decide
example : freiwilligBewilligen .ja .offen false 0 false = .offen := by decide
example : freiwilligBewilligen .ja .ja true 0 false = .nein := by decide
example : freiwilligBewilligen .ja .ja false 1 false = .nein := by decide
example : freiwilligBewilligen .ja .ja false 1 true = .ja := by decide
example : freiwilligBewilligen .ja .ja false 2 true = .nein := by decide

/-! ## Abmeldung durch Fernbleiben (§ 72 Abs 6, § 61 Abs 2 lit c) -/

structure Fernbleiben where
  fachschule : Bool
  /-- Die allgemeine Schulpflicht ist absolviert. -/
  schulpflichtErfuellt : Bool
  /-- Tage des Fernbleibens in Folge. -/
  tage : Nat
  /-- Gerechtfertigt im Sinn des Abs 2. -/
  gerechtfertigt : Bool
  /-- Zustellung der schriftlichen Aufforderung. -/
  aufforderung : Datum
  /-- Eingang der Mitteilung; `none`: keine. -/
  mitteilung : Option Datum

/-- Gilt die Schülerin oder der Schüler am Tag `heute` als abgemeldet?

@key 20001169/p72/abs6/satz1
@key 20001169/p61/abs2/litc
@nicht-modelliert 20001169/p61/abs2/lita: weiterer Beendigungsgrund, hier nicht gerechnet
@nicht-modelliert 20001169/p61/abs2/litb: weiterer Beendigungsgrund, hier nicht gerechnet
@nicht-modelliert 20001169/p61/abs2/litd: weiterer Beendigungsgrund, hier nicht gerechnet
@nicht-modelliert 20001169/p61/abs2/lite: weiterer Beendigungsgrund, hier nicht gerechnet -/
def abgemeldet (f : Fernbleiben) (heute : Datum) : Option Wertung :=
  geltend f.aufforderung <|
    if !f.fachschule || !f.schulpflichtErfuellt || f.gerechtfertigt || decide (f.tage ≤ 7) then .nein
    else
      let ende := Datum.plusTage f.aufforderung 7
      let spaet := fristendeAvg33 ende
      match f.mitteilung with
      | some m => if Datum.le m ende then .nein else if Datum.lt spaet m then .ja else .offen
      | none => if Datum.le heute ende then .nein else if Datum.lt spaet heute then .ja else .offen

/-- Muster: acht Tage, Aufforderung am Montag, 1. Juni 2026 zugestellt, keine Mitteilung. -/
def musterFern : Fernbleiben := ⟨true, true, 8, false, ⟨2026, 6, 1⟩, none⟩

example : abgemeldet musterFern ⟨2026, 6, 8⟩ = some .nein := by decide +kernel
example : abgemeldet musterFern ⟨2026, 6, 9⟩ = some .ja := by decide +kernel
example : abgemeldet { musterFern with tage := 7 } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel
example : abgemeldet { musterFern with gerechtfertigt := true } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel
example : abgemeldet { musterFern with mitteilung := some ⟨2026, 6, 8⟩ } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel
example : abgemeldet { musterFern with mitteilung := some ⟨2026, 6, 9⟩ } ⟨2026, 6, 30⟩ = some .ja := by decide +kernel
example : abgemeldet { musterFern with aufforderung := ⟨2026, 6, 6⟩ } ⟨2026, 6, 15⟩ = some .offen := by decide +kernel

/-- Wer noch der allgemeinen Schulpflicht unterliegt, gilt durch Fernbleiben nie als abgemeldet. -/
theorem schulpflichtige_keine_abmeldung (f : Fernbleiben) (heute : Datum) (h : f.schulpflichtErfuellt = false)
    (w : Wertung) (hw : abgemeldet f heute = some w) : w = .nein := by
  unfold abgemeldet geltend AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag at hw
  split at hw <;> simp_all

example : abgemeldet { musterFern with schulpflichtErfuellt := false } ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

/-! ## Ausschluss und Suspendierung (§ 76) -/

/-- Liegt ein Fall vor, in dem auszuschließen ist (§ 76 Abs 1; es entscheidet die Schulbehörde, Abs 4)? Schwere Pflichtverletzung bei erfolglosen Erziehungsmitteln oder dauernde
    Gefährdung; bei Schulpflichtigen nur, wenn die Erfüllung der Schulpflicht gesichert ist.

@key 20001169/p76/abs1 -/
def ausschluss (schwereVerletzung mittelErfolglos dauerndeGefaehrdung : Wertung) (schulpflichtig : Bool)
    (schulpflichtGesichert : Wertung) : Wertung :=
  let grund := Wertung.oder (Wertung.und schwereVerletzung mittelErfolglos) dauerndeGefaehrdung
  if schulpflichtig then Wertung.und grund schulpflichtGesichert else grund

example : ausschluss .ja .ja .nein false .offen = .ja := by decide
example : ausschluss .ja .nein .nein false .offen = .nein := by decide
example : ausschluss .nein .nein .ja false .nein = .ja := by decide
example : ausschluss .ja .ja .nein true .offen = .offen := by decide
example : ausschluss .ja .ja .nein true .ja = .ja := by decide

/-- Trotz Grund kein Ausschluss, wenn die Erfüllung der Schulpflicht nicht gesichert ist. -/
theorem schulpflichtige_ohne_sicherung (a b c : Wertung) : ausschluss a b c true .nein = .nein := by
  cases a <;> cases b <;> cases c <;> decide

example : ausschluss .ja .ja .ja true .nein = .nein := schulpflichtige_ohne_sicherung _ _ _

/-- Suspendierung bei Gefahr im Verzug, höchstens vier Wochen (§ 76 Abs 3), in Tagen. Die Pflicht, sie früher aufzuheben,
    sobald die Gefahr wegfällt, ist nicht modelliert.

@key 20001169/p76/abs3/satz1
@key 20001169/p76/abs3/satz2 -/
def suspendierung (gefahrImVerzug : Wertung) (tage : Nat) : Wertung :=
  if 28 < tage then .nein else gefahrImVerzug

example : suspendierung .ja 28 = .ja := by decide
example : suspendierung .ja 29 = .nein := by decide
example : suspendierung .offen 28 = .offen := by decide

/-! ## Rechtsmittel (§§ 97, 100) und Entscheidungsfristen (§ 99) -/

/-- Wie der Widerspruch eingebracht wird. -/
inductive Form where
  | papier
  | telefax
  /-- E-Mail oder andere Wege: nicht genannt. -/
  | email
  | muendlich
  deriving DecidableEq, Repr

/-- Ist der Widerspruch rechtzeitig und formgerecht? Schriftlich in Papierform oder per Telefax innerhalb von fünf Werktagen.

@key 20001169/p97/abs1/satz2
@key 20001169/p97/abs2 -/
def widerspruch (beginn eingebracht : Datum) (f : Form) : Option Wertung :=
  geltend beginn <|
    match f with
    | .papier | .telefax => werktagsfrist 5 beginn eingebracht
    | _ => .nein

example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ .papier = some .ja := by decide +kernel
example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ .telefax = some .offen := by decide +kernel
example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ .papier = some .nein := by decide +kernel
example : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 10⟩ .email = some .nein := by decide +kernel
example : widerspruch ⟨2023, 8, 31⟩ ⟨2023, 9, 1⟩ .papier = none := by decide +kernel

/-- Beschwerde an das Landesverwaltungsgericht: zwei Wochen ab Zustellung, bei der Schule (§ 100 Abs 1). `eingebracht` ist der Tag des Einlangens bei der Schule oder, bei Versand mit der
    Post an die Schule, der Tag der Aufgabe (§ 33 Abs 3 AVG, § 17 VwGVG).

@key 20001169/p100/abs1/satz1 -/
def beschwerde (zustellung eingebracht : Datum) : Option Wertung :=
  geltend zustellung (Wertung.ofBool (Datum.le eingebracht (fristendeAvg33 (Datum.plusTage zustellung 14))))

example : beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 22⟩ = some .ja := by decide +kernel
example : beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 23⟩ = some .nein := by decide +kernel
/- Schaltjahr: Zustellung am 15. Februar 2024, der 14. Tag ist der 29. Februar. -/
example : beschwerde ⟨2024, 2, 15⟩ ⟨2024, 2, 29⟩ = some .ja := by decide +kernel
example : beschwerde ⟨2024, 2, 15⟩ ⟨2024, 3, 1⟩ = some .nein := by decide +kernel
/- Zustellung am Samstag, 13. Juni 2026: der 14. Tag ist Samstag, 27. Juni, das Ende Montag, 29. Juni. -/
example : beschwerde ⟨2026, 6, 13⟩ ⟨2026, 6, 29⟩ = some .ja := by decide +kernel
example : beschwerde ⟨2026, 6, 13⟩ ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

/-- Zwei Wochen für die Beschwerde: Bei Zustellung am 8. Juni 2026 ist der 22. Juni noch rechtzeitig, der 23. nicht. -/
theorem sbg_beschwerde_zwei_wochen :
    beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 22⟩ = some .ja ∧ beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 23⟩ = some .nein := by decide +kernel

/-- Fünf Werktage für den Widerspruch: Bei Beginn am 8. Juni 2026 ist der 13. Juni rechtzeitig, der 16. nicht. -/
theorem sbg_widerspruch_fuenf_werktage : widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 13⟩ .papier = some .ja ∧
    widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 16⟩ .papier = some .nein := by decide +kernel

inductive Sache where
  /-- Ansuchen in einer Angelegenheit des § 95 Abs 2. -/
  | ansuchen
  /-- Widerspruch gegen eine Entscheidung nach lit d oder j (Prüfung nicht bestanden, kein Aufsteigen). -/
  | widerspruchNoten
  | widerspruch
  | beschwerdeNoten
  | beschwerde
  deriving DecidableEq, Repr

inductive Dauer where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Spätestens binnen dieser Frist nach dem Einlangen ist zu entscheiden (§ 99 Abs 1 bis 4).

@key 20001169/p99/abs1
@key 20001169/p99/abs2/satz1
@key 20001169/p99/abs3/satz1
@key 20001169/p99/abs4/satz1 -/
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

inductive Unterlagen where
  | unrichtig
  | richtig
  | reichenNicht
  deriving DecidableEq, Repr

inductive Erkenntnis where
  | noteNeu
  | abweisen
  | pruefung
  deriving DecidableEq, Repr

/-- Was das Landesverwaltungsgericht bei „Nicht genügend“ tut (§ 100 Abs 2).

@key 20001169/p100/abs2 -/
def erkenntnis : Unterlagen → Erkenntnis
  | .unrichtig => .noteNeu
  | .richtig => .abweisen
  | .reichenNicht => .pruefung

example : erkenntnis .unrichtig = .noteNeu := by decide
example : erkenntnis .richtig = .abweisen := by decide
example : erkenntnis .reichenNicht = .pruefung := by decide

end AustrianLawLean.SbgLWSchG.Schulverhaeltnis
