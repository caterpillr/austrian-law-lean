import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BMSVG.GeltungBegriffe2
import AustrianLawLean.BMSVG.KassenZuweisung27a
import AustrianLawLean.BMSVG.Kontonachricht25

/-!
# Selbständigenvorsorge: Beitrag, Kasse und Vertrag (§§ 49 bis 54, 59 bis 66 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 49 (`NOR40094130`), § 50 (`NOR40210215`), § 51 (`NOR40280885`), § 52 (`NOR40210216`), § 53 (`NOR40263094`), § 54 (`NOR40094135`), § 59 (`NOR40094140`), § 60 (`NOR40263095`), § 61 (`NOR40094142`), § 62 (`NOR40210219`), § 63 (`NOR40280886`), § 64 (`NOR40210220`), § 65 (`NOR40263097`), § 66 (`NOR40094147`). Die Selbständigenvorsorge gibt es seit 1. Jänner 2008 (§ 73 Abs 8), § 52 Abs 1a seit 1. Jänner 2014 (Abs 23), § 60 in dieser Fassung seit 1. Oktober 2024 (Abs 39).

Wer nach dem GSVG krankenversichert ist, zahlt verpflichtend 1,53 vH der Beitragsgrundlage in eine Vorsorgekasse (4. Teil). Freiberufler und Bauern dürfen sich freiwillig anschließen (5. Teil).

Zitate:
* **§ 49 BMSVG** (`NOR40094130`):
  * § 49 Abs 2: „Für die Vorsorge von Personen, die der Pflichtversicherung in der Krankenversicherung nach § 2 GSVG (mit Ausnahme der in der Pflichtversicherung in der Krankenversicherung nach den §§ 3 Abs. 1 Z 2, 14a oder 14b GSVG erfassten Personen) unterliegen, gelten die Bestimmungen des 2. Teiles (mit Ausnahme der §§ 18 Abs. 3, 25, 27 Abs. 1 bis 3 und 8) und des 4. Teiles, aufgrund dessen diese Personen zur Beitragsleistung im Rahmen der Selbständigenvorsorge verpflichtet sind.“
* **§ 50 BMSVG** (`NOR40210215`):
  * § 50 Abs 1: „Auf die Selbständigenvorsorge sind die Bestimmungen des 1. (ausgenommen die §§ 4, 5 und 11 Abs. 3 und 4), 3. und 5. Teiles nicht anzuwenden.“
  * § 50 Abs 4: „§ 27a ist mit der Maßgabe anzuwenden, dass jene Bestimmungen, die auf die Schlichtungsstelle verweisen, nicht gelten.“
* **§ 51 BMSVG** (`NOR40280885`):
  * § 51 Z 1: „ein Anwartschaftsberechtigter: jene Person im Sinne des § 49 Abs. 2, die Beiträge nach § 52 an die BV-Kasse zu leisten hat;“
  * § 51 Z 2: „eine Anwartschaft auf eine Selbständigenvorsorge: die in einer BV-Kasse verwalteten Ansprüche eines Anwartschaftsberechtigten; diese setzen sich aus den in diese BV-Kasse eingezahlten Beiträgen abzüglich der einbehaltenen Verwaltungskosten, der allenfalls aus einer anderen BV-Kasse in diese BV-Kasse übertragenen Anwartschaft und den zugewiesenen Veranlagungsergebnissen zusammen;“
  * § 51 Z 3: „dauerhafter Datenträger: ein Medium, das es dem Anwartschaftsberechtigten gestattet, an ihn persönlich gerichtete Informationen derart zu speichern, dass er sie in der Folge für eine für die Zwecke der Informationen angemessene Dauer einsehen kann, und das die unveränderte Wiedergabe der gespeicherten Informationen ermöglicht;“
* **§ 52 BMSVG** (`NOR40210216`):
  * § 52 Abs 1: „Der Anwartschaftsberechtigte hat für die Dauer der Pflichtversicherung in der Krankenversicherung nach dem GSVG (§§ 6 und 7 GSVG) einen monatlichen Beitrag in der Höhe von 1,53 vH der Beitragsgrundlage (Abs. 3) zu leisten.“
  * § 52 Abs 1a Satz 1: „Die Beitragspflicht nach Abs. 1 endet mit dem Tag vor der Inanspruchnahme einer Eigenpension aus einer gesetzlichen Pensionsversicherung, es sei denn, der Anwartschaftsberechtigte verpflichtet sich innerhalb eines Monats ab Verständigung über das Ende der Beitragspflicht schriftlich gegenüber der Sozialversicherungsanstalt der Selbständigen, weiterhin Beiträge nach Abs. 1 zu leisten.“
  * § 52 Abs 1a Satz 2: „Endet die Beitragspflicht mit Inanspruchnahme der Eigenpension und fällt die Eigenpension in weiterer Folge weg, tritt die Beitragspflicht für die entsprechenden Zeiträume wieder ein.“
  * § 52 Abs 2 Satz 2: „Die eingelangten Beiträge nach Abs. 1 sind von der Sozialversicherungsanstalt der Selbständigen jeweils bis zum Zehnten des zweitfolgenden Kalendermonates nach deren Zahlung, mit der die gesamte Beitragsschuld nach § 35 GSVG für die jeweiligen Monate der Pflichtversicherung beglichen worden ist, an die BV-Kasse abzuführen.“
  * § 52 Abs 2 Satz 3: „Bereits an die BV-Kasse weitergeleitete Beiträge sind insbesondere bei einem rückwirkenden Wegfall der Pflichtversicherung im Sinne des § 49 Abs. 2 oder der Beitragspflicht gemäß Abs. 1a nicht zurückzuerstatten.“
  * § 52 Abs 3: „Als Beitragsgrundlage im Sinne des Abs. 1 ist die in der gesetzlichen Pflichtversicherung in der Krankenversicherung dieser Personen nach den §§ 25, 26 und 35b GSVG geltende Beitragsgrundlage heranzuziehen, wobei für die nach dem GSVG Pflichtversicherten im Falle der Anwendung einer vorläufigen Beitragsgrundlage gemäß § 25a GSVG diese Beitragsgrundlage ohne Nachbemessung maßgeblich ist.“
  * § 52 Abs 4 Satz 1: „Die Abtretung oder Verpfändung von Anwartschaften im Sinne des § 51 Z 2 ist rechtsunwirksam, soweit der Anwartschaftsberechtigte darüber nicht verfügen kann.“
* **§ 73 BMSVG** (`NOR40280923`):
  * § 73 Abs 23 Satz 4: „Personen, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes eine Eigenpension aus der gesetzlichen Pensionsversicherung beziehen und der Selbständigenvorsorge nach dem 4. Teil unterliegen, können bis zum 31. Dezember 2014 schriftlich gegenüber der Sozialversicherungsanstalt der Gewerblichen Wirtschaft erklären, keine Beiträge nach dem 4. Teil mehr zu leisten.“
  * § 73 Abs 23 Satz 5: „Die Beitragspflicht endet mit Ende des Kalendermonats, in dem diese Erklärung bei der Sozialversicherungsanstalt der Gewerblichen Wirtschaft einlangt.“
* **§ 53 BMSVG** (`NOR40263094`):
  * § 53 Abs 1 Satz 1: „Hat der Anwartschaftsberechtigte für die bei ihm beschäftigten Arbeitnehmer oder freien Dienstnehmer bereits eine BV-Kasse ausgewählt und einen Beitrittsvertrag abgeschlossen oder wurde ihm bereits eine BV-Kasse nach § 27a zugewiesen, hat er die Beiträge im Sinne des § 52 Abs. 1 im Wege der Sozialversicherungsanstalt der Selbständigen an diese BV-Kasse zu leisten.“
  * § 53 Abs 1 Satz 2: „Hat für den Anwartschaftsberechtigten noch keine Verpflichtung zur Auswahl einer BV-Kasse nach § 9 bestanden, hat der Anwartschaftsberechtigte mit einer von ihm ausgewählten BV-Kasse einen Beitrittsvertrag abzuschließen.“
  * § 53 Abs 1 Satz 3: „Kommt er der Verpflichtung zur Auswahl der BV-Kasse (2. Satz) nicht spätestens nach sechs Monaten ab dem Beginn seiner Pflichtversicherung (§ 49 Abs. 2) nach, ist das Zuweisungsverfahren nach § 27a einzuleiten.“
  * § 53 Abs 2: „Hat eine Schlichtungsstelle gemäß § 9 Abs. 2 über die Auswahl der BV-Kasse entschieden, hat der Anwartschaftsberechtigte eine BV-Kasse nach Abs. 1 2. Satz auszuwählen.“
  * § 53 Abs 3 Satz 1: „Der Beitrittsvertrag hat insbesondere zu enthalten:“
  * § 53 Abs 4: „Für die Kündigung des Beitrittsvertrages durch den Anwartschaftsberechtigten oder die BV-Kasse oder die einvernehmliche Beendigung des Beitrittsvertrages gilt § 12 Abs. 1 bis 3.“
* **§ 54 BMSVG** (`NOR40094135`):
  * § 54: „Der Anwartschaftsberechtigte ist verpflichtet, der BV-Kasse über alle für das Vertragsverhältnis und für die Verwaltung der Anwartschaft maßgebenden Umstände unverzüglich wahrheitsgemäß Auskunft zu erteilen.“
* **§ 60 BMSVG** (`NOR40263095`):
  * § 60 Abs 2 Satz 1: „Die Anwartschaftsberechtigten sind jährlich zum Stand 31. Dezember des vorangegangenen Geschäftsjahres binnen drei Monaten, nachdem die Daten der BV-Kasse vom Dachverband zur Verfügung gestellt wurden, über“
  * § 60 Abs 2 Schlussteil: „Sofern der Zinsertrag (Z 5) nicht effektiv der Anwartschaft aus der Selbständigenvorsorge (Z 6) gutgeschrieben wurde, ist ein Hinweis auf diesen Umstand und darauf, dass dieser Zinsertrag nur im Falle einer entsprechenden Verfügung gemäß § 58 im Einklang mit den Zinsgarantiebedingungen zur Auszahlung gelangt, aufzunehmen.“
  * § 60 Abs 3 Satz 1: „Der Anwartschaftsberechtigte ist zwei Jahre nach der Ruhendstellung der Gewerbeausübung, nach dem Erlöschen der die Pflichtversicherung in der Krankenversicherung nach dem GSVG begründenden Berechtigung oder der Beendigung der betrieblichen Tätigkeit, die eine Verfügung nach § 58 Abs. 1 begründet, binnen eines Monats nach der Verständigung über die Ruhendstellung oder Beendigung durch den Dachverband von der BV-Kasse schriftlich über die Verfügungsmöglichkeiten gemäß den §§ 55 Abs. 4 und 58 Abs. 1 zu informieren.“
  * § 60 Abs 5: „Die BV-Kasse haftet für die Richtigkeit der Kontonachrichten auf der Grundlage der von den Sozialversicherungsträgern im Wege des Dachverbandes zu Verfügung gestellten Daten.“
  * § 60 Abs 6 Satz 1: „Werden für eine Anwartschaft nach der Ruhendstellung der Gewerbeausübung, nach dem Erlöschen der die Pflichtversicherung in der Krankenversicherung nach dem GSVG begründenden Berechtigung oder der Beendigung der betrieblichen Tätigkeit für einen ununterbrochenen Zeitraum von mindestens zwölf Monaten ab dem Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde, keine Beiträge geleistet, ist dem Anwartschaftsberechtigten abweichend von Abs. 2 jeweils nach jedem dritten Bilanzstichtag, gerechnet ab jenem Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde, eine Kontonachricht zu übermitteln.“
* **§ 62 BMSVG** (`NOR40210219`):
  * § 62 Abs 1 Einleitung: „(Verfassungsbestimmung) Die Bestimmungen des 5. Teiles gelten für die Selbständigenvorsorge,“
  * § 62 Abs 1 Z 1: „von Personen, die in der Pensionsversicherung nach § 2 GSVG pflichtversichert sind, aufgrund einer Ausnahme gemäß § 5 GSVG oder einer Pflichtversicherung in der Krankenversicherung nach dem ASVG aber nicht der Pflichtversicherung in der Krankenversicherung nach § 2 GSVG unterliegen, oder“
  * § 62 Abs 1 Schlussteil: „Der Selbständige kann sich im Rahmen der Selbständigenvorsorge nach diesem Teil durch Abschluss eines Beitrittsvertrages zur Beitragsleistung an eine BV-Kasse verpflichten.“
  * § 62 Abs 2 Satz 1: „Auf die Selbständigenvorsorge sind die Bestimmungen des 2. Teiles mit Ausnahme folgender Regelungen anzuwenden: §§ 18 Abs. 3, 25, 27 Abs. 1 bis 3 und 8, 27a.“
  * § 62 Abs 3: „Auf die Selbständigenvorsorge sind die Bestimmungen des 1. (ausgenommen die §§ 4 und 5), 3. und 4. Teiles, falls nicht anderes bestimmt ist, nicht anzuwenden.“
* **§ 64 BMSVG** (`NOR40210220`):
  * § 64 Abs 1 Satz 1: „Der Selbständige (§ 62) kann sich bis zum 31. Dezember 2008 durch Abschluss eines Beitrittsvertrages (§ 65) zu einer monatlichen Beitragsleistung für die Dauer der Pflichtversicherung (§ 62 Abs. 1 Z 1, 2, 3 oder 6) oder der Berufsausübung (§ 62 Abs. 1 Z 4 oder 5) in Höhe von 1,53 vH der Beitragsgrundlage nach Abs. 3 an eine von ihm ausgewählte BV-Kasse verpflichten.“
  * § 64 Abs 1 Satz 2: „Ein Selbständiger, dessen Pflichtversicherung oder Berufsausübung nach dem 31. Dezember 2007 beginnt, kann sich innerhalb eines Jahres nach dem erstmaligen Beginn der Pflichtversicherung oder der Berufsausübung zur Beitragsleistung im Sinne des 1. Satzes verpflichten.“
  * § 64 Abs 2: „Ein Einstellen, Aussetzen oder Einschränken der Beitragsleistung für die Dauer der Pflichtversicherung oder der Berufsausübung bis zur Inanspruchnahme einer Eigenpension aus der gesetzlichen Pensionsversicherung oder einer Wohlfahrtseinrichtung einer Kammer der freien Berufe ist nicht zulässig.“
  * § 64 Abs 3 Z 1: „für Selbständige im Sinne des § 62 Abs. 1 Z 1 und 3 die nach den §§ 25, 25a, 26 und 35a GSVG maßgebliche Beitragsgrundlage ohne Nachbemessung;“
  * § 64 Abs 3 Z 3: „für Selbständige im Sinne des § 62 Abs. 1 Z 4 und Z 5 der sich aus § 48 GSVG ergebende Betrag;“
* **§ 65 BMSVG** (`NOR40263097`):
  * § 65 Abs 2 Z 7: „Art und Berechnungsweise der Barauslagen, die die BV-Kasse gemäß § 26 Abs. 3 Z 1 oder § 70 verrechnen darf.“
* **§ 66 BMSVG** (`NOR40094147`):
  * § 66: „Der Anwartschaftsberechtigte ist verpflichtet, der BV-Kasse über alle für das Vertragsverhältnis und für die Verwaltung der Anwartschaft maßgebenden Umstände unverzüglich wahrheitsgemäß Auskunft zu erteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: OGH zu ‚BMSVG § 52‘ 0 (Normsuche in Rechtssätzen) und Suchwort ‚Selbständigenvorsorge‘ in Rechtssätzen 0, in den Entscheidungstexten 2 (10Ob49/24i, 2Ob180/24w; soweit angesehen zu diesen Paragrafen nichts); VwGH zu ‚Selbständigenvorsorge‘ 2 Rechtssätze, VfGH 2.

* **Ra 2016/08/0059** (VwGH, 9. Dezember 2020; `ECLI:AT:VWGH:2020:RA2016080059.L04`): »Nach der soeben aufgezeigten Rechtslage hat die Sozialversicherungsanstalt der Selbständigen im übertragenen Wirkungsbereich die Beiträge zur Selbständigenvorsorge nach dem BMSVG festzustellen, vorzuschreiben, unter allfälliger Ausstellung von Rückstandsausweisen einzubringen und letztlich an die betreffende BV-Kasse zu überweisen.«
* **B2038/08** (VfGH, 26. Februar 2009; `ECLI:AT:VFGH:2009:B2038.2008`), Beschluss über die aufschiebende Wirkung: »Kommt der Versicherte seiner Verpflichtung zur Auswahl der Betriebsvorsorge-Kasse nicht binnen sechs Monaten ab diesem Zeitpunkt nach, so ist das Zuweisungsverfahren nach §27a BMSVG einzuleiten.«
* Ro 2024/08/0002 (VwGH, 30. Juni 2025) betrifft die Vorschreibung offener Beiträge nach § 6 und verweist auf Ra 2016/08/0059; für diese Bestimmungen trägt sie nichts Weiteres bei.

## Befunde

* **Sechs Monate für die Kasse (`bmsvg_selbst_kasse_sechs_monate`):** Wer keine Kasse für Mitarbeiter hat, muss binnen sechs Monaten ab Beginn der Pflichtversicherung selbst wählen.
* **Ende mit dem Tag vor der Pension (`bmsvg_beitrag_endet_vor_der_pension`):** Weiterzahlen nur, wer es binnen eines Monats ab Verständigung schriftlich erklärt.
* **Pension schon vor 2014 (`bmsvg_altpensionist_zahlt_weiter`):** Dort ist es umgekehrt: Man zahlt weiter, außer man hat bis 31. Dezember 2014 schriftlich erklärt, nicht mehr zu zahlen.
* **Vorläufige Grundlage gilt (`bmsvg_vorlaeufige_grundlage_ohne_nachbemessung`):** Der Beitrag wird nicht nachbemessen.
* **Freiwillig nur ein Jahr lang (`bmsvg_freiberufler_ein_jahr`):** Freiberufler und Bauern können sich nur binnen eines Jahres ab dem erstmaligen Beginn verpflichten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 52 Abs 2 Satz 3 nennt ‚insbesondere‘ zwei Fälle; ob weitergeleitete Beiträge in anderen Fällen zurückkommen, ist damit offen.
* § 53 Abs 1 regelt den Fall nicht, dass eine Pflicht zur Auswahl bestand, aber weder ein Vertrag noch eine Zuweisung vorliegt. Das Modell antwortet `offen`.
* § 60 Abs 5 schreibt „zu Verfügung“ (statt „zur Verfügung“), so schon im BGBl. I Nr. 102/2007; ohne Folge.
* § 65 Abs 2 Z 7 nennt neben § 26 Abs 3 Z 1 auch § 70; § 70 verweist selbst auf § 26, ein falsches Ziel ist es nicht.

## Annahmen

Ob jemand seine Eigenpension ‚zum Zeitpunkt des Inkrafttretens‘ (1. Jänner 2014) bezieht, liest das Modell so: Inanspruchnahme vor dem 1. Jänner 2014 fällt unter § 73 Abs 23, ab dem 2. Jänner 2014 unter § 52 Abs 1a; genau am 1. Jänner 2014 ist es `offen`. Beträge in Cent, der Beitrag wird wie bei den Arbeitnehmern abgerundet. Fristen rücken an freien Tagen nach der materiellen Fristenregel (`inFrist`). Die Vertragsangaben gelten für Verträge in der geltenden Fassung. Der Wortlaut von § 60 Abs 4 und 6 stimmt mit § 25 Abs 4 und 6 überein, dort wird gerechnet (`Kontonachricht25`).

## Nicht modelliert

* @nicht-modelliert p49/t1/satz1: Verfassungsbestimmung zur Zuständigkeit des Bundes; kein prüfbarer Sachverhalt.
* @nicht-modelliert p49/t1/satz2: Vollziehung durch Bundesbehörden; kein prüfbarer Sachverhalt.
* @nicht-modelliert p50/abs2: Ersetzt nur die Begriffe im 2. Teil.
* @nicht-modelliert p50/abs3: Datenübermittlung zwischen Versicherungsanstalt und Kassen, ohne Folge für die versicherte Person.
* @nicht-modelliert p52/abs2/satz1: Zuständigkeit zum Vorschreiben und Überweisen.
* @nicht-modelliert p52/abs2/satz4: Verweis auf die Meldepflichten des GSVG (§§ 18 bis 23 GSVG).
* @nicht-modelliert p52/abs2/satz5: Verweis auf die Einziehung nach dem GSVG.
* @nicht-modelliert p52/abs2/satz6: Verfahrensart für die Feststellung der Beitragspflicht.
* @nicht-modelliert p52/abs4/satz2: Verweis auf die Exekutionsordnung für die Pfändung.
* @nicht-modelliert p59/t1: Berechtigung der Kassen, Beiträge des 4. Teils anzunehmen.
* @nicht-modelliert p60/abs1/satz1: Kontoführungspflicht der Kasse, ohne Voraussetzung oder Folge.
* @nicht-modelliert p60/abs1/satz2: Zweck des Kontos und sein Inhalt ‚wesentliche Daten‘.
* @nicht-modelliert p60/abs2/s1/satz2: Begriffsbestimmung der wesentlichen Daten.
* @nicht-modelliert p60/abs5: Haftung für die Richtigkeit auf Grundlage gemeldeter Daten, ohne Umfang oder Voraussetzung.
* @nicht-modelliert p61/t1: Veranlagung in der bestehenden Veranlagungsgemeinschaft; kein prüfbarer Fall.
* @nicht-modelliert p62/abs2/satz2: Verweis mit Datenmaßgabe zur Einhebung durch Versicherungsträger.
* @nicht-modelliert p62/abs4: Ersetzt nur die Begriffe im 2. Teil.
* @nicht-modelliert p62/abs5/satz1: Verfassungsbestimmung zur Zuständigkeit des Bundes; kein prüfbarer Sachverhalt.
* @nicht-modelliert p62/abs5/satz2: Vollziehung durch Bundesbehörden; kein prüfbarer Sachverhalt.
* @nicht-modelliert p64/abs5/satz2: Verweis auf die Einziehung nach dem BSVG.
* @nicht-modelliert p64/abs5/satz3: Verweis auf die Meldepflichten des BSVG (§§ 16 bis 21 BSVG).
* @nicht-modelliert p64/abs5/satz5: Verfahrensart für die Feststellung der Leistungsverpflichtung.
* @nicht-modelliert p64/abs6/satz2: Verweis auf das Notarversorgungsgesetz für Fälligkeit und Meldung.
* @nicht-modelliert p64/abs7/satz2: Vermerk des RIS zur Aufhebung des früheren Abs 8, kein Normtext.
* @nicht-modelliert p64/abs9/satz2: Verweis auf die Exekutionsordnung für die Pfändung.
* @nicht-modelliert p65/abs1: Pflicht zum Abschluss eines Vertrags; die Frist steht in § 64 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49 bis 54, 59 bis 66 BMSVG, VwGH Ra 2016/08/0059 | `bmsvg_selbst_kasse_sechs_monate`, `bmsvg_beitrag_endet_vor_der_pension`, `bmsvg_altpensionist_zahlt_weiter`, `bmsvg_vorlaeufige_grundlage_ohne_nachbemessung`, `bmsvg_freiberufler_ein_jahr`

namespace AustrianLawLean.BMSVG.Selbstaendigenvorsorge49

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)

/-- § 73 Abs 8: Die Selbständigenvorsorge gilt ab 1. Jänner 2008. -/
def beginnAb : Datum := ⟨2008, 1, 1⟩

/-! ## Wer und was gilt (§§ 49, 50, 62) -/

/-- Krankenversicherung nach dem GSVG, für § 49 Abs 2. -/
inductive Krankenversicherung where
  | nach2
  | nach3Abs1Z2
  | nach14a
  | nach14b
  | keine
  deriving DecidableEq, Repr

/-- § 49 Abs 2: Gehört jemand zum 4. Teil (Pflichtbeiträge)? Pflichtversichert nach § 2 GSVG, ohne die
    Gruppen der §§ 3 Abs 1 Z 2, 14a und 14b.
    @key p49/abs2 -/
def gehoertZumViertenTeil (kv : Krankenversicherung) : Bool := kv == .nach2

/-- Die freiwillige Gruppe des 5. Teils. -/
inductive Gruppe where
  | gsvgPensionOhneKrankenversicherung
  | bauern
  | freiberuflerFsvg
  | notar
  | rechtsanwalt
  | ziviltechniker
  deriving DecidableEq, Repr

/-- Die Merkmale zu § 62 Abs 1. -/
structure Person62 where
  pvNach2Gsvg : Bool
  ausnahme5Gsvg : Bool
  kvNachAsvg : Bool
  kvNach2Gsvg : Bool
  pvNach2Bsvg : Bool
  pvNach2Fsvg : Bool
  notarEinbezogen : Bool
  inRechtsanwaltsliste : Bool
  ziviltechniker : Bool
  deriving DecidableEq, Repr

/-- § 62 Abs 1 Z 1 bis 6: In welche Gruppen fällt die Person? (Mehrere sind möglich.)
    @key p62/abs1/satz1
    @key p62/abs1/z1
    @key p62/abs1/z2
    @key p62/abs1/z3
    @key p62/abs1/z4
    @key p62/abs1/z5
    @key p62/abs1/z6
    @key p62/abs1/s1 -/
def gruppen62 (p : Person62) : List Gruppe :=
  (if p.pvNach2Gsvg && (p.ausnahme5Gsvg || p.kvNachAsvg) && !p.kvNach2Gsvg
    then [Gruppe.gsvgPensionOhneKrankenversicherung] else []) ++
  (if p.pvNach2Bsvg then [.bauern] else []) ++
  (if p.pvNach2Fsvg then [.freiberuflerFsvg] else []) ++
  (if p.notarEinbezogen then [.notar] else []) ++
  (if p.inRechtsanwaltsliste then [.rechtsanwalt] else []) ++
  (if p.ziviltechniker then [.ziviltechniker] else [])

/-- Der Teil des Gesetzes, nach dem jemand versichert ist. -/
inductive Teil where
  | vierter
  | fuenfter
  deriving DecidableEq, Repr

/-- § 49 Abs 2 und § 62 Abs 2: Gilt eine Stelle des 2. Teils (§§ 18 bis 45a)? Ausgenommen sind § 18 Abs 3,
    § 25 und § 27 Abs 1 bis 3 und 8, im 5. Teil auch § 27a. Außerhalb des 2. Teils: `none`.
    @key p49/abs2
    @key p62/abs2/satz1 -/
def zweiterTeilGilt (t : Teil) (paragraf absatz : Nat) (lit27a : Bool) : Option Bool :=
  if paragraf < 18 || 45 < paragraf then none else
    some (!((paragraf == 18 && absatz == 3) || paragraf == 25 ||
      (paragraf == 27 && !lit27a && ([1, 2, 3, 8].contains absatz)) ||
      (t == .fuenfter && paragraf == 27 && lit27a)))

/-- § 50 Abs 1 und § 62 Abs 3: Gilt eine Stelle des 1. Teils? Nur §§ 4 und 5, im 4. Teil auch § 11 Abs 3
    und 4; dazu § 12 Abs 1 bis 3, auf den §§ 53 Abs 4 und 65 Abs 3 verweisen.
    @key p50/abs1/satz1
    @key p50/abs1/satz2
    @key p62/abs3/satz1
    @key p62/abs3/satz2 -/
def ersterTeilGilt (t : Teil) (paragraf absatz : Nat) : Bool :=
  paragraf == 4 || paragraf == 5 || (t == .vierter && paragraf == 11 && (absatz == 3 || absatz == 4)) ||
    (paragraf == 12 && (absatz == 1 || absatz == 2 || absatz == 3))

/-- § 51 Z 1 und § 63 Z 1: Anwartschaftsberechtigt ist, wer zum jeweiligen Teil gehört und Beiträge zu
    leisten hat (4. Teil) oder leistet (5. Teil).
    @key p51/t1/satz1
    @key p51/z1
    @key p63/t1/satz1
    @key p63/z1 -/
def anwartschaftsberechtigt (gehoertZumTeil leistetBeitraege : Bool) : Bool := gehoertZumTeil && leistetBeitraege

/-- § 51 Z 3 und § 63 Z 3: Dauerhafter Datenträger: persönlich gerichtete Informationen können so
    gespeichert, für angemessene Dauer eingesehen und unverändert wiedergegeben werden. Was angemessen
    ist, ist eine Wertung.
    @key p51/z3
    @key p63/z3 -/
def dauerhafterDatentraeger (persoenlichGerichtet speicherbar : Bool) (angemesseneDauer : Wertung)
    (unveraendert : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (persoenlichGerichtet && speicherbar && unveraendert)) angemesseneDauer

/-! ## Beitrag (§§ 52, 64) -/

/-- § 52 Abs 3: Grundlage: Gilt eine vorläufige Grundlage (§ 25a GSVG), so diese ohne Nachbemessung,
    sonst die der Krankenversicherung.
    @key p52/abs3 -/
def grundlageCent (vorlaeufigeCent : Option Nat) (krankenversicherungCent : Nat) : Nat :=
  vorlaeufigeCent.getD krankenversicherungCent

/-- § 52 Abs 1 und § 64 Abs 1: monatlicher Beitrag von 1,53 vH der Grundlage (Cent, `Abfertigung`);
    vor 2008 `none`. `grundlage` ist die nach § 52 Abs 3 geltende Beitragsgrundlage nach dem GSVG, also
    schon auf die dortige Höchstbeitragsgrundlage begrenzt (`GSVG.Beitragsgrundlage.hbgMonat`).
    @key p52/abs1 -/
def beitragCent (monat : Datum) (grundlage : Nat) : Option Nat :=
  abStichtag beginnAb monat (Abfertigung.laufenderBeitrag grundlage)

/-- Die Eigenpension, die § 52 Abs 1a betrifft. -/
structure Pension where
  inanspruchnahme : Datum
  verstaendigung : Option Datum
  weiterzahlenErklaert : Option Datum
  ausstiegErklaert : Option Datum
  schriftlich : Bool
  weggefallen : Bool
  deriving DecidableEq, Repr

/-- § 52 Abs 1a Satz 1: Kommt die schriftliche Weiterzahlungserklärung binnen eines Monats ab
    Verständigung? Vor der Verständigung abgegeben: `offen`.
    @key p52/abs1a/satz1 -/
def weiterzahlenRechtzeitig (k : Fristkalender) (verstaendigung erklaert : Datum) (schriftlich : Bool) : Wertung :=
  if !schriftlich then .nein
  else if Datum.lt erklaert verstaendigung then .offen
  else inFrist k (verstaendigung.plusMonate 1) erklaert

/-- § 73 Abs 23 Satz 4 und 5: Wer die Eigenpension vor 2014 bezog, zahlt weiter, außer bei einer
    schriftlichen Erklärung bis 31. Dezember 2014; dann endet die Pflicht mit dem Ende des Monats, in dem
    sie einlangt. Solange die Erklärung noch kommen kann und der Tag nach dem Monat von `heute` liegt:
    `offen`. Eine Erklärung vor 2014: `offen`. -/
def beitragspflichtAltpension (k : Fristkalender) (tag heute : Datum) (erklaert : Option Datum)
    (schriftlich : Bool) : Wertung :=
  let offeneWirkung : Wertung :=
    if inFrist k ⟨2014, 12, 31⟩ heute = .nein || Datum.le tag (KassenAuswahl9.monatsEndeNach heute 0) then .ja
    else .offen
  match erklaert with
  | some e =>
    if !schriftlich then offeneWirkung
    else if Datum.lt e ⟨2014, 1, 1⟩ then .offen
    else if inFrist k ⟨2014, 12, 31⟩ e = .ja then
      (if Datum.le tag (KassenAuswahl9.monatsEndeNach e 0) then .ja else .nein)
    else offeneWirkung
  | none => offeneWirkung

/-- § 52 Abs 1 und 1a, § 73 Abs 23: Besteht am Tag `tag` die Beitragspflicht? Nur für die nach § 49 Abs 2
    Pflichtversicherten. Bei Eigenpension vor 2014 gilt `beitragspflichtAltpension`. Ab 2014 bezogen: Sie
    endet mit dem Vortag, außer bei rechtzeitiger Erklärung; fällt die Pension weg, tritt sie wieder ein.
    Läuft die Monatsfrist am Tag `heute` noch, ist ohne wirksame Erklärung alles `offen` (auch nach einer
    nur mündlichen), ebenso ohne Verständigung. Inanspruchnahme genau am 1. Jänner 2014: `offen`. Vor
    2008: `offen`.
    @key p52/abs1
    @key p52/abs1a/satz1
    @key p52/abs1a/satz2 -/
def beitragspflicht (k : Fristkalender) (tag heute : Datum) (kv : Krankenversicherung) (p : Option Pension) : Wertung :=
  if Datum.lt tag beginnAb then .offen
  else if !gehoertZumViertenTeil kv then .nein
  else match p with
    | none => .ja
    | some r =>
      if Datum.lt tag ⟨2014, 1, 1⟩ || Datum.lt tag r.inanspruchnahme || r.weggefallen then .ja
      else if Datum.lt r.inanspruchnahme ⟨2014, 1, 1⟩ then
        beitragspflichtAltpension k tag heute r.ausstiegErklaert r.schriftlich
      else if r.inanspruchnahme = ⟨2014, 1, 1⟩ then .offen
      else match r.verstaendigung, r.weiterzahlenErklaert with
        | none, _ => .offen
        | some v, some e =>
          let w := weiterzahlenRechtzeitig k v e r.schriftlich
          if w = .nein && inFrist k (v.plusMonate 1) heute != .nein then .offen else w
        | some v, none => if inFrist k (v.plusMonate 1) heute = .nein then .nein else .offen

/-- § 52 Abs 2 Satz 3: Weitergeleitete Beiträge werden bei rückwirkendem Wegfall der Pflichtversicherung
    oder der Beitragspflicht nicht zurückerstattet; für andere Gründe sagt ‚insbesondere‘ nichts Festes. Vor 2014
    (§ 73 Abs 23): `offen`.
    @key p52/abs2/satz3 -/
def erstattung (tag : Datum) (weitergeleitet rueckwirkenderWegfall : Bool) : Wertung :=
  seit ⟨2014, 1, 1⟩ tag (if weitergeleitet && rueckwirkenderWegfall then .nein else .offen)

/-- § 52 Abs 2 Satz 2 und § 64 Abs 5 Satz 4: Die Versicherungsanstalt führt bis zum 10. des
    zweitfolgenden Monats nach der vollständigen Zahlung ab. Für die Zahlungen bis Jänner 2009 ordnet
    § 73 Abs 8 anderes an (Beiträge für 2008 bis 10. Februar 2009): `none`.
    @key p52/abs2/satz2
    @key p64/abs5/satz4 -/
def abfuehrenBis (bezahlt : Datum) : Option Datum :=
  let m := (⟨bezahlt.jahr, bezahlt.monat, 10⟩ : Datum).plusMonate 2
  abStichtag ⟨2009, 2, 1⟩ bezahlt ⟨m.jahr, m.monat, 10⟩

/-- § 52 Abs 2 Satz 7: Wurde für die Mitarbeiter schon eine Kasse gewählt, sind alle zugeordneten
    Dienstgeberkontonummern zu melden. Sonst sagt der Satz nichts (`offen`).
    @key p52/abs2/satz7 -/
def kontonummernMeldungErfuellt (kasseFuerMitarbeiterGewaehlt alleGemeldet : Bool) : Wertung :=
  if kasseFuerMitarbeiterGewaehlt then Wertung.ofBool alleGemeldet else .offen

/-- § 52 Abs 4 Satz 1 und § 64 Abs 9 Satz 1: Der Teil der Abtretung oder Verpfändung, über den man nicht
    verfügen kann, ist unwirksam.
    @key p52/abs4/satz1
    @key p64/abs9/satz1 -/
def unwirksamerTeilCent (abgetretenCent verfuegbarCent : Nat) : Nat := abgetretenCent - verfuegbarCent

/-! ## Kasse und Vertrag (§§ 53, 65) -/

/-- Welche Kasse gilt. -/
inductive Kasse where
  | dieselbeWieFuerMitarbeiter
  | selbstWaehlen
  | offen
  deriving DecidableEq, Repr

/-- § 53 Abs 1 und 2: Wer für Mitarbeiter schon eine Kasse hat, bleibt dort; hat eine Schlichtungsstelle
    über die Kasse entschieden oder bestand keine Wahlpflicht nach § 9, wählt man selbst. Sonst: `offen`.
    @key p53/abs1/satz1
    @key p53/abs1/satz2
    @key p53/abs2 -/
def kassenWahl (wahlpflichtNach9 vertragOderZuweisung schlichtungsstelleEntschieden : Bool) : Kasse :=
  if schlichtungsstelleEntschieden then .selbstWaehlen
  else if vertragOderZuweisung then .dieselbeWieFuerMitarbeiter
  else if !wahlpflichtNach9 then .selbstWaehlen
  else .offen

/-- § 53 Abs 1 Satz 3 und § 50 Abs 4: Ist das Zuweisungsverfahren einzuleiten? Sechs Monate ab Beginn der
    Pflichtversicherung, ohne Schlichtungsstelle (`KassenZuweisung27a.einleiten`). Ohne eigene Wahlpflicht
    `nein`; offene Kassenfrage oder Beginn vor 2008: `offen`.
    @key p53/abs1/satz3
    @key p50/abs4 -/
def zuweisungNoetig (k : Fristkalender) (w : Kasse) (beginn heute : Datum) (vertrag : Option Datum) : Wertung :=
  if Datum.lt beginn beginnAb then .offen
  else match w with
    | .dieselbeWieFuerMitarbeiter => .nein
    | .offen => .offen
    | .selbstWaehlen => KassenZuweisung27a.einleiten k beginn heute vertrag .keines

/-- Die Pflichtangaben eines Beitrittsvertrags. -/
inductive Vertragsangabe where
  | kasse
  | veranlagungspolitik
  | kuendigung
  | verwaltungskosten
  | meldepflichten
  | zinsgarantie
  | dienstgeberkontonummern
  | barauslagen
  deriving DecidableEq, Repr

/-- § 53 Abs 3 Z 1 bis 8 und § 65 Abs 2 Z 1 bis 7: was der Vertrag mindestens enthalten muss. Die
    Zinsgarantie nur, wenn es eine gibt; die Dienstgeberkontonummern nur im 4. Teil.
    @key p53/abs3/satz1
    @key p53/abs3/z1
    @key p53/abs3/z2
    @key p53/abs3/z3
    @key p53/abs3/z4
    @key p53/abs3/z5
    @key p53/abs3/z6
    @key p53/abs3/z7
    @key p53/abs3/z8
    @key p65/abs2/satz1
    @key p65/abs2/z1
    @key p65/abs2/z2
    @key p65/abs2/z3
    @key p65/abs2/z4
    @key p65/abs2/z5
    @key p65/abs2/z6
    @key p65/abs2/z7 -/
def fehlendeVertragsangaben (t : Teil) (mitZinsgarantie : Bool) (enthalten : List Vertragsangabe) :
    List Vertragsangabe :=
  ([Vertragsangabe.kasse, .veranlagungspolitik, .kuendigung, .verwaltungskosten, .meldepflichten] ++
    (if mitZinsgarantie then [Vertragsangabe.zinsgarantie] else []) ++
    (if t == Teil.vierter then [Vertragsangabe.dienstgeberkontonummern] else []) ++ [Vertragsangabe.barauslagen]).filter
    (fun a => !enthalten.contains a)

/-- § 54 und § 66, wortgleich: Die Auskunft ist unverzüglich und wahrheitsgemäß zu geben; die Pflicht
    gilt für maßgebende Umstände, sonst sagt die Stelle nichts.
    @key p54/t1
    @key p66/t1 -/
def auskunftErfuellt (massgeblich : Bool) (unverzueglich : Wertung) (wahrheitsgemaess : Bool) : Wertung :=
  if massgeblich then Wertung.und unverzueglich (Wertung.ofBool wahrheitsgemaess) else .offen

/-! ## Freiwillige Vorsorge (§ 64) -/

/-- § 64 Abs 1 Satz 1 und 2: Kann man sich am Tag `abschluss` verpflichten? Bis 31. Dezember 2008, oder bei
    erstmaligem Beginn nach 2007 innerhalb eines Jahres danach. Vor 2008, vor dem Beginn und bei
    Ziviltechnikern vor 2013 (damals § 64 Abs 8): `offen`.
    @key p64/abs1/satz1
    @key p64/abs1/satz2 -/
def beitrittMoeglich (k : Fristkalender) (g : Gruppe) (erstmaligerBeginn abschluss : Datum) : Wertung :=
  if Datum.lt abschluss beginnAb || Datum.lt abschluss erstmaligerBeginn then .offen
  else if g == .ziviltechniker && Datum.lt abschluss ⟨2013, 1, 1⟩ then .offen
  else Wertung.oder (inFrist k ⟨2008, 12, 31⟩ abschluss)
    (if Datum.lt ⟨2007, 12, 31⟩ erstmaligerBeginn then inFrist k (erstmaligerBeginn.plusJahre 1) abschluss
     else .nein)

/-- Woran die Dauer der Beiträge hängt. -/
inductive Dauer where
  | pflichtversicherung
  | berufsausuebung
  deriving DecidableEq, Repr

/-- § 64 Abs 1 Satz 1: Bei Notaren und Rechtsanwälten die Berufsausübung, sonst die Pflichtversicherung.
    @key p64/abs1/satz1 -/
def dauerNach : Gruppe → Dauer
  | .notar | .rechtsanwalt => .berufsausuebung
  | _ => .pflichtversicherung

/-- § 64 Abs 2: Einstellen, Aussetzen oder Einschränken ist bis zur Inanspruchnahme einer Eigenpension
    aus der gesetzlichen Pensionsversicherung oder einer Wohlfahrtseinrichtung einer Kammer der freien
    Berufe (`eigenpension`) unzulässig, solange die Pflichtversicherung oder Berufsausübung dauert; danach
    sagt der Absatz nichts.
    @key p64/abs2 -/
def aussetzenZulaessig (verpflichtet dauertNoch eigenpension : Bool) : Wertung :=
  if verpflichtet && dauertNoch && !eigenpension then .nein else .offen

/-- Woraus die Beitragsgrundlage des 5. Teils kommt. -/
inductive Grundlage where
  | gsvgOhneNachbemessung
  | bsvgOhneNachbemessung
  | gsvgParagraf48
  | fsvgOhneNachbemessung
  deriving DecidableEq, Repr

/-- § 64 Abs 3 Z 1 bis 4: die Grundlage je Gruppe (nur benannt, nicht gerechnet). Ziviltechniker vor
    2013: `none`, damals galt eine andere Regel.
    @key p64/abs3/satz1
    @key p64/abs3/z1
    @key p64/abs3/z2
    @key p64/abs3/z3
    @key p64/abs3/z4 -/
def grundlageDerGruppe (g : Gruppe) (monat : Datum) : Option Grundlage :=
  match g with
  | .gsvgPensionOhneKrankenversicherung | .freiberuflerFsvg => some .gsvgOhneNachbemessung
  | .bauern => some .bsvgOhneNachbemessung
  | .notar | .rechtsanwalt => some .gsvgParagraf48
  | .ziviltechniker => abStichtag ⟨2013, 1, 1⟩ monat .fsvgOhneNachbemessung

/-- Wer die Beiträge einhebt. -/
inductive Stelle where
  | versicherungsanstaltNachGsvg
  | versicherungsanstaltNachBsvg
  | versorgungsanstaltNotariat
  | bvKasse
  deriving DecidableEq, Repr

/-- § 64 Abs 4 bis 7: Z 1, 3 und 6 wie im 4. Teil, Bauern nach dem BSVG, Notare durch die
    Versorgungsanstalt, Rechtsanwälte durch die Kasse selbst. Ziviltechniker vor 2013: `none`.
    @key p64/abs4
    @key p64/abs5/satz1
    @key p64/abs6/satz1
    @key p64/abs7/satz1 -/
def einhebungDurch (g : Gruppe) (monat : Datum) : Option Stelle :=
  match g with
  | .gsvgPensionOhneKrankenversicherung | .freiberuflerFsvg => some .versicherungsanstaltNachGsvg
  | .ziviltechniker => abStichtag ⟨2013, 1, 1⟩ monat .versicherungsanstaltNachGsvg
  | .bauern => some .versicherungsanstaltNachBsvg
  | .notar => some .versorgungsanstaltNotariat
  | .rechtsanwalt => some .bvKasse

/-! ## Kontonachricht (§ 60) -/

/-- § 73 Abs 39: § 60 in der geltenden Fassung ab 1. Oktober 2024. -/
def fassung60Ab : Datum := ⟨2024, 10, 1⟩

/-- § 60 Abs 2 Satz 1: Die Nachricht kommt binnen drei Monaten, nachdem die Daten beim Dachverband zur
    Verfügung standen. Vor dem 1. Oktober 2024: `offen`.
    @key p60/abs2/satz1
    @key p60/abs2/s1/satz1 -/
def nachrichtRechtzeitig (k : Fristkalender) (datenDa informiert : Datum) : Wertung :=
  seit fassung60Ab datenDa (inFrist k (datenDa.plusMonate 3) informiert)

/-- Die Angaben der Kontonachricht und der Auszahlungsinformation. -/
inductive Kontoangabe where
  | anwartschaftZumStichtag
  | beitraegeDesJahres
  | barauslagenUndKosten
  | veranlagungsergebnisse
  | zinsertrag
  | anwartschaftInsgesamt
  | veranlagungspolitik
  | veranlagungen
  deriving DecidableEq, Repr

/-- § 60 Abs 2 Z 1 bis 6 und Schlussteil Satz 3, Abs 3 Satz 2: Welche Angaben fehlen? Die Auszahlung
    braucht nur Z 1 bis 5. Der Zinsertrag nur mit Zinsgarantie (wie § 25). Vor dem 1. Oktober 2024: `none`.
    @key p60/abs2/z1
    @key p60/abs2/z2
    @key p60/abs2/z3
    @key p60/abs2/z4
    @key p60/abs2/z5
    @key p60/abs2/z6
    @key p60/abs2/s1/satz3
    @key p60/abs3/satz2 -/
def fehlendeKontoangaben (versandt : Datum) (beiAuszahlung mitZinsgarantie : Bool)
    (enthalten : List Kontoangabe) : Option (List Kontoangabe) :=
  abStichtag fassung60Ab versandt <|
    ([Kontoangabe.anwartschaftZumStichtag, .beitraegeDesJahres, .barauslagenUndKosten, .veranlagungsergebnisse] ++
      (if mitZinsgarantie then [Kontoangabe.zinsertrag] else []) ++
      (if beiAuszahlung then [] else [Kontoangabe.anwartschaftInsgesamt, Kontoangabe.veranlagungspolitik, Kontoangabe.veranlagungen])).filter
      (fun a => !enthalten.contains a)

/-- § 60 Abs 2 Schlussteil Satz 4: Wurde der Zinsertrag ‚auf Basis der gewährten Zinsgarantie‘ (Z 5) nicht
    gutgeschrieben, ist darauf hinzuweisen. Ohne Zinsgarantie, bei Gutschrift und vor dem 1. Oktober 2024
    (Tag des Versands) sagt die Stelle nichts (`offen`).
    @key p60/abs2/s1/satz4 -/
def zinsertragHinweisPflicht (versandt : Datum) (mitZinsgarantie gutgeschrieben : Bool) : Wertung :=
  seit fassung60Ab versandt (if mitZinsgarantie && !gutgeschrieben then .ja else .offen)

/-- § 60 Abs 3 Satz 1: Die Information über die Verfügungen ‚zwei Jahre nach‘ dem Ruhen, Erlöschen oder
    Ende (`ereignisAm`), ‚binnen eines Monats nach der Verständigung‘. Liegt die Verständigung vor dem
    zweiten Jahrestag, fallen die beiden Anknüpfungen auseinander: `offen`.
    @key p60/abs3/satz1 -/
def verfuegungsInfoRechtzeitig (k : Fristkalender) (ereignisAm verstaendigung informiert : Datum) : Wertung :=
  seit fassung60Ab verstaendigung (if Datum.lt verstaendigung (ereignisAm.plusJahre 2) then .offen
    else inFrist k (verstaendigung.plusMonate 1) informiert)

/-! ## Sätze und Beispiele -/

/-- § 49 Abs 2: Pflichtversichert nach § 2 GSVG ja, die drei Ausnahmen und ohne GSVG nein. -/
theorem bmsvg_vierter_teil_nur_paragraf2 :
    gehoertZumViertenTeil .nach2 = true ∧ gehoertZumViertenTeil .nach3Abs1Z2 = false ∧
    gehoertZumViertenTeil .nach14a = false ∧ gehoertZumViertenTeil .nach14b = false ∧
    gehoertZumViertenTeil .keine = false := by decide

/-- Sechs Monate ab Beginn: am letzten Tag nichts, am Tag danach Zuweisung; mit eigener Kasse gar nicht. -/
theorem bmsvg_selbst_kasse_sechs_monate :
    zuweisungNoetig argKalender (kassenWahl false false false) ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none = .nein ∧
    zuweisungNoetig argKalender (kassenWahl false false false) ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none = .ja ∧
    zuweisungNoetig argKalender (kassenWahl true true false) ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none = .nein ∧
    zuweisungNoetig argKalender (kassenWahl true true true) ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none = .ja := by
  decide +kernel

/-- Die vorläufige Grundlage gilt, auch wenn die Krankenversicherung später höher ist. -/
theorem bmsvg_vorlaeufige_grundlage_ohne_nachbemessung :
    grundlageCent (some 200000) 300000 = 200000 ∧ grundlageCent none 300000 = 300000 ∧
    beitragCent ⟨2026, 1, 1⟩ (grundlageCent (some 200000) 300000) = some 3060 := by decide

/-- Pension ab 1. März: bis Ende Februar Beiträge; ab März nur mit rechtzeitiger schriftlicher
    Erklärung oder wenn die Pension wegfällt. -/
theorem bmsvg_beitrag_endet_vor_der_pension :
    let p : Pension := ⟨⟨2026, 3, 1⟩, some ⟨2026, 3, 10⟩, none, none, false, false⟩
    beitragspflicht argKalender ⟨2026, 2, 28⟩ ⟨2026, 5, 1⟩ .nach2 (some p) = .ja ∧
    beitragspflicht argKalender ⟨2026, 3, 1⟩ ⟨2026, 4, 10⟩ .nach2 (some p) = .offen ∧
    beitragspflicht argKalender ⟨2026, 3, 1⟩ ⟨2026, 4, 11⟩ .nach2 (some p) = .nein ∧
    beitragspflicht argKalender ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ .nach2
      (some { p with weiterzahlenErklaert := some ⟨2026, 4, 10⟩, schriftlich := true }) = .ja ∧
    beitragspflicht argKalender ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ .nach2 (some { p with weggefallen := true }) = .ja ∧
    beitragspflicht argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ .nach2
      (some { p with weiterzahlenErklaert := some ⟨2026, 3, 12⟩, schriftlich := false }) = .offen ∧
    beitragspflicht argKalender ⟨2026, 3, 1⟩ ⟨2026, 4, 11⟩ .nach2
      (some { p with weiterzahlenErklaert := some ⟨2026, 3, 12⟩, schriftlich := false }) = .nein := by
  decide +kernel

/-- Pension seit 2013: Ohne Ausstiegserklärung wird weiter gezahlt; mit einer schriftlichen bis Ende 2014
    endet die Pflicht mit dem Monatsletzten. -/
theorem bmsvg_altpensionist_zahlt_weiter :
    let p : Pension := ⟨⟨2013, 1, 1⟩, none, none, none, true, false⟩
    let a : Pension := { p with ausstiegErklaert := some ⟨2014, 5, 12⟩ }
    beitragspflicht argKalender ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2 (some p) = .ja ∧
    beitragspflicht argKalender ⟨2014, 5, 31⟩ ⟨2026, 1, 1⟩ .nach2 (some a) = .ja ∧
    beitragspflicht argKalender ⟨2014, 6, 1⟩ ⟨2026, 1, 1⟩ .nach2 (some a) = .nein ∧
    beitragspflicht argKalender ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2 (some { a with schriftlich := false }) = .ja ∧
    beitragspflicht argKalender ⟨2015, 2, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with ausstiegErklaert := some ⟨2014, 12, 31⟩ }) = .nein ∧
    beitragspflicht argKalender ⟨2015, 2, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with ausstiegErklaert := some ⟨2015, 1, 2⟩ }) = .ja ∧
    beitragspflicht argKalender ⟨2015, 2, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with ausstiegErklaert := some ⟨2013, 12, 31⟩ }) = .offen ∧
    beitragspflicht argKalender ⟨2014, 6, 30⟩ ⟨2014, 6, 1⟩ .nach2 (some p) = .ja ∧
    beitragspflicht argKalender ⟨2014, 7, 1⟩ ⟨2014, 6, 1⟩ .nach2 (some p) = .offen ∧
    beitragspflicht argKalender ⟨2014, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2 (some { p with inanspruchnahme := ⟨2013, 12, 31⟩ })
      = .ja ∧
    beitragspflicht argKalender ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2 (some { p with inanspruchnahme := ⟨2014, 1, 1⟩ })
      = .offen ∧
    beitragspflicht argKalender ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with inanspruchnahme := ⟨2014, 1, 2⟩, verstaendigung := some ⟨2014, 1, 10⟩ }) = .nein := by
  decide +kernel

/-- Verpflichten kann man sich nur binnen eines Jahres nach dem erstmaligen Beginn (oder bis Ende 2008). -/
theorem bmsvg_freiberufler_ein_jahr :
    beitrittMoeglich argKalender .freiberuflerFsvg ⟨2023, 3, 1⟩ ⟨2024, 3, 1⟩ = .ja ∧
    beitrittMoeglich argKalender .freiberuflerFsvg ⟨2023, 3, 1⟩ ⟨2024, 3, 2⟩ = .nein ∧
    beitrittMoeglich argKalender .bauern ⟨2000, 3, 1⟩ ⟨2008, 12, 31⟩ = .ja ∧
    beitrittMoeglich argKalender .bauern ⟨2000, 3, 1⟩ ⟨2009, 1, 1⟩ = .nein := by decide +kernel

/-- § 51 Z 2 und § 63 Z 2: Beiträge ohne Verwaltungskosten, dazu übertragene Anwartschaft und
    Veranlagungsergebnisse; die Anwartschaft ist mit derselben Summe wie bei Arbeitnehmern gerechnet.
    @key p51/z2
    @key p63/z2 -/
theorem bmsvg_selbststaendige_anwartschaft :
    GeltungBegriffe2.anwartschaftCent ⟨1000, 100, 0, 0, 0, 50, -30⟩ = 920 := by decide

/-- § 53 Abs 4 und § 65 Abs 3 verweisen auf § 12 Abs 1 bis 3: die Kündigung braucht sechs Monate Abstand zum
    Bilanzstichtag, sonst wirkt sie nicht.
    @key p53/abs4
    @key p65/abs3 -/
theorem bmsvg_beitrittsvertrag_kuendigung_wie_12 :
    KassenAuswahl9.beendigungWirksam .kuendigung true true true ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧
    KassenAuswahl9.beendigungWirksam .kuendigung true true true ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = .nein := by
  decide +kernel

/-- § 60 Abs 4 wie § 25 Abs 4: kostenlos auf Datenträger oder Website, auf Verlangen Papier.
    @key p60/abs4/satz1
    @key p60/abs4/z1
    @key p60/abs4/z2
    @key p60/abs4/s1 -/
theorem bmsvg_selbst_kontoweg_wie_25 :
    Kontonachricht25.kontoWegErfuellt ⟨2025, 1, 1⟩ .website true false = .ja ∧
    Kontonachricht25.kontoWegErfuellt ⟨2025, 1, 1⟩ .website false false = .nein ∧
    Kontonachricht25.abs3ElektronischZulaessig ⟨2025, 1, 1⟩ false true = .nein := by decide +kernel

/-- § 60 Abs 6 wie § 25 Abs 6: nach zwölf Monaten ohne Beitrag nur jeder dritte Stichtag, bei mehr als
    30 Euro Änderung doch, mit elektronischem Zugriff jährlich ein Kontoauszug.
    @key p60/abs6/satz1
    @key p60/abs6/satz2
    @key p60/abs6/satz3 -/
theorem bmsvg_ruhend_selbst_wie_25 :
    Kontonachricht25.leistungAmStichtag ⟨⟨2025, 12, 31⟩, true, 12, 1, 0, false⟩ = some .nichts ∧
    Kontonachricht25.leistungAmStichtag ⟨⟨2025, 12, 31⟩, true, 12, 3, 0, false⟩ = some .kontonachricht ∧
    Kontonachricht25.leistungAmStichtag ⟨⟨2025, 12, 31⟩, true, 12, 1, 3001, false⟩ = some .kontonachricht ∧
    Kontonachricht25.leistungAmStichtag ⟨⟨2025, 12, 31⟩, true, 12, 1, 0, true⟩ = some .kontoauszug ∧
    Kontonachricht25.leistungAmStichtag ⟨⟨2025, 12, 31⟩, true, 11, 1, 0, false⟩ = some .kontonachricht := by
  decide +kernel

example :
    gruppen62 ⟨true, false, true, false, false, false, false, false, false⟩ = [.gsvgPensionOhneKrankenversicherung] ∧
    gruppen62 ⟨true, true, false, false, false, false, false, false, false⟩ = [.gsvgPensionOhneKrankenversicherung] ∧
    gruppen62 ⟨true, true, true, true, false, false, false, false, false⟩ = [] ∧
    gruppen62 ⟨true, false, false, false, false, false, false, false, false⟩ = [] ∧
    gruppen62 ⟨false, true, true, false, true, false, false, false, false⟩ = [.bauern] ∧
    gruppen62 ⟨false, false, false, false, false, true, true, true, true⟩
      = [.freiberuflerFsvg, .notar, .rechtsanwalt, .ziviltechniker] ∧
    zweiterTeilGilt .vierter 18 3 false = some false ∧ zweiterTeilGilt .vierter 18 2 false = some true ∧
    zweiterTeilGilt .vierter 25 1 false = some false ∧ zweiterTeilGilt .vierter 27 2 false = some false ∧
    zweiterTeilGilt .vierter 27 8 false = some false ∧ zweiterTeilGilt .vierter 27 4 false = some true ∧
    zweiterTeilGilt .vierter 27 1 true = some true ∧ zweiterTeilGilt .fuenfter 27 1 true = some false ∧
    zweiterTeilGilt .vierter 6 1 false = none ∧ zweiterTeilGilt .vierter 14 2 false = none ∧
    zweiterTeilGilt .vierter 17 1 false = none ∧ zweiterTeilGilt .vierter 45 1 false = some true ∧
    zweiterTeilGilt .vierter 46 1 false = none ∧
    ersterTeilGilt .vierter 4 1 = true ∧ ersterTeilGilt .vierter 11 3 = true ∧ ersterTeilGilt .fuenfter 11 3 = false ∧
    ersterTeilGilt .fuenfter 5 1 = true ∧ ersterTeilGilt .vierter 14 2 = false ∧ ersterTeilGilt .fuenfter 12 1 = true ∧
    ersterTeilGilt .fuenfter 12 4 = false ∧ anwartschaftsberechtigt true true = true ∧
    anwartschaftsberechtigt true false = false ∧ anwartschaftsberechtigt false true = false ∧
    dauerhafterDatentraeger true true .ja true = .ja ∧ dauerhafterDatentraeger true true .offen true = .offen ∧
    dauerhafterDatentraeger false true .ja true = .nein ∧ dauerhafterDatentraeger true false .ja true = .nein ∧
    dauerhafterDatentraeger true true .ja false = .nein := by decide

example :
    beitragCent ⟨2007, 12, 31⟩ 100000 = none ∧ beitragCent ⟨2008, 1, 1⟩ 100000 = some 1530 ∧
    erstattung ⟨2014, 1, 1⟩ true true = .nein ∧ erstattung ⟨2013, 12, 31⟩ true true = .offen ∧
    erstattung ⟨2026, 1, 1⟩ true false = .offen ∧ erstattung ⟨2026, 1, 1⟩ false true = .offen ∧
    abfuehrenBis ⟨2026, 1, 31⟩ = some ⟨2026, 3, 10⟩ ∧ abfuehrenBis ⟨2026, 11, 3⟩ = some ⟨2027, 1, 10⟩ ∧
    abfuehrenBis ⟨2009, 2, 1⟩ = some ⟨2009, 4, 10⟩ ∧ abfuehrenBis ⟨2009, 1, 31⟩ = none ∧
    kontonummernMeldungErfuellt true true = .ja ∧ kontonummernMeldungErfuellt true false = .nein ∧
    kontonummernMeldungErfuellt false false = .offen ∧
    unwirksamerTeilCent 500 300 = 200 ∧ unwirksamerTeilCent 200 300 = 0 ∧
    kassenWahl true false false = .offen ∧ kassenWahl false false true = .selbstWaehlen ∧
    zuweisungNoetig argKalender .offen ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ none = .offen ∧
    zuweisungNoetig argKalender .selbstWaehlen ⟨2007, 1, 1⟩ ⟨2027, 1, 1⟩ none = .offen ∧
    zuweisungNoetig argKalender .selbstWaehlen ⟨2026, 1, 15⟩ ⟨2027, 1, 1⟩ (some ⟨2026, 7, 15⟩) = .nein ∧
    auskunftErfuellt true .ja true = .ja ∧ auskunftErfuellt true .nein true = .nein ∧
    auskunftErfuellt true .ja false = .nein ∧ auskunftErfuellt false .ja true = .offen ∧
    aussetzenZulaessig true true false = .nein ∧ aussetzenZulaessig true true true = .offen ∧
    aussetzenZulaessig true false false = .offen ∧ aussetzenZulaessig false true false = .offen ∧
    dauerNach .notar = .berufsausuebung ∧ dauerNach .rechtsanwalt = .berufsausuebung ∧
    dauerNach .ziviltechniker = .pflichtversicherung ∧ dauerNach .bauern = .pflichtversicherung := by
  decide +kernel

example :
    fehlendeVertragsangaben .vierter true [] = [.kasse, .veranlagungspolitik, .kuendigung, .verwaltungskosten,
      .meldepflichten, .zinsgarantie, .dienstgeberkontonummern, .barauslagen] ∧
    fehlendeVertragsangaben .fuenfter false [] = [.kasse, .veranlagungspolitik, .kuendigung,
      .verwaltungskosten, .meldepflichten, .barauslagen] ∧
    fehlendeVertragsangaben .fuenfter false [.kasse, .veranlagungspolitik, .kuendigung, .verwaltungskosten,
      .meldepflichten, .barauslagen] = [] ∧
    grundlageDerGruppe .gsvgPensionOhneKrankenversicherung ⟨2026, 1, 1⟩ = some .gsvgOhneNachbemessung ∧
    grundlageDerGruppe .bauern ⟨2026, 1, 1⟩ = some .bsvgOhneNachbemessung ∧
    grundlageDerGruppe .notar ⟨2026, 1, 1⟩ = some .gsvgParagraf48 ∧
    grundlageDerGruppe .ziviltechniker ⟨2013, 1, 1⟩ = some .fsvgOhneNachbemessung ∧
    grundlageDerGruppe .ziviltechniker ⟨2012, 12, 31⟩ = none ∧
    einhebungDurch .freiberuflerFsvg ⟨2026, 1, 1⟩ = some .versicherungsanstaltNachGsvg ∧
    einhebungDurch .ziviltechniker ⟨2012, 12, 31⟩ = none ∧
    einhebungDurch .bauern ⟨2026, 1, 1⟩ = some .versicherungsanstaltNachBsvg ∧
    einhebungDurch .notar ⟨2026, 1, 1⟩ = some .versorgungsanstaltNotariat ∧
    einhebungDurch .rechtsanwalt ⟨2026, 1, 1⟩ = some .bvKasse ∧
    beitrittMoeglich argKalender .ziviltechniker ⟨2011, 1, 1⟩ ⟨2012, 12, 31⟩ = .offen ∧
    beitrittMoeglich argKalender .ziviltechniker ⟨2012, 1, 1⟩ ⟨2013, 1, 2⟩ = .ja ∧
    beitrittMoeglich argKalender .ziviltechniker ⟨2012, 1, 1⟩ ⟨2013, 1, 3⟩ = .nein ∧
    beitrittMoeglich argKalender .notar ⟨2007, 12, 31⟩ ⟨2009, 1, 1⟩ = .nein ∧
    beitrittMoeglich argKalender .notar ⟨2008, 1, 1⟩ ⟨2009, 1, 1⟩ = .ja ∧
    beitrittMoeglich argKalender .notar ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ = .offen ∧
    beitrittMoeglich argKalender .notar ⟨2000, 1, 1⟩ ⟨2007, 12, 31⟩ = .offen := by decide +kernel

example :
    nachrichtRechtzeitig argKalender ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .ja ∧
    nachrichtRechtzeitig argKalender ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .nein ∧
    nachrichtRechtzeitig argKalender ⟨2024, 9, 30⟩ ⟨2024, 10, 1⟩ = .offen ∧
    fehlendeKontoangaben ⟨2026, 1, 1⟩ false false [] = some [.anwartschaftZumStichtag, .beitraegeDesJahres,
      .barauslagenUndKosten, .veranlagungsergebnisse, .anwartschaftInsgesamt, .veranlagungspolitik,
      .veranlagungen] ∧
    fehlendeKontoangaben ⟨2026, 1, 1⟩ true true [.anwartschaftZumStichtag] = some [.beitraegeDesJahres,
      .barauslagenUndKosten, .veranlagungsergebnisse, .zinsertrag] ∧
    fehlendeKontoangaben ⟨2024, 9, 30⟩ true true [] = none ∧
    zinsertragHinweisPflicht ⟨2026, 1, 1⟩ true false = .ja ∧ zinsertragHinweisPflicht ⟨2026, 1, 1⟩ true true = .offen ∧
    zinsertragHinweisPflicht ⟨2026, 1, 1⟩ false false = .offen ∧
    zinsertragHinweisPflicht ⟨2024, 9, 30⟩ true false = .offen ∧
    zinsertragHinweisPflicht ⟨2024, 10, 1⟩ true false = .ja ∧
    verfuegungsInfoRechtzeitig argKalender ⟨2023, 1, 1⟩ ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩ = .ja ∧
    verfuegungsInfoRechtzeitig argKalender ⟨2023, 1, 1⟩ ⟨2026, 1, 15⟩ ⟨2026, 2, 17⟩ = .nein ∧
    verfuegungsInfoRechtzeitig argKalender ⟨2025, 1, 1⟩ ⟨2025, 1, 15⟩ ⟨2027, 1, 15⟩ = .offen ∧
    verfuegungsInfoRechtzeitig argKalender ⟨2024, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩ = .ja ∧
    weiterzahlenRechtzeitig argKalender ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ true = .offen ∧
    weiterzahlenRechtzeitig argKalender ⟨2026, 3, 10⟩ ⟨2026, 3, 20⟩ false = .nein ∧
    beitragspflicht argKalender ⟨2007, 12, 31⟩ ⟨2026, 6, 1⟩ .nach2 none = .offen ∧
    beitragspflicht argKalender ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .nach14a none = .nein ∧
    beitragspflicht argKalender ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .nach2 none = .ja ∧
    beitragspflicht argKalender ⟨2013, 12, 31⟩ ⟨2026, 6, 1⟩ .nach2 (some ⟨⟨2013, 1, 1⟩, none, none, none, false, false⟩) = .ja ∧
    beitragspflicht argKalender ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .nach2 (some ⟨⟨2025, 1, 1⟩, none, none, none, false, false⟩) = .offen := by
  decide +kernel

/-- Randfälle zu § 73 Abs 23 und § 60 Abs 3: Ende der Erklärungsfrist, erster Tag 2014, Inanspruchnahme am
    1. Jänner 2014, Verständigung im zweiten Jahr. -/
example :
    let p : Pension := ⟨⟨2013, 1, 1⟩, none, none, none, true, false⟩
    beitragspflicht argKalender ⟨2030, 1, 1⟩ ⟨2014, 12, 31⟩ .nach2 (some p) = .offen ∧
    beitragspflicht argKalender ⟨2030, 1, 1⟩ ⟨2015, 1, 1⟩ .nach2 (some p) = .ja ∧
    beitragspflicht argKalender ⟨2014, 2, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with ausstiegErklaert := some ⟨2014, 1, 1⟩ }) = .nein ∧
    beitragspflicht argKalender ⟨2013, 12, 31⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with ausstiegErklaert := some ⟨2013, 12, 31⟩ }) = .ja ∧
    beitragspflicht argKalender ⟨2014, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with ausstiegErklaert := some ⟨2013, 12, 31⟩ }) = .offen ∧
    beitragspflicht argKalender ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ .nach2
      (some { p with inanspruchnahme := ⟨2014, 1, 1⟩, verstaendigung := some ⟨2014, 1, 10⟩ }) = .offen ∧
    verfuegungsInfoRechtzeitig argKalender ⟨2025, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .offen := by decide +kernel

/-- Randfälle: ausgenommene Absätze und jeder Stichtag am ersten Tag. -/
example :
    zweiterTeilGilt .vierter 27 1 false = false ∧ zweiterTeilGilt .vierter 27 3 false = false ∧
    ersterTeilGilt .vierter 11 4 = true ∧ ersterTeilGilt .vierter 11 2 = false ∧ ersterTeilGilt .vierter 11 5 = false ∧
    ersterTeilGilt .vierter 13 3 = false ∧ ersterTeilGilt .vierter 10 3 = false ∧
    ersterTeilGilt .fuenfter 12 2 = true ∧ ersterTeilGilt .fuenfter 12 3 = true ∧
    weiterzahlenRechtzeitig argKalender ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ true = .ja ∧
    weiterzahlenRechtzeitig argKalender ⟨2026, 3, 10⟩ ⟨2026, 4, 14⟩ true = .nein ∧
    beitragspflicht argKalender ⟨2008, 1, 1⟩ ⟨2026, 6, 1⟩ .nach2 none = .ja ∧
    beitragspflicht argKalender ⟨2014, 1, 1⟩ ⟨2026, 6, 1⟩ .nach2 (some ⟨⟨2014, 6, 1⟩, none, none, none, false, false⟩)
      = .ja ∧
    zuweisungNoetig argKalender .selbstWaehlen ⟨2008, 1, 1⟩ ⟨2008, 7, 2⟩ none = .ja ∧
    beitrittMoeglich argKalender .bauern ⟨2000, 1, 1⟩ ⟨2008, 1, 1⟩ = .ja ∧
    beitrittMoeglich argKalender .bauern ⟨2026, 1, 2⟩ ⟨2026, 1, 2⟩ = .ja ∧
    beitrittMoeglich argKalender .ziviltechniker ⟨2012, 6, 1⟩ ⟨2013, 1, 1⟩ = .ja ∧
    einhebungDurch .ziviltechniker ⟨2013, 1, 1⟩ = some .versicherungsanstaltNachGsvg ∧
    nachrichtRechtzeitig argKalender ⟨2024, 10, 1⟩ ⟨2024, 10, 2⟩ = .ja ∧
    verfuegungsInfoRechtzeitig argKalender ⟨2020, 1, 1⟩ ⟨2024, 9, 30⟩ ⟨2024, 10, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.BMSVG.Selbstaendigenvorsorge49
