# Review: Verwaltungsabgaben der Länder, Allaussagen und Fragen

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.
Geprüft: `AustrianLawLean/LandesAbg/VerwaltungsabgabenAllaussagen.lean`, `AustrianLawLean/Fragen/Verwaltungsabgaben.lean` gegen `AustrianLawLean/LandesAbg/Verwaltungsabgaben.lean`. Klasse 1 (verdrehte Ungleichung, Rundung) nicht gefunden.

## Funde

| Nr | Klasse | Deklaration | Befund |
|---|---|---|---|
| 1 | 2 | `verleihung_nie_befreit`, Kopf, `frage_verleihung_nie_befreit` | „Oberösterreich nimmt die Verleihung ausdrücklich aus“: das zitierte Oö. Gesetz (`LOO40021239`) enthält die Ausnahme im Zitat nicht |
| 2 | 3 | `frage_verleihung_nie_befreit` | Antwort „Nein“ wirkt wie „nicht befreit“, obwohl Burgenland, Salzburg, Steiermark `nichtGeregelt` liefern |
| 3 | 3 | `frage_kaernten_nachweis_zwei_jahre` | „beantragen“ statt „ausgestellt/durchgeführt“ |
| 4 | 4 | dieselbe Frage | „25. Monat“ ist nicht `monate = 25`; Tagesgrenze nicht modelliert |
| 5 | 3 | Kopf, `allgemeine_posten_im_grundbetrag` | „in jedem Land“ überzogen (Salzburg: kein Höchstbetrag) |
| 6 | 4 | Kopf | Beweismethode „decide“ falsch benannt |
| 7 | 4 | Befund 2, `geburt_grenze_scharf` | bedingter Satz, kein Beispiel je Land |
| 8 | 4 | `geburt_gemeinde_befreit_nur_drei_laender` | nur obere Schranke; Beispiele OÖ, Salzburg Gemeindeebene fehlen |
| 9 | 4 | Kopf | „in keinem Land befreit“ ohne „im Modell“ |
| 10 | 4 | Befund 1 | Burgenland/Salzburg: verschiedene Fälle im Befund nicht genannt |
| 11 | 4 | `frage_burgenland_hoechster_satz` | Konjunkt rechnet Burgenländer Zahlen mit der Salzburger Regel |
| 12 | 4 | Kopf | „ist damit ein Satz“ für ein `decide`-Beispiel |

## Erledigung

| Nr | Was geschah |
|---|---|
| 1 | Nicht im RIS nachgelesen (Fenster geschlossen, Quelle nicht im Cache). Prosa und Docstrings sagen jetzt: Kärnten nimmt die Verleihung aus (Wortlaut zitiert); für Oberösterreich setzt das Modell `nichtBefreit`, die Ausnahme steht im zitierten Wortlaut nicht (offen). Der Satz `verleihung_nie_befreit` bleibt richtig. Offener Punkt in `PR.md` |
| 2 | Antwort beginnt mit „Offen“, nennt `nichtGeregelt` und „nicht gefunden“; Beispiele für Burgenland und Steiermark ergänzt |
| 3, 4 | Frage spricht von „ausgestellt“ und „25 Monate nach der Geburt“; „ganze Monate, Tagesgrenze nicht modelliert“ in Frage und Befund |
| 5, 6 | Kopf: „wo beide gelesen sind (nicht in Salzburg)“, „Fallunterscheidung“ |
| 7, 8 | Neuer Satz `geburt_grenze_je_land` (je Land 24/25, auch Gemeindeebene OÖ und Salzburg); Kopf nennt Bedingung und „obere Schranke“ |
| 9, 10, 12 | Kopf und Befunde umformuliert („im Modell“, „verschiedene Fälle“, „zeigt sich so“) |
| 11 | Konjunkt mit der Salzburger Summe aus der Frage entfernt; Zahlen als Rechenbeispiel gekennzeichnet |
