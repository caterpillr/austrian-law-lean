# Review: FreiwG Förderung, Freiwilligenrat, Fonds, Fahrtkosten, Geltung (25. 12. 2026, zweite Gegenprüfung)

## Umfang und Vorgehen

`AustrianLawLean/FreiwG/{Organisation,Rat,Fonds,Fahrtkosten,Geltung}.lean`, `Fragen/Freiwilligenorganisation.lean`,
die geänderten Listen „Nicht modelliert“, die Zeile in `site/befunde.md`, Stichproben aus dem Prüfblatt. Zuerst nur
Normtexte (Zwischenspeicher) und Fragen mit eigenen Antworten und Grenztagen, danach der Vergleich mit dem Modell.
Keine RIS-Abfragen, kein Build. Die erste Review-Datei wurde erst nach den eigenen Funden gelesen.

## Funde

### Klasse 1

Keine.

### Klasse 2

1. `FreiwG/Fahrtkosten.lean`, `Fahrt.aufKostenDesBundes` mit `rueckersatzCent`: Das Feld meint laut Doc-Kommentar auch
   „Karte bezahlt“. Damit verlangt das Modell für eine Privatfahrt mit dem vom Bund gestellten KlimaTicket den Ersatz
   eines Fahrpreises. § 13a Abs 4 spricht vom „hierfür geleisteten Fahrpreis“; ob bei einer Netzkarte (Abs 3) für eine
   einzelne Fahrt ein solcher geleistet ist, sagt der Text nicht. Behebung: Das Feld auf den für diese Fahrt geleisteten
   Fahrpreis beschränken („Karte bezahlt“ streichen) und den Netzkartenfall unter „Lesarten“ als nicht entschieden nennen.
2. `site/befunde.md`, Eintrag „Freiwilligengesetz: Was die Novellen 2023 und 2026 still geändert haben“: Der Satz über
   „mehr als ein Viertel aller Mitglieder“ ist keine Änderung dieser Novellen; §§ 33 und 34 gelten unverändert seit
   1. 6. 2012 (so auch `FreiwG/Rat.lean`). Behebung: Überschrift neutral fassen oder beim Satz „schon seit 2012“ ergänzen.

### Klasse 3

3. `Fragen/Freiwilligenorganisation.lean`, `frage_ohne_pass`, und `FreiwG/Organisation.lean`, „Befunde“
   (`eine_bedingung_lesarten`): „stellt aber keinen Freiwilligenpass aus“ bzw. „keinen Freiwilligenpass ausstellt, war
   nach der alten Fassung nicht förderbar“. § 3 Abs 3 Z 2 (alt: Abs 4) verlangt die Ausstellung nur „auf deren
   Verlangen“. Hat niemand den Pass verlangt, ist die Bedingung erfüllt (so auch `ohne_verlangen`), und die Antwort ist
   in beiden Fassungen eine andere. Behebung: an beiden Stellen „obwohl Freiwillige ihn rechtzeitig verlangt haben“.
4. `FreiwG/Rat.lean`, `keinHindernisAbs3`: Die Funktion ist die Identität und damit kein Modell (AGENTS.md, „keine
   Scheinparameter“). Behebung: Definition samt Beispiel streichen und § 32 Abs 3 unter „Nicht modelliert“ führen.

### Klasse 4

5. `FreiwG/Organisation.lean`, Kopf, und `frage_auslandsdienst_2022`: Für § 27a sind `NOR40198301` (laut RIS
   1. 1. 2018 bis 4. 4. 2020) und `NOR40254780` (ab 1. 1. 2023) genannt. Die 2022 geltende Fassung (ab 5. 4. 2020) fehlt,
   die Antwort nennt aber „die damals geltende Fassung“. Behebung: diese Fassung lesen und mit Dokumentnummer nennen.
6. `FreiwG/Fonds.lean` („§§ 36 bis 41 bis 31. 8. 2023“ gelesen) und `FreiwG/Organisation.lean` (§ 4 vor dem
   1. 9. 2023: kein Staatspreis, „in periodischen Abständen“): Für die früheren §§ 4, 37, 38, 39 und § 36 vor 2020 ist
   keine Dokumentnummer genannt, das Modell rechnet damit ab 2012. Behebung: Nummern nachtragen.
7. `FreiwG/Rat.lean`, „Befunde“: „wenn 10 oder 11 anwesend sind; fünf genügen nie (`viertel_scharf`)“. Der Satz zeigt
   weder 11 Anwesende noch „nie“. Behebung: `beschlossen true 20 11 6 = true` ergänzen und für „nie“
   `beschluss_mehr_als_ein_viertel` nennen.
8. Sätze, die nur eine Definition auswerten, stehen ohne Kennzeichnung als Schlüsselsätze in der Modultabelle:
   `natuerliche_person_ohne_bezug` (`Fonds`), `altTraeger_grenzen` (`Geltung`), `funktionsdauer_entfallen` (`Rat`),
   `auslandsdienst_betraege` (`Organisation`). Behebung: im Doc-Kommentar „entfaltet die Definition“.
9. `FreiwG/Organisation.lean`, `Posten.auslandsdienst`: „§ 27a Abs 1 … jährlich“. 2016 und 2017 standen die 720 000 Euro
   in Abs 2 Z 1 und gingen an den Förderverein. Behebung: Doc-Kommentar ergänzen.

## Ohne Befund

Grenztage 27. 10. 2026, 1. 10. 2026, 30. 9. 2026, 2. 3. 2026, 30. 9./1. 10. 2023 und 5. 4. 2020; Mehrheit und
Beschlussfähigkeit (§ 34); Enthebung (§ 32 Abs 5, Z 4 erst ab 1. 9. 2023); Rückzahlungsvorbehalt (§ 39) mit
ausgewiesener Lesart; Inkrafttreten nach § 46 Abs 15 bis 18. Prüfblatt, erneut gelesen: §§ 14 und 17 (in
`Sozialjahr.lean` modelliert), §§ 28 bis 30 (Ziele und Aufgaben ohne Rechtsfolge für die Ergebnisse) und § 42
(abgabenrechtliche Stellung, als nicht modelliert geführt).

## Erledigung

| Befund | Erledigung |
|---|---|
| K2-1 (Netzkarte) | Behoben: Feld meint den je Fahrt geleisteten Fahrpreis; Netzkartenfall als nicht entschieden unter „Lesarten“. |
| K2-2 (Befund-Eintrag) | Behoben: „Schon seit 2012 gilt“. |
| K3-3 (Freiwilligenpass) | Behoben: „obwohl er rechtzeitig verlangt wird“. |
| K3-4 (Identitätsfunktion) | Behoben: gestrichen, § 32 Abs 3 unter „Nicht modelliert“. |
| Klasse 4 | Satz zu `viertel_scharf` und Docstring zu 2016/17 berichtigt. Dokumentnummern früherer Fassungen und Kennzeichnung einzelner Entfaltungssätze nicht nachgetragen (kein Ergebnis betroffen). |
