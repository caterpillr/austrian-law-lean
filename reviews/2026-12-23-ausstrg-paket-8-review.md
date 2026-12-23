# Review: AußStrG Paket 8 (§§ 186 bis 191 und Übergangsrecht), Stand `git diff 50643a8d HEAD`

## Befunde

1. **Klasse 1, § 188 Abs 4 Satz 4** (`p188/abs4/satz4`, `AussStrG/Beurkundungen.lean`, `protokoll188`): Die Funktion meldet fehlenden Ausweis und Gegenstand auch dann als Mangel, wenn sich das Protokoll auf den Archivhinweis beschränken darf („Das Protokoll kann sich auf einen Hinweis über die Aufnahme in das Beglaubigungsarchiv beschränken“). `nurHinweis188` steht unverbunden daneben, obwohl sein Doc-Text ‚sonst gilt Abs 3 voll‘ sagt. Richtig: `protokoll188` nimmt Archivaufnahme und elektronischen Identitätsnachweis als Eingaben und meldet dann diese Mängel nicht (zur Unterschrift schweigt der Satz: höchstens offen).
2. **Klasse 1, § 191** (`AussStrG/Geltung.lean`, `fassungAb`, Zweig `191`): `stand 191 1` sagt für 1. 1. 2009 bis 16. 8. 2015 `fruehereFassung`, laut Doc ‚Das AußStrG gilt, der Absatz aber in einem früheren Wortlaut‘. In dieser Zeit gab es keinen § 191 (aufgehoben durch BGBl I 68/2008, `NOR40046819` endet am 31. 12. 2008); 2005 bis 2008 stand dort eine andere Materie (freiwillige Feilbietung). Richtig: ein eigener Ausgang ‚nicht in Geltung‘ (neuer Konstruktor oder eigene Funktion mit `Option`), mindestens ein Satz im Doc und in `CORRECTIONS.md`. Dasselbe Muster besteht schon vorher für §§ 192 bis 198 (`geltendeFassung` trotz Aufhebung).
3. **Klasse 1, § 207b** (`p188/abs4/satz4`, `p188/abs7`; `nurHinweis188`, `gerichtsurkundeSignieren188`): Beide antworten am 1. 1. 2010 mit `besteht` (über `nurAb (fassungAb …)`), während `beurkundungsRecht`, laut Modulkopf die eine entscheidende Funktion, diesen Tag offen lässt und `fehlt188` am selben Tag `some none` gibt. Richtig: beide über `beurkundungsRecht` führen.
4. **Klasse 2, § 191 mit § 207k Abs 3** (`einwand191`): Der Todesfall ist eine `Wertung` des Anwenders, obwohl § 207k Abs 3 ein reiner Datumsvergleich ist („wenn der Verstorbene an oder nach diesem Tag gestorben ist“). Die Funktion reicht bei einem Einwand nur ihre Eingabe weiter. In `ausstr-6` wird § 207k Abs 3 für §§ 143 bis 160a gerechnet, für § 191 nirgends. Richtig: Todestag als `Datum`, Vergleich mit dem 17. 8. 2015, `@key 20003047/p207k/abs3`; der Kommentar ‚Paket 6‘ entfällt.
5. **Klasse 2, § 189 und § 188 Abs 7** (`stelle189`, `siegelBestaetigen189`, `signaturUeberbeglaubigung189`): `none` heißt zugleich ‚altes Recht‘, ‚noch nicht in Geltung‘ und ‚offen‘ (1. 1. 2010). Die übrigen Funktionen des Moduls trennen das (`some .offen`, `some none`). Richtig: den offenen Tag als offen ausgeben.
6. **Klasse 2, § 188 Abs 4 Satz 2** (`fehlt188`): Wird der Geburtsort gewünscht, ohne dass der Tag verlangt ist, meldet die Funktion ‚nichts fehlt‘, obwohl der Modulkopf selbst sagt, Abs 4 sage dazu nichts. Richtig: offen.
7. **Klasse 3, § 191** (`fassungAb` 191): Kein Satz hält die Grenze 16./17. 8. 2015 fest; `einwand191` benutzt `stand` nicht, der Zweig hat keinen Aufrufer und keinen Test. Auch `p207k/abs3` ist hier an keiner Stelle gedeckt. Richtig: Grenztagssatz (mit Befund 2 und 4).
8. **Klasse 4, § 199 Abs 2** (`AussStrG/Geltung.lean`, Zeile `@nicht-modelliert p199/abs2`): Der Vermerk sagt ‚Inkrafttreten der Verlassenschaftsbestimmungen 2007 (Paket 8)‘. Abs 2 betrifft §§ 122 bis 127 und § 130 (Sachwalterschaft), und Paket 8 ist dieses Paket; die Tabelle im Paketbericht nennt Paket 5 bzw. 6. Der 1. 7. 2007 wird nirgends gerechnet. Richtig: Vermerk berichtigen (spätere Neufassung 2018). Ebenso veraltet: `p207k/abs3 … späteres Paket`.
9. **Klasse 4, `CORRECTIONS.md`**: Paket 8 ändert veröffentlichte Ergebnisse von `Geltung.stand` (§§ 187 bis 191), ohne Zeile. Vorschlag: ‚`AussStrG/Geltung.lean` (`stand`, §§ 187, 188, 189, 190 Abs 1, 191 AußStrG) | Für Tage ab 2005 vor dem Beginn des heutigen Wortlauts: geltende Fassung. | `fruehereFassung`: §§ 187 bis 189 und § 190 Abs 1 bis 31. 12. 2009, § 188 Abs 2 bis 30. 6. 2016, § 191 bis 16. 8. 2015. | §§ 207b, 207k Abs 3, 207l AußStrG‘ (Wortlaut zu § 191 nach Befund 2 anpassen).
10. **Klasse 4, Art 18 §§ 3, 4** (`AussStrG/Uebergangsrecht.lean`, Kopf und `ehepaktAltesRecht`): Rechtsprechung nicht abgefragt, zwei einschlägige Entscheidungen fehlen. OGH 1 Ob 144/12a: »Diese Regelung betrifft lediglich Ehepakte im Sinn der §§ 1217 ff ABGB und ist daher auf die Neuregelung des § 97 EheG nicht anzuwenden«. OGH 8 Ob 88/24k (Morgengabe) wendet Art 18 § 4 an und nennt »das ABGB in seiner bis 31. 12. 2009 geltenden Fassung«. Richtig: beide aufnehmen; der Doc-Text von `ehepaktAltesRecht` soll Ehepakte nach §§ 1217 ff ABGB nennen.
11. **Klasse 4, § 188 Abs 4** (`Fragen/Beglaubigung.lean`, erste Frage): ‚Für das Grundbuch kommt dein Geburtsdatum in den Vermerk‘ gilt nach § 31 Abs 1 GBG für die Parteien; OGH 5 Ob 14/08g verlangt es für einen Parteienvertreter nicht. Richtig: ‚wenn du selbst Vertragspartei bist‘.
12. **Klasse 4** (`fehlt187`, `einsicht`, `anbringung188`): ohne Tag, antworten also auch für die Zeit vor 2010 bzw. 2005, in der es Archiv, elektronischen Vermerk und Signaturen als Angabe nicht gab. Richtig: im Doc sagen ‚heutige Fassung‘ oder Tag aufnehmen.

## Zusatzfragen

1. **Übergangsrecht.** Keine Bestimmung des Pakets benutzt die Formel ‚anhängig sind oder anhängig werden‘; sie steht in § 207m Abs 1 (Bestand, Paket 4/5, nicht Gegenstand). §§ 187 bis 191 gegen die einzeln gelesenen Vorfassungen `NOR40046815` bis `NOR40046819` und `NOR40072368`: die Zweige für 187, 188, 189, 190 Abs 1 stimmen; § 191 siehe Befund 2. `Geltung.stand` müsste dort 2009 bis 2015 ‚nicht in Geltung‘ sagen.

| Bestimmung | Ereignis | Stichtag, Grenztage | gerechnet in | Urteil |
| --- | --- | --- | --- | --- |
| § 199 Abs 1 | Verfahrenstag | 31. 12. 2004 / 1. 1. 2005 | `stand` | stimmt |
| § 199 Abs 2 | anhängige Verfahren | 1. 7. 2007 | nirgends | Befund 8 |
| § 200 | Anhängigwerden | 31. 12. 2004 / 1. 1. 2005 | `altesRechtWeiter` | stimmt |
| § 201 | Verweis | ohne | `verweisZiel201` | stimmt |
| § 202 | streitig anhängig vor 2005 | 1. 1. 2005 | `aufAlteStreitsacheAnwendbar` | Bestand |
| § 203, § 204 | je Absatz | Bestand | `Geltung` | nicht Gegenstand |
| § 205 | erstmals anhängig | nach 31. 12. 2004 | `ausstr-6`, `anwendbar205` | vorhanden |
| § 206 | Beurkundung | 31. 12. 2004 / 1. 1. 2005 | `beurkundungsRecht` | stimmt (Lesart offengelegt) |
| § 207 | Antragseingang | 31. 12. 2004 / 1. 1. 2005 | `feilbietungsrecht` | stimmt |
| § 207b | Beglaubigung | 31. 12. 2009 alt, 1. 1. 2010 offen, 2. 1. 2010 neu | `beurkundungsRecht` | stimmt, Befund 3 |
| § 207k Abs 3 (§ 191) | Todestag | 16./17. 8. 2015 | nur `fassungAb` | Befunde 4, 7 |
| § 207l | Inkrafttreten | 30. 6. / 1. 7. 2016 | `beurkundungsRecht` | stimmt |
| Art 12 § 1 Abs 2 | Auftrag, Antragseingang | 31. 12. 2008 / 1. 1. 2009 | `auftragNeu2008`, `feilbietungsrecht` | stimmt |
| Art 16 Abs 1, 4, 5 | Entscheidung zweiter Instanz, Antrag | 30. 6. / 1. 7. 2009 | `inKraft2009Nr52`, `neu62Und63`, `neu101Und162` | stimmt |
| Art 18 § 3 | Antrag | 31. 12. 2009 / 1. 1. 2010 | `neu2009Nr75` | stimmt |
| Art 18 § 4 | Abschluss des Ehepakts | 31. 12. 2009 / 1. 1. 2010 | `ehepaktAltesRecht` | stimmt, Befund 10 |

2. **Abdeckung.** Abgleich der 267 Dokumente der Paketliste mit allen Schlüsseln und Vermerken auf `ausstr-8`, `ausstr-6`, `ausstr-7` und `main`: nur § 0 (Inhaltsverzeichnis) ohne Eintrag. Das ist ein Abgleich je Paragraf, nicht je Satz; `stellen.py` lief je Satz nur über die drei Module des Pakets. Ohne Rechnung bleibt § 199 Abs 2. ‚Paket 6‘: § 205 (`anwendbar205`), § 207k Abs 2 und 3 für §§ 143 bis 160a, § 207s zu § 146 Abs 4 (`fassungAb 146 4`) sind in `ausstr-6` vorhanden. § 207g zu § 154 ist dort nur als Schlüssel an `fassungAb` geführt; der Zweig 154 Abs 1 steht auf 17. 8. 2015, der 1. 8. 2010 wird nicht gerechnet. § 207k Abs 3 für § 191 fehlt (Befund 4). Beim Zusammenführen widersprechen sich die Listen ‚Übergangsbestimmungen … (Paket 8)‘ in `Geltung` der Zweige 6 und 7.
3. **§§ 186 bis 191 und Umfeld.** Zuständigkeit: Gericht bzw. Präsident des Landesgerichts (§ 189), BMJ (§ 186 Abs 2), Dolmetsch (§ 190). Identität: § 55 NO, wie in `NO.Beurkundung`. Die Abweichung zu § 79 Abs 1 Z 2 NO (Erklärung beim Notar) ist richtig und ausgewiesen. § 31 Abs 1 GBG ist gleich beantwortet (Einschränkung Befund 11). Eine zweite, abweichende Antwort zu § 188 wurde im Projekt nicht gefunden (Suche nach ‚188 AußStrG‘). Ein Befangenheitsverbot, Sprachen oder eine Gesamtsumme enthalten §§ 186 bis 191 nicht; GKTG wurde nicht gegengelesen.
4. **Art 18 § 4, 1. 1. 2010:** richtig. Der Artikeltext nennt den Tag nicht; das RIS-Dokument `NOR40109592` führt als Inkrafttreten den 1. 1. 2010, OGH 8 Ob 88/24k nennt die bis 31. 12. 2009 geltende Fassung. Die ‚Annahme‘ kann darauf gestützt werden.
5. **Ergebnistypen.** Befunde 3 bis 6. `bestaetigung186` ohne rechtliches Interesse ‚offen‘: vertretbar, als Spannung ausgewiesen. `nurHinweis188` `ausgeschlossen`: vertretbar (Ausnahme von der Pflicht nach Abs 3). Kein `toTag`, keine toten Parameter gefunden außer der Durchreichung in `einwand191`; `aufgehoben200` ist eine reine Liste ohne Tatbestand (bei einer Aufhebung sachgerecht).
6. **Marken.** An jeder `@key`-Stelle steht Code, der die Stelle betrifft; schwach sind `p188/abs3/*` (ohne Abs 4 Satz 4, Befund 1) und `p191/t1` (Durchreichung). `@nicht-modelliert`: tragen; bei `p189/t1/satz3` ist ‚sinngemäß‘ eine offene Verweisung, die Begründung ist vertretbar. Falsch ist nur der alte Vermerk `p199/abs2` (Befund 8).
7. **Rechtsprechung** siehe unten.
8. **Fragen.** Beide kurz, verständlich und vom Modell gedeckt; OGH 6 Ob 92/19a und 6 Ob 232/24x stützen die Gleichwertigkeit von Gericht und Notar. Kosten und welches Gericht werden nicht behauptet und nicht genannt. Einschränkung Befund 11.
9. **`Geltung.stand`:** Zeile für `CORRECTIONS.md` in Befund 9. Außerhalb von `Beurkundungen` wurde kein Aufrufer für §§ 187 bis 191 gefunden.
10. **Werkzeuge** siehe unten.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `beurkundungsRecht` | §§ 206, 207b, 207l | stimmt |
| `bestaetigung186` | § 186 Abs 1 | stimmt; Zusatzmerkmale (Qualifikation, Interesse) aus Rechtsprechung, ausgewiesen |
| `zeugnis186` | § 186 Abs 2 | stimmt |
| `abschrift187` | § 187 Abs 1 | stimmt (alt und neu) |
| `fehlt187` | § 187 Abs 2, 3 | stimmt für die heutige Fassung; ohne Tag (12) |
| `archivEinstellen` | § 187 Abs 4, § 188 Abs 1 | stimmt |
| `einsicht` | § 187 Abs 4, § 188 Abs 5 | stimmt; ohne Tag (12) |
| `maengel188`, `unterschrift188` | § 188 Abs 1 | stimmt |
| `anbringung188` | § 188 Abs 1 Schlussteil | stimmt; ohne Tag (12) |
| `aufbewahrung188` | § 188 Abs 1 Schlussteil Satz 4 | stimmt |
| `schriftform188` | § 188 Abs 2 | stimmt |
| `protokoll188` | § 188 Abs 3, Abs 4 Satz 4 | Abweichung (1) |
| `nurHinweis188` | § 188 Abs 4 Satz 4 | 1. 1. 2010 abweichend (3) |
| `fehlt188` | § 188 Abs 4 Satz 1 bis 3 | Abweichung Geburtsort (6) |
| `vermerkBestaetigt` | § 188 Abs 1, OGH 7 Ob 91/06t | stimmt |
| `stelle189`, `siegelBestaetigen189`, `signaturUeberbeglaubigung189` | § 189 | Inhalt stimmt; `none` mehrdeutig (5) |
| `ueberbeglaubigung189` | § 189 Satz 1 | stimmt |
| `gerichtsurkundeSignieren188` | § 188 Abs 7 | 1. 1. 2010 abweichend (3) |
| `uebersetzer190` | § 190 Abs 1, 2 | stimmt |
| `beifuegungen190` | § 190 Abs 1 | stimmt (Siegel beim Beeideten offen, ausgewiesen) |
| `einwand191` | § 191 | Durchreichung (4) |
| `aufgehoben200`, `altesRechtWeiter` | § 200 | stimmt |
| `verweisZiel201` | § 201 | stimmt |
| `feilbietungsrecht` | § 207, Art 12 § 1 Abs 2 | stimmt |
| `inKraft2008`, `auftragNeu2008`, `unberuehrt2008` | Art 12 § 1 | stimmt |
| `inKraft2009Nr52`, `neu62Und63`, `neu101Und162` | Art 16 (52/2009) | stimmt |
| `neu2009Nr75`, `ehepaktAltesRecht` | Art 18 §§ 3, 4 | stimmt (10) |

## Werkzeuge

* `stellen.py --streng` (beide neuen Module und `Geltung`): 88/88 Absätze, 160/160 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 0 Hinweise; 9 Rechtssatz-Zitate geprüft, 4 nicht prüfbar.
* `zitate_gate.py`: nur die zwei bekannten Meldungen zu `FinStrG/Tatbestand.lean`.
* `kernlogik.py`: 0 harte Verstöße, 2 Warnungen (andere Gesetze).
* `doppelte-saetze.py`: läuft ohne Ausgabe durch (keine Treffer).
* Mutation: nicht gelaufen (Auftrag). Die Zahl 48 Überlebende im Paketbericht ist laut Bericht aus zwei Läufen errechnet, nicht gemessen; nicht nachgeprüft.

## Satz für Satz

§ 186: in Ordnung. § 187: in Ordnung (12). § 188: Befunde 1, 3, 6, 12. § 189: Befund 5. § 190: in Ordnung. § 191: Befunde 2, 4, 7. § 199: Befund 8. §§ 200, 201, 206, 207, 207l: in Ordnung. § 207b: Befund 3. § 208 und die nicht modellierten Artikel: Vermerke tragen. Art 12 § 1, Art 16: in Ordnung. Art 18: Befund 10.

## Rechtsprechung

Gelesen (Volltext oder tragende Stelle): OGH 8 Ob 48/25d (Zitat ‚reine Beurkundungstätigkeit‘ bestätigt), 6 Ob 30/08t (Interesse und Vergleich mit dem Obsorgedekret), 7 Ob 91/06t (Zitat bestätigt), 5 Ob 14/08g, 1 Ob 144/12a, 8 Ob 88/24k, 6 Ob 92/19a, 6 Ob 232/24x, 1 Ob 167/25b und 1 Ob 167/13k (für das Modell ohne Belang: bloße Bezeichnung einer Eingabe bzw. AußStrG 1854), 5 Ob 163/13a und 5 Ob 269/08g (Beglaubigungsarchiv, Grundbuchsrecht; nur Stichwortstellen). Volltextsuche ‚§ 189 AußStrG‘, ‚§ 191 AußStrG‘, ‚§ 207b AußStrG‘: keine Treffer. Zu Art 16 (52/2009) nur Trefferliste (6 Ob 139/14f, 3 Ob 234/09x, 2 Ob 224/09v, 6 Ob 152/09k; Geschäftszahlen aus der Liste, nicht gelesen).

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Bau, kein Gate, keine Mutation. GKTG, § 902 ABGB im Einzelnen, die Verordnung nach § 188 Abs 8, VfGH und VwGH, Gerichtsgebühren, Behauptung des Paketberichts zu den 36 Importeuren. Art 18 § 2 FamRÄG 2009 nicht im Wortlaut gelesen.

## Ergebnis

Klasse 1: 3 (Befunde 1 bis 3). Klasse 2: 3 (4 bis 6). Klasse 3: 1 (7). Klasse 4: 5 (8 bis 12).

Urteil: **nach kleinem Fix**.

RIS-Schreibfehler (nur genannt): § 207k Abs 2 „§§ 59, 123 145, 145a“ ohne Beistrich.

Je Befund eine Zeile:

1. `protokoll188` übergeht § 188 Abs 4 Satz 4.
2. `stand` sagt für § 191 von 2009 bis 2015 ‚frühere Fassung‘, obwohl es keinen § 191 gab.
3. `nurHinweis188` und `gerichtsurkundeSignieren188` entscheiden den offenen 1. 1. 2010 mit `besteht`.
4. `einwand191` verlangt statt des Todestags eine Wertung und reicht sie durch.
5. `none` bei § 189 heißt zugleich altes Recht und offen.
6. `fehlt188` sagt zum Geburtsort ohne verlangten Tag ‚nichts fehlt‘.
7. Grenztag 17. 8. 2015 für § 191 ohne Satz.
8. Vermerk zu § 199 Abs 2 falsch und veraltet.
9. Zeile in `CORRECTIONS.md` fehlt.
10. Zwei OGH-Entscheidungen zu Art 18 fehlen.
11. Frage zum Grundbuch: Geburtsdatum nur als Partei.
12. Drei Funktionen ohne Tag.

## Erledigung

Alle zwölf Befunde tragen.

1. `protokoll188` rechnet § 188 Abs 4 Satz 4: neue Felder `imArchiv`, `nachweisElektronisch`, `archivHinweis`. In einem beschränkten Protokoll sind fehlender Ausweis und Gegenstand kein Mangel; die fehlende Unterschrift ist offen. Vor 2010 gilt der Satz nicht.
2. `Geltung.Stand` hat den Ausgang `nichtInGeltung`: § 191 von 1. 1. 2009 bis 16. 8. 2015, §§ 192 bis 198 seit 1. 1. 2009. Von 2005 bis 2008 ist es `fruehereFassung` (auch die andere Materie, so im Docstring). `fassungAb` gibt für §§ 192 bis 198 das Datum `niemals`, `nurGeltend` hat dort nie ein Ergebnis. Die Vorfassungen §§ 191 bis 198 wurden zum 1. 1. 2007, 31. 12. 2008, 1. 1. 2009, 1. 1. 2012 und heute einzeln abgefragt (nicht jeder Paragraf zu jedem Tag). Zeile in `CORRECTIONS.md`.
3. `nurHinweis188` und `gerichtsurkundeSignieren188` gehen über `beurkundungsRecht`; am 1. 1. 2010 `.offen`.
4. `einwand191 (einwandNachArt59 : Bool) (todestag : Datum) : Ausgang` vergleicht nach § 207k Abs 3; `@key p207k/abs3`.
5. `stelle189` und `siegelBestaetigen189` geben am 1. 1. 2010 `some none`, `signaturUeberbeglaubigung189` `some .offen`.
6. `fehlt188`: nur der Ort gewünscht und sonst nichts fehlt: `some none`. Fehlt anderes, wird nur dieses gemeldet.
7. Sätze `stand_ausstrg_grenzen_feilbietung` und `ausstr_einwand191_faelle` mit beiden Grenztagen.
8. Der Vermerk zu § 199 Abs 2 war mit Paket 5 schon berichtigt. Betroffen sind §§ 122 Abs 3 und 4, 123 Abs 1 Z 6 und 7, 124 Abs 1, 126 Abs 1, 3 und 4, 127 und 130 in der Fassung BGBl I 92/2006; bis 30. 6. 2007 galt die Stammfassung (nachgelesen für §§ 127 und 130: `NOR40046755`, `NOR40046758`). Der alte Vermerk zu § 207k Abs 3 ist entfernt, der Paketbericht berichtigt.
9. Zeile in `CORRECTIONS.md`.
10. OGH 1 Ob 144/12a und 8 Ob 88/24k im Volltext gelesen und in `Uebergangsrecht` aufgenommen; `ehepaktAltesRecht` nennt Ehepakte nach §§ 1217 ff ABGB.
11. Die Frage sagt: nur wenn du selbst Vertragspartei bist und es um das Grundbuch geht.
12. `einsicht` und `anbringung188` haben den Tag als Eingabe. `fehlt187` bleibt ohne Tag (Angaben 2005 bis 2009 gleich aufgebaut), der Docstring sagt, dass sie das Recht vor 2005 nicht beantwortet.

Geänderte Signaturen: `Geltung.Stand` (neuer Konstruktor; neu `aufhebungFeilbietung`, `istAufgehoben`, `niemals`), `Protokoll188` (drei Felder), `einsicht (tag) … : Option Ausgang`, `anbringung188 (tag) … : Option (Option Anbringung188)`, `einwand191`, `stelle189 : Option (Option Stelle189)`, `siegelBestaetigen189 : Option (Option Bool)`. `Rekurs`, `RekursAusspruch`, `Revisionsrekurs`: je ein Zweig für den neuen Konstruktor.

### Offen

* **§ 207g zu § 154 (Paket 6, hier nicht geändert):** § 154 Abs 1 lautet seit 1. 8. 2010 neu („Verlassenschaftsinsolvenzverfahren“ statt „Verlassenschaftskonkurs“, `NOR40118870` gegen `NOR40120170`). Paket 6 rechnet für § 154 Abs 1 nur den 17. 8. 2015; die Grenze 1. 8. 2010 fehlt.
* Die Zweige ausstr-6 und ausstr-7 haben in `Rekurs`, `RekursAusspruch` und `Revisionsrekurs` dieselben `match` über `Stand`; sie bekommen die neuen Zweige beim Einmischen.
* `stand` sagt für später eingefügte Absätze weiterhin `fruehereFassung`, auch wenn es den Absatz damals nicht gab.

### Mutation

`tools/mutiere.py -j 1`, nur geänderte Definitionen, ohne `fassungAb` (498 Datumsmutanten; neu ist dort nur der Zweig für §§ 192 bis 198). `Geltung`: 53 gültig, 47 getötet, 6 überlebt. `Beurkundungen`: 138 gültig, 99 getötet, 39 überlebt, 40 ungültig. Alle Überlebenden sind gleichwertig: Paragraf oder Absatz auf eine Stelle mit demselben Geltungsbeginn, verschobene Werte von `niemals`, bei `schriftform188` der 2. statt 1. 1. 2010 (der 1. 1. erreicht den Zweig nicht).

Kein Gate, kein Vollbau. `zitate_gate.py` meldet weiterhin die zwei Zitate in `FinStrG/Tatbestand.lean`.
