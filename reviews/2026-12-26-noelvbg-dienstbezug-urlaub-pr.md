# Review: NÖ Landes-Vertragsbedienstetengesetz, zweite Durchsicht vor dem PR (26. 12. 2026)

Keine Rechtsauskunft.

## Umfang

`AustrianLawLean/NOeLVBG/{Arbeitszeit,Ausbildungskosten,Dienstverhinderung,Laufbahn,Urlaub}.lean` und
`Fragen/NOeLandesbedienstete.lean`. Zuerst Normtext, Fragen und Signaturen, dann das Modell. Die Korrekturen aus
`reviews/2026-12-25-noelvbg-dienstbezug-urlaub.md` wurden am Text und am Code nachgeprüft. Erneut gelesen (im Prüfblatt ‚ohne
Wirkung‘ bzw. nur als Annahme): §§ 3, 25, 49. Zusätzlich § 49 NÖ DPL 1972 (`LNO40083944`). Kein Build; die Gegenbeispiele sind am
Code abgelesen. Klassen: 1 falsches Ergebnis, 2 zu sicher oder unehrlicher Ergebnistyp, 3 fehlende Prüfung, 4 Prosa.

Die Korrekturen zu 1.1 bis 1.3 und 2.1 bis 2.7 des ersten Reviews stimmen mit dem Text überein. Die Korrektur zu 2.8
(`ruhezeit`) hat einen neuen Fehler (1.2).

## Klasse 1

### 1.1 §§ 42 und 60a Abs 6: Hemmung vom 22. März bis 30. April 2020 fehlt

`Ausbildungskosten.verjaehrt`, Kopf ‚Nicht modelliert‘.

§ 2 1. COVID-19-JuBG rechnet diese Zeit in Klagefristen nicht ein; § 42 verlangt die gerichtliche Geltendmachung und verweist auf die
Hemmung nach bürgerlichem Recht. Der Baustein `Grundlagen.HemmungFruehjahr2020` ist im Repository vorhanden (mit OGH 4 Ob 210/23w zu
einer Verjährungsfrist). Die Funktion nimmt Beginne ab 2015 an und gibt mit `gehemmt = .nein` ein sicheres `ja`. Die Notiz ‚nicht
geprüft, als Hemmung eingeben‘ hilft nicht, denn dann kommt nur `none`.

Beispiel: Beginn 1. 6. 2019, Klage am 1. 7. 2022. Modell: `some .ja`. Mit § 2: Ende 11. 7. 2022, also nicht verjährt.

Vorschlag: das Ende über `HemmungFruehjahr2020.ende` (bzw. `enden`, Regel zivilrechtlich) bilden; Beispiele 11. 7. und 12. 7. 2022
sowie ein Beginn im Zeitraum; Kalender `argKalender` statt `kalender2026`.

### 1.2 § 14b Abs 2 Satz 2: Verlängerung der Ruhezeit auch ohne Abs 2

`Arbeitszeit.ruhezeit`, `mindestRuheMinuten`, `ruhezeit_beispiele`.

„Die Ruhezeit ist um das Ausmaß zu verlängern, um das der verlängerte Dienst 13 Stunden überstiegen hat“ steht in Abs 2 und gilt für
den nach Abs 2 verlängerten Dienst. § 14d verlangt sonst elf Stunden. Die Funktion verlängert bei jedem Dienst über 13 Stunden.

Beispiel: 14 Stunden wegen eines außergewöhnlichen Ereignisses (Abs 5), danach 11 Stunden Ruhe. `tagesgrenze … ⟨false, .ja⟩ 840 660`
gibt `eingehalten`, `ruhezeit … 840 660` gibt `verletzt`.

Vorschlag: `ruhezeit` bekommt den Verlängerungsgrund (`Verlaengerung`): Abs 2 verlangt `660 + (minuten - 780)`; sonst 660 sicher
verletzt darunter, und zwischen 660 und dem verlängerten Maß bei einem Dienst über 13 Stunden ohne Abs 2 `offen` (Abs 5 schweigt).
Docstring von `mindestRuheMinuten` auf Abs 2 einschränken.

## Klasse 2

### 2.1 § 54 Abs 4 Satz 1 und 2: ‚kein Jubiläum‘ bei 35 bis 39 Jahren

`Laufbahn.jubilaeum`. Nach § 54 Abs 4 gilt § 49 Abs 5 DPL 1972 sinngemäß: Die Belohnung für 40 Jahre gebührt bei den dort genannten
Ruhestandsfällen schon „nach einer Dienstzeit von mindestens 35 Jahren“; dem steht das Ende des Dienstverhältnisses mit
ASVG-Pension (nicht Berufsunfähigkeit oder Invalidität) gleich. `jubilaeum` mit `dienstjahre := 37` gibt `keinJubilaeum`. Die Notiz
unter ‚Nicht modelliert‘ ändert das sichere Ergebnis nicht.

Vorschlag: für `35 ≤ dienstjahre < 40` `.offen` (oder eine Eingabe ‚Ende mit Pensionsleistung‘ als Wertung: `.ja` → 300 v.H.,
Lesart; `.offen` → offen) und ein Beispiel.

### 2.2 § 14e: Unterschreiten der 35 Stunden ist nicht schon `verletzt`

`Arbeitszeit.wochenruhe`. Abs 2 regelt den Fall, dass die Wochenruhe unterschritten wird, und nennt als Folge die Verlängerung in der
nächsten Woche. `wochenruhe … 2099 0 = verletzt` ist damit zu sicher.

Vorschlag: Unterschreitung bei `fehlbetrag = 0` als `offen` oder eigener Ausgang ‚in der nächsten Woche nachzugewähren‘; ob die
nicht nachgeholte Verlängerung (`fehlbetrag > 0`) verletzt, kann so bleiben. Frage der Lesart im Kopf nennen.

### 2.3 `frage_urlaub_43`: Eintrittsjahr und Kindergartendienst fehlen

Die Antwort ‚Ja‘ nennt Vollbeschäftigung und § 71 Abs 11. Im Jahr der Begründung des Dienstverhältnisses gibt es nur Zwölftel (§ 44
Abs 4: Eintritt am 1. 10. 2027 ergibt 60 Stunden), und für den Kindergartendienst verweist Abs 5 auf § 47 Abs 5 NÖ LBG (nicht
gelesen). Vorschlag: beides in die Antwort (‚nicht im Eintrittsjahr, nicht im Kindergartendienst‘) und in den Docstring von
`jahresstunden`.

### 2.4 `frage_jubilaeum`: Abs 5 fehlt

25 Dienstjahre können Zeiten nach § 7 Abs 4 DPL enthalten. Mit weniger als fünf Jahren beim Land wird erst später ausbezahlt
(`aufgeschoben`, im Modell vorhanden). Vorschlag: ‚ausbezahlt erst nach fünf Jahren Dienst beim Land (Abs 5)‘ ergänzen.

## Klasse 3

* § 3 (Sondervertrag kann abweichen): Das Prüfblatt führt das als Annahme, kein Modul und kein Fragenkopf nennt es. Vorschlag: ein
  Satz im Kopf der Fragen und unter ‚Nicht modelliert‘.
* `Arbeitszeit.nachtarbeit` setzt voraus, dass es sich um Nachtarbeit nach § 14f Abs 1 handelt (regelmäßig mindestens drei Stunden
  zwischen 22 und 6 Uhr). Weder Eingabe noch Annahme. Vorschlag: im Docstring als Voraussetzung nennen.
* § 71 Abs 18 (alte Fassung des Abs 9 für laufende Zuschüsse bei Inkrafttreten von LGBl. Nr. 52/2021) wird nirgends erwähnt;
  `zuschussCent` hat keinen Datumseingang. Vorschlag: im Docstring nennen.

## Klasse 4

* Kopf `Dienstverhinderung`, ‚Geltungsbeginn‘: ‚Die Funktionen … geben vor dem 30. Jänner 2024 `none`‘ stimmt nur für `anspruch` und
  `folge`, nicht für `ergaenzungCent`, `zuschussCent`, `hoeheAmTag`. Kopf `Urlaub` ebenso: `nachKuerzung` und `kuerzendeTage` haben
  kein Jahr. Vorschlag: die betroffenen Funktionen nennen.
* `Arbeitszeit`, erster Befund: ‚Verlängerung nur bei zwei Tätigkeitsarten und mit längerer Ruhezeit‘ übergeht § 14b Abs 5 und
  § 14g. Vorschlag: ergänzen.
* `frage_krankenstand`: ‚danach 40 v.H.‘ ohne Ende. Abs 3 gewährt das „für die gleichen Zeiträume“ (42 Tage), danach nichts aus Abs
  1 bis 3. Auch die Anrechnung nach Abs 10 (frühere Dienstzeiten zählen für die fünf Jahre) gehört in die Antwort.

## Ohne Befund

§ 40 Abs 1 (14. Tag), Abs 2, 3, 5 (als Lesart), 7, 8 und 9; § 60 Abs 1 lit d und Abs 2; § 44 Abs 1 bis 4 samt 1. Jänner; § 60a Abs
1 und 3 an den Grenztagen (Monatsletzter, sechster Geburtstag, 10. 12. 2024); § 54 Abs 2, 7 und 8; § 57 Abs 1 und 2; § 14b Abs 1,
3 und 4; § 14c; § 14f Abs 1 und 2; §§ 25 und 49 (keine weitere Wirkung).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `verjaehrt` rechnet die Tage des Frühjahrs 2020 nach § 2 1. COVID-19-JuBG ein; Beispiele 11. und 12. Juli 2022. |
| 1.2 | `ruhezeit` nimmt die Verlängerung als Eingabe; die verlängerte Ruhe gilt fest nur nach Abs 2, sonst `offen` zwischen elf Stunden und dem Mehr. |
| 2.1 | `jubilaeum` gibt bei 35 bis unter 40 Jahren `offen` (§ 54 Abs 4 mit § 49 Abs 5 DPL). |
| 2.2 | `wochenruhe` gibt bei Unterschreitung ohne Fehlbetrag `offen`. |
| 2.3, 2.4, 4.3 | Antworten der Fragen zu Urlaub, Jubiläum und Krankenstand ergänzt. |
| 3.1 | Sondervertrag nach § 3 im Fragenkopf und unter Nicht modelliert. |
| 3.2, 3.3 | Voraussetzung der Nachtarbeit und § 71 Abs 18 in den Docstrings. |
| 4.1, 4.2 | Köpfe berichtigt. |

Nachprüfung der Korrekturen (dritter Agent): `ruhezeit` bei Abs 2 und Abs 5 zugleich, `jubilaeum` bei feststehendem Verlust ab 35 Jahren und `verjaehrt` bei Fristende am 21. März 2020 nachgebessert.

Schlussdurchsicht: `folge` gab bei kündbaren Bediensteten trotz verletzter Pflicht nach § 58 ein sicheres Ende; RS0125344 betrifft nur
die Frist des § 60 Abs 2, daher jetzt `offen` (Analogie) mit Beispiel. Die Antwort zum Krankenstand beschrieb § 40 Abs 10 falsch: Er
rechnet Dienstzeiten auf die Dauer an, nicht auf die Höhe.
