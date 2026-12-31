# Semantische Gegenprüfung: Antidiskriminierung Burgenland, Kärnten, Vorarlberg, Tirol (PR)

Geprüft: die vier Module `*/Entschaedigung.lean` und `Fragen/AntidiskriminierungLaender.lean` gegen die RIS-Gesamttexte
(Stand 29. 12. 2026); zuerst eigene Antworten zu den Fragen, dann Vergleich. Kein `lake`, keine RIS- oder Web-Abfragen.
Ergebnis: die Antworten auf die acht Fragen gehen auf (Einschränkungen: Funde 4 und 8). Fund 1 ist ein falsches Rechtsergebnis.

## Klasse 1 (falsches Rechtsergebnis)

1. **Ausnahme der Entgelt-Beweiserleichterung verdreht.** `BgldGlBG.beweisfolgeEntgelt .ja`,
   `TirGlBG.beweisfolgePflicht .ja .ja` (auch `beweisfolgePflichtAm`). § 33 Abs 2 Satz 2 Bgld. GADG und § 24 Abs 2 Satz 2
   Tir. GlBG: Weist der Rechtsträger die geringfügige, unbeabsichtigte Verletzung nach, ist der Anspruch „im Sinne des
   Abs. 1 glaubhaft **zu machen**“. Die Person muss also erst glaubhaft machen; nur dann folgt der Gegenbeweis.
   Das Modell gibt `.glaubhaftUndGegenbeweis`, laut Docstring „die Gegenseite muss beweisen“. Gegenbeispiel: Die Person
   kann nichts glaubhaft machen (in Bgld gerade die Voraussetzung des Satzes 1), die Ausnahme ist nachgewiesen: Das
   Gesetz verlagert nichts, das Modell schon. Der Tiroler Kopf sagt dazu „dann gilt der Anspruch als glaubhaft“: das
   Gegenteil des Textes. Der Docstring in Bgld („ist im Sinn des Abs 1 glaubhaft“) ist ebenso falsch, der Bgld-Kopf richtig.
   Behebung: eigener Ausgang `mussGlaubhaftMachen` (oder Eingabe „glaubhaft nach Abs 1“ und `beweisfolge`), Beispiele,
   Tiroler Kopf.

## Klasse 2 (irreführend oder fehlende Bedingung)

2. **Modultabelle nennt Sätze, die es nicht gibt** (Modulköpfe, `site/module.md`): `fristFuer_bewerbung`,
   `mindestEntschaedigung_belaestigung_ohne_vermoegensschaden`, `ersatzBewerbung_zweite_ziffer_hoechstens` (Bgld),
   `mindestSchadenersatz_nicht_faellig` (Ktn), `mindestEntschaedigung_belaestigung`,
   `ersatzBewerbung_beide_gehaltsstufe2` (Tir). Keine dieser Deklarationen existiert; die Namensprüfung der Webseite
   (`verify/check_links.sh`) wird sie melden. Sätze ergänzen oder Zeilen ändern, dann `tools/module_erzeugen.py`.
3. **Vbg. ADG, falsche Aussage zum Geltungsbereich** (Kopf `VbgADG`, „Nicht modelliert“, letzter Punkt): „die Dienstnehmer
   des Landes (§ 15, bundesrechtliche Regeln)“. § 15 betrifft nur Landeslehrer und land- und forstwirtschaftliche
   Dienstnehmer. Die Bediensteten von Land und Gemeinden sind gerade die von § 9 erfassten (§ 2 Abs 8).
4. **Vbg. ADG, § 9 nur für Landes- und Gemeindedienst** (`bewerbungsersatz`, `frage_vbg_bewerbung`,
   `frage_vbg_kuendigung`): Weder Kopf noch Fragen sagen das. „Ein Dienstgeber hat eine Bewerberin … abgelehnt“ lässt
   an einen privaten Betrieb denken, für den dieses Gesetz beim Dienstverhältnis nicht gilt. Frage auf „die Gemeinde als
   Dienstgeber“ ändern und den Bereich im Kopf nennen.
5. **Bgld, Übergang § 67 Abs 11 zu weit wiedergegeben** (Kopf `BgldGlBG`, „Nicht modelliert“): Abs 11 ersetzt nur die
   §§ 7 bis 9 (Einreihung, Ausschreibung, Auswahlkriterien) durch §§ 7, 8 Bgld. ADG und §§ 4 bis 6 L-GBG. Er sagt nicht,
   dass Fristen und Beträge (§§ 22, 32) des alten Gesetzes gelten. „und dessen Fristen und Beträge“ streichen.

## Klasse 3 (klein)

6. `TirGlBG.beweisfolgePflicht .nein _` gibt `offen`. Ohne glaubhaft gemachte Pflichtverletzung greift § 24 Abs 2 nicht,
   dann gilt Abs 1; offen ist daran nichts (eigener Ausgang „Abs 1“).
7. `BgldGlBG.beweisfolgeEntgelt`: Die Voraussetzung des § 33 Abs 2 (Glaubhaftmachung wegen Pflichtverletzung nach §§ 8,
   9 Abs 1 Satz 1 und Abs 2, 13 bis 16 nicht möglich) ist keine Eingabe; `.nein` verlagert die Last ohne sie. Tirol führt
   die Entsprechung als Eingabe.
8. `frage_ktn_belaestigung`: „Dienstnehmerin“ umfasst Beamtinnen (§ 6 Abs 3 K-LGlBG). Gegen die Dienstgeberin machen sie
   mit Antrag bei der Dienstbehörde geltend, nicht gerichtlich (§ 34 Abs 2, ebenfalls ein Jahr). „vertragliche“ ergänzen.
9. `TirGlBG.beweisfolgePflichtAm`: Dass § 24 Abs 2 nach dem Tag des Vorgangs (nicht des Verfahrens) anzuwenden ist, ist
   eine Lesart; das Gesetz hat dazu keine Übergangsregel. Als Lesart benennen.
10. Alle vier Module: einziger Satz neben Tabellen-Entfaltungen ist `gegenbeweis_nur_bei_glaubhaft` (folgt aus der
    Definition, nicht als ausgewiesen gekennzeichnet). Vbg: „Suche … ist noch nicht gemacht“ (Judikatur nachholen oder so
    im PR nennen).

## Klasse 4 (Wortlaut)

11. Kopf `BgldGlBG`, Befunde: „drei Stellen“, genannt sind zwei (§ 30 Abs 3 und § 39 Abs 2).
12. `Ersatz.nachAllgemeinem` (Bgld) und `Bewerbungsersatz.nachAllgemeinem` (Vbg): „nur der allgemeine Ersatz des
    Vermögensschadens“; § 22 Abs 1 Bgld. und § 7 Abs 1 Vbg. geben auch die Entschädigung für die Beeinträchtigung.
13. `KtnLGlBG.mindestSchadenersatz` / `frage_ktn_bewerbung`: Die Einschränkung „soweit nicht Vermögenseinbuße“ steht in
    § 27 Abs 3, nicht in § 30. Für § 30 heißt die Bedingung nur: es gibt eine persönliche Beeinträchtigung.

## Ohne Befund

Beträge und Richtung (1 500 / 1 000 / 500 Euro, mindestens / bis zu / höchstens), Ktn § 18 Abs 2 (beide Untergrenzen),
Tir § 12 Abs 2 (Gehaltsstufe 2 in beiden Fällen), alle modellierten Fristdauern, Geltungsbeginn (Bgld 1. 10. 2026,
Ktn 1. 1. 2022, Tir 1. 6. / 12. 11. 2026; Tir §§ 12, 23 alt gleich neu; Vbg §§ 7, 9 Fassung 2017 in den Beträgen,
Fristen und der Beweislast gleich).

## Abdeckung

- **Modelliert:** Mindestentschädigung (Belästigung; Ktn allgemein), Bewerbungsersatz, Fristdauern, Beweislast
  (Bgld §§ 22, 30, 32, 33, 39, 40; Ktn §§ 18, 27, 30, 32 Abs 2, 36; Vbg §§ 7, 9; Tir §§ 12, 20, 23, 24, 67, 69, 70).
- **Als nicht modelliert genannt:** Hemmung, Fristende, Höhe über dem Mindestbetrag, Beträge beim Aufstieg, Abhilfe-Beweis,
  Beamtenverfahren (Ktn, Tir Fristen), Organe, Entgelttransparenz, Förderung, Übergangsregeln, Verwaltungsstrafen (Vbg).
- **Nicht erwähnt:** Diskriminierungsbegriffe und Verbote selbst, Rechtfertigungen (Bgld §§ 6, 37; Ktn § 5; Vbg § 4;
  Tir §§ 8, 30, 33, 64, 65), Ausnahmen vom Geltungsbereich (Bgld § 2 Abs 2, § 36 Abs 3, 4), Benachteiligungsverbot,
  Nebenintervention, Beendigungs-Rechtsfolgen (Unwirksamkeit; Bgld § 29, Ktn § 25, Tir § 19), Barrierefreiheit.
  Das Gesetz ist damit nur in seinen Rechtsschutz-Zahlen erfasst; das sollte im PR-Text stehen.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Behoben: neuer Ausgang `mussGlaubhaftMachen`; `beweisfolgeEntgelt` und `beweisfolgePflicht` führen die nachgewiesene Ausnahme dorthin; Tiroler Kopf berichtigt. |
| 2 | Behoben: Modultabellen nennen nur vorhandene Deklarationen. |
| 3 | Behoben: § 15 betrifft Landeslehrer und land- und forstwirtschaftliche Dienstnehmer. |
| 4 | Behoben: Abschnitt zum Anwendungsbereich des § 9 im Kopf; die Frage nennt die Gemeinde als Dienstgeberin. |
| 5 | Behoben: § 67 Abs 11 so wiedergegeben, wie er lautet (§§ 7 bis 9). |
| 6, 7 | Behoben: beide Funktionen nehmen die Voraussetzung als Eingabe; ohne sie gilt Abs 1. |
| 8 | Behoben: Frage auf vertragliche Dienstnehmerinnen eingeschränkt, § 34 genannt. |
| 9 | Als Lesart benannt. |
| 10 | Die Sätze sind als ausgewiesen gekennzeichnet und stehen nicht mehr in den Modultabellen; die Vorarlberger Judikatursuche bleibt offen und steht so im Kopf. |
| 11, 12, 13 | Wortlaut berichtigt. |

Nachtrag: Die Abfrage zum Vorarlberger Antidiskriminierungsgesetz wurde danach am 29. 12. 2026 ausgeführt (keine Treffer); der Modulkopf nennt sie.
