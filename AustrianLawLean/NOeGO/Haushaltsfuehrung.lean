import AustrianLawLean.NOeGO.Haushalt
import AustrianLawLean.BgldGO.Haushaltsfuehrung
import AustrianLawLean.StmkGO.Haushaltsfuehrung

/-!
# NÖ Gemeindeordnung 1973: Haushaltsführung ohne Voranschlag, Nachtrag, Durchführung, Darlehen und Haftungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, gelesen am 28. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LNO…`):

* **§ 73 Abs 1 und 5** (`LNO40085253`): „Spätestens bei Beginn der Auflagefrist hat der Bürgermeister jeder im Gemeinderat
  vertretenen Wahlpartei eine Ausfertigung des Voranschlagsentwurfs einschließlich des Dienstpostenplans auszufolgen.“ „Der
  veröffentlichte Voranschlag ist mindestens zwei Jahre lang im Internet zur Ansicht verfügbar zu halten.“
* **§ 74** (`LNO40038726`): „Solange der Gemeinderat noch keinen Voranschlag beschlossen hat, ist der Bürgermeister ermächtigt:“
  „die gesetzlichen und vertraglichen Verpflichtungen zu erfüllen, die laufende Verwaltung zu besorgen sowie die laufenden
  Mittelverwendungen zu leisten, die bei sparsamster Verwaltung notwendig sind, und“ „soweit gesetzlich nicht anderes bestimmt
  ist, die Abgaben nach den Hebesätzen des Vorjahres und die sonstigen Mittelaufbringungen der Gemeinde einzuziehen.“
* **§ 75 Abs 1 und 2** (`LNO40085255`): Außer- und überplanmäßige Mittelverwendungen und Zweckänderungen „sind nur zulässig,
  wenn sie unvermeidlich sind und vom Gemeinderat genehmigt wurden.“ Anträge, die solche auslösen, „dürfen nur gestellt werden,
  wenn gleichzeitig die Bedeckung für diese Mittelverwendungen vorgeschlagen wird. Beschlüsse dieser Art dürfen nur gefasst
  werden, wenn gleichzeitig für die Bedeckung vorgesorgt wird.“
* **§ 76 Abs 2 bis 5** (`LNO40085256`): „Über Ausgabenbeträge (Kredite) darf nur bis zum Ablauf des Finanzjahres verfügt
  werden.“ Das Anordnungsrecht kann der Bürgermeister „einem Mitglied des Gemeindevorstandes oder einem Bediensteten“ „in genau
  festzulegenden Fällen schriftlich übertragen“; „Auszahlungen an den Bürgermeister dürfen nur vom Stellvertreter gemäß § 27
  angeordnet werden.“ „Bei Überweisungen und Behebungen von Sparbüchern ist eine Doppelzeichnung vorzusehen.“ Bei unvorhergesehenen
  zwingenden Ausgaben ist vorher ein Beschluss zu erwirken; „In Fällen äußerster Dringlichkeit bei Gefahr im Verzug, wenn die
  Einholung des Gemeinderatsbeschlusses nicht rechtzeitig möglich ist, kann der Bürgermeister die dringend notwendigen Ausgaben
  anordnen.“
* **§ 77** (`LNO40038729`): „Darlehen dürfen nur im Rahmen der investiven Gebarung bei entsprechender Veranschlagung
  aufgenommen werden. Dies nur insoweit eine andere Bedeckung nicht zweckmäßig ist und die Verzinsung und Tilgung des
  aufzunehmenden Darlehens durch laufende finanzwirksame Erträge erfolgt und die Erfüllung der der Gemeinde obliegenden
  gesetzlichen und vertraglichen Verpflichtungen nicht gefährdet ist.“ Für eine wirtschaftliche Unternehmung oder die
  Beteiligung daran braucht es „eines mit Zweidrittelmehrheit gefaßten Gemeinderatsbeschlusses“ (Abs 4).
* **§ 78 Abs 1** (`LNO40055228`): Darlehen, Bürgschaften und Haftungen nur, wenn „ein besonderes Interesse der Gemeinde gegeben
  ist“, „der Schuldner nachweist, dass eine ordnungsgemäße Verzinsung und Tilgung gesichert ist“, „die Haftungen befristet sind“,
  „der Betrag, für den gehaftet wird, ziffernmäßig bestimmt ist“ und „die Gemeinde den daraus folgenden Zahlungsverpflichtungen
  nachkommen kann.“

## Geltungsbeginn

§§ 73 und 76 in der modellierten Fassung ab dem 27. Jänner 2026, §§ 74 und 77 ab dem 1. Jänner 2020, § 75 seit dem 16. Februar
2021 (die Fassung bis 26. Jänner 2026 sagte ‚Haushaltsjahr‘ statt ‚Finanzjahr‘), § 78 ab dem 16. Februar 2021. Vor diesen Tagen
antwortet das Modell mit `none`. Frühere Fassungen: § 74 bis 31. Dezember 2019 (`LNO40015571`) ermächtigte auch zu
Kassenkrediten, § 77 bis dahin (`LNO40001753`) kannte nur den außerordentlichen Voranschlag.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS-Suche): VwGH ‚Gemeindeordnung Voranschlag Bürgermeister‘ (16 Treffer), VwGH
‚Gemeindehaushalt Darlehen Haftung‘ (0), VfGH ‚Gemeindeordnung Gemeindehaushalt‘ (8), OGH ‚Gemeindeordnung Haftung
Gemeinde‘ (37). In den Trefferlisten ist keine Entscheidung zu §§ 74 bis 78 gefunden worden; die Volltexte wurden nicht alle
gelesen. Eine Abfrage nach der Norm (Justiz, VwGH, VfGH, LVwG) ergab je Bestimmung 0 Treffer; das sagt wenig, weil das Suchfeld die
Landesnorm in der abgefragten Schreibweise nicht zu erkennen scheint.

## Lesarten

* **Kassenkredit ohne Voranschlag (§ 74).** Der geltende Text nennt ihn nicht mehr und sagt nicht „ausschließlich“: `offen`.
* **Nichts verneint (§ 74).** Was die Liste nicht deckt (auch ein anderer Hebesatz), ist `offen`, nicht verboten.
* **Keine zeitliche Grenze (§ 74).** Die Ermächtigung gilt „solange“ kein Voranschlag beschlossen ist.
* **Befristung und Betrag (§ 78)** gelten für Haftungen, nicht für das Gewähren eines Darlehens; die Fähigkeit der Gemeinde,
  den Verpflichtungen nachzukommen, wird für beides verlangt.
* **Zwei Jahre im Internet (§ 73 Abs 5):** Am zweiten Jahrestag selbst ist eine Entfernung `offen`.

## Befunde

* **Ohne Voranschlag geht in Niederösterreich die Ermächtigung weiter, wo Steiermark und Burgenland nach dem 30. Juni nichts
  sagen.** Siehe das Beispiel zu `ermaechtigt`.
* **Eine Haftung, der die Gemeinde nicht nachkommen kann, ist auch bei besonderem Interesse und gesichertem Schuldendienst
  ausgeschlossen (`haftung_ohne_leistungsfaehigkeit_ausgeschlossen`).** Die steirische und die burgenländische Bestimmung nennen
  diese Voraussetzung an der Stelle nicht.
* **Ein Darlehen außerhalb der investiven Gebarung ist ausgeschlossen (`darlehen_nur_investiv`).**

## Nicht modelliert

* § 73 Abs 1 bis 2 und 6 (Fristen): `NOeGO.Haushalt.entwurfRechtzeitig`, `vorlageRechtzeitig`; Abs 3 und 4 (Inhalt der
  Beschlüsse, Übermittlung an die Aufsicht).
* § 75 Abs 3 (Nachtragsvoranschlag, wenn die Vorgaben des § 72a Abs 7 nicht eingehalten werden: die Pflicht folgt unmittelbar)
  und Abs 4.
* § 72a (mittelfristiger Finanzplan; Abs 9 bindet den Beginn von Vorhaben an die gesicherte Mittelaufbringung).
* § 76 Abs 1 (Bindung an den Voranschlag), Abs 3 Satz 4 (Auszahlungen an den Bürgermeister ordnet der Stellvertreter an: folgt
  unmittelbar aus der Tatsache) und Abs 6 (Berichte des Kassenverwalters).
* § 77 Abs 1 Satz 3 (Höchstlaufzeit), Sätze 4 und 5, Abs 3 (auf kreditähnliche Geschäfte sind nur Abs 1 und 2 sinngemäß anzuwenden: `darlehenAusgeschlossen` ist dafür
  mit `fuerUnternehmung := false` zu verwenden, weil die Zweidrittelmehrheit des Abs 4 dort nicht gilt).
* § 78 Abs 2 (beherrschte Unternehmen).
* §§ 79, 83, 84 und 90: `NOeGO.Haushalt`.
-/

-- Modultabelle: §§ 73 bis 78 NÖ GO (Niederösterreich): Haushaltsführung ohne Voranschlag, Durchführung, Darlehen, Haftungen | `darlehen_nur_investiv`, `haftung_ohne_leistungsfaehigkeit_ausgeschlossen`

namespace AustrianLawLean.NOeGO.Haushaltsfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 73 Abs 1 und 5: Ausfertigung und Veröffentlichung -/

/-- § 73 Abs 1 Satz 4: Ausfertigung an jede Wahlpartei „Spätestens bei Beginn der Auflagefrist“. -/
def parteiAusfertigungRechtzeitig (auflagebeginn ausgefolgt stichtag : Datum) : Option Bool :=
  seit ⟨2026, 1, 27⟩ stichtag (Datum.le ausgefolgt auflagebeginn)

/-- § 73 Abs 5 Satz 3: Wird der veröffentlichte Voranschlag zu früh aus dem Internet genommen? -/
def zuFruehEntfernt (veroeffentlicht entfernt stichtag : Datum) : Option Wertung :=
  seit ⟨2026, 1, 27⟩ stichtag
    (if Datum.lt entfernt (veroeffentlicht.plusJahre 2) then .ja
     else if Datum.le entfernt (veroeffentlicht.plusJahre 2) then .offen else .nein)

/-- Beispiel. -/
example : parteiAusfertigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    parteiAusfertigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = some false ∧
    parteiAusfertigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 1, 26⟩ = none ∧
    zuFruehEntfernt ⟨2027, 1, 4⟩ ⟨2029, 1, 3⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    zuFruehEntfernt ⟨2027, 1, 4⟩ ⟨2029, 1, 4⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    zuFruehEntfernt ⟨2027, 1, 4⟩ ⟨2029, 1, 5⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    zuFruehEntfernt ⟨2027, 1, 4⟩ ⟨2029, 1, 5⟩ ⟨2026, 1, 1⟩ = none := by decide +kernel

/-! ## § 74: Ermächtigung ohne Voranschlag -/

/-- Was der Bürgermeister ohne Voranschlag tun will. -/
inductive Handlung where
  /-- Gesetzliche oder vertragliche Verpflichtung. -/
  | verpflichtung
  /-- Die laufende Verwaltung besorgen. -/
  | laufendeVerwaltung
  /-- Laufende Mittelverwendung; `notwendig`: bei sparsamster Verwaltung notwendig. -/
  | laufendeMittelverwendung (notwendig : Wertung)
  /-- Abgabe nach dem Hebesatz des Vorjahres; `andersBestimmt`: ein Gesetz bestimmt anderes. -/
  | abgabe (hebesatzDesVorjahres : Bool) (andersBestimmt : Wertung)
  /-- Sonstige Mittelaufbringung der Gemeinde. -/
  | sonstigeMittelaufbringung (andersBestimmt : Wertung)
  /-- Was § 74 nicht nennt, etwa ein neues Vorhaben oder ein Kassenkredit. -/
  | anderes

/-- § 74: deckt die Liste die Handlung? Nie `nein`: Der Text sagt nicht „ausschließlich“. -/
def deckt : Handlung → Wertung
  | .verpflichtung => .ja
  | .laufendeVerwaltung => .ja
  | .laufendeMittelverwendung n => if n = .ja then .ja else .offen
  | .abgabe v a => if v && a = .nein then .ja else .offen
  | .sonstigeMittelaufbringung a => if a = .nein then .ja else .offen
  | .anderes => .offen

/-- § 74: Ist der Bürgermeister zu der Handlung ermächtigt? `none`: der Voranschlag ist beschlossen oder der Stichtag liegt vor
2020. -/
def ermaechtigt (voranschlagBeschlossen : Bool) (h : Handlung) (stichtag : Datum) : Option Wertung :=
  if voranschlagBeschlossen then none else seit ⟨2020, 1, 1⟩ stichtag (deckt h)

/-- Beispiel. -/
example : ermaechtigt false .verpflichtung ⟨2027, 7, 1⟩ = some .ja ∧
    ermaechtigt false .laufendeVerwaltung ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt false (.laufendeMittelverwendung .nein) ⟨2027, 1, 1⟩ = some .offen ∧
    ermaechtigt false (.laufendeMittelverwendung .ja) ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt false (.abgabe true .nein) ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt false (.abgabe false .nein) ⟨2027, 1, 1⟩ = some .offen ∧
    ermaechtigt false (.sonstigeMittelaufbringung .nein) ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt false (.sonstigeMittelaufbringung .offen) ⟨2027, 1, 1⟩ = some .offen ∧
    ermaechtigt false .anderes ⟨2027, 1, 1⟩ = some .offen ∧
    ermaechtigt true .verpflichtung ⟨2027, 1, 1⟩ = none ∧
    ermaechtigt false .verpflichtung ⟨2019, 12, 31⟩ = none := by decide +kernel

/-- Beispiel im Vergleich, 1. Juli 2027 ohne Voranschlag: Niederösterreich ermächtigt weiter, § 69 Bgld. GemO und § 77 Stmk.
GemO sagen für diesen Tag nichts. Für etwas, das die Liste nicht nennt, verneint nur der steirische Text („ausschließlich“). -/
example : ermaechtigt false .verpflichtung ⟨2027, 7, 1⟩ = some .ja ∧
    BgldGO.Haushaltsfuehrung.ermaechtigt ⟨2027, false, false⟩ .pflichtausgabe ⟨2027, 7, 1⟩ = none ∧
    StmkGO.Haushaltsfuehrung.ermaechtigt 2027 false (.sonstigerErtrag .nein) ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ = none ∧
    ermaechtigt false .anderes ⟨2027, 2, 1⟩ = some .offen ∧
    BgldGO.Haushaltsfuehrung.ermaechtigt ⟨2027, false, false⟩ .anderes ⟨2027, 2, 1⟩ = some .offen ∧
    StmkGO.Haushaltsfuehrung.ermaechtigt 2027 false .anderes ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-! ## § 75: Abweichungen vom Voranschlag -/

/-- § 75 Abs 1: Ist eine außer- oder überplanmäßige Mittelverwendung oder Zweckänderung unzulässig? Die Eilfälle des § 76 Abs 5
sind `eilanordnungAusgeschlossen`. -/
def mehrausgabeAusgeschlossen (unvermeidlich : Wertung) (genehmigt : Bool) (stichtag : Datum) : Option Wertung :=
  seit ⟨2021, 2, 16⟩ stichtag (Wertung.oder (Wertung.nicht unvermeidlich) (Wertung.ofBool (!genehmigt)))

/-- § 75 Abs 2: Fehlt für einen Antrag oder Beschluss, der eine außer- oder überplanmäßige Mittelverwendung auslöst, die
Bedeckung (vorgeschlagen bzw. vorgesorgt)? -/
def bedeckungFehlt (loestMehrausgabeAus bedeckung : Bool) (stichtag : Datum) : Option Bool :=
  seit ⟨2021, 2, 16⟩ stichtag (loestMehrausgabeAus && !bedeckung)

/-- Beispiel. -/
example : mehrausgabeAusgeschlossen .ja true ⟨2027, 1, 1⟩ = some .nein ∧
    mehrausgabeAusgeschlossen .nein true ⟨2027, 1, 1⟩ = some .ja ∧
    mehrausgabeAusgeschlossen .ja false ⟨2027, 1, 1⟩ = some .ja ∧
    mehrausgabeAusgeschlossen .offen true ⟨2027, 1, 1⟩ = some .offen ∧
    mehrausgabeAusgeschlossen .ja true ⟨2021, 2, 15⟩ = none ∧
    bedeckungFehlt true false ⟨2027, 1, 1⟩ = some true ∧ bedeckungFehlt true true ⟨2027, 1, 1⟩ = some false ∧
    bedeckungFehlt false false ⟨2027, 1, 1⟩ = some false ∧ bedeckungFehlt true false ⟨2021, 2, 15⟩ = none := by decide +kernel

/-! ## § 76: Durchführung des Voranschlags -/

/-- § 76 Abs 2: Darf über Ausgabenbeträge des Finanzjahres `jahr` am Tag `tag` nicht mehr verfügt werden? -/
def verfuegungZeitlichAusgeschlossen (jahr : Nat) (tag stichtag : Datum) : Option Bool :=
  seit ⟨2026, 1, 27⟩ stichtag (!Datum.le tag ⟨jahr, 12, 31⟩)

/-- Wem der Bürgermeister das Anordnungsrecht überträgt. -/
inductive Empfaenger where
  | vorstandsmitglied
  | bediensteter
  | sonstige

/-- § 76 Abs 3 Satz 2: Ist die Übertragung ausgeschlossen? -/
def uebertragungAusgeschlossen (e : Empfaenger) (schriftlich genauFestgelegt : Bool) (stichtag : Datum) : Option Bool :=
  seit ⟨2026, 1, 27⟩ stichtag ((match e with | .sonstige => true | _ => false) || !schriftlich || !genauFestgelegt)

/-- § 76 Abs 4: Fehlt die Doppelzeichnung bei einer Überweisung oder Behebung? `berechtigte`: Zahl der unterschreibenden
Zeichnungsberechtigten. -/
def doppelzeichnungFehlt (berechtigte : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2026, 1, 27⟩ stichtag (decide (berechtigte < 2))

/-- § 76 Abs 5 Satz 2: Ist die Anordnung des Bürgermeisters ohne vorherigen Gemeinderatsbeschluss ausgeschlossen?
`dringendNotwendigeAusgabe`: eine unvorhergesehene zwingende und dringend notwendige Ausgabe (Sätze 1 und 2). Die
nachträgliche Genehmigung oder ein Nachtragsvoranschlag bleibt Pflicht (Satz 3). -/
def eilanordnungAusgeschlossen (dringendNotwendigeAusgabe dringlich beschlussNichtRechtzeitig : Wertung) (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2026, 1, 27⟩ stichtag
    (Wertung.nicht (Wertung.und dringendNotwendigeAusgabe (Wertung.und dringlich beschlussNichtRechtzeitig)))

/-- Beispiel. -/
example : verfuegungZeitlichAusgeschlossen 2027 ⟨2027, 12, 31⟩ ⟨2027, 1, 1⟩ = some false ∧
    verfuegungZeitlichAusgeschlossen 2027 ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ = some true ∧
    uebertragungAusgeschlossen .vorstandsmitglied true true ⟨2027, 1, 1⟩ = some false ∧
    uebertragungAusgeschlossen .bediensteter true false ⟨2027, 1, 1⟩ = some true ∧
    uebertragungAusgeschlossen .bediensteter false true ⟨2027, 1, 1⟩ = some true ∧
    uebertragungAusgeschlossen .sonstige true true ⟨2027, 1, 1⟩ = some true ∧
    doppelzeichnungFehlt 1 ⟨2027, 1, 1⟩ = some true ∧ doppelzeichnungFehlt 2 ⟨2027, 1, 1⟩ = some false ∧
    eilanordnungAusgeschlossen .ja .ja .ja ⟨2027, 1, 1⟩ = some .nein ∧
    eilanordnungAusgeschlossen .ja .ja .nein ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .nein .ja .ja ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .offen .ja ⟨2027, 1, 1⟩ = some .offen ∧
    eilanordnungAusgeschlossen .ja .ja .ja ⟨2026, 1, 26⟩ = none := by decide +kernel

/-! ## § 77: Aufnahme von Darlehen -/

/-- Ein geplantes Darlehen. -/
structure Darlehen where
  /-- Im Rahmen der investiven Gebarung und entsprechend veranschlagt. -/
  investivVeranschlagt : Bool
  /-- Eine andere Bedeckung ist nicht zweckmäßig. -/
  andereBedeckungUnzweckmaessig : Wertung
  /-- Verzinsung und Tilgung erfolgen durch laufende finanzwirksame Erträge. -/
  dienstDurchLaufendeErtraege : Wertung
  /-- Die gesetzlichen und vertraglichen Verpflichtungen sind nicht gefährdet. -/
  verpflichtungenNichtGefaehrdet : Wertung
  /-- Für eine wirtschaftliche Unternehmung oder die Beteiligung daran (Abs 4). -/
  fuerUnternehmung : Bool
  /-- Mit Zweidrittelmehrheit beschlossen. -/
  zweidrittelBeschluss : Bool

/-- § 77 Abs 1 und 4: Ist die Aufnahme ausgeschlossen? `nein` heißt nicht „genehmigt“ (§ 90). Für kreditähnliche Geschäfte
(Abs 3, nur Abs 1 und 2 sinngemäß) ist `fuerUnternehmung := false` zu setzen. -/
def darlehenAusgeschlossen (d : Darlehen) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.oder
      (Wertung.ofBool (!d.investivVeranschlagt || (d.fuerUnternehmung && !d.zweidrittelBeschluss)))
      (Wertung.nicht (Wertung.und d.andereBedeckungUnzweckmaessig
        (Wertung.und d.dienstDurchLaufendeErtraege d.verpflichtungenNichtGefaehrdet))))

/-- § 77 Abs 2: Fehlt bei einem auf einmal fälligen Darlehen der lineare Rückzahlungsplan oder die gesonderte Reserve? -/
def ansparungUnvollstaendig (endfaellig linearerPlan gesonderteReserve : Bool) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (endfaellig && (!linearerPlan || !gesonderteReserve))

/-- Außerhalb der investiven Gebarung oder ohne Veranschlagung ist jedes Darlehen ausgeschlossen. -/
theorem darlehen_nur_investiv (d : Darlehen) (s : Datum) (hi : d.investivVeranschlagt = false)
    (hs : Datum.le ⟨2020, 1, 1⟩ s = true) : darlehenAusgeschlossen d s = some .ja := by
  unfold darlehenAusgeschlossen seit
  rw [ite_eq_left hs, hi]
  simp [Wertung.ofBool, Wertung.oder]

/-- Muster. -/
def musterDarlehen : Darlehen := ⟨true, .ja, .ja, .ja, false, false⟩

/-- Beispiel: `darlehen_nur_investiv`. -/
example : darlehenAusgeschlossen { musterDarlehen with investivVeranschlagt := false } ⟨2027, 1, 1⟩ = some .ja :=
  darlehen_nur_investiv _ _ rfl (by decide)

/-- Beispiel. -/
example : darlehenAusgeschlossen musterDarlehen ⟨2027, 1, 1⟩ = some .nein ∧
    darlehenAusgeschlossen { musterDarlehen with andereBedeckungUnzweckmaessig := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with dienstDurchLaufendeErtraege := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with verpflichtungenNichtGefaehrdet := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    darlehenAusgeschlossen { musterDarlehen with fuerUnternehmung := true } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with fuerUnternehmung := true, zweidrittelBeschluss := true } ⟨2027, 1, 1⟩ =
      some .nein ∧
    darlehenAusgeschlossen musterDarlehen ⟨2019, 12, 31⟩ = none ∧
    ansparungUnvollstaendig true true true ⟨2027, 1, 1⟩ = some false ∧
    ansparungUnvollstaendig true false true ⟨2027, 1, 1⟩ = some true ∧
    ansparungUnvollstaendig true true false ⟨2027, 1, 1⟩ = some true ∧
    ansparungUnvollstaendig false false false ⟨2027, 1, 1⟩ = some false := by decide +kernel

/-! ## § 78: Darlehen gewähren und Haftungen übernehmen -/

/-- Ein Gewähren von Darlehen oder eine Haftung der Gemeinde. -/
structure Haftung where
  /-- Bürgschaft oder sonstige Haftung (nicht bloß ein Darlehen). -/
  istHaftung : Bool
  besonderesInteresse : Wertung
  /-- Der Schuldner weist eine gesicherte Verzinsung und Tilgung nach. -/
  nachweisSchuldendienst : Wertung
  befristet : Bool
  betragBestimmt : Bool
  /-- Die Gemeinde kann den daraus folgenden Zahlungsverpflichtungen nachkommen. -/
  gemeindeKannZahlen : Wertung

/-- § 78 Abs 1: Ist das Geschäft ausgeschlossen? `nein` heißt nicht „erlaubt“: die Genehmigung nach § 90 bleibt. -/
def haftungAusgeschlossen (h : Haftung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2021, 2, 16⟩ stichtag
    (Wertung.oder
      (Wertung.nicht (Wertung.und h.besonderesInteresse (Wertung.und h.nachweisSchuldendienst h.gemeindeKannZahlen)))
      (Wertung.ofBool (h.istHaftung && (!h.befristet || !h.betragBestimmt))))

/-- Kann die Gemeinde nicht zahlen, ist das Geschäft ausgeschlossen, was auch sonst vorliegt. -/
theorem haftung_ohne_leistungsfaehigkeit_ausgeschlossen (h : Haftung) (s : Datum) (hk : h.gemeindeKannZahlen = .nein)
    (hs : Datum.le ⟨2021, 2, 16⟩ s = true) : haftungAusgeschlossen h s = some .ja := by
  unfold haftungAusgeschlossen seit
  rw [ite_eq_left hs, hk]
  generalize h.besonderesInteresse = x
  generalize h.nachweisSchuldendienst = y
  generalize (h.istHaftung && _) = z
  cases x <;> cases y <;> cases z <;> rfl

/-- Muster. -/
def musterHaftung : Haftung := ⟨true, .ja, .ja, true, true, .ja⟩

/-- Beispiel: `haftung_ohne_leistungsfaehigkeit_ausgeschlossen`; dieselben übrigen Tatsachen genügen im Burgenland. -/
example : haftungAusgeschlossen { musterHaftung with gemeindeKannZahlen := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    BgldGO.Haushaltsfuehrung.haftungAusgeschlossen BgldGO.Haushaltsfuehrung.musterHaftung ⟨2027, 1, 1⟩ = some .nein :=
  ⟨haftung_ohne_leistungsfaehigkeit_ausgeschlossen _ _ rfl (by decide), by decide +kernel⟩

/-- Beispiel. -/
example : haftungAusgeschlossen musterHaftung ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with befristet := false } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with betragBestimmt := false } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with istHaftung := false, befristet := false } ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with istHaftung := false, gemeindeKannZahlen := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with besonderesInteresse := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    haftungAusgeschlossen musterHaftung ⟨2021, 2, 15⟩ = none := by decide +kernel

end AustrianLawLean.NOeGO.Haushaltsfuehrung
