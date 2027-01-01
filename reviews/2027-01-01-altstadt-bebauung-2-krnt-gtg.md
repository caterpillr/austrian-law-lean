# Review: Kärntner Grundstücksteilungsgesetz (K-GTG), 1. Jänner 2027

Unabhängige Gegenprüfung: zuerst Gesetzestext und Signaturen, dann `AustrianLawLean/KrntGTG/Teilung.lean` und `AustrianLawLean/Fragen/KrntGTG.lean`. Kein Build. Die geprüften „…“-Zitate im Kopf passen zum Text.
Klassen: 1 falsches Ergebnis oder falsche Lesart, 2 Prosa sagt mehr als der Beweis, 3 fehlendes Beispiel oder unmarkierte Annahme, 4 Wortlaut und Darstellung.

## Klasse 1

1. **`Fragen/KrntGTG.lean`, `gtg_frage_zwanzig_prozent`:** Die Antwort sagt „Bei 20 Quadratmetern ist die Abtretung zulässig“, bei einer Straße mit Vorteilen und bis zur Achse 10 m². Nach § 3 Abs 4 sind dann höchstens 10 m² zulässig (`lageGrenze .neuMitVorteil beispielFlaechen 20 = false`). Der Satz prüft nur `imRahmen f 21`.
2. **`Teilung.lean`, `Versagungsfakten.oeffentlicheInteressen`, `z4`:** § 2 Z 4 nennt ‚sonst öffentliche Interessen … wie solche der Raumordnung, der Besiedelung‘, also Beispiele. Das Feld beschränkt auf diese zwei. Fall: Ein anderes öffentliches Interesse (etwa Verkehr) steht entgegen, der Aufrufer setzt `.nein`, `versagung` sagt `.nein`. Auch die Einschränkung ‚im Hinblick auf die Erhöhung der Effektivität von Planungsmaßnahmen‘ fehlt.
3. **`Teilung.lean`, `z2`:** `verringerungImBestand = true` löscht jeden Widerspruch zum Bebauungsplan. Die Ausnahme nimmt nur die Verringerung von Mindestabständen aus. Fall: Widerspruch bei der Geschoßzahl (oder Mindestgröße) und zugleich verringerte Abstände im Bestand: `z2 = .nein`, `erteilbar` kann `.ja` werden.
4. **`Teilung.lean`, `rueckuebereignungW`, `gtg_begonnen_nein`:** `begonnen` hat kein Datum. § 3a Abs 1 verlangt den Beginn ‚innerhalb von fünf Jahren‘. Fall: Rechtskraft 1. März 2020, Beginn erst 1. Juni 2027, Abfrage 1. September 2027: Modell `.nein`, nach dem Text ist der Anspruch mit Fristablauf entstanden.
5. **`Teilung.lean`, `rueckuebereignungW`:** Bei Beginn der Arbeiten folgt hart `.nein`, obwohl § 3a Abs 3 bei teilweise nicht verwendeter Fläche einen Anspruch gibt (Frist ab Fertigstellung). Dass Abs 3 nicht modelliert ist, rechtfertigt `.offen`, nicht `.nein`.
6. **`Teilung.lean`, `einverleibungZulaessig`:** § 4 nennt nur eine notwendige Bedingung (‚nur zulässig, wenn‘); `true` liefert trotzdem ‚zulässig‘. Umgekehrt ergibt `false` ‚unzulässig‘ auch für Teilungen nach § 1 Abs 2 (etwa Enteignung), die dem Gesetz nicht unterliegen; die Ausnahme ist keine Eingabe.

## Klasse 2

7. **Kopf `Teilung.lean`, Abschnitt Geltungsbeginn, und `fassungW`:** ‚Für Anträge vor dem jeweiligen Stichtag gibt das Modell kein Ergebnis aus‘ stimmt nicht. Keine Funktion ruft `fassungW` auf; `rueckuebereignungW` antwortet auch bei Rechtskraft 2012 mit `.ja`/`.nein`. `fassungW` kennt nur 2022 (§ 2), nicht 2014 (§ 1, § 3a), und hat weder Satz noch Beispiel.
8. **`Fragen/KrntGTG.lean`, `musterAbstand`:** Gefragt ist, ob die Gemeinde ablehnen darf, die Antwort beginnt mit ‚Nein‘; bewiesen ist nur `z2 = .nein`, nicht `versagung` oder `erteilbar`. Dass das Gebäude am Nachbargrundstück als ‚vorhandener Baubestand‘ zählt, sagt der Text nicht.
9. **`Fragen/KrntGTG.lean`, `gtg_frage_rueckuebereignung`:** Die Antwort ‚Ja, wenn …‘ nennt die Verlängerung durch Bescheid (§ 3a Abs 1 zweiter Satz) nicht. Fall: Rechtskraft 1. Jänner 2021, um fünf Jahre verlängert: am 1. Jänner 2027 kein Anspruch.

## Klasse 3

10. **`Teilung.lean`, Sätze:** Kein Beispiel erreicht `versagung`, `erteilbar`, `z1`, `z3`, `z4`, `z5`, `erloschenW`, `erloeschenGrundbuchW`, `abtretungW` oder `unterliegtGesetz .keine`. Die Lesart ‚a bis c alternativ‘, die sieben Tage bei § 1 Abs 6 und die Grenze nach Abs 6 bis 8 sind durch nichts abgesichert.
11. **`Teilung.lean`, `erloeschenGrundbuchW`:** Unmögliche Eingaben werden nicht abgefangen. Fall: Rechtskraft 2020, `heute` 2021, `durchgefuehrtAm = some 2030` ergibt `.ja` (erloschen), obwohl die Frist noch läuft; ein Tag vor der Rechtskraft gilt als rechtzeitig.
12. **`Teilung.lean`, `sicherNach`, `sicherVor`:** Die sieben Tage sind eine eigene Rechnung mit `plusTage`, nicht die Bausteine aus `Grundlagen/Fristende.lean` (AGENTS.md 3.2). Die Begründung im Kopf (AVG, ABGB, EuFrÜb) ist in sich unklar.
13. **Kopf `Teilung.lean`, Flächen:** ‚aufzurunden‘ sagt nicht, welche Größe. Wird die Grundstücksfläche 99,5 auf 100 gerundet, sind 20 m² zulässig statt höchstens 19,9 m². Die Verlängerung nur in ganzen Jahren schließt etwa 18 Monate aus.
14. **Kopf `Teilung.lean`:** `## Rechtsprechung` (oder der Vermerk einer erfolglosen Suche) und `## Befunde` fehlen; § 1 Abs 3 (Antragsberechtigte) fehlt unter ‚Nicht modelliert‘. `Lage` erzwingt die Entscheidung über Aufschließungsvorteile ohne Offen-Ausgang und sagt nichts zum Zusammentreffen von Abs 8 mit Abs 4.

## Klasse 4

15. **`Teilung.lean`, `erloeschenGrundbuchW`:** Der Docstring sagt ‚sonst gilt die Verschiebung als `offen`‘; nach sieben Tagen ist das Ergebnis `.ja`.
16. **Kopf `Teilung.lean`, Geltungsbeginn:** Die Klammer zu § 2 (LKT40011709, LKT12000979, 4. August 2017) ist unverständlich.
17. **`Fragen/KrntGTG.lean`:** Der Docstring der zweiten Frage steht an `def musterAbstand` statt am Satz `gtg_frage_abstand_im_bestand`; der Seitenbau nimmt die Deklaration mit dem Docstring.

**Gesamturteil:** Die Zahlengrenzen in `imRahmen` und `lageGrenze` und die Fristjahre stimmen mit dem Text überein. Vor der Übernahme sind die Befunde 1 bis 6 zu beheben, vor allem die falsche Antwort (1), Z 4 (2), Z 2 (3) und § 3a (4).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | behoben: Antwort korrigiert (20 m² nur ohne Vorteil-Straße; mit Vorteil bis zur Achse 10 m²), Satz `gtg_frage_zwanzig_prozent` prüft beide Grenzen |
| 2 | Docstring von `oeffentlicheInteressen` als Wertung für jedes öffentliche Interesse; Beispiele im Kopf; Erhöhung der Planungseffektivität nicht getrennt (offen) |
| 3 | behoben: Feld `nurAbstandImBestand`; die Ausnahme nimmt den Widerspruch nur, wenn er allein in der Abstandsverringerung besteht |
| 4 | behoben: `begonnenVorAblauf`; Beginn nach dem Ablauf ändert einen entstandenen Anspruch nicht |
| 5 | behoben: Beginn vor Ablauf ergibt `offen` (`gtg_begonnen_offen`) |
| 6 | behoben: `einverleibungW` mit Genehmigungspflicht als notwendige Bedingung |
| 7 | teils: Kopf korrigiert, Beispiele für `fassungW`; die übrigen Funktionen prüfen den Stichtag nicht (offen, im Kopf ausgesprochen) |
| 8 | behoben: Antwort auf z2 beschränkt, Nachbargrundstück-Satz gestrichen |
| 9 | behoben: Antwort nennt die Verlängerung durch Bescheid |
| 10 | teils: Beispiele für z2, z3, z4, erloschen, Abtretung, Einverleibung; offen: z1, z5, Bescheinigung |
| 11 | offen: unmögliche Eingaben (Durchführung nach `heute`) werden nicht abgefangen |
| 12 | offen: eigene Rechnung mit `plusTage` statt `Grundlagen/Fristende`; im Kopf begründet als Lesart |
| 13 | teils: Eingaben ganze Quadratmeter, kein Runden im Modell; Verlängerung in ganzen Jahren als Lesart (offen) |
| 14 | behoben: Abschnitte „Rechtsprechung“ und „Befunde“, § 1 Abs 3 unter „Nicht modelliert“ |
| 15 | behoben: Docstring von `erloeschenGrundbuchW` angepasst |
| 16 | behoben: Klammer im Kopf entfernt |
| 17 | behoben: Docstring am Satz `gtg_frage_abstand_im_bestand` |
