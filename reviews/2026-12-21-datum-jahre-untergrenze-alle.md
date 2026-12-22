# Review: `Grundlagen/DatumJahreUntergrenze.lean` und `Fragen/Jahresfrist.lean`, 21. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Umfang: die beiden neuen Dateien und die Integrationsänderungen (`AustrianLawLean.lean`, `site/module.md`, `site/befunde.md`, `site/build.py`). Reines Kalendermodul, keine Gesetzeszitate, kein RIS-Zugriff. Build von `AustrianLawLean.Grundlagen.DatumJahreUntergrenze` und `AustrianLawLean.Fragen.Jahresfrist` mit `--wfail`: grün.

## Unabhängige Nachrechnung (Python, `toTag`, `tageVorJahr`, `tageVorMonat`, `plusJahre` aus `Datum.lean` nachgebaut)

1. `schalttageMin k = k / 4 - (k + 96) / 100 + (k + 96) / 400`: Für jedes `k` von 0 bis 1599 ist es das Minimum der Schaltjahre unter `k` aufeinanderfolgenden Jahren über alle Beginnjahre 2000 bis 2399 (mit der Schaltjahrregel gezählt). Keine Abweichung. Die Nat-Subtraktion schneidet nicht falsch ab: `k / 4 ≥ (k + 96) / 100 - (k + 96) / 400` gilt in allen geprüften Fällen (kein negatives Zwischenergebnis, auch nicht für kleine `k`).
2. `jahreUntergrenzeAlle k = 365 · k + schalttageMin k`: Für jedes `k` von 0 bis 1599 ist das Minimum von `toTag (plusJahre d k) - toTag d` über alle gültigen Beginne der Jahre 2000 bis 2399 (alle Monate, jeweils Tag 1, 28, 29 und Monatsletzter, also 29. Februar und Klemmung eingeschlossen) genau `jahreUntergrenzeAlle k`. Kein Gegenbeispiel, weder zur Schranke noch zur Schärfe.

Der Lean-Beweis (`schaltjahre_untergrenze_alle`, `jahre_kern_untergrenze_alle`, `jahre_laenge_alle`, `schalttageMin_erreicht`, `jahre_untergrenze_scharf`) trägt die Aussage; beide Hauptsätze sind für jedes `k` und jeden Beginn (`y : Nat`, `d` mit `2000 ≤ d.jahr`) quantifiziert, ohne versteckte Hypothese außer den ausgewiesenen.

## Befunde

1. **Klasse 3, `DatumJahreUntergrenze.lean`, Modulkopf und Docstring von `jahre_laenge_alle`:** Der Kopf sagt „ab 104 Jahren ist sie falsch (`jahre_untergrenze_104`)“ und `jahre_laenge_alle` „ersetzt für `k` ab 104 die dort falsche Formel“. Bewiesen ist in `DatumJahre.lean` nur `k = 104` und `k` von 104 bis 999 (`jahre_untergrenze_ab_104`); dass `jahreUntergrenze k > jahreUntergrenzeAlle k` für jedes `k ≥ 104` gilt (wahr, die Differenz wächst je 400 Jahre um drei), steht in keinem Satz. Entweder den Satz ergänzen (aus `schalttageMin_periode` ein Zweizeiler) oder „für `k` von 104 bis 999 bewiesen falsch“ schreiben.
2. **Klasse 3, `jahre_untergrenze_scharf` / Modulkopf (`Befunde`):** Der Kopf sagt, der Beginn liege „am 1. Jänner eines Jahres 2000 bis 2399“. Der Satz `jahre_untergrenze_scharf` sagt nur `∃ y` ohne Schranke; `y < 400` steckt nur im Beweis (`schalttageMin_erreicht_klein`). Entweder `y < 400` in `schalttageMin_erreicht` und `jahre_untergrenze_scharf` aufnehmen oder die Bereichsangabe streichen.
3. **Klasse 3, `site/befunde.md`, Eintrag „Frist von `k` Jahren, untere Schranke scharf für jedes `k`“:** „die Periode von 400 Jahren ist bewiesen“ ist unscharf: `schaltjahreBis_periodisch` steht schon in `DatumJahre.lean`; neu ist `schalttageMin_periode` (97 je 400 Jahre für die Schranke). Genauer sagen, was neu ist (die Schranke wächst je 400 Jahre um genau 97 Tage; die alte Formel, die um drei Tage mehr wächst, ist damit für jedes `k ≥ 104` zu hoch, vgl. Befund 1).
4. **Klasse 3, `Fragen/Jahresfrist.lean`, `frage_400_jahre`:** „und weniger kommt vor: Vom 1. Jänner 2000 bis zum 1. Jänner 2400 sind es genau 146 097 Tage“. Das ist ein Gleichheitsfall; „weniger“ liest sich wie „unter 146 097“. Besser: „und genau 146 097 kommt vor, die Schranke ist also scharf“. Der Satz beweist das Erreichen (`by decide`) nur für den einen Beginn; die allgemeine Schärfe ist `jahre_untergrenze_scharf`.
5. **Klasse 3, `jahre_laenge_alle` (Name):** Der Name sagt „Länge“, der Satz beweist nur eine untere Schranke (die obere steht in `jahre_obergrenze`). Wegen der Regel „Namen halten, was bewiesen ist“ besser `jahre_laenge_untergrenze_alle` o. ä.; Umbenennung zieht `site/module.md`, `site/befunde.md`, Docstrings und die Fragen nach.
6. **Klasse 2, Beispiele (`jahre_alle_beispiel_104_400`, `schalttage_alle_beispiel`):** Beide Beispiele beginnen am Monatsersten (1. 3., 1. 1.). `jahre_laenge_alle` und `jahre_kern_untergrenze_alle` behandeln zusätzlich Klemmung (29. Februar als Beginn, Zieljahr Nichtschaltjahr, Beginn im Schaltjahr mit Zieljahr ohne Februar-Tag); dafür gibt es hier kein Beispiel (die Beispiele in `DatumJahre.lean` gelten nur bis `k = 103`). Ein Beispiel mit Beginn 29. 2. 2096 und `k = 104` oder 4 (Ziel 28. 2. 2100 bzw. 2200) und der Ungleichung `jahre_laenge_alle` wäre sinnvoll.
7. **Klasse 4, `schalttageMin` (Docstring):** „im ungünstigsten Beginn (ein Beginn kurz nach einem Schaltjahr)“ ist nur für manche `k` richtig (je nach `k mod 400` liegt der ungünstigste Beginn woanders); der Satz `schalttageMin_erreicht` sagt es genau. Formulierung streichen oder auf „je nach `k` ein anderer Beginn“ ändern.
8. **Klasse 4, `DatumJahre.lean` (nicht zu ändern, Hinweis):** Dort steht „ohne dass das bewiesen ist“ zur 400-Jahre-Periode der Formel; das ist jetzt durch `schalttageMin_periode` überholt. Beim nächsten Berühren von `DatumJahre.lean` mit Verweis auf die neue Datei nachziehen (Datei wird bewusst nicht angefasst, wegen des Neubaus von über 2 700 Modulen).

## Geprüft, ohne Befund

* Formel und Rechnung (`schalttageMin`, `jahreUntergrenzeAlle`): siehe oben, in beiden Richtungen bestätigt, auch die Zahlen 37 984 (104 Jahre), 146 097 (400), 292 194 (800), 365 242 (1000).
* Die Antworten in `frage_104_jahre` und `frage_400_jahre` sagen im Kern nicht mehr, als die Sätze beweisen (untere Schranke für jedes gültige Datum ab 2000, Erreichen an einem Beginn); die Nein-Antwort bei 104 Jahren folgt aus dem Gegenbeispiel (1. 3. 2096).
* „Nicht modelliert“ nennt die nicht scharfe obere Schranke und die `n` Monate; die Beschränkung auf Beginne ab 2000 steht als Annahme.
* Modultabelle und `site/module.md` sind gleich, die vier genannten Sätze existieren. `site/build.py` führt `Jahresfrist` mit 2 Fragen (stimmt).
* Kein `sorry`, `axiom`, `native_decide`; `decide +kernel` nur für kleine Fälle (vier Blöcke, 400 Fälle).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: kein Beispiel mit 29. Februar / Klemmung | `jahre_alle_beispiel_schalttag` (29. 2. 2096 plus 4 und plus 104 Jahre, jeweils genau `jahreUntergrenzeAlle`) ergänzt. |
| Klasse 3: „ab 104 falsch“ | Kopf und Docstring von `jahre_laenge_alle` nennen jetzt „104 bis 999“ mit Verweis auf `jahre_untergrenze_ab_104`. |
| Klasse 3: Beginn „2000 bis 2399“ nur im Beweis | `schalttageMin_erreicht` und `jahre_untergrenze_scharf` sagen jetzt `∃ y < 400`. |
| Klasse 3: „Periode bewiesen“ im Befund | Befund in `site/befunde.md` umformuliert („trägt den Beweis“, `schalttageMin_periode`). |
| Klasse 3: `frage_400_jahre` „weniger kommt vor“ | Wortlaut: „diese Länge kommt vor“. Der Name `jahre_laenge_alle` bleibt; Kopf und Docstring sagen „untere Schranke“. |
| Klasse 4: Docstring `schalttageMin` | Aussage über den „ungünstigsten Beginn“ auf „hängt von `k` ab“ geändert. |
| Klasse 4: Kommentar in `DatumJahre.lean` | Bewusst nicht geändert (Datei bleibt unberührt, spart den Neubau der Abhängigen). |

Mutationstest (`tools/mutiere.py`): 38 Mutanten, 36 gültig, 36 getötet, 0 überlebt. Vier Sätze (`schaltjahre_untergrenze_alle`, `schalttageMin_erreicht`, `jahre_kern_untergrenze_alle`, `jahre_laenge_jaenner`) haben keinen eigenen brechenden Mutanten; jeder Mutant der Definitionen bricht schon `schalttageMin_erreicht_klein` oder die Beispiele.
