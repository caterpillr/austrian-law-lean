# Review ZDG: Dienstfreistellung, Krankheit und Strafen (zweiter Bericht)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Umfang: `AustrianLawLean/ZDG/Dienstfreistellung.lean`, `AustrianLawLean/ZDG/Strafen.lean` und die Fragen in
`AustrianLawLean/Fragen/Zivildienst.lean`, die diese Module benutzen. Vorgehen: zuerst Gesetzestext, Fragentexte und Signaturen gelesen und
Antworten und Grenzfälle selbst bestimmt, dann mit dem Modell verglichen. Frühere Fassungen der §§ 16, 19a, 23a, 58, 60, 61 und 66 sowie die
Rechtssätze zu § 19a und § 64 im RIS nachgelesen; die Zitatprüfung für beide Module ist grün.

Urteil: **nicht reif**. Zwei Punkte der Klasse 1 (Übergangsrecht zu § 19a; gerichtliche Strafbarkeit ohne Nichtbefolgung), beide eng
begrenzt und behebbar.

Zahl je Klasse: Klasse 1: 2 · Klasse 2: 8 · Klasse 3: 5 · Klasse 4: 4.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 19a Abs 2, Übergang** (`ZDG/Dienstfreistellung.lean`: Kopf ‚Geltungsbeginn‘, Z. 68 und 69; `abEntlassung`, `entlassen`, Z. 364 bis 372).
   Das Modell gibt `none` für jeden Dienstantritt vor dem 1. Jänner 2019 und verweist auf eine ‚Übergangsregel des § 76c Abs 14, hier nicht
   modelliert‘. § 76c Abs 14 betrifft das Inkrafttreten der Novelle BGBl. I Nr. 28/2000 zum 1. Juni 2000. Die Übergangsregel steht in
   **§ 76b Abs 14**, und sie wendet die neue Regel gerade auf früher Angetretene an: § 19a Abs 2 in der Fassung BGBl. I Nr. 107/2018 gilt für
   sie mit der Maßgabe, „dass Tage der Dienstunfähigkeit vor dem 1. Jänner 2019 in die Dauer einzurechnen sind“; wer vorher schon mindestens
   24 Tage dienstunfähig war, gilt mit Ablauf des ersten Tages einer Dienstunfähigkeit nach dem 31. Dezember 2018 als entlassen.
   Gegenbeispiel: `entlassen ⟨2018, 10, 1⟩ [⟨30, false, false⟩] = none`, auch wenn die 30 Tage 2019 liegen.
   Außerdem ist ‚davor durchgehend mehr als 18 Tage‘ (`NOR40122084`) nur die Fassung ab 1. November 2010; davor galt eine Prognoseregel mit
   24 Tagen und Bescheid (`NOR40068166`).
   Richtig: § 76b Abs 14 zitieren und modellieren (maßgeblich ist, wann die Dienstunfähigkeit eintritt, nicht allein der Antritt). Das
   Prüfblatt nennt § 76c Abs 14 an zwei Stellen und ist mitzuziehen.

2. **§ 58 ohne Nichtbefolgung** (`ZDG/Strafen.lean`, `einordnen`, Z. 157 bis 160).
   `einordnen { musterNichtfolge 0 with vorstrafen := 3, vorsaetzlich := .nein }` ergibt `.gericht58`: null Tage Nichtbefolgung, kein Vorsatz,
   Ergebnis gerichtlich strafbar. Ebenso `einordnen { musterNichtfolge 0 with fuerImmer := .ja }`; mit `fuerImmer := .offen` und null Tagen
   kommt `.offen`. § 58 Abs 1 und Abs 1a verlangen beide, dass er der Zuweisung „nicht Folge leistet“. Bei Abs 1a wird auch der Vorsatz nicht
   gelesen (gerichtliches Nebenstrafrecht, § 7 Abs 1 StGB).
   Richtig: zuerst die Nichtbefolgung prüfen (bei `tage = 0` `.keiner`), bei Abs 1a den Vorsatz mitführen.

### Klasse 2 (fehlende Voraussetzung, unehrlicher Ergebnistyp)

3. **Ablehnen einer Weisung ohne Bezug zum Zivildienst** (`frage_weisung_ablehnen`, `ablehnenDarf`, `straflos_weiter_als_ablehnen`, Befund
   im Kopf Z. 84 bis 86, Eintrag in `site/befunde.md`). Die Antwort lautet fest ‚Nein‘. § 22 Abs 2 Satz 1 verpflichtet aber nur zur Befolgung
   der „dienstlichen Weisungen“, und der im Kopf selbst angeführte Rechtssatz VwGH 90/11/0185 bestimmt die Weisung nach § 22 Abs 2 als
   Befehl, der eine dem Zivildienst entsprechende Dienstleistung erwirken soll. Danach besteht bei einem Befehl ohne jeden Bezug gar keine
   Befolgungspflicht, die abzulehnen wäre. Für die Gegenlesart spricht, dass § 64 Abs 2 Z 5 den Fall als „Weisung“ führt und Satz 3 „nur dann“
   sagt. Zwei vertretbare Lesarten: nicht fest im Code entscheiden, sondern beide nennen (Ausgang offen) und Frage und Befund entsprechend
   fassen.

4. **`ablehnbar_ist_straflos`** (Z. 394 bis 399) gilt nur, weil zwei verschiedene Wortlaute in je ein Feld gelegt sind: § 22 Abs 2 sagt
   „gegen strafgesetzliche Vorschriften verstoßen würde“, § 64 Abs 2 Z 6 „die Begehung einer gerichtlich strafbaren Handlung anordnet“;
   ebenso „unzuständigen Organ“ gegen „unzuständigen Person oder Stelle“. Ob eine Weisung zu einer bloßen Verwaltungsübertretung (abgelehnt
   werden darf sie nach der weiten Lesart) unter Z 6 fällt, ist nicht gesagt. Richtig: die Felder trennen oder die Gleichsetzung als Annahme
   am Satz und im Kopf nennen.

5. **Information als Anspruchsvoraussetzung** (`geburtsAnspruch`, Z. 207 bis 210; `zweiTageZuGewaehren`, Z. 174 bis 176). § 23a Abs 6 Satz 1
   nennt Verlangen, ordentlichen Dienst, Haushalt und Zeitfenster. Die Wochenfrist in Satz 7 ist eine Pflicht ohne genannte Rechtsfolge; das
   Modell macht aus ihrer Verletzung `some false` (Beispiel: Information am 21. April für den 27. April). Das widerspricht der Regel zu
   Ordnungsvorschriften ohne Rechtsfolge. Bei Abs 4a Satz 2 ist die Folge ebenfalls nicht gesagt. Richtig: offen (oder als benannte Lesart mit
   Gegenlesart).

6. **§ 23a Abs 4a, Ausmaß je Dienst** (`zweiTageZuGewaehren`). `tage ≤ 2` prüft nur den einzelnen Antrag; bereits verbrauchte Tage gibt es
   nicht. Zwei Anträge zu je zwei Tagen ergeben zweimal `some true`, obwohl die Freistellung „im Ausmaß von bis zu zwei Tagen“ zusteht (und
   getrennt bzw. stundenweise verbraucht wird). Richtig: Eingabe ‚schon verbraucht‘, oder die Lesart je Anlass ausdrücklich führen.

7. **§ 23b, unbedingt notwendiges Ausmaß** (`sonderfreistellungZulaessig`, Z. 229 und 230). Der Text hat drei Merkmale: dringender Fall,
   „im unbedingt notwendigen Ausmaß“, höchstens eine Woche. Das zweite fehlt: Sieben Tage, wo ein Tag genügt, ergeben `some .ja`, und der
   Docstring sagt, `ja` heiße, die Grenzen seien eingehalten. Richtig: eigene Wertung oder Eingabe der notwendigen Tage.

8. **§ 58 Abs 2 in `verlassen`** (Z. 236 bis 244). Abs 2 hat zwei Ziele: Entziehung „für immer oder dem Einsatz bei einem außerordentlichen
   Notstand“. Parameter `entziehenFuerImmer` und sein Docstring nennen nur ‚die Absicht des § 58 Abs 2‘; wer sich nur dem Notstandseinsatz
   entziehen will und das nach dem Parameternamen mit `false` eingibt, erhält § 61 oder § 63 (`untauglichkeit` führt beides richtig im Namen).
   Zudem sind `entziehenFuerImmer` und `fahrlaessig` Wertungen als `Bool`: ‚nicht festgestellt‘ und ‚nein‘ fallen zusammen. Der Kopf sagt
   unter ‚Nicht modelliert‘, § 58 Abs 2 sei nicht als eigener Tatbestand modelliert, während `verlassen` ihn mit `@key` und eigenem
   Konstruktor führt.

9. **Zwei Fünftel statt Hälfte bei fünf Tagen** (`ungeteilt`, Z. 137; Beispiel Z. 159). `ungeteilt .fuenfTage true = 2`; die Hälfte von fünf
   Arbeitstagen ist 2,5. Die `Nat`-Division rundet still zu Lasten des Zivildienstleistenden, und das Beispiel schreibt die Zahl fest. Nur
   Kommissionsfälle (acht Monate) sind betroffen. Richtig: in halben Tagen rechnen oder die Rundung offen lassen; das gilt auch für die ‚Hälfte
   zu Beginn des siebenten Monats‘.

10. **Sechs Wochen an einem freien Tag** (`taetigeReue`, Z. 258 und 259). Am Ende hängt eine Handlung (sich stellen). Ist der 42. Tag ein
    Sonntag und stellt er sich am Montag, sagt das Modell `false`, also gerichtliche Strafbarkeit. Die Lesart ‚ohne Verschiebung‘ steht im
    Docstring, ein offener Ausgang fehlt; nach der Fristenregel des Projekts gehört er dazu, und die Frist ist von Hand als Zahl gerechnet.
    Dieselbe Frage stellt sich bei `nichtEingerechnet` (siebter Kalendertag), dort teilweise durch die Zumutbarkeit aufgefangen.

### Klasse 3 (schwacher Satz, Lücke in der Verkettung)

11. **§ 70 nur für §§ 60 und 63** (`nachSubsidiaritaet`, Z. 209 bis 212). Der Typ ist `Tatbestand`; für §§ 61, 62, 64 bis 68
    (`Fernbleiben`, `Untauglich`, `weisungsVerstoss`, `rahmen`) gibt es keinen Weg zur Subsidiarität. Das Prüfblatt sagt ‚wirkt auf §§ 60 bis
    68‘. Richtig: Funktionen für die übrigen Ergebnisse oder ‚Nicht modelliert‘.
12. **`reue_fuehrt_zu_60`** (Z. 261 bis 266, Befund Z. 81): Der Satz wertet nur eine `Bool`-Funktion aus; keine Definition verbindet
    `taetigeReue` mit `einordnen` oder `verlassen`. Dass nach § 60 (bzw. § 61) bestraft wird, ist nicht bewiesen.
13. **`frage_zehn_tage`**: ‚davon mindestens fünf am Stück‘ liest sich als Pflicht. § 23a Abs 3 Satz 2 gibt einen Anspruch, die Hälfte
    ungeteilt zu verbrauchen. Richtig: ‚auf fünf davon am Stück haben Sie Anspruch‘.
14. **§ 23a Abs 4 in ganzen Monaten** (`halbeSiebenterMonat`, Z. 142 und 143): Ein Dienst von sechs Monaten und einigen Tagen (Anrechnung)
    hat einen Beginn des siebenten Monats; bei Eingabe der vollen Monate (6) kommt `none`. Richtig: Dienstende als Datum eingeben.
15. **§ 23a Abs 7 Satz 4** (Zeitpunkt ohne Vereinbarung: Ende des letzten Monats) ist weder umgesetzt noch als nicht modelliert genannt,
    obwohl `@key p23a/abs7` an `werktageAusserordentlich` alle vier Sätze deckt.

### Klasse 4 (Unschärfen)

16. `werktage_aufgerundet` beweist nur die untere Schranke (auch ein viel zu hoher Wert erfüllte sie). `ausmass_halb_nur_kommission` belegt
    weder ‚genau‘ noch ‚kürzt nicht für die nach § 7 Abs 2 verkürzten Dienstzeiten‘; beides folgt nur aus dem Eingabeparameter.
17. Kopf `Strafen`, ‚Nicht modelliert‘: ‚für §§ 60 und 64 bis 68 nimmt das Modell das Verschulden als gegeben an‘. Bei § 64 wird der
    Vorsatz sehr wohl gelesen (`weisungsVerstoss`).
18. `geburtsEnde ⟨2027, 5, 1⟩ ⟨2027, 4, 15⟩` liefert den 15. April als letzten Tag einer Freistellung, die erst am 1. Mai beginnt.
19. Prüfblatt: siehe unten (§ 23 und § 10).

## Eigene Rechnung vor dem Vergleich

| Fall | aus dem Wortlaut | Modell |
|---|---|---|
| Fünftagewoche, neun Monate | 10 Tage; Anspruch auf 5 ungeteilt | gleich; Antworttext siehe 13 |
| Acht Monate, Fünftagewoche | 5 Tage; Hälfte 2,5 | 2 (Befund 9) |
| Geburt 1. 3. 2027, Beginn 27. / 28. 4. | ja / nein | gleich |
| Geburt 29. 2. 2028, Beginn 26. / 27. 4. | ja / nein | gleich |
| Erkrankung im Urlaub 3 / 4 Tage | nein / ja | gleich |
| Bestätigung, Beginn 1. 3. 2027, am 8. / 9. 3. | rechtzeitig / verspätet | gleich |
| 24 Kalendertage krank; dienstbedingt ohne Zustimmung | entlassen; zählt nicht | gleich |
| Antritt 2018, Krankheit 2019 | § 76b Abs 14: neue Regel | `none` (Befund 1) |
| 30 / 31 Tage nicht Folge, außerordentlich 8 / 9 | § 63 / § 60 | gleich |
| Drei Vorstrafen, keine neue Nichtbefolgung | kein Tatbestand | § 58 (Befund 2) |
| Tätige Reue am 42. / 43. Tag | ja / nein; 42. Tag ein Sonntag: offen | ja / nein, ohne offen (Befund 10) |
| Weisung ohne Bezug: strafbar / ablehnbar | nein / Lesartfrage | nein / fest nein (Befund 3) |

## Prüfblatt und Rechtsprechung

Drei Abschnitte mit ‚keine Wirkung‘ nachgelesen:

* **§§ 71 bis 75b** (gelesen: §§ 75, 75a, 75b): Die Einordnung trifft für die neuen Regeln zu.
* **§ 23:** Die Einordnung trägt, die Begründung nicht ganz: § 23 Abs 4 regelt das Zivildienstabzeichen, keine Meldung (§ 66 bestraft die
  Verletzung dieser Pflicht).
* **§ 10:** ‚„möglichst“, kein Anspruch‘ deckt nur Abs 3. Abs 4 nennt eine Höchstzeit von fünf Jahren bis zum Antritt als Sorgepflicht der
  Bundesregierung; die Begründung sollte das sagen.

Außerdem ist § 70 zu weit beschrieben (Befund 11) und das Übergangsrecht zu § 19a falsch nachgewiesen (Befund 1).

Rechtsprechung: Die Suche ‚ZDG 1986 §64‘ beim VwGH (Rechtssätze) wiederholt: ein Treffer, 90/11/0185, wie angegeben. ‚ZDG 1986 §19a‘:
20 Treffer; die angeführten Rechtssätze Ro 2022/11/0016 (J02, J06, J10) und Ra 2021/11/0064 (L02) sagen, was der Kopf ihnen zuschreibt.

Nicht geprüft: die Altfassungen der §§ 15, 23b und 23c, die Zitate zum früheren § 60, Entscheidungstexte der Verwaltungsgerichte.

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft.

| Nr | Erledigt |
|---|---|
| 1 | Bestätigt (§ 76b Abs 14). `entlassen` nimmt den letzten Tag der Dienstunfähigkeit und gilt ab 2019 auch für früher Angetretene; Kopf und Prüfblatt berichtigt. |
| 2 | `einordnen`: ohne Nichtbefolgung `.keiner`; § 58 Abs 1a verlangt Vorsatz; Beispiele. |
| 3 | `ablehnenDarf` ist eine `Wertung`, ohne Bezug `offen`; Frage, Befund und Befundeliste verwenden die Verletzung der Menschenwürde. |
| 4 | Gleichsetzung der Wortlaute als Lesart am Docstring genannt. |
| 5 | `geburtsAnspruch`, `zweiTageZuGewaehren`: verspätete Information ergibt `offen`. |
| 6 | Eingabe `verbraucht` (Lesart: zwei Tage je Dienst). |
| 7 | Eingabe `notwendig`. |
| 8 | `verlassen` mit Wertungen, beide Ziele des § 58 Abs 2, Ausgang `offen`; Kopf berichtigt. |
| 9 | `ungeteilt` gibt bei ungeradem Ausmaß `none`. |
| 10 | `taetigeReue` rechnet mit Daten; am freien Tag `offen`. Die Frist des § 15 Abs 2 Z 3 bleibt beim Kalendertag (der Text nennt ihn so, die Zumutbarkeit ist Eingabe). |
| 11 | `nachSubsidiaritaetFern`, `nachSubsidiaritaetUntauglich`; §§ 64 bis 68 unter ‚Nicht modelliert‘. |
| 12 | `nachReueNichtfolge`, `nachReueFernbleiben`; der Satz führt bis zur Bestimmung. |
| 13 | Antwort als Anspruch formuliert. |
| 14 | `halbeSiebenterMonat` nimmt das Dienstende als Datum. |
| 15 | Satz 4 als nicht modelliert genannt, `@key` auf Satz 1 bis 3. |
| 16 | `werktage_hoechstens_aufgerundet` ergänzt. Zu `ausmass_halb_nur_kommission` keine Änderung: der Satz sagt nur die Halbierung. |
| 17 | Kopf berichtigt (§ 64 liest den Vorsatz). |
| 18 | `geburtsEnde` gibt `none`, wenn der Beginn nach dem Dienstende liegt. |
| 19 | Prüfblatt: § 23 Abs 4 (Abzeichen), § 10 Abs 4. |
