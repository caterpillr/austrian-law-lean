import AustrianLawLean.StPO.RechtsmittelGeschworenengericht
import AustrianLawLean.StPO.EntscheidungOgh
import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Entscheidung des Obersten Gerichtshofs über die Nichtigkeitsbeschwerde im Geschworenenverfahren (§§ 349 bis 351 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 349 (`NOR40093398`), § 350 (`NOR12036980`), § 351 (`NOR40093399`).

Das Modul rechnet, **was der Oberste Gerichtshof über die begründete Nichtigkeitsbeschwerde gegen ein Urteil des Geschworenengerichts erkennt** (§ 349 Abs 1: Aufhebung des Wahrspruchs und des Urteils und Verweisung bei den Gründen Z 1 bis 9 und 10a, bei Z 7 Freispruch; Abs 2: unberührte Teile des Wahrspruchs bleiben; § 350 Abs 1: Rückverweisung bei Nichtigkeit nach § 260 für ein neues Urteil auf Grund des früheren Ausspruchs; Abs 2: bei Z 10 Entscheidung in der Sache selbst, wenn die Verbesserung mit Unrecht aufgetragen wurde, sonst Zurückverweisung; § 351: bei Z 11 bis 13 Entscheidung in der Sache selbst, wenn der Wahrspruch die Tatsachen festgestellt hat, sonst Verweisung an das Geschworenengericht oder das sachlich zuständige Gericht). Die Funktion `erkenntnis` nimmt die Lesart des § 349 Abs 1 (Wortlaut oder Rechtsprechung zur entfallenen Zuständigkeit) und die eingeschobene Z 12a als Eingabe; die Brücke `erkenntnis_351_wie_288_bruecke` verbindet § 351 mit `EntscheidungOgh.erkenntnisNach288`. Die Gründe stammen aus `RechtsmittelGeschworenengericht.Nichtigkeitsgrund345`. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 349 StPO:**
  * § 349 Abs 1: „Liegt einer der im § 345 Abs. 1 Z. 1 bis 9 und 10a erwähnten Nichtigkeitsgründe vor, so hebt der Oberste Gerichtshof den Wahrspruch der Geschworenen und das darauf beruhende Urteil auf und verweist, sofern er nicht aus dem im § 345 Abs. 1 Z. 7 angeführten Grunde den Angeklagten freispricht, die Sache an das Geschworenengericht des von ihm zu bezeichnenden Landesgerichts zur nochmaligen Verhandlung und Entscheidung.“
  * § 349 Abs 2: „Werden nicht alle Teile des Wahrspruches vom geltend gemachten Nichtigkeitsgrund getroffen und ist eine Sonderung möglich, so läßt der Oberste Gerichtshof die nicht betroffenen Teile des Wahrspruches und des Urteiles von dieser Verfügung unberührt und trägt dem Gericht, an das die Sache verwiesen wird, auf, die unberührt gebliebenen Teile des Wahrspruches der Entscheidung mit zugrunde zu legen.“
* **§ 350 StPO:**
  * § 350 Abs 1: „Liegt der im § 260 angeführte Nichtigkeitsgrund vor, so verweist der Oberste Gerichtshof die Sache an das Geschworenengericht, das das Urteil gefällt hat, mit dem Auftrage zurück, nach Tunlichkeit in der gleichen Zusammensetzung ein neues Urteil auf Grund des früheren Ausspruches der Geschworenen zu fällen.“
  * § 350 Abs 2 Satz 1: „Liegt der im § 345 Abs. 1 Z. 10 bezeichnete Nichtigkeitsgrund vor, so hebt der Oberste Gerichtshof den Wahrspruch der Geschworenen, soweit er vom Nichtigkeitsgrunde betroffen ist, und das darauf beruhende Urteil auf.“
  * § 350 Abs 2 Satz 2: „Ist den Geschworenen mit Unrecht die Verbesserung des Wahrspruches aufgetragen worden, so entscheidet er auf Grund des ursprünglichen Wahrspruches in der Sache selbst.“
  * § 350 Abs 2 Satz 3: „Ist den Geschworenen die Verbesserung wegen eines von ihnen behaupteten Mißverständnisses mit Unrecht nicht aufgetragen worden, so verweist der Oberste Gerichtshof die Sache an das Geschworenengericht zur neuen Verhandlung und Entscheidung zurück.“
* **§ 351 StPO:**
  * § 351 Satz 1: „Liegt einer der im § 345 Abs. 1 Z 11 bis 13 angeführten Nichtigkeitsgründe vor, so entscheidet der Oberste Gerichtshof in der Sache selbst.“
  * § 351 Satz 2: „Sind jedoch die der Feststellung durch die Geschworenen vorbehaltenen Tatsachen, die er seiner Entscheidung zugrunde zu legen hätte, im Wahrspruche der Geschworenen nicht festgestellt, so verweist er die Sache an das Geschworenengericht des von ihm zu bezeichnenden Landesgerichts, wenn aber die strafbare Handlung bei richtiger Anwendung des Gesetzes nicht mehr vor das Geschworenengericht gehört, an das von ihm zu bezeichnende sachlich zuständige Gericht zur nochmaligen Verhandlung und Entscheidung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 349: 16 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 6 nicht gelesen); § 350: 0 Treffer; § 351: 9 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100832** (`ECLI:AT:OGH0002:1996:RS0100832`, 14Os55/96; 1996-07-09; zu § 349): »Aufhebung des Wahrspruchs und des darauf beruhenden Urteils auch in Ansehung einer Mitangeklagten, die keine Nichtigkeitsbeschwerde ergriffen hat, weil mit einer allfälligen Bejahung der zu stellenden Frage nach Raubversuch durch die eine Angeklagte als Alleintäterin der Wahrspruch und Schuldspruch der Mitangeklagten wegen vollendeten mittäterschaftlichen Raubes unvereinbar wäre.« Gerechnet in `aufhebungAuchBeiMitangeklagtem`.
* **OGH RS0101029** (`ECLI:AT:OGH0002:1975:RS0101029`, 12Os20/75; 12Os141/75; 13Os180/75; 12Os98/78; 12Os64/81; 11Os51/82; 13Os181/85; 11Os25/86; 11Os9/87; 14Os83/87; 13Os148/88; 14Os90/89; 14Os79/91; 11Os153/91; 12Os159/91; 13Os136/93; 11Os151/94; 14Os112/95; 11Os17/00; 11Os35/05i; 13Os80/05x; 14Os103/06p; 15Os40/09k; 14Os138/11t; 14Os116/17s; 14Os36/21g; 14Os148/21b; 13Os81/24x; 2024-11-13; zu § 349): »Ist im ersten Rechtsgang über den die Kompetenz des Geschwornengerichts begründenden Anklagevorwurf durch Verneinung der diesbezüglichen Hauptfrage im insoweit unangefochtenen und aufrecht bleibenden Wahrspruch endgültig abgesprochen worden, kommt (bei Aufhebung des Wahrspruchs zur Eventualfrage in Richtung eines nicht der Zuständigkeit des Geschwornengerichts unterliegenden Delikts) für das weitere Verfahren die Kompetenz des Geschwornengerichts nicht mehr in Betracht (EvBl 1969/277); die Sache ist vielmehr an das nunmehr sachlich zuständige Gericht zu verweisen.« Gerechnet in `Lesart349`, `erkenntnis` und `zustaendigkeitDesGeschworenengerichtsBleibt`.
* **OGH RS0101059** (`ECLI:AT:OGH0002:1982:RS0101059`, 9Os60/82; 15Os101/95; 1995-12-14; zu § 349): »Ist im ersten Rechtsgang eine (Hauptfrage) Frage von den Geschwornen verneint worden und diesbezüglich eine Anfechtung durch den öffentlichen Ankläger nicht erfolgt, so ist dies im erneuerten Verfahren zu beachten (vgl auch 12 Os 21/64).« Gerechnet in `belehrungImZweitenRechtsgang` und `verneinungBindetImErneuertenVerfahren`.
* **OGH RS0101063** (`ECLI:AT:OGH0002:1995:RS0101063`, 15Os101/95; 1995-12-14; zu § 349): »Zu einer bereits im ersten Rechtsgang rechtskräftig bejahten Frage, hinsichtlich derer der OGH dem Erstgericht aufgetragen hatte, den Wahrspruch (mit) zugrundezulegen, ist im zweiten Rechtsgang keinerlei Belehrung der Geschworenen erforderlich.« Gerechnet in `belehrungImZweitenRechtsgang`.
* **OGH RS0101078** (`ECLI:AT:OGH0002:1983:RS0101078`, 10Os37/83; 10Os25/84; 11Os8/86; 15Os80/89; 14Os110/92; 15Os75/93 (15Os76/93); 13Os142/99; 13Os42/02; 15Os38/15z; 2015-04-29; zu § 349): »1) Betrifft eine Nichtigkeit nach § 345 Abs 1 Z 8 StPO nur das Verhältnis der Zusatzfragen nach Notwehr und nach Putativnotwehr zueinander, dann ist eine Sonderung des darauf bezogenen Verdikts von jenen Teilen des Wahrspruchs, der zu den Schuldfragen und anderen Zusatzfragen (hier: nach Zurechnungsunfähigkeit) ergeht, möglich; diesfalls können jene Teile des Verdikts, nicht aber auch der Schuldspruch aufrecht erhalten werden (§ 349 Abs 2 StPO). 2) Dabei kommt nur eine Zurückverweisung an ein Geschwornengericht in Betracht, weil der an das Gericht erster Instanz zu erteilende Auftrag, die unberührt bleibenden Teile des Wahrspruchs der Entscheidung mit zugrunde zu legen, mit den unter Nichtigkeitssanktion (§ 281 Abs 1 Z 5 StPO) stehenden Begründungsvorschriften für schöffengerichtliche Urteile (§ 270 Abs 2 Z 5 StPO, der prozessualen Konsequenzen einer Nichtigkeit nach § 345 Abs 1 Z 1 - 9 StPO regelt, nicht zulässig ist, wogegen § 351 StPO, der auch eine Verweisung an das Schöffengericht, an den Einzelrichter oder an das Bezirksgericht vorsieht, nur beim Vorliegen einer Nichtigkeit nach § 345 Abs 1 Z 11 Z 13 StPO anwendbar ist.« Gerechnet in `unberuehrteTeileBleiben`.
* **OGH RS0100336** (`ECLI:AT:OGH0002:1982:RS0100336`, 13Os166/82 (13Os167/82); 15Os55/99; 1999-06-10; zu § 351): »Das Neuerungsverbot gilt nur im Nichtigkeitsverfahren (Nichtigkeitsbeschwerden und Berufungen punkto Nichtigkeit), demgemäß nicht für Beschwerden (hier: im Wiederaufnahmeverfahren).« Gerechnet in `neuerungsverbotGilt`.
* **OGH RS0100337** (`ECLI:AT:OGH0002:1968:RS0100337`, 12Ns9/68; 11Os140/81 (11Os141/81); 13Ns1/87; 1987-03-05; zu § 351): »Die Begutachtung einer Gnadensache durch den OGH im Sinne des § 411 Abs 4 StPO hat nur dann zu erfolgen, wenn in der gemäß dem § 288 Abs 2 Z 3 oder dem § 351 StPO ergangenen Entscheidung der OGH die Strafe neu bemessen hat.« Gerechnet in `gnadenbegutachtungDurchOgh`.
* **OGH RS0100847** (`ECLI:AT:OGH0002:1970:RS0100847`, 12Os94/69; 1970-06-18; zu § 351): »Ob bei Vorliegen von Nichtigkeit nach den Z 6 und 10 bis 12 des § 345 StPO eines im geschwornengerichtlichen Verfahren gefällten Urteiles der OGH in der Sache selbst erkennen kann oder die Sache an das Erstgericht zu nochmaliger Verhandlung und Entscheidung zurückverweisen muß, hängt davon ab, ob alle für die richtige rechtliche Beurteilung der angeklagten und als erwiesen angenommenen Tat wesentlichen Tatsachen im Wahrspruch der Geschwornen festgestellt sind oder ob zur richtigen rechtlichen Beurteilung der dem angefochtenen Urteil zugrundeliegenden Tat auch auf die Anklage, insbesondere ihre Begründung, zurückgegriffen werden muß (vgl auch § 351 StPO).« Gerechnet in `wahrspruchEnthaeltAlleTatsachen` (die Z-Nummern des Rechtssatzes, Z 6 und 10 bis 12, folgen der Gliederung vor der Einfügung der Z 10a; das Modell übernimmt nur den Gedanken, dass der Rückgriff auf die Anklage eine Sachentscheidung ausschließt).
* **OGH RS0101070** (`ECLI:AT:OGH0002:1990:RS0101070`, 16Os12/90; 1990-07-06; zu § 351): »Im Hinblick auf die Kassierung auch des Strafausspruchs (infolge teilweiser Aufhebung des Wahrspruchs) wird der Angeklagte (nicht nur mit seiner Berufung, sondern auch) mit seiner Nichtigkeitsbeschwerde, soweit sie auf § 345 Abs 1 Z 13 StPO gestützt ist, auf diese Entscheidung verwiesen.« Gerechnet in `beschwerdeAufEntscheidungVerwiesen`.
* **OGH RS0101099** (`ECLI:AT:OGH0002:1989:RS0101099`, 13Os148/88; 1989-01-26; zu § 351): »Analoge Anwendung des § 351, letzter Halbsatz, StPO.« Gerechnet in `Lesart349`, `erkenntnis` und `zustaendigkeitDesGeschworenengerichtsBleibt`.
* **OGH RS0101125** (`ECLI:AT:OGH0002:1982:RS0101125`, 13Os149/82; 13Os133/92; 1993-01-08; zu § 351): »Die der Feststellung durch die Geschwornen vorbehaltenen Tatsachen, die der OGH seiner Entscheidung zugrunde zu legen hätte, sind zufolge dieser Vorschrift der Anfechtung im Nichtigkeitsverfahren entrückt. Zur Tatsachenfeststellung durch die Geschwornen siehe auch § 337 StPO.« Gerechnet in `tatsacheAlsBeschwerdegegenstand`.
* **OGH RS0101476** (`ECLI:AT:OGH0002:1993:RS0101476`, 13Os133/92; 11Os3/04; 11Os54/04; 11Os124/04; 11Os77/05s; 14Os25/06t; 12Os74/07k; 14Os105/09m; 14Os156/10p; 12Os14/11t; 11Os24/11f; 11Os47/11p; 11Os22/12p; 14Os126/11b (14Os139/11i); 11Os51/12b; 12Os114/12z; 14Os106/13i; 15Os106/13x; 13Os112/14s; 13Os16/16a; 14Os45/18a; 11Os68/19p; 11Os75/20v; 13Os85/20d; 12Os41/21b; 15Os85/21w (15Os86/21t; 15Os87/21i; 15Os88/21m); 12Os140/23i; 12Os109/25h; 11Os48/26g; 15Os71/26v; 2026-07-15; zu § 351): »Die gesetzmäßige Ausführung des Nichtigkeitsgrundes der Z 12 setzt einen Vergleich der im Wahrspruch der Geschworenen enthaltenen und damit festgestellten Tatsachen (siehe § 351, zweiter Satz, StPO) mit dem darauf angewendeten Strafgesetz voraus.« Gerechnet in `z12GesetzmaessigAusgefuehrt`.
* **OGH RS0101561** (`ECLI:AT:OGH0002:1972:RS0101561`, 13Os51/72; 9Os79/73; 1973-11-05; zu § 351): »Sachentscheidung des OGH, wenn der Wahrspruch der Geschwornen alle zur richtigen rechtlichen Beurteilung nötigen Tatsachenfeststellungen enthält.« Gerechnet in `erkenntnis` und `wahrspruchEnthaeltAlleTatsachen`.

Gelesen und nicht übernommen:
* RS0100194 (OGH, zu § 349): Die Mitaufhebung der auf den Schuldspruch gegründeten Widerrufsbeschlüsse ist in `StPO.EntscheidungOgh.mitaufzuheben` gerechnet (zu § 289), nicht doppelt.
* RS0101096 (OGH, zu § 349): Einzelfall-Anwendung des Abs 2 (nur die Rechtsbelehrung zu einer Eventualfrage unrichtig: Wahrspruch zu Raub bleibt bestehen); die Regel rechnet `unberuehrteTeileBleiben`.
* RS0101119 (OGH, zu § 349): Einzelfall-Anwendung des Abs 2 (Aufhebung eines Schuldspruchs nach der Verneinung einer Zusatzfrage, unberührtes Verdikt zur Zusatzfrage bleibt); die Regel rechnet `unberuehrteTeileBleiben`.
* RS0101479 (OGH, zu § 351): Einzelfall-Anwendung der Regel (rechtsirrig als fahrlässige Körperverletzung beurteilte fahrlässige Tötung bei offen gebliebenen Feststellungen); die Regel rechnet `erkenntnis` mit der Wertung, ob die Tatsachen festgestellt sind.

## Spannungen

### § 349 Abs 1: Verweisung nach dem Wortlaut nur an das Geschworenengericht, nach der Rechtsprechung bei entfallener Zuständigkeit an das sachlich zuständige Gericht (RS0101029, RS0101099)
**Art:** Ergänzung

**Wortlaut:** § 349 Abs 1: „und verweist, sofern er nicht aus dem im § 345 Abs. 1 Z. 7 angeführten Grunde den Angeklagten freispricht, die Sache an das Geschworenengericht des von ihm zu bezeichnenden Landesgerichts zur nochmaligen Verhandlung und Entscheidung“ (NOR40093398)

**Rechtsprechung:** OGH RS0101029 (`ECLI:AT:OGH0002:1975:RS0101029`), zuletzt 2024-11-13: »die Sache ist vielmehr an das nunmehr sachlich zuständige Gericht zu verweisen«

**Modell:** Der Wortlaut des § 349 Abs 1 nennt nur das Geschworenengericht; der Rechtssatz verweist bei endgültig abgesprochener Zuständigkeit an das sachlich zuständige Gericht (RS0101099: entsprechende Anwendung des letzten Halbsatzes des § 351). Das Modell nimmt die Lesart als Eingabe (`Lesart349`) und rechnet mit `erkenntnis` nach dem Wortlaut stets die Verweisung an das Geschworenengericht, nach der Rechtsprechung bei entfallener Zuständigkeit (`zustaendigkeitDesGeschworenengerichtsBleibt`) die Verweisung an das sachlich zuständige Gericht. Nach dem Wortlaut gibt es diese Verweisung nur bei den Gründen Z 11 bis 13 (`sachlich_zustaendiges_gericht_nur_bei_z11_bis_13`, RS0101078).

### § 351: Entscheidung in der Sache selbst nur, wenn der Wahrspruch die Tatsachen enthält (RS0101561)
**Art:** Ergänzung

**Wortlaut:** § 351 Satz 2: „Sind jedoch die der Feststellung durch die Geschworenen vorbehaltenen Tatsachen, die er seiner Entscheidung zugrunde zu legen hätte, im Wahrspruche der Geschworenen nicht festgestellt“ (NOR40093399)

**Rechtsprechung:** OGH RS0101561 (`ECLI:AT:OGH0002:1972:RS0101561`), zuletzt 1973-11-05: »Sachentscheidung des OGH, wenn der Wahrspruch der Geschwornen alle zur richtigen rechtlichen Beurteilung nötigen Tatsachenfeststellungen enthält.«

**Modell:** Der Wortlaut nennt „die der Feststellung durch die Geschworenen vorbehaltenen Tatsachen“; der Rechtssatz fasst das als Frage zusammen, ob der Wahrspruch alle zur richtigen rechtlichen Beurteilung nötigen Tatsachenfeststellungen enthält. Das Modell rechnet `wahrspruchEnthaeltAlleTatsachen` (kein Rückgriff auf die Anklage nötig) und gibt das Ergebnis als Wertung in `erkenntnis` ein; die im Wahrspruch festgestellten Tatsachen sind dem Nichtigkeitsverfahren entrückt (`tatsacheAlsBeschwerdegegenstand`, RS0101125).

### Z 12 gesetzmäßig ausgeführt: Vergleich der festgestellten Tatsachen mit dem Strafgesetz (RS0101476)
**Art:** Ergänzung

**Wortlaut:** § 351 Satz 2: „im Wahrspruche der Geschworenen nicht festgestellt“ (NOR40093399)

**Rechtsprechung:** OGH RS0101476 (`ECLI:AT:OGH0002:1993:RS0101476`), zuletzt 2026-07-15: »Die gesetzmäßige Ausführung des Nichtigkeitsgrundes der Z 12 setzt einen Vergleich der im Wahrspruch der Geschworenen enthaltenen und damit festgestellten Tatsachen (siehe § 351, zweiter Satz, StPO) mit dem darauf angewendeten Strafgesetz voraus.«

**Modell:** Der Wortlaut des § 351 Satz 2 knüpft an die im Wahrspruch festgestellten Tatsachen an; der Rechtssatz verlangt für die gesetzmäßige Ausführung der Z 12 den Vergleich dieser Tatsachen mit dem angewendeten Strafgesetz. Das Modell rechnet `z12GesetzmaessigAusgefuehrt`: Ohne Vergleich ist die Ausführung ausgeschlossen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Z 12a im Bereich „Z 11 bis 13“ (§ 351 Satz 1):** Ob die eingeschobene Z 12a im Bereich „Z 11 bis 13“ liegt, sagt der Wortlaut nicht; das Modell nimmt die Lesart als Eingabe (`Nichtigkeitsgrund345.imBereichLesart`); ist sie verneint, sagt kein Paragraph etwas zur Z 12a (kein Ergebnis).
* **§ 288 Abs 2 Z 3 und § 351 Satz 2:** Nach § 288 Abs 2 Z 3 spricht der Oberste Gerichtshof bei nicht zu erwartenden Feststellungen frei (RS0100239); § 351 Satz 2 verweist bei fehlenden Tatsachenfeststellungen stets. Das Modell rechnet beide Wortlaute getrennt (`erkenntnis`, `EntscheidungOgh.erkenntnisNach288`); die Brücke `erkenntnis_351_wie_288_bruecke` gilt für festgestellte Tatsachen und für die Verweisung bei fehlenden.
* **Z 12a und § 281 Abs 1 Z 10a:** Die Z 12a des § 345 entspricht der Z 10a des § 281 (`RechtsmittelGeschworenengericht.entsprechungParagraph281`); das Modell folgt für die Z 12a dem Wortlaut des § 351 (Sachentscheidung oder Verweisung nur bei bejahter Lesart) und rechnet daneben keine Entscheidung nach § 288.
* **Z 7 und Freispruch (§ 349 Abs 1):** „sofern er nicht aus dem im § 345 Abs. 1 Z. 7 angeführten Grunde den Angeklagten freispricht“; ob der Oberste Gerichtshof so erkennt, ist eine Wertung der Eingabe (`erkenntnis`, offen ergibt kein Ergebnis).

## Befunde

* **Erkenntnisse (`erkenntnis_349_351_beispiele`, `erkenntnis_351_wie_288_bruecke`, `sachlich_zustaendiges_gericht_nur_bei_z11_bis_13`):** unbegründete oder offen begründete Beschwerde ohne Ergebnis (die Verwerfung steht in § 285d und § 290, nicht in §§ 349 bis 351); Nichtigkeit nach § 260 und ein nicht modellierter Grund ohne Ergebnis; Z 1 bis 9 und 10a mit Aufhebung und Verweisung, bei Z 7 Freispruch; Z 10 in beiden Fällen; Z 11 bis 13 mit Sachentscheidung oder Verweisung; die Verweisung an das sachlich zuständige Gericht nur nach der Rechtsprechung oder bei Z 11 bis 13; die Entsprechung zu § 288 Abs 2 Z 3.
* **Rechtssätze (`rechtssaetze_349_351_beispiele`):** Zuständigkeit des Geschworenengerichts nach endgültigem Abspruch, unberührte Teile des Wahrspruchs, Erstreckung auf den Mitangeklagten, keine Belehrung zur rechtskräftig bejahten Frage, Bindung an die verneinte und nicht angefochtene Hauptfrage, Beschwerde auf die Entscheidung verwiesen, Ausführung der Z 12, Tatsachenfeststellung im Wahrspruch, Neuerungsverbot, Gnadenbegutachtung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Welche Gründe vorliegen, ist die Eingabe des Nichtigkeitsgrundes; ob die Nichtigkeitsbeschwerde begründet ist, ist eine Wertung (Eingabe des Erkenntnisses). Zu § 349 sind nur die ersten zehn von 16 Treffern gelesen; zu § 350 gibt es keinen Treffer.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 67 Mutanten, 51 gültig, 48 getötet, 3 überlebt, 16 ungültig. Alle drei Überlebenden sind gleichwertig: einer ändert in `erkenntnis` die Lesart-Eingabe des Bereichs Z 1 bis Z 9 von ‚nein‘ zu ‚offen‘ (im Bereich liegt kein eingeschobener Grund, die Eingabe wird nie ausgewertet; Z 10a ist vorher eigens behandelt); zwei vertauschen Operanden von `Wertung.und` in `unberuehrteTeileBleiben` und `wahrspruchEnthaeltAlleTatsachen` (kommutativ). Zuerst überlebten zwei weitere Mutanten der Verweisung an das sachlich zuständige Gericht bei Z 11 bis 13; sie sind durch zwei neue Beispiele getötet. Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 349, 350, 351 StPO, OGH RS0100832, RS0101029, RS0101059, RS0101063, RS0101078, RS0100336, RS0100337, RS0100847, RS0101070, RS0101099, RS0101125, RS0101476, RS0101561 | `erkenntnis_351_wie_288_bruecke`, `sachlich_zustaendiges_gericht_nur_bei_z11_bis_13`, `erkenntnis_349_351_beispiele`, `rechtssaetze_349_351_beispiele`

namespace AustrianLawLean.StPO.EntscheidungOghGeschworene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.EntscheidungOgh (erkenntnisNach288)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelform)
open AustrianLawLean.StPO.RechtsmittelGeschworenengericht (Nichtigkeitsgrund345 entsprechungParagraph281)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## §§ 349 bis 351: Das Erkenntnis des Obersten Gerichtshofs -/

/-- Was der Oberste Gerichtshof über die Nichtigkeitsbeschwerde gegen ein Urteil des Geschworenengerichts erkennt (§§ 349 bis 351). -/
inductive Erkenntnis349 where
  /-- § 349 Abs 1: Aufhebung des Wahrspruchs und des darauf beruhenden Urteils und Verweisung an das Geschworenengericht des zu bezeichnenden Landesgerichts zur nochmaligen Verhandlung und Entscheidung. -/
  | aufhebungUndVerweisung
  /-- § 349 Abs 1 (Z 7): Freispruch durch den Obersten Gerichtshof. -/
  | freispruchWegenZ7
  /-- § 350 Abs 1: Zurückverweisung an das Geschworenengericht, das das Urteil gefällt hat, mit dem Auftrag, nach Tunlichkeit in der gleichen Zusammensetzung ein neues Urteil auf Grund des früheren Ausspruchs der Geschworenen zu fällen. -/
  | rueckverweisungFuerNeuesUrteil
  /-- § 350 Abs 2 Satz 2: Aufhebung des betroffenen Wahrspruchs und Urteils und Entscheidung in der Sache selbst auf Grund des ursprünglichen Wahrspruchs. -/
  | entscheidungAufGrundDesUrspruenglichenWahrspruchs
  /-- § 350 Abs 2 Satz 3: Aufhebung und Zurückverweisung an das Geschworenengericht zur neuen Verhandlung und Entscheidung. -/
  | verweisungZurNeuenVerhandlung
  /-- § 351 Satz 1: Entscheidung des Obersten Gerichtshofs in der Sache selbst. -/
  | entscheidungInDerSache
  /-- § 351 Satz 2, erster Fall: Verweisung an das Geschworenengericht des zu bezeichnenden Landesgerichts. -/
  | verweisungAnGeschworenengericht
  /-- § 351 Satz 2, zweiter Fall: Verweisung an das zu bezeichnende sachlich zuständige Gericht. -/
  | verweisungAnSachlichZustaendigesGericht
  deriving DecidableEq, Repr

/-- Wie § 349 Abs 1 zu lesen ist, wenn die Zuständigkeit des Geschworenengerichts entfallen ist: nach dem Wortlaut (Verweisung nur an das Geschworenengericht) oder nach der Rechtsprechung (RS0101029 und RS0101099:
    entsprechende Anwendung des letzten Halbsatzes des § 351). -/
inductive Lesart349 where
  /-- Der Wortlaut des § 349 Abs 1. -/
  | wortlaut
  /-- RS0101029 und RS0101099. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Nichtigkeitsgrund, auf den sich das Erkenntnis nach §§ 349 bis 351 bezieht: die Nichtigkeit nach § 260 (§ 350 Abs 1), ein Grund des § 345 Abs 1 oder ein anderer, hier nicht modellierter Grund (kein
    Ergebnis). -/
inductive Grund349 where
  /-- Nichtigkeit nach § 260 (§ 350 Abs 1). -/
  | nichtigkeitNach260
  /-- Ein Grund des § 345 Abs 1. -/
  | grund345 (z : Nichtigkeitsgrund345)
  /-- Ein anderer, nicht modellierter oder unbekannter Grund: Die §§ 349 bis 351 geben dafür kein Ergebnis. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- §§ 349 bis 351 im Ganzen mit RS0101029, RS0101099, RS0101561: Ist die Nichtigkeitsbeschwerde unbegründet oder ihre Begründetheit offen, gibt es kein Ergebnis nach §§ 349 bis 351 (`none`; die Verwerfung steht in § 285d und § 290 und wird hier nicht gerechnet). Ist sie begründet:
    * Nichtigkeit nach § 260 (`Grund349.nichtigkeitNach260`): Rückverweisung für ein neues Urteil auf Grund des früheren Ausspruchs (§ 350 Abs 1);
    * Z 1 bis 9 und Z 10a: Aufhebung des Wahrspruchs und des Urteils und Verweisung an das Geschworenengericht (§ 349 Abs 1), bei Z 7 Freispruch, wenn der Oberste Gerichtshof so erkennt (Wertung; offen ergibt kein Ergebnis);
      ist die Zuständigkeit des Geschworenengerichts entfallen, nach der Rechtsprechung (RS0101029, RS0101099) Verweisung an das sachlich zuständige Gericht;
    * Z 10: die Verbesserung wurde mit Unrecht aufgetragen: Entscheidung auf Grund des ursprünglichen Wahrspruchs in der Sache selbst (§ 350 Abs 2 Satz 2); wegen eines behaupteten Missverständnisses mit Unrecht nicht
      aufgetragen: Zurückverweisung zur neuen Verhandlung (Satz 3);
    * Z 11 bis 13 (die eingeschobene Z 12a nach der Lesart der Eingabe): Entscheidung in der Sache selbst, wenn der Wahrspruch die Tatsachen festgestellt hat (RS0101561), sonst Verweisung an das Geschworenengericht oder,
      wenn die strafbare Handlung bei richtiger Anwendung des Gesetzes nicht mehr vor das Geschworenengericht gehört, an das sachlich zuständige Gericht (§ 351). Ist die Lesart der Z 12a verneint, sagt kein Paragraph etwas
      zur Z 12a (`none`);
    * ein anderer, nicht modellierter Grund (`Grund349.andererGrund`): kein Ergebnis (`none`), nicht die Rückverweisung nach § 260.
    * @key p349/abs1
    * @key p350/abs1
    * @key p350/abs2/satz1
    * @key p350/abs2/satz2
    * @key p350/abs2/satz3
    * @key p351/t1/satz1
    * @key p351/t1/satz2
    * Rechtsprechung zu § 349. -/
def erkenntnis (l : Lesart349) (begruendet : Wertung) (g : Grund349) (eingeschobeneGruendeGehoeren : Wertung)
    (z7FreispruchGeboten : Wertung) (z10VerbesserungMitUnrechtAufgetragen : Bool)
    (tatsachenImWahrspruchFestgestellt zustaendigkeitDesGeschworenengerichtsEntfallen : Wertung) : Option Erkenntnis349 :=
  match begruendet with
  | .nein | .offen => none
  | .ja =>
    -- Z 1 bis 9 und Z 10a sowie Z 7 ohne Freispruch: Aufhebung und Verweisung, nach der Lesart der Rechtsprechung bei entfallener Zuständigkeit an das sachlich zuständige Gericht
    let aufhebungUndVerweisungNachLesart : Option Erkenntnis349 :=
      if l = .rechtsprechung then
        match zustaendigkeitDesGeschworenengerichtsEntfallen with
        | .ja => some .verweisungAnSachlichZustaendigesGericht
        | .nein => some .aufhebungUndVerweisung
        | .offen => none
      else some .aufhebungUndVerweisung
    match g with
    | .andererGrund => none
    | .nichtigkeitNach260 => some .rueckverweisungFuerNeuesUrteil
    | .grund345 z =>
      if z = .z10 then
        if z10VerbesserungMitUnrechtAufgetragen then some .entscheidungAufGrundDesUrspruenglichenWahrspruchs else some .verweisungZurNeuenVerhandlung
      else if z = .z10a ∨ z.imBereichLesart .z1 .z9 .nein = .ja then
        if z = .z7 then
          match z7FreispruchGeboten with
          | .ja => some .freispruchWegenZ7
          | .offen => none
          | .nein => aufhebungUndVerweisungNachLesart
        else aufhebungUndVerweisungNachLesart
      else
        match z.imBereichLesart .z11a .z13 eingeschobeneGruendeGehoeren with
        | .nein => none
        | .offen => none
        | .ja =>
          match tatsachenImWahrspruchFestgestellt with
          | .ja => some .entscheidungInDerSache
          | .offen => none
          | .nein =>
            match zustaendigkeitDesGeschworenengerichtsEntfallen with
            | .ja => some .verweisungAnSachlichZustaendigesGericht
            | .nein => some .verweisungAnGeschworenengericht
            | .offen => none

/-- Brücke zu § 288 Abs 2 Z 3 (`EntscheidungOgh.erkenntnisNach288`): Für jeden Grund des § 345, der den Z 9a, 9b, 10 und 11 des § 281 entspricht (Z 11 lit a und lit b, Z 12 und Z 13 des § 345; die Entsprechung
    gibt `RechtsmittelGeschworenengericht.entsprechungParagraph281`), und für alle Eingaben stimmt die Sachentscheidung des § 351 Satz 1 mit der des § 288 Abs 2 Z 3 überein, wenn die Tatsachen festgestellt sind (beide
    `entscheidungInDerSache`); fehlen sie und ist die Zuständigkeit des Geschworenengerichts nicht entfallen, verweisen beide die Sache (`verweisungWegenFehlenderTatsachen` nach § 288, nach § 351 Satz 2 an das
    Geschworenengericht). -/
theorem erkenntnis_351_wie_288_bruecke :
    ∀ z ∈ [Nichtigkeitsgrund345.z11a, .z11b, .z12, .z13], ∀ e : Nichtigkeitsgrund, entsprechungParagraph281 z = some e →
      ∀ (eg fr zg : Wertung) (b : Bool),
        erkenntnis .wortlaut .ja (.grund345 z) eg fr b .ja zg = some .entscheidungInDerSache ∧
        erkenntnisNach288 .ja e .nein .ja .ja = some .entscheidungInDerSache ∧
        erkenntnis .wortlaut .ja (.grund345 z) eg fr b .nein .nein = some .verweisungAnGeschworenengericht ∧
        erkenntnisNach288 .ja e .nein .nein .ja = some .verweisungWegenFehlenderTatsachen := by
  intro z hz e he eg fr zg b
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
  rcases hz with rfl | rfl | rfl | rfl <;>
    (simp only [entsprechungParagraph281, Option.some.injEq] at he; subst he; cases eg <;> cases fr <;> cases zg <;> cases b <;> decide)

/-- Eine Verweisung an das sachlich zuständige Gericht (statt an das Geschworenengericht) kommt nur bei den Gründen Z 11 bis 13 (§ 351 Satz 2) und nach der Rechtsprechung bei entfallener Zuständigkeit des
    Geschworenengerichts (RS0101029, RS0101099) in Betracht; nach dem Wortlaut des § 349 Abs 1 und bei Z 1 bis 9 und 10a gibt es sie nach dem Wortlaut nie (RS0101078: § 351 ‚nur beim Vorliegen einer Nichtigkeit nach Z 11
    bis 13‘). Gerechnet für alle Gründe und alle Wertungen der Eingaben nach dem Wortlaut. -/
theorem sachlich_zustaendiges_gericht_nur_bei_z11_bis_13 :
    ∀ z : Nichtigkeitsgrund345, ∀ e t : Wertung, ∀ f : Wertung, ∀ b : Bool,
      erkenntnis .wortlaut .ja (.grund345 z) e f b t .ja = some .verweisungAnSachlichZustaendigesGericht →
        z.imBereichLesart .z11a .z13 e = .ja := by
  intro z e t f b
  cases z <;> cases e <;> cases t <;> cases f <;> cases b <;> decide

/-- Rechtsprechung (RS0101029, RS0101099) zu § 349: Ist im ersten Rechtsgang über den die Kompetenz des Geschworenengerichts begründenden Anklagevorwurf durch Verneinung der Hauptfrage im insoweit unangefochtenen
    Wahrspruch endgültig abgesprochen worden, kommt für das weitere Verfahren die Kompetenz des Geschworenengerichts nicht mehr in Betracht und die Sache ist an das nunmehr sachlich zuständige Gericht zu verweisen
    (RS0101029; RS0101099: entsprechende Anwendung des letzten Halbsatzes des § 351): Unter diesen Voraussetzungen ist die Zuständigkeit des Geschworenengerichts `ausgeschlossen`; sonst sagt der Rechtssatz nichts
    (`nichtGeregelt`). Das Ergebnis ist die Eingabe ‚Zuständigkeit des Geschworenengerichts entfallen‘ der Funktion `erkenntnis` (Lesart `rechtsprechung`).
    * Rechtsprechung zu § 349. -/
def zustaendigkeitDesGeschworenengerichtsBleibt (kompetenzbegruendendeHauptfrageUnangefochtenVerneint : Bool) : Ausgang :=
  if kompetenzbegruendendeHauptfrageUnangefochtenVerneint then .ausgeschlossen else .nichtGeregelt

/-- § 349 Abs 2: Werden nicht alle Teile des Wahrspruchs vom geltend gemachten Nichtigkeitsgrund getroffen und ist eine Sonderung möglich, so lässt der Oberste Gerichtshof die nicht betroffenen Teile des
    Wahrspruchs und des Urteils von dieser Verfügung unberührt und trägt dem Gericht, an das die Sache verwiesen wird, auf, die unberührt gebliebenen Teile des Wahrspruchs der Entscheidung mit zugrunde zu legen
    (RS0101078). Beide Voraussetzungen zugleich sind hinreichend (`besteht`; offen bleibt `offen`, sonst `nichtGeregelt`). Ob eine Sonderung möglich ist, ist eine Wertung (Eingabe).
    * @key p349/abs2
    * Rechtsprechung zu § 349. -/
def unberuehrteTeileBleiben (nichtAlleTeileGetroffen : Bool) (sonderungMoeglich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool nichtAlleTeileGetroffen) sonderungMoeglich)

/-- Rechtsprechung (RS0100832) zu § 349: Der Oberste Gerichtshof hebt den Wahrspruch und das darauf beruhende Urteil auch in Ansehung eines Mitangeklagten auf, der keine Nichtigkeitsbeschwerde ergriffen hat, weil der
    Wahrspruch und der Schuldspruch gegen ihn mit einer möglichen anderen Beantwortung durch die Geschworenen unvereinbar wären (hinreichende Bedingung: bei Unvereinbarkeit `besteht`, verneint `nichtGeregelt`, offen
    `offen`). Hat der Mitangeklagte selbst Beschwerde ergriffen, geht es hier nicht um die Erstreckung (`nichtGeregelt`).
    * Rechtsprechung zu § 349. -/
def aufhebungAuchBeiMitangeklagtem (mitangeklagterHatBeschwerdeErgriffen : Bool) (unvereinbarkeitBeiAndererBeantwortung : Wertung) : Ausgang :=
  if mitangeklagterHatBeschwerdeErgriffen then .nichtGeregelt else vonWertungHinreichend unvereinbarkeitBeiAndererBeantwortung

/-- Rechtsprechung (RS0101063, RS0101059) zu § 349: Zu einer bereits im ersten Rechtsgang rechtskräftig bejahten Frage, hinsichtlich derer der Oberste Gerichtshof aufgetragen hatte, den Wahrspruch mit zugrunde zu legen,
    ist im zweiten Rechtsgang keinerlei Belehrung der Geschworenen erforderlich (RS0101063): Bei einer solchen Frage ist die Belehrung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 349. -/
def belehrungImZweitenRechtsgang (frageBereitsRechtskraeftigBejahtUndZugrundezulegen : Bool) : Ausgang :=
  if frageBereitsRechtskraeftigBejahtUndZugrundezulegen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0101059) zu § 349: Ist im ersten Rechtsgang eine Hauptfrage von den Geschworenen verneint worden und ist diesbezüglich eine Anfechtung durch den öffentlichen Ankläger nicht erfolgt, so ist dies im
    erneuerten Verfahren zu beachten: Voraussetzung ist die Verneinung einer Hauptfrage im ersten Rechtsgang (Eingabe ‚Hauptfrage im ersten Rechtsgang verneint‘); ohne sie sagt der Rechtssatz nichts (`nichtGeregelt`). Ist die Hauptfrage verneint und die Verneinung vom öffentlichen Ankläger nicht
    angefochten, ist die Verneinung für das erneuerte Verfahren bindend (`besteht`); angefochten sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 349. -/
def verneinungBindetImErneuertenVerfahren (hauptfrageImErstenRechtsgangVerneint verneinungVomOeffentlichenAnklaegerAngefochten : Bool) : Ausgang :=
  if hauptfrageImErstenRechtsgangVerneint && !verneinungVomOeffentlichenAnklaegerAngefochten then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101070) zu § 349: Im Hinblick auf die Kassierung auch des Strafausspruchs (infolge teilweiser Aufhebung des Wahrspruchs) wird der Angeklagte mit seiner Nichtigkeitsbeschwerde, soweit sie auf
    Z 13 gestützt ist, auf diese Entscheidung verwiesen (nicht gesondert entschieden): Bei kassiertem Strafausspruch und einer auf Z 13 gestützten Beschwerde gilt das (`besteht`); sonst sagt der Rechtssatz nichts
    (`nichtGeregelt`).
    * Rechtsprechung zu § 349. -/
def beschwerdeAufEntscheidungVerwiesen (strafausspruchKassiert : Bool) (g : Nichtigkeitsgrund345) : Ausgang :=
  if strafausspruchKassiert && g = .z13 then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101476) zu § 351: Die gesetzmäßige Ausführung des Nichtigkeitsgrundes der Z 12 setzt einen Vergleich der im Wahrspruch der Geschworenen festgestellten Tatsachen (§ 351 Satz 2) mit dem darauf
    angewendeten Strafgesetz voraus (notwendige Bedingung): Ohne diesen Vergleich ist die Ausführung `ausgeschlossen`; mit ihm sagt der Rechtssatz nichts weiter (`nichtGeregelt`).
    * Rechtsprechung zu § 351. -/
def z12GesetzmaessigAusgefuehrt (vergleichDerFeststellungenMitDemStrafgesetz : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool vergleichDerFeststellungenMitDemStrafgesetz)

/-- Rechtsprechung (RS0101561, RS0100847) zu § 351: Der Oberste Gerichtshof entscheidet in der Sache selbst, wenn der Wahrspruch alle zur richtigen rechtlichen Beurteilung nötigen Tatsachenfeststellungen enthält,
    und nicht, wenn zur richtigen rechtlichen Beurteilung auf die Anklage, insbesondere ihre Begründung, zurückgegriffen werden müsste: Enthält der Wahrspruch alle nötigen Feststellungen und ist kein Rückgriff auf die Anklage
    nötig, sind die Tatsachen festgestellt (`ja`); sonst nicht (`nein`); offene Eingaben bleiben `offen`. Das Ergebnis ist die Eingabe ‚Tatsachen im Wahrspruch festgestellt‘ der Funktion `erkenntnis`.
    * Rechtsprechung zu § 351. -/
def wahrspruchEnthaeltAlleTatsachen (alleNoetigenFeststellungenImWahrspruch rueckgriffAufDieAnklageNoetig : Wertung) : Wertung :=
  Wertung.und alleNoetigenFeststellungenImWahrspruch (Wertung.nicht rueckgriffAufDieAnklageNoetig)

/-- Rechtsprechung (RS0101125) zu § 351: Die der Feststellung durch die Geschworenen vorbehaltenen Tatsachen, die der Oberste Gerichtshof seiner Entscheidung zugrunde zu legen hätte, sind der Anfechtung im
    Nichtigkeitsverfahren entrückt: Eine im Wahrspruch festgestellte Tatsache ist als Beschwerdegegenstand `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 351. -/
def tatsacheAlsBeschwerdegegenstand (imWahrspruchFestgestellt : Bool) : Ausgang :=
  if imWahrspruchFestgestellt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100336) zu § 351: Das Neuerungsverbot gilt nur im Nichtigkeitsverfahren (Nichtigkeitsbeschwerden und Berufungen punkto Nichtigkeit), nicht für Beschwerden: Bei der Nichtigkeitsbeschwerde und bei
    der Berufung punkto Nichtigkeit gilt es (`besteht`); bei anderen Rechtsmitteln nicht (`ausgeschlossen`); bei der Berufung in anderer Hinsicht sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 351. -/
def neuerungsverbotGilt (r : Rechtsmittelform) (berufungPunktoNichtigkeit : Bool) : Ausgang :=
  match r with
  | .nichtigkeitsbeschwerde => .besteht
  | .berufung => if berufungPunktoNichtigkeit then .besteht else .nichtGeregelt
  | .anderes => .ausgeschlossen

/-- Rechtsprechung (RS0100337) zu § 351: Die Begutachtung einer Gnadensache durch den Obersten Gerichtshof im Sinn des § 411 Abs 4 hat nur dann zu erfolgen, wenn der Oberste Gerichtshof in der Entscheidung nach
    § 288 Abs 2 Z 3 oder § 351 die Strafe neu bemessen hat (notwendige Bedingung): Ohne Sachentscheidung und Neubemessung ist sie `ausgeschlossen`; sonst sagt der Rechtssatz nichts weiter (`nichtGeregelt`).
    * Rechtsprechung zu § 351. -/
def gnadenbegutachtungDurchOgh (entscheidungInDerSacheNach288Oder351 strafeVomOghNeuBemessen : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (entscheidungInDerSacheNach288Oder351 && strafeVomOghNeuBemessen))

/-- Beispiele zu §§ 349 bis 351: unbegründete und offene Beschwerde (kein Ergebnis), § 260 und ein nicht modellierter Grund, Z 1 bis 9 und 10a, Z 7 (Freispruch), Z 10 (beide Fälle), Z 11 bis 13 samt der Lesart der eingeschobenen Z 12a und der Verweisung bei entfallener Zuständigkeit. -/
theorem erkenntnis_349_351_beispiele :
    erkenntnis .wortlaut .nein (.grund345 .z3) .nein .nein true .ja .nein = none ∧ erkenntnis .wortlaut .offen (.grund345 .z3) .nein .nein true .ja .nein = none ∧
    erkenntnis .wortlaut .ja .nichtigkeitNach260 .nein .nein true .ja .nein = some .rueckverweisungFuerNeuesUrteil ∧
    erkenntnis .wortlaut .ja .andererGrund .nein .nein true .ja .nein = none ∧ erkenntnis .rechtsprechung .ja .andererGrund .nein .nein true .ja .ja = none ∧
    erkenntnis .wortlaut .ja (.grund345 .z1) .nein .nein true .ja .nein = some .aufhebungUndVerweisung ∧
    erkenntnis .wortlaut .ja (.grund345 .z9) .nein .nein true .ja .nein = some .aufhebungUndVerweisung ∧
    erkenntnis .wortlaut .ja (.grund345 .z10a) .nein .nein true .ja .nein = some .aufhebungUndVerweisung ∧
    erkenntnis .wortlaut .ja (.grund345 .z7) .nein .ja true .ja .nein = some .freispruchWegenZ7 ∧
    erkenntnis .wortlaut .ja (.grund345 .z7) .nein .nein true .ja .nein = some .aufhebungUndVerweisung ∧
    erkenntnis .wortlaut .ja (.grund345 .z7) .nein .offen true .ja .nein = none ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z7) .nein .nein true .ja .ja = some .verweisungAnSachlichZustaendigesGericht ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z7) .nein .nein true .ja .nein = some .aufhebungUndVerweisung ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z7) .nein .nein true .ja .offen = none ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z7) .nein .ja true .ja .ja = some .freispruchWegenZ7 ∧
    erkenntnis .wortlaut .ja (.grund345 .z10) .nein .nein true .ja .nein = some .entscheidungAufGrundDesUrspruenglichenWahrspruchs ∧
    erkenntnis .wortlaut .ja (.grund345 .z10) .nein .nein false .ja .nein = some .verweisungZurNeuenVerhandlung ∧
    erkenntnis .wortlaut .ja (.grund345 .z12a) .ja .nein true .ja .nein = some .entscheidungInDerSache ∧
    erkenntnis .wortlaut .ja (.grund345 .z12a) .nein .nein true .ja .nein = none ∧ erkenntnis .wortlaut .ja (.grund345 .z12a) .offen .nein true .ja .nein = none ∧
    erkenntnis .wortlaut .ja (.grund345 .z11a) .nein .nein true .offen .nein = none ∧
    erkenntnis .wortlaut .ja (.grund345 .z13) .nein .nein true .nein .ja = some .verweisungAnSachlichZustaendigesGericht ∧
    erkenntnis .wortlaut .ja (.grund345 .z13) .nein .nein true .nein .nein = some .verweisungAnGeschworenengericht ∧
    erkenntnis .wortlaut .ja (.grund345 .z12) .nein .nein true .nein .offen = none ∧
    erkenntnis .wortlaut .ja (.grund345 .z3) .nein .nein true .ja .ja = some .aufhebungUndVerweisung ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z3) .nein .nein true .ja .ja = some .verweisungAnSachlichZustaendigesGericht ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z3) .nein .nein true .ja .nein = some .aufhebungUndVerweisung ∧
    erkenntnis .rechtsprechung .ja (.grund345 .z3) .nein .nein true .ja .offen = none := by
  decide

/-- Beispiele zu den Rechtssätzen: Zuständigkeit, Sonderung, Erstreckung, Belehrung, Bindung, Beschwerde, Z 12, Tatsachenfeststellung, Neuerungsverbot, Gnadenbegutachtung. -/
theorem rechtssaetze_349_351_beispiele :
    zustaendigkeitDesGeschworenengerichtsBleibt true = .ausgeschlossen ∧ zustaendigkeitDesGeschworenengerichtsBleibt false = .nichtGeregelt ∧
    unberuehrteTeileBleiben true .ja = .besteht ∧ unberuehrteTeileBleiben false .ja = .nichtGeregelt ∧ unberuehrteTeileBleiben true .nein = .nichtGeregelt ∧
    unberuehrteTeileBleiben true .offen = .offen ∧
    aufhebungAuchBeiMitangeklagtem false .ja = .besteht ∧ aufhebungAuchBeiMitangeklagtem true .ja = .nichtGeregelt ∧
    aufhebungAuchBeiMitangeklagtem false .nein = .nichtGeregelt ∧ aufhebungAuchBeiMitangeklagtem false .offen = .offen ∧
    belehrungImZweitenRechtsgang true = .ausgeschlossen ∧ belehrungImZweitenRechtsgang false = .nichtGeregelt ∧
    verneinungBindetImErneuertenVerfahren true false = .besteht ∧ verneinungBindetImErneuertenVerfahren true true = .nichtGeregelt ∧
    verneinungBindetImErneuertenVerfahren false false = .nichtGeregelt ∧ verneinungBindetImErneuertenVerfahren false true = .nichtGeregelt ∧
    beschwerdeAufEntscheidungVerwiesen true .z13 = .besteht ∧ beschwerdeAufEntscheidungVerwiesen true .z12 = .nichtGeregelt ∧
    beschwerdeAufEntscheidungVerwiesen false .z13 = .nichtGeregelt ∧
    z12GesetzmaessigAusgefuehrt true = .nichtGeregelt ∧ z12GesetzmaessigAusgefuehrt false = .ausgeschlossen ∧
    wahrspruchEnthaeltAlleTatsachen .ja .nein = .ja ∧ wahrspruchEnthaeltAlleTatsachen .ja .ja = .nein ∧ wahrspruchEnthaeltAlleTatsachen .nein .nein = .nein ∧
    wahrspruchEnthaeltAlleTatsachen .ja .offen = .offen ∧
    tatsacheAlsBeschwerdegegenstand true = .ausgeschlossen ∧ tatsacheAlsBeschwerdegegenstand false = .nichtGeregelt ∧
    neuerungsverbotGilt .nichtigkeitsbeschwerde false = .besteht ∧ neuerungsverbotGilt .berufung true = .besteht ∧ neuerungsverbotGilt .berufung false = .nichtGeregelt ∧
    neuerungsverbotGilt .anderes true = .ausgeschlossen ∧
    gnadenbegutachtungDurchOgh true true = .nichtGeregelt ∧ gnadenbegutachtungDurchOgh true false = .ausgeschlossen ∧ gnadenbegutachtungDurchOgh false true = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.EntscheidungOghGeschworene
