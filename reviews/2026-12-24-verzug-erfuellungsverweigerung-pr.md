# Review (PR): § 918 Abs 1 ABGB, Rücktritt ohne Nachfrist bei Erfüllungsverweigerung (#952)

Gegenstand: `ABGB/Verzug.lean`, die neue Frage in `Fragen/Pflichten.lean`, die Zeile in `site/befunde.md` und in `CORRECTIONS.md`. Zuerst eigene
Antworten aus §§ 918 bis 921 und 1052 ABGB, den gespeicherten Rechtssätzen und 2 Ob 166/25p, dann Vergleich mit dem Code. RIS nicht abgefragt, Lean
nicht gebaut; die Werte unten sind aus den Definitionen nachgerechnet.

**Ergebnis:** Kein Fund der Klasse 1. Verweigerung am 10. 3. und am 31. 3. (nichts geliefert): ja; am 1. 4.: ja; Lieferung am 31. 3.: nein; Lieferung
am 1. 4. trotz Verweigerung: offen; fehlende Vertragstreue: nein. Die Zitate in »…« und „…“ aus RS0018371 (mit T2), RS0018416 (T3), RS0024465,
RS0018400, RS0018395 und RS0016326, die ECLI, Geschäftszahl und Datum von 2 Ob 166/25p und die Trefferangaben zur Suche stimmen. Die neuen und
geänderten Sätze decken ihre Docstrings.

## Funde

1. **Klasse 2, `ja` während einer nach der Weigerung gesetzten Nachfrist (`Lage.ohneNachfrist`, `ruecktritt_bei_verweigerung`).** `beispiel` mit
   `erfuellungVerweigert := .ja`, Nachfrist vom 6. bis 20. 4. 2027, Stichtag 10. 4.: `ja`. RS0018371 T1 erlaubt dem Gläubiger, trotz Weigerung eine
   Nachfrist zu setzen, »um den Schuldner doch noch zur Erfüllung zu bewegen«. Ob er dann während dieser Frist sofort zurücktreten kann, sagt keine der
   gelesenen Quellen; „Nicht modelliert“ nennt genau das offen. Das Modell antwortet trotzdem `ja`. Vorschlag: Läuft zum Stichtag eine gesetzte
   Nachfrist, liefert der Weg ohne Nachfrist höchstens `offen`, mit einem Beispiel; `ruecktritt_bei_verweigerung` bekommt die Voraussetzung dazu.
2. **Klasse 2, zurückgenommene Weigerung (`Lage.erfuellungVerweigert`, `Lage.nachholungAussichtslos`).** Das Feld fragt, ob der Schuldner „bis zum
   Stichtag“ verweigert hat. Weigerung am 10. 3., Zurücknahme am 20. 3., Stichtag 25. 3.: Nach diesem Wortlaut ist `.ja` einzusetzen, das Ergebnis ist
   `ja`. Der Docstring von `Lage.ruecktrittsvoraussetzungen` spricht dagegen vom Stand „zum Stichtag“, und „Nicht modelliert“ führt die Zurücknahme als
   nicht entschieden. Vorschlag: „Verweigert der Schuldner zum Stichtag (noch)? Wurde die Weigerung zurückgenommen, ist das nicht entschieden:
   `offen` einsetzen.“
3. **Klasse 2, `nein` gegen die angeführte Rechtsprechung (`Lage.ruecktrittsvoraussetzungen`, `Lage.nachfristFruchtlos`; schon vor der Änderung).**
   Nach RS0018395 wird ein Rücktritt ohne Nachfrist nach angemessener Frist wirksam. Das Modell liest das Ereignis `zurueckgetreten` nicht und sagt
   `nein`, auch Monate nach Fälligkeit. Dasselbe gilt bei zu kurzer Nachfrist (`nachfristAngemessen := .nein`): `nein` an jedem Stichtag; diesen Fall
   nennen weder „Nicht modelliert“ noch die Spannung. Die Spannung beschreibt das `nein`, beseitigt es aber am Ergebnis nicht (AGENTS.md 3.2:
   Nichtmodelliertes ist kein „nein“). Vorschlag: `offen`, wenn die Leistung verletzt ist und ein Rücktritt ohne Nachfrist erklärt oder eine nicht
   angemessene Nachfrist gesetzt wurde; mindestens den Fall der zu kurzen Nachfrist unter „Nicht modelliert“ nennen.
4. **Klasse 3, mangelhafte Leistung (Kopf „Nicht modelliert“, `erbracht`, `Lage.nachholungAussichtslos`).** RS0018428 wird angeführt, sein Beisatz T8
   (4 Ob 9/22k: ein mangelhafter Einreichplan berechtigt nicht zur sofortigen Vertragsauflösung, wenn die Mängel verbesserungsfähig sind) fehlt. Er ist
   die wichtigste Gegenprobe zu 2 Ob 166/25p. Weil mangelhafte Versuche nicht als Ereignis eingetragen werden, sieht das Modell eine übernommene
   mangelhafte Leistung wie gar keine; die Abgrenzung zur Gewährleistung (§§ 922 ff ABGB) wird nicht genannt. Vorschlag: T8 im Kopf und am Feld
   nennen; unter „Nicht modelliert“: Nach Übernahme einer mangelhaften Leistung beantwortet das Modul die Frage nicht.
5. **Klasse 3, Diagramm (`ablaufDiagramm`, Knoten `fruchtlos`).** „Rücktritt, wenn entgeltlich, angemessen und angedroht“ ist seit der neuen
   Voraussetzung unvollständig: Bei `glaeubigerVertragstreu := .nein` ist das Ergebnis `nein`. Nur der Docstring sagt das. Vorschlag: „vertragstreu“
   in den Knotentext aufnehmen und `site/dot/abgb-verzug.*` neu erzeugen.
6. **Klasse 4, Stichtag (`Lage.ruecktrittsvoraussetzungen`).** „Der Stichtag ist der Tag, an dem der Rücktritt erklärt werden soll“ passt nur zum Weg
   ohne Nachfrist. Beim Weg mit Nachfrist liegt die Erklärung bei der Setzung (RS0018362, RS0018375), der Stichtag liegt danach. Vorschlag: den Satz
   auf den Weg ohne Nachfrist beschränken.
7. **Klasse 4, Kurzfassungen.** `site/befunde.md`: „zurücktreten darf aber nur, wer selbst vertragstreu ist“ lässt die Ausnahmen T4 und T6 weg
   (Vorschlag: „grundsätzlich nur“). `CORRECTIONS.md`: „Wo sie nicht entschieden sind, wird aus `nein` oder `ja` ein `offen`“ gilt nicht immer (nach
   fruchtloser Nachfrist bleibt es bei offener Verweigerung beim `ja`); Vorschlag: „kann … werden“.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Während eine gesetzte Nachfrist läuft, gibt der Weg ohne Nachfrist höchstens `offen` (`laeuftNachfrist`, `beispiel_nachfrist_trotz_verweigerung`); die Sätze zur Verweigerung verlangen, dass keine läuft. |
| 2 | Docstring von `Lage.erfuellungVerweigert`: Stand am Stichtag; bei Zurücknahme gehört `offen` hinein. |
| 3 | Verhalten bestand schon vorher und bleibt; die zu kurze Nachfrist steht jetzt unter „Nicht modelliert“, RS0018395 unter „Spannungen“. |
| 4 | RS0018428 Beisatz T8 im Kopf; Gewährleistung unter „Nicht modelliert“. |
| 5 | Unverändert: der Docstring von `ablaufDiagramm` sagt, dass das Diagramm nur den Weg mit Nachfrist und nicht die Vertragstreue zeigt. |
| 6 | Docstring auf den Weg ohne Nachfrist eingeschränkt. |
| 7 | „grundsätzlich“ im Befund, „kann“ in `CORRECTIONS.md`. |
