# Zweites Review: EuWO, Wahltag (§§ 4 bis 9a, 39 bis 61, 84, 85)

Gegenstand: `AustrianLawLean/EuWO/Wahlbehoerden.lean`, `AustrianLawLean/EuWO/Wahlhandlung.lean`,
`AustrianLawLean/EuWO/Stimmabgabe.lean`, `AustrianLawLean/Fragen/EuropawahlWahltag.lean`.

Reihenfolge: zuerst Normtexte (dazu § 91), Signaturen und Fragen ohne Antworten, eigene Antworten; dann das Modell; zuletzt
`reviews/2026-12-25-euwo-wahltag.md`. Kein Build, keine RIS-Abfrage.

## Eigene Antworten vor dem Modell

Verbotszone: Nein. Kein Ausweis, bekannt: offen bis ja (§ 53 Abs 3 spricht vom Nichtbesitz, nicht vom Vergessen; Einspruch).
Wahlkarte ohne Ausweis: Nein oder offen. Verschrieben: Ja, auf Verlangen. Zeugin zehn Tage vorher: Ja, wenn wahlberechtigt und
richtig namhaft gemacht. Acht Stunden: Grundbetrag 100 Euro. Vier von neun Beisitzern: Nein. Bis 18 Uhr: Nein. Grenztage zur
Wahl am 10. Juni 2029: Zeugen 31. Mai, Austausch 7. Juni, besondere Wahlbehörden 20. Mai.

## Ergebnis

Keine Funde der Klasse 1. Zahlen, Schwellen und Grenztage stimmen mit dem Wortlaut. Ein Fund der Klasse 2, vier der Klasse 3,
vier Unschärfen.

## Funde

### 1. Klasse 2: Verfall auch für echte, befugt hergestellte Stimmzettel

`EuWO/Stimmabgabe.lean`, `verfallMoeglich`, Satz `verfall_nur_bei_abs5`. § 61 Abs 5: „Hierbei können unbefugt hergestellte
amtliche Stimmzettel oder Stimmzettel, die einem amtlichen Stimmzettel gleichen oder ähnlich sind, für verfallen erklärt
werden, ohne Rücksicht darauf, wem sie gehören.“ Die Funktion gibt für jede Tat `.herstellenOderVerbreiten` `true`. Wer
echte, auf Anordnung der Bundeswahlbehörde hergestellte Stimmzettel unbefugt verteilt, ist strafbar, diese Stimmzettel können
aber nicht für verfallen erklärt werden. Der Doc-Kommentar („Nur bei unbefugt hergestellten oder gleichenden Stimmzetteln“)
verspricht eine Bedingung, die die Funktion nicht liest.

Vorschlag: `verfallMoeglich (unbefugtHergestellt gleichtOderAehnelt : Bool) : Bool := unbefugtHergestellt || gleichtOderAehnelt`,
mit dem Beispiel `verfallMoeglich false false = false` (echter Stimmzettel, unbefugt verteilt); Name des Satzes und
Modultabelle nachziehen.

### 2. Klasse 3: Ausweis „vergessen“ ist nicht Ausweis nicht besessen

`Fragen/EuropawahlWahltag.lean`, `frage_ohne_ausweis`; `EuWO/Wahlhandlung.lean`, `zulassung`. § 53 Abs 3: „Besitzt der Wähler
eine Urkunde oder Bescheinigung der in Abs. 2 bezeichneten Art nicht, so ist er dennoch zur Stimmabgabe zuzulassen, wenn er der
Mehrheit der Mitglieder der Wahlbehörde persönlich bekannt ist und kein Einspruch gemäß § 57 Abs. 1 erhoben wird.“ Die Frage
(„Ich habe meinen Ausweis vergessen“) wird mit „Ja“ beantwortet. Wer einen Pass besitzt und ihn zu Hause lässt, fällt nach
dem engen Wortsinn nicht unter Abs 3. Das Modell liest „besitzt nicht“ als „legt nicht vor“, ohne das zu nennen.

Vorschlag: Frage auf „Ich besitze keinen amtlichen Lichtbildausweis“ ändern (Antwort bleibt „Ja, wenn …“) und im Kopf von
`Wahlhandlung.lean` unter „Lesarten“ festhalten, dass offen ist, ob Abs 3 auch den vergessenen Ausweis deckt; oder die Antwort
auf „Offen“ setzen.

### 3. Klasse 3: Festes „Ja“ zur Wahlzeugin ohne die Voraussetzungen

`Fragen/EuropawahlWahltag.lean`, `frage_wahlzeuge`. § 47 Abs 1: „zwei wahlberechtigte Wahlzeugen“, namhaft zu machen „durch
den zustellungsbevollmächtigten Vertreter der Partei oder einer von diesem bevollmächtigten Person schriftlich“ bei der
Bezirkswahlbehörde. Die Antwort nennt nur Frist und Höchstzahl; der Satz setzt `wahlberechtigt = true`, die Frage sagt das
nicht.

Vorschlag: „Ja, wenn ich wahlberechtigt bin und der zustellungsbevollmächtigte Vertreter oder eine von ihm bevollmächtigte
Person mich schriftlich bei der Bezirkswahlbehörde namhaft macht; …“.

### 4. Klasse 3: Eingetragene Wähler mit ausgestellter, aber nicht mitgebrachter Wahlkarte

`EuWO/Wahlhandlung.lean`, `wahlkartenwaehlerDarfHier`. `wahlkartenwaehlerDarfHier false true = true`. § 56 Abs 2 verlangt vom
Wahlkartenwähler auch vor der eigenen Behörde die Stimmabgabe, „nachdem er die Wahlkarte der Wahlbehörde übergeben hat“.
`mitWahlkarte = false` unterscheidet nicht zwischen „keine ausgestellt“ und „nicht dabei“.

Vorschlag: Eingaben `ausgestellt` und `dabei` (`if ausgestellt then dabei else eingetragenHier`) oder mindestens die Annahme im
Doc-Kommentar nennen, dass für den Wähler ohne `mitWahlkarte` keine Wahlkarte ausgestellt ist. Dieselbe Annahme betrifft
`zulassung` mit `wahlkarte = false`.

### 5. Klasse 3: Aufheben im Berichtigungsverfahren fest mit „nein“

`EuWO/Wahlbehoerden.lean`, `aufhebungMoeglich`. § 5 Abs 3 nennt im zweiten Satz „aufheben oder abändern“, im dritten nur, dass
die Entscheidungen „nicht abgeändert werden“ können. Die Lesart „auch nicht aufgehoben“ steht im Doc-Kommentar, ist aber fest
verdrahtet, ohne Gegenlesart an einem Beispiel (AGENTS.md, „Offene Lesarten nicht im Code entscheiden“).

Vorschlag: Eingabe `aufheben : Bool`; im Berichtigungs- und Beschwerdeverfahren Abändern `nein`, Aufheben `offen`.

## Unschärfen (Klasse 4)

6. Ohne Stichtag antworten auch Funktionen zu Bestimmungen in der Fassung ab 2024 (§ 91 Abs 17): `ersatzZaehlt` (§ 7 Abs 3),
   `zellenGenuegen` (§ 44 Abs 6), `darfBetreten` (§ 51 Abs 1), `personenInZelle` (§ 52 Abs 1), `wahlortAnstalt` (§ 58),
   `akkreditierteZulaessig` (§ 59). Die Köpfe schränken `none` auf „Funktionen mit Wahltag“ ein. Vorschlag: Wahltag ergänzen
   oder in den Köpfen diese Funktionen als „nur Fassung ab 2024“ nennen.
7. `EuWO/Stimmabgabe.lean`, `vermerk`: Das Feld `karteUebergeben` ist immer `true` und damit kein Modell. Streichen oder als
   Satz im Doc-Kommentar führen.
8. `beschlussfaehig` mit `bestellt = 0`, `anwesend = 0` gibt für die übrigen Behörden `some true`; `barrierefreiheit` nimmt
   `frei > lokale` an. Vorschlag: unmögliche Eingaben mit `none` abfangen (bei `beschlussfaehig` auch `bestellt < anwesend`).
9. `stimmzettelStrafe` verlangt `unbefugt` auch für gleiche oder ähnliche Stimmzettel. Im Satzbau des § 61 Abs 5 („Wer
   unbefugt amtliche Stimmzettel oder wer den amtlichen Stimmzetteln gleiche oder ähnliche Stimmzettel in Auftrag gibt, …“)
   kann „unbefugt“ auch nur beim ersten Glied stehen. Vorschlag: als Lesart nennen.

## Prüfblatt

Nochmals gelesen: §§ 41 und 42 (Ausstattung und Lage der Wahllokale; Pflichten und Ermessen ohne Einfluss auf die gerechneten
Regeln), § 83 (nur der Weg schriftlicher Anbringen), §§ 86 bis 90 (Abgabenfreiheit, Sprache, Verweisungen, Vollziehung). „no
effect“ trägt. Die Zeile zu § 8 im Prüfblatt („none vor 2024“) trifft nicht zu: `wahlleiterAllein` hat keinen Wahltag (§ 8 gilt
unverändert seit 1996, also ohne Folge).

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2: Verfall | `verfallMoeglich` hat die Eingaben unbefugt hergestellt und gleicht oder ähnelt; `verfall_nur_bei_abs5` neu gefasst. |
| Frage ohne Ausweis | Frage neu: weder Ausweis noch andere Bescheinigung. |
| Frage Wahlzeuge | Voraussetzungen des § 47 Abs 1 in der Antwort. |
| `wahlkartenwaehlerDarfHier` | Eingaben Wahlkarte ausgestellt, übergeben, eingetragen. |
| `aufhebungMoeglich` | Eingabe `aufheben`; Aufheben im Berichtigungs- und Beschwerdeverfahren `offen`. |
| Funktionen ohne Wahltag | In den Köpfen genannt. |
| `vermerk` | Konstantes Feld gestrichen. |
| `beschlussfaehig`, `barrierefreiheit` | `none` bei 0 bestellten Beisitzern bzw. mehr barrierefreien als vorhandenen Lokalen. |
| `stimmzettelStrafe` | Lesart zu „unbefugt“ genannt. |
