# Review: Tiroler Schischulgesetz 1995, Lehrgänge, Kommissionen, Anerkennung, Gebiete (zweite Durchsicht), 28. 12. 2026

Geprüft: `TSchischG/{Lehrgaenge,Kommission,Anerkennung,Gebiete}.lean`, `Fragen/SchischuleAusbildung.lean` und die Zeile in
`site/befunde.md`, gegen die zwischengespeicherte Gesamtfassung des RIS (ohne neue Abfragen). Die Antworten auf die Fragen und die
Grenztage wurden zuerst aus dem Gesetzestext bestimmt; das erste Review wurde erst nach den eigenen Funden gelesen. Die Gegenbeispiele
sind am Code abgelesen, nicht eigens in Lean ausgewertet. Kein Mensch hat die rechtliche Richtigkeit geprüft. Keine Rechtsauskunft.

Klassen nach der Prüfanleitung: 1 verdrehte Ungleichung oder Rundung, 2 direkter sachlicher Widerspruch, 3 überzogene Behauptung oder
fehlender Teil, 4 kleinere Unschärfe.

## Klasse 1

Keine Funde.

## Klasse 2

### 1. Jede Lehrkraft darf auf Schitouren führen
`TSchischG/Gebiete.lean`, `darfHeranziehen` (Zeile 258 f.) und `rechte_beispiele` (Zeile 283).
`.lehrkraft` gibt für jede Leistung `ja`, das Beispiel beweist `darfHeranziehen .lehrkraft .fuehrenFreierSchiraum = .ja`.
§ 7 Abs 2 Satz 1 erlaubt Lehrkräfte nur „nach Maßgabe des § 9“; § 9 Abs 1 lit d nennt für das Führen auf Schitouren nur
„Schiführer und Snowboardführer“ und „Berg- und Schiführer“ (strafbar nach § 57 Abs 1 lit d und e). Ein Schilehreranwärter
bekommt im Modell `ja`. Der Docstring nennt die Maßgabe als ungeprüft, das Ergebnis heißt trotzdem `ja`. Ebenso
`.kinderbetreuungsperson .unterricht = .ja`, obwohl § 10 Abs 1 nur Kinder bis zum 7. Lebensjahr erlaubt.
Vorschlag: für beide `offen` (oder die Maßgabe als Eingabe; für Lehrkräfte `Lehrkraefte.darfVerwendetWerden` verwenden), Sätze und
Beispiele anpassen.

### 2. „0 Treffer“ unter einer Bezeichnung, die das RIS nicht führt
Modulköpfe `Lehrgaenge.lean` (Zeile 53), `Kommission.lean` (39), `Anerkennung.lean` (40), `Gebiete.lean` (49).
Abgefragt wurde „Tiroler Schischulgesetz 1995 §N“. Die übrigen Module desselben Gesetzes fragen „SchischulG Tir 1995 §N“ ab und
finden damit teils Treffer. Die Null sagt daher nichts.
Vorschlag: „nicht verlässlich gesucht (Abfrage nicht unter der RIS-Bezeichnung ‚SchischulG Tir 1995‘)“, oder nach Öffnung des
RIS-Fensters neu abfragen.

## Klasse 3

### 3. Antworten für Tage ohne gelesene Fassung
`Anerkennung.anerkennung` (Zeile 134) hat keinen Stichtag, obwohl der Kopf § 37 erst ab 26. 11. 2016 führt (Vorfassung
`LTI40035714` ab 1. 1. 2014). Ebenso ohne Stichtag: `darfHeranziehen` (im Kopf genannt, vor dem 1. 10. 2010 anderer Text),
`kommissionRichtig` und `unternehmerkommissionRichtig` (§ 34), `altePruefungGilt`, `alterLehrgangGilt`. Die Fragen zu § 34 und § 37
rechnen ohne Datum.
Vorschlag: Stichtag mit `offen` vor der gelesenen Fassung, wenigstens für `anerkennung`, `kommissionRichtig` und `darfHeranziehen`.

### 4. Prüfer ohne Bestellung ist „befugt“, die Kommission „richtig“
`Kommission.befugt` (Zeile 135), `kommissionRichtig` (148), `unternehmerkommissionRichtig` (157).
§ 34 Abs 2: „Die weiteren Mitglieder nach Abs. 1 lit. b sind von der Landesregierung auf Vorschlag des Tiroler Schilehrerverbandes
auf die Dauer von fünf Jahren zu bestellen.“ Abs 3 („dürfen nur herangezogen werden“) und Abs 4 lit b setzen das voraus. Drei nie
bestellte Personen mit den Prüfungen ergeben `ja`. Der Kopf führt die Bestellung als nicht modelliert, die Ergebnisse sagen es nicht.
Vorschlag: Eingabe `bestellt`, oder im Docstring der drei Funktionen „unter den bestellten Mitgliedern“ als Annahme nennen.
Verwandt: `Lehrgaenge.erfuellt`, `zulassung` und `unternehmerpruefungZulaessig` geben bei „dürfen nur Personen zugelassen werden“
(§ 17 Abs 4, § 33 Abs 4) `ja`; § 35 kennt zwar nur die Ablehnung bei fehlenden Voraussetzungen, der Docstring sollte diese Lesart
aber nennen.

### 5. Befund auf der Webseite ohne die Bedingungen
`site/befunde.md`, Eintrag „Tiroler Schischulgesetz: Lehrgänge, Prüfer und Betrieb“.
„Wer nach vier Wochen keine Antwort auf die Anzeige von Lehrkräften hat, darf sie einsetzen.“ § 6 Abs 1c gilt nur für die auf den
Inhaber beschränkte Bewilligung (§ 5 Abs 3a) und zählt „nach dem Vorliegen der vollständig belegten Anzeige“. Beim Anwärterlehrgang
fehlt die körperliche Eignung (§ 17 Abs 4).
Vorschlag: „Wer nur selbst unterrichten darf und vier Wochen nach der vollständig belegten Anzeige keine Antwort hat, darf
Lehrkräfte einsetzen.“ und „… nach Ende der Schulpflicht bei körperlicher Eignung offen“.

### 6. Übersichtsseiten nicht ergänzt
`site/altersgrenzen.md` führt Schilehrerausbildungen für Kärnten und Salzburg, Tirol fehlt (Anwärterlehrgang nach Ende der
Schulpflicht, Anwärterprüfung ab 16, § 18 Abs 1). `site/fristen.md` fehlt die Vierwochenfrist des § 6 Abs 1c und 4 (Name der
Schischule, Lehrkräfte), `site/meldepflichten.md` die schriftliche Anzeige vor der Verwendung von Lehrkräften und vor einer
Namensänderung.
Vorschlag: Zeilen ergänzen, mit Test des jeweiligen Übersichtsmoduls.

## Klasse 4

7. Drei Antworten nennen weder in der Frage noch in der Antwort Tirol oder das Gesetz: `snowboarddiplom_prueft_alpin`,
   `gewerbliche_pruefung_fuer_unternehmer`, `betreuer_auf_tour` (`Fragen/SchischuleAusbildung.lean`, Zeilen 36 bis 60).
8. Satznamen nicht eindeutig im Projekt: `frist_beispiele` und `rechte_beispiele` (`Gebiete.lean`), `kommission_beispiele`
   (`Kommission.lean`). Vorschlag: mit Gegenstand benennen.
9. `Gebiete.ohneEntscheidung` (Zeile 151): Bei Berührung der COVID-Zeit ist jeder Tag `offen`. Anzeige am 10. 3. 2020, Frage zum
   11. 3. 2020: die vier Wochen können nicht abgelaufen sein, richtig ist `nein`; Jahre später ist `ja` sicher. Vorschlag: `nein` bis
   zum ungehemmten frühesten Ende, `offen` nur bis zum spätesten gehemmten Ende, danach `ja`.
10. `Anerkennung.Titel` (Zeile 182 f.): Die Konstruktoren nennen die Einschränkung nicht (lit b nur § 41a Abs 1 NAG, lit e nur § 42
    oder § 50a Abs 1). Vorschlag: Doc-Kommentar je Konstruktor.

## Ohne Fund

* Grenztage § 6 Abs 1c (30./31. 3. 2026, 4. bis 8. 4. 2026), §§ 21/23/33 (30. 9./1. 10. 2010), § 38 lit e (15./16. 11. 2024),
  § 34 sechs Monate.
* Als ‚ohne Wirkung‘ nachgelesen: §§ 1 und 2 (Ausnahmen ändern keine der Regeln), § 40 (nur über die Befähigung nach § 5 Abs 6,
  dort Eingabe), § 57 (keine neuen Regeln; lit d und e stützen Fund 1).
* § 58 Abs 2 Satz 1 und 2, § 37 Abs 5, § 4 Abs 1 und 2 wie im Wortlaut.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `darfHeranziehen`: Lehrkräfte und Kinderbetreuungspersonen beim Unterricht `offen`; Sätze angepasst. |
| 2 | Die vier Modulköpfe sagen „nicht verlässlich gesucht“. |
| 3 | Stichtag bei `anerkennung` (ab 1. 1. 2014), `darfHeranziehen` (ab 1. 10. 2010), `kommissionRichtig` (ab 1. 1. 2012), `unternehmerkommissionRichtig` (ab 30. 7. 2020, nun `Wertung`). `alterLehrgangGilt` und `altePruefungGilt` bleiben ohne Datum: Übergangsregel für Lehrgänge und Prüfungen nach bisherigem Recht. |
| 4 | Bestellung als Annahme im Docstring beider Kommissionsfunktionen; Lesart zu „dürfen nur zugelassen werden“ bei `erfuellt`, `zulassung`, `unternehmerpruefungZulaessig`. |
| 5 | Befund auf der Seite „Befunde“ um die Bedingungen ergänzt. |
| 6 | Übersichtsseiten: nicht ergänzt; offener Punkt. |
| 7 | Die Fragen nennen Tirol und das Gesetz. |
| 8 | Umbenannt: `lehrkraefte_frist_beispiele`, `schischulrechte_beispiele`, `pruefungskommission_beispiele`. |
| 9 | COVID-Zeitraum: bis zum ungehemmten frühesten Ende `nein`, nach dem spätesten Ende samt 45 Tagen `ja`. |
| 10 | Doc-Kommentar je Aufenthaltstitel. |
