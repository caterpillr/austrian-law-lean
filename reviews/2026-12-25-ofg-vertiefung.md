# Review OFG-Vertiefung: §§ 1, 11, 12a, 13a, 13c, 14 bis 14d und 15 OFG (25. 12. 2026)

Gegenstand: `OFG/Tatbestaende.lean`, `OFG/Rentenfuersorge.lean`, `OFG/Haftentschaedigung.lean`, `Fragen/Opferfuersorge.lean`.
Verfahren: erst Antworten aus Wortlaut und Signaturen, dann Vergleich mit dem Modell. Keine Änderung am Code; nichts neu gebaut.

## Klasse 1: falsches Rechtsergebnis

1. `ausbildung`: § 14c verlangt Abbruch oder Unterbrechung „durch gegen sie selbst oder ihre Eltern gerichtete Verfolgungsmaßnahmen“.
   Dafür gibt es keine Eingabe: `ausbildung s true true 0 false = some 43604` auch beim Abbruch aus beliebigem Grund. Der Docstring
   sagt „Ein Abbruch genügt immer“. Vorschlag: Kausalität als `Wertung`.
2. `entschaedigung14`: Nennt ab 1. 1. 2002 Beträge, obwohl § 14d Abs 2 alt (`NOR12092791`, bis 5. 7. 2024) § 15 Abs 2 (Ausschluss
   nach Verurteilung) auch auf § 14 anwandte. § 14 verlangt keinen Ausweis. `judenstern`, `ausbildung` geben aus genau diesem Grund
   vor dem 6. 7. 2024 `none`. Vorschlag: Grenze `neuAb` auch hier.

## Klasse 2: Überbehauptung oder fehlende Voraussetzung

3. `abs6`, `.kind`: `.ja` für jedes Kind bis zum Ende des 24. Jahres. VwGH 2009/09/0026 nennt das eine Voraussetzung, keine
   hinreichende Bedingung; 0814/66 (dort zitiert) stellt auf die Alimentation ab, 2003/09/0100 prüft bei der Waisenrente die
   Selbsterhaltungsunfähigkeit (§ 41 KOVG über § 11 Abs 4). Ein selbsterhaltungsfähiger 22-Jähriger erhält `.ja`.
4. `leistung13c`: (a) `bindung = .nein` ergibt `some .nein`, obwohl § 13c Abs 2 nach dem 13. 3. 1928 Geborene trotzdem erfasst (Kopf:
   nicht modelliert, also nicht „nein“). (b) `.ja` ohne Haft nach § 13a Abs 1 und ohne Mitschuld (Abs 4).
5. `kindBeiderEltern` und Frage `frage_beide_eltern`: Betrag ohne Ausweis, Gründe, Mitschuld und Abs 8 (Opfer oder anderer
   Hinterbliebener schon entschädigt). Die Antwort sagt 750,00 € ohne Vorbehalt; auch der Vorrang der Witwe (Abs 2) und dass
   mehrere Kinder den Betrag teilen (Abs 6 Satz 3) fehlen.
6. `entschaedigungHinterbliebene`, `schonGezahlt = true`: immer `some 0`. Art. II BGBl. Nr. 323/1963 ordnet an, eine der Witwe schon
   geleistete Entschädigung auf die neue Leistung „anzurechnen“, was eine Nachzahlung voraussetzen kann (Art. I Z 12 nicht gelesen).
   Der Satz `hinterbliebene_halb_und_mindest` legt für die Witwe in der Haft Verstorbener `some 0` fest, obwohl der Kopf die
   Anrechnung als nicht modelliert führt. Vorschlag: für `witwe` `none`.
7. `wiedergewaehrung`: Antrag vor Ablauf der 30 Monate ergibt `some false`. „wird frühestens nach Ablauf … auf Antrag wiedergewährt“
   verschiebt den Beginn; ob ein früher Antrag wirkungslos ist und ab wann die Frist läuft, ist offen (nur Lesart im Docstring).

## Klasse 3 und 4: Prosa und Kleinigkeiten

8. Kopf `Haftentschaedigung`, Befund `kinder_beide_eltern`: „150 vom Hundert des halben Satzes von 62,50 €“ ist falsch gerechnet.
   93,75 € sind 150 % von 62,50 € (vom halben Satz 31,25 € das Dreifache).
9. Docstring `paragraph15Ab`: „§ 19: … seit 6. Juli 2024“. § 19 nennt diesen Tag nicht; die Quelle ist die RIS-Geltung.
10. `buergerschaftOhneNachsicht`: `wohnsitzMonate` in vollen Monaten; zehn Jahre und einige Tage sind „mehr als zehn Jahre“,
    ergeben bei 120 aber `.nein`. Besser Tage, oder als Annahme nennen.
11. Docstring `angefangene_mindestens` spricht von „Fall ab 2002 mit feststehendem Anspruch“; der Satz handelt nur von `Monate`.
    `lit_d_bis_j_grenzen`: Docstring „lit d bis h“. `todAbs1`: Docstring nennt `folgenInFrist`, das Feld heißt `todImZeitraum`.
12. Frage Emigration: „Nein“ ohne Hinweis auf die Nachsicht (§ 1 Abs 6) und darauf, dass nur lit f geprüft ist. Frage Kind:
    ohne Erstreckung nach § 15 Abs 1.
13. Prüfblatt: „0399/67: Unterhaltsrente erst ab Amtsbescheinigung“ ist laut VwGH 2007/09/0187 (RS X02) nicht aufrechtzuerhalten.
    § 2 Abs 2 ist kein bloßer Rahmen: Er wendet Bestimmungen des KOVG an (u. a. §§ 51 bis 54a), die Beginn und Ende von Renten
    betreffen können (KOVG nicht gelesen); bei `unterhaltsrenteZehntel` als nicht modelliert nennen.

## Geprüft ohne Befund

* Jahresbeträge `satzJahr`, `haftZulageJahr`, `blindenZulage`, `sterbegeldJahr` (Betrag und Deckel) gegen die RIS-Anmerkungen; die
  Eurobeträge der §§ 13a, 14 bis 14c.
* Grenzen: § 11 Abs 2 (Monatserster als `none`), § 12a Abs 1 (strikt), § 13a (angefangene Monate, 23/24 Monate), § 14a (6 Monate),
  § 14c (42 Monate), § 15 Abs 1 lit c (31. 12. / 1. 1.), § 15 Abs 5 (15./16. 7. 2024).
* Fragen angefangener Monat, Judenstern, alleinstehendes Opfer, Sterbegeld.
* „Ohne Wirkung“ nachgelesen: §§ 16 und 17 (Verfahren, Kommission; bestätigt), § 17a (nur Abs 2, in den Köpfen), § 17b
  (Einmalzahlung 1998; bestätigt). Zu § 2 Abs 2 siehe Punkt 13.
* VwGH-Abfrage `OFG §11` wiederholt: 101 Treffer, die zehn gezeigten gelesen.

## Erledigung

| Punkt | Erledigt |
|---|---|
| 1 | `ausbildung` hat die Eingabe `verfolgung : Wertung` (Kausalität nach § 14c). |
| 2 | `entschaedigung14` gibt vor dem 6. 7. 2024 `none`. |
| 3 | `abs6` hat die Eingabe `weitere : Wertung` für Waisen und Lebensgefährten. |
| 4 | `leistung13c` hat den Fall des Abs 2 (`kindNach1928`); der Docstring verweist für Haft und Mitschuld auf `anspruch13a`. |
| 5 | `kindBeiderEltern` ist als reine Rechengröße ausgewiesen; die Frage nennt die Voraussetzungen. |
| 6 | Für die Witwe in einem Fall des Mindestbetrags gibt `schonGezahlt` jetzt `none`. |
| 7 | `wiedergewaehrung`: früher Antrag bei sonst erfüllten Voraussetzungen ist `none`. |
| 8, 9, 11 | Befund und Docstrings berichtigt. |
| 10 | `wohnsitzMonate` zählt angefangene Monate. |
| 12 | Beide Fragen nennen Nachsicht bzw. Erstreckung. |
| 13 | Prüfblatt berichtigt; § 2 Abs 2 OFG steht im Kopf von `OFG/Rentenfuersorge.lean` unter „Nicht modelliert“. |
