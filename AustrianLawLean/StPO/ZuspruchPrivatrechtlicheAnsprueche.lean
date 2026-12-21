import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.Rechtsmittelschranken
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.ZPO.Wiederaufnahmsklage532

/-!
# Entscheidung über privatrechtliche Ansprüche im Strafurteil (§§ 365 bis 374 StPO, ohne §§ 367 und 368)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 365 (`NOR40093420`), § 366 (`NOR40093422`), § 369 (`NOR40267199`), § 370 (`NOR12030692`), § 371 (`NOR40093430`), § 372 (`NOR12030694`), § 373 (`NOR12030695`), § 374 (`NOR12030698`).

Das Modul rechnet, **wie das Strafgericht über die privatrechtlichen Ansprüche des Privatbeteiligten entscheidet**: § 366 (Freispruch: Verweisung auf den Zivilrechtsweg; Verurteilung: Entscheidung im Urteil, bei fehlender Grundlage Verweisung, bei teilweiser Grundlage Teilzuspruch und Verweisung des Rests; Berufung gegen die Verweisung), § 369 (Schadloshaltung und Genugtuung nur bei zuverlässig bestimmbarem Betrag und zuverlässig bestimmbarer Person; Ermäßigung bei überhöhter Angabe), § 371 (Ungültigkeit von Rechtsgeschäften im Strafurteil, Ehenichtigkeit nur durch das Zivilgericht), § 372 (der Zivilrechtsweg bleibt frei), § 373 (Anmerkung der Rechtskraft und Exekution) und § 374 (Änderung des rechtskräftigen Ausspruchs nur vor dem Zivilrichter). Die §§ 365 und 370 sind aufgehoben (siehe Nicht modelliert). **Zuspruch an Privatbeteiligte:** Der Zuspruch geht nie über den begehrten Betrag (Cent); ist nur ein Teil des Anspruchs beurteilbar, wird dieser Teil zuerkannt und der Rest auf den Zivilrechtsweg verwiesen (`zuspruch`). Die Brücken: Die Berufung gegen die Verweisung rechnet `RechtsmittelBerechtigte.berufungGegenVerweisung`, die Frist für die Klage nach § 374 über `Wiederaufnahmsklage532.klagefristEnde534` (§ 534 Abs 2 Z 4 ZPO), die Rückstellung von Gegenständen steht in `StPO.RueckstellungOpfer`. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 365 StPO:**
* **§ 366 StPO:**
  * § 366 Abs 1: „Wird der Angeklagte freigesprochen, so ist der Privatbeteiligte mit seinen Ansprüchen auf den Zivilrechtsweg zu verweisen.“
  * § 366 Abs 2 Satz 1: „Wird der Angeklagte verurteilt, so ist im Urteil (§§ 260 Abs. 1 Z 5 und 270 Abs. 2 Z 4) über die privatrechtlichen Ansprüche des Privatbeteiligten zu entscheiden (§§ 395, 407 und 409 ZPO).“
  * § 366 Abs 2 Satz 2: „Bieten die Ergebnisse des Strafverfahrens keine ausreichende Grundlage für eine auch nur teilweise Beurteilung des geltend gemachten privatrechtlichen Anspruchs (§ 69 Abs. 1), so ist der Privatbeteiligte auch in diesem Fall auf den Zivilrechtsweg zu verweisen, es sei denn, dass die erforderlichen Entscheidungsgrundlagen durch eine die Entscheidung in der Schuld- und Straffrage nicht erheblich verzögernde Beweisaufnahme ermittelt werden können.“
  * § 366 Abs 3: „Wird der Privatbeteiligte trotz Verurteilung auf den Zivilrechtsweg verwiesen, so steht diesem, seinem Nachlass und seinen Erben die Berufung aus dem Grund zu, dass über den privatrechtlichen Anspruch bereits gemäß Abs. 2 hätte entschieden werden können.“
* **§ 369 StPO:**
  * § 369 Abs 1: „Wenn der dem Opfer entzogene Gegenstand oder Vermögenswert nicht mehr zurückgestellt werden kann, sowie in allen Fällen, in denen es sich nicht um die Rückstellung eines entzogenen Gegenstands oder Vermögenswerts, sondern um den Ersatz eines erlittenen Schadens oder entgangenen Gewinnes oder um Tilgung einer verursachten Beleidigung handelt (§ 1323 ABGB), ist im Strafurteil die Schadloshaltung oder Genugtuung zuzuerkennen, wenn sowohl ihr Betrag als auch die Person, der sie gebührt, mit Zuverlässigkeit bestimmt werden kann.“
  * § 369 Abs 2: „Liegen hinreichende Gründe für die Annahme vor, dass das Opfer seinen Schaden zu hoch angebe, so kann ihn das Gericht nach Erwägung aller Umstände, allenfalls nach vorgenommener Schätzung durch Sachverständige, ermäßigen.“
* **§ 370 StPO:**
  * § 370: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 106)“
* **§ 371 StPO:**
  * § 371 Abs 1: „Ergibt sich aus der Schuld des Angeklagten die gänzliche oder teilweise Ungültigkeit eines mit ihm eingegangenen Rechtsgeschäftes oder eines Rechtsverhältnisses, so ist im Strafurteil auch hierüber und über die daraus entspringenden Rechtsfolgen zu erkennen.“
  * § 371 Abs 2 Satz 1: „Der rechtswirksame Ausspruch, daß eine Ehe nichtig sei, bleibt jedoch stets dem Zivilgerichte vorbehalten.“
  * § 371 Abs 2 Satz 2: „Das Strafgericht kann die Nichtigkeit einer Ehe nur als Vorfrage beurteilen (§§ 15 und 69 Abs. 1).“
* **§ 372 StPO:**
  * § 372: „Dem Privatbeteiligten steht es frei, den Zivilrechtsweg zu betreten, wenn er sich mit der vom Strafgericht ihm zuerkannten Entschädigung nicht begnügen will.“
* **§ 373 StPO:**
  * § 373: „Ist das über die privatrechtlichen Ansprüche ergangene strafgerichtliche Erkenntnis in Rechtskraft erwachsen, so ist jeder Beteiligte berechtigt, vom Gerichte, das in erster Instanz erkannt hat, die Anmerkung der Rechtskräftigkeit des Erkenntnisses auf dem Urteile zu begehren; ein solches Erkenntnis hat dann die Wirkung, daß um seine Exekution unmittelbar beim Zivilgericht angesucht werden kann.“
* **§ 374 StPO:**
  * § 374: „Um Änderung des rechtskräftigen strafgerichtlichen Ausspruches über privatrechtliche Ansprüche wegen neu aufgefundener Beweismittel sowie um Aufhebung seiner Vollstreckung wegen eines nachgefolgten Tatumstandes kann außer dem Fall einer aus anderen Gründen stattfindenden Wiederaufnahme des Strafverfahrens vom Verurteilten und dessen Rechtsnachfolgern nur vor dem Zivilrichter angesucht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 365: 28 Treffer (10 gelesen, 18 nicht gelesen); § 366: 79 Treffer (10 gelesen, 69 nicht gelesen); § 369: 58 Treffer (10 gelesen, 48 nicht gelesen); § 370: 0 Treffer; § 371: 3 Treffer (alle gelesen); § 372: 1 Treffer; § 373: 1 Treffer; § 374: 3 Treffer (alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0041364** (`ECLI:AT:OGH0002:1987:RS0041364`, 8Ob26/87; 8Ob22/87; 7Ob8/15z; 2015-02-18; zu § 365): »Der Entscheidung des Strafgerichtes im Adhäsionsverfahren kommt Rechtskraftwirkung zu, die im Sinne des § 411 Abs 2 ZPO von Amts wegen zu berücksichtigen ist. Eine im Adhäsionsverfahren ergangene Entscheidung begründet das Prozeßhindernis der rechtskräftigen Sache (so schon 8 Ob 47/86 ua).« Gerechnet in `zivilklageNachAdhaesionserkenntnis`.
* **OGH RS0100401** (`ECLI:AT:OGH0002:1966:RS0100401`, 11Os77/66 (11Os78/66); 12Os165/66; 11Os265/71; 13Os93/72 (13Os94/72); 13Os18/81 (13Os19/81); 10Os134/81; 2010-11-11; zu § 365): »Der auf einer unrichtigen Anwendung des Gesetzes beruhende Ausspruch über die privatrechtlichen Ansprüche kann aufgehoben werden.« Gerechnet in `ausspruchAufhebbar`.
* **OGH RS0101303** (`ECLI:AT:OGH0002:1932:RS0101303`, 5Os409/32; 10Os219/84; 13Os115/02; 13Os51/10i; 13Os99/11z; 12Os119/12k; 2026-10-19; zu § 366): »Gibt der OGH der Nichtigkeitsbeschwerde des Angeklagten dahin Folge, dass er das Urteil aufhebt und die Erneuerung des Verfahrens anordnet, so hat er auch den allfälligen Ausspruch des Urteils über die Verweisung des Privatbeteiligten auf den Zivilrechtsweg aufzuheben.« Gerechnet in `verweisungMitaufzuheben`.
* **OGH RS0100510** (`ECLI:AT:OGH0002:1988:RS0100510`, 15Os71/88 (15Os77/88); 13Os99/11z; 12Os100/18z; 15Os35/24x; 12Os88/24v; 15Os52/26z (15Os53/26x); 2026-09-03; zu § 366): »Von einer Aufhebung des Schuldspruchs aufgrund einer nur zugunsten des Angeklagten ergriffenen Nichtigkeitsbeschwerde bleibt eine - im Hinblick auf das Verschlechterungsverbot nicht mehr behebbare - Verweisung des Privatbeteiligten auf den Zivilrechtsweg unberührt.« Gerechnet in `verweisungMitaufzuheben`.
* **OGH RS0127126** (`ECLI:AT:OGH0002:2011:RS0127126`, 12Os59/11k (12Os60/11g); 15Os27/16h; 15Os7/26g; 13Os79/26f; 2026-09-23; zu § 366): »Bei (vor Eröffnung des Insolvenzverfahrens gegen den Gemeinschuldner entstandenen) Insolvenzforderungen scheidet die Geltendmachung im Adhäsionsverfahren stets aus, der Gläubiger ist zur Geltendmachung seiner Ansprüche auf das Anmeldungs- und Prüfungsverfahren verwiesen (§ 6 Abs 1 IO und §§ 102‑113 IO).« Gerechnet in `adhaesionsverfahrenMoeglich`.
* **OGH RS0127125** (`ECLI:AT:OGH0002:2011:RS0127125`, 12Os59/11k (12Os60/11g); 15Os7/26g; 13Os79/26f; 2026-09-23; zu § 366): »Die Erwirkung eines Leistungstitels über eine Insolvenzforderung kommt im Adhäsionsverfahren von vornherein ebenso wenig in Betracht wie ein Feststellungsurteil. Bei Ansprüchen des Insolvenzgläubigers gegen den in Insolvenz verfallenen Schädiger ist daher ein Anschluss als Privatbeteiligter nach neuer Rechtslage nicht mehr möglich.« Gerechnet in `adhaesionsverfahrenMoeglich` (Auszug).
* **OGH RS0101316** (`ECLI:AT:OGH0002:1983:RS0101316`, 9Os46/83; 9Os17/84; 11Os55/84; 14Os112/18d; 13Os99/22s; 15Os17/23y; 2026-09-23; zu § 366): »Gegen eine Verweisung auf den Zivilrechtsweg gemäß § 366 Abs 1 StPO ist eine Berufung unzulässig.« Gerechnet in `berufungGegenVerweisungNach366` (Brücke zu `RechtsmittelBerechtigte.berufungGegenVerweisung`).
* **OGH RS0050048** (`ECLI:AT:OGH0002:1972:RS0050048`, 11Os38/72; 11Os98/72 (11Os99/72); 9Os52/82; 9Os175/85 (9Os176/85); 11Os27/88; 12Os23/89 (12Os24/89); 2026-09-22; zu § 366): »Dem Privatbeteiligten ist es verwehrt, in dem gegen den Angeklagten eingeleiteten Strafverfahren (Adhäsionsverfahren) von dem Strafgericht den Zuspruch von Ansprüchen zu begehren, die ihm nach § 1 AHG lediglich gegen den Rechtsträger, als dessen Organ der Angeklagte (hier: Sicherheitsbeamter) den Privatbeteiligten anläßlich einer Eskortierung durch Faustschläge ins Gesicht verletzte, zustehen.« Gerechnet in `anspruchNurGegenRechtstraegerNachAHG` (Auszug).
* **OGH RS0126603** (`ECLI:AT:OGH0002:2011:RS0126603`, 11Os4/11i; 14Os97/14t; 15Os115/15y; 13Os142/17g (13Os33/18d); 13Os122/23z; 13Os89/24y; 2026-09-22; zu § 366): »Eine Beschwerde gegen die Entscheidung über die Zulassung eines Privatbeteiligten betrifft der Sache nach einen Teil des Ersturteils, nämlich die Verweisung des Privatbeteiligten auf den Zivilrechtsweg. Nach Fällung des Urteils kann aber auch die Bekämpfung der Legitimation eines Privatbeteiligten nur mehr mit den gegen Urteile vorgesehenen Rechtsmitteln erfolgen.« Gerechnet in `beschwerdeGegenZulassung`.
* **OGH RS0101311** (`ECLI:AT:OGH0002:1991:RS0101311`, 12Os136/91; 13Os79/96; 12Os14/01; 13Os151/04; 11Os100/09d; 12Os16/13i (12Os17/13m; 2026-09-03; zu § 366): »Das Strafgericht darf nur dann über privatrechtliche Ansprüche absprechen, wenn es den Angeklagten gleichzeitig wegen der Straftat verurteilt, aus der die Ansprüche abgeleitet werden.« Gerechnet in `zuspruch`.
* **OGH RS0129916** (`ECLI:AT:OGH0002:2014:RS0129916`, 14Os110/14d; 14Os8/15f; 12Os148/16t; 13Os101/16a; 12Os131/17g; 14Os54/18z; 2026-07-15; zu § 366): »Zuspruch an den Privatbeteiligten hindert die gleichzeitige Anordnung des Verfalls (anders als nach § 20a Abs 1 StGB in der Fassung vor BGBl I 2010/108 die Abschöpfung der Bereicherung) nicht. Der Ausschluss des Verfalls wird durch § 20a Abs 2 Z 2 StGB idgF auf Fälle beschränkt, in denen der Betroffene zivilrechtliche Ansprüche aus der Tat befriedigt oder für sie Sicherheit geleistet hat.« Gerechnet in `zuspruchHindertVerfall`.
* **OGH RS0100493** (`ECLI:AT:OGH0002:1981:RS0100493`, 11Os30/81 (11Os31/81); 12Os88/82; 13Os99/11z; 12Os119/12k; 14Os73/16s; 11Os135/21v; 2026-06-30; zu § 369): »Das Verbot der reformatio in peius erstreckt sich nur auf das Strafübel und nicht auch auf das Adhäsionserkenntnis (SSt 12/44 ua).« Gerechnet in `verschlechterungsverbotGiltFuer`.
* **OGH RS0096819** (`ECLI:AT:OGH0002:1957:RS0096819`, 5Os257/57; Os418/27; 13Os129/89; 14Os30/09g; 11Os2/15a (11Os3/15y; 11Os76/15h); 2023-11-23; zu § 369): »Hat der Privatbeteiligte und spätere Subsidiärankläger bereits bei Einleitung des Strafverfahrens gegen den Beschuldigten gegen diesen einen Exekutionstitel für einen Betrag, der an Höhe die im Strafverfahren erfasste Schadenssumme übersteigt, dann war er als Privatbeteiligter nicht zuzulassen. Die spätere Subsidiaranklage wurde daher von einer nicht zur Erhebung der Anklage berechtigten Person erhoben.« Gerechnet in `privatbeteiligungMoeglich`.
* **OGH RS0095973** (`ECLI:AT:OGH0002:1996:RS0095973`, 14Os45/96; 13Os107/01 (13Os108/01); 13Os113/03; 15Os91/13s (15Os92/13p, 15Os93/13k); 15Os73/15x (15Os74/15v); 11Os2/15a (11Os3/15y, 11Os76/15h); 2018-04-20; zu § 369): »Der durch eine strafbare Handlung der in § 47 StPO angeführten Art Verletzte kann dann Privatbeteiligter werden, wenn er in der Lage ist, gegen den Täter irgendeinen aus der strafbaren Tat hervorgegangenen privatrechtlichen Anspruch zu stellen. Es ist daher verfehlt, als Voraussetzung für den Anschlußprozeß nur einen solchen Eingriff in Privatrechte des Verletzten anzuerkennen, der das durch die in Betracht kommende Norm geschützte Rechtsgut selbst verletzt, mit anderen Worten: nur auf den tatbestandsrelevanten Schaden abzustellen.« Gerechnet in `privatbeteiligungMoeglich` (Auszug).
* **OGH RS0101240** (`ECLI:AT:OGH0002:1985:RS0101240`, 12Os126/85; 15Os92/17v; 2017-12-13; zu § 369): »Amtswegige Korrektur durch Richtigstellen der Parteibezeichnung im Fall eines Privatbeteiligtenzuspruchs an eine bereits eingeantwortete Verlassenschaft.« Gerechnet in `parteibezeichnungRichtigzustellen`.
* **OGH RS0099989** (`ECLI:AT:OGH0002:1977:RS0099989`, 12Os74/77; 9Os96/79; 14Os20/17y (14Os67/17k); 2017-07-04; zu § 369): »Keine amtswegige Berücksichtigung von Berufungsgründen gemäß § 295 Abs 1 zweiter Satz StPO, welche die Privatbeteiligtenansprüche betreffen.« Gerechnet in `ZuspruchPrivatrechtlicheAnsprueche.amtswegigeBeruecksichtigung`.
* **OGH RS0130256** (`ECLI:AT:OGH0002:2015:RS0130256`, 11Os2/15a (11Os3/15y, 11Os76/15h); 15Os82/17y (15Os83/17w, 15Os84/17t); 15Os123/19f; 2019-12-04; zu § 371): »Privatbeteiligter (§ 65 Z 2 StPO) kann nur sein, wer Opfer (§ 65 Z 1 StPO) ist. §§ 69 Abs 1, 371 Abs 1 StPO regeln zwar, welche Arten von (aus der Tat abgeleiteten) zivilrechtlichen Ansprüchen ein Privatbeteiligter im Strafverfahren geltend machen kann. Voraussetzung für die Privatbeteiligung selbst bleibt aber stets, dass die betreffende Person durch „eine“ (§ 65 Z 1 lit c StPO), nämlich „die“ (§ 67 Abs 1 erster Satz StPO) den Gegenstand des Verfahrens bildende Straftat einen Schaden oder eine Beeinträchtigung in ihren strafrechtlich geschützten Rechtsgütern erlitten haben könnte (§ 65 Z 1 lit c StPO), dessen Ersatz oder für die Entschädigung begehrt wird (§§ 65 Z 2, 67 Abs 1 erster Satz StPO).« Gerechnet in `privatbeteiligungMoeglich` (Auszug).
* **OGH RS0031015** (`ECLI:AT:OGH0002:1951:RS0031015`, 1Ob678/51; 1Ob533/52; 2Ob611/53; 3Ob488/55; 8Ob68/65; 2Ob348/66; 2015-02-18; zu § 372): »Der Entscheidung im Adhäsionsprozess kommt nur insoweit Rechtskraftwirkung zu, als dem geltend gemachten Anspruch stattgegeben wird (SZ 19/33). Für einen über das im Adhäsionsverfahren geltend gemachte Ausmaß hinausgehenden Anspruch besteht keine Rechtskraftwirkung. Die Einklagung eines Geldbetrages als Schmerzengeld hindert nicht die neuerliche Einklagung eines weiteren Betrages aus demselben Titel mit der alleinigen Begründung, dass ursprünglich nur ein Teilbetrag eingeklagt worden sei.« Gerechnet in `zivilklageNachAdhaesionserkenntnis`.
* **OGH RS0000162** (`ECLI:AT:OGH0002:1965:RS0000162`, 3Ob148/64; 1965-01-13; zu § 373): »Die Aufhebung einer Beschlagnahme durch das Strafgericht schafft als Maßnahme des öffentlichen Rechtes keinen Titel über privatrechtliche Ansprüche und stellt daher kein Erkenntnis im Sinne des § 1 Z 8 EO dar.« Gerechnet in `titelAusAufhebungDerBeschlagnahme`.
* **OGH RS0001896** (`ECLI:AT:OGH0002:1982:RS0001896`, 3Ob98/82; 1982-11-10; zu § 374): »Die herrschende Auffassung geht dahin, daß § 374 StPO dahin auszulegen ist, daß dem Verurteilten - abgesehen von dem hier nicht gegebenen Fall der Wiederaufnahme des Strafverfahrens, die von selbst zur Beseitigung des Privatbeteiligtenzuspruches führen würde - damit einerseits die Wiederaufnahmsklage nach den §§ 530 ff ZPO und anderseits die Oppositionsklage nach § 35 EO eingeräumt werde. Die Monatsfrist des § 534 Abs 2 Z 4 ZPO ist daher zu beachten.« Gerechnet in `klagefristNach374`.
* **OGH RS0101271** (`ECLI:AT:OGH0002:1982:RS0101271`, 3Ob98/82; 1982-11-10; zu § 374): »Ob im Rahmen einer Klage nach § 374 StPO überhaupt die dem Kläger vorschwebende Änderung in eine "Verweisung" des Privatbeteiligten auf den Zivilrechtsweg möglich ist, oder nur eine Bewilligung der Wiederaufnahme einerseits und dann eine Entscheidung, ob es trotz der neuen Beweise bei der Verurteilung bleibt oder nicht, in Frage kommt, muß nicht erörtert werden, weil in beiden Fällen die Frist des § 534 Abs 2 Z 4 ZPO zu beachten wäre.« Gerechnet in `klagefristNach374`.

Gelesen und nicht übernommen:
* **§ 365:** RS0101178, RS0101197, RS0101175, RS0106252, RS0112354, RS0101202, RS0111353 (alle OGH; Vernehmung des Beschuldigten zu den privatrechtlichen Ansprüchen nach § 365 Abs 2 in der früheren Fassung; Altersvermerk: Die Bestimmung ist durch BGBl. I Nr. 93/2007 aufgehoben, der Wortlaut der damaligen Fassung nicht verglichen; die Rechtssätze zählen den Verweisungsgrund noch als ‚§ 366 Abs 2‘; auf die heutige Fassung nicht angewendet), RS0118019 (OGH, 2003; Behandlung sichergestellter Gegenstände bei Freispruch, gerechnet in `StPO.RueckstellungOpfer`).
* **§ 366:** RS0124740 (OGH; gerechnet in `StPO.ErneuerungStrafverfahren.aufhebungGrundrechtswidrigerEntscheidung`).
* **§ 369:** RS0031614 (OGH; Bemessung des Ersatzanspruchs nach § 1328 ABGB, Zivilrecht, anderer Gegenstand), RS0108277 (OGH; sexueller Missbrauch als Körperverletzung nach § 1325 ABGB, Zivilrecht, anderer Gegenstand), RS0090556 (OGH; Ausschluss der Abschöpfung der Bereicherung durch die Verurteilung im Adhäsionsverfahren nach § 20a StGB in der früheren Fassung vor BGBl. I Nr. 2010/108; Altersvermerk; siehe die Spannung), RS0050048 (OGH; gerechnet in `anspruchNurGegenRechtstraegerNachAHG`), RS0101311 (OGH; gerechnet in `zuspruch`).
* **§ 371:** RS0096797 (OGH, 1989; Zulassung als Privatbeteiligter und Prüfung im Vorverfahren, Altersvermerk, die Zulassung regeln die §§ 65 ff in anderem Hauptstück), RS0096155 (OGH, 1961; Prüfung privatrechtlicher Vorfragen durch die Ratskammer, die es nicht mehr gibt, Altersvermerk).
* **§ 374:** RS0101274 (OGH, 1982; Der Inhalt des § 374 ändert sich mit den Bestimmungen über den Zivilprozess, eine Aussage über die Auslegung des Verweises ohne eigene Voraussetzung oder Folge; die Rechnung folgt der heutigen Fassung des § 534 ZPO).

## Spannungen

### § 366 Abs 1 und § 369: Verfall neben dem Zuspruch (RS0129916) und die Rechtsprechung zur früheren Abschöpfung (RS0090556)
**Art:** Novelle

**Wortlaut:** § 369 Abs 1: „ist im Strafurteil die Schadloshaltung oder Genugtuung zuzuerkennen“ (NOR40267199)

**Rechtsprechung:** OGH RS0129916 (`ECLI:AT:OGH0002:2014:RS0129916`): »Zuspruch an den Privatbeteiligten hindert die gleichzeitige Anordnung des Verfalls (anders als nach § 20a Abs 1 StGB in der Fassung vor BGBl I 2010/108 die Abschöpfung der Bereicherung) nicht.« Dagegen OGH RS0090556 (`ECLI:AT:OGH0002:1993:RS0090556`): »Soweit noch keine Verurteilung zum Schadenersatz durch ein Zivilgericht erfolgt ist, genügt es für den Ausschluss der Abschöpfung, dass die Verurteilung durch das Strafgericht im Adhäsionsverfahren, somit im Strafurteil erfolgt.«

**Modell:** Beide Rechtssätze stehen im RIS in der aktuellen Fassung; der zweite betrifft ausdrücklich die Abschöpfung der Bereicherung vor der Änderung durch BGBl. I Nr. 108/2010 und ist durch den ersten abgegrenzt. Das Modell rechnet nur den ersten (`zuspruchHindertVerfall`); der zweite ist nicht übernommen (Altersvermerk).

### § 374: Monatsfrist des Rechtssatzes gegen die Frist des heutigen § 534 Abs 2 Z 4 ZPO
**Art:** Novelle

**Wortlaut:** § 374: „kann […] vom Verurteilten und dessen Rechtsnachfolgern nur vor dem Zivilrichter angesucht werden“ (NOR12030698)

**Rechtsprechung:** OGH RS0001896 (`ECLI:AT:OGH0002:1982:RS0001896`): »Die Monatsfrist des § 534 Abs 2 Z 4 ZPO ist daher zu beachten.«

**Modell:** Der Rechtssatz stammt aus 1982 und nennt die Monatsfrist der damaligen Fassung des § 534 ZPO (Altersvermerk, Wortlaut nicht verglichen). Die heutige Fassung nennt eine vierwöchige Notfrist (`Wiederaufnahmsklage532.klagefristEnde534`, 28 Tage). Das Modell rechnet die Frist über die Verweisung auf die heutige Fassung (`klagefristNach374`) und nimmt die Lesart des ZPO-Moduls (Wortlaut oder Rechtsprechung zu Z 4) als Eingabe.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mit Zuverlässigkeit bestimmt werden kann‘ (§ 369 Abs 1):** Wertung des Gerichts (Eingabe) oder, für die Höhe, der zuverlässig bestimmbare Betrag in Cent (Eingabe grundlage).
* **‚Nicht erheblich verzögernde Beweisaufnahme‘ (§ 366 Abs 2 Satz 2):** Wertung des Gerichts (Eingabe beweisaufnahmeOhneErheblicheVerzoegerung).
* **‚Hinreichende Gründe für die Annahme‘ (§ 369 Abs 2):** Wertung des Gerichts (Eingabe).
* **‚Beteiligter‘ in § 373:** Wer berechtigt ist, die Anmerkung zu begehren, sagt der Text nicht weiter; das Modell rechnet jeden Beteiligten (Eingabe).

## Befunde

* **Zuspruch (`zuspruch_beispiele`):** Bei Verurteilung wird der zuverlässig beurteilbare Teil zuerkannt, höchstens der begehrte Betrag, der Rest verwiesen; bei Freispruch alles verwiesen; mit der Beweisaufnahme ohne erhebliche Verzögerung erhöht sich die Grundlage.
* **Rechtsmittel und Verfahren (`verweisung_366_beispiele`):** Gegen die Verweisung bei Freispruch keine Berufung; gegen die Verweisung trotz Verurteilung die Berufung des Privatbeteiligten und der Erben; die Verweisung bleibt bei der Aufhebung des Schuldspruchs durch eine nur zugunsten ergriffene Nichtigkeitsbeschwerde, wenn sie nicht mehr behebbar ist.
* **Rechtskraft und Zivilrechtsweg (`rechtskraft_371_beispiele`):** Das Prozesshindernis der rechtskräftigen Sache gilt für den zuerkannten Teil, der darüber hinausgehende Teil bleibt einklagbar; die Frist des § 374 (28 Tage ab dem Beginn nach Z 4) auf den nächsten Werktag verschoben.

**Annahmen:** Alle Wertungen, Lesarten und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent. Der Kalender ist `Grundlagen.Fristende.argKalender`.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 56 Mutanten, 54 gültig, 51 getötet, 3 überlebt, 2 ungültig. Die 3 Überlebenden sind gleichwertig: In `zuerkennungPflicht` und `ZuspruchPrivatrechtlicheAnsprueche.voraussetzungenAbs3` sind Operanden von `Wertung.und` vertauscht (kommutativ, assoziativ), in `privatbeteiligungMoeglich` die Argumente von `Nichtigkeitsgruende.sperrenVerbinden` (symmetrisch). Der Mutant des Reviews (`aenderungAnsuchenVor` ignoriert für das Strafgericht, ob der Antragsteller Verurteilter oder Rechtsnachfolger ist) ist durch die neuen Beispiele getötet. Sätze ohne brechenden Mutanten: `keine_berufung_bei_freispruch` (∀-Satz über den Zweig bei Freispruch von `berufungGegenVerweisungNach366`, eine Konstante ohne Mutanten; der andere Zweig ist durch `verweisung_366_beispiele` gebunden). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `ermaessigungBefugt`, `verschlechterungsverbotGiltFuer`, `ungueltigkeitImStrafurteil`, `ehenichtigkeit`, `klagefristNach374`.

## Nicht modelliert

* @nicht-modelliert p365/t1: aufgehoben durch BGBl. I Nr. 93/2007 (Anmerkung im Text ohne Rechtsinhalt).
* @nicht-modelliert p370/t1: aufgehoben durch BGBl. Nr. 423/1974, Art. I Z. 106 (Hinweis im Text ohne Rechtsinhalt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 365 bis 366, 369 bis 374 StPO, OGH RS0041364, RS0100401, RS0101303, RS0100510, RS0127126, RS0127125, RS0101316, RS0050048, RS0126603, RS0101311, RS0129916, RS0100493, RS0096819, RS0095973, RS0101240, RS0099989, RS0130256, RS0031015, RS0000162, RS0001896, RS0101271 | `zuspruch_beispiele`, `verweisung_366_beispiele`, `rechtskraft_371_beispiele`

namespace AustrianLawLean.StPO.ZuspruchPrivatrechtlicheAnsprueche

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.Nichtigkeitsgruende (sperrenVerbinden geltendmachungMoeglich anlaesseVerbinden)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber berufungGegenVerweisung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Wiederaufnahmsklage532 (Lesart534 Anfang534 klagefristEnde534)

/-! ## § 366: Zuspruch und Verweisung -/

/-- Das Ergebnis der Entscheidung über einen Anspruch in Cent: der zuerkannte Teil, der auf den Zivilrechtsweg verwiesene Rest und der Teil, über den das Modell nichts entscheidet, solange die Wertung der Beweisaufnahme (§ 366 Abs 2 Satz 2) offen ist (`offen`: dann ist unentschieden, ob dieser Teil
    zuerkannt oder verwiesen wird; sonst 0). -/
structure Zuspruch where
  zuerkannt : Nat
  verwiesen : Nat
  offen : Nat
  deriving DecidableEq, Repr

/-- § 366 Abs 1, Abs 2 Satz 1 und Satz 2 (mit RS0101311) und § 369 Abs 1: Wird der Angeklagte freigesprochen, ist der Privatbeteiligte mit seinen Ansprüchen auf den Zivilrechtsweg zu verweisen (Abs 1: alles wird verwiesen). Wird er
    verurteilt, ist im Urteil über die privatrechtlichen Ansprüche zu entscheiden (Abs 2 Satz 1); das Strafgericht darf nur dann über privatrechtliche Ansprüche absprechen, wenn es den Angeklagten gleichzeitig wegen der Straftat verurteilt, aus der die
    Ansprüche abgeleitet werden (RS0101311). Bieten die Ergebnisse keine ausreichende Grundlage für eine auch nur teilweise Beurteilung, ist der Privatbeteiligte auf den Zivilrechtsweg zu verweisen, es sei denn, dass die erforderlichen Entscheidungsgrundlagen durch eine die Entscheidung in
    der Schuld- und Straffrage nicht erheblich verzögernde Beweisaufnahme ermittelt werden können (Abs 2 Satz 2). Ist nur ein Teil beurteilbar (die Grundlage ist der zuverlässig bestimmbare Betrag nach § 369 Abs 1, die Grundlage nach der Beweisaufnahme der Betrag, der mit ihr zuverlässig bestimmbar wird), wird dieser Teil zuerkannt und der Rest verwiesen. Ob die Beweisaufnahme die Entscheidung
    in der Schuld- und Straffrage nicht erheblich verzögert, ist eine Wertung des Gerichts (Eingabe): `ja` zählt die Grundlage nach der Beweisaufnahme mit; `nein` nur die Grundlage ohne sie; bei `offen` wird nur der sicher beurteilbare Teil (Grundlage ohne Beweisaufnahme) zuerkannt, der Unterschied zur Grundlage nach der Beweisaufnahme bleibt als `offen`
    (Feld `Zuspruch.offen`), der Rest wird verwiesen. Der Zuspruch übersteigt nie den begehrten Betrag, und zuerkannt, verwiesen und offen ergeben zusammen den begehrten Betrag.
    * @key p366/abs1
    * @key p366/abs2/satz1
    * @key p366/abs2/satz2 -/
def zuspruch (verurteilt : Bool) (begehrt grundlage grundlageNachBeweisaufnahme : Nat) (beweisaufnahmeOhneErheblicheVerzoegerung : Wertung) : Zuspruch :=
  let sicher := if verurteilt then min begehrt grundlage else 0
  let moeglich := if verurteilt then min begehrt (max grundlage grundlageNachBeweisaufnahme) else 0
  match beweisaufnahmeOhneErheblicheVerzoegerung with
  | .ja => ⟨moeglich, begehrt - moeglich, 0⟩
  | .nein => ⟨sicher, begehrt - sicher, 0⟩
  | .offen => ⟨sicher, begehrt - moeglich, moeglich - sicher⟩

/-- § 369 Abs 1: Wenn der dem Opfer entzogene Gegenstand oder Vermögenswert nicht mehr zurückgestellt werden kann, sowie in allen Fällen, in denen es sich um den Ersatz eines erlittenen Schadens oder entgangenen Gewinnes oder um Tilgung einer
    verursachten Beleidigung handelt (§ 1323 ABGB), ist im Strafurteil die Schadloshaltung oder Genugtuung zuzuerkennen, wenn sowohl ihr Betrag als auch die Person, der sie gebührt, mit Zuverlässigkeit bestimmt werden kann. Ist der Anspruch ein Ersatz- oder
    Genugtuungsanspruch (oder ein nicht mehr rückstellbarer Gegenstand) und sind Betrag und Person zuverlässig bestimmbar (Wertungen), `besteht` die Pflicht; sonst sagt der Absatz nichts (`nichtGeregelt`); `offen` bleibt `offen`. Ist der Gegenstand noch rückstellbar, gilt
    § 367 (`nichtGeregelt`).
    * @key p369/abs1 -/
def zuerkennungPflicht (ersatzOderGenugtuungOderNichtMehrRueckstellbar : Bool) (betragZuverlaessigBestimmbar personZuverlaessigBestimmbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool ersatzOderGenugtuungOderNichtMehrRueckstellbar) (Wertung.und betragZuverlaessigBestimmbar personZuverlaessigBestimmbar))

/-- § 369 Abs 2: Liegen hinreichende Gründe für die Annahme vor, dass das Opfer seinen Schaden zu hoch angebe, so kann ihn das Gericht nach Erwägung aller Umstände, allenfalls nach vorgenommener Schätzung durch Sachverständige, ermäßigen:
    Liegen sie vor (Wertung), `besteht` die Befugnis; sonst sagt der Absatz nichts (`nichtGeregelt`); `offen` bleibt `offen`. Der ermäßigte Betrag ist nicht höher als der angegebene (`ermaessigterBetrag`).
    * @key p369/abs2 -/
def ermaessigungBefugt (hinreichendeGruendeFuerUeberhoehteAngabe : Wertung) : Ausgang := vonWertungHinreichend hinreichendeGruendeFuerUeberhoehteAngabe

/-- Der Betrag nach der Ermäßigung (§ 369 Abs 2): nie höher als der angegebene Betrag; nach der Ermäßigung ist es das Maß des Gerichts, höchstens der angegebene Betrag. -/
def ermaessigterBetrag (angegeben festgesetzt : Nat) : Nat := min angegeben festgesetzt

/-- Wogegen die Berufung gerichtet ist (§ 366 Abs 1 und Abs 3). -/
inductive Verweisung366 where
  | beiFreispruchNachAbs1
  | trotzVerurteilungNachAbs3
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 366 Abs 3 (Wertung): Der Privatbeteiligte wurde trotz Verurteilung auf den Zivilrechtsweg verwiesen und über den Anspruch hätte bereits nach Abs 2 entschieden werden können (Eingabe). -/
def voraussetzungenAbs3 (trotzVerurteilungVerwiesen : Bool) (haetteNachAbs2EntschiedenWerdenKoennen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool trotzVerurteilungVerwiesen) haetteNachAbs2EntschiedenWerdenKoennen

/-- § 366 Abs 3 und RS0101316 (Brücke zu `RechtsmittelBerechtigte.berufungGegenVerweisung`): Wird der Privatbeteiligte trotz Verurteilung auf den Zivilrechtsweg verwiesen, steht ihm, seinem Nachlass und seinen Erben die Berufung aus dem Grund zu, dass über den
    Anspruch bereits nach Abs 2 hätte entschieden werden können; gegen eine Verweisung bei Freispruch (Abs 1) ist eine Berufung unzulässig (`ausgeschlossen`). Für die Berufung gegen die Verweisung trotz Verurteilung gilt das Ergebnis des Moduls der Rechtsmittelberechtigten mit der Wertung
    der Voraussetzungen des Abs 3.
    * @key p366/abs3 -/
def berufungGegenVerweisungNach366 (v : Verweisung366) (b : Rechtsmittelwerber) (haetteNachAbs2EntschiedenWerdenKoennen : Wertung) : Ausgang :=
  match v with
  | .beiFreispruchNachAbs1 => .ausgeschlossen
  | .trotzVerurteilungNachAbs3 => berufungGegenVerweisung b (voraussetzungenAbs3 true haetteNachAbs2EntschiedenWerdenKoennen)

/-- Rechtsprechung (RS0101303, RS0100510) zu § 366: Gibt der Oberste Gerichtshof der Nichtigkeitsbeschwerde des Angeklagten dahin Folge, dass er das Urteil aufhebt und die Erneuerung des Verfahrens anordnet, so hat er auch den allfälligen Ausspruch über die Verweisung des
    Privatbeteiligten auf den Zivilrechtsweg aufzuheben (`besteht`). Von einer Aufhebung des Schuldspruchs aufgrund einer nur zugunsten des Angeklagten ergriffenen Nichtigkeitsbeschwerde bleibt aber eine im Hinblick auf das Verschlechterungsverbot nicht mehr behebbare Verweisung unberührt
    (`ausgeschlossen`; die Sperre schlägt die Pflicht). Sonst sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 366. -/
def verweisungMitaufzuheben (urteilAufgehobenUndErneuerungAngeordnet nurZugunstenErgriffen : Bool) (verweisungNochBehebbar : Wertung) : Ausgang :=
  geltendmachungMoeglich (if nurZugunstenErgriffen then vonWertungVerbot (Wertung.nicht verweisungNochBehebbar) else .nichtGeregelt) (hinreichend urteilAufgehobenUndErneuerungAngeordnet)

/-- Rechtsprechung (RS0126603) zu § 366: Eine Beschwerde gegen die Entscheidung über die Zulassung eines Privatbeteiligten betrifft der Sache nach einen Teil des Ersturteils, nämlich die Verweisung; nach der Fällung des Urteils kann die Bekämpfung der Legitimation nur mehr
    mit den gegen Urteile vorgesehenen Rechtsmitteln erfolgen: Nach dem Urteil ist die Beschwerde `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 366. -/
def beschwerdeGegenZulassung (urteilGefaellt : Bool) : Ausgang := if urteilGefaellt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0127126, RS0127125) zu § 366: Bei Insolvenzforderungen (vor der Eröffnung des Insolvenzverfahrens gegen den Schädiger entstanden) scheidet die Geltendmachung im Adhäsionsverfahren stets aus; ein Leistungstitel oder ein
    Feststellungsurteil kommt dort nicht in Betracht; ein Anschluss als Privatbeteiligter kommt nur bei Forderungen in Betracht, die von den Wirkungen des Insolvenzverfahrens überhaupt nicht betroffen sind: Bei einer Insolvenzforderung ist das Adhäsionsverfahren `ausgeschlossen`;
    sonst sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 366. -/
def adhaesionsverfahrenMoeglich (insolvenzforderungVorEroeffnungEntstanden : Bool) : Ausgang := if insolvenzforderungVorEroeffnungEntstanden then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0050048) zu §§ 366 und 369: Dem Privatbeteiligten ist es verwehrt, vom Strafgericht den Zuspruch von Ansprüchen zu begehren, die ihm nach dem Amtshaftungsgesetz lediglich gegen den Rechtsträger zustehen, dessen Organ der Angeklagte war; er ist unter sinngemäßer
    Anwendung des § 366 Abs 2 mit diesen Ansprüchen auf den Zivilrechtsweg zu verweisen: Der Zuspruch gegen den Angeklagten ist `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 366. -/
def anspruchNurGegenRechtstraegerNachAHG (nurGegenRechtstraeger : Bool) : Ausgang := if nurGegenRechtstraeger then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0129916) zu § 366 und § 369: Der Zuspruch an den Privatbeteiligten hindert die gleichzeitige Anordnung des Verfalls nicht (`ausgeschlossen`: kein Hindernis); der Ausschluss des Verfalls beschränkt sich auf die Fälle, in denen der Betroffene zivilrechtliche Ansprüche aus der Tat befriedigt oder für sie
    Sicherheit geleistet hat (dort regelt § 20a Abs 2 Z 2 StGB, `nichtGeregelt`). Ohne Zuspruch sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 366. -/
def zuspruchHindertVerfall (zuspruchAnPrivatbeteiligten befriedigtOderSicherheitGeleistet : Bool) : Ausgang :=
  if befriedigtOderSicherheitGeleistet then .nichtGeregelt else if zuspruchAnPrivatbeteiligten then .ausgeschlossen else .nichtGeregelt

/-- Der Gegenstand des Verschlechterungsverbots (RS0100493). -/
inductive Gegenstand369 where
  | strafuebel
  | adhaesionserkenntnis
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100493) zu § 369: Das Verbot der reformatio in peius erstreckt sich nur auf das Strafübel und nicht auch auf das Adhäsionserkenntnis: Es gilt für das Strafübel (`besteht`), für das Adhäsionserkenntnis ist es `ausgeschlossen`.
    * Rechtsprechung zu § 369. -/
def verschlechterungsverbotGiltFuer (g : Gegenstand369) : Ausgang :=
  match g with
  | .strafuebel => .besteht
  | .adhaesionserkenntnis => .ausgeschlossen

/-- Rechtsprechung (RS0095973, RS0130256, RS0096819) zu §§ 369 und 371: Privatbeteiligter kann nur sein, wer Opfer ist (notwendige Bedingung: ist er es nicht, `ausgeschlossen`); der Verletzte kann Privatbeteiligter werden, wenn er in der Lage ist, gegen den Täter irgendeinen aus der strafbaren
    Tat hervorgegangenen privatrechtlichen Anspruch zu stellen, nicht nur wegen des tatbestandsrelevanten Schadens (hinreichend: `besteht`). Hat der Privatbeteiligte bereits bei der Einleitung des Strafverfahrens einen Exekutionstitel für einen Betrag, der die im Strafverfahren erfasste Schadenssumme
    übersteigt, war er nicht zuzulassen (`ausgeschlossen`, Sperre). Sonst sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 369. -/
def privatbeteiligungMoeglich (istOpfer anspruchAusDerTat : Wertung) (exekutionstitelUeberHoehereSummeVorEinleitung : Bool) : Ausgang :=
  geltendmachungMoeglich
    (sperrenVerbinden (vonWertungNotwendig istOpfer) (if exekutionstitelUeberHoehereSummeVorEinleitung then .ausgeschlossen else .nichtGeregelt))
    (vonWertungHinreichend anspruchAusDerTat)

/-- Rechtsprechung (RS0101240) zu § 369: Bei einem Privatbeteiligtenzuspruch an eine bereits eingeantwortete Verlassenschaft ist die Parteibezeichnung amtswegig richtigzustellen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 369. -/
def parteibezeichnungRichtigzustellen (zuspruchAnEingeantworteteVerlassenschaft : Bool) : Ausgang := hinreichend zuspruchAnEingeantworteteVerlassenschaft

/-- Rechtsprechung (RS0099989) zu § 369: Berufungsgründe nach § 295 Abs 1 zweiter Satz, die die Privatbeteiligtenansprüche betreffen, werden nicht amtswegig berücksichtigt (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 369. -/
def amtswegigeBeruecksichtigung (betrifftPrivatbeteiligtenansprueche : Bool) : Ausgang := if betrifftPrivatbeteiligtenansprueche then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100401) zu § 365 (heute § 366): Der auf einer unrichtigen Anwendung des Gesetzes beruhende Ausspruch über die privatrechtlichen Ansprüche kann aufgehoben werden (`besteht` die Befugnis); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 365. -/
def ausspruchAufhebbar (beruhtAufUnrichtigerAnwendungDesGesetzes : Bool) : Ausgang := hinreichend beruhtAufUnrichtigerAnwendungDesGesetzes

/-! ## § 371: Ungültigkeit von Rechtsgeschäften, Ehenichtigkeit -/

/-- § 371 Abs 1: Ergibt sich aus der Schuld des Angeklagten die gänzliche oder teilweise Ungültigkeit eines mit ihm eingegangenen Rechtsgeschäfts oder eines Rechtsverhältnisses, so ist im Strafurteil auch hierüber und über die daraus entspringenden Rechtsfolgen zu erkennen:
    Ergibt sie sich (Wertung), `besteht` die Pflicht; sonst sagt der Absatz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p371/abs1 -/
def ungueltigkeitImStrafurteil (ergibtSichAusDerSchuld : Wertung) : Ausgang := vonWertungHinreichend ergibtSichAusDerSchuld

/-- Das Gericht des § 371 Abs 2. -/
inductive Gericht371 where
  | strafgericht
  | zivilgericht
  deriving DecidableEq, Repr

/-- Die Art der Beurteilung der Ehenichtigkeit (§ 371 Abs 2). -/
inductive Beurteilung371 where
  | rechtswirksamerAusspruch
  | alsVorfrage
  deriving DecidableEq, Repr

/-- § 371 Abs 2 Satz 1 und 2: Der rechtswirksame Ausspruch, dass eine Ehe nichtig sei, bleibt stets dem Zivilgericht vorbehalten (für das Zivilgericht `besteht`, für das Strafgericht `ausgeschlossen`); das Strafgericht kann die Nichtigkeit einer Ehe nur als Vorfrage beurteilen (§§ 15 und 69 Abs 1):
    als Vorfrage `besteht` es für das Strafgericht; als Vorfrage des Zivilgerichts sagt der Satz nichts (`nichtGeregelt`).
    * @key p371/abs2/satz1
    * @key p371/abs2/satz2 -/
def ehenichtigkeit (g : Gericht371) (b : Beurteilung371) : Ausgang :=
  match b, g with
  | .rechtswirksamerAusspruch, .zivilgericht => .besteht
  | .rechtswirksamerAusspruch, .strafgericht => .ausgeschlossen
  | .alsVorfrage, .strafgericht => .besteht
  | .alsVorfrage, .zivilgericht => .nichtGeregelt

/-! ## §§ 372 bis 374: Zivilrechtsweg, Rechtskraft, Änderung -/

/-- Welcher Teil des Anspruchs (§ 372, RS0031015, RS0041364). -/
inductive Teil372 where
  | zuerkannterTeil
  | darueberHinausgehenderTeil
  deriving DecidableEq, Repr

/-- § 372 und RS0031015, RS0041364: Dem Privatbeteiligten steht es frei, den Zivilrechtsweg zu betreten, wenn er sich mit der vom Strafgericht zuerkannten Entschädigung nicht begnügen will. Der Entscheidung im Adhäsionsverfahren kommt nur insoweit Rechtskraftwirkung zu, als dem
    geltend gemachten Anspruch stattgegeben wird; die Entscheidung begründet das Prozesshindernis der rechtskräftigen Sache. Für den zuerkannten Teil ist eine neue Klage `ausgeschlossen`; für einen darüber hinausgehenden Teil `besteht` der Zivilrechtsweg, wenn sich der Privatbeteiligte nicht begnügt (auch
    ein weiterer Betrag aus demselben Titel, nicht bloß wegen des Teilbetrags im Adhäsionsverfahren), sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p372/t1 -/
def zivilklageNachAdhaesionserkenntnis (t : Teil372) (begnuegtSichNicht : Bool) : Ausgang :=
  match t with
  | .zuerkannterTeil => .ausgeschlossen
  | .darueberHinausgehenderTeil => hinreichend begnuegtSichNicht

/-- § 373: Ist das über die privatrechtlichen Ansprüche ergangene strafgerichtliche Erkenntnis in Rechtskraft erwachsen, so ist jeder Beteiligte berechtigt, vom Gericht, das in erster Instanz erkannt hat, die Anmerkung der Rechtskräftigkeit auf dem Urteil zu begehren; ein solches Erkenntnis hat dann die Wirkung, dass um seine Exekution
    unmittelbar beim Zivilgericht angesucht werden kann. Ist es rechtskräftig und begehrt ein Beteiligter es bei dem Gericht erster Instanz, `besteht` die Befugnis; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p373/t1 -/
def anmerkungDerRechtskraft (rechtskraeftig beteiligter beimGerichtErsterInstanz : Bool) : Ausgang := hinreichend (rechtskraeftig && beteiligter && beimGerichtErsterInstanz)

/-- Die Exekution unmittelbar beim Zivilgericht (§ 373 zweiter Teil): Ist die Rechtskraft auf dem Urteil angemerkt, kann um die Exekution unmittelbar beim Zivilgericht angesucht werden (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p373/t1 -/
def exekutionUnmittelbar (rechtskraftAngemerkt : Bool) : Ausgang := hinreichend rechtskraftAngemerkt

/-- Rechtsprechung (RS0000162) zu § 373: Die Aufhebung einer Beschlagnahme durch das Strafgericht schafft als Maßnahme des öffentlichen Rechts keinen Titel über privatrechtliche Ansprüche und stellt daher kein Erkenntnis im Sinn des § 1 Z 8 EO dar: Ein Exekutionstitel aus der Aufhebung ist `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 373. -/
def titelAusAufhebungDerBeschlagnahme (aufhebungDerBeschlagnahme : Bool) : Ausgang := if aufhebungDerBeschlagnahme then .ausgeschlossen else .nichtGeregelt

/-- § 374: Um Änderung des rechtskräftigen strafgerichtlichen Ausspruchs über privatrechtliche Ansprüche wegen neu aufgefundener Beweismittel sowie um Aufhebung seiner Vollstreckung wegen eines nachgefolgten Tatumstands kann außer dem Fall einer aus anderen Gründen stattfindenden Wiederaufnahme des Strafverfahrens vom Verurteilten und
    dessen Rechtsnachfolgern nur vor dem Zivilrichter angesucht werden. Vor dem Zivilrichter `besteht` die Möglichkeit für den Verurteilten und seine Rechtsnachfolger; vor dem Strafgericht ist sie für den Verurteilten und seine Rechtsnachfolger `ausgeschlossen`, außer bei einer aus anderen Gründen stattfindenden Wiederaufnahme (dann `nichtGeregelt`). Für andere Antragsteller beschränkt der Text nichts
    (`nichtGeregelt`, kein Umkehrschluss).
    * @key p374/t1 -/
def aenderungAnsuchenVor (g : Gericht371) (verurteilterOderRechtsnachfolger wiederaufnahmeAusAnderenGruenden : Bool) : Ausgang :=
  match g with
  | .zivilgericht => hinreichend verurteilterOderRechtsnachfolger
  | .strafgericht => if verurteilterOderRechtsnachfolger && !wiederaufnahmeAusAnderenGruenden then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0001896, RS0101271) zu § 374: Dem Verurteilten stehen die Wiederaufnahmsklage nach den §§ 530 ff ZPO und die Oppositionsklage nach § 35 EO zu; die Frist des § 534 Abs 2 Z 4 ZPO ist zu beachten (Beginn und Ende nach `Wiederaufnahmsklage532.klagefristEnde534` mit dem Anfang der Z 4: der Tag, an dem die Partei imstande war, und die Zustellung der Entscheidung des Vorprozesses).
    * Rechtsprechung zu § 374. -/
def klagefristNach374 (k : Fristkalender) (l : Lesart534) (imstande zustellungDerEntscheidungDesVorprozesses : Tag) : Tag :=
  klagefristEnde534 k l (Anfang534.z4NeueUmstaende imstande zustellungDerEntscheidungDesVorprozesses)

/-! ## Sätze -/

/-- Der Zuspruch geht nie über den begehrten Betrag, für jede Grundlage und jede Beweisaufnahme. -/
theorem zuspruch_nie_ueber_begehrt (v : Bool) (b g g' : Nat) (e : Wertung) : (zuspruch v b g g' e).zuerkannt ≤ b := by
  cases v <;> cases e <;> simp [zuspruch] <;> omega

/-- Zuerkanntes, Verwiesenes und Offenes ergeben genau den begehrten Betrag (nichts geht verloren). -/
theorem zuspruch_vollstaendig (v : Bool) (b g g' : Nat) (e : Wertung) : (zuspruch v b g g' e).zuerkannt + (zuspruch v b g g' e).verwiesen + (zuspruch v b g g' e).offen = b := by
  cases v <;> cases e <;> simp [zuspruch] <;> omega

/-- Ist die Wertung der Beweisaufnahme entschieden (`ja` oder `nein`), bleibt nichts offen. -/
theorem zuspruch_entschieden_nichts_offen (v : Bool) (b g g' : Nat) (e : Wertung) (h : e ≠ .offen) : (zuspruch v b g g' e).offen = 0 := by
  cases v <;> cases e <;> simp_all [zuspruch]

/-- Bei offener Wertung wird nie mehr zuerkannt als bei `nein` und nie weniger als bei `ja` (der sicher beurteilbare Teil liegt zwischen beiden Entscheidungen). -/
theorem zuspruch_offen_zwischen (v : Bool) (b g g' : Nat) :
    (zuspruch v b g g' .offen).zuerkannt = (zuspruch v b g g' .nein).zuerkannt ∧
    (zuspruch v b g g' .offen).zuerkannt + (zuspruch v b g g' .offen).offen = (zuspruch v b g g' .ja).zuerkannt := by
  cases v <;> simp [zuspruch] <;> omega

/-- Bei Freispruch wird nichts zuerkannt: Alles wird auf den Zivilrechtsweg verwiesen. -/
theorem freispruch_alles_verwiesen (b g g' : Nat) (e : Wertung) : zuspruch false b g g' e = ⟨0, b, 0⟩ := by
  cases e <;> simp [zuspruch]

/-- Der ermäßigte Betrag ist nie höher als der angegebene. -/
theorem ermaessigung_nie_hoeher (a f : Nat) : ermaessigterBetrag a f ≤ a := by
  unfold ermaessigterBetrag; omega

/-- § 374: Vor dem Strafgericht ist das Ansuchen nur für den Verurteilten und seine Rechtsnachfolger ausgeschlossen: Für jeden anderen Antragsteller (und jede Eingabe zur Wiederaufnahme) sagt der Text nichts (`nichtGeregelt`), und `ausgeschlossen` folgt nur bei einem Verurteilten oder Rechtsnachfolger. -/
theorem aenderung_374_strafgericht_nur_verurteilter (w : Bool) :
    aenderungAnsuchenVor .strafgericht false w = .nichtGeregelt ∧
    (aenderungAnsuchenVor .strafgericht true w = .ausgeschlossen → w = false) := by
  cases w <;> simp [aenderungAnsuchenVor]

/-- Brücke zu `RechtsmittelBerechtigte.berufungGegenVerweisung`: Der Privatbeteiligte und seine Erben haben die Berufung genau dann, wenn die Voraussetzungen des § 366 Abs 3 erfüllt sind (für jede Wertung entscheidet `vonWertungAusloesend`). -/
theorem berufung_gegen_verweisung_bruecke (w : Wertung) :
    berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .privatbeteiligter w = vonWertungAusloesend w ∧
    berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .erbenDesPrivatbeteiligten w = vonWertungAusloesend w := by
  constructor <;> cases w <;> decide

/-- Gegen die Verweisung bei Freispruch ist die Berufung für jeden Berufungswerber und jede Wertung ausgeschlossen. -/
theorem keine_berufung_bei_freispruch (b : Rechtsmittelwerber) (w : Wertung) : berufungGegenVerweisungNach366 .beiFreispruchNachAbs1 b w = .ausgeschlossen := by
  rfl

/-- Beispiele zum Zuspruch (Beträge in Cent): Verurteilung, begehrt 100 000, Grundlage 60 000: Zuspruch 60 000, Rest 40 000 verwiesen; Grundlage höher als begehrt: Zuspruch nur der begehrte Betrag; ohne Grundlage alles verwiesen; mit Beweisaufnahme
    ohne erhebliche Verzögerung erhöht sich die Grundlage, sonst nicht, und bei offener Wertung bleibt der Unterschied offen; bei Freispruch alles verwiesen; die Pflicht zur Zuerkennung nach § 369 Abs 1; die Ermäßigung. -/
theorem zuspruch_beispiele :
    zuspruch true 100000 60000 0 .nein = ⟨60000, 40000, 0⟩ ∧ zuspruch true 100000 150000 0 .nein = ⟨100000, 0, 0⟩ ∧ zuspruch true 100000 0 0 .nein = ⟨0, 100000, 0⟩ ∧
    zuspruch true 100000 0 80000 .ja = ⟨80000, 20000, 0⟩ ∧ zuspruch true 100000 0 80000 .nein = ⟨0, 100000, 0⟩ ∧ zuspruch true 100000 60000 80000 .ja = ⟨80000, 20000, 0⟩ ∧
    zuspruch true 100000 60000 80000 .offen = ⟨60000, 20000, 20000⟩ ∧ zuspruch true 100000 0 80000 .offen = ⟨0, 20000, 80000⟩ ∧ zuspruch true 100000 60000 0 .offen = ⟨60000, 40000, 0⟩ ∧
    zuspruch false 100000 60000 80000 .offen = ⟨0, 100000, 0⟩ ∧ zuspruch false 100000 60000 0 .nein = ⟨0, 100000, 0⟩ ∧
    zuerkennungPflicht true .ja .ja = .besteht ∧ zuerkennungPflicht true .nein .ja = .nichtGeregelt ∧ zuerkennungPflicht true .ja .nein = .nichtGeregelt ∧
    zuerkennungPflicht false .ja .ja = .nichtGeregelt ∧ zuerkennungPflicht true .offen .ja = .offen ∧
    ermaessigungBefugt .ja = .besteht ∧ ermaessigungBefugt .nein = .nichtGeregelt ∧ ermaessigungBefugt .offen = .offen ∧
    ermaessigterBetrag 100000 80000 = 80000 ∧ ermaessigterBetrag 100000 120000 = 100000 := by
  decide

/-- Beispiele zur Verweisung und zu den Rechtssätzen: keine Berufung bei Freispruch, die Berufung des Privatbeteiligten und der Erben bei Verweisung trotz Verurteilung (nach der Wertung), des Staatsanwalts nicht; die Aufhebung der Verweisung bei Erneuerung, nicht bei nur zugunsten ergriffener Beschwerde und nicht mehr behebbarer Verweisung;
    die Beschwerde gegen die Zulassung; Insolvenzforderung; Anspruch gegen den Rechtsträger; Verfall neben Zuspruch; Verschlechterungsverbot; die Privatbeteiligung; Parteibezeichnung; Berufungsgründe; Aufhebung; § 371; Ehenichtigkeit. -/
theorem verweisung_366_beispiele :
    berufungGegenVerweisungNach366 .beiFreispruchNachAbs1 .privatbeteiligter .ja = .ausgeschlossen ∧
    berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .privatbeteiligter .ja = .besteht ∧ berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .erbenDesPrivatbeteiligten .ja = .besteht ∧
    berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .privatbeteiligter .nein = .ausgeschlossen ∧ berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .privatbeteiligter .offen = .offen ∧
    berufungGegenVerweisungNach366 .trotzVerurteilungNachAbs3 .staatsanwaltschaft .ja = .nichtGeregelt ∧
    verweisungMitaufzuheben true false .offen = .besteht ∧ verweisungMitaufzuheben true true .ja = .besteht ∧ verweisungMitaufzuheben true true .nein = .ausgeschlossen ∧
    verweisungMitaufzuheben false false .ja = .nichtGeregelt ∧ verweisungMitaufzuheben true true .offen = .offen ∧
    beschwerdeGegenZulassung true = .ausgeschlossen ∧ beschwerdeGegenZulassung false = .nichtGeregelt ∧
    adhaesionsverfahrenMoeglich true = .ausgeschlossen ∧ adhaesionsverfahrenMoeglich false = .nichtGeregelt ∧
    anspruchNurGegenRechtstraegerNachAHG true = .ausgeschlossen ∧ anspruchNurGegenRechtstraegerNachAHG false = .nichtGeregelt ∧
    zuspruchHindertVerfall true false = .ausgeschlossen ∧ zuspruchHindertVerfall true true = .nichtGeregelt ∧ zuspruchHindertVerfall false false = .nichtGeregelt ∧
    verschlechterungsverbotGiltFuer .strafuebel = .besteht ∧ verschlechterungsverbotGiltFuer .adhaesionserkenntnis = .ausgeschlossen ∧
    privatbeteiligungMoeglich .ja .ja false = .besteht ∧ privatbeteiligungMoeglich .nein .ja false = .ausgeschlossen ∧ privatbeteiligungMoeglich .ja .ja true = .ausgeschlossen ∧
    privatbeteiligungMoeglich .ja .nein false = .nichtGeregelt ∧ privatbeteiligungMoeglich .ja .offen false = .offen ∧
    parteibezeichnungRichtigzustellen true = .besteht ∧ parteibezeichnungRichtigzustellen false = .nichtGeregelt ∧
    amtswegigeBeruecksichtigung true = .ausgeschlossen ∧ amtswegigeBeruecksichtigung false = .nichtGeregelt ∧
    ausspruchAufhebbar true = .besteht ∧ ausspruchAufhebbar false = .nichtGeregelt ∧
    ungueltigkeitImStrafurteil .ja = .besteht ∧ ungueltigkeitImStrafurteil .nein = .nichtGeregelt ∧ ungueltigkeitImStrafurteil .offen = .offen ∧
    ehenichtigkeit .zivilgericht .rechtswirksamerAusspruch = .besteht ∧ ehenichtigkeit .strafgericht .rechtswirksamerAusspruch = .ausgeschlossen ∧
    ehenichtigkeit .strafgericht .alsVorfrage = .besteht ∧ ehenichtigkeit .zivilgericht .alsVorfrage = .nichtGeregelt := by
  decide

/-- Beispiele zur Rechtskraft und zum Zivilrechtsweg: Für den zuerkannten Teil keine neue Klage, für den darüber hinausgehenden Teil der Zivilrechtsweg, wenn der Privatbeteiligte sich nicht begnügt; die Anmerkung der Rechtskraft und die Exekution; kein Titel aus der Aufhebung der Beschlagnahme; die Änderung nur vor dem Zivilrichter (außer bei Wiederaufnahme aus
    anderen Gründen); die Klagefrist nach § 374: Der Tag, an dem die Partei imstande war, ist Donnerstag, der 10. Dezember 2026 (die Zustellung früher): 28 Tage später ist Donnerstag, der 7. Jänner 2027 (Fristende, Werktag), und nach der Lesart der Rechtsprechung (Zustellung erst Montag, der 14. Dezember 2026) Montag, der 11. Jänner 2027. -/
theorem rechtskraft_371_beispiele :
    zivilklageNachAdhaesionserkenntnis .zuerkannterTeil true = .ausgeschlossen ∧ zivilklageNachAdhaesionserkenntnis .darueberHinausgehenderTeil true = .besteht ∧
    zivilklageNachAdhaesionserkenntnis .darueberHinausgehenderTeil false = .nichtGeregelt ∧
    anmerkungDerRechtskraft true true true = .besteht ∧ anmerkungDerRechtskraft false true true = .nichtGeregelt ∧ anmerkungDerRechtskraft true false true = .nichtGeregelt ∧
    exekutionUnmittelbar true = .besteht ∧ exekutionUnmittelbar false = .nichtGeregelt ∧
    titelAusAufhebungDerBeschlagnahme true = .ausgeschlossen ∧ titelAusAufhebungDerBeschlagnahme false = .nichtGeregelt ∧
    aenderungAnsuchenVor .zivilgericht true false = .besteht ∧ aenderungAnsuchenVor .zivilgericht false false = .nichtGeregelt ∧
    aenderungAnsuchenVor .strafgericht true false = .ausgeschlossen ∧ aenderungAnsuchenVor .strafgericht true true = .nichtGeregelt ∧
    aenderungAnsuchenVor .strafgericht false false = .nichtGeregelt ∧ aenderungAnsuchenVor .strafgericht false true = .nichtGeregelt ∧
    klagefristNach374 (argKalender .offen) .wortlaut (tagNr 2026 12 10) (tagNr 2026 12 14) = tagNr 2027 1 7 ∧
    klagefristNach374 (argKalender .offen) .rechtsprechung (tagNr 2026 12 10) (tagNr 2026 12 14) = tagNr 2027 1 11 := by
  decide +kernel

end AustrianLawLean.StPO.ZuspruchPrivatrechtlicheAnsprueche
