# AußStrG Paket 8: Beurkundungen (§§ 186 bis 191) und Übergangsrecht (§§ 199 bis 208, Artikel)

## Umfang

| Datei | Inhalt |
| --- | --- |
| `AussStrG/Beurkundungen.lean` (neu) | §§ 186 bis 191, 206, 207b, 207l |
| `AussStrG/Uebergangsrecht.lean` (neu) | §§ 200, 201, 207, Art 12 § 1, Art 16 (BGBl I 52/2009), Art 18 §§ 3 und 4 |
| `AussStrG/Geltung.lean` (ergänzt) | Geltungsbeginn je Absatz für §§ 187 bis 191, Ausgang `nichtInGeltung` (§ 191 von 2009 bis 2015, §§ 192 bis 198 seit 2009); Textstellen im Dateikopf |
| `Fragen/Beglaubigung.lean` (neu) | zwei Fragen (Beglaubigung beim Gericht; Gültigkeit des Vertrags) |

## Lesarten

* **1. Jänner 2010:** § 207b setzt in Kraft „mit 1. Jänner 2010“ und wendet an auf Beglaubigungen „nach dem 1. Jänner 2010“. Der Tag selbst ist ‚offen‘ (`beurkundungsRecht` = `none`).
* **1. Jänner 2005 (§ 206):** zählt schon, weil das Gesetz mit Beginn dieses Tages gilt.
* **Rechtliches Interesse (§ 186 Abs 1):** nicht im Wortlaut, vom OGH verlangt (6 Ob 30/08t). Ohne festgestelltes Interesse ‚offen‘.
* **Geburtsdatum (§ 188 Abs 1 Z 1, „gegebenenfalls“):** nur nötig, wenn der Tag der Geburt in den Vermerk kommt.
* **Papier zu Papier vor 2010:** die frühere Fassung verlangt weder Anfertigung bei Gericht noch genaue Prüfung.
* **Art 18 § 4:** Stichtag 1. Jänner 2010 ist Annahme; der Artikel nennt das Inkrafttreten nicht.
* **Art 12 § 1 Abs 2 Satz 2 mit § 207 Satz 2:** für vor 2009 eingelangte Anträge gilt das Recht vom 31. Dezember 2008, für vor 2005 anhängige Verfahren das davor.

## Übergangsbestimmungen

| Bestimmung | Funktion | Tag davor | Tag danach |
| --- | --- | --- | --- |
| § 199 Abs 1 | `Geltung.stand` (bestand) | 31.12.2004 | 1.1.2005 |
| § 199 Abs 2 | nicht gerechnet, Vermerk in `Geltung`: Sachwalterrecht vor dem 1.7.2018 | | |
| § 200 Abs 1 | `Uebergangsrecht.aufgehoben200` | | |
| § 200 Abs 2 | `altesRechtWeiter` | 31.12.2004: weiter, wenn angeordnet | 1.1.2005: nein |
| § 201 | `verweisZiel201` | | |
| § 202, § 203 | `Geltung.aufAlteStreitsacheAnwendbar`, `Geltung.stand` (bestand) | | |
| § 204 (Abs 7 und 8: Paket 5) | `Geltung` (bestand) | | |
| § 205 | Paket 6 | | |
| § 206 | `beurkundungsRecht` | 31.12.2004: altes Recht | 1.1.2005: Gesetz |
| § 207 | `feilbietungsrecht` | 31.12.2004: bisherige | 1.1.2005: §§ 191 bis 198 |
| Art 12 § 1 Abs 2 Satz 2 | `feilbietungsrecht` | 31.12.2008: §§ 191 bis 198 | 1.1.2009: aufgehoben |
| Art 12 § 1 Abs 1, Abs 2 Satz 1 | `inKraft2008`, `auftragNeu2008` | Auftrag 31.12.2008: alt | 1.1.2009: neu |
| § 207b | `beurkundungsRecht` | 31.12.2009: frühere Fassung | 2.1.2010: heutige (1.1.2010: offen) |
| § 207l | `beurkundungsRecht` (§ 188 Abs 2), `schriftform188` | 30.6.2016 | 1.7.2016 |
| §§ 207a, 207c bis 207i, 207n | `Geltung` (bestand) | | |
| § 207j, § 207m, §§ 207o bis 207t | `Geltung` (Paket 5) | | |
| § 207g zu § 154, § 207k Abs 2 und 3 für §§ 143 bis 160a, § 207s zu § 146 Abs 4 | Paket 6 | | |
| § 207k Abs 3 für § 191 | `einwand191` (Todestag) | 16.8.2015: nicht geregelt | 17.8.2015: besteht |
| § 208 | nicht modelliert (Vollziehung) | | |
| Art 16 Abs 1 Satz 1 (52/2009) | `inKraft2009Nr52` | | 1.7.2009 |
| Art 16 Abs 4 (§§ 62, 63) | `neu62Und63` | 30.6.2009: alt | 1.7.2009: neu |
| Art 16 Abs 5 (§§ 101, 162) | `neu101Und162` | 30.6.2009: alt | 1.7.2009: neu |
| Art 18 § 3 (§ 95) | `neu2009Nr75` | 31.12.2009: alt | 1.1.2010: neu |
| Art 18 § 4 (Ehepakte) | `ehepaktAltesRecht` | 31.12.2009: alt | 1.1.2010: neu |
| Art 5, Art 10 § 2, Art 18 § 1 | nicht modelliert (sprachliche Gleichbehandlung) | | |
| Art 16 (111/2007), Art 25 | nicht modelliert (Umsetzungs- und Notifikationshinweise) | | |

## Funktion, Stelle, tragende Worte

| Funktion | Stelle | Worte |
| --- | --- | --- |
| `bestaetigung186` | § 186 Abs 1 | „Auf Antrag“, „den Parteien“, „aktenmäßig bei Gericht bekannte Tatsachen“ (dazu OGH, § 172) |
| `zeugnis186` | § 186 Abs 2 | „in Geltung stehen oder gestanden sind“, „zur Verfolgung oder Verteidigung ihrer Rechte im Ausland bedürfen“ |
| `abschrift187` | § 187 Abs 1 | „Auf Antrag“, „eindeutig lesbaren“, „bei Gericht angefertigten oder genau geprüften“, „nach Maßgabe der technischen und personellen Möglichkeiten“ |
| `fehlt187` | § 187 Abs 2, 3 | „jedenfalls anzuführen“, „nicht ohnehin eindeutig“, „gegebenenfalls“ |
| `archivEinstellen` | § 187 Abs 4, § 188 Abs 1 | „mit Zustimmung der Partei“ |
| `einsicht` | § 187 Abs 4, § 188 Abs 5 | „dem Antragsteller und den von ihm ermächtigten Personen“ |
| `unterschrift188` | § 188 Abs 1 | „Auf Antrag“, „Z 1 … und“, „im Falle der Verwendung einer elektronischen Signatur“, „setzt oder ausdrücklich anerkennt“, „nach Maßgabe“ |
| `anbringung188` | § 188 Abs 1 Schlussteil | „entsprechend dem Antrag entweder … oder“, „Signatur der Justiz“ |
| `aufbewahrung188` | § 188 Abs 1 Schlussteil | „Falls der Antragsteller nicht anderes bestimmt“, „mindestens zehn Jahre“ |
| `schriftform188` | § 188 Abs 2 | „nach den Bestimmungen dieses Hauptstückes beglaubigten elektronischen Signaturen“, „Schriftlichkeit im Sinne des § 886 ABGB“ |
| `protokoll188` | § 188 Abs 3, Abs 4 Satz 4 | „Das Protokoll kann sich auf einen Hinweis … beschränken“, „Ausweis mit Ausstellungsdatum und ausstellender Behörde“, „Gegenstand der Urkunde“, „zu unterschreiben“, „zweier Zeugen, von denen einer den Namen … beisetzt“ |
| `nurHinweis188` | § 188 Abs 4 Satz 4 | „wenn auch der Identitätsnachweis … in elektronischer Form … aufbewahrt werden kann“ |
| `fehlt188` | § 188 Abs 4 | „Vor- und Familiennamen sowie die Anschrift“, „Auf Verlangen …, in Grundbuchssachen auch von Amts wegen“, „auf besonderen Wunsch auch der Ort“, „hinzuweisen“ |
| `vermerkBestaetigt` | § 188 Abs 1, OGH 7 Ob 91/06t | „die Echtheit“ |
| `stelle189`, `ueberbeglaubigung189` | § 189 Satz 1 | „Auf Antrag“, „Präsident des Landesgerichts“, „öffentliche Urkunden, die Gerichte oder Notare seines Sprengels ausgestellt haben“ |
| `siegelBestaetigen189` | § 189 Satz 1 | „gegebenenfalls des Siegels“ |
| `signaturUeberbeglaubigung189` | § 189 Satz 2 | „elektronischen Signatur der Justiz“ |
| `gerichtsurkundeSignieren188` | § 188 Abs 7 | „Von den Gerichten ausgestellte öffentliche Urkunden, die den Namen des gerichtlichen Entscheidungsorgans enthalten“ |
| `uebersetzer190` | § 190 Abs 1, 2 | „allgemein beeideten und gerichtlich zertifizierten“, „nicht beigezogen werden“, „befähigte Person“, „zu beeiden“ |
| `beifuegungen190` | § 190 Abs 1 | „Datum der Übersetzung, der Unterschrift und des Siegels“ |
| `einwand191` | § 191, § 207k Abs 3 | „Einwände gegen die Authentizität“, „Art. 59 Abs. 2 EuErbVO“, „an oder nach diesem Tag gestorben“ |
| `aufgehoben200`, `altesRechtWeiter` | § 200 | „soweit dies im Folgenden angeordnet ist“ |
| `verweisZiel201` | § 201 | „in bundesgesetzlichen Vorschriften“, „Erste Hauptstück … einschließlich der Übergangsvorschriften“ |
| `feilbietungsrecht` | § 207, Art 12 § 1 Abs 2 | „nach dem 31. Dezember 2004 bei Gericht eingelangt“, „vor dem 1. Jänner 2009 bei Gericht eingelangt“ |
| `inKraft2008`, `auftragNeu2008`, `unberuehrt2008` | Art 12 § 1 | „Soweit im Folgenden nichts anderes angeordnet ist“, „nach dem 31. Dezember 2008 erteilt“, „Gerichte oder Gebietskörperschaften sowie in Sondergesetzen“ |
| `inKraft2009Nr52`, `neu62Und63`, `neu101Und162` | Art 16 (52/2009) | „Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15“, „Entscheidung der zweiten Instanz nach dem 30. Juni 2009“, „Klage oder … Antrag nach dem 30. Juni 2009“ |
| `neu2009Nr75`, `ehepaktAltesRecht` | Art 18 §§ 3, 4 | „nach dem 31. Dezember 2009“, „vor dem Inkrafttreten … geschlossene Ehepakte“ |

## Schnittstellen

* Paket 6: § 205, § 207k Abs 2 und 3 für §§ 143 bis 160a, § 207g zu § 154, § 207s zu § 146 Abs 4. § 207k Abs 3 für § 191 rechnet dieses Paket.
* Paket 7: § 172 (Amtsbestätigung zur Vertretung der Verlassenschaft); `bestaetigung186` liefert dafür `gerichtskommissaer`.
* Paket 5: nichts importiert; `Geltung`-Funktionen zu §§ 204 Abs 7/8, 207m, 207j, 207o bis 207t und der Vermerk zu § 199 Abs 2 unverändert.
* Beim Zusammenführen: In `Geltung.fassungAb` stehen neue Zweige für §§ 187 bis 198; `Geltung.Stand` hat den Konstruktor `nichtInGeltung`, jedes `match` darüber braucht den Zweig.
* `Grundlagen.Datum.toTag` wird nicht verwendet.

## Geänderte veröffentlichte Ergebnisse

Vorher gab `Geltung.fassungAb` für diese Stellen den 1.1.2005; betroffen sind damit `Geltung.stand`, `standAb`, `nurAb`, `nurGeltend`.

| Modul, Norm | vorher | nachher | Vorschrift |
| --- | --- | --- | --- |
| `Geltung.stand` § 187, 1.1.2005 bis 31.12.2009 | heutige Fassung | frühere Fassung | § 207b |
| `Geltung.stand` § 188 (außer Abs 2), 1.1.2005 bis 31.12.2009 | heutige Fassung | frühere Fassung | § 207b |
| `Geltung.stand` § 188 Abs 2, 1.1.2005 bis 30.6.2016 | heutige Fassung | frühere Fassung | § 207l |
| `Geltung.stand` § 189, 1.1.2005 bis 31.12.2009 | heutige Fassung | frühere Fassung | § 207b |
| `Geltung.stand` § 190 Abs 1, 1.1.2005 bis 31.12.2009 | heutige Fassung | frühere Fassung | § 207b |
| `Geltung.stand` § 191, 1.1.2005 bis 31.12.2008 | heutige Fassung | frühere Fassung (freiwillige Feilbietung) | BGBl I 87/2015 |
| `Geltung.stand` § 191, 1.1.2009 bis 16.8.2015 | heutige Fassung | nicht in Geltung | BGBl I 68/2008 |
| `Geltung.stand` §§ 192 bis 198, 1.1.2005 bis 31.12.2008 | heutige Fassung | frühere Fassung | BGBl I 68/2008 |
| `Geltung.stand` §§ 192 bis 198, seit 1.1.2009 | heutige Fassung | nicht in Geltung | BGBl I 68/2008 |

`Rekurs`, `RekursAusspruch` und `Revisionsrekurs` haben je einen Zweig für `nichtInGeltung` bekommen (von ihren Paragrafen nie erreicht); kein Ergebnis dort ändert sich. Alle 95 direkten und indirekten Importeure von `Geltung` bauen mit `--wfail`.

## Nicht modelliert

Siehe die Abschnitte „Nicht modelliert“ der beiden Module (§ 187 Abs 4 Satz 3 und Abs 5, § 188 Abs 5 Satz 2, Abs 6, Abs 8, § 189 Satz 3, § 190 Abs 1 Satz 2, § 208, Gleichbehandlungs-, Umsetzungs- und Notifikationsartikel, RIS-Anmerkungen).

## Mutation

`tools/mutiere.py -j 1` über beide neuen Module.

| Modul | Mutanten | gültig | getötet | überlebt |
| --- | --- | --- | --- | --- |
| `Beurkundungen` | 312 | 274 | 226 | 48 |
| `Uebergangsrecht` | 85 | 82 | 82 | 0 |

Kein Satz ohne brechenden Mutanten, keine Definition ohne Killer; `unberuehrt2008` hat keinen gültigen Mutanten. Die 48 Überlebenden sind nach Durchsicht gleichwertig:

* 41 ändern in `beurkundungsRecht` oder `fassungAb` nur Paragraf oder Absatz auf eine Stelle, die in der betroffenen Funktion dasselbe Ergebnis gibt (gleicher Geltungsbeginn; bei `schriftform188` geben beide Fassungen ab 2010 dieselbe Wirkung).
* 6 ändern bei `bestaetigung186` und `zeugnis186` die Stelle auf eine mit Geltungsbeginn 1. Jänner 2005.
* 1 verschiebt bei `schriftform188` den 1. auf den 2. Jänner 2010; der 1. Jänner 2010 erreicht diesen Zweig nicht.

Der erste Lauf hatte Lücken (Zwischenzeit 2010 bis 2016, Protokoll vor 2010, § 186 im Jahr 2007, Listen in § 200 Abs 1 und Art 16 Abs 1); dafür sind `ausstr_beurkundung_zwischenzeit` und `ausstr_listen_vollstaendig` hinzugekommen. Nach der letzten Ergänzung wurden nur `bestaetigung186` und `zeugnis186` neu mutiert (36 gültig, 6 überlebt); die Zahl 48 ist daraus und aus dem zweiten vollen Lauf berechnet.

Nach den Korrekturen aus dem Review wurden die geänderten Definitionen neu mutiert (die Zahlen oben sind für diese überholt):

| Modul, Definitionen | Mutanten | gültig | getötet | überlebt |
| --- | --- | --- | --- | --- |
| `Geltung`: `stand`, `istAufgehoben`, `niemals`, `aufhebungFeilbietung` | 53 | 53 | 47 | 6 |
| `Beurkundungen`: die elf im Review-Bericht genannten | 178 | 138 | 99 | 39 |

## Prüfungen

`check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py` (2 alte Warnungen, keine neue Voreinstellung), `tools/stellen.py --streng`, `tools/hinweise.py --nur-fehler` (0 Fehler), `tools/zitate.py`, Namenskontrolle: ohne Fehler, mit einer Ausnahme: `zitate_gate.py` meldet beim letzten Lauf zwei Zitate in `FinStrG/Tatbestand.lean` (Zeilen 96 und 117). Diese Datei ändert Paket 8 nicht; frühere Läufe derselben Prüfung waren grün, seither sind drei Dateien weniger „offline übersprungen“ (vermutlich neue Texte im RIS-Zwischenspeicher). Kein Gate, kein Vollbau.

## Nicht geprüft

* Rechtsprechung zu den Artikeln der Novellen wurde nicht abgefragt.
* VwGH nur zu § 188.
* Die Verordnung nach § 188 Abs 8 und die GOG-Verweise wurden nicht gelesen bzw. nicht modelliert.
* Gesamt-Build, Link-Check über `AustrianLawLean` und Webseitenbau.

## Gate

Gate am 23. 12. 2026 auf Stand 4fd60a39: alle Prüfungen grün, auch die Negativkontrollen (sie liefen, weil zwei Tests nachgezogen wurden).
