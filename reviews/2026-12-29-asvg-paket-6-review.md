# Review ASVG Paket 6 (Commit caeec93df, §§ 172 bis 174 und 181a bis 202)

**K1: 3 · K2: 3 · K3: 2 · K4: 4.** Inoffiziell, keine Rechtsauskunft. Nichts geändert.

## K1: falsches Rechtsergebnis

### K1-1 Dreimonatsdauer fehlt bei „Rentenanspruch entsteht/wegfällt“ und Schwerversehrtheit
`AustrianLawLean/ASVG/Rentenaenderung183.lean`, `wesentlich`, Sätze `asvg_wesentlich_grenzen` und `asvg_wesentlich_ohne_zehn`.

- Normtext § 183 Abs 1 Satz 2: „… durch mehr als drei Monate um mindestens 10 vH geändert wird, durch die Änderung ein Rentenanspruch entsteht oder wegfällt (§§ 203, 210 Abs. 1) oder die Schwerversehrtheit entsteht oder wegfällt (§ 205 Abs. 4).“
- Die Lesart des Autors (Dauer nur beim ersten Fall) hat der OGH ausdrücklich verworfen: **10ObS183/91, RS0084203** (Erwägung des Gerichts, nicht Parteivorbringen): Das grammatikalische Argument sei „nicht zwingend“; beim Entstehen eines Rentenanspruchs muss die Änderung mehr als drei Monate dauern. Am Ende gilt das „in den Fällen des § 183 Abs. 1“; Wegfall und Schwerversehrtheit nennt die Begründung mit. Ebenso OLG Wien 7Rs95/98m (RW0000707): „in allen Fällen“.
- Folge: `muster 15 20 ⟨2026,2,1⟩` mit `anspruchswechsel := .ja` (17 Tage) ergibt `.ja`, richtig ist `.nein`.
- RS0084203 steht schon in der Modultabelle von `ASVG/Versehrtenrente`. Der Autor hat 10 von 44 Treffern zu § 183 gelesen.

Vorschlag: `und (ofBool dauerUeberDreiMonate) (oder (ofBool zehnPunkte) (oder anspruchswechsel schwerversehrtWechsel))`. Sätze, Zweifel 1, Befund im Modulkopf, `site/befunde.md` und die Frage anpassen (dort „außer dadurch entfällt …“: auch dann länger als drei Monate).

### K1-2 „Kann die Unfallrente gekürzt werden?“: vorläufige Rente fehlt
`Fragen/RehabilitationUnfall.lean`, `frage_unfallrente_kuerzung`; `site/befunde.md` („Geändert wird die Rente nur bei einer wesentlichen Änderung“); Befund in `Rentenaenderung183` („Eine Rente wird nur geändert, wenn …“).

- § 209 Abs 1 Satz 2: „Spätestens mit Ablauf des zweijährigen Zeitraumes ist die Versehrtenrente als Dauerrente festzustellen; diese Feststellung setzt eine Änderung der Verhältnisse (§ 183 Abs. 1) nicht voraus und ist an die Grundlagen für die Berechnung der vorläufigen Rente nicht gebunden.“
- RS0084336: Bei der ersten Dauerrente kann die Minderung „völlig neu bestimmt werden“. RS0084181: Die materielle Rechtskraft kommt erst dem Bescheid über die Dauerrente zu. RS0084329: Auch die Unfallkausalität kann neu geprüft werden.
- Falsche Entwarnung: Wer eine vorläufige Rente hat, liest „Ein bloß anderes Gutachten zum gleichen Zustand genügt nicht“. Gerade dann genügt es. `wesentlich` und `asvg_falsche_einschaetzung_zaehlt_nicht` gelten nur gegenüber einer Dauerrente; das sagt kein Docstring.

Vorschlag für die Antwort: „Ja. Eine vorläufige Rente in den ersten zwei Jahren kann bei der ersten Dauerrente ganz neu bemessen werden, auch ohne dass sich Ihr Zustand geändert hat. Eine Dauerrente wird nur bei einer wesentlichen Änderung neu festgestellt, etwa wenn sich die Minderung länger als drei Monate um mindestens 10 Prozentpunkte bessert. Ein bloß anderes Gutachten zum gleichen Zustand genügt dann nicht.“ Die Einschränkung auch in Befunde und Modul aufnehmen.

### K1-3 Halbes Familien-/Taggeld ohne jeden Bezug
`ASVG/Unfallheilbehandlung189.lean`, `haelften`.

- § 195 Abs 4 Satz 2: „Bezieht der Versehrte 50 v. H. der vollen Geld- und Sachbezüge weiter, gebührt Familiengeld bzw. Taggeld zur Hälfte.“
- `haelften false 0 0 = 1`, weil `2 * 0 = 0`. Wer vorher keine Geld- und Sachbezüge hatte (etwa Selbständige) und nichts weiterbezieht, bekäme nur die Hälfte.

Vorschlag: `weiter = 0` zuerst prüfen (dann 2) und einen Satz dazu.

## K2: unehrlicher Typ, Umkehrschluss

### K2-1 `renteNachAbfindung`: „offen“ und „nein“ ergeben beide `none`
`Rentenaenderung183.lean`. § 184 Abs 3 Satz 1: „Der Anspruch auf Rente besteht trotz der Abfindung, solange die Folgen … eine wesentliche Verschlimmerung … erfahren.“ Der Aufrufer kann „kein Anspruch“ und „ungeklärt“ nicht unterscheiden. Vorschlag: Ergebnistyp mit `rente n | keinAnspruch | offen`.

### K2-2 `ausbildung`: Pflicht allein aus der Erfolgsaussicht
`RehabilitationUnfall198.lean`. `ausbildung d false _ .ja = .pflicht`.
- § 198 Abs 2 Z 1 Satz 2: „wird so lange gewährt, als durch sie die Erreichung des angestrebten Zieles (§ 172) zu erwarten ist“. Satz 1 verlangt eine Ausbildung „zur Wiedergewinnung oder Erhöhung der Erwerbsfähigkeit“.
- Die Erfolgsaussicht ist notwendig. Der Zweck (Wiedergewinnung oder Erhöhung) ist keine Eingabe, die Zustimmung nach § 201a auch nicht. RS0113476 betrifft die Dauer einer Ausbildung, die der Träger gewährt.

Vorschlag: Eingaben `zweck : Wertung` und Zustimmung (oder `einleitung` einbeziehen).

### K2-3 `angehoerigenRenteLaeuft` trägt `@key …/p197/abs2/satz4`
`Unfallheilbehandlung189.lean`. Satz 4: „Den Leistungsansprüchen der Hinterbliebenen nach dem Ableben des Versicherten wird hiedurch nicht vorgegriffen.“ Das sagt, dass die Ansprüche der Hinterbliebenen unberührt bleiben. Die Funktion ist nur ein `&&` der Eingaben („für die Dauer der Versagung“ steht in Satz 1, „Tod“ nirgends). Vorschlag: `@nicht-modelliert` oder eine Aussage, dass Hinterbliebenenansprüche durch die Versagung nicht berührt werden.

## K3: fehlende Prüfung

- **K3-1** `zeitschrankeFrei`: Eine Dauerrente mit Datum *nach* `tag` sperrt schon (`versFall` 1.6.2025, `dauerrente` 1.1.2027, `tag` 1.6.2026 kann `.nein` ergeben). Vorschlag: zusätzlich `Datum.le d tag`.
- **K3-2** Satzname `frage_abfindung` gibt es schon in `Fragen/BundesbahnHinterbliebene.lean` (anderer Namensraum; `doppelte-saetze.py` meldet es). Vorschlag: `frage_unfallrente_abfindung`.

## K4: Text

- **K4-1** `zeitschrankeFrei`/Frage: RS0084222: Das Jahr beginnt mit Zustellung des Bescheids, Rechtskraft des Urteils oder Wirksamkeit des Vergleichs. RS0084218: Entschieden werden darf früher, wirksam wird die Neufeststellung erst nach dem Jahr. Docstring zu `letzte` und `tag` ergänzen. RS0084145 (vorläufige Rente wird nach zwei Jahren zur Dauerrente) passt in den Modulkopf.
- **K4-2** `zehnProzentDreiMonate`: `beginn` ist „erster Tag der geänderten Minderung“, also sind 15.1. bis 15.4. schon mehr als drei Monate. Das Modell sagt `.nein` (die Regel für den Ereignistag aus § 203 wird übernommen). Am Grenztag ‚offen‘ oder die Lesart nennen.
- **K4-3** `site/befunde.md`, „Heilbehandlung … erst ab dem dritten Monat“: Die Satzung kann früher gewähren (§ 192 Satz 2), und bis dahin leistet in der Regel eine bestehende Krankenversicherung (§ 191 Abs 1). Den ersten Teil ergänzen.
- **K4-4** Docstring `kvAnspruchWeggefallen`: Der Ergebnissatz ist unverständlich („Besteht … noch ein Anspruch … ausgeschlossen?“). Vorschlag: „`true`, wenn der Anspruch gegen die Krankenversicherung an diesem Tag weggefallen ist.“

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `leistungen173` | § 173 | stimmt |
| `eintritt` | § 174 | stimmt; RS0084146, RS0084700 passen |
| `nach179bis181`, `bgZusatzversichert` | § 181a | stimmt |
| `monatsrente` | § 182a | stimmt |
| `wesentlich` | § 183 Abs 1 | **K1-1**; gegen vorläufige Rente nicht anwendbar (K1-2) |
| `zeitschrankeFrei` | § 183 Abs 2 | Wortlaut stimmt; K3-1, K4-1 |
| `abfindung`, `sozialhilfeAnzuhoeren`, `beruehrt` | § 184 Abs 1, 2, 4 | stimmt |
| `renteNachAbfindung` | § 184 Abs 3 | Rechnung stimmt; K2-1 |
| `forschungsdaten`, `teilnahmeBetriebsinhaber`, `vorbeugung`, `impfung` | §§ 186 bis 188b | stimmt |
| `gehoertZurHeilbehandlung`, `reisekosten`, `dauer` | §§ 189, 190 | stimmt |
| `anspruchUV`, `kvAnspruchWeggefallen` | § 191 | stimmt; K4-4 |
| `heilbehandlungAb` | § 192 | stimmt |
| `geld194a` | § 194a | stimmt |
| `satzPromille`, `gebuehrtDemGrunde`, `aufschubVorbei`, `nachRuhen` | § 195 | stimmt |
| `haelften` | § 195 Abs 4 | **K1-3** |
| `unterstuetzung` | § 196 | stimmt |
| `versagung`, `berechtigte`, `angehoerigenRente` | § 197 | stimmt |
| `angehoerigenRenteLaeuft` | § 197 Abs 2 Satz 4 | K2-3 |
| `ausbildung` | § 198 Abs 2 Z 1 | K2-2 |
| `uebergangszuschuss`, `zuschussHoechstens`, `arbeitsausruestung` | § 198 Abs 3 | stimmt |
| `prozent`, `monatlich`, `auszahlung`, `unterhaltsbeitrag` | § 199 | stimmt |
| `sozialeMassnahme`, `einleitung` | §§ 201, 201a | stimmt; kein Umkehrschluss beim Führerschein (`offen`) |
| `versorgungErforderlich`, `mehrkosten`, `schadenBeiUnfall`, `erneuerung`, `ersatzSelbstbeschafft` | § 202 | stimmt; RS0131106/07 widersprechen nicht |

## Übergangsrecht, Übersichtsseiten, Werkzeuge

- Künftige Fassungen: Der Vergleich der RIS-Bestimmungslisten zum 29.12.2026 und 1.7.2028 zeigt für §§ 172 bis 202 keine Änderung.
- §§ 545 ff: Eine Textsuche fand zu den modellierten Paragraphen nur Inkrafttretensregeln (u. a. §§ 186, 197 Abs 2, 199), nichts, was eine Antwort umkehrt. Das ist keine vollständige Lektüre. Für frühere Zeiten antworten die Funktionen mit Stichtag ‚offen‘; die ohne Stichtag rechnen geltendes Recht (vom Autor offengelegt).
- Übersichtsseiten: Zustimmung zum Autor, keine Zeile nötig (§ 183 Abs 2 ist keine Frist der Versicherten).
- `stellen.py --streng`: 68/68 Absätze, 134/134 Sätze, 0 Fehler. `stellen.py` gesamt: 0 Fehler. `hinweise.py`: 0/0. `zitate.py --offline`: OK. `kernlogik.py`: Bestand unverändert, 0 harte Verstöße; die `.offen`-Voreinstellungen in `Aenderung` sind zulässig. `stand/`: nur Zugänge.

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate, keine Linkprüfung (auch die Mutationszahlen des Paketberichts nicht). VwGH und VfGH nicht abgefragt. Zu §§ 184 und 198 bis 201 keine eigene neue Rechtsprechungssuche. Zu §§ 174, 189 und 202 nur Rechtssätze (bei §§ 189 und 202 die ersten 10 Treffer). Volltext nur ausschnittweise bei 10ObS183/91, 10ObS190/06y und 10ObS40/20k. Alte Fassungen nicht verglichen.
