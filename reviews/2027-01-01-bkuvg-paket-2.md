# B-KUVG Paket 2: Leistungsrecht, Allgemeines und Gemeinsames der Krankenversicherung (§§ 31 bis 61)

Stand 1. Jänner 2027, Gesetzesnummer 10008215. Keine Rechtsauskunft.

## Umfang

§§ 31 bis 61 nach dem Paketplan aus Paket 1. Am Gesetz geprüft: Zweiter Teil, Abschnitt I (Allgemeine Bestimmungen, §§ 31 bis 50) und
Abschnitt II, 1. Unterabschnitt (Gemeinsame Bestimmungen, §§ 51 bis 61). § 61a beginnt den nächsten Unterabschnitt und gehört zu Paket 3.
33 Bestimmungen (mit §§ 53a, 55a, 60a; § 47 ist nicht in der RIS-Liste). Die Fassungen zum 1. Jänner 2027 und zum 1. Jänner 2030 sind
dieselben; keine hat einen späteren Beginn als 1. Jänner 2026. Die Dezember-Novellen ändern sie nicht.

| Modul (`AustrianLawLean/BKUVG/`) | Paragrafen | Neu oder geändert |
|---|---|---|
| `Leistungsbeginn` | §§ 31 bis 33, 36, 37, 42 | neu |
| `Ruhen` | §§ 34, 35, 38 bis 41 | neu |
| `Auszahlung` | §§ 44 bis 46, 48 bis 50 | neu |
| `Krankenversicherung` | §§ 51 bis 55a, 57 | neu |
| `Kostenerstattung` | §§ 58 bis 61 | neu |
| `Angehoerige` | § 56 (und § 20b Abs 1, 3) | geändert |
| `Leistungen` | § 43, § 55 Abs 1a | geändert |

Regeln, die mit dem ASVG gleich sind, werden von dort übernommen (importiert), nicht neu geschrieben.
Dazu fünf Fragen, drei Fristen, eine Altersgrenze, drei Befunde.

## Geänderte Ergebnisse und Signaturen

Auch in `CORRECTIONS.md`.

* `Leistungen.rechtzeitig` liefert `Wertung` statt `Bool`: Am Werktag nach einem Fristende am Wochenende `offen` (früher verfallen).
  Nachgezogen: `Faelle.Beamtenversicherung` und die Frage zur Kostenerstattung (jetzt 13. Juli 2027). Neu: `rentenrateRechtzeitig`.
* `Angehoerige.anspruch`: Neue Pflichteingaben `ausbildungImAusland`, `abs9Ausschluss`, `auslandsErwerbAbs10`; neue Verhältnisse
  `frueherEhegatte`, `pflegendeNachAbs6a`; neue Ergebnisse `offen` und zwei Ausschlussgründe. Früher galt trotz § 56 Abs 9 oder 10
  „Angehöriger“ und ein Kind in Ausbildung im Ausland als nicht angehörig (Abs 4).
* `zusatzbeitragPflichtig` nimmt pflegende Angehörige nach § 56 Abs 6a aus (§ 20b Abs 3 Z 1).

## Tragende Stellen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `Leistungsbeginn.entstandenAm` | § 31 | Entstehen, sobald die Voraussetzungen erfüllt sind |
| `Leistungsbeginn.unfallLeistungAnfall` | § 32 Abs 3 | zwei Jahre ab dem Versicherungsfall |
| `Leistungsbeginn.todestag` | § 33 Abs 2, 3 | Jahr ohne Nachricht, früherer gerichtlich festgestellter Tag |
| `Leistungsbeginn.erhoehungWirkt` / `herabsetzungWirkt` | § 37 | Anmeldung oder Verfahrenseinleitung; Ende des Folgemonats bei Besserung |
| `Ruhen.verwirkt` | § 34 Abs 1 | vorsätzliche gerichtlich strafbare Handlung, Urteil |
| `Ruhen.auslandRuht` | § 35 Abs 1 bis 3, 6 | Renten der Unfallversicherung ruhen nicht, Zustimmung |
| `Ruhen.entziehungWirkt` | § 40 Abs 3 | Ende des Monats nach Zustellung des Bescheids |
| `Auszahlung.aufrechenbar` | § 44 Abs 2, 3 | Hälfte der Nettoleistung |
| `Auszahlung.rueckforderung` | § 49 Abs 2 | nicht nach drei Jahren ab Kenntnis |
| `Auszahlung.bezugsrang` | § 50 Abs 1 | Ehegatte, Kinder, Eltern, Geschwister in häuslicher Gemeinschaft |
| `Krankenversicherung.anspruch` | § 55 Abs 1, 3, 4 | während der Versicherung, schon bestehende Krankheit |
| `Krankenversicherung.zustaendig` | § 55a | Wechsel der Versicherung während eines Versicherungsfalls |
| `Kostenerstattung.kostenersatz` | § 59 | Betrag, den der Vertragspartner gekostet hätte |
| `Kostenerstattung.bareHoechstens` | § 61 | 80 vom Hundert der tatsächlichen Kosten |
| `Angehoerige.anspruch` | § 56 | Abs 1 bis 10 |

## Wortvergleich mit ASVG und GSVG

Wortähnlichkeit B-KUVG gegen ASVG bzw. GSVG: §§ 39, 42 1,00; § 57 ↔ ASVG § 128 1,00; § 53a ↔ 0,99; § 33 ↔ ASVG § 87 0,98;
§ 34 ↔ ASVG § 88 0,60 (keine Selbstbeschädigung, kein Urteilsersatz); § 35 ↔ ASVG § 89 0,53; § 40 ↔ ASVG § 99 0,30 und GSVG § 67 0,54;
§ 45 0,57; § 46 0,54 (September statt Oktober); § 55 niedrig; § 59 ↔ ASVG § 131 0,47 (voller Vertragstarif statt 80 %).
Die übrigen Paare liegen zwischen 0,57 und 0,97. Die Unterschiede sind nicht geglättet.

## Nicht modelliert

Die `@nicht-modelliert`-Zeilen in den Modulen nennen je die Stelle, den Grund und die Folge. Die 32 verbleibenden Fehler von
`stellen.py --streng` über die sieben Module sind alle Stellen der §§ 63 und 85 in `Leistungen` (Paket 3, schon vorher so).

## Zweifel am Gesetzestext und an Lesarten

* § 35 Abs 1 nennt in der Klammer § 107 (vorläufige Versehrtenrente) nicht: Bei diesen Renten `offen`.
* § 35 Abs 2 Z 2 („Rentenansprüche“) hat neben Abs 1 wenig Anwendungsbereich; Überschrift des § 34 weicht vom Text ab.
* § 40 Abs 3 unterscheidet anders als ASVG und GSVG nicht nach Besserung.
* § 35 Abs 3 Z 2 lit a und b als Alternativen gelesen (Lesart im Modul).
* `einzigePersonNachAbs6` in `Angehoerige` behält seine frühere Voreinstellung `true`.

## Verordnungen und Satzung

Keine Verordnung oder Kundmachung mit Beträgen oder Fristen zu diesen Paragrafen gefunden. Die Satzung der BVAEB für 2027 wurde
über eine Websuche nicht gefunden und nicht gelesen; von ihr abhängige Werte sind Eingaben oder `offen`.

## Rechtsprechung

Abgefragt (OGH, VwGH): §§ 35, 44, 49, 51, 56, 59. Treffer nur beim OGH: § 44 sechs, § 49 zwei, § 56 drei (RS0134061, RS0086022,
RS0112720), § 59 fünf (RS0131108, RS0112196, RS0126108, RS0103536, RS0103537). Texte gelesen zu §§ 44, 49, 59. Die übrigen Paragrafen
wurden nicht abgefragt, Materialien nicht gelesen.

## Übersichtsseiten und vorhandene Seiten

`fristen` (drei Zeilen zu § 43), `altersgrenzen` (27, Mitversicherung), drei Befunde. Nicht aufgenommen: der Bestattungskostenzuschuss
(§ 51 Abs 5, Ermessen) auf der Beträgeseite; die Dienstgebermeldung des § 58 Abs 2 (Pflicht des Dienstgebers, kein Privater).
Die Anmerkung der Altersgrenzenseite zu öffentlich Bedienstete und die Diagramme zur Sozialversicherung (ASVG) widersprechen nicht.

## Mutationsprüfung

`tools/mutiere.py -j 1`, Überlebende: `Leistungsbeginn` 1 von 10, `Ruhen` 0 von 70, `Auszahlung` 7 von 61, `Krankenversicherung` 1 von 50,
`Kostenerstattung` 0 von 39, `Angehoerige` 2 von 132, `Leistungen` 2 von 50. Alle sind gleichbedeutend oder ändern nur eine Beispieleingabe
(Begründung in den Modulen). Nach den nachgetragenen Beispielen wurden die betroffenen
Module bzw. `zusatzbeitrag` neu mutiert.

## Nicht geprüft

Kein Gate, kein Vollbau, keine Linkprüfung der gebauten Seite. `zitate_gate`, `hash_gate`, `kernlogik`, RIS-, Gesetzes-,
Rechtsprechungs-, Quellen- und Übersichtstests enden mit OK; `hinweise.py --nur-fehler` 0 Fehler.

Hinweise der Vorprüfung, begründet belassen: `bargeldlos` und `weiterzugewaehren` geben eine Eingabe wieder, weil das Gesetz genau
daran anknüpft; `anspruch_beispiele` und `zulaessig_iff` gab es schon; die Hinweise zu älteren Fragen stammen nicht aus diesem Paket.

## Endkontrolle

Normtext der §§ 31 bis 61 gelesen und mit allen sieben Modulen, den Fragen und den Übersichtszeilen verglichen. Kein falsches Ergebnis
gefunden. Geändert: In der Frage zum Wahlarzt entfällt „nicht mehr als Ihre Kosten“, weil die Höhe bei Kosten unter dem Vertragstarif
offen ist. Nicht nachgelesen: die Rechtssätze und die verwiesenen Bestimmungen des ASVG.

## Gate

Volles Gate am 1. Jänner 2027 auf `62152266e`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
