# Review: Stillhaltefristen Bgld. und Stmk. Notifikationsgesetz (nur gelesen, nicht gebaut)

Dateien: B = BgldNotifG/Stillhaltefrist.lean, S = StmkNotifG/Stillhaltefrist.lean, F = Fragen/Notifikation.lean, P = PRUEFBLATT.md.
Ergebnis: 2 Funde Klasse 1, die vor dem Merge zu beheben sind; die Monatszahlen stimmen alle (3/4/4/6/12/18 bzw. 3/4/6/12/18/4).

## Klasse 1
1. B+S `vorzeitigesEnde`/`endenBereich`: vorzeitiges Ende ergibt `(v, v)`, ohne Untergrenze. Gesetz: nur „Die Fristen nach Abs. 2 Z 4 und 5 enden vorzeitig“ (Stmk: „Abs. 1 Z 2 lit. b und c“); die Dreimonatsfrist bleibt.
   Beispiel: Eingang 15.1.2027, `.kommissionAbsicht`, Verzicht 1.3.2027, Tag 2.3.2027: Modell `ja`, Gesetz nein bis 15.4.2027. Vorschlag: Ende nie vor der (verschobenen) Grundfrist; Beispiel und Satz dazu.
2. B+S `Ausloeser` (nur ein Grund): liegt neben Z 4 (Stmk lit b) auch eine ausführliche Stellungnahme vor, läuft nach dem Verzicht die 6- (bzw. 4-)Monatsfrist weiter (B Abs 2 Z 1 bis 3; S § 5 Abs 1 Z 1, 2a, 3).
   Beispiel `beispielVorzeitig` mit Stellungnahme: Modell am 2.6.2027 `ja`, Gesetz nein bis 15.7.2027. Vorschlag: Stellungnahme als eigene Eingabe, Ende = Maximum; F Frage 3 anpassen.
3. B+S `erlassenZulaessig`/`beschlussZulaessig`: `ausnahme = .ja` gibt `ja`, auch wenn `andereFrist` später endet. B Abs 4: „Die Stillhaltefristen nach Abs. 1 gelten nicht“; Abs 10: andere Fristen „müssen auch diese eingehalten werden“.
   Vorschlag: die Ausnahme hebt nur die Frist des Gesetzes auf, `andereFrist` wird weiter geprüft.

## Klasse 2
4. S Kopf Z. 82 („§ 1 ...; Abs 2 und 3 betreffen den Landtag ...“) und P Zeile § 1 Stmk: § 1 hat nur einen Absatz („Dieses Gesetz regelt das Verfahren ...“). Gemeint ist offenbar § 4 Abs 2 und 3; § 4 Abs 3 fehlt dann in „Nicht modelliert“. Korrigieren.
5. S Kopf Z. 50 und 91, `Lage.ausnahme` Z. 149: „§ 4 Abs 4“ gibt es nicht (§ 4 hat Abs 1 bis 3). Alle Ausnahmen stehen in § 5 Abs 4.
6. B: § 4 Abs 6 („Abs. 2 Z 4 und 5 gelten nicht für freiwillige Vereinbarungen“) fehlt im Modell, im Docstring `vereinbarung` und in P; Kopf Z. 85 beschreibt „Abs 5 bis 9“ falsch als Stellungnahmen/Mitteilungen ohne Wirkung.
   Folge: Vereinbarung mit Kommissionsabsicht kann als `.kommissionAbsicht` (12 Monate) eingegeben werden. Vorschlag: Art des Entwurfs als Eingabe oder Abs 6 ausdrücklich im Docstring. Gilt für S `.kommissionAbsicht`/`.ratStandpunkt` (§ 5 Abs 5) ebenso.
7. B `Ausloeser.kommissionAbsicht`: lit a gilt nur „im Fall einer technischen Spezifikation oder sonstigen Vorschrift“ (nicht Dienste); der Docstring sagt das nicht. lit b gilt für jeden Entwurf.
8. S `Ausloeser.kommissionAbsicht`: nennt nur die Absicht; es fehlt die zweite Alternative („dass der Entwurf ... einen Gegenstand betrifft, für welchen ... ein Vorschlag ... vorgelegt worden ist“). Auch nicht gesagt: lit b („jeden anderen Entwurf“) erfasst auch Dienste.
9. B+S Anwendungsbereich: B § 1 Abs 2 und 3 („ist nur § 8 Abs. 2 ... anzuwenden“), B § 3 Abs 4 und S § 3 Abs 6 (keine Notifikationspflicht) schließen den Stillhalt aus. Kopf B Z. 82 bis 84 und S Z. 86 nennen das „keine Frist“.
   Vorschlag: als Annahme („Entwurf ist notifikationspflichtig“) in Kopf, F-Vorspann und P; P Zeilen § 1 und § 3 nicht „no effect“.
10. S Z. 111, Z. 30f: „§ 2 Z 4 lit b“ ist im Gesetz „elektronisch erbrachte Dienstleistung“; freiwillige Vereinbarung ist Z 6 lit b (ebenso § 5 Abs 4 Z 3 „Z 4 lit. c“). Redaktionsfehler des Gesetzes nicht vermerkt; P § 2 („Z 4 lit b für die freiwillige Vereinbarung“) übernimmt ihn. Vermerken, ggf. `site/fehler/`.
11. B Befunde Z. 70 bis 72: „Ein Erlass vor dem frühesten Ende ist nie zulässig“ ist falsch (Ausnahme `.ja` gibt `ja`); „nach dem spätesten ... immer“ übersieht Eingang vor `geltungsbeginn`. Die zitierten Sätze betreffen nur `erlassVorEnde`. S Z. 73f ebenso auf den Helfer einschränken.
    B Z. 67f „Keine der Verlängerungen kürzt“ hängt an Fund 1.
12. F Frage 3: nennt weder Eingang (15.1.2027) noch Z 4 und setzt stillschweigend „keine ausführliche Stellungnahme“ voraus. F Frage 2: „keine Verlängerung ausgelöst“ sollte auch Mitgliedstaaten erfassen.
13. F Frage 5 („gilt das Gesetz von 2017 dafür nicht ... (§ 9 und § 10)“) und P Zeile § 10: §§ 9 und 10 regeln nur Inkrafttreten und Außerkrafttreten, keine Übergangsregel für alte Notifikationen. Als Lesart formulieren („ist offen, ob ...“), Antwort bleibt `offen`.
14. B+S Lesart „Der Tag des Endes“: „vor dem Ablauf“ ist vor Ablauf des letzten Tages nicht erfüllt; unter der selbst gewählten AVG-Lesart (§ 32 AVG) wäre der Endtag `nein`, nicht `offen`. `offen` begründen oder ändern.
15. B+S Lesart Verschiebung: die Gegenlesart (bloßer Zeitablauf/Sperrfrist, keine Verschiebung; § 33 AVG betrifft Fristen für Handlungen) ist nicht genannt (AGENTS.md verlangt sie). `offen` selbst ist vertretbar.
16. S `Lage.andereFrist`: „wie beim Burgenland § 4 Abs 10“ ist Übertragung aus einem anderen Landesgesetz (Analogie), nicht Lesart des Stmk-Gesetzes; so bezeichnen.

## Nits
- B Z. 51: § 9 Abs 3 nennt auch „§ 4 Abs. 3 Z 1 und 3“, der Kopf nur Z 1.
- S Z. 232 „Ausführliche Stellung zum Warenverkehr am Eingang 15. Jänner“: verunglückt (Stellungnahme; Datum ist der Eingang).
- `..._ratStandpunkt_nach_kommissionAbsicht` beweist nur 12 < 18, nicht die Voraussetzung; Name/Befund S Z. 70 bis 72 entsprechend.
- S Docstrings `sonstWarenStellungnahme`, `dienste`: „innerhalb der Dreimonatsfrist“ fehlt.
- P Z. 4 verweist auf PR.md, die im Arbeitsordner fehlt.

## Geprüft ohne Befund
- Dauern beider `dauerMonate`; `vorzeitigMoeglich` (nur Z 4/5 bzw. lit b/c); Geltungsbeginn S 4.7.2017.
- Anführungen in den Kopf-Auszügen B und S stimmen mit dem RIS-Text überein.
- Daten 2027: 15.4. Do, 15.5. Sa, Pfingstmontag 17.5., 15.7. Do; die `example`-Zeilen passen zur Modelllogik (nicht gebaut). F-Antworten Ja/Nein/offen passen zum Modell.
- P drei „no effect“ nachgelesen: B § 5 (nur Übermittlung/Mitteilung) und S § 8a (Sprachregel) ohne Befund; B § 3 siehe Fund 9 (Abs 4). „Strafe“: 0 Treffer in beiden Texten, bestätigt.
- Nicht geprüft: Hashes, Vorfassungen, Rechtsprechungssuche, COVID-Lesart, `ABGLEICH.md`, `uebergabe.json`.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (vorzeitiges Ende ohne Untergrenze) | behoben: `vorzeitigesEnde` endet nie vor `eingang.plusMonate 3` (beide Module), Docstring ergänzt |
| 2 (ein Verlängerungsgrund) | nicht behoben, offen: das Modell kennt nur einen Grund; im Dateikopf als offen genannt, in PR.md als offener Punkt |
| 3 (Ausnahme `ja` übergeht Abs 10) | behoben: bei `ja` gilt `andereFrist` weiter (beide Module) |
| 4 (§ 1 Abs 2/3 Stmk) | behoben: § 1 hat einen Absatz; Landtag-Regel ist § 4 Abs 2, als nicht modelliert genannt |
| 5 (§ 4 Abs 4 Stmk) | behoben: Ausnahmen stehen in § 5 Abs 4 |
| 6 (Bgld Abs 6 fehlt) | behoben: als Eingabe im Docstring und im Dateikopf genannt |
| 7 (Bgld lit a nur Spezifikation) | nicht behoben, offen: Eingabe-Frage, in PR.md |
| 8 (Stmk lit b zweite Alternative) | nicht behoben, offen: in PR.md |
| 9 (Anwendungsbereich als Annahme) | teils: als offen im Dateikopf genannt, nicht als eigene Eingabe |
| 10 (Vereinbarung § 2 Z 4 lit b) | nicht geändert: Stmk-Gesetz zitiert selbst § 2 Z 4 lit b (§ 5 Abs 1 Z 1, Abs 5) |
| 11 (Befund „nie zulässig“) | behoben: „ohne Ausnahme nach Abs 4 nie zulässig“ |
| 12 (Fragen) | Frage 5 umformuliert; übrige Fragen nicht geändert |
| 13 (§§ 9, 10 als Übergangsregel) | behoben in Frage 5 |
| 14 (Endtag offen) | nicht geändert: begründet im Dateikopf; Gegenlesart unter offen |
| 15 (Gegenlesart Verschiebung) | nicht behoben, offen in PR.md |
| 16 (Analogie andere Frist) | behoben: als Analogie bezeichnet |
| Nits (Stellung, Beispiel) | Docstring-Tippfehler behoben; `ratStandpunkt`-Name unverändert (beweist nur 12 < 18) |
