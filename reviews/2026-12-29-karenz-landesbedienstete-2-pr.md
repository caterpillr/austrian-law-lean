# Semantische Prüfung: NÖ Mutterschutz-Landesgesetz und Oö. Väter-Karenzgesetz (PR)

Geprüft gegen die Gesamtfassungen vom 29. 12. 2026 (ohne RIS-Abfrage, ohne Build). Keine Rechtsauskunft.
Dateien: `AustrianLawLean/NoeMSchLG/Mutterschutz.lean` (N), `AustrianLawLean/OoeVaeKG/Karenz.lean` (O),
`AustrianLawLean/Fragen/LandesbedienstetenKarenz.lean` (F).

## Klasse 1: falsches Ergebnis

1. **N `kuendigungsschutzEnde`: ein Tag zu früh.** § 9 Abs 1: „bis zum Ablauf von vier Monaten nach der Entbindung“. Nach
   § 902 Abs 2 ABGB endet die Frist bei Geburt am 1. 3. 2027 am **1. 7. 2027**, nicht am 30. 6. So rechnet auch
   `AustrianLawLean/MSchG/Mutterschutz.lean` („einschließlich des Tages, der dem Entbindungstag entspricht“). `fristEnde` ist die
   Lebensmonatsregel (Tag davor). Bei den Wochenfristen rechnet N selbst bis zum gleichen Wochentag. Eine Kündigung am 1. 7.
   gilt im Modell als nicht mehr geschützt. Betroffen: Beispiel, Befund, `frage_noe_kuendigungsschutz`, Kommentar „Lesart“.
   Bei Geburt am 29. 2. 2028 entsprechend 29. 6. statt 28. 6.

## Klasse 2: irreführende Aussage

2. **F `frage_oo_vater_frueheste_karenz`:** „Bei einer Früh- oder Mehrlingsgeburt“ lässt die **Kaiserschnittgeburt** weg
   (§ 2 Abs 3). Wer so liest, nimmt den 27. 4. statt des 25. 5. an.
3. **F Teilzeit:** „Ab 24 Stunden wäre der Anspruch erfüllt“ ist verkehrt (25 ist „ab 24“). Richtig: Senkung um mindestens
   16 Stunden, also auf **höchstens** 24.
4. **F `frage_oo_vater_aufschub`:** „nicht möglich, wenn ich nicht alleinerziehend bin, geteilt habe oder § 2 Abs 5a gilt“ liest
   sich so, als sperrten Teilung und Abs 5a den Aufschub. Gemeint: nicht möglich, außer ich bin alleinerziehend, habe geteilt
   oder Abs 5a gilt.
5. **F `frage_noe_schutzfrist`:** „bis einschließlich 26. April“ ohne Vorbehalt. Das Arbeitsverbot dauert bei Arbeitsunfähigkeit
   länger (§ 4 Abs 2), bei Geburt vor dem Termin verlängert sich die Frist (§ 4 Abs 1 Satz 3).
6. **O `karenzEnde` und `frage_oo_vater_karenzende`:** § 2 Abs 5a fehlt als Eingabe. In der Lage der ersten Frage (Mutter ohne
   Anspruch) reicht bei später Meldung der Anspruch bis 28. 2. 2029, `karenzEnde … false` gibt fest 31. 12. 2028. „Nicht
   modelliert“ nennt das, die Antwort und der Befund nicht.
7. **N/O `aufschubZulaessig` bei Aufschub beider:** Zwischen 18. und 19./21. Monat `.offen`. Die 18-Monats-Grenze liegt innerhalb
   der anderen Grenze; als bloße Alternative hätten Z 2 (NÖ) und Z 3 (OÖ) keinen Anwendungsfall. `aufschiebenMoeglich` in
   `AustrianLawLean/VKG/Karenz.lean` liest die bundesrechtliche Parallelregel als Ersatz (19 bei beiden: `false`). Die Begründung
   für `offen` sollte das beantworten, sonst `.nein`.
8. **Geltungsbeginn ohne Wirkung:** `fassungAb` (N, O) und `gilt_fuer_geburt` (O) liest keine Rechenfunktion. `karenzEnde` gibt
   auch für ein 2022 geborenes Kind fest „22 Monate“, obwohl die Vorfassung nicht verglichen ist. Ob LGBl. Nr. 79/2024 an den
   Karenzbeginn oder an die Geburt anknüpft, ist nicht belegt (Übergangsrecht nicht im gelesenen Text).
9. **N Dateikopf, Zitat § 15b Abs 1:** „des siebenten Lebensjahres“; der Text hat in Abs 1 „des **siebten** Lebensjahres“
   („siebenten“ steht erst in Abs 2). Das Zitat ist nicht wortgetreu, `tools/zitate.py` wird es melden.
10. **N Modultabelle** nennt „§§ … 15 Abs 2 bis 6“. Abs 2 (frühester Beginn) und Abs 5 rechnet keine Funktion.
11. **O `kuendigungsschutzEnde`:** Docstring „nur bei provisorischem Dienstverhältnis; Eingabe“, die Funktion hat keine solche
    Eingabe und liefert das Datum immer.

## Klasse 3: kleinere Punkte

12. **N Verweis in § 4 Abs 1 auf „§ 12 Abs. 1“:** § 12 Abs 1 regelt die Sperre der Definitivstellung, nicht „Kündigungsschutz bei
    Umwandlung“. Der Verweis zielt auf die falsche Stelle, nicht „ins Leere“. Eine Seite unter `site/fehler/` (AGENTS 8a) fehlt.
13. **O, nicht festgehalten:** § 4 Abs 5 verweist auf „§ 2 Abs. 1 Z 1“; § 2 Abs 1 hat keine Ziffern.
14. **F `frage_oo_vater_teilung`:** „siehe Dateikopf“ zur Lesart von „zweimal“; sie steht nur im Docstring von `teileZulaessig`.
15. **N „Nicht modelliert“:** § 15a steht zweimal. Der Befund zur Teilzeit nennt die Änderungen nach § 15f Abs 4 und 5 nicht.
16. **Einstufungen „ohne Wirkung“, nachgelesen:** NÖ § 8 (Schwellen 4,5 und 8 Stunden, 45 bzw. 90 Minuten), NÖ § 14
    (Durchschnitt der letzten 13 Wochen samt Verlängerung; aliquote Sonderbezüge) und OÖ § 8a (höchstens 13 Wochen je Jahr,
    aliquot) enthalten Rechenregeln. Kein Ergebnis des Modells ändert sich, „Pausen“ bzw. „keine Frist“ trägt als Grund aber nicht.

## Ohne Befund

Schutzfrist 26. 4., 24. 5., 10. 5., 7. 6. und 16-Wochen-Grenze 21. 6. 2027; Achtwochenfrist; früheste Karenz 27. 4. und 25. 5.;
22./24. Monat, § 15b 21./18. Monat, 19. Monat; 36/48 Monate; zwei Fünftel; § 14 Abs 2 OÖ; § 18 NÖ.

## Erledigung

| Nr | Was geschehen ist |
|---|---|
| 1 | Behoben: `kuendigungsschutzEnde` rechnet die vier Monate nach § 902 Abs 2 ABGB (1. 7. 2027); Beispiele, Befund, Frage. |
| 2 | Behoben (Kaiserschnittgeburt genannt). |
| 3 | Behoben (Teilzeit: höchstens 24 Stunden). |
| 4 | Behoben (Satz zum Aufschub umgestellt). |
| 5 | Behoben (Vorbehalt § 4 Abs 2 und Verkürzung). |
| 6 | Behoben: Die Antwort nennt § 2 Abs 5a; die Funktion `karenzEnde` rechnet Abs 5a weiter nicht (unter „Nicht modelliert“). |
| 7 | Entschieden als genannte Lesart: Schiebt der andere Elternteil auf, gilt die 18-Monats-Grenze (`nein` danach), weil die Ziffer sonst keinen Anwendungsfall hätte; Docstrings und Beispiele. |
| 8 | Behoben: Die Datumsfunktionen geben vor dem Beginn der gerechneten Fassung `none` bzw. `offen`; die ungelesenen Funktionen `fassungAb` und `gilt_fuer_geburt` sind entfernt. Ausnahme: `achtwochenfristBeginn` und `schutzEnde`, im Kopf genannt. |
| 9 | Behoben (Zitat § 15b Abs 1). |
| 10, 11 | Behoben. |
| 12 | Wortlaut berichtigt (Verweis auf die falsche Bestimmung). Eine Seite unter „Fehler“ und ein Issue legt dieser Beitrag nicht an. |
| 13 | Unter „Nicht modelliert“ genannt. |
| 14, 15 | Behoben. |
| 16 | NÖ §§ 8 und 14 und Oö. § 8a enthalten Rechenregeln, die nicht modelliert sind; sie ändern kein Ergebnis der Module und stehen unter „Nicht modelliert“. |
| Aussagenprüfung | Fragentexte wie Nr. 2 bis 5; Befund zur Gegenlesart entfällt mit Nr. 1. |
