import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen
import AustrianLawLean.GBG.Loeschungsklage
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Rekurs gegen Grundbuchsbeschlüsse: Form, Frist, Vorlage (GBG §§ 122 bis 124)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 122 (`NOR40105962`), § 123 (`NOR12025638`), § 124 (`NOR40047038`).

Zitate:
* **§ 122 GBG:**
  * § 122 Abs 1 Satz 1: „Gegen Grundbuchsbeschlüsse ist nur das Rechtsmittel des Rekurses zulässig.“
  * § 122 Abs 1 Satz 2: „Die Abänderung (§§ 72 bis 77 AußStrG) eines Beschlusses, mit dem über ein Grundbuchsgesuch entschieden worden ist, kann nicht beantragt werden.“
  * § 122 Abs 2: „Im Rekurs dürfen weder neue Angaben gemacht noch dürfen ihm neue Urkunden beigelegt werden.“
  * § 122 Abs 3: „Der Rekurs ist stets in erster Instanz anzubringen.“
  * § 122 Abs 4: „Einem schriftlichen Rekurs sind die zur Verständigung der Beteiligten erforderlichen Halbschriften beizulegen.“
  * § 122 Abs 5: „Ein unmittelbar bei der zweiten oder dritten Instanz überreichter Rekurs ist zurückzuweisen.“
  * § 122 Abs 6: „Beschwerden über Verzögerungen können unmittelbar bei den höheren Gerichten angebracht werden.“
* **§ 123 GBG:**
  * § 123 Abs 1: „Die Rekursfrist beträgt bei Zustellungen im Inland 30 Tage, bei Zustellungen im europäischen Ausland, mit Ausnahme von Island und den Färöern, 60 Tage, bei Zustellungen im außereuropäischen Auslande sowie in Island und den Färöern 90 Tage (§ 81).“
  * § 123 Abs 2: „Ein verspäteter Rekurs ist von der ersten Instanz sogleich zurückzuweisen, wenn auch die in das Grundbuch eingetragene Anmerkung des abschlägigen Beschlusses noch nicht gelöscht sein sollte.“
* **§ 124 GBG:**
  * § 124 Satz 1: „Ein rechtzeitig angebrachter Rekurs ist unter Anschluß der zur Entscheidung erforderlichen Akten der zweiten Instanz zur eigenen Entscheidung oder, wenn der Rekurs gegen eine Erledigung der zweiten Instanz gerichtet sein sollte, zur Beförderung an die dritte Instanz vorzulegen.“
  * § 124 Satz 2: „Hievon sind die Personen, denen der angefochtene Beschluß zugestellt worden ist, zu verständigen.“
  * § 124 Satz 3: „Eine Verständigung des Rekurrenten ist nicht erforderlich.“
  * § 124 Satz 4: „Eine Rekursbeantwortung ist nicht zulässig.“

Frühere Fassungen (am RIS gelesen): § 122 Abs 1 hatte bis 31. Dezember 2004 (`NOR12025637`) keinen Satz 2. Abs 3 Satz 2 ließ den Rekurs „auch mündlich zu Protokoll“
zu (so bis 30. Juni 2009, `NOR40047037` ab 2005). § 124 hatte bis 31. Dezember 2004 (`NOR12025639`) keinen Satz 4.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 122 111 Treffer (zehn gelesen), § 123 36 (zehn gelesen), § 124 sieben.
VwGH (Rechtssätze): § 122 zwei Treffer, §§ 123 und 124 keine; VfGH keine.

* § 123, OGH **RS0060996** (`ECLI:AT:OGH0002:1991:RS0060996`): Freier Endtag: der nächste Werktag (in `rekursRechtzeitig123` über `GBG.Grundbuchsfristen.fristGB`). »Samstage, Sonntage und gesetzliche Feiertage werden zwar grundsätzlich bei der Berechnung der Frist mitgezählt. Fällt aber der letzte Tag einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen solchen Tag, so wird die Frist dahin verlängert, dass sie den nächstfolgenden Werktag einschließt.«
* § 123, OGH **RS0124683** (`ECLI:AT:OGH0002:2009:RS0124683`): Kein § 46 Abs 3 AußStrG: ein verspäteter Rekurs bleibt verspätet (in `rekursRechtzeitig123`). »§ 123 Abs 2 GBG, wonach ein verspäteter Rekurs sogleich zurückzuweisen ist, stellt eine lex specialis zu § 46 Abs 3 AußStrG dar; die Berücksichtigung verspäteter Rekurse ist daher im Grundbuchsverfahren generell nicht möglich.«
* § 123, OGH **RS0060727** (`ECLI:AT:OGH0002:1968:RS0060727`): Wer nicht nach § 119 zu verständigen ist, hat keine eigene Frist (`Fristlauf123.nurFristDerParteien`). »Fällt der Rekurswerber nicht unter die gemäß § 119 GBG zu verständigenden Personen, weil er seine Rekurslegitimation nur auf § 9 AußStrG stützt, dann läuft für ihn keine eigene Rechtsmittelfrist, sondern er kann ein Rechtsmittel nur innerhalb der den Parteien offenstehenden Frist einbringen (so bereits 7 Ob 34/63 - GBRpfl 1964/651).«
* § 123, OGH **RS0020254** (`ECLI:AT:OGH0002:1962:RS0020254`): Vorkaufsberechtigter ohne Verständigung, gutgläubiger Dritterwerb (Eingabe `gutglaeubigerDritterwerbGegenVorkaufsberechtigten`, dann `offen`). »Der Rekurs des in seinem Vorkaufsrecht Verletzten muß im Fall des Unterbleibens der Verständigung von dem Eigentumsübergang innerhalb von drei Jahren angebracht werden, wenn die Liegenschaft von einem Dritten gutgläubig erworben wurde.«
* § 123, OGH **RS0006663** (`ECLI:AT:OGH0002:1981:RS0006663`): Agrarbehörde, nur zitiert. »Der Agrarbehörde kommt auf Grund der ihr nach dem Tir FLG 1978 zustehenden behördlichen Aufgaben die nach den Bestimmungen des Verfahrens außer Streitsachen zu beurteilende Befugnis zur Erhebung eines Rechtsmittels gegen Grundbuchsbeschlüsse dann zu, wenn es auf die Einhaltung des § 38 Abs 6 Tir FLG 1978 abzielt.«
* § 123, OGH **RS0060768** (`ECLI:AT:OGH0002:1985:RS0060768`): Auch die Anfechtung der Abweisung einer Ersichtlichmachung läuft nach § 123, nur zitiert. »Für die Frist zur Anfechtung der Abweisung des Ersichtlichmachungsantrages (hier durch Rekursgericht) gilt § 123 GBG, da es sich um einen Grundbuchsbeschluß handelt.«
* § 123, OGH **RS0007039** (`ECLI:AT:OGH0002:1933:RS0007039`): Zum früheren § 127 (nicht mehr geltend), nur zitiert. »In Grundbuchssachen sind die im § 127 GBG festgesetzten Fristen auch dann maßgebend, wenn es sich nicht um einen eine grundbücherliche Eintragung anordnenden oder verweigernden Beschluß, sondern um eine Erledigung formeller Natur handelt.«
* § 122, OGH **RS0116902** (`ECLI:AT:OGH0002:2002:RS0116902`): Einseitiges Rechtsmittelverfahren (siehe `beantwortung124`). »Das Rechtsmittelverfahren in Grundbuchssachen ist einseitig.«
* § 122, OGH **RS0060754** (`ECLI:AT:OGH0002:1979:RS0060754`): Aktenlage beim Erstgericht (Neuerungsverbot), nur zitiert. »Maßgeblich ist die Aktenlage zur Zeit der Entscheidung des Erstgerichtes.«
* § 122, OGH **RS0124445** (`ECLI:AT:OGH0002:2008:RS0124445`): Abgrenzung zur Löschungsklage, nur zitiert. »Die Abgrenzung zwischen Rekurs und Löschungsklage im GBG erfolgt danach, ob das Gericht nach der Aktenlage beziehungsweise dem Inhalt des Grundbuchs unrichtig entschieden hat oder ob die Eintragung - ohne Rücksicht auf die Aktenlage - der materiellen Rechtslage widerspricht. Im letzteren Fall steht lediglich die Löschungsklage zur Verfügung (ZBl 1926/297; RZ 1937, 224; SZ 46/56 = EvBl 1974/26). Eine bloße Verletzung von Formvorschriften wie zum Beispiel das Fehlen der Aufsandungserklärung (SZ 20/254 = EvBl 1939/141) oder das Fehlen der Anführung des Rechtsgrundes in der Urkunde (SZ 7/268) kann nur mit Rekurs und nicht mit Löschungsklage geltend gemacht werden, wenn durch sie keine Verletzung der materiellen Rechtslage herbeigeführt wurde.«
* § 122, OGH **RS0007208** (`ECLI:AT:OGH0002:1991:RS0007208`): Bedenken nach § 94, nur zitiert. »Bedenken im Sinne des § 94 Abs 1 Z 2 GBG sind ein innerer Vorgang des ein Grundbuchsgesuch bearbeitenden Organwalters (Richter oder Rechtspfleger); sie können daher schon begrifflich nur im Zeitpunkt der Entscheidung bestehen oder nicht bestehen. Durch den unbestimmten Gesetzesbegriff "Bedenken" wird dem Rechtsanwender ein gewisser Ermessensspielraum eingeräumt. Eine erhebliche Rechtsfrage - Voraussetzung für die Zulässigkeit des Revisionsrekurses - liegt daher solange nicht vor, als sich die Beurteilung der Vorinstanzen in diesem Rahmen bewegt.«
* § 122, OGH **RS0035961** (`ECLI:AT:OGH0002:1962:RS0035961`): Kein Kostenzuspruch, nur zitiert. »Der Zuspruch von Kosten findet im Grundbuchverfahren nicht statt.«
* § 122, OGH **RS0043952** (`ECLI:AT:OGH0002:1950:RS0043952`): Bindung an den Antrag, nur zitiert. »Gleich wie das Gericht nicht mehr oder etwas anderes bewilligen darf, als die Partei angesucht hat, so kann auch die Partei nicht etwas anderes im Rechtsmittelwege begehren, als was sie in ihrem Grundbuchsgesuch selbst beantragt hat. Sie ist an ihren Antrag ebenso gebunden, wie das Gericht.«
* § 122, OGH **RS0006784** (`ECLI:AT:OGH0002:1972:RS0006784`): Rekursrecht nach dem Stand zur Zeit der Eintragung, nur zitiert. »Das Rekursrecht gegen eine grundbücherliche Eintragung richtet sich nach dem grundbücherlichen Interessenstand zur Zeit der Eintragung; der nachträgliche Eintritt in den Kreis der an der Liegenschaft Berechtigten kann das Rekursrecht nicht rückwirkend beschaffen (SZ 11/152).«
* § 122, OGH **RS0006710** (`ECLI:AT:OGH0002:1966:RS0006710`): Rekurslegitimation, nur zitiert (nicht modelliert). »Als zum Rekurs in Grundbuchsachen gemäß § 9 AußStrG (SZ 10/195, SZ 20/35, SZ 26/203) berechtigte Personen kommen nur diejenigen Beteiligten in Betracht, deren grundbücherliche Rechte durch die Eintragung beeinträchtigt werden, sei es, dass diese Rechte belastet, abgetreten, beschränkt oder aufgehoben werden. Die Verletzung schuldrechtlicher Interessen und Ansprüche berechtigt noch nicht zum Rekurs gegen eine grundbücherliche Eintragung (1 Ob 530/50, SZ 3/101).«
* § 122, OGH **RS0006677** (`ECLI:AT:OGH0002:1974:RS0006677`): Zustellung begründet keine Rekurslegitimation, nur zitiert. »Die Rekursberechtigung im Grundbuchsverfahren ergibt sich nicht aus der Tatsache, dass der abweisende Beschluss zugestellt wurde, sondern daraus, dass der angefochtene Beschluss allenfalls bücherliche Rechte des Einschreiters verletzte. Ob mit der Abweisung des Antrages des Einschreiters tatsächlich seine bücherlichen Rechte verletzt wurden, ist eine Frage des materiellen Rechtes, über die mit einer Sachentscheidung abzusprechen ist.«
* § 124, OGH **RS0060789** (`ECLI:AT:OGH0002:1967:RS0060789`): Unterbliebene Verständigung wird mit der Zustellung der Rekursentscheidung geheilt, nur zitiert. »Ein Verstoß gegen die Bestimmung des § 124 GBG wonach von dem gegen den erstgerichtlichen Beschluß gerichteten Rechtsmittel alle Personen zu verständigen sind, denen der Beschluß des Erstgerichtes zugestellt wurde, ist mit der Zustellung der Entscheidung des Gerichtes zweiter Instanz geheilt.«
* § 124, OGH **RS0060802** (`ECLI:AT:OGH0002:1976:RS0060802`): Vorzulegende Urkunden, nur zitiert. »Bei der Rechtsmittelvorlage hat das Erstgericht auch sämtliche Urkunden, die ihm bei der Prüfung des Gesuches vorgelegen sind, anzuschließen. Rückgestellte Beilagen sind daher abzufordern. Es handelt sich dabei nicht um einen Verbesserungsauftrag im Sinne der §§ 84, 85 ZPO.«
* § 124, OGH **RS0059486** (`ECLI:AT:OGH0002:1983:RS0059486`): Keine Zurückweisung wegen zurückgestellter Urkunde, nur zitiert. »Wegen Fehlens einer Urkunde, die in erster Instanz angeschlossen war, vom Grundbuchsgericht aber mit der Erledigung des Antrages zurückgestellt wurde, darf das Rechtsmittel nicht zurückgewiesen werden (NZ 1978,108).«
* § 124, OGH **RS0007279** (`ECLI:AT:OGH0002:1964:RS0007279`): § 19 AußStrG im Grundbuchsverfahren, nur zitiert. »§ 19 AußStrG ist im Grundbuchsverfahren grundsätzlich anwendbar.«
* § 124, OGH **RS0060641** (`ECLI:AT:OGH0002:1992:RS0060641`): Beschaffung von Entscheidungsgrundlagen, nur zitiert. »Es ist keine unzulässige Zwischenerledigung, wenn bei der Überprüfung eines Grundbuchsbeschlusses alle jene Entscheidungsgrundlagen beschafft werden, die schon das Erstgericht zu beachten hatte. So sind weder ein Rekursgericht noch die dritte Instanz daran gehindert, sich den Grundbuchsakt über die Bewilligung einer Vormerkung vorlegen zu lassen.«
* § 124, OGH **RS0060796** (`ECLI:AT:OGH0002:1965:RS0060796`): Umfang der Prüfung in dritter Instanz, nur zitiert. »Das Revisionsrekursgericht hat auch im Grundbuchsverfahren die Richtigkeit der angefochtenen Entscheidung nach allen Richtungen hin zu überprüfen, gleichgültig, ob der Rechtsmittelwerber einen vom Rekursgericht als stichhältig befundenen Abweisungsgrund zum Gegenstand seiner Ausführungen gemacht hat oder nicht.«

Nicht übernommen: RS0060570 und ähnliche Einzelfälle zu § 122 (nicht gelesen), RS0006805, RS0116135, RS0017265 (Agrarbehörde, Kosten), RS0108145, RS0121703.

VwGH zu § 122:
* § 122, VwGH 86/16/0195 (`ECLI:AT:VWGH:1988:1986160195.X01`): Zur aufschiebenden Wirkung, nur zitiert. »Rekursen gegen Grundbuchsbeschlüsse kommt nämlich keine aufschiebende Wirkung zu«

## Spannungen

**Wortlautfragen und Rechtsprechung** (nicht als Spannung geführt):
* § 123 Abs 1 sagt nichts zum freien Endtag; RS0060996 lässt ihn auf den nächsten Werktag rücken. Endet die Frist vor dem 28. April 1983 an einem freien Tag, bleibt das
  Ergebnis `offen` (`fristGB`).

## Befunde

* **Befund:** Die Rekursfrist im Grundbuch, die im Frühjahr 2020 noch lief, begann am 1. Mai neu; bei Zustellung im Inland endete sie dann Anfang Juni (`rekursfrist123_fruehjahr2020`).
* **Fristlänge nach Zustellort (`rekursTage123_beispiele`):** 30, 60 oder 90 Tage; Island und die Färöer zählen wie außereuropäisches Ausland.
* **Keine Zustellung, keine Frist (`rekursRechtzeitig123_beispiele`):** Ohne Zustellung an die zu verständigende Person läuft die Frist nicht.

## Annahmen

* Die Zustellung ist der Tag, an dem die Zustellung bewirkt ist (oder als bewirkt gilt, § 119 Abs 2). Der Einlangenstag ist der beim Erstgericht (§ 81 Abs 2).
* Der Zeitraum des § 123 Abs 1 wird unabhängig vom Zustellungsjahr angewendet; `NOR12025638` steht laut RIS seit 11. Juni 1955 unverändert.
* Übergang 2005: BGBl. I Nr. 112/2003, Art. XXXII § 1 (in Kraft am 1. Jänner 2005, keine eigene Regel für das GBG); für die Abänderung nach §§ 72 bis 77 AußStrG
  gilt § 203 Abs 8 AußStrG: Datum der Entscheidung erster Instanz. Übergang 2009: BGBl. I Nr. 52/2009, Art. 16 Abs 1 (in Kraft am 1. Juli 2009).

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `rekursfristEnde123`, `klagerecht63MitZustellung`: 16 Mutanten, 12 gültig, 7 getötet, 5 überlebt, 4 ungültig. Die Überlebenden sind gleichwertig: drei Verschiebungen der Jahresgrenze 2000 (vor 2020 ist nichts unterbrochen) und zweimal die Wertung zum Karfreitag bei `zpo126`.

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen: `anfechtungZulaessig122`, 5 Mutanten, 5 gültig, 5 getötet, 0 überlebt.

## Nicht modelliert

Die Rekurslegitimation (§ 9 AußStrG, RS0006710), Inhalt und Formerfordernisse des Rekurses im Übrigen und die Folgen fehlender Halbschriften.


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 122 bis 124 GBG, OGH RS0060996, RS0124683, RS0060727, RS0105990 | `rekursfrist123_beispiel`, `anfechtung122_beispiele`, `vorlage124_beispiele`

namespace AustrianLawLean.GBG.Rekursverfahren

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (unterbrochen)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (neuesRecht tageSpaeter fristGB)
open AustrianLawLean.GBG.Loeschungsklage (Klagerecht klagerecht63 klagerecht63MitFristen)

/-! ## § 123 Abs 1: die Rekursfrist -/

/-- Wohin zugestellt wurde. -/
inductive Zustellort123 where
  | inland
  | europaeischesAusland
  | islandOderFaeroeer
  | aussereuropaeischesAusland
  deriving DecidableEq, Repr

/-- § 123 Abs 1: Die Länge der Rekursfrist in Tagen.
    @key 10001941/p123/abs1 -/
def rekursTage123 : Zustellort123 → Nat
  | .inland => 30
  | .europaeischesAusland => 60
  | .islandOderFaeroeer => 90
  | .aussereuropaeischesAusland => 90

/-- § 123 Abs 1: Der letzte Tag der Frist: der Zustellungstag zählt nicht (§ 81 Abs 1); ein freier Endtag rückt erst in `rekursRechtzeitig123`.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    @key 10001941/p123/abs1
    @key 20011087/p1/abs1 -/
def rekursfristEnde123 (ort : Zustellort123) (zustellung : Datum) : Datum :=
  let ende := tageSpaeter zustellung (rekursTage123 ort)
  if 2000 ≤ zustellung.jahr &&
      unterbrochen zustellung.toTag (AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false ende.toTag)
  then tageSpaeter ⟨2020, 5, 1⟩ (rekursTage123 ort)
  else ende

/-- Wessen Frist läuft. -/
inductive Fristlauf123 where
  /-- Die zu verständigende Person: ihre Zustellung (`none`: noch nicht erfolgt). -/
  | eigeneZustellung (ort : Zustellort123) (zustellung : Option Datum)
  /-- Wer nur nach § 9 AußStrG rekurriert (RS0060727): das Ende der den Parteien offenen Frist (`none`: unbekannt). -/
  | nurFristDerParteien (ende : Option Datum)
  deriving DecidableEq, Repr

/-- § 123 Abs 1 und 2: Ist der Rekurs rechtzeitig? Nach Ablauf (freier Endtag: nächster Werktag, RS0060996) nicht, auch nicht über § 46 Abs 3 AußStrG (RS0124683); wurde
    Verfahrenshilfe beantragt, bleibt es offen (die Unterbrechung der Frist ist hier nicht gerechnet). Ohne Zustellung läuft keine Frist, außer für den
    Vorkaufsberechtigten bei gutgläubigem Dritterwerb (RS0020254, `offen`).
    @key 10001941/p123/abs1
    @key 10001941/p123/abs2 -/
def rekursRechtzeitig123 (lauf : Fristlauf123) (einlangen : Datum) (verfahrenshilfeBeantragt gutglaeubigerDritterwerbGegenVorkaufsberechtigten : Bool) : Wertung :=
  let pruefen : Datum → Wertung := fun ende =>
    match fristGB ende einlangen with
    | .ja => .ja
    | .nein => if verfahrenshilfeBeantragt then .offen else .nein
    | .offen => .offen
  match lauf with
  | .eigeneZustellung _ none => if gutglaeubigerDritterwerbGegenVorkaufsberechtigten then .offen else .ja
  | .eigeneZustellung ort (some z) => pruefen (rekursfristEnde123 ort z)
  | .nurFristDerParteien none => .offen
  | .nurFristDerParteien (some ende) => pruefen ende

/-- Was mit dem Rekurs nach seiner Rechtzeitigkeit geschieht. -/
inductive Verspaetung123 where
  | zurueckweisenInErsterInstanz
  | weiterbehandeln
  | offen
  deriving DecidableEq, Repr

/-- § 123 Abs 2: Ein verspäteter Rekurs ist sogleich von der ersten Instanz zurückzuweisen, ohne Rücksicht darauf, ob die Anmerkung des abschlägigen Beschlusses
    schon gelöscht ist.
    @key 10001941/p123/abs2 -/
def verspaeteterRekurs123 : Wertung → Verspaetung123
  | .ja => .weiterbehandeln
  | .nein => .zurueckweisenInErsterInstanz
  | .offen => .offen

/-- § 2 1. COVID-19-JuBG an einer Frist mit festem Beginn und rechnerischem Ende: das Ende samt den nicht eingerechneten Tagen (ohne Verschiebung an freien Tagen, die rechnet `fristGB`);
    `guenstig` lässt auch ein erst verschobenes Ende genügen.
    @key 20011087/p2/t1 -/
def mitHemmung2020 (guenstig : Bool) (beginn ende : Datum) : Datum :=
  tageSpaeter ende (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false guenstig beginn.toTag ende.toTag)

/-- §§ 63, 64 mit dem Ende des Gesuchs `gesuchsEnde`: die Klage nach § 63 Abs 1 binnen 60 Tagen danach, die Klage nach § 64 binnen drei Jahren ab dem Ansuchen, beide mit
    § 2 1. COVID-19-JuBG.
    @key 10001941/p63/abs1
    @key 10001941/p64/t1 -/
def klagerecht63Ab (guenstig erworbenVorStreitanmerkung verstaendigt : Bool) (gesuchsEnde : Datum) (anmerkungsgesuch : Option Datum)
    (ansuchenDerEinverleibung klage : Datum) (guterGlaube : Wertung) : Klagerecht :=
  klagerecht63MitFristen erworbenVorStreitanmerkung verstaendigt gesuchsEnde (mitHemmung2020 guenstig gesuchsEnde (tageSpaeter gesuchsEnde 60))
    (mitHemmung2020 guenstig ansuchenDerEinverleibung (Datum.plusJahre ansuchenDerEinverleibung 3)) anmerkungsgesuch klage guterGlaube

/-- §§ 63, 64 mit der gerechneten Rekursfrist: wie `GBG.Loeschungsklage.klagerecht63`, das Fristende aus Zustellort und Zustellung.
    Frühjahr 2020: Anmerkungsgesuch und Klage sind erst zu erheben (§ 2 1. COVID-19-JuBG, Hemmung), das Gesuch zugleich binnen der Rekursfrist, die nach § 1 unterbrochen
    war und neu lief. Welches Ende gilt, ist nicht entschieden: Ergeben die Lesarten (neue Rekursfrist; Hemmung, mit und ohne verschobenes Ende) dasselbe, gilt es, sonst `offen`.
    @key 10001941/p63/abs2
    @key 20011087/p2/t1 -/
def klagerecht63MitZustellung (erworbenVorStreitanmerkung verstaendigt : Bool) (ort : Zustellort123) (zustellung : Datum) (anmerkungsgesuch : Option Datum)
    (ansuchenDerEinverleibung klage : Datum) (guterGlaube : Wertung) : Klagerecht :=
  let e := tageSpaeter zustellung (rekursTage123 ort)
  let neu := klagerecht63Ab true erworbenVorStreitanmerkung verstaendigt (rekursfristEnde123 ort zustellung) anmerkungsgesuch ansuchenDerEinverleibung klage guterGlaube
  let eng := klagerecht63Ab false erworbenVorStreitanmerkung verstaendigt (mitHemmung2020 false zustellung e) anmerkungsgesuch ansuchenDerEinverleibung klage guterGlaube
  let weit := klagerecht63Ab true erworbenVorStreitanmerkung verstaendigt (mitHemmung2020 true zustellung e) anmerkungsgesuch ansuchenDerEinverleibung klage guterGlaube
  if neu = eng ∧ eng = weit then neu else .offen

/-! ## § 122 -/

/-- Art der Anfechtung eines Grundbuchsbeschlusses. -/
inductive Anfechtung122 where
  | rekurs
  | abaenderungsantrag
  | anderesRechtsmittel
  deriving DecidableEq, Repr

/-- § 122 Abs 1: Nur der Rekurs ist zulässig; die Abänderung (§§ 72 bis 77 AußStrG) kann nicht beantragt werden, wenn die Entscheidung erster Instanz nach dem
    31. Dezember 2004 liegt (§ 203 Abs 8 AußStrG; davor gab es die §§ 72 bis 77 nicht: nicht geregelt).
    @key 10001941/p122/abs1/satz1
    @key 10001941/p122/abs1/satz2 -/
def anfechtungZulaessig122 (art : Anfechtung122) (ersteInstanz : Datum) : Wertung :=
  match art with
  | .rekurs => .ja
  | .abaenderungsantrag => if neuesRecht .jaenner2005 ersteInstanz then .nein else .offen
  | .anderesRechtsmittel => .nein

/-- § 122 Abs 2: Darf das Vorbringen im Rekurs berücksichtigt werden? Neue Angaben und neue Urkunden nicht; für anderes sagt Abs 2 nichts.
    @key 10001941/p122/abs2 -/
def neuesVorbringenBeachtlich122 (neueAngaben neueUrkunden : Bool) : Wertung := if neueAngaben || neueUrkunden then .nein else .offen

/-- Bei welcher Instanz ein Rekurs überreicht wird. -/
inductive Instanz122 where
  | erste
  | zweite
  | dritte
  deriving DecidableEq, Repr

/-- § 122 Abs 3 und 5: Was geschieht mit dem Rekurs? In erster Instanz angebracht, ist er richtig; unmittelbar bei der zweiten oder dritten überreicht, zurückzuweisen.
    @key 10001941/p122/abs3
    @key 10001941/p122/abs5 -/
def zurueckweisenNachInstanz122 : Instanz122 → Bool
  | .erste => false
  | .zweite => true
  | .dritte => true

/-- § 122 Abs 4: Sind Halbschriften beizulegen? Bei einem schriftlichen Rekurs.
    @key 10001941/p122/abs4 -/
def halbschriftenNoetig122 (schriftlich : Bool) : Wertung := if schriftlich then .ja else .offen

/-- § 122 Abs 6: Kann eine Verzögerungsbeschwerde unmittelbar bei dieser Instanz angebracht werden? Bei den höheren Gerichten ja.
    @key 10001941/p122/abs6 -/
def verzoegerungsbeschwerdeDirekt122 : Instanz122 → Wertung
  | .erste => .offen
  | .zweite => .ja
  | .dritte => .ja

/-- § 122 Abs 3 Satz 2 alter Fassung (`NOR12025637`, `NOR40047037`): War der mündliche Rekurs zu Protokoll zulässig? Vor dem 1. Juli 2009 ja; danach sagt die
    Bestimmung nichts.
    * Keine Stelle der geltenden Fassung. -/
def muendlichZuProtokoll122 (tag : Datum) : Wertung := if neuesRecht .juli2009 tag then .offen else .ja

/-! ## § 124 -/

/-- Wohin der Rekurs geht. -/
inductive Vorlage124 where
  | zweiteInstanzZurEntscheidung
  | dritteInstanz
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 124 Satz 1: Der rechtzeitige Rekurs geht mit den erforderlichen Akten an die zweite Instanz oder, gegen eine Erledigung der zweiten Instanz gerichtet, an
    die dritte.
    @key 10001941/p124/t1/satz1 -/
def vorlage124 (rechtzeitig : Wertung) (gegenErledigungZweiterInstanz : Bool) : Vorlage124 :=
  match rechtzeitig with
  | .ja => if gegenErledigungZweiterInstanz then .dritteInstanz else .zweiteInstanzZurEntscheidung
  | .nein => .keine
  | .offen => .offen

/-- § 124 Satz 2 und 3: Ist diese Person von der Vorlage zu verständigen? Der Rekurrent nicht; wem der angefochtene Beschluss zugestellt wurde, ja; sonst nicht
    geregelt.
    @key 10001941/p124/t1/satz2
    @key 10001941/p124/t1/satz3 -/
def verstaendigungVonVorlage124 (istRekurrent beschlussZugestellt : Bool) : Wertung :=
  if istRekurrent then .nein else if beschlussZugestellt then .ja else .offen

/-- § 124 Satz 4: Ist eine Rekursbeantwortung zulässig? Seit 1. Jänner 2005 nicht; davor nicht geregelt.
    @key 10001941/p124/t1/satz4 -/
def beantwortung124 (tag : Datum) : Wertung := if neuesRecht .jaenner2005 tag then .nein else .offen

/-! ## Sätze -/

/-- § 123 Abs 1: 30, 60 und 90 Tage. -/
theorem rekursTage123_beispiele :
    rekursTage123 .inland = 30 ∧ rekursTage123 .europaeischesAusland = 60 ∧ rekursTage123 .islandOderFaeroeer = 90 ∧
      rekursTage123 .aussereuropaeischesAusland = 90 := by decide

/-- § 123 Abs 1 und § 81 Abs 1: Zustellung am 1. Februar 2024, Ende am 2. März 2024 (Samstag), rechtzeitig noch am Montag, dem 4. März. -/
theorem rekursfrist123_beispiel :
    rekursfristEnde123 .inland ⟨2024, 2, 1⟩ = ⟨2024, 3, 2⟩ ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 2⟩ false false = .ja ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 4⟩ false false = .ja ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 5⟩ false false = .nein ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 5⟩ true false = .offen := by decide

/-- § 123 Abs 1, RS0105990, RS0020254 und RS0060727. -/
theorem rekursRechtzeitig123_beispiele :
    rekursRechtzeitig123 (.eigeneZustellung .inland none) ⟨2030, 1, 1⟩ false false = .ja ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland none) ⟨2030, 1, 1⟩ false true = .offen ∧
      rekursRechtzeitig123 (.nurFristDerParteien none) ⟨2030, 1, 1⟩ false false = .offen ∧
      rekursRechtzeitig123 (.nurFristDerParteien (some ⟨2024, 3, 1⟩)) ⟨2024, 3, 1⟩ false false = .ja ∧
      rekursRechtzeitig123 (.nurFristDerParteien (some ⟨2024, 3, 1⟩)) ⟨2024, 3, 2⟩ false false = .nein ∧
      rekursRechtzeitig123 (.nurFristDerParteien (some ⟨1980, 6, 7⟩)) ⟨1980, 6, 9⟩ false false = .offen := by decide

/-- § 123 Abs 2. -/
theorem verspaeteterRekurs123_beispiele :
    verspaeteterRekurs123 .nein = .zurueckweisenInErsterInstanz ∧ verspaeteterRekurs123 .ja = .weiterbehandeln ∧ verspaeteterRekurs123 .offen = .offen := by decide

/-- §§ 63 und 64 mit der Rekursfrist: Das errechnete Ende ist das, das `klagerecht63` erhält. -/
theorem klagerecht63MitZustellung_ende (e v : Bool) (ort : Zustellort123) (z : Datum) (a : Option Datum) (s k : Datum) (g : Wertung)
    (hr : rekursfristEnde123 ort z = tageSpaeter z (rekursTage123 ort))
    (hg : ∀ w, mitHemmung2020 w z (tageSpaeter z (rekursTage123 ort)) = tageSpaeter z (rekursTage123 ort))
    (hk : ∀ w, mitHemmung2020 w (tageSpaeter z (rekursTage123 ort)) (tageSpaeter (tageSpaeter z (rekursTage123 ort)) 60) =
      tageSpaeter (tageSpaeter z (rekursTage123 ort)) 60)
    (h64 : ∀ w, mitHemmung2020 w s (Datum.plusJahre s 3) = Datum.plusJahre s 3) :
    klagerecht63MitZustellung e v ort z a s k g = klagerecht63 e v (tageSpaeter z (rekursTage123 ort)) a s k g := by
  simp [klagerecht63MitZustellung, klagerecht63Ab, klagerecht63, hr, hg, hk, h64]

/-- § 122 Abs 1: nur der Rekurs; der Abänderungsantrag seit 2005 ausdrücklich nicht. -/
theorem anfechtung122_beispiele :
    anfechtungZulaessig122 .rekurs ⟨2024, 1, 1⟩ = .ja ∧ anfechtungZulaessig122 .abaenderungsantrag ⟨2005, 1, 1⟩ = .nein ∧
      anfechtungZulaessig122 .abaenderungsantrag ⟨2004, 12, 31⟩ = .offen ∧ anfechtungZulaessig122 .anderesRechtsmittel ⟨2024, 1, 1⟩ = .nein ∧
      muendlichZuProtokoll122 ⟨2009, 6, 30⟩ = .ja ∧ muendlichZuProtokoll122 ⟨2009, 7, 1⟩ = .offen := by decide

/-- § 122 Abs 2 bis 6. -/
theorem rekursform122_beispiele :
    neuesVorbringenBeachtlich122 true false = .nein ∧ neuesVorbringenBeachtlich122 false true = .nein ∧ neuesVorbringenBeachtlich122 false false = .offen ∧
      zurueckweisenNachInstanz122 .erste = false ∧ zurueckweisenNachInstanz122 .zweite = true ∧ zurueckweisenNachInstanz122 .dritte = true ∧
      halbschriftenNoetig122 true = .ja ∧ halbschriftenNoetig122 false = .offen ∧ verzoegerungsbeschwerdeDirekt122 .erste = .offen ∧
      verzoegerungsbeschwerdeDirekt122 .zweite = .ja ∧ verzoegerungsbeschwerdeDirekt122 .dritte = .ja := by decide

/-- § 124. -/
theorem vorlage124_beispiele :
    vorlage124 .ja false = .zweiteInstanzZurEntscheidung ∧ vorlage124 .ja true = .dritteInstanz ∧ vorlage124 .nein false = .keine ∧
      vorlage124 .offen true = .offen ∧ verstaendigungVonVorlage124 true true = .nein ∧ verstaendigungVonVorlage124 false true = .ja ∧
      verstaendigungVonVorlage124 false false = .offen ∧ beantwortung124 ⟨2005, 1, 1⟩ = .nein ∧ beantwortung124 ⟨2004, 12, 31⟩ = .offen := by decide

/-- **Frühjahr 2020:** Zustellung am 19. 2.: 30 Tage enden am 20. 3. (abgelaufen). Am 20. 2.: rechnerisch Samstag, 21. 3., also noch offen: neu ab 1. 5., rechnerisch Pfingstsonntag, 31. 5., rechtzeitig noch am 2. 6. Zustellung am 1. 5.: gewöhnlich 31. 5. -/
theorem rekursfrist123_fruehjahr2020 :
    rekursfristEnde123 .inland ⟨2020, 2, 19⟩ = ⟨2020, 3, 20⟩ ∧
    rekursfristEnde123 .inland ⟨2020, 2, 20⟩ = ⟨2020, 5, 31⟩ ∧
    rekursfristEnde123 .inland ⟨2020, 4, 30⟩ = ⟨2020, 5, 31⟩ ∧
    rekursfristEnde123 .inland ⟨2020, 5, 2⟩ = ⟨2020, 6, 1⟩ ∧
    rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2020, 3, 2⟩)) ⟨2020, 6, 2⟩ false false = .ja ∧
    rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2020, 3, 2⟩)) ⟨2020, 6, 3⟩ false false = .nein ∧
    klagerecht63MitZustellung true true .inland ⟨2020, 3, 2⟩ (some ⟨2020, 6, 2⟩) ⟨2000, 1, 1⟩ ⟨2020, 6, 2⟩ .ja = .offen ∧
    klagerecht63MitZustellung true true .inland ⟨2020, 3, 2⟩ (some ⟨2020, 5, 11⟩) ⟨2000, 1, 1⟩ ⟨2020, 7, 10⟩ .ja = .nichtVerfristet ∧
    klagerecht63MitZustellung true true .inland ⟨2020, 3, 2⟩ (some ⟨2020, 6, 3⟩) ⟨2000, 1, 1⟩ ⟨2020, 8, 3⟩ .ja = .erloschen := by decide +kernel

/-- Frühjahr 2020: Rekursfrist endet rechnerisch am Samstag, 21. März (Zustellung am 20. Februar): Die Lesarten der Hemmung gehen auseinander. Die Dreijahresfrist des § 64 ebenso; vom 1. Juni 2017 läuft sie bis 13. Juli 2020. -/
example :
    klagerecht63MitZustellung true true .inland ⟨2020, 2, 20⟩ (some ⟨2020, 4, 1⟩) ⟨2000, 1, 1⟩ ⟨2020, 4, 1⟩ .ja = .offen ∧
    klagerecht63MitZustellung true false .inland ⟨2020, 3, 2⟩ none ⟨2017, 3, 21⟩ ⟨2020, 4, 1⟩ .ja = .offen ∧
    klagerecht63MitZustellung true false .inland ⟨2020, 3, 2⟩ none ⟨2017, 6, 1⟩ ⟨2020, 7, 13⟩ .ja = .nichtVerfristet ∧
    klagerecht63MitZustellung true false .inland ⟨2020, 3, 2⟩ none ⟨2017, 6, 1⟩ ⟨2020, 7, 14⟩ .ja = .erloschen := by decide +kernel

end AustrianLawLean.GBG.Rekursverfahren
