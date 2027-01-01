# Semantische Gegenprüfung: Oö SammlG, Sbg Kleingartengebiets-VO, Tir PrivatzimmerG, Tir Baulärm-VO

Nur gelesen (Normtexte), nicht gebaut, kein RIS. Nicht prüfbar: VwGH-Zitate zu Tir PVG § 2 Abs 1 lit a (Rechtssätze nicht im Zwischenspeicher), Trefferzahlen der Judikatur.
Geprüft und richtig: alle Zellen der drei Bauzeit-Tabellen samt Grenzen 50/100/200/400 m, Samstagsgrenzen 6/15/19, 14 m²/10 m², 10 Betten, Strafrahmen mit Stichtagen.

## Klasse 1 (falsches Ergebnis)

1. `OoeSammlG/Sammlung.lean`, `subsidiaritaetFrei`, `subsidiaritaet_bis_2013`, Befund „Subsidiaritätsklausel fiel“: ab 1. 1. 2014 gibt eine gerichtlich strafbare Tat `ja` (steht nicht entgegen). Falsch: Ohne eigene Klausel gilt § 22 Abs 1 VStG (`NOR40147707`, im Repo schon geführt, z. B. KtnCPG/Strafen, StKAG/Betrieb); die Tat ist nur strafbar, wenn sie keinen gerichtlichen Tatbestand bildet. Vorschlag: ab 2014 `nicht gerichtlichStrafbar` (nur die „strengere Strafe“ entfällt; Zeit vor Geltung des heutigen § 22 prüfen); Satz, Befund, Docstrings und Geltungsbeginn anpassen.
2. `TirBLV/Bauzeiten.lean`, `ergebnis`, `stichtag_2016`: der 16. 12. 2016 gibt `none`. Das RIS-Datum 16. 12. 2016 (`LTI40039212`) ist der erste Geltungstag (Kundmachung LGBl 135/2016 „mit Ablauf des Tages“, also Vortag). Vorschlag: `Datum.lt stichtag ⟨2016,12,16⟩`; Satz auf 15./16. 12.; Abschnitt „Geltungsbeginn“ und Befund anpassen.
3. `TirBLV`, `Zeitpunkt`/`zulassungZeit`: `ruhetagMorgen`/`ruhetagGestern` sind frei, obwohl nach Samstag immer und vor Montag immer ein Sonntag liegt. `⟨5,false,22,false,false⟩` gibt `offen` (richtig: `nurAusnahme`); Montag 3 Uhr `⟨0,false,3,false,false⟩` gibt die Werktags-Nachtzelle, bei Abstand >200 m (hoch) `+` (richtig: `nurAusnahme`, § 3 Abs 3). Vorschlag: in `ruhetag` zusätzlich `wochentag == 5 && 22 ≤ stunde` und `wochentag == 0 && stunde ≤ 5`.

## Klasse 2 (falsche oder überzogene Prosa)

4. `TirBLV`, Befund „Der Samstag um 22 Uhr hängt am Sonntag danach … Ohne Sonntag am Folgetag bleibt es offen“ und Docstring/zweite Hälfte von `samstag_vor_sonntag`: einen Samstag ohne Sonntag danach gibt es nicht; der Text hat dort keine Lücke. Mit Fund 3 streichen.
5. `TirBLV`, Beispiel „am 17. Dezember 2016 … (Dienstag …)“: der 17. 12. 2016 ist ein Samstag, gerechnet wird `wochentag := 1`. Vorschlag: Stichtag 20. 12. 2016 (Dienstag).
6. `Fragen`, `frage_sammeln_ohne_bewilligung`: „Ausgenommen sind nur … (§ 1 Abs 2 Z 1 bis 5)“ lässt Z 6 (Sammlungen in Schulen nach § 46 SchUG) weg. Vorschlag: Z 6 nennen, „nur“ streichen.
7. `Fragen`, `frage_gewaechshaus_salzburg`: „Ja, bis einschließlich 10 m²“ ohne Bedingung; ein beheiztes oder mehrgeschoßiges Gewächshaus ist auch darunter verboten (§ 2 Abs 1 Z 1, 2). Vorschlag: „wenn eingeschoßig, ohne Heizung/Feuerstätte/Abgasfang; anderes Baurecht bleibt“.
8. `Fragen`, `frage_sonntag_tirol` (auch `frage_samstag_22_tirol`) und `TirBLV` Befund/`ruhetag_nur_ausnahme`: „nur mit Ausnahmebewilligung“ ohne Vorbehalt; nach § 5 Abs 2 entfällt sie, wenn nachweislich niemand dauerhaft dort ist, und § 3 Abs 4 erlaubt Abschlussarbeiten (das Modul selbst wendet § 5 auf das Fenster an). Vorbehalt ergänzen; Docstring „Ruhetag ohne Ausnahme gibt es nicht“ umformulieren.

## Klasse 3 (Grenze oder Lesart nicht markiert)

9. `OoeSammlG`, `Antrag`/Beispiel „endete … vor der Grenze … bleibt `ja`“ (`konkursEroeffnet := nein`, beendet 30. 12. 2023): setzt stillschweigend die Lesart, Z 1 erfasse beendete Verfahren nicht, die das Modul „offen“ nennt. Im Beispiel als Lesart nennen und Gegenstück mit `offen` zeigen (oder bei beendetem Verfahren Z 1 = `offen`).
10. `TirPVG`, `wohnungsverband`: lit a verlangt „zum gemeinsamen Hausstand gehören“; Wohnungsverband im selben Haus ist laut Text nur „jedenfalls“ hinreichend. Das Modell macht daraus die notwendige Bedingung. Feld für den Hausstand führen oder Lesart (Reichweite von Ra 2023/06/0095: nur „selbes Haus reicht nicht“) in den Annahmen nennen.
11. `SbgKGV`, `standflaecheCm2` „ohne Veranda (… lit b und Z 4)“: den Veranda-Abzug nennt nur Z 3 lit b, nicht Z 4; `verandaCm2` eines Gewächshauses wird ignoriert (9 m² + 5 m² Veranda = zulässig). Als Lesart nennen oder beim Gewächshaus zusammenzählen.
12. `TirPVG`, `stehtNichtEntgegenMitStichtag (beginn …)`: eine 2019 begonnene, heute laufende Vermietung unterliegt dem heutigen § 2, bekommt aber `none`. Parameter als Beurteilungstag führen.
13. `OoeSammlG`, `verlaesslich`: bei juristischen Personen verlangt § 2 Abs 3 Z 2 einen namhaft gemachten Verantwortlichen mit maßgeblichem Einfluss; weder Eingabe noch Annahme. Im Docstring ergänzen.
14. `TirBLV`, Stunde: Arbeit 18.30 bis 19.30 wird nach dem Beginn bewertet (still `+` für den Abendteil). In den Annahmen sagen, dass jede berührte Stunde einzeln zu prüfen ist.

## Klasse 4 (Stil)

15. `TirBLV`: die „Gegenlesart nur Nachtstunden“ zu § 3 Abs 3 ist mit „endend mit 6.00 Uhr des Folgetages“ kaum vertretbar; „nach der hier gewählten Lesart“ in der Frage streichen. § 1 Abs 2 (Verantwortung) fehlt unter „Nicht modelliert“. Die konstanten Stufen der Anlage 1 wären ohne `lg` rechenbar.
16. `Fragen`, `frage_abend_tirol`: „nachweislich“ fehlt bei § 5. `OoeSammlG` „gilt seit der Kundmachung“ statt „mit Ablauf des Tages der Kundmachung“.
17. `TirPVG`: Befund „Löschfrist“ nennt die Definition statt `loeschung_spaetestens_beispiel`; „tatsächlich wohnen“ (VwGH) gehört in »…«. `SbgKGV`: Befund „nur für Aufenthaltsbauten“ auch mit `holzbau_bei_gewaechshaus_ohne_wirkung` belegen.

## Erledigung

* 1 bis 8: behoben (Subsidiarität ab 2014 nach § 22 Abs 1 VStG, erster Geltungstag, Ruhetag am Samstagabend und Montagfrüh, Fragen und Befunde).
* 9, 11: Lesart am Beispiel bzw. im Modul genannt. 10, 12: behoben. 13, 14: im Docstring bzw. in den Annahmen.
* 15: § 1 Abs 2 steht unter „Nicht modelliert“; die Gegenlesart zu § 3 Abs 3 bleibt als nicht gerechnet genannt.
* 16, 17: behoben.
