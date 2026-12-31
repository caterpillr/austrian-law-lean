# Zweitreview RPflG / StAG-DV (p1230-1)

Methode: zuerst Gesetzestext und Fragen ohne Antworten, dann Vergleich mit dem Modell. Kein Build, keine Änderung am Baum; PR.md und reviews/ nicht gelesen.

## Klasse 1 (falsches Rechtsergebnis)
Keine gefunden. Geprüft: Grenzen 14 Tage (2./16./17. 3. 2026), 200 000, 150 000, 100 000 („ab“), 10 000 Euro, 30/10/6 Jahre;
Richtervorbehalte §§ 16, 18, 19, 20–22; Stichtage §§ 45, 46; Z 9 fehlt in NOR40258424; § 17a alt (NOR40187857) wie im Kopf beschrieben.

## Klasse 2 (irreführend)
1. StAGDV/Aufbewahrung.lean, „## Nicht modelliert“ (§ 27 Abs 4): „die Aussagen dieses Moduls gelten nur für Papierunterlagen“ ist zu weit.
   Abs 4 sagt: Von der weiteren Aufbewahrung **schriftlicher** Unterlagen ist abzusehen, soweit sie elektronisch aufbewahrt werden. Für eine
   elektronisch gespeicherte Papierunterlage ist `pflichtAb` nach 30 Jahren also falsch. Richtig: „nur für schriftliche Unterlagen, die nicht
   auch elektronisch aufbewahrt werden“.
2. Fragen/JustizOrganisation.lean, `frage_aufbewahrung_dauer`: „Ja, grundsätzlich“ (30 Jahre Akten) ohne Abs 4. Vorschlag: Satz ergänzen
   („Für Papier gilt das nicht, soweit die Unterlage elektronisch aufbewahrt wird, § 27 Abs 4“).

## Klasse 3 (klein)
3. StAGDV/Aufbewahrung.lean, „## Geltungsbeginn“: „§ 53 Abs 5, 6 und 8 nennen § 27 nur beim Inkrafttreten“ ist unvollständig: § 53 Abs 4
   (BGBl. II Nr. 396/2007, 1. 1. 2008) nennt „§§ … 26 bis 29“, also auch §§ 27 und 28. Am Ergebnis ändert das nichts.
4. Betraege/RPflG.lean, `vermoegen`/`zeileVermoegen`: Die Zahl 15000000 steht als Literal, der Satz bindet an keine Fachfunktion (auch
   RPflG/Wirkungskreis.lean führt sie nur als Literal). Eine Konstante dort (wie `wertgrenzeCent`) verwenden. Die Zeile selbst ist richtig.
5. Fragen, `frage_verlassenschaft_unternehmer`: „Ob bäuerliche Liegenschaften … dazukommen … ist offen“ klingt, als wäre beim Unternehmer
   etwas offen; dort entscheidet immer der Richter. Der zweite Satzteil (`.offen`) betrifft einen Nicht-Unternehmer. Text: „Ist der Erblasser
   kein solcher Unternehmer und die Frage der bäuerlichen Erbteilung ungeklärt, ist es offen.“
6. Fragen, `frage_verlassenschaft_wert`: Entweder-oder-Frage mit „Nein, …“ beantwortet; besser „Entscheidet dann der Rechtspfleger?“.
7. RPflG/Vorstellung.lean: `kalender2026` enthält nur Feiertage 2026/2027, die Funktionen nehmen aber jeden Zustelltag ab 1986. Beispiel:
   Zustellung 11. 12. 2025 ergibt festes Ende 25. 12. 2025 (Feiertag) und `nein` für den 29. 12. 2025. Im Kopf nennen (nur 2026/2027) oder
   `argKalender` empfehlen.
8. RPflG/Wirkungskreis.lean, `AllgemeineVorbehalte.auslaendischesRecht` und Verlassenschaft.`auslaendischesRecht`: Rechtsfrage als `Bool`
   (AGENTS.md verlangt `Wertung`). Ergebnis bei gegebener Eingabe richtig.
9. Fragen, `frage_aufbewahrung_berichte`: Zitat „(Abs 3 Z 2 lit c)“ ohne „§ 27 StAG-DV“.

## Ohne Befund
Zitate (stichprobenweise gelesen) stimmen mit dem Text; Sätze halten, was die Docstrings sagen; alle Fragen beginnen mit Ja/Nein;
Zeile in site/beitraege/fristen/RPflG.md und die zwei Betragszeilen überzeichnen nicht.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1, 2 | behoben: § 27 Abs 4 richtig beschrieben, in der Antwort genannt |
| 3, 5, 6, 9 | behoben: Kopf und Fragen |
| 4 | behoben: `vermoegensgrenzeCent` |
| 7 | im Kopf von `RPflG.Vorstellung` genannt |
| 8 | offen gelassen: die Anwendung ausländischen Rechts ist als festgestellte Eingabe geführt |
