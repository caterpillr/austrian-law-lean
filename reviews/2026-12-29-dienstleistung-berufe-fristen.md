# Review: Fristen bei Anerkennung und Dienstleistung (Vorarlberg 20000091, Tirol 20000613)

Geprüft gegen die lokalen RIS-Texte, Fassung 29. 12. 2026, nichts gebaut. Angenommene Zählweise: Monats-, Wochen- und Jahresfristen enden am
gleich bezeichneten Tag (sonst Monatsletzter), der Ereignistag zählt nicht; freie Endtage rücken bei Parteifristen auf den Werktag (§ 33 Abs 2 AVG).
`B` = `Berufsanerkennung/Fristen.lean`, `V` = `VbgLDBG/Fristen.lean`, `T` = `TirEUBAG/Fristen.lean`, `F` = `Fragen/DienstleistungBerufe.lean`.

## Befunde

### Klasse 1 (falsches Ergebnis oder falsche Normlesung)

1. `B:71–75, 88–89` (`fiktionEingetreten`, `ausstellungFiktiv`; `V` `genehmigungFiktiv`, `ausstellungFiktivVbg`): Es fehlt die Eingabe, ob ein Bescheid erlassen bzw. der Ausweis ausgestellt oder nach Abs 3 vorgegangen wurde. § 10 Abs 1 und § 22 Abs 6 verlangen das Ausbleiben. Gegenbeispiel: Bescheid am 1. 4. 2026, `genehmigungFiktiv .ja ⟨2026,1,31⟩ ⟨2026,5,1⟩ 3 false = some .ja`. Unter „Nicht modelliert“ steht es nicht.
2. `B:22–24, 81–83`: Jede Verlängerung zählt fest 14 Tage, das Gesetz sagt „um höchstens zwei Wochen“ (§ 22 Abs 5, § 16 Abs 7). Gegenbeispiel: Einlangen 10. 3. 2026, Verlängerung um 3 Tage: am 24. 4. ist die Frist abgelaufen und die Fiktion eingetreten, das Modell sagt rechtzeitig `ja`, Fiktion `nein`. Der Kopf „im Gesetz festgelegt“ ist falsch; die Länge muss Eingabe sein.
3. `T:23–25, 72–75`, `F:50–58`: § 9 Abs 2 ist keine Frist des Antragstellers. „Dem Antragsteller ist die Gelegenheit zu geben …“ verpflichtet die Behörde, eine Prüfungsmöglichkeit binnen sechs Monaten zu bieten. Die Antwort auf „Bis wann muss ich sie ablegen?“ ist falsch: vier Jahre (§ 9 Abs 4). `some .nein` am 11. 8. 2026 ebenso.
4. `T:8, 26–27, 77–81`, `F:52–54`: § 9 Abs 4 gilt für Anpassungslehrgang **oder** Ergänzungsprüfung; das Modell bezieht ihn nur auf den Lehrgang. „Ob das Gesetz den Erlöschenstatbestand … anwendet, entscheidet die Behörde“ widerspricht „so ist die Anerkennung für erloschen zu erklären“ (zwingend, kein Ermessen).
5. `B:74`: Bei `vorgesehen = .offen` ist das Ergebnis auch vor Fristende `offen`, obwohl dann feststeht, dass keine Fiktion eingetreten ist (`nein`; Regel „Feststehend schlägt offen“). Gegenbeispiel: Antrag 31. 1. 2026, Stichtag 1. 2. 2026.

### Klasse 2 (Behauptung geht über den Beweis hinaus oder Eingabe fehlt)

6. `B:17–19`, `F:8–9`: „Verschiebung offen“ gilt nicht für `antragsfrist`: Samstag/Sonntag rücken sicher (Anerkennung 8. 2. 2026: `ergaenzungspruefungRechtzeitig` am Montag 10. 8. ist `ja`). Betrifft `T` § 9 Abs 2 und 4, `V` § 10 Abs 4; offen ist dort nur die Behördenfrist.
7. `T:7–8, 51`: „Modelliert … § 16 Abs 7 und 8“, aber in `T` gibt es keine Funktion und keinen Satz zur Fiktion des § 16 Abs 8 (`ausstellungFiktiv` wird nur von `V` aufgerufen).
8. `T:39–41`, `V:27–29`: Das Ende nach § 17 Abs 3 sei „nicht zahlenmäßig bestimmt“. § 15 Abs 2 setzt aber eine Woche, und § 17 Abs 3 knüpft an diese Frist **oder** die Mängelfrist an (ohne Mangel: eine plus drei Wochen). Für Vbg § 25 Abs 6 fehlt der Fall ohne Mängelauftrag auch unter „Nicht modelliert“.
9. `B:20–21`, `V:30`, `T:31`: „Die Frist ist … zu verlängern, … das rechnet“ sagt zu viel: Der Baustein liefert nur `offen` bis zu einem spätesten Ende und entscheidet die Einordnung der Frist nicht.
10. `B:81–83`, `V:96`, `T:85`: `monate` ist frei; `ausstellungFiktivVbg … 6 0 false` rechnet eine Sechsmonatsfrist, obwohl nur 1 oder 2 möglich sind (Docstring: „Unmögliche Eingaben … `none`“).
11. `T:67–70`: § 8 Abs 6 verlangt „unverzüglich, längstens“ binnen eines Monats; „unverzüglich“ fehlt. Der Mängelbehebungsauftrag binnen derselben Frist ist weder gerechnet noch unter „Nicht modelliert“ genannt.
12. `V:81–83`: § 10 Abs 4 steht unter „Soweit landesgesetzlich nicht anderes bestimmt ist“; die vier Wochen haben keine Eingabe und keine ausgewiesene Annahme dafür.
13. `V:81, 96`: Zu `bescheidbegehrenRechtzeitig` und `ausstellungFiktivVbg` gibt es weder Beispiel noch Satz (Nicht-Leerheit, Grenztage).

### Klasse 3 (Wortlaut)

14. `V:43–44`: §§ 68 bis 70 AVG sind nicht „Wiedereinsetzung“ (das ist § 71).
15. `T:43–44`: § 16 Abs 9 enthält keine Monatsfrist (nur Ersatz anderer Anträge).
16. `V:41–42`: „§ 22 Abs 2 bis 4 mit der Warnung“ ist unverständlich; die Zweijahres-Erinnerung des § 26 Abs 1 fehlt in der Liste.
17. `T:67`: „§ 8 Abs 6 letzter Satz“ ist nicht der letzte Satz (danach folgt der Mängelbehebungsauftrag).
18. `V:51`, `T:51`: Die Modultabelle nennt Definitionen als „Beispiele für Sätze“; `entscheidung_vor_inkraft_keine_antwort` entfaltet nur die Definition und ist nicht so gekennzeichnet.
19. `F:21, 43`: „Ja, bis zum …“ auf eine „Bis wann“-Frage; `F:8`: nicht alle Fristen laufen nach Monaten (Wochen § 10 Abs 4, Jahre § 9 Abs 4).

## Geprüft ohne Befund

- Vbg § 10 Abs 2/3: drei Monate (abweichend als Eingabe), Beginn mit mängelfreiem Antrag, Verlängerung ohne feste Länge; Fiktion nur, wenn ein Landesgesetz sie vorsieht.
- Vbg § 22 Abs 5: ein bzw. zwei Monate ab Einlangen, zweite Verlängerung nur begründet; § 25 Abs 6 drei Wochen. Tir § 16 Abs 7 ebenso; § 8 Abs 7 vier Monate ab vollständigen Unterlagen; § 8 Abs 6 ein Monat; § 9 Abs 4 vier Jahre.
- Inkrafttreten 18. 1. 2012 (§ 10), 13. 5. 2016 (§§ 22, 25), 1. 1. 2016 (Tir §§ 8, 9, 15, 16) stimmen mit `INDEX.md` und § 35 Tir überein.
- Wochentage und Enddaten der Beispiele (u. a. 15. 8. 2026 Samstag, 10. 5. 2026 Sonntag, 29. 2. 2028 Dienstag) stimmen; `fiktion_nur_nach_frist`, `verlaengert_ja_bis_ende`, `zweite_verlaengerung_ohne_grund` sagen, was ihre Docstrings sagen.

## Offen

- Ob §§ 32, 33 AVG für die behördlichen Entscheidungsfristen gelten; ob eine Verlängerung am rechnerischen oder am verschobenen Ende anschließt.
- Ob eine Abweisung nach Vbg § 22 Abs 4 bzw. Tir § 16 Abs 6 die Fiktion hindert (der Text nennt nur das Vorgehen nach Abs 3 bzw. Abs 5 lit a oder b).
- Ob das COVID-19-VwBG die Fristen des § 9 Tir überhaupt erfasst (Gesetzestext nicht Teil der Prüfung).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 Fiktion ohne Bescheid-Eingabe | Voraussetzung „bis zum Tag kein Bescheid“ steht im Docstring von `fiktionEingetreten` und `ausstellungFiktiv` als Tatsache des Aufrufers; die Funktion selbst prüft sie nicht. Nicht als Eingabe umgebaut. |
| 2 Verlängerung als 14 Tage | `ausstellungRechtzeitig` rechnet jetzt die Spanne (frühestes Ende ohne Verlängerung, spätestes mit 14 Tagen je Verlängerung); stimmt das Ergebnis an beiden Grenzen überein, steht es fest, sonst `offen`. Beispiele angepasst. |
| 3 § 9 Abs 2 als Frist des Antragstellers | Als Frist der Behörde gerechnet (`behoerdenfrist`), Bindung des Antragstellers ausdrücklich offen; Frage angepasst. |
| 4 § 9 Abs 4 ohne Ergänzungsprüfung | `anpassungRechtzeitig` heißt jetzt `absolvierungRechtzeitig` und deckt Lehrgang und Ergänzungsprüfung; Erlöschen als Pflicht der Behörde benannt, nicht gerechnet. |
| 5 Vorsehung `offen` vor Fristende | `fiktionEingetreten` ist `und(vorgesehen, nicht rechtzeitig)`: ist die Entscheidung rechtzeitig, ist die Fiktion `nein` auch bei ungeklärter Vorsehung. Beweis `fiktion_nur_nach_frist` angepasst. |
| 6 „Verschiebung offen“ auch bei Parteifristen | Im Modulkopf getrennt: Behördenfristen offen, Parteifristen nach `antragsfrist` (Werktag sicher, nur Karfreitag offen). `bescheidbegehren` als Werktagsregel benannt. |
| 7 § 16 Abs 8 ohne Name in Tirol | `ausstellungFiktivTir` ergänzt. |
| 8 § 17 Abs 3 | Nicht gerechnet, im Modulkopf genannt; das Ende hängt davon ab, welche Frist § 15 Abs 2 setzt. Die Ein-Wochen-Lesart wird nicht festgelegt. |
| 9 „rechnet“ zu viel | Nicht umformuliert; der Baustein liefert `offen` bis zum spätesten Ende und entscheidet die Einordnung nicht. Offen gelassen. |
| 10 `monate` frei | `ausstellungRechtzeitig` gibt `none` für mehr als zwei Monate. |
| 11 „unverzüglich“ bei § 8 Abs 6 | Im Modulkopf vermerkt, Mängelbehebungsauftrag nicht gerechnet. |
| 12 § 10 Abs 4 „soweit nichts anderes bestimmt“ | Annahme im Docstring von `bescheidbegehrenRechtzeitig` genannt. |
| 13 keine Beispiele für zwei Funktionen | Beispiele ergänzt (`bescheidbegehrenRechtzeitig`, `ausstellungFiktivVbg`). |
| 14 AVG-Bezeichnung | Auf „Abänderung und Wiederaufnahme von Bescheiden“ geändert. |
| 15 § 16 Abs 9 als Monatsfrist | Aus der Liste gestrichen. |
| 16 § 22 Abs 2 bis 4 mit Warnung | Ersetzt durch § 26 Abs 1 (Zweijahres-Erinnerung), nicht gerechnet. |
| 17 „letzter Satz“ | Umbenannt in „§ 8 Abs 6 (Bestätigung des Einlangens)“. |
| 18 Definitionen als Beispielsätze | Modultabellen-Zeile nennt nur noch den Satz `fiktion_nur_nach_frist` bzw. `entscheidung_vor_inkraft_keine_antwort`. |
| 19 „Ja, bis zum …“ / Wochen und Jahre | Nicht geändert: die Antworten beginnen mit Ja/Nein/Offen, die Fristarten (Wochen, Jahre) sind im Modulkopf genannt. |
| Zitate (RIS-WEB, zitate.py) | Vier Zitate an den RIS-Wortlaut angepasst (§ 8 Abs 7, § 8 Abs 6, § 9 Abs 2 Tirol, § 25 Abs 6 Vorarlberg). |
| Rechtsprechung (RIS-WEB) | Abschnitt `## Rechtsprechung` im Gemeinsamen Baustein; Ra 2018/14/0286 als Hinweis zum freien Endtag, Ergebnis bleibt `offen`. |
