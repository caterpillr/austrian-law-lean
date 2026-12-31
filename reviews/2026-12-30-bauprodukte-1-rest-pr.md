# Semantische Gegenprüfung: Strafbestimmungen Bgld § 26, NÖ § 24, Stmk § 23 (Bauprodukte)

30. 12. 2026. Nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Abfragen an das RIS oder andere Webseiten.

## Nachrechnung vor dem Vergleich

Einschränkung: Nicht ganz blind. Beim Lesen der Fragentexte standen die Antworten in denselben Docstrings; die Lean-Bedingungen
waren zu diesem Zeitpunkt nicht gelesen.

Aus dem Gesetzestext: F1 2 500 bis 50 000 Euro; F2 kein Verfall bei Sicherung; F3 kein Mindestbetrag, Zufluss an das OIB; F4 keine
Verwaltungsübertretung; F5 bis 14 000 Euro; F6 siehe Fund 4. Erste Tage 26. 9. 2024, 29. 6. 2023, 15. 7. 2023 wie im Modell;
Ziffernlisten für Zufluss und Verfall und die Beträge stimmen. Die wörtlichen Gesetzeszitate der drei Strafmodule und des
gemeinsamen Moduls stimmen. Abweichung beim Fallbau: gerichtlich strafbare Tat im Burgenland und in der Steiermark (Fund 1).

## Funde

**1 (Klasse 1) `BgldBauprodG.Strafen.ergebnis`, `StmkBauprodG.Strafen.ergebnis`: gerichtliche Subsidiarität fehlt.**
Beide geben für eine Tat, die zugleich gerichtlich strafbar ist, `.rahmen` aus. § 22 Abs 1 VStG (`NOR40147707`): „Soweit die
Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den
Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ (Wortlaut wie in `TRDG/Strafen.lean`,
das die Regel modelliert.) §§ 26 und 23 bestimmen nichts anderes. Gegenbeispiel: betrügerischer Verkauf mit gefälschter
CE-Kennzeichnung, Z 6 bzw. Z 3, am 1. 3. 2026. Falsch ist auch die Darstellung in `Gemeinsam` („gerichtliche Subsidiarität nur
in NÖ“). Vorschlag: Eingabe `gerichtlich` wie in NÖ, Ergebnis `.gerichtlichStrafbar` (Doc-Kommentar dort ohne „nur NÖ“),
Kopftexte, Fragen und das Prüfblatt (VStG § 22 Abs 1) nachziehen.

**2 (Klasse 2) `NOeBauprodG.Strafen`: Ziffer 26a, Text und Code widersprechen sich.**
Docstring von `verfallFaehig`: „Die Ziffer 26a nicht.“ Die Funktion gibt für `.z26a` `true`. Docstring von
`noebauprodg_verfall_nur_faehige`: „Die Ziffer 26a hat keinen Verfall, auch bei offener Sicherung; Abs 6 nennt sie nicht.“ Der
Satz beweist `verfall .z26a .nein = .ja`. Kopf und Befunde sagen das Gegenteil der Docstrings (26a zählt als Lesart). Vorschlag:
beide Docstrings auf die Lesart umschreiben. Die Lesart selbst ist vertretbar, aber offen (Abs 6: „25 bis 29“, 26a steht
dazwischen); nach den Modellierungsregeln wäre `.offen` für 26a die vorsichtigere Antwort.

**3 (Klasse 2) Abschnitte `## Rechtsprechung` aller drei Module.** „Rechtsprechung zu § … ist noch nicht abgefragt (RIS-WANT,
Reader)“ ist laut dem Prüfblatt überholt: Die Abfragen zu allen drei Bestimmungen liefen und fanden keinen Rechtssatz zur
Strafnorm. Vorschlag: Ergebnis der Suche nennen, die internen Wörter „RIS-WANT, Reader“ streichen. Auch den Satz zum Treffer
„BauO NÖ 1996“ gegen das Suchprotokoll prüfen (dort als nicht ausgeführt vermerkt).

**4 (Klasse 3) Tatzeit = Tatbeginn (`ergebnis`, Frage `frage_stmk_vor_2023`).** Bgld und Stmk erklären die Übertretungen zu
Dauerdelikten. Eine 2023 begonnene und 2026 noch andauernde Tat ergibt `nichtGeregelt`, obwohl sie unter der geltenden Norm
weiterläuft. Nach allgemeiner Lehre zum Dauerdelikt kommt es auf das Ende der Tat an (hier nicht an Rechtsprechung geprüft).
Kein falsches Ergebnis, aber unnötig stumm. Vorschlag: Eingabe als letzter Tag der Tat, oder Lesart mit Gegenlesart nennen.

**5 (Klasse 3) Prüfblatt, „ohne Wirkung“ (nachgelesen: Bgld § 16a, Bgld § 16c, NÖ § 5).** § 16a Abs 2: Der Abschnitt gilt „nur
für Wirtschaftsakteure … mit Sitz im Burgenland“; § 16c bestimmt, was Ökodesign-Anforderungen sind. Beides gehört zum
Tatbestand der Z 11 ff, also „ändert ein Ergebnis: Eingabe“; die Sitzbeschränkung im Kopf nennen. NÖ § 5 beschränkt §§ 6 ff auf
Serienprodukte (Z 11, Z 12), ebenso „Eingabe“. Die Rechenergebnisse ändern sich nicht, da der Tatbestand Eingabe ist.

**6 (Klasse 4) Kleinigkeiten.**
- Bgld § 26 Abs 1 Z 15 verweist auf „§ 16 Abs. 5“; § 16 hat im Text nur zwei Absätze, gemeint ist offenbar § 16d Abs 5.
  Mutmaßlicher Fehler im Gesetzestext, im Modul nicht erwähnt.
- `NOeBauprodG.Strafen`: „bis zu 50.000 Euro“ steht dreimal in „…“, der Wortlaut ist „bis zu € 50.000,–“.
- `BgldBauprodG.Strafen`: „drei Änderungen“; gemeint sind drei ältere Fassungen.
- `bgld_dauerdelikt_zustand`: „ohne Eingabe `ja` kein Dauerdelikt“; bei `.offen` ist es offen, nicht „kein“.
- Befund in `site/beitraege/befunde/APneu.md`: „gibt das Modell nichts aus“ gilt nur für `ergebnis`, nicht für `verfall`,
  `zufluss`, `dauerdelikt`.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | behoben: Eingabe `gerichtlich` (Wertung) in allen drei `ergebnis`, Ausgänge `gerichtlichStrafbar` und `offen`; Kopftexte, Fragen und Sätze nachgezogen |
| 2 | behoben: Docstrings auf die Lesart umgeschrieben; `verfall` antwortet für 26a ohne Sicherung jetzt `offen` |
| 3 | behoben: Abschnitte Rechtsprechung nennen das Ergebnis der Abfragen |
| 4 | behoben (Endkontrolle): Eingabe ist jetzt der maßgebliche Tag `tatzeit`, beim Dauerdelikt der letzte Tag der Tat (VwGH 96/05/0107); Kopftexte und die Frage zur Steiermark nachgezogen |
| 5 | Prüfblatt berichtigt (§ 16a, § 16c, NÖ § 5: Eingabe) |
| 6 | Zitatzeichen, ‚drei ältere Fassungen‘, Docstring zum Dauerdelikt und Befundzeile berichtigt; der Verweis in Bgld § 26 Abs 1 Z 15 steht als offene Frage im PR-Text |
