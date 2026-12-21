import AustrianLawLean.StPO.WiederaufnahmeGruende
import AustrianLawLean.StPO.Rechtsmittelschranken
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.Nichtigkeitsgruende

/-!
# Wiederaufnahme: Verfahren, Wirkung und außerordentliche Wiederaufnahme (§§ 357, 358, 360, 362, 363 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 357 (`NOR40138171`), § 358 (`NOR40093412`), § 360 (`NOR12030682`), § 362 (`NOR40093413`), § 363 (`NOR40093414`).

Das Modul rechnet, **wie über einen Wiederaufnahmeantrag verfahren wird und was die Bewilligung bewirkt**: § 357 (das zuständige Landesgericht, die Äußerungsfristen von 14 Tagen, Ermittlungen bei Beweisverlust, nichtöffentliche Entscheidung mit Beschluss oder ausnahmsweise mündliche Verhandlung, Hemmung des Strafvollzugs nur mit Beschluss), § 358 (Aufhebung des früheren Urteils, Fortbestand der Folgen, Einstellung des Vollzugs, Rückkehr in den Stand des Ermittlungsverfahrens, Veröffentlichung, Anrechnung, Verschlechterungsverbot, Rechtsmittel), § 360 (sofortiges Urteil und Veröffentlichung), § 362 (außerordentliche Wiederaufnahme zugunsten des Verurteilten durch den Obersten Gerichtshof) und § 363 (Hauptverfahren ohne Wiederaufnahme bei fehlendem Opferantrag). Die Voraussetzungen, unter denen die Wiederaufnahme beantragt werden kann, rechnet `StPO.WiederaufnahmeGruende`. Die Brücken: Das Verschlechterungsverbot nach § 358 Abs 5 geht über `Rechtsmittelschranken.schlechterstellung` (§ 16), die Fristen über `Fristberechnung84.fristende`, die Verbindung der Sperren über `Nichtigkeitsgruende.sperrenVerbinden`. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 357 StPO:**
  * § 357 Abs 1: „Der Antrag auf Wiederaufnahme des Strafverfahrens ist im Fall einer gerichtlichen Einstellung im Ermittlungsverfahren bei dem Landesgericht einzubringen, das die Einstellung beschlossen hat, im Falle eines nicht bloß vorläufigen Rücktritts der Staatsanwaltschaft von der Verfolgung nach den im 11. Hauptstück enthaltenen Bestimmungen bei dem Landesgericht, das im Ermittlungsverfahren zuständig gewesen wäre, in den übrigen Fällen jedoch bei dem Landesgericht, das für das Hauptverfahren zuständig war.“
  * § 357 Abs 2 Satz 1: „Das Landesgericht (§ 31 Abs. 6 Z 2) hat den Antrag dem Gegner des Antragstellers mit der Belehrung zuzustellen, dass er seine Gegenäußerung binnen 14 Tagen überreichen könne.“
  * § 357 Abs 2 Satz 2: „Das Landesgericht kann Ermittlungen durch die Kriminalpolizei anordnen oder Beweise selbst aufnehmen, wenn dies erforderlich ist, um die Gefahr abzuwenden, dass ein Beweismittel für eine erhebliche Tatsache verloren geht.“
  * § 357 Abs 2 Satz 3: „Zum Ergebnis dieser Ermittlungen oder Beweisaufnahmen hat es Antragsteller und Antragsgegner Gelegenheit zur Äußerung binnen 14 Tagen einzuräumen.“
  * § 357 Abs 2 Satz 4: „Sodann entscheidet das Landesgericht grundsätzlich nach nichtöffentlicher Sitzung mit Beschluss.“
  * § 357 Abs 2 Satz 5: „Sofern sich jedoch die Tatsachen, durch die der Antrag begründet wird, und ihre Eignung, eine Änderung der rechtskräftigen Entscheidung im Sinne der vorstehenden Bestimmungen herbeizuführen, nur durch eine unmittelbare Beweisaufnahme klären lassen, kann das Gericht von Amts wegen oder auf Antrag eine mündliche Verhandlung anberaumen und in dieser über die Wiederaufnahme entscheiden.“
  * § 357 Abs 2 Satz 6: „Die Verhandlung ist nicht öffentlich, doch hat das Gericht Antragsteller und Antragsgegner Gelegenheit zur Teilnahme und Stellungnahme zu geben.“
  * § 357 Abs 3: „Der Antrag eines Verurteilten auf Wiederaufnahme des Verfahrens hemmt den Vollzug der Strafe nicht, es sei denn, dass das Gericht nach Anhörung der Staatsanwaltschaft oder des Privatanklägers die Hemmung des Strafvollzuges nach den Umständen des Falles für angemessen erachtet und mit Beschluss die Hemmung ausspricht.“
* **§ 358 StPO:**
  * § 358 Abs 1 Satz 1: „Das frühere Urteil wird in den Fällen der §§ 353 bis 356 durch die Bewilligung der Wiederaufnahme insoweit für aufgehoben erklärt, als es die Straftat betrifft, hinsichtlich der die Wiederaufnahme bewilligt wird.“
  * § 358 Abs 1 Satz 2: „Die gesetzlichen Folgen der im ersten Urteil ausgesprochenen Verurteilung bleiben bis zur neuerlichen Entscheidung aufrecht.“
  * § 358 Abs 1 Satz 3: „Der Vollzug der Strafe ist unverzüglich einzustellen und über die Haft des Beschuldigten nach den im 9. Hauptstück enthaltenen Bestimmungen zu entscheiden.“
  * § 358 Abs 2 Satz 1: „Das Verfahren tritt durch die Wiederaufnahme grundsätzlich (§ 360) in den Stand des Ermittlungsverfahrens.“
  * § 358 Abs 2 Satz 2: „Die Staatsanwaltschaft hat die nach Maßgabe der bewilligenden Entscheidung erforderlichen Anordnungen oder Anträge zu stellen.“
  * § 358 Abs 2 Satz 3: „Die für das Ermittlungsverfahren und die Anklage geltenden Bestimmungen sind auch hier anzuwenden.“
  * § 358 Abs 3: „Wird das wiederaufgenommene Ermittlungsverfahren ohne Durchführung oder außerhalb einer Hauptverhandlung eingestellt, so hat der Beschuldigte das Recht, eine Veröffentlichung der Entscheidung zu verlangen.“
  * § 358 Abs 4: „Wird der Angeklagte im wiederaufgenommenen Verfahren erneut verurteilt, so ist eine bereits erlittene Strafe auf Freiheits- und Geldstrafen anzurechnen (§ 38 StGB).“
  * § 358 Abs 5: „Ist die Wiederaufnahme nur zugunsten des Angeklagten bewilligt worden, so gilt das Verbot der Verschlechterung (§ 16).“
  * § 358 Abs 6: „Gegen das neue Erkenntnis stehen dieselben Rechtsmittel offen wie gegen jedes andere Urteil.“
* **§ 360 StPO:**
  * § 360 Abs 1: „Das Gericht, das die Wiederaufnahme des Strafverfahrens zugunsten des Beschuldigten für zulässig erklärt, kann sofort ein Urteil fällen, wodurch der Beschuldigte freigesprochen oder seinem Antrag auf Anwendung eines milderen Strafsatzes stattgegeben wird.“
  * § 360 Abs 2: „Der Freigesprochene kann die Veröffentlichung des Erkenntnisses verlangen.“
* **§ 362 StPO:**
  * § 362 Abs 1 Satz 1: „Der Oberste Gerichtshof ist berechtigt, nach Anhörung des Generalprokurators im außerordentlichen Weg und ohne an die im § 353 vorgezeichneten Bedingungen gebunden zu sein, die Wiederaufnahme des Strafverfahrens zugunsten des wegen eines Verbrechens oder Vergehens Verurteilten zu verfügen, wenn sich ihm“
  * § 362 Abs 1 Z 1: „bei der vorläufigen Beratung über eine Nichtigkeitsbeschwerde oder nach der öffentlichen Verhandlung über die Beschwerde oder“
  * § 362 Abs 1 Z 2: „bei einer auf besonderen Antrag des Generalprokuraturs vorgenommenen Prüfung der Akten erhebliche Bedenken gegen die Richtigkeit der dem Urteil zugrunde gelegten Tatsachen ergeben, die auch nicht durch einzelne vom Obersten Gerichtshof etwa angeordnete Erhebungen beseitigt werden.“
  * § 362 Abs 2 Satz 1: „Der Oberste Gerichtshof kann in solchen Fällen auch sofort ein neues Urteil schöpfen, mit dem der Beschuldigte freigesprochen oder ein milderer Strafsatz auf ihn angewendet wird; hiefür ist jedoch Einstimmigkeit erforderlich.“
  * § 362 Abs 2 Satz 2: „Der Freigesprochene kann die Veröffentlichung des Erkenntnisses verlangen.“
  * § 362 Abs 3: „Anträge von Privaten, die auf Herbeiführung eines der vorstehend erwähnten Beschlüsse des Obersten Gerichtshofes abzielen, sind von den Gerichten abzuweisen, bei denen sie einlaufen; auch dürfen sie niemals zum Gegenstande der Erörterung in der mündlichen Verhandlung gemacht werden.“
  * § 362 Abs 4: „Auf die vom Obersten Gerichtshofe verfügte Wiederaufnahme des Strafverfahrens ist § 358 anzuwenden.“
  * § 362 Abs 5: „Die Entscheidung über die Hemmung des Strafvollzuges und über die Verweisung des weiteren Verfahrens an das Gericht eines anderen Sprengels steht nur dem Obersten Gerichtshofe zu.“
* **§ 363 StPO:**
  * § 363: „Das Hauptverfahren kann unabhängig von den Voraussetzungen der Wiederaufnahme durchgeführt werden, wenn der zur Klage noch berechtigte Privatankläger die Anklage einbringt, während im früheren Verfahren die Einstellung oder ein freisprechendes Urteil lediglich wegen Mangels des nach dem Gesetz erforderlichen Antrages eines Opfers (§ 71) erfolgt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 357: 23 Treffer (10 gelesen, 13 nicht gelesen); § 358: 12 Treffer (10 gelesen, 2 nicht gelesen); § 360: 6 Treffer (alle gelesen); § 362: 47 Treffer (10 gelesen, 37 nicht gelesen); § 363: 15 Treffer (10 gelesen, 5 nicht gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0101132** (`ECLI:AT:OGH0002:1932:RS0101132`, 5Os1161/31; 9Os165/85; 14Os45/02; 14Os71/07h; 15Os68/21w; 2021-09-15; zu § 352): »Im wiederaufgenommenen Verfahren ist das erkennende Gericht nicht berechtigt, die Rechtmäßigkeit der Wiederaufnahme zu prüfen.« Gerechnet in `rechtmaessigkeitPruefbar`.
* **OGH RS0112938** (`ECLI:AT:OGH0002:1999:RS0112938`, 12Os130/99 (12Os131/99); 15Os161/04; 15Os68/21w; 2021-09-15; zu § 355): »Die Bewilligung der Wiederaufnahme leitet in ein neues, vom früheren völlig unabhängiges Verfahren über, in dem der prozessuale Rechtsbestand aus dem rechtskräftig abgeschlossenen Primärverfahren nicht fortwirkt. Die dort erlittene Untersuchungshaft wird daher - anders als bei einer bloß ein- und dasselbe Verfahren betreffenden Maßnahme nach § 276 StPO - in die Fristen des § 194 Abs 2 StPO nicht eingerechnet. Bei der - an einer Gegenüberstellung sämtlicher gemäß § 38 StGB anrechnungstauglicher Haftzeiten und der fallbezogenen Straferwartung orientierten - Verhältnismäßigkeitsprüfung nach § 193 Abs 2 StPO ist allerdings die gesamte Dauer der (anrechnungstauglichen) Untersuchungshaft zu berücksichtigen.« Gerechnet in `untersuchungshaftEingerechnet` (Auszug).
* **OGH RS0129510** (`ECLI:AT:OGH0002:2014:RS0129510`, 25Os8/14k; 2Ds8/17z; 2Dg3/18m (2Dg4/18h); 24Ds2/18f; 2018-12-10; zu § 357): »Ein Verstoß gegen das Recht auf angemessenes rechtliches Gehör im Wiederaufnahmeverfahren (§ 357 Abs 2 dritter Satz und sechster Satz letzter Fall StPO) ist saniert, wenn es dem Wiederaufnahmewerber unbenommen blieb, im Rahmen des – keinem Neuerungsverbot unterliegenden – Beschwerdeverfahrens zu Beweisaufnahmen des Erstgerichts (hier: des Disziplinarrats) Stellung zu beziehen.« Gerechnet in `gehoersverstossSaniert`.
* **OGH RS0132013** (`ECLI:AT:OGH0002:2018:RS0132013`, 21Ds1/17k; 2018-01-24; zu § 357): »Das Wiederaufnahmeverfahren ist auf Grundlage und im Rahmen des jeweiligen Wiederaufnahmeantrags amtswegig zu führen. Dies bedeutet, dass durch den Wiederaufnahmeantrag der Verfahrensgegenstand festgelegt wird, dessen Rahmen auch im Beschwerdeverfahren nicht überschritten werden darf.« Gerechnet in `verfahrensgegenstandUeberschritten`.
* **OGH RS0129506** (`ECLI:AT:OGH0002:2014:RS0129506`, 25Os8/14k; 2014-08-05; zu § 357): »Die Entscheidung über die Wiederaufnahme hat – auch bei Fällung in einer mündlichen Verhandlung (§ 357 Abs 2 fünfter Satz StPO) – mit (gesondert auszufertigendem) Beschluss zu ergehen.« Gerechnet in `entscheidungsformZulaessig`.
* **OGH RS0129508** (`ECLI:AT:OGH0002:2014:RS0129508`, 25Os8/14k; 2014-08-05; zu § 357): »Das Unterbleiben einer (nur ausnahmsweise durchzuführenden) mündlichen Verhandlung über einen Wiederaufnahmeantrag stellt lediglich in den Fällen einen Verfahrensfehler dar, in denen sich die Tatsachen, durch die der Antrag begründet wird, und ihre Eignung, eine Änderung der rechtskräftigen Entscheidung herbeizuführen, nur durch eine unmittelbare Beweisaufnahme klären lassen.« Gerechnet in `unterbleibenVerfahrensfehler`.
* **OGH RS0101064** (`ECLI:AT:OGH0002:1987:RS0101064`, 14Os158/87 (14Os159/87); 1987-11-11; zu § 358): »Die Bewilligung der Wiederaufnahme schließt (in Ansehung der Tat, auf die sie sich bezieht) die Aufhebung des früheren Erkenntnisse auch dann in sich, wenn dies im Bewilligungsbeschluß nicht ausdrücklich ausgesprochen wird (KH 424).« Gerechnet in `aufhebungDesFruehrenUrteils` (der ausdrückliche Ausspruch im Bewilligungsbeschluss ist keine Eingabe: Die Aufhebung hängt allein an der Bewilligung).
* **OGH RS0101062** (`ECLI:AT:OGH0002:1976:RS0101062`, 9Os42/76; 9Os144/76; 1976-11-17; zu § 358): »Keine Aufhebung des Strafausspruchs, wenn der Schuldspruch von der Bewilligung der Wiederaufnahme des Verfahrens hinsichtlich eines Freispruchs nicht berührt wird.« Gerechnet in `strafausspruchAufgehoben`.
* **OGH RS0101066** (`ECLI:AT:OGH0002:1975:RS0101066`, 11Os3/75; 1975-06-26; zu § 358): »Auch eine nur teilweise Wiederaufnahme im Schuldspruch unter gleichzeitigem Freispruch insoweit (Faktenfreispruch oder Freispruch von einem von mehreren Delikten) zieht zwangsläufig die Aufhebung des Strafausspruches und das Erfordernis der Neubemessung der Strafe (für die verbleibenden Delikte) nach sich. Darauf, daß die Wiederaufnahme nicht zur Anwendung eines milderen Strafsatzes führt, kommt es nicht an.« Gerechnet in `strafausspruchAufgehoben`.
* **OGH RS0101052** (`ECLI:AT:OGH0002:1949:RS0101052`, 1Os154/49; 12Os83/65; 12Os194/71; 9Os6/79; 13Os145/79; 13Os41/81; 2026-10-20; zu § 358): »Ist der OGH bei Zurückweisung der Berufung als verspätet von unrichtigen tatsächlichen Voraussetzungen ausgegangen, so kann nach Analogie der §§ 352 ff StPO insbesondere in entsprechender Anwendung des § 358 StPO vorgegangen werden, wobei Art I des EGStPO eine analoge Anwendung der Verfahrensvorschriften zu Gunsten des Angeklagten nicht verbietet.« Gerechnet in `analogeWirkungNach358`.
* **OGH RS0100471** (`ECLI:AT:OGH0002:1959:RS0100471`, 8Os33/59; 11Os145/23t; 2024-02-13; zu § 358): »Hat der Oberste Gerichtshof gemäß § 296 StPO über eine Strafberufung in Unkenntnis dessen entschieden, daß die Berufungsinstanz hierüber bereits entschieden hat, wurde hiedurch der Grundsatz "ne bis in idem" verletzt. Der Oberste Gerichtshof hat seine Entscheidung in analoger Anwendung des § 358 StPO aufzuheben.« Gerechnet in `analogeWirkungNach358`.
* **OGH RS0096949** (`ECLI:AT:OGH0002:1990:RS0096949`, 12Os92/90 (12Os93/90, 12Os94/90); 1990-08-23; zu § 358): »Ebenso wie die Prüfung der Gesetzmäßigkeit von Zustellungen (EvBl 1974/147) fällt die hier damit einhergehende Prüfung, ob ein Strafverfahren durch Eintritt der Rechtskraft einer Strafverfügung zum Abschluß gelangt oder zufolge rechtzeitigen Einspruchs in das ordentliche Verfahren übergangen ist, in die von keinerlei Anträgen oder Beweismittelvorlagen der Parteien abhängige Amtspflicht des Strafgerichtes, welche sich auch darauf erstreckt, von unrichtigen tatsächlichen Voraussetzungen ausgehende Entscheidungen über die Verspätung eines Einspruchs in analoger Heranziehung der Vorschriften über die Wiederaufnahme des Strafverfahren (insbesondere § 358 StPO) zu beseitigen.« Gerechnet in `analogeWirkungNach358` (zum Einspruch gegen die Strafverfügung).
* **OGH RS0126255** (`ECLI:AT:OGH0002:2010:RS0126255`, 13Os93/10s (13Os94/10p, 13Os95/10k, 13Os96/10g, 13Os97/10d, 13Os98/10a); 2010-09-30; zu § 360): »Sofortiger Freispruch nach § 360 StPO scheidet bei Wiederaufnahme nach § 221 FinStrG aus.« Gerechnet in `sofortigesUrteil360`.
* **OGH RS0101081** (`ECLI:AT:OGH0002:1956:RS0101081`, 5Os266/56; 10Os34/66 (10Os35/66); 1966-03-22; zu § 360): »Auch bei nur teilweisem Freispruch unter Neubemessung der Strafe nach dem § 360 Abs 1 StPO besteht ein Anspruch des Freigesprochenen auf Veröffentlichung des Urteils.« Gerechnet in `veroeffentlichungVerlangen`.
* **OGH RS0100058** (`ECLI:AT:OGH0002:1994:RS0100058`, 15Os9/94; 13Os32/26v; 2026-05-27; zu § 362): »Eine amtswegige Maßnahme nach § 362 Abs 1 Z 1 StPO im zweiten Rechtsgang hinsichtlich bereits im ersten Rechtsgang in Rechtskraft erwachsener Schuldsprüche ist ausgeschlossen.« Gerechnet in `wiederaufnahmeDurchOgh`.
* **OGH RS0117312** (`ECLI:AT:OGH0002:2003:RS0117312`, 12Os4/03; 11Os17/07w; 15Os68/08a (15Os69/08y; 15Os78/08x); 15Os123/08i (15Os124/08m; 15Os135/08d); 2026-09-23; zu § 362): »Der Gerichtshof zweiter Instanz ist nicht berechtigt, seine Berufungsentscheidung in analoger Anwendung der Vorschriften des XX. Hauptstückes der Strafprozessordnung zu beseitigen; eine derartige Kompetenz kommt nur dem Obersten Gerichtshof in analoger Anwendung des § 362 Abs 1 Z 2 StPO zu.« Gerechnet in `analogeAnwendung362Z2`.
* **OGH RS0117416** (`ECLI:AT:OGH0002:2003:RS0117416`, 14Os159/02; 13Os35/03 (13Os36/03); 13Os63/03; 14Os100/05w; 11Os17/07w; 15Os76/07a (15Os77/07y); 2026-09-23; zu § 362): »Stellt sich heraus, dass die Entscheidung des Oberlandesgerichtes auf einer in tatsächlicher Hinsicht objektiv falschen Verfahrensgrundlage ergangen ist, ohne dass dem Gerichtshof zweiter Instanz solcherart ein Rechtsfehler unterlaufen wäre, kommt auf Antrag des Generalprokurators analoge Anwendung des § 362 Abs 1 Z 2 StPO durch den Obersten Gerichtshof in Betracht.« Gerechnet in `analogeAnwendung362Z2`.
* **OGH RS0123504** (`ECLI:AT:OGH0002:2008:RS0123504`, 11Os124/07f (11Os125/07b); 15Os172/08w (15Os173/08t); 15Os81/11t; 15Os21/16a (15Os62/16f); 15Os114/24i (15Os158/24k); 15Os13/26i (15Os14/26m); 2026-07-15; zu § 362): »Die im Bereich der Mediengerichtsbarkeit aus einer an der MRK orientierten Interpretation innerstaatlicher Verfahrensbestimmungen abzuleitende Einschränkung des Beweiswürdigungsermessens hat zur Folge, dass eine aus Sicht des Obersten Gerichtshofs nicht sachgerechte Lösung der Tatfrage durch die Tatrichter viel eher als erheblich bedenklich zu qualifizieren ist, sodass die Erheblichkeitsschwelle iSd § 362 Abs 1 StPO daher bei der Kontrolle medienrechtlicher Entscheidungen in tatsächlicher Hinsicht niedriger anzusetzen ist als in anderen Fällen.« Gerechnet in `erheblichkeitsschwelleNiedriger`.
* **OGH RS0116735** (`ECLI:AT:OGH0002:2002:RS0116735`, 13Os91/02; 13Os174/03; 14Os9/04; 13Os16/04; 11Os38/04; 14Os129/04; 2026-02-25; zu § 362): »Feststellungsmängel können nur durch die Bezeichnung von Indizien geltend gemacht werden, welche in der Hauptverhandlung vorgekommen sind, während nicht in der Hauptverhandlung vorgekommene aktenkundige Hinweise einer außerordentlichen Wiederaufnahme nach § 362 StPO vorbehalten sind. (WK-StPO § 281 Rz 600)« Gerechnet in `feststellungsmangelGeltendmachbar`.
* **OGH RS0125705** (`ECLI:AT:OGH0002:2010:RS0125705`, 13Os1/10m; 13Os130/10g (13Os136/10i); 15Os118/11h; 13Os156/11g (13Ns2/12s); 14Os128/12y; 12Os158/12w (12Os161/12m); 2025-09-17; zu § 362): »Mit Blick auf die Kompetenznorm des § 362 Abs 5 StPO, wonach dann, wenn es dem Obersten Gerichtshof zukommt, ein Urteil aufzuheben, diesem die Hemmung des Strafvollzugs zusteht, kann zwar seine Befugnis zu einer solchen Entscheidung auch im Fall eines auf § 363a StPO gestützten Antrags aus dem Gesetz abgeleitet werden, nicht aber ein darauf gerichtetes Antragsrecht (vgl § 357 Abs 3 StPO).« Gerechnet in `hemmungsbefugnisOgh` (erster Teil) und `hemmungsantragsrechtOgh` (zweiter Teil); ob der Anlass ein auf § 363a gestützter Antrag ist, ist die Eingabe.

Gelesen und nicht übernommen:
* **§ 357:** RS0125149 (OGH; Ausschließung des Richters nach § 43 Abs 4, gerechnet in `StPO.WiederaufnahmeGruende.richterVonWiederaufnahmeAusgeschlossen`), RS0101243 (OGH; Eignung ohne vorgreifende Beweiswürdigung, gerechnet in `StPO.WiederaufnahmeGruende.eignungBeurteilbar`), RS0117043 (OGH; Rechtssatz zum Untersuchungsrichter, also zur früheren Fassung des § 357 Abs 2; Altersvermerk: Wortlaut der damaligen Fassung nicht verglichen, nicht übernommen), RS0129509 (OGH; § 35 DSt und mündliche Verhandlungen im Disziplinarverfahren, anderes Verfahren), RS0101187 (OGH; Rechtssatz ohne Satzaussage: ‚Über die Vorgangsweise des Gerichtes‘).
* **§ 358:** RS0099878 (OGH; Rechtssatz ohne Satzaussage: ‚Zur Frage der Überprüfbarkeit eines Wiederaufnahmsbeschlusses im Nichtigkeitsverfahren‘), RS0131685 (OGH; Wiederaufnahme hat keine Auswirkung auf die Kostenersatzpflicht nach rechtskräftiger Verurteilung, eine Aussage über das Fehlen einer Wirkung, keine Rechenregel), RS0000165 (OGH, 1997; Exekution zur Sicherstellung der dem Privatbeteiligten zugesprochenen Kostenforderung nach Wiederaufnahme, gehört zur Exekution und Rechtskraft nach § 373), RS0100236 (OGH; gerechnet in `StPO.WiederaufnahmeGruende.analogeAnwendung`).
* **§ 360:** RS0056188 (OGH; Disziplinarverfahren, anderes Verfahren), RS0101086 (OGH, 1978; Voruntersuchung im Erstrichterverfahren nach bewilligter Wiederaufnahme, frühere Fassung ohne Wortlautvergleich, Altersvermerk), RS0096240 (OGH, 1932; Zusammensetzung des Gerichts nach § 13 Abs 2, Altersvermerk, nicht verglichen), RS0101066 (OGH; gerechnet in `strafausspruchAufgehoben`).
* **§ 362:** RS0127077 (OGH; Verfahrenshilfe nur für formell beachtliche Erneuerungsanträge, gerechnet in `StPO.ErneuerungStrafverfahren`), RS0124740 (OGH; Erneuerungsmöglichkeit und Rechtssicherheit, gerechnet in `StPO.ErneuerungStrafverfahren`), RS0124838 (OGH; Medienrecht und Erneuerungsantrag, gerechnet in `StPO.ErneuerungStrafverfahren`), RS0099909 (OGH; Feststellungsmangel bei der Rechtsrüge nach § 345 Abs 1, anderer Gegenstand).
* **§ 363:** RS0100442 (OGH; Zuständigkeit des Schwurgerichtshofs für ein Verfolgungshindernis, anderer Gegenstand), RS0106263 (OGH; Unzuständigkeitsbeschluss und Einstellung im bezirksgerichtlichen Verfahren, anderer Gegenstand), RS0127726 (OGH; Effektivität der Erneuerung, gerechnet in `StPO.ErneuerungStrafverfahren`), RS0097191, RS0097218, RS0101156, RS0101161, RS0097174 (alle OGH; formlose Wiederaufnahme nach der früheren Fassung des § 363 Z 1 mit dem Begriff des Beschuldigten nach § 38 Abs 3 und dem § 90; Altersvermerk: Die heutige Fassung kennt diese Z 1 nicht, Wortlaut nicht verglichen; auf die heutige Fassung nicht angewendet), RS0098094 (OGH; Rechtskraft eines Unzuständigkeitsausspruchs, anderer Gegenstand), RS0097245 (OGH, 1963; Ausscheidung nach dem früheren § 57, Altersvermerk, nicht übernommen).

## Spannungen

### § 358 Abs 1 Satz 1 und Abs 6: Folgen der Aufhebung für den Strafausspruch
**Art:** Ergänzung

**Wortlaut:** § 358 Abs 1 Satz 1: „insoweit für aufgehoben erklärt, als es die Straftat betrifft, hinsichtlich der die Wiederaufnahme bewilligt wird“ (NOR40093412)

**Rechtsprechung:** OGH RS0101066 (`ECLI:AT:OGH0002:1975:RS0101066`): »Auch eine nur teilweise Wiederaufnahme im Schuldspruch unter gleichzeitigem Freispruch insoweit […] zieht zwangsläufig die Aufhebung des Strafausspruches und das Erfordernis der Neubemessung der Strafe […] nach sich.« Dagegen RS0101062 (`ECLI:AT:OGH0002:1976:RS0101062`): »Keine Aufhebung des Strafausspruchs, wenn der Schuldspruch von der Bewilligung der Wiederaufnahme des Verfahrens hinsichtlich eines Freispruchs nicht berührt wird.«

**Modell:** Die Rechtssätze stammen aus 1975 und 1976 und beziehen sich auf die damalige Fassung (nicht verglichen); beide betreffen verschiedene Lagen (Wiederaufnahme im Schuldspruch gegen Wiederaufnahme nur hinsichtlich eines Freispruchs) und widersprechen sich nicht. Das Modell trägt die Lage als Eingabe (`Wiederaufnahmeumfang`).

### § 362 Abs 1: Analogie durch den Obersten Gerichtshof
**Art:** Ergänzung

**Wortlaut:** § 362 Abs 1 Z 2: „bei einer auf besonderen Antrag des Generalprokuraturs vorgenommenen Prüfung der Akten erhebliche Bedenken gegen die Richtigkeit der dem Urteil zugrunde gelegten Tatsachen“ (NOR40093413)

**Rechtsprechung:** OGH RS0117312 (`ECLI:AT:OGH0002:2003:RS0117312`): »Der Gerichtshof zweiter Instanz ist nicht berechtigt, seine Berufungsentscheidung in analoger Anwendung der Vorschriften des XX. Hauptstückes der Strafprozessordnung zu beseitigen; eine derartige Kompetenz kommt nur dem Obersten Gerichtshof in analoger Anwendung des § 362 Abs 1 Z 2 StPO zu.«

**Modell:** Die Analogie ist Rechtsprechung, nicht Wortlaut; das Modell führt sie als eigenen Fall (`analogeAnwendung362Z2`) und lässt Rechtsmittelgerichte und andere Gerichte als Eingabe.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Grundsätzlich‘ in § 357 Abs 2 Satz 4 und § 358 Abs 2 Satz 1:** Der Text nennt als Ausnahme nur die mündliche Verhandlung nach Satz 5 und das sofortige Urteil nach § 360; das Modell rechnet nur diese zwei (weitere Ausnahmen, die ‚grundsätzlich‘ offen lässt, sind nicht modelliert).
* **‚Erforderlich‘ und ‚angemessen‘ (§ 357 Abs 2 Satz 2, Abs 3):** Wertungen des Gerichts (Eingaben), keine Tatsachen.
* **‚Dem Sinne nach‘ und ‚sinngemäß‘:** In § 363c rechnet `StPO.ErneuerungStrafverfahren`; in diesem Modul gibt es keinen Verweis dieser Art.

## Befunde

* **Zuständigkeit und Frist (`verfahren_357_beispiele`):** Das Landesgericht der Einstellung, das im Ermittlungsverfahren zuständige oder das für das Hauptverfahren zuständige; die Äußerungsfrist von 14 Tagen endet auf den nächsten Werktag verschoben (Zustellung am Samstag, dem 12. Dezember 2026: Fristende am Montag, dem 28. Dezember 2026); der Antrag des Verurteilten hemmt den Vollzug nur mit Beschluss.
* **Wirkung der Bewilligung (`wirkung_358_beispiele`):** Das frühere Urteil ist insoweit aufgehoben; der Strafausspruch fällt nur bei Wiederaufnahme im Schuldspruch; das Verschlechterungsverbot gilt nur bei Bewilligung allein zugunsten des Verurteilten.
* **Sofortiges Urteil und Oberster Gerichtshof (`oberster_gerichtshof_beispiele`):** Das sofortige Urteil nur bei Zulässigkeit zugunsten und nicht bei Wiederaufnahme nach § 221 FinStrG; § 362 mit zwei Anlässen, Einstimmigkeit für das neue Urteil, Anträge Privater abzuweisen.

**Annahmen:** Alle Wertungen, Lesarten und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Der Kalender ist `Grundlagen.Fristende.argKalender`.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 75 Mutanten, 69 gültig, 67 getötet, 2 überlebt, 6 ungültig. Die zwei Überlebenden sind gleichwertig: In `aeusserungsfristEnde357` sind die Argumente von `Fristberechnung84.fristende` vertauscht (Ereignis und Tage werden addiert); in `wiederaufnahmeDurchOgh` sind Operanden von `Wertung.und` vertauscht (kommutativ). Sätze ohne brechenden Mutanten: `verschlechterungsverbot_nur_bei_zugunsten` (∀-Satz über die Brücke `verschlechterungsverbot`; die Definition hat keinen gültigen Mutanten). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `landesgerichtFuerAntrag`, `ermittlungenAnordnen`, `entscheidungsformZulaessig`, `WiederaufnahmeVerfahren.muendlicheVerhandlungAnberaumen`, `unterbleibenVerfahrensfehler`, `gehoersverstossSaniert`, `strafausspruchAufgehoben`, `verschlechterungsverbot`, `analogeWirkungNach358`, `veroeffentlichungVerlangen`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 357, 358, 360, 362, 363 StPO, OGH RS0101132, RS0112938, RS0129510, RS0132013, RS0129506, RS0129508, RS0101064, RS0101062, RS0101066, RS0101052, RS0100471, RS0096949, RS0126255, RS0101081, RS0100058, RS0117312, RS0117416, RS0123504, RS0116735, RS0125705 | `verfahren_357_beispiele`, `wirkung_358_beispiele`, `oberster_gerichtshof_beispiele`

namespace AustrianLawLean.StPO.WiederaufnahmeVerfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich)
open AustrianLawLean.StPO.Rechtsmittelschranken (strafeSchlechter schlechterstellung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 357: Verfahren über den Antrag -/

/-- Wie das Verfahren beendet wurde, dessen Wiederaufnahme beantragt wird (§ 357 Abs 1). -/
inductive Lage357 where
  | gerichtlicheEinstellungImErmittlungsverfahren
  | ruecktrittNichtBlossVorlaeufig
  | uebrige
  deriving DecidableEq, Repr

/-- Welches Landesgericht in Rede steht (§ 357 Abs 1). -/
inductive Landesgericht357 where
  | dasDieEinstellungBeschlossenHat
  | dasImErmittlungsverfahrenZustaendigGewesenWaere
  | dasFuerDasHauptverfahrenZustaendigWar
  | einAnderes
  deriving DecidableEq, Repr

/-- § 357 Abs 1: Der Antrag auf Wiederaufnahme ist im Fall einer gerichtlichen Einstellung im Ermittlungsverfahren bei dem Landesgericht einzubringen, das die Einstellung beschlossen hat, im Fall eines nicht bloß
    vorläufigen Rücktritts der Staatsanwaltschaft bei dem Landesgericht, das im Ermittlungsverfahren zuständig gewesen wäre, in den übrigen Fällen bei dem Landesgericht, das für das Hauptverfahren zuständig war.
    Für jede Lage ist genau das genannte Gericht zuständig (`besteht`); jedes andere Landesgericht nennt der Satz nicht (`nichtGeregelt`).
    * @key p357/abs1 -/
def landesgerichtFuerAntrag (lage : Lage357) (g : Landesgericht357) : Ausgang :=
  match lage, g with
  | .gerichtlicheEinstellungImErmittlungsverfahren, .dasDieEinstellungBeschlossenHat => .besteht
  | .ruecktrittNichtBlossVorlaeufig, .dasImErmittlungsverfahrenZustaendigGewesenWaere => .besteht
  | .uebrige, .dasFuerDasHauptverfahrenZustaendigWar => .besteht
  | _, _ => .nichtGeregelt

/-- Das Ende der Äußerungsfrist von 14 Tagen (§ 357 Abs 2 Satz 1 und 3) ab der Zustellung: Tagesfrist nach § 84 Abs 1 Z 3 und Z 5.
    * @key p357/abs2/satz1
    * @key p357/abs2/satz3 -/
def aeusserungsfristEnde357 (k : Fristkalender) (zustellung : Tag) : Tag := fristende k zustellung 14

/-- Eine Äußerung ist am angegebenen Tag rechtzeitig, wenn sie spätestens am Fristende eingeht (§ 357 Abs 2 Satz 1 und 3, § 84 Abs 1 Z 5). -/
def aeusserungRechtzeitig (k : Fristkalender) (zustellung tag : Tag) : Bool := decide (tag ≤ aeusserungsfristEnde357 k zustellung)

/-- § 357 Abs 2 Satz 1: Das Landesgericht hat den Antrag dem Gegner des Antragstellers mit der Belehrung zuzustellen, dass er seine Gegenäußerung binnen 14 Tagen überreichen könne. Ist der Antrag eingebracht,
    `besteht` die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p357/abs2/satz1 -/
def zustellungAnGegner357 (antragEingebracht : Bool) : Ausgang := hinreichend antragEingebracht

/-- § 357 Abs 2 Satz 2: Das Landesgericht kann Ermittlungen durch die Kriminalpolizei anordnen oder Beweise selbst aufnehmen, wenn dies erforderlich ist, um die Gefahr abzuwenden, dass ein Beweismittel für eine
    erhebliche Tatsache verloren geht. Ist es erforderlich (Wertung), `besteht` die Befugnis; sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p357/abs2/satz2 -/
def ermittlungenAnordnen (erforderlichGegenBeweisverlust : Wertung) : Ausgang := vonWertungHinreichend erforderlichGegenBeweisverlust

/-- § 357 Abs 2 Satz 3: Zum Ergebnis der Ermittlungen oder Beweisaufnahmen hat das Gericht Antragsteller und Antragsgegner Gelegenheit zur Äußerung binnen 14 Tagen einzuräumen: Wurden Ermittlungen oder Beweise
    aufgenommen, `besteht` die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p357/abs2/satz3 -/
def aeusserungsgelegenheit (ermittlungenOderBeweiseAufgenommen : Bool) : Ausgang := hinreichend ermittlungenOderBeweiseAufgenommen

/-- Die Form der Entscheidung über den Antrag (§ 357 Abs 2 Satz 4 und 5). -/
inductive Entscheidungsform357 where
  | beschluss
  | urteil
  deriving DecidableEq, Repr

/-- § 357 Abs 2 Satz 4 und RS0129506: Das Landesgericht entscheidet „grundsätzlich nach nichtöffentlicher Sitzung mit Beschluss“; auch bei Fällung in einer mündlichen Verhandlung nach Satz 5 hat die Entscheidung mit
    (gesondert auszufertigendem) Beschluss zu ergehen. Der Beschluss ist die zulässige Form (`besteht`); jede andere Form ist `ausgeschlossen`.
    * @key p357/abs2/satz4 -/
def entscheidungsformZulaessig (f : Entscheidungsform357) : Ausgang :=
  match f with
  | .beschluss => .besteht
  | .urteil => .ausgeschlossen

/-- § 357 Abs 2 Satz 5: Lassen sich die Tatsachen, durch die der Antrag begründet wird, und ihre Eignung, eine Änderung der rechtskräftigen Entscheidung herbeizuführen, nur durch eine unmittelbare Beweisaufnahme
    klären, kann das Gericht von Amts wegen oder auf Antrag eine mündliche Verhandlung anberaumen. Ist es so (Wertung), `besteht` die Befugnis; sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p357/abs2/satz5 -/
def muendlicheVerhandlungAnberaumen (nurDurchUnmittelbareBeweisaufnahmeKlaerbar : Wertung) : Ausgang := vonWertungHinreichend nurDurchUnmittelbareBeweisaufnahmeKlaerbar

/-- Rechtsprechung (RS0129508) zu § 357 Abs 2 Satz 5: Das Unterbleiben einer (nur ausnahmsweise durchzuführenden) mündlichen Verhandlung stellt „lediglich“ in den Fällen einen Verfahrensfehler dar, in denen sich
    die Tatsachen und ihre Eignung nur durch eine unmittelbare Beweisaufnahme klären lassen (notwendige Bedingung): Sonst `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Bei einem Fehler
    bedeutet `besteht` nie ‚Fehler liegt vor‘ aus diesem Rechtssatz allein.
    * Rechtsprechung zu § 357. -/
def unterbleibenVerfahrensfehler (nurDurchUnmittelbareBeweisaufnahmeKlaerbar : Wertung) : Ausgang := vonWertungNotwendig nurDurchUnmittelbareBeweisaufnahmeKlaerbar

/-- § 357 Abs 2 Satz 6, erster Teil: Die Verhandlung ist nicht öffentlich: Eine öffentliche Verhandlung ist `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p357/abs2/satz6 -/
def verhandlungOeffentlich (oeffentlich : Bool) : Ausgang := if oeffentlich then .ausgeschlossen else .nichtGeregelt

/-- § 357 Abs 2 Satz 6, zweiter Teil: Das Gericht hat Antragsteller und Antragsgegner Gelegenheit zur Teilnahme und Stellungnahme zu geben (`besteht` für diese zwei, für andere Personen sagt der Satz nichts:
    `nichtGeregelt`).
    * @key p357/abs2/satz6 -/
def gelegenheitZurTeilnahme (antragstellerOderAntragsgegner : Bool) : Ausgang := hinreichend antragstellerOderAntragsgegner

/-- Rechtsprechung (RS0129510) zu § 357 Abs 2 Satz 3 und 6: Ein Verstoß gegen das Recht auf angemessenes rechtliches Gehör im Wiederaufnahmeverfahren ist saniert, wenn es dem Wiederaufnahmewerber unbenommen
    blieb, im Rahmen des (keinem Neuerungsverbot unterliegenden) Beschwerdeverfahrens zu den Beweisaufnahmen des Erstgerichts Stellung zu beziehen: `besteht` (saniert) in diesem Fall; sonst sagt der
    Rechtssatz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * Rechtsprechung zu § 357. -/
def gehoersverstossSaniert (stellungImBeschwerdeverfahrenUnbenommen : Wertung) : Ausgang := vonWertungHinreichend stellungImBeschwerdeverfahrenUnbenommen

/-- Rechtsprechung (RS0132013) zu § 357: Das Wiederaufnahmeverfahren ist auf Grundlage und im Rahmen des jeweiligen Wiederaufnahmeantrags amtswegig zu führen; der Antrag legt den Verfahrensgegenstand fest, dessen
    Rahmen auch im Beschwerdeverfahren nicht überschritten werden darf: Wird der Rahmen überschritten, ist das `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 357. -/
def verfahrensgegenstandUeberschritten (ueberschritten : Bool) : Ausgang := if ueberschritten then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0101132) zu § 352: Im wiederaufgenommenen Verfahren ist das erkennende Gericht nicht berechtigt, die Rechtmäßigkeit der Wiederaufnahme zu prüfen: Die Prüfung der Rechtmäßigkeit der
    Wiederaufnahme ist `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 352. -/
def rechtmaessigkeitPruefbar (imWiederaufgenommenenVerfahrenDasErkennendeGericht : Bool) : Ausgang :=
  if imWiederaufgenommenenVerfahrenDasErkennendeGericht then .ausgeschlossen else .nichtGeregelt

/-- § 357 Abs 3: Der Antrag eines Verurteilten auf Wiederaufnahme hemmt den Vollzug der Strafe nicht, es sei denn, dass das Gericht nach Anhörung der Staatsanwaltschaft oder des Privatanklägers die Hemmung nach den
    Umständen des Falles für angemessen erachtet und mit Beschluss die Hemmung ausspricht. Die Hemmung `besteht`, wenn angehört wurde, das Gericht sie für angemessen erachtet (Wertung) und beschlossen hat; ohne den
    Beschluss oder ohne Anhörung ist sie `ausgeschlossen` (der Antrag allein hemmt nicht); ist die Angemessenheit offen, ist sie `offen`.
    * @key p357/abs3 -/
def vollzugGehemmt (angehoert : Bool) (angemessen : Wertung) (beschlussGefasst : Bool) : Ausgang :=
  vonWertungAusloesend (Wertung.und (Wertung.ofBool (angehoert && beschlussGefasst)) angemessen)

/-- Rechtsprechung (RS0125705, erster Teil) zu §§ 357 Abs 3 und 362 Abs 5: Die Befugnis des Obersten Gerichtshofs, den Strafvollzug zu hemmen, kann auch im Fall eines auf § 363a gestützten Antrags aus
    dem Gesetz abgeleitet werden. Ist der Anlass ein auf § 363a gestützter Antrag, `besteht` die Befugnis; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 362. -/
def hemmungsbefugnisOgh (anlassIstAufParagraf363aGestuetzterAntrag : Bool) : Ausgang :=
  if anlassIstAufParagraf363aGestuetzterAntrag then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0125705, zweiter Teil) zu §§ 357 Abs 3 und 362 Abs 5: Aus dem Gesetz kann nicht ein darauf gerichtetes Antragsrecht des Betroffenen abgeleitet werden. Ist der Anlass ein auf § 363a
    gestützter Antrag, ist das Antragsrecht des Betroffenen auf Hemmung durch den Obersten Gerichtshof `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 362. -/
def hemmungsantragsrechtOgh (anlassIstAufParagraf363aGestuetzterAntrag : Bool) : Ausgang :=
  if anlassIstAufParagraf363aGestuetzterAntrag then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0112938) zu § 355: Die Bewilligung der Wiederaufnahme leitet in ein neues, vom früheren völlig unabhängiges Verfahren über, in dem der prozessuale Rechtsbestand aus dem Primärverfahren nicht
    fortwirkt. Die dort erlittene Untersuchungshaft wird daher in die Fristen des § 194 Abs 2 nicht eingerechnet (`ausgeschlossen`), anders als bei einer Maßnahme im selben Verfahren (§ 276); bei der
    Verhältnismäßigkeitsprüfung nach § 193 Abs 2 ist dagegen die gesamte Dauer der anrechnungstauglichen Untersuchungshaft zu berücksichtigen (`besteht`).
    * Rechtsprechung zu § 355. -/
def untersuchungshaftEingerechnet (inFristenNach194Abs2 : Bool) : Ausgang := if inFristenNach194Abs2 then .ausgeschlossen else .besteht

/-! ## § 358: Wirkung der Bewilligung -/

/-- Auf welcher Grundlage die Wiederaufnahme bewilligt wird (§ 358 Abs 1 Satz 1, § 362 Abs 4). -/
inductive Bewilligungsgrund where
  | nach352
  | nach353
  | nach354
  | nach355
  | nach356
  | durchOghNach362
  deriving DecidableEq, Repr

/-- Ob die Bewilligung nur zugunsten des Angeklagten erfolgt: nach den §§ 353, 354 und 362, nicht nach den §§ 352, 355 und 356 (diese betreffen die Wiederaufnahme zum Nachteil). -/
def Bewilligungsgrund.nurZugunsten : Bewilligungsgrund → Bool
  | .nach353 | .nach354 | .durchOghNach362 => true
  | _ => false

/-- § 358 Abs 1 Satz 1 und § 362 Abs 4: In den Fällen der §§ 353 bis 356 und bei der vom Obersten Gerichtshof verfügten Wiederaufnahme wird das frühere Urteil durch die Bewilligung insoweit für aufgehoben erklärt,
    als es die Straftat betrifft, hinsichtlich der die Wiederaufnahme bewilligt wird: Die Aufhebung `besteht`, wenn bewilligt wird; sonst sagt der Satz nichts (`nichtGeregelt`). Nach § 352 gibt es kein früheres Urteil
    (Einstellung), der Satz sagt dort nichts (`nichtGeregelt`). Nach RS0101064 schließt die Bewilligung die Aufhebung auch dann ein, wenn der Bewilligungsbeschluss sie nicht ausdrücklich ausspricht: Der ausdrückliche
    Ausspruch ist daher keine Eingabe.
    * @key p358/abs1/satz1
    * @key p362/abs4 -/
def aufhebungDesFruehrenUrteils (g : Bewilligungsgrund) (bewilligt : Bool) : Ausgang :=
  match g with
  | .nach352 => .nichtGeregelt
  | _ => hinreichend bewilligt

/-- Der Umfang der bewilligten Wiederaufnahme für den Strafausspruch (RS0101062, RS0101066). -/
inductive Wiederaufnahmeumfang where
  | schuldspruchGanz
  | schuldspruchTeilweiseMitFreispruchInsoweit
  | nurHinsichtlichEinesFreispruchs
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101066, RS0101062) zu § 358: Eine nur teilweise Wiederaufnahme im Schuldspruch unter gleichzeitigem Freispruch insoweit zieht zwangsläufig die Aufhebung des Strafausspruchs und die
    Neubemessung der Strafe für die verbleibenden Delikte nach sich (`besteht`), auch wenn die Wiederaufnahme nicht zur Anwendung eines milderen Strafsatzes führt; keine Aufhebung des Strafausspruchs, wenn der
    Schuldspruch von der Bewilligung hinsichtlich eines Freispruchs nicht berührt wird (`ausgeschlossen`). Für die Wiederaufnahme im ganzen Schuldspruch gilt Abs 1 Satz 1 (`besteht`, Strafausspruch gehört zum Urteil).
    * Rechtsprechung zu § 358. -/
def strafausspruchAufgehoben (u : Wiederaufnahmeumfang) : Ausgang :=
  match u with
  | .schuldspruchGanz | .schuldspruchTeilweiseMitFreispruchInsoweit => .besteht
  | .nurHinsichtlichEinesFreispruchs => .ausgeschlossen

/-- § 358 Abs 1 Satz 2: Die gesetzlichen Folgen der im ersten Urteil ausgesprochenen Verurteilung bleiben bis zur neuerlichen Entscheidung aufrecht: Solange keine neuerliche Entscheidung ergangen ist, `besteht`
    das; danach sagt der Satz nichts (`nichtGeregelt`).
    * @key p358/abs1/satz2 -/
def folgenBleibenAufrecht (neuerlicheEntscheidungErgangen : Bool) : Ausgang := hinreichend !neuerlicheEntscheidungErgangen

/-- § 358 Abs 1 Satz 3: Der Vollzug der Strafe ist unverzüglich einzustellen und über die Haft des Beschuldigten nach den Bestimmungen des 9. Hauptstücks zu entscheiden: Ist die Wiederaufnahme bewilligt,
    `besteht` die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p358/abs1/satz3 -/
def vollzugEinzustellen (bewilligt : Bool) : Ausgang := hinreichend bewilligt

/-- § 358 Abs 2 Satz 1 und Satz 3: Das Verfahren tritt durch die Wiederaufnahme „grundsätzlich (§ 360)“ in den Stand des Ermittlungsverfahrens; die für das Ermittlungsverfahren und die Anklage geltenden
    Bestimmungen sind auch hier anzuwenden. Bei Bewilligung `besteht` der Stand des Ermittlungsverfahrens, außer das Gericht hat nach § 360 sofort ein Urteil gefällt (`ausgeschlossen`); ohne Bewilligung sagt der Satz
    nichts (`nichtGeregelt`).
    * @key p358/abs2/satz1
    * @key p358/abs2/satz3 -/
def standNachBewilligung (bewilligt : Bool) (sofortigesUrteilNach360 : Bool) : Ausgang :=
  if sofortigesUrteilNach360 then .ausgeschlossen else hinreichend bewilligt

/-- § 358 Abs 2 Satz 2: Die Staatsanwaltschaft hat die nach Maßgabe der bewilligenden Entscheidung erforderlichen Anordnungen oder Anträge zu stellen: Bei Bewilligung und Stand des Ermittlungsverfahrens `besteht`
    die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p358/abs2/satz2 -/
def pflichtDerStaatsanwaltschaftNach358 (bewilligt : Bool) (imStandDesErmittlungsverfahrens : Bool) : Ausgang := hinreichend (bewilligt && imStandDesErmittlungsverfahrens)

/-- § 358 Abs 3: Wird das wiederaufgenommene Ermittlungsverfahren ohne Durchführung oder außerhalb einer Hauptverhandlung eingestellt, so hat der Beschuldigte das Recht, eine Veröffentlichung der Entscheidung zu verlangen
    (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p358/abs3 -/
def veroeffentlichungNachEinstellung (eingestelltOhneOderAusserhalbHauptverhandlung : Bool) : Ausgang := hinreichend eingestelltOhneOderAusserhalbHauptverhandlung

/-- § 358 Abs 4: Wird der Angeklagte im wiederaufgenommenen Verfahren erneut verurteilt, so ist eine bereits erlittene Strafe auf Freiheits- und Geldstrafen anzurechnen (§ 38 StGB): Bei erneuter Verurteilung und
    erlittener Strafe `besteht` die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p358/abs4 -/
def anrechnungErlittenerStrafe (erneutVerurteilt strafeBereitsErlitten : Bool) : Ausgang := hinreichend (erneutVerurteilt && strafeBereitsErlitten)

/-- § 358 Abs 5 (Brücke zu `Rechtsmittelschranken.schlechterstellung`): Ist die Wiederaufnahme nur zugunsten des Angeklagten bewilligt worden (nach den §§ 353, 354 oder 362), gilt das Verbot der Verschlechterung
    (§ 16): Die Bewilligung nur zugunsten ist die Voraussetzung (`nurZugunsten`), ob der Beschuldigte schlechter gestellt wird, kommt aus dem Vergleich der Strafen und ist Eingabe. Bewilligung nach § 355 oder § 356 oder
    nach § 352: Der Absatz sagt nichts (`nichtGeregelt`).
    * @key p358/abs5 -/
def verschlechterungsverbot (g : Bewilligungsgrund) (gegenstand : AustrianLawLean.StPO.Rechtsmittelschranken.Gegenstand) (schlechter : Wertung) : Ausgang :=
  schlechterstellung g.nurZugunsten gegenstand schlechter

/-- § 358 Abs 6: Gegen das neue Erkenntnis stehen dieselben Rechtsmittel offen wie gegen jedes andere Urteil: Ist das neue Erkenntnis ein Urteil, steht das Rechtsmittel offen (`besteht`, die Voraussetzungen
    rechnen die Module zu den Rechtsmitteln); sonst sagt der Absatz nichts (`nichtGeregelt`).
    * @key p358/abs6 -/
def rechtsmittelGegenNeuesErkenntnis (neuesErkenntnisIstUrteil : Bool) : Ausgang := hinreichend neuesErkenntnisIstUrteil

/-- Rechtsprechung (RS0101052, RS0100471, RS0096949) zu § 358: In entsprechender Anwendung des § 358 (Analogie) kann vorgegangen werden, wenn der Oberste Gerichtshof bei Zurückweisung der Berufung als verspätet
    von unrichtigen tatsächlichen Voraussetzungen ausgegangen ist (RS0101052), wenn er über eine Strafberufung in Unkenntnis entschieden hat, dass die Berufungsinstanz bereits entschieden hatte, wodurch „ne bis in
    idem“ verletzt wurde (RS0100471, Aufhebung der Entscheidung), und wenn eine Entscheidung über die Verspätung eines Einspruchs gegen die Strafverfügung von unrichtigen tatsächlichen Voraussetzungen ausgeht
    (RS0096949, Amtspflicht des Strafgerichts). Diese Fälle sind Analogie, nicht Wortlaut: Die Anwendung `besteht` für jeden von ihnen, für jeden anderen Fall sagt keiner der Rechtssätze etwas (`nichtGeregelt`).
    * Rechtsprechung zu § 358. -/
def analogeWirkungNach358 (f : StPO.WiederaufnahmeGruende.Analogiefall) : Ausgang :=
  match f with
  | .berufungAlsVerspaetetZurueckgewiesenAufUnrichtigerGrundlage | .doppelteEntscheidungUeberDieStrafberufung => .besteht
  | _ => .nichtGeregelt

/-! ## § 360: Sofortiges Urteil -/

/-- Der Umfang des Freispruchs (§ 360 Abs 2, RS0101081). -/
inductive Freispruchsumfang where
  | ganz
  | nurTeilweiseMitNeubemessungDerStrafe
  | keiner
  deriving DecidableEq, Repr

/-- § 360 Abs 1 und RS0126255: Das Gericht, das die Wiederaufnahme zugunsten des Beschuldigten für zulässig erklärt, kann sofort ein Urteil fällen, wodurch der Beschuldigte freigesprochen oder seinem Antrag auf
    Anwendung eines milderen Strafsatzes stattgegeben wird. Wird die Wiederaufnahme zugunsten für zulässig erklärt, `besteht` die Befugnis; bei einer Wiederaufnahme nach § 221 FinStrG scheidet der sofortige Freispruch
    nach § 360 aus (`ausgeschlossen`, die Sperre schlägt die Befugnis); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p360/abs1 -/
def sofortigesUrteil360 (zugunstenFuerZulaessigErklaert : Bool) (wiederaufnahmeNach221FinStrG : Bool) : Ausgang :=
  geltendmachungMoeglich (if wiederaufnahmeNach221FinStrG then .ausgeschlossen else .nichtGeregelt) (hinreichend zugunstenFuerZulaessigErklaert)

/-- § 360 Abs 2, § 362 Abs 2 Satz 2 und RS0101081: Der Freigesprochene kann die Veröffentlichung des Erkenntnisses verlangen (`besteht`), auch bei nur teilweisem Freispruch unter Neubemessung der Strafe; ohne
    Freispruch sagt der Satz nichts (`nichtGeregelt`).
    * @key p360/abs2
    * @key p362/abs2/satz2 -/
def veroeffentlichungVerlangen (u : Freispruchsumfang) : Ausgang :=
  match u with
  | .ganz | .nurTeilweiseMitNeubemessungDerStrafe => .besteht
  | .keiner => .nichtGeregelt

/-! ## § 362: Außerordentliche Wiederaufnahme durch den Obersten Gerichtshof -/

/-- Der Anlass der außerordentlichen Wiederaufnahme (§ 362 Abs 1 Z 1 und Z 2). -/
inductive Anlass362 where
  | vorlaeufigeBeratungOderOeffentlicheVerhandlung
  | aktenpruefungAufAntragDesGeneralprokurators
  | anderer
  deriving DecidableEq, Repr

/-- Das Gericht in § 362 (Abs 1, Abs 5 und Analogie). -/
inductive Gericht362 where
  | oberstesGericht
  | anderesGericht
  deriving DecidableEq, Repr

/-- § 362 Abs 1 Satz 1, Z 1 und Z 2 und RS0100058: Der Oberste Gerichtshof ist berechtigt, nach Anhörung des Generalprokurators im außerordentlichen Weg und ohne an die Bedingungen des § 353 gebunden zu sein, die
    Wiederaufnahme zugunsten des wegen eines Verbrechens oder Vergehens Verurteilten zu verfügen, wenn sich ihm bei der vorläufigen Beratung über eine Nichtigkeitsbeschwerde oder nach der öffentlichen Verhandlung (Z 1)
    oder bei einer auf besonderen Antrag der Generalprokuratur vorgenommenen Prüfung der Akten (Z 2) erhebliche Bedenken gegen die Richtigkeit der dem Urteil zugrunde gelegten Tatsachen ergeben, die auch nicht durch
    einzelne vom Obersten Gerichtshof angeordnete Erhebungen beseitigt werden. Sind alle Voraussetzungen erfüllt (Anlass der Z 1 oder Z 2, Verurteilung wegen Verbrechens oder Vergehens, Anhörung, erhebliche Bedenken und nicht
    beseitigt), `besteht` die Befugnis; sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen`. Eine amtswegige Maßnahme nach Z 1 im zweiten Rechtsgang hinsichtlich bereits im ersten Rechtsgang rechtskräftiger
    Schuldsprüche ist ausgeschlossen (RS0100058, feststehende Sperre, die die Befugnis schlägt).
    * @key p362/abs1/satz1
    * @key p362/abs1/z1
    * @key p362/abs1/z2 -/
def wiederaufnahmeDurchOgh (verurteiltWegenVerbrechenOderVergehen generalprokuratorAngehoert : Bool) (anlass : Anlass362) (erheblicheBedenken bedenkenNichtDurchErhebungenBeseitigt : Wertung)
    (zweiterRechtsgangUndSchuldspruchImErstenRechtskraeftig : Bool) : Ausgang :=
  geltendmachungMoeglich
    (if anlass = .vorlaeufigeBeratungOderOeffentlicheVerhandlung && zweiterRechtsgangUndSchuldspruchImErstenRechtskraeftig then .ausgeschlossen else .nichtGeregelt)
    (vonWertungHinreichend
      (Wertung.und (Wertung.ofBool (verurteiltWegenVerbrechenOderVergehen && generalprokuratorAngehoert && decide (anlass ≠ .anderer)))
        (Wertung.und erheblicheBedenken bedenkenNichtDurchErhebungenBeseitigt)))

/-- § 362 Abs 2 Satz 1: Der Oberste Gerichtshof kann in solchen Fällen auch sofort ein neues Urteil schöpfen, mit dem der Beschuldigte freigesprochen oder ein milderer Strafsatz auf ihn angewendet wird; hiefür ist
    jedoch Einstimmigkeit erforderlich. Die Einstimmigkeit ist notwendig (ohne sie `ausgeschlossen`); sonst gilt das Ergebnis des Abs 1 (Eingabe), wenn das neue Urteil ein Freispruch oder die Anwendung eines milderen
    Strafsatzes ist; anderer Inhalt: nichts (`nichtGeregelt`).
    * @key p362/abs2/satz1 -/
def sofortigesNeuesUrteilOgh (ergebnisAbs1 : Ausgang) (einstimmig freispruchOderMilderer : Bool) : Ausgang :=
  geltendmachungMoeglich (vonWertungNotwendig (Wertung.ofBool einstimmig)) (if freispruchOderMilderer then ergebnisAbs1 else .nichtGeregelt)

/-- Was mit einem Antrag Privater geschieht (§ 362 Abs 3). -/
inductive Folge362Abs3 where
  | abweisungDurchDasGericht
  | eroerterungInDerMuendlichenVerhandlung
  deriving DecidableEq, Repr

/-- § 362 Abs 3: Anträge von Privaten, die auf Herbeiführung eines der erwähnten Beschlüsse des Obersten Gerichtshofs abzielen, sind von den Gerichten abzuweisen, bei denen sie einlaufen; sie dürfen niemals zum
    Gegenstand der Erörterung in der mündlichen Verhandlung gemacht werden. Bei einem Antrag Privater `besteht` die Pflicht zur Abweisung und ist die Erörterung `ausgeschlossen`; für andere Anträge sagt der Absatz nichts
    (`nichtGeregelt`).
    * @key p362/abs3 -/
def antragPrivater (privater : Bool) (f : Folge362Abs3) : Ausgang :=
  if privater then (match f with | .abweisungDurchDasGericht => .besteht | .eroerterungInDerMuendlichenVerhandlung => .ausgeschlossen) else .nichtGeregelt

/-- § 362 Abs 5: Die Entscheidung über die Hemmung des Strafvollzugs und über die Verweisung des weiteren Verfahrens an das Gericht eines anderen Sprengels steht nur dem Obersten Gerichtshof zu: Bei der vom Obersten
    Gerichtshof verfügten Wiederaufnahme `besteht` die Zuständigkeit für ihn, für jedes andere Gericht ist sie `ausgeschlossen`; ohne solche Verfügung sagt der Absatz nichts (`nichtGeregelt`).
    * @key p362/abs5 -/
def zustaendigkeitHemmungUndVerweisung (g : Gericht362) (wiederaufnahmeVomOghVerfuegt : Bool) : Ausgang :=
  if wiederaufnahmeVomOghVerfuegt then (match g with | .oberstesGericht => .besteht | .anderesGericht => .ausgeschlossen) else .nichtGeregelt

/-- Rechtsprechung (RS0117312, RS0117416) zu § 362 Abs 1 Z 2 (Analogie): Der Gerichtshof zweiter Instanz ist nicht berechtigt, seine Berufungsentscheidung in analoger Anwendung der Vorschriften des
    XX. Hauptstücks zu beseitigen (`ausgeschlossen`); eine derartige Kompetenz kommt nur dem Obersten Gerichtshof zu. Stellt sich heraus, dass die Entscheidung des Oberlandesgerichts auf einer in tatsächlicher Hinsicht objektiv
    falschen Verfahrensgrundlage ergangen ist, ohne dass ihm ein Rechtsfehler unterlief, kommt auf Antrag des Generalprokurators die analoge Anwendung durch den Obersten Gerichtshof in Betracht (`besteht`); sonst sagt
    der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 362. -/
def analogeAnwendung362Z2 (g : Gericht362) (aufAntragDesGeneralprokurators objektivFalscheVerfahrensgrundlageOhneRechtsfehler : Bool) : Ausgang :=
  match g with
  | .anderesGericht => .ausgeschlossen
  | .oberstesGericht => hinreichend (aufAntragDesGeneralprokurators && objektivFalscheVerfahrensgrundlageOhneRechtsfehler)

/-- Rechtsprechung (RS0123504) zu § 362 Abs 1: Die Erheblichkeitsschwelle ist bei der Kontrolle medienrechtlicher Entscheidungen in tatsächlicher Hinsicht niedriger anzusetzen als in anderen Fällen (`besteht`);
    für andere Entscheidungen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 362. -/
def erheblichkeitsschwelleNiedriger (medienrechtlicheEntscheidung : Bool) : Ausgang := hinreichend medienrechtlicheEntscheidung

/-- Rechtsprechung (RS0116735) zu § 362: Feststellungsmängel können nur durch die Bezeichnung von Indizien geltend gemacht werden, die in der Hauptverhandlung vorgekommen sind (notwendige Bedingung); nicht in der
    Hauptverhandlung vorgekommene aktenkundige Hinweise sind der außerordentlichen Wiederaufnahme nach § 362 vorbehalten. Sind die Indizien nicht in der Hauptverhandlung vorgekommen, ist die Geltendmachung als
    Feststellungsmangel `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 362. -/
def feststellungsmangelGeltendmachbar (indizienInDerHauptverhandlungVorgekommen : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool indizienInDerHauptverhandlungVorgekommen)

/-! ## § 363: Hauptverfahren ohne Wiederaufnahme -/

/-- § 363: Das Hauptverfahren kann unabhängig von den Voraussetzungen der Wiederaufnahme durchgeführt werden, wenn der zur Klage noch berechtigte Privatankläger die Anklage einbringt, während im früheren Verfahren die
    Einstellung oder ein freisprechendes Urteil lediglich wegen Mangels des erforderlichen Antrags eines Opfers (§ 71) erfolgt ist. Sind alle drei Voraussetzungen erfüllt, `besteht` die Befugnis; sonst sagt der Satz
    nichts (`nichtGeregelt`).
    * @key p363/t1 -/
def hauptverfahrenOhneWiederaufnahme (privatanklaegerNochZurKlageBerechtigt anklageEingebracht einstellungOderFreispruchLediglichWegenFehlendemOpferantrag : Bool) : Ausgang :=
  hinreichend (privatanklaegerNochZurKlageBerechtigt && anklageEingebracht && einstellungOderFreispruchLediglichWegenFehlendemOpferantrag)

/-! ## Sätze -/

/-- Ohne Bewilligung `besteht` die Aufhebung des früheren Urteils nie, für jede Grundlage. -/
theorem aufhebung_nie_ohne_bewilligung (g : Bewilligungsgrund) : aufhebungDesFruehrenUrteils g false ≠ .besteht := by
  cases g <;> decide

/-- Brücke zu `Rechtsmittelschranken.schlechterstellung`: Bei einer Bewilligung zum Nachteil (§§ 352, 355, 356) sagt § 358 Abs 5 nichts, für jeden Gegenstand und jede Eingabe der Schlechterstellung. -/
theorem verschlechterungsverbot_nur_bei_zugunsten (g : Bewilligungsgrund) (gegenstand : AustrianLawLean.StPO.Rechtsmittelschranken.Gegenstand) (w : Wertung) (h : g.nurZugunsten = false) :
    verschlechterungsverbot g gegenstand w = .nichtGeregelt := by
  simp [verschlechterungsverbot, h, schlechterstellung]

/-- Ohne Beschluss hemmt der Antrag des Verurteilten den Vollzug nie, für jede Eingabe der Anhörung und der Angemessenheit. -/
theorem antrag_hemmt_nicht_ohne_beschluss (a : Bool) (w : Wertung) : vollzugGehemmt a w false = .ausgeschlossen := by
  cases a <;> cases w <;> decide

/-- Bei einer Wiederaufnahme nach § 221 FinStrG scheidet der sofortige Freispruch aus, auch wenn die Wiederaufnahme zugunsten für zulässig erklärt wurde. -/
theorem sofortiges_urteil_nicht_bei_finstrg (b : Bool) : sofortigesUrteil360 b true = .ausgeschlossen := by
  cases b <;> decide

/-- Ohne Einstimmigkeit kann der Oberste Gerichtshof kein neues Urteil schöpfen, für jedes Ergebnis des Abs 1 und jeden Inhalt. -/
theorem neues_urteil_nur_einstimmig (a : Ausgang) (b : Bool) : sofortigesNeuesUrteilOgh a false b = .ausgeschlossen := by
  cases a <;> cases b <;> decide

/-- Beispiele zu § 357: die Zuständigkeit je Lage (und kein anderes Gericht), die Frist von 14 Tagen (Zustellung am Samstag, dem 12. Dezember 2026: rechnerisches Ende am Samstag, dem 26. Dezember 2026, der auch
    Feiertag ist, verschoben auf Montag, den 28. Dezember 2026; Zustellung am Donnerstag, dem 10. Dezember 2026: Ende am Donnerstag, dem 24. Dezember 2026), die Äußerung am Fristende und am Tag danach, die Form der
    Entscheidung, die Befugnisse und Pflichten des Gerichts, die Hemmung des Strafvollzugs, die Rechtssätze zur mündlichen Verhandlung, zum Gehör, zum Verfahrensgegenstand und zur Untersuchungshaft. -/
theorem verfahren_357_beispiele :
    landesgerichtFuerAntrag .gerichtlicheEinstellungImErmittlungsverfahren .dasDieEinstellungBeschlossenHat = .besteht ∧
    landesgerichtFuerAntrag .ruecktrittNichtBlossVorlaeufig .dasImErmittlungsverfahrenZustaendigGewesenWaere = .besteht ∧
    landesgerichtFuerAntrag .uebrige .dasFuerDasHauptverfahrenZustaendigWar = .besteht ∧
    landesgerichtFuerAntrag .uebrige .dasDieEinstellungBeschlossenHat = .nichtGeregelt ∧ landesgerichtFuerAntrag .uebrige .einAnderes = .nichtGeregelt ∧
    aeusserungsfristEnde357 (argKalender .offen) (tagNr 2026 12 12) = tagNr 2026 12 28 ∧ aeusserungsfristEnde357 (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    aeusserungRechtzeitig (argKalender .offen) (tagNr 2026 12 12) (tagNr 2026 12 28) = true ∧ aeusserungRechtzeitig (argKalender .offen) (tagNr 2026 12 12) (tagNr 2026 12 29) = false ∧
    zustellungAnGegner357 true = .besteht ∧ zustellungAnGegner357 false = .nichtGeregelt ∧
    ermittlungenAnordnen .ja = .besteht ∧ ermittlungenAnordnen .nein = .nichtGeregelt ∧ ermittlungenAnordnen .offen = .offen ∧
    aeusserungsgelegenheit true = .besteht ∧ aeusserungsgelegenheit false = .nichtGeregelt ∧
    entscheidungsformZulaessig .beschluss = .besteht ∧ entscheidungsformZulaessig .urteil = .ausgeschlossen ∧
    muendlicheVerhandlungAnberaumen .ja = .besteht ∧ muendlicheVerhandlungAnberaumen .nein = .nichtGeregelt ∧
    unterbleibenVerfahrensfehler .nein = .ausgeschlossen ∧ unterbleibenVerfahrensfehler .ja = .nichtGeregelt ∧ unterbleibenVerfahrensfehler .offen = .offen ∧
    verhandlungOeffentlich true = .ausgeschlossen ∧ verhandlungOeffentlich false = .nichtGeregelt ∧
    gelegenheitZurTeilnahme true = .besteht ∧ gelegenheitZurTeilnahme false = .nichtGeregelt ∧
    gehoersverstossSaniert .ja = .besteht ∧ gehoersverstossSaniert .nein = .nichtGeregelt ∧
    verfahrensgegenstandUeberschritten true = .ausgeschlossen ∧ verfahrensgegenstandUeberschritten false = .nichtGeregelt ∧
    rechtmaessigkeitPruefbar true = .ausgeschlossen ∧ rechtmaessigkeitPruefbar false = .nichtGeregelt ∧
    vollzugGehemmt true .ja true = .besteht ∧ vollzugGehemmt false .ja true = .ausgeschlossen ∧ vollzugGehemmt true .nein true = .ausgeschlossen ∧
    vollzugGehemmt true .offen true = .offen ∧ vollzugGehemmt true .ja false = .ausgeschlossen ∧
    hemmungsbefugnisOgh true = .besteht ∧ hemmungsbefugnisOgh false = .nichtGeregelt ∧
    hemmungsantragsrechtOgh true = .ausgeschlossen ∧ hemmungsantragsrechtOgh false = .nichtGeregelt ∧
    untersuchungshaftEingerechnet true = .ausgeschlossen ∧ untersuchungshaftEingerechnet false = .besteht := by
  decide +kernel

/-- Beispiele zu § 358: die Aufhebung bei Bewilligung (auch nach § 362), nicht nach § 352; der Strafausspruch je Umfang; die Folgen bis zur neuerlichen Entscheidung; die Pflichten nach Bewilligung; der Stand des
    Ermittlungsverfahrens, außer beim sofortigen Urteil; Veröffentlichung, Anrechnung und Rechtsmittel; das Verschlechterungsverbot nur bei Bewilligung zugunsten und nur bei wirklicher Schlechterstellung; die
    Analogiefälle. -/
theorem wirkung_358_beispiele :
    aufhebungDesFruehrenUrteils .nach353 true = .besteht ∧ aufhebungDesFruehrenUrteils .durchOghNach362 true = .besteht ∧ aufhebungDesFruehrenUrteils .nach356 false = .nichtGeregelt ∧
    aufhebungDesFruehrenUrteils .nach352 true = .nichtGeregelt ∧
    strafausspruchAufgehoben .schuldspruchGanz = .besteht ∧ strafausspruchAufgehoben .schuldspruchTeilweiseMitFreispruchInsoweit = .besteht ∧
    strafausspruchAufgehoben .nurHinsichtlichEinesFreispruchs = .ausgeschlossen ∧
    folgenBleibenAufrecht false = .besteht ∧ folgenBleibenAufrecht true = .nichtGeregelt ∧
    vollzugEinzustellen true = .besteht ∧ vollzugEinzustellen false = .nichtGeregelt ∧
    standNachBewilligung true false = .besteht ∧ standNachBewilligung true true = .ausgeschlossen ∧ standNachBewilligung false false = .nichtGeregelt ∧
    pflichtDerStaatsanwaltschaftNach358 true true = .besteht ∧ pflichtDerStaatsanwaltschaftNach358 true false = .nichtGeregelt ∧
    veroeffentlichungNachEinstellung true = .besteht ∧ veroeffentlichungNachEinstellung false = .nichtGeregelt ∧
    anrechnungErlittenerStrafe true true = .besteht ∧ anrechnungErlittenerStrafe true false = .nichtGeregelt ∧ anrechnungErlittenerStrafe false true = .nichtGeregelt ∧
    verschlechterungsverbot .nach353 .strafausspruch .ja = .ausgeschlossen ∧ verschlechterungsverbot .nach353 .strafausspruch .nein = .nichtGeregelt ∧
    verschlechterungsverbot .durchOghNach362 .strafausspruch .ja = .ausgeschlossen ∧ verschlechterungsverbot .nach355 .strafausspruch .ja = .nichtGeregelt ∧
    verschlechterungsverbot .nach353 .rechtlicheBeurteilung .ja = .nichtGeregelt ∧
    rechtsmittelGegenNeuesErkenntnis true = .besteht ∧ rechtsmittelGegenNeuesErkenntnis false = .nichtGeregelt ∧
    analogeWirkungNach358 .berufungAlsVerspaetetZurueckgewiesenAufUnrichtigerGrundlage = .besteht ∧ analogeWirkungNach358 .doppelteEntscheidungUeberDieStrafberufung = .besteht ∧
    analogeWirkungNach358 .sonstigeEntscheidung = .nichtGeregelt ∧
    veroeffentlichungVerlangen .ganz = .besteht ∧ veroeffentlichungVerlangen .nurTeilweiseMitNeubemessungDerStrafe = .besteht ∧ veroeffentlichungVerlangen .keiner = .nichtGeregelt := by
  decide

/-- Beispiele zu §§ 360, 362 und 363: das sofortige Urteil (nicht nach § 221 FinStrG, ohne Zulässigkeit nichts); die außerordentliche Wiederaufnahme mit beiden Anlässen, mit offenen Bedenken, ohne Anhörung, im
    zweiten Rechtsgang (nur bei Z 1 gesperrt); das neue Urteil nur einstimmig; Anträge Privater; die Zuständigkeit für Hemmung und Verweisung; die Analogie; die Erheblichkeitsschwelle; die Feststellungsmängel; § 363. -/
theorem oberster_gerichtshof_beispiele :
    sofortigesUrteil360 true false = .besteht ∧ sofortigesUrteil360 false false = .nichtGeregelt ∧ sofortigesUrteil360 true true = .ausgeschlossen ∧
    wiederaufnahmeDurchOgh true true .vorlaeufigeBeratungOderOeffentlicheVerhandlung .ja .ja false = .besteht ∧
    wiederaufnahmeDurchOgh true true .aktenpruefungAufAntragDesGeneralprokurators .ja .ja false = .besteht ∧
    wiederaufnahmeDurchOgh true true .anderer .ja .ja false = .nichtGeregelt ∧ wiederaufnahmeDurchOgh true true .aktenpruefungAufAntragDesGeneralprokurators .offen .ja false = .offen ∧
    wiederaufnahmeDurchOgh true true .aktenpruefungAufAntragDesGeneralprokurators .ja .nein false = .nichtGeregelt ∧ wiederaufnahmeDurchOgh true false .aktenpruefungAufAntragDesGeneralprokurators .ja .ja false = .nichtGeregelt ∧
    wiederaufnahmeDurchOgh false true .aktenpruefungAufAntragDesGeneralprokurators .ja .ja false = .nichtGeregelt ∧
    wiederaufnahmeDurchOgh true true .vorlaeufigeBeratungOderOeffentlicheVerhandlung .ja .ja true = .ausgeschlossen ∧
    wiederaufnahmeDurchOgh true true .aktenpruefungAufAntragDesGeneralprokurators .ja .ja true = .besteht ∧
    sofortigesNeuesUrteilOgh .besteht true true = .besteht ∧ sofortigesNeuesUrteilOgh .besteht false true = .ausgeschlossen ∧ sofortigesNeuesUrteilOgh .besteht true false = .nichtGeregelt ∧
    sofortigesNeuesUrteilOgh .offen true true = .offen ∧ sofortigesNeuesUrteilOgh .nichtGeregelt true true = .nichtGeregelt ∧
    antragPrivater true .abweisungDurchDasGericht = .besteht ∧ antragPrivater true .eroerterungInDerMuendlichenVerhandlung = .ausgeschlossen ∧
    antragPrivater false .abweisungDurchDasGericht = .nichtGeregelt ∧
    zustaendigkeitHemmungUndVerweisung .oberstesGericht true = .besteht ∧ zustaendigkeitHemmungUndVerweisung .anderesGericht true = .ausgeschlossen ∧
    zustaendigkeitHemmungUndVerweisung .anderesGericht false = .nichtGeregelt ∧
    analogeAnwendung362Z2 .anderesGericht true true = .ausgeschlossen ∧ analogeAnwendung362Z2 .oberstesGericht true true = .besteht ∧
    analogeAnwendung362Z2 .oberstesGericht false true = .nichtGeregelt ∧ analogeAnwendung362Z2 .oberstesGericht true false = .nichtGeregelt ∧
    erheblichkeitsschwelleNiedriger true = .besteht ∧ erheblichkeitsschwelleNiedriger false = .nichtGeregelt ∧
    feststellungsmangelGeltendmachbar true = .nichtGeregelt ∧ feststellungsmangelGeltendmachbar false = .ausgeschlossen ∧
    hauptverfahrenOhneWiederaufnahme true true true = .besteht ∧ hauptverfahrenOhneWiederaufnahme true true false = .nichtGeregelt ∧
    hauptverfahrenOhneWiederaufnahme false true true = .nichtGeregelt ∧ hauptverfahrenOhneWiederaufnahme true false true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.WiederaufnahmeVerfahren
