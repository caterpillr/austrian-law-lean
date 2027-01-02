# Review (zweite, unabhängige Prüfung): K-UAG und Salzburger LT-UAVO (landtag-untersuchung-krnt-sbg)

Gegen die RIS-Volltexte von K-UAG (Gesetzesnummer 20000278) und LT-UAVO (10001125), die K-LTGO (10000212, § 38 `LKT40020585`,
§ 65) und `Landesverfassung/Untersuchung`. Zuerst wurden Gesetz, Fragen und Signaturen gelesen, dann das Modell. Kein Lean-Lauf;
die Gegenbeispiele sind am Code nachgerechnet. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

### 1.1 Enthaltung im Ausschuss ist nicht offen

`KtnUAG/Beweisaufnahme.lean`: `beschlussGueltig`, `enthaltung_entscheidet`, Kopf „Lesarten“, Befund „Enthaltung als Lesart“.

Der Kopf sagt, ob § 65 Abs 2 K-LTGO auf Ausschüsse passt, sei offen. Die Kette steht aber im Text: K-UAG § 10 wendet die K-LTGO an,
soweit nichts anderes bestimmt ist; K-LTGO § 38 Abs 3 (Sitzungen der Ausschüsse) sagt: Für „die Abstimmung“ „gelten § 46 Abs. 3, …
und die §§ 61, 62, 65 bis 67, 69, 78 und 79 sinngemäß“; § 65 Abs 2: „Stimmenthaltung gilt als Gegenstimme.“ Das K-UAG bestimmt zur
Enthaltung nichts anderes. Gegenbeispiel: `beschlussGueltig 10 10 4 3 3 false = true`, nach dem Text kein Beschluss (4 von 10).
`KLTGO/Beschluss` rechnet Enthaltungen bereits fest als Gegenstimmen.

Vorschlag: Parameter `enthaltungZaehlt` streichen, `abgegeben := ja + nein + enthaltung`; § 38 Abs 3 zitieren; Satz
`beschlussGueltig 10 10 4 3 3 = false`; bei `zweiDrittelMehrheit` im Docstring sagen, dass `abgegeben` die Enthaltungen enthält.

## Klasse 2

### 2.1 Stimmen über der Anwesenheit

`beschlussGueltig 36 18 30 0 0 false = true` (30 Ja bei 18 Anwesenden); `zweiDrittelMehrheit 5 3 = true`. Die frühere Prüfung hatte
das gemeldet, ergänzt wurde nur `anwesend ≤ n`. Vorschlag: `ja + nein + enthaltung ≤ anwesend` bzw. `ja ≤ abgegeben`.

### 2.2 `hoechstdauerMonate` neben `verlaengerungZulaessig`

§ 40 Abs 2 erlaubt eine Verlängerung „um höchstens sechs Monate“. `verlaengerungZulaessig false true 3 = true`, aber
`hoechstdauerMonate true = 18`; nach einer Verlängerung um drei Monate sind es höchstens 15. Vorschlag: Parameter
`verlaengerungMonate` (0 bis 6), Ergebnis `12 + verlaengerungMonate`.

### 2.3 `einwendungInFrist 4 = false` (Salzburg § 17 Abs 2)

Der Text („binnen drei Tagen nach Einsichtnahme“) sagt nichts zum Ende an einem arbeitsfreien Tag; Kopf und Docstring sagen „nicht
geprüft“. Die Funktion und der Befund geben für den vierten Tag trotzdem ein festes Nein (etwa bei Einsicht am Mittwoch: dritter Tag
Samstag, vierter Sonntag). Vorschlag nach der Regel zu offenen Fristlesarten: bis 3 ja, danach offen, solange eine Verschiebung das
Ergebnis ändern kann (Eingabe für arbeitsfreies Fristende), sonst nein.

### 2.4 Partei ohne Viertel: drei verschiedene Aussagen

`Fragen/LandtagUntersuchung.lean` (letzte Frage) antwortet „Offen … der Text entscheidet es nicht“, der Satz darunter beweist `= true`,
der Kopf von `SbgLTUAVO/Einsetzung` sagt „nicht offen gelassen“, und `Landesverfassung/Untersuchung` entscheidet denselben Wortlaut
(Art 28 Abs 5 Sbg. L-VG) fest mit ja (`urteilMitTabelle .salzburg`, `parteiEinmal`). Das „auch“ in § 1 Abs 1 Satz 2 hätte neben dem
Viertel sonst keinen Inhalt. Vorschlag: Antwort „Ja“ mit dieser Begründung, Kopf angleichen.

### 2.5 Selbstständiger Wirkungsbereich fehlt (Salzburg)

§ 1 Abs 1: „Zur Untersuchung bestimmter Gegenstände des selbstständigen Wirkungsbereiches des Landes“. Das ist weder Eingabe von
`verlangenMoeglich` noch als Annahme genannt; das Zitat im Kopf beginnt erst danach. Vorschlag: als Annahme in Docstring und
„Nicht modelliert“.

## Klasse 4 (Unschärfen)

* `KtnUAG/Beweisaufnahme`, Befund „Zwei Drittel sind mehr als die Hälfte“: „nicht umgekehrt (zwei von drei gegen eins)“ zeigt keine
  Umkehrung, zwei von drei erfüllen beides. Richtig wäre etwa drei von fünf, mit Satz.
* `KtnUAG/Verlangen`, letzter Punkt „Nicht modelliert“: Der Satz ist unverständlich. Offen ist eher, ob eine nicht befolgte Ladung oder
  eine neuerliche Ladung nach § 21 Abs 2 auf die zwei Ladungen des § 16 Abs 2 zählt.
* `klubverlangenWirksam`: § 1 Abs 2 Satz 2 (das Verlangen ist „ausdrücklich durch den betreffenden Klub zu stellen“) ist nicht als
  Annahme genannt.
* `KtnUAG/Beweisaufnahme`, „Nicht modelliert“: § 9 Abs 1 und 3 handeln nicht vom Rechtsbeistand.

## Ohne Befund

Viertel, Klub und Sperre (§ 1 Abs 1), Mehrheit der Mitglieder und Bedenken (§§ 13, 16), höchstens zweimal, Beugestrafen (§ 44),
Anwesenheit und Zwei-Drittel-Schwelle, Mehrheit nach § 8 Abs 2 LT-UAVO, Übergang Art IV Abs 3 (ausgewiesen). Im Prüfblatt erneut
gelesen: K-UAG §§ 3, 19, 21, 22, 32 und LT-UAVO § 3. Keine neuere Kundmachung in der Gazetteliste (Stand 1. 1. 2027); keine
Verordnungen zu diesen Gesetzen verzeichnet. Keine Datumsrechnung, daher keine Hemmung 2020. Rechtsprechung: Abfrage „K-UAG“ beim
VfGH wiederholt, 0 Rechtssätze (Entscheidungstexte nicht durchsucht).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 Enthaltung | Geprüft: § 38 Abs 3 K-LTGO (`LKT40020585`) verweist für die Abstimmung in Ausschüssen auf § 65; dessen Abs 2 zählt die Enthaltung als Gegenstimme. Parameter `enthaltungZaehlt` gestrichen, Satz `enthaltung_gegenstimme`, Kopf und Befund neu, § 38 im Stand. |
| 2.1 Mehr Stimmen als Anwesende | `beschlussGueltig` und `zweiDrittelMehrheit` weisen unmögliche Zahlen ab; Satz `mehr_stimmen_als_anwesende`. |
| 2.2 Höchstdauer | `hoechstdauerMonate` nimmt die Monate der Verlängerung. |
| 2.3 Einwendungsfrist | `einwendungInFrist` gibt `none` nach dem dritten Tag, wenn dieser arbeitsfrei war. |
| 2.4 Partei ohne Viertel | Antwort ist „Ja“, Satz umbenannt. Im Modulkopf bleibt die Lesart benannt. |
| 2.5 Selbstständiger Wirkungsbereich | Als Annahme in Docstring und „Nicht modelliert“. |
| 4 Beispiel zu zwei Dritteln, „Nicht modelliert“, Klubverlangen, § 9 | Berichtigt. |
| § 16 Abs 3 K-UAG | Als eigene Grundlage für Ladungen genannt; das Ergebnis ist gleich (Nachtrag der Schlussdurchsicht). |
