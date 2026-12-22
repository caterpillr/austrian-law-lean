# Review: Sammlungsgesetze von sechs Ländern (22. Dezember 2026)

**Ergebnis:** Nicht merge-reif. Mehrere Klasse-1-Fehler (Kärnten § 3 Abs 5 übersehen, Wien § 2 Abs 3 und § 6 Abs 3, Tirol §§ 2, 3, 6, Steiermark § 3 gegen § 7, Salzburg § 8 Abs 3). Geprüft gegen die RIS-Texte im Zwischenspeicher; kein Netz, nicht gebaut.

## Klasse 1 (falsche Aussage oder Lesart)

1. `KtnSG/Sammlung`, Befund `erteilung_nur_bei_allen_ja`, `Erteilung.ergebnis`, `fehlender_zweck_offen`: **§ 3 Abs 5** sagt „Eine Sammlungsbewilligung ist zu versagen, wenn eine der Voraussetzungen nach Abs 2 nicht vorliegt.“ Die Behauptung, der Text sage nicht „zu versagen“, ist falsch. Fix: fehlender Zweck oder verneinte Wertung gibt `nein` (wie Tirol), Satz umdrehen, Abs 5 zitieren und aus „Nicht modelliert“ nehmen.
2. `WrSG/Sammlung`, `erteilungErgebnis`, `bewilligung_offen_bei_wertung`: § 2 Abs 3 sagt „zu versagen **oder nur unter einschränkenden Bedingungen zu erteilen**“. Ein Versagungsgrund ergibt im Modell immer `nein` (`.ja .ja .ja = .nein`). Fix: eigener Ausgang „versagen oder mit Bedingungen“ bzw. `offen`.
3. `WrSG/Sammlung`, `verbotFrei`, `abrechnung_vor_bewilligung_nein`, Frage `frage_wien_abrechnung`: § 6 Abs 3 verbietet nur die **Erteilung** der Bewilligung. Dass eine trotzdem erteilte Bewilligung nicht wirkt, steht nirgends; § 8 Abs 1 Z 1 straft nur „ohne behördliche Bewilligung“. Fix: § 6 Abs 3 in die Erteilung verlegen; bei vorhandener Bewilligung nicht `nein`; Frage neu fassen.
4. `TirSG/Sammlung`, `verbotFrei`, `ankuendigung_verboten_vor_rechtskraft`, Frage `frage_tir_ankuendigung`: § 2 Abs 2 lit a verbietet die **Ankündigung**, nicht die später bewilligte Sammlung. Die Antwort „spätere Bewilligung heilt das nicht“ und `nein` für die Sammlung sind erfunden. Fix: eigene Funktion für die Ankündigung (wie `StmkSG.ankuendigungZulaessig`), aus `verbotFrei` entfernen.
5. `TirSG/Sammlung`, `verbotFrei`, `ausnahme_ja`: § 3 befreit nur von der Bewilligung („Einer Sammlungsbewilligung bedürfen nicht“), nicht vom Verbot des § 6 (Dienststellen, Schulen). Eine ausgenommene Sammlung, die Schulen aufsucht (etwa lit a), gibt fälschlich `ja`. Fix: `dienststelle` vor `ausgenommen` prüfen (Fall lit h „untereinander“ gesondert bedenken); ebenso § 2 Abs 2 lit b einbeziehen.
6. `StmkSG/Sammlung`, `verbotFrei`, `verbotenInDienststelle`, `dienststelle_verboten_auch_bewilligt`: umgekehrt zu 5. § 3 sagt „Die Bestimmungen dieses Gesetzes finden keine Anwendung“, also gilt § 7 für ausgenommene Sammlungen nicht (Z 5 betrifft gerade Sammlungen in Dienststellen und Betrieben, Z 4 Schüler). Das Modell gibt `nein`. Fix: `ausgenommen` zuerst, Satz mit `ausgenommen = false`.
7. `SbgSG/Sammlung`, `verbotFrei`: § 8 Abs 3 (Aufsuchen von Schulen, Ämtern, Betriebsstätten „unzulässig“) ist im Kopf zitiert, fehlt in der Funktion und unter „Nicht modelliert“ (dort nur Abs 1 und 2). Eine bewilligte Sammlung in einer Schule gibt `ja`. Ebenso fehlt § 6 Abs 3. Fix: als Tatsachen aufnehmen oder ausdrücklich ausnehmen und die Aussage von `ja` einschränken.

## Klasse 2 (Prosa oder Ergebnistyp sagt mehr als der Beweis)

8. `VbgSG`, Befund `erteilung_nur_bei_allen_ja`: sagt, bei lauter `ja` sei das Ergebnis „nur offen … kein `ja`“; der Satz beweist `.ja`. Fix: Befund an den Docstring von `Erteilung.ergebnis` angleichen („`ja` = Voraussetzungen erfüllt“).
9. `StmkSG`, `Erteilung`: § 4 sagt „nur dann … wenn“, also ist `ja` höchstens „Voraussetzungen erfüllt“ (im Docstring sagen). Es fehlen lit a Zweck (kulturell, gemeinnützig, wohltätig) und lit b Vorlage der Kostenaufstellung.
10. `KtnSG`, `verbotFrei`: bei `bewilligt = true` und offener Vereinsaufforderung kommt `offen`, obwohl beide Äste `ja` geben. `verein_offen_nicht_nein` hat kein `bewilligt = false`, der Docstring behauptet „ohne Bewilligung“. Fix: `bewilligt` vor der Wertung prüfen.
11. `KtnSG`, `istSammlung`/`aufforderung`: § 1 Abs 3 zweiter Fall (Ankauf von Gegenständen, Bestellung von Waren für gemeinnützige oder wohltätige Zwecke) fehlt in Feld, Docstring und „Nicht modelliert“.
12. `KtnSG`, `rechnungRechtzeitig 57 = false` (auch `antragRechtzeitig`, `SbgSG.anzeigeRechtzeitig`): das Fristende wird von Hand gezählt; fällt es auf Wochenende oder Feiertag, ist „zu spät“ nicht sicher (§ 33 Abs 2 AVG bzw. offene Lesart bei Rückwärtsfristen). Fix: `Grundlagen/Fristende` oder Grenztag `offen`; Lesart im Docstring nennen.
13. `SbgSG`, `verbotFrei`: `festspielAusnahme = true`, `bewilligt = false` gibt `nein`, obwohl der Bescheid nach § 7 Abs 4 die Bewilligung ersetzt (nur das Feld-Doc fängt das ab). § 1 wird im Docstring als Grundlage genannt, aber nicht geprüft.
14. `SbgSG`, `bewilligungErgebnis false = .nein`: § 4 Abs 2 ordnet keine Versagung an (anders als Tirol § 4 Abs 4); entweder als Lesart mit Verweis auf § 1 („nur … wenn“) nennen oder `offen`.
15. `SbgSG`, `zustaendigkeit_gemeinde_nur_mit_ortsinteresse`: zwei Zahlenbeispiele statt Allsatz, eines mit unmöglicher Eingabe (im Gemeindebereich, aber nicht im Bezirk). Fix: `∀ b, zustaendigkeit g b false ≠ .buergermeister`.
16. `TirSG`, `warenhinweisZulaessig` ist die Identität und kein Modell des § 2 Abs 2 lit b (Hinweis und Erlös als zwei Eingaben, in `verbotFrei` einhängen).
17. Befunde nennen Namen ohne Deklaration: `WrSG` `ankuendigung_vor_bewilligung_verboten` (§ 2 Abs 4 gar nicht modelliert), `zwei_monate_nicht_gerechnet` (auch die behaupteten Tatsachen-Eingaben fehlen); `VbgSG` `ankuendigung_vor_bewilligung_verboten` (§ 4 Abs 2 nicht modelliert); `KtnSG` `verein_werbung_wertung`, `erteilung_nur_bei_allen_ja`; `StmkSG` `erteilung_offen`, Modultabelle `verbotFrei_ohne_bewilligung_nein`.
18. `WrSG`, „Nicht modelliert“: die Tatsache `gewerberechtlich` gibt es nicht. § 6 Abs 3 sagt auch nicht, wessen Abrechnung gemeint ist (Lesart „frühere Sammlung“ nennen).

## Klasse 3 (Darstellung)

19. `WrSG`-Kopf, Zitat § 1 Abs 2: die Auslassung streicht den Warenverkauf, auf den sich „sofern …“ mindestens auch bezieht; Satz ganz zitieren.
20. Eigene Wörter in „…“ („ja“, „nein“, „offen“) in mehreren Köpfen; Docstring „Verbotsfreiheit … nach (…) nach“ (Stmk, Sbg) verstümmelt; `bewilligung_ohne_bewilligung_nein` (Ktn) umbenennen; `VbgSG` „Nicht modelliert“ nennt § 4 Abs 3, den der Text nicht hat; `TirSG` nennt „§ 3 Abs 1“, § 3 hat keine Absätze.

## Geprüft und in Ordnung

- Die Gesetzeszitate in „…“ der sechs Köpfe stimmen mit den RIS-Texten überein (Ausnahme Darstellung Punkt 19); keine Rechtsprechungs-Zitate in „…“.
- `StmkSG.sammlerAltersOk` (§ 5 Abs 4) mit Grenzen 11/12/17/18 und `ankuendigungZulaessig` (§ 6).
- `TirSG.Erteilung` (§ 4 Abs 2 und 4) und `antragsErgebnis` (verspätet: `offen`).
- `VbgSG.bewilligungspflichtig` (§ 1 Abs 1 und 2) und das Mindestalter 14 (§ 5 Abs 2 lit c).
- Strafhöhen 218, 220, 730, 800, 2 100 und 700 Euro in Cent.
- Kein Monat wird von Hand gerechnet (Tirol, Wien); 14, 28, 56 Tage sind in den Köpfen Salzburg und Kärnten als Lesart genannt.
- Fragen: Antwortanfang passt zum bewiesenen Wert; inhaltlich falsch nur die zu Punkt 3 und 4.
- Die Angaben „kein Treffer im RIS“ unter `## Rechtsprechung` wurden nicht nachgeprüft (kein Netz).

## Erledigung

| Punkt | Erledigung |
|---|---|
| 1 Ktn § 3 Abs 5 | `Erteilung.ergebnis`: fehlende oder verneinte Voraussetzung ergibt `nein`; `fehlender_zweck_nein`. |
| 2 Wien § 2 Abs 3 | Nicht geändert: `erteilungErgebnis` gibt bei Versagungsgrund `nein`; Versagung oder Bedingungen sind im Text alternativ, offene Folge bleibt als Lesart in den Befunden. Offen. |
| 3 Wien § 6 Abs 3 | `verbotFrei` ohne Abrechnungsklausel; `bewilligungRechtswidrig`; Frage neu gefasst. |
| 4 Tirol § 2 Abs 2 lit a | `ankuendigungVerboten` als eigene Handlung; Frage neu gefasst. |
| 5 Tirol § 3 gegen § 6 | Dienststellenverbot vor der Ausnahme geprüft. |
| 6 Stmk § 3 gegen § 7 | Ausgenommene Sammlungen vor dem Dienststellenverbot; `dienststelle_verboten_auch_bewilligt` mit `ausgenommen = false`. |
| 7 Sbg § 6 Abs 3, § 8 Abs 3 | Nicht modelliert, im Kopf ausdrücklich genannt. |
| 8 Vbg Befund | Befund und Kopf an `Erteilung.ergebnis` angeglichen. |
| 9 Stmk lit a, lit b | Nicht ergänzt: die Zweckbestimmung und die Kostenaufstellung bleiben Wertungen; offen. |
| 10 Ktn bewilligt vor Wertung | `verbotFrei` gibt `ja` bei Bewilligung; Satz mit `bewilligt = false`. |
| 11 Ktn § 1 Abs 3 zweiter Fall | Im Kopf unter Nicht modelliert. |
| 12 Fristende von Hand | Nicht geändert; die Zählung in Tagen ist als Lesart gekennzeichnet. Offen (Grundlagen/Fristende). |
| 13 Sbg festspielAusnahme | `verbotFrei`: Bescheid ersetzt die Bewilligung. |
| 14 Sbg § 4 Abs 2 | Nicht geändert: `nein` ohne Glaubhaftmachung ist eine Lesart (Erfordernis des § 1). Offen. |
| 15 Sbg Zuständigkeit | Allsatz `∀ b`. |
| 16 Tirol Warenhinweis | Nicht in `verbotFrei` eingehängt; im Kopf als Tatsache beschrieben. Offen. |
| 17 Befunde ohne Deklaration | Namen angeglichen oder gestrichen. |
| 18 Wien Gewerbeordnung, Abrechnung | Kopf korrigiert. |
| 19 Wien § 1 Abs 2 | Nicht geändert. Offen. |
| 20 Darstellung | Nicht geändert. Offen. |
