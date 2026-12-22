# Review der Lean-Aussagen: HG, IntG, StmkFischG, TÄG, ZTG, Fragen und Fälle (PR hg-intg-fischerei-freie-berufe)

Umfang: Sätze, Theoreme und Beispiele der 17 Dateien im Diff gegen `upstream/main` (`AustrianLawLean/HG/*`, `IntG/*`,
`StmkFischG/*`, `TAeG/Berufsberechtigung`, `ZTG/Befugnis`, `Fragen/{FischereiSteiermark,FreieBerufeZugang,Integration,PaedagogischeHochschule}`,
`Faelle/{Integrationspflicht,Mindeststudienleistung}`). Nicht geprüft: die Gesetzesauslegung und die Zitate gegen das RIS (kein Netz, kein Build).
Jede Aussage wurde im Quelltext gegen Docstring, Satzname und `## Befunde` gelesen; die Richtungen aller Ungleichungen wurden mit Zahlenbeispielen
gegengerechnet (Fristgrenzen, ECTS-Grenzen, Schonzeit über den Jahreswechsel, Gastkarte plus 27/28, Kostenfrist 18 Monate, Praxis in Hundertstel-Monaten):
alle stimmen.

Ergebnis in Kürze: keine verdrehte Ungleichung und keine falsche Rundungsrichtung (Klasse 1: 0). Ein sachlicher Widerspruch zwischen Prosa und Eingabe (Klasse 2: 1).
Der Rest sind überzogene Aussagen und kleinere Unschärfen.

## Klasse 1: Verdrehte Ungleichungen und Rundungsrichtung

Keine Funde.

## Klasse 2: Direkte sachliche Widersprüche (Prosa gegen Lean)

**2.1 `HG/Erloeschen.lean`, `beispiel_mindeststudienleistung`.** Der Docstring sagt: „mit 10 und 6 ECTS (Anerkennung während der Semester) ist die
Grenze von 16 erreicht“. Die Eingabe ist `[⟨10, …, false, true⟩, ⟨6, ⟨2026, 10, 31⟩, false, true⟩]`, also `anerkannt := false`; es ist keine Anerkennung. Der Zweig
`anerkannt = true ∧ waehrendDerSemester = true` (Leistung zählt) kommt in keinem Beispiel und keinem Satz vor; nur der Gegenfall (`anerkannt = true`, `waehrend = false`)
ist belegt (`anerkennung_ausserhalb_zaehlt_nicht`, Beispiel mit 8 ECTS). Eine Mutation von `(!l.anerkannt || l.waehrendDerSemester)` zu `!l.anerkannt` überlebt daher.
Vorschlag: eine Eingabe `⟨6, …, true, true⟩` mit Ergebnis 16 ergänzen und den Docstring angleichen.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile, Regelverstöße gegen AGENTS.md

**3.1 `IntG/Zielgruppen.lean`, `Gruppe.deutschkursNachParagraph4`, `Gruppe.asylOderSubsidiaer`, `wertekurs` (Zweig `.vertriebener => .nein`), `mitwirkungspflicht`,
`erklaerungspflicht`; Sätze `vertriebene_nur_deutschkurs`, `drittstaat_wertekurs_nur_mit_sozialhilfe`; `Faelle/Integrationspflicht.lean`, `person_c_deutschkurs_ohne_pflicht`.**
Wo § 4 oder § 5 eine Gruppe nicht nennt, gibt das Modell hart `.nein` und die Sätze sagen „nie“ („gibt es nie einen Werte- und Orientierungskurs“, „nie einen Deutschkurs“).
Das ist ein Umkehrschluss aus der Aufzählung („Personen nach § 3 Z 1, 2 und 4“), kein Text, der „nein“ sagt. AGENTS.md 3.2 („Schweigen des Textes ist nicht ‚nein‘“) verlangt
`.offen` oder einen Ausgang „nicht geregelt“, oder die Lesart muss als Lesart genannt sein und ein Satz den Unterschied zeigen. Die Docstrings nennen es nicht als Lesart.
Zumindest Name und Befund („nur Deutschkurs“, „nie“) sollten „im Modell, nach dem Wortlaut der Aufzählung“ sagen.

**3.2 `ZTG/Befugnis.lean`, `praxis_unter_halb_nie` und Befund „zählt nie, auch nicht über lange Zeit“.** Name und Befund sagen „nie“; bewiesen ist ein einziges Zahlenbeispiel
(120 Monate zu 49 Prozent). Der Allsatz (`∀ m, a < 50 → gewicht ⟨m, a, _, true⟩ = 0`) fehlt, folgt aber unmittelbar aus `Praxisblock.gewicht` und sollte bewiesen werden
(zusammen mit der Eingabe `anteil = 49` für alle `m`). Bis dahin „zum Beispiel“ statt „nie“.

**3.3 `HG/Anerkennung.lean`, `beispiel_pauschal_zusaetzlich` und der Befund „Die pauschale Anerkennung des Abs 3a kommt zusätzlich“.** Der Satz ist die Konjunktion zweier
unabhängiger `decide`-Aussagen (`pauschalHoechstmass … = 90` und `hoechstausmassEingehalten ⟨60, 30⟩ = true`); er zeigt nicht, dass die Anrechnung „nicht auf das Höchstausmaß
angerechnet wird“, denn es gibt kein gemeinsames Prädikat, das die andere Lesart ausdrücken und davon unterscheiden könnte. Nach AGENTS.md 3.2 („Offene Lesarten nicht im Code
entscheiden“) muss ein Satz den Unterschied der Lesarten an einem Beispiel zeigen, oder das Modell führt die Frage als Eingabe `.offen`. Der Befund liest sich wie ein
bewiesenes Ergebnis; der Zusatz „Lesart“ steht nur in Klammern.

**3.4 `HG/Erloeschen.lean`, `Sachverhalt.mindeststudienleistungFehlt : Bool` und `gruende`/`erlischt`.** Die Mindeststudienleistung hängt an einer Wertung (Behinderung,
`erloeschenMindest` kann `offen` liefern). `Sachverhalt` nimmt das Ergebnis als `Bool`; der Aufrufer muss `.offen` selbst entscheiden, und `erlischt` kann für Z 2a nie `offen`
sein. Das ist eine stille Projektion einer dreiwertigen Antwort auf `Bool` (AGENTS.md 3.2 „Keine stille Projektion“); `erlischt` heißt nicht `…Feststehend`. Entweder das Feld als
`Wertung` führen oder `erlischt` als `…Festgestellt` kennzeichnen und die Annahme im Docstring nennen.

**3.5 Fristen mit Hand-Rechnung ohne Kalender: `TAeG/Berufsberechtigung.lean` (`eintragungRechtzeitig`, `partiellRechtzeitig`, `niederlassungRechtzeitig`),
`Fragen/FreieBerufeZugang.lean` (`frage_eintragung_drei_wochen`); `IntG/Vereinbarung.lean` (`kostenFristEnde`, `anrechnungGilt`, `nachweisFrisch`).** Die Fristen sind
`Datum.plusTage`/`plusMonate`/`plusJahre` mit eigenem `Datum.le`; die Verschiebung nach Samstag, Sonntag, Feiertag (AGENTS.md 3.2 „Fristen nie von Hand rechnen“, „Rahmen,
Beginn, Richtung“) fehlt, und im TÄG-Modul steht nicht einmal, dass sie nicht gerechnet ist (Annahme 3 nennt nur den Fristbeginn). Die Frage beantwortet „bis 22. Dezember 2026“
als Antwort, nicht als Lesart ohne Verschiebung. Im IntG-Modul ist die Auslassung nur für `fristEnde` unter „Nicht modelliert“ genannt, nicht für die drei anderen Fristen. Ein
Grenzfall mit Fristende auf einem freien Tag fehlt in beiden Modulen.

**3.6 `Faelle/Integrationspflicht.lean`, `person_a_verzug` und Fall-Text; ebenso `IntG/Strafen.lean`, `strafbar_beispiele`, `IntG/Vereinbarung.lean`, `verzug_beispiele`.** Das
Fristende der Musterperson ist der 1. 3. 2026; das ist ein Sonntag. Fall und Beispiele behaupten ohne Vorbehalt „am 2. 3. 2026 war A säumig, am 1. 3. 2026 noch nicht“. Wäre die
Verschiebung nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb anwendbar (die der Modulkopf selbst als „kommt hinzu, wenn sie anwendbar ist“ nennt), endete die Frist erst am Montag, 2. 3. 2026,
und der Verzug begänne am 3. 3. 2026. Der Fall legt damit ein Ergebnis fest, das das Modell offen lässt. Entweder ein Muster mit Fristende an einem Werktag wählen oder den
Wochentag im Fall und in den Docstrings nennen (und als offen kennzeichnen).

**3.7 `IntG/Strafen.lean`, Befund „so lange der Nachweis fehlt, ist die Tat nicht beendet und nicht verjährt“ (`ohne_nachweis_tat_nicht_beendet`).** Der Satz ist `tatAbs1 none = none := rfl`
und sagt nur, dass es keine abgeschlossene `Tat` gibt; „nicht verjährt“ folgt nur aus der (nicht gezeigten) Annahme, dass `pruefe` ohne `Tat` nichts verjähren lässt. `person_a_dauerdelikt`
und `dauerdelikt_beispiel` zeigen „nicht verjährt“ erst nach der Nachholung. Der Befund verspricht mehr als der Satz; entweder „(im Modell: keine Tat, daher kein Verjährungsbeginn)“ oder ein
Satz über die Verjährung ohne Nachweis.

**3.8 `IntG/Zielgruppen.lean`, Befund „Die Mitwirkungspflicht hängt an der Zumutbarkeit, die Erklärung nicht (`mitwirkung_nie_ohne_erklaerung`)“.** Der Satz beweist nur die Implikation
`mitwirkungspflicht p z = .ja → erklaerungspflicht p = .ja`. Dass die Erklärung von der Zumutbarkeit unabhängig ist, folgt nur aus der Signatur (`erklaerungspflicht` hat kein `z`);
sinngemäß „ohne Rechtssatz, nur im Modell“. Die Unabhängigkeit als Satz (`erklaerungspflicht` unter `mitwirkungspflicht p .offen = .offen` bleibt `.ja`) wäre der belegte Befund.

**3.9 `IntG/Zielgruppen.lean`, `beispiele_nicht_leer`.** Docstring: „Jede Gruppe hat in den Beispielen einen Anspruch“. Es gibt vier Gruppen; für die subsidiär Schutzberechtigten gibt es weder
eine Beispielperson noch einen Satz (der Docstring zählt selbst nur Asylberechtigte, Vertriebene, Drittstaatsangehörige). Ein Beispiel für `subsidiaerSchutzberechtigt` (Deutschkurs, Wertekurs,
Mitwirkungspflicht) fehlt; der Zweig `asylOderSubsidiaer = true` mit Gruppe `.subsidiaerSchutzberechtigt` ist ungeprüft (Mutation `| .subsidiaerSchutzberechtigt => true` zu `false` überlebt).

**3.10 `StmkFischG/Fischerkarte.lean`, `pruefungsumfang_teilbefreiung`.** Der Satz heißt „Rechtsprechungssatz“, ist aber das Entfalten von `zuPruefen`
(`erstmalig && !nachgewiesen fb`), das nach dem Rechtssatz gebaut ist; `simp [zuPruefen]` beweist alle drei Teile. AGENTS.md 3.2 verlangt, dass ein Satz nur dann „Rechtsprechungssatz“ heißt, wenn
er über den Gesetzestext hinausgeht und die Aussage nicht bloß die Definition ist; hier gehört der Satz in die Kategorie „ausgewiesen (entfaltet die Definition)“, und die Verlängerung
(`erstmalig = false`: nie prüfen) ist im Satz nicht enthalten, nur im Beispiel. Docstring und Befund anpassen, Verlängerungsfall als vierten Teil beweisen.

**3.11 `Fragen/FreieBerufeZugang.lean`, `frage_studium_zwoelf_monate`.** Die Antwort sagt: „Praxis in einem früheren Studienabschnitt zählt nach dem Wortlaut nicht (Lesart)“. Das Modell kennt dafür
keine Eingabe: Ein Block `imStudium := false` zählt voll (`nachStudium`), egal wann er lag. Der Satz bildet die Aussage nicht ab; die Antwort ist entweder „nicht modelliert“ oder der
Block muss mit `art := false` bzw. einer eigenen Eingabe eingegeben werden.

**3.12 `Fragen/Integration.lean`, `frage_gesundheit_modul1_modul2`.** Die Frage nennt ein Gutachten, nach dem „ein Deutschkurs nicht zugemutet werden kann“; der Satz setzt dafür
`unzumutbar := .ja` (eine Wertung der Behörde) ohne dass die Antwort diese Annahme dort nennt, wo der Leser das Ergebnis liest (AGENTS.md 3.2, Kopf von `Grundlagen/Wertung.lean`).
Dazu: Die Frage lautet „Muss ich das Modul 1 erfüllen?“, bewiesen ist nur der Ausnahmetatbestand (`Gesundheit.modul1 = .ja`), nicht der Verzug.

## Klasse 4: Kleinere Unschärfen

**4.1 `HG/Anerkennung.lean`, `hoechstausmass_zusammen` (Docstring „Satz (Allaussage)“, Befund „zusammen schärfer als einzeln“).** Der Satz entfaltet `hoechstausmassEingehalten` (`simp; omega`) und ist nicht als „ausgewiesen“
gekennzeichnet (anders als etwa `lehrgang_immer_60`). Die „Schärfe“ zeigt erst `beispiel_hoechstausmass` (60/60 nicht, 60/30 ja).

**4.2 `HG/Anerkennung.lean`, `beispiel_zwei_monate`.** Der Docstring kündigt „Mit der Verschiebung: Geht der Antrag am 1. Oktober 2026 ein (Donnerstag), endet die Frist am 1. Dezember 2026 (Dienstag)“ an. Der 1. Dezember 2026
ist ein Dienstag und kein freier Tag, es wird also nichts verschoben; das Beispiel prüft die Verschiebung nicht. Ein Antragstag, dessen zweiter Monat auf ein Wochenende oder einen Feiertag fällt (etwa 25. 10. mit Ende 25. 12.),
würde den Satz `entscheidungsfristEnde` tatsächlich erproben (Mutation „`fristEndeMonate` zu `Datum.toTag (plusMonate …)`“ überlebt).

**4.3 `HG/Fristen.lean`, `fristLangGenug` und `beispiel_letzter_beginn_winter`/`…_zulassung`.** Die Zählweise (erster und letzter Tag zählen mit) ist als Lesart genannt, aber kein Beispiel zeigt den Unterschied zur anderen Lesart
(AGENTS.md 3.2 „Offene Lesarten“). Ebenso `IntG/Zielgruppen.lean`, `kursAlter`/`alter_grenze_beidseitig` (Vollendung zu Beginn des Geburtstags) und `IntG/Vereinbarung.lean`, `fristAbgelaufen`/`anrechnungGilt`/`nachweisFrisch`.

**4.4 `HG/Erloeschen.lean`, `erloeschenMindest_monoton_ects` und Befund „Mehr Leistung hilft immer“.** Der Satz zeigt Monotonie nur für den Ausgang `.ja`; für `offen` (bei offener Behinderungsfrage) und `nein` gibt es keinen Satz. „immer“ im
Befund ist damit auf `ja` beschränkt. Ferner: `erloeschenZ9` ist ein `if` über zwei Eingabedaten (das Semesterende ist Eingabe, nicht berechnet); `beispiel_z9` prüft nur diese Auswahl.

**4.5 `IntG/Vereinbarung.lean`, `Verlaengerung.wirksameMonate_le`.** Der Hilfssatz hat keinen Docstring und ist wortgleich zu `verlaengerung_hoechstens_zwoelf` (Identität als zweiter Satz). Der Befund „jede Verlängerung höchstens zwölf Monate“ ist damit
doppelt belegt; einen streichen. Außerdem sagt der Docstring von `verzug_beispiele` „ist es nie säumig“ (mit Erklärung nach Abs 5 Z 3, mit Gutachten); bewiesen sind Einzelfälle, nur `kein_verzug_mit_nachweis` ist ein Allsatz. „Nie“ durch „im Beispiel nicht“ ersetzen.

**4.6 `IntG/Strafen.lean`, `strafrahmen_ordnung` und `strafrahmen_grenzen`.** Beide sind `decide` über Konstanten (`abs1` bis `abs4`); sie beweisen nur, dass die Konstanten so lauten, wie sie definiert sind. Der Wert liegt in der Gegenprüfung gegen den Gesetzestext, nicht im Satz;
ein Befund „Strafrahmen“ trägt das nicht als Schlüsselsatz (AGENTS.md 3.2 „Konstante und Identität sind kein Modell“). Ferner: `dauerdelikt_beispiel` und der erste Teil von `person_a_dauerdelikt` liefern im `none`-Zweig des `match` ebenfalls `.nichtVerjaehrt`, bestehen also auch dann, wenn `tatAbs1 (some …)` aus Versehen `none` ergäbe; der `some`-Zweig ist nicht erzwungen
(der zweite Teil von `dauerdelikt_grenze_beidseitig` ist dagegen sicher).

**4.7 `StmkFischG/Fangregeln.lean`.** (a) Der Kopf nennt unter den Befunden „Im Modell: `regenbogenforelle_herbst_nicht_geschont`“; diese Deklaration gibt es nicht (nur `regenbogenforelle_schonzeit_nur_fruehjahr` und das Beispiel `example`); der Verweis ist veraltet.
(b) `salmoniden_schonzeit_gleich`: Der Befund sagt „nur ihre Mindestfanglängen unterscheiden sich (23, 50 und 23 cm)“; bewiesen sind die gleiche Schonzeit und die Maße der Seeforelle (50) und der Bachforelle (23), nicht das des Bachsaiblings (23), und die beiden Forellen mit 23 cm unterscheiden sich nicht;
„nur“ ist nicht bewiesen. (c) `tabelle_grenzen` („Grenzen für alle Arten“) belegt nur die Innenseite (erster und letzter Tag geschont); die Außenseite (Tag davor und danach nicht) steht nur für Hecht und Bachforelle in `schonzeit_grenzen`. Der Name sollte „Innenseite“ nennen.
(d) `hoechststrafeCent (_ : Verstoss)` ignoriert den Parameter (im Docstring als ausgewiesen konstant genannt; ein Parameter, den die Funktion nicht liest, ist nach AGENTS.md aber kein Modell), und `Fischerkarte.hoechststrafeCent` wird sonst nirgends gelesen.

**4.8 `StmkFischG/Fischerkarte.lean`.** (a) `unter14_unbegleitet_ohne_berechtigung` verspricht im Docstring einen „unter Vierzehnjährigen“, der Satz benutzt `unter14` nicht und gilt für jede Person ohne Karte und ohne Begleitung (auch für Erwachsene, die nur als Prüfungsbewerber begleitet würden); der Name
legt eine Altersabhängigkeit nahe, die es nicht gibt. (b) `abgabe_2026_2027` und `gastkarte_block_2027` („Befund“) beweisen nur Konstanten des Modells (`decide` über `if jahr = …`, `3360 / 20 = 168`); sie sind Tabelle, kein Befund über das Gesetz. Der eigentliche Befund (2026 alt, 2027 neu trotz
Inkrafttreten am 1. 9. 2026) ist die gewählte Lesart, nicht ein Satz.

**4.9 `TAeG/Berufsberechtigung.lean`, `ergebnis_verschieden_ja_nein`.** Der Docstring heißt „Satz (Offen-Ausgang exakt): Ist das Ergebnis offen, führen die Entscheidungen …“. Der Satz hat aber die Hypothese `tatsachenErfuellt b = true` und `eingetragen = true` (nicht „Ergebnis offen“), und der Kopf (Befunde) sagt ausdrücklich
„Das ist kein Satz `Exakt` im Sinne der Schnittstelle“. Docstring und Kopf widersprechen sich im Wort „exakt“; im Docstring „exakt“ streichen. Dasselbe gilt sinngemäß für `ZTG/Befugnis.lean` (dort kein entsprechender Satz zu `ja ≠ nein`; Vorschlag: nachziehen, damit beide Module gleich dastehen).

**4.10 `ZTG/Befugnis.lean`.** (a) `studiumAnrechnung_le` ist „Befund“ und folgt aus `Nat.min_le_left`; als ausgewiesen kennzeichnen. (b) `Praxisblock.anteil` ist nicht nach oben begrenzt: Ein Block `⟨12, 200, false, true⟩` zählt doppelt (24 Monate Gewicht). Der Text spricht von „Prozent der Normalarbeitszeit“; eine Obergrenze 100
(oder ein Satz, dass `anteil > 100` nicht zählt, bzw. die Annahme im Docstring) fehlt. (c) `praxis_drei_jahre_halbe_zeit`: „bei 71 fehlt ein Monat“; bei 71 Monaten zu 50 Prozent fehlen 50 Hundertstel-Monate (ein halber Vollzeitmonat), nicht „ein Monat“.
(d) `ohne_praxis_nicht_verleihbar`: Befund „auch mit allen anderen Voraussetzungen“; der Satz hat keine Hypothese zu den anderen Voraussetzungen (gilt immer); die Formulierung liest sich wie eine Bedingung.

**4.11 `Fragen/*`.** (a) `FischereiSteiermark.frage_gastkarte_vier_wochen`: Die Frage „Bis wann gilt sie?“ wird mit Lesarten beantwortet, der Satz zeigt nur den 29. 8. 2027 (beide Lesarten); der 28. 8. beider Lesarten ist nur im Beispiel der Datei `Fischerkarte.lean` belegt.
(b) `FreieBerufeZugang.frage_teilzeit_sechs_jahre`: Die Antwort nennt „mit 71 Monaten noch nicht“; der Satz enthält 72 und 48, nicht 71 (steht in `ZTG.praxis_drei_jahre_halbe_zeit`). (c) `PaedagogischeHochschule.frage_mindeststudienleistung`: Die Antwort nennt als Bedingung „die Nachfrist ist schon abgelaufen“; `erloeschenMindest` hat dafür keine Eingabe,
der Satz beweist die Bedingung nicht (die Antwort stimmt nur, wenn die ECTS bei Ablauf der Nachfrist gezählt sind). (d) `Integration.frage_strafe_modul1`: „Verjährt ist sie nicht allein durch Zeitablauf“ stützt sich auf `tatAbs1 none = none` (Definition), nicht auf `dauerdelikt_beispiel`; schwächerer Beleg als in `IntG.Strafen`.

**4.12 `Faelle/Mindeststudienleistung.lean`, `berger_mitteilung`.** Der Satz entfaltet `mitteilungspflichtig` an einem Konstruktor (`decide`); die Prosa „Frau Berger kann einen Feststellungsbescheid beantragen“ und „ohne Folge für die Mindeststudienleistung“ (`berger_meldung`) sind nicht als Sätze belegt.
Der Fall enthält im Sachverhalt einen erfundenen Namen (zulässig nach AGENTS.md 3.12, `Faelle/`).

## Zählung

* Klasse 1: 0
* Klasse 2: 1
* Klasse 3: 12
* Klasse 4: 12 (je mit Unterpunkten a bis d)

## Klasse-1/2-Funde (kurz)

* Klasse 1: keine.
* Klasse 2: `HG/Erloeschen.lean`, `beispiel_mindeststudienleistung`: Der Docstring beschreibt ein Beispiel „mit 10 und 6 ECTS (Anerkennung während der Semester)“, die Eingabe hat aber `anerkannt := false`. Der Zweig „anerkannt und während der Semester erbracht zählt“ wird nirgends geprüft.

Hinweis zur Fristenregel: Alle Fristgrenzen und Wochentage in den Beispielen wurden nachgerechnet (1. 3. 2026 ist ein Sonntag, 31. 10. 2026 ein Samstag, 4. 12. 2026 ein Freitag, 1. 10. 2026 ein Donnerstag, 1. 12. 2026 ein Dienstag); falsche Wochentage in Docstrings: keine.

## Erledigung

Je Fund in den folgenden Tabellen; „PR“ ist das Gesetzesreview, „LA“ bzw. „L“ das Review der Lean-Aussagen. Die Nachprüfung steht in `reviews/2026-12-22-ph-integration-fischerei-nacharbeit.md`.

### HG, TÄG, ZTG

| Fund | Was getan wurde |
|---|---|
| PR 3.2, LA 3.5 (TÄG Fristen von Hand) | `TAeG.bisEnde`: bis zum Ende `ja`, bis zum nächsten Werktag `offen`, danach `nein`; `partiell_grenze` mit Samstag und Pfingsten; AVG-Anwendbarkeit als Annahme 4. |
| PR 3.3, LA 3.5 (HG Stichtage am Wochenende) | `HG.Fristen.bisStichtag` (dreiwertig); `zulassungMoeglich`, `fortsetzungRechtzeitig` nutzen ihn; Z 2a über `erloeschenStichtag` (beide Rechnungen, sonst `offen`); `beispiel_stichtag`. `wirksamAb`: Gegenlesart in `lesart_rueckwirkung_unterschied`. |
| PR 3.4 (Z 3 andere Hochschule) | Feld `Neuzulassung.dieselbeHochschule`; sonst `offen`. |
| PR 3.5 (Abs 8 als „zulässig“) | `abs8BedingungErfuellt`, `ausgeschlossenNachAbs8`, `andere_hochschule_nach_abs8_gdw`; Z 2 samt „weil nicht möglich“. Abs 7 bleibt nicht gerechnet (Docstring). |
| PR 3.6 (Schweigen als `false`, Z 7) | `mitteilungspflichtig : Grund → Option Bool`, `mitteilung_nicht_angeordnet`; `Antrag43a` mit `anhaengig`; `erlischt : Sachverhalt → Wertung`. |
| PR 3.7 (Antrag statt Zulassung) | `zulassungMoeglich` und Frage sprechen vom Tag der Zulassung. |
| PR 3.13, LA (TÄG `nichtBefugt`) | `Ergebnis`: `befugtErloeschenZuErklaeren`, `befugtErfordernisOffen`, `nichtModelliert` (§ 7); Felder `dienstleistung`, `ausweisErhalten`, `erloschen`, `ruht`; Eintragung getrennt (`eintragungErfordernisse`); `wegfall_erst_mit_bescheid`. Fortbestand bis zum Bescheid als Lesart 5. |
| PR 3.14, LA 3.2 (Praxis unter 50 %) | `praxisErfuellt : … → Wertung` (`offen`, wenn erst mit der Zeit darunter); Allsatz `praxis_unter_halb_nie_ja`. |
| PR 3.15 (§ 6 Abs 2, Insolvenzfrist, Staatsangehörigkeit) | Felder `fachpraxisVorgeschrieben`/`fachpraxisMonate`, `Insolvenz` mit Datum (`innerhalbDreiJahre`, Jahrestag offen); Staatsangehörigkeit `false` ergibt `offen`; `beispiel_fachpraxis`. |
| PR 4.5, LA 4.10 | `zaehlendeArt`; Anteil bei 100 gedeckelt (Lesart 2); „halber Vollzeitmonat“; `studiumAnrechnung_le` ausgewiesen. |
| PR 4.6, LA 3.11 | Frage nennt den Ausschluss früherer Studienabschnitte als Lesart. (Abschnitt wird über `imStudium`/`zaehlendeArt` eingegeben.) |
| PR 4.8 | `fristLangGenugOhneBeginntag` zeigt den Unterschied; `entscheidungsfristEnde` bleibt beim AVG, weil § 25 Abs 1 HG es anordnet (jetzt im Kopf). |
| PR 4.9 | § 55 Abs 1 Satz 2 (erstes Semester) unter „Nicht modelliert“. |
| LA 2.1 | Beispiel mit anerkannter Leistung während der Semester (`beispiel_stichtag`), Docstring berichtigt. |
| LA 3.3 | `gegenlesartEingehalten`, Unterschied in `beispiel_pauschal_zusaetzlich`. |
| LA 3.4 | `mindeststudienleistungFehlt : Wertung`. |
| LA 4.1, 4.2 | `hoechstausmass_zusammen` ausgewiesen; Beispiel mit Fristende am 25. 12. |
| LA 4.3 (HG-Teil) | wie PR 4.8. |
| LA 4.4 | `erloeschenMindest_monoton_nein`. |
| LA 4.9 | TÄG-Docstring ohne „exakt“; ZTG `verleihung_verschieden_ja_nein`. |
| LA 4.11 b, c; 4.12 | 71 Monate aus der Antwort; Mindeststudienleistung „Stand nach Ablauf der Nachfrist“; `berger_mitteilung` = `none` (Meldung im Fall ohne eigene Folge). |

### IntG, Stmk. Fischereigesetz

| Fund | Was getan wurde |
|---|---|
| PR 3.1, L 3.6 (Fristende Sonntag) | `abgelaufen`: `nein` bis zum rechnerischen Ende, `ja` nach dem nach § 33 Abs 2 AVG verschobenen, dazwischen `offen`; `frist_offen_dazwischen`, `verzug_beispiele`, `person_a_verzug`, `tatbestand_beispiele` |
| L 3.5 (Fristen von Hand) | `anrechnungGilt`, `nachweisFrisch`, `kostenbeteiligung` liefern `Wertung` über `rechtzeitigMitOderOhneVerschiebung`; Beispiele mit Ende auf Sonntag |
| PR 3.8 (und/oder Z 5) | `z5_lesart_unterschied` |
| PR 3.9 (höchstens zwölf) | zweite Lesart `erlasseneMonate`/`fristEndeErlassen`, dazwischen `offen`; `verlaengerung_hoechstens_zwoelf` als ausgewiesen; Doppelsatz entfernt |
| PR 3.10 | `strafbarAbs1` → `tatbestandsmaessigAbs1`; `offen`, wenn die Anrechnung nach § 9 Abs 3 den Ausgang ändert (`anrechnung_offen`); § 9 Abs 1 Satz 2 unter „Nicht modelliert“ |
| PR 3.11 | Eingabe `altNachweis` (§ 28 Abs 5) in beiden Modulen; § 28 Abs 3, 4, 6, 7 unter „Nicht modelliert“ |
| PR 3.12, L 3.1, PR 4.7 | Funktionen nennen die Bestimmung (`deutschkursParagraph4`, `wertekursParagraph5und16a`, `mitwirkungspflichtParagraph6`, `erklaerungspflichtParagraph6`); „Anspruch“ und „nie“ gestrichen; Befunde sagen, was `nein` heißt |
| L 3.7, L 4.6 | Befund zur Verjährung eingeschränkt; Dauerdelikt-Sätze erzwingen den `some`-Zweig; Strafrahmen als ausgewiesen, nicht mehr Schlüsselsätze |
| L 3.8, L 3.9 | Erklärung bei Unzumutbarkeit in `mitwirkung_zumutbarkeit_offen`; `beispielSubsidiaer` in `beispiele_je_gruppe` |
| L 3.12, L 4.11d | Frage nennt die bejahte Unzumutbarkeit; Verjährungsfrage rechnet mit `pruefe` |
| PR 4.1 | Rechtsprechung in »…« mit ECLI auf derselben Zeile; `zitate_gate.py` für IntG und StmkFischG ohne Fund. Wortlaut gegen die RIS-Rechtssatzseiten geprüft (22. 12. 2026) |
| PR 4.4, L 4.5 | Docstring „halben Cent“; „nie säumig“ durch die Einzelfälle ersetzt |
| PR 3.16 (Z 2 Dauer) | `sperreZ2` mit Dauer und Grenze von drei Jahren, `sperreZ2_nach_drei_jahren`; Z 4: Tilgungsfrist als Teil der Eingabe `z4` ausgewiesen |
| PR 4.2, 4.10, 4.13, L 3.10, L 4.8 | Satz 1 und 3; `pruefungsumfang_teilbefreiung` ausgewiesen, mit Verlängerungsfall; Abgabe 2026 als Lesart, Tabellensätze ausgewiesen; `ohne_karte_und_begleitung_fehlt` |
| PR 4.3, 4.11, 4.12, L 4.7 | `entnahme_kein_verbot_gdw`, Frage nach dem Verbot; Lesart zu § 26a Z 1; veralteter Name, Bachsaibling 23 cm, `tabelle_grenzen_innenseite`; unbenutzte `Verstoss`/`hoechststrafeCent(_)` entfernt; Fall-Text Person B |
| L 4.11a | Gastkarten-Frage belegt auch den 28. 8. |
| L 4.3 (Zählweisen ohne Gegenbeispiel) | teilweise: Verschiebung jetzt offen; Altersvollendung bleibt benannte Lesart (Befund sagt „im Beispiel“) |
