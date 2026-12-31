# Review: Finanzgebarung (K-SpvG, Vorarlberger SpVG, Oö. FGSVG)

**Datum:** 30. 12. 2026. Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`.

**Umfang:** `AustrianLawLean/KtnSpvG/Gesetz.lean`, `AustrianLawLean/VbgSpekVG/Gesetz.lean`, `AustrianLawLean/OoeFGSVG/Gesetz.lean`,
`AustrianLawLean/Fragen/Finanzgebarung.lean`; am Rand die neue Zeile in `site/beitraege/befunde/APneu.md`.

**Gelesene Quellen:** Wortlaut der drei Gesetze in der Fassung am 31. 12. 2026 (RIS, Gesetzesnummern 20000315, 20000360, 20000783);
Vorfassungen Kärnten § 3 (`LKT40012211`), § 6 (`LKT40012214`), § 12 (`LKT40012220`). Keine neue Rechtsprechungsabfrage.
Gebaut und geprüft (lake, Gate) wurde im Review nichts.

**Klassen:** 1 = falsches Ergebnis oder falsche Aussage; 2 = unrichtige Begründung oder fehlende Bedingung; 3 = Formulierung.

## Klasse 1

### 1. Frage zum Bericht der Kärntner Gemeinde ist falsch
`Fragen/Finanzgebarung.lean`, `frage_kaernten_bericht` (Z. 43 ff.); dazu `KtnSpvG/Gesetz.lean`, `berichtFrist` (Z. 320) und Befund § 12 (Z. 39).
Die Antwort gibt der Gemeinde die Frist 31. Mai 2026 nach § 12 Abs 1. Abs 1 gilt aber nur für „Die Rechtsträger gemäß § 1 Abs. 1 Z 1 und 3
sowie sonstige Rechtsträger …“; Gemeinden sind Z 2. Für sie gilt § 12 Abs 6: Angaben als Beilage zum Rechnungsabschluss, weiterzuleiten
„anlässlich der Vorlage bzw. Übermittlung des Rechnungsabschlusses an die Landesregierung“.
**Vorschlag:** Frage auf das Land oder einen Rechtsträger nach Z 3 umstellen, oder die Antwort „Nein, für Gemeinden gilt Abs 6“ geben. Befund und
Docstring nennen den Adressatenkreis; „Nicht modelliert“ nennt Abs 6 gesondert (er ist keine bloße Übermittlungsregel).

### 2. Oö § 8 Abs 1: Voraussetzungen aus Vorarlberg übernommen
`OoeFGSVG/Gesetz.lean`, `vierAugenSteht` (Z. 234 bis 237). Der Docstring sagt „Zwei Personen prüfen unabhängig; die Empfehlung ist begründet und
dokumentiert“. § 8 Abs 1 Oö verlangt nur, dass „zwei geeignete Personen (§ 7) in die Prüfung und Auswahl der Finanzgeschäfte eingebunden sind“.
Weder Unabhängigkeit noch Empfehlung, Begründung oder Dokumentation stehen dort. `vierAugenSteht false false nein = nein`, obwohl zwei geeignete
Personen eingebunden gewesen sein können.
**Vorschlag:** ein Eingang `zweiGeeigneteEingebunden : Bool`; Docstring, Befund und ein Beispiel dazu.

### 3. Kärnten § 9 Abs 3: Ausnahme auch für das Land
`KtnSpvG/Gesetz.lean`, `vierAugenSteht` (Z. 295 bis 302). `vierAugenSteht false false ja = ja` für jeden Rechtsträger. Die Verordnung kann Ausnahmen
nur „für Rechtsträger gemäß § 1 Abs. 1 Z 2 und 3 und für sonstige Rechtsträger …“ vorsehen, nicht für das Land (Z 1).
**Vorschlag:** Eingang `istLand`; beim Land zählt die Verordnung nicht.

### 4. Kärnten § 17 Abs 1: Bestandsschutz auch für das Land
`KtnSpvG/Gesetz.lean`, `fortsetzungVeranlagungSteht` (Z. 361 bis 367). § 17 Abs 1 gilt für „Veranlagungsformen eines Rechtsträgers gemäß § 1 Abs. 1
Z 2 und 3“. Das Modell gibt jedem Rechtsträger bis 31. 12. 2019 `ja`, also auch dem Land.
**Vorschlag:** Rechtsträgerart als Eingang.

### 5. Kärnten § 17 Abs 3: nach Versagung sofort „nein“
Dieselbe Funktion. Mit `genehmigt = nein` kommt nach dem 31. 12. 2019 sofort `nein`. Abs 3: aufzulösen „oder innerhalb eines Jahres ab
rechtskräftiger Entscheidung … stufenweise anzupassen“. Auch die im Bescheid zu setzende Frist nach Abs 2 („Im Bescheid ist … eine angemessene
Frist … festzusetzen“) fehlt: eine erteilte Genehmigung gilt im Modell unbefristet.
**Vorschlag:** Versagungsdatum (Rechtskraft) und Bescheidfrist als Eingaben, oder diese Zweige ausdrücklich als nicht modelliert mit `offen`.

### 6. Kärnten § 3 Abs 2 vor dem 1. 7. 2025: „kurzfristig“ fällt weg
`KtnSpvG/Gesetz.lean`, `zwischenveranlagungSteht` (Z. 100 bis 109), dazu Kopf Z. 7 und 28. Für Stichtage vor dem 1. 7. 2025 ist `jahresgrenze := true`
und nichts verlangt Kurzfristigkeit: eine zehnjährige Veranlagung mit `sparsam = ja` ergibt `ja`. Die Vorfassung sagt aber „Befugnis zur
kurzfristigen Zwischenveranlagung liquider Mittel“ (`LKT40012211`). Die Aussagen „davor war nur die Sparsamkeit maßgeblich“ und „§ 3 Abs 2 ohne
Jahresgrenze“ als „keine Zeitgrenze“ sind so falsch. Die Annahmen nennen „kurzfristig“ als Wertung, die Funktion hat keine.
**Vorschlag:** Parameter `kurzfristig : Wertung` (vor 2025 allein maßgeblich, seither zusätzlich die Jahresgrenze); Kopf korrigieren.

### 7. Kärnten § 6 Abs 1 Z 3 lit b: falsche Zusatzbedingung
`KtnSpvG/Gesetz.lean`, `veranlagungSteht`, Zweig `.anleiheOeffentlichRechtlich` (Z. 244 f.), Feld `rechtstraegerPassend` (Z. 223 f.). Lit b verlangt Anleihen
„inländischer Fonds öffentlichen Rechts, sonstiger inländischer juristischer Personen öffentlichen Rechts sowie von Gesellschaften im
Mehrheitseigentum einer inländischen Gebietskörperschaft“ mit Garantie. Ein Sitz in Kärnten oder § 1 Abs 1 Z 3 wird nicht verlangt (das steht nur
in Z 5). Gegenbeispiel: garantierte Anleihe eines Fonds öffentlichen Rechts eines anderen Landes mit `rechtstraegerPassend := nein` ergibt `nein`.
**Vorschlag:** eigenes Feld „Emittent nach lit b“.

### 8. Kärnten § 6 Abs 1 Z 5: „sichergestellt“ auch für Z-3-Rechtsträger
Zweig `.kurzfristigesDarlehen` (Z. 247 f.). Der Relativsatz „bei denen die Einhaltung gesetzlicher Vorgaben nach § 1 Abs. 2 sichergestellt worden
ist“ gehört zu den „sonstigen Rechtsträgern mit Sitz im Land Kärnten“; Rechtsträger nach § 1 Abs 1 Z 3 unterliegen dem Gesetz unmittelbar. Das Modell
verlangt die Sicherstellung von beiden.
**Vorschlag:** Darlehensnehmer als Fallunterscheidung (Z 3 / sonstiger mit Sitz und Sicherstellung).

### 9. Vorarlberg § 6 Abs 1 lit c: Rating der Anleihen im Mischfonds fehlt
`VbgSpekVG/Gesetz.lean`, Zweig `.gemischterFonds` (Z. 175 bis 178), `gemischt_grenze_70`; `frage_vorarlberg_fonds`. Verlangt sind „mindestens 70 %
Anleihenanteil gemäß lit. b“, also Anleihen in Euro von Emittenten mit mindestens gutem Rating. `anleihenProzent` zählt jede Anleihe,
`gutesRating` wird ignoriert; das Beispiel ergibt mit `gutesRating := offen` `ja`, und die Frage sagt „wäre die Anlage zulässig“. Ein Fonds mit
70 % Ramschanleihen ergibt `ja`.
**Vorschlag:** `anleihenProzent` ausdrücklich als „Anteil der Anleihen, die lit b erfüllen“ definieren oder das Rating mit `und` verknüpfen; Frage
um „Anleihen nach lit b“ ergänzen.

### 10. Vorarlberg § 8 Abs 2: „nur folgende Finanzgeschäfte“ geht verloren
`VbgSpekVG/Gesetz.lean`, `vierAugenAusnahme` (Z. 226 bis 234), `AusnahmeFakten.art`. Ausgenommen ist ein Rechtsträger, wenn er „… und sie nur
folgende Finanzgeschäfte abschließen“. Die Bedingung betrifft alle Geschäfte des Rechtsträgers. Das Modell prüft nur das einzelne Geschäft: Eine
Gemeinde, die auch einen Zinstausch ohne Gutachten abschließt, bekommt für ihre Einlage `ja`. Ebenso Befund § 8 (Z. 31).
**Vorschlag:** Liste aller Geschäftsarten des Rechtsträgers (mit Gutachten je Geschäft) als Eingabe und `all`. In Oö (`OoeFGSVG/Gesetz.lean`, Z. 225)
fehlt das Wort „nur“; dort ist es eine Lesartfrage, die genannt gehört.

### 11. Befundzeile: Fremdwährungsverbot nicht in allen drei Ländern
`site/beitraege/befunde/APneu.md`, Z. 44: „Kärnten, Vorarlberg und Oberösterreich verbieten Fremdwährungsgeschäfte“. Ein allgemeines Verbot steht
nur in § 7 K-SpvG. Vorarlberg und Oö verlangen Euro nur für bestimmte Formen (§§ 4, 6).
**Vorschlag:** „Kärnten verbietet Fremdwährungsgeschäfte; alle drei verlangen Euro bei Darlehen …“.

## Klasse 2

### 12. Späterer Endtermin: Voraussetzungen fehlen
`uebergangRollierung` in allen drei Modulen (K Z. 354, Vbg Z. 262, Oö Z. 253). Ein späterer Endtermin darf nur vorgesehen werden, wenn das „auf Grund
der Art oder des Volumens der betroffenen Finanzgeschäfte den Grundsätzen der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit entspricht und das
damit verbundene Risiko vertretbar ist“ (K § 16 Abs 2 ähnlich, „besser entspricht“, „aus kaufmännischer Sicht vertretbar“). Diese Bedingungen sind
in keinem Modell. Kärnten verlangt zudem die vorherige Anhörung; `rollierung_mit_spaeterem_endtermin_ja` gibt `ja` allein aus dem Datum.
**Vorschlag:** `endterminBegruendet : Wertung` (in K auch `angehoert : Bool`).

### 13. Kärnten § 6 Abs 2: Verordnungsformen ohne Euro
`veranlagungSteht`, Zweige `.andere` und Z 6/7 vor dem 1. 7. 2025 (Z. 249 bis 253). Die Verordnung darf nur Formen zulassen, die „auf Euro lauten“.
Mit `euro := false, verordnung = ja` ergibt das Modell `ja`.
**Vorschlag:** `und (ofBool f.euro) verordnung`.

### 14. Oö § 4 Abs 3: Anleihen und sonstige Fremdfinanzierung fehlen in Text und Befund
`OoeFGSVG/Gesetz.lean`, `waehrungSteht` (Z. 68, `@key p4/abs3`), Befund § 4 (Z. 27), `darlehenZweckSteht`. Abs 3 erstreckt Abs 1 und Abs 2 Satz 2 auf „die
Begebung von Anleihen und sonstige Formen der Fremdfinanzierung“. Docstring und Befund nennen nur Darlehen, Kredite und Leasing. Vorarlberg hat
das für Anleihen richtig.

### 15. Oö § 8 Abs 2: Fremdfinanzierungen sind „sonstige Finanzgeschäfte“
`vierAugenAusnahme` (Docstring Z. 221), Befund Z. 31. „Fremdfinanzierungen sind in dieser Liste nicht genannt; das Modell hat dafür keine
Geschäftsart.“ Z 2 erfasst „sonstige Finanzgeschäfte“, also auch Kredite: Sie sind mit Gutachten ausgenommen. `.sonstig` deckt das ab.
**Vorschlag:** Satz streichen oder sagen, dass Fremdfinanzierungen unter Z 2 fallen.

### 16. Kärnten § 3 Abs 2: Zwischenveranlagung als Ausnahme vom Kreditverbot
`veranlagungszweckSteht` (Z. 92 bis 98). „Davon unberührt bleibt die Befugnis zur … Zwischenveranlagung liquider Mittel“ kann auch bloß klarstellen,
dass vorhandene Mittel kurz angelegt werden dürfen; ob damit eine Kreditaufnahme zum Veranlagungszweck gedeckt ist, sagt der Text nicht. Das Modell
legt die weite Lesart fest, ohne sie als Lesart zu nennen (auch `frage_vorarlberg_zweck` stützt sich im Vergleich darauf).
**Vorschlag:** als Lesart in Annahmen und Docstring ausweisen.

## Klasse 3

17. `Fragen/Finanzgebarung.lean`, `frage_kaernten_nominal`: Die Frage nennt 100.000 und 101.000 Euro, der Satz rechnet mit 100000 und 101000, laut
    Dateikopf Cent (1.000 und 1.010 Euro). Werte auf 10000000 und 10100000 setzen.
18. `frage_kaernten_bericht` beginnt nicht mit Ja/Nein/Das ist offen (erledigt sich mit Befund 1).
19. `VbgSpekVG/Gesetz.lean`, Annahmen Z. 37: „steht nicht schon fest entgegen“; `.andere` mit `verordnung = nein` ergibt aber `nein`. Meinung und
    Code angleichen.
20. `OoeFGSVG/Gesetz.lean`, Annahmen Z. 37 und Spannungen Z. 43: Die Anmerkung des RIS sagt nicht, dass die Liste abschließt, sie nennt eine Form
    „über § 6 Abs. 1 … hinaus“. Ebenso `veranlagungSteht`/`bundesschatz_nur_verordnung`: „mit `verordnung` vollständig beschrieben“ und „ohne
    Verordnung ist die Form nicht zulässig, sondern das Ergebnis ist `verordnung`“ sind unverständlich; Kopf Z. 55 „übernimmt nur, was die Anmerkung
    sagt“ passt nicht dazu, dass das Ergebnis reine Eingabe ist. `frage_ooe_bundesschatz` sollte sagen, dass die Anmerkung die Zulässigkeit angibt,
    die Verordnung selbst aber nicht gelesen ist.
21. `KtnSpvG/Gesetz.lean`, Kopf Z. 25: §§ 16 und 17 seien „seit dem 31. Dezember 2019 ausgelaufen“. Späterer Endtermin (§ 16 Abs 2) und
    Genehmigung mit Frist (§ 17 Abs 2) können weiterlaufen; das Modell selbst rechnet damit.
22. `KtnSpvG/Gesetz.lean`, Kopf Z. 25: „Datum als Eingabe `inkrafttreten`“ (auch „Nicht modelliert“ § 15): Einen solchen Parameter gibt es nicht.
23. `berichtFristWochenende`: Feiertage sind nicht erfasst. Der 31. 5. 2018 (Frist für 2017) war Fronleichnam; die Funktion liefert `false`.
    Befund Z. 39 sagt nur „Wochenende“. Feiertagsbaustein verwenden oder die Grenze im Befund nennen.
24. `derivatSteht` (alle drei): `nominale := []` ergibt `ja` (leeres `all`); unmögliche Eingabe abfangen.

## Geprüft und für richtig befunden

* § 4 Abs 1 aller drei Gesetze (Euro; Kärnten mit Anleihen und Leasing), Vorarlberg § 4 Abs 3; kein Veranlagungszweck in Vbg und Oö ohne Ausnahme.
* § 5 Abs 1 bis 3: alle Bedingungen; Nominale und Laufzeitende inklusive (`≤`); Zweck als Wertung.
* § 7 K-SpvG; § 6 K Z 1, 2, 3 lit a, 4; Stichtag 1. 7. 2025 für Z 6 und 7 inklusive; Z 7 bis auf die nicht eigens genannte Wertpapierart.
* § 6 Vbg lit a, b, c erster Teil, Grenze 70 % inklusive; § 6 Oö Z 1 bis 4.
* § 8 Abs 2 Vbg: Land nie, Voraussetzungen kumulativ, lit a ohne Derivate, lit b nur § 6 Abs 1 lit a und b; Oö Z 1.
* Fristen: 31. 5. 2015, 31. 12. 2017 (Vbg, Oö), 30. 6. 2018 als Tatsache, 31. 12. 2019, jeweils inklusive; 1. 1. 2018 ohne Endtermin `nein`.
* K § 12 Abs 7 ab Geschäftsjahr 2025; § 12 Abs 1 Datum 31. 5. des Folgejahres (für den richtigen Adressatenkreis); 31. 5. 2026 ist ein Sonntag.
* Zitate in „…“ stimmen, soweit verglichen, mit dem Wortlaut überein.
* Übrige Fragen (`frage_kaernten_fremdwaehrung`, `frage_vorarlberg_zweck`, `frage_vorarlberg_gutachten`, `frage_ooe_einlage`) passen zu Gesetz und Modell.

## Erledigung

| Befund | Erledigt |
|---|---|
| 1, 18 | Frage und Funktion zum Bericht unterscheiden die Rechtsträger; Gemeinden nach § 12 Abs 6. |
| 2 | Oberösterreich: `vierAugenSteht` verlangt nur die Einbindung zweier geeigneter Personen. |
| 3, 4 | Ausnahme nach § 9 Abs 3 aus der Durchführungsverordnung 2021, nie für das Land; § 17 nur für Rechtsträger nach Z 2 und 3. |
| 5 | Bescheidfrist und Versagung mit Jahresfrist als Eingaben. |
| 6, 16 | `kurzfristig` als Wertung; Veranlagungszweck höchstens `offen`, als Lesart genannt. |
| 7, 8, 13 | § 6: eigener Emittent nach lit b, Darlehensnehmer getrennt, Verordnungsformen nur in Euro. |
| 9 | Anteil der Anleihen nach lit b. |
| 10 | Vorarlberg: alle Geschäfte; Oberösterreich: Lesart mit `offen`. |
| 11 | Befundzeile neu geschrieben. |
| 12 | Endtermin mit Begründung, Anhörung bzw. Zustimmung. |
| 14, 15 | Docstrings und Befunde zu Oö §§ 4 und 8. |
| 17, 19 bis 22 | Beträge in Cent, Köpfe berichtigt, Bundesschatz-Verordnung gelesen und modelliert. |
| 23 | Fristenbaustein mit Feiertagen. |
| 24 | Leere Liste von Zeitpunkten `offen`. |
