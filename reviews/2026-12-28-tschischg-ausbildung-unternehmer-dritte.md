Inoffiziell, keine Rechtsauskunft.

# Drittes Review: Tiroler Schischulgesetz 1995, Lehrgänge, Kommissionen, Anerkennung, Gebiete, 28. 12. 2026

Geprüft: `TSchischG/{Lehrgaenge,Kommission,Anerkennung,Gebiete}.lean`, `Fragen/SchischuleAusbildung.lean`, Eintrag in `site/befunde.md`. Antworten und Grenztage zuerst aus dem Gesetzestext bestimmt, dann mit dem Modell verglichen. Gegenbeispiele am Code abgelesen, nicht in Lean ausgewertet.

Klassen: 1 falsches Ergebnis, 2 unehrlicher Typ, Umkehrschluss oder Widerspruch, 3 fehlende Prüfung, 4 Text.

## Funde

**F1 (1): Jede Lehrkraft darf im Modell Touren führen.** `Gebiete.darfHeranziehen .lehrkraft .fuehrenFreierSchiraum = .ja` (auch in `rechte_beispiele`). § 7 Abs 2 erlaubt Lehrkräfte nur „nach Maßgabe des § 9“; § 9 Abs 1 lit d nennt für Schitouren nur Schiführer, Snowboardführer sowie Berg- und Schiführer (so auch `Lehrkraefte`). Ein Anwärter erhält ein sicheres „ja“.
Abhilfe: `.lehrkraft (vorgesehen : Wertung)` und diese Wertung zurückgeben (oder `.offen`); Beispiel anpassen.

**F2 (2): Kinderbetreuungsperson „ja“ ohne die Grenze des § 10.** `darfHeranziehen .kinderbetreuungsperson .unterricht = .ja`, obwohl § 10 Abs 1 nur Kinder bis zum 7. Lebensjahr, Grundfertigkeiten, Pisten und Loipen erlaubt. Die Korrektur nach dem ersten Review hat nur den Text ergänzt.
Abhilfe: Maßgabe nach § 10 als Eingabe (`Wertung`) führen.

**F3 (2): COVID-Zweig antwortet `offen`, wo das Ergebnis feststeht.** `Gebiete.ohneEntscheidung` prüft `covidBeruehrt` vor dem Tag. Anzeige 10. 3. 2020: am 11. 3. 2020 `offen`, obwohl die Frist nur länger werden kann (also `nein`); am 1. 1. 2026 ohne Entscheidung ebenfalls `offen`, obwohl sie auch mit Nichteinrechnung und Verlängerung (§ 2 Abs 1 COVID-19-VwBG) längst abgelaufen ist (also `ja`). Gleiches gilt für `neuerNameZulaessig`.
Abhilfe: bei berührter Frist `nein` bis `(fristende …).frueh`, `ja` nach dem 30. 6. 2020, sonst `offen`; drei Beispiele.

**F4 (3): Mitgliedschaft in der Kommission fehlt als Eingabe.** § 34 Abs 3: „drei weiteren Mitgliedern der Prüfungskommission“, bestellt nach Abs 2; Abs 4 lit b: von der Landesregierung bestellt. `Kommission.kommissionRichtig` gibt für drei nie bestellte Diplomschilehrer `.ja`, `unternehmerkommissionRichtig` ebenso `true`; `befugt` sagt „ja“ für jede Person mit Prüfung und Praxis.
Abhilfe: Feld `bestellt : Bool` in `Pruefer` und in beiden Kommissionsfunktionen verlangen.

**F5 (3): Befund lässt Bedingungen weg.** `site/befunde.md`, ‚Tiroler Schischulgesetz‘: „Wer nach vier Wochen keine Antwort … darf sie einsetzen“ gilt nur bei auf den Inhaber beschränkter Bewilligung (§ 5 Abs 3a), ab Vorliegen der vollständig belegten Anzeige, und die Kräfte müssen § 9 erfüllen. „Der Anwärterlehrgang steht schon nach Ende der Schulpflicht offen“ lässt die körperliche Eignung weg (§ 17 Abs 4).
Abhilfe: beide Bedingungen nennen und Schilehrer ausdrücklich nennen. Die Antwort zu `schweigen_der_behoerde` um „wenn die Anzeige vollständig belegt war“ ergänzen.

**F6 (3): „Teile des Gebietes“ fallen weg.** `Gebiete.gemeindeIstGebiet` ist ein `Bool`: Wird nur ein Teil des Gemeindegebiets zusammengefasst (§ 4 Abs 2), sagt § 4 Abs 1 („soweit“) für den Rest weiter Schischulgebiet; das Modell kennt den Fall nicht.
Abhilfe: Eingabe `keine | teilweise | ganz`, bei `teilweise` `offen` für „das Gemeindegebiet“.

**F7 (3): `Lehrgaenge.folge` ohne Stichtag und ohne Hinweis.** § 35 ist in der Fassung ab 30. 7. 2020 gelesen (`LTI40044650`); der Abschnitt „Geltungsbeginn“ erwähnt das nicht, die Funktion antwortet auch für alte Fälle. Ebenso fehlt bei den Feldern `…pruefung` in `Nachweise` die Annahme, ob anerkannte oder nach § 58 Abs 2 gleichgehaltene Prüfungen mitzählen.
Abhilfe: beides als Annahme in Kopf bzw. Feldkommentar nennen.

**F8 (4): Rechtsprechungsangaben nicht belastbar.** Die vier Modulköpfe melden „0 Treffer“ für die Suche unter „Tiroler Schischulgesetz 1995 §…“. Laut Prüfblatt führt das RIS die Norm als „SchischulG Tir 1995“, die Suche ist also nicht verlässlich.
Abhilfe: unter dieser Bezeichnung neu suchen oder „nicht verlässlich gesucht“ schreiben.

**F9 (4): Fragen ohne Land.** `gewerbliche_pruefung_fuer_unternehmer`, `snowboarddiplom_prueft_alpin` und `betreuer_auf_tour` nennen weder in Frage noch Antwort Tirol.
Abhilfe: „in Tirol“ in die Frage setzen.

**F10 (4): Prosa und Sätze.** Der Befund in `Kommission.lean` „Sechs Monate Praxis braucht jeder Prüfer“ gilt nur für Prüfer nach Abs 3 lit a bis d, nicht für die Unternehmerprüfung (Abs 4). In den Modultabellen stehen Sätze, die nur die Definition entfalten (`kinderbetreuung_unterricht`, `diplom_ohne_eignung`), ohne so ausgewiesen zu sein.
Abhilfe: „jeder Prüfer nach Abs 3“; im Docstring als ausgewiesen kennzeichnen oder aus der Tabellenzeile nehmen.

## Ohne Fund

* Grenztage 30./31. 3. 2026, 4. bis 8. 4. 2026, 30. 9./1. 10. 2010, 15./16. 11. 2024, 31. 12. 2011/1. 1. 2012 stimmen mit der eigenen Rechnung.
* Zulassungsvoraussetzungen §§ 17 bis 33, Prüfer nach lit a bis d, Anerkennung § 37, § 58 Abs 2, § 38 stimmen mit dem Wortlaut.
* Die Korrekturen zu später Zustimmung, später Untersagung, altem § 7 vor 1995 und alpinem Schiführerlehrgang halten.
* Als ‚ohne Wirkung‘ nachgelesen: § 3, § 39, § 40 (Fortbildung ist keine Voraussetzung der Prüfer nach § 34).

## Erledigung

| Fund | Erledigt |
|---|---|
| F1 | `darfHeranziehen .lehrkraft` gibt `offen`, nie `ja`; die Maßgaben des § 9 stehen in `Lehrkraefte`. |
| F2 | `darfHeranziehen .kinderbetreuungsperson` gibt für den Unterricht `offen`, nie `ja`. |
| F3 | Bei berührter Frist `nein` bis zum gewöhnlichen Ende, `ja` erst nach dem 30. 6. 2020 und nach dem um vier Wochen verlängerten Ende (auch für Fristen, die erst Ende 2020 begannen), sonst `offen`; Beispiele ergänzt. |
| F4 | Feld `bestellt`; beide Kommissionsfunktionen verlangen es. |
| F5 | Die Antwort nennt die Bedingungen; der Eintrag in `site/befunde.md` nennt sie jetzt auch. |
| F6 | `gemeindeIstGebiet` kennt `keine`, `teilweise` (`offen`) und `ganz`. |
| F7 | Kopf von `Lehrgaenge` nennt beide Annahmen. |
| F8 | Köpfe: „nicht verlässlich gesucht“ mit Grund. |
| F9 | Die drei Fragen nennen Tirol. |
| F10 | Befund auf § 34 Abs 3 eingeschränkt; die zwei Sätze sind als ausgewiesen gekennzeichnet und stehen in keiner Modultabelle. |
