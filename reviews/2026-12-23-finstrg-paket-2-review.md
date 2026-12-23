# Review PR #1301: FinStrG Paket 2 (§§ 15 bis 32), Stand da2ad26f

Review der ersten Fassung des Pakets. Was daraus wurde, steht am Ende unter „Erledigung“.

Nur gelesen, nichts gebaut, nichts geändert. Alle Pfade relativ zum Repository; `FinStrG/…` heißt `AustrianLawLean/FinStrG/…`.

**Zahl je Klasse:** K1: 2, K2: 5, K3: 9, K4: 12.

## K1: falsches Rechtsergebnis

### K1-1 § 32 Abs 2: Eine neue Strafe von vor Beginn der Frist verlängert die Vollstreckbarkeit
`FinStrG/Vollstreckungsverjaehrung.lean:92`
Norm: „Wird gegen den Bestraften **in der Verjährungsfrist** auf eine neue Strafe wegen eines Finanzvergehens erkannt, so tritt die Verjährung der Vollstreckbarkeit nicht ein, bevor nicht auch die Vollstreckbarkeit dieser Strafe erloschen ist.“
Der Code prüft nur `Datum.le n.erkanntAm g`, also die obere Grenze. Beispiel: Rechtskraft 10. 3. 2021, neue Strafe `erkanntAm` 1. 1. 2019 mit Ende 20. 4. 2031. Ergebnis 20. 4. 2031 statt 10. 3. 2026.
Vorschlag: zusätzlich `Datum.le rechtskraft n.erkanntAm` verlangen (Beginn nach Abs 1) und den Grenztag als Satz aufnehmen. Ob nach neuem Fristbeginn (Abs 4) die neue Frist maßgebt, im Kopf sagen.

### K1-2 § 30a Abs 1: `straffrei` sagt `ja` ohne die Voraussetzungen der Festsetzung
`FinStrG/Verkuerzungszuschlag.lean:186`
Norm: Die Straffreiheit nach Satz 2 knüpft an „die Abgabenerhöhung“ nach Satz 1: Verdacht, Grenzen, Zustimmung binnen 14 Tagen, Rechtsmittelverzicht; dazu Abs 5 und 6 (Ausschluss).
Die Funktion bekommt nur Festsetzungs- und Zahlungstage. Sie sagt `ja` auch ohne Zustimmung oder Verzicht, über den Grenzen, bei Zöllen oder bei anhängigem Strafverfahren.
Vorschlag: `straffrei` den `Antrag` mitgeben und mit `festsetzbar` verknüpfen (oder `festsetzbar : Wertung` als Pflichtargument).

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 § 21 Abs 2: `none`, wo beide Lesarten dasselbe ergeben
`FinStrG/Strafrahmen.lean:260`, `FinStrG/Zusammentreffen.lean:100` und `:109`
Norm: Satz 1 „Die einheitliche Geld- oder Freiheitsstrafe ist jeweils nach der Strafdrohung zu bestimmen, welche die höchste Strafe androht.“ Satz 3 „Hängen die zusammentreffenden Strafdrohungen von Wertbeträgen ab, so ist für die einheitliche Geldstrafe die Summe dieser Strafdrohungen maßgebend.“
Ist die feste Drohung höher als die Summe der wertabhängigen, gibt es zwei Lesarten:
(a) Die wertabhängigen zählen zusammen als eine Drohung, dann gilt nach Satz 1 die höhere, also die feste.
(b) Satz 3 gilt nur, wenn alle Drohungen wertabhängig sind, dann gilt nach Satz 1 die höchste Einzeldrohung, also wieder die feste.
Offen ist in Wahrheit der andere Fall (feste Drohung ≤ Summe): (a) gibt die Summe, (b) die höchste Einzeldrohung. Dort rechnet das Modell ohne Hinweis die Summe.
Vorschlag: `some groessteFeste` statt `none`; die Summe im gemischten Fall als Lesart mit Gegenlesart und Beispiel kennzeichnen; Befundtext, zweite CORRECTIONS-Zeile und PR-Auslegung 1 anpassen.

### K2-2 § 24: `andere → nein` ist ein Umkehrschluss
`FinStrG/Bemessung.lean:182`
Norm: Abs 1 „gelten **neben den Bestimmungen dieses Hauptstückes** die §§ 5 Z 6, 7, 8 Abs. 1 und 2, und §§ 12 bis 16 des Jugendgerichtsgesetzes 1988 …“
Die Aufzählung betrifft das Verhältnis zu diesem Hauptstück. Dass keine andere Bestimmung des JGG (etwa zum Verfahren) für ein Finanzvergehen eines Jugendlichen gilt, sagt § 24 nicht.
Vorschlag: `.andere => .offen` oder die Frage auf „nach § 24“ einschränken und so benennen.

### K2-3 § 31 Abs 2: Zweige und Beispiele für Taten, die es noch nicht gab
`FinStrG/Verjaehrung.lean:158` (`fruehereFrist`), Satz `frueheste_fristen`, `frist_nach_fassung`
Nach § 265 gelten §§ 49c, 49d erst seit 2020, § 49e seit 1. 1. 2024, § 51b seit 2024 und § 40 erst seit 23. 7. 2019. Die Zweige `p49cd`, `p49e`, `p51b` mit „früher ein Jahr“ treffen keine wirkliche Tat. `frueheste_fristen` stützt sich auf unmögliche Eingaben (`p49e` 21. 7. 2022, `p49cd` 22. 10. 2018, `p51b` 19. 7. 2023, `ustBetrug` 21. 7. 2018).
Vorschlag: für Taten vor Einführung des Tatbestands `offen` (oder eigener Ausgang), tote Zweige streichen, Grenztests mit möglichen Tagen; Kopf anpassen.

### K2-4 § 32: letzter Tag weder verschoben noch als Lesart offen
`FinStrG/Vollstreckungsverjaehrung.lean:74`
AGENTS.md: Verjährungs- und Höchstfristen werden nicht still verschoben und nicht still unverschoben gelassen.
10. 3. 2026 wird als letzter Tag ohne Aussage zu Wochenende oder Feiertag ausgegeben. (§ 31 rechnet schon auf main ebenso.)
Vorschlag: Annahme mit Gegenlesart im Kopf, oder zwischen den beiden Enden `offen`.

### K2-5 Frage zur gefälschten Rechnung: Behauptung ohne Grundlage
`AustrianLawLean/Fragen/FinanzstrafrechtFolgen.lean:72`
„Haben Sie mit der Rechnung auch jemand anderen getäuscht, etwa eine Bank, fehlt für diese Tat der Zusammenhang, und die Strafen kommen zusammen.“
§ 22 Abs 3 sagt nur „im Zusammenhang damit“. Weder der Wortlaut noch eine im Modul zitierte Entscheidung sagt, dass der Zusammenhang dann fehlt (RS0133495 betrifft eine Beweismittelfälschung für einen anderen Sachverhalt).
Vorschlag: „… dann kann der Zusammenhang fehlen; das ist im Einzelfall zu beurteilen.“

## K3: fehlende Prüfung

1. `FinStrG/Verkuerzungszuschlag.lean:76`, `:156`: `festsetzbar` sagt `ja`, auch wenn keine Nachforderung einen Verdacht trägt (Summe 0) oder die Liste leer ist. Norm: „soweit hinsichtlich der diese begründenden Unrichtigkeiten der Verdacht eines Finanzvergehens besteht“. Vorschlag: `0 < summe` verlangen.
2. `FinStrG/Verfall.lean:260`: § 19 Abs 3 Satz 3 fehlt: „Werden Rechte dritter Personen im Sinne des § 17 Abs. 5 anerkannt, so ist der Wertersatz in der Höhe der anerkannten Forderung auszusprechen“. `folge` führt gerade dann zu `verfallUndWertersatz`, `hoehe` gibt den gemeinen Wert. „Nicht modelliert“ nennt nur die Einforderung nicht. Vorschlag: Parameter für die anerkannte Forderung.
3. `FinStrG/Strafarten.lean:170`: `weisung` verlangt weder Gericht noch bedingte Nachsicht. Der Doc-Text nennt die Nachsicht; VwGH 92/16/0106 (X01) sagt: keine bedingte Nachsicht, „daher auch keine Weisung“. Vorschlag: Parameter, sonst `keine`.
4. `FinStrG/Verfall.lean:250`: `selbstaendigesVerfahren` fragt nicht, ob der Verfall angedroht ist. Norm: „Ist der Verfall angedroht, so ist … im selbständigen Verfahren … auf Verfall zu erkennen“.
5. `FinStrG/Verfall.lean:274`: `verfallTrotzStraffreiheit` hat keinen Tag. § 30a Abs 9 steht in der Fassung `NOR40123217` (2011) nicht. Für den Verkürzungszuschlag 2011 bis 2014 sagt die Funktion dennoch Verfall.
6. `FinStrG/Vollstreckungsverjaehrung.lean:64`, `:74`: `unterbrechungEnde` wird bei jeder Strafart angenommen (Abs 4 nur Freiheitsstrafe); `davonVollzugsuntauglich > aufschub` wird still abgeschnitten.
7. `FinStrG/Haftung.lean:126`: `nenner = 0` ergibt still 0 Haftung, `anteil > nenner` wird gerechnet.
8. `FinStrG/Zusammentreffen.lean:181`: § 22 Abs 4 verlangt „indem er eine wesentliche Information wirtschaftlich nachteilig falsch oder unvollständig darstellt“; das ist weder Eingabe noch Doc-Text.
9. `FinStrG/Verjaehrung.lean:252`: Für Entscheidungen 2004 bis 2007 gilt der heutige Abs 3. Die Fassung `NOR40051965` lautete anders („neuerlich ein Finanzvergehen“, ausgenommen fahrlässige und § 25; kein § 191 StPO). Vorschlag: nennen oder `offen`.

## K4: Text

1. `FinStrG/Strafarten.lean:27` (§ 20 Abs 2): Der zitierte Satz aus 13 Os 55/13g betrifft den Angeklagten nach § 38 alt (Drohung bis zum Dreifachen) und belegt nicht, dass der dritte Fall den zweiten nicht voraussetzt. Belegen lässt es sich aus derselben Entscheidung mit den Angeklagten nur nach § 33 Abs 5 (Obergrenze zwei Jahre). 13 Os 136/21f Rz 9 liest sich dagegen geschachtelt („In den Fällen, in denen die Strafdrohung das Zweifache … übersteigt, liegt das Höchstmaß bei eineinhalb Jahren, sofern der … Wertbetrag 500.000 Euro überschreitet, bei zwei Jahren“). Beleg tauschen, Spannung nennen.
2. `FinStrG/Strafarten.lean:30`: VwGH 2008/15/0138 (X03) sagt: Umstände des Einzelfalls, keine Ausrichtung an der höchstmöglichen Geldstrafe. „richtet sich nach der Schuld, nicht nach einem festen Umrechnungssatz“ steht dort nicht (die Spruchpraxis wurde nur als nicht tragend eingeordnet). Die Schuld nennt 98/14/0177.
3. `FinStrG/Bemessung.lean:28`, `:32`: RS0087532 erging zu § 13 Abs 1 JGG 1961, RS0125615 zu § 23 Abs 4 idF BGBl I 2004/57. Beide stehen wie geltendes Recht da. Frühere Fassung kennzeichnen.
4. Auslegungen ohne Gegenlesart und Beispiel: `FinStrG/Bemessung.lean:39` („bereits zwei“), Satz nach § 30a Abs 1a (nur Verdachtsfälle, `FinStrG/Verkuerzungszuschlag.lean:35`), letzter Tag der alten Frist (`FinStrG/Verjaehrung.lean:103`; Grenztest ist vorhanden). Bei `straffrei` ist nur das Fenster der Nachforderung offen, für die Erhöhung zählt still der eigene Tag, obwohl „deren“ auch anders bezogen werden kann.
5. `FinStrG/Verjaehrung.lean:51`, `:74`: VwGH 2002/16/0149 wird auf den Satz „Die Verjährung zählt zu den Strafaufhebungsgründen“ verkürzt; der Zusammenhang ist der Günstigkeitsvergleich nach § 4 Abs 2. Von RS0116876 fehlt der zweite Satz, der genau das für außer Kraft getretene Verjährungsregeln entscheidet („… bei dem die außer Kraft getretene Verjährungsbestimmung betreffenden Günstigkeitsvergleich gemäß § 4 Abs 2 FinStrG außer Betracht zu bleiben“). Beides ergänzen, sonst ist nicht zu sehen, warum § 4 Abs 2 nicht zur kürzeren Frist führt. Die langen Fristen betreffen Gerichtsfälle, dort trägt der OGH das Ergebnis.
6. `FinStrG/Bemessung.lean:194`: Schwelle 1 700 Euro; entschieden sind rund 23 000 S (rund 1 671 Euro). Die Rundung ist nicht begründet (unterhalb bleibt `offen`).
7. `FinStrG/Verkuerzungszuschlag.lean:35`: § 108 Abs 3 BAO nennt auch Karfreitag und 24. Dezember (das Modell rechnet sie richtig).
8. `Fragen/FinanzstrafrechtFolgen.lean:45`: „Das Finanzamt hat gegen mich eine Geldstrafe verhängt“ ist falsch. Finanzstrafbehörden sind das Amt für Betrugsbekämpfung und das Zollamt Österreich (§ 58 Abs 1), sonst verhängt das Gericht.
9. Ebenda `:61`: Am 23. 12. 2026 ist der 10. 3. 2026 vorbei; die Antwort sollte sagen „ohne Hemmung nicht mehr“. Die Unterbrechung durch den Vollzug fehlt.
10. Ebenda `:37` und `:20`: Beim Auto fehlt, dass der Verfall für diesen Tatbestand angedroht sein muss (lit c nur, „soweit dies … besonders vorgesehen ist“). Beim Zuschlag stimmt „alles binnen eines Monats“ nicht: für die Nachforderung sind mit Zahlungserleichterung bis zu sechs Monate möglich.
11. `verify/bool_defaults.json:84`: Stand für `FinStrG/Selbstanzeige.lean` kann von 12 auf 11 sinken; mitcommitten.
12. `FinStrG/Strafarten.lean:63`: Die Obergrenze 500 000 Euro (§ 15 Abs 4) steht als Konstante da, kein Ergebnis wendet sie an.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `geldstrafeStattFreiheitsstrafe`, `ersatzgeldstrafeHoechstCent` | § 15 Abs 4 | stimmt; Deckel nicht angewandt (K4-12) |
| `mindestgeldstrafeAm` | § 16 | stimmt |
| `ersatzHoechst` | § 20 Abs 2 | stimmt nach Lesart „unabhängiger dritter Fall“ (K4-1) |
| `nachsehbar`, `geldstrafeHoechstensBedingt` | § 26 Abs 1 | stimmt |
| `weisung`, `weisungsfristZulaessig` | § 26 Abs 2 | Voraussetzung fehlt (K3-3) |
| `milderungNachRechtskraft` | § 26 Abs 3 | stimmt |
| `entzugMoeglich` | § 27 | stimmt |
| `unterliegt` | § 17 Abs 1, 2 | stimmt |
| `vorwurfNachAnzeige`, `pfandrechtAnerkannt` | § 30 Abs 1, § 17 Abs 5 | stimmt |
| `eigentumHindert` | § 17 Abs 3, 4 | stimmt |
| `bedeutungNachWertbetrag`, `missverhaeltnisW` | § 17 Abs 6 | stimmt; `nein` allein nach Wertbetrag, obwohl er nur „vor allem“ zählt |
| `ersatzWegenMissverhaeltnis` | § 17 Abs 6 Satz 2 | stimmt |
| `stattVerfall`, `nebenVerfall`, `folge` | § 19 Abs 1, 2 | stimmt |
| `hoehe`, `aufteilungZulaessig` | § 19 Abs 3, 4 | Satz 3 fehlt (K3-2) |
| `selbstaendigesVerfahren` | § 18 | Androhung fehlt (K3-4) |
| `verfallTrotzStraffreiheit` | § 29 Abs 4, § 30a Abs 9 | Zeitraum fehlt (K3-5) |
| `einheitlich`, `einheitlichHoechst` | § 21 Abs 1, 2 | Abweichung im gemischten Fall (K2-1) |
| `zusatzVoraussetzung`, `zusatzstrafe` | § 21 Abs 3, 4 | stimmt |
| `nurFinanzvergehen` | § 22 | Abs 2, 3 stimmen; Abs 4 verkürzt (K3-8) |
| `wiederkehrend`, `einnahmeabsichtZaehlt` | § 23 Abs 2 | stimmt nach gekennzeichneter Annahme |
| `mindestAm`, `geldstrafeMindestCent` | § 23 Abs 4 | stimmt, Aufrunden richtig |
| `haftAnrechenbar`, `reihenfolge`, `anrechnung` | § 23 Abs 5, 6 | stimmt |
| `auslandsstrafeAnrechenbar` | § 23 Abs 7 | stimmt |
| `jggGilt` | § 24 | Umkehrschluss (K2-2) |
| `absehenVonStrafe`, `folgenUnbedeutendNachBetrag` | § 25 Abs 1 | stimmt; Schwelle (K4-6) |
| `verschulden`, `verschuldenZaehlt`, `haftet` | § 28 Abs 2 bis 5, § 30 Abs 2 | stimmt |
| `inAnspruchZuNehmen`, `haftetNachAbs1` | § 28 Abs 7, 9, Abs 1 alt | stimmt |
| `mitgliedAnteil` | § 28 Abs 6 | stimmt; Eingaben (K3-7) |
| `ergebnis`, `getilgtCent`, `ergebnisAm` | § 29 | stimmt |
| `grenzen`, `betragZulaessig`, `prozent`, `zuschlagCent`, `unzulaessigAbs5`, `zustimmungsfrist`, `zahlungsmonate`, `geschuldeterZuschlag` | § 30a | stimmt |
| `festsetzbar` | § 30a Abs 1, 6 | Verdacht nicht verlangt (K3-1) |
| `straffrei` | § 30a Abs 1 Satz 2 | Voraussetzungen fehlen (K1-2) |
| `fristJahre`, `beginn`, `grundEnde`, `absolutesEnde`, `endeMit` | § 31 Abs 1 bis 5 | stimmt |
| `fruehereFrist`, `verjaehrt` | § 31 Abs 2, 3 | K2-3, K3-9 |
| `hemmungstage`, `grundfrist`, `haftungVollstreckbarBis` | § 32 Abs 1, 3, 4, 5 | stimmt bis auf K2-4, K3-6 |
| `vollstreckbarBis` | § 32 Abs 2 | falsch (K1-1) |
| `ersatzfreiheitsstrafeVollstreckbar` | § 32, VwGH 2012/16/0229 | stimmt |

## Fragen des Auftrags

1. §§ 15 bis 20, 26, 27: Strafarten, Stufen, bedingte Nachsicht (nur Gericht, Verfall und Ersatzfreiheitsstrafe nie) und § 27 stimmen. Offen: K3-3, K4-1, K4-2.
2. Verfall: Gegenstände, Drittschutz, Aufteilung und Verhältnismäßigkeit stimmen. K3-2, K3-4, K3-5.
3. §§ 21, 22: Die Antwort für „feste höher“ steht im Text (K2-1). Eine Entscheidung dazu habe ich nicht gefunden. Zusatzstrafe stimmt. K3-8.
4. §§ 23 bis 25: Zehntel und Ausnahme stimmen, „bereits zwei“ vertretbar (wie § 70 StGB), Gegenlesart fehlt. Wirtschaftliche Lage und Abs 2 Satz 4 sind nicht modelliert. K2-2, K4-6.
5. § 28, § 30 Abs 2: stimmt, K3-7.
6. § 29: Die Änderungen stimmen mit dem Wortlaut (lit b zweiter Fall, Wiederaufleben; § 265 Abs 1w geprüft). Keine Änderung an veröffentlichten Antworten, kein Widerspruch zu `Verkuerzungszuschlag` gefunden (Selbstanzeige schließt dort aus).
7. § 30a: Grenzen 10 000/33 000, ab 20. 7. 2024 ohne Jahresgrenze, ab 2026 33 000/100 000 und 15 % über 50 000 stimmen mit den gelesenen Fassungen. Der Zeitraum bei getrennter Festsetzung ist vertretbar offen (K4-4). K1-2, K3-1.
8. § 31: Fristen, Beginn, Abs 3, Hemmung, Abs 5 stimmen. § 265 hat für die Verlängerung 2023 keine Übergangsregel; RS0116876 trägt die Lösung (K4-5). Der Gegensatz VwGH 96/15/0167 gegen 12 Os 35/91 besteht wirklich (VwGH lehnt ausdrücklich ab); er ist als Spannung geführt. 12 Os 35/91 betraf die damalige Obergrenze von 15 Jahren bei Gericht.
9. § 32: Fünf Jahre, lit a bis e, Unterbrechung, Abs 5 stimmen; K1-1, K2-4, K3-6.
10. CORRECTIONS: Beide Zeilen beschreiben die Änderung richtig gegen main; die zweite ist nach K2-1 anzupassen. Eine Zeile zur Selbstanzeige ist nicht nötig (keine veröffentlichten Ergebnisse geändert; die neuen Fälle standen vorher unter „Nicht modelliert“). Der Unterschied zum StGB ist bei Vollstreckungsverjährung und Zusatzstrafe durch Sätze erkennbar.
11. Sieben Fragen: keine Ratschläge zum Umgehen der Verfolgung. Fehler: K2-5, K4-8 bis K4-10, dazu K1-2 (`straffrei` stützt die erste Frage).
12. Auslegungen: (1) trägt der Wortlaut nicht (K2-1). (2) vertretbar, ohne Gegenlesart. (3) gekennzeichnet, mit Beispiel. (4) vertretbar (Abs 1), ohne Gegenlesart. (5) gekennzeichnet, ohne Gegenlesart. (6) gekennzeichnet.

## A bis D

* **A, Übergangsrecht:** § 265 Abs 1h, 1j, 1p, 1w und Abs 10 gelesen. Vor den Stichtagen geben die Module überwiegend `none` oder `offen`. Ausnahmen: K3-5, K3-9.
* **B:** siehe K2-2, K2-3, K3.
* **C, Entscheidungen:** Die Rechtssätze der Modulköpfe und die genannten VwGH-, VfGH- und OGH-Entscheidungen gelesen, lange Entscheidungen nur an den einschlägigen Stellen. Abweichungen nur K4-1, K4-2, K4-3, K4-5. 12 Os 50/95 trägt die Aussage zur Mitgliederhaftung. VwGH 2008/15/0284 und 96/15/0167 sind richtig wiedergegeben. „Nichts gefunden“ stichprobenweise bestätigt: § 30a (VwGH 5, Justiz 0), § 32 mit „Vollstreckbarkeit“ (0), § 25 untere Grenze (keine weitere Entscheidung in der Volltextsuche).
* **D:** Keine lokalen Pfade oder Namen von Privatpersonen in Fragen und site/ gefunden. Die Aufrufer der geänderten Funktionen sind nachgezogen. `site/module.md` enthält nur erzeugte Zeilen.

## E: Werkzeuge

* `stellen.py --streng`: 0 Fehler, 0 Warnungen. Die neuen Module tragen keine Stellenschlüssel, §§ 15 bis 32 prüft der Lauf also nicht.
* `hinweise.py`: nur ein Hinweis in der unveränderten `FinStrG/Schuld.lean:106`.
* `zitate.py --offline` (geänderte Dateien): OK, aber 61 Dokumente ohne Text im Zwischenspeicher, diese Dateien sind damit nicht geprüft.
* `zitate_gate.py`: 1546 Fehlzitate in 432 Dateien (Bestand 1581), 195 ohne Text übersprungen; kein FinStrG-Befund in der Ausgabe.
* `check_sources.sh --ohne-tests`: ohne Fehler.
* `kernlogik.py`: 0 harte Verstöße; K4-11.
* Doppelte Satznamen: keine.

## Nicht geprüft

* Build, Mutation, Gate.
* Entscheidungen des Bundesfinanzgerichts.
* Die acht neuen Fassungstage in `Geltung` nicht einzeln gegen das BGBl.
* Zitate, deren Text nicht im Zwischenspeicher liegt, nicht maschinell.
* Zu § 21 Abs 2 (feste neben wertabhängiger Drohung) zwei Treffer der Justiz-Volltextsuche nur angelesen; VwGH ohne Treffer.
* `stand/FinStrG-10003898.json` und der mitgelieferte Bericht unter `reviews/` nicht im Einzelnen.

## Erledigung

Jeder Befund ist vor der Änderung am Gesetzestext oder an der Entscheidung nachgeprüft.

| Befund | Erledigt |
| --- | --- |
| K1-1 | Umgesetzt: Die neue Strafe muss ab der Rechtskraft erkannt sein (`inDerFrist`, Grenztag in `vollstreckung_ablauf`). Nach neuem Fristbeginn (Abs 4) zählt auch eine Strafe aus der Zeit davor; Lesart mit Gegenlesart und Beispiel (`neue_strafe_vor_neubeginn`). |
| K1-2 | Umgesetzt mit einer Abweichung: `straffrei` bekommt den `Antrag`. Fehlt ein Erfordernis des Abs 1 (Verdacht, Grenzen, Zustimmung, Verzicht), ist das Ergebnis `nein`; das trägt Abs 3 („wegen Nichteinhaltung der Erfordernisse des Abs. 1“). Ist der Zuschlag nach Abs 5 oder 6 ausgeschlossen, aber trotzdem festgesetzt und bezahlt, sagt das Gesetz nicht, ob Straffreiheit eintritt: `offen` statt `nein`. |
| K2-1 | Umgesetzt: Beide Lesarten sind in `einheitlichHoechst` beschrieben. Ergeben sie dasselbe, steht der Betrag, sonst `none`. Offen ist nur, wenn die Summe der wertabhängigen Drohungen über jeder Einzeldrohung liegt. Das Review schlug dort die Summe als Lesart vor; hier bleibt es offen, weil keine Entscheidung gefunden ist. Befund, `CORRECTIONS.md`, Bericht und PR-Text angepasst. |
| K2-2 | Umgesetzt: `andere` ist `offen`. |
| K2-3 | Umgesetzt: `tatbestandAb`; frühere Taten sind `offen`. Tote Zweige gestrichen, auch bei § 49a (kam zugleich mit den drei Jahren) und § 40. §§ 49c und 49d getrennt, weil sie an verschiedenen Tagen begannen. Grenztests nur noch mit möglichen Tagen (`tatbestand_grenztage`). |
| K2-4 | Umgesetzt für § 32: zwischen dem rechnerischen und dem verschobenen Tag `offen` (`letzter_tag_am_wochenende`), auch für den Tag der neuen Strafe. § 31 bleibt beim rechnerischen Tag, jetzt als Lesart mit Gegenlesart im Kopf: Dort erlischt die Strafbarkeit durch bloßen Zeitablauf. |
| K2-5 | Umgesetzt wie vorgeschlagen. |
| K3-1 | Umgesetzt: Summe mit Verdacht muss über null liegen. |
| K3-2 | Umgesetzt: Parameter `anerkannteForderung`. |
| K3-3 | Umgesetzt: Parameter `gericht` und `bedingtNachgesehen`. |
| K3-4 | Umgesetzt: Parameter `angedroht`. |
| K3-5 | Umgesetzt: Parameter Tag und Grund der Straffreiheit; beim Verkürzungszuschlag vor dem 30. Dezember 2014 `offen`. |
| K3-6 | Umgesetzt: Nur die Freiheitsstrafe hat eine Unterbrechung; Vollzugsuntauglichkeit ist ein eigenes Feld ohne Abzug. Ob der Vollzug der Ersatzfreiheitsstrafe unterbricht, steht unter „Nicht modelliert“. |
| K3-7 | Umgesetzt: `none` bei Nenner null oder Anteil über dem Ganzen. |
| K3-8 | Umgesetzt: `p163aOder163b` trägt die falsche Darstellung als Wertung. |
| K3-9 | Umgesetzt als Hinweis: `sperrt` ist eine Wertung und für Entscheidungen vor 2008 nach der damaligen Fassung zu beurteilen; Kopf und Feld sagen das. |
| K4-1 | Umgesetzt: Beleg getauscht (Angeklagte nur nach § 33 Abs 5), Spannung zu 13 Os 136/21f Rz 9 genannt. |
| K4-2 | Umgesetzt: beide Entscheidungen getrennt wiedergegeben. |
| K4-3 | Umgesetzt: frühere Fassung bei beiden Rechtssätzen genannt. |
| K4-4 | Umgesetzt: Gegenlesart und Beispiel bei „bereits zwei“, beim Satz nach Abs 1a und bei der Frist für die Erhöhung; Gegenlesart beim letzten Tag der alten Frist. |
| K4-5 | Umgesetzt: Zusammenhang der VwGH-Entscheidung und zweiter Satz von RS0116876 ergänzt. |
| K4-6 | Umgesetzt: Rundung begründet (die Entscheidung nennt den Betrag nur ungefähr). |
| K4-7 | Umgesetzt. |
| K4-8 | Umgesetzt: „Finanzstrafbehörde“, mit den beiden Ämtern. |
| K4-9 | Umgesetzt: „ohne Verlängerung nicht mehr“, Unterbrechung ergänzt. |
| K4-10 | Umgesetzt: Zahlungserleichterung bis sechs Monate ergänzt; die Antwort zum Auto unterscheidet schon seit einem früheren Stand dieses PR, ob der Verfall angedroht ist. |
| K4-11 | Umgesetzt. |
| K4-12 | Umgesetzt: `ersatzgeldstrafeCent` wendet die Obergrenze an. |

## Gate

Volles Gate am 23. Dezember 2026 auf `cee8fc92` (PRs #1301, #1302 und #1303 gemeinsam): alle 18 Spalten 0, Negativkontrollen eingeschlossen.
