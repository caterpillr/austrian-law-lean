# Review: Campingplatzgesetze Kärnten und NÖ, zweiter Durchgang

Gegenstand: `AustrianLawLean/KtnCPG/{Verfahren,Betrieb,Strafen,Bewilligung}.lean`,
`AustrianLawLean/NOeCPG/{Verfahren,Strafen,Ausstattung,Errichtung}.lean`, `AustrianLawLean/Fragen/CampingplatzKtnNoe.lean`.
Stand 25. 12. 2026. Zuerst wurden die Fragen und die Grenztage allein aus den Gesetzestexten beantwortet, dann verglichen; das
frühere Review `reviews/2026-12-25-campingplatz-ktn-noe-ausbau.md` wurde erst danach gelesen, seine Funde werden nicht wiederholt.
Keine Rechtsauskunft.

Die zehn Antworten stimmen mit den eigenen überein, ebenso die Grenztage (Anzeige NÖ zum 1. 6. 2026: 20. 4.; § 10 K-CPG zur
Rechtskraft 4. 3. 2025: 4. 3. 2027; Art II Abs 2 LGBl Nr 68/2020: 1./2. 11. 2020). Als ohne Wirkung nachgelesen: § 16 K-CPG,
§ 1 und § 13 NÖ CPG (Einordnung trifft zu). Wiederholte Abfrage: VwGH, Norm ‚CampingplatzG NÖ 1999‘ (0 Treffer, wie
angegeben); zusätzlich VfGH, Norm ‚CampingplatzG Krnt 1970‘ (0 Treffer).

Kein Fund der Klasse 1.

## Klasse 2: Ergebnis oder Prosa widerspricht dem Gesetz

### 1. Ein Platz ohne jedes Klosett ist „offen“ statt „nein“
`NOeCPG.Ausstattung.trennungGenuegt`. Nachgerechnet: `trennungGenuegt 1 0 0 1 true` und `trennungGenuegt 8 0 0 1 true` ergeben
`.offen` (ein Pissstand, kein Klosett). § 6 Abs 2 verlangt ein Klosett je angefangene 8 Standplätze, § 6 Abs 3 ein
behindertengerechtes Klosett, und nur die Hälfte der Männerklosette darf durch Pissstände ersetzt werden. Ursache: Die Summe
zählt Pissstände voll mit, und im Zweig für die ungerade Zahl verlangt die abgerundete Hälfte bei `soll = 1` nichts.
Vorschlag: zuerst `.nein`, wenn `maenner + frauen` kleiner ist als `soll` weniger die höchstens ersetzbaren Klosette, mindestens
aber bei `maenner + frauen = 0`; dazu ein Satz mit diesem Fall.

## Klasse 3: weiter als das Gesetz oder als der Satz

### 2. `paragraf10Sinngemaess` vergisst die Voraussetzung des § 12 Abs 1
`NOeCPG.Strafen.paragraf10Sinngemaess`. § 12 Abs 2 gilt nur, wenn der Verpflichtung nach Abs 1 nicht entsprochen wird; die trifft
nur nach dem alten Gesetz errichtete Plätze, die nicht entsprechen. Die Funktion liest nur `angepasst`: Ein 2020 neu und
gesetzmäßig errichteter Platz, der nie „angepasst“ wurde, ergibt
`paragraf10Sinngemaess ⟨2000,6,1⟩ ⟨2026,1,1⟩ false = .ja`. Vorschlag: `anpassungspflichtig …` als Eingabe und mit `und`
verbinden.

### 3. „Gleich wie viele Jahre dazwischen liegen“ ist nicht bewiesen
`KtnCPG.Strafen`, Befund „Drei Strafen wegen § 12 Abs 3 sperren“. `sperreWegenWiederholung` kennt keine Daten; welche Strafen
zählen (Tilgung), lässt der Kopf selbst ungeprüft. Der erste Halbsatz behauptet trotzdem, der Abstand sei gleichgültig.
Vorschlag: „Die Zahl der zählenden Bestrafungen ist Eingabe; ob eine getilgte Strafe zählt, ist nicht geprüft.“

## Klasse 4: kleinere Unschärfen

4. `NOeCPG.Ausstattung`, Kopf, Annahme (2): „die Trennung nach Geschlechtern (§ 6 Abs 3) und den behindertengerechten
   Klosett-Anteil sind nicht modelliert“. Beides modelliert `trennungGenuegt`; nur die Trennung der Duschen fehlt.
5. `KtnCPG.Bewilligung`, „Rechtsprechung“: „Zu § 10 und § 14 keine Entscheidung gefunden.“ `KtnCPG.Betrieb` führt jetzt VwGH
   93/06/0228 zu § 14 an.
6. `KtnCPG.Betrieb`, „Rechtsprechung“ und `Massnahme.nichtAnwendbar`: „Ein nicht bewilligter Platz ist nach § 15 Abs 2 zu
   sperren“ gilt nur für betriebene, bewilligungspflichtige Plätze (mehr als zehn Gäste, § 1 Abs 1);
   `sperreOhneErlaubnis` rechnet das richtig.
7. `KtnCPG.Verfahren`, Befund „Betrieb ohne Anzeige“: `betrieb_haengt_nicht_an_anzeige` ist `rfl` (entfaltet nur
   `betriebNach`, das `angezeigt` nicht liest), steht aber als Schlüsselsatz im Befund und ist nicht als ausgewiesen
   gekennzeichnet.
8. `KtnCPG.Strafen.sperreOhneErlaubnis`, Docstring: „bis 2. November 2020 lief die Anzeigefrist (Art II Abs 2), dann offen“ liest
   sich, als sei das Ergebnis nach der Frist offen. Der Code gibt `offen` bis zum 2. November und danach das Ergebnis.
9. `Fragen.CampingplatzKtnNoe.frage_ktn_abstellplatz`: Die Antwort nennt kurzen Aufenthalt, Personenzahl und Leistungen, nicht
   den „räumlichen Zusammenhang“ (§ 1 Abs 6), den `musterFlaeche` als erfüllt setzt.
10. `NOeCPG.Ausstattung.dreissigerGruppe`, Docstring: „ein Geschirrspülbecken bzw. Wäschespülbecken oder eine Waschmaschine“
    liest sich als Wahl zwischen beiden. Nach § 6 Abs 2 braucht es je angefangene 30 Standplätze ein Geschirrspülbecken und dazu
    ein Wäschespülbecken oder eine Waschmaschine.

## Erledigung

| Nr | Was geschehen ist |
|---|---|
| 1 | `trennungGenuegt` zählt Pissstände auch in der Summe nur bis zur Hälfte der Männerklosette; ohne Klosett `nein` (Beispiel in der Satzgruppe ergänzt). |
| 2 | `paragraf10Sinngemaess` nimmt die Anpassungspflicht nach § 12 Abs 1 als Eingabe. |
| 3 | Befund sagt nur noch, dass § 15 keinen Zeitraum nennt und Tilgung nicht geprüft ist. |
| 4 | Annahme (2) im Kopf von `Ausstattung` berichtigt. |
| 5 | `KtnCPG.Bewilligung`: nur noch zu § 10 „keine Entscheidung“, Verweis auf `Betrieb`. |
| 6 | Auf betriebene, bewilligungspflichtige Plätze eingeschränkt. |
| 7 | Aus dem Befund genommen, im Docstring als ausgewiesen gekennzeichnet. |
| 8 | Docstring von `sperreOhneErlaubnis` neu gefasst. |
| 9 | Antwort nennt den räumlichen Zusammenhang. |
| 10 | Docstring von `dreissigerGruppe` berichtigt. |

## Nachtrag aus der Schlussdurchsicht

* Die Fragen stehen in Sie-Form, ohne Paragraphen; die Sätze sind gleich geblieben (`frage_noe_anzeige` heißt jetzt
  `frage_noe_campingplatz_anzeige`).
* Satznamen, die es im Projekt schon gab, tragen ein Kürzel (`_ktncpg`, `_noecpg`).
