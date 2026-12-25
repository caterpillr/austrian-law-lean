# Semantisches Review vom 25. Dezember 2026: NRWO Wahlkarte, Wahlvorschlag, Vorzugsstimmen, Nachrücken (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/NRWO/Wahlvorschlag.lean`, `Wahlkarte.lean`, `Vorzugsstimmen.lean`, `Nachruecken.lean`, `AustrianLawLean/Fragen/NationalratAblauf.lean`.

## Prüfumfang

* Zuerst Gesetzestext (NRWO, Fassung 25. 12. 2026), Fragentexte und Signaturen gelesen und Antworten und Grenztage notiert, dann mit dem Modell verglichen.
* Frühere Fassungen im RIS: § 41 (29. 9. 2019, 31. 8. und 1. 9. 2023), § 60 (2019), § 102 (2013), § 111 (2019). B-VG Art 26.
* Die Wortlautzitate in „…“ der vier Module stehen (ohne Leerraum verglichen) im Normtext.
* Die Funde 1.1, 1.2, 1.3 sowie `zurueckgezogenDurchVerzicht` (2.1) und `landeslisteZulaessig 73 36` wurden mit `#eval` an den gebauten Modulen nachgerechnet; die übrigen sind aus den Definitionen gelesen. Kein Bau der Bibliothek.
* Prüfblatt: §§ 49, 44/45 und 80 bis 83/91 selbst nachgelesen (siehe 2.2, 4.5). Rechtsprechungsabfrage zu §§ 41, 42, 98 wiederholt: 0, 7, 1 Rechtssätze, wie angegeben. Die Zitate zu WI6/2024 und WI4/2017 stehen in den Entscheidungstexten.

**Funde: Klasse 1: 3, Klasse 2: 7, Klasse 3: 6, Klasse 4: 6.**

## Klasse 1: Falsches Ergebnis

**1.1 Wählbarkeit wird am Wahltag statt am Stichtag beurteilt; die Antwort auf die Kandidaturfrage ist verkehrt**
`Fragen/NationalratAblauf.lean`, `frage_kandidatur_nach_haft`; `NRWO/Wahlvorschlag.lean`, `ausschlussWaehlbarkeit`, `waehlbar`.
§ 1 Abs 2 NRWO: „Nach dem Stichtag bestimmen sich die in den §§ 13, 14, 16 und 25 dieses Bundesgesetzes festgesetzten Fristen sowie die Voraussetzungen des Wahlrechts (§ 21 Abs. 1) und der Wählbarkeit (§ 41).“ Der Stichtag liegt am 82. Tag vor dem Wahltag, für den 29. 9. 2024 also am 9. 7. 2024. Die Strafe ist am 1. 3. 2024 vollstreckt, der Ausschluss läuft bis 1. 9. 2024. Am Stichtag besteht er noch.
Modell: `ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 29⟩ = some false`, Antwort „Ja“. Mit `⟨2024, 7, 9⟩` liefert dieselbe Funktion `some true`. Die richtige Antwort ist Nein. Am Wahltag zählt nur das Alter.
Vorschlag: Frage und Satz auf den Stichtag umstellen (Antwort „Nein“); im Docstring `am` als Stichtag benennen (§ 1 Abs 2), im Dateikopf ebenso; Beispiel mit beiden Tagen. `NRWO/Wahlrecht.lean` führt den Ausschluss vom Wahlrecht schon zum Stichtag.

**1.2 Z 3 (Korruptionsdelikte) wird auf Wahlen vor dem 1. September 2023 angewandt**
`Wahlvorschlag.lean`, `schwelleErreicht`, `ausschlussWaehlbarkeit`.
§ 129 Abs 16: „§ 41 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2023 tritt mit 1. September 2023 in Kraft.“ Die am 29. 9. 2019 geltende Fassung (`NOR40180913`) kennt keine Z 3; bedingt nachgesehen schließt nur über einem Jahr aus.
Gegenbeispiel: Tat 2018, §§ 304 ff StGB, 7 Monate bedingt, Fristbeginn 1. 6. 2019, `am = ⟨2019, 9, 29⟩`: Modell `some true`, Gesetz: nicht ausgeschlossen. Anders als die übrigen Module hat `ausschlussWaehlbarkeit` keine zeitliche Grenze für `am`.
Vorschlag: Z 3 erst für `am` ab 1. 9. 2023 anwenden (davor nach Z 1/2 oder `none`), Grenzbeispiel 31. 8./1. 9. Ob Z 3 für Taten oder Urteile vor dem 1. 9. 2023 bei späteren Wahlen greift, sagt § 129 nicht ausdrücklich; das als offene Lesart nennen.

**1.3 Weiterleitung: Die Neun-Tage-Grenze gilt nicht für österreichische Einheiten**
`Wahlkarte.lean`, `weiterleitungPflicht`.
§ 60 Abs 2: „… bei einer österreichischen Vertretungsbehörde oder einer österreichischen Einheit bis zum sechsten Tag vor dem Wahltag, bei einer Vertretungsbehörde außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz bis zum neunten Tag vor dem Wahltag, einlangen, sind … weiterzuleiten.“ Die kürzere Grenze nennt nur die Vertretungsbehörde. Der Docstring erstreckt sie auf „Vertretungsbehörden und österreichischen Einheiten“, und `ausserhalbEwrSchweiz` unterscheidet nicht.
Gegenbeispiel: Einheit außerhalb von EWR und Schweiz, Einlangen 7 Tage vor dem Wahltag: Pflicht; Modell (`true`) `some false`.
Vorschlag: Parameter `vertretungsbehoerdeAusserhalbEwrSchweiz` (bzw. Art der Stelle), Docstring anpassen, Beispiel für die Einheit.

## Klasse 2: Fehlende Voraussetzung oder Aussage weiter als der Beweis

**2.1 Verzicht ohne Frist**
`Wahlvorschlag.lean`, `zurueckgezogenDurchVerzicht` (`@key p50/abs2`, `abs3`).
§ 50 Abs 2: „… wenn sämtliche Wahlwerber der Landesparteiliste im eigenen Namen schriftlich bis zum fünfundfünfzigsten Tag vor dem Wahltag gegenüber der Landeswahlbehörde auf ihre Wahlwerbung verzichtet haben.“ Die Funktion hat weder Wahltag noch Tag. Ein Verzicht aller am 10. Tag vor der Wahl gilt ihr als Zurückziehung. Der Docstring nennt die Frist nur in Klammern.
Vorschlag: `wahltag` und Tag des letzten Verzichts als Eingaben (ohne 17-Uhr-Grenze, der Absatz nennt keine), `schriftlich` als Eingabe oder Annahme, Grenzbeispiele 55./54. Tag.

**2.2 Überzählige Bewerber werden gestrichen, die Liste wird nicht zurückgewiesen**
`Wahlvorschlag.lean`, `landeslisteZulaessig`, `regionalliste`, `pruefe`.
§ 49 Abs 1: „Falls eine Landesparteiliste oder Regionalparteiliste überzählige Bewerber enthält, sind diese zu streichen.“ Das Modell liefert `false`/`some false` („zulässig“ verneint); zusammen mit `pruefe` (Mängel außerhalb der Regionallisten führen zu `.zurueckweisen`, mangelhafte Regionallisten gelten als nicht eingebracht) folgt für den Leser Zurückweisung bzw. Wegfall der Liste. Der Dateikopf nennt § 49 nur als „Veröffentlichung und Reihung“, das Prüfblatt sagt „ändert kein Ergebnis hier“. Das trifft nicht zu.
Vorschlag: § 49 Abs 1 Satz 2 modellieren (Zahl der gestrichenen Bewerber, ab dem wievielten Platz), die Funktionen als „innerhalb der Höchstzahl“ benennen und in `pruefe` ausdrücklich sagen, dass Überzahl kein Zurückweisungsgrund ist. Das Verhältnis zu § 46 Abs 3 als Lesart nennen.

**2.3 Doppelkandidatur: sicheres „nein“, wo § 47 schweigt**
`Wahlvorschlag.lean`, `ergaenzung`, `ergaenzung_nicht_nach_doppelkandidatur`, Befunde.
§ 47 zählt Anlässe auf („… so kann die Partei …“), sagt zur Streichung nach § 48 nichts und verbietet nichts. Der Befund sagt selbst, ob Lücke oder Absicht sei offen; die Funktion entscheidet mit `some false` und der Befund mit „darf … nicht“. Nach AGENTS.md („Schweigen des Textes ist nicht nein“) Vorschlag: `none` (nach Ablauf der Frist kann `some false` bleiben), Befund: „§ 47 nennt diesen Anlass nicht“.

**2.4 Verstorbene werden berufen**
`Nachruecken.lean`, `reihe`, `berufen`.
§ 98 Abs 5 und § 112 Abs 1 rechnen mit dem Tod („durch Tod oder durch Streichung … erschöpft“). `reihe` kennt nur `mandat`, `gestrichen`, `ausscheidend`; `landeslisteErschoepft` hat dagegen `tot`. Ein Toter auf Platz 1 wird als nächster berufen.
Vorschlag: Parameter `tot` in `reihe`/`berufen`, `berufen_nicht` erweitern.

**2.5 `rueckkehrrecht` ist die Identität und trägt den `@key` der Berufungspflicht**
`Nachruecken.lean`, `rueckkehrrecht`.
§ 111 Abs 1 Satz 2: „Verzichtet ein Mitglied der Bundesregierung oder ein Staatssekretär auf sein Mandat als Mitglied des Nationalrates, so ist ein nicht gewählter Bewerber aus der jeweiligen Parteiliste zur Ausübung dieses Mandates zu berufen.“ Die Funktion gibt ihre Eingabe zurück, bildet die Berufung nicht ab; „Für sonstige Verzichtende gilt die Berufung ohne Rückkehr“ ist nicht bewiesen.
Vorschlag: streichen und den `@key` an `rueckkehr` setzen, oder `rueckkehr` um die Eingabe „Regierungsmitglied oder Staatssekretär“ erweitern (für andere: kein Rückkehrrecht; heute antwortet `rueckkehr` für jeden).

**2.6 Befund zur Reihung sagt mehr als die Sätze**
`Vorzugsstimmen.lean`, Befunde, `reihung_laenge`, `schwelle_vor_liste`.
„die Reihung enthält jeden Listenplatz genau so oft wie die Liste“: `reihung_laenge` beweist nur gleiche Länge. „Wer die Schwelle erreicht, steht vor jedem, der sie nicht erreicht“: `schwelle_vor_liste` zerlegt die Definition; dass alle Elemente von `mit` die Schwelle erreichen und jeder Index mit Schwelle in `mit` steht, folgt erst aus einem Satz über `einfuegen`, der fehlt.
Vorschlag: Permutationssatz (`(reihung …).Perm (List.range …)`) und Mitgliedschaft beweisen oder den Befund auf „gleiche Länge“ kürzen.

**2.7 „zumindest eine Regionalparteiliste“ fehlt**
`Wahlvorschlag.lean`, `pruefe`.
§ 43 Abs 1 Z 2 verlangt „die Landesparteiliste … und zumindest eine Regionalparteiliste“. Hat der Vorschlag keine oder nur mangelhafte Regionallisten, liefert `pruefe true true true false = .zulassenOhneRegionallisten`, also zugelassen. § 46 Abs 3 nimmt „die Regionalparteilisten“ von der Zurückweisung aus; ob das auch den Fall ohne jede gültige Liste deckt, sagt der Text nicht.
Vorschlag: Eingabe „mindestens eine ordnungsgemäße Regionalliste“; fehlt sie, ein offener Ausgang.

## Klasse 3: Unvollständig oder überzogen

**3.1 Duplikat ist Ermessen.** `Wahlkarte.lean`, `duplikat`, Befunde. § 39 Abs 7: „In diesem Fall kann die Gemeinde nach Erhalt der Wahlkarte ein Duplikat ausstellen.“ Befund „eine verschriebene schon [ersetzt]“ und Docstring lesen `true` als Anspruch. Vorschlag: „darf ausgestellt werden“.

**3.2 Ergänzung der Bundesliste: „Landesliste“ ist zu eng.** `Nachruecken.lean`, `ergaenzungZulaessig`. § 112 Abs 2: „bisher nicht auf dem Bundeswahlvorschlag stehenden Bewerbern der Landeswahlkreise“. Das schließt Bewerber ein, die nur auf einer Regionalparteiliste stehen; `ergaenzungZulaessig false false = false` verneint sie. Vorschlag: Parameter `aufLandeswahlvorschlag` (Landes- oder Regionalliste, derselben Partei).

**3.3 Strafen an den Rändern.** `Wahlvorschlag.lean`, `schwelleErreicht`, `ausschlussWaehlbarkeit`. (a) Teilbedingt mit `monate ≤ 6` gibt `none`, obwohl alle drei Ziffern mehr als sechs Monate verlangen: `some false`. (b) § 41 Abs 2 Satz 2 („Wird die bedingte Nachsicht widerrufen, so tritt … der Ausschluss … ein.“) ist als nicht modelliert genannt, aber `@key p41/abs2` deckt den ganzen Absatz, und bei 9 Monaten bedingt kommt ein sicheres `some false` ohne Frage nach dem Widerruf. Vorschlag: Feld `nachsichtWiderrufen` oder den Vorbehalt in den Docstring und den `@key` auf Satz 1 beschränken.

**3.4 Gleiche Eingangszeit wird entschieden.** `Wahlvorschlag.lean`, `unterstuetzungZaehltFuer`, `verbleibt`. § 46 Abs 1 und § 48 Abs 1 sagen „als ersten eingelangten“; bei Gleichzeitigkeit ist nichts geregelt (der Docstring sagt das), das Ergebnis ist trotzdem der erste der Liste. Vorschlag: `none` bei doppeltem Minimum.

**3.5 Geltungsgrenze für die Berufung ist nicht begründet.** `Nachruecken.lean`, Dateikopf und `berufen`. „der Satz über das unvereinbare Amt in Abs 3 ist dort neu gefasst“: Der Vergleich der Fassung vom 29. 9. 2019 mit der geltenden ergibt für § 111 nur „zurückgelegt“ → „zurücklegt“. Inhaltlich gilt die Reihe seit 2019 gleich; `none` für jede Berufung aus einem vor 2024 gewählten Nationalrat ist unnötig. Vorschlag: Fassungsgeschichte nachsehen und Satz und Grenze richtigstellen.

**3.6 `@key` und Auslassungen.** `Wahlkarte.lean`: `@key p60/abs2/satz5-6` muss `satz6-7` heißen (Satz 5 ist „Eine Abgabe durch einen Überbringer ist zulässig.“; `tools/saetze.py NRWO 60`). Bei Satz 7 verliert `some false` („nur zulässig“) die Bedingung (rechtzeitiges Einlangen gewährleistet oder Wähler informiert). § 39 Abs 1 Satz 14 (Ersuchen um die besondere Wahlbehörde „spätestens bis am zweiten Tag vor dem Wahltag, 12.00 Uhr“) ist eine Frist, weder modelliert noch als nicht modelliert genannt. `tools/stellen.py` meldet dazu weitere Sätze ohne Zuordnung (§§ 39, 42, 43, 46, 60, 111); vor dem Commit zuordnen.

## Klasse 4: Kleinere Unschärfen

**4.1** `frage_nachruecken_bund`: „wenn später ein Mandat dieser Liste frei wird“ und „noch niemand von der Liste ein Mandat hat“ schließen sich aus; mit 500 von 1 000 Stimmen wäre der Dritte zudem schon gewählt. Das „Nein“ stimmt. Vorschlag: Beispiel mit Mandatsinhaber und Vorzugsstimmen unter 7 %, etwa `vorzuege [0, 0, 60, 0]`, `mandat [0]`, Ergebnis Index 1.

**4.2** `Wahlvorschlag.lean`, Dateikopf: „die Funktionen mit Wahltag geben vor dem 1. Jänner 2024 `none`“ gilt nicht für `erklaerungsfrist`.

**4.3** `Vorzugsstimmen.lean`: Der Befund „sinkt mit der Ebene nicht in Stimmen, nur in Prozent“ ist unverständlich und durch keinen Satz gedeckt. „Die Wahlzahl und die Zahl der Mandate kommen aus `NRWO.Mandatsverteilung`“: kein Import; der Kopf von `NRWO/Mandatsverteilung.lean` führt die Vorzugsstimmen noch als nicht modelliert.

**4.4** `vorzugsstimmeZaehlt [true, true] = false`: § 79 Abs 5 spricht von „mehrere Bewerber“; dieselbe Person mit Name und Reihungsnummer bezeichnet ist ein Bewerber. Die Liste als „je bezeichnetem Bewerber“ beschreiben. `kurzbezeichnungZulaessig` prüft „die ein Wort ergeben können“ nicht; im Docstring nennen.

**4.5** Prüfblatt: §§ 44/45 „keine Rechenregel“ trifft nicht zu (§ 44 Abs 1: zehn Jahre, Abs 3: „gilt … als nicht eingebracht“; § 45 Abs 2: „mehr als der Hälfte“). §§ 61 bis 95 fehlen in der Tabelle, darunter §§ 78 bis 83 und 91 (Gültigkeit des Stimmzettels, Vorzugsstimme auf dem leeren Stimmzettel); die Module nennen sie nicht unter „Nicht modelliert“. Zu § 102 gibt es zwei nicht abgefragte Rechtssätze (WI-12/99, WI-12/90), zu § 39 drei (G160/2024, G8/11, WI-2/96; die Rechtssätze ändern am Modell nichts).

**4.6** Noch nicht eingebunden: `AustrianLawLean.lean` importiert die neuen Module nicht, und `tools/stellen.py` meldet die Normen als nicht im Stand (`tools/module_erzeugen.py`, `tools/integrieren.py --eintraege`).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `ausschlussWaehlbarkeit` beurteilt am Stichtag (Dateikopf, Docstring); `frage_kandidatur_nach_haft` antwortet jetzt Nein. |
| 1.2 | Z 3 erst ab 1. September 2023 (`korruptionAb`), Grenzbeispiel; Erfassung älterer Taten als Lesart genannt. |
| 1.3 | `weiterleitungPflicht` hat den Parameter `vertretungsbehoerde`; neun Tage nur dort. |
| 2.1 | `zurueckgezogenDurchVerzicht` mit Schriftform, Frist und Stichtag. |
| 2.2 | `landeslisteNachStreichung`, `regionallisteNachStreichung` (§ 49 Abs 1) statt Zulässigkeit; Prüfblatt berichtigt. |
| 2.3 | `ergaenzung` gibt nach Doppelkandidatur `none`. |
| 2.4 | `reihe` und `berufen` haben `tot`. |
| 2.5 | `rueckkehrrecht` gestrichen; der Stellenschlüssel steht bei `berufen`. |
| 2.6 | Neu `reihung_perm`; `schwelle_vor_liste` sagt jetzt, dass alle im ersten Teil die Schwelle erreichen. |
| 2.7 | `pruefe` gibt ohne verbleibende Regionalliste `none`. |
| 3.1 | Docstring und Befund: die Gemeinde darf ausstellen. |
| 3.2 | Parameter `aufLandeswahlvorschlag`. |
| 3.3 | Teilbedingt bis sechs Monate: nein; Feld `widerruf`. |
| 3.4 | Gleiche Eingangszeit: `none`. |
| 3.5 | Fassungen verglichen; Grenze 12. Juli 2013, Dateikopf berichtigt. |
| 3.6 | Schlüssel `satz6`/`satz7`, `besuchsersuchenRechtzeitig`; alle Absätze zugeordnet. Einzelne Verfahrenssätze bleiben ohne eigenen Schlüssel (Warnungen, keine Fehler). |
| 4.1 | Beispiel ersetzt. |
| 4.2 | Ausnahme `erklaerungsfrist` im Dateikopf genannt. |
| 4.3 | Befund neu gefasst, Verweis berichtigt, Kopf von `NRWO/Mandatsverteilung.lean` angepasst. |
| 4.4 | Docstrings von `vorzugsstimmeZaehlt` und `kurzbezeichnungZulaessig` ergänzt. |
| 4.5 | Prüfblatt ergänzt; §§ 80 bis 83 und 91 unter „Nicht modelliert“. |
| 4.6 | Folgt im Integrationsschritt. |
