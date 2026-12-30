# Review: Burgenländisches Straßengesetz 2005, §§ 6 und 37a bis 37d (30. 12. 2026)

Prüfung durch einen frischen Agenten nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Blindantworten zu den Fragen und
Grenztagen nur aus dem Gesetzestext (RIS-Texte im Zwischenspeicher, §§ 42 und 43 aus der Gesamtfassung), dann Vergleich mit dem
Code. Kein eigener RIS-Zugriff, nicht gebaut; die Gegenbeispiele sind von Hand gerechnet. Die Rechtsprechungssuche ist nicht
nachgeprüft.

## Blindantworten

Die vier Fragen (Ja, Nein, Ja, Nein) stimmen mit dem Modell überein. Ebenso: Auflage ab 3. März 2025 reicht sicher bis 14. April (13. April offen);
Äußerung bis 14. April, bei Ende am Sonntag, 13. April, ist der Montag offen; acht Tage nach dem 14. April enden am 22. April; erste
Aktionspläne bis 31. Mai 2008 (Samstag), 2. Juni offen; § 37a Abs 1 wörtlich 1. November 2005, nach der Novelle 10. März 2007,
dazwischen offen. Die wörtlichen Zitate beider Modulköpfe stehen in den RIS-Texten.

## Funde

Pfade relativ zu `AustrianLawLean/BgldStrG/`.

| Nr | Klasse | Stelle | Fund | Vorschlag |
|---|---|---|---|---|
| F1 | 1 | `Verlauf.lean`, `weiterleitung` | Sicheres `nein`, obwohl offen ist, wann die Auflagefrist abläuft. Ende Samstag, 1. 3. 2025: `aeusserungsrecht` hält Montag, 3. 3., `offen`. `weiterleitung` rechnet die acht Tage aber nur ab dem 1. 3. (Sonntag, 9. 3., offen bis 10. 3.) und gibt für den 11. 3. `nein`. Läuft die Auflagefrist erst am 3. 3. ab, ist der 11. 3. rechtzeitig. | Spätes Ende auch ab dem nächsten Werktag nach `ende` rechnen; dazwischen `offen`; Beispiel. |
| F2 | 2 | `Umgebungslaerm.lean`, „Nicht modelliert“ | „§ 37e (Umweltprüfung): reiner Verweis auf das Raumplanungsgesetz“ ist falsch. Abs 1 verlangt vor Erlassung oder Änderung eine Umweltprüfung, Abs 2 macht den Umweltbericht zum Teil des nach § 37d Abs 1 aufzulegenden Erläuterungsberichts und ordnet die Veröffentlichung der Erklärung an. `planAuflageEntspricht` sagt `ja`, ohne danach zu fragen. | Eintrag berichtigen; in `PlanAuflage.unterlagenVollstaendig` den Umweltbericht (soweit nötig) nennen oder als Annahme ausweisen. |
| F3 | 2 | `Verlauf.lean`, „Befunde“ | „Eine Umlegung braucht Darstellung und Anhörung erst, wenn … Ein Neubau braucht sie immer.“ Die Anhörung kann nach Abs 3a entfallen (`anhoerungDarfEntfallen`), und § 1 Abs 1 nimmt Bundesstraßen aus. „immer“ steht nur auf der Definition. | „Darstellung immer; die Anhörung kann nach Abs 3a entfallen.“ |
| F4 | 3 | `Verlauf.lean`, `weiterleitung` | „Nach Ablauf der Auflagefrist“ ist keine Untergrenze: Ein `tag` vor `ende` (etwa 1. 3. 2025 bei Ende 14. 4.) ergibt `ja`, obwohl noch Äußerungen einlangen können. „eingelangte … gesammelt“ ist weder Eingabe noch genannt. | Docstring: prüft nur das späteste Ende; „gesammelt“ unter „Nicht modelliert“, oder Eingabe und Untergrenze. |
| F5 | 3 | `Umgebungslaerm.lean`, `PlanAuflage` | § 37d Abs 1 verlangt die Auflage „während der Amtsstunden“. Das ist weder Eingabe noch als nicht modelliert genannt; `planAuflageEntspricht` sagt trotzdem `ja`. | In das Feld `amtUndBezirkshauptmannschaften` samt Docstring aufnehmen. |
| F6 | 3 | `Verlauf.lean`, `darstellungNoetig` | Bundesstraßen (§ 1 Abs 1) ergeben `some true`; `ueberSchwelle` gibt für sie `none`. Die Annahme „keine Bundesstraße“ fehlt. | Im Docstring nennen. |
| F7 | 4 | `Verlauf.lean`, `umlegung_ab_25m` | „ab 25 m“ liest sich einschließlich; bewiesen ist „mehr als 25 m“. Name steht auch in Befund und Modultabelle. | `umlegung_ueber_25m`. |
| F8 | 4 | `Umgebungslaerm.lean`, `mitteilungBis` | Nennt einen sicheren „letzten Tag“, auch wenn er frei ist (30. 6. 2030 ist ein Sonntag), obwohl das Modul die Verschiebung sonst offen lässt. | Docstring: rechnerischer Tag, Verschiebung offen. |
| F9 | 4 | `Umgebungslaerm.lean`, `karteRechtzeitig`, `planRechtzeitig`, `feststellungDrei` | Ohne Stichtagsgrenze: Ein `tag` vor 2000 ergibt `ja`, obwohl es den Auftrag nicht gab. | Im Docstring nennen (nur das späteste Ende wird geprüft). |

Keine Funde bei: Schwellen „über“ drei und sechs Millionen, Terminen der Karten und Pläne, `plan_folgt_karte`,
`interesse_nur_beim_verlauf`, `aeusserung_in_der_frist`, `stellungnahmerecht`, `massnahmeNichtEntgegen`, den Fragen. Der fehlende
Hinweis in der Kundmachung (§ 37d Abs 2 Satz 2) ist als nicht modelliert ausgewiesen.

## Erledigung

| Nr | Erledigung |
|---|---|
| F1 | behoben: `weiterleitung` rechnet auch ab dem gerückten Ende der Auflage; Beispiel 1. März 2025 (Samstag): 11. März offen, 12. März nein |
| F2 | behoben: „Nicht modelliert“ beschreibt § 37e und nennt das nicht gelesene Raumplanungsgesetz |
| F3 | behoben: Befund spricht von der Darstellung, nennt § 1 Abs 1 und die Ausnahme nach Abs 3a |
| F4 | behoben: vor dem Ende der Auflage `offen`; das Sammeln steht unter „Nicht modelliert“ |
| F5 | behoben: Feld `waehrendAmtsstunden` in `PlanAuflage` |
| F6 | behoben: Annahme im Doc-Kommentar von `darstellungNoetig` |
| F7 | behoben: umbenannt in `umlegung_ueber_25m` |
| F8 | im Doc-Kommentar von `mitteilungBis` ausgewiesen (rechnerischer Tag) |
| F9 | belassen: Eine vor dem Termin vorhandene Karte oder Feststellung ist „bis spätestens“ rechtzeitig; im Doc-Kommentar vermerkt |
