import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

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
  vor.« Das Modell rechnet deshalb das Ende als Maximum der beiden Fristen (ohne Hemmung).
* **OGH RS0111778** (§ 6 Abs 1, § 8): »Die Aufforderung des Rechtsträgers zur Ersatzleistung gemäß
  § 8 AHG löst die in § 6 Abs 1 AHG normierte Fortlaufhemmung aus.« (Anmerkung: Nach dem
  Gesetzeswortlaut richtet der Geschädigte die Aufforderung an den Rechtsträger.)
* **OGH 1 Ob 8/02m vom 13. 12. 2002** (§ 6 Abs 1 Satz 3, Entscheidungstext,
  `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20021213_OGH0002_0010OB00008_02M0000_000`): »Die beiden Aufforderungsschreiben vom 11. 8. 1999 und 30. 11. 1999 sind daher bereits nach der am
  20. 1. 1997 abgelaufenen Verjährungsfrist datiert, sodass die im § 6 Abs 1 letzter Satz AHG normierte
  Hemmung der Verjährung nicht mehr eintreten konnte.« Das entscheidet den Fall der Aufforderung nach
  Ablauf der Dreijahresfrist (Annahme 5, `mitHemmung`, `aufforderung_nach_ablauf_hemmt_nicht`).
  Offen bleibt der Grenztag: dass die Aufforderung am letzten Tag der Frist noch hemmt, folgt aus der
  Entscheidung nur im Umkehrschluss (Annahme des Modells).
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

**Verjährung (§ 6):** Entscheidungen zu § 6 Abs 1, Entscheidungstexte gelesen (Abruf 23. Dezember 2026):
* **OGH RS0050336** (`ECLI:AT:OGH0002:1988:RS0050336`): »Die Ablaufhemmung gemäß Satz 1 gilt auch für die zehnjährige Verjährungsfrist.« Das Mindestjahr nach Rechtskraft steht deshalb
  auch neben den zehn Jahren (`mindestEnde`).
* **OGH RS0130160** (`ECLI:AT:OGH0002:2015:RS0130160`): »Erlangt der Geschädigte vor Ablauf der objektiven zehnjährigen Verjährungsfrist Kenntnis vom Schaden, hat er seinen Anspruch bei
  sonstiger Verjährung dennoch innerhalb dieser Frist geltend zu machen, sofern die dreijährige (subjektive) Frist nicht noch früher abläuft und die Verjährung herbeiführt.«
  Ohne strafbare Handlung ist das Ende deshalb das frühere der beiden (`grundEnde`).
* **OGH RS0050392** (`ECLI:AT:OGH0002:1976:RS0050392`): »Die zehnjährige Verjährungsfrist (ab Entstehung des Schadens = Verbrechensbegehung) tritt auch dann ein, wenn dem Geschädigten der
  Schade oder die Person des Beschädigers nicht bekannt geworden sein sollte (hier: §§ 119, 174 ZollG).«
* **OGH 1 Ob 373/98d vom 23. 3. 1999** (§ 6 Abs 1, Entscheidungstext,
  `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_19990323_OGH0002_0010OB00373_98D0000_000`): »Deshalb ist das Aufforderungsschreiben vom 4. Juni 1996, dessen Zugang in den Zeitraum einer noch mehr als drei Monate
  wirksamen Ablaufhemmung fiel, für die Klärung der Verjährungsfrage bedeutungslos.« Das entscheidet den Fall, dass die Aufforderung mehr als drei Monate vor dem Ende des Mindestjahrs zugeht: Das Jahr wird nicht verlängert.
* **OGH 1 Ob 55/04a vom 17. 5. 2004** (`ECLI:AT:OGH0002:2004:0010OB00055.04A.0517.000`, § 6 Abs 1, § 8): Reichte die Hemmung über das Jahr nach Rechtskraft hinaus, legte der OGH die Verlängerung zugrunde, weil die
  beklagte Partei diese Ansicht »nicht in Zweifel zieht«. Entschieden hat er die Frage nicht; eine Entscheidung dazu wurde nicht gefunden (23. Dezember 2026: die Rechtssätze zu `AHG §6`; Volltextsuchen ‚Ablaufhemmung
  UND Aufforderungsverfahren‘, ‚Jahresfrist UND Aufforderungsschreiben UND gehemmt‘, ‚Fortlaufhemmung UND Jahresfrist UND Amtshaftung‘). Das Ende ist dort offen.
* **OGH RS0122387** (`ECLI:AT:OGH0002:2007:RS0122387`): »Überschneiden sich verschiedene Hemmungsvorschriften so, dass eine Frist zur Gänze in der Zeit der anderen
  liegt, ist davon auszugehen, dass die kürzere Ablaufhemmung in der längeren aufgeht.« 1 Ob 53/07m vom 26. 6. 2007 (zur Ablaufhemmung des § 1494 ABGB) wendet das an und führt 1 Ob 373/98d nur an.
* **OGH 1 Ob 87/23k** (13. Juli 2023): »Eine Fortlaufhemmung hindert Beginn oder Weiterlauf der Frist.« Tage der Hemmung, die vor dem Beginn einer Frist liegen, verlängern sie nicht.
  Dort lief die Frist ab dem 24. 7. 2017, die Aufforderung ging am 17. 7. 2020 zu, die Ablehnung wurde am 17. 10. 2020 zugestellt, und ab da waren »noch 48 Tage« offen. Darin stecken die 40 Tage des COVID-19-Gesetzes (unten) und
  der Zugangstag; das Modell lässt den Zugangstag offen (`verjaehrung_covid_1ob87_23k`).
* **OGH 1 Ob 41/99g vom 27. 4. 1999** (`ECLI:AT:OGH0002:1999:0010OB00041.99G.0427.000`, Grenztag): In einer Hilfsbegründung (die Ansprüche seien »auch dann nicht verjährt«) hemmt eine am letzten Tag der Frist zugegangene Aufforderung; wegen
  eines Samstags wäre die verlängerte Frist erst am folgenden Montag abgelaufen.
* **OGH RS0017550** (`ECLI:AT:OGH0002:1965:RS0017550`, § 903 ABGB): »Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 = JBl 1959,101 = VersR 1960,115)«

**§ 2 1. COVID-19-JuBG** (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung
abzugeben ist, nicht eingerechnet.“ Das Gesetz trat mit dem 22. März 2020 in Kraft (§ 12, `NOR40221468`). Das sind höchstens 40 Tage Fortlaufhemmung (`covidTage`).
* **Ende an einem freien Tag:** Die Nachweise zu Verjährungsfristen (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, auch zum AHG) stehen im Kopf von `Grundlagen.Fristende`.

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
* **Verjährung (`rechtskraft_haelt_verjaehrung_offen`, `aufforderung_verlaengert`):** Die
  Klagefrist endet nie vor einem Jahr nach der Rechtskraft, auch nicht bei den zehn Jahren; die Aufforderung nach § 8 verkürzt sie nie und hemmt höchstens drei Monate
  (`hemmung_hoechstens_drei_monate`).
* **Zehn Jahre als Obergrenze (`verjaehrung_zehn_jahre`):** Ohne strafbare Handlung verlängert eine späte Kenntnis die zehn Jahre nach der Entstehung nicht (RS0130160); mit ihr gelten
  die zehn Jahre statt der drei.
* **Frühjahr 2020 (`verjaehrung_covid_1ob87_23k`, `verjaehrung_covid_grenzen`):** Lief die Frist zwischen 22. März und 30. April 2020, verlängert sie sich um die Tage, die sie in diesen Zeitraum fällt (höchstens 40).
* **Die Aufforderung wirkt nicht immer (`verjaehrung_mindestjahr`):** Endet die Hemmung vor dem Ende des Mindestjahrs, verschiebt sie das Ende nicht (1 Ob 373/98d).

**Annahmen:** (1) Zeitpunkte sind ganze Tage (`Grundlagen/Datum.lean`); eine Jahresfrist endet rechnerisch am gleich benannten Tag (§ 902 Abs 2 ABGB, 29. Februar zum 28.). Fällt das Ende der
Klagefrist oder der Rückersatzfrist auf einen freien Tag, endet sie am nächsten Werktag: Verjährungsfristen sind Fristen für eine Handlung (Klage), für die Art 5 EuFrÜb und in ausdehnender
Anwendung § 903 Satz 3 ABGB gelten (OGH 1 Ob 55/13i; zum Samstag 1 Ob 41/99g; zu § 903 auch RS0017550). Die Regel ist ein Parameter (`Regel.zivilrecht`), der Karfreitag eine offene Wertung des `Fristkalender`. Verschoben wird
nach dem Einrechnen der Hemmung. (2) Die Fortlaufhemmung verlängert jede laufende Frist um die Tage, in denen sie läuft (`mitHemmung`); Tage, die sowohl in die Hemmung nach § 8 als auch in die nach dem COVID-19-Gesetz
fallen, zählen einmal. Ob der Tag des Zugangs der Aufforderung zur Hemmung zählt, ist offen (1 Ob 87/23k zählt ihn, 1 Ob 41/99g hypothetisch nicht); zwischen beiden Enden ist das Ergebnis `offen`. Ebenso ist offen, ob
die drei Monate des § 8 bei einem freien Tag am nächsten Werktag enden. (3) Das COVID-19-Gesetz wird auf die Klagefrist und die Rückersatzfrist angewendet; ob es auch das Jahr nach Rechtskraft verlängert, ist offen.
(4) „Vor Ablauf der Frist von drei Monaten“ (§ 8 Abs 2) heißt im Modell: höchstens am letzten Tag der rechnerischen Frist; bis zum nächsten Werktag ist offen (`klageVorFristablauf`). (5) Ob die Aufgabe hoheitlich ist, ob das Verhalten
rechtswidrig und schuldhaft ist (Vertretbarkeit der Rechtsansicht) und welcher Teil des Schadens vermeidbar gewesen wäre, sind Eingaben; ob das Rechtsmittel offenbar aussichtslos und das
Unterlassen sorglos war (RS0052920, RS0027565), sind Wertungsfelder (`Wertung`, Voreinstellung `offen`). (6) Die Hemmung wirkt nur, wenn die Aufforderung spätestens am (verschobenen) letzten
Tag der Frist zugeht (1 Ob 8/02m; der Grenztag nach der Hilfsbegründung von 1 Ob 41/99g). (7) Ob eine Antwort die Hemmung nur dann beendet, wenn sie den Anspruch eindeutig anerkennt oder ablehnt, ist zum StEG
entschieden (RS0126070); für das AHG ist es eine offene Wertung (`Antwort.eindeutig`). (8) Ob der Schaden aus einer gerichtlich strafbaren Handlung nach Satz 2 stammt, ist eine Wertung
(`Verjaehrung.strafbar`). Ist er nicht bekanntgeworden, ist `kenntnis` `none`. (9) Gerechnet wird mit der seit 1. März 2013 geltenden Fassung des § 6 (`NOR40153328`; § 15 Abs 2 AHG). Für früher entstandene Schäden
ist das Ergebnis bei strafbarer Handlung offen, weil die frühere Fassung „aus einem Verbrechen“ verlangte. (10) Das Modell rechnet erst ab dem 1. Jänner 2000 (die Regeln zum freien Tag sind davor nicht belegt): Liegt ein Datum davor, gibt das Modell `none`
(auch bei den zehn Jahren). Unmögliche Eingaben (Kenntnis vor der Entstehung, Aufforderung ohne oder vor Kenntnis, Antwort ohne oder vor der Aufforderung) geben ebenfalls `none`.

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
* `Verjaehrung.strafbar` und `Antwort.eindeutig` sind Wertungsfelder (Voreinstellung `offen`).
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
* Zu § 6 und § 8: Hemmung durch Feststellungsklage und die allgemeinen Gründe der §§ 1494 ff ABGB
  (RS0109755), Vergleichsverhandlungen, der Beginn der Frist bei Teil- und Folgeschäden und wann über eine bekämpfte Entscheidung endgültig abgesprochen ist (RS0050345), Fälligkeit und Zinsen (RS0134228), Verfahrenshilfe (§ 8 Abs 1 Satz 2), Kostenersatz
  der Höhe nach (§ 45 ZPO).
* Zu § 9: Rückersatzklage nach dem ASGG (§ 9 Abs 3), Delegierung nach Abs 4, Fassungen anderer
  Paragraphen (§§ 4, 5, 7, 10 bis 17 AHG, Opferrechte, Verfahrensrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 6, 8, 9 AHG, OGH RS0108081, RS0026901, RS0043435, RS0027565, RS0052920, RS0114221, RS0050336, RS0130160, RS0050392, RS0017550, RS0122387, RS0111778, RS0134228, RS0022989, RS0124590, RS0049948 | `rettungspflicht_verletzt`, `ergreifen_nie_schlechter`, `organ_nie_klagbar`, `regress_nur_ab_grob`, `rechtskraft_haelt_verjaehrung_offen`, `rettungspflichtBefreit_bestimmt_bleibt`, `vermeidbar_bestimmt_bleibt`, `AHG.Haftung.pruefe_bestimmt_bleibt`, `rettungspflicht_offen_nie_haftet_oder_verletzt` (verbleibende `Bool`-Voreinstellungen: `AHG.Haftung.Sachverhalt.ausHoechstgerichtlichemErkenntnis` `false` = permissiv für den Geschädigten; `AHG.Haftung.Verjaehrung.strafbar` und `AHG.Haftung.Antwort.eindeutig` sind `Wertung` mit Voreinstellung `offen`)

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

/-- Die Antwort des Rechtsträgers auf die Aufforderung (§ 6 Abs 1 Satz 3). -/
structure Antwort where
  /-- Tag der Zustellung an den Geschädigten. -/
  zugestellt : Tag
  /-- Erkennt die Antwort den Anspruch eindeutig an oder lehnt sie ihn eindeutig ab? (RS0126070, zum StEG ergangen: „ebenso wie § 6 Abs 1 AHG“; für das AHG offen.) -/
  eindeutig : Wertung := .offen

/-- Eingaben zur Verjährung eines Ersatzanspruchs nach § 6 Abs 1 AHG. -/
structure Verjaehrung where
  /-- Tag, an dem der Schaden dem Geschädigten bekanntgeworden ist; `none`: nicht bekanntgeworden (Satz 2). -/
  kenntnis : Option Datum
  /-- Tag der Entstehung des Schadens (Beginn der zehn Jahre). -/
  entstehung : Datum
  /-- Ist der Schaden aus einer gerichtlich strafbaren Handlung entstanden, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist (Satz 2)? -/
  strafbar : Wertung := .offen
  /-- Tag der Rechtskraft einer rechtsverletzenden Entscheidung oder Verfügung, falls es eine gibt. -/
  rechtskraft : Option Datum := none
  /-- Tag, an dem die Aufforderung nach § 8 dem Rechtsträger zugegangen ist, falls sie erging. -/
  aufforderung : Option Datum := none
  /-- Die Antwort des Rechtsträgers, falls er antwortete. -/
  antwort : Option Antwort := none

/-- Ein Datum, mit dem gerechnet werden kann: ein gültiger Kalendertag ab dem 1. Jänner 2000 (`Grundlagen.Datum.toTag` zählt erst ab dort). -/
def ab2000 (d : Datum) : Bool := d.gueltig && decide (2000 ≤ d.jahr)

/-- Kann es die Eingabe geben? Der Schaden wird nicht vor seiner Entstehung bekannt; die Aufforderung setzt die Kenntnis voraus und geht nicht vor ihr zu; eine Antwort setzt eine
    Aufforderung voraus und wird nicht vor ihr zugestellt. -/
def moeglich (v : Verjaehrung) : Bool :=
  v.kenntnis.all (fun d => Grundlagen.Datum.le v.entstehung d) &&
  v.aufforderung.all (fun a => v.kenntnis.any (fun d => Grundlagen.Datum.le d a)) &&
  v.antwort.all (fun w => v.aufforderung.any (fun a => decide (a.toTag ≤ w.zugestellt)))

/-- Alle Daten der Eingabe sind zählbar (`ab2000`) und widersprechen einander nicht (`moeglich`). -/
def zaehlbar (v : Verjaehrung) : Bool :=
  ab2000 v.entstehung && v.kenntnis.all ab2000 && v.rechtskraft.all ab2000 && v.aufforderung.all ab2000 && moeglich v

/-- § 8 Abs 1: Ende der Frist von drei Monaten ab der Aufforderung; `none` vor dem Jahr 2000. -/
def aufforderungsfristEnde (aufforderung : Datum) : Option Tag :=
  if ab2000 aufforderung then some (plusMonate aufforderung 3).toTag else none

/-- § 8 Abs 2: Die Klage wurde vor Ablauf der Frist erhoben (höchstens am letzten Tag der Frist). `none` vor dem Jahr 2000 und zwischen dem rechnerischen Ende und dem nächsten Werktag, wenn
    die drei Monate an einem freien Tag enden (ob das Ende dann rückt, ist nicht entschieden; `Regel.zivilrecht` mit dem Karfreitag als freiem Tag). -/
def klageVorFristablauf (aufforderung : Datum) (klage : Tag) : Option Bool :=
  (aufforderungsfristEnde aufforderung).bind fun e =>
    if klage ≤ e then some true
    else if Regel.zivilrecht.verschiebe (argKalender .offen) true e < klage then some false
    else none

/-- Erster Tag der Hemmung nach § 2 1. COVID-19-JuBG: der Tag seines Inkrafttretens (22. März 2020). -/
abbrev covidVon : Tag := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.von

/-- Letzter Tag der Hemmung nach § 2 1. COVID-19-JuBG: „bis zum Ablauf des 30. April 2020“. -/
abbrev covidBis : Tag := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.bis

/-- § 2 1. COVID-19-JuBG (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag
    zu erheben […] ist, nicht eingerechnet.“ Zahl der Tage, um die eine Frist mit dem Beginn `beginn` und dem rechnerischen Ende `ende` dadurch länger wird (Fortlaufhemmung, 1 Ob 87/23k):
    die Tage des Zeitraums nach `beginn`, wenn die Frist in ihn reicht. `guenstig` lässt dafür auch ein auf den nächsten Werktag verschobenes Ende genügen (Ende am 21. März 2020). -/
def covidTage (r : Regel) (k : Fristkalender) (kf guenstig : Bool) (beginn ende : Nat) : Nat :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit r k kf guenstig beginn ende

/-- § 6 Abs 1 Satz 3: Tag, bis zu dem die Aufforderung vom Tag `a` hemmt: Ende der drei Monate, bei einer die Hemmung beendenden Antwort (`beendet`) ihre Zustellung, falls sie früher liegt.
    `guenstig` rückt das Ende der drei Monate auf den nächsten Werktag (ob es rückt, ist nicht entschieden). -/
def hemmungEnde (r : Regel) (k : Fristkalender) (kf beendet guenstig : Bool) (a : Datum) (antwort : Option Antwort) : Nat :=
  let drei := (plusMonate a 3).toTag
  let ende := if guenstig then r.verschiebe k kf drei else drei
  match antwort with
  | some w => if beendet then min w.zugestellt ende else ende
  | none => ende

/-- § 6 Abs 1 Satz 3 (Fortlaufhemmung) und § 2 1. COVID-19-JuBG: Eine Frist, die am Tag `beginn` anläuft und rechnerisch am Tag `ende` endet, verlängert um die Tage der Hemmung, in denen sie
    läuft. Ein Tag, den beide Hemmungen erfassen, zählt einmal. Gezählt wird ohne den Tag des Zugangs der Aufforderung, mit `guenstig` mit ihm (1 Ob 87/23k und 1 Ob 107/15i rechnen ihn mit,
    1 Ob 41/99g hypothetisch nicht). Die Aufforderung wirkt nur, wenn sie spätestens am (verschobenen) letzten Tag ergeht: Eine abgelaufene Frist wird nicht gehemmt (OGH 1 Ob 8/02m). -/
def mitHemmung (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf beendet guenstig : Bool) (beginn ende : Nat) : Nat :=
  let corona := covidTage r k kf guenstig beginn ende
  match v.aufforderung with
  | some a =>
    if a.toTag ≤ r.verschiebe k kf (ende + corona) then
      let von := max (if guenstig then a.toTag - 1 else a.toTag) beginn
      let bis := hemmungEnde r k kf beendet guenstig a v.antwort
      let gehemmt := ende + (bis - von)
      gehemmt + (covidTage r k kf guenstig beginn gehemmt - (min bis covidBis - max von (covidVon - 1)))
    else ende + corona
  | none => ende + corona

/-- § 6 Abs 1 Sätze 1 und 2: Ende der Frist ohne das Mindestjahr. Zehn Jahre nach der Entstehung, wenn der Schaden nicht bekanntgeworden ist oder aus einer strafbaren Handlung stammt
    (`strafbar`); sonst drei Jahre ab Kenntnis, nicht nach den zehn Jahren (RS0130160). `zusatz` sind weitere Hemmungstage (nur für den Vergleich mit § 8 StEG), `spaetere` wählt die
    Lesart, in der die Zehnjahresfrist nur verlängert (`StEG.Verfahren`); für das AHG ist sie `false`. -/
def grundEnde (v : Verjaehrung) (zusatz : Nat) (r : Regel) (k : Fristkalender) (kf strafbar beendet spaetere guenstig : Bool) : Nat :=
  let zehn := mitHemmung v r k kf beendet guenstig v.entstehung.toTag ((plusJahre v.entstehung 10).toTag + zusatz)
  match v.kenntnis with
  | none => zehn
  | some d =>
    let drei := mitHemmung v r k kf beendet guenstig d.toTag ((plusJahre d 3).toTag + zusatz)
    if strafbar then (if spaetere then max drei zehn else zehn) else (if spaetere then drei else min drei zehn)

/-- Rechnerisches Ende des Mindestjahrs nach Rechtskraft (Satz 1, „keinesfalls aber vor“; auch für die zehn Jahre, RS0050336); ohne Rechtskraft 0. -/
def mindestEnde (v : Verjaehrung) : Nat :=
  match v.rechtskraft with
  | some rk => (plusJahre rk 1).toTag
  | none => 0

/-- Beginn des Mindestjahrs (Tag der Rechtskraft); ohne Rechtskraft 0. -/
def mindestBeginn (v : Verjaehrung) : Nat :=
  match v.rechtskraft with
  | some rk => rk.toTag
  | none => 0

/-- Letzter Tag der Klage unter festen Annahmen: `kf` (der Karfreitag zählt als freier Tag), `strafbar`, `beendet` (die Antwort beendet die Hemmung), `spaetere` (siehe `grundEnde`) und
    `guenstig` (die dem Geschädigten günstigere Zählung: Zugangstag, freies Ende der drei Monate, die Hemmungen schieben auch das Mindestjahr hinaus, wenn die Aufforderung darüber
    hinausreicht). Eine Hemmung durch die Aufforderung, die vor dem Ende des Mindestjahrs endet, verlängert es nie (OGH 1 Ob 373/98d). Zuerst werden die Hemmungen gerechnet, dann wird das
    Ende verschoben. -/
def endeUnter (v : Verjaehrung) (zusatz : Nat) (r : Regel) (k : Fristkalender) (kf strafbar beendet spaetere guenstig : Bool) : Nat :=
  let mindest := mindestEnde v + (if guenstig then covidTage r k kf guenstig (mindestBeginn v) (mindestEnde v) else 0)
  let basis := max (grundEnde v zusatz r k kf strafbar beendet spaetere guenstig) mindest
  r.verschiebe k kf
    (match v.aufforderung with
     | some a =>
       if guenstig && decide (mindest < hemmungEnde r k kf beendet guenstig a v.antwort)
       then max basis (mitHemmung v r k kf beendet guenstig (mindestBeginn v) (mindestEnde v)) else basis
     | none => basis)

/-- Die Wertung, ob die Antwort die Hemmung beendet; ohne Antwort `nein`. -/
def eindeutigkeit (v : Verjaehrung) : Wertung :=
  match v.antwort with
  | some w => w.eindeutig
  | none => .nein

/-- Die Klagefrist als Tag oder als zwei mögliche Tage: Der frühere rechnet mit den für den Geschädigten ungünstigeren, der spätere mit den günstigeren Antworten auf die offenen Fragen
    (strafbare Handlung, Eindeutigkeit der Antwort, Zugangstag, Ende der drei Monate, Mindestjahr, Karfreitag). `zusatz` und `spaetere` wie in `grundEnde`. -/
def rechnung (v : Verjaehrung) (zusatz : Nat) (spaetere : Bool) (r : Regel) (k : Fristkalender) : Ende :=
  Ende.aus
    (k.auswerten (fun kf => endeUnter v zusatz r k kf (decide (v.strafbar = .ja)) (decide (eindeutigkeit v ≠ .nein)) false false)).frueh
    (k.auswerten (fun kf => endeUnter v zusatz r k kf (decide (v.strafbar ≠ .nein)) (decide (eindeutigkeit v = .ja)) spaetere true)).spaet

/-- Tag, mit dem die geltende Fassung des § 6 Abs 1 in Kraft trat (§ 15 Abs 2 AHG: „mit Ablauf des 28. Februar 2013“). -/
def fassungSeit : Datum := ⟨2013, 3, 1⟩

/-- Für einen Schaden, der vor dem 1. März 2013 entstanden ist: Die frühere Fassung (`NOR12012971`) verlängerte auf zehn Jahre nur bei einem „Verbrechen“, einem engeren Kreis als heute; eine
    Übergangsregel wurde nicht gefunden. Ein `ja` zur strafbaren Handlung wird deshalb `offen`. -/
def fassungsbereinigt (v : Verjaehrung) : Verjaehrung :=
  if Grundlagen.Datum.lt v.entstehung fassungSeit && decide (v.strafbar = .ja) then { v with strafbar := .offen } else v

/-- § 6 Abs 1: Die Klagefrist nach der Regel `r` im Kalender `k`; `none`, wenn ein Datum vor dem Jahr 2000 liegt oder die Eingaben einander widersprechen (`zaehlbar`). -/
def klagefrist (v : Verjaehrung) (r : Regel) (k : Fristkalender) : Option Ende :=
  if zaehlbar v then some (rechnung (fassungsbereinigt v) 0 false r k) else none

/-- § 6 Abs 1: Ist der Ersatzanspruch am Tag `klage` verjährt? `offen` zwischen den möglichen Fristenden; `none` wie `klagefrist`. -/
def verjaehrt (v : Verjaehrung) (r : Regel) (k : Fristkalender) (klage : Tag) : Option Wertung :=
  (klagefrist v r k).map fun e => (e.rechtzeitig klage).nicht

/-- § 6 Abs 2: Ende der sechs Monate für Rückersatzansprüche, mit § 2 1. COVID-19-JuBG und verschoben wie die Klagefrist. -/
def rueckersatzEnde (anerkannt : Datum) (r : Regel) (k : Fristkalender) : Ende :=
  let t := (plusMonate anerkannt 6).toTag
  let ende := fun guenstig kf => r.verschiebe k kf (t + covidTage r k kf guenstig anerkannt.toTag t)
  Ende.aus (k.auswerten (ende false)).frueh (k.auswerten (ende true)).spaet

/-- § 6 Abs 2: Rückersatzansprüche verjähren sechs Monate nach Ablauf des Tages, an dem der Rechtsträger den Ersatzanspruch anerkannt hat oder rechtskräftig verurteilt wurde;
    `none` vor dem Jahr 2000. -/
def rueckersatzVerjaehrt (anerkannt : Datum) (r : Regel) (k : Fristkalender) (klage : Tag) : Option Wertung :=
  if ab2000 anerkannt then some ((rueckersatzEnde anerkannt r k).rechtzeitig klage).nicht else none

/-- Befund: Die Hemmung durch die Aufforderung dauert höchstens bis zum (in der günstigen Lesart verschobenen) Ende der drei Monate. -/
theorem hemmung_hoechstens_drei_monate (r : Regel) (k : Fristkalender) (kf b g : Bool) (a : Datum) (w : Option Antwort) :
    hemmungEnde r k kf b g a w ≤ if g then r.verschiebe k kf (plusMonate a 3).toTag else (plusMonate a 3).toTag := by
  unfold hemmungEnde
  dsimp only
  cases w <;> cases b <;> simp <;> omega

/-- Die Tage nach § 2 1. COVID-19-JuBG sind keine oder alle des Zeitraums nach dem Beginn. -/
theorem covidTage_oder (r : Regel) (k : Fristkalender) (kf g : Bool) (beginn ende : Nat) :
    covidTage r k kf g beginn ende = 0 ∨ covidTage r k kf g beginn ende = covidBis - max beginn (covidVon - 1) := by
  unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
  by_cases h : covidVon ≤ (if g then r.verschiebe k kf ende else ende)
  · exact Or.inr (ite_eq_left h)
  · exact Or.inl (ite_eq_right h)

/-- Ein späteres Ende und ein früherer Beginn ergeben nie weniger Tage nach § 2 1. COVID-19-JuBG. -/
theorem covidTage_mono (r : Regel) (k : Fristkalender) (kf g : Bool) {beginn beginn' ende ende' : Nat}
    (hb : beginn' ≤ beginn) (he : ende ≤ ende') : covidTage r k kf g beginn ende ≤ covidTage r k kf g beginn' ende' := by
  have hx : (if g then r.verschiebe k kf ende else ende) ≤ (if g then r.verschiebe k kf ende' else ende') := by
    cases g
    · exact he
    · exact verschiebeP_mono _ _ _ _ he
  unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
  by_cases h : covidVon ≤ (if g then r.verschiebe k kf ende else ende)
  · rw [ite_eq_left h, ite_eq_left (Nat.le_trans h hx)]
    omega
  · rw [ite_eq_right h]
    exact Nat.zero_le _

/-- Die günstigere Zählung ergibt nie weniger Tage nach § 2 1. COVID-19-JuBG. -/
theorem covidTage_guenstig (r : Regel) (k : Fristkalender) (kf : Bool) (beginn ende : Nat) :
    covidTage r k kf false beginn ende ≤ covidTage r k kf true beginn ende := by
  unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
  by_cases h : covidVon ≤ ende
  · have h' : covidVon ≤ r.verschiebe k kf ende := Nat.le_trans h (verschiebe_nie_frueher r k kf ende)
    simp [h, h']
  · simp [h]

/-- Die Hemmung verkürzt eine Frist nie. -/
theorem mitHemmung_nie_frueher (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf b g : Bool) (beginn ende : Nat) :
    ende ≤ mitHemmung v r k kf b g beginn ende := by
  unfold mitHemmung
  cases v.aufforderung with
  | none => exact Nat.le_add_right _ _
  | some a => dsimp only; split <;> omega

/-- **Satz (Fortlaufhemmung, monoton):** Ein späteres rechnerisches Ende und ein früherer Beginn ergeben nie ein früheres Ende. -/
theorem mitHemmung_mono (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf b g : Bool) {beginn beginn' ende ende' : Nat}
    (hb : beginn' ≤ beginn) (he : ende ≤ ende') : mitHemmung v r k kf b g beginn ende ≤ mitHemmung v r k kf b g beginn' ende' := by
  have hc := covidTage_mono r k kf g hb he
  unfold mitHemmung
  cases v.aufforderung with
  | none => dsimp only; omega
  | some a =>
    dsimp only
    generalize (if g = true then a.toTag - 1 else a.toTag) = von
    generalize hemmungEnde r k kf b g a v.antwort = bis
    by_cases h : a.toTag ≤ r.verschiebe k kf (ende + covidTage r k kf g beginn ende)
    · have h' : a.toTag ≤ r.verschiebe k kf (ende' + covidTage r k kf g beginn' ende') :=
        Nat.le_trans h (verschiebeP_mono _ _ _ _ (by omega))
      rw [ite_eq_left h, ite_eq_left h']
      have hg : ende + (bis - max von beginn) ≤ ende' + (bis - max von beginn') := by omega
      have h2 := covidTage_mono r k kf g hb hg
      have o1 := covidTage_oder r k kf g beginn (ende + (bis - max von beginn))
      have o2 := covidTage_oder r k kf g beginn' (ende' + (bis - max von beginn'))
      omega
    · rw [ite_eq_right h]
      split
      · have h2 := covidTage_mono r k kf g hb (show ende ≤ ende' + (bis - max von beginn') by omega)
        have o1 := covidTage_oder r k kf g beginn ende
        have o2 := covidTage_oder r k kf g beginn' (ende' + (bis - max von beginn'))
        omega
      · omega

/-- Ohne Aufforderung endet keine Frist später als mit ihr. -/
theorem mitHemmung_aufforderung (v : Verjaehrung) (a : Datum) (r : Regel) (k : Fristkalender) (kf b g : Bool) (beginn ende : Nat) :
    mitHemmung { v with aufforderung := none } r k kf b g beginn ende ≤ mitHemmung { v with aufforderung := some a } r k kf b g beginn ende := by
  unfold mitHemmung
  dsimp only
  generalize (if g = true then a.toTag - 1 else a.toTag) = von
  generalize hemmungEnde r k kf b g a v.antwort = bis
  split
  · have h2 := covidTage_mono r k kf g (Nat.le_refl beginn) (Nat.le_add_right ende (bis - max von beginn))
    have o1 := covidTage_oder r k kf g beginn ende
    have o2 := covidTage_oder r k kf g beginn (ende + (bis - max von beginn))
    omega
  · exact Nat.le_refl _

/-- Verlängert die Hemmung jede Frist bei `w` mindestens so weit wie bei `v` und stimmen Kenntnis und Entstehung überein, endet die Frist ohne Mindestjahr bei `w` nie früher. -/
theorem grundEnde_mono {v w : Verjaehrung} {r : Regel} {k : Fristkalender} {kf b g : Bool} (hk : v.kenntnis = w.kenntnis) (he : v.entstehung = w.entstehung)
    (h : ∀ beginn ende, mitHemmung v r k kf b g beginn ende ≤ mitHemmung w r k kf b g beginn ende) (z : Nat) (s p : Bool) :
    grundEnde v z r k kf s b p g ≤ grundEnde w z r k kf s b p g := by
  unfold grundEnde
  dsimp only
  rw [← hk, ← he]
  have h2 := h v.entstehung.toTag ((plusJahre v.entstehung 10).toTag + z)
  cases v.kenntnis with
  | none => exact h2
  | some d =>
    have h1 := h d.toTag ((plusJahre d 3).toTag + z)
    cases s <;> cases p <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega

/-- Die günstigere Zählung des Zugangstags und des Endes der drei Monate verkürzt keine Frist. -/
theorem mitHemmung_guenstig (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf b : Bool) (beginn ende : Nat) :
    mitHemmung v r k kf b false beginn ende ≤ mitHemmung v r k kf b true beginn ende := by
  have hc := covidTage_guenstig r k kf beginn ende
  unfold mitHemmung
  cases v.aufforderung with
  | none => dsimp only; omega
  | some a =>
    dsimp only
    have hbis : hemmungEnde r k kf b false a v.antwort ≤ hemmungEnde r k kf b true a v.antwort := by
      unfold hemmungEnde
      have h : ((plusMonate a 3).toTag : Nat) ≤ r.verschiebe k kf (plusMonate a 3).toTag := verschiebe_nie_frueher r k kf _
      show (match v.antwort with
        | some w => if b then min w.zugestellt (plusMonate a 3).toTag else (plusMonate a 3).toTag
        | none => (plusMonate a 3).toTag) ≤
        (match v.antwort with
        | some w => if b then min w.zugestellt (r.verschiebe k kf (plusMonate a 3).toTag) else r.verschiebe k kf (plusMonate a 3).toTag
        | none => r.verschiebe k kf (plusMonate a 3).toTag)
      cases v.antwort with
      | none => exact h
      | some w =>
        cases b
        · exact h
        · exact Nat.le_min.2 ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) h⟩
    simp only [Bool.false_eq_true, ite_false, ite_true]
    generalize hemmungEnde r k kf b false a v.antwort = bis at hbis ⊢
    generalize hemmungEnde r k kf b true a v.antwort = bis' at hbis ⊢
    by_cases h : a.toTag ≤ r.verschiebe k kf (ende + covidTage r k kf false beginn ende)
    · have h' : a.toTag ≤ r.verschiebe k kf (ende + covidTage r k kf true beginn ende) :=
        Nat.le_trans h (verschiebeP_mono _ _ _ _ (by omega))
      rw [ite_eq_left h, ite_eq_left h']
      have hg : ende + (bis - max a.toTag beginn) ≤ ende + (bis' - max (a.toTag - 1) beginn) := by omega
      have h1 := covidTage_guenstig r k kf beginn (ende + (bis - max a.toTag beginn))
      have h2 := covidTage_mono r k kf true (Nat.le_refl beginn) hg
      have o1 := covidTage_oder r k kf false beginn (ende + (bis - max a.toTag beginn))
      have o2 := covidTage_oder r k kf true beginn (ende + (bis' - max (a.toTag - 1) beginn))
      omega
    · rw [ite_eq_right h]
      split
      · have h2 := covidTage_mono r k kf true (Nat.le_refl beginn) (show ende ≤ ende + (bis' - max (a.toTag - 1) beginn) by omega)
        have o1 := covidTage_oder r k kf false beginn ende
        have o2 := covidTage_oder r k kf true beginn (ende + (bis' - max (a.toTag - 1) beginn))
        omega
      · omega

/-- Die günstigere Zählung verkürzt die Frist ohne Mindestjahr nicht. -/
theorem grundEnde_guenstig (v : Verjaehrung) (z : Nat) (r : Regel) (k : Fristkalender) (kf s b p : Bool) :
    grundEnde v z r k kf s b p false ≤ grundEnde v z r k kf s b p true := by
  unfold grundEnde
  dsimp only
  have h2 := mitHemmung_guenstig v r k kf b v.entstehung.toTag ((plusJahre v.entstehung 10).toTag + z)
  cases v.kenntnis with
  | none => exact h2
  | some d =>
    have h1 := mitHemmung_guenstig v r k kf b d.toTag ((plusJahre d 3).toTag + z)
    cases s <;> cases p <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega

/-- **Satz (Mindestjahr):** Unter keiner Annahme endet die Klagefrist vor dem rechnerischen Ende des Mindestjahrs. -/
theorem mindestEnde_le_endeUnter (v : Verjaehrung) (z : Nat) (r : Regel) (k : Fristkalender) (kf s b p g : Bool) :
    mindestEnde v ≤ endeUnter v z r k kf s b p g := by
  unfold endeUnter
  refine Nat.le_trans ?_ (verschiebe_nie_frueher r k kf _)
  generalize (if g = true then covidTage r k kf g (mindestBeginn v) (mindestEnde v) else 0) = c
  cases v.aufforderung with
  | none => dsimp only; omega
  | some a => dsimp only; repeat' split
              all_goals omega

/-- **Satz (Ablaufhemmung durch Rechtskraft):** Bis ein Jahr nach der Rechtskraft der rechtsverletzenden Entscheidung ist der Anspruch nie verjährt, auch wenn die zehn Jahre
    abgelaufen sind (RS0114221, RS0050336). -/
theorem rechtskraft_haelt_verjaehrung_offen (v : Verjaehrung) (d : Datum) (klage : Tag) (r : Regel) (k : Fristkalender)
    (hz : zaehlbar v = true) (hr : v.rechtskraft = some d) (hk : klage ≤ (plusJahre d 1).toTag) :
    verjaehrt v r k klage = some .nein := by
  have hr' : (fassungsbereinigt v).rechtskraft = some d := by
    unfold fassungsbereinigt
    split <;> exact hr
  have hm : mindestEnde (fassungsbereinigt v) = (plusJahre d 1).toTag := by simp [mindestEnde, hr']
  have h : ∀ kf, klage ≤ endeUnter (fassungsbereinigt v) 0 r k kf (decide ((fassungsbereinigt v).strafbar = .ja))
      (decide (eindeutigkeit (fassungsbereinigt v) ≠ .nein)) false false := fun kf =>
    Nat.le_trans hk (hm ▸ mindestEnde_le_endeUnter (fassungsbereinigt v) 0 r k kf _ _ _ _)
  have haus : ∀ a b : Nat, klage ≤ a → klage ≤ (Ende.aus a b).frueh := fun a b ha => by rw [aus_frueh]; exact ha
  have hfr : klage ≤ (rechnung (fassungsbereinigt v) 0 false r k).frueh := by
    unfold rechnung
    apply haus
    unfold Fristkalender.auswerten
    cases k.karfreitagNotifiziert with
    | ja => exact h true
    | nein => exact h false
    | offen => exact haus _ _ (h false)
  simp only [verjaehrt, klagefrist, hz, ite_true, Option.map_some]
  rw [rechtzeitig_ja_wenn_le_frueh _ _ hfr]
  rfl

/-- **Satz (Aufforderung verkürzt nie):** Unter jeder Annahme ist die Klagefrist mit einer Aufforderung mindestens so lang wie ohne. -/
theorem aufforderung_verlaengert (v : Verjaehrung) (a : Datum) (z : Nat) (r : Regel) (k : Fristkalender) (kf s b p g : Bool) :
    endeUnter { v with aufforderung := none } z r k kf s b p g ≤ endeUnter { v with aufforderung := some a } z r k kf s b p g := by
  have hg : grundEnde { v with aufforderung := none } z r k kf s b p g ≤ grundEnde { v with aufforderung := some a } z r k kf s b p g :=
    grundEnde_mono (v := { v with aufforderung := none }) (w := { v with aufforderung := some a }) rfl rfl
      (mitHemmung_aufforderung v a r k kf b g) z s p
  unfold endeUnter
  apply verschiebeP_mono
  dsimp only
  have hm : mindestEnde { v with aufforderung := none } = mindestEnde { v with aufforderung := some a } := rfl
  have hmb : mindestBeginn { v with aufforderung := none } = mindestBeginn { v with aufforderung := some a } := rfl
  rw [hm, hmb]
  generalize (if g = true then covidTage r k kf g (mindestBeginn { v with aufforderung := some a }) (mindestEnde { v with aufforderung := some a }) else 0) = c
  repeat' split
  all_goals omega

/-- **Satz (Strafbare Handlung verkürzt nie):** Unter gleichen übrigen Annahmen endet die Frist mit der strafbaren Handlung nie früher. -/
theorem strafbar_nie_kuerzer (v : Verjaehrung) (z : Nat) (r : Regel) (k : Fristkalender) (kf b p g : Bool) :
    endeUnter v z r k kf false b p g ≤ endeUnter v z r k kf true b p g := by
  have hg : grundEnde v z r k kf false b p g ≤ grundEnde v z r k kf true b p g := by
    unfold grundEnde
    cases v.kenntnis with
    | none => exact Nat.le_refl _
    | some d => cases p <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega
  unfold endeUnter
  apply verschiebeP_mono
  generalize (if g = true then covidTage r k kf g (mindestBeginn v) (mindestEnde v) else 0) = c
  cases v.aufforderung with
  | none => dsimp only; omega
  | some a => dsimp only; repeat' split
              all_goals omega

/-- **Satz (Aufforderung ganz im Mindestjahr, 1 Ob 373/98d, für alle Eingaben):** Endet die Hemmung spätestens ein Jahr nach der Rechtskraft und reicht auch die um sie verlängerte
    laufende Frist nicht darüber hinaus, ändert die Aufforderung unter keiner Annahme etwas. -/
theorem aufforderung_im_mindestjahr_bedeutungslos (v : Verjaehrung) (a : Datum) (z : Nat) (r : Regel) (k : Fristkalender) (kf s b p g : Bool)
    (h1 : hemmungEnde r k kf b g a v.antwort ≤ mindestEnde v)
    (h2 : grundEnde { v with aufforderung := some a } z r k kf s b p g ≤ mindestEnde v) :
    endeUnter { v with aufforderung := some a } z r k kf s b p g = endeUnter { v with aufforderung := none } z r k kf s b p g := by
  have hle : grundEnde { v with aufforderung := none } z r k kf s b p g ≤ mindestEnde v :=
    Nat.le_trans (grundEnde_mono (v := { v with aufforderung := none }) (w := { v with aufforderung := some a }) rfl rfl
      (mitHemmung_aufforderung v a r k kf b g) z s p) h2
  have hm : mindestEnde { v with aufforderung := some a } = mindestEnde v := rfl
  have hm' : mindestEnde { v with aufforderung := none } = mindestEnde v := rfl
  have hb : mindestBeginn { v with aufforderung := some a } = mindestBeginn v := rfl
  have hb' : mindestBeginn { v with aufforderung := none } = mindestBeginn v := rfl
  unfold endeUnter
  dsimp only
  rw [hm, hm', hb, hb']
  have hnot : ¬ (mindestEnde v + (if g then covidTage r k kf g (mindestBeginn v) (mindestEnde v) else 0)
      < hemmungEnde r k kf b g a v.antwort) := by omega
  simp only [hnot, decide_false, Bool.and_false, Bool.false_eq_true, ite_false]
  exact congrArg _ (by omega)

/-- Die Verschiebung geht höchstens um die Zahl der erlaubten Schritte nach vorne. -/
theorem verschiebeP_le_add (fr : Tag → Bool) : ∀ (n t : Nat), verschiebeP fr n t ≤ t + n
  | 0, t => Nat.le_refl t
  | n + 1, t => by
    show (if fr t then verschiebeP fr n (t + 1) else t) ≤ t + (n + 1)
    by_cases hf : fr t = true
    · rw [ite_eq_left hf]
      exact Nat.le_trans (verschiebeP_le_add fr n (t + 1)) (Nat.le_of_eq (Nat.add_right_comm t 1 n))
    · rw [ite_eq_right hf]
      exact Nat.le_add_right _ _

/-- **Satz (Zehnjahresschranke, RS0130160, für alle Eingaben ohne Rechtskraft, Aufforderung und strafbare Handlung):** Für einen Schaden, der seit dem 30. April 2020 entstanden ist, endet die
    Frist nie nach dem (verschobenen) Ende der zehn Jahre, auch wenn die Kenntnis erst im zehnten Jahr eintritt. -/
theorem zehnjahresschranke (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf b g : Bool) (hr : v.rechtskraft = none)
    (ha : v.aufforderung = none) (h : covidBis ≤ v.entstehung.toTag) :
    endeUnter v 0 r k kf false b false g ≤ r.verschiebe k kf (plusJahre v.entstehung 10).toTag := by
  have hc : ∀ t, covidTage r k kf g v.entstehung.toTag t = 0 := fun t => by
    have h0 : covidBis - max v.entstehung.toTag (covidVon - 1) = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_max_left _ _))
    unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
    repeat' split
    all_goals first | exact h0 | rfl
  have hz : mitHemmung v r k kf b g v.entstehung.toTag ((plusJahre v.entstehung 10).toTag + 0) = (plusJahre v.entstehung 10).toTag := by
    simp [mitHemmung, ha, hc]
  have hg : grundEnde v 0 r k kf false b false g ≤ (plusJahre v.entstehung 10).toTag := by
    unfold grundEnde
    dsimp only
    rw [hz]
    cases v.kenntnis with
    | none => exact Nat.le_refl _
    | some d => simp only [Bool.false_eq_true, ite_false]; exact Nat.min_le_right _ _
  have hm : mindestEnde v = 0 := by simp [mindestEnde, hr]
  have hcm : covidTage r k kf g (mindestBeginn v) 0 = 0 := by
    have hv : ¬ covidVon ≤ 0 := by decide
    have h0 : r.verschiebe k kf 0 ≤ maxVerschiebung :=
      Nat.le_trans (verschiebeP_le_add (r.frei k kf) maxVerschiebung 0) (Nat.le_of_eq (Nat.zero_add _))
    have hv' : ¬ covidVon ≤ r.verschiebe k kf 0 := fun h =>
      absurd (Nat.le_trans h h0) (by decide)
    cases g <;> simp [covidTage, AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit, hv, hv']
  unfold endeUnter
  apply verschiebeP_mono
  simp only [ha, hm, hcm, ite_self, Nat.add_zero, Nat.max_zero]
  exact hg

/-- Befund (§ 6 Abs 1 Satz 3, 1 Ob 8/02m): Eine Aufforderung nach dem Ende der Frist hemmt nichts: Kenntnis am 1. Jänner 2021, Ende am Dienstag, 2. Jänner 2024 (der 1. ist
    Feiertag); eine Aufforderung am 1. Februar 2024 verlängert die Frist nicht, eine am 2. Jänner 2024 (letzter Tag) sehr wohl. -/
theorem aufforderung_nach_ablauf_hemmt_nicht :
    let v : Verjaehrung := { kenntnis := some ⟨2021, 1, 1⟩, entstehung := ⟨2021, 1, 1⟩, strafbar := .nein }
    verjaehrt { v with aufforderung := some ⟨2024, 2, 1⟩ } .zivilrecht (argKalender .offen) (tagNr 2024 3 15) = some .ja ∧
    verjaehrt { v with aufforderung := some ⟨2024, 1, 2⟩ } .zivilrecht (argKalender .offen) (tagNr 2024 3 15) = some .nein := by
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

/-- Kurzform für die Beispiele: verjährt nach der Voreinstellung des Zivilrechts im Kalender des ARG (Karfreitag offen)? -/
abbrev beispielVerjaehrt (v : Verjaehrung) (klage : Tag) : Option Wertung := verjaehrt v Regel.zivilrecht (argKalender .offen) klage

/-- Schaden entstanden und bekannt am 9. Oktober 2026, keine strafbare Handlung. -/
def beispielVerjaehrung : Verjaehrung :=
  { kenntnis := some ⟨2026, 10, 9⟩, entstehung := ⟨2026, 10, 9⟩, strafbar := .nein }

/-- Schaden entstanden und bekannt am Tag `d`, keine strafbare Handlung. -/
def beispielSeit (d : Datum) : Verjaehrung := { kenntnis := some d, entstehung := d, strafbar := .nein }

/-- Ende der drei Jahre am 9. Oktober 2029 (Dienstag), beidseitig. Die Aufforderung vom 5. Dezember 2026 mit eindeutiger Antwort am 20. Dezember 2026 hemmt 15 Tage, mit dem Tag des
    Zugangs 16 (24. oder 25. Oktober 2029, dazwischen `offen`); ohne Antwort 90 oder 91 Tage (7. oder 8. Jänner 2030). Ist offen, ob die Antwort eindeutig ist, liegt alles dazwischen `offen`. -/
theorem verjaehrung_beispiele :
    let v := beispielVerjaehrung
    let a : Option Datum := some ⟨2026, 12, 5⟩
    beispielVerjaehrt v (tagNr 2029 10 9) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 10 10) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := a, antwort := some ⟨tagNr 2026 12 20, .ja⟩ } (tagNr 2029 10 24) = some .nein ∧
    beispielVerjaehrt { v with aufforderung := a, antwort := some ⟨tagNr 2026 12 20, .ja⟩ } (tagNr 2029 10 25) = some .offen ∧
    beispielVerjaehrt { v with aufforderung := a, antwort := some ⟨tagNr 2026 12 20, .ja⟩ } (tagNr 2029 10 26) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := a, antwort := some ⟨tagNr 2026 12 20, .offen⟩ } (tagNr 2029 10 26) = some .offen ∧
    beispielVerjaehrt { v with aufforderung := a, antwort := some ⟨tagNr 2026 12 20, .offen⟩ } (tagNr 2030 1 9) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := a } (tagNr 2030 1 7) = some .nein ∧
    beispielVerjaehrt { v with aufforderung := a } (tagNr 2030 1 8) = some .offen ∧
    beispielVerjaehrt { v with aufforderung := a } (tagNr 2030 1 9) = some .ja := by
  decide +kernel

/-- Ende der drei Monate an einem freien Tag: Aufforderung am 6. Dezember 2026, die drei Monate enden am Samstag, dem 6. März 2027. Bis 7. Jänner 2030 ist die Klage jedenfalls rechtzeitig,
    nach dem 10. Jänner 2030 (Zugangstag und Montag, 8. März) jedenfalls verjährt. -/
theorem verjaehrung_ende_drei_monate :
    let v := { beispielVerjaehrung with aufforderung := some ⟨2026, 12, 6⟩ }
    beispielVerjaehrt v (tagNr 2030 1 7) = some .nein ∧ beispielVerjaehrt v (tagNr 2030 1 8) = some .offen ∧
    beispielVerjaehrt v (tagNr 2030 1 10) = some .offen ∧ beispielVerjaehrt v (tagNr 2030 1 11) = some .ja := by
  decide +kernel

/-- Samstag: Kenntnis am 15. September 2026, das rechnerische Ende am 15. September 2029 rückt auf Montag, den 17. September. -/
theorem verjaehrung_samstag :
    let v := beispielSeit ⟨2026, 9, 15⟩
    beispielVerjaehrt v (tagNr 2029 9 17) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 9 18) = some .ja ∧
    verjaehrt v .keine (argKalender .offen) (tagNr 2029 9 16) = some .ja := by
  decide +kernel

/-- **OGH 1 Ob 87/23k:** Festnahme am 24. Juli 2017, Aufforderung am 17. Juli 2020, Ablehnung zugestellt am 17. Oktober 2020. Die 40 Tage des § 2 1. COVID-19-JuBG und die Hemmung durch die
    Aufforderung führen auf den 3. oder, mit dem Tag des Zugangs (so der OGH: 48 Tage ab dem 17. Oktober), den 4. Dezember 2020. Ohne Aufforderung endet die Frist am 2. September 2020. -/
theorem verjaehrung_covid_1ob87_23k :
    let v := beispielSeit ⟨2017, 7, 24⟩
    let w := { v with aufforderung := some ⟨2020, 7, 17⟩, antwort := some ⟨tagNr 2020 10 17, .ja⟩ }
    beispielVerjaehrt w (tagNr 2020 12 3) = some .nein ∧ beispielVerjaehrt w (tagNr 2020 12 4) = some .offen ∧
    beispielVerjaehrt w (tagNr 2020 12 5) = some .ja ∧
    beispielVerjaehrt v (tagNr 2020 9 2) = some .nein ∧ beispielVerjaehrt v (tagNr 2020 9 3) = some .ja := by
  decide +kernel

/-- Grenzen des § 2 1. COVID-19-JuBG: Eine Frist, die vor dem 22. März 2020 abgelaufen ist, bleibt abgelaufen; Ende am 22. März: 40 Tage später (4. Mai, der 1. Mai ist Feiertag).
    Endet sie rechnerisch am Samstag, dem 21. März, ist offen, ob sie bis 23. März oder bis 30. April läuft. -/
theorem verjaehrung_covid_grenzen :
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 20⟩) (tagNr 2020 3 21) = some .ja ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 22⟩) (tagNr 2020 5 4) = some .nein ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 22⟩) (tagNr 2020 5 5) = some .ja ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 21⟩) (tagNr 2020 3 23) = some .nein ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 21⟩) (tagNr 2020 3 24) = some .offen ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 21⟩) (tagNr 2020 4 30) = some .offen ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 3, 21⟩) (tagNr 2020 5 1) = some .ja := by
  decide +kernel

/-- Zugleich Aufforderung und COVID-19: Die Tage vom 22. März bis 30. April 2020 liegen in der Hemmung durch die Aufforderung vom 1. März 2020 und zählen nur einmal
    (Ende am 1. September, mit Zugangstag und freiem Ende der drei Monate am 3. September 2020). -/
theorem verjaehrung_covid_und_aufforderung :
    let v := { beispielSeit ⟨2017, 6, 1⟩ with aufforderung := some ⟨2020, 3, 1⟩ }
    beispielVerjaehrt v (tagNr 2020 9 1) = some .nein ∧ beispielVerjaehrt v (tagNr 2020 9 2) = some .offen ∧
    beispielVerjaehrt v (tagNr 2020 9 3) = some .offen ∧ beispielVerjaehrt v (tagNr 2020 9 4) = some .ja := by
  decide +kernel

/-- Rückersatz und § 2 1. COVID-19-JuBG (beidseitig): Anerkenntnis am 1. Oktober 2019: Die sechs Monate enden statt am 1. April am 11. Mai 2020; Anerkenntnis am 29. April 2020: ein Tag
    fällt in den Zeitraum (30. Oktober 2020). -/
theorem verjaehrung_covid_rueckersatz :
    rueckersatzVerjaehrt ⟨2019, 10, 1⟩ .zivilrecht (argKalender .offen) (tagNr 2020 5 11) = some .nein ∧
    rueckersatzVerjaehrt ⟨2019, 10, 1⟩ .zivilrecht (argKalender .offen) (tagNr 2020 5 12) = some .ja ∧
    rueckersatzVerjaehrt ⟨2020, 4, 29⟩ .zivilrecht (argKalender .offen) (tagNr 2020 10 30) = some .nein ∧
    rueckersatzVerjaehrt ⟨2020, 4, 29⟩ .zivilrecht (argKalender .offen) (tagNr 2020 10 31) = some .ja := by
  decide +kernel

/-- Zehn Jahre: mit strafbarer Handlung oder ohne Kenntnis bis 9. Oktober 2036; ist offen, ob die Handlung strafbar ist, liegt dazwischen `offen`. Späte Kenntnis
    (1. Juni 2034) verlängert die zehn Jahre nicht (RS0130160). Die Rechtskraft am 2. Juni 2036 gibt auch nach den zehn Jahren noch ein Jahr (RS0050336). -/
theorem verjaehrung_zehn_jahre :
    let v := beispielVerjaehrung
    beispielVerjaehrt { v with strafbar := .ja } (tagNr 2036 10 9) = some .nein ∧
    beispielVerjaehrt { v with strafbar := .ja } (tagNr 2036 10 10) = some .ja ∧
    beispielVerjaehrt { v with strafbar := .offen } (tagNr 2029 10 10) = some .offen ∧
    beispielVerjaehrt { v with kenntnis := none } (tagNr 2036 10 9) = some .nein ∧
    beispielVerjaehrt { v with kenntnis := none } (tagNr 2036 10 10) = some .ja ∧
    beispielVerjaehrt { v with kenntnis := some ⟨2034, 6, 1⟩ } (tagNr 2036 10 9) = some .nein ∧
    beispielVerjaehrt { v with kenntnis := some ⟨2034, 6, 1⟩ } (tagNr 2036 10 10) = some .ja ∧
    beispielVerjaehrt { v with kenntnis := none, rechtskraft := some ⟨2036, 6, 2⟩ } (tagNr 2037 6 2) = some .nein ∧
    beispielVerjaehrt { v with kenntnis := none, rechtskraft := some ⟨2036, 6, 2⟩ } (tagNr 2037 6 3) = some .ja := by
  decide +kernel

/-- Aufforderung und Mindestjahr: Endet die Hemmung vor dem Ende des Mindestjahrs, verlängert sie dieses nicht (1 Ob 373/98d): Kenntnis 10. Jänner 2026, Rechtskraft 1. Dezember 2028,
    Aufforderung 1. Februar 2026, Ende am Montag, 3. Dezember 2029. Reicht sie darüber hinaus (Rechtskraft 1. Februar 2028, Aufforderung 31. Jänner 2029, also auch nach den drei Jahren),
    ist zwischen dem 1. Februar und dem 2. Mai 2029 offen. -/
theorem verjaehrung_mindestjahr :
    let v := beispielSeit ⟨2026, 1, 10⟩
    let w := { v with rechtskraft := some ⟨2028, 12, 1⟩, aufforderung := some ⟨2026, 2, 1⟩ }
    let x := { v with rechtskraft := some ⟨2028, 2, 1⟩, aufforderung := some ⟨2029, 1, 31⟩ }
    beispielVerjaehrt w (tagNr 2029 12 3) = some .nein ∧ beispielVerjaehrt w (tagNr 2029 12 4) = some .ja ∧
    beispielVerjaehrt x (tagNr 2029 2 1) = some .nein ∧ beispielVerjaehrt x (tagNr 2029 2 2) = some .offen ∧
    beispielVerjaehrt x (tagNr 2029 5 2) = some .offen ∧ beispielVerjaehrt x (tagNr 2029 5 3) = some .ja := by
  decide +kernel

/-- Grenzen der Hemmung am Mindestjahr (Kenntnis 10. Jänner 2025, die drei Jahre sind vorher abgelaufen). Rechtskraft 1. Februar 2028: Eine Aufforderung am letzten Tag des Mindestjahrs wirkt noch
    (offen); eine Hemmung, die genau an diesem Tag endet (Aufforderung 1. November 2028), verlängert es nicht; bei eindeutiger Antwort am 15. Februar 2029 reicht sie nur bis in den Februar.
    Rechtskraft am 30. März 2028: Das Mindestjahr endet am Karfreitag 2029, eine Aufforderung am Dienstag nach Ostern wirkt nur, wenn er als freier Tag zählt (offen). -/
theorem verjaehrung_mindestjahr_grenzen :
    let v := { beispielSeit ⟨2025, 1, 10⟩ with rechtskraft := some ⟨2028, 2, 1⟩ }
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 2 2) = some .offen ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2028, 11, 1⟩ } (tagNr 2029 2 2) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 1, 31⟩, antwort := some ⟨tagNr 2029 2 15, .ja⟩ } (tagNr 2029 2 19) = some .offen ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 1, 31⟩, antwort := some ⟨tagNr 2029 2 15, .ja⟩ } (tagNr 2029 2 20) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 1, 15⟩, antwort := some ⟨tagNr 2029 1 20, .ja⟩ } (tagNr 2029 2 2) = some .ja ∧
    beispielVerjaehrt { v with rechtskraft := some ⟨2028, 3, 30⟩, aufforderung := some ⟨2029, 4, 3⟩ } (tagNr 2029 4 4) = some .offen := by
  decide +kernel

/-- Mindestjahr und § 2 1. COVID-19-JuBG: Rechtskraft am 1. April 2019, die drei Jahre sind vorher abgelaufen. Bis 1. April 2020 ist die Klage jedenfalls rechtzeitig; ob der Zeitraum auch
    dieses Jahr verlängert (bis 11. Mai 2020), ist offen. -/
theorem verjaehrung_covid_mindestjahr :
    let v := { beispielSeit ⟨2015, 1, 10⟩ with rechtskraft := some ⟨2019, 4, 1⟩ }
    beispielVerjaehrt v (tagNr 2020 4 1) = some .nein ∧ beispielVerjaehrt v (tagNr 2020 4 2) = some .offen ∧
    beispielVerjaehrt v (tagNr 2020 5 11) = some .offen ∧ beispielVerjaehrt v (tagNr 2020 5 12) = some .ja := by
  decide +kernel

/-- Geltungsbeginn (§ 15 Abs 2 AHG, beidseitig): Für einen Schaden vom 28. Februar 2013 ist bei einer strafbaren Handlung offen, ob die zehn Jahre gelten, ab 1. März 2013 gelten sie. -/
theorem verjaehrung_fassung_2013 :
    beispielVerjaehrt { beispielSeit ⟨2013, 2, 28⟩ with strafbar := .ja } (tagNr 2016 3 1) = some .offen ∧
    beispielVerjaehrt { beispielSeit ⟨2013, 3, 1⟩ with strafbar := .ja } (tagNr 2016 3 2) = some .nein ∧
    beispielVerjaehrt (beispielSeit ⟨2013, 2, 28⟩) (tagNr 2016 3 1) = some .ja := by
  decide +kernel

/-- Eingaben, die es nicht geben kann, ergeben keine Antwort: Kenntnis vor der Entstehung, Aufforderung vor der Kenntnis oder ohne sie, Antwort ohne Aufforderung oder vor ihr,
    ein Datum, das es nicht gibt. -/
theorem verjaehrung_unmoeglich :
    let v := beispielVerjaehrung
    let t := tagNr 2029 1 1
    beispielVerjaehrt { v with kenntnis := some ⟨2026, 10, 8⟩ } t = none ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 10, 8⟩ } t = none ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 10, 9⟩ } t = some .nein ∧
    beispielVerjaehrt { v with kenntnis := none, aufforderung := some ⟨2026, 12, 1⟩ } t = none ∧
    beispielVerjaehrt { v with antwort := some ⟨tagNr 2026 12 20, .ja⟩ } t = none ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 12, 21⟩, antwort := some ⟨tagNr 2026 12 20, .ja⟩ } t = none ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2026, 12, 20⟩, antwort := some ⟨tagNr 2026 12 20, .ja⟩ } t = some .nein ∧
    beispielVerjaehrt { v with rechtskraft := some ⟨2027, 2, 30⟩ } t = none := by
  decide +kernel

/-- Vor dem Jahr 2000 rechnet das Modell keine Frist (beidseitig an der Grenze, für jedes Datum der Eingabe). -/
theorem verjaehrung_vor_2000 :
    let t := tagNr 2029 1 1
    beispielVerjaehrt (beispielSeit ⟨1999, 12, 31⟩) t = none ∧ beispielVerjaehrt (beispielSeit ⟨2000, 1, 1⟩) t = some .ja ∧
    beispielVerjaehrt { beispielSeit ⟨1999, 12, 31⟩ with strafbar := .ja } t = none ∧
    beispielVerjaehrt { beispielSeit ⟨2000, 1, 1⟩ with strafbar := .ja } t = some .ja ∧
    beispielVerjaehrt { beispielVerjaehrung with rechtskraft := some ⟨1999, 12, 31⟩ } t = none ∧
    beispielVerjaehrt { beispielVerjaehrung with rechtskraft := some ⟨2000, 1, 1⟩ } t = some .nein ∧
    klageVorFristablauf ⟨1999, 12, 31⟩ t = none ∧ klageVorFristablauf ⟨2000, 1, 1⟩ t = some false ∧
    rueckersatzVerjaehrt ⟨1999, 12, 31⟩ .zivilrecht (argKalender .offen) t = none ∧
    rueckersatzVerjaehrt ⟨2000, 1, 1⟩ .zivilrecht (argKalender .offen) t = some .ja := by
  decide +kernel

/-- Dreimonatsfrist der Aufforderung und Rückersatz (beidseitig): Aufforderung am 5. Dezember 2026, Fristablauf 5. März 2027; bei Aufforderung am 6. Dezember enden die drei Monate am Samstag,
    und zwischen ihm und Montag, dem 8. März, ist offen. Anerkenntnis am 15. Jänner 2027, Klage bis 15. Juli 2027. -/
theorem aufforderung_und_rueckersatz_grenzen :
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 5) = some true ∧ klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 6) = some false ∧
    klageVorFristablauf ⟨2026, 12, 6⟩ (tagNr 2027 3 6) = some true ∧ klageVorFristablauf ⟨2026, 12, 6⟩ (tagNr 2027 3 7) = none ∧
    klageVorFristablauf ⟨2026, 12, 6⟩ (tagNr 2027 3 8) = none ∧ klageVorFristablauf ⟨2026, 12, 6⟩ (tagNr 2027 3 9) = some false ∧
    rueckersatzVerjaehrt ⟨2027, 1, 15⟩ .zivilrecht (argKalender .offen) (tagNr 2027 7 15) = some .nein ∧
    rueckersatzVerjaehrt ⟨2027, 1, 15⟩ .zivilrecht (argKalender .offen) (tagNr 2027 7 16) = some .ja := by
  decide +kernel

/-- Grenztests zum Karfreitag: Enden die drei Monate des § 8 am Karfreitag (3. April 2026), ist bis zum Dienstag nach Ostern offen, ob die Klage vor Fristablauf erhoben wurde; endet die Rückersatzfrist an ihm, ist die Verjährung
    bis dahin offen. -/
theorem karfreitag_grenzen :
    klageVorFristablauf ⟨2026, 1, 3⟩ (tagNr 2026 4 7) = none ∧ klageVorFristablauf ⟨2026, 1, 3⟩ (tagNr 2026 4 8) = some false ∧
    rueckersatzVerjaehrt ⟨2025, 10, 3⟩ .zivilrecht (argKalender .offen) (tagNr 2026 4 3) = some .nein ∧
    rueckersatzVerjaehrt ⟨2025, 10, 3⟩ .zivilrecht (argKalender .offen) (tagNr 2026 4 7) = some .offen ∧
    rueckersatzVerjaehrt ⟨2025, 10, 3⟩ .zivilrecht (argKalender .offen) (tagNr 2026 4 8) = some .ja := by
  decide +kernel

/-- Rückersatzfrist mit dem rechnerischen Ende am Samstag, 21. März 2020: Ob das COVID-19-Gesetz sie noch erfasst, ist offen. -/
example : rueckersatzVerjaehrt ⟨2019, 9, 21⟩ .zivilrecht (argKalender .offen) (tagNr 2020 3 23) = some .nein ∧
    rueckersatzVerjaehrt ⟨2019, 9, 21⟩ .zivilrecht (argKalender .offen) (tagNr 2020 3 24) = some .offen ∧
    rueckersatzVerjaehrt ⟨2019, 9, 21⟩ .zivilrecht (argKalender .offen) (tagNr 2020 5 1) = some .ja := by decide +kernel

/-- Aufforderung am 31. Jänner 2029 nach den drei Jahren, aber im Jahr nach der Rechtskraft (1. Februar 2028); Kenntnis am 10. Jänner 2026. -/
def beispielAufforderungImMindestjahr : Verjaehrung :=
  { beispielSeit ⟨2026, 1, 10⟩ with rechtskraft := some ⟨2028, 2, 1⟩, aufforderung := some ⟨2029, 1, 31⟩ }

/-- Anwendung des Satzes `aufforderung_im_mindestjahr_bedeutungslos`: Aufforderung am 4. Juni 2026, Rechtskraft am 2. November 2025 (Kenntnis 1. März 2023): Die drei Monate liegen ganz
    im Jahr nach der Rechtskraft, die laufende Frist auch. -/
example :
    let v : Verjaehrung := { beispielSeit ⟨2023, 3, 1⟩ with rechtskraft := some ⟨2025, 11, 2⟩ }
    endeUnter { v with aufforderung := some ⟨2026, 6, 4⟩ } 0 .art5 (argKalender .offen) false false false false false =
      endeUnter { v with aufforderung := none } 0 .art5 (argKalender .offen) false false false false false :=
  aufforderung_im_mindestjahr_bedeutungslos _ _ _ _ _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- Anwendung des Satzes `zehnjahresschranke`: Schaden am 1. März 2022. -/
example : endeUnter (beispielSeit ⟨2022, 3, 1⟩) 0 .art5 (argKalender .offen) false false false false false ≤
    Regel.art5.verschiebe (argKalender .offen) false (tagNr 2032 3 1) :=
  zehnjahresschranke _ _ _ _ _ _ rfl rfl (by decide +kernel)

/-- Anwendung des Satzes `rechtskraft_haelt_verjaehrung_offen`: Rechtskraft am 15. Juni 2038, Klage am 1. Juni 2039. -/
example : beispielVerjaehrt { beispielVerjaehrung with strafbar := .ja, rechtskraft := some ⟨2038, 6, 15⟩ } (tagNr 2039 6 1) = some .nein :=
  rechtskraft_haelt_verjaehrung_offen _ ⟨2038, 6, 15⟩ _ _ _ (by decide +kernel) rfl (by decide +kernel)

/-- Beispiele zu § 8 Abs 2 (beide Werte): Ohne Aufforderung und mit Anerkenntnis gibt es
    Kostenersatz, mit ordentlicher Aufforderung und Klage nach der Frist nicht. -/
theorem kostenersatz_beispiele :
    kostenersatzNachParagraf45 false false false true = true ∧
    kostenersatzNachParagraf45 true true false true = true ∧
    kostenersatzNachParagraf45 true false true true = true ∧
    kostenersatzNachParagraf45 true false false true = false := by
  decide

end AustrianLawLean.AHG.Haftung
