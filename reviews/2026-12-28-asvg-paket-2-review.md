# Review ASVG-Paket 2 (§§ 116 bis 135), Branch asvg-2

Stand 28. Dezember 2026. Nur gelesen, nichts gebaut, nicht mutiert. Inoffiziell, keine Rechtsauskunft.

**K1: 2 · K2: 4 · K3: 3 · K4: 5**

## K1: falsches Rechtsergebnis

### K1-1 `gedecktZ3` gibt unbefristet Entwarnung
`AustrianLawLean/ASVG/Schutzfrist122.lean:238` (Beispiel darunter)

Normtext § 122 Abs 2 Z 3: „an Personen, die nach § 21a AlVG keinen Anspruch auf Arbeitslosengeld oder Notstandshilfe haben.“

§ 21a AlVG (NOR40053737, jetzt gelesen) betrifft nur die Anrechnung von Nettoeinkommen aus **vorübergehender** Erwerbstätigkeit (unter vier Wochen) auf das Arbeitslosengeld **eines Kalendermonats**. „Keinen Anspruch nach § 21a“ ist also ein Zustand, der nur so lange besteht wie die Anrechnung. Z 3 nennt keine Frist, weil die Eigenschaft selbst befristet ist: Sie muss beim Eintritt des Versicherungsfalls vorliegen.

Die Eingabe `ohneAnspruchNach21a` ist an keinen Zeitpunkt gebunden. `asvg_z3_ohne_frist` behauptet `gedecktZ3 ja ⟨2026,3,31⟩ ⟨2027,3,31⟩ = ja`, also „ein Jahr nach Jobende noch versichert“. Wer einmal wegen eines Gelegenheitsjobs nichts bekam, liest daraus falschen Schutz.

Vorschlag: `offen` ist nicht nötig, wenn die Eingabe den Zeitpunkt trägt. Feld umbenennen (`amVfOhneAnspruchNach21a`), im Docstring sagen „am Tag des Versicherungsfalls, weil dort das Einkommen nach § 21a AlVG angerechnet wird“, das Jahresbeispiel streichen. Sonst `ja` durch `offen` ersetzen. Den Punkt „§ 21a AlVG nicht gelesen“ im Paketbericht nachziehen.

### K1-2 `wirdGewaehrt .selberVersicherungsfall` sagt `ja` ohne Deckung und bei unmöglichen Daten
`AustrianLawLean/ASVG/Krankenbehandlung133.lean:185`

§ 134 Abs 2: „für eine Erkrankung, die **vor dem Ende der Versicherung** oder vor dem Ende des Anspruches auf eine der im § 122 Abs. 2 Z. 1 genannten Leistungen **eingetreten ist** […] solange es sich um ein und denselben Versicherungsfall handelt“.

Der Zweig ignoriert `ende` und `gedeckt`. `wirdGewaehrt .selberVersicherungsfall nein ende vf tag = ja` (im Satz `asvg_dauer_26_wochen` sogar festgeschrieben), auch für `vf` lange nach `ende`: Dann wäre Abs 3 mit 26 Wochen einschlägig oder gar nichts. Der Docstring verspricht `offen` bei widersprüchlichen Daten, hält das hier aber nicht.

Vorschlag: `ja` nur, wenn `vf.le ende` (bzw. vor dem Ende eines Z-1-Anspruchs, als Eingabe) und `gedeckt`; sonst `offen`. Satz und Docstring anpassen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 `gedecktAbs1` kennt den Versicherungsbeginn nicht
`Schutzfrist122.lean:102`. § 122 Abs 1 lit a: „während der Versicherung“. `vf.le ende` ist nur notwendig: Ein Versicherungsfall **vor** Beginn gibt `ja` (schon mit dem Beispiel `gedecktAbs1 ⟨2017,8,1⟩ ⟨2017,7,1⟩`, ohne jede Angabe zum Beginn). Für andere Versicherungsfälle als Krankheit hilft Satz 2 nicht. Vorschlag: `beginn` als Eingabe, davor `nein` bzw. Verweis auf `gedecktKrankheit`.

### K2-2 `Angehoerige123.anspruch` kann ohne Altersprüfung `ja` liefern
`Angehoerige123.lean:241` mit `kreis`. § 123 Abs 4: „Kinder und Enkel […] gelten als Angehörige bis zur Vollendung des 18. Lebensjahres.“ `kreis .kindOderWahlkind … = ja` gilt laut Docstring nur für den Kreis, `anspruch` heißt aber „Anspruch des Angehörigen“ und hat keinen Platz für das Alter. Ein 40-jähriges Kind erhält `ja`. Vorschlag: eigene Eingabe `altersgrenze` (aus `ASVG.Kindeseigenschaft`) in `anspruch`.

### K2-3 `Nachweise.untersucht` verliert „vor der zweiten Behandlung“
`Krankenbehandlung133.lean` (Struktur vor Z. 246). § 135 Abs 1 Z 2 lit b und Z 3: „jedenfalls **vor der zweiten** […] Behandlung innerhalb desselben Abrechnungszeitraumes“. Das Feld sagt nur „Ärztliche Untersuchung nachgewiesen“. Wer erst nach der zweiten Stunde beim Arzt war, gibt `true` ein und erhält `ja`. Vorschlag: Feld und Docstring „vor der zweiten Behandlung dieses Abrechnungszeitraums“.

### K2-4 Befund 1 verspricht Schutz ohne die Ausschlüsse
`site/befunde.md`, „zwei Wege zu sechs Wochen Krankenschutz“. „Wer […] sofort erwerbslos wird und vorher lange genug versichert war, ist […] geschützt.“ Es fehlen: nur **während** der Erwerbslosigkeit (Abs 2 Z 2), nicht bei anderer Krankenversicherung und nicht, wenn man sich ins Ausland begibt (Abs 4 Satz 3). Wer nach Jobende verreist, liest falsche Sicherheit. Vorschlag: „… und in Österreich bleibt und nicht anders versichert ist“.

## K3: fehlende Prüfung

- **K3-1** `Krankenbehandlung133.lean:333` `behandlungsbeitrag`: § 135 Abs 6 „an den **Vertragspartner** […] zu zahlen, wenn Gesamtverträge […] bestehen“. Die Funktion fragt nur nach dem Gesamtvertrag und liefert auch für Wahltherapie 20 %. Vorschlag: Eingabe `beiVertragspartner`.
- **K3-2** `site/fristen.md`: Es fehlt die Zeile zu § 122 Abs 3a (sechs Wochen nach Ende der Anspruchsberechtigung, auch für bisher Mitversicherte, ohne Erwerbslosigkeit, kein anderer Anspruch). Trifft mehr Leute als die Z-2-Zeile; der Befund nennt den Weg selbst.
- **K3-3** `site/fristen.md`: Es fehlt die Zeile zu § 122 Abs 3 (Wochengeld-Schutz: Beginn der 32. Woche vor dem Versicherungsfall in der Pflichtversicherung; nicht bei einvernehmlicher Lösung, eigener Kündigung usw.). Eine Falle, die man vor der Unterschrift kennen muss.

## K4: Text

- **K4-1** `site/befunde.md`, Dienstreise: Titel „außerhalb Europas“ ist falsch, gemeint ist außerhalb von EU, EWR, Schweiz und Abkommensstaaten. „Den Rest trägt der Arbeitgeber“ steht so nicht in § 130: Der Dienstgeber schuldet die „beim zuständigen Versicherungsträger zustehenden Leistungen“, nicht alle Kosten. Satz streichen oder auf „ersetzt höchstens“ beschränken.
- **K4-2** `site/befunde.md`: Keiner der drei neuen Punkte nennt Österreich.
- **K4-3** `site/befunde.md`, 26 Wochen: „Eine Krankheit, die vor dem Ende begonnen hat, wird ohne zeitliche Grenze weiter behandelt“ lässt „solange es derselbe Versicherungsfall ist“ und die Behandlungsnotwendigkeit weg.
- **K4-4** `Fragen/Krankenbehandlung.lean`, Physio/Psychotherapie: „Nicht unbedingt“ ist für zwei verschiedene Fälle keine klare Antwort. Besser: „Physiotherapie nein. Psychotherapie ja, wenn …“. Vorerkrankung: „Ja“ gilt nur, wenn die neue Stelle krankenversichert ist (nicht bei geringfügiger Beschäftigung). `site/betraege.md`: § 122 Abs 4 Satz 1 erfasst auch selbständige Tätigkeit nach dem Ausscheiden, nicht nur „eines von mehreren Jobs“.
- **K4-5** `Angehoerige123.lean:89` `hausgemeinschaft`: Der Parametername `obsorgeDritterAufKosten` und der Docstring nennen nicht die zweite Alternative „auf Anordnung der Jugendfürsorge oder des Pflegschaftsgerichtes“.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `gedecktAbs1` | 122 Abs 1 lit a, b | Arbeitstag und Samstag stimmen; Beginn fehlt (K2-1) |
| `gedecktKrankheit`, `weitergewaehrt` | Abs 1 S 2, 3 | stimmt |
| `gedecktZ1` | Abs 2 Z 1 | stimmt |
| `vorversicherung`, `verlaengerung`, `fristende`, `gedecktZ2` | Abs 2 Z 2 | stimmt (26 oder 6 Wochen; 42 Tage, freie Endtage rücken nicht; ohne Abs 4, dafür `mitAbs4`) |
| `gedecktZ3` | Abs 2 Z 3 | K1-1 |
| `schaedlich`, `mindestdauer`, `mutterschaft`, `krankheitZurMutterschaft` | Abs 3 | stimmt (224 Tage, ≤ beidseitig) |
| `gedecktDreia` | Abs 3a | stimmt |
| `zuverdienstgrenze`, `erwerbslos`, `entfaellt`, `mitAbs4` | Abs 4 | stimmt (≤; Satz 4 ohne Abs 3a wie im Wortlaut) |
| `grundvoraussetzungen`, `auslandsausschluss`, `kreis`, `stiefkind` | 123 Abs 1–3, 5, 10, 11 | stimmt (Alter siehe K2-2) |
| `haushaltsfuehrend`, `pflegend`, `durchSatzung`, `ausgeschlossen`, `leistungspflichtig` | 123 Abs 6–9 | stimmt |
| `anrechenbar`, `tage`, `ohneWartezeit`, `wartezeitErfuellt`, `wartezeitEntfaellt`, `satzungDarfAusschliessen`, `keinAnspruchInAnstalt` | 121 Abs 4, 124 | stimmt |
| `zustaendig`, `mehrleistungNachAenderung`, `sachleistungVon`, `barleistung` | 126–128 | stimmt |
| `dienstgeberLeistet`, `vomDienstgeberGeschuldet`, `meldungRechtzeitig`, `hoechstsatzJeTag`, `erstattung`, `erstattungHeilbehelf` | 130 | stimmt (7,70 / 11,55 €). Die Verdopplung hängt an `Ruhen.ganz`; dass das Ruhen nach § 143 Abs 1 Z 3 eintritt, muss der Aufrufer wissen (Docstring sagt es) |
| `bestattungszuschuss`, `leistungen`, `behandlungNotwendig`, `istKrankheit`, `eintritt`, `spende*`, `traegerDesEmpfaengers`, `rechtsanspruch`, `mehrleistung` | 116–121 | stimmt |
| `bareLeistungHoechstens`, `jugendlich`, `vorsorge`, `durchfuehrung`, `verfuegbar`, `alsKrankenbehandlung` | 132–132c | stimmt (`schulende = none` heißt „15. Geburtstag nach Schulende“) |
| `umfang`, `geschuldet`, `erbringung`, `kosmetik`, `angehoerigeOhneAnspruch`, `nichtWaehrendAnstaltspflege` | 133 | stimmt |
| `wirdGewaehrt` | 134 | Abs 2: K1-2; Abs 3 stimmt (26 Wochen, beide Beginnlesarten, sonst `offen`) |
| `gleichgestellt`, `zuzahlungenGleich`, `fahrtkosten`, `begleitperson`, `transportMoeglich`, `behandlungsbeitrag` | 135 | K2-3, K3-1; sonst stimmt (kann/muss richtig) |
| `vertragslos`, `erstattung131a`, `andereVertragspartner`, `zuschussFestzusetzen` | 131a, 131b | stimmt, soweit die Sätze reichen |
| `versorgungNachRegelfall`, `ausgeschlossenDurchKrankenordnung` | 131 Abs 6 S 2, Abs 2 S 2 | stimmt |

## Beträge und Übersichtsseiten

- 741,34 € für 2027: bestätigt, BGBl. II Nr. 386/2026 (ausgegeben 23. 12. 2026), § 2 Z 28: „im § 122 Abs. 4 statt 708,74 € mit jeweils 741,34 €“. 708,74 € für 2026 laut Anmerkung zu § 122 (BGBl. II Nr. 263/2025).
- Fristen (6 Wochen), Altersgrenzen (15 bis 18, § 132a), Meldepflichten (1 Monat, § 130 Abs 2): stimmen mit dem Normtext. Fristen-Zeile: der spätere Beginn bei Arbeitsunfähigkeit oder Wochengeld (Abs 2 Z 2 Satz 2) steht nicht darin; das irrt nur zur vorsichtigen Seite, ein Halbsatz wäre gut.

## Rechtsprechung (Stichprobe)

Am RIS-Text bestätigt: RS0083759, RS0119270, RS0126441 (zweiter Teil: Karenz nach § 15 MSchG schließt nicht aus), RS0124418, RS0102470. Die 16 OGH-Treffer zu „ASVG §122“ stimmen. Die übrigen Trefferzahlen sind nicht nachgezählt. `tools/hinweise.py`: 16 Rechtssatz-Zitate geprüft, 5 nicht prüfbar. Nicht zitiert, aber einschlägig: RS0125424 (Sperre nach Abs 2 Z 2 lit b analog bei § 138 Abs 1).

## Werkzeuge

- `stellen.py --streng` (neue Module): 86/86 Absätze, 253/253 Sätze, 0 Fehler. `stellen.py` gesamt: 0 Fehler, 56 Warnungen.
- `hinweise.py`: 0 Fehler.
- `zitate.py --offline`: 18 nicht gefunden, alle in `Kostenerstattung.lean` und `BemessungKrankengeld.lean` (Bestandszitate, etwa Satzungen); 15 Dokumente ohne Text im Zwischenspeicher.
- `verify/kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: keine der letzten Meldungen betrifft ein neues Modul (nur Ende der Ausgabe gesehen).
- `stand/ASVG-10008147.json`: nur Zugänge, nichts verloren.
- Stichprobe „behoben“ (Abs 5 nur Kinder, Partner sperrt lit a und b, Wartezeit 3 oder 6, nur KV-Zeiten beim Entfall, `imKreis` beim Zuschuss, `berechtigt` bei § 135, `mitAbs4`): alle im Code.
- `@nicht-modelliert`: Gründe tragfähig.

## Nicht geprüft

- Lean-Bau, Gate, Mutation, Linkprüfung.
- Ob `klinisch-psychologische Behandlung` wirklich erst ab 1. 1. 2024 gilt.
- Ob die Frist des § 130 Abs 2 bei freiem Endtag rückt.
- Frühere Fassungen von §§ 123, 124, 130 (diese Module haben keinen Stichtag).
- § 125 gegen `BemessungKrankengeld`, `Kostenerstattung` außer den zwei neuen Funktionen.
- RS-Zitate zu §§ 116 bis 121, 123, 124, 128, 130, 131a (nur durch `hinweise.py`, soweit prüfbar).
