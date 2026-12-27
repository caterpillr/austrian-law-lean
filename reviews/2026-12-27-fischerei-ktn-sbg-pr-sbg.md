# Inoffiziell, keine Rechtsauskunft

Unabhängige semantische Prüfung: Salzburger Fischereigesetz 2002 (`SbgFischG.Pacht`, `.Bewirtschaftung`, `.Verbote`, Salzburg-Fragen in
`Fragen/FischereiPachtKtnSbg.lean`) gegen die Texte im RIS-Zwischenspeicher. Keine neuen RIS-Abfragen, nichts gebaut oder geändert.
Kein K1-Fund.

1. **K3** `Bewirtschaftung.ruhenVonAmtsWegen` (§ 27 Abs 5): „wenn der Fischereiberechtigte trotz Aufforderung unter gleichzeitigem Hinweis
   … die versäumten Handlungen nicht innerhalb einer Frist von vier Wochen nachholt“. Das Modell prüft nur den Fristablauf; wurde fristgerecht
   nachgeholt oder fehlte der Hinweis, liefert es dennoch `true`. Vorschlag: Eingaben `mitHinweisAufgefordert`, `nachgeholt`; Docstring anpassen.
2. **K3** `Pacht.karteFehlt` (§ 5 Abs 1 lit c, § 16 Abs 1 Z 1): Die Jahresfischerkarte gilt „für ein Kalenderjahr“. Mit `karteSeit` aus einem
   Vorjahr (etwa 1. April 2025, `jahr` 2026) sagt das Modell „liegt nicht vor“, obwohl diese Karte am 31. Dezember 2025 abgelaufen ist.
   Vorschlag: Eingabe „Tag, ab dem die Karte für `jahr` besessen wird“, oder Vorjahresdaten wie `none` behandeln.
3. **K2** `Pacht.karteFehlt`, Sonntagsfall 2028: `karteFehlt none 2028 ⟨2028,5,1⟩` (ebenso Stichtag 2. Mai) ist `ja`, eine am 2. Mai erworbene
   Karte aber `offen`. An diesen Stichtagen steht also noch nicht fest, dass der Grund vorliegt. Vorschlag: bis zum verschobenen Ende `offen`.
4. **K3** `Pacht.aufloesungMoeglich` (§ 5 Abs 1 lit b): `.keinBewirtschafter` mit `bewirtschafterBestellt = true` ergibt `ja`, der Satz
   `aufloesungMoeglich_bewirtschafter` beweist das, und der Befund sagt „Lit a und b wirken auch ohne sie“. Lit b setzt aber voraus, dass der
   Verpflichtung „zur Bestellung eines Bewirtschafters“ nicht nachgekommen wird: unmögliche Eingabe. Vorschlag: `nein` (oder `offen`), Satz und Befund nur für lit a.
5. **K3** `Verbote.elektroBewilligung`: Der Modulkopf sagt „Frühere Fassungen sind nicht gelesen: `none`“, die Funktion hat aber Datumsangaben und
   kein `abGeltung`; für 2010 antwortet sie nach heutigem Recht. Auch `letzterTag` vor `beginn` ergibt `ja`. Vorschlag: `Option` mit `abGeltung beginn`, leeren Zeitraum abfangen.
6. **K2** `Verbote.absperrungErlaubt` (§ 23 Abs 5): Gerechnet ist nur die Ausnahme der Z 2. `ja` unter dem Namen „erlaubt“ gilt auch für eine
   Absperrung in Wehren, Durchlässen, Fischaufstiegen oder Schleusen (Z 1 verbietet sie), und `nein` auch für das Fangnetz beim Abfischen
   (Z 2 letzter Satz: „Dieses Verbot gilt nicht für Fangnetze …“). Vorschlag: in `absperrungVonZ2Ausgenommen` umbenennen oder beides als Eingabe.
7. **K2** `Verbote.stromNachParagraph24` (§ 24 Abs 6): „Die Anforderungen des Abs 3 Z 2 bis 5 und des Abs 5 zweiter Satz gelten sinngemäß.“
   Ohne Kenntnisse und geeignetes Gerät liefert die WRRL- oder Schadensabwehr-Befischung dennoch `true`, `nichtWeidgerecht` dann `false`.
   Vorschlag: Eingabe `anforderungenErfuellt : Wertung` für die bewilligungsfreien Fälle.
8. **K3** `Verbote.eineWocheVoraus` (§ 24 Abs 5): Die Mitteilungspflicht trifft nur den Bewilligungsinhaber, „der nicht Fischereiberechtigter oder
   Bewirtschafter ist“. Diese Bedingung fehlt in Funktion und Docstring; ein Bewirtschafter bekommt `nein`. Vorschlag: Eingabe oder ausgewiesene Annahme.
9. **K4** `Bewirtschaftung.besatzZulaessig` (§ 11 Abs 1): „durch den Bewirtschafter eingesetzt werden“ (§ 51 Abs 1 Z 6 straft das Einsetzen durch andere).
   Nur die Frage im Docstring nennt den Bewirtschafter; als Annahme ausweisen oder Eingabe.
10. **K4** `Pacht.dauerGenuegt` (§ 4 Abs 5 Satz 2): Für Unterpachtverträge (Restdauer) darf die Neunjahresregel nicht angewandt werden; der Docstring
    sagt das nicht, ein dreijähriger Rest ergäbe `nein`. Satz ergänzen.
11. **K4** `Fragen.frage_sbg_fangverzeichnis`, `frage_sbg_bergsee`, `frage_sbg_elektro_eigen`: Die Frage nennt Salzburg nicht. Ergänzen.
12. **K4** `Fragen.frage_sbg_krebs_koeder`: „Krebse sind als Köder immer verboten“ geht weiter als § 23 Abs 3 Z 1 lit d („Decapoden“, also
    Zehnfußkrebse; nicht etwa Flohkrebse). Antwort: „Nein. Zehnfußkrebse, etwa Flusskrebse, sind …“.
13. **K4** `Fragen.frage_sbg_pacht_ohne_eignung`: § 4 Abs 2 lit b verlangt auch Entscheidungsfähigkeit; in die Frage aufnehmen.
14. **K4** `Fragen.frage_sbg_elektro_eigen`: „braucht nur, wer selbst nicht Bewirtschafter ist“ liest sich als ‚jeder andere braucht sie‘; § 24 Abs 4
    und 6 nehmen Fälle aus. Besser: „Ist der Bewirtschafter selbst Antragsteller, ist kein Nachweis nötig.“
15. **K4** `Bewirtschaftung`, Abschnitt „Nicht modelliert“: Die Mitteilung der Gastfischerkarten-Besitzer (§ 10 Abs 1 Satz 2) fehlt dort.

Ohne Befund: Fristenden der §§ 4, 8, 9, 10, 14, 27 an den Grenztagen; Verpachtbarkeit; Seehöhe 1 800 m; Köderverbote; Zitate im Modulkopf (gelesen, nicht
maschinell geprüft). Aus dem Prüfblatt nachgelesen: § 18 und § 50 (keine Wirkung, zutreffend); § 2 (Z 3 bestimmt den Begriff Bewirtschafter, ändert keinen
der Funde). § 16 (im Prüfblatt ‚kein Ergebnis hier‘) wirkt auf `karteFehlt`, siehe Fund 2.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Eingaben `mitHinweisAufgefordert` und `nachgeholt` ergänzt. |
| 2 | Karte trägt ihr Kalenderjahr; eine Vorjahreskarte zählt nicht. |
| 3 | Ohne Karte am 1. und 2. Mai 2028 jetzt `offen`. |
| 4 | Lit b bei bestelltem Bewirtschafter ergibt `nein`; Satz und Befund angepasst. |
| 5 | `elektroBewilligung` liefert vor dem Geltungsbeginn `none`, leerer Zeitraum `nein`. |
| 6 | `absperrungErlaubt` rechnet Z 1 und das Abfischnetz mit. |
| 7 | `stromNachParagraph24` verlangt bei bewilligungsfreien Fällen die Anforderungen (Wertung). |
| 8 | Neu: `mitteilungspflichtErfuellt` mit der Ausnahme für Berechtigte und Bewirtschafter. |
| 9 | Annahme im Docstring genannt. |
| 10 | Docstring von `dauerGenuegt` nimmt die Unterpacht aus. |
| 11 | Salzburg in den Fragen ergänzt. |
| 12 | Frage und Antwort auf Zehnfußkrebse eingeschränkt. |
| 13 | Entscheidungsfähigkeit in die Frage aufgenommen. |
| 14 | Antwort neu gefasst. |
| 15 | Unter „Nicht modelliert“ ergänzt. |

## Nachprüfung

Funde 1 bis 15 sind gelöst (gegen den Gesetzestext gelesen, nicht gebaut). Offen:

* **K4** `Verbote`, Befund ‚Die Halbbreite-Ausnahme hat zwei Wege‘: „Reicht die Absperrung höchstens bis zur Mitte, ist sie
  nicht verboten“ gilt nach der Korrektur nicht mehr allgemein: In Wehren, Durchlässen, Fischaufstiegen oder Schleusen verbietet
  § 23 Abs 5 Z 1 sie außer zu den dort genannten Zwecken. Vorschlag: ‚Außerhalb von Wehren … ist sie nach Z 2 nicht verboten‘.
