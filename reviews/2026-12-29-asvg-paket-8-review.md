# Review ASVG Paket 8 (§§ 221 bis 240, § 607 Abs 4 und 6), Branch asvg-8, e89dc71e3

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Zahl je Klasse: K1 3 · K2 4 · K3 3 · K4 7** (dazu 4 fehlende Übersichtszeilen)

## K1 (falsches Rechtsergebnis)

**K1-1 `AustrianLawLean/ASVG/WartezeitPension236.lean`, `wartezeitErfuellt`: `nein` trotz Entfall nach § 235 Abs 3.**
Die Funktion kennt Arbeitsunfall, Berufskrankheit und Dienstbeschädigung nicht. Ein Versicherter mit zu wenigen Monaten und Invalidität nach einem Arbeitsunfall bekommt `nein`.
Norm: „Die Wartezeit entfällt für eine Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder aus dem Versicherungsfall des Todes, wenn […]“.
Vorschlag: `oder (NeutraleZeiten234.wartezeitEntfaellt …) (bisheriges Ergebnis)` rechnen, mit den drei Wertungen in `WartezeitFall`. Dazu ein Satz: 0 Monate, Unfall, versichert → `ja`.

**K1-2 ebenda: `ja` beim Knappschaftssold (und bei der Knappschaftspension Angestellter) ohne § 236 Abs 5.**
Mit 240 Monaten im Rahmen kommt `ja`, auch bei 0 Monaten bergmännischer Arbeit. `bergmaennischGenug` steht unverbunden daneben.
Norm: „Für den Knappschaftssold müssen […] wenigstens durch 120 Monate wesentlich bergmännische […] Arbeiten […] verrichtet worden sein.“
Vorschlag: einbinden, oder für diese Fälle höchstens `offen`. Praktisch selten.

**K1-3 `AustrianLawLean/Fragen/PensionZeiten.lean`, `frage_wartezeit_arbeitsunfall`: falsche Entwarnung.**
Die Frage lautet „… für die Pension?“, die Antwort beginnt mit „Nein“. Für die Alterspension entfällt nichts (das sagt das Modul selbst).
Vorschlag: „Für die Pension wegen Arbeitsunfähigkeit nein, wenn … Für die Alterspension ändert der Unfall nichts.“ Die Hinterbliebenenpension dabei nennen.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

**K2-1 `Ersatzzeiten227.lean`, `neuFestsetzung`, Zweig `zahlung = none`: `nein` aus `offen`.**
`if inFristVerschiebungOffen k ende heute = nein then ja else nein`. Fällt das Fristende auf einen freien Tag und ist `heute` der Werktag danach, ist die Verschiebung offen, die Funktion sagt aber fest `nein` (nicht neu festzusetzen). Der Zweig `some z` gibt dafür richtig `offen`.
Vorschlag: `nicht (inFristVerschiebungOffen k ende heute)`, dazu ein Satz für diesen Tag.

**K2-2 `WartezeitPension236.lean`, `bemessungsgrundlage` (auch `bemessungKindererziehung`, `gesamtbemessung`): altes Recht ohne Jahrgang.**
Für jede Person kommt ein Cent-Betrag. APG § 1 Abs 1 Z 3 und 4 regelt für ab 1955 Geborene auch das Ausmaß der Invaliditäts- und Hinterbliebenenpensionen (Abs 3: nur vor 1955 Geborene sind ausgenommen). „Für wen?“ im Kopf spricht nur von § 236.
Vorschlag: Geburtsdatum als Eingabe, ab 1955 `none`, und im Kopf und bei den Befunden (480/560, 2027: 468) sagen, dass §§ 238 bis 240 praktisch nur vor 1955 Geborene treffen.

**K2-3 `Fragen/PensionZeiten.lean`, `frage_kindererziehung_dauer`: unbedingtes „Ja“.**
Es fehlen „tatsächlich und überwiegend erzogen“, „im Inland“ (Ausland: Modell selbst `offen`) und dass je Kind und Zeitraum nur ein Elternteil zählt (§ 227a Abs 1 und 4). Auch Väter lesen hier „Ja, 48 Monate“.
Vorschlag: „Ja, für den Elternteil, der das Kind überwiegend selbst erzogen hat, bei Erziehung in Österreich: …“

**K2-4 `WartezeitPension236.lean`, `nichtUnterbrochen`: `false` aus einer nur hinreichenden Regel.**
§ 236 Abs 6 sagt, wann die Arbeit „als nicht unterbrochen“ gilt. Ohne sonstige Tätigkeit (`0, false, false`) liefert die Funktion `false` = „unterbrochen“.
Vorschlag: `Wertung` (`ja`/`offen`), oder umbenennen in „Fiktion des Abs 6 greift“.

## K3 (fehlende Prüfung)

**K3-1 Fassungsgrenzen behauptet, aber nicht gerechnet.** `VersicherungsmonatPension231.lean`, Annahmen: „§§ 231 und 232 ab 1. Jänner 2020, § 233 ab 1. Jänner 2005. Früher `offen` bzw. `none`.“ Nur `unwirksamNach230` hat `seit`; `versicherungsmonateImJahr`, `monatsart`, `gezaehlter` haben keinen Tag. Ebenso `VersicherungsfallPension223.lean`: „davor und bei einem ungültigen Datum kommt kein Ergebnis (`none`)“ gilt nur für `stichtag`, `versicherungsfall` gibt auch 1990 und den 30. 2. zurück. Vorschlag: Kopf berichtigen oder Tag als Eingabe.

**K3-2 `Beitragszeiten225.lean`, `istBeitragszeit`: kein Zeitraum.** § 225 Abs 1 gilt für Zeiten „nach dem 31. Dezember 1955“; `tag` ist nur der Prüfungstag, eine Zeit von 1950 ergibt `ja`. Vorschlag: Zeitpunkt wie in `istErsatzzeit` verlangen.

**K3-3 § 238 Abs 3 („nicht modelliert“).** Der Grund „die Aufruferin liefert die maßgeblichen Grundlagen“ trägt schwach: Der Kopf nennt nicht einmal, was auszuschließen ist (Z 5: Monate mit Lehrlingsentschädigung). Wegen K2-2 betrifft das praktisch nur vor 1955 Geborene; mindestens im Kopf die fünf Ziffern nennen.

## Zu „nicht modelliert“ (Schwerpunkt 8)

- § 226 Abs 1, 2, 4, § 228 Abs 1, § 229 Abs 1 bis 5, § 229a, § 229b, § 227 Abs 1 Z 2, 9, 11: Grund trägt (Zeiten vor 1956 bzw. 1973, für neue Pensionen praktisch ohne Bedeutung). Nichts davon muss ins Paket.
- § 225 Abs 1 Z 4 bis 7: vertretbar; Z 5/6 (Ausscheiden aus pensionsfreiem Dienst) wären später ein billiger Konstruktor.
- § 227 Abs 4 Schlussteil (wirksam mit Einlangen): rechenbar, klein; kann offen bleiben.
- § 238 Abs 3: siehe K3-3. § 240 ist gerechnet, die Auslassungen (Satz 1 und 3) sind tragfähig.

## K4 (Text)

1. `site/fristen.md`, Zeile § 68a: „Verjährte Pensionsbeiträge, die erst nach dem Stichtag bezahlt werden, auf Ihren Antrag vorgeschrieben (§ 68a)“ ist kein Satz und keine Handlung. Vorschlag: „Auf Ihren Antrag vorgeschriebene, verjährte Pensionsbeiträge zahlen, damit sie auch nach dem Stichtag zählen (§ 68a)“.
2. `site/altersgrenzen.md`, Zeilen 27 und 50: Bei der Hinterbliebenenpension zählt das Alter der verstorbenen versicherten Person, nicht das der Hinterbliebenen. So liest man es als eigenes Alter. Dasselbe in Zeile 27 („wenn der Versicherungsfall erst jetzt eintritt“).
3. `site/befunde.md`, drei neue Punkte: nennen das Land nicht („In Österreich …“). Punkt 2: Nicht die „Versicherungspflicht“ verjährt, sondern das Recht, die Beiträge festzustellen. Punkt 3: „helfen sie nur beim Tod“ lässt § 227 Abs 5 (besonderer Pensionsbeitrag mit Überweisungsbetrag) weg.
4. `frage_wartezeit_berufsunfaehigkeit`: Die Sätze zu 27 und Arbeitsunfall stehen nicht im Beweis. `ohneRahmenErfuellt` und `wartezeitEntfaellt` ergänzen.
5. `frage_zwei_wochen_monat`: keine klare Antwort zuerst und kein „Sie“. Vorschlag: „Ja, er kann. …“
6. `VersicherungsfallPension223.lean`, „Spannungen“ (RS0110084 gegen RS0115809): Die Wortlaute klingen widersprüchlich, aber die Geschäftszahlen überschneiden sich (10ObS175/01k und 10ObS28/06z tragen beide). RS0115809 ist zu „ASVG idF 55. ASVGNov § 223 Abs 2“ erfasst; 10ObS175/01k betrifft nach dem gelesenen Anfang den Wegfall eines Abkommens (Bosnien-Herzegowina). Besser: „Sonderlage bei geänderter Rechtslage, kein offener Widerspruch belegt“; die Begründung selbst habe ich nicht vollständig gelesen.
7. `Ersatzzeiten227.lean`: `@nicht-modelliert p227a/abs2/z1`, obwohl `kindschaftZaehlt .eigenesKind` es umsetzt; besser `@key`. Zur Unwiderlegbarkeit der Z 1 RS0116272 an dieser Stelle nennen („unwiderlegbare und widerlegbare Zuordnungsvermutungen“): Der Gesetzestext allein sagt das nicht.

## Fehlende Übersichtszeilen

1. Fristen: Nachkauf von Schul-/Studienzeiten **beantragen** „jederzeit bis zum Stichtag“ (§ 227 Abs 4 Satz 1). Wichtigste Lücke.
2. Fristen: Antrag auf Nachentrichtung verjährter Pensionsbeiträge „bis längstens zum Stichtag“ (§ 68a Abs 1 Satz 2), falls noch nicht vorhanden.
3. Altersgrenzen: 40. Nachkauf ab der Vollendung des 40. Lebensjahres mit Faktor (§ 227 Abs 3 Satz 3).
4. Fristen/Hinweis: Nach dem Stichtag bezahlte Beiträge für ältere Zeiträume sind für diese Pension unwirksam (§ 230 Abs 1).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `stichtag` | § 223 Abs 2 | stimmt |
| `versicherungsfall` | § 223 Abs 1 | stimmt (Gate fehlt, K3-1) |
| `istBeitragszeit` | § 225 Abs 1 | stimmt; Zeitraum fehlt (K3-2) |
| `binnenZwoelfMonaten` | § 225 Abs 1 Z 3, Abs 2 | stimmt |
| `beitragstageImMonat` | § 225 Abs 5 | stimmt |
| `schuljahrZaehlt`, `ausbildungsMonate`, `ausbildungWirksam` | § 227 Abs 1 Z 1, 2, 5 | stimmt |
| `nachkaufBeitragJeMonat`, `nachkaufMoeglich`, `teilbetraegeZulaessig` | § 227 Abs 3, 4 | stimmt |
| `neuFestsetzung` | § 227 Abs 4 | K2-1 |
| `istErsatzzeit`, `auslandsdienstMonate` | § 227 Abs 1 Z 3 bis 10 | stimmt |
| `kindschaftZaehlt`, `erziehungsMonate`, `istErziehungsErsatzzeit` | § 227a Abs 1 bis 3 | stimmt |
| `vermutung`, `angerechnetFuer` | § 227a Abs 4 bis 6 | stimmt (mit RS0116272) |
| `unwirksamNach230`, `ausnahmeGreift` | § 230 | stimmt |
| `monatQualifiziert`, `monatsSchritt`, `versicherungsmonateImJahr`, `zaehlungImKalendermonat` | § 231 | stimmt |
| `ersterErziehungsmonat` | § 231 Z 3 | stimmt (Monatserster richtig offen) |
| `monatsart`, `gezaehlter`, `wirksamDurchFreiwillige` | §§ 232, 233 | stimmt |
| `neutralNachFall`, `anspruchNeutralisiert`, `neutral`, `neutralerMonat` | § 234 | stimmt |
| `monateFuerWartezeit`, `wartezeitEntfaellt` | § 235 | stimmt |
| `mindestmonate`, `rahmenmonate`, `ohneRahmenErfuellt`, `erziehungsBeitragsmonate` | § 236 Abs 1 bis 4a | stimmt |
| `wartezeitErfuellt` | § 236 mit §§ 235 Abs 3, 236 Abs 5 | K1-1, K1-2; Jahrgang 1955 richtig `offen` |
| `bergmaennischGenug` / `nichtUnterbrochen` | § 236 Abs 5 / 6 | stimmt / K2-4 |
| `hoechstzahlGrundlagen`, `zahlNachAbzug`, `bemessungsgrundlage` | § 238, § 607 Abs 4 | Rechnung stimmt; K2-2 |
| `bemessungKindererziehung`, `bemessungImMonat`, `gesamtbemessung` | § 239, § 607 Abs 6, § 240 | stimmt |

Die Fragen geben ab 1955 Geborenen keine Alterspensions-Wartezeit nach altem Recht.

## Werkzeuge

`stellen.py --streng` (sechs Module): 0 Fehler, 0 Warnungen. `hinweise.py`: 0. `zitate.py --offline`: OK, aber 12 Dokumente ohne Text im Zwischenspeicher (nicht geprüft). `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: kein Treffer zu diesen Modulen in der Ausgabe.

## Nicht geprüft

- Vorprüfung: Das Werkzeug nimmt keine fremden Pfade, weggelassen.
- Kein Build, keine Mutation, kein Gate. Gesamtes `stellen.py` ohne Modulangabe nicht für diesen Stand ausgewertet.
- Zitate im Modulkopf nicht zeichenweise gegen RIS verglichen; NOR-Nummern und Links nicht geprüft.
- Rechtsprechung nur stichprobenweise (RS0110084, RS0115809, RS0110724, RS0116272: Wortlaut und Gericht passen); die übrigen nicht.
- `verify/`-Tests nicht gelaufen; `stand/`-Datei und `site/module.md`, `build.py` nicht gelesen.
- Künftige Fassungen ab 2027 nicht abgefragt.
