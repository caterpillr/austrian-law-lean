# Review: Kinder- und Jugendhilfe (B-KJHG 2013 §§ 37, 39, 41, 44; Hilfen für junge Erwachsene WKJHG § 33 und § 36 Abs 1, K-KJHG § 48)

Reviewer: Claude-Subagent (Sonnet), Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3.

Datum: 20. 12. 2026. Gelesen, nicht übersetzt (kein `lake`). Normtexte aus `.ris-cache/` (`NOR40218041`, `NOR40149674`, `NOR40149676`,
`NOR40149679`) und aus dem Zwischenspeicher der Fleet (`wien-text.txt`, `ktn-48.txt`, `ktn-toc.txt`); eine RIS-Abfrage (K-KJHG § 4, `LKT40008890`).

Gegenstand: `AustrianLawLean/BKJHG/Mitteilung.lean`, `AustrianLawLean/BKJHG/Verfahren.lean`, `AustrianLawLean/Faelle/Kindeswohlmitteilung.lean`,
`AustrianLawLean/Fragen/Kinderschutz.lean`, `AustrianLawLean/WKJHG/JungeErwachsene.lean`, `AustrianLawLean/KKJHG/JungeErwachsene.lean`,
`AustrianLawLean/Fragen/JungeErwachsene.lean`.

Klassen: 1 = falsche Rechtsaussage, 2 = Modell weicht vom Text ab oder irreführende Behauptung, 3 = geringfügig (Lesart nicht gezeigt, Lücke
im Beweis, Prosa und Satz passen nicht ganz), 4 = Stil und Kleinigkeiten.

## Ergebnis in Kürze

* Klasse 1: 0. Klasse 2: 2. Klasse 3: 10. Klasse 4: 6.
* Alle Blockzitate in „…“ (§ 37 Abs 1 bis 5, § 39, § 41, § 44; § 33 und § 36 Abs 1 Satz 1 und 2 WKJHG; § 48 K-KJHG) stimmen wörtlich mit den
  Normtexten überein (Leerzeichen normalisiert). Absatzgrenzen, „und“-Verknüpfungen (`Wertung.und`), „zumindest zwei“ (`2 ≤ n`),
  „vor dem 21. Lebensjahr“ (`alter < 21`) und „ab 18“ (`18 ≤ alter`) sind richtig umgesetzt und beidseitig belegt.
* Wertungen sind `Wertung` mit höchstens der Voreinstellung `.offen`; Tatsachen sind Pflichtfelder; „feststehend schlägt offen“ gilt in
  `pflicht`, `pflichtAbs1a`, `auskunft`, `hilfeMoeglich`. Ergebnistypen sind ehrlich (`nichtBefreitNachDieserNorm`,
  `keinePflichtNachDieserNorm`, `nichtInAbs5Geregelt`). Keine Bool-Projektion einer Wertung, kein Umkehrschluss auf `false`.
* Ein früheres Review (`reviews/2026-12-18-bkjhg-mitteilung-pr.md`) hat die B-KJHG-Dateien schon geprüft. Die Funde 3.6 bis 3.10 sind dort
  benannt und in den Dateien noch nicht behoben (hier nur kurz wiederholt). Neu sind 2.1, 2.2 und 3.1 bis 3.5.

## Befunde

### Klasse 2

**2.1 K-KJHG: „junger Erwachsener“ ist dort definiert; das Modul führt es als Lesart und sagt „nicht gelesen“.**
Datei `AustrianLawLean/KKJHG/JungeErwachsene.lean`, Kopf, Abschnitt „Lesarten“ („Junger Erwachsener“), Doc-Kommentar zu `jungerErwachsener`.
Das Inhaltsverzeichnis in `ktn-toc.txt` nennt „§ 4 Begriffsbestimmungen“. Die RIS-Abfrage (`LKT40008890`) ergibt: „2. junge Erwachsene:
Personen, die das 18., aber noch nicht das 21. Lebensjahr vollendet haben“. Das Modul schreibt dagegen, § 48 definiere den Begriff nicht,
„andere Paragraphen sind nicht gelesen“, und das Modell lese 18 bis vor 21 „wie in den anderen Dateien dieser Familie“ (**Lesart**).
Inhaltlich stimmt die Spanne mit dem Gesetz überein, aber die Behauptung „Lesart“ und „nicht gelesen“ ist falsch: Es ist Wortlaut, und die
Fundstelle war aus dem Inhaltsverzeichnis erkennbar. Abhilfe: § 4 Z 2 (`LKT40008890`) wörtlich im Kopf zitieren, `jungerErwachsener` darauf
stützen, die Lesart streichen (und in `stand/` aufnehmen, falls § 4 beansprucht wird).

**2.2 K-KJHG: Befund und „Nicht modelliert“ zu „nahe Angehörige“ sind irreführend.**
Datei `AustrianLawLean/KKJHG/JungeErwachsene.lean`, Befund „Betreuung bei Angehörigen ist anders gefasst als in Wien“ und „Nicht modelliert“
(„die Frage, wer ‚nahe Angehörige‘ sind: nicht geführt“). Der Befund sagt, § 48 bestimme den Kreis „nicht näher“, und stellt „nahe Angehörige“
(Kärnten) neben „Verwandte und Verschwägerte bis zum dritten Grad“ (Wien), als sei der Kreis unbestimmt. § 4 Z 6 K-KJHG (`LKT40008890`) bestimmt
ihn: „nahe Angehörige: bis zum dritten Grad Verwandte oder Verschwägerte, Ehepartner, Lebensgefährten oder eingetragene Partner von
Elternteilen“. Der Kreis ist also der Wiener Kreis plus drei weitere Gruppen. Der Vergleich Kärnten gegen Wien trägt damit eine falsche
Voraussetzung (Kärnten wirkt unbestimmt, ist aber weiter). Abhilfe: Befund auf den Wortlaut von § 4 Z 6 stützen (nach Lesen im Kopf zitieren),
„nicht geführt“ beibehalten (der Kreis ist nicht modelliert, das stimmt), aber nicht „bestimmt nicht näher“ schreiben.

### Klasse 3

**3.1 `weiterNotwendig` (und `dringendNotwendig = nein`) ist in keinem Satz belegt.**
Dateien `WKJHG/JungeErwachsene.lean` und `KKJHG/JungeErwachsene.lean`, `hilfeMoeglich`. Alle Beispiele und Fragen setzen `weiterNotwendig := ja`
(oder `dringendNotwendig := ja`); es gibt keinen Satz mit `weiterNotwendig = nein` (Ergebnis `nein`) oder `= offen` (Ergebnis `offen`) und keinen
mit `dringendNotwendig = nein`. Ersetzte man `Wertung.und l.dringendNotwendig l.weiterNotwendig` durch `l.dringendNotwendig`, bräche kein Satz.
`weiterNotwendig` (Abs 2: „nur solange gewährt werden, als dies … notwendig ist“) ist damit im Beweis ein Scheinparameter. Abhilfe: je ein Satz
`weiter_nein_nein` und `dringend_nein_nein` („feststehend schlägt offen“: auch bei offener anderer Wertung `nein`) und `weiter_offen_offen`.

**3.2 Lesart „wenn“ gleich „nur wenn“ ist fest verdrahtet, ohne Satz, der den Unterschied zeigt; die Befunde nennen sie nicht.**
Dateien `WKJHG/JungeErwachsene.lean` und `KKJHG/JungeErwachsene.lean`. Abs 1 sagt „können … gewährt werden, wenn …“. `hilfeMoeglich` macht aus
fehlender Erziehungshilfe bei 18 hart `nein` (`ohne_erziehungshilfe_nein`). Die Lesart steht im Kopf, aber der Kopf sagt selbst „kein Satz im Modul
unterscheidet beide“ (AGENTS 3.2: fest verdrahtete Lesart nur mit Beispielsatz zum Unterschied, sonst `.offen`). Der Befund „Keine Hilfe ohne
Zustimmung und ohne frühere Erziehungshilfe“ (Wien) nennt die Lesart bei der Erziehungshilfe nicht (anders als bei der Zustimmung, wo „nur mit“
im Text steht). Abhilfe: Eingabe `erziehungshilfeBei18 : Bool` beibehalten, aber das Ergebnis ohne sie `offen` statt `nein` führen, oder einen
Satz, der beide Lesarten an einem Beispiel nebeneinanderstellt, und den Befund auf „im Modell“ einschränken. Dieselbe Frage stellt sich für „zum
Zeitpunkt der Vollendung des 18. Lebensjahres bereits … gewährt wurden“ (am Stichtag laufend oder früher beendet), im Kopf als Lesart genannt, im Satz nicht gezeigt.

**3.3 Doppelfrage ohne Lean-Aussage für den ersten Teil.**
Datei `Fragen/JungeErwachsene.lean`, `frage_klagenfurt_nach_paragraph_48_ja`. Die Frage lautet „Muss es eine schriftliche Vereinbarung geben,
und bekomme ich Hilfe?“. Die Antwort beginnt mit „Offen“ (Vereinbarung), der Satz beweist nur `hilfeMoeglich … = ja`, und der Name
endet auf `_ja`. Der erste Teil der Antwort steht in keinem Lean-Satz (das Modell hat kein Vereinbarungsfeld). Abhilfe: Frage teilen (nur Hilfe),
den Vereinbarungsteil als eigene Frage ohne Beweis kennzeichnen oder den Satznamen ändern.

**3.4 `offen_bleibt_offen` (Wien): Docstring beschreibt etwas anderes als der Satz.**
Datei `WKJHG/JungeErwachsene.lean`. Der Docstring beginnt „Befugnis, keine Pflicht (§ 33 Abs 1 ‚können‘)“, der Satz beweist aber, dass bei offener
Wertung und sonst erfüllten Tatsachen das Ergebnis `offen` ist. „Befugnis, keine Pflicht“ beweist er nicht (das steckt höchstens in der
Bedeutung von `ja`). Der Befund „Befugnis, keine Pflicht“ stützt sich damit auf keinen Satz. Abhilfe: Docstring auf „Offen bleibt offen“
beschränken; der Befund ist eine Lesart von `ja`, kein Satz.

**3.5 `rueckwirkendMoeglich`: Gegenstand der Funktion und Beschreibung passen nicht ganz.**
Datei `WKJHG/JungeErwachsene.lean`, Kopf („Rückwirkung des Kostenersatzes“) und `rueckwirkendMoeglich`. (a) Der Kopf sagt „gerechnet vom Tag der
Geltendmachung zurück zum Beginn des Zeitraums“, die Funktion rechnet `geltendmachung ≤ beginn + 3 Jahre` vorwärts. Bei Klemmung am 29. Februar
unterscheiden sich beide Wege um einen Tag (Beginn 28. 2. 2025, Geltendmachung 29. 2. 2028: vorwärts nicht möglich, rückwärts mit Klemmung auf den 28. 2. 2025
möglich). Der Kopf nennt die Klemmregel, aber nicht, dass die Richtung sie verschiebt. (b) „Zeitraum, der am Tag `beginn` anfängt“ legt nahe, bei `false` sei kein Ersatz
mehr möglich. Der Wortlaut „kann für drei Jahre rückwirkend erfolgen“ trennt aber vermutlich nur den zu weit zurückliegenden Teil ab; für einen langen
Zeitraum bleibt der spätere Teil erreichbar. Der Parameter `beginn` ist besser der Tag der Leistung als der Beginn eines Zeitraums. Das Beispiel
`rueckwirkend_grenze` hat nur ein Datum (kein Schalttag). Abhilfe: Richtung wie im Kopf rechnen oder Kopf anpassen, Parameter als „Tag, für den Ersatz verlangt wird“
benennen, Schalttag-Beispiel (beide Richtungen) ergänzen.

**3.6 (aus dem früheren Review, unverändert) `verschwiegenheit_abs1a_nicht_in_abs5` ist `⟨rfl, rfl, rfl⟩` und steht als Schlüsselsatz in der Modultabelle.**
Datei `BKJHG/Mitteilung.lean`. Der Docstring weist nicht aus, dass der Satz nur die Definition `verschwiegenheit` entfaltet (AGENTS 3.2: nicht als
Schlüsselsatz). Ähnlich `pflicht_abs1_gleich_abs3` und `rolle_abs1_abs3_disjunkt` (als Befund „Abs 1 und Abs 3 gleich geregelt“ ausgegeben, obwohl es die
Modellierung ist), und `vaterschaft_zustimmung_jeder_traeger` in `Verfahren.lean` (`rfl`; dort teilweise ausgewiesen). Der Befund zu Abs 5 nennt
zudem nicht, dass die Krankenanstalt bei Abs 1a zugleich unter Abs 1 Z 5 fällt (dann wirkt Abs 5 über Abs 1); `Grundlage` lässt nur eine Grundlage zu.

**3.7 (aus dem früheren Review, unverändert) `erfuellt`: Lesart „Mangel bedeutet Pflicht nicht erfüllt“ ohne Satz zum Unterschied; Schriftform und Inhalt vermischt.**
Datei `BKJHG/Mitteilung.lean`, `erfuellt`, `erfuellt_nein_bei_mangel`; `Faelle/Kindeswohlmitteilung.lean`, `mitteilung_unvollstaendig`. Abs 4 sagt „hat jedenfalls
… zu enthalten“ und nennt keine Folge. Das Modell macht daraus hartes `nein`. Das ist im Kopf als Lesart benannt, aber nicht als `offen` geführt und
nicht durch ein Beispiel von der Gegenlesart abgegrenzt. Außerdem steckt die Schriftform (Abs 1, ausdrücklich im Text) im selben `Bool`-Feld-Bündel wie die
Angaben nach Abs 4 (nur dort fehlt die Folge im Text); so bleibt unsichtbar, welcher Teil des `nein` Wortlaut und welcher Lesart ist.

**3.8 (aus dem früheren Review, unverändert) `Rolle.sonstige` ergibt hart `nein`; die Zuordnung zu einer Rolle ist Eingabe, steht aber nicht unter „Nicht modelliert“.**
Datei `BKJHG/Mitteilung.lean`, `Rolle`, `pflicht_nein_wenn_rolle_sonstige`. „Einrichtungen zur Betreuung oder zum Unterricht“, „zur psychosozialen Beratung“,
„gesetzlich geregelte Gesundheitsberufe“ sind Begriffe mit strittigen Rändern (Fragen: Kindergarten, Ordination). Wer die Rolle so zuordnet, hat die Subsumtion
selbst vorgenommen. Das fehlt unter „Nicht modelliert“; `frage_kindergarten` und `frage_hausaerztin` setzen die Zuordnung als gegeben.

**3.9 (aus dem früheren Review, teilweise behoben) Befund „Im Modell sind nur die genannten Bundesabgaben befreit“ ohne Satz für die Abgabe `sonstige`.**
Datei `BKJHG/Verfahren.lean`, Befund zu § 41. Die Klammer nennt zwei Sätze (Land und Gemeinde; sonstiges Schriftstück). Dass `Abgabe.sonstige` für kein Schriftstück
befreit ist, steht nur in einem `example`. „Nur“ braucht einen Allsatz (etwa `befreit_gdw`: befreit genau dann, wenn das Schriftstück nicht `sonstiges` ist und die
Abgabe Stempel-, Rechtsgebühr oder Bundes-Verwaltungsabgabe). Der Befund sagt zudem selbst „Beispiel statt Satz“, was die Überschrift „nur“ nicht deckt.

**3.10 (aus dem früheren Review, unverändert) § 44: „damit im Zusammenhang stehende Erklärungen“ steckt unsichtbar in den Konstruktoren.**
Datei `BKJHG/Verfahren.lean`, `Erklaerung.vaterschaftsanerkennung`, `adoptionszustimmung`, `sonstige`. Ob eine Erklärung „damit im Zusammenhang steht“, ist eine
Wertung. Beim Widerruf führt das Modell sie richtig als `offen`, bei `sonstige` entscheidet der Aufrufer mit der Konstruktorwahl still (`keinePflichtNachDieserNorm`).
Das fehlt unter „Nicht modelliert“.

### Klasse 4

**4.1 Fragen: Vereinbarung nur in der Kärntner Antwort genannt.**
`Fragen/JungeErwachsene.lean`. `frage_klagenfurt_…` weist auf die offene Vereinbarung hin, `frage_wien_20_ja` sagt „Ja“ ohne den entsprechenden Vorbehalt, obwohl der Kopf
von `WKJHG/JungeErwachsene.lean` ausdrücklich sagt, dass das Modell zu § 31 nichts sagt. Gleich behandeln.

**4.2 Rechtsprechungsabschnitt ist enger als der Stand der Suche.**
`WKJHG/JungeErwachsene.lean` und `KKJHG/JungeErwachsene.lean`, „Rechtsprechung“. Der Kärntner Kopf nennt die für Wien gestellten Abfragen („die Suche galt dem Wiener Gesetz“) und sagt dennoch
„Keine Rechtsprechung zu § 48 im Modell“. Nach `AUDIT.md` der Fleet gab es eine weitere Wortsuche (VwGH: ein Treffer zu § 31 StKJHG, LVwG: zwölf Treffer, keiner einschlägig); sie ist
im Kopf nicht genannt, obwohl dort vermerkt, der Kopf müsse eingeschränkt werden. Die Wendung „gefunden wurde keine“ ist sonst richtig gewählt; die Quelle der zweiten Suche fehlt.

**4.3 `frage_gehalt`: „der nicht mitwirkt“ als `mitwirkungFehlt := .ja` ohne Annahmehinweis.**
`Fragen/Kinderschutz.lean`. Die Antwort „Offen“ bleibt unberührt, aber „nicht ausreichend“ ist eine Wertung und sollte als Annahme genannt sein (bei den anderen Fragen steht sie).

**4.4 Keine `Verfeinerbar`/`Monoton`-Sätze für `abs2Eingehalten`, `erfuellt`, `pflichtAbs1a`, `Beurkundung`.**
`BKJHG/Mitteilung.lean`, `BKJHG/Verfahren.lean`. Für `pflicht` und `auskunft` gibt es sie (`pflicht_monoton`, `auskunft_monoton`). Nach AGENTS 3.2 für neue Typen mit Offen-Ausgang vorgesehen.

**4.5 Sammelwertungen.**
`BKJHG/Mitteilung.lean`, `Lage.begruendeterVerdacht`: Verdacht auf Misshandlung, Quälen, Vernachlässigung, sexuellen Missbrauch und „in anderer Weise erheblich gefährdet“ in einer Wertung.
In Wien und Kärnten: `dringendNotwendig` enthält „im Hilfeplan definierte Ziele“ (ob es einen Hilfeplan gibt, ist eine Tatsache) und „dringend notwendig“.

**4.6 `hilfeMoeglich = nein` unter 18.**
`WKJHG/JungeErwachsene.lean`, `KKJHG/JungeErwachsene.lean`, `keine_hilfe_unter_18`. Das Ergebnis `nein` heißt „keine Hilfe nach § 33 bzw. § 48“; Erziehungshilfen nach §§ 29 bis 32 sind davon unberührt.
Der Docstring von `hilfeMoeglich` sagt „Hilfe für junge Erwachsene“, ein Leser der Fragen könnte „keine Hilfe“ lesen. Eine Zeile im Docstring genügt.

## Kurze Gegenprobe ohne Fund

* § 37: Subsidiarität („anders nicht verhindert werden“) und Verdacht sind verbunden; `pflicht_ja_gdw` ist eine echte Äquivalenz; `pflicht_monoton` und `pflicht_bestimmt_bleibt` haben erfüllbare Hypothesen.
* Abs 2: „zumindest zwei“ ist `2 ≤ n`; „erforderlichenfalls“ als Wertung; Ausdehnung auf Abs 3 ist im Kopf als offen benannt (Frühere Lesart „nach dem Wortlaut nur Abs 1 und 1a“ ist ersetzt).
* Abs 5 nennt „Abs. 1 und Abs. 3“; das Modell gibt für Abs 1a `nichtInAbs5Geregelt`, nicht `false`.
* § 39: Sechs Voraussetzungen und sechs Konjunkte in `auskunft_ja_gdw`; Einkommenshöhe bleibt `offen`.
* § 44 Abs 3 Satz 2: Der Widerruf ist nur beim beurkundenden Träger `pflicht`, sonst `offen`.
* § 33 Abs 2 Satz 2 und § 48 Abs 2 Satz 2: `keine_hilfe_ab_21` ist für alle `alter ≥ 21` bewiesen, nicht für einen Wert; `grenze_21` und `grenze_18` belegen beide Seiten.
* Das Gesetz kennt ein Kostenersatz-Fenster von drei Jahren (§ 36 Abs 1 Satz 2 WKJHG); Zitat und Lesart „höchstens“ sind benannt.

Keine Rechtsauskunft. Siehe README.
