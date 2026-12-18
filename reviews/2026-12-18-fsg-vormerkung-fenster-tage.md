Gemini nicht verfügbar; Review durch Claude-Subagent.

# Review: FSG Vormerksystem, Fenster in Tagen (§ 30a Abs 4 FSG)

Geprüft: `AustrianLawLean/FSG/VormerksystemFenster.lean`, `AustrianLawLean/Fragen/VormerkungenTage.lean`, gegen `FSG/Vormerksystem.lean` (`dritteImFenster`), `Grundlagen/Datum.lean` (`le`, `lt`, `plusMonate`, `plusJahre`) und den RIS-Text von § 30a FSG (`NOR40277414`, aus dem Zwischenspeicher, kein Netz). Lean wurde nicht gebaut; Beweise nur gelesen, Beispiele von Hand nachgerechnet.

## Gesamteindruck

Keine verdrehte Ungleichung und kein sachlicher Widerspruch gefunden (Klasse 1 und 2 leer). Der Wortlaut des Zitats in „…“ stimmt mit dem Normtext überein (Abs 4 Satz 1 und 2; „gilt ab dem Zeitpunkt der Deliktsetzung“ ist Abs 1 Satz 4). Die Richtungen in `binnen`, `monatsmodell` und `z14W` stimmen mit Text und Prosa überein.

## Nachgerechnet

* `plusJahre a n = plusMonate a (12 n)`: Monat `(m-1+12n) % 12 + 1 = m`, Jahr `+ n`, Tag `min tag (tageImMonat)`. Daher `mindex (plusJahre a n) = mindex a + 12 n` für gültige `a` (`mindex_plusJahre`) richtig.
* 15. 1. 2025, zwei Jahre: Jahrestag 15. 1. 2027. 14. 1. `ja`, 15. 1. `offen`, 16. 1. `nein`. Passt zu Beispiel und `frage_zweites_delikt_randtag`.
* 29. 2. 2024, zwei Jahre: `gm = 1 + 24 = 25`, Jahr 2026, Monat 2, Tag `min 29 28 = 28`, also 28. 2. 2026; Beispiel `offen` stimmt. 1. 3. 2026 wäre `nein`.
* `monatsmodell_zu_grosszuegig`: 15. 1. 2025 und 20. 1. 2027, `mindex`-Abstand genau 24; Jahrestag 15. 1. 2027 liegt vor dem 20. 1., also `nein`; `monatsmodell` `true`. Richtig.
* `monatsmodell_randtag_offen`: 15. 1. 2027 `offen`, 10. 1. 2027 `ja`, beide Male Abstand 24, Monatsmodell `true`. Richtig.
* 23 Monate (15. 1. 2025, 20. 12. 2026) `ja`; 25 Monate (15. 1. 2025, 2. 2. 2027) `nein`, Monatsmodell `false`. Richtig.
* `z14W` 15. 1. 2025, 1. 2. 2025, 20. 1. 2028: `binnenW 3` ist `nein` (dritter Jahrestag 15. 1. 2028), `dritteImFenster` mit Indizes 0, 1 und 36 wahr (`p.2 ≤ p.1 + 24`, `t ≤ p.1 + 36`). Richtig. 10. 1. 2028 `ja`, 15. 1. 2028 `offen`: richtig. Zweites Delikt 1. 2. 2027 liegt nach dem 15. 1. 2027: `nein`; 1. 6. 2026 `ja`; drittes vor zweitem `nein`: richtig.
* Beweisskizzen gelesen: `binnenW_offen_gdw` (nur `lt`/`le`, daher für beliebige Werte), `binnenW_monatsabstand`, `binnen_monatsabstand` und `z14W_nicht_nein_dann_monatsmodell` (Hypothesen gültig und `le a b` werden gebraucht und sind im Kopf genannt). Die Umkehrung `monatsmodell_nein_dann_z14W_nein` folgt korrekt.

## Funde

### Klasse 1 (verdrehte Ungleichungen / Rundung)

Keine.

### Klasse 2 (sachliche Widersprüche)

Keine.

### Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

**3.1 Klemmregel und Nicht-Verschiebung sind fest verdrahtet, ohne Beispiel für den Unterschied** (`FSG/VormerksystemFenster.lean`, Kopf „Zählweise“, `binnen`, `binnenW`, `binnenW_offen_gdw`). Der Kopf nennt beides als Lesart (Klemmregel, keine Verschiebung bei Wochenende oder Feiertag), aber `binnen` kennt nur diese Lesart. Nach AGENTS.md (offene Lesarten, Fristen: Rahmen, Beginn, Richtung) ist eine fest verdrahtete Lesart nur zulässig, wenn ein Satz den Unterschied an einem Beispiel zeigt. Gegenbeispiel: Erstes Delikt 29. 2. 2024. Das Modell sagt 28. 2. 2026 `offen` und 1. 3. 2026 `nein`. Wer den Jahrestag nicht klemmt, sondern auf den 1. 3. rollt, hat den 28. 2. als `ja` und den 1. 3. als Randtag. Im Beispiel steht nur „auch das ist offen“, und `binnenW_offen_gdw` nennt die Klemmregel „eingeschlossen“, ohne Vorbehalt. Entsprechend ist bei einem Jahrestag auf einem Samstag oder Feiertag die Verschiebung (in AGENTS.md für Rückwärts-, Höchst- und Verjährungsfristen als offene Lesart verlangt) weder modelliert noch durch ein Beispiel gezeigt. Vorschlag: im Beispiel den Unterschied beziffern (1. 3. 2026 ist bei Klemmregel `nein`, bei Rollung Randtag; Jahrestag 15. 1. 2028, ein Samstag, mit Verschiebung bis Montag 17. 1. 2028 wäre das Ende später) oder die Zählweise als Eingabe führen.

**3.2 „das Monatsmodell bejaht immer“ ohne Satz** (`monatsmodell_randtag_offen`, Docstring). Der Docstring sagt „bei 24 Monaten Abstand ... das Monatsmodell bejaht immer“. Bewiesen sind nur zwei Zahlenbeispiele (15. 1. 2027 und 10. 1. 2027). Allgemein folgt es aus `monatsmodell` (Abstand genau `12 n` und `mindex a ≤ mindex b`), ist aber nicht als Satz bewiesen. Entweder „in beiden Beispielen“ schreiben oder den Allsatz beweisen. Ebenso im Kopf: „genau bei 24 Monaten Abstand kann es falsch bejahen oder offen sein“ ist durch Einzelbeispiele belegt („kann“ ist damit gedeckt).

**3.3 „Keine Rechtsprechung dazu gefunden“ ohne Suche** (Kopf, Abschnitt „Lesarten“, Randtag; Abschnitt „Rechtsprechung“). Der Satz sagt zugleich „hier keine neue Abfrage“. Eine Aussage „nicht gefunden“ braucht nach AGENTS.md die genannte Suche; richtig wäre „Rechtsprechung dazu nicht abgefragt“ (oder die Abfrage nachholen).

### Klasse 4 (kleinere Unschärfen)

**4.1 Prüfdatum** (Kopf, erster Absatz: „RIS-Text geprüft am 18. Dezember 2026“). Der Zwischenspeicher `NOR40277414.txt` trägt „geltende Fassung am 4. Dezember 2026“ (Stand der Norm 1. 9. 2026, Dokument 24. 4. 2026). Das Datum der Prüfung ist das der Abfrage; 18. Dezember passt nicht zum gespeicherten Text. Datum angleichen oder neu abrufen.

**4.2 „fälschlich“** (`Fragen/VormerkungenTage.lean`, Antwort zu `frage_vierundzwanzig_monate` und `frage_drittes_delikt_tagesgenau`). „Fälschlich Ja“ heißt nur, dass das Monatsraster vom Kalendermodell abweicht; das Kalendermodell selbst hat den Randtag als Lesart. Bei 20. 1. 2027 ist es in beiden Lesarten `nein`, also dort zutreffend; „im Kalendermodell“ ergänzen.

**4.3 Kopf ohne `## Befunde`** (`FSG/VormerksystemFenster.lean`). Es gibt „Was bewiesen ist“, aber keinen Abschnitt `## Befunde`. Für eine Vertiefung vertretbar; die Überschrift sollte aber so heißen oder die Abweichung im Kopf genannt werden.

**4.4 Fehlende Randbeispiele.** (a) `binnenW` mit zweitem Delikt vor dem ersten (`le a b` falsch, `nein`) hat kein Beispiel (nur `z14W` mit drittem vor zweitem). (b) Für `n = 3` und `binnenW` gibt es nur den Z 14-Beispielsatz, keinen Fall für das Dreijahresfenster mit 29. 2. als erstem Delikt (3. Jahrestag 28. 2. 2027, ebenfalls geklemmt). (c) Zwei Delikte am selben Tag (`b = c` bei `z14W`) werden wie ein dritter Eintrag gezählt; § 30a Abs 3 (Tateinheit) steht nur über „Alles, was `FSG.Vormerksystem` ‚Nicht modelliert‘ nennt“. Ein ausdrücklicher Satz dazu in „Nicht modelliert“ wäre klarer.

**4.5 Beginn des Zeitraums ohne Unterschiedsbeispiel** (Kopf, „Beginn des Zeitraums“). Der Beginn beim ersten Delikt ist als Lesart genannt (richtig, Abs 4 sagt es nicht ausdrücklich), aber kein Satz zeigt, was eine andere Lesart ändern würde. Ein Hinweis auf `dritteImFenster` genügt, da dieselbe Lesart dort schon steht.

## Hausstil

Zitate in „…“ stimmen wörtlich (Abs 4 Satz 1 und 2; Fragmente „innerhalb von zwei Jahren“, „drei Jahre“, „gilt ab dem Zeitpunkt der Deliktsetzung“). Die Selbstzitate aus `FSG.VormerksystemAllaussagen` stehen korrekt in ‚…‘ und stimmen sinngemäß (der Text dort: „bei genau 24 oder 36 Monaten ist das tagesgenau offen“). „Nicht modelliert“ ist vollständig für die hier gewählten Gegenstände (Abs 4 Satz 3 und 4, §§ 25 Abs 3 und 30b in Tagen, Zeitpunkt im Tagesverlauf).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | `klemmung_unterschied` zeigt, dass die Wahl der Klemmregel das Ergebnis ändert; Verschiebung auf Werktage bleibt im Kopf als nicht modellierte Lesart genannt |
| 3.2 | Docstring auf „in beiden Beispielen“ umgestellt |
| 3.3 | „nicht abgefragt“ statt „nicht gefunden“ |; nach der Abfrage (18. 12. 2026) steht im Kopf nun das Ergebnis: kein Rechtssatz zu § 30a Abs 4
| 4.1 | Datum ist das der RIS-Abfrage; unverändert |
| 4.2 | „im Kalender Nein“ statt „fälschlich“ |
| 4.3 | Abschnitt `## Befunde` mit Verweis |
| 4.4 | Beispiele zweites Delikt vor erstem, dritter Jahrestag 29. 2.; Tateinheit in „Nicht modelliert“ |
| 4.5 | Verweis auf `dritteImFenster` im Kopf genügt, unverändert |
