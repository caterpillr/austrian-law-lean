import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Exekutionspaket19
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Mitwirkung27a

/-!
# Vereinfachtes Bewilligungsverfahren, Einspruch, Ausdehnung und Verfahrensgrundsätze (§§ 54b, 54c, 54d, 54e, 54f, 55 EO)

Das Modul erfasst die Voraussetzungen des vereinfachten Bewilligungsverfahrens (§ 54b Abs 1 Z 1 bis 5: Exekution wegen Geldforderungen auf das bewegliche Vermögen, Kapital bis 50 000 Euro, keine anderen Urkunden, Herkunft des Titels, keine Bescheinigung der Entziehung) und seine Regeln (Abs 2: Angaben, keine Ausfertigung, Entscheidung nur auf Grund der Angaben, Aufforderung bei Bedenken), den Einspruch des Verpflichteten mit seinen Gründen, seiner Frist und seiner Wirkung auf den Vollzug (§ 54c), den Auftrag zur Vorlage des Titels (§ 54d), die Einstellung und Einschränkung (§ 54e), die Ausdehnung auf weitere Exekutionsmittel (§ 54f) und die Verfahrensgrundsätze des § 55 (ohne mündliche Verhandlung, Form der Einvernehmung, Vertrauensperson, Beweislast, amtswegige Erhebungen). Die Exekutionsmittel rechnen über `Exekutionspaket19.Exekutionsart19` und `Exekutionspaket19.Antrag19`, die Herkunft des Titels über `Exekutionstitel1.Ort2` und `Exekutionstitel1.gleichstellung2`, die Angaben nach § 7 Abs 1 über `Bewilligung7.Bestimmtheit7`, die Urkunden nach § 7 Abs 2 über `Bewilligung7.urkundenbeweis7`, die Fristen über `Bewilligung7.rahmen7`, die Einschränkung über `Einstellung39.massnahme41`, der neuerliche Vollzug über `Vollzug16.neuerlicherVollzug16`; die Sichten über `Zustaendigkeit5b.Sicht5b`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 54b (`NOR40233572`), § 54c (`NOR40234037`), § 54d (`NOR12038088`), § 54e (`NOR40066137`), § 54f (`NOR40233608`), § 55 (`NOR40237075`).

Zitate:
* **§ 54b EO:**
  * § 54b Abs 1 Satz 1: „Das Gericht hat über einen Exekutionsantrag im vereinfachten Bewilligungsverfahren zu entscheiden, wenn“
  * § 54b Abs 1 Z 1: „der betreibende Gläubiger Exekution wegen Geldforderungen auf das bewegliche Vermögen beantragt,“
  * § 54b Abs 1 Z 2: „die hereinzubringende Forderung an Kapital 50.000 Euro nicht übersteigt; Prozesskosten oder Nebengebühren sind nur dann zu berücksichtigen, wenn sie allein Gegenstand des durchzusetzenden Anspruchs sind; bei einer Exekution wegen Forderungen auf wiederkehrende Leistungen sind nur die bereits fälligen Ansprüche maßgebend,“
  * § 54b Abs 1 Z 3: „die Vorlage anderer Urkunden als des Exekutionstitels nicht vorgeschrieben ist,“
  * § 54b Abs 1 Z 4: „sich der betreibende Gläubiger auf einen inländischen, einen diesem gleichgestellten (§ 2) oder einen rechtskräftig für vollstreckbar erklärten ausländischen Exekutionstitel stützt und“
  * § 54b Abs 1 Z 5: „der betreibende Gläubiger nicht bescheinigt hat, dass ein vorhandenes Exekutionsobjekt durch Zustellung der Exekutionsbewilligung vor Vornahme der Pfändung der Exekution entzogen würde.“
  * § 54b Abs 2 Satz 1: „Im vereinfachten Bewilligungsverfahren gilt folgendes:“
  * § 54b Abs 2 Z 1: „Der Exekutionsantrag hat die Angaben nach § 7 Abs. 1 zu enthalten; es ist auch der Tag zu nennen, an dem die Bestätigung der Vollstreckbarkeit erteilt wurde.“
  * § 54b Abs 2 Z 2: „Der betreibende Gläubiger braucht dem Exekutionsantrag keine Ausfertigung des Exekutionstitels anzuschließen.“
  * § 54b Abs 2 Z 3 Satz 1: „Das Gericht hat nur auf Grund der Angaben im Exekutionsantrag zu entscheiden.“
  * § 54b Abs 2 Z 3 Satz 2: „Bestehen auf Grund der Angaben im Exekutionsantrag oder gerichtsbekannter Tatsachen Bedenken, ob ein die Exekution deckender Exekutionstitel samt Bestätigung der Vollstreckbarkeit besteht, so hat das Gericht den betreibenden Gläubiger vor der Entscheidung aufzufordern, binnen fünf Tagen eine Ausfertigung des Exekutionstitels samt Bestätigung der Vollstreckbarkeit vorzulegen.“
* **§ 54c EO:**
  * § 54c Abs 1 Satz 1: „Gegen die im vereinfachten Bewilligungsverfahren ergangene Exekutionsbewilligung steht dem Verpflichteten der Einspruch zu.“
  * § 54c Abs 1 Satz 2: „Mit diesem kann nur geltend gemacht werden, dass ein die bewilligte Exekution deckender Exekutionstitel samt Bestätigung der Vollstreckbarkeit fehlt oder dass der Exekutionstitel nicht mit den im Exekutionsantrag enthaltenen Angaben darüber übereinstimmt.“
  * § 54c Abs 1 Satz 3: „Rechtsbehelfe und Rechtsmittel, mit denen diese Mängel innerhalb der Einspruchsfrist geltend gemacht werden, sind als Einspruch zu behandeln.“
  * § 54c Abs 2 Satz 1: „Die Einspruchsfrist beträgt 14 Tage.“
  * § 54c Abs 2 Satz 2: „Sie beginnt mit Zustellung der schriftlichen Ausfertigung des Bewilligungsbeschlusses an den Verpflichteten.“
  * § 54c Abs 3 Satz 1: „Die Erhebung des Einspruchs hemmt nicht den Vollzug der bewilligten Exekution.“
  * § 54c Abs 3 Satz 2: „Wenn über den Einspruch bis zur Vornahme von Verwertungshandlungen nicht rechtskräftig entschieden ist, hat das Exekutionsgericht von Amts wegen mit dem weiteren Vollzug bis zum Eintritt der Rechtskraft dieser Entscheidung innezuhalten.“
* **§ 54d EO:**
  * § 54d Abs 1 Satz 1: „Wenn der Verpflichtete rechtzeitig Einspruch erhebt, ist dem betreibenden Gläubiger aufzutragen, eine Ausfertigung des im Exekutionsantrag genannten Exekutionstitels samt Bestätigung der Vollstreckbarkeit binnen fünf Tagen vorzulegen.“
  * § 54d Abs 1 Satz 2: „Diese Frist beginnt mit Zustellung des Vorlageauftrags.“
  * § 54d Abs 2: „Das Exekutionsgericht kann auch auf andere Art prüfen, ob der im Exekutionsantrag genannte Exekutionstitel samt Bestätigung der Vollstreckbarkeit vorliegt.“
* **§ 54e EO:**
  * § 54e Abs 1 Satz 1: „Das Exekutionsverfahren ist unter gleichzeitiger Aufhebung aller bis dahin vollzogenen Exekutionsakte auch dann einzustellen, wenn“
  * § 54e Abs 1 Z 1: „der betreibende Gläubiger dem Vorlageauftrag nach § 54d Abs. 1 nicht rechtzeitig nachkommt oder“
  * § 54e Abs 1 Z 2: „der Exekutionstitel nicht mit sämtlichen im Exekutionsantrag enthaltenen Angaben darüber, insbesondere auch mit jenen über Zinsen, beanspruchte Nebengebühren oder Kosten, übereinstimmt.“
  * § 54e Abs 2: „Tritt der Einstellungsgrund nur hinsichtlich eines Teils der Exekution ein, so ist diese verhältnismäßig einzuschränken.“
* **§ 54f EO:**
  * § 54f Satz 1: „Auf Antrag des betreibenden Gläubigers ist während eines anhängigen Exekutionsverfahrens zur Hereinbringung einer Geldforderung die Exekution auf weitere Exekutionsmittel auf bewegliches Vermögen auszudehnen.“
  * § 54f Satz 2: „Soweit die Exekution schon bewilligt wurde, ist der Antrag als Antrag auf neuerlichen Vollzug zu verstehen.“
* **§ 55 EO:**
  * § 55 Abs 1 Satz 1: „Die gerichtlichen Entscheidungen und Verfügungen im Exekutionsverfahren ergehen, soweit in diesem Gesetz nicht etwas anderes geboten ist, ohne vorherige mündliche Verhandlung.“
  * § 55 Abs 1 Satz 2: „Eine vom Gesetz angeordnete Einvernehmung der Parteien oder sonstigen Beteiligten ist an die für mündliche Verhandlungen geltenden Vorschriften nicht gebunden.“
  * § 55 Abs 1 Satz 3: „Sie kann mündlich oder durch das Abfordern schriftlicher Äußerungen und ersterenfalls ohne gleichzeitige Anwesenheit der übrigen einzuvernehmenden Personen und ohne Aufnahme eines Protokolles geschehen; es genügt ein kurzer schriftlicher Aktenvermerk über das Ergebnis der Einvernehmung.“
  * § 55 Abs 1 Satz 4: „Ebensowenig erfordert die Einvernehmung, dass jeder der zu befragenden Personen Gelegenheit gegeben wird, sich über die von den übrigen Personen abgegebenen Erklärungen zu äußern.“
  * § 55 Abs 1 Satz 5: „Jede Partei kann verlangen, dass außer ihrem Bevollmächtigten einer Person ihres Vertrauens die Anwesenheit bei ihrer mündlichen Einvernahme gestattet werde.“
  * § 55 Abs 1 Satz 6: „Der Vertrauensperson kann die Anwesenheit untersagt werden, wenn begründete Besorgnis besteht, dass die Anwesenheit zur Störung der Einvernahme oder zur Erschwerung der Sachverhaltsfeststellung missbraucht werde.“
  * § 55 Abs 2 Satz 1: „Alle für eine beantragte richterliche Entscheidung oder Verfügung wesentlichen Umstände sind von dem Antragsteller zu beweisen.“
  * § 55 Abs 2 Satz 2: „Ausgenommen den Antrag auf Bewilligung der Exekution, kann das Gericht auch vor Beschlussfassungen, für die es das Gesetz nicht verlangt, behufs Feststellung der erheblichen Tatsachen die mündliche oder schriftliche Einvernehmung einer oder beider Parteien oder sonstiger Beteiligter anordnen und diese zur Beibringung der nötigen Urkunden und anderen Beweise auffordern.“
  * § 55 Abs 3: „Das Gericht kann jedoch die ihm nötig scheinenden Aufklärungen auch ohne Vermittlung der Parteien oder sonstigen Beteiligten einholen und zu diesem Zwecke von amtswegen alle hiezu geeigneten Erhebungen pflegen und nach Maßgabe der Vorschriften der ZPO die erforderlichen Bescheinigungen oder Beweisaufnahmen anordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 54b (12 Treffer), § 54c (15 Treffer), § 54d (5 Treffer), § 54e (13 Treffer), § 54f (3 Treffer), § 55 (46 Treffer). Zu §§ 54b, 54c, 54e und 55 sind nur die ersten zehn Treffer gelesen, die übrigen nicht (2, 5, 3 und 36); zu §§ 54d und 54f alle. VwGH/VfGH: nicht abgefragt. Zum Vergleich mit der früheren Fassung ist § 54b im RIS mit Datum 28. 2. 1997 abgefragt (`NOR12038086`). Rechtssätze im Wortlaut:
* § 54b, OGH **RS0132802** (`ECLI:AT:OGH0002:2019:RS0132802`, 3Ob100/19f; 2019-08-29): »Jedenfalls für Exekutionstitel, die der EuGVVO 2012 unterliegen, ist im Exekutionsantrag für das vereinfachte Bewilligungsverfahren nach § 54b Abs2 Z 1 EO das Datum der Bescheinigung nach Art 53 EuGVVO 2012 anzugeben.« Einordnung: Bei Titeln nach der EuGVVO 2012 tritt die Bescheinigung nach Art 53 an die Stelle der Bestätigung; im Modell ist das die Eingabe, ob eine Bestätigung vorgesehen ist (`angaben54b`).
* § 54b, OGH **RS0132803** (`ECLI:AT:OGH0002:2019:RS0132803`, 3Ob100/19f; 2019-08-29): »Sofern die Voraussetzungen des § 54b Abs 1 Z 1 bis 5 EO erfüllt sind, hat das Gericht über einen Exekutionsantrag im vereinfachten Bewilligungsverfahren zu entscheiden, also zwingend danach vorzugehen.« Einordnung: Bestätigt den Wortlaut (Pflicht, `vereinfacht54b`: `besteht`); Quelle, kein eigener Rechtsprechungssatz.
* § 54b, OGH **RS0118934** (`ECLI:AT:OGH0002:2004:RS0118934`, 3Ob265/03x; 3Ob58/17a; 2017-07-04): »Wenn im vereinfachten Bewilligungsverfahren (§ 54b EO) die geschuldete Leistung nach dem Exekutionstitel von einer Zug um Zug zu erbringenden Gegenleistung abhängt und im Exekutionsantrag auf diese Zug-um-Zug-Verpflichtung nicht hingewiesen wurde, ist die Exekution einzustellen (§ 54e Abs 1 EO); die Regeln über die Einschränkung der Exekution nach § 54e Abs 2 EO erweisen sich insoweit als unanwendbar. Auch eine Ergänzung der Exekutionsbewilligung nach einem entsprechenden Einspruch des Verpflichteten ist insoweit nicht zulässig.« Einordnung: Siehe § 54e.
* § 54b, OGH **RS0129773** (`ECLI:AT:OGH0002:2014:RS0129773`, 3Ob176/14z; 2014-10-22): »§ 8 Abs 2 EO hat eine „Aufwertung“ (und nicht eine Abwertung) im Auge. Sie ermöglicht ‑ als Ausnahme von dem in § 7 Abs 1 EO begründeten Erfordernis der bestimmten Bezeichnung der geschuldeten Geldleistung ‑ die Hereinbringung eines zusätzlichen Betrages, der infolge Aufwertung aus einer Wertsicherungsklausel geschuldet wird. Eine Negativbehauptung, dass kein über den titelmäßig geschuldeten Betrag hinausgehender Betrag betrieben wird, wird weder von § 54 EO noch von § 54b Abs 2 EO gefordert.« Einordnung: Keine Negativbehauptung nach § 54b Abs 2; `angaben54b` verlangt nur die Angaben nach § 7 Abs 1 und den Tag der Bestätigung (bestätigt den Wortlaut). § 8 Abs 2 rechnet `Bewilligung7`.
* § 54b, OGH **RS0118935** (`ECLI:AT:OGH0002:2004:RS0118935`, 3Ob265/03x; 3Ob58/08p; 2008-06-11): »In § 54e Abs 1 Z 2 EO ist als Einstellungsgrund ausdrücklich vorgesehen, dass der Gläubiger zwar einen Exekutionstitel vorlegt, der sogar die Exekution deckt, jedoch nicht mit den im Exekutionsantrag gemachten Angaben über den Exekutionstitel übereinstimmt. Es wird etwa erfasst, dass der betreibende Gläubiger ein Abweichen zwischen zugesprochener und hereinzubringender Forderung nicht aufzeigte oder die geschuldete Leistung nach dem Exekutionstitel von einer Zug um Zug zu erbringenden Gegenleistung abhängt und im Exekutionsantrag auf diese Zug-um-Zug-Verpflichtung nicht hingewiesen wurde. Dies hat "Strafcharakter", weil die Exekution berechtigt sein kann.« Einordnung: Bestätigt § 54e Abs 1 Z 2 für das nicht aufgezeigte Abweichen und die verschwiegene Zug-um-Zug-Verpflichtung (`Abweichung54e.angaben`, `Abweichung54e.zugUmZug` in `z2_54e`).
* § 54b, LG für ZRS Wien **RWZ0000094** (`ECLI:AT:LG00003:2006:RWZ0000094`, 46R211/06d; 2006-05-09; Gericht zweiter Instanz, nicht bindend): »Legt das Gericht im vereinfachten Bewilligungsverfahren seiner Entscheidung den vom Betreibenden vorgelegten Exekutionstitel zu Grunde, hat es den Exekutionsantrag schon wegen jeder Abweichung der Angaben nach § 7 Abs 1 EO vom Inhalt des Exekutionstitels - hier der Angaben über die Zinsen - abzuweisen; eine Bewilligung der Exekution im eingeschränkten Umfang unter Abweisung des Mehrbegehrens hat nicht stattzufinden.« Einordnung: Der vorgelegte Titel als Grundlage der Entscheidung (siehe Spannungen); gerechnet in `vorgelegterTitel54b`.
* § 54b, LG Eisenstadt **RES0000070** (`ECLI:AT:LG00309:2004:RES0000070`, 13R270/04k; 2004-11-08; Gericht zweiter Instanz, nicht bindend): »1. Legt der betreibende Gläubiger, obwohl über seinen Exekutionsantrag im vereinfachten Bewilligungsverfahren zu entscheiden ist, dennoch mit seinem Exekutionsantrag den Exekutionstitel vor, so kann das Gericht den vorgelegten Exekutionstitel in die Prüfung des Exekutionsantrages einbeziehen und das Ergebnis gegebenenfalls zum Anlass einer Abweisung des Exekutionsantrages nehmen. 2. Eine Formulierung in einem Scheidungsvergleich, wonach der Verpflichtete für die betreibende Partei "den Versicherungsbetrag an die Burgenländische Gebietskrankenkasse" zu zahlen hat, ist nicht ausreichend bestimmt im Sinne des § 7 EO.« Einordnung: Punkt 1 wie RWZ0000094 (siehe Spannungen; `grundlage54b`, `vorgelegterTitel54b`); Punkt 2 betrifft die Bestimmtheit nach § 7 (`Bewilligung7.bestimmt7`), nicht modelliert.
* § 54b, LG Wels **RWE0000002** (`ECLI:AT:LG00519:1998:RWE0000002`, 22R457/97f; 1998-01-21; Gericht zweiter Instanz, nicht bindend): »Die Titelangaben können weder durch Vorlage des Exekutionstitels noch durch Angabe geleisteter Teilzahlungen ersetzt werden.« Einordnung: Die Angaben nach Abs 2 Z 1 sind im Antrag zu machen (`angaben54b`); der vorgelegte Titel ersetzt sie nicht. Bestätigt den Wortlaut.
* § 54b, LG Feldkirch **RFE0000017** (`ECLI:AT:0LG0929:1997:RFE0000017`, 1R552/97b; 1997-11-28; Gericht zweiter Instanz, nicht bindend): »Im vereinfachten Bewilligungsverfahren sind Abweichungen bei der Bezeichnung der Person des aus dem Exekutionstitel Berechtigten von der betreibenden Partei im Antrag darzustellen.« Einordnung: Eine nicht dargestellte Abweichung bei der Person ist eine Abweichung der Angaben (`Abweichung54e.angaben`); bestätigt § 54e Abs 1 Z 2.
* § 54b, LG für ZRS Wien **RWZ0000023** (`ECLI:AT:LG00003:1997:RWZ0000023`, 46R269/97t; 1997-02-28; Gericht zweiter Instanz, nicht bindend): »- "Innehalten des Vollzuges" kommt nur im vereinfachten Bewilligungsverfahren in Betracht; - wird Exekution zur Hereinbringung von Unterhaltsrückstand und laufenden Unterhaltes beantragt, dann ist im ordentlichen Bewilligungsverfahren zu entscheiden, wenn die dreifache Jahresleistung zusammen mit dem Rückstand die Grenze des § 54b Z2 EO (derzeit S 100.000[…]) übersteigt.« Einordnung: Zu einer früheren Fassung (100 000 S; der Halbsatz über wiederkehrende Leistungen fehlte noch, Fassung vom 28. 2. 1997). Siehe Spannungen; gerechnet in `kapital54b` und `vereinfacht54b`. Das Innehalten nach § 54c Abs 3 setzt den Einspruch und damit das vereinfachte Verfahren voraus (`innehalten54c`).
* § 54c, OGH **RS0132804** (`ECLI:AT:OGH0002:2019:RS0132804`, 3Ob100/19f; 2019-08-29): »Die Aufzählung der Einspruchsgründe in § 54c Abs 1 zweiter Satz EO ist abschließend.« Einordnung: Bestätigt ‚nur‘ (`einspruch54c`: andere Gründe `ausgeschlossen`); Quelle.
* § 54c, OGH **RS0131560** (`ECLI:AT:OGH0002:2017:RS0131560`, 3Ob58/17a; 2017-07-04): »Bringt der Verpflichtete im Einspruch vor, dass ein die Exekution deckender Exekutionstitel nicht existiere und die Bestätigung der Vollstreckbarkeit fehle, macht er damit einen tauglichen Einspruchsgrund iSd § 54c EO geltend, wenn der Titel die begehrte Exekution zwar inhaltlich deckt, jedoch kein Exekutionstitel iSd §§ 1 f EO vorliegt, weil ihm die Vollstreckbarerklärung für Österreich fehlt.« Einordnung: Die fehlende Vollstreckbarerklärung ist ein fehlender Titel (`Grund54c.titelFehlt`); bestätigt den Wortlaut.
* § 54c, OGH **RS0125730** (`ECLI:AT:OGH0002:2010:RS0125730`, 3Ob25/10p; 2010-02-24): »Über Einspruch des Verpflichteten im vereinfachten Bewilligungsverfahren hat der Betreibende den Schiedsspruch (Exekutionstitel gemäß § 1 Z 16 EO) samt Vollstreckbarkeitsbestätigung vorzulegen.« Einordnung: Bestätigt § 54d Abs 1 für den Schiedsspruch (`pruefung54d`); Quelle.
* § 54c, OGH **RS0121802** (`ECLI:AT:OGH0002:2007:RS0121802`, 3Ob228/06k; 2007-01-31): »§ 54e EO erfasst nicht den Fall, dass die Exekution von Anfang an nicht durch einen Exekutionstitel (vollständig) gedeckt war. Daher ist ein darauf gestützter Einspruch abzuweisen.« Einordnung: Siehe Spannungen; gerechnet in `einspruchserfolg54e` mit `Grund54c.nichtGedeckt`.
* § 54c, OGH **RS0121801** (`ECLI:AT:OGH0002:2007:RS0121801`, 3Ob228/06k; 2007-01-31): »Wenn die mit einem Exekutionstitel festgesetzte Unterhaltspflicht nachträglich rechtskräftig herabgesetzt wurde, besteht aufgrund des Einspruchs des Verpflichteten nach § 54c Abs 1 EO keine gesetzliche Grundlage für eine Einstellung des Exekutionsverfahrens nach § 54e EO, weil keiner der besonderen Einstellungsgründe nach § 54e EO im vereinfachten Bewilligungsverfahren vorliegt.« Einordnung: Siehe Spannungen; gerechnet in `grund54c` und `einspruchserfolg54e` mit `Grund54c.nachtraeglicheAenderung`.
* § 54c, LG für ZRS Wien **RWZ0000054** (`ECLI:AT:LG00003:1999:RWZ0000054`, 46R447/99x; 1999-12-06; Gericht zweiter Instanz, nicht bindend): »Für den erfolgreichen Einspruch im vereinfachten Bewilligungsverfahren gebühren der verpflichteten Partei Kosten nach TP 2 RAT.« Einordnung: Kosten nach dem RATG; nicht modelliert.
* § 54c, LG Feldkirch **RFE0000048** (`ECLI:AT:LG00929:1999:RFE0000048`, 3R158/99d; 1999-05-12; Gericht zweiter Instanz, nicht bindend): »Das Exekutionsgericht ist nicht berechtigt und verpflichtet, einen verwaltungsbehördlichen Exekutionstitel auf dessen Übereinstimmung mit dem Gemeinschaftsrecht zu prüfen. Bei Anwendung innerstaatlichen Verfahrensrechts (mangels gemeinschaftsrechtlicher Vorschriften) darf nicht gegen das Diskriminierungsverbot und das Effizienzgebot verstoßen werden.« Einordnung: Kein Einspruchsgrund nach § 54c (im Modell `Grund54c.anderer`); das Unionsrecht ist nicht modelliert.
* § 54c, LG Feldkirch **RFE0000033** (`ECLI:AT:LG00929:1998:RFE0000033`, 1R428/98v; 1998-09-08; Gericht zweiter Instanz, nicht bindend): »Es bildet keinen Einspruchsgrund nach § 54c Abs 1 EO, wenn der Verpflichtete behauptet, der nach außen hin vollstreckbare (eine Bestätigung der Vollstreckbarkeit aufweisende) Exekutionstitel sei nicht rechtswirksam zugestellt worden.« Einordnung: Die Bestätigung fehlt nicht; kein Grund nach Satz 2 (`Grund54c.anderer`); bestätigt den Wortlaut.
* § 54c, LG Linz **RLI0000004** (`ECLI:AT:LG00458:1998:RLI0000004`, 11R17/98s; 1998-01-21; Gericht zweiter Instanz, nicht bindend): »Wird die Exekution nur für einen Teil der im Exekutionstitel zugesprochenen Forderung begehrt, so ist es bei sonstiger Sanktion der Einstellung (Einschränkung) der Exekution nach § 54e EO, die Strafcharakter hat, weil die Exekution berechtigt sein kann, erforderlich, dieses Abweichen aufzuzeigen.« Einordnung: Ein nicht aufgezeigter Teilbetrag ist eine Abweichung der Angaben (`Abweichung54e.angaben`); bestätigt § 54e Abs 1 Z 2.
* § 54c, LG Feldkirch **RFE0000018** (`ECLI:AT:0LG0929:1997:RFE0000018`, 1R552/97b; 1997-11-28; Gericht zweiter Instanz, nicht bindend): »Der Verpflichtete erreicht durch den Einspruch gegen die im vereinfachten Bewilligungsverfahren erlassenen Exekutionsbewilligung die Nachholung der Titelprüfung.« Einordnung: Beschreibt den Zweck von §§ 54c, 54d (`pruefung54d`); Quelle.
* § 54d, OGH **RS0125730** (`ECLI:AT:OGH0002:2010:RS0125730`, 3Ob25/10p; 2010-02-24): »Über Einspruch des Verpflichteten im vereinfachten Bewilligungsverfahren hat der Betreibende den Schiedsspruch (Exekutionstitel gemäß § 1 Z 16 EO) samt Vollstreckbarkeitsbestätigung vorzulegen.« Einordnung: Wie zu § 54c.
* § 54d, LG für ZRS Wien **RWZ0000139** (`ECLI:AT:LG00003:2009:RWZ0000139`, 46R381/09h; 2009-07-23; Gericht zweiter Instanz, nicht bindend): »Wird die Vorlage der Exekutionstitel im Original aufgetragen, reicht die Übermittlung im elektronischen Wege (als PDF-Anhang) ebensowenig aus wie die Übersendung von Kopien. Die Exekution ist gemäß § 54e Abs 1 Z 1 EO einzustellen.« Einordnung: Siehe Spannungen (Kopie statt Ausfertigung); gerechnet in `nachgekommen54e`.
* § 54d, LG Feldkirch **RFE0000027** (`ECLI:AT:0LG0929:1997:RFE0000027`, 2R354/97t; 1997-10-29; Gericht zweiter Instanz, nicht bindend): »Die Vorlage einer Fotokopie der Ausfertigung des Exekutionstitels ist ein verbesserungsfähiger Mangel.« Einordnung: Siehe Spannungen (Kopie statt Ausfertigung); gerechnet in `nachgekommen54e`.
* § 54d, LG für ZRS Graz **RGZ0000012** (`ECLI:AT:LGZ0638:1997:RGZ0000012`, 4R204/97t; 1997-05-12; Gericht zweiter Instanz, nicht bindend): »Besteht Identität zwischen der betreibenden Partei und der titelschaffenden Behörde, genügt die elektronische Vorlage des Rückstandsausweises für die Prüfung des Vorliegens des Exekutionstitels samt Bestätigung der Vollstreckbarkeit.« Einordnung: Prüfung auf andere Art nach § 54d Abs 2 (`pruefung54d` mit `Pruefart54d.andereArt`); die Form der elektronischen Vorlage ist nicht eigens modelliert.
* § 54d, LG Salzburg **RSA0000012** (`ECLI:AT:LG00569:1996:RSA0000012`, 53R308/96t; 1996-10-17; Gericht zweiter Instanz, nicht bindend): »Wenn ein im elektronischen Rechtsverkehr eingebrachter Exekutionsantrag auch alle notwendigen, formellen Angaben über den Exekutionstitel enthält (hier: vollstreckbar Rückstandsausweis), so entspricht dies bereits der Vorlage einer Ausfertigung des Exekutionstitels.« Einordnung: Wie RWZ0000047 (zu § 54e); gerechnet in `pruefung54d` mit dem im Antrag oder in der Bewilligung vollständig enthaltenen Rückstandsausweis.
* § 54e, OGH **RS0118934** (`ECLI:AT:OGH0002:2004:RS0118934`, 3Ob265/03x; 3Ob58/17a; 2017-07-04): »Wenn im vereinfachten Bewilligungsverfahren (§ 54b EO) die geschuldete Leistung nach dem Exekutionstitel von einer Zug um Zug zu erbringenden Gegenleistung abhängt und im Exekutionsantrag auf diese Zug-um-Zug-Verpflichtung nicht hingewiesen wurde, ist die Exekution einzustellen (§ 54e Abs 1 EO); die Regeln über die Einschränkung der Exekution nach § 54e Abs 2 EO erweisen sich insoweit als unanwendbar. Auch eine Ergänzung der Exekutionsbewilligung nach einem entsprechenden Einspruch des Verpflichteten ist insoweit nicht zulässig.« Einordnung: Siehe Spannungen; gerechnet in `massnahme54e` mit `Abweichung54e.zugUmZug`. Die Ergänzung der Bewilligung ist nicht modelliert.
* § 54e, LG für ZRS Graz **RGZ0000086** (`ECLI:AT:LG00638:2014:RGZ0000086`, 4R229/13w; 2014-01-24; Gericht zweiter Instanz, nicht bindend): »Wird der Exekutionstitel berichtigt, ist - zur Vermeidung einer Einstellung gemäß §54e Abs1 Z2 EO aufgrund eines entsprechenden Einspruchs des Verpflichteten – im Exekutionsantrag auf diesen Umstand im „Weiteren Vorbringen“ hinzuweisen.« Einordnung: Eine nicht erwähnte Berichtigung ist eine Abweichung der Angaben (`Abweichung54e.angaben`); bestätigt § 54e Abs 1 Z 2.
* § 54e, OGH **RS0125730** (`ECLI:AT:OGH0002:2010:RS0125730`, 3Ob25/10p; 2010-02-24): »Über Einspruch des Verpflichteten im vereinfachten Bewilligungsverfahren hat der Betreibende den Schiedsspruch (Exekutionstitel gemäß § 1 Z 16 EO) samt Vollstreckbarkeitsbestätigung vorzulegen.« Einordnung: Wie zu § 54c.
* § 54e, LG für ZRS Wien **RWZ0000139** (`ECLI:AT:LG00003:2009:RWZ0000139`, 46R381/09h; 2009-07-23; Gericht zweiter Instanz, nicht bindend): »Wird die Vorlage der Exekutionstitel im Original aufgetragen, reicht die Übermittlung im elektronischen Wege (als PDF-Anhang) ebensowenig aus wie die Übersendung von Kopien. Die Exekution ist gemäß § 54e Abs 1 Z 1 EO einzustellen.« Einordnung: Wie zu § 54d.
* § 54e, OGH **RS0121802** (`ECLI:AT:OGH0002:2007:RS0121802`, 3Ob228/06k; 2007-01-31): »§ 54e EO erfasst nicht den Fall, dass die Exekution von Anfang an nicht durch einen Exekutionstitel (vollständig) gedeckt war. Daher ist ein darauf gestützter Einspruch abzuweisen.« Einordnung: Wie zu § 54c.
* § 54e, OGH **RS0121801** (`ECLI:AT:OGH0002:2007:RS0121801`, 3Ob228/06k; 2007-01-31): »Wenn die mit einem Exekutionstitel festgesetzte Unterhaltspflicht nachträglich rechtskräftig herabgesetzt wurde, besteht aufgrund des Einspruchs des Verpflichteten nach § 54c Abs 1 EO keine gesetzliche Grundlage für eine Einstellung des Exekutionsverfahrens nach § 54e EO, weil keiner der besonderen Einstellungsgründe nach § 54e EO im vereinfachten Bewilligungsverfahren vorliegt.« Einordnung: Wie zu § 54c.
* § 54e, LG für ZRS Wien **RWZ0000094** (`ECLI:AT:LG00003:2006:RWZ0000094`, 46R211/06d; 2006-05-09; Gericht zweiter Instanz, nicht bindend): »Legt das Gericht im vereinfachten Bewilligungsverfahren seiner Entscheidung den vom Betreibenden vorgelegten Exekutionstitel zu Grunde, hat es den Exekutionsantrag schon wegen jeder Abweichung der Angaben nach § 7 Abs 1 EO vom Inhalt des Exekutionstitels - hier der Angaben über die Zinsen - abzuweisen; eine Bewilligung der Exekution im eingeschränkten Umfang unter Abweisung des Mehrbegehrens hat nicht stattzufinden.« Einordnung: Wie zu § 54b.
* § 54e, LG Eisenstadt **RES0000110** (`ECLI:AT:LG00309:2006:RES0000110`, 13R42/06h; 2006-03-16; Gericht zweiter Instanz, nicht bindend): »1. Nach der Bestimmung des § 54e Abs. 1 Z 2 EO idF der EO-Novelle 2005 ist das Exekutionsverfahren unter gleichzeitiger Aufhebung aller bis dahin vollzogenen Exekutionsakte auch dann einzustellen, wenn der Exekutionstitel nicht mit sämtlichen im Exekutionsantrag enthaltenen Angaben darüber übereinstimmt. 2. Wenn bei einem Vergleich eine Vollstreckbarkeitsbestätigung nicht erforderlich ist, so bedarf es auch im vereinfachten Bewilligungsverfahren dementsprechend keiner Angabe über das Datum einer Vollstreckbarkeitsbestätigung. Ein allenfalls falsches Datum einer dennoch erteilten Vollstreckbarkeitsbestätigung ist kein Grund, das Verfahren gemäß § 54e EO einzustellen.« Einordnung: Punkt 1 bestätigt den Wortlaut; Punkt 2 zum Datum: ohne vorgesehene Bestätigung keine Angabe (`angaben54b`, bestätigt den Wortlaut), das falsche Datum einer dennoch erteilten Bestätigung kein Einstellungsgrund (siehe Spannungen; `Abweichung54e.datumNichtErforderlicherBestaetigung` in `z2_54e`).
* § 54e, LG für ZRS Wien **RWZ0000047** (`ECLI:AT:LG00003:1999:RWZ0000047`, 46R1505/99k; 1999-09-28; Gericht zweiter Instanz, nicht bindend): »Die elektronische Übermittlung des Rückstandsausweises nach § 37 Abs 1 GSVG zugleich mit dem im elektronischen Rechtsverkehr eingebrachten Exekutionsantrag ist zulässig. Erhebt der Verpflichtete Einspruch gegen die Exekutionsbewilligung, dann ist der Betreibende nicht zur Vorlage des Exekutionstitels aufzufordern, weil in der Ausfertigung der Exekutionsbewilligung der Rückstandsausweis vollständig enthalten ist.« Einordnung: Siehe Spannungen; gerechnet in `pruefung54d`.
* § 54e, LG Linz **RLI0000005** (`ECLI:AT:LG00458:1998:RLI0000005`, 11R17/98s; 1998-01-21; Gericht zweiter Instanz, nicht bindend): »Die Exekution ist dann gemäß § 54e Abs 2 EO nur verhältnismäßig einzuschränken, wenn von mehreren der betriebenen Forderung zugrundegelegten vollstreckbaren Exekutionstiteln einer oder mehrere, nicht jedoch alle vollstreckbaren Titel, andere Angaben als der Exekutionsantrag aufzuweisen, ohne daß ein Abweichen aufgezeigt worden wäre.« Einordnung: Ein Teil der Exekution im Sinn des Abs 2: einzelne von mehreren Titeln (`Einstellung39.Umfang41.teilDesAnspruchs` in `massnahme54e`); bestätigt den Wortlaut.
* § 54f, LG für ZRS Graz **RGZ0000101** (`ECLI:AT:LG00638:2025:RGZ0000101`, 4R183/24x; 4R117/25t; 4R131/25a; 4R169/25i; 4R161/25p; 2026-01-14; Gericht zweiter Instanz, nicht bindend): »Im Fall der Ausdehnung der Exekutionsbewilligung (Fahrnisexekution) gemäß § 54f EO auf das weitere Exekutionsmittel der Forderungsexekution nach § 294 EO oder § 295 EO (wie auch im umgekehrten Fall) ist der Ausdehnungsantrag ungeachtet seiner fehlenden Nennung in TP 1 und 3 RATG nicht nach TP 2 RATG, sondern - in analoger Anwendung von TP 1 Z III lit a oder b RATG - nach TP 1 RATG zu honorieren.« Einordnung: Kosten nach dem RATG; nicht modelliert.
* § 54f, LG für ZRS Graz **RGZ0000098** (`ECLI:AT:LG00638:2023:RGZ0000098`, 4R140/23x; 4R145/23g; 4R163/23d; 4R196/23g; 4R257/23b; 2024-02-14; Gericht zweiter Instanz, nicht bindend): »1. Solange ein Exekutionsverfahren gegen den Verpflichteten zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen anhängig ist, ist eine Ausdehnung der bereits erteilten Exekutionsbewilligung auf ein weiteres Exekutionsmittel möglich. 2. Als „anhängig“ wird nach herrschender Meinung eine bewilligte und noch nicht eingestellte oder beendete Exekution verstanden. 3. Eine Forderungsexekution auf unbeschränkt pfändbare einmalige Forderungen wie Bankguthaben ist grundsätzlich mit der Zustellung der Exekutionsbewilligung an den Drittschuldner, spätestens aber mit der Ausfolgung des Erlöses an den Betreibenden beendet; beendet ist sie auch dann, wenn ein weiterer Erfolg der Forderungsexekution auszuschließen ist, etwa wenn gewiss ist, dass die zur Einziehung überwiesene gepfändete Forderung geringer als die betriebene Forderung war und sich daher nicht zur vollständigen Befriedigung des betreibenden Gläubigers eignet. 4. Ein „weiteres Exekutionsmittel“ iSd § 54f EO liegt auch dann vor, wenn dasselbe Exekutionsmittel zwar bewilligt wurde, diese Exekution aber im Zeitpunkt der Entscheidung über den Antrag nach § 54f EO bereits beendet oder eingestellt und daher nicht mehr anhängig ist. Als „weiteres Exekutionsmittel“ ist daher nicht nur ein bisher nicht bewilligtes neues, sondern auch ein nicht mehr anhängiges Exekutionsmittel anzusehen.« Einordnung: Punkte 1 und 2: was ‚anhängig‘ heißt, ist Wertung der Eingabe (`ausdehnung54f`); Punkt 3 (Beendigung der Forderungsexekution) nicht modelliert; Punkt 4 siehe Spannungen (`Stand54f.bewilligtBeendet`).
* § 54f, LG für ZRS Wien **RWZ0000228** (`ECLI:AT:LG00003:2022:RWZ0000228`, 47R248/22a; 2022-12-06; Gericht zweiter Instanz, nicht bindend): »Eine Forderungsexekution ist auch beendet, wenn die zur Einziehung überwiesene gepfändete Forderung geringer als die betriebene Forderung ist und die gepfändete Forderung durch Zahlung des Drittschuldner zur Gänze getilgt wird. Solange dies nicht feststeht, ist eine Ausdehnung der Exekution zulässig. Der betreibende Gläubiger hat ein Wahlrecht zwischen Ausdehnungsantrag und Exekutionsantrag.« Einordnung: Beendigung einer Forderungsexekution und Wahlrecht des Gläubigers; das Wahlrecht zeigt `neuerlicherVollzug54f_und_16` (Ausdehnungsantrag statt neuem Exekutionsantrag); die Beendigung nicht modelliert.
* § 55, OGH **RS0000031** (`ECLI:AT:OGH0002:1974:RS0000031`, 3Ob222/73; 3Ob70/92; 3Ob133/99a; 3Ob113/05x; 3Ob102/06f; 3Ob17/09k; 3Ob215/16p; 3Ob208/25x; 2026-01-27): »Bei der Entscheidung über den Exekutionsantrag sind grundsätzlich nur das Vorbringen des betreibenden Gläubigers und die seinem Antrag angeschlossenen Urkunden (Exekutionstitel udgl) zu berücksichtigen (§ 54 EO). Soweit der betreibende Gläubiger rechtsaufhebende oder rechtseinschränkende Tatsachen im Exekutionsantrag vorbringt, sind diese zu beachten (RZ 1937,303; 3 Ob 296,297/56, 3 Ob 260/58).« Einordnung: Grundlage der Entscheidung über den Exekutionsantrag (§ 54, Modul des Teils A); stützt die Beweislast nach § 55 Abs 2 Satz 1 (`beweis55`). Nicht eigens modelliert.
* § 55, OGH **RS0001639** (`ECLI:AT:OGH0002:1992:RS0001639`, 3Ob100/92; 8Ob139/22g; 2022-11-21): »Wird die Bewilligung der Exekution beim Titelgericht beantragt, so hat dieses das Vorliegen der Voraussetzungen für den Eintritt der Vollstreckbarkeit von Amts wegen zu prüfen. Daraus ergibt sich nicht nur die Pflicht zur Prüfung der Gesetzmäßigkeit der Zustellung, die stets von Amts wegen vorzunehmen ist, sondern auch die Pflicht zur Prüfung der Frage, ob ein bei der Zustellung unterlaufener Mangel gemäß § 7 ZustG geheilt wurde, weil das Schriftstück dem Empfänger tatsächlich zugekommen ist. Dem steht nicht entgegen, daß von der im § 55 Abs. 2 festgelegten Pflicht des Gerichtes, zur Feststellung der erheblichen Tatsachen geeignete Erhebungen durchzuführen, der Antrag auf Bewilligung der Exekution ausgenommen ist.« Einordnung: Bei der Bewilligung durch das Titelgericht ist die Vollstreckbarkeit von Amts wegen zu prüfen (siehe Spannungen; `erhebungen55`, `pflicht55`).
* § 55, OGH **RS0005577** (`ECLI:AT:OGH0002:1989:RS0005577`, 4Ob122/89; 4Ob1088/92; 6Ob644/95; 3Ob73/00g; 9ObA200/01d; 4Ob256/01b; 4Ob82/07y; 4Ob120/07m; 4Ob111/09s; 4Ob85/09t; 8Ob139/09p; 7Ob57/19m; 2019-04-24): »Gemäß § 402 Abs 2 EO sind die Einstellungsgründe des § 39 Abs 1 EO - darunter vor allem jener der Z 6 - auch im Provisorialverfahren anzuwenden; sie können daher die Aufhebung einer einstweiligen Verfügung rechtfertigen, weil § 399 EO die Aufhebungsgründe nicht taxativ aufzählt. Die Zurückziehung des Sicherungsantrages ist gemäß § 402 Abs 2, § 39 Abs 1 Z 6 EO ein weiterer Grund für die Aufhebung einer bereits erlassenen einstweiligen Verfügung. Wegen der Besonderheit des Exekutionsverfahrens und - ihm folgend - des Provisorialverfahrens unterscheidet das Gesetz aber - anders als die ZPO - nicht zwischen einer "Zurückziehung des Exekutionsbegehrens" (bzw des Sicherungsantrages) unter Anspruchsverzicht und einer solchen ohne derartigen Verzicht; der Zurückziehung des Sicherungsantrages kommt vielmehr von vornherein unbedingte Wirkung zu. Der darauf folgende Einstellungsbeschluss (Aufhebungsbeschluss) ist auch der materiellen Rechtskraft fähig.« Einordnung: Provisorialverfahren und § 39 Abs 1 Z 6; nicht § 55; nicht modelliert.
* § 55, OGH **RS0002022** (`ECLI:AT:OGH0002:1971:RS0002022`, 3Ob9/71; 3Ob90/72; 3Ob86/79; 3Ob148/80; 3Ob260/01h; 3Ob23/18f; 2018-06-27): »Nicht angemeldete Ansprüche, die weder aus dem Grundbuch (Hauptbuch) noch dem Zwangsversteigerungsakt sondern aus anderen E-Akten ersichtlich sind, sind bei der Meistbotsverteilung nicht zu berücksichtigen, zumal das Exekutionsgericht von sich aus zur Beischaffung anderer Akten nicht verpflichtet ist.« Einordnung: Keine Pflicht zur Beischaffung anderer Akten bei der Meistbotsverteilung; im Modell ist die Pflicht nach Abs 3 nur nach der Rechtsprechung und nur bei den Gründen von `pflicht55` (bestätigt, dass Abs 3 keine allgemeine Pflicht gibt). Meistbotsverteilung nicht modelliert.
* § 55, OGH **RS0000035** (`ECLI:AT:OGH0002:1965:RS0000035`, 3Ob15/65; 3Ob27/68; 3Ob103/69; 3Ob88/72; 3Ob89/72; 3Ob29/76; 3Ob65/83; 3Ob215/16p; 2017-02-22): »Es ist Aufgabe des betreibenden Gläubigers einen unmittelbar erledigungsreifen Antrag zu stellen; keine weiteren Erhebungen des Gerichtes.« Einordnung: Siehe Spannungen; gerechnet in `erhebungen55`.
* § 55, OGH **RS0000387** (`ECLI:AT:OGH0002:1976:RS0000387`, 3Ob128/76; 3Ob136/82; 3Ob80/83; 3Ob141/83; 3Ob15/84; 3Ob38/04s; 3Ob85/08h; 3Ob46/16k; 2016-04-27): »Der betreibende Gläubiger, der gegen einen Gemeinschuldner Exekution führen will, muss schon im Exekutionsantrag dartun, dass es sich bei der betriebenen Forderung um eine bevorrechtete handelt (EvBl 1965/222).« Einordnung: Anwendung der Beweislast nach Abs 2 Satz 1 (`beweis55`); das Insolvenzrecht ist nicht modelliert.
* § 55, OGH **RS0130204** (`ECLI:AT:OGH0002:2015:RS0130204`, 7Ob104/15t; 2015-07-29): »Es ist gemäß § 10 Abs 1 Satz 2 RStDG zulässig, dass ein Richteramtsanwärter die Einvernahme von Parteien des Sicherungsverfahrens ohne Anwesenheit nur "unter Aufsicht" des Richters vornimmt. Eine solche Aufnahme von Bescheinigungsmitteln ist allerdings keine unmittelbare Beweisaufnahme durch den den Sicherungsantrag entscheidenden Richter.« Einordnung: Wer die Einvernahme vornimmt (RStDG); nicht modelliert.
* § 55, OGH **RS0016150** (`ECLI:AT:OGH0002:1994:RS0016150`, 3Ob30/94; 3Ob42/95; 3Ob93/95 (3Ob1094/95,3Ob1095/95); 4Ob2087/96g; 3Ob28/99k; 3Ob30/05s; 3Ob101/08m; 2008-09-03): »Eine verfassungskonforme Auslegung des § 55 Abs 3 EO gebietet es, die dort normierte Befugnis des Gerichtes zur bindenden Verpflichtung zu machen, wenn nach der Lage des Falles eine verlässliche Klärung die Stellungnahme des Antragsgegners erfordert.« Einordnung: Siehe Spannungen; gerechnet in `pflicht55`.
* § 55, OGH **RS0002099** (`ECLI:AT:OGH0002:1984:RS0002099`, 3Ob56/84; 3Ob30/00h; 3Ob101/08m; 2008-09-03): »Die Einvernehmung der Parteien oder sonstigen Beteiligten vor der Beschlussfassung über die Beschwerde ist in der EO nicht angeordnet, sodass die Unterlassung einer solchen Einvernehmung die Entscheidung nicht im Sinn des § 477 Abs 1 Z 4 ZPO nichtig macht. Die Befugnis des § 55 EO wird aber zur Verpflichtung, wenn es um die Klärung auch von Amts wegen zu berücksichtigender Tatsachen geht.« Einordnung: Siehe Spannungen; gerechnet in `pflicht55`. Die Nichtigkeit nach § 477 ZPO ist nicht modelliert.
* § 55, OGH **RS0001228** (`ECLI:AT:OGH0002:1969:RS0001228`, 3Ob127/69; 3Ob110/70; 3Ob56/71; 3Ob26/91; 3Ob33/08m; 2008-04-10): »Mangels einer aus der Aktenlage erkennbaren Exekutionsbeschränkung ist die Exekution sofort zu bewilligen; dem Verpflichteten bleibt es dann unbenommen, eine allenfalls nur bedingte Pfändbarkeit der in Exekution gezogenen Forderung nach § 39 Abs 1 Z 2 EO geltend zu machen.« Einordnung: Bewilligung nach der Aktenlage, Einstellung nach § 39 Abs 1 Z 2 (`Einstellung39`); nicht eigens modelliert.

## Spannungen

### Laufende wiederkehrende Leistungen zählen mit der dreifachen Jahresleistung zum Kapital
**Art:** Novelle

**Wortlaut:** § 54b Abs 1 Z 2 EO: „die hereinzubringende Forderung an Kapital 50.000 Euro nicht übersteigt; Prozesskosten oder Nebengebühren sind nur dann zu berücksichtigen, wenn sie allein Gegenstand des durchzusetzenden Anspruchs sind; bei einer Exekution wegen Forderungen auf wiederkehrende Leistungen sind nur die bereits fälligen Ansprüche maßgebend,“ (`NOR40233572`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000023, 1997 (zweite Instanz, zur Fassung vor dem Halbsatz über wiederkehrende Leistungen): »wird Exekution zur Hereinbringung von Unterhaltsrückstand und laufenden Unterhaltes beantragt, dann ist im ordentlichen Bewilligungsverfahren zu entscheiden, wenn die dreifache Jahresleistung zusammen mit dem Rückstand die Grenze des § 54b Z2 EO (derzeit S 100.000[…]) übersteigt.«

**Modell:** `kapital54b` rechnet nach dem Wortlaut nur den fälligen Rückstand, nach der Rechtsprechung den Rückstand und die dreifache Jahresleistung; `vereinfacht54b` gibt dann nach der Rechtsprechung `ausgeschlossen`, `vereinfachtBeide54b` `offen` (`vereinfacht54b_unterhalt`). Hauptantwort ist der geltende Wortlaut.

### Der vorgelegte Titel als Grundlage der Entscheidung
**Art:** Ergänzung

**Wortlaut:** § 54b Abs 2 Z 3 Satz 1 EO: „Das Gericht hat nur auf Grund der Angaben im Exekutionsantrag zu entscheiden.“ (`NOR40233572`)

**Rechtsprechung:** LG Eisenstadt RES0000070, 2004 (zweite Instanz): »Legt der betreibende Gläubiger, obwohl über seinen Exekutionsantrag im vereinfachten Bewilligungsverfahren zu entscheiden ist, dennoch mit seinem Exekutionsantrag den Exekutionstitel vor, so kann das Gericht den vorgelegten Exekutionstitel in die Prüfung des Exekutionsantrages einbeziehen und das Ergebnis gegebenenfalls zum Anlass einer Abweisung des Exekutionsantrages nehmen.« Ebenso LG für ZRS Wien RWZ0000094 (2006, zweite Instanz): Abweisung schon wegen jeder Abweichung, keine Bewilligung im eingeschränkten Umfang.

**Modell:** `grundlage54b` schließt den vorgelegten Titel nach dem Wortlaut als Grundlage aus (`ausgeschlossen`, ‚nur‘), nach der Rechtsprechung ist er zulässig (`besteht`); `vorgelegterTitel54b` rechnet die Abweisung und die ausgeschlossene Teilbewilligung (`grundlage54b_sichten`).

### Ein von Anfang an nicht gedeckter oder nachträglich herabgesetzter Titel trägt die Einstellung nach § 54e nicht
**Art:** Einschränkung

**Wortlaut:** § 54c Abs 1 Satz 2 EO: „Mit diesem kann nur geltend gemacht werden, dass ein die bewilligte Exekution deckender Exekutionstitel samt Bestätigung der Vollstreckbarkeit fehlt oder dass der Exekutionstitel nicht mit den im Exekutionsantrag enthaltenen Angaben darüber übereinstimmt.“ (`NOR40234037`)

**Rechtsprechung:** OGH RS0121802, Entscheidung von 2007: »§ 54e EO erfasst nicht den Fall, dass die Exekution von Anfang an nicht durch einen Exekutionstitel (vollständig) gedeckt war. Daher ist ein darauf gestützter Einspruch abzuweisen.« Ebenso für die nachträgliche Herabsetzung OGH RS0121801 (2007).

**Modell:** Der Einspruch ist in beiden Fällen nach dem Wortlaut zulässig bzw. offen (`grund54c`); hat der Gläubiger den Titel rechtzeitig vorgelegt und stimmt er mit den Angaben überein, gibt § 54e nach dem Wortlaut nichts (‚nicht geregelt‘), nach der Rechtsprechung ist der Einspruch abzuweisen (`einspruchserfolg54e`: `ausgeschlossen`). Die Einstellung nach § 39 Abs 1 Z 10 bleibt (`nichtGedeckt54e_und_39`, Folgerung).

### Kein Vorlageauftrag, wenn der Rückstandsausweis in der Bewilligung vollständig enthalten ist
**Art:** Einschränkung

**Wortlaut:** § 54d Abs 1 Satz 1 EO: „Wenn der Verpflichtete rechtzeitig Einspruch erhebt, ist dem betreibenden Gläubiger aufzutragen, eine Ausfertigung des im Exekutionsantrag genannten Exekutionstitels samt Bestätigung der Vollstreckbarkeit binnen fünf Tagen vorzulegen.“ (`NOR12038088`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000047, 1999 (zweite Instanz): »Erhebt der Verpflichtete Einspruch gegen die Exekutionsbewilligung, dann ist der Betreibende nicht zur Vorlage des Exekutionstitels aufzufordern, weil in der Ausfertigung der Exekutionsbewilligung der Rückstandsausweis vollständig enthalten ist.« Ähnlich LG Salzburg RSA0000012 (1996, zweite Instanz).

**Modell:** `pruefung54d` gibt den Vorlageauftrag nach dem Wortlaut bei rechtzeitigem Einspruch (`besteht`), nach der Rechtsprechung bei vollständig enthaltenem Rückstandsausweis `ausgeschlossen`; die Prüfung auf andere Art (Abs 2) bleibt (`pruefung54d_sichten`).

### Kopie statt Ausfertigung: Einstellung oder Verbesserung
**Art:** Gerichte

**Wortlaut:** § 54e Abs 1 Z 1 EO: „der betreibende Gläubiger dem Vorlageauftrag nach § 54d Abs. 1 nicht rechtzeitig nachkommt oder“ (`NOR40066137`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000139, 2009 (zweite Instanz): »Wird die Vorlage der Exekutionstitel im Original aufgetragen, reicht die Übermittlung im elektronischen Wege (als PDF-Anhang) ebensowenig aus wie die Übersendung von Kopien. Die Exekution ist gemäß § 54e Abs 1 Z 1 EO einzustellen.« Dagegen LG Feldkirch RFE0000027, 1997 (zweite Instanz): »Die Vorlage einer Fotokopie der Ausfertigung des Exekutionstitels ist ein verbesserungsfähiger Mangel.«

**Modell:** `nachgekommen54e` wertet eine Kopie nach dem Wortlaut nicht als Vorlage einer Ausfertigung (`nein`), nach der Rechtsprechung `offen`, weil die Gerichte zweiter Instanz verschieden entscheiden; `z1_54e` gibt nach Fristablauf entsprechend `ja` bzw. `offen` (`z1_54e_kopie`).

### Falsches Datum einer nicht erforderlichen Bestätigung
**Art:** Einschränkung

**Wortlaut:** § 54e Abs 1 Z 2 EO: „der Exekutionstitel nicht mit sämtlichen im Exekutionsantrag enthaltenen Angaben darüber, insbesondere auch mit jenen über Zinsen, beanspruchte Nebengebühren oder Kosten, übereinstimmt.“ (`NOR40066137`)

**Rechtsprechung:** LG Eisenstadt RES0000110, 2006 (zweite Instanz): »Ein allenfalls falsches Datum einer dennoch erteilten Vollstreckbarkeitsbestätigung ist kein Grund, das Verfahren gemäß § 54e EO einzustellen.«

**Modell:** `z2_54e` gibt für `Abweichung54e.datumNichtErforderlicherBestaetigung` nach dem Wortlaut `ja` (‚sämtlichen‘ Angaben), nach der Rechtsprechung `nein`; die Einstellung ist nach dem Wortlaut `besteht`, nach der Rechtsprechung ‚nicht geregelt‘ (`einstellung54e_beispiele`).

### Bei verschwiegener Zug-um-Zug-Verpflichtung keine Einschränkung, sondern Einstellung
**Art:** Einschränkung

**Wortlaut:** § 54e Abs 2 EO: „Tritt der Einstellungsgrund nur hinsichtlich eines Teils der Exekution ein, so ist diese verhältnismäßig einzuschränken.“ (`NOR40066137`)

**Rechtsprechung:** OGH RS0118934, zuletzt 2017: »Wenn im vereinfachten Bewilligungsverfahren (§ 54b EO) die geschuldete Leistung nach dem Exekutionstitel von einer Zug um Zug zu erbringenden Gegenleistung abhängt und im Exekutionsantrag auf diese Zug-um-Zug-Verpflichtung nicht hingewiesen wurde, ist die Exekution einzustellen (§ 54e Abs 1 EO); die Regeln über die Einschränkung der Exekution nach § 54e Abs 2 EO erweisen sich insoweit als unanwendbar.«

**Modell:** `massnahme54e` rechnet nach dem Wortlaut wie `Einstellung39.massnahme41` (Teil: Einschränkung); bei `Abweichung54e.zugUmZug` nach der Rechtsprechung die Einstellung der ganzen Exekution (`massnahme54e_zugUmZug`).

### Ein beendetes Exekutionsmittel ist ein weiteres Exekutionsmittel
**Art:** Ergänzung

**Wortlaut:** § 54f Satz 2 EO: „Soweit die Exekution schon bewilligt wurde, ist der Antrag als Antrag auf neuerlichen Vollzug zu verstehen.“ (`NOR40233608`)

**Rechtsprechung:** LG für ZRS Graz RGZ0000098, 2024 (zweite Instanz): »Ein „weiteres Exekutionsmittel“ iSd § 54f EO liegt auch dann vor, wenn dasselbe Exekutionsmittel zwar bewilligt wurde, diese Exekution aber im Zeitpunkt der Entscheidung über den Antrag nach § 54f EO bereits beendet oder eingestellt und daher nicht mehr anhängig ist.«

**Modell:** Für `Stand54f.bewilligtBeendet` ist der Antrag nach dem Wortlaut einer auf neuerlichen Vollzug (`neuerlicherVollzug54f`: `besteht`), nach der Rechtsprechung eine Ausdehnung (`ausdehnung54f`: `besteht`); nie beides in einer Sicht (`ausdehnung54f_nie_beide`, `ausdehnung54f_sichten`).

### Keine Erhebungen des Gerichts bei der Bewilligung
**Art:** Einschränkung

**Wortlaut:** § 55 Abs 3 EO: „Das Gericht kann jedoch die ihm nötig scheinenden Aufklärungen auch ohne Vermittlung der Parteien oder sonstigen Beteiligten einholen und zu diesem Zwecke von amtswegen alle hiezu geeigneten Erhebungen pflegen und nach Maßgabe der Vorschriften der ZPO die erforderlichen Bescheinigungen oder Beweisaufnahmen anordnen.“ (`NOR40237075`)

**Rechtsprechung:** OGH RS0000035, zuletzt 2017: »Es ist Aufgabe des betreibenden Gläubigers einen unmittelbar erledigungsreifen Antrag zu stellen; keine weiteren Erhebungen des Gerichtes.« Dagegen für die Voraussetzungen der Vollstreckbarkeit beim Titelgericht OGH RS0001639 (zuletzt 2022): »Wird die Bewilligung der Exekution beim Titelgericht beantragt, so hat dieses das Vorliegen der Voraussetzungen für den Eintritt der Vollstreckbarkeit von Amts wegen zu prüfen.«

**Modell:** `erhebungen55` gibt die Befugnis nach dem Wortlaut auch beim Bewilligungsantrag (Abs 3 nennt keine Ausnahme), nach der Rechtsprechung dort `ausgeschlossen`, außer für die Voraussetzungen der Vollstreckbarkeit (`erhebungen55_sichten`).

### Die Befugnis des § 55 Abs 3 wird zur Pflicht
**Art:** Ergänzung

**Wortlaut:** § 55 Abs 3 EO (wie oben, `NOR40237075`): „Das Gericht kann jedoch die ihm nötig scheinenden Aufklärungen auch ohne Vermittlung der Parteien oder sonstigen Beteiligten einholen …“

**Rechtsprechung:** OGH RS0016150, zuletzt 2008: »Eine verfassungskonforme Auslegung des § 55 Abs 3 EO gebietet es, die dort normierte Befugnis des Gerichtes zur bindenden Verpflichtung zu machen, wenn nach der Lage des Falles eine verlässliche Klärung die Stellungnahme des Antragsgegners erfordert.« Ebenso OGH RS0002099 für von Amts wegen zu berücksichtigende Tatsachen.

**Modell:** `pflicht55` gibt nach dem Wortlaut keine Pflicht (‚kann‘: ‚nicht geregelt‘), nach der Rechtsprechung `besteht`, wenn die Klärung die Stellungnahme des Antragsgegners erfordert oder von Amts wegen zu berücksichtigende Tatsachen betrifft (`pflicht55_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gemischter Antrag (§ 54b Abs 1 Z 1):** Beantragt der Gläubiger Exekution auf bewegliches und unbewegliches Vermögen, sagt der Text nicht, ob er Exekution ‚auf das bewegliche Vermögen beantragt‘: `offen`. Ebenso beim Exekutionspaket, wenn der Gläubiger etwas anderes beantragt (`z1_54b_beispiele`).
* **Fristen des § 54b Abs 2 Z 3 Satz 2, § 54c Abs 2 und § 54d Abs 1:** Ob ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag nach § 126 Abs 2 ZPO verschoben wird (über § 78 Abs 1 EO sinngemäß), sagt die EO nicht: offener Rahmen `Bewilligung7.rahmen7` zwischen keiner Verschiebung und § 126 ZPO; eine Hemmung nach § 222 ZPO gibt es nicht (§ 78 Abs 2 Z 3 EO; `einspruchsfrist54c_spaet_wie_126`). Wann die fünf Tage des § 54b Abs 2 Z 3 Satz 2 beginnen, sagt der Text nicht; das Modell nimmt die Zustellung der Aufforderung (wie § 54d Abs 1 Satz 2).
* **Nachträgliche Änderung des Titels (§ 54c Abs 1 Satz 2):** Ob ein nachträglich herabgesetzter Titel die Exekution nicht mehr ‚deckt‘, sagt der Text nicht: `offen` (`grund54c`).
* **Nach rechtskräftiger Entscheidung über den Einspruch (§ 54c Abs 3):** Das Innehalten endet mit der Rechtskraft; danach gilt wieder Satz 1 (`innehalten54c`).
* **Prüfung auf andere Art (§ 54d Abs 2):** Abs 2 nennt die andere Art der Prüfung als Befugnis neben dem Auftrag nach Abs 1; das Modell knüpft sie wie Abs 1 an den rechtzeitigen Einspruch.

## Befunde

Das Modul `Bewilligungsverfahren54b` bildet §§ 54b bis 55 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Voraussetzungen (`vereinfacht54b_beispiele`, `kapital54b_grenze`, `z3_54b_und_7`, `z4_54b_nach_2`):** Kapital 50 000 Euro: vereinfachtes Verfahren, um einen Cent mehr nicht (‚nicht geregelt‘); Kosten zählen nur, wenn sie allein Gegenstand sind. Für alle Termine und Wertungen: Verlangt § 7 Abs 2 Satz 2 Urkunden (`Bewilligung7.urkundenbeweis7` nicht ‚nicht geregelt‘), ist Z 3 nicht erfüllt. Ein Titel nach § 2 Abs 2 (ohne gesonderte Vollstreckbarerklärung) erfüllt Z 4 für jeden Akt.
* **Unterhalt (`vereinfacht54b_unterhalt`):** Rückstand 1 000 Euro, laufender Unterhalt mit 20 000 Euro Jahresleistung: nach dem Wortlaut vereinfacht, nach RWZ0000023 nicht; beide Sichten `offen`.
* **Angaben (`angaben54b_und_7`):** Für alle Angaben: Hat der Antrag sie vollständig, besteht auch nach § 7 Abs 1 kein Ausschluss (`Bewilligung7.bestimmt7`); fehlt eine, ist die Bewilligung nach § 7 Abs 1 ausgeschlossen.
* **Einspruch und Fristen (`rechtzeitig54c_feiertag`, `einspruchsfrist54c_spaet_wie_126`, `z1_54e_feiertag`):** Zustellung am 24. 11. 2026: Einspruch am Dienstag, 8. 12. (Feiertag) rechtzeitig, am 9. 12. `offen`, am 10. 12. verspätet. Für alle Kalender und Tage ist das späteste Ende das Ende nach § 126 ZPO ohne Hemmung (`ZPO.Fristberechnung125.notfristEndeImVerfahren`). Vorlageauftrag am 3. 12.: Vorlage am 8. 12. rechtzeitig, am 9. 12. `offen`, am 10. 12. Einstellung nach Z 1.
* **Ablauf (`ablauf54c_54e`):** Rechtzeitiger Einspruch mit tauglichem Grund, Vorlageauftrag, keine Vorlage bis 10. 12.: Einstellung `besteht`; Vorlage einer übereinstimmenden Ausfertigung am 7. 12.: ‚nicht geregelt‘.
* **Einschränkung (`massnahme54e_zugUmZug`):** Teilgrund: nach dem Wortlaut Einschränkung wie § 41 Abs 1, bei verschwiegener Zug-um-Zug-Verpflichtung nach der Rechtsprechung Einstellung.
* **Ausdehnung (`ausdehnung54f_nie_beide`, `neuerlicherVollzug54f_und_16`):** Für alle Eingaben besteht nie in derselben Sicht zugleich die Ausdehnung und der neuerliche Vollzug. Der Ausdehnungsantrag für ein bewilligtes Mittel ist ein Antrag auf neuerlichen Vollzug ohne die Bedingungen von RS0000599 (`Vollzug16.neuerlicherVollzug16`), die für einen neuen Exekutionsantrag gelten.
* **§ 55 (`verfahren55_beispiele`, `vertrauensperson55_beispiele`):** Einvernehmung beim Bewilligungsantrag nach Abs 2 Satz 2 ausgeschlossen; die Vertrauensperson darf nur bei begründeter Besorgnis ausgeschlossen werden.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur‘, ‚braucht … keine‘, ‚hemmt nicht‘, ‚nicht gebunden‘, ‚ohne vorherige mündliche Verhandlung‘ und ‚ausgenommen‘ = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘.
* Beträge in Cent; die Forderung ist Eingabe getrennt nach fälligem Kapital, Jahresleistung künftig fälliger wiederkehrender Leistungen und Prozesskosten samt Nebengebühren. Nichts hereinzubringen (alles null) ist unmöglich (`none`); ebenso ein Antrag mit leerer Liste der Exekutionsmittel.
* Tage als `KalenderTag`. Die Fristen beginnen mit der Zustellung (der Tag zählt nicht mit, § 125 Abs 1 ZPO über § 78 Abs 1 EO). Einspruch vor der Zustellung der Bewilligung, Vorlage vor der Zustellung des Vorlageauftrags und ein Stichtag vor ihr sind unmöglich (`none`).
* § 54e steht im Abschnitt über das vereinfachte Bewilligungsverfahren; die Eingaben von `einstellung54e` setzen eine Bewilligung in diesem Verfahren voraus.

## Mutationstest

Zweiter Lauf (voll, nach dem neuen Glied in `z1_54e_feiertag`; `tools/mutiere.py` mit `-j 1`): 161 Mutanten, 136 gültig, 129 getötet, 7 überlebt, 25 ungültig. Alle sieben Überlebenden sind gleichwertig (siehe unten).

Erster Lauf (`-j 1`): 161 Mutanten, 136 gültig, 128 getötet, 8 überlebt, 25 ungültig. Danach getötet mit dem neuen Glied von `z1_54e_feiertag` (Stichtag am Tag der Zustellung): `z1_54e` mit `≤` statt `<` beim Vergleich von Stichtag und Zustellung.

Gleichwertig und deshalb überlebend (7): in `vereinfacht54b` vertauschte Tatsachen von Z 3 (`z3_54b` verknüpft sie mit ‚oder‘), vertauschte Sichten in `vereinfachtBeide54b` (`Zustaendigkeit5b.beide5b` ist symmetrisch), vertauschte Glieder des Kleene-‚oder‘ in `aufforderung54b`, `einstellung54e` und `pflicht55` und des Kleene-‚und‘ in `z1_54e` (kommutativ), in `z1_54e` `<` statt `≤` beim Vergleich von Vorlage und Stichtag (liegt die Vorlage am Stichtag, ist der Stichtag nicht später als die Vorlage: rechtzeitig gibt beides `nein`, verspätet beides `ja`, im offenen Rahmen beides `offen`).

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (`grundlage54b`, `massnahme54e`, `verhandlung55`) und für den Satz ohne brechenden Werkzeug-Mutanten `ausdehnung54f_nie_beide` (Kopien unter `~/scratch/eo/tmp-Bewilligungsverfahren54b/`): 10 Mutanten, alle getötet: `grundlage54b` mit vertauschten Ausgängen je Quelle und Sicht (`grundlage54b_sichten`); `massnahme54e` mit Teilumfang statt ganzem Umfang bei Zug um Zug, mit dem eingegebenen Umfang dort und mit ganzem Umfang sonst (`massnahme54e_zugUmZug`, der zweite Satz ohne brechenden Werkzeug-Mutanten); `verhandlung55` ohne Verneinung und mit `folgeWenn` (`verfahren55_beispiele`); `neuerlicherVollzug54f` mit neuerlichem Vollzug für ein beendetes Mittel in beiden Sichten (`ausdehnung54f_nie_beide`, `ausdehnung54f_sichten`).

## Nicht modelliert

Alle Stellen der §§ 54b bis 55 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Als Eingabe statt gerechnet: ob ein Titel mit den Angaben übereinstimmt (Art der Abweichung), ob Bedenken bestehen, ob das Verfahren anhängig ist (RGZ0000098), ob eine Vertrauensperson missbraucht werden könnte, ob ein Umstand wesentlich und bewiesen ist. Die Folge fehlender Angaben (Verbesserung nach § 54a) rechnet das Modul zu §§ 50 bis 54a, nicht dieses. Der Verweis des § 55 Abs 3 auf die Vorschriften der ZPO über Bescheinigungen und Beweisaufnahmen ist nicht gerechnet (nur die Befugnis).

Nicht abgebildet sind die Kosten (RWZ0000054, RGZ0000101), die Ergänzung der Bewilligung nach einem Einspruch (RS0118934), das Unionsrecht (RFE0000048), die Beendigung der Forderungsexekution (RGZ0000098 Punkt 3, RWZ0000228), das Provisorialverfahren (RS0005577), die Meistbotsverteilung (RS0002022), das RStDG (RS0130204), das Insolvenzrecht (RS0000387) und die Nichtigkeit nach § 477 ZPO (RS0002099).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54b, 54c, 54d, 54e, 54f, 55 EO, OGH RS0121802, RS0118934, RS0016150, RS0000035 | `vereinfacht54b_unterhalt`, `z3_54b_und_7`, `einspruchsfrist54c_spaet_wie_126`, `ablauf54c_54e`, `nichtGedeckt54e_und_39`, `ausdehnung54f_nie_beide`

namespace AustrianLawLean.EO.Bewilligungsverfahren54b

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1 Ort2)
open AustrianLawLean.EO.Bewilligung7 (Bestimmtheit7 Termin7)
open AustrianLawLean.EO.Exekutionspaket19 (Exekutionsart19 Antrag19)
open AustrianLawLean.EO.Einstellung39 (Umfang41 Massnahme41)

/-! ## Voraussetzungen des vereinfachten Bewilligungsverfahrens (§ 54b Abs 1) -/

/-- **§ 54b Abs 1 Z 1:** Beantragt der Gläubiger Exekution wegen Geldforderungen auf das bewegliche Vermögen? `Exekutionspaket19.Antrag19` ist ein Antrag zur Hereinbringung einer Geldforderung. Mit genannten Mitteln: alle auf das bewegliche Vermögen `ja`, alle auf das unbewegliche `nein`, gemischt `offen` (Wortlautfrage). Exekutionspaket und erweitertes Paket (nur bewegliches Vermögen, §§ 19, 20): `ja`, wenn der Gläubiger nichts anderes beantragt, sonst `offen`. Ein Antrag mit leerer Liste der Mittel ist unmöglich (`none`).
    * @key p54b/abs1/z1 -/
def z1_54b : Antrag19 → Option Wertung
  | .mittel [] => none
  | .mittel l =>
    if l.all (fun a => a != .unbeweglich) then some .ja
    else if l.all (fun a => a == .unbeweglich) then some .nein
    else some .offen
  | .ohneMittel nichtsAnderes => some (if nichtsAnderes then .ja else .offen)
  | .erweitert nichtsAnderes => some (if nichtsAnderes then .ja else .offen)

/-- **§ 54b Abs 1 Z 2:** Die Grenze des Kapitals: 50 000 Euro, in Cent.
    * @key p54b/abs1/z2 -/
def grenze54b : Nat := 5000000

/-- **§ 54b Abs 1 Z 2 (je Sicht):** Das maßgebende Kapital der hereinzubringenden Forderung, in Cent. `rueckstand`: die bereits fälligen Ansprüche an Kapital; `jahresleistung`: die Jahresleistung der künftig fällig werdenden wiederkehrenden Leistungen (0: keine); `kostenUndNebengebuehren`: Prozesskosten und Nebengebühren. Diese zählen ‚nur dann‘, wenn sie allein Gegenstand des Anspruchs sind (kein Kapital, keine wiederkehrende Leistung). Bei wiederkehrenden Leistungen sind nach dem **Wortlaut** ‚nur die bereits fälligen Ansprüche maßgebend‘ (der Rückstand); nach der **Rechtsprechung** zur früheren Fassung (LG für ZRS Wien RWZ0000023) zählt die dreifache Jahresleistung dazu. Nichts hereinzubringen: `none`.
    * @key p54b/abs1/z2 -/
def kapital54b (s : Sicht5b) (rueckstand jahresleistung kostenUndNebengebuehren : Nat) : Option Nat :=
  if rueckstand = 0 ∧ jahresleistung = 0 then
    if kostenUndNebengebuehren = 0 then none else some kostenUndNebengebuehren
  else match s with
    | .wortlaut => some rueckstand
    | .rechtsprechung => some (rueckstand + 3 * jahresleistung)

/-- **§ 54b Abs 1 Z 2 (je Sicht):** Übersteigt das maßgebende Kapital (`kapital54b`) 50 000 Euro nicht? `none` wie `kapital54b`.
    * @key p54b/abs1/z2 -/
def z2_54b (s : Sicht5b) (rueckstand jahresleistung kostenUndNebengebuehren : Nat) : Option Wertung :=
  (kapital54b s rueckstand jahresleistung kostenUndNebengebuehren).map fun k => Wertung.ofBool (decide (k ≤ grenze54b))

/-- **§ 54b Abs 1 Z 3:** Ist die Vorlage anderer Urkunden als des Exekutionstitels nicht vorgeschrieben? Nicht erfüllt, wenn § 7 Abs 2 Satz 2 den urkundlichen Beweis verlangt (Termin ohne Kalendertag, `Bewilligung7.ohneKalender7`, oder Vollstreckbarkeit abhängig vom Eintritt einer Tatsache) oder eine andere Vorschrift Urkunden verlangt (`andereUrkunde`, Tatsache; etwa § 9).
    * @key p54b/abs1/z3 -/
def z3_54b (t : Termin7) (vollstreckbarkeitVonTatsache andereUrkunde : Bool) : Bool :=
  !(Bewilligung7.ohneKalender7 t || vollstreckbarkeitVonTatsache || andereUrkunde)

/-- **§ 54b Abs 1 Z 4:** Stützt sich der Gläubiger auf einen inländischen, einen diesem nach § 2 gleichgestellten (`Exekutionstitel1.gleichstellung2`) oder einen rechtskräftig für vollstreckbar erklärten ausländischen Titel (`vollstreckbarErklaert`, Tatsache)? Ob der Akt ein Exekutionstitel ist, prüft Z 4 nicht.
    * @key p54b/abs1/z4 -/
def z4_54b (o : Ort2) (a : Akt1) (vollstreckbarErklaert : Bool) : Bool :=
  match o with
  | .inland => true
  | _ => Exekutionstitel1.gleichstellung2 o a == .besteht || vollstreckbarErklaert

/-- Der Antrag, soweit § 54b Abs 1 ihn unterscheidet; Tatsachen außer der Bescheinigung der Entziehung (Wertung). -/
structure Antrag54b where
  /-- Der Antrag mit den Exekutionsmitteln (Z 1). -/
  antrag : Antrag19
  /-- Die bereits fälligen Ansprüche an Kapital, in Cent (Z 2). -/
  rueckstand : Nat
  /-- Die Jahresleistung künftig fällig werdender wiederkehrender Leistungen, in Cent (Z 2). -/
  jahresleistung : Nat
  /-- Prozesskosten und Nebengebühren, in Cent (Z 2). -/
  kostenUndNebengebuehren : Nat
  /-- Fälligkeit oder Leistungsfrist nach dem Titel (Z 3 mit § 7 Abs 2). -/
  termin : Termin7
  /-- Die Vollstreckbarkeit hängt vom Eintritt einer zu beweisenden Tatsache ab (Z 3 mit § 7 Abs 2 Satz 2). -/
  vollstreckbarkeitVonTatsache : Bool
  /-- Eine andere Vorschrift verlangt Urkunden (Z 3). -/
  andereUrkunde : Bool
  /-- Wo der Titel errichtet wurde (Z 4). -/
  ort : Ort2
  /-- Der Akt (Z 4). -/
  akt : Akt1
  /-- Der ausländische Titel ist rechtskräftig für vollstreckbar erklärt (Z 4). -/
  vollstreckbarErklaert : Bool
  /-- Der Gläubiger hat bescheinigt, dass ein Exekutionsobjekt durch Zustellung der Bewilligung vor der Pfändung entzogen würde (Z 5). -/
  entziehungBescheinigt : Wertung
  deriving DecidableEq

/-- **§ 54b Abs 1 (je Sicht):** Hat das Gericht im vereinfachten Bewilligungsverfahren zu entscheiden? Liegen Z 1 bis 5 vor (Kleene-‚und‘; Z 5: nicht bescheinigt), Pflicht (`besteht`; OGH RS0132803: zwingend). Fehlt eine, sagt Abs 1 nach dem **Wortlaut** nichts (‚nicht geregelt‘, kein ‚nur‘). Nach der **Rechtsprechung** zur früheren Fassung ist bei überschrittener Grenze im ordentlichen Verfahren zu entscheiden (LG für ZRS Wien RWZ0000023: `ausgeschlossen`). `none` wie `z1_54b` und `kapital54b`.
    * @key p54b/abs1/satz1
    * @key p54b/abs1/z5 -/
def vereinfacht54b (s : Sicht5b) (x : Antrag54b) : Option Ausgang :=
  match z1_54b x.antrag, z2_54b s x.rueckstand x.jahresleistung x.kostenUndNebengebuehren with
  | some w1, some w2 =>
    let w := Wertung.und w1 (Wertung.und w2 (Wertung.und (Wertung.ofBool (z3_54b x.termin x.vollstreckbarkeitVonTatsache x.andereUrkunde))
      (Wertung.und (Wertung.ofBool (z4_54b x.ort x.akt x.vollstreckbarErklaert)) (Wertung.nicht x.entziehungBescheinigt))))
    some (match s with
      | .wortlaut => folgeWenn w
      | .rechtsprechung => if w2 = .nein then .ausgeschlossen else folgeWenn w)
  | _, _ => none

/-- **§ 54b Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p54b/abs1/satz1 -/
def vereinfachtBeide54b (x : Antrag54b) : Option Ausgang :=
  match vereinfacht54b .wortlaut x, vereinfacht54b .rechtsprechung x with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Regeln des vereinfachten Bewilligungsverfahrens (§ 54b Abs 2) -/

/-- **§ 54b Abs 2 Z 1:** Enthält der Antrag die Angaben nach § 7 Abs 1 (`Bewilligung7.Bestimmtheit7`, alle sechs) und den Tag, an dem die Bestätigung der Vollstreckbarkeit erteilt wurde? Den Tag nur, wenn eine Bestätigung vorgesehen ist (`bestaetigungVorgesehen`; bei Titeln nach der EuGVVO 2012 die Bescheinigung nach Art 53, OGH RS0132802; beim Vergleich ohne erforderliche Bestätigung nicht, LG Eisenstadt RES0000110). Eine Negativbehauptung verlangt Z 1 nicht (OGH RS0129773). Die Folge fehlender Angaben nennt Z 1 nicht.
    * @key p54b/abs2/satz1
    * @key p54b/abs2/z1 -/
def angaben54b (angaben : Bestimmtheit7) (bestaetigungVorgesehen tagGenannt : Bool) : Wertung :=
  Wertung.und angaben.alle (Wertung.ofBool (!bestaetigungVorgesehen || tagGenannt))

/-- **§ 54b Abs 2 Z 2:** Ist eine Ausfertigung des Exekutionstitels dem Antrag anzuschließen? Im vereinfachten Bewilligungsverfahren ‚braucht‘ der Gläubiger ‚keine Ausfertigung … anzuschließen‘ (`ausgeschlossen`); sonst sagt Z 2 nichts (es gilt § 54 Abs 3).
    * @key p54b/abs2/z2 -/
def ausfertigung54b (vereinfacht : Bool) : Ausgang :=
  if vereinfacht then .ausgeschlossen else .nichtGeregelt

/-- Woraus das Gericht im vereinfachten Bewilligungsverfahren entscheidet. -/
inductive Quelle54b where
  /-- Die Angaben im Exekutionsantrag. -/
  | angaben
  /-- Der Exekutionstitel, den der Gläubiger dennoch vorgelegt hat (LG Eisenstadt RES0000070, LG für ZRS Wien RWZ0000094). -/
  | vorgelegterTitel
  /-- Etwas anderes (gerichtsbekannte Tatsachen begründen nach Z 3 Satz 2 nur Bedenken; Teilzahlungen, LG Wels RWE0000002). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 54b Abs 2 Z 3 Satz 1 (je Sicht):** Darf das Gericht seine Entscheidung auf die Quelle stützen? ‚nur auf Grund der Angaben im Exekutionsantrag‘: die Angaben `besteht`, anderes `ausgeschlossen`. Den vorgelegten Titel kann das Gericht nach der **Rechtsprechung** zweiter Instanz in die Prüfung einbeziehen (RES0000070, RWZ0000094: `besteht`); nach dem **Wortlaut** nicht.
    * @key p54b/abs2/z3/satz1 -/
def grundlage54b (s : Sicht5b) : Quelle54b → Ausgang
  | .angaben => .besteht
  | .vorgelegterTitel => match s with
    | .wortlaut => .ausgeschlossen
    | .rechtsprechung => .besteht
  | .andere => .ausgeschlossen

/-- Was das Gericht bei einer Abweichung vom vorgelegten Titel entscheidet. -/
inductive Entscheid54b where
  /-- Abweisung des Antrags. -/
  | abweisung
  /-- Bewilligung im eingeschränkten Umfang unter Abweisung des Mehrbegehrens. -/
  | teilbewilligung
  deriving DecidableEq, Repr

/-- **§ 54b Abs 2 Z 3 Satz 1 mit RWZ0000094 (je Sicht):** Weichen die Angaben nach § 7 Abs 1 vom vorgelegten Titel ab (Wertung): Darf das Gericht ihn so entscheiden? Nur wo der vorgelegte Titel Grundlage sein darf (`grundlage54b`): Abweisung schon wegen jeder Abweichung (`besteht`), keine Teilbewilligung (`ausgeschlossen`, wenn die Abweichung feststeht). Sonst sagt Z 3 dazu nichts.
    * @key p54b/abs2/z3/satz1 -/
def vorgelegterTitel54b (s : Sicht5b) (abweichung : Wertung) (e : Entscheid54b) : Ausgang :=
  if grundlage54b s .vorgelegterTitel = .besteht then
    match e with
    | .abweisung => folgeWenn abweichung
    | .teilbewilligung => ausschlussWenn abweichung
  else .nichtGeregelt

/-- **§ 54b Abs 2 Z 3 Satz 2:** Hat das Gericht den Gläubiger vor der Entscheidung aufzufordern, binnen fünf Tagen eine Ausfertigung samt Bestätigung vorzulegen? Wenn auf Grund der Angaben im Antrag oder gerichtsbekannter Tatsachen Bedenken bestehen, ob ein deckender Titel samt Bestätigung besteht (je eine Wertung, Kleene-‚oder‘): `besteht`; sonst sagt Satz 2 nichts.
    * @key p54b/abs2/z3/satz2 -/
def aufforderung54b (bedenkenAusAngaben bedenkenAusGerichtsbekanntem : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder bedenkenAusAngaben bedenkenAusGerichtsbekanntem)

/-- **§ 54b Abs 2 Z 3 Satz 2 und § 54d Abs 1:** Das Ende der fünf Tage ab der Zustellung der Aufforderung bzw. des Vorlageauftrags (§ 54d Abs 1 Satz 2; für § 54b sagt der Text den Beginn nicht, Annahme). Der Tag der Zustellung zählt nicht mit; ein Ende an einem freien Tag liegt im offenen Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p54b/abs2/z3/satz2
    * @key p54d/abs1/satz1
    * @key p54d/abs1/satz2 -/
def vorlagefristEnde54 (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (zustellung.val.toTag + 5)

/-! ## Einspruch (§ 54c) -/

/-- Worauf der Verpflichtete den Einspruch stützt. -/
inductive Grund54c where
  /-- Ein Exekutionstitel samt Bestätigung fehlt, auch weil die Vollstreckbarerklärung für Österreich fehlt (OGH RS0131560). -/
  | titelFehlt
  /-- Ein Titel liegt vor, deckt die bewilligte Exekution aber von Anfang an nicht (vollständig) (OGH RS0121802). -/
  | nichtGedeckt
  /-- Der Titel stimmt nicht mit den Angaben im Antrag überein. -/
  | abweichung
  /-- Der Titel wurde nachträglich rechtskräftig geändert, etwa die Unterhaltspflicht herabgesetzt (OGH RS0121801). -/
  | nachtraeglicheAenderung
  /-- Ein anderer Grund (etwa unwirksame Zustellung des Titels trotz Bestätigung, LG Feldkirch RFE0000033). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 54c Abs 1 Satz 2 (je Sicht):** Ist der Grund einer, mit dem der Einspruch geltend gemacht werden kann? Fehlender oder nicht deckender Titel samt Bestätigung und Abweichung von den Angaben: `ja`. Die nachträgliche Änderung: Ob der Titel die Exekution dann nicht mehr ‚deckt‘, sagt der **Wortlaut** nicht (`offen`); nach der **Rechtsprechung** ist sie kein Grund nach § 54e (OGH RS0121801: `nein`). Andere Gründe: `nein` (‚nur‘, abschließend: OGH RS0132804).
    * @key p54c/abs1/satz2 -/
def grund54c (s : Sicht5b) : Grund54c → Wertung
  | .titelFehlt => .ja
  | .nichtGedeckt => .ja
  | .abweichung => .ja
  | .nachtraeglicheAenderung => match s with
    | .wortlaut => .offen
    | .rechtsprechung => .nein
  | .anderer => .nein

/-- **§ 54c Abs 1 Satz 1 und 2 (je Sicht):** Steht dem Verpflichteten der Einspruch mit diesem Grund zu? Gegen eine im vereinfachten Verfahren ergangene Bewilligung (`vereinfacht`) steht ihm der Einspruch zu (`verpflichteter`; Satz 1); er kann ‚nur‘ mit den Gründen des Satzes 2 geltend gemacht werden (`grund54c`): sonst `ausgeschlossen`. Andere Bewilligungen oder andere Personen: ‚nicht geregelt‘.
    * @key p54c/abs1/satz1
    * @key p54c/abs1/satz2 -/
def einspruch54c (s : Sicht5b) (vereinfacht verpflichteter : Bool) (g : Grund54c) : Ausgang :=
  if vereinfacht && verpflichteter then
    match grund54c s g with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  else .nichtGeregelt

/-- **§ 54c Abs 2:** Das Ende der Einspruchsfrist: 14 Tage ab Zustellung der schriftlichen Ausfertigung des Bewilligungsbeschlusses an den Verpflichteten (der Tag der Zustellung zählt nicht mit). Ein Ende an einem freien Tag liegt im offenen Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`); keine Hemmung nach § 222 ZPO (§ 78 Abs 2 Z 3 EO).
    * @key p54c/abs2/satz1
    * @key p54c/abs2/satz2 -/
def einspruchsfristEnde54c (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (zustellung.val.toTag + 14)

/-- **§ 54c Abs 2:** Ist der am Tag `einbringung` erhobene Einspruch rechtzeitig? Bis zum frühesten Ende `ja`, nach dem spätesten `nein`, dazwischen `offen`. Vor der Zustellung (die Frist beginnt erst mit ihr): `none`.
    * @key p54c/abs2/satz1
    * @key p54c/abs2/satz2 -/
def rechtzeitig54c (k : Fristkalender) (zustellung einbringung : KalenderTag) : Option Wertung :=
  if einbringung.val.toTag < zustellung.val.toTag then none
  else some ((einspruchsfristEnde54c k zustellung).rechtzeitig einbringung.val.toTag)

/-- **§ 54c Abs 1 Satz 3:** Ist ein anderer Rechtsbehelf oder ein Rechtsmittel als Einspruch zu behandeln? Wenn damit die Mängel des Satzes 2 geltend gemacht werden (`maengelNachSatz2`, Tatsache) und innerhalb der Einspruchsfrist (`rechtzeitig54c`): `besteht`; sonst sagt Satz 3 nichts. `none` wie `rechtzeitig54c`.
    * @key p54c/abs1/satz3 -/
def alsEinspruch54c (k : Fristkalender) (zustellung einbringung : KalenderTag) (maengelNachSatz2 : Bool) : Option Ausgang :=
  (rechtzeitig54c k zustellung einbringung).map fun r =>
    if maengelNachSatz2 then folgeWenn r else .nichtGeregelt

/-- **§ 54c Abs 3:** Ist mit dem weiteren Vollzug innezuhalten? Ohne Einspruch sagt Abs 3 nichts. Die Erhebung des Einspruchs hemmt den Vollzug nicht (Satz 1: `ausgeschlossen`), außer der Vollzug ist bei den Verwertungshandlungen angelangt (`verwertungAnstehend`) und über den Einspruch ist nicht rechtskräftig entschieden: dann hat das Exekutionsgericht von Amts wegen innezuhalten (Satz 2: `besteht`). Nach der rechtskräftigen Entscheidung gilt wieder Satz 1.
    * @key p54c/abs3/satz1
    * @key p54c/abs3/satz2 -/
def innehalten54c (einspruchErhoben verwertungAnstehend rechtskraeftigEntschieden : Bool) : Ausgang :=
  if !einspruchErhoben then .nichtGeregelt
  else if verwertungAnstehend && !rechtskraeftigEntschieden then .besteht
  else .ausgeschlossen

/-! ## Vorlageauftrag (§ 54d) -/

/-- Wie das Gericht prüft, ob der Titel samt Bestätigung vorliegt. -/
inductive Pruefart54d where
  /-- Auftrag an den Gläubiger, eine Ausfertigung binnen fünf Tagen vorzulegen (Abs 1). -/
  | vorlageauftrag
  /-- Prüfung auf andere Art (Abs 2). -/
  | andereArt
  deriving DecidableEq, Repr

/-- **§ 54d Abs 1 und 2 (je Sicht):** Hat das Gericht so zu prüfen bzw. darf es so prüfen? Bei rechtzeitigem Einspruch (Wertung, `rechtzeitig54c`) ist der Vorlageauftrag zu erteilen (Abs 1: `besteht`); die Prüfung auf andere Art ist daneben zulässig (Abs 2: Befugnis, `besteht`). Ist der Rückstandsausweis im Antrag oder in der Ausfertigung der Bewilligung vollständig enthalten (`rueckstandsausweisEnthalten`), ist nach der **Rechtsprechung** zweiter Instanz kein Vorlageauftrag zu erteilen (LG für ZRS Wien RWZ0000047, LG Salzburg RSA0000012: `ausgeschlossen`); der **Wortlaut** kennt diese Ausnahme nicht. Ohne rechtzeitigen Einspruch sagt § 54d nichts.
    * @key p54d/abs1/satz1
    * @key p54d/abs2 -/
def pruefung54d (s : Sicht5b) (rechtzeitig : Wertung) (rueckstandsausweisEnthalten : Bool) (p : Pruefart54d) : Ausgang :=
  match p, s with
  | .vorlageauftrag, .rechtsprechung => if rueckstandsausweisEnthalten then .ausgeschlossen else folgeWenn rechtzeitig
  | _, _ => folgeWenn rechtzeitig

/-! ## Einstellung und Einschränkung (§ 54e) -/

/-- Was der Gläubiger auf den Vorlageauftrag vorlegt. -/
inductive Form54d where
  /-- Eine Ausfertigung des Titels samt Bestätigung. -/
  | ausfertigung
  /-- Eine Kopie oder eine elektronische Abschrift (PDF) (LG für ZRS Wien RWZ0000139, LG Feldkirch RFE0000027). -/
  | kopie
  deriving DecidableEq, Repr

/-- **§ 54e Abs 1 Z 1 mit § 54d Abs 1 (je Sicht):** Ist der Gläubiger mit dieser Vorlage dem Auftrag nachgekommen (abgesehen von der Zeit)? Ausfertigung `ja`. Kopie: nach dem **Wortlaut** keine Ausfertigung (`nein`); nach der **Rechtsprechung** zweiter Instanz uneinheitlich (RWZ0000139: nicht ausreichend; RFE0000027: verbesserungsfähig): `offen`.
    * @key p54e/abs1/z1 -/
def nachgekommen54e (s : Sicht5b) : Form54d → Wertung
  | .ausfertigung => .ja
  | .kopie => match s with
    | .wortlaut => .nein
    | .rechtsprechung => .offen

/-- **§ 54e Abs 1 Z 1 (je Sicht):** Ist der Gläubiger dem Vorlageauftrag am Tag `stichtag` ‚nicht rechtzeitig‘ nachgekommen? Er ist nachgekommen, wenn er bis zum Stichtag innerhalb der Frist (`vorlagefristEnde54`) eine Ausfertigung vorgelegt hat (`nachgekommen54e`); sonst ist Z 1 erfüllt, sobald die Frist am Stichtag abgelaufen ist (am letzten Tag noch nicht; im offenen Rahmen `offen`). Eine Vorlage nach dem Stichtag zählt am Stichtag nicht. Stichtag oder Vorlage vor der Zustellung des Auftrags: `none`.
    * @key p54e/abs1/z1 -/
def z1_54e (s : Sicht5b) (k : Fristkalender) (zustellung : KalenderTag) (vorlage : Option (KalenderTag × Form54d)) (stichtag : KalenderTag) :
    Option Wertung :=
  let e := vorlagefristEnde54 k zustellung
  if stichtag.val.toTag < zustellung.val.toTag then none
  else match vorlage with
    | some (v, f) =>
      if v.val.toTag < zustellung.val.toTag then none
      else
        let erfuellt : Wertung :=
          if v.val.toTag ≤ stichtag.val.toTag then Wertung.und (e.rechtzeitig v.val.toTag) (nachgekommen54e s f) else .nein
        some (Wertung.und (Wertung.nicht erfuellt) (Wertung.nicht (e.rechtzeitig stichtag.val.toTag)))
    | none => some (Wertung.nicht (e.rechtzeitig stichtag.val.toTag))

/-- Wie der vorgelegte Titel von den Angaben im Antrag abweicht. -/
inductive Abweichung54e where
  /-- Er stimmt mit sämtlichen Angaben überein. -/
  | keine
  /-- Eine Angabe weicht ab: Zinsen, Nebengebühren, Kosten, ein nicht aufgezeigter Teilbetrag (LG Linz RLI0000004), die Person des Berechtigten (LG Feldkirch RFE0000017), eine nicht erwähnte Berichtigung (LG für ZRS Graz RGZ0000086). -/
  | angaben
  /-- Die Leistung hängt von einer Zug um Zug zu erbringenden Gegenleistung ab, auf die der Antrag nicht hinweist (OGH RS0118934, RS0118935). -/
  | zugUmZug
  /-- Nur der Tag einer nicht erforderlichen, dennoch erteilten Bestätigung ist falsch (LG Eisenstadt RES0000110). -/
  | datumNichtErforderlicherBestaetigung
  deriving DecidableEq, Repr

/-- **§ 54e Abs 1 Z 2 (je Sicht):** Stimmt der Titel nicht mit sämtlichen Angaben überein? Keine Abweichung `nein`; abweichende Angaben und die verschwiegene Zug-um-Zug-Verpflichtung `ja` (OGH RS0118935). Das falsche Datum einer nicht erforderlichen Bestätigung: nach dem **Wortlaut** `ja` (‚sämtlichen‘ Angaben), nach der **Rechtsprechung** zweiter Instanz kein Grund (RES0000110: `nein`).
    * @key p54e/abs1/z2 -/
def z2_54e (s : Sicht5b) : Abweichung54e → Wertung
  | .keine => .nein
  | .angaben => .ja
  | .zugUmZug => .ja
  | .datumNichtErforderlicherBestaetigung => match s with
    | .wortlaut => .ja
    | .rechtsprechung => .nein

/-- **§ 54e Abs 1 (je Sicht):** Ist das Exekutionsverfahren unter Aufhebung aller vollzogenen Exekutionsakte ‚auch dann‘ einzustellen? Bei Z 1 (`z1`, etwa aus `z1_54e`) oder Z 2 (`z2_54e`), Kleene-‚oder‘: `besteht`; sonst sagt § 54e nichts (andere Gründe nach § 39).
    * @key p54e/abs1/satz1 -/
def einstellung54e (s : Sicht5b) (z1 : Wertung) (a : Abweichung54e) : Ausgang :=
  folgeWenn (Wertung.oder z1 (z2_54e s a))

/-- **§ 54e Abs 1 mit § 54c Abs 1 (je Sicht):** Hat der Einspruch mit diesem Grund Erfolg (Einstellung nach § 54e)? Wie `einstellung54e`. Nach der **Rechtsprechung** ist ein Einspruch, der auf einen von Anfang an nicht gedeckten Titel (OGH RS0121802) oder eine nachträgliche Herabsetzung (OGH RS0121801) gestützt ist, abzuweisen, wenn kein Grund des § 54e vorliegt (`ausgeschlossen` statt ‚nicht geregelt‘).
    * @key p54e/abs1/satz1 -/
def einspruchserfolg54e (s : Sicht5b) (g : Grund54c) (z1 : Wertung) (a : Abweichung54e) : Ausgang :=
  let e := einstellung54e s z1 a
  match s, g with
  | .rechtsprechung, .nichtGedeckt => if e = .nichtGeregelt then .ausgeschlossen else e
  | .rechtsprechung, .nachtraeglicheAenderung => if e = .nichtGeregelt then .ausgeschlossen else e
  | _, _ => e

/-- **§ 54e Abs 2 (je Sicht):** Ist die Maßnahme anzuordnen? Tritt der Einstellungsgrund (`grund`, etwa aus `einstellung54e`) nur hinsichtlich eines Teils der Exekution ein, ist sie verhältnismäßig einzuschränken; gerechnet wie § 41 Abs 1 (`Einstellung39.massnahme41`). Bei der verschwiegenen Zug-um-Zug-Verpflichtung ist Abs 2 nach der **Rechtsprechung** unanwendbar (OGH RS0118934): die Exekution ist als ganze einzustellen.
    * @key p54e/abs2 -/
def massnahme54e (s : Sicht5b) (a : Abweichung54e) (grund : Ausgang) (u : Umfang41) (m : Massnahme41) : Ausgang :=
  match s, a with
  | .rechtsprechung, .zugUmZug => Einstellung39.massnahme41 grund .ganz m
  | _, _ => Einstellung39.massnahme41 grund u m

/-! ## Ausdehnung (§ 54f) -/

/-- Wie weit das beantragte Exekutionsmittel schon bewilligt ist. -/
inductive Stand54f where
  /-- Noch nicht bewilligt (ein weiteres Exekutionsmittel). -/
  | nichtBewilligt
  /-- Bewilligt, die Exekution damit ist noch anhängig. -/
  | bewilligtAnhaengig
  /-- Bewilligt, die Exekution damit ist aber beendet oder eingestellt (LG für ZRS Graz RGZ0000098). -/
  | bewilligtBeendet
  deriving DecidableEq, Repr

/-- **§ 54f Satz 1 (je Sicht):** Ist die Exekution auf das Exekutionsmittel auszudehnen? Auf Antrag des Gläubigers (`antrag`) in einem Exekutionsverfahren zur Hereinbringung einer Geldforderung (`geldforderung`), auf ein Mittel auf bewegliches Vermögen (nicht `Exekutionspaket19.Exekutionsart19.unbeweglich`), während das Verfahren anhängig ist (Wertung; nach RGZ0000098 bewilligt und nicht eingestellt oder beendet): für ein weiteres, noch nicht bewilligtes Mittel `besteht`. Ein schon bewilligtes Mittel fällt unter Satz 2 (‚nicht geregelt‘ für die Ausdehnung); ein bewilligtes, aber beendetes Mittel ist nach der **Rechtsprechung** zweiter Instanz ein weiteres (RGZ0000098 Punkt 4: Ausdehnung). Sonst sagt Satz 1 nichts.
    * @key p54f/t1/satz1 -/
def ausdehnung54f (s : Sicht5b) (antrag geldforderung : Bool) (anhaengig : Wertung) (art : Exekutionsart19) (st : Stand54f) : Ausgang :=
  if !(antrag && geldforderung) || art == .unbeweglich then .nichtGeregelt
  else match st, s with
    | .nichtBewilligt, _ => folgeWenn anhaengig
    | .bewilligtBeendet, .rechtsprechung => folgeWenn anhaengig
    | _, _ => .nichtGeregelt

/-- **§ 54f Satz 2 (je Sicht):** Ist der Antrag als Antrag auf neuerlichen Vollzug zu verstehen? ‚Soweit die Exekution schon bewilligt wurde‘ (Voraussetzungen wie Satz 1): für ein bewilligtes Mittel `besteht`, nach dem **Wortlaut** auch für ein beendetes; nach der **Rechtsprechung** ist ein beendetes ein weiteres Mittel (RGZ0000098: ‚nicht geregelt‘ hier). Für ein nicht bewilligtes Mittel sagt Satz 2 nichts.
    * @key p54f/t1/satz2 -/
def neuerlicherVollzug54f (s : Sicht5b) (antrag geldforderung : Bool) (anhaengig : Wertung) (art : Exekutionsart19) (st : Stand54f) : Ausgang :=
  if !(antrag && geldforderung) || art == .unbeweglich then .nichtGeregelt
  else match st, s with
    | .bewilligtAnhaengig, _ => folgeWenn anhaengig
    | .bewilligtBeendet, .wortlaut => folgeWenn anhaengig
    | _, _ => .nichtGeregelt

/-! ## Verfahrensgrundsätze (§ 55) -/

/-- **§ 55 Abs 1 Satz 1:** Ist vor der Entscheidung oder Verfügung eine mündliche Verhandlung erforderlich? ‚ohne vorherige mündliche Verhandlung‘ (`ausgeschlossen`), ‚soweit in diesem Gesetz nicht etwas anderes geboten ist‘ (Wertung): dann sagt Satz 1 nichts.
    * @key p55/abs1/satz1 -/
def verhandlung55 (anderesGeboten : Wertung) : Ausgang :=
  ausschlussWenn (Wertung.nicht anderesGeboten)

/-- Was eine Einvernehmung nach § 55 Abs 1 Satz 2 bis 4 nicht erfordert. -/
inductive Erfordernis55 where
  /-- Die Einhaltung der für mündliche Verhandlungen geltenden Vorschriften (Satz 2). -/
  | vorschriftenDerVerhandlung
  /-- Die gleichzeitige Anwesenheit der übrigen einzuvernehmenden Personen (Satz 3). -/
  | gleichzeitigeAnwesenheit
  /-- Die Aufnahme eines Protokolls (Satz 3). -/
  | protokoll
  /-- Gelegenheit, sich über die Erklärungen der übrigen Personen zu äußern (Satz 4). -/
  | aeusserungZuDenErklaerungenAnderer
  deriving DecidableEq, Repr

/-- **§ 55 Abs 1 Satz 2 bis 4:** Erfordert eine vom Gesetz angeordnete Einvernehmung das? Nein (`ausgeschlossen`) für alle vier: ‚nicht gebunden‘, ‚ohne gleichzeitige Anwesenheit‘, ‚ohne Aufnahme eines Protokolles‘, ‚Ebensowenig erfordert‘. Für eine nicht vom Gesetz angeordnete Einvernehmung sagen die Sätze nichts.
    * @key p55/abs1/satz2
    * @key p55/abs1/satz3
    * @key p55/abs1/satz4 -/
def erfordernis55 (vomGesetzAngeordnet : Bool) (e : Erfordernis55) : Ausgang :=
  if vomGesetzAngeordnet then
    match e with
    | .vorschriftenDerVerhandlung | .gleichzeitigeAnwesenheit | .protokoll | .aeusserungZuDenErklaerungenAnderer => .ausgeschlossen
  else .nichtGeregelt

/-- Die Form, in der die Einvernehmung geschehen ist. -/
inductive Form55 where
  /-- Durch das Abfordern schriftlicher Äußerungen. -/
  | schriftlich
  /-- Mündlich, mit Protokoll oder kurzem schriftlichem Aktenvermerk über das Ergebnis. -/
  | muendlichBeurkundet
  /-- Mündlich, ohne Protokoll und ohne Aktenvermerk. -/
  | muendlichOhneVermerk
  deriving DecidableEq, Repr

/-- **§ 55 Abs 1 Satz 3:** Genügt die Form einer vom Gesetz angeordneten Einvernehmung? Schriftlich oder mündlich mit Protokoll oder Aktenvermerk (‚es genügt ein kurzer schriftlicher Aktenvermerk‘): `besteht`. Mündlich ohne jede Aufzeichnung sagt der Satz nichts; ebenso für eine nicht vom Gesetz angeordnete Einvernehmung.
    * @key p55/abs1/satz3 -/
def form55 (vomGesetzAngeordnet : Bool) (f : Form55) : Ausgang :=
  if vomGesetzAngeordnet && f != .muendlichOhneVermerk then .besteht else .nichtGeregelt

/-- **§ 55 Abs 1 Satz 5 und 6:** Ist der Vertrauensperson die Anwesenheit bei der mündlichen Einvernahme der Partei zu gestatten? Bei mündlicher Einvernahme auf Verlangen der Partei `besteht` (Satz 5). Untersagt das Gericht die Anwesenheit (Tatsache, die Befugnis allein genügt nicht), ist sie bei begründeter Besorgnis des Missbrauchs (Wertung) `ausgeschlossen` (Satz 6); ohne solche Besorgnis bleibt das Recht nach Satz 5 (`besteht`). Ohne Verlangen oder bei schriftlicher Einvernehmung sagen die Sätze nichts.
    * @key p55/abs1/satz5
    * @key p55/abs1/satz6 -/
def vertrauensperson55 (muendlich verlangt untersagt : Bool) (besorgnis : Wertung) : Ausgang :=
  if !(muendlich && verlangt) then .nichtGeregelt
  else if untersagt then
    match besorgnis with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  else .besteht

/-- **§ 55 Abs 2 Satz 1:** Darf das Gericht den Umstand seiner Entscheidung über den Antrag zugrunde legen? Alle wesentlichen Umstände ‚sind von dem Antragsteller zu beweisen‘: Für einen wesentlichen Umstand ist der Beweis notwendige Bedingung (nicht bewiesen: `ausgeschlossen`; bewiesen: ‚nicht geregelt‘). Für einen unwesentlichen sagt Satz 1 nichts.
    * @key p55/abs2/satz1 -/
def beweis55 (wesentlich : Bool) (bewiesen : Wertung) : Ausgang :=
  if wesentlich then notwendigeBedingung bewiesen else .nichtGeregelt

/-- **§ 55 Abs 2 Satz 2:** Kann das Gericht vor der Beschlussfassung die Einvernehmung der Parteien oder Beteiligten anordnen und sie zur Beibringung von Beweisen auffordern? Verlangt das Gesetz die Einvernehmung, gilt dieses (Satz 2 sagt nichts). Sonst: ‚Ausgenommen den Antrag auf Bewilligung der Exekution‘ (`ausgeschlossen`); bei anderen Beschlussfassungen Befugnis (`besteht`).
    * @key p55/abs2/satz2 -/
def einvernehmungAnordnen55 (vomGesetzVerlangt bewilligungsantrag : Bool) : Ausgang :=
  if vomGesetzVerlangt then .nichtGeregelt
  else if bewilligungsantrag then .ausgeschlossen
  else .besteht

/-- **§ 55 Abs 3 (je Sicht):** Kann das Gericht Aufklärungen ohne Vermittlung der Parteien einholen und von Amts wegen Erhebungen pflegen (Befugnis)? Nach dem **Wortlaut** `besteht`, auch beim Bewilligungsantrag (Abs 3 nennt keine Ausnahme). Nach der **Rechtsprechung** beim Bewilligungsantrag keine weiteren Erhebungen (OGH RS0000035: `ausgeschlossen`), außer zu den Voraussetzungen der Vollstreckbarkeit (OGH RS0001639: von Amts wegen zu prüfen, `besteht`).
    * @key p55/abs3 -/
def erhebungen55 (s : Sicht5b) (bewilligungsantrag vollstreckbarkeit : Bool) : Ausgang :=
  match s with
  | .wortlaut => .besteht
  | .rechtsprechung => if bewilligungsantrag && !vollstreckbarkeit then .ausgeschlossen else .besteht

/-- **§ 55 Abs 3 (je Sicht):** Ist das Gericht zu solchen Erhebungen verpflichtet? Nach dem **Wortlaut** ‚kann‘ (keine Pflicht: ‚nicht geregelt‘). Nach der **Rechtsprechung** wird die Befugnis zur Pflicht, wenn eine verlässliche Klärung die Stellungnahme des Antragsgegners erfordert (OGH RS0016150) oder von Amts wegen zu berücksichtigende Tatsachen zu klären sind (OGH RS0002099): je eine Wertung, Kleene-‚oder‘, `besteht`.
    * @key p55/abs3 -/
def pflicht55 (s : Sicht5b) (stellungnahmeErforderlich vonAmtsWegenZuBeruecksichtigen : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => folgeWenn (Wertung.oder stellungnahmeErforderlich vonAmtsWegenZuBeruecksichtigen)

/-! ## Sätze -/

/-- Ein Antrag im vereinfachten Bewilligungsverfahren für die Beispiele: Fahrnisexekution, 1 000 Euro Rückstand, sofort fällig, inländisches Urteil, keine Bescheinigung.
    * Keine Stelle des Gesetzes; Beispiel. -/
def musterAntrag54b : Antrag54b :=
  ⟨.mittel [.fahrnis], 100000, 0, 0, .sofort, false, false, .inland, .urteil .ja .nein, false, .nein⟩

/-- **§ 54b Abs 1 Z 1:** Fahrnis und Forderung `ja`; nur unbewegliches `nein`; gemischt `offen`; Paket ohne anderes `ja`, mit anderem `offen`; erweitertes Paket `ja`; leere Liste `none`. -/
theorem z1_54b_beispiele :
    z1_54b (.mittel [.fahrnis, .bezugGenannt]) = some .ja ∧ z1_54b (.mittel [.unbeweglich]) = some .nein ∧
    z1_54b (.mittel [.fahrnis, .unbeweglich]) = some .offen ∧ z1_54b (.ohneMittel true) = some .ja ∧
    z1_54b (.ohneMittel false) = some .offen ∧ z1_54b (.erweitert true) = some .ja ∧
    z1_54b (.erweitert false) = some .offen ∧ z1_54b (.mittel []) = none := by decide

/-- **§ 54b Abs 1 Z 2, Grenze (je Sicht):** Rückstand 50 000 Euro: `ja`, um einen Cent mehr `nein`. Kosten zählen nur, wenn sie allein Gegenstand sind: 40 000 Euro Kosten neben 1 Cent Kapital zählen nicht, allein 50 000,01 Euro `nein`. Nach der Rechtsprechung zählt die dreifache Jahresleistung: Rückstand 1 Cent und Jahresleistung 16 666,66 Euro `ja`, 16 666,67 Euro `nein`; nach dem Wortlaut beide `ja`. Nichts hereinzubringen: `none`. -/
theorem kapital54b_grenze :
    z2_54b .wortlaut 5000000 0 0 = some .ja ∧ z2_54b .wortlaut 5000001 0 0 = some .nein ∧
    z2_54b .wortlaut 1 0 4000000 = some .ja ∧ z2_54b .wortlaut 0 0 5000001 = some .nein ∧
    z2_54b .wortlaut 0 0 5000000 = some .ja ∧
    z2_54b .rechtsprechung 1 1666666 0 = some .ja ∧ z2_54b .rechtsprechung 1 1666667 0 = some .nein ∧
    z2_54b .wortlaut 1 1666667 0 = some .ja ∧ z2_54b .wortlaut 0 1666667 0 = some .ja ∧
    z2_54b .rechtsprechung 0 1666667 0 = some .nein ∧
    kapital54b .rechtsprechung 0 0 0 = none ∧ kapital54b .wortlaut 0 0 0 = none := by decide

/-- **§ 54b Abs 1 Z 3 mit § 7 Abs 2 Satz 2 (für alle Termine und Wertungen):** Ist Z 3 erfüllt, verlangt § 7 Abs 2 Satz 2 keine Urkunden (`Bewilligung7.urkundenbeweis7` ‚nicht geregelt‘); verlangt er sie, ist Z 3 nicht erfüllt. -/
theorem z3_54b_und_7 (t : Termin7) (v a : Bool) (u : Wertung) :
    (z3_54b t v a = true → Bewilligung7.urkundenbeweis7 t v u = .nichtGeregelt) ∧
    (Bewilligung7.urkundenbeweis7 t v u ≠ .nichtGeregelt → z3_54b t v a = false) := by
  unfold z3_54b Bewilligung7.urkundenbeweis7
  cases h : Bewilligung7.ohneKalender7 t <;> cases v <;> cases a <;> cases u <;> simp [notwendigeBedingung]

/-- **§ 54b Abs 1 Z 3:** Sofort vollstreckbarer Titel ohne andere Urkunde: erfüllt; Termin nach einer Tatsache, Vollstreckbarkeit von einer Tatsache oder eine andere Urkunde: nicht erfüllt. -/
theorem z3_54b_beispiele :
    z3_54b .sofort false false = true ∧ z3_54b (.nachTatsache (kt 2026 12 1) 14) false false = false ∧
    z3_54b .sofort true false = false ∧ z3_54b .sofort false true = false := by decide

/-- **§ 54b Abs 1 Z 4 mit § 2 Abs 2 (für alle Akte):** Ein Titel, der nach § 2 Abs 2 ohne gesonderte Vollstreckbarerklärung zu vollstrecken ist, erfüllt Z 4; ebenso jeder inländische. -/
theorem z4_54b_nach_2 (a : Akt1) (e : Bool) :
    z4_54b .auslandOhneVollstreckbarerklaerung a e = true ∧ z4_54b .inland a e = true := by
  simp [z4_54b, Exekutionstitel1.gleichstellung2]

/-- **§ 54b Abs 1 Z 4:** Sonstiger ausländischer Titel nur mit Vollstreckbarerklärung; Schiedsspruch einer dem Inland unterstellten Stelle im Ausland (von § 2 Abs 1 nicht erfasst) ohne Erklärung nicht, ein Urteil dort schon. -/
theorem z4_54b_beispiele :
    z4_54b .auslandSonst (.urteil .ja .nein) true = true ∧ z4_54b .auslandSonst (.urteil .ja .nein) false = false ∧
    z4_54b .auslandUnterInlaendischerBehoerde (.schiedsspruch .ja) false = false ∧
    z4_54b .auslandUnterInlaendischerBehoerde (.urteil .ja .nein) false = true := by decide

/-- **§ 54b Abs 1 (je Sicht):** Der Musterantrag: vereinfacht (`besteht`). Bescheinigung der Entziehung: ‚nicht geregelt‘, offen: `offen`. Kapital 50 000,01 Euro: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen` (RWZ0000023). Andere Urkunde verlangt oder ausländischer Titel ohne Erklärung: ‚nicht geregelt‘. Leere Liste der Mittel: `none`. -/
theorem vereinfacht54b_beispiele :
    vereinfacht54b .wortlaut musterAntrag54b = some .besteht ∧
    vereinfacht54b .rechtsprechung musterAntrag54b = some .besteht ∧
    vereinfacht54b .wortlaut { musterAntrag54b with entziehungBescheinigt := .ja } = some .nichtGeregelt ∧
    vereinfacht54b .wortlaut { musterAntrag54b with entziehungBescheinigt := .offen } = some .offen ∧
    vereinfacht54b .wortlaut { musterAntrag54b with rueckstand := 5000001 } = some .nichtGeregelt ∧
    vereinfacht54b .rechtsprechung { musterAntrag54b with rueckstand := 5000001 } = some .ausgeschlossen ∧
    vereinfacht54b .wortlaut { musterAntrag54b with andereUrkunde := true } = some .nichtGeregelt ∧
    vereinfacht54b .rechtsprechung { musterAntrag54b with andereUrkunde := true } = some .nichtGeregelt ∧
    vereinfacht54b .wortlaut { musterAntrag54b with ort := .auslandSonst } = some .nichtGeregelt ∧
    vereinfacht54b .wortlaut { musterAntrag54b with antrag := .mittel [.unbeweglich] } = some .nichtGeregelt ∧
    vereinfacht54b .wortlaut { musterAntrag54b with antrag := .mittel [] } = none ∧
    vereinfachtBeide54b { musterAntrag54b with antrag := .mittel [] } = none := by decide

/-- **§ 54b Abs 1 Z 2, Unterhalt (je Sicht, RWZ0000023):** Rückstand 1 000 Euro, laufender Unterhalt mit 20 000 Euro Jahresleistung: nach dem Wortlaut vereinfacht (`besteht`), nach der Rechtsprechung zur früheren Fassung nicht (61 000 Euro: `ausgeschlossen`); beide `offen`. -/
theorem vereinfacht54b_unterhalt :
    vereinfacht54b .wortlaut { musterAntrag54b with jahresleistung := 2000000 } = some .besteht ∧
    vereinfacht54b .rechtsprechung { musterAntrag54b with jahresleistung := 2000000 } = some .ausgeschlossen ∧
    vereinfachtBeide54b { musterAntrag54b with jahresleistung := 2000000 } = some .offen ∧
    vereinfachtBeide54b musterAntrag54b = some .besteht := by decide

/-- **§ 54b Abs 2 Z 1 mit § 7 Abs 1 (für alle Angaben):** Hat der Antrag die Angaben vollständig, ist die Bewilligung nach § 7 Abs 1 nicht ausgeschlossen (`Bewilligung7.bestimmt7` ‚nicht geregelt‘); fehlt eine Angabe, fehlen die Angaben nach Z 1 und die Bewilligung ist nach § 7 Abs 1 ausgeschlossen. -/
theorem angaben54b_und_7 (a : Bestimmtheit7) (b t : Bool) :
    (angaben54b a b t = .ja → Bewilligung7.bestimmt7 false a a = .nichtGeregelt) ∧
    (a.alle = .nein → angaben54b a b t = .nein ∧ Bewilligung7.bestimmt7 false a a = .ausgeschlossen) := by
  unfold angaben54b Bewilligung7.bestimmt7
  cases h : a.alle <;> cases b <;> cases t <;> simp [Wertung.und, Wertung.ofBool, notwendigeBedingung]

/-- **§ 54b Abs 2 Z 1:** Ohne vorgesehene Bestätigung braucht es keinen Tag (RES0000110); mit vorgesehener Bestätigung ohne Tag fehlen die Angaben. -/
theorem angaben54b_beispiele :
    angaben54b ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ true true = .ja ∧
    angaben54b ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ true false = .nein ∧
    angaben54b ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ false false = .ja ∧
    angaben54b ⟨.ja, .ja, .ja, .ja, .offen, .ja⟩ false false = .offen := by decide

/-- **§ 54b Abs 2 Z 2 und Z 3 (je Sicht):** Keine Ausfertigung nötig; Grundlage nur die Angaben (vorgelegter Titel: Wortlaut `ausgeschlossen`, Rechtsprechung `besteht`); bei Abweichung vom vorgelegten Titel nach der Rechtsprechung Abweisung, keine Teilbewilligung (RWZ0000094); Aufforderung bei Bedenken aus den Angaben oder gerichtsbekannten Tatsachen. -/
theorem grundlage54b_sichten :
    ausfertigung54b true = .ausgeschlossen ∧ ausfertigung54b false = .nichtGeregelt ∧
    grundlage54b .wortlaut .angaben = .besteht ∧ grundlage54b .rechtsprechung .angaben = .besteht ∧
    grundlage54b .wortlaut .vorgelegterTitel = .ausgeschlossen ∧ grundlage54b .rechtsprechung .vorgelegterTitel = .besteht ∧
    grundlage54b .wortlaut .andere = .ausgeschlossen ∧ grundlage54b .rechtsprechung .andere = .ausgeschlossen ∧
    vorgelegterTitel54b .rechtsprechung .ja .abweisung = .besteht ∧
    vorgelegterTitel54b .rechtsprechung .ja .teilbewilligung = .ausgeschlossen ∧
    vorgelegterTitel54b .rechtsprechung .nein .abweisung = .nichtGeregelt ∧
    vorgelegterTitel54b .rechtsprechung .nein .teilbewilligung = .nichtGeregelt ∧
    vorgelegterTitel54b .wortlaut .ja .abweisung = .nichtGeregelt ∧
    vorgelegterTitel54b .wortlaut .ja .teilbewilligung = .nichtGeregelt ∧
    aufforderung54b .nein .ja = .besteht ∧ aufforderung54b .ja .nein = .besteht ∧
    aufforderung54b .nein .nein = .nichtGeregelt ∧ aufforderung54b .nein .offen = .offen := by decide

/-- **§ 54c Abs 1 (je Sicht):** Gegen eine Bewilligung im vereinfachten Verfahren: fehlender Titel, nicht deckender Titel und Abweichung `besteht`; anderer Grund `ausgeschlossen` (RS0132804); nachträgliche Änderung Wortlaut `offen`, Rechtsprechung `ausgeschlossen` (RS0121801). Ordentliche Bewilligung oder nicht der Verpflichtete: ‚nicht geregelt‘. -/
theorem einspruch54c_beispiele :
    einspruch54c .wortlaut true true .titelFehlt = .besteht ∧ einspruch54c .wortlaut true true .nichtGedeckt = .besteht ∧
    einspruch54c .rechtsprechung true true .abweichung = .besteht ∧ einspruch54c .wortlaut true true .anderer = .ausgeschlossen ∧
    einspruch54c .wortlaut true true .nachtraeglicheAenderung = .offen ∧
    einspruch54c .rechtsprechung true true .nachtraeglicheAenderung = .ausgeschlossen ∧
    einspruch54c .wortlaut false true .titelFehlt = .nichtGeregelt ∧ einspruch54c .wortlaut true false .titelFehlt = .nichtGeregelt := by decide

/-- **§ 54c Abs 2, Feiertag:** Zustellung am Dienstag, 24. 11. 2026; das rechnerische Ende ist Dienstag, 8. 12. (Feiertag). Einspruch am Tag der Zustellung und am 8. 12. `ja`, am 9. 12. `offen` (Rahmen bis § 126 ZPO), am 10. 12. `nein`; am Vortag der Zustellung `none`. Ein anderer Rechtsbehelf mit den Mängeln am 8. 12. ist als Einspruch zu behandeln, am 10. 12. nicht, ohne die Mängel nie. -/
theorem rechtzeitig54c_feiertag :
    rechtzeitig54c kalender2026 (kt 2026 11 24) (kt 2026 11 24) = some .ja ∧
    rechtzeitig54c kalender2026 (kt 2026 11 24) (kt 2026 12 8) = some .ja ∧
    rechtzeitig54c kalender2026 (kt 2026 11 24) (kt 2026 12 9) = some .offen ∧
    rechtzeitig54c kalender2026 (kt 2026 11 24) (kt 2026 12 10) = some .nein ∧
    rechtzeitig54c kalender2026 (kt 2026 11 24) (kt 2026 11 23) = none ∧
    alsEinspruch54c kalender2026 (kt 2026 11 24) (kt 2026 12 8) true = some .besteht ∧
    alsEinspruch54c kalender2026 (kt 2026 11 24) (kt 2026 12 10) true = some .nichtGeregelt ∧
    alsEinspruch54c kalender2026 (kt 2026 11 24) (kt 2026 12 9) true = some .offen ∧
    alsEinspruch54c kalender2026 (kt 2026 11 24) (kt 2026 12 8) false = some .nichtGeregelt ∧
    alsEinspruch54c kalender2026 (kt 2026 11 24) (kt 2026 11 23) true = none := by decide

/-- **§ 54c Abs 2 mit § 126 ZPO und § 78 Abs 2 Z 3 EO (für alle Kalender und Tage):** Das späteste Ende der Einspruchsfrist ist das Ende nach § 126 Abs 2 ZPO ohne Hemmung nach § 222 ZPO (`ZPO.Fristberechnung125.notfristEndeImVerfahren` außerhalb eines Rechtsmittelverfahrens); der Rahmen ist derselbe wie `ZPO.Bevollmaechtigte34.tagesfristEndeOffen`. -/
theorem einspruchsfrist54c_spaet_wie_126 (k : Fristkalender) (z : KalenderTag) (a : ZPO.Fristberechnung125.Verfahrensart222) (g : Bool) :
    einspruchsfristEnde54c k z = ZPO.Bevollmaechtigte34.tagesfristEndeOffen k z.val.toTag 14 ∧
    (einspruchsfristEnde54c k z).spaet = (ZPO.Fristberechnung125.notfristEndeImVerfahren k .anderes a g z.val.toTag 14).spaet := by
  have h1 : einspruchsfristEnde54c k z = ZPO.Bevollmaechtigte34.tagesfristEndeOffen k z.val.toTag 14 :=
    Mitwirkung27a.rahmen7_wie_tagesfrist27a k z.val.toTag 14
  refine ⟨h1, ?_⟩
  rw [h1]
  have h2 := ZPO.Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k z.val.toTag 14
  have haus : ∀ f s : Tag, (Ende.aus f s).spaet = s := by
    intro f s; unfold Ende.aus; split <;> simp_all [Ende.spaet]
  simp only [ZPO.Bevollmaechtigte34.tagesfristEndeOffen, haus, ZPO.Fristberechnung125.notfristEndeImVerfahren,
    ZPO.Fristberechnung125.hemmung222]
  simp [h2, Ende.spaet]

/-- **§ 54c Abs 3:** Einspruch erhoben, Verwertung steht an, nicht rechtskräftig entschieden: innehalten (`besteht`); vor der Verwertung oder nach rechtskräftiger Entscheidung hemmt der Einspruch nicht (`ausgeschlossen`); ohne Einspruch ‚nicht geregelt‘. -/
theorem innehalten54c_beispiele :
    innehalten54c true true false = .besteht ∧ innehalten54c true false false = .ausgeschlossen ∧
    innehalten54c true true true = .ausgeschlossen ∧ innehalten54c false true false = .nichtGeregelt := by decide

/-- **§ 54d (je Sicht):** Rechtzeitiger Einspruch: Vorlageauftrag `besteht`, Prüfung auf andere Art `besteht`. Rückstandsausweis enthalten: nach der Rechtsprechung kein Vorlageauftrag (RWZ0000047: `ausgeschlossen`), die Prüfung auf andere Art bleibt; nach dem Wortlaut `besteht`. Kein rechtzeitiger Einspruch: ‚nicht geregelt‘; offen: `offen`. -/
theorem pruefung54d_sichten :
    pruefung54d .wortlaut .ja false .vorlageauftrag = .besteht ∧ pruefung54d .rechtsprechung .ja false .vorlageauftrag = .besteht ∧
    pruefung54d .wortlaut .ja true .vorlageauftrag = .besteht ∧ pruefung54d .rechtsprechung .ja true .vorlageauftrag = .ausgeschlossen ∧
    pruefung54d .rechtsprechung .ja true .andereArt = .besteht ∧ pruefung54d .wortlaut .ja false .andereArt = .besteht ∧
    pruefung54d .wortlaut .nein false .vorlageauftrag = .nichtGeregelt ∧ pruefung54d .rechtsprechung .offen false .vorlageauftrag = .offen ∧
    pruefung54d .rechtsprechung .nein true .andereArt = .nichtGeregelt := by decide

/-- **§ 54e Abs 1 Z 1, Feiertag:** Zustellung des Vorlageauftrags am Donnerstag, 3. 12. 2026; das rechnerische Ende ist Dienstag, 8. 12. (Feiertag). Vorlage einer Ausfertigung am Tag der Zustellung oder am 8. 12.: `nein`; am 9. 12. `offen`; am 10. 12. `ja`. Ohne Vorlage am Stichtag 8. 12. `nein` (die Frist läuft), am 9. 12. `offen`, am 10. 12. `ja`. Vorlage am 11. 12., Stichtag 10. 12.: zählt noch nicht (`ja`). Stichtag am Tag der Zustellung ohne Vorlage: `nein`. Stichtag oder Vorlage vor der Zustellung: `none`. -/
theorem z1_54e_feiertag :
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 3, .ausfertigung)) (kt 2026 12 15) = some .nein ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 8, .ausfertigung)) (kt 2026 12 15) = some .nein ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 9, .ausfertigung)) (kt 2026 12 15) = some .offen ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 10, .ausfertigung)) (kt 2026 12 15) = some .ja ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) none (kt 2026 12 8) = some .nein ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) none (kt 2026 12 9) = some .offen ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) none (kt 2026 12 10) = some .ja ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 11, .ausfertigung)) (kt 2026 12 10) = some .ja ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) none (kt 2026 12 3) = some .nein ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) none (kt 2026 12 2) = none ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 2, .ausfertigung)) (kt 2026 12 10) = none := by decide

/-- **§ 54e Abs 1 Z 1, Kopie (je Sicht):** Kopie am 4. 12., Stichtag 15. 12.: nach dem Wortlaut nicht nachgekommen (`ja`), nach der Rechtsprechung `offen` (RWZ0000139 gegen RFE0000027). Stichtag 7. 12. (Frist läuft): `nein`. -/
theorem z1_54e_kopie :
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 4, .kopie)) (kt 2026 12 15) = some .ja ∧
    z1_54e .rechtsprechung kalender2026 (kt 2026 12 3) (some (kt 2026 12 4, .kopie)) (kt 2026 12 15) = some .offen ∧
    z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 4, .kopie)) (kt 2026 12 7) = some .nein ∧
    z1_54e .rechtsprechung kalender2026 (kt 2026 12 3) (some (kt 2026 12 4, .ausfertigung)) (kt 2026 12 15) = some .nein := by decide

/-- **§ 54e Abs 1 (je Sicht):** Z 1 erfüllt: einzustellen. Abweichung der Angaben oder verschwiegenes Zug um Zug: einzustellen. Falsches Datum einer nicht erforderlichen Bestätigung: Wortlaut `besteht`, Rechtsprechung ‚nicht geregelt‘ (RES0000110). Kein Grund: ‚nicht geregelt‘; Z 1 offen: `offen`. -/
theorem einstellung54e_beispiele :
    einstellung54e .wortlaut .ja .keine = .besteht ∧ einstellung54e .wortlaut .nein .angaben = .besteht ∧
    einstellung54e .rechtsprechung .nein .zugUmZug = .besteht ∧
    einstellung54e .wortlaut .nein .datumNichtErforderlicherBestaetigung = .besteht ∧
    einstellung54e .rechtsprechung .nein .datumNichtErforderlicherBestaetigung = .nichtGeregelt ∧
    einstellung54e .wortlaut .nein .keine = .nichtGeregelt ∧ einstellung54e .wortlaut .offen .keine = .offen ∧
    einstellung54e .rechtsprechung .offen .angaben = .besteht := by decide

/-- **§§ 54c bis 54e, Ablauf:** Zustellung der Bewilligung am 24. 11. 2026, Einspruch am 1. 12. (rechtzeitig) wegen fehlenden Titels: Vorlageauftrag; zugestellt am 3. 12., keine Vorlage bis 10. 12.: Einstellung (`besteht`). Vorlage einer übereinstimmenden Ausfertigung am 7. 12.: ‚nicht geregelt‘. -/
theorem ablauf54c_54e :
    rechtzeitig54c kalender2026 (kt 2026 11 24) (kt 2026 12 1) = some .ja ∧
    einspruch54c .wortlaut true true .titelFehlt = .besteht ∧
    pruefung54d .wortlaut .ja false .vorlageauftrag = .besteht ∧
    (z1_54e .wortlaut kalender2026 (kt 2026 12 3) none (kt 2026 12 10)).map (fun z => einspruchserfolg54e .wortlaut .titelFehlt z .keine)
      = some .besteht ∧
    (z1_54e .wortlaut kalender2026 (kt 2026 12 3) (some (kt 2026 12 7, .ausfertigung)) (kt 2026 12 10)).map
      (fun z => einspruchserfolg54e .wortlaut .titelFehlt z .keine) = some .nichtGeregelt := by decide

/-- **RS0121802 und RS0121801 mit § 39 Abs 1 Z 10 (je Sicht):** Titel rechtzeitig vorgelegt und übereinstimmend, aber von Anfang an nicht deckend: nach dem Wortlaut gibt § 54e nichts (‚nicht geregelt‘), nach der Rechtsprechung ist der Einspruch abzuweisen (`ausgeschlossen`); ebenso bei nachträglicher Herabsetzung. Liegt Z 1 vor, wird auch nach der Rechtsprechung eingestellt. Die Einstellung von Amts wegen nach § 39 Abs 1 Z 10 bleibt für alle Sichten, Kalender und Tage (`Einstellung39.einstellung39`; Folgerung aus beiden Paragraphen). -/
theorem nichtGedeckt54e_und_39 (s : Sicht5b) (k : Fristkalender) (b t : KalenderTag) :
    einspruchserfolg54e .wortlaut .nichtGedeckt .nein .keine = .nichtGeregelt ∧
    einspruchserfolg54e .rechtsprechung .nichtGedeckt .nein .keine = .ausgeschlossen ∧
    einspruchserfolg54e .rechtsprechung .nachtraeglicheAenderung .nein .keine = .ausgeschlossen ∧
    einspruchserfolg54e .rechtsprechung .nichtGedeckt .ja .keine = .besteht ∧
    einspruchserfolg54e .rechtsprechung .nichtGedeckt .offen .keine = .offen ∧
    einspruchserfolg54e .rechtsprechung .titelFehlt .nein .keine = .nichtGeregelt ∧
    Einstellung39.einstellung39 s k b t (.z10 .nein .ja) .vonAmtsWegen = .besteht := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  cases s <;> rfl

/-- **§ 54e Abs 2 (je Sicht):** Einstellungsgrund für einen Teil des Anspruchs (etwa einen von mehreren Titeln, RLI0000005): nach dem Wortlaut Einschränkung (`besteht`), Einstellung `ausgeschlossen`, wie § 41 Abs 1. Bei verschwiegener Zug-um-Zug-Verpflichtung nach der Rechtsprechung Einstellung der ganzen Exekution (RS0118934), keine Einschränkung. -/
theorem massnahme54e_zugUmZug :
    massnahme54e .wortlaut .angaben .besteht .teilDesAnspruchs .einschraenkung = .besteht ∧
    massnahme54e .wortlaut .angaben .besteht .teilDesAnspruchs .einstellung = .ausgeschlossen ∧
    massnahme54e .rechtsprechung .angaben .besteht .teilDesAnspruchs .einschraenkung = .besteht ∧
    massnahme54e .wortlaut .zugUmZug .besteht .teilDesAnspruchs .einschraenkung = .besteht ∧
    massnahme54e .rechtsprechung .zugUmZug .besteht .teilDesAnspruchs .einstellung = .besteht ∧
    massnahme54e .rechtsprechung .zugUmZug .besteht .teilDesAnspruchs .einschraenkung = .nichtGeregelt ∧
    massnahme54e .wortlaut .angaben .besteht .ganz .einstellung = .besteht ∧
    Einstellung39.massnahme41 .besteht .teilDesAnspruchs .einschraenkung = .besteht := by decide

/-- **§ 54f (je Sicht):** Weiteres Mittel bei anhängigem Verfahren: Ausdehnung; bewilligtes und anhängiges Mittel: neuerlicher Vollzug. Bewilligt, aber beendet: Wortlaut neuerlicher Vollzug, Rechtsprechung Ausdehnung (RGZ0000098). Unbewegliches Vermögen, ohne Antrag oder ohne Geldforderung: ‚nicht geregelt‘. Anhängigkeit offen: `offen`. -/
theorem ausdehnung54f_sichten :
    ausdehnung54f .wortlaut true true .ja .bezugGenannt .nichtBewilligt = .besteht ∧
    neuerlicherVollzug54f .wortlaut true true .ja .bezugGenannt .nichtBewilligt = .nichtGeregelt ∧
    ausdehnung54f .wortlaut true true .ja .fahrnis .bewilligtAnhaengig = .nichtGeregelt ∧
    neuerlicherVollzug54f .rechtsprechung true true .ja .fahrnis .bewilligtAnhaengig = .besteht ∧
    ausdehnung54f .wortlaut true true .ja .fahrnis .bewilligtBeendet = .nichtGeregelt ∧
    neuerlicherVollzug54f .wortlaut true true .ja .fahrnis .bewilligtBeendet = .besteht ∧
    ausdehnung54f .rechtsprechung true true .ja .fahrnis .bewilligtBeendet = .besteht ∧
    neuerlicherVollzug54f .rechtsprechung true true .ja .fahrnis .bewilligtBeendet = .nichtGeregelt ∧
    ausdehnung54f .wortlaut true true .ja .unbeweglich .nichtBewilligt = .nichtGeregelt ∧
    neuerlicherVollzug54f .wortlaut true true .ja .unbeweglich .bewilligtAnhaengig = .nichtGeregelt ∧
    ausdehnung54f .wortlaut false true .ja .fahrnis .nichtBewilligt = .nichtGeregelt ∧
    neuerlicherVollzug54f .wortlaut true false .ja .fahrnis .bewilligtAnhaengig = .nichtGeregelt ∧
    ausdehnung54f .wortlaut true false .ja .fahrnis .nichtBewilligt = .nichtGeregelt ∧
    ausdehnung54f .wortlaut true true .offen .fahrnis .nichtBewilligt = .offen ∧
    ausdehnung54f .wortlaut true true .nein .fahrnis .nichtBewilligt = .nichtGeregelt := by decide

/-- **§ 54f Satz 1 und 2 (für alle Eingaben):** In derselben Sicht bestehen Ausdehnung und neuerlicher Vollzug nie zugleich. -/
theorem ausdehnung54f_nie_beide (s : Sicht5b) (antrag geldforderung : Bool) (anhaengig : Wertung) (art : Exekutionsart19) (st : Stand54f) :
    ¬ (ausdehnung54f s antrag geldforderung anhaengig art st = .besteht ∧
       neuerlicherVollzug54f s antrag geldforderung anhaengig art st = .besteht) := by
  cases s <;> cases st <;> cases antrag <;> cases geldforderung <;> cases anhaengig <;> cases art <;> decide

/-- **§ 54f Satz 2 und OGH RS0000599 (zu § 16):** Ein neuer Fahrnisexekutionsantrag ohne Bezug auf die Vorexekution ist kein Antrag auf neuerlichen Vollzug (`Vollzug16.neuerlicherVollzug16`: `ausgeschlossen`); der Ausdehnungsantrag für das bewilligte Mittel ist es nach § 54f Satz 2 ohne diese Bedingungen (`besteht`). Der Gläubiger wählt den Antrag (RWZ0000228). -/
theorem neuerlicherVollzug54f_und_16 :
    Vollzug16.neuerlicherVollzug16 .nein .ja = .ausgeschlossen ∧
    neuerlicherVollzug54f .wortlaut true true .ja .fahrnis .bewilligtAnhaengig = .besteht ∧
    neuerlicherVollzug54f .rechtsprechung true true .ja .fahrnis .bewilligtAnhaengig = .besteht := by decide

/-- **§ 55 Abs 1 Satz 1 bis 4 und Abs 2:** Keine Verhandlung, soweit nichts anderes geboten; die angeordnete Einvernehmung ist an die Vorschriften der Verhandlung, gleichzeitige Anwesenheit, Protokoll und Äußerung nicht gebunden; schriftlich oder mit Aktenvermerk genügt. Beweis wesentlicher Umstände notwendig; Einvernehmung nach Abs 2 Satz 2 nicht beim Bewilligungsantrag. -/
theorem verfahren55_beispiele :
    verhandlung55 .nein = .ausgeschlossen ∧ verhandlung55 .ja = .nichtGeregelt ∧ verhandlung55 .offen = .offen ∧
    erfordernis55 true .vorschriftenDerVerhandlung = .ausgeschlossen ∧ erfordernis55 true .gleichzeitigeAnwesenheit = .ausgeschlossen ∧
    erfordernis55 true .protokoll = .ausgeschlossen ∧ erfordernis55 true .aeusserungZuDenErklaerungenAnderer = .ausgeschlossen ∧
    erfordernis55 false .protokoll = .nichtGeregelt ∧
    form55 true .schriftlich = .besteht ∧ form55 true .muendlichBeurkundet = .besteht ∧
    form55 true .muendlichOhneVermerk = .nichtGeregelt ∧ form55 false .schriftlich = .nichtGeregelt ∧
    beweis55 true .nein = .ausgeschlossen ∧ beweis55 true .ja = .nichtGeregelt ∧ beweis55 true .offen = .offen ∧
    beweis55 false .nein = .nichtGeregelt ∧
    einvernehmungAnordnen55 false true = .ausgeschlossen ∧ einvernehmungAnordnen55 false false = .besteht ∧
    einvernehmungAnordnen55 true true = .nichtGeregelt := by decide

/-- **§ 55 Abs 1 Satz 5 und 6:** Auf Verlangen bei mündlicher Einvernahme gestattet; untersagt bei begründeter Besorgnis `ausgeschlossen`, ohne Besorgnis bleibt das Recht, offen `offen`; ohne Verlangen oder bei schriftlicher Einvernehmung ‚nicht geregelt‘. -/
theorem vertrauensperson55_beispiele :
    vertrauensperson55 true true false .nein = .besteht ∧ vertrauensperson55 true true true .ja = .ausgeschlossen ∧
    vertrauensperson55 true true true .nein = .besteht ∧ vertrauensperson55 true true true .offen = .offen ∧
    vertrauensperson55 true false false .nein = .nichtGeregelt ∧ vertrauensperson55 false true false .nein = .nichtGeregelt := by decide

/-- **§ 55 Abs 3 (je Sicht):** Befugnis zu Erhebungen: nach dem Wortlaut immer; nach der Rechtsprechung beim Bewilligungsantrag nicht (RS0000035), außer zur Vollstreckbarkeit (RS0001639). -/
theorem erhebungen55_sichten :
    erhebungen55 .wortlaut true false = .besteht ∧ erhebungen55 .rechtsprechung true false = .ausgeschlossen ∧
    erhebungen55 .rechtsprechung true true = .besteht ∧ erhebungen55 .rechtsprechung false false = .besteht ∧
    beide5b (erhebungen55 .wortlaut true false) (erhebungen55 .rechtsprechung true false) = .offen := by decide

/-- **§ 55 Abs 3 (je Sicht):** Pflicht zu Erhebungen: nach dem Wortlaut keine (‚nicht geregelt‘), nach der Rechtsprechung, wenn die Klärung die Stellungnahme des Antragsgegners erfordert (RS0016150) oder von Amts wegen zu berücksichtigende Tatsachen betrifft (RS0002099). -/
theorem pflicht55_sichten :
    pflicht55 .wortlaut .ja .ja = .nichtGeregelt ∧ pflicht55 .rechtsprechung .ja .nein = .besteht ∧
    pflicht55 .rechtsprechung .nein .ja = .besteht ∧ pflicht55 .rechtsprechung .nein .nein = .nichtGeregelt ∧
    pflicht55 .rechtsprechung .offen .nein = .offen := by decide

end AustrianLawLean.EO.Bewilligungsverfahren54b
