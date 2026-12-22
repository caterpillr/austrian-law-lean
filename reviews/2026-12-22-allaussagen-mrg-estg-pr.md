# Review: Allaussagen zu §§ 45 bis 46b MRG und Gesamtdeckel der Erstattung (§ 33 Abs 8 EStG 1988)

Geprüft: `MRG/BestimmungenBestehendeMietvertraegeAllaussagen.lean`, `EStG/ErstattungGesamt.lean`, `Fragen/MietAltvertraege.lean`, `Fragen/ErstattungGesamt.lean` gegen die Definitionen in `MRG/BestimmungenBestehendeMietvertraege.lean` und `EStG/Absetzbetraege.lean` und den Normtext im Zwischenspeicher (`NOR40080543`, `NOR40080544`, `NOR40080545`, `NOR40021896`, `NOR40279893`, für 2027 `NOR40279911`). Kein RIS-Abruf, kein Build, kein Mutationstest; Gegenbeispiele sind aus den Definitionen und vorhandenen Sätzen abgelesen. Übergangsrecht (Art. II des BGBl. Nr. 800/1993) nicht gelesen. Kein Code geändert.

## Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Keine. Die Grenzen von § 45 (vor dem 1. März 1994, bisher unter dem Betrag), § 46 Abs 2 (höchstens die Schwelle, bisher niedriger), § 46b Satz 3 (Rest 50 ab, ab 51 auf) und § 33 Abs 8 Z 5 EStG stimmen.

## Klasse 2 (direkte sachliche Widersprüche)

1. **‚Geschäftsräumlichkeit immer wie Kategorie A‘ widerspricht § 45 Abs 2.** `satz45_betrag_geschaeftsraum` (Docstring) und Modulkopf der Allaussagen (‚eine Geschäftsräumlichkeit wird immer wie Kategorie A behandelt‘; ebenso ‚Für alle Eingaben gibt es genau dann `.auf x`‘ zu `anhebung45_auf_gdw`). Wahr ist das nur für die Tabelle und die Funktion `anhebung45`, die Abs 2 nicht kennt. Liegt der zulässige Zins unter der Schwelle, gilt „abweichend von Abs. 1“ Abs 2. Gegenbeispiel: `anhebung45` gibt für eine Geschäftsräumlichkeit mit bisher 1,00 Euro `.auf 175`, `anhebung45Geschaeft` mit zulässig 1,50 Euro dagegen `.bisherNichtNiedriger`. Vorschlag: Docstring auf ‚im Betrag der Tabelle des Abs 1 wie Kategorie A‘; im Kopf beim Punkt zu Abs 1: ‚für Geschäftsräumlichkeiten gilt `anhebung45` nur, wenn der zulässige Zins die Schwelle erreicht; sonst Abs 2 (`anhebung45Geschaeft`)‘.
2. **`Fragen/MietAltvertraege.lean`, `altvertrag_kategorie_b_anhebung`: ‚Ja, auf … 1,32 Euro‘.** Die Frage nennt keinen Stichtag und fragt, worauf angehoben werden kann. § 45 Abs 1 Satz 2 valorisiert die Beträge; die Antwort sagt selbst, dass der Betrag der Kategorie B seit 1. Juli 2023 2,23 Euro ist. Die führende Zahl ist damit für heutige Leser falsch, und der Satz beweist nur sie. Vorschlag: Antwort ‚Ja, auf den valorisierten Betrag, nach der letzten im RIS-Text genannten Anmerkung 2,23 Euro‘, Satz mit `betraegeAb2023` (`= .auf 223`); die 1,32 Euro als Nebensatz. Alternativ die Frage ausdrücklich auf die Zahlen des Gesetzestextes beschränken.

## Klasse 3 (überzogene Behauptungen, fehlende Voraussetzungen)

3. **‚Jeder Jahresschritt beträgt gleich viel‘** (`zinsFuenfzehntel_schritt`, Docstring und Modulkopf). § 46a Abs 2 verlangt eine Valorisierung des fehlenden Betrags nach § 16 Abs 6; die Schritte sind dann nicht gleich. Das Modul nennt die Valorisierung nur unter ‚Nicht bewiesen‘. Vorschlag: bei der Behauptung selbst ‚ohne die Valorisierung nach § 16 Abs 6, die das Modell nicht abbildet‘.
4. **‚Bis dahin steigt der Zins streng‘** (Modulkopf, Punkt Fünfzehntel). Der Satz davor setzt nur ‚bisher nicht über dem angemessenen‘ voraus; `zinsFuenfzehntel_streng` braucht `bisher < angemessen`. Bei Gleichheit steigt nichts. Der Halbsatz wiederholt zudem die Aussage ‚er ist positiv‘. Vorschlag: streichen.
5. **Kein Veranlagungsjahr bei der Erstattung** (`frage_avab_und_sv_zusammen`, `einzeln_gegen_gesamt`, Befunde in `EStG/ErstattungGesamt.lean`). 612 Euro AVAB und Deckel 1 300 Euro (496 und 804) sind die Werte 2026; für 2027 gelten 626, 508 und 823 Euro. Der Wortlaut des Abs 8 ist in der Fassung ab 2027 gleich. Vorschlag: in Frage und Befund ‚Veranlagung 2026‘; in der Annahme auch den Anspruch auf den Zuschlag nennen, ohne den der Deckel nicht 1 300 Euro ist.
6. **‚Heute gelten die valorisierten Beträge … ab 1. Juli 2023‘** (`altvertrag_kategorie_b_anhebung`). Belegt ist nur, dass die Anmerkung im gespeicherten RIS-Text mit 1. Juli 2023 endet; § 16 wurde seither geändert (`MRG/Mietzins.lean` nennt das 5. MILG), eine spätere Verlautbarung ist nicht geprüft. Vorschlag: ‚letzter im RIS-Text genannter Betrag‘ statt ‚heute gelten‘ (zusammen mit Fund 2).

## Klasse 4 (kleinere Unschärfen)

7. **‚Bleibt es beim bisherigen Zins‘** (`zins46_abs1_schuetzt`, Docstring; `minderjaehriges_kind_schuetzt`, Antwort). Abs 1 erlaubt den Zins, den der Vermieter ohne den Eintritt begehren dürfte; die Antwort sagt das zwei Sätze später selbst. Vorschlag: ‚keine Erhöhung wegen des Eintritts‘. Unter ‚Angenommen‘ ist nur der Eintritt der Tante unterstellt, nicht der des Kindes nach § 14.
8. **Entfaltungen.** `zins46_abs1_schuetzt` folgt allein aus der Definition (`simp [zins46, h1]`), ist nicht so gekennzeichnet und steht in der Modultabelle. Ebenso ungekennzeichnet: `anhebung45_abbruch_vor_zins`, `anhebung45_nicht_erfasst`, `satz45_betrag_geschaeftsraum`, `zinsFuenfzehntel_vor_beginn`, `wirkung46b_ohne_schriftform`, `wirkung46b_kein_verlust_gdw`. Vorschlag: als Entfaltung ausweisen; in der Tabelle statt `zins46_abs1_schuetzt` etwa `zins46_schwelle_mono`.
9. **‚Anhebungsjahr‘** (`zinsFuenfzehntel_vor_beginn`, Modulkopf) ist das Todesjahr bzw. Jahr des Begehrens, nicht das erste Jahr mit Anhebung; so benennen. Im Beispiel zu `zinsFuenfzehntel_schritt` sind die 450 Fünfzehntelcent (30 Cent); die Einheit fehlt.
10. **`frage_avab_und_sv_zusammen`:** ‚das ist in keiner Lesart mehr‘ ist unverständlich; gemeint ist ‚mehr als 1 612 Euro ergibt keine der beiden Lesarten‘.
11. **Offen:** Die Judikatur-Abfrage zu § 33 Abs 8 ist nicht gelaufen (im Modul ausgewiesen). Die Docstrings von `avabErstattungCent` und `svRueckerstattungCent` in `EStG/Absetzbetraege.lean` nennen die Einzelbegrenzung weiter ohne Hinweis auf die zweite Lesart; ein Verweis auf `EStG.ErstattungGesamt` genügt.

## Geprüft und in Ordnung

`anhebung45_auf_erhoeht`, `anhebung45_auf_mono`, `satz45_betrag_le_a`, `satz45_betrag_kategorien_geordnet`, `anhebung45_geschaeft_zweidrittel_gdw` und `abs2_kann_ueber_abs1_liegen` (Lesart und Beschränkung auf `grundbetraege` ausgewiesen), `zins46_erhoehung_gdw`, `zins46_ersatz_nur_hinderung`, `zins46_schwelle_mono`, die Rundungssätze, `erstattungGesamt_le`, `erstattungEinzeln_le_doppelt`, `erstattungGesamt_eq_einzeln_gdw`, `erstattungGesamt_mono` und die Rechnungen der Beispiele. Alle Fragen beginnen mit Ja, Nein oder Offen. Die Wortlautzitate zu § 33 Abs 7 und Abs 8 stimmen. Kein Satz hat eine unerfüllbare Voraussetzung.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Kopf und Docstring von `satz45_betrag_geschaeftsraum` auf die Tabelle des Abs 1 eingeschränkt, Vorrang von Abs 2 genannt, als Entfaltung ausgewiesen. |
| 2, 6 | `altvertrag_kategorie_b_anhebung` antwortet mit dem letzten im RIS-Text genannten Betrag (2,23 Euro, `betraegeAb2023`); der Satz beweist diesen; dass seither nichts Höheres verlautbart ist, steht als nicht geprüfte Annahme da. |
| 3 | Valorisierung nach § 16 Abs 6 bei der Behauptung genannt (Kopf und Docstring). |
| 4 | Halbsatz gestrichen. |
| 5 | „Veranlagung 2026“ in Frage und Befund, Voraussetzung des Zuschlags als Annahme. |
| 7 | „keine Erhöhung wegen des Eintritts“; Eintritt des Kindes nach § 14 als Annahme genannt. |
| 8 | Die genannten Sätze als Entfaltung ausgewiesen; in der Modultabelle `zins46_schwelle_mono` statt `zins46_abs1_schuetzt`. |
| 9 | „Anhebungsjahr“ erklärt, Einheit im Beispiel ergänzt. |
| 10 | Satz umformuliert. |
| 11 | Judikatur-Abfrage bleibt offen und ausgewiesen. Docstrings in `EStG/Absetzbetraege.lean` nicht geändert: dieser Beitrag ändert dort nichts. |

Nachtrag zu Fund 11 (22. 12. 2026): Die LStR 2002 Rz 811 bis 811g sind gelesen; Rz 811a und 811e stehen im Modulkopf und im Richtlinienregister. Sie behandeln das Zusammentreffen beider Erstattungen nicht, die Frage bleibt offen.
