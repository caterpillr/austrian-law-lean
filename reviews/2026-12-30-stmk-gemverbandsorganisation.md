# Review 30. 12. 2026: Steiermärkisches Gemeindeverbandsorganisationsgesetz (20000050)

Geprüft: `StmkGemVerbOG/Organe.lean`, `StmkGemVerbOG/Kosten.lean`, `Fragen/StmkGemVerbOG.lean` (unter `AustrianLawLean/`) gegen den ganzen Gesetzestext. Zuerst Blindantworten (Tabelle unten), dann Code und Kopf. Nichts gebaut, kein Gate, keine RIS-Abfrage, Rechtsprechung nicht geprüft.

## Funde

1. **Klasse 1**, Organe.lean:134, Fragen:17–19. § 13 steht im 3. Abschnitt (Gemeindeverbände durch Gesetz). Für Verbände durch Vereinbarung gilt § 7 Abs 2: „Jede verbandsangehörige Gemeinde muß in die Verbandsversammlung mindestens einen Vertreter entsenden.“; mehr regelt die Satzung.
   Code und Frage wenden die Tabelle auf jeden Verband an („Zwei Vertreter“). Fix: „durch Gesetz gebildet“ in Docstring, Kopf und Frage, oder Eingabe der Bildungsart (Vereinbarung: nicht geregelt).
2. **Klasse 1**, Organe.lean:182, Fragen:35–38. § 15 Abs 1: „Die Organe eines Standesamtsverbandes … und eines Staatsbürgerschaftsverbandes … sind die Verbandsversammlung und der Verbandsobmann.“
   `vorstandVorgesehen 10 false` gibt auch für diese Verbände `ja`, die Frage sagt „Ja, wenn … zehn oder mehr“. § 15 ist weder Eingabe noch genannt. Fix: Eingabe (`nein`), Antwort ergänzen.
3. **Klasse 1**, Kosten.lean:102. § 9 Abs 2: „Das verbleibende Vermögen ist, soweit nichts anderes vereinbart wird, …“ aufzuteilen.
   `anteilAmVermoegen` hat keine Eingabe für eine andere Vereinbarung und rechnet immer nach Beiträgen; auch der Docstring nennt die Ausnahme nicht. Fix: Eingabe, bei abweichender Vereinbarung `none`.
4. **Klasse 1**, Organe.lean:72. § 3 Abs 1 verlangt lit a „im Falle der Besorgung von Aufgaben der Hoheitsverwaltung“ und lit b im Falle privatrechtlicher Aufgaben; ein Verband kann beides besorgen, dann gelten beide.
   `Aufgabenart` erlaubt nur eines: `.hoheitlich .ja .nein .nein` gibt `ja`, obwohl bei gemischten Aufgaben lit b fehlt. Fix: zwei Bool (hoheitlich, privatrechtlich) oder Konstruktor `beides`.
5. **Klasse 2**, Kosten.lean:112–117. `anteile_summe_beispiel` behauptet allgemein, die Anteile „addieren sich zum verteilbaren Rest, wenn alle Anteile genau aufgehen“; bewiesen sind drei Einzelwerte, keine Summe.
   Fix: Docstring „Beispiel: … 80, 240, 480“ oder den allgemeinen Satz (mit Summe) beweisen.
6. **Klasse 3**, Organe.lean:18. „besteht der Verbandsvorstand aus dem Obmann und mindestens vier Mitgliedern.“ steht so nicht im Text; § 18 Abs 1: „Der Verbandsvorstand besteht aus dem Obmann und mindestens vier Mitgliedern.“ Fix: wörtlich zitieren.
7. **Klasse 3**, Organe.lean:46, Kosten.lean:34. „Rechtsprechung: siehe den Abschnitt am Ende.“ Es gibt in beiden Dateien keinen solchen Abschnitt. Fix: Abschnitt mit dem Ergebnis der Suche ergänzen oder ehrlich „nicht abgefragt“.
8. **Klasse 3**, Fragen:23–30, Kopf beider Module. §§ 4, 8, 9 stehen im 2. Abschnitt (Vereinbarung); für Gesetzesverbände gilt § 8 nur nach § 14 („Soweit in den Materiengesetzen keine Regelungen … getroffen werden … sinngemäß“).
   Der Anwendungsbereich (auch § 15 Abs 2 bis 4 zu Kosten) wird nirgends genannt, die Austrittsfrage sagt nicht „durch Vereinbarung“. Fix: ergänzen.
9. **Klasse 3**, Kosten.lean:74, Fragen:29–32. § 8 Abs 3: „Die Beiträge müssen mindestens kostendeckend sein“. Der Vergleich eines Beitrags mit den Gesamtkosten ergibt nur für das gesamte Beitragsaufkommen Sinn; diese Lesart steht nirgends, und die Frage stellt „den Beitrag“ den „Kosten der Anlage“ gegenüber.
   Fix: „Summe der Beiträge“ als Lesart nennen. Die Antwort beginnt zudem mit „Die 70 Euro sind nein“ statt „Nein … / Ja …“.
10. **Klasse 3**, Kosten.lean:21–22. Die Lesart zu § 8 Abs 2 („Antrag ist Voraussetzung“, ohne ihn `offen`, „weil … die Verwaltung nicht ausdrücklich ausgeschlossen wird“) ist unverständlich. Text: „über Antrag des Verbandsvorstandes“.
    Fix: klar sagen, dass der Text den Fall ohne Antrag nicht ausdrücklich regelt und das Modell deshalb nicht `nein` sagt.
11. **Klasse 3**, Organe.lean:42–44. „Die Frist des § 21a Abs 3 fällt nicht in die Zeit der COVID-19-Gesetze“ sagt das Gegenteil des Gemeinten (überschneidet sich die Frist, gibt es `none`); Quelle fehlt, und `## Lesarten` steht neben „Lesarten“ (Zeile 24). Fix: „Überschneidet sich die Frist …“ mit Fundstelle.
12. **Klasse 3**, Organe.lean:141–144. „am Stichtag der Ermittlung zu bestimmen“ steht nicht in § 13 Abs 3: „nach dem letzten vorausgegangenen Volkszählungsergebnis“. Der Stichtag der Funktion ist die Gesetzesfassung. Fix: Satz streichen.
13. **Klasse 3**, Organe.lean:167. `vorstandMitglieder` gibt bis 20 Vertreter die Zahl 4 zurück, obwohl der Text „mindestens vier“ sagt, darüber aber feste Zahlen; der Typ unterscheidet das nicht. Fix: Ergebnis mit „genau/mindestens“ oder Name/Prüffunktion.
14. **Klasse 4**, Kosten.lean:49–50, 60–61, 72–73. Dieselbe Stelle trägt `@key` und `@nicht-modelliert` (p8/abs1, abs2, abs3). Fix: satzgenaue Schlüssel.
15. **Klasse 4**, Kosten.lean:32. „ohne Stichtag“, aber `beitragZulaessigAm` hat einen (Zeile 84). Fix: Satz anpassen.

Ohne Fund: Tabellengrenzen des § 13 Abs 2, Schwellen 20/30 in § 18, Bedingungen des § 4 Abs 2 (und, kein `nein`), Grenzen in § 8 Abs 3, Monatsklemme in § 21a Abs 3, die übrigen Zitate.

## Blindantworten (nur Gesetzestext)

| Stelle | Antwort |
|---|---|
| § 13 Abs 2 | 2000→1, 2001→2, 5000→2, 5001→3, 50000→4, 50001→5; nur Verbände durch Gesetz |
| §§ 17, 18 | 20: Obmann + mind. 4; 21: + 6; 31: + 10; Entfall bei < 10 Gemeinden möglich, bei übertragenem Bereich zwingend; § 15 ohne Vorstand |
| § 21a Abs 3 | ab 30. 11. 2027: rechnerisch 29. 2. 2028; Berechnung nicht geregelt |
| § 8 Abs 3 | Kosten 10000: 9999 unzulässig, 20000 zulässig, 20001 unzulässig |
| §§ 3, 4, 9 | lit a und b je nach Aufgabe; Austritt: beide Bedingungen; Rest nach Beiträgen, soweit nichts anderes vereinbart |

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Kl. 1) § 13 nur für Verbände durch Gesetz | `vertreterZahlAm` bekommt `durchGesetz`; sonst `none`; Kopf, Docstring und Frage angepasst |
| 2 (Kl. 1) § 15 Abs 1 Standesamtsverbände ohne Vorstand | `vorstandVorgesehen` bekommt `sonderverband`; `nein`; Frage ergänzt |
| 3 (Kl. 1) § 9 Abs 2 „soweit nichts anderes vereinbart“ | `anteilAmVermoegen` bekommt `andersVereinbart`; bei `true` `none`; Test ergänzt |
| 4 (Kl. 1) § 3 Abs 1 lit a und b zugleich | `verordnungErteilbar` mit zwei Bool (`hoheitlich`, `privatrechtlich`); beide Bedingungen; gemischter Test |
| 5 (Kl. 2) Summensatz nur an drei Werten | Satz umbenannt in `anteile_beispiel`, als **Beispiel** bezeichnet |
| 6 (Kl. 3) Zitat § 18 Abs 1 | wörtlich: „Der Verbandsvorstand besteht aus dem Obmann und mindestens vier Mitgliedern.“ |
| 7 (Kl. 3) „siehe den Abschnitt am Ende“ | Rechtsprechung im Kopf ehrlich: Titelsuche ohne Treffer, Normabfragen offen |
| 8 (Kl. 3) Anwendungsbereich §§ 4, 8, 9, 13 | im Kopf beider Module genannt (Vereinbarung; § 14 für Gesetzesverbände); Frage zum Austritt nennt „durch Vereinbarung“ |
| 9 (Kl. 3) Beitrag gegen Gesamtkosten | Lesart im Kopf und Docstring (Summe aller Beiträge); Frage umformuliert, Antwort beginnt mit Nein/Ja |
| 10 (Kl. 3) Lesart § 8 Abs 2 | umformuliert: der Text regelt den Fall ohne Antrag nicht ausdrücklich, daher `offen` und nicht `nein` |
| 11 (Kl. 3) COVID-Satz und doppelte Lesarten-Überschrift | Satz neu, eine Lesarten-Liste im Kopf |
| 12 (Kl. 3) Stichtag der Ermittlung | Satz gestrichen |
| 13 (Kl. 3) `vorstandMitglieder` als Mindestzahl | umbenannt in `vorstandMindestMitglieder`; Docstring sagt Untergrenze bis 20, genau darüber |
| 14 (Kl. 4) Key und nicht-modelliert auf derselben Stelle | satzgenaue Schlüssel (`p8/abs1/satz2` usw.) |
| 15 (Kl. 4) „ohne Stichtag“ | Satz zu `beitragZulaessigAm` (Stichtag 1. 11. 1997) angepasst |

Nach den Korrekturen: `lake build` der drei Module mit `--wfail` grün, `gate.sh quick` grün (nur Hinweise auf Satzebene).
Die Blindantworten der Prüferin stimmen mit dem Modell überein (§ 13 Tabelle, § 18 Größen, § 21a 29. 2. 2028, § 8 Abs 3 9999/20000/20001).
