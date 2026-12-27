# Zweitlesung FSG Paket 2 (§§ 5 bis 14 samt § 11a), Zweig fsg-2

Geprüft ist nur `git diff main...fsg-2`, lesend. Nichts gebaut, nichts geändert.

**Ergebnis:** K1: 0, K2: 7, K3: 6, K4: 8.

## Befunde

### K2: unehrliche Typen, Umkehrschlüsse, Widersprüche

**K2-1 Stichtage fehlen (derselbe Fehler wie K2-1 bei Paket 1)**
`AustrianLawLean/FSG/Antrag5.lean:10`, `Mindestalter6.lean:12`, `Gesundheit8.lean:8`, `Fahrpruefung10.lean:10`, `Fuehrerschein13.lean:11`, `Fahrpruefungsverwaltung.lean:9`, `Zuverlaessigkeit7.lean:104–253`.
Gelesen ist die Fassung vom 27. 12. 2026. Die Funktionen antworten aber für jedes Datum. In `Zuverlaessigkeit7` hat nur `bestimmteTatsache` eine Schranke (1. 9. 2021); `z1` bis `z13` haben keine.
Normtext (§ 43 FSG, Inkrafttreten): § 7 Abs 3 in der Fassung BGBl. I Nr. 154/2021 ab 1. 9. 2021 (Abs 32), Z 10 ab 1. 8. 2021 (Abs 31). § 8 Abs 2a und 3a sowie § 11a Abs 6 in der Fassung BGBl. I Nr. 121/2022 ab 1. 8. 2022 (Abs 33). § 5 Abs 1, § 11a, § 7 Abs 7 und 8, § 11 Abs 6, § 14 Abs 1a in Fassungen ab 1. 9. 2019 bzw. dem Tag nach der Kundmachung (Abs 27). § 6 Abs 2 ab 1. 3. 2017 (Abs 25). § 5 Abs 2, § 6 Abs 1 ab 1. 1. 2016 (Abs 23).
Folge: zum Beispiel antwortet `stempelgebuehrPflicht`, `fahrschuleZuLoeschen` oder `z3a` (80/90 km/h) für Zeiten vor der gelesenen Regel.
Vorschlag: je Funktion `FSG.Stichtag.seit` mit dem Datum aus § 43 (Datum je Norm nachlesen), davor `offen`; Grenzfallsatz dazu.

**K2-2 § 9 Abs 2: `beobachtungsfahrtAnzuordnen` sagt `nein`, obwohl eine Beobachtungsfahrt anzuordnen ist**
`Gesundheit8.lean:95`, Satz in `:219` (`.ja .ja = .nein`), Ausnahme in `:68`.
§ 9 Abs 2: „Wenn das ärztliche Gutachten eine Beobachtung des zu Begutachtenden beim Handhaben von Betätigungsvorrichtungen eines bestimmten, für den Ausgleich einer Körperbehinderung umgebauten Kraftfahrzeuges erfordert, ist vor Erstellung des ärztlichen Gutachtens eine Beobachtungsfahrt anzuordnen; …“
Die Funktion bildet nur § 8 Abs 2 Satz 2 ab. Ihr Name verspricht aber die ganze Frage. Wer eine sichere Entscheidung hat und ein Umbaufahrzeug braucht, bekommt `nein`. § 9 Abs 2 steht als nicht modelliert, obwohl er berechenbar ist.
Vorschlag: zweiten Eingang `umbauBeobachtungErforderlich` mit `oder` verknüpfen, `@key p9/abs2`, Satz `.ja .nein umbau=.ja = .ja`.

**K2-3 § 13 Abs 1, 2 und 7: vorläufiger Führerschein beim Berufskraftfahrer-Lehrling unter 18**
`Fuehrerschein13.lean:75` (`vorlaeufigFuerKlasse`), `:95` (`vorlaeufigBerechtigt`).
§ 13 Abs 7: „Bei Lehrlingen für den Beruf „Berufskraftfahrer“, die gemäß § 6 Abs. 5 Z 3 die praktische Fahrprüfung für die Klasse C vor dem vollendeten 18. Lebensjahr ablegen, gilt die Lenkberechtigung nicht mit bestandener Fahrprüfung als erteilt, sondern darf erst nach Vollendung des 18. Lebensjahres erteilt werden.“
`vorlaeufigBerechtigt` kennt diese Bedingung nicht und sagt für die Klasse C `true`. `beiBehoerdeAbholen` und `Pruefung.giltAlsErteilt` kennen den Fall.
Vorschlag: Parameter (oder Eingang aus `giltAlsErteilt`), dann `false`; Satz dazu.

**K2-4 Zweites Alkoholmodell, das anders antwortet**
`Mindestalter6.lean:42` (Lesart), `:120`, `:126`; `StVO/Alkohol.lean` (kein Feld für Klasse F oder Ausbildungsfahrt).
§ 6 Abs 3: „Bewerber um eine Lenkberechtigung dürfen bei Fahrten, die sie im Zuge ihrer Ausbildung durchführen, ein Kraftfahrzeug nur in Betrieb nehmen und lenken, wenn der Alkoholgehalt des Blutes nicht mehr als 0,1 g/l (0,1 Promille) oder der Alkoholgehalt der Atemluft nicht mehr als 0,05 mg/l beträgt. Diese Bestimmung gilt ebenfalls für Besitzer einer Lenkberechtigung für die Klasse F bis zur Vollendung des 20. Lebensjahres.“
Ein 19-Jähriger mit Klasse F und 0,3 ‰ verstößt nach `verletztAlkoholGrenze`; `StVO.Alkohol.stufe` sagt `keinVerstoss`, ohne unter „Nicht modelliert“ darauf hinzuweisen.
Außerdem ist die Lesart „alle Kraftfahrzeuge“ fest verdrahtet, ohne die andere Lesart und ohne Satz zum Unterschied. Die Frage `frage_traktor_alkohol` (Privatfahrt, „Ja.“) nennt die Lesart nicht; `site/befunde.md` nennt sie.
Vorschlag: in `StVO.Alkohol` einen Hinweis oder Eingang ergänzen; Lesart in der Antwort nennen („nach unserer Lesart“) oder einen Theoremunterschied zeigen.

**K2-5 `site/befunde.md:424`: falsche Verallgemeinerung zum Ausbildungsbeginn**
„Für andere richtet sich der Beginn nach dem Mindestalter der Klasse, sechs Monate davor.“
§ 6 Abs 2: „… dürfen unbeschadet der Bestimmungen des Abs. 5, des § 18 Abs. 1, des § 18a Abs. 4 und des § 19 Abs. 1 frühestens sechs Monate vor Vollendung …“
Für AM (zwei Monate), L17 und A2 mit 16 gilt das nicht; das eigene Modell (`beginnMonate`) rechnet so.
Vorschlag: „Für die meisten anderen sind es sechs Monate vor dem Mindestalter; für Moped (AM), L17 und einzelne Motorradfälle gelten eigene Zeiten.“

**K2-6 § 8 Abs 5: Rechtsprechungsqualifikation weggelassen**
`Gesundheit8.lean:37–44`, `DiagrammBefristung.lean`.
§ 8 Abs 5 sagt „durch den Ablauf einer Befristung erloschen“. Der zitierte Rechtssatz VwGH 2008/11/0068 (`…X02`) beschreibt Abs 5 für das Erlöschen durch „Ablauf einer aus gesundheitlichen Gründen verfügten Befristung“. Im Modell und Baum gilt jede Befristung, also auch die gesetzliche Fünfjahresfrist der Klassen C/D (§ 17a Abs 2: „… darf nur für fünf Jahre erteilt werden.“). Der Wortlaut trägt das; die Spannung zum Rechtssatz ist aber nirgends genannt.
Vorschlag: Spannung eintragen (Wortlaut jede Befristung, Rechtssatz spricht von gesundheitlicher); Baum unverändert lassen.

**K2-7 `site/altersgrenzen.md:172`: Zeile liest sich, als beende der Führerschein die Grenze**
„Mit dem Führerschein für Traktoren (Klasse F) endet die 0,1-Promille-Grenze des Führerscheingesetzes …“
§ 6 Abs 3: „… bis zur Vollendung des 20. Lebensjahres.“
Vorschlag: „Haben Sie den Traktorführerschein (Klasse F), endet mit dem 20. Geburtstag die 0,1-Promille-Grenze …“

### K3: fehlende Prüfungen

**K3-1 Fristen-Seite: Gültigkeit der Theorieprüfung fehlt** (`site/fristen.md`)
§ 11 Abs 6 Satz 2 FSG (18 Monate Gültigkeit; `Pruefung.theorieGiltNoch`). Eine echte Verfallsfrist für Fahrschüler, im Paket (§ 11) berührt. Vorschlag: Zeile „Theorieprüfung gilt | 18 Monate | bestandene Theorieprüfung | … | Theorie neu ablegen“, freie Tage nach Wortlaut bzw. „nicht sicher“; `Uebersicht.lean` mit `wirkt_…`-Satz.

**K3-2 § 6: 29. Februar weicht ab und wird nicht getestet** (`Mindestalter6.lean:66`, `:114`)
`monateErreicht` rechnet Geburtsdatum plus Monate; `alterErfuellt` rechnet den Geburtstag (29. 2. → 28. 2.). Geboren 29. 2. 2008: Fahrschulbeginn B laut Modell erst am 29. 8. 2025; sechs Monate vor dem 18. Geburtstag (28. 2. 2026) ist der 28. 8. 2025. Gleich beim Lehrling (29. 8. statt 28. 8. 2024) und bei AM (29. 12. statt 28. 12. 2026).
§ 6 Abs 2: „frühestens sechs Monate vor Vollendung des … erforderlichen Mindestalters“.
Vorschlag: vom Geburtstag rückwärts rechnen oder die Abweichung als offen/Lesart nennen; Grenzfallsatz für den 29. 2.

**K3-3 § 8 Abs 3 Z 2: zweite Bedingung fehlt** (`Gesundheit8.lean:113`, `:123`)
„… dies gilt auch für Personen, deren Eignung nur für eine bestimmte Zeit angenommen werden kann **und bei denen amtsärztliche Nachuntersuchungen erforderlich sind**“. Eingang ist nur `nurFuerBestimmteZeit`. Vorschlag: zweiten Eingang oder `offen`, wenn die Nachuntersuchung nicht feststeht.

**K3-4 § 7 Abs 6: unmögliche Eingaben werden entschieden** (`Zuverlaessigkeit7.lean:273`)
„vorher begangene Handlungen der gleichen Art“: Daten in `fruehere`, die nach `neu` (oder nach `heute`) liegen, zählen als frühere Taten. Vorschlag: `offen` oder Filter; Satz dazu.

**K3-5 Rechtsprechung zu §§ 9, 10, 12, 13, 14 nicht gesucht** (Autorenbericht)
Kurze Nachsuche (Norm „FSG 1997 §10“ 6 Treffer, „§13 Abs2“ 2, „§14 Abs8“ 30). Einschlägig und in den Modulköpfen zu erwägen:
- VwGH Ra 2015/11/0019 (10. 6. 2015, L05): Absehen von der Theorieprüfung nach § 10 Abs 4 ist auf die genannten Fälle beschränkt (stützt `theorieAbsehen`).
- VwGH Ra 2020/11/0115 (11. 9. 2020, Beschluss): im Erteilungsverfahren kein Feststellungsbescheid über eine Erteilungsvoraussetzung.
- VwGH 2002/11/0111 (23. 5. 2003): Erlöschen durch Fristablauf allein nur bei befristeter Erteilung oder nachträglicher Befristung (passt zum Baum).
- VwGH 2001/11/0051 und 99/11/0243 zu § 13 Abs 1/2: nur Titel bzw. Anfang gelesen, vor Aufnahme ganz lesen.
Ein Widerspruch zum Modell ist mir darin nicht aufgefallen.

**K3-6 § 8 Abs 5: Rechtssätze und eine Lücke im LVwG-Zitat nicht benannt** (`Gesundheit8.lean:43`)
LVwG OÖ LVwG-653228/3/JP (ganz gelesen): Die Entscheidung sagt, nach Ablauf der Befristung (21. 6. 2024) sei über die Entziehung nicht mehr abzusprechen. Sie erörtert § 8 Abs 5 Satz 3 („… sind die Bestimmungen gemäß §§ 24 ff … sinngemäß anzuwenden“) nicht, obwohl die drei Monate bis 21. 9. 2024 liefen. Der Kopf stellt den Satz allgemein dar. Unerwähnt, aber einschlägig: VwGH 2001/11/0284 (Erlöschen trotz rechtzeitigen Antrags), Ra 2018/11/0018 (rechtliches Interesse bei Neuerteilungsverbot). Vorschlag: „Die Entscheidung erörtert Satz 3 nicht“ ergänzen, dazu eine Spannung.

### K4: Text

1. `DiagrammBefristung.lean:76` (und dot/svg): „Lag es nicht an Ihnen, dass …?“ ist eine doppelte Verneinung. Besser: „Konnte die Verlängerung ohne Ihr Verschulden nicht rechtzeitig erfolgen?“ oder „War die Verspätung ohne Ihre Schuld?“.
2. `Fuehrerschein13.lean:167`: „Klassen C bis DE1“. Eine Klasse DE1 gibt es nicht (D1E).
3. `Gesundheit8.lean:97–103`: Kopf und Name „Stempelgebühren“ sind weiter als § 8 Abs 2a: befreit sind nur die Schriften für das Gutachten und die Ausstellung des neuen Führerscheins. Im Docstring so sagen.
4. `site/befunde.md:423`: „nur in Österreich“ ergänzen um „und nur in der bisherigen Klasse, nicht nach einer Entziehung“.
5. `site/fristen.md`, Zeile „Nach Ablauf der Befristung weiterfahren“: „ein abweisender Bescheid beendet das früher“ fehlt.
6. `site/altersgrenzen.md`: die Lehrlingsgrenzen fehlen, sie gehören dazu (Vorschlag unten).
7. `site/fsg-befristung-diagramm.md`, „Was bewiesen ist“: „außer wenn der abweisende Bescheid erst am Tag der Fahrt ergeht“ ist für Laien unverständlich; kürzer: „Am Tag, an dem der abweisende Bescheid ergeht, kann der Baum vom Modell abweichen.“

8. `Fragen/FuehrerscheinMachen.lean`: Die Fragen zum Fahrschulbeginn, zum Traktor und zu den Prüfungsdaten nennen Österreich nicht. Vorgabe: Frage nennt das Land.

## Antworten auf die Fragen

**0) `@key` und Stand.** Die Tags passen zu den Funktionen, außer: § 9 Abs 2 (K2-2). `stand/` ist nach `check_sources.sh` in Ordnung; nichts verloren (auch keine Gruppe in `site/build.py`).

**1) Entscheidungsbaum § 8 Abs 5.** Jedes „Ja“ ist vom Text gedeckt: „giltNoch“ (Berechtigung besteht noch, nicht entzogen) und „weiter“ (erloschen durch Befristungsablauf, Antrag vor Ablauf, kein abweisender Bescheid, höchstens drei Monate, ohne Verschulden, Inland, entsprechende Klasse, keine Entziehung). Kein falsches „Ja“, kein K1. Die Untersuchung „vor Ablauf“ verlangt der Text nicht, nur den Antrag. Klassen C und D: der Text unterscheidet nicht, siehe K2-6. Eine gesetzliche Verlängerung nach §§ 17a, 18 ff. habe ich nicht im Einzelnen geprüft. Bestätigung: Abs 5 Satz 2 samt § 14 Abs 1, im Baum genannt. Rechtssätze: alle neun zur Norm gelesen; die weite LVwG-Trefferliste (56 Treffer in Volltextsuche, nicht 52) nur sechsmal stichprobenweise.

**2) § 7.** Jede Ziffer von Abs 3 Wort für Wort: stimmt (Tabelle). Abs 3 nicht abschließend: richtig `offen`. Abs 4: nur die Ausnahme Z 14/15 als Funktion, Wertung bleibt Eingabe: richtig. Abs 5: „mehr als fünf Jahre“ strikt, Wertung darf ältere Taten nehmen (2004/11/0139: auch getilgte Verwaltungsübertretungen; 2002/11/0227 dort verwiesen). Abs 6: Woche und zehn Jahre richtig, siehe K3-4. Abs 7: richtig. Kein Widerspruch zu `FSG.Entziehung` gefunden (Prognose ist dort Eingabe).

**3) § 6.** Alter wie `FSG.Mindestalter` und Altersgrenzen-Seite; Beginn sechs Monate (AM zwei Monate, § 18 Abs 1; A2/L17, § 18a Abs 4); Lehrlinge 16½/17/17 J 8 Mon; 0,1 ‰ bis zum 20. Geburtstag (genau 0,1 erlaubt). 29. Februar: K3-2. Lehrling-Berichtigung von `antragZulaessig` (neuer Parameter) ist richtig; die Zeile in `CORRECTIONS.md` passt.

**4) §§ 5, 8, 9.** Wohnsitz/185 Tage, Studium, Antragstellung und nächster Arbeitstag (Samstag offen) stimmen. § 8: Gutachten höchstens 18 Monate, Ausspruch, Kosten stimmen (K3-3, K4-3). Feststellungsbescheid: zwei Wochen, stimmt. Beobachtungsfahrt: K2-2.

**5) §§ 10 bis 14.** Theorie/Praxis, 18 Monate, Wiederholung, Prüfungsdauer, Löschung/Anonymisierung, vier Wochen, nur Österreich, Mitführen, Verlust, Umtausch, 15 Jahre: kein Widerspruch zum Wortlaut gefunden, außer K2-3; dazu die fehlenden Stichtage (K2-1).

**6) Seiten.** Fünf Fristen-Zeilen: Dauer und Beginn stimmen; K4-5, K3-1. Altersgrenzen-Zeile: K2-7. Drei „Leicht übersehen“-Punkte: K4-4, K2-5, Traktor stimmt (Lesart genannt). Lehrlingsgrenzen gehören auf die Seite; Vorschlag:
- „16½ | Verkehr | Lehrling zum Berufskraftfahrer: Fahrschule für B und C darf beginnen. | [§ 6 Abs 5 FSG]“
- „17 | Verkehr | Lehrling zum Berufskraftfahrer: Lehrfahrten und Theorieprüfung. | …“
- „17 Jahre 8 Monate | Verkehr | Lehrling zum Berufskraftfahrer: praktische Fahrprüfung; die Lenkberechtigung C wird erst mit 18 erteilt. | §§ 6 Abs 5, 13 Abs 7“

**7) Fehlerseite § 6 Abs 5.** BGBl. I Nr. 152/2005 Z 7 („§ 6 Abs. 4 entfällt.“) bestätigt; Z 6 änderte Abs 2, nicht Abs 5. Die Seite stimmt. Ob spätere Novellen Abs 5 angefasst haben, nicht erneut geprüft.

**8) Abdeckung.** `stellen.py --bericht`: 270 Stellen, 0 ohne Nennung; `--streng` 0 Fehler (18 Warnungen in Dateien außerhalb des Pakets). Gefundener berechenbarer Satz, der als nicht modelliert geführt wird: § 9 Abs 2 (K2-2). Stichproben der Verweise auf ältere Module (`gutachtenAktuell`, `tragtErteilung`, `gutachterNoetig`, `befristungsEnde`, `giltAlsErteilt`, `vorlaeufigGilt`, `feststellungsantragRechtzeitig`) rechnen das Genannte. Die übrigen Verweise (`Erteilung.pruefe/formVon/neuesGutachtenNoetig`, `Pruefung.zulassung…` usw.) sind vorhanden, nicht Wort für Wort nachgelesen.

**9) Fragen.** Vier Fragen, Antwort zuerst, kurz, Sätze decken die Antwort. Mängel: Traktor-Frage ohne Lesart (K2-4), Land fehlt (K4-8).

**10) Zitate.** `zitate.py` (online) für die neuen bzw. geänderten FSG-Dateien mit Zitaten (auch `Erteilung`, `DiagrammBefristung`) und die Fehlerseite: OK. Die unten zitierten Rechtssätze zu § 7 und § 5 gelesen, Gericht und Geschäftszahl stimmen mit dem Dokument überein.

**Weiteres.** Freie Tage in den Fristen: keine Abweichung zum Wortlaut gefunden. Übergang/Geltung: K2-1. Spannungen: keine eingetragen; vorzuschlagen sind K2-6 und K3-6.

## Wortvergleich

| Funktion (Zeile) | Stelle | Ergebnis |
|---|---|---|
| Antrag5: wohnsitzNachTagen (102), persoenlicherOrtGilt (109), wohnsitz (115), wohnsitzBeiStudium (124) | § 5 Abs 1 Z 1, Abs 2 | stimmt; Stichtag K2-1 |
| Antrag5: antragErlaubt (133), einbringen (150) | § 5 Abs 1, 1a | stimmt (Lesart zu 1a genannt) |
| Antrag5: erfasstRechtzeitig (160), neuPruefung (175), mitzuteilen (183), anfrageNoetig (191) | § 5 Abs 1, 4, 5, 7 | stimmt |
| Zuverlaessigkeit7: verkehrszuverlaessig (98), z1, z2 | § 7 Abs 1, Abs 3 Z 1, 2 | stimmt |
| z3a–z3e, z3 (136–162) | Z 3 lit a–e | stimmt |
| z4, z5 (Lesart), z6a, z6b, z7, z8, z9, z10, z11 (168–229) | Z 4–11 | stimmt |
| z12 (241), befundRechtzeitig (233) | Z 12, Abs 6 Satz 2 | stimmt |
| z13 (247), z14oder15 (253) | Z 13–15 | stimmt |
| bestimmteTatsache (260), zeitUndVerhaltenZaehlen (267) | Abs 3, 4, 5 | stimmt |
| wiederholt (273) | Abs 6 Satz 1 | stimmt; K3-4 |
| verstaendigungNoetig, eintragungBleibt, jedeEinzelneTat (285–295) | Abs 7 | stimmt |
| Mindestalter6: alterErfuellt, klasseAErfuellt, klasseFErfuellt (81–97) | § 6 Abs 1 | stimmt |
| beginnMonate, ausbildungAlterErfuellt (106–114) | Abs 2, 5 Z 1 | stimmt, außer 29. 2. (K3-2) |
| alkoholGrenzeGilt, verletztAlkoholGrenze (120–126) | Abs 3 | Zahlen stimmen; K2-4 |
| lehrfahrtAlterErfuellt, lehrlingPruefungAlterErfuellt (132–138) | Abs 5 Z 2, 3 | stimmt |
| Gesundheit8: militaerfeststellungGilt (90) | § 8 Abs 1 | stimmt |
| beobachtungsfahrtAnzuordnen (95) | § 8 Abs 2, § 9 Abs 2 | **Abweichung** K2-2 |
| gebuehrenfrei, stempelgebuehrPflicht, kostenersatzPflicht (98–109) | Abs 2a | stimmt; K4-3 |
| teilBeiBefristeterAnnahme (113), ausspruch8 (123) | Abs 3 | **Abweichung** K3-3 |
| auflageVerletzt, besteht, weiterfahrRecht, bestaetigungAuszustellen (129–152) | Abs 4, 5 | stimmt |
| ausgleichfahrzeugBereitzustellen, begleitungErfuellt, sachverstaendigerTeilnahmeErfuellt, angabenZuBerichtigen (157–182) | § 9 Abs 3–5 | stimmt |
| Fahrpruefung10: namenBekanntgebbar, schulungsnachweisEntfaellt, theorieAbsehen (103–119) | § 10 | stimmt |
| fahrpruefungBestanden, technischeZusatzkenntnisse, pruefungsfahrzeugZugelassen, fahrzeugGeeignet, praktischeVollstaendig (126–153) | § 11 Abs 1–4 | stimmt |
| verlaengerteFahrtUmfasst, minutenFuerKlasse, mitteilungen, wiederholungNachTheorie, unterstuetzungVerboten, aufKostenblatt (159–210) | § 11 Abs 4a–6b | stimmt |
| zustimmungNoetig, ausgleichfahrzeugBeizustellen, fahrzeugNachParagraf12 (215–227) | § 12 (Lesart) | stimmt |
| Fahrpruefungsverwaltung: zustaendig, ausRegisterErhoben, pruefdaten (78–135) | § 11a Abs 1–5 | stimmt |
| fahrschuleZuLoeschen, behoerdeZuAnonymisieren, statistikErlaubt (141–153) | Abs 6 | stimmt; Stichtag K2-1 |
| Fuehrerschein13: vorlaeufigFuerKlasse, vorlaeufigBerechtigt (75, 95) | § 13 Abs 1, 2 | **Abweichung** K2-3 |
| aushaendigendeStelle, ergebnisEingetragenRechtzeitig, neuZustellung, aenderungZustellung (86–131) | § 13 Abs 1, 3, 4, 6 | stimmt |
| zurNeuausstellungAbzuliefern, herstellungAufAntrag, beiBehoerdeAbholen (139–149) | § 13 Abs 5, 7 | stimmt |
| mitzufuehren, auszuhaendigen, auflageBeimLenkenVerletzt, ausgenommenVomMitfuehren, giltAlsAbhandengekommen, fuehrerscheinUngueltig, abzuliefernEwr (181–219) | § 14 | stimmt |
| Erteilung.antragZulaessig (neuer Parameter lehrling) | § 6 Abs 2, 5 | stimmt |

## Eigene Grenzbeispiele (von Hand gerechnet, mit dem Wortlaut verglichen)

| Modul | Beispiel | Ergebnis |
|---|---|---|
| Antrag5 | 185 Studientage ohne Wohnsitz: ja; 184: nein | stimmt |
| Zuverlaessigkeit7 | Tat 10. 6. 2021: am 10. 6. 2026 noch bestimmte Tatsache möglich, am 11. 6. 2026 nicht | stimmt |
| Mindestalter6 | geboren 10. 6. 2009, B: Beginn am 10. 12. 2026 ja, am 9. 12. nein; geboren 1. 5. 2007, Klasse F: Grenze gilt am 30. 4. 2027, am 1. 5. nicht | stimmt; 29. 2. siehe K3-2 |
| Gesundheit8 | Befristung und Antrag 15. 3. 2026: Weiterfahren am 15. 6. ja, am 16. 6. nein | stimmt |
| Fahrpruefungsverwaltung | Prüfung 31. 8. 2026: Fahrschule am 29. 2. 2028 noch nicht, am 1. 3. 2028 zu löschen | stimmt |
| Fuehrerschein13 | Aushändigung 10. 12. 2026: am 7. 1. 2027 gültig, am 8. 1. nicht | stimmt |
| Fahrpruefung10 | kein eigenes Datumsbeispiel gerechnet | offen |

## Prüfläufe

`stellen.py --streng` 0 Fehler; `hinweise.py` 0 Fehler (kein Hinweis zu FSG-Dateien); `zitate.py --offline` (geänderte Dateien) OK, 14 Dokumente ohne Zwischenspeicher (online nachgeprüft, siehe oben); `zitate_gate.py` 1500 Fehlzitate (Bestand 1581); `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` ohne Treffer. Arbeitsbaum unverändert, kein `.lake`.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate (Vorgabe). Grenzfälle sind von Hand gerechnet, nicht ausgeführt.
- Judikatur: 13 Abrufe `ris.py judikatur` (eine Vorgabe sagte 12, die andere 14), einmal davon irrtümlich mit `--text`. Danach nur noch einzelne Dokumente gelesen. VfGH nur eine eigene Suche (0 Treffer); VwGH zu § 7 Abs 4 und § 14 außer Abs 8 nicht eigens. Von den 30 Treffern zu § 14 Abs 8 nur Titel gesehen.
- „Nichts gefunden“-Vermerke der Autorensitzung nur stichprobenweise.
- §§ 17a, 18 ff. (Verlängerung C/D) nicht gelesen.
- § 18, § 18a nur in den für § 6 nötigen Sätzen (nach Modell und Autorenkopf), Unionsrecht (RL 2006/126) nicht nachgeprüft.
- Ältere Module nur in den oben genannten Stichproben.

## Erledigung

Alle 21 Befunde am Normtext nachgeprüft (§ 43 FSG und Fassungsvergleiche über das RIS); alle tragen.

| Befund | Erledigung |
|---|---|
| K2-1 | Stichtage je Norm aus § 43: § 5 Abs 1a und § 6 Abs 2 ab 1. 3. 2017, § 7 Abs 3 Z 3 ab 1. 9. 2021, §§ 278b bis 278g in Z 10 ab 1. 8. 2021, Registereinträge nach § 7 Abs 7 ab 1. 9. 2019 (jeweils Tatzeit), § 8 Abs 2a ab 1. 8. 2022, militärärztliche Feststellung ab 19. 1. 2013, § 11a Abs 6 ab 1. 8. 2022; davor `offen`. Wo sich das Ergebnis nicht geändert hat (§§ 8 Abs 5, 10, 13, 14), nur ein Satz im Modulkopf. Die Täuschungssperren nach § 11 Abs 6 rechnet `FSG/Pruefung` schon je Fassung. |
| K2-2 | `beobachtungsfahrtAnzuordnen` hat den Eingang für die Beobachtung am umgebauten Fahrzeug (§ 9 Abs 2), mit `@key`. |
| K2-3 | `vorlaeufigBerechtigt` rechnet über `FSG.Pruefung.giltAlsErteilt`; beim Lehrling unter 18 kein vorläufiger Führerschein für Klasse C. |
| K2-4 | Ein Modell: Hinweis in `StVO/Alkohol`, Lesart ‚alle Kraftfahrzeuge‘ in `FSG/Mindestalter6` genannt, Antwort und Befunde-Seite sagen ‚nach dem Wortlaut‘; Beispiel `fsg_klasse_f_alkohol_neben_stvo`. |
| K2-5 | Satz auf der Befunde-Seite mit den Ausnahmen (Moped, L17, einzelne Motorradfälle). |
| K2-6 | Spannung in `FSG/Gesundheit8` (VwGH 2008/11/0068), Hinweis unter dem Entscheidungsbaum. |
| K2-7 | Zeile auf der Altersgrenzen-Seite wie vorgeschlagen. |
| K3-1 | Zeile ‚Theorieprüfung‘ auf der Fristen-Seite (18 Monate), Satz `wirkt_theoriepruefung`, Test nachgezogen. |
| K3-2 | Vorwärts und rückwärts gezählt; gehen beide auseinander, `offen` (`fsg_beginn_schaltjahr`, `fsg_beginn_monatsende`). `antragZulaessig` rechnet in ganzen Monaten und ändert sich nicht. |
| K3-3 | Zweiter Eingang `nachuntersuchung`; ist sie nicht festgestellt, `offen`. |
| K3-4 | `wiederholt` zählt nur frühere Taten; Tat nach heute oder nur am selben Tag: `offen`. |
| K3-5 | VwGH Ra 2015/11/0019 in `FSG/Fahrpruefung10`. Ra 2020/11/0115 steht schon in `FSG/Erteilung`. VwGH 2002/11/0111, 2001/11/0051 und 99/11/0243 nicht gelesen und darum nicht aufgenommen. |
| K3-6 | Satz ‚Die Entscheidung erörtert Abs 5 Satz 3 nicht‘ und Spannung mit VwGH 2001/11/0284 und Ra 2018/11/0018. |
| K4-1 | ‚War die Verspätung ohne Ihre Schuld?‘, Bild neu erzeugt. |
| K4-2 | ‚DE(D1E)‘. |
| K4-3 | Docstring auf die Schriften für Gutachten und Führerschein eingeschränkt. |
| K4-4, K4-7 | Seitentexte wie vorgeschlagen. |
| K4-5 | ‚Ein abweisender Bescheid beendet das früher‘ in der Fristen-Zeile. |
| K4-6 | Drei Lehrlingszeilen auf der Altersgrenzen-Seite (`lehrling_berufskraftfahrer_grenzen`). |
| K4-8 | Die Fragen nennen Österreich. |

`CORRECTIONS.md`: keine neue Zeile. Die geänderten Ergebnisse betreffen nur Module dieses Zweigs; die Zeile zu `antragZulaessig` bleibt richtig.

### Mutation

`tools/mutiere.py -j 1`, nur die neuen und geänderten Definitionen samt `FSG/Erteilung` (`grundklasse`, `alleVoraussetzungen`, `pruefe`, `ergebnis`); nach dem ersten Lauf Grenzfall-Sätze ergänzt. Ungültige Mutanten zählen nicht.

| Modul | gültig | getötet | übrig |
|---|---|---|---|
| `FSG/Mindestalter6` | 34 | 33 | 1 |
| `FSG/Antrag5` | 12 | 12 | 0 |
| `FSG/Zuverlaessigkeit7` | 110 | 110 | 0 |
| `FSG/Fahrpruefungsverwaltung` | 8 | 8 | 0 |
| `FSG/Fuehrerschein13` | 12 | 12 | 0 |
| `FSG/Gesundheit8` | 31 | 29 | 2 |
| `FSG/Erteilung` | 22 | 19 | 3 |

Alle sechs Überlebenden sind gleichwertig:

* `Mindestalter6`: Aufrunden mit 10 statt 11 ergibt für alle vorkommenden Monatszahlen dieselben Jahre.
* `Gesundheit8`: vertauschte Argumente eines ‚und‘ in `gebuehrenfrei` (beide Gebührenfunktionen).
* `Erteilung`: die beiden letzten Zweige von `ergebnis` sind nicht erreichbar (‚nicht geeignet‘ und fehlender Ausspruch scheiden schon bei den Voraussetzungen aus).

### Offen

* Ob das Weiterfahren nach § 8 Abs 5 auch für die gesetzliche Befristung der Klassen C und D gilt und ob nach dem Ablauf noch entzogen werden kann: als Spannungen eingetragen.
* VwGH 2002/11/0111, 2001/11/0051 und 99/11/0243 sind nicht gelesen.
* Die neuen Zweige von `wirkt` (Altersgrenzen) und `dauer`/`beginn` (Fristen) wurden nicht mutiert; sie sind durch Grenzfallsätze und die Seitentests gebunden.

