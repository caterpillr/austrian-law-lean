# Semantisches Review vom 12. Dezember 2026: SchOG Mindestzahlen, Aussagen für alle Eingaben

Reviewer: ein Claude-Modell (Anthropic). Ein GPT-Agent stand für diese Gegenprüfung nicht zur Verfügung; das Review ist daher keine
Gegenprüfung durch ein *anderes* Modell im Sinn von `.agents/skills/semantische-pruefung/SKILL.md`, sondern eine zweite, vom Autor
getrennte Durchsicht. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/SchOG/MindestzahlenAllaussagen.lean` (neu; Kopf, `## Befunde`, `## Nicht modelliert`, alle Sätze und Beispiele).
* `AustrianLawLean/Fragen/Schulorganisation.lean`: die zwei neuen Fragen `frage_verschraenkt_zustimmung` und `frage_konzept_frist`.
* Am Rand: die neue Zeile in `site/befunde.md` („Die Zweidrittelgrenze der verschränkten Ganztagsklasse …“) und die Zeile des Moduls in
  `site/module.md`; Grundlage der Prüfung sind die Definitionen und Zitate in `AustrianLawLean/SchOG/Mindestzahlen.lean`.

## Prüfumfang

* **RIS (4 Abrufe, nur über das Gate `ris_gate.py`):** § 8d SchOG (`NOR40197611`), § 8h SchOG (Abs 3a und 3b), § 130e SchOG (`NOR40275500`),
  jeweils Fassung vom 12. 12. 2026. Wörtlich im RIS: § 8d Abs 1 Satz 3 („… daß die Erziehungsberechtigten von mindestens zwei Dritteln der
  betroffenen Schüler und mindestens zwei Drittel der betroffenen Lehrer zustimmen …“), § 8d Abs 3 (Grundsatzbestimmung, „jedenfalls ab 15,
  bei sonstigem Nichtzustandekommen … jedenfalls ab 12“), § 8h Abs 3b („bis spätestens 31. März des vorangehenden Schuljahres der
  zuständigen Schulbehörde zur Kenntnis zu bringen“), § 130e („für das Schuljahr 2026/2027 … bis spätestens 15. April 2026“). Die Zitate im
  Kopf von `AustrianLawLean/SchOG/Mindestzahlen.lean` stimmen mit dieser Fassung überein; die Dokumentnummern sind unverändert.
* **Lean:** `lake build AustrianLawLean.SchOG.MindestzahlenAllaussagen --wfail` grün; `AustrianLawLean/Fragen/Schulorganisation.lean` mit
  `lake env lean` ohne Meldung übersetzt. Kein `sorry`, `axiom`, `native_decide`, `#exit`; `python3 verify/kernlogik.py`: 0 harte Verstöße,
  Bestand unverändert (das Modul hat keine `structure`). In einer Testdatei außerhalb des Repos (gelöscht):
  * `(2 * g + 2) / 3` ist für `g = 1 … 39` genau die kleinste Zahl `z` mit `zweiDrittel z g = true` (für `g = 0` gibt es keine);
  * die Kennzeichnung `0 < g → (zweiDrittel z g = true ↔ (2 * g + 2) / 3 ≤ z)` geht mit `rw [zweiDrittel_iff]; omega` durch (Vorschlag in Fund 4);
  * `Datum.le` mit ungültigen Daten: `konzeptRechtzeitig 2027` ergibt für ⟨2027, 2, 30⟩, ⟨2027, 3, 0⟩ und ⟨2027, 0, 99⟩ `some true`, für
    ⟨2027, 3, 32⟩ `some false`; `konzeptRechtzeitig 2026 ⟨2026, 4, 31⟩ = some false`; ⟨2019, 1, 1⟩ ist für 2027 `some true`.
* **Handrechnung:** Zweidrittelgrenze 20 → 14, 21 → 14, 22 → 15; zwei Drittel von 22 = 14,666… ≈ 14,67; Mehrheit `2g ≤ 3z ∧ 0 < g ⇒ g < 2z`
  (für `g = 1, z = 1` und `g = 3, z = 2` nachgerechnet).

## Gesamturteil

Die Sätze beweisen, was ihre eigenen Docstrings sagen. Keine Ungleichung ist verdreht: `zweiDrittel_mono`, `verschraenkt_mono_eb`,
`verschraenkt_mono_lehrer`, `tagesbetreuung_mono_angemeldet`, `tagesbetreuung_mono_notfall` und `deutschfoerderGruppe_mono` sagen „mehr schadet
nie“ und beweisen genau das. `zweiDrittel_scharf` ist für jede nichtleere Gesamtheit allquantifiziert und beidseitig (die Grenze genügt, eine
weniger nicht; die Subtraktion `… - 1` klemmt wegen `0 < g` nie). Die Bereiche der Tagesbetreuung (`n < 12`, `12 ≤ n < 15`, `15 ≤ n`) sind lückenlos und
durch `tagesbetreuung_gdw` beidseitig gefasst. `konzeptRechtzeitig_ab_2027_gdw` und `konzeptRechtzeitig_2026_gdw` sind echte Kennzeichnungen über
alle `Datum`-Werte, und die Bemerkung in `## Nicht modelliert`, dass sie auch für ungültige Daten gelten, trifft zu (Beispiele oben).
`ethikGruppe_stufen` trägt die Aussage „die niedrigste Stufe, bei der zehn erreicht sind“, weil die Summen in den Stufen wachsen.
Die Antworten beider Fragen stimmen im Ergebnis mit dem Wortlaut von § 8d Abs 1 Satz 3, § 8h Abs 3b und § 130e SchOG überein.

Die Funde betreffen einen falsch zugeordneten Satznamen in Kopf und Befunden sowie Prosa der Fragen.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 6.**

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

**1. `konzept_130e_verlaengert_allgemein` soll „jeden Eingang bis 15. April 2026“ tragen, deckt aber nur Eingänge bis 31. März 2026**
(`AustrianLawLean/SchOG/MindestzahlenAllaussagen.lean`, Kopf „Was hier steht“, Punkt „Frist des Sprachförderkonzepts“, und `## Befunde`, dritter Punkt;
Satz `konzept_130e_verlaengert_allgemein`)

* *Behauptung (Kopf):* „`konzept_130e_verlaengert_allgemein` (jeder Eingang bis zum 15. April 2026 ist rechtzeitig)“. *Befund:* „Die Verlängerung
  nach § 130e wirkt für jeden Eingang bis 15. April 2026 (`konzept_130e_verlaengert_allgemein`).“
* *Tatsächlich bewiesen:* Der Satz hat die Hypothese `Datum.le e ⟨2026, 3, 31⟩ = true`; er sagt nur, dass § 130e niemandem die Rechtzeitigkeit nimmt,
  die er nach § 8h Abs 3b allein hätte (so auch sein eigener Docstring, der korrekt ist). Über die Eingänge vom 1. bis 15. April 2026, also gerade
  den Bereich, in dem die Verlängerung „wirkt“, sagt er nichts.
* *Gegenbeispiel:* `e = ⟨2026, 4, 10⟩`: `Datum.le e ⟨2026, 3, 31⟩ = false`, der Satz ist nicht anwendbar. Dass dieser Eingang rechtzeitig ist,
  folgt im Modell aus `konzeptRechtzeitig_2026_gdw` (Richtung `←`) bzw. für den 1. April aus `konzept_130e_verlaengert` im Ausgangsmodul.
* *Vorschlag:* Im Kopf und im Befund für „jeder Eingang bis 15. April 2026 ist rechtzeitig“ `konzeptRechtzeitig_2026_gdw` nennen und
  `konzept_130e_verlaengert_allgemein` mit seiner eigenen Aussage („die Verlängerung nimmt niemandem die Rechtzeitigkeit“) aufführen; wer einen
  eigenen Satz will: `∀ e, Datum.le e ⟨2026, 4, 15⟩ = true → konzeptRechtzeitig 2026 e = some true`.

## Klasse 4: Kleinere Unschärfen

**2. Die Frage zählt Erziehungsberechtigte, das Gesetz zählt Schüler**
(`AustrianLawLean/Fragen/Schulorganisation.lean`, `frage_verschraenkt_zustimmung`; ebenso die neue Zeile in `site/befunde.md` und der Docstring von
`verschraenkt_mono_eb`)

* *Behauptung:* Frage „Wie viele Erziehungsberechtigte müssen mindestens zustimmen, und genügen 14?“, Antwort „Mindestens 15; 14 genügen nicht“;
  `site/befunde.md`: „so viele zustimmende Erziehungsberechtigte genügen“; `verschraenkt_mono_eb`: „Mehr zustimmende Erziehungsberechtigte …“.
* *Wortlaut (§ 8d Abs 1 Satz 3, RIS):* „die Erziehungsberechtigten von mindestens zwei Dritteln der betroffenen Schüler“. Gezählt werden Schüler,
  deren Erziehungsberechtigte zustimmen, nicht Personen. Bei 22 Kindern mit je zwei Erziehungsberechtigten oder bei Geschwistern in derselben Klasse
  weicht die Zahl der Personen von 15 ab; das Modell (`ebZustimmend`) zählt richtig Kinder, und ob bei zwei Erziehungsberechtigten beide zustimmen
  müssen, ist im Ausgangsmodul ausdrücklich nicht modelliert („Zustimmung … im Einzelnen“). Die Begründung der Antwort zitiert das Gesetz richtig,
  nur Frage und erster Satz der Antwort sprechen von Personen. Die gleiche Kurzform steht schon im Ausgangsmodul (`zweidrittel_grenze`,
  `## Befunde`); sie ist dort nicht neu.
* *Vorschlag:* „Für wie viele Kinder müssen die Erziehungsberechtigten mindestens zustimmen …?“ / „Die Erziehungsberechtigten von mindestens 15 Kindern;
  14 genügen nicht.“ Entsprechend in `site/befunde.md` („die Zustimmung der Erziehungsberechtigten von so vielen Kindern genügt“) und im Docstring von
  `verschraenkt_mono_eb` („Zustimmung für mehr Kinder“).
  AGENTS.md Notiz zu AP 10: Fragen verwenden die Fachbegriffe des Gesetzes.

**3. „`(2 · Schüler + 2) / 3`“ in der Prosa liest sich als gewöhnliche Division**
(`frage_verschraenkt_zustimmung`, Antwort; neue Zeile in `site/befunde.md`)

* In Lean ist `/` auf `Nat` die abgerundete Division; in der Antwort einer Alltagsfrage und auf der Befunde-Seite steht die Formel ohne diesen Hinweis.
  Wer sie mit 22 nachrechnet, erhält 46 / 3 = 15,33, nicht 15. Der Kopf des Moduls sagt dazu „aufgerundete Zweidrittelgrenze“, die beiden
  Leser-Texte nicht.
* *Vorschlag:* „zwei Drittel der Schülerzahl, auf eine ganze Zahl aufgerundet (ganzzahlig: `(2 · Schüler + 2) / 3`, abgerundet geteilt)“ oder
  nur „zwei Drittel, aufgerundet“.

**4. „Kleinste genügende Zahl“ und die allgemeinen Sätze der Frage stehen in keinem einzelnen Satz bzw. sind nicht genannt**
(Kopf „Was hier steht“, Punkt „Zwei Drittel“; `frage_verschraenkt_zustimmung`, `frage_konzept_frist`)

* Der Kopf schreibt `zweiDrittel_scharf` zu, „die kleinste genügende Zahl“ zu sein. Der Satz zeigt nur: die Grenze genügt, die Zahl darunter nicht.
  Dass auch jede noch kleinere Zahl nicht genügt, folgt erst mit `zweiDrittel_mono` (Kontraposition). Im Modell ist die Aussage richtig, sie steht
  nur in keinem Satz.
* Die Fragen behaupten Allgemeines („Allgemein ist es für jede Klassengröße …“, „zwei Drittel sind immer auch die absolute Mehrheit“, „für jedes Jahr
  ab 2027 ist jeder Eingang im April oder später zu spät“). Ihre Sätze beweisen mit `decide` nur die Werte für 22 bzw. den 5. April und 31. März 2027.
  Die allgemeinen Aussagen stehen in `zweiDrittel_scharf`, `zweiDrittel_mehrheit` und `konzeptRechtzeitig_ab_2027_gdw`, aber die Fragen nennen diese
  Sätze nicht. Das `open … SchOG.MindestzahlenAllaussagen` in beiden Fragen bleibt dadurch ungenutzt. „Zu spät“ (`= some false`) folgt aus
  `konzeptRechtzeitig_ab_2027_gdw` (das nur `= some true` kennzeichnet) erst zusammen mit `konzeptFrist_ab_2027`.
* *Vorschlag:* Einen Satz `zweiDrittel_gdw_grenze (hg : 0 < g) : zweiDrittel z g = true ↔ (2 * g + 2) / 3 ≤ z` ergänzen. Er geht mit
  `rw [zweiDrittel_iff]; omega` durch (in einer Testdatei geprüft) und trägt „kleinste“ und „mindestens“ für sich. In den Antworten der beiden Fragen
  die allgemeinen Sätze in Code-Schrift nennen oder als Konjunkte aufnehmen (etwa `zweiDrittel_scharf 22 (by decide)`).

**5. „Kein Satz geht über den Gesetzeswortlaut hinaus“ widerspricht den Lesarten, auf denen Sätze ruhen**
(Kopf von `AustrianLawLean/SchOG/MindestzahlenAllaussagen.lean`, letzter Absatz von „Was hier steht“)

* `tagesbetreuung_unter_zwoelf`, `tagesbetreuung_zwoelf_bis_vierzehn` und `tagesbetreuung_gdw` beruhen auf Annahme 1 des Ausgangsmoduls (die 12 gilt für
  jede Führung, obwohl der Wortlaut sagt „auch bei schulartenübergreifender Führung“), `deutschfoerderGruppe_gdw` auf Annahme 2 („zu geringe
  Schülerzahl“ = unter acht) und die Fristsätze auf Annahme 4 (Kalenderjahr-Regel). Der zweite Befund nennt Annahme 1 selbst. Gemeint ist
  offenbar: kein Satz ist ein Rechtsprechungssatz.
* *Vorschlag:* „Kein Satz ist ein Rechtsprechungssatz; Rechtsprechung gibt es nach dem Kopf des Ausgangsmoduls zu diesen Zahlen nicht.“

**6. „Zulässig genau dann“ für ein Erfordernis**
(`verschraenkt_gdw`, `verschraenkt_mono_eb`, `verschraenkt_mono_lehrer`)

* § 8d Abs 1 Satz 3 nennt, was für die verschränkte Führung „erforderlich“ ist (notwendige Bedingungen). § 8d Abs 2 verlangt für eine Klasse in
  verschränkter Form zusätzlich die „erforderliche Zahl an Anmeldungen“ (RIS, gleiche Fassung). Der Docstring von `verschraenkt_gdw` („Die verschränkte
  Führung ist zulässig genau dann, wenn …“) und die Monotonie-Docstrings („nicht unzulässig“) klingen nach einer vollständigen Zulässigkeitsprüfung.
  Der Satz kennzeichnet nur die Modellfunktion `verschraenktZulaessig`. Deren Name stammt aus dem Ausgangsmodul; neu ist hier nur das „genau dann“.
* *Vorschlag:* „Die Erfordernisse des § 8d Abs 1 Satz 3 sind erfüllt (`verschraenktZulaessig`) genau dann, wenn …“; in den Monotonie-Docstrings
  „bleiben erfüllt“ statt „nicht unzulässig“.

**7. Kleinigkeiten in Kopf und Tabelle**

* `AustrianLawLean/Fragen/Schulorganisation.lean`, Dateikopf: „Beispielfragen an die Module von AP 165 (`SchOG.Zugang`, …)“ nennt das neu importierte
  `SchOG.MindestzahlenAllaussagen` nicht.
* `site/module.md`: Die neue Zeile steht zwischen `GSchG/Listen.lean` und `Jugendschutz.lean`, nicht im Block der übrigen `SchOG/…`-Zeilen
  (`SchOG/Mindestzahlen.lean` und Nachbarn). Für die Auffindbarkeit gehört sie direkt unter `SchOG/Mindestzahlen.lean`.

## Ohne Fund geprüft

* `zweiDrittel_iff`, `zweiDrittel_mono`, `zweiDrittel_scharf` (allquantifiziert über `g` mit `0 < g`, beidseitig), `zweiDrittel_mehrheit`
  (`g < 2 · z` heißt „mehr als die Hälfte der Gesamtheit“, richtige Richtung). Die Zahlen im ersten Befund (20 → 14, 21 → 14, 22 → 15) sind durch
  die Beispiele im Modul und `zweidrittel_grenze` belegt.
* Tagesbetreuung: alle drei Bereiche allquantifiziert, Übergänge 11/12 und 14/15 durch `tagesbetreuung_gdw` beidseitig. `nichtAusDieserRegel` wird nirgends
  als „verboten“ ausgegeben.
* Deutschförderung: `klasseNochMoeglich_gdw` (`b < 4` = „längstens vier Mal“), `kursDauerZulaessig_gdw` (`j = 1 ∨ j = 2` = „ein oder höchstens zwei“).
* Frist: `konzeptFrist_none_gdw`, `konzeptFrist_ab_2027`; die Rechtzeitigkeit vergleicht über `Datum.le` die Felder lexikographisch und prüft keine
  Gültigkeit. Das steht in `## Nicht modelliert`, und die Kennzeichnungen nennen die Felder ausdrücklich. Für gültige Daten ist „bis einschließlich
  31. März“ bzw. „15. April“ exakt. Die Antwort von `frage_konzept_frist` gibt § 8h Abs 3b und § 130e wörtlich richtig wieder. Dass § 130e nur für das
  Schuljahr 2026/27 gilt, deckt `konzeptFrist_ab_2027` ab.
* Ethik: `ethikGruppe_nichtErreichbar_gdw` enthält `ethik_mindestens_zehn` und die Umkehrung; `ethikGruppe_stufen` hat drei Implikationen, und die
  Aussage „niedrigste Stufe“ folgt, weil `k ≤ k + g ≤ k + g + s`. Das Beispiel 7 + 2 + 1 stimmt.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 3 (Nr. 1) | Kopf und Befund nennen jetzt `konzeptRechtzeitig_2026_gdw` für Eingänge bis 15. April 2026; `konzept_130e_verlaengert_allgemein` ist als „bis 31. März 2026 bleibt rechtzeitig“ beschrieben. |
| Klasse 4 (Nr. 2) | Frage, Docstring von `verschraenkt_mono_eb` und Befund sprechen von der Zustimmung der Erziehungsberechtigten von so vielen Schülern. |
| Klasse 4 (Nr. 3) | „ganzzahlig, Rest abgeschnitten“ in Kopf, Frage und Befund ergänzt. |
| Klasse 4 (Nr. 4) | Die Frage nennt `zweiDrittel_scharf`; kein weiterer Satz nötig, die Monotonie steht in `zweiDrittel_mono`. |
| Klasse 4 (Nr. 5) | Kopfsatz ersetzt: kein Rechtsprechungssatz, Annahmen des Ausgangsmoduls gelten. |
| Klasse 4 (Nr. 6) | Docstring von `verschraenkt_gdw` sagt, dass es um die Erfordernisse des Satzes 3 geht, Abs 2 nicht modelliert. |
| Klasse 4 (Nr. 7) | Kopf der Fragen-Datei ergänzt, Zeile in `site/module.md` in den SchOG-Block verschoben. |
