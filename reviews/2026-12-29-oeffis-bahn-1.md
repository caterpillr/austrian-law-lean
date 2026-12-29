# Review: Verkehrsanschlussabgabe und Straßentunnel-Sicherheitsgesetz (29. 12. 2026)

**Reviewer:** frisches, unabhängiges Review (ohne Kenntnis der Überlegungen des Autors).

Geprüft: `AustrianLawLean/OePNRV/Verkehrsanschlussabgabe.lean`, `AustrianLawLean/StrassentunnelSG/Geltung.lean`,
`AustrianLawLean/StrassentunnelSG/Strafen.lean`, `AustrianLawLean/Fragen/OeffisBahn1.lean`, gegen die abgerufenen
Gesetzestexte und die Altfassungen (ÖPNRV-G § 34; StSG §§ 2 und 14). Keine Rechtsauskunft.

Ergebnis: 2 Befunde der Klasse 1, 11 der Klasse 2, 9 der Klasse 3. Die Zahlen (10 000 m2, 7 Cent, 500 m, 60 Minuten,
3 Länder, 3 000 / 1 500 / 1 000 Euro, 6 / 3 Wochen), die Richtung der Grenzen und die Stichtage 1. 1. 2002 und
31. 12. 2010 stimmen.

## Befunde

### Klasse 1

**1.1 `Geltung.lean`, `Ereignis.dauerMinuten`, `erheblicheStoerung`: Ein Ereignis ohne Sperre wird zu „nein“.**
§ 2 Z 6 nimmt nur „Sperren […] für die Dauer von weniger als einer Stunde“ aus. Das Modell wendet `dauerMinuten < 60`
auf jedes Ereignis an, und die Dauer ist als „Dauer der Sperre“ ein Pflichtfeld vom Typ `Nat`. Ein Ereignis mit
unmittelbarer Auswirkung auf den Verkehrsfluss, bei dem gar nicht gesperrt wird (etwa ein liegengebliebenes Fahrzeug),
kann nur mit 0 eingegeben werden: `erheblicheStoerung d (ereignis .ja .ja .ja false 0) = some .nein`. Nach dem Wortlaut
greift die Ausnahme dort nicht; richtig wäre `some .ja`.
Vorschlag: `sperreMinuten : Option Nat` (`none` = keine Sperre), Ausnahme nur bei `some m` mit `m < 60`, dazu ein
Beispiel.

**1.2 `Fragen/OeffisBahn1.lean`, `frage_gesamtanlage`: falsche Antwort und falsche Zuschreibung.**
* Die Antwort „Ja“ unterschlägt § 32 Abs 1: Ohne Beschluss der Gemeindevertretung gibt es keine Abgabe (das Modul selbst:
  `ohne_beschluss`). Auch § 35 Abs 2 kann die Pflicht entfallen lassen.
* „ob sie das tun, ist die Lesart des Modells, nicht des Gesetzes“ ist falsch. Das Kriterium steht in § 32 Abs 3
  lit a („auf Grund der betriebsorganisatorischen oder funktionellen Einheit jedoch in einem räumlichen Naheverhältnis“);
  das Modell hat dafür gar keine Regel. Dass die Hallen „nahe beieinander stehen“, genügt nicht.
* „viele Kunden anziehen“ ist nicht das Merkmal „geeignet […], einen wesentlich erhöhten Kundenstrom zu bewirken“
  (infolge Art oder Umfang des Unternehmenszweckes).
* Der Satz prüft nur `12000 > 10000` bei bejahtem Kundenstrom, weder Einheit noch Beschluss.

Vorschlag: Frage auf die Abgabefähigkeit beschränken („Ist … eine erfasste Betriebsansiedlung?“), Einheit nach Abs 3
und Eignung als Voraussetzungen nennen, Beschluss und § 35 Abs 2 erwähnen.

### Klasse 2

**2.1 `Geltung.lean`, `erheblicheStoerung` (auch `frage_sperre_59`): unausgewiesene Lesart zur kurzen Sperre.**
Der Wortlaut sagt, *Sperren* unter einer Stunde seien keine unvorhersehbaren Ereignisse. Ob damit auch der Unfall oder
Brand, der eine 45-minütige Sperre auslöst, ausscheidet, sagt er nicht. Das Modell entscheidet das mit „nein“; die
Lesart im Kopf betrifft nur, welche Dauer gemeint ist. Die Frage nennt „Sperre […] für Unfallbergung“ und lädt zu genau
diesem Schluss ein. Vorschlag: Lesart mit Gegenlesart nennen oder beim auslösenden Ereignis `.offen`.

**2.2 `Verkehrsanschlussabgabe.lean`, Kopf „Lesarten: Gesamtanlage“: § 32 Abs 3 lit b übergangen.**
„die nach Abs 3 eine Einheit bilden“: Eine Einheit verlangt nur lit a (mehrere Bauobjekte). lit b („mehrere innerhalb
eines einzigen Bauobjektes gelegene Betriebsanlagen des Gewerbes“) nennt keine betriebsorganisatorische oder
funktionelle Einheit. Außerdem ist das Summieren bei Gesamtanlagen weniger „Lesart“, als der Kopf sagt (Abs 2: „Einzel-
oder Gesamtanlagen … mit einer Fläche“); `einzeln_nicht`/`gesamtanlage_schwelle` zeigen nur Arithmetik.

**2.3 Alle drei Module, `## Befunde` und Docstrings: Allaussagen aus Einzelbeispielen.**
* „Bis einschließlich 10 000 m2 … nicht abgabepflichtig“, „ab 10 001 m2 hängt es am Kundenstrom“: bewiesen nur für
  10 000 (mit `.ja`) und 10 001.
* `selbst_entfaellt` („unabhängig von der Fläche“): nur 10 001 m2.
* „nie erhebliche Störung“ für kurze Sperre und Wartung: `stoerung_59`, `stoerung_wartung` sind je ein Punkt (einen
  Allsatz gibt es nur für `keine_stoerung_ohne_unvorhersehbar`).
* `Strafen`: „3 000 Euro (Z 1 bis 4), 1 500 Euro (Z 5 bis 7)“: bewiesen nur Z 1, Z 5, Z 8 (Z 2 nur in den Fragen).
  Z 3, 4, 6, 7 haben keinen Satz; eine Verschiebung von z. B. Z 7 nach lit c in `Fall.lit` bliebe unbemerkt.
  Ersatzstrafe: nur Z 1, 5, 8. „Gerichtlich strafbare Tat“ und „vor 31. 12. 2010“: je nur ein Tatbestand und nur
  `geldstrafe`, nie `ersatz`. `z8_kein_ersatz_hoechstens` gilt nur für den einen Stichtag `d`, nicht „nie“.

Vorschlag: Allsätze mit `∀` beweisen (kurz: `intro`/`cases`).

**2.4 `Verkehrsanschlussabgabe.lean`, `## Befunde`: Satz `fremd_offen` existiert nicht.** Vorhanden ist `fremd_ja`, und
der beweist nur einen `.ja`-Fall, nicht „Sonst folgt die Pflicht der Abgabepflicht der Anlage“.

**2.5 `Verkehrsanschlussabgabe.lean`, Lesart „Kostendeckung“: behauptet, was das Modell nicht tut.** „Das Modell liest
die Kosten als Untergrenze der Höhe“: Keine Definition kennt Kosten oder Ertrag (unter „Nicht modelliert“ steht das
auch). Die Aussage „eine Obergrenze entnimmt es dem Wortlaut nicht“ übergeht zudem § 32 Abs 1 („zur Deckung der …
Kosten“), der für die Gegenlesart spricht; die Frage sollte offen heißen.

**2.6 `Verkehrsanschlussabgabe.lean`, `Pflichtiger.selbstVerkehrsdienst`: Wertung still zu `Bool`.** § 35 Abs 2 verlangt
einen „**entsprechenden** Verkehrsdienst“. Ob ein selbst betriebener Dienst entspricht, ist eine Wertung; das Feld heißt
„Tatsache“, und der Docstring lässt „entsprechend“ und „mit Anbindung an ein öffentliches Verkehrsmittel“ weg.

**2.7 `Verkehrsanschlussabgabe.lean`, `Betriebsansiedlung`/`abgabeFaehig`: „gewerbliche Betriebsanlage“ stillschweigend
erfüllt.** § 32 Abs 2 und 3 verlangen gewerbliche Betriebsanlagen; weder Eingabe noch ausgewiesene Annahme. Eine nicht
gewerbliche Anlage mit 20 000 m2 und Kundenstrom ergibt `.ja`.

**2.8 `Verkehrsanschlussabgabe.lean`, `mindestMonatCent`: Mindestbetrag auch ohne Abgabe.** Die Funktion liefert für jede
Fläche einen Betrag; `mindest_am_stichtag` beweist einen „Mindestbetrag“ von 7 Cent für 1 m2, das nach § 32 Abs 2 gar
keine Betriebsansiedlung ist. Entweder `none` bis 10 000 m2 oder die Voraussetzung „Abgabe wird geschuldet“ im Docstring
und Befund ausweisen.

**2.9 `Strafen.lean`, `ersatz` für lit c: Lesart fehlt.** Das StSG nennt für Z 8 keine Höchstdauer; das heißt nicht,
dass keine gilt. § 16 Abs 2 VStG (zwei Wochen, wenn nichts anderes bestimmt ist; im Repo z. B. in
`OoePolStG/Strafrahmen.lean` so geführt) ist der naheliegende Auffangrahmen und steht nicht unter „Nicht modelliert“
(dort nur §§ 22 und 31 VStG). `nichtGeregelt` sollte als „im StSG nicht geregelt“ erklärt und § 16 VStG genannt werden
(vor dem Zitieren im RIS prüfen).

**2.10 Alle drei Module, `## Rechtsprechung`: veralteter bzw. unfertiger Stand.** „Abfrage … ist für das RIS angefordert;
bis zum Ergebnis …“. Die Ergebnisse liegen vor (Justiz, VwGH, VfGH, LVwG: je „keine Treffer“ für beide Suchbegriffe).
Das Ergebnis samt Suchbegriff und Abrufdatum eintragen.

**2.11 `Geltung.lean`, `## Nicht modelliert`: falsche Begründung.** „§§ 3 bis 13b: Verwaltungsaufgaben ohne
Rechenregel“ trifft nicht zu: § 3 Abs 5 (höchstens sechs Jahre zwischen Inspektionen), § 3 Abs 8 (Berichtszeiträume),
§ 4 Abs 10 (höchstens fünf Jahre), § 6 Abs 1 (mindestens alle vier Jahre Großübung, dazwischen jährlich) sind
Rechenregeln; die eigene Fristenliste des Kopfes widerspricht dem. Diese Liste führt außerdem „§ 9 Abs 3:
Mängelbeseitigung“ als Frist, obwohl § 9 Abs 3 keine enthält. Risikoanalysen stehen in § 12, nicht in §§ 3 bis 11.

### Klasse 3

1. Eigene oder veränderte Wörter in „…“ (Hausstil: nur Normwortlaut): „pro Kalendermonat“ (Verkehrsanschluss; im Text
   steht „pro Quadratmeterfläche und Kalendermonat“), „darf … sofern“ und „nicht modelliert“ (`Geltung`), „Änderung
   ohne Genehmigung nach § 7a“ (`Strafen`; im Text: „ohne die erforderliche Genehmigung gemäß § 7a Änderungen
   durchführt“). Alle übrigen Gesetzeszitate der Köpfe stimmen Wort für Wort (Auslassungen mit […]).
2. `Geltung.lean`, Befunde: `mehrfachbestellung` heißt `mehrfachbestellungMoeglich`.
3. `Verkehrsanschlussabgabe.lean`, „Geltungsbeginn“: „Das bestätigt § 38 Abs 2“ folgt auf den Satz über §§ 32, 33, 35;
   § 38 Abs 2 sagt dazu nichts, nur zu § 34.
4. `gilt d .andere [] = none`: Bei „andere“ Straße steht „nein“ schon fest (feststehend schlägt offen).
5. Flächen, Längen und Minuten sind `Nat`; „mehr als 500 m“ bei 500,4 m lässt sich nicht eingeben. Annahme (ganze
   Einheiten, keine Rundung durch den Aufrufer) nennen. `tunnellaenge` sollte sagen, dass nur der völlig geschlossene
   Abschnitt zu messen ist.
6. Fragen: `frage_geldstrafe_bau` nennt die Annahme „keine gerichtlich strafbare Handlung“ nicht;
   `frage_sperre_59` sagt „keine unvorhersehbare Störung“ statt „kein unvorhersehbares Ereignis, daher keine erhebliche
   Störung“.
7. Stichtage: `gilt` und `mehrfachbestellungMoeglich` geben vor dem 31. 12. 2010 `none`, obwohl § 1 und § 2 Z 1 und Z 5
   gleich lauteten (vorsichtig, aber das „deshalb“ im Kopf trägt dafür nicht). Umgekehrt haben die Funktionen zu
   §§ 32 und 35 ÖPNRV-G keinen Stichtag (Inkrafttreten 1. 1. 2000).
8. `mehrfachbestellungMoeglich`: ein Land mit `aneinanderGrenzend = false` gibt `some false`, null Länder `some true`;
   unmögliche Eingaben abfangen oder die Bedeutung bei einem Land festlegen.
9. `Verkehrsanschlussabgabe.lean`: § 33 (bestehende und künftige Ansiedlungen) und die Wahl zwischen Betreiber und
   Eigentümer (§ 35 Abs 1) sind nicht modelliert und fehlen unter „Nicht modelliert“.

## Abgleich

Antworten aus den Gesetzestexten, vor dem Lesen der Modulrümpfe notiert (die Fragen-Docstrings samt Antworten und die
Signaturen waren dabei bekannt).

| Punkt | eigene Antwort | Modell |
|---|---|---|
| 10 000 m2 | nein („mehr als“); 10 001 nach Eignung | stimmt |
| Mindestbetrag 10 001 m2 | 700,07 Euro je Monat seit 1. 1. 2002, nur wenn die Abgabe erhoben wird; Untergrenze | stimmt; siehe 2.8 |
| 31. 12. 2001 / 1. 1. 2002 | 1 Schilling / 0,07 Euro | `none` / 7 Cent: stimmt |
| zwei Hallen 6 000 m2 | nur bei Einheit nach Abs 3, Eignung, Beschluss, ohne § 35 Abs 2 | weicht ab (1.2) |
| 500 m / 501 m | nein / ja (A oder S) | stimmt |
| Röhren 480 und 520 m | 520 m, erfasst | stimmt |
| Sperre 59 / 60 Minuten | Sperre ausgenommen / hängt an den übrigen Merkmalen | stimmt für die Sperre; siehe 1.1, 2.1 |
| 3 / 4 Länder | zulässig, wenn aneinander grenzend / nicht | stimmt |
| 30. / 31. 12. 2010 | alte / neue Fassung §§ 2, 14 | stimmt |
| Geldstrafe Bau ohne Genehmigung über 3 000 | nein (lit a), sofern nicht gerichtlich strafbar (dann § 14 gar nicht) | stimmt; Annahme fehlt in der Frage |
| Ersatzstrafe Z 8 | im StSG kein Höchstmaß; VStG ergänzend | siehe 2.9 |

## Nicht geprüft

* Kein Lean-Build, keine Axiomprüfung, kein Gate, kein `tools/zitate.py`, kein Mutationstest (Zitate wurden nur gegen
  die abgerufenen Texte verglichen).
* Einbindung (`AustrianLawLean.lean`, `site/module.md`, `stand/`) und Seiten der Webseite.
* Dokumentnummern und „nur eine Fassung im RIS“ nur gegen die abgerufene Versionsliste bzw. den Index, nicht im RIS.
* Keine eigene Judikatursuche; die vorliegenden Suchergebnisse wurden nur auf „keine Treffer“ angesehen.
* § 16 Abs 2 VStG nicht am RIS-Text gelesen.
* Landesrecht zur Verkehrsanschlussabgabe, Materialien, Anlage 1 StSG (nur überflogen).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1.1 `erheblicheStoerung`: 60-Minuten-Ausnahme ohne Sperre | erledigt: `Ereignis.sperreMinuten : Option Nat`, ohne Sperre greift die Ausnahme nicht; Satz `kurze_sperre_nie` (allgemein) |
| 1.2 `frage_gesamtanlage` | erledigt: Frage und Antwort neu gefasst (Lesart, Gemeindebeschluss § 32 Abs 1, § 35 Abs 2) |
| 2.1 Ausschluss auch für einen Unfall mit Sperre | erledigt: als Lesart im Kopf von `Geltung.lean` genannt |
| 2.2 Gesamtanlage übergeht § 32 Abs 3 lit b | erledigt: im Kopf von `Verkehrsanschlussabgabe.lean` genannt |
| 2.3 Allsätze aus Einzelbeispielen | erledigt: `schwelle_allgemein`, `selbst_allgemein`, `kurze_sperre_nie`, `alle_fall_verwaltung`; Befunde nennen beide Fassungen |
| 2.4 Befund nennt `fremd_offen` | erledigt: Befund nennt `fremd_ja` |
| 2.5 Kostendeckung als Rechengröße | erledigt: Kopf sagt, dass keine Kosten gerechnet werden |
| 2.6 `entsprechender Verkehrsdienst` als Bool | erledigt: Lesart im Doc-Kommentar (Tatsache, Pflichtfeld) |
| 2.7 gewerbliche Betriebsanlage | erledigt: als Voraussetzung angenommen, im Abschnitt Nicht modelliert |
| 2.8 Mindestbetrag unter der Schwelle | erledigt: Doc-Kommentar sagt, dass die Schwelle nicht geprüft wird |
| 2.9 Ersatzstrafe lit c, VStG § 16 | erledigt ohne Zitat: Ergebnis bleibt `nichtGeregelt`; VStG § 16 als ungeprüft genannt |
| 2.10 Rechtsprechung „angefordert“ | erledigt: Köpfe nennen die Wortabfrage und ihr Ergebnis (keine Treffer) |
| 2.11 „ohne Rechenregel“ bei §§ 3 bis 13 | erledigt: Kopf nennt die Fristen (§ 3 Abs 5 und 8, § 4 Abs 7 und 10, § 6, § 10 Abs 3) als nicht berechnet; § 9 Abs 3 nicht mehr als Frist geführt |
| Klasse 3: Nicht-Gesetzeswörter in „…“, Name `mehrfachbestellung` | erledigt: Begriffe in ‚…‘ bzw. ohne Anführung; Name im Kopf korrigiert |
