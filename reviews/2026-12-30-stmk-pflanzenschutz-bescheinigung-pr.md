# Review: Stmk. PSMG 2012 (Bescheinigung, Aufzeichnungen, Aufbrauchsfrist, Geräte, Fragen, Fristenzeilen)

Stand 30. 12. 2026. Methode: `semantische-pruefung`, Gesetzestext der geltenden Fassung, gespeicherte RIS-Seiten, keine neue Abfrage.

## Ergebnis
Kein Fund im Kern (Fristen, Strafrahmen, Verlässlichkeit, Übergang 2026). Ein Randfall mit festem falschem `nein` (F1), sonst zu weit gefasste
Aussagen und Unschärfen. Gebaut: `Fragen.PflanzenschutzSteiermark` mit `--wfail` grün; die Werte zu F1, F3, F4 und F7 mit `#eval` nachgerechnet. Die
Wortlaut-Zitate in „…“ der vier neuen Module stehen im Gesetzestext (maschinell verglichen).
## Blind berechnet (vor dem Lesen von Antworten und Modell)
* Alle sechs Fragen: Nein (Gerät: Frist bis 30. 12. 2026; Aufzeichnung bis 18. 6.; 2026 keine Umwandlung; zwei Strafen; Verlängerung nach Ablauf;
  Lagern). **Alle sechs stimmen mit Antwort und Satz überein.**
* Grenztage: zwei Tage mit freiem Ende offen; drei Jahre ohne Verschiebung; sechs Jahre ab bisherigem Ablauf; Prüfabstand 2016 bis 2020 offen; 29. 2.
  + 1 Jahr = 28. 2.; Frühjahr 2020 nur bei Antragsfristen. Abweichungen: F1 und F3.
* Gegenfall „anders als erwartet“: Wer eine Bescheinigung hat, gilt nach § 2 Z 16 als beruflich und muss auch außerhalb des Berufs aufzeichnen (F6).
## Funde
**F1 (Klasse 1, Randfall) `Bescheinigung.Verlaengerung.fenster`:** Ablauf 29. 2. 2028, Antrag 28. 2. 2026 ergibt `nein` (`#eval`). Zwei Jahre vor dem
29. 2. 2028 ist der 28. 2. 2026 (vgl. § 902 Abs 2 ABGB); nach der eigenen Lesart wäre das `offen`. Ursache: gerechnet wird vorwärts
`antragstag.plusJahre 2 < ablauf`. Umgekehrt ist bei Ablauf 28. 2. 2030 der 29. 2. 2028 `offen` statt `ja`. Außerdem baut `fensterBeginn` das
ungültige Datum 29. 2. 2026. Vorschlag: `fensterBeginn` über Monatsrechnung mit Kappung (zwei Jahre zurück) und `fenster` dagegen vergleichen; zwei
Beispiele zum 29. 2.
**F2 (Klasse 2) `Geraete.altgeraet_ab_2016`:** Docstring „ist nach dem 28. November 2016 überfällig“ (alle späteren Tage); bewiesen sind nur 26., 28.
und 29. 11. 2016 (ab dem 31. 12. 2014 gerechnet). Vorschlag: Allsatz über `t` beweisen oder Docstring auf die drei Tage beschränken.
**F3 (Klasse 3) `Aufzeichnungen.aufgezeichnetRechtzeitig`, `aufzubewahren`, Kopf „Geltungsbeginn“:** Für Verwendungen vor dem 10. 6. 2026 `offen`,
auch bei Verwendung 1. 6. und Eintrag 30. 6. 2026. Die gespeicherten Fassungen `LST40018064` (ab 31. 12. 2014) und `LST40018063` (bis 9. 6. 2026)
verlangen schon „innerhalb von zwei Tagen nach Anwendung“ und „mindestens drei Jahre“. Vorschlag: beide Funktionen ab dem 31. 12. 2014 rechnen (mit
Zitat der alten Fassung); sonst im Kopf sagen, dass die alte Regel in diesen Punkten gleich war und warum nicht gerechnet wird.
**F4 (Klasse 3) `Aufzeichnungen.umwandlungsfrist`:** Gibt für eine Verwendung am 1. 3. 2024 `some 31. 3. 2024` aus, obwohl die damalige Fassung keine
Umwandlung kannte. Nur `umgewandeltRechtzeitig` sperrt das; der Docstring der mit `@key` markierten Funktion sagt nichts. Vorschlag: im Docstring auf
Verwendungen ab 2027 (bzw. ab 10. 6. 2026) beschränken oder davor eigenen Ausgang.
**F5 (Klasse 3) `Verlaengerung.ergebnis`, `Erstantrag.stattgeben`:** Ohne entrichtete Gebühr sagt die Verlängerung fest `nein`, der Erstantrag trennt
dagegen `stattgeben` und `ausstellung`. Die Gebühr kann nach dem Antrag entrichtet werden (§ 6 Abs 9: Antrag vor Ablauf). Ebenso macht eine fehlende
Erklärung `nein`, ohne dass ein Verbesserungsauftrag (§ 13 Abs 3 AVG) erwähnt ist. Vorschlag: Docstrings ergänzen („noch nicht“, Stand der
Entscheidung) oder Gebühr wie beim Erstantrag trennen. Ebenso fehlt unter „Lesarten“, was bei Gewerbeberechtigung oder Verkaufsberaterbescheinigung (§
6 Abs 2 Z 6, 7) das „Ausbildungsende“ für die Dreijahresregel ist.
**F6 (Klasse 3) `Aufzeichnungen.pflichtig`; `site/beitraege/befunde/StmkPSMG-Bescheinigung.md`:** Weder Docstring noch Kopf sagen, dass nach § 2 Z 16
letzter Satz jede Person mit Bescheinigung als beruflicher Verwender gilt. Vorschlag: einen Satz im Docstring.
**F7 (Klasse 4) `Bescheinigung`, Lesart und Befund „Frühjahr 2020“:** Weil die Antragsfrist zwei Jahre lang läuft, wirkt die Verlängerung auf Abläufe
bis März 2022 (`#eval`: Ablauf 15. 6. 2021, Antrag 20. 7. 2021 `offen`; ebenso 15. 3. 2022 / 20. 4. 2022). Der Text liest sich wie nur 2020.
Vorschlag: die betroffenen Ablaufjahre nennen.
**F8 (Klasse 4) Fristenzeile „Gerät wieder überprüfen“ (`site/beitraege/fristen/StmkPSMG.md`):** ohne den Vorbehalt der Verordnung (§ 5 Abs 2,
Ausnahmen und andere Abstände), den die Frage nennt. Vorschlag: „außer eine Verordnung bestimmt anderes“.
**F9 (Klasse 4) `Aufbrauchsfrist`, Befund „Das Lagern kostet mehr als das Verwenden“:** verglichen sind nur Höchstbeträge. Vorschlag: „Höherer
Strafrahmen für das Lagern“.
## Prüfblatt und Rechtsprechung
* Nachgelesen: §§ 10 bis 12 („ändern die Antworten nicht“: trägt; § 12 Abs 1 Z 1 und 3 erlaubt aber im Einzelfall Verbot oder Überprüfung durch
  Anordnung), § 15 (Abs 3 betrifft Unterlagen, die Abgrenzung in `Aufzeichnungen` trägt), § 19 (statische Verweise; die Abweichung nach dem PSMG 2011
  ist Eingabe, trägt).
* Wiederholt: VwGH-Suche zur Ausbildungsbescheinigung ohne Treffer (beide gespeicherten Seiten: „keine Treffer“); keine der gespeicherten
  Entscheidungen nennt das Steiermärkische Pflanzenschutzmittelgesetz. Die Titelabfrage vom 29. 12. liegt nicht gespeichert vor und ist nicht
  wiederholt.
* Frühere Fassungen: § 3 Abs 3 bis 6 sind in beiden gespeicherten Fassungen gleich (Aussage in `Aufbrauchsfrist` trägt); § 5 (`LST40000812`) nennt
  dieselben Fristen.
## Hinweis
Die Fristenzeilen (`Alltagsfristen/StmkPSMG.lean` samt Beitrag und Prüfsummen) kamen während der Prüfung dazu und wurden nur gelesen, nicht gebaut.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| F1 | behoben: `fensterBeginn` mit Kappung auf den 28. Februar, `fenster` vergleicht damit; Beispiele zum 29. Februar |
| F2 | Docstring auf den 29. November 2016 beschränkt |
| F3 | Begründung im Kopf (frühere Fassungen nannten dieselben Fristen, werden nicht gerechnet) |
| F4 | Docstring beschränkt |
| F5 | Docstring und Lesart ergänzt |
| F6 | § 2 Z 16 im Docstring genannt |
| F7 | betroffene Jahre genannt |
| F8 | Vorbehalt der Verordnung in der Fristenzeile ergänzt |
| F9 | Befund und Docstring auf den Strafrahmen umformuliert |
