# ASVG Restpaket (AP ASVG-28)

Stand 30. Dezember 2026. §§ 9, 175, 176, 179, 181, 181b, 182, 205, 205a, 207, 333, 644 Abs 4, 653 Abs 3.

## Ausgangslage

`stellen.py --bericht --paragraphen ASVG 9 175-176 179 181 181b 182 205 205a 207 333 644 653` zeigte vorher 50 von 135 Stellen ohne
Nennung, danach **126 Stellen, 0 ohne Nennung**. Über das ganze Gesetz (1 bis 850) **8799 Stellen, 0 ohne Nennung** (§ 253b: Text nicht im
Zwischenspeicher; § 828 wegen der doppelten Nummer nicht mitgezählt).

Meist fehlten nur Stellen-Schlüssel; die Regeln waren gerechnet. §§ 9, 644 Abs 4 und 653 Abs 3 sind weiter nur begründet, nicht gerechnet
(Verordnungsermächtigung; § 502 Abs 4; §§ 238 und 243 alter Fassung für vor 1955 Geborene).

Weil die vier alten Module damit erstmals Schlüssel tragen, sind alle Absätze und Sätze ihrer Fassungsliste zugeordnet
(`stellen.py --streng` über die sechs Module: 143/143 Absätze, 306/306 Sätze, 0 Warnungen).

## Neu gerechnet

| Funktion | Stelle | Tragende Worte |
| --- | --- | --- |
| `Gleichgestellt176.gleichstellung` | § 176 Abs 1 Z 1 bis 13 | „Den Arbeitsunfällen sind Unfälle gleichgestellt, die sich bei nachstehenden Tätigkeiten ereignen“; Ausschlüsse der Z 2 „vorsätzlich herbeigeführt“, „ein Leistungsanspruch besteht“; Z 7 lit b „keine Bezüge“, „Zusatzversicherung“, „Antrag“; Z 13 „nicht in den Anwendungsbereich der Z 5 oder 8“ |
| `krankheitGleichgestellt` | § 176 Abs 2 | „unter den dort angeführten Voraussetzungen“ |
| `leistungen` | Abs 3 | „auch gewährt, wenn sie nicht unfallversichert sind“ |
| `wegGleichgestellt` | Abs 5 | „§ 175 Abs. 2 Z. 1 und Abs. 6 sind entsprechend anzuwenden“ |
| `naheAngehoerige`, `istCoworking`, `istHomeoffice` | § 175 Abs 1a Z 1 | „Verwandte der ersten, zweiten und dritten Parentel“, „angemietete Büroräumlichkeiten“ |
| `wegZumStaendigenAufenthaltsort` | § 175 Abs 2 Z 1 Halbsatz 2 | „wird die Versicherung des Weges … nicht ausgeschlossen“ |
| `alkoholStehtNichtEntgegen` | RS0084617 | »rechtlich erhebliche Ursache«, »rein zufällig« |
| `unterbrechungStehtNichtEntgegen` | RS0083967, RS0084717 | »erheblichen Unterbrechung«, »endgültige Lösung« |
| `einschraenkungFuerHinterbliebene` | § 333 Abs 1 Satz 2 | „auf die körperliche Verletzung … zurückzuführen“ |
| `angerechneteSonderzahlung` | § 179 Abs 1 Satz 3 | „als ob für sie Beiträge … wie für Vollversicherte zu entrichten wären“ |
| `festJahr`, `mitHoeherversicherung`, `grundlageLitK`, `grundlage360fach` | § 181 | „erhöht sich die Bemessungsgrundlage“, „keine Bemessungsgrundlage ermittelt werden kann“, „das 360fache“ |
| `schuelerJahr`, `grundlageMit180` | § 181b | Beträge nach Alter; „§ 180 … außer Betracht“ |
| `ermessen182`, `massstabErwerbstaetigkeit` | § 182 | „nicht errechnet werden oder … Unbilligkeit“, „soweit er nicht gegen Entgelt tätig war“ |
| `Kinderzuschuss207.jeKind`, `gesamt`, `anspruchFuerKind` | § 207 | „10 v. H.“, „76,31 €“, „die Bemessungsgrundlage nicht übersteigen“ |

Beträge 2027 (§§ 181, 181b) aus BGBl. II Nr. 386/2026, Art. 1 § 2 Z 36 bis 42; sie sind die Beträge 2026 mal 1,034
(`festbetraege_2027_aus_2026`). Die 76,31 € des § 207 stehen nicht in der Kundmachung.

Vier Fragen (`Fragen/AsvgUnfall.lean`): Retten ohne Versicherung, Alkohol am Heimweg, Gasthaus am Heimweg, Kinderzuschuss. Zu Kindergartenweg,
Homeoffice und Schmerzengeld gab es schon Fragen. Zwei Befunde in `site/beitraege/befunde/ASVG-28.md`.

## Zweifel und Lesarten

- § 176 Abs 1 Z 2: Unmittelbare Gefahr nach RS0084073 nur für die ersten fünf Fallgruppen (RS0107977 nimmt Blutspende und Amtsunterstützung aus).
- § 207: Basis Rente plus Zusatzrente und Obergrenze je Kind (wie B-KUVG, Analogie). Ob ‚die Rente‘ in Satz 3 die Zusatzrente enthält, ist
  offen; weichen die Lesarten ab, gibt `gesamt` keinen Betrag.
- Alkohol: Ohne ‚erheblich‘ und ohne ‚rein zufällig‘ bleibt das Ergebnis offen.
- Bei § 175 Abs 2 Z 1 Halbsatz 2 ohne Unterkunft ist offen.

## Entscheidungsbaum

`ASVG/DiagrammArbeitsunfall.lean`: kein Widerspruch gefunden. Er fragt weder nach Alkohol noch nach einer erheblichen Unterbrechung; das Blatt
‚Meist Arbeitsunfall‘ gilt also ohne diese Einschränkungen. Er führt § 176 nur als Hinweis.

## Übersichtsseiten

Nichts ergänzt: Die neuen Fristen und Beträge sind keine Alltagsfristen. Der Hinweis der Vorprüfung zu `kinderzuschussNurAufAntrag` betrifft
eine bestehende Funktion; § 207 Abs 2 nennt keine Frist. Die beiden Satznamen-Hinweise sind bestehende Namen.

## Prüfungen

Gebaut: eigene Module und direkte Aufrufer mit `--wfail`. `hinweise.py` 0/0; `test_ris`, `test_gesetze`, `test_rechtsprechung`, `hash_gate`,
`kernlogik`, `zitate_gate`, Übersichtstests und `check_sources.sh` grün. `zitate.py` meldet 14 Stellen in den bestehenden Modulköpfen (Materialien,
Suchworte, Verordnungswortlaut); keine davon ist neu.

Mutation der neuen Module: `Gleichgestellt176` 106 gültige, 97 getötet, 9 überlebt (gleichwertige Argumente und Regeln); `Kinderzuschuss207`
30 gültige, 29 getötet, 1 überlebt (Summe ist vertauschbar). Nach der letzten Kommentaränderung nicht erneut mutiert. Die Ergänzungen in den
alten Modulen wurden nicht mutiert.

## Nicht geprüft

Kein Gate, kein Vollbau, keine Link-Prüfung mit API-Index. VwGH und VfGH nicht abgefragt; §§ 334, 335 nicht neu gelesen (vorher vollständig
genannt). Personalvertretung (§ 176 Abs 1 Z 1 ‚sinngemäß‘) offen. BGBl. I Nr. 145/2026 nicht eingearbeitet (bekannt). Keine eigene Recherche,
ob eine Integritätsabgeltung nach § 333 Abs 2 auf Schmerzengeld anzurechnen ist (eine Suche, 0 Treffer).
