# Review: S.KBBG (Salzburg), Gruppen, Personal, Betrieb (27. 12. 2026)

Unabhängige Gegenprüfung: zuerst Normtext und Signaturen, dann Code. Kein Build. Inoffiziell, keine Rechtsauskunft.
`S/` = `AustrianLawLean/SbgKBBG/`. Zusätzlich im RIS gelesen: §§ 4, 5, 21 (auch Fassungen 1. 2. 2026 und 1. 12. 2025), 24, 57a, 80.

## Klasse 1: falsches Ergebnis

1. `S/Gruppen.lean`, `Kinder.gezaehlt`, `doppelmerkmal_offen`; `frage_salzburg_doppelmerkmal`; Befund 2: Ein Kind unter drei kann nicht „Kind mit IE-Bedarf“ sein. § 21 Abs 2: Die Feststellung „wird frühestens mit der Vollendung des 3. Lebensjahres wirksam“; § 4 Z 16 kennt daneben nur den sonderpädagogischen Förderbedarf nach § 8 SchPflG (Schulpflichtige). `einhaltung … .alterserweitert ⟨14,0,0,1⟩` gibt `offen`, das Kind zählt nur wegen des Alters doppelt (16, `ja`). Vorschlag: `u3ie` streichen; die Frage mit „Zweifach, die inklusive Entwicklungsbegleitung wirkt frühestens ab drei“ beantworten.
2. `S/Gruppen.lean`, `schulpflichtigeAeg`: `true 13 0` gibt `some true`. § 19b Abs 6 Satz 2 nimmt nur die „Betreuung von Volksschulkindern“ an schulfreien Tagen und in den Hauptferien aus; für ältere Schulpflichtige (bis 14) bleibt die 11. Vorschlag: Volksschulkinder und übrige Schulpflichtige getrennt eingeben, in den Ferien nur die übrigen gegen 11 prüfen.
3. `S/Personal.lean`, `kleinkindZusatz`, `aegZusatz`; Befund 1: Es fehlt § 26 Abs 1 und 2 letzter Satz: „In Zeiten, in denen nur ein Teil der Kinder anwesend ist, richtet sich die Anzahl der erforderlichen Personen nach der Zahl der anwesenden Kinder“ (Abs 2: „unter drei Jahren“). Bei sieben Gruppen und fünf anwesenden Kindern verlangt das Modell vier Zusatzpersonen. Nicht unter „Nicht modelliert“. Vorschlag: Eingabe „alle Kinder anwesend“; bei Teilanwesenheit `none` oder nur die Staffel als Obergrenze ausweisen.
4. `S/Betrieb.lean`, `umwandlung`: `false true .ja` gibt `ja` ohne Aufsichtsbehörde. § 16a Abs 3: „kann jedoch mit Zustimmung der Aufsichtsbehörde auch darüber hinaus verlängert und … in einen Ausschluss umgewandelt werden“. Die Zustimmung steht vor beiden Verben. Vorschlag: Eingabe `zustimmungAufsicht` (oder ausgewiesene Lesart mit `offen`).

## Klasse 2: fehlend oder überzogen

5. `S/Gruppen.lean`, `hoechstzahl`, `schulpflichtigeAeg`: § 82 erlaubt „um bis zu zwei Kinder“; das Modell addiert zwei Zähleinheiten. Zwei zusätzliche Kinder unter drei (AEG, Sommer 2026: 10 unter drei = 20 > 18) sind dann `nein`, nach der Kopfzählung zulässig. Die Lesart steht nirgends. Vorschlag: beide Zählungen rechnen, bei Abweichung `offen`.
6. `S/Gruppen.lean`, `schulkinderImKindergarten`, `aufnahmeKindergarten`: An schulfreien Tagen und in den Hauptferien sind mehr als sieben Volksschulkinder (Konzept) bzw. jüngere und mehr als zwei Kinder unter drei möglich (§ 19c Abs 6). Die Funktionen sagen dann `false` bzw. `nein`; der Kopf nennt Abs 6 als nicht modelliert, die Funktionen haben weder Eingabe noch Annahme. Vorschlag: Eingabe `ferien` mit `none`.
7. `S/Gruppen.lean`, `aufnahmeKlein`, `aufnahmeKindergarten`: 100 Monate alt ergibt in der Kleinkindgruppe `ja`, ebenso ein Schulkind im Kindergarten. §§ 19a Abs 1, 19b Abs 1, 19c Abs 1 setzen Höchstgrenzen. Der Kopf nennt das, „ja“ bleibt zu stark. Vorschlag: außerhalb der Altersspanne `none`.
8. `S/Betrieb.lean`, `suspendierungDauer`: `some true` ohne die Voraussetzung „außergewöhnliche, nicht vertretbare Gefährdung“; auch die Einbindung vor jeder Suspendierung und die Stellungnahme des Mobilen Beratungsteams fehlen, ebenso in „Nicht modelliert“. Vorschlag: Eingabe oder Annahme im Docstring und Kopf.
9. `S/Personal.lean`, `vertretung`: Bei § 25 Abs 5 und § 25a Abs 4 Z 3 entscheidet der Code, dass Volljährigkeit nicht nötig ist (`⟨false,false,6,true⟩` gibt `some true`). Offene Lesart ohne Kopfeintrag; § 29 wurde hierfür nicht ausgewertet. Vorschlag: bei Minderjährigen `none`. Ebenso ungenannt: `!fachkraftVerfuegbar` wird auch für Abs 5 und Z 3 verlangt, der Text sagt es nur in Abs 4 Z 2.

## Klasse 3: geringfügig

10. `S/Betrieb.lean` `widerruf`, `S/Personal.lean` `vertretung`: Der Fassungsbeginn wird nur am `stichtag` geprüft. `widerruf ⟨2026,1,1⟩ … ⟨2025,9,1⟩ ⟨2025,10,1⟩` antwortet für eine Erklärung vor der Fassung. Vorschlag: auch `erklaert` bzw. `beginn` prüfen.
11. `S/Betrieb.lean`, `widerruf`, `widerruf_grenzen`: „während der ersten drei Monate“ ab 14. 9.: ob der 14. 12. noch dazugehört, ist offen (Zählung ab erstem Betreuungstag: bis 13. 12.). Die Lesart steht nur im Docstring, der Satz legt sie fest. Vorschlag: am Randtag `none` oder Gegenlesart mit Satz.
12. `S/Personal.lean`: Die Verordnungsermächtigung am Ende von § 26 Abs 5 (Fachkräftemangel) fehlt in „Nicht modelliert“. `auffrischungRechtzeitig` antwortet ohne `oeffentlich`, obwohl § 33 im Unterabschnitt für öffentliche Rechtsträger steht (anders `fortbildungMindest`).

## Klasse 4: Prosa

13. `S/Betrieb.lean`, „Nicht modelliert“: § 16a Abs 1 Z 2 (Halbierung der Betreuungszeit, im Kopf nur zitiert), Abs 1 Satz 3 (20 Stunden ab vier) und § 20 Abs 1a Satz 2 (längste Öffnungszeit) fehlen.
14. `S/Gruppen.lean`: Befund 1 („neun sind schon zu viel“) braucht „außer 1. 6. bis 31. 8. 2026“. Kopf: § 82 stammt aus LGBl. Nr. 51/2026, genannt sind nur 31/2026 und 109/2026.

## Ohne Befund

Höchstzahlen und Ränder von § 82, § 19 Abs 1 und 3, Fassungsdaten (§ 80, § 26 bis 31. 8. 2027), Staffel und Schwellen 16/20, § 26a, § 32a, § 69, Randzeiten, Ferien.
Prüfblatt: §§ 5, 24, 57a („ohne Wirkung“) nachgelesen, keine Wirkung auf die Ergebnisse (bei § 5 ist die im Prüfblatt genannte „Eingabe“ zur Zulässigkeit in keiner Funktion vorhanden). Abfrage `judikatur "S.KBBG" --gericht Lvwg` wiederholt: 0 Treffer, wie angegeben.

## Erledigung

Jeder Befund wurde am Gesetzestext geprüft.

| Befund | Erledigung |
|---|---|
| 1 | u3ie gestrichen (§ 21 Abs 2); offene Frage ersetzt durch die Zählweise des § 82 (`sommer_offen`) |
| 2 | Volksschulkinder und andere Schulpflichtige getrennt (`schulpflichtigeAeg`) |
| 3 | Eingabe `teilweise`; bei Teilanwesenheit `none` |
| 4 | Eingabe `zustimmungAufsicht`; ohne sie `offen` |
| 5 | Lesart im Kopf, im Fenster `offen`, wo die Lesarten verschieden ausgehen |
| 6 | Eingaben für schulfreie Tage (§ 19c Abs 6) |
| 7 | umbenannt in `mindestalterKlein` und `mindestalterKindergarten`, Höchstalter unter „Nicht modelliert“ |
| 8, 12, 13 | unter „Nicht modelliert“ ergänzt |
| 9 | Lesart im Kopf; bei geringer Größe mit verfügbarer Fachkraft `none` |
| 10 | Ereignistag vor der Fassung ergibt `none` |
| 11 | letzter Tag der drei Monate `none` |
| 14 | Befund mit Vorbehalt, LGBl. Nr. 51/2026 im Kopf |
| auffrischung | keine Änderung: § 33 Abs 5 nennt alle institutionellen Einrichtungen |

## Zweite Durchsicht vor dem PR

Salzburg erneut gegengeprüft, zuerst Normtext und Signaturen, dann Code; die Korrekturen aus der Erledigung besonders.
Kein Build, kein RIS-Abruf. Kein Befund der Klasse 1.

### Klasse 2

1. `SbgKBBG/Gruppen.lean`, `schulkinderImKindergarten`: `ferienMitKonzept` hebt auch „ab Mittag“ auf (8 Kinder, `abMittag = false`
   ergibt `true`). § 19c Abs 6 Z 2 sagt nur: „Es können mehr als sieben volksschulpflichtige Kinder betreut werden“. Ob das „ab
   Mittag“ des Abs 3 Z 2 an Ferientagen entfällt, steht dort nicht. Vorschlag: bei `ferienMitKonzept && !abMittag` `none`, oder
   als Lesart ausweisen.
2. `SbgKBBG/Personal.lean`, `kindergartenZusatz`: `some 0` bis 16 Kinder auch dort, wo § 26 Abs 5 mehr verlangt. Z 4 (jüngere
   Kinder an schulfreien Tagen: „ist der Betreuungsschlüssel gemäß Abs 2 anzuwenden“) und Z 5 (ab sieben Kindern, davon drei
   Schulkinder, „eine zusätzliche pädagogische Fachkraft“). Vorschlag: im Docstring „ohne Schulkinder (Z 5: `lernzeitFachkraft`)
   und ohne den Ferienfall der Z 4“.
3. `SbgKBBG/Personal.lean`, `vertretung`: `kleineGenehmigt && fachkraftVerfuegbar` ergibt `none` auch dann, wenn die Vertretung nach
   jeder Lesart unzulässig ist (zu kurze Dienstzeit oder zu lange Dauer; „mindestens eine … Dienstzeit“, „höchstens für die Dauer
   von sechs Wochen“). Vorschlag: zuerst Dienstzeit und Dauer prüfen (`some false`), dann erst `none`.

### Klasse 3

4. `SbgKBBG/Personal.lean`, `vertretung`: § 25 Abs 4 Z 2 und § 25a Abs 4 Z 2 verlangen „eine zur Vertretung bestimmte“ Zusatzkraft.
   Es gibt dafür weder Eingabe noch Annahme. Vorschlag: im Docstring als Annahme nennen.
5. `SbgKBBG/Betrieb.lean`, `widerruf`: `some true` ohne „Dabei ist auf das Kindeswohl und die pädagogische Qualität zu achten“
   (§ 16a Abs 1). Vorschlag: im Docstring und unter „Nicht modelliert“ nennen.
6. `SbgKBBG/Personal.lean`, `lernzeitFachkraft`: mehr Schulkinder als Kinder ergibt `some false` statt `none` (anders `aegZusatz`).

### Klasse 4

7. `SbgKBBG/Personal.lean`, `mindestFachkraefte`: § 26 Abs 5 gilt nur „für den Einsatz von zusätzlichen Personen gemäß Abs 4“
   (Kindergartengruppen); der Docstring nennt das nicht.
8. `SbgKBBG/Personal.lean`, `## Befunde`: „Bei sieben Kleinkindgruppen …“ fehlt „bei mindestens fünf anwesenden Kindern (alle da)“;
   der Kindergarten-Befund gilt nur ohne Schulkinder.
9. `SbgKBBG/Personal.lean`, `leitungsstunden`: § 25 Abs 2 (für alle Rechtsträger) verweist bei übertragenen Leitungsaufgaben auf das
   „Ausmaß der gruppenarbeitsfreien Leitungsstunden gemäß § 32a Abs 1“; die Lesart „für private `none`“ sollte das nennen.
10. `SbgKBBG/Personal.lean`, `## Nicht modelliert`: es fehlen § 25 Abs 1 bis 3, § 25a Abs 3 (in jeder Gruppe durchgehend eine
    pädagogische Fachkraft) und Abs 5 (Randzeiten), § 32a Abs 2 und 3.
11. `Fragen/KinderbetreuungBetrieb.lean`, `frage_salzburg_suspendierung`: „für zwei Wochen ausgeschlossen. Darf die erste
    Suspendierung sechs Wochen dauern?“ widerspricht sich für Laien. Vorschlag: „Ihr Kind soll in Salzburg vorübergehend vom Besuch
    ausgeschlossen werden (Suspendierung). Darf das beim ersten Mal sechs Wochen dauern?“

### Erledigung der zweiten Durchsicht

| Befund | Was geschah |
|---|---|
| 1 | Lesart im Docstring von `schulkinderImKindergarten` ausgewiesen. |
| 2 | Vorbehalt Abs 5 im Docstring von `kindergartenZusatz`. |
| 3 | `vertretung`: fehlende Dienstzeit oder Dauer ergibt `some false` auch bei offener Geeignetheit. |
| 4, 5, 7, 9 | In den Docstrings genannt. |
| 6 | `lernzeitFachkraft`: mehr Schulkinder als Kinder ergibt `none`. |
| 8, 10, 11 | Befunde, „Nicht modelliert“ und Frage ergänzt bzw. neu gefasst. |
