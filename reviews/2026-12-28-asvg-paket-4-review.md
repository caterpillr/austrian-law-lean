# Review ASVG Paket 4 (§§ 34 bis 58)

**K1: 4 · K2: 2 · K3: 5 · K4: 5.** Geprüft gegen die geltende Fassung (RIS), § 44, § 49 und § 51 auch gegen die Fassung ab 2027. Nichts gebaut, keine Mutation, kein Gate. Inoffiziell, keine Rechtsauskunft.

## K1 (falsches Rechtsergebnis)

**1. `ASVG/Entgelt49.lean:152`, Jubiläumsgeschenke (§ 49 Abs 3 Z 17).**
„…und die hiebei empfangenen Sachzuwendungen bis zur Höhe von 186 € jährlich **sowie** aus Anlass eines DienstnehmerInnenjubiläums oder eines Firmenjubiläums gewährte Sachzuwendungen bis zur Höhe von 186 € jährlich“.
Das sind zwei Grenzen. `.sachzuwendung` („bei Veranstaltungen oder zum Jubiläum, Jahressumme“) deckelt beides zusammen mit 186 €. Wer 186 € bei der Feier und 186 € zum Jubiläum bekommt, erhält als frei nur 186 € statt 372 €.
Vorschlag: zwei Konstruktoren; die Zeile in `site/betraege.md` und den Satz in der Übersicht nachziehen.

**2. `ASVG/Entgelt49.lean:155`, Fahrt Wohnung–Arbeit (§ 49 Abs 3 Z 20).**
„die Beförderung … auf Kosten des Dienstgebers sowie der Ersatz der tatsächlichen Kosten … **mit Massenbeförderungsmitteln** oder die … Kosten der Wochen-, Monats- oder Jahreskarte …, wenn die Karte zumindest am Wohn- oder Arbeitsort gültig ist“.
Die Gültigkeit gilt nur für die Karte; die Massenbeförderung fehlt als Bedingung. Falsche Entwarnung: Ein Ersatz der Autofahrt kann mit `gueltig = true` als ganz frei erscheinen. Umgekehrt ergibt der Werkverkehr mit `gueltig = false` 0.
Vorschlag: drei Fälle (Beförderung durch den Dienstgeber; Kostenersatz mit Massenbeförderungsmittel ja/nein; Karte mit Gültigkeit).

**3. `ASVG/Beitragssaetze51.lean:234`, `vollerErsatz` (§ 53b Abs 3).**
„Den Dienstgeber/inne/n **nach den Abs. 2 und 2a** ist … die Differenz … für bei der Allgemeinen Unfallversicherungsanstalt unfallversicherte Dienstnehmer/innen zu vergüten.“
Weder die Betriebsgröße (höchstens 50) noch die AUVA ist Eingabe. Ein Betrieb mit 500 Beschäftigten bekommt `.ja`.
Vorschlag: `zuschussSatz auva schnitt ≠ none` voraussetzen.

**4. `ASVG/Dienstgebermeldung34.lean:133`, `mbgmRechtzeitig` (§ 34 Abs 5 Satz 3).**
„Abweichend von Abs. 2 endet die Frist … mit dem Siebenten des Monats …“
Die Funktion kennt das Vorschreibeverfahren nicht und sagt „rechtzeitig“ bis zum 15. (auch zum 15. des übernächsten Monats). Im Vorschreibeverfahren ist die Meldung dann verspätet; `vorschreibeEnde` hat keine eigene Prüffunktion.
Vorschlag: Eingabe `vorschreibung` wie bei `berichtigungFolgenlos`.

## K2 (Umkehrschluss, Widerspruch)

**5. `Fragen/BeitraegeUndMeldungen.lean:32`, `frage_nicht_angemeldet`.** „Selbst melden müssen Sie sich **nur** in Sonderfällen“ nennt nur § 35 Abs 4. § 36 Abs 3 (Vorstandsmitglieder und den Heimarbeitern gleichgestellte Personen) fehlt, obwohl `meldetSelbst36` das rechnet. Auch die Zeile in `site/meldepflichten.md` nennt diese Gruppen nicht. Vorschlag: „nur“ streichen oder die beiden Gruppen nennen.

**6. `ASVG/Entgelt49.lean:28`, Modulkopf zur Rechtsprechung.** „anders das freiwillige Trinkgeld Dritter“ liest sich als „ist kein Entgelt“. Das widerspricht § 49 Abs 1 („oder von einem Dritten erhält“), § 44 Abs 3 und der Frage zum Trinkgeld. Der Rechtssatz 2013/08/0085 (X02) grenzt Provisionen mit Anspruch nur vom „freiwilligen“ Trinkgeld im arbeitsrechtlichen Sinn (RS0029316) ab. Vorschlag: Halbsatz streichen oder „arbeitsrechtlich“ ergänzen.

## K3 (fehlende Prüfung)

**7. `ASVG/Beitragssaetze51.lean:204`, `pauschalSatz`.** § 53a Abs 3 gilt nur für „**Vollversicherte**“. Die Funktion hat dafür keine Eingabe; `false` ergibt 14,12 % auch für jemanden mit nur einem geringfügigen Verhältnis.

**8. `ASVG/Entgelt49.lean:153`, Zukunftsicherung.** „…für alle … oder bestimmte Gruppen … getätigt werden **oder dem Betriebsratsfonds zufließen**“. Der zweite Weg fehlt; mit `alle = false` ergibt sich 0.

**9. `ASVG/Dienstgeber35.lean:167`.** § 35a Abs 3 Satz 2 gilt „ab der rechtskräftigen Feststellung des Scheinunternehmens“ (und nach Satz 1 bei glaubhaft gemachter Arbeit). Beides ist keine Eingabe, trotzdem `.ja`.

**10. Ganzzahlige Eingaben an Grenzen (`zuschussSatz`, `rabattFrei`, `Beitragssaetze51.lean:215`, `Entgelt49.lean:215`).** Ein Jahresschnitt von 10,4 oder ein Rabatt von 20,5 % ist nicht darstellbar. Abgerundet ergibt das 75 % Zuschuss bzw. „frei“. Vorschlag: Zehntel oder Cent-Vergleich, sonst im Docstring sagen, dass nicht gerundet werden darf.

**11. `ASVG/Grundlage44.lean:155`, `krankengeldGrundlage`.** § 44 Abs 1 Z 14 nimmt für Krankengeld zum Arbeitslosengeld den Wert der Z 13 und für Selbstversicherte nach § 19a den Betrag nach § 5 Abs 2. Beide Fälle bekommen das 30fache der Bemessungsgrundlage.

## K4 (Text)

- `frage_dienstgeberanteil`: Bei Lehrlingen ist auch der Krankenversicherungsanteil anders (1,68 statt 3,78 %). Die Antwort nennt nur den Wegfall des Unfallbeitrags.
- `frage_trinkgeld`: Die Pauschalen sind Maximalbeträge (§ 44 Abs 3 Satz 3). Besser „höchstens“.
- `frage_einzahlung`: Vorschreibebetriebe fehlen (Fälligkeit nach § 58 Abs 1 Satz 2, Fristbeginn nach § 59 Abs 3). Der Irrtum geht auf die sichere Seite.
- `site/meldepflichten.md`, Beitragsgrundlagen: Bei Vorschreibung ist nur erstmals und bei Änderungen zu melden (§ 34 Abs 5 Satz 1 und 2). Die Zeile liest sich monatlich.
- `site/betraege.md`, Betriebsfeier: „365 € und 186 €“ nennt die zweiten 186 € zum Jubiläum nicht (folgt aus Befund 1).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| istEntgelt, istSonderzahlung | § 49 Abs 1, 2 | stimmt |
| freierBetrag: Z 7, 12, 13, 16, 18d, 26a, 33, Verweise auf EStG | § 49 Abs 3 | stimmt |
| freierBetrag: Z 17, 18a, 20 | § 49 Abs 3 | Befunde 1, 8, 2 |
| krankenzuschussFrei, kinderbetreuungFrei, zinsfreierDarlehensteil, heimZuschlagFrei, gerichtsBindung, istAuPair | § 49 | stimmt |
| sportAufwandFrei | Z 28 | Beträge stimmen; „nicht den Hauptberuf und die Hauptquelle“ wird als „weder noch“ gelesen (streng, sollte als Spannung dastehen) |
| rabattFrei, telearbeitspauschaleFrei | Z 29, 31 | stimmt; Fassung 2027 ohne Telearbeitspauschale bestätigt |
| kvSatz, kvAnteile, uvVomDienstgeber, knappschaftZusatz, angehoerigenSatz, teilversicherte, zivildienstUvMonat | §§ 51 bis 52 | stimmt |
| pvZuZahlen | § 51 Abs 7, auch Fassung 2027 | stimmt |
| deckel20, nurSachbezuege, dienstnehmerTraegtAlles, mandatsAbzug, pauschalAnteile, pauschalGrundlage, sonderGrundlage | §§ 53 bis 54 | stimmt |
| pauschalSatz | § 53a | Befund 7 |
| zuschussSatz, zuschussTage, zuschussJeTag | § 53b Abs 2 | stimmt (Befund 10) |
| vollerErsatz | § 53b Abs 3 | Befund 3 |
| Anmeldung, Abmeldung, Nachholen, Änderung, mbgmEnde, vorschreibeEnde, Berichtigung, Arbeitsstätte | §§ 33, 34 | stimmt; mbgmRechtzeitig siehe Befund 4 |
| dienstgeberBei, uebertragungWirkt, dienstnehmerMeldetSelbst, meldetSelbst36, Frist § 39 | §§ 35 bis 39 | stimmt |
| Auskunft, Schätzung, Prüfungsabgabe, Erscheinen | §§ 42 bis 43a | stimmt |
| Trinkgeld-Übergang, § 47, Sachbezug, Start-Up, notstandshilfeProzent | §§ 44, 47, 50, 50a, 816 | stimmt |
| faellig, schuldner, Vertreter, geringfügiges Zahlungsziel, einzahlungsEnde, einzahlungFolgenlos | §§ 58, 59 | stimmt; 15 Tage und 3 Tage samt freien Tagen geben kein falsches „rechtzeitig“ |

## Rest, Übersichten

* **§ 59 Abs 1 Z 2** betrifft den Dienstgeber freier Dienstnehmer, nicht die Beschäftigten. Zahlt er Entgelt vor dem Beitragsmonat, endet die Frist früher als im Modell.
* **§ 45 Abs 3** betrifft die Beiträge freier Dienstnehmer. Ein kleines Folgepaket wert, nicht dringend.
* Für Beschäftigte wichtiger: **§ 41 Abs 5 Satz 2** (der Dienstgeber muss die Abschrift der Anmeldung unverzüglich weitergeben). Derzeit mit „ohne Tageszahl“ ausgelassen.
* Vorgeschlagene Zeilen für die Meldepflichten-Seite (höchstens fünf; dort steht bisher nur Fließtext zur Anmeldung):
  1. Sie beschäftigen jemanden, etwa im Haushalt: Anmeldung vor Arbeitsantritt (§ 33 Abs 1).
  2. Abmeldung binnen sieben Tagen (§ 33 Abs 1).
  3. Änderungen binnen sieben Tagen (§ 34 Abs 1).
  4. Ihr Arbeitgeber gibt Ihnen die Abschrift der Anmeldung unverzüglich (§ 41 Abs 5).
  5. Auskunft der Versicherten auf Anfrage binnen 14 Tagen (§ 43 Abs 1).

## Judikatur und Werkzeuge

* Text gelesen und passend: 92/08/0064 (X01, X02), 2013/08/0085 (X02, siehe Befund 6), Ra 2022/08/0146 (L01, L02).
* Nur im Suchergebnis gesehen: Ra 2026/08/0032, Ra 2025/08/0025 (L14, Anfang passt), Ra 2024/08/0059.
* `stellen.py --streng` (Module des Pakets): 146/146 Absätze, 469/469 Sätze, 0 Fehler. `stellen.py` gesamt: 0 Fehler (82 Warnungen). `hinweise.py`: 0.
* `zitate.py --offline`: 3 Dokumente fehlen im Zwischenspeicher; eine Meldung in `TirGO/Volksrechte.lean:149` (nicht Teil des Pakets). `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft

`doppelte-saetze.py`; VfGH G 219/01, VwGH 2002/08/0248; §§ 54a, 56a, 57 nur teilweise (§ 57 und § 54a gelesen, § 56a und Jahresbeträge nicht); Jahresbeträge in `Grundlage44`; Sonderregeln 2020 zu Verzugszinsen; ob für einzelne Erwerbszweige schon neue Trinkgeldpauschalen verlautbart sind; Mitgelieferte Reviews: keine vorhanden.
