# Review vor dem PR: Stadtrechte Klagenfurt und Linz (`KrntKStR`, `OoeLinzStatut`, `Fragen/StadtrechteKrntLinz`)

Zweite semantische Gegenprüfung vom 2. Jänner 2027, zuerst blind (Text, Fragen, Signaturen), dann Diff. Kein Build, keine RIS-Abfrage;
Rechtsprechungsangaben nicht nachgeprüft. Klasse 1: falsches Ergebnis; 2: fehlende Bedingung oder irreführend; 3: Wortlaut, Doku,
unmögliche Eingaben; 4: Kleinigkeit. Keine Rechtsauskunft.

## Funde

| Nr | Kl. | Datei, Deklaration | Gesetzessatz (wörtlich) | Fund, Eingabe, Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Fragen` `frage_linz_stadtsenat_beratender_buergermeister`; `OoeLinzStatut/Gemeinderat.lean` `stadtsenat_acht_stimmen`, Befund 2, `stadtraete`; `site/beitraege/befunde/APstadtrechte-2-krnt-linz.md` | § 27 Abs 4: „In allen übrigen Fällen ist der (die) neu gewählte Bürgermeister (Bürgermeisterin) beratendes Mitglied des Stadtsenats und in die Gesamtzahl der stimmberechtigten Mitglieder … nicht einzurechnen; bei einem (einer) …, dessen (deren) Fraktion … ein Anspruch auf Vertretung im Stadtsenat zukommt, gilt das aber nur bis …“; § 28 Abs 1: Erhöhung nur, wenn die Fraktion „keinen Anspruch“ hat | Eingabe: direkt nachgewählter Bürgermeister (§ 27 Abs 2), Fraktion mit Anspruch, bisher nicht im Stadtsenat, anderer Fraktion als der Vorgänger. Er ist beratend, § 28 Abs 1 Satz 3 greift nicht: 3 + 4 = 7 Stimmen. Die Frage („direkt gewählt, nur beratend“) antwortet „Ja, acht“, der Befund „gleich ob … beratend“. Vorschlag: Frage, Befunde und Docstrings auf „beratend, weil seine Fraktion keinen Anspruch hat (§ 28 Abs 1)“ einschränken, § 27 Abs 4 unter „Nicht modelliert“ nennen. |
| 2 | 2 | `KrntKStR/Sitzung.lean` `stadtsenat_gleichstand_bgm`, `stadtsenatBeschluss`; `frage_klagenfurt_stadtsenat_gleichstand` | § 25 Abs 1: „Der Stadtsenat besteht aus dem Bürgermeister, dem Ersten und dem Zweiten Vizebürgermeister und vier Stadträten.“ | Die Belege `… 4 8` sind unmöglich: Stimmberechtigt sind in beiden Fällen höchstens sieben (Bgm + 6 oder 7 ohne Bgm). Ein Gleichstand 4:4 kommt nicht vor; `stadtsenatBeschluss .ja true true 50 100` ergibt `angenommen` (die Gemeinderatsfunktionen geben über 45 `offen`). Vorschlag: Beispiele mit 3 von 6, `anwesend > 7` ergibt `offen`. |
| 3 | 2 | `OoeLinzStatut/Gemeinderat.lean` `sitzungAufVerlangen` | § 15 Abs 3: „Wenn dies von mindestens 15 Mitgliedern … oder von der Landesregierung … schriftlich verlangt wird, ist der (die) Bürgermeister … verpflichtet, …“ | 14 Mitglieder, keine Landesregierung, Sitzung am 2. Tag: `nein`. Es besteht keine Pflicht, also auch keine verspätete Sitzung; der Docstring erklärt dieses `nein` nicht (ohne Form dagegen `offen`). Vorschlag: im Docstring sagen, dass `ja` „Pflicht ausgelöst und eingehalten“ heißt, oder ohne Quorum `offen`. |
| 4 | 3 | `KrntKStR/Sitzung.lean` `stadtsenatBeschlussfaehigW` gegen `stadtsenatBeschluss` | § 64 Abs 3: „… so hat er kein Stimmrecht.“ | `anwesend` heißt in beiden Verschiedenes: ohne Stimmrecht zählt die Beschlussfähigkeit den Bürgermeister mit, die Abstimmung nicht. Wer 6 in beide gibt, erhält bei 3 Ja `abgelehnt`, richtig (5 Stimmen) `angenommen`. Im Docstring der Abstimmung sagen. |
| 5 | 3 | `umlaufGueltigW` | § 64 Abs 6: „hat der Bürgermeister kein Stimmrecht (Abs. 3), mit mindestens fünf Stimmen“ | Docstring „`ja` zählt alle Zustimmenden“: Bürgermeister ohne Stimmrecht und vier Stadträte ergäben 5 und `ja`, richtig `nein`. „alle zustimmenden Stimmberechtigten“ schreiben. |
| 6 | 3 | `einberufungVerlangt` | § 35 Abs 1: „… unter Vorschlag der Tagesordnung verlangen.“ | Docstring: „nicht geprüft (Eingabe, siehe Dateikopf)“, es gibt keine solche Eingabe. „Eingabe“ streichen. |
| 7 | 3 | `KrntKStR/Sitzung.lean` `vorlauf` | § 35 Abs 2: „mindestens eine Woche … vor der Sitzung“ | 168 Stunden sind eine Lesart (Zustellung Mo 4. 1. 15 Uhr, Sitzung Mo 11. 1. 9 Uhr: `nein`, nach Tagen gerechnet eine Woche). Bei Linz benannt, hier nicht; unter Annahmen nennen. |
| 8 | 4 | Kopf `KrntKStR/Sitzung.lean`, „Novelle LGBl. Nr. 72/2026“ | Art. III Z 10 fügt in § 64 Abs 4 „Abs. 2a mit Ausnahme des letzten Satzes,“ ein; Art. XIV nennt keinen Tag | Der Kopf sagt nicht, ob Abs 2a am 2. Jänner 2027 gilt. Ohne eigene Anordnung tritt ein Landesgesetz in der Regel nach der Kundmachung (19. November 2026) in Kraft (K-LVG nicht gelesen). Ausdrücklich „gilt nach der allgemeinen Regel bereits“ oder „offen“ schreiben. |
| 9 | 4 | „Nicht modelliert“ Klagenfurt und Linz | `verwandt.py` | Nicht genannt: Kärnten 10000138, 10000281 (Gemeindevolksbefragung), 20000944; Oberösterreich 20000351. |

## Grenzfälle, selbst gerechnet (übereinstimmend)

§ 37 K 24 bzw. 23 Anwesende; § 20 Abs 2 K 30 von 45; § 23 Abs 1 K Ende 4. 1.: bis 1. 2.; § 25 Abs 8 K bis 18. 1.; § 35 Abs 1 K ab 11;
§ 64 Abs 2 K 5 bzw. 6 Anwesende; Linz § 15 Abs 1 120 Stunden, § 15 Abs 3 bis 18. 1., § 18 Abs 1 ab 31, § 18 Abs 3 und 4 erste Sitzung 41,
zweite 31. Die übrigen Antworten in `Fragen` stimmen mit dem jeweiligen Satz überein.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1 (beratender Bürgermeister) | Frage, Befunde und Docstring auf den Fall des § 28 Abs 1 beschränkt; § 27 Abs 4 unter Nicht modelliert. |
| 2 (vier zu vier) | Mehr als sieben Stimmberechtigte ergeben `offen`; Beispiele und Frage mit drei zu drei. |
| 3 (Verlangen unter 15) | Ohne Verlangen nach § 15 Abs 3 `offen` statt `nein`. |
| 4 bis 7 | Docstrings ergänzt (Bedeutung von `anwesend` und `ja`, keine Eingabe für die Tagesordnung, 168 Stunden als Lesart). |
| 8 (Inkrafttreten LGBl. 72/2026) | Unverändert: der Kopf sagt, dass kein Tag genannt ist. |
| 9 (Verordnungen) | Unter Nicht modelliert genannt. |
