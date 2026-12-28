# Review 2026-12-27: OFG, Anpassung, Einmalzahlungen, Begünstigungen, Heilfürsorge, Verfahren

Gegenstand: `AustrianLawLean/OFG/{Anpassung,Einmalzahlungen,Beguenstigungen,Heilfuersorge,Verfahren}.lean`,
`Fragen/OpferfuersorgeLeistungen.lean` und die Verweisänderungen in `OFG/{Leistungen,Rentenfuersorge}.lean`. Zuerst wurden nur
Normtexte und Fragen gelesen und eigene Antworten notiert, dann der Code. Unabhängige Prüfung durch ein Modell; nicht neu
gebaut. Inoffiziell, keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

### 1.1 Besondere Erhöhung der Unterhaltsrente ohne Rundung
`Anpassung.unterhaltsrenteNeu`, Satz `unterhaltsrente_besonders`. Der Zweig `some betrag` gibt `alt + betrag`. § 11a Abs 3 OFG:
„gemäß Abs. 1 und 2 zu vervielfachen **bzw. zu erhöhen** und auf Beträge von vollen 10 Cent zu runden“. Die Erhöhung nach Abs 2
wird also auch gerundet. Gegenbeispiel: `unterhaltsrenteNeu 133770 1058 (some 7977) = 141747`, richtig wäre 141750. Die im
Beispiel `unterhaltsrente_2023_besondere_erhoehung` verwendeten 7980 verdecken das.
Vorschlag: `some betrag => (alt + betrag + 5) / 10 * 10`, Satz und Docstring anpassen, Beispiel mit nicht glattem Betrag.

### 1.2 Energiezuschuss ohne die Ehegattenregel des § 638 Abs 1 ASVG
`Einmalzahlungen.energiezuschuss`. § 17f OFG: „Die Bestimmungen des § 638 … gelten entsprechend“. § 638 Abs 1 Satz 3: Haben beide
Eheleute Anspruch und leben im gemeinsamen Haushalt, gebührt der Zuschuss nur zur höheren Pension. Das Modell gibt beiden
Ehegatten mit OFG-Leistung je 210 €. Die Regel steht auch nicht unter „Nicht modelliert“.
Vorschlag: `zusatz 21000 21000` (mit `Haushaltslage`, gleich hohe Leistungen `none`) oder ein Feld dafür.

### 1.3 Nicht anrechenbare Haftzeit wird einfach angerechnet
`Beguenstigungen.haftAnrechnung`. `erfasst` umfasst laut Docstring auch „anrechenbar“; bei `erfasst = false` liefert die Funktion
`some monate` als „Haftmonate, die angerechnet werden“. Z 6 begünstigt nur, „wenn die Zeit nach den geltenden Vorschriften …
anrechenbar ist“ (auch RS0071009). Für eine nicht anrechenbare Zeit oder eine NSDAP-Haft sagt § 6 Z 6 nichts über eine einfache
Anrechnung. Das Modell erfindet sie.
Vorschlag: `none` („§ 6 Z 6 ordnet nichts an“) oder „anrechenbar“ als eigene Eingabe: nicht anrechenbar ergibt `none`,
anrechenbar ohne Haftgrund der Z 6 ergibt `some monate`.

### 1.4 COVID-19: Fristende am 21. März 2020
`Verfahren.neubemessungRechtzeitig`. Die Weiche prüft das unverschobene Ende `auszahlung.plusMonate 2`. Auszahlung 21. 1. 2020:
21. 3. ist ein Samstag, nach § 33 Abs 2 AVG läuft die Frist bis Montag, 23. 3., also noch am 22. 3. Antrag am 24. 3. ergibt
`some .nein`, obwohl nach der eigenen Lesart die Unterbrechung offen ist.
Vorschlag: die Weiche an das verschobene Ende knüpfen.

## Klasse 2 (irreführend)

### 2.1 Sicher rechtzeitige Anträge sind „offen“
Dieselbe Funktion. Auszahlung 3. 2. 2020, Antrag 4. 2. 2020 ergibt `some .offen`. Eine Unterbrechung kann eine Frist nur
verlängern; ein Antrag bis zum unverlängerten Ende ist sicher rechtzeitig (AGENTS.md: feststehend schlägt offen).
Vorschlag: `offen` nur für Anträge nach dem unverlängerten Ende (und ein sehr später Antrag darf `nein` sein).

### 2.2 Eingetragene Partner bei §§ 17b bis 17d
`Einmalzahlungen.Haushaltslage.gemeinsamerHaushalt`: „(§ 17a Abs 2: auch eingetragene Partner)“. § 17a Abs 2 nennt nur „§§ 1, 6,
11, 12a und 15“, nicht §§ 17b bis 17d. Vorschlag: Klammer streichen.

### 2.3 Gewerbliche Begünstigung „ja“ aus notwendigen Bedingungen
`Beguenstigungen.gewerbeBeguenstigung`. Ausweis, nicht verbraucht und Unterhalt nicht gesichert ergibt `.ja`. § 6 Z 1 sagt
„kann nur einmal“ und „Voraussetzung hiefür ist“ (notwendig, nicht hinreichend); Satz 1 nimmt die Nachsicht aus, wenn zwingende
gesetzliche Bestimmungen oder das öffentliche Interesse sie ausschließen. Beides fehlt, auch unter „Nicht modelliert“.
Vorschlag: Eingabe `ausgeschlossen : Wertung` oder Ergebnis `.offen` statt `.ja`; Docstring „Schranken“ statt Anspruch.

### 2.4 Befund „Hinterbliebene … haben keines“ widerspricht dem eigenen Satz
`Heilfuersorge`, Befund zu `kein_krankengeld`. Der letzte Teil des Satzes zeigt, dass eine hinterbliebene Person ohne
Amtsbescheinigung (und ohne Ausweis und Rente) nicht ausgeschlossen ist. Umgekehrt ist auch ein eigenes Opfer mit
Amtsbescheinigung ausgeschlossen, wenn es eine Unterhaltsrente (§ 11 Abs 5) bezieht.
Vorschlag: „Ausgeschlossen sind Hinterbliebene mit Amtsbescheinigung, Ausweisinhaber und Bezieher einer Rente nach § 11 Abs 5
oder 6.“

## Klasse 3

* `Einmalzahlungen.energiezuschussErstmals` kennt nur den Monat: Der Ausschluss des § 17f (Ausgleichszulage oder KOVG-Leistung,
  auch des Ehegatten) fehlt; wer ausgeschlossen ist, erhält 150 €. Vorschlag: denselben Parameter wie `energiezuschuss`.
* `Verfahren.neubemessungRechtzeitig`: Ein Antrag **vor** der Auszahlung ergibt `.ja`; der Text sagt „nach der Auszahlung“.
  Vorschlag: `.offen`.
* `Beguenstigungen.lokalbedarfsPruefung` ist die Identität (AGENTS.md: kein Modell). Der Text sagt „nur dann“ (notwendige
  Bedingung), für Bewerbungen auf Grund von Bescheinigung oder Ausweis. Vorschlag: `Wertung` (`nein` ohne Inhaber, sonst
  `offen`) oder streichen.
* § 12 Abs 2 Satz 1 (alle Träger leisten den Mehrbetrag gegenüber den ÖGK-Leistungen) ist nicht modelliert und steht nicht
  unter „Nicht modelliert“. Gerade das beantwortet `frage_mitversichert` („zusätzlich leisten?“). Vorschlag: Abs 2 Satz 1
  ausweisen; die Frage auf den Anspruch nach Abs 1 gegen die ÖGK umstellen und den Mehrbetrag erwähnen.

## Klasse 4 (Prosa)

* `Einmalzahlungen.direktzahlung_grenzen`: „an beiden Grenzen derselbe Betrag“ stimmt für 1 666,66 € nicht (499,998 € gegen
  500 €); „abgerundet 499,99 €“ setzt eine Rundung, die nach dem Kopf nicht geregelt ist. Vorschlag: „2 000 € gleich, bei
  1 666,66 € Unterschied 0,2 Cent“.
* `Beguenstigungen`, Befund „bei nicht durch vier teilbarer Zahl nicht bestimmt“: `viertel 10 2 = some 2`. Ergänzen: „und mehr
  Anboten als ganzen Vierteln“.
* `Heilfuersorge`, Befunde: ‚… noch freiwillig versichert‘ statt „freiwillig krankenversichert“.
* `Verfahren`, „Nicht modelliert“: Abs 13 (dritter Satz, Jahresfrist zu § 11 Abs 6) und Abs 15 sind Rückwirkungsregeln, nicht
  nur „Übergang alter Bescheide, Zuständigkeitswechsel“.
* `frage_teuerungsausgleich`: „Die Begründung des Antrags“ liest sich wie der Antrag der fragenden Person. „des
  Initiativantrags 3013/A“.
* `Anpassung`, Befunde: Bei den Abweichungen 2005 dazusagen, dass der Faktor 1,015 aus den übrigen Reihen erschlossen ist.
* Prüfblatt, „no effect“: § 2 Abs 2 macht zahlreiche Bestimmungen des KOVG anwendbar (Verweis mit Wirkung); § 17a Abs 2 wirkt
  auf §§ 6 und 12a und nicht auf §§ 17b bis 17d; § 11b Abs 2 enthält eine Zustimmungsfiktion (Wirkung vorhanden, nur nicht
  modelliert).

## Geprüft ohne Fund

* Wortlautzitate „…“ und die zwei Rechtssatzzitate »…« stimmen; die Materialienzitate zu § 17q stehen im Initiativantrag
  3013/A.
* Nachgerechnet: Sterbegeld 2005 (98 860 × 1,015 = 100 340; 2006 schließt daran an) und Fondsbetrag 2009 (712 148,80 × 1,034 =
  736 361,90; 2010 schließt daran an). Die Behauptung in `Anpassung` trifft zu.
* Tabellen §§ 772a und 776 samt Grenzen, Beträge §§ 17b bis 17d, 17h, 17i, 17k, die Richtsatzgrenze (einschließlich), die
  Jahresfristen 3. 3. 2003, 3. 7. 2006, 2. 1. 2009 und das Ende 4. 1. 2027.
* Rechtsprechungsabfrage wiederholt: Justiz `OFG §12` drei Treffer (RS0109278 bis RS0109280), keiner zur Verbindung in Abs 1;
  Justiz `OFG §6` zehn Treffer.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `unterhaltsrenteNeu` rundet auch den Erhöhungsfall; Satz und Beispiel angepasst. |
| 2 | `energiezuschuss` nimmt die `Haushaltslage`; bei zwei Berechtigten nur zur höheren Leistung. |
| 3 | `haftAnrechnung` hat die Eingabe `anrechenbar`; sonst `none`. |
| 4, 5 | `neubemessungRechtzeitig`: bis zum unverlängerten bzw. verschobenen Ende `ja`; die COVID-Weiche prüft das verschobene Ende; Beispiele an beiden Fällen. |
| 6 | Klammer zu § 17a Abs 2 berichtigt. |
| 7 | `gewerbeBeguenstigung` hat die Wertung `ausgeschlossen`. |
| 8 | Befund zum Krankengeld neu gefasst. |
| 9 | `energiezuschussErstmals` hat den Ausschluss als Eingabe. |
| 10 | Antrag vor der Auszahlung `offen`. |
| 11 | `lokalbedarfsPruefung` gestrichen, unter „Nicht modelliert“ genannt. |
| 12 | § 12 Abs 2 Satz 1 unter „Nicht modelliert“; Frage umformuliert. |
| 13 bis 18 | Texte berichtigt (`direktzahlung_grenzen`, Viertel, Versicherung, § 18 Abs 13 und 15, Initiativantrag, erschlossene Faktoren). |
| 19 | Prüfblatt-Einordnungen präzisiert: § 2 Abs 2 (Verweise auf das KOVG wirken und sind nicht gerechnet), § 17a Abs 2 (betrifft §§ 1, 6, 11, 12a und 15), § 11b Abs 2 (Zustimmungsfiktion, nicht modelliert). |

Nachtrag (Satzabdeckung): Jede Stelle der zitierten Paragraphen ist jetzt mit `@key` oder `@nicht-modelliert` zugeordnet.
Dabei kam `Verfahren.opferrenteAbAnhaengig` (§ 18 Abs 15) dazu, und § 18 Abs 13 Satz 3 ist dem Fenster `.abs12` zugeordnet
(gleiche Frist, gleicher Stichtag). Dieser Nachtrag hatte kein zweites Review.

## Zweite Prüfung (Nachtrag zur Satzabdeckung und Übergangsbestimmungen)

Ein weiterer Agent hat den Nachtrag in `OFG/Verfahren` und die Übergangsbestimmungen der Novellen (Art. II ff. OFG)
gegen die fünf neuen Module geprüft. Kein falsches Ergebnis; keine Übergangsbestimmung ändert ein Ergebnis.

| Fund | Erledigung |
|---|---|
| Klasse 3: `Heilfuersorge.krankengeldAusgeschlossen` war dem ganzen § 12 Abs 2 zugeordnet. | Nur noch Satz 4; Satz 1 bis 3 mit Begründung als nicht modelliert. |
| Klasse 4: Schlüssel der RIS-Anmerkung bei `Anpassung.fondsJahr`. | Im Kommentar erklärt. |
| Klasse 4: `voraussetzungen` in `Verfahren.opferrenteAbAnhaengig` unklar. | Kommentar: Voraussetzungen nach dem geänderten KOVG. |
| Klasse 4: Kopf von `OFG/Verfahren` ohne § 18 Abs 13 Satz 3 und Abs 15. | Titel, Zitate und Modultabelle ergänzt. |
