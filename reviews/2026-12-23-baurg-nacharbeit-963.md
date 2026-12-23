# Review: BauRG, Nacharbeit zu Issue #963 (Punkte 1, 2, 4)

Datum: 23. Dezember 2026. Geprüft: `BauRG/Bestellung.lean`, `BauRG/Erloeschen.lean`, `Fragen/Baurecht.lean` (Stand im Arbeitsverzeichnis)
nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden die Testfragen allein aus den Normtexten beantwortet (§§ 1, 3, 4, 7
BauRG, § 3 alte Fassung `NOR12023174`), danach der Code gelesen. Inoffiziell, keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Alle vorab erarbeiteten Antworten decken sich mit dem Modell:

| Fall | Erwartung aus dem Text | Modell |
|---|---|---|
| Staffelklausel, Bestimmtheit strittig | offen | `offen` |
| dieselbe, zugleich an den Grundwert gebunden | nein | `nein` |
| alte Fassung, Index, Bestimmtheit strittig | nein (jede Wertsicherung verboten) | `nein` |
| alte Fassung, fester Betrag, Bestimmtheit strittig | offen | `offen` (nachgerechnet) |
| Annuitäten alle zwei Jahre | nicht aus dem Wortlaut entscheidbar | `offen` |
| gleichmäßige Raten alle zwei Jahre | Bedingung nicht erfüllt | `nein` |

* **Feststehend schlägt offen:** eingehalten. `zulaessigIn`, `bauzinsZulaessig` und `pfandsicherheitErfuellt` sind reine
  Kleene-Konjunktionen; jeder feststehende Mangel ergibt `nein`.
* **Alt gegen neu:** Es ist nichts weggefallen, was vorher geprüft wurde. `maengel` prüft dieselben sechs Punkte; `tatsachenOk` ist
  schmäler, die drei herausgenommenen Punkte stehen jetzt in `keinMangelFeststehend` und `zulaessigIn`. § 7 prüft weiter Hälfte,
  Tilgungsart und Zeitpunkt.
* **Annuitäten:** `offen` ist vertretbar. Die Jahresgrenze steht grammatisch nur bei den Raten; das Wort ‚Annuität‘ legt jährliche
  Leistungen nahe, entscheidet es aber nicht.

## Funde

### Klasse 2

**F1. `site/module.md` ist nicht neu erzeugt; das Gate ist rot.** Die Zeilen `-- Modultabelle:` in `Bestellung.lean` und
`Erloeschen.lean` wurden geändert. `verify/check_sources.sh` endet mit Exit 1 („`site/module.md` entspricht nicht der erzeugten
Fassung“). Behebung: `python3 tools/module_erzeugen.py`.

### Klasse 3

**F2. `keinMangelFeststehend` und `mangel_schlaegt_offen` sagen mehr, als sie enthalten.** Die Fragen nach § 4 Abs 1
(`aufloesendeBedingung`, `weitererBeendigungsgrund`) gehen nicht ein. Gegenbeispiel: für
`{ muster with aufloesendeBedingung := .ja }` ist `zulaessig = .nein`, aber `maengel .neu … = []` und
`keinMangelFeststehend .neu … = true`. Der Docstring sagt „Kein Mangel steht fest“, der von `mangel_schlaegt_offen` „aus den
Tatsachen oder aus entschiedenen Wertungen“. Ein allgemeiner Satz „§ 4 Abs 1 bejaht, also `nein`“ fehlt dort;
`bauzins_offen` zeigt nur ein Beispiel. Behebung: Docstrings auf „kein Mangel aus der Liste `Mangel` (ohne § 4 Abs 1)“
einschränken und den Satz ergänzen, oder beide Wertungen in die Hypothese aufnehmen.

**F3. Befund „Annuitäten und Jahresgrenze“ ist allgemein, bewiesen sind Einzelwerte.** `annuitaet_ueber_jahr_offen` zeigt 13 Monate,
`frage_annuitaeten` 24. Behebung: `∀ n, 12 < n → tilgungsartPasst (.annuitaeten n) = .offen ∧
tilgungsartPasst (.gleichmaessigeRaten n) = .nein`.

### Klasse 4

**F4. Docstrings von `Mangel` und `maengel` sind überholt.** `Mangel`: „Die aus den Tatsachen feststehenden Mängel einer Bestellung
(ohne die Auslegungsfragen)“. `bauzins` und `gebaeudeteil` hängen jetzt an Wertungen und damit an Auslegungsfragen.

**F5. `Erloeschen.lean`, `## Rechtsprechung`: die Suchangabe führt irre.** „je 0 Treffer“ stimmt nur mit dem Normfilter „BauRG §7“,
der nach demselben Satz bei neueren Entscheidungstexten nicht greift. Die Suchworte „Baurecht UND Annuitäten“ allein liefern
6 Treffer (5 Ob 133/21a, 5 Ob 217/16x, 5 Ob 251/12s, 6 Ob 563/87, 5 Ob 156/86, 1 Ob 239/53). In den Fundstellen-Ausschnitten zeigte
sich keine Aussage zum Abstand der Annuitäten; 1 Ob 239/53 gibt § 7 in einer früheren Fassung wieder („durch die bedungenen
Annuitäten“). Die Volltexte wurden nicht ganz gelesen. Behebung: Treffer nennen.

**F6. `CORRECTIONS.md` hat keine Zeile.** Annuitäten über zwölf Monate ergaben bisher „nicht erfüllt“, jetzt `offen`; das ist eine
geschärfte Lesart an einem veröffentlichten Modell (AGENTS.md, Korrekturenliste).

**F7. Befund „Wertsicherung“ (`Bestellung.lean`)** nennt als feststehende Ausnahme nur „die verbotene Grundwertbindung“. In der alten
Fassung ergibt jede Wertsicherung `nein`. Zum offenen Bauzins in der alten Fassung gibt es kein Beispiel (`bauzins_offen` rechnet
nur mit `muster`, neue Fassung).

**F8. Mutationstest:** Der neue Absatz in `Bestellung.lean` führt auch `tilgungsartPasst` und `pfandsicherheitErfuellt` auf, die in
`Erloeschen.lean` stehen, ohne das zu sagen.

**F9. (schon vorher) `tilgungsartPasst (.gleichmaessigeRaten 0) = .ja`,** ebenso `.annuitaeten 0`: Ein unmöglicher Abstand wird
nicht abgefangen.

## Geprüft und in Ordnung

* `lake build --wfail` der drei Module: grün.
* Mutationstest `tilgungsartPasst`, `pfandsicherheitErfuellt`: 17 Mutanten, 17 getötet (bestätigt). Die Zahlen zu `Bestellung.lean`
  wurden nicht nachgerechnet.
* `tools/hinweise.py --nur-fehler`: 0 Fehler.
* RIS, „BauRG §3“ (Justiz, Rechtssätze): 7 Treffer wie im Kopf angegeben; keiner zu Staffelklauseln oder zur Bestimmtheit nach der
  neuen Fassung. RS0052469 stützt „jede Wertsicherung verboten“ für die alte Fassung.
* „BauRG §7“ in den Rechtssätzen (Justiz, VwGH): 0 Treffer.
* Umbenennung zu `bescheinigung_frueherer_antrag`: Der Name trifft die Aussage; alte Namen stehen nur noch in früheren Reviews.
* `zulaessig_monoton` deckt alle fünf Wertungen ab.
* Nicht geprüft: `verify/Axioms.lean`, Negativkontrollen, Bau der Webseite.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| F1 | `site/module.md` neu erzeugt (`tools/module_erzeugen.py`). |
| F2 | Docstrings von `Mangel` und `keinMangelFeststehend` sowie `mangel_schlaegt_offen` sagen jetzt, dass § 4 Abs 1 nicht zur Mängelliste gehört. Die Liste bleibt wie bisher. |
| F3 | Neuer Satz `BauRG.Erloeschen.abstand_ueber_jahr` für jeden Abstand über zwölf Monaten, mit Beispiel. |
| F4 | Mit F2 behoben. |
| F5 | Die Abfrage ohne Normfilter (6 Treffer, Texte geholt und nach „Annuit“ durchgesehen) und 1 Ob 239/53 stehen im Abschnitt „Rechtsprechung“ von `BauRG/Erloeschen.lean`. |
| F6 | Zeile in `CORRECTIONS.md`. |
| F7 | Befund nennt die alte Fassung; `bauzins_wertsicherung` prüft zusätzlich den offenen Bauzins in der alten Fassung. |
| F8 | Der Absatz nennt das Modul je Definition. |
| F9 | Docstring von `tilgungsartPasst`: `0` steht für kürzer als einen Monat (etwa Wochenraten); das Ergebnis `ja` bleibt. |
