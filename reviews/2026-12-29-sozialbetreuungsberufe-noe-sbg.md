# Review: Sozialbetreuungsberufe NÖ und Salzburg (29. 12. 2026)

Gegenstand: `AustrianLawLean/NOeSBG/Zulassung.lean` (NÖ), `AustrianLawLean/SbgSBG/Zulassung.lean` (Sbg), `AustrianLawLean/Fragen/SozialbetreuungsberufeLaender.lean`. Zuerst nur aus dem Gesetzestext beantwortet, dann verglichen. Keine Rechtsauskunft.

## Befunde

1. **Klasse 1**, Sbg `darfFuehren`, `darfFuehren_nie_ja`, Kopf: § 23 Abs 1 sagt „sind Personen berechtigt, die …“. Das gibt die Berechtigung und nennt nicht nur notwendige Bedingungen (vgl. § 26 Abs 1 Z 1). Alle drei erfüllt muss `ja` ergeben (Untersagung nach § 24 als Eingabe oder Annahme). Auch der Eintrag in `site/befunde.md` ist für Salzburg falsch.
2. **Klasse 1**, `altersErfuellt` in NÖ und Sbg: Am Vortag des Geburtstags ergibt sich `offen`. Richtig ist `nein`: Nach 95/08/0240 ist das Jahr erst mit Ablauf des Vortags vollendet, nach 84/03/0354 frühestens am Geburtstag. `vollendetBisAblauf` meint „bis zum Ende des Tages d“, und `Grundlagen/Vollendung` ist für Regeln, die an Monat oder Jahr anknüpfen. Die Konvention in `Grundlagen/Lebensalter` ist `vollendetAmAnfang`. Offen sein könnte höchstens der Geburtstag selbst. Betroffen: Kopf-Befunde, Beispiele 28. 2. 2026, PRUEFBLATT § 4.
3. **Klasse 1**, NÖ `Tat`, `hoechstbetragCent`, Kopf „Strafen“: § 19 Abs 1 bestraft nicht allgemein das Führen ohne Berechtigung. Z 1 betrifft das Führen **trotz Untersagung**, Z 2 eine **verwechslungsfähige** Bezeichnung ohne Berechtigung. Der Vergleich im Sbg-Kopf („für die Bezeichnung 5 000 €“) stellt damit verschiedene Taten gleich.
4. **Klasse 1**, NÖ Kopf „Geltungsbeginn“: „Die Funktionen rechnen nur für Stichtage ab dem 22. August 2017“ ist falsch. `altersErfuellt` hat keine Stichtagsschranke; `theorieUE`, `praxisStunden`, `fortbildungStunden`, `hoechstbetragCent` haben gar kein Datum.
5. **Klasse 1**, Sbg Kopf „Geltungsbeginn“: „Die Funktionen für … Ausbildung rechnen nur … ab dem 22. Juli 2025“ ist falsch. `theorieUE`, `praxisStunden` und die Modullisten haben kein Datum.
6. **Klasse 2**, `darfFuehren` in beiden Ländern: Die Übergangsrechte (NÖ § 21 Abs 1 bis 3; Sbg § 30 Abs 1 bis 5 und 7) geben bei `ausbildung`/`qualifikation = false` ein `nein`, obwohl die Person die Bezeichnung führen darf. Der Docstring muss sagen, dass die Eingabe diese Rechte mit umfasst, oder der Fall muss `offen` sein.
7. **Klasse 2**, NÖ und Sbg: „Fehlt Z 1, ist sie nicht unvertrauenswürdig“ (`nichtVertrauenswuerdig` → `nein`) liest die Definition als abschließend. Das ist vertretbar, steht aber nirgends als Lesart.
8. **Klasse 2**, „Nicht modelliert“ unvollständig: Versuch strafbar (NÖ § 19 Abs 3, Sbg § 26 Abs 2), Vorrang gerichtlicher Strafbarkeit (NÖ § 19 Abs 1, Sbg § 26 Abs 1), NÖ Ersatzfreiheitsstrafe von zwei bzw. vier Wochen (§ 19 Abs 2).
9. **Klasse 2**, „Nicht modelliert“ unvollständig: Mindestjahre der Ausbildung (NÖ §§ 12, 13; Sbg §§ 17, 18), Ausbildungsort (NÖ § 11 Abs 1), Aufteilung 120/80 Praxisstunden (Sbg § 16 Abs 3), Klausur und mündliche Prüfung (Sbg § 18 Abs 1), Sbg § 23 Abs 6 (ausländische Bezeichnungen).
10. **Klasse 2**, PRUEFBLATT Sbg § 15 „keine Wirkung: Aufbau“ ist falsch. § 15 Abs 3 macht das Modul Basisversorgung bzw. die Pflegeassistenzausbildung zum Bestandteil der Ausbildung. Das wirkt über `qualifikation` und gehört zu „Nicht modelliert“.
11. **Klasse 3**, Sbg Kopf „Nicht modelliert“: „§ 15 und § 19 (gleichwertige Ausbildungen …)“. § 15 regelt die Ausbildung allgemein, nicht die Gleichwertigkeit.
12. **Klasse 3**, Köpfe: `mindestalter_einheitlich` und `strafe_gleich` sind als Belege für den Ländervergleich angeführt, beweisen aber nur Salzburg.
13. **Klasse 3**, NÖ Kopf: „Das Gesetz nennt nur, wer das Führen der Bezeichnung nicht darf“ entspricht nicht dem Wortlaut („darf nur von Personen geführt werden, die …“). „Die Hälfte für Heimhelferinnen ist ein Beispiel für die Stufen“ ist unverständlich.
14. **Klasse 3**, Fragen: `frage_noe_getilgt` („bleibt die Verurteilung nur, solange …“) ist verstümmelt. `frage_sbg_alter_18` nennt neben Qualifikation und Gesundheit die Vertrauenswürdigkeit nicht, und fehlende Bedingungen ergeben im Modell `nein`, nicht „offen“.
15. **Klasse 3**, PRUEFBLATT § 2: „VStG § 22 (Strafbemessung)“. Die Strafbemessung ist § 19 VStG (aus allgemeiner Kenntnis, nicht am Text geprüft).

## Geprüft ohne Befund:

- Mindestalter NÖ 18/19/20/18, Sbg einheitlich 18; Ergebnis am Geburtstag und zwei Tage davor (18., 19. Geburtstag; 20. nur über dieselbe Rechnung).
- Stunden: NÖ 100/40, 200/200, 1200/1200, 1800/1800; Sbg 200/200, 1200/1200, 1800/1800; Fortbildung 16/32 je zwei Jahre.
- Modulsummen NÖ Anlagen 1 und 4 und alle fünf Sbg-Listen, Zahl für Zahl und Spaltenzuordnung.
- Höchstbeträge in Cent: 500 000, 1 000 000 (NÖ), 1 000 000 (Sbg).
- Verurteilung: „und“ zwischen Z 1 und Z 2 richtig; Vorsatz, mehr als ein Jahr, nicht getilgt.
- NÖ `darfFuehren` ohne `ja`: trägt („darf nur“); § 17 Abs 1 Z 4 und Abs 4 Z 4 stehen unter „Nicht modelliert“.
- Grenzen 22. 8. 2017 und 22. 7. 2025: `Datum.le` schließt den Tag ein, der Vortag gibt `offen` (in `darfFuehren`, Sbg auch `altersErfuellt`).
- Zitate in „…“ (NÖ § 17 Abs 1, § 18 Abs 4; Sbg § 23 Abs 2 und 5) gegen den Text.
- Dokumentnummern NÖ §§ 2, 14, 17 und Sbg §§ 16, 22, 23, 26 gegen die Cache-Dateien.
- PRUEFBLATT, drei Zeilen „keine Wirkung“ nachgelesen: NÖ §§ 2a bis 10 richtig; Sbg §§ 6 bis 14 richtig für die Bezeichnung (§ 6 Abs 2 beschränkt nur die Berufsausübung); Sbg § 15 falsch (Befund 10).
- Nicht prüfbar mit den erlaubten Texten: übrige Dokumentnummern, die frühere Fassung LSB40010389 (19 Jahre), die Angaben zur Rechtsprechung.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 Sbg § 23 Abs 1 „berechtigt, die …“ | Nicht als `ja` entschieden: der Wortlaut ist eine Lesart (hinreichend oder nicht). Kopf und `darfFuehren` benennen die Lesart; `offen`. Befund in `site/befunde.md` angepasst. Offen gelassen, siehe PR-Text. |
| 2 Vortag des Geburtstags | Geändert: `altersErfuellt` nimmt `vollendetAmAnfang` (Vortag `nein`) in beiden Gesetzen; Beispiele und Prüfblatt angepasst. |
| 3 NÖ § 19 Tatbestände | Geändert: Kopf, `Tat` und Ländervergleich nennen Z 1 (trotz Untersagung), Z 2 (verwechslungsfähig), Z 3 (Einrichtung). |
| 4 NÖ Geltungsbeginn | Geändert: `altersErfuellt` (NÖ) rechnet jetzt ab 22. 8. 2017; Kopf nennt, welche Werte kein Datum haben. |
| 5 Sbg Geltungsbeginn | Geändert: Kopf nennt die Fassungsdaten je Tabelle. |
| 6 Übergangsrechte | Geändert: fehlende Ausbildungs- oder Qualifikationsnachweise geben `offen`, nicht `nein`; §§ 21 (NÖ) und 30 (Sbg) unter „Nicht modelliert“. |
| 7 Vertrauen „und“ als Definition | Hinweis übernommen; Wortlaut bleibt maßgeblich, keine Lesart im Code. |
| 8 Nicht modelliert NÖ § 19 | Ergänzt: Vorrang gerichtlicher Strafbarkeit, Ersatzfreiheitsstrafe, Versuch. |
| 9 Nicht modelliert Mindestjahre, Ausbildungsort, Praxisaufteilung, Klausur | Ergänzt (NÖ §§ 11–13; Sbg §§ 16–18, Klausur § 18 Abs 1, § 23 Abs 6). |
| 10 PRUEFBLATT Sbg § 15 | Korrigiert: Pflichtmodule wirken über `qualifikation`, nicht „keine Wirkung“. |
| 11 Sbg „§ 15 und § 19“ | Korrigiert. |
| 12 Theorem nur Sbg | Befund-Text präzisiert („gilt nur für dieses Modell“). |
| 13 NÖ Kopf Wortlaut | Korrigiert; das unverständliche Beispiel gestrichen. |
| 14 Fragen | Getilgt-Frage neu formuliert; Frage zum Alter nennt die Vertrauenswürdigkeit. |
| 15 VStG § 22 | Im Prüfblatt als allgemeine Kenntnis gekennzeichnet, nicht am Text geprüft. |
