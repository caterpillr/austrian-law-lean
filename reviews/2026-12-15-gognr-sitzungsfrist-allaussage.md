# Semantische Prüfung: `GOGNR/SitzungAllaussagen.lean`, `GOGNR/FristenAllaussagen.lean` und `Fragen/Nationalrat.lean`

Geprüfte Dateien:
* `AustrianLawLean/GOGNR/SitzungAllaussagen.lean` (neu)
* `AustrianLawLean/GOGNR/FristenAllaussagen.lean` (Zeilen 62–64 unter `## Nicht modelliert`)
* `AustrianLawLean/Fragen/Nationalrat.lean` (Zeilen 130–150: `frage_sitzung_acht_tage`, `frage_sitzung_mit_feiertagen`)
* Quelle: `sources/NOR12015924.txt` (§ 46 Abs 6 und 7 GOG-NR, Gesetzesnummer `10000576`)

## Überblick der Prüfpunkte

1. **Docstrings, Befunde und Ungleichungsrichtungen (`zaehlung`, `wachstum`, `sitzung_ohne_feiertage`, `begrenzt_wenn_keine_drei`):** Alle Ungleichungen zeigen in die richtige Richtung (`n ≤ … ≤ 10 * n` in `wachstum`; `10 ≤ … ≤ 12` und `< 5` in `sitzung_ohne_feiertage`; `1 ≤ schrittweite ≤ 10`). Kleinere Unschärfen bei `zaehlung` und im Dateikopf zu `endtag_werktag` (siehe Klasse 4).
2. **Wochentagstabelle (`lauf_tabelle`) und Zuordnung `0 = Montag`:** `Datum.wochentag` ordnet `0 = Montag` bis `6 = Sonntag` zu (abgeglichen mit `⟨2027, 6, 7⟩` = Montag `0`, `⟨2027, 10, 7⟩` = Donnerstag `3`, `⟨2027, 7, 10⟩` = Samstag `5`). Die Handrechnung für `lauf w 8` ergibt exakt `[(10, 3), (10, 4), (12, 0), (12, 1), (12, 2), (11, 2), (10, 2)]` (Mo 10/Do, Di 10/Fr, Mi 12/Mo, Do 12/Di, Fr 12/Mi, Sa 11/Mi, So 10/Mi) und stimmt mit `lauf_tabelle` sowie dem Docstring überein.
3. **Markierung der Lesart:** Die Lesart „Tag des Verlangens zählt nicht mit“ ist im Dateikopf (`SitzungAllaussagen.lean`, Z. 16–17), unter `## Befunde` (Z. 41), in den Docstrings von `zaehlung` (Z. 153) und `sitzung_ohne_feiertage` (Z. 245) sowie in `frage_sitzung_acht_tage` (`Nationalrat.lean`, Z. 133–134) klar als Lesart ausgewiesen.
4. **Wortlaut-Zitat § 46 Abs 6 und 7 GOG-NR:** Die Zitate in `SitzungAllaussagen.lean` (Z. 10–14) stimmen einschließlich der alten Rechtschreibung („daß“), der Gedankenstriche und der Auslassung `[…]` zeichengenau mit `sources/NOR12015924.txt` überein.
5. **Neue Fragen (`Nationalrat.lean`):** Alle Kalenderdaten, Wochentage, Tagesabstände und Ja/Nein-Antworten in `frage_sitzung_acht_tage` (Mo 7.6.2027 → Do 17.6.2027, +10 Tage) und `frage_sitzung_mit_feiertagen` (Fr 22.10.2027 mit Feiertagen 26.10. und 1.11. → Fr 5.11.2027, +14 Tage, 8 Werktage) sind rechnerisch richtig. Eine sprachliche Unschärfe zu „zwischen … liegen genau acht Tage“ steht unter Klasse 4.
6. **Voraussetzungen (`Begrenzt`, `KeineDrei`) und Beispiele:** Beide Voraussetzungen sind ehrlich als Modellbedingungen benannt (einschließlich des Hinweises unter `## Befunde`, dass `begrenzt_wenn_keine_drei` nichts über ein bestimmtes Jahr sagt). Alle Beispiele (`example` Z. 299–304, `zaehlung_beispiel`, `rueckfall_beispiel` sowie beide Fragen) sind konkret und nicht leer; `rueckfall_beispiel` belegt die Notwendigkeit von `Begrenzt` explizit.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/GOGNR/FristenAllaussagen.lean`, Zeilen 62–64 (`## Nicht modelliert`)**
   * **Behauptung im Text:** „[…] das Modell fällt bei **mehr als zehn** aufeinanderfolgenden freien Tagen auf den nächsten Kalendertag zurück (`naechsterArbeitstag`).“
   * **Tatsächliche Aussage im Lean-Code:** In `AustrianLawLean/GOGNR/SitzungAllaussagen.lean` (`schrittweite`, Z. 67–68; `Begrenzt`, Z. 77–78) durchsucht `naechsterArbeitstag` genau `List.range 10`, also die **zehn** Tage `v + 1, …, v + 10`. Der Rückfall auf den nächsten Kalendertag (`getD 0 + 1 = 1`) tritt bereits bei **genau zehn** aufeinanderfolgenden freien Tagen nach `v` ein, nicht erst bei elf („mehr als zehn“). `SitzungAllaussagen.lean` nennt dieselbe Grenze an allen Stellen korrekt als „zehn“ (Z. 21, 43, 75).
   * **Gegenbeispiel:** Ein Kalender `f`, in dem für ein Datum `v` genau die zehn Tage `Datum.plusTage v 1` bis `Datum.plusTage v 10` frei sind und `Datum.plusTage v 11` ein Werktag ist (also genau 10 freie Tage in Folge, nicht mehr als 10): `(List.range 10).find? …` ergibt `none`, daher `schrittweite f v = 1` und `naechsterArbeitstag f v 1 = Datum.plusTage v 1`.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine Funde.

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/GOGNR/SitzungAllaussagen.lean`, Zeilen 21–24 (`## Was bewiesen ist`, Punkt `Zählung`)**
   * **Behauptung im Text:** „Für jeden Feiertagskalender, der nie ein Stück von zehn Tagen hintereinander ganz frei lässt (`Begrenzt`), liegen zwischen dem Verlangen (ausgeschlossen) und dem Endtag von `naechsterArbeitstag` bei `n` Schritten genau `n` Tage, die weder Samstag noch Sonntag noch Feiertag sind, und der Endtag selbst ist so ein Tag.“
   * **Tatsächliche Aussage im Lean-Code:** `endtag_werktag` (Z. 185–186) trägt die Zusatzhypothese `(hn : 1 ≤ n)`. Im Docstring von `endtag_werktag` (Z. 184: „nach mindestens einem Schritt“) ist diese Einschränkung genannt, in der Zusammenfassung im Dateikopf fehlt sie (auch wenn der Folgesatz auf `n = 8` spezialisiert).
   * **Gegenbeispiel:** `f = fun _ => false`, `ab = ⟨2027, 10, 23⟩` (Samstag), `n = 0`: `Begrenzt f` gilt, `naechsterArbeitstag f ab 0 = ⟨2027, 10, 23⟩`, aber `werktag f ⟨2027, 10, 23⟩ = false`.

2. **`AustrianLawLean/GOGNR/SitzungAllaussagen.lean`, Zeilen 153–156 (`zaehlung`)**
   * **Behauptung im Docstring:** „Für `n = 8` heißt das: der Endtag von `sitzungSpaetestens` ist der achte Werktag nach dem Verlangen.“
   * **Tatsächliche Aussage im Lean-Code:** `zaehlung` beweist allein `anzahl f ab (Datum.toTag (naechsterArbeitstag f ab n) - Datum.toTag ab) = n`, also nur, dass bis einschließlich des Endtags insgesamt `n` Werktage liegen. Dass der Endtag *selbst* der achte Werktag ist (und kein freier Tag danach), ergibt sich erst zusammen mit `endtag_werktag` (Z. 185–186), worauf der Docstring von `zaehlung` nicht verweist.
   * **Gegenbeispiel (zur Gleichung allein):** Für `f = fun _ => false` und `ab = ⟨2027, 6, 8⟩` (Dienstag) gilt auch für den 11. Kalendertag `⟨2027, 6, 19⟩` (Samstag) `anzahl f ab 11 = 8`, obwohl der Samstag kein Werktag ist.

3. **`AustrianLawLean/Fragen/Nationalrat.lean`, Zeilen 144–145 (`frage_sitzung_mit_feiertagen`) sowie `AustrianLawLean/GOGNR/SitzungAllaussagen.lean`, Zeilen 22–23 (`## Was bewiesen ist`)**
   * **Behauptung im Text:** „Zwischen dem Verlangen und diesem Tag liegen genau acht Tage, die weder Samstag noch Sonntag noch Feiertag sind, und der 5. November ist selbst so ein Tag“ (bzw. „liegen zwischen dem Verlangen (ausgeschlossen) und dem Endtag […] genau `n` Tage […] und der Endtag selbst ist so ein Tag“).
   * **Tatsächliche Aussage im Lean-Code:** `anzahl feiertageBeispiel ⟨2027, 10, 22⟩ 14 = 8` zählt die Tage `ab + 1` bis `ab + 14` **einschließlich** des Endtags. Streng *zwischen* dem 22. Oktober und dem 5. November liegen nur sieben Werktage (25., 27., 28., 29. Oktober; 2., 3., 4. November); der 5. November ist der achte. Anders als im Docstring von `zaehlung` (Z. 154: „den Endtag eingeschlossen“) fehlt hier der klärende Zusatz, sodass „zwischen … liegen acht Tage, und der 5. November ist selbst so ein Tag“ als 8 + 1 missverstanden werden kann.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 0, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: „mehr als zehn“ freie Tage in `GOGNR/FristenAllaussagen.lean` | Richtig ist „zehn“ (`List.range 10` durchsucht die zehn Tage nach dem Anfangstag; sind alle frei, Rückfall). Zeile unter „Nicht modelliert“ korrigiert. |
| Klasse 4, Nr. 1: `endtag_werktag` verlangt `n ≥ 1` | Kopf von `GOGNR/SitzungAllaussagen.lean` nennt `n ≥ 1` und den Fall `n = 0` (Endtag ist der Anfangstag). |
| Klasse 4, Nr. 2: `zaehlung` allein sagt nicht, dass der Endtag ein Werktag ist | Docstring von `zaehlung` verweist auf `endtag_werktag` und nennt beide Sätze zusammen. |
| Klasse 4, Nr. 3: „zwischen“ gegenüber „einschließlich“ | Kopf und Frage in `Fragen/Nationalrat.lean` zählen den Endtag ausdrücklich mit und nennen die acht Tage einzeln. |
