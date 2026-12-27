import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Bewilligung von Einrichtungen (§§ 12, 12a, 22, 22a, 22c)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummern: § 12 `LTI40045534`, § 12a
`LTI40045556`, § 22 `LTI40045540`, § 22a `LTI40045557`, § 22c `LTI40045559` (alle ab 1. 2. 2021). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 12a Abs 2 Satz 1: „Der Antragsteller hat der Landesregierung die vorläufige Inbetriebnahme spätestens vier Wochen vor der
beabsichtigten Aufnahme des Betriebes schriftlich anzuzeigen.“ (ebenso § 22c Abs 2)

§ 22 Abs 9 Satz 2: „Wird durch einen solchen Mangel das Wohl der Minderjährigen erheblich und unmittelbar gefährdet, so ist
darüber hinaus der weitere Betrieb der Einrichtung bis zur Behebung dieses Mangels zu untersagen.“

§ 22 Abs 12: „Die Bewilligung nach Abs. 1 erlischt, wenn die Einrichtung länger als zwei Jahre nicht mehr betrieben wurde.“
(nach § 12 Abs 7 und § 22a Abs 5 auch für private Kinder- und Jugendhilfeeinrichtungen und betreutes Wohnen)

## Rechtsprechung

* Zu diesen Paragraphen wurde keine Rechtsprechung abgefragt. Die Funktionen folgen dem Wortlaut.

## Lesarten

* **Vier Wochen rückwärts.** Spätester Tag ist der 28. Tag vor der beabsichtigten Aufnahme. Fällt er auf einen Sonn- oder
  Feiertag, ist offen, ob die Anzeige schon am vorangehenden Werktag einlangen muss: `ja` bis zu diesem, `nein` nach dem
  rechnerischen Tag, dazwischen `offen`; auf den nächsten Werktag rückt eine zurückgerechnete Frist nicht. Für Anzeigen vor
  dem Jahr 2000 gibt `anzeigeRechtzeitig` `offen` (Tageszählung des Modells).
* **Vorläufiger Betrieb.** § 12a Abs 1 und § 22c Abs 1 sagen „kann im Einzelfall“: Bei erfüllten Voraussetzungen ist das Ergebnis
  `imEinzelfallMoeglich`, nie eine Zusage. Die einstweilige Überprüfung des Antrags geht in die Eingabe `aussichtAufBewilligung`
  ein; die Kenntnisnahme nach Abs 2 ist eine Bescheinigung und wird nicht geprüft.
* **COVID-19.** Während der behördlichen Einschränkungen durften nach § 12 Abs 10 und § 22 Abs 14 auch bloß persönlich
  geeignete Personen herangezogen werden; ob das die Eingabe `personal` erfüllt, beurteilt der Anwender.
* **Zwei Jahre.** ‚Länger als zwei Jahre‘: Die Bewilligung erlischt nach dem Tag mit derselben Zahl zwei Jahre nach dem letzten
  Betriebstag (§ 902 Abs 2 ABGB); an diesem Tag besteht sie noch.
* **Mangel.** Die Eingaben unterscheiden nur Mängel, deren Behebung möglich ist (Abs 9), von den Entzugsgründen des Abs 10.

## Befunde

* Die Bewilligung erlischt bei Nichtbetrieb über zwei Jahre (§ 22 Abs 12, `erloschen`).

## Geltungsbeginn

Die Paragraphen gelten in dieser Fassung seit 1. 2. 2021 (RIS); frühere Fassungen wurden nicht gelesen: Davor `offen`. § 50
Abs 1: Bewilligungen nach dem Tiroler Jugendwohlfahrtsgesetz 2002 bleiben aufrecht.

## Nicht modelliert

* § 12 Abs 2, 3, 5, 6, 8 und 9 (räumliche Beschränkung, Auflagen, Änderungen, Verordnung, Leistungsvertrag, Förderung), Abs 10
  und 11 sowie § 22 Abs 14 (COVID-19-Regeln).
* Änderungen, Nachsicht und Leistungsverträge (§ 12 Abs 5 und 8, § 22 Abs 3, 6 und 13), Wohnformen (§§ 22a und 22b) sowie
  Untersagung und Erlöschen der Kenntnisnahme (§ 12a Abs 3 bis 5, § 22c Abs 3 bis 5): `AustrianLawLean.TKJHG.Untersagung`.
* § 22 Abs 2, 4, 5, 7, 8 und 11.
-/

-- Modultabelle: §§ 12, 12a, 22, 22c TKJHG | `tkjhg_einrichtung_ohne_voraussetzung`, `tkjhg_zwei_jahre_ruhend`

namespace AustrianLawLean.TKJHG.Einrichtungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Voraussetzungen der Bewilligung nach § 12 Abs 1 lit a bis d bzw. § 22 Abs 1 lit a bis d. -/
structure Antrag where
  /-- lit a: anerkanntes Konzept (bei § 22 auch Personalkonzept). -/
  konzept : Wertung
  /-- lit b: geeignetes und qualifiziertes Personal in ausreichender Zahl. -/
  personal : Wertung
  /-- lit c: geeignete Räume (bei § 12 nur im Fall stationärer Betreuung; die Versagungsprognose des § 12 Abs 4 ist eine eigene
  Eingabe). -/
  raeume : Wertung
  /-- lit d: wirtschaftliche Voraussetzungen. -/
  wirtschaft : Wertung
  /-- § 12: Die Betreuung ist stationär (bei § 22 stets erheblich). -/
  stationaer : Bool

/-- § 12 Abs 1 und 4: Ist die private Kinder- und Jugendhilfeeinrichtung zu bewilligen? Sie ist nach Abs 4 zu versagen, wenn eine
Voraussetzung fehlt, wenn aufgrund von Konzeption, Wirtschaft, räumlicher und personeller Ausstattung oder Qualifikation eine
ordnungsgemäße Besorgung der Aufgaben nicht zu erwarten ist (`ordnungsgemaessZuErwarten`, Wertung, für jede Betreuungsart) oder
die Einrichtung sonst kinder- und jugendhilferechtlichen Vorschriften widerspricht (`widersprichtSonst`). -/
def bewilligungPrivat (stichtag : Datum) (a : Antrag) (ordnungsgemaessZuErwarten widersprichtSonst : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else Wertung.und a.konzept (Wertung.und a.personal
    (Wertung.und (if a.stationaer then a.raeume else .ja) (Wertung.und a.wirtschaft
      (Wertung.und ordnungsgemaessZuErwarten (Wertung.nicht widersprichtSonst)))))

/-- § 22 Abs 1: Ist die sozialpädagogische Einrichtung zu bewilligen (außer betreutes und Innen- und Außenwohnen, §§ 22a, 22b)?
Fehlt eine Voraussetzung, gibt § 22 keine Grundlage (Lesart aus Abs 10 lit a). -/
def bewilligungSozialpaedagogisch (stichtag : Datum) (a : Antrag) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else Wertung.und a.konzept (Wertung.und a.personal (Wertung.und a.raeume a.wirtschaft))

/-- Ergebnis zur vorläufigen Inbetriebnahme. Die Bestimmung sagt nur „kann im Einzelfall“: Ein sicheres ‚ja‘ gibt es nicht. -/
inductive Vorlaeufig where
  /-- Eine Voraussetzung fehlt. -/
  | ausgeschlossen
  /-- Die Voraussetzungen liegen vor: Die vorläufige Inbetriebnahme ist im Einzelfall möglich (‚kann‘), nicht zugesagt. -/
  | imEinzelfallMoeglich
  /-- Ob die Voraussetzungen vorliegen, ist offen (auch: Stand vor dem 1. 2. 2021). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzungen als `Vorlaeufig`. -/
def ausVoraussetzungen : Wertung → Vorlaeufig
  | .ja => .imEinzelfallMoeglich
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- § 12a Abs 1: Kann die private Einrichtung vorläufig in Betrieb gehen (abgesehen von der Anzeige nach Abs 2)? Vorausgesetzt
sind ein dringender Betreuungsbedarf und eine einstweilige Überprüfung des Antrags, die eine begründete Aussicht auf die
Bewilligung ergeben hat (`aussichtAufBewilligung`); geeignete Räume verlangt § 12a „im Fall einer stationären Betreuung“. -/
def vorlaeufigPrivat (stichtag : Datum) (dringenderBedarf aussichtAufBewilligung raeumeGeeignet : Wertung) (stationaer : Bool) :
    Vorlaeufig :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else ausVoraussetzungen
    (Wertung.und dringenderBedarf (Wertung.und aussichtAufBewilligung (if stationaer then raeumeGeeignet else .ja)))

/-- § 22c Abs 1: Dasselbe für sozialpädagogische Einrichtungen; die für die Unterbringung vorgesehenen Räume müssen stets
geeignet sein. -/
def vorlaeufigSozialpaedagogisch (stichtag : Datum) (dringenderBedarf aussichtAufBewilligung raeumeGeeignet : Wertung) :
    Vorlaeufig :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else ausVoraussetzungen (Wertung.und dringenderBedarf (Wertung.und aussichtAufBewilligung raeumeGeeignet))

/-- § 12a Abs 2 und § 22c Abs 2: Ist die Anzeige am Tag `anzeige` rechtzeitig für die beabsichtigte Aufnahme des Betriebs am
Tag `stichtag`? Die vier Wochen werden zurückgerechnet (`Fristende.Fristfunktion.rueckwaerts`). -/
def anzeigeRechtzeitig (stichtag anzeige : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ || Datum.lt anzeige ⟨2000, 1, 1⟩ then .offen
  else (Fristende.Fristfunktion.rueckwaerts.ende (Fristende.argKalender .offen) (stichtag.toTag - 28)).rechtzeitig anzeige.toTag

/-- § 22 Abs 12: Ist die Bewilligung am Tag `stichtag` erloschen, weil die Einrichtung seit dem Tag `letzterBetrieb` länger als zwei
Jahre nicht betrieben wurde? `none` vor dem 1. 2. 2021. -/
def erloschen (stichtag letzterBetrieb : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then none else some (Datum.lt (Datum.plusJahre letzterBetrieb 2) stichtag)

/-- Folge eines behebbaren Mangels (§ 22 Abs 9). -/
inductive Mangelfolge where
  /-- Behebung in angemessener Frist auftragen. -/
  | behebungsauftrag
  /-- Zusätzlich den weiteren Betrieb bis zur Behebung untersagen. -/
  | behebungsauftragUndUntersagung
  /-- Ob die Gefährdung erheblich und unmittelbar ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 9: Folge eines festgestellten behebbaren Mangels. -/
def mangelfolge (stichtag : Datum) (erheblichUndUnmittelbar : Wertung) : Option Mangelfolge :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then none
  else some (match erheblichUndUnmittelbar with
    | .ja => .behebungsauftragUndUntersagung
    | .nein => .behebungsauftrag
    | .offen => .offen)

/-- Die Entzugsgründe des § 22 Abs 10. -/
structure Entzug where
  /-- lit a: wesentliche Anforderung der Verordnung (ohne Nachsicht) oder Bewilligungsvoraussetzung weggefallen. -/
  voraussetzungWeggefallen : Wertung
  /-- lit b: Aufsicht wiederholt nicht ermöglicht. -/
  aufsichtWiederholtVerhindert : Bool
  /-- lit c: gefährdenden Mangel nicht fristgerecht behoben. -/
  gefaehrlicherMangelNichtBehoben : Bool
  /-- lit d: anderen Mangel wiederholt nicht fristgerecht behoben. -/
  leichterMangelWiederholtNichtBehoben : Bool
  /-- lit e: unbehebbarer, erheblich und unmittelbar gefährdender Mangel. -/
  unbehebbarerGefaehrlicherMangel : Bool

/-- § 22 Abs 10 (für private Einrichtungen nach § 12 Abs 7 sinngemäß): Muss die Bewilligung entzogen werden? -/
def entzugPflicht (stichtag : Datum) (e : Entzug) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else Wertung.oder e.voraussetzungWeggefallen (Wertung.ofBool (e.aufsichtWiederholtVerhindert ||
    e.gefaehrlicherMangelNichtBehoben || e.leichterMangelWiederholtNichtBehoben || e.unbehebbarerGefaehrlicherMangel))

/-! ## Sätze und Beispiele -/

/-- Fehlen die wirtschaftlichen Voraussetzungen, ist weder die private noch die sozialpädagogische Einrichtung zu bewilligen. -/
theorem tkjhg_einrichtung_ohne_voraussetzung (stichtag : Datum) (h : Datum.lt stichtag ⟨2021, 2, 1⟩ = false) (a : Antrag)
    (hw : a.wirtschaft = .nein) (z s' : Wertung) :
    bewilligungPrivat stichtag a z s' = .nein ∧ bewilligungSozialpaedagogisch stichtag a = .nein := by
  obtain ⟨k, p, r, w, s⟩ := a
  subst hw
  constructor
  · cases k <;> cases p <;> cases r <;> cases s <;> cases z <;> cases s' <;> simp [bewilligungPrivat, h, Wertung.und]
  · cases k <;> cases p <;> cases r <;> simp [bewilligungSozialpaedagogisch, h, Wertung.und]

/-- Am Tag zwei Jahre nach dem letzten Betrieb besteht die Bewilligung noch, am Tag danach nicht mehr. -/
theorem tkjhg_zwei_jahre_ruhend :
    erloschen ⟨2025, 3, 1⟩ ⟨2023, 3, 1⟩ = some false ∧ erloschen ⟨2025, 3, 2⟩ ⟨2023, 3, 1⟩ = some true := by
  decide +kernel

example : erloschen ⟨2021, 1, 31⟩ ⟨2010, 1, 1⟩ = none ∧ erloschen ⟨2021, 2, 1⟩ ⟨2010, 1, 1⟩ = some true := by decide +kernel

/-- Aufnahme am Montag, 30. 3. 2026: 28 Tage davor ist Montag, der 2. 3. Aufnahme am Sonntag, 29. 3.: 28 Tage davor ist
Sonntag, der 1. 3.; bis Freitag, 27. 2., rechtzeitig, am Sonntag offen, ab Montag, 2. 3., verspätet. -/
example :
    anzeigeRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 3, 2⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 3, 3⟩ = .nein ∧
    anzeigeRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 2, 27⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 3, 1⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 3, 2⟩ = .nein ∧ anzeigeRechtzeitig ⟨2026, 3, 30⟩ ⟨1999, 1, 1⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2021, 1, 31⟩ ⟨2020, 1, 1⟩ = .offen := by decide +kernel

example :
    bewilligungPrivat ⟨2026, 1, 1⟩ ⟨.ja, .ja, .nein, .ja, false⟩ .ja .nein = .ja ∧
    bewilligungPrivat ⟨2026, 1, 1⟩ ⟨.ja, .ja, .nein, .ja, false⟩ .nein .nein = .nein ∧
    bewilligungPrivat ⟨2026, 1, 1⟩ ⟨.ja, .ja, .nein, .ja, false⟩ .offen .nein = .offen ∧
    bewilligungPrivat ⟨2026, 1, 1⟩ ⟨.ja, .ja, .nein, .ja, true⟩ .ja .nein = .nein ∧
    bewilligungSozialpaedagogisch ⟨2026, 1, 1⟩ ⟨.ja, .ja, .nein, .ja, false⟩ = .nein ∧
    bewilligungSozialpaedagogisch ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja, false⟩ = .ja ∧
    bewilligungPrivat ⟨2026, 1, 1⟩ ⟨.ja, .offen, .ja, .ja, true⟩ .ja .nein = .offen ∧
    bewilligungPrivat ⟨2021, 1, 31⟩ ⟨.ja, .ja, .ja, .ja, true⟩ .ja .nein = .offen ∧
    bewilligungPrivat ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja, true⟩ .ja .ja = .nein ∧
    vorlaeufigPrivat ⟨2026, 1, 1⟩ .ja .ja .nein false = .imEinzelfallMoeglich ∧
    vorlaeufigPrivat ⟨2026, 1, 1⟩ .ja .ja .nein true = .ausgeschlossen ∧
    vorlaeufigPrivat ⟨2026, 1, 1⟩ .nein .ja .ja true = .ausgeschlossen ∧
    vorlaeufigPrivat ⟨2026, 1, 1⟩ .ja .offen .ja true = .offen ∧
    vorlaeufigSozialpaedagogisch ⟨2026, 1, 1⟩ .ja .ja .nein = .ausgeschlossen ∧
    vorlaeufigSozialpaedagogisch ⟨2026, 1, 1⟩ .ja .ja .ja = .imEinzelfallMoeglich ∧
    vorlaeufigSozialpaedagogisch ⟨2021, 1, 31⟩ .ja .ja .ja = .offen ∧
    vorlaeufigSozialpaedagogisch ⟨2021, 2, 1⟩ .ja .ja .ja = .imEinzelfallMoeglich ∧
    vorlaeufigPrivat ⟨2021, 1, 31⟩ .ja .ja .ja true = .offen ∧
    vorlaeufigPrivat ⟨2021, 2, 1⟩ .ja .ja .ja true = .imEinzelfallMoeglich := by decide +kernel

example :
    mangelfolge ⟨2026, 1, 1⟩ .ja = some .behebungsauftragUndUntersagung ∧
    mangelfolge ⟨2026, 1, 1⟩ .nein = some .behebungsauftrag ∧ mangelfolge ⟨2026, 1, 1⟩ .offen = some .offen ∧
    mangelfolge ⟨2021, 1, 31⟩ .ja = none ∧
    entzugPflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false, true, false⟩ = .ja ∧
    entzugPflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false, false, false⟩ = .nein ∧
    entzugPflicht ⟨2026, 1, 1⟩ ⟨.nein, true, false, false, false⟩ = .ja ∧
    entzugPflicht ⟨2026, 1, 1⟩ ⟨.nein, false, true, false, false⟩ = .ja ∧
    entzugPflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false, false, true⟩ = .ja ∧
    entzugPflicht ⟨2026, 1, 1⟩ ⟨.ja, false, false, false, false⟩ = .ja ∧
    entzugPflicht ⟨2021, 1, 31⟩ ⟨.ja, false, false, false, false⟩ = .offen := by decide +kernel

end AustrianLawLean.TKJHG.Einrichtungen
