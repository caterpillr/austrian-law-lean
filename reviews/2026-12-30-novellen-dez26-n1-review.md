# Review: Novellen Dezember 2026, Paket N1 (Commit 470d5474c)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut und nichts geändert.

**Funde:** K1: 2 · K2: 3 · K3: 1 · K4: 4

**Vor dem Merge beheben:** K1-1, K1-2 (mindestens die Frage), K2-1, K2-2. K2-3 und die K4 sollten mit, sie sind klein.

## K1 (falsches Rechtsergebnis)

### K1-1 § 13 Abs 4 GrEStG: Die Haftung der Parteienvertreter gilt ab 1. 10. 2027 weiter
`AustrianLawLean/GrEStG/Selbstberechnung.lean`, `haftet` (Zeile 207 ff), Kopf Zeile 49 f und 58, Satz `haftung_grenzen`.

Das Modul sagt, ab Oktober 2027 enthalte § 13 keinen Haftungssatz, und liefert ab Selbstberechnung im August 2027 `offen`.
§ 18 Abs 2y Satz 1 GrEStG (`NOR40282691`, eingefügt durch BGBl. I Nr. 129/2026, in diesem Paket gelesen):
„Mit 1. Oktober 2027 tritt § 13 Abs. 4 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 97/2025 wieder in Kraft.“
§ 13 Abs 4 (`NOR40269935`): „Die Parteienvertreter haften für die Entrichtung der selbstberechneten Steuer.“
Die Haftung besteht also durchgehend. Die RIS-Gesamtfassung von § 13 zum 2. 10. 2027 (`NOR40273547`) zeigt den Absatz nicht; daher wohl der Fehler.

`Uebergang.lean` zitiert nur Satz 2 von Abs 2y, trägt aber `@key 10004531/p18/abs2y` für den ganzen Absatz.

**Vorschlag:** `haftet` liefert für jede Selbstberechnung `ja`, ohne Datumsweiche. Satz, Befund, Kopf und Mutationsnotiz anpassen.
Abs 2y Satz 1 zitieren und als Regel führen. `CORRECTIONS.md` und Bericht nennen die Haftung mit.

### K1-2 Buchführungsgrenzen ab 2027: Die veröffentlichte Frage nennt die alten Zahlen
`AustrianLawLean/Fragen/Gewerbe.lean:114` (`frage_bilanzieren`), `AustrianLawLean/UGB/Rechnungslegung.lean:102` (`schwelleCent`, ohne Datum).

Die Antwort sagt ohne Jahr: „mehr als 700 000 Euro Umsatzerlöse“ und „schon im Folgejahr bei mindestens 1 000 000 Euro“.
§ 189 in der Fassung zum 2. 1. 2027: Abs 1 Z 3 „mehr als eine Million Euro Umsatzerlöse“, Abs 2 „um mindestens 500 000 Euro überschritten“.
Für Geschäftsjahre ab 1. 1. 2027 ist das falsch. Wer 800 000 Euro umsetzt, liest, dass Bilanzierungspflicht entstehen kann.
Der Paketbericht nennt das Modul unter „Offen“, die Frage aber nicht. Das Paket ergänzt zugleich § 906 Abs 58 (Übergang zu genau diesen Werten).

**Vorschlag:** Jetzt in der Antwort „für Geschäftsjahre bis 2026“ sagen und die neuen Werte nennen. § 189 mit Geschäftsjahresbeginn als eigenes Paket, sofort.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 Frage zum Freispruch entscheidet, was das Modul offen lässt
`AustrianLawLean/Fragen/Strafprozess.lean:136`.

Die Antwort knüpft am Tag des Freispruchs an: „Ja, wenn Sie ab dem 29. Dezember 2026 freigesprochen wurden“ und „Wurden Sie davor freigesprochen, gilt grundsätzlich noch das alte Recht ohne Beitrag“.
Das Modul sagt dagegen, welches Ereignis der „verwirklichte Tatbestand“ ist (Freispruch, Antrag oder Entscheidung), sagt der Text nicht.
Art 140 Abs 7 Satz 2 B-VG nennt nur „die vor der Aufhebung verwirklichten Tatbestände“.
Der zweite Satz ist die gefährliche Richtung: Wer davor freigesprochen wurde und die drei Jahre noch offen hat, stellt womöglich keinen Antrag.
„lassen Sie das prüfen“ hängt nur am Anlassfall-Satz.

**Vorschlag:** „Das ist offen“ für Freisprüche vor dem 29. 12. 2026; dazu „Stellen Sie den Antrag trotzdem innerhalb der drei Jahre, sonst verfällt der Anspruch“.
Für spätere Freisprüche bleibt „Ja“.

### K2-2 § 7 Abs 3 GrEStG: Fenster 1. 4. bis 28. 12. 2026 ergibt „nein“ statt offen
`AustrianLawLean/GrEStG/Tarif.lean:215–228` (`jahresbetraegeAufgehoben`, `jahresbetrag`), Kopf und Spannungen in `Uebergang.lean` und `Tarif.lean`.

Die Spannungen sagen: „ob Anträge aus dem Fenster, die erst danach erledigt werden, Jahresbeträge bekommen, ist offen“.
`jahresbetrag` liefert für diese Erklärungstage `none`, dasselbe wie „nicht zulässig“, und `test_grestg_jahresbetraege` hält das fest.
§ 18 enthält dazu keine Übergangsregel.

**Vorschlag:** Ergebnis dreiwertig (Betrag, aufgehoben, offen), oder die Funktion auf den Erledigungstag stellen und das Fenster `offen` führen.

### K2-3 `tagessatzZulaessigRichtlinie` sagt `some true` aus nur notwendigen Bedingungen
`AustrianLawLean/VbVG/Geldbusse.lean:393`.

§ 4a Abs 2 Satz 1: „verhältnismäßig zu bemessen, höchstens jedoch …“. Geprüft werden Höchstbetrag und Mindestsatz, die Verhältnismäßigkeit nicht (im Docstring genannt).
Ein Tagessatz von 0 Cent gilt bei nicht gemeinnützigen Verbänden als „zulässig“.

**Vorschlag:** Verhältnismäßigkeit als `Wertung` (Voreinstellung offen), oder die Funktion `tagessatzImRahmen` nennen; 0 Cent ausschließen (Abs 2 verlangt einen Tagessatz).

## K3 (fehlende Prüfung)

### K3-1 Übersichtsseite Fristen: § 393a Abs 4 StPO fehlt
`site/fristen.md` hat keine Zeile zum Antrag auf Verteidigerkostenbeitrag nach Freispruch oder Einstellung: „bei sonstigem Ausschluss innerhalb von drei Jahren nach Verständigung“.
Durch die Aufhebung betrifft die Frist mehr Personen. Vorschlag: Zeile über `site/beitraege/fristen/StPO.md` samt Modul (ebenso § 196a, falls dort auch nicht vorhanden).

## K4 (Text)

* **K4-1** `AustrianLawLean/Faelle/Mietwagenurlaub.lean:78`: „Die Preise der Vignette 2027 (noch nicht kundgemacht …)“ ist überholt (§ 12 Abs 6 BStMG).
* **K4-2** `AustrianLawLean/VbVG/Geldbusse.lean:105–116`: Die neuen Befunde sind mitten in den ersten Punkt geschoben. Der Satz „Gemeinnützige Verbände zahlen höchstens … 270 000 Euro“ steht jetzt unter „Zuordnung der Modelle“; er gilt nur für § 4b und gehört unter „Höchstens 5,4 Millionen“.
* **K4-3** `AustrianLawLean/Fragen/Abschluss2.lean:35`: Die Antwort beginnt mit „Das hängt vom Tag des Kaufs ab“ statt mit Ja, Nein oder „Das ist offen“, ohne „Sie“ und ohne „Österreich“. Vorschlag: „Ja, wenn Sie sie bis 31. Dezember 2026 kaufen …“.
* **K4-4** `AustrianLawLean/Fragen/Strafprozess.lean:136`: Wer zurechnungsunfähig war und in ein forensisch-therapeutisches Zentrum eingewiesen wurde, hält das leicht für einen Freispruch. Ein Satz dazu fehlt (die Einweisung steht nicht unter den Beendigungen des § 393a Abs 1), ebenso die Folge der versäumten Frist.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ersatzanspruch`, `…VorDerAufhebung` | StPO § 393a Abs 3 | stimmt (RIS und BGBl. I Nr. 121/2026) |
| `ersatzanspruchNachZeit` | Art 140 Abs 7 B-VG | stimmt; Zeitpunkt als Wertung offen |
| `anspruch` | § 393a Abs 1 Satz 1 | stimmt, unverändert |
| `ehrdeliktSonderregelGilt`, `kostentragungAm`, `…Am` | §§ 390 Abs 1a, 393 Abs 4a, 514 Abs 46 | stimmt; laufende Verfahren offen |
| `hoechstzahlRichtlinieNachMonaten` | VbVG § 4a Abs 1 | stimmt, alle Grenzen samt Lücke |
| `grundlage`, `tagessatzHoechstRichtlinie` | § 4a Abs 2 Satz 1–3 | stimmt |
| `tagessatzZulaessigRichtlinie` | § 4a Abs 2 | siehe K2-3 |
| `Straftat`, `modell` | § 4 Abs 3 und 4 | stimmt |
| `modellAm`, `VbVG.Geltung.ab` | § 28 Abs 5, §§ 1, 61 StGB | stimmt; frühere Taten offen |
| §-4b-Funktionen | § 4b Abs 1 und 2 | unverändert, stimmt |
| `istKriminelleTaetigkeit` | StGB § 165 Abs 5, ab 24. 12. 2026 | stimmt |
| `preisgrundlage`, `erhoehtUm2` | BStMG § 12 Abs 6 mit Abs 5 Satz 3–5 | stimmt; 9,80 Euro deckt sich mit Presseangaben zur ASFINAG, die Mautordnung selbst nicht gelesen |
| `jahresbetrag` | GrEStG § 7 Abs 3, § 18 Abs 2x | Zeiträume stimmen; Fenster siehe K2-2 |
| `verfahrensfassung` | § 18 Abs 2x (1. 10. 2027) | stimmt (Lesart Verfahrensrecht) |
| `haftet` | § 13 Abs 4, § 18 Abs 2y | **Abweichung**, K1-1 |
| `neueSchwellenwerteAuchFuerFruehereBeobachtung` | UGB § 906 Abs 58 Satz 2 | stimmt |

## Geprüft ohne Fund

* FinStrG §§ 35, 43, 44, 46: Wortunterschiede heute gegen 2. 1. 2027 nachvollzogen; die neuen Tatbestandsteile kommen in den Modulen vor.
* BGBl. I Nr. 117/2026 (BStMG) und Nr. 129/2026 (§ 18 GrEStG) stimmen mit den verwendeten Daten überein.
* `stand/`: Dokumentnummern der geänderten Stellen ersetzt, alte als historisch bzw. künftige als „bekannt“ geführt; nichts verloren gesehen.
* `tools/stellen.py --streng` für die geänderten Dateien: 0 Fehler, 0 Warnungen. `tools/stellen.py`: 13 Fehler, alle ZDG. `tools/hinweise.py`: 0 Fehler. `verify/kernlogik.py`: keine harten Verstöße.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate.
* `tools/zitate.py --offline`: 34 Zitate nicht gefunden, 46 Dokumente ohne Text im Zwischenspeicher; nicht einzeln nachgegangen.
* `doppelte-saetze.py`: Ausgabe nicht ausgewertet.
* Das Erkenntnis G 188/2026 selbst und Rechtsprechung zu den neuen Fassungen.
* BGBl. I Nr. 109/2026 im Original (nur RIS-Fassungen); StGB §§ 325, 327, GewO §§ 2, 382 und KStG §§ 7, 26c nur überflogen.
