# Zweites Review: Sozialbetreuungsberufe NÖ und Salzburg (29. 12. 2026)

Gegenstand: `NOeSBG/Zulassung.lean`, `SbgSBG/Zulassung.lean`, `Fragen/SozialbetreuungsberufeLaender.lean` (alle unter `AustrianLawLean/`), Befund in `site/befunde.md`. Texte: RIS-Gesamtfassungen vom 29. 12. 2026 (lokal). Kein Build, kein RIS-Abruf. Keine Rechtsauskunft.

## Befunde

1. **Klasse 1**, `NOeSBG/Zulassung.lean:156`, `SbgSBG/Zulassung.lean:175` (`darfFuehren`): `!ausbildung || !gesundheit` wird vor Alter und Vertrauen geprüft. So gibt eine 15-jährige Person ohne Ausbildung `offen`, ebenso `false true ⟨true,true,false⟩ .ja` (vorbestraft mit Prognose). § 17 NÖ: „darf nur von Personen geführt werden, die 1. das 18. Lebensjahr vollendet haben, 2. … gesundheitliche Eignung … besitzen“. Kein Übergangs- oder Anerkennungsweg ersetzt das Alter; Sbg § 30 Abs 2 bis 5 verlangt ausdrücklich § 23 Abs 1 Z 1 und 3. Auch `gesundheit = false` ergibt nur `offen`, obwohl §§ 15, 16, 21 NÖ die Eignung nicht ersetzen (so aber der Docstring).
   Kleinste Korrektur: Alter zuerst (`nein`), dann Vertrauen und Eignung (`nein`), erst dann die fehlende Ausbildung (`offen`). Ausnahmen nur, wo ein Übergangsrecht ohne diese Bedingungen gewährt (NÖ § 21 Abs 1 bis 3, Sbg § 30 Abs 1 und 7, nicht für das Alter): dort `offen` und im Docstring nennen. Beispiele anpassen.
2. **Klasse 1**, `SbgSBG/Zulassung.lean:39` und `:172`, Kopf „Berechtigung mit Lesart offen“, `darfFuehren_nie_ja`: § 23 Abs 1 sagt „sind Personen berechtigt, die 1. …, 2. … und 3. …“. § 26 Abs 1 Z 1 straft, wer die Bezeichnung führt, „ohne dazu gemäß § 23 Abs. 1 berechtigt zu sein“. § 23 Abs 1 ist also die Berechtigungsnorm. Wären die drei Bedingungen nicht hinreichend, ergäbe das Gesetz für niemanden eine Berechtigung. Für eine voll qualifizierte Person ist `offen` falsch. Das erste Review hat dasselbe gemeldet; die Ablehnung geht auf § 26 nicht ein.
   Kleinste Korrektur: `ja`, wenn alle drei feststehen; Eingabe `untersagt` (§ 24 Abs 2) ergibt `nein`; offene Prognose bei Verurteilung bleibt `offen`. Kopf, Befund in `site/befunde.md` und PR-Text nachziehen.
3. **Klasse 1**, `NOeSBG/Zulassung.lean:36` und `:127`, `SbgSBG/Zulassung.lean:36` und `:147`: „beide VwGH-Entscheidungen (95/08/0240, 84/03/0354) führen für einen Tag zu diesem Ergebnis“ bzw. „am Geburtstag `ja` … beide Lesarten … selbes Ergebnis“. Das ist falsch: 84/03/0354 (X01) sagt „Die Strafmündigkeit tritt erst am Tag NACH dem 14. Geburtstag ein“. Am Geburtstag gehen die Lesarten auseinander (`Grundlagen/Lebensalter`, Abschnitt Spannungen), nur am Vortag nicht.
   Kleinste Korrektur: auf § 903 Satz 1 ABGB und die Konvention `vollendetAmAnfang` stützen (VwGH 95/08/0240), den Satz „beide“ streichen, auch im PR-Text.
4. **Klasse 2**, `NOeSBG/Zulassung.lean:46` und Eingabe `ausbildung`: LVwG-AV-160/001-2021 entscheidet im Volltext mehr als Gleichheit. Ein Kurs einer Einrichtung ohne Bewilligung für den Standort, mit nicht ordnungsgemäß ernannter Prüfungskommission, ist keine Ausbildung nach § 11; die Untersagung war zulässig. Das ändert, wann `ausbildung = true` ist. „Er sagt nichts über … Ausbildungsumfang“ führt irre.
   Kleinste Korrektur: diesen Satz in den Kopf und in den Docstring von `darfFuehren` (Ausbildung = an bewilligter Einrichtung mit Abschlussprüfung).
5. **Klasse 3**, `SbgSBG/Zulassung.lean:71`: `mindestalter_einheitlich` entfaltet nur die Definition und steht als Schlüsselsatz; `strafe_gleich` und `fortbildung_halb` ebenso bloß ausgewiesen. NÖ Modultabelle nennt `altersErfuellt` (eine Definition) unter Sätzen.
6. **Klasse 3**, Fragen: `frage_sbg_strafe` beginnt mit „Offen“, bewiesen ist die Höchstgrenze 10 000 Euro. `frage_noe_heimhelferin_offen` nennt das Alter nicht. `frage_noe_getilgt` gilt nur „wegen dieser Verurteilung“. `frage_noe_fach_mit_18` fragt „Darf …?“, bewiesen ist nur `altersErfuellt`; nach Korrektur 1 an `darfFuehren` zeigen.
7. **Klasse 3**, Köpfe: bei der Fortbildung fehlt „mindestens“ (§ 14 NÖ). Sbg „sie steht nur im NÖ-Gesetz“ ist für alle Länder nicht geprüft (nur Salzburg § 2 sagen). NÖ „Ist die Verurteilung nicht fest (oder getilgt), steht die Prognose nicht von selbst entgegen“ ist unverständlich; gemeint: ohne Z 1 nie „nicht vertrauenswürdig“.
8. **Klasse 3**, Übersichtsseiten: `site/altersgrenzen.md` und `site/betraege.md` sind im Diff nicht ergänzt. Die vorbereitete Betragszeile (`UEBERSICHT.md`) braucht „ohne Berechtigung“ bei der Verwechslungsgefahr; `strafe_einrichtung_hoeher` belegt die 5 000 Euro nicht.

## Geprüft

| Punkt | NÖ | Salzburg |
| --- | --- | --- |
| Übergang, Inkrafttreten | §§ 21, 22 gelesen (Befund 1) | §§ 29, 30 gelesen; § 30 Abs 7 ohne Alters- und Vertrauensbedingung (Befund 1) |
| Fristende, Frühjahr 2020 | keine gerechnete Frist; Tilgung ist Eingabe | keine gerechnete Frist |
| Alter, Grenzen | 18/19/20/18 richtig; Tag des Geburtstags nach Konvention (Befund 3) | 18 richtig, ab 22. 7. 2025 |
| Stunden, Modulsummen | 100/40, 200/200, 1200/1200, 1800/1800; Anlagen 1 und 4 richtig | alle Stufen, fünf Modullisten Zahl für Zahl richtig |
| Fortbildung, Strafen | 16/32; 5 000 und 10 000 Euro, Tatbestände richtig | 16/32; 10 000 Euro richtig |
| Vertrauenswürdigkeit | „und“ richtig | „und“ richtig |
| Reichweite | nie `ja` („darf nur“) richtig; Z 4 unter „Nicht modelliert“ | nie `ja` falsch (Befund 2) |
| Zitate „…“ | § 17 Abs 1, § 18 Abs 4 stimmen | § 23 Abs 2 und 5 stimmen |
| Sätze nur aus Definition | `fortbildung_halb`, `strafe_einrichtung_hoeher` | `mindestalter_einheitlich`, `strafe_gleich`, `fortbildung_halb` |

## Erledigung

1. Behoben: Alter zuerst, dann (ohne Altausbildung) Eignung, Ausbildung und Vertrauenswürdigkeit mit `nein`. Neue Eingabe `altausbildung` (NÖ § 21 Abs 1 bis 3, Sbg § 30 Abs 1 und 7) gibt `offen`. Die Eingabe `ausbildung` bzw. `qualifikation` umfasst alle übrigen Wege.
2. Behoben: Salzburg gibt `ja`, wenn alle Voraussetzungen feststehen; neue Eingabe `untersagt` (§ 24 Abs 2); `darfFuehren_ja_nur` ersetzt `darfFuehren_nie_ja`.
3. Behoben: Der Satz über ‚beide‘ Entscheidungen ist ersetzt.
4. Behoben: Inhalt des Erkenntnisses LVwG-AV-160/001-2021 im Kopf.
5. bis 7. Behoben (ausgewiesene Sätze markiert, Modultabellen, Fragen, Wortlaut der Köpfe).
8. Übersichtszeilen setzt die Vorbereitung des Beitrags; Zeile zum Betrag präzisiert.

## Schlusskontrolle
**Klasse 1**, `SbgSBG.darfFuehren`: § 30 Abs 7 berechtigt Personen mit einer alten Heimhilfe-Ausbildung, ohne § 23 Abs 1 Z 1 (Mindestalter) zu nennen; Abs 2 bis 5 nennen ihn ausdrücklich. Unter 18 gab das Modell auch dort sicher `nein`. Behoben: bei der Heimhilfe mit Altausbildung `offen`; für die anderen Stufen zählt die Heimhilfe-Altausbildung nicht mehr. `sozialbetreuungSbg_ab` gilt ohne Altausbildung.
