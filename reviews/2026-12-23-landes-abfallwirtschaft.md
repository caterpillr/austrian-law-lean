# Review: Landes-Abfallwirtschaft (Oö, Stmk, Tirol), semantische Gegenprüfung, 23. 12. 2026
Gelesen: Oö §§ 5, 23, 25, 28, 29; Stmk §§ 18, 22, 22a; Tirol §§ 3, 20, 22 (lokale RIS-Texte); eigene Lösung vor den Modulen; alle sieben Dateien. Kein Lake-Lauf, kein RIS. Pfade unter `AustrianLawLean/`.

1. **K1** `Fragen/LandesAbfall.lean:49`. Text (Tir § 3 Abs 3): „den Bescheid nach Abs. 2 samt einer Kopie des Aktes unverzüglich an die Landesregierung zu übermitteln“, Abänderung „innerhalb von acht Wochen nach Einlangen“, „Unbeschadet des § 68“. Lean: „Wir haben am 3. März einen Feststellungsbescheid erhalten“, am 29. 4. „Nein“. Die Frist läuft ab Einlangen bei der Landesregierung, nicht ab Erhalt durch die Partei, und gilt für Bescheide nach Abs 2. Antwort nennt weder § 68 AVG noch die Gründe lit a/b. Auch `TirAWG/Feststellung.lean:29,48` sagt nicht, bei wem der Bescheid einlangt.
2. **K1** `OoeAWG/Anzeige.lean:94`, `Fragen/LandesAbfall.lean:25`. Text (§ 23 Abs 6): „Wird ein Bescheid gemäß Abs. 5 erlassen, darf mit der Beseitigung erst nach Zustellung dieses Bescheids begonnen werden.“ `beginnDarf` kennt keinen solchen Bescheid und gibt nach Fristende `.ja`; die Frage antwortet „Ja“, obwohl ein Auflagenbescheid offen sein kann (auch eine am 17. 3. versandte, noch nicht zugegangene Untersagung sollte die Antwort nennen).
3. **K1** `StmkAWG/Strafen.lean:62,88`. Text (§ 18 Abs 1): Subsidiarität nur bei Gerichtsdelikt oder „mit strengerer Strafe bedroht“. Lean: auch eine nicht erfasste Tat (`erfasst = false`) ergibt `.verdraengt`, laut Konstruktor „Verdrängung durch eine strengere Bestimmung“. Es braucht einen eigenen Ausgang (nicht erfasst).
4. **K2** `OoeAWG/Anzeige.lean:122` (und :32). Text: Erlöschen „fünf Jahre nach Ablauf der vierzehntägigen Frist“. `wirksamkeitEnde` rechnet immer ab dem unverschobenen 14. Tag, obwohl das Modul das Fristende am freien Tag als offen führt (Einlangen 14. 3. 2026: 28. 3. oder 30. 3. 2031). Der Befund „Der Satz gilt für Anzeigen, deren Frist 2026 bis 2031 endet“ ist unbelegt: `wirksamkeit_grenze` beweist nur den 3. 3. 2026.
5. **K2** `OoeAWG/Anzeige.lean:38`. „Nicht modelliert … Auflagen nach Abs 5 (außer dem Satz, dass die Wirksamkeit nach fünf Jahren erlischt)“: Dieser Satz (Abs 5: „nach Ablauf von fünf Jahren nach Eintritt der Rechtskraft“) ist nicht modelliert. Abs 7 (nachträgliche Untersagung) und Abs 8 (Mengenschwelle, keine Anzeige) fehlen in der Liste; `beginnDarf`/„Ohne Untersagung darf begonnen werden“ nennt Abs 7 nicht.
6. **K2** `OoeAWG/Anzeige.lean:93-102`. Text Abs 6: Mitteilung „vor Ablauf der genannten Frist schriftlich“; „Äußert sich … innerhalb der … Frist nicht“. `untersagt : Bool` ohne Datum (verspätete Untersagung sperrt ebenfalls, Docstring sagt „(rechtzeitige)“); „schriftlich“ fehlt. Dass vor Fristende ohne Mitteilung `.offen` statt „nein“ gilt, ist eine Lesart (Satz 2 spricht für „nein“) und nicht als solche genannt.
7. **K2** `OoeAWG/Anzeige.lean:34`. Text Abs 4: „nachweisbar versendet“. Das Merkmal „nachweisbar“ fehlt. Annahme (3) („ob der Versand am letzten Tag früh genug ist … als Eingabe“) passt zu keiner Eingabe.
8. **K2** `OoeAWG/Anzeige.lean:88`, `:25`, `TirAWG/Feststellung.lean:61`. „Anzeigen, deren Einlangen davor liegt, `none`, nie den heutigen Wert“: `stichtag` und `einlangen` sind unabhängig; Stichtag 2026 mit Einlangen 2010 liefert einen Wert. `beginnDarf` und `wirksamkeitEnde` haben gar keine Fassungsgrenze.
9. **K2** `TirAWG/Feststellung.lean:52`. Text: der Bescheid kann innerhalb der Frist „abgeändert oder aufgehoben werden“. Das Modell prüft den Tag `versand`; dass Versenden genügt (statt Erlassung/Zustellung), steht so nur für Oö § 23 Abs 4 im Gesetz und ist hier eine unbenannte Lesart.
10. **K2** `OoeAWG/Strafen.lean:32`. „Tatzeit, § 32 VStG“: Die Regel zum Recht der Tatzeit steht in § 1 Abs 2 VStG (samt Günstigkeitsvergleich, den die Lesart weglässt); § 32 VStG betrifft Beschuldigte und Verfolgungshandlung. (VStG nicht in den drei Texten; nach den Verweisen im Repo und Kenntnis.)
11. **K2** `OoeAWG/Anzeige.lean:29`. „Lesart nach § 32 Abs 2 AVG-Muster“ für eine Tagesfrist: Abs 2 regelt Wochen, Monate, Jahre; Tagesfristen regelt Abs 1. (AVG-Text hier nicht lokal geprüft.)
12. **K2** `TirAWG/Strafen.lean:35`. Abs 7 sei „Verpflichtung zur Auskunft oder Schadenersatz“. Text: Auftrag, „den durch die strafbare Handlung herbeigeführten Zustand so weit wie möglich zu beseitigen“, unabhängig von Strafe und Schadenersatz. Falsche Inhaltsangabe.
13. **K2** `TirAWG/Strafen.lean:11,35`. Text Abs 2 lit e: „sofern die Tat nicht den Tatbestand einer anderen Verwaltungsübertretung erfüllt“. Diese Ausnahme fehlt (Zitat mit „[…]“, weder Eingabe noch „Nicht modelliert“).
14. **K2** `OoeAWG/Sammlung.lean:36`. „Sammelstellen (§ 5 Abs 4 und 5)“: Abs 5 regelt die haushaltsähnlichen Gewerbeabfälle mit eigenen Abständen (vier bzw. sechs Wochen); diese fehlen in Modell und Liste. Abs 6 ist eine Pflicht, keine „Befugnis“.
15. **K2** Köpfe aller sechs Module (`Anzeige:21`, `Sammlung:19`, `OoeAWG/Strafen:19`, `StmkAWG/Strafen:17`, `Feststellung:19`, `TirAWG/Strafen:18`). „Die Modelle dieser Datei sind Gesetzeswortlaut“: Sie enthalten Lesarten (Verschiebung, Tagesbeginn, Klemmregel, Versuchsrahmen, `versand`). Richtig wäre: ohne Rechtsprechung, mit den genannten Lesarten.
16. **K3** `Fragen/LandesAbfall.lean:37`. „Eine Gemeinde in der Steiermark verhängt … eine Geldstrafe“: Strafbehörde ist die Bezirksverwaltungsbehörde; der Gemeinde fließt das Geld nur zu (§ 18 Abs 2). Frage :55 „Abfälle entgegen § 20 Abs 1 zu verbringen“: lit a trifft nur Abfallsammler mit andienungspflichtigen Abfällen.
17. **K3** `StmkAWG/Strafen.lean:25,30,34`. Befund nennt sechs Wochen Ersatzfreiheitsstrafe, keine genannte Definition enthält sie; „Strengere Strafe“ steht in „…“, ist aber nicht Wortlaut („strengerer Strafe“); „(Z 7 ausgenommen)“ ist verdreht (Gebührenbescheide sind von Z 7 ausgenommen).
18. **K3** Unklare Sätze: `OoeAWG/Anzeige.lean:29` („am 15. nicht mehr, wenn der Bescheid nicht schon früher versandt wurde“), `OoeAWG/Strafen.lean:36` („Hinweise im Gesetz über Verwaltungsübertretungen“), `Feststellung.lean:32` Annahme (3). `Strafen.lean:23` nennt für Abs 2 nicht alle Novellen. Der Befund zum freien Tag in `Feststellung.lean:29` hat keinen Beispielsatz.

Ohne Befund: Strafbeträge und Absatzzuordnung; 28/42 und 14/28 Tage; 3. 3. 2026 + 14 = 17. 3. (18. 3. zu spät); acht Wochen bis 28. 4.; Stichtage laut RIS-Cache; die „…“-Zitate aus den Gesetzen wörtlich (maschinell). Nicht prüfbar: Trefferzahlen der Rechtsprechungsabfrage.

**Gesamturteil:** Zahlen und Zitate stimmen. Vor dem PR sind 1 bis 3 zu beheben, dazu 4 bis 15 (Ausnahmen, Lesarten, falsche Angaben in Köpfen).

## Erledigung

| Fund | Erledigung |
|---|---|
| K1 Tirol Fragen (Bescheid bei wem einlangt) | Frage umformuliert: Übermittlung durch die Bezirksverwaltungsbehörde, Einlangen bei der Landesregierung; Feststellung-Modul nennt das im Kopf (§ 3 Abs 3 Satz 1). |
| K1 Oö § 23 Abs 6 Auflagenbescheid | `beginnDarf` hat Parameter `auflagenBescheid` (offen); Frage nennt den Vorbehalt. |
| K1 Stmk nicht erfasst als `verdraengt` | Eigener Ausgang `nichtErfasst`; Satz `nicht_erfasst` angepasst. |
| K2 wirksamkeitEnde ohne Verschiebung, unbelegtes „2026 bis 2031“ | Befund schreibt das Ende vom unverschobenen 14. Tag und nur das Beispiel fest. |
| K2 Abs 5 Satz 2, Abs 7, Abs 8 | Im Abschnitt „Nicht modelliert“ genannt. |
| K2 `untersagt` ohne Zeitpunkt, Mitteilung ohne „schriftlich“ | Docstring: Eingabe, Zeitpunkt nicht geprüft. |
| K2 „nachweisbar“ | Annahme (0) benennt es als nicht geprüft. |
| K2 Stichtag unabhängig von Einlangen | `untersagungRechtzeitigAm` und `abaenderungRechtzeitigAm` gaten nur noch nach dem Einlangen. |
| K2 Versand oder Zugang (Tirol) | Annahme (5) im Feststellungsmodul. |
| K2 VStG und AVG-Verweise | Zitate in den Köpfen auf „Muster der Fristberechnung“ bzw. „§ 1 Abs 2 VStG, nicht gelesen“ umgestellt. |
| K2 Tirol Abs 7 falsch beschrieben, Abs 2 lit e Ausnahme | Nicht modelliert nennt Auftrag nach Abs 7 und die Ausnahme. |
| K2 Oö § 5 Abs 4 bis 7 | Nicht modelliert korrigiert (Abs 5 eigene Abstände, Abs 6 Pflicht, Abs 7 Vereinbarung). |
| K2 Köpfe „Gesetzeswortlaut“ | Alle sechs Köpfe: „enthalten die ausgewiesenen Lesarten“. |
| K3 Stmk „Gemeinde verhängt“, Ersatzfreiheitsstrafe in Definitionen | Frage: Bezirksverwaltungsbehörde; Ersatzfreiheitsstrafe ausdrücklich nicht modelliert. |
| K3 „Strengere Strafe“ in „…“ | Auf ‚…‘ geändert. |

Nicht erledigt: keine. Die Verweise auf VStG § 1 Abs 2 und AVG § 33 sind als ungelesen gekennzeichnet.
