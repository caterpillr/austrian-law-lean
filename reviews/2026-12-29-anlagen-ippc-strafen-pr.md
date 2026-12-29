# Zweites Review: Strafbestimmungen der IPPC-Anlagengesetze (Bgld. § 29, Ktn. § 10, Wr. § 17)

Zuerst blind: Gesetzestext, Fragen und Signaturen, Grenztage selbst bestimmt. Danach die Module, zuletzt das erste Review. Kein Build gelaufen.
Zitate in „…“ (auch § 22 Abs 1 VStG) mit dem Text verglichen (von Auge, ohne `zitate.py`).

## 1. Z 5a: Taten vor dem Entfall des § 12a bekommen eine sichere Geldstrafe
**Klasse 1** (Grenzfall, im ersten Review als Klasse 2 nur mit einer Annahme im Kopf erledigt) · `BgldIPPC/Strafen.lean`, `strafeZ5a`, `verweisEntfallen`, Beispiel 29. 12. 2025

Befund: `strafeZ5a ⟨2025,12,29⟩ .ja .nein = .geldstrafeBis 3500`. Wer heute über diese Tat entscheidet, entscheidet nach dem Entfall des § 12a.
Nach § 1 Abs 2 VStG gilt dann das Recht zur Zeit der Entscheidung, wenn es in seiner Gesamtauswirkung günstiger ist. Ob der Wegfall des
ganzen Abschnitts das Unwerturteil beseitigt, ist eine Wertung (VwGH 21. 8. 2023, Ra 2023/03/0103, RS 1 nach Ra 2019/02/0107: kein
Günstigkeitsvergleich, wenn das Unwerturteil aufrecht bleibt). Das Modell entscheidet sie still zulasten des Täters. Die Begründung im Kopf
„nicht im RIS gelesen“ trägt nicht: Der Wortlaut des § 1 Abs 2 ist im RIS abrufbar.

Vorschlag: `strafeZ5a` ab `fassungSeit` ohne Datumsgrenze: Tatbestand `.nein` → `keinTatbestand`, Gericht `.ja` → `gerichtlichStrafbar`, sonst
`offen`; davor `vorFassung`. Beispiel 29. 12. 2025 auf `.offen` ändern, `verweisEntfallen` entfällt, Befund entsprechend fassen.

## 2. Der Satz zum Entfall beweist nichts über den Entfall
**Klasse 2** · `BgldIPPC/Strafen.lean`, `bgld_z5a_offen_nach_entfall`

Befund: Die Aussage gilt nur für `tatbestand = .offen`. Dafür liefert auch `strafe` `offen`, an jedem Tag ab `fassungSeit`. Der Satz hielte also,
wenn `strafeZ5a` gleich `strafe` wäre.

Vorschlag: `strafeZ5a t .ja .nein = .offen` (mit Vorschlag 1 unter `Datum.lt t fassungSeit = false`).

## 3. „Nicht geprüft, welche Ziffern Abs 8 betrifft“ ist falsch
**Klasse 2** · `BgldIPPC/Strafen.lean`, „Nicht modelliert“, Punkt zu § 33

Befund: § 33 Abs 8 nennt „§ 29 Abs. 1 Z 11 bis 14“. Der Satz „Abs 8 die Änderung der Fassung seit 2021 nicht im Einzelnen“ ist zudem unverständlich.

Vorschlag: „§ 33 Abs 3, 4 und 5 setzen Fassungen des § 29 Abs 1 in Kraft, Abs 7 die Z 5a (LGBl. Nr. 28/2020), Abs 8 die Z 11 bis 14
(LGBl. Nr. 26/2021, Tag nach der Kundmachung).“

## 4. Das Gesetz nennt den Tag des Entfalls doch
**Klasse 2** · `BgldIPPC/Strafen.lean`, Doc-Kommentar `verweisEntfallen`, Befund „Verweis ins Leere“

Befund: „das Gesetz nennt keinen Tag des Entfalls“. § 33 Abs 10: mit dem der Kundmachung folgenden Tag „gleichzeitig entfällt der 2a. Abschnitt
samt § 12a“. Das Datum (30. 12. 2025) folgt aus der RIS-Angabe zu § 33; die Kundmachung selbst ist nicht gelesen.

Vorschlag: den Satz so fassen (bei Vorschlag 1 entfällt die Definition, der Befund bleibt).

## 5. Ziffern falsch gezählt; `strafe` sagt nicht, dass Z 5a ausgenommen ist
**Klasse 4 / 2** · `BgldIPPC/Strafen.lean`, Befunde, `Ergebnis.keinTatbestand`, Doc-Kommentar `strafe`

Befund: „für alle 15 Ziffern“. § 29 Abs 1 hat 17 Ziffern (1 bis 15, dazu 5a und 9a). `strafe` gibt für eine Tat nach Z 5a auch nach dem Entfall 3 500.

Vorschlag: „alle Ziffern (1 bis 15 samt 5a und 9a)“; bei `strafe`: „Für Z 5a gilt `strafeZ5a`.“

## 6. Verweisfehler behauptet, nicht festgehalten
**Klasse 3** · `BgldIPPC/Strafen.lean`, Befunde

Befund: „Das ist ein Fehler im Gesetzestext“. AGENTS.md 8a verlangt dafür Issue und `site/fehler/…`; beides fehlt.

Vorschlag: „mutmaßlicher Fehler“; Issue und Seite als offenen Punkt führen.

## 7. Wien: Höchstbetrag behauptet, ohne Satz
**Klasse 3** · `WrIPPC/Strafen.lean`, Befunde

Befund: „Jede Geldstrafe, die das Modell nennt, ist höchstens 35 000 Euro.“ Anders als in Kärnten gibt es keinen Satz.

Vorschlag: `wr_geldstrafe_hoechstens` wie `krnt_geldstrafe_hoechstens`.

## 8. Unverständliche Formulierungen
**Klasse 4** · `frage_wien_wiederholung`; `KrntIPPC/Strafen.lean`, „Geltungsbeginn“

Befund: „Ob es ein Wiederholungsfall ist (ob eine Vorstrafe getilgt ist, ist nicht geprüft), bestimmt das Gesetz nicht“ und
„laut RIS-Versionsliste ab 1. Jänner 2014 und älter“.

Vorschlag: „Was ein Wiederholungsfall ist, bestimmt das Gesetz nicht; das Modell nimmt ihn als Eingabe. Ob getilgte Vorstrafen zählen, ist nicht
geprüft.“ bzw. „alle Fassungen vor dem 1. August 2021 sind nicht gelesen“.

## Geprüft ohne Befund
Strafrahmen aller drei Gesetze; Gerichtsvorbehalt (Ktn. über § 22 Abs 1 VStG); Grenztage 26./27. 4. 2021, 31. 7./1. 8. 2021, 18./19. 5. 2022
(laut RIS-Versionsliste); alle sechs Fragen in ihren Ergebnissen; die übrigen Sätze gegen Namen und Aussage. „no effect“ im Prüfblatt für
Bgld. § 31, Bgld. § 32 und Wr. §§ 19, 20 trifft für den Strafrahmen zu (§ 31 kann nur berühren, was bei Altbetrieben „fristgerecht“ in Z 8 heißt).
Rechtsprechung: eine Abfrage (VStG § 1 Abs 2, VwGH), siehe Punkt 1.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1 | behoben | `BgldIPPC.Strafen.strafeZ5a` ohne Datumsgrenze nach `fassungSeit`, Beispiel 29. 12. 2025 `.offen`, `verweisEntfallen` entfernt |
| 2 | behoben | `bgld_z5a_offen` mit `.ja .nein` und Stichtaghypothese |
| 3 | behoben | Kopf `BgldIPPC/Strafen.lean`, „Nicht modelliert“: § 33 Abs 3 bis 8 |
| 4 | behoben | Befund und Doc-Kommentar `strafeZ5a` nennen § 33 Abs 10 und den 30. 12. 2025 |
| 5 | behoben | „1 bis 15 samt 5a und 9a“; `strafe` verweist auf `strafeZ5a` |
| 6 | teilweise | „mutmaßlicher Fehler“; Issue und Seite in `site/fehler/` fehlen |
| 7 | behoben | `WrIPPC.Strafen.wr_geldstrafe_hoechstens` |
| 8 | behoben | `frage_wien_wiederholung`; Kopf `KrntIPPC/Strafen.lean` |
