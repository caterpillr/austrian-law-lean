# Review: K-KBBG Förderung, Tagesbetreuung, Kleingruppen, Personal, zweiter Durchgang (26. 12. 2026)

Gegenstand: `AustrianLawLean/KKBBG/{Foerderung,Tagesbetreuung,Personal}.lean`, `AustrianLawLean/Fragen/KKBBGFoerderung.lean`.
Vorgehen: zuerst Gesetzestext (mit Anlage 1) und eigene Antworten, danach der Code, zuletzt die Erledigung des ersten Reviews.
Nichts gebaut.

## Ergebnis

**Klasse 1: 0, Klasse 2: 4, Klasse 3: 4, Klasse 4: 1.**
Keine verdrehte Ungleichung und keine falsche Rundungsrichtung. Die Antworten der Fragen stimmen mit den eigenen Antworten überein.

## Klasse 2

**2.1 Feststehender Ersatz bleibt bei alter Ausbildung unbeachtet.** `Tagesbetreuung.lean`, `ausbildungErfuellt`.
Bei `altausbildung = true` und weniger als 320 Einheiten kommt `.offen`, bevor `ersatz` gelesen wird.
Gegenbeispiel: `ausbildungErfuellt ⟨2027, 1, 1⟩ 300 0 0 true .ja = some .offen`, ohne alte Ausbildung aber `some .ja`. Nach § 46 Abs 2
ersetzt die Verordnung die Ausbildung; das kann durch eine zusätzliche alte Ausbildung nicht schlechter werden.
Vorschlag: im Zweig `einheiten < 320` `if ersatz = .ja then .ja else .offen`, dazu ein Beispiel in `eignung_beispiele`.

**2.2 Beitragsverbot ohne seine Altersgrenze.** `Tagesbetreuung.lean`, `beitragZulaessig`, `beitrag_grenzen`.
Der Docstring nennt auch § 36 Abs 2 lit e. Dort gilt das Verbot nur „für Kinder bis zum Beginn der Schulpflicht“.
Gegenbeispiel: Entgelt für ein schulpflichtiges Kind in einer alterserweiterten Gruppe (§ 42a, §§ 36 bis 42 gelten):
`beitragZulaessig false 100 0 = false`, obwohl lit e dafür nichts verbietet.
Vorschlag: § 36 Abs 2 lit e aus dem Docstring nehmen und unter „Nicht modelliert“ nennen, oder eine Eingabe für die Schulpflicht.

**2.3 Geltungsbeginn: Aussage weiterhin falsch (Rest von Fund 2.5 des ersten Reviews).** `Foerderung.lean`, „Geltungsbeginn“:
„Die Funktionen mit `stichtag` oder `kalenderjahr` antworten vor ihrem Beginn mit `none`“. `kindergartensatzAb` hat `stichtag`,
gibt `Bool` und antwortet für jeden Tag (auch vor dem 1. 9. 2024). `nachKinderzahl` und `bonusNachKinderzahl` geben vor dem
1. 9. 2027 mit Absicht den Betrag zurück, auch für Tage, an denen es die Förderung noch nicht gab.
Vorschlag: „`elternbeitragsersatz`, `pflichtjahrErsatz`, `zuschussKindergarten`, `zuschussTagesstaette` und
`foerderartAlterserweitert` antworten vor ihrem Beginn mit `none`; `kindergartensatzAb` und die Kürzungen nach der Kinderzahl
prüfen keinen Beginn.“

**2.4 „Alle Funktionen setzen das voraus“ widerspricht § 42b.** `Foerderung.lean`, Lesart „Nur öffentliche Einrichtungen“.
§ 42b Abs 1 leistet „unabhängig vom Vorliegen der Voraussetzungen nach § 36“ an die Trägerin eines Kindergartens; § 42d fördert
Trägerinnen von Horten ohne die Beschränkung des § 36 Abs 1. Der Satz stammt aus der Erledigung von Fund 2.4.
Vorschlag: auf die Funktionen zu den §§ 36 bis 42a beschränken und §§ 42b und 42d ausnehmen.

## Klasse 3

**3.1 „Förderbar: ja“ aus einer nur notwendigen Bedingung.** `Tagesbetreuung.lean`, `anstellungFoerderbar`, `anstellung_beispiele`.
§ 51 Abs 2: „darf nur gewährt werden, wenn“; Abs 4 verlangt außerdem die Voraussetzungen der Verordnung nach Abs 3 (lit a und b).
Die Funktion gibt `.ja`, sobald lit a bis f erfüllt sind.
Vorschlag: Feld `verordnungErfuellt : Wertung` (oder bei erfülltem Abs 2 höchstens `.offen`).

**3.2 Fragen ohne Kärnten.** `Fragen/KKBBGFoerderung.lean`. Nur `frage_anmeldung_nach_dem_fuenfzehnten` und
`frage_eine_fachkraft_13` nennen Kärnten; die übrigen zwölf Fragen nicht, und jede steht für sich.
Vorschlag: in jede Frage „in Kärnten“ oder „nach dem K-KBBG“ mit „Kärnten“ aufnehmen.

**3.3 Satznamen nicht eindeutig.** Schon anderswo vergeben: `oeffnung_grenzen`, `freistellung_grenzen`, `grundbetrag_beispiele`,
`zahlung_beispiele`, `antrag_grenzen` (`Foerderung.lean`), `fortbildung_beispiele` (`Personal.lean`), `aufhebung_beispiele`,
`antrag_beispiele`, `kleingruppe_grenzen` (`Tagesbetreuung.lean`), `frage_sexualdelikt` (Fragen, auch in `Fragen/Tilgung.lean`).
`kleingruppe_grenzen` steht zudem unqualifiziert in der Zeile „Modultabelle“ (auch in `TKBG/GruppenAusnahmen.lean`), der
Verweis der Webseite ist damit mehrdeutig.
Vorschlag: mit Modulbezug umbenennen (etwa `kaernten_kleingruppe_grenzen`) und die Modultabelle nachziehen.

**3.4 Antragsfrist für Jahre, für die es sie nicht gab.** `Foerderung.lean`, `antragRechtzeitig`.
§ 41 Abs 1 (Antrag für das Kalenderjahr) gilt seit 1. 9. 2024; für 2025 war nach Art II Abs 5 LGBl. Nr. 56/2024 bei Förderung im
Dezember 2024 die neue Förderung zu gewähren. `antragRechtzeitig 2025 ⟨2024, 9, 15⟩ = .nein` und `antragRechtzeitig 2010 …`
antworten trotzdem fest.
Vorschlag: `jahr ≤ 2025` gibt `.offen`.

## Klasse 4

**4.1 Übergangsrecht zum Entzug fehlt.** `Tagesbetreuung.lean`, `entzugWegenUntaetigkeit`. Art II Abs 3 LGBl. Nr. 72/2014
(Anlage 1): Für § 45 Abs 5 lit b zählen nur Zeiten ab dem 1. 1. 2015. `entzugWegenUntaetigkeit ⟨2010, 1, 1⟩ ⟨2016, 6, 1⟩ .nein`
gibt `.ja`, richtig wäre `.nein`. Wirkt nur für zurückliegende Stichtage.
Vorschlag: im Docstring und unter „Nicht modelliert“ nennen, oder `seit` auf frühestens 1. 1. 2015 setzen.

## Erledigung des ersten Reviews

Nachgeprüft: 1.1 bis 1.4, 2.1 bis 2.4, 2.6 und 3.1 bis 3.5 sind umgesetzt und passen zum Text, mit den Resten 2.1 (zu 1.4)
und 2.4 (zu 2.4) oben. 2.5 ist nur teilweise erledigt (2.3 oben).

## Rechtsprechung

Wiederholt am 26. 12. 2026 unter den RIS-Bezeichnungen: Norm `KBBG Krnt 2011` (VwGH), `KinderbetreuungsG Krnt 2011` (VfGH),
`Krnt KBBG` (VwGH, LVwG), Gesetzestitel in den Entscheidungstexten (VwGH): je 0 Treffer. Suchworte „Kinderbetreuungsgesetz UND
Kärnten UND Tagesmutter“ (LVwG): ein Treffer aus der Steiermark, zu anderem Recht. „Ohne Treffer“ in den Köpfen bleibt richtig.

## Eigene Antworten (vor dem Vergleich)

Anmeldung am 20.: halber Ersatz. 19 Stunden: Tagesdauer ohne Bedeutung. § 42b neben § 37: nein. 65 Stunden: nicht mehr Zuschuss.
52 Wochen: kein weiterer Bonus. Zehn Kinder ab September 2027: um ein Drittel gekürzt. Antrag am 1. 7. 2027: zu spät. Hort mit
14 Meldungen: offen. 30 Monate Kinderbetreuungsgeld: kein Entzug. Sieben Kinder: nicht zu bewilligen. Sperre ohne Bewilligung:
kein Aufhebungsgrund genannt. Sexualdelikt: Eignung verneinen. 13 Kinder 2027/28: zwei Fachkräfte. Zwei unter Dreijährige:
wie Kindergarten.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `ausbildungErfuellt`: bei weniger als 320 Einheiten führt `ersatz = .ja` zu `ja`; zwei Beispiele. |
| 2.2 | Verweis auf § 36 Abs 2 lit e aus dem Docstring genommen, die Grenze unter „Nicht modelliert“ genannt. |
| 2.3 | „Geltungsbeginn“ zählt die Funktionen mit `none` namentlich auf. |
| 2.4 | Lesart auf die §§ 36 bis 42a beschränkt. |
| 3.1 | `anstellungFoerderbar` verlangt zusätzlich die Voraussetzungen der Verordnung (`verordnungErfuellt`). |
| 3.2 | Die Fragen nennen Kärnten. |
| 3.3 | Doppelte Satznamen mit dem Zusatz `_kkbbg`. |
| 3.4 | `antragRechtzeitig`: `offen` für Jahre bis 2025. |
| 4.1 | `entzugWegenUntaetigkeit` zählt nur Zeiten ab 1. Jänner 2015; Beispiel. |
