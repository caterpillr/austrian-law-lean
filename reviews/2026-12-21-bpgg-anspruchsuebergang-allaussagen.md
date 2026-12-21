# Semantische Prüfung: `BPGG/AnspruchsuebergangNachlassAllaussagen.lean` und `Fragen/BPGGAnspruchsuebergang.lean`

Geprüfte Dateien:
* `AustrianLawLean/BPGG/AnspruchsuebergangNachlassAllaussagen.lean`
* `AustrianLawLean/Fragen/BPGGAnspruchsuebergang.lean`

Verglichen gegen `AustrianLawLean/BPGG/AnspruchsuebergangNachlass.lean` (Kopf mit den Wortlauten der §§ 14a, 16, 17, 18a, 19 BPGG).

Grenzen der Prüfung: Lean war in dieser Umgebung nicht aufrufbar (`~/scratch/lean/env.sh` fehlt), die Sätze wurden von Hand gelesen, nicht gebaut. Das RIS-Zeitfenster war geschlossen; RS0133405 liegt nicht im Zwischenspeicher `.ris-cache/` und ist hier nicht gegen den Volltext geprüft (nur gegen die Abschrift im Ausgangsmodul).

## Kurzüberblick

* Die Sätze selbst sind inhaltlich richtig (Ungleichungen, `_gdw` nur dort, wo eine Äquivalenz steht; `auszahlung_gdw_vorschuss_plus_eins`, `rest_gdw_null`, `uebergang14a_gdw_null`, `mindestvorschuss_gdw_null`, `rest_nach_vorschuss_gdw` von Hand nachgerechnet).
* Die Prosa dreht an vier Stellen die Richtung der Monotonie um (Klasse 1).
* `AustrianLawLean.lean` und `site/module.md` sind nicht neu erzeugt (Klasse 2, Gate).
* Die Lesart „Abzug des Zuerkannten“ beim Vorschuss ist im Befund und in einer Frage zu stark durchgereicht (Klasse 3).

## Klasse 1 — Verdrehte Richtung

1. **`BPGG/AnspruchsuebergangNachlassAllaussagen.lean`, Dateikopf, Absatz „§ 16 Abs 2, Anrechnung und Rest“:** „der Rest … sinkt nie, wenn mehr gezahlt wurde (`rest_anti`)“. Der Satz beweist `restUebergegangenerAnspruch e' u ≤ … e u` für `e ≤ e'`, der Rest **steigt nie**, wenn mehr gezahlt wurde (er sinkt oder bleibt). „sinkt nie“ sagt das Gegenteil. Der Docstring des Satzes („desto kleiner der Rest (nie größer)“) stimmt.
2. **Dateikopf, Absatz „§ 18a, Vorschuss“:** „und sinkt nie, wenn mehr zuerkannt oder angerechnet wird (`mindestvorschuss_anti_zuerkannt`, `mindestvorschuss_anti_anrechenbar`)“. Bewiesen ist: Der Mindestvorschuss **steigt nie**, wenn mehr zuerkannt oder angerechnet wird. Gleiche Umkehrung wie in 1.
3. **Docstring `mindestvorschuss_anti_zuerkannt`:** „Mehr Zuerkanntes verkleinert den Vorschuss nie“. Bewiesen: Mehr Zuerkanntes **vergrößert** den Vorschuss nie (er wird kleiner oder bleibt gleich).
4. **Docstring `mindestvorschuss_anti_anrechenbar`:** „Mehr anrechenbare Leistungen verkleinern den Vorschuss nie“. Gleicher Fehler, richtig wäre „vergrößern … nie“.

(Zum Vergleich richtig: `uebergang14a_mono`, `uebergangSchadenersatz_mono`, `rechtzeitig_anti`.)

## Klasse 2 — Sachliche Fehler / Gate

1. **`AustrianLawLean.lean` und `site/module.md` nicht erzeugt.** `python3 tools/module_erzeugen.py --pruefen` meldet: fehlt `import AustrianLawLean.Fragen.BPGGAnspruchsuebergang`, fehlt die Tabellenzeile von `BPGG/AnspruchsuebergangNachlassAllaussagen.lean` in `site/module.md` (der Import des Allaussagen-Moduls selbst stand beim Lauf ebenfalls nicht in der Liste, die Meldung zeigt ihn nicht an, weil sie nach dem ersten Fehlenden abbricht; vor dem Commit prüfen). Abhilfe: `python3 tools/module_erzeugen.py`, danach beide Dateien mitcommitten.

Keine weiteren Klasse-2-Funde: Antworten und Beträge der Fragen stimmen im Modell (295,90 Euro = 29 590 Cent = 88 850 − 59 260; Mittwoch 2. 12. 2026 + 28 Tage = Mittwoch 30. 12. 2026).

## Klasse 3 — Überzogene Behauptungen / Lesarten / nicht mitbewiesene Teile

1. **Dateikopf, Überschrift „Fristen der §§ 14a, 18a und 19 im AVG-Zweig“ und Abschnitt `## Fristen (AVG-Zweig)`:** Zu § 18a gibt es keinen Fristsatz (`bescheidVerlangenEnde` kommt nicht vor, ebenso nicht `auskunftEnde` zu § 16 Abs 4). Bewiesen sind nur §§ 14a (`geltendmachungEnde_ge`, `rechtzeitig_*`) und 19 (`antragEnde_ge`). „18a“ streichen oder einen Satz ergänzen. Außerdem: Das Ausgangsmodul nennt den ASVG-Zweig den Regelfall (§ 24 BPGG); die Fristsätze gelten also für den Ausnahmezweig, das gehört in einen Satz des Kopfs bzw. der Annahmen.
2. **Befund „Ein Vorschuss nach § 18a kann bei Stufe 4 und höher nicht vorkommen“ (`mindestvorschuss_2026_ab_stufe_4`):** Die Überschrift steht ohne Vorbehalt, nur der Text darunter sagt „Unter der Lesart des Ausgangsmoduls“. Die Überschrift muss die Lesart nennen („im Modell mit Abzug des Zuerkannten“). Hinzu kommt: Unter dieser Lesart läuft der zweite Halbsatz von § 18a Abs 3 Satz 1 („sollte bereits ein Pflegegeld mindestens in Höhe der Stufe 3 rechtskräftig zuerkannt sein, sind Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 4 zu gewähren“) für Stufen 5 bis 7 und bei Stufe 4 immer leer. Das ist ein Hinweis, dass die Lesart fraglich ist (Vorschuss auf die Erhöhung, nicht Aufstockung bis zum Mindestbetrag), und gehört als offene Lesart in den Befund. Ein fest verdrahteter Abzug ist nach AGENTS Abschnitt 3 nur zulässig, wenn ein Satz den Unterschied an einem Beispiel zeigt; das Ausgangsmodul hat die Lesart genannt, aber keinen Satz für die Gegenlesart. Empfehlung: Gegenlesart als Parameter (`.offen`) oder ein Satz, der beide Lesarten an Stufe 4 gegenüberstellt.
3. **`mindestvorschuss_deckt`, `mindestvorschuss_gdw_null`, `mindestvorschuss_anti_*` und Kopfsatz „deckt immer den Betrag, den das Gesetz nennt“:** Alle vier folgen unmittelbar aus der Lesart (abgeschnittene Subtraktion, `mindestvorschuss_eq`). `_deckt` ist ohne Lesart-Vorbehalt formuliert und trägt `@key p18a/abs3/satz1` und `satz2`, obwohl Satz 2 („zu berücksichtigen“) gerade der Lesart-Punkt ist. Docstring von `_deckt` und der Kopf sollen „im Modell (Lesart Abzug)“ sagen.
4. **Frage `frage_vorschuss_stufe_4`:** Die Antwort „Nein, im Modell“ ist als Laienantwort zu hart, weil sie von der strittigen Lesart abhängt (Punkt 2), und kann als Auskunft gelesen werden. Besser: „Im Modell nein (Abzug des Zuerkannten); nach einer Lesart ohne Abzug stünde die Stufe 4 als Vorschuss zu; das Gesetz sagt es nicht.“ Der Satz im Beweis (∀ `a`, `= 0`) bleibt richtig. Die Annahme „Lesart des Modells“ ist zwar genannt, das Ergebnis „Nein“ steht aber vorn.
5. **Befund „Überzahlung durch Vorschuss ist nicht geregelt“:** Die Aussage über § 18a Abs 3 Satz 4 und 5 ist richtig, die Überschrift geht weiter („nicht geregelt“). Ob § 11 BPGG (Rückforderung zu Unrecht empfangener Pflegegelder, modelliert in `BPGG/AnrechnungRuhenRueckforderung.lean`) einen überzahlten Vorschuss erfasst, ist nicht geprüft. Schweigen von § 18a ist kein „nicht geregelt“ im ganzen Gesetz. Überschrift: „§ 18a Abs 3 Satz 4 und 5 regeln die Überzahlung nicht (Prüfung § 11 offen)“.
6. **Befund „Die Lücke zwischen Vorschuss und Auszahlung ist höchstens ein Monat … Der Antragsmonat selbst bekommt nur den Vorschuss“:** Der zweite Satz gilt nur, wenn die Karenz nicht nach dem Antragsmonat beginnt (`b ≤ a`, `auszahlung_gdw_vorschuss_plus_eins`). Beginnt die Karenz später, bekommt der Antragsmonat keines von beiden. Voraussetzung ergänzen.
7. **Befund `uebergang14a_laesst_dem_bezieher`:** Der Satz ist eine Folge von `uebergang14a_le_nachzuzahlen` (abgeschnittene Subtraktion). „Der dem Bezieher verbleibende Rest“ ist keine Aussage des § 14a, der Text sagt nichts über den Rest der Nachzahlung. Als Befund und in `frage_uebergang_nie_mehr` („der Rest der Nachzahlung bleibt dem Bezieher“) ist das mehr als bewiesen. Als „ausgewiesen: Umschreibung“ kennzeichnen und den Halbsatz in der Frage als Modell-Folgerung bezeichnen. Der Docstring „es geht nichts verloren und nichts über“ ist missverständlich („nichts über“ heißt hier nichts über die Nachzahlung hinaus).
8. **RS0133405 / `uebergangSchadenersatz_bei_erhoehung`:** Die Rechtssatz-Abschrift im Kopf (»Bei unfallbedingter Erhöhung eines schon zuvor bezogenen Pflegegelds tritt die Legalzession nach § 16 BPGG nur im Umfang der Erhöhung ein.«) ist in Wortlaut und Quelle (OGH 2Ob67/20x, ECLI) mit dem Ausgangsmodul identisch, aber hier nicht am Volltext geprüft (nicht im Zwischenspeicher, RIS geschlossen; vor dem Merge mit `tools/hinweise.py` bzw. im Zeitfenster abgleichen). Die Behauptung des Allaussagen-Moduls ist sachlich korrekt formuliert („Anwendung, die Rechnung Erhöhung gleich Unterschied ist eine Annahme“), aber der Satz beweist den Rechtssatz nicht: Der erste Teil ist `uebergangSchadenersatz_le_pflegegeld` mit `p := p1 - p0`, der zweite Teil `uebergangSchadenersatz_mono` (`p1 - p0 ≤ p1`). Der Rechtssatz steckt allein in der Wahl der Eingabe `p1 - p0`. Der Satz ist deshalb im Docstring als ausgewiesen (Instanz von `_le_pflegegeld` und `_mono`) zu kennzeichnen, nicht als Rechtsprechungsanwendung. Die Annahme muss ergänzen, dass die **ganze** Erhöhung unfallbedingt ist (der Rechtssatz sagt „unfallbedingter Erhöhung“; „Unterschied zweier Pflegegelder“ gilt nur dann als Umfang der Erhöhung). Positiv: Die Rechtsprechungsüberschrift „Keine eigene“ ist mit dieser Anwendung vereinbar, weil die Zeile den Rechtssatz als Quelle aus dem Ausgangsmodul nennt und nichts darüber hinaus behauptet.

## Klasse 4 — Hinweise, kleinere Mängel

1. `rechtzeitig_binnen_28_tagen`: Die Voraussetzung `a ≤ t + 28` schließt auch Daten vor dem Einlangen (`a < t`) ein; der Docstring sagt „binnen 28 Tagen nach Einlangen“. Kein Fehler im Modell (früher ist nie schlechter), die Prosa kann „spätestens 28 Tage nach“ sagen.
2. Kopf: „(`uebergang14a_gdw_null`, die Umkehrung steht in `uebergang14a_ohne_geltendmachung`)“: Es ist keine Umkehrung, sondern der Sonderfall `g = false`. Umformulieren.
3. Beispiele fehlen für `geltendmachungEnde_ge`, `rechtzeitig_anti` (kein Fall mit Verschiebung über ein Wochenende oder einen Feiertag) und für `antragEnde_ge` (nur das 28-Tage-Beispiel steht im `example`). Das `example` zu den Fristen deckt nur `rechtzeitig_binnen_28_tagen` und `rechtzeitig_asvg_offen`. Ein Grenzfall mit Fristende auf Feiertag (etwa die Beispiele des Ausgangsmoduls `antragEnde_beispiele`) soll auch hier stehen (AGENTS: Ein Grenzfall mit Feiertag gehört zu den Beispielen).
4. `@key p18a/abs1` an `auszahlungNachParagraph18a_gdw` und `@key p17/abs1` an `auszahlungsart_gdw_uebrige`: Beide Sätze sind ausdrücklich Umschreibungen; die Stelle ist schon im Ausgangsmodul gedeckt. `@key` an Umschreibungen ist überflüssig; bei `auszahlungsart_gdw_uebrige` nennt der Docstring Abs 2 und 3, der Tag nur `abs1`.
5. `uebergangSchadenersatz_le_*`, `uebergang14a_le_*`: Reine Folgen von `min` (`Nat.min_le_left/right`), im Gegensatz zu den `_gdw`-Umschreibungen nicht als ausgewiesen gekennzeichnet. Das ist vertretbar (Ungleichung, nicht `rfl`), dennoch als „(folgt aus `min`)“ ehrlicher, vor allem für die Modultabelle (`uebergang14a_le_nachzuzahlen` als Schlüsselsatz).
6. `frage_vorschuss_stufe_4`: Der Antrag auf den Vorschuss kommt vom Pflegebedürftigen (§ 18a Abs 3 Satz 1), die Fragende („Bekomme ich einen Vorschuss“) ist die Pflegende; außerdem setzt der Vorschuss ein laufendes Verfahren auf Gewährung oder Erhöhung voraus. Beides in der Frage nennen.
7. `frage_pflegender_allein`: Der Bruder ist als `kamUeberwiegendAuf = false`, `beteiligt = true` kodiert („nur an den Kosten beteiligt“). Das passt zur Frage; die zweite Hälfte („Hätte ich nicht beantragt, wäre das Ergebnis offen“) ist korrekt als `.offen` mit Begründung (§ 19 schweigt) ausgewiesen und kein Umkehrschluss.
8. Dateikopf: „Alle Sätze sind Aussagen über das Modell“ ist richtig und gut. Eine Aufzählung der Sätze ohne Allquantor gibt es nicht; `rechtzeitig_asvg_offen` ist ein Allsatz über Kalender und Daten, folgt aber unmittelbar aus der Definition `nachVerfahren` (ausweisen).

## Beantwortung der Prüffragen

* **∀ nur mit Allquantor, `_gdw` nur bei Äquivalenz:** Alle `_gdw`-Sätze sind echte `↔`; „immer“/„nie“ im Kopf stehen bei Sätzen mit Allquantor. Fehler nur in der Richtung der Monotonie (Klasse 1) und im Umfang der Fristüberschrift (Klasse 3, 1).
* **„ausgewiesen“:** Richtig bei `mindestvorschuss_eq`, `auszahlungNachParagraph18a_gdw`, `auszahlungsart_gdw_uebrige`; fehlend bei `uebergang14a_laesst_dem_bezieher`, `uebergangSchadenersatz_bei_erhoehung`, `rechtzeitig_asvg_offen`.
* **Fragen-Antworten und Annahmen:** Rechnung und Beträge stimmen; die Antwort zu `frage_vorschuss_stufe_4` hängt an einer nicht entschiedenen Lesart (Klasse 3, 4).
* **Lesarten:** Abzug des Zuerkannten richtig als Lesart im Kopf und in der Frage genannt, aber im Befund unvorsichtig (Klasse 3, 2 und 3). Fristbeginn § 16 Abs 4 wird nur als „bleibt dort ausgewiesen“ erwähnt, es gibt hier keinen Satz dazu (stimmt). Umkehrschluss aus Schweigen: `.offen` bei § 19 ist richtig behandelt; § 18a Überzahlung siehe Klasse 3, 5.
* **RS0133405:** Zitat deckt sich mit dem Ausgangsmodul, Anwendung ehrlich als Annahme, aber Satz ist Instanz allgemeiner Sätze (Klasse 3, 8); Volltext nicht geprüft.
* **Leere Sätze:** Keine Scheinaussage im Sinne eines nicht gelesenen Parameters oder einer Konstanten. Reine Folgesätze (`uebergang14a_laesst_dem_bezieher`, `mindestvorschuss_deckt`, zweiter Teil von `uebergangSchadenersatz_bei_erhoehung`) sind nahe an der Definition (Klasse 3, 3, 7, 8).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1, 1 bis 4 | Richtung der Monotonie in Kopf und Docstrings von `rest_anti`, `mindestvorschuss_anti_zuerkannt`, `mindestvorschuss_anti_anrechenbar` korrigiert („steigt nie“, „vergrößert nie“). |
| Klasse 2, 1 | Importe und Modultabelle mit `tools/module_erzeugen.py` erzeugt (Integrationscommit). |
| Klasse 3, 1 | Überschrift auf §§ 14a und 19 beschränkt; Hinweis auf § 24 BPGG (ASVG Regelfall) und fehlende Sätze zu § 16 Abs 4, § 18a Abs 4 ergänzt. |
| Klasse 3, 2 bis 4 | Lesart „Abzug“ in Kopf, Befundüberschrift und `mindestvorschuss_deckt` genannt; Befund nennt das Leerlaufen des Halbsatzes für Stufe 4 bis 7 als Hinweis auf eine fragliche Lesart, Gegenlesart bleibt offen und nicht modelliert; Frage antwortet „Im Modell nein“ mit der Gegenlesart und nennt Antrag des Pflegebedürftigen. |
| Klasse 3, 5 | Befundüberschrift auf § 18a Abs 3 Satz 4 und 5 beschränkt, Prüfung § 11 BPGG als nicht geprüft genannt. |
| Klasse 3, 6 | Voraussetzung (Karenz nicht nach dem Antragsmonat) im Befund ergänzt. |
| Klasse 3, 7, 8 | `uebergang14a_laesst_dem_bezieher` und `uebergangSchadenersatz_bei_erhoehung` als ausgewiesen gekennzeichnet; Annahme „ganze Erhöhung unfallbedingt“ ergänzt; Frage nennt die Folgerung als Modell-Folgerung. Volltext von RS0133405 weiterhin nicht gegen das RIS geprüft (siehe PR-Text). |
| Klasse 4, 1, 2, 4, 5 | Prosa angepasst („spätestens 28 Tage nach“, Sonderfall statt Umkehrung), `@key` an den Umschreibungen entfernt, `rechtzeitig_asvg_offen` als ausgewiesen; „folgt aus `min`“ bei `uebergang14a_le_nachzuzahlen` im Befund. |
| Klasse 4, 3 | Beispiel mit Feiertag (Neujahr) und `antragEnde` (Christi Himmelfahrt) ergänzt. |
| Klasse 4, 6 | Frage nennt Antrag des Pflegebedürftigen und laufendes Verfahren. |
