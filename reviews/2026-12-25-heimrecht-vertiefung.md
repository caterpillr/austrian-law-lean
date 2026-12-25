# Review: Heimrecht Tirol (THPG), Wien (WWPG), Kärnten (K-HG), Vertiefung (25. 12. 2026)

Zweistufig: erst Gesetzestext und Signaturen mit eigenen Antworten und Grenztagen, dann Vergleich mit den Modulen. Kein Lean-Build.
`tools/zitate.py` über die sieben Module: Zitate OK. Die Grenztage zu §§ 26, 30, 36 THPG, § 6 Abs 3 THPG, § 19 WWPG und § 6 lit g K-HG stimmen.

## Klasse 1: falsches Ergebnis

1. `TirHPG/Hilfeleistung.lean`, `betreuungsBedarf`, `betreuungsbeduerftig` (Annahme 1): Ohne Pflegegeld (Stufe 0) und bei längerem Bedarf ist das Ergebnis `.ja`.
   § 18 Abs 3 verlangt, dass die Person „Pflegegeld höchstens der Stufe 2 … bezieht“; nur bei weniger als sechs Monaten „entfällt die Voraussetzung des Pflegegeldbezuges“. Richtig ist `.nein` (`1 ≤ stufe ∧ stufe ≤ 2`).
2. `TirHPG/Hilfeleistung.lean`, `persoenlichKreis`, `persoenlichErfasst`: `oesterreich := false` ergibt `some false`, auch für Unionsbürger oder Asylberechtigte.
   § 19 Abs 2 stellt diese Personen Österreichern gleich. „Nicht modelliert“ darf nicht als Nein erscheinen; für Nicht-Österreicher `none` oder eine Eingabe „gleichgestellt“.
3. `Fragen/HeimeVertiefung.lean`, `frage_verzicht`: „Kann man mir deshalb noch 2030 die Hilfe im Heim versagen?“ wird mit „Nein“ beantwortet.
   Bei einem Verzicht am 1. Dezember 2025 geht das bis 1. Dezember 2030; bei stationärer Betreuung liefert das Modell selbst `some true`. Die Antwort hängt an Verzichtstag und Leistungsart; der Satz prüft nur ein Datum.
4. `TirHPG/Kostenersatz.lean`, `anzeigeRechtzeitig`, `anzeige_zwei_wochen` (Annahme 4): § 33 Abs 2 AVG ist fest verdrahtet, am verschobenen Montag steht fest `some true`.
   Das THPG ordnet keine Verschiebung an, und ob das AVG auf die Anzeigepflicht des § 40 passt, ist offen (AGENTS.md: Rahmen ist Parameter; §§ 26 und 36 sind hier selbst offen). Zwischen 21. und 23. März gehört `.offen` hin.

## Klasse 2: Text überzogen oder Bedingung fehlt

5. `TirHPG/Betrieb.lean`, `zugaenge`, `internet_erst_ab_mai_2025`: Vor dem 10. Mai 2025 steht für Rundfunk und Internet `false`. § 7 Abs 7 beginnt mit „Insbesondere ist sicherzustellen“; aus dem Fehlen in lit e folgt kein Nein. Ebenso `WrWWPG/Bewohner.lean`, `versammlungsrecht` unter 50 (§ 4 Abs 2: „insbesondere folgende Rechte“; § 5 Abs 5 nennt keine Untergrenze).
6. Köpfe zum Geltungsbeginn stimmen nicht: `KtnHG/Bewohner.lean` sagt, die Funktionen zu § 6 antworten vor dem 1. 10. 2017 nicht; nur `tariferhoehungRechtzeitig` tut das (`kopieAufzubewahren`, `traegerDarfAnnehmen`, `beschaeftigteDarfAnnehmen` nicht). `TirHPG/Kostenersatz.lean` sagt, vor 2022 antworte das Modell nicht; `ersatzpflichtBezieher` und `nachsichtErlaubt` haben keinen Stichtag.
7. `WrWWPG/Bewohner.lean`, `statistikEnde` (Annahme 2): „lässt die Tage bis zum nächsten Werktag offen“. Es gibt keine solche Funktion, nur ein `Datum`.
8. `Fragen/HeimeVertiefung.lean`, `frage_haft`: „Die Geldstrafe liegt beim ersten Mal zwischen 3.000 und 30.000 Euro“ für jedes Heim ohne Bewilligung. Für Einrichtungen nach § 16 Abs 2a gilt lit b Z 1: 1.500 bis 15.000 Euro.
9. `KtnHG/Bewohner.lean`, `traegerDarfAnnehmen`, Befund „dürfen annehmen“, `frage_mitarbeiterin`: § 6 Abs 2 lit j regelt nur, was die Verträge enthalten müssen. Dass er von gemeinnützigen Trägern nichts verlangt, erlaubt die Annahme nicht (`.ja` aus Schweigen); ebenso folgt das „Nein“ für Beschäftigte erst aus ihrem Vertrag (Z 2), was die Antwort nicht sagt.
10. `WrWWPG/Bewohner.lean`, Befund „ab 50 Bewohnern immer mindestens einer“: `vertreterZahl 75 = none`, und `vertreter_zwischen_offen` beweist keinen Allsatz.
11. PRUEFBLATT / „Nicht modelliert“: „7-18 … Inhaltspflichten ohne Rechenregel“ ist falsch. § 17 Abs 6 WWPG: Dokumentation „zehn Jahre nach Beendigung des Heimaufenthalts aufzubewahren“ (bei Tirol und Kärnten modelliert). Auch § 24 Abs 2 THPG (bis zu 90 Tage qualifizierte Kurzzeitpflege je Kalenderjahr) steht unter „Träger/Arten“, obwohl er eine Zahl hat.

## Klasse 3: kleiner

12. `TirHPG/Betrieb.lean`, `pflegedienstleitungNoetig` (Annahme 4): § 9 Abs 4 sagt „in Heimen mit mehr als 50 Personen“, Abs 2, 3 und 5 „für die Betreuung von mehr als 50 Personen bestimmt“. Die Lesart ist genannt, aber kein Satz zeigt den Unterschied.
13. `WrWWPG/Bewohner.lean`, `informationGenuegt`: „zumindest monatlich“ als „höchstens ein Monat Abstand“ ist eine Lesart (auch: einmal je Kalendermonat), nicht unter Annahmen.
14. `TirHPG/Betrieb.lean`, `vorlaufMonate`: Der `stichtag` „an dem anzuzeigen ist“ hängt selbst an der gesuchten Frist. Einstellung am 1. 1. 2025: nach neuem Recht Anzeigetag 1. 9. 2024, nach altem 1. 7. 2024; dieser Übergang ist offen.
15. `TirHPG/Hilfeleistung.lean`, `angesetztPflegegeldZehntel`: „ausgezahlten Pflegegeld“ und „Ruhensbeträge … im Betrag enthalten“ widersprechen sich (Einbehaltenes ist nicht ausgezahlt); Gefahr des doppelten Abzugs.
16. `KtnHG/Strafen.lean`, `ersatzfreiheitsstrafeTage (_ : Stufe) := 0`: Konstante mit ungelesenem Parameter (AGENTS.md: kein Modell).
17. `TirHPG/Kostenersatz.lean`, `geht_ueber`: Der Vorbehalt „sofern sich aus § 46 nichts anderes ergibt“ (§ 35 Abs 1) fehlt als Eingabe und als Annahme.

## Klasse 4: Prosa

18. `verjaehrung_jahresende`: „nichts mehr offen außer nach der Verschiebungslesart“ ist verworren; der 31. 12. 2029 ist ein Montag, es gibt keine Verschiebung.
19. `frage_statistik`: „Offen, ob ein freier Tag die Frist verschiebt“; der 29. 2. 2028 ist ein Dienstag.
20. `TirHPG/Betrieb.lean`, Geltungsbeginn: Der Satz zu „2019 … 2012“ ist unverständlich; § 14 Abs 6 steht zudem schon in `TirHPG.Anzeige` (`anzeigeAbs14Abs6Rechtzeitig`, ohne Stichtag).
21. Namen: `durchsetzbar` prüft nur die Verjährung; `festhaltenZulaessig false … = .ja` prüft nur § 7 Abs 6.

## Stichproben

Selbst gelesen: § 8 THPG (nur Amtsdauer und Organisation, stimmt), § 24 THPG und § 17 WWPG (siehe Fund 11). Rechtsprechung wiederholt über `ris_gate.py`:
Lvwg ‚THPG §27‘ 0, Vwgh ‚Tiroler Heim- und Pflegeleistungsgesetz‘ (Rechtssätze) 0, Lvwg dieselbe Norm (Entscheidungstexte) 0. Die Angabe zu § 20 K-HG (`LKT40011766`, gleiche Beträge) ist mit Stichtag 1. 1. 2018 bestätigt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `betreuungsBedarf` verlangt Stufe 1 oder 2 (außer bei kurzem Bedarf). |
| 2 | Gleichstellung als Wertung, Ergebnis `Wertung`. |
| 3 | Frage auf Verzichtstag und stationäre Pflege festgelegt. |
| 4 | Ergebnis `Wertung`, zwischen Ende und Werktag offen. |
| 5 | `genannteZugaenge` (nur ‚genannt‘); Versammlungsrecht unter 50 offen. |
| 6 | Stichtage ergänzt, Köpfe genauer. |
| 7 | Annahme 2 berichtigt. |
| 8 | Antwort nennt § 16 Abs 2a. |
| 9 | Aus Schweigen nur `offen`; Funktion und Frage neu gefasst. |
| 10 | Befund berichtigt. |
| 11 | § 17 Abs 6 WWPG und § 24 Abs 2 THPG modelliert. |
| 12 | Lesart im Docstring genannt; kein eigener Satz, weil die Belegung keine Eingabe ist. |
| 13 | Als Annahme 4 genannt. |
| 14 | Docstring nennt den offenen Übergang. |
| 15 | Docstring und Eingabe klargestellt. |
| 16 | `ersatzfreiheitsstrafeErlaubt` liest die Dauer. |
| 17 | Als Annahme 5 ausgewiesen. |
| 18 | Docstring neu. |
| 19 | Antwort berichtigt. |
| 20 | Abschnitt neu, Verweis auf `TirHPG.Anzeige`. |
| 21 | `nichtVerjaehrt`, `abs6StehtNichtEntgegen`. |
