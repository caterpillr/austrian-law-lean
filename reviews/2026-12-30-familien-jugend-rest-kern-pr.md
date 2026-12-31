# Zweite Prüfung mit Blindrechnung: WrTBG, Bgld. JFG 2007, Vlbg. FFG (30. 12. 2026)

Keine Rechtsauskunft. Geprüft gegen die gespeicherten Gesetzestexte und Zusatzseiten, ohne RIS und ohne Lean-Build. Schritt 1
(eigene Antworten) entstand nur aus Gesetzestext, Fragen und Signaturen; danach Vergleich mit dem Modell, zuletzt mit dem ersten
Review. VwGH 95/08/0240 und 84/03/0354 liegen nicht in den gespeicherten Texten und sind hier nicht nachgelesen. Der gespeicherte
Beschluss des LVwG Wien ist ein Antrag an den VfGH zu § 5 Z 3 des Gesetzes und zur Verordnung; er legt keine modellierte Stelle aus.

## Blindrechnung

| Frage oder Grenztag | Eigene Antwort | Modell | |
|---|---|---|---|
| Wien, 16. Geburtstag (Vortag) | nein (ja) | gleich | stimmt |
| Kindergruppe, Insolvenzverfahren | nein, wenn es in der Insolvenzdatei aufscheint | nein | stimmt (F7) |
| Eintritt 1. 9. 2026 mit vier, Test am 2. 11. 2026 | 31. 10. ist Samstag; Wortlaut: zu spät, Verschiebung offen | `.bis 31. 10.` | F4 |
| Eintritt 15. 1. 2027 | keine Oktoberfrist; „am Ende des letzten Kindergartenjahres“ bleibt | `offen`, „keine Frist“ | F5 |
| Inklusionsdaten, geboren 15. 5. 2020 (1. 1. 2020) | ja, bis 31. 12. 2027 (Jahr lesartabhängig) | gleich | stimmt |
| Strafe über 2 100 Euro | nein, je Übertretung | nein | stimmt (F8) |
| Bgld., 30. Geburtstag | nach dem Wortlaut eher nein; „Alter 30 zählt mit“ höchstens als weite Lesart | `offen` | F1 |
| Bgld., 29 Jahre | offen (30. Lebensjahr läuft; ein- oder ausschließlich) | `ja` | **abweichend, F1** |
| Jugendbeirat 4 von 7 (3 von 7) | ja (nein) | gleich | stimmt |
| Vlbg., Ehepaar mit unversorgtem Kind | ja | ja | stimmt |
| Vlbg., Verwaltungsabgaben | nein (Landes- und Gemeindeabgaben) | befreit | stimmt |
| Zwei Monate, Beginn 1. 3. (Ende 30. 4. / 1. 5.) | nein / ja | gleich | stimmt |
| Zwei Monate, Beginn 31. 12. 2025, Ende 28. 2. 2026 | nicht überschritten | überschritten | **abweichend, F2** |
| Kurze Unterbrechung | Anzeige als „sonstige Veränderung“ möglich | `.nein` | F3 |
| 10. 3. 2023, 10. 12. 2022, 3. 3. 2018, 27. 9. 1989 | ab diesem Tag | gleich (laut Modulköpfen) | stimmt |
| Geburt am 29. 2. | für 16. Geburtstag 2028 und Datenjahr ohne Wirkung | | nicht beanstandet |

## Befunde

### F1 · Klasse 1 · `BgldJFG/Gesetz.lean`, `altersgrenze` (und `frage_fjr_bgld_jfg_neunundzwanzig`)
Satz: § 2 Abs 1 Z 1 „jungen Menschen bis zum 30. Lebensjahr“.
Eingabe: geboren 1. 1. 1996, Tag 31. 12. 2025 (29 vollendete Jahre, das 30. Lebensjahr läuft) → `.ja`. Der Docstring sagt „in beiden
Lesarten“. Die naheliegende Gegenlesart fehlt: „bis zum 30. Lebensjahr“ ohne „vollendet“ kann mit dessen Beginn (29. Geburtstag)
enden. Die zweite geführte Lesart (bis zum 31. Geburtstag) hat dagegen wenig Halt, weil mit 30 das 30. Lebensjahr vollendet ist.
Das Repository behandelt dieselbe Wendung sonst anders: `OoeFwG/Funktionen.lean` gibt bei „bis zum 16. Lebensjahr“ mit 15
vollendeten Jahren `offen`; `TSchischG` nennt „unter sechs“ als Lesart.
Vorschlag: ≤ 28 `ja`; 29 `offen`; 30 `offen`, wenn die weite Lesart bleiben soll; ab 31 `nein`. Befunde, Docstring, Beispiel und
beide Fragen anpassen (29 Jahre: offen; Ja-Beispiel mit 28).

### F2 · Klasse 1 · `WrTBG/Gesetz.lean`, `anzeigepflicht`
Satz: § 4 Abs 1 „Jede die Dauer von zwei Monaten überschreitende … Beendigung“.
Eingabe: `beginn` 31. 12. 2025, `ende` 28. 2. 2026 → `true`. `plusMonate` klemmt auf den 28. 2., und `le` zählt diesen geklemmten
Tag schon als überschritten. Nach der Regel, für die geklemmt wird (§ 902 Abs 2 ABGB, Ereignis 30. 12.), endet die Zweimonatsfrist
erst mit Ablauf des 28. 2. Ebenso 29. und 30. 12. bis 28. 2. sowie 31. 7. bis 30. 9.
Vorschlag: `let z := plusMonate beginn 2; dauernd || (if z.tag < beginn.tag then lt z ende else le z ende)`, dazu Beispiele
31. 7. bis 30. 9. (`false`) und bis 1. 10. (`true`).

### F3 · Klasse 2 (nahe 1) · `anzeigepflicht`, `anzeigepflichtAm`, Modulkopf
Satz: § 4 Abs 1 ist **ein** Satz: „… Beendigung der Tagesbetreuung sowie jede sonstige Veränderung, durch die eine Abweichung …
bewirkt wird, sowie jedes … Insolvenzeröffnungsverfahren ist dem Magistrat … unverzüglich anzuzeigen.“
Eingabe: nicht dauernde Schließung vom 1. 3. bis 30. 4. → `.nein` unter dem Namen „Anzeigepflicht“, obwohl sie als sonstige
Veränderung anzeigepflichtig sein kann (§ 8 Abs 1 Z 8 straft das Unterlassen). Der Kopf nennt Veränderungen und
Insolvenzverfahren „Satz 2“; einen zweiten Satz hat Abs 1 nicht (die Erledigung im ersten Review übernimmt den Fehler).
Vorschlag: in `anzeigepflichtAm` ohne Überschreitung `.offen`, oder in `anzeigepflichtWegenBeendigung` umbenennen und im
Docstring sagen, dass `nein` nur diesen Anlass meint; „Satz 2“ durch „die übrigen Anlässe des Abs 1“ ersetzen.

### F4 · Klasse 2 · `sprachstandFrist`, `frage_fjr_wien_sprachstand`
Satz: § 1a Abs 3 „bis spätestens 31. Oktober“.
Eingabe: Eintritt 1. 9. 2026 → `.bis 31. 10. 2026` (Samstag). Die Antwort sagt „Offen“, der Satz beweist aber nur den festen Tag,
nach dem der 2. 11. zu spät wäre. AGENTS.md verlangt bei offener Verschiebung beide Enden. Im ersten Review nicht geändert.
Vorschlag: Ergebnis als `Ende` zwischen 31. 10. und nächstem Werktag (`Grundlagen/Fristende`), Satz dazu; mindestens die offene
Verschiebung in den Docstring und in „Befunde“, wo jetzt „endet am 31. Oktober“ steht.

### F5 · Klasse 2 · `frage_fjr_wien_sprachstand_spaet`, `SprachstandFrist.offen`, Modulkopf
Satz: § 1a Abs 3 „Die letzte Sprachstandsfeststellung vor Schuleintritt erfolgt am Ende des letzten Kindergartenjahres.“
Eingabe: geboren 20. 8. 2022, Eintritt 15. 1. 2027. „Keine Frist“ sagt mehr, als der Text hergibt: Es fehlt nur die Oktoberfrist.
Vorschlag: „Keine eigene Frist für diesen Eintritt; unberührt bleibt die letzte Feststellung am Ende des letzten
Kindergartenjahres.“ Unter „Nicht modelliert“ die übrigen Sätze des Abs 3 nennen (Dreijährige Mai/Juni, Wiederholung nach
Förderung, Fünfjährige beim Ersteintritt bis 31. 10., letzte Feststellung, C1).

### F6 · Klasse 2 · `VbgFFG/Gesetz.lean`, `vbg_vorrang_nie_nein`, `vorrangFrei`, Modultabelle
Satz: § 3 Abs 5 „nur insoweit zu gewähren, als nicht … Leistungen für gleichartige Zwecke erbracht werden“.
Eingabe: eine andere Körperschaft deckt den Zweck vollständig. Dann ist nach dem Gesetz nichts zu gewähren. Der Satz heißt „nie
nein“, der Docstring „führt nie zu einem ausdrücklichen ‚nein‘“, und er steht als Schlüsselsatz in der Modultabelle. Er entfaltet
nur die Definition und ist keine Aussage über das Recht.
Vorschlag: aus der Modultabelle nehmen, „im Modell, weil die Höhe fehlt“ dazuschreiben.

### F7 · Klasse 3 · WrTBG
- `einordnungKern`, `schulisch && !imAuftragWien`: Eine Eingabe für Z 3 (Übungshorte) und Z 4; die Rückausnahme „an öffentlichen
  Pflichtschulen“ hebt so auch Z 3 und Schülerheime auf (`schulisch := true`, `imAuftragWien := true` → `tagesbetreuung`).
  Vorschlag: Eingaben `uebungseinrichtung` und `pflichtschuleOderHeim`, die Rückausnahme nur an der Pflichtschule.
- `bewilligung`: § 3 Abs 1 Z 2 gilt dem Wortlaut nach nur für Rechtsträger von Kindergruppen und ihre Organe; bei Tagesmüttern
  ist `gefaehrdet` keine Voraussetzung nach Z 2. Im Docstring sagen.
- `frage_fjr_wien_insolvenz` und Parameter `insolvenz`: § 3 Abs 3 knüpft daran, dass das Verfahren „in der Insolvenzdatei
  aufscheint“; das fehlt in Frage, Antwort und Docstring.

### F8 · Klasse 3 · `frage_fjr_wien_strafe`
Die Antwort gilt für jede Tat ab 2002, der Satz zeigt nur `tat = 1. 1. 2002`. Vorschlag: `∀ tat, le ⟨2002,1,1⟩ tat → …`.

### F9 · Klasse 3 · `BgldJFG/Gesetz.lean`, `beschlussfaehig`, `beschluss`
- § 5 Abs 9: Beschlussfähigkeit ist Satz 2 (nicht 3), Mehrheit und Stichentscheid Sätze 3 und 4 (nicht 4 und 5).
- `beschluss 0 0 true = .angenommen`: unmögliche Eingabe wird nicht abgefangen.

## Sonst

Die Abweichungen zum ersten Review: F1 und F2 waren dort nicht (F1 nur die Formulierung) bzw. anders (F2: Zählung beider Tage)
behandelt. Die Fragen nennen das Land. Die Geltungsbeginne stimmen mit den Modulköpfen und, soweit dort genannt, mit den
Schlussbestimmungen überein. Ergebnis: 2 Befunde der Klasse 1, 4 der Klasse 2, 3 Sammelpunkte der Klasse 3.

## Erledigung

| Befund | Erledigung |
|---|---|
| F1 Bgld. Altersgrenze mit 29 | Bis 28 `ja`, 29 und 30 `offen`, ab 31 `nein`; Fragen (28 Jahre, 30. Geburtstag) und Befund angepasst. |
| F2 `anzeigepflicht` am geklemmten Monatsende | Fehlt der Tag im Zielmonat, muss `ende` danach liegen; Beispiel 31. 12. bis 28. 2. |
| F3 § 4 Abs 1 nur ein Satz | Docstring und Kopf: `false` meint nur den Grund der Beendigung. |
| F4 Sprachstand am Samstag | Frage auf den 31. Oktober gestellt; Verschiebung im Kopf als nicht gerechnet genannt. |
| F5 letzte Feststellung vor Schuleintritt | Im Befund als nicht gerechnet genannt. |
| F6 `vbg_vorrang_nie_nein` als Schlüsselsatz | Aus der Modultabelle genommen und als ausgewiesen gekennzeichnet. |
| Klasse 3 Satznummern § 5 Abs 9 | Berichtigt. Die übrigen Punkte der Klasse 3 (gemeinsame Eingabe für Z 3 und Z 4, Insolvenzdatei, `beschluss 0 0`) sind offen. |

Die Korrekturen sind nicht nochmals unabhängig geprüft.

## Abschließende Durchsicht

Jede Definition wurde nochmals neben den Gesetzestext gelegt, auch die Korrekturen von oben (`altersgrenze`, `anzeigepflicht`). Geändert:

* `einordnungKern`: eigene Eingaben für Übungseinrichtungen (Z 3) und Pflichtschulen oder Schülerheime (Z 4). Der Auftrag der Stadt Wien
  hebt nur die Ausnahme der Z 4 auf; vorher hob er auch die der Z 3 auf. Der Docstring gab Z 1 verkehrt herum wieder.
* `bewilligung`: Der Docstring sagt, dass Abs 1 Z 2 nur Rechtsträger von Kindergruppen und ihre Organe nennt und dass die Insolvenzdatei zählt.
* Alle drei Module tragen Stellen-Schlüssel (`@key`, `@nicht-modelliert`).
* Befund zum Sprachstand und Frage zum 30. Geburtstag genauer gefasst.

Offen bleibt `beschluss 0 0` (Klasse 3).
