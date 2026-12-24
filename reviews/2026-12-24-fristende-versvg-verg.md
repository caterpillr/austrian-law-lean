# Review: Fristende am freien Tag in VersVG §§ 5c, 6, 96 und VerG § 7 (Zweig fristende-versvg-verg)

Nichts gebaut, keine Mutation, kein Gate. Vor dem Lesen des Codes von Hand gerechnet, danach mit Diff verglichen.

**Urteil: Die Rechnung stimmt, nach kleinem Fix der Texte.** Alle Grenztage (a) bis (e) stimmen mit dem Modell überein: VerG 8./9. 3. 2027; § 96 12./13. 10. 2026 und 12./13. 4. 2027; § 5c 27./28. 10. 2026 und 26./27. 1. 2026; § 6 2./3. 2. 2026; Karfreitag: 29./30. 3. 2027 offen, 31. 3. nein. Die Rechtssätze RS0017537, RS0122645 (erster Satz; der Rest betrifft Telefax), RS0017550 und RS0024393 sind wortgetreu (Abfrage ‚ABGB §903‘, 19 Treffer).

Zahl je Klasse: 1: 0, 2: 2, 3: 1, 4: 6; dazu ein Hinweis außerhalb des Diffs.

## Befunde

1. **Klasse 2, VersVG/BeendigungAllaussagen.lean, Kopf, erster Punkt unter ‚Was bewiesen ist‘.** „rechtzeitig heißt Absendung spätestens am 14. bzw. 30. Tag … sonst verfristet“ widerspricht `status_rechtzeitig_gdw` und `status_verfristet_gdw`: Informationen 10. 10. 2026, Absendung 27. 10. (17. Tag) ist rechtzeitig, und am Karfreitag gibt es `offen`. Richtig: ‚bis zum Ende der Frist (rückt über freie Tage); sonst verfristet oder am Karfreitag offen‘.
2. **Klasse 2, ebenda, Punkt ‚Abs 5 begrenzt alles‘ (`moeglich_bis_erloschen`).** „höchstens einen Monat danach möglich“: Der Satz beweist nur ‚nicht nach dem frühesten Ende der verschobenen Monatsfrist‘. Gegenbeispiel: Schein mit Belehrung 10. 9. 2026, Informationen fehlen, Absendung Montag 12. 10. 2026: `fristLaeuftNicht`, möglich. Richtig: ‚bis zum Ende der Monatsfrist (am freien Tag der nächste Werktag)‘. Ebenso knapp: Befund ‚kann einen Monat nach dem Zugang nicht mehr zurücktreten‘.
3. **Klasse 3, VersVG/Beendigung.lean, Annahme 1, § 8 Abs 3 (`verbraucherKuendigungZulaessig`).** Die Zurückrechnung bleibt fest unverschoben. Der Beleg ‚vgl RS0024393‘ betrifft den Kündigungstermin selbst, nicht den letzten Tag für die Erklärung. AGENTS.md verlangt bei Rückwärtsfristen die offene Lesart oder eine benannte Gegenlesart mit Satz; 10 ObS 90/20p (zitiert in `Grundlagen.Fristende`) lässt den vorangehenden Werktag offen. Beispiel: Beginn 1. 12. 2026, Laufzeit 48, Termin 1. 12. 2029, Erklärung Allerheiligen 1. 11. 2029: Modell ‚zulässig‘, Gegenlesart verlangt den 31. 10. Die Rechnung ist vorbestehend, die Begründung neu. Richtig: als Lesart mit Gegenlesart ausweisen (und RS0116194 statt oder neben RS0024393) oder dreiwertig rechnen.
4. **Klasse 4, fehlende Beispiele für neue Ausgänge.** Kein Beispiel für `kuendigungNachFallZulaessig … = .offen`, für `erloschen … = .offen` und damit für beide Zweige von `status` bei offenem Abs 5, auch nicht für den Vorrang ‚feststehend schlägt offen‘ (dort `.verfristet`); `kuendigungRechtzeitig` und `darfKuendigen` `.offen` nur mittelbar bzw. gar nicht. Vorschlag: Verhandlungen 26. 2. 2027, Zugang 29. 3.; Schein 26. 2. 2027, Absendung 29. 3., einmal ohne Informationen (`.offen`), einmal mit Informationen 1. 3. (`.verfristet`). Die Logik selbst hält den Vorrang ein.
5. **Klasse 4, BeendigungAllaussagen.lean, Kopf.** Veraltet: `erloschen … = false` und `erloschen r = false` (jetzt `= .nein`); unter ‚Rechtsprechung‘ heißt es noch, die Sätze zu § 96 rechneten nur die Monatsfristen des Wortlauts nach (jetzt auch § 903 und Art 5).
6. **Klasse 4, VerG/Mitgliedschaft.lean, Annahme 2.** Gestützt nur auf RS0017550 (Verjährung); § 7 ist eine Klagsausschlussfrist, für die RS0017546 das Gegenteil sagte (hier nicht erwähnt). Besser tragen 1 Ob 55/13i und 7 Ob 157/07z (‚alle materiell-rechtlichen Fristen des Privatrechts‘, im Kopf von `Grundlagen.Fristende` zitiert).
7. **Klasse 4 (vorbestehend), VerG/Mitgliedschaft.lean, ‚Nicht modelliert‘.** Die COVID-19-Fristenhemmung 2020 steht nur im Prüfblatt, nicht im Modul; `anfechtungRechtzeitig` antwortet für betroffene Beschlüsse mit festem `.nein`.
8. **Klasse 4, Befundtexte.** Beendigung.lean, ‚Fristende am Wochenende‘, nennt für § 5c und § 96 nur den § 96-Satz aus `UrlaubKreta`; § 5c steht nur in einem Beispiel. Die Zeile in `site/befunde.md` nennt die Voraussetzung ‚kein Erlöschen nach Abs 5‘ nicht (vorbestehend) und den offenen Karfreitag nicht.
9. **Klasse 4, VerG `wirkung`.** Am Karfreitagsfall kommt `.offen`, obwohl feststeht, dass der Beschluss nicht nichtig und derzeit wirksam ist; nur die Anfechtbarkeit ist offen. Es fehlt eine `…W`-Sicht oder ein Hinweis im Doc-Text.

## Außerhalb des Diffs

* `KHVG.Laufzeit.kuendigungBeiErhoehung` (§ 14a, vorwärts laufende Monatsfrist des Versicherungsnehmers) rechnet weiter ohne Verschiebung und als `Bool`: Beim Nachziehen mitnehmen oder als offenen Punkt nennen.

## Sonst geprüft, ohne Befund

`folge`, `pruefe` (KHVG), `UrlaubKreta`, die Fragen samt neuen Fragen und die Docstrings der neuen Sätze passen zu den Aussagen. § 5c Abs 4 (Absendung) und Zugang bei §§ 6, 96 sind richtig getrennt. § 8 Abs 3 und § 96 Abs 2 Satz 2 sind als unverschoben ausgewiesen.

## Erledigung

| Nr | Was geschah |
| --- | --- |
| 1 | Kopf von `VersVG/BeendigungAllaussagen.lean` nennt das verschobene Ende und `offen`. |
| 2 | Beide Sätze nennen das Ende der Monatsfrist statt „einen Monat“. |
| 3 | `VersVG/Beendigung.lean`, Annahme 1: Gegenlesart zur Zurückrechnung nach § 8 Abs 3 genannt, RS0024393 eingeschränkt; Rechnung unverändert. |
| 4 | Beispiele für `.offen` bei `erloschen`, `status` (beide Zweige), `kuendigungNachFallZulaessig`, `kuendigungRechtzeitig`, `darfKuendigen`. |
| 5 | Veraltete Stellen im Kopf berichtigt. |
| 6 | `VerG/Mitgliedschaft.lean`, Annahme 2 stützt sich auf 7 Ob 157/07z und 1 Ob 55/13i und nennt RS0017546 als überholt. |
| 7 | COVID-19-Hemmung unter „Nicht modelliert“. |
| 8 | Zeile in `site/befunde.md` ergänzt. Zu § 5c steht das Wochenend-Beispiel als `example` in `VersVG/Beendigung.lean`. |
| 9 | Docstring von `VerG.Mitgliedschaft.wirkung` sagt, was `offen` am Karfreitag heißt. |
| außerhalb | `KHVG.Laufzeit.kuendigungBeiErhoehung` (§ 14a) rechnet weiter ohne Verschiebung; nicht Teil dieses Beitrags (Issue #932 bleibt offen). |
