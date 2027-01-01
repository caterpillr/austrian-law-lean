# Review 1. 1. 2027: Wald- und Weidenutzung (Burgenland ForstAusfG, Kärnten K-LFG)

Geprüft: `BgldForstAusfG/{Waldteilung,Windschutz,Strafe}.lean`, `KrntLFG/{Teilung,Wildbach}.lean`, `Fragen/WaldWeideBgldKrnt.lean` gegen die
RIS-Volltexte und die Entscheidungstexte der Auftragsdatei. Nur gelesen, nichts gebaut. Grenzen (1 ha, 50 m, 20/21 m, 299/300 cm, 42 Tage,
31. 12., Beträge) und die Zuordnung in § 23 stimmen.

## Klasse 1: falsches Ergebnis oder falsche Lesart

1. `KrntLFG/Teilung.lean` `mindestflaecheM2`/`teilstueckWert`, Frage `frage_krnt_schmal_offen`: 39 m ergibt `offen`. § 1 Abs 2 bestimmt das
   Mindestausmaß selbst: „muß - bei einer durchschnittlichen Breite von mindestens 40 m - 1 ha betragen“. Ein 39 m breiter Streifen erreicht es
   nicht. LVwG Kärnten KLVwG-1788/2/2021 spricht vom »Mindestausmaß von 40 m und der Mindestgröße von 1 ha« (Zurückweisungsbeschluss).
   Ändern: unter 40 m `verboten` (oder die Gegenlesart mit diesem Beleg ausdrücklich führen); Frage, Befund und Sätze nachziehen.
2. `Waldteilung.lean` `ausnahmeZuBewilligen`/`pruefen`: auch bei sieben `nein` ist das Ergebnis `offen`. § 2 hat kein „insbesondere“: „hat
   Ausnahmen von § 1 Z 2 zu bewilligen, wenn“ 1 bis 7, und § 1 sagt „nur gestattet, wenn“. Ändern: alle Ziffern `nein` ergibt `nichtGestattet`.
3. `KrntLFG/Teilung.lean` `gesamt`: gibt nie `.verboten` zurück, auch bei sechs `nein` nur `offen`, obwohl der Docstring von `.verboten` das
   Gegenteil beschreibt. § 1 Abs 1 „ist verboten“ steht fest; offen ist nur die Ausnahme (§ 2 Abs 1: „auf Antrag ... mit Bescheid“). Ändern:
   Ergebnis trennen (verboten, Ausnahme offen) und den Antrag als Voraussetzung oder Annahme nennen.
4. Frage `frage_krnt_ausnahme_rodung`: „rechtskräftige Rodungsbewilligung“. § 2 Abs 2 lit a Z 1: „rechtskräftige dauernde Rodungsbewilligung“;
   eine befristete reicht nicht. „dauernde“ ergänzen; Z 2 (angemeldete dauernde Rodung) nennen.
5. Frage `frage_krnt_lagerung_nicht_verboten` und Befund 1 in `Wildbach.lean`: „keine Verklausung zu erwarten“, Schäden „drohen“ nicht. § 4 Abs 2
   verlangt mehr: „keine Verklausungen entstehen können und die Beschädigung ... ausgeschlossen erscheint“. Wortlaut übernehmen.
6. `Wildbach.lean` `lagerungVerboten`: die Ausnahme in § 4 Abs 1 („abgesehen von Holzlagerungen im Zuge von Bringungen“) fehlt; eine solche
   beeinträchtigende Lagerung ergibt `ja`. Eingabe ergänzen (die Annahme „`beeintraechtigt` soll sie nicht erfassen“ verdreht die Tatfrage).

## Klasse 2: unbelegte Behauptung oder falsches Zitat

7. `KrntLFG/Teilung.lean` Kopf, Rechtsprechung: der Satz zum Miteigentum steht nicht bei VwGH Ro 2020/10/0008 (dieser: »kein subjektives Recht auf
   grundbücherliche Durchführung eines Realteilungsbeschlusses«), sondern bei VwGH 10. 11. 1981, 81/07/0126, ECLI:AT:VWGH:1981:1981070126.X01.
8. Ebenda zu 81/07/0142: „das stützt `offen` bei schmalen Streifen“ trägt der Rechtssatz nicht (nur: Mindestausmaß gilt für neue Teilstücke).
   Auch die Frage („Dann gilt das Forstgesetz 1975 (§ 15 Abs 1)“) ist aus den Quellen nicht belegt. Streichen (siehe 1).
9. `KrntLFG/Teilung.lean` „Nicht modelliert“: „Interesse … überwiegt erheblich“ ist kein Wortlaut; § 2 Abs 1: „erheblich überwiegt“.
10. `Waldteilung.lean`: „§ 2 Abs 2“ (Annahmen, Struktur, Docstrings) gibt es nicht; § 2 hat nur Z 1 bis 7. „Sagt ‚wenn‘ und nicht ‚nur wenn‘“
    und „Aufzählung ist nicht abschließend“ sind nicht belegt (siehe 2).
11. `Waldteilung.lean` Modultabelle nennt `mindestmass_grenze`; es gibt nur `mindestmass_grenze_flaeche` und `…_breite`.
12. `Windschutz.lean` `anmeldungRechtzeitig`: die COVID-19-Hemmung ist durch keine Quelle des Pakets belegt; zugleich antwortet die Funktion für
    Tage vor dem 29. 10. 2024, obwohl ältere Fassungen „nicht gelesen“ sind. Fristfunktion an `fassungAb` binden, Sonderfall dann streichen.

## Klasse 3: Wortlaut und Stil

13. Frage `frage_bgld_mindestgroesse`: „kann Ausnahmen bewilligen“; § 2: „hat ... zu bewilligen“.
14. `Waldteilung.lean` Struktur: Z 3 ohne „im selben Eigentum befindlichen angrenzenden“; Docstring `gestattet` ist verdreht („die betroffenen
    Waldflächen nicht betroffen sind“). `Teilung.lean` `rodung`: „Teilung entlang der ... Grenzen“ (lit a) fehlt.
15. `Strafe.lean`: Befund zu lit a Z 1 (Auflassung) zitiert `lagerung_obergrenze` (Z 4). § 15 Abs 2 (keine Mitwirkungspflicht für Bundesheer,
    Bundespolizei, Zoll, Gemeindewache, Verkehrsunternehmungen) berührt `waldbrandHilfe` und fehlt unter „Nicht modelliert“.
16. `Wildbach.lean`: `strafrahmenAm` gibt heute (1. 1. 2027) `none`, obwohl § 15 laut Index seit 1979 unverändert ist (Grenze 2. 1. 2027 überdenken).
    „Die 14 Treffer ... betreffen Teilung und Beseitigung“: 14 sind die VwGH-Treffer; die Beseitigung betrifft ein LVwG-Erkenntnis.

## Erledigung

Das Paket wurde auf das Burgenland beschränkt (Kärnten zurückgestellt, siehe PR-Text). Die Befunde zu Kärnten sind für ein späteres Paket offen.

| Befund | Erledigung |
|---|---|
| Kl. 1 (a) K § 1 Abs 2, 39 m | Kärnten zurückgestellt; offen |
| Kl. 1 (b) Bgld § 2 abschließend? | Lesart: der Text sagt „wenn“, nicht „nur wenn“; abschließend ist nicht belegt. Nun als offen benannt (Waldteilung.lean, Annahmen und § 2-Doku). Ergebnis unverändert |
| Kl. 1 (c) K `gesamt` ohne `verboten` | Kärnten zurückgestellt; offen |
| Kl. 1 (d) Frage Rodung „dauernde“ | Kärnten zurückgestellt |
| Kl. 1 (e) Lagerung „nicht zu erwarten“ | Kärnten zurückgestellt |
| Kl. 1 (f) Bringungs-Ausnahme § 4 | Kärnten zurückgestellt |
| Kl. 2 Miteigentum-Rechtssatz falsch zugeschrieben | Kärnten zurückgestellt (im Bgld-Paket nicht verwendet) |
| Kl. 2 „nicht abschließend“ unbelegt | Bgld: als Lesart benannt (Waldteilung.lean) |
| Kl. 2 Modultabelle nennt `mindestmass_grenze` | Bgld: behoben (`mindestmass_grenze_flaeche`) |
| Kl. 2 Anmeldung antwortet vor `fassungAb` | Bgld: Doku ergänzt, Fassung des Abs 5 nicht gesondert gelesen |
| Kl. 3 Satz 2 § 9 nicht zugeordnet | Bgld: `@key p9/abs2/satz2` gesetzt |
| Kl. 3 weitere (Strafe-Befund, `strafrahmenAm`, „14 Treffer“) | Strafe-Befund bereits korrigiert; `strafrahmenAm` gehört zu Kärnten |
