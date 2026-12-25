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
  Verstoßes gewählt, weil es dazu keine Anwendungsregel gibt. Am 1. Jänner 2011 und davor keine Antwort.
* § 259 Abs 2 Satz 4: Ob auch hier ein Hauptbetrieb nötig ist, bleibt `offen`. § 259 Abs 3 Satz 1: ‚die im Abs. 1 genannten‘ ohne Hauptbetrieb `offen`.
* § 260: Paragraphen mit Buchstaben zählen zu ihrer Nummer.
* § 262: Grenztage, die der Wortlaut keinem Zeitraum zuordnet (‚nach diesem Zeitpunkt‘, ‚vor diesem Zeitpunkt‘), sind `offen`. Fristen an freien
  Tagen vor 2014 über `WGG.UebergangBestand.fristBis` (1966, 1. Jänner 2013).
* § 262 Abs 48 Satz 3: die Rückausnahme (Nachrücken an das Ausscheiden eines bestimmten Mitglieds geknüpft) ist gerechnet.

## Wortvergleich

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `anzuhalten258` | § 258 Abs 1 Satz 1 | „Die Vorstandsmitglieder oder die Abwickler, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen“ |
| `genannt258` | § 258 Abs 1 Satz 1 (je Fassung) | „zur Befolgung der §§ …“ |
| `betrag258`, `weitereStrafe258`, `veroeffentlichung258`, `ersteStrafe258`, `vollstreckung258` | § 258 Abs 1, § 24 Abs 2 bis 5 FBG | „Zwangsstrafen bis zu 3 600 Euro“, „§ 24 Abs. 2 bis 5 FBG ist anzuwenden“ |
| `erzwungen258` | § 258 Abs 2 | „werden nicht erzwungen“ |
| `ordnungsstrafenRegel271` | § 271 Satz 2 | „gelten sinngemäß für die Zwangsstrafen“ |
| `fassung258` | § 262 Abs 22, 32 Satz 3, 34 Satz 3, 41 Satz 7 | „gesetzt werden oder fortdauern“, „sich … ereignen“ |
| `ugb222bis243_259`, `ugb201bis211_259` | § 259 Abs 1 | „wenn diese Geschäftszweige den Hauptbetrieb darstellen“, „insoweit, als nicht … Formblätter festlegt“ |
| `pruefungErsetzt259`, `ersetzungMoeglich259` | § 259 Abs 2 Satz 1, 2, 4 | „setzt voraus“, „jeweils zugestimmt“ |
| `pruefungNach259` | § 259 Abs 2 Satz 3 | „nach Maßgabe der §§ 269, 272, 273 und 274 UGB“ |
| `teilnahmeAufsicht259`, `ueberwachung259`, `eisbg13Gilt259` | § 259 Abs 3 | „können … teilnehmen“, „überwachen die Einhaltung“, „gilt § 13“ |
| `bauvereinigungRegel260`, `ugbFuerBauvereinigung260` | § 260 | „gelten … sinngemäß“, „gelten nicht“ |
| `beteiligungImZweifel259` | Anl. 1 Z 8 Satz 2 | „den vierten Teil des Grundkapitals … erreichen, gelten im Zweifel als Beteiligung“ |
| `angabenGrundkapital259` | Anl. 1 Passivseite I | „jeder Gattung … gesondert anzugeben; bedingtes Kapital … zu vermerken“ |
| `inKraft262`, `nochInKraft262` | § 262 (alle Inkrafttretens- und Außerkrafttretenssätze) | „treten mit … in Kraft“, „mit Ablauf des …“ |
| Übergangsfunktionen in `Inkrafttreten262` | je Absatz und Satz (Schlüssel an der Funktion) | Stichtag und Bezugspunkt wie im Satz (‚nach dem …‘, ‚vor dem …‘, ‚bis …‘) |
| `sitzBestand266` | § 266 | „kann beibehalten werden, auch wenn er … nicht entspricht“ |
| `aufsichtsratGroesse268` | § 268 | „insoweit sie … berechtigt waren“ |
| `verweisInhalt271` | § 271 Satz 1 | „Soweit … abgeändert oder aufgehoben werden“ |
| `vollzieher273` | § 273 | „soweit in ihm nichts anderes bestimmt ist“ |

## Wiederverwendung und Schnittstellen

* GmbHG: `betrag258`, `weitereStrafe258`, `ersteStrafe258`, `veroeffentlichung258` und `vollstreckung258` rechnen mit den Funktionen zu § 125 GmbHG
  (`Schlussbestimmungen121`), die denselben Verweis auf § 24 Abs 2 bis 5 FBG ausführen, hinter dem eigenen Tatbestand des § 258.
* `GmbHG/Pflichten21.bauvereinigungUgb23` ruft jetzt `bauvereinigungRegel260` auf (dieselbe Regel, Ergebnis unverändert, Signatur unverändert).
* Pakete 1 bis 6: `Grundzuege.aufsichtsratGroesseOk` in § 268. Pakete 7a, 7b und 8a sind nicht importiert; § 262 Abs 42 (Gremium, Paket 7b) und
  Abs 24 werden dort bzw. hier getrennt gerechnet.
* UGB: die §§ 201 bis 243, 269 bis 276 sind nur als Paragraphennummern gerechnet. § 283 UGB ist im Kopf abgegrenzt, nicht importiert. BörseG und
  ÜbG: nicht berührt.

## Nicht modelliert

* § 258: Zuständigkeit, Verfahren, Rechtsmittel und Zustellung; Verstöße am 1. Jänner 2011 und davor.
* Anl. 1: Gliederung der Formblätter (Katalog).
* Inhalt des § 13 EisbG; wer heute die im § 259 Abs 2 Satz 4 genannte Behörde ist.
* § 262 Abs 42 (dort gerechnet, wo § 225g steht); Anmerkungen des RIS in Abs 2 und 29.
* Art. 8 und Art. 8 § 1: Umsetzungshinweise.

## Geänderte veröffentlichte Ergebnisse

Keine. Keine Signatur eines bestehenden Moduls geändert.

## Mutation

`tools/mutiere.py -j 1` über die vier neuen Module (744 Mutanten), nach dem ersten Lauf vier Sätze bzw. Fälle ergänzt und die betroffenen
Definitionen neu geprüft. Keine Definition ohne Killer. Überlebende sind gleichwertig:

* `nurBeiVerschulden258`, `ersteStrafe258`, `ersetzungMoeglich259`: die Reihenfolge von Verschulden und Möglichkeit bzw. der zwei Seiten eines `und`.
* `pruefungNach259`: Beschluss und Zustimmung vertauscht (beide nötig).
* `bauvereinigungRegel260`: § 274 ist schon in der ersten Gruppe erfasst.
* `aufsichtsratGroesse268`: die Untergrenze drei im Ausnahmezweig greift erst, wenn die allgemeine Regel nicht schon gilt.
* `einreichungRechtzeitig262`, `aktienbuchAngaben262_26`: der freie Endtag verschiebt sich auf denselben Werktag.

`ueberwachung259` und `eisbg13Gilt259` haben keinen gültigen Werkzeugmutanten; vier Handmutanten wurden alle getötet.

## Nicht geprüft

* Kein Gate und kein Vollbau (Auftrag); die Linkprüfung der Webseite läuft im Gate.
* Ältere Fassungen der §§ 259, 260, 266, 268, 271 sind nicht gerechnet, nur zitiert.
* Die Gerichtsentscheidungen 1Ob18/53 und 1Ob216/75 wurden nicht gelesen.
