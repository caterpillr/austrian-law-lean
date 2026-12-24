# Review: Landes-Vertragsbedienstete (NÖ, OÖ, Salzburg), Kündigung, Frist, Probe, Entlassung

Semantische Gegenprüfung, 24. 12. 2026. Keine Rechtsauskunft.

## Vorgehen
Erst Normtexte, Fragen und Signaturen mit eigenen Antworten und Grenzfällen, dann die Module gegen die mitgelieferten RIS-Texte (ohne RIS-Abfrage, ohne `lake`).

## Funde

### Klasse 1
1. **`NOeLVBG`/`SbgLVBG`, `Kuendigung`, `kuendigungsErgebnis`: Befristung fehlt.** NÖ § 60 Abs 1: nur „ein auf unbestimmte Zeit eingegangenes Dienstverhältnis endet ferner durch Kündigung“. Sbg § 64 Abs 1 Z 7: befristet Kündigung nur, „wenn eine Kündigungsmöglichkeit vereinbart wurde“. Das Modell gibt für ein befristetes Verhältnis ohne Vereinbarung `wirksam`. Vorschlag: Eingaben `befristet` (Sbg auch `kuendigungVereinbart`), NÖ befristet nicht `wirksam`; sonst als Annahme „nur unbefristet“ in Kopf, Docstring und Fragen.
2. **`OoeLVBG.kuendigungsErgebnis`: Befristung erst nach Schutzfrist und Form.** § 53 Abs 1 bindet nur „ein auf unbestimmte Zeit abgeschlossenes Dienstverhältnis“ an Jahresfrist, Schriftform und Grund. Befristet und mündlich gibt `wirksamBisFeststellung`, befristet unter 12 Monaten `nichtGeregelt`; § 51 Abs 1 Z 7 (Kündigung nur über 6 Monate oder bei Vertretung und mit vereinbarten Gründen) fehlt. Der Kopf sagt „nach der Form- und Grundprüfung“, der Code prüft vor dem Grund. Vorschlag: `befristet` als ersten Zweig (`offen`).
3. **`OoeLVBG.endetMitLebensmonat`: Fortsetzung hebt das Ende für immer auf.** § 51 Abs 5: Fortsetzung nur „auf eine bestimmte, zwölf Monate nicht übersteigende Zeit“, Verlängerungen längstens bis zum 840. Lebensmonat. Mit `fortsetzungRechtzeitig = true` ist das Ergebnis auch 2040 `false`. Vorschlag: vereinbartes Ende als Eingabe, oder ab dem 780. Monat mit Fortsetzung `offen`/`none` (spätestens 840 Monate: beendet).

### Klasse 2
4. **Anfechtung (NÖ § 61 Abs 3, § 63 Abs 6).** Eine nicht binnen eines Monats angefochtene Kündigung bzw. Entlassung „ist rechtswirksam“. `unwirksam`, `frage_noe_grundangabe` und die OÖ-Befunde (NÖ sage „rechtsunwirksam“ ohne Zusatz; ähnlich Sbg `formfehler_unwirksam`) verschweigen das. Auch OÖ § 51 Abs 6 (6 Monate) und Abs 7 (Entlassung 1 Monat) und Sbg § 66 Abs 4 (LPVG, 6 Monate) gehören in Ergebnis-Docstring bzw. Antwort. Vorschlag: NÖ-Antwort und Befund um die Frist ergänzen.
5. **OÖ/Sbg `entlassungsErgebnis`, `entlassung_ohne_frist`.** Identität ist kein Modell (AGENTS). Befund „die Entlassung wirkt unabhängig von der Zeit nach Kenntnis“ sagt mehr als das Schweigen des Textes und widerspricht „kein Ausschluss“. OÖ § 51 Abs 3 (auch die grundlose Entlassung ist bis zur Feststellung wirksam) fehlt im Ergebnis `.nein`. Vorschlag: Satz und Befund streichen, Rechtzeitigkeit als Wertung `.offen` oder als nicht modelliert.
6. **`austrittBegruendet` (alle drei).** NÖ § 63 Abs 5, OÖ § 55 Abs 5, Sbg § 69 Abs 5 nennen zwei Fälle: unfähig „oder die Dienstleistung ohne Schaden für seine Gesundheit nicht mehr fortsetzen kann“. Der zweite fehlt; mit `dienstunfaehig = false` kommt `offen`. Vorschlag: zweite Eingabe, ergibt `ja`.
7. **`fristMitAnrechnung` (NÖ, Sbg).** § 62 Abs 1 bzw. § 67 Abs 1 knüpfen an die Dauer des Dienstverhältnisses; § 40/§ 60 Abs 10 fügt nur unter Bedingungen hinzu. Bei 43 Tagen Lücke gibt das Modell `none`, ohne Vordienst dagegen die eigene Dauer. Vorschlag: eigene Dauer, oder die Gegenlesart ausdrücklich begründen.
8. **`vollendeteMonate`/`kuendigungsfristZum`.** Beginn 15. 1., Stichtag 14. 7. zählt 5 Monate, obwohl mit Ablauf des 14. 7. sechs Monate Dienstverhältnis vorliegen (Einrechnung des ersten Tags). Auch dass der Tag des Ausspruchs (nicht Zugang oder Ende) maßgeblich ist, steht nicht als Lesart im Kopf. Vorschlag: Lesart mit Gegenlesart nennen oder Grenztag `offen`.
9. **Besonderer Kündigungsschutz.** OÖ § 53 Abs 3 und Sbg § 66 Abs 3 verweisen auf die Beschränkungen vor und nach der Niederkunft; `wirksam` prüft das nicht, „Nicht modelliert“ nennt es nirgends (auch NÖ nicht zum Mutter-/Elternschutz). Vorschlag: eintragen und bei `wirksam` nennen.
10. **Sätze sagen mehr als sie beweisen.** `anrechnung_nie_kuerzer` („nie unter die eigene Dauer“) zeigt nur die Gleichung mit `n + v.monate`, keine Rangungleichung. `spaet_ist_offen` (Befund „nur weil die Frist überschritten ist“) gilt nur für 6 Werktage und `.ja`. `ab_pruefzeitraum_wortlaut` nur für 1. 1. 2026. Sbg `arzt_erstes_jahr_ein_monat`: Docstring „bei zwei Monaten“, Satz mit 11. Sbg-Befund: `frist_monoton` zeigt nichts zur Arztfrist. Vorschlag: mit `h : 5 < w` bzw. allgemeinem Stichtag beweisen, Docstrings angleichen.
11. **`fristMitArzt`.** `fristMitArzt 30 true` (erstes Jahr bei 30 Monaten) liefert still 1 Monat. Vorschlag: `arztErstesJahr && monate < 12`, oder die Eingabe auf „Arzt in Basis-/AM-Ausbildung“ umstellen.

### Klasse 3
12. **Köpfe.** OÖ „Anfechtungsfristen (§ 51 Abs 6 und § 53 Abs 3)“: § 53 Abs 3 ist der Mutterschutz. „Das Modell rechnet nicht mit Tagen“ (alle) trotz `vollendeteMonate`. OÖ/Sbg `kuendigungsfristZum` nennt § 62 statt § 54/§ 67. Sbg „Nicht modelliert: § 67 Abs 1 Staffel … ABGLEICH“ widerspricht dem Code und verweist ins Leere. NÖ: „Für ältere Kündigungen (vor 2015)“, tatsächlich `none` vor 16. 6. 2025. OÖ „Gerichtsbeschluss“ statt Feststellung durch das Gericht.
13. **Fehlt in „Nicht modelliert“.** NÖ § 63 Abs 2 letzter Satz (Unterbrechung der 5 Werktage durch Ermittlungen/Verhandlungen); Umdeutung der Entlassung (NÖ § 60 Abs 4 Satz 2, Sbg § 64 Abs 3 Satz 2); NÖ § 60 Abs 5; Ablauf von Woche bzw. Kalendermonat als Endtermin (NÖ, Sbg).
14. **`Fragen/Vertragsbedienstete`.** Kopf nennt Salzburg nicht; Salzburg-Antworten ohne „Fassung bis 30. 6. 2027“; `frage_sbg_schutzfrist` setzt voraus, dass keine Ausbildung nach Z 4a läuft (sonst zwei Jahre), Frage sagt das nicht.
15. **`site/befunde.md`.** „zwei Jahre bei halber Arbeitszeit“: richtig ist „weniger als die Hälfte“, sonst ein Jahr; Salzburg fehlt „sonst zwei Jahre“.

### Klasse 4
16. NÖ-Kopf: „erlaubt“, „die Vorschriften des § 61“, „(unkündbar)“ in „…“ sind kein Wortlaut (Text: „den Vorschriften“, „(unkündbare)“); ‚…‘ verwenden.

## Bestätigt
Normzitate in den Köpfen stimmen (außer Fund 16), Dokumentnummern kommen in den Texten vor. Staffelgrenzen 6/12/24/60/120/180, Schutzfristen 12/24 (NÖ), 12 (OÖ), 84/24 (Sbg), 42/43 Tage, 5/6 Werktage, Bildungskarenz und Geltungsende 30. 6. 2027 richtig.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Befristung NÖ, Sbg | Feld `befristet`; befristet ergibt `offen` (NÖ: § 60 Abs 1; Sbg: § 64 Abs 1 Z 7, Lesart) |
| 2 Befristung OÖ vor Schutzfrist und Form | `befristet` als erster Zweig in `kuendigungsErgebnis` |
| 3 Fortsetzung hebt Ende dauerhaft auf | Funktion auf den Fall ohne Fortsetzung beschränkt (`endetOhneFortsetzung`); Fortsetzung und 840-Monats-Grenze in „Nicht modelliert“ |
| 4 Anfechtung | NÖ: neues Ergebnis `anfechtbar` (§ 61 Abs 3 „rechtswirksam“ bei Nichtanfechtung), Kopf, Befund, Antwort; Sbg: § 64 Abs 3 nennt keine Anfechtung, bleibt `unwirksam`; LPVG-Frist Sbg § 66 Abs 4 bleibt „Nicht modelliert“ |
| 5 Entlassung als Identität | OÖ/Sbg: `entlassungsErgebnis` und Satz entfernt; Befund nur noch als Schweigen beschrieben |
| 6 zweiter Austrittsfall | `austrittBegruendet` mit zwei Eingaben; `austritt_gesundheit` |
| 7 Anrechnung ohne Vordienst | Beibehalten: „nicht geregelt“ statt eigene Dauer, mit Begründung als Lesart im Kopf (anderes Recht kann anrechnen) |
| 8 Monatszählung | `vollendeteMonate` zählt den Tag davor: Monat vom 15. 1. endet am 14. 7.; Grenzsätze geändert; Lesart im Kopf |
| 9 Mutterschutz | in „Nicht modelliert“ (NÖ, OÖ, Sbg) |
| 10 Sätze sagen mehr | `anrechnung_nie_kuerzer` → `anrechnung_gleichung`; Befund-Texte angeglichen; Sbg-Arzt-Docstring korrigiert |
| 11 Arzt über 12 Monate | `fristMitArzt` nur bei Dauer unter zwölf Monaten; `arzt_erstes_jahr_ein_monat` prüft 30 Monate |
| 12 Köpfe | OÖ-Anfechtungsverweis korrigiert; „Gerichtsbeschluss“ → „gerichtliche Feststellung“; NÖ-Kopf zu Geltung korrigiert |
| 13 Nicht modelliert ergänzt | NÖ § 63 Abs 2 letzter Satz, § 63 Abs 6, § 60 Abs 4 Satz 2, § 60 Abs 5, Mutterschutz, Kalenderende |
| 14 Fragen | Kopf nennt Sbg; Sbg-Schutzfrist-Antwort mit Ausbildung nach Z 4a; Fragen NÖ mit Anfechtung |
| 15 befunde.md | Text „weniger als die Hälfte“, Sbg „sonst zwei Jahre“ |
| 16 Anführungszeichen NÖ | ‚…‘ für Nicht-Wortlaut |
