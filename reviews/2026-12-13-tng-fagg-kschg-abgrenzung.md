# Semantische Prüfung: `AustrianLawLean/TNG/Abgrenzung.lean` und `AustrianLawLean/Fragen/Teilzeitnutzung.lean`

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` anhand der aktuellen Quelldateien (`AustrianLawLean/TNG/Abgrenzung.lean`, `AustrianLawLean/Fragen/Teilzeitnutzung.lean`, `AustrianLawLean/TNG/Begriffe.lean`) und der beigefügten RIS-Normtexte (`NOR40126614`, `NOR40126615`, `NOR40126617`, `NOR40126634`, `NOR40182076`, `NOR40204682`, `NOR40279239`).

## Prüfergebnis zu den Schwerpunkten

1. **Wortlaut der Zitate:** Die Zitate aus § 1 Abs 2 Z 9 FAGG (`NOR40279239`), § 3 Abs 1 Satz 1 und 4 sowie Abs 3 Z 4 KSchG (`NOR40204682`) und § 1 Abs 1 und 2 TNG 2011 (`NOR40126614`) stimmen wortgetreu mit den RIS-Texten überein. (Bei § 4 TNG 2011 in `AustrianLawLean/TNG/Abgrenzung.lean`, Z. 27–29, wird wortgetreu Abs 1 zitiert.)
2. **§ 3 Abs 3 Z 4 KSchG und Konkurrenz zum TNG:** Der Wortlaut von § 3 Abs 3 Z 4 KSchG nennt ausschließlich Verträge, die dem FAGG oder dem VersVG unterliegen, nicht das TNG 2011. Da § 1 Abs 2 Z 9 FAGG Verträge im Geltungsbereich der Richtlinie 2008/122/EG vom FAGG ausnimmt, sperrt Z 4 das Rücktrittsrecht nach § 3 KSchG dem Wortlaut nach nicht. Weder TNG 2011 noch FAGG, KSchG oder ABGB enthalten eine ausdrückliche Vorschrift, die § 3 KSchG bei TNG-Verträgen ausschließt. Die offene Frage, ob das TNG 2011 (als *lex specialis* bzw. vollharmonisierende Richtlinienumsetzung) § 3 KSchG verdrängt, wird ehrlich als `Wertung` modelliert.
3. **Fristzahlen und Ungleichungsrichtung:** Drei Kalendermonate umfassen für jedes gültige Datum ab 2000 tatsächlich 89 bis 92 Tage (Minimum z. B. 1. Februar bis 1. Mai im Nichtschaltjahr: 28 + 31 + 30 = 89 Tage; Maximum z. B. 1. März bis 1. Juni: 31 + 30 + 31 = 92 Tage). Das KSchG-Tagesmodell rechnet mit 365 Tagen für zwölf Monate (365 + 14 = 379 Tage; unter `## Rechnung (Lesarten)` offengelegt). Die Schranke `379 - (92 + 14) = 273` ist rechnerisch richtig und durch `beispiel_abstand_273` (1. März 2027) scharf belegt. Die Ungleichung in `ohne_information_kschg_laenger` (`TNG.Ruecktritt.endeKumulativ f.lage + 273 ≤ kschgEnde f none`) zeigt in die richtige Richtung (KSchG-Ende mindestens 273 Tage nach TNG-Ende). In der Prosa des Dateikopfs fehlt jedoch eine wesentliche Hypothese des Satzes (siehe Klasse 3).
4. **`gesamtende`, `gesamtende_offen_gdw`, Monotonie und Exaktheit:** `gesamtende`, `feststehend_schlaegt_offen`, `gesamtende_offen_gdw`, `gesamtende_monoton` und `gesamtende_exakt` sind formal und inhaltlich stimmig. Die Prosa entspricht den Sätzen bis auf drei kleinere Unschärfen (siehe Klasse 4).
5. **Neue Fragen in `AustrianLawLean/Fragen/Teilzeitnutzung.lean`:** `frage_verkaufsveranstaltung_urlaub` (Z. 88–98) ist richtig und vollständig beantwortet. `frage_frist_ohne_informationen` (Z. 100–112) ist im Ergebnis richtig beantwortet; eine im Beispiel gesetzte Annahme zur Übergabe des Vertragsdokuments bleibt ungenannt (siehe Klasse 4).
6. **Ehrliche Ergebnistypen und Defaults:** `Ausgang` (`.am tag` / `.offen`) trennt bestimmte Enddaten sauber von der offenen Wertungsfrage; die `Bool`-Funktionen (`faggAusgenommen`, `tngRuecktrittsrecht`) weisen die Bedeutung von `false` ausdrücklich aus; `kschgGeschaeft` und `gesamtende` verwenden keine stillen Defaults.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/TNG/Abgrenzung.lean`, Z. 56–60 (`## Wo die beiden Fristen auseinandergehen` ↔ `ohne_information_kschg_laenger`, Z. 205–208) — Klasse 3:**
   * **Behauptung in der Prosa:** „Fehlen dem Verbraucher bei Fristbeginn die Informationen nach § 5 Abs 1 TNG, endet die Frist nach § 9 Abs 1 TNG spätestens nach drei Monaten und 14 Tagen (Lesart `kumulativ`, siehe `TNG/Ruecktritt.lean`). Ist ihm keine Urkunde mit Belehrung nach § 3 Abs 1 KSchG ausgefolgt worden, steht ihm das Rücktrittsrecht nach KSchG zwölf Monate und 14 Tage zu. Für jedes gültige Datum ab 2000 endet die KSchG-Frist dann mindestens 273 Tage nach dem Ende der TNG-Frist (`ohne_information_kschg_laenger`; 273 wird erreicht, Beispiel `beispiel_abstand_273`).“
   * **Tatsächliche Aussage im Lean-Code:** `ohne_information_kschg_laenger` trägt zusätzlich die wesentlichen Hypothesen `hdok : f.dokument.toTag ≤ f.abschluss.toTag` (Übergabe des Vertragsdokuments spätestens am Abschlusstag) und `hi : f.informationen = none` (Informationen werden nie nachgereicht). Im Docstring des Satzes (Z. 201–202) sind beide Voraussetzungen genannt, im Abschnitt `## Wo die beiden Fristen auseinandergehen` (Z. 56–60) fehlen sie.
   * **Gegenbeispiel (gegen die uneingeschränkte Prosa in Z. 58–59):** Vertragsschluss `abschluss := ⟨2027, 3, 1⟩`, Übergabe des Vertragsdokuments einen Tag später `dokument := ⟨2027, 3, 2⟩`, `informationen := none`, `ruecktrittsformular := some ⟨2027, 3, 2⟩`. Nach § 8 Abs 2 TNG beginnt die TNG-Frist erst am 2. März 2027 (`f.beginnDatum = ⟨2027, 3, 2⟩`); drei Monate (92 Tage) plus 14 Tage ergeben `abschluss.toTag + 107`, während `kschgEnde f none = abschluss.toTag + 379` ab Vertragsabschluss rechnet. Der Abstand beträgt nur `272 < 273` Tage. Bei noch späterer Dokumentübergabe (z. B. `dokument := ⟨2027, 12, 1⟩`) endet die TNG-Frist sogar *nach* der KSchG-Frist (`abschluss.toTag + 380 > abschluss.toTag + 379`).

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/TNG/Abgrenzung.lean`, Z. 282–285 (`gesamtende_nie_vor_tng`) — Klasse 4:**
   * **Behauptung im Docstring:** „Welche Wertung auch gilt, das Ende liegt nie vor dem Ende nach dem TNG. Das entspricht § 1 Abs 2 TNG (keine Abweichung zum Nachteil des Verbrauchers).“
   * **Befund:** § 1 Abs 2 TNG (`NOR40126614`) lautet: „Soweit **Vereinbarungen** zum Nachteil des Verbrauchers von den Bestimmungen dieses Bundesgesetzes abweichen, sind sie unwirksam.“ Die Norm richtet sich gegen nachteilige vertragliche Vereinbarungen, nicht gegen die Gesetzeskonkurrenz mit einem parallelen gesetzlichen Rücktrittsrecht (§ 3 KSchG). Dass das Gesamtende nie vor dem TNG-Ende liegt, folgt aus dem eigenständigen Fortbestand des gesetzlichen Rücktrittsrechts nach §§ 8, 9 TNG, nicht aus § 1 Abs 2 TNG.

2. **`AustrianLawLean/TNG/Abgrenzung.lean`, Z. 51 und Z. 255 (`gesamtende`) — Klasse 4:**
   * **Behauptung in der Prosa (Z. 51):** „Das Modell trägt die Frage als `Wertung` (`kschgVerdraengt`, Voreinstellung offen).“
   * **Tatsächlicher Lean-Code (Z. 255):** `def gesamtende (kschgVerdraengt : Wertung.Wertung) (tngEnde : Nat) (kschg : Option Nat) : Ausgang` hat für `kschgVerdraengt` keine Voreinstellung (`:= .offen`); der Parameter muss an jeder Aufrufstelle ausdrücklich übergeben werden.

3. **`AustrianLawLean/TNG/Abgrenzung.lean`, Z. 140–149 (`kschg_neben_tng`) — Klasse 4:**
   * **Behauptung im Docstring (Z. 140–144):** „Für jeden Vertrag im Anwendungsbereich des TNG, den ein Verbraucher außerhalb der Geschäftsräume des Unternehmers (oder nach einer Werbefahrt in sie, Abs 2) abgegeben hat, ohne dass eine andere Ausnahme des § 3 Abs 3 KSchG zutrifft (Anbahnung durch den Verbraucher, keine Besprechungen, Bagatelle, Abwesenheit des Unternehmers), besteht das Rücktrittsrecht nach § 3 KSchG […]“
   * **Tatsächlicher Lean-Code (Z. 149):** Der Satz beweist `KSchG.Ruecktritt.hatRuecktrittsrecht (kschgGeschaeft v g b false) = true`, fixiert also `versVG := false` (kein Versicherungsvertrag). Anders als in `z4_trifft_tng_nicht` (Z. 133) und `## Befunde` (Z. 75) wird diese Voraussetzung im Docstring von `kschg_neben_tng` nicht erwähnt.

4. **`AustrianLawLean/Fragen/Teilzeitnutzung.lean`, Z. 100–112 (`frage_frist_ohne_informationen`) — Klasse 4:**
   * **Behauptung in Frage/Antwort (Z. 101–107):** Der Vertrag wurde am 1. März 2027 geschlossen, der Verbraucher erhielt das Rücktrittsformular, nie die Informationen nach § 5 Abs 1 TNG und nie eine KSchG-Urkunde; die Frist nach TNG ende im Modell 106 Tage nach dem Abschluss.
   * **Tatsächlicher Lean-Code (`ohneInformationen` in `AustrianLawLean/TNG/Abgrenzung.lean`, Z. 228–230):** `ohneInformationen` setzt stillschweigend `dokument := ⟨2027, 3, 1⟩` (und `ruecktrittsformular := some ⟨2027, 3, 1⟩`). Dass das Vertragsdokument am selben Tag übergeben wurde (maßgeblich für den Fristbeginn nach § 8 Abs 2 TNG), wird in Frage und Antwort nicht als Annahme genannt.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3: Prosa ohne Hypothesen von `ohne_information_kschg_laenger` | Abschnitt „Wo die beiden Fristen auseinandergehen“ nennt jetzt Übergabe des Dokuments spätestens am Abschlusstag und nie nachgereichte Informationen; Gegenbeispiel (Dokument später) vermerkt. Das Gegenbeispiel des Berichts (272 Tage) ist richtig. |
| Klasse 4: `gesamtende_nie_vor_tng` stützte sich auf § 1 Abs 2 TNG | Docstring: folgt aus dem Fortbestand des TNG-Rücktrittsrechts, nicht aus § 1 Abs 2. |
| Klasse 4: „Voreinstellung offen“ | Prosa korrigiert: Parameter ohne Voreinstellung. |
| Klasse 4: `kschg_neben_tng` ohne VersVG-Annahme | Docstring nennt `versVG := false`. |
| Klasse 4: Frage ohne Annahme zum Dokument | Frage nennt die Übergabe des Vertragsdokuments am Abschlusstag. |
