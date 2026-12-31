# Review vergabe-nachpruefung-1: NÖ Vergabe-Nachprüfungsgesetz, Fristen (30. 12. 2026)

Unabhängige Gegenprüfung durch einen frischen Claude-Subagenten. Keine Rechtsauskunft.
Gelesen, in dieser Reihenfolge: Gesetzestext `NÖ-20000628.txt` und `RIS-WEB.md` (Antworten vor Öffnen des Modells), dann `NoeVergNG/Fristen.lean`, `Fragen/VergabeNachpruefung.lean`, `ABGLEICH.md`.
Randfälle am gebauten Modul ausgewertet (`lean --stdin`). `Grundlagen/Fristende` und `LandesVergabe` nicht gelesen; AVG, VwGG und EuFrÜb aus Vorwissen, nicht am Text geprüft.

| Nr. | Klasse | Datei und Deklaration | Gesetz | Modell |
|---|---|---|---|---|
| 1 | 1 | `Fristen.lean`: `entscheidungGewahrt` (`.achtWochen`), `gebuehrenersatzGewahrt` | „Die Frist ist gewahrt, wenn die Erledigung … abgesendet wurde“ steht nur in § 19 Abs 2 (einstweilige Verfügung). § 19 Abs 3, 4 und § 21 Abs 10 sagen nur „zu entscheiden“. | Wendet die Absendung auch auf acht Wochen und drei Wochen an und liefert `ja`; nicht als Lesart genannt. Dort trennen (Zustellung als Lesart, sonst `offen`). |
| 2 | 1 | `Fristen.lean`: Kopf „Modelliert“, Punkt § 17 Abs 7 | Geldbuße steht in § 17 Abs 9, nicht in Abs 2 bis 6; Abs 9 Satz 2 verhängt sie gerade bei verspätetem Antrag (Z 1, 4, 5), wenn eine Rechtswidrigkeit festgestellt wird. | Sagt, die Frist sei nötig, damit „Abs 2 bis 6 (…, Aufhebung, Geldbuße)“ gelten: verspätet wirkt wie „keine Geldbuße“. Abs 9 auch unter „Nicht modelliert“ nennen. |
| 3 | 1 | `Fristen.lean`: `abs7Ende .sonst`, Kopf „Lesarten“ | § 17 Abs 7 Satz 1: „ab dem auf die Zuschlagserteilung folgenden Tag“. Nach § 32 Abs 2 AVG auch lesbar als Ende am Tag, der dem Fristbeginn (Folgetag) entspricht: Zuschlag 2. 3. 2026 → 3. 9. statt 2. 9.; 28. 2. → 1. 9. statt 28. 8. | Entscheidet eine Lesart (3. 9. = `nein`), ohne die Gegenlesart zu nennen oder `offen` zu geben. Der Kopfsatz („beginnt am folgenden Tag und endet am gleichen Tag“) sagt nicht, welcher Tag. |
| 4 | 1 | `Fristen.lean`: `Antragsart.sonst` (kein Bieter, Z 4 oder 5) | Satz 2: „gelten die Abs. 2 bis 6 nur, wenn“ Z 1 (verbliebener Bieter; Z 1, 4, 5) oder Z 2 (Nicht-Bieter, nur Z 1). Wörtlich erfüllt ein Nicht-Bieter mit Z 4/5 keinen Fall; dann gälten Abs 2 bis 6 nie. | Gibt sechs Monate und `ja`. Der Kopf stellt das als Tatsache hin; „Das ist die Lesart“ deckt nur die beiden 30-Tage-Fälle. Gegenlesart nennen oder `offen`. |
| 5 | 2 | `Fristen.lean`: `abs7Ende`, Parameter `mitteilung`, `bekanntgabe` | § 17 Abs 7 Satz 2 knüpft an Mitteilung bzw. Bekanntgabe; was ohne sie gilt, sagt der Text nicht. | Pflicht-`Datum`: „keine Mitteilung/Bekanntgabe“ ist nicht eingebbar (sollte `offen` sein). Späte Mitteilung (1. 10.) gibt am 31. 10. `ja`, acht Monate nach Zuschlag; bei Lesart „neben“ wäre es `nein`, dafür fehlt ein Beispiel. |
| 6 | 2 | `Fristen.lean`: Kopf, „Nicht modelliert“ | § 5 Abs 2 und 3 (Verfahrenshilfe: Frist des Feststellungsantrags beginnt erst mit Zustellung des Bestellungsbeschlusses; § 12 Abs 5 sinngemäß); § 12 Abs 6 (Einbringung bei falsch oder nicht angegebener Behörde). | Beides fehlt und ist nicht genannt; `feststellungsEnde` kann nach Verfahrenshilfe fälschlich als abgelaufen gelesen werden. |
| 7 | 2 | `Fristen.lean`: `mutwillenstrafeImRahmen`; `Fragen`: `frage_noe_mutwillen` | § 20 gilt nur im Nachprüfungs- und im Verfahren über einstweilige Verfügungen, nicht im Feststellungsverfahren; § 35 AVG setzt Mutwillen voraus. | Verfahrensart fehlt in Kopf, Docstring und Frageantwort (die Frage nennt zufällig den Nachprüfungsantrag). |
| 8 | 3 | `Fristen.lean`: Kopf „Lesarten“, „Verschiebung am freien Tag“ (`antragsEnde`, `abs7Ende`) | § 4 Abs 15 verweist auf das AVG; § 33 Abs 2 AVG nennt auch Karfreitag und 24. 12. | Kopf sagt nur § 33 AVG. Tatsächlich `offen` bei Ende am Karfreitag (3. 4. 2026: 4. bis 7. 4.) und 24. 12. 2026 (28. 12.). Grund (Art 5 EuFrÜb als zweite Lesart) nirgends genannt. |
| 9 | 3 | `Fristen.lean`: Kopf („Fristsetzungsantrag beim VwGH“), „Befunde“ | Das Gesetz nennt keine Folge und keinen Fristsetzungsantrag (§§ 19, 21 Abs 10). | Schreibt dem Gesetz eine Folge zu; „Befunde“ sagt „keine Rechtsfolge“. Satz als Außengesetzliches belegen oder streichen. |
| 10 | 3 | `Fristen.lean`: Kopf „Nicht modelliert“ | § 17 Abs 10 verweist auf § 5 VbVG; § 7 Abs 5 ist die Weiterführung als Feststellungsverfahren; § 12 Abs 3 läuft zehn Tage ab Kenntnis. | „Geldbuße nach VStG-Maßstäben“ (falsch); „Rechtsprechung“ nennt § 7 Abs 5 „Wiederaufnahme“; Direktvergabe „eingebbar“ nur, wenn man den elektronischen Weg wählt, was nicht dasteht. |
| 11 | 3 | `Fristen.lean`: Kopf Covid, Docstring `antragsEnde` | keine Aussage im Gesetzestext | „Die Funktionen liefern `none`“ in der Covid-Zeit: `entscheidungGewahrt` liefert dort `ja`, `mutwillenstrafe…` kennt kein Datum; der Satz ist auch verstümmelt. Docstring sagt „vor 2022“, Code prüft 9. 7. 2019. |
| 12 | 3 | `Fristen.lean`: „Befunde“ Punkt 1, Docstring `noe_abs7_bieter_kuerzer`, `noe_mutwillen_deckel` | 30 Tage ab Mitteilung können nach den sechs Monaten enden; Satz 2 regelt nur die Geltung der Abs 2 bis 6. | „ist kürzer“ allgemein, bewiesen an einem Datum; „muss binnen 30 Tagen antragen“ ohne „damit Abs 2 bis 6 gelten“; `…_deckel` entfaltet nur die Definition, steht aber als Schlüsselsatz in der Modultabelle. |
| 13 | 3 | `Fragen`: `frage_noe_feststellung_frist` | § 17 Abs 7: für Nichtigerklärung teils nur 30 Tage. | „Ja, bis 1. März 2027“ ohne Hinweis, dass ein Bieter für die Folgen der Abs 2 bis 6 viel früher antragen muss. |
| 14 | 3 | `ABGLEICH.md`, Zeile § 19 Abs 2 | § 19 Abs 2 | Beruft sich auf ein Beispiel „2. 6. + 10 = 12. 6.“; das gibt es im Modul nicht (nur acht Wochen und § 21). Die Werte für § 12, § 20, § 21 und `noe_…` stimmen mit dem Modell. |
| 15 | 4 | `ABGLEICH.md` (§ 17), `Fragen`: `frage_noe_post_frist` | – | Spalte „Grenzen beidseitig“ bei § 17 Satz 1 und Z 2 ohne Grenzfälle (30. Tag nirgends geprüft); „Bis wann …? Ja“. |

## Gegenprobe (Antworten vor dem Lesen des Modells)

- (a) Zugang Mo 2. 3. 2026: elektronisch 12. 3., Post 17. 3.; 13. 3. bzw. 18. 3. verspätet (§ 12 Abs 1, § 32 AVG). Ende Sa 14. 3. → Mo 16. 3.; Ende 14. 5. (Feiertag) → 15. 5.; Ende So 15. 3. → 16. 3. (§ 33 Abs 2 AVG).
- (b) Kenntnis 31. 8. 2026: rechnerisch 28. 2. 2027 (Sonntag), letzter Tag 1. 3. 2027.
- (c) Verbliebener Bieter: 1. 4. 2026. Nicht-Bieter Z 1: 30 Tage ab erstmaliger Verfügbarkeit der Bekanntgabe. Z 4/5: sechs Monate (offen: Wortlaut „nur, wenn“; 2. oder 3. 9. bei Zuschlag 2. 3.). Ausnahme Abs 8.
- (d) Verfügung 10 bzw. 15 Tage (Absendung genügt), Nichtigerklärung und Feststellung (§ 7 Abs 1 bis 3) acht Wochen ab Einlangen, Gebührenersatz drei Wochen ab Feststehen; keine Rechtsfolge im Gesetz.
- (e) 1 % wären 30.000 €, Höchstbetrag 20.000 €.
- (f) § 5 Abs 2, 3; § 7 Abs 5 (sechs Wochen/sechs Monate); § 12 Abs 3, 4, 6; § 17 Abs 8, 9; § 14 Abs 3; § 20 nur zwei Verfahrensarten; § 23 Abs 1, 2.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | Lesart „Entscheidung = Absendung“ für § 19 Abs 3, 4 und § 21 Abs 10 im Kopf benannt (Abs 2 nennt sie allein). |
| 2 | Kopf korrigiert: Geldbuße steht in Abs 9, nicht in Abs 2 bis 6; Abs 9 Satz 2 unter „Nicht modelliert“. |
| 3 | Gegenlesart (Ende einen Tag später) im Kopf genannt; hier nicht gewählt. |
| 4 | Offene Lesart für Antragsteller ohne Bieterstellung (Z 4, 5) im Kopf genannt; das Modell gibt die Sechs-Monats-Frist. |
| 5 | Offen: Ohne Mitteilung oder Bekanntgabe ist kein Ergebnis gerechnet; Eingabe bleibt Pflicht (nicht geändert, im Kopf so genannt). |
| 6 | § 5 Abs 2, 3 und § 12 Abs 6 unter „Nicht modelliert“ genannt. |
| 7 | § 20 auf Nachprüfungs- und Verfügungsverfahren beschränkt (Docstring, Kopf). |
| 8 | Karfreitag und 24. Dezember im Kopf benannt (`offen` zwischen den Enden). |
| 9 | Fristsetzungsantrag beim VwGH aus Kopf und Befunden gestrichen. |
| 10 | Geldbuße, § 7 Abs 5 (Weiterführung) und Direktvergabe im Kopf korrigiert. |
| 11 | Covid-Satz auf die drei Antragsfristen beschränkt; Stichtag 9. 7. 2019 im Docstring. |
| 12 | Befund und Docstrings: „ist kürzer“ durch das Gemeinte ersetzt (Satz 1 und 2 verschieden). |
| 13 | Frage zu § 17 Abs 7 um den Hinweis auf die 30-Tage-Frist des Bieters ergänzt. |
| 14 | ABGLEICH verweist auf das Beispiel `.zehnTage` (neu im Modul). |
| 15 | Nicht geändert: Grenzfälle des 30. Tages stehen im Beispiel `noe_abs7_bieter_kuerzer` nur am 40. Tag; weitere Grenzfälle offen. |
