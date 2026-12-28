# Review 28. 12. 2026: StLBG Anzeige, Überführung, Friedhof und steirische Fragen

Gegen den gespeicherten RIS-Volltext (Gesetzesnummer 20000024) und die gespeicherten Altfassungen; kein RIS-Abruf, kein Build
(alle Gegenbeispiele folgen unmittelbar aus den Definitionen). Keine Rechtsauskunft. Geprüft: `StmkLBG/Anzeige.lean`,
`Ueberfuehrung.lean`, `Friedhof.lean`, die steirischen Fragen in `Fragen/BestattungStmkKtnRest.lean`, Köpfe von `Grab.lean` und
`Totenbeschau.lean`. Die Kärntner Module und Fragen waren nicht Gegenstand.

## Direkte sachliche Widersprüche

1. **`Anzeige.anordnungPflicht` (§ 12 Abs 3) beginnt zu spät.** Die Funktion nutzt `inKraft2014`; § 46a Abs 1 ändert aber nur
   § 12 **Abs 1**, §§ 14, 33 Abs 2 und 4, 34, 35 Abs 1, 43 Abs 1. Abs 3 gilt nach dem Text seit 17. 9. 2010. Das Beispiel
   `anordnungPflicht ⟨2013, 12, 31⟩ .ja .ja = none` ist damit falsch. Im Prüfblatt steht diese Zeile zudem als ‚§ 14
   Anordnung‘; `unterbrechen` rechnet 2013 richtig mit. Behebung: `inKraft`.
2. **`Anzeige.gemeindeLast` (§ 13 Abs 2) lässt die Hilfskraft entfallen.** `⟨raumVorhanden, !raumVorhanden⟩` setzt ohne Raum im
   Gemeindegebiet `raumUndHilfskraft = false`. Der Wortlaut knüpft an den fehlenden Raum nur die Überführungskosten; die
   Pflicht zur Hilfskraft (Satz 1) ist nicht aufgehoben. Behebung: Raum und Hilfskraft trennen, Hilfskraft immer `true`.
3. **`Friedhof.ausschlussVerboten` und `frage_stmk_ausschluss` ohne die Kernvoraussetzungen (§ 37).** § 37 gilt nur für Friedhöfe
   einer anerkannten Kirche oder Religionsgesellschaft und nur für den Ausschluss Andersgläubiger. Beides ist weder Eingabe noch
   im Namen; auf einem Gemeindefriedhof liefert die Funktion mit Familiengrab ebenfalls `some true`. Die Frage (‚Ein Friedhof in
   der Steiermark will Sie nicht aufnehmen … Darf er das?‘, Antwort ‚Nein‘) ist so falsch: etwa bei Platzmangel oder einem
   Gemeindefriedhof sagt § 37 nichts. Behebung: Eingaben `konfessionell`, `andersglaeubig` (sonst `none`); Frage anpassen
   (kirchlicher Friedhof, Ablehnung wegen des Glaubens).

## Überzogene Behauptungen und fehlende Teile

4. **`Anzeige.anzeigepflichtig`: am Wohnsitz kann niemand pflichtig sein.** Ist keine Person der lit a da oder fähig, liefert
   `.wohnsitz .erstfinder` `some false`. Ob dann lit c (‚in allen übrigen Fällen‘) greift, ist offen; das `nein` ist ein
   Umkehrschluss. Behebung: `.offen` bzw. Lesart ausweisen.
5. **`Ueberfuehrung.sargZulaessig` trägt `@key p19/abs4`, prüft aber Sargeinlagen und Beigaben nicht** (zweiter Halbsatz:
   dieselben Brennbarkeitsanforderungen). Ein Holzsarg ist zur Feuerbestattung stets `.ja`.
6. **`ohneSargZulaessig` (§ 19 Abs 2 Satz 2) lässt die ‚Festsetzung der hygienischen Voraussetzungen‘ weg**; Freigabe und Sarg
   bis zum Grab genügen für `true`.
7. **`enterdigungRegelgerecht` (§ 31 Satz 2) prüft nur ‚Sarg bereitzuhalten‘, nicht die sofortige Aufnahme** der Leiche bzw.
   Leichenreste. `@key p31` beansprucht die ganze Bestimmung.
8. **§ 10 im Kopf von `Anzeige.lean`:** ‚Nicht modelliert‘ nennt § 10 Abs 1 Satz 1, den `protokollRegelgerecht` modelliert. Die
   monatliche Übergabe an die Gemeinde (Abs 2) fehlt dagegen ohne Vermerk, obwohl `@key p10/abs2/satz2` den Satz beansprucht.
9. **`zugang` trägt `@key p4/abs1`** ohne ‚unverzüglich‘, die Ortsbindung der Gemeinde und die Pflicht von Gemeinde und Polizei,
   die Totenbeschau sofort zu verständigen; nichts davon steht unter ‚Nicht modelliert‘.

## Kleinere Unschärfen

10. `Totenbeschau.lean`, ‚Nicht modelliert‘: ‚§ 2 (Begriffe)‘; Begriffe sind § 1, § 2 ist die Pflicht zur Totenbeschau.
11. `frage_stmk_metallsarg`: ‚In der Gruft ist der Metallsarg richtig‘ steht nicht im Satz (nur `metallsarg_erde_gruft`).
12. Befund zu `bewilligung_gebunden` verschweigt die Annahme des beigelegten Totenbeschauscheins; `sarg_erde_gruft_feuer`
    sagt ‚ein Metallsarg nur in die Gruft‘, enthält aber den Fall Erde nicht.
13. `unternehmenVerantwortet` (§ 26 Abs 4) ist die bloße Verneinung der Eingabe; ob Maßnahmen nach Abs 3 nötig sind
    (`versargungsauflagen`), geht nicht ein.
14. Prüfblatt: § 44 ist ‚EU-Recht‘, nicht ‚Verweise‘. § 12 Abs 1 Satz 2 (Kosten trägt die anordnende Stelle) ist eine Regel mit
    Rechtsfolge; die Begründung ‚wer anordnet‘ deckt sie nicht. § 1 Z 1 (Leichenteile und Asche wie Leichen) wirkt auf § 25 ff.

## Stichproben ohne Fund

* Nachgelesen: § 1 (siehe 14), § 34 (Enteignung samt Entschädigung: Regelungsgehalt, ehrlich als nicht im Paket), § 44 (ohne
  eigene Folge).
* Rechtsprechung: gespeicherte Seiten J1 und J2 (Norm, je 0 Treffer) und J3 (Wort, 2 Treffer LVwG Tirol) bestätigt.
* Grenztage 17. 9. 2010, 27. 2. 2026, 1./2. 3. 2036, 28. 2./1. 3. 2038 stimmen; der Fristbeginn in § 10 und § 20 ist
  ausgewiesen Eingabe. Fragen `frage_stmk_totgeburt` und `frage_stmk_metallsarg` (Erde) treffen den Text.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | `anordnungPflicht` rechnet seit 17. 9. 2010; Kopf und Beispiele angepasst, Prüfblatt berichtigt. |
| 2 | `Obduktionslast` trennt Raum und Hilfskraft; die Hilfskraft bleibt. |
| 3 | `ausschlussVerboten` hat die Eingaben `konfessionell` und `andersglaeubig` (sonst `none`); Frage neu gefasst. |
| 4 | `anzeigepflichtig` ist dreiwertig; Erstfinder am Wohnsitz ohne Person nach lit a: `offen`. |
| 5 | `sargZulaessig`: neue Eingabe `beigabenBrennbar` für die Feuerbestattung. |
| 6 | `ohneSargZulaessig`: neue Eingabe `hygieneErfuellt`. |
| 7 | `enterdigungRegelgerecht`: neue Eingabe `sofortAufgenommen`. |
| 8, 9 | Kopf und `@key` von `zugang` berichtigt, Fehlendes unter ‚Nicht modelliert‘ genannt. |
| 10 | Kopf von `Totenbeschau.lean` berichtigt. |
| 11 | `frage_stmk_metallsarg` beweist auch den Gruft-Fall. |
| 12 | Befund und Docstring nennen die Annahmen. |
| 13 | `unternehmenVerantwortet` hängt auch davon ab, ob Maßnahmen nötig sind. |
| 14 | Prüfblatt berichtigt. |
