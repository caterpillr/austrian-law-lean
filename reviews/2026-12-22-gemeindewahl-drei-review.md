# Review PR #1265: Gemeindewahlordnungen Salzburg, Burgenland, Steiermark

Stand 5db45093, Normtexte aus dem RIS (Fassung 18. 12. 2026), gelesen am 22. 12. 2026. Nichts gebaut.

**Zahl:** K1: 0, K2: 2, K3: 3, K4: 6.

Die gerechneten Ergebnisse (Stufen, Fristtage, Verurteilungsgrenzen) stimmen mit dem Wortlaut. Die Befunde betreffen Rechtsprechung, eine Rückwärtsfrist und Vollständigkeit.

## K2

### K2-1 Burgenland: Zwei falsche Aussagen über die VfGH-Entscheidungen zum Wohnsitz
`AustrianLawLean/BgldGWO/Wahlrecht.lean:69-71` (auch im PR-Text):
„Beide Entscheidungen ergingen zu früheren Fassungen des § 17. Ihre Rechtssätze nennen die Bedingung von mindestens zwei Lebensbereichen nicht; die Volltexte geben sie beim Wortlaut wieder, entscheiden aber nicht über sie.“

1. **B 123/08 (26. 9. 2008) erging zur geltenden Fassung.** § 17 (LBG40002783) ist seit 24. 6. 2002 in Kraft; die Abfrage zum 1. 10. 2008 liefert dieselbe Dokumentnummer.
2. **B 2515/97 (1. 3. 1999) hat über die Bedingung entschieden.** Der Beschwerdeführer hielt § 17 Abs 2 mit »zumindest zwei dieser Kriterien« für verfassungswidrig. Pkt. 2.2.2: »Der Verfassungsgerichtshof sieht keine Veranlassung, gemäß Art140 Abs1 B-VG ein Verfahren zur Überprüfung der Verfassungsmäßigkeit des - in diesem Verfahren präjudiziellen - §17 Abs2 GWO einzuleiten.« Der Regelungsspielraum werde »durch §17 Abs2 und 3 GWO nicht überschritten«; die Kriterien seien sachlich. (Diese Entscheidung erging zu einer früheren Fassung.)

Außerdem gehört zur Wiedergabe von B 123/08 (Volltext, Pkt. 3.2): Dort hatte die Behörde abgelehnt, »weil nicht mindestens zwei der geforderten Kriterien« vorlägen. Der VfGH hob das auf, weil sie den einzigen Mittelpunkt gesucht hatte, und formulierte, es genüge die Absicht, »dort bis auf weiteres einen Anknüpfungspunkt von Lebensbeziehungen zu haben«. Das Modell sagt bei einem Lebensbereich `.nein` (`wohnsitz_mittelpunkt`). Das folgt dem Wortlaut; die Spannung zu dieser Formel sollte im Kopf stehen.

**Vorschlag:** Satz ersetzen: B 2515/97 zur früheren Fassung, Zweierregel verfassungsrechtlich unbedenklich; B 123/08 zur geltenden Fassung, mit der Formel und dem Hinweis, dass das Modell dem Wortlaut folgt. PR-Text angleichen.

### K2-2 Burgenland: Verschiebung der Rückwärtsfrist ist fest verdrahtet
`AustrianLawLean/BgldGWO/Wahlvorschlag.lean:82` (`fristEnde`), `AustrianLawLean/Fragen/Gemeindewahl.lean:95` (Antwort „Ja“).
§ 31 Abs 2: „spätestens am 58. Tage vor dem Wahltag bis 13 Uhr“. § 106 Abs 1: „Fällt das Ende der Frist auf einen solchen Tag, ist der nächste Werktag als letzter Tag der Frist anzusehen.“
Das Modul nennt die Anwendung auf die zurückgerechnete Frist selbst eine Lesart (Annahme 3). Nach AGENTS.md („Fristen: Rahmen, Beginn, Richtung“) ist bei einer Rückwärtsfrist, an der eine Handlung hängt, eine offene Verschiebung `offen`. Für die Wahl am 23. 5. 2027 ist ein Eingang am 29. 3. derzeit `rechtzeitig`.
**Vorschlag:** Bis einschließlich 26. 3. vor 13 Uhr sicher, 26. 3. (Uhrzeit) bis 30. 3. `offen`, danach verspätet; Frage mit „Offen“ beantworten, Befund auf der Webseite anpassen. Wer meint, der Wortlaut („einer in diesem Gesetz vorgesehenen Frist“) ordne die Verschiebung an, muss sie nicht mehr Lesart nennen und das begründen. Ich halte das für die schwächere Lösung.

## K3

### K3-1 Salzburg: VfGH-Suche unvollständig, einschlägige Entscheidung fehlt
`SbgGWO/Wahlrecht.lean:33-34`, `SbgGWO/Wahlvorschlag.lean:27-28`, PR-Text („zu Salzburg und zur Steiermark keine Treffer“).
Beim VfGH wurde nur „GdWO Slbg 1998“ abgefragt. „GdWO Sbg 1998“ liefert dort 5 Rechtssätze: WII1/2025, WI1/2014, WI-2/99, WI-1/99, WI-4/99. **VfGH 16. 12. 2025, WII1/2025** betrifft unmittelbar § 36: Die Wählbarkeit verlangt seit LGBl 52/2012 ausdrücklich den Hauptwohnsitz am Stichtag, und sie kann nach der Wahl durch Verlegung verloren gehen (§ 84 Abs 3 lit b). Das Ergebnis des Modells widerspricht dem nicht. Die Aussage, die Modelle beruhten „nur auf dem Gesetzeswortlaut“, weil es nichts gebe, trägt aber nicht. Von den übrigen vier habe ich nur die Rechtssätze gesehen (Wahlanfechtung, Stimmzettel).
**Vorschlag:** WII1/2025 lesen und anführen, die anderen nennen oder als nicht einschlägig vermerken.

### K3-2 Übergangsrecht: Ab wann gilt das Modell?
Alle sechs Module nennen nur „Fassung vom 18. Dezember 2026“. Die Funktionen rechnen für jeden Wahltag, auch für vergangene. Beispiele für jüngere Änderungen: § 36 SGWO Z 3 und § 41 GWO Stmk in heutiger Gestalt (LGBl 16/2024, in Kraft 30. 1. 2024, § 99a Abs 6); Stmk § 99 Abs 2 („erstmals bei den nach dem Inkrafttreten dieses Gesetzes durchzuführenden Gemeinderatswahlen“) betrifft nur das Stammgesetz 2009. Salzburg § 121 und § 122 enthalten die Inkrafttretensdaten der Novellen (z. B. LGBl 52/2012: 14. 7. 2012, bereits ausgeschriebene Wahlen nach altem Recht).
**Vorschlag:** Je Modul „gilt ab“ für die verwendeten Fassungen nennen oder frühere Wahltage ausdrücklich als nicht erfasst ausweisen.

### K3-3 Fehlende Gegenbeispiele zu den Grenzen der Personengruppen
`BgldGWO/Wahlrecht.lean:251`: `waehlbarAlsBuergermeister` ist nur mit `.ja` belegt; kein Beispiel, dass eine Unionsbürgerin mit Eintragung in den Gemeinderat, aber nicht zum Bürgermeister wählbar ist (§ 19 Abs 4). Kein Grenzbeispiel zum 18. Lebensjahr im Burgenland und keines zu einem Drittstaatsangehörigen in den drei Ländern.
**Vorschlag:** je ein `example`.

## K4

1. **Satznamen nicht eindeutig** (CONTRIBUTING „Inhalt“): `wahlalter_grenze` (3 Länder), `wahlbar_alter_grenze`, `frist_grenze`, `frist_karfreitag`, `einbringung_grenzen`, `anzahl_grenzen`, `stichtag_grenzen`, `unterschriften_grenzen`, `unterstuetzung_grenzen`, `erforderlich_gdw`, `erforderlich_monoton`, `mitgliederzahl_grenzen`, `teilbedingt_offen` kommen im Projekt mehrfach vor (teils schon im Bestand). Vorschlag: mit Länderkürzel benennen.
2. **Anführungszeichen:** „GdWO Bgld 1992“, „GdWO Slbg 1998“, „GdWO Sbg 1998“, „GdWO Stmk 2009“, „GWO Stmk 2009“ in den Abschnitten „Rechtsprechung“ sind keine Normwortlaute; Hausstil ‚…‘.
3. **Steiermark, Bürgermeister nicht erwähnt** (`StmkGWO/Wahlrecht.lean`, „Nicht modelliert“): Er wird vom Gemeinderat gewählt (§ 23 GemO 1967); die GWO-Module sagen dazu nichts. Vorschlag: nennen.
4. **Burgenland, Mängelbehebung fehlt in der Liste** (`BgldGWO/Wahlvorschlag.lean`, „Nicht modelliert“): § 41 Abs 1: „Diese Mängel müssen spätestens am 44. Tage vor dem Wahltag bis 13 Uhr behoben sein.“ Eine eigene Rückwärtsfrist samt Verbesserung; namentlich nennen.
5. **Doppelter Satz:** `BgldGWO/Wahlvorschlag.lean:135` `frist_werktag_unverschoben` sagt für denselben Wahltag dasselbe wie `frist_werktag` (Z. 119). Einen streichen.
6. **Keine Gesetzesseite:** Die drei Wahlordnungen stehen nicht in `site/gesetze/land/liste.json`; es gibt daher keine Detailseite (die Gemeindeordnungen und Landtagswahlordnungen dort teils schon). Falls jedes erfasste Gesetz eine bekommen soll, ergänzen.

## Antworten auf die Fragen

### 1. Je Land

| Land | Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|---|
| Sbg | § 19 Abs 1, 2 | `wahlalter`, `wahlberechtigt` | „bis zum Ende des Tages der Wahl das 16. Lebensjahr“; Österreich/EU; Hauptwohnsitz; Stichtag | passt; Wahlalter am Folgetag als Lesart mit Gegenlesart-Satz |
| Sbg | § 21 | `nichtAusgeschlossen` | Ausschluss nach § 446a StPO; Aufnahme bis Ende der Einsichtsfrist | passt (`offen`) |
| Sbg | § 36 Abs 1, 3, 4 | `waehlbar` | wahlberechtigt, Hauptwohnsitz am Stichtag, 18 „am Tag der Wahl“, Verurteilung | passt |
| Sbg | § 36 Abs 2 | `waehlbarAlsBuergermeister` | österreichische Staatsbürgerschaft | passt |
| Bgld | § 16 | `wahlberechtigt`, `evidenzErfuellt` | Österreich/EU, „am Wahltag“ 16, Wohnsitz, EU: Wählerevidenz oder Antrag | passt |
| Bgld | § 17 | `wohnsitzBegruendet` | Haupt- oder weiterer Wohnsitz, zwei von vier Bereichen, Ausschlussgründe | passt zum Wortlaut; Rechtsprechung siehe K2-1 |
| Bgld | § 18 Abs 1 | `ausschlussMoeglich` | Listendelikte ab 1 Jahr unbedingt, sonst Vorsatz und mehr als 5 Jahre; „kann“ | passt; nicht mit `gerichtlichAusgeschlossen` verbunden (Tatsache) |
| Bgld | § 19, § 19a | `waehlbar`, `waehlbarAlsBuergermeister` | 18 „am Wahltag“, nicht ausgeschlossen, Wohnsitz; Bürgermeister nur Österreicher | passt |
| Stmk | § 22, § 23 | `wahlalter`, `wahlberechtigt` | „spätestens am Wahltag“ 16, Österreich/EU am Stichtag, Hauptwohnsitz; Ausschluss nach § 22 Abs 1 NRWO | passt |
| Stmk | § 41 | `waehlbar` | 18, EU-Staatsangehörigkeit, Hauptwohnsitz, nicht von der Wählbarkeit ausgeschlossen | passt; `offen` bei bloßem Wahlrechtsausschluss ist vorsichtig (der Wortlaut zählt die Voraussetzungen auf und nennt ihn nicht) |
| Stmk | Bürgermeister | keine | Wahl durch den Gemeinderat | siehe K4-3 |

### 2. Fristen (von Hand nachgerechnet)

| Land | Wahltag | Frist | Ergebnis |
|---|---|---|---|
| Sbg | 14. 3. 2027 | 55. Tag: Mo 18. 1. | stimmt |
| Sbg | 23. 5. 2027 | Ostermontag 29. 3., keine Verlegung | stimmt, § 88 Abs 1 |
| Bgld | 14. 3. 2027 | 58. Tag: Fr 15. 1. | stimmt |
| Bgld | 23. 5. 2027 | Karfreitag 26. 3., mit § 106 Abs 1 Di 30. 3. | Rechnung stimmt, siehe K2-2 |
| Bgld | 14. 3. 2027 | Stichtag spätestens So 20. 12. 2026 (84 Tage) | stimmt |
| Stmk | 14. 3. 2027 | 37. Tag: Fr 5. 2. | stimmt |
| Stmk | 2. 5. 2027 | Karfreitag 26. 3., keine Verlegung | stimmt, § 95 Abs 1 |

Freie Tage: Sbg § 88 Abs 1 und Stmk § 95 Abs 1 verlegen nicht, die Behörden sorgen für den Empfang (Stmk nennt im dritten Satz den Karfreitag nicht; ohne Folge für das Ende). Bgld § 106 Abs 1 verlegt. Alle drei rechnen den Postenlauf in die Frist ein: maßgeblich ist das Einlangen; das Modell führt `eingang`. Uhrzeit 13 Uhr durchwegs eigener Ausgang. Verbesserung nicht modelliert (Stmk § 42 Abs 1 innerhalb derselben Frist; Sbg § 37 Abs 6 Nachfrist 28. Tag für Mitglieder, offengelegt). Unterstützungen: Sbg § 37 Abs 2, Bgld § 31 Abs 3, Stmk § 42 Abs 2 stimmen an allen Stufen.

### 3. Gemeinsamer Baustein
§ 19a Abs 1 Z 1 bis 3 Bgld, § 36 Abs 1 SGWO und § 41 Abs 2 GWO Stmk stimmen in den drei Ziffern überein; Dauer (sechs Monate ab Vollstreckung bzw. Rechtskraft) und Ausnahmen sind inhaltsgleich. Verdeckt wird nichts: Die Unterschiede (Sbg verlangt Wahlberechtigung, Stmk nicht; Altersformel) liegen in den Ländermodulen.

### 4. Verfassungsrahmen
Art 117 Abs 2 B-VG (Hauptwohnsitz, Option weiterer Wohnsitz, Unionsbürger, nicht enger als Landtagswahlordnung) und Abs 6 (Direktwahl des Bürgermeisters nach Landesverfassung). § 18 GWO Bgld folgt § 22 Abs 1 und 2 NRWO, Stmk verweist darauf, Sbg auf § 446a StPO. Kein gerechnetes Ergebnis hängt nach meiner Prüfung am Verfassungsrahmen; die Module erwähnen Art 117 nicht.

### 5. B 2515/97 und B 123/08
Die Aussagen zum Wohnsitz selbst (mehrere Mittelpunkte, kein Überwiegen; Anknüpfungspunkt) sind richtig. Kennzeichnung der Fassung und „nicht entschieden“: siehe K2-1. G 287/97: Spruch „war verfassungswidrig“ zur Fassung LGBl 9/1996, richtig wiedergegeben.

### B, D
Keine stillen Voreinstellungen in den Personenstrukturen; die Verschiedenheit beim Wahlalter ist benannt. Fragen beginnen mit Ja, Nein oder Offen und die Sätze decken die Antworten. CORRECTIONS.md: nur neue Module, nichts Veröffentlichtes geändert. Keine lokalen Pfade oder Namen von Privatpersonen im Umfang.

### E. Werkzeuge
`stellen.py --streng`: keine Stellen-Tags in den Modulen. `hinweise.py`: 0 Fehler, ein Umkehrschluss-Hinweis (`Fragen/Gemeindewahl.lean:68`, durch „mindestens“ gedeckt). `zitate.py --offline`: OK, meldet aber 20 Dokumente ohne gespeicherten Text; die „…“-Zitate habe ich zusätzlich gegen die abgerufenen Normtexte verglichen (nur K4-2 und zwei Auslassungs- bzw. Strichvarianten). `zitate_gate.py`: Fehlzitate nur im Bestand (1575, Grenze 1581). `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft
- `lake build`, Axiome, Schnappschüsse, Links, Bau der Webseite.
- Volltexte außer B 2515/97, B 123/08, WII1/2025 und dem Spruch von G 287/97; WI1/2023, WI2/2023, B 1904/07, B 2003/07 und die älteren Bgld-Entscheidungen nicht.
- VwGH 95/08/0240 und 84/03/0354 im Original; Landesverwaltungsgerichte nur stichprobenweise.
- Frühere Fassungen im Wortlaut und Inkrafttreten von LGBl 70/2024 (Sbg).
- Landtagswahlordnungen (Vergleich nach Art 117 Abs 2), Salzburger und Burgenländische Gemeindeordnung.
