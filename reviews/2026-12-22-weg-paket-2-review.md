# Review: WEG 2002 Paket 2 (§§ 22, 23, 26, 27, 33–35, 37–43), Stand 780a5d33, 22. 12. 2026

Pfade relativ zu `AustrianLawLean/WEG/`. Die Werte zu den Befunden 1 bis 6 sind mit `#eval` bestätigt (`~/scratch/mut/weg2-review/probe.lean`).

## Befunde

1. **Klasse 1, § 40 Abs 4 Z 3 (`p40/abs4/z3`), `BewerberGrundbuch.lean:243` (`zuLoeschen40`).** `.pfandrechtImVorbehalt` ergibt immer `.nein`, auch für den Teil über dem angemerkten Betrag und ohne Prüfung, ob die Verpfändungsanmerkung der Einräumungsanmerkung im Rang vorging; `vorbehaltBetraege` ist damit nicht verbunden. Richtig: ausgenommen nur bei vorgehendem Rang der Vorbehaltsanmerkung (Eingabe) und nur „bis zum angemerkten Betrag“, der Rest ist zu löschen.
2. **Klasse 1, § 34 Abs 2 Satz 2 (`p34/abs2/satz2`), `ErtraegnisseAbrechnung.lean:230` (`abweichendFestgesetzt`).** `.gericht true .ja = .ja`: Antrag und wichtige Gründe genügen für „wirksam festgesetzt“, ohne gerichtliche Entscheidung. Richtig: die Periode wird „durch das Gericht festgesetzt“; die Entscheidung muss Eingabe sein (oder die Funktion heißt „festsetzbar“).
3. **Klasse 1, § 33 Abs 3 Satz 1 (`p33/abs3/satz1`), `ErtraegnisseAbrechnung.lean:138` (`verteilung33`).** Der Ertragsschlüssel ist eine freie Eingabe; `[0, 1]` wirkt ebenso wie jeder andere. Der Text erlaubt nur die Verteilung „entsprechend diesem Schlüssel“, also dem vereinbarten Errichtungskostenschlüssel; er gehört als Eingabe hinein, ein anderer Schlüssel wirkt nicht.
4. **Klasse 1, § 37 Abs 4 (RS0134789), `BewerberAnsprueche.lean:283` (`sanierungsanspruch`).** Der Anspruch besteht ohne jede Prüfung, ob die Gutachtenpflicht nach Satz 1 greift (Baubewilligung älter als 20 Jahre); auch bei einem zwei Jahre alten Haus kommt `some 500`. Richtig: an `gutachtenPflicht` bzw. `zustandsregel = .zehnJahreOhneGroessereArbeiten` binden.
5. **Klasse 1, § 37 Abs 4 Satz 3 (RS0130867), `BewerberAnsprueche.lean:304` (`gewaehrleistungsBeginn`).** Auch in der Lesart `.zweifelsfrei` wird nur `erkennbar ≤ Zusage + 10` geprüft; zweifelsfrei erst nach 11 Jahren ergibt trotzdem ein Fristende. RS0130867 verlangt das zweifelsfreie Feststehen „innerhalb von zehn Jahren“.
6. **Klasse 2, § 27 Abs 1 und 2 (`p27/abs2`), `Vorzugspfandrecht.lean:224` und `:257`.** Zwei Ergebnisse zur selben Frage: Für eine nicht genannte Forderung sagt `vorzugsrecht27` `.offen`, `anmerkungPruefung` (RS0114276, „ob … überhaupt in Anspruch genommen werden kann“) `.nein`. Beide sollten gleich antworten.
7. **Klasse 2, § 33 Abs 3 Satz 2 (`p33/abs3/satz2`), `ErtraegnisseAbrechnung.lean:138`.** Vom Verweis auf § 32 Abs 2 Satz 2, Abs 7 und Abs 8 sind nur Schriftform und Folgeperiode gerechnet; Wechsel (Abs 7) und Ersichtlichmachung im Grundbuch (Abs 8) fehlen, obwohl der Kopf beide zitiert.
8. **Klasse 2, § 22 Abs 2 Satz 3 (`p22/abs2/satz3`), `Eigentuemervertreter.lean:195`.** Nur die Ersichtlichmachung ist gerechnet; für die Löschung („§ 21 Abs. 4 entsprechend“) gibt es weder Definition noch Satz, der Docstring nennt bloß `Verwaltervertrag.loeschung`.
9. **Klasse 2, § 37 Abs 4 Satz 1 und 2 (`p37/abs4/satz1`), `BewerberAnsprueche.lean:240`.** Die Pflicht, das Gutachten „vor oder mit der Zusage“ zu übergeben, ist nicht modelliert; ein nach der Zusage datiertes Gutachten gilt als tauglich. Richtig: Übergabezeitpunkt (und Datum nicht nach der Zusage) prüfen.
10. **Klasse 2, § 40 Abs 4 Satz 2 (RS0060997), `BewerberGrundbuch.lean:243`.** Der Docstring verlangt, dass die Eintragung „die Rechte beeinträchtigt“; der Code hat dafür keine Eingabe und löscht jede spätere `.sonstige` Eintragung.
11. **Klasse 2, § 40 Abs 2 Satz 4 (`p40/abs2/satz4`), `BewerberGrundbuch.lean:172`.** Die Rechtsfolge „mit Rang wahrender Wirkung“ kommt nicht vor; das Ergebnis ist nur ein `Bool`, ob anzumerken ist.
12. **Klasse 2, Wertungen als `Bool`:** „in geeigneter Weise“ (`einsichtErfuellt`, `ErtraegnisseAbrechnung.lean:190`), „objektivierbar bezeichnet“ (`Antrag40.objektBestimmt`, `BewerberGrundbuch.lean:125`), „größere Erhaltungsarbeiten“ (`Sanierung37`, `BewerberAnsprueche.lean:278`). Richtig: `Wertung`, bei `.offen` offenes Ergebnis.
13. **Klasse 2, § 37 Abs 4 (`BewerberAnsprueche.lean:304`).** Kopf und Spannungen sagen „beide Lesarten, bei Abweichung offen“, es gibt aber nur die Funktion mit der Lesart als Parameter, keine zusammengeführte (anders als `wahrung27`).
14. **Klasse 3, § 22 Abs 2 Satz 3, `Eigentuemervertreter.lean:207`.** `ersichtlichmachung22_beispiele` prüft die Feldzuordnung nicht: Vertauschen von `urkunde` und `artUndZeitpunktDargestellt` sowie `offenkundigRechtswidrig := false` überleben. Die Kopfaussage, der Handmutant falle, deckt das nicht; Beispiele je Feld mit `.nicht` ergänzen.
15. **Klasse 3, § 27 Abs 1 Z 2 lit a, `Vorzugspfandrecht.lean:150` (`ohne_ausfall_kein_rueckgriff`).** Der Satz sagt nur etwas über `ausfallAnteilPositiv`; `deckung27` nimmt `inAnspruchGenommen` als freien `Bool`, „kein Rückgriff“ folgt daraus nicht. Name anpassen oder beide verbinden.
16. **Klasse 4, Kopf `Vorzugspfandrecht.lean:56` und Paketbericht.** Nach dem Anpassungscommit sind es 63/55/53 Mutanten (nicht 62/54/52). Der Bericht sagt „Vorhandene Module sind nicht geändert“ und `Eigentuemergemeinschaft` sei nicht angepasst, was der Commit 780a5d33 geändert hat.

## Werkzeuge

* **stellen** (`--streng`, acht Module): 45/45 Absätze, 113/113 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Die beiden `@nicht-modelliert` (p34/abs5, p41/abs1/satz3) tragen.
* **hinweise:** 0 Fehler, 0 Hinweise; 51 Rechtssatz-Zitate geprüft.
* **mutiere** (eigener Lauf, `-j 2`): Vorzugspfandrecht 63/55 gültig/53 getötet/2 überlebt (beide gleichwertig: Operanden von `und` vertauscht, gleicher Zweig bei Gleichheit); Erloeschen 14/14/14/0. Die übrigen sechs Module nach Paketbericht: keine Überlebenden, keine Definition ohne Killer; Sätze ohne brechenden Mutanten dort begründet (Unerheblichkeit), Ausnahmen `ersichtlichmachung22_beispiele` (siehe Befund 14) und `ordnung_wechsel` (trivial).

## Satz für Satz

| § | Ergebnis |
|---|---|
| 22 | Abs 1, Abs 2 Satz 1 und 2 in Ordnung; Befunde 8, 14 |
| 23 | in Ordnung |
| 26 | in Ordnung (Schriftform „wenn“ → `.offen`, begründet) |
| 27 | Abs 1, 3, Frist in Ordnung; Befunde 6, 15, 16 |
| 33 | Abs 1, 2, Abs 3 Satz 3 in Ordnung; Befunde 3, 7 |
| 34 | Abs 1 (Fristen), Abs 2 Satz 3 bis 5, Abs 3, Abs 4 in Ordnung; Befunde 2, 12 |
| 35 | in Ordnung |
| 37 | Abs 1 bis 3, 5, 6 in Ordnung; Befunde 4, 5, 9, 12, 13 |
| 38 | in Ordnung |
| 39 | in Ordnung |
| 40 | Abs 1, 3, 5 in Ordnung; Befunde 1, 10, 11, 12 |
| 41 | in Ordnung (`zusatzPfandbetrag` liefert die neue Gesamtsumme, der Name sagt „Zusatz“) |
| 42 | in Ordnung |
| 43 | in Ordnung (Abs 3 Satz 3: der Rang der Einverleibung ist nur über `zuLoeschen43` erfasst) |

## Zusatzfragen

1. **§ 27:** Z 1 und Z 2 lit a bis c stimmen; lit c liest „dieser“ als den zahlenden Eigentümer, vertretbar. Umfang über `EO.Rang215.weg216` (fünf Jahre, Jahrestag offen) stimmt, kein Widerspruch zur EO; der Rang (dritte Stufe, gleicher Rang mehrerer Miteigentümer) steht nur dort. Sechs Monate: Handlungsfrist mit Verschiebung, Beginn als Eingabe (ohne Beginn offen), Anmerkungsantrag mit zwei Lesarten, bei Abweichung offen, Versäumung `.nein`: in Ordnung. Abs 3 (bar, soweit gedeckt; sonst Übernahme) in Ordnung. Offen: Befund 6.
2. **§ 34:** Übersendung (sechs Monate) und Nachzahlung (zwei Monate) sind als Handlungsfristen mit Verschiebung gerechnet; die Verjährung von drei Jahren läuft ab dem Ende der Abrechnungsfrist, beide Grenzen (mit und ohne Verschiebung) werden gerechnet, der Grenztag stimmt. Fälligkeit ist Eingabe, Wechsel am Fälligkeitstag trifft den neuen Eigentümer: in Ordnung. § 33: Aufteilung richtig, außer Befunde 3 und 7.
3. **§ 35:** Die zwei Erlöschensgründe mit `.offen` sonst, die Zustimmungen und die Sperre der Zivilteilung sind richtig. **§ 38:** Aufzählung mit „wie insbesondere“ plus Generalklausel ist richtig abgebildet; Z-Typen indizieren die Eignung, der Gegenbeweis ergibt `.offen` (RS0040166, früheres Recht), das Aufheben oder unbillige Beschränken ist in der Generalklausel eine `Wertung`. Dritte und Berufung in Ordnung.
4. **§§ 37, 39 bis 43:** Fälligkeit erst nach Anmerkung, Rückforderung und Zinsen (6 Prozentpunkte über Basis) richtig; Klage nach § 43 mit Titel, Beklagten, Gericht, Säumnis in Ordnung; § 43 nennt keine Frist. Fehler bei Rang und Löschung (Befunde 1, 10, 11) und beim Bauzustand (4, 5, 9). Zwei-Lesarten-Eingaben: `wahrung27` führt sie zusammen, `gewaehrleistungsBeginn` nicht (13). „Den Liegenschaftseigentümer“ als alle Miteigentümer (RS0108933, RS0108935) ist belegt.
5. **Häufige Fehler:** Umkehrschlüsse ohne „nur“ nicht gefunden (Ausnahme: das uneinheitliche Ergebnis in Befund 6); Grenztage (20 Jahre, ein Jahr, zwei Jahre, Fristenden) stimmen; Bool statt Wertung: Befund 12; zu strenges Modell: keines gefunden.
6. **Überschneidungen** mit WEG, EO, BTVG: kein Widerspruch zu `EO.Rang215`, `Eigentuemergemeinschaft.vertreter` und `Verwaltung`. Hinweis ohne Befund: `vertritt22 .verwalter .ja false = .ja`, während `vertreter` mit `imKollisionsbereich := false` die Mehrheit nennt; die Brücke `vertritt22_dritter_nur_vertreter` deckt nur Dritte.

## Eigene Mutanten

* `Eigentuemervertreter.lean:197`: `urkunde` und `artUndZeitpunktDargestellt` vertauscht: überlebt.
* `Eigentuemervertreter.lean:199`: `offenkundigRechtswidrig := false`: überlebt.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Gate, Vollbau, Negativkontrollen, Zitate und Hashes; `verify/zitate_gate.py` schlägt laut Paketbericht wegen `EO/VorlaeufigerUnterhalt382a.lean` fehl (nicht untersucht); Mutation der sechs übrigen Module nur nach Bericht; Rechtssätze nur stichprobenartig am Zwischenspeicher (RS0134789, RS0134590, RS0130867, RS0118026, RS0131184, RS0119531, RS0131554, RS0118609, RS0108933, RS0108935).

## Behebung

Alle 16 Befunde am Normtext (`tools/saetze.py "WEG 2002"`, offline) und an den zwischengespeicherten Rechtssätzen geprüft; alle tragen.

1. Behoben: `nichtAusgenommen40` rechnet den nicht ausgenommenen Betrag je Pfandrecht (Vorrang als Eingabe, der Reihe nach bis zum angemerkten Betrag, ohne Vorrang alles); `Zwischeneintragung40.pfandrechtImVorbehalt` führt diesen Betrag, `zuLoeschen40` löscht ihn nach § 57 GBG.
2. Behoben: `Festsetzung34.gericht` führt die Entscheidung (`entschieden`); die Voraussetzungen stehen getrennt in `gerichtlichFestsetzbar34`. „Frühestens ab der Folgeperiode“ bleibt.
3. Behoben: `Festlegung33.kostenschluessel : Option (List Nat)` ersetzt den freien Schlüssel; ohne ihn keine abweichende Verteilung; § 38 Abs 1 bleibt.
4. Behoben: `sanierungsanspruch` ist an `gutachtenPflicht` gebunden; darunter `nichtGeregelt`.
5. Behoben: die zehn Jahre gelten je Lesart für den maßgebenden Tag (RS0130867: »innerhalb von zehn Jahren«).
6. Behoben: RS0114276 verlangt nur die Prüfung und nennt kein Ergebnis für andere Forderungen; beide Funktionen über `inAnspruchNehmbar27`: genannt `ja`, Gemeinschaftsforderung gegen ein anderes Objekt `nein` (RS0116756, »nur«), sonst `offen`.
7. Behoben: `verteilung33NachWechsel` (§ 32 Abs 7) und `festlegung33Ersichtlich` (§ 32 Abs 8).
8. Behoben: `loeschung22` über `Verwaltervertrag.loeschung`.
9. Behoben: `uebergabeRechtzeitig37`; `gutachtenTauglich` verlangt ein Datum nicht nach der Zusage. Eine Folge der verspäteten Übergabe nennt der Text nicht, `zustandsregel` rechnet weiter nur Satz 3.
10. Behoben: `zuLoeschen40` hat `beeintraechtigt : Wertung` (RS0060997).
11. Behoben: `rangNachUebertragung` gibt den gewahrten Rang.
12. Behoben: `einsichtErfuellt` (`geeignet`), `Antrag40.objektBestimmt` (`anmerkung40` liefert `Wertung`), `Sanierung37.groessereArbeitInZehnJahren` sind `Wertung` mit offenem Ergebnis.
13. Behoben: `gewaehrleistungsEnde37` führt beide Lesarten zusammen, bei Abweichung offen.
14. Behoben: je Feld ein Beispiel mit `.nicht`.
15. Behoben: umbenannt in `ausfallAnteil27_beispiele`, Docstring und Kopf sagen, dass „kein Rückgriff“ nicht gerechnet ist.
16. Behoben: Zahlen im Modulkopf und Paketbericht neu; der Bericht nennt die Änderung an `Eigentuemergemeinschaft`.

Zusatzfrage 6 (`vertritt22`): kein Widerspruch in der Sache; `imKollisionsbereich` in `Eigentuemergemeinschaft.vertreter` bündelt im Verhältnis zum Verwalter das „soweit“ des § 22 Abs 1 Satz 2. Im Docstring von `vertritt22` genannt. `zusatzPfandbetrag` heißt `gesamtPfandbetrag41`.

## Gate

22. 12. 2026, Stand d20677ba nach der Behebung: 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert).
