# Review: Gemeinderat in sieben Landes-Gemeindeordnungen (PR-Vorbereitung)

Zwei Durchsichten durch je einen frischen Prüfer (eine nach dem Skill der semantischen Prüfung gegen die Normtexte, eine nur über die Lean-Sätze),
dazu eine blinde Nachrechnung der 14 Fragen ohne Modell und Antworten.

## Blinde Nachrechnung

Alle 14 Antworten stimmen mit den Antworten der Fragen überein. Annahmen des Nachrechners: der Vorsitz zählt zu den Anwesenden (Burgenland, Salzburg),
die ordnungsgemäße Einladung wird unterstellt (Oberösterreich), der Samstag ist kein Werktag (Niederösterreich, Lesart).

## Funde und Erledigung

| Fund | Klasse | Erledigung |
|---|---|---|
| Burgenland `beschluss`: Vorsitz „dafür“ ohne Zustimmung ergab `angenommen` | 1/2 | `offen` bei `vorsitzJa` ohne Zustimmung; Sätze mit `1 ≤ n`; Verfeinerbar-Instanz und `beschluss_monoton` |
| Salzburg `beschluss_stichentscheid`: zweiter Teil war kein Gleichstand | 1 | Satz für alle `n`, Gleichstand `n` zu `n` mit Vorsitz dafür und dagegen |
| Unmögliche Eingaben (mehr Zustimmungen als Anwesende) | 2 | `einfacheMehrheit` und `beschluss` (Bgld, Sbg) geben `offen`; `beschlussfaehig*` und `verlangenReicht` nicht (Klasse 3, offen) |
| Niederösterreich: Vorlauf ohne Kalender, Beispiele auf Wochenende und Feiertag | 2 | `vorlaufDatum` mit `Fristende.rueckVerschiebeP`, Lesart „Werktag“ im Befund, Frage umgestellt, Satz `stichtag_nicht_nach_fuenftem_tag` |
| Tirol „wenn“ als notwendige Bedingung gelesen; `beschlussfaehig_mehr_als_haelfte` bewies weniger | 2 | als hinreichende Bedingung ausgewiesen; Allsatz `↔`, der alte Satz heißt `beschlussfaehig_haelfte_reicht_nicht` |
| Befunde zur Enthaltung (NÖ, Oö) und Befundnamen (Stmk, Ktn) größer als der Beweis | 2 | Befunde auf das Bewiesene gekürzt, Zahlenbeispiele heißen `…_beispiel`, Allsatz `vorlauf_ab_woche`, `beschlussfaehig_ohne_vorsitz` |
| Falsche oder fehlende Satz- und Absatzverweise in „Nicht modelliert“ | 3/4 | berichtigt und ergänzt (Stmk, Bgld, Oö, NÖ, Sbg, Ktn, Tirol) |
| Frage Burgenland „ebenfalls dafür“ passte nicht zum Modell | 3 | umformuliert |
| Grenzbeispiele für die Verlangensschwellen fehlten | 3 | je Land ein Beispiel beidseits der Grenze |
| `Beschluss.lean`: Beschreibung von `offen` | 2 | richtiggestellt; `Ergebnis` hat eine `Verfeinerbar`-Instanz |
| Rückwärtsfristen in Stunden (Ktn, Stmk, Oö, Sbg) ohne Wochenend-/Feiertagsregel | 2 | als Lesart im Docstring bzw. Kopf genannt (Stmk: Tageszählung des Textes); nicht gerechnet |

## Offen (nicht behoben, im PR-Text unter „Offene Fragen“)

* Dringlichkeit, Einvernehmen und Vorstandsbeschluss sind in `vorlauf` (Ktn, Stmk, Oö, Sbg) eine einzige `offen`-Wertung ohne Tatsacheneingabe.
* `beschlussfaehig*` und `verlangenReicht` fangen unmögliche Eingaben nicht ab; `beschluss` prüft die Beschlussfähigkeit nicht.
* Salzburg: Abstimmungsart (Stimmzettel) ist keine Eingabe; `mitglieder` ist die bereinigte Zahl (§ 31 Abs 1 Satz 2).
* Steiermark, Kärnten, Oberösterreich, Salzburg, Burgenland: Rückwärtsfristen nicht mit Kalender gerechnet.
* Mehrere gleichnamige Sätze in verschiedenen Namensräumen (`vorlauf_woche`, `zweite_sitzung_leichter`).
* Einige Schlüsselsätze der Modultabelle sind Zahlenbeispiele oder entfalten Definitionen (im Docstring teils ausgewiesen).
