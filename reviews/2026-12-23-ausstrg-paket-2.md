# AußStrG, Paket 2: Beschlüsse, Rechtsmittel, Abänderung, Kosten, Durchsetzung, §§ 36 bis 80a (BGBl. I Nr. 111/2003)

Stand: 23. Dezember 2026, Zweig `ausstr-2` (auf `ausstr-1`), zweitgelesen (Bericht `2026-12-23-ausstrg-paket-2-review.md`, dort die Erledigung). Keine Rechtsauskunft.

## Umfang

46 Dokumente (§§ 36 bis 80a) im Rechtsstand `stand/AussStrG-20003047.json`, dazu § 207k Abs 1 und die Vorfassungen zu §§ 46, 47, 59, 62, 63 und 80a als `historisch`. `tools/stellen.py --streng` über den Ordner: 250 von 250 Absätzen und 441 von 441 Sätzen zugeordnet.

| Modul (`AussStrG/`) | Bestimmungen |
| --- | --- |
| `Beschluesse` | §§ 36 bis 41 |
| `Rechtskraft` | §§ 42 bis 44 |
| `Rekurs` | §§ 45 bis 50 |
| `RekursVerfahren` | §§ 51 bis 55 |
| `RekursAufhebung` | §§ 56 bis 58 |
| `RekursAusspruch` | §§ 59 bis 61 |
| `Revisionsrekurs` | §§ 62 bis 67, die zentrale Funktion `rechtsweg62` |
| `RevisionsrekursVerfahren` | §§ 68 bis 71, `sinngemaess71` |
| `Abaenderungsantrag` | §§ 72 bis 77 |
| `Kostenersatz` | § 78 |
| `Durchsetzung` | §§ 79, 80 |
| `Parteiantrag` | § 80a |

`Geltung` (aus Paket 1) ist um die Absätze dieses Pakets erweitert. Neue Fragen in `Fragen/Ausserstreit`: ‚Wie lange habe ich Zeit, einen Beschluss zu bekämpfen?‘ und ‚Muss ich dem Gegner die Kosten ersetzen, wenn ich verliere?‘; die beiden Fragen aus Paket 1 behandeln das nicht.

## Fristen

Alle Fristen rechnen mit `AussStrG.Fristen` (§ 23), ohne eigene Rechnung.

| Frist | letzter Tag | Beginn | Folge der Versäumung |
| --- | --- | --- | --- |
| Rekurs, 14 Tage | `Rekurs.rekursfristEnde46` | Zustellung der Ausfertigung an die Partei | `RekursVerfahren.zurueckweisung54`; Ausnahme des früheren § 46 Abs 3: `Rekurs.nachFristAnfechtbar46` |
| Rekursbeantwortung, 14 Tage | `Rekurs.beantwortungsfristEnde48` | Zustellung der Gleichschrift | keine eigene Regel im Text |
| Revisionsrekurs, 14 Tage | `Revisionsrekurs.revisionsrekursfristEnde65` | Zustellung der Rekursentscheidung | `Revisionsrekurs.zurueckweisungDurchVorinstanz67` |
| Zulassungsvorstellung, 14 Tage | `Revisionsrekurs.zulassungsfristEnde63` | Zustellung der Rekursentscheidung | `Revisionsrekurs.erledigung63` |
| Revisionsrekursbeantwortung, 14 Tage | `RevisionsrekursVerfahren.beantwortungsfristEnde68` | je Art Zustellung oder Mitteilung (§ 68 Abs 3) | keine eigene Regel im Text |
| Abänderungsantrag, 4 Wochen und 10 Jahre | `Abaenderungsantrag.fristende74`, `nachZehnJahren74` | § 74 Abs 2 bis 4, nie vor Rechtskraft | nach zehn Jahren nur § 73 Abs 1 Z 1 und 2 |

## Verweise auf die ZPO und die EO

| Stelle | verwiesen | verwendetes Modul |
| --- | --- | --- |
| § 37 Abs 2 | § 409 Abs 3 ZPO (Leistungsfrist) | `ZPO.Urteilsinhalt404.leistungsfristEndeOffen` |
| § 41 | Berichtigung und Ergänzung wie im Zivilprozess | `ZPO.Urteilsberichtigung419` (Satz `ergaenzungsfrist41_wie_zpo`) |
| § 73 Abs 1 Z 4 | § 530 Abs 1 Z 1 bis 5 ZPO | Eingabe als Wertung, nicht nachgerechnet |
| § 78 Abs 4 | Kostenverzeichnis, § 54 Abs 1a ZPO; § 132a Abs 2 ZPO | `ZPO.Kostenentscheidung48.einwendungsfristEnde`, `ZPO.TagsatzungAnberaumung.kostenverzeichnisRechtzeitig` |
| § 79 Abs 2 Z 1 | § 359 EO (Höchstbetrag, Rückzahlung) | `EO.Unterlassung355.hoechstbetrag359`, `rueckzahlung359` |
| § 80 | Vollstreckung nach der EO | Verweis, nicht nachgerechnet |
| § 78 Abs 2 | § 43 ZPO (Quotenkompensation, OGH RS0126998) | `ZPO.Kosten` (`ueberhang`, `anteil`, `netto`) |
| § 80a Abs 1 | § 528b ZPO | `ZPO.Revisionsrekurs526` (nur Abs 2 Satz 3 eigens angewandt) |

## Lesarten und Annahmen

* Ohne ‚nur‘ kein Umkehrschluss; Wertungen als `Wertung`; offene Lesarten ergeben `offen`.
* § 44 Abs 1: am Tag der Rechtskraft ist die vorläufige Wirkung `offen`.
* § 49: Neuerungen zu unangefochtenen Teilen in amtswegig einleitbaren Verfahren `offen`.
* § 55 Abs 3 gegen OGH RS0126182 (alle Rechtsmittelgründe von Amts wegen): das Modell rechnet den Wortlaut (‚nicht geregelt‘), Spannung im Kopf.
* § 66 Abs 2 gegen OGH RS0122192 (Kindeswohl): `offen`.
* § 59 Abs 2 sprach bis 2016 von 20 000 Euro, §§ 62 und 63 seit 1. Juli 2009 von 30 000 Euro: je nach Wortlaut getrennt gerechnet (`ausstr_bewertung_auseinander`).
* § 62 Abs 2 (Kostenvorschuss), § 63 Abs 1: Lücken des Wortlauts als Eingaben.
* § 74 Abs 2 Z 3 verweist auf ‚§ 73 Z 4‘; gelesen als § 73 Abs 1 Z 4.
* § 74 Abs 5: zwischen Kalenderende und verschobenem Ende `offen`.
* § 78: Beim bezifferten Teilerfolg Barauslagen nach der Quote, Vertretungskosten nach Quotenkompensation (OGH RS0126998), Quoten auf ganze Cent abgerundet; Teilerfolg beim unbezifferten Begehren und jede Billigkeitsabweichung `offen`.
* § 79: nicht genannte Zwangsmittel `offen`; ob der Höchstbetrag nach § 359 EO je Verfügung oder je Strafe gilt, bleibt offen.
* Ein Kostenrekurs mit Wertgrenze steht nicht im Gesetz; LG Salzburg wendet § 517 Abs 3 ZPO an (50 Euro). Bis 50 Euro `offen` (`kostenrekursKleinbetrag78`).

## Übergangsrecht

| Bestimmung | Anknüpfung | Fundstelle |
| --- | --- | --- |
| §§ 36 bis 42 | ab 1. Jänner 2005, auch anhängige Verfahren | § 199 Abs 1 |
| §§ 43, 44 | Entscheidung erster Instanz nach 2004 | § 203 Abs 6 |
| §§ 45 bis 71 (ohne § 52) | Entscheidung erster Instanz nach 2004 | § 203 Abs 7 |
| § 52 | ab 1. Jänner 2005 | § 203 Abs 7 Satz 3 |
| §§ 72 bis 77 | abzuändernde Entscheidung erster Instanz nach 2004 | § 203 Abs 8 |
| § 78 | Sache nach 2004 anhängig | § 203 Abs 9 |
| §§ 79, 80 | Antrag bzw Einleitung nach 2004 | § 203 Abs 10 |
| § 46 (Abs 3 aufgehoben) | Entscheidung erster Instanz nach 30. Juni 2011 | § 207h |
| § 47 Abs 1 | Entscheidung erster Instanz nach 30. April 2011 | § 207h |
| § 59 Abs 2 | ab 1. Jänner 2017; Verlassenschaften nach Anhängigwerden | § 207k Abs 1 und 2 |
| § 59 Abs 3 | ab 1. August 2015 (Aufhebung einer Wortfolge) | VfGH G135/2014, BGBl I 1/2015 |
| §§ 62, 63 (30 000 Euro) | Entscheidung zweiter Instanz nach 30. Juni 2009 | Art 16 Abs 4 BGBl I 52/2009 |
| § 63 Abs 4 | ab 23. Mai 2019 | BGBl I 38/2019 |
| § 78 Abs 4 Satz 2 | ab 14. Juli 2023 | § 207q |
| § 80a | ab 1. Jänner 2015; Abs 2 neu ab 23. Mai 2019 | BGBl I 38/2019 |

## Schnittstellen für spätere Pakete

* `Revisionsrekurs.rechtsweg62`, `wertgrenze62`, `unzulaessigNachAbs3`: Rechtsmittel gegen Rekursbeschlüsse. `GBG.Rekursfolgen` und `MRG.Verfahren` sind damit abgeglichen.
* `RevisionsrekursVerfahren.sinngemaess71`.
* `Beschluesse.gerichtGebunden`, `Rechtskraft` (Wirkungen), `Rekurs.zweiseitig48`, `neuerungBeachtlich`.
* § 207k Abs 2 ist nur für § 59 wiedergegeben; die übrigen dort genannten Paragrafen und § 207k Abs 3 gehören zum Verlassenschaftspaket.

## Geänderte veröffentlichte Ergebnisse

Keine. `GBG.Rekursfolgen.revisionsrekursUnzulaessig62Abs3` ist jetzt aus `Revisionsrekurs.unzulaessigNachAbs3` und `wertgrenze62` definiert, mit gleicher Signatur und gleichen Ergebnissen (neuer Satz `gbg_zurueckweisung126_wie_67`). `AussStrG.Geltung.fassungAb` hat neue Einträge nur für Absätze dieses Pakets.

## Rechtsprechung

Aus der Vorbereitung und zusätzlich abgefragt: Justiz je § 36 bis 80a bis 50 Treffer; VfGH zu §§ 46, 47, 54, 62 bis 65, 68, 72 bis 74, 78, 80a. Die Einordnung steht in den Modulköpfen. VfGH: G135/2014 (4. Dezember 2014) hat in § 59 Abs 3 eine Wortfolge aufgehoben (Ablauf 31. Juli 2015), im Modell in `Geltung`; G329/2018 (12. März 2019) sieht die vierzehntägige Rechtsmittelfrist im Erbrechtsverfahren nicht als unsachlich an (Anlass: Antrag des OGH 2Ob157/18d).

## Nicht modelliert

Siehe je Modul. Wesentlich: §§ 48 Abs 3, 51 Abs 2 und 3, 53, 60 Abs 2, 68 Abs 5, 71 Abs 2 und 3 (Teile), 76 Abs 2 (ohne prüfbare Voraussetzung), § 59 Abs 3 Satz 1 (Bewertung nach JN), § 75 Abs 2 Satz 2 (`AussStrG.Einleitung`).

## Mutation

`tools/mutiere.py`, `-j 1`, die zwölf neuen Module und `Geltung`; nach dem ersten Lauf Grenzfälle in `Kostenersatz` ergänzt und dieses Modul erneut mutiert. Zusammen 638 Mutanten, 577 gültig, 562 getötet, 15 überlebt, 61 ungültig. Die 15 Überlebenden sind gleichwertig:

* vertauschte Operanden symmetrischer Verknüpfungen (`Wertung.und`, `Wertung.oder`) in `Rekurs.inhaltAusreichend47`, `neuerungBeachtlich`, `RekursAufhebung.aufhebung57`, `Abaenderungsantrag.grundLiegtVor73`, `Durchsetzung.durchsetzungPflicht79`;
* vertauschte Summanden (Ereignistag und Fristlänge) in `rekursfristEnde46`, `beantwortungsfristEnde48`, `zulassungsfristEnde63`, `revisionsrekursfristEnde65`, `beantwortungsfristEnde68`;
* `bewertungsgrenze59`: Abs 2 und 3 beginnen am selben Tag;
* `geldstrafeUeberHoechstbetrag79`: ohne Umsatzangabe liefern alle Varianten von `hoechstbetrag359` 100 000 Euro (zwei Mutanten);
* `Parteiantrag`: `tagNr 2015 0 1` ist derselbe Tag wie `tagNr 2015 1 1` (zwei Mutanten).

Definitionen ohne gültigen Mutanten sind feste Zuordnungen und Weiterreichungen, deren Fälle durch `decide`-Sätze belegt sind; die zugehörigen Sätze haben deshalb keinen brechenden Mutanten.

## Nicht geprüft

* Kein Gate, kein Vollbau, kein Link-Check der Website (Namen in Code-Schrift nur mit eigenem Skript gegen die Deklarationen verglichen).
* Die Rechtssätze sind nur im Wortlaut gelesen, außer den in den Modulköpfen und im Review genannten Entscheidungen; Treffer jenseits von 50 nicht.
* VfGH zu den übrigen Paragrafen, VwGH, EU-Recht, Gesetzesmaterialien.
* Die verwiesenen ZPO- und EO-Vorschriften wurden nicht erneut geprüft.
