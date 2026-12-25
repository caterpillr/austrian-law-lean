# Paketbericht: AktG Paket 8b, §§ 258 bis Art. 8 § 1

Datum: 25. Dezember 2026. Zweig `aktg-8b`.

## Umfang

11 Bestimmungen (§§ 258, 259, 260, 262, 266, 268, 271, 273, Anl. 1, Art. 8, Art. 8 § 1).

| Modul | Inhalt |
|---|---|
| `AktG/Zwangsstrafen258` | § 258, § 271 Satz 2 |
| `AktG/VerkehrsunternehmenBauvereinigungen259` | §§ 259, 260, Anl. 1 |
| `AktG/Inkrafttreten262` | § 262 |
| `AktG/Bestandsschutz266` | §§ 266, 268, 271 Satz 1, 273, Art. 8 |

Dazu eine Frage in `Fragen/Gesellschaften` (Zwangsstrafe gegen den Vorstand) und `@key`-Zeilen zu § 262 an Funktionen anderer Module, die die
Übergangsregel schon rechnen (`Abstimmungsergebnis128`, `Aktienbuch61`, `AufsichtsratWahl`, `EinberufungFristen`, `Satzungsaenderung145`,
`VorstandBezuege`, `VorstandPflichten`).

## Lesarten

* § 258: Verschulden und Möglichkeit sind nach der Rechtsprechung zu § 24 FBG erforderlich (RS0123571, 6Ob33/08h), der Text nennt sie nicht.
* § 262 Abs 34 Satz 3 geht für Verstöße dem Satz 1 (Geschäftsjahre ab 2016) vor; die Fassung 2019 des § 258 (Abs 41 Satz 7) wird nach dem Tag des
  Verstoßes gewählt, weil es dazu keine Anwendungsregel gibt. Vom 1. August 2009 bis 1. Jänner 2011 gilt die Fassung 2009 (Abs 15 Satz 1, `NOR40109417`); Liste und
  Personen antworten, die Rechtsfolgen nicht (diese Fassung verweist auf § 283 UGB statt auf § 24 FBG). Davor keine Antwort.
* § 259 Abs 2 Satz 4: Ob auch hier ein Hauptbetrieb nötig ist, bleibt `offen`. § 259 Abs 3 Satz 1: ‚die im Abs. 1 genannten‘ ohne Hauptbetrieb `offen`.
* § 260: Paragraphen mit Buchstaben zählen zu ihrer Nummer.
* § 262: Grenztage, die der Wortlaut keinem Zeitraum zuordnet (‚nach diesem Zeitpunkt‘, ‚vor diesem Zeitpunkt‘), sind `offen`. Fristen an freien
  Tagen vor 2014 über `WGG.UebergangBestand.fristBis` (1966, 1. Jänner 2013). Befristete Erlaubnisse antworten erst ab dem Inkrafttreten ihrer
  Novelle (vorher ‚nicht geregelt‘). § 92 Abs 4a: Abs 10 Satz 3 und 4 endet, sobald Abs 14 Satz 2 die Regel ersetzt (Geschäftsjahre ab 2009).
* § 262 Abs 24: Maßgeblich ist der Tag der Bereitstellung oder des Verzichts, nicht der Tag der Frage.
* § 262 Abs 38 und 48: eine Funktion nennt die anzuwendende Fassung (keine, 2017, 2026); die Rückausnahme des Abs 48 Satz 3 (Nachrücken an das
  Ausscheiden eines bestimmten Mitglieds geknüpft) ist gerechnet.

## Wortvergleich

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `anzuhalten258` | § 258 Abs 1 Satz 1 | „Die Vorstandsmitglieder oder die Abwickler, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen“ |
| `genannt258` | § 258 Abs 1 Satz 1 (je Fassung) | „zur Befolgung der §§ …“ |
| `betrag258`, `weitereStrafe258`, `veroeffentlichung258`, `ersteStrafe258`, `vollstreckung258` | § 258 Abs 1, § 24 Abs 2 bis 5 FBG | „Zwangsstrafen bis zu 3 600 Euro“, „§ 24 Abs. 2 bis 5 FBG ist anzuwenden“ |
| `erzwungen258` | § 258 Abs 2 | „werden nicht erzwungen“ |
| `ordnungsstrafenRegel271` | § 271 Satz 2 (nur für Zwangsstrafen nach § 258) | „gelten sinngemäß für die Zwangsstrafen“ |
| `fassung258` | § 262 Abs 22, 32 Satz 3, 34 Satz 3, 41 Satz 7 | „gesetzt werden oder fortdauern“, „sich … ereignen“ |
| `ugb222bis243_259`, `ugb201bis211_259` | § 259 Abs 1 | „wenn diese Geschäftszweige den Hauptbetrieb darstellen“, „insoweit, als nicht … Formblätter festlegt“ |
| `pruefungErsetzt259`, `ersetzungMoeglich259` | § 259 Abs 2 Satz 1, 2, 4 | „setzt voraus“, „jeweils zugestimmt“ |
| `pruefungNach259` | § 259 Abs 2 Satz 3 | „nach Maßgabe der §§ 269, 272, 273 und 274 UGB“ |
| `teilnahmeAufsicht259`, `ueberwachung259`, `eisbg13Gilt259` | § 259 Abs 3 | „können … teilnehmen“, „überwachen die Einhaltung“, „gilt § 13“ |
| `bauvereinigungRegel260`, `ugbFuerBauvereinigung260` | § 260 | „gelten … sinngemäß“, „gelten nicht“ |
| `beteiligungImZweifel259` | Anl. 1 Z 8 Satz 2 | „den vierten Teil des Grundkapitals … erreichen, gelten im Zweifel als Beteiligung“ |
| `angabenAnlage259` | Anl. 1, Posten beider Formblätter | „jeder Gattung … gesondert anzugeben“, „Nennbetrag“, „dinglich gesichert“, „davon auf fremdem Grund“, „Aufwand für Eigenleistung“ |
| `inKraft262`, `nochInKraft262` | § 262 (alle Inkrafttretens- und Außerkrafttretenssätze) | „treten mit … in Kraft“, „mit Ablauf des …“ |
| `stichtag262`, `anwendbarNach262` | Abs 6, 7, 10 Satz 5, 13, 14, 21, 24, 25, 36, 37, 41 Satz 5, 46, 49 | Stichtag und Bezugspunkt wie im Satz (‚nach dem …‘, ‚vor dem …‘, ‚bis …‘, ‚erstmals‘) |
| übrige Funktionen in `Inkrafttreten262` | Abs 2, 10 Satz 1 bis 4, 14 Satz 2, 18, 19, 20, 26, 27, 29, 38, 48 | je Satz; `vorschlagNachBoersenverlust262_27` übernimmt ‚sinngemäß‘ die Voraussetzungen |
| `sitzBestand266` | § 266 | „kann beibehalten werden, auch wenn er … nicht entspricht“ |
| `aufsichtsratGroesse268` | § 268 | „insoweit sie … berechtigt waren“ |
| `verweisInhalt271` | § 271 Satz 1 | „Soweit … abgeändert oder aufgehoben werden“ |

## Wiederverwendung und Schnittstellen

* GmbHG: `betrag258`, `weitereStrafe258`, `ersteStrafe258`, `veroeffentlichung258` und `vollstreckung258` rechnen mit den Funktionen zu § 125 GmbHG
  (`Schlussbestimmungen121`), die denselben Verweis auf § 24 Abs 2 bis 5 FBG ausführen, hinter dem eigenen Tatbestand des § 258.
* `GmbHG/Pflichten21.bauvereinigungUgb23` ruft jetzt `bauvereinigungRegel260` auf (dieselbe Regel, Ergebnis unverändert, Signatur unverändert).
* `Fortsetzung215`, `Gremium225g` und `ZugangsportalVorstand` rechnen die Stichtage jetzt über `anwendbarNach262`; `Vereinfacht231` fragt für § 232
  `altesRechtVerschmelzung262_24` mit dem Tag der Bereitstellung (`seit232`).
* Pakete 1 bis 6: `Grundzuege.aufsichtsratGroesseOk` in § 268. Pakete 7a, 7b und 8a sind nicht importiert; § 262 Abs 42 (Gremium, Paket 7b) und
  Abs 24 werden dort bzw. hier getrennt gerechnet.
* UGB: die §§ 201 bis 243, 269 bis 276 sind nur als Paragraphennummern gerechnet. § 283 UGB wird für den Vergleich (`zwangsstrafe258_und_283`) mit `ordentlichZulaessig` gerechnet. BörseG und
  ÜbG: nicht berührt.

## Nicht modelliert

* § 258: Zuständigkeit, Verfahren, Rechtsmittel und Zustellung; Verstöße vor dem 1. August 2009; die Rechtsfolgen für die Fassung 2009.
* § 273: nur zitiert.
* Anl. 1: Gliederung der Formblätter und Abgrenzung der Posten (Katalog); Zusatzangaben und Zweifelsregel sind gerechnet.
* Inhalt des § 13 EisbG; wer heute die im § 259 Abs 2 Satz 4 genannte Behörde ist.
* § 262 Abs 42 (dort gerechnet, wo § 225g steht); Anmerkungen des RIS in Abs 2 und 29.
* Art. 8 und Art. 8 § 1: Umsetzungshinweise.

## Geänderte veröffentlichte Ergebnisse

Zwei, beide in CORRECTIONS.md:

* `Satzungsaenderung145.zustaendig145`: neue Eingabe `anpassungErforderlich` (§ 262 Abs 17); bis 31. Juli 2010 nun eine Antwort statt `none`.
* `Glaeubiger226.ersatz227`: neue Eingabe `bereitstellung` (§ 262 Abs 24); bei früher Bereitstellung `none` statt ‚keine Haftung‘.

Ohne Ergebnisänderung: Die Funktionen zu § 232 in `Vereinfacht231` nehmen als Parameter `bereitstellung` den Tag der Unterlagen (früher `tag`).

## VwGH und VfGH

Keine Treffer zu §§ 258, 259, 260 und 262 AktG (VfGH: Norm- und Volltextsuche des Reviews; VwGH: Rechtssätze). Die Rechtssatzsuche im VwGH zu § 24 FBG
als Norm ergab bei der Erledigung keinen Treffer; die Volltextsuche des Reviews nannte drei Entscheidungen (2013/01/0129, 2010/06/0173, 2008/06/0227;
nur die Trefferliste gesehen, Einbringung nach dem GEG), die kein Ergebnis berühren dürften.

## Mutation

Stand nach der Erledigung des Reviews:

`tools/mutiere.py -j 1`, ganz für die vier Module, `--def` für die geänderten Definitionen älterer Module. Inkrafttreten262 506 von 508, Zwangsstrafen258
86 von 89, VerkehrsunternehmenBauvereinigungen259 90 von 93, Bestandsschutz266 25 von 27, Satzungsaenderung145, Fortsetzung215, Vereinfacht231 und
Gremium225g alle, Glaeubiger226 7 von 8 getötet. Keine Definition ohne Killer. `anwendbar78f` hat keinen Werkzeugmutanten (beide Seiten des Stichtags stehen
in `anwendung78f_beispiele`). Der Satz `boersenverlust_262_nie_ausgeschlossen` bricht an keinem Mutanten (kein Zweig gibt `ausgeschlossen`).

Überlebende: Reihenfolge der zwei Seiten eines `und` oder zweier gleichwertiger Argumente (`nurBeiVerschulden258`, `ersteStrafe258`,
`ersetzungMoeglich259`, `pruefungNach259`); § 274 steht schon in der ersten Gruppe (`bauvereinigungRegel260`); die Untergrenze drei in
`aufsichtsratGroesse268` greift erst, wenn die allgemeine Regel nicht schon gilt; der freie Endtag verschiebt sich auf denselben Werktag
(`einreichungRechtzeitig262`, `aktienbuchAngaben262_26`); in `ersatz227` behandelt § 232 Gesellschaft und Aktionär gleich. Ein echter Überlebender
(`wennAngehalten258`, Fortdauer bei Verstoß vor August 2009) ist mit einem Testfall in `betrag258_grenzen` geschlossen.

## Nicht geprüft

* Kein Gate und kein Vollbau (Auftrag); die Linkprüfung der Webseite läuft im Gate.
* Ältere Fassungen der §§ 259, 260, 266, 268, 271 sind nicht gerechnet, nur zitiert.
* Von § 262 älteren Fassungen ist nur die vom 1. Juni 2010 (Abs 19, 20) gelesen.
* Die Gerichtsentscheidungen 1Ob18/53 und 1Ob216/75 wurden nicht gelesen.

## Gate

Volles Gate am 25. Dezember 2026 auf `5375fa86c`: alle Spalten 0, Negativkontrollen nicht gelaufen, weil kein Prüfcode geändert ist.
