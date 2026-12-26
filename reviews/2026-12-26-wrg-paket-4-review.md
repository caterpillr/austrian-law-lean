# Review WRG 1959 Paket 4 (§§ 55 bis 59i)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur lesend, 26. Dezember 2026. Umfang: `git diff main...wrg-4` (Autor-Commit 2175c76ce). Nichts gebaut, nichts am Repo geändert. Keine Rechtsauskunft.

**Zahl:** K1: 3 · K2: 2 · K3: 4 · K4: 6

## K1 — falsches Rechtsergebnis

### K1-1 Antwort zu § 38 gibt falsche Entwarnung
`AustrianLawLean/Fragen/WasserPlanungUndHochwasserkarten.lean:14` (Antwort) und `site/befunde.md:928`.

Antwort: „Für § 38 zählt, ob der Ort beim 30-jährlichen Hochwasser überflutet wird.“ Befund: „hängt am 30-jährlichen Hochwasser“.

§ 38 Abs 1 Satz 1: „… von anderen Anlagen innerhalb der Grenzen des Hochwasserabflusses fließender Gewässer **oder in Gebieten, für die ein gemäß § 42a Abs. 2 Z 2** zum Zweck der Verringerung hochwasserbedingter nachteiliger Folgen erlassenes wasserwirtschaftliches Regionalprogramm (§ 55g Abs. 1 Z 1) eine wasserrechtliche Bewilligungspflicht vorsieht …“. Brücken, Stege und Bauten an Ufern nennt der Satz außerdem ohne Bezug auf das Abflussgebiet.

Folge: Wer außerhalb der 30-jährlichen Fläche, aber in einem solchen Programmgebiet baut, schließt aus der Antwort, er brauche keine Bewilligung. Paket 3 rechnet das bereits in `BautenAmWasser38`.

Vorschlag (Antwort): „Nein. Die Karte begründet weder Pflichten noch Rechte. Wird Ihr Grundstück beim 30-jährlichen Hochwasser überflutet, brauchen Anlagen dort grundsätzlich eine wasserrechtliche Bewilligung, auch wenn die Karte nichts zeigt. Auch außerhalb kann eine nötig sein, etwa durch ein Regionalprogramm oder für Brücken, Stege und Uferbauten. Baurecht und Raumordnung des Landes gelten daneben.“ Befund ebenso.

### K1-2 „170 Kilogramm Nitrat“ statt Stickstoff
`site/befunde.md:930`: „**170 Kilogramm Nitrat sind nicht 175.**“

§ 55p Abs 1 Satz 3: „eine Höchstmenge von 170 kg **Stickstoff** nach Abzug der Stall- und Lagerungsverluste pro Hektar und Jahr“. Nitrat ist eine andere Größe (170 kg Nitrat enthalten rund 38 kg Stickstoff).

Vorschlag: „170 Kilogramm Stickstoff …“; im selben Punkt „auf landwirtschaftlichen Nutzflächen ohne Gründeckung“ ergänzen.

### K1-3 `duldungBescheid`: zwei Voraussetzungen fehlen, eine nicht angeordnete steht drin
`AustrianLawLean/WRG/Eingriffe56.lean:474`: `wasserberechtigt.und amtlicheMassnahme`.

§ 58 Abs 2: „Ebenso können die Wasserberechtigten durch Bescheid verhalten werden, Beobachtungen, Messungen und sonstige Maßnahmen zu dulden und zu unterstützen, die **zur Förderung Gewässerkunde auf ihren Grundstücken und Anlagen** ausgeführt werden.“

* `duldungBescheid .ja .ja = .ja` auch für eine Maßnahme, die nicht der Gewässerkunde dient oder nicht auf Grundstücken oder Anlagen des Wasserberechtigten stattfindet.
* `duldungBescheid .ja .nein = .nein` stützt sich nur auf VwGH 1654/67 (1968). Der Modulkopf sagt selbst, die Amtlichkeit sei für die heutige Fassung nicht geprüft und der Wortlaut nenne sie nicht. Damit ist eine offene Frage still mit „nein“ entschieden.

Vorschlag: Eingaben `dientGewaesserkunde` und `aufEigenemGrundOderAnlage` ergänzen; bei nicht amtlicher Maßnahme `offen` oder die Lesart als Eingabe.

## K2 — unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 `abflussgebiet38` ignoriert seinen Parameter; der Satz dazu ist leer
`AustrianLawLean/WRG/Eingriffe56.lean:524`. `_imWisaDargestellt` hat keine Wirkung. `karte_begruendet_nichts` ist `rfl` und zeigt nur, dass der Parameter nicht verwendet wird. Die Funktion trägt `@key p59/abs4/satz2`, rechnet aber § 38 Abs 3.

§ 59 Abs 4 Satz 2: „Durch die Darstellung im Wasserinformationssystem Austria werden weder Pflichten noch Rechte begründet.“

Vorschlag: Funktion und Satz streichen und die Stelle als `@nicht-modelliert` mit Grund führen (sie verneint nur eine Wirkung), oder eine Funktion, die fragt, ob eine Pflicht allein auf der Darstellung beruht. Befund und Modultabelle nachziehen.

### K2-2 `veroeffentlichung58`: „ja“ aus einer nur notwendigen Bedingung, Doc-Text verkehrt
`AustrianLawLean/WRG/Eingriffe56.lean:483`. Doc: „**Schließt** Abs 4 die Veröffentlichung … **aus**? … `ja` = nach Abs 4 **erlaubt**.“ Frage und Antwortwert widersprechen sich.

§ 58 Abs 4 Satz 2: „Dieses Material darf **nur dann** veröffentlicht oder von Dritten verwendet werden, wenn die Wasserberechtigten keine begründeten Einwendungen dagegen geltend machen.“

Ohne Einwendung liefert die Funktion `.ja`; der Satz nennt aber nur ein Hindernis (andere, etwa Datenschutz, bleiben).

Vorschlag: Ergebnistyp `keinHindernisNachAbs4` / `unzulaessig` / `offen`, wie bei `bewilligung55g`.

## K3 — fehlende Prüfung

### K3-1 Die Dreimonatsfrist aus dem Verweis auf § 72 Abs 2 fehlt
`AustrianLawLean/WRG/Eingriffe56.lean:478`. `ersatzNach72Abs2` sagt nur, ob § 72 Abs 2 gilt.

§ 72 Abs 2: „Die Ersatzansprüche (Abs. 1) sind **bei sonstigem Verluste binnen drei Monaten** nach dem Tag, an dem der Betroffene von dem Schaden Kenntnis erlangt hat, bei der Wasserrechtsbehörde geltend zu machen (§ 117).“

Die Verfallsfrist ist der ganze Inhalt des Verweises; ein „ja“ liest sich wie „Ersatz steht zu“. Vorschlag: Frist mit `Grundlagen/Fristende` rechnen (Ende an freien Tagen als Parameter), Grenztage, Befundpunkt.

### K3-2 `@nicht-modelliert` mit unzutreffendem Grund
| Stelle | angegebener Grund | tatsächlich |
| --- | --- | --- |
| p55g/abs3/satz4 (`Regionalprogramm55g.lean:95`) | Inhalt der Programme (Aufzählung) | Revision des Planungsorgans an den VwGH; rechenbar wie § 55 Abs 5 Satz 3 |
| p58/abs4/satz1 | Verweis oder Organisation ohne eigene Folge | Pflicht der Wasserberechtigten, Einsicht zu gewähren |
| p58/abs1/satz2 | dasselbe | Pflicht zu Hochwassernachrichten kann auferlegt werden |
| p57/abs2 | Einschränkung staatlicher Einrichtungen bzw. Auftrag | Zwangsrechte für gewässerkundliche Einrichtungen |
| p57/abs4/satz1 | dasselbe | Pflicht für jeden, der solche Einrichtungen aufstellt oder verwendet (vergleichbare Daten) |
| p59/abs4/satz1 | Organisation und Inhalt | Zugangsrecht für jedermann |
| p59/abs4/satz3 | dasselbe | Schutz Betroffener bei der Datenverwendung |
| p56/abs2 | Verweis auf Zwangsrechte | Alle Bestimmungen über Wasserbenutzungsanlagen gelten sinngemäß, „einschließlich“ der Zwangsrechte |
| p55e/abs4/z1, z2 | Inhalt der Maßnahmenprogramme | Bewilligungs- bzw. Genehmigungserfordernis für Vorhaben |
| p55p/abs1/satz4 | Verordnungsauftrag | „Diese Programme sind allgemein im öffentlichen Interesse einzuhalten.“ Pflicht für Betriebe |
| p55m/abs3 | Anspruch „hängt nur am Antrag“ | genau das ist eine rechenbare Regel |
| p55h (ganzer Block) | Öffentliche Beteiligung und Planentwürfe | § 55h regelt Ist-Bestandsanalyse und Maßnahmenprogramme, nicht die Beteiligung |

### K3-3 Unmögliche Eingaben werden entschieden
* `Hochwasserkarten55j.lean:347`: `stellungnahme ⟨2027,1,15⟩ ⟨2026,1,1⟩ none true` ergibt `some .ja` (Einlangen vor der Veröffentlichung); ebenso wird eine Postaufgabe nach dem Einlangen angenommen.
* `Regionalprogramm55g.lean:155`: `uebergangsfrist` mit Ende vor Beginn ergibt `zulaessig`.

Vorschlag: `none` bzw. eigener Ausgang, je ein Satz.

### K3-4 Antworten für Zeiten, in denen anderes galt
* `Planungsorgan55.lean:202`: `anhoerung` hat keinen Stichtag. In der Fassung von 1998 (§ 55 Abs 4) war das Organ nur „in Kenntnis zu setzen“, nicht „zu hören“. `parteistellung` hat einen Stichtag, `anhoerung` nicht, und die Annahmen erwähnen es nicht.
* `sechsWochenBeteiligung`, `umweltbericht`: § 55n trat mit 1. Juli 2004 in Kraft (§ 145a Abs 6). Satz 2 dort („Für Programme gemäß §§ 33d und f beziehungsweise 54 ist § 55n Abs. 1 bis 5 sinngemäß anzuwenden.“) ist weder gerechnet noch genannt.

Vorschlag: Stichtag oder ausgewiesene Annahme „geltende Fassung“.

## K4 — Text

1. `site/befunde.md:928`: „**Die Karte … begründet nichts.** Nicht unbedingt: …“ antwortet auf keine Frage und widerspricht der Überschrift. Die drei Punkte nennen Lean-Namen (laut Auftrag nicht; der Bestand ist uneinheitlich).
2. `Planungszyklus55c.lean:142`: Das Zitat aus Ro 2014/07/0102 endet vor der wesentlichen Einschränkung im selben Rechtssatz: »Sie sind jedoch für die Sachverhaltsfeststellung im wasserrechtlichen Bewilligungsverfahren von Bedeutung.« Ergänzen.
3. `Planungszyklus55c.lean:145`: „Ro 2015/07/0044 … Rechtssatz ohne Text geholt; nicht eingeordnet“. Der Text ist abrufbar; es ist derselbe Rechtssatz (GRS wie Ro 2014/07/0102 RS 1).
4. `Planungsorgan55`: VwGH 2006/07/0032 RS 5 (auch 2007/07/0095) kommt in derselben Abfrage vor und fehlt: Eine negative Stellungnahme des Planungsorgans führt nur dann zur Versagung, wenn sie dartut, dass die Bewilligungsvoraussetzungen nicht erfüllt sind. Für Antragsteller wichtig.
5. Frage zu 170 + 6 kg (`Fragen/…:41`): Bei der 175-Grenze fehlt „auf landwirtschaftlichen Nutzflächen“ (lit f nimmt Gartenbauflächen aus).
6. `uebergangsfrist`: Dass 1. 1. 2027 bis 1. 1. 2037 noch „höchstens zehn Jahre“ sind, ist eine Zählweise; als Lesart nennen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `istHochwasser` | § 55 Abs 1 Z 2 lit a | stimmt |
| `anzeige` | § 55 Abs 4 | stimmt |
| `anhoerung` | § 55 Abs 5 Satz 1 | Wortlaut stimmt; Zeit: K3-4 |
| `parteistellung` | § 55 Abs 5 Satz 2, 3 | stimmt (§ 102 Abs 1 lit h verweist auf Abs 5) |
| `ngpTermin`, `massnahmenpruefungTermin`, `risikobewertungTermin`, `gefahrenkartenTermin`, `risikoplanTermin` | §§ 55c, 55f, 55i, 55k, 55l | stimmt; 31. 12. 2015 als Annahme ausgewiesen |
| `naechsterTermin` | Hilfsfunktion | stimmt |
| `vorstufeBis` | §§ 55c Abs 4, 55h | stimmt |
| `umsetzungBis` | § 55f Abs 7 Satz 3 | stimmt |
| `vereinbarMitAbs6` | § 55f Abs 6 | stimmt |
| `zustaendig`, `programmpflicht` | § 55g Abs 2, 1 | stimmt |
| `uebergangsfrist` | § 55g Abs 1 Z 2 | stimmt; K3-3, K4-6 |
| `bewilligung55g` | § 55g Abs 3 Satz 1, 2 | stimmt |
| `beschwerde55g` | § 55g Abs 3 Satz 3 | stimmt, alle Bedingungen |
| `stickstoffWirtschaftsduenger` | § 55p Abs 1, 2 | stimmt; „landwirtschaftliche Betriebe“ nur als Annahme |
| `risikoNachAbs2` | § 55j Abs 2 | stimmt; „nein“ aus der ausgewiesenen Lesart als abschließende Definition |
| `intervallPasst` | § 55k Abs 2 | stimmt |
| `kartenpflicht` | § 55k Abs 1 | stimmt |
| `massnahmeImAusland` | § 55l Abs 3 Satz 2 | stimmt |
| `stellungnahme` | § 55m Abs 2 | stimmt; K3-3 |
| `sechsWochenBeteiligung` | § 55n Abs 3 | stimmt |
| `umweltbericht` | §§ 55m Abs 5, 55n Abs 1 | stimmt |
| `bewilligung56` | § 56 Abs 1 | stimmt |
| `anzeige57` | § 57 Abs 1, 3 | stimmt |
| `mitwirkung58` | § 58 Abs 1 Satz 1 | stimmt |
| `duldungBescheid` | § 58 Abs 2 | **Abweichung** (K1-3) |
| `ersatzNach72Abs2` | § 58 Abs 3 | **unvollständig** (K3-1) |
| `veroeffentlichung58` | § 58 Abs 4 Satz 2 | **Abweichung** (K2-2) |
| `datenBekanntgabe59i` | § 59i Abs 3 | stimmt |
| `datenpflicht59` | § 59 Abs 7 | stimmt |
| `auskunft59a` | § 59a Abs 3 Satz 2 | stimmt |
| `einspeisepflicht` | § 59a Abs 4, 5 | stimmt; „offen“ beim Formblatt ausgewiesen |
| `imVerzeichnisZ1` | § 59b Z 1 | stimmt (mehr als 10 m³ oder mehr als 50 Personen) |
| `abflussgebiet38` | § 59 Abs 4 Satz 2 | **Abweichung** (K2-1) |

## Die Fragen des Auftrags

* **stand/:** nur Zugänge; jede in den Modulköpfen genannte Dokumentnummer ist vorhanden. `@key` ohne passende Rechnung: `abflussgebiet38` (K2-1), `ersatzNach72Abs2` nur halb (K3-1).
* **§ 55:** Abs 4 macht für kein Vorhaben eine Ausnahme; so gerechnet. Zur Folge des Versäumnisses brachte die eigene LVwG-Suche (5 Treffer, 2 davon per Stichwort gesichtet: dort Parteistellung nach alter Zählung) nichts. Anhörung, Parteistellung, Beschwerde, Revision und Ausnahme stimmen.
* **§§ 55g, 55p:** Abs 1 Z 1 bis 3, zehn Jahre, Abs 3 samt Ausnahme und Beschwerdebedingungen stimmen. Die Spannung zu Ra 2025/07/0022 ist durch die Rechtssätze L06 und L07 gedeckt. 170 kg, Ausnahme und Zustimmung der Kommission stimmen.
* **Zyklen (Handrechnung):** Plan 2015, 2021, 2027; Bewertung 2018, 2024, 2030; Karten 2019, 2025, 2031; Risikopläne 2021, 2027; Vorstufen zu 2027: 2024, 2025, 2026, 2027. Stimmt.
* **§§ 55j bis 55n:** § 55j Abs 2 (Z 1 mit einer lit UND Z 2 mit beiden) stimmt. Von Hand: 15. 1. 2027 + 6 Monate = 15. 7. 2027; 1. 11. 2026 + 6 Monate = 1. 5. 2027 (Samstag und Feiertag), offen bis 3. 5. Stimmt.
* **§§ 56 bis 59i:** §§ 56, 57 stimmen; 10 m³ oder 50 Personen stimmt; § 58 siehe K1-3, K2-2, K3-1.
* **Falsche Entwarnung:** ja, K1-1; der Hinweis auf Bau- und Raumordnungsrecht fehlt.
* **Anschluss nach Paket 3** (`imHochwasserabflussgebiet` liegt dort in `WRG/BautenAmWasser38`):
  * anzupassen: `Eingriffe56.lean` (Import und Aufruf in `abflussgebiet38`), `Hochwasserkarten55j.lean` (Import und `wrg_hochwasser_hoch_ist_hqdreissig`);
  * bleibt: `duengerErgebnis` in `Anlagen` (`Regionalprogramm55g`, Fragendatei);
  * keine gleichen Satznamen zwischen wrg-3 und wrg-4.
* **Als Eingabe geführt, andernorts schon gerechnet:** `programmpflicht.fuerUmweltzieleErforderlich` ← `Gewaesserziele30.zielzustandErreicht`, `grundwasserZielErreicht`; `bewilligung55g.sonstigeVoraussetzungen` ← `Zielausnahmen30b`, `Einwirkungen32.bewilligungNach32`; `uebergangsfrist` ← §§ 33b, 33c (Paket 3).
* **Abdeckung:** `stellen.py --bericht` für §§ 55 bis 59: 341 Stellen, alle genannt. Gründe: K3-2.
* **Fünf Fragen:** Nr. 1: K1-1; Nr. 2 bis 4 in Ordnung; Nr. 5: K4-5. Alle beginnen mit Nein, enthalten Frage und Antwort, höchstens fünf Sätze. Befunde: K1-1, K1-2, K4-1. In `site/suche.json` fehlen „Hochwasserkarte“, „HORA“, „Gefahrenzone“; sinnvoll, nicht zwingend.
* **Zitate:** Die »…«-Zitate der VwGH-Entscheidungen und von RS0038156, RS0082659 gegen das RIS verglichen: keine Abweichung im Wortlaut. Einordnungen passend bis auf K4-2 und K4-3.
* **Eigene Rechtsprechungssuche** (8 Abfragen, 4 Volltexte): LVwG `§ 55 Abs. 4` (5), `§ 55g` (4), `§ 59 Abs. 4` (0); VfGH `wasserwirtschaftliches Planungsorgan` (5), `§ 55g` (0); VwGH `§ 55g Abs 3` (nur Ra 2021/07/0003), `§ 56` Pumpversuch (11), Wasserinformationssystem mit § 38 (0). Neu: VwGH Ra 2025/07/0291 (20. 7. 2026) zur Parteistellung bei Pumpversuchen nach § 56; am Modell ändert es nichts.

## Werkzeuge

`stellen.py --streng` 0 Fehler · `hinweise.py` 0 Fehler · `zitate.py` (fünf Module, ohne `--offline`) OK · `zitate_gate.py` 0 Fehler · `check_sources.sh --ohne-tests` OK · `kernlogik.py` 0 harte Verstöße · keine doppelten Satznamen. `site/build.py`: nur eine Gruppenzeile ergänzt.

## Nicht geprüft

* Kein Bau: Beweise, Proben, Mutationszahlen und Grün-Meldungen des Autors sind ungeprüft. `site/build.py` nicht ausgeführt.
* Von Ra 2025/07/0022 nur die Rechtssätze gelesen, **nicht das ganze Erkenntnis**.
* VfGH-Treffer zum Planungsorgan (G196/2014, B79/2013, G96/2013, B51/10, G126/11) und LVwG-Treffer zu § 55g nicht ausgewertet; LVwG Tirol LVwG-2020/37/1113-36 nicht gelesen.
* Rechtsprechung zum Verhältnis von § 55m zu §§ 32, 33 AVG nicht gesucht.
* COVID-Gesetze, BGBl-Fassungen (I 2003/82, 2011/14) und NAPV nicht nachgelesen.
* Vorfassungen nur für § 55 (1998, 2013) verglichen.

## Erledigung

Stand 26. Dezember 2026. Alle 15 Befunde wurden am Normtext geprüft; alle tragen und sind umgesetzt.

| Befund | Erledigung |
| --- | --- |
| K1-1 | Antwort und Befundpunkt neu; `frage_karte_verlassen` rechnet `WRG.BautenAmWasser38.bewilligung38` im Abflussgebiet, mit Regionalprogramm außerhalb und für eine Brücke außerhalb. |
| K1-2 | ‚Stickstoff‘, ‚auf landwirtschaftlichen Nutzflächen ohne Gründeckung‘. |
| K1-3 | `duldungBescheid` mit Gewässerkunde und eigenem Grund oder Anlage; nicht amtlich ergibt `offen`. Beispiel `wrg_duldung58_gewaesserkunde` (Maßnahme ohne Gewässerkunde: nein, früher ja). |
| K2-1 | `abflussgebiet38` und beide Sätze gestrichen, § 59 Abs 4 Satz 2 als nicht modelliert mit Grund. |
| K2-2 | Ergebnistyp `keinHindernisNachAbs4` / `unzulaessig` / `offen`. |
| K3-1 | `ersatzFrist58`: drei Monate ab Kenntnis, Art 5 EuFrÜb und § 33 Abs 2 AVG, Postlauf und Frühjahr 2020 `offen`, unmögliche Daten ohne Antwort, Kenntnis vor 2000 `offen`. Befundpunkt ergänzt. Gleiche Frist im Paket zu §§ 70 bis 72: später zusammenführen. |
| K3-2 | Gerechnet: Revision (`revision55g`), Zugang zu Hintergrunddokumenten (`zugangHintergrund55m`), Vergleichbarkeit (`vergleichbarkeit57`), Einhaltung der Programme (`programmEinhaltung55p`), Meldepflicht (`hochwasserMeldepflicht58`), Einsicht in Material (`einsichtPflicht58`). Sonst neue Gründe (§§ 55e Abs 4, 55h, 56 Abs 2, 57 Abs 2 und 4 Satz 2, 59 Abs 4 Satz 1 und 3). |
| K3-3 | `stellungnahme` und `uebergangsfrist` geben für unmögliche Datumsfolgen `none`. |
| K3-4 | `anhoerung` ab dem 22. Dezember 2003 (im RIS zu diesem Tag ‚zu hören‘; 1999 ‚in Kenntnis zu setzen‘). `sechsWochenBeteiligung` und `umweltbericht` ab dem 1. Juli 2004; § 145a Abs 6 Satz 2 im Text genannt. |
| K4-1 | Befundpunkte neu, ohne Lean-Namen. |
| K4-2 | Zitat ergänzt. |
| K4-3 | Ro 2015/07/0044 abgerufen: derselbe Rechtssatz. |
| K4-4 | Als Spannung (Ergänzung) in `WRG.Planungsorgan55` aufgenommen. |
| K4-5 | Frage und Antwort mit ‚landwirtschaftlichen Nutzflächen‘. |
| K4-6 | Zählweise als Lesart genannt. |

Zusätze aus dem Auftrag: Import und Sätze auf `WRG.BautenAmWasser38` umgestellt; alle fünf Antworten ohne Paragrafen. `site/suche.json` hat keine Einträge je Fragenseite und blieb unverändert. Keine Zeile in `CORRECTIONS.md`: alle geänderten Module sind noch nicht veröffentlicht.

Geänderte Signaturen: `anhoerung`, `sechsWochenBeteiligung`, `umweltbericht`, `uebergangsfrist` (jeweils mit `Option`; `anhoerung` und `umweltbericht` mit Tag), `duldungBescheid` (vier Eingaben), `veroeffentlichung58` (eigener Ergebnistyp).

Mutation der geänderten und neuen Definitionen (nach Ergänzung von drei Proben ohne Überlebende): `Eingriffe56` 57 gültige, davon zuerst 3 überlebt, alle in `ersatzFrist58`, nach den Proben 36 von 36 in dieser Funktion getötet; `Hochwasserkarten55j` 58 von 58; `Regionalprogramm55g` 21 von 21; `Planungsorgan55` 9 von 9.

Offen: Ob die Frist des § 72 Abs 2 eine materielle oder verfahrensrechtliche ist; Folge der fehlenden Anzeige nach § 55 Abs 4; `verify/zitate_gate.py` meldet drei Zitate in `WRG.Grundwasser33f` (Paket 3, wird dort behoben). Nicht geprüft: Vollbau und Gate.

