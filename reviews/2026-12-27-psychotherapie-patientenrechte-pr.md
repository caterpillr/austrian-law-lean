# Semantische Gegenprüfung: PThG 2024, Einwilligung, Verschwiegenheit, Fragen (27. 12. 2026, zweiter Durchgang)

Gegenstand: `PsychThG/{Einwilligung,Entbindung,Pflichten}.lean`, `Fragen/PsychotherapiePatienten.lean`. Zuerst Gesetzestext, Fragen und
Signaturen (eigene Antworten notiert), dann Modell. Ohne Lean-Lauf und ohne RIS-Abfrage; Beispiele sind von Hand nachgerechnet.
Klassen nach `.agents/skills/semantische-pruefung/SKILL.md` (1 verdrehte Ungleichung oder Rundung, 2 Widerspruch Text und Modell,
3 überzogen oder Fälle und Ausnahmen fehlen, 4 kleinere Unschärfe). Klasse 1: kein Fund.

## Klasse 2

1. **`Entbindung.lean`, „Nicht modelliert“:** Dort steht, ob eine Tatsache ein Geheimnis ist, sei Wertung oder ungeregelt. § 4 Abs 1 Z 6
   PThG (`NOR40261775`) definiert ‚Geheimnisse‘ (bekannt nur der Patientin oder einem begrenzten Kreis, Interesse an der Geheimhaltung,
   dazu Tatsachen aus der Sphäre Dritter). § 4 Z 7 und 9 definieren ‚Hilfsperson‘ und ‚Patient:in‘. Das Prüfblatt führt § 4 als
   „no effect“; das trifft nicht zu. Vorschlag: Definition unter „Nicht modelliert“ nennen (Merkmale sind Wertungen), Prüfblatt
   berichtigen; im Docstring von `entbindung` als Grenze nennen, dass über Geheimnisse Dritter nichts entschieden ist.
2. **`Einwilligung.beiUnfaehig`, `ohne_aufklaerung_nie`, Befunde:** `gerichtDafuer` wirkt nur im Zweig `uneinig`. Kopf und Docstring
   sagen, ohne Aufklärung zähle nichts, „anders nur … wenn das Gericht entschieden oder die Einwilligung ersetzt hat“. Gegenbeispiel:
   `{ muster with alter := 9, faehig := .nein, gerichtDafuer := true }` gibt `some .nein`; ebenso `beiFaehig` bei `schwer = .ja` und
   eingewilligtem Kind. Vorschlag: entweder `gerichtDafuer` nur als Entscheidung bei Uneinigkeit beschreiben (Feld, Kopf, Docstring), oder
   es auch in den anderen Zweigen wie `gerichtErsetzt` behandeln, mit Beispiel.

## Klasse 3

3. **`Entbindung.entbindung` (`.vertretungVolljaehrig`), `frage_erwachsenenvertretung`:** § 45 Abs 3 Satz 2 verlangt „die Voraussetzungen des
   § 250 ABGB“. § 250 Abs 3 ABGB: In wichtigen Angelegenheiten der Personensorge hat ein Erwachsenenvertreter die Genehmigung des
   Gerichts einzuholen, sofern nicht Gefahr im Verzug ist. Das Feld `voraussetzungen250` zählt nur Abs 1 und 2 auf, Abs 3 ist als „nicht
   angewendet“ geführt, das Ergebnis ist trotzdem ein sicheres `ja`. Ob die Entbindung eine wichtige Angelegenheit ist, sagt kein Text.
   Vorschlag: Abs 3 (Genehmigung oder nicht nötig) in die Wertung `voraussetzungen250` aufnehmen und im Docstring und in der Antwort der
   Frage nennen; oder eigene Eingabe mit Voreinstellung `.offen`.
4. **`Entbindung.entbindung`, Volljährige mit offener Fähigkeit:** § 24 Abs 2 ABGB: „Dies wird im Zweifel bei Volljährigen vermutet.“ Das
   Modell wendet nur die Vermutung ab 14 an (`ABGB.KindEinwilligung.entscheidungsfaehigkeit`). `{ muster with faehig := .offen }` (40 Jahre)
   gibt `offen` statt `ja`; `.vertretungVolljaehrig` mit `.offen` gibt `offen` statt `nein`. Der Abschnitt „Annahmen“ nennt nur
   Minderjährige. Vorschlag: ab 18 `.offen` wie `.ja` behandeln (Zitat in den Kopf), Grenzbeispiele 17/18.
5. **`Einwilligung.aufnahmeDarfBleiben`, `@key …/p44/abs5/satz2`:** Satz 2 verlangt zuerst, die Patientin über das Löschungsrecht zu
   informieren. Diese Pflicht fehlt und steht nicht unter „Nicht modelliert“. Vorschlag: dort mit Grund führen (oder Bool-Funktion).
6. **`Einwilligung.preisUndRechnungGeschuldet`, `@key …/p40/abs6`:** § 40 Abs 6 Satz 2 (Rechnung im Sinn der RL 2011/24/EU „in jedem Fall“ nach
   objektiven, nichtdiskriminierenden Kriterien) fehlt und steht nicht unter „Nicht modelliert“. Vorschlag: nachtragen.
7. **`Entbindung.rechtsnachfolger_nur_zwei_gruende`:** Docstring „entbinden nur nach dem Tod und nur aus den zwei Gründen“; der Satz beweist nur
   den zweiten Teil (ohne beide Gründe `nein`), „nur nach dem Tod“ steht nur in einem Beispiel. Vorschlag: zweiten Satz
   `e.tot = false → entbindung e = .nein` ergänzen.
8. **`Einwilligung.beiFaehig`, Uneinigkeit:** Fähiges Kind, `schwer = .ja`, `uneinig = true`, eine aufgeklärte Person stimmt zu: `ja`. Bei
   fehlender Fähigkeit gibt dieselbe Lage außerhalb von § 181 `offen`, und die zitierten Materialien sehen bei widersprechenden
   Erklärungen keine Einwilligung. § 46 Abs 2 Satz 4 regelt nur noch nicht Entscheidungsfähige, § 173 Abs 2 sagt zur Uneinigkeit nichts.
   Vorschlag: `offen`, oder die Lesart im Docstring nennen und mit Beispiel zeigen.

## Klasse 4

9. `tod_aendert_nichts`, `geheimnis_nie`, `aufnahme_gdw`, `preis_gdw` entfalten nur die Definition und sind nicht als „ausgewiesen“
   gekennzeichnet (AGENTS.md, Abschnitt 3.2). `tod_aendert_nichts` darf bleiben (Abs 1 Satz 2: Tod unerheblich), mit Vermerk.
10. `Entbindung.Offenbarung`: kein Empfänger. `anzeige`, `mitteilungKJH` gelten „soweit“ und nur gegenüber Kriminalpolizei, Staatsanwaltschaft
    bzw. Träger; `{ musterOffen with anzeige := .ja }` gibt `ja` ohne diese Grenze. Vorschlag: in den Feld-Docstrings sagen, dass die
    Offenbarung die Anzeige bzw. Mitteilung selbst ist.

## Geprüft ohne Fund

31. 12. 2024 / 1. 1. 2025 (§ 67 Abs 1, `NOR40271125`); §§ 2, 59, 63, 64 (keine Änderung an den modellierten Pflichten); Alter 13/14 und
17/18 bei Minderjährigen; Gefahr in Verzug (`ja`, `offen`); Tod der Patientin; die drei Voraussetzungen des Abs 7; „unbedingt notwendig“
(Abs 8); § 173 Abs 2 bei fähigem Kind; §§ 253, 254 ABGB in `erwachsenReicht`; die vorherige schriftliche Einwilligung (§ 44 Abs 5); die
Fragen mit 15 und 9 Jahren sowie zur Aufnahme und zur Klage.

Prüfblatt, „no effect“ erneut geprüft: § 4 (trifft nicht zu, Befund 1), § 59 (trifft zu), § 64 (trifft zu). Die Erläuterungen
(ErläutRV 2503) lagen nicht vor; ihre Zitate sind hier nicht geprüft.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Definition des § 4 Abs 1 Z 6 (und Z 7, 9) unter „Nicht modelliert“ in `Entbindung.lean`, mit dem Satz, dass über Geheimnisse Dritter nichts entschieden ist; Prüfblatt berichtigt. |
| 2 | Behoben durch Beschreibung: `gerichtDafuer` ist die Entscheidung bei Uneinigkeit (§ 46 Abs 2 Satz 4); ein ersetzender Beschluss ist `gerichtErsetzt`. Feld, Docstring von `ohne_aufklaerung_nie` und Befund angepasst. |
| 3 | Behoben: `voraussetzungen250` umfasst § 250 Abs 3 ABGB (Genehmigung, außer bei Gefahr im Verzug); Antwort der Frage nennt das. |
| 4 | Behoben: `faehigkeit` wendet ab 18 die Vermutung des § 24 Abs 2 Satz 2 ABGB an; Beispiele an den Grenzen 17/18 und 13/14. |
| 5 | Informationspflicht über das Löschungsrecht unter „Nicht modelliert“ genannt. |
| 6 | § 40 Abs 6 Satz 2 unter „Nicht modelliert“ genannt. |
| 7 | Satz `rechtsnachfolger_nur_nach_tod` ergänzt, Docstring des anderen Satzes eingeschränkt. |
| 8 | Behoben: `beiFaehig` gibt bei Uneinigkeit und nötiger Zustimmung der Eltern `offen`; Beispiele ergänzt. |
| 9 | `tod_aendert_nichts`, `geheimnis_nie`, `aufnahme_gdw`, `preis_gdw` als ausgewiesen gekennzeichnet. |
| 10 | Feld-Docstrings sagen, dass die Offenbarung die Anzeige bzw. Mitteilung selbst ist, mit Empfänger. |

Die Korrekturen hat kein weiteres Review geprüft.
