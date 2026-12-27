# Review TKBG (Tirol): Anmeldung, Aufnahme, Versorgung, Besuch (§§ 2 Abs 12, 22 bis 22a, 22d, 22e, 24, 25, 27, 36)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser. Zuerst wurden nur die Gesetzestexte gelesen und die Fragen und Grenztage selbst beantwortet, dann die Module.

Pfade: `An` = AustrianLawLean/TKBG/Anmeldung.lean, `Au` = …/Aufnahme.lean, `V` = …/Versorgung.lean, `B` = …/Besuch.lean, `F` = AustrianLawLean/Fragen/Kinderbetreuungsplatz.lean.

## Was stimmt

* Die Zitate in „…“ der vier Modulköpfe stehen wortgleich in den RIS-Texten vom 27. Dezember 2026.
* Die Grenztage decken sich mit der eigenen Rechnung: 31. Jänner 2027 (Sonntag), 30. April 2027 (Freitag), 1. März, 31. März, 15. Mai (Samstag, dann Pfingstmontag) und 1. Juni 2027, 30. November und 1. Dezember 2026, Geburt am 31. August, 1. und 2. September 2026.
* Geltungsbeginn der Hortfristen (19. Dezember 2026) und der §§ 22a, 22d, 22e (1. Dezember 2025).
* §§ 8, 11, 18 und 19 ändern an Zuweisung und Reihung nichts.

Die mit „Beispiel“ bezeichneten Ergebnisse in K2-1, K2-3, K2-4, K3-1 und K3-6 wurden mit `#eval` nachgerechnet.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zu Text oder Rechtsprechung)

**K2-1. Eine Abmeldung löst den Vermittlungsauftrag aus.** `V`, `vermittlungsauftrag`.
§ 22a Abs 1 erfasst „angemeldete“ Kinder. § 22d trennt Anmeldung und Änderungs- bzw. Abmeldung. Die Funktion liest `m.art` nicht.
Beispiel: `vermittlungsauftrag ⟨2023,5,5⟩ true ⟨2027, ⟨2027,1,15⟩, false, .abmeldung, false⟩ = some .besteht`. Ebenso `.aenderung` mit aufrechtem Vertrag, während die Anmeldung mit Vertrag `offen` ist.
Vorschlag: `.abmeldung` gibt `nachAbs1Nicht`; `.aenderung` wird wie der Fall mit aufrechtem Vertrag behandelt (`offen`). Je ein Satz dazu.

**K2-2. „Kein Treffer“ in der Rechtsprechung stimmt nicht.** Abschnitt `## Rechtsprechung` in `An`, `Au`, `V`, `B`.
Die Abfragen mit Titel und Stichwort als Norm-Angabe können nichts finden. Eine Suche mit `--suchworte "Kinderbetreuungsgesetz UND Tirol"` beim LVwG gibt 17 Treffer, mit „Aufnahme UND Kindergarten“ drei. Darunter LVwG Tirol 29. September 2022, LVwG-2022/32/2418-1 (ECLI:AT:LVWGTI:2022:LVwG.2022.32.2418.1): § 24 gibt keinen Anspruch auf einen Bescheid über eine Suspendierung; die Bestimmungen über Aufnahme und Widerruf (damals § 22) sind ebenso gebaut, vorgesehen ist die Begründung an die Aufsichtsbehörde, ein Recht der Eltern auf deren Tätigwerden besteht nach dem Urteil nicht.
Vorschlag: Entscheidung in `Au` und `B` anführen (Volltext lesen), Abfragesatz in allen vier Köpfen berichtigen.

**K2-3. lit i (Geschwister) fällt bei Schulkindern weg.** `Au`, `vorrang8`; Lesart „lit h“.
Dass lit h auf Hortkinder nicht passt, nimmt lit i nicht aus. Abs 8 gilt für alle Einrichtungen.
Beispiel: zwei schulpflichtige Kinder im Hort, sonst gleich (Stufe 8), eines mit Geschwisterkind in der Einrichtung: `ungeregelt`. Nach lit i geht dieses vor.
Vorschlag: die Geschwisterprüfung aus der Bedingung `schulpflichtig = false` herausnehmen; nur der Altersvergleich bleibt daran gebunden. Grenzsatz.

**K2-4. Ein Elternteil berufstätig, der andere in Ausbildung: still hinter alle gereiht.** `Au`, `stufe`.
Der Text nennt f („deren Eltern berufstätig sind“) und g („deren Eltern nachweislich arbeitssuchend sind oder sich in Ausbildung befinden“), zum gemischten Fall sagt er nichts Ausdrückliches. Das Modell gibt Stufe 8, also hinter zwei Eltern in Ausbildung (`vorrang` gibt `.vor` für diese), ohne Lesart im Kopf.
Vorschlag: eigener offener Ausgang (Stufe g oder 8) oder die Lesart samt Gegenlesart im Kopf und ein Satz, der den Unterschied zeigt.

## Klasse 3 (überzogen, Voraussetzung oder Ausnahme fehlt)

**K3-1. Die Ausnahme in § 22e Abs 3 fehlt.** `Au`, `zuweisungBis`, `zuweisungRechtzeitig`.
„Die Gemeinden haben, außer im Fall des § 22a Abs. 3, …“. Die Funktionen haben diese Eingabe nicht.
Beispiel: Platz weder in der Gemeinde noch durch Kooperation, Zuweisung am 15. April 2027: `some .nein`, obwohl die Frist dann nicht gilt.
Vorschlag: Eingabe `fall22aAbs3` (Ergebnis dann `none`) oder die Annahme in Name, Docstring und Kopf nennen.

**K3-2. Besuchspflichtige Kinder außerhalb der Standortgemeinde.** `Au`, `darfVerweigern`; `F`, `frage_besuchspflichtig`.
Abs 8 lit a bevorzugt nur besuchspflichtige Kinder mit Hauptwohnsitz in der Standortgemeinde; ein auswärtiges besuchspflichtiges Kind kann in Stufe 4 bis 8 stehen. Das Modell sagt trotzdem für jeden Kindergarten „darf nicht abweisen“. Diese Spannung zwischen Abs 6 und Abs 8 fehlt im Kopf. Außerdem belegt der Satz zur Gegenlesart im Kopf diese mit `besuchspflichtig_nie`, der gerade das Gegenteil zeigt.
Vorschlag: für auswärtige Kinder `offen` oder die Lesart ausdrücklich darauf erstrecken; Frage auf die Standortgemeinde beschränken; Satzverweis streichen.

**K3-3. `darfVerweigern = .ja` sagt mehr als Abs 6.** `Au`.
„darf … nur … wenn“ nennt notwendige Bedingungen (AGENTS.md, Bedingungswörter). Bei Platzmangel richtet sich, wen es trifft, nach Abs 8: Die Funktion gibt auch für ein bereits aufgenommenes Kind der Standortgemeinde `.ja`. Abs 7 (Betriebskinder) bleibt ebenfalls unberührt.
Vorschlag: Ergebnis als „Abs 6 steht nicht entgegen“ benennen und im Docstring auf Abs 7 und 8 verweisen.

**K3-4. „Vermittlung nach Verweigerung ohne Altersgrenze“ ist nicht bewiesen und nicht eindeutig.** `Au`, Befund und `vermittlungNachVerweigerung`.
Der angeführte Satz hat keine Alterseingabe. Abs 2 verweist auf den „Kinderbetreuungsplatz im Sinn des § 22a Abs. 2“, und § 22a Abs 2 spricht von den „im Abs. 1 genannten Kinder[n]“, also auch von der Altersbedingung. Der Funktion fehlt ferner die Voraussetzung „direkt bei ihm angemeldet“, die der Docstring nennt.
Vorschlag: Befund als offene Lesart führen oder streichen; Eingabe `direktAngemeldet`.

**K3-5. Kindergartenvertrag und Hortanmeldung.** `An`, `Meldung.vertragAufrecht`, `lage`.
„Vertrag mit einem Erhalter“ lädt ein, beim Wechsel in den Hort `true` zu setzen; das Ergebnis ist dann `nichtErforderlich`. § 22d Abs 1 spricht vom Betreuungsverhältnis, das im kommenden Jahr fortbesteht.
Vorschlag: Feld so beschreiben (Vertrag über denselben Platz, der das kommende Jahr erfasst) und als Lesart nennen.

**K3-6. Vermittlungsauftrag: frühe und nicht vorgesehene Meldungen.** `V`, `vermittlungsauftrag`.
a) Eine Anmeldung am 30. November 2026 gibt `nachAbs1Nicht`, obwohl `An` zu `vorBeginn` ausdrücklich keine Rechtsfolge annimmt. Vorschlag: `offen`.
b) Der Weg wird nicht geprüft; eine mündliche Meldung gibt `besteht`. Vorschlag: Weg als Eingabe oder Annahme „nach Abs 1 eingebracht“ im Docstring.

**K3-7. § 23 hat eine Pflicht zur Anmeldung.** `B`, „Nicht modelliert“.
§ 23 Satz 2: Die Einrichtungsordnung „ist den Eltern bei der Anmeldung eines Kindes zur Kenntnis zu bringen und auf Wunsch auszuhändigen“. Der Kopf nennt nur das „kann“ des ersten Satzes.
Vorschlag: modellieren oder als nicht modellierte Pflicht nennen.

**K3-8. Reihungsfrage ohne Abs 9.** `F`, `frage_reihung`.
Die Antwort „Ja, wenn die neuen Kinder nicht besuchspflichtig sind“ gilt nicht, wenn das schon betreute Kind schulpflichtig ist (`vorrang` dann `offen`).
Vorschlag: „und Ihr Kind nicht schulpflichtig ist“.

## Klasse 4 (kleinere Unschärfen)

* **Stellen-Tags** (nach Lesen, nicht mit `tools/stellen.py` geprüft, die Texte fehlten im Zwischenspeicher): Für § 22 Abs 1 Satz 1 und Abs 2 bis 6, § 22d Abs 4, § 22e Abs 2 Satz 1 und 2, § 25 Abs 3, § 27 Abs 2 und 5 und § 36 Abs 2 und 3 fehlt `@nicht-modelliert`. `@key …/p22e/abs1` deckt auch Satz 1, den der Kopf als nicht modelliert nennt; `@key …/p36/abs1` deckt auch die Aufsicht und ihren Beginn. § 36 Abs 2 fehlt in „Nicht modelliert“ (`B`).
* **Identitäten und Konstanten** ohne Regelgehalt: `begruendungsPflicht`, `zuweisungImLaufendenJahr`, `beiratsVertreter`, `begruendungAn` (mit `@key`, ohne Satz). AGENTS.md lässt das nicht als Modell gelten.
* `teilbesuchZulaessig` verlangt 20 Stunden auch außerhalb des Kindergartenjahres, in dem die Besuchspflicht nicht gilt (§ 26 Abs 2). Docstring ergänzen oder Eingabe.
* `Lage.nichtGeregelt` („§ 22d gilt … nicht“) trifft auch eine Meldung im laufenden Jahr 2025/26 nach dem 1. Dezember 2025, für die § 22d Abs 3 schon galt.
* `ersteRechtzeitig` endet hart am 28. Tag; die Verschiebung an freien Tagen ist nicht erwähnt. § 27 Abs 3 „binnen 14 Tagen“ ist weder modelliert noch unter „Nicht modelliert“ genannt.

## Erledigung

| Fund | Was gemacht wurde |
|---|---|
| K2-1 Abmeldung | `vermittlungsauftrag` liest die Art der Meldung: Abmeldung `nachAbs1Nicht`, Änderungsmeldung `offen` oder `nachAbs1Nicht`; Satz `meldungsart`. |
| K2-2 Rechtsprechung | Mit Suchworten neu gesucht (LVwG 16, VwGH 2 Treffer). Erwägungen von LVwG-2022/32/2418-1 gelesen und in `Aufnahme`, `Besuch`, `Versorgung` angeführt; Abfragesatz in allen vier Köpfen berichtigt. |
| K2-3 Geschwister bei Schulkindern | Nur der Altersvergleich hängt am Schuleintritt; zwischen Schulkindern entscheidet lit i (`hort_geschwister`). Gemischtes Paar außerhalb des Kindergartens `offen`. |
| K2-4 gemischtes Elternpaar | Beide Lesarten (lit g oder keine) gerechnet, bei Abweichung `offen` (`stufeAlt`, `gemischt_offen`). |
| K3-1 § 22a Abs 3 | `zuweisungRechtzeitig` hat die Eingabe `fall22aAbs3`, für die Gemeinde dann `none`. |
| K3-2 auswärtige Besuchspflichtige | Eingabe `standortBezug`; auswärtig mit Grund `offen`. Lesart im Kopf berichtigt, falscher Satzverweis gestrichen, Frage auf die Wohngemeinde beschränkt. |
| K3-3 `darfVerweigern` | Umbenannt in `abs6LaesstZu`; `ja` heißt „Abs 6 steht nicht entgegen“, mit Verweis auf Abs 7 und 8. |
| K3-4 Vermittlung nach Verweigerung | Eingabe `direktAngemeldet`; Altersbedingung offen (unter zwei Jahren `offen`), Befund berichtigt. |
| K3-5 aufrechter Vertrag | Feld enger beschrieben, als Lesart im Kopf. |
| K3-6 frühe Meldung, Weg | Vor dem 1. Dezember `offen`; der Weg nach § 22d Abs 1 ist eine ausgewiesene Annahme. |
| K3-7 § 23 Satz 2 | Unter „Nicht modelliert“ als Pflicht genannt. |
| K3-8 Reihungsfrage | Antwort verlangt, dass das betreute Kind nicht schulpflichtig ist. |
| K4 Stellen-Tags | `@nicht-modelliert` ergänzt, `@key` für §§ 22e Abs 1, 27 Abs 4 und 36 Abs 1 auf Sätze eingeengt. |
| K4 Identitäten und Konstanten | `begruendungsPflicht`, `zuweisungImLaufendenJahr`, `beiratsVertreter`, `begruendungAn` entfernt; § 27 Abs 4 Satz 2 jetzt `beiratBesetzt`. |
| K4 Teilbesuch, `nichtGeregelt`, 28. Tag, 14 Tage | In Docstrings, Lesart und „Nicht modelliert“ ergänzt. Verhalten unverändert. |
| Nach dem Review: Stichtage | Die Prüfung der Daten verlangte Geltungsbeginn in den Funktionen: Fassungen `…Am` mit Stichtag, `ankuendigungRechtzeitig` und `ersteRechtzeitig` mit `none` vor dem 1. September 2022, je mit Grenzsatz `stichtag_grenzen`. |
