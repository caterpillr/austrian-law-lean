# Review: Wohnbauförderung Vorarlberg und Kärnten (Kündigung, Rückforderung, Rückzahlung)

Gegenprüfung vom 24. Dezember 2026: `VbgWBFG/Rueckforderung`, `KtnWBFG/Kuendigung`, `KtnWBFG/Rueckzahlung`, Vorarlberger und Kärntner Teile von `Fragen/WohnbauBestand` und `Faelle/WohnbauLeerstand`. Zuerst Gesetzestext und Signaturen, dann der Code. Inoffiziell, keine Rechtsauskunft.

## Befunde

1. **Hoch. `Kuendigung.entschuldigt`, `Abwesenheit.krankheitOderKur`: ‚vorübergehend‘ fehlt.** § 12 Abs 2 Z 1 K-WBFG: „auf vorübergehende Abwesenheit infolge Krankheit oder Kur“. Das Modell entschuldigt jede Krankheit.
   Gegenfall: Die begünstigte Person zieht krankheitsbedingt auf Dauer in ein Pflegeheim. Text: Kündigungsgrund; Modell: `keinGrund`. Auch `krankheit_ohne_grenze` und der Befund ‚Krankheit hat keine Zeitgrenze‘ sagen zu viel. Vorschlag: die Dauerhaftigkeit als Eingabe führen.

2. **Hoch. `Rueckforderung.bezugVersaeumt`: eine Erstreckung kann die Frist verkürzen.** § 6 Abs 1: „Bei Vorliegen wichtiger Gründe ist eine Erstreckung dieser Frist möglich.“ Bei `erstreckt = some bis` zählt nur `bis`, auch wenn er vor dem gesetzlichen Ende liegt.
   Nachgerechnet: Meldung 2. 3. 2026, `erstreckt` 1. 5. 2026, heute 1. 6. 2026, nicht bezogen ergibt `kuendigungMitFrist`, obwohl die sechs Monate bis 2. 9. laufen. Vorschlag: den späteren der beiden Tage nehmen; Beispiel dazu.

3. **Hoch. Stichtag in Kärnten: § 50 Abs 7 fehlt (`kuendigungsKlausel`, `faelligstellungMoeglich`, `zustimmung`, `loeschung`, `nachlass`).** Für den III. Abschnitt entscheidet das Wohnbauprogramm, nicht der Antragstag: Das Gesetz gilt für alle Bauvorhaben, „die im Wohnbauprogramm 2018 der Landesregierung und in den Wohnbauprogrammen der Landesregierung der Folgejahre ausgewiesen sind“; bei früheren Programmen und Antrag nach dem 1. 1. 2018 gilt das alte Recht.
   Gegenfall: Mietwohnbau aus dem Programm 2017, Antrag März 2018. Modell: Antwort nach K-WBFG 2017; Text: altes Recht. Umgekehrt (Programm 2018, früherer Antrag) kommt `none` statt der Regel. § 50 Abs 5 (IV. Abschnitt alt) fehlt ebenfalls.

4. **Mittel. `Kreditlage.vorwohnung`, `lit_f_nicht_bei_mietwohnungen`: Ausnahme zu weit benannt.** § 6 Abs 1 letzter Satz nimmt nur „Förderungen zur Errichtung von Mietwohnungen“ aus; § 3 Abs 2 kennt daneben den Ersterwerb von Mietwohnungen. Feld `mietwohnungsfoerderung`, Docstring und Befund (‚bei Mietwohnungen‘) lassen den Ersterwerb als ausgenommen erscheinen.
   Gegenfall: geförderter Ersterwerb einer Mietwohnung, der Mieter behält die alte Wohnung. Text: lit f ist zu vereinbaren; mit `true` sagt das Modell `keine`.

5. **Mittel. `frage_ktn_nachlass` und `voraussetzungen`.** Die Antwort ‚Ja‘ nennt nicht die Annahme ‚Förderung ab 2018 beantragt‘. Am heutigen Tag ist jede zehn Jahre alte Zusicherung älter als das Gesetz; dafür gilt nach § 50 Abs 6 und 14 das frühere Recht, und nach K-WBFG 2017 ist das Ansuchen frühestens 2028 möglich. Die Annahme gehört an den Anfang der Antwort.
   Außerdem nimmt das Modell eine Zusicherung vor dem Antrag an: `antrag2018`, Zusicherung 1. 1. 2005, Ansuchen 24. 12. 2026 ergibt `some 1000000`. Solche Eingaben abfangen.

6. **Mittel. `absehenZulaessig` / `nachAbwendung`.** § 12 Abs 4 Z 1 spricht nur von „die Eigentumswohnung oder das Eigenheim“. Die Gebäudeart ist keine Eingabe. Gegenfall: Ein Mieter gibt seine geförderte Mietwohnung an die vorgeschlagene Person weiter; Modell `absehenMoeglich`, Z 1 erfasst den Fall nicht.

7. **Niedrig. `Abwesenheit.berufOderUnterricht (dauerMonate)`.** „für maximal drei Jahre“: 36 Monate und 10 Tage werden als 36 eingegeben und ergeben `keinGrund`. Dauer in Tagen oder Beginn und Stichtag führen, oder ‚angefangene Monate‘ verlangen.

8. **Niedrig. `bezugsEnde`: Verschiebung fest verdrahtet.** Die Regel des Zivilrechts ist als Lesart genannt, aber kein Parameter, und `bezugsfrist` hat keinen Fall mit Ende am Wochenende. Meldung 5. 3. 2026: Am 7. 9. sagt das Modell `keine`; ohne Verschiebung (Ende 5. 9.) wäre die Frist versäumt. Gegenlesart und Beispiel ergänzen.

9. **Niedrig. Kopf von `Rueckforderung`.** (a) § 18 (`LVB40033016`) gilt nicht ‚seit 11. April 2015‘, sondern seit 1. Jänner 2018 (vorher `LVB40005009`; § 18 Abs 3 lit c stand schon dort). (b) ‚drei statt vier und sieben Gründen‘ ist verdreht: Alt waren es vier und drei Gründe in zwei Absätzen statt sieben in einem.

10. **Niedrig. `zuschussJedenfallsEinzustellen`, Satznamen.** Die Funktion ist die Identität und trägt nicht, dass § 7 Abs 2 nur beim Neubau steht (§ 13 hat keinen solchen Satz). `wohnbeihilfe_alle_gruende` prüft nur lit d und `unveraendert`; `zuschussgruende` behauptet ‚kennen nur zwei Gründe‘ und zeigt Beispiele. Allsätze beweisen oder umbenennen.

11. **Niedrig. § 20 Abs 2 Vbg. WBFG fehlt unter ‚Nicht modelliert‘.** „Rechtsgeschäfte zur Übertragung des Eigentums an gefördertem Wohnraum bedürfen der schriftlichen Zustimmung der Landesregierung, solange Kredite zur Förderung von Neubauten nicht zurückgezahlt sind.“ Das ist eine Rechtsfolge beim Verkauf, keine Förderungsvoraussetzung.

12. **Niedrig. Aussagen ohne Vorbehalt.** `frage_ktn_verkauf`: ‚Nein‘ gilt nur bei einverleibtem Verbot und außerhalb des § 31 Abs 2 Z 1 bis 3 (Anteil am Mindestanteil an Ehegatten oder Partner, Aufteilung nach Trennung); beides nennen. Docstring von `aenderungen`: Vertragswidrige Änderungen ‚zählen immer‘ stimmt nur ohne Zustimmung.

## Geprüft und in Ordnung

* Richtung der Kündigungsfristen: Vorarlberg höchstens sechs (§ 6 Abs 1), Kärnten mindestens sechs Monate (§ 12).
* §§ 7, 7a, 13, 13a: Gründe je Zuschussart stimmen mit dem Text; § 17 lit a bis g vollständig; § 6 Abs 2 fristlos; § 12 und § 13a ‚sinngemäß‘ als Lesart genannt.
* Fassungsgrenze 11. 4. 2015: §§ 6 und 7 zum 1. 1. 2015 nachgelesen (Darlehen, andere Gliederung). Frühere Fassung des § 46 (`LKT40011866`) bestätigt.
* Grenztage: Bezug 2./3. 9. 2026; § 12 36/37 Monate; § 32 erst am Tag nach dem achten Jahrestag (auch Einverleibung am 29. 2.); § 46 zehnter Jahrestag (Lesart genannt), 60/59 Monate.
* § 46: 25 % abgerundet, Abzug der Wohnbeihilfe endet bei 0; § 31 Abs 3 ohne Umkehrschluss (`nichtGeregelt`); § 13 als Befugnis; Verbot über drei Jahre `offen`.
* Zitate der drei Modulköpfe von Hand mit dem Text verglichen: keine Abweichung gefunden. Die Antworten der übrigen Vorarlberger und Kärntner Fragen beginnen richtig; der Fall trägt unter seinen Annahmen.
* Prüfblatt, drei ‚ohne Wirkung‘ nachgelesen: Kärnten §§ 5a und 44 richtig eingeordnet (5a betrifft nur die Gewährung, 44 die Zusicherung und den Anspruch daraus); Vorarlberg § 20 nicht (Befund 11).
* Rechtsprechung wiederholt: Rechtssatzsuche (Justiz) zu Vorarlberg ohne Treffer; Volltextsuche zum Kärntner Gesetz nur Entscheidungen von 1983 bis 1987, also zu früherem Recht.

## Erledigung

| Fund | Ergebnis |
|---|---|
| 1 | Behoben: ‚vorübergehende‘ ist Eingabe (`krankheit_nur_voruebergehend`); Befund neu gefasst. |
| 2 | Behoben: Eine Erstreckung verkürzt nie (`erstreckung_verkuerzt_nicht`). |
| 3 | Behoben: `Vorhaben` mit Wohnbauprogramm (§ 50 Abs 7) oder Antragstag (Abs 6); Abs 5 im Kopf. |
| 4 | Behoben: nur Förderungen zur Errichtung von Mietwohnungen. |
| 5 | Behoben: Annahme vorangestellt; Zusicherung vor dem Antrag ergibt `none`. |
| 6 | Behoben: Eingabe ‚Eigentumswohnung oder Eigenheim‘. |
| 7 | Dauer in angefangenen Monaten. |
| 8 | Behoben: Ende offen zwischen rechnerischem und verschobenem Tag; Beispiel am Wochenende. |
| 9 | Kopf berichtigt. |
| 10 | Behoben: § 7 Abs 2 nur beim Schuldendienstzuschuss für die Errichtung; Allsätze bewiesen. |
| 11 | § 20 Abs 2 unter ‚Nicht modelliert‘; Abschnittsübersicht berichtigt. |
| 12 | Vorbehalte ergänzt. |
