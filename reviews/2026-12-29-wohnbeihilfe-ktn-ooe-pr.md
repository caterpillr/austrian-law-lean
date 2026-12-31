# Gegenprüfung vor dem PR: Wohnbeihilfe Kärnten (K-WBHG §§ 6 bis 9) und Oberösterreich (Verordnung 2012 §§ 2 bis 4)

Stand 29. Dezember 2026. Unabhängig vom früheren Review (`reviews/2026-12-29-wohnbeihilfe-ktn-ooe.md`, erst nach den eigenen Funden gelesen).
Ko = `AustrianLawLean/KtnWBHG/Beihilfe.lean`, Oö = `AustrianLawLean/OoeWBVO/Beihilfe.lean`, Fr = `AustrianLawLean/Fragen/WohnbeihilfeKaernten.lean`. Lean wurde nicht gebaut; die neuen Zahlen sind von Hand gerechnet.

**Ergebnis: nicht reif für den PR.** Zwei Funde der Klasse 1. Beide liegen außerhalb der modellierten Paragraphen (Verordnung nach § 8 Abs 4 K-WBHG, § 23 Abs 4 Oö. WFG 1993) und fehlen auch im früheren Review.

## Klasse 1

### 1.1 Kärnten: Für 2026 gelten andere Einkommensgrenzen als im Modell
* **Text:** Kärntner Wohnbeihilfeverordnung 2026, LGBl. Nr. 72/2025 (Gesetzesnummer 20001003, § 1 `LKT40020742`, in Kraft 1. Jänner 2026), erlassen nach § 8 Abs 4 iVm § 6 Abs 6 K-WBHG: 0 % bis **1.027** Euro, 30 % bis **1.233**, 40 % bis **1.438**, 50 % bis **1.643**, 60 % bis **1.849**, darüber 70 %.
* **Modell:** `zumutbarWohnBK` rechnet mit 1.000/1.200/1.400/1.600/1.800, den Beträgen des Gesetzestexts, und nennt das „Fassung 2026“. Der konsolidierte § 6 Abs 6 wird durch die Verordnung nicht umgeschrieben.
* **Folge:** Jede Wohnbeihilfe und jede Betriebskostenunterstützung mit Einkommen über 1.000 Euro ist falsch (zu niedrig).

| Fall | Modell | richtig |
|---|---|---|
| zumutbar bei 1.500 Euro | 190 | 174,80 |
| `wohnbeihilfe`, Beispiel mit 1.500 Euro | 135 | 150,20 |
| zumutbar bei 1.500 Euro, ein Kind | 100 | 88,60 |
| `betriebskostenunterstuetzung`, Beispiel mit 1.500 Euro | 51,926 | 57,77192 |
| zumutbar bei 2.000 Euro (Fr `frage_ktn_allein_2000`, Beispiel in Ko) | 500 | 475,60 (Ergebnis bleibt „nein“) |

* **Vorschlag:** `t1` bis `t5` auf `1027 + v`, `1233 + v`, `1438 + v`, `1643 + v`, `1849 + v`; Beispiele nach der Tabelle; Grenzbeispiel `zumutbarWohnBK 1027 0 = 0`. Docstring, Kopf (Fassung: die Verordnung mit Fundstelle, die Sätze des § 6 Abs 6 als durch sie ersetzt), Antworttext in Fr (475,60 statt 500 Euro), Eintrag in `stand/` für die Verordnung.

### 1.2 Oberösterreich: ohne Mindesteinkommen keine Wohnbeihilfe
* **Text:** § 23 Abs 4 Oö. WFG 1993 (`LOO40022909`): „Die Gewährung einer Wohnbeihilfe ist unzulässig, wenn der Förderungswerber kein Einkommen (Abs. 5 iVm. § 2 Z 11) über der Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG erzielt“ und auch kein dort genanntes Haushaltsmitglied; Ausnahmen in Abs 6, für Studierende in § 24 Abs 3a, für Schüler, Personen in Berufsausbildung, Präsenz- und Zivildiener in der Verordnung (§ 4 Abs 5). Die Grenze ist 2026 551,10 Euro im Monat.
* **Modell:** `hoehe` kennt die Voraussetzung nicht. Das Beispiel „Vierpersonenhaushalt ohne Einkommen, der Höchstbetrag von 300 Euro greift“ ergibt `.leistung 300`, ebenso jeder Aufruf mit `.ja` oder `.nein` und Einkommen null. Der Kopf verweist nur pauschal auf „Voraussetzungen nach §§ 23 ff.“.
* **Vorschlag:** Pflichtfeld `Haushalt.mindesteinkommen : Bool` (wahr, wenn § 23 Abs 4 erfüllt ist oder eine Ausnahme greift), neuer Ausgang `.keinMindesteinkommen`, vor `zumutbar` geprüft. Das Beispiel ohne Einkommen setzt die Ausnahme ausdrücklich (etwa § 23 Abs 6 Z 1); ein zweites zeigt ohne Ausnahme den neuen Ausgang. Zitat und Norm in `stand/`.

## Klasse 2

### 2.1 Kärnten: Bewilligungen aus 2026 werden ab 1. Jänner 2027 neu bemessen
LGBl. Nr. 95/2026 (kundgemacht 22. Dezember 2026, in Kraft mit dem folgenden Monatsersten, also 1. Jänner 2027): Faktoren 4,30 und 2,70 Euro, Höchstbetrag 540 Euro, 400 Euro je Kind unter sechs. Art. III Abs 3 und 4: laufende Leistungen sind neu zu bemessen. Dazu gelten ab 2027 die Grenzen der Kärntner Wohnbeihilfeverordnung 2027 (LGBl. Nr. 79/2026). Ko und Fr geben einen Monatsbetrag für „Bewilligungen, die 2026 beginnen“, ohne zu sagen, dass er nur für Monate bis Dezember 2026 gilt. `stichtag = 2027` ist richtig `nichtGeregelt`. Vorschlag: den Satz in Kopf, Docstring von `wohnbeihilfe`/`betriebskostenunterstuetzung` und Kopf von Fr aufnehmen; LGBl. 95/2026 und VO 2027 im Kopf nennen (im konsolidierten Stand des K-WBHG noch nicht zu sehen).

## Klasse 3
* 3.1 Prüfblatt: K-WBHG § 10 ist nicht „no effect“. Satz 1 bis 3 regeln die Neubemessung (nicht bei Änderungen des Einkommens) und ab wann der neue Betrag ausbezahlt wird. Als „nicht modelliert“ führen (Ko Kopf nennt § 10 bereits so). § 1 und § 12 sind für die Höhe zu Recht ohne Wirkung; zu § 1 Abs 3 und 4 verspricht das Prüfblatt einen Befund, den es nicht gibt.
* 3.2 Prüfblatt Abschnitt 2 nennt weder die Verordnung nach § 8 Abs 4 K-WBHG noch § 23 Abs 4 Oö. WFG 1993. Nachtragen.
* 3.3 Oö `hoehe`: § 4 Abs 5 (um 50 % verminderte Wohnbeihilfe für Studierende ohne Studienbeihilfe und Schüler) steht nur im Kopf; die Fragen nennen die Annahme nicht (offen aus dem früheren Review).

## Klasse 4
* Oö `HoehenAusgang.neuvermietungZuHoch` und `Wohnung.gemeinnuetzig`: Doc-Kommentare nennen nur 8 Euro, die Grenze ist je nach Zeitpunkt 7 oder 8 Euro.
* Ko `Antrag.kinderUndBehinderte`: Ob ein Kind mit Behinderung einmal oder zweimal zählt, sagt § 6 Abs 7 (2026) nicht („oder … jeweils“); als Lesart nennen. Ab 2027 wird summiert (§ 6 Abs 7a neu).
* Ko: kein Beispiel genau bei 11,66 Euro je m².

## Geprüft ohne Befund
* Alle „…“-Zitate in Ko, Oö und Fr stehen im RIS-Volltext (eigener Textvergleich).
* Kärnten: § 6 Abs 1 bis 4 und 8, § 7 Abs 1 bis 5, § 8 Abs 1, § 9 Abs 7 (fünf Euro selbst zulässig), Höchstbetrag 192,30 Euro.
* Oberösterreich: Gewichte 2,44/3,84/+0,8/+0,5, Sockel 580, Freibetrag 100 (2026), Flächen 45/+15, Sätze 3,70/4,70, Grenzen 7 und 300, Neuvermietung 7/8; 484,80, 148, 68,70, 166,50 nachgerechnet. Ab 2027 neue Fassung (LGBl. Nr. 88/2026), richtig nicht modelliert.
* `wbAusBetrag_bereich`, `ausBetrag_bereich`: Aussage und Docstring decken sich.

## Rechtsprechung
Abgefragt am 29. Dezember 2026:
* Normsuche „Wohnbeihilfe“ (LVwG, VfGH) und „Kärntner Wohnbeihilfegesetz“ (LVwG): 0 Treffer. Die Normsuche trifft nur das Normfeld.
* Volltextsuche „Kärntner Wohnbeihilfegesetz“, „K-WBHG“, „Wohnbeihilfen-Verordnung 2012“ bei LVwG und VfGH: 0 Treffer; beim VwGH nur zwei Treffer zur dritten Suche (Ra 2022/10/0165, Sozialhilfe; Ra 2016/15/0080, Einkommensteuer), nach den Normangaben nicht einschlägig.
* Breite Volltextsuche „Wohnbeihilfe“ (LVwG 680 Treffer, „Wohnbeihilfe UND Wohnungsaufwand“ 154; VfGH 16): in den angesehenen Treffern (Normangaben) Sozialhilfe und andere Länder, vor allem Wien; nicht alle gelesen.
* Justiz, „Wohnbeihilfen-Verordnung“: ein Urteil (LG Linz 32R119/19d), Schadenersatz nach dem Oö. Antidiskriminierungsgesetz; zu den Rechenregeln ergab die angesehene Fundstelle nichts.

Zu den Lesarten (stetige Stufen, Deckelung nach § 6 Abs 1, Fläche bei 11,66 Euro, negativer zumutbarer Aufwand, Neuvermietung vor Deckelung, Pensionsbonus) wurde keine Entscheidung gefunden. Beide Leistungen werden privatwirtschaftlich zugesagt (Kärnten: § 1 Abs 3 K-WBHG), Verwaltungsgerichte sind dafür kaum zu erwarten.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1.1 | behoben | `KtnWBHG.zumutbarWohnBK` mit 1.027 bis 1.849, Beispiele, `frage_ktn_allein_2000`, `stand/K-WBHVO-2026-20001003.json` |
| 1.2 | behoben | `OoeWBVO` `Haushalt.mindesteinkommen`, `.keinMindesteinkommen`, Beispiele, Zitat; § 23 in `stand/` |
| 2.1 | teilweise | Köpfe und Docstring `wohnbeihilfe` nennen Dezember 2026; Docstring `betriebskostenunterstuetzung` nicht |
| 3.1 | offen | Prüfblatt (außerhalb des Repos) führt § 10 weiter als „no effect“; der Kopf nennt die Neubemessung nicht |
| 3.2 | offen | Prüfblatt (außerhalb des Repos) nennt Verordnung 2026 und § 23 Abs 4 nicht |
| 3.3 | behoben | Annahme zu § 4 Abs 5 im Kopf der Fragen |
| Kl. 4, 7/8 Euro | teilweise | `neuvermietungZuHoch` korrigiert; Docstring `Wohnung.gemeinnuetzig` nennt nur 8 Euro |
| Kl. 4, Kind mit Behinderung | behoben | Lesart im Docstring `kinderUndBehinderte` |
| Kl. 4, 11,66 Euro | offen | kein Beispiel genau an der Grenze |
