# Review ASVG Paket 23 (§§ 654 bis 712), Diff main...asvg-23

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut oder geändert.

| Klasse | Zahl |
| --- | --- |
| K1 falsches Rechtsergebnis | 0 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 4 |
| K3 fehlende Prüfung | 2 |
| K4 Text | 3 |

## K3 (zuerst, weil versäumte Frist möglich)

### K3-1 Berufsunfähigkeits- und Knappschaftsvollpension fehlen
`site/beitraege/fristen/ASVG-23.md:2`, `AustrianLawLean/ASVG/UebergangPension658.lean:58,119`
§ 669 Abs 5 lässt in der Fassung 2013 weitergelten: „§§ … 254 Abs. 1 Z 1 und 2, 256, … 271 Abs. 1 Z 1 und 2 sowie Abs. 3, … 277 Abs. 2, 279 Abs. 1 Z 1 und 2 sowie Abs. 3“. § 271 Abs 3 aF: „§ 254 Abs. 3 bis 8 und § 256 sind entsprechend anzuwenden.“ § 279 Abs 3 aF: „Die §§ 254 Abs. 3 bis 8 und 256 sind anzuwenden.“
Dieselbe Dreimonatsfrist mit derselben Folge gilt also auch für die befristete Berufsunfähigkeitspension (Angestellte) und die Knappschaftsvollpension. Fristenzeile, Befund im Modulkopf und Modul nennen nur die Invaliditätspension. Wer als Angestellte oder Angestellter die Zeile liest, bezieht sie nicht auf sich. Die Funktion antwortet dabei nicht falsch mit „nein“: sie hat keine Eingabe zur Pensionsart.
Vorschlag: Zeile „Die befristete Invaliditäts-, Berufsunfähigkeits- oder Knappschaftsvollpension weitergewähren lassen …“, Quelle zusätzlich § 256 ASVG Fassung 2013 (`NOR12093769`). Im Modul die Pensionsart nennen (für BU: Berufsunfähigkeit nach § 273 statt Invalidität) und den Hinweis „nicht gelesen“ streichen. RS0085389 und RS0105148 nennen § 271 Abs 3 bzw. § 273 mit.

### K3-2 Vorhandene Rechnung zu § 256 Abs 1 Satz 2 aF nicht verwendet
`UebergangPension658.lean:1,119`; `ASVG/Knappschaft275.lean:215` (`weiterzuerkennung`)
Dieselbe Regel ist schon modelliert. Das neue Modul importiert `ASVG.Knappschaft275`, verwendet daraus aber nichts.
Vorschlag: eine Funktion aus der anderen definieren (oder Satz zur Übereinstimmung), sonst den Import streichen.

## K2

### K2-1 `erfasst` sagt „nein“ für Fälle, die § 671 Abs 3 nicht regelt
`ASVG/Berufskrankheit671.lean:66,71`
„Leidet der (die) Versicherte am 1. Jänner 2013 an einer Krankheit, die erst auf Grund des Bundesgesetzes BGBl. I Nr. 123/2012 als Berufskrankheit gilt, oder ist er (sie) vor dem 1. Jänner 2013 an einer solchen Krankheit gestorben, so sind … die Leistungen der Unfallversicherung zu erbringen …“
Der Docstring fragt „Sind die Leistungen der Unfallversicherung zu erbringen?“. Bei Versicherungsfall 2015 (`leidetAm2013 = false`, `davorGestorben = false`) oder bei einer schon früher anerkannten Berufskrankheit (`erstDurchNovelle = nein`) kommt `nein`, obwohl die allgemeinen Regeln leisten lassen. Umkehrschluss.
Vorschlag: in diesen Fällen `offen` (bzw. `none` „Übergangsregel nicht einschlägig“) und Docstring „Erfasst die Altfallregel den Fall?“.

### K2-2 „anwendbar“ aus bloß notwendiger Bedingung
`ASVG/UebergangPension658.lean:197` (`apg25Abs3Anwendbar`), `ASVG/Bestandsschutz694.lean:323` (`mindestgrundlage2013`)
„§ 25 Abs. 3 APG ist **nur** auf Versicherungsfälle anzuwenden, in denen der Stichtag nach dem 31. Dezember 2013 liegt.“ / „… ist **nur** auf Personen anzuwenden, deren Einsatzvertrag nach dem 31. Dezember 2013 abgeschlossen wird.“
Beide geben nach dem Stichtag `true`, ohne die übrigen Voraussetzungen (§ 25 Abs 3 APG; Fachkraft nach § 4 Abs 1 Z 9 / § 48).
Vorschlag: `…Ausgeschlossen` oder `Wertung` mit `nein`/`offen`.

### K2-3 Veröffentlichter Befund zu § 671 lässt eine Bedingung weg
`site/beitraege/befunde/ASVG-23.md:3`
„… leistet die österreichische Unfallversicherung auch für Versicherungsfälle ab 1956.“ Nach dem Gesetz nur, wenn die Person am 1. 1. 2013 an der Krankheit **litt** oder **vorher daran gestorben** ist. Wer vor 2013 wieder gesund war, ist nicht erfasst.
Vorschlag: „Wer am 1. Jänner 2013 an einer … litt (oder vorher daran gestorben ist), für den oder dessen Hinterbliebene leistet …“.

### K2-4 Dreimonatsfrist am Monatsende: zwei Antworten im Repo
`UebergangPension658.lean:119` (`befristungsEnde.plusMonate 3`); `ASVG/Witwenpension258.lean:229` (`monatsletzter ende 3`)
Beide: „innerhalb von drei Monaten nach deren Wegfall“. Ende 28. 2. 2027, Antrag Montag 31. 5. 2027: hier `nein` (Fristende 28. 5.), im Witwenpensionsmodul rechtzeitig (31. 5.). Gleiches bei Ende im April oder September. Die Lesart steht unter „Annahmen“, ist aber fest verdrahtet.
Vorschlag: zwischen den beiden Enden `offen`, oder beide Module auf einen Baustein mit einer benannten Lesart. Die Seite kann weiter zum früheren Tag raten.

## K4

### K4-1 Frage „Pflege nachholen“
`Fragen/AsvgAltfaelle.lean:23`
* „Ja“ gilt nur ohne verstrichenen Stichtag; das steht erst im zweiten Satz. Vorschlag: „Ja, solange Ihr Pensionsstichtag noch nicht vorbei ist …“.
* „die heutigen Voraussetzungen“ sagt Laien nichts: erhöhte Familienbeihilfe, überwiegende Beanspruchung, häusliche Pflege, Wohnsitz in Österreich nennen.
* Es fehlt, dass die Beiträge nichts kosten (§ 77 Abs 7 Satz 2: Ausgleichsfonds für Familienbeihilfen und Bund).
* „danach geht es nicht mehr“ ist sehr absolut: welcher Stichtag nach einem abgewiesenen Pensionsantrag zählt, ist nicht geprüft.

### K4-2 Grund zu § 669 Abs 6
`UebergangPension658.lean:90`
„nach RS0130559 längstens 48 Monate“: Der Rechtssatz betrifft eine für insgesamt 48 Monate befristete Pension, er nennt keine Höchstdauer. Vorschlag: Klammer streichen oder „auch eine für 48 Monate befristete (RS0130559)“; der Grund „abgelaufen“ braucht dann eine eigene Stütze.

### K4-3 `Bestandsschutz694.lean`
* Zeile 101 und 105: `p665/abs1/satz1` steht doppelt.
* Zeile 215, § 696 Abs 5: Die Leistungen und Anwartschaften „sind zu erbringen und zu erfüllen“. Das ist auch ein Recht der Pensionsberechtigten, nicht nur ein „Verhältnis zwischen diesem Unternehmen und der Pensionsversicherung“. Grund anpassen (Sonderfall eines Unternehmens).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `weitergewaehrung` | § 669 Abs 5, § 256 Abs 1 aF | Bedingungen stimmen (weiter invalid und drei Monate); 1. 1. 1964 `offen`; nur Invalidität (K3-1); Monatsende (K2-4) |
| `rechtslage2010Abs7` | § 658 Abs 7 | stimmt |
| `fassung2010Par607` | § 658 Abs 8 | stimmt („bis zum Ablauf“, ≤) |
| `zuErstatten`, `erstattungTausendstelCent` | § 658 Abs 9 Sätze 1, 3, 4 | stimmt; keine Rundung |
| `erstattungBis` | § 658 Abs 9 Satz 2 | stimmt (ein Jahr ab Rechtskraft, Pflicht des Trägers) |
| `apg25Abs3Anwendbar` | § 669 Abs 8 | Stichtag stimmt; `true` zu weit (K2-2) |
| `rehageldNeufestsetzung` | § 695 Abs 3 | stimmt (≤ 2015, ausschließlich, niedriger) |
| `antragOffen` | § 669 Abs 3 Satz 2, § 18 Abs 2 | stimmt („bis zum Stichtag“, ≤) |
| `monatNachholbar`, `nachholbareMonate` | § 669 Abs 3 Satz 1 | stimmt (ab 1988, 120, Voraussetzungen nach heutigem Recht) |
| `beitragsgrundlage` | § 688 Abs 3 | vier Werte stimmen |
| `erfasst` | § 671 Abs 3 | Bedingungen stimmen; `nein` außerhalb zu weit (K2-1) |
| `fruehesterBeginn` | § 671 Abs 3 | stimmt |
| `lage694` | § 694 Abs 3 | stimmt (und, „es sei denn“, 31. 3. 2017) |
| `unstaendigBleibt` | § 689 Abs 4 | stimmt |
| `altesMelderecht` | § 689 Abs 8 | stimmt |
| `mindestgrundlage2013` | § 677 Abs 2 | Datum stimmt; `true` zu weit (K2-2) |
| `optionAltrecht` | § 710 Abs 2 | stimmt |
| Fristenzeile | § 669 Abs 5 | Dauer, Beginn, Folge stimmen; Kreis zu eng (K3-1) |

## Weitere Prüfungen

* „Nicht modelliert“: Stichprobe §§ 657 Abs 4, 658 Abs 5 und 6, 663 Abs 4, 666 Abs 5, 669 Abs 6, 671 Abs 4 und 5, 680 Abs 3, 689 Abs 9, 690 Abs 3, 693 Abs 3, 694 Abs 4 und 5, 696 Abs 5, 698, 700 Abs 5, 700a, 711, 712 Abs 3. Tragfähig bis auf K4-2 und K4-3.
* Fassungen am 2. 1. 2027 für §§ 18a, 669, 671, 694: dieselben Dokumentnummern wie im Paket (§ 76b gelesen: `NOR40188772`).
* `stand/`: 736 Zeilen neu; kein Eintrag verloren; geändert nur Dateilisten (§§ 18b, 19a, 669, 684); neue Einträge mit Datum 30. 12. 2026, maschinell wirkend. Hashes nicht nachgerechnet.
* `stellen.py --streng` über die vier neuen Module: 0 Fehler, 0 Warnungen. `stellen.py` gesamt: 21 Fehler, die ausgegebenen Beispiele liegen in anderen Gesetzen; nicht mit main verglichen. `hinweise.py` 0/0, `zitate.py --offline` OK (8 Dokumente ohne Text), `kernlogik.py` 0 harte Verstöße. `doppelte-saetze.py`: zwei Zeilen zu KSchG/MRG, nicht aus diesem Paket. `vorpruefung.py`: 3 Hinweise, keiner ein Befund.
* Rechtssätze RS0085134, RS0085389, RS0115354, RS0128184, RS0130559: Wortlaut der Zitate passt.

## Nicht geprüft

* Bau, Mutation, Gate, Links.
* § 357 ASVG (ob §§ 32, 33 AVG für die Antragsfrist gelten) und Fristenunterbrechung 2020 für Befristungen aus dieser Zeit.
* § 694 Abs 3: Fassungen 2016 von § 3 Abs 2 lit f und § 5 Abs 1 Z 9 (Annahme im Modulkopf).
* Anlage 1 (welche Krankheiten 2012 neu), Minderung der Erwerbsfähigkeit (im Modul als nicht gerechnet ausgewiesen).
* VwGH, VfGH; Übersichtsseiten über K3-1 hinaus.
