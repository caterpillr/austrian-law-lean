# AktG Paket 7a: §§ 209 bis 225b (Abwicklung, Nichtigkeit, Verschmelzung bis zur Eintragung)

## Umfang

23 Bestimmungen (§§ 209 bis 225b), 159 Stellen, alle zugeordnet (`tools/stellen.py --streng` über die geänderten Module: 116 von 116 Absätzen, 226 von 226 Sätzen, 0 Fehler, 0 Warnungen).
§§ 225c bis 234 sind Paket 7b.

Module: `AktG.Abwickler209` (§§ 209 bis 211), `AktG.Verteilung212` (§§ 212 bis 214), `AktG.Fortsetzung215` (§ 215), `AktG.Nichtigkeit216` (§§ 216 bis 218),
`AktG.Verschmelzung219` (§§ 219 bis 220c), `AktG.HauptversammlungVerschmelzung221` (§§ 221 bis 222), `AktG.VerschmelzungEintragung223` (§§ 223 bis 225b).
Drei Fragen in `Fragen.Gesellschaften`. Stand in `stand/AktG-10002070.json`, nur über die Werkzeuge.

## Lesarten

* § 209: Auch die Abwickler sind Vertreter; das Wettbewerbsverbot des § 79 gilt für sie nicht.
* § 210: Passivvertretung durch einen; Einzelbefugnis durch Satzung oder Bestellung, durch den Aufsichtsrat nur mit Ermächtigung. Die Prokura erlischt und gilt als Handlungsvollmacht (anders als bei der GmbH, deren §§ 89 bis 95 sie nicht nennen).
* § 212: Bei ungleichen Einlagen zuerst Rückzahlung, dann Überschuss nach Anteilen; bei Verlust nach Anteilen, Ausstehendes nur soweit nötig; die Summe überschreitet das Vermögen nie (Rundungsrest ausgewiesen).
* § 213: Ein Jahr seit der dritten Veröffentlichung, „verstrichen“: erst am Tag nach dem Jahrestag (GmbH: drei Monate, eine Veröffentlichung). Ist der Jahrestag frei, sind die Tage danach bis zum nächsten Werktag `offen`, gleich wie in `GmbHG.Liquidation89`.
* § 215: Fortsetzung nur bei Zeitablauf oder Hauptversammlungsbeschluss (Abs 1) und bei den zwei Insolvenzfällen (Abs 2); Verteilung nicht begonnen; wirksam erst mit Eintragung. Insolvenzverfahren, die bis 30. Juni 2010 eröffnet wurden, werden nicht gerechnet (§ 262 Abs 21 Satz 2).
* § 211: Die Vorschriften für den Jahresabschluss aus Abs 2 Satz 2 werden für vor 2016 begonnene Geschäftsjahre nicht beantwortet (§ 262 Abs 34). Die §§ 96 und 104 rechnen über `AktG.JahresabschlussFeststellung` (Prüfungsfrist und Termin der Hauptversammlung, ab 19. Februar 2026); Tagesordnung und Feststellung (§ 104 Abs 2 und 3) nicht.
* §§ 216, 217: Gründe abschließend; Grundkapital nicht heilbar, deshalb keine Aufforderung nötig; tatsächlich verfolgter verbotener Gegenstand `offen`; endet die Abhilfefrist erst nach dem Jahr, ist die spätere Klage `offen`, als Lesart ohne zeitliches Ende. Eine Behebung vor der Klage zählt nur beim heilbaren Mangel.
* § 220 Abs 2 Z 3: ohne Aktien Gründe statt Umtauschverhältnis, Zuzahlungen und Einzelheiten (auch Z 4 entfällt); bei teilweiser Gewährung stehen Gründe neben Umtauschverhältnis und Einzelheiten.
* § 220 Abs 3: neun Monate vom Stichtag vorwärts gerechnet; die Rückrechnung von der Anmeldung wäre die andere Lesart (Wortlautfrage im Modulkopf).
* § 220a Satz 3, § 220c Satz 1, § 221a Abs 6 Satz 2: § 118 Abs 3 über `AktG.AblaufStimmrecht.auskunft118`.
* § 221 Abs 2: Neben drei Vierteln des Kapitals die einfache Stimmenmehrheit (§ 121 Abs 2) als Eingabe. § 231 (vereinfachte Verschmelzung) ist Vorbehalt, nicht gerechnet.
* § 225 Abs 2: Nur eine binnen des Monats erhobene Klage hindert die Erklärung.
* § 221a Abs 1: Einreichung und Hinweis je mindestens einen Monat vorher; Rückrechnung wie im Repository (`Fristfunktion.rueckwaerts`).
* § 223 Abs 1 Satz 2: „In diesem Fall“ ist die Erhöhung auf Grund der Ermächtigung nach § 169.
* § 224 Abs 2: Die Einschränkung „es sei denn“ gilt nur für Z 1.
* § 225a Abs 2: Auf die Anzeige des Treuhänders kommt es an, wenn Aktienurkunden oder Zuzahlungen zu gewähren sind.
* Jede Funktion antwortet nur für die gelesene Fassung, davor `none`.

## Wortvergleich je Funktion

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `neuesGeschaeft209`, `verstossAbwickler209` | § 209 | „neue Geschäfte“, „Geschäfte für eigene Rechnung“ |
| `wirksamVertreten210`, `wirksamMitErmaechtigung210`, `passivvertretung210`, `zeichnungFormgerecht210`, `unwirksamGegenDritte210`, `prokura210` | § 210 | „gemeinschaftlich“, „Ermächtigung“, „Prokura“, „Handlungsvollmacht“ |
| `aufstellung211`, `ersterSchluss211`, `beschlussGegenstand211`, `ugbVorschrift211`, `pruefungsfristEnde211`, `hauptversammlungRechtzeitig211`, `pruefung211` | § 211 | „Eröffnungsbilanz“, „Jahresabschluß“, „fünf vom Hundert“, „350 000 Euro“, „wichtigen Grund“ |
| `verteilung212` | § 212 | „Verhältnis der Aktiennennbeträge“, „Einlagen nicht auf alle Aktien im gleichen Verhältnis“ |
| `jahresEnde213`, `jahrVerstrichen213`, `verteilungZulaessig213`, `hinterlegung213` | § 213 | „ein Jahr verstrichen“, „dritten“, „Sicherheit geleistet“, „hinterlegen“ |
| `schlussAnmeldung214`, `loeschung214`, `aufbewahrung214`, `einsicht214`, `nachtragsabwicklung214` | § 214 | „Schlußrechnung“, „sieben Jahre“, „wichtigem Grunde“ |
| `fortsetzbar215`, `mehrheitErreicht215`, `fortsetzungsBeschluss215`, `maengelAnmeldung215`, `wirkung215` | § 215 | „noch nicht mit der Verteilung“, „drei Viertel“, „erst mit der Eintragung“ |
| `liegtVor216`, `klagegrund216`, `klaegerBefugt216` | § 216 Abs 1 | „jeder Aktionär“, „keine Bestimmung“, „rechts- oder sittenwidrig“, „andere Gründe“ |
| `heilbar217`, `geheilt217` | § 217 | „Bestimmungen über die Firma … oder den Gegenstand“, „geheilt werden“ |
| `abhilfeEnde216`, `klagefristEnde216`, `klage216` | § 216 Abs 2 und 3 | „binnen drei Monaten“, „innerhalb eines Jahres“ |
| `amtsloeschungTrotzAblauf216` | § 216 Abs 3 Satz 2 | „durch den Zeitablauf“ |
| `verweis216`, `einreichung216`, `eintragung216` | § 216 Abs 4 | „sinngemäß“, „Abschrift der Klage“, „Nichtigkeit einzutragen“ |
| `abwicklung218`, `nichtigkeitBeruehrt218`, `einlagenZuLeisten218` | § 218 | „Abwicklung“, „nicht berührt“, „nötig ist“ |
| `verschmelzbar219`, `abwicklungAusgeschlossen219` | § 219 | „unter Ausschluß der Abwicklung“, „Aufnahme“, „Neugründung“ |
| `vertragsgrundlage220`, `erforderlich220`, `fehlend220` | § 220 Abs 1 und 2 | „Verschmelzungsvertrag“, „schriftlichen Entwurf“, „mindestens folgenden Inhalt“ |
| `schlussbilanzPflichtig220`, `schlussbilanzRegel220`, `schlussbilanzFrist220` | § 220 Abs 3 | „Jede übertragende Gesellschaft“, „nicht veröffentlicht“, „höchstens neun Monate“ |
| `berichtspunkte220a`, `bericht220a` | § 220a | „ausführlichen schriftlichen Bericht“, „rechtlich und wirtschaftlich“ |
| `angabeBericht220` | § 220a Satz 3, § 220c Satz 1 | „§ 118 Abs. 3 ist sinngemäß anzuwenden“ |
| `pruefung220b`, `bestellungZulaessig220b`, `verhaeltnis220b`, `verweis220b` | § 220b Abs 1 bis 3 | „Aufsichtsrat bestellt“, „gemeinsamen Antrag“, „gegenüber allen“, „Aktionären“ |
| `pruefungsberichtAngaben220b`, `pruefungsberichtForm220b`, `gemeinsamerBericht220b`, `vorlage220b`, `aktionaersfassung220b` | § 220b Abs 4 und 5 | „angemessen“, „Methoden“, „Gewichtung“, „vorzulegen“, „Geheimhaltungsinteresse“ |
| `aufsichtsratPrueft220c` | § 220c | „Betragsgrenze“, „Buchwert“, „entfallen“ |
| `wirksam221`, `beschluss221`, `beschlussMitGattungen221`, `niederschrift221` | § 221 | „nur wirksam, wenn“, „drei Viertel des … vertretenen Grundkapitals“, „jeder Gattung“ |
| `einMonatVorher221a`, `bekanntmachung221a`, `bereitstellung221a` | § 221a Abs 1, 1a und 2 | „mindestens einen Monat“, „Ediktsdatei“ |
| `stichtagZwischenbilanz221a`, `zwischenbilanzNoetig221a`, `unterlagen221a` | § 221a Abs 2 und 4 | „mehr als sechs Monate“, „ersten Tag des dritten Monats“, „Halbjahresfinanzbericht“ |
| `inDerVersammlung221a`, `unterrichtung221a`, `vorstaendeUnterrichten221a`, `auskunft221a` | § 221a Abs 5 und 6 | „mündlich zu erläutern“, „wesentliche Veränderung“, „auf Verlangen“ |
| `form222` | § 222 | „notariellen Beurkundung“ |
| `ausgeschlossen223`, `pruefung223`, `prueferDarfVerschmelzungsprueferSein223` | § 223 | „nicht anzuwenden“, „Prüfung … stattzufinden“, „gleichzeitig Verschmelzungsprüfer“ |
| `ohneAktienGewaehrung224`, `absehenDuerfen224`, `zurAbfindung224`, `zuzahlungZulaessig224`, `eintragungDownstream224` | § 224 | „darf keine Aktien gewähren, soweit“, „gleichen Verhältnis“, „es sei denn“, „verzichten“, „zehn vom Hundert“ |
| `beilagen225`, `beilagenForm225`, `anmeldestelle225` | § 225 Abs 1 | „Urschrift, Ausfertigung oder beglaubigter Abschrift“, „es sei denn“ |
| `klagemonatEnde225`, `erklaerungMoeglich225`, `vorgehenNach19FBG225`, `weitereErklaerung225` | § 225 Abs 2 | „innerhalb eines Monats“, „notariell beurkundete Erklärung“, „§ 19 FBG“ |
| `anmeldbar225Abs2a`, `gerichtsakte225` | § 225 Abs 2a und 3 | „letzten sechs Monate“, „Angebotsunterlage“, „Beendigung seiner Zuständigkeit“ |
| `gleichzeitigeEintragungen225a`, `eintragbarTreuhaender225a` | § 225a Abs 1 und 2 | „gleichzeitig“, „erst eingetragen werden, wenn“ |
| `wirkung225a`, `billigkeit225a`, `besondereLoeschung225a`, `wirdAktionaer225a`, `formmangelGeheilt225a`, `umtausch225a` | § 225a Abs 3 und 4 | „einschließlich der Schulden“, „nach Billigkeit“, „erlischt“, „geheilt“, „Genehmigung des Gerichts“ |
| `anfechtungsgrund225b` | § 225b | „nicht darauf gestützt werden“ |

## Geänderte Ergebnisse

* `GmbHG/Liquidation89` `ugbVorschrift91` (§ 211 Abs 2 Satz 2 AktG über § 91 Abs 1 GmbHG): Vorher gaben die Vorschriften des Abs 2 Satz 2 für den Lagebericht „nicht geregelt“. Nachher gelten sie (`besteht`): Der Satz nennt Jahresabschluss und Lagebericht.
* `GmbHG/Verschmelzung96` `zwischenbilanzNoetig97` (§ 221a Abs 2 Z 3 AktG über § 97 Abs 1 GmbHG): Vorher wurde vom Ende des Geschäftsjahrs sechs Monate vorwärts gerechnet, bei Ende 28. Februar und Vertrag am 31. August war eine Zwischenbilanz nötig. Nachher wird vom Abschluss zurückgerechnet (OGH RS0116195), es ist keine nötig. Mit `CORRECTIONS.md`.

Signaturen auf `main` veröffentlichter Funktionen sind nicht geändert; innerhalb des Pakets haben sich nach dem Review Signaturen geändert (Abschnitt „Erledigung“ im Review).

## Schnittstellen

* Pakete 1 bis 3: `VorstandVertretung`, `VorstandPflichten` (`verstoss79`), `ErwerbFinanzierung` (`giltAb`).
* Seit dem Review importiert: `AblaufStimmrecht` (`auskunft118`), `JahresabschlussFeststellung` (§§ 96, 104), `Grundzuege` (`einfacheMehrheit`).
* Pakete 4 bis 6 (sonst nur gelesen): §§ 102 ff, 108 (Versammlung), §§ 149 bis 155, 169, 170 (§ 223), §§ 197, 198, 201 (§ 216 Abs 4), §§ 203 bis 208 (Abwicklung).
* Folgearbeit: Die Kapitalmehrheit rechnen `Kapitalerhoehung149`, `GenehmigtesKapital169`, `Grundzuege` und `UmgrStG.beschlussAG` je für sich; sie zusammenzulegen war nicht Teil des Pakets.
* GmbHG: `Liquidation89`, `Aufloesung84`-Nachbarschaft, `Verschmelzung96` (Arten, Schlussbilanzfrist, Zustimmung, Form, Wirkungen, Down Stream, Zwischenbilanz). UmgrStG: `beschlussAG`, `gattungenBeschluss`, `spaetesteAnmeldung`.
* UGB (§§ 268 ff), BörseG 2018, ÜbG, FBG nur genannt.

## Nicht modelliert

Im jeweiligen Modulkopf mit Grund; vor allem die Aufstellungs- und Bewertungsvorschriften für die Zwischenbilanz (§ 221a Abs 3), § 104 Abs 2 und 3 in der Abwicklung, § 231, § 270 Abs 5 UGB, §§ 25 bis 27, 42, 44, § 67 und § 179 im Einzelnen, die Verordnungsermächtigung und die Registerangaben der Eintragung.

## Rechtsprechung

Gesucht am 24. und 25. Dezember 2026, Justiz, Rechtssätze je Norm (§§ 209 bis 225b) und nach Themen (auch in Entscheidungstexten); Trefferzahlen und gelesene Dokumente im Modulkopf. VwGH und VfGH: im Review nachgeholt (§§ 212 und 214 ohne Treffer; § 215 eine Entscheidung VfGH B337/63; neun Treffer zu § 219 und zehn zu § 225a beim VwGH, davon 2012/16/0042, 2013/16/0188, Ro 2021/13/0015 und Ro 2023/13/0016 gelesen); keine ändert ein Ergebnis. Die Entscheidungstexte 6Ob178/14s und 6Ob253/16y nur in Auszügen gelesen. Die 18 Treffer zu § 219 sind nicht im Volltext gelesen.

## Mutationstest

`tools/mutiere.py` über die sieben Module nach den Fixes aus dem Review: 583 gültige Mutanten, im ersten Lauf 552 getötet und 31 überlebt. Sechs Überlebende haben ergänzte Grenzbeispiele getötet (Fassungsgrenzen in § 215 und § 221a,
Gleichstand von zustimmendem und vertretenem Kapital in § 221, Ermächtigung ohne Handelnde in § 210). Nachlauf über die betroffenen Funktionen außer `auskunft221a`: außer vertauschten Operanden nichts überlebt. Die ergänzte Grenze von
`auskunft221a` ist gebaut, nicht neu mutiert.

Verbleibende 25 Überlebende:

* 16 vertauschen die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig).
* 6 in `angabeBericht220` und `auskunft221a` ändern Argumente von `auskunft118`, die bei diesem Thema und ohne Netzangabe nichts bewirken (gleichwertig).
* 1 in `verteilung212` (`≤` statt `<`): Bei Gleichheit geben beide Rechnungen dasselbe.
* 2 in `abhilfeUeberJahr216` (früheste statt späteste Schranke eines Fristendes): wirken nur, wenn ein Fristende selbst offen ist (Karfreitag); dafür gibt es keinen Beispielsatz.

Die geänderten GmbHG-Module sind nicht mutiert; ihre Grenzfälle stehen in `ugbVorschrift91_beispiele` und `unterlagen97_beispiele`.

## Nicht geprüft

* Kein Gate, kein Vollbau, kein Link-Check (nach Auftrag, das Gate macht ihn). Gebaut mit `--wfail`: die neuen Module, die geänderten GmbHG-Module, ihre direkten Importeure und `Fragen.Gesellschaften`. Nach den Fixes: die sieben Module, die zwei GmbHG-Module und `Fragen.Gesellschaften`.
* Vorfassungen der §§ 209 bis 225b werden nicht gerechnet; die Fragen sind nicht in der fertigen Webseite angesehen.

## Gate

Volles Gate am 25. Dezember 2026 auf `544545fa0`: alle Spalten 0, Negativkontrollen nicht gelaufen (neg=-).
