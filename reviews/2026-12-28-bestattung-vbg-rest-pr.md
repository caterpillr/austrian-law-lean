# Semantische Prüfung: Vorarlberger Bestattungsgesetz (Leiche, Anlagen, Gebühren), zweiter Durchgang (28. 12. 2026)

Geprüft: `AustrianLawLean/VbgBestG/{Leiche,Anlagen,Gebuehren}.lean`, `AustrianLawLean/Fragen/BestattungVbgRest.lean` und die
geänderten Modulköpfe in `VbgBestG/{Grab,Fristen,Bestimmung}.lean`, gegen die zwischengespeicherten RIS-Texte (Gesetzesnummer
20000387). Kein `lake build`. Vorgehen: zuerst Normtext, Fragen und Signaturen mit eigenen Antworten, danach die Rümpfe.

Kein Fund einer verdrehten Grenze: 48 Stunden (§ 16 Abs 3), zwei Jahre und ein Jahr (§ 4 Abs 5), 30 Jahre (§ 59), 1,5 % mit
500 und 7.500 Euro (§ 37 Abs 6), doppeltes Jahreserfordernis (§ 42 Abs 2), Fälligkeit am 7. April 2026 (§ 108 Abs 3 BAO) und die
Anzeigefristen stimmen.

## Klasse 1: falsches Ergebnis oder falsche Behauptung

1. **`Leiche.lean`, Abschnitt `## Rechtsprechung` (Zeile 78).** Satz: „keine weiteren Rechtssätze zu den hier modellierten
   Bestimmungen“. Das stimmt nicht. VwGH 18. 3. 2003, 2001/11/0286, hat neben X01 die Rechtssätze X02 (§ 3 Abs 1, 2, 6) und
   X03 (§ 3 Abs 1 bis 3, 6): Rechte nach § 3 Abs 1 bis 3 haben nur Angehörige, die ihrer Pflicht nach Abs 1 nachgekommen sind.
   § 3 ist hier modelliert.
   Vorschlag: X02 und X03 nennen (ergangen zur Fassung LGBl. Nr. 41/1996, zur Enterdigung) und bei `ueberlassung` die Annahme
   aufnehmen, dass die handelnden Angehörigen nach § 3 Abs 6 letzter Satz berechtigt sind (die Funktion hat dafür keine Eingabe).

2. **Modulköpfe widersprechen dem Code.**
   * `Leiche.lean`, `## Nicht modelliert` (Zeilen 82 bis 87): „§§ 15, 17, 19, 21 (Beförderung nur im Ganzen, Verordnungen)“.
     § 19 sagt nichts von „im Ganzen“; er verlangt Schutz von Gesundheit und Pietät und entsprechende Fahrzeuge. § 17 ist
     aufgehoben. Vorschlag: „§ 19 (Beförderung: Gesundheit und Pietät, Fahrzeuge), §§ 15, 21 (Verordnungen), § 17 (aufgehoben)“.
   * Ebendort stehen „§ 3 Abs 5“ und „§ 25 Abs 1 bis 5“ unter „Nicht modelliert“, obwohl `gemeindeZustaendig`,
     `verwaltungDarfBestatten` (§ 25 Abs 2), `urneMaterialZulaessig` und `ascheMischenZulaessig` (§ 25 Abs 3) sie abbilden.
     Vorschlag: „§ 25 Abs 1, 4, 5 und 7“, § 3 Abs 5 streichen.
   * `Grab.lean`, `## Nicht modelliert` (Zeile 81): „§ 66 Abs 1 und 4 bis 8“. Abs 7 (`Anlagen.aufbahrungsraumPflicht`) und
     Abs 8 (`Anlagen.kostenersatz`) sind modelliert. Vorschlag: „§ 66 Abs 1 und 4 bis 6“.

## Klasse 2: zu sicher oder fehlende Bedingung

3. **`Leiche.obduktionZulaessig` (Zeile 212), Satz `obduktion_faelle` (Zeile 397).** Bei `ueberlassen = true` liefert die Funktion
   auch für `obduzent := .keinArzt` `.ja`. § 1 Abs 5 sagt nur, dass § 12 Abs 2 und § 13 Abs 2 bis 4 nicht anzuwenden sind. Dass
   damit ein Nichtarzt öffnen darf, sagt kein Satz; das „ja“ folgt aus dem Schweigen.
   Vorschlag: bei `ueberlassen && obduzent = .keinArzt` `.offen`, Beispiel und Docstring anpassen.

4. **Anwendungsbereich „gemeindlich“ fehlt in `Anlagen.lean`.** `aufnahmePflicht` (§ 32 Abs 1, Zeile 181) und
   `obduktionsraumPflicht` (§ 29 Abs 4, Zeile 165) stehen im 1. Abschnitt (gemeindliche Anlagen). § 52 verweist für
   konfessionelle Anlagen nicht auf § 32 und nicht auf § 29 Abs 4; § 58 verweist für private Urnenstätten nur auf § 32 Abs 2.
   Trotzdem antwortet `aufnahmePflicht` für jede „Anlage“ mit `some true`. Dasselbe gilt für die Docstrings von
   `verwendungZulaessig` (§ 30; konfessionell gilt § 54) und `stilllegungBeschliessbar` (§ 34).
   Vorschlag: „gemeindliche Bestattungsanlage“ in die vier Docstrings und in `## Nicht modelliert`.

5. **`Anlagen.aufbahrungsraumPflicht` (Zeile 156), § 66 Abs 7.** Die Ausnahme ist eine Übergangsbestimmung („Fehlt in einem
   Friedhof ein Raum …“, Raum bei Inkrafttreten der Novelle 43/2009 in unmittelbarer Nähe). Das Modell wendet sie auf jeden
   Friedhof an, auch auf einen nach 2009 neu errichteten, für den § 29 Abs 3 und § 30 Abs 2 lit a ohne Ausnahme gelten dürften.
   Vorschlag: im Docstring als Lesart nennen oder eine Eingabe „Friedhof bestand schon 2009“ ergänzen (ohne sie: `offen`,
   sonst mindestens die Annahme ausweisen).

## Klasse 3: Prosa und Genauigkeit

6. **`Gebuehren.erlischt` (Zeile 121).** `.zeitablauf` liefert `true`, ohne § 38 Abs 5 zu erwähnen: Endet das Recht vor Ablauf
   der Mindestruhezeit, ist es zu verlängern. Vorschlag: Hinweis im Docstring auf `Grab.aufrechtBis`.
7. **`Fragen.frage_vbg_rechnung_aufbahrung` (Zeile 62).** „mit Bescheid vorzuschreiben“ folgt aus § 50 Abs 1, zitiert ist nur
   § 42 Abs 3; der Satz beweist nur das Verbot des privatrechtlichen Entgelts. Vorschlag: „§ 50 Abs 1 und § 42 Abs 3“.
8. **`Fragen.frage_vbg_aufbahrung_zuhause` (Zeile 21).** Das „Ja“ nennt die Voraussetzung des § 16 Abs 1 nicht (weder
   Gesundheit gefährdet noch Pietät verletzt; bei ansteckender Krankheit Anordnungen des Bürgermeisters). Vorschlag: einen
   Halbsatz ergänzen.
9. **`Leiche.lean`, `## Lesarten` (Zeile 60).** „ob der Bürgermeister untersagt, ist nicht geprüft“ liest sich, als fehle die
   Untersagung, die aber Eingabe ist. Vorschlag: „ob er untersagen müsste, prüft das Modell nicht“.
10. **`Anlagen.lean`, `## Lesarten` (Zeile 62) und `## Geltungsbeginn` (Zeile 46).** „die letzte Prüfung plus drei Jahre ist der
    letzte zulässige Tag“: Fällt er auf ein Wochenende, liefert `pruefungInDerZeit` danach `offen`, nicht `nein`. Außerdem steht
    § 57 „ab 31. Dezember 1969“, die Funktion rechnet aber erst ab 14. August 2009. Ähnlich `Leiche.lean` Zeile 53: § 24 „ab
    31. Dezember 1969“, `verwaltungDarfBestatten` rechnet auch für die Erdbestattung erst ab 11. Mai 2011. Vorschlag: Texte
    angleichen.
11. **`Gebuehren.lean`.** Die Modultabelle nennt „46 bis 51“, § 51 ist nicht modelliert und fehlt in `## Nicht modelliert`.
    Die Lesart zu § 39 Abs 1 sagt „alle zustimmen“; der VwGH verlangt Anträge aller. Die Modultabelle in `Anlagen.lean` lässt
    §§ 32, 54 und 57 aus.

## Klasse 4: Stil

12. `Anlagen.urnenstaetteGenehmigung` gibt den Typ `Grab.Enterdigung` zurück; in der API liest sich das falsch. Ein eigener
    Ergebnistyp wäre klarer.

## Außerhalb dieses Pakets (Bestand, nur Kopf geändert)

* **Klasse 1: `Bestimmung.teilascheZulaessig` (Zeile 75), Satz `vbg_teilasche`.** § 25 Abs 4 nennt „eines Kindes oder eines
  Elternteiles“. Der Code gibt `.nachkomme` und `.vorfahre` frei, also auch Enkel und Großeltern, obwohl der Docstring „Kind,
  Elternteil“ sagt. Vorschlag: eigene Unterscheidung Kind/Elternteil gegen weitere Nachkommen und Vorfahren. Im Paket oder als
  eigenes Issue beheben.

## Gegenproben zum Prüfblatt

* Als „ohne Wirkung“ geführt und nachgelesen: §§ 9 und 10, § 31, § 58. §§ 9/10 und § 31 ändern an den neuen Ergebnissen nichts
  (§ 31 Abs 3 wirkt nur über die Eingabe zur Friedhofsordnung). § 58 bestätigt Fund 4.
* Wiederholte Abfrage: Norm ‚LeichenbestattungsG Vlbg‘ bei Vwgh, sechs Rechtssätze (Ro 2020/11/0019 J01; 2006/15/0220 X03, X04;
  2001/11/0286 X01 bis X03). Die Treffer stimmen, die Zitate in `Leiche.lean` und `Gebuehren.lean` auch; offen ist nur Fund 1.

## Verhältnis zum ersten Review

Erst nach den obigen Funden gelesen (`reviews/2026-12-27-bestattung-vbg-rest.md`). Dessen B15 ist als erledigt geführt, der Kopf
von `Leiche.lean` ist aber noch unrichtig (Fund 2). Fund 5 verfeinert die Behebung von B2.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Rechtssätze X02 und X03 in `VbgBestG/Leiche.lean` genannt, Annahme zu § 3 Abs 6 letzter Satz bei `ueberlassung`. |
| 2 | Köpfe in `Leiche.lean` (§§ 3, 17, 19, 25) und `Grab.lean` (§ 66) berichtigt. |
| 3 | `obduktionZulaessig`: überlassene Leiche und kein Arzt ergibt `offen`; Beispiel und Docstring angepasst. |
| 4 | Docstrings der vier Funktionen und Lesarten nennen die gemeindliche Anlage. |
| 5 | Als Lesart im Docstring von `aufbahrungsraumPflicht` ausgewiesen. |
| 6 bis 9 | Texte ergänzt. |
| 10, 11 | Lesarten, Geltungsbeginn und Modultabellen angeglichen (§ 51 nicht modelliert). |
| 12 | Nicht geändert: reine Benennung, der Ergebnistyp ist derselbe. |
| Bestand (Teilasche) | Behoben: `teilascheZulaessig` unterscheidet Kind und Elternteil; `CORRECTIONS.md`. |

