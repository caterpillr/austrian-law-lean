# AußStrG, Paket 3: Abstammung, Adoption, Ehe, Anerkennung, §§ 81 bis 100 (BGBl. I Nr. 111/2003)

Stand: 23. Dezember 2026, Zweig `ausstr-3` (auf `ausstr-2`); zweitgelesen, Befunde in `2026-12-23-ausstrg-paket-3-review.md`, Abschnitt „Erledigung“. Keine Rechtsauskunft.

## Umfang

23 Dokumente (§§ 81 bis 91d, 93 bis 100; § 92 ist aufgehoben) im Rechtsstand `stand/AussStrG-20003047.json`, dazu §§ 204, 207a, 207e, 207i, 207r und die Vorfassungen zu §§ 81, 82, 83, 88, 89, 90, 93 und 95 als `historisch`. `tools/stellen.py --streng` über die fünf Module: 109 von 109 Absätzen und 195 von 195 Sätzen zugeordnet.

| Modul (`AussStrG/`) | Bestimmungen |
| --- | --- |
| `Abstammungsverfahren` | §§ 81 bis 85 |
| `Adoptionsverfahren` | §§ 86 bis 91 (dazu § 192 Abs 1 Satz 3 ABGB zum Tod) |
| `AuslandsAnerkennung` | §§ 91a bis 91d, 97 bis 100 |
| `Eheverfahren` | §§ 93 bis 96 |

`Geltung` ist um die Absätze dieses Pakets und die §§ 204, 207a, 207e, 207i, 207r erweitert. Neue Fragen in `Fragen/Ausserstreit`: ‚Kann ich nach dem Scheidungstermin meinen Antrag noch zurückziehen?‘ und ‚Brauche ich für die einvernehmliche Scheidung einen Anwalt?‘.

## Fristen

| Frist | Funktion | Rechnung |
| --- | --- | --- |
| Rekurs und Rekursbeantwortung gegen Anerkennungsentscheidungen, ein oder zwei Monate (§ 91b Abs 4, § 98 Abs 4) | `AuslandsAnerkennung.rekursfristAnerkennung` | `Fristen.monatsfrist23` |
| 30 Jahre statt zehn (§ 83 Abs 5) | `Abstammungsverfahren.nachDreissigJahren83` | `Abaenderungsantrag.nachZehnJahren74` mit dem Ende nach 360 Monaten |
| Sechs Wochen (§ 95 Abs 1) | `Eheverfahren.naechsterTermin95` | `Fristen.wochenfrist23` |
| Unterbrechung höchstens zwei Jahre (§ 84 Abs 2 Z 2) | `unterbrechungZulaessig84` | Monatszahl als Eingabe |

**Verhältnis zum Rekurs aus Paket 2:** `AuslandsAnerkennung.rekursfrist` gibt ohne Anerkennungsverfahren genau `Rekurs.rekursfristEnde46` zurück (Satz `ausstr_anerkennung_rekursfrist_wie_46`), sonst die Sonderfrist. `AuslandsAnerkennung.rechtzeitigAnerkennung` prüft die Rechtzeitigkeit über `Rekurs.rekursRechtzeitig46` mit `Eigenfrist46.endet`; `Rekurs.beantwortungsfristEnde48` nimmt ebenfalls `Eigenfrist46`.

## Verweise auf andere Bestimmungen

| Stelle | Verweis | Umsetzung |
| --- | --- | --- |
| § 83 Abs 3 Satz 2 | § 17 | `Verfahrensfuehrung.einwendungsverzicht` |
| § 83 Abs 5 | § 74 Abs 5 | `Abaenderungsantrag` |
| § 83 Abs 4 (Gegenfall) | § 78 | `Kostenersatz.ersatz78` |
| § 83 Abs 1, § 94 Abs 1 | mündliche Verhandlung | `Verhandlung.tagsatzung true` |
| § 85 Abs 2 Satz 3 | selbständig anfechtbar | `Rekurs.anfechtungsweg45` |
| § 87 Abs 1 | § 40 | Tag der Entscheidung als Eingabe |
| § 90 Abs 1 Z 1 | § 105 | `anhoerung90` (Ausnahmen des Abs 2), `anhoerungDurchAndere105` (Abs 1 Satz 2) |
| § 90 Abs 2 Satz 2 | § 104 | nicht modelliert (späteres Paket) |
| § 90 Abs 2 | § 72 | `Abaenderungsantrag.abaenderungStatthaft72` mit `Verfahrensart72.annahmeAnKindesStatt` |
| § 94 Abs 3, § 96 Abs 3 | § 43 | `Rechtskraft.wirktAb` (§ 96); § 94: formelle Rechtskraft (Zurücknahme) bzw. erster Tag der Wirkung (Tod) als Eingabe |
| § 43 Abs 1 Z 2 EPG | §§ 93 bis 99 | genannt: für eingetragene Partner sinngemäß, ohne eigene Eingabe |
| § 95 Abs 2 | § 30 Abs 2 | nur genannt, nicht nachgebaut (siehe `Vergleich`) |

In den §§ 81 bis 100 steht kein Verweis auf die ZPO.

## Lesarten und Annahmen

* § 83 Abs 2 Satz 3: ohne Hinweis in der Ladung keine Zurücknahmefiktion.
* § 85 Abs 3: unmittelbarer Zwang nur für Gewebeproben ohne Verletzung der körperlichen Integrität und bei bestehender Mitwirkungspflicht; über Beugemittel nach § 79 sagt `unmittelbarerZwang85` nichts.
* § 86 Abs 2: Vollmacht nur in öffentlicher oder beglaubigter Urkunde.
* § 87 Abs 1 und § 94 Abs 3: am Tag der Entscheidung bzw. der Rechtskraft ‚offen‘.
* § 93 Abs 1 Satz 1: Lesart als besondere Regel, auch im Rechtsmittelverfahren kein Notar; selbst auftreten außer im Revisionsrekurs.
* § 94 Abs 3: Zurücknahme bis zur formellen Rechtskraft (2 Ob 181/06s); beim Tod zählt der erste Tag der Wirkung nach § 43 (RS0041706).
* § 91b Abs 1, § 98 Abs 1: ohne rechtliches Interesse kein Antragsrecht.
* § 91d nennt nur Völkerrecht, § 100 auch EG-Rechtsakte: Unionsrecht geht auch in Adoptionssachen vor (Anwendungsvorrang, nicht aus § 91d). Ist der Vorrang offen, ist das Ergebnis offen.
* § 95 Abs 1a: keine Rechtsfolge bei fehlender Bescheinigung.
* § 95 Abs 2 Satz 2: maßgeblich ist die Schriftform bei der Erklärung; kommt sie später, ‚offen‘.

## Übergangsrecht

| Absatz | gilt im heutigen Wortlaut ab | Quelle |
| --- | --- | --- |
| §§ 81 bis 87, 89 Abs 1, 91, 93 Abs 1 bis 3, 94, 96 bis 100 (soweit nicht unten) | 1. Jänner 2005 | § 199 |
| § 82 Abs 2 | 1. Juli 2018 | § 207m Abs 1 |
| § 82 Abs 3 | 14. Jänner 2006 | § 207a |
| § 83 Abs 5 | 1. April 2009 | § 207c |
| § 88 Abs 1, § 90 Abs 1 | 26. April 2017 | § 207m Abs 2 |
| § 89 Abs 2 | 12. Jänner 2013 | § 207i Abs 1 |
| § 90 Abs 3, §§ 91a bis 91d | 1. Jänner 2010 | § 207e |
| § 93 Abs 4 | 1. September 2024 | § 207r |
| § 95 Abs 1 (Antrag) | 1. Jänner 2010 | § 207e |
| § 95 Abs 1a | 1. Februar 2013 | § 207i Abs 3 |
| § 95 Abs 2 | 14. Juli 2023 | § 207q |
| § 95 Abs 3 | 1. Jänner 2020 | RIS (Dachverband) |
| § 86 (Zustimmung), § 93 Abs 1 Satz 2 (Antrag), § 95 Abs 2 (Verzicht) | ab 2005, davor altes Recht | § 204 Abs 1 bis 3 |

Die Funktionen ohne Tag als Eingabe gelten nur für die heutige Rechtslage. § 207m Abs 1 knüpft an anhängige Verfahren; `parteistellung82` rechnet nach dem Tag der Verfahrenshandlung.

## Schnittstellen für spätere Pakete

§ 90 Abs 2 Satz 2 verweist auf § 104, § 90 Abs 1 Z 1 auf § 105, § 93 Abs 3 und § 96 Abs 4 auf § 98 EheG (nicht in `EheG` nachgebaut). §§ 101 ff sind nicht berührt.

## Geänderte veröffentlichte Ergebnisse

Keine geänderte Signatur an veröffentlichten Modulen der früheren Stände; die Änderungen an Modulen aus Paket 2 stehen im Review zu Paket 3, Abschnitt „Erledigung“. Neu in `Geltung`: `fassungAb91a`, `fassungAb95a`. Die neuen Zeilen in `Geltung.fassungAb` ändern `stand`, `nurGeltend` und `fassungAb` für folgende Paare, die bisher kein Modul benützt hat:

| Modul/Norm | Vorher | Nachher (vor dem genannten Tag) | Bestimmung |
| --- | --- | --- | --- |
| `Geltung.stand 82 2` | geltende Fassung ab 2005 | frühere Fassung vor 1. 7. 2018 | § 207m Abs 1 |
| `Geltung.stand 82 3` | ebenso | vor 14. 1. 2006 | § 207a |
| `Geltung.stand 83 5` | ebenso | vor 1. 4. 2009 | § 207c |
| `Geltung.stand 88 1`, `90 1` | ebenso | vor 26. 4. 2017 | § 207m Abs 2 |
| `Geltung.stand 89 2` | ebenso | vor 12. 1. 2013 | § 207i Abs 1 |
| `Geltung.stand 90 3` | ebenso | vor 1. 1. 2010 | § 207e |
| `Geltung.stand 93 4` | ebenso | vor 1. 9. 2024 | § 207r |
| `Geltung.stand 95 1` | ebenso | vor 1. 1. 2010 | § 207e |
| `Geltung.stand 95 2` | ebenso | vor 14. 7. 2023 | § 207q |
| `Geltung.stand 95 3` | ebenso | vor 1. 1. 2020 | RIS |

## Rechtsprechung

Justiz am 23. Dezember 2026 je Paragraf bis 50 Treffer, § 97 bis 100 von 112 (**12 nicht geholt**, also kein ‚nichts Weiteres gefunden‘ für § 97). VfGH über alle Paragrafen außer §§ 91c und 91d sowie drei Volltextsuchen: keine Aufhebung gefunden. VwGH nicht abgefragt. Volltextsuchen nach Normzitaten und Stichproben der Entscheidungstexte (2 Ob 238/13h, 1 Ob 236/21v, 3 Ob 148/14g, 9 Ob 40/24h, 1 Ob 72/19y, 2 Ob 157/18d). Die eingeordneten Rechtssätze stehen im Kopf der Module. Zu einer Vermutung oder Beweisvereitelung bei verweigerter Mitwirkung (§ 85) wurde nichts gefunden (Rechtssatzsuche und Volltext). Die meisten Treffer zu §§ 93, 95, 97 und 98 betreffen das AußStrG 1854.

## Nicht modelliert

Verfahren nach Völkerrecht und EU-Verordnungen (Brüssel IIb-VO (EU) 2019/1111, Haager Übereinkommen); § 104 (Verweis in § 90 Abs 2); die Anleitung nach § 95 Abs 2 im Einzelnen; die Organisation nach § 85 Abs 3 Satz 2; die Verständigung der Personenstandsbehörde im Einzelnen; § 204 Abs 4 bis 8, § 207i Abs 2 und Abs 3 Satz 2 und 3.

## Mutation

Erster Stand, vor der Zweitlesung (`tools/mutiere.py -j 1`, vier neue Module, `Geltung` nicht mitmutiert); der Lauf nach der Überarbeitung steht im Review, Abschnitt „Erledigung“:

| Modul | gültig | getötet | überlebt | ungültig |
| --- | --- | --- | --- | --- |
| `Abstammungsverfahren` | 79 | 77 | 2 | 26 |
| `Adoptionsverfahren` | 69 | 69 | 0 | 15 |
| `AuslandsAnerkennung` | 58 | 52 | 6 | 33 |
| `Eheverfahren` (zweiter Lauf) | 79 | 79 | 0 | 17 |

Überlebende: sieben vertauschen die Argumente von `Wertung.und` bzw. `Wertung.oder` (vertauschbar, also gleichwertig): `parteistellung82`, `mitwirkungspflicht85`, `grundLiegtVor` (zweimal), `verweigern`, `ergebnis`, `antragsbefugt`. Einer ändert im Testwert `keinVorrang` die Quelle, die bei ‚nichts anderes bestimmt‘ keine Rolle spielt. Die drei Überlebenden des ersten Laufs in `Eheverfahren` (Absatznummer in den Stichtagsprüfungen zu § 95) haben Grenztests bekommen. Sätze ohne brechenden Mutanten prüfen Definitionen, für die das Werkzeug keinen gültigen Mutanten bildet (reine Fallunterscheidungen) oder zeigen die Gleichheit mit einer Funktion eines anderen Moduls.

## Nicht geprüft

Kein Gate, kein Vollbau, kein Link-Check (auf Anweisung). Die Fassungen vor 2005 (AußStrG 1854) sind nicht gelesen.
