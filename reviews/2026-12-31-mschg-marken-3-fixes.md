# Markenschutzgesetz Paket 3: Nacharbeit zum Review

Zum Review `reviews/2026-12-31-mschg-marken-3-review.md`. Alle Punkte sind bearbeitet.

## Punkte

| Punkt | Ergebnis |
|---|---|
| K1-1 Rechnungslegungsklage hält die Frist ewig | behoben: `geldklageRechtzeitig` unterbricht nur bis zum Ende des Verfahrens (`verfahrenBeendet`), danach `offen`, nie `ja`; Beispiele letzter Tag, Tag danach, 2060 |
| K1-2 Auskunft des Mitarbeiters | behoben: `auskunft` erhält das Ergebnis von `pflichtenNach54` (`nach54`), dieses geht vor; `pflichtenNach54` verlangt die Entgelt begründende Verletzung; Sätze zu Wissen, Unwissen, offen |
| K1-3 gerechtfertigte Nichtbenutzung | behoben: `verfuegungNachAbs1` mit zwei Eingaben (Benutzung oder Rechtfertigung), § 33a Abs 1 und 2 |
| K2-1 Unterlassung bei andauerndem Eingriff | behoben: `ja`, RS0071360 (OGH 4 Ob 317/85, im Volltext gelesen) als Analogie aus dem Patentrecht; § 20 Abs 2 UWG gelesen |
| K2-2 dreißig Jahre gegen jeden | behoben: Eingabe `Taeterschaft` (RS0034393, RS0133754); für Schadenersatz gegen den Täter `ja`, für Entgelt, Gewinn und Rechnungslegung `offen`; Antwort und Fristenzeile angepasst |
| K2-3 Feststellungsantrag | behoben: Eingabe, macht ein verspätetes Ergebnis nur `offen` |
| K2-4 Privatanklage `ja` | behoben: `verfolgungAusgeschlossen` (Verlangen, Verzicht, Verzeihung, § 71 Abs 4 StPO); sonst nur `nichtAusDieser` |
| K2-5 beliebiges Ergebnis als Sperre | behoben: Typ `Sperre` mit § 56b Abs 2, Abs 3 und § 58 Abs 1, die Funktion rechnet die Sperre selbst |
| K2-6 `organStrafbar` | behoben: baut auf `leiterStrafbar`; `nichtAusDieser` statt `nein` |
| K2-7 Ersatz aus notwendigen Bedingungen | behoben: Nachteile ohne Vermögensschaden als Eingabe; § 59 Abs 3 mit Zuwiderhandlung, Verschulden, Schaden, getrennt `zuwiderhandlungsEntschaedigung` |
| K2-8 Vertretervollmacht | behoben: `vollmachtAufgehoben` nur für Abs 5 `nein`, sonst `offen`; Rechtsmittel mit Befugnis vor der Instanz als Eingabe |
| K2-9 § 52 Abs 3 Satz 1 | behoben: eigene Funktion `teileImUrteilBezeichnen` |
| K2-10 `alleinBefugt` | entfernt, § 61 Abs 1 Satz 3 als nicht modelliert |
| K3-1 Rechnungslegung | behoben: `rechnungslegung` (§ 151 Satz 1 PatG, § 54 Abs 2, RS0124707); der auf den eigenen Gewinn beschränkte Umfang ist nicht gerechnet |
| K3-2 Zoll | Art 23 und 26 VO 608/2013 und § 3 PPG 2020 gelesen; `widerspruchsfristArbeitstage` und Frage zum Schweigen. Keine Zeile auf „Fristen“: die Zählung der Arbeitstage (VO 1182/71) ist nicht gelesen, ein Endtag wäre nicht belegt. Das PPG 2020 war im Repo schon modelliert |
| K3-3 § 52 Abs 6, § 59 Abs 1 | behoben: `ueberlassungVerlangbar`; Eingabe, dass die Kundgebung im Druckwerk erscheint |
| K4-1 Geltung § 61 | berichtigt (Fassung zum 1. Juni 2018 gelesen: „im Inland“) |
| K4-2 Zeile „Keine Rechtsauskunft“ | wieder da |
| K4-3 § 381 EO | Docstring nennt § 379 EO für Geldforderungen |
| K4-4 Fragen | siehe E3 bis E6 |
| K4-5 § 56b Abs 2 | Art 8, 9 und 46 Abs 3 stützen nur die Einreden; ohne jeden Grund aus § 30 Abs 1 oder 2 jetzt `nichtAusDieser`; Spannung mit Art 18 Abs 1 RL. Die frühere Aussage, `juengereMarkeNachAbs2` antworte bei alten Klagen `offen`, stimmt (über `ausgang30`, 14. Jänner 2019). Verwirkung: `Schutz` zählt volle Monate, `verwirkung` lässt den Jahrestag offen; im Docstring erklärt, `Schutz` nicht geändert |
| E1 Hemmung, Anerkenntnis | Eingabe in beiden Verjährungsfunktionen, in Antwort und Fristenzeile genannt |
| E2 „nur soweit“ | in den Docstrings von `einwandAus56b` und `vernichtung` |
| E3 Abmahnung | Unterlassung zuerst, geschäftlicher Verkehr, Abmahnkosten als nicht beantwortet |
| E4 gefälschte Ware | Vorsatz nach § 5 Abs 1 StGB, Schadenersatz und doppeltes Entgelt |
| E5 Privatverkauf | eigene Frage (§ 10 Abs 1) |
| E6 Duldung | beginnt mit „Offen“ |
| E7 Vertreter und Gericht | zwei neue Fragen; in den bisherigen Markenfragen waren sie nicht beantwortet |
| E8 `verfuegungOhne381` | heißt `gefahrenvoraussetzungNach56`; Docstring: nur die Gefahr, der Anspruch ist zu bescheinigen (§ 389 EO) |
| E9 | Tabellen unten |

Die neuen Fragen stehen in `Fragen/MarkeVerletzungPraxis.lean`.

## E9: verneinende und entwarnende Antworten

| Frage | Antwort | Merkmale am Normtext |
|---|---|---|
| Abmahnung | Offen | § 51, § 53 Abs 1 bis 3: unbefugt, geschäftlicher Verkehr, Verschulden je Anspruch |
| Originalware | Ja | § 10b: im EWR mit Zustimmung in Verkehr gebracht, keine berechtigten Gründe |
| gefälschte Ware | Nein (strafbar) | § 60 Abs 1 mit § 7 Abs 1 und § 5 Abs 1 StGB: kein Vorsatz, auch kein bedingter |
| Haftung für Mitarbeiter | Ja | § 54 Abs 1 bis 3: Betrieb, Hilfsperson, Privatgeschäft, Wissen oder Vorteil, Kenntnis |
| Duldung | Offen | § 58 Abs 1: fünf Jahre, Kenntnis, Eintragung, benutzte Waren, Bösgläubigkeit |
| Privatverkauf | Nein | § 10 Abs 1: „im geschäftlichen Verkehr“; die Grenze ist nicht gerechnet und so gesagt |
| Zoll | Ja (Zustimmung) | § 3 PPG: Mitteilung, keine Zustimmung, kein fristgerechter Widerspruch |
| Vertreter | Nein | § 61 Abs 4 Satz 1: nur ohne Wohnsitz und Niederlassung im EWR oder in der Schweiz |

## E9: Funktionen mit `besteht`

Voraussetzungen als Eingabe: `unterlassungNach30a`, `vernichtung` (Eingriffsgegenstand heißt markenverletzend), `teileImUrteilBezeichnen`, `teileAusnehmen`, `vernichtungStattUnbrauchbarmachung` (Einvernahme der Parteien ist Verfahren, nicht Eingabe), `ueberlassungVerlangbar`, `immaterielleEntschaedigung`, `Tat54.unterlassung` und `.beseitigung`, `pflichtenNach54`, `inhaberHaftetNach53` (die übrigen Voraussetzungen des § 53 im Docstring), `rechnungslegung`, `pruefkostenTraegtVerletzer`, `urteilsveroeffentlichung`, `auskunft` und `auskunftUmfasst`, `gefahrenvoraussetzungNach56` (nur die Gefahr, Docstring), `ohneAnhoerung`, `gerichtGebunden`, `gebotAnVerlagZulaessig` (Ermessen im Docstring), `zuwiderhandlungsErsatz`, `organStrafbar`.

## Zweifel

* 30 Jahre für Entgelt und Gewinn: kein Beleg gefunden, offen. Für die juristische Person vor 2006 offen.
* Nach Ende eines Rechnungslegungsverfahrens ist der Lauf einer neuen Frist offen.
* Die Unterlassungsregel bei andauerndem Zustand stammt aus dem Patentrecht.
* § 56b Abs 2 ist gegen den engen Wortlaut gelesen.
* Vertreter vor Rechtsmittelinstanzen: Befugnis ist Eingabe.

## Nicht geprüft

VbVG, VO 1182/71, Art 17 bis 22 und 24 VO 608/2013, 6 Ob 92/21d und 6 Ob 239/20w nur in den Abschnitten zur langen Frist, RS0124707 und RS0133754 als Rechtssatz, § 9-Verordnungen nur nach der Suche des Reviews, kein Vollbau, kein Gate, kein npm-Bau.

## Prüfungen

* Gebaut mit `--wfail`: die geänderten Module und ihre Importeure.
* Mutation (vier MarkSchG-Module und `widerspruchsfristArbeitstage`): 374 gültige Mutanten, 347 getötet, 27 überlebt. 18 ändern nur Beispielwerte der Testfälle (`markenfall`, `klageAntrag`, `ware`). Neun sind gleichwertig: vertauschte Argumente eines „oder“ oder „und“ (`unterlassungNach30a`, `zuwiderhandlungsEntschaedigung`), der Karfreitagsschalter in `inhaltsantragRechtzeitig` und `unterlassungRechtzeitig`, die Untergrenze 0 Monate (`Tat.verjaehrung`), vier Stichtagswerte in `einwandAus56b` und `juengererInhaberGegenAeltere` (die aufgerufenen Funktionen antworten vor dem 14. Jänner 2019 selbst `offen`).
* Nebenbei behoben: `verwirkung` antwortet vor dem 14. Jänner 2019 jetzt in jedem Fall `offen`, wie der Modulkopf sagt.
* `alle.sh MSchG`: 69 Prüfungen, eine nicht 0: `zitate` meldet `TirGVBG/Wartefrist.lean` (liegt am Zwischenspeicher des Checkouts, nicht angefasst).
* `tools/stellen.py --streng` (MarkSchG, ProdPiratG2020): 0 Fehler. `tools/hinweise.py --nur-fehler`: 0 Fehler.
* `tools/vorpruefung.py --gegen origin/main`: 5 Hinweise. `uebersicht`: `inhaltsantragRechtzeitig` (Frist im laufenden Prozess), `Tat.verjaehrung` (keine Frist zum Handeln), `widerspruchsfristArbeitstage` (Arbeitstage nicht gerechnet, siehe K3-2). `durchreichen`: zwei alte Stellen in `Schutz.lean`.

## Schlusskontrolle des Koordinators

Änderungen am Normtext gelesen, ohne Widerspruch. Drei Antworten genauer gefasst: die 30 Jahre treffen auch eine Gesellschaft, deren Organ die Tat begangen hat (RS0133754, jetzt im Satz gebunden); Vertreter ist nur nötig, wenn weder Wohnsitz noch Niederlassung im EWR oder in der Schweiz besteht; bei der Duldung nennt die Antwort die Regel, auf die sie sich beschränkt.
