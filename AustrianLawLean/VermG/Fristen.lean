import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vermessungsgesetz: Fristen und Verjährung (§ 5 Abs 1 und 3, § 29 Abs 1 Z 3, § 37 Abs 1 Z 2, § 39 Abs 1 und 3 Z 2, § 51 Abs 3)

Fassung: RIS, Vermessungsgesetz (VermG, Gesetzesnummer 10011400, BGBl. Nr. 306/1968), geltende Fassung am 31. Dezember 2026.
Dokumentnummern je Paragraph: § 5 `NOR12147432` (seit 1. Jänner 1969, unverändert), § 18a `NOR40181955` (seit 1. November 2016),
§ 29 `NOR12147458` (seit 1. Juli 1975), § 37 `NOR40182002` (seit 31. März 2017), § 39 `NOR40182124` (seit 1. November 2016),
§ 51 `NOR40150008` (seit 1. Jänner 2014). Die Fassungen vor diesen Tagen sind nicht verglichen: Die Funktionen geben dort `offen`.

Die Fristen rechnen mit `Grundlagen/Fristende.lean` (die Regel für freie Tage ist ein Parameter, weil der Wortlaut sie nicht nennt)
und mit `Grundlagen/Datum.lean` (Monate und Jahre mit Klemmregel: fehlt der Tag im Zielmonat, gilt der letzte des Monats). Rechnerisch
gerechnete Tage vor dem Jahr 2000 sind nicht verlässlich; solche Eingaben geben `offen`.

Zitate (wörtlich):

* **§ 5 Abs 1 Satz 1 VermG:** „binnen einer Fallfrist von einem Jahr Schadloshaltung gemäß § 1323 des allgemeinen bürgerlichen
  Gesetzbuches zu begehren.“ Der Anspruch besteht nach Satz 1 nur, wenn Vermessungszeichen auf Dauer errichtet oder Bäume, Sträucher
  oder sonstige Pflanzen beseitigt oder gestutzt werden; diesen Tatbestand rechnet das Modul nicht, er ist Voraussetzung der Frage.
* **§ 5 Abs 3 Satz 1 VermG:** „binnen drei Monaten nach Zustellung des Bescheides der Bezirksverwaltungsbehörde einen Antrag auf
  Festsetzung der Entschädigung bei dem nach der Lage des Grundstückes zuständigen Bezirksgericht einzubringen“
* **§ 29 Abs 1 Z 3 VermG:** „den Beginn und die Dauer des Richtigstellungsverfahrens, welche mindestens sechs Wochen zu betragen hat.“
* **§ 37 Abs. 1 Z 2 VermG:** „sofern die Vermessung länger als zwei Jahre zurückliegt, eine Erklärung, dass der dargestellte
  Grenzverlauf mit dem Naturstand übereinstimmt“
* **§ 39 Abs 1 VermG:** „die innerhalb von 18 Monaten vor dem Einlangen des Antrages auf Verbücherung beim Grundbuchsgericht erteilt
  worden ist.“
* **§ 39 Abs 3 Z 2 VermG:** „eine Erklärung gemäß § 37 Abs. 1 Z 2 zum Zeitpunkt des Einlangens des Antrages beim Vermessungsamt nicht
  älter als drei Monate ist“
* **§ 51 Abs 3 VermG:** „Die Verjährungsfrist beträgt drei Jahre, die Frist, nach deren Ablauf im Verwaltungsstrafverfahren ein
  Straferkenntnis nicht mehr gefällt und eine Strafe nicht mehr vollstreckt werden darf, fünf Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Fallfrist (§ 5 Abs 1).** Der Wortlaut sagt nicht, von wann die Jahresfrist läuft (von der Maßnahme, von der Kenntnis). Das Modul
  nimmt den Tag der Maßnahme als Eingabe `beginn`. Der Tag der Maßnahme zählt nicht mit, das Ende ist der gleich bezeichnete Tag
  ein Jahr später (Zählweise wie § 32 Abs 2 AVG, Lesart). Ob eine Fallfrist des Zivilrechts ein Samstag, Sonntag oder Feiertag
  verschiebt, sagt der Wortlaut nicht: die Regel ist ein Parameter (`Regel.zivilrecht` ist die Voreinstellung der Grundlagen).
  Ob der Tatbestand des Satzes 1 erfüllt ist (Errichtung auf Dauer; die Entfernung eines Zeichens ist nicht genannt), ist nicht Teil der Funktion.
* **Antrag an das Bezirksgericht (§ 5 Abs 3).** Die Frist läuft ab der Zustellung des Bescheides; die Verschiebung hängt von der
  Verfahrensordnung des Gerichts ab, die das Modul nicht liest. Auch hier ist die Regel ein Parameter.
* **Zählung der Monate und Jahre.** Der Wortlaut nennt keine Zählweise. Das Modul rechnet wie der Monatsfrist des Zivilrechts:
  der gleich bezeichnete Tag im Zielmonat, sonst der letzte des Monats (`Datum.plusMonate`, `Datum.plusJahre`).
* **Alter „innerhalb von … Monaten“ und „nicht älter als … Monate“ (§ 39).** Der Wortlaut sagt nicht, ob das Alter vom Einlangen
  zurück oder ab dem Datum vorwärts zu rechnen ist. Das Modul rechnet beide Wege. Ergeben sie dasselbe, steht das Ergebnis fest;
  sonst ist es `offen` (das ist der Fall am Monatsende, wenn der Klemmtag verschieden fällt). Am Grenztag selbst gilt die Lesart,
  dass „innerhalb“ und „nicht älter“ den Grenztag einschließen. Eine Verschiebung am freien Tag rechnet das Modul hier nicht: es gibt
  keine Handlung, die am Grenztag hängt.
* **Bezugstag bei § 37 Abs 1 Z 2.** „länger als zwei Jahre zurückliegt“ nennt keinen Bezugstag. Das Modul nimmt die Ausfertigung des Plans,
  denn die Erklärung muss in dem Plan stehen, der eingereicht wird (Lesart); das Einlangen oder die Einbringung wären andere Lesarten.
* **Erkenntnisfrist (§ 51 Abs 3).** Der Wortlaut nennt den Beginn nicht; das Modul nimmt den Tag als Eingabe `beginn` (Lesart: der Tag
  der Tat; das Verhalten ist an diesem Tag abgeschlossen und ein zum Tatbestand gehörender Erfolg eingetreten, vgl. § 31 Abs 1 Satz 2
  VStG). Das Ende ist der gleich bezeichnete Tag fünf Jahre später (Lesart wie oben). § 31 Abs 2 VStG rechnet bestimmte Zeiten nicht in
  die Verjährungsfrist ein (etwa ein Strafverfahren bei Gericht, eine Aussetzung, ein Verfahren vor VwGH, VfGH oder EuGH). Ob das auch für
  die fünf Jahre des VermG gilt, sagt der Wortlaut nicht: Das Modul antwortet nach den fünf Jahren nur dann `nein`, wenn feststeht, dass es
  keine solche Zeit gab; sonst `offen`.
* **§ 51 Abs 3 neben § 31 VStG.** Die drei Jahre des § 51 Abs 3 entsprechen der Verjährungsfrist des § 31 Abs 2 VStG. Ob sie als
  Sonderregel auch die Jahresfrist für die Verfolgungshandlung (§ 31 Abs 1 VStG) verdrängen oder ob diese daneben gilt, ist offen: Für
  beide Lesarten fehlt ein Beleg. Vor dem Ende der fünf Jahre gibt das Modul deshalb nur `offen`.
* **COVID-19-Hemmung 2020.** Berührt ein Zeitraum die Zeit vom 22. März bis 30. April 2020, gibt das Modul statt einer Antwort, die an der
  Hemmung hängen könnte, `offen`; die Hemmung ist nicht als Rechnung gebaut. Bei den Altersgrenzen des § 39 betrifft das nur das `nein`.

## Geltungsbeginn

Die Fallfrist des § 5 Abs 1 gilt in dieser Fassung seit 1. Jänner 1969. Die Fassungen von § 29, § 37, § 39 und § 51, die vor den oben
genannten Tagen galten, sind nicht verglichen: Eine Eingabe davor gibt `offen`. § 37 Abs 1 Z 2 in der Fassung BGBl. I Nr. 51/2016 gilt
schon seit 1. November 2016 (§ 57 Abs 12); das Modul gibt für Ausfertigungen bis 30. März 2017 trotzdem `offen`, weil die frühere Fassung
des Paragraphen nicht verglichen ist. Vor dem Jahr 2000 gibt jede Funktion mit einem Datum
dieses Moduls `offen`, weil die Tageszahl dort nicht verlässlich rechnet. `richtigstellungDauerOk` hat kein Datum: es prüft nur eine Dauer
in Tagen, die eine Verordnung nennt, und seine Geltung folgt aus der Verordnung.

## Nicht modelliert

* § 5 Abs 2 und 4: Entscheidung der Bezirksverwaltungsbehörde und Außerkrafttreten des Bescheides bei Anrufung des Gerichts (Verfahren).
* § 5 Abs 3 Satz 2 und § 5 Abs 4 Satz 2: Rechtsmittel gibt es nicht; Zustimmung des Antraggegners zur Zurückziehung (Verfahren).
* § 18a Abs 4: „Das Vermessungsamt hat die Grenzverhandlungen gemäß Abs. 2 innerhalb von sechs Monaten nach Antragstellung
  durchzuführen.“ Das ist eine Ordnungsvorschrift ohne genannte Rechtsfolge; sie begründet keine Frist für eine Partei und wird nicht gerechnet.
* § 29 Abs 1 Z 1 und 2 sowie Abs 2 bis 4: Inhalt der Verordnung, Kundmachung, Eintragungssperre ab dem Richtigstellungsverfahren.
* § 37 Abs 1 Z 1, 3 bis 6 und Abs 2, 3: übrige Plan-Angaben, Pläne mit Grundstücken einer neuen Flureinteilung, Verordnungsermächtigung.
* § 39 Abs 2, 3 Z 1 und 3, Abs 4 und 5: Form der Einbringung, Voraussetzungen der Bescheinigung nach Plan und Kataster, Inhalt der
  Bescheinigung, Geschäftsregister.
* § 51 Abs 1, 2 und 4: Tatbestand der Verwaltungsübertretung, Wiederherstellungskosten, Beschwerde.
* § 37 Abs 2 bei § 37 Abs 1 Z 2: `naturstandErklaerungNoetig` setzt voraus, dass es kein Plan ist, der nur durch eine neue Flureinteilung
  untergegangene Grundstücke enthält.
* § 51 Abs 3, erster Teil, und § 31 VStG (Verfolgungshandlung binnen eines Jahres, Verjährung nach drei Jahren, Hemmungen nach Abs 2):
  nicht gerechnet, siehe Lesarten. Die Wirkung dieser Regeln neben dem VermG ist offen.
* § 51 Abs 3, Vollstreckung: die Frist, nach der die Strafe nicht mehr vollstreckt werden darf, ist im Wortlaut an dieselbe Fünf-Jahres-Frist
  geknüpft; ob sie mit der Tat oder dem Rechtskraftbescheid beginnt, sagt der Wortlaut nicht, daher keine eigene Funktion.

## Rechtsprechung

Abgerufen am 31. Dezember 2026 im RIS (Suchworte ‚Vermessungszeichen‘, ‚Vermessungsgesetz Fallfrist‘, ‚Planbescheinigung‘, ‚Naturstand‘,
‚Vermessungsgesetz Verjährung‘):

* § 5 Abs 1 (Fallfrist): keine Entscheidung zur Fallfrist des VermG gefunden. Die Treffer zu „Vermessungszeichen“ betreffen § 51 Abs 1
  oder andere Materien.
* § 39 Abs 1 und Abs 3 Z 2: VwGH Ro 2016/06/0015 (29. 11. 2018) zitiert den Wortlaut mit 18 Monaten und drei Monaten; eine eigene
  Auslegung dieser Fristen steht dort nicht. Kein Rechtssatz über die Zählweise oder über den Grenztag gefunden.
* § 37 Abs 1 Z 2: OGH 3 Ob 143/97v (30. 3. 1999) zitiert den Wortlaut. Keine Auslegung des Bezugstags.
* § 51 Abs 3: keine Entscheidung gefunden, die die Fristen dieses Absatzes zitiert. VwGH 1999 (JWT_1997060207_19990121X00) zitiert
  § 51 Abs 1 im Wortlaut.
* § 31 VStG (Verfolgungshandlung, Verjährung nach drei Jahren): Wortlaut in den Fassungen 2013 und 2026 gleich; keine Auslegung abgefragt.

Ergebnis: Kein Rechtsprechungssatz, der über den Gesetzeswortlaut hinausgeht. Die Zitate bestätigen den Wortlaut und stehen daher nur
als Quelle hier, nicht als Rechtsprechungssatz im Modell. Die Lesarten oben sind ungeklärt.

Keine Rechtsauskunft. Siehe README.

-/
-- Modultabelle: § 5 Abs 1 und 3, § 29 Abs 1 Z 3, § 37 Abs 1 Z 2, § 39 Abs 1 und 3 Z 2, § 51 Abs 3 VermG (Fristen) | `fallfristRechtzeitig`, `festsetzungsantragRechtzeitig`, `richtigstellungDauerOk`, `naturstandErklaerungNoetig`, `bescheinigungRechtzeitig`, `erklaerungAktuell`, `erkenntnisRechtzeitig`

namespace AustrianLawLean.VermG.Fristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-- Vor dem Jahr 2000 rechnet die Tageszahl nicht verlässlich (Grundlagen): solche Eingaben sind `offen`. -/
def vorJahr2000 (d : Datum) : Bool := Datum.lt d ⟨2000, 1, 1⟩

/-- Ein Datum `n` Monate zurück, mit derselben Klemmregel wie `Datum.plusMonate`: fehlt der Tag im Zielmonat, gilt dessen letzter Tag.
    Gegenstück zu `Datum.plusMonate`, gebraucht für „innerhalb von … Monaten vor dem Einlangen“. -/
def minusMonate (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- Berührt der Zeitraum `a` bis `b` die Hemmung der COVID-19-Gesetze (22. März bis 30. April 2020)? Dann rechnet das Modul nicht (`offen`);
    die Verlängerung ist nicht als Rechnung gebaut (siehe Kopf). -/
def beruehrtFruehjahr2020 (a b : Datum) : Bool :=
  Datum.le a ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ b

/-- Ist eine Handlung am Tag `tag` rechtzeitig, wenn die Frist rechnerisch am Tag `rechnerisch` endet und die Regel `r` das Ende für freie
    Tage verschiebt? Der Kalender ist der Voreinstellung der Grundlagen (Karfreitag als offene Wertung). -/
def rechtzeitig (r : Regel) (rechnerisch tag : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.Fristende.Ende.rechtzeitig (r.ende (argKalender .offen) rechnerisch.toTag) tag.toTag

/-- § 5 Abs 1 Satz 1 VermG: das rechnerische Ende der Fallfrist von einem Jahr ab dem Tag `beginn` (Lesart, siehe Kopf).
    Nur über `fallfristRechtzeitig` verwenden: die Funktion selbst prüft kein Datum. -/
def fallfristRechnerisch (beginn : Datum) : Datum := beginn.plusJahre 1

/-- § 5 Abs 1 Satz 1 VermG: Ist das Begehren nach Schadloshaltung am Tag `begehren` rechtzeitig? Ein Datum vor dem Jahr 2000 oder eine Frist,
    die die COVID-19-Hemmung berührt, gibt `offen`. Die Regel für freie Tage ist ein Parameter (Kopf, „Lesarten“). Der Tatbestand des
    Satzes 1 (Errichtung auf Dauer, Pflanzen) ist nicht Teil der Funktion. `begehren` ist der Tag, der nach dem anwendbaren Recht zählt
    (bei Postaufgabe entscheidet das Modul nicht, ob der Aufgabe- oder der Zugangstag zählt). Ein Begehren vor dem Tag `beginn` ist `offen`.
    @key 10011400/p5/abs1
    @nicht-modelliert 10011400/p5/abs2: Entscheidung der Bezirksverwaltungsbehörde über das Begehren, Verfahren
    @nicht-modelliert 10011400/p5/abs4: Außerkrafttreten des Bescheides bei Anrufung des Bezirksgerichts, Verfahren -/
def fallfristRechtzeitig (r : Regel) (beginn begehren : Datum) : Wertung :=
  if vorJahr2000 beginn || beruehrtFruehjahr2020 beginn (fallfristRechnerisch beginn) || Datum.lt begehren beginn then .offen
  else rechtzeitig r (fallfristRechnerisch beginn) begehren

/-- § 5 Abs 3 Satz 1 VermG: Ist der Antrag auf Festsetzung der Entschädigung am Tag `einbringung` rechtzeitig, wenn der Bescheid am Tag
    `zustellung` zugestellt wurde? Drei Monate ab der Zustellung (Lesart: der Tag der Zustellung zählt nicht mit). Vor 2000 und bei
    COVID-Berührung `offen`, ebenso ein Antrag vor der Zustellung. `einbringung` ist der Tag, der nach dem anwendbaren Recht zählt
    (Postlauf, § 89 GOG, nicht modelliert).
    @key 10011400/p5/abs3
    @nicht-modelliert 10011400/p18a/abs1: Ermittlungsverfahren zu fehlenden Zustimmungen bei Grenzverfahren, Verfahren der Behörde
    @nicht-modelliert 10011400/p18a/abs2: Ladung zur Grenzverhandlung und Einverständnis des Antragstellers, Verfahren
    @nicht-modelliert 10011400/p18a/abs3: Niederschrift, Plan und Koordinaten für die Überarbeitung, keine Frist
    @nicht-modelliert 10011400/p18a/abs4: Ordnungsvorschrift „innerhalb von sechs Monaten“ ohne genannte Rechtsfolge, keine Frist (Kopf)
    @nicht-modelliert 10011400/p18a/abs5: Zurückweisung des Umwandlungsantrags ohne Einverständnis, Verfahren -/
def festsetzungsantragRechtzeitig (r : Regel) (zustellung einbringung : Datum) : Wertung :=
  if vorJahr2000 zustellung || beruehrtFruehjahr2020 zustellung (zustellung.plusMonate 3) || Datum.lt einbringung zustellung then .offen
  else rechtzeitig r (zustellung.plusMonate 3) einbringung

/-- § 29 Abs 1 Z 3 VermG: Die Dauer des Richtigstellungsverfahrens „welche mindestens sechs Wochen zu betragen hat“, gemessen in Tagen.
    Das ist der Inhalt einer Verordnung, keine Frist einer Partei; `tage` ist die Dauer, die die Verordnung nennt.
    @key 10011400/p29/abs1/z3
    @nicht-modelliert 10011400/p29/abs1/satz1: Einleitung zum Inhalt der Verordnung
    @nicht-modelliert 10011400/p29/abs1/z1: Bezeichnung der Katastralgemeinde, Inhalt der Verordnung ohne Rechtsfolge für Betroffene
    @nicht-modelliert 10011400/p29/abs1/z2: Ort der Einsicht, Inhalt der Verordnung ohne eigene Zahl
    @nicht-modelliert 10011400/p29/abs2: Kundmachung im Amtsblatt, Inkrafttreten am Tag nach der Verlautbarung, keine Frist
    @nicht-modelliert 10011400/p29/abs3: Verständigung der Gemeinde und der Kammern vom Inkrafttreten, keine Frist
    @nicht-modelliert 10011400/p29/abs4: Eintragungen nur noch im Entwurf ab dem Beginn des Richtigstellungsverfahrens, keine Frist -/
def richtigstellungDauerOk (tage : Nat) : Bool := decide (42 ≤ tage)

/-- § 37 Abs 1 Z 2 VermG: Muss der Plan eine Erklärung zum Naturstand enthalten? Ja, wenn die Vermessung länger als zwei Jahre zurückliegt, also
    wenn die Planausfertigung nach dem Tag liegt, der zwei Jahre nach der Vermessung gleich bezeichnet ist (der Grenztag zählt nicht;
    Bezugstag ist die Ausfertigung, Lesart). Vorausgesetzt ist, dass es kein Plan nach § 37 Abs 2 (nur durch neue Flureinteilung
    untergegangene Grundstücke) ist. Vor dem 31. März 2017 (Fassung) `offen`.
    @key 10011400/p37/abs1/z2
    @nicht-modelliert 10011400/p37/abs1/satz1: Einleitung zum Inhalt der Pläne
    @nicht-modelliert 10011400/p37/abs1/z1: Datum der Vermessung und Ausfertigung, Angabe im Plan; die Zeitspanne wird aus beiden gerechnet
    @nicht-modelliert 10011400/p37/abs1/z3: Art der Kennzeichnung der Grenzen, Planangabe ohne Frist
    @nicht-modelliert 10011400/p37/abs1/z4: Gegenüberstellung des Katasterstandes, Planangabe
    @nicht-modelliert 10011400/p37/abs1/z5: vermessungstechnische Angaben, Planangabe
    @nicht-modelliert 10011400/p37/abs1/z6: elektronische Signatur, Formerfordernis
    @nicht-modelliert 10011400/p37/abs2: Pläne nur mit Grundstücken einer neuen Flureinteilung: keine Frist, nur Angaben entfallen
    @nicht-modelliert 10011400/p37/abs3: Verordnungsermächtigung für Angaben, Formate und Protokoll -/
def naturstandErklaerungNoetig (vermessung ausfertigung : Datum) : Wertung :=
  if Datum.lt ausfertigung ⟨2017, 3, 31⟩ || vorJahr2000 vermessung then .offen
  else Wertung.ofBool (Datum.lt (vermessung.plusJahre 2) ausfertigung)

/-- Ein Alter ‚innerhalb von n Monaten vor‘ oder ‚nicht älter als n Monate‘: der Abstand zwischen `datum` und `einlangen`, auf zwei
    Wegen gerechnet (zurück von `einlangen` um `n` Monate; vorwärts von `datum` um `n` Monate). Stimmen beide überein, steht das Ergebnis
    fest, sonst ist es `offen` (Lesart, Kopf). Der Grenztag zählt mit. -/
def hoechstensMonateAlt (n : Nat) (datum einlangen : Datum) : Wertung :=
  let zurueck := Wertung.ofBool (Datum.le (minusMonate einlangen n) datum)
  let vorwaerts := Wertung.ofBool (Datum.le einlangen (datum.plusMonate n))
  if zurueck = vorwaerts then zurueck else .offen

/-- Ein `nein` zur Altersgrenze wird `offen`, wenn der Zeitraum `a` bis `b` das Frühjahr 2020 berührt (Kopf, ‚COVID-19-Hemmung‘). -/
def offenBeiFruehjahr2020 (a b : Datum) (w : Wertung) : Wertung :=
  if w = .nein && beruehrtFruehjahr2020 a b then .offen else w

/-- § 39 Abs 1 VermG: Ist die Bescheinigung des Vermessungsamtes, die am Tag `erteilt` erteilt wurde, für einen Antrag am Tag `einlangen`
    innerhalb von 18 Monaten vor dem Einlangen erteilt? Erteilt nicht nach dem Einlangen und innerhalb des Alters (Lesart, Kopf).
    Vor dem 1. November 2016 (Fassung) `offen`.
    @key 10011400/p39/abs1
    @nicht-modelliert 10011400/p39/abs2: Einbringung automationsunterstützt mit Zeitstempel, Form
    @nicht-modelliert 10011400/p39/abs4: Inhalt der Bescheinigung (Grundstücksnummern, Bedingung), keine Frist
    @nicht-modelliert 10011400/p39/abs5: Geschäftsregister und Übermittlung an das Grundbuch, keine Frist -/
def bescheinigungRechtzeitig (erteilt einlangen : Datum) : Wertung :=
  if Datum.lt einlangen ⟨2016, 11, 1⟩ || vorJahr2000 einlangen then .offen
  else offenBeiFruehjahr2020 erteilt einlangen
    (Wertung.und (hoechstensMonateAlt 18 erteilt einlangen) (Wertung.ofBool (Datum.le erteilt einlangen)))

/-- § 39 Abs 3 Z 2 VermG: Ist die Erklärung nach § 37 Abs 1 Z 2, datiert am Tag `erklaerung`, zum Zeitpunkt des Einlangens am Tag `einlangen`
    nicht älter als drei Monate? Vor dem 1. November 2016 (Fassung) `offen`.
    @key 10011400/p39/abs3/z2
    @nicht-modelliert 10011400/p39/abs3/satz1: Einleitung; die Bescheinigung ist zu erteilen, wenn Z 1 bis 3 erfüllt sind (Z 2 gerechnet)
    @nicht-modelliert 10011400/p39/abs3/z1: Übereinstimmung des Plans mit § 37 und der Verordnung, Prüfung des Vermessungsamts
    @nicht-modelliert 10011400/p39/abs3/z3: Aufbau auf dem Kataster und Durchführbarkeit, Prüfung des Vermessungsamts -/
def erklaerungAktuell (erklaerung einlangen : Datum) : Wertung :=
  if Datum.lt einlangen ⟨2016, 11, 1⟩ || vorJahr2000 einlangen then .offen
  else offenBeiFruehjahr2020 erklaerung einlangen
    (Wertung.und (hoechstensMonateAlt 3 erklaerung einlangen) (Wertung.ofBool (Datum.le erklaerung einlangen)))

/-- § 51 Abs 3 VermG, zweiter Teil: Ein Straferkenntnis darf nach dem Ende der Frist von fünf Jahren, gezählt ab `beginn` (Lesart: der Tag
    der Tat; das Ende ist der gleich bezeichnete Tag fünf Jahre später), nicht mehr gefällt werden. Die Antwort ist nur dann `nein`, wenn
    feststeht, dass keine nach § 31 Abs 2 VStG nicht einzurechnende Zeit angefallen ist (`nichtEingerechneteZeit = .nein`). Sonst `offen`,
    ebenso bis zum Ende der fünf Jahre, weil § 31 VStG nicht gerechnet ist (Kopf). Berührt der Zeitraum die COVID-19-Hemmung
    oder liegt der Beginn vor dem 1. Jänner 2014 (Fassung), `offen`.
    @key 10011400/p51/abs3
    @nicht-modelliert 10011400/p51/abs1: Tatbestand der Verwaltungsübertretung, keine Frist
    @nicht-modelliert 10011400/p51/abs2: Kosten der Wiederherstellung im Straferkenntnis, keine Frist
    @nicht-modelliert 10011400/p51/abs4: Beschwerde des Bundesamts an das Verwaltungsgericht, keine Frist -/
def erkenntnisRechtzeitig (nichtEingerechneteZeit : Wertung) (beginn erkenntnis : Datum) : Wertung :=
  if Datum.lt beginn ⟨2014, 1, 1⟩ || vorJahr2000 beginn || beruehrtFruehjahr2020 beginn (beginn.plusJahre 5) then .offen
  else if Datum.le erkenntnis (beginn.plusJahre 5) then .offen
  else match nichtEingerechneteZeit with
    | .nein => .nein
    | _ => .offen

/-! ## Beispiele und Sätze -/

-- Eine Maßnahme am 15. März 2025: Das Begehren am 15. März 2026 ist noch rechtzeitig (der Grenztag zählt), am 16. März nicht.
example : fallfristRechtzeitig Regel.keine ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .ja := by decide
example : fallfristRechtzeitig Regel.keine ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ = .nein := by decide

-- Die Fallfrist endet am Sonntag 14. Juni 2026: Die Regel des Zivilrechts (Art 5 EuFrÜb) verschiebt sie auf Montag 15. Juni; ohne Verschiebung
-- ist das Begehren am 15. Juni zu spät. Hier wird die Wahl der Regel sichtbar.
example : fallfristRechtzeitig Regel.zivilrecht ⟨2025, 6, 14⟩ ⟨2026, 6, 15⟩ = .ja := by decide
example : fallfristRechtzeitig Regel.keine ⟨2025, 6, 14⟩ ⟨2026, 6, 15⟩ = .nein := by decide

-- Vor dem Jahr 2000 gibt die Fallfrist `offen`, auch wenn das Begehren weit danach läge (Grenze der Tageszahl).
example : fallfristRechtzeitig Regel.keine ⟨1999, 12, 31⟩ ⟨2010, 1, 1⟩ = .offen := by decide

-- Ein Begehren vor der Maßnahme ist kein rechtzeitiges Begehren, sondern `offen`.
example : fallfristRechtzeitig Regel.keine ⟨2025, 3, 15⟩ ⟨2025, 3, 14⟩ = .offen := by decide
example : festsetzungsantragRechtzeitig Regel.keine ⟨2025, 3, 1⟩ ⟨2025, 2, 28⟩ = .offen := by decide
-- § 39 im Frühjahr 2020: ein sonst zu altes Datum bleibt `offen`.
example : erklaerungAktuell ⟨2020, 1, 2⟩ ⟨2020, 5, 4⟩ = .offen := by decide

-- COVID-19-Hemmung: eine Frist vom 1. Juni 2019 bis 1. Juni 2020 (Begehren am 1. Mai 2020) berührt den Zeitraum 22. März bis 30. April 2020, also `offen`.
example : fallfristRechtzeitig Regel.keine ⟨2019, 6, 1⟩ ⟨2020, 5, 1⟩ = .offen := by decide

-- Antrag an das Bezirksgericht: drei Monate ab 1. März 2025 enden am 1. Juni 2025.
example : festsetzungsantragRechtzeitig Regel.keine ⟨2025, 3, 1⟩ ⟨2025, 6, 1⟩ = .ja := by decide
example : festsetzungsantragRechtzeitig Regel.keine ⟨2025, 3, 1⟩ ⟨2025, 6, 2⟩ = .nein := by decide

-- Richtigstellungsverfahren: 41 Tage sind zu wenig, 42 Tage (sechs Wochen) genügen. Die Grenze ist scharf (§ 29 Abs 1 Z 3).
theorem richtigstellung_sechs_wochen_grenze :
    richtigstellungDauerOk 41 = false ∧ richtigstellungDauerOk 42 = true := by decide

-- Erklärung zum Naturstand: Liegt die Vermessung genau zwei Jahre zurück, ist keine Erklärung nötig; ein Tag später schon.
example : naturstandErklaerungNoetig ⟨2023, 5, 10⟩ ⟨2025, 5, 10⟩ = .nein := by decide
example : naturstandErklaerungNoetig ⟨2023, 5, 10⟩ ⟨2025, 5, 11⟩ = .ja := by decide

-- Bescheinigung: Einlangen am 31. August 2028. Der Grenztag ist der 28. Februar 2027 (Klemmregel). Erteilt am 1. März 2027 ist sie
-- rechtzeitig; am 25. Februar nicht. Am 28. Februar gehen die beiden Wege des Alters auseinander, also `offen`.
example : bescheinigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = .ja := by decide
example : bescheinigungRechtzeitig ⟨2027, 2, 25⟩ ⟨2028, 8, 31⟩ = .nein := by decide
example : bescheinigungRechtzeitig ⟨2027, 2, 28⟩ ⟨2028, 8, 31⟩ = .offen := by decide

-- Erklärung (§ 39 Abs 3 Z 2): drei Monate vor dem Einlangen am 30. Juni 2027 ist der 30. März 2027; dieser Tag ist noch aktuell, der
-- 29. März nicht mehr.
example : erklaerungAktuell ⟨2027, 3, 30⟩ ⟨2027, 6, 30⟩ = .ja := by decide
example : erklaerungAktuell ⟨2027, 3, 29⟩ ⟨2027, 6, 30⟩ = .nein := by decide
-- Am Monatsende gehen die Wege auseinander: Erklärung 28. Februar 2027, Einlangen 31. Mai 2027 gibt `offen`.
example : erklaerungAktuell ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ = .offen := by decide

-- Straferkenntnis: Tat am 1. Juli 2024. Am 2. Juli 2029 ist es nach den fünf Jahren sicher nicht mehr zulässig (`nein`); bis dahin
-- bleibt es `offen`, weil § 31 VStG nicht gerechnet ist (Kopf).
example : erkenntnisRechtzeitig .nein ⟨2024, 7, 1⟩ ⟨2027, 7, 2⟩ = .offen := by decide
example : erkenntnisRechtzeitig .nein ⟨2024, 7, 1⟩ ⟨2029, 7, 1⟩ = .offen := by decide
example : erkenntnisRechtzeitig .nein ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by decide
-- Gab es ein Verfahren vor dem VwGH (oder ist das unbekannt), steht auch nach fünf Jahren nichts fest.
example : erkenntnisRechtzeitig .ja ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .offen := by decide
example : erkenntnisRechtzeitig .offen ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .offen := by decide

-- Nicht-Leerheit der Fallfrist-Wertungen: auch `ja` kommt bei der Fallfrist vor (siehe oben beide Ausgänge).
example : fallfristRechtzeitig Regel.keine ⟨2025, 3, 15⟩ ⟨2025, 4, 1⟩ = .ja := by decide

end AustrianLawLean.VermG.Fristen
