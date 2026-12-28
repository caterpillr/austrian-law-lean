# Review: Tanzschulgesetze OÖ, Steiermark, Wien, Vertiefung (28. 12. 2026)

Keine Rechtsauskunft. Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md` in zwei Stufen.

## Stufe 1: eigene Antworten, vor dem Lesen des Modells

Grundlage: Gesetzestexte Oö. TanzSchG 2010 (LOO), Stmk. TanzSchG 2014 (LST), Wr. TanzSchG 1996 (LWI, samt §§ 31 bis 33 aus dem RIS).

### Fragen

1. Rauchen in der Pause im Saal (Wien): **Nein.** § 14 Abs 4 (LWI40017098): Rauchverbot in den für Besucher zugänglichen Räumlichkeiten; die Pause ändert nichts.
2. Anerkennung und B1 (Wien): **Ja.** § 18 Abs 3 (LWI40017110): „jedenfalls“.
3. Zehn Monate im Staat ohne Regelung (Wien, vorübergehend): **Nein**, außer die Ausbildung zu diesem Beruf ist dort reglementiert (§ 25 Abs 2 Z 2, LWI40017117). Die Frage nennt nur den Beruf.
4. Mängel nicht behoben (Wien): § 12 Abs 2 Z 5 verlangt die Entziehung, **aber** Abs 5 erlaubt stattdessen die befristete Untersagung, wenn sie voraussichtlich genügt (LWI40017096). Also kein unbedingtes Ja.
5. Stimmrecht ohne Schule und ohne Antrag (Stmk): **Nein** nach § 20 Abs 3 (außerordentlich nur auf Antrag); Gegenlesart aus Abs 2 Z 2 („Tanzlehrerinnen und Tanzlehrer“ ordentlich). Lesart muss genannt werden (LST40016841).
6. Lehrgang in München: **Ja**, gilt und ist dem Verband zu melden (§ 12 Abs 2, LST40020514).
7. Verein nennt sich „Tanzschule“: **Nein** (§ 8, LST40016829; § 24 Abs 1 Z 3). Gegenfall: unterrichtet er nur künstlerische Tänze, ist das Gesetz nach § 1 Abs 2 nicht anwendbar; das Ergebnis ist dann offen.
8. Reine Tanzparty (OÖ): **Nein** (§ 11 Abs 1, LOO40010426; § 13 Abs 1 Z 4, bis 220 Euro). Grenze: eine Übungsveranstaltung (Perfektion) ohne Unterricht ist „Übung“ und erlaubt.

### Grenztage

- OÖ: Beginn der jeweiligen Fassung; davor keine Antwort (nicht „nein“).
- Stmk: 23. 6. 2014 keine Antwort, 24. 6. 2014 Antwort; §§ 12 und 19 in der Fassung ab 26. 11. 2016. Wahl „alle drei Jahre“ nach Wahl am 15. 5. 2027: am 15. 5. 2030 offen, ab 16. 5. 2030 nur, wenn keine Lesart mehr Raum lässt; 29. 2. 2028 → 28. 2. 2031.
- Wien § 6 Abs 2, vier Wochen ab Montag 1. 3. 2027: der 28. Tag ist der 29. 3. 2027 (Ostermontag). Bei Verschiebung nach § 33 Abs 2 AVG läuft die Frist bis 30. 3.; also am 30. 3. offen, ab 31. 3. sicher.
- Wien § 8 Abs 4, fünf Jahre: Anzeige 29. 2. 2028 → letzter Tag 28. 2. 2033.
- Wien § 21 Abs 5, sechs Monate: Vorschreibung 31. 8. 2027 → 29. 2. 2028; Ende am Sonntag mit Verschiebung offen.
- Wien § 22 Abs 4, drei Monate: ausgestellt 30. 11. 2027 → Vorlage 29. 2. 2028 noch gültig, 1. 3. 2028 nicht.
- Wien: LGBl 40/2024 gilt ab drei Monaten nach dem 5. 12. 2024 (§ 32 Abs 3); für damals anhängige Verfahren gilt die alte Fassung weiter (§ 31 Abs 4), alte Anerkennungen gelten weiter (§ 31 Abs 3).

### Gegenfälle je Gesetz

- OÖ: Altbewilligung 1951 gilt als Berechtigung (§ 14), also kein Verstoß nach § 13 Abs 1 Z 1; Witwe oder minderjährige Erben führen nach § 10 fort.
- Stmk: Bewilligung nach altem Recht gilt (§ 26); künstlerische Tänze und Turniertraining sind ausgenommen (§ 1 Abs 2).
- Wien: Entziehung kann zugunsten der Gläubiger unterbleiben (§ 12 Abs 4) oder durch befristete Untersagung ersetzt werden (Abs 5); anhängige Altverfahren (§ 31 Abs 4).

## Stufe 2: Vergleich mit dem Modell

Geprüft: `AustrianLawLean/{OoeTanzG/Befugnis,StmkTanzG/Anerkennung,StmkTanzG/Fortbetrieb,WrTanzG/Anerkennung,WrTanzG/Erloeschen,Fragen/TanzschulenVertiefung}.lean`, die Ergänzung in `site/befunde.md`, Prüfblatt. Die Gegenbeispiele unter 1.1 bis 1.6 wurden mit `#eval` nachgerechnet (kein Gesamtbuild). Von den Antworten der Stufe 1 weichen die Vier-Wochen-Frist (1.6) und die Frage zu den Mängeln (3.1) ab.

### Klasse 1: falsches Ergebnis

**1.1 `WrTanzG/Anerkennung.lean`, `genehmigungZuErteilen`.** § 20 Abs 2 Z 1 (LWI40017112) gilt nur für die Ausübung in einem Staat, „in welchem dieser Beruf nicht reglementiert ist“. Diese Voraussetzung ist keine Eingabe. `… .oesterreichOderEu false 12 true` ergibt `some true`, auch wenn der Staat den Beruf regelt und der nach Abs 1 erforderliche Nachweis fehlt. *Vorschlag:* Eingabe `dortReglementiert`; Abs 2 nur bei `false`; Beispiel für beide Fälle.

**1.2 `WrTanzG/Anerkennung.lean`, `kommissionOrdnungsgemaess` und `wr_kommission_faelle`.** § 6 Abs 2 (LWI40017090): Bleiben die Vorschläge aus, „hat die Wiener Landesregierung die Berufung nach Anhörung der säumigen Stelle vorzunehmen“. Das Modell verlangt trotzdem genau zwei Mitglieder aus dem Sechser- und eines aus dem Dreiervorschlag. Eine nach der Säumnisregel besetzte Kommission (`⟨1, 0, 1, …⟩`) gilt als nicht ordnungsgemäß, der Docstring nennt jede Abweichung einen Mangel. Außerdem fehlen „fachlich geeigneter Personen“ und die Bestellung auf fünf Jahre, obwohl `true` „ordnungsgemäß“ behauptet. *Vorschlag:* je Stelle eine Eingabe für die Säumnis (mit Anhörung); Eignung und Funktionsperiode als Eingaben oder die Funktion auf die Zahl der Mitglieder umbenennen und die Lücke nennen.

**1.3 `WrTanzG/Erloeschen.lean`, `unterrichtUnbefugt`.** § 29 Abs 1 Z 1 (LWI40017104) erfasst den Unterricht „in einer nicht geeigneten oder nicht als geeignet festgestellten Unterrichtsstätte (§ 14 Abs. 1)“. Der zweite Fall fehlt. Eine geeignete, aber nie festgestellte Stätte ergibt bei Befugnis `some false`. *Vorschlag:* Eingabe `alsGeeignetFestgestelltOderEntbehrlich` (§ 14 Abs 6, LWI40017098: Betriebsanlagengenehmigung oder Feststellung nach dem Veranstaltungsgesetz).

**1.4 `StmkTanzG/Anerkennung.lean`, `beitragspflichtig .offen = true`.** § 20 Abs 3 (LST40016841): Tanzlehrer ohne Tanzschule gehören als außerordentliche Mitglieder an, „wenn sie dies beantragen“. Ohne Antrag ist die Gegenlesart zu „ordentlich“ daher nicht „außerordentlich“, sondern gar keine Mitgliedschaft. Ein Pflichtbeitrag steht nicht fest. Der Docstring („beide zahlen“) und der Docstring von `stmk_mitglied_ohne_antrag` („der Beitrag aber jedenfalls geschuldet“, im Satz nicht bewiesen) sind falsch. *Vorschlag:* `Mitglied → Wertung` mit `.offen => .offen`.

**1.5 `OoeTanzG/Befugnis.lean`, `unterhaltungsveranstaltungUebertretung`.** § 13 Abs 1 Z 4 (LOO40013399) bestraft, wer „dem Verbot der Durchführung reiner Unterhaltungsveranstaltungen“ zuwiderhandelt. Das Modell verneint einfach die Zulässigkeit nach § 11 Abs 1 (LOO40010426). `.nein .nein` (etwa eine Versammlung, weder Unterricht noch Unterhaltung) ergibt `some .ja`. *Vorschlag:* `.ja` nur bei feststehend vorwiegender reiner Unterhaltung; „nicht vorwiegend Unterricht, aber keine reine Unterhaltung“ ergibt `.offen`; den Unterschied zwischen „reiner“ und „vorwiegend reiner“ als Lesart nennen.

**1.6 `WrTanzG/Anerkennung.lean`, `berufungOhneVorschlag` und `eignungspruefungZustaendig`.** § 6 Abs 2 (vier Wochen), § 21 Abs 5 (LWI40017113, sechs Monate). Die Lesart „keine Verschiebung“ liefert ein sicheres Ergebnis an einem Tag, der bei Verschiebung (§ 33 Abs 2 AVG) noch in der Frist liegt. Beispiele: Aufforderung 1. 3. 2027, der 28. Tag ist Ostermontag, am 30. 3. ergibt das Modell `.ja`. Vorschreibung 5. 3. 2027, Fristende Sonntag 5. 9., am 6. 9. ergibt es `behoerde`. AGENTS.md verlangt hier zwei Enden und dazwischen `offen`. *Vorschlag:* `GrundverkehrFrist.behoerdenfrist` wie bei `bescheinigungNichtZuAlt`; `wr_vorschlagsfrist_grenze` anpassen.

**1.7 `StmkTanzG/Fortbetrieb.lean`, `## Befunde` („Auffangtatbestand“).** Als Beispiel für Z 8 steht „Unterricht durch eine Person ohne Prüfung“. Das ist der Kernfall von § 24 Abs 1 Z 1 (LST40016845): Unterricht, „ohne die dazu notwendigen Voraussetzungen zu erfüllen“ (§ 11 Abs 1). *Vorschlag:* anderes Beispiel, etwa die unterlassene Ruhendmeldung (§ 16) oder der verwehrte Zutritt (§ 6 Abs 3). `stmk_auffang` entfaltet nur `ziffer` und taugt nicht als Schlüsselsatz.

### Klasse 2: Überbehauptung oder fehlende Voraussetzung

**2.1 `OoeTanzG/Befugnis.lean`, `fachkenntnisseNachgewiesen`.** Sicheres `nein`, obwohl § 5 Abs 1 und 2 (LOO40017969) weitere Wege öffnen (Oö. BAG, Verordnung zum Ersatz der Nachweise). § 5 steht nur unter „Nicht modelliert“. *Vorschlag:* Eingabe `anerkannt : Wertung`, oder `.offen` statt `.nein`.

**2.2 `WrTanzG/Erloeschen.lean`, `zuEntziehen`.** Bei Z 2 oder Z 3, die allein auf der Insolvenz beruhen, kann die Behörde nach § 12 Abs 4 (LWI40017096) absehen. Die Funktion sagt trotzdem unbedingt `.ja`, und kein Parameter erfasst das. *Vorschlag:* die Funktion als „Entziehungsgrund liegt vor“ benennen und dokumentieren, oder mit `absehenZulaessig` verbinden.

**2.3 `WrTanzG/Anerkennung.lean`, `ausgleichVorschreibbar`.** § 21 Abs 2: „ist die Verhältnismäßigkeit zu wahren“. Die Funktion liefert ohne diese Wertung `true`. *Vorschlag:* Eingabe `verhaeltnismaessig : Wertung`.

**2.4 `WrTanzG/Anerkennung.lean`, `titelFuehren`.** § 24 (LWI40017116) nennt nur, wann die antragstellende Person den Titel führen darf. `anerkannt = false` ergibt `.nein`, auch für jemanden, der die Wiener Prüfung zur diplomierten Tanzmeisterin abgelegt hat (§ 5 Abs 1 Z 2). *Vorschlag:* `.offen` („§ 24 regelt das nicht“); `wr_titel_faelle` anpassen.

**2.5 `StmkTanzG/Anerkennung.lean`, `anerkennungGiltInStmk`.** § 19 Abs 4 (LST40020515) ist eine hinreichende Regel. Für Personen außerhalb von Abs 2 ist `some false` ein Umkehrschluss. *Vorschlag:* dort `none` oder `.offen`.

**2.6 `WrTanzG/Anerkennung.lean`, `berufungOhneVorschlag`.** Ein verspätet erstatteter Vorschlag ist „nicht binnen einer Frist von 4 Wochen erstattet“. Die Eingabe `vorschlagErstattet : Bool` ergibt dafür sicher `.nein`. *Vorschlag:* Datum des Vorschlags als `Option Datum`, oder den Parameter als „fristgerecht erstattet“ führen.

**2.7 `WrTanzG/Anerkennung.lean`, `dienstleistungZulaessig`.** § 25 Abs 2 Z 2 (LWI40017117) verlangt die Ausübung „im Niederlassungsmitgliedstaat rechtmäßig“. „Rechtmäßig“ ist weder Eingabe noch Annahme. *Vorschlag:* in die Eingabe aufnehmen (`monateRechtmaessigImNiederlassungsstaat`) und im Docstring nennen.

### Klasse 3: Kleineres

**3.1 `frage_wien_maengel`.** „Muss entzogen werden?“ wird mit „Ja“ und dann mit der Alternative des § 12 Abs 5 beantwortet. Richtig ist „Nicht in jedem Fall“ bzw. „Offen“.

**3.2 `frage_wien_dienstleistung`.** Die Antwort „Nein“ setzt voraus, dass auch die Ausbildung dort nicht reglementiert ist (§ 25 Abs 2 letzter Satz). Die Frage nennt nur den Beruf. Ergänzen.

**3.3 `StmkTanzG/Anerkennung.lean`, Kopf „Geltungsbeginn“ und `ab2016`.** § 27a (LST40020517) nennt nur § 12 Abs 2, § 19 Abs 2 und § 25 Z 2. Die Aussage „für §§ 12 und 19“ ist zu weit; § 19 Abs 4 gibt vor dem 26. 11. 2016 unnötig `none`.

**3.4 `neuwahlFaellig`.** „alle drei Jahre“ als taggenauer Jahrestag mit sicherem `nein` davor und `ja` danach ist eine Lesart, die im Kopf fehlt. Kein Tag ist vom Gesetz genannt.

**3.5 `versagungZulaessig`.** „darf nur versagt werden, wenn“ (§ 23 Abs 5, LST40016844) ergibt bei vorliegendem Grund sicher `.ja`. Nach der Hausregel zu „nur wenn“ besser als „Versagungsgrund liegt vor“ benennen.

**3.6 `WrTanzG/Anerkennung.lean`, Kopf.** § 31 Abs 4 (LWI40017105: anhängige Verfahren nach der alten Fassung) und Abs 3 (alte Anerkennungen gelten weiter) fehlen; gerade die Anerkennungsfunktionen sind davon betroffen.

**3.7 `bezeichnungZulaessig` / `frage_stmk_bezeichnung`.** Ob Fortbetriebsberechtigte (§ 15) als „Inhaber“ zählen und ob § 8 für die nach § 1 Abs 2 ausgenommenen Tänze gilt, sollte als Lesart im Kopf stehen.

### Klasse 4: Prosa

- `WrTanzG/Erloeschen.lean`, Befunde: „Sechs Entziehungsgründe“; es sind sieben (Abs 2 Z 1 bis 6 und Abs 3).
- `WrTanzG/Anerkennung.lean`, Kopf: „Am dritten Monatstag“ ist unverständlich (gemeint: am Tag drei Monate nach der Ausstellung). „wechselt … den Ort“: es wechselt die Zuständigkeit. „ohne den Nachweis ist offen“: es entscheidet die Wertung. Bei `belegeNeuVorzulegen` sagen, dass `stichtag` der Tag der neuen Anzeige ist.
- Die Abschnitte „Nicht modelliert“ in `OoeTanzG/Betrieb.lean`, `StmkTanzG/Betrieb.lean` und `WrTanzG/Betrieb.lean` führen Stellen, die jetzt modelliert sind (etwa § 10 Abs 2 und § 13 Abs 1 Z 1 und 4 Oö.; §§ 8, 13, 20 Stmk.; §§ 6, 15, 21 Wr.). Auf die neuen Module verweisen.
- `site/befunde.md`: Die Zeile passt zu `stmk_mitglied_ohne_antrag`.

## Prüfblatt und Judikatur

- Drei „no effect“-Stellen nachgelesen: Oö. § 12 (Überwachung, Zuständigkeit) trifft zu. Wr. § 26 (LWI40017118) trifft nicht zu: Er begründet Pflichten zur Berufsbezeichnung; richtig ist „nicht modelliert“, wie im Modulkopf. Wr. § 1 ebenso: Abs 3 nimmt künstlerische Tänze und traditionelle Volkstänze aus, das ist eine Regel mit Rechtsfolge (im Bestandsmodul als „Nicht modelliert“ geführt).
- Judikaturabfrage wiederholt (`--suchworte Tanzschule --gericht Lvwg`, 28. 12. 2026): 13 Treffer, 10 gezeigt; nach den angeführten Normen keiner zu einem der drei Gesetze. Deckt sich mit den Modulköpfen.

## Erledigung

| Nr | Was getan wurde |
| --- | --- |
| 1.1 | `genehmigungZuErteilen` hat die Eingabe `dortReglementiert`; der Weg nach Abs 2 gilt nur ohne Reglementierung, mit Beispiel. |
| 1.2 | `Kommission` kennt Berufungen ohne Vorschlag nach Säumnis, fachliche Eignung und fünf Jahre Bestellung. |
| 1.3 | `unterrichtUnbefugt` hat die Eingabe `festgestelltOderEntbehrlich` (§ 14 Abs 6). |
| 1.4 | `beitragspflichtig` liefert eine `Wertung`, bei offener Mitgliedsart `offen`; Docstrings und Befund berichtigt. |
| 1.5 | `unterhaltungsveranstaltungUebertretung`: ohne reine Unterhaltung und ohne Unterricht `offen`; Lesart im Kopf. |
| 1.6 | `berufungOhneVorschlag` und `eignungspruefungZustaendig` rechnen über `GrundverkehrFrist.behoerdenfrist`; Grenzfälle mit Feiertag und Sonntag. |
| 1.7 | Anderes Beispiel im Befund; `stmk_auffang` als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| 2.1 | Eingabe `ersatzNachPar5` (Wertung). |
| 2.2 | Umbenannt in `entziehungsgrundVorliegt`, Docstring nennt Abs 4 und 5. |
| 2.3 | Eingabe `verhaeltnismaessig` (Wertung). |
| 2.4 | Ohne Anerkennung `offen`. |
| 2.5 | `anerkennungGiltInStmk` liefert eine `Wertung`, sonst `offen`. |
| 2.6 | Eingabe heißt `fristgerechtErstattet`. |
| 2.7 | Eingabe heißt `monateRechtmaessigInZehnJahren`, Docstring nennt „rechtmäßig“. |
| 3.1 | Antwort „Offen“. |
| 3.2 | Frage nennt Beruf und Ausbildung. |
| 3.3 | Kopf berichtigt; § 19 Abs 4 antwortet vorsichtshalber weiterhin erst ab 26. 11. 2016, weil die frühere Fassung nicht geprüft ist. |
| 3.4, 3.7 | Als Lesarten im Kopf. |
| 3.5 | Umbenannt in `versagungsgrundVorliegt`. |
| 3.6 | § 31 Abs 3 und 4 im Kopf genannt. |
| 4 | Formulierungen berichtigt; die Abschnitte „Nicht modelliert“ der drei `Betrieb`-Module auf den neuen Stand gebracht. |
