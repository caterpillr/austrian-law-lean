# Review: Kärntner Straßengesetz 2017, §§ 8, 10, 13, 20, 22, 28–31, 34 (vor dem PR)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/KtnStrG/{Erhaltungspflicht,Kreuzungen,Bewilligung}.lean`
und `AustrianLawLean/Fragen/KtnStrassenErhaltung.lean` gegen die Gesamtfassung zum 29. 12. 2026 und die früheren Fassungen der §§ 8, 13, 28, 30, 34.
Ohne RIS-Abfrage und ohne Build (Sätze gelesen, Kalenderbeispiele von Hand nachgerechnet).

## Blindprobe

Die neun Fragen wurden vor dem Lesen der Antworten und Module aus dem Gesetzestext beantwortet: alle neun stimmen mit dem Modell überein.
Grenztage (Zustellfiktion und Beschwerdefrist für Kundmachungen am 6., 7. und 20. März 2026, § 10 Abs 4 samt 29. Februar, Fassungswechsel
1. 6. 2018, 1. 7. 2023, 1. 1. 2025) stimmen; einzige Abweichung ist der erste Tag der Entfernung des Bescheids (4.1). Die
COVID-19-Hemmung 2020 kann `beschwerdeEnde` nicht erreichen (erst ab 1. 1. 2025). Das einzige Zitat in »…« (VwGH 2007/05/0056) steht wörtlich
im Rechtssatz und wird als Analogie geführt. „§ 13 Abs 2 bis 5 in allen drei Fassungen gleich“ trifft zu.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zum Rechtstext)

### 2.1 Radverkehrsweg: „Straßenverwaltung“ als Gegenüber der Gemeinden

`KtnStrG/Erhaltungspflicht.lean`, Docstring von `lawine_radweg`: „Die Lawine auf dem Radverkehrsweg trifft nach § 8 die Gemeinden, die
Räumung die Straßenverwaltung.“ Befund 3 führt den Radverkehrsweg ebenso als Fall, in dem sich bei Lawinen der Kreis ändert. § 63 Abs 1 sagt
aber: Straßenverwaltung ist „bei überregionalen Radverkehrswegen hinsichtlich der Erhaltung die Gemeinden, durch deren Gebiet der
überregionale Radverkehrsweg führt“. Räumung (§ 34 Abs 1 und 3) und Lawinenkosten treffen also beim Radverkehrsweg beide die Gemeinden. Das
Ergebnis `Kostenstelle.strassenverwaltung` ist wörtlich richtig, der Gegensatz in der Prosa ist falsch. § 63 lag laut Prüfblatt außerhalb des
gelesenen Teils.

Vorschlag: Docstring: „Beim Radverkehrsweg tragen die Gemeinden beides: die Räumung als Straßenverwaltung (§ 63 Abs 1), die Lawinenbeseitigung
als Erhaltungspflichtige (§ 8 Z 2).“ Befund 3: den Gegensatz beim Radverkehrsweg streichen. Im Doc-Kommentar von `Kostenstelle` auf § 63 Abs 1
und 2 verweisen (bei Eisenbahnzufahrts- und Verbindungsstraßen verwaltet die Körperschaft auf Rechnung der Erhaltungspflichtigen).

## Klasse 3 (überzogene Behauptungen)

### 3.1 Beschwerdefrist gilt so nur für die in § 13 Abs 8 Genannten

`KtnStrG/Bewilligung.lean`, Befund 3 („Die Beschwerdefrist gegen die Straßenbewilligung läuft ab der Zustellfiktion …“) und Docstring von
`beschwerdeEnde`. § 13 Abs 9 fingiert die Zustellung nur gegenüber Umweltorganisationen und Grundeigentümern nach Abs 8 Z 1 und 2. Für
Antragsteller und Gemeinden (Parteien nach Abs 3) läuft die Frist nicht ab diesem Tag.

Vorschlag: „Die Beschwerdefrist der Umweltorganisationen und unmittelbar betroffenen Grundeigentümer (§ 13 Abs 8) läuft ab der Zustellfiktion …“,
im Docstring ebenso („nicht für Antragsteller und Gemeinden“).

### 3.2 „je zur Hälfte“ ohne Einschränkung

`KtnStrG/Kreuzungen.lean`, Befund 1 (`verbesserung_halbe_halbe`): „Bei der Verbesserung einer bestehenden Kreuzung baut der Erhalter der höher
gereihten Straße, die Kosten werden aber je zur Hälfte geteilt“. Das gilt nach § 30 Abs 1 nur zwischen öffentlichen Straßen verschiedener
Gruppen und vorbehaltlich der Vereinbarung bei Brücken; bei nicht öffentlicher kreuzender Straße führen die Berechtigten aus. Der Satz selbst
beweist nur das Paar Gemeindestraße/Landesstraße zu einem Stichtag.

Vorschlag: Befund auf „Kreuzung öffentlicher Straßen verschiedener Gruppen, ohne abweichenden Schlüssel bei teuren Brücken“ einschränken.

### 3.3 Naturschutz als Bedingung auch in Schutzgebieten

`KtnStrG/Bewilligung.lean`, `bescheid`: „Erteilt wird nur, wenn auch sie erfüllt sind (`naturschutz`), sonst `offen`.“ § 13 Abs 7 Satz 3 nimmt
Landschafts- und Naturschutzgebiete, Nationalparks, Biosphärenparks, besondere Europaschutzgebiete und Naturdenkmale von der Zuständigkeit der
Straßenbehörde für die naturschutzrechtliche Bewilligung aus. Dort sagt Abs 7 nicht, dass die Straßenbewilligung von ihr abhängt. Das Ergebnis
`offen` ist unschädlich, der Docstring sagt zu viel.

Vorschlag: „Soweit die Straßenbehörde auch für den Naturschutz zuständig ist (nicht in den Fällen des Abs 7 Satz 3; dort ist `naturschutz` als
`.ja` einzugeben) …“.

## Klasse 4 (kleinere Unschärfen)

* **4.1** `Bewilligung.entfernbarAb`: liefert Kundmachung + 42, also den Tag, an dem die sechs Wochen erst ablaufen (in den Beispielen zugleich
  der letzte Tag der Beschwerdefrist). Nach der Zählung des § 32 Abs 2 AVG wäre „frühestens sechs Wochen nach der Kundmachung“ eher der Folgetag.
  Vorschlag: die Lesart im Docstring nennen („Tag des Fristablaufs; ob schon an ihm, lässt der Text offen“).
* **4.2** `Erhaltungspflicht.nachbarBeitrag` gibt ohne Erklärung `some 0`, `gemeindeAnteil` sonst `some 1` („1 = alles“). Beides gilt nur ohne
  Beitrag nach § 22 Abs 3 bzw. 4 und ohne besonderen Rechtstitel (§ 32); `gemeindeAnteil` nennt nur §§ 32 und 33. Vorschlag: Docstrings
  ergänzen („Beitrag nach Abs 3“, „vor Beiträgen nach Abs 3 und 4“).
* **4.3** `Kreuzungen.wiederherstellung`: ein vereinbarter Gemeindeanteil über den Kosten ergibt einen negativen Landesanteil. Vorschlag:
  außerhalb von `0 ≤ g ≤ kosten` `none`, mit Beispiel.
* **4.4** `Erhaltungspflicht.gemeindeLeistet` liest `_arbeit` nicht (AGENTS.md: keine Scheinparameter). Der Satz `jede_arbeit_gleich` weist es
  aus; einfacher wäre, den Parameter wegzulassen oder ihn zu lassen und im Docstring als bloße Aufzählung zu kennzeichnen.
* **4.5** `Bewilligung.auflagenEignung`: Der Rechtssatz spricht von einer Sicherheitsüberprüfung mit ungewissem Ausgang, der Docstring von
  jeder Prüfung. Vorschlag: „Sicherheitsüberprüfung“ sagen oder die Verallgemeinerung als Teil der Analogie nennen.

## Prüfblatt, Stichproben „ohne Wirkung“

§ 1 (Bundesstraßen ausgenommen, nicht öffentliche Straßen nur Anzeige), § 11 (nur als Vorbehalt in § 31 Abs 2, im Kopf genannt) und § 9
(Ausbaustandard, in `entspricht` aufgefangen): kein Ergebnis des Pakets ändert sich. Dagegen wirkt § 63 (nicht gelesen) auf die Deutung von
„Straßenverwaltung“ in § 34 (Fund 2.1); Zeile „35 bis 70“ sollte das nennen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Docstring und Befund an § 63 Abs 1 angepasst (§ 63 lag außerhalb des zuerst gelesenen Teils). |
| 3.1 bis 3.3 | Befund und Docstrings auf die Fälle des Textes eingeschränkt. |
| 4.1 bis 4.3, 4.5 | Lesart und Vorbehalte genannt; Anteil außerhalb der Kosten ergibt `none`, mit Beispiel. |
| 4.4 | Nicht geändert: `jede_arbeit_gleich` weist den ungenutzten Parameter aus. |
