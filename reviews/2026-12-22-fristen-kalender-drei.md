# Review: Fristende mit Kalender (PartG § 6 Abs 7, Antragsfrist der Energieabgaben, Wiener Kleingartengesetz § 8)

Stand: 22. Dezember 2026. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: die geänderten Module und Fragen, die benutzten Sätze aus
`Grundlagen.Fristende`, die gespeicherten RIS-Seiten und Suchlisten (BAO, PartG, VwGH). Keine Rechtsauskunft.

## Ergebnis

Keine Funde der Klasse 1. Die neuen Sätze sagen, was ihre Aussage in Lean sagt:

* `antrag_lesarten_ja_gdw`, `antrag_lesarten_nein_gdw`, `rueckerstattung_ja_gdw`, `rueckerstattung_nein_gdw` sind echte Äquivalenzen, die Grenzen stimmen auf
  beiden Seiten.
* `ausgangNachLesarten_werktage` gilt für jeden Stichtag unter den vier genannten Voraussetzungen. Die Bemerkung zum Ostersonntag, 1. April 2029, stimmt.
* `ausgangMit id id id` und `einreichungWirksamMit id` rechnen dasselbe wie vorher `ausgang` und `einreichungWirksam`. Die betroffenen Module, Fragen und Fälle
  bauen mit `--wfail`.
* In der Antragsfrist liegt weder Art 5 EuFrÜb noch § 903 ABGB außerhalb der Spanne bis zum Ende nach § 108 Abs 3 BAO (`ende_art5_le_avg33`). Beim
  Kleingartengesetz liegt ein Ende nach Art 5 auch am 24. Dezember und am Karfreitag nie außerhalb der Spanne zwischen Kalendertag und § 33 Abs 2 AVG.

Zwei Funde der Klasse 2, einer der Klasse 3, sechs der Klasse 4.

## Klasse 2

### 2.1 „der weitesten der Regeln“ ist falsch

`AustrianLawLean/PartG/Spenden.lean`, `rueckerstattungRechtzeitig`: Der Docstring sagt „`nein` nach dem spätesten Ende nach Art 5 EuFrÜb (der weitesten der
Regeln)“. Die weiteste Regel ist `avg33`, denn sie verschiebt auch ein Ende am 24. Dezember (`ende_art5_le_avg33`).

Beispiel, mit `#eval` geprüft: Erhalt am 24. August 2026, rechnerisches Ende Donnerstag, 24. Dezember 2026. `rueckerstattungRechtzeitig` gibt am 25. Dezember
`nein`. `rueckerstattungEnde (.handlung .avg33)` endet dagegen erst am 28. Dezember.

Das Ergebnis selbst ist vertretbar, weil § 33 Abs 2 AVG eine Regel für Verfahrensfristen ist (so VwGH 95/18/0786 im Kopf von `Grundlagen.Fristende`). Vorschlag:
„der weiteren der beiden in Betracht gezogenen Regeln (§ 903 Satz 3 ABGB, Art 5 EuFrÜb); § 33 Abs 2 AVG ist nicht berücksichtigt (Verfahrensfrist)“, dazu das
Beispiel vom 24. Dezember.

### 2.2 Dieselbe Antragsfrist ist in einem Modul offen und in einem anderen verschoben

`AustrianLawLean/Energieabgaben/Gemeinsam.lean`, `antragRechtzeitigLesarten` und der neue Befund: Ob § 108 Abs 3 BAO die Frist des § 5 Abs 8 ElAbgG verlängert, ist
`offen`.

`AustrianLawLean/ElAbgG/Jahresabrechnung.lean`, `bahnAntragsendeEffektiv` (nicht geändert): Dieselbe Frist des § 5 Abs 8 rückt dort als Annahme fest nach
§ 108 Abs 3 BAO.

Für den 2. Jänner 2029 sagt das eine Modul `offen`, das andere nennt diesen Tag als sicheres Ende. Kein Kopf verweist auf den anderen. Vorschlag: In
`Jahresabrechnung` das Ende als Lesart ausweisen und auf `antragRechtzeitigLesarten` verweisen, oder mindestens beide Köpfe gegenseitig nennen. Dort steht auch
„eine Entscheidung zu dieser Frist gibt es nicht“; belegt ist nur, dass keine gefunden wurde.

## Klasse 3

### 3.1 Der Fall nennt den 28. Februar noch als letzten Tag

`AustrianLawLean/Faelle/Parteienfinanzierung.lean`, `rueckerstattung_frist` (nicht geändert): „ist spätestens am 28. Februar 2027 rückzuerstatten (Monatsfrist,
Lesart)“. Der 28. Februar 2027 ist ein Sonntag. Nach `rueckerstattungRechtzeitig` ist eine Rückerstattung am 1. März `offen`, nicht verspätet. Vorschlag:
Docstring auf „rechnerisches Ende“ ändern und `rueckerstattungRechtzeitig … ⟨2027, 3, 1⟩ = .offen` mitbeweisen.

## Klasse 4

### 4.1 Art 5 EuFrÜb und VwGH 95/18/0786 fehlen beim Kleingartengesetz und beim PartG

`AustrianLawLean/WKlG/Verfahren.lean`, „Nicht modelliert“, `ausgangNachLesarten`: Als Lesarten erscheinen nur „keine Verschiebung“ und § 33 Abs 2 AVG. Nach
VwGH 95/18/0786 gilt für materiellrechtliche Fristen des Verwaltungsrechts nicht § 33 Abs 2 AVG, wohl aber Art 5. Das kommt für § 8 Abs 8 und 13 in Betracht.
Die Spanne ändert sich dadurch nicht (siehe oben), die Begründung ist aber unvollständig.

`AustrianLawLean/PartG/Spenden.lean`: Auch hier fehlt die Entscheidung. Außerdem sollte der Kopf sagen, warum die Zahlungsfrist hier offen bleibt, obwohl
`Grundlagen.Fristende` ein Sonntagsende bei zivilrechtlichen Zahlungsfristen nicht mehr als Lesart führt (etwa: Pflicht aus dem PartG, keine zivilrechtliche
Frist).

### 4.2 Beschreibung der gelesenen Entscheidungen zum Kleingartengesetz

`AustrianLawLean/WKlG/Verfahren.lean`, „Stand der Suche“: „Oö. Bauordnung, Tiroler und Wiener Bauordnung“. Unter den zehn gespeicherten Entscheidungen sind auch
eine zum Ortsbildschutz in Salzburg und mindestens eine zur NÖ Bauordnung. „Keiner zum WKlG“ trifft zu.

### 4.3 Allgemeine Antworten ohne allgemeinen Satz

* `AustrianLawLean/Fragen/Kleingarten.lean`, `frage_untersagung_samstag`: „bis 19. Juni … rechtzeitig, ab 22. Juni nach keiner“. Bewiesen sind nur der 19., 21. und
  22. Juni.
* `AustrianLawLean/WKlG/Verfahren.lean`, `ausgang_samstag`: „ab dem 21. 6. … `unvollstaendig`“. Bewiesen ist nur der 21. Juni.

Vorschlag: für `untersagungRechtzeitigW` die beiden `gdw`-Sätze wie beim PartG beweisen, oder die Sätze auf die genannten Tage beschränken.

### 4.4 Suchbegriffe stehen in „…“

`Energieabgaben/Gemeinsam.lean`, `PartG/Spenden.lean` und `WKlG/Verfahren.lean` setzen die Suchbegriffe in „…“. Nach dem Hausstil ist diese Form dem Wortlaut
einer Norm vorbehalten. `tools/zitate.py` meldet bereits „Energieabgabenvergütung Frist“ und „Parteiengesetz Rückerstattung Spende“ als nicht gefundene Zitate.
Vorschlag: ‚…‘.

### 4.5 Gleichnamige Deklarationen in Code-Schrift

`rueckerstattungRechtzeitig` gibt es jetzt in `PartG.Spenden` und in `MRG.AbrechnungUntermietzins`; beide Modulköpfe nennen den Namen ohne Modul. Nach
`AGENTS.md` wird ein mehrdeutiger Name mit dem Modul davor geschrieben. Ob der Linkbau hier scheitert, wurde nicht geprüft (`verify/check_links.sh`).

### 4.6 `site/module.md` ist nicht neu erzeugt

`python3 tools/module_erzeugen.py --pruefen` endet mit Ausgang 1. Die geänderten Zeilen `-- Modultabelle:` von `Energieabgaben/Gemeinsam.lean`,
`PartG/Spenden.lean` und `WKlG/Verfahren.lean` fehlen in `site/module.md`. Vor dem Commit `python3 tools/module_erzeugen.py` ausführen.

## Nicht geprüft

Die volle Prüfstrecke (`verify/check_sources.sh`, Webseite). `verify/zitate_gate.py` endet hier auch wegen vieler nicht geänderter Dateien mit Ausgang 1; unter den
gemeldeten war keine der geänderten. Die älteren VwGH-Treffer jenseits der jeweils zehn neuesten und die Suche beim Bundesfinanzgericht und beim BVwG wurden nicht
nachgeholt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 | Docstring von `spendenRueckgabeRechtzeitig` berichtigt: kein „weitester“ Anspruch mehr; § 33 Abs 2 AVG als ausgeschlossen ausgewiesene Annahme. |
| 2.2 | Beide Module verweisen aufeinander (`Energieabgaben.Gemeinsam` im Kopf, `bahnAntragsendeEffektiv` im Docstring). Die Annahme in `ElAbgG.Jahresabrechnung` bleibt. |
| 3.1 | `Faelle/Parteienfinanzierung`: Text und `rueckerstattung_frist` nennen rechnerisches Ende, `offen` am 1. März und `nein` am 2. März. |
| 4.1 | Art 5 EuFrÜb im Kopf von `WKlG.Verfahren` und `PartG.Spenden` genannt, mit dem Grund, warum PartG offen bleibt. |
| 4.2 | Beschreibung der Treffer um Salzburger Ortsbildschutz und NÖ Bauordnung ergänzt. |
| 4.3 | Docstrings nennen die geprüften Tage statt „bis“ und „ab“. |
| 4.4 | Suchbegriffe in ‚…‘. |
| 4.5 | Umbenannt in `spendenRueckgabeRechtzeitig`. |
| 4.6 | Modultabelle wird im Integrationscommit erzeugt. |
