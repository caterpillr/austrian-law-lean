# Review nrwo-rest (621ae9014): Rest der NRWO 1992

Inoffiziell, keine Rechtsauskunft. **K1: 2 · K2: 10 · K3: 2 · K4: 3**

## K1: falsches Rechtsergebnis

### K1-1 Briefwahl wird nicht erst am Tag nach der Wahl gezählt
`AustrianLawLean/Fragen/NationalratswahlBehoerden.lean` (`nrw_frage_briefwahl`), `site/nationalratswahl.md` (Tabelle, „1 Tag danach“).
Die Frage lautet „Ab wann werden … die Briefwahlstimmen ausgezählt?“, die Antwort: erst am Tag nach der Wahl um 9 Uhr, „Vorher darf sie nicht beginnen“.
Norm: § 84 Abs 3 Satz 1 „Danach prüft die Wahlbehörde die Wahlkarten aus den gemäß § 40 Abs. 6 gebildeten Umschlägen … auf Nichtigkeitsgründe“, Satz 5 „legt die Wahlkuverts … in die Wahlurne“. § 40 Abs 6 betrifft die bei der Gemeinde „zur Stimmabgabe mittels Briefwahl verwendeten“, hinterlegten und weitergeleiteten Wahlkarten. Diese werden also am Wahlabend mitgezählt. § 90 Abs 1 erfasst nur die übrigen. Das Modul selbst bildet das ab (`geprueft .oertlich`).
Vorschlag: Antwort: „Ein Teil schon am Wahltag: Briefwahlkarten, die bis zum zweiten Tag vor der Wahl bei der Gemeinde vorsortiert wurden, zählt die örtliche Wahlbehörde nach Wahlschluss mit. Die übrigen prüft die Bezirkswahlbehörde ab dem nächsten Tag, 9 Uhr.“ Seitentabelle und Docstring zu `briefwahlAuszaehlbar` ebenso ergänzen.

### K1-2 `stimmzettelBedarf` liefert nur die Reserve
`NRWO/Vorbereitung.lean`, Docstring „Zahl der Stimmzettel samt Reserve … bei n endgültig Wahlberechtigten“; `stimmzettelBedarf 1000 15 = (150, 150)`.
Norm § 75 Abs 3 Satz 1: „entsprechend der endgültigen Zahl der Wahlberechtigten …, zuzüglich einer Reserve von 15% zu übermitteln.“ Richtig wären 1150. Die weiteren 5 % (Satz 2) gehen an die Bezirksverwaltungsbehörden.
Vorschlag: `n +` ergänzen oder in `reserve` umbenennen und den Docstring ändern.

## K2

1. **§ 20 Abs 1 Z 4 weicht von der EuWO ab, das Modul übernimmt die EuWO** (`Beschluesse.lean`, `entschaedigung`, `Taetigkeit.bezirk`). NRWO Z 4: „50 Euro in Wahlbehörden (ausgenommen örtliche Wahlbehörden), die … Wahlkarten im Ausmaß von mehr als zwei Stunden auszuwerten haben“. EuWO § 9 Abs 1 Z 4: „in Bezirkswahlbehörden“. Die Landeswahlbehörde (Auswertung am 4. Tag, § 96 Abs 2) ist damit nicht eingebbar, und der Modulkopf („stimmen … überein“) ist falsch. Vorschlag: eigener Konstruktor bzw. Umbenennung „nicht örtliche Behörde“, Kopf korrigieren.
   Dazu `nrw_frage_entschaedigung`: „Ja, wenn …“ gilt nicht für jedes Mitglied. In Bezirks-, Landes- oder Bundeswahlbehörde gibt es nach Abs 1 nur bei über zwei Stunden Briefwahlauswertung Geld (50 Euro). Die Antwort sollte das sagen.
2. **`site/nationalratswahl.md`, Wiederholung:** „Anderes gilt, wenn die Verordnung einen neuen Stichtag bestimmt, weil Behörden neu zu bestellen oder Verzeichnisse neu zu erstellen …“ hebt beide Regeln bei jedem der Gründe auf. § 117: „Soweit sich aus den §§ 115 Abs. 2 und 116 Abs. 2 nichts anderes ergibt“. Sind nur Behörden neu zu bestellen, bleiben die alten Verzeichnisse (Z 1). Vorschlag: „Soweit Verzeichnisse neu zu erstellen sind, gilt das für die Wähler nicht; soweit Behörden neu zu bestellen sind, nicht für die Zusammensetzung. Außerdem bindet die Rechtsansicht des Verfassungsgerichtshofs.“
3. **`Beisitzer.verteilung`** vergibt bei gleichem Quotienten den Sitz an den niedrigeren Index (`dhondt`). § 15 Abs 6: „entscheidet … das Los“. `losNoetig` ist nicht verbunden. Vorschlag: bei Gleichstand am letzten Sitz `none`.
4. **`Beisitzer.bundesverteilung`** kennt `beantragt` nicht. § 15 Abs 3 Satz 2: ohne Antrag „hat keine Berufung stattzufinden“; Satz 3: „können … nominieren“. Das Ergebnis behauptet Sitze auch ohne Nominierung. Vorschlag: `beantragt` wie in `verteilung`.
5. **`@key 10001199/p19/abs5/satz2`** an `nachreichenVorAndererWahl`: die Funktion setzt nur Satz 3 um. Satz 2 (Nachreichen nach Abs 4 durch Parteien, die nicht oder nicht vollständig vorgeschlagen haben) fehlt. Vorschlag: eigene Funktion oder `@nicht-modelliert`.
6. **`Auszaehlung.veroeffentlichungZulaessig`** gibt ab 17 Uhr `some true`. § 86 Abs 5 gilt nur für Gemeinden mit Sprengeln bzw. Statutarstädte außer Wien, „nach Bildung der Niederschriften am Wahltag, jedoch nicht vor 17.00 Uhr“. 17 Uhr ist nur notwendig, und die Norm ist eine Pflicht. Seite („dürfen veröffentlicht werden“) und `nrw_frage_veroeffentlichung` ebenso. Vorschlag: Parameter Niederschrift und Anwendungsbereich, sonst `none`; Text „werden frühestens um 17 Uhr veröffentlicht“.
7. **`Wiederholung.anbringenZulaessig`** gibt ohne technische Mittel `some false`. § 122 Abs 1 sagt „können … nach Maßgabe der zur Verfügung stehenden technischen Mittel eingebracht werden“ und verbietet damit kein schriftliches Anbringen. Vorschlag: Bedeutung auf den elektronischen Weg einschränken oder `none`.
8. **Ja aus nur notwendiger Bedingung:** `mitgliedZulaessig` / `vorschlagbar` (§ 6 Abs 3 „können nur …“; Abs 6 und §§ 10 Abs 5, 12 Abs 3 schränken weiter ein); `niederschriftVollstaendig` und `verlautbarungVollstaendig` heißen „vollständig“, prüfen aber nur Unterschriften bzw. drei Formalien. Vorschlag: umbenennen oder `none` statt Ja.
9. **`Vorbereitung.lokalGeeignet`** gibt `.nein`, wenn ein Tisch fehlt. § 54 Satz 1 (Eignung) und Satz 2 (Pflicht der Gemeinde, Einrichtung beizustellen) sind getrennt. Vorschlag: zwei Funktionen.
10. **Funktionen, die nur die Eingabe (oder ihr Nein) zurückgeben und `@key` tragen:** `mitgliedZulaessig`, `sprengelbehoerdenEinzusetzen`, `gelobtPflichtig`, `anpassungNoetig`, `abzuschliessen`, `bundesfeldSchraffiert`, `landesSummen` (Z 5 durchgereicht).

## K3

1. `wahlberechtigtWiederholung` hat keinen Eingang für § 115 Abs 2 (Bindung an das VfGH-Erkenntnis), den § 117 vorbehält; es antwortet dennoch `some`.
2. `vertrauenspersonenHoechstens` prüft nicht, ob es eine Partei nach § 14 Abs 1 ist (Beteiligung an der Wahlwerbung); eine nicht antretende, nicht vertretene Partei bekäme `some 2`.

## K4

1. `site/fristen.md`, neue Zeile: § 123 Abs 2 „Die Tage des Postlaufes werden in die Frist eingerechnet.“ Ergänzen: „muss bis dahin einlangen“.
2. `vorsortierungZulaessig` gibt um 17.00 Uhr `none`; „nach 17.00 Uhr“ (§ 40 Abs 6) ist zu diesem Zeitpunkt noch nicht erfüllt (`some false`).
3. Seite, Entschädigung: „um mehr als zehn Prozent abweicht“ nennt die Vergleichsbasis nicht (Jänner 2024 bzw. zuletzt herangezogene Indexzahl).

## Wortvergleich

| Bereich | Funktionen | Ergebnis |
|---|---|---|
| §§ 84, 85, 87 bis 90 | Schluss, Anwesende, Abgleich, `geprueft`, Summen, Sofortmeldung, Verschluss, Zusammenrechnen, `verspaeteteZaehlenAm`, Hilfskräfte | stimmt (K1-1 betrifft Frage und Seite) |
| § 86 | `veroeffentlichungZulaessig` | K2-6 |
| §§ 92 bis 113 | vorläufige Zählung, 3. Tag 12 Uhr, 4. Tag 9 Uhr, Prüfung, Summen, Wahlschein | stimmt (K2-8, K2-10) |
| §§ 96 Abs 7, 97, 100, 101 | nur neue `@key` | stimmt, keine doppelte Rechnung |
| §§ 6 bis 13 | Zahlen 3/9/9/9/17 (2 Richter), Stellvertreter, Doppelmitgliedschaft, Aufsicht, Termine, Fristen 7. Tag, Vorsitz | stimmt (K2-8, K2-10) |
| §§ 14, 16, 19, 127b | Frist 10./21. Tag, 100 Unterschriften, Mandatsverlust, 30. Tag, Gebietsfristen 10/20/30 | stimmt, außer K2-5 |
| § 15 | d’Hondt, Bundesverteilung, Los, Vertrauenspersonen | K2-3, K2-4, K3-2 |
| §§ 17, 18, 20a | Beschlussfähigkeit, Mehrheit, Ersatz, Alleinhandeln, Beobachter | stimmt |
| § 20 | 33/66/100/50 Euro, 10 %, 6 Wochen, 3 Monate ab Wahltag ohne Hinausschieben | stimmt, außer K2-1 |
| §§ 1, 23 bis 77 | Stichtag 82. Tag **vor** dem Wahltag (Richtung richtig), 29. Tag nach, Kuverts, A3, Übertretungen, Parteibezeichnungen, Vertreter | stimmt, außer K1-2, K2-9, K4-2 |
| §§ 114 bis 129 | 5. Tag vor dem Wahltag (Richtung richtig), Stichtag, Niederschrift, Pauschale, 2 Jahre | stimmt, außer K2-7, K3-1 |

## Rechtsprechung

VfGH W I 6/2016, Rechtssatz am Text geprüft: ordnungsgemäße Einberufung, Dringlichkeit, Ausschluss der Vorab-Ermächtigung nach § 18 Abs 3, Hilfskräfte. Seite und Modul sind davon gedeckt. Den Zusatz `spaeterFestgesetzt` enthält der gesehene Rechtssatz nicht; im Entscheidungstext nicht bestätigt.

## Entschädigung: Anpassung

§ 20 Abs 2 ordnet die jährliche Anpassung seit 1. 1. 2025 an (Schwelle über 10 %, Kundmachung im BGBl). Zwei Suchabfragen in BGBl II ab 2025 („Vergütungss*“) ergaben keinen Treffer. Das ist kein sicherer Nachweis, dass nichts kundgemacht ist.

## Übersichtsseiten (Vorschläge)

* Beträge: Entschädigung Wahlbehörde 33/66/100/50 Euro (§ 20 Abs 1), mit Hinweis „Grundbetrag, indexgebunden“.
* Fristen: Auskunft der Gemeinde, ob eine Wahlkarte ausgestellt wurde, bis zum 29. Tag nach dem Wahltag (§ 40 Abs 1).

## Werkzeuge

`stellen.py --streng` (geänderte NRWO-Module): 0 Fehler, 0 Warnungen. `stellen.py` gesamt: 0 Fehler, 56 Warnungen. `hinweise.py`: 0. `kernlogik.py`: keine harten Verstöße, Bestand unverändert. `zitate.py --offline`: die Treffer in den NRWO-Dateien sind Fragen in Anführungszeichen, keine Gesetzeszitate. `doppelte-saetze.py`: gleiche Satznamen in verschiedenen Namensräumen (harmlos).

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate. Gründe zu `@nicht-modelliert` nur in Stichproben (Listen, Formulare, Niederschriften). `stand/`, `site/module.md`, Prüfsummen in `verify/` nicht inhaltlich geprüft. §§ 21, 39, 60, 106 bis 111 nur soweit für die neuen Stellen nötig. Keine Rechtsprechungssuche zu §§ 84 bis 129 außer § 18.
