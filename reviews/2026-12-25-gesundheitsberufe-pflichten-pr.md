# Review vor dem PR: Berufspflichten (HebG, MTD-Gesetz 2024, PThG 2024)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

**Urteil: nach Fix.** 1 Befund Klasse 1, 6 Klasse 2, 1 Klasse 3, 6 Klasse 4. Geprüft durch Lesen: zuerst Normtext, Fragen und Signaturen, dann das Modell, zuletzt das frühere Review (`reviews/2026-12-25-gesundheitsberufe-pflichten.md`). Es wurde nichts gebaut, nichts mutiert und nichts im RIS oder Web abgefragt; gelesen wurde der zwischengespeicherte Text.

Kurzformen: ‚H‘ `HebG/Pflichten.lean`, ‚M‘ `MTDG/Pflichten.lean`, ‚P‘ `PsychThG/Pflichten.lean`, ‚F‘ `Fragen/GesundheitsberufePflichten.lean` (alle unter `AustrianLawLean/`).

## Befunde

### Klasse 1: falsches Ergebnis

1. **PThG § 53 Abs 2 gegen § 47 Abs 1 Z 5, P `unterbrechungMeldepflichtig`.** § 53 Abs 2: „Eine Psychotherapeutin bzw. ein Psychotherapeut kann auf bestimmte oder unbestimmte Zeit auf die Berechtigung zur Berufsausübung der Psychotherapie verzichten. Der Verzicht ist der für das Gesundheitswesen zuständigen Bundesministerin bzw. dem für das Gesundheitswesen zuständigen Bundesminister schriftlich zu melden.“ Eine Mindestdauer steht dort nicht. Für einen Verzicht auf zwei Monate gibt die Funktion `some false` (‚nicht meldepflichtig‘). Die drei Monate des § 47 Abs 1 Z 5 betreffen die dort geregelte Meldung der Änderung binnen eines Monats. Das Prüfblatt führt § 53 nicht unter den wirksamen Abschnitten. Vorschlag: § 53 Abs 2 modellieren (jeder Verzicht ist zu melden und wird erst mit Eintreffen wirksam) und die Funktion nach der Pflicht benennen, die sie wirklich prüft (Monatsfrist des § 47); das Verhältnis beider Stellen im Kopf nennen.

### Klasse 2: Aussage weiter als der Text, Lesart nicht gekennzeichnet

2. **§ 6a Abs 4 HebG, § 37 Abs 3 MTD-Gesetz 2024, § 45 Abs 6 letzter Satz PThG 2024, H `darfUnterbleiben` und `Anzeigelage.fall`.** Die Anzeige kann „in Fällen des Abs. 1 Z 2“ unterbleiben. Ein Sachverhalt kann zugleich unter Z 1 und Z 2 fallen (ein Kind wird von einem Angehörigen misshandelt und dabei schwer verletzt). `fall` erlaubt nur eine Ziffer: Wer `.kinder` wählt, bekommt mit Angehörigen, Kindeswohl und Mitteilung `nein`, obwohl auch Z 1 erfüllt ist, die Abs 4 nicht nennt. Ob Abs 4 dann greift, ist eine offene Lesart, die der Typ still entscheidet. Vorschlag: ein Feld ‚zugleich Z 1‘ (oder je Ziffer ein Feld) und in diesem Fall `offen`, mit Beispiel und Nennung im Kopf.
3. **MTD § 38 Abs 1, F `frage_fortbildung_mtd`.** Gefragt ist nach den ‚letzten fünf Jahren‘. Am 25. Dezember 2026 beginnt dieser Zeitraum vor dem 1. September 2024; dafür gibt das Modell selbst `none`. Bewiesen wird ein anderer Zeitraum (ab 1. Jänner 2025), der noch läuft, sodass auch ‚Nein, reicht nicht‘ verfrüht ist. Vorschlag: die Frage als Frage nach der Regel stellen (‚Reichen 50 Stunden für einen Fünfjahreszeitraum, der 2025 beginnt?‘) und sagen, dass er bis Ende 2029 läuft.
4. **PThG § 41 Abs 3, F `frage_supervision`.** Dieselbe Schwäche ohne jeden Vorbehalt: ‚In meinen ersten fünf Jahren ... habe ich ... gesammelt‘. Nach dem 1. Jänner 2025 begonnene erste fünf Jahre sind nicht abgelaufen; frühere Zeiträume liegen teils im nicht gelesenen alten Recht (§ 59 Abs 1 lässt Altberechtigte als eingetragen gelten). Vorschlag: nach einem Zeitraum fragen, der mit der Eintragung 2025 beginnt, und ‚reicht das nicht, wenn es so bleibt‘ antworten.
5. **HebG § 22a, F `frage_untersagung`.** Die Frage ‚Kann eine vorläufige Untersagung wegen Suchtmittelmissbrauchs ein halbes Jahr dauern?‘ wird mit ‚Nein‘ beantwortet. Das gilt für Abs 2. Nach Abs 1 wird bei Strafverfahren wegen grober Verfehlungen bei der Berufsausübung oder bei gerichtlicher Erwachsenenvertretung „bis zum rechtskräftigen Abschluss des Verfahrens“ untersagt, was länger dauern kann. Vorschlag: ‚wegen Missbrauchs allein (Abs 2) nein; läuft ein Verfahren nach Abs 1, kann es länger dauern‘.
6. **§ 45 Abs 6 Z 2 PThG 2024 und § 37 Abs 2 MTD-Gesetz 2024, F `frage_anzeige_psychotherapie` und `frage_anzeige_mtd`.** (a) Die erste Frage sagt nur, die Behandlung brauche Vertrauen. Z 2 verlangt, dass „die Anzeige im konkreten Fall die berufliche Tätigkeit beeinträchtigen würde“; der Satz setzt das mit `vertrauenBeeintraechtigt := .ja` voraus. (b) Die zweite Antwort ‚Ja‘ übergeht Z 3: Im Dienstverhältnis entfällt die Pflicht, wenn an den Dienstgeber gemeldet wurde und dieser angezeigt hat. Vorschlag: beides in Frage oder Antwort nennen.
7. **PThG § 54 Abs 11, P `wiedereintragungMoeglich`.** `some .ja` heißt dem Namen nach ‚Wiedereintragung möglich‘. Geprüft sind nur die Sperrfrist und die Nachweise des Satzes 2, nicht die übrigen Voraussetzungen der Eintragung (§ 22 Abs 1 Z 1, 2 lit a, 3 bis 5: etwa Eignung und Versicherung, § 24). Weder Kopf noch Doc-Kommentar sagen das. Vorschlag: nach der Sperre benennen oder die Einschränkung im Doc-Kommentar aussprechen.

### Klasse 3: Lücke

8. **PThG § 46 Abs 5, P `einsicht`.** `einsicht ⟨false, false, .nein, true, false⟩ = .ja`: Mit ‚Obsorge bei fähiger Minderjähriger‘ und ohne Einwilligung kommt ‚Einsicht gewähren‘ heraus, weil `durchVertretung` nicht gesetzt ist. Die Eingabe ist widersprüchlich und wird still beantwortet. Das frühere Review hat das benannt; geändert wurde nur ein Kommentar. Vorschlag: die Obsorge-Angabe allein genügen lassen (`(f.durchVertretung || f.obsorgeBeiFaehigerMinderjaehriger)` auch für den Geheimnisausschluss) oder die Person, die verlangt, als einen Aufzählungstyp führen.

### Klasse 4: Prosa und Randfälle

9. P, Doc-Kommentar zu `vertragGenuegtAm`: nennt ‚§ 52 Abs 1‘; gemeint ist § 50 Abs 2.
10. H, Kopf ‚Geltungsbeginn‘: ‚Die übrigen Regeln ... die Antwort für einen bestimmten Tag geben die Funktionen mit der Endung `Am`‘. Für `untersagungAbs1` und `untersagungAbs2` gibt es keine; § 22a gilt in dieser Fassung erst seit 1. Juli 2018. Ergänzen oder den Satz einschränken.
11. Einzelbeispiele und entfaltende Sätze als Schlüsselsätze: M `vernichtung_erst_danach`, `altbestand_frist` und `fortbildung_ab_60_stunden` (Modultabelle), P `vertrauen_und_gefahr_drei_gesetze` und `wille_minderjaehrig_drei_gesetze` (Modultabelle und `## Befunde`, dort als allgemeine Aussage). Die Befunde treffen nach dem Code zu, bewiesen ist je ein Fall. Allgemein formulieren (etwa für jede `Anzeigelage` mit den nötigen Voraussetzungen) oder als Beispiel kennzeichnen. H `aufbewahrung_nie_nein` sagt nur etwas über das Modell und ist nicht als ausgewiesen gekennzeichnet.
12. H `untersagungAbs1`: ‚grobe Verfehlungen‘ ist eine rechtliche Einordnung und steht als `Bool`. Als `Wertung` führen oder als Annahme nennen.
13. Eigene Wörter stehen in „…“ (Hausstil erlaubt das nur für Normtext): H „darf vernichten“ und „darf vernichtet werden“, die Suchbegriffe in den Abschnitten ‚Rechtsprechung‘ aller drei Module.
14. P, ‚Mutmaßlicher Verweisfehler‘ zu § 59 Abs 2: Der Wortlaut ist am zwischengespeicherten Gesamttext bestätigt (§ 37 Abs 1 regelt den Begriff der Berufsausübung, die Grenze von zwei Berufssitzen steht in § 37 Abs 2). Der Punkt steht unter ‚Nicht modelliert‘ und hat weder Issue noch Fehlerseite (AGENTS.md 8a); ein Issue kann nur der Maintainer freigeben.

## Übergangs- und Geltungsrecht, Fristen, Reichweite

* **HebG:** § 62a Abs 6, 9 und 12 stimmen mit den Stichtagen im Modul überein; für §§ 22 und 42d sind sie vorsichtig gewählt. Offen nur Befund 10.
* **MTD-Gesetz 2024:** § 60 Abs 1 und § 59 Abs 5 sind beachtet. Zeiträume und Dokumentationen, die vor dem 1. September 2024 beginnen, bleiben ehrlich `none` (siehe aber Befund 3).
* **PThG 2024:** § 67 Abs 1 ist beachtet. Zu § 59 Abs 1 siehe Befund 4.
* **Fristenden:** HebG § 8 (offen über das Wochenende), § 22a (42 und 84 Tage), § 37 (genau zwei Jahre nicht ‚mehr‘), § 42d (genau drei Jahre nicht ‚mehr‘), MTD § 34 und PThG § 44 (letzter Tag zählt), § 47 (Monat), § 54 Abs 11 (3. März 2031 noch gesperrt) stimmen mit dem Wortlaut bzw. den genannten Lesarten.
* **Reichweite der Erlaubnisse:** § 5 Abs 1 bis 4 HebG: Die Grenzen (Suchtgift nur in Abs 1, ‚oder‘ in Abs 2) sind richtig; `nein` heißt ausdrücklich nur ‚nicht nach § 5‘.
* **Abschnitte ‚ohne Wirkung‘, nachgelesen:** PThG § 49 (Provisionsverbot) und § 51 (Verordnung über den Berufskodex) ändern kein Ergebnis. PThG § 53 ändert eines (Befund 1).

## Bestätigt

* Die Zitate in den Köpfen stimmen wörtlich mit dem zwischengespeicherten RIS-Text überein.
* § 45 Abs 6 Z 2 PThG 2024 hat keinen Vorbehalt der unmittelbaren Gefahr; § 6a Abs 3 Z 2 HebG und § 37 Abs 2 Z 2 MTD-Gesetz 2024 haben ihn.
* Die Antworten zu § 5 Abs 2 und § 8 Abs 1 HebG, § 40 Abs 2 und § 34 Abs 3 MTD-Gesetz 2024, § 46 Abs 5 und § 54 Abs 11 PThG 2024 stimmen mit dem Text überein.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `verzichtWirksam` (§ 53 Abs 2) neu; die Funktion zur Monatsfrist heißt `unterbrechungNach47Meldepflichtig`, `false` heißt nur ‚nicht nach § 47‘; Verhältnis als Lesart im Doc-Kommentar; § 53 im Stand. |
| 2 | Feld `zugleichZ1`; bei Z 1 und Z 2 zugleich `offen` (Lesart), mit Beispiel. |
| 3, 4 | Fragen auf einen 2025 beginnenden Zeitraum bzw. eine Eintragung 2025 umgestellt. |
| 5 | Frage auf § 22a Abs 2 eingeschränkt, Abs 1 in der Antwort genannt. |
| 6 | Beeinträchtigung in der Frage genannt; ‚in eigener Praxis‘ und die Meldung an den Dienstgeber ergänzt. |
| 7 | Umbenannt in `wiedereintragungNach54Abs11`; Einschränkung im Doc-Kommentar. |
| 8 | Die Obsorge-Angabe allein genügt für Einwilligungserfordernis und Geheimnisausschluss; Beispiel. |
| 9 | Berichtigt auf § 50 Abs 2. |
| 10 | `untersagungAbs1Am` und `untersagungAbs2Am` ergänzt. |
| 11 | Modultabellen auf andere Sätze umgestellt, Beispiel als solches bezeichnet, `aufbewahrung_nie_nein` als ausgewiesen. |
| 12 | `strafverfahrenGrob` ist eine `Wertung`. |
| 13 | Eigene Wörter in ‚…‘ gesetzt. |
| 14 | Bleibt unter ‚Nicht modelliert‘; ein Issue ist nicht angelegt. |

## Nachtrag: Endkontrolle

* Erläuterungen zum PThG 2024 gelesen (ErläutRV 2503 BlgNR 27. GP, Zu §§ 41, 45, 53, 59). Zu § 45 Abs 6 Z 2 verlangen sie bei unmittelbarer Gefahr eine Rechtsgüterabwägung. Der Wortlaut bleibt Grundlage des Modells; Befund und `frage_anzeige_psychotherapie` nennen die Abwägung jetzt.
* Rechtsprechung ergänzt: VwGH Ro 2016/11/0020 und LVwG Kärnten KLVwG-1025/11/2024 (HebG), VwGH 2011/11/0056 und 2013/11/0210 (Vorgängergesetz des PThG, als Analogie). Kein Ergebnis des Modells ändert sich.
* `verzichtWirksam`: Der Doc-Kommentar sagt, dass Rücknahme und Ablauf nicht geprüft sind.
