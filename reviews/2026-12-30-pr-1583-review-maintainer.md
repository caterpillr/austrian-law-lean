# Review PR #1583: Vergabe-Nachprüfung OÖ, Tirol, Wien; Wald- und Weiderechte Vorarlberg, Tirol

Inoffiziell, keine Rechtsauskunft.

**Funde:** K1: 1 · K2: 1 · K3: 4 · K4: 5
**Vor dem Merge beheben:** K1-1, K2-1; dazu empfohlen K3-1 (Begründung oder Nachbau) und K3-3 (§ 18 Tirol nachweisen).

Die Fristenrechnung in den Modulen ist am Text ohne falsches Ergebnis. Die Fehler liegen in Frage und Fristenseite, also dort, wo Laien lesen.

## K1 (falsches Rechtsergebnis, versäumte Frist)

**K1-1: „Auf der Post: 15 Tage“ gilt nicht für die Direktvergabe.**
`site/beitraege/fristen/{OoeVergRSG,TirVergNG,WVRG}.md` (je erste Zeile); `AustrianLawLean/Fragen/VergabeNachpruefungLaender.lean:19-22`.
Oö § 4 Abs 2: „Bei der Durchführung einer Direktvergabe beträgt die Frist zehn Tage ab dem Zeitpunkt, in dem die Antragstellerin bzw. der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“ Ebenso Tirol § 10 Abs 2 und Wien § 19 Abs 2.
Wer bei einer Direktvergabe die Entscheidung per Post bekommt, liest 15 Tage und kommt am 11. bis 15. Tag zu spät. Die Frage `frage_oo_post_frist` antwortet mit „Ja … 15 Tage“ für einen Gemeindeauftrag und setzt still voraus, dass es keine Direktvergabe ist. Die Module rechnen richtig (`direktEnde`).
Vorschlag, Zeilen: „… (auf der Post: 15 Tage); bei einer Direktvergabe immer 10 Tage, ab dem Tag, an dem Sie davon wussten oder wissen konnten“. Frage: „… in einem Vergabeverfahren mit Ausschreibung (keine Direktvergabe) …“, Antwort mit einem Satz zur Direktvergabe. Prüfsummen nachziehen.

## K2 (unehrlich, unvollständig mit falscher Entwarnung)

**K2-1: Feststellungszeilen geben den Fristbeginn zu spät an und nennen den Ausschluss nicht.**
`site/beitraege/fristen/*.md`, je zweite Zeile: „Kenntnis vom Zuschlag oder Widerruf“, „6 Monate“.
Oö § 13 (sinngleich Tirol § 19 Abs 2, Wien § 29 Abs 2): „… Kenntnis erlangt hat oder Kenntnis hätte erlangen können.“ Die Frist kann also vor der tatsächlichen Kenntnis beginnen.
Tirol § 19 Abs 4: „Ein Antrag auf Feststellung nach § 18 Abs. 1 ist unzulässig, wenn der behauptete Verstoß im Rahmen eines Nachprüfungsverfahrens nach dem 3. Abschnitt hätte geltend gemacht werden können.“ Wien § 29 Abs 4 ebenso. Wer die 10 Tage versäumt, darf nicht auf die 6 Monate bauen. Für OÖ habe ich die entsprechende Stelle nicht gelesen.
Vorschlag: in der Textspalte „ab Kenntnis oder Kennenmüssen; nicht zulässig, wenn der Verstoß schon mit einer Nachprüfung geltend gemacht werden konnte“.

## K3 (fehlende Prüfung)

**K3-1: Anfechtung der Ausschreibung nicht gerechnet, obwohl der Baustein da ist.**
`OoeVergaberechtsschutz/Fristen.lean:77`, `TirVergabenachpruefung/Fristen.lean:85`, `WienVergaberechtsschutz/Fristen.lean:94` („eigene, rückwärts gerechnete Frist, hier nicht nachgebaut“).
Oö § 4 Abs 3: „… bis spätestens sieben Tage vor Ablauf der Angebotsfrist … eingebracht werden, sofern diese Frist mehr als 17 Tage beträgt“ (nicht elektronisch 22); Tirol § 10 Abs 3 und Wien § 19 Abs 3 gleich aufgebaut. `LandesVergabe.Nachpruefung.ausschreibungsEnde` rechnet genau das (17/22, Ausnahme Direktvergabe, freie Tage, Lesart minus 8). Der Grund trägt nicht. Vorschlag: je Land anschließen (Tirol: Fax zählt als elektronisch, auch die Aufforderung zur Teilnahme und Konzessionen).

**K3-2: Vorarlberg, Drei-Monats-Fristen und § 14 mit nicht tragendem Grund.**
`VlbgSAG/Ablosung.lean:95-96`: § 15 Abs 1 „binnen dreier Monate nach Rechtskraft der Ablösungsurkunde bei der Behörde zu erlegen“, § 8 Abs 7 „drei Monate nach Rechtskraft … fällig“. Beides ist mit `Grundlagen/Fristende` rechenbar; offene Verschiebung ergibt eine Spanne.
`Ablosung.lean:73`: § 14 Abs 2, das Übereinkommen über den Ablösungsbetrag „unterliegt der behördlichen Genehmigung, welche versagt werden kann“, wenn der Betrag einer Verschleuderung gleichkäme. Das ist die Frage „wer muss zustimmen“. „Wertung ohne Maßstab in Zahlen“ ist kein Grund, sie wäre eine `Wertung`-Eingabe. § 14 steht auch nicht unter „Fassung:“.

**K3-3: Tirol § 18 Abs 2 und 3 werden gerechnet, aber nicht nachgewiesen.**
`TirWWSG/Ablosung.lean:25,75,125`: `sperre = ja` ergibt `nein`, § 18 steht aber weder unter „Fassung:“ (also nicht in `stand/`) noch trägt eine Definition `@key …/p18/abs2`, `abs3`. Eine Novelle fiele nicht auf. Vorschlag: § 18 (`LTI40020915`) zitieren, unter Fassung führen, Schlüssel setzen. § 18 Abs 4 („können die Nutzungsrechte auch nur teilweise abgelöst … werden“) ist Ermessen; das so als Grund nennen.

**K3-4: Nach Fristablauf bleibt das Ergebnis bei unbekannter Ausnahme `offen`.**
`LandesVergabe/Fristkern.lean:110`: Z 2 mit `ausnahme = offen` liefert kein Ende. Kommt der Antrag nach der 30-Tage- oder Sechs-Monats-Frist, steht `nein` unabhängig von der Ausnahme fest (entweder gilt die Ausnahme oder die Frist ist versäumt). Vorsichtig, keine Gefahr.

## K4 (Text)

**K4-1: Befund zur Vergabe** (`site/beitraege/befunde/APneu.md`, zweiter Punkt): „nur 30 Tage“ ohne Beginn; „in manchen Fällen sechs Monate“ ist die Lesart des Satzes 2 und verschweigt, dass bei Z 2 auch nicht Verbliebene nur 30 Tage ab der Bekanntgabe haben. Vorschlag: „… nur 30 Tage ab der Mitteilung des Zuschlags … Wer nicht mehr dabei war, hat je nach Art des Verstoßes 30 Tage ab der Bekanntgabe oder, nach unserer Lesart, sechs Monate.“

**K4-2: Gemeinsamer Kern nennt die Ausnahme zu eng.** `Fristkern.lean:104,174` („für die Vergabe ohne vorherige Bekanntmachung“). Nur Oö § 16 Abs 10 verlangt „bei Durchführung eines Vergabeverfahrens ohne vorherige Bekanntmachung“; Tirol § 21 Abs 8 und Wien § 31 Abs 7 nicht. Die Länderdocstrings nennen den Inhalt der Ausnahme nicht („Abs 8“, „Abs 10“, „Abs 7“). Vorschlag: Kern neutral formulieren, je Land die Voraussetzungen nennen.

**K4-3: Fristenzeilen:** „nicht mehr nach dem Zuschlag“ ergänzen um „oder Widerruf“; in OÖ und Tirol „elektronisch oder per Fax“ (Oö § 4 Abs 1 „oder mittels Telefax“, Tirol § 10 Abs 1 „mit Fax oder sonst auf elektronischem Weg“).

**K4-4: Rechtsprechung in den Köpfen.** OÖ nennt keine Entscheidung, obwohl VwGH 2007/04/0148 (zu Oö VergRSG § 4 Abs 3) schon im gemeinsamen Rahmen steht. Für Wien liefert die Normsuche `WVRG 2020 §19`, LVwG, 9 Treffer (z. B. VGW-123/072/7698/2023, nicht gelesen), keiner ist genannt. Für OÖ liefert `VergRSG OÖ 2006`, LVwG, 1 Treffer (LVwG-840245/21/HW, zu § 12, nicht gelesen). Für Tirol ist LVwG-2023/S1/1681-5 genannt; `TVNG 2018` und `VergabenachprüfungsG Tir 2018` ergaben 0 (Abkürzung womöglich anders).

**K4-5: Frage zum Deckel** (`Fragen/WaldWeide.lean:33-37`): beginnt mit „Nein“ und endet mit „ob ‚soll‘ eine feste Grenze ist, sagt der Text nicht“. Vorschlag: „Nach dem Wortlaut grundsätzlich nicht.“

## Übersichtsseite Fristen: fehlende Zeilen (Vorschläge)

1. Verbliebene Bieter: 30 Tage ab Mitteilung des Zuschlags, damit der Vertrag noch aufgehoben werden kann (Oö § 16 Abs 9, Tirol § 21 Abs 7, Wien § 31 Abs 6).
2. Für den Zuschlag vorgesehener Bieter in OÖ und Tirol: 10 Tage für Einwendungen, sonst Verlust der Parteistellung (Oö § 6 Abs 3, Tirol § 13 Abs 3).
3. Andere betroffene Bieter: 10 Tage ab Bekanntmachung der Verfahrenseinleitung für Einwendungen (auch Wien § 22 Abs 3).
4. Nach K3-1: Anfechtung der Ausschreibung bis sieben Tage vor Ende der Angebotsfrist.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `antragsEnde` (3 Länder) | Oö § 4 Abs 1, § 3 Abs 1; T § 10 Abs 1, § 9 Abs 1; W § 19 Abs 1, § 18 Abs 1 | stimmt (10/15, Zuschlag/Widerruf); Beginn Übermittlung oder Bekanntmachung |
| `direktEnde` | Oö § 4 Abs 2; T § 10 Abs 2; W § 19 Abs 2 | stimmt |
| `einwendungsEnde` OÖ | § 6 Abs 3 Satz 1-3 | stimmt („sind … zu erheben“: kürzt) |
| `einwendungsEnde` Tirol | § 13 Abs 3 Satz 1-3 | stimmt („können“: offen) |
| `einwendungsEnde` Wien | § 22 Abs 3 | stimmt (Zuschlagsbieter ausgenommen) |
| `feststellungsEnde` | Oö §§ 13, 21a Abs 2; T §§ 19 Abs 2, 4 Abs 2; W §§ 29 Abs 2, 9 Abs 2 | Rechnung stimmt |
| `abs9Ende`, `abs7Ende`, `abs6Ende` | Oö § 16 Abs 9, 10; T § 21 Abs 7, 8, § 28 Abs 3, 4; W § 31 Abs 6, 7 | stimmt, siehe K3-4, K4-2 |
| `entscheidungNichtigerklaerung` | Oö § 20 Abs 1 (2 Monate); T § 23 Abs 1 (2 Monate); W § 24 (6 Wochen nach Einwendungsfrist) | stimmt |
| `entscheidungEinstweilig` | Oö § 20 Abs 2; T § 23 Abs 2; W § 27 Abs 2 (10/15 Tage) | stimmt (15 Tage ab erstem Einlangen, ausgewiesene Lesart) |
| `entscheidungFeststellung` | Oö § 20 Abs 3 (2 Monate); T § 23 Abs 3 (4 Monate); W § 30 Abs 2 (6 Wochen, Z 2-4, Abs 2, Z 5) | stimmt |
| `mutwillenstrafeImRahmen` | Oö § 21; T § 23 Abs 4; W § 17 Abs 1 | stimmt (1 %, 20 000; T Konzession 40 000; W ohne Verfahrensart, dort nicht eingeschränkt) |
| `notwendig`, `zulaessig` Vbg | §§ 2, 5 | stimmt, nie `ja` |
| `deckel`, `kapitalAusJahreswert` | § 8 Abs 3, 6 | stimmt (Lesart „soll“) |
| `verwendung` | § 15 Abs 2 | im Text gelesen; keine Abweichung gefunden |
| `notwendig`, `zulaessig` Tirol | § 26 Abs 1, 2, § 18 Abs 2, 3 | stimmt, siehe K3-3 |
| `wert`, `gegenleistungKapital` | § 27 Abs 2, § 29 | stimmt; Aufwertung seit 1914 ohne Index im Text, Grund trägt |

## Geprüft ohne Fund

* `stellen.py --streng` (sechs Module): 0 Fehler, 0 Warnungen. `stellen.py` gesamt: 0 Fehler. `hinweise.py`: 0. `zitate.py --offline`: OK. `kernlogik.py`: 0 harte Verstöße.
* Gesetzesnummer 20000606 auch bei Oö TanzG und Tir TAHV: Überschneidung nur bei § 9, dort im WVRG mit Dokumentnummer.
* Stichprobe behobener Funde (Unionsrechtsvorbehalt Wien; Zustelldienste; Postaufgabe und Zuschlag; COVID-Kopf; 15 Tage als Lesart; Ein-Prozent-Beispiele; Verhandlung vor Beginn; § 26 Abs 2 nur lit a; § 15 Zukauf; Frage Elementarereignis): alle im Code.
* `vorpruefung.py`: ein Hinweis (`feststellungsFrist` im Kern ohne Verlinkung), erledigt durch die Länderzeilen.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate.
* Inhalt der zitierten Entscheidungen (Ra 2018/04/0141, LVwG-2023/S1/1681-5, Ro 2022/07/0012, Ra 2026/07/0127, OGH-Entscheidungen): Abrufkontingent mit Normsuchen verbraucht. Die Angabe „keine Treffer“ für Vorarlberg nur beim VwGH mit einer geratenen Abkürzung nachgesehen (0); LVwG, VfGH, Justiz nicht.
* Übergangsrecht in den Novellengesetzen selbst (etwa LGBl. Nr. 77/2018), frühere Fassungen, Bundesrecht (BVergG 2018) im Vergleich.
