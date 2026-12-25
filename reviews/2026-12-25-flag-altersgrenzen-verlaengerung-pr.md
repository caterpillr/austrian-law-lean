# Semantisches Review vom 25. Dezember 2026: FLAG Altersgrenzen, Verlängerungen, Studienzeit, Ausschlüsse (zweite Durchsicht)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/FLAG/Verlaengerung.lean`, `Ueberbrueckung.lean`, `Studienzeit.lean`, `Ausschluss.lean`,
`AustrianLawLean/Fragen/FamilienbeihilfeVerlaengerung.lean`, dazu der Abgleich mit `AustrianLawLean/FLAG/Familienbeihilfe.lean`.

## Prüfumfang

* Zuerst §§ 2, 5, 8, 10 und 55 gelesen (einschließlich früherer Fassungen von § 2) und eigene Antworten notiert. Einschränkung: Beim
  Auflisten der Fragen waren auch die Antworttexte sichtbar; die Fragen sind also nicht blind beantwortet.
* Zwischen der Fassung ab 1. Juni 2022 (`NOR40240736`) und der geltenden (`NOR40280887`) unterscheidet sich in § 2 nur der neue Abs 10.
* Rechtsprechung wiederholt: lit d, i, j (VwGH, Rechtssätze), lit e (Ra 2023/16/0125 L03), lit b mit „Studienbehinderung“ (Rechtssätze
  und Entscheidungstexte); eine Suche mit drei bloßen Wörtern zu Zivildienst und Lehrabschluss (kein Treffer).
* Prüfblatt: §§ 2a, 7 und 26 nachgelesen, „keine Wirkung“ auf diese Funktionen bestätigt. Zur Zeile „§ 5 Abs 2 bis 4“ siehe 3.3.
* Die Funde des ersten Reviews (`reviews/2026-12-25-flag-altersgrenzen-verlaengerung.md`) sind im Code erledigt. Offen bleibt nur, dass
  die Korrektur zu dessen 2.2 (Ausbildung im abgefragten Monat) lit g und k nicht erfasst (2.2).
* Kein Bau; Gegenbeispiele aus den Definitionen von Hand gerechnet.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 5.**

## Klasse 2: Fehlende Voraussetzung oder irreführend

**2.1 lit i: Dass das Kind selbst geboren haben muss, fragt das Modell nicht**
`Verlaengerung.lean`, `Elternfall.geburtKind`, `litI`, `litG_ohne_ausbildung_bei_24`.
§ 2 Abs 1 lit i: „die vor Vollendung des 24. Lebensjahres ein Kind geboren haben oder … schwanger sind“. Das Feld `geburtKind` hat keinen
Doc-Kommentar, Struktur und Abschnitt heißen „Kind oder Schwangerschaft“. Wer für einen Sohn, der in Ausbildung ist und mit 22 Vater
wurde, das Geburtsdatum des Kindes einträgt, bekommt `ja` bis 25. Der Satz `litG_ohne_ausbildung_bei_24` gibt sogar „demselben Kind“,
das Zivildienst geleistet hat, eine eigene Geburt.
Vorschlag: Feld `selbstGeborenAm` mit Doc-Kommentar („das Kind, für das Beihilfe bezogen wird, hat selbst geboren; eine Vaterschaft
zählt nicht“); im Satz und im Docstring statt „dasselbe Kind“ eine gleichaltrige Tochter ohne Dienst nennen.

**2.2 lit g und k: Die Ausbildung ist nicht an den abgefragten Monat gebunden**
`Verlaengerung.lean`, `Dienstfall.berufsausbildungNachDienst`, `Hilfsfall.inBerufsausbildung`, `litG`, `litK`.
lit g verlangt, dass das Kind nach dem Dienst „ausgebildet … wird“. Der Feldname „nach Dienst“ ohne Doc-Kommentar lässt `ja` zu für
jemanden, der nach dem Zivildienst studiert und 2025 abgebrochen hat; `litG` gibt dann im November 2026 `ja`. Bei lit i und j wird nach
dem abgefragten Monat gefragt.
Vorschlag: beide Felder mit Doc-Kommentar „Wird das Kind im abgefragten Monat ausgebildet (bei lit g: nach dem Dienst)?“, bei lit g
etwa `inAusbildungImMonatNachDienst`.

## Klasse 3: Kleiner

**3.1** `Fragen`, `frage_medizin_mit_24`: Die Antwort nennt als Bedingungen nur Studiendauer und Nichtüberschreiten, nicht sublit aa
(Beginn spätestens in dem Kalenderjahr, in dem das 19. Lebensjahr vollendet wurde). „Mit 19 angefangen“ genügt nicht: Wer am
1. Dezember 2001 geboren ist und im Oktober 2021 mit 19 beginnt, hat 2020 das 19. Lebensjahr vollendet und bekommt nichts.
Vorschlag: „Ja, wenn Sie spätestens in dem Kalenderjahr begonnen haben, in dem Sie 19 geworden sind, …“; im Satz einen Fall mit
`beginnJahr := 2022` und `nein` ergänzen.

**3.2** `Fragen`, `frage_grundversorgung`: „außer das Kind ist erheblich behindert“ verschweigt, dass das Modell bei einem anderen
erheblich behinderten Kind derselben Person `offen` gibt (§ 2 Abs 10 dritter Satz nimmt „Personen“ aus).
Vorschlag: „Hat die Person ein anderes erheblich behindertes Kind, ist es offen.“

**3.3** `Fragen`, Dateikopf: Als erfüllt angenommen sind „Wohnsitz, Haushalt und Einkommen“. Die Ausschlüsse nach § 3 und § 5 Abs 2 bis 4
(etwa Unterhaltspflicht eines Ehegatten, gleichartige ausländische Beihilfe) sind weder modelliert noch genannt, obwohl jedes „Ja“ sie
voraussetzt.
Vorschlag: „… sowie kein Ausschluss nach § 3 oder § 5 Abs 2 bis 4“.

## Klasse 4: Prosa

* **4.1** `frage_anstaltspflege_150_euro`: Dem Satz „ist mindestens die Familienbeihilfe … 171,80 Euro“ fehlt „beizutragen“.
* **4.2** `Ausschluss.lean`, „Lesarten“ zu „Familienbeihilfe für ein Kind“: Für den August erhöht § 8 Abs 8 die Beihilfe für Sechs- bis
  Fünfzehnjährige um 121,40 €. Dass das Modell diesen Zuschlag bei § 2 Abs 5 lit c und Abs 6 nicht mitzählt, ist als Lesart zu nennen.
* **4.3** `Familienbeihilfe.lean`, „Nicht modelliert“ und `Anspruch.keinGrundImModell`: Dort stehen lit c bis e, g, i bis k, die
  Studienzeit-Verlängerungen und die Einkommensausnahmen noch als nicht modelliert. Vorschlag: auf die neuen Module verweisen.
* **4.4** `Verlaengerung.lean`, `litJ_kurzes_studium`: Der Klammerzusatz „außer der offenen COVID-19-Frage“ ist irreführend; bei weniger
  als zehn Semestern ist die Wertung `nein`, also gibt es auch mit `covidMoeglich` kein `offen`. Vorschlag: Klammer streichen.
* **4.5** `frage_zweimal_zwei_monate`: „ein Semester zugerechnet“ versteht man nicht ohne das Gesetz. Vorschlag: „ein Semester gutgeschrieben,
  weil ein früherer Abschnitt in der vorgesehenen Zeit abgeschlossen wurde“.

## Ohne Befund

Grenzmonate zu lit d (Matura 15. und 30. Juni), lit e (Dienstende 29. und 30. Juni), Altersdeckel bei Geburt am 15. und am 1. März; die
Reichweite von § 2 Abs 9 (lit d bis j, nicht c und k); § 10 Abs 2 bei § 2 Abs 10; § 5 Abs 1 lit e nur 2020 (§ 55 Abs 43); die
Beträge 171,80 € und 361,00 €.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Feld `selbstGeborenAm` mit Doc-Kommentar (Vaterschaft zählt nicht); der Befund nimmt eine Tochter als eigene Person. |
| 2.2 | Feld `inAusbildungImMonatNachDienst`; beide Felder verlangen die Ausbildung im abgefragten Monat. |
| 3.1 | Antwort nennt die Altersbedingung für den Studienbeginn, Satz belegt sie mit 2022. |
| 3.2 | Antwort und Satz um das andere erheblich behinderte Kind ergänzt (`offen`). |
| 3.3 | Kopf der Fragen nennt die Ausschlüsse nach § 3 und § 5 Abs 2 bis 4 als Annahme. |
| 4.1, 4.5 | Antworten in Alltagssprache ergänzt. |
| 4.2, 4.4 | Lesart und Doc-Kommentar ergänzt. |
| 4.3 | Die Liste in `FLAG/Familienbeihilfe.lean` verweist auf die neuen Module. |

## Nachtrag: letzte Durchsicht vor dem PR

Eine weitere Durchsicht durch ein KI-Modell fand vier Punkte, alle behoben:

| Klasse | Fund | Was geschah |
|---|---|---|
| 2 | Der Befund „Grundversorgung erst ab Oktober 2026“ war zu weit: Subsidiär Schutzberechtigte brauchten schon nach § 3 Abs 4 (bis 16. Oktober 2026, `NOR40272259`) einen Anspruch ohne Grundversorgung. | Befund, Satzname (`abs10_schliesst_erst_ab_oktober_2026_aus`) und Docstring auf § 2 Abs 10 beschränkt, § 3 unter „Nicht modelliert“. |
| 2 | Die Antwort zur Grundversorgung nannte nicht, dass Unionsrecht ungeprüft ist. | In Antwort und Dateikopf genannt. |
| 3 | `litJ` gab bei überschrittener Studiendauer `nein`, auch wenn § 2 Abs 9 lit b (COVID-19, ein weiteres Semester) in Betracht kommt. | Ergebnis `offen`, zwei Beispiele. |
| 4 | Die Beschreibung der Beispiele zu lit i widersprach der Lesart (Geburt am Vollendungstag zählt). | Berichtigt. |
