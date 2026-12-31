# Review 2026-12-30: Bauprodukte-Strafbestimmungen Burgenland § 26, NÖ § 24, Steiermark § 23

**Geprüft:** die drei RIS-Volltexte (Straf-, Inkrafttretens-, Übergangsbestimmungen), `INDEX.md` (Fassungsdaten), `BauprodukteLaender/Gemeinsam.lean`, die drei `Strafen.lean`, `Fragen/BauprodukteLaender.lean`, `PRUEFBLATT.md`. Ohne RIS-Abfrage, ohne Build. Ziffern (Bgld 1–23, NÖ 1–29 und 26a, Stmk 1–31), Beträge, Zuflusslisten, Verfallslisten (bis auf 26a) und Geltungsdaten stimmen.

## Funde

**1 (Klasse 1) `NOeBauprodG.Strafen.verfallFaehig` (`z26a => false`), mit `zufluss` widersprüchlich.** § 24 Abs 6: „Z 1 bis 7, 10, 17 bis 20, 22, 23 oder 25 bis 29“; Abs 5: „Z 9 bis 29“. Z 26a steht zwischen 26 und 27. Das Modell zählt 26a bei Abs 5 in den Bereich, bei Abs 6 aber nicht in den gleich gebauten Bereich „25 bis 29“. „Abs 6 nennt sie nicht“ gilt für Abs 5 genauso. Ändern: `.z26a => true` (gleiche Lesart wie Abs 5) oder in beiden Fällen `.offen` mit benannter Lesart; Befund, Docstrings, `noebauprodg_verfall_nur_faehige` und Kopf nachziehen.

**2 (Klasse 1) `NOeBauprodG.Strafen.ergebnis`: `gerichtlich` wird vor Datum und Ziffer geprüft.** `ergebnis ⟨2015,1,1⟩ (.n 1) true` und `ergebnis ⟨2026,1,1⟩ (.n 99) true` geben `gerichtlichStrafbar`. Das ist eine Aussage nach der heutigen Fassung für eine ungelesene Fassung bzw. für keine Ziffer, gegen „Taten vor dem 29. 6. 2023 sind `nichtGeregelt`“. Ändern: erst Datum und Ziffer, dann Subsidiarität; je ein Satz dazu.

**3 (Klasse 1) Dauerdelikt fehlt in allen Modulen.** Bgld § 26 Abs 4: „Übertretungen nach Abs. 1 sind, soweit der dadurch geschaffene rechtswidrige Zustand anhält, Dauerdelikte.“; Stmk § 23 Abs 4: „Die Verwaltungsübertretungen gemäß Abs. 1 gelten als Dauerdelikte.“ Es gibt keine Definition und keinen Satz. Trotzdem nennen die Modultabellen (Bgld, Stmk) und das Prüfblatt (§-Zeilen) „Dauerdelikt“ als modelliert, und „Nicht modelliert“ nennt bei Bgld nur Abs 4 Satz 2. Ändern: je Land eine kleine Funktion (Bgld mit Eingabe „Zustand hält an“, Stmk ohne Bedingung, NÖ `none`) oder überall als nicht modelliert ausweisen.

**4 (Klasse 2) NÖ-Kopf, `## Befunde`:** `dauerdelikt_nicht_geregelt` gibt es nicht; „Das Modell gibt dazu keine Aussage (…)“ verweist ins Leere. Satz anlegen (siehe Fund 3) oder Verweis streichen. Im Prüfblatt steht für NÖ § 24 „Dauerdelikt“, obwohl das Gesetz keine Regel hat.

**5 (Klasse 2) Bgld-Kopf, „Nicht modelliert“:** „Abs 1 Z 22 (Baustoffliste ÖE und ETA)“ ist falsch. Z 22 lautet „den Verpflichtungen nach Art. 3 bis 6 oder Art. 11 Abs. 13 der Verordnung (EU) Nr. 2017/1369 nicht nachkommt“ (Energieverbrauchskennzeichnung).

**6 (Klasse 2) Sätze beweisen weniger als die Prosa.** (a) `bgldbauprodg_verfall_nur_faehige` und `stmkbauprodg_verfall_nur_faehige` prüfen nur `.ja` und `.offen`, nicht den einzig entscheidenden Fall `.nein`; der Befund sagt „nie“. (b) `noebauprodg_verfall_nur_faehige`: für 26a ebenfalls ohne `.nein`, der Befund sagt „bei Ziffer 26a nie“. (c) `noebauprodg_rahmen_alle_ziffern`: Docstring „1 bis 29 und 26a“, der Satz enthält 26a nicht. (d) `frage_noe_ohne_ce` antwortet auch zum Zufluss, der Satz prüft nur den Rahmen. Ändern: `∀ s : Wertung` bzw. die fehlende Konjunktion.

**7 (Klasse 2) `Gemeinsam.lean` Kopf:** „Dort gibt das Modell für Taten vor diesem Datum `nichtGeregelt` aus, nie einen Rahmen der neueren Fassung.“ `verfall` und `zufluss` haben in allen drei Modulen kein Datum und antworten für jede Tatzeit nach der heutigen Fassung. Entweder Datum ergänzen oder den Satz auf `ergebnis` beschränken und die Annahme in den Docstrings nennen.

**8 (Klasse 2) Prüfblatt § 1, falsche Zeilen `ohne Wirkung` (gegen das Gesetz nachgeprüft):**
- NÖ § 7: Z 12 „der Verpflichtung des § 7 Abs. 5 zuwiderhandelt“.
- NÖ Anl. 1: Z 13 „nicht dem Muster der Anlage zu diesem Gesetz entspricht“; Stmk Anl. 1: Z 13 „Muster der Anlage 1“.
- Stmk § 12: Z 6 „einer für dieses Bauprodukt erteilten Bautechnischen Zulassung“ (bei Bgld § 15 und NÖ § 12 richtig erfasst).
- Bgld § 25a: Z 23 „ausgenommen Entscheidungen nach § 25a“.
- Stmk § 26a: Abs 4 liefert das Datum 15. 7. 2023, gehört als „ändert ein Ergebnis (Inkrafttreten)“ geführt.
Die gleichlautende Sammelbegründung sollte Zeile für Zeile durchgesehen werden.

**9 (Klasse 2) Stmk `## Befunde`:** „davor war dieser Zufluss nicht geregelt“ betrifft eine ungelesene Fassung; streichen (belegt ist nur, dass Z 30 und 31 neu sind). Ebenso Prüfblatt 1b „sowie Abs 5 kamen … hinzu“: Abs 5 wurde neu gefasst, § 26a Abs 2 und 4 belegen kein erstmaliges Einfügen.

**10 (Klasse 3)** Stmk `## Befunde` „teilt die Ziffern dreifach“: es sind zwei Empfänger (drei Blöcke).
**11 (Klasse 3)** `Gemeinsam.lean` „Übergangsbestimmungen der Länder, Abs 1 und 2“: Bgld hat keine für anhängige Verfahren, NÖ § 26 Abs 1 und 5, Stmk § 24 Abs 1 und § 24a.
**12 (Klasse 3)** „Die Abfrage nach § … ist beim Reader.“ (drei Modulköpfe) ist Arbeitsjargon; besser „Rechtsprechung zu § … noch nicht abgefragt“.
**13 (Klasse 3)** `verfall` gibt für Nicht-Ziffern (Bgld 99, NÖ `.n 30`) `.nein` statt „nicht geregelt“, `rahmenZ` dagegen `none`. „Mindestens 2 500“ (`frage_bgld_ohne_ce`) gilt ohne VStG § 20; in „Nicht modelliert“ steht nur § 19.

## Schritt 1 (ohne Modell ermittelt) zum Vergleich

| Punkt | Burgenland | Niederösterreich | Steiermark |
| --- | --- | --- | --- |
| Ziffern, Rahmen | 1–23: 2 500 bis 50 000 | 1–29, 26a: bis 50 000 | 1–31: bis 50 000, Z 24 bis 14 000 |
| Verfall (wenn nicht gesichert) | 1, 3–14, 18, 19, 21 | 1–7, 10, 17–20, 22, 23, 25–29 (mit 26a) | 1–7, 17–20, 22, 23, 25–29 |
| Zufluss | alle OIB | 1–8 OIB; 9–29 Land | 1–8, 30, 31 OIB; 9–29 Land |
| Dauerdelikt | soweit Zustand anhält | keine Regel | alle |
| heutige Fassung ab; Altfälle | 26. 9. 2024; keine Regel | 29. 6. 2023; § 26 nur anhängige Verfahren (2014, LGBl 33/2021) | 15. 7. 2023; § 24a: am 30. 10. 2019 anhängige Verfahren |

Grenzfälle: (1) Bgld 25. 9. 2024 alte Fassung, Modell ✓; (2) Bgld 26. 9. 2024 heutiger Rahmen ✓; (3) Stmk Z 30 am 14./15. 7. 2023 nein/ja ✓; (4) NÖ 26a ungesichert: Verfall möglich, Modell `nein` ✗ (Fund 1); (5) NÖ 2015, gerichtlich: nicht geregelt, Modell `gerichtlichStrafbar` ✗ (Fund 2). Prüfblatt § 4: die Zeilen stimmen mit dem Code; 26a fehlt.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | NÖ `verfallFaehig .z26a = true` als benannte Lesart (wie Abs 5); Befund, Kopf und `noebauprodg_verfall_nur_faehige` angepasst. Nachtrag: `verfall` antwortet für 26a `offen`, wenn nicht gesichert ist, und `nein`, wenn gesichert ist. |
| 2 | NÖ `ergebnis`: Geltungsbeginn und Ziffer zuerst, dann Subsidiarität; Satz `noe_gerichtlich_nach_pruefung`. |
| 3 | `dauerdelikt` als Funktion: Bgld mit Eingabe `zustandHaeltAn` (nur Ziffern 1 bis 23, Satz `bgld_dauerdelikt_zustand`); Stmk ohne Bedingung für 1 bis 31 (`stmk_dauerdelikt_alle`); NÖ ohne Funktion (keine Regel). Prüfblatt Tabelle 4 ergänzt. |
| 4 | Verweis auf nicht existierende Funktion in NÖ-Befunden gestrichen. |
| 5 | Bgld Z 22 als Energieverbrauchskennzeichnung (VO (EU) Nr. 2017/1369) korrigiert. |
| 6 | Verfallsätze prüfen jetzt `ja`, `nein`, `offen`; `rahmen_alle_ziffern` (NÖ) schließt 26a ein; `frage_noe_ohne_ce` prüft auch den Zufluss. |
| 7 | Geltungsbeginn-Satz in `Gemeinsam.lean` präzisiert: nur `ergebnis` prüft das Datum; `verfall`, `zufluss`, `dauerdelikt` sind Annahme des Aufrufers. |
| 8 | Prüfblatt Tabelle 1 neu erzeugt: NÖ § 7 (Z 12), Anlage 1 (Z 13, NÖ und Stmk), Stmk § 12 (Z 6), Bgld § 25a (Z 23), Stmk § 26a (Inkrafttreten). |
| 9 | Stmk-Befunde: „zwischen zwei Empfängern“; Hinweis auf eine ungelesene Fassung gestrichen; Prüfblatt 1b präzisiert. |
| 10 | Stmk „dreifach“ → „zwischen zwei Empfängern“. |
| 11 | Übergangsbestimmungen je Land benannt (Bgld keine, NÖ § 26 Abs 1 und 5, Stmk § 24 Abs 1 und § 24a). |
| 12 | „Die Abfrage ist beim Reader“ → „Rechtsprechung noch nicht abgefragt (RIS-WANT)“. |
| 13 | Nicht geändert: `verfall` gibt für Nicht-Ziffern `nein` (keine Befugnis), im Docstring benannt. VStG § 20 (Milderung) in Nicht modelliert ergänzt. |
