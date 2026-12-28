# Review: TWFG 1991, Altförderungen, Kreditbedingungen, Bürgschaft, Gremien

28. Dezember 2026. Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Antworten allein aus dem
Gesetzestext (Fassung vom 28. Dezember 2026), dann Vergleich mit `TirWFG/Altfoerderungen.lean`, `Kreditbedingungen.lean`,
`Buergschaft.lean`, `Gremien.lean`, den Änderungen an `Eigentum.lean` und `Kuendigung.lean` und `Fragen/TirWFGAlt.lean`.
Keine RIS-Abfragen, nur gespeicherte Seiten. Kein Bau der Bibliothek.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine.

## Klasse 2 (sachliche Widersprüche)

**2.1 `Altfoerderungen.regelQuelle`, Gesetz 1954, Wohnbeihilfe.** Ergebnis `nichtGeregelt` (‚§ 45 ordnet nichts an‘), auch in
`quellen_beispiele` bewiesen. § 45 Abs 5 Satz 1 nennt aber das Wohnbauförderungsgesetz 1954: Beihilfen werden ‚in sinngemäßer Anwendung
der Bestimmungen dieses Gesetzes‘ gewährt. Vorschlag: für `.wfg1954` und `.wohnbeihilfe` `.dieses`, Satz anpassen.

**2.2 `regelQuelle`, Gesetz 1954, übrige Bestimmungen.** Etwa `.par23Abs1bis3` oder `.par25Abs5` gibt `nichtGeregelt`. § 45 Abs 4 lässt
dagegen die in § 36 Abs 1 lit c WFG 1968 angeführten Bestimmungen des Gesetzes 1954 weitergelten, und `quelle1954` sagt dafür
`.frueher`. Welche Bestimmungen das sind, ist nicht gelesen. Vorschlag: eigener Ausgang ‚offen, je nach § 36 Abs 1 lit c WFG 1968‘.

**2.3 `regelQuelle`, Landeswohnbaufonds, Eigenmittelersatzdarlehen.** `nichtGeregelt`, weil der Zweig `b = .eigenmittelersatz` vor dem
Fonds steht. Die Ausnahme für Eigenmittelersatzdarlehen steht nur in Abs 1; Abs 8 Satz 1 wendet die Bestimmungen des Fondsgesetzes ohne
Ausnahme weiter an. Vorschlag: `.frueher` für `.landeswohnbaufonds`.

**2.4 `Gremien.gesamtzahl`, Doc-Kommentar.** ‚Zahl der weiteren Mitglieder‘ mit den Werten 11 und 5. Weitere Mitglieder sind zehn und
vier (§ 37 Abs 1, § 40 Abs 1); 11 und 5 sind die Gesamtzahlen des § 37 Abs 2 und § 40 Abs 2 samt Vorsitzendem. Vorschlag: Text ändern.

## Klasse 3 (überzogene Behauptungen, fehlende Fälle)

**3.1 `Buergschaft.rueckstandGedeckt`, Wochenende.** Das Ende der drei Jahre wird still nicht verschoben. An ihm hängt eine Handlung
(Geltendmachung), Text und Rechtssatz sagen nichts, also ist das nach `AGENTS.md` eine offene Lesart. Der Zeuge liegt genau in diesem
Fenster: Der 2. Mai 2026 ist ein Samstag, `rueckstand_grenze` und `frage_buergschaft_alte_rate` antworten für den 3. Mai `false`. Mit
Verschiebung auf Montag, den 4. Mai, wäre der Rückstand noch gedeckt. Vorschlag: zwischen beiden Enden offen (`Fristende.Ende`), Frage
mit eindeutigem Datum. Die Frage ist außerdem allgemein gestellt und nur an einem Datumspaar bewiesen.

**3.2 `Kreditbedingungen.kreditZulaessig`, Fixzins unter 60 Monaten.** Ergebnis `some false`, obwohl der Doc-Kommentar selbst sagt, ob
der Kredit unter lit c falle, hänge vom Sollzins ab. Das Nichterfüllen von lit b ist kein Nein zu § 6 Abs 5. Vorschlag: `none`, oder den
Fall mit Sollzins führen und lit c prüfen.

**3.3 `frage_sollzins`.** Die Antwort ‚Nein, höchstens 3,850 %‘ nennt nicht, dass ein variabler Kredit einer Bausparkasse oder der
Wohnbauinvestitionsbank (lit a) keinen Zinsdeckel hat. Vorschlag: Annahme in die Antwort.

**3.4 `kreditZulaessig`, zinsenlose Kredite.** Z 2 bis 4 werden fest auf zinsenlose Kredite angewandt: Ein zinsenloser Kredit ohne
vereinbarte Anpassung des Sollzinssatzes ergibt `false`. Die Gegenlesart (Regeln über Zinsen setzen Zinsen voraus) liegt nahe und ist
durch keinen Satz gezeigt. Zudem beweist `laufzeit_grenze` einen zinsenlosen Kredit mit Sollzins 3,850 %, eine unmögliche Eingabe.
Vorschlag: für diesen Fall offen.

**3.5 `Buergschaft.sicherstellungZulaessig`, Eigentümer und `.andere`.** `.nein`, obwohl nach § 22 Abs 4 die grundbücherliche
Sicherstellung bis zu einer festgelegten Höhe entfallen kann (Abs 4 steht unter Nicht modelliert). Vorschlag: `.offen` oder Eingabe
zum Entfall.

**3.6 `Buergschaft.kreditBuergschaftsfaehig`.** Identität, also nach `AGENTS.md` kein Modell, trägt aber `@key 20000205/p12/abs1`.
Vorschlag: `Kreditbedingungen.kreditZulaessig` importieren und darauf abbilden, oder streichen und als nicht modelliert führen.

**3.7 `Gremien.umlaufAngenommen`.** Die Zahlen umfassen nur die übrigen Mitglieder, `vorsitzendeStimmeJa` wirkt nur bei Gleichstand
unter ihnen. Beim Fachausschuß sind es neun: Bei 5 Ja und 4 ohne Ja ist der Antrag immer angenommen. Zählt die Stimme des Vorsitzenden
mit, steht es bei seinem Nein 5 zu 5 und er ist abgelehnt. Die Lesart ist nicht genannt. Auch ‚in dringenden Fällen‘ (§ 38 Abs 5) fehlt
als Voraussetzung. Vorschlag: Lesart nennen und diesen Fall offen lassen, Dringlichkeit als Eingabe.

**3.8 `Altfoerderungen.mindestflaecheGilt`.** `some true` für jede Baubewilligung ab dem 1. Oktober 1991. § 2 Abs 2 letzter Satz erlaubt
aber bei der Wohnhaussanierung (außer Teilung und Neuschaffung) die Unterschreitung. § 45 Abs 3 Satz 2 sagt nur, wann die Mindestfläche
nicht gilt. Vorschlag: Funktion als ‚Ausnahme nach Abs 3‘ fassen.

**3.9 Rechtsprechung in den Köpfen.** ‚Keiner wendet eine der hier modellierten Bestimmungen an‘: OLG Innsbruck 17. April 2025,
1 R 7/25a (gespeichert, unter den sechs Treffern) begründet mit § 25 Abs 1, 2 und 5 TWFG 1991 (Veräußerungsverbot und Anspruch auf
Löschung nach acht Jahren, Förderungskredit von 2003, Objekt nach dem Gesetz 1968). `loeschungAlt` beruft sich auf § 25 Abs 5. Auch
`Eigentum.lean` (‚Keine Entscheidung zu §§ 9, 25, 26 oder 33 gefunden‘) ist damit überholt. Vorschlag: Entscheidung in beiden Köpfen
nennen.

**3.10 `@key` und Nicht modelliert zu § 45.** `p45/abs2` und `p45/abs5` stehen am ganzen Absatz, modelliert ist jeweils nur Satz 2.
Abs 5 Satz 1 (Beihilfen, der Hauptinhalt) steht auch nicht unter Nicht modelliert. Vorschlag: Satz-Schlüssel, Abs 5 Satz 1 eintragen.

## Klasse 4 (kleinere Unschärfen)

* **4.1 `zins_nach_kuendigung_gdw`:** Der Doc-Kommentar spricht von ‚den Abs-9-Bestimmungen‘, bewiesen ist nur `.par23Abs4bis6`.
* **4.2 Geltungsbeginn:** ‚Jede Funktion nimmt einen Stichtag‘ trifft nicht zu für `teilbetrag`, `anpassungstermin`, `z1`, `z5`,
  `hoechstsatz` (Kreditbedingungen) und `angenommen`, `umlaufAngenommen`, `mindestSitzungenJaehrlich` (Gremien).
* **4.3 `loeschungAlt`:** ‚samt § 25 Abs 5‘, aber `Eigentum.loeschungsAnspruch .frueher` wendet § 25 Abs 5 nie an.
* **4.4 `neufestlegungZulaessig`, `zuschussNeuZulaessig`:** Geprüft werden nur die Grenzen, nicht, für welche Förderungsgesetze § 32 die
  Verordnung erlaubt. Der Name sollte ‚Grenzen eingehalten‘ sagen.
* **4.5 `regelQuelle`, `zugesichert`:** Ein Wert für die schriftliche Zusicherung (Abs 1) und die gewährte Förderung (Abs 9).
* **4.6 Zeitablauf:** Bei den sechs Monaten (§ 12 Abs 3) und den 20 Jahren (§ 6 Abs 3) ist die Gegenlesart nicht genannt.

## Geprüft ohne Befund

Wörtliche Zitate in „…“ der vier Module gegen den Gesetzestext; § 6 Abs 1, 3 und 5 lit a bis c samt Grenzen; Rundung und Höchstsatz;
Lesart zu § 32 (keine Verkürzung unter 20 bzw. 10 Jahre, 6 %, 50 %); § 45 Abs 1 gegen Abs 9 für die Gesetze 1968, 1984,
Wohnungsverbesserung, Wohnhaussanierung und Stadterneuerung; § 45 Abs 2 Satz 2, Abs 3 und 8; d'Hondt-Beispiel und Gleichstand;
Beschlussfähigkeit, Mehrheit und Stichentscheid; Einberufung. Frühere Fassungen: § 6 weicht gegenüber 2021 nur in lit b ab, § 23 gar
nicht, § 45 und § 32 gegenüber 2017 nur in Fundstellen.

Im Prüfblatt neu gelesen: §§ 13, 14, 19 bis 21 und 29 ohne Wirkung auf die Funktionen (bestätigt). § 35 ist die Ermächtigung zu
Richtlinien, nicht ein Ausschluss des Rechtsanspruchs. § 2 ist nicht ganz ohne Wirkung (siehe 3.8). Die Einordnung von 1 R 7/25a als
‚kein TWFG 1991‘ in den Arbeitsnotizen ist falsch (siehe 3.9).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | `regelQuelle`: Abs 5 eingebaut (`inAbs5`), Wohnbeihilfe 1954 jetzt `dieses`. |
| 2.2 | Neuer Ausgang `Quelle.ungeklaert` für das Gesetz 1954 (Abs 4). |
| 2.3 | Landeswohnbaufonds (Abs 8) ohne Ausnahme für Eigenmittelersatzdarlehen: `frueher`. |
| 2.4 | Docstring `gesamtzahl` berichtigt. |
| 3.1 | `rueckstandGedeckt` nimmt einen Fristkalender, Wochenende `offen`; Frage mit Werktagen. |
| 3.2 | Fixzins unter fünf Jahren: `none`. |
| 3.3 | Frage nennt die gewöhnliche Bank. |
| 3.4 | Zinsenloser Kredit ohne Z 2 bis 4: `none`. |
| 3.5 | Eigentümer mit anderer Sicherstellung: `offen` (§ 22 Abs 4). |
| 3.6 | `kreditBuergschaftsfaehig` rechnet über `kreditZulaessig`. |
| 3.7 | `umlaufAngenommen`: Eingabe `dringend`, Antwort nur, wenn beide Lesarten zur Stimme des Vorsitzenden übereinstimmen. |
| 3.8 | Umbenannt in `mindestflaecheAusgenommen`. |
| 3.9 | OLG Innsbruck 1 R 7/25a in den Köpfen von `Altfoerderungen` und `Eigentum` genannt. |
| 3.10 | Satz-Schlüssel für § 45 Abs 2 und 5, übrige Sätze unter ‚Nicht modelliert‘. |
| 4.1 bis 4.6 | Docstrings und Köpfe berichtigt, `…Zulaessig` zu `…InGrenzen`, Gegenlesarten genannt. |

## Nachprüfung der Ergänzung (§§ 22 Abs 2 und 4, 37 Abs 6, Zuordnung der Stellen)

Zweiter Durchgang eines Agenten (Sonnet) ohne Vorwissen über den Commit mit den drei neuen Definitionen; die Rechenlogik stimmte mit dem
Wortlaut überein. Funde und Erledigung:

| Fund | Was geschehen ist |
|---|---|
| Video-Zugeschaltete sollten in `weitere` stehen, auch der Vorsitzende | Docstring berichtigt; mündliche Stimmabgabe als nicht modelliert genannt. |
| § 22 Abs 4 „kann“ als Pflicht formuliert | Docstring berichtigt. |
| § 42 Abs 2 und § 37 Abs 3 Satz 2 haben eine Rechtsfolge | `weitereMitglieder` (zu viele Anwesende: `none`) und `vertretungZulaessig` ergänzt. |
| Gründe zu § 37 Abs 10, § 38 Abs 6 und 7 zu kurz | Neu gefasst. |
| § 38 Abs 2 Satz 2 ohne Zuordnung, Stichtagsgrenzen ungeprüft, Annahmen und Teilumfang ungenannt | Ergänzt. |
