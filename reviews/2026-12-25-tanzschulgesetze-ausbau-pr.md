# Semantisches Review vom 25. Dezember 2026 (vor dem PR): Ausbau der Tanzschulgesetze Wien, Oberösterreich, Steiermark

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WrTanzG/Betrieb.lean`, `OoeTanzG/Betrieb.lean`, `StmkTanzG/Betrieb.lean`, `AustrianLawLean/Fragen/TanzschulenAusbau.lean`, die
Änderungen an den Köpfen der drei `Bewilligung.lean` und die Zeile in `site/befunde.md`.

## Prüfumfang

* Zuerst die Gesetzestexte, die Fragentexte und die Signaturen gelesen und Antworten und Grenztage notiert, dann mit dem Modell verglichen.
* Als „ohne Wirkung“ oder nicht modelliert geführte Stellen nachgelesen (Wien § 1, § 8, § 11, §§ 15 und 15a; Oberösterreich §§ 1, 5, 7 Abs 3, 12;
  Steiermark §§ 2, 8, 11, 26, 27a).
* Rechtsprechung, eine Abfrage wiederholt (`--suchworte Tanzschule --gericht Vwgh`): 9 Treffer wie im Kopf, keiner zu den modellierten Stellen.
* Die Korrekturen aus `reviews/2026-12-25-tanzschulgesetze-ausbau.md` am Code nachgesehen: die Funde 2.1 bis 4.7 sind umgesetzt. Nebenfolge von 4.7
  ist Fund 4.3 unten.
* Kein Bau, keine Lean-Gegenproben.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 6.**

## Klasse 3: Unvollständig oder überzogen

**3.1 Oö: Die Antwort an die Witwe sagt „Ja“, ohne den Ausschluss nach § 4 zu prüfen**
`Fragen/TanzschulenAusbau.lean`, `frage_ooe_witwe`; `OoeTanzG/Betrieb.lean`, `fortsetzungErlaubt`.
Nach § 4 Abs 1 Satz 1 ist jeder mit einer dort genannten, noch ersichtlichen Verurteilung „von der Erteilung von Tanzunterricht jedenfalls
ausgeschlossen“. `fortsetzungErlaubt` hat dafür keine Eingabe; die Antwort nennt die Bedingung nicht. Gegenbeispiel: Die Witwe ist wegen einer aus
Gewinnsucht begangenen Tat vorbestraft, zeigt rechtzeitig an und bestellt eine Stellvertretung; die Antwort sagt trotzdem „Ja“.
Vorschlag: in Antwort und Docstring ergänzen, dass ein Ausschluss nach § 4 nicht vorliegen darf (hier nicht geprüft, siehe
`OoeTanzG.Bewilligung.ausschlussNachSatz1`).

**3.2 Oö: Die Verwaltungsübertretung wird behauptet, der angeführte Satz beweist sie nicht**
`frage_ooe_umzug` und der Befund zu `standort_nur_mitteilung` (`OoeTanzG/Betrieb.lean`) sagen: Unterbleibt die Mitteilung, ist das eine
Übertretung (§ 13 Abs 1 Z 2). Beide Sätze enthalten nur `raumaenderung`; die zweite Hälfte steht in `stellvertretung_faelle`.
Vorschlag: `frage_ooe_umzug` um `mitteilungUnterlassen ⟨2027, 1, 1⟩ .mitteilung false = some true` ergänzen und im Befund diesen Satz mit nennen.

## Klasse 4: Kleinere Unschärfen

**4.1 Land fehlt in einer Frage.** `frage_stmk_umgruendung` nennt weder in der Frage noch in der Antwort die Steiermark.
Vorschlag: „Meine steirische Tanzschule wurde …“ und in der Antwort „§ 14 Abs 1 Steiermärkisches Tanzschulgesetz 2014“.

**4.2 Beginn der Nichtausübung.** `frage_wien_nichtausuebung` fragt „seit dem 10. März 2026 nicht mehr betrieben“; `nichtausuebung_grenze` und der Satz
zur Frage rechnen den 10. März 2026 als letzten Tag der Ausübung. Nach dem Wortlaut der Frage wäre der letzte Tag der 9. März.
Vorschlag: „Ich habe zuletzt am 10. März 2026 Tanzunterricht erteilt.“

**4.3 Veralteter Name in der Modultabelle.** Die Zeile `-- Modultabelle:` in `WrTanzG/Betrieb.lean` nennt als Satz `strafrahmen` (das ist die
Funktion); der Satz heißt `wr_strafrahmen_werte`. Vorschlag: ändern und `site/module.md` neu erzeugen.

**4.4 Verspätete Anzeige im Befund.** Der Befund zu `ooe_fortsetzung_grenze` sagt, bei verspäteter Anzeige bestehe das Recht nicht. Der Satz prüft
`anzeigeRechtzeitig` für sich, aber nie `fortsetzungErlaubt` mit `.nein` als Anzeige. Vorschlag:
`fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false false) .nein true = some .nein` ergänzen.

**4.5 Listen „Nicht modelliert“.** Wien: § 1 (Geltungsbereich, nimmt künstlerische Tänze und die Pflege traditioneller Volkstänze aus) und § 12
Abs 2 Z 4 und 5 als Entziehungsgründe (nur als `Grund` für Abs 4 und 5 vorhanden) fehlen. Steiermark: § 17 Abs 1 (Endigungsgründe) und § 6 Abs 4
(Wechsel des Unterrichtsortes) fehlen; „nur der Auftrag zur Mängelbehebung“ stimmt nicht, gerechnet ist die Schließung nach § 6 Abs 2 Satz 4
(`schliessungAnzuordnen`). Vorschlag: nachtragen und berichtigen.

**4.6 Docstring von `strafrahmen` (Wien).** Die Klammer zu § 29 Abs 1 lässt Fälle der Z 1 weg (ohne Fortführungsrecht, ungeeignete Stätte, trotz
Untersagung). Vorschlag: „unter anderem“ voranstellen.

## Hinweis ohne Fund

Steiermark § 14 Abs 2 (`LST40016835`) enthält eine sichtbare Wortdoppelung („wenn die Voraussetzungen die Voraussetzungen zur Erteilung von
Tanzunterricht sind“). `berechtigungEndet` hängt davon nicht ab. Ob daraus ein Eintrag unter `site/fehler/` wird, ist gesondert zu entscheiden.

## Erledigung

| Fund | Erledigt |
|---|---|
| 3.1 | Antwort zur Witwe nennt den Ausschluss nach § 4 als nicht geprüfte Bedingung. |
| 3.2 | `frage_ooe_umzug` enthält die Übertretung; der Befund nennt `stellvertretung_faelle`. |
| 4.1 | Frage und Antwort nennen die Steiermark. |
| 4.2 | Frage rechnet ab der letzten Unterrichtserteilung am 10. März 2026. |
| 4.3 | Modultabelle nennt `wr_strafrahmen_werte`. |
| 4.4 | Beispiel mit verspäteter Anzeige in `ooe_fortsetzung_grenze`. |
| 4.5 | Listen „Nicht modelliert“ ergänzt und berichtigt. |
| 4.6 | Docstring beginnt mit „unter anderem“. |

Die Wortdoppelung in § 14 Abs 2 des steirischen Gesetzes bleibt ein Hinweis; sie ändert kein Ergebnis.

Nachtrag vor dem PR: Die Anzeigefristen in der Steiermark (§§ 9, 14, 16) und in Oberösterreich (§ 10) gaben für das Frühjahr 2020 ein festes
Ergebnis. Ob das COVID-19-VwBG sie erfasst, ist offen; eine sonst verspätete Anzeige ist dort jetzt `offen` (`stmk_fristen_2020`,
`ooe_anzeige_2020`). Diese Änderung hat kein weiterer Agent geprüft.
