# Gegenprüfung B: Nachprüfungsfristen Oberösterreich, Tirol, Wien (30. Dezember 2026)

Geprüft gegen die drei Gesetzestexte, ohne Build, ohne RIS, ohne Rechtsprechungssuche. Die Beispiele sind aus den Definitionen nachgerechnet, nicht ausgeführt.
Klasse 1 = falsches Ergebnis, 2 = fehlende Bedingung oder zu weit gehende Aussage, 3 = Text.

## Funde

1. **Klasse 1** · `LandesVergabe/Fristkern.lean` `antragAusgang` (alle drei Länder) · OÖ §§ 3, 4; Tir §§ 9, 10; Wr §§ 18, 19.
   Am Zuschlagstag kommt `amZuschlagstag` (offen), auch wenn die Frist längst abgelaufen ist. Beispiel: `antragsEnde` mit Beginn 2. 6. 2026 elektronisch,
   Zuschlag 20. 6., Antrag 20. 6.: die Frist endete am 12. 6., verspätet steht fest.
   Vorschlag: `amZuschlagstag` nur, wenn der Antragstag die Frist noch wahrt, sonst den Ablauf (`.bis ende`) ausgeben.
2. **Klasse 1** · `vertragsFrist`/`abs9Rechtzeitig`, `abs7Rechtzeitig`, `abs6Rechtzeitig` · OÖ § 16 Abs 10, Tir § 21 Abs 8, Wr § 31 Abs 7.
   Bei Z 2 und `ausnahme = .ja` steht fest, dass die Folgebestimmungen nicht gelten; das Ergebnis ist trotzdem `.offen`
   (`abs9Rechtzeitig .z2 false .ja …`). Vorschlag: `.ja` ergibt `.nein` (oder eigener Ausgang „Abs 2 ff. gelten nicht“), nur `.offen` bleibt offen.
3. **Klasse 1** · `TirVergabenachpruefung/Fristen.lean` `abs7Ende`, Abschnitt „Geltungsbeginn“ · Tir § 28 Abs 4 (alte § 21 Abs 7 Z 2).
   Die alte Z 2 nennt nur Bekanntgaben nach §§ 61/231 BVergG und § 34 BVergGKonz, nicht die unterschwelligen (§§ 66, 237, 37) der heutigen lit b.
   `abs7Rechtzeitig .z2 false .nein` mit Einleitung 3. 9. 2018, Zuschlag und Bekanntgabe 7. 1. 2019, Antrag 1. 3. 2019 ergibt `nein`; bei einer
   unterschwelligen Bekanntgabe greift Z 2 nicht (nach der Lesart des Moduls dann sechs Monate: `ja`). „An der Frist ändert sie nichts“ ist zu weit.
   Vorschlag: Schwellenbereich als Eingabe oder vor dem 1. 3. 2019 für Z 2 ohne Bieter kein Ergebnis; Kopftext berichtigen.
4. **Klasse 1** · `Fragen/VergabeNachpruefungLaender.lean` `frage_oo_bieter_30_tage`, `frage_ti_elektronisch` · § 33 Abs 3 AVG (OÖ § 17a, Tir § 2 Abs 3).
   Die Fragen stellen auf das Einlangen ab („einlangt“ 11. 4.; „Kommt … am 13. Juni“). Der Postlauf zählt nicht: Ein am 1. 4. bzw. 12. 6. zur Post
   gegebener Antrag ist rechtzeitig, die Antwort „Nein“ also falsch. `LandesVergabe.Nachpruefung` nennt das, die Länder-Module verweisen nur auf `Fristkern`.
   Vorschlag: „zur Post geben oder direkt einbringen“ fragen; den Antragstag in den drei Köpfen als Tag der Einbringung bzw. Postaufgabe erklären.
5. **Klasse 2** · `frage_oo_bieter_30_tage` · OÖ § 16 Abs 2, 3 und 9. Die Frage nennt die Antragsart nicht; der Satz setzt `.z3` (Zuschlag ohne
   Zuschlagsentscheidung). Bei Z 1 (nicht an den Bestbieter) gibt es gar keine Nichtigerklärung des Vertrags, die Frist spielt dann keine Rolle.
   Vorschlag: „weil der Zuschlag ohne vorherige Zuschlagsentscheidung erteilt wurde“ in die Frage aufnehmen.
6. **Klasse 2** · `vertragsFrist` (drei Länder) · OÖ § 16 Abs 9, Tir § 21 Abs 7, Wr § 31 Abs 6. `mitteilung` und `bekanntgabe` sind Pflichtdaten.
   Der Fall „keine Mitteilung bzw. Bekanntgabe erfolgt“ ist nicht eingebbar; ein Ersatzdatum liefert ein falsches Ende.
   Vorschlag: `Option Datum`; bei `none` `none`/offen oder die ausgewiesene Lesart.
7. **Klasse 2** · `antragsEnde` (drei Länder) · OÖ § 4 Abs 3, Tir § 10 Abs 3, Wr § 19 Abs 3. Eingabe und Docstring unterscheiden die Ausschreibung nicht; für sie
   ist das ausgegebene Ende zu früh. „Nicht modelliert“ nennt es, der Docstring nicht. Vorschlag: Docstring „nicht für die Ausschreibung“ oder
   an `ausschreibungsEnde` anschließen. Die Begründung „rückwärts gerechnet“ rechtfertigt das Weglassen kaum, der Baustein existiert.
8. **Klasse 2** · `WienVergaberechtsschutz/Fristen.lean` „Geltungsbeginn“ · Wr § 34 Abs 1 und 4. § 34 Abs 1 nennt kein Datum; die Gesamtfassung enthält LGBl 44/2024,
   und nach § 34 Abs 4 gelten für davor eingeleitete Nachprüfungsverfahren die bisherigen Bestimmungen. Das Modell rechnet sie ab Einleitung
   12. 8. 2020 nach heutigem Text, ohne das zu sagen. Vorschlag: Abs 4 nennen (nicht abgeglichen), Datum als Angabe aus den RIS-Metadaten kennzeichnen.
9. **Klasse 2** · „Nicht modelliert“ unvollständig: OÖ § 5 Abs 3, 4, § 8 Abs 6, 7, § 14 Abs 2, 3, Tir § 11 Abs 3, Wr § 20 Abs 4 (Einbringung bei der falschen
   Behörde wahrt die Frist); Tir § 15 Abs 3 und Wr § 25 Abs 3 (Frist für den Antrag auf einstweilige Verfügung; OÖ nennt § 8 Abs 3); in OÖ und Tirol die
   Wiedereinsetzung (§ 33 VwGVG, in Tirol nicht ausgeschlossen; Wien nennt § 16). Vorschlag: nachtragen.
10. **Klasse 3** · `WienVergaberechtsschutz` `entscheidungFeststellung`, `einwendungsEnde`. „Das Gesetz setzt keine Frist“ (Z 1) heißt nur: das WVRG; eine
    allgemeine Entscheidungsfrist des VwGVG (§ 3 WVRG; nicht geprüft) sollte als offen genannt werden. `einwendungsEnde` gibt `none` sowohl für „keine Frist“
    (Zuschlagsbieter) als auch für „unbekannt“; Vorschlag: eigener Ausgang.
11. **Klasse 3** · `Fristkern.lean` Kopf und Docstring: „nicht mehr zulässig“ und „sind zu erheben“ stehen in „…“, sind aber kein Wortlaut; ‚…‘ verwenden.
12. **Klasse 3** · `frage_ti_feststellung`: „Ja“ setzt voraus, dass der Verstoß nicht schon im Nachprüfungsverfahren geltend gemacht werden konnte
    (Tir § 19 Abs 4). Vorschlag: „Ist die Frist noch offen?“ fragen.

## Geprüft und richtig

Tageszahlen und Fristbeginn (10/15, Direktvergabe, Einwendungen samt Wiens Ausnahme), 30-Tage- und Monatsenden samt Wochenendverschiebung, Entscheidungsfristen
(OÖ 2 Monate/10/15 Tage/2 Monate, Tir 2/10/15/4 Monate, Wien 6 Wochen/10/15/Z-Auswahl), Mutwillensstrafen. Die Antworten der sechs Fragen stimmen unter den
Annahmen aus 4, 5 und 12. Der Befund zum Wiener Verweis (§ 22 Abs 3 nennt § 21 Abs 1, Bekanntmachung in Abs 2) trifft zu.

## Erledigung

1. Behoben: `antragAusgang` gibt am Zuschlagstag nach Fristablauf das Ende aus.
2. Behoben: `vertragsRechtzeitig` gibt bei feststehender Ausnahme `nein`.
3. Behoben: Für Z 2 ohne verbliebenen Bieter und mit Bekanntgabe vor dem 1. März 2019 gibt es kein Ergebnis (`altZ2Unklar`).
4. Behoben: Die Fragen stellen auf die Postaufgabe ab; die Länder-Module nennen die Lesart zum Antragstag.
5. Behoben: Die Frage nennt den Zuschlag ohne vorherige Mitteilung.
6. Behoben: `mitteilung` und `bekanntgabe` sind `Option Datum`; ohne Datum kein Ende.
7. Behoben im Doc-Kommentar von `antragsEnde`; die Anfechtung der Ausschreibung bleibt nicht modelliert.
8. Behoben: Wien, Geltungsbeginn nennt § 34 Abs 4 und die Herkunft des Datums.
9. Behoben: ‚Nicht modelliert‘ ergänzt.
10. Behoben: eigener Ausgang `keineFrist`; die allgemeine Frist des VwGVG ist als nicht geprüft genannt.
11. Behoben.
12. Behoben: Die Frage fragt, ob die Frist offen ist.
