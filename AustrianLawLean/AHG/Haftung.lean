import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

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
* **OGH RS0108081** (§ 2 Abs 2): „Der Amtshaftungskläger hat zu behaupten und zu beweisen welcher
  Teil des geltend gemachten Schadens auch durch Ergreifung des nach der anzuwendenden
  Verfahrensordnung möglichen Rechtsmittels oder sonstigen Rechtsbehelfs nicht mehr vermeidbar war.“
  Das Modell trägt den vermeidbaren Teil des Schadens als Eingabe.
* **OGH RS0026901** (§ 2 Abs 2): „Der Rechtsmittelbegriff des AHG umfasst alle prozessualen
  Anfechtungsmittel im weiteren Sinn, sodass nur für nicht sanierbare Akte der Vollziehung Ersatz zu
  gewähren ist.“
* **OGH RS0043435** (§ 2 Abs 2): „Die tatsächliche Vornahme des Versuches einer Schadensabwendung
  nach § 2 Abs 2 AHG und seine Erfolglosigkeit oder aber der Nachweis bzw die Offenkundigkeit der
  Unmöglichkeit, den Schaden noch rechtzeitig abzuwenden, sind Voraussetzungen des Klagsanspruches.“
* **OGH RS0027565** (`ECLI:AT:OGH0002:1982:RS0027565`, § 2 Abs 2): „Nach den allgemeinen Regeln des
  Schadenersatzrechtes (§ 1304 ABGB) setzt auch der Ausschluss des Ersatzanspruches nach § 2 Abs 2 AHG ein
  Verschulden oder besser eine Sorglosigkeit des Amtshaftungsklägers im Umgang mit seinen eigenen
  Rechtsgütern voraus.“ Das Modell führt das als Wertungsfeld `Sachverhalt.sorglos` (`Wertung`,
  Voreinstellung `offen`).
* **OGH RS0052920** (`ECLI:AT:OGH0002:1995:RS0052920`, § 2 Abs 2): „Nur die Unterlassung offenbar
  aussichtsloser Abhilfemaßnahmen lässt die Rechtsfolgen des § 2 Abs 2 AHG nicht eintreten, was vor allem
  dann der Fall ist, wenn ein bestimmter Rechtsbehelf schon nach seiner abstrakten Wirkungsmöglichkeit zur
  Schadensabwehr ungeeignet ist (vgl JBl 1993,788; JBl 1992,249).“ Das Modell führt das als Wertungsfeld
  `Sachverhalt.offenbarAussichtslos` (`Wertung`, Voreinstellung `offen`).
* **OGH RS0114221** (§ 2 Abs 2, § 6 Abs 1): „§ 6 Abs 1 AHG ist daher nicht so zu verstehen, dass
  die Verjährung erst ein Jahr nach Rechtskraft der rechtsverletzenden Entscheidung oder Verfügung
  beginnen kann, sondern sieht ähnlich wie die Vorschrift des § 1494 ABGB bloß eine Ablaufhemmung
  vor.“ Das Modell rechnet deshalb das Ende als Maximum der beiden Fristen.
* **OGH RS0111778** (§ 6 Abs 1, § 8): „Die Aufforderung des Rechtsträgers zur Ersatzleistung gemäß
  § 8 AHG löst die in § 6 Abs 1 AHG normierte Fortlaufhemmung aus.“ (Anmerkung: Nach dem
  Gesetzeswortlaut richtet der Geschädigte die Aufforderung an den Rechtsträger.)
* **OGH 1 Ob 8/02m vom 13. 12. 2002** (§ 6 Abs 1 Satz 3, Entscheidungstext,
  `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20021213_OGH0002_0010OB00008_02M0000_000`):
  „Die beiden Aufforderungsschreiben vom 11. 8. 1999 und 30. 11. 1999 sind daher bereits nach der am
  20. 1. 1997 abgelaufenen Verjährungsfrist datiert, sodass die im § 6 Abs 1 letzter Satz AHG normierte
  Hemmung der Verjährung nicht mehr eintreten konnte.“ Das entscheidet den Fall der Aufforderung nach
  Ablauf der Dreijahresfrist (Annahme 5, `klagefristEnde`, `aufforderung_nach_ablauf_hemmt_nicht`).
  Offen bleibt der Grenztag: dass die Aufforderung am letzten Tag der Frist noch hemmt, folgt aus der
  Entscheidung nur im Umkehrschluss (Annahme des Modells).
* **OGH RS0134228** (§ 8 Abs 1): „Die Drei-Monats-Frist des § 8 Abs 1 AHG hat keinen Einfluss auf die
  Fälligkeit einer an den belangten Rechtsträger herangetragenen Schadenersatzforderung.“
* **OGH RS0022989** (§ 9 Abs 5, § 1295 ABGB): „Wenn - aus welchen Gründen immer - ein Anspruch gegen
  ein Organ wegen der durch das Amtshaftungsgesetz gegebenen Beschränkungen nicht erhoben werden
  kann, kommt auch die - subsidiäre - Geltendmachung dieses Anspruches nach den allgemeinen
  Bestimmungen des bürgerlichen Rechtes nicht in Betracht.“
* **OGH RS0124590** (§ 9 Abs 5): „Für Klagen gegen juristische Personen des Privatrechts, die für
  hoheitliches Handeln in Pflicht genommen oder beliehen wurden, ist - ebenso wie für Klagen gegen
  physische Personen als Organe - gemäß § 9 Abs 5 AHG der Rechtsweg unzulässig […]“
* **OGH RS0049948** (§ 1 Abs 1): „Wenn eine Aufgabe ihrem Wesen nach hoheitlicher Natur ist, sind
  auch alle mit ihrer Erfüllung verbundenen Verhaltensweisen als in Vollziehung der Gesetze erfolgt
  anzusehen, wenn sie nur einen hinreichend engen inneren und äußeren Zusammenhang mit der
  hoheitlichen Aufgabe aufweisen.“ Das Modell nimmt „in Vollziehung der Gesetze“ als Eingabe.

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
  dreijährige Frist endet nie vor einem Jahr nach der Rechtskraft; die Aufforderung nach § 8 hemmt
  höchstens die dreimonatige Frist (`hemmung_hoechstens_drei_monate`).

**Annahmen:** (1) Zeitpunkte sind ganze Tage (`AVG/Fristen.lean`); Fristende nach § 32 Abs 2 AVG
(Monats- und Jahresfristen), Verschiebung auf den nächsten Werktag nach § 903 Satz 3 ABGB (Sonntag und
anerkannter Feiertag, nicht Samstag; wörtlich nur für die Abgabe einer Erklärung oder eine Leistung; nach RS0017550 gilt er auch für Verjährungsfristen, siehe
`ABGB.VerjaehrungHemmung`) nicht modelliert. (2) Die Hemmung wird als Verlängerung der Frist um die Hemmungsdauer gerechnet
(Anwendung; der Rechtssatz RS0111778 spricht von „Fortlaufhemmung“, die genaue Berechnung ist nicht
Gegenstand der abgefragten Rechtssätze). (3) „Vor Ablauf der Frist von drei Monaten“ (§ 8 Abs 2) heißt
im Modell: höchstens am letzten Tag der Frist. (4) Ob die Aufgabe hoheitlich ist, ob das Verhalten
rechtswidrig und schuldhaft ist (Vertretbarkeit der Rechtsansicht) und welcher Teil des Schadens
vermeidbar gewesen wäre, sind Eingaben; ob das Rechtsmittel offenbar aussichtslos und das Unterlassen
sorglos war (RS0052920, RS0027565), sind Wertungsfelder (`Wertung`, Voreinstellung `offen`).
(5) Die Hemmung nach § 6 Abs 1 Satz 3 wirkt nur, wenn die Aufforderung spätestens am letzten Tag der Frist
ergeht (eine abgelaufene Frist kann nicht gehemmt werden; so OGH 1 Ob 8/02m, siehe Rechtsprechung).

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
  zehnjährige Frist nicht angenommen).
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
  (RS0109755), Fälligkeit und Zinsen (RS0134228), Verfahrenshilfe (§ 8 Abs 1 Satz 2), Kostenersatz
  der Höhe nach (§ 45 ZPO).
* Zu § 9: Rückersatzklage nach dem ASGG (§ 9 Abs 3), Delegierung nach Abs 4, Fassungen anderer
  Paragraphen (§§ 4, 5, 7, 10 bis 17 AHG, Opferrechte, Verfahrensrecht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AHG.Haftung

open AustrianLawLean.ABGB.Schadenersatz
open AustrianLawLean.AVG.Fristen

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
  /-- Tag, an dem der Schaden dem Geschädigten bekanntgeworden ist. -/
  kenntnis : Datum
  /-- Tag der Entstehung des Schadens (für die zehnjährige Frist). -/
  entstehung : Datum
  /-- Der Schaden ist nicht bekanntgeworden oder stammt aus einer nur vorsätzlich begehbaren,
      mit mehr als einjähriger Freiheitsstrafe bedrohten gerichtlich strafbaren Handlung
      (§ 6 Abs 1 Satz 2). -/
  zehnJahre : Bool := false
  /-- Tag der Rechtskraft einer rechtsverletzenden Entscheidung oder Verfügung, falls es eine gibt. -/
  rechtskraft : Option Datum := none
  /-- Tag der Aufforderung nach § 8, falls sie erging. -/
  aufforderung : Option Datum := none
  /-- Tag der Zustellung der Antwort des Rechtsträgers, falls er antwortete. -/
  antwort : Option Tag := none

/-- § 6 Abs 1 Satz 3: Dauer der Hemmung in Tagen: von der Aufforderung bis zum Ende der Frist von
    drei Monaten (Anwendung: gerechnet bis zum Ende des dritten Monats), oder, wenn der Rechtsträger
    innerhalb der Frist antwortet, bis zur Zustellung der Antwort. -/
def hemmungTage (aufforderung : Datum) (antwort : Option Tag) : Nat :=
  let ende := aufforderungsfristEnde aufforderung
  match antwort with
  | some z => min z ende - aufforderung.toTag
  | none => ende - aufforderung.toTag

/-- § 6 Abs 1 Satz 1 mit OGH RS0114221: Ende der Frist ohne Hemmung. Dreijährige Frist ab Kenntnis
    des Schadens, aber nicht vor einem Jahr nach Rechtskraft (Ablaufhemmung: Maximum). Mit
    `zehnJahre` zehn Jahre nach Entstehung des Schadens (§ 6 Abs 1 Satz 2). -/
def fristEndeOhneHemmung (v : Verjaehrung) : Tag :=
  if v.zehnJahre then (plusJahre v.entstehung 10).toTag
  else
    max (plusJahre v.kenntnis 3).toTag
      (match v.rechtskraft with
       | some r => (plusJahre r 1).toTag
       | none => 0)

/-- § 6 Abs 1 Satz 3: Letzter Tag der Klage unter Einrechnung der Hemmung durch die Aufforderung. Die
    Hemmung wirkt nur, wenn die Aufforderung spätestens am letzten Tag der Frist ergeht; eine bereits
    abgelaufene Frist wird nicht gehemmt. -/
def klagefristEnde (v : Verjaehrung) : Tag :=
  fristEndeOhneHemmung v +
    (match v.aufforderung with
     | some a => if a.toTag ≤ fristEndeOhneHemmung v then hemmungTage a v.antwort else 0
     | none => 0)

/-- Der Ersatzanspruch ist verjährt, wenn am Tag `klage` das Fristende überschritten ist. -/
def verjaehrt (v : Verjaehrung) (klage : Tag) : Bool :=
  klagefristEnde v < klage

/-- § 6 Abs 2: Rückersatzansprüche verjähren sechs Monate nach Ablauf des Tages, an dem der
    Rechtsträger den Ersatzanspruch anerkannt hat oder rechtskräftig verurteilt wurde. -/
def rueckersatzVerjaehrt (anerkannt : Datum) (klage : Tag) : Bool :=
  (plusMonate anerkannt 6).toTag < klage

/-- Befund: Die Hemmung dauert höchstens bis zum Ende der Frist von drei Monaten. -/
theorem hemmung_hoechstens_drei_monate (a : Datum) (z : Option Tag) :
    hemmungTage a z ≤ aufforderungsfristEnde a - a.toTag := by
  unfold hemmungTage
  cases z <;> simp <;> omega

/-- Befund: Die Aufforderung verkürzt die Klagefrist nie. -/
theorem aufforderung_verlaengert (v : Verjaehrung) (a : Datum) :
    klagefristEnde { v with aufforderung := none } ≤ klagefristEnde { v with aufforderung := some a } := by
  have h : fristEndeOhneHemmung { v with aufforderung := none } =
      fristEndeOhneHemmung { v with aufforderung := some a } := by
    simp [fristEndeOhneHemmung]
  show fristEndeOhneHemmung { v with aufforderung := none } + 0 ≤
    fristEndeOhneHemmung { v with aufforderung := some a } +
      (if a.toTag ≤ fristEndeOhneHemmung { v with aufforderung := some a }
        then hemmungTage a v.antwort else 0)
  rw [h]
  split <;> simp

/-- Befund (§ 6 Abs 1 Satz 3): Eine Aufforderung nach dem Ende der Frist hemmt nichts: Kenntnis am 1. Jänner
    2020, Ende am 1. Jänner 2023; eine Aufforderung am 1. Februar 2023 verlängert die Frist nicht, die Klage
    am 15. März 2023 ist verjährt, während die Aufforderung am 1. Jänner 2023 (letzter Tag) sie um 90 Tage
    verlängert. -/
theorem aufforderung_nach_ablauf_hemmt_nicht :
    let v : Verjaehrung := { kenntnis := ⟨2020, 1, 1⟩, entstehung := ⟨2020, 1, 1⟩ }
    verjaehrt { v with aufforderung := some ⟨2023, 2, 1⟩ } (tagNr 2023 3 15) = true ∧
    verjaehrt { v with aufforderung := some ⟨2023, 1, 1⟩ } (tagNr 2023 3 15) = false := by
  decide

/-- Befund (`rechtskraft_haelt_verjaehrung_offen`): Ohne Hemmung und ohne zehnjährige Frist ist ein
    Ersatzanspruch bis ein Jahr nach der Rechtskraft der rechtsverletzenden Entscheidung nie
    verjährt (Ablaufhemmung, RS0114221). -/
theorem rechtskraft_haelt_verjaehrung_offen (v : Verjaehrung) (r : Datum) (klage : Tag)
    (h10 : v.zehnJahre = false) (hr : v.rechtskraft = some r) (ha : v.aufforderung = none)
    (hk : klage ≤ (plusJahre r 1).toTag) :
    verjaehrt v klage = false := by
  simp only [verjaehrt, klagefristEnde, fristEndeOhneHemmung, h10, hr, ha]
  simp
  exact Nat.le_trans hk (Nat.le_max_right _ _)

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

/-- Beispiele zu Verjährung und Aufforderung. Schaden bekannt am 9. Oktober 2026: Ende der drei Jahre am
    9. Oktober 2029. Eine Klage am Tag danach ist verjährt, am 9. Oktober 2029 nicht. Antwortet der
    Rechtsträger auf die Aufforderung vom 5. Dezember 2026 am 20. Dezember 2026, verschiebt sich das Ende
    um 15 Tage; ohne Antwort um die Zeit bis zum 5. März 2027 (90 Tage). Mit zehn Jahren endet die
    Frist am 9. Oktober 2036. Rückersatz: Anerkenntnis am 15. Jänner 2027, die Klage am 15. Juli 2027
    ist rechtzeitig, am 16. Juli 2027 verjährt. -/
theorem verjaehrung_beispiele :
    let v : Verjaehrung := { kenntnis := ⟨2026, 10, 9⟩, entstehung := ⟨2026, 10, 9⟩ }
    verjaehrt v (tagNr 2029 10 9) = false ∧ verjaehrt v (tagNr 2029 10 10) = true ∧
    hemmungTage ⟨2026, 12, 5⟩ (some (tagNr 2026 12 20)) = 15 ∧
    hemmungTage ⟨2026, 12, 5⟩ none = 90 ∧
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 5) = true ∧
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 6) = false ∧
    verjaehrt { v with aufforderung := some ⟨2026, 12, 5⟩, antwort := some (tagNr 2026 12 20) }
      (tagNr 2029 10 24) = false ∧
    verjaehrt { v with aufforderung := some ⟨2026, 12, 5⟩, antwort := some (tagNr 2026 12 20) }
      (tagNr 2029 10 25) = true ∧
    verjaehrt { v with zehnJahre := true } (tagNr 2036 10 9) = false ∧
    verjaehrt { v with zehnJahre := true } (tagNr 2036 10 10) = true ∧
    verjaehrt { v with rechtskraft := some ⟨2028, 11, 1⟩ } (tagNr 2029 11 1) = false ∧
    rueckersatzVerjaehrt ⟨2027, 1, 15⟩ (tagNr 2027 7 15) = false ∧
    rueckersatzVerjaehrt ⟨2027, 1, 15⟩ (tagNr 2027 7 16) = true := by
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
