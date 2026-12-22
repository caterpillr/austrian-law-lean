# Review EO Paket 23 (§§ 438–453), PR #1241

## Befunde

1. **Klasse 1 (falsches Recht), § 502 Abs 8 EO, alle §§ 438–453** (`EO/Rechtshandlung438.lean:443` `voraussetzungen438`, `:350` `Zeitpunkt438`; `EO/Anfechtungsgruende439.lean:439` `anfechtbar439`, `:678` `verbuecherung439_beispiel`, `:596` `z1_z2_grenzen439`): Das Übergangsrecht fehlt ganz. Wortlaut (Zwischenspeicher, GF 22. 12. 2026): „Die Bestimmungen des Fünften Teils (Anfechtung) sind auf Rechtshandlungen nach dem 30. Juni 2021 anzuwenden.“ Das Modell gibt für Handlungen von 2016 und 2017 `besteht` bzw. `ja` und beweist das in Sätzen (etwa Handlung 2. 3. 2017, Anfechtung 2. 3. 2026).
   **Richtig:** Liegt der maßgebliche Tag der Rechtshandlung (bei Unterlassungen nach RS0050284) vor dem 1. 7. 2021, ergeben die §§ 438 ff `nichtGeregelt` (dann gilt das frühere Recht, AnfO, nicht modelliert). Grenztage 30. 6. 2021 (nein) und 1. 7. 2021 (ja) als Sätze. Der Tag der Klage ist unerheblich. Bei noch nachholbarer Unterlassung die Grenze bewusst behandeln. Die Beispiele mit Handlungen vor dem 1. 7. 2021 umdatieren oder als Altfall ausweisen. Zu ändern sind außerdem: die Funktionen außerhalb von `anfechtbar439`, die eine Rechtsfolge nach §§ 438 ff geben (mindestens Modulkopf mit ausdrücklicher Annahme „Rechtshandlung nach dem 30. 6. 2021“), das Zitat samt `@key` und Stand, der Paketbericht.
   **Folgetexte, die ebenfalls falsch bzw. schief sind:**
   * `Anfechtungsfolgen447.lean:110` („Anfechtungsordnung, die nicht mehr gilt“) und `:538` (`Lesart452.anfechtungsordnung`: „die gibt es nicht mehr“, „die Ausnahme greift nie“): Für Rechtshandlungen bis 30. 6. 2021 gibt es weiterhin Ansprüche nach altem Recht. Die Wortlaut-Lesart des § 37 Abs 5 IO ist also nicht leer.
   * `stand/AnfO-10001734.json`: Notiz „nur zum Wortlautvergleich zitiert“ um die Weiteranwendung auf Altfälle ergänzen.
   * Rechtssätze zur AnfO: Sie sind für Altfälle unmittelbar einschlägig. Der Wortlautvergleich für die Fortgeltung steht in den Modulköpfen; bei § 32 IO gegen § 4 Abs 2 AnfO weicht das alte Recht ab.

2. **Klasse 2 (unehrlicher Ergebnistyp), § 446** (`EO/Anfechtungsbefugnis443.lean:272` `begehrenWahrt446`, Doc „fehlende Angaben … `nein`“): Fehlt Umfang, Weise oder Individualisierung, ist das Ergebnis `nein` (Frist nicht gewahrt). § 446 nennt keine Rechtsfolge. RS0050715 und RS0050318 sprechen vom richtigen Begehren bzw. der bloßen Feststellung, RS0005133 von der Individualisierung für die Zuständigkeit zur einstweiligen Verfügung, keiner von der Fristwahrung bei unvollständigen, verbesserbaren Angaben. **Richtig:** `offen` für fehlende Angaben; `nein` nur für das bloße Unwirksamkeitsbegehren. Ob die fehlende Bestimmtheit verbesserbar ist (§§ 84, 85 ZPO), habe ich nicht am Text geprüft.

3. **Klasse 2 (klein, vertretbar anders), § 444 Abs 1 Satz 1** (`EO/Anfechtungsfrist444.lean:245` `vollstreckbarkeit444`): Vollstreckbar vor der Zustellung der Mitteilung ergibt `nein`, auch wenn die Vollstreckbarkeit erst nach der Kenntnis eintrat. Den Bezugszeitpunkt von „noch nicht vollstreckbar“ nennt der Text nicht (das sagt der Modulkopf selbst und gibt für „nach der Zustellung“ `offen`). **Richtig:** zwischen Kenntnis und Zustellung ebenfalls `offen`, oder die Lesart „Zeitpunkt der Mitteilung“ ausdrücklich nennen und mit Satz belegen.

4. **Klasse 4 (Prosa/Bezeichnung), § 444 Ende am freien Tag** (`EO/Anfechtungsfrist444.lean:125` `bisEnde444`, Kopf zu RS0050744 und Spannung): RS0050744 (wörtlich gelesen) sagt Klagefrist, Fallfrist, Hemmung und Unterbrechung analog §§ 1494 ff ABGB. Zur Verschiebung des Endtags sagt er nichts. Der Kopf nennt das „Folgerung“, die Sicht heißt aber `rechtsprechung`, und Beispiele wie `freier_tag439_beispiel` legen „nach der Rechtsprechung … `besteht`“ fest. Die Folgerung ist vertretbar (Frist des materiellen Rechts, keine Verfahrensfrist), der Rechtssatz allein trägt sie nicht. **Richtig:** Sicht und Docstrings als „Lesart Verschiebung (Folgerung aus RS0050744)“ bezeichnen.

### Antworten auf die Zusatzfragen

* **1 Übergangsrecht:** Befund 1.
* **2 `gegenNachfolger38`:** Kein Verstoß, **`besteht` behalten.** Der Satz lautet: „die … begründete Anfechtung [ist] nur zulässig: wenn …“. Die Begründetheit gegen den Vorgänger ist Eingabe, die Z 1 bis 3 zählen die Fälle der Zulässigkeit auf. Gefragt ist nur die Zulässigkeit gegen den Nachfolger, und darüber hinaus lässt der Text nichts offen. Die Projektregel sagt selbst „offen, soweit der Text nicht mehr sagt“. Der Docstring trägt das. `ausgeschlossen` bei unbegründeter Anfechtung gegen den Vorgänger ist ebenfalls richtig.
* **3 § 444:** Sechs Monate ab Vollstreckbarkeit, fällig vor Ablauf, Zustellung (nicht Einlangen) vor Ablauf, Hemmung verkürzt nie, Abs 3: in Ordnung bis auf Befunde 3 und 4. Grenztage beidseitig vorhanden.
* **4 §§ 439–442:** Zehn, zwei, zwei, ein Jahr (Z 1–4) und zwei Jahre (§ 440), Kenntnis gegen Kennenmüssen, Beweislast der Z 3, Z 2 in § 440 Z 2 Satz 2 und § 441 stimmen mit dem Text. Keine Vermengung mit §§ 28–31 IO. Die zwei Lesarten zum Bezugstag des § 32 Abs 2 IO sind tragfähig und ohne Voreinstellung. Eine dritte (Tag der Anfechtung anstelle der Eröffnung) ließe sich ebenso vertreten; dass „keine Textstelle sie trägt“, ist eine Wertung. Kein Befund.
* **5 §§ 443, 445, 446:** in Ordnung bis auf Befund 2.
* **6 §§ 447–453:** Abs 3 vor Abs 2 als Sonderregel vertretbar und im Kopf genannt. Die Begrenzung durch die Forderung in Abs 2 und § 448 ist als Folgerung ausgewiesen. §§ 449–452 in Ordnung. § 453 Abs 1: beide Lesarten tragfähig (RS0050402 zum alten Wortlaut), ohne Wahl `offen`.
* **7 `stand/AnfO`:** Entspricht der Praxis (viele `ausser_kraft`-Einträge ohne Hash, etwa EO § 200a, UniStG, AlVG § 26). `hash_ausschluss_art` und die Seitenzählung behandeln sie als aufgehoben; sie zählen nicht als „erfasst“ mit Hash. Keine Verfälschung nach dem Code. Seiten habe ich nicht erzeugt.
* **8 § 37 Abs 5 IO, § 43 Abs 1 Z 1 EPG:** **Nicht als Redaktionsfehler eintragen.** Beide Verweise haben für Altfälle (§ 502 Abs 8) weiter einen Gegenstand. Die Verweisregel „erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen“, die in der EO-Gesamtfassung steht (Abs 13), gehört zu einer Novelle mit Inkrafttreten 1. 3. 1992 und gilt für die GREx nicht. Ob die GREx selbst eine solche Klausel hat, steht nicht in der Gesamtfassung der EO; nicht geprüft. Für eingetragene Partner und neue Handlungen ist die Lücke praktisch klein (§ 439 Z 3 nennt sie, § 32 IO über § 43 Abs 1 Z 8 EPG).
* **9 Häufige Fehler:** außer Befunden 1 bis 3 nichts gefunden.

## Werkzeuge

* **stellen** (`--streng`, fünf Module): 31/31 Absätze, 42/42 Sätze, 0 Fehler, 0 Warnungen. Keine `@nicht-modelliert`. § 502 Abs 8 liegt außerhalb des beanspruchten Bereichs und fällt deshalb nicht auf.
* **hinweise:** 0 Fehler, 0 Hinweise (32 Rechtssatz-Zitate geprüft, 86 nicht prüfbar im Worktree).
* **mutiere** (selbst nachgerechnet, zwei Module, `-j 2`), deckt sich mit den Modulköpfen:
  * `Anfechtungsfrist444`: 82/74/72/2/8. Satz ohne brechenden Mutanten `mitteilungWirkt_beispiele_444`, Definition ohne Killer `innerhalbBeide444`; laut Kopf durch Handmutanten gedeckt. Beide Überlebenden gleichwertig.
  * `Anfechtungsbefugnis443`: 56/50/47/3/6. Sätze ohne brechenden Mutanten: `nur_geldforderungen_443`, `einwand_443`, `anfechtungswiderspruch_nicht_213`, `widerspruch_tag_443`; laut Kopf durch Handmutanten gedeckt bzw. begründet. Die drei Überlebenden sind gleichwertig.
  * Die anderen drei Module nur nach Modulkopf und Bericht gelesen.
  * Die Build-Kopie hatte die neuen EO-Module nicht gebaut. Ich habe `lake build` für `Anfechtungsfolgen447` und `Anfechtungsbefugnis443` samt Abhängigkeiten ausgeführt (erfolgreich), sonst nichts.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 438 | Befund 1; sonst in Ordnung (§§ 36, 38, 42 IO) |
| § 439 | Befund 1 |
| § 440 | Befund 1 (praktisch nur für Anfechtungen bis Mitte 2023); Inhalt in Ordnung |
| § 441 | in Ordnung |
| § 442 | in Ordnung |
| § 443 | in Ordnung |
| § 444 | Befunde 3, 4 |
| § 445 | in Ordnung |
| § 446 | Befund 2 |
| § 447, § 448 | in Ordnung |
| §§ 449–451 | in Ordnung |
| § 452 | in Ordnung; Begleittext zu § 37 Abs 5 IO siehe Befund 1 |
| § 453 | in Ordnung |

## Eigene Mutanten

* `begrenzungAus439`: `unentgeltlich440 g.entgelt` → `.ja` (`Anfechtungsfolgen447.lean`): getötet (`begrenzungAus439_beispiele`).
* `rolle32`: Ende am Tag der Handlung `.offen` → `.ja` (`Rechtshandlung438.lean`): getötet (`angehoerigerGebilde32_beispiele`).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* GREx-Artikel außerhalb der EO-Gesamtfassung (Außerkrafttreten der AnfO, mögliche Verweisklausel).
* Wortlautvergleich mit der AnfO: §§ 2 und 9 liegen nicht im Zwischenspeicher dieses Worktrees; die Vergleichsaussagen der Modulköpfe habe ich nicht nachgeprüft.
* Rechtssätze nur, soweit in den Modulköpfen zitiert; keine Volltexte. Vollbau, Gate, Negativkontrollen.
* Keine Änderung, kein Commit im Repo (`git status` leer).
