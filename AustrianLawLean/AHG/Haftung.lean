import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Amtshaftung (§§ 1, 2, 3, 6, 8, 9 AHG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Wortlaut § 2 erneut geprüft am 11. Dezember 2026;
für § 8 auch mit `--datum 2027-06-01` abgefragt, unverändert), CC BY 4.0. Amtshaftungsgesetz
(Gesetzesnummer 10000227): § 1 (`NOR40148282`), § 2 (`NOR40148283`), § 3 (`NOR40148284`), § 6
(`NOR40153328`), § 8 (`NOR40270761`), § 9 (`NOR12014359`).

Zitate:
* **§ 1 Abs 1 AHG:** „Der Bund, die Länder, die Gemeinden, sonstige Körperschaften des öffentlichen
  Rechts und die Träger der Sozialversicherung - im folgenden Rechtsträger genannt - haften nach den
  Bestimmungen des bürgerlichen Rechts für den Schaden am Vermögen oder an der Person, den die als
  ihre Organe handelnden Personen in Vollziehung der Gesetze durch ein rechtswidriges Verhalten wem
  immer schuldhaft zugefügt haben; dem Geschädigten haftet das Organ nicht. Der Schaden ist nur in
  Geld zu ersetzen.“
* **§ 1 Abs 3 AHG:** „Mit dem im Abs. 1 genannten Rechtsträger haftet zur ungeteilten Hand auch
  derjenige, als dessen Organ die handelnde Person gewählt, ernannt oder sonstwie bestellt worden
  ist. Hat dieser Rechtsträger auf Grund dieser Haftung Zahlungen geleistet, so hat er an den im Abs.
  1 genannten Rechtsträger einen Anspruch auf Rückersatz.“
* **§ 2 Abs 1 AHG:** „Bei Geltendmachung des Ersatzanspruches muß ein bestimmtes Organ nicht genannt
  werden; es genügt der Beweis, daß der Schaden nur durch die Rechtsverletzung eines Organes des
  beklagten Rechtsträgers entstanden sein konnte.“
* **§ 2 Abs 2 AHG:** „Der Ersatzanspruch besteht nicht, wenn der Geschädigte den Schaden durch
  Rechtsmittel oder durch Beschwerde beim Verwaltungsgericht und Revision beim
  Verwaltungsgerichtshof hätte abwenden können.“
* **§ 2 Abs 3 AHG:** „Aus einem Erkenntnis des Verfassungsgerichtshofes, des Obersten Gerichtshofes
  und des Verwaltungsgerichtshofes kann ein Ersatzanspruch nicht abgeleitet werden.“
* **§ 3 Abs 1 AHG:** „Hat der Rechtsträger dem Geschädigten auf Grund dieses Bundesgesetzes den
  Schaden ersetzt, so kann er von den Personen, die als seine Organe gehandelt und die
  Rechtsverletzung vorsätzlich oder grobfahrlässig verübt oder verursacht haben, Rückersatz
  begehren.“
* **§ 3 Abs 2 Satz 1 AHG:** „Hat das Organ die Rechtsverletzung grobfahrlässig verübt oder verursacht,
  so kann das Gericht aus Gründen der Billigkeit den Rückersatz mäßigen.“
* **§ 3 Abs 3 AHG:** „Für die von einem Kollegialorgan beschlossenen Entscheidungen und Verfügungen
  haften nur die Stimmführer, die für sie gestimmt haben. Beruht jedoch die Entscheidung oder
  Verfügung auf einer unvollständigen oder unrichtigen Darstellung des Sachverhaltes durch den
  Berichterstatter, so haften auch die Stimmführer, die dafür gestimmt haben, nicht, es sei denn,
  daß sie die pflichtmäßige Sorgfalt grobfahrlässig außer acht gelassen haben.“
* **§ 6 Abs 1 AHG:** „Ersatzansprüche nach § 1 Abs. 1 verjähren in drei Jahren nach Ablauf des
  Tages, an dem der Schaden dem Geschädigten bekanntgeworden ist, keinesfalls aber vor einem Jahr
  nach Rechtskraft einer rechtsverletzenden Entscheidung oder Verfügung. Ist dem Geschädigten der
  Schaden nicht bekanntgeworden oder ist der Schaden aus einer gerichtlich strafbaren Handlung, die
  nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist,
  entstanden, so verjährt der Ersatzanspruch erst nach zehn Jahren nach der Entstehung des Schadens.
  Die Verjährung wird durch die Aufforderung gemäß § 8 für die dort bestimmte Frist oder, wenn die
  Aufforderung innerhalb dieser Frist beantwortet wird, bis zur Zustellung dieser Antwort an den
  Geschädigten gehemmt.“
* **§ 6 Abs 2 AHG:** „Rückersatzansprüche nach § 1 Abs. 3 und § 3 verjähren in sechs Monaten nach
  Ablauf des Tages, an dem der Rechtsträger den Ersatzanspruch dem Geschädigten gegenüber anerkannt
  hat oder rechtskräftig zum Ersatz verurteilt worden ist.“
* **§ 8 Abs 1 Satz 1 AHG:** „Der Geschädigte soll den Rechtsträger, gegen den er den Ersatzanspruch
  geltend machen will, zunächst schriftlich auffordern, ihm binnen einer Frist von drei Monaten eine
  Erklärung zukommen zu lassen, ob er den Ersatzanspruch anerkennt oder den Ersatz ganz oder zum Teil
  ablehnt.“
* **§ 8 Abs 2 AHG:** „Hat der Geschädigte den Rechtsträger zur Anerkennung eines Anspruches nicht
  oder nicht hinreichend deutlich aufgefordert oder die Klage vor Ablauf der Frist von drei Monaten
  erhoben oder den Anspruch erst im Laufe des Rechtsstreites geltend gemacht, so steht dem
  Rechtsträger, soweit er den Ersatzanspruch anerkennt oder erfüllt, für die Dauer von drei Monaten
  ab Geltendmachung, längstens jedoch bis zum Schluß der mündlichen Streitverhandlung, Kostenersatz
  nach § 45 ZPO zu.“
* **§ 9 Abs 1 AHG:** „Zur Entscheidung über die Klage des Geschädigten gegen den Rechtsträger auf
  Ersatz ist in erster Instanz das mit der Ausübung der Gerichtsbarkeit in bürgerlichen Rechtssachen
  betraute Landesgericht, in dessen Sprengel die Rechtsverletzung begangen wurde, ausschließlich
  zuständig.“
* **§ 9 Abs 5 AHG:** „Der Geschädigte kann den Ersatz des Schadens, den ihm ein Organ eines im § 1
  dieses Bundesgesetzes genannten Rechtsträgers in Vollziehung des Gesetzes zugefügt hat, gegen das
  Organ im ordentlichen Rechtsweg nicht geltend machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` beim OGH (Justiz) zu `AHG §1`, `AHG §2`, `AHG §6` und `AHG §8`
(910, 123, 54 und 48 Treffer, jeweils die ersten zehn gelesen).
* **OGH RS0108081** (§ 2 Abs 2): »Der Amtshaftungskläger hat zu behaupten und zu beweisen welcher
  Teil des geltend gemachten Schadens auch durch Ergreifung des nach der anzuwendenden
  Verfahrensordnung möglichen Rechtsmittels oder sonstigen Rechtsbehelfs nicht mehr vermeidbar war.«
  Das Modell trägt den vermeidbaren Teil des Schadens als Eingabe.
* **OGH RS0026901** (§ 2 Abs 2): »Der Rechtsmittelbegriff des AHG umfasst alle prozessualen
  Anfechtungsmittel im weiteren Sinn, sodass nur für nicht sanierbare Akte der Vollziehung Ersatz zu
  gewähren ist.«
* **OGH RS0043435** (§ 2 Abs 2): »Die tatsächliche Vornahme des Versuches einer Schadensabwendung
  nach § 2 Abs 2 AHG und seine Erfolglosigkeit oder aber der Nachweis bzw die Offenkundigkeit der
  Unmöglichkeit, den Schaden noch rechtzeitig abzuwenden, sind Voraussetzungen des Klagsanspruches.«
* **OGH RS0027565** (`ECLI:AT:OGH0002:1982:RS0027565`, § 2 Abs 2): »Nach den allgemeinen Regeln des
  Schadenersatzrechtes (§ 1304 ABGB) setzt auch der Ausschluss des Ersatzanspruches nach § 2 Abs 2 AHG ein
  Verschulden oder besser eine Sorglosigkeit des Amtshaftungsklägers im Umgang mit seinen eigenen
  Rechtsgütern voraus.« Das Modell führt das als Wertungsfeld `Sachverhalt.sorglos` (`Wertung`,
  Voreinstellung `offen`).
* **OGH RS0052920** (`ECLI:AT:OGH0002:1995:RS0052920`, § 2 Abs 2): »Nur die Unterlassung offenbar
  aussichtsloser Abhilfemaßnahmen lässt die Rechtsfolgen des § 2 Abs 2 AHG nicht eintreten, was vor allem
  dann der Fall ist, wenn ein bestimmter Rechtsbehelf schon nach seiner abstrakten Wirkungsmöglichkeit zur
  Schadensabwehr ungeeignet ist (vgl JBl 1993,788; JBl 1992,249).« Das Modell führt das als Wertungsfeld
  `Sachverhalt.offenbarAussichtslos` (`Wertung`, Voreinstellung `offen`).
* **OGH RS0114221** (§ 2 Abs 2, § 6 Abs 1): »§ 6 Abs 1 AHG ist daher nicht so zu verstehen, dass
  die Verjährung erst ein Jahr nach Rechtskraft der rechtsverletzenden Entscheidung oder Verfügung
  beginnen kann, sondern sieht ähnlich wie die Vorschrift des § 1494 ABGB bloß eine Ablaufhemmung
  vor.« Das Modell rechnet deshalb das Ende als Maximum der beiden Fristen.
* **OGH RS0050336** (`ECLI:AT:OGH0002:1988:RS0050336`, § 6 Abs 1): »Die Ablaufhemmung gemäß Satz 1 gilt auch für die
  zehnjährige Verjährungsfrist.«
* **OGH RS0130160** (`ECLI:AT:OGH0002:2015:RS0130160`, § 6 Abs 1 Satz 1 und 2): »Erlangt der Geschädigte vor Ablauf der
  objektiven zehnjährigen Verjährungsfrist Kenntnis vom Schaden, hat er seinen Anspruch bei sonstiger Verjährung dennoch
  innerhalb dieser Frist geltend zu machen, sofern die dreijährige (subjektive) Frist nicht noch früher abläuft und die
  Verjährung herbeiführt.«
* **OGH RS0050392** (`ECLI:AT:OGH0002:1976:RS0050392`, § 6 Abs 1): »Die zehnjährige Verjährungsfrist (ab Entstehung des Schadens =
  Verbrechensbegehung) tritt auch dann ein, wenn dem Geschädigten der Schade oder die Person des Beschädigers nicht bekannt
  geworden sein sollte (hier: §§ 119, 174 ZollG).«
* **OGH RS0017550** (`ECLI:AT:OGH0002:1965:RS0017550`, § 903 ABGB): »Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch
  auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 = JBl 1959,101 = VersR 1960,115)«
* **OGH RS0122387** (`ECLI:AT:OGH0002:2007:RS0122387`, § 6 Abs 1): »Überschneiden sich verschiedene Hemmungsvorschriften so,
  dass eine Frist zur Gänze in der Zeit der anderen liegt, ist davon auszugehen, dass die kürzere Ablaufhemmung in der längeren
  aufgeht.«
* **OGH 1 Ob 53/07m vom 26. 6. 2007** (§ 6 Abs 1): Ein Aufforderungsschreiben, das bei noch mehr als drei Monaten Ablaufhemmung
  zugeht, ist für die Verjährungsfrage bedeutungslos (so schon 1 Ob 373/98d); die gegenteilige Ansicht des Berufungsgerichts
  (auch das verlängerte Jahr werde gehemmt) hat der OGH abgelehnt.
* **OGH 1 Ob 55/04a vom 17. 5. 2004** (`ECLI:AT:OGH0002:2004:0010OB00055.04A.0517.000`, § 6 Abs 1, § 8): Reichte die Hemmung über
  das Jahr nach Rechtskraft hinaus, legte der OGH die Verlängerung zugrunde, weil die beklagte Partei die Ansicht »nicht in
  Zweifel zieht«. 1 Ob 53/07m grenzt den Fall ab, weil die Frist dort »über die Frist nach § 6 Abs 1 Satz 1 AHG hinaus dauerte«.
  Eine Entscheidung, die diese Frage selbst entscheidet, wurde nicht gefunden (23. Dezember 2026: alle
  54 Rechtssätze zu `AHG §6`; Volltextsuchen ‚Ablaufhemmung UND Aufforderungsverfahren‘, ‚Jahresfrist UND
  Aufforderungsschreiben UND gehemmt‘, ‚Fortlaufhemmung UND Jahresfrist UND Amtshaftung‘).
* **OGH RS0111778** (§ 6 Abs 1, § 8): »Die Aufforderung des Rechtsträgers zur Ersatzleistung gemäß
  § 8 AHG löst die in § 6 Abs 1 AHG normierte Fortlaufhemmung aus.« (Anmerkung: Nach dem
  Gesetzeswortlaut richtet der Geschädigte die Aufforderung an den Rechtsträger.)
* **OGH 1 Ob 8/02m vom 13. 12. 2002** (§ 6 Abs 1 Satz 3, Entscheidungstext,
  `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20021213_OGH0002_0010OB00008_02M0000_000`): »Die beiden Aufforderungsschreiben vom 11. 8. 1999 und 30. 11. 1999 sind daher bereits nach der am
  20. 1. 1997 abgelaufenen Verjährungsfrist datiert, sodass die im § 6 Abs 1 letzter Satz AHG normierte
  Hemmung der Verjährung nicht mehr eintreten konnte.« Das entscheidet den Fall der Aufforderung nach
  Ablauf der Dreijahresfrist (Annahme 5, `klagefrist`, `aufforderung_nach_ablauf_hemmt_nicht`).
  Den Grenztag entscheidet OGH 1 Ob 41/99g vom 27. 4. 1999 (`ECLI:AT:OGH0002:1999:0010OB00041.99G.0427.000`): Eine am
  letzten Tag der Frist zugegangene Aufforderung hemmt; dort endete die verlängerte Frist wegen eines Samstags erst am
  folgenden Montag.
* **OGH RS0134228** (§ 8 Abs 1): »Die Drei-Monats-Frist des § 8 Abs 1 AHG hat keinen Einfluss auf die
  Fälligkeit einer an den belangten Rechtsträger herangetragenen Schadenersatzforderung.«
* **OGH RS0022989** (§ 9 Abs 5, § 1295 ABGB): »Wenn - aus welchen Gründen immer - ein Anspruch gegen
  ein Organ wegen der durch das Amtshaftungsgesetz gegebenen Beschränkungen nicht erhoben werden
  kann, kommt auch die - subsidiäre - Geltendmachung dieses Anspruches nach den allgemeinen
  Bestimmungen des bürgerlichen Rechtes nicht in Betracht.«
* **OGH RS0124590** (§ 9 Abs 5): »Für Klagen gegen juristische Personen des Privatrechts, die für
  hoheitliches Handeln in Pflicht genommen oder beliehen wurden, ist - ebenso wie für Klagen gegen
  physische Personen als Organe - gemäß § 9 Abs 5 AHG der Rechtsweg unzulässig […]«
* **OGH RS0049948** (§ 1 Abs 1): »Wenn eine Aufgabe ihrem Wesen nach hoheitlicher Natur ist, sind
  auch alle mit ihrer Erfüllung verbundenen Verhaltensweisen als in Vollziehung der Gesetze erfolgt
  anzusehen, wenn sie nur einen hinreichend engen inneren und äußeren Zusammenhang mit der
  hoheitlichen Aufgabe aufweisen.« Das Modell nimmt „in Vollziehung der Gesetze“ als Eingabe.

## Befunde

* **Wer die Beschwerde sorglos unterlässt, bekommt nichts (`rettungspflicht_verletzt`):** War der ganze
  Schaden durch Rechtsmittel oder Beschwerde abwendbar und wurde nichts ergriffen (und war es nicht
  offenbar aussichtslos), ist der Ersatz null, auch bei rechtswidrigem und schuldhaftem Verhalten
  des Organs (§ 2 Abs 2); das setzt nach RS0027565 voraus, dass die Unterlassung dem Geschädigten als
  Sorglosigkeit vorzuwerfen ist (`sorglos = .ja`, `offenbarAussichtslos = .nein`; ohne Sorglosigkeit bleibt
  der Ersatz voll, `ohne_sorglosigkeit_voller_ersatz`). Ein Teil des Schadens, der trotz Rechtsmittel
  entstanden wäre, bleibt ersatzfähig (`teilweise_abwendbar`). Bleibt eine Wertung offen, meldet `pruefe`
  bei positivem abwendbarem Schaden und unterlassenem Rechtsmittel `rettungspflichtOffen`, nie `haftet`
  und nie `rettungspflichtVerletzt`.
* **Das Ergreifen des Rechtsmittels schadet nie (`ergreifen_nie_schlechter`):** Mit Rechtsmittel
  ist der Ersatz nie niedriger als ohne (bei sonst gleichem Sachverhalt).
* **Nie mehr als der Schaden (`ersatz_hoechstens_schaden`), nie ohne Verschulden
  (`haftung_setzt_verschulden_voraus`):** Haftet der Rechtsträger, ist ein Verschulden im Sinn des
  ABGB vorhanden (Verschuldensgrad aus `ABGB/Schadenersatz.lean`).
* **Das Organ haftet dem Geschädigten nie (`organ_nie_klagbar`):** Klagbar ist nur der Rechtsträger
  (§ 1 Abs 1, § 9 Abs 5); zusätzlich haften mit ihm der bestellende Rechtsträger
  (`bestellender_haftet_mit`). Auch ein Rückgriff auf § 1295 ABGB gegen das Organ scheidet nach OGH
  RS0022989 aus (das Modell hat dafür keinen eigenen Satz, sondern nur die Aussage, dass das Organ
  nicht klagbar ist, gleich aus welchem Grund).
* **Regress nur ab grober Fahrlässigkeit, Mäßigung nur bei grober (`regress_nur_ab_grob`,
  `massigung_nur_bei_grober`):** Das leicht fahrlässige Organ wird nie in Regress genommen.
* **Der Aufforderung folgt keine Sperre, nur ein Kostenrisiko (`kostenersatz_nur_bei_anerkenntnis`):**
  § 8 Abs 2 gibt dem Rechtsträger nur dann Kostenersatz, wenn er anerkennt oder erfüllt; eine
  ordnungsgemäße Aufforderung mit Klage nach Fristablauf löst nie Kostenersatz aus
  (`ordentliche_aufforderung_kein_kostenersatz`).
* **Ein Jahr nach Rechtskraft, auch nach zehn Jahren (`rechtskraft_haelt_verjaehrung_offen`, `beispiel_zehn_jahre_mindestjahr`):**
  Bis dahin ist der Anspruch im Modell nie verjährt, gleich welche Frist läuft (RS0050336).
* **Späte Kenntnis verlängert nicht über zehn Jahre (`zehnjahresschranke`, RS0130160):** Ohne Rechtskraft und Aufforderung endet die
  Frist am früheren von drei Jahren ab Kenntnis und zehn Jahren ab Entstehung (verschoben nach der gewählten Regel).
* **Die Aufforderung verkürzt nie (`aufforderung_verlaengert`)** und hemmt höchstens die dreimonatige Frist
  (`hemmung_hoechstens_drei_monate`).
* **Aufforderung ganz im Jahr nach Rechtskraft bringt nichts (`aufforderung_im_mindestjahr_bedeutungslos`, 1 Ob 53/07m).**
* **Zwei offene Lesarten (`beispiel_mindestjahr_offen`, `beispiel_vor_kenntnis_offen`):** ob eine über das Jahr nach Rechtskraft
  hinausreichende Hemmung dieses verlängert und ob Tage vor Beginn der Frist zählen.

**Annahmen:** (1) Zeitpunkte sind ganze Tage; Monats- und Jahresfristen enden am Tag mit derselben Zahl. Die Tageszählung beginnt am
1. Jänner 2000; frühere Daten bildet das Modell nicht ab. Der letzte Tag der Klagefrist rückt nach der Regel, die der Aufrufer
wählt (`Grundlagen/Fristende.lean`). Die Beispiele rechnen `Regel.zivilrecht` (Art 5 EuFrÜb, auch der Samstag rückt); § 903 Satz 3
ABGB nennt nur Sonn- und Feiertage und gilt nach RS0017550 auch für Verjährungsfristen (`Regel.abgb903`). OGH 1 Ob 41/99g ließ bei einer Frist nach § 6 AHG
auch den Samstag rücken. Ob der Karfreitag nach
Art 5 EuFrÜb noch frei ist, bleibt offen. (2) Die Hemmung wird als Verlängerung der Frist um die Hemmungsdauer gerechnet
(Anwendung; RS0111778 spricht von »Fortlaufhemmung«, die Berechnung ist nicht Gegenstand des Rechtssatzes). Die Antwort, deren
Zustellung die Hemmung beendet, gibt der Aufrufer an; die zum StEG ergangene RS0126070 (nur eine eindeutige Antwort), die das RIS
auch zu § 6 AHG führt, wird nicht angewandt. Die Hemmungstage zählen als Abstand von
Aufforderung und Ende der Hemmung (Lesart; 1 Ob 107/15i rechnet beim Rest den Zugangstag mit, das ergäbe einen Tag mehr). (3) „Vor Ablauf der Frist von drei Monaten“ (§ 8 Abs 2) heißt
im Modell: höchstens am letzten Tag der Frist. (4) Ob die Aufgabe hoheitlich ist, ob das Verhalten
rechtswidrig und schuldhaft ist (Vertretbarkeit der Rechtsansicht) und welcher Teil des Schadens
vermeidbar gewesen wäre, sind Eingaben; ob das Rechtsmittel offenbar aussichtslos und das Unterlassen
sorglos war (RS0052920, RS0027565), sind Wertungsfelder (`Wertung`, Voreinstellung `offen`).
(5) Die Hemmung nach § 6 Abs 1 Satz 3 wirkt nur, wenn die Aufforderung spätestens am letzten Tag der Frist
ergeht (eine abgelaufene Frist kann nicht gehemmt werden; so OGH 1 Ob 8/02m; am letzten Tag hemmt sie, OGH 1 Ob 41/99g, siehe Rechtsprechung).
(6) Lesart: Mit `zehnJahre` (Satz 2, „erst nach zehn Jahren“) läuft die dreijährige Frist nicht früher ab; der allgemein gefasste
RS0130160 ließe sich auch anders lesen (`beispiel_straftat_lesart`).
(7) Anwendung: Das Ende der drei Monate der Aufforderung rückt nicht auf den nächsten Werktag (`beispiel_ende_drei_monate_lesart`).

## Wertungen (AP 177)

Die beiden Wertungsfelder zur Rettungspflicht in `Sachverhalt` (früher `offenbarAussichtslos : Bool := false`
und `sorglos : Bool := true`) sind jetzt `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`:
* `Sachverhalt.offenbarAussichtslos` (§ 2 Abs 2 mit OGH RS0052920: „Nur die Unterlassung offenbar
  aussichtsloser Abhilfemaßnahmen lässt die Rechtsfolgen des § 2 Abs 2 AHG nicht eintreten“).
* `Sachverhalt.sorglos` (§ 2 Abs 2 mit OGH RS0027565: „Verschulden oder besser eine Sorglosigkeit des
  Amtshaftungsklägers im Umgang mit seinen eigenen Rechtsgütern“).

`rettungspflichtBefreit` verknüpft `rechtsmittelErgriffen`, `offenbarAussichtslos` und `nicht sorglos` nach
Kleene (`Wertung.oder`, `Wertung.nicht`). `vermeidbar` liefert `Option Nat`: Bei `min abwendbarCent
schadenCent = 0` steht `some 0` unabhängig von offenen Wertungen fest; sonst liefert es `some 0` bei
Befreiung (`ja`), `some (min abwendbarCent schadenCent)` bei `nein` und `none` bei `offen`. In `pruefe`
schlagen alle festen gesetzlichen Hürden (`vollziehung`, `ausHoechstgerichtlichemErkenntnis`, `rechtswidrig`,
`verschulden`) und ein ergriffenes Rechtsmittel (`rechtsmittelErgriffen = true`) offene Wertungen. Hängt das
Ergebnis an einer offenen Wertung, liefert `pruefe` den eigenen Offen-Ausgang `rettungspflichtOffen`, nie
`haftet` und nie `rettungspflichtVerletzt` (`rettungspflichtBefreit_mono`,
`rettungspflichtBefreit_bestimmt_bleibt`, `vermeidbar_bestimmt_bleibt`, `pruefe_bestimmt_bleibt`,
`rettungspflicht_offen_nie_haftet_oder_verletzt`).

**Verbleibende `Bool`-Parameter und ihre Einordnung:**
* `Sachverhalt.vollziehung : Bool` (Pflichtparameter ohne Voreinstellung; Tatbestands- und
  Einordnungsparameter zu § 1 Abs 1 „in Vollziehung der Gesetze“, vgl. RS0049948 — enthält einen
  abgrenzenden Wertungsanteil, im Modell als Pflicht-`Bool` belassen).
* `Sachverhalt.rechtswidrig : Bool` (Pflichtparameter ohne Voreinstellung; rechtliche Vorfrage zu § 1 Abs 1,
  im Modell als Pflicht-`Bool` belassen).
* `Sachverhalt.rechtsmittelErgriffen : Bool` (Pflichtparameter ohne Voreinstellung; Tatsachen- und
  Verfahrensparameter zu § 2 Abs 2).
* `Sachverhalt.ausHoechstgerichtlichemErkenntnis : Bool := false` (Tatsachen- und Verfahrensparameter zu § 2
  Abs 3; Voreinstellung `false` = permissiv für den Geschädigten, kein Höchstgerichtserkenntnis angenommen).
* `Verjaehrung.zehnJahre : Bool := false` (Tatsachenparameter zu § 6 Abs 1 Satz 2; Voreinstellung `false` =
  Satz 2 nicht angenommen; die Schranke nach RS0130160 gilt auch dann).
* `Gericht.landesgerichtZivil : Bool` (Pflichtparameter ohne Voreinstellung; Tatsachen- und
  Zuständigkeitsparameter zu § 9 Abs 1).
* Funktionsparameter ohne Voreinstellung: `stimmfuehrerHaftet` (`dafuerGestimmt`, `unrichtigeDarstellung` als
  Tatsachenparameter; `sorgfaltGrobVernachlaessigt` enthält zu § 3 Abs 3 „grobfahrlässig“ einen
  Wertungsanteil, als Pflicht-`Bool` belassen), `kostenersatzNachParagraf45` (`klageVorFrist`, `erstImStreit`,
  `anerkanntOderErfuellt` als Verfahrensparameter; `hinreichendAufgefordert` enthält zu § 8 Abs 2 „hinreichend
  deutlich“ einen Wertungsanteil, als Pflicht-`Bool` belassen).

## Nicht modelliert

* Zu § 1: die Abgrenzung Hoheits- und Privatwirtschaftsverwaltung (RS0102497, RS0049948), Beliehene
  (RS0124590, nur zitiert), der Umfang des Ersatzes (§ 1293 ff ABGB, nur Geld), Amtshaftung für
  Gesetzgebung, Rechtswidrigkeit von Verordnungen, Mitverschulden (§ 1304 ABGB, siehe
  `ABGB/Schadenersatz.lean`).
* Zu § 2: die inhaltliche Beurteilung, wann eine Abhilfemaßnahme offenbar aussichtslos oder ihr Unterlassen
  sorglos war (Wertungsfelder, vom Aufrufer zu entscheiden), Beweislast des Klägers im Einzelnen (nur als
  Eingabe), die Bindung des Amtshaftungsgerichts an den VwGH (RS0050218), Feststellung einer
  Rechtswidrigkeit durch das Höchstgericht, § 2 Abs 1 (kein bestimmtes Organ nötig) als Beweisfrage.
* Zu § 3: Höhe der Mäßigung (§ 2 Abs 2 DHG), Ausgleich unter mehreren Organen, Regress gegen
  Kollegialorgane außer der Haftungsfrage des Stimmführers.
* Zu § 8 Abs 2: die zeitliche Begrenzung des Kostenersatzes („für die Dauer von drei Monaten ab
  Geltendmachung, längstens jedoch bis zum Schluß der mündlichen Streitverhandlung“): Das Modell fragt
  nur, ob die Voraussetzungen des Kostenersatzes vorliegen, nicht, für welchen Zeitraum er zusteht.
* **COVID-19-Fristenhemmung:** § 2 1. COVID-19-JuBG (die Zeit vom 22. März bis 30. April 2020 wird in Verjährungsfristen nicht
  eingerechnet) wendet der OGH auch auf § 6 AHG an (1 Ob 87/23k, `ECLI:AT:OGH0002:2023:0010OB00087.23K.0713.000`). Das Modell
  rechnet sie nicht: Für Fristen, die in diesem Zeitraum liefen, ist sein Ergebnis um diese Tage zu früh.
* Zu § 6 und § 8: Hemmung durch Feststellungsklage und die allgemeinen Gründe der §§ 1494 ff ABGB
  (RS0109755), Vergleichsverhandlungen (RS0034526), Fälligkeit und Zinsen (RS0134228), Verfahrenshilfe (§ 8 Abs 1 Satz 2), Kostenersatz
  der Höhe nach (§ 45 ZPO).
* Zu § 9: Rückersatzklage nach dem ASGG (§ 9 Abs 3), Delegierung nach Abs 4, Fassungen anderer
  Paragraphen (§§ 4, 5, 7, 10 bis 17 AHG, Opferrechte, Verfahrensrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 6, 8, 9 AHG, OGH RS0108081, RS0026901, RS0043435, RS0027565, RS0052920, RS0114221, RS0050336, RS0130160, RS0050392, RS0017550, RS0122387, RS0111778, RS0134228, RS0022989, RS0124590, RS0049948 | `rettungspflicht_verletzt`, `ergreifen_nie_schlechter`, `organ_nie_klagbar`, `regress_nur_ab_grob`, `rechtskraft_haelt_verjaehrung_offen`, `zehnjahresschranke`, `beispiel_mindestjahr_offen`, `rettungspflichtBefreit_bestimmt_bleibt`, `vermeidbar_bestimmt_bleibt`, `AHG.Haftung.pruefe_bestimmt_bleibt`, `rettungspflicht_offen_nie_haftet_oder_verletzt` (verbleibende `Bool`-Voreinstellungen: `AHG.Haftung.Sachverhalt.ausHoechstgerichtlichemErkenntnis` `false` = permissiv für den Geschädigten; `AHG.Haftung.Verjaehrung.zehnJahre` `false` = zehnjährige Frist nicht angenommen)

namespace AustrianLawLean.AHG.Haftung

open AustrianLawLean.ABGB.Schadenersatz
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Haftung des Rechtsträgers (§ 1, § 2 Abs 2 und 3) -/

/-- Sachverhalt eines Amtshaftungsanspruchs (§ 1 Abs 1, § 2 Abs 2 und 3 AHG). Die Beträge sind in
    Cent. Die Wertungsfelder `offenbarAussichtslos` und `sorglos` haben den Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- § 1 Abs 1 und 2: Eine physische Person handelt als Organ „in Vollziehung der Gesetze“
      (Gerichtsbarkeit oder Verwaltung); Pflichtparameter ohne Voreinstellung. -/
  vollziehung : Bool
  /-- § 1 Abs 1: Das Verhalten war rechtswidrig (Pflichtparameter ohne Voreinstellung). -/
  rechtswidrig : Bool
  /-- § 1 Abs 1: Verschulden des Organs („schuldhaft“); Grad nach `ABGB/Schadenersatz.lean`. -/
  verschulden : Verschuldensgrad
  /-- § 1 Abs 1: Der Schaden am Vermögen oder an der Person. -/
  schadenCent : Nat
  /-- § 2 Abs 2 mit OGH RS0108081: Teil des Schadens, der durch Rechtsmittel oder Beschwerde
      abwendbar gewesen wäre (der Kläger muss behaupten und beweisen, welcher Teil nicht
      vermeidbar war). -/
  abwendbarCent : Nat
  /-- § 2 Abs 2: Der Geschädigte hat das Rechtsmittel (die Beschwerde an das Verwaltungsgericht,
      die Revision) ergriffen (Tatsachen- und Verfahrensparameter). -/
  rechtsmittelErgriffen : Bool
  /-- § 2 Abs 2 mit OGH RS0052920: Die Abhilfemaßnahme war offenbar aussichtslos (Wertung,
      Voreinstellung `offen`). -/
  offenbarAussichtslos : Grundlagen.Wertung.Wertung := .offen
  /-- § 2 Abs 2 mit OGH RS0027565: Das Unterlassen des Rechtsmittels war Sorglosigkeit des Geschädigten
      im Umgang mit seinen eigenen Rechtsgütern (Verschulden im Sinn des § 1304 ABGB; Wertung,
      Voreinstellung `offen`). -/
  sorglos : Grundlagen.Wertung.Wertung := .offen
  /-- § 2 Abs 3: Der Anspruch wird aus einem Erkenntnis des VfGH, OGH oder VwGH abgeleitet
      (Tatsachen- und Verfahrensparameter, Voreinstellung `false` = permissiv für den Geschädigten). -/
  ausHoechstgerichtlichemErkenntnis : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Sachverhalt`: `s'` verfeinert `s`, wenn `offenbarAussichtslos` und
    `sorglos` verfeinert werden und alle übrigen Felder gleich bleiben. -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  s.vollziehung = s'.vollziehung ∧
  s.rechtswidrig = s'.rechtswidrig ∧
  s.verschulden = s'.verschulden ∧
  s.schadenCent = s'.schadenCent ∧
  s.abwendbarCent = s'.abwendbarCent ∧
  s.rechtsmittelErgriffen = s'.rechtsmittelErgriffen ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.offenbarAussichtslos s'.offenbarAussichtslos ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.sorglos s'.sorglos ∧
  s.ausHoechstgerichtlichemErkenntnis = s'.ausHoechstgerichtlichemErkenntnis

/-- Ausgang der Prüfung. Alle Fälle, in denen der Anspruch nicht besteht, haben einen eigenen
    Konstruktor; „kein Anspruch“ ist nie ein Ersatz von null, und eine offene Wertung bei der
    Rettungspflicht führt zu `rettungspflichtOffen`. -/
inductive Ergebnis where
  /-- Der Rechtsträger haftet; Ersatz in Cent (§ 1 Abs 1). -/
  | haftet (cent : Nat)
  /-- Kein Handeln „in Vollziehung der Gesetze“ (§ 1 Abs 1, Abs 2). -/
  | keineVollziehung
  /-- Anspruch aus einem Erkenntnis des VfGH, OGH oder VwGH (§ 2 Abs 3). -/
  | hoechstgerichtlichesErkenntnis
  /-- Das Verhalten war nicht rechtswidrig (§ 1 Abs 1). -/
  | nichtRechtswidrig
  /-- Kein Verschulden (§ 1 Abs 1). -/
  | keinVerschulden
  /-- Der Schaden war durch Rechtsmittel oder Beschwerde abwendbar und wurde nicht abgewendet
      (§ 2 Abs 2, „Rettungspflicht“). -/
  | rettungspflichtVerletzt
  /-- § 2 Abs 2 mit OGH RS0052920, RS0027565: Ein positiver Schadensteil wäre abwendbar gewesen und es
      wurde kein Rechtsmittel ergriffen, aber mindestens eine der Wertungen `offenbarAussichtslos` oder
      `sorglos` ist offen; ob und in welcher Höhe gehaftet wird, ist nicht entschieden (AP 177). -/
  | rettungspflichtOffen
  deriving DecidableEq, Repr

/-- § 2 Abs 2 mit OGH RS0052920, RS0027565: Ist der Geschädigte von den Rechtsfolgen der
    Rettungspflicht befreit (Rechtsmittel ergriffen, Maßnahme offenbar aussichtslos oder Unterlassen
    nicht sorglos)? Verknüpfung nach Kleene (`Wertung.oder`, `Wertung.nicht`). Hinweis zum Verhältnis
    der beiden Rechtssätze: Dem Wortlaut nach nennt RS0052920 „Nur“ die Unterlassung offenbar
    aussichtsloser Maßnahmen als unschädlich, während RS0027565 den Anspruchsausschluss an Sorglosigkeit
    bindet; beide stehen in der Entscheidungsliste derselben Entscheidungen (etwa 1 Ob 241/97s,
    1 Ob 123/15t), eine Spannung, die der OGH benennt, ist nicht belegt. Das Modell kombiniert beide
    Ausnahmen gleichrangig über `Wertung.oder`. -/
def rettungspflichtBefreit (s : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.ofBool s.rechtsmittelErgriffen)
    (Grundlagen.Wertung.Wertung.oder s.offenbarAussichtslos
      (Grundlagen.Wertung.Wertung.nicht s.sorglos))

/-- § 2 Abs 2 mit OGH RS0108081, RS0052920, RS0027565: Der vermeidbare Teil des Schadens, den die
    Geschädigte hätte abwenden können (`Option Nat`, `none` bei offener Rettungspflicht-Wertung und
    positivem abwendbarem Schaden). Ist `min abwendbarCent schadenCent = 0`, steht `some 0` unabhängig
    von offenen Wertungen fest. Ergriff sie das Rechtsmittel, war es offenbar aussichtslos (`ja`) oder
    war das Unterlassen nicht sorglos (`sorglos = nein`), ist nichts vermeidbar (`some 0`; RS0052920
    nennt nur die Unterlassung offenbar aussichtsloser Maßnahmen als unschädlich, vgl. den Hinweis bei
    `rettungspflichtBefreit`). -/
def vermeidbar (s : Sachverhalt) : Option Nat :=
  let m := min s.abwendbarCent s.schadenCent
  if m == 0 then some 0
  else match rettungspflichtBefreit s with
  | .ja => some 0
  | .nein => some m
  | .offen => none

/-- Prüfung des Amtshaftungsanspruchs nach § 1 Abs 1 und § 2 Abs 2 und 3 AHG. Reihenfolge der
    Prüfung: Vollziehung, Höchstgericht (§ 2 Abs 3), Rechtswidrigkeit, Verschulden, Rettungspflicht
    (§ 2 Abs 2, mit RS0052920 und RS0027565). Die festen Hürden und ein ergriffenes Rechtsmittel
    schlagen offene Wertungen. Hängt der vermeidbare Teil an offenen Wertungen, liefert `pruefe`
    `rettungspflichtOffen`. Ersetzt wird der Schaden ohne den vermeidbaren Teil; bleibt nichts übrig,
    obwohl ein Teil vermeidbar war, ist es `rettungspflichtVerletzt`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if !s.vollziehung then .keineVollziehung
  else if s.ausHoechstgerichtlichemErkenntnis then .hoechstgerichtlichesErkenntnis
  else if !s.rechtswidrig then .nichtRechtswidrig
  else if !s.verschulden.istVerschulden then .keinVerschulden
  else match vermeidbar s with
  | none => .rettungspflichtOffen
  | some v =>
      if s.schadenCent - v = 0 && 0 < v then .rettungspflichtVerletzt
      else .haftet (s.schadenCent - v)

/-- **Satz (Monotonie von `rettungspflichtBefreit`, AP 177).** -/
theorem rettungspflichtBefreit_mono {s s' : Sachverhalt} (h : s.Verfeinert s') :
    Grundlagen.Wertung.Wertung.Verfeinert (rettungspflichtBefreit s) (rettungspflichtBefreit s') := by
  obtain ⟨_, _, _, _, _, hr, ha, hso, _⟩ := h
  unfold rettungspflichtBefreit
  rw [← hr]
  exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    (Grundlagen.Wertung.Wertung.oder_mono ha (Grundlagen.Wertung.Wertung.nicht_mono hso))

/-- **Satz (bestimmt bleibt bestimmt, `rettungspflichtBefreit`, AP 177).** -/
theorem rettungspflichtBefreit_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s')
    (hb : rettungspflichtBefreit s ≠ .offen) : rettungspflichtBefreit s' = rettungspflichtBefreit s :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (rettungspflichtBefreit_mono h) hb).symm

/-- **Satz (bestimmt bleibt bestimmt, `vermeidbar`, AP 177):** Steht der vermeidbare Schaden fest
    (`some _`), bleibt er bei jeder Verfeinerung der Wertungen gleich. -/
theorem vermeidbar_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s')
    (hb : (vermeidbar s).isSome) : vermeidbar s' = vermeidbar s := by
  have hm : min s.abwendbarCent s.schadenCent = min s'.abwendbarCent s'.schadenCent := by
    rw [h.2.2.2.1, h.2.2.2.2.1]
  unfold vermeidbar at hb ⊢
  rw [← hm]
  cases h0 : (min s.abwendbarCent s.schadenCent == 0)
  · simp only [h0, Bool.false_eq_true, ↓reduceIte] at hb ⊢
    cases hr : rettungspflichtBefreit s with
    | offen => simp [hr] at hb
    | ja =>
      have heq := rettungspflichtBefreit_bestimmt_bleibt h (by simp [hr])
      rw [heq, hr]
    | nein =>
      have heq := rettungspflichtBefreit_bestimmt_bleibt h (by simp [hr])
      rw [heq, hr]
  · simp [h0]

/-- **Satz (bestimmt bleibt bestimmt, `pruefe`, AP 177):** Steht das Ergebnis von `pruefe` fest (nicht
    `rettungspflichtOffen`), bleibt es bei jeder Verfeinerung der Wertungen gleich. -/
theorem pruefe_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s')
    (hb : pruefe s ≠ .rettungspflichtOffen) : pruefe s' = pruefe s := by
  obtain ⟨hv, hrw, hvs, hsc, hab, hre, ha, hso, hhg⟩ := h
  have hfull : s.Verfeinert s' := ⟨hv, hrw, hvs, hsc, hab, hre, ha, hso, hhg⟩
  unfold pruefe at hb ⊢
  rw [← hv, ← hhg, ← hrw, ← hvs, ← hsc]
  by_cases h1 : s.vollziehung = true <;> simp [h1] at hb ⊢
  by_cases h2 : s.ausHoechstgerichtlichemErkenntnis = true <;> simp [h2] at hb ⊢
  by_cases h3 : s.rechtswidrig = true <;> simp [h3] at hb ⊢
  by_cases h4 : s.verschulden.istVerschulden = true <;> simp [h4] at hb ⊢
  cases hvm : vermeidbar s with
  | none => simp [hvm] at hb
  | some v =>
    have heq : vermeidbar s' = some v := by
      rw [vermeidbar_bestimmt_bleibt hfull (by simp [hvm]), hvm]
    simp [heq]

/-- **Satz (offene Rettungspflicht gewährt nie Ersatz und versagt ihn nie, AP 177):** Ist bei positivem
    abwendbarem Schaden die Befreiung von der Rettungspflicht offen, liefert `pruefe` weder `haftet`
    noch `rettungspflichtVerletzt` (entweder greift eine frühere feste Hürde oder `rettungspflichtOffen`). -/
theorem rettungspflicht_offen_nie_haftet_oder_verletzt (s : Sachverhalt)
    (hpos : 0 < min s.abwendbarCent s.schadenCent) (ho : rettungspflichtBefreit s = .offen) :
    (∀ x, pruefe s ≠ .haftet x) ∧ pruefe s ≠ .rettungspflichtVerletzt := by
  have hm0 : (min s.abwendbarCent s.schadenCent == 0) = false := by
    apply beq_false_of_ne
    omega
  have hvm : vermeidbar s = none := by
    unfold vermeidbar
    simp [hm0, ho]
  unfold pruefe
  rw [hvm]
  cases s.vollziehung <;> cases s.ausHoechstgerichtlichemErkenntnis <;>
    cases s.rechtswidrig <;> cases s.verschulden.istVerschulden <;> simp

/-- Hilfssatz: Ein feststehender vermeidbarer Teil ist höchstens der Schaden. -/
theorem vermeidbar_le (s : Sachverhalt) (v : Nat) (h : vermeidbar s = some v) :
    v ≤ s.schadenCent := by
  unfold vermeidbar at h
  dsimp only at h
  by_cases h0 : (min s.abwendbarCent s.schadenCent == 0) = true
  · simp [h0] at h; omega
  · simp [h0] at h
    cases hr : rettungspflichtBefreit s <;> simp [hr] at h <;> omega

/-- Hilfssatz: Die Bedingungen, unter denen `pruefe` auf `haftet` erkennt. -/
theorem haftet_bedingungen (s : Sachverhalt) (x : Nat) (h : pruefe s = .haftet x) :
    s.vollziehung = true ∧ s.ausHoechstgerichtlichemErkenntnis = false ∧ s.rechtswidrig = true ∧
      s.verschulden.istVerschulden = true ∧
      ∃ v, vermeidbar s = some v ∧ x = s.schadenCent - v := by
  unfold pruefe at h
  by_cases h1 : s.vollziehung = true <;> simp [h1] at h
  by_cases h2 : s.ausHoechstgerichtlichemErkenntnis = true <;> simp [h2] at h
  by_cases h3 : s.rechtswidrig = true <;> simp [h3] at h
  by_cases h4 : s.verschulden.istVerschulden = true <;> simp [h4] at h
  cases hvm : vermeidbar s with
  | none => simp [hvm] at h
  | some v =>
    simp [hvm] at h
    by_cases h5 : s.schadenCent - v = 0 ∧ 0 < v <;> simp [h5] at h
    refine ⟨h1, by simpa using h2, h3, h4, v, rfl, ?_⟩
    omega

/-- Befund: Haftet der Rechtsträger, so höchstens für den Schaden. -/
theorem ersatz_hoechstens_schaden (s : Sachverhalt) (x : Nat) (h : pruefe s = .haftet x) :
    x ≤ s.schadenCent := by
  obtain ⟨-, -, -, -, v, -, hx⟩ := haftet_bedingungen s x h
  omega

/-- Befund: Ohne Verschulden im Sinn des ABGB haftet der Rechtsträger nie. -/
theorem haftung_setzt_verschulden_voraus (s : Sachverhalt) (x : Nat) (h : pruefe s = .haftet x) :
    s.verschulden.istVerschulden = true :=
  (haftet_bedingungen s x h).2.2.2.1

/-- Befund (Rettungspflicht, § 2 Abs 2): War der ganze Schaden (mehr als null) durch das Rechtsmittel
    abwendbar und wurde es weder ergriffen noch war es offenbar aussichtslos (`nein`), und war das
    Unterlassen sorglos (`ja`), besteht trotz Vollziehung, Rechtswidrigkeit und Verschulden kein Anspruch. -/
theorem rettungspflicht_verletzt (s : Sachverhalt) (hv : s.vollziehung = true)
    (hh : s.ausHoechstgerichtlichemErkenntnis = false) (hr : s.rechtswidrig = true)
    (hs : s.verschulden.istVerschulden = true) (hpos : 0 < s.schadenCent)
    (hab : s.schadenCent ≤ s.abwendbarCent) (he : s.rechtsmittelErgriffen = false)
    (ha : s.offenbarAussichtslos = .nein) (hso : s.sorglos = .ja) :
    pruefe s = .rettungspflichtVerletzt := by
  have hmin : min s.abwendbarCent s.schadenCent = s.schadenCent := by omega
  have hb : rettungspflichtBefreit s = .nein := by
    simp [rettungspflichtBefreit, he, ha, hso, Grundlagen.Wertung.Wertung.ofBool,
          Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.nicht]
  have hm : vermeidbar s = some s.schadenCent := by
    unfold vermeidbar
    dsimp only
    rw [hmin, hb]
    have hne : (s.schadenCent == 0) = false := beq_false_of_ne (by omega)
    simp [hne]
  simp [pruefe, hv, hh, hr, hs, hm, hpos]

/-- Befund (§ 2 Abs 2, RS0027565): War das Unterlassen des Rechtsmittels keine Sorglosigkeit (`nein`),
    so schadet es dem Ersatz nicht: Der volle Schaden wird ersetzt (bei sonst gleichen Voraussetzungen),
    unabhängig davon, ob `offenbarAussichtslos` entschieden oder offen ist. -/
theorem ohne_sorglosigkeit_voller_ersatz (s : Sachverhalt) (hv : s.vollziehung = true)
    (hh : s.ausHoechstgerichtlichemErkenntnis = false) (hr : s.rechtswidrig = true)
    (hs : s.verschulden.istVerschulden = true) (hso : s.sorglos = .nein) :
    pruefe s = .haftet s.schadenCent := by
  have hb : rettungspflichtBefreit s = .ja := by
    unfold rettungspflichtBefreit
    rw [hso]
    cases s.rechtsmittelErgriffen <;> cases s.offenbarAussichtslos <;>
      simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder,
            Grundlagen.Wertung.Wertung.nicht]
  have hm : vermeidbar s = some 0 := by
    unfold vermeidbar
    rw [hb]
    by_cases h0 : (min s.abwendbarCent s.schadenCent == 0) = true <;> simp [h0]
  simp [pruefe, hv, hh, hr, hs, hm]

/-- Befund (§ 2 Abs 2, RS0108081): Ist nur ein Teil des Schadens abwendbar gewesen (Annahme: das
    Rechtsmittel war nicht offenbar aussichtslos, `.nein`, und das Unterlassen war sorglos, `.ja`),
    besteht der Anspruch auf den übrigen Teil (Schaden 10 000, davon abwendbar 4 000: Ersatz 6 000). -/
theorem teilweise_abwendbar :
    pruefe { vollziehung := true, rechtswidrig := true, verschulden := .leicht, schadenCent := 1000000,
             abwendbarCent := 400000, rechtsmittelErgriffen := false,
             offenbarAussichtslos := .nein, sorglos := .ja } = .haftet 600000 := by
  decide

/-- Befund: Das Ergreifen des Rechtsmittels schadet nie. Haftet der Rechtsträger bei unterlassenem
    Rechtsmittel mit `x`, so haftet er bei sonst gleichem, aber ergriffenem Rechtsmittel mit `y ≥ x`. -/
theorem ergreifen_nie_schlechter (s : Sachverhalt) (x : Nat) (h : pruefe s = .haftet x) :
    ∃ y, pruefe { s with rechtsmittelErgriffen := true } = .haftet y ∧ x ≤ y := by
  obtain ⟨h1, h2, h3, h4, v, -, hx⟩ := haftet_bedingungen s x h
  have hb : rettungspflichtBefreit { s with rechtsmittelErgriffen := true } = .ja := by
    simp [rettungspflichtBefreit, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder]
  have hm : vermeidbar { s with rechtsmittelErgriffen := true } = some 0 := by
    unfold vermeidbar
    rw [hb]
    by_cases h0 : (min s.abwendbarCent s.schadenCent == 0) = true <;> simp [h0]
  refine ⟨s.schadenCent, ?_, ?_⟩
  · unfold pruefe
    rw [hm]
    simp [h1, h2, h3, h4]
  · omega

/-! ## Haftende Rechtsträger und das Organ (§ 1 Abs 1 und 3, § 9 Abs 5) -/

/-- Die möglichen Beklagten einer Klage auf Ersatz (§ 1 Abs 1, § 9 Abs 5). -/
inductive Beklagter where
  /-- Der Rechtsträger. -/
  | rechtstraeger
  /-- Das handelnde Organ als physische Person. -/
  | organ
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Halbsatz 2 und § 9 Abs 5: Gegen den Rechtsträger ist der Ersatz im Rechtsweg
    geltend zu machen (vor dem Landesgericht nach § 9 Abs 1); gegen das Organ nicht. Dass auch ein
    Anspruch nach den allgemeinen Bestimmungen des ABGB gegen das Organ nicht in Betracht kommt, folgt
    aus OGH RS0022989; der Rechtsweg gegen das Organ ist unabhängig vom Anspruchsgrund ausgeschlossen. -/
def klagbar : Beklagter → Bool
  | .rechtstraeger => true
  | .organ => false

/-- Befund: Das Organ ist dem Geschädigten gegenüber nie klagbar (§ 9 Abs 5). -/
theorem organ_nie_klagbar : klagbar .organ = false := rfl

/-- § 1 Abs 3 Satz 1: Neben dem Rechtsträger des Organs (`handelnder`) haftet zur ungeteilten Hand
    der Rechtsträger, der das Organ gewählt, ernannt oder sonst bestellt hat (`bestellender`).
    Rechtsträger sind durch Zahlen vertreten. -/
def haftende (handelnder bestellender : Nat) : List Nat :=
  if handelnder = bestellender then [handelnder] else [handelnder, bestellender]

/-- Befund: Der bestellende Rechtsträger haftet stets mit, der handelnde ebenso. -/
theorem bestellender_haftet_mit (h b : Nat) : b ∈ haftende h b ∧ h ∈ haftende h b := by
  unfold haftende
  split <;> simp_all

/-- Gerichtsstand des § 9 Abs 1: Landesgericht für Zivilrechtssachen im Sprengel der
    Rechtsverletzung. -/
structure Gericht where
  /-- Nummer des Sprengels. -/
  sprengel : Nat
  /-- Ob es das mit Zivilrechtssachen betraute Landesgericht ist. -/
  landesgerichtZivil : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Ausschließlich zuständig in erster Instanz ist das Landesgericht für Zivilrechtssachen,
    in dessen Sprengel die Rechtsverletzung begangen wurde. -/
def zustaendig (g : Gericht) (sprengelDerRechtsverletzung : Nat) : Bool :=
  g.landesgerichtZivil && g.sprengel == sprengelDerRechtsverletzung

/-! ## Rückersatz gegen das Organ (§ 3, § 6 Abs 2) -/

/-- § 3 Abs 1: Der Rechtsträger kann nur bei vorsätzlicher oder grob fahrlässiger Verursachung
    Rückersatz begehren (Verschuldensgrad aus `ABGB/Schadenersatz.lean`). -/
def regress (g : Verschuldensgrad) : Bool := g.mindestensGrob

/-- § 3 Abs 2 Satz 1: Bei grober Fahrlässigkeit kann das Gericht den Rückersatz mäßigen; bei
    Vorsatz sieht das Gesetz keine Mäßigung vor. -/
def maessigungMoeglich (g : Verschuldensgrad) : Bool := g == .grob

/-- Befund: Ohne grobe Fahrlässigkeit gibt es keinen Regress. -/
theorem regress_nur_ab_grob (g : Verschuldensgrad) (h : regress g = true) : 2 ≤ g.rang := by
  unfold regress Verschuldensgrad.mindestensGrob at h
  exact of_decide_eq_true h

/-- Befund: Mäßigung gibt es nur dort, wo es auch Regress gibt. -/
theorem massigung_nur_bei_grober (g : Verschuldensgrad) (h : maessigungMoeglich g = true) :
    regress g = true := by
  cases g <;> simp_all [maessigungMoeglich, regress, Verschuldensgrad.mindestensGrob,
    Verschuldensgrad.rang]

/-- § 3 Abs 3: Von einem Kollegialorgan beschlossen haften nur die Stimmführer, die dafür gestimmt
    haben; beruht der Beschluss auf einer unvollständigen oder unrichtigen Darstellung des
    Berichterstatters, auch diese nicht, es sei denn, sie ließen die pflichtmäßige Sorgfalt
    grob fahrlässig außer Acht. -/
def stimmfuehrerHaftet (dafuerGestimmt unrichtigeDarstellung sorgfaltGrobVernachlaessigt : Bool) : Bool :=
  dafuerGestimmt && (!unrichtigeDarstellung || sorgfaltGrobVernachlaessigt)

/-- Befund: Wer nicht für den Beschluss gestimmt hat, haftet nie. -/
theorem dagegen_haftet_nie (u g : Bool) : stimmfuehrerHaftet false u g = false := by
  simp [stimmfuehrerHaftet]

/-! ## Aufforderungsverfahren (§ 8) -/

/-- § 8 Abs 1: Ende der Frist von drei Monaten, binnen derer der Rechtsträger auf die Aufforderung
    antworten soll (Fristende nach § 32 Abs 2 AVG). -/
def aufforderungsfristEnde (aufforderung : Datum) : Tag :=
  (plusMonate aufforderung 3).toTag

/-- § 8 Abs 2: Die Klage wurde vor Ablauf der Frist erhoben (höchstens am letzten Tag der Frist). -/
def klageVorFristablauf (aufforderung : Datum) (klage : Tag) : Bool :=
  klage ≤ aufforderungsfristEnde aufforderung

/-- § 8 Abs 2: Kostenersatz nach § 45 ZPO steht dem Rechtsträger zu, soweit er anerkennt oder
    erfüllt, wenn der Geschädigte nicht oder nicht hinreichend deutlich aufgefordert, vor Fristablauf
    geklagt oder den Anspruch erst im Rechtsstreit geltend gemacht hat. -/
def kostenersatzNachParagraf45 (hinreichendAufgefordert klageVorFrist erstImStreit anerkanntOderErfuellt : Bool) :
    Bool :=
  (!hinreichendAufgefordert || klageVorFrist || erstImStreit) && anerkanntOderErfuellt

/-- Befund: Erkennt der Rechtsträger nicht an und erfüllt er nicht, gibt es keinen Kostenersatz. -/
theorem kostenersatz_nur_bei_anerkenntnis (a k e : Bool) :
    kostenersatzNachParagraf45 a k e false = false := by
  simp [kostenersatzNachParagraf45]

/-- Befund: Wer ordentlich aufgefordert hat, nach Ablauf der Frist klagt und den Anspruch nicht erst
    im Streit geltend macht, löst nie Kostenersatz aus. -/
theorem ordentliche_aufforderung_kein_kostenersatz (anerkannt : Bool) :
    kostenersatzNachParagraf45 true false false anerkannt = false := by
  simp [kostenersatzNachParagraf45]

/-! ## Verjährung (§ 6) -/

/-- Eingaben zur Verjährung eines Ersatzanspruchs nach § 6 Abs 1 AHG. -/
structure Verjaehrung where
  /-- Tag, an dem der Schaden dem Geschädigten bekanntgeworden ist. Ohne Wirkung, wenn `zehnJahre` gesetzt ist. -/
  kenntnis : Datum
  /-- Tag der Entstehung des Schadens (für die zehnjährige Frist). -/
  entstehung : Datum
  /-- § 6 Abs 1 Satz 2: Der Schaden ist nicht bekanntgeworden (auch nicht innerhalb der zehn Jahre, sonst gilt `false`
      mit der Schranke nach RS0130160) oder stammt aus einer nur vorsätzlich begehbaren, mit mehr als einjähriger
      Freiheitsstrafe bedrohten gerichtlich strafbaren Handlung. -/
  zehnJahre : Bool := false
  /-- Tag der Rechtskraft einer rechtsverletzenden Entscheidung oder Verfügung, falls es eine gibt (nach RS0122235 nur
      Entscheidungen, die der Rechtskraft fähig sind; nach RS0050345 der Tag, an dem über die bekämpfte Entscheidung
      endgültig abgesprochen wurde). -/
  rechtskraft : Option Datum := none
  /-- Tag, an dem die Aufforderung nach § 8 dem Rechtsträger zuging, falls sie erging. -/
  aufforderung : Option Datum := none
  /-- Tag der Zustellung der Antwort des Rechtsträgers, falls er antwortete. -/
  antwort : Option Tag := none

/-- Schaden entstanden und bekannt am 9. Oktober 2026, sonst nichts. -/
def beispielVerjaehrung : Verjaehrung := { kenntnis := ⟨2026, 10, 9⟩, entstehung := ⟨2026, 10, 9⟩ }

/-- § 6 Abs 1 Satz 3: Tag, bis zu dem die Aufforderung vom Tag `a` hemmt: Ende der drei Monate, bei früherer Antwort deren
    Zustellung (Anwendung: Das Ende der drei Monate selbst rückt nicht auf den nächsten Werktag). -/
def hemmungEnde (a : Datum) (antwort : Option Tag) : Tag :=
  match antwort with
  | some z => min z (aufforderungsfristEnde a)
  | none => aufforderungsfristEnde a

/-- § 6 Abs 1 Satz 3: Dauer der Hemmung in Tagen: von der Aufforderung bis zum Ende der Frist von drei Monaten oder, wenn der
    Rechtsträger innerhalb der Frist antwortet, bis zur Zustellung der Antwort. -/
def hemmungTage (aufforderung : Datum) (antwort : Option Tag) : Nat :=
  hemmungEnde aufforderung antwort - aufforderung.toTag

/-- Die Hemmungstage, die nach dem Beginn `beginn` der Frist liegen (Lesart: Gehemmt werden kann nur eine laufende Frist). -/
def hemmungTageAb (beginn : Tag) (aufforderung : Datum) (antwort : Option Tag) : Nat :=
  hemmungEnde aufforderung antwort - max aufforderung.toTag beginn

/-- § 6 Abs 1 Satz 1: „keinesfalls aber vor einem Jahr nach Rechtskraft“; ohne Rechtskraft 0. -/
def fristMindest (v : Verjaehrung) : Tag :=
  match v.rechtskraft with
  | some r => (plusJahre r 1).toTag
  | none => 0

/-- § 6 Abs 1 Satz 1 und 2 mit RS0114221 und RS0050336: die Frist nach ihrer Art (drei Jahre ab Kenntnis oder mit `zehnJahre`
    zehn Jahre ab Entstehung), nicht vor einem Jahr nach Rechtskraft. Ohne die Zehnjahresschranke des RS0130160 (dafür
    `fristLaufend`) und ohne Verschiebung und Hemmung. -/
def fristEndeOhneHemmung (v : Verjaehrung) : Tag :=
  max (if v.zehnJahre then (plusJahre v.entstehung 10).toTag else (plusJahre v.kenntnis 3).toTag)
    (match v.rechtskraft with
     | some r => (plusJahre r 1).toTag
     | none => 0)

/-- Die laufende Frist ohne die Ablaufhemmung durch die Rechtskraft, mit `hk` Hemmungstagen an der Dreijahresfrist und `he`
    an der Zehnjahresfrist. Mit `zehnJahre`: zehn Jahre ab Entstehung (RS0050392). Sonst drei Jahre ab Kenntnis, aber nicht über
    zehn Jahre ab Entstehung hinaus (RS0130160). -/
def fristLaufend (v : Verjaehrung) (hk he : Nat) : Tag :=
  if v.zehnJahre then (plusJahre v.entstehung 10).toTag + he
  else min ((plusJahre v.kenntnis 3).toTag + hk) ((plusJahre v.entstehung 10).toTag + he)

/-- § 6 Abs 1: Letzter Tag der Klage nach der Regel `r` im Kalender `k` unter den Annahmen `kf` (der Karfreitag zählt als
    freier Tag) und `voll`. `voll = true` ist die großzügige Lesart: Die ganze Dauer der Hemmung zählt, auch Tage vor Beginn
    der Frist, und eine Hemmung, die über das Ende des Jahres nach Rechtskraft hinausreicht, verlängert auch dieses Jahr
    (so OGH 1 Ob 55/04a, ohne dass es bestritten war). `voll = false`: Nur Tage der laufenden Frist zählen, das Jahr nach
    Rechtskraft verschiebt sich nicht. Endet die Hemmung spätestens mit diesem Jahr, verlängert sie es in keiner Lesart
    (OGH 1 Ob 53/07m, RS0122387). Die Aufforderung wirkt nur, wenn sie bis zum (verschobenen) Ende der gehemmten Frist
    ergeht. Zuerst wird die Hemmung zugezählt, dann verschoben. -/
def endeUnter (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf voll : Bool) : Tag :=
  let grund := fristLaufend v 0 0
  let letzter := r.verschiebe k kf (if voll then max grund (fristMindest v) else grund)
  match v.aufforderung with
  | none => r.verschiebe k kf (max grund (fristMindest v))
  | some a =>
    if a.toTag ≤ letzter then
      r.verschiebe k kf
        (if voll then
           (if hemmungEnde a v.antwort ≤ fristMindest v then
              max (fristLaufend v (hemmungTage a v.antwort) (hemmungTage a v.antwort)) (fristMindest v)
            else max grund (fristMindest v) + hemmungTage a v.antwort)
         else max (fristLaufend v (hemmungTageAb v.kenntnis.toTag a v.antwort)
           (hemmungTageAb v.entstehung.toTag a v.antwort)) (fristMindest v))
    else r.verschiebe k kf (max grund (fristMindest v))

/-- § 6 Abs 1: Die Klagefrist: ihr letzter Tag, oder `offen` zwischen zwei Tagen, wenn die Lesart zur Hemmung oder die
    Notifikation des Karfreitags das Ergebnis ändert. Die Regel `r` der Verschiebung eines freien Endtags wählt der Aufrufer
    (RS0017550: § 903 Satz 3 ABGB gilt auch für Verjährungsfristen; `Regel.zivilrecht` in den Beispielen). Die Hemmung nach
    § 2 1. COVID-19-JuBG (22. März bis 30. April 2020, 1 Ob 87/23k) ist nicht eingerechnet. -/
def klagefrist (v : Verjaehrung) (r : Regel) (k : Fristkalender) : Ende :=
  Ende.aus (k.auswerten fun kf => endeUnter v r k kf false).frueh (k.auswerten fun kf => endeUnter v r k kf true).spaet

/-- Ist der Ersatzanspruch am Tag `klage` verjährt? `offen`, wenn der Tag zwischen den möglichen Fristenden liegt. -/
def verjaehrt (v : Verjaehrung) (r : Regel) (k : Fristkalender) (klage : Tag) : Wertung :=
  ((klagefrist v r k).rechtzeitig klage).nicht

/-- § 6 Abs 2: Rückersatzansprüche verjähren sechs Monate nach Ablauf des Tages, an dem der Rechtsträger den Ersatzanspruch
    anerkannt hat oder rechtskräftig verurteilt wurde; der letzte Tag rückt nach der Regel `r`. -/
def rueckersatzVerjaehrt (anerkannt : Datum) (r : Regel) (k : Fristkalender) (klage : Tag) : Wertung :=
  ((r.ende k (plusMonate anerkannt 6).toTag).rechtzeitig klage).nicht

/-- Befund: Die Hemmung dauert höchstens bis zum Ende der Frist von drei Monaten. -/
theorem hemmung_hoechstens_drei_monate (a : Datum) (z : Option Tag) :
    hemmungTage a z ≤ aufforderungsfristEnde a - a.toTag := by
  unfold hemmungTage hemmungEnde
  cases z with
  | none => exact Nat.le_refl _
  | some z => exact Nat.sub_le_sub_right (Nat.min_le_right _ _) _

/-- Die Regel verschiebt nie nach vorne und erhält die Reihenfolge. -/
theorem verschiebe_mono (r : Regel) (k : Fristkalender) (kf : Bool) {a b : Tag} (h : a ≤ b) :
    r.verschiebe k kf a ≤ r.verschiebe k kf b :=
  verschiebeP_mono _ _ _ _ h

/-- **Satz (Jahr nach Rechtskraft, für alle Eingaben):** Unter jeder Annahme endet die Klagefrist nicht vor einem Jahr nach
    der Rechtskraft, gleich ob die Dreijahresfrist, die Zehnjahresfrist oder die Zehnjahresschranke läuft und ob aufgefordert
    wurde (§ 6 Abs 1 Satz 1, RS0114221, RS0050336). -/
theorem mindestjahr_le_endeUnter (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf voll : Bool) :
    fristMindest v ≤ endeUnter v r k kf voll := by
  have h : ∀ x, fristMindest v ≤ x → fristMindest v ≤ r.verschiebe k kf x :=
    fun x hx => Nat.le_trans hx (verschiebeP_nie_frueher _ _ _)
  unfold endeUnter
  dsimp only
  repeat' split
  all_goals apply h
  all_goals first
    | exact Nat.le_max_right _ _
    | exact Nat.le_trans (Nat.le_max_right _ _) (Nat.le_add_right _ _)

/-- Gilt eine Schranke für beide Annahmen zum Karfreitag, so gilt sie auch für den frühesten Tag des ausgewerteten Endes. -/
theorem le_frueh_auswerten (k : Fristkalender) (g : Bool → Tag) (x : Tag) (h : ∀ b, x ≤ g b) :
    x ≤ (k.auswerten g).frueh := by
  unfold Fristkalender.auswerten
  cases k.karfreitagNotifiziert with
  | ja => exact h true
  | nein => exact h false
  | offen =>
    unfold Ende.aus
    dsimp only
    split <;> exact h false

/-- **Satz (`rechtskraft_haelt_verjaehrung_offen`, für alle Eingaben):** Bis ein Jahr nach der Rechtskraft der
    rechtsverletzenden Entscheidung ist ein Ersatzanspruch nie verjährt, auch nicht, wenn die zehn Jahre längst um sind. -/
theorem rechtskraft_haelt_verjaehrung_offen (v : Verjaehrung) (r : Regel) (k : Fristkalender) (rk : Datum) (klage : Tag)
    (hr : v.rechtskraft = some rk) (hk : klage ≤ (plusJahre rk 1).toTag) : verjaehrt v r k klage = .nein := by
  have hm : fristMindest v = (plusJahre rk 1).toTag := by simp [fristMindest, hr]
  have h1 : klage ≤ (k.auswerten fun kf => endeUnter v r k kf false).frueh :=
    le_frueh_auswerten _ _ _ fun b => Nat.le_trans (hm ▸ hk) (mindestjahr_le_endeUnter v r k b false)
  have h2 : (klagefrist v r k).rechtzeitig klage = .ja := by
    unfold klagefrist Ende.aus
    split
    · rename_i h
      simp only [Ende.rechtzeitig, Wertung.ofBool, h1, decide_true]
    · simp only [Ende.rechtzeitig, h1, ↓reduceIte]
  simp [verjaehrt, h2, Wertung.nicht]

/-- **Satz (Zehnjahresschranke, RS0130160, für alle Eingaben ohne Rechtskraft und Aufforderung):** Wird der Schaden bekannt,
    endet die Frist am früheren von drei Jahren ab Kenntnis und zehn Jahren ab Entstehung (dann verschoben). Sie endet also nie
    nach dem (verschobenen) Ende der zehn Jahre, auch wenn die Kenntnis erst im zehnten Jahr eintritt. -/
theorem zehnjahresschranke (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf voll : Bool) (h10 : v.zehnJahre = false)
    (hr : v.rechtskraft = none) (ha : v.aufforderung = none) :
    endeUnter v r k kf voll =
        r.verschiebe k kf (min (plusJahre v.kenntnis 3).toTag (plusJahre v.entstehung 10).toTag) ∧
      endeUnter v r k kf voll ≤ r.verschiebe k kf (plusJahre v.entstehung 10).toTag := by
  have h : endeUnter v r k kf voll =
      r.verschiebe k kf (min (plusJahre v.kenntnis 3).toTag (plusJahre v.entstehung 10).toTag) := by
    simp [endeUnter, ha, fristLaufend, h10, fristMindest, hr]
  exact ⟨h, h ▸ verschiebe_mono r k kf (Nat.min_le_right _ _)⟩

/-- **Satz (ohne Schranke und Aufforderung):** Liegen die drei Jahre ab Kenntnis nicht nach den zehn Jahren ab Entstehung, ist die
    Klagefrist ohne Aufforderung das verschobene `fristEndeOhneHemmung`. -/
theorem endeUnter_ohne_aufforderung (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf voll : Bool) (h10 : v.zehnJahre = false)
    (ha : v.aufforderung = none) (h : (plusJahre v.kenntnis 3).toTag ≤ (plusJahre v.entstehung 10).toTag) :
    endeUnter v r k kf voll = r.verschiebe k kf (fristEndeOhneHemmung v) := by
  simp only [endeUnter, ha, fristLaufend, h10, Bool.false_eq_true, ↓reduceIte, Nat.add_zero, Nat.min_eq_left h]
  cases h : v.rechtskraft <;> simp [fristEndeOhneHemmung, fristMindest, h, h10]

/-- Anwendung auf das Grundbeispiel. -/
example : endeUnter beispielVerjaehrung .art5 (argKalender .offen) false false =
    Regel.art5.verschiebe (argKalender .offen) false (fristEndeOhneHemmung beispielVerjaehrung) :=
  endeUnter_ohne_aufforderung _ _ _ _ _ rfl rfl (by decide +kernel)

/-- Mehr Hemmungstage verkürzen die laufende Frist nie. -/
theorem fristLaufend_mono (v : Verjaehrung) {hk hk' he he' : Nat} (h1 : hk ≤ hk') (h2 : he ≤ he') :
    fristLaufend v hk he ≤ fristLaufend v hk' he' := by
  unfold fristLaufend
  split
  · exact Nat.add_le_add_left h2 _
  · exact Nat.le_min.2 ⟨Nat.le_trans (Nat.min_le_left _ _) (Nat.add_le_add_left h1 _),
      Nat.le_trans (Nat.min_le_right _ _) (Nat.add_le_add_left h2 _)⟩

/-- **Satz (Aufforderung verkürzt nie, für alle Eingaben):** Unter jeder Annahme ist die Klagefrist mit einer Aufforderung
    mindestens so lang wie ohne. -/
theorem aufforderung_verlaengert (v : Verjaehrung) (a : Datum) (r : Regel) (k : Fristkalender) (kf voll : Bool) :
    endeUnter { v with aufforderung := none } r k kf voll ≤ endeUnter { v with aufforderung := some a } r k kf voll := by
  have hn : endeUnter { v with aufforderung := none } r k kf voll =
      r.verschiebe k kf (max (fristLaufend v 0 0) (fristMindest v)) := rfl
  rw [hn]
  show r.verschiebe k kf (max (fristLaufend v 0 0) (fristMindest v)) ≤
    (if a.toTag ≤ r.verschiebe k kf (if voll then max (fristLaufend v 0 0) (fristMindest v) else fristLaufend v 0 0) then
      r.verschiebe k kf
        (if voll then
           (if hemmungEnde a v.antwort ≤ fristMindest v then
              max (fristLaufend v (hemmungTage a v.antwort) (hemmungTage a v.antwort)) (fristMindest v)
            else max (fristLaufend v 0 0) (fristMindest v) + hemmungTage a v.antwort)
         else max (fristLaufend v (hemmungTageAb v.kenntnis.toTag a v.antwort)
           (hemmungTageAb v.entstehung.toTag a v.antwort)) (fristMindest v))
     else r.verschiebe k kf (max (fristLaufend v 0 0) (fristMindest v)))
  repeat' split
  all_goals first
    | exact Nat.le_refl _
    | exact verschiebe_mono r k kf (Nat.le_add_right _ _)
    | exact verschiebe_mono r k kf (Nat.max_le.2 ⟨Nat.le_trans (fristLaufend_mono v (Nat.zero_le _) (Nat.zero_le _))
        (Nat.le_max_left _ _), Nat.le_max_right _ _⟩)
    | exact verschiebe_mono r k kf (Nat.max_le.2 ⟨Nat.le_trans (fristLaufend_mono v (Nat.zero_le _) (Nat.zero_le _))
        (Nat.le_max_left _ _), Nat.le_max_right _ _⟩)

/-- **Satz (Aufforderung ganz im Jahr nach Rechtskraft, OGH 1 Ob 53/07m, für alle Eingaben):** Endet die Hemmung spätestens
    ein Jahr nach der Rechtskraft und reicht die um sie verlängerte laufende Frist auch nicht darüber hinaus, ändert die
    Aufforderung unter keiner Annahme etwas. -/
theorem aufforderung_im_mindestjahr_bedeutungslos (v : Verjaehrung) (a : Datum) (r : Regel) (k : Fristkalender)
    (kf voll : Bool) (h1 : hemmungEnde a v.antwort ≤ fristMindest v)
    (h2 : fristLaufend v (hemmungTage a v.antwort) (hemmungTage a v.antwort) ≤ fristMindest v) :
    endeUnter { v with aufforderung := some a } r k kf voll = endeUnter { v with aufforderung := none } r k kf voll := by
  have hab : ∀ b, hemmungTageAb b a v.antwort ≤ hemmungTage a v.antwort :=
    fun b => Nat.sub_le_sub_left (Nat.le_max_left _ _) _
  have h0 : max (fristLaufend v 0 0) (fristMindest v) = fristMindest v :=
    Nat.max_eq_right (Nat.le_trans (fristLaufend_mono v (Nat.zero_le _) (Nat.zero_le _)) h2)
  have hu : max (fristLaufend v (hemmungTageAb v.kenntnis.toTag a v.antwort)
      (hemmungTageAb v.entstehung.toTag a v.antwort)) (fristMindest v) = fristMindest v :=
    Nat.max_eq_right (Nat.le_trans (fristLaufend_mono v (hab _) (hab _)) h2)
  have ho : max (fristLaufend v (hemmungTage a v.antwort) (hemmungTage a v.antwort)) (fristMindest v) = fristMindest v :=
    Nat.max_eq_right h2
  have hn : endeUnter { v with aufforderung := none } r k kf voll =
      r.verschiebe k kf (max (fristLaufend v 0 0) (fristMindest v)) := rfl
  rw [hn]
  show (if a.toTag ≤ r.verschiebe k kf (if voll then max (fristLaufend v 0 0) (fristMindest v) else fristLaufend v 0 0) then
      r.verschiebe k kf
        (if voll then
           (if hemmungEnde a v.antwort ≤ fristMindest v then
              max (fristLaufend v (hemmungTage a v.antwort) (hemmungTage a v.antwort)) (fristMindest v)
            else max (fristLaufend v 0 0) (fristMindest v) + hemmungTage a v.antwort)
         else max (fristLaufend v (hemmungTageAb v.kenntnis.toTag a v.antwort)
           (hemmungTageAb v.entstehung.toTag a v.antwort)) (fristMindest v))
     else r.verschiebe k kf (max (fristLaufend v 0 0) (fristMindest v))) = _
  rw [ite_eq_left h1, hu, ho, h0]
  repeat' split
  all_goals rfl

/-! ### Beispiele zur Verjährung -/

/-- Die Auswertung der Beispiele: Regel des Zivilrechts, Feiertage des ARG für jedes Jahr, Karfreitag offen. -/
def beispielVerjaehrt (v : Verjaehrung) (klage : Tag) : Wertung := verjaehrt v Regel.zivilrecht (argKalender .offen) klage

/-- Beispiele (§ 6 Abs 1): drei Jahre bis 9. Oktober 2029. Antwortet der Rechtsträger auf die Aufforderung vom 5. Dezember 2026
    am 20. Dezember 2026, endet die Frist 15 Tage später (24. Oktober 2029); ohne Antwort 90 Tage später (7. Jänner 2030). Mit
    `zehnJahre` bis 9. Oktober 2036. Rechtskraft am 1. November 2028: ein Jahr danach ist Allerheiligen, die Klage am
    2. November 2029 ist rechtzeitig. -/
theorem verjaehrung_beispiele :
    let v := beispielVerjaehrung
    beispielVerjaehrt v (tagNr 2029 10 9) = .nein ∧ beispielVerjaehrt v (tagNr 2029 10 10) = .ja ∧
    hemmungTage ⟨2026, 12, 5⟩ (some (tagNr 2026 12 20)) = 15 ∧ hemmungTage ⟨2026, 12, 5⟩ none = 90 ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 12, 5⟩, antwort := some (tagNr 2026 12 20) }
      (tagNr 2029 10 24) = .nein ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 12, 5⟩, antwort := some (tagNr 2026 12 20) }
      (tagNr 2029 10 25) = .ja ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 12, 5⟩ } (tagNr 2030 1 7) = .nein ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 12, 5⟩ } (tagNr 2030 1 8) = .ja ∧
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 5) = true ∧ klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 6) = false ∧
    beispielVerjaehrt { v with zehnJahre := true } (tagNr 2036 10 9) = .nein ∧
    beispielVerjaehrt { v with zehnJahre := true } (tagNr 2036 10 10) = .ja ∧
    beispielVerjaehrt { v with rechtskraft := some ⟨2028, 11, 1⟩ } (tagNr 2029 11 2) = .nein ∧
    beispielVerjaehrt { v with rechtskraft := some ⟨2028, 11, 1⟩ } (tagNr 2029 11 3) = .ja := by
  decide +kernel

/-- **Grenze (RS0130160):** Schaden entstanden am 1. März 2022, bekannt erst am 1. März 2031: nicht drei Jahre ab Kenntnis,
    sondern Ende am 1. März 2032, zehn Jahre nach der Entstehung. -/
theorem beispiel_zehnjahresschranke :
    let v : Verjaehrung := { kenntnis := ⟨2031, 3, 1⟩, entstehung := ⟨2022, 3, 1⟩ }
    beispielVerjaehrt v (tagNr 2032 3 1) = .nein ∧ beispielVerjaehrt v (tagNr 2032 3 2) = .ja := by
  decide +kernel

/-- **Grenze (RS0050336):** Zehnjahresfrist und Rechtskraft erst am 15. Juni 2038: ein volles Jahr ab Rechtskraft. -/
theorem beispiel_zehn_jahre_mindestjahr :
    let v := { beispielVerjaehrung with zehnJahre := true, rechtskraft := some ⟨2038, 6, 15⟩ }
    beispielVerjaehrt v (tagNr 2039 6 15) = .nein ∧ beispielVerjaehrt v (tagNr 2039 6 16) = .ja := by
  decide +kernel

/-- Anwendung des Satzes `rechtskraft_haelt_verjaehrung_offen`: Rechtskraft am 15. Juni 2038, Klage am 1. Juni 2039. -/
example : beispielVerjaehrt { beispielVerjaehrung with zehnJahre := true, rechtskraft := some ⟨2038, 6, 15⟩ }
    (tagNr 2039 6 1) = .nein :=
  rechtskraft_haelt_verjaehrung_offen _ _ _ ⟨2038, 6, 15⟩ _ rfl (by decide)

/-- Anwendung des Satzes `zehnjahresschranke` auf den Fall oben. -/
example : endeUnter { kenntnis := ⟨2031, 3, 1⟩, entstehung := ⟨2022, 3, 1⟩ } .art5 (argKalender .offen) false false ≤
    Regel.art5.verschiebe (argKalender .offen) false (tagNr 2032 3 1) :=
  (zehnjahresschranke _ _ _ _ _ rfl rfl rfl).2

/-- Anwendung des Satzes `aufforderung_verlaengert` auf die Aufforderung vom 5. Dezember 2026. -/
example : endeUnter beispielVerjaehrung .art5 (argKalender .offen) false false ≤
    endeUnter { beispielVerjaehrung with aufforderung := some ⟨2026, 12, 5⟩ } .art5 (argKalender .offen) false false :=
  aufforderung_verlaengert beispielVerjaehrung _ _ _ _ _

/-- Kenntnis am 10. Jänner 2026, Rechtskraft am 1. Februar 2028, Aufforderung am 31. Jänner 2029: nach den drei Jahren,
    aber vor Ablauf des Jahres nach Rechtskraft. -/
def beispielAufforderungImMindestjahr : Verjaehrung :=
  { kenntnis := ⟨2026, 1, 10⟩, entstehung := ⟨2026, 1, 10⟩, rechtskraft := some ⟨2028, 2, 1⟩, aufforderung := some ⟨2029, 1, 31⟩ }

/-- **Offene Lesart (Aufforderung im Jahr nach Rechtskraft):** Bis 1. Februar 2029 ist die Klage jedenfalls rechtzeitig, nach
    dem 2. Mai 2029 jedenfalls verjährt, dazwischen `offen`. -/
theorem beispiel_mindestjahr_offen :
    beispielVerjaehrt beispielAufforderungImMindestjahr (tagNr 2029 2 1) = .nein ∧
    beispielVerjaehrt beispielAufforderungImMindestjahr (tagNr 2029 2 2) = .offen ∧
    beispielVerjaehrt beispielAufforderungImMindestjahr (tagNr 2029 5 2) = .offen ∧
    beispielVerjaehrt beispielAufforderungImMindestjahr (tagNr 2029 5 3) = .ja := by
  decide +kernel

/-- **Offene Lesart (Aufforderung vor der Kenntnis):** Aufforderung am 1. Jänner 2026, Kenntnis am 10. Jänner 2026: Ob nur die
    81 Tage nach der Kenntnis oder alle 90 Tage zählen, ist offen. Für die erste Zählung spricht, dass nach OGH 1 Ob 107/15i und
    1 Ob 87/23k eine Fortlaufhemmung »Beginn oder Weiterlauf der Frist« hindert und danach die ganze Frist oder der Rest ablaufen
    muss; keine der beiden Entscheidungen betraf eine Aufforderung vor Fristbeginn. -/
theorem beispiel_vor_kenntnis_offen :
    let v : Verjaehrung := { kenntnis := ⟨2026, 1, 10⟩, entstehung := ⟨2026, 1, 10⟩, aufforderung := some ⟨2026, 1, 1⟩ }
    beispielVerjaehrt v (tagNr 2029 4 3) = .nein ∧ beispielVerjaehrt v (tagNr 2029 4 4) = .offen ∧
    beispielVerjaehrt v (tagNr 2029 4 10) = .offen ∧ beispielVerjaehrt v (tagNr 2029 4 11) = .ja := by
  decide +kernel

/-- Befund (§ 6 Abs 1 Satz 3, OGH 1 Ob 8/02m): Eine Aufforderung nach dem Ende der Frist hemmt nichts: Kenntnis am 1. Jänner
    2021, Ende am 2. Jänner 2024 (der 1. ist ein Feiertag); eine Aufforderung am 1. Februar 2024 verlängert die Frist nicht,
    die Aufforderung am letzten Tag schon. -/
theorem aufforderung_nach_ablauf_hemmt_nicht :
    let v : Verjaehrung := { kenntnis := ⟨2021, 1, 1⟩, entstehung := ⟨2021, 1, 1⟩ }
    beispielVerjaehrt { v with aufforderung := some ⟨2024, 2, 1⟩ } (tagNr 2024 3 15) = .ja ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2024, 1, 2⟩ } (tagNr 2024 3 15) = .nein := by
  decide +kernel

/-- **Grenze (OGH 1 Ob 53/07m):** Kenntnis am 1. März 2023, Rechtskraft am 2. November 2025, Aufforderung am 4. Juni 2026:
    Die drei Monate liegen ganz im Jahr nach Rechtskraft, es bleibt beim 2. November 2026. -/
theorem beispiel_aufforderung_bedeutungslos :
    let v : Verjaehrung := { kenntnis := ⟨2023, 3, 1⟩, entstehung := ⟨2023, 3, 1⟩, rechtskraft := some ⟨2025, 11, 2⟩,
                             aufforderung := some ⟨2026, 6, 4⟩ }
    beispielVerjaehrt v (tagNr 2026 11 2) = .nein ∧ beispielVerjaehrt v (tagNr 2026 11 3) = .ja := by
  decide +kernel

/-- Anwendung des Satzes `aufforderung_im_mindestjahr_bedeutungslos` auf denselben Fall. -/
example :
    let v : Verjaehrung := { kenntnis := ⟨2023, 3, 1⟩, entstehung := ⟨2023, 3, 1⟩, rechtskraft := some ⟨2025, 11, 2⟩ }
    endeUnter { v with aufforderung := some ⟨2026, 6, 4⟩ } .art5 (argKalender .offen) false true =
      endeUnter { v with aufforderung := none } .art5 (argKalender .offen) false true :=
  aufforderung_im_mindestjahr_bedeutungslos _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- **Lesart (strafbare Handlung, Satz 2):** Mit `zehnJahre` laufen die drei Jahre nie früher ab. Die Gegenlesart, nach der sie
    auch dann früher ablaufen (der allgemein gefasste RS0130160), ergibt für dieselben Daten schon nach drei Jahren verjährt. -/
theorem beispiel_straftat_lesart :
    beispielVerjaehrt { beispielVerjaehrung with zehnJahre := true } (tagNr 2029 10 10) = .nein ∧
    beispielVerjaehrt beispielVerjaehrung (tagNr 2029 10 10) = .ja := by
  decide +kernel

/-- **Lesart (Ende der drei Monate):** Für die Aufforderung vom 6. Dezember 2026 enden die drei Monate am Samstag, dem
    6. März 2027. Das Modell rechnet 90 Tage Hemmung; wer auch dieses Ende rückt (auf Montag, den 8. März), käme auf 92. -/
theorem beispiel_ende_drei_monate_lesart :
    hemmungTage ⟨2026, 12, 6⟩ none = 90 ∧
    Regel.zivilrecht.verschiebe (argKalender .offen) false (aufforderungsfristEnde ⟨2026, 12, 6⟩) = tagNr 2027 3 8 := by
  decide +kernel

/-- § 6 Abs 2: Anerkenntnis am 15. Jänner 2027: Die Klage am 15. Juli 2027 ist rechtzeitig, am 16. Juli 2027 verjährt. -/
theorem rueckersatz_beispiele :
    rueckersatzVerjaehrt ⟨2027, 1, 15⟩ .art5 (argKalender .offen) (tagNr 2027 7 15) = .nein ∧
    rueckersatzVerjaehrt ⟨2027, 1, 15⟩ .art5 (argKalender .offen) (tagNr 2027 7 16) = .ja := by
  decide +kernel

/-! ## Beispiele (alle Ausgänge, Nicht-Leerheit) -/

/-- Grundfall: Vollziehung, rechtswidrig, leicht fahrlässig, 10 000 Euro, Rechtsmittel ergriffen. -/
def grundfall : Sachverhalt :=
  { vollziehung := true, rechtswidrig := true, verschulden := .leicht, schadenCent := 1000000,
    abwendbarCent := 0, rechtsmittelErgriffen := true }

/-- Alle Ausgänge von `pruefe` (einschließlich `rettungspflichtOffen` bei offenen Wertungen). Der
    Schaden war durch das Rechtsmittel abwendbar und wurde nicht abgewendet: bei entschiedenen
    Wertungen (`offenbarAussichtslos := .nein`, `sorglos := .ja`) kein Anspruch, bei offenen Wertungen
    `rettungspflichtOffen`. -/
theorem pruefe_beispiele :
    pruefe grundfall = .haftet 1000000 ∧
    pruefe { grundfall with vollziehung := false } = .keineVollziehung ∧
    pruefe { grundfall with ausHoechstgerichtlichemErkenntnis := true } = .hoechstgerichtlichesErkenntnis ∧
    pruefe { grundfall with rechtswidrig := false } = .nichtRechtswidrig ∧
    pruefe { grundfall with verschulden := .keines } = .keinVerschulden ∧
    pruefe { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 1000000,
                            offenbarAussichtslos := .nein, sorglos := .ja }
      = .rettungspflichtVerletzt ∧
    pruefe { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 1000000 }
      = .rettungspflichtOffen ∧
    pruefe { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 1000000,
                            offenbarAussichtslos := .ja } = .haftet 1000000 ∧
    pruefe { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 1000000,
                            sorglos := .nein } = .haftet 1000000 ∧
    pruefe { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 0 }
      = .haftet 1000000 := by
  decide

/-- Nicht-Leerheit von `pruefe_bestimmt_bleibt`, `vermeidbar_bestimmt_bleibt`,
    `rettungspflichtBefreit_bestimmt_bleibt` und `rettungspflicht_offen_nie_haftet_oder_verletzt`. -/
example :
    let s : Sachverhalt := { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 1000000,
                                            offenbarAussichtslos := .ja }
    let s' : Sachverhalt := { s with sorglos := .ja }
    pruefe s' = pruefe s ∧ vermeidbar s' = vermeidbar s ∧
    rettungspflichtBefreit s' = rettungspflichtBefreit s :=
  ⟨pruefe_bestimmt_bleibt
     ⟨rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl⟩ (by decide),
   vermeidbar_bestimmt_bleibt
     ⟨rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl⟩ (by decide),
   rettungspflichtBefreit_bestimmt_bleibt
     ⟨rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl⟩ (by decide)⟩

example :
    let s : Sachverhalt := { grundfall with rechtsmittelErgriffen := false, abwendbarCent := 1000000 }
    (∀ x, pruefe s ≠ .haftet x) ∧ pruefe s ≠ .rettungspflichtVerletzt :=
  rettungspflicht_offen_nie_haftet_oder_verletzt _ (by decide) (by decide)

/-- Regress, Mäßigung, Kollegialorgan, Beklagte, Gerichtsstand, Haftende (beide Werte jeder Bool-Funktion). -/
theorem organ_beispiele :
    regress .keines = false ∧ regress .leicht = false ∧ regress .grob = true ∧ regress .vorsatz = true ∧
    maessigungMoeglich .grob = true ∧ maessigungMoeglich .vorsatz = false ∧
    stimmfuehrerHaftet true false false = true ∧
    stimmfuehrerHaftet true true false = false ∧
    stimmfuehrerHaftet true true true = true ∧
    klagbar .rechtstraeger = true ∧ klagbar .organ = false ∧
    zustaendig ⟨7, true⟩ 7 = true ∧ zustaendig ⟨7, true⟩ 8 = false ∧ zustaendig ⟨7, false⟩ 7 = false ∧
    haftende 1 1 = [1] ∧ haftende 1 2 = [1, 2] := by
  decide

/-- Beispiele zu § 8 Abs 2 (beide Werte): Ohne Aufforderung und mit Anerkenntnis gibt es
    Kostenersatz, mit ordentlicher Aufforderung und Klage nach der Frist nicht. -/
theorem kostenersatz_beispiele :
    kostenersatzNachParagraf45 false false false true = true ∧
    kostenersatzNachParagraf45 true true false true = true ∧
    kostenersatzNachParagraf45 true false true true = true ∧
    kostenersatzNachParagraf45 true false false true = false := by
  decide

end AustrianLawLean.AHG.Haftung
