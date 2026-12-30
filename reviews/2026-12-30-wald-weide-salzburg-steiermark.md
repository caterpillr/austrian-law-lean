# Review wald-weide Salzburg und Steiermark (2026-12-30)

Grundlage: nur die Dateien (Gesetzestexte, INDEX.md, *-cases.txt, RIS-Zwischenspeicher gelesen); nichts gebaut, nichts abgefragt. Klassen: 1 falsches Ergebnis für eine Person, 2 falsche Lesart, 3 Wortlaut, 4 Stil.

## Befunde

- **F1 (1)** StmkEinfG/Ablosung.lean, `brennholzStmk`, `modellBeginnBrennholz`, Kopf, @key p8/…, uebergabe.json; Gemeint ist in der Aufgabe und im Modell „§ 8“: Die Brennholzumrechnung steht in **§ 7 Abs 1** („ist 1.7 Raummeter Brennholz einem Festmeter Nutzholz …“); § 8 ist Auszeige, gemeinsame Anweisung, 14-Tage-Aufstellung. § 7 ist `LST40013593`, seit **22. 1. 1983** (INDEX.md), nicht `LST40013594`/28. 8. 2008. Folge: für 1983 bis 27. 8. 2008 fälschlich `offen`, und der Satz „für § 8 … 1983 bis 2008 andere Sätze“ ist unbelegt. Eigene Antwort: §/Schlüssel/Dokumentnummer/Datum auf § 7 (Abs 2 = Sortimente, § 8 Abs 3 = 14 Tage) umstellen.
- **F2 (1)** Befunde in beiden Modulköpfen, Docstring `vorausbezugEntgegenhaltbar` („`nein`: nicht entgegenhaltbar, also steht er entgegen“), uebergabe.json `befund`: „steht einem neuen Eigentümer nur entgegen, wenn er **nicht** angezeigt/ersichtlich ist“. Das Gesetz sagt das Gegenteil: „kann … nur dann entgegengehalten werden, wenn … angezeigt worden ist“ (Sbg § 40 Abs 1) bzw. „ersichtlich gemacht sind“ (Stmk § 11 Abs 2). Die Funktionen rechnen richtig. Eigene Antwort: „Über zehn Jahre kann er ihm nur entgegengehalten werden, wenn er angezeigt ist.“
- **F3 (1)** `brennholzStmk`: liefert 1,7, auch wenn die Urkunde ein anderes Verhältnis vorsieht; § 7 Abs 1 Satz 2: „Sofern aus der Regulierungsurkunde nicht anderes hervorgeht“. Keine Eingabe, keine genannte Annahme. Eigene Antwort: Eingabe (abweichender Schlüssel, offen) nötig. Salzburg hat diese Klausel nicht.
- **F4 (1)** Fragen `frage_sbg_zustimmung`: „Sie sind Verpflichteter … Brauchen Sie die Zustimmung der Gegenseite? Ja“, belegt mit der Zustimmung **des Verpflichteten** (§ 28 Abs 3 Satz 2), also seiner eigenen. Die Gegenseite ist der Berechtigte (Satz 1: Differenz 200 000 > 50 000, `zustimmungBerechtigterSbg`). Eigene Antwort: beide müssen zustimmen; Frage und Satz auf Satz 1 (oder auf beide) umstellen.
- **F5 (1)** `dachholzVorausbezug`: `feuersicher = .nein` ergibt `.nein`. § 11 Abs 1 Satz 2: „Gleiches kann in ähnlichen Fällen bewilligt werden … wenn an Stelle von Holz anderes, dauerhafteres Material verwendet wird und beim Übergang von der Holz- zur Hartbauweise.“ Ein hartes, nicht feuersicheres Dach ist nicht ausgeschlossen (Umkehrschluss). Eigene Antwort: `.offen`.
- **F6 (2)** Stmk `zustimmungBerechtigterStmk` und Kopf: zweite Zustimmungsregel fehlt und wird nicht genannt. § 27 Abs 3: „ein Zehntel des Wertes des abgelösten Nutzungsrechtes nicht übersteigt, es sei denn, daß die Berechtigten einer höheren Geldausgleichung zustimmen.“ Bei Differenz 30 von 100 sagt das Modul `nichtGeregelt`. Eigene Antwort: modellieren oder mindestens neben § 30 Abs 4 nennen.
- **F7 (2)** Stmk `gegenleistungKapitalStmk`, `frage_stmk_gegenleistung` (250 Cent): § 37 verlangt die Ablösung „unter Berücksichtigung der Geldentwertung seit dem Jahre 1914“ (auch Naturalleistungen); fehlt in Modell, Annahmen und Antwort. Ob die 2 Cent des § 22 Abs 2 das abdecken, sagt der Text nicht: als Lesart nennen.
- **F8 (2)** SbgEinfG Kopf „§ 59 Abs 1 bis 5 … betreffen … nicht die Rechtsfolgen“: § 59 Abs 3 wendet § 40 Abs 1 (und § 53 Abs 1) auf Vorausbezüge an, „die der Agrarbehörde seit dem 1. Jänner 2003 angezeigt worden sind“. Für ältere, nie angezeigte Vereinbarungen ist das `.nein` (auch in `frage_sbg_vorausbezug_nein`) nicht selbstverständlich. Eigene Antwort: Annahme zum Zeitpunkt der Vereinbarung nennen.
- **F9 (2)** Sbg Kopf „Zu § 10, § 28 Abs 3 und 4 und § 32 Abs 1 gibt es … keinen Rechtssatz“: INDEX.md listet VwGH 98/07/0081 X03/X04 (§ 28 Abs 3, § 32 Abs 1 Z 2), 96/07/0126 X04/X05 (§ 32 Abs 1), 2006/07/0042 X02, Ra 2022/07/0016 L03 (§ 32 Abs 1 Z 2). Ungelesen (nicht in cases.txt). Stmk: VwGH Ra 2015/07/0034 (cases.txt) sagt, Ablöse in Geld bei Entbehrlichkeit „oder“ dauerndem Ersatz; das stützt die Alternativen-Lesart und fehlt („nicht aus dem Wortlaut … belegt“).
- **F10 (2)** `brennholzSbg`/`brennholzStmk`: Voraussetzung „nicht gedeckt werden kann“ (Sbg § 8 Abs 1, Stmk § 7 Abs 1) ist weder Eingabe noch Annahme; Salzburg nennt auch „Nadelnutzholz mit mindestens 18 cm Zopfstärke“ nicht als Annahme.
- **F11 (2)** PRUEFBLATT § 1 (nochmals gelesen): „keine Rechtsfolge mit Zahl / ohne Zahl“ ist falsch für Sbg § 3 Abs 2 (2.000 m²), § 5 Abs 4 (20 und 15 Jahre), § 7 (50 %), § 14 (10 Jahre); Stmk § 3 Abs 2 (50 Jahre), § 4 Abs 2 (2000 m²), § 6 Abs 4 (30 Jahre), § 13 Abs 1 (ein Drittel), § 17 (10/20 Jahre), § 27 Abs 3 (ein Zehntel). § 2 (allgemeine Gesetze: Strafen, Fristen, COVID, Gebühren): kein Widerspruch gefunden. Die ungelesenen Stmk-Bestimmungen vor dem Commit lesen oder „Nicht modelliert“ berichtigen.
- **F12 (3)** `frage_sbg_ablosung`: „Der Verpflichtete hat genug Grund“ bildet Z 1 nicht ab (belastetes Grundstück außerstande UND Ersatzgrundstück unzulässig/erschwerend); „dann … Genehmigung nach § 53“ ist nach „Nein“ sinnlos, § 53 betrifft Parteienübereinkommen (auch Kopf-Annahmen).
- **F13 (3)** Beide Gegenleistungs-Fragen: „Ja, …“ auf eine Wie-viel-Frage; Stmk „vereinbart“ statt „in den Urkunden festgelegt“.
- **F14 (3)** `frage_stmk_dachholz` „Ist das möglich? Nein“: nur die Bewilligung nach § 11 Abs 1 endet bei 20 Jahren; § 11 Abs 2 kennt den „in der Regulierungsurkunde vorgesehenen Vorausbezugszeitraum“. „Nach § 11 Abs 1 nicht bewilligbar“ schreiben.
- **F15 (3)** Sbg „§ 14: Bezugspunkt der Zehnjahresfrist steht nicht im Gesetz“ als Grund, obwohl Stmk § 16 mit derselben Lücke modelliert ist („außer außerordentliche Verhältnisse“).
- **F16 (4)** `brennholz_lang_mehr` beweist ≤, Text sagt „mehr“ (f = 0 gleich); `Einforstung.ab` wird von keinem Modul benutzt, der Kopf sagt das Gegenteil; „§ 34 Abs 1“ (§ 34 hat keine Absätze); Stmk „§ 68 (Strafbestimmungen)“ statt § 67.

## Grenzfälle (eigene Rechnung, nur aus dem Gesetzestext)

- Sbg § 8: 30. 11. 2018 alte Fassung (nicht bekannt), ab 1. 12. 2018 (Datum laut INDEX) 1,68 bzw. 1,79; 10 Fm = 16,8 / 17,9 rm. Ausnahme Abs 2: keine Umrechnung, der Text nennt kein 1:1.
- Sbg § 10: 28. 2. 2002 alt, 1. 3. 2002 neu; 10 Kreuzer = 90 Cent; Zinsfuß nicht fest (bei 4 %: 2 250). Stmk: 27. 8. 2008 alte Fassung, 28. 8. 2008 2 Cent; 10 Kreuzer = 20 Cent (bei 4 %: 500, vorbehaltlich § 37).
- § 28/§ 30: 30. 9. / 1. 10. 2007 (Sbg), 31. 8. / 1. 9. 2007 (Stmk). Differenz genau halb: keine Zustimmung; Grund genau zweifach: keine; Sbg Restfläche genau ein Viertel: keine. Stmk: keine Zustimmungsregel zur Einlösung, aber Zehntel-Regel § 27 Abs 3.
- Sbg § 40: genau 10 Jahre ohne Anzeige: entgegenhaltbar möglich; 121 Monate ohne Anzeige: nicht entgegenhaltbar (vorbehaltlich § 59 Abs 3).
- Stmk § 11: genau 20 Jahre bewilligbar (Ermessen), 241 Monate nicht. § 16: genau 15 % und 119 Monate: kein Antrag; 120 Monate: Antrag; über 15 %: jederzeit.
- § 32 / § 34: kein Grund: unzulässig; ein Grund: nicht schon zulässig (§ 24 / § 26 Abs 1 bleiben); Z 1 bei unverschuldeter Ursache: kann nicht begehrt werden.

## Bestätigt

- Richtung und Strenge aller „übersteigt“/„mehr als“-Vergleiche (`2·d > w`, `a > 2·w`, `4·rest > w`, `> 120`, `> 240`, `> 150`); „nach Ablauf von zehn Jahren“ als `< 120` gesperrt.
- § 16 Satz 3, § 11 Abs 2 (nein nur, wenn beide fehlen) und Sbg § 40 Abs 1 Satz 4 als notwendige Bedingung: richtig gerechnet; § 11 Abs 1 bis auf F5.
- Alternativen-Lesart § 32/§ 34 (Salzburg „oder“; Steiermark als genannte Lesart) und „nie ja“: richtig.
- Stmk Satz 4 „ein Festmeter Brennholz gleich einem Festmeter Nutzholz“ = 1:1 (das ist der Wortlaut selbst).
- 9 Cent, 2 Cent, 40 Zehntelprozent = 4 %, 25-fach (225- und 50-fach je Kreuzer); 1,68 / 1,79 / 1,7.
- Fassungsdaten und Dokumentnummern laut INDEX.md: Sbg §§ 8, 10, 28, 32, 40; Stmk §§ 11, 16, 22, 30, 34, 37.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| F1 Brennholz § 7 statt § 8 | Behoben: Stmk § 7 Abs 1 (`LST40013593`, seit 22.1.1983); § 8 nicht modelliert |
| F2 Vorausbezug-Befunde verkehrt | Behoben in Kopf, Docstring und Übergabe |
| F3 Urkundenvorbehalt 1,7 | Behoben: Eingabe `urkundeAbweichend` ergibt `offen` |
| F4 Frage Zustimmung | Behoben: Frage umformuliert (Verpflichteter muss zustimmen) |
| F5 Dachholz ohne feuersicheres Dach | Behoben: `offen` statt `nein` |
| F6 Zehntel-Regel § 27 Abs 3 | Behoben: `geldausgleichZustimmung` modelliert |
| F7 Geldentwertung § 37 | Behoben als Lesart und offener Punkt; nicht gerechnet |
| F8 § 59 Abs 3 Salzburg | Salzburg nicht mehr im Paket (aufgehoben mit Ablauf 31.12.2026) |
| F9 Rechtssätze Salzburg § 28/§ 32 | Salzburg nicht mehr im Paket; Stmk-Treffer ohne Text als offen geführt |
| F10 Voraussetzung „nicht gedeckt“ | Behoben: als Eingabe nicht geprüft benannt |
| F11 PRUEFBLATT § 1 Zahlen | Behoben: Zahlen in nicht modellierten Bestimmungen benannt |
| F12 Frage Ablösung | Salzburg entfernt; Stmk ohne diesen Fall |
| F13 Gegenleistungs-Fragen | Umformuliert (Stmk) |
| F14 Dachholz-Frage | Umformuliert |
| F15 Sbg § 14 Begründung | Salzburg entfernt |
| F16 `≤` statt `mehr`, Kopfangaben | Docstring korrigiert; `ab` im Kopf korrigiert; § 67 statt § 68 |
