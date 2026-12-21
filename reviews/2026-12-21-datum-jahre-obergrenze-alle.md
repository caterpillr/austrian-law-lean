# Review Datum: scharfe obere Schranke einer Jahresfrist für jedes k (`Grundlagen/DatumJahreObergrenze.lean`, `Fragen/JahresfristObergrenze.lean`)

Gelesen: beide Dateien vollständig, dazu `Grundlagen/DatumJahre.lean` (Kopf und „Nicht modelliert“). Lean nicht neu gebaut, kein RIS (reines Kalendermodell, keine Norm). Nichts geändert außer dieser Datei.

## Unabhängige Rechnung

Python mit gregorianischer Schaltjahrregel, Beginnjahre 0 bis 399 (Periode 400), `k` von 1 bis 1500: Das Maximum der Schaltjahre unter `k` aufeinanderfolgenden Jahren ist für jedes `k` gleich `(k+3)/4 − (k+3)/100 + (k+303)/400` (0 Abweichungen). Die Formel `schalttageMax` stimmt also. Dasselbe Skript zeigt: `schalttageMax k = (k+3)/4` gilt für alle `k ≤ 196`; der erste Unterschied ist `k = 197` (siehe Befund 1).

## Befunde

Klasse 1 (verdrehte Ungleichung, falsche Rundung): keine. Richtung und Zahlen der Sätze stimmen (`schaltjahre_obergrenze_alle`, `jahre_laenge_obergrenze_alle`, `jahre_obergrenze_scharf`; Beispiel 104 Jahre ab 1. 1. 2301 = 37 986 Tage, 200 Jahre 73 049, 400 Jahre 146 097 nachgerechnet).

Klasse 2 (sachlicher Widerspruch zwischen Prosa und Rechnung):

1. Die Grenze „104“ ist falsch dargestellt. `DatumJahreObergrenze.lean` Kopf (Absatz 1: „Ab 104 Jahren ist die Schranke nicht mehr scharf“) und Befunde (Punkt 1: „bis `k = 104` die Zahl `(k + 3) / 4` …, danach kleiner“) sowie der Commit-Text („die Formel `(k+3)/4` gilt nur bis 104 scharf“). Tatsächlich ist `schalttageMax k = (k + 3) / 4` für alle `k ≤ 196`, und erst ab `k = 197` kleiner (197: 49 statt 50; 199: 49 statt 50). Gegenbeispiel: `k = 150`, `schalttageMax 150 = 38 = (150 + 3) / 4`, also ist `jahreObergrenze 150` scharf (nach `jahre_obergrenze_scharf` erreicht). Der Satz `schalttageMax_eq_bis_104` ist wahr, aber sein Name und die Prosa „danach kleiner“ sagen mehr, als stimmt; die 104 stammt aus der Untergrenze in `DatumJahre.lean`, nicht aus der Obergrenze. Richtig: Gleichheit bis 196 (Kernel-Rechnung über 197 Fälle, Satz und Name anpassen), „kleiner ab 197“; `schalttageMax_lt` (ab 200) bleibt wahr, ist aber schwächer als nötig (ab 197 beweisbar). Betroffen auch `jahreObergrenzeAlle_eq` (Docstring „für `k` bis 104“, Schranke gilt bis 196) und `jahreObergrenzeAlle`-Docstring. Das Beispiel `jahre_obergrenze_alle_beispiel` (104 Jahre) bleibt richtig, zeigt aber den Fall nicht, den es zu zeigen vorgibt (Rand der Schärfe).

Klasse 3 (überzogen / nicht mitbewiesen / Gate):

2. `jahre_obergrenze_alle_beispiel`-Docstring: „400 Jahre sind **immer** 146 097 Tage“. Bewiesen sind nur die obere Schranke (`jahre_laenge_obergrenze_alle`) und der Fall 1. 1. 2000; „immer“ (Gleichheit für jeden Beginn) ist nicht bewiesen. Ebenso `schalttage_max_beispiel`: „400 Jahre immer 97“ ist nur für das Fenster ab 100 (`schaltjahreBis 500 − schaltjahreBis 100`) bewiesen. Entweder Satz für alle Beginne (Periode: `schaltjahreBis (y + 400) = schaltjahreBis y + 97`) oder „zum Beispiel“.
3. `Fragen/JahresfristObergrenze.lean`, `frage_200_jahre_hoechstens`: „weil das Jahr 2100 (oder ein anderes Jahrhundertjahr …) im Fenster liegt“. Der Beweis ist eine Kernel-Rechnung über einen Zyklus; die Begründung steht in keinem Satz (für Beginn 2101 liegen 2200 und 2300 im Fenster, nicht 2100). Als Erklärung kennzeichnen („erklärt sich so“) oder streichen.
4. Die neuen Module fehlen in `AustrianLawLean.lean` und `site/module.md` (kein Treffer für `DatumJahreObergrenze`/`JahresfristObergrenze`; die Modultabellenzeile im Kopf ist gesetzt). `python3 tools/module_erzeugen.py` ist nicht gelaufen, `--pruefen` im Gate schlägt fehl; ohne Import in `AustrianLawLean.lean` werden die Sätze auch nicht mitgebaut.

Klasse 4 (kleinere Unschärfen):

5. `schalttageMax`-Docstring: Die Wortbeschreibung („durch 4 teilbare Jahre für den günstigsten Beginn, abzüglich der Jahrhundertjahre, die dann noch im Fenster liegen, plus der durch 400 teilbaren“) ist nicht die Formel (`(k+3)/100` und `(k+303)/400` zählen Jahrhundert- und 400er-Jahre nur für einen bestimmten Beginn). Kürzer: nur die Formel und „durch Auszählung über alle Beginne geprüft (k bis 1500, unabhängig in Python) und bewiesen als Schranke und erreicht“. „Bis 1 199 geprüft“ ist veraltet gegenüber der Rechnung oben (1 500 ohne Abweichung), kein Fehler.
6. Ausweis „Ausgewiesen (Rechenregel)“ fehlt an `jahreObergrenzeAlle_eq` und `jahreObergrenzeAlle_lt` (reine Arithmetik auf `schalttageMax_eq_bis_104`/`schalttageMax_lt`), ebenso an `jahre_laenge_jaenner_ober` (Entfaltung von `toTag`); `schalttageMax_eq_bis_104` und `schalttageMax_erreicht_klein` sind Kernel-Rechnungen und so im Docstring benannt, aber nicht als Rechenregel gekennzeichnet.
7. `schalttage_max_beispiel`-Docstring: „204 Jahre ab 2201 haben 50“. Der Satz enthält nur `schalttageMax 204 = 50`, nicht die Auszählung ab 2201 (`schaltjahreBis`-Differenz). Entweder Zeile ergänzen (`schaltjahreBis 405 − schaltjahreBis 201 = 50`) oder „ab 2201“ streichen.
8. `DatumJahre.lean` („Nicht modelliert“, letzter Punkt: „… `jahreObergrenze` ist für `k` über 103 … nicht als scharf bewiesen“) ist nach diesem Modul veraltet; ein Verweis auf `DatumJahreObergrenze` fehlt (die Datei ausdrücklich nicht zu ändern, war Vorgabe; im Kopf des neuen Moduls steht der Bezug, im alten nicht).

## Prüfung ohne Fund

* Hausstil: kein `sorry`, `axiom`, `native_decide`, `#exit`; Kopf ohne Gesetzeszitate und ohne „…“ im Normsinn; Rechtsprechung entfällt (keine Norm); Dateiname ohne Umlaut; Schlussvermerk „Keine Rechtsauskunft. Siehe README.“ in beiden Dateien.
* Satznamen: `jahre_obergrenze_scharf` (erreicht, zusammen mit `jahre_laenge_obergrenze_alle` die größte Länge) und `schalttageMax_erreicht` halten, was bewiesen ist; `schalttageMax_periode` und `schalttageMax_lt` sind als „Ausgewiesen“ gekennzeichnet.
* Gültigkeit: Beide Aussagen setzen `gueltig` und Beginn ab 2000 voraus (im Kopf als Annahme genannt).

## Zahl der Funde

Klasse 1: 0. Klasse 2: 1. Klasse 3: 3. Klasse 4: 4.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: Grenze 104 falsch dargestellt | Satz umbenannt zu `schalttageMax_eq_bis_196` (Kernel-Rechnung über k ≤ 196), `schalttageMax_lt` und `jahreObergrenzeAlle_lt` ab 197; Kopf, Befunde, Docstrings angepasst; Grenzbeispiel 196/197 in `schalttage_max_beispiel`. |
| Klasse 3: „immer“ bei 400 Jahren | Docstrings sagen nur, was bewiesen ist (Beginn 1. 1. 2000: 146 097; Obergrenze `jahre_laenge_obergrenze_alle`). |
| Klasse 3: Begründung „2100 im Fenster“ | in `frage_200_jahre_hoechstens` ersetzt durch Verweis auf `schalttageMax 200`. |
| Klasse 3: Importe/Modultabelle | `tools/module_erzeugen.py` im Integrationscommit. |
| Klasse 4: Docstring `schalttageMax` | beschreibt die Formel und ihre Herleitung durch Auszählen. |
| Klasse 4: „Ausgewiesen“ | bei `jahreObergrenzeAlle_eq`, `_lt`, `jahre_laenge_jaenner_ober` ergänzt. |
| Klasse 4: Beispiel 204 Jahre ab 2201 | Docstring auf das Bewiesene gekürzt. |
| Klasse 4: Kopf von `DatumJahre.lean` | bewusst unverändert (Neubau der Abhängigen); steht in den offenen Punkten des PR-Texts. |
