# Review: K-WBFG 2017, Grundsätze, Förderungskredit, Baubeginn, Widerruf (§§ 1, 2, 8, 11, 43, 44)

Geprüft gegen den RIS-Text im Zwischenspeicher (Fassung 29. 12. 2026) samt früheren Fassungen der §§ 2 und 43, Gegenprobe vor dem Lesen des Modells. Kein Lake-Build. Gelaufen: `tools/stellen.py`, ein eigener Zitatvergleich.
Pfade relativ zu `AustrianLawLean/`. Klassen: 1 falsches Ergebnis, 2 Übertreibung oder Lücke, 3 klein.

## Funde

### Klasse 1

1. **KtnWBFG/Grundsaetze.lean, `## Annahmen`, „Anwendungsbereich (§ 50)“.** „Die Funktionen rechnen nur für Vorhaben, deren Förderung nach dem 1. Jänner 2018 beantragt wurde …, sonst `none`.“ Das stimmt nur für `heizungFoerderbar` und `stehtEntgegen`. `zweckgebunden`, `gehtVor`, `abgabenbefreit`, `kreditCent`, `auszahlungGehindert`, `teilbetragCent`, `loeschungsverpflichtungAnzumerken`, `rang`, `haftungsbefreiung` und `treuhandGenuegt` haben keine Eingabe `gilt`; in **KtnWBFG/Baubeginn.lean** ebenso `zustimmungMitHinweis` und `ausfuehrungGedeckt`. Beispiel: Antrag 2017 (nach § 50 Abs 6 altes Recht), `rang .zwei ⟨2019, 1, 1⟩` liefert trotzdem `some .grundsaetzlichErster`. `abgabenbefreit` hat auch keinen Stichtag, obwohl „`none` vor dem 1. Jänner 2018“ für die Funktionen angekündigt ist. Vorschlag: `gilt` überall durchreichen, oder die Annahme berichtigen und bei jeder Funktion nennen, dass die Anwendbarkeit vorausgesetzt ist.

### Klasse 2

2. **`@key` in beiden Modulen.** `tools/stellen.py` meldet für jeden Tag „Kurzform …, aber der Kopf nennt 0 Gesetzesnummern“: Erwartet wird ``Gesetzesnummer `20000312` `` in Backticks. Danach erneut laufen lassen: Für § 1 Abs 1 und 3, § 2 Abs 1, 4, 6, § 8 Abs 2, 4 und § 11 Abs 1 Satz 1 gibt es weder `@key` noch `@nicht-modelliert`.
3. **Baubeginn.lean, `zustimmungMitHinweis` (`@key p43/abs4`), Fragen/WohnbaufoerderungKaerntenBau.lean, `frage_zustimmung_kein_anspruch`.** Satz 1 des Abs 4 (kein Anspruch) ist nicht modelliert, die Funktion ist die Identität. Die Frage „Bekommen Sie damit sicher die Förderung?“ wird mit `zustimmungMitHinweis false … = some false` belegt; das sagt nur, dass eine Zustimmung ohne Hinweis die Vorgabe nicht erfüllt. Vorschlag: eine Funktion für den Anspruch aus der Zustimmung (`some false`, § 2 Abs 4 dazu), Satz der Frage darauf.
4. **Baubeginn.lean, `baubeginn`, Zweig `.nachRichtlinie`; § 4 Abs 3 fehlt.** „Die Richtlinien binden das Land und entfalten keine Außenwirkungen.“ Ob eine Richtlinie nach § 43 Abs 6 dem Förderungswerber den früheren Beginn „erlaubt“, steht damit in Spannung. Das Modell und das Modul nennen das nicht; im Prüfblatt steht § 4 als ohne Ergebnis. Vorschlag: § 4 Abs 3 zitieren und als Spannung oder offene Wortlautfrage führen. Dabei auch die Bedingung „Soweit dies der Sicherstellung des Förderungszweckes nicht zuwiderläuft“ bei `richtlinieErlaubt` nennen.
5. **Baubeginn.lean, `baubeginn`, `.mitZustimmung`.** Die Zulässigkeit der Zustimmung wird am Tag des Baubeginns geprüft, erteilt wurde sie früher. Beispiel: III. Abschnitt, Zustimmung im Juni 2019 ohne Wohnbauprogramm (damals nicht zulässig), Baubeginn 2020: Das Modell gibt `.mitZustimmung`, nach der eigenen Lesart zur Zustimmung ohne Voraussetzungen wäre es `.offen`. Vorschlag: Erteilungstag als Eingabe, oder die Lesart in `## Annahmen` nennen und mit einem Beispiel zeigen.
6. **Grundsaetze.lean, `auszahlungGehindert`.** § 8 Abs 3 verlangt „grundbücherliche Sicherstellung“. Dass die Treuhanderklärung nach § 11 Abs 4 („als Sicherstellung zwischenzeitig“) dafür genügt, ist eine Lesart und nicht als solche gekennzeichnet. Vorschlag: als Lesart mit Gegenlesart nennen.
7. **Rechtsprechungsabschnitte beider Module.** Grundsaetze.lean: „die Suche nach dem Titel im RIS … (VwGH, LVwG, VfGH)“; die gespeicherten Seiten zeigen nur Suchen im Normfeld (VwGH §§ 2, 43, 44; LVwG und Justiz § 43; VfGH ganzes Gesetz) und eine OGH-Wortsuche. Eine Titelsuche ist daraus nicht nachvollziehbar. Außerdem ist nicht gegengeprüft, ob das Normfeld Landesgesetze in dieser Form findet; „ohne Treffer“ trägt deshalb wenig. Vorschlag: genau die gelaufenen Suchen nennen, mit diesem Vorbehalt.

### Klasse 3

8. **Baubeginn.lean, Docstring `widerrufMoeglich`.** „Kündigung und Fälligstellung nach § 12“: Die Fälligstellung steht in § 13. Außerdem ist bei Auszahlung nach Baufortschritt offen, ob „Vor Zuzählung“ nach der ersten Teilzahlung noch für die weiteren Beträge gilt; `zugezaehlt : Bool` sagt dazu nichts.
9. **Grundsaetze.lean, `kreditCent`.** Der Hundertsatz ist nur in ganzen Prozent eingebbar; das Gesetz sagt das nicht (Bruch oder Basispunkte nehmen).
10. **Grundsaetze.lean, `treuhandGenuegt`.** „nicht sofort möglich oder zweckmäßig“ ist ein unbestimmter Begriff und steht als `Bool` (`einverleibungNichtSofort`), nicht als `Wertung`.
11. **Grundsaetze.lean, `loeschungsverpflichtungAnzumerken`** (wie `zustimmungMitHinweis`): gibt die Eingabe zurück; kein eigener Gehalt.
12. **Grundsaetze.lean, Kopf.** § 2a(1) erlaubt Förderungsprogrammen Abweichungen von den „sonstigen Bestimmungen dieses Gesetzes“, also möglicherweise auch von den hier modellierten; bei „Nicht modelliert“ so nennen. Die Dokumentnummer des verwendeten § 50 fehlt in der Fassungszeile; `-- Modultabelle` nennt § 1 nicht; `anwendbar` setzt auch Abs 7 um, getaggt ist nur `p50/abs6`.
13. **Grundsaetze.lean, `stehtEntgegen`, `antragGestellt`.** Nach § 42 Abs 5 gelten unvollständige Anträge als nicht eingebracht (modelliert in KtnWBFG/Nutzung.lean); am Feld darauf verweisen.

## Ohne Befund

* Zitate in „…“ beider Module wörtlich im Gesetzestext bzw. in den früheren Fassungen (nur Auslassungszeichen weichen ab).
* § 43: die drei Fassungen und ihre Grenzen 9./10. 12. 2019 und 31. 12. 2022/1. 1. 2023 stimmen; Abs 1, 2, 4, 5 gleich. § 2 alt und neu in Abs 2 bis 7 gleich.
* Grenztage: Antrag am 1. 1. 2018 ist nicht „nach“ diesem Tag; Heizung 31. 12. 2024 `none`, 1. 1. 2025 `some false`.
* § 44 Abs 2, Verfügungen von Todes wegen `none`; § 11 Abs 2 für III. und V. Abschnitt `nichtGeregelt`.
* OGH 3 Ob 93/98t: Reichweite richtig wiedergegeben (Burgenland, Pfändung des Auszahlungsanspruchs unzulässig, § 290 Abs 2 EO nicht anzuwenden), als Analogie gekennzeichnet.
* Als wirkungslos geführte Bestimmungen nachgelesen: §§ 7 und 44a ohne Einfluss auf die Ergebnisse; § 4 nicht (Fund 4).

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | Alle Funktionen zu §§ 2, 8, 11, 43 und 44 nehmen jetzt `gilt` (außer `zweckgebunden`: die Regel betrifft Mittel, nicht ein Vorhaben); `abgabenbefreit` hat auch einen Stichtag. |
| 2 | Gesetzesnummer in Code-Schrift, Zuordnungen für die übrigen Stellen ergänzt. |
| 3 | `zustimmungMitHinweis` ersetzt durch `anspruchAusZustimmung` (§ 43 Abs 4 Satz 1); die Frage belegt jetzt diesen Satz. |
| 4 | § 4 Abs 3 zitiert und als Wortlautfrage unter „Spannungen“ geführt; die Zweckbedingung steht bei `richtlinieErlaubt`. |
| 5 | `baubeginn` nimmt den Tag der Zustimmung und prüft sie nach der Fassung dieses Tages (als Lesart genannt); Beispiele zu 2019/2020. |
| 6 | `auszahlungGehindert` verlangt die grundbücherliche Sicherstellung und entscheidet die Treuhand-Frage nicht; die Frage sagt dazu nichts mehr. |
| 7 | Vorbehalt zum Normfeld ergänzt. Die Titelsuche stammt aus der Textsammlung des Gesetzes vom 29. Dezember 2026. |
| 8 | Verweis auf §§ 12 und 13; Teilzuzählung als nicht geregelt benannt. |
| 9 | Hundertsatz in Hundertstel Prozent. |
| 10 | `einverleibungNichtSofort` ist eine `Wertung`. |
| 11 | `loeschungsverpflichtungAnzumerken` entfernt (`@nicht-modelliert`). |
| 12 | § 2a, § 50 (`LKT40019637`), § 1 in der Modultabelle, `@key p50/abs7` ergänzt. |
| 13 | Verweis auf § 42 Abs 5 (`KtnWBFG.Nutzung.antragEingebracht`) im Docstring. |
