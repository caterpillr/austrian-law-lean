# Review: Folgen der drei Lesarten der Kinderregel (Hörbehinderung, Issue #868)

Geprüft: die neuen Sätze und der neue Befund in `AustrianLawLean/BBG/Zusatzeintragungen.lean` und `frage_hoeren_zwoelf` in
`AustrianLawLean/Fragen/Behindertenpass.lean` gegen § 1 Abs 4 Z 1 lit c der Verordnung BGBl. II Nr. 495/2013
(`NOR40186879`, Zwischenspeicher). Keine RIS-Abfrage, keine Judikatursuche, kein Gate, keine Mutation; die Module bauen laut
Auftrag. Geändert wurde nur diese Datei.

**Ergebnis:** Keine falsche Rechnung und keine verdrehte Ungleichung. K1: 0, K2: 1, K3: 1, K4: 3.

## Befunde

### 1. K3: Die Antwort behauptet mehr, als `frage_hoeren_zwoelf` beweist

Die Antwort sagt: gilt der Kindersatz für „schwer hörbehindert“ „(allein oder für beide)“, dann „hätte kein Kind unter 14 Jahren
bei irgendeinem Grad diesen Anspruch“. Das vierte Glied des Satzes ist nur `∀ grad` für das Alter 12 und die Lesart `.beide`.
Weder die anderen Alter noch `.nurSchwerHoerbehindert` sind mitbewiesen, obwohl `schwer_unter_vierzehn_unerreichbar` beides
liefert.

Vorschlag für das vierte Glied:
`(∀ l, l ≠ .nurGehoerlos → ∀ alter grad, alter < 14 → hoereintragung l .einschaetzungsverordnung alter grad ≠ .schwerHoerbehindert)`,
bewiesen durch `fun l hl alter grad h => schwer_unter_vierzehn_unerreichbar l hl alter grad h`.

### 2. K2: Die Antwort verschweigt, woran „kein Kind, bei keinem Grad“ hängt

Die Allaussage gilt nur unter zwei Bedingungen, die in diesem Satz der Antwort fehlen.

* **Vorrang von „gehörlos“.** Ohne ihn ist „schwer hörbehindert“ sehr wohl erreichbar: In beiden Lesarten erfüllt ein Kind mit
  90 vH die Schwelle `schwelleSchwer`. Unerreichbar ist die Eintragung nur, weil `hoereintragung` dann `.gehoerlos` ausgibt. Der
  Wortlaut („gehörlos oder schwer hörbehindert“) ordnet keinen Vorrang ausdrücklich an. Befund und Docstring des Satzes nennen
  die Lesart, die Frage nicht.
* **Position 12.02.01.** Nach der Position 643 der Richtsatzverordnung hat ein zwölfjähriges Kind mit 60 vH in jeder Lesart
  Anspruch auf „schwer hörbehindert“. Die Frage nennt 12.02.01 für die Tochter, die Allaussage über alle Kinder aber nicht.

Die Antwort „Offen“ für 12 Jahre und 60 vH stimmt und hängt am Vorrang nicht (60 vH liegt unter 80 vH).

Vorschlag: „… nein; im Modell, in dem „gehörlos“ vorgeht (Lesart), hätte dann nach Position 12.02.01 kein Kind unter 14 Jahren
bei irgendeinem Grad diesen Anspruch.“

### 3. K4: Docstrings ohne „nach Position 12.02.01“

`nurGehoerlos_schwer_gdw`, `beide_nurSchwer_unter_zehn_gdw` und `abweichung_von_nurGehoerlos_gdw` sind nur für
`.einschaetzungsverordnung` bewiesen. Die Docstrings sagen das nicht. Für die Richtsatzverordnung wäre etwa die Obergrenze
„kleiner als die Kinderschwelle“ falsch (dort 70 vH) und eine Abweichung zwischen den Lesarten gibt es gar nicht. Vorschlag: in
allen drei Docstrings „nach der Position 12.02.01“ ergänzen.

### 4. K4: Der Vorrang ist an seiner Quelle nicht als Lesart ausgewiesen

`schwer_unter_vierzehn_unerreichbar` verweist auf „Lesart, `hoereintragung`“. Der Docstring von `hoereintragung` sagt nur
„„gehörlos“ geht vor“, ohne das Wort Lesart (schon vor dieser Änderung). Seit dem neuen Satz hängt ein Ergebnis daran. Vorschlag:
dort „**Lesart**“ ergänzen, mit der Gegenlesart (bei 90 vH bestünden beide Ansprüche) an einem Beispiel, etwa
`schwelleSchwer .beide .einschaetzungsverordnung 12 ≤ 90`.

### 5. K4: Grenze 9/10 bei `nurGehoerlos_ab_zehn_wie_erwachsene` nicht gezeigt

Der Satz sagt, ab 10 Jahren ändere sich nichts. Kein Satz und kein Beispiel zeigt, dass sich mit 9 Jahren etwas ändert.
Vorschlag: `hoereintragung .nurGehoerlos .einschaetzungsverordnung 9 85 ≠ hoereintragung .nurGehoerlos .einschaetzungsverordnung 14 85`
(`by decide`).

## Geprüft ohne Fund

* **Alterslesart:** unter 10 vollendete Jahre und 10 bis 13 vollendete Jahre passen zum Wortlaut; sie ist bei `kinderschwelle`
  als Lesart ausgewiesen.
* **Sätze und Docstrings:** Die Bereiche stimmen an beiden Enden (50 bis unter 90 bzw. 80 vH; 80 bis unter 90 vH). Die drei
  Lesartenpaare sind durch `beide_nurSchwer_unter_zehn_gdw`, `beide_wie_nurSchwer_ab_zehn` und
  `abweichung_von_nurGehoerlos_gdw` abgedeckt, ab 14 Jahren durch `ab_vierzehn_gleich`.
* **Vorrang und die übrigen Aussagen:** Die Wirkungslosigkeit von 10 bis 13 Jahren (`nurGehoerlos`) und der Gleichlauf von
  `.nurSchwerHoerbehindert` und `.beide` ab 10 Jahren hängen nicht am Vorrang, denn dort sind schon die Schwellen gleich.
* **Weitere Lesarten:** Aus dem Wortlaut ergibt sich neben den drei Bezügen keine naheliegende vierte. Eine Aufteilung (90 vH für
  die eine, 80 vH für die andere Eintragung) hat im Satzbau keinen Anhalt, weil beide Halbsätze nur nach dem Alter trennen.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Klasse 3) | `frage_hoeren_zwoelf`: viertes Glied spricht über beide anderen Lesarten, jedes Alter unter 14 und jeden Grad. |
| 2 (Klasse 2) | Antwort nennt die Position 12.02.01, den Vorrang von „gehörlos“ als Lesart und die Richtsatzverordnung. |
| 3 (Klasse 4) | „nach der Position 12.02.01“ in den drei Docstrings ergänzt. |
| 4 (Klasse 4) | Docstring von `hoereintragung` nennt den Vorrang als Lesart; `gehoerlos_vorrang_beispiel` zeigt den Unterschied. |
| 5 (Klasse 4) | Gegenbeispiel mit 9 Jahren und 85 vH zu `nurGehoerlos_ab_zehn_wie_erwachsene`. |
