# Review BMSVG Paket 1 (§§ 2 bis 24), Stand 27. Dezember 2026

Nur gelesen, nichts gebaut. Umfang: `git diff main...bmsvg-1`. Die Fehlerbeispiele sind von Hand am Code nachvollzogen, nicht ausgeführt.

**Ergebnis: K1 7, K2 6, K3 4, K4 7. Vor dem Zusammenführen sollten mindestens die K1 behoben werden.**

## Fragen zuerst

**Ist das veröffentlichte Ergebnis von `Abfertigung.ergebnis` falsch?**
* **§ 14 Abs 4a:** ja (K1-1).
* **Tod:** Das Ergebnis selbst ist für den Regelfall richtig, der Name `anAngehoerige` verspricht zu viel (K2-4).

**Sichert das Sonderwochengeld keinen Beitrag?** Das behauptet das Paket nicht. Der erste Halbsatz des § 7 Abs 4 nennt das Sonderwochengeld ausdrücklich, offen bleibt nur die Ausnahme für fortgezahlte Sonderzahlungen. BGBl. I Nr. 64/2024 Art 8 Z 1 (authentisch gelesen) hat den Wortlaut, den die Fundseite wiedergibt.

## K1: falsches Rechtsergebnis

### K1-1 Job nach der Pension: veröffentlichte Funktionen antworten falsch
`AustrianLawLean/BMSVG/Abfertigung.lean:212-214`, `:228-234`.
Normtext § 14 Abs 4a Satz 1: „… kann nur noch eine Verfügung nach § 17 Abs. 1 Z 1 oder 4 über die Abfertigung verlangt werden, ohne dass die in Abs. 2 festgelegten Voraussetzungen für die Verfügung über die Abfertigung vorliegen müssen.“
Selbstkündigung in einem nach der Pension begründeten Job: `ergebnis` gibt `nurWeiterveranlagung`, `moeglicheVerfuegungen` `[]`; richtig sind Auszahlung und Überweisung. Bei Arbeitgeberkündigung nennt es vier Verfügungen statt zwei. Der neue Kopfsatz ‚kennt die Beschränkung … nicht‘ behebt das nicht und nennt nur die Beschränkung, nicht den zusätzlichen Anspruch.
Vorschlag: `Lage` bekommt ein Pflichtfeld ohne Voreinstellung, etwa `nachPension : Bool` (Abs 4a erfüllt, Satz 1 oder 2), das `moeglicheVerfuegungen` und `ergebnis` vor `ausschluss` lesen. Aufrufer mit `Lage`-Werten nachziehen (`Fragen/Krankenstand`, `Faelle/KrankenstandKuendigung`, `AngG/AbfertigungAlt`, `DiagrammAbfertigung.lageZu`, Beispiele). Zeile in `CORRECTIONS.md`: ‚nach einer Pension begründeter Job: bisher nur Weiterveranlagung bzw. vier Verfügungen; richtig Auszahlung oder Überweisung ohne die Voraussetzungen des Abs 2‘.

### K1-2 Entscheidungsbaum: falsch nach der Pension
`AustrianLawLean/BMSVG/DiagrammAbfertigung.lean:73`, `:86`, `site/dot/abfertigung.dot`.
Wer in einem nach der Pension begonnenen Job selbst kündigt, landet über ‚Haben Sie derzeit keinen Job und dazu eine Pension‘ entweder bei ‚Ja. Auszahlen, liegen lassen, mitnehmen …‘ (Liegenlassen und Mitnehmen gibt es nicht) oder, mit neuem Job, bei ‚Jetzt nicht‘ (falsch, § 14 Abs 4a). Die Ausnahme steht nur im Modulkopf und als Stichpunkt unter dem Bild; das Bild allein sagt Falsches.
Vorschlag: vorab fragen ‚Haben Sie diesen Job erst nach Beginn Ihrer Pension angefangen (oder war er geringfügig und endet nach Pensionsbeginn)?‘, eigenes Blatt ‚Ja: nur auszahlen oder in eine Pensionsvorsorge‘.

### K1-3 Pension: ‚Ohne Erklärung bleibt das Geld veranlagt‘ ist falsch
`DiagrammAbfertigung.lean:86`, `site/abfertigung-diagramm.md:15`, `site/fristen.md:201` und `:209-210`, `Fragen/AbfertigungNeu.lean` (`frage_abfertigung_frist_versaeumt`).
Normtext § 17 Abs 3: „Die BV-Kasse hat nach dem Ablauf von drei Monaten ab dem Zeitpunkt der Verständigung nach § 27 Abs. 4 über die Inanspruchnahme einer Eigenpension … die Abfertigung als Kapitalbetrag zum Ende des Folgemonats … auszuzahlen, sofern der Anwartschaftsberechtigte nicht vorher über die Abfertigung verfügt hat.“
Pensionisten, die nichts erklären, bekommen das Geld ausbezahlt (mit den steuerlichen Folgen); wer veranlagt lassen will, muss das verlangen (§ 17 Abs 1 Z 2). Das Paket modelliert Abs 3 (`pensionsAuszahlung`), alle vier Texte widersprechen ihm.
Vorschlag: überall ergänzen ‚Anders bei Pension: Dann zahlt die Kasse von selbst aus, wenn Sie nichts anderes verlangen.‘ Der zweite Satz im Theorem der Frage (`hoeheCent .weiterveranlagung …`) hat mit der Frage nichts zu tun.

### K1-4 Wiedereintritt: kurzes zweites Arbeitsverhältnis ohne Beitrag
`Abfertigung.lean:147-148`, neu verwendet in `BesondereBeitraege7.lean:279-280` (`@key p6/abs1/satz3`); Kopf `BesondereBeitraege7.lean:56-58`.
Normtext § 6 Abs 1 Satz 3: „… setzt die Beitragspflicht mit dem ersten Tag dieses Arbeitsverhältnisses ein.“ RS0130779, vom Paket selbst zitiert: »unabhängig von der Dauer des ersten Arbeitsverhältnisses und jener des Nachfolgearbeitsverhältnisses«.
`laufend 1 false true 300000 = 0`, `beitragspflichtig 1 false true = false`; richtig 4590 bzw. `true`. Der Fehler steht schon auf main; das Paket zitiert den widersprechenden Rechtssatz und taggt die Stelle als modelliert.
Vorschlag: `wiedereintritt12Monate || (laenger1Monat && decide (2 ≤ monat))`, Beispiel `1 false true`, Zeile in `CORRECTIONS.md`.

### K1-5 `rueckzahlungspflicht`: Änderungen vor der Beendigung zählen mit
`AuszahlungFaellig15.lean:184-188`.
Normtext § 16 Abs 1 Satz 4: „innerhalb von zwölf Monaten **nach** Beendigung des Arbeitsverhältnisses“.
Geprüft wird nur `aenderung ≤ beendigung + 12 Monate`. `rueckzahlungspflicht .auszahlung true false ⟨2026,1,31⟩ ⟨2020,1,1⟩ = .ja`.
Vorschlag: untere Grenze `Datum.lt beendigung aenderung` (den Tag selbst als Lesart nennen), Test.

### K1-6 `erklaerungRechtzeitig`: `nein`, wo der Doc-Text ‚nichts gesagt‘ festhält
`AuszahlungFaellig15.lean:361-373`.
Normtext § 17 Abs 2 Satz 2: „entweder innerhalb der Frist nach dem ersten Satz oder innerhalb von sechs Monaten nach dem Eintritt der Rechtskraft“.
Verfahren 3. 3. 2025, Erklärung 1. 9. 2025, Frist seit 31. 7. 2025: ohne bekannte Rechtskraft `.offen`, mit später eingetretener Rechtskraft 2. 3. 2026 für dieselbe Erklärung `.nein` (`if Datum.le r erklaertAm … else .nein`). Eine während des Verfahrens abgegebene Erklärung als verspätet zu werten, ist eine falsche Auskunft.
Vorschlag: im `else`-Zweig `.offen`, Test genau dieses Falls.

### K1-7 Frage ‚Karenz‘: Pflegekarenz wird übersehen
`Fragen/AbfertigungNeu.lean`, erste Frage: ‚Ohne Kinderbetreuungsgeld sieht § 7 BMSVG für die Karenz keinen Beitrag vor.‘
§ 7 Abs 6 Satz 1: „… oder einer Pflegekarenz nach § 14c AVRAG hat der/die Arbeitnehmer/in Anspruch auf eine Beitragsleistung zu Lasten des Bundes“.
Vorschlag: ‚Elternkarenz‘ in Frage und Antwort, dazu ein Satz zur Pflegekarenz (höchstens fünf Sätze).

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

1. **‚(Bund)‘ still weggelassen** (`BesondereBeitraege7.lean:300-311`). § 6 Abs 3 Satz 2: „Sind vom Arbeitgeber **(Bund)** noch Beiträge … zu leisten …“ (so auch in den Fassungen zum 1. 8. 2009, 1. 2. 2013, 1. 12. 2016, 1. 6. 2018). `nachzahlungAn true true` gibt für jeden Arbeitgeber `arbeitnehmerDirekt`; weder Zitat noch Kopf nennen das Wort. RS0125125 behandelt Satz 2 im Zusammenhang mit der Insolvenz des Arbeitgebers (IESG), also nicht des Bundes: Spannung zwischen Wortlaut und Rechtsprechung. Vorschlag: Eingabe ‚Arbeitgeber ist der Bund‘, sonst `offen`, und Eintrag unter ‚Spannungen‘.
2. **`spaetBerechtigt` vergisst die erste Voraussetzung** (`AuszahlungFaellig15.lean:325-326`). § 14 Abs 5 Satz 5: „**Anspruchsberechtigte Personen**, die ihren Anspruch innerhalb der Frist … nicht geltend gemacht haben“. `spaetBerechtigt false true = .ja` für jeden, auch für Lebensgefährten. Vorschlag: `direktBerechtigt` als Eingabe.
3. **Keine Stichtage.** § 73 Abs 26: § 16 Abs 1 neu gilt „für Beitragszeiträume nach 31. Dezember 2018“; die Fassung zum 1. 6. 2018 hat keine Rückzahlungspflicht und „fünf Werktagen“ statt Bankarbeitstagen. Trotzdem `rueckzahlungspflicht` für 2010 `.ja`. Ebenso ohne Stichtag: `kbgBeitragAnspruch` (§ 73 Abs 31, Geburten vor 1. 3. 2017 nach alter Fassung), `sonderzahlungenInBasis`/`wochengeldBasis` (Abs 39: Versicherungsfälle nach 31. 8. 2022, vor Kundmachung nur mit bewilligtem Antrag nach § 800 Abs 2 ASVG; die zweite Bedingung fehlt auch im Kopf), `freistellungBeitragCent` (Abs 23), `zuweisungAnErtraege` (Abs 26), `bemessung4` (Abs 41, alte Bildungsteilzeit), Todesfall (Abs 13). Vorschlag: Tag als Eingabe, davor `offen`.
4. **Tod: mehr versprochen als der Text** (`Abfertigung.lean:207`, `site/fristen.md:203`). § 14 Abs 5 Satz 6 lässt das Geld nur in die Verlassenschaft fallen, wenn sich **niemand** meldet; wer allein die Frist versäumt, während andere rechtzeitig waren, fordert anteilig von diesen (Satz 5). Die Fristenzeile sagt ‚Das Geld fällt in die Verlassenschaft‘ für jede versäumte Frist. Vorschlag: ‚Meldet sich niemand, fällt es in die Verlassenschaft; sonst nur noch Forderung gegen die, die bekommen haben‘; ‚Als Ehegatte, eingetragener Partner oder Kind mit Familienbeihilfe‘ statt ‚Angehörige‘; `anAngehoerige` in `todesfall` umbenennen oder den Doc-Text ergänzen.
5. **Freie Dienstverhältnisse** (`GeltungBegriffe2.lean:87-119`). § 1 Abs 1a Satz 1 und 2: nur „Die Bestimmungen des 1. und 2. Teiles und § 48 Abs. 1“, und nur für die drei genannten Arten. `geltung true none = .alleTeile` kennt weder freie Dienstverhältnisse noch die Arten, trägt aber `@key p1/abs1a/satz1` und `satz2`. `freieOhne` liest keine Funktion: `freistellungBeitragCent`, `bemessung4`, `vertretungBeizuziehen`, `ablaufNachHemmung`, `beitragsmonate` rechnen auch dort, wo § 1 Abs 1a Z 2 sie ausschließt. Vorschlag: Vertragsart als Eingabe, sonst `@nicht-modelliert`.
6. **`todAuszahlungBis` vor Fristende** (`AuszahlungFaellig15.lean:316-320`). § 14 Abs 5 Satz 4: „nach dem nächstfolgenden Monatsletzten **nach Ablauf dieser Frist**“. Tod 30. 10. 2026: `anspruchRechtzeitig` nimmt die Meldung am 1. 2. 2027 noch an (30. 1. ist Samstag), ausgezahlt wird aber ab dem 31. 1. gerechnet, also bevor die Frist um ist. Vorschlag: vom verschobenen Fristende rechnen (richtig: 28. 2.) oder `offen` zwischen beiden.

## K3: fehlende Prüfung

1. **`@key` ohne oder mit halber Rechnung.** Konstanten: `einhebungsAbsaetze` (`p7/abs8/satz1`), `zinsgarantieAngaben := 7` (Z 1 bis 7), `zustimmungsgeschaefte`, `streitteile`, `beitrittsparteien`, `beitragsEigentum`, `freieOhne`. Halb: `p14/abs5/satz1` ohne „zu gleichen Teilen“ (der Kopf von `Abfertigung` sagt zugleich ‚Aufteilung nicht modelliert‘); `p15/t1` nur die Garantie, nicht der Stichtag der Anwartschaft; `p14/abs3` an `ohneVoraussetzungen` ohne jede Rechnung; `p14/abs2/z4/satz1` ohne Zählbeginn und ohne die Ausnahmen für Verfügungen nach Z 2, Z 3, Abs 2a. Der Kopf von `Abfertigung` nennt Satz 1 bis 4 weiter ‚nicht modelliert‘, obwohl Satz 2 bis 4 jetzt in `beitragsmonate` stehen.
2. **`verfuegungen`, § 14 Abs 4a Satz 2** (`AuszahlungFaellig15.lean:241-244`, `@key p14/abs4a/satz2`): „geringfügigen Beschäftigungsverhältnisses …, das vor diesem Zeitpunkt begründet wurde“ sind zwei Bedingungen, die Funktion hat nur ein `nachEigenpension`. Wer es für einen nicht geringfügigen, vor der Pension begonnenen Job setzt, verliert Weiterveranlagung und Übertragung. Vorschlag: zwei Fälle getrennt eingeben.
3. **Offene Lesarten und fehlende Grenztests.** `mindestNachWechselCent` lässt eine früher übertragene Altabfertigung aus der Garantie fallen; § 24 Abs 1 Schlussteil sagt „erhöht sich der Mindestanspruch“. Die Lesart steht nur in den Annahmen, nicht im Doc-Text, ohne Satz zum Unterschied (dann `offen`). `fristNachBeschluss` rechnet „binnen 14 Tagen nach Zugang“ als `plusTage 14` ohne Fristbaustein, freie Endtage bleiben unverschoben. Tests fehlen für K1-4, K1-5, K1-6.
4. **`@nicht-modelliert p22a`:** ‚Unionsrecht außerhalb des Pakets‘ trägt für Abs 1 und 2, nicht für die österreichischen Regeln in Abs 3 (Veröffentlichung) und Abs 4 (Aufsicht der FMA).

## K4: Text

1. `site/befunde.md:86-90`: ‚Nein, …‘ ohne Frage; ‚Nicht unbedingt: mindestens das Eingezahlte.‘ ist unverständlich; der dritte Punkt beginnt mit ‚Nein‘ auf eine nie gestellte Frage. Besser Aussagesätze: ‚Die Abfertigung kommt nicht am letzten Arbeitstag.‘ / ‚Nicht immer bekommt man mindestens das Eingezahlte.‘ / ‚Beim Sonderwochengeld fehlt ein Halbsatz.‘
2. `site/fristen.md:210-211`: ‚Läuft innerhalb dieser Zeit ein Arbeitsgerichtsverfahren … nach dem Urteil‘; richtig: innerhalb der Frist **eingeleitet**, über für die Abfertigung wichtige Umstände, sechs Monate ab **Rechtskraft**. Die späteren Fristbeginne nach § 14 Abs 4 Z 2 und 3 fehlen.
3. Baum, Frage Monate: ‚oder letzten Auszahlung‘ lässt die Überweisung weg (auch sie setzt neu an). Blatt Übertragung: ‚in eine andere Vorsorgekasse‘ besser ‚in die Kasse des neuen Arbeitgebers oder Ihre Kasse für Selbständige‘.
4. Baum, erste Frage: Wer mit eingefrorener alter Abfertigung gewechselt ist, hat daneben weiter einen Anspruch gegen den Arbeitgeber (§ 47, hier nicht nachgeprüft); das Blatt ‚neu‘ sagt dazu nichts.
5. `site/fehler/bmsvg-7-abs-4-sonderwochengeld.md:26`: ‚Die Absicht der Novelle spricht dafür‘ belegt nur die Anweisung selbst; so formulieren, Materialien nicht gelesen.
6. `eigenmittelMindestCent` (§ 20 Abs 1) und `zufuehrungCent` („mindestens 0,1 vH“) runden den Mindestbetrag ab; aufrunden.
7. `Fragen/AbfertigungNeu.lean`, Modulkopf: ‚steht bei den Fragen zum Krankenstand‘ ist als Wegweiser schwer zu finden; Modulnamen nennen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `geltung` | § 1 Abs 1 bis 2 | Abweichung (K2-5) |
| `freieOhne` | § 1 Abs 1a Z 2 | Liste stimmt, wirkt nirgends (K2-5) |
| `regelwerk`, `anwartschaftsberechtigt`, `anwartschaftCent`, `abtretungWirksam` | §§ 2, 3, 8 | stimmt |
| `beitragAusTagsatzCent`, `kbgBeitragCent`, `freistellungBeitragCent`, `zivildienstArbeitgeber`, `rechtstraegerSchuldet` | § 6 Abs 1a, § 7 | stimmt; Stichtage (K2-3) |
| `wehrdienstSchuldner` | § 7 Abs 1 | stimmt; Ziffern außerhalb § 19 Abs 1 WG werden entschieden |
| `krankengeldBeitrag`, `grundlage4` | § 7 Abs 3, 4 | stimmt |
| `sonderzahlungenInBasis`, `wochengeldBasis` | § 7 Abs 4 | stimmt am Wortlaut; Stichtag (K2-3) |
| `kbgBeitragAnspruch` | § 7 Abs 5 | stimmt; Stichtag (K2-3) |
| `altAbs6aAnwendbar`, `ueberweiser56`, `kbgBeitragZurueck` | § 7 Abs 7, § 73 Abs 41 | stimmt |
| `laufend` | § 6 Abs 1 | Abweichung (K1-4) |
| `jaehrlicherBetragCent`, `jaehrlichFaelligBeiEnde`, `zahlungsweiseAenderbarZum` | § 6 Abs 2a | stimmt |
| `nachzahlungAn` | § 6 Abs 3 | Abweichung (K2-1) |
| `bemessung4` | § 6 Abs 4 | stimmt; Stichtag |
| `auswahlweg`, `informationRechtzeitig`, `einwandRechtzeitig`, `drittelErreicht`, `vertretungBeizuziehen`, `schlichtungsstelleEntscheidet`, `meldepflichtSchlichtung`, `nachzahlungAnBisherigeKasse`, `zwischenveranlagung` | § 9 | stimmt (Beginn der Wochenfrist als Lesart nur im Kopf) |
| `beitrittsfristEnde`, `zuweisungEinzuleiten`, `ablaufNachHemmung` | § 10 Abs 1, 2 | stimmt |
| `fristNachBeschluss` | § 10 Abs 3 | ohne Verschiebung (K3-3) |
| `pflichtangaben`, `kontrahierungszwang`, `ueberpruefungRechtzeitig`, `differenzArbeitgeber` | § 11 | stimmt |
| `beendigungWirksam`, `uebertragungBis`, `nachtragsueberweisung`, `beitragsKasse`, `wechselAufVerlangen` | § 12 | stimmt (`beendigungWirksam` gibt `ja` aus den Bedingungen des § 12 allein) |
| `garantiert`, `mindestanspruchCent` | § 24 Abs 1 | stimmt |
| `mindestNachWechselCent` | § 24 Abs 1 Schlussteil | Lesart (K3-3) |
| `hoeheCent` | § 15 | halb (K3-1) |
| `faelligAm`, `zahlungBis`, `aufschubWirksam`, `ergebniszuweisungNachAufschub` | § 16 | stimmt ab 2019 |
| `rueckzahlungspflicht` | § 16 Abs 1 Satz 4 | Abweichung (K1-5) |
| `zielZulaessig`, `uebertragungNachDreiJahren`, `pensionsAuszahlung` | § 17 | stimmt |
| `erklaerungRechtzeitig` | § 17 Abs 2 | Abweichung (K1-6) |
| `verfuegungen` | § 14 Abs 4a | Abweichung (K3-2) |
| `ohneVoraussetzungen`, `beitragsmonate` | § 14 Abs 2 bis 4 | halb (K3-1) |
| `direktBerechtigt`, `nachTod`, `anspruchRechtzeitig` | § 14 Abs 5 | stimmt, ohne die gleichen Teile |
| `spaetBerechtigt`, `todAuszahlungBis` | § 14 Abs 5 | Abweichung (K2-2, K2-6) |
| `erklaerungFormgerecht`, `anTraegerWeiter`, `zuweisungAnErtraege`, `zuweisungAm` | § 14 Abs 6 bis 9 | stimmt |
| Funktionen in `Vorsorgekasse18` | §§ 18 bis 23, 24 Abs 2 | stimmt; Rundung (K4-6), Konstanten (K3-1) |

## Weitere Fragen des Auftrags

* **stand/:** nur Zugänge, nichts entfernt; alle in den neuen Zeilen zitierten Dokumentnummern stehen in der Datei des BMSVG.
* **Zweites Modell:** `verfuegungen` antwortet anders als `Abfertigung.moeglicheVerfuegungen` (K1-1).
* **Baum:** Der bewiesene Gleichlauf mit dem Modell stimmt, erbt aber K1-1. ‚Jetzt nicht, verloren ist es nicht‘ steht auf Blatt, Seite und Fristen-Seite. Alt gegen neu ist abgegrenzt (K4-4).
* **§§ 15 bis 17 nachgerechnet:** Fälligkeit (10. 6. → 31. 8., Zahlung bis 7. 9.), Aufschub 14 Tage, drei beitragsfreie Jahre, Pensionsauszahlung, Kündigung bis 30. 6. zum 31. 12., Hemmung bis 2. 10.: stimmt.
* **Fristen-Seite:** Dauer, Beginn und ‚24. 12. zählt‘ stimmen; Folgen siehe K1-3, K2-4.
* **Fragen:** Wann am Konto, Mindestbetrag und Lebensgefährte sind gedeckt und verständlich; Frist versäumt (K1-3), Karenz (K1-7).
* **Mutanten:** Nicht nachgeprüft. Die ‚nur bei Karfreitag erreichbaren‘ Zweige von `erklaerungRechtzeitig` liegen neben dem echten Fehler K1-6.

## Rechtsprechung

* Gelesen (gespeicherte Rechtssätze): RS0128484, RS0132120, RS0134053, RS0130115, RS0130236, RS0130779, RS0125125, RS0128627, VfGH G103/2018 und G18/2012, VwGH Ro 2024/08/0002. Die Wiedergaben in den Köpfen passen; RS0130779 widerspricht dem Modell (K1-4).
* Eigene Suche, 11 Abfragen ohne Volltexte: OGH `BMSVG §14` 0, ‚BMSVG Verlassenschaft Abfertigung Todesfall‘ 0, ‚Abfertigung neu Beitragspflicht Wiedereintritt‘ 0, `BMVG` 4, `BMSVG §17` 2, ‚Vorsorgekasse Unterhalt Abfertigung‘ 0, `BMSVG §6` 5, ‚BMSVG Entgelt Abfertigungsbeitrag‘ 0; VfGH Langform 1 (B1101/10, nicht gelesen); VwGH `BMSVG §27` 0 (Normsuche), ‚Sonderwochengeld Mitarbeitervorsorge‘ 0. Keine weitere Entscheidung, die dem Paket widerspricht.

## Werkzeuge

`zitate.py` (online) für die sechs neuen Module mit Zitaten und die Fundseite: OK. `check_sources.sh --ohne-tests`, `kernlogik.py`: OK. `stellen.py --streng`: 0 Fehler, keine BMSVG-Warnung. `hinweise.py`: 0 Fehler. `doppelte-saetze.py`: nichts zum Paket. `stellen.py --bericht`: ohne Nennung nur § 22a.

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation, `site/build.py` nicht ausgeführt, Zeichnung nicht gerendert.
* § 47 (Übertritt), § 27a, BUAG, § 163 ASVG, § 5 KBGG.
* Die 26 VwGH-Treffer zu `BMSVG`; Entscheidungstexte.
* Die alten KBGG-Tagesbeträge 14,53 und 26,60 Euro.
* Materialien.

## Erledigung

Alle 24 Befunde wurden am Normtext geprüft, alle trugen. Die Befunde oben bleiben unverändert stehen.

* **K1-1:** Behoben. `Lage.pensionsfall` ohne Voreinstellung; nach der Pension nur Auszahlung oder Überweisung. Zeile in `CORRECTIONS.md`.
* **K1-2:** Behoben. Der Baum fragt zuerst nach dem Job nach der Pension und hat dafür ein eigenes Blatt.
* **K1-3:** Behoben in Baum, Diagrammseite, Fristen-Seite und Frage: Bei Pension zahlt die Kasse selbst aus.
* **K1-4:** Behoben. Beim Wiedereintritt gilt die Beitragspflicht ab dem ersten Tag. Zeile in `CORRECTIONS.md`.
* **K1-5:** Behoben. Änderungen vor der Beendigung und am Tag selbst zählen nicht (Tag selbst: Lesart).
* **K1-6:** Behoben. Eine Erklärung nach Fristablauf und vor Rechtskraft ist `offen`.
* **K1-7:** Behoben. Die Frage nennt die Elternkarenz, die Antwort auch die Pflegekarenz.
* **K2-1:** Behoben. Außerhalb des Bundes `offen`, Spannung im Modulkopf.
* **K2-2:** Behoben. `spaetBerechtigt` verlangt die Anspruchsberechtigung als Eingabe.
* **K2-3:** Behoben. Vor den Stichtagen `offen` bzw. `none` (neuer Baustein `Grundlagen.Fassungsstichtag`); beim Sonderwochengeld auch die Antragsbedingung.
* **K2-4:** Behoben in der Fristen-Seite und im Doc-Text.
* **K2-5:** Behoben. `geltung` nimmt die Vertragsart; `anwendbar` liest die Ausschlüsse für freie Dienstverhältnisse.
* **K2-6:** Behoben. Die Auszahlung rechnet vom verschobenen Fristende.
* **K3-1:** Behoben. Konstanten ohne Rechnung sind entfernt oder durch Prüfungen ersetzt; Anteil je Berechtigten, Ermittlungsstichtag und Zählbeginn werden gerechnet; § 14 Abs 3 und § 18 Abs 2 sind als nicht modelliert gekennzeichnet.
* **K3-2:** Behoben. Die zwei Fälle des § 14 Abs 4a Satz 2 sind getrennt.
* **K3-3:** Behoben. Die Lesart zum Kassenwechsel steht im Doc-Text mit dem Unterschied der Gegenlesart; die 14 Tage rechnen als Frist mit Verschiebung; die fehlenden Tests sind ergänzt. Die Lesart wurde beibehalten, nicht auf `offen` gestellt.
* **K3-4:** Behoben. Abs 3 und 4 haben eigene Gründe („im Paket noch nicht gerechnet“).
* **K4-1 bis K4-5, K4-7:** Texte geändert.
* **K4-6:** Behoben. Beide Mindestbeträge werden aufgerundet.

Zum Wortvergleich oben: Die Funktionen haben teils neue Signaturen; `fristNachBeschluss` heißt jetzt `vertragNachBeschlussRechtzeitig`.

**Mutation** (`-j 1`, geänderte Funktionen): Erster Lauf 301 Mutanten, 276 gültig, 252 getötet, 24 überlebt. Danach Beispiele ergänzt und die betroffenen Funktionen erneut mutiert: 21 der 24 sind getötet. Die drei übrigen sind gleichwertig: vertauschte Faktoren in `freistellungBeitragCent`, der Austausch zweier gleicher Funktionen (`beitragAusTagsatzCent`, `kbgBeitragCent`) und der Aufrundungsbetrag 9998 statt 9999 in `eigenmittelMindestCent` (der Rest ist immer ein Vielfaches von 25).

**Offen:** ob § 6 Abs 3 Satz 2 außerhalb des Bundes gilt; die Fassungen vor den Stichtagen sind nicht gelesen; § 14 Abs 3 und § 22a Abs 3 und 4 sind nicht gerechnet.
