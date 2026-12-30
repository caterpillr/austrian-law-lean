# Semantische Prüfung: Kärntner Chancengleichheitsgesetz und Vorarlberger Chancengesetz (29. 12. 2026)

Dateien: `KtnChancG/Leistungen.lean`, `VbgChancG/Integrationshilfe.lean`, `Grundlagen/LandesChancengleichheit.lean`, `Fragen/ChancengleichheitLaender.lean` (unter `AustrianLawLean/`). Quellen: `Krnt-20000218.txt`, `Vlbg-20000414.txt`.

## Schritt 1 (nur Gesetzestext, vor Kenntnis des Modells)
a) Sechs Monate ab Verlegung (§ 5 Abs 11 nimmt Abs 9 aus), nur Obergrenze; bei Verlegung 15. 3. 2027 und anderem Land ab 1. 12. 2027 endet die Leistung am 15. 9. 2027 (§ 902 ABGB; auch 14. 9. vertretbar); „danach“ bleibt auslegungsbedürftig.
b) Leistung bis einschließlich Monatsende, wenn das andere Land erst ab diesem Zeitpunkt leistet: letzter Tag 31. 5. 2027.
c) Ohne Einzelarbeitsplatz: 1. 6. 2027; mit Einzelarbeitsplatz (1. 3. 2027): nach sechs Monaten, also 2. 9. 2027 (Fristende 1. 9.; 1. 9. vertretbar); Vbg § 6 Abs 3 und 5 gleich.
d) Die 50 vH sind eine Gesamtgrenze je Betrag, in Stufen erreicht („weitergehende Kürzung“ nur ausnahmsweise), nicht 50 vH je Kürzung.
e) Ermahnung nur bei lit b, c und d.
f) Höchstens 25 vH, bis Wert des Vermögens abzüglich Freibetrag erreicht ist, längstens zehn Jahre Kürzung (nicht ab der Schenkung); entfällt bei Glaubhaftmachung oder sozialer Härte.
g) Ab einem errechneten Betrag von fünf Euro monatlich (einschließlich genau 5 Euro).
h) Erste und zweite Person 70 vH, ab der dritten 45 vH; Summe nach Abs 4 gleichmäßig auf die Volljährigen verteilt; keine Rundungsregel im Gesetz.
i) Österreicher und Asylberechtigte, sonst dauerhaft Niedergelassene mit fünf Jahren; vorher nur, soweit Völker- oder Unionsrecht es zwingend gebietet; Ausschlüsse Abs 5, Nachsicht Abs 6.
j) Ja: Minderjährige ohne Hauptwohnsitz im Inland mit Aufenthalt in Vorarlberg, oder Fälle des § 6.
k) 1. September 2006.

## Befunde (Klasse 1 falsches Ergebnis, 2 Grenze/Rechnung, 3 Prosa, 4 Form)
- **1** `haushaltVolljaehrig` (Beispiel und Prüfblatt: dritte Person 450 €): § 8 Abs 4 fehlt: „Die sich aus Abs. 2 lit. b ergebende Summe ist rechnerisch auf alle volljährigen leistungsberechtigten Personen in der Haushaltsgemeinschaft gleichmäßig aufzuteilen.“ Bei drei Personen und 1 000 € bekommt jede (700+700+450)/3, nicht 700/700/450; die ‚Position‘ ist keine Lesart des Gesetzes. Auch unter ‚Nicht modelliert‘ fehlt Abs 4.
- **1** `wegzug`, Zweig ohne Einzelarbeitsplatz (Ktn § 5 Abs 11, Vbg § 6 Abs 4): „sofern das andere Land erst ab diesem Zeitpunkt vergleichbare Leistungen gewährt“; der einzige Bezug ist „bis zum Ende des Monats der Verlegung“. Leistet das andere Land ab 10. oder 15. 5. (Verlegung 10. 5.), ist die Bedingung nicht erfüllt, das Modell gibt `bisTag 31. 5.` (Doppelbezug beider Länder). Richtig: Bedingung ab Monatsende, sonst mindestens `offen`. Kopf, Befund ‚Tag der Verlegung zählt mit‘ und Beispiel betroffen.
- **1** `zuzugBeginn`, `frage_vchg_zuzug`: keine Gegenseitigkeit, keine Fassung. „Die Abs. 8 bis 12 gelten nur insoweit, als mit dem jeweils betroffenen Bundesland Gegenseitigkeit besteht.“ (Vbg § 6 Abs 6 gleich). Ohne Gegenseitigkeit gibt es keine Wartezeit, die Funktion rechnet sie trotzdem; bei offener Gegenseitigkeit müsste `offen` kommen.
- **1** `kuerzungZulaessig .nichtSparsam`, `frage_kchg_kuerzung`: lit b verlangt zusätzlich „und die Gewährung von Sachleistungen nicht zielführend ist“. Keine Eingabe; `ja` und die Antwort ‚Mit Ermahnung zulässig‘ sind zu weit.
- **1** `kuerzungZulaessig`: Abs 1 erlaubt nur die Beschränkung „auf das für die unmittelbare Bedarfsdeckung unerlässliche Ausmaß“, Abs 4 verlangt „stufenweise“. Mit `ausnahme = .ja` ist eine Kürzung um 100 % `ja`; eine sofortige Kürzung um 50 % ebenfalls. Beides ist weder Eingabe noch als Annahme genannt.
- **1** `VbgChancG.voraussetzung`, `voraussetzung_nein_ohne_wohnsitz`: liefert sicheres `nein`, obwohl § 13 Abs 2 zulässt: „Die Landesregierung kann in der Verordnung folgende Ausnahmen von den in § 5 Abs. 1 normierten Voraussetzungen zulassen“ (lit a bei Härtefällen, lit b nach Unionsrecht). Weder Eingabe noch Vorbehalt.
- **2** Sechsmonatsfrist (`wegzug` Einzelarbeitsplatz, `zuzugBeginn true`): Das Modell endet am Vortag (15. 3. → 14. 9.) und beginnt nach Zuzug am 1. 3. schon am 1. 9. Nach der üblichen Zählung (§ 902 ABGB) ist der letzte Tag der 15. 9. bzw. Beginn der 2. 9.; bei Monatsende wird die Klemmung nochmals um einen Tag verkürzt (31. 8. 2027 → 28. 2. statt 29. 2. 2028). Die Beispiele legen eine offene Lesart fest (AGENTS: Fristen über `Grundlagen/Fristende`, offene Enden als `offen`).
- **2** `nichtNurVoruebergehend` zählt anders als `wegzug`: dort sind sechs Monate ab 1. 1. am 30. 6. um, hier gilt Ende 1. 7. noch als nicht „mehr als“ sechs Monate. Eine der beiden Zählweisen ist falsch oder die Frage ist `offen`; die Befundzeile in Vbg legt sie fest.
- **3** Kopf und Tabelle in `LandesChancengleichheit` schreiben Vbg § 6 Abs 2 „höchstens“ zu und sagen, der Unterschied liege nur in der Bezeichnung der Arbeit. Vbg lautet „wird Integrationshilfe durch weitere sechs Monate hindurch geleistet“, ohne „höchstens“ und ohne „nur dann“; `offen` für einen Beginn dazwischen ist dort eigens zu begründen.
- **3** `frage_kchg_verlegung`: ‚Ja, bis einschließlich 9. November‘ setzt `durchLeistungBedingt = .nein` voraus (sonst § 5 Abs 8), nennt das nicht, und gibt die Obergrenze „höchstens“ als festes Ende aus. Datum siehe Befund zur Frist.
- **3** Befund ‚Kürzung um höchstens die Hälfte‘: ‚prüft die Summe‘ und ‚mehrere Stufen werden nicht zusammengerechnet‘ widersprechen sich; einzeln übergebene Stufen zu je 40 % sind `ja`, obwohl die 50 vH eine Gesamtgrenze sind.
- **3** `vermoegenKuerzung`: Docstring und `ausloeser` nennen nur das Zeitfenster; es fehlen „seine soziale Notlage selbst herbeigeführt“ bzw. „und hierdurch die soziale Notlage verstärkt oder verlängert“; im Satz zum Auslöser fehlt auch das Nichtantreten eines Erbes. Die Wertgrenze steht unter ‚Nicht modelliert‘ als ‚letzter Satz‘, sie steht in Satz 1.
- **3** `Ktn`-Kopf: ‚2000 %‘ als vermuteter Tippfehler ist Spekulation ohne Beleg. `lit c` (Vbg): das zweite „oder die Finanzierung nicht anderweitig sichergestellt werden kann“ ist still als Teil einer Bedingung gelesen. `wegzug`-Docstring sagt ‚am Tag der Verlegung‘, geprüft wird der gesonderte `stichtag`.
- **3** ‚Nicht modelliert‘ (Ktn) nennt § 8 Abs 4, 5, 7, 8 und 9 nicht; Abs 7 (Erhöhung 10/7 vH) und Abs 8 (keine Haushaltsgemeinschaft in betreuten Wohnformen) ändern die ausgegebenen Beträge.
- **4** `ausschluesse = [.ohneAufenthalt]` gibt `offen`, obwohl § 5 Abs 1 nicht nachsehbar ist. `haerte` fasst zwei Entfallsgründe in einer Wertung. `vermoegenKuerzungEnde` ohne Beispiel oder Satz. Köpfe verweisen auf Dateien außerhalb des Repositorys (`state/…`, ‚PR-Hinweise‘, ‚Modulkopf der Arbeitsnotizen‘). `frage_vchg_zuzug` beantwortet eine ‚Ab wann‘-Frage mit ‚Nein‘.

## Prüfblatt Tabelle 4
Abweichungen von Schritt 1: Zeile 1 (14. 9. statt 15. 9.), Zeile 2 (Beginn am Verlegungstag erfüllt „erst ab diesem Zeitpunkt“ nicht), Zeile 5 (1. 9. statt 2. 9.), Zeile `haushaltVolljaehrig` dritte Person (450 € übergeht Abs 4). Die übrigen stimmen.

## Fazit
Die Module können so nicht bleiben: mindestens die Befunde der Klassen 1 und 2 sind vorher zu beheben.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Klasse 1, § 8 Abs 4 (gleichmäßige Verteilung der Summe nach lit b) | `haushaltVolljaehrig` entfernt; § 8 Abs 2 lit b und Abs 4 stehen unter „Nicht modelliert“ |
| Klasse 1, Wegzug ohne Einzelarbeitsplatz bei späterem Beginn des anderen Landes | `wegzug` Abs 11: nur bei gleichem Tag `bisTag (Monatsende)`, bei späterem Beginn `offen` |
| Klasse 1, Zuzug ohne Gegenseitigkeit und ohne Fassung | Zuzugsfunktion (`zuzugBeginn`) aus dem Paket genommen; Zuzug steht unter „Nicht modelliert“ |
| Klasse 1, § 6a lit b ohne Bedingung „Sachleistungen nicht zielführend“ | § 6a aus dem Paket genommen (Vorbehalt, Befund bleibt offen) |
| Klasse 1, § 6a Abs 1 „unerlässliches Ausmaß“, Abs 4 „stufenweise“ | § 6a aus dem Paket genommen |
| Klasse 1, Vbg § 5 Abs 1 und Verordnung § 13 Abs 2 | Vorarlberg-Modul aus dem Paket genommen |
| Klasse 2, Frist endet am Vortag (gegenüber § 902 ABGB) | Lesart bleibt, im Kopf ausgewiesen; offener Punkt im PR |
| Klasse 2, `nichtNurVoruebergehend` zählt anders als `wegzug` | Funktion mit dem Vorarlberg-Modul entfernt |
| Klasse 3/4 Vorarlberg, Frage zu Gegenseitigkeit | Vorarlberg aus dem Paket; die Kärnten-Frage nennt die Annahme (Gegenseitigkeit besteht) ausdrücklich |
| Klasse 3/4 übrige Docstring- und Kopffehler | teilweise erledigt (Quellenangaben, Zitatformen, Befunde auf den Ktn-Teil gekürzt); nicht jede Kleinigkeit einzeln nachgeprüft |

Der Review war vor dieser Kürzung; die Zahlen im Bericht beziehen sich auf den früheren Stand (Vorarlberg, § 6a, § 8 lit b).
