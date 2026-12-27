# Semantisches Review vom 27. Dezember 2026: Kärntner Heimgesetz, Aufsicht, innovative Projekte, Betriebspflichten, Übergang

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/KtnHG/Aufsicht.lean`, `Innovativ.lean`, `Betriebspflichten.lean`, `Uebergang.lean`,
`AustrianLawLean/Fragen/KtnHeimAufsicht.lean` und das Prüfblatt.

## Prüfumfang

* Zuerst Gesetzestext (§§ 4, 14, 14a, 15, 18a, 19, 19a, 22, Anlage 1 und Vorfassungen), Fragesätze und Signaturen gelesen und eigene Antworten
  samt Grenztagen notiert, dann mit den Modulen verglichen. Neun der zehn Antworten stimmen überein, die zur ehemaligen Pflegekraft nicht (2.3).
* Von den als „keine“ markierten Bestimmungen §§ 5, 9, 11, 12, 20a und 21a nachgelesen.
* Judikatur: die angegebene Abfrage (Norm ‚Kärntner Heimgesetz‘, VwGH) wiederholt: 0 Treffer. Gegenprobe mit der Normbezeichnung des RIS und
  mit Suchworten: viele Treffer (2.1).
* §14a mit Stichtag 30. 4. und 1. 5. 2024 im RIS geprüft (sechs, neun): stimmt. `tools/zitate.py` über die vier Module: in Ordnung.
* Nicht gebaut (laut Auftrag schon grün).

**Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 6, Klasse 4: 5.**

## Klasse 1: verdrehte Ungleichungen, falsche Rundungsrichtung

Keine gefunden.

## Klasse 2: sachliche Widersprüche

**2.1 „0 Treffer“ und „Keine Entscheidung zu §§ 19, 19a K-HG“ sind falsch**
Köpfe aller vier Module, Abschnitt `## Rechtsprechung`; Prüfblatt Abschnitt 3. Das RIS führt das Gesetz als ‚HeimG Krnt 1996‘, die Normsuche
nach dem Titel findet deshalb nichts. `judikatur "HeimG Krnt 1996 §19" --gericht Vwgh`: 15 Rechtssätze; `§18a`: 8; `§14`: 2. Die Suchworte
‚Kärntner Heimgesetz‘ geben beim VwGH 13, beim LVwG (Entscheidungstexte) 3 Treffer. `Bewohner.lean` und `Anwendungsbereich.lean` nennen
solche Funde schon. Zu lesen und einzuarbeiten, mindestens:

* § 19 Abs 3: VwGH 2008/10/0101 (RS X02: Frist „angemessen“, auch sofortige Durchführung kann angemessen sein), 2008/10/0109 (RS X02:
  schon vor dem Bescheid erfüllter Auftrag), 2006/10/0216, 2003/10/0252 (Fassung 2003).
* § 19 Abs 4: VwGH 2003/10/0258, 2005/10/0098, 2002/10/0226; zur aufschiebenden Wirkung AW 2006/10/0044 und 0045.
* § 19 Abs 6: LVwG Kärnten KLVwG-2363/14/2018 (Aufnahmeverbot nach Schließung).
* § 14: VwGH 2003/10/0274. Die Entscheidungen zu § 18a betreffen frühere Fassungen und sind als solche zu kennzeichnen.

**2.2 Die Übergangsfristen des LGBl Nr 90/2022 fehlen in den Stichtagsfunktionen**
`Betriebspflichten.lean`, `pflichtInhalte`, `fehlendeInhalte`, `qmPflicht`, Befund „Die Ausnahme wurde 2024 weiter“. Art II Abs 2 gibt
bestehenden Trägern für das Sicherheitskonzept bis 1. 7. 2023 Zeit, Art II Abs 3 bewilligten Einrichtungen ohne Maßnahmen für § 14a bis
31. 12. 2024. Trotzdem: `fehlendeInhalte ⟨2023,1,9⟩ [sechs Punkte] = some [.sicherheitskonzept]` und `qmPflicht ⟨2023,1,9⟩ false 60 = some true`.
Der Befund „Von 7 bis 9 Plätzen war man vom 12. November 2022 bis 30. April 2024 erfasst“ gilt für solche Bestandseinrichtungen nicht: Ihre
Pflicht war nie fällig. Korrektur: Eingabe „am 12. 11. 2022 bewilligt und ohne Maßnahmen/Konzept“ (bis zum Fristende `some false` bzw. nicht
fehlend), mindestens die Einschränkung in Docstrings und Befund.

**2.3 Frage zur ehemaligen Pflegekraft: „Ja“ trifft gerade für Pflegeberufe nicht zu**
`Fragen/KtnHeimAufsicht.lean`, `frage_ehemalige`. § 15 Abs 1 gilt nur, „Soweit nicht ohnedies bereits gesetzlich normierte
Verschwiegenheitspflichten bestehen“. Für Angehörige der Gesundheits- und Krankenpflegeberufe besteht § 6 GuKG (`NOR40217991`, im Repo in
`GuKG/Pflichten.lean`). Das Modell selbst gibt `verschwiegenheit true … = .nein`. Korrektur: Die Antwort ist „Sie bleibt zur Verschwiegenheit
verpflichtet; für Pflegeberufe folgt das aus § 6 GuKG, das Heimgesetz greift nur, wo keine andere Pflicht besteht“, oder die Frage nach
jemandem ohne Berufsgeheimnis stellen (etwa Reinigungskraft).

**2.4 `auskunftZulaessig`: Jede Meldepflicht erlaubt jede Auskunft an jeden**
`Betriebspflichten.lean`. `auskunftZulaessig true false .nein .nein false = .ja`, also auch an die Tochter. Der Text sagt „Soweit keine
gesetzliche Meldepflicht besteht, … nur mit Zustimmung“: Die Schranke entfällt nur, soweit die Meldepflicht reicht (an ihren Empfänger, mit
ihrem Inhalt). Korrektur: Eingabe „die Auskunft ist von der Meldepflicht erfasst“ statt `meldepflicht`. Ebenso ist die Zustimmung nach dem
Wortlaut eine notwendige Bedingung („nur mit“); dass sie genügt, als Lesart ausweisen.

## Klasse 3: überzogene Behauptungen, fehlende Teile

**3.1 `verschwiegenheit`: Anzeigepflichten fehlen.** § 15 Abs 2 nennt „Melde- und Anzeigepflichten“; Parameter, Docstring und Antwort zu
`frage_ehemalige` nennen nur die Meldepflicht. Korrektur: `meldeOderAnzeigepflicht`. (In Abs 3 steht zu Recht nur die Meldepflicht.)

**3.2 § 18a: `ja` ohne alle Voraussetzungen.** `Innovativ.abweichungBewilligbar` gibt „bewilligbar“, ohne § 16 Abs 2 (nach § 18a Abs 2
anwendbar), den Antrag und die Auflagen; `antragAlternativform` fragt nicht, ob es ein nach Abs 1 bewilligtes Modell ist („Ergibt sich aus
einem Modell innovativer Projekte“), ein gewöhnlicher Betrieb erhält `some .ja`. Korrektur: je eine Eingabe als `Wertung` (oder ein
ausdrücklicher Vorbehalt im Docstring und in der Signatur).

**3.3 Aufnahmeverbot bei Teiluntersagung fest entschieden.** `Aufsicht.aufnahmeUntersagt`, `aufnahme_immer_untersagt`, `frage_teiluntersagung`
(„auch nicht in den anderen Teil“). Ob sich „jede weitere Aufnahme“ auf die ganze Einrichtung oder den untersagten Teil bezieht, ist dieselbe
Frage, die `mussAusziehen` für Satz 2 offen lässt. Korrektur: Parameter „Aufnahme in den untersagten Teil“, sonst `.offen`. Die Funktion ist
zudem konstant.

**3.4 `organBestellt`: bestellt, bevor bestellt wurde.** `organBestellt ⟨2030,1,1⟩ ⟨2027,1,1⟩ false none = some .ja`. Korrektur:
`Datum.le bestellt heute` in die Konjunktion, dazu ein Beispiel.

**3.5 `untersagungPflicht`: „innerhalb der festgelegten Frist“ fehlt.** `behoben` kennt keinen Zeitpunkt; bei Behebung nach Fristende, aber
vor dem Bescheid, ist das Ergebnis `nein`. Der Text knüpft an das Nichtbeheben innerhalb der Frist an und sagt „bis zur Beseitigung“.
Korrektur: Lesart nennen oder die beiden Zeitpunkte trennen und diesen Fall `.offen` lassen.

**3.6 Prüfblatt: Begründungen für „keine“ tragen nicht.** §§ 9, 11 Abs 2 und 12 enthalten Pflichten mit Bedingung (ärztliche Hilfe,
personenbezogene Verwahrung der Medikamente, Hygieneplan), deren Verletzung nach § 20 Abs 1 lit c Z 5 strafbar ist; „keine Zahl/Frist“ ist kein
Grund. § 21a Abs 2 verpflichtet die Einrichtungen zur Dateneingabe (Strafe: lit c Z 7); „keine Rechtsfolge für Betroffene“ stimmt nicht.
Modellieren oder als offen führen. Nebenbei (nicht Gegenstand): § 20 Abs 1 lit c Z 3 verweist auf einen § 6a, den die Gesamtfassung nicht hat.

## Klasse 4: kleinere Unschärfen

**4.1** `verlaengerung_wiederholt`: Docstring „bis 2. März 2029 offen“, geprüft werden nur 2. 3. 2028 (`ja`), 3. 3. 2028 (`offen`) und
3. 3. 2029 (`nein`). Fall `⟨2029,3,2⟩ = .offen` ergänzen.

**4.2** `Uebergang.lean`: Annahme (1) ist verdoppelt und verstümmelt. Der Docstring von `bisTag` („Tageszahlen … zählen erst ab 2000“) ist
überholt: `Datum.tageVorJahr` zählt ab 1600. Dasselbe gilt für die Sonderabfrage `< 1. 1. 2000` in `Aufsicht.bisEnde` und das Prüfblatt.

**4.3** `Innovativ.lean`, Annahme (2): „Bis zu einem Jahr mehr ist sie im Modell vom Wortlaut gedeckt, eine kürzere … (`offen`)“ widerspricht
sich. Gemeint: genau ein Jahr `ja`, kürzer `offen`, länger `nein`.

**4.4** `Uebergang.weiterfuehrungZulaessig`: „Bis zum Abschluß des Bewilligungsverfahrens“ ist keine Eingabe; auch nach Abschluss `ja`. Als
Annahme („während des Verfahrens“) in den Docstring, was zum Teil schon dasteht, oder als Eingabe.

**4.5** `uebergangsPflicht` (Annahme 2) entscheidet eine offene Lesart als `Bool`, und `uebergang_sieben_bis_neun` sagt „mussten nie“. Nach den
Regeln zu offenen Lesarten die Gegenlesart (sechs Plätze nach Art I Z 8) mit einem Beispiel nennen. Der Verweis ins Leere in § 4 Abs 3 ist im
Kopf ausgewiesen; eine Seite unter `site/fehler/` fehlt (sie braucht ein Issue, das nicht ohne Freigabe angelegt wird).

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Behoben. Abfragen unter ‚HeimG Krnt 1996‘ wiederholt, alle 15 VwGH-Rechtssätze zu § 19 gelesen, `## Rechtsprechung` in allen vier Köpfen neu; neuer Satz `untersagung_sofortauftrag` (2008/10/0101). |
| 2.2 | Behoben. Eingabe `bestand` in `pflichtInhalte`/`fehlendeInhalte` (2./3. Juli 2023 `none`), `bestandOhneMassnahmen` in `qmPflicht` (bis 31. Dezember 2024 keine Pflicht), `uebergangsPflicht` entfällt; Satz `bestand_frist`. |
| 2.3 | Behoben. Die Frage betrifft nun eine Reinigungskraft ohne eigenes Berufsgeheimnis. |
| 2.4 | Behoben. Eingabe `vonMeldepflichtErfasst`; dass die Zustimmung genügt, ist als Annahme 3 ausgewiesen. |
| 3.1 | Behoben. `meldeOderAnzeigepflicht`. |
| 3.2 | Behoben. Eingaben `verfahren` (`abweichungBewilligbar`) und `bewilligtNachAbs1` (`antragAlternativform`). |
| 3.3 | Behoben. `aufnahmeUntersagt` ist bei Teiluntersagung für den anderen Teil `.offen`; Satz `aufnahme_teil`, Frage angepasst. |
| 3.4 | Behoben. Vor dem Tag der Bestellung `.nein`, mit Beispiel. |
| 3.5 | Behoben durch ausgewiesene Lesart im Docstring von `untersagungPflicht` (Behebung bis zum Tag `heute`). |
| 3.6 | Behoben. §§ 9, 11 Abs 2, 12 und 21a Abs 2 als nicht modelliert mit Strafbestimmung geführt. Der Verweis in § 20 Abs 1 lit c Z 3 auf § 6a bleibt ein offener Hinweis (kein Issue ohne Freigabe). |
| 4.1 | Behoben, Fall 2. März 2029 ergänzt. |
| 4.2 | Behoben: Annahme neu geschrieben, falscher Satz über `toTag` und Sonderabfrage vor 2000 entfernt, Prüfblatt berichtigt. |
| 4.3 | Behoben. |
| 4.4 | Behoben. Eingabe `verfahrenOffen`; nach Abschluss `.offen`. |
| 4.5 | Gegenlesart im Docstring von `uebergang_sieben_bis_neun` genannt. Der Verweis ins Leere in § 4 Abs 3 steht im Kopf; keine Seite unter `site/fehler/` (braucht ein Issue). |
