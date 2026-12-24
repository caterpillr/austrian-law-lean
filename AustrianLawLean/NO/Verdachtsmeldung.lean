import AustrianLawLean.FMGwG.Meldung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NO.Wirkungskreis

/-!
# Notare: Geldwäsche-Verdachtsmeldung, Geheimhaltung, Durchführungsverbot und Anordnung (§ 36c NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 36c (`NOR40216574`)

Zitate:
* **§ 36c NO:**
  * § 36c Abs 1 Satz 1: „In den Fällen des § 36a Abs. 1 hat der Notar den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) unverzüglich über alle Geschäfte und Transaktionen einschließlich versuchter Transaktionen zu informieren, wenn er Kenntnis davon erhält oder den Verdacht oder berechtigten Grund zu der Annahme hat, dass mit dem Geschäft oder der Transaktion in Zusammenhang stehende Gelder unabhängig vom betreffenden Betrag aus kriminellen Tätigkeiten stammen oder mit Terrorismusfinanzierung in Verbindung stehen (Verdachtsmeldung); hinsichtlich der konkret meldepflichtigen Sachverhalte ist § 16 Abs. 1 Z 1, 2 und 4 FM-GwG sinngemäß anwendbar.“
  * § 36c Abs 1 Satz 2: „Die Verdachtsmeldung ist in einem geläufigen elektronischen Format unter Verwendung der durch den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) festgelegten, sicheren Kommunikationskanäle zu übermitteln.“
  * § 36c Abs 1 Satz 3: „Der Notar ist aber nicht zur Verdachtsmeldung hinsichtlich solcher Tatsachen verpflichtet, die er von einer oder über eine Partei im Rahmen der Rechtsberatung oder im Zusammenhang mit ihrer Vertretung vor einem Gericht oder einer diesem vorgeschalteten Behörde oder Staatsanwaltschaft erfahren hat, es sei denn, dass die Partei für den Notar erkennbar die Rechtsberatung offenkundig zum Zweck der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) in Anspruch nimmt.“
  * § 36c Abs 1a Satz 1: „Von einer Verdachtsmeldung oder einer Meldung an den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) nach § 36b darf der Notar nur die zur Bekämpfung der Geldwäscherei und Terrorismusfinanzierung zuständigen Behörden, die Notariatskammer und die Strafverfolgungsbehörden in Kenntnis setzen, alle Vorgänge, die der Wahrnehmung der Verpflichtungen und Aufgaben nach Abs. 1 und 2 bis 4 dienen, sind gegenüber der Partei und sonstigen Dritten geheim zu halten (Verbot der Informationsweitergabe); in diesem Umfang bezieht sich das Verbot der Informationsweitergabe auch auf den Zugang der Partei zu vom Notar verarbeiteten personenbezogenen Daten.“
  * § 36c Abs 1a Satz 2: „Die Weitergabe dieser Information innerhalb der Kanzlei sowie gegebenenfalls der Notar-Partnerschaft ist zulässig.“
  * § 36c Abs 1a Satz 3: „Das Verbot der Informationsweitergabe steht Bemühungen des Notars nicht entgegen, die Partei davon abzuhalten, eine rechtswidrige Handlung zu begehen.“
  * § 36c Abs 1a Satz 4: „Ist die Partei auch Auftraggeber eines anderen Notars aus einem Mitgliedstaat der Europäischen Union oder einem Drittland, in dem der Richtlinie (EU) 2015/849 gleichwertige Anforderungen sowie gleichwertige Verschwiegenheits- und Datenschutzpflichten gelten, oder ist ein solcher Notar sonst an der Transaktion der Partei beteiligt, so können Informationen, die sich auf diese Transaktion beziehen, zwischen den Notaren weitergegeben werden.“
  * § 36c Abs 1a Satz 5: „Die ausgetauschten Informationen dürfen jedoch ausschließlich zur Verhinderung der Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) verwendet werden.“
  * § 36c Abs 2 Satz 1: „Hat der Notar eine Verdachtsmeldung nach Abs. 1 zu erstatten, so darf er das Geschäft nicht vornehmen, bevor er den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) benachrichtigt hat.“
  * § 36c Abs 2 Satz 2: „Der Notar ist berechtigt, vom Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) zu verlangen, dass dieser entscheidet, ob gegen die unverzügliche Durchführung des Geschäfts Bedenken bestehen; äußert sich der Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) nicht bis zum Ende des folgenden Werktags, so darf das Geschäft unverzüglich durchgeführt werden.“
  * § 36c Abs 2 Satz 3: „Falls der Verzicht auf die Durchführung des Geschäfts aber nicht möglich ist, durch einen solchen Verzicht die Ermittlung des Sachverhalts oder die Sicherstellung der Vermögenswerte erschwert oder verhindert würde oder dadurch die Verfolgung der Begünstigten eines verdächtigen Geschäfts behindert werden könnte, so hat der Notar der Behörde unmittelbar danach die nötige Information zu erteilen.“
  * § 36c Abs 3 Satz 1: „Der Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) ist ermächtigt, anzuordnen, dass die Durchführung eines solchen Geschäfts zu unterbleiben hat oder vorläufig aufzuschieben ist.“
  * § 36c Abs 3 Satz 2: „Der Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) hat den Notar, die Partei und die Staatsanwaltschaft ohne unnötigen Aufschub von der Anordnung zu verständigen.“
  * § 36c Abs 3 Satz 3: „Mit der Verständigung des Notars gilt diese Anordnung als erlassen.“
  * § 36c Abs 3 Satz 4: „Die Verständigung der Partei hat den Hinweis zu enthalten, dass sie oder ein sonst Betroffener berechtigt sei, Beschwerde wegen Verletzung ihrer Rechte an das Bundesverwaltungsgericht zu erheben; auf die in §§ 7 und 9 VwGVG enthaltenen Bestimmungen für solche Beschwerden ist hinzuweisen.“
  * § 36c Abs 3 Satz 5: „Sobald die Partei von einer solchen Anordnung zu verständigen wäre, darf der Notar seine Partei jedenfalls davon in Kenntnis setzen.“
  * § 36c Abs 4 Satz 1: „Der Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) hat die Anordnung nach Abs. 3 aufzuheben, sobald die Voraussetzungen für die Erlassung weggefallen sind oder die Staatsanwaltschaft erklärt, dass die Voraussetzungen für die Beschlagnahme nach § 115 Abs. 1 Z 3 StPO nicht bestehen.“
  * § 36c Abs 4 Satz 2: „Die Anordnung tritt im Übrigen außer Kraft,“
  * § 36c Abs 4 Z 1: „wenn seit ihrer Erlassung sechs Monate vergangen sind, oder“
  * § 36c Abs 4 Z 2: „sobald das Gericht über einen Antrag auf Beschlagnahme nach § 115 StPO rechtskräftig entschieden hat.“
  * § 36c Abs 5 Satz 1: „Zur Wahrnehmung der ihm nach Abs. 1 bis 4 sowie § 36b zukommenden Aufgaben ist der Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) ermächtigt, die erforderlichen Daten von natürlichen und juristischen Personen sowie von sonstigen Einrichtungen mit Rechtspersönlichkeit zu ermitteln und gemeinsam mit Daten, die er in Vollziehung von Bundes- oder Landesgesetzen verarbeitet hat oder verarbeiten darf, zu verarbeiten.“
  * § 36c Abs 5 Satz 2: „Die Daten sind zu löschen, sobald sie für die Erfüllung der Aufgaben nicht mehr benötigt werden, längstens jedoch nach fünf Jahren.“
  * § 36c Abs 5 Satz 3: „Übermittlungen sind nach Maßgabe des § 4 Abs. 2 Z 1 und 2 Bundeskriminalamt-Gesetz zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz unter ‚NO §36c‘: 0 Treffer. Nicht abgefragt: VwGH, VfGH.

## Spannungen

**Wortlautfragen:**
* § 36c Abs 2 Satz 2 wartet ‚bis zum Ende des folgenden Werktags‘. Ob der Samstag und der Karfreitag Werktage sind, sagt die Stelle nicht; beide Lesarten werden gerechnet, dazwischen offen.
* § 36c Abs 5 Satz 2: ‚längstens jedoch nach fünf Jahren‘ ohne Beginn; das Modell zählt ab der Ermittlung (Lesart).
* § 36c Abs 4 Satz 2 Z 1 rechnet wie `FMGwG.Meldung.anordnungAusserKraftAb` ab der Erlassung.

## Befunde

* **Meldepflicht:** Ab Kenntnis, Verdacht oder berechtigtem Grund meldet der Notar unabhängig vom Betrag; außer bei Tatsachen aus der Rechtsberatung oder Vertretung, wenn die Beratung nicht offenkundig der Geldwäsche dient (`no_meldepflicht_beispiele`).
* **Warten:** Nach einer Meldung mit Bitte um Entscheidung darf er nach dem Ende des folgenden Werktags durchführen (`no_durchfuehrung_beispiele`).

## Annahmen

* Die Gründe der Verdachtsmeldung des § 16 Abs 1 Z 1, 2 und 4 FM-GwG kommen aus `FMGwG.Meldung.meldepflicht` (Z 3 ist nicht angeführt).

## Nicht modelliert

* @nicht-modelliert p36c/abs1/satz2: Format und Übermittlungsweg.
* @nicht-modelliert p36c/abs3/satz1: Ermächtigung zur Anordnung, Ermessen ohne Voraussetzung.
* @nicht-modelliert p36c/abs3/satz2: Verständigungspflicht der Behörde.
* @nicht-modelliert p36c/abs5/satz1: Datenermittlung der Behörde.
* @nicht-modelliert p36c/abs5/satz3: Verweis auf das Bundeskriminalamt-Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36c NO (Verdachtsmeldung, Verbot der Informationsweitergabe, Durchführung, Anordnung, Löschung) | `no_meldepflicht_beispiele`, `no_weitergabe_beispiele`, `no_durchfuehrung_beispiele`, `no_anordnung_beispiele`

namespace AustrianLawLean.NO.Verdachtsmeldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## Abs 1: Meldepflicht -/

/-- Die Lage eines Geschäfts. -/
structure Verdachtslage36c where
  /-- Ein Geschäft des § 36a Abs 1. -/
  geschaeft36a : Bool
  /-- Kenntnis, Verdacht oder berechtigter Grund zur Annahme: Gelder aus kriminellen Tätigkeiten oder Terrorismusfinanzierung. -/
  geldVerdacht : Bool
  /-- § 16 Abs 1 Z 1, 2 oder 4 FM-GwG. -/
  gruendeFmgwg : FMGwG.Meldung.Verdachtsgrund
  /-- Tatsachen nur aus Rechtsberatung oder Vertretung vor Gericht, Behörde oder Staatsanwaltschaft. -/
  ausRechtsberatungOderVertretung : Bool
  /-- Die Partei nimmt die Beratung für den Notar erkennbar offenkundig zu Geldwäscherei oder Terrorismusfinanzierung in Anspruch. -/
  offenkundigerMissbrauch : Wertung
  deriving DecidableEq, Repr

inductive Meldepflicht36c where
  | pflicht
  | ausnahme
  | keinGrund
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- **§ 36c Abs 1:** Muss der Notar melden? Nur bei Geschäften des § 36a Abs 1, mit Kenntnis oder Verdacht oder einem der Gründe des § 16 Abs 1 Z 1, 2 oder 4 FM-GwG, unabhängig vom Betrag; nicht für Tatsachen aus Rechtsberatung oder
    Vertretung, außer bei offenkundigem Missbrauch. `none` vor dem 1. August 2019.
    * @key p36c/abs1/satz1
    * @key p36c/abs1/satz3 -/
def meldepflicht36c (stichtag : Datum) (l : Verdachtslage36c) : Option Meldepflicht36c :=
  abFassung ⟨2019, 8, 1⟩ stichtag <|
    let grund := l.geldVerdacht || FMGwG.Meldung.meldepflicht { l.gruendeFmgwg with treuhandNichtOffengelegt := false } == .meldenUnverzueglich
    if !l.geschaeft36a then .nichtErfasst
    else if !grund then .keinGrund
    else if !l.ausRechtsberatungOderVertretung then .pflicht
    else match l.offenkundigerMissbrauch with
      | .ja => .pflicht
      | .nein => .ausnahme
      | .offen => .offen

def musterVerdacht36c : Verdachtslage36c := ⟨true, true, ⟨false, false, false, false⟩, false, .nein⟩

theorem no_meldepflicht_beispiele :
    meldepflicht36c ⟨2026, 12, 24⟩ musterVerdacht36c = some .pflicht ∧ meldepflicht36c ⟨2019, 7, 31⟩ musterVerdacht36c = none ∧ meldepflicht36c ⟨2019, 8, 1⟩ musterVerdacht36c = some .pflicht ∧
    meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with geschaeft36a := false } = some .nichtErfasst ∧ meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with geldVerdacht := false } = some .keinGrund ∧
    meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with geldVerdacht := false, gruendeFmgwg := ⟨false, true, false, false⟩ } = some .pflicht ∧
    meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with geldVerdacht := false, gruendeFmgwg := ⟨false, false, true, false⟩ } = some .keinGrund ∧
    meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with ausRechtsberatungOderVertretung := true } = some .ausnahme ∧
    meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with ausRechtsberatungOderVertretung := true, offenkundigerMissbrauch := .ja } = some .pflicht ∧
    meldepflicht36c ⟨2026, 12, 24⟩ { musterVerdacht36c with ausRechtsberatungOderVertretung := true, offenkundigerMissbrauch := .offen } = some .offen := by decide

/-! ## Abs 1a: Verbot der Informationsweitergabe -/

/-- Wem der Notar etwas über die Meldung sagen will. -/
inductive Empfaenger36c where
  | zustaendigeBehoerde
  | notariatskammer
  | strafverfolgung
  | kanzleiOderPartnerschaft
  /-- Ein Notar aus einem Mitgliedstaat oder gleichwertigen Drittland, Auftraggeber derselben Partei oder an der Transaktion beteiligt. -/
  | andererNotar (gleichwertig beteiligtOderAuftraggeber zurVerhinderung : Bool)
  | partei
  | dritter
  deriving DecidableEq, Repr

/-- **§ 36c Abs 1a Satz 1, 2, 4 und 5:** Darf der Notar den Empfänger informieren? Der Partei und Dritten gegenüber sind die Vorgänge geheim zu halten.
    * @key p36c/abs1a/satz1
    * @key p36c/abs1a/satz2
    * @key p36c/abs1a/satz4
    * @key p36c/abs1a/satz5 -/
def informierenDarf36c : Empfaenger36c → Bool
  | .zustaendigeBehoerde | .notariatskammer | .strafverfolgung | .kanzleiOderPartnerschaft => true
  | .andererNotar g b v => g && b && v
  | .partei | .dritter => false

/-- **§ 36c Abs 1a Satz 3 und Abs 3 Satz 5:** Die Partei davon abzuhalten, Rechtswidriges zu tun, ist erlaubt; sobald die Partei von einer Anordnung zu verständigen wäre, darf er ihr davon Mitteilung machen. Sonst sagen die Sätze nichts.
    * @key p36c/abs1a/satz3
    * @key p36c/abs3/satz5 -/
def ausnahmeGeheimhaltung36c (abhaltenVonRechtswidrigem verstaendigungWaereZuErfolgen : Bool) : Ausgang :=
  if abhaltenVonRechtswidrigem || verstaendigungWaereZuErfolgen then .besteht else .nichtGeregelt

theorem no_weitergabe_beispiele :
    informierenDarf36c .zustaendigeBehoerde = true ∧ informierenDarf36c .notariatskammer = true ∧ informierenDarf36c .strafverfolgung = true ∧ informierenDarf36c .kanzleiOderPartnerschaft = true ∧
    informierenDarf36c (.andererNotar true true true) = true ∧ informierenDarf36c (.andererNotar false true true) = false ∧ informierenDarf36c (.andererNotar true false true) = false ∧
    informierenDarf36c (.andererNotar true true false) = false ∧ informierenDarf36c .partei = false ∧ informierenDarf36c .dritter = false ∧
    ausnahmeGeheimhaltung36c true false = .besteht ∧ ausnahmeGeheimhaltung36c false true = .besteht ∧ ausnahmeGeheimhaltung36c false false = .nichtGeregelt := by decide

/-! ## Abs 2: Durchführung des Geschäfts -/

/-- **§ 36c Abs 2 Satz 2:** Das Ende des folgenden Werktags nach der Anfrage, als frühestes und spätestes Ende: Samstag und Karfreitag sind nach der einen Lesart Werktage, nach der anderen nicht (der Karfreitag ist kein Feiertag nach dem ARG, aber nach Art 11
    EuFrÜb notifiziert: wie in `Grundlagen.Fristende` offen). Sonn- und Feiertage sind keine Werktage. -/
def folgenderWerktag36c (anfrage : Datum) : Ende :=
  let t := Datum.toTag anfrage + 1
  Ende.aus (Regel.abgb903.verschiebe (argKalender .offen) false t) (Regel.art5.verschiebe (argKalender .offen) true t)

/-- Die Antwort der Meldestelle. -/
inductive Antwort36c where
  | keine
  | bedenken
  | keineBedenken
  deriving DecidableEq, Repr

/-- Der Stand einer Meldung. -/
structure Durchfuehrung36c where
  benachrichtigt : Bool
  entscheidungVerlangt : Option Datum
  antwort : Antwort36c
  /-- Satz 3: Der Verzicht ist nicht möglich oder er erschwerte die Ermittlung oder Sicherstellung oder die Verfolgung. -/
  verzichtUnmoeglichOderNachteilig : Bool
  deriving DecidableEq, Repr

inductive Vornahme36c where
  | verboten
  | erlaubt
  /-- Kein Verbot aus Abs 2; eine Anordnung nach Abs 3 kann trotzdem sperren. -/
  | keinVerbotAusAbsatz2
  | offen
  deriving DecidableEq, Repr

/-- **§ 36c Abs 2:** Darf der Notar am `tag` ein meldepflichtiges Geschäft vornehmen? Nicht vor der Benachrichtigung, außer der Verzicht ist nicht möglich oder schadet (dann mit Nachholen der Information ‚unmittelbar danach‘, das als Frist ohne Zahl nicht gerechnet ist). Verlangt er eine Entscheidung,
    darf er bei Schweigen bis zum Ende des folgenden Werktags nach diesem Ende durchführen; bis dahin ist offen. Bei Bedenken regelt Satz 2 nichts.
    * @key p36c/abs2/satz1
    * @key p36c/abs2/satz2
    * @key p36c/abs2/satz3 -/
def durchfuehrung36c (d : Durchfuehrung36c) (tag : Datum) : Vornahme36c :=
  if d.verzichtUnmoeglichOderNachteilig then .erlaubt
  else if !d.benachrichtigt then .verboten
  else match d.entscheidungVerlangt with
    | none => .keinVerbotAusAbsatz2
    | some a =>
      match d.antwort with
      | .keine =>
        match Ende.rechtzeitig (folgenderWerktag36c a) (Datum.toTag tag) with
        | .nein => .erlaubt
        | _ => .offen
      | .bedenken => .keinVerbotAusAbsatz2
      | .keineBedenken => .erlaubt

theorem no_durchfuehrung_beispiele :
    durchfuehrung36c ⟨false, none, .keine, false⟩ ⟨2026, 3, 4⟩ = .verboten ∧ durchfuehrung36c ⟨false, none, .keine, true⟩ ⟨2026, 3, 4⟩ = .erlaubt ∧
    durchfuehrung36c ⟨true, none, .keine, false⟩ ⟨2026, 3, 4⟩ = .keinVerbotAusAbsatz2 ∧
    durchfuehrung36c ⟨true, some ⟨2026, 3, 3⟩, .keine, false⟩ ⟨2026, 3, 4⟩ = .offen ∧ durchfuehrung36c ⟨true, some ⟨2026, 3, 3⟩, .keine, false⟩ ⟨2026, 3, 5⟩ = .erlaubt ∧
    durchfuehrung36c ⟨true, some ⟨2026, 3, 6⟩, .keine, false⟩ ⟨2026, 3, 9⟩ = .offen ∧ durchfuehrung36c ⟨true, some ⟨2026, 3, 6⟩, .keine, false⟩ ⟨2026, 3, 10⟩ = .erlaubt ∧
    durchfuehrung36c ⟨true, some ⟨2026, 3, 6⟩, .bedenken, false⟩ ⟨2026, 3, 10⟩ = .keinVerbotAusAbsatz2 ∧ durchfuehrung36c ⟨true, some ⟨2026, 3, 6⟩, .keineBedenken, false⟩ ⟨2026, 3, 6⟩ = .erlaubt ∧
    durchfuehrung36c ⟨true, some ⟨2026, 4, 2⟩, .keine, false⟩ ⟨2026, 4, 3⟩ = .offen ∧ durchfuehrung36c ⟨true, some ⟨2026, 4, 2⟩, .keine, false⟩ ⟨2026, 4, 4⟩ = .offen ∧
    durchfuehrung36c ⟨true, some ⟨2026, 4, 2⟩, .keine, false⟩ ⟨2026, 4, 7⟩ = .offen ∧ durchfuehrung36c ⟨true, some ⟨2026, 4, 2⟩, .keine, false⟩ ⟨2026, 4, 8⟩ = .erlaubt ∧
    folgenderWerktag36c ⟨2026, 3, 6⟩ = .offen (Datum.toTag ⟨2026, 3, 7⟩) (Datum.toTag ⟨2026, 3, 9⟩) ∧ folgenderWerktag36c ⟨2026, 4, 2⟩ = .offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩) := by decide

/-! ## Abs 3 und 4: Die Anordnung -/

/-- **§ 36c Abs 3 Satz 4:** Die Verständigung der Partei nennt das Recht zur Beschwerde an das Bundesverwaltungsgericht und weist auf §§ 7 und 9 VwGVG hin.
    * @key p36c/abs3/satz4 -/
def verstaendigungParteiVollstaendig36c (beschwerderecht vwgvg7und9 : Bool) : Bool := beschwerderecht && vwgvg7und9

/-- Die Tatsachen, die die Anordnung beenden. -/
structure Ende36c where
  voraussetzungenWeggefallen : Bool
  /-- Die Staatsanwaltschaft erklärt, dass die Voraussetzungen der Beschlagnahme nach § 115 Abs 1 Z 3 StPO nicht bestehen. -/
  staErklaerung : Bool
  /-- Tag der rechtskräftigen Entscheidung über einen Beschlagnahmeantrag. -/
  beschlagnahmeEntschieden : Option Datum
  deriving DecidableEq, Repr

/-- **§ 36c Abs 4 Satz 1:** Die Behörde muss die Anordnung aufheben.
    * @key p36c/abs4/satz1 -/
def aufzuheben36c (e : Ende36c) : Bool := e.voraussetzungenWeggefallen || e.staErklaerung

/-- **§ 36c Abs 3 Satz 3 und Abs 4 Satz 2 Z 1 und 2:** Ist die Anordnung am `tag` in Kraft? Erlassen ist sie mit der Verständigung des Notars; sie tritt außer Kraft, wenn sechs Monate seit der Erlassung vergangen sind oder sobald über den Beschlagnahmeantrag rechtskräftig entschieden ist.
    * @key p36c/abs3/satz3
    * @key p36c/abs4/satz2
    * @key p36c/abs4/z1
    * @key p36c/abs4/z2 -/
def anordnungInKraft36c (verstaendigungNotar : Datum) (e : Ende36c) (tag : Datum) : Bool :=
  Datum.le verstaendigungNotar tag && Datum.lt tag (FMGwG.Meldung.anordnungAusserKraftAb verstaendigungNotar) && !(match e.beschlagnahmeEntschieden with | some d => Datum.le d tag | none => false)

/-- **§ 36c Abs 5 Satz 2:** Zu löschen, sobald nicht mehr benötigt, längstens nach fünf Jahren (ab der Ermittlung; Lesart).
    * @key p36c/abs5/satz2 -/
def zuLoeschen36c (ermittelt : Datum) (nochBenoetigt : Bool) (tag : Datum) : Bool := !nochBenoetigt || Datum.le (Datum.plusJahre ermittelt 5) tag

theorem no_anordnung_beispiele :
    anordnungInKraft36c ⟨2026, 3, 1⟩ ⟨false, false, none⟩ ⟨2026, 2, 28⟩ = false ∧ verstaendigungParteiVollstaendig36c true true = true ∧ verstaendigungParteiVollstaendig36c true false = false ∧
    verstaendigungParteiVollstaendig36c false true = false ∧ aufzuheben36c ⟨true, false, none⟩ = true ∧ aufzuheben36c ⟨false, true, none⟩ = true ∧ aufzuheben36c ⟨false, false, none⟩ = false ∧
    anordnungInKraft36c ⟨2026, 3, 1⟩ ⟨false, false, none⟩ ⟨2026, 3, 1⟩ = true ∧ anordnungInKraft36c ⟨2026, 3, 1⟩ ⟨false, false, none⟩ ⟨2026, 9, 1⟩ = true ∧ anordnungInKraft36c ⟨2026, 3, 1⟩ ⟨false, false, none⟩ ⟨2026, 9, 2⟩ = false ∧
    anordnungInKraft36c ⟨2026, 3, 1⟩ ⟨false, false, some ⟨2026, 4, 1⟩⟩ ⟨2026, 3, 31⟩ = true ∧ anordnungInKraft36c ⟨2026, 3, 1⟩ ⟨false, false, some ⟨2026, 4, 1⟩⟩ ⟨2026, 4, 1⟩ = false ∧
    zuLoeschen36c ⟨2026, 3, 1⟩ true ⟨2031, 2, 28⟩ = false ∧ zuLoeschen36c ⟨2026, 3, 1⟩ true ⟨2031, 3, 1⟩ = true ∧ zuLoeschen36c ⟨2026, 3, 1⟩ false ⟨2026, 3, 2⟩ = true := by decide

end AustrianLawLean.NO.Verdachtsmeldung
