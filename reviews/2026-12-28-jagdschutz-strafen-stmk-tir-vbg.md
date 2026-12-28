# Review: Jagdschutz und Strafen Steiermark, Tirol, Vorarlberg, 28. 12. 2026

Gegenprüfung der sechs Module `StmkJagdG/`, `TirJagdG/`, `VbgJagdG/` (`Jagdschutz`, `Strafen`) und `Fragen/Jagdschutz.lean`: zuerst Erwartungen aus Normtext, Fragen und Signaturen, dann Vergleich mit dem Code. Keine Rechtsauskunft.

**Ergebnis:** Die acht Fragen und die Zahlengrenzen (1 800, 2 000/1 500/3 000, 2 500, 500 Hektar, 1 000 Meter, die Strafrahmen) entsprechen dem Wortlaut. Ein falsches Ergebnis (Fund 1), sonst fehlende Voraussetzungen und zu weite Behauptungen. `lake build AustrianLawLean.Fragen.Jagdschutz --wfail` und `tools/zitate.py` über die sechs Module laufen durch. `tools/stellen.py` meldet hier ‚kein Text‘, die Abdeckung ist nicht geprüft.

## 1. Falsches Ergebnis

1. **`StmkJagdG.Jagdschutz.altbestellungErloschen`:** Teilnahme und Bescheinigung haben nur eine obere Grenze. § 82f Abs 1 verlangt sie ‚innerhalb von 5 Jahren nach Inkrafttreten‘. Ein Kurs am 1. 1. 2010 mit Bescheinigung am 1. 2. 2010 ergibt `some false` (nicht erloschen), richtig wäre `some true`. Untergrenze `novelle2015` und Grenzfälle ergänzen.

## 2. Widersprüche und fehlende Voraussetzungen

2. **`TirJagdG.Jagdschutz.fortbildungVerletzt`:** Es fehlt, seit wann das Organ bestellt ist. § 33a Abs 2 gibt drei Jahre Zeit; ein vor einem Monat bestelltes Organ mit 0 Stunden gilt im Modell als säumig (Folge wäre der Widerruf, § 34 Abs 6 lit e). Umgekehrt schließt `verlaengert = true` jede Verletzung für immer aus, obwohl Abs 4 nur im erforderlichen Ausmaß verlängert und die nächste Veranstaltung verlangt.
3. **`StmkJagdG.Strafen.trophaeVerfaellt`:** § 78 Abs 1 verfügt den Verfall ‚neben der Verhängung einer Geldstrafe‘. Der Parameter fehlt; ohne Geldstrafe (etwa Ermahnung) kommt `true`. Tirol und Vorarlberg führen ihn.
4. **Falscher Stellen-Schlüssel:** `berufsjaegerTunlichst` trägt `@key …/p34/abs2/satz4`, die 2 500 Hektar stehen in **Satz 5** (auch im Docstring so zu ändern). Satz 4 (Selbstbestellung) gilt damit fälschlich als modelliert.
5. **Zu weite Abdeckung:** `dienstDauerZulaessig` trägt `@key p51/abs4` für den ganzen Absatz; Satz 1 (Dauer des Pachtverhältnisses) und Satz 3 und 4 (Enthebung nur mit Zustimmung der Behörde) sind weder gerechnet noch als nicht modelliert genannt. Der Vermerk zu Stmk `p34/abs8` sagt, `bestellbar` verlange für die Prüfungszulassung die Pächterfähigkeit; `bestellbar` prüft keine Zulassung und lässt auch die Berufsjägerprüfung genügen.
6. **Geltungsbeginn falsch behauptet:** Tirol (‚Jede Funktion gibt … `none`‘) stimmt nicht für `verlaesslich`, `befugnisNachLitC`; Vorarlberg nicht für `freilassen`; Stmk nicht für `eignungAbs4`, `pruefungsnachweis` (§ 34, vor 2024 Ergebnis statt `none`), `auftrag`, `trophaeVerfaellt`, `geraetVerfaellt`, `ersatzImStraferkenntnis`, `freilassen`.
7. **Befugnisse:** ‚in Ausübung‘ des Dienstes bzw. der Aufsichtstätigkeit (alle drei Länder) und das eigene Jagdgebiet (Stmk, VwGH Ro 2014/03/0048 J04, im Kopf zitiert) sind weder Eingabe noch Annahme. Ein außer Dienst befindliches Organ darf im Modell festnehmen, durchsuchen und Tiere töten.
8. **Stmk § 35 Abs 2 letzter Satz:** Bei Verschulden des Berechtigten ist die Trophäe ‚gemäß § 78 für verfallen zu erklären‘, ohne Beschränkung auf Schonzeit oder Abschussplan. Der Befund ‚nicht an jeder Übertretung‘ und `trophaeVerfaellt .sonstige = false` nennen diese Spannung nicht. `ausfolgenAnBerechtigten` ist eine Identität und kein Modell (AGENTS.md).

## 3. Offene Lesarten fest entschieden

9. **`TirJagdG.Jagdschutz.fachlichGeeignet`:** Der Docstring nennt ‚innerhalb dieses Zeitraums‘ die Zeit von der Prüfung bis zur Bestellung und verlangt dann doch die letzten drei Jahre. Prüfung 2015, Fortbildung 2018, Bestellung 2026: `false`; nach der zuerst genannten Lesart `true`. Gegenlesart benennen und ein `offen` vorsehen.
10. **`ersatzbestellung`:** Namhaftmachung nach Fristablauf, aber vor jeder Ersatzbestellung, ergibt auch Monate später `true`. Stmk § 34 Abs 9 Satz 4 lässt das offen.
11. **`TirJagdG.Strafen.verfallMoeglich`:** Für Wild und Trophäen (Abs 3 Satz 2, ‚Ebenso‘) werden erschwerende Umstände und Geldstrafe verlangt, ohne das als Lesart zu nennen.

## 4. Kleineres

12. Unmögliche Eingaben liefern Ergebnisse: eine Prüfung nach dem Antrags- bzw. Bestellungstag zählt (`pruefungsnachweis`, `fachlichGeeignet`); `berufsjaegerPflicht 2001 5000` (mehr Wald als Fläche) ist `true`. `VbgJagdG…wiederholungZulaessig 2 none` gibt `false` statt unbekannt.
13. Vorarlberg § 52 Abs 6 (Anerkennung ersetzt Prüfung und Ausbildungsjahre): Der Kopf nennt sie als nicht modelliert, `bestellbar` und `pruefungsZulassung` antworten dann trotzdem mit Nein. Die Parameter sollten ‚oder anerkannt‘ heißen.
14. Tirol, Kopf ‚Nicht modelliert‘: Die Wiederholung gilt als modelliert, § 33 Abs 10 (Teilprüfung, Verfall nach dem folgenden Kalenderjahr) fehlt aber.

## Prüfblatt und Rechtsprechung

* Nachgelesen: Stmk § 76 und Tir § 30 tragen die Einordnung für die gerechneten Fragen (§ 76 Abs 1 Z 1 bis 4 gibt dem Jagdschutzpersonal aber weitere Befugnisse, die ‚Nicht modelliert‘ nur als Anzeigepflicht führt). **Vbg § 65 ist zu knapp eingeordnet:** Abs 2 lit a verpflichtet die Jagdschutzorgane (von § 51 Abs 3 für den Widerruf in Bezug genommen), lit b gibt Waldaufsehern die Befugnisse nach § 53 Abs 3 bis 5.
* Abfrage VwGH ‚JagdG Tir 2004 §32‘ wiederholt: 8 Rechtssätze, gleiche ECLI. Die Inhaltsangaben in den Köpfen zu Ro 2017/03/0017, Ra 2024/03/0089, 2007/03/0228, Ro 2014/03/0048, Fr 2016/03/0005 und 2007/03/0246 passen zu den Rechtssätzen.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | `altbestellungErloschen` hat die Untergrenze; Grenzfälle am 5. und 6. Februar 2015. |
| 2 | `fortbildungVerletzt` nimmt Fristbeginn (Lesart) und Ende der Verlängerung; Grenzfälle am Jahrestag. |
| 3 | `trophaeVerfaellt` verlangt die Geldstrafe. |
| 4 | Schlüssel und Docstring auf Satz 5. |
| 5 | Schlüssel auf `p51/abs4/satz2`, Satz 1, 3 und 4 als nicht modelliert genannt; Vermerk zu § 34 Abs 8 berichtigt. |
| 6 | Die Köpfe nennen die Funktionen ohne Stichtag. |
| 7 | Abschnitt „Annahmen“ (in Ausübung des Dienstes, Stmk eigenes Jagdgebiet). |
| 8 | `abgenommeneTrophaee` mit eigenem Ergebnistyp ersetzt die Identität; Befund und Docstring nennen § 35 Abs 2. |
| 9, 10 | `fachlichGeeignet` und `ersatzbestellung` geben eine `Wertung`, im offenen Fall `offen`. |
| 11 | Als Lesart genannt. |
| 12 | Prüfung oder Kurs nach dem Stichtag zählen nicht; mehr Wald als Fläche und fehlendes Datum der Wiederholung geben `none`. |
| 13 | Parameter als „bestanden oder anerkannt“ beschrieben. |
| 14 | § 33 Abs 10 unter „Nicht modelliert“. |
| Prüfblatt | Vbg § 65 und Stmk § 76 neu eingeordnet. |
