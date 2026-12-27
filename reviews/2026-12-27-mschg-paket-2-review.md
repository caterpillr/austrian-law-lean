# Review MSchG Paket 2 (§§ 15c bis 15r), `git diff main...mschg-2`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer (zweiter Leser).

**Ergebnis: so nicht mergen.** K1: 5, K2: 10, K3: 6, K4: 4. Die Werkzeuge sind grün.
Pfade relativ zu `AustrianLawLean/MSchG/`, wenn nicht anders angegeben. Nichts gebaut; Funktionswerte folgen aus dem Code.
Normtext: RIS, geltende Fassung am 27. 12. 2026, CC BY 4.0.

## K1: falsches Rechtsergebnis

### K1.1 Karenz statt Teilzeit ohne Altersgrenze
`KarenzErsatzAustritt15m.lean:124` `meldungStattTeilzeit`, `:176` `meldungNachUrteil`.
§ 15m Abs 1: „… Karenz, längstens jedoch bis zu den in § 15 Abs. 1, 1a und 3a und § 15a Abs. 1 genannten Zeitpunkten, in Anspruch nimmt.“ Abs 2 ebenso.
Keine der beiden Funktionen kennt das Alter des Kindes. Elternteilzeit läuft bis zum achten Geburtstag, Karenz höchstens bis zum 22. oder 24. Lebensmonat. Kind geboren 2022, Teilzeit 2026 abgelehnt, Meldung in der Woche: `some .ja`, obwohl keine Karenz mehr möglich ist. `karenzHoechstEnde` steht daneben, wird aber nicht verwendet.
Vorschlag: Geburt, alleinerziehend/geteilt und den begehrten Beginn als Eingaben; nach `karenzHoechstEnde` `nein`.

### K1.2 Adoption vor dem 1. 11. 2023: 22 statt 24 Lebensmonate
`AdoptionKarenzRechte15c.lean:231` `rahmen`.
§ 40 Abs 32: § 15 Abs 1, 1a, 3a und § 15a Abs 1 i. d. F. BGBl. I Nr. 115/2023 „sind auf Mütter … anzuwenden, deren Kinder ab diesem Tag geboren (adoptiert oder in unentgeltliche Pflege genommen) werden“.
`rahmen` hat kein Datum. Kind geboren 1. 1. 2020, adoptiert 1. 3. 2021: `anspruchKarenz` = `ja`, `rahmen` = `bisLebensmonat 22`; damals galt „bis zum Ablauf des zweiten Lebensjahres“. `karenzHoechstEnde` (`KarenzErsatzAustritt15m.lean:137`) unterscheidet, aber nur nach dem Geburtstag; bei Geburt vor und Adoption nach dem 1. 11. 2023 liefert es 24 statt 22 bzw. 24 Monate nach neuem Recht.
Vorschlag: Aufnahmetag als Eingabe, in beiden Funktionen den maßgeblichen Tag (Geburt bzw. Aufnahme) prüfen.

### K1.3 ‚Bis wann muss ich kündigen?‘ wird mit der Austrittsfrist beantwortet
`Fragen/KarenzUndElternteilzeit.lean:59–63`.
§ 15r: „Die Dienstnehmerin kann … bei Inanspruchnahme einer Karenz … bis spätestens drei Monate vor Ende der Karenz, … ihren vorzeitigen Austritt aus dem Dienstverhältnis erklären.“
Gefragt ist nach der Kündigung. Die Antwort sagt „Spätestens am 30. 9. 2026 … ab 2. 10. zu spät“. Zu spät ist nur der besondere Austritt; kündigen kann sie auch danach. Falscher Alarm.
Vorschlag: ‚Kündigen können Sie auch später, mit den üblichen Fristen. Das besondere Austrittsrecht wegen Mutterschaft müssen Sie bis 30. 9. 2026 erklärt haben …‘; Frage auf ‚austreten‘ umstellen.

### K1.4 Seite: Der Kündigungsschutz ende früher als die Teilzeit
`site/elternteilzeit-diagramm.md:19`.
§ 15n Abs 1: „Er dauert bis vier Wochen nach dem Ende der Teilzeitbeschäftigung, längstens jedoch bis vier Wochen nach dem Ablauf des vierten Lebensjahres des Kindes.“
Die Seite sagt „der aber früher endet als die Teilzeit selbst“. Endet die Teilzeit vor dem vierten Geburtstag (Regelfall), dauert der Schutz vier Wochen länger.
Vorschlag: ‚Der Schutz dauert bis vier Wochen nach dem Ende der Teilzeit, längstens bis vier Wochen nach dem vierten Geburtstag.‘

### K1.5 Seite: ‚Ändern oder früher beenden können Sie nur einmal‘
`site/elternteilzeit-diagramm.md:14`.
§ 15j Abs 5: „… sowohl eine Änderung der Teilzeitbeschäftigung … als auch eine vorzeitige Beendigung jeweils nur einmal verlangen.“
Es ist je einmal. Wer schon geändert hat, liest, sie könne nicht mehr früher beenden.
Vorschlag: ‚Sie können je einmal eine Änderung und eine frühere Beendigung verlangen.‘

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

1. **§ 15r ohne § 23 Abs 15.** `KarenzErsatzAustritt15m.lean:246/258/291`, Frage `:59`. „§ 15r ist nicht anzuwenden auf 1. öffentlich-rechtliche Dienstnehmerinnen und 2. Vertragsbedienstete, deren Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat, …“. Keine Eingabe, keine Annahme; eine solche Vertragsbedienstete ist in einem Arbeitsverhältnis und bekommt `ja`. Ebenso ohne Eingabe: § 23 Abs 13/13a (§ 15f Abs 4, 4a), Abs 16 (§§ 15i, 15j Abs 10, 15k, 15p). Vorschlag: Eingabe oder ausgewiesene Annahme ‚privates Arbeitsverhältnis‘, in der Antwort nennen.
2. **`angerechneteMonate`** (`AdoptionKarenzRechte15c.lean:372`). § 40 Abs 29: „deren Kind ab diesem Zeitpunkt geboren (adoptiert oder in unentgeltliche Pflege genommen) wird“. Einzige Eingabe ist `geburt`: Kind geboren 2018, adoptiert 2020 bekommt die alte Regel (0 bzw. höchstens 10 statt voll). Der Docstring sagt „höchstens die gesetzliche Höchstdauer“, der Code kappt nicht (`40` → `40`).
3. **Gemeinsame Voraussetzung des § 15m Abs 1 fehlt:** „Kommt … keine Einigung über eine Teilzeitbeschäftigung … zu Stande“. `meldungStattTeilzeit` hat kein `einig` und sagt auch nach Einigung `ja`.
4. **`klageVereinbart`** (`TeilzeitVerfahren15k.lean:313`) gibt `stattgegeben`, sobald keine sachlichen Gründe vorliegen. § 15l Abs 1/2 betrifft die Teilzeit „nach § 15i“: Bandbreite, Alter, § 15j Abs 1 werden nicht geprüft. Außerhalb der Bandbreite gibt es nach diesem Paket (richtig) keinen Anspruch, die Klage hätte dennoch Erfolg. Vorschlag: Voraussetzung als Eingabe.
5. **Neu durch diese Änderung: unmögliche Teilzeit wird entschieden** (`Mutterschutz.lean:381` `teilzeit`). `teilzeit ⟨40, 50, 40, 40, …⟩` (keine Reduktion), 40 → 50 Stunden und 0 Stunden ergeben `nurVereinbarung` = Elternteilzeit möglich; vorher `ausgeschlossen`. § 15j Abs 10 spricht von einem „Teilzeitmodell außerhalb der Bandbreite“. Vorschlag: `0 < stundenNeu < stundenAlt` zu den gemeinsamen Voraussetzungen.
6. **Zweites Modell widerspricht.** `AngG/Abfertigung23a.lean:157` `fristKarenz` (gleicher Wortlaut „bis spätestens drei Monate vor Ende“): Karenz bis 31. 12. 2026, Erklärung 1. 10. → `nein`; `austrittKarenz` → `offen`, und die Frage sagt „nach dem Wortlaut offen“. Vorschlag: eine Zählweise, die andere darauf stützen.
7. **Absenden und Einlangen ungleich behandelt.** `klageRechtzeitig` wertet ‚rechtzeitig abgeschickt, später eingelangt‘ als `offen`; `nachBekanntgabe` (`:196`) kennt nur den Eingang und sagt für denselben Fall beim Antrag nach § 15k Abs 2 `antreten` (bewiesen: Antrag 14. 4.). Für die Dienstnehmerin ist das die riskante Richtung. Vorschlag: auch Aufgabetag, dann `offen`.
8. **Ausstehender Vergleichsversuch.** `klagsfristEnde … (vergleich : Option Datum)` (`:233`): `none` heißt nicht erkennbar ‚innerhalb der vier Wochen‘ oder ‚noch nicht gewesen‘. § 15k Abs 3 Satz 2: „Findet der Vergleichsversuch erst nach Ablauf von vier Wochen statt, beginnt die Frist … mit dem auf den Vergleichsversuch folgenden Tag.“ Wer den noch nicht abgehaltenen Termin als `none` eingibt, erhält nach fünf Wochen `antreten`. Vorschlag: eigener Fall ‚ausstehend‘ → `warten`/`offen`; im Docstring sagen.
9. **Baum, falsche Absage möglich.** `DiagrammElternteilzeit.lean:90`: „… und ist der andere Elternteil nicht gleichzeitig in Karenz?“ Wer jetzt fragt, während der andere Elternteil noch in Karenz ist, die Teilzeit aber erst danach beginnen will, antwortet ‚nein‘ und liest „Elternteilzeit gibt es hier nicht.“ § 15j Abs 1 stellt auf die Zeit der Teilzeit ab („Inanspruchnahme“). Vorschlag: ‚… während Ihrer Teilzeit nicht in Karenz‘.
10. **Befunde-Punkt ‚Mit 17 Monaten adoptiert: weniger Karenz als mit 19‘** (`site/befunde.md:118`) gilt nicht bei Teilung oder Alleinerziehen: Geburt 1. 1. 2025, Adoption 1. 6. 2026: bis Ablauf des 24. Monats rund 7 Monate, mit 19 Monaten höchstens 6. Die Überschrift gilt also nur ohne beides; der letzte Satz hebt sie nicht auf, sondern verwirrt. Vorschlag: ‚Ja, die Karenz kann bei der Adoption mit 17 Monaten kürzer sein als mit 19 – wenn Sie weder alleinerziehend sind noch die Karenz teilen.‘

## K3: fehlende Prüfung

1. **Keine Stichtage.** § 40 Abs 16 (§§ 15h bis 15r für Geburten nach dem 30. 6. 2004), Abs 21 (§§ 15o, 15q), Abs 26 (§ 15j Abs 10 erst für Geburten und Aufnahmen ab 1. 1. 2016): `teilzeit`, `lageAnspruch`, die Funktionen zu §§ 15k, 15l, 15o, 15q, 15r und §§ 15c Abs 2, 15e antworten für jedes Datum (`KarenzSchutz` gibt davor `none`). Frühjahr 2020 (Unterbrechung der Gerichtsfristen) ist nicht erwähnt. Vorschlag: Sperren oder Annahme ‚geltendes Recht‘ im Kopf.
2. **`@key` ohne Rechnung:** `ohneKlage` (`TeilzeitVerfahren15k.lean:369`) trägt p15k/abs4/satz1, abs5/satz1, p15l/abs3/satz1, abs4/satz1 („ist Abs. 1 anzuwenden“: Betriebsrat, Begründung). Das rechnet die Funktion nicht.
3. **Befund im Kopf von `DiagrammElternteilzeit.lean:20`** (Bandbreite → nur vereinbaren; zu kurz/zu klein → Klage) beruft sich auf `eltern_teilzeit_baum_wie_modell`; der Satz zeigt nur die Richtung ‚Anspruch‘. Für `nurVereinbaren` und `einigungOderKlage` ergänzen (mit `teilzeit` = `nurVereinbarung`).
4. **Mutation:** ‚Karfreitag-Schalter gleichwertig (rückwärts, Schutzfrist)‘ überzeugt nach dem Code nicht. Geburt 6. 2. 2026: Schutzfrist endet Karfreitag 3. 4., Erklärung 7. 4. unterscheidet `offen` von ‚kein Feiertag‘ (`nein`). Karenz bis 3. 7.: Erklärung 3. 4. unterscheidet ebenso. Zwei Grenztests ergänzen. (Die Mutantenliste habe ich nicht gesehen.)
5. **Meldefrist** fehlt für die Wege ‚vereinbaren‘ und ‚Klage‘ (Baum und Text darunter); § 15j Abs 3 und 4 gelten für §§ 15h und 15i. Vorschlag: eigener Punkt unter dem Bild.
6. `karenzErsatz` hat keinen Beginn (nach dem Höchstende noch ein `some`-Datum); `nachBekanntgabe` sagt `gericht` schon vor dem Tag des Antrags. `lageAnspruch` ignoriert die Betriebsvereinbarung (§ 15h Abs 4).

## K4: Text

1. Frage Zuverdienst (`Fragen/…:18`): „Bis zur Geringfügigkeitsgrenze … geht das immer.“ Es braucht eine Vereinbarung mit dem Arbeitgeber (§ 15e Abs 1 Satz 3). ‚… ist das erlaubt, wenn Ihr Arbeitgeber mitmacht.‘
2. Ergebnis ‚Anspruch‘ (`DiagrammElternteilzeit.lean:117`): „frühestens am angekündigten Tag“ fehlt; ‚Sie haben einen Anspruch‘ ohne Hinweis ‚wenn noch nicht genommen und Höchstausmaß nicht verbraucht‘ (steht nur unter dem Bild).
3. `AdoptionKarenzRechte15c.lean:118` („die der Älteren unter zwei“) ist unverständlich. Kopf `KarenzErsatzAustritt15m.lean:64`: RS0131874 betrifft den Austritt bei Karenz nach §§ 15a, 15c, 15d oder 15q, nicht nach § 15 – dazuschreiben. `site/elternteilzeit-diagramm.md:23`: „dasselbe Ergebnis wie das Modell“ verlinkt das Baum-Modul selbst.
4. Frage Anrechnung: „bei einem halben Jahr Karenz 16“ gilt für 181 oder 182 Tage, für Juli bis Dezember sind es 15; ‚etwa‘ oder Zeitraum nennen. `verfallEnde` sagt für Urlaub nichts von der längeren Verlängerung nach § 4 Abs 5 UrlG (um die ganze Karenz); im Docstring ausnehmen.

## Die Fragen des Auftrags

* **`teilzeit` außerhalb der Bandbreite:** § 15j Abs 10 trägt `nurVereinbarung` für § 15h und § 15i, unter und über der Bandbreite (nur nicht ohne Reduktion, K2.5); gilt für Geburten und Aufnahmen ab 1. 1. 2016 (K3.1). Aufrufer: nur `DiagrammElternteilzeit` und `lageAnspruch`; `KarenzSchutz` nimmt Elternteilzeit als Eingabe; VKG nur ein Kommentarverweis; in `Fragen/`, `Faelle/` kein Aufruf. Die CORRECTIONS-Zeile stimmt.
* **`stand/`:** nichts verloren, alle in den neuen Köpfen genannten Dokumentnummern vorhanden.
* **Abdeckung:** `stellen.py --bericht --paragraphen 10008464 1-120` (mit ‚MSchG 1979‘ liefert das Werkzeug 0 Stellen): §§ 15c, 15e bis 15g, 15k bis 15m, 15o bis 15r vollständig genannt. Die `@nicht-modelliert`-Gründe tragen (p15e/abs1/satz2 wäre eine Rechtsfolge, aber ohne Rechnung).
* **17 gegen 19 Monate:** nachgerechnet, ohne Teilung rund 5 gegen 6 Monate (K2.10).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `stufe`, `anspruchKarenz` | § 15c Abs 1, 3 | stimmt |
| `rahmen` | § 15c Abs 2 Z 3, Abs 3 | K1.2 |
| `beginnErlaubt`, `bekanntgabeSofort`, `mitteilungErsetztMeldung` | § 15c Abs 2, 4 | stimmt |
| `geringfuegig`, `imHoechstmass`, `nebenbeiErlaubt` | § 15e | stimmt |
| `sonstigeBezuege`, `urlaubWerktage`, `bestaetigung`, `karenzEndetVorzeitig`, `vereinbarungNichtAusgeschlossen` | § 15f | stimmt (§ 23: K2.1) |
| `angerechneteMonate` | § 15f Abs 1 | K2.2 |
| `verfallEnde` | § 15f Abs 1a | stimmt (K4.4) |
| `informationGeschuldet` | § 15g | stimmt |
| `betriebsratBeizuziehen`, `vertretungBeiziehbar`, `schriftlicheBegruendung` | §§ 15k, 15l Abs 1 | stimmt |
| `antragsfristEnde`, `nachBekanntgabe` | § 15k Abs 2 | K2.7 |
| `klagsfristEnde`, `klageRechtzeitig`, `nachVergleichsversuch` | § 15k Abs 3 | K2.8 |
| `teilzeitWirksam` | § 15k Abs 3 | stimmt |
| `klageVereinbart` | § 15l Abs 2 | K2.4 |
| `klagender`, `ohneKlage`, `aenderungsKlageEnde`, `aenderungNachUrteil` | §§ 15k Abs 4, 5, 15l Abs 3, 4 | stimmt (K3.2) |
| `sonderregeln`, `anfechtbarErsterInstanz` | §§ 15k Abs 6, 15l Abs 5 | stimmt |
| `meldungStattTeilzeit`, `meldungNachUrteil` | § 15m | K1.1, K2.3 |
| `karenzStattEnde` | § 15m Abs 1 | stimmt |
| `karenzHoechstEnde` | §§ 15m, 15q | K1.2 |
| `teilzeitBeginnErlaubt`, `bekanntgabeTeilzeitSofort`, `lageAnspruch` | §§ 15o, 15p | stimmt (K3.6) |
| `karenzErsatz`, `bekanntgabeErsatz` | § 15q | stimmt (K3.6) |
| `austrittSchutzfrist`, `austrittAdoption`, `austrittKarenz` | § 15r | Tatbestand stimmt; K2.1, K2.6 |
| `teilzeit`, `bandbreiteEingehalten` | §§ 15h, 15j | K2.5 |

## Rechtsprechung und Werkzeuge

RS0121809, RS0125831, RS0129742, RS0128188, RS0131874 im Wortlaut gelesen: Zitate und ECLI passen (RS0131874: K4.3). Trefferlisten `MuttSchG §15k` (1), `§15e` (4), `§15f` (1), `§15r` (1), `MSchG §15r` (2) wie vermerkt. Eigene Suche: ‚Elternteilzeit Bandbreite‘ (Rechtssätze) und ‚Elternteilzeit außerhalb der Bandbreite‘ (Texte) 0; ‚15m Karenz Elternteilzeit‘ (Texte) 0; VwGH ‚Elternteilzeit 15k Klage‘ 0 (Rechtssätze); VfGH ‚15r Austritt‘ 0 (Texte). Die engen Suchworte belegen wenig. 16 RIS-Abrufe, danach keiner. Richtlinie (EU) 2019/1158 Art 5 gelesen: kein Befund stützt sich darauf.

`zitate.py` (mit Abruf; fünf Module) OK, `zitate.py --offline` (Fragen) OK; `stellen.py --streng` 38/38, 0 Fehler; `hinweise.py` 0; `zitate_gate.py`, `check_sources.sh --ohne-tests`, `kernlogik.py` (0 harte Verstöße) grün; `doppelte-saetze.py` ohne Treffer.

## Nicht geprüft

* ASG Wien 5Cga55/17v und 1Cga30/17p (nur maschinell durch `zitate.py`), RS0122107, RS0111912, RS0111984, RS0070667, RS0070859, RI0100024; die übrigen ‚0 Treffer‘-Vermerke; OLG nicht gesucht.
* Frühere Fassungen außer § 15f (NOR40022210); VKG, LAG 2021, BThOG, KBGG nur per Suche nach Verweisen, nicht inhaltlich verglichen.
* `site/build.py`, das gezeichnete SVG, Links; Gate, Bau, Mutation.
* Art 6, 9 und 10 der Richtlinie, EuGH.

## Erledigung

Stand: 27. Dezember 2026. Alle 25 Befunde wurden am Normtext geprüft. 24 halten; K3.4 hält nur zur Hälfte (siehe unten).

| Befund | Erledigt durch |
| --- | --- |
| K1.1 | `Karenzfall.reichtBis`: `meldungStattTeilzeit`, `meldungNachUrteil` und `karenzErsatz` sagen nach dem Höchstende `nein`. |
| K1.2 | `hoechstLebensmonat` und `rahmen` prüfen den maßgeblichen Tag (Geburt bzw. Aufnahme, 1. 11. 2023). |
| K1.3 | Frage heißt jetzt ‚Bis wann muss ich austreten?‘; gewöhnlich kündigen geht auch später. |
| K1.4 | Seite nennt die vier Wochen nach dem Ende der Teilzeit, längstens nach dem vierten Geburtstag. |
| K1.5 | Seite: je einmal eine Änderung und eine frühere Beendigung. |
| K2.1 | Eingabe `Dienst` für § 15r (§ 23 Abs 15); die übrigen Teile als Annahme ‚privates Arbeitsverhältnis‘ im Kopf. |
| K2.2 | `angerechneteMonate` nimmt den Aufnahmetag und kappt bei der gesetzlichen Höchstdauer. |
| K2.3 | `meldungStattTeilzeit` hat `einig`; nach einer Einigung `nein`. |
| K2.4 | `klageVereinbart` nimmt die Voraussetzungen; neues Ergebnis `keineGrundlage`. |
| K2.5 | `teilzeit` verlangt eine echte Verringerung. |
| K2.6 | `AngG.Abfertigung23a.fristKarenz` und `austrittKarenz` rechnen mit `Mutterschutz.vorEndeRechtzeitig`: zwischen beiden Zählungen `offen`. Die Zählung des AngG-Moduls war nicht belegt (RS0028145 und RS0028133 betreffen Kündigungsfristen). Zeile in `CORRECTIONS.md`. |
| K2.7 | `nachBekanntgabe` nimmt Aufgabe und Eingang des Antrags; abgeschickt und nicht rechtzeitig eingelangt ist `offen`. |
| K2.8 | `Vergleich` mit ‚ausstehend‘: Ende unbekannt, `warten`. |
| K2.9 | Frage und Seite: ‚während Ihrer Teilzeit nicht in Karenz‘. |
| K2.10 | Befund nennt die Bedingung in der Überschrift. |
| K3.1 | Annahme ‚geltendes Recht für Kinder unter acht Jahren‘ samt Stichtagen; Unterbrechung 2020 als nicht berücksichtigt genannt. |
| K3.2 | Die `@key` zu ‚ist Abs. 1 anzuwenden‘ stehen bei `aenderungVerhandlungsrechte`. |
| K3.3 | Neuer Satz `eltern_teilzeit_vereinbaren_wie_modell` (bei weniger Stunden). |
| K3.4 | Grenztest mit Karfreitag bei der Schutzfrist (`mschg_austritt_karfreitag`). Bei den rückwärts laufenden Karenzfristen ändert der Karfreitag im Modell nichts; dort gilt die Annahme des Reviews nicht. |
| K3.5 | Seite: Meldefrist auch für Vereinbarung und Klage. |
| K3.6 | `karenzErsatz` hat den Beginn; `nachBekanntgabe` sagt vor dem Tag des Antrags nicht `gericht`; `lageAnspruch` kennt die Betriebsvereinbarung. |
| K4.1 | Zuverdienst: ‚wenn Ihr Arbeitgeber mitmacht‘. |
| K4.2 | Ergebniskasten nennt den angekündigten Tag und ‚noch nicht genommen, Höchstausmaß nicht verbraucht‘; bei Betriebsgröße und Dauer auch ‚weiß nicht‘. |
| K4.3 | RS0131874 mit Zusatz ‚nicht nach § 15‘; Text zur Adoption und der Satz zum Modell auf der Seite neu. |
| K4.4 | Urlaub ‚etwa 15 oder 16‘; `verfallEnde` nimmt den Urlaub aus (§ 4 Abs 5 UrlG). |

Außerdem: zwei Zeilen auf `site/fristen.md` (Elternteilzeit ankündigen, Austritt nach der Karenz) mit Sätzen in
`Alltagsfristen.Uebersicht`. Die Meldefrist der Karenz nach § 15 Abs 3 rechnet kein Modul; sie fehlt dort weiterhin.

### Nachgeholt aus ‚Nicht geprüft‘

* RS0122107, RS0111912, RS0111984, RS0070667, RS0070859, RI0100024, RS0131874 und ASG Wien 5Cga55/17v, 1Cga30/17p
  gelesen: Die Wiedergabe in den Köpfen passt.
* VKG (Gesetzesnummer `10008674`): § 8 Abs 1 Z 3 und § 8b Abs 10 (Bandbreite) und § 9a (Austritt, ‚drei Monate vor Ende‘)
  entsprechen dem MSchG.
* LAG 2021 (Gesetzesnummer `20011524`): § 45 (vereinbarte Teilzeit mit Bandbreite) und § 49 (Karenz statt Teilzeit,
  längstens bis zum Höchstende) entsprechen dem MSchG. § 54 (Austritt) weicht ab: bis sechs Wochen nach Ende der Karenz
  bzw. innerhalb von drei Monaten. Nur gelesen, nicht modelliert.
* Nicht verglichen: KBGG (nur RS0131874), BThOG, die übrigen Bestimmungen von VKG und LAG; OLG nicht gesucht; EuGH und
  Art 6, 9 und 10 der Richtlinie.

### Mutation

`tools/mutiere.py -j 1`, nur die geänderten und neuen Funktionen.

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| `Mutterschutz` | 53 | 43 | 10 |
| `AdoptionKarenzRechte15c` | 57 | 56 | 1 |
| `TeilzeitVerfahren15k` | 59 | 55 | 4 |
| `KarenzErsatzAustritt15m` | 100 | 95 | 5 |
| `AngG.Abfertigung23a` (`fristKarenz`) | 13 | 13 | 0 |

Danach Grenzfälle ergänzt und `teilzeitAnkuendigung`, `nachBekanntgabe` und `karenzErsatz` neu geprüft: 19 gültig / 3
überlebt, 21 / 0, 10 / 1. Die verbliebenen Überlebenden sind gleichwertig:

* Karfreitag-Schalter: bei rückwärts laufenden Fristen ohne Wirkung; bei den Vorwärtsfristen ergeben `.ja` und `.offen`
  nach der Abbildung beide `offen`.
* `lt` gegen `le` bzw. drei gegen zwei Monate an Stellen, wo beide Zweige denselben Wert liefern (`klagsfristEnde`,
  `karenzErsatz`, `teilzeitAnkuendigung`).
* Vertauschte Argumente von `Wertung.und`, von `&&` und der Schalter in `Karenzfall.hoechstEnde`, die alle 24 ergeben.

`vorEndeStichtage` und `massgeblicherTag` haben keinen gültigen Mutanten; beide sind durch Beispiele gebunden.

## Gate

Volles Gate am 27. Dezember 2026 auf `5d33bebcc`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
