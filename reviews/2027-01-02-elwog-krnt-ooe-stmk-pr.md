# Review 2. 1. 2027 (zweite Prüfung): Elektrizitätsgesetze Kärnten, Oberösterreich, Steiermark

Erst Gesetzestexte (samt LGBl. Nr. 96/2026), dann Code. Nichts gebaut, nichts geändert. Pfade relativ zu `AustrianLawLean/`.

## Befunde

1. **Klasse 1** · `KrntElWOG`, `OoeElWOG`, `StmkElWOG` (alle sechs Module), `site/module.md`. Die Zeilen `-- Modultabelle:` nennen Sätze, die es nicht gibt (`krnt_genehmigungspflicht_schwelle`, `krnt_vereinfacht_schwelle`, `krnt_erloeschen_litb`, `krnt_strafe_grossnetz`, `ooe_bewilligung_frei`, `ooe_strafe_gross`, `stmk_genehmigung_pv`, `stmk_strafe_normal` usw.). Die Module enthalten kein einziges `theorem`, nur `example`; Sätze stehen allein in `Fragen/ElWOGLaender.lean`. AGENTS.md verlangt je Modul einen nicht-trivialen Satz; der Bau der Webseite löst die Namen auf.
2. **Klasse 1** · `OoeElWOG/Bewilligung.lean` `erloschen`, `StmkElWOG/Genehmigung.lean` `erloschen17`. Ein `anhaengig` und ein `verlaengert` für alle Fristen (Befund 10 der ersten Prüfung wurde nur für Kärnten behoben). Eingabe: Oö, Antrag nur zur Frist der Z 1 anhängig (`anhaengig = ja`), Betrieb seit mehr als fünf Jahren unterbrochen, `wiederBetrieb = nein`: Ergebnis `nein`, richtig `ja` (Z 3). `verlaengert = ja` für Z 1 macht ebenso Z 2 und Z 3 `offen`.
3. **Klasse 1** · `erloeschenZ1`/`Z2`/`Z3` (Oö), `erloeschenZ1`/`Z2` (Stmk). „Durch den Antrag wird der Ablauf der Frist bis zur Entscheidung gehemmt.“ Nach der Entscheidung läuft der Rest der Frist weiter; das Modell rechnet wieder mit dem alten Ende. Eingabe: Rechtskraft 10. 1. 2024, Antrag 1. 12. 2028, abgewiesen 1. 3. 2029, Stichtag 2. 3. 2029: `erloeschenZ1 … nein nein nein = ja`, obwohl noch rund 40 Tage offen sind. Eingabe für eine erfolgte Hemmung oder dann `offen`; im Kopf nennen.
4. **Klasse 1** · `Fragen/ElWOGLaender.lean`. Der Kopf sagt „Die Antworten gelten für den Stand 2. Jänner 2027“, die Sätze rechnen zum 2. 1. 2026 und setzen bei Wasserkraft und Photovoltaik `erneuerbar := nein`. Zum genannten Stand liefert das Modell für diese Anlagen `offen` (`bewilligungspflicht ⟨2027,1,2⟩ .wasserkraft 350 ja nein nein`), ebenso Parkdeck und Stmk 800 kWp. Stand oder Antworten ändern, `erneuerbar` nicht falsch belegen.
5. **Klasse 2** · `KrntElWOG/Genehmigung.lean` Kopf, `genehmigungspflicht`. LGBl. Nr. 96/2026, Art. V, § 1 Abs 2 zweiter Satz fehlt: „Die Genehmigungsfreistellungen dieses Gesetzes bleiben davon unberührt.“ Für erneuerbare Anlagen ab 1. 1. 2027 gibt das Modell auch dort `offen`, wo eine Freistellung feststeht: `genehmigungspflicht ⟨2027,1,1⟩ 800 ja ja` (PV auf baulicher Anlage, lit c) müsste `nein` sein.
6. **Klasse 2** · `KrntElWOG/Strafen.lean`, Befunde: „Nennt Abs 2 und Abs 3 denselben Verstoß, gilt … Abs 2 (der Text regelt den Fall nicht ausdrücklich …)“. § 71 Abs 3 regelt ihn: „Sofern die Tat nicht nach Abs. 1 oder 2 … bedroht ist“. Das Modul zitiert das selbst unter Lesarten.
7. **Klasse 3** · Rechtsprechung: Keinem Modul steht ein Abschnitt `## Rechtsprechung` oder ein Rechtsprechungssatz bei; das Prüfblatt meldet zu den modellierten Stellen keine Entscheidung. Das trifft nicht zu:
   - VwGH 5. 5. 2022, Ra 2020/04/0132 (`ECLI:AT:VWGH:2022:RA2020040132.L01`), Stmk: »Durch den Abbruch einer Erzeugungsanlage ist die elektrizitätsrechtliche Genehmigung nicht erloschen«, sondern »erst nach Ablauf von fünf Jahren nach Unterbrechung des Betriebes«. Er nennt § 17 Abs 1 Z 3 (frühere Zählung; der Inhalt steht heute in Z 2, Z 3 ist der Verzicht). Gehört in den Kopf mit Satz zu `erloeschenZ2`/`erloschen17`; das Modell passt dazu.
   - LVwG Kärnten 14. 10. 2022, KLVwG-771/8/2022, zu § 6 Abs 2 lit a: PV-Freifläche, deren Strom hauptsächlich der gewerblichen Betriebsanlage dient, unterliegt der GewO und braucht keine Genehmigung nach dem K-ElWOG; eine davon unabhängige Anlage braucht sie. Gehört in den Kopf zur Eingabe `ausnahme` (Verwaltungsgericht, ältere Fassung der lit a).
   - Die Oö-Treffer (2012/05/0186 zu einer früheren Größengrenze, 2005/05/0298 und 2006/05/0239 zum ElWOG 2001 und zur Zuständigkeit) tragen die modellierten Ergebnisse nicht; als abgefragt nennen.
8. **Klasse 3** · `frage_stmk_stillstand_erloeschen`. Die Antwort nennt Wiederaufnahme und bewilligte Verlängerung, nicht den vor Fristablauf gestellten, noch offenen Antrag (hemmt, § 17 Abs 2; der Satz setzt `anhaengig = nein`). „Fragen Sie vorher nach einer Verlängerung“ muss heißen: vor Ablauf der Frist beantragen (20. 5. 2025).
9. **Klasse 4** · `KrntElWOG/Strafen.lean`: Lesarten sagen, für §§ 47 Abs 4, 48 Abs 2 sei nicht geprüft, ob Abs 3 greift; die Befunde sagen, lit n und o erfassen sie.
10. **Klasse 4** · `OoeElWOG` `erloschen` (Z 2) und Kärnten `erloschen` (lit c) verlangen ein Datum der Fertigstellung bzw. des Vorliegens, auch wenn es noch keines gibt; der Aufrufer muss dann `aufgenommen = ja` eingeben. Nennen.

## Erste Prüfung und Prüfblatt

Die Korrekturen 1 bis 3, 4, 7, 11 und 12 sind im Code. Offen: 10 (Oö und Stmk, oben 2), 13 (`vereinfacht`). Nachgelesen: Kärnten § 74, Oö § 65, Stmk § 67: ändern keine Funktion; § 67 Abs 11 Stmk und § 65 Abs 1a Oö wenden die Erlöschensregeln auch auf Altanlagen an.

## Geprüft, ohne Befund

Schwellen (500/501, 1000/1001 kW; Oö 400, 1000, 1000, 400, 5; Stmk PV 999/1000), Fristlängen und „mehr als“, Strafbeträge und Tatlisten (§ 71 K, § 63 Oö, § 64 Stmk), Kundenschwelle 99 999/100 000. Nicht geprüft: Zitate Zeichen für Zeichen, Dokumentnummern, Vorfassungen.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1 (Sätze der Modultabelle) | Die genannten Sätze in den sechs Modulen bewiesen (allgemein formuliert), Modultabelle neu erzeugt. |
| 2 (ein Antrag für alle Fristen) | `OoeElWOG.erloschen` und `StmkElWOG.erloschen17` haben je Ziffer eigene Eingaben; Beispiel ergänzt. |
| 3 (Hemmung nach Entscheidung) | Eingabe `entschieden` (bewilligt oder abgewiesen): nach dem rechnerischen Ende `offen`, nie `ja`. |
| 4 (Stichtag der Fragen) | Kopf und Fragen nennen den Tag, für den die Antwort gilt; die Oö. und Stmk. Fragen beziehen sich auf 2026. |
| 5 (§ 1 Abs 2 Satz 2 K-ElWOG) | Freigestellte Anlagen bleiben auch ab 2027 `nein`; Beispiele ergänzt. |
| 6 (Abs 2 gegen Abs 3) | Befund und Lesart nach dem Wortlaut des Abs 3 berichtigt. |
| 7 (Rechtsprechung) | Abschnitt `Rechtsprechung` in Kärnten und Steiermark, Satz `stmk_erloeschen_fristen`; die Entscheidungen zu Oberösterreich betreffen ältere Schwellen und werden nicht verwendet. |
| 8 (Frage Stillstand) | Antwort nennt den Antrag und seinen letzten Tag. |
| 9 (Lesart gegen Befund) | Lesart angeglichen. |
| 10 (Fertigstellungstag) | Unverändert: die Funktionen werden erst mit einem Bezugstag aufgerufen. |

## Nachtrag aus der Schlussprüfung

- Ältere Genehmigungen: Ein `ja` beim Erlöschen setzte voraus, dass die heutige Regel schon damals galt. Die vorigen Fassungen von § 17
  StmkElWOG 2005 (21. März 2018 bis 29. Juni 2022) und § 16 Oö. ElWOG 2006 (30. August 2008 bis 22. Juni 2018) sind jetzt gelesen; wo eine ältere
  Fassung anders oder nicht gelesen ist, ist das Ergebnis `offen` (`nurAb`). In Kärnten gilt das, wenn die Frist vor dem 1. März 2012 begonnen hat.
- Die frühere Z 2 des § 17 Abs 1 StmkElWOG (Betriebsaufnahme binnen eines Jahres) steht unter „Nicht modelliert“.
- Frühjahr 2020: Der Kopf nannte das Ergebnis nicht gesichert, die Funktion gab `ja`. Jetzt `offen` bis zum spätesten möglichen Ende.

Ein weiterer Agent hat diese Änderungen durchgesehen; daraus folgten:

- Auch ein Ende am Samstag, 21. März 2020, das auf den 23. März rückt, ist erfasst; Handlungen bis zum spätesten möglichen Ende sind als `offen` einzugeben.
- Für alte Fristen ist auch das Gegenteil (`nein`) nicht mehr festgestellt, sondern `offen`.
- `erloschen17` antwortet für Genehmigungen von vor dem 30. Juni 2022 nicht mehr `nein` (frühere Z 2 nicht gebaut).
- Der Befund zur Photovoltaik nennt jetzt auch den Beginn des Zeitraums.
