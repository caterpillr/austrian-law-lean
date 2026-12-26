# ArbVG, Paket 6: §§ 208 bis 243 (SE: Beteiligung der Arbeitnehmer)

Stand 26. Dezember 2026. Kein Gate und kein Vollbau (Auftrag); gebaut wurden nur die neuen Module mit `--wfail`.

## Umfang

36 Dokumente (§§ 208 bis 243), dazu vier Vorfassungen als `historisch`: § 218 (`NOR40053871`), § 230 (`NOR40053883`),
§ 237 (`NOR40053890`), § 243 (`NOR40053896`).

| Modul | §§ | modelliert | nur zitiert bzw. @nicht-modelliert |
|---|---|---|---|
| `SeGeltung208` | 208–214 | Geltung, Ausland, Begriffe | 211, 213, 214 |
| `SeSitze215` | 215, 216 | Aufforderung, Angaben, Sitze, Zusatzmitglieder, Neuzusammensetzung | 215 Abs 1, 4, 5; 216 Abs 5 S 2 |
| `SeEntsendung217` | 217–220 | Entsendeorgan, Beschluss | 217 Abs 2 S 2, 3, 5; 218 Abs 4; 219 außer Abs 2 S 1; 220 |
| `SeBeschluesse221` | 221–227 | Mehrheiten, Ende, Klagefrist, Dauer, Abbruch | 224 Abs 1; 225 Abs 2; 227 Abs 3 S 2 |
| `SeVereinbarung228` | 228–231 (und 225 Abs 1) | Strukturänderung, Missbrauch, Mindestinhalt | 228 Abs 3 S 2 |
| `SeBefugnisse235` | 235, 236, 238–242 | Geschäftsordnung, Beschluss, Ausschuss, Sitzungen | siehe Modulkopf |
| `SeBetriebsrat232` | 232–234, 237, 243 | Entstehung, Entsendung, Dauer, Überprüfung | 233 Abs 1 S 2 |

Dazu `Fragen/SeBetriebsrat` (8 Fragen), Eintrag in `FRAGEN_GRUPPE`, drei Punkte in `site/befunde.md`, zwei Seiten unter
`site/fehler/` (`arbvg-237-abs-6` nachgeführt, `arbvg-237-abs-2-z-3` neu). Nach dem Review geändert, siehe dort unter „Erledigung“.

## Prüfungen

* `stellen.py --streng`: 106/106 Absätze, 219/219 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (neue Module): 0 Fehler, 0 Hinweise. Ganzes Repo `--nur-fehler`: 0.
* `zitate.py` je Datei ohne `--offline`: OK. `check_sources.sh --ohne-tests`, `zitate_gate`, `test_ris`, `test_gesetze`,
  `test_rechtsprechung`, `hash_gate`, `kernlogik` (keine neuen Verstöße): rc 0.

## Mutation (`-j 1`, Stand vor dem Review; für die Korrekturen siehe die Erledigung im Review)

516 Mutanten, 498 gültig, 497 getötet, 1 überlebt, 0 Sätze ohne brechenden Mutanten, 0 Definitionen ohne Killer.
Der Überlebende vertauscht in `seVerfahrenGewahrt` zwei Argumente von `seUmwandlungGewahrt`; `und` ist symmetrisch,
also gleichwertig. Für Definitionen ohne gültigen Mutanten (`seBrKosten`, `seGremiumTaetigAb`, `seGremiumMitgliedAb`,
`seBrSitze`, `seBrMitgliedAb`, `seUeberpruefungstag`, `seArbeitnehmerzahl`, `seMitglieder`, `absteigend`,
`seSitzeNachScheitern`) eigene Mutanten von Hand: alle getötet.

## Wortvergleich

| Funktion | Stelle | tragende Wörter |
|---|---|---|
| `seGeltung` | § 208 | „ihren Sitz im Inland haben oder haben werden“ |
| `seRegelGilt` | § 209 | „auch dann, wenn der Sitz der Europäischen Gesellschaft nicht im Inland liegt“ |
| `seSitze` | § 216 Abs 1, § 233 Abs 1 | „oder einen Bruchteil davon“ |
| `seZusatzDeckel` | § 216 Abs 4 | „darf 20% der sich aus Abs. 1 ergebenden Mitgliederzahl nicht überschreiten“ |
| `seZusatzZuteilung` | § 216 Abs 4 | „in absteigender Reihenfolge zugeteilt“ |
| `seEntsendungsbeschluss` | § 217 Abs 4 | „zusammen mehr als die Hälfte“ |
| `seEntsendeorgan` | § 218 | „Besteht kein Betriebsausschuss“ |
| `seEinfacheMehrheit` | § 221 Abs 1 | „sofern diese Mehrheit auch die einfache Mehrheit der Arbeitnehmer vertritt“ |
| `seZweiDrittel` | §§ 221 Abs 2, 227 Abs 1 | „mindestens zwei Drittel der Arbeitnehmer in mindestens zwei Mitgliedstaaten vertreten“ |
| `seBesondereMehrheitNoetig` | § 221 Abs 2 | „auf mindestens 25% der Gesamtzahl“ |
| `seIstMinderung` | § 221 Abs 4 | „jedenfalls die Verringerung des Anteils“ |
| `seVerhandlungsende` | § 226 | „bis zur Dauer eines Jahres ab dem in Abs. 1 genannten Zeitpunkt“ |
| `seWiedereinberufung` | § 227 Abs 3 | „frühestens zwei Jahre nach dem Beschluss“ |
| `seWesentlich` | § 228 Abs 2 | „gelten insbesondere“ |
| `seMissbrauchVermutet` | § 229 Abs 2 | „innerhalb eines Jahres nach deren Eintragung“ |
| `seFehltNach230` | § 230 | „haben sie in dieser Vereinbarung jedenfalls“ |
| `seBrKraftGesetzes` | § 232 Abs 1 | „keinen Beschluss gemäß § 227 Abs. 1 gefasst hat“ |
| `seEntsendbar234` | § 234 Abs 1 | „nur zulässig ist, sofern diese Betriebsratsmitglieder gemäß § 53 Abs. 4 sind“ |
| `seGeschaeftsordnung` | § 235 Abs 3 | „mit der Mehrheit der Stimmen seiner Mitglieder“ |
| `seBrBeschluss` | § 235 Abs 4 | „mit einfacher Mehrheit der abgegebenen Stimmen“ |
| `seAusschussFehlerhaft` | § 236 | „höchstens zwei weiteren Mitgliedern“ |
| `seBrDauerJahre` | § 237 Abs 1 | „beträgt fünf Jahre“ |
| `seBeschlussFaellig` | § 243 Abs 1 | „fünf Jahre nach seiner konstituierenden Sitzung“ |

## Befunde und offene Punkte

* **Gesetzestext** (BGBl. I Nr. 82/2004, authentisches PDF geprüft): § 237 Abs 2 Z 3 „Europäischen Betriebsrates“,
  § 237 Abs 6 „Abs. 4 Z 2 bis 5“ (Abs 4 hat keine Ziffern) → `befunde.md`. § 233 Abs 2 „währen“ (steht so im BGBl):
  ebenfalls in `befunde.md` und auf der Seite zu Abs 2 Z 3 erwähnt. Seiten unter `site/fehler/`, kein neues Issue (Auftrag).
* **Unionsrecht** (RL 2001/86/EG): vier statt fünf Jahre (§ 243); absolute Mehrheit der Mitglieder (§ 221 Abs 1);
  Zustimmung der Organe zur Auffangregelung fehlt in § 232; Wahlrecht der Belegschaft, die ohne ihren Willen ohne Vertreter ist
  (§ 218 Abs 3a); ohne Betriebsrat niemand entsendbar in den SE-Betriebsrat (§ 234).
* **Abweichung zu Paket 5, bitte angleichen:** `GremiumEnde183` rechnet die Klagefrist mit `rechtzeitigOhnePostlauf`
  nach dem **Einlangen**. Paket 6 lässt die Aufgabe zur Post genügen (§ 169 ArbVG mit § 33 Abs 3 AVG, RS0052030 zu
  §§ 105, 107 als Analogie, wie im Auftrag). Eine der beiden Lesarten ist zu ändern.
* **§ 170 Abs 1 (2020):** für den entsendeten SE-Betriebsrat bleibt die Geltung offen; `seBrEnde` gibt für ein Ende
  zwischen 16. März und 31. Dezember 2020 `offen2020`. `arbvgEnde2020` (Paket 2) ist nicht importiert.
* **Klagefristen Frühjahr 2020:** gerichtliche Unterbrechungsregeln nicht geprüft; `seKlageEnde` gibt `ungeprueft2020`.
* **Rechtsprechung:** zu §§ 208 bis 243 nichts Einschlägiges gefunden (Abfragen in den Modulköpfen). VwGH und VfGH nicht
  je Norm abgefragt. Schlichtungsstellen und Bundeseinigungsamt nicht abgefragt.
* **Nicht geprüft:** österreichisches SE-Gesetz; §§ 244 ff (Paket 7); §§ 250, 251 (nur als Verweis); Gate und Vollbau.
* Veröffentlichte Ergebnisse und Signaturen bestehender Module: keine Änderung.

## Gate

Volles Gate am 26. Dezember 2026 auf `97e8a5a62`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
