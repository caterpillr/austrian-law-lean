import AustrianLawLean.JGG.Geltung
import AustrianLawLean.StVG.Aufschub
import AustrianLawLean.StVG.VerpflegungKleidungHaftraum
import AustrianLawLean.StVG.PaketeUndBesuche
import AustrianLawLean.StVG.Arbeitsverguetung

/-!
# Jugendstrafvollzug (§§ 51 bis 60 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 51 (`NOR12040899`), § 52 (`NOR40281178`), § 53 (`NOR12034476`), § 54 (`NOR40221721`), § 55 (`NOR40221722`), § 56 (`NOR40168022`), § 57 (`NOR40250215`), § 57a (`NOR40250218`), § 58 (`NOR40281179`), § 59 (`NOR12034482`), § 60 (`NOR40145200`).

Als frühere Fassungen gelesen (historisch): § 52 `NOR40016964`, `NOR40177415`, `NOR40250214`; § 55 `NOR40078645`, `NOR40168021`; § 56 `NOR40078646`; § 57 `NOR40078647`, `NOR40168023`; § 58 `NOR40177416`.

Zitate:
* **§ 51 JGG 1988** (`NOR12040899`):
  * § 51: „Soweit sich aus den Bestimmungen dieses Bundesgesetzes nichts anderes ergibt, gelten für den Vollzug von Freiheitsstrafen an Jugendlichen die allgemeinen Vorschriften für den Strafvollzug.“
* **§ 52 JGG 1988** (`NOR40281178`):
  * § 52 Satz 1: „Einem Jugendlichen oder einem Erwachsenen vor Vollendung des einundzwanzigsten Lebensjahres ist unter den allgemeinen Voraussetzungen des § 6 des Strafvollzugsgesetzes- StVG, BGBl. Nr. 144/1969, ein Aufschub des Vollzuges einer Freiheitsstrafe, deren Ausmaß drei Jahre nicht übersteigt, zur Förderung des späteren Fortkommens (§ 6 Abs. 1 Z 2 StVG) auch für die Dauer von mehr als einem Jahr zu gestatten, wenn dies notwendig ist, um dem Verurteilten den Abschluss seiner Berufsausbildung zu ermöglichen.“
  * § 52 Satz 2: „Für die Dauer des Aufschubes kann Bewährungshilfe angeordnet werden.“
* **§ 53 JGG 1988** (`NOR12034476`):
  * § 53 Satz 1: „Im Jugendstrafvollzug sollen die Gefangenen zu einem den Gesetzen und den Erfordernissen des Gemeinschaftslebens entsprechenden Verhalten erzogen werden.“
  * § 53 Satz 2: „Wenn es die Dauer der Strafe zuläßt, sollen sie in einem ihren Kenntnissen, Fähigkeiten und tunlichst auch ihrer bisherigen Tätigkeit und ihren Neigungen entsprechenden Beruf ausgebildet werden.“
* **§ 54 JGG 1988** (`NOR40221721`):
  * § 54 Satz 1: „Die mit der Behandlung von jugendlichen Gefangenen betrauten Personen haben über pädagogisches Verständnis zu verfügen und über die wichtigsten für ihre Tätigkeit in Betracht kommenden Erkenntnisse der Pädagogik, Psychologie und Psychiatrie unterrichtet zu sein.“
  * § 54 Satz 2: „Die Bundesministerin für Justiz hat ein diesen Kriterien entsprechendes Fortbildungsangebot sicherzustellen, an der die mit jugendlichen Gefangenen betrauten Personen regelmäßig teilzunehmen haben.“
* **§ 55 JGG 1988** (`NOR40221722`):
  * § 55 Abs 1: „Freiheitsstrafen an Jugendlichen sind in den dafür bestimmten Sonderanstalten, in anderen Anstalten zum Vollzug von Freiheitsstrafen womöglich in besonderen Abteilungen, zu vollziehen.“
  * § 55 Abs 2 Satz 1: „Jugendliche Strafgefangene sind von erwachsenen Strafgefangenen, die nicht dem Jugendstrafvollzug unterstellt sind, zu trennen.“
  * § 55 Abs 2 Satz 2: „Von der Trennung kann jedoch abgesehen werden, soweit den Umständen nach weder eine schädliche Beeinflussung noch eine sonstige Benachteiligung der jugendlichen Strafgefangenen zu besorgen ist.“
  * § 55 Abs 3 Satz 1: „Dem Vollzug an jugendlichen Strafgefangenen in dafür bestimmten Sonderanstalten oder besonderen Abteilungen anderer Anstalten zum Vollzug von Freiheitsstrafen dürfen, soweit davon weder eine schädliche Beeinflussung noch eine sonstige Benachteiligung der jugendlichen Strafgefangenen zu besorgen ist,“
  * § 55 Abs 3 Z 1: „erwachsene Strafgefangene unter zweiundzwanzig Jahren unterstellt werden und“
  * § 55 Abs 3 Z 2 Satz 1: „Strafgefangene, die im Jugendstrafvollzug anzuhalten sind, bis zur Vollendung des vierundzwanzigsten Lebensjahres unterstellt bleiben.“
  * § 55 Abs 3 Z 2 Satz 2: „Ist im Zeitpunkt der Vollendung des vierundzwanzigsten Lebensjahres voraussichtlich nur noch ein Strafrest von nicht mehr als einem Jahr zu vollstrecken oder wäre die Überstellung in eine für den Vollzug von Freiheitsstrafen an Erwachsenen bestimmte Anstalt den Umständen nach mit besonderen Nachteilen für den Strafgefangenen verbunden, so kann der Strafgefangene auch noch zur Vollstreckung des Strafrestes dem Jugendstrafvollzug unterstellt bleiben.“
  * § 55 Abs 3 Z 2 Satz 3: „In keinem Fall darf ein Strafgefangener, der das siebenundzwanzigste Lebensjahr vollendet hat, dem Jugendstrafvollzug unterstellt bleiben.“
  * § 55 Abs 4 Satz 1: „Die Entscheidung darüber, ob erwachsene Strafgefangene dem Jugendstrafvollzug unterstellt werden sollen, steht dem Bundesministerium für Justiz zu, das von Amts wegen oder auf Antrag des Verurteilten, eines seiner Angehörigen oder des Leiters der Anstalt zum Vollzug von Freiheitsstrafen, in der der Verurteilte angehalten wird, zu entscheiden hat.“
  * § 55 Abs 4 Satz 2: „Der Leiter dieser Anstalt ist, wenn der Antrag nicht von ihm gestellt wurde, zu hören.“
  * § 55 Abs 5: „Die Entscheidung darüber, ob ein erwachsener Strafgefangener dem Jugendstrafvollzug unterstellt bleiben soll, steht dem Anstaltsleiter zu, wenn der Strafgefangene die Freiheitsstrafe voraussichtlich noch vor Vollendung des zweiundzwanzigsten Lebensjahres verbüßt haben wird, sonst dem Bundesministerium für Justiz.“
  * § 55 Abs 6 Satz 1: „Alle für jugendliche Strafgefangene geltenden Bestimmungen sind auf die dem Jugendstrafvollzug unterstellten älteren Strafgefangenen anzuwenden.“
  * § 55 Abs 6 Satz 2: „Diese sind jedoch auf ihr Ansuchen durch den Anstaltsleiter vom Schulunterricht zu befreien.“
* **§ 56 JGG 1988** (`NOR40168022`):
  * § 56 Abs 1 Satz 1: „Freiheitsstrafen, deren Strafzeit sechs Monate übersteigt, sind in Sonderanstalten zu vollziehen, es sei denn, daß die Aufgaben des Jugendstrafvollzuges in einer anderen Anstalt besser wahrgenommen werden können.“
  * § 56 Abs 1 Satz 2: „Hat jedoch der Verurteilte im Zeitpunkt des Strafantrittes das achtzehnte Lebensjahr vollendet, so kann die Freiheitsstrafe auch in einer allgemeinen Strafvollzugsanstalt oder in einem gerichtlichen Gefangenenhaus vollzogen werden.“
  * § 56 Abs 1 Satz 3: „Die Bestimmung der Anstalt, in der die Strafe zu vollziehen ist, obliegt dem Bundesministerium für Justiz (§§ 10, 134 des Strafvollzugsgesetzes).“
  * § 56 Abs 1 Satz 4: „Im übrigen richtet sich die Zuständigkeit für den Vollzug von Freiheitsstrafen, die wegen einer Jugendstraftat ausgesprochen werden, nach den allgemeinen Vorschriften.“
  * § 56 Abs 2: „Soweit Sonderanstalten oder besondere Abteilungen für jugendliche Strafgefangene weiblichen Geschlechtes nicht bestehen, sind Freiheitsstrafen an solchen Jugendlichen in den allgemeinen Strafvollzugsanstalten und gerichtlichen Gefangenenhäusern zu vollziehen.“
  * § 56 Abs 3: „Der Entlassungsvollzug an Jugendlichen und an erwachsenen Strafgefangenen, die dem Jugendstrafvollzug unterstellt sind, kann auch in gerichtlichen Gefangenenhäusern erfolgen (§ 10 Abs. 1 Z 2 des Strafvollzugsgesetzes).“
* **§ 57 JGG 1988** (`NOR40250215`):
  * § 57 Satz 1: „Der Vollzug der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher an Jugendlichen hat in den nach § 159 StVG für den Vollzug dieser Maßnahme an Erwachsenen bestimmten Anstalten oder in den für den Strafvollzug an Jugendlichen bestimmten Anstalten oder Abteilungen zu erfolgen.“
  * § 57 Satz 2: „Die Bestimmung der Anstalt obliegt der Bundesministerin für Justiz (§ 161 StVG).“
  * § 57 Satz 3: „§ 55 Abs. 2 bis 6 gilt sinngemäß hinsichtlich der Trennung der im Vollzug dieser vorbeugenden Maßnahme untergebrachten Jugendlichen von Erwachsenen und von jugendlichen Strafgefangenen.“
* **§ 57a JGG 1988** (`NOR40250218`):
  * § 57a Abs 1 Satz 1: „Der Vollzug der strafrechtlichen Unterbringung nach § 21 StGB an Jugendlichen kann auch in gesonderten Bereichen der für den Strafvollzug an Jugendlichen bestimmten Anstalten oder Abteilungen erfolgen, wenn sie dort angemessen behandelt und betreut werden können.“
  * § 57a Abs 1 Satz 2: „Die Bestimmung der Anstalt obliegt der Bundesministerin für Justiz (§ 161 StVG).“
  * § 57a Abs 2 Satz 1: „Bei der strafrechtlichen Unterbringung in den für den Strafvollzug an Jugendlichen bestimmten Anstalten oder Abteilungen darf vorgesehen werden, dass die Untergebrachten Einrichtungen des Strafvollzugs (insbesondere Werkstätten, Schul- und Ausbildungskurse, Freizeiteinrichtungen) gemeinsam mit Strafgefangenen benützen, wenn dadurch kein Nachteil für die Untergebrachten oder für die Strafgefangenen zu befürchten ist.“
  * § 57a Abs 2 Satz 2: „Im Bereich der Haft- und Wohnräume sowie bei der Therapie sind die Untergebrachten jedoch stets von Strafgefangenen zu trennen.“
  * § 57a Abs 3 Satz 1: „Jugendliche sind ihrem Alter und ihrem Reifezustand entsprechend besonders und intensiv zu betreuen und zu behandeln.“
  * § 57a Abs 3 Satz 2: „Ein Facharzt für Kinder- und Jugendpsychiatrie ist beizuziehen.“
  * § 57a Abs 4: „§ 55 Abs. 2 bis 6 gilt sinngemäß hinsichtlich der Trennung der im Vollzug dieser vorbeugenden Maßnahme untergebrachten Jugendlichen von Erwachsenen.“
* **§ 58 JGG 1988** (`NOR40281179`):
  * § 58 Abs 1 Satz 1: „Bei Ausführungen und Überstellungen ist darauf Bedacht zu nehmen, daß der Strafgefangene möglichst nicht vor der Öffentlichkeit bloßgestellt wird.“
  * § 58 Abs 1 Satz 2: „Wenn nicht im einzelnen Fall Bedenken bestehen, sind Ausführungen und Überstellungen von Beamten in Zivilkleidung durchzuführen.“
  * § 58 Abs 1 Satz 3: „Weibliche Gefangene sind nach Möglichkeit von Beamtinnen zu begleiten.“
  * § 58 Abs 2: „Jugendliche Strafgefangene sind ihrer körperlichen Entwicklung entsprechend reichlicher zu verpflegen.“
  * § 58 Abs 3 Satz 1: „Jugendliche Strafgefangene, die nicht im Freien arbeiten, haben täglich, andere jugendliche Strafgefangene an arbeitsfreien Tagen das Recht, sich unter Rücksichtnahme auf ihren Gesundheitszustand zwei Stunden im Freien aufzuhalten, wobei diese Zeit womöglich zur körperlichen Entwicklung durch Leibesübungen, Sport und Spiel zu verwenden ist.“
  * § 58 Abs 3 Satz 2: „Ist eine Bewegung im Freien auf Grund der Witterung ohne Gefahr für die Gesundheit nicht möglich, so ist an ihrer Stelle die Bewegung in den zur Sportausübung geeigneten Räumlichkeiten innerhalb der Anstalt zu ermöglichen.“
  * § 58 Abs 4 Satz 1: „Jugendliche Strafgefangene sind nur mit Arbeiten zu beschäftigen, die auch erzieherisch nützlich sind.“
  * § 58 Abs 4 Satz 2: „Sie sind insbesondere auch zu Arbeiten im Freien heranzuziehen.“
  * § 58 Abs 4 Satz 3: „Zu Arbeiten außerhalb der Anstalt dürfen jugendliche Strafgefangene nur verwendet werden, wenn sie dabei der Öffentlichkeit nicht in einer Weise ausgesetzt sind, die geeignet ist, ihr Ehrgefühl abzustumpfen.“
  * § 58 Abs 4 Satz 4: „Die tägliche Arbeitszeit ist durch mindestens zwei längere Erholungspausen zu unterbrechen.“
  * § 58 Abs 5 Satz 1: „In den Sonderanstalten haben die Strafgefangenen regelmäßigen Unterricht zu erhalten.“
  * § 58 Abs 5 Satz 2: „In anderen Anstalten zum Vollzug von Freiheitsstrafen ist im Jugendstrafvollzug Unterricht zu erteilen, soweit das möglich und tunlich ist.“
  * § 58 Abs 5 Satz 3: „Der Unterricht hat die Beseitigung von Mängeln der Pflichtschulbildung der Strafgefangenen anzustreben und darüber hinaus ihre Allgemeinbildung zu fördern.“
  * § 58 Abs 5 Satz 4: „Die Erfolge des Unterrichtes sind in geeigneter Weise festzustellen.“
  * § 58 Abs 5 Satz 5: „Die Zeit des Unterrichtes ist in die Arbeitszeit einzurechnen.“
  * § 58 Abs 6 Satz 1: „§ 91 StVG ist auf jugendliche Strafgefangene mit der Maßgabe anzuwenden, dass sie einmal im Vierteljahr eine Sendung von Nahrungs- und Genussmitteln im Gewicht von drei Kilogramm oder mehrere solche Sendungen erhalten dürfen, die dieses Gesamtgewicht nicht übersteigen.“
  * § 58 Abs 6 Satz 2: „Die Sendungen dürfen keine Gegenstände enthalten, von denen eine Gefahr für die Gesundheit des jugendlichen Strafgefangenen oder sonst für die Sicherheit und Ordnung in der Anstalt zu befürchten wäre.“
  * § 58 Abs 6 Satz 3: „Diese Sendungen dürfen auch in Abwesenheit des jugendlichen Strafgefangenen geöffnet und geprüft werden.“
  * § 58 Abs 6 Satz 4: „Der zulässige Inhalt solcher Sendungen ist in der Hausordnung (§ 25 StVG) festzulegen.“
  * § 58 Abs 6 Satz 5: „Der Anstaltsleiter kann den betroffenen jugendlichen Strafgefangenen vom Empfang dieser Sendungen im Fall des Missbrauchs ausschließen.“
  * § 58 Abs 6 Satz 6: „In diesem Fall ist § 91 Abs. 2 zweiter Satz StVG sinngemäß anzuwenden.“
  * § 58 Abs 7 Satz 1: „Jugendliche Strafgefangene dürfen wenigstens jede Woche einen Besuch in der Dauer von einer Stunde empfangen.“
  * § 58 Abs 7 Satz 2: „Einem jugendlichen Strafgefangenen ist, soweit die zum Zeitpunkt des Strafantrittes zu verbüßende Strafzeit vier Wochen übersteigt, bei Bedarf zum Zweck des Besuchsempfangs Gelegenheit zum Aufenthalt in einer seinem Wohnsitz nahe gelegenen, zur Anhaltung jugendlicher Strafgefangener geeigneten Justizanstalt in angemessener Dauer zu gewähren, wenn eine Transportmöglichkeit und ein Haftplatz in der gewünschten Vollzugseinrichtung zur Verfügung steht; ein derartiger Besuchsempfang ist bei Strafzeiten bis sechs Monate mindestens einmal, bei längeren Strafzeiten mindestens halbjährlich zu gewähren.“
  * § 58 Abs 7 Satz 3: „Von der besonderen Anstaltseignung kann im Hinblick auf das Alter und den Reifezustand des jugendlichen Strafgefangenen abgesehen werden.“
  * § 58 Abs 7 Satz 4: „§ 98 Abs. 2 zweiter bis vierter Satz StVG sind im Falle eines Einzeltransportes sinngemäß anzuwenden.“
  * § 58 Abs 8: „Jedem in Einzelhaft angehaltenen jugendlichen Strafgefangenen ist täglich mindestens zweimal Gelegenheit zu einem Gespräch zu geben.“
  * § 58 Abs 9: „Die Ordnungsstrafe des Hausarrests darf über jugendliche Strafgefangene nicht verhängt werden.“
  * § 58 Abs 10: „Für die Behandlung Jugendlicher, an denen eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme vollzogen wird, gelten die Abs. 1 bis 9 dem Sinne nach.“
* **§ 59 JGG 1988** (`NOR12034482`):
  * § 59 Satz 1: „Erfordert die Eigenart eines jugendlichen Strafgefangenen ein Abweichen vom regelmäßigen Strafvollzug, so hat der Anstaltsleiter die notwendigen Abweichungen von den Vorschriften des Strafvollzugsgesetzes und dieses Abschnittes anzuordnen.“
  * § 59 Satz 2: „Dabei dürfen jedoch die dem Strafgefangenen eingeräumten Rechte nicht beeinträchtigt werden.“
* **§ 60 JGG 1988** (`NOR40145200`):
  * § 60: „Jugendliche und erwachsene Strafgefangene, die dem Jugendstrafvollzug unterstellt sind, sind zur Leistung eines Beitrages zu den Kosten des Strafvollzuges nach § 32 Abs. 2 zweiter Fall StVG nicht verpflichtet.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 23. Dezember 2026 in den Entscheidungstexten (Justiz, VfGH, VwGH) nach ‚§ N JGG‘ gesucht: § 55 ohne Treffer, § 56 zwei und § 58 ein Treffer (ältere Rechtslage oder anderes Gesetz), § 52 22 Treffer (21 Justiz; der eine beim VwGH betrifft ein anderes Gesetz). Unter der Norm (Justiz): §§ 51 bis 60 ohne Treffer. Zu § 52:

* **OLG Linz 7Bs58/26t** (April 2026): Bei § 52 ist »auf das Alter im Tatzeitpunkt und nicht im Zeitpunkt der Beschlussfassung abzustellen« (dort mit Verweis auf die Literatur).
* **OLG Linz 9Bs188/25y**: Trotz des Wortlauts erfasst § 52 auch Verurteilte, die beim Antrag schon 21 sind; er setzt eine beim Antrag schon bestehende Ausbildung voraus, der bloße Beginn genügt nicht. **OLG Graz 8Bs64/26m** stellt ebenfalls auf die Tatzeit ab; nach Auflösung des Lehrverhältnisses kein Aufschub.
* **OLG Innsbruck 7Bs218/25d**: Kein Raum für § 52, wenn das 21. Lebensjahr längst vollendet ist. Der Beschluss nennt das Alter bei der Tat nicht; dass es unter 21 lag, ist nicht belegt.
* **OGH 15Os21/22k** und **12Os25/12m** (gelesen) erwähnen § 52 nur am Rand und entscheiden die Altersfrage nicht.


## Zahlen des § 58 im Vergleich mit dem Strafvollzugsgesetz

| Regel | JGG | StVG |
|---|---|---|
| Aufenthalt im Freien | zwei Stunden (§ 58 Abs 3) | eine Stunde (§ 43) |
| Besuch je Woche | eine Stunde (§ 58 Abs 7 Satz 1) | eine halbe Stunde, alle sechs Wochen eine Stunde (§ 93 Abs 1) |
| Pakete | einmal im Vierteljahr bis 3 kg Nahrungs- und Genussmittel (§ 58 Abs 6) | im Paketweg nicht zulässig (§ 91 Abs 2) |
| Gespräch in Einzelhaft | zweimal täglich (§ 58 Abs 8) | einmal täglich aufgesucht (§ 125 Abs 1) |
| Hausarrest als Ordnungsstrafe | bis 31. Oktober 2026 höchstens eine Woche, seit 1. November 2026 unzulässig (§ 58 Abs 9) | bis 31. Oktober 2026 höchstens vier Wochen, seit 1. November 2026 höchstens zwei Wochen (§ 114 Abs 1) |

## Spannungen

### § 52: Ob das Alter bei der Tat oder bei der Entscheidung zählt
**Art:** Gerichte

**Wortlaut:** § 52 JGG „Einem Jugendlichen oder einem Erwachsenen vor Vollendung des einundzwanzigsten Lebensjahres“ (`NOR40281178`); wann, sagt er nicht.

**Rechtsprechung:** OLG Linz 7Bs58/26t (16. April 2026) und 9Bs188/25y sowie OLG Graz 8Bs64/26m stellen auf die Tat ab; OLG Innsbruck 7Bs218/25d verneint § 52, weil das 21. Lebensjahr längst vollendet sei, ohne das Alter bei der Tat zu nennen.

**Modell:** bei Tat vor 21 und heute 21 oder älter offen: `aufschubZurAusbildung52` in `jggAufschub_grenze` (`… 20 21 … = some .offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 55 Abs 3 Z 2 Satz 2 erlaubt das Verbleiben über den 24. Geburtstag hinaus; ob die Bedingung ‚soweit keine schädliche Beeinflussung‘ auch dafür gilt, sagt der Text nicht ausdrücklich. Das Modell nimmt sie mit; bei Beeinflussung ist das Ergebnis dort offen.
* § 58 Abs 6 spricht von einer Sendung ‚im Gewicht von drei Kilogramm oder mehreren‘, die dieses Gesamtgewicht nicht übersteigen; gerechnet wird die Summe im Vierteljahr.
* § 52 verlangt die ‚allgemeinen Voraussetzungen‘ des § 6 StVG und erlaubt drei Jahre Strafausmaß; § 6 Abs 1 Z 2 StVG selbst erlaubt bis 31. Oktober 2026 ein Jahr, seit 1. November 2026 zwei Jahre; das Sondermaß geht vor.

## Annahmen

* ‚Jugendliche Strafgefangene‘ sind Gefangene unter 18 (Tag der Frage) und nach § 55 Abs 6 die dem Jugendstrafvollzug unterstellten älteren.
* § 56 Abs 1 erfasst außerdem Ältere, die wegen einer Jugendstraftat (Tat vor 18) verurteilt sind: Satz 2 spricht vom Verurteilten, der beim Strafantritt 18 ist. §§ 57, 57a erfassen nur Jugendliche; § 55 Abs 2 bis 6 gilt dort nur hinsichtlich der Trennung.
* Stichtage: § 52 ab 1. Jänner 2016 (Grenze drei Jahre); § 55 Abs 4 nach dem Tag (Gericht bis 31. Mai 2020), Abs 5 (Vollzugsdirektion bis 30. Juni 2015), § 56 ab 1. Jänner 2007; § 57 ab 1. September 2023, § 57a ab 1. September 2023; § 58 ab 1. Jänner 2016 (ältere Fassungen nicht gerechnet), Abs 9 nach dem Tag; § 59 ab 1. Jänner 1989; § 60 ab 1. Jänner 2013.

## Nicht modelliert

* §§ 51, 53, 54 (Verweis, Programmsätze und Anforderungen an das Personal), § 58 Abs 2 (reichlichere Verpflegung), Abs 10 (vorbeugende Maßnahmen dem Sinne nach), die Fassungen vor den genannten Tagen und die Entscheidung über Anstalt und Abweichungen im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 55, 56, 57, 57a, 58, 59, 60 JGG 1988, §§ 6, 10, 32, 43, 91, 93, 114, 125, 134, 159, 161 StVG | `jggAufschub_grenze`, `jggUnterstellt_grenzen`, `jggPaket_gewicht`

namespace AustrianLawLean.JGG.Jugendstrafvollzug

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/- @nicht-modelliert p51/t1: Verweis auf die allgemeinen Vorschriften für den Strafvollzug, soweit hier nichts anderes bestimmt ist. -/
/- @nicht-modelliert p53/t1/satz1: Erziehungsziel ohne Voraussetzung im Einzelfall. -/
/- @nicht-modelliert p53/t1/satz2: Sollregel zur Berufsausbildung nach Dauer und Neigung; keine Rechenregel. -/
/- @nicht-modelliert p54/t1/satz1: Anforderungen an das Personal ohne Rechtsfolge im Einzelfall. -/
/- @nicht-modelliert p54/t1/satz2: Organisationspflicht zur Fortbildung. -/
/- @nicht-modelliert p56/abs1/satz4: Verweis auf die allgemeinen Vorschriften über die Zuständigkeit. -/
/- @nicht-modelliert p57/t1/satz3: Sinngemäße Geltung des § 55 Abs 2 bis 6 für die Trennung; Verweis. -/
/- @nicht-modelliert p57a/abs3/satz1: Betreuungsauftrag ohne Voraussetzung. -/
/- @nicht-modelliert p57a/abs4: Sinngemäße Geltung des § 55 Abs 2 bis 6; Verweis. -/
/- @nicht-modelliert p58/abs1/satz1: Bedachtnahme darauf, niemanden bloßzustellen; keine Rechenregel. -/
/- @nicht-modelliert p58/abs2: Verpflegungsgebot ohne Maß. -/
/- @nicht-modelliert p58/abs6/satz3: Öffnen auch in Abwesenheit; Befugnis ohne Voraussetzung. -/
/- @nicht-modelliert p58/abs6/satz4: Regelung des Inhalts durch die Hausordnung. -/
/- @nicht-modelliert p58/abs6/satz6: Verweis auf § 91 Abs 2 zweiter Satz StVG. -/
/- @nicht-modelliert p58/abs7/satz3: Absehen von der besonderen Anstaltseignung; Ermessen ohne Voraussetzung im Einzelfall. -/
/- @nicht-modelliert p58/abs7/satz4: Verweis auf § 98 Abs 2 StVG für Einzeltransporte. -/
/- @nicht-modelliert p58/abs4/satz2: Programmsatz (‚insbesondere auch‘ Arbeiten im Freien); er verbietet und verlangt in keinem Einzelfall etwas. -/
/- @nicht-modelliert p58/abs10: Die Abs 1 bis 9 gelten für Untergebrachte dem Sinne nach; Verweis ohne eigene Entscheidung. -/

/-! ## § 55 Abs 6: Für wen die Bestimmungen gelten -/

/-- Gelten die Bestimmungen für jugendliche Strafgefangene? Für unter 18-Jährige (`Geltung.istJugendlichAm`) und für dem Jugendstrafvollzug unterstellte ältere (§ 55 Abs 6 Satz 1).
    @key p55/abs6/satz1 -/
def jugendvollzug (alter : Nat) (unterstellt : Bool) (tag : Datum) : Bool := istJugendlichAm tag alter || unterstellt

/-- § 55 Abs 6 Satz 2: Ist ein dem Jugendstrafvollzug unterstellter älterer Gefangener auf sein Ansuchen vom Schulunterricht zu befreien? Nur auf Ansuchen und nur Ältere.
    @key p55/abs6/satz2 -/
def unterrichtsbefreiung55 (alter : Nat) (unterstellt ansuchen : Bool) (tag : Datum) : Option Bool :=
  if !gilt .bgbl102_2006 tag then none else some (unterstellt && !istJugendlichAm tag alter && ansuchen)

/-! ## § 52: Aufschub zur Berufsausbildung -/

/-- § 52 Satz 1: Ist der Aufschub zur Berufsausbildung (auch über ein Jahr) zu gestatten? Person unter 21 (bei Tat vor 21 und höherem Alter jetzt offen, siehe Spannungen), Ausmaß höchstens drei Jahre, ‚allgemeine Voraussetzungen‘ des § 6 StVG (keine besondere Gefährlichkeit, keine angeordnete Unterbringung, zulässiger Antrag, Förderung des Fortkommens zweckmäßiger als sofortiger Vollzug) und Notwendigkeit für den Abschluss. `none`: vor dem 1. Jänner 2016 (keine Grenze drei Jahre).
    @key p52/t1/satz1 -/
def aufschubZurAusbildung52 (tag : Datum) (alterBeiTat alter : Nat) (besondersGefaehrlich : Wertung) (unterbringungAngeordnet : Bool) (s : Strafzeit)
    (wer : AustrianLawLean.StVG.Aufschub.Antragsteller) (zweckmaessigerAlsSofortigerVollzug notwendigFuerAbschluss : Wertung) : Option Wertung :=
  if !gilt .bgbl154_2015 tag then none
  else some (Wertung.und
    (Wertung.und (Wertung.nicht besondersGefaehrlich) (Wertung.ofBool (!unterbringungAngeordnet)))
    (Wertung.und (Wertung.und
      (if alter < 21 then .ja else if alterBeiTat < 21 then .offen else .nein)
      (Wertung.ofBool (!s.uebersteigt 36 &&
        AustrianLawLean.StVG.Aufschub.antragZulaessig wer (.zweckmaessig zweckmaessigerAlsSofortigerVollzug))))
      (Wertung.und zweckmaessigerAlsSofortigerVollzug notwendigFuerAbschluss)))

/-- § 52 Satz 2: Darf für die Dauer des Aufschubs Bewährungshilfe angeordnet werden? Wenn ein Aufschub nach Satz 1 gewährt ist (‚kann‘); sonst sagt Satz 2 nichts.
    @key p52/t1/satz2 -/
def bewaehrungshilfeBeimAufschub52 (tag : Datum) (aufschubGewaehrt : Bool) : Option Wertung :=
  if !gilt .bgbl154_2015 tag then none else some (if aufschubGewaehrt then .ja else .offen)

/-- **Satz (§ 52):** Drei Jahre genau sind zulässig, ein Monat mehr nicht; unter 21; vor 2016 keine Antwort. -/
theorem jggAufschub_grenze :
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 20 20 .nein false { monate := 36 } .verurteilter .ja .ja = some .ja ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 20 20 .nein false { monate := 36, tage := 1 } .verurteilter .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 21 21 .nein false { monate := 12 } .verurteilter .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 20 21 .nein false { monate := 12 } .verurteilter .ja .ja = some .offen ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 20 21 .nein false { monate := 37 } .verurteilter .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .ja false { monate := 12 } .verurteilter .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .nein true { monate := 12 } .verurteilter .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .nein false { monate := 12 } .standeskoerper .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .nein false { monate := 12 } (.angehoeriger false) .ja .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .nein false { monate := 12 } (.angehoeriger true) .ja .ja = some .ja ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .nein false { monate := 12 } .verurteilter .ja .nein = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 17 17 .nein false { monate := 12 } .verurteilter .nein .ja = some .nein ∧
    aufschubZurAusbildung52 ⟨2015, 12, 31⟩ 17 17 .nein false { monate := 12 } .verurteilter .ja .ja = none ∧
    bewaehrungshilfeBeimAufschub52 ⟨2026, 12, 1⟩ true = some .ja ∧ bewaehrungshilfeBeimAufschub52 ⟨2026, 12, 1⟩ false = some .offen := by
  decide

/-- **Satz (§ 52 und § 6 StVG):** Bis zwei Jahre gibt § 6 StVG denselben Aufschub; zwischen zwei und drei Jahren nur § 52 (Stand 1. Dezember 2026). -/
theorem jggAufschub_und_stvg :
    AustrianLawLean.StVG.Aufschub.aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false { monate := 24 } .verurteilter (.zweckmaessig .ja) = some .ja ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 19 19 .nein false { monate := 24 } .verurteilter .ja .ja = some .ja ∧
    AustrianLawLean.StVG.Aufschub.aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false { monate := 30 } .verurteilter (.zweckmaessig .ja) = some .nein ∧
    aufschubZurAusbildung52 ⟨2026, 12, 1⟩ 19 19 .nein false { monate := 30 } .verurteilter .ja .ja = some .ja := by
  decide

/-! ## § 55: Trennung und Unterstellung -/

/-- Ergebnis der Trennungsregel. -/
inductive Trennung55 where
  | zuTrennen
  | darfUnterbleiben
  | offen
  /-- Die andere Person ist dem Jugendstrafvollzug unterstellt oder selbst jugendlich: § 55 Abs 2 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 55 Abs 2: Sind jugendliche Gefangene von der anderen Person zu trennen? Von erwachsenen, nicht unterstellten; abgesehen werden kann, soweit weder schädliche Beeinflussung noch Benachteiligung zu besorgen ist.
    @key p55/abs2/satz1, p55/abs2/satz2 -/
def trennung55 (tag : Datum) (andereErwachsenUndNichtUnterstellt : Bool) (keineSchaedlicheFolgeZuBesorgen : Wertung) : Option Trennung55 :=
  if !gilt .bgbl102_2006 tag then none
  else some (if !andereErwachsenUndNichtUnterstellt then .nichtGeregelt else match keineSchaedlicheFolgeZuBesorgen with
    | .ja => .darfUnterbleiben
    | .nein => .zuTrennen
    | .offen => .offen)

/-- § 55 Abs 1: Wo ist die Freiheitsstrafe an Jugendlichen zu vollziehen? In den dafür bestimmten Sonderanstalten; in anderen Anstalten womöglich in besonderen Abteilungen (‚womöglich‘: kein zwingendes Gebot).
    @key p55/abs1 -/
def besondereAbteilungGeboten55 (tag : Datum) (sonderanstalt : Bool) (abteilungMoeglich : Wertung) : Option Wertung :=
  if !gilt .bgbl102_2006 tag then none else some (if sonderanstalt then .nein else abteilungMoeglich)

/-- § 55 Abs 3 Z 1: Dürfen erwachsene Gefangene unter 22 dem Jugendvollzug unterstellt werden? Soweit weder schädliche Beeinflussung noch Benachteiligung zu besorgen ist. Das Alter ist das am Tag vollendete (Ablauf des Geburtstags).
    @key p55/abs3/satz1, p55/abs3/z1 -/
def unterstellbar55 (geburt tag : Datum) (keineSchaedlicheFolgeZuBesorgen : Wertung) : Option Wertung :=
  if !gilt .bgbl102_2006 tag then none
  else some (Wertung.und (Wertung.ofBool (decide (18 ≤ alterJGG geburt tag ∧ alterJGG geburt tag < 22))) keineSchaedlicheFolgeZuBesorgen)

/-- § 55 Abs 3 Z 2: Darf ein im Jugendvollzug Anzuhaltender am Tag unterstellt bleiben? Vor dem 24. Geburtstag ja (ohne schädliche Folge); danach nur, wenn beim 24. Geburtstag höchstens ein Jahr Rest zu erwarten war oder die Überstellung besonders nachteilig wäre; ab 27 nie.
    @key p55/abs3/z2/satz1, p55/abs3/z2/satz2, p55/abs3/z2/satz3 -/
def verbleiben55 (geburt tag : Datum) (keineSchaedlicheFolgeZuBesorgen : Wertung) (restAm24HoechstensEinJahr besondereNachteileDerUeberstellung : Wertung) : Option Wertung :=
  if !gilt .bgbl102_2006 tag then none
  else some (if 27 ≤ alterJGG geburt tag then .nein
    else if alterJGG geburt tag < 24 then keineSchaedlicheFolgeZuBesorgen
    else Wertung.und (Wertung.oder restAm24HoechstensEinJahr besondereNachteileDerUeberstellung)
      (match keineSchaedlicheFolgeZuBesorgen with | .ja => .ja | _ => .offen))

/-- Wer nach § 55 Abs 4 und 5 entscheidet. -/
inductive Stelle55 where
  | gericht
  | bundesministeriumFuerJustiz
  | vollzugsdirektion
  | anstaltsleiter
  | offen
  deriving DecidableEq, Repr

/-- § 55 Abs 4 Satz 1: Wer entscheidet, ob erwachsene Gefangene unterstellt werden sollen? Bis 31. Mai 2020 das zur Anordnung des Strafvollzugs zuständige Gericht, seit 1. Juni 2020 das Bundesministerium für Justiz. `none`: vor 2007.
    @key p55/abs4/satz1 -/
def entscheidetUnterstellung55 (tag : Datum) : Option Stelle55 :=
  if !gilt .bgbl102_2006 tag then none else some (if gilt .bgbl20_2020 tag then .bundesministeriumFuerJustiz else .gericht)

/-- Wer den Antrag auf Unterstellung stellt. -/
inductive Antrag55 where
  | vonAmtsWegen | verurteilter | angehoeriger | anstaltsleiter | sonstige
  deriving DecidableEq, Repr

/-- § 55 Abs 4: Kann so ein Verfahren eingeleitet werden? Von Amts wegen oder auf Antrag des Verurteilten, eines Angehörigen oder des Anstaltsleiters.
    @key p55/abs4/satz1 -/
def antragMoeglich55 (tag : Datum) (a : Antrag55) : Option Bool :=
  if !gilt .bgbl102_2006 tag then none else some (decide (a ≠ .sonstige))

/-- § 55 Abs 4 Satz 2: Ist der Anstaltsleiter zu hören? Wenn der Antrag nicht von ihm stammt.
    @key p55/abs4/satz2 -/
def anstaltsleiterHoeren55 (tag : Datum) (a : Antrag55) : Option Bool :=
  if !gilt .bgbl102_2006 tag then none else some (decide (a ≠ .anstaltsleiter))

/-- § 55 Abs 5: Wer entscheidet über das Verbleiben eines Erwachsenen? Der Anstaltsleiter, wenn er die Strafe voraussichtlich vor dem 22. Geburtstag verbüßt haben wird, sonst das Bundesministerium (bis 30. Juni 2015 die Vollzugsdirektion).
    @key p55/abs5 -/
def entscheidetVerbleib55 (tag : Datum) (strafendeVor22 : Wertung) : Option Stelle55 :=
  if !gilt .bgbl102_2006 tag then none
  else some (match strafendeVor22 with
    | .ja => .anstaltsleiter
    | .nein => if gilt .bgbl13_2015 tag then .bundesministeriumFuerJustiz else .vollzugsdirektion
    | .offen => .offen)

/-- **Sätze (§ 55):** Trennung nur von nicht unterstellten Erwachsenen; 22, 24 und 27 als Grenzen (Grenztag zählt noch zum Alter davor); Zuständigkeiten nach dem Tag. -/
theorem jggUnterstellt_grenzen :
    jugendvollzug 17 false ⟨2024, 1, 1⟩ = true ∧ jugendvollzug 18 false ⟨2024, 1, 1⟩ = false ∧ jugendvollzug 25 true ⟨2024, 1, 1⟩ = true ∧
    unterrichtsbefreiung55 20 true true ⟨2024, 1, 1⟩ = some true ∧ unterrichtsbefreiung55 17 true true ⟨2024, 1, 1⟩ = some false ∧
    unterrichtsbefreiung55 20 false true ⟨2024, 1, 1⟩ = some false ∧ unterrichtsbefreiung55 20 true false ⟨2024, 1, 1⟩ = some false ∧
    trennung55 ⟨2024, 1, 1⟩ true .nein = some .zuTrennen ∧ trennung55 ⟨2024, 1, 1⟩ true .ja = some .darfUnterbleiben ∧
    trennung55 ⟨2024, 1, 1⟩ true .offen = some .offen ∧ trennung55 ⟨2024, 1, 1⟩ false .nein = some .nichtGeregelt ∧
    besondereAbteilungGeboten55 ⟨2024, 1, 1⟩ true .ja = some .nein ∧ besondereAbteilungGeboten55 ⟨2024, 1, 1⟩ false .offen = some .offen ∧
    unterstellbar55 ⟨2002, 3, 10⟩ ⟨2024, 3, 10⟩ .ja = some .ja ∧ unterstellbar55 ⟨2002, 3, 10⟩ ⟨2024, 3, 11⟩ .ja = some .nein ∧
    unterstellbar55 ⟨2007, 3, 10⟩ ⟨2025, 3, 10⟩ .ja = some .nein ∧ unterstellbar55 ⟨2007, 3, 10⟩ ⟨2025, 3, 11⟩ .ja = some .ja ∧
    verbleiben55 ⟨2000, 3, 10⟩ ⟨2024, 3, 10⟩ .ja .nein .nein = some .ja ∧ verbleiben55 ⟨2000, 3, 10⟩ ⟨2024, 3, 11⟩ .ja .nein .nein = some .nein ∧
    verbleiben55 ⟨2000, 3, 10⟩ ⟨2024, 3, 11⟩ .ja .ja .nein = some .ja ∧ verbleiben55 ⟨2000, 3, 10⟩ ⟨2024, 3, 11⟩ .ja .nein .ja = some .ja ∧
    verbleiben55 ⟨2000, 3, 10⟩ ⟨2024, 3, 11⟩ .nein .ja .nein = some .offen ∧
    verbleiben55 ⟨2000, 3, 10⟩ ⟨2027, 3, 10⟩ .ja .ja .ja = some .ja ∧ verbleiben55 ⟨2000, 3, 10⟩ ⟨2027, 3, 11⟩ .ja .ja .ja = some .nein ∧
    entscheidetUnterstellung55 ⟨2020, 5, 31⟩ = some .gericht ∧ entscheidetUnterstellung55 ⟨2020, 6, 1⟩ = some .bundesministeriumFuerJustiz ∧
    antragMoeglich55 ⟨2024, 1, 1⟩ .angehoeriger = some true ∧ antragMoeglich55 ⟨2024, 1, 1⟩ .sonstige = some false ∧
    anstaltsleiterHoeren55 ⟨2024, 1, 1⟩ .verurteilter = some true ∧ anstaltsleiterHoeren55 ⟨2024, 1, 1⟩ .anstaltsleiter = some false ∧
    entscheidetVerbleib55 ⟨2015, 6, 30⟩ .nein = some .vollzugsdirektion ∧ entscheidetVerbleib55 ⟨2015, 7, 1⟩ .nein = some .bundesministeriumFuerJustiz ∧
    entscheidetVerbleib55 ⟨2024, 1, 1⟩ .ja = some .anstaltsleiter ∧ entscheidetVerbleib55 ⟨2024, 1, 1⟩ .offen = some .offen ∧
    entscheidetVerbleib55 ⟨2006, 12, 31⟩ .ja = none := by
  decide

/-! ## § 56: Zuständigkeit -/

/-- Wo die Strafe zu vollziehen ist (§ 56 Abs 1 Satz 1 und 2). -/
structure Anstalt56 where
  /-- Pflicht zur Sonderanstalt. -/
  sonderanstaltPflicht : Wertung
  /-- Auch eine andere Anstalt (allgemeine Strafvollzugsanstalt oder gerichtliches Gefangenenhaus) zulässig. -/
  allgemeineMoeglich : Wertung
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Satz 1 und 2. Pflicht zur Sonderanstalt: Strafzeit über sechs Monate, es sei denn, die Aufgaben können in einer anderen Anstalt besser wahrgenommen werden. Zulässig ist eine andere Anstalt, wenn diese Pflicht nicht besteht (§ 55 Abs 1: auch in anderen Anstalten) oder beim Strafantritt das 18. Lebensjahr vollendet ist (Satz 2: trotz Pflicht). Erfasst sind Jugendliche beim Antritt, Unterstellte (§ 55 Abs 6) und wegen einer Jugendstraftat Verurteilte.
    @key p56/abs1/satz1, p56/abs1/satz2 -/
def anstalt56 (tag : Datum) (s : Strafzeit) (andereAnstaltBesser : Wertung) (alterBeiTat alterBeiStrafantritt : Nat) (unterstellt : Bool) : Option (Jgg Anstalt56) :=
  if !gilt .bgbl102_2006 tag then none
  else
    let pflicht := Wertung.und (Wertung.ofBool (s.uebersteigt 6)) (Wertung.nicht andereAnstaltBesser)
    some (Jgg.aus (Wertung.ofBool (jugendvollzug alterBeiStrafantritt unterstellt tag || istJugendlichAm tag alterBeiTat))
      ⟨pflicht, Wertung.oder (Wertung.nicht pflicht) (Wertung.ofBool (decide (18 ≤ alterBeiStrafantritt)))⟩)

/-- § 56 Abs 1 Satz 3: Wer bestimmt die Anstalt? Seit 1. Juli 2015 das Bundesministerium für Justiz, davor die Vollzugsdirektion (§§ 10, 134 StVG).
    @key p56/abs1/satz3 -/
def bestimmtAnstalt56 (tag : Datum) : Option Stelle55 :=
  if !gilt .bgbl102_2006 tag then none else some (if gilt .bgbl13_2015 tag then .bundesministeriumFuerJustiz else .vollzugsdirektion)

/-- § 56 Abs 2: Sind weibliche Jugendliche (und Unterstellte, § 55 Abs 6) in allgemeine Anstalten oder Gefangenenhäuser zu bringen? Soweit Sonderanstalten oder Abteilungen nicht bestehen; sonst sagt Abs 2 nichts.
    @key p56/abs2 -/
def allgemeineAnstaltWeiblich56 (tag : Datum) (alter : Nat) (unterstellt weiblich sonderEinrichtungBesteht : Bool) : Option (Jgg Wertung) :=
  if !gilt .bgbl102_2006 tag then none
  else some (Jgg.aus (Wertung.ofBool (jugendvollzug alter unterstellt tag)) (if weiblich && !sonderEinrichtungBesteht then .ja else .offen))

/-- § 56 Abs 3: Kann der Entlassungsvollzug in gerichtlichen Gefangenenhäusern erfolgen? Für Jugendliche und Unterstellte; für andere sagt Abs 3 nichts.
    @key p56/abs3 -/
def entlassungsvollzugImGefangenenhaus56 (tag : Datum) (alter : Nat) (unterstellt : Bool) : Option Wertung :=
  if !gilt .bgbl102_2006 tag then none else some (if jugendvollzug alter unterstellt tag then .ja else .offen)

/-- **Sätze (§ 56 Abs 1):** Mit 17 und genau sechs Monaten keine Pflicht, andere Anstalt zulässig; sechs Monate und ein Tag: Pflicht, unter 18 keine andere Anstalt, mit 18 beim Antritt auch die allgemeine; wer als Erwachsener eine Tat beging und nicht unterstellt ist, ist nicht erfasst. -/
theorem jggAnstalt_grenze :
    anstalt56 ⟨2024, 1, 1⟩ { monate := 6 } .nein 17 17 false = some (.geregelt ⟨.nein, .ja⟩) ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 6, tage := 1 } .nein 17 17 false = some (.geregelt ⟨.ja, .nein⟩) ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 6, tage := 1 } .nein 17 18 false = some (.geregelt ⟨.ja, .ja⟩) ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 12 } .ja 17 17 false = some (.geregelt ⟨.nein, .ja⟩) ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 12 } .offen 17 17 false = some (.geregelt ⟨.offen, .offen⟩) ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 12 } .nein 30 30 false = some .nichtGeregelt ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 12 } .nein 30 20 true = some (.geregelt ⟨.ja, .ja⟩) ∧
    anstalt56 ⟨2024, 1, 1⟩ { monate := 12 } .nein 30 17 false = some (.geregelt ⟨.ja, .nein⟩) ∧
    anstalt56 ⟨2006, 12, 31⟩ { monate := 12 } .nein 17 17 false = none := by
  decide

/-- **Sätze (§ 56 Abs 1 Satz 3, Abs 2 und 3):** Zuständigkeit nach dem Tag; die allgemeine Anstalt für weibliche Jugendliche und Unterstellte; Entlassungsvollzug im Gefangenenhaus. -/
theorem jggAnstalt_weiblich :
    bestimmtAnstalt56 ⟨2015, 6, 30⟩ = some .vollzugsdirektion ∧ bestimmtAnstalt56 ⟨2015, 7, 1⟩ = some .bundesministeriumFuerJustiz ∧
    allgemeineAnstaltWeiblich56 ⟨2024, 1, 1⟩ 17 false true false = some (.geregelt .ja) ∧
    allgemeineAnstaltWeiblich56 ⟨2024, 1, 1⟩ 30 true true false = some (.geregelt .ja) ∧
    allgemeineAnstaltWeiblich56 ⟨2024, 1, 1⟩ 30 false true false = some .nichtGeregelt ∧
    allgemeineAnstaltWeiblich56 ⟨2024, 1, 1⟩ 17 false true true = some (.geregelt .offen) ∧
    allgemeineAnstaltWeiblich56 ⟨2024, 1, 1⟩ 17 false false false = some (.geregelt .offen) ∧
    allgemeineAnstaltWeiblich56 ⟨2006, 12, 31⟩ 17 false true false = none ∧
    entlassungsvollzugImGefangenenhaus56 ⟨2024, 1, 1⟩ 17 false = some .ja ∧ entlassungsvollzugImGefangenenhaus56 ⟨2024, 1, 1⟩ 30 true = some .ja ∧
    entlassungsvollzugImGefangenenhaus56 ⟨2024, 1, 1⟩ 30 false = some .offen := by
  decide

/-! ## §§ 57, 57a: Unterbringung -/

/-- Anstalt für den Vollzug einer Unterbringung. -/
inductive Unterbringungsort where
  /-- Die für Erwachsene bestimmte Anstalt nach § 159 StVG. -/
  | erwachsenenanstaltNach159
  /-- Für den Jugendstrafvollzug bestimmte Anstalt oder Abteilung. -/
  | jugendstrafvollzug
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis einer Regel der §§ 57, 57a: nur für Jugendliche (`Jgg.nichtGeregelt` sonst). `none`: vor dem 1. September 2023. -/
def fuerUntergebrachteJugendliche {α : Type} (tag : Datum) (alter : Nat) (wert : α) : Option (Jgg α) :=
  if !gilt .massnahmen2023 tag then none else some (Jgg.aus (Wertung.ofBool (jugendvollzug alter false tag)) wert)

/-- § 57 Satz 1: Ist der Ort für die Unterbringung Jugendlicher in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher zulässig? Nur die beiden genannten. Seit 1. September 2023 (davor auch andere Maßnahmen, nicht gerechnet).
    @key p57/t1/satz1 -/
def entwoehnungsOrtZulaessig57 (tag : Datum) (alter : Nat) (ort : Unterbringungsort) : Option (Jgg Bool) :=
  fuerUntergebrachteJugendliche tag alter (decide (ort ≠ .anderer))

/-- § 57 Satz 2 und § 57a Abs 1 Satz 2: Wer bestimmt die Anstalt? Die Bundesministerin für Justiz (§ 161 StVG).
    @key p57/t1/satz2, p57a/abs1/satz2 -/
def bestimmtUnterbringungsanstalt57 (tag : Datum) : Option Stelle55 :=
  if !gilt .massnahmen2023 tag then none else some .bundesministeriumFuerJustiz

/-- § 57a Abs 1 Satz 1: Darf die Unterbringung nach § 21 StGB auch in gesonderten Bereichen der Jugendstrafvollzugsanstalten erfolgen? Wenn dort angemessen behandelt und betreut werden kann.
    @key p57a/abs1/satz1 -/
def gesonderterBereichZulaessig57a (tag : Datum) (alter : Nat) (angemesseneBehandlungMoeglich : Wertung) : Option (Jgg Wertung) :=
  fuerUntergebrachteJugendliche tag alter angemesseneBehandlungMoeglich

/-- Bereich im Alltag der Untergebrachten. -/
inductive Bereich57a where
  /-- Einrichtungen wie Werkstätten, Kurse, Freizeit. -/
  | einrichtungen
  | haftUndWohnraeume
  | therapie
  deriving DecidableEq, Repr

/-- § 57a Abs 2: Dürfen Untergebrachte den Bereich gemeinsam mit Strafgefangenen benützen? Einrichtungen ja, wenn kein Nachteil für eine Seite zu befürchten ist; Haft- und Wohnräume und Therapie stets getrennt.
    @key p57a/abs2/satz1, p57a/abs2/satz2 -/
def gemeinsamZulaessig57a (tag : Datum) (alter : Nat) (b : Bereich57a) (keinNachteilZuBefuerchten : Wertung) : Option (Jgg Wertung) :=
  fuerUntergebrachteJugendliche tag alter (match b with | .einrichtungen => keinNachteilZuBefuerchten | .haftUndWohnraeume | .therapie => .nein)

/-- § 57a Abs 3 Satz 2: Ist ein Facharzt für Kinder- und Jugendpsychiatrie beizuziehen? Bei Jugendlichen im Vollzug der Unterbringung ja (Pflicht).
    @key p57a/abs3/satz2 -/
def facharztBeizuziehen57a (tag : Datum) (alter : Nat) : Option (Jgg Bool) :=
  fuerUntergebrachteJugendliche tag alter true

/-- **Sätze (§§ 57, 57a):** Ort, Bestimmung, gemeinsame Nutzung, Facharzt; nur Jugendliche; vor September 2023 keine Antwort. -/
theorem jggUnterbringung_orte :
    entwoehnungsOrtZulaessig57 ⟨2023, 9, 1⟩ 16 .erwachsenenanstaltNach159 = some (.geregelt true) ∧
    entwoehnungsOrtZulaessig57 ⟨2023, 9, 1⟩ 16 .jugendstrafvollzug = some (.geregelt true) ∧
    entwoehnungsOrtZulaessig57 ⟨2023, 9, 1⟩ 16 .anderer = some (.geregelt false) ∧
    entwoehnungsOrtZulaessig57 ⟨2023, 9, 1⟩ 30 .anderer = some .nichtGeregelt ∧
    entwoehnungsOrtZulaessig57 ⟨2023, 8, 31⟩ 16 .anderer = none ∧
    bestimmtUnterbringungsanstalt57 ⟨2024, 1, 1⟩ = some .bundesministeriumFuerJustiz ∧
    gesonderterBereichZulaessig57a ⟨2024, 1, 1⟩ 16 .ja = some (.geregelt .ja) ∧ gesonderterBereichZulaessig57a ⟨2024, 1, 1⟩ 16 .nein = some (.geregelt .nein) ∧
    gesonderterBereichZulaessig57a ⟨2024, 1, 1⟩ 30 .ja = some .nichtGeregelt ∧
    gemeinsamZulaessig57a ⟨2024, 1, 1⟩ 16 .einrichtungen .ja = some (.geregelt .ja) ∧ gemeinsamZulaessig57a ⟨2024, 1, 1⟩ 16 .therapie .ja = some (.geregelt .nein) ∧
    gemeinsamZulaessig57a ⟨2024, 1, 1⟩ 16 .haftUndWohnraeume .ja = some (.geregelt .nein) ∧ gemeinsamZulaessig57a ⟨2023, 8, 31⟩ 16 .einrichtungen .ja = none ∧
    facharztBeizuziehen57a ⟨2024, 1, 1⟩ 17 = some (.geregelt true) ∧ facharztBeizuziehen57a ⟨2024, 1, 1⟩ 18 = some .nichtGeregelt := by
  decide

/-! ## § 58: Behandlung jugendlicher Strafgefangener -/

/-- Ergebnis einer Regel für Strafgefangene: nur im Jugendvollzug (`Jgg.nichtGeregelt` sonst). `none`: vor dem 1. Jänner 2016. -/
def fuerJugendvollzug {α : Type} (alter : Nat) (unterstellt : Bool) (tag : Datum) (wert : α) : Option (Jgg α) :=
  if !gilt .bgbl154_2015 tag then none else some (Jgg.aus (Wertung.ofBool (jugendvollzug alter unterstellt tag)) wert)

/-- § 58 Abs 1 Satz 2 und 3: Ausführung oder Überstellung in Zivilkleidung? Wenn im Einzelfall keine Bedenken bestehen. Weibliche Gefangene nach Möglichkeit von Beamtinnen.
    @key p58/abs1/satz2 -/
def zivilkleidung58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (bedenkenImEinzelfall : Wertung) : Option (Jgg Wertung) :=
  fuerJugendvollzug alter unterstellt tag (Wertung.nicht bedenkenImEinzelfall)

/-- @key p58/abs1/satz3 -/
def begleitungDurchBeamtinnen58 (alter : Nat) (unterstellt weiblich : Bool) (tag : Datum) (moeglich : Wertung) : Option (Jgg Wertung) :=
  fuerJugendvollzug alter unterstellt tag (Wertung.und (Wertung.ofBool weiblich) moeglich)

/-- Ergebnis zum Aufenthalt im Freien. -/
inductive Freiluft58 where
  /-- Zwei Stunden im Freien. -/
  | zweiStundenImFreien
  /-- Stattdessen Bewegung in Sporträumen. -/
  | bewegungInSportraeumen
  /-- Arbeitet im Freien an einem Arbeitstag: dieser Satz gibt kein Recht. -/
  | keinRechtNachDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- § 58 Abs 3: Wer nicht im Freien arbeitet, täglich, andere an arbeitsfreien Tagen; ohne Gefahr für die Gesundheit nicht möglich: Sporträume.
    @key p58/abs3/satz1, p58/abs3/satz2 -/
def aufenthaltImFreien58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (arbeitetImFreien arbeitsfreierTag : Bool) (witterungGefaehrdetGesundheit : Wertung) : Option (Jgg Freiluft58) :=
  fuerJugendvollzug alter unterstellt tag (if arbeitetImFreien && !arbeitsfreierTag then .keinRechtNachDiesemSatz else match witterungGefaehrdetGesundheit with
    | .nein => .zweiStundenImFreien
    | .ja => .bewegungInSportraeumen
    | .offen => .offen)

/-- Dauer des Aufenthalts nach § 58 Abs 3 in Minuten. -/
def aufenthaltMinuten58 : Nat := 120

/-- § 58 Abs 4 Satz 1 und 3: Darf die Arbeit zugewiesen werden? Nur erzieherisch nützliche; außerhalb der Anstalt nur ohne ehrgefühlabstumpfende Öffentlichkeit.
    @key p58/abs4/satz1, p58/abs4/satz3 -/
def arbeitZulaessig58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (erzieherischNuetzlich : Wertung) (ausserhalbDerAnstalt : Bool) (abstumpfendeOeffentlichkeit : Wertung) : Option (Jgg Wertung) :=
  fuerJugendvollzug alter unterstellt tag
    (Wertung.und erzieherischNuetzlich (if ausserhalbDerAnstalt then Wertung.nicht abstumpfendeOeffentlichkeit else .ja))

/-- § 58 Abs 4 Satz 4: Genügen die Erholungspausen? Mindestens zwei längere.
    @key p58/abs4/satz4 -/
def pausenGenuegen58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (laengerePausen : Nat) : Option (Jgg Bool) :=
  fuerJugendvollzug alter unterstellt tag (decide (2 ≤ laengerePausen))

/-- Unterrichtspflicht. -/
inductive Unterricht58 where
  | regelmaessig
  | soweitMoeglichUndTunlich
  deriving DecidableEq, Repr

/-- § 58 Abs 5 Satz 1 und 2: Sonderanstalten: regelmäßiger Unterricht; andere Anstalten: soweit möglich und tunlich.
    @key p58/abs5/satz1, p58/abs5/satz2 -/
def unterricht58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (sonderanstalt : Bool) : Option (Jgg Unterricht58) :=
  fuerJugendvollzug alter unterstellt tag (if sonderanstalt then .regelmaessig else .soweitMoeglichUndTunlich)

/- @nicht-modelliert p58/abs5/satz3: Unterrichtsziel. -/
/- @nicht-modelliert p58/abs5/satz4: Feststellung der Erfolge ohne Maß. -/

/-- § 58 Abs 5 Satz 5: Arbeitszeit in Minuten samt Unterricht: die Zeit des Unterrichts ist einzurechnen.
    @key p58/abs5/satz5 -/
def arbeitszeitMitUnterricht58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (arbeit unterrichtszeit : Nat) : Option (Jgg Nat) :=
  fuerJugendvollzug alter unterstellt tag (arbeit + unterrichtszeit)

/-- Gewicht in Gramm, das im Vierteljahr zulässig ist (§ 58 Abs 6). -/
def paketHoechstGramm58 : Nat := 3000

/-- § 58 Abs 6 Satz 1, 2 und 5: Darf die Sendung empfangen werden? Im Vierteljahr zusammen höchstens drei Kilogramm; keine gefährlichen Gegenstände; nicht, wenn wegen Missbrauchs ausgeschlossen. § 91 Abs 2 StVG verbietet Nahrungs- und Genussmittel im Paketweg sonst.
    @key p58/abs6/satz1, p58/abs6/satz2 -/
def paketZulaessig58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (schonGramm gramm : Nat) (gefaehrlicherInhalt : Wertung) (ausgeschlossen : Bool) : Option (Jgg Wertung) :=
  fuerJugendvollzug alter unterstellt tag
    (Wertung.und (Wertung.ofBool (decide (schonGramm + gramm ≤ paketHoechstGramm58) && !ausgeschlossen)) (Wertung.nicht gefaehrlicherInhalt))

/-- § 58 Abs 6 Satz 5: Kann der Anstaltsleiter vom Empfang ausschließen? Im Fall des Missbrauchs (‚kann‘).
    @key p58/abs6/satz5 -/
def paketausschlussMoeglich58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (missbrauch : Wertung) : Option (Jgg Wertung) :=
  fuerJugendvollzug alter unterstellt tag missbrauch

/-- Mindestdauer des wöchentlichen Besuchs in Minuten (§ 58 Abs 7 Satz 1). -/
def besuchMinuten58 : Nat := 60

/-- § 58 Abs 7 Satz 1: Darf ein Besuch in der Woche verwehrt werden? Nicht, wenn es in dieser Woche noch keinen gab und höchstens eine Stunde verlangt wird.
    @key p58/abs7/satz1 -/
def besuchVerwehrbar58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (schonBesuchInDieserWoche : Bool) (verlangteMinuten : Nat) : Option (Jgg Wertung) :=
  fuerJugendvollzug alter unterstellt tag
    (if !schonBesuchInDieserWoche && decide (verlangteMinuten ≤ besuchMinuten58) then .nein else .offen)

/-- Anspruch auf Aufenthalt in einer wohnsitznahen Anstalt. -/
inductive Naehe58 where
  /-- Mindestens einmal. -/
  | mindestensEinmal
  /-- Mindestens halbjährlich. -/
  | mindestensHalbjaehrlich
  /-- Die Voraussetzungen des Satzes fehlen. -/
  | keinAnspruchNachDiesemSatz
  deriving DecidableEq, Repr

/-- § 58 Abs 7 Satz 2: Gelegenheit zum Aufenthalt in einer Wohnsitznähe für Besuche: Die beim Strafantritt zu verbüßende Strafzeit (`strafzeit` ab `antritt`, in Tagen) übersteigt vier Wochen, Bedarf, Transport und Haftplatz; bei Strafzeiten bis sechs Monate einmal, sonst halbjährlich.
    @key p58/abs7/satz2 -/
def naheAnstalt58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (antritt : Datum) (strafzeit : Strafzeit) (bedarf transportUndHaftplatz : Bool) : Option (Jgg Naehe58) :=
  fuerJugendvollzug alter unterstellt tag (if decide (28 < strafzeit.gesamtTage antritt) && bedarf && transportUndHaftplatz then
    (if strafzeit.uebersteigt 6 then .mindestensHalbjaehrlich else .mindestensEinmal) else .keinAnspruchNachDiesemSatz)

/-- § 58 Abs 8: Gelegenheiten zum Gespräch je Tag in Einzelhaft. -/
def gespraecheProTag58 : Nat := 2

/-- § 58 Abs 8: Genügt die Zahl der Gesprächsgelegenheiten an diesem Tag? Nur für Gefangene in Einzelhaft.
    @key p58/abs8 -/
def gespraecheGenuegen58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (einzelhaft : Bool) (gelegenheiten : Nat) : Option (Jgg Bool) :=
  fuerJugendvollzug alter unterstellt tag (!einzelhaft || decide (gespraecheProTag58 ≤ gelegenheiten))

/-- § 58 Abs 9: Darf Hausarrest als Ordnungsstrafe in dieser Dauer (Tage) verhängt werden? Bis 31. Oktober 2026 höchstens eine Woche (`NOR40177416`), seit 1. November 2026 nie.
    @key p58/abs9 -/
def hausarrestZulaessig58 (alter : Nat) (unterstellt : Bool) (tag : Datum) (dauerTage : Nat) : Option (Jgg Bool) :=
  fuerJugendvollzug alter unterstellt tag (!gilt .bgbl91_2026_november tag && decide (dauerTage ≤ 7))

/-! ## § 59 und § 60 -/

/-- § 59: Hat der Anstaltsleiter eine Abweichung vom regelmäßigen Vollzug anzuordnen? Wenn die Eigenart es erfordert; eine Abweichung, die eingeräumte Rechte beeinträchtigt, ist nicht zulässig.
    @key p59/t1/satz1, p59/t1/satz2 -/
def abweichungAnzuordnen59 (tag : Datum) (eigenartErfordert : Wertung) (beeintraechtigtRechte : Bool) : Option Wertung :=
  if !gilt .stammfassung tag then none else some (if beeintraechtigtRechte then .nein else eigenartErfordert)

/-- § 60: Der Kostenbeitrag in Cent für `tage` ohne Arbeitsvergütung: im Jugendvollzug keiner; sonst wie in § 32 Abs 2 zweiter Fall und Abs 4 StVG. Mit Arbeitsvergütung bleibt § 32 Abs 2 erster Fall (nicht in § 60 genannt). `none`: vor dem 1. Jänner 2013.
    @key p60/t1 -/
def kostenbeitragOhneArbeit60 (tag : Datum) (alter : Nat) (unterstellt : Bool) (tage : Nat) (ohneVerschulden einhebungAusgeschlossen : Bool) : Option Nat :=
  if !gilt .bgbl2_2013 tag then none
  else some (if jugendvollzug alter unterstellt tag then 0
    else AustrianLawLean.StVG.Arbeitsverguetung.kostenbeitragOhneArbeit tage ohneVerschulden einhebungAusgeschlossen)

/-- **Satz (§ 58 Abs 3 und StVG § 43):** Zwei Stunden statt einer; im Freien Arbeitende am Arbeitstag nach keinem der beiden Sätze. -/
theorem jggFreiluft_doppelt :
    aufenthaltMinuten58 = 2 * AustrianLawLean.StVG.VerpflegungKleidungHaftraum.aufenthaltMinuten ∧
    aufenthaltImFreien58 16 false ⟨2024, 1, 1⟩ false false .nein = some (.geregelt .zweiStundenImFreien) ∧
    aufenthaltImFreien58 16 false ⟨2024, 1, 1⟩ false false .ja = some (.geregelt .bewegungInSportraeumen) ∧
    aufenthaltImFreien58 16 false ⟨2024, 1, 1⟩ false false .offen = some (.geregelt .offen) ∧
    aufenthaltImFreien58 16 false ⟨2024, 1, 1⟩ true false .nein = some (.geregelt .keinRechtNachDiesemSatz) ∧
    aufenthaltImFreien58 16 false ⟨2024, 1, 1⟩ true true .nein = some (.geregelt .zweiStundenImFreien) ∧
    aufenthaltImFreien58 30 false ⟨2024, 1, 1⟩ false false .nein = some .nichtGeregelt ∧
    aufenthaltImFreien58 16 false ⟨2015, 12, 31⟩ false false .nein = none := by
  decide

/-- **Satz (§ 58 Abs 7 und StVG § 93):** Die wöchentliche Stunde liegt nie unter der Mindestdauer des § 93 Abs 1 Satz 2. -/
theorem jggBesuch_mehr_als_stvg :
    ∀ w : Fin 10, AustrianLawLean.StVG.PaketeUndBesuche.mindestbesuchsdauerMinuten w.val ≤ besuchMinuten58 := by
  decide

/-- **Satz (§ 58):** Für Erwachsene, die nicht unterstellt sind, gelten die Abs 1 bis 9 nicht. -/
theorem jggVollzug_erwachsene :
    zivilkleidung58 30 false ⟨2024, 1, 1⟩ .nein = some .nichtGeregelt ∧
    begleitungDurchBeamtinnen58 30 false true ⟨2024, 1, 1⟩ .ja = some .nichtGeregelt ∧
    arbeitZulaessig58 30 false ⟨2024, 1, 1⟩ .ja false .nein = some .nichtGeregelt ∧
    pausenGenuegen58 30 false ⟨2024, 1, 1⟩ 2 = some .nichtGeregelt ∧ unterricht58 30 false ⟨2024, 1, 1⟩ true = some .nichtGeregelt ∧
    arbeitszeitMitUnterricht58 30 false ⟨2024, 1, 1⟩ 300 120 = some .nichtGeregelt ∧
    paketZulaessig58 30 false ⟨2024, 1, 1⟩ 0 100 .nein false = some .nichtGeregelt ∧
    paketausschlussMoeglich58 30 false ⟨2024, 1, 1⟩ .ja = some .nichtGeregelt ∧
    besuchVerwehrbar58 30 false ⟨2024, 1, 1⟩ false 60 = some .nichtGeregelt ∧
    naheAnstalt58 30 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 2 } true true = some .nichtGeregelt ∧
    gespraecheGenuegen58 30 false ⟨2024, 1, 1⟩ true 1 = some .nichtGeregelt ∧
    zivilkleidung58 30 true ⟨2024, 1, 1⟩ .nein = some (.geregelt .ja) := by
  decide

/-- **Satz (§ 55 Abs 4 und 6):** Vor dem 1. Jänner 2007 keine Antwort. -/
theorem jggVollzug_vor2007 :
    unterrichtsbefreiung55 25 true true ⟨2006, 12, 31⟩ = none ∧ antragMoeglich55 ⟨2006, 12, 31⟩ .verurteilter = none ∧
    anstaltsleiterHoeren55 ⟨2006, 12, 31⟩ .verurteilter = none := by
  decide

/-- **Satz (§ 58 Abs 6):** Genau drei Kilogramm gehen, ein Gramm mehr nicht; gefährlicher Inhalt oder Ausschluss verbieten die Sendung. -/
theorem jggPaket_gewicht :
    paketZulaessig58 16 false ⟨2024, 1, 1⟩ 2000 1000 .nein false = some (.geregelt .ja) ∧
    paketZulaessig58 16 false ⟨2024, 1, 1⟩ 2000 1001 .nein false = some (.geregelt .nein) ∧
    paketZulaessig58 16 false ⟨2024, 1, 1⟩ 0 100 .ja false = some (.geregelt .nein) ∧
    paketZulaessig58 16 false ⟨2024, 1, 1⟩ 0 100 .offen false = some (.geregelt .offen) ∧
    paketZulaessig58 16 false ⟨2024, 1, 1⟩ 0 100 .nein true = some (.geregelt .nein) ∧
    paketausschlussMoeglich58 16 false ⟨2024, 1, 1⟩ .ja = some (.geregelt .ja) ∧ paketausschlussMoeglich58 16 false ⟨2024, 1, 1⟩ .nein = some (.geregelt .nein) := by
  decide

/-- **Sätze (§ 58 Abs 1, 4, 5):** Zivilkleidung ohne Bedenken; Arbeit nützlich und außerhalb ohne Bloßstellung; zwei Pausen; Unterrichtszeit zählt zur Arbeitszeit. -/
theorem jggArbeit_unterricht :
    zivilkleidung58 16 false ⟨2024, 1, 1⟩ .nein = some (.geregelt .ja) ∧ zivilkleidung58 16 false ⟨2024, 1, 1⟩ .ja = some (.geregelt .nein) ∧
    begleitungDurchBeamtinnen58 16 false true ⟨2024, 1, 1⟩ .ja = some (.geregelt .ja) ∧ begleitungDurchBeamtinnen58 16 false false ⟨2024, 1, 1⟩ .ja = some (.geregelt .nein) ∧
    arbeitZulaessig58 16 false ⟨2024, 1, 1⟩ .ja false .ja = some (.geregelt .ja) ∧ arbeitZulaessig58 16 false ⟨2024, 1, 1⟩ .ja true .ja = some (.geregelt .nein) ∧
    arbeitZulaessig58 16 false ⟨2024, 1, 1⟩ .nein false .nein = some (.geregelt .nein) ∧
    pausenGenuegen58 16 false ⟨2024, 1, 1⟩ 2 = some (.geregelt true) ∧ pausenGenuegen58 16 false ⟨2024, 1, 1⟩ 1 = some (.geregelt false) ∧
    unterricht58 16 false ⟨2024, 1, 1⟩ true = some (.geregelt .regelmaessig) ∧ unterricht58 16 false ⟨2024, 1, 1⟩ false = some (.geregelt .soweitMoeglichUndTunlich) ∧
    arbeitszeitMitUnterricht58 16 false ⟨2024, 1, 1⟩ 300 120 = some (.geregelt 420) := by
  decide

/-- **Sätze (§ 58 Abs 7 bis 9):** Nähe nur über vier Wochen, ab mehr als sechs Monaten halbjährlich; zwei Gespräche; Hausarrest bis 31. Oktober 2026 höchstens sieben Tage, danach nie. -/
theorem jggBesuch_hausarrest :
    besuchVerwehrbar58 16 false ⟨2024, 1, 1⟩ false 60 = some (.geregelt .nein) ∧ besuchVerwehrbar58 16 false ⟨2024, 1, 1⟩ false 61 = some (.geregelt .offen) ∧
    besuchVerwehrbar58 16 false ⟨2024, 1, 1⟩ true 30 = some (.geregelt .offen) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 6 } true true = some (.geregelt .mindestensEinmal) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 6, tage := 1 } true true = some (.geregelt .mindestensHalbjaehrlich) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 0, tage := 29 } true true = some (.geregelt .mindestensEinmal) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 0, tage := 28 } true true = some (.geregelt .keinAnspruchNachDiesemSatz) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2025, 2, 1⟩ { monate := 1 } true true = some (.geregelt .keinAnspruchNachDiesemSatz) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 2, 1⟩ { monate := 1 } true true = some (.geregelt .mindestensEinmal) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 2 } false true = some (.geregelt .keinAnspruchNachDiesemSatz) ∧
    naheAnstalt58 16 false ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ { monate := 2 } true false = some (.geregelt .keinAnspruchNachDiesemSatz) ∧
    gespraecheGenuegen58 16 false ⟨2024, 1, 1⟩ true 2 = some (.geregelt true) ∧ gespraecheGenuegen58 16 false ⟨2024, 1, 1⟩ true 1 = some (.geregelt false) ∧
    gespraecheGenuegen58 16 false ⟨2024, 1, 1⟩ false 0 = some (.geregelt true) ∧
    hausarrestZulaessig58 16 false ⟨2026, 10, 31⟩ 7 = some (.geregelt true) ∧ hausarrestZulaessig58 16 false ⟨2026, 10, 31⟩ 8 = some (.geregelt false) ∧
    hausarrestZulaessig58 16 false ⟨2026, 11, 1⟩ 1 = some (.geregelt false) ∧ hausarrestZulaessig58 30 false ⟨2026, 11, 1⟩ 1 = some .nichtGeregelt := by
  decide

/-- **Sätze (§§ 59, 60):** Abweichung nur ohne Rechtseingriff; im Jugendvollzug kein Kostenbeitrag ohne Vergütung, sonst der Beitrag nach StVG § 32. -/
theorem jggKostenbeitrag_keiner :
    abweichungAnzuordnen59 ⟨2024, 1, 1⟩ .ja false = some .ja ∧ abweichungAnzuordnen59 ⟨2024, 1, 1⟩ .ja true = some .nein ∧
    abweichungAnzuordnen59 ⟨2024, 1, 1⟩ .nein false = some .nein ∧
    kostenbeitragOhneArbeit60 ⟨2024, 1, 1⟩ 17 false 10 false false = some 0 ∧ kostenbeitragOhneArbeit60 ⟨2024, 1, 1⟩ 30 true 10 false false = some 0 ∧
    kostenbeitragOhneArbeit60 ⟨2024, 1, 1⟩ 30 false 1 false false = some (AustrianLawLean.StVG.Arbeitsverguetung.kostenbeitragOhneArbeit 1 false false) ∧
    kostenbeitragOhneArbeit60 ⟨2024, 1, 1⟩ 30 false 1 true false = some 0 ∧ kostenbeitragOhneArbeit60 ⟨2024, 1, 1⟩ 30 false 1 false true = some 0 ∧
    kostenbeitragOhneArbeit60 ⟨2012, 12, 31⟩ 17 false 1 false false = none := by
  decide

end AustrianLawLean.JGG.Jugendstrafvollzug
