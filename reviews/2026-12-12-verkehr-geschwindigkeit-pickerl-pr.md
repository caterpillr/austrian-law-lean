# Semantisches Review vom 12. Dezember 2026: Geschwindigkeit (StVO § 99 Abs 2d bis 2f, FSG §§ 7, 26) und Pickerl (KFG § 57a Abs 3, § 132 Abs 37), Fragen und Befunde

Reviewer: ein frischer, unabhängiger Reviewer (nicht der Autor des Pakets). Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3 (Prüfachsen 1 und 2, Meldekriterien, Berichtsformat), nach `AGENTS.md` Abschnitt 3 (Kernlogik-Regeln, Schnittstelle für Offen-Ausgänge, Wortlauttreue, Spannungen) und `CONTRIBUTING.md`. Die beiden früheren Review-Berichte (`reviews/2026-12-11-stvo-geschwindigkeit-grenzen.md`, `reviews/2026-12-10-kfg-pickerl-takt.md`) habe ich erst nach der eigenen Prüfung gegengelesen; ihre Funde sind eingearbeitet und werden hier nicht wiederholt.

## Gegenstand

* `AustrianLawLean/StVO/Geschwindigkeit.lean` (Kopf, Definitionen, Sätze, Schnittstelle für den Offen-Ausgang von `entziehungMitWertung`)
* `AustrianLawLean/Fragen/Geschwindigkeit.lean` (neu, sechs Fragen)
* `AustrianLawLean/KFG/Begutachtung.lean` (Takt, Fenster, Austauschplakette, Jahr 2027 nach Kalendertagen)
* `AustrianLawLean/Fragen/Pickerl.lean` (neu, fünf Fragen)
* `site/befunde.md` (zwei Punkte), `site/module.md` (zwei Zeilen), `site/build.py` (zwei Einträge in `FRAGEN_GRUPPE`), `stand.json`, `AustrianLawLean.lean`

Geänderte bestehende Definitionen: keine. In `StVO/Geschwindigkeit.lean` und `KFG/Begutachtung.lean` fallen nur Kopf- und Docstring-Zeilen weg oder um; `strafstufe`, `entziehung`, `schwererVerstossProbezeit`, `abstand`, `fenster`, `fristgerecht`, `naechsteMitAustauschplakette` sind inhaltlich unverändert.

## Werkzeuge und Quellen

* **Gesetzestexte:** § 99 StVO (`NOR40280099`), § 7 FSG (`NOR40236370`), § 26 FSG (`NOR40277412`), § 4 FSG (`NOR40277333`), KFG § 57a Abs 3 in der Fassung bis 18. Mai 2027 (`NOR40279590`) aus dem Zwischenspeicher; KFG § 57a (`NOR40279608`) und § 132 (`NOR40279611`) in der Fassung vom 1. Juni 2027 sowie VwGH-Rechtssätze zu `FSG §7` und `KFG 1967 §36` über `tools/ris.py` abgefragt (sechs Abfragen). Wortlaut von § 99 Abs 2d, 2e, 2f und 3 lit a, § 7 Abs 3 Z 3 und 4, § 26 Abs 2a, 3 und 4, § 4 Abs 3 und 6 FSG, § 57a Abs 3 alt und neu und § 132 Abs 37 Z 1 bis 5 KFG stimmen mit den Zitaten im Kopf überein.
* **Rechtsprechung:** Die Rechtssätze VwGH 2005/11/0023 (X01), 2002/11/0135 (X01), Ra 2018/11/0187 (L04), Ra 2024/11/0062 (Dokumentnummer `…L02`, ECLI `…L01`), Ra 2025/11/0097 (L03) und Ra 2016/02/0045 (L01) stehen wörtlich im RIS; die Zitate im Kopf sind richtig gekürzt. Die Materialien (581 d.B. XXVIII. GP) habe ich nicht nachgelesen.
* **Lean:** nichts gebaut; Beweise nicht neu gelaufen. Ich habe jede Aussage der Sätze mit Zahlen in beide Richtungen nachgerechnet (siehe unten).

## Gesamturteil: übernehmen mit zwei Korrekturen in der Aussage und einigen Ergänzungen

Der Code ist richtig. Ich habe keinen Fund der Klasse 1. Alle Schwellen und Richtungen stimmen (`<` für „mehr als“ überall; 30, 40/50, 60/70, 80/90 und 20/40 beidseitig abgesichert; Takt 3-2-1 gegen 4-2-2-2-1; Fenster −3/0, −1/+4, −4/0). Die Prosa zu Wertung und Annahme 4 ist nach dem früheren Review sauber. Die Schnittstelle (`Verfeinerbar`, `entziehungMitWertung_monoton_exakt`, `entziehungMitWertung_offen_gdw`) ist vorhanden und entspricht der Vorgabe in AGENTS.md.

Zwei Stellen in `KFG/Begutachtung.lean` behaupten oder rechnen mehr, als der Wortlaut hergibt (Fund 1 und 2).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 5, Klasse 4: 8.

## Was geprüft wurde und stimmt

* **Strafstufen:** `strafstufe`, `schwelle2e`, `schwelle2f` gegen § 99 Abs 2d (mehr als 30), 2e (mehr als 40 / 50), 2f (mehr als 60 / 70). `strafrahmen` Beträge und Untergrenze von Abs 3 (keine) stimmen. Abs 2f steht im Wortlaut von Abs 3 lit a nicht in der Verweisliste; für das Modell ohne Folge.
* **Entziehung:** § 26 Abs 3 Z 1 (ein Monat), Z 2 (mehr als 60 / 70: mindestens drei Monate), Satz 2 (Wiederholung binnen vier Jahren: drei Monate, bei Qualifizierung in einem der beiden Fälle sechs Monate: `qualifiziert || frueherQualifiziert`), Abs 2a (sechs Monate), Vorrang der Z 3 und des Alkohols nach dem Klammersatz von Abs 3. Rechenproben: 61 km/h Ortsgebiet erstmalig drei Monate, 45 km/h mit früherer unqualifizierter Z-4-Übertretung drei Monate, mit qualifizierter sechs (`raser_81_im_ortsgebiet`); alle stimmen.
* **Richtungstests:** `mehr_ueberschreitung_nie_mildere_stufe` (Rang sinkt nie), `schneller_nie_kuerzer`, `vorgeschichte_nie_kuerzer` (keine ≤ unqualifiziert ≤ qualifiziert), `messung_nie_kuerzer` (ungemessen ≤ gemessen) sind richtig gerichtet; die Hypothesen (kein Alkohol, keine frühere Z 3) stehen im Docstring. `fix 1` gegen `max n p` für `mindestens n` rechnet `ausgesprocheneDauer` richtig.
* **Gleichlauf:** `entziehung_nur_mit_abs2e`, `gemessen_entziehung_gdw`, `z3_immer_abs2f`, `erstmalig_dauer_gdw` entsprechen dem Wortlaut (Z-4-Schwellen sind die des Abs 2e; Z-3-Schwellen liegen darüber).
* **Wertung und Schnittstelle:** `entziehungMitWertung` ohne Voreinstellung, mit eigenem Offen-Ausgang; Feststehendes (Alkohol, über der „jedenfalls“-Schwelle) schlägt Offenes. Die Ordnung der Instanz `Verfeinerbar ErgebnisMitWertung` und `entziehungMitWertung_monoton_exakt` stimmen mit der Definition überein; Exaktheit gilt, weil `offen` genau dann entsteht, wenn `entziehung` und `entziehungZ3` verschieden ausgehen.
* **Fragen Geschwindigkeit:** 90 − 50 = 40, 71 − 30 = 41, 180 − 130 = 50, 201 − 130 = 71, 225 − 130 = 95 > 90, 140 − 100 = 40 und 141 − 100 = 41. Alle Antworten folgen aus den Sätzen; die Wertung ist jeweils genannt.
* **Takt (Pickerl):** Jahre 3, 5, 6, … bis 10 (sieben) gegen 4, 6, 8, 10 (vier); `begutachtungsjahr_alt_pkw`, `begutachtungsjahr_neu_pkw`, `neu_drei_jahre_spaeter` (ab der vierten Begutachtung, alt n + 3, neu n + 6), `anzahl_alt_pkw`, `anzahl_neu_pkw`, `drei_weniger` ab Jahr 9 (alt 6, neu 3), 15 Jahre 12 gegen 9.
* **Fenster:** alt Z 1 und Z 2 (−3, 0), Z 3 bis 5 (−1, +4), neu alle (−4, 0). `nachfrist_entfaellt`, `fenster_*`, `neu_vorher_mindestens_alt` stimmen mit dem dritten Satz in beiden Fassungen überein.
* **Austauschplakette:** `naechsteMitAustauschplakette` (nie begutachtet: Jahr 4; sonst `min (j + 2) 10`, ab dem zehnten Jahr j + 1), `austausch_lohnt` (k = 0 oder 2 bis 5; k = 2: Lochung 6, Austausch 7; k = 5: Lochung 9, Austausch 10; k = 6: beide 10), `uebergang_zaehlt_nicht_weiter` (k = 4: 9 gegen 8, k = 5: 10 gegen 9, sonst gleich) nachgerechnet.
* **Jahr 2027:** `Tag.vorNovelle` (vor dem 19. Mai), Februar bis Juli (alte Fristen), August bis Oktober (neue Fristen und Verlängerung bis inklusive November), Stichtag Jänner und Dezember 2026; `jaenner_2027_genau`, `stichtag_2026_unberuehrt`, `lesarten_nur_juli` und die Grenzen in `grenzen_der_uebergangsregel` stimmen mit § 132 Abs 37 Z 3 und der Lesart 3 überein.
* **Nebendateien:** Alle in `## Befunde` und `site/module.md` genannten Bezeichner existieren. `FRAGEN_GRUPPE` (`Geschwindigkeit`, `Pickerl`: 6) passt zu den Nachbarn.

## Klasse 1: verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Aussage und Prosa passen nicht zusammen, Lesart nicht gekennzeichnet

**1. `nachAustausch` behauptet, auch Satz 5 des § 132 Abs 37 Z 1 abzubilden; das tut sie nicht** (`AustrianLawLean/KFG/Begutachtung.lean`, Docstring und Definition von `nachAustausch` Zeile 610; `austausch_lohnt`, `austausch_beispiele`, `frage_austauschplakette`)

* *Behauptung:* Der Docstring sagt „§ 132 Abs 37 Z 1 Satz 3 und 4 (und Satz 5, wenn trotzdem zum gelochten Termin begutachtet wurde): das Jahr der nächsten Begutachtung nach dem Übergang“.
* *Tatsächlich:* `nachAustausch k = naechsteMitAustauschplakette (letzteAlt k)` rechnet immer ab der letzten tatsächlichen Begutachtung nach der alten Fassung. Satz 5 lautet: „Wird die Begutachtung trotzdem zu dem auf der Lochmarkierung … ersichtlichen Termin durchgeführt, so erfolgt die nächste … zwei Jahre nach dieser Begutachtung“. Die „letzte Begutachtung“ ist dann die beim Lochtermin, also `naechsteMitAustauschplakette (some (lochung k))`.
* *Gegenbeispiel:* Pkw mit Begutachtungen in den Jahren 3, 5, 6, 7 (k = 4), Lochung Jahr 8. Mit Austauschplakette, ohne Begutachtung im Jahr 8: Jahr 9 (`nachAustausch 4 = 9`). Wird im Jahr 8 trotzdem begutachtet: nach Satz 5 `min (8 + 2) 10 = 10`, im Modell nirgends berechnet. Ein Leser, der dem Docstring glaubt, liegt ein Jahr daneben. Die Frage `frage_austauschplakette` und der Befund `austausch_lohnt` („lohnt sich“) rechnen den Fall nicht an.
* *Vorschlag:* Den Klammersatz im Docstring streichen oder eine zweite Definition `nachAustauschTrotzdemBegutachtet k := naechsteMitAustauschplakette (some (lochung k))` samt Beispiel (`k = 4`: 10; `k = 0`: 5, `k = 5`: 10) ergänzen und in `## Befunde` und im Kopf erwähnen. Eine Zeile in der Frage: „Wenn Sie trotzdem im Jahr 8 hingehen, ist es Jahr 10.“

**2. Die Fristverlängerung bis November 2027 wird auch Fahrzeugen nach Z 1 und Z 2 zugesprochen, ohne dass das als Lesart gekennzeichnet ist; das Ergebnis ist `ja`, nicht `offen`** (`AustrianLawLean/KFG/Begutachtung.lean`, `fristgerechtAmTag` Zeilen 733 bis 744, `august_bis_oktober_2027` Zeile 841, letztes Beispiel mit `.z1Kraftfahrzeug`; Annahmenliste im Kopf)

* *Wortlaut:* § 132 Abs 37 Z 3 Satz 2: „Für Fahrzeuge, deren Stichtag … in den Monaten August bis Oktober liegt, gilt für die Begutachtung im Jahr 2027 zusätzlich eine Fristverlängerung bis inklusive November 2027.“ Das Wort „Fahrzeuge“ unterscheidet nicht nach Z 1 bis 5.
* *Modell:* `fristgerechtAmTag` wendet die Verlängerung für jede `Kategorie` an. Ein Lkw (Z 1) mit Stichtag September darf nach dem Modell bis 30. November 2027 begutachtet werden, `fristgerecht2027 .z1Kraftfahrzeug ⟨2027, 9⟩ ⟨2027, 11, 30⟩ = .ja` für beide Lesarten. Nach der alten und der neuen Fassung hatte Z 1 nie eine Nachfrist (`z1_hatte_nie_nachfrist`); die Verlängerung wäre für Lkw ein Gewinn von bis zu zwei Monaten gegenüber beiden Fassungen. Die Übergangsregel ist ausdrücklich eine Folge der Änderung von Abs 3, und die Materialien begründen sie mit dem Wegfall der Nachfrist (Beispiel Stichtag Juni). Ob sie auch Lkw erfasst, sagt der Wortlaut nicht ausdrücklich.
* *Stand der Kennzeichnung:* Nur der Docstring von `august_bis_oktober_2027` sagt „nach dem Wortlaut („Fahrzeuge“) auch für Fahrzeuge nach Z 1 (Lkw)“. In der Annahmenliste, im Befund und in `site/befunde.md` steht es nicht; die Wertung `.ja` zeigt keine Unsicherheit.
* *Vorschlag:* Als Annahme (6) in den Kopf aufnehmen („Lesart: Die Fristverlängerung des Z 3 Satz 2 gilt für alle Fahrzeuge, auch für Z 1 und Z 2; die Materialien nennen nur die Nachfrist.“). Besser: die Reichweite als dritte Lesart in `LesartZ3` (oder einen eigenen Parameter) führen, damit `fristgerecht2027` für Z 1 und Z 2 in den Tagen nach dem Fensterende `offen` ergibt, mit einem Beispiel (Z 1, Stichtag September, 30. November 2027).

## Klasse 3: fehlende Abdeckung, Grenzen, Beispiele, Quellen

**3. Kein Abschnitt `## Spannungen` für den Unterschied zwischen Wortlaut und Rechtsprechung bei Z 3 lit a** (`AustrianLawLean/StVO/Geschwindigkeit.lean`, Kopf)

* *Befund:* Der Wortlaut der Z 3 lit a nennt „jedenfalls“ mehr als 80 km/h im Ortsgebiet und mehr als 90 km/h außerhalb. Der VwGH hat Z 3 schon bei 50 km/h über der Grenze im Ortsgebiet (2002/11/0135) und bei 67 km/h außerhalb (nach Ra 2018/11/0187, dort zu 99/11/0365) bejaht. `entziehung` (Annahme 4) gibt dort nach dem bloßen Wortlaut einen Monat (Z 4) oder nichts; `entziehungMitWertung` führt die Abweichung als Wertung. AGENTS.md Abschnitt 4 Punkt 8 verlangt für „Wortlaut allein geht anders aus als die Rechtsprechung“ einen Eintrag `## Spannungen`; der Kopf hat keinen, und `site/build.py` sammelt deshalb nichts.
* *Vorschlag:* Eintrag mit Art „Höchstgericht“ aufnehmen: **Wortlaut:** § 7 Abs 3 Z 3 lit a „jedenfalls“ (`NOR40236370`); **Rechtsprechung:** VwGH 2002/11/0135 und Ra 2018/11/0187 mit den Zitaten, die der Kopf schon hat; **Modell:** `entziehung` (Wortlaut) gegen `entziehungMitWertung` mit `.ja`, Satz `anwendung_vwgh_2002_11_0135`.

**4. Neuere Rechtssätze, die dasselbe tragen, sind nicht genannt** (`AustrianLawLean/StVO/Geschwindigkeit.lean`, Abschnitt `## Rechtsprechung`; `AustrianLawLean/KFG/Begutachtung.lean`, Abschnitt `## Rechtsprechung`)

* VwGH **Ra 2025/11/0136** vom 28. Juli 2026, Rechtssatz L01 (`ECLI:AT:VWGH:2026:RA2025110136.L01`): „die Aufzählung der Verhaltensweisen, die geeignet sind, besonders gefährliche Verhältnisse herbeizuführen … in § 7 Abs. 3 Z 3 FSG [ist] lediglich eine demonstrative (vgl. VwGH 14.10.2025, Ra 2023/11/0128, mwN)“. Das ist die unmittelbarere Stütze für die Lesart unter der „jedenfalls“-Schwelle als Ra 2024/11/0062 (ein „Wheelie“-Fall). Rechtssatz L03 derselben Entscheidung: Bei rechtskräftiger Bestrafung nach § 99 Abs 2 lit c StVO ist die Führerscheinbehörde an eine bestimmte Tatsache nach Z 3 gebunden; das gehört zu „Nicht modelliert“ (die Zeile zu § 99 Abs 2 lit c nennt es noch nicht).
* VwGH **Ra 2020/11/0229** (4. März 2021, L01): „Wheelie“ mit Sperrlinie und „erheblicher Geschwindigkeitsüberschreitung“ als Z 3 gewertet; die Suchabfrage im Kopf („Geschwindigkeitsüberschreitung besonders gefährliche Verhältnisse“, 2 Treffer) hat ihn geliefert, er ist nicht genannt.
* VwGH **Ra 2025/02/0050** (6. Mai 2025, L02) wiederholt zu `KFG § 36` den Rechtssatz Ra 2016/02/0045; er ist neuer und gehört neben den alten in den Kopf von `KFG/Begutachtung.lean`.
* *Vorschlag:* Ra 2025/11/0136 L01 als Hauptquelle der Lesart nennen (Ra 2024/11/0062 und Ra 2020/11/0229 als Anwendungsbeispiele mit Fahrmanöver), die anderen ergänzen. Das Label „Lesart“ bleibt für „Überschreitung samt Umständen unter der Schwelle“ richtig, wird aber besser gestützt. `stand.json` ändert sich nicht (Abfrage steht schon).

**5. Die Voreinstellung `technischGemessen := true` wirkt in den neuen Sätzen und Fragen unsichtbar** (`AustrianLawLean/StVO/Geschwindigkeit.lean`, `structure Umstaende` Zeile 281; `strafstufe`-/`entziehung`-Sätze mit `{}`: `autobahn_und_ortsgebiet_41_zu_schnell`, `entziehung_grenzen_ortsgebiet`, `entziehung_grenzen_ausserhalb`, `erstmalig_dauer_gdw`, `anwendung_vwgh_2002_11_0135`, `anwendung_vwgh_2005_11_0023`; `AustrianLawLean/Fragen/Geschwindigkeit.lean`)

* *Problem:* `{}` heißt „technisch gemessen, erstmalig, ohne Alkohol“. Die Docstrings sagen es zum Teil („technisch gemessen“), im Lean-Ausdruck steht es nicht. `entziehung .ortsgebiet 41 {}` ist ohne die Voreinstellung nicht lesbar; ein Leser, der `{ technischGemessen := false }` neben `{}` sieht, muss die Voreinstellung kennen. Nach AGENTS.md (Kernlogik-Regeln) bauen Berührungen den Bestand ab; der Zähler in `verify/bool_defaults.json` steigt hier nicht, sinkt aber auch nicht.
* *Vorschlag:* In den neuen Sätzen und Fragen `{ technischGemessen := true }` ausschreiben oder eine benannte Definition `def gemessenErstmalig : Umstaende := { technischGemessen := true }` verwenden. Die Voreinstellung der Struktur ersatzlos zu streichen, wäre die eigentliche Lösung, berührt aber `Faelle/Verkehrskontrolle.lean` und `Praxisfaelle/EntziehungMindestdauer.lean` und ist nicht Teil dieses Pakets.

**6. Zwei Sätze der Geschwindigkeits-Folgen haben kein Beispiel auf konkreten Daten mit Prognose** (`AustrianLawLean/StVO/Geschwindigkeit.lean`, `schneller_nie_kuerzer` Zeile 549, `vorgeschichte_nie_kuerzer`, `messung_nie_kuerzer`)

* *Problem:* Die drei Sätze quantifizieren über die Prognose `p`, aber kein `example` zeigt, dass `p` wirkt: bei `p = 8` ergeben 61, 81 und 91 km/h zu schnell (Ortsgebiet) alle `some 8`; 45 km/h (ein Monat, `fix`) bleibt bei jedem `p` ein Monat. Ohne Beispiel ist nicht sichtbar, dass die Sätze auch dort „weich“ gelten, wo `max` die Mindestdauer überstimmt.
* *Vorschlag:* Ein Beispiel `ausgesprocheneMonate (entziehung .ortsgebiet 45 {}) 8 = some 1 ∧ … 61 … 8 = some 8 ∧ … 81 … 8 = some 8` ergänzen.

**7. `andere_kategorien_unveraendert` und `neu_vorher_mindestens_alt` ohne Beispiel auf konkreten Daten** (`AustrianLawLean/KFG/Begutachtung.lean`, Zeilen 381 und 563)

* *Problem:* Beide Sätze sind allgemein bewiesen; `andere_kategorien_unveraendert` ist als „ausgewiesen“ gekennzeichnet, `neu_vorher_mindestens_alt` nicht. Kein Beispiel zeigt eine konkrete Rechnung.
* *Vorschlag:* Je ein `example`, etwa `faelligImJahr .bis18Mai2027 .z4Historisch 3 = 6 ∧ faelligImJahr .ab19Mai2027 .z4Historisch 3 = 6` und `fristgerecht .bis18Mai2027 .z3PkwMotorrad (-1) = true ∧ fristgerecht .ab19Mai2027 .z3PkwMotorrad (-1) = true` sowie für den Verlust danach `… 1 = true … false`.

## Klasse 4: Prosa, Namen, Kleinigkeiten

**8. `ab_jahr_zehn_jaehrlich` trägt einen falschen Namen** (`AustrianLawLean/KFG/Begutachtung.lean`, Zeile 258): Der Satz sagt „nach vier oder mehr Begutachtungen ist der Abstand ein Jahr“, nicht „ab dem Jahr 10“; nach der alten Fassung ist es schon ab der zweiten Begutachtung (Jahr 5) jährlich. Der Befund verbindet beides richtig, der Name nicht. Umbenennen (z. B. `ab_vierter_begutachtung_jaehrlich`) und `site/module.md`/Fragen nachziehen, soweit der Name dort steht (heute nicht).

**9. Die Überschrift des Befunds auf der Startseite ist weiter als der Satz** (`site/befunde.md`, Punkt „Zu schnell: Ohne besondere Umstände ist der Führerschein nur mit § 99 Abs 2e oder 2f StVO weg, und mehr Tempo macht es nie kürzer“): Der Satz `entziehung_nur_mit_abs2e` sagt, dass jede Entziehung, die `entziehung` aus der Geschwindigkeit ableitet, mit Abs 2e oder 2f zusammenfällt. Eine Entziehung aus anderen bestimmten Tatsachen (Wiederholung nach § 7 Abs 3 Z 14 und 15, siehe `FSG/Vormerksystem.lean`) oder aus dem Alkoholrecht ist damit nicht ausgeschlossen, und „mehr Tempo macht es nie kürzer“ gilt ohne Alkohol, ohne frühere Z 3 und bei gleicher Prognose. Der Fließtext sagt das; die Überschrift nicht. Vorschlag: „Aus der Geschwindigkeit allein folgt eine Entziehung nur bei § 99 Abs 2e oder 2f StVO, und mehr Tempo macht sie nie kürzer.“

**10. `unter_schwelle_keine_entziehung` nennt Annahme 4 im Docstring nicht** (`AustrianLawLean/StVO/Geschwindigkeit.lean`, Zeile 347): Der Docstring „gibt es aus der Geschwindigkeit allein keine Entziehung, gleich wie gemessen wurde und wie die Vorgeschichte ist“ ist richtig, braucht aber wie die anderen Sätze den Hinweis „nach `entziehung`, also unter Annahme 4; mit Umständen nach Z 3 siehe `entziehungMitWertung`“. Die Befund-Zeile im Kopf hat ihn.

**11. `schneller_nie_kuerzer` und Verwandte stützen sich auf eine Analogie, die hier nicht steht** (`AustrianLawLean/StVO/Geschwindigkeit.lean`, Befund „Mehr Tempo, nie kürzer“): „bei gleicher Prognose der Behörde“ setzt `ausgesprocheneDauer` voraus, deren Verlängerung über die Mindestdauer für Abs 2a und Abs 3 (außer Satz 2) nach dem Kopf von `FSG/Entziehung.lean` Analogie zum Rechtssatz Ra 2025/11/0054 ist (der nennt § 26 Abs 1 bis 3; die Verlängerung über „fixen Zeitraum oder Mindestzeitraum“ steht dort im Stammrechtssatz). Ein Halbsatz „(Prognose wie in `FSG/Entziehung.lean`, dort als Analogie gekennzeichnet)“ genügt.

**12. Die Antworten der Geschwindigkeits-Fragen sagen „weg“ und „zu entziehen“, ohne § 26 Abs 4 zu erwähnen** (`AustrianLawLean/Fragen/Geschwindigkeit.lean`, vor allem `frage_dreissiger_zone`, `frage_ortsgebiet_90` zweiter Teil): Nach § 26 Abs 4 Satz 1 FSG darf die Entziehung nach Abs 3 „erst ausgesprochen werden, wenn das Strafverfahren in erster Instanz durch Strafbescheid abgeschlossen ist“; der Kopf zitiert es, die Frage-Antworten nicht. „Ja, die Lenkberechtigung ist für einen Monat zu entziehen“ ist richtig, „der Führerschein ist weg“ der Frage ist zeitlich später. Ein Satz („nach dem Strafbescheid, § 26 Abs 4 FSG“) genügt. Ebenso fehlt ein Hinweis auf die Messtoleranz, wo „71 km/h gemessen“ steht (Kopf: nicht modelliert).

**13. `fristgerecht2027` drückt Lesart 3 nicht aus** (`AustrianLawLean/KFG/Begutachtung.lean`, Zeile 750 ff.; `frage_jaenner_2027`): Das Ergebnis `.nein` für Stichtag Jänner 2027 am 25. Mai 2027 gilt nur unter Annahme 3 (Fassung am Tag der Begutachtung); die Wertung zeigt `offen` nur für die zwei Lesarten des Z 3 Satz 1. Die Frage und `site/befunde.md` nennen die Annahme, sodass dies nur als Hinweis gilt: Wer `fristgerecht2027` allein liest, sieht die Annahme nicht. Ein Satz im Docstring von `fristgerecht2027` („`ja` und `nein` gelten unter Annahme 3; Annahme 3 ist hier nicht offen geführt“) genügt.

**14. „Pkw“ in Befunden und Fragen steht für die ganze Z 3** (`AustrianLawLean/KFG/Begutachtung.lean`, `Kategorie.z3PkwMotorrad`; Befunde und `AustrianLawLean/Fragen/Pickerl.lean`): Z 3 umfasst nach dem Wortlaut auch Zugmaschinen, selbstfahrende Arbeitsmaschinen, Anhänger bis 3 500 kg und landwirtschaftliche Anhänger über 40 km/h; Taxis, Rettungs- und Krankentransportfahrzeuge der Klasse M1 fallen unter Z 1. Der Docstring der Kategorie sagt „und weitere, also vor allem Pkw und Motorräder“, die Befunde sagen „Pkw“. Der Zusatz „Pkw (Z 3, ohne Taxis)“ an den ersten Stellen genügt.

**15. Veralteter Satz in `Faelle/Verkehrskontrolle.lean`** (nicht Teil des Pakets, aber vom Paket überholt; `AustrianLawLean/Faelle/Verkehrskontrolle.lean`, Abschnitt „Nicht modelliert“): „… und die Sonderregeln für 2027 nach § 132 Abs 37 Z 3 KFG“ steht dort noch als nicht modelliert, `KFG/Begutachtung.lean` modelliert sie jetzt (`fristgerecht2027`). Beim nächsten Berühren der Datei streichen oder auf das Modul verweisen.

## Zusammenfassung

| Klasse | Anzahl | Funde |
|---|---|---|
| 1 | 0 | – |
| 2 | 2 | 1 (`nachAustausch` und Satz 5), 2 (Fristverlängerung für Z 1 und Z 2 ungekennzeichnet) |
| 3 | 5 | 3 (Spannungen fehlt), 4 (neuere Rechtssätze), 5 (Voreinstellung `technischGemessen`), 6 und 7 (Beispiele) |
| 4 | 8 | 8 bis 15 |

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Klasse | Erledigung |
|---|---|---|
| 1 | 2 | Behoben. Der Docstring von `nachAustausch` nennt nur noch Satz 3 und 4. Neu ist `nachTrotzdemBegutachtet` (§ 132 Abs 37 Z 1 Satz 5, wörtlich zitiert) mit `trotzdem_begutachtet_beispiele` (k = 4: Jahr 10 statt 9; k = 0: 5; k = 5: 10; k = 6: 11). Der Fall steht jetzt im Befund zu `austausch_lohnt` und in der Antwort von `frage_austauschplakette`. |
| 2 | 2 | Als Lesart gekennzeichnet: neue Annahme (6) im Kopf von `KFG/Begutachtung.lean` (Verlängerung nach dem Wortlaut „Fahrzeuge“ für alle Kategorien, Materialien nur zur Nachfrist, für Lkw offen). Dazu ein Hinweis in den Docstrings von `august_bis_oktober_2027` und `fristgerecht2027`. Das Modell rechnet weiter nach dem Wortlaut. Die Frage geht als offene Frage in den PR-Text; die Entscheidung darüber bleibt dem Maintainer. |
| 3 | 3 | Keine Änderung, mit Begründung. Wortlaut und Rechtsprechung widersprechen sich hier nicht. Z 3 nennt die Fälle „insbesondere“, und die lit a nennt mit „jedenfalls“ eine hinreichende Schwelle, keine Untergrenze. Ra 2018/11/0187 und Ra 2025/11/0136 lesen sie genauso. Abweichen würde nur die Annahme 4 des Modells (`entziehung`), und die ist als Annahme gekennzeichnet; `entziehungMitWertung` führt den Rest als Wertung. Ein Eintrag unter `## Spannungen` würde einen Gegensatz behaupten, den es im Recht nicht gibt. |
| 4 | 3 | Teilweise behoben, nach eigener Abfrage im RIS (12. 12. 2026). Neu im Kopf von `StVO/Geschwindigkeit.lean`: Ra 2025/11/0136 L01, als wörtlich zitierte Hauptstütze der Lesart, und Ra 2020/11/0229 L01. Neu im Kopf von `KFG/Begutachtung.lean`: Ra 2025/02/0050 L02 (wiederholt Ra 2016/02/0045). Ra 2025/11/0136 L03 (Bindung an eine Strafe nach § 99 Abs 2 lit c) ist nicht aufgenommen: Die eigene Abfrage hat den Text nicht gefunden, und das Modul modelliert § 99 Abs 2 lit c nicht. |
| 5 | 3 | Keine Änderung am Bestand. Die Voreinstellung `technischGemessen := true` steht schon in upstream in `Umstaende`. Sie zu streichen, berührt `Faelle/Verkehrskontrolle.lean` und `Praxisfaelle/EntziehungMindestdauer.lean` und gehört in den Kernlogik-Abbau. Die neuen Beispiele (`prognose_beispiel`) schreiben die Voreinstellung aus, und die Docstrings der Grenzsätze sagen „technisch gemessen“. Kein neuer `Bool`-Default (Kernlogik-Gate: Bestand unverändert). |
| 6 | 3 | Behoben: `prognose_beispiel` (Prognose acht Monate: 35, 45, 61, 81 km/h; qualifizierte Vorgeschichte; ohne Messung). Im Befund „Mehr Tempo, nie kürzer“ verlinkt. |
| 7 | 3 | Behoben: je ein `example`, das `andere_kategorien_unveraendert` (Z 4 und Z 1) und `neu_vorher_mindestens_alt` (Pkw, ein Monat vorher, und der Verlust einen Monat danach) auf Daten anwendet. |
| 8 | 4 | Keine Änderung. `ab_jahr_zehn_jaehrlich` ist ein bestehender Name aus upstream, den dieses Paket nicht eingeführt hat. Eine Umbenennung würde bestehende Namen ändern, ohne dass sich die Aussage ändert. |
| 9 | 4 | Behoben: neue Überschrift in `site/befunde.md` und im Kopf („Aus der Geschwindigkeit allein folgt eine Entziehung nur bei § 99 Abs 2e oder 2f StVO, und mehr Tempo macht sie nie kürzer“). |
| 10 | 4 | Behoben: Der Docstring von `unter_schwelle_keine_entziehung` nennt Annahme 4 und `entziehungMitWertung`. |
| 11 | 4 | Behoben: Der Befund „Mehr Tempo, nie kürzer“ verweist für die Prognose auf `FSG.Entziehung.ausgesprocheneDauer`, wo sie als Analogie gekennzeichnet ist. |
| 12 | 4 | Behoben im Kopf von `Fragen/Geschwindigkeit.lean`: „Führerschein weg“ heißt „zu entziehen“, ausgesprochen erst nach dem Strafbescheid erster Instanz (§ 26 Abs 4 FSG); die Geschwindigkeiten sind festgestellte Werte, Messtoleranzen sind nicht modelliert. |
| 13 | 4 | Behoben: Der Docstring von `fristgerecht2027` nennt die Annahmen 3 und 6, die dort nicht offen geführt sind. |
| 14 | 4 | Behoben: Der erste Befund im Kopf von `KFG/Begutachtung.lean` sagt, dass „Pkw“ für die Fahrzeuge nach Z 3 steht (Taxis, Rettungs- und Krankentransportfahrzeuge unter Z 1); ebenso der Punkt in `site/befunde.md`. |
| 15 | 4 | Keine Änderung: `Faelle/Verkehrskontrolle.lean` gehört nicht zu diesem Paket. Ein Kandidat für einen späteren Nachtrag. |

Danach: die drei Module gebaut, Gate erneut gelaufen (siehe PR-Text).
