import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Fristart78


/-!
# Zahlungsvereinbarung und Innehalten des Vollstreckungsorgans (§§ 45a, 46 EO)

Das Modul erfasst die Aufschiebung bei einer Zahlungsvereinbarung (§ 45a Abs 1 Satz 1: auf Antrag oder mit Zustimmung des betreibenden Gläubigers, ohne Sicherheitsleistung), die Sperre der Fortsetzung für drei Monate ab Einlangen des Aufschiebungsantrags (Satz 2), die Einstellung, wenn die Fortsetzung nicht binnen zwei Jahren beantragt wird (Satz 3, je Lesart zum Beginn), die Entscheidung einer Behörde über die Zahlungsfrist für Forderungen der Gebietskörperschaften mit der Wirkung einer Zahlungsvereinbarung (Abs 2 Satz 1, mit § 40 Abs 1 Satz 4), ihre Fortsetzung und Einstellung (Abs 2 Satz 2 und 3) sowie das Innehalten des Vollstreckungsorgans nach § 46. Die Sichten Wortlaut und Rechtsprechung rechnen über `Zustaendigkeit5b.Sicht5b` und `Zustaendigkeit5b.beide5b`, die Fristenden über `Fristart78.ende78` und `Bewilligung7.rahmen7`, der Zeitpunkt des § 46 über `Einwendungen35.nachTag35`, der Abgleich mit § 40 über `Einstellung39.einstellung40`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 45a (`NOR40233558`), § 46 (`NOR40041560`).

Frühere Fassung (Geltung bis 31. Juli 2017 nach RIS, abgefragt mit diesem Stichtag): § 45a (`NOR40041559`) bestand nur aus den drei Sätzen des heutigen Abs 1. Zum Übergang § 499 Abs 1 (`NOR40233962`, in `Uebergang497`).

Zitate:
* **§ 45a EO:**
  * § 45a Abs 1 Satz 1: „Die Exekution zur Hereinbringung einer Geldforderung ist auf Antrag des betreibenden Gläubigers oder mit dessen Zustimmung durch Beschluss ohne Auferlegung einer Sicherheitsleistung aufzuschieben, wenn zwischen den Parteien eine Zahlungsvereinbarung getroffen wurde.“
  * § 45a Abs 1 Satz 2: „Sie kann erst nach Ablauf von drei Monaten ab Einlangen des Aufschiebungsantrags bei Gericht fortgesetzt werden.“
  * § 45a Abs 1 Satz 3: „Wird die Fortsetzung nicht innerhalb von zwei Jahren beantragt, so ist die Exekution zur Hereinbringung einer Geldforderung einzustellen.“
  * § 45a Abs 2 Satz 1: „Die Entscheidung einer Behörde, die Zahlungsfrist für eine den Gebietskörperschaften zustehende Forderung zu verlängern oder die Entrichtung in Teilbeträgen zu gestatten, hat die Wirkung einer Zahlungsvereinbarung nach Abs. 1.“
  * § 45a Abs 2 Satz 2: „Das Exekutionsverfahren kann nach Ablauf der Zahlungsfrist oder nach Eintritt eines Terminverlustes fortgesetzt werden.“
  * § 45a Abs 2 Satz 3: „Wird die Fortsetzung nicht innerhalb von einem Jahr nach Ablauf der Zahlungsfrist beantragt, so ist die Exekution einzustellen.“
* **§ 46 EO:**
  * § 46: „Das Vollstreckungsorgan darf mit der Vollziehung der ihm aufgetragenen Exekutionshandlung nur dann innehalten, wenn ihm nachgewiesen wird, dass der betreibende Gläubiger nach Erlassung des Exekutionstitels befriedigt worden ist, Stundung bewilligt hat oder von der Fortsetzung des Exekutionsverfahrens abgestanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 45a (7 Treffer, alle gelesen), § 46 (3 Treffer, alle gelesen). Die Rechtssätze zu § 45a stammen alle von Gerichten zweiter Instanz. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 45a, LG Wiener Neustadt **RWN0000026** (`ECLI:AT:LG00239:2017:RWN0000026`, 17R151/17b; 2017-10-06; Gericht zweiter Instanz, nicht bindend): »Wird einer betreibenden Partei die Aufschiebung nach § 42 EO iVm §§ 7, 9 GEG bewilligt, kann dieser Aufschiebungsantrag nicht unter § 45a EO subsumiert werden, sodass die in § 45a dritter Satz EO normierte Frist nicht anwendbar ist.« Einordnung: Zu einer früheren Gliederung (‚§ 45a dritter Satz‘); die Aufschiebung nach § 42 mit §§ 7, 9 GEG ist keine nach § 45a, die Frist des Abs 1 Satz 3 gilt für sie nicht. Bestätigt, dass `einstellung45a` nur an die Aufschiebung nach § 45a anknüpft; die Aufschiebung nach § 42 ist nicht Gegenstand dieses Moduls.
* § 45a, LG Leoben **RLE0000036** (`ECLI:AT:LG00609:2015:RLE0000036`, 32R39/15b; 2015-07-30; Gericht zweiter Instanz, nicht bindend): »Auch im Zivilteilungsverfahren nach den §§ 352 ff EO ist die Aufschiebung nach §§ 45a, 200a EO möglich und zulässig. Notwendige Voraussetzung dafür ist aber die Zustimmung des Verpflichteten.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `aufschiebung45a` mit `Exekutionsart45a.zivilteilung` (Zustimmung des Verpflichteten als notwendige Bedingung).
* § 45a, Landesgericht (ECLI-Gerichtscode LG00469) **RRD0000031** (`ECLI:AT:LG00469:2008:RRD0000031`, 6R123/08t; 2008-05-15; Gericht zweiter Instanz, nicht bindend): »Die Aufschiebung der Exekution über Antrag des betreibenden Gläubigers gemäß § 45a EO führt nicht zu einer Hemmung der Frist des § 256 Abs.2 EO, weil die mit der Aufschiebung verbundene Verzögerung dem Willensbereich des betreibenden Gläubigers zuzuordnen ist.« Einordnung: Wirkung der Aufschiebung auf die Frist des § 256 Abs 2; steht in Spannung zu LG für ZRS Wien RWZ0000091 (Gerichte zweiter Instanz entscheiden verschieden). Gerechnet in `Pfaendung253.endeNach256` als Lesart `Pfaendung253.Lesart256.hemmtNicht`; hier nicht modelliert.
* § 45a, LG Feldkirch **RFE0000148** (`ECLI:AT:LG00929:2006:RFE0000148`, 2R85/06z; 2006-03-30; Gericht zweiter Instanz, nicht bindend): »1. Der Aufschiebungstatbestand des § 45a EO ist auf alle Arten von Exekutionsverfahren, also auch auf die Räumungsexekution, anzuwenden. 2. Die Anmerkung zu TP 1 RAT gilt nur in Exekutionsverfahren auf bewegliche körperliche Sachen und Geldforderungen. Naturalexektionen - wie die Räumungsexekution - sind davon nicht betroffen. Deshalb stehen der betreibenden Partei für ihren Aufschiebungsantrag nach § 45a EO Kosten nach TP 1 RAT zu.« Einordnung: Satz 1 über den Wortlaut hinaus (siehe Spannungen); gerechnet in `aufschiebung45a` mit `Exekutionsart45a.raeumung`. Satz 2 (Kosten nach dem RATG) nicht modelliert.
* § 45a, LG für ZRS Wien **RWZ0000091** (`ECLI:AT:LG00003:2006:RWZ0000091`, 46R988/05t; 2006-01-27; Gericht zweiter Instanz, nicht bindend): »Die Frist des § 256 Abs 2 EO wird durch eine Aufschiebung gemäß § 45a EO gehemmt.« Einordnung: Gegenteil von RRD0000031 (Hemmung der Frist des § 256 Abs 2); gerechnet in `Pfaendung253.endeNach256` als Lesart `Pfaendung253.Lesart256.hemmt`; hier nicht modelliert.
* § 45a, LG für ZRS Wien **RWZ0000088** (`ECLI:AT:LG00003:2005:RWZ0000088`, 46R754/05f; 2005-09-16; Gericht zweiter Instanz, nicht bindend): »Die zum Zwecke der Aufschiebung der Exekution nach § 45a EO abgeschlossene Ratenvereinbarung ist vom Einheitssatz gedeckt. § 23 RATG ist nicht anzuwenden.« Einordnung: Kosten der Ratenvereinbarung (RATG); nicht modelliert.
* § 45a, LG Eisenstadt **RES0000067** (`ECLI:AT:LG00309:2004:RES0000067`, 13R328/04i; 2004-12-22; Gericht zweiter Instanz, nicht bindend): »Aus § 405 Abs. 6 EO ist nicht abzuleiten, dass die Wirkungen eines im Jahr 2003 gefassten Aufschiebungsbeschlusses nach § 200a EO aF durch die EO-Novelle 2003 verändert werden. Es kann aus § 405 Abs. 6 EO somit nicht abgeleitet werden, dass in bereits gefasste Beschlüsse eingegriffen wird. Die mit der Aufschiebung nach § 200a EO idF vor der EO-Novelle 2003 verbundene Wirkung, dass Exekutionen bereits nach einem Jahr einzustellen sind, blieb somit auch durch die EO-Novelle 2003 unberührt, zumal eine rückwirkende Wirksamkeit im Gesetz nicht angeordnet wurde.« Einordnung: Übergangsrecht zu § 200a aF und der EO-Novelle 2003; das Modell rechnet die geltende Fassung. Nicht modelliert.
* § 46, OGH **RS0118550** (`ECLI:AT:OGH0002:2004:RS0118550`, 3Ob92/03f; 3Ob32/06m; 2006-04-26): »§ 12a AO verpflichtet einerseits, wenn bereits nach Ausgleichseröffnung eine Räumungsexekution vollzogen werden soll, direkt den Gerichtsvollzieher, mit dem Vollzug innezuhalten, sie somit vorläufig auszusetzen und schafft somit neben § 46 EO und § 34a MRG einen weiteren Innehaltungsgrund; dies freilich ausgehend vom Gesetzestext abweichend von § 46 EO nur auf Antrag der verpflichteten Partei. Der Gerichtsvollzieher hat dann darüber dem Exekutionsgericht unverzüglich zu berichten. Andererseits wird durch die genannte Bestimmung - wenn eine Räumungsexekution nicht unmittelbar vollzogen werden soll und daher (noch) gar kein Gerichtsvollzieher einschreitet - der verpflichteten Partei das Recht eingeräumt, einen nicht in § 42 EO genannten Aufschiebungsantrag eigener Art zu stellen, über den das Exekutionsgericht mit Beschluss zu entscheiden hat.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `innehalten46` mit `Grund46.anderesGesetz`.
* § 46, OGH **RS0001071** (`ECLI:AT:OGH0002:1977:RS0001071`, 3Ob14/77; 1977-03-01): »Die "unter dem Zwange" der unmittelbar bevorstehenden Durchführung der Exekution vorgenommene Ausfolgung ("freiwillige Zahlung") des hereinzubringenden oder zu sichernden Forderungsbetrages ist der zwangsweisen Abnahme des Geldes gleichzustellen.« Einordnung: Die unter dem Zwang der Exekution geleistete Zahlung steht der zwangsweisen Abnahme gleich; ob sie eine Befriedigung nach § 46 ist, die dem Vollstreckungsorgan nachgewiesen wird, betrifft der Rechtssatz nicht. Nicht modelliert.
* § 46, OGH **RS0000598** (`ECLI:AT:OGH0002:1972:RS0000598`, 3Ob115/72; 1972-11-09): »Das Exekutionsverfahren hat, sofern nicht einer der im Gesetz erschöpfend angeführten Ausnahmefälle vorliegt, ohne Unterbrechung seinen Fortgang zu nehmen. Nur durch einen dem Gesetz entsprechenden Einstellungsantrag kann ein betreibender Gläubiger die Aufhebung der Exekution herbeiführen, nicht jedoch durch weniger weitgehende Erklärungen, etwa durch die Äußerung, mit der Absetzung des Verkaufstermins oder, wie hier, mit dem Innehalten der Exekution einverstanden zu sein.« Einordnung: Das Einverständnis mit dem Innehalten ist kein Abstehen (siehe Spannungen); gerechnet in `grund46` und `innehalten46` mit `Grund46.einverstandenMitInnehalten`, ebenso in `Einstellung39.erklaerung39` für § 39 Abs 1 Z 6.

## Spannungen

### Aufschiebung nach § 45a auch bei Exekutionen, die keine Geldforderung hereinbringen
**Art:** Gerichte

**Wortlaut:** § 45a Abs 1 Satz 1 EO: „Die Exekution zur Hereinbringung einer Geldforderung ist auf Antrag des betreibenden Gläubigers oder mit dessen Zustimmung durch Beschluss ohne Auferlegung einer Sicherheitsleistung aufzuschieben, wenn zwischen den Parteien eine Zahlungsvereinbarung getroffen wurde.“ (`NOR40233558`)

**Rechtsprechung:** LG Feldkirch RFE0000148, Entscheidung von 2006 (zweite Instanz): »1. Der Aufschiebungstatbestand des § 45a EO ist auf alle Arten von Exekutionsverfahren, also auch auf die Räumungsexekution, anzuwenden. 2. Die Anmerkung zu TP 1 RAT gilt nur in Exekutionsverfahren auf bewegliche körperliche Sachen und Geldforderungen. Naturalexektionen - wie die Räumungsexekution - sind davon nicht betroffen. Deshalb stehen der betreibenden Partei für ihren Aufschiebungsantrag nach § 45a EO Kosten nach TP 1 RAT zu.« LG Leoben RLE0000036, Entscheidung von 2015 (zweite Instanz): »Auch im Zivilteilungsverfahren nach den §§ 352 ff EO ist die Aufschiebung nach §§ 45a, 200a EO möglich und zulässig. Notwendige Voraussetzung dafür ist aber die Zustimmung des Verpflichteten.«

**Modell:** `aufschiebung45a` rechnet beide Sichten: Für die Räumungsexekution sagt der Wortlaut nichts (‚nicht geregelt‘), nach der Rechtsprechung zweiter Instanz ist aufzuschieben (`besteht`); im Zivilteilungsverfahren nur mit Zustimmung des Verpflichteten. `aufschiebungBeide45a` gibt `offen` (`aufschiebung45a_sichten`).

### Innehalten auch aus Gründen anderer Gesetze
**Art:** Ergänzung

**Wortlaut:** § 46 EO: „Das Vollstreckungsorgan darf mit der Vollziehung der ihm aufgetragenen Exekutionshandlung nur dann innehalten, wenn ihm nachgewiesen wird, dass der betreibende Gläubiger nach Erlassung des Exekutionstitels befriedigt worden ist, Stundung bewilligt hat oder von der Fortsetzung des Exekutionsverfahrens abgestanden ist.“ (`NOR40041560`)

**Rechtsprechung:** OGH RS0118550, zuletzt 2006: »§ 12a AO verpflichtet einerseits, wenn bereits nach Ausgleichseröffnung eine Räumungsexekution vollzogen werden soll, direkt den Gerichtsvollzieher, mit dem Vollzug innezuhalten, sie somit vorläufig auszusetzen und schafft somit neben § 46 EO und § 34a MRG einen weiteren Innehaltungsgrund; dies freilich ausgehend vom Gesetzestext abweichend von § 46 EO nur auf Antrag der verpflichteten Partei. Der Gerichtsvollzieher hat dann darüber dem Exekutionsgericht unverzüglich zu berichten. Andererseits wird durch die genannte Bestimmung - wenn eine Räumungsexekution nicht unmittelbar vollzogen werden soll und daher (noch) gar kein Gerichtsvollzieher einschreitet - der verpflichteten Partei das Recht eingeräumt, einen nicht in § 42 EO genannten Aufschiebungsantrag eigener Art zu stellen, über den das Exekutionsgericht mit Beschluss zu entscheiden hat.«

**Modell:** `innehalten46` rechnet beide Sichten: Nach dem Wortlaut (‚nur dann‘) ist das Innehalten aus einem anderen Grund `ausgeschlossen`, nach der Rechtsprechung sagt § 46 dazu nichts (‚nicht geregelt‘, der andere Grund ist in seinem Gesetz geregelt); `innehaltenBeide46` gibt `offen` (`innehalten46_sichten`).

### Das Einverständnis mit dem Innehalten ist kein Abstehen von der Exekution
**Art:** Einschränkung

**Wortlaut:** § 46 EO: „… oder von der Fortsetzung des Exekutionsverfahrens abgestanden ist.“ (`NOR40041560`)

**Rechtsprechung:** OGH RS0000598, Entscheidung von 1972: »Das Exekutionsverfahren hat, sofern nicht einer der im Gesetz erschöpfend angeführten Ausnahmefälle vorliegt, ohne Unterbrechung seinen Fortgang zu nehmen. Nur durch einen dem Gesetz entsprechenden Einstellungsantrag kann ein betreibender Gläubiger die Aufhebung der Exekution herbeiführen, nicht jedoch durch weniger weitgehende Erklärungen, etwa durch die Äußerung, mit der Absetzung des Verkaufstermins oder, wie hier, mit dem Innehalten der Exekution einverstanden zu sein.«

**Modell:** `grund46` gibt für `Grund46.einverstandenMitInnehalten` nach dem Wortlaut `offen` (ob das Einverständnis ein Abstehen ist, sagt der Text nicht), nach der Rechtsprechung `nein`; `innehalten46` ist danach `offen` bzw. `ausgeschlossen` (`innehalten46_sichten`). Dieselbe Unterscheidung für § 39 Abs 1 Z 6 in `Einstellung39.erklaerung39`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der zwei Jahre (§ 45a Abs 1 Satz 3):** Satz 3 nennt keinen Beginn. Ab dem Einlangen des Aufschiebungsantrags (wie Satz 2) oder ab dem Beschluss über die Aufschiebung: `Lesart45a`, ohne Voreinstellung; `einstellungBeide45a` gibt `offen`, wo die Lesarten abweichen (`einstellung45a_lesarten`).
* **Ende der Fristen an freien Tagen (§ 45a Abs 1 Satz 2 und 3, Abs 2 Satz 2 und 3):** Ob sich das Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt § 45a nicht. Die Fristen für den Fortsetzungsantrag (Abs 1 Satz 3, Abs 2 Satz 3) sind Verfahrensfristen und rücken nach § 126 Abs 2 ZPO über § 78 EO (`Fristart78`; `zweiJahreEnde45a`, `einstellungNachBehoerde45a`). Offen bleibt die Wartefrist von drei Monaten (`wartefristEnde45a`, zwischen keiner Verschiebung und § 126 Abs 2 ZPO) und die behördliche Zahlungsfrist (`fortsetzungNachBehoerde45a`, bis § 33 Abs 2 AVG). Rückt schon die Zahlungsfrist, verschiebt das den Beginn des Jahres nach Abs 2 Satz 3; das Modell rechnet ab dem eingegebenen Tag.
* **‚nach Erlassung des Exekutionstitels‘ (§ 46):** Eine Befriedigung am Tag der Erlassung ist weder sicher davor noch danach (`offen`, `Einwendungen35.nachTag35`). Bei gerichtlichen Entscheidungen weicht der Zeitpunkt von § 40 Abs 1 ab, der auf den Zeitpunkt des § 35 Abs 1 abstellt (`befriedigung46_und_40`).
* **‚die Wirkung einer Zahlungsvereinbarung nach Abs. 1‘ (§ 45a Abs 2 Satz 1):** Ob auch die Sperre der drei Monate (Abs 1 Satz 2) und die zwei Jahre (Abs 1 Satz 3) gelten, sagt der Text nicht; Abs 2 Satz 2 und 3 regeln Fortsetzung und Einstellung eigens (Annahme unten).

## Befunde

Das Modul `Zahlungsvereinbarung45a` bildet §§ 45a und 46 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Aufschiebung (`aufschiebung45a_sichten`, `sicherheitsleistung45a_beispiele`):** Geldforderung, Antrag oder Zustimmung des Gläubigers und Zahlungsvereinbarung: `besteht`, ohne Sicherheitsleistung (`ausgeschlossen`); ohne Antrag und Zustimmung oder ohne Vereinbarung ‚nicht geregelt‘. Räumungsexekution: Wortlaut ‚nicht geregelt‘, Rechtsprechung zweiter Instanz `besteht`, beide `offen`.
* **Drei Monate mit Feiertag (`fortsetzung45a_feiertag`, `fortsetzung45a_grenze`):** Einlangen am 8. 9. 2026: Die drei Monate enden am Dienstag, 8. 12. 2026 (Feiertag; nach § 126 ZPO am 9. 12.). Fortsetzung am 8. 12. `ausgeschlossen`, am 9. 12. `offen`, ab 10. 12. ‚nicht geregelt‘. Einlangen am 10. 9. 2026: am 10. 12. `ausgeschlossen`, am 11. 12. ‚nicht geregelt‘.
* **Zwei Jahre je Lesart (`einstellung45a_lesarten`):** Einlangen am 8. 12. 2024, Beschluss am 10. 12. 2024, kein Fortsetzungsantrag: am 10. 12. 2026 ab Einlangen `besteht`, ab Beschluss ‚nicht geregelt‘ (beide `offen`); am 11. 12. 2026 beide `besteht`. Ein Antrag am 10. 12. 2026 ist nur ab Beschluss rechtzeitig.
* **Entscheidung einer Behörde (`behoerde45a_beispiele`, `fortsetzungNachBehoerde45a_beispiele`, `einstellungNachBehoerde45a_feiertag`):** Die Verlängerung der Zahlungsfrist für eine Forderung einer Gebietskörperschaft wirkt wie eine Zahlungsvereinbarung; dieselbe Stundung führt nach § 40 nicht zur Einstellung (§ 40 Abs 1 Satz 4, `Einstellung39.einstellung40`). Zahlungsfrist bis Donnerstag, 24. 12. 2026: Fortsetzung vom 25. bis 28. 12. `offen`, ab 29. 12. `besteht`; nach Terminverlust am 1. 12. ab dem 2. 12. Zahlungsfrist bis 8. 12. 2025: Einstellung ohne Antrag erst am 10. 12. 2026 (`besteht`), am 9. 12. noch nicht.
* **Entscheidungen bis Juli 2017 (`behoerde45a_uebergang`):** § 45a Abs 2 gilt nur für Entscheidungen nach dem 31. Juli 2017. Für ältere sagt § 45a nichts: keine Aufschiebung, Fortsetzung oder Einstellung nach Abs 2 (‚nicht geregelt‘).
* **Nur Entscheidungen nach Satz 1 (`behoerde45a_tatbestand`):** Fortsetzung und Einstellung nach Abs 2 setzen eine Entscheidung im Sinn des Satz 1 voraus. Bei einer anderen sagt Abs 2 nichts.
* **Innehalten (`innehalten46_sichten`, `befriedigung46_wie_40`, `befriedigung46_und_40`):** Für Titel, die keine gerichtliche Entscheidung sind, rechnet die Befriedigung ‚nach Erlassung‘ (§ 46) für alle Tage wie ‚nach Entstehung‘ (§ 40 Abs 1). Bei einem Urteil vom 1. 6. 2026 nach Schluss der Verhandlung am 15. 5. und Zahlung am 20. 5. ist die Einstellung nach § 40 zu bewilligen, das Vollstreckungsorgan darf aber nicht innehalten.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. Ausgenommen Abs 2: Dort kommt es auf den Tag der Entscheidung der Behörde an (§ 499 Abs 1, `Einstellung39.stundung499`).
* Kodierung: Pflicht oder Befugnis = `besteht`, ausdrücklich ausgeschlossen (‚erst nach Ablauf‘, ‚ohne Auferlegung‘, ‚nur dann‘) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. Ob eine Zahlungsvereinbarung getroffen wurde, ob der Gläubiger zustimmt und ob der Grund nachgewiesen ist, sind Wertungen der Eingabe.
* Tage als `KalenderTag`; Monate und Jahre mit `Datum.plusMonate` und `Datum.plusJahre` (Klemmregel am Monatsende). Ein Tag vor dem Einlangen des Aufschiebungsantrags gibt `none`.
* § 45a Abs 2 Satz 1 ersetzt nur die Zahlungsvereinbarung; Antrag oder Zustimmung des Gläubigers bleiben Voraussetzung (`aufschiebungDurchBehoerde45a`). Die drei Monate des Abs 1 Satz 2 gelten für Abs 2 nicht; dort gelten Satz 2 und 3.
* Welches Vollstreckungsorgan einschreitet (`Vollstreckungsorgan24.Organ24`), ist für § 46 unerheblich.

## Mutationstest

Nachtrag mit EO Paket 26 (`-j 1 --def wirkung45a --def fortsetzungNachBehoerde45a --def einstellungNachBehoerde45a`): 18 Mutanten, 16 gültig, 15 getötet, 1 überlebt, 2 ungültig. Der Überlebende vertauscht nur die beiden Glieder von `Wertung.und` und ist gleichwertig. Nachlauf nach dem Review, seit die beiden letzten Definitionen den Tatbestand des Satz 1 lesen: 15 Mutanten, 14 gültig, 13 getötet, 1 überlebt (derselbe), 1 ungültig.

Nachlauf nach dem Review (voller Lauf, `tools/mutiere.py` mit `-j 2`): 63 Mutanten, 49 gültig, 43 getötet, 6 überlebt, 14 ungültig. Die sechs Überlebenden sind die unten als gleichwertig begründeten; die im ersten Lauf überlebenden und danach durch neue Teilsätze getöteten Mutanten sind getötet.

Erster Lauf (vor dem Review): `tools/mutiere.py` mit `-j 1`: 63 Mutanten, 49 gültig, 40 getötet, 9 überlebt, 14 ungültig. Danach getötet mit neuen Teilsätzen: die verneinten Anträge in `aufschiebungBeide45a` (zwei, `aufschiebung45a_sichten` mit Antrag ohne Zustimmung) und `≤` statt `<` in `einstellung45a` (Beschluss am Tag des Einlangens, `einstellung45a_lesarten`). Nachprüfung als Handmutanten (Kopien unter `~/scratch/eo/tmp-Zahlungsvereinbarung45a/`): getötet.

Gleichwertig und deshalb überlebend (6): vertauschte Glieder des Kleene-‚und‘ und ‚oder‘ in `aufschiebung45a` (zwei), `fortsetzungNachBehoerde45a` und `innehalten46` (kommutativ) sowie vertauschte Sichten oder Lesarten in `einstellungBeide45a` und `innehaltenBeide46` (`Zustaendigkeit5b.beide5b` ist symmetrisch).

Handmutanten für `sicherheitsleistung45a`, das keinen gültigen Werkzeug-Mutanten hat: 3 Mutanten (‚nicht geregelt‘ statt `ausgeschlossen` bei Aufschiebung, `ausgeschlossen` bei offener Aufschiebung oder ohne sie), alle getötet (`sicherheitsleistung45a_beispiele`).

## Nicht modelliert

Alle Stellen der §§ 45a und 46 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Nicht abgebildet sind hier die Wirkung der Aufschiebung auf die Frist des § 256 Abs 2 (RRD0000031, RWZ0000091; gerechnet in `Pfaendung253.endeNach256` mit der Lesart `Pfaendung253.Lesart256`, nachgezogen mit EO Paket 13), die Kosten (RFE0000148 Satz 2, RWZ0000088), das Übergangsrecht zu § 200a aF (RES0000067) und die unter Zwang geleistete Zahlung (RS0001071).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45a, 46 EO, OGH RS0118550, RS0000598, LG Feldkirch RFE0000148 | `aufschiebung45a_sichten`, `fortsetzung45a_feiertag`, `einstellung45a_lesarten`, `behoerde45a_beispiele`, `innehalten46_sichten`, `befriedigung46_und_40`

namespace AustrianLawLean.EO.Zahlungsvereinbarung45a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1)
open AustrianLawLean.EO.Einwendungen35 (nachTag35)

/-! ## Aufschiebung bei Zahlungsvereinbarung (§ 45a Abs 1 Satz 1) -/

/-- Die Art der Exekution (§ 45a Abs 1). -/
inductive Exekutionsart45a where
  /-- Zur Hereinbringung einer Geldforderung. -/
  | geldforderung
  /-- Räumungsexekution (LG Feldkirch RFE0000148). -/
  | raeumung
  /-- Exekution durch gerichtliche Feilbietung im Zivilteilungsverfahren (§§ 352 ff); ob der Verpflichtete zustimmt (LG Leoben RLE0000036). -/
  | zivilteilung (zustimmungDesVerpflichteten : Wertung)
  /-- Eine andere Exekution auf Handlungen, Duldungen oder Unterlassungen. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 45a Abs 1 Satz 1 (je Sicht):** Ist die Exekution ohne Auferlegung einer Sicherheitsleistung aufzuschieben? Auf Antrag des betreibenden Gläubigers oder mit dessen Zustimmung (Wertung), wenn zwischen den Parteien eine Zahlungsvereinbarung getroffen wurde (Wertung): `besteht`. Der **Wortlaut** nennt nur die Exekution zur Hereinbringung einer Geldforderung; für andere sagt er nichts. Nach der **Rechtsprechung zweiter Instanz** gilt § 45a für alle Arten der Exekution, auch die Räumungsexekution (LG Feldkirch RFE0000148), im Zivilteilungsverfahren nur mit Zustimmung des Verpflichteten (LG Leoben RLE0000036; Analogie).
    * @key p45a/abs1/satz1 -/
def aufschiebung45a (s : Sicht5b) (art : Exekutionsart45a) (antragDesGlaeubigers : Bool) (zustimmungDesGlaeubigers vereinbarung : Wertung) : Ausgang :=
  let w := Wertung.und (Wertung.oder (Wertung.ofBool antragDesGlaeubigers) zustimmungDesGlaeubigers) vereinbarung
  match art, s with
  | .geldforderung, _ => folgeWenn w
  | _, .wortlaut => .nichtGeregelt
  | .zivilteilung z, .rechtsprechung => folgeWenn (Wertung.und w z)
  | _, .rechtsprechung => folgeWenn w

/-- **§ 45a Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p45a/abs1/satz1 -/
def aufschiebungBeide45a (art : Exekutionsart45a) (antragDesGlaeubigers : Bool) (zustimmungDesGlaeubigers vereinbarung : Wertung) : Ausgang :=
  beide5b (aufschiebung45a .wortlaut art antragDesGlaeubigers zustimmungDesGlaeubigers vereinbarung)
    (aufschiebung45a .rechtsprechung art antragDesGlaeubigers zustimmungDesGlaeubigers vereinbarung)

/-- **§ 45a Abs 1 Satz 1 (Sicherheitsleistung):** Ist dem Gläubiger bei der Aufschiebung eine Sicherheitsleistung aufzuerlegen? ‚ohne Auferlegung einer Sicherheitsleistung‘: wird nach § 45a aufgeschoben (`aufschiebung` ist `besteht`), `ausgeschlossen`; ist das offen, `offen`; sonst sagt § 45a nichts (es gilt § 44).
    * @key p45a/abs1/satz1 -/
def sicherheitsleistung45a (aufschiebung : Ausgang) : Ausgang :=
  match aufschiebung with
  | .besteht => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtGeregelt

/-! ## Fortsetzung und Einstellung (§ 45a Abs 1 Satz 2 und 3) -/

/-- **§ 45a Abs 1 Satz 2 (Ende der drei Monate):** Drei Monate ab dem Einlangen des Aufschiebungsantrags bei Gericht (`Datum.plusMonate`, Klemmregel am Monatsende). ‚erst nach Ablauf‘ ist eine Wartefrist; ob sich ihr Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht: offener Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p45a/abs1/satz2 -/
def wartefristEnde45a (k : Fristkalender) (einlangen : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate einlangen.val 3).toTag

/-- **§ 45a Abs 1 Satz 2:** Kann die Exekution am Tag `tag` fortgesetzt werden? ‚erst nach Ablauf von drei Monaten ab Einlangen des Aufschiebungsantrags‘ (`wartefristEnde45a`): notwendige Bedingung; vorher `ausgeschlossen`, danach ‚nicht geregelt‘, im offenen Rahmen `offen`. Fortsetzung vor dem Einlangen des Aufschiebungsantrags (unmöglich): `none`.
    * @key p45a/abs1/satz2 -/
def fortsetzung45a (k : Fristkalender) (einlangen tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < einlangen.val.toTag then none
  else some (notwendigeBedingung (Wertung.nicht ((wartefristEnde45a k einlangen).rechtzeitig tag.val.toTag)))

/-- Ab wann die zwei Jahre des § 45a Abs 1 Satz 3 laufen (Lesart, keine Voreinstellung): Der Satz nennt keinen Beginn. -/
inductive Lesart45a where
  /-- Ab dem Einlangen des Aufschiebungsantrags (wie Satz 2). -/
  | abEinlangen
  /-- Ab dem Beschluss über die Aufschiebung. -/
  | abBeschluss
  deriving DecidableEq, Repr

/-- **§ 45a Abs 1 Satz 3 (Ende der zwei Jahre, je Lesart):** Zwei Jahre ab dem Beginn nach `Lesart45a` (`Datum.plusJahre`); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (Verfahrensfrist, `Fristart78.ende78`).
    * @key p45a/abs1/satz3 -/
def zweiJahreEnde45a (l : Lesart45a) (k : Fristkalender) (einlangen beschluss : KalenderTag) : Ende :=
  let beginn : KalenderTag := match l with
    | .abEinlangen => einlangen
    | .abBeschluss => beschluss
  Fristart78.ende78 .verfahren k (Datum.plusJahre beginn.val 2).toTag

/-- **§ 45a Abs 1 Satz 3 (je Lesart):** Ist die Exekution am Tag `tag` einzustellen, weil die Fortsetzung nicht innerhalb von zwei Jahren beantragt wurde? `antrag`: Tag des Fortsetzungsantrags (`none`: keiner). Einzustellen (`besteht`), wenn die Frist am Tag `tag` abgelaufen ist und kein rechtzeitiger Antrag vorliegt; sonst ‚nicht geregelt‘. Beschluss vor dem Einlangen des Antrags oder Fortsetzungsantrag vor dem Einlangen (unmöglich): `none`.
    * @key p45a/abs1/satz3 -/
def einstellung45a (l : Lesart45a) (k : Fristkalender) (einlangen beschluss : KalenderTag) (antrag : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  let ende := zweiJahreEnde45a l k einlangen beschluss
  let vorher : Bool := match antrag with
    | none => false
    | some a => a.val.toTag < einlangen.val.toTag
  if beschluss.val.toTag < einlangen.val.toTag || vorher then none
  else
    let rechtzeitig : Wertung := match antrag with
      | none => .nein
      | some a => ende.rechtzeitig a.val.toTag
    some (folgeWenn (Wertung.und (Wertung.nicht rechtzeitig) (Wertung.nicht (ende.rechtzeitig tag.val.toTag))))

/-- **§ 45a Abs 1 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p45a/abs1/satz3 -/
def einstellungBeide45a (k : Fristkalender) (einlangen beschluss : KalenderTag) (antrag : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  match einstellung45a .abEinlangen k einlangen beschluss antrag tag, einstellung45a .abBeschluss k einlangen beschluss antrag tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Entscheidung einer Behörde (§ 45a Abs 2, § 40 Abs 1 Satz 4) -/

/-- Was die Behörde entschieden hat (§ 45a Abs 2 Satz 1). -/
inductive Entscheidung45a where
  /-- Die Zahlungsfrist verlängert. -/
  | fristverlaengerung
  /-- Die Entrichtung in Teilbeträgen gestattet. -/
  | teilbetraege
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 45a Abs 2 Satz 1:** Hat die Entscheidung die Wirkung einer Zahlungsvereinbarung nach Abs 1? Entscheidung einer Behörde (`behoerde`), die Zahlungsfrist für eine den Gebietskörperschaften zustehende Forderung (`gebietskoerperschaft`) zu verlängern oder Teilbeträge zu gestatten, ergangen nach dem 31. Juli 2017 (§ 499 Abs 1, `Einstellung39.stundung499`): `ja`; sonst sagt Abs 2 nichts (`nein`, keine Folge).
    * @key p45a/abs2/satz1 -/
def wirkung45a (ergangen : KalenderTag) (behoerde gebietskoerperschaft : Bool) (e : Entscheidung45a) : Wertung :=
  Wertung.und (Wertung.ofBool (behoerde && gebietskoerperschaft && e != .andere)) (Einstellung39.stundung499 ergangen)

/-- **§ 45a Abs 2 Satz 1 mit Abs 1 Satz 1 und § 40 Abs 1 Satz 4:** Ist die Exekution auf Grund der Entscheidung der Behörde aufzuschieben? Die Entscheidung tritt an die Stelle der Zahlungsvereinbarung (`wirkung45a` als Vereinbarung in `aufschiebung45a`); Antrag oder Zustimmung des Gläubigers bleiben Voraussetzung (Annahme: ‚die Wirkung einer Zahlungsvereinbarung nach Abs. 1‘ ersetzt nur die Vereinbarung). Nach § 40 Abs 1 Satz 4 gilt das auch für eine Stundungsentscheidung einer Behörde (statt der Einstellung nach § 40, siehe `Einstellung39.grund40`).
    * @key p45a/abs2/satz1
    * @key p40/abs1/satz4 -/
def aufschiebungDurchBehoerde45a (s : Sicht5b) (art : Exekutionsart45a) (antragDesGlaeubigers : Bool) (zustimmungDesGlaeubigers : Wertung)
    (ergangen : KalenderTag) (behoerde gebietskoerperschaft : Bool) (e : Entscheidung45a) : Ausgang :=
  aufschiebung45a s art antragDesGlaeubigers zustimmungDesGlaeubigers (wirkung45a ergangen behoerde gebietskoerperschaft e)

/-- **§ 45a Abs 2 Satz 2:** Kann das Exekutionsverfahren am Tag `tag` fortgesetzt werden? ‚nach Ablauf der Zahlungsfrist‘ (Ende am Tag `zahlungsfristEnde`; ob es sich an einem freien Tag verschiebt, sagt der Text nicht: offener Rahmen zwischen keiner Verschiebung und § 33 Abs 2 AVG, `Bewilligung7.rahmen7`) ‚oder nach Eintritt eines Terminverlustes‘ (Tag `terminverlust`, `none`: keiner; am Tag selbst `offen`): `besteht`. Vorher sagt Satz 2 nichts (kein ‚erst‘), ebenso, wenn die Entscheidung nicht unter Satz 1 fällt oder bis zum 31. Juli 2017 ergangen ist (`wirkung45a`). Die drei Monate des Abs 1 Satz 2 gelten nicht (Annahme: sie knüpfen an das Einlangen eines Aufschiebungsantrags an, den es hier nicht gibt).
    * @key p45a/abs2/satz2 -/
def fortsetzungNachBehoerde45a (k : Fristkalender) (ergangen : KalenderTag) (behoerde gebietskoerperschaft : Bool) (e : Entscheidung45a)
    (zahlungsfristEnde : KalenderTag) (terminverlust : Option KalenderTag)
    (tag : KalenderTag) : Ausgang :=
  let abgelaufen := Wertung.nicht ((Bewilligung7.rahmen7 .keine .avg33 k zahlungsfristEnde.val.toTag).rechtzeitig tag.val.toTag)
  let verlust : Wertung := match terminverlust with
    | none => .nein
    | some t => nachTag35 t tag
  folgeWenn (Wertung.und (wirkung45a ergangen behoerde gebietskoerperschaft e) (Wertung.oder abgelaufen verlust))

/-- **§ 45a Abs 2 Satz 3:** Ist die Exekution am Tag `tag` einzustellen, weil die Fortsetzung nicht innerhalb von einem Jahr nach Ablauf der Zahlungsfrist beantragt wurde? Ein Jahr ab dem Ende der Zahlungsfrist (`Datum.plusJahre`, Verschiebung wie Abs 1 Satz 3); ein Antrag vor dem Ablauf (etwa nach Terminverlust) ist rechtzeitig. Einzustellen (`besteht`), wenn die Frist abgelaufen ist und kein rechtzeitiger Antrag vorliegt; sonst ‚nicht geregelt‘, auch wenn die Entscheidung nicht unter Satz 1 fällt oder bis zum 31. Juli 2017 ergangen ist (`wirkung45a`).
    * @key p45a/abs2/satz3 -/
def einstellungNachBehoerde45a (k : Fristkalender) (ergangen : KalenderTag) (behoerde gebietskoerperschaft : Bool) (e : Entscheidung45a)
    (zahlungsfristEnde : KalenderTag) (antrag : Option KalenderTag)
    (tag : KalenderTag) : Ausgang :=
  let ende := Fristart78.ende78 .verfahren k (Datum.plusJahre zahlungsfristEnde.val 1).toTag
  let rechtzeitig : Wertung := match antrag with
    | none => .nein
    | some a => ende.rechtzeitig a.val.toTag
  folgeWenn (Wertung.und (wirkung45a ergangen behoerde gebietskoerperschaft e)
    (Wertung.und (Wertung.nicht rechtzeitig) (Wertung.nicht (ende.rechtzeitig tag.val.toTag))))

/-! ## Nachweis der Befriedigung (§ 46) -/

/-- Was dem Vollstreckungsorgan nachgewiesen wird (§ 46). -/
inductive Grund46 where
  /-- Befriedigung des Gläubigers am Tag `zahlung`; der Titel wurde am Tag `erlassung` erlassen. -/
  | befriedigung (erlassung zahlung : KalenderTag)
  /-- Der Gläubiger hat Stundung bewilligt. -/
  | stundung
  /-- Der Gläubiger ist von der Fortsetzung des Exekutionsverfahrens abgestanden. -/
  | abgestanden
  /-- Der Gläubiger ist nur mit dem Innehalten einverstanden (OGH RS0000598). -/
  | einverstandenMitInnehalten
  /-- Ein Innehaltungsgrund nach einem anderen Gesetz (§ 12a AO, § 34a MRG; OGH RS0118550). -/
  | anderesGesetz
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq

/-- **§ 46 (je Sicht):** Ist der Grund einer des § 46? Befriedigung ‚nach Erlassung des Exekutionstitels‘ (am Tag der Erlassung `offen`), Stundung und Abstehen: `ja`. Das bloße Einverständnis mit dem Innehalten ist nach der **Rechtsprechung** kein Abstehen (OGH RS0000598: `nein`), nach dem **Wortlaut** offen. Sonst `nein`.
    * @key p46/t1 -/
def grund46 (s : Sicht5b) : Grund46 → Wertung
  | .befriedigung erlassung zahlung => nachTag35 erlassung zahlung
  | .stundung => .ja
  | .abgestanden => .ja
  | .einverstandenMitInnehalten => (match s with
    | .wortlaut => .offen
    | .rechtsprechung => .nein)
  | _ => .nein

/-- **§ 46 (je Sicht):** Darf das Vollstreckungsorgan (ein Organ nach `Vollstreckungsorgan24.Organ24`; welches, ist unerheblich) mit der Vollziehung innehalten? ‚nur dann, wenn ihm nachgewiesen wird‘ (Wertung `nachgewiesen`), dass ein Grund des § 46 vorliegt (`grund46`): notwendige Bedingung; fehlt er, `ausgeschlossen`, sonst ‚nicht geregelt‘. Ein Innehaltungsgrund nach einem anderen Gesetz (§ 12a AO, § 34a MRG) tritt nach der **Rechtsprechung** neben § 46 (OGH RS0118550: ‚nicht geregelt‘ hier, das andere Gesetz entscheidet); nach dem **Wortlaut** schließt das ‚nur‘ ihn aus.
    * @key p46/t1 -/
def innehalten46 (s : Sicht5b) (g : Grund46) (nachgewiesen : Wertung) : Ausgang :=
  match s, g with
  | .rechtsprechung, .anderesGesetz => .nichtGeregelt
  | _, _ => notwendigeBedingung (Wertung.und (grund46 s g) nachgewiesen)

/-- **§ 46 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p46/t1 -/
def innehaltenBeide46 (g : Grund46) (nachgewiesen : Wertung) : Ausgang :=
  beide5b (innehalten46 .wortlaut g nachgewiesen) (innehalten46 .rechtsprechung g nachgewiesen)


/-! ## Sätze -/

/-- **§ 45a Abs 1 Satz 1 (je Sicht):** Geldforderung: auf Antrag oder mit Zustimmung des Gläubigers und bei Zahlungsvereinbarung `besteht`; ohne beides oder ohne Vereinbarung ‚nicht geregelt‘ (ebenso beide Sichten). Räumungsexekution: Wortlaut ‚nicht geregelt‘, LG Feldkirch `besteht`, beide `offen`. Zivilteilung ohne Zustimmung des Verpflichteten: auch nach LG Leoben ‚nicht geregelt‘. -/
theorem aufschiebung45a_sichten :
    aufschiebung45a .wortlaut .geldforderung true .nein .ja = .besteht ∧
    aufschiebung45a .wortlaut .geldforderung false .ja .ja = .besteht ∧
    aufschiebung45a .wortlaut .geldforderung false .nein .ja = .nichtGeregelt ∧
    aufschiebung45a .wortlaut .geldforderung true .ja .nein = .nichtGeregelt ∧
    aufschiebung45a .wortlaut .geldforderung false .offen .ja = .offen ∧
    aufschiebung45a .wortlaut .raeumung true .ja .ja = .nichtGeregelt ∧
    aufschiebung45a .rechtsprechung .raeumung true .ja .ja = .besteht ∧
    aufschiebungBeide45a .raeumung true .ja .ja = .offen ∧
    aufschiebungBeide45a .geldforderung true .nein .ja = .besteht ∧
    aufschiebungBeide45a .geldforderung false .nein .ja = .nichtGeregelt ∧
    aufschiebung45a .rechtsprechung (.zivilteilung .ja) true .ja .ja = .besteht ∧
    aufschiebung45a .rechtsprechung (.zivilteilung .nein) true .ja .ja = .nichtGeregelt ∧
    aufschiebung45a .rechtsprechung .andere true .ja .ja = .besteht ∧
    aufschiebung45a .wortlaut .andere true .ja .ja = .nichtGeregelt := by decide

/-- **§ 45a Abs 1 Satz 1, Sicherheitsleistung:** bei Aufschiebung nach § 45a `ausgeschlossen`, sonst ‚nicht geregelt‘. -/
theorem sicherheitsleistung45a_beispiele :
    sicherheitsleistung45a (aufschiebung45a .wortlaut .geldforderung true .nein .ja) = .ausgeschlossen ∧
    sicherheitsleistung45a .nichtGeregelt = .nichtGeregelt ∧ sicherheitsleistung45a .offen = .offen ∧
    sicherheitsleistung45a .ausgeschlossen = .nichtGeregelt := by decide

/-- **§ 45a Abs 1 Satz 2, Feiertag:** Einlangen am 8. 9. 2026: drei Monate enden am Dienstag, 8. 12. 2026 (Feiertag; nach § 126 ZPO am 9. 12.). Fortsetzung am Tag des Einlangens und am 8. 12. `ausgeschlossen`, am 9. 12. `offen`, ab 10. 12. ‚nicht geregelt‘; vor dem Einlangen `none`. -/
theorem fortsetzung45a_feiertag :
    fortsetzung45a kalender2026 (kt 2026 9 8) (kt 2026 9 8) = some .ausgeschlossen ∧
    fortsetzung45a kalender2026 (kt 2026 9 8) (kt 2026 12 8) = some .ausgeschlossen ∧
    fortsetzung45a kalender2026 (kt 2026 9 8) (kt 2026 12 9) = some .offen ∧
    fortsetzung45a kalender2026 (kt 2026 9 8) (kt 2026 12 10) = some .nichtGeregelt ∧
    fortsetzung45a kalender2026 (kt 2026 9 8) (kt 2026 9 7) = none := by decide

/-- **§ 45a Abs 1 Satz 2, Werktag:** Einlangen am 10. 9. 2026: Ende am Donnerstag, 10. 12.; Fortsetzung am 10. 12. `ausgeschlossen`, am 11. 12. ‚nicht geregelt‘. -/
theorem fortsetzung45a_grenze :
    fortsetzung45a kalender2026 (kt 2026 9 10) (kt 2026 12 10) = some .ausgeschlossen ∧
    fortsetzung45a kalender2026 (kt 2026 9 10) (kt 2026 12 11) = some .nichtGeregelt := by decide

/-- **§ 45a Abs 1 Satz 3 (je Lesart, Feiertag):** Einlangen am 8. 12. 2024, Beschluss am 10. 12. 2024, kein Fortsetzungsantrag. Ab Einlangen enden die zwei Jahre am 8. 12. 2026 (Feiertag, verschoben auf den 9. 12.), ab Beschluss am 10. 12. 2026. Am 9. 12. 2026: beide ‚nicht geregelt‘; am 10. 12.: `besteht` bzw. ‚nicht geregelt‘ (beide `offen`); am 11. 12.: beide `besteht`. Antrag am 1. 12. 2026: keine Einstellung. Antrag am 10. 12. 2026: ab Einlangen verspätet, ab Beschluss rechtzeitig. Beschluss oder Antrag vor dem Einlangen: `none`; Beschluss am Tag des Einlangens: zulässig (am 11. 12. 2026 `besteht`); Antrag am Tag des Einlangens: rechtzeitig. -/
theorem einstellung45a_lesarten :
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 8) = some .nichtGeregelt ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 9) = some .nichtGeregelt ∧
    einstellung45a .abBeschluss kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 9) = some .nichtGeregelt ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 10) = some .besteht ∧
    einstellung45a .abBeschluss kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 10) = some .nichtGeregelt ∧
    einstellungBeide45a kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 10) = some .offen ∧
    einstellungBeide45a kalender2026 (kt 2024 12 8) (kt 2024 12 10) none (kt 2026 12 11) = some .besteht ∧
    einstellungBeide45a kalender2026 (kt 2024 12 8) (kt 2024 12 10) (some (kt 2026 12 1)) (kt 2026 12 11) = some .nichtGeregelt ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 10) (some (kt 2026 12 10)) (kt 2026 12 11) = some .besteht ∧
    einstellung45a .abBeschluss kalender2026 (kt 2024 12 8) (kt 2024 12 10) (some (kt 2026 12 10)) (kt 2026 12 11) = some .nichtGeregelt ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 7) none (kt 2026 12 11) = none ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 8) none (kt 2026 12 11) = some .besteht ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 10) (some (kt 2024 12 7)) (kt 2026 12 11) = none ∧
    einstellung45a .abEinlangen kalender2026 (kt 2024 12 8) (kt 2024 12 10) (some (kt 2024 12 8)) (kt 2026 12 11) = some .nichtGeregelt := by decide

/-- **§ 45a Abs 2 Satz 1 und § 40 Abs 1 Satz 4:** Die Behörde verlängert die Zahlungsfrist für eine Forderung einer Gebietskörperschaft; der Gläubiger beantragt die Aufschiebung: `besteht` wie bei einer Zahlungsvereinbarung. Andere Entscheidung, keine Behörde oder keine Gebietskörperschaft: ‚nicht geregelt‘. Dieselbe Stundung führt nach § 40 nicht zur Einstellung (‚nicht geregelt‘). -/
theorem behoerde45a_beispiele :
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2026 7 1) true true .fristverlaengerung = .besteht ∧
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2026 7 1) true true .teilbetraege = .besteht ∧
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2026 7 1) true true .andere = .nichtGeregelt ∧
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2026 7 1) false true .fristverlaengerung = .nichtGeregelt ∧
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2026 7 1) true false .fristverlaengerung = .nichtGeregelt ∧
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung false .nein (kt 2026 7 1) true true .fristverlaengerung = .nichtGeregelt ∧
    Einstellung39.einstellung40 .wortlaut kalender2026 (.rueckstandsausweis .ja .ja) (kt 2026 6 1) (kt 2026 6 1) (kt 2026 6 2)
      (kt 2026 7 1) (kt 2026 7 1) (.stundung true) .nein = .nichtGeregelt := by decide

/-- **§ 45a Abs 2 mit § 499 Abs 1 (Grenztage):** Entscheidung vom 31. Juli 2017: Abs 2 gilt nicht (‚nicht geregelt‘); vom 1. August 2017: Aufschiebung, Fortsetzung nach dem Ende der Zahlungsfrist (31. 1. 2018) und Einstellung nach einem weiteren Jahr. -/
theorem behoerde45a_uebergang :
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2017 7 31) true true .teilbetraege = .nichtGeregelt ∧
    aufschiebungDurchBehoerde45a .wortlaut .geldforderung true .nein (kt 2017 8 1) true true .teilbetraege = .besteht ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2017 7 31) true true .fristverlaengerung (kt 2018 1 31) none (kt 2026 7 1) = .nichtGeregelt ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2017 8 1) true true .fristverlaengerung (kt 2018 1 31) none (kt 2026 7 1) = .besteht ∧
    einstellungNachBehoerde45a kalender2026 (kt 2017 7 31) true true .fristverlaengerung (kt 2018 1 31) none (kt 2026 7 1) = .nichtGeregelt ∧
    einstellungNachBehoerde45a kalender2026 (kt 2017 8 1) true true .fristverlaengerung (kt 2018 1 31) none (kt 2026 7 1) = .besteht := by decide

/-- **§ 45a Abs 2 Satz 2 und 3 nur für Entscheidungen nach Satz 1:** Keine Behörde, keine Forderung einer Gebietskörperschaft oder ein anderer Inhalt: Für Fortsetzung und Einstellung sagt Abs 2 nichts, wo sie bei einer Entscheidung nach Satz 1 bestehen. -/
theorem behoerde45a_tatbestand :
    ∀ x ∈ [(true, true, Entscheidung45a.teilbetraege, Ausgang.besteht), (false, true, .teilbetraege, .nichtGeregelt),
        (true, false, .teilbetraege, .nichtGeregelt), (true, true, .andere, .nichtGeregelt)],
      fortsetzungNachBehoerde45a kalender2026 (kt 2025 7 1) x.1 x.2.1 x.2.2.1 (kt 2025 7 31) none (kt 2026 10 1) = x.2.2.2 ∧
      einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) x.1 x.2.1 x.2.2.1 (kt 2025 7 31) none (kt 2026 10 1) = x.2.2.2 := by decide

/-- **§ 45a Abs 2 Satz 2, 24. Dezember:** Zahlungsfrist bis Donnerstag, 24. 12. 2026: am 24. 12. ‚nicht geregelt‘, vom 25. bis 28. 12. `offen` (Rahmen bis § 33 Abs 2 AVG), am 29. 12. `besteht`. Terminverlust am 1. 12.: am 1. 12. `offen`, am 2. 12. `besteht`. -/
theorem fortsetzungNachBehoerde45a_beispiele :
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) none (kt 2026 12 24) = .nichtGeregelt ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) none (kt 2026 12 25) = .offen ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) none (kt 2026 12 28) = .offen ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) none (kt 2026 12 29) = .besteht ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) (some (kt 2026 12 1)) (kt 2026 12 1) = .offen ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) (some (kt 2026 12 1)) (kt 2026 12 2) = .besteht ∧
    fortsetzungNachBehoerde45a kalender2026 (kt 2026 7 1) true true .fristverlaengerung (kt 2026 12 24) (some (kt 2026 12 1)) (kt 2026 11 30) = .nichtGeregelt := by decide

/-- **§ 45a Abs 2 Satz 3, Feiertag:** Zahlungsfrist bis 8. 12. 2025; das Jahr endet am 8. 12. 2026 (Feiertag, verschoben auf den 9. 12.). Ohne Antrag: am 8. und 9. 12. ‚nicht geregelt‘, am 10. 12. `besteht`. Antrag am 1. 12. 2026 oder schon nach Terminverlust am 1. 11. 2025: keine Einstellung. -/
theorem einstellungNachBehoerde45a_feiertag :
    einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) true true .fristverlaengerung (kt 2025 12 8) none (kt 2026 12 8) = .nichtGeregelt ∧
    einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) true true .fristverlaengerung (kt 2025 12 8) none (kt 2026 12 9) = .nichtGeregelt ∧
    einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) true true .fristverlaengerung (kt 2025 12 8) none (kt 2026 12 10) = .besteht ∧
    einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) true true .fristverlaengerung (kt 2025 12 8) (some (kt 2026 12 1)) (kt 2026 12 10) = .nichtGeregelt ∧
    einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) true true .fristverlaengerung (kt 2025 12 8) (some (kt 2025 11 1)) (kt 2026 12 10) = .nichtGeregelt ∧
    einstellungNachBehoerde45a kalender2026 (kt 2025 7 1) true true .fristverlaengerung (kt 2025 12 8) (some (kt 2026 12 10)) (kt 2026 12 11) = .besteht := by decide

/-- **§ 45a Abs 1 Satz 3 und Abs 2 Satz 3, Ende am Karfreitag:** Einlangen am 3. 4. 2024 (zwei Jahre) oder Zahlungsfrist bis 3. 4. 2025 (ein Jahr): rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Ohne Antrag am 7. 4. noch keine Einstellung. -/
theorem fristen45a_karfreitag :
    zweiJahreEnde45a .abEinlangen kalender2026 (kt 2024 4 3) (kt 2024 4 5) = .am (kt 2026 4 7).val.toTag ∧
    einstellungNachBehoerde45a kalender2026 (kt 2025 1 7) true true .fristverlaengerung (kt 2025 4 3) none (kt 2026 4 7) = .nichtGeregelt := by
  decide +kernel

/-- **§ 46 (je Sicht):** Titel erlassen am 1. 6. 2026. Befriedigung am 2. 6. nachgewiesen: ‚nicht geregelt‘ (das Innehalten ist nicht ausgeschlossen); nicht nachgewiesen oder Zahlung am 31. 5.: `ausgeschlossen`; am 1. 6.: `offen`. Einverständnis mit dem Innehalten: Wortlaut `offen`, Rechtsprechung `ausgeschlossen`. Grund nach einem anderen Gesetz: Wortlaut `ausgeschlossen`, Rechtsprechung ‚nicht geregelt‘, beide `offen`. -/
theorem innehalten46_sichten :
    innehalten46 .wortlaut (.befriedigung (kt 2026 6 1) (kt 2026 6 2)) .ja = .nichtGeregelt ∧
    innehalten46 .wortlaut (.befriedigung (kt 2026 6 1) (kt 2026 6 2)) .nein = .ausgeschlossen ∧
    innehalten46 .wortlaut (.befriedigung (kt 2026 6 1) (kt 2026 5 31)) .ja = .ausgeschlossen ∧
    innehalten46 .wortlaut (.befriedigung (kt 2026 6 1) (kt 2026 6 1)) .ja = .offen ∧
    innehalten46 .wortlaut .stundung .ja = .nichtGeregelt ∧
    innehalten46 .wortlaut .abgestanden .offen = .offen ∧
    innehalten46 .wortlaut .einverstandenMitInnehalten .ja = .offen ∧
    innehalten46 .rechtsprechung .einverstandenMitInnehalten .ja = .ausgeschlossen ∧
    innehalten46 .wortlaut .anderesGesetz .ja = .ausgeschlossen ∧
    innehalten46 .rechtsprechung .anderesGesetz .ja = .nichtGeregelt ∧
    innehaltenBeide46 .anderesGesetz .ja = .offen ∧
    innehaltenBeide46 .anderer .ja = .ausgeschlossen := by decide

/-- **Abgleich § 46 mit § 40 und § 35 Abs 1 (für alle Titel, die keine gerichtliche Entscheidung sind, und alle Tage):** Die Befriedigung ‚nach Erlassung des Exekutionstitels‘ (§ 46) rechnet wie ‚nach Entstehung des Exekutionstitels‘ (§ 40 Abs 1, `Einwendungen35.nachStichtag35`), wenn Erlassung und Entstehung derselbe Tag sind. -/
theorem befriedigung46_wie_40 (s : Sicht5b) (a : Akt1) (h : Einwendungen35.gerichtlich35 a = .nein) (entstehung gebrauchBis zahlung : KalenderTag) :
    grund46 s (.befriedigung entstehung zahlung) = Einwendungen35.nachStichtag35 a entstehung gebrauchBis zahlung := by
  simp [grund46, Einwendungen35.nachStichtag35, h]

/-- **Abweichung § 46 und § 40 bei gerichtlichen Entscheidungen:** Urteil vom 1. 6. 2026, Schluss der Verhandlung am 15. 5., Zahlung am 20. 5.: Die Einstellung nach § 40 `besteht`, das Vollstreckungsorgan darf aber nicht innehalten (`ausgeschlossen`), weil die Zahlung vor der Erlassung liegt. -/
theorem befriedigung46_und_40 :
    Einstellung39.einstellung40 .wortlaut kalender2026 (.urteil .ja .nein) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 20)
      (kt 2026 7 1) (kt 2026 7 1) .befriedigung .nein = .besteht ∧
    innehalten46 .wortlaut (.befriedigung (kt 2026 6 1) (kt 2026 5 20)) .ja = .ausgeschlossen := by decide

end AustrianLawLean.EO.Zahlungsvereinbarung45a
