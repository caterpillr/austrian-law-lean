# Nachträge 6: Restlücken BAO und VStG, Kundmachung auf EVI (26. Dezember 2026)

## Was dazukam

**BAO.** Neues Modul `BAO/Begriffe3.lean` (§ 3 Abs 2 bis 6). Ergänzt: `BAO/Fristen` (§ 109 Marke, § 110 Abs 1 bis 3), `BAO/Strafen111` (§ 111 Abs 4), `BAO/AufzeichnungenUndKasse` (§ 131 Abs 1 Z 2 lit b und c), `BAO/Ermittlung113` (§ 118 Abs 4 Schlussteil, Abs 5 Satz 2), `BAO/Schenkungsmeldung` (§ 121a Abs 6, 9 als `@nicht-modelliert`). Die Lücken zu §§ 98, 99 und 118 waren fehlende `dateien`-Einträge in `stand/`.

**VStG.** `VStG/Strafverfahren` (§§ 16, 17, 24, 47, 49, 49a, 50, Marken zu § 19), `VStG/Verjaehrung` (§§ 31, 32), `VStG/Zustaendigkeit25` (§§ 27, 30). Zwei neue Fragen in `Fragen/Verwaltungsverfahren` (verspätet bezahlte Anonymverfügung, nicht bezahltes Organmandat).

**Kundmachung.** Hinweis auf EVI (§§ 6 Abs 1, 12 WZEVI-Gesetz) in `GmbHG/Anmeldung9`, `Vertragsaenderung49`, `AuslaendischeGesellschaften107`, `UGB/FirmenbuchFuehrung`, `JournG/Gesamtvertraege`, `JournG/FreieMitarbeiter`, `AVG/Grossverfahren`, `EStG/Bausparpraemie`. Gesetzeszitate und Namen im Modell unverändert. Historische Stellen (Übergang 1991, Insolvenzen 1998) unverändert.

## Geänderte veröffentlichte Ergebnisse

Keine. Alle neuen Funktionen kommen dazu; bestehende Rechnungen sind unverändert. Deshalb keine Zeile in `CORRECTIONS.md`. `GmbHG/Vertragsaenderung49` sagte, ob die Maßgabe nach dem Ende der gedruckten Wiener Zeitung ins Leere geht, sei nicht geprüft; jetzt verweist es auf die EVI.

## Zahlungsfrist der Anonymverfügung und des Organmandats am freien Tag

Das Modell behält die Verschiebung auf den nächsten Werktag (§ 24 VStG: AVG gilt, § 33 AVG ist nicht ausgenommen) und nennt sie als Lesart mit Gegenlesart (materiell-rechtliche Frist, VwGH Ra 2022/04/0026 zur Abgrenzung): Spannung in `VStG/Strafverfahren`, Satz `zahlungsfrist_freier_tag`. Eine Entscheidung dazu wurde nicht gefunden. Die Alternative wäre `offen` zwischen Kalendertag und Werktag; das würde `Alltagsfristen/Uebersicht` und `site/fristen.md` ändern.

## Weitere Lesarten

* § 49a Abs 10 und § 50 Abs 7a: Ob sich ‚dieser Betrag‘ (nicht über vier Euro) auf den Rückzahlungsbetrag oder die Differenz bezieht: bei Differenzen über vier bis acht Euro `none` (`rueckzahlungCent`).
* § 49a Abs 8 Satz 3 (Löschung binnen sechs Monaten, Höchstfrist): zwischen Kalendertag und Werktag `offen`.
* § 118 Abs 5 Satz 2: Kenntnis am selben Tag: `none`.

## Rechtsprechung

21 Abrufe (VwGH): Norm- und Suchwortabfragen `VStG §49a`, `VStG §50` mit „Frist“, `AVG §33` mit „materiell Frist“ und „materiellrechtliche“, Volltextsuche „Anonymverfügung Samstag“ (0), „Anonymverfügung § 33 AVG“ (1, ohne Aussage zur Zahlungsfrist), „Organstrafverfügung materiellrechtliche Frist“ (0), `VStG §49 Abs2` mit „zurückgezogen zwei Wochen“ und `VStG §49` mit „Zurückziehung Frist“ (je 0), dazu drei Fehlversuche mit falscher Suchform und neun Rechtssätze im Volltext.

## Wortvergleich je Funktion

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `istNebenanspruch` | BAO § 3 Abs 2 | „Zu den Nebenansprüchen gehören insbesondere“ |
| `istAbgabenvorschrift` | BAO § 3 Abs 3 | „die Bundesabgabenordnung sowie alle … regelnden oder sichernden“ |
| `nebenanspruchBundeseinnahme` | BAO § 3 Abs 4 | „sind Einnahmen des Bundes“ |
| `abgesondertesRechtsmittel110` | BAO § 110 Abs 3 | „Gegen die Ablehnung … nicht zulässig“ |
| `abgesondertesRechtsmittel111` | BAO § 111 Abs 4 | „Gegen die Androhung … nicht zulässig“ |
| `barerfassungSoll` | BAO § 131 Abs 1 Z 2 lit b, c | „täglich einzeln festgehalten“, „alle Bargeschäfte einzeln“ |
| `bescheidzustaendigkeit` | BAO § 118 Abs 5 Satz 2 | „als erstes Kenntnis vom Antrag erlangt“ |
| `verfallInStrafverfuegung` | VStG § 47 Abs 1 Satz 2 | „200 Euro nicht übersteigt“ |
| `festeStrafverfuegungZulaessig` | § 47 Abs 2 | „bis zu 500 Euro“ |
| `ersatzfreiheitsstrafeFestzusetzen` | § 16 Abs 1, § 49a Abs 2 | „zugleich … eine Ersatzfreiheitsstrafe“, „ohne Festsetzung einer Ersatzfreiheitsstrafe“ |
| `ersatzfreiheitsstrafeHoechstTage` | § 16 Abs 2 | „zwei Wochen nicht übersteigen“, „mehr als sechs Wochen ist nicht zulässig“ |
| `verfallGegenstandZulaessig` | § 17 Abs 1 | „im Eigentum des Täters oder eines Mitschuldigen stehen oder … überlassen“ |
| `verfallTrotzRechtDritter` | § 17 Abs 2 | „nur … wenn die betreffende Person fahrlässig dazu beigetragen hat“ |
| `selbstaendigerVerfall` | § 17 Abs 3 | „keine bestimmte Person verfolgt oder bestraft“ |
| `fahrlaessigkeitGenuegt` | § 5 Abs 1 Satz 1 | „genügt zur Strafbarkeit fahrlässiges Verhalten“ |
| `beauftragterKreisZulaessig`, `bestellungspflicht` | § 9 Abs 2 | „aus ihrem Kreis“, „auf Verlangen der Behörde verpflichtet“ |
| `hauptwohnsitzErfuellt` | § 9 Abs 4 | „Hauptwohnsitz im Inland“, „EWR-Vertragsstaaten, falls Zustellungen … sichergestellt“ |
| `avgGilt` | § 24 | „gilt das AVG“, „sind … nicht anzuwenden“ |
| `anonymAngabenVollstaendig` | § 49a Abs 3 | „müssen angegeben sein“ |
| `zahlungsdatenVollstaendig` | § 49a Abs 4, § 50 Abs 2 | „als Text und als QR-Code“ |
| `anonymAdressatGeeignet` | § 49a Abs 5 Satz 1 | „den Täter kennt oder leicht feststellen kann“ |
| `anzeigeUebermittelbar` | § 49a Abs 5 Satz 2 | „soweit dem nicht die in § 17 Abs. 3 AVG genannten Gründe entgegenstehen“ |
| `zaehlendeGutschrift` | § 49a Abs 6 Satz 4, 5; § 50 Abs 6 | „vollständiger und richtiger Angabe“, „oder ein höherer Betrag“ |
| `nachforschungenEinzuleiten` | § 49a Abs 6 Satz 6 | „Nachforschungen … einzuleiten“ |
| `verknuepfungZulaessig` | § 49a Abs 8 Satz 2 | „über Abs. 5 und 6 hinausgehende Verknüpfung … unzulässig“ |
| `loeschungRechtzeitig` | § 49a Abs 8 Satz 3 | „spätestens sechs Monate … physisch zu löschen“ |
| `erstattungOderAnrechnung` | § 49a Abs 9 Satz 1, § 50 Abs 7 | „zurückzuzahlen oder anzurechnen“ |
| `rueckzahlungCent` | § 49a Abs 10, § 50 Abs 7a | „abzüglich vier Euro“ |
| `organErmaechtigt` | § 50 Abs 1, 9 | „ermächtigen“, „sind … ermächtigt“ |
| `zahlungsaufforderung` | § 50 Abs 2 Satz 1 | „übergeben oder … am Tatort zu hinterlassen“ |
| `organAngabenVollstaendig` | § 50 Abs 4 | „die Tat, die Zeit und den Ort …“, „zusätzlich jene Daten“ |
| `absehenVomMandat` | § 50 Abs 5a | „gering“ (Rechtsgut, Intensität, Verschulden) |
| `organStatus` | § 50 Abs 6 | „gegenstandslos“, „gilt … als verweigert“ |
| `istBeschuldigter`, `verfolgungshandlungErstreckt` | § 32 Abs 1, 3 | „von dem Zeitpunkt der ersten … bis zum Abschluß“, „gilt auch“ |
| `anknuepfungInland`, `anknuepfungAusland` | § 27 Abs 1, 2, 2a | „in deren Sprengel“, „zunächst …, dann …“ |
| `aussetzungsPflicht`, `vorlaeufigVollstreckbar`, `ausserKraftZuSetzen`, `restNachAnrechnung` | § 30 Abs 2 bis 4 | „auszusetzen“, „vorläufig nicht vollstreckt“, „außer Kraft zu setzen“, „anzurechnen“ |

## Mutation

Neue und geänderte Funktionen, `-j 1`. `VStG/Strafverfahren`: 124 gültige Mutanten, 119 getötet; von den 5 Überlebenden wurden 2 nachträglich mit Beispielen gebunden (`nachforschungenEinzuleiten` bei `offen`, `absehenVomMandat`), 3 sind gleichwertig (vertauschte Argumente von `und`/`oder`). `anzeigeUebermittelbar` hat keinen gültigen Mutanten. `Verjaehrung` 7/7, `Zustaendigkeit25` 32/32, `BAO/Begriffe3` 17/17, `Fristen` 4/4, `Ermittlung113` 6/6, `Strafen111` 4/4, `AufzeichnungenUndKasse` 9/9.

## Offen

* Zahlungsfrist am freien Tag (oben).
* Die Kundmachung nach § 91 Abs 1 GmbHG (`GmbHG/Liquidation89`, OGH RS0114311 ‚Wiener Zeitung‘) ist nicht geändert: Der Gesetzestext nennt die Zeitung nicht.
* Die Ausnahme des § 12 Satz 1 GmbHG und die EVI ist eine Lesart (`GmbHG/Anmeldung9`).

## Gate

Volles Gate am 26. Dezember 2026 auf `4beb9da15`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
