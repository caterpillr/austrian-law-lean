# AktG Paket 8a (§§ 234a bis 254)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer, 25. Dezember 2026.

## Umfang

22 Bestimmungen, sechs neue Module in `AustrianLawLean/AktG/`:

| Modul | Bestimmungen |
|---|---|
| `VerschmelzungGmbH234a` | §§ 234a, 234b |
| `Vermoegensuebertragung235` | §§ 235 bis 237 |
| `Gewinngemeinschaft238` | § 238 |
| `UmwandlungGmbH239` | §§ 239 bis 244 |
| `UmwandlungAG245` | §§ 245 bis 253 |
| `Zweigniederlassung254` | § 254 |

Dazu zwei Fragen in `Fragen/Gesellschaften` und die Stand-Einträge (geltende Fassungen, die älteren als `historisch`, § 262, elf Einträge `judikatur`).

## Lesarten

* § 234b Abs 4 Satz 1: Ausschluss im Gesellschaftsvertrag einer GmbH. Im Wortlaut steht kein „nur“; für andere Gesellschaften antwortet `ausschlussImVertrag234b` deshalb „nicht geregelt“, nicht „ausgeschlossen“ (der Auftrag sprach von „nur“).
* § 234b Abs 3 Satz 3: Beginn der Verjährung nicht gesagt; frühestens ab Zugang, spätestens ab Fälligkeit, dazwischen offen (`verjaehrungEnde234b`).
* § 234b Abs 5 Satz 2: Wortlaut („bis zur Antragstellung“) und OGH 6Ob83/13v weichen ab; als Spannung geführt (`antrag234b`).
* § 237 Abs 1: Die Rechtsprechung lässt den wesentlichen Teil des Vermögens genügen (6Ob38/18h, zur GmbH-Analogie).
* § 238 Abs 2: Folge fehlender Zustimmung nach dem Wortlaut nicht genannt (nur Abs 1 spricht von der Wirksamkeit).
* § 244 Abs 3 und 4: Ob die Ausnahmen des § 234b Abs 2 auch die Prüfung nach Abs 3 aufheben, offen.
* § 245 Abs 2 Satz 3: Ob eine Nebenpflicht fortgeführt werden kann, liest das Modul aus § 50 AktG (`Kapitalbindung52.nebenpflichtMoeglich50`, ab 1. August 2011).
* § 245 Abs 2 Satz 2: Von § 99 GmbHG sind nur Sonderrechte und das Zustimmungsrecht bei der Anteilsübertragung gerechnet (Abs 3 bis 5 ohne übernehmende Gesellschaft nicht klar übertragbar).
* § 253 Satz 3: 14 Tage wie § 97 Abs 1 Satz 2 GmbHG (wortgleich).

## Wortvergleich

Die Wendungen wurden maschinell gegen den RIS-Text der jeweiligen Stelle geprüft.

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `verschmelzbar234a` | § 234a Abs 1 | „mit einer Gesellschaft mit beschränkter Haftung“, „gegen Gewährung von Geschäftsanteilen“ |
| `verweisung234a` | § 234a Abs 2 SatZ  1 | „gelten die §§ 220 bis 233“ |
| `ersatzorgan234a` | § 234a Abs 2 SatZ  2 | „treten der Vorstand und die Hauptversammlung“ |
| `angabenErforderlich234b` | § 234b Abs 1 SatZ  2 | „alle Gesellschafter“, „in einer gesonderten Erklärung“ |
| `drittangebotForm234b` | § 234b Abs 1 SatZ  3 | „gerichtlich oder notariell beglaubigt unterfertigt“ |
| `pruefangaben234b` | § 234b Abs 2 Z 3 | „sofern mehrere angewendet worden sind“ |
| `pruefungNoetig234b` | § 234b Abs 2 s1 | „in der Hand eines Gesellschafters“, „sämtliche Gesellschafter schriftlich oder in der Niederschrift“ |
| `anspruch234b` | § 234b Abs 3 SatZ  1 | „Widerspruch zur Niederschrift“, „bis zur Geltendmachung des Rechts Gesellschafter war“ |
| `ausschlussImVertrag234b` | § 234b Abs 4 SatZ  1 | „Im Gesellschaftsvertrag einer Gesellschaft mit beschränkter Haftung“ |
| `ausschlussDurchAenderung234b` | § 234b Abs 4 SatZ  2 | „wenn alle Gesellschafter der Änderung zustimmen“ |
| `annahmefrist234b` | § 234b Abs 3 SatZ  2 | „binnen zwei Monaten nach dem Tag“ |
| `annahmeRechtzeitig234b` | § 234b Abs 3 SatZ  2 | „kann nur binnen zwei Monaten“ |
| `zahlungFaellig234b` | § 234b Abs 3 SatZ  3 | „ab Zugang der Annahmeerklärung fällig“ |
| `verjaehrungEnde234b` | § 234b Abs 3 SatZ  3 | „verjährt in drei Jahren“ |
| `sicherheitsbetrag234b` | § 234b Abs 3 SatZ  5 | „einschließlich der Übertragungskosten“ |
| `klagegrund234b` | § 234b Abs 5 SatZ  1 | „kann nicht darauf gestützt werden“ |
| `antrag234b` | § 234b Abs 5 SatZ  2 | „die das Barabfindungsangebot angenommen haben“ |
| `verfahrensverweis234b` | § 234b Abs 5 SatZ  3 | „ausgenommen § 225e Abs. 3 zweiter Satz und § 225j Abs. 2“ |
| `uebertragung235` | § 235 Abs 1 | „auf den Bund, ein Bundesland oder eine Gemeinde“ |
| `grundlage235` | § 235 Abs 2 SatZ  1 | „abzuschließen oder einen schriftlichen Entwurf aufzustellen“ |
| `verweisung235` | § 235 Abs 4 SatZ  2 | „ausgenommen § 225e Abs. 3 zweiter Satz“ |
| `wirkung235` | § 235 Abs 4 SatZ  1 | „Z 1, 2 und 4“ |
| `uebertragung236` | § 236 Abs 2 SatZ  2 | „der kein kleiner Versicherungsverein sein darf“ |
| `verweisung236` | § 236 Abs 2 SatZ  1 | „§ 225a Abs. 1 und Abs. 3 Z 1, 2 und 4“ |
| `wirkung236` | § 236 Abs 2 SatZ  1 | „Z 1, 2 und 4“ |
| `beschluss236` | § 236 Abs 3 SatZ  1 | „drei Viertel der abgegebenen Stimmen“ |
| `eintragbar236` | § 236 Abs 4 SatZ  2 | „darf erst eingetragen werden“ |
| `erfasst237` | § 237 Abs 1 SatZ  1 | „des ganzen Gesellschaftsvermögens“, „nicht unter den neunten Teil“ |
| `beschluss237` | § 237 Abs 1 SatZ  2 | „drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals“, „größere Kapitalmehrheit“ |
| `form237` | § 237 Abs 2 | „bedarf der notariellen Beurkundung“ |
| `wirksam237` | § 237 Abs 1 SatZ  1 | „nur auf Grund eines Beschlusses“ |
| `aufloesungsFolge237` | § 237 Abs 3 SatZ  1 | „aus Anlaß der Übertragung“ |
| `vertragBeigefuegt237` | § 237 Abs 3 SatZ  2 | „in Ausfertigung oder öffentlich beglaubigter Abschrift“ |
| `gewinnabfuehrung238` | § 238 Abs 1 | „mehr als drei Viertel ihres gesamten Gewinns“, „allein oder in Zusammenhang mit anderen Verträgen“ |
| `ueberlassung238` | § 238 Abs 2 | „verpachtet oder sonst überläßt“ |
| `wirksam238` | § 238 Abs 1 | „zu seiner Wirksamkeit“ |
| `beschluss238` | § 238 Abs 3 SatZ  1 | „drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals“ |
| `umwandlung239` | § 239 Abs 1 | „durch Beschluß der Hauptversammlung“ |
| `beschluss239` | § 239 Abs 2 SatZ  1 | „drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals“ |
| `fehlendeFestsetzungen239` | § 239 Abs 3 | „die Firma und die weiteren“ |
| `nennbetragZustimmung239` | § 239 Abs 4 SatZ  2 | „jeder Aktionär zustimmen, der durch sie gehindert wird“ |
| `fehlendeAnmeldung240` | § 240 Abs 1 SatZ  1 | „die Geschäftsführer und die Gesellschafter“ |
| `unbekannterAktionaer240` | § 240 Abs 1 SatZ  2 | „unter Bezeichnung der Aktienurkunde“ |
| `bilanzBeigefuegt240` | § 240 Abs 2 SatZ  1 | „ist die Bilanz beizufügen“ |
| `bilanzRechtzeitig240` | § 240 Abs 2 SatZ  2 | „§ 220 Abs. 3 gilt sinngemäß“ |
| `veroeffentlichungPasst240` | § 240 Abs 3 | „innerhalb der letzten sechs Monate vor der Anmeldung oder unter Hinweis auf den gefassten Umwandlungsbeschluss“ |
| `angebotsunterlage240` | § 240 Abs 3 | „im Inland börsenotiert“, „erst zur Eintragung angemeldet werden“ |
| `wirkung241` | § 241  SatZ  1 | „Von der Eintragung der Umwandlung an“ |
| `aufsichtsratBleibt241` | § 241  SatZ  3 | „wenn die Hauptversammlung nichts anderes beschließt“ |
| `umtausch242` | § 242  | „bei Zusammenlegung von Aktien § 179“ |
| `sicherheit243` | § 243  SatZ  1 | „binnen sechs Monaten nach der Eintragung“, „soweit sie nicht Befriedigung verlangen können“ |
| `anspruch244` | § 244 Abs 1 | „Widerspruch zur Niederschrift“ |
| `bericht244` | § 244 Abs 2 | „schriftlichen Bericht“ |
| `pruefungNoetig244` | § 244 Abs 3 SatZ  1 | „durch einen sachverständigen Prüfer zu prüfen“ |
| `umwandlungAG245` | § 245 Abs 1 | „durch Beschluß der Generalversammlung“ |
| `mehrheit245` | § 245 Abs 2 SatZ  1 | „über Abänderungen des Gesellschaftsvertrags“ |
| `sonderrechtZustimmung245` | § 245 Abs 2 SatZ  2 | „sinngemäß anzuwenden“ |
| `zustimmungsrechtZustimmung245` | § 245 Abs 2 SatZ  2 | „§ 99 über besondere Zustimmungserfordernisse“ |
| `nebenpflichtZustimmung245` | § 245 Abs 2 SatZ  3 | „nicht aufrechterhalten werden“, „zu seiner Wirksamkeit der Zustimmung“ |
| `fehlendeFestsetzungen245` | § 245 Abs 3 | „die Art der Zusammensetzung des Vorstands und des Aufsichtsrats“ |
| `ersterAufsichtsrat246` | § 246 Abs 2 SatZ  1 | „bedarf notarieller Beurkundung“ |
| `bestaetigungMoeglich246` | § 246 Abs 2 SatZ  2 | „schon für die Gesellschaft mit beschränkter Haftung bestand“ |
| `bilanzRechtzeitig246` | § 246 Abs 3 | „§ 220 Abs. 3 gilt sinngemäß“ |
| `vorschrift247` | § 247 Abs 1 | „die §§ 19, 20, 24 bis 27, §§ 31, 39 bis 47“ |
| `gruender247` | § 247 Abs 1 | „die für die Umwandlung gestimmt haben“ |
| `fehlendeBerichtsangaben247` | § 247 Abs 2 | „der Geschäftsverlauf und die Lage“ |
| `prueferNoetig247` | § 247 Abs 3 SatZ  1 | „in jedem Fall“ |
| `pruefpunkte247` | § 247 Abs 3 SatZ  2 | „namentlich darauf zu erstrecken“ |
| `inNachgruendungsfrist247` | § 247 Abs 4 | „von der Eintragung der Umwandlung“ |
| `vorstandAngemeldet248` | § 248 Abs 1 SatZ  1 | „Zugleich mit dem Umwandlungsbeschluß“ |
| `fehlendeBeilagen248` | § 248 Abs 1 SatZ  2 | „Ausfertigung oder öffentlich beglaubigte Abschrift“ |
| `wirkung250` | § 250  SatZ  1 | „als Aktiengesellschaft weiter“ |
| `bilanzUnverzueglich251` | § 251  | „Unverzüglich nach der Eintragung“ |
| `umtausch252` | § 252  | „einer Genehmigung des Gerichts bedarf es nicht“ |
| `anspruch253` | § 253  SatZ  1 | „gegen Hingabe seiner Aktien“ |
| `pruefberichtUebersandt253` | § 253  SatZ  2 | „den Gesellschaftern zu übersenden“ |
| `beschlussRechtzeitig253` | § 253  SatZ  3 | „mindestens ein Zeitraum von 14 Tagen“ |
| `anmeldepflicht254` | § 254 Abs 1 | „wenn sie eine inländische Zweigniederlassung hat“ |
| `bestellpflicht254` | § 254 Abs 2 SatZ  1 | „mindestens eine Person zu bestellen“ |
| `beschraenkung254` | § 254 Abs 2 SatZ  1 | „ist Dritten gegenüber unwirksam“ |
| `zeichnung254` | § 254 Abs 3 | „so hat auch dieser“ |
| `satzungBeigefuegt254` | § 254 Abs 4 SatZ  3 | „in öffentlich beglaubigter Abschrift“ |
| `fehlendeVertreterangaben254` | § 254 Abs 5 SatZ  2 | „das Geburtsdatum“ |
| `anmeldepflichtAbs6_254` | § 254 Abs 6 SatZ  1 | „Insolvenz- oder ähnlichen Verfahrens“ |
| `verweis148_254` | § 254 Abs 6 SatZ  2 | „soweit nicht das ausländische Recht Abweichungen notwendig macht“ |
| `anmeldebefugt254` | § 254 Abs 7 SatZ  1 | „neben dem Vorstand auch der ständige Vertreter“ |

Die Hilfsfunktion `nachStichtag234` rechnet § 262 Abs 13 („nach dem 15. Dezember 2007“).

## Schnittstellen

* **§§ 220 bis 233 (Pakete 7a, 7b), nur Verweislisten, nichts importiert:**
  * § 234a: für die übertragende AG §§ 220 ff, für die übernehmende GmbH nach § 96 Abs 2 GmbHG und § 240 (`verweisung234a`, `GmbHG.Verschmelzung96.verweisung96`).
  * § 234b Abs 5 Satz 3: §§ 225d bis 225m ohne § 225e Abs 3 Satz 2 und § 225j Abs 2 (`verfahrensverweis234b`).
  * § 235: § 220 Abs 2 und 3, §§ 220a bis 221a, § 222, § 225 Abs 1 Satz 2 und Abs 2 Satz 1 und 2, § 225a Abs 1 Satz 2, §§ 225b bis 228, § 230, § 232; ohne § 225e Abs 3 Satz 2 (`verweisung235`).
  * § 236 Abs 2: §§ 220 bis 222, § 225 Abs 1, Abs 2 Satz 1 und 2, Abs 3, § 225a Abs 1 und Abs 3 Z 1, 2 und 4, §§ 225b bis 230 ohne § 225e Abs 3 Satz 2, § 232 (`verweisung236`, `wirkung236`).
* **GmbHG:** `Verschmelzung96` (Verweis, Sicherheit, Sonderrechte, 14 Tage), `Vertragsaenderung49` (Mehrheit), `AuslaendischeGesellschaften107` (§ 254 ist in Abs 2 wortgleich; `bestellpflicht254_wie_107`).
* **AktG:** `Kapitalerhoehung149` (Mehrheit nach Kapital), `Nachgruendung45`, `PruefungAnmeldung`, `Kapitalbindung52`, `GruenderFirma.seit`.
* **UGB:** `FirmenbuchFuehrung.alsBekanntGemacht` (§ 10).
* **ÜbG, BörseG:** nur als Tatbestandseingaben (Angebotsunterlage, Börsennotierung).
* **`AktG/Grundzuege`:** keine Überschneidung.

## Nicht modelliert

* p234b/abs3/satz4: Kostentragung durch den Erwerber; reine Zuweisung ohne Voraussetzung.
* p235/abs2/satz2: Inhalt des Übertragungsvertrags nach § 220 Abs 2 mit dem Entgelt statt der Aktien; gerechnet wird nur der Verweis (`verweisung235`), der Inhalt selbst beim Verschmelzungsvertrag.
* p235/abs3/satz2: Anmeldepflicht des Vorstands beim Gericht des Sitzes; Ordnungsvorschrift ohne Rechtsfolge.
* p235/abs4/satz3: Ersetzung der übernehmenden Gesellschaft durch die Gebietskörperschaft; reine Textanpassung.
* p236/abs2/satz3: Ersetzung der Hauptversammlung durch das oberste Organ; reine Textanpassung.
* p236/abs2/satz4: Ersetzung des Umtauschverhältnisses durch das Entgelt; reine Textanpassung.
* p236/abs5: Einreichung des Aufsichtsbescheids; Pflicht ohne Voraussetzung und ohne genannte Rechtsfolge.
* p239/abs4/satz1: Gestattung, den Nennbetrag abweichend festzusetzen; die Folge (Zustimmung) rechnet `nennbetragZustimmung239`.
* p243/t1/satz2: Hinweis in der Veröffentlichung; Ordnungspflicht ohne genannte Rechtsfolge.
* p244/abs3/satz2: Vorlage des Prüfungsberichts an die Hauptversammlung; Ordnungspflicht ohne genannte Rechtsfolge.
* p246/abs1: Namentliche Anführung der Zustimmenden in der Niederschrift; die Folge für Gründerstellung rechnet § 247 Abs 1.
* p246/abs3: Aufstellung der Bilanz durch die Geschäftsführer mit Verweis auf § 220 Abs 3; die Frist rechnet `bilanzRechtzeitig246`.
* p249/t1: Inhalt der Veröffentlichung der Eintragung; Aufzählung ohne eigene Rechtsfolge, der Verweis auf § 33 Abs 2 gilt sinngemäß.
* p253/t1/satz2: Verweis auf § 244 Abs 2 und 3 und § 234b; gerechnet in den Modulen zu § 244 und § 234b, hier nur die Übersendung des Prüfungsberichts (`pruefberichtUebersandt253`).
* p254/abs4/satz1: Verweis auf § 12 Abs 2 UGB für die Anmeldung; die Firmenbuchführung steht in den Modulen zum UGB.
* p254/abs4/satz2: Aufnahme der Festsetzungen nach § 10 Abs 4, §§ 17 und 18 zweiter Satz; Verweis ohne eigene Voraussetzung.
* p254/abs5/satz1: Eintragung der Angaben nach § 12 Abs 3 UGB, § 32 und §§ 3, 5 FBG; Aufzählung durch Verweis.
* p254/abs7/satz2: Verweis auf § 12 Abs 4 UGB.
* p254/abs8: Abwicklung der Geschäfte der Zweigniederlassung sinngemäß wie bei Aktiengesellschaften; Verweis ohne eigene Voraussetzung.
* Vorfassungen: gelesen, nicht gerechnet. Die Module antworten vor dem maßgebenden Tag mit `none`. Die Vorfassungen der §§ 248 bis 252 wurden nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz, je Paragraph „AktG §N“ (Rechtssätze): § 234a 0, § 234b 2, § 235 2, § 236 1, § 237 3, § 238 3, § 239 4, § 240 1, § 241 4, § 242 0, § 243 0, § 244 1, §§ 245 bis 248 0, § 249 2, §§ 250 bis 252 0, § 253 1, § 254 0.
Suchworte (Rechtssätze / Entscheidungstexte): „Barabfindung Umwandlung“ 2/38, „Angemessenheit der Barabfindung“ 3/38, „Widerspruch zur Niederschrift Barabfindung“ 2/9, „Übertragung des ganzen Gesellschaftsvermögens“ 0/2, „Holzmüller“ 2/12, „Gewinnabführungsvertrag“ 0/10, „Betriebspachtvertrag Hauptversammlung“ 0/0, „formwechselnde Umwandlung“ 3/11, „Zweigniederlassung ausländische Gesellschaft ständiger Vertreter“ 0/6.
Tragende Entscheidungen im Volltext gelesen (6Ob83/13v, 6Ob38/18h, 6Ob232/24x). 8Ob114/26m, 8Ob81/25g (deutsche Verträge), 6Ob178/22b, 6Ob73/24i nicht einschlägig und nicht verwendet. RS0038773 (§ 253, frühere Fassung, Verstaatlichungsrecht) und RS0049487, RS0049499 (§ 249, Verschmelzung) nicht gerechnet. VwGH und VfGH nicht abgefragt.

## Mutation

`tools/mutiere.py` über alle sechs Module, `-j 1`. Ein erster Lauf zeigte fehlende Grenztests an den Stichtagen, in den Verweislisten und bei der Satzungsmehrheit; sie sind ergänzt. Stand danach:

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| `VerschmelzungGmbH234a` | 114 | 81 | 80 | 1 |
| `Vermoegensuebertragung235` | 93 | 77 | 74 | 3 |
| `Gewinngemeinschaft238` | 21 | 15 | 15 | 0 |
| `UmwandlungGmbH239` | 125 | 106 | 105 | 1 |
| `UmwandlungAG245` | 87 | 74 | 71 | 3 |
| `Zweigniederlassung254` | 37 | 26 | 26 | 0 |

Nach diesem Lauf kamen noch Tests für `bilanzRechtzeitig246` (vertauschte Daten), `eintragbar236` und `erfasst237` (Vortag) dazu; die Tabelle zeigt den gemessenen Stand davor. Die Mutation wurde danach nicht wiederholt.

Überlebende:

* `k26` in drei Modulen: der Feiertagskalender der Beispiele; die Tests liegen auf Tagen, an denen er nichts ändert.
* `beschluss236`: `≤` gegen `<` in der Prüfung der Satzungsmehrheit; der Unterschied ist nur eine Satzung mit genau drei Vierteln, das gleich dem Gesetz ist (gleichwertig).
* `prueferNoetig247`: vertauschte Argumente an `gruendungsprueferNoetig25`; die Funktion behandelt beide gleich (gleichwertig).
* Zwei Stichtage (`eintragbar236`, `erfasst237`) in `Vermoegensuebertragung235`: die fehlenden Tests sind nachgetragen.

## Geänderte Ergebnisse und Signaturen

Keine. Es wurden keine bestehenden Funktionen geändert; in `Fragen/Gesellschaften` kamen zwei Sätze und zwei Importe dazu.

## Nicht geprüft

* Kein Gate und kein Vollbau (Auftrag); gebaut wurden die sechs Module und `Fragen/Gesellschaften` mit `--wfail`.
* Der Link-Check der Webseite läuft erst im Gate.
* Die Listen in § 236 (`verweisung236`) sind nicht gegen die Module der Pakete 7a und 7b abgeglichen.
