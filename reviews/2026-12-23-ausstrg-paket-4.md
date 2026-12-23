# AußStrG, Paket 4: §§ 101 bis 116 (Unterhalt, Obsorge und Kontakte, HKÜ, Vollstreckbarerklärung)

Stand 23. Dezember 2026. Branch `ausstr-4`. Review und Erledigung: `2026-12-23-ausstrg-paket-4-review.md`; dieser Bericht ist danach berichtigt.

## Umfang

28 Dokumente, 165 Stellen. Neue Module in `AustrianLawLean/AussStrG/`:

| Modul | Inhalt |
| --- | --- |
| `Unterhaltsverfahren` | §§ 101 bis 103 |
| `MinderjaehrigeImVerfahren` | §§ 104 bis 106c |
| `Obsorgeverfahren` | §§ 107 bis 109 |
| `VorlaeufigeMassnahmenKjht` | §§ 107a, 107b |
| `DurchsetzungObsorge` | §§ 110, 111 |
| `Kindesrueckfuehrung` | §§ 111a bis 111f (HKÜ) |
| `Vollstreckbarerklaerung` | §§ 112 bis 116 |

Geändert: `AussStrG/Geltung.lean` (Geltungsbeginn je Absatz, Übergangsbestimmungen), `AussStrG/Adoptionsverfahren.lean` (gemeinsame Funktion `befragung105` für § 105 Abs 2), `Fragen/Ausserstreit.lean` (drei Fragen: Anwalt im Obsorgeverfahren, Kontaktablehnung ab 14, Fristen nach Abnahme durch die Kinder- und Jugendhilfe).

## Lesarten

* § 101 Abs 1 und § 107 Abs 1 Z 1: relative Anwaltspflicht; wer sich nicht vertreten lässt, ist davon nicht erfasst.
* § 101 Abs 2: für Kosten nach der Volljährigkeit sagt Abs 2 nichts (RS0123811).
* § 107a Abs 1 Satz 4: die drei Tage gelten nur für den Rekurs; die Beantwortung hat 14 Tage (§ 48 Abs 2). Andere Lesart: drei Tage für beides.
* § 110 Abs 2 Satz 4: unmittelbarer Zwang bei Kontaktregelungen ist ‚ausgeschlossen‘ (ErläutRV 224 BlgNR XXII. GP zu § 110, gelesen: nur bei Obsorge; für den persönlichen Verkehr nicht vorgesehen).
* § 110 Abs 3 gegen RS0008614 (auch Unverhältnismäßigkeit): das Modell folgt dem Wortlaut; die Spannung steht im Modulkopf.
* § 111 Satz 2 gegen RS0125571 (Begleitung auch von Amts wegen): beides im Kopf.
* § 111c Abs 8 Satz 2: Berichts-, keine Entscheidungsfrist; Ende nach § 23 AußStrG verschoben.

## Übergangsrecht

| Bestimmung | Gilt ab / für | Quelle |
| --- | --- | --- |
| §§ 101, 107 Abs 1 Z 1 | Anträge nach dem 31. Jänner 2013 | § 207i Abs 3 Satz 2 (`antragNach2013`) |
| § 107a Abs 2 | Maßnahmen, die nach dem 31. Jänner 2013 beendet wurden | § 207i Abs 3 Satz 3 |
| § 101 Abs 5 | 14. Jänner 2006, auch laufende Verfahren | § 207a |
| § 102 Abs 1, 2, 4 | 13. Dezember 2003 | § 204 Abs 4 |
| § 104 Abs 3 | anzufechtende Entscheidung nach dem 31. Dezember 2004 | § 204 Abs 5 |
| § 104a | 1. Juli 2010 (Abs 1 Wortlaut ab 1. Februar 2013) | § 207f, § 207i |
| §§ 106a bis 106c | 12. Jänner 2013 (§ 106a Abs 3 ab 26. April 2017) | § 207i Abs 1, § 207m Abs 2 |
| § 107 Abs 1 Z 2a | 14. Juli 2023 | § 207q |
| § 107b | 12. Juni 2026, Verfahren, die nach dem 11. Juni 2026 anhängig werden | § 207u |
| § 110 | Durchsetzungen, die nach dem 31. Dezember 2004 eingeleitet wurden | § 204 Abs 6 |
| §§ 111a bis 111f | 1. September 2017 (§ 111c Abs 2 ab 1. Jänner 2020) | § 207n |

Vorfassungen wurden über die NOR-Nummern verglichen; ihr Inhalt wird nicht gerechnet (`none`), zitiert wird keine alte Fassung.

## Schnittstellen zu anderen Paketen

* `befragung105` (Adoptionsverfahren) ist die eine Antwort für § 90 Abs 1 und § 105; § 90 Abs 2 Satz 2 führt auf `selbststaendigHandeln104`.
* `abaenderungAusgeschlossen` (Abänderungsantrag) gilt für §§ 107 Abs 1 Z 4 und 111d.
* `zwangsmittelZulaessig79` (Durchsetzung) wird in § 110 Abs 2 Satz 2 weiterverwendet.
* Rekursfristen: `eigenfrist107a` und `eigenfrist114` (mit Instanz) als `Eigenfrist46` für `rekursRechtzeitig46`; Rekursbeantwortung nach § 114 über `beantwortungsfrist114` ab der Zustellung der Gleichschrift; Sätze `ausstr_kjht_rekurs_einheitlich` und `ausstr_vollstreck_rekurs_und_beantwortung`.
* `ABGB.KjhtAufgaben.antragRechtzeitig` (acht Tage für den Träger) und die Vier-Wochen-Frist sind verschiedene Fristen.

## Geänderte veröffentlichte Ergebnisse

`Geltung.stand` hatte für diese Absätze noch keine eigene Zeile und gab ab 2005 ‚geltendeFassung‘. Jetzt gilt vor dem genannten Tag ‚fruehereFassung‘. Kein Modul rief `stand` für diese Absätze auf.

| Norm | Vorher (Tag zwischen 2005 und Beginn) | Nachher | Bestimmung |
| --- | --- | --- | --- |
| § 101 Abs 1 | geltendeFassung | fruehereFassung bis 31.1.2013 | § 207i Abs 3 |
| § 101 Abs 5 | geltendeFassung | fruehereFassung bis 13.1.2006 | § 207a |
| § 102 Abs 3 | geltendeFassung | fruehereFassung bis 30.6.2018 | § 207m Abs 1 |
| § 104 Abs 1 | geltendeFassung | fruehereFassung bis 31.1.2013 | § 207i |
| § 105 Abs 1, § 106 | geltendeFassung | fruehereFassung bis 25.4.2017 | § 207m Abs 2 |
| § 107 Abs 1 | geltendeFassung | fruehereFassung bis 13.7.2023 | § 207q |
| § 107 Abs 2 bis 5, §§ 108, 109, § 110 Abs 1 und 2, § 111, § 112 Abs 1, § 115 | geltendeFassung | fruehereFassung bis 31.1.2013 | § 207i |
| § 110 Abs 4 | geltendeFassung | fruehereFassung bis 25.4.2017 | § 207m Abs 2 |

`anhoerung90` rechnet unverändert (nur umgestellt auf `befragung105`). Keine Signatur eines früher veröffentlichten Moduls geändert; neu in `Geltung` die Konstanten und Übergangsfunktionen des Pakets, neu `Adoptionsverfahren.befragung105`. `stand` meldet für § 102 Abs 1, 2 und 4 seit dem Review ab 13. Dezember 2003 ‚geltendeFassung‘. Beide Änderungen an `stand` stehen in `CORRECTIONS.md`.

## Nicht modelliert

Je Modulkopf. Die wichtigsten: Streitwertberechnung im Unterhalt, Verweigerungsrechte bei Auskünften, § 103 Satz 2, Verschwiegenheits- und Ordnungsvorschriften, das HKÜ selbst, die EU-Verordnungen und das ESÜ, pflegschaftsgerichtliche Genehmigung von Vereinbarungen, die Zielfrist des Gerichts nach § 107a Abs 1 Satz 1.

## Rechtsprechung

Alle Treffer der Rechtssatzabfragen je Paragraph (höchstens 50; § 107 mit 50 Treffern mit Grenze 100 nachgeprüft) sind in den Modulköpfen eingeordnet oder als nicht einschlägig aufgezählt. Ein großer Teil unter §§ 102 bis 116 betrifft das AußStrG 1854. VfGH: keine Aufhebung gefunden (Suchworte und Treffer im Review-Bericht, ‚Erledigung‘); G 217/2026 (§ 107a Abs 1 letzter Satz) als unzulässig zurückgewiesen. VwGH nicht abgefragt, Entscheidungstexte nicht gesondert durchsucht.

## Mutation

`tools/mutiere.py -j 1` über die sieben neuen Module, zweiter Lauf nach ergänzten Grenzsätzen:

| Modul | Mutanten | gültig | getötet | überlebt |
| --- | --- | --- | --- | --- |
| Unterhaltsverfahren | 77 | 67 | 46 | 21 |
| MinderjaehrigeImVerfahren | 118 | 90 | 72 | 18 |
| Obsorgeverfahren | 70 | 64 | 45 | 19 |
| VorlaeufigeMassnahmenKjht | 36 | 19 | 18 | 1 |
| DurchsetzungObsorge | 63 | 49 | 32 | 17 |
| Kindesrueckfuehrung | 69 | 48 | 47 | 1 |
| Vollstreckbarerklaerung | 55 | 50 | 29 | 21 |

Die 98 Überlebenden sind gleichwertig: 81 ändern in `nurGeltend p a` eine Nummer auf eine Stelle mit demselben Geltungsbeginn (per Skript gegen `Geltung.fassungAb` verglichen), 17 vertauschen Argumente symmetrischer Verknüpfungen (`Wertung.und`, `Wertung.oder`, Addition im Fristende). Der erste Lauf hatte außerdem echte Lücken (Grenztage der Geltung, die Verknüpfung in `gerichtDarfErsuchen102`, die Drei-Tage-Frist); dafür sind Sätze ergänzt.

Sätze ohne brechenden Mutanten: `ausstr_kind_rechte_und_antraege`, `ausstr_kjht_rekurs_einheitlich`, `ausstr_vollstreck_rekurs_und_beantwortung` (Übereinstimmungssätze). Definitionen ohne Killer: `beendigungDurchVereinbarung109`, `kostenersatz114` (nur gleichwertige Nummernmutanten). Ohne gültigen Mutanten und nicht von Hand mutiert: `abaenderungsverfahren107`, `rechtsmittel107a`, `eigenfrist107a`, `beantwortungsfrist107a`, `uebersetzungAufBundeskosten111c`, `kontaktSicherung111c`, `abaenderungUndKostenHkue111d`, `eigenfrist114`; ihre Ergebnisse prüfen die Sätze des Moduls oder sie sind unmittelbare Weiterleitungen.

## Prüfungen

`check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`, `stellen.py --streng`, `hinweise.py`: alle OK. Geänderte Module und direkte Aufrufer mit `--wfail` gebaut. Kein Gate, kein Vollbau, keine Linkprüfung der Webseite (braucht den Vollbau).

## Nicht geprüft

Materialien zu den Novellen; Volltexte der OGH-Entscheidungen; Vorfassungen inhaltlich je Ergebnis; die Fristen außerhalb der Kalenderjahre 2026 und 2027; die Webseite.
