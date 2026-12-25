# Gegenprüfung: Kärnten (K-VAG 2010) und Niederösterreich (NÖ Veranstaltungsgesetz)

Umfang: `KtnVAG/{Geltung,Verfahren,Anzeige}.lean`, `NOeVAG/{Geltung,Verfahren,Anzeige}.lean` und die Fragen dazu in
`Fragen/LandesVeranstaltungen.lean`. Zuerst gegen den RIS-Text (Fassung 25. 12. 2026) eigene Antworten und Grenztage, dann
Vergleich mit dem Modell; das frühere Review erst zuletzt gelesen. Kein Lean-Bau, kein neuer Rechtsprechungsabruf.

## Klasse 1: falsche Rechtsfolge

1. **`NOeVAG.Verfahren.verlaesslich7`, § 7 Abs 4 Z 1: „jeweils“ fehlt.** Der Text (`LNO40052137`) endet: „… verurteilt
   worden ist und diese noch nicht getilgt ist oder 2. … rechtskräftig bestraft worden ist **und jeweils** nach der Art der
   strafbaren Handlung ein Missbrauch bei der Durchführung von Veranstaltungen zu befürchten ist.“ „Jeweils“ bezieht die
   Befürchtung auf beide Ziffern; „strafbare Handlung“ ist zudem die Wendung der Z 1. Das Modell verlangt sie nur bei Z 2:
   `verlaesslich7 ⟨4, 0, 0, .nein, .ja⟩ false` gibt `nein`, obwohl kein Missbrauch zu befürchten ist
   (`verlaesslich_grenzen` hält das fest). Der Wortlautauszug im Dateikopf lässt „jeweils“ weg. `Gruende.vorstrafen`
   (§ 12 Abs 1 Z 2) versteht „Vorstrafen mit Missbrauchsgefahr (Verurteilung oder drei Bestrafungen)“ bereits für beide Fälle.
   Kleinste Korrektur: die Bedingung `missbrauchZuBefuerchten` auch auf die Verurteilung anwenden
   (`nicht (und (oder Z1 Z2) missbrauch)`), Beispiele, Befund und Auszug anpassen. Wird die Gegenlesart (nur Z 2) für vertretbar
   gehalten, gehört der Fall Z 1 ohne Befürchtung auf `offen`.

## Klasse 2: Widerspruch oder unehrlicher Ergebnistyp

2. **`KtnVAG.Verfahren.bescheidverlangenRechtzeitig`: `offen`, wo § 33 Abs 2 AVG gilt.** § 15 Abs 8 ist keine
   Entscheidungsfrist der Behörde, sondern die Frist einer Partei für einen Antrag im Verfahren. Annahme 1 begründet das offene
   Ende aber nur für „die Behördenfristen der §§ 12, 15 und 16“. Für die Parteienfrist verschiebt § 33 Abs 2 AVG das Ende:
   Zustellung 26. 2. 2027, verlangt am 30. 3. 2027 ist rechtzeitig, das Modell sagt `offen` (`bescheidverlangen_grenze`).
   Korrektur: `.ja` bis zum verschobenen Ende (Regel `avg33` ohne offenes Intervall), Satz anpassen. Soll die Einordnung als
   verfahrensrechtliche Frist offen bleiben, sie als eigene Lesart nennen.

## Klasse 3: fehlende Prüfung

3. **`NOeVAG.Verfahren.anpassungslehrgangZulaessig`, § 8a Abs 9.** Vor der Vorschreibung ist zu prüfen, ob Berufspraxis oder
   lebenslanges Lernen den wesentlichen Unterschied „ganz oder teilweise ausgleichen“. Diese Voraussetzung fragt das Modell
   nicht: `anpassungslehrgangZulaessig .ja 6` gibt auch bei vollständigem Ausgleich `ja`. Korrektur: Eingabe
   `ausgeglichen : Wertung` (vollständig ausgeglichen schließt den Lehrgang aus; der teilweise Ausgleich ist zumindest im
   Doc-Kommentar zu nennen).
4. **Unmögliche Eingaben.** `veranstalterTauglich _ (some [])` gibt `ja` (juristische Person ohne Vertreter, ohne jede
   Prüfung). `staetteBewilligungsfrei` gibt `true` auch für ein `bewilligtAm` nach dem Stichtag (`Datum.le tag (d + 5 Jahre)`
   prüft nur das obere Ende). Korrektur: leere Liste `offen`; zusätzlich `Datum.le d tag`.

## Klasse 4: Text

5. **`KtnVAG/Anzeige.lean`, Dateikopf:** „§ 16 Abs 4 (nicht modelliert, ändert den Beginn …)“ widerspricht dem neuen Abschnitt
   „Nicht modelliert“ und `KtnVAG.Verfahren.fristbeginn`. Klammer auf den Verweis ändern.
6. **`NOeVAG/Verfahren.lean`, Befund zu § 3 Abs 5:** „entfällt für nachgewiesene Großstätten“ ist zu eng: Auf öffentlichem Gut
   gilt der Ausschluss bei jeder Besucherzahl (`ausschluss_nur_z2` rechnet mit 500). Ebenso die Doc-Kommentare zu
   `gefaehrdung_immer` und `ausschluss_nur_z2`. Besser: „auf öffentlichem Gut oder bei über 10 000 Besuchern, mit Nachweis“.
7. **`KtnVAG/Verfahren.lean`, Befund:** „Gefährliche Einrichtungen werden doppelt so oft geprüft (5 statt 10 Jahre)“ gilt nur,
   wenn die Genehmigung nichts anderes bestimmt (§ 12 Abs 2). Die Annahme dazu nennen.
8. **`frage_ktn_fiktion`:** § 16 Abs 4 verlangt einen „mängelfreien und vollständigen“ Antrag. Frage und Annahmen nennen nur
   „vollständig“. „Mängelfrei“ ergänzen.
9. **`NOeVAG.Verfahren.Gruende.verboten`:** § 12 Abs 1 Z 4 („nach § 2 verboten“) umfasst auch die Verordnung nach § 2 Abs 2;
   `NOeVAG.Geltung.verboten` prüft nur Abs 1. Im Doc-Kommentar sagen.

## Geprüft ohne Fund

§ 8 Abs 3 und 4 K-VAG (24. 12., Karsamstag 13.59/14.00, Karfreitag mit beiden Merkmalen), § 7 Abs 2 lit c, § 3 Abs 1 lit c,
§ 4 Abs 3, § 15 Abs 2, 4, 5 und 7 mit § 16 Abs 4 (Grenztage und Wochentage nachgerechnet; § 32a K-VAG betraf nur die
Fristen des § 12 im Jahr 2020 und berührt die Funktionen ab 2022 nicht), § 1 Abs 4 NÖ (Ziffern und Z 5a), § 2 Abs 1 und
§ 13 Abs 3 und 4 NÖ, § 3 Abs 4 und 5, § 8 Abs 5, § 10 Abs 2 und § 12 Abs 1 NÖ. Die nackten `plusMonate`-Enden in § 8a
(Sonntag 28. 2., Samstag 31. 7. 2027) hat das frühere Review behandelt; sie sind als rechnerisches Ende bezeichnet.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Zwei Lesarten des ‚jeweils‘: Verurteilung ohne befürchteten Missbrauch ergibt `offen`; Auszug, Befund, Lesart 2 und Beispiele angepasst. |
| 2 | `bescheidverlangenRechtzeitig` verschiebt das freie Ende nach § 33 Abs 2 AVG (Frist der Partei). |
| 3 | `anpassungslehrgangZulaessig` hat die Eingabe `ganzAusgeglichen` (§ 8a Abs 9). |
| 4 | Leere Vertreterliste `offen`; eine Bewilligung nach dem Stichtag trägt nicht. |
| 5 bis 9 | Kopf, Befunde, Frage und Doc-Kommentar berichtigt. |
