# Review: ForstG, Verfahren und Fristen (§§ 5, 31, 41a, 53 Abs 5, 55, 64, 70 Abs 5, 70a, 115)

Stand 31. 12. 2026. Geprüft: `AustrianLawLean/ForstG/Feststellung.lean`, `Fristen.lean`, `Genossenschaft.lean`, `Waldbrandkosten.lean`
und `AustrianLawLean/Fragen/ForstgVerfahren.lean`. Ablauf: zuerst blind nur aus Gesetzeswortlaut, Fragen und Signaturen, dann
Vergleich mit dem Modell nach `.agents/skills/semantische-pruefung/SKILL.md`. Kein RIS- oder Netzzugriff.

Ergebnis: Die Fristrechnungen mit Datum halten die nachgerechneten Grenztage. Die Fehler liegen bei Antworten, die sicher „ja“
oder „nein“ sagen, obwohl der Text eine Ausnahme kennt oder die Frist noch läuft. Vor dem Commit zu beheben: 1 bis 5.

## Funde

Klasse 1: falsches Ergebnis. Klasse 2: falsche oder ungedeckte Aussage, fehlende Bedingung. Klasse 3: kleiner.
Die Ergebnisse zu den angegebenen Eingaben sind mit `lake env lean` ausgewertet, soweit ein Wert genannt ist.

| Nr | Klasse | Stelle | Fehlschlagende Eingabe und Befund | Vorschlag |
|----|--------|--------|-----------------------------------|-----------|
| 1 | 1 | `Fristen.anspruchErhalten`, `durchsetzbar` | Kenntnis 10. 3. 2026, `anzeige := none`, beide Ausnahmen `.nein`, `durchsetzbar false … none ⟨2026,4,1⟩` ergibt `some .nein`. Die drei Monate (§ 53 Abs 5) laufen noch, der Anspruch ist nicht verloren. `anspruchErhalten` kennt keinen Stichtag. | Stichtag `heute` als Eingabe: ohne Anzeige bis zum Fristende `ja` bzw. `offen`, erst danach `nein`. |
| 2 | 1 | `Genossenschaft.nochImAmt`, `funktionsdauerEnde` | Amtsantritt 1. 1. 2020, heute 1. 6. 2026, `neuesAngetreten := true` ergibt `false`. § 70a Abs 8 gilt nur, „sofern die Satzung nicht anderes bestimmt“; bei einer Funktionsdauer von acht Jahren wäre das falsch. Anders als `versammlungsbeschluss` fehlt die Eingabe, obwohl der Kopf sie unter ‚Nicht modelliert‘ als Eingabe ankündigt. Umgekehrt `nochImAmt ⟨2020,1,1⟩ ⟨2023,1,1⟩ true = true`: sicher „im Amt“, obwohl ein neues Organ angetreten ist. | `satzungAbweichend : Wertung := .offen`, Ergebnis `Wertung`; den Fall „neues Organ vor Ablauf angetreten“ als `offen`. |
| 3 | 1 | `Fragen.frage_waldbrand_eigenschutz` | Frage: Schaden durch eine behördlich angeordnete Maßnahme, die das eigene Haus schützte. Antwort „Nein“. Der Ausschluss steht nur in § 41a Abs 7 (Eigentumseingriff). Wurde ein Traktor als Sachleistung angefordert (Abs 6) und beschädigt, gibt Abs 6 Z 2 Ersatz ohne diesen Ausschluss. Außerdem gilt Abs 7 nur „insoweit“: Diente die Maßnahme zur Hälfte dem Nachbarn, bleibt dieser Teil; `schadloshaltung .ja .ja .nein = .nein` kann das nicht ausdrücken. | Frage auf einen Eigentumseingriff festlegen und auf den Ausschluss „soweit“ beschränken, Abs 6 nennen. Eingabe „diente ausschließlich dem Eigenschutz“, sonst `offen`. |
| 4 | 1 | `Fragen.frage_haelfte`, `Genossenschaft.versammlungsbeschluss` | „Reicht genau die Hälfte der Stimmanteile für einen Beschluss?“ Antwort „Nein“. Satzungsänderungen sind Beschlüsse, und § 70a Abs 4 Satz 2 lässt § 70 Abs 1 und 5 unberührt: `satzungsaenderung ⟨3,2,300,200,3,2,100,50⟩ .ja .nein = .ja` (zwei von drei Mitgliedern mit zwei Dritteln der Fläche und genau der Hälfte der Stimmanteile). Der Docstring von `versammlungsbeschluss` („ein Beschluss oder eine Wahl“) nennt die Ausnahme nicht. | Frage und Docstring auf Wahlen und sonstige Beschlüsse beschränken und § 70 Abs 1 und 5 ausnehmen. |
| 5 | 1 | `Feststellung.bestellungRechtzeitig` | Entstehen 31. 8. 2025, die sechs Monate enden Samstag, 28. 2. 2026. Die Bestellung am Montag, 2. 3., ist `ja` (Ende verschoben), ein Verlängerungsantrag am selben Montag gilt aber als zu spät: `… ⟨2026,6,1⟩ (some ⟨2026,3,2⟩) .ja = some .nein`. § 115 Abs 2: „noch vor deren Ablauf“; das Modell rechnet `Datum.le t erstes` mit dem unverschobenen Tag. | Den Antrag mit `rechtzeitig erstes t` prüfen und `Wertung.und` mit `keineOrgane` bilden. |
| 6 | 2 | `Fragen.frage_luftschaden` | „Haben Sie den Ersatzanspruch noch?“ „Nein“. Ausnahmen, die die Antwort nicht nennt: Bei Bergbauanlagen gelten §§ 53 bis 56 nicht (§ 57 Abs 3; das Modul kennt das als Eingabe `bergbauanlage`), und Ansprüche nach ABGB, etwa § 364a, bleiben unberührt (§ 56 Abs 1). | „Nach dem Forstgesetz nein, wenn es keine Bergbauanlage ist …; Ansprüche nach ABGB bleiben.“ |
| 7 | 2 | Kopf und `inKraft` in `Genossenschaft` | Kopf: „Die Funktionen rechnen für Beschlüsse ab diesem Tag.“ `inKraft` wird nirgends verwendet; keine Funktion gibt `none`. | Satz streichen oder die Datumsgrenze einbauen. |
| 8 | 2 | Kopf von `Waldbrandkosten`; `anrufungMoeglich`, `lhAntragRechtzeitig` | Kopf: „die Funktionen geben für ein Waldbrandereignis vor diesem Tag `none`“. Das gilt nur für `abgeltung` und `antragRechtzeitig`; `anrufungMoeglich ⟨2020,1,1⟩ ⟨2021,1,1⟩ .nein = .ja`, `lhAntragRechtzeitig` für 2023 ebenso. | Kopf auf die zwei Funktionen beschränken oder das Brandereignis als Parameter. |
| 9 | 2 | `Waldbrandkosten.anrufungMoeglich` | Vorlage 1. 8. 2024, heute 1. 1. 2030, `einig := .nein` ergibt `ja`, auch wenn die Mitteilung nach Abs 11 Satz 2 Jahre zurückliegt und die Jahresfrist abgelaufen ist. Die sechs Monate sind nur notwendig. | Mitteilung als `Option Datum` und mit `lhAntragRechtzeitig` verbinden, oder im Docstring und unter ‚Nicht modelliert‘ sagen, dass `ja` nur die Wartezeit meint. |
| 10 | 2 | `Fristen.anspruch`, `verpflichtet_keine_entschaedigung`; `Waldbrandkosten.schadloshaltung`, `abwehr_eigen_nein` | § 31 Abs 2 und § 41a Abs 7 schließen nur „insoweit“ aus. `anspruch .ja .ja = .nein` sagt „gar nichts“, auch wenn die Pflicht nur eine von mehreren Maßnahmen betrifft. Die Docstrings der Sätze sagen „insoweit“, die Sätze beweisen den Totalausschluss. | Eingabe als „zur Gänze“ benennen (und Teilfall `offen`) oder die Annahme im Docstring nennen. |
| 11 | 2 | `Fristen.unverjaehrt` | § 55 Abs 2 verweist auf das ABGB. Kenntnis 10. 1. 2022, der Inhaber erkennt 2024 an (§ 1497 ABGB), Klage 2026: sicheres `nein`. Im Kopf steht die Annahme („sind Eingaben nicht“, schief formuliert), Theorem- und Fragenleser sehen sie nicht. | Eingabe `keineHemmungOderUnterbrechung : Wertung := .offen`, die nur das `nein` betrifft; sonst Docstring ergänzen und den Satz im Kopf berichtigen. |
| 12 | 2 | `Feststellung.bestellungRechtzeitig`, Frühjahr 2020 | Entstehen 1. 10. 2019, Verlängerungsantrag 6. 4. 2020: Antrag gilt als verspätet. Der Antrag nach § 115 Abs 2 leitet ein Behördenverfahren ein; ob § 2 Abs 1 Z 1 COVID-19-VwBG ihn erfasst, ist offen. Der Kopf begründet nur die Pflicht zur Bestellung, nicht die Antragsfrist, und entscheidet die Lesart im Code. | Den Antrag über `GrundverkehrFrist.antragsfrist` rechnen oder im Zeitraum `offen`. |
| 13 | 2 | `Feststellung.stand`, `verlaengertBis` | `verlaengertBis := some 10. 3. 2026` bei Anmeldung am 2. 3.: am 20. 3. `genehmigt`, obwohl die sechs Wochen bis 13. 4. laufen. § 91 Abs 2 kann nur verlängern. | Spätere der beiden Daten nehmen. |
| 14 | 3 | `Fristen.durchsetzbar` | Name und Docstring sagen „durchgesetzt werden“; § 53 Abs 1 und 4 (Haftungsgrund, unabwendbares Ereignis) prüft die Funktion nicht. | Umbenennen (`nichtVerlorenUndUnverjaehrt`) oder „setzt den Anspruch voraus“ ergänzen. |
| 15 | 3 | `Fragen.frage_waldbrand_frist` | Die Frist läuft ab dem Ende der Bekämpfungsmaßnahmen; „am 12. Juli gelöscht“ kann eine spätere Brandwache offen lassen. Das „Nein“ setzt voraus, dass die Maßnahmen spätestens so früh endeten, dass sechs Monate vor Februar 2027 ablaufen. | In die Frage: „die Maßnahmen endeten am 12. Juli“. |
| 16 | 3 | `Fragen.frage_bannwald_gericht` | „Nach 13 Monaten“ ohne Bezugstag; gerechnet ist ab Rechtskraft. | In die Frage: „13 Monate nach Rechtskraft“. |
| 17 | 3 | `Genossenschaft.versammlungUeberfaellig` | `⟨2023,6,13⟩` bis `⟨2026,6,14⟩` ergibt `true`; der 13. 6. 2026 ist ein Samstag. Ob das Ende einer Frist mit einer Handlung rückt, sagt das Modul nicht. | Lesart nennen oder am Wochenende offen. |
| 18 | 3 | `Genossenschaft.Abstimmung` | `zustimmend > mitglieder` oder `anwesendZustimmend > anwesend` wird angenommen und kann `ja` liefern. | Unmögliche Zahlen wie bei `vorstandsbeschluss` abfangen. |
| 19 | 3 | Kopf von `Feststellung`, Docstring `feststellung` | „`antrag` ist der maßgebende Tag“: Ist ein forstpolizeilicher Auftrag offen, zählt nach Ro 2014/10/0047 und Ra 2023/10/0438 (zweiter Rechtssatz) die Einleitung jenes Verfahrens. Der Kopf verweist darauf, der Docstring nicht. Für das Ergebnis ohne Folge, weil `waldImZeitraum` Eingabe ist. | Ausnahme im Docstring nennen. |

## Blind gerechnete Grenztage

| Funktion | Blind aus dem Wortlaut | Modell |
|----------|------------------------|--------|
| `waldImZeitraum`, letzter Waldtag 29. 2. 2016 | 28. 2. 2026 ja, 1. 3. nein | gleich |
| `meldungRechtzeitig`, Freihieb So 14. 6. 2026 | 42 Tage davor So 3. 5.; 1. bis 3. 5. zweifelhaft, 4. 5. nein | gleich (offen, offen, offen, nein) |
| `stand`, Anmeldung 7. 2. 2026, Ende Sa 21. 3. | 21. wartet, 22. und 23. zweifelhaft, 24. genehmigt | gleich |
| `stand`, Anmeldung 20. 2. 2020 | Frühjahr 2020: verlängert, im Zeitraum offen | gleich |
| `antragRechtzeitig` (§ 41a), Ende 12. 7. 2026 | 12. 1. 2027 ja, 13. 1. nein | gleich |
| `antragRechtzeitig`, Ende Fr 26. 6. 2026 | 26. 12. Feiertag und Samstag: 28. 12. ja, 29. nein | gleich |
| `antragRechtzeitig`, Ende 31. 8. 2025 | Sa 28. 2. 2026: 2. 3. ja, 3. 3. nein | gleich |
| `antragGerichtRechtzeitig`, Rechtskraft 28. 2. 2025 | 2. 3. 2026 ja, 3. 3. nein | gleich |
| `antragGerichtRechtzeitig`, Rechtskraft 30. 3. 2020 | blind 3. 5. 2021; nach 4 Ob 210/23w (volle Frist ab Wegfall) 30. 4. 2021 | 30. 4. ja, 1. 5. nein; Modell richtig |
| `auszahlungRechtzeitig`, Rechtskraft 31. 12. 2025 | 2. 3. 2026 ja, 3. 3. nein | gleich |
| `unverjaehrt`, Kenntnis 29. 2. 2024 | So 28. 2. 2027: 1. 3. ja, 2. 3. nein | gleich |
| `forstorganMeldung`, Bestellung 31. 1., Antritt 2. 4. 2026 | Ostern: drei Tage enden 7. 4.; 8. 4. nein | gleich |
| `funktionsdauerEnde`, Antritt 29. 2. 2020 | 28. 2. 2026 | gleich |
| `bestellungRechtzeitig`, Entstehen 31. 8. 2025 | 2. 3. 2026 ohne Antrag ja, 3. 3. nein; Antrag am 2. 3. noch vor Ablauf | Bestellung gleich, Antrag abweichend (Fund 5) |

Geltungsbeginn: § 41a ab 1. 7. 2024 (§ 179 Abs 11 Z 2) und § 64 ab 1. 6. 2002 (§ 179 Abs 5a) passen zu `abgeltung` und
`stand`. Die blinden Antworten zu den acht Fragen wichen bei den Fragen zum Eigenschutz (3), zur Hälfte der Stimmanteile (4)
und zum Luftschaden (6) ab.

## Weitere geprüft

* **Rechtsprechung:** Die drei ECLI stimmen mit den gespeicherten Seiten überein (`RA2024100119.L01`, `RA2023100438.L03`,
  `1989100219.X03`), die Zusammenfassungen decken sich mit den Rechtssätzen. `2011100047.X02` und `1994100069.X07` ebenso.
* **Zählung wiederholt:** Liste zu § 5 ‚Dokument 1 bis 100 von 177‘, stimmt; zusätzlich § 64 mit 2 und § 31 mit 24.
* **Frühere Fassungen:** § 5 und § 31 (2002) sowie § 115 (2002) passen zu den Angaben in den Köpfen. Die Fassung des § 64 seit
  2002 liegt nicht als gespeicherte frühere Seite vor (nur 1976).
* **Nicht modellierte Paragraphen:**
  * § 1a (Waldbegriff): wirkt über die Eingabe `waldImZeitraum`; vorübergehende Rodung lässt die Waldeigenschaft bestehen
    (Abs 2), Abs 4 und 5 nehmen Flächen aus. Kein Ergebnis ändert sich.
  * § 56 (bürgerliches Recht): ändert die Antwort der Frage zum Luftschaden (Fund 6); die Funktionen selbst betreffen nur den
    Anspruch nach dem Forstgesetz.
  * § 73 (Aufsicht): Nach Abs 9 gilt eine Genossenschaft mit weniger als drei Mitgliedern als aufgelöst, nach Abs 2 Z 3 behebt
    die Behörde gesetz- oder satzungswidrige Beschlüsse, nach Z 2 kann sie die Versammlung einberufen. Die Zahlen zu Mehrheit
    und Vorstand bleiben; ein `ja` heißt nur ‚Mehrheit erreicht‘. Das gehört unter ‚Nicht modelliert‘.

## Erledigung

| Nr | Was geschah |
| --- | --- |
| 1 | `Fristen.anspruchErhalten` hat den Stichtag `heute`; ohne Anzeige `ja`, solange die drei Monate laufen. |
| 2 | `nochImAmt` entfällt (Abs 8 Satz 2 ist nicht modelliert); `funktionsdauerEnde` hat die Eingabe zur Satzung und gibt sonst `none`. |
| 3 | Frage auf den Eigentumseingriff und „soweit“ beschränkt, Abs 6 genannt; Docstring `schadloshaltung` ergänzt. |
| 4 | Frage auf die Wahl beschränkt; Docstring `versammlungsbeschluss` nimmt Satzungsänderung und erste Satzung aus. |
| 5 | Verlängerungsantrag läuft über `GrundverkehrFrist.antragsfrist` (freier Tag und Frühjahr 2020). |
| 6 | Frage nennt Bergbau und die Ansprüche nach ABGB (§ 56 Abs 1). |
| 7 | Beschlussfunktionen haben einen Stichtag und geben vor dem 21. Juni 2013 `none`. |
| 8, 9 | `anrufungMoeglich` und `lhAntragRechtzeitig` geben vor dem 1. Juli 2024 `none`; die Jahresfrist nach der Mitteilung zählt. |
| 10 | Docstrings sagen, dass die Eingaben die ganze Deckung meinen; ein Teilfall ist `offen` einzugeben. |
| 11 | `unverjaehrt` hat die Eingabe `gehemmtOderUnterbrochen`; ein `nein` wird sonst `offen`. |
| 12 | Siehe 5. |
| 13 | `stand` nimmt das spätere Datum. |
| 14 | Umbenannt in `nichtVerlorenUndUnverjaehrt`, Docstring angepasst. |
| 15, 16 | Fragen nennen das Ende der Maßnahmen und die Rechtskraft. |
| 17 | `versammlungUeberfaellig` rechnet mit der Verschiebung am freien Tag. |
| 18 | `satzungsaenderung` gibt für unmögliche Zahlen `none`. |
| 19 | Docstring `feststellung` nennt die Ausnahme beim forstpolizeilichen Auftrag. |
