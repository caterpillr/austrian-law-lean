# Review PR 1605 (unabhängige Lesung)

Inoffiziell, keine Rechtsauskunft. Nur gelesen: nichts geändert, nichts gebaut (kein Gate, keine Mutation).

## Ergebnis

| Klasse | Zahl | Vor dem Merge beheben |
|---|---|---|
| K1 (falsches Rechtsergebnis) | 3 | alle (1–3) |
| K2 (unehrlicher Typ) | 1 | Fund 4 |
| K3 (fehlende Prüfung) | 7 | Fund 5 (strenger Stellenlauf), 6 (Fristen Oö), 11 (Übersichtsseiten) |
| K4 (Text) | 4 | Fund 12 und 13 |

## K1

### 1. Vorarlberg: die Beträge sind kundgemacht, die Antwort nennt den Ausgangsbetrag
- Stellen: `AustrianLawLean/Fragen/Krankenanstaltengesetze.lean:46` (`frage_vorarlberg_kostenbeitrag`), `AustrianLawLean/VlbgSpitalG/Kostenbeitrag.lean:93,97` samt Kopf.
- Norm: § 85 Abs 7 Spitalgesetz: „Die Landesregierung hat den so geänderten Kostenbeitrag durch Verordnung festzusetzen.“
- LKF-Gebühren-, Pflege- und Sondergebührenverordnung 2027, LGBl. 65/2026 (RIS LGBLA_VO_20261229_65), § 9 Abs 1: „Der von Patientinnen und Patienten der allgemeinen Pflegeklasse zu entrichtende Kostenbeitrag gemäß Art. I § 85 Abs. 1 und 7 des Spitalgesetzes wird mit 13,83 Euro festgesetzt.“ Abs 2: „Von Patientinnen und Patienten der allgemeinen Gebührenklasse, bei welchen das durchschnittliche monatliche Nettoeinkommen der im gemeinsamen Haushalt lebenden Personen unter dem 1,5-fachen des Richtsatzes gemäß § 293 ASVG liegt, kann auf Antrag ein verringerter Kostenbeitrag entrichtet werden. Dieser wird mit 9,58 Euro festgesetzt.“ § 10: „Als Pflegetag gilt jeder Tag eines stationären Aufenthaltes in einer Krankenanstalt. Ein Pflegetag dauert von 0:00 bis 24:00 Uhr.“
- Für 2026: LGBl. 95/2025 (LGBLA_VO_20251230_95): 13,40 und 9,28 Euro.
- Folge: „Dann zahlen Sie je Pflegetag 7,82 Euro … 39,10 Euro“ ist falsch (2027 bei 5 Tagen 69,15 Euro Kostenbeitrag). Auch „bestimmt eine Verordnung, die hier nicht geprüft ist“ entfällt.
- Vorschlag: Jahresbeträge 2026/2027 mit Geltungszeitraum in das Modul, Härte nach § 9 Abs 2 (Einkommen, Antrag, „kann“), Frage mit dem Betrag des Jahres, Zeile auf der Beträge-Übersicht.

### 2. Kärnten: ebenso
- Stellen: `AustrianLawLean/Fragen/Krankenanstaltengesetze.lean:24` (`frage_kaernten_tagesbeitrag`), `AustrianLawLean/KKAO/Aufenthaltskostenbeitrag.lean:84` (`satzGesetz := 363`).
- Kundmachungen: LGBl. 92/2026 (LGBLA_KA_20261222_92): 11,50 Euro ab 1. Jänner 2027. LGBl. 96/2025 (LGBLA_KA_20251223_96): 11,10 Euro für 2026 (auch LKT40020847).
- Folge: „18,15 Euro für den Aufenthaltskostenbeitrag“ bei 5 Tagen; 2027 sind es 57,50 Euro (mit 7,25 und 3,65 Euro zusammen 68,40 Euro).
- Vorschlag: wie Fund 1.

### 3. NÖ Landarbeiterkammer: Beschwerde nach § 23 muss einlangen, das Modell lässt die Postaufgabe genügen
- Stelle: `AustrianLawLean/NOeLAKWO/Wahl.lean:135–140` (`beschwerdeRechtzeitig`, auch Kopf).
- Norm: § 23 Abs 3 NÖ LAK-WO: „Die Bestimmungen der §§ 19 Abs. 2 und 3, 21 Abs. 2 und 22 finden sinngemäß Anwendung.“ § 19 Abs 2: „Die Berichtigungsanträge müssen bei der Gemeindewahlbehörde bzw. bei der Wahlkommission noch vor Ablauf der Frist gemäß Abs. 1 einlangen; andernfalls finden sie keine Berücksichtigung.“
- Folge: Die Funktion deutet `eingang` als Tag der Postaufgabe (§ 33 Abs 3 AVG) und antwortet `ja`, wo die Beschwerde verspätet einlangt.
- Vorschlag: `eingang` als Tag des Einlangens. Bei § 63 Abs 3 (Anfechtung, „einzubringen“, keine Verweisung auf § 19 Abs 2) bleibt der Postlauf nach § 66.

## K2

### 4. Tiroler Bergwacht: `ja` nur aus notwendigen Bedingungen
- Stelle: `AustrianLawLean/TirBergwachtG/Befugnisse.lean:86` (`vorlaeufigeSicherheitErmaechtigung`).
- Norm: § 5 Abs 4: „Die Bezirksverwaltungsbehörde kann besonders geschulte Bergwächter ermächtigen, in von ihr zu bestimmenden Fällen von Verwaltungsübertretungen bei Betretung auf frischer Tat eine vorläufige Sicherheit bis zum Betrag von 180,– Euro festzusetzen und einzuheben, wenn …“
- Ermächtigung, bestimmter Fall und frische Tat sind keine Eingaben; lit a und b allein ergeben `.ja`. Die Frage in `Fragen/Aufsichtsorgane` nennt sie richtig.
- Vorschlag: drei Eingaben ergänzen oder die Funktion auf die lit a und b umbenennen und nie `ja` liefern.

## K3

### 5. `stellen.py --streng` schlägt für Oö. EEffG fehl
`AustrianLawLean/OoeEEffG/Oeffentliche.lean`: 5 Sätze ohne Zuordnung (§ 19 Abs 1 Satz 1 und Schlussteil Sätze 1–3, § 6 Abs 2 Satz 1). Alle anderen neuen Module bestehen. Vorschlag: `@key` bzw. `@nicht-modelliert` mit Grund.

### 6. Oö. Landwirtschaftskammer: zwei Fristen des § 18 fehlen ohne Grund
`AustrianLawLean/OoeLWKWO/Wahl.lean:41` führt „18 Abs 2 bis 7“ unter Wählerverzeichnis und Zuständigkeit. Abs 4: „binnen drei Tagen schriftlich oder mündlich bei der Gemeinde Einwendungen“; Abs 6: „binnen drei Tagen nach Zustellung der Entscheidung begründete Beschwerde bei der Gemeinde“. Beide sind modellierbare Fristen für Betroffene (vgl. NÖ § 23).

### 7. Berufsjäger-Verordnungen
- `Fragen/BerufsjaegerWildschaden.lean:44,52` nennt Gesuch bis 1. Juni und 15 Euro aus der Stmk. Berufsjägerprüfungs-Verordnung; die Theoreme decken beides nicht. `StmkBJPG/Zulassung.lean:64` führt Fristen (Gesuch bis 1. Juni, § 1 Abs 1; Berufung binnen zwei Wochen; Wiederholung frühestens nach einem Jahr, § 4 Abs 2) und Taxe (§ 6 Abs 1) als nicht modelliert, obwohl sie rechenbar sind (im RIS bestätigt: LST40034075, LST40013886, LST40013888).
- Salzburg: die Prüfungsgebühr ist durch Verordnung festgesetzt (LGBl. 38/1990, 25,44 Euro, LSB40003083); sie fehlt im PR, obwohl § 3 Abs 5 auf sie verweist.

### 8. Salzburger Agrargemeinschaften: Frist des § 40 Abs 6 Satz 7 fehlt
`SbgFLG/Agrargemeinschaft.lean:96–97`: „Mit Bescheid ist nur zu entscheiden, wenn dies vom Beschwerdeführer binnen zwei Wochen ab Mitteilung der Ablehnung schriftlich begehrt wird.“ Kein Grund gegen die Modellierung genannt.

### 9. Bgld. KJHEV: Zweijahresfrist nur aufgezählt
§ 11 Abs 5 Z 2: „Der Abschluss der Ausbildung ist spätestens zwei Jahre nach Beginn des Arbeitsverhältnisses nachzuweisen.“ Im Kopf (`BgldKJHEV/Einrichtungen.lean:80`) nur als nicht modelliert aufgezählt; rechenbar wie die übrigen Monatsfristen. Dasselbe prüfen für die nur aufgezählte Wiederholung „alle zwei Jahre“ (§ 10 Abs 4).

### 10. Berichtigung vor Beginn der Auflage gilt als rechtzeitig
`NOeLAKWO/Wahl.lean:127` und `OoeLWKWO/Wahl.lean:123` (sinngemäß Beschwerde und Anfechtung) prüfen nur das Fristende; ein Eingang vor Auflage, Zustellung oder Kundmachung ergibt `ja`. Vorschlag: Fensterbeginn prüfen (`offen`).

### 11. Übersichtsseiten (höchstens fünf)
1. Beträge: Spitalsbeiträge Kärnten und Vorarlberg 2027 (Fundstellen Fund 1 und 2).
2. Fristen: Oö. LWK Berichtigungsantrag in der Auflagefrist (§ 18 Abs 1) – NÖ steht schon dort.
3. Fristen: Salzburg Agrargemeinschaft, Beschwerde zwei Wochen bzw. drei Monate (§ 40 Abs 6).
4. Fristen: Stmk. Berufsjägerprüfung, Gesuch bis 1. Juni (§ 1 Abs 1 der Verordnung).
5. Meldepflichten: Tirol, Einrichtungsträger (§ 12: Änderungen unverzüglich; Einstellung sechs Monate vorher) – Burgenland steht schon dort.

`tools/vorpruefung.py --gegen main` meldet zehn Module mit Frist oder Betrag ohne Übersichtslink (KKAO, KrntWSFG, OoeGO ×2, SbgFLG, SlbgBJG, TirBergwachtG ×2, TirKJHEV, VlbgSpitalG).

## K4

### 12. Oö. Gemeindeordnung: Statutarstädte fehlen im Text
Die Fragen in `Fragen/GemeindeOrganeOberoesterreich.lean` und `site/beitraege/befunde/OoeGO-Organe.md` sagen „Oberösterreich“ bzw. „in der Gemeinde“, ohne dass Linz, Wels und Steyr (eigene Statute) ausgenommen sind. Der Befund lässt auch die Übertragungsverordnung und die laufende Geschäftsführung als Vorbehalt weg.

### 13. Burgenland, Fristenzeile: falsche Fundstelle
`site/beitraege/fristen/BgldKJHEV.md:2`: „§ 10 Abs 3 und 6“. Die Strafregisterbescheinigung steht in Abs 4 (dort auch „sowie alle zwei Jahre aktualisiert“), Abs 3 Z 3 betrifft die Nachweise aus Gewaltschutzdatei, Strafregister und Sonderauskunft. Richtig: Abs 3 Z 3, 4 und 6; die Wiederholung nennen.

### 14. Salzburg, Beschwerde-Frage
`Fragen/FlurverfassungSalzburg.lean:47`: die Antwort sollte den nächsten Schritt nennen: „schriftlich bei der Agrarbehörde einzubringen und zu begründen“ (§ 40 Abs 6 Satz 2).

### 15. Hinweis-Werkzeug
`KrntBJPG/Zulassung.lean:46`: `Dokumentnummer` in Rückstrichen ist weder Modul noch Deklaration.

## Fragen: Zahl und Nutzen
56 Theoreme in zehn Dateien. Alltagsnah: Spitalsbeiträge, Kammerwahlen, Agrargemeinschaft, Berufsjäger-Zulassung. Streichen: `frage_noe_lak_wahlvorschlag_tag_davor` (fast gleich wie die 13-Uhr-Frage), `frage_bgld_bestand_frist` (Stichtag Juli 2025, erledigt). Die Fragen zu Gemeindeorganen (7) und Jugendhilfe (10) richten sich an Organe und Träger; dort genügt etwa die Hälfte.

## Wortvergleich (Stichprobe am RIS-Text)

| Modul / Funktionen | Stelle | Ergebnis |
|---|---|---|
| KKAO Aufenthaltskosten, Beiträge, Ausnahmen, 28 Tage | § 57 K-KAO | stimmt bis auf die Beträge (Fund 2); Abs 5 im RIS beschädigt, im Modul vermerkt |
| VlbgSpitalG Beiträge, Ausnahmen, Zählung | § 85 | stimmt bis auf die Beträge (Fund 1); Überstellung als Aufrufereingabe vermerkt |
| NOeLAKWO Wahlvorschlag, Berichtigung, Beschwerde, Anfechtung | §§ 19, 23, 28, 63, 66 | Abweichung § 23 (Fund 3), Fund 10 |
| LWKammer Wahlzahl, Mandate | NÖ §§ 60 f., Oö § 39 | stimmt; kein doppelter Baustein gefunden |
| OoeLWKWO Berichtigung, Fristen § 40 | §§ 18, 40, 43 | stimmt, Funde 6 und 10 |
| SbgFLG Anerkennung, Absonderung, Versagung, Teilung, Veräußerung, Beschwerde | §§ 37–40 | stimmt; Fund 8; Rechtssatz zu Ra 2023/07/0071 wörtlich bestätigt |
| OoeGO Wertgrenzen, Vorstand | §§ 34, 56, 58 | geprüfte Schwellen stimmen |
| OoeEEffG Geltungsbeginn, Schwellen, Strafen | §§ 5, 6, 17, 19 | stimmt; Fund 5 |
| SbgWacheorgane, SbgBNWV, StmkGewAufsG Verlässlichkeit, Enthebung | § 2, § 8; §§ 3, 22, 23; §§ 2, 7 | stimmt; „sinngemäß“ nach § 56 Abs 2 NSchG als Lesart vertretbar |
| TirBergwachtG Bestellung, Fristen, Sicherheit | §§ 2, 5, 8, 24, 28 | stimmt bis auf Fund 4 |
| BgldKJHEV Schlüssel, Gruppen, Fristen, Meldung | §§ 10–20 | geprüfte Funktionen stimmen; „Personen je VZÄ“ vertretbar; Funde 9, 13 |
| TirKJHEV Platzzahl, Grünfläche, Ausbildungseinsatz, Berichte, Einstellung | §§ 3, 4, 6, 11, 12 | stimmt |
| SlbgBJG Zulassung, Wiederholung, Befristung | §§ 2, 3, 6, 7, 9 | stimmt |
| KrntBJPG; KrntWSFG | §§ 4, 7, 9, 11; §§ 1, 3, 4, 8 | geprüfte Stellen stimmen |

## Werkzeuge und Stand
- `stellen.py`: 0 Fehler (224 Warnungen im Gesamtbestand); `--streng` über die 21 neuen Module: nur Fund 5.
- `hinweise.py`: 0 Fehler, 1 Hinweis (Fund 15). `verify/kernlogik.py`: keine harten Verstöße. Doppelte Sätze: keine Ausgabe.
- `zitate.py --offline`: Treffer nur in mitgelieferten Review-Dateien (dortige Zitate sind teils keine Normzitate) und in älteren Zeilen von `site/module.md`; viele Dokumente ohne gespeicherten Text, dort nicht geprüft.
- `stand/`: 19 neue Dateien mit Land, Gesetzesnummer und Index. Zwei Gesetzesnummern kommen in zwei Ländern vor (20001232, 20000267); die Dateinamen und das Feld `land` halten sie auseinander.
- Keine neuen Fehler-Seiten im PR.
- Sechs behobene Punkte aus den mitgelieferten Reviews stichprobenweise im Code: Krankenanstalten Nr. 1, 3, 11; Wahlordnungen Nr. 1, 2, 13 – vorhanden.

## Nicht geprüft
- Lean-Build, Gate, Mutation.
- Richtlinien des Kärntner Wildschadensfonds (veröffentlicht, nicht gelesen; eine Antragsfrist daraus ist offen).
- Tiroler Bergwacht-Durchführungsverordnung.
- Kundgemachte Fassungen ab 1. Jänner 2027 nur für die Spitalsbeiträge gezielt gesucht, sonst nicht systematisch.
- Rechtsprechung außer dem einen Rechtssatz.
- StmkBJPG, OoeGO-Bezüge und -Geschäftsgang sowie einzelne Übersichtsmodule nicht Satz für Satz.
