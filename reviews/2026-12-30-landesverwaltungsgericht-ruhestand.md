# Review: Altersgrenze und Amtsende der Landesverwaltungsrichter (Ktn, NÖ, Stmk, Tir), 30. 12. 2026

## Schritt 1 (nur Gesetzestext, vor dem Lesen des Codes)
| Frage | Antwort | Stelle |
|---|---|---|
| (a) Ktn, geb. 1. 1. / 31. 12. / 15. 6. 1960 | jeweils 31. 12. 2025; „65. Jahres nach dem Jahr ihrer Geburt“ entscheidet | Ktn § 21 Abs 5 |
| (b) NÖ, 15. 6. 1960 / 1. 1. 1960 | 31. 12. 2025 / 2024 oder 2025 (Vortag oder Geburtstag), offen | NÖ § 5 Abs 2 Z 1 |
| (c) NÖ, 8 Monate bedingt | kein Amtsende: Z 4 verlangt „nicht bedingt nachgesehene“; Schlussteil betrifft die bedingte Nachsicht der „Rechtsfolge der Verurteilung“, nicht der Strafe | NÖ § 5 Abs 2 |
| (d) NÖ, Wirksamkeit | frühestens mit der Enthebung („erst mit“); Datum der Enthebung nicht festgelegt | NÖ § 27 Abs 2, § 5 Abs 3 |
| (e) Stmk 1. 6. 1961 / Tir 1. 3. 1958 | 31. 5. oder 30. 6. 2026 / 28. 2. oder 31. 3. 2023; Text sagt nicht, was früher galt | Stmk § 34 Abs 2 Z 6, Tir § 31 |
| (f) Übergangsrecht | Ktn: keines zum Alter (§ 31, Art II betreffen es nicht). NÖ: § 38 lässt Pensions- bzw. DPL-Ruhestandsrecht weitergelten | Ktn § 31, NÖ § 38 |
Weitere Endgründe (Auflösung, Enthebung, Disziplinarerkenntnis, Tod, NÖ Z 3/4) können früher beenden, ändern (a) bis (e) sonst nicht.

## Befunde Klasse 1 (falsches Ergebnis oder falsche Aussage)
1. `NOeLVwG/Ruhestand.lean`, `endetDurchVerurteilung`, `bedingt_sechs_monate_offen`, `frage_noe_verurteilung_offen`: Text „die nicht bedingt nachgesehene Freiheitsstrafe sechs Monate übersteigt“ und Schlussteil „wenn die Rechtsfolge der Verurteilung bedingt nachgesehen wurde“. Code gibt bei rein bedingter Strafe `offen` statt `nein`. Kopf und Frage lesen den Schlussteil als Regel zur bedingten Strafe; er nennt die Rechtsfolge. Ebenso stützt `frage_noe_verurteilung_liste` „auch wenn die Strafe bedingt nachgesehen wurde“ zu Unrecht auf den Schlussteil (Ergebnis `ja` stimmt: Z 3 verlangt keine Strafe).
2. `NOeLVwG/Ruhestand.lean`, `ruhestandWirksam` (und Beispiel „bleibt das Jahresende maßgeblich“): § 27 Abs 2 knüpft an die Enthebung, § 5 Abs 2 Z 2 beendet das Amt mit ihr. Bei Enthebung am 30. 6. 2025 liefert der Code 31. 12. 2025; dafür gibt es keinen Text, die Pensionierung kann schon ab der Enthebung wirken.
3. `NOeLVwG/Ruhestand.lean`, Kopf „Altrecht“ und `ruhestandEndeAltrecht`: § 38 Satz 2: „kommen die Ruhestandsbestimmungen der DPL 1972 weiterhin zur Anwendung“. Der Kopf sagt, auch für die DPL-Gruppe gälten die Bestimmungen des Landesbeamtengesetzes. Der Docstring sagt, Altfälle fielen „nicht unter § 5 Abs 2 Z 1“; § 38 sagt das nicht (Satz 1 betrifft nur Pensionsrecht).
4. `KtnLVwG/Ruhestand.lean`, Kopf: „die Funktion gilt nur für Richter, die nach der heutigen Fassung ernannt sind“, weil Art II LGBl. 51/2025 „nicht gelesen“ sei. Art II steht in der Textdatei (Anl. 1) und regelt nur § 24 (Bezüge); § 21 Abs 5 gilt für alle. Die Einschränkung steht auch nicht unter „Nicht modelliert“.

## Befunde Klasse 2 (fehlende Bedingung, unmarkierte Lesart)
5. `StmkLVwG`, `TirLVwG`, Befunde, `frage_stmk_ende_offen`, `frage_tir_ende_offen`: Sie nennen als Vortag-Ergebnis 31. 5. 2026 bzw. 28. 2. 2023. Beide liegen vor `fassungBeginn`; dafür erklärt das Modul selbst die Rechtslage für ungelesen. Das Ergebnis ist nur unter der Annahme gleicher Altfassung richtig; die Annahme fehlt.
6. `NOeLVwG`, `ruhestandEnde`, `ruhestandEndeAm`, `ruhestandWirksam`, `frage_noe_ende_juni`: Folgt man dem Modul (§ 38 kann Z 1 verdrängen), fehlt hier die Eingabe bzw. der Vorbehalt; `altrecht` wirkt nur in einer Nebenfunktion.
7. `NOeLVwG`, `Verurteilung`: „durch ein inländisches Gericht“ (Z 3 und Z 4) ist weder Eingabe noch unter „Nicht modelliert“.
8. `NOeLVwG`, `ruhestandWirksam`: „kann erst mit dem Zeitpunkt“ ist eine Untergrenze, der Code gibt den Enthebungstag als festen Wirksamkeitstag. Dass § 27 Abs 2 auch den Übertritt „von Gesetzes wegen“ nach Z 1 erfasst, ist nicht als Lesart genannt.

## Weitere Befunde
9. (3) `StmkLVwG`, Kopf und `fassungBeginn`: LGBl. 53/2026 wird Z 6 zugeordnet; § 44a Abs 7 setzt mit dieser Novelle nur „§ 34 Abs 2 Z 3“ in Kraft. Die Anmerkung steht am Ende von § 34 Abs 2.
10. (3) `StmkLVwG`, Quellen: „Eine amtswegige Versetzung …“ ist Satz 3, nicht „zweiter Satz“. Befund „die Behörde kann nicht von sich aus versetzen“ lässt „gemäß § 143 Stmk. L-DBR“ weg.
11. (3) `KtnLVwG`, Lesarten und Befunde: „Der Wortlaut entscheidet das nicht“ / „welcher Zähler richtig ist“, obwohl § 21 Abs 5 Jahre nach dem Geburtsjahr zählt und der Code fest 2025 gibt. „die Abs 5 verweist“ (K-DRG): Abs 5 verweist nicht darauf.
12. (3) `KtnLVwG`, `neujahr_zaehler_verschieden`: vergleicht den Vollendungstag mit dem Jahresende; `≠` gälte auch für den 15. 6. Der Satz zeigt keinen Unterschied der Zähler am 1. Jänner (dafür Jahre vergleichen) und prüft nur 1960.
13. (3) `StmkLVwG`, `TirLVwG`, letztes Beispiel: „nicht des Geburtsmonats“ bzw. „auch wenn der Geburtsmonat ein anderer ist“; im Beispiel ist der Monat der Geburtsmonat (März, November).
14. (3) `Fragen`, `frage_ktn_kein_geburtstag`: Docstring nennt 1. 1. 1960, der Satz prüft 15. 6. 1960.
15. (4) Alle vier Köpfe: „der Leser hat den Auftrag bisher nicht beantwortet, siehe RIS-WANT.md“ ist interner Ablauf, die Datei liegt nicht im Repo. `ruhestand_am_jahresende`, `ruhestand_jahr_eq` sind `rfl`, nicht so ausgewiesen. Ktn und NÖ geben auch Amtsenden vor Errichtung des Gerichts (z. B. Geburtsjahr 1940).

Ergebnis: 4 Befunde der Klasse 1, 4 der Klasse 2, 7 weitere.
