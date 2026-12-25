# Review: Kinderbildung Kärnten, Ausnahmen (§§ 3a, 10, 20a–24, 57 K-KBBG)

Gegenstand: `AustrianLawLean/KKBBG/GruppenAusnahmen.lean`, `KKBBG/Besuchsausnahmen.lean`, `Fragen/KinderbildungAusnahmen.lean`
(Kärnten), Änderungen an `KKBBG/Gruppen.lean`, `KKBBG/Besuchspflicht.lean`, `Fragen/Kinderbildung.lean`, Prüfblatt Teil Kärnten.
Zuerst nur Gesetzestext, Fragen und Signaturen gelesen, dann der Code. Die vier Module bauen, `tools/zitate.py` ist für beide
neuen Module grün, die Grenzfälle unten sind mit `#eval` geprüft.

## Bestätigt

* Die drei Fragen: 20 Kinder mit fünf mit Behinderung nein (zählen 25); ab 2027 zwei anwesende Zusatzkinder im Kindergarten ja
  (LKT40020078); 40 Tage Urlaub offen. Staffel, Doppelzählung, 36 Monate, zweiter Montag, Alter 2./3. September, § 57 lit j ab
  1. September 2024 ohne Strafhöhe: ohne Fund.
* Rechtsprechung: Abfrage „K-KBBG“ wiederholt (LVwG 0, VwGH-Rechtssätze 0).
* Prüfblatt, „kein Einfluss“ nachgelesen: § 16a (zutreffend), § 3 und § 15 (siehe Fund 8).

## Klasse 1

1. `geburtstagInFolgemonaten` (§ 3a Abs 1, 2): Ein Geburtstag kurz nach der Aufnahme, noch im selben Monat, ergibt `offen`.
   `vorzeitigKindergarten ⟨2027,9,1⟩ ⟨2027,9,15⟩ .ja = .offen`, der 30. November dagegen `ja`. Die Kalendermonats-Lesart schließt
   den Aufnahmemonat aus und sperrt so den klarsten Fall. Vorschlag: Liegt der Geburtstag im Aufnahmemonat nach der Aufnahme,
   `ja` (erst recht); dazu ein Satz.
2. `gruppe27Genehmigungsfaehig`: „Kindergartengruppe“ wird nur als lit a gelesen, sonst `none` (nicht geregelt). Nach § 1 Abs 2
   lit b sind „Kindergärten: allgemeine und Förderkindergärten sowie alterserweiterte Kindergruppen“. Mindestens für lit d (gleiche
   Staffel wie lit a) ist `none` nicht haltbar. Vorschlag: für lit b, c, d `offen`, § 1 Abs 2 lit b im Kopf nennen.

## Klasse 2

3. Befund „Verweis auf den entfallenen § 22“: „das Modell nimmt die Bereitstellung als Eingabe“. Keine Funktion hat eine solche
   Eingabe; `strafrahmen … .keinBesuch` gibt 110 bis 440 Euro ohne jede Angabe zum Platz. Satz streichen oder Eingabe ergänzen.
4. `untersagung_grenzen`: Der Doc-Kommentar sagt „am 30. März ist offen“, bewiesen sind nur 29. und 31. März. Kein Satz oder
   Beispiel erreicht `aufnahmeStand = .untersagt` oder `.offen`.
5. Kopf `GruppenAusnahmen`: § 6 Abs 5 wird mit LKT40017871 zitiert. Geltend ist LKT40021368 (spätestens seit 1. September 2026),
   mit neuem Nachsatz zum Mindestausmaß und neuem Satz (Befristung auf höchstens drei Jahre). Die Gesamtfassung des Prüfblatts ist
   auch bei §§ 1, 14a und 57 überholt (LKT40021367, 40021369, 40021379; Kleingruppen). Die modellierten Sätze ändert das, soweit
   verglichen, nicht; Prüfblatt und Fundstelle nachziehen.

## Klasse 3

6. `Grund.urlaub`: „Fünf Wochen sind 35 Kalendertage“, das Feld heißt nur „Urlaubstage“. Wer Besuchstage zählt, bekommt für 30
   Tage (sechs Wochen) `ja`. Entweder das Feld ausdrücklich in Kalendertagen (samt Wochenenden) verlangen oder den Bereich über
   20 bzw. 25 Tagen `offen` lassen.
7. § 3a Abs 3 bis 5 (Verbleib in der Kindertagesstätte, Schulpflichtige, Mutter-Kind-Pass) sind weder modelliert noch unter
   „Nicht modelliert“ genannt. Bei `untersagt` zählt die Zustellung, nicht der „Tag des Untersagungsbescheids“.
8. Nicht genannte eingreifende Vorschriften: § 3 Abs 1, 2 (ohne Voraussetzungen keine Aufnahme mit Behinderung, `belegungZulaessig`
   sagt trotzdem `ja`; Prüfblatt „kein Einfluss“ trifft nicht zu), § 15 Abs 2 (mindestens fünf Wochen Ferien außerhalb der
   Einrichtung, berührt § 23 Abs 3 lit b), § 24 Abs 2 Satz 2 (Bescheid verpflichtet zum Kindergartenbesuch trotz Anzeige).
9. `aufnahmeStand ⟨2022,3,1⟩ none ⟨2022,5,1⟩ = .genehmigt`, obwohl es § 3a damals nicht gab (die Schwesterfunktionen geben
   `offen`). `informationRechtzeitig` ist ein hartes `Bool`, obwohl der 1. April 2028 ein Samstag ist (vgl. `anzeige24Rechtzeitig`).
10. Unmögliche Eingaben werden angenommen: ab 2027 `davonAnwesend := 5` bei `zusaetzlich := 2`; neun Schulpflichtige bei fünf
    Kindern ergibt `ja`. Ob `zusaetzlich` (Abs 4) und `gleichzeitigAnwesend` (Abs 6) Köpfe oder doppelt gezählte Kinder meinen,
    sagt weder Feld noch Lesart.
11. `pflichtAmTag`: Die „im öffentlichen Interesse gelegenen Gründe“ fehlen in Parameter `zwingenderGrund` und Doc-Kommentar.
12. § 57 (lit j ohne Strafe, lit i mit Verweis auf § 22): keine Seite unter `site/fehler/` und kein Issue (AGENTS.md 8a).
13. `python3 tools/module_erzeugen.py --pruefen` scheitert (neue Module fehlen in `AustrianLawLean.lean` und `site/module.md`).

## Klasse 4

14. Lesart „Befristung“ beschreibt ein Fristende, das nicht gerechnet wird (nur `dauerMonate`). `sieben_unter_drei`: „die siebte
    Grenze“ statt „die Grenze von sieben“. „Suchworten ‚K-KBBG‘“: abgefragt wird damit das Feld Norm, nicht der Volltext.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Geburtstag im Aufnahmemonat nach der Aufnahme: `ja`, als Lesart im Kopf (`vorzeitig_aufnahmemonat`). |
| 2 | `gruppe27Genehmigungsfaehig`: Förderkindergarten und alterserweiterte Gruppen `offen` (§ 1 Abs 2 lit b). |
| 3 | Satz zur Eingabe gestrichen; Kopf sagt, dass die Bereitstellung nicht geprüft wird. |
| 4 | `untersagung_grenzen` erreicht jeden Stand. |
| 5 | § 6 Abs 5 mit LKT40021368; Stand und Prüfblatt mit den geltenden Dokumentnummern. |
| 6 | Kalendertage am Parameter. |
| 7 | § 3a Abs 3 bis 5 unter „Nicht modelliert“; der Parameter ist der Tag der Zustellung. |
| 8 | § 24 Abs 2 Satz 2 modelliert (`erfuellbarAnderswo`); §§ 3 und 15 Abs 2 unter „Nicht modelliert“, Prüfblatt umgestuft. |
| 9 | `aufnahmeStand` vor dem 1. September 2023 `offen`; `informationRechtzeitig` als `Wertung`. |
| 10 | Widersprüchliche Eingaben geben `offen` (`unmoegliche_eingaben`); Köpfe als Lesart. |
| 11 | Doc-Kommentar von `pflichtAmTag` ergänzt. |
| 12 | Keine Seite unter `site/fehler/` in diesem Beitrag: Sie setzt ein Issue voraus; als offener Punkt weitergegeben. |
| 13 | Erledigt im Integrationsschritt (erzeugte Dateien). |
| 14 | Wortlaut berichtigt. |
