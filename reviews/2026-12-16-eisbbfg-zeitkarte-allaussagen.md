Gemini nicht verfügbar (Quota); Prüfung durch Claude-Subagent

# Review: EisbBFG Zeitfahrkarten, Allaussagen (§§ 4, 5, 9 Abs 3 EisbBFG)

Geprüft (nur Lesen, kein RIS, kein `lake`; Beweise nicht gebaut, sondern von Hand nachvollzogen):
`AustrianLawLean/EisbBFG/ZeitkarteAllaussagen.lean`, `AustrianLawLean/Fragen/Zeitkarte.lean`, gegen Wortlaut und Definitionen in
`AustrianLawLean/EisbBFG/Entschaedigung.lean` (`runde50Cent`, `monatsEntschaedigungCent`, `zeitkartenEntschaedigungNach`, `BagatellLesart`).

## Ergebnis in Kürze

Kein Fund der Klasse 1 (Modell- oder Beweisfehler). Alle Schranken stimmen in beide Richtungen (Handrechnung, siehe unten). Es bleiben
zwei Funde der Klasse 2 (Aussage reicht weiter als der Satz), drei der Klasse 3 (Annahme/Lesart nicht genannt) und drei der Klasse 4 (Prosa).

## Nachgerechnete Schranken

* `runde50Cent_abstand`: Rest r = c mod 50. r = 0: Abstand 0. 1 ≤ r ≤ 25: nach unten r ≤ 25. 26 ≤ r ≤ 49: nach oben 50 - r ≤ 24. Beide
  Schranken werden erreicht (25 gibt 0, 26 gibt 50; auch 1025/1026). Richtig, in beide Richtungen.
* `runde50Cent_gleich_gdw`: Gleichheit genau bei r = 0. Richtig.
* `runde50Cent_null_gdw`: c ≤ 25 gibt 0 (c = 0 bleibt 0); c = 26..49 gibt 50, c = 50 bleibt 50, c = 51..75 gibt 50 (nie 0). Richtig, null genau bis 25 Cent.
* `monatsEntschaedigungCent_null_gdw`: null genau wenn m/10 ≤ 25, d. h. m < 260 mit m = Bahnanteil / Laufzeit. 259 gibt 0, 260 gibt 50 (Beispiel stimmt).
  Die doppelte Ganzzahldivision ist hier für die Schranke harmlos: ⌊⌊x/n⌋/10⌋ = ⌊x/(10n)⌋.
* `unaufgefordert_gdw_ab_sechs_monate`: `.1` ist genau bei Laufzeit ≥ 6 `true` (Definition). Richtig.
* `einzelmonat_nie_mehr_als_gesamtbetrag`: Fallunterscheidung (≥ 6 Monate: beide roh; b = false: beide roh; sonst je Einzelmonat: proMonat < 400 gibt 0,
  sonst roh, und bei verfehlteMonate = 0 sind beide 0, bei ≥ 1 ist roh ≥ 400). Richtig. Strikt kleiner ist möglich (0 gegen 600), Gleichheit auch.
* `bagatell_null_oder_mindestens_400`: in beiden Lesarten richtig (Einzelmonat: proMonat ≥ 400 und ≥ 1 verfehlter Monat gibt ≥ 400).
* `monatsEntschaedigungCent_monoton`: durch zweimal `Nat.div_le_div_right` und `runde50Cent_monoton` richtig; Laufzeit und `anwendbarNachParagraph3` bleiben beim Record-Update gleich.

## Funde

### Klasse 2 (Aussage im Docstring/Befund weiter als der Satz oder als der Wortlaut)

1. **Befund „50-Cent-Rundung“ (Kopf von `ZeitkarteAllaussagen.lean`), letzter Satz: „Das ist die Wortlautregel … für jeden Betrag.“**
   Der Wortlaut nennt „Beträge von 1 bis 25 Cent sowie von 51 bis 75 Cent“ abgerundet und „alle anderen Beträge“ aufgerundet. Das Modell
   `runde50Cent` setzt das periodisch fort (Rest 1..25 mod 50 abrunden). Das ist eine Lesart, kein Wortlaut: Wörtlich läge 101 bis 125 Cent unter
   „alle anderen Beträge“ und würde aufgerundet, das Modell rundet 101 auf 100 ab (die Lesart steht in `Entschaedigung`, `runde50Cent`, „Rest 1..25 mod 50“,
   ist aber im neuen Modul nicht benannt). Außerdem beweisen die drei genannten Sätze (`runde50Cent_abstand`, `_gleich_gdw`, `_null_gdw`) die Regel
   nicht allein: Dass auch 51..75 abgerundet und 26..49, 76..99 aufgerundet werden, folgt erst mit `runde50Cent_durch_50_teilbar` aus `Entschaedigung`
   (Abstandsschranken plus Teilbarkeit legen das Ergebnis eindeutig fest). Vorschlag: „Zusammen mit `runde50Cent_durch_50_teilbar` legen die Schranken das Ergebnis
   für jeden Betrag eindeutig fest; die Fortsetzung der Wortlautbereiche 1–25/51–75 mod 50 auf höhere Beträge ist Lesart des Modells.“ Alternativ einen eigenen Satz
   `runde50Cent` (r ≤ 25 abrunden, sonst aufrunden) als Gleichung beweisen.
2. **Befund „Sechs-Monats-Grenze“: „wird genau dann unaufgefordert ausgezahlt“.** `.1` ist ein Kennzeichen der Auszahlungsart, keine Auszahlung; der Betrag
   kann 0 sein, und für Laufzeit 0 oder `anwendbarNachParagraph3 = false` („nicht erfasst“, siehe Docstring `monatsEntschaedigungCent`) ist `.1 = false`/`true`
   rechtlich ohne Aussage (§ 4 Abs 5 und § 5 gelten nur für Geltungsdauer ab sechs bzw. ein bis fünf Monate, Laufzeit 0 fällt unter keinen der beiden Fälle, § 3 gilt ohnehin
   nicht für Karten außerhalb des Anwendungsbereichs). Der Satz ist als Modellaussage richtig, der Befund liest sich aber, als gälte er „für jede Karte“ rechtlich.
   Vorschlag: „Das Modell wählt die Auszahlungsart ‚unaufgefordert‘ genau ab Laufzeit 6; für Karten außerhalb von § 3 und Laufzeit 0 hat die Art keine Rechtsaussage.“

### Klasse 3 (Annahme oder Lesart fehlt)

3. **`frage_vier_euro` (Antwort „Offen“):** Die Antwort setzt voraus, dass das Unternehmen die Grenze anwendet (Satz `b = true`). § 9 Abs 3 Satz 2 sagt aber nur „können … von einer Auszahlung
   ausgeschlossen werden“. Das fehlt unter den genannten Annahmen. Ebenso fehlt die dritte Lesart (Wortlaut „pro Person“, also Summe über alle Karten der Person,
   `Entschaedigung`, Annahme 6): Die Ungleichung `einzelmonat_nie_mehr_als_gesamtbetrag` vergleicht nur zwei der möglichen Bezüge. Die Antwort „Offen“ ist vertretbar, sollte
   diese beiden Punkte aber nennen. Dass der Wortlaut „pro Person“ gerade nicht „je Monat“ sagt, rechtfertigt die Offenheit der Einzelmonatsfrage nicht allein; die Fragetexte
   sollten das nicht zugunsten einer Lesart färben (tun sie derzeit nicht).
4. **`frage_fuenf_monate` (Antwort „Nein“):** Das Gesetz schließt nur die *gesetzliche* unaufgeforderte Auszahlung aus (§ 5 Satz 1) und sagt „kann … geltend gemacht werden“ (§ 5 Satz 2). Die Antwort
   „muss man sie … geltend machen“ ist eine Folgerung; ob das Unternehmen freiwillig automatisch auszahlt, regelt das Gesetz nicht. Besser: „Gesetzlich nicht vorgesehen; Antrag nach Ende der Geltungsdauer.“
   Dazu fehlen die Voraussetzung „Pünktlichkeitsgrad in mindestens einem Monat verfehlt“ und der Hinweis auf die Jahresfrist des § 4 Abs 4 (sinngemäß nach § 5 Satz 1; im Modell nicht in diesem Satz).
5. **Kopf von `ZeitkarteAllaussagen.lean`:** Der Verweis auf den Wortlaut nennt § 4 Abs 1 Z 5, Abs 5 und § 5, nicht aber § 9 Abs 3 Satz 2 (`NOR40263482`), obwohl der Satz
   `bagatell_null_oder_mindestens_400` und die 400-Cent-Grenze darauf beruhen. Die Satzzählung („Satz 3“ in Z 5, „Satz 2“ in § 9 Abs 3) ist in den gekürzten Zitaten (`[…]` davor) nicht nachprüfbar;
   der Bestand verwendet dieselbe Zählung, daher nur Hinweis. Zu „Nicht modelliert“ fehlen Laufzeit 0 oder über 12 Monate, mehrere Karten einer Person und der Kann-Charakter der Bagatellgrenze.

### Klasse 4 (Prosa)

6. Docstring des Beispiels zu den Lesarten: „die Schranke ist also scharf“. Gezeigt wird, dass `≤` nicht zu `=` verschärfbar ist (0 gegen 600), nicht dass die Schranke angenommen wird; besser „die Ungleichung ist
   im Allgemeinen strikt“.
7. `monatsEntschaedigungCent_null_gdw`/Befund: „doppelte Abrundung ist eine Lesart“. Für die ganze Zahl macht sie keinen Unterschied zur einmaligen Abrundung von 10 % des Bahnanteils je Monat
   (⌊⌊x/n⌋/10⌋ = ⌊x/10n⌋); die eigentliche Lesart ist das Abschneiden der Bruchteile eines Cent (Annahme 4 in `Entschaedigung`; z. B. wären 25,99 Cent nach genauer Rechnung „über 25 Cent“, das Modell gibt 0).
   Der Hinweis „Annahme: Laufzeit über null und § 3“ steht im Befund auch bei der Monotonie, die sie nicht braucht.
8. `frage_25_cent`: „Zehntelanteil des Monatspreises“. Z 5 knüpft an den auf den Monat entfallenden Fahrpreis des *Bahnanteils* an (Antwort nennt das als Annahme; die Frage selbst sagt „Monatspreis“). Fachbegriff der Frage an das Gesetz anpassen.

## Fragen: Antworten und Wortlaut

* `frage_25_cent` (Nein): stimmt im Modell und widerspricht dem Wortlaut nicht („Beträge von 1 bis 25 Cent … abgerundet“ gibt 0). Zitat mit Auslassung korrekt.
* `frage_fuenf_monate` (Nein): im Ergebnis mit § 5 Satz 1 vereinbar, siehe Fund 4.
* `frage_vier_euro` (Offen): Zahlen stimmen (15000/5 = 3000, 10 % = 300 je Monat, zwei Monate gleich 600; Einzelmonat 0). Zitat „unter vier Euro pro Person“ wörtlich, siehe Fund 3.

Die Antworten Ja/Nein/Offen widersprechen dem Gesetzeswortlaut nicht; sie sind mit den genannten Ergänzungen vertretbar. Rechtsprechung: wie im Ausgangsmodul „nicht gefunden“, nicht neu geprüft.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Befund im Kopf von `ZeitkarteAllaussagen.lean` umformuliert: Schranken plus `runde50Cent_durch_50_teilbar` legen das Ergebnis fest; die Fortsetzung modulo 50 ist als Lesart benannt. |
| 2 | Befund zur Sechs-Monats-Grenze: „Auszahlungsart“, keine Rechtsaussage für Laufzeit 0 und Karten außerhalb § 3. |
| 3 | `frage_vier_euro`: Annahme „Unternehmen wendet die Grenze an“ und die nicht modellierte Lesart „pro Person“ genannt. |
| 4 | `frage_fuenf_monate`: „gesetzlich nicht vorgesehen“, Jahresfrist und verfehlter Pünktlichkeitsgrad als Annahmen. |
| 5 | § 9 Abs 3 Satz 2 mit `NOR40263482` im Kopf; „Nicht modelliert“ um Laufzeit 0/über 12, mehrere Karten und Kann-Charakter ergänzt. |
| 6 | „im Allgemeinen strikt“ statt „scharf“. |
| 7 | Lesart als Abschneiden von Cent-Bruchteilen benannt; Monotonie braucht die Annahme nicht. |
| 8 | Frage spricht vom Bahnanteil. |
