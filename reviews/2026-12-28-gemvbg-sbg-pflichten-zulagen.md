# Review: Salzburger Gemeinde-VBG 2001, Pflichten, Mehrdienst, Zulagen, Wohnung

## Was geprüft wurde und wie

Geprüft: `AustrianLawLean/SbgGVBG/Pflichten.lean`, `Mehrdienst.lean`, `Zulagen.lean`, `Wohnung.lean` und
`AustrianLawLean/Fragen/GemeindedienstSbgPflichten.lean`, dazu das Prüfblatt zum Paket.

* Zuerst nur Gesetzestext, Fragen ohne Antworten und Signaturen gelesen, eigene Antworten und Grenztage bestimmt, dann
  den Code verglichen.
* Die Wortlaut-Zitate in „…“ der vier Module wurden maschinell gegen den konsolidierten Text gesucht: alle gefunden.
* Eine Rechtsprechungsabfrage des Prüfblatts wiederholt (‚GdVBG Slbg 2001 §30‘, VwGH): 0 Treffer, wie angegeben.
* `tools/hinweise.py --nur-fehler`: 0 Fehler. `tools/stellen.py` konnte nicht prüfen (kein Normtext im Zwischenspeicher).
  `lake build` und das übrige Gate wurden nicht ausgeführt; die Gegenbeispiele sind aus den Definitionen abgelesen.

## Funde

### Klasse 1: falsches Ergebnis

**1. Die Ausnahmen des § 35 fehlen.** `Mehrdienst.lean`: `pauseMinuten`, `teilungZulaessig`, `durchschnittEingehalten`,
`schwerarbeitEingehalten`, `untersuchungAbstandEingehalten`.
Wortlaut § 35: Abs 1 „Die §§ 31 bis 33 und 34 Abs. 1 und 2 sind auf die Gemeinde- oder Stadtamtsleiterinnen und -leiter nicht
anzuwenden.“ Abs 2 nimmt unaufschiebbare staatliche Tätigkeiten aus, „soweit“ deren Besonderheiten zwingend entgegenstehen.
Abs 4: §§ 31 bis 34 gelten nicht in Betrieben und im Anwendungsbereich des KA-AZG.
Fehleingabe: Eine Amtsleiterin erhält bei `pauseMinuten ⟨2027,1,1⟩ 400` den Wert `some 30` und bei
`durchschnittEingehalten 6721` den Wert `false`. Beide Regeln gelten für sie nicht. Das Prüfblatt führt § 35 als „keine
Wirkung“; das trifft nicht zu.
Vorschlag: Eingaben für Amtsleitung, Betrieb bzw. KA-AZG und unaufschiebbare Tätigkeit (Wertung). Liegt eine Ausnahme vor,
ein eigener Ausgang ‚nicht anwendbar‘. § 34 Abs 3 bleibt für die Amtsleitung anwendbar.

**2. Kinderzulage: erwerbsunfähiges Kind wird verneint.** `Zulagen.lean`, `gebuehrt`.
Wortlaut § 74 Abs 4: Für ein seit dem Wegfall erwerbsunfähiges Kind „gebührt die Kinderzulage“, wenn die Einkünfte unter der
Grenze liegen.
Fehleingabe: eheliches Kind, keine Familienbeihilfe mehr: `gebuehrt … = some false`, obwohl `erwerbsunfaehigAnspruch` mit
`.ja 0 0 200000` für dasselbe Kind `some .ja` gibt.
Vorschlag: Abs 4 in `gebuehrt` aufnehmen (Ergebnis `Option Wertung`) oder ohne Familienbeihilfe `offen` geben und die
Funktion auf Abs 1, 2 und 5 benennen.

**3. Freizeitausgleich trotz Abgeltung oder Ausschluss.** `Mehrdienst.lean`, `freizeitMinuten` (ebenso `mitteilungBis`,
`ausgleichBis`).
Wortlaut § 70 Abs 4: „Durch die Verwendungszulage nach Abs 1 Z 3 gelten – ausgenommen bei Pflegedienstleiterinnen und
Pflegedienstleitern sowie Verwalterinnen und Verwaltern eines Seniorenwohnheimes – alle Mehrleistungen der
Vertragsbediensteten in zeitlicher und mengenmäßiger Hinsicht als abgegolten.“ (ein Grenzwert kann vorgesehen sein).
§ 92 Abs 7: Die Teilnahme an Empfängen und gesellschaftlichen Veranstaltungen begründet „weder einen Anspruch auf
Freizeitausgleich noch einen Anspruch auf Überstunden- oder Mehrstundenvergütung“.
Fehleingabe: Leiter mit dieser Verwendungszulage, oder eine Stunde Teilnahme an einem Empfang:
`freizeitMinuten ⟨2027,3,3⟩ .ueberstunde false false 60 = some 90`. Das Prüfblatt führt beide Bestimmungen als ohne
Wirkung.
Vorschlag: beide Ausschlüsse als Eingaben (bei Grenzwert `offen`), jedenfalls unter ‚Nicht modelliert‘ und in den
Docstrings nennen.

**4. Günstigere Pausenregel gilt als unzulässig.** `Mehrdienst.lean`, `teilungZulaessig`.
Wortlaut § 32 Abs 2 Satz 2: In Dienstplänen können „abweichende, für die Bediensteten günstigere Festlegungen“ für
Ruhepausen getroffen werden.
Fehleingabe: `teilungZulaessig [45] .ja = .nein`, ebenso `[30, 15]`. Der Kopf nennt Abs 2 als nicht modelliert, die
Funktion sagt trotzdem sicher ‚nein‘.
Vorschlag: Bei Listen, die die Mindestpause enthalten oder übersteigen, `.offen`.

### Klasse 2: fehlende Voraussetzung, zu weit gehende Aussage

**5. Reihung nach § 74 Abs 6 fehlt im Ergebnis; Frage 8 sagt zu sicher ‚Ja‘.** `Zulagen.lean`, `gebuehrt`;
`frage_sbg_kinderzulage_unterhalt`.
Wortlaut: „Für ein und dasselbe Kind gebührt die Kinderzulage nur einmal.“ Vorrang hat, wer die Familienbeihilfe bezieht,
dann wer das Kind im Haushalt hat.
Fehleingabe: Das Kind der Frage lebt beim anderen Elternteil; bezieht dieser die Familienbeihilfe und steht er in einem
Dienstverhältnis zu einer Gebietskörperschaft, gebührt der fragenden Person nichts.
Vorschlag: Eingabe ‚vorrangige Person vorhanden‘; die Frage um ‚niemand anderer hat Anspruch aus einem öffentlichen
Dienstverhältnis‘ ergänzen.

**6. `erwerbsunfaehigAnspruch` sagt ‚ja‘ nach nur notwendigen Bedingungen.** Art des Kindes (Abs 1, 5) und Reihung (Abs 6)
fehlen; der Docstring verweist nur auf die Art. Fehleingabe: uneheliches Kind ohne Haushalt und ohne Unterhalt ergibt
`some .ja`. Vorschlag: `artPasst` einbeziehen oder umbenennen (‚Abs 4 steht nicht entgegen‘).

**7. `gleichgehalten` übergeht § 30 Abs 6.** `Mehrdienst.lean`.
Wortlaut: „Folgende Zeiten gelten jedenfalls nicht als Mehrdienstleistung“.
Fehleingabe: Gleitzeitguthaben innerhalb der Obergrenze mit erfüllten vier Ziffern: `gleichgehalten = some .ja`,
`keinMehrdienst false true false = true`. Vorschlag: die drei Gründe als Eingaben vorschalten.

**8. `ausgleichBis` rechnet 2021 und 2022 nach der Fassung ab 2023.** Der Kopf sagt, außer § 130 Abs 19 gälten die Regeln
des § 30 „erst für Leistungen seit 2023“; die Funktion gibt für 2021 und 2022 trotzdem sichere Tage.
Fehleingabe: `ausgleichBis ⟨2022,3,15⟩ .ueberstunde true = some ⟨2023,12,31⟩`. Die Frist von sechs Monaten lief vor dem
1. Jänner 2023 ab, und laut Prüfblatt kannte die frühere Fassung des Abs 5 keine Erstreckung ins Folgejahr (selbst nicht
nachgelesen). Vorschlag: `none` für Leistungen 2021 und 2022, oder die Übergangslesart begründen und bei abweichendem
Altrecht `offen`; den Kopf angleichen.

**9. § 34 Abs 1 und 2 ohne Anwendungsbedingung.** `durchschnittEingehalten` prüft nicht, ob Nachtarbeit vorliegt,
`schwerarbeitEingehalten` nicht, ob Nachtschwerarbeit (samt Verordnung) vorliegt.
Fehleingabe: eine reine Tagesbedienstete mit 6721 Minuten in 14 Tagen erhält `false` nach § 34. Vorschlag:
`nachtarbeit` bzw. eine Wertung als Eingabe, sonst ‚nicht anwendbar‘.

**10. Befristung: Anwendungsbereich fehlt.** `Pflichten.lean`, `befristungenZulaessig`, `giltAlsUnbefristet`.
Wortlaut § 16a Abs 1: nur Funktionen „gemäß den §§ 43 Abs 1 Z 1 lit e und 51 Abs 3 GdO 2019“; Satz 2: ‚bei Ablauf der
Befristung(en)‘, und dann gilt nur „die Betrauung mit der Leitungsfunktion“ als unbefristet.
Fehleingabe: eine andere befristete Funktion mit `[36, 36]` ergibt `some false`. Für eine Führungsfunktion sagt Satz 2
nichts, `giltAlsUnbefristet false` gibt `true`; die Funktion hat auch keinen Stichtag.
Vorschlag: Eingabe für die GdO-Funktion (sonst `none`), Stichtag und Art der Funktion, Kopf ergänzen.

**11. Grundvergütung: gemietete Wohnungen.** `Wohnung.lean`, `indexZuBeruecksichtigen`.
Wortlaut § 110 Abs 4 Satz 1: Bei Wohnungen nach Abs 2 Z 1 ist die Grundvergütung mit Wirksamkeit der Änderung des
Hauptmietzinses neu zu bemessen; die Indexregel gilt nur für Abs 2 Z 2.
Fehleingabe: von der Gemeinde gemietete Wohnung, Index +11 %: `.ja`; bei +5 % und geändertem Mietzins `.nein`. Weder
Docstring noch Kopf beschränken die Funktion. Vorschlag: Eingabe Z 1 oder Z 2.

**12. Vorschuss ohne Ansuchen.** `Zulagen.lean`, `vorschussZulaessig`. § 108 Abs 1: „auf Ansuchen“. Ohne Ansuchen ergibt
`.ja 600000 300000` dennoch `.ja`. Vorschlag: Eingabe oder ausdrückliche Annahme.

**13. § 78 StPO ungenannt.** `Pflichten.lean`, `leitungMussAnzeigen`. § 19 Abs 3 Satz 2: „Die Anzeigepflicht richtet sich
nach § 78 StPO.“ Weder Eingabe noch Eintrag unter ‚Nicht modelliert‘; `.ja` wirkt abschließend. Vorschlag: im Kopf und
Docstring nennen, dass die Voraussetzungen und Ausnahmen des § 78 StPO nicht geprüft sind.

**14. Ehrengeschenk: nur das Entgegennehmen ist erlaubt.** `Pflichten.lean`, `einordnen`. § 26 Abs 3 erlaubt nur
‚entgegennehmen‘, Abs 1 verbietet auch fordern und sich versprechen lassen. Die Funktion kennt die Handlung nicht; ein
gefordertes Ehrengeschenk ergibt `.ehrengeschenk` (‚annehmen erlaubt‘). Vorschlag: Handlung als Eingabe oder die
Beschränkung auf die Annahme ausweisen.

### Klasse 3: Lücke

**15. § 30 Abs 4a.** `mitteilungBis`, `ausgleichBis`: Bei einem Zeitraum von neun statt drei Monaten sind die sicheren
Daten für Mehrstunden falsch. Der Kopf nennt das als nicht gerechnet, die Signatur nicht. Vorschlag: Eingabe ‚Zeitraum
geändert‘, dann `none`.

**16. Stellen ohne Zuordnung.** Weder `@key` noch `@nicht-modelliert` haben § 23 Abs 1, § 37 Abs 1, 3 und 4, § 109 Abs 1,
§ 110 Abs 1 und 2 (nur Prosa) und § 111 Abs 4 (`heizUndWarmwasser`, `energie` ohne Tag). `tools/stellen.py` wertet einen
Absatz ohne Zuordnung als Fehler.

**17. § 111 Abs 4 ohne Stichtag.** Laut § 130 Abs 19 wurde gerade § 111 Abs 4 zum 1. Jänner 2023 geändert;
`heizUndWarmwasser` und `energie` geben für jede Zeit 70/30 und 65/35, während `anteil` (Abs 2) vor 2023 `none` gibt.

**18. § 113 und die Kinderzulage.** Bei langer Dienstverhinderung bleibt der Anspruch auf Monatsentgelt und Kinderzulage
nur für begrenzte Zeiträume (§ 113 Abs 1). `gebuehrt` sagt dazu nichts, auch der Kopf nicht; das Prüfblatt führt
§§ 112 bis 126 als ohne Wirkung. Vorschlag: unter ‚Nicht modelliert‘ nennen.

### Klasse 4: Prosa

**19.** `untersuchungAbstandEingehalten`: Der Docstring fragt „wieder fällig?“, `true` bedeutet aber ‚Abstand eingehalten‘.

**20.** Kopf von `Mehrdienst.lean` verweist auf `SbgGVBG.Ruhezeit` und `SbgGVBG.Nebengebuehren`; beide Module gibt es in
diesem Stand nicht. Zudem sagt der Kopf nicht, dass § 35 die modellierten §§ 32 und 34 ausschließt.

**21.** `istDienstzeit` stützt sich auf § 28 Abs 1 Z 1; § 28 fehlt in der Zeile ‚Fassung‘, in den Zitaten und als `@key`.

**22.** `platzentgelt`: Der Docstring lässt weg, dass der Mietzins für eine gemeindeeigene Wohnung „erster Qualität“ gilt.

**23.** Kopf von `Zulagen.lean`: § 130 Abs 32 nennt von diesen beiden Paragraphen nur § 108 Abs 6 und das Außerkrafttreten
des § 74 Abs 3. Dass alle Funktionen vor dem 16. Juli 2026 `none` geben, ist eine vorsichtige Modellgrenze, keine Aussage
des Abs 32 über die übrigen Absätze.

## Prüfblatt, Stichprobe ‚ohne Wirkung‘

* § 35: hält nicht (Fund 1).
* § 92: hält nicht, Abs 7 betrifft den Freizeitausgleich (Fund 3).
* § 112: hält; Vorleistung und Abrechnung ändern keinen gerechneten Anteil.

Nebenbei: § 70 Abs 4 (Fund 3) und § 113 (Fund 18) stehen ebenfalls in Bereichen, die als wirkungslos geführt sind.

## Geprüft und richtig befunden

* Alle Grenztage der Tabelle 4 des Prüfblatts stimmen mit der eigenen Rechnung überein (samt Wochentagen).
* Die Antworten der Fragen zu Cousin, dritter Befristung, Geschenk, Sonntag, 1 : 1,5, später Meldung, Ruhepause, später
  Geburtsmeldung, befristetem Vorschuss, Entziehung, Räumungsfrist und beiden Indexfragen stimmen. Einschränkung nur bei
  der Kinderzulage (Fund 5).
* § 16 Abs 3 (Grad, beide Ziffern, Ausnahme), § 19 Abs 4 und 5, § 22 Abs 3 (acht Anlässe), § 30 Abs 1 (vier Ziffern) und
  die Verhältnisse 1 : 1,5 und 1 : 1,25, § 74 Abs 5, 6 (Reihung in `vorrang`), 8 und 9, § 108 (Grenzen 2, 18, 350 %,
  12 Jahre, 4 €), § 109 Abs 4 bis 6, § 110 Abs 3, 5, Schwelle und Rundung in Abs 4, `gueltigAb`.

## Erledigung

Die Funde wurden gegen den Gesetzestext geprüft und wie folgt behandelt.

| Fund | Erledigung |
|---|---|
| 1 | `Mehrdienst.anwendbar` (§ 35 Abs 1, 2, 4) als Voraussetzung von `pauseMinuten`, `durchschnittEingehalten`, `schwerarbeitEingehalten`, `untersuchungAbstandEingehalten` |
| 2 | `Zulagen.gebuehrt` nimmt die Voraussetzung des § 74 Abs 4 als Eingabe `abs4` |
| 3 | `freizeitMinuten`: Eingaben `abgegolten` (§ 70 Abs 4) und `empfang` (§ 92 Abs 7) |
| 4 | `teilungZulaessig`: Eingabe `guenstiger` (§ 32 Abs 2) |
| 5 | `gebuehrt`: Eingabe `vorrangig` (§ 74 Abs 6); die Frage nennt die Annahme |
| 6 | umbenannt in `abs4Voraussetzung`, Docstring nennt, was `gebuehrt` prüft |
| 7 | `gleichgehalten`: Eingabe `ausgenommen` (§ 30 Abs 6) |
| 8 | `ausgleichBis` gibt für Leistungen 2021 und 2022 `none` |
| 9 | Eingaben Nachtarbeit und Nachtschwerarbeit |
| 10 | Eingabe `gdoFunktion`; `giltAlsUnbefristet` mit Stichtag |
| 11 | `indexZuBeruecksichtigen`: Eingabe `gemietet` |
| 12 | `vorschussZulaessig`: Eingabe `ansuchen` |
| 13 | § 78 StPO unter „Nicht modelliert“ |
| 14 | `einordnen` auf angenommene Geschenke beschränkt; Fordern unter „Nicht modelliert“ |
| 15 | Eingabe `geaendert` (§ 30 Abs 4a): Fristen für Mehrstunden dann `none` |
| 16 | `@nicht-modelliert`- bzw. `@key`-Einträge ergänzt |
| 17 | `heizUndWarmwasser` und `energie` mit Stichtag (2023) |
| 18 | § 113 im Docstring von `gebuehrt` und unter „Nicht modelliert“ |
| 19 | Docstring berichtigt |
| 20 | Verweise auf Module, die es nicht gibt, entfernt |
| 21 | § 28 Abs 1 Z 1 zitiert, in der Fassungszeile und mit `@key` |
| 22 | „erster Qualität“ ergänzt |
| 23 | Geltungsbeginn in `Zulagen.lean` genauer gefasst |
