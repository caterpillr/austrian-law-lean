# Review: Pflanzenschutz Wien und Salzburg (Bescheinigung, Aufzeichnungen, Beschlagnahme), 31. 12. 2026

**Ergebnis:** Kein Fund der Klasse 1 oder 2. Die Antworten und Grenztage der Fragen stimmen mit meiner vorab aus dem Gesetzestext
gezogenen Lösung überein (Wien 31. Jänner 2029 offen, Salzburg nein; vier Wochen ab 1. Juni 2027 bis 29. Juni; Wiener Verlängerung
ohne Kurs nein). Die Änderungen an den beiden `Verwendung.lean` sind berechtigt: Sie ersetzen überholte „nicht modelliert“-Angaben
durch Verweise auf die neuen Module, der Code bleibt gleich.

Geprüft: §-Texte im Zwischenspeicher, § 12 Wr. PSMG, § 29 Sbg. PSMG, LGBl. Wien 44/2026, DVO (EU) 2023/564 Art 3 und 2025/2203.
`gazette.py` (seit 1. 11. 2026): Wien nur LGBl. 44/2026 (eingearbeitet), Salzburg nichts. `tools/zitate.py` für die fünf neuen
Module: OK. Lean nicht gebaut.

## Klasse 3

1. `AustrianLawLean/WrPSMG/Aufzeichnungen.lean`, `Eintrag.vollstaendig` (`@key p5/abs2`): Der Name und „Ist die Aufzeichnung
   vollständig?“ sagen mehr als geprüft wird. § 5 Abs 2 verlangt „zumindest“ lit a bis d und dazu: „Die in der Durchführungsverordnung
   (EU) 2023/564 … normierten Anforderungen sind ab 1. Jänner 2026 einzuhalten.“ Deren Anhang verlangt weitere Angaben; ein Eintrag
   mit `true` kann also den § 5 Abs 2 verletzen. Vorschlag: in `grundangabenVorhanden` umbenennen (oder im Docstring ausdrücklich:
   `true` heißt nur, dass lit a bis d dastehen; die Angaben nach der Verordnung sind nicht geprüft).
2. `AustrianLawLean/WrPSMG/Massnahmen.lean`, `beschlagnahmeInKraft` (Docstring und Beispiel mit Bescheid 5. Juli 2027): Die Funktion
   heißt laut Docstring „Ist die vorläufige Beschlagnahme … noch in Kraft?“, gibt bei rechtzeitigem Bescheid aber wegen des Bescheids
   `ja` und bei verspätetem `nein`. § 10d Abs 2 sagt nur, dass die vorläufige außer Kraft tritt, nicht, dass ein verspäteter
   Beschlagnahmebescheid wirkungslos ist. `nein` darf daher nicht als „die Mittel sind frei“ gelesen werden. Vorschlag: bei
   verspätetem, schon erlassenem Bescheid ab seinem Tag `.offen`, oder den Docstring auf die vorläufige Beschlagnahme beschränken
   und den verspäteten Bescheid unter „Nicht modelliert“ nennen.
3. `Massnahmen.lean`, `beschlagnahme_ohne_bescheid_erloschen` (Befund und Modultabelle): Die Voraussetzung `h` ist schon der Wert,
   den die Definition bei `bescheid = none` zurückgibt; der Satz entfaltet nur die Definition und beweist nichts über vier Wochen
   (AGENTS.md: kein solcher Satz als Schlüsselsatz). Vorschlag: Satz mit Datumsbedingung (etwa `t` nach dem spätest möglichen Ende
   von `d + 28`) oder im Docstring als Entfaltung ausweisen und aus Befund und Tabelle nehmen.

## Klasse 4

4. `WrPSMG/Bescheinigung.lean` (`@key p9e/abs5`) und `SbgPSMG/Bescheinigung.lean` (`@key p6/abs8`, `p6/abs9`): Die Schlüssel decken
   ganze Absätze, modelliert ist nicht alles (erstmalige Befristung auf sechs Jahre in Wien Abs 5 Satz 1 und Salzburg Abs 8 Satz 1;
   Pflichtangaben in Salzburg Abs 9). Vorschlag: Schlüssel auf Satzebene, Rest `@nicht-modelliert`.
5. `Fragen/PflanzenschutzBescheinigung.lean`, `frage_wien_psm_papier_2028`: Die drei Jahre Aufbewahrung in der Antwort stehen nicht im
   Satz. Vorschlag: ein Konjunkt mit `aufzubewahren` ergänzen. Zwei Antworten beginnen mit „Das ist offen“ statt „Offen“
   (`…_alte_ausbildung`, `…_papier_2028`).
6. `Massnahmen.lean`, Beispiel zum 1. März 2027: Der Docstring nennt Ostermontag, 29. März, offen bis 30. März, geprüft werden nur
   26. und 31. März. Vorschlag: 29. März `.ja`, 30. März `.offen` ergänzen (nach Lauf bestätigen).
7. Übersichtsseiten (AGENTS.md 3c): Im Diff keine Beiträge unter `site/beitraege/` (etwa vier Wochen Beschlagnahme Wien, Ansuchen vor
   Ablauf in Salzburg, drei Jahre Aufbewahrung Wien). Ergänzen oder im Paketbericht begründen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Doc-Kommentar beschränkt die Funktion auf § 5 Abs 2 lit a bis d. |
| 2 | Doc-Kommentar: `nein` betrifft nur die vorläufige Beschlagnahme. |
| 3 | Als ausgewiesen gekennzeichnet, aus der Modultabelle genommen. |
| 4 | Unverändert: die Schlüssel stehen auf Absatzebene, die offenen Sätze nennt „Nicht modelliert“. |
| 5 | Unverändert: beide Antwortformen sind zulässig, die drei Jahre stehen in `WrPSMG.Aufzeichnungen`. |
| 6 | Kommentar berichtigt. |
| 7 | Keine Zeile: Fristen aus den Aufzeichnungspflichten berufsmäßiger Verwender, nicht Alltag. |
