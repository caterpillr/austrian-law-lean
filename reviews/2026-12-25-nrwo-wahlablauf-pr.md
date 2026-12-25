# Semantisches Review vom 25. Dezember 2026: NRWO Wahlablauf (vor dem Pull Request, zweiter Durchgang)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/NRWO/Wahlkarte.lean`, `Wahlvorschlag.lean`, `Vorzugsstimmen.lean`, `Nachruecken.lean`, `AustrianLawLean/Fragen/NationalratAblauf.lean`, Kopf von `NRWO/Mandatsverteilung.lean`.

## Prüfumfang

* Zuerst Gesetzestext (Fassung 25. 12. 2026, samt §§ 1, 40, 44, 45, 123, 129) und Fragen gelesen und eigene Antworten notiert, dann mit dem Modell verglichen. Danach das frühere Review (`reviews/2026-12-25-nrwo-wahlablauf.md`) und seine Erledigung geprüft.
* Die Funde 1.1, 1.2, 2.1, 2.3, 3.1 und 3.2 wurden mit `#eval` an den gebauten Modulen nachgerechnet, die übrigen aus den Definitionen gelesen. Kein Bau der Bibliothek.
* `tools/stellen.py`: 0 Fehler, Warnungen zu einzelnen Sätzen.

**Funde: Klasse 1: 3, Klasse 2: 4, Klasse 3: 3, Klasse 4: 5.**

## Nachprüfung des früheren Reviews

Die Erledigungen stehen im Code (Stichtag, Z 3 ab 1. September 2023, Weiterleitung, Verzicht mit Frist, Streichung Überzähliger, Doppelkandidatur offen, Tote, `rueckkehrrecht` gestrichen, `reihung_perm`, offene Ausgänge, Parameter und Fragen, Importe). Ausnahme: Die Erledigung zu 3.3 (Feld `widerruf`) rechnet falsch, siehe 1.1.

## Klasse 1: Falsches Ergebnis

**1.1 Nach dem Widerruf der bedingten Nachsicht gilt der Verurteilte als wählbar**
`Wahlvorschlag.lean`, `ausschlussWaehlbarkeit`, Zweig `widerruf`; `Verurteilung.fristbeginn`.
§ 41 Abs 2: „Wird die bedingte Nachsicht widerrufen, so tritt mit dem Tag der Rechtskraft dieses Beschlusses der Ausschluss von der Wählbarkeit ein.“ Bei gänzlich bedingter Nachsicht ist `fristbeginn` laut Feldbeschreibung die Rechtskraft des Urteils, und der Zweig rechnet die sechs Monate weiter ab diesem Tag.
Gegenbeispiel: 9 Monate bedingt, `fristbeginn` 1. 3. 2022, Widerruf rechtskräftig 1. 1. 2024, `am` 1. 4. 2024: Modell `some false`, Gesetz: ausgeschlossen. Das Beispiel in `ausschluss_grenzen` verdeckt den Fehler (`fristbeginn` 1. 3. 2024).
Vorschlag: Im Widerrufszweig nur einen Fristbeginn nach dem Widerruf zählen (`v.fristbeginn.filter (Datum.lt w ·)`), Feldbeschreibung ergänzen (nach Widerruf: Vollstreckung), das Gegenbeispiel als Satz.

**1.2 Ein am Stichtag noch nicht rechtskräftiges Urteil schließt aus**
`Wahlvorschlag.lean`, `Verurteilung`, `ausschlussWaehlbarkeit`.
§ 41 Abs 1 verlangt „rechtskräftig … verurteilt wurde“, beurteilt nach dem Stichtag (§ 1 Abs 2). Die Struktur hat keinen Tag der Rechtskraft.
Gegenbeispiel: 13 Monate bedingt, Rechtskraft 1. 8. 2024 (= `fristbeginn`), Stichtag 9. 7. 2024: Modell `some true`, Gesetz: am Stichtag nicht ausgeschlossen.
Vorschlag: Feld `rechtskraft : Datum`; liegt `am` davor, `some false`.

**1.3 Wer anderswo ein Mandat hat, wird beim Nachrücken übergangen**
`Nachruecken.lean`, `reihe`, `berufen`, `berufen_nicht`.
§ 111 Abs 2: „Wäre ein so zu berufender Wahlwerber bereits in einem Regionalwahlkreis, einem Landeswahlkreis oder auf einem Bundeswahlvorschlag gewählt, so ist er von der Wahlbehörde, die ihn berufen will, aufzufordern, sich binnen acht Tagen zu erklären“. Das Modell streicht jeden in `mandat` („Wer ein Mandat hat … ist nicht dabei“, „wird nie berufen“).
Gegenbeispiel: Platz 1 der Bundesliste hat sein Mandat aus der Landesliste: `berufen … .bund … [0, 0] [0] …` gibt `some (some 1)`, nach dem Gesetz ist zuerst Person 0 zur Erklärung aufzufordern.
Vorschlag: `mandat` ausdrücklich auf Mandate aus dieser Liste beschränken; anderswo Gewählte bleiben in der Reihe (Wahl des anderen Vorschlags über `ablehnend`); Docstrings von `reihe` und `berufen_nicht` anpassen, ein Satz dazu.

## Klasse 2: Fehlende Voraussetzung oder falsche Rechtsfolge

**2.1 Fehlender Kostenbeitrag ist keine Zurückweisung**
`Wahlvorschlag.lean`, `pruefe`, `Pruefung`, `pruefung_faelle`.
§ 43 Abs 4: „Wird der Kostenbeitrag nicht erlegt, so gilt der Wahlvorschlag als nicht eingebracht.“ § 46 Abs 3 weist nur wegen fehlender Unterstützungen oder Mängeln nach § 43 Abs 1 zurück. `pruefe true true false 1 0 = some .zurueckweisen`.
Vorschlag: eigener Konstruktor `nichtEingebracht`.

**2.2 Die Bestätigung darf nur einmal ausgestellt werden**
`Wahlvorschlag.lean`, `Erklaerung`, `bestaetigt`.
§ 42 Abs 4: „Eine solche Bestätigung darf für eine Person nur einmal ausgestellt werden.“ `bestaetigt` gibt auch für die zweite Erklärung `true`; der Kopf führt Abs 4 nur als Behördenpflicht.
Vorschlag: Feld `nochKeineBestaetigung`, `@key p42/abs4/satz2`.

**2.3 Zurückziehung ohne Schriftform**
`Wahlvorschlag.lean`, `zurueckziehung`.
§ 50 Abs 1: „durch eine schriftliche Erklärung“. Die Funktion hat keine Eingabe dafür (`zurueckgezogenDurchVerzicht` hat sie); eine mündliche Erklärung gibt `some true`.
Vorschlag: Parameter `schriftlich`.

**2.4 Antrag auf Wahlkarte ohne Angabe des Grundes**
`Wahlkarte.lean`, `antragRechtzeitig` („rechtzeitig und in zulässiger Form“).
§ 39 Abs 1: „unter Angabe des Grundes gemäß § 38 Abs. 1“. Weder Eingabe noch als nicht modelliert genannt.
Vorschlag: Parameter `grundAngegeben` oder den Docstring auf Frist, Telefon und Vertreter beschränken und den Grund unter „Nicht modelliert“ nennen; auch die Antwort in `frage_wahlkarte` kann den Grund erwähnen.

## Klasse 3: Unvollständig oder überzogen

**3.1 Leere Liste gilt als durch Tod oder Streichung erschöpft**
`Nachruecken.lean`, `landeslisteErschoepft`. `landeslisteErschoepft [] [] [] = true`: Sind alle gewählt, ist niemand gestorben oder gestrichen; § 112 Abs 1 nennt nur „durch Tod oder durch Streichung“. Vorschlag: bei leerer Liste `none`.

**3.2 Teilbedingte Strafe: offen, wo jede Lesart dasselbe ergibt**
`Wahlvorschlag.lean`, `schwelleErreicht`. 36 Monate teilbedingt geben `none`, auch wenn der unbedingte Teil 12 Monate ist (Z 1) oder die ganze Strafe jede Schwelle übersteigt. Vorschlag: Eingabe des unbedingten Teils (über 6 Monate: ja) oder unter „Nicht modelliert“ nennen.

**3.3 Befunde entfalten nur Definitionen**
Köpfe der vier Module, `## Befunde`: `antrag_telefon`, `antrag_vertreter`, `duplikat_faelle`, `brief_faelle`, `drei_abgeordnete_genuegen`, `unterstuetzung_stufen`, `ergaenzung_nach_doppelkandidatur_offen`, `wahlzahl_genuegt`, `ablehnung_bleibt` geben die Definition wieder, die den Gesetzestext abschreibt. AGENTS.md verlangt, solche Sätze im Docstring auszuweisen und nicht als Befund zu führen. Vorschlag: ausweisen; als Befund `bund_nach_liste` und die Wortlautfragen behalten.

## Klasse 4: Kleinere Unschärfen

**4.1** `Nachruecken.lean`, `rueckkehr`: § 111 Abs 1 Satz 3 sagt nicht, ab wann die „acht Tage“ laufen (Ausscheiden oder erneute Zuweisung). Die Rechnung ab dem Ausscheiden als Lesart nennen.

**4.2** `Nachruecken.lean`, `weicht`: Zwei Erklärungen am selben Tag entscheidet die Listenfolge; der Text sagt „zuletzt abgegeben“. Kenntlich machen.

**4.3** `Wahlkarte.lean`, `Briefkarte`: Abgabe im Wahllokal nur „während der Öffnungszeiten“ (§ 60 Abs 2) ist nicht genannt; `vorab := true` mit Einlangen nach dem Wahltag ist unmöglich und gibt `some false` (`brief_faelle`). Beispiel auf ein mögliches Datum ändern, Öffnungszeiten als Annahme nennen.

**4.4** `Fragen/NationalratAblauf.lean`, `frage_kandidatur_nach_haft`: Die feste Antwort „Nein“ nennt die Ausnahme des § 41 Abs 2 (Rechtsfolgen ausgeschlossen, erloschen oder nachgesehen, etwa bei Jugendstraftaten) nicht. Einen Halbsatz ergänzen.

**4.5** `Wahlvorschlag.lean`, `ausschluss_grenzen`: Die Lesart, dass Z 3 auch Taten vor dem 1. September 2023 erfasst, entscheidet das Ergebnis fest; der Kopf nennt sie, ein Satz mit der Gegenlesart fehlt (AGENTS.md, offene Lesarten).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1.1 | Nach einem Widerruf zählt nur ein Fristbeginn am Tag des Widerrufs oder danach; Gegenbeispiel ergänzt. |
| 1.2 | `Verurteilung.rechtskraft`; davor kein Ausschluss. |
| 1.3 | `mandat` meint nur Mandate aus dieser Liste; Docstring berichtigt. |
| 2.1 | `Pruefung.nichtEingebracht` ohne Beitrag. |
| 2.2 | `Erklaerung.nochKeineBestaetigung`. |
| 2.3 | `zurueckziehung` mit Eingabe `schriftlich`. |
| 2.4 | Grund des Antrags als nicht modelliert genannt. |
| 3.1 | Leere Liste gibt `none`. |
| 3.2, 4.1, 4.2 | Im Docstring ausgewiesen. |
| 3.3 | Im Maintainer-Commit nachgeholt: die noch genannten Sätze sind als ausgewiesen gekennzeichnet und aus Befunden und Modultabelle genommen (die erste Meldung dazu traf nicht zu). |
| 4.3, 4.4 | Annahme genannt, Beispiel und Antwort ergänzt. |
| 4.5 | Nicht geändert: Die Lesart ist genannt, das Beispiel `ausschluss_grenzen` mit Korruption vor dem 1. September 2023 zeigt den Unterschied. |

## Nachprüfung der Korrekturen

Ein weiterer Durchgang (KI-Modell) hat die Korrekturen zu 1.1 bis 1.3 am Text der §§ 41, 98, 102, 108 und 111 nachgelesen. 1.2 und 1.3
entsprechen dem Text. Zu 1.1 war der Tag des Widerrufs selbst ausgenommen: Ist die Strafe mit diesem Tag vollstreckt, etwa durch
angerechnete Vorhaft, wäre der Ausschluss nie zu Ende gegangen. Der Tag zählt jetzt mit, `ausschluss_grenzen` zeigt beide Seiten.
