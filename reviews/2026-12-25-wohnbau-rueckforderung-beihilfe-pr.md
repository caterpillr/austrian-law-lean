# Review: Wohnbauförderung Tirol, Vorarlberg, Kärnten (Kündigung, Rückforderung, Rückzahlung, Beihilfe), 25. Dezember 2026

Prüfgegenstand: `TirWFG/Kuendigung`, `TirWFG/Eigentum`, `TirWFG/Beihilfe`, `VbgWBFG/Rueckforderung`, `KtnWBFG/Kuendigung`,
`KtnWBFG/Rueckzahlung`, `Fragen/WohnbauBestand`, `Faelle/WohnbauLeerstand` (alle unter `AustrianLawLean/`) und der Eintrag
‚Leerstand‘ in `site/befunde.md`.

Quellen: die zwischengespeicherten RIS-Texte zu den in den Modulköpfen genannten Dokumentnummern, dazu § 17a TWFG 1991 und § 25 Vbg. WBFG
(Übergangsbestimmungen). Rechtssatzsuche (Justiz) zweimal wiederholt (Kärnten Veräußerungsverbot; Kündigung eines Förderungsdarlehens
wegen Nichtbenützung): kein Treffer. Kein Build. Zuerst wurden Gesetzestext, Fragen und Signaturen gelesen, die Reviews vom 24. Dezember erst
danach. Inoffiziell, keine Rechtsauskunft.

Gesamteindruck: Grenztage, Wochenendfälle, die Ereignistage vor 2000 und `endabrechnungsEnde : Option Ende` sind in Ordnung; die Antworten
der Fragen stimmen in der Sache. Keine verdrehte Ungleichung.

## Klasse 1: Verdrehte Ungleichungen, Rundung

Keine Funde.

## Klasse 2: Sachliche Widersprüche

1. **`KtnWBFG/Rueckzahlung`: `zustimmung`, `Uebertragung.aufteilungNachTrennung`.** § 31 Abs 2 Z 2 und 3 K-WBFG nehmen nur „ein Eigenheim
   oder eine Eigentumswohnung“ bei der Aufteilung aus. Das Modell hat diese Voraussetzung nicht. Gegenfall: Bei der Aufteilung nach der
   Scheidung geht ein gefördertes Wohnhaus mit Mietwohnungen oder ein Baurecht daran an den früheren Ehegatten; das Modell sagt `nichtNoetig`,
   der Text nimmt den Fall nicht aus. Vorschlag: Feld `eigentumswohnungOderEigenheim` wie in `TirWFG/Eigentum.Uebertragung`, Beispiel dazu;
   Antwort von `frage_ktn_verkauf` ergänzen.
2. **`KtnWBFG/Rueckzahlung`: `zusicherungMoeglich`, `nachlass`.** Der Docstring sagt, die Zusicherung liege nicht vor dem Antrag „bzw. nicht
   vor dem Programmjahr (Abs 7)“. Der Code gibt für `.abschnitt3` immer `true`. Gegenfall: `nachlass (.abschnitt3 2019)` mit Zusicherung am
   1. Jänner 2005 ergibt `some 1000000`. Vorschlag: das Jahr der Zusicherung mit dem Programmjahr vergleichen (als Annahme benannt) oder den
   Halbsatz streichen.

## Klasse 3: Überzogene Behauptungen

3. **`Fragen/WohnbauBestand.frage_ktn_verkauf`.** Die Antwort ‚Nein‘ nennt nicht die Annahme, dass das K-WBFG 2017 gilt (§ 50 Abs 6 und 7:
   Antrag ab 2018, im III. Abschnitt Wohnbauprogramm ab 2018). Für ältere Förderungen gilt früheres Recht; `frage_ktn_nachlass` und
   `frage_ktn_beruf` nennen die Annahme. Vorschlag: denselben Satz aufnehmen.
4. **`site/befunde.md`, ‚Leerstand in der geförderten Wohnung‘.** „gibt im Modellfall nur Kärnten den Kündigungsgrund“ nennt die
   verglichenen Länder nicht und liest sich wie ein Vergleich aller neun. `drei_laender` vergleicht nur Tirol, Vorarlberg und Kärnten.
   Vorschlag: ‚von Tirol, Vorarlberg und Kärnten nur Kärnten‘, dazu ‚niemand sonst wohnt dort, keine Vermietung ist bewilligt‘.
5. **`@key` weiter als die Definition.** (a) `TirWFG/Eigentum.sperreAbgelaufen` trägt § 33 Abs 2 ganz; Satz 1 (Einwilligung zur Löschung des
   Pfandrechtes) ist nicht abgebildet: `p33/abs2/satz2`, Satz 1 als nicht modelliert. (b) `TirWFG/Eigentum.zustimmung` trägt § 45 Abs 9
   Satz 1 ganz, der viele Bestimmungen aufzählt; abgebildet ist nur die Fortgeltung von § 25 Abs 2 und 3. (c)
   `KtnWBFG/Rueckzahlung.nachlassNachZahlung` trägt § 46 Abs 5 ganz; die Anrechnung bezahlter Teile und das Verbot der Rückerstattung fehlen:
   `p46/abs5/satz1`, Rest als nicht modelliert.

## Klasse 4: Kleinere Unschärfen

6. **Sätze ohne Zuordnung (`tools/stellen.py` warnt).** `TirWFG/Beihilfe`: § 11 Abs 3 Satz 3 steht nur in der Prosa unter ‚Nicht modelliert‘.
   `TirWFG/Eigentum`: § 45 Abs 9 Satz 2 (Eintritt in frühere Förderungen) fehlt. Je eine Zeile `@nicht-modelliert`.
7. **`TirWFG/Eigentum`: `unterlage`, `endabrechnungsEnde`, `kreditbedingungenZulaessig`.** § 45 Abs 9 nennt weder § 9 noch § 26; nach Abs 1
   gelten für frühere Zusicherungen die alten Vorschriften. Die Funktionen haben kein `Recht`, und der Kopf sagt nicht, dass sie nur
   Förderungen nach dem TWFG 1991 betreffen. Vorschlag: Satz im ‚Geltungsbeginn‘.
8. **`KtnWBFG/Kuendigung.entschuldigt`, `Abwesenheit.berufOderUnterricht` und `.verbot`.** Das Modell verlangt „vorübergehende“ nur bei
   Krankheit und Kur. Die Gegenlesart (das Wort regiert auch die weiteren Gründe; ein dauernder Wegzug aus Berufsgründen wäre schon im ersten
   Jahr nicht entschuldigt) ist unter ‚Lesarten‘ nicht genannt. Vorschlag: nennen oder als `Wertung` führen.
9. **`KtnWBFG/Rueckzahlung`, zweiter Befund.** ‚Während der bewilligten Vermietung nach § 12 Abs 4 Z 1‘: Z 1 verlangt keine Bewilligung (die
   bewilligte Vermietung ist die nach § 33 in Abs 2 Z 1). Vorschlag: ‚bewilligten‘ streichen.
10. **`Fragen/WohnbauBestand.frage_tirol_ausbildung`.** Die Annahme ‚Förderung nach dem TWFG 1991‘ fehlt (für frühere Förderungen antwortet
    `kuendigungsPflicht` mit `none`).

## Geprüft und in Ordnung

* Übergang und Stichtage: § 23 TWFG ab 2021 (frühere Fassung `none`), § 45 Abs 1 und 9 (Fälligstellung, Zustimmung, Beihilfe auch für
  Altförderungen; Kündigung und § 24 nicht), § 50 Abs 5 bis 7 K-WBFG, Vertragstag ab 11. April 2015 in Vorarlberg; § 25 Abs 4 Vbg. WBFG
  betrifft nur Förderungen vor 1989.
* Gleichstellung nach § 17a TWFG ist in den Feldern zu §§ 17 und 25 ausdrücklich mitgemeint.
* Grenztage: sechs Monate ab Androhung, Bezug und Vollendungsmeldung samt Wochenende; acht, fünf und zehn Jahre; 18 Monate; Monatsfrist;
  36 und 37 Monate; 25 v. H.; 35 und 25 v. H. abgerundet.
* Ereignistage vor 2000: Wo die Tageszählung nicht reicht, ist das Ergebnis `offen`, nie ein falsches ‚ja‘ oder ‚nein‘.
* §§ 7, 7a, 13, 13a, 17 Vbg. WBFG und § 24 TWFG: Gründe je Zuschussart wie im Text.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Eingabe `eigentumswohnungOderEigenheim` in `KtnWBFG.Rueckzahlung.Uebertragung`, Beispiel und Frage ergänzt. |
| 2 | III. Abschnitt: eine Zusicherung vor dem 1. Jänner 2018 ergibt `none` (`zusicherung_vor_gesetz`); Docstring als Annahme. |
| 3, 10 | Fragen nennen das anwendbare Gesetz. |
| 4 | Befund nennt die drei verglichenen Länder und die Annahmen. |
| 5 | `@key` auf die abgebildeten Sätze eingeschränkt, Rest als `@nicht-modelliert`. |
| 6 | § 11 Abs 3 Satz 3 und § 45 Abs 9 Satz 2 zugeordnet. |
| 7 | „Geltungsbeginn“ nennt die auf das TWFG 1991 beschränkten Funktionen. |
| 8 | Gegenlesart zu ‚vorübergehende‘ unter „Lesarten“. |
| 9 | Das Wort „bewilligten“ gestrichen. |
