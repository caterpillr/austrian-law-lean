# Novellen 1. Jänner 2027: vorhandene Module auf den neuen Rechtsstand

Stand 1. Jänner 2027. Kein neues Gesetz. Inoffiziell, keine Rechtsauskunft.

## Umfang

* Teil A: Stellenschlüssel und Modulköpfe auf die geltenden Fassungen (`tools/stellen.py` ohne Fehler).
* Teil B: Rechtsänderungen, die das Modell vorher falsch oder nicht rechnete.
* `site/umfang.json` an die nachgezogenen Gesetzeslisten angepasst.
* Teil „Liste“: Abgleich der Dokumentnummern (neue Fassungen, außer Kraft getretene Normen mit `ausser_kraft` in `stand/`),
  Gesetzeslisten der Webseite nachgezogen. Grundlage war ein RIS-Abgleich mit 351 Zeilen.

## Geänderte Ergebnisse

Die alten Fassungen bleiben mit Jahr oder Datum rechenbar.

| Norm | Neu | Was das Modell jetzt rechnet |
|---|---|---|
| § 41 Abs 4 und 5 FLAG | Kein Freibetrag; Satz 3,615 % (2027), 2,615 % (2028, 2029), 2,7 % (ab 2030) | Dienstgeberbeitrag mit Jahr, Satz in Hunderttausendsteln; Kammerumlage 2 folgt |
| § 9 KommStG | Freibetrag entfällt | 3 % ab dem ersten Euro; `steuer` hat eine neue Eingabe Jahr |
| § 9 Abs 11, §§ 5 bis 7 FSchStG | Änderungen erst ab 2028 | 2027: nur die Pauschalen des § 3 Abs 4 neu |
| § 12 Abs 2 IESG | neue Fassung | Zuschlag nach dem neuen Text |
| §§ 7 bis 9 VersStG | neue Fassung erst ab 2028 | 2027 gilt noch die alte Fassung samt Sondervorauszahlung |
| § 5 ErdgasAbgG, § 2 EnAbgVergG | Erdgas je MWh (5,722, Wasserstoff 5,932; Selbstbehalt 0,5185 Euro) | `satz` (je m³) liefert ab 2027 `none`, neu `satzMWh` |
| § 10 Abs 7 AlkStG | Bagatellgrenze 10 Euro | `nachBagatellgrenze` |
| § 77 Abs 1 MinBestG | Fälligkeit 15. Dezember für Zeiträume ab 2026 | `faelligTag` |
| § 25 Sbg. LStG (seit 23. 12. 2026) | Bauverbot bis 10 m ab Straßengraben mit Anspruch auf Ausnahme, Gebäude mindestens 5 m | `pruefeNeu`; Fragen und Befunde angepasst. `pruefe` bleibt für die Fassung davor |
| §§ 20 bis 22 Sbg. LStG (seit 23. 12. 2026) | Planungsgebiet jetzt § 21, Gemeindeanteile § 20 Abs 2, Schutzanlagen § 22 | Funktionen umnummeriert und neu; alte Kostenanteile entfernt |
| § 26 Sbg. LStG (seit 23. 12. 2026) | Zustimmungspflicht nur innerorts, außerorts zusätzliche Voraussetzungen, Widerruf, Beseitigung, Kosten | `zustimmungVoraussetzungen` u. a.; Fragen angepasst |
| BAO (u. a. §§ 48d, 49, 57, 63, 85 bis 86a, 97 bis 99b, 111, 112a, 121a, 158, 211, 213, 215a, 299 bis 307, 323) | Neufassungen durch BGBl. I Nr. 129/2026 u. a. | neue Stellen und Zitate; `ueberweisungZumutbar` (§ 211); Mängel und Anbringen ab 2027 teils `offen` |
| Art. 121 Abs 4a B-VG | jährlicher Bericht über Ruhe- und Versorgungsbezüge | nur zitiert (`@nicht-modelliert`) |
| § 30a Abs 10 FinStrG | Abs 1 bis 9 sinngemäß für § 33 Abs 5 Satz 2 | nur zitiert |

Nur Wortlaut oder Kopf, ohne anderes Ergebnis: u. a. FHG, TabStG, GelverkG, PartG, Jagd- und Fischereiabgaben, GSVG § 102a.
Bereits vorher für 2027 modelliert und nur in `stand/` nachgezogen: unter anderem AlVG, AMPFG, SBBG, GSVG Wochengeld.

## Offen

Folgepakete (Modul rechnet noch die Fassung davor, Hinweis im Modulkopf, soweit genannt):

* **Sozialhilfe-Grundsatzgesetz** §§ 2 bis 5, 7, 10 (Neufassung BGBl. I Nr. 148/2026; Länder haben zwölf Monate). Kopfhinweis in `SHGG`.
  Die Module `WMG`, `WWBG` und die Landesmodelle zur Sozialhilfe beziehen sich weiter auf die Fassung davor.
* **Sbg. LStG** §§ 17 bis 19, 23 und 24 (neu, LGBl. Nr. 143/2026): nicht modelliert.
* **Bgld. LBetreuG** §§ 2, 5a, 11, 11a (§§ 5a und 11a ohne Text im RIS), **Vbg. KJHG** § 47, **Sbg. L-VG** Art. 13 (Wahlkreise).
* **AWG § 79** (neue Tatbestände zur EU-Abfallverbringung), **KGG Anlage 1** (neue Tarifposten). Kopfhinweise gesetzt.
* **EStG § 0:** der neue Kopf `NOR40280831` liefert im RIS keinen Text.
* **ADBG:** Der Auftrag nannte ein „Abgabendatenbereitstellungsgesetz 2027“ zu § 21 ADBG. Ein solches Gesetz wurde nicht gefunden;
  § 21 ADBG 2027 (`NOR40283488`) nennt 21 Tage und passt zur Übersichtszeile Fristen. Zeile unverändert.
* **Angekündigte Fassungen** (Wirksamkeit später, z. B. L-VBG Salzburg ab 1. 7. 2027, BMSVG, GrEStG): nicht gerechnet.
* **Außer Kraft getretene Normen** sind in `stand/` datiert. Verordnungen mit Jahresbeträgen rechnen die Module jahresgebunden;
  ob jeder Betrag für 2027 erfasst ist, wurde nicht einzeln geprüft. Module zum ADBG 2021 nennen auch das ADBG 2027,
  wurden aber nicht Paragraf für Paragraf darauf umgestellt.
* **Übersichtsseiten:** Viele Zeilen (u. a. `betraege.md`, `fristen.md`, `altersgrenzen.md`, `fischen.md`, `zelten.md`,
  `landesabgaben.md`) verlinken noch die Dokumente vor dem 1. Jänner 2027. Nachgezogen sind nur die Links, an denen ein Test
  anschlug (GSVG § 102a, HDG § 65, BSVG § 24, Oö. Wohnbeihilfen-Verordnung § 2, BAO §§ 121a und 125, Tir. NPG Hohe Tauern § 3);
  dort wurde der neue Text verglichen.

## Mutationsprüfung

`tools/mutiere.py` über die Module mit geänderten Funktionen. Lücken an den geänderten Stellen sind mit Grenzfällen geschlossen.
Verbleibende Überlebende liegen in unveränderten Funktionen oder sind gleichwertig (Vergleich am Punkt, an dem beide Zweige null
geben, etwa an der Freibetragsgrenze 1 095 Euro oder im offenen Zweig von `beitrag`).

## Nicht geprüft

Rechtsprechung zu den neuen Fassungen wurde nicht neu abgefragt. Gesamtfassungen wurden nicht neu geholt.

## Endkontrolle

Der ganze Diff ist gelesen. Am geltenden Wortlaut verglichen: § 41 FLAG, § 9 Abs 11 und 12 FSchStG, §§ 5 und 8 Abs 10 ErdgasAbgG, §§ 2
und 4 EnAbgVergG, §§ 77 und 84 MinBestG, § 12 Abs 2 Z 36 bis 38 VersStG und §§ 20 bis 22, 25, 26 und 47 Sbg. LStG. Kein falsches
Ergebnis gefunden. `site/umfang.json` ist an die neuen Gesetzeslisten angepasst.

Nicht am Wortlaut nachgelesen: die übrigen BAO-Paragrafen, IESG, KommStG, AlkStG, TabStG, FHG, ORFBeitrG und WKG (nur der Diff gelesen).

Keine Rechtsauskunft.

## Gate

Volles Gate am 1. Jänner 2027 auf `c33c78490` (gemeinsam mit PR #1502, PR #1499, PR #1495): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
