# Review vor dem PR: HEG Ausbau (§§ 1, 2, 11 bis 43a, 31. 12. 2026)

Geprüft: `HEG/Dienstbeschaedigung.lean`, `HEG/Ueberleitung.lean`, `Fragen/Heeresentschaedigung.lean` und der geänderte Kopf von
`HEG/Entschaedigung.lean` gegen den Gesamttext. Keine Builds, keine RIS-Abfragen; Dokumentnummern nicht nachgeprüft.

Ablauf: Zuerst nur Gesetzestext, Fragen und Signaturen, mit eigenen Antworten zu Fragen und Grenztagen; dann das Modell; erst danach
das frühere Review. Die eigenen Antworten stimmen mit den sechs Antworten im Kern überein (Vorbehalt bei der Waisenfrage, Fund 3).
Ohne Befund: 30. 6./1. 7. 2016; § 14 mit Jahreswechsel; § 16 (31. 7./1. 8.); § 18 Abs 3 (30. 6./1. 7. 1966); 70 und 90 vH; sechs
Monate und gleich dem Richtsatz; die Altersgrenze des § 22 über `Grundlagen.Vollendung` (Vortag ja, Geburtstag `offen`, danach
ausgeschlossen); umbenannte Sätze (Modultabelle nennt vorhandene Namen, keine doppelten Satznamen); Zitate der neuen Köpfe.

## Klasse 1: falsches Ergebnis

1. **`Ueberleitung.einkommensleistungEinstellen`, Erhöhungsbetrag.** `einkommensleistungEinstellen false 60 60 .erhoehungsbetrag = .nein`,
   obwohl der Betrag nach § 25 Abs 2 einzustellen ist, wenn das Einkommen sechs Monate über dem Richtsatz lag. Das `nein` aus
   `erhoehungVerlangtEinstellung` heißt nur „§ 26 Abs 2 verlangt nichts“; die neue Funktion macht daraus die Antwort für alle
   Gründe. Behebung: in diesem Zweig `.nein` auf `.offen` abbilden (`.ja` bleibt), Beispiel `false 60 60` ergänzen, Docstring anpassen.

## Klasse 2: falsche Behauptung

2. **Kopf von `Entschaedigung.lean`, „Nicht modelliert“.** §§ 4 bis 6, 8 und 9 heißen „Verfahrensregeln ohne Rechenregel“.
   § 8 Abs 1 ist eine Steuerbefreiung, § 9 eine Kollisionsregel („gebühren nur die Leistungen nach dem Heeresentschädigungsgesetz“):
   beides sind Rechtsfolgen. § 7 (Ausweis) fehlt in beiden Köpfen ganz. Behebung: §§ 7, 8, 9 als Rechtsfolgen nennen, „noch nicht
   modelliert“, und „Verfahrensregeln“ auf §§ 4 bis 6 beschränken.

## Klasse 3: überzogen oder unvollständig

3. **`Ueberleitung.waisenrenteStudium`: Anwendungsbereich des § 22.** § 22 steht im ‚Übergangsrecht‘ (Abschnitt II); Satz 2
   (Familienzuschlag) spricht für übergeleitete Ansprüche nach dem HVG. Die Funktion hat dafür keine Eingabe und gibt auch einer
   Waise nach einem Todesfall nach dem 1. 7. 2016 `ausgeschlossen` („jedenfalls ausgeschlossen“). Die Frage
   `frage_heeresentschaedigung_waise_studium` („nach einem Todesfall beim Bundesheer“) legt das nahe. Der Wortlaut ist nicht
   eingeschränkt, es ist also eine offene Lesart, die weder genannt noch `offen` ist. Behebung: Eingabe `uebergeleitet`
   (sonst `offen`), Frage auf eine aus dem HVG übergeleitete Waisenrente stellen, Lesart in den Kopf.
4. **„Nicht modelliert“ in `Ueberleitung.lean`:** „keine eigene Rechenregel“ deckt auch Regeln mit Rechtsfolge: § 12 Abs 1 (zwei
   Sonderzahlungen), § 17 (Neufeststellung nur bei wesentlicher Änderung), § 20 (Rentenerhöhung zurücknehmen), § 21
   (Bemessungsgrundlage), § 34 (keine Neubeurteilung), § 43 Abs 1 (Vorschuss, spätestens 1. 7. 2016). Behebung: diese als
   „Rechtsfolgen, noch nicht modelliert“ nennen. § 22 Satz 2 (Kinder mit Familienzuschlag) ist weder modelliert noch genannt.

## Klasse 4: Unschärfen

5. § 39 „nach dem 1. Juli 2016“: Die Lesart (1. 7. mitgerechnet) ist genannt, aber kein Beispiel zeigt den 1. 7. 2016.
6. § 22: Die Lesart „vor dem 18. Geburtstag `offen`“ steht nur im Docstring, nicht unter „Lesarten“. Bei Geburt am 29. 2. sind
   28. 2. und 1. 3. des 27. Jahres nicht als Beispiel geprüft.
7. `anmeldung_gemeindeamt` (Modultabelle) entfaltet nur `anmeldungWirksam`; `fahrgemeinschaft_gleich` ist `rfl`. Beides im
   Docstring so ausweisen oder in der Tabelle einen anderen Satz nennen.
8. Beide neuen Module haben keinen Abschnitt `## Befunde`.
9. `erfasst .frauImAusbildungsdienst` gibt für Z 9 `ja`, obwohl der Weg Wehrdienst als Zeitsoldat voraussetzt.
10. `ausschluesse_abs7`, Docstring: „keine Ruhen“ statt „kein Ruhen“. § 2 Abs 4 Satz 1 (Belehrung) fehlt unter „Nicht modelliert“.
11. Für das Bündel: `AustrianLawLean.lean`, `site/module.md` und `stand/` führen die neuen Module noch nicht (Übergabe einpflegen,
    `tools/module_erzeugen.py`).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `einkommensleistungEinstellen` gibt beim Erhöhungsbetrag nur `ja` weiter, sonst `offen`; Beispiel ergänzt. |
| 2 | „Nicht modelliert“ in `HEG/Entschaedigung.lean`: §§ 7 bis 9 als noch nicht modellierte Rechtsfolgen. |
| 3 | `waisenrenteStudium` hat die Eingabe `uebergeleitet` (sonst `offen`); Frage auf übergeleitete Waisenrenten gefasst. |
| 4 | „Nicht modelliert“ in `HEG/Ueberleitung.lean` trennt Verfahren von noch nicht modellierten Rechtsfolgen, nennt § 22 Satz 2. |
| 5 und weitere der Klasse 4 | Module sind eingetragen (Importe, Modultabelle, Stand); sonst nicht geändert. |
