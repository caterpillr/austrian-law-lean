# Review: Salzburger Wohnbauförderungsgesetz 2025, Vertiefung (25. 12. 2026)

Semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden Gesetzestext (alle Bestimmungen, dazu
die früheren Fassungen von §§ 25 und 27) und die Fragen ohne Antworten gelesen und beantwortet, erst danach das Modell
(`AustrianLawLean/SbgWFG/{Personen,Mietwohnung,Rueckzahlung,Vertrag,Wohnbeihilfe}.lean`,
`AustrianLawLean/Fragen/WohnbaufoerderungSalzburg.lean`). Kein Lean-Build. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis, 2 verzerrte Aussage oder unmarkierte Lesart, 3 Lücke oder fehlendes Beispiel, 4 Prosa.

## Ergebnis

Die Grenztage (drei Monate Schwangerschaft, 45. Geburtstag, 16. Juli 2026, 25. Jahrestag, 12-Monats-Annahme, Mindestbaurecht bei
Mietwohnungen, 15 Jahre Sanierung) und die Antworten auf zehn der elf Fragen stimmen mit meinen eigenen überein. Abweichung bei
Frage 8 (Eigenanteil), dazu drei weitere falsche Ergebnisse: Wohnheim mit altem Baurecht, Kündigung nach Z 4 bei Eigentum,
Flächenerhöhung mit Gutachten ohne Quadratmeterangabe.

## Klasse 1

### 1. Eigenanteil über einem Viertel ist möglich
`Wohnbeihilfe.lean`, `## Befunde` und `eigenanteil_hoechstens_viertel`; `Fragen`, `frage_eigenanteil`.
Wortlaut Befund: „Wer die Wohnbeihilfe in voller Höhe erhält, trägt höchstens ein Viertel des Haushaltseinkommens selbst“.
Antwort der Frage: „Nein, solange kein Mindestbetrag die Auszahlung unterbindet“.
Gegenbeispiel aus `hoehe_beispiele`: Aufwand 600 €, 80 m² bei 65 m² förderbar, Einkommen 1.500 €, Beihilfe 187,50 €. Selbst zu
tragen sind 412,50 €, das sind 27,5 %. § 32 Abs 1 und 2 begrenzen nur den auf die förderbare Fläche entfallenden Aufwand aus Z 1
bis 3; Mehrfläche und Betriebskosten bleiben beim Mieter. Der Satz beweist nur `massgeblich - z ≤ h + e/4`.
Vorschlag: Antwort „Ja“ (die 25 % gelten nur für den maßgeblichen Aufwand) mit diesem Zahlenbeispiel als Satz; Befund und
Theoremname entsprechend einschränken.

### 2. Wohnheime: 66 Jahre gelten nicht für Baurechtsverträge von vor 2025
`Mietwohnung.lean`, `wohnheimFoerderbar`, `wohnheim_fassungen` („Baurecht unter 66 Jahren nie“).
§ 50 Abs 2 Satz 1: „Die Mindestdauer von 66 Jahren gemäß den §§ 23 Abs 2 Z 1 und 27 Abs 2 gilt nur für Baurechtsverträge, die ab
Inkrafttreten dieses Gesetzes abgeschlossen werden.“ Die Funktion hat kein Vertragsdatum und gibt für einen Vertrag von 2020 über
50 Jahre `some false`. Für Mietwohnungen nennt Satz 2 40 Jahre, für Wohnheime nennt das Gesetz keine Ersatzdauer.
Vorschlag: Vertragsdatum als Eingabe; vor 2025 keine Mindestdauer aus § 27 Abs 2 (`none` oder offen, nicht 40 übertragen); Satz und
Docstring ändern; § 50 Abs 2 Satz 1 zitieren.

### 3. Z 4 bei Eigentum: nicht „sofort“
`Vertrag.lean`, `z4Erfuellt`, `z4_miete_androhung` („bei Eigentum ohne Androhung sofort“), `grundLiegtVor`, `kuendigung`.
§ 39 Abs 1 Z 4 verlangt, dass die Rechte „entgegen § 8 Abs 1 Z 5 und Abs 3 nicht aufgeben“ werden. § 8 Abs 1 Z 5 gibt dafür ein
Jahr ab Bezug, Abs 3 erlaubt die Erstreckung auf drei Jahre und Ausnahmen. `z4Erfuellt false none false` ist am ersten Tag `true`;
mit Mahnung und drei Monaten folgt `.ja`, obwohl das Jahr noch läuft. Auch bei Miete prüft die Funktion die Jahresfrist nicht.
Vorschlag: Bezugstag und Erstreckung als Eingaben (oder eine Eingabe „entgegen § 8 nicht aufgegeben“ statt `!erledigt`), Grenzfall
am Jahrestag.

### 4. Gutachten ohne ausgewiesene Fläche ergibt 0 statt 10 m²
`Personen.lean`, `erhoehungMax`.
§ 11 Abs 3: Z 2 verlangt ein Gutachten, das die Notwendigkeit der größeren Fläche bestätigt; begrenzt ist die Erhöhung mit der im
Gutachten ausgewiesenen Fläche, „ansonsten mit 10 m²“. `gutachtenFlaeche : Option Nat` wirft „kein Gutachten“ und „Gutachten ohne
Flächenangabe“ zusammen: Eine behinderte Person ohne Pflegegeld mit bestätigendem Gutachten bekommt `erhoehungMax 0 none = 0`.
Vorschlag: eigene Eingabe für das Gutachten (keines, ohne Fläche, mit Fläche) und ein Beispiel.

## Klasse 2

### 5. Fristen mit Handlung ohne Verschiebung und ohne Lesart
`Vertrag.lean`, `kuendigung`, `z4Erfuellt`, `grundLiegtVor` (Z 5), `kuendigungsfristEnde`.
An Nachfrist, Sechs-Monats-Frist, Bezugsfrist und Kündigungsfrist (Abs 3) hängt jeweils eine Handlung; sie werden am rechnerischen
Tag beendet. Beispiel: Mahnung 10. 1. 2027, Nachfrist bis Samstag 10. 4. 2027; `kuendigung` gibt am Sonntag 11. 4. `.ja`. Nach
`AGENTS.md` (Fristen) bleibt das offen. Vorschlag: `Ende` aus `Grundlagen/Fristende` verwenden, zwischen beiden Enden `offen`.

### 6. „bis zur Dauer von drei Jahren“ als 36 Monate insgesamt festgelegt
`Vertrag.lean`, `bezugsfristEnde`, `bezugsfrist_grenzen`.
§ 39 Abs 1 Z 5 lässt auch die Lesart zu, dass die Erstreckung selbst bis zu drei Jahre reicht (42 Monate). Die Festlegung steht nur
im Docstring, nicht als Lesart mit Gegenlesart. Vorschlag: Zwischen Monat 36 und 42 `offen`, sonst in `## Lesarten` aufnehmen.

### 7. `wohnraeume` widerspricht § 50 Abs 1 Z 1, und der Kopf stimmt nicht
`Personen.lean`, `## Geltungsbeginn`, `wohnraeume`, `raeume_beispiele`.
Der Kopf sagt, für Altförderungen gelten §§ 11 und 12 (so auch `gilt2025 .wohnnutzflaeche`), und „die Funktionen mit `stichtag`
(Tag des Ansuchens) geben davor `none`“. `wohnraeume` gibt damit für eine vor 2025 beantragte Förderung `none`, obwohl § 12 für die
Vergabe gilt. Außerdem geben `ungeborenesKindZaehlt`, `lebensgefaehrteNahestehend` und `wachsendeFamilie` vor 2025 nicht `none`.
Vorschlag: `stichtag` in `wohnraeume` als Tag der Vergabe führen und den Satz im Kopf berichtigen.

### 8. Befunde zur Rückzahlung sagen mehr als die Sätze
`Rueckzahlung.lean`, `## Befunde`.
„Die Rückzahlung sinkt mit jedem weiteren Monat“: `rueckzahlung_monoton` beweist nur, dass `anteilCent` nie steigt; bei
Eigentumsförderung bleibt der Betrag 48 Monate lang gleich. „Bis dahin ist alles zurückzuzahlen“ (Ende des fünften Jahres)
widerspricht der eigenen Lesart, wonach Monat 49 bis 59 offen sind (`sprung_nach_fuenf_jahren`). „mehr als der Zuschuss“:
`mehr_als_zuschuss` gilt nur für Vielfache von 600 Cent.
Vorschlag: „steigt nie“; „bis 48 Monate voll, im fünften Jahr offen, ab 60 Monaten anteilig“; Beträge-Annahme nennen.

### 9. Befund zur Meldefrist sagt das Gegenteil des Satzes
`Wohnbeihilfe.lean`, `## Befunde`: „Eine Meldefrist von einem Monat endet je nach Regel verschieden (`meldefrist_samstag`)“.
`meldefrist_samstag` beweist, dass beide Regeln auf denselben Montag führen. Vorschlag: „rückt vom Samstag auf den Montag“, oder
ein Beispiel wählen, in dem die Regeln wirklich auseinandergehen, falls es eines gibt.

### 10. „für jede weitere Person 1 Wohnraum mehr“ bei Alleinerziehern
`Personen.lean`, `raeumeBesonders`.
Alleinerzieherin mit drei Kindern: 5 Räume (4 Personen). Mit vier Kindern (5 Personen) gibt das Modell ebenfalls 5. Die letzte
Tabellenzeile lässt sich auch ab der besonderen Zeile zählen (dann 6). Die Lesart „höchste Zeile“ entscheidet das nicht.
Vorschlag: als Lesart nennen und eine Spanne oder `offen` geben (wie bei § 11 Abs 2 Z 2).

### 11. Mehrere Festbetragspfandrechte
`Rueckzahlung.lean`, `darfVorangehen`.
§ 17 Abs 2 Z 1: „Festbetragspfandrechte … bis zur Höhe des Zuschusses“ (Mehrzahl). Das Modell prüft jedes Recht einzeln; zwei
Rechte zu je 1.000 bei Zuschuss 1.000 sind beide `true`. Vorschlag: Eingabe als Summe der vorrangigen Festbeträge oder Lesart nennen.

### 12. Übergang nach § 50 Abs 1 Z 3 bis 5 nicht durchgereicht
`Mietwohnung.lean`, `errichtungFoerderbar`, `sanierungFoerderbar`; `Vertrag.lean`, `gilt2025`.
Objektförderungen, beantragt bis 31. 1. 2025 mit Baubeginn bis 31. 5. 2025, und Sanierungsansuchen bis 30. 6. 2025 unter den
Bedingungen der Z 4 und 5 bleiben beim S.WFG 2015. Beide Funktionen und `gilt2025 .foerderungsvoraussetzungen` geben dafür ein
Ergebnis nach neuem Recht. Vorschlag: `none` in diesem Fenster oder Eingabe „Altrecht nach Z 3 bis 5“, mindestens Vermerk im Kopf.

### 13. Kaution bei Finanzierungsbeitrag
`Mietwohnung.lean`, `kautionZulaessig`; `Fragen`, `frage_kaution` („und nur wenn“).
§ 25 Abs 5 sagt „ist zulässig, wenn“, nicht „nur wenn“. Die Lesart steht im Kopf, aber nicht im Docstring der Funktion, die fest
`false` gibt (auch für eine Kaution von 0). Vorschlag: Lesart im Docstring nennen, „nur“ in der Antwort als Lesart kennzeichnen.

## Klasse 3

### 14. „Nicht modelliert“ ist unvollständig
Es fehlen: § 20 Abs 1 (Objektförderung: kein Baubeginn vor dem Förderungsvertrag ohne Zustimmung; `errichtungFoerderbar` gibt `.ja`
auch nach verbotenem Baubeginn), § 6 Abs 3 (offene WGG-Mängel), § 29 Abs 1 (wer antragsberechtigt ist, Zustimmung bei
Reihenhäusern), § 25 Abs 3 Z 2 Satz 2 (Umwandlung nur mit Nachweis der Gemeinschaft), § 51 Abs 2 (höchstens fünfzehn Jahre bei
Startwohnungen), § 33 Abs 2 und 3 (`hoehe` rechnet nur § 32, die erweiterte Beihilfe geht vom Hauptmietzins aus), § 34 Abs 3 und 6
(Gründe für Einstellung und Rückzahlung, Ausnahme rückwirkende Pension).

### 15. Identitäten als Modell
`Vertrag.fristlos` und `Rueckzahlung.rueckzahlbarBetrag` sind Identitäten, `zinsenAbKuendigung` nur eine Negation. `AGENTS.md`:
kein Modell. Vorschlag: streichen oder mit den übrigen Voraussetzungen verbinden.

## Klasse 4

16. `frage_wachsende_familie`: Die Frage ist keine Ja/Nein-Frage, die Antwort beginnt mit „Ja“. Außerdem fehlt, dass bei einer
    Mietwohnung über 70 m² nach Wohnräumen bemessen wird (§ 12) und dass Lebensgefährten § 3 Abs 2 Z 1 lit e erfüllen müssen.
    Vorschlag: Frage als „Sind 100 m² förderbar?“ stellen.
17. `Wohnbeihilfe.erweiterteVoraussetzungen`: Der Docstring nennt `mietvertrag25`, der Parameter heißt `nahestehend25`.
18. `Mietwohnung`, `befristungZulaessig` und `## Lesarten`: Die kürzere Befristung mit Zustimmung setzt „begründete
    Ausnahmefälle“ voraus; die Zusammenfassung lässt das weg.
19. `frage_altfall` („die Förderungsvoraussetzungen bleiben die alten“) und `Vertrag`, `## Befunde`: Auch begünstigte Person
    (§§ 8 bis 10), Einkommen, Wohnnutzfläche und § 34 wechseln ins neue Recht. Der Docstring von `altfall_kuendigung` nennt die
    Wohnbeihilfe, der Satz prüft sie nicht.
20. `rueckzahlung_frist_raten`: „Raten bis 36 Monate nach der Glaubhaftmachung“; das Gesetz sagt „verteilt auf höchstens drei Jahre“
    und knüpft nicht an die Glaubhaftmachung an.
21. `Rueckzahlung.gefoerdert`: Der Docstring spricht von der Wohnung, gerechnet wird je Zuschuss (§ 3 Abs 1 Z 15 lit a „oder“ lit b).
22. `Rueckzahlung.abgesehenWerdenKann`: Die Fälle überschneiden sich (nahestehende, zugleich begünstigte Person ohne Benützung);
    im Docstring sagen, dass dann `.beguenstigt` zu wählen ist.

## Eigene Antworten und Grenztage (vor dem Modell)

1 Offen (mehr als drei Monate, Bestätigung, Mutter im Haushalt). 2 100 m². 3 nicht 90 sicher; 80, Mitzählen des zweiten Kindes
offen. 4 Nein, 18.000 €. 5 Ja. 6 Nein, fünf Jahre. 7 Nein. 8 Ja (abweichend vom Modell, Fund 1). 9 Nein. 10 Nein. 11 Ja.
Drei Monate ab 30. 11.: Ende 28. bzw. 29. 2., im Modell ebenso. Zusicherung vom 29. 2. 2028: 28. 2. 2029, im Modell ebenso.
45. Geburtstag eines am 29. 2. Geborenen: das Modell endet am 28. 2.; vertretbar, nicht als Lesart genannt.

## Prüfblatt und Judikatur

Nachgelesen: §§ 6, 20 und 30. §§ 6 Abs 3 und 20 sind nicht ohne Wirkung auf das Ergebnis von `errichtungFoerderbar` (Fund 14);
§ 30 ohne Fund. Daneben: „§ 10 Abs 2 entspricht § 12“ im Prüfblatt stimmt nicht ganz (§ 10 Abs 2 hat keine Zeile zur
Hausstandsgründung und betrifft die bisherige Wohnung; § 10 Abs 1 Z 4 hat zudem die 9-m²-Regel).

Wiederholt am 25. 12. 2026: Suchworte ‚Salzburg Wohnbauförderung Kündigung‘, Justiz, VwGH und LVwG: je 0 Treffer (nur
Rechtssätze, nicht die Entscheidungstexte). Kein Widerspruch zum Prüfblatt.

Zitate in „…“ der fünf Module: gegen den Gesetzestext abgeglichen, außer Auslassungszeichen ohne Abweichung.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Befund auf den maßgeblichen Aufwand eingeschränkt (`massgeblicher_rest_hoechstens_viertel`), Satz `eigenanteil_ueber_viertel`, `frage_eigenanteil` antwortet jetzt „Ja“. |
| 2 | `wohnheimFoerderbar` hat das Vertragsdatum; unter 66 Jahren bei Verträgen vor 2025 `offen`. |
| 3 | `z4Erfuellt` prüft Jahresfrist ab Bezug (erstreckt bis drei Jahre), Aufgabe und Absehen; Grenzfälle am Jahrestag. |
| 4 | Gutachten als drei Fälle (`Gutachten`), ohne Flächenangabe 10 m². |
| 5 | Fristen in § 39 laufen über `Grundlagen/Fristende` (`abgelaufen`, `kuendigungsfristEnde`), Samstagsfall `nachfrist_samstag`. |
| 6 | `bezugsfristAbgelaufen` rechnet beide Lesarten, dazwischen `offen`. |
| 7 | `wohnraeume` nimmt den Tag der Vergabe; Kopf berichtigt. |
| 8, 9 | Befunde berichtigt. |
| 10 | `wohnraeume` gibt eine Spanne; vier Kinder: 5 oder 6. |
| 11 | Lesart im Docstring von `darfVorangehen`: Summe der vorrangigen Festbeträge. |
| 12 | `errichtungFoerderbar` gibt im Fenster des § 50 Abs 1 Z 3 `none`; `sanierungFoerderbar` nimmt die Fälle der Z 4 und 5 als Eingabe. |
| 13 | Lesart im Docstring und in `frage_kaution` genannt. |
| 14 | „Nicht modelliert“ ergänzt. |
| 15 | `fristlos`, `rueckzahlbarBetrag`, `zinsenAbKuendigung` gestrichen. |
| 16 bis 22 | Frage, Docstrings und Befunde berichtigt; 29. Februar als Lesart. |
