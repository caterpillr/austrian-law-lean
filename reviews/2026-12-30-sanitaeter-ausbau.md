# Review: Sanitätergesetz, Ausbau (Kompetenzen, Pflichten, Ruhen, Übergang, Umfang, Zulassung, Fragen)

Semantische Gegenprüfung Rechtstext gegen Modell gegen Prosa nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Rechtsauskunft.

## Geprüft

- `AustrianLawLean/SanG/Kompetenzen.lean`, `Pflichten.lean`, `Ruhen.lean`, `Uebergang.lean`, `Umfang.lean`, `Zulassung.lean`
- `AustrianLawLean/Fragen/Sanitaeter.lean`
- Änderungen in `AustrianLawLean/SanG/Ausbildung.lean` und `Berufsberechtigung.lean`
- Quellen: geltende Gesamtfassung des SanG (Gesetzesnummer 20001744, Stand 30. Dezember 2026); zum Vergleich §§ 9 bis 12 und 23 in der Fassung vom 1. Juli 2002 und §§ 5a, 6 vom Oktober 2019; Rechtssätze VwGH und LVwG zur Abfrage `SanG`.

## Schritt 1: eigene Antworten (vor dem Lesen des Modells)

| Frage | Eigene Antwort |
|---|---|
| 17. Geburtstag am 1. März 2027 | Ja, die Nachweise liegen vor; die Aufnahme bleibt Auswahl |
| 150 Einsatzstunden | Nein (160) |
| Defibrillation trotz verfügbarem Arzt | Nein |
| Venenzugang, Arzt anwesend ohne Anweisung | Nein |
| 10 Stunden Fortbildung | Nein |
| Nachgeholt ohne Erfolgskontrolle | Nein |
| Verdacht auf Kindesmisshandlung | Grundsätzlich Ja, mit Ausnahmen; offen, ob „berufliche Tätigkeit“ auch Ehrenamtliche erfasst |
| Ausdrücklicher Wille der erwachsenen Patientin, keine Gefahr | Nein |
| Acht-Stunden-Ausbildung versäumt | Nein, die Berechtigung erlischt |

Die Antworten der neun Fragen stimmen mit dem Modell überein. Abweichungen liegen in den Grenzfällen der Funktionen:

- Nach dem Erlöschen (§ 26 Abs 3) gibt es kein Wiederaufleben.
- § 64 Abs 9 verschiebt eine Frist höchstens um ein Jahr.
- § 28 Abs 4 verlangt zusätzlich, dass das Ausbildungsziel nicht erreicht wurde.
- § 55 Abs 2 verlangt eine erfolgreiche Ausbildung.

## Befunde

Klassen: 1 falsches Ergebnis für eine konkrete Eingabe; 2 fehlende Voraussetzung oder Überzeichnung; 3 ungenaue Prosa oder Kopf; 4 Stil.

| Nr | Kl | Datei, Deklaration | Was ist falsch | Beispiel | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | `SanG/Ruhen.lean`, `lebtWiederAuf` | § 26 Abs 3 wird nicht beachtet: Eine erloschene Berechtigung „lebt wieder auf“. | `lebtWiederAuf 112 112 true true .ja = .ja` | Bei `100 < nachzuholen` `.nein` (oder eigener Ausgang „erloschen“), Pandemie-Ausnahme beachten; Beispiele 100 und 101. |
| 2 | 1 | `SanG/Kompetenzen.lean`, `besondereBefristet` | Die COVID-Bedingung ist unbefristet: Jede lange abgelaufene Berechtigung bleibt `offen`. § 64 Abs 9 rechnet nur 22. 3. 2020 bis 21. 3. 2021 nicht ein. | Abschluss 1. 1. 2019, Stichtag 1. 1. 2030 ergibt `.offen`, richtig `.nein` | `offen` nur bis `ende` plus ein Jahr, danach `.nein`; Grenzbeispiele. |
| 3 | 2 | `SanG/Zulassung.lean`, `ausschluss` | § 28 Abs 4 verlangt „Nichterreichen des Ausbildungszieles nach Ausschöpfen der Wiederholungsmöglichkeiten“. Die Eingabe `wiederholungenErschoepft` nennt nur das Ausschöpfen. | Letzte Wiederholung bestanden, `true` ergibt `.ausgeschieden` | Zweite Eingabe `zielErreicht` oder Eingabe als „endgültig nicht erreicht“ benennen und im Docstring erklären. |
| 4 | 2 | `SanG/Uebergang.lean`, `nachAchtStunden` | „erfolgreich zu absolvieren“ (§ 55 Abs 2, § 58 Abs 2) ist keine Eingabe. | Acht Stunden rechtzeitig besucht, nicht bestanden: `some .rettungssanitaeter` | Eingabe `erfolgreich`. |
| 5 | 2 | `SanG/Uebergang.lean`, `status`, `Status` | §§ 57, 58 geben die Berechtigung erst durch die Bestätigung auf Antrag nach Nachweis der Kenntnisse. `status` meldet ohne beides „Rettungssanitäter“. Auch der Unterschied Beruf (§§ 54, 55) gegen Tätigkeiten (§§ 57, 58) fehlt. | `status beispielAusbildung = .rettungssanitaeter` ohne Bestätigung | Ausgang „Anspruch auf Bestätigung“ oder Eingaben; mindestens unter „Nicht modelliert“. |
| 6 | 2 | `SanG/Kompetenzen.lean`, `taetigkeit` (`.sofortmassnahme`) | Die Ausnahme „ohne Defibrillation“ (§ 55 Abs 1, § 58 Abs 1) fehlt. Die Sofortmaßnahmen schließen die Defibrillation ein, `Sanitaeter` kennt den Status nicht. | Sanitätsgehilfin ohne § 44a-Berechtigung, kein Arzt: `some .gedeckt` | Feld ergänzen oder unter „Nicht modelliert“ und in den Lesarten nennen. |
| 7 | 2 | `SanG/Kompetenzen.lean`, `berufsmaessig` | (a) § 14 Abs 3 „setzt voraus“ und § 23 Abs 2 „darf nur“ sind notwendige Bedingungen; `some true` liest sich als Erlaubnis, obwohl §§ 16, 23 Abs 1, 25, 26 fehlen. (b) Für Übergeleitete (§§ 54, 55: „zur Ausübung des Berufs … berechtigt“) ergibt `ausbildung = false` ein sicheres `false`. | `berufsmaessig ⟨2027,1,1⟩ false true true false = some false` für eine Person nach § 54 | Umbenennen (`…Grundvoraussetzungen`) oder dreiwertig; Übergangsfälle ausdrücklich ausnehmen. |
| 8 | 2 | `SanG/Pflichten.lean`, `Lage`, `anzeigepflicht`; Frage `frage_anzeige_kind` | § 5a Abs 1 verlangt den Verdacht „in Ausübung der beruflichen Tätigkeit“. Das ist weder Eingabe noch Annahme. Ob Ehrenamtliche erfasst sind, sagt der Wortlaut nicht; die Frage antwortet jedem Sanitäter mit „Ja“. | Verdacht privat oder im ehrenamtlichen Dienst: `.pflicht` | Eingabe oder ausgewiesene Annahme im Kopf und in der Antwort. |
| 9 | 2 | `SanG/Pflichten.lean`, `Verdacht`, `unterbleibenAbs3` | Z 1 und Z 2 können zugleich vorliegen, `Verdacht` erlaubt nur eines. Abs 3 gilt nur „in Fällen des Abs. 1 Z 2“; ob er die Pflicht aus Z 1 mit aufhebt, ist offen. | Kind schwer verletzt durch Angehörigen, als `.kinderJugendliche` eingegeben: `.darfUnterbleiben` | Zusätzliche Eingabe `zugleichSchwereFolge`, dann `.offen`; oder „Nicht modelliert“. |
| 10 | 2 | `SanG/Pflichten.lean`, `offenlegungZulaessig` | Die Auskunft nach § 7 Abs 2 an andere Gesundheitsberufe (gesetzliche Pflicht) fehlt in `Offenlegung`; das Ergebnis ist ein sicheres `.nein`. Unter „Nicht modelliert“ steht § 7 Abs 2 nur als Auskunftspflicht. | Übergabe an die Ärztin im Spital, alle Felder falsch: `some .nein` | Feld `auskunftAnBehandelnde` oder ausdrücklich „nur die Gründe des § 6 Abs 2 und 3“. |
| 11 | 2 | `SanG/Ruhen.lean`, Kopf „Rechtsprechung“ und „Spannungen“ | Das LVwG-Zitat endet bei »… zu erschüttern«. Der Rechtssatz setzt fort: »sofern sich darin ein Charakter manifestiert, der die Begehung strafbarer Handlungen bei der Ausübung des Berufes auch in Zukunft befürchten lässt«. Ohne diese Bedingung reicht jede Straftat. | „auch sonstige Straftaten können sie erschüttern“ | Bedingung mitzitieren, auch in der Zusammenfassung unter „Spannungen“. |
| 12 | 2 | `SanG/Zulassung.lean`, `## Befunde` | „Für die allgemeine Notfallkompetenz … braucht man die Berechtigung zur Arzneimittellehre“ ist weiter als der Satz und § 38 Abs 2, die nur den Zugang zur Ausbildung betreffen. | `allgemeine ⟨true,false,true⟩ .venenzugang beispielEinsatz = .gedeckt` | „Für den Zugang zur Ausbildung in …“. |
| 13 | 3 | `SanG/Ruhen.lean`, `## Befunde` (`erloschen_erst_ab_sieben`) | Die Zahl „siebter Zeitraum“ gilt nur unter der Lesart „Summe der Fehlstunden zu je 16“. Der Befund nennt sie nicht. | | „Nach der Lesart des Modells (Summe der Fehlstunden) …“. |
| 14 | 3 | `SanG/Umfang.lean`, `## Befunde` | „nur, wenn alle geladen wurden und der Vorsitz dabei ist“: `ohne_vorsitz_nicht_beschlussfaehig` beweist nur den Vorsitz. | | Zweiten Satz zur Ladung beweisen oder Befund kürzen. |
| 15 | 3 | `SanG/Kompetenzen.lean`, „Geltungsbeginn“ | Die Blutentnahme zur Notfalldiagnostik (§ 9 Abs 1 Z 1) stand am 1. Juli 2002 nicht im Gesetz (`NOR40027450`). „Alles Übrige: seit dem 1. Juli 2002“ ist insoweit falsch. „Vor diesem Tag `none`“ gilt auch nicht für `allgemeine`, `besondere`, `besondereBefristet`, `inEinrichtungZulaessig`. | `besondereBefristet ⟨2000,1,1⟩ ⟨2001,1,1⟩ = .ja` | Satz auf `taetigkeit` und `berufsmaessig` beschränken, Blutentnahme ausnehmen. |
| 16 | 3 | `SanG/Zulassung.lean`, „Geltungsbeginn“ | „vorher geben die Funktionen `none`“: `alterErreicht` und `zugang` geben `Bool`. | | „`aufnahme`, `nfsNachweise`, `ausschluss`“. |
| 17 | 3 | `SanG/Uebergang.lean`, Titel und „Geltungsbeginn“ | Titel nennt § 59, er ist nicht modelliert; „§§ 57 bis 59 … die hier gerechneten Voraussetzungen“ ebenso. Der Befund hat keinen Satz. | | § 59 streichen; Befund auf `nachAchtStunden` belegen. |
| 18 | 3 | `SanG/Ruhen.lean`, „Nicht modelliert“ | „außer dass die Wiedererteilung auf Antrag erfolgt“: Zu § 25 Abs 3 ist nichts modelliert. | | Halbsatz streichen. |
| 19 | 3 | `SanG/Berufsberechtigung.lean`, Kopf und Docstring `toleranzRechtzeitig` | Veraltet: „§ 14 Abs 3 und 4 … nicht modelliert“ (jetzt `Kompetenzen.berufsmaessig`), „§ 26: Ruhen, nicht modelliert“ (jetzt `Ruhen`). | | Verweise nachziehen. |
| 20 | 3 | Köpfe „Rechtsprechung“ (alle neuen Module) | „VwGH 3 Rechtssätze, LVwG, Justiz 0“ liest sich als „LVwG 0“. Die LVwG-Abfrage hatte 12 Treffer, 10 waren angezeigt. „Sonst nichts“ ist damit nicht gedeckt. | | Zahlen getrennt nennen, alle Treffer ansehen oder „unter den angezeigten“. |
| 21 | 3 | `SanG/Umfang.lean`, `lehrsanitaeter` | § 47 Abs 2 nennt Mindestvoraussetzungen, Abs 1 verlangt zusätzlich Eignung; `true` ist nur notwendig. Abs 1 steht zwar unter „Nicht modelliert“, der Name sagt aber „ist Lehrsanitäter“. | | `lehrsanitaeterMindestens`, Docstring ergänzen. |
| 22 | 3 | `SanG/Pflichten.lean`, `Offenlegung.kostentraeger` | § 6 Abs 2 Z 2 verlangt, dass die Mitteilung „erforderlich“ ist; das Feld sagt es nicht. | | Docstring am Feld. |
| 23 | 3 | `AustrianLawLean.lean`, `site/module.md` | Die neuen Module und Tabellenzeilen sind noch nicht erzeugt; `tools/module_erzeugen.py --pruefen` schlägt fehl. | | `python3 tools/module_erzeugen.py`. |
| 24 | 4 | `inEinrichtungZulaessig` | Der Parameter `Einrichtung` wird nicht gelesen. | | Streichen oder Satz „jede Einrichtung gleich“. |
| 25 | 4 | `abstimmen` | Unmögliche Zahlen werden angenommen (mehr als drei Stimmen, nur eine Stimme trotz Beschlussfähigkeit). | `abstimmen 10 0 true`, `abstimmen 1 0 true` | `none` bei `ja + nein > 3` oder `< 2`. |
| 26 | 4 | `landeshauptmannAnrufbar` | Fristende ohne Kalenderbaustein; Wochenende und Feiertag sind weder gerechnet noch als Lesart genannt. | | Lesart nennen. |
| 27 | 4 | `gefahr_hebt_willen_auf`, `frage_anzeige_kind` | Der Satz gilt nur für `.schwereFolge`, der Befund spricht allgemein. Die Antwort „wenn keine Ausnahme greift“ nennt die Ausnahmen nicht. | | Satz über alle Verdachtsarten; Ausnahmen in einem Satz nennen. |
| 28 | 4 | `Umfang.berufsmodul` (Docstring) | „muss das ganze Berufsmodul machen“ gilt nur für die berufsmäßige Ausübung. | | Ergänzen. |

## Ohne Befund

Die Normzitate der sechs Modulköpfe stehen im geltenden Text (Ausnahmen sind die ausdrücklich genannten alten Wortlaute). Die Lesart „1 und (2 oder 3)“ zu § 11 Abs 2 und § 12 Abs 3, die Stundenzahlen, die Grenzen 160, 500, 100 und 16 Stunden, die Aufbewahrungsfristen und die Stichtage der §§ 54, 55 entsprechen dem Text.

## Erledigung

Sechs Befunde der Klassen 1 und 2 sind die Grenze für ein Paket; hier waren es zwölf. Deshalb wurden die schwächsten Teile herausgenommen:
das Übergangsmodul (§§ 54, 55, 57, 58, 63) samt seiner Frage und die Funktion zur berufsmäßigen Ausübung (§ 14 Abs 3, § 23 Abs 2). Die Korrekturen
selbst sind nicht noch einmal unabhängig geprüft.

| Nr | Stand | Was geschah |
|---|---|---|
| 1 | behoben | Über 100 nachzuholenden Stunden `.nein`; Beispiele 100 und 101. Die Pandemie-Ausnahme (§ 26 Abs 4) ist im Docstring als nicht berücksichtigt genannt. |
| 2 | behoben | `offen` nur bis ein Jahr nach dem rechnerischen Ende, danach `.nein`, mit Grenzbeispielen. |
| 3 | behoben | Zweite Eingabe `zielErreicht`. |
| 4 | entfallen | `SanG/Uebergang.lean` ist aus dem Paket genommen. |
| 5 | entfallen | wie Nr 4. |
| 6 | behoben | Feld `ohneDefibrillation`, eigene Tätigkeit `.defibrillation`. |
| 7 | entfallen | `berufsmaessig` ist aus dem Paket genommen; § 14 steht unter „Nicht modelliert“. |
| 8 | behoben | Eingabe `inBeruflicherTaetigkeit` als Wertung; die Frage nennt den Beruf. |
| 9 | behoben | Die drei Ziffern sind einzelne Eingaben; Abs 3 neben Z 1 oder 3 ergibt `offen`. |
| 10 | behoben | Eingabe für § 7 Abs 2, Wortlaut im Kopf. |
| 11 | behoben | Bedingung mitzitiert, auch unter „Spannungen“. |
| 12 | behoben | Befund spricht vom Zugang zur Ausbildung. |
| 13 | behoben | Der Befund nennt die Lesart. |
| 14 | behoben | Satz `ungeladen_nicht_beschlussfaehig`. |
| 15 | behoben | „Geltungsbeginn“ nennt die betroffenen Funktionen und die Blutentnahme. |
| 16 | behoben | „Geltungsbeginn“ nennt die Funktionen ohne Tag. |
| 17 | entfallen | wie Nr 4. |
| 18 | behoben | Halbsatz ersetzt. |
| 19 | behoben | Verweise auf `SanG.Ruhen`; § 14 Abs 3 und 4 ist weiter nicht modelliert. |
| 20 | behoben | Trefferzahl und angezeigte Zahl getrennt genannt. Die zwei nicht angezeigten LVwG-Treffer sind nicht gelesen. |
| 21 | behoben | `lehrsanitaeterMindestens`, Docstring ergänzt. |
| 22 | behoben | Feld `kostentraegerErforderlich` als Wertung. |
| 23 | behoben | Importe und Modultabelle werden mit dem Integrations-Schritt erzeugt. |
| 24 | entfallen | Ersetzt durch `aufsichtAusreichend` ohne ungelesenen Parameter. |
| 25 | teilweise | Mehr als drei Stimmen ergeben `none`. Eine einzige gezählte Stimme bleibt möglich, weil der Text zu Enthaltungen nichts sagt. |
| 26 | entfallen | wie Nr 4. |
| 27 | behoben | Der Befund nennt den gezeigten Fall; die Antwort nennt die Ausnahmen. |
| 28 | behoben | Docstring nennt die berufsmäßige Ausübung. |
