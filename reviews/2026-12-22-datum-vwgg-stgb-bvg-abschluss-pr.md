# Abschlussreview: Allaussagen Jahresfristen, VwGG §§ 47–51, StGB §§ 286, 287, 304–309, VOG § 10, B-VG

Inoffiziell, keine Rechtsauskunft.

Ein frischer Claude-Agent hat ohne Kenntnis der früheren Reviews die neuen und geänderten Lean-Dateien gegen den
Wortlaut der angeführten Bestimmungen gelesen (nichts gebaut). Ergebnis: Klasse 1: keine, Klasse 2: keine, Klasse 3: fünf.

**Grenzen:** Dem Agenten lag der Wortlaut der Art 126b bis 127c B-VG nicht vor; die Dateien zum Rechnungshof hat er nur
auf Übereinstimmung von Satz und Docstring geprüft. Sie wurden danach gegen die wörtlichen Zitate im Kopf von
`AustrianLawLean/BVG/RechnungshofPruefung.lean` verglichen (nicht neu im RIS gelesen), ohne Fund. Die angeführten
Rechtssätze hat er nicht nachgelesen.

## Funde und Erledigung

| Nr. | Klasse | Fund | Erledigung |
| --- | --- | --- | --- |
| 1 | 3 | `VOG/AntragAllaussagen.lean`, `abs1a_grenze`: ‚scharf‘ gilt nur im Monatsraster; nach dem Wortlaut enden die drei Jahre an einem Tag im 36. Monat (ebenso bei Abs 1 Satz 1). | Befund und Docstring nennen die Grenze jetzt als Grenze des Modells und sagen, welche Anträge es zu Unrecht als rechtzeitig rechnet. Die Monatsrechnung selbst steht im unveränderten Modul `VOG.Antrag`. |
| 2 | 3 | `VOG/AntragAllaussagen.lean`: Der Beginnmonat im Zweig des Abs 1a ist eine Lesart (Abs 1a nennt keinen Beginn). | Als Lesart im Befund und im Docstring gekennzeichnet. |
| 3 | 3 | `VwGG`: ‚Nein für den Revisionswerber‘ und ‚nie‘ gelten nur für die §§ 47 bis 51; der Befund nannte die §§ 52 bis 59 außerdem ‚nicht modelliert‘, obwohl eigene Module unter `VwGG/` sie erfassen. | Antwort, Annahme (keine Klaglosstellung, § 55), Docstring und Befund berichtigt. |
| 4 | 3 | `VwGG/Aufwandersatz.lean`, `weitesteEntfernung`: trägt `@key p49/abs6/satz4`, bildet aber nicht ab, an wen gezahlt wird (auch nicht bei Gleichstand). | Bestand im unveränderten Basismodul, hier nicht geändert; offen. |
| 5 | 3 | `VwGG/Aufwandersatz.lean`, `tarifklasse`, `fahrkostenErsatz`: ‚im Inland‘ und ‚notwendiges Ausmaß‘ (§ 49 Abs 3 Satz 1) sind weder Eingabe noch genannte Annahme. | Bestand im unveränderten Basismodul, hier nicht geändert; offen. |

Zusätzlich beim Abschluss berichtigt: im Kopf von `StGB/KorruptionAllaussagen.lean` standen § 308 Abs 3 und § 309 Abs 3
unter der Grenze von 300 000 Euro, die es dort nicht gibt; in `Fragen/UnterlassungVerhinderungAllaussagen.lean` war
die Stufe zwischen 2,5 und 3,0 Promille missverständlich beschrieben.
