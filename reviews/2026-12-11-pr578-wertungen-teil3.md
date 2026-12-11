# Semantisches Review vom 11. Dezember 2026: PR #578 (pzauner), AP 177 Teil 3: Wertungsfelder in MarkSchG/Schutz, MarkSchG/Verletzung, ABGB/Nachbarrecht und MRG/Kuendigung

Geprüft nach `AGENTS.md` (Abschnitte 3 und 4, besonders 3.2 Wertungen); Muster in Gliederung und Strenge: `reviews/2026-12-10-pr557-wertungen-teil2.md` und `reviews/2026-12-10-pr541-wertungen-folge.md`. Gegenstand: Branch `pr578` (Commit `0384485` von pzauner, Merge `d403b9d` mit `main`), lokal. `git diff main...pr578` zeigt **zehn Dateien** (1719 Zeilen dazu, 463 weg): `MarkSchG/Schutz.lean`, `MarkSchG/Verletzung.lean`, `ABGB/Nachbarrecht.lean`, `MRG/Kuendigung.lean`, `Fragen/Miete.lean`, `Fragen/Wettbewerb.lean`, `Faelle/GeerbtesHaus.lean`, `Faelle/Sonnenbrot.lean`, `Praxisfaelle/KuendigungMahnung.lean`, `site/module.md`. Nichts in `paket/`, kein `sorry`, kein neues Axiom, kein `native_decide`.

Die Funde sind im Arbeitsbaum behoben, soweit sie sich in der Sache klären ließen (geändert wurden nur Docstrings und Texte in `MarkSchG/Verletzung.lean`, `Praxisfaelle/KuendigungMahnung.lean` und `site/module.md`; kein Code, keine Beweise; keine git- oder gh-Aktion). Was offen bleibt, steht unter „Issue-Kandidaten“ und „Hinweise“.

## Gesamturteil: übernehmen mit kleinen Korrekturen

Der Verhaltenserhalt ist **belegt**. Für alle Eingaben mit entschiedenen Werten (`ja`/`nein`, Tatsachen) liefert jede geänderte Funktion dasselbe Ergebnis wie auf `main` (rund 19,5 Millionen Vergleiche in vier Modulen, null Abweichungen). Die Umstellung auf dreiwertige Eingaben ist korrekt (ein entschiedenes Ergebnis bleibt bei jeder Verfeinerung) und exakt (jeder Offen-Ausgang hat mindestens zwei verschiedene Ergebnisse unter seinen Verfeinerungen). Die Offen-Ausgänge sind eigene Konstruktoren und wirken nie wie „zulässig“, „zugestimmt“ oder „gekündigt“. Die früheren `Bool := true`-Voreinstellungen (`dientEintrittsberechtigten`, `regelmaessigVerwendet`) sind jetzt `.offen`; der einzige Aufrufer, der sich darauf stützte (`Fragen/Miete`), nennt die Annahme jetzt ausdrücklich. Gefunden wurden nur Fehler in der Prosa (eine Auslegung stand wie ein Rechtssatz, eine Rechtssatz-Wiedergabe war übertrieben) und kleine Lücken in Köpfen und Beschreibung.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2 (behoben), Klasse 4: 7.

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen** (alle zehn), je Funktion alt (`git show main:<Datei>`) gegen neu.
* **Alt gegen neu, maschinell** (Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/a29e2e99-5d27-4c27-8765-3c9656be0eee/scratchpad/rv578/`, nichts im Repo): die Dateien von `main` wurden unter den Namensräumen `SchutzAlt`, `VerletzungAlt`, `NachbarrechtAlt` und `KuendigungAlt` übersetzt und neben die PR-Fassungen gelegt (`cmpSchutz.lean`, `cmpVerletzung.lean`, `cmpNachbarrecht.lean`, `cmpKuendigung.lean` und Varianten, je über `tools/begrenzt.sh`, `#eval`). Verglichen wird die `Repr`-Ausgabe nach Ersetzen der Namensräume; `Bool` (alt) gegen `Wertung.ofBool` (neu). Für die dreiwertige Prüfung gilt: **Korrektheit** (ein Ergebnis ≠ Offen bleibt bei jeder Verfeinerung gleich; Einzelschritte genügen nach Induktion), **Exaktheit** (ein Offen-Ergebnis hat unter den vollständig entschiedenen Verfeinerungen mindestens zwei verschiedene Ergebnisse) und **Monotonie** (`a = offen ∨ a = b`).

  | Funktion | Eingaben | Abweichungen |
  |---|---|---|
  | `Schutz.registrierung`, alle 9 Felder (2 Wertungen ja/nein, 7 `Bool`) | 512 | 0 |
  | `Verletzung.verbot` und `hatVerbotsrecht` (alt `Bool`, neu `Wertung`, nie `offen`): 3 × 3 Grade × 3 `Bool` × 4 Wertungen | 1152 je Funktion | 0 / 0 |
  | `Nachbarrecht`, Immission (8 Einwirkungen × 2 Wertungen × 3 `Bool`): `anspruchBeiImmission`, `ueberMassUndWesentlich`, `zuleitungUnzulaessig` | 256 je Funktion | 0 / 0 / 0 |
  | `Nachbarrecht`, Baum: `lichtUntersagbar`, `schnittErlaubnis` | 64 je Funktion | 0 / 0 |
  | `Kuendigung.liegtVor` (16 Gründe × 589 824 Lagen: 128 Wertungskombinationen × 8 Tatsachen × 96 Eigenbedarf-Profile × 3 Z-1-Varianten × 2 `weitere`) | 9 437 184 | 0 |
  | `Kuendigung.wichtigerGrund` | 589 824 | 0 |
  | Z-1-Raster (Mahnung × 6 Rückstände × 7 Fristen) | 84 | 0 |
  | `Kuendigung.ausgang` (294 912 Lagen × 8 Gründelisten × grobes Verschulden ja/nein × Zahlung) | 9 437 184 | 0 (und kein Offen-Ausgang bei entschiedenen Eingaben) |
  | Schutz, neue Dreiwertigkeit: alle 3^9 Zeichen, `registrierung` über alle Verfeinerungen | 19 683 (davon 1962 Offen-Ausgänge; 1 375 655 Verfeinerungspaare) | 0 Verstöße gegen Korrektheit, 0 gegen Exaktheit |
  | Verletzung, neue Dreiwertigkeit: 5832 Benutzungen, `verbot` | 459 Offen, 39 105 Paare | 0 / 0 |
  | Verletzung, `hatVerbotsrecht` | 321 Offen, 40 635 Paare | 0 / 0 |
  | Nachbarrecht, Immission (576 Lagen, 144 `immissionOffen`) | 880 Paare | 0 Korrektheit, 0 Exaktheit, 0 Monotonie (`ueberMassUndWesentlich`) |
  | Nachbarrecht, Baum (144 Lagen, 24 `offen`) | 280 Paare | 0 / 0 / 0 |
  | Kuendigung, `liegtVor` und `wichtigerGrund`, Monotonie (deterministische Stichprobe mit festem Schritt aus 2187 Wertungen × 8 × 96 × 3 × 2 = 10,1 Mio.) | 99 779 Lagen, 7 915 812 Schrittvergleiche (111 552 offene `liegtVor`, 6942 offene `wichtigerGrund`) | 0 |
  | Kuendigung, `ausgang`, Korrektheit | 39 212 Lagen, 11 680 357 Vergleiche (264 929 Offen-Ausgänge) | 0 |
  | Kuendigung, Exaktheit | 9774 Lagen: `liegtVor` (Z 3, 4, 5, 6, 8, 9) 10 930 offen, `wichtigerGrund` 678 offen, `ausgang` 66 055 offen | 0 unexakt |

  Zusammen rund 19,5 Millionen Vergleiche alt gegen neu (davon 9,4 + 9,4 Millionen bei `Kuendigung`) und rund 20 Millionen Schritte zur neuen Dreiwertigkeit.
* **Normtexte** (`tools/ris.py`): MRG § 30 (Abs 2 Z 1 bis 6, 8, 9, Abs 3), MarkSchG §§ 1, 4, 10, 10a, 10b, 30, 33a, 34 und ABGB § 364 (Abs 2, 3) im Wortlaut gelesen. Die Zitate in Köpfen und Docstrings stimmen mit der aktuellen Fassung überein (Abweichungen: keine).
* **Rechtsprechung** (`tools/ris.py judikatur … --text`, Volltext): RS0069316 (Beweislast des Beklagten), RS0042773, RS0010587, RS0010635, RS0010668, RS0130587 stimmen mit den Aussagen in den Köpfen überein. RS0127999 und RS0120365: siehe Funde 1 und 2.
* **PR-Beschreibung** (`gh pr view 578`, nur lesend): Abgleich in (e).
* **Code-Namen:** `verify/check_links.sh` löst alle Verweise auf (siehe Gate).
* **Aufrufer** (`grep` im ganzen Repo außer `reviews/`): `MarkSchG/Schutz`, `MarkSchG/Verletzung`, `ABGB/Nachbarrecht` und `MRG/Kuendigung` werden nur von den Dateien des PR genutzt, außerdem von `Fragen/Nachbarn.lean` (nur unveränderte API: `schnittErlaubnis`; übersetzt). Das entfernte `vorliegendeGruende` hat keinen weiteren Nutzer; im ganzen Diff wird nur diese eine Deklaration entfernt.
* **Gate** nach den Korrekturen: Ergebnisse am Ende.

## Die Prüfaufträge

### (a) Verhaltenserhalt und die beschriebenen Verhaltensänderungen

**Erhalt:** belegt (Tabelle). Die Umbauten, die bei entschiedenen Werten nichts ändern: `Bool` gegen `ja`/`nein` für die Tatbestandswertungen in `Schutz` (`ausgeschlossenW`, `heilbarW`, …), die drei Tatbestandswertungen und `zugestimmt`/Inland in `Verletzung`, `Immission`/`Baum` in `Nachbarrecht` und die Wertungsfelder in `Kuendigung` (Z 4 bis 6, 8, 9); `registrierung` und `verbot` als Kleene-Rechnung (`und`, `oder`, `nicht`); `hatVerbotsrecht` als `Wertung` mit `ofBool` für die `Bool`-Eingaben.

**Beschriebene Änderungen bei offenen Eingaben** (die Beschreibung nennt sie, die Läufe bestätigen sie): jede Funktion liefert bei offenen Eingaben einen Offen-Ausgang (`ausschlussgruendeOffen` und weitere in `Schutz`, `erschoepfungOffen`, `verwechslungsgefahrOffen`, `bekannteMarkeOffen` in `Verletzung`, `immissionOffen` und `baumOffen` in `Nachbarrecht`, die Z-Ausgänge in `Kuendigung`). Die Tabelle der Beschreibung zu den Verhaltensänderungen habe ich gegen den Code geprüft: sie stimmt.

**Voreinstellungen `.offen`:** `dientEintrittsberechtigten` (Z 5) und `regelmaessigVerwendet` (Z 6) waren `Bool := true`, sind jetzt `Wertung := .offen`; Folge: ein Z-5- oder Z-6-Grund ohne ausdrückliche Angabe ist nicht mehr still gegeben, sondern offen.

**Aufrufer mit stiller früherer Entscheidung:** nur `Fragen/Miete.lean` stützte sich auf `regelmaessigVerwendet := true` (Z 6). Die neue Fassung setzt `.ja` ausdrücklich in der Basis und nennt alle Annahmen im Docstring. `dientEintrittsberechtigten` ist dort ohne Wirkung (`mieterVerstorben := false`). Bei `Praxisfaelle/KuendigungMahnung`, `Faelle/GeerbtesHaus`, `Faelle/Sonnenbrot` und `Fragen/Wettbewerb` hängt kein Ergebnis an den früheren Voreinstellungen; die Aussagen der Fälle sind für entschiedene Werte gleich geblieben (von Hand verglichen, und das Gate übersetzt alle `decide`-Sätze).

### (b) Wertungen

* **Offen-Ausgänge nie wie „zulässig/zugestimmt/gekündigt“:** die Konstruktoren `…Offen` sind eigene Ausgänge; kein Offen-Ausgang wird in `verbot`, `registrierung`, `anspruchBeiImmission` oder `ausgang` zu `ja`. Der Satz `lichtUntersagbar_offen_nie_ja` und seine Verwandten sagen das ausdrücklich; die Läufe bestätigen es.
* **Reihenfolge „sicherer Mangel vor Offen“:** in `verbot` greifen fehlende Zustimmung/Inland und `hatVerbotsrecht = nein` vor `erschoepfungOffen`; in `registrierung` steht `ausgeschlossenW = ja` vor `ausschlussgruendeOffen`; in `anspruchBeiImmission` steht `zuleitungUnzulaessig` vor `immissionOffen`; in `Kuendigung.ausgang` steht ein fehlender Grund (fehlende Mahnung, Zahlung vor Schluss, fehlender Ersatz bei Z 5/6, Zehnjahressperre) vor dem Offen-Ausgang. Zwei Etikett-Fälle stehen auf der anderen Seite, siehe Fund 5.
* **Monotonie-Sätze und `…_bestimmt_bleibt`:** je Satz Voraussetzung und Folgerung nachgelesen; sie sind nicht trivial wahr. Die Voraussetzungen sind nicht leer (der Lauf unter Nicht-Leerheit unten); die mechanischen Läufe (Korrektheit, Exaktheit und Monotonie, Mio. Paare) bestätigen sie für alle aufgezählten Eingaben.
* **Nicht-Leerheit:** `anspruchBeiImmission_offen` hat eine Anwendung; `lichtUntersagbar_offen_nie_ja`, `verbot_erschoepfung_offen`, `registrierung_entschieden` und `grobes_verschulden_offen_bei_zahlung` haben keine eigene Anwendung außerhalb der Deklaration (Fund 6; `decide`-Beispiele decken dieselben Fälle).
* **Bool-Wertungen, die bleiben:** `gerechtfertigt`, `boesglaeubig`, `Grad`, `Verschulden`, `ersatzWirdBeschafft`, `baumschutzvorschrift`, `Lage.weitere`, `Benutzung.geschaeftlichInland`: nicht Teil des PR (ausgenommen `geschaeftlichInland`, Fund 1); Issue-Kandidaten 1 und 4.

### (c) Docstrings, Modulköpfe, `site/module.md`

* Köpfe `MarkSchG/Schutz.lean`, `MarkSchG/Verletzung.lean`, `ABGB/Nachbarrecht.lean`, `MRG/Kuendigung.lean`: Wortlaute stimmen (MarkSchG §§ 1, 4, 10, 10a, 10b, 30, 34; ABGB § 364 Abs 2 und 3; MRG § 30 Abs 2 Z 1 bis 6, 8, 9, Abs 3). Beanstandet: Kopf und Feld `geschaeftlichInland` in `Verletzung` (Fund 1, behoben); Docstring `Verbot.bekannteMarkeOffen` (Fund 2, behoben); Zahlenangabe „126 Kombinationen“ ohne Bezugsmenge (Fund 4, behoben).
* Kopf `Praxisfaelle/KuendigungMahnung.lean`: nannte die Annahmen `grobesVerschulden` und `zahltVorSchluss` nicht (Fund 4, behoben).
* `site/module.md`: die Zeile `MarkSchG/Verletzung` hatte dieselbe Zuschreibung an RS0127999 wie der Kopf (Fund 1, behoben); die übrigen Zeilen stimmen, alle Namen gibt es.
* `Grundlagen/Wertung.lean`, Kopf: Der Satz „`sittenwidrig : Bool := false` im Markenschutz steht noch so“ ist nach dem Merge veraltet (Fund 7, nicht geändert).

### (d) Code-Schrift

Keine Beanstandung: alle Namen in Code-Schrift in den hinzugefügten Zeilen sind echte Deklarationen, Konstruktoren, Felder oder Namensräume; `verify/check_links.sh` bestätigt es. In den von mir ergänzten Sätzen sind es ebenfalls nur echte Namen (`Verbot.erschoepfungOffen`, `hatVerbotsrecht`, `grobesVerschulden`, `zahltVorSchluss`, `geschaeftlichInland`).

### (e) Beschreibung des PR

Gelesen wurde der Text des PR (`gh pr view 578`, nur lesend).

1. **Inventar:** die Zählung (22 Felder und 1 Parameter auf `Wertung` umgestellt, 10 neue Konstruktoren, 5 Aufrufer und `site/module.md`, 10 Dateien) stimmt mit dem Diff überein. Das entfernte `vorliegendeGruende` und die Signaturänderungen sind genannt.
2. **Verhaltensänderungen:** die Tabelle der Beschreibung stimmt mit dem Code überein.
3. **Zahlen nach dem Merge:** 2531 Jobs, 170 761 Deklarationen, 161 700 Einträge gelten vor dem Merge; danach sind es 2567 Jobs, 173 652 Deklarationen und 163 605 Einträge im Index (`verify/check_links.sh`).
4. **Etikett-Fälle nicht genannt:** `registrierung` meldet `ausschlussgruendeOffen` in 7 Fällen, obwohl `ausgeschlossenW = nein` feststeht; `verbot` meldet `erschoepfungOffen` in 126 (von 243) Kombinationen, obwohl `hatVerbotsrecht = nein` feststeht, und `verwechslungsgefahrOffen` in 12 Fällen bei feststehendem `hatVerbotsrecht = ja`. Die Fälle stehen in den Docstrings, nicht in der Beschreibung (Fund 5).
5. **Läufe im Scratchpad:** die Läufe der Beschreibung sind im Repository nicht nachvollziehbar; das Review hat sie unabhängig wiederholt (Tabelle).
6. **Nach dem Merge:** `Grundlagen/Wertung.lean` (Kopf) und der AP-177-Eintrag in `PLAN.md` sind nachzuziehen; die Beschreibung kündigt das an (Funde 7 und 8).

## Funde

Schwere: **Klasse 1** (verdrehte Richtung/Rundung), **Klasse 2** (direkter sachlicher Widerspruch), **Klasse 3** (stille Festlegung, Prosa ohne Annahme), **Klasse 4** (Form, Hinweise).

### Klasse 1

Keine.

### Klasse 2

Keine. Die Wortlaute von MRG § 30, MarkSchG §§ 1, 4, 10, 10a, 10b, 30, 34 und ABGB § 364 stimmen mit den Köpfen überein.

### Klasse 3

1. **`MarkSchG/Verletzung.lean`: Die Einordnung des Inlandsbezugs als „Wertung i. S. d. RS0127999“ ist Auslegung, kein Rechtssatz-Wortlaut; das Feld `geschaeftlichInland` bleibt dabei `Bool := true`.**
   * **Ort:** `AustrianLawLean/MarkSchG/Verletzung.lean`, Modulkopf (Aufzählung zu `Benutzung.geschaeftlichInland`) und Docstring des Feldes; `site/module.md`, Zeile `MarkSchG/Verletzung`.
   * **Befund:** Die Texte sagten, bei Werbung im Internet sei der Inlandsbezug „eine Wertung i. S. d. RS0127999“. RS0127999 verlangt einen „über die bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug“; dass dieser Bezug im Modell eine `Wertung` (mit `offen`) sein sollte, ist eine Auslegung des Rechtssatzes und steht nicht in ihm. Das Feld selbst ist weiter `Bool := true`: eine stille Annahme zugunsten des Verbots, die nach `AGENTS.md` 3.2 nur dann zulässig ist, wenn sie am Ergebnis genannt wird (das tun die Aufrufer `Faelle/Sonnenbrot` und `Fragen/Wettbewerb`).
   * **Gegenbeispiel:** Ein Verbot einer Website-Benutzung ohne Inlandsbezug: `verbot` mit `geschaeftlichInland` in der Voreinstellung liefert ein Verbot, obwohl RS0127999 den Inlandsbezug gerade nicht schon aus der Abrufbarkeit folgen lässt.
   * **behoben (Prosa):** Kopf, Feld-Docstring und `site/module.md` zitieren den Rechtssatz wörtlich („über die bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug“) und sagen, dass die Einordnung als `Wertung` Auslegung ist und das Feld noch nicht umgestellt wurde. Die Umstellung selbst ist nicht Teil des PR (Issue-Kandidat 1).

2. **`MarkSchG/Verletzung.lean`: Docstring von `Verbot.bekannteMarkeOffen` überzeichnet RS0120365.**
   * **Ort:** `AustrianLawLean/MarkSchG/Verletzung.lean`, `Verbot.bekannteMarkeOffen`.
   * **Befund:** Der Docstring gab den Rechtssatz so wieder, als sei die Unlauterkeit bei jedem Verstoß gegen § 10 Abs 2 (also auch bei ähnlichem Zeichen) schon zu vermuten und der Verletzer in der Beweislast. RS0120365 sagt (Volltext): bei identischer Benutzung seien unlautere Motive „häufig zu vermuten“, bei ähnlichem Zeichen „nahe, unlautere Motive zu vermuten“, und die Rechtswidrigkeit entfalle „nur, wenn der Verletzer besondere Umstände geltend macht, die sein Verhalten rechtfertigen“. Das ist abgestuft und enthält keine feste Beweislastregel.
   * **behoben (Prosa):** der Docstring zitiert diese drei Wendungen wörtlich; die Aussage zur Offenheit des Ausgangs (die Wertung `ausnutzungOderBeeintraechtigung` bleibt offen) bleibt unverändert.

### Klasse 4

3. **Zusammenfassung der Funde 1 und 2:** beides sind Fälle von „Rechtssatz nennen, Auslegung meinen“; bitte künftig den Wortlaut des Rechtssatzes zitieren und die Auslegung getrennt kennzeichnen.
4. **Zahlen und Annahmen in Docstrings:** (i) `Verbot.erschoepfungOffen` und `verbot` nannten „126 Kombinationen“ ohne Bezugsmenge; richtig ist „126 von 243 Kombinationen aus `zeichen`, `waren` und den drei Tatbestandswertungen bei `berechtigteGruende = offen`“ (**behoben**, Zählung maschinell bestätigt: bei offenem `verbot` und `hatVerbotsrecht`: 12 `ja`, 126 `nein`, 321 `offen`). (ii) Im Kopf von `Praxisfaelle/KuendigungMahnung.lean` stand nicht, dass das Urteil zu grobem Verschulden (§ 33 Abs 2 MRG) und Zahlung nichts sagt und das Modell `grobesVerschulden` offen lässt und `zahltVorSchluss := false` setzt (ohne Mahnung unerheblich, da Z 1 fehlt). **behoben** (Aufzählung „Wertungen des Gerichts“ ergänzt). Alternativvorschlag, nicht umgesetzt: `zahltVorSchluss` ebenfalls offen lassen.
5. **Etikett-Fälle:** `registrierung` meldet in 7 Fällen `ausschlussgruendeOffen`, obwohl `ausgeschlossenW = nein` schon feststeht (Muster: Wertungen ja/ja, `heilbarW` offen, `nichtHeilbarW` nein, Verkehr ja; bestätigt: `[7, 7]`). `verbot` meldet in 126 Fällen `erschoepfungOffen`, obwohl `hatVerbotsrecht = nein` feststeht, und in 12 Fällen `verwechslungsgefahrOffen` bei feststehendem `hatVerbotsrecht = ja`. Das ist harmlos, weil der Ausgang nie „zulässig“ wirkt und `hatVerbotsrecht` das richtige Ergebnis liefert, aber das Etikett nennt dann die falsche offene Frage. Die Fälle stehen in den Docstrings, nicht in der PR-Beschreibung. Issue-Kandidat 2.
6. **Nicht-Leerheit der neuen Sätze:** `lichtUntersagbar_offen_nie_ja`, `verbot_erschoepfung_offen`, `registrierung_entschieden` und `grobes_verschulden_offen_bei_zahlung` haben außerhalb ihrer Deklaration keine Anwendung; die `decide`-Beispiele decken dieselben Fälle ab, aber ein Beispiel mit passenden Voraussetzungen (Anwendung des Satzes auf einen konkreten Fall) würde zeigen, dass sie nicht leer sind. Nur Hinweis.
7. **`Grundlagen/Wertung.lean`, Kopf:** „`sittenwidrig : Bool := false` im Markenschutz steht noch so“ ist nach diesem PR veraltet. Nicht geändert, weil jede Änderung an `Grundlagen/Wertung.lean` einen Neubau von rund 2500 Modulen auslöst; mit der nächsten Änderung dort nachzuziehen.
8. **`PLAN.md`:** der AP-177-Eintrag führt die jetzt umgestellten Felder als offene Folgearbeit; nach dem Merge nachzuziehen (nicht geändert, laut Auftrag).
9. **Kleinigkeiten ohne Fehler:** (i) Z 4 (`benoetigtInNaherZeit`): `nein` heißt nur „offenbar nicht benötigt“ (Wortlaut „offenbar“); die Formulierung ist knapp, aber richtig. (ii) Docstring von `zaehlt` und `loeschbarWegenNichtbenutzung`: „zählt die Benutzung auch in den drei Monaten“ ist redundant.

Zahlen: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2 (beide behoben), Klasse 4: 7 (3, 4 behoben; 5 bis 9 nur Hinweise).

## Gut gelöst (zur Kenntnis)

* **Tatsächlich unverändertes Verhalten bei entschiedenen Werten.** Rund 19,5 Millionen Vergleiche gegen `main` in vier Modulen (9,4 + 9,4 Mio. allein in `Kuendigung`), null Abweichungen, und kein Offen-Ausgang bei entschiedenen Eingaben.
* **Korrektheit, Exaktheit, Monotonie.** Mehrere Millionen Verfeinerungspaare, null Verstöße; jeder Offen-Ausgang hat wirklich zwei verschiedene Verfeinerungen. Das ist mehr als „sieht richtig aus“.
* **Offen-Ausgänge als eigene Konstruktoren** und **sichere Mängel vor Offen**: fehlende Zustimmung und fehlender Inlandsbezug, `ausgeschlossenW = ja`, `zuleitungUnzulaessig`, die Zehnjahressperre, fehlender Ersatz (Z 5/6) und fehlende Mahnung (Z 1) werden nie von Offen zugedeckt.
* **Die ehemaligen `Bool := true`-Voreinstellungen** (`dientEintrittsberechtigten`, `regelmaessigVerwendet`) sind `.offen`; der einzige betroffene Aufrufer (`Fragen/Miete`) setzt die Annahme jetzt ausdrücklich und nennt sie im Docstring.
* **Wortlaute und Rechtssätze** stimmen (bis auf die beiden Zuschreibungen in Fund 1 und 2).
* **`Praxisfaelle/KuendigungMahnung`:** der Praxisfall lässt Wertungen, die das Urteil nicht entscheidet, jetzt `.offen`, statt sie still zu setzen.

## Issue-Kandidaten

Nur Fragen, die der Code nicht entscheiden kann.

### Soll `Benutzung.geschaeftlichInland` (RS0127999: Inlandsbezug bei Werbung im Internet) auf `Wertung := .offen` umgestellt werden?
**Frage:** Das Feld ist `Bool := true` und wirkt bei Voreinstellung zugunsten des Verbots. RS0127999 verlangt bei Werbung im Internet einen „über die bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug“; ob er vorliegt, ist im Einzelfall zu beurteilen. Soll das Feld eine `Wertung` werden (Voreinstellung `.offen`, mit eigenem Offen-Ausgang oder einem Ausgang `inlandOffen`), und wenn ja: gehören dann Tatsachen wie „Domain `.at`“, „Lieferung nach Österreich“ in eigene Felder? Das ändert `verbot` und die Aufrufer `Faelle/Sonnenbrot` und `Fragen/Wettbewerb`.

### Soll `verbot` bei feststehend fehlendem Tatbestand oder feststehendem Verbotsrecht ein nicht offenes Etikett liefern?
**Frage:** In 126 von 243 Kombinationen meldet `verbot` `erschoepfungOffen`, obwohl `hatVerbotsrecht = nein` feststeht, und in 12 Fällen `verwechslungsgefahrOffen` bei feststehendem `hatVerbotsrecht = ja`; ebenso `registrierung` in 7 Fällen `ausschlussgruendeOffen` bei `ausgeschlossenW = nein`. Das Ergebnis `ja`/`nein` ist in `hatVerbotsrecht` richtig, nur das Etikett ist ungenau. Soll die Prüfreihenfolge geändert werden, damit der Ausgang die wirklich offene Frage nennt, oder ist „Etikett der ersten offenen Frage“ gewollt?

### Sollen `Immission.genehmigteAnlage` und `unmittelbareZuleitung` dreiwertig werden (§ 364a ABGB entsprechend, RS0010668 und RS0130587)?
**Frage:** Beide sind Tatsachen im Modell, hängen aber an Auslegung („§ 364a entsprechend“ bei behördlich nicht genehmigten Anlagen; was „unmittelbare Zuleitung“ ist). Der PR nennt das selbst (AT3-3). Sollen sie `Wertung` werden (Voreinstellung `.offen`, mit eigenem Ausgang), oder bleiben sie Tatsachen mit ausdrücklicher Annahme am Ergebnis?

### Wie weit reicht „insbesondere“ in § 30 Abs 2 MRG: Soll `Lage.weitere` mehr als ein `Bool` sein?
**Frage:** Z 1 bis 14 sind nicht abschließend („insbesondere“); das Modell kennt `weitere` als `Bool` und lässt es für die Gründe nach Z 1 bis 14 zu. Gibt es eine Rechtsprechung zur Reichweite (Gründe von „gleichem Gewicht“), die sich als Wertung mit Offen-Zustand abbilden lässt, und wäre ein Ausgang „anderer wichtiger Grund offen“ sinnvoll?

### Sollen die verbleibenden `Bool`-Wertungen (`gerechtfertigt`, `boesglaeubig`, `Grad`, `Verschulden`, `ersatzWirdBeschafft`, `baumschutzvorschrift`) auf `Wertung` umgestellt werden?
**Frage:** Die Felder sind `Bool` oder Aufzählungen ohne Offen-Zustand und wirken bei Voreinstellung zugunsten einer Seite. `gerechtfertigt` und `boesglaeubig` (MarkSchG § 53, § 30), `Grad`/`Verschulden` (Verschuldensgrad), `ersatzWirdBeschafft` (MRG § 30 Abs 2 Z 5/6) und `baumschutzvorschrift` (Nachbarrecht) sind je Wertungen oder Prognosen. Soll das ein weiterer Teil von AP 177 werden, und in welcher Reihenfolge?

### Sollen `mindestensHaelfteEigentum := true` und `person := .vermieterSelbst` Pflichtparameter werden?
**Frage:** Beide Voreinstellungen sind Tatsachen, wirken aber permissiv für den Vermieter (Z 8 bzw. Z 5). Nach `AGENTS.md` 3.2 sind Tatsachen weniger streng geregelt als Wertungen; trotzdem: Sollen die Felder Pflichtparameter ohne Voreinstellung werden, oder reicht die ausdrückliche Annahme am Ergebnis?

## Rückmeldung für pzauner

Danke für den Umbau: Er ist sauber, und das Wichtigste stimmt. Ich habe die alten Fassungen von `MarkSchG/Schutz`, `MarkSchG/Verletzung`, `ABGB/Nachbarrecht` und `MRG/Kuendigung` unter anderem Namen neben die neuen gelegt und gegeneinander laufen lassen (zum Beispiel 9 437 184 Vergleiche bei `liegtVor`, ebenso bei `ausgang`, 512 bei `registrierung`, 1152 bei `verbot`): bei entschiedenen Werten keine einzige Abweichung. Dazu habe ich die neue Dreiwertigkeit auf Korrektheit, Exaktheit und Monotonie geprüft (mehrere Millionen Verfeinerungspaare, 0 Verstöße). Die Offen-Ausgänge sind eigene Konstruktoren, ein feststehender Mangel schlägt Offen, und die früheren `Bool := true`-Voreinstellungen `dientEintrittsberechtigten` und `regelmaessigVerwendet` sind jetzt `.offen`; `Fragen/Miete` nennt die bisher stille Annahme jetzt ausdrücklich. Die Wortlaute von MRG § 30, MarkSchG §§ 1, 4, 10, 10a, 30, 34 und ABGB § 364 und die meisten Rechtssätze habe ich im RIS nachgelesen: kein Widerspruch.

Was ich geändert habe (nur Docstrings und Texte, kein Code, kein Beweis): (1) In `MarkSchG/Verletzung` (Kopf, Feld `geschaeftlichInland`) und in `site/module.md` stand, der Inlandsbezug sei „eine Wertung i. S. d. RS0127999“. Der Rechtssatz verlangt einen „über die bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug“; dass das eine `Wertung` sein sollte, ist Auslegung. Der Text zitiert jetzt den Rechtssatz und kennzeichnet die Auslegung. (2) `Verbot.bekannteMarkeOffen` gab RS0120365 überzeichnet wieder; jetzt stehen die drei Wendungen wörtlich da („häufig zu vermuten“, „nahe, unlautere Motive zu vermuten“, „nur, wenn der Verletzer besondere Umstände geltend macht“). Bitte bei Rechtssätzen immer den Wortlaut zitieren und Auslegung als solche kennzeichnen. (3) „126 Kombinationen“ hatte keine Bezugsmenge; jetzt „126 von 243“. (4) Der Kopf von `Praxisfaelle/KuendigungMahnung` nennt die Annahmen zu `grobesVerschulden` und `zahltVorSchluss`.

Für die Beschreibung: bitte nachtragen, dass `registrierung` in 7 Fällen `ausschlussgruendeOffen` und `verbot` in 126 (von 243) Fällen `erschoepfungOffen` meldet, obwohl das Ergebnis über `hatVerbotsrecht` feststeht (und in 12 Fällen `verwechslungsgefahrOffen` bei feststehendem `hatVerbotsrecht = ja`); das steht bisher nur in den Docstrings. Die Zahlen nach dem Merge mit `main`: 2567 Jobs, 173 652 Deklarationen, 163 605 Einträge im Index. Nach dem Merge nachzuziehen: der Kopf von `Grundlagen/Wertung.lean` („`sittenwidrig : Bool := false` im Markenschutz steht noch so“) und der AP-177-Eintrag in `PLAN.md`. Für die nächste Runde stehen sechs Fragen unter „Issue-Kandidaten“ (unter anderem `geschaeftlichInland` als `Wertung`, die Etikett-Fälle, `genehmigteAnlage` dreiwertig).

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung, alles grün (`GATE-OK`):

* `lake build AustrianLawLean --wfail`: Build completed successfully (2567 Jobs).
* `verify/check_sources.sh`: OK: Quellen.
* `lake env lean verify/Axioms.lean`: OK, 173 652 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK.
* `verify/check_links.sh`: OK, alle Verweise auflösbar (163 605 Einträge im Index).
* `grep` nach `sorry`, `native_decide`, `axiom`, `#exit`, `debug.` in den zehn geänderten Dateien des PR: keine Treffer.
* `git status`: geändert sind `AustrianLawLean/MarkSchG/Verletzung.lean`, `AustrianLawLean/Praxisfaelle/KuendigungMahnung.lean`, `site/module.md` (alle unter den zehn Dateien des PR; nur Prosa) und neu ist diese Review-Datei. Nichts in `paket/`; ich habe keine git- oder gh-Schreibaktion ausgeführt.
