# Review: EZulG/Einsatzzulage, PrTaxG/Entschaedigung, Fragen/ZulagenBund (p1230-6, frische Prüfung)

Vorgehen: zuerst Gesetzestext und Signaturen, eigene Antworten, dann Modell. Kein Build, keine Änderung am Code.

## Klasse 1 (falsches Rechtsergebnis)

**1.1 `PrTaxG.Entschaedigung.zuschlagCent`, Modulkopf „Offen“, `Fragen.ZulagenBund.frage_pruefung_teilung`**
Das Modell gibt 130 bzw. 20 Cent als Zuschlag für eine Prüfung 2026 aus. § 3 Abs 7 gibt es erst seit BGBl I 227/2022 (die Fassung davor, `NOR40182233`, hat nur Abs 1 bis 6). § 6 Abs 19 Satz 2: „Auf die in der Novelle angeführten Beträge, welche dem Stand des Jahres 1976 entsprechen, ist § 5 Abs. 1 des Bundesgesetzes BGBl. Nr. 314/1976 anzuwenden.“
BGBl. Nr. 314/1976 ist das Prüfungstaxengesetz selbst, nicht eine „Stammfassung von § 5 Abs 1“. 1,30 und 0,20 Euro sind also Grundbeträge nach dem Stand 1976, die nach § 5 Abs 1 erhöht werden. § 6 Abs 10 verwendet dieselbe Formel für Anlage I und nennt ausdrücklich den Valorisierungsfaktor. Der gebührende Betrag ist ein Vielfaches von 1,30 Euro, auch schon am 1. 11. 2022. Die Lesart ist nicht offen. Dass § 5 Abs 1 in seiner Aufzählung nur die Anlagen nennt, ändert nichts, weil § 6 Abs 19 Satz 2 die Anwendung anordnet.
Behebung: in `zuschlagGrundbetragCent` (Stand 1976) umbenennen. Den gebührenden Betrag nicht ausgeben, oder nur mit dem Faktor bzw. dem valorisierten Betrag als Eingabe. Den Absatz „Offen“ und den Satz „Stammfassung“ ersetzen. Die Frageantwort anpassen („Grundbetrag 1,30 Euro, wird wie die Anlagen erhöht; den Betrag 2026 rechnet das Modell nicht“). Ebenso in `PR.md` („Offene Punkte“), `ABGLEICH.md` und `UEBERSICHT.md`. Der Modulkopf sollte auch sagen, dass die Beträge der Anlagen solche Grundbeträge sind.

**1.2 `frage_einsatz_litA`, `frage_vorbereitung_litBC`, Beispiel zu `ergebnis`, Modulkopf `Fragen/ZulagenBund`**
Die Fragen spielen im Februar und März 2026, verwenden aber den Referenzbetrag 3.522,35 Euro, der erst ab 1. 7. 2026 gilt. Von 1. 1. bis 30. 6. 2026 sind es 3.409,83 Euro (Anmerkung zu § 3 Abs 4 GehG, so auch im Kopf von `GehG/Gehaltsschema.lean`). Die Antwort „Der Deckel von 14.089,40 Euro … wird nicht erreicht“ ist für Februar 2026 falsch: Der Deckel war 13.639,32 Euro. Die Ergebnisse 9.000 und 3.000 Euro bleiben gleich. Ein Bezug über 4.546,44 Euro bei lit a ergäbe mit dieser Eingabe aber zu viel.
Behebung: für die Stichtage bis Juni 340983 einsetzen (oder die Daten auf Juli 2026 oder später legen), die Antwort berichtigen und im Kopf beider Module beide Werte mit Zeitraum nennen.

## Klasse 2 (zu sicher oder Bedingung fehlt)

**2.1 `frage_pruefung_teilung`**
Gefragt wird, ob bei einer Schulpflicht-Prüfung „je 60 Euro“ gebühren. Die Antwort lautet „Ja“ und sagt dann, der Zuschlag komme dazu. Nach § 3 Abs 7 erhöht sich die Taxe, es sind also mehr als 60 Euro.
Behebung: „Nein, mehr: die geteilte Taxe von 60 Euro zuzüglich des (valorisierten) Zuschlags“, oder die Frage ohne Schulpflicht-Prüfung stellen.

**2.2 `tagesabzug` und Modulkopf EZulG, „Lesarten“ (§ 5 Abs 3)**
Kopf und Docstring legen fest: „Abzug vom Monatsbezug“, als Gegenlesart nennt der Kopf nur 30 Tage. Die zweite offene Frage, Abzug vom Monatsbetrag der Zulage oder des Zuschlags, steht nur in `PR.md`. Die frühere Fassung (`NOR40048896`) sagt „Monatsbetrages“. Vom Gehalt abgezogen ergäbe ein später begonnener Einsatz eine Gehaltskürzung. „Sache gleich“ in `PRUEFBLATT.md` ist nicht belegt. Abs 3 erfasst außerdem den Gefahrenzuschlag, der Docstring nennt nur den Bezug.
Behebung: beide Lesarten im Kopf nennen. Den Parameter neutral `monatsbetrag` nennen und im Docstring sagen, dass offen ist, welcher Betrag einzusetzen ist. Ein Beispiel mit beiden Eingaben (300000 und 900000) zeigt den Unterschied.

**2.3 `UEBERSICHT.md`**
- Zulage lit a und lit b/c: 14.089,40 Euro ist richtig ab 1. 7. 2026. Von 1. 1. bis 30. 6. 2026 sind es 13.639,32 Euro. Der Stand fehlt in der Zeile lit b/c.
- Es fehlen: in der Vorbereitung nur die Hälfte (§ 3 Abs 1); bei Vertragsbediensteten Monatsentgelt samt Zulagen nach § 8a VBG statt Monatsbezug (§ 2 Abs 2); kein Anspruch bei Krisenvorsorge (§ 1 Abs 4).
- Gefahrenzuschlag: 1.408,94 Euro ist richtig ab 1. 7. 2026 (vorher 1.363,93 Euro).
- Zeile Prüfungstaxe: falsch, siehe 1.1. Streichen oder als „Grundbetrag Stand 1976, wird erhöht“ führen.

## Klasse 3 (Test- und Prüflücke)

**3.1** Die Stichtagsgrenzen sind nicht beidseitig geprüft. `ergebnis` hat kein Beispiel am 1. 1. 2026 (nur 31. 12. 2025 und 1. 2. 2026), `zuschlagCent` keines am 31. 10. und 1. 11. 2022 (nur 31. 12. 2021 und 1. 3. 2026). `PRUEFBLATT.md`, Abschnitt 4, behauptet, der 1. 1. 2026 sei gerechnet. Behebung: die drei Randtage als Beispiele ergänzen.

**3.2** `tagesabzug`: Die Schranken 28 und 31 sind ungeprüft (das Beispiel mit 32 testet `tageOhne > tage`). Behebung: `tagesabzug 300000 1 27 = none`, `… 1 32 = none`, `… 1 28 = some 10714`.

## Klasse 4 (Prosa)

- `frage_einsatz_litA`: „Ja:“ als Antwort auf „Wie hoch“. Die Frage sollte „Beamtin oder Beamter“ sagen (§ 2 Abs 1; für Vertragsbedienstete gilt Abs 2).
- `PRUEFBLATT.md`: § 7 PrTaxG ist die Vollziehungsklausel, nicht „Fassung 2016 … Anspruch in § 1 geregelt“.

## Ohne Fund

Faktoren 3 und 2, Deckel, Hälfte in der Vorbereitung, 40 %, Grenzfall 469.646/469.647 Cent (ab Juli), Ausschluss nach § 1 Abs 1 und 4, lit a ohne Gefahrenzuschlag als „nicht geregelt“, Teilung nach Anzahl mit `none` bei Rest, `runde10` mit seinen drei Sätzen. `PRUEFBLATT.md`: § 4 Abs 1, § 6 und § 7 EZulG („ohne Wirkung“) nachgelesen, zutreffend. Rechtsprechungsabfrage PrTaxG/VwGH wiederholt: 0 Treffer, wie angegeben. Nicht geprüft: Build und Gate, `stand/`, die Anlagen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: `zuschlagGrundbetragCent` (Stand 1976), Kopf mit § 6 Abs 19 Satz 2, Frage und Arbeitsdateien; § 6 (`NOR40250475`) in Kopf und `stand/`. Der erhöhte Betrag wird nicht gerechnet. |
| 1.2 | Behoben: Fragen und Beispiele im ersten Halbjahr 2026 mit 3.409,83 Euro; Deckel 13.639,32 Euro; beide Werte in beiden Köpfen. |
| 2.1 | Behoben: Antwort „Nein, mehr“. |
| 2.2 | Behoben: Parameter `monatsbetrag`, beide Lesarten im Kopf und Docstring, Beispiel mit 3.000 und 9.000 Euro, Prüfblatt berichtigt. |
| 2.3 | Behoben in der Übersichtsdatei: Stände, Vorbereitung, Vertragsbedienstete, Krisenvorsorge; Zeile zur Prüfungstaxe gestrichen. |
| 3.1 | Behoben: Beispiele 1. 1. 2026, 31. 10. 2022, 1. 11. 2022. |
| 3.2 | Behoben: Beispiele mit 27, 28 und 32 Tagen. |
| 4 (Frage lit a) | Behoben: „Beamtin oder Beamter“, ohne „Ja“. |
| 4 (§ 7 PrTaxG) | Behoben im Prüfblatt: Vollziehung. |
