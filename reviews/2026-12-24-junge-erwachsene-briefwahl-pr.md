# Review PR: junge Erwachsene (TKJHG, StKJHG) und Briefwahl zur Bundespräsidentenwahl

Datum: 2026-12-24. Reviewer: unabhängiger Claude-Subagent. Nur gelesen; keine RIS-Abfrage, kein Build, kein Gate.

Vorgehen: Zuerst Gesetzestexte und Fragesätze gelesen und selbst beantwortet, dann Diff, Prüfblätter und die früheren Reviews.
Kürzel: T = `TKJHG/JungeErwachsene.lean`, S = `StKJHG/JungeErwachsene.lean`, F = `Fragen/JungeErwachsene2.lean`,
B = `BPraesWG/Briefwahl.lean`.

**Urteil: nach kleinem Fix (Funde 1 bis 3 vor dem PR).** In der Rechenlogik kein Fehler gefunden. Die Grenztage der
Briefwahl (17.00/17.01 Uhr, Tag danach, Tag 8/9, Tag 6 und 9 vor der Wahl, 1. Jänner 2024) und die Altersgrenzen 18 und
21 stimmen mit der eigenen Lösung überein.

## Funde

1. **Klasse 2. F, alle fünf Fragen.** `site/build.py` erkennt eine Frage nur an „**Frage:**“ und „**Antwort:**“ im
   Docstring. F schreibt „Frage (Tirol): …“ mit `example`. Die Webseite zeigt deshalb keine einzige dieser Fragen, obwohl
   die Datei in `FRAGEN_GRUPPE` eingetragen ist.
   Fix: je `theorem frage_…` mit `/-- **Frage:** … **Antwort:** Nein, … -/` wie in `Fragen/JungeErwachsene.lean` (die
   Antwort beginnt mit „Ja“, „Nein“ oder „Offen“).
2. **Klasse 3. F, Frage „Großelternteil in der Steiermark“, und `site/befunde.md`, „Großeltern zahlen nicht überall“.**
   Frage: „Muss ein Großelternteil zahlen, wenn es leistungsfähig ist?“, Antwort „Ja“. Leistungsfähigkeit genügt nicht.
   § 44 Abs 1 StKJHG verlangt eine zivilrechtliche Unterhaltspflicht, vorläufig übernommene Kosten und dadurch geleisteten
   Unterhalt. Großeltern schulden Unterhalt nach § 232 ABGB nur, soweit die Eltern nicht leisten können, und nur ohne
   Gefährdung des eigenen Unterhalts. Die Antwort sagt dazu nur „soweit es nach den übrigen Angaben unterhaltspflichtig
   ist“; der Befund sagt gar nichts davon. Außerdem ist im Befund „zahlt … dort, hier nicht“ unverständlich (welches Land
   ist „dort“?).
   Fix: Antwort und Befund etwa so: „In der Steiermark ja, wenn er nach bürgerlichem Recht unterhaltspflichtig ist
   (nachrangig nach den Eltern) und die übrigen Voraussetzungen vorliegen; in Tirol nie.“
3. **Klasse 4 (kann das Zitat-Gate treffen). T, F, B.** In „…“ stehen Wörter, die so nicht im Gesetz stehen: T „nach dem
   bürgerlichen Recht unterhaltspflichtig“ (Text: „Unterhaltspflichtigen“), T „sozialer Dienst“ (Text: „sozialen
   Dienstes“), F „nur wenn“, B „außerhalb beider“.
   Fix: wörtlich zitieren oder ‚…‘ verwenden.
4. **Klasse 3. F, letzte Frage.** „Das ‚wenn‘ in § 31 Abs 1 ist keine ‚nur wenn‘-Bedingung“ steht als Tatsache da. S führt
   das als Lesart mit Gegenlesart („ohne Voraussetzungen keine Hilfe, also nein“).
   Fix: „Offen (Lesart): …“ und die Gegenlesart in einem Halbsatz nennen.
5. **Klasse 3. S `hilfeMoeglich` gegenüber T `leistungMoeglich`.** Fehlt die Erziehungshilfe bei 18, ergibt S „offen“;
   fehlen in T beide Wege (Fortsetzung, Anschluss), ergibt T „nein“. Beide Sätze lauten „können … wenn“ bzw. eine Befugnis
   ohne „nur“. Die Lesart in S ist ausgewiesen; der Unterschied zu T wird nirgends begründet.
   Fix: im Kopf von S oder T begründen (etwa: T nennt die Wege als Inhalt der Befugnis, S die Vorbetreuung als Bedingung)
   oder angleichen.
6. **Klasse 4. T Kopf, „Geltungsbeginn“.** „Die Übergangsbestimmungen des Gesetzes (§ 50 und Inkrafttreten) sind im
   Volltext nicht gelesen.“ Das Prüfblatt sagt das Gegenteil. § 50 (jetzt gelesen) regelt Bewilligungen, Pflegeeltern und
   Personal, nichts zu jungen Erwachsenen.
   Fix: Satz entsprechend ersetzen.
7. **Klasse 4. S `kostenersatzStmkAm`.** Für Stichtage 2014 bis 2023 kann das Ergebnis „ja“ sein, obwohl die damalige
   Fassung des § 42 Abs 2, auf die § 44 Abs 1 verweist, laut Kopf nicht gelesen wurde.
   Fix: vor dem 1. Jänner 2024 `offen` geben oder den Vorbehalt in den Docstring schreiben.
8. **Klasse 4. T und S.** `jungerErwachsener` wird in beiden Modulen von keiner Funktion und keinem Satz verwendet (§ 2
   Abs 2 TKJHG bzw. § 3 Z 2 StKJHG gelten als modelliert), in S ist auch `und_nein` ungenutzt. `und_nein` gibt es in beiden
   Modulen; AGENTS.md verlangt projektweit eindeutige Satznamen.
   Fix: `jungerErwachsener` in der Altersprüfung verwenden oder streichen; `und_nein` in S streichen.
9. **Klasse 4. T `leistungMoeglich`.** Sind `fortsetzung` und `anschluss` beide wahr und fehlt das Einverständnis, ist das
   Ergebnis „nein“, obwohl der zweite Weg allein „offen“ ergäbe. Die beiden Wege schließen einander sachlich aus.
   Fix: im Docstring als Annahme nennen.

## Briefwahl

Zu B, `Fragen/Bundespraesidentenwahl.lean` und dem Befund „Zu spät ist zu spät“ keine eigenen Funde außer Fund 3. Die
Befunde des früheren Reviews sind umgesetzt. Die Lesarten (EWR und Schweiz, § 5a Abs 17, Hinterlegung als Einlangen) sind
als solche gekennzeichnet; „nein“ heißt ausdrücklich nur „nicht nach Z 5 und Z 6 nichtig“.

## Prüfblatt

Stichprobe zu „no effect“ (TKJHG): §§ 21, 43 und 50 nachgelesen, ohne Wirkung auf die modellierten Fragen. § 41 erfasst
junge Erwachsene, wirkt aber nur über § 5 Abs 3 und die Ausnahme in § 15 Abs 2, die beide modelliert sind. StKJHG §§ 27
und 43 ebenso ohne Wirkung.

## Nicht geprüft

- OGH 5 Ob 187/23w (Text liegt nicht vor) und die Trefferzahlen der Judikaturabfragen.
- Die Inkrafttretensdaten der einzelnen Paragraphen (1. 2. 2021, 1. 1. 2026, 31. 12. 2013).
- Lean-Build, Gate, Mutationen.

## Erledigung

| Fund | Erledigung |
|---|---|
|1|`Fragen/JungeErwachsene2.lean`: Fragen als `theorem frage_…` mit „**Frage:**“ und „**Antwort:**“.|
|2|Großelternfrage mit den Voraussetzungen (nachrangige Unterhaltspflicht, § 232 ABGB); Befund neu gefasst.|
|3|‚…‘ statt „…“ für Wörter, die nicht Wortlaut sind.|
|4, 5|VwGH Ra 2024/11/0149 (22. 10. 2025), Rz 24, liest beide Voraussetzungen des § 31 Abs 1 StKJHG als notwendig: `hilfeMoeglich` gibt ‚nein‘, die Frage ist angepasst. In Tirol bleibt ‚offen‘, die Gegenlesart als Analogie steht im Kopf.|
|6-9|§ 50 TKJHG im Kopf; `kostenersatzStmkAm` gibt vor dem 1. 1. 2024 `offen`; `jungerErwachsener` wird verwendet; Weg des § 5 Abs 3 als `Weg` (nur einer möglich).|
