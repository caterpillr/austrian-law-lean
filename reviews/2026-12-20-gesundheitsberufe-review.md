# Review PR #1216: Gesundheitsberufe (HebG, MTDG 2024, PThG 2024, PlG 2013)

Stand: Worktree `/home/hsy/p/austrian-law-lean-p1216` (Branch pr-1216). Gelesen: alle vier Module, `Fragen/Gesundheitsberufe.lean`, `site/build.py`, `site/befunde.md`, `site/module.md`, `stand/*.json`, die vier Review-Berichte des PR.

**Wichtige Einschränkung:** Die Gesetzestexte (NOR40243905/-911, NOR40264008/-062, NOR40261779/-826, NOR40155190/-191) liegen nicht im `.ris-cache` des Worktrees und nicht im Hauptrepo. `tools/saetze.py --offline` meldet „FEHLT“ für alle. Die Prüfung der Gesetzestexte (Pkt 1) beruht daher nur auf den Zitaten in den Modulköpfen. Was dahinter liegt (die `[…]`-Auslassungen, Abs 3 von § 55 PThG, Inkrafttreten) ist **nicht geprüft**. Keine eigene RIS-Abfrage.

## Befunde

### Klasse 1 (falsches Recht): 0
Im Gezeigten ist kein falsches Recht nachweisbar. Offene Punkte (Wiederholungs-Strafrahmen, Inkrafttreten) stehen unter Klasse 2 und 3, weil der Text fehlt.

### Klasse 2 (fehlende Stelle): 3

**2.1 Inkrafttreten und Übergang fehlen (MTDG 2024, PThG 2024).**
- `MTDG/Berechtigung.lean`, Kopf, „Nicht modelliert“: Das Gesetz ist BGBl. I Nr. 100/2024. Das Modul sagt nichts zum Inkrafttreten, zum Außerkrafttreten des MTD-Gesetzes (BGBl. Nr. 460/1992) und zu den Übergangsbestimmungen (Weitergeltung bestehender Berechtigungen). Das schlägt auf die Eingabe `berechtigt` durch.
- `PsychThG/Berechtigung.lean:91` hat nur den Halbsatz „Übergangsrecht (§§ 59 bis 63)“. Es fehlt: Ab wann gilt § 8 PThG 2024, und wird das PThG 1990 zugleich aufgehoben?
- Das Modul zitiert das alte § 13 Abs 3 PThG 1990 als Analogie. Dann muss der Kopf auch sagen, bis wann das alte Recht galt.
- Fix: je Modul zwei Sätze im Kopf. Inkrafttretensdatum aus dem Schlussparagraphen, und Folge für `berechtigt` (Berechtigte nach altem Recht gelten als berechtigt?). Ist der Text nicht gelesen: „nicht geprüft“.
- Dieser Punkt ist von meiner Seite **nicht verifizierbar**, daher nur Klasse 2.

**2.2 Wiederholung und Strafschärfung beim Strafrahmen (PThG § 55 Abs 3, MTDG § 57, HebG § 54a).**
- `PsychThG/Berechtigung.lean:~91` führt „Strafschärfung nach Abs 3“ unter „Nicht modelliert“. Die Funktion `imStrafrahmen` und der Satz `strafrahmen_grenzen` sagen aber „Strafrahmen 250 bis 5 000“, ohne zu sagen, dass das nur der Regelrahmen von Abs 4 ist. Ist Abs 3 auch auf Z 1 von Abs 4 anwendbar (Wiederholung), ist die Obergrenze 5 000 nicht die absolute Grenze.
- Gleiches Muster: HebG `imStrafrahmen` (3 600) und MTDG (5 000).
- Fix: Docstring von `imStrafrahmen` (alle vier Module) und der Befund „Strafrahmen“ im Kopf: „Regelrahmen; ein höherer Rahmen bei Wiederholung nach Abs 3 ist nicht modelliert“. Vorher den Text prüfen, ob es bei HebG und MTDG einen Wiederholungsrahmen gibt (nicht geprüft).

**2.3 Nicht gelesene Auslassung in § 8 Abs 4 PThG 2024.**
- Das Zitat im Kopf, `PsychThG/Berechtigung.lean:~21`, ist als „(Auszug)“ geführt: „dürfen ihre Berufsbezeichnung samt Zusatzbezeichnung […] sofern kein Bezug … weiterhin … führen“. Die Auslassung `[…]` kann eine weitere Voraussetzung oder Einschränkung enthalten (etwa Methoden- oder Weiterbildungsbezeichnungen).
- Das Modell und der Befund „vier Voraussetzungen“ sagen, die Voraussetzungen seien vollständig. Das ist ohne den Volltext des Absatzes nicht belegt.
- Fix: im PR bestätigen lassen, dass die Auslassung nichts Zusätzliches verlangt, oder den vollen Absatz zitieren.

### Klasse 3 (schwacher Satz, offene Lesart): 8

**3.1 Mutationsüberlebender: `fallgruppeAbs4` und `hinweisNichtausuebung` werden nie als fehlend getestet (PThG).**
- Die Datei: `PsychThG/Berechtigung.lean`, `ausnahmeAbs4`, Befund „vier Voraussetzungen“ im Kopf und in `site/befunde.md`.
- Wo steht `fallgruppeAbs4 = false` oder `hinweisNichtausuebung = false` mit `berufsangehoerig = true`, `berechtigt = false`, `fuehrtBezeichnung = true`, und `inlandsbezug` ≠ `.ja`?
  - `ausnahme_nur_berufsangehoerige` setzt `berufsangehoerig = false`.
  - `inlandsbezug_offen` und die Beispiele „Ruhestand“ und „offen“ setzen beide auf `true`.
  - Das Z3-Beispiel hat `hinweis = false`, aber `inlandsbezug = .ja`. Die Ausnahme scheitert dort schon am Inlandsbezug.
- Löscht man in `ausnahmeAbs4` den Faktor `p.fallgruppeAbs4` oder `p.hinweisNichtausuebung`, bleibt jeder Satz und jedes Beispiel grün. Von den vier Voraussetzungen im Titel des Befunds sind nur zwei (Berufsangehörige, Inlandsbezug) belegt.
- Fix: zwei Sätze (oder Beispiele): „ohne Hinweis → Verstoß `ja`“ und „ohne Fallgruppe → Verstoß `ja`“, beide mit `inlandsbezug := .nein`, `berufsangehoerig := true`. Danach `tools/mutiere.py --def ausnahmeAbs4` im Gate lassen (im Worktree nicht gebaut, daher von mir nicht gelaufen). Der Befundtitel „hat vier Voraussetzungen“ trägt sonst nur zwei.

**3.2 Textgrundlage der Ausnahme-Logik (PThG Abs 4): Umkehrschluss über Abs 6.**
- Der Befund sagt: Ohne Berechtigung darf die Bezeichnung „nur“ führen, wer Berufsangehörige ist, in eine Fallgruppe fällt, den Hinweis führt, „und nur sofern kein Bezug“.
- Abs 4 ist eine Befugnis („dürfen … weiterhin … führen“) mit „sofern“. Nach Hausregel (Ermächtigungen hinreichend; „sofern“ ohne „nur“ nicht abschließend) folgt aus dem Fehlen einer Bedingung nicht von selbst „Verstoß“. Das Ergebnis `ja` bei fehlendem Hinweis oder bei Inlandsbezug (`inlandsbezug_ja_titelverstoss`) stützt sich nur auf die Gesamtschau von Abs 6 („den dort genannten Personen vorbehalten“) und Abs 4.
- Das ist vertretbar. Der Kopf und der Befund sollen es aber als Textgrundlage nennen („nur“ steht im Gesetz nicht; es folgt aus Abs 6). Alternativ: Inlandsbezug `.ja` als `offen` führen, wenn Abs 6 nicht trägt.
- Fix: ein Satz im Kopf: „Dass die Voraussetzungen des Abs 4 zusammen notwendig sind, ergibt sich aus Abs 6 (Vorbehalt), nicht aus einem ‚nur‘ in Abs 4.“

**3.3 PlG § 4 Abs 4 vs. PThG § 8 Abs 7: ungleich behandelt, und Lesart ohne Beispiel (PlG).**
- `PsychG/Berechtigung.lean`, `verstoss`: Der Verstoß nach Abs 4 gilt auch für Berechtigte. Das ist fest verdrahtet. Der Kopf nennt es („Jede Bezeichnung“), aber kein Satz zeigt den Unterschied einer anderen Lesart. Das Beispiel „berechtigte Person mit täuschender Zusatzbezeichnung: Verstoß“ stellt nur das Ergebnis fest.
- Eine berechtigte Person kann ihre Berechtigung nicht „vortäuschen“, und das Modell macht daraus `ja`, sobald die Wertung `taeuschend` `ja` ist.
- Beim PThG ist dieselbe Frage (Personenkreis) eine Wertung (`abs7AuchBerechtigte`).
- Fix: Wertung `abs4AuchBerechtigte` analog (Voreinstellung `.offen`), oder im Kopf ausdrücklich als Lesart führen und ein Gegenbeispiel-Satz.
- Das ist die vom Autor genannte Wertung zu PlG § 4 Abs 3 nicht, die ist sauber (siehe unten); aber diese Lesart ist verdrahtet.

**3.4 HebG/MTDG: `uebertretungTitel` ist eine Umbenennung von `fuehrungVerboten` und steht allein in der Modultabelle.**
- `HebG/Berechtigung.lean`, `MTDG/Berechtigung.lean`: `uebertretungTitel p := fuehrungVerboten p` (Identität). Die einzigen Sätze (`verboten_genau_ohne_berechtigung`, `fuehrung_ohne_berechtigung_uebertretung`) entfalten nur die Definition und sind „ausgewiesen“. Die Beispiele sind Auswertungen.
- Schlüsselfunktion in der Modultabelle: `uebertretungTitel` ist eine Funktion, kein Rechtssatz. Der Name steht in `HebG` und `MTDG` gleich; das ist nicht eindeutig im Projekt (AGENTS.md 3: Satznamen eindeutig).
- Die Module bringen wenig mehr als den Wortlaut. Das sagt der PR offen. Die Wiederverwendung ist schwach: HebG und MTDG haben buchstabengleichen Code (`Person`, `fuehrungVerboten`, `imStrafrahmen`, `strafrahmen_grenze`, `verboten_genau_ohne_berechtigung`).
- Fix (klein): Eine gemeinsame Hilfsstruktur `Titelschutz` (Berechtigung, Führen, Höchststrafe) in `Grundlagen` oder in einem Modul, das HebG, MTDG und die beiden anderen importieren; sonst wenigstens die Namen unterscheiden (`hebammeTitelUebertretung`, …) und aus der Modultabelle entfernen, was nur eine Definition ist.

**3.5 Satznamen in `-- Modultabelle:` nicht projektweit eindeutig.**
- `verstoss_monoton` steht in `PsychThG`, `PsychG` und `AStG/Informationspflicht` (dort ebenfalls in der Modultabellenzeile). `uebertretungTitel` steht in HebG und MTDG.
- Die Namen `strafrahmen_grenze`/`strafrahmen_grenzen`, `taeuschend_ja_verstoss`, `taeuschend_offen_offen` kommen mehrfach vor (auch in anderen Modulen: LDG, TSchischG, PStG, AlVG, SchUG). Sie sind nicht in der Tabelle, aber der Autor listet sie im Kopf.
- Fix: eindeutig machen, z. B. `psychthg_verstoss_monoton`, `psychg_verstoss_monoton` (die Praxis im Repo: Zusatz je Gesetz). `site/befunde.md` und Kopftexte nachziehen.

**3.6 PThG: `berechtigt = true` und `berufsangehoerig = false` ist eine unmögliche Eingabe, die nicht abgefangen wird.**
- Eine Berechtigte nach § 8 Abs 1 ist Berufsangehörige (Berufsliste). Das Modell lässt die Kombination zu und liefert still `nein`/`offen`. Wer sie eingibt, erhält ein Ergebnis wie für einen konsistenten Fall.
- Fix: im Feld-Docstring sagen „`berechtigt` setzt `berufsangehoerig` voraus“, oder die Eingabe zusammenfassen (Typ mit drei Zuständen: nicht berufsangehörig / Berufsangehörige ohne aktuelle Berechtigung / berechtigt). Das trägt auch Z 2 (Ruhen) und Z 3 (Ausland) sauberer als die jetzige Lesart-Notiz.

**3.7 MTDG: „Berechtigung je Beruf“ ist eine einzige Eingabe.**
- Das MTD-Gesetz 2024 kennt mehrere Berufe (Physio-, Ergotherapie, Logopädie …). `Person.berechtigt` ist ein Bool. Der Aufrufer muss die Berechtigung für die gerade geführte Bezeichnung selbst abgleichen.
- Der PR nennt das als offene Frage 4. Die Frage Logopädin (`frage_logopaedin_berechtigt`) setzt `berechtigt := true` und beweist daher nur die Tautologie. Der Frage-Satz liefert keine Auskunft darüber, ob eine Berechtigte für den Beruf A die Bezeichnung von Beruf B führen darf.
- Fix: Eingaben `berechtigtFuer : Beruf` und `fuehrtBezeichnung : Beruf` (Aufzählung der Berufe nach § 1 Abs 1, soweit im Text vorhanden), dann ist das Verbot für „andere Berufsbezeichnung“ ein echter Satz. Oder die Grenze in der Frage deutlicher sagen („nur Berechtigung für genau diesen Beruf“).

**3.8 Bool `uebertretungTitel = false` kann als „keine Übertretung“ gelesen werden, obwohl nur der Titelfall geprüft ist.**
- HebG: Nicht modelliert sind Tätigkeit (§ 54a Abs 1 Z 3 erste Alternative) und die Z 1, 2, 4, 5. MTDG: Z 1, 2, 4 und § 3 Abs 5 Z 2 und 3.
- Das Ergebnis `false` heißt „im Titelfall keine“. Der Docstring und die Beispiele sagen das („soweit nur die Titelführung betroffen ist“), aber der Typ ist `Bool`. AGENTS.md: „nicht modelliert“ darf nicht als „straflos“ erscheinen.
- Fix: Name auf `titelfuehrungUebertretung` und Ergebnistyp mit Offen-Ausgang (oder `…Festgestellt`), oder Frage 1 und 2 klar auf „im Modell“ begrenzen. Frage 2 (Logopädin) antwortet „Ja“ mit `= false` als Beleg. Das ist durch den Satz gestützt, aber die Antwort „Ja, darf sich bezeichnen“ hängt an dem Bool.

### Klasse 4 (Prosa, Form): 7

**4.1 Code-Schrift um Parameter- und Feldnamen in Köpfen und Docstrings.**
- Betroffen u. a. `berechtigt`, `fuehrtBezeichnung`, `taeuschend`, `verwechselbar`, `inlandsbezug`, `abs7AuchBerechtigte`, `abs3VerlangtEcts`, `abschlussAbs2`, `abschlussAbs3`, `hoechststrafeEuro`. Das gilt im Kopf (Befunde, Rechtsprechung, „Nicht modelliert“) und in den Docstrings der Strukturen.
- Keiner der Namen steht in `site/code-ohne-api.txt` (nicht im Diff). Der PR sagt, `--api-index` lief ohne Fehler; ich konnte das ohne Bau nicht prüfen. Das Risiko: „mehrdeutig“ (`hoechststrafeEuro`, `imStrafrahmen`, `verstoss` gibt es in vielen Modulen) oder „gibt es nicht“ (Felder).
- Fix: in Prosa umschreiben („die Wertung zur Täuschung“, „die Eingabe zur Berechtigung“) oder in `code-ohne-api.txt` eintragen. Die CI (`check_links.sh`) wird es sonst finden.

**4.2 Label `negativkontrollen` fehlt.**
- AGENTS.md 3.3: Ändert ein PR `site/build.py`, ist das Label `negativkontrollen` zu setzen, sonst laufen die Negativkontrollen in der CI nicht. Der PR hat keine Labels. Die Änderung selbst ist harmlos (siehe unten). Ob das Label hier nötig ist oder ein Dokumentations-/Datenfall genügt, entscheidet der Maintainer.

**4.3 Kopf von `PsychThG/Berechtigung.lean`: Satzname/Absatz-Nummer in der Rechtsprechung widersprüchlich lang.**
- Der Abschnitt „Rechtsprechung“ ist sehr lang (Analogie, Wertung, Beispiel). Der Hinweis „Wer die Aussage des Rechtssatzes zur Verwechslungsfähigkeit überträgt, setzt … `verwechselbar = .nein`“ gehört in den Docstring des Beispiels, nicht in den Kopf.

**4.4 `verstoss` in `PsychG/Berechtigung.lean`: Docstring doppelt.**
- Der Docstring beginnt zweimal mit „Verstoß gegen § 4 …“ und „Verstoß nach § 5 in Verbindung mit § 4 …“ in einem Absatz. Straffen.

**4.5 Zitatformen.**
- ‚gemäß Abs. 1‘ (`PsychG`, Kopf) und ‚verwechselbare Berufs- und Zusatzbezeichnung‘ (`PsychThG`, Kopf und Docstring `verwechselbar`) sind Normwortlaut in ‚…‘. Hausstil: Normwortlaut in „…“ (das Gate prüft ihn dann). Entweder in „…“ setzen oder als eigene Wörter umschreiben.

**4.6 `stand/`-Eintragung uneinheitlich.**
- `stand/HebG-…json` und `stand/MTDG-…json` haben den Abschnitt `judikatur` je Gesetz, bei PThG und PlG liegen die Einträge in `stand/judikatur-allgemein.json`. Alle Einträge nennen nur `Vwgh`. Die Köpfe sagen, auch Justiz sei abgefragt worden (HebG, MTDG, PThG, PlG). Prüfen, ob das Register Justiz-Abfragen trägt (`gericht: Justiz`) oder ob die Aussage im Kopf enger sein muss.

**4.7 Kopf `PsychG`: „Fassung … zuletzt geändert durch BGBl. I Nr. 50/2025 (Fassung der Gesamtfassung am 13. Dezember 2026; das Inkrafttreten des Gesetzes ist nicht das Fassungsdatum)“.**
- Der Klammersatz erklärt etwas, was der Kopf gar nicht behauptet, und liest sich wie ein Rest aus einer früheren Review. Streichen.

## Zu den Prüfpunkten

**Pkt 1 (Recht).** Aus den Köpfen folgt: HebG Höchststrafe 3 600 (§ 54a Abs 1), MTDG 5 000 (§ 57 Abs 1), PThG 250 bis 5 000 (§ 55 Abs 4 und 5), PlG 15 000 (§ 5). Die Zahlen im Code stimmen mit den Zitaten überein. Gegen den Volltext **nicht geprüft** (Text fehlt offline). Subsidiarität PlG § 5 ist ehrlich als „nicht modelliert“ geführt. Inkrafttreten und Übergang: siehe 2.1.

**Pkt 2 (Hausregeln), kurz.**
- „Nur wenn“: Die Module haben keine „nur wenn“-Formulierungen im Gesetz außer § 8 Abs 4 („sofern“), siehe 3.2.
- Wertungen und Bezugstage: Beide vom Autor genannten Wertungen sind sauber. `abs3VerlangtEcts` (PlG § 4 Abs 3) und `abs7AuchBerechtigte` (PThG § 8 Abs 7) sind `Wertung := .offen`. Die Sätze `abs3_unter_300_haengt_an_lesart`, `abs3_ab_300_ects`, `berechtigte_taeuschung_haengt_an_lesart` zeigen den Unterschied. Das stimmt mit „Offene Lesarten nicht im Code entscheiden“ überein. `abs3_ab_300_ects` ist nach beiden Lesarten `ja`, korrekt.
- Keine Nat-Subtraktion; keine Fristen; kein `rfl` über wirkungslose Parameter außer den ausgewiesenen Entfaltungssätzen.
- Parameter ohne Wirkung: `hinweisNichtausuebung`/`fallgruppeAbs4` haben Wirkung in der Definition, aber keinen Test (3.1).
- Zählsätze: keine.
- Rechtsprechung: Gericht VwGH korrekt; als Vorgängerfassung und als Analogie gekennzeichnet; Zitate in »…« hinter ECLI auf derselben Zeile. `tools/zitate.py`: OK. `tools/hinweise.py`: 0 Fehler, 0 Hinweise, **3 Rechtssatz-Zitate nicht prüfbar** (kein Text im Zwischenspeicher des Worktrees). Der Wortlaut der beiden VwGH-Rechtssätze ist deshalb von mir **nicht geprüft**.
- Keine Namen von Privatpersonen; Dateinamen ASCII; keine `sorry`/`axiom`/`native_decide`; keine `Bool := …`-Voreinstellungen; Wertungen `.offen`.
- NOR fremder Paragraphen in den „Fassung:“-Zeilen: nur eigene Paragraphen. In Ordnung.

**Pkt 3 (`site/build.py`).** Die Änderung fügt dem Wörterbuch `FRAGEN_GRUPPE` den Eintrag `"Gesundheitsberufe": 1` hinzu (Gruppe 1, wie Patientenrechte, Arzneimittel, Organspende). Sie ist nötig, sonst hat die neue Fragen-Datei keine Gruppe, und richtig. Es wird nichts geladen, kein Netz, keine fremden Server; es ist eine reine Zuordnung. Label siehe 4.2.

**Pkt 4 (Werkzeuge).** `tools/stellen.py --streng`: „keine Module mit Stellen-Tags (Opt-in)“, also nichts zu prüfen. `tools/hinweise.py`: 0/0. `tools/zitate.py`: OK. Mutation nicht gelaufen (Worktree nicht gebaut); 3.1 ist durch Lesen der Beispiele begründet, nicht durch einen Lauf.

**Pkt 5 (Fragen).** Die vier Antworten stimmen mit Code und den Zitaten überein (Hebamme: Nein, Übertretung bis 3 600; Logopädin: Ja im Modell; Psychotherapeutin: Ja unter Annahmen, die genannt sind; Psychologin 299 ECTS: Nein, bis 15 000, Subsidiarität genannt). Die Antworten fangen mit Ja/Nein an. Schwachstellen: Frage 2 (3.7, 3.8), Frage 3 trägt nur den vollständig erfüllten Fall (3.1: der Satz würde auch mit gelöschtem Hinweis- oder Fallgruppen-Faktor halten).

## Geprüft und in Ordnung
- Zahlen der Strafrahmen gegen die Zitate in den Köpfen (beide Grenzen getestet).
- Wertungs-Verdrahtung PlG Abs 3 und PThG Abs 7 (Lesart als `.offen`, Monotonie-Sätze `verstoss_monoton` in beiden Modulen; Argumentliste deckt alle Wertungsfelder).
- Feststehend schlägt offen (`kein_titel_ohne_fuehrung`, `abs1_braucht_anerkennung_und_erfolg`).
- Grenze 299/300 ECTS mit Nachbarwerten; Abs 2 ohne ECTS.
- Zitatformen der Rechtssätze, Kennzeichnung Analogie und Vorgängerfassung, Gericht VwGH.
- `site/build.py`-Zeile, `AustrianLawLean.lean`-Importe, `site/module.md`-Zeilen alphabetisch.
- Dateinamen, Privatpersonen, `sorry`/`axiom`.

## Nicht geprüft
- Volltext der acht Normen (Zwischenspeicher fehlt): Auslassungen `[…]` in den Zitaten, Wiederholungsrahmen, Inkrafttreten, Übergang, Z 4 des § 57 MTDG, § 55 Abs 3 PThG.
- Wortlaut der VwGH-Rechtssätze (Zitate nicht prüfbar).
- Namensauflösung gegen die API (Bau fehlt), `check_links.sh`, Gate, Mutationsläufe.
- Ob die Ausnahme des Abs 4 Z 3 PThG (Auslandstätigkeit) bei fortbestehender Berechtigung den Hinweis verlangt (offene Lesart, im PR genannt).

## Zusammenfassung
Klasse 1: 0. Klasse 2: 3 (alle am fehlenden Gesetzestext hängend). Klasse 3: 8. Klasse 4: 7.

Urteil: **kleiner Fix.** Vor dem Merge: 3.1 (zwei fehlende Negativ-Sätze zu `ausnahmeAbs4`, sonst trägt der Befundtitel „vier Voraussetzungen“ nur zwei), 3.5 (eindeutige Satznamen in der Modultabelle), 2.1 bis 2.3 (am Text bestätigen oder als „nicht geprüft“ kennzeichnen). Der Rest (3.2 bis 3.8, 4.x) kann im selben Durchgang oder als Folge-Issue behandelt werden.
