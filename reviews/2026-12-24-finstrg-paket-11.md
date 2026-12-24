# Bericht: FinStrG Paket 11, §§ 195 bis 219 (gerichtliches Finanzstrafverfahren), 24. 12. 2026

Branch `finstrg-paket-11`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/GerichtZustaendigkeit.lean`: §§ 195 bis 200b (Quellen, Befugnisse der Finanzstrafbehörde, örtliche Zuständigkeit, Steuerberater, Privatbeteiligung, Zustellung).
* `FinStrG/GerichtErmittlung.lean`: §§ 201 bis 205 (Antrag auf Einstellung, Einstellung wegen Unzuständigkeit, Diversion, Anträge der Behörde).
* `FinStrG/GerichtSicherung.lean`: §§ 206 bis 208 (Freigabe, Verwertung, Sicherung der Geldstrafe, Aussagepflicht).
* `FinStrG/GerichtUrteil.lean`: §§ 209 bis 219 (Entscheidungen über die Zuständigkeit, Rücktritt von der Anklage, Öffentlichkeit, Freispruch wegen Unzuständigkeit, Inhalt des Urteils, Fristen).
* `Fragen/FinanzstrafrechtGericht.lean`: neun Fragen.
* `FinStrG/Geltung.lean`: die Novelle `eusta2021` (BGBl. I Nr. 94/2021) mit Grenztag, sonst nur Überschriften.

Wiederverwendet: `StPO.SachlicheZustaendigkeit`, `StPO.ZustaendigkeitStaatsanwaltschaft`, `StPO.AntragFortfuehrung`, `StPO.Fristberechnung84`, `StPO.Beendigung`, `Beschlagnahme` (§§ 89, 90), `Verfahrensgrundsaetze` (§ 54), `Zustaendigkeit` (§ 53). An den StPO-Modulen ist nichts geändert.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `quellen`, `vonSonderregelnErfasst` | § 195 Abs 1 bis 3 | „Soweit im Folgenden nicht etwas Besonderes vorgeschrieben ist“; „die zugleich den Tatbestand eines Finanzvergehens und den einer gerichtlich strafbaren Handlung anderer Art erfüllt“ |
| `polizeiSchreitetEin`, `befugt` | § 196 Abs 1, 2, 4 | „nicht rechtzeitig einschreiten können“; „in den §§ 99 Abs. 1 bis 4 und 120 Abs. 3 eingeräumten Befugnisse“, bis 29. Dezember 2014 „§§ 99 Abs. 2 bis 4 und 120 Abs. 3“ |
| `zweiRichter` | § 196a | „Schöffengericht“ |
| `sprengel`, `staatsanwaltschaft` | § 197 | „seinen Wohnsitz gemäß § 1 Abs. 7 Meldegesetz 1991 hat oder zuletzt hatte“ |
| `gericht` | § 198 | „zum Zeitpunkt des Beginns des Strafverfahrens (§ 1 Abs. 2 StPO)“ |
| `nachFinStrG` | § 265 Abs 2f | am 31. Dezember 2020 anhängige Verfahren |
| `beiziehbar`, `steuerberaterDarf`, `haftungsbeteiligt` | § 199 | „zur Unterstützung seines Verteidigers einen Steuerberater beiziehen“; „ist er nicht berechtigt“ |
| `privatbeteiligt`, `umfang`, `legitimiert`, `verfolgungAufgegeben` | § 200 | „kraft Gesetzes die Stellung eines Privatbeteiligten“; „im gleichen Umfang wie die Staatsanwaltschaft“ |
| `wegGenuegt`, `berichtOhneAnfangsverdacht` | §§ 200a, 200b | „grundsätzlich ohne Zustellnachweis“; „nicht der Berichtspflicht nach § 100 Abs. 3a StPO“ |
| `antragNichtGesperrt` | § 201 | „frühestens sechs Monate ab dem ersten an die Staatsanwaltschaft erstatteten Bericht“ |
| `einstellung` | § 202 | „als eine Zuständigkeit der Gerichte im Hauptverfahren nicht gegeben wäre (§ 53)“ |
| `diversionOffen`, `anzuhoeren` | §§ 202a, 203 | „vorbehaltlich der Sonderbestimmungen für Jugendstrafsachen (§ 24) nicht zulässig“; „zu hören“ |
| `antragsberechtigt`, `antragBis`, `pauschalkostenbeitrag` | § 205 | „berechtigt, einen Antrag auf Verfolgung nach § 197c StPO zu stellen“; „in keinem Fall aufzuerlegen“ |
| `freizugeben`, `verfallErfasst` | § 206, § 207 Abs 2 | „abzusehen“, „aufzuheben, wenn ein Geldbetrag erlegt wird, der dem Wert dieser Gegenstände entspricht“; „hat insbesondere zu unterbleiben“ |
| `verwertbar` | § 207 Abs 1, 3, § 115e StPO | „kann das Gericht durch die Finanzstrafbehörde verwerten lassen“; „so kann das Gericht diese auf Antrag der Staatsanwaltschaft“ |
| `sicherungZulaessig` | § 207a Abs 1 | „auch zur Sicherung der Geldstrafe und des Ausspruches der Haftung gemäß § 28 zulässig“ |
| `betragDeckt`, `nachErlag`, `rangtag` | § 207a Abs 2, 3 | „Deckung findet“; „auf Antrag des Betroffenen aufzuheben“; „Rangordnung“ |
| `mussAussagen` | § 208 | „auch über Verhältnisse und Umstände auszusagen“ |
| `wiederaufnahmeNoetig`, `gebunden` | § 210 Abs 6, 7, § 212 Abs 4, 5, § 214 Abs 4 | „bindet das Gericht im weiteren Verfahren nicht“; „wenn die Wiederaufnahme nach § 220 bewilligt worden ist“ |
| `einspruchZuBegruenden`, `einspruchZuzustellen` | § 210 Abs 4, 5 | „ausdrücklich angefochten“; „wenn sie nicht als Ankläger statt der Staatsanwaltschaft einschreitet“ |
| `vorgehen`, `gruendeMitzuteilen`, `beschwerdeBis` | §§ 211, 212 Abs 1, 3, 6 | „statt die Anklage wegen Unzuständigkeit des Gerichtes zur Ahndung eines Finanzvergehens zurückzuziehen“; „eine Frist von vierzehn Tagen seit der Zustellung“ |
| `oeffentlichkeit`, `gruendeNichtOeffentlich` | § 213, § 229 StPO | „erörtert werden müssen“; „soweit dabei Verhältnisse oder Umstände im Sinne des Abs. 1 zur Sprache kommen“; § 229 StPO: „darf“ |
| `urteil`, `nebenVerurteilung`, `danachBehoerde` | § 214 Abs 1, 2, § 54 Abs 5, 6 | „wenngleich ein Schuldspruch auch aus anderen Gründen nicht gefällt werden kann“ |
| `aussprueche`, `einzufordern`, `restNachAnrechnung` | § 215 | „verhängt und vollstreckt“; „nur mit dem Betrag einzufordern“ |
| `anmeldungBis`, `ausfuehrungBis`, `gegenausfuehrungBis` | § 219 | „bei der Urteilsverkündung nicht vertreten“; „binnen vier Wochen ihre Gegenausführungen“ |

Aus der Rechtsprechung und nicht aus dem Gesetz: § 259 StPO statt § 214, wenn schon feststeht, dass auch die Behörde nichts ahnden kann (OGH 11 Os 60/91, RS0086770; 12 Os 38/76, verstärkter Senat; beide im Volltext gelesen). Der Wortlaut des § 214 Abs 2 spricht eher dagegen; beides steht unter „Auslegung“.

## Umkehrschlüsse

Jedes `nein` und `false` ist darauf durchgesehen, ob das Gesetz die Sache wirklich verneint. `offen` sind deshalb unter anderem: der Steuerberater ohne Verteidiger und seine Akteneinsicht, Befugnisse der Behörde, die § 196 Abs 4 nicht nennt, der Antrag auf Verfolgung nach verneintem Anfangsverdacht, die Diversion von Jugendlichen vor 2016, der Antrag auf Einstellung ohne jeden Bericht, das Einschreiten der Polizei bei anderen Taten, die Beiziehung anderer Berufe, die Befugnisse nach § 99 Abs 1 vor dem 30. Dezember 2014, Begründung und Zustellung, wo § 210 nichts anordnet, die Sicherstellung für Geldstrafen vor 30. Dezember 2014 und andere Verschwiegenheitspflichten neben dem Abgabengeheimnis.

## Befunde

* **In Finanzstrafsachen entscheidet zuerst der Wohnsitz, sonst zuerst der Tatort;** nach einem Umzug können Staatsanwaltschaft und Gericht an verschiedenen Orten zuständig sein.
* **Die sechs Monate bis zum Antrag auf Einstellung wegen schwachen Verdachts beginnen mit dem ersten Bericht an die Staatsanwaltschaft, nicht mit den Ermittlungen.**
* **Auch Sachen, die nur die Geldstrafe sichern, können vor dem Urteil verwertet werden,** aber nur auf Antrag der Staatsanwaltschaft (§ 115e StPO).
* **Wer wegen Unzuständigkeit eine Einstellung oder einen Freispruch bekommt, hat das Verfahren der Finanzstrafbehörde weiter vor sich.**
* **Vor Gericht muss gegen Geld freigegeben werden, wo die Finanzstrafbehörde es nur darf.**
* **Der Erlag des Geldbetrags hebt eine Beschlagnahme nach § 207a nicht von selbst auf;** es braucht einen Antrag.
* **Seit 1. September 2025 reicht das übereinstimmende Verlangen der Angeklagten und Nebenbeteiligten nicht mehr, um die Öffentlichkeit auszuschließen.**

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module.

* **Stichtag für den Wohnsitz bei der Staatsanwaltschaft:** erste Befassung (nach den Materialien).
* **Letzter Tag der sechs Monate nach § 201:** `offen`.
* **§ 201, wenn es noch keinen Bericht gibt:** `offen`, beide Lesarten sind genannt.
* **Frist für die Anträge der Finanzstrafbehörde nach § 205:** 14 Tage wie beim Opfer.
* **Höhe des Geldbetrags nach § 207a, wenn mehreres zu sichern ist:** zwischen dem höchsten Einzelbetrag und der Summe `offen`.
* **Sicherung des Wertersatzes:** zulässig, dem Ausschussbericht folgend.
* **Unzuständigkeit, wenn auch die Behörde nichts mehr ahnden kann:** Freispruch nach § 259 StPO, der Rechtsprechung folgend; der Wortlaut steht daneben.
* **Eigentum anderer (§ 215 Abs 1 lit a):** nach dem Wortlaut jede vom Angeklagten verschiedene Person; die ältere Rechtsprechung nimmt Beteiligte aus.
* **Fristen der bei der Verkündung vertretenen Finanzstrafbehörde:** nach der StPO.

## Gesucht

OGH, VwGH und VfGH nach Norm zu jedem Paragraphen; Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Keine Treffer zu §§ 196, 198, 200a, 200b, 201, 202a, 205, 207, 211 und 219. Materialien: ErläutRV 874, 1960 und 2007 BlgNR XXIV. GP, AB 432 und ErläutRV 896 BlgNR XXV. GP, ErläutRV 110 und 2598 BlgNR XXVII. GP, AB 16 und ErläutRV 129 BlgNR XXVIII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok. 15 Os 112/91 ist nur als Rechtssatz gelesen; das RIS liefert den Volltext nicht.

**Tage vor dem 1. Jänner 2008:** Funktionen mit einem Tag als Eingabe geben keine Antwort (`none`).

## Nicht enthalten

* Datenverarbeitung (§ 195 Abs 4), Durchführung der Verwertung (§ 90 Abs 2 sinngemäß), §§ 217 und 218, die Wiederaufnahme selbst (§§ 220 ff, Paket 12); mit Gründen in den Modulköpfen.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Neun Fragen sind neu.

## Prüfungen

Stand nach dem Einarbeiten des Reviews und dem Einmischen von main.

* **Build:** `lake build --wfail` aller Module, die `FinStrG.Geltung` importieren (498 Schritte): ohne Fehler und Warnung. Danach zwei Docstrings geändert, die betroffenen Module und die Fragen neu gebaut, ebenfalls mit `--wfail`.
* **Mutation:** nach dem Review für die geänderten Funktionen neu gelaufen, getötete von gültigen Mutanten: Geltung 3 von 3, GerichtZustaendigkeit 55 von 57, GerichtErmittlung 33 von 33, GerichtSicherung 8 von 10, GerichtUrteil 49 von 52. Die sieben Überlebenden sind gleichwertig: vertauschte Seiten von `Wertung.und` oder einer Summe, und in `rangtag` „vor“ statt „vor oder am selben Tag“, was denselben Tag ergibt. Die unveränderten Funktionen sind vor dem Review geprüft; dort waren alle Überlebenden gleichwertig.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`, `zitate.py` nur ein Zitat in `FinStrG/Schenkungsmeldung.lean`; beide Dateien ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, Zitate mit Auslassung von Hand.
* **Doppelte Satznamen:** keine neuen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
