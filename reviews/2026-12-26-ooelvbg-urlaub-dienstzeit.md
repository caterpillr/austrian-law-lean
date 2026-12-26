# Review: Oö. LVBG, Dienstzeit, Dienstverhinderung, Urlaub, Pflegefreistellung, Ausbildungskosten

Gegenstand: `OoeLVBG/Arbeitszeit.lean`, `OoeLVBG/Ausbildungskosten.lean`, `OoeLVBG/Dienstverhinderung.lean`,
`OoeLVBG/Freistellungen.lean`, `OoeLVBG/Urlaub.lean`, `Fragen/OoeLandesbedienstete.lean`. Reihenfolge: zuerst Normtexte, Fragen und
Signaturen, eigene Antworten, dann Modell. Kein Lake-Lauf; die Ergebnisse unten stammen aus den bewiesenen Sätzen oder sind von Hand
nachgerechnet.

## Eigene Antworten vor dem Blick auf das Modell (nur Wortlaut)

| Frage | Antwort |
| --- | --- |
| 1: 6 Dienstjahre, 60 Tage krank | ja für Monatsbezug bzw. Monatsentgelt und Kinderbeihilfe (bis 91 Tage); Nebengebühren nennt Abs 1 nicht |
| 2: Tag 100, zweites Dienstjahr | aus § 29 nichts, außer Dienstunfall (Abs 6), Rente (Abs 2), Vordienstzeit (Abs 10) |
| 3: 100 Stunden aus 2026 am 1.1.2029 | 50 Stunden, am 1.1.2030 nichts; Karenz nach MSchG/VKG verschiebt; Unionsrecht (Hinweispflicht) offen |
| 4: GdB 50, 30 Jahre | 240 Stunden, wenn Grundlage nach § 35 Abs 1 und nicht in den ersten sechs Monaten |
| 5: vier Tage krank im Urlaub | nicht angerechnet, mit Mitteilung und Zeugnis, ohne Verschulden und ursächlichen Nebenerwerb |
| 6: unberechtigter Austritt | nicht ganz verloren; vierfache (drittvorangegangenes Jahr: zweifache) Wochendienstzeit als Grundlage |
| 7: Kind 11, erste Woche verbraucht | ja bei Krankheit und gemeinsamem Haushalt, eigenes Kind auch ohne (Abs 9) |
| 8: 14 Stunden | nicht ohne Weiteres; Ausnahmen § 23a Abs 2 und 5, § 23f |
| 9: 30 volle Monate, 6 000 Euro | 3 000 Euro, maßgebend ist das Ausscheiden, nicht die Kündigung |
| 10: 51 am 1.10.2026 | offen (51. Lebensjahr endet mit Ablauf des Stichtags); Dienstalter ab 25 reicht unabhängig davon |
| § 29 Abs 5 und 9 | genau sechs Monate nach Wiederantritt noch Fortsetzung; Jahresende Vortag oder Jahrestag; späte Verständigung: drei Monate danach |
| § 45 Abs 4, Ende 31.12. | 30.6. genügt, 1.7. nicht |
| § 50 | am 12. bzw. 14. Geburtstag nicht mehr |
| §§ 23a, 59 | 13 und 48 Stunden noch zulässig; nach 30 Monaten die Hälfte, nach 60 nichts |

## Ergebnis

Die Staffeln des § 29 Abs 1 bis 3 und 7, die Stufen des § 35, die Verfallstermine, die Sechzigstel, die Grenztage zu § 45 Abs 4 und
§ 50 und die Schwellen der §§ 23a bis 23d stimmen mit den eigenen Antworten überein. Die wörtlichen Gesetzeszitate in den fünf neuen
Modulen stehen so im Text. Funde: zwei der Klasse 1, elf der Klasse 2, drei der Klasse 3, Unschärfen der Klasse 4.

## Funde

### 1. Klasse 1: Nachtschwerarbeit verliert die Durchschnittsgrenze des Abs 1

`OoeLVBG/Arbeitszeit.lean`, `nachtZulaessig` (Zeile 155), `nacht_grenzen`. § 23e Abs 1 gilt für jeden Nachtarbeiter: „darf je
24-Stunden-Zeitraum im Durchschnitt von 14 Kalendertagen acht Stunden nicht überschreiten.“ Abs 2 regelt Nachtarbeiter mit
Nachtschwerarbeit zusätzlich; er ersetzt Abs 1 nicht. Das Modell prüft bei `nachtschwer` nur die Zeiträume mit Nachtarbeit.
Fall: `nachtZulaessig true 480 7000 = true` (so bewiesen), obwohl 7 000 Minuten in 14 Tagen im Schnitt 500 je Tag sind (Grenze
6 720). Behebung: bei Nachtschwerarbeit beide Bedingungen verlangen.

### 2. Klasse 1: Blinde ohne Grundlage des § 35 Abs 1 bekommen nichts

`OoeLVBG/Urlaub.lean`, `erhoehung` (Zeile 137), `ooe_erhoehung_grenzen`. § 35 Abs 3: „Ein blinder Vertragsbediensteter hat jedenfalls
Anspruch auf Erhöhung des Urlaubsausmaßes um 40 Stunden.“ Das Modell verlangt auch hier `grundlage` (Rente oder Bescheid) und den
Nachweis bis zum Stichtag. Fall: `erhoehung false false true 0 = 0`; `erhoehung false true true 80 = 0` ist sogar bewiesen.
Jedenfalls ist es eine nicht genannte Lesart, die zulasten der Bediensteten fest verdrahtet ist. Vorschlag: `blind` allein gibt 2 400,
oder der Fall bleibt offen und steht unter `## Lesarten`.

### 3. Klasse 2: § 80 Abs 6 ist eine Übergangsregel zu § 59, der Kopf verneint sie

`OoeLVBG/Ausbildungskosten.lean`, Kopf „Geltungsbeginn“ (Zeile 27), `ersatz`. Der Kopf sagt: ‚keine Übergangsregel gefunden
(§§ 79 bis 88 und Art XII gelesen)‘. § 80 Abs 6: „Für Ausbildungen, die vor diesem Zeitpunkt begonnen haben, ist § 59 Oö. LVBG in
der Fassung LGBl. Nr. 49/2005 weiterhin anzuwenden.“ (Zeitpunkt: Ablauf des 30. September 2007.) `ersatz` hat keinen Beginn der
Ausbildung. Fall: Ausbildung ab Mai 2007, wegen Zeiten nach Abs 6 am Ausscheiden 2026 erst 40 zählende Monate: Das Modell rechnet
nach neuem Recht. Praktisch selten, die Aussage im Kopf ist aber falsch. Auch das Prüfblatt führt §§ 80 bis 82 nicht.

### 4. Klasse 2: Die zweite Woche gibt es im Modell auch beim verunglückten Kind

`OoeLVBG/Freistellungen.lean`, `weitereWocheMoeglich` (Zeile 103), `Grund.pflege`. § 50 Abs 1 Z 1 sagt „erkrankten oder
verunglückten“, Abs 4 Z 2 nur „erkrankten Kindes“. `Lage` unterscheidet das nicht. Fall: Kind nach einem Unfall, erste Woche
verbraucht: `anspruchRest` gibt eine zweite Woche. Entweder ein Feld für Krankheit und Unfall, oder die weite Lesart im Kopf nennen
und den Unfall offen lassen.

### 5. Klasse 2: Der Kopf datiert die erhöhte Familienbeihilfe falsch

`OoeLVBG/Freistellungen.lean`, Kopf „Geltungsbeginn“ (Zeile 26): ‚Bis dahin … Abs 4 kannte die erhöhte Familienbeihilfe nicht‘
(bis 1. August 2022). Gelesen ist nur die Fassung am 31. Juli 2021. Den Zusatz hat LGBl. Nr. 76/2021 eingefügt (Anmerkung in Abs 4),
die seit 1. August 2021 gilt (wie bei § 42). Für den 1. August 2021 bis 31. Juli 2022 ist der Satz damit falsch. `none` in diesem
Zeitraum bleibt zulässig, die Begründung nicht.

### 6. Klasse 2: § 47 Abs 5 (Zusatzurlaub 40 Stunden) fehlt ohne Hinweis

`OoeLVBG/Urlaub.lean`, `jahresausmass` (Zeile 176), Abschnitt „Nicht modelliert“. § 47 Abs 5 gibt Bediensteten in Gesundheitsberufen
(15 Jahre Tätigkeit, 43. Lebensjahr vor Beginn des Urlaubsjahres vollendet, noch nicht 240 Stunden) „40 Stunden (eine Woche)
Zusatzurlaub“. Fall: Pflegekraft mit 45 Jahren und 16 Berufsjahren: Modell 200 Stunden, Gesetz 240. Die Bestimmung steht nur in
`Freistellungen.lean` als ‚§ 47 (Sonderurlaub)‘.

### 7. Klasse 2: Kein Ausschluss der Vertragslehrer außer in `jahresausmass`

`OoeLVBG/Urlaub.lean`: `ersteMonate`, `nachKaerzung`, `keineAnrechnung`, `verfall`, `ersatzAusmass`, `rueckerstattung`. § 70: „Auf
Ferien und Urlaub der Vertragslehrer ist anstelle der §§ 33 bis 45 dieses Landesgesetzes § 56 des
Landeslehrer-Dienstrechtsgesetzes sinngemäß anzuwenden.“ Fall: Lehrerin an einer Landesmusikschule, `verfall 2026 0 6000 …` und
`ersatzAusmass` antworten nach §§ 42 und 45. Die Fragen 3, 5 und 6 nennen die Annahme ‚kein Vertragslehrer‘ nicht.

### 8. Klasse 2: Der Verfall ignoriert das Unionsrecht und nennt § 42 Abs 1a nicht

`OoeLVBG/Urlaub.lean`, `verfall` (Zeile 244), Kopf; `frage_verfall`. § 42 Abs 1a verlangt bei drohendem Verfall einen Hinweis. OGH
27. 6. 2023, 8 ObA 23/23z, RS0134421: »Der unionsrechtlich gesicherte Urlaubsanspruch kann nicht verjähren, wenn der Arbeitgeber
seiner Aufforderungs- und Hinweispflicht gegenüber dem Arbeitnehmer nicht nachgekommen ist.« Der Rechtssatz betrifft die Verjährung
nach dem UrlG; die Übertragung auf den Verfall nach § 42 ist **Analogie**. Die Antwort ‚Nein, … verfällt die Hälfte‘ gilt jedenfalls
nur unter der Annahme, dass der Dienstgeber aufgefordert und hingewiesen hat (für den unionsrechtlichen Teil). Als Spannung oder
Annahme führen. Die Abfragen der Arbeit zu ‚Oö. LVBG‘ konnten diesen Satz nicht finden.

### 9. Klasse 2: Eine Karenz nach dem ersten Termin lässt die verfallene Hälfte wieder aufleben

`OoeLVBG/Urlaub.lean`, `verfallTermine` (Zeile 239). Ein einziges `karenzTage` verschiebt beide Termine; dass nur Karenzen bis zum
jeweiligen Termin zählen dürfen, steht nirgends. Fall: Karenz 2029 (365 Tage), also nach dem 31. 12. 2028:
`verfall 2026 365 6000 ⟨2029, 6, 30⟩ = some 6000`, obwohl die Hälfte schon verfallen war.

### 10. Klasse 2: `jahresfrist` kennt die Zusammenrechnung des Abs 9 Satz 2 nicht

`OoeLVBG/Dienstverhinderung.lean`, `jahresfrist` (Zeile 237), Tag `@key 10000420/p29/abs9`. „Bei der Berechnung der einjährigen Frist
gilt eine Dienstverhinderung, die innerhalb von sechs Monaten nach Wiederantritt des Dienstes eintritt, als Fortsetzung der früheren
Dienstverhinderung.“ Die Funktion rechnet ein Kalenderjahr ab dem Beginn; „ein Jahr gedauert“ zählt aber die Dauer der
Verhinderungen. Fall: krank 2. 3. bis 1. 4. 2026, wieder ab 1. 9. 2026: `jahresfrist ⟨2026, 3, 2⟩` endet im März 2027, das Jahr ist
dann noch lange nicht erreicht. `istFortsetzung` bildet nur Abs 5 ab (dort nur Krankheit oder derselbe Unfall; Abs 9 Satz 2 jede
Verhinderung, auch nach Abs 7). Unter „Nicht modelliert“ fehlt der Satz.

### 11. Klasse 2: Die Antwort zum 14-Stunden-Tag ist zu eng

`Fragen/OoeLandesbedienstete.lean`, `frage_tagesdienst`. ‚länger nur bei den Tätigkeiten des § 23a Abs 2‘: § 23a Abs 5 lässt bei
außergewöhnlichen Ereignissen „vom Abs. 1 abweichende Anordnungen“ zu, § 23f Abs 2 nimmt Kernaufgaben aus. Der Modulkopf nennt Abs 5
als nicht modelliert, die Antwort behauptet trotzdem ‚nur‘.

### 12. Klasse 2: ‚Nein‘ nach 100 Tagen ohne die Annahme, dass es kein Dienstunfall ist

`Fragen/OoeLandesbedienstete.lean`, `frage_lange_krank`. Beim Dienstunfall gibt dasselbe Modell am Tag 100 `some .offen`
(§ 29 Abs 6), nicht `.nichts`. Die Antwort sollte ‚kein Dienstunfall, keine Rente nach Abs 2‘ nennen.

### 13. Klasse 2: § 45 Abs 2a ist nur für das Austrittsjahr abgebildet

`OoeLVBG/Urlaub.lean`, `ersatzAusmass` (Zeile 273, `@key 10000420/p45/abs2a`), `frage_austritt`. „im drittvorangegangenen
Kalenderjahr das Zweifache der Wochendienstzeit“ kommt im Code nicht vor; Abs 5 (frühere Jahre) steht als nicht modelliert, die
Kürzung der alten Jahre nicht. Wer für 2023 bei Austritt 2026 fragt, liest ‚Vierfache‘. Den Tag begrenzen oder den Teil unter „Nicht
modelliert“ nennen.

### 14. Klasse 3: Der Kopf verspricht `none` vor dem Fassungsbeginn für jede Funktion mit Datum

`OoeLVBG/Urlaub.lean`, Zeile 47; `rueckerstattung` (Zeile 301) nimmt zwei Daten und hat keinen Beginn. Fall:
`rueckerstattung 480 ⟨2015, 7, 1⟩ ⟨2015, 12, 31⟩ false = 480` nach heutigem Abs 4, obwohl damals ein anderer Wortlaut galt (‚im
Vorhinein … schriftlich gemeldet‘). Auch `grundausmass` gibt für 2016 einen Wert. Außerdem ist die Sechsmonatsfrist eine
Rückwärtsfrist mit Handlung: Für ein Ende am 31. 12. 2024 ist der 30. 6. ein Sonntag; ob der 1. 7. genügt, ist nach AGENTS.md als
offene Lesart zu führen oder unter `## Lesarten` zu nennen.

### 15. Klasse 3: Prüfblatt und Dienstverhinderung übersehen Wirkungen anderer Paragraphen

Drei als wirkungslos oder nicht geführte Stellen nachgelesen (§§ 24/25, §§ 38 bis 40 und 43, § 73): §§ 24/25 und § 73 halten.
§ 38 nicht: Abs 1 rechnet beim Übertritt verbrauchten Urlaub an (wirkt auf die Eingabe von § 45), Abs 2 lässt alten Urlaub nach dem
Recht des öffentlich-rechtlichen Dienstverhältnisses verfallen („wenn er auch bei Fortbestand des öffentlich-rechtlichen
Dienstverhältnisses verfallen wäre“), also nicht nach `verfall`. Außerdem fehlt § 30 im Prüfblatt: Abs 3 macht die Kur- und
Genesungsfreistellung zu „eine[r] durch Krankheit verursachte[n] Abwesenheit“, sie zählt also auf die Tage des § 29; der Modulkopf
erwähnt das nicht.

Die wiederholte Judikaturabfrage (‚Oö. LVBG §59‘, VwGH) bestätigt 0 Rechtssätze.

### 16. Klasse 3: Absätze ohne `@key` oder `@nicht-modelliert`

Alle fünf Module tragen `@key`-Tags, aber keinen `@nicht-modelliert`-Tag. Ohne Zuordnung bleiben etwa § 23a Abs 5, § 23f Abs 3,
§ 29 Abs 4 und 10, § 34 Abs 3, 3a und 6, § 42 Abs 1a, § 45 Abs 5 bis 7, § 50 Abs 2, 5, 7 und 8, § 59 Abs 6 bis 8. Nach AGENTS.md 3d
ist das im Gate ein Fehler. `tools/stellen.py` konnte hier nicht prüfen (Gesetzestext nicht im Zwischenspeicher); vor dem Commit mit
Zwischenspeicher laufen lassen.

### 17. Klasse 4: Unschärfen

* `Urlaub.lean`, Lesarten (Zeile 71): ‚51. Lebensjahr vollendet als mindestens der 51. Geburtstag am oder vor dem 30. September‘
  widerspricht `vollendet51` (Geburtstag 1. Oktober: offen).
* Ebenda steht „25 Jahre Dienstalter“ in Gesetzesanführung; im Gesetz steht ‚bei einem Dienstalter von 25 Jahren‘.
* `frage_stichtag_offen`: Annahme Dienstalter unter 25 Jahren fehlt (sonst 240 Stunden).
* `frage_ooe_behinderung`: In den ersten sechs Monaten bleibt § 35 beim Entstehen außer Betracht (§ 33 Abs 3).
* `frage_ausbildung`: Maßgebend ist das Ausscheiden; bei Kündigung nach 30 Monaten zählt die Kündigungsfrist mit.
* `frage_ooe_krank_im_urlaub`: Das ärztliche Zeugnis beim Wiederantritt (§ 41 Abs 2) nennen.
* `anspruchRest`: ‚noch mögliche Minuten im Kalenderjahr‘ gibt bei `verbraucht = 0` nur die erste Woche, obwohl beim Kind zwei
  möglich sind.
* `bemessungsbasis`: Die Beträge müssen für den Zeitraum des ganzen Jahresurlaubs eingegeben werden; der Docstring sagt das nicht
  (nur der Kopf).
* `Dienstverhinderung.lean`: Die Lesart ‚fünf Jahre am Beginn der Verhinderung‘ hat keinen Satz, der den Unterschied zeigt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | behoben: `nachtZulaessig` verlangt den Durchschnitt immer, die Einzelgrenze zusätzlich |
| 2 | behoben: Blinde erhalten 40 Stunden ohne Grundlage und Nachweis (Lesart im Docstring) |
| 3 | behoben: `ersatz` nimmt den Ausbildungsbeginn, vor dem 1. 10. 2007 `none`; Satz `uebergang_2007` |
| 4 | behoben: Eingabe `erkrankt` |
| 5 | behoben: Geltungsbeginn nennt nur die gelesenen Fassungen |
| 6 | behoben: `zusatzurlaub` (§ 47 Abs 5) mit Grenzsatz |
| 7 | behoben: `verfall` und `ersatzAusmass` mit Eingabe `lehrer`; die Rechenhilfen nennen die Voraussetzung im Kopf |
| 8 | behoben: Abschnitt Spannungen mit RS0134421 als Analogie; ohne Hinweis nach dem ersten Termin `none` |
| 9 | behoben: `karenzTage` sind nur Tage vor dem jeweiligen Termin (Docstring) |
| 10 | behoben: `jahresfrist` gibt bei unterbrochener Verhinderung `none`; unter Nicht modelliert |
| 11 | behoben: Antwort nennt § 23a Abs 5 und § 23f |
| 12 | behoben: Annahme kein Dienstunfall |
| 13 | ausgewiesen unter Nicht modelliert und im Docstring |
| 14 | behoben: `rueckerstattung` gibt vor dem 1. 8. 2021 `none`; vorwärts gerechnete Frist als Lesart |
| 15 | behoben: Prüfblatt ergänzt, § 30 Abs 3 in Dienstverhinderung |
| 16 | bearbeitet in der Integration: jede Stelle mit `@key` oder `@nicht-modelliert` |
| 17 | behoben bis auf den fehlenden Satz zur Lesart ‚am Beginn der Verhinderung‘ (die Monate sind Eingabe, es gibt nichts zu vergleichen) |

### Nachtrag nach dem Gate (nicht erneut reviewt)

* `Arbeitszeit`: Jede Funktion nimmt jetzt den Tag des Dienstes und gibt vor dem 1. Jänner 2002 (§ 23f: 1. Dezember 2011) `none`.
* `Urlaub.rueckerstattung`: Die rückwärts gerechneten sechs Monate laufen über `BgldLBG.Grab.mindestensMonateVor`; gehen die
  Zählweisen auseinander, ist das Ergebnis `none`.
