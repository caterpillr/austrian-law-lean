# Zweitprüfung: TirBSFG (§§ 1, 2, 4, 9), 29. 12. 2026

Geprüft gegen den lokalen RIS-Wortlaut (geltende und frühere Fassungen), ohne Lean-Build.
B = `AustrianLawLean/TirBSFG/Befugnis.lean`, F = `AustrianLawLean/Fragen/TirBSFG.lean`.

## Funde

1. **[1] B:197–202 `ausuebung`, B:109, F:36–41 `frage_ohne_befugnis`: § 2a macht das sichere „Nein“ falsch.** § 2a Abs 1: „Die Ausübung von
   Bergsportführertätigkeiten im Rahmen des Ausflugsverkehrs aus einem anderen Land oder einem anderen Staat ist zulässig, wenn …“; Abs 3
   berechtigt Drittstaatsangehörige „auch ohne die Befugnis“. § 37 Abs 1 lit a nennt § 2a Abs 1 und 3 als Befugnisgrund neben § 2.
   Ein rechtmäßig niedergelassener Führer aus Bayern erhält `ausgeschlossen`, ebenso in der Frage („ohne Befugnis“, Schitouren, Entgelt).
   „Nicht modelliert“ heilt das nicht. Kleinste Behebung: Eingabe `ausflugsverkehr` (§ 2a Abs 1 oder 3 erfüllt, als `Wertung`, offen lässt
   offen) in `Ausnahmefall`; in der Frage „ich komme nicht im Ausflugsverkehr aus einem anderen Land oder Staat (§ 2a)“.
2. **[1] B:15–16 (auch B:119–121): frühere Fassung von § 2 falsch wiedergegeben.** In der Fassung ab 31. 3. 2017 lautete Abs 1 „soweit in den
   Abs. 2 bis 6 nichts anderes bestimmt ist“, Abs 3 betraf schon damals die alpinen Vereine, der Ausflugsverkehr stand in Abs 4 bis 6.
   „§ 2 Abs 1 seit 2017“ unverändert und „§ 2 Abs 3 hatte damals den Ausflugsverkehr“ stimmen nicht (gleicher Fehler im Prüfblatt, Abschnitt 1).
   Behebung: „Abs 1 verwies 2017 bis 2021 auf Abs 2 bis 6; der Ausflugsverkehr stand in Abs 4 bis 6.“
3. **[2] B:192–195, 201 `Ausnahmefall`: „alpine Vereine“ fehlt.** § 2 Abs 3: „In- und ausländische alpine Vereine dürfen … ausüben, wenn …“.
   Jede Gruppe mit `nurMitglieder` und `ohneUeberschussEntgelt` (Firmensportklub) erhält `nichtAusgeschlossen`. Behebung: Feld `alpinerVerein`.
4. **[2] B:197–199 `ausuebung`, `befugt`: Umfang der Befugnis fehlt.** § 2 Abs 1: „nur von Berg- und Schiführern, …, Bergwanderführern,
   Schluchtenführern und Sportkletterlehrern nach den Bestimmungen dieses Gesetzes“. Ein Bergwanderführer ist „befugt“, darf aber keine
   Schitouren führen; `ausuebung true _` = `nichtAusgeschlossen`. Behebung: Docstring und Kopf: `befugt` = Befugnis, die gerade diese Tätigkeit
   umfasst (§§ 3, 15, 20, 25a, nicht geprüft).
5. **[2] B:260–261, 313: § 11 Abs 6 und 7 fehlen.** Andere Prüfungen ersetzen die Berg- und Schiführerprüfung durch Verordnung (Abs 6) oder werden
   mit Bescheid anerkannt (Abs 7); auch § 38 Abs 2 lässt alte Prüfungen gelten. Wer nur so eine Prüfung hat, erhält `unvollstaendig`.
   Behebung: Docstring von `pruefungAbgelegt` „oder ersetzende/anerkannte Prüfung (§ 11 Abs 6, 7, § 38 Abs 2)“, ebenso im Kopf.
6. **[2] B:305–308: Prüfungsdatum nach dem Antragstag gilt.** `pruefungAbgelegt := some ⟨2030,1,1⟩` ist „abgelegt“ und kann `ja` ergeben;
   § 4 Abs 4: „vor der Einbringung des Antrages abgelegt“. Behebung: `nachweisFehlt` auch bei `antragstag.lt pr`.
7. **[3] B:96–100 Befunde:** „Beispiele für … die verneinte Entscheidungsfähigkeit … stehen bei `verleihung`“: ein solches Beispiel gibt es nicht
   (auch nicht für verneinte Haftpflicht). `unter_18_ausgeschlossen` gilt nur ab 1. 1. 2020 (Hypothese `h1`), `ohne_entgelt_kein_nein` ist ein
   Einzelbeispiel. Beispiel ergänzen, Text einschränken.
8. **[3] B:86–92:** Beide LVwG-Entscheidungen betreffen die Befugnis als **Bergwanderführer** (§§ 16, 17 mit sinngemäßem § 9 Abs 2 lit a), nicht
   als Berg- und Schiführer. So benennen.
9. **[3] B:125:** „(1998 Gesetz außer Kraft)“; § 39 Abs 1 setzt das Tiroler Bergführergesetz LGBl. Nr. 14/**1988** außer Kraft.
10. **[3] B:60–62 Annahme 10:** unverständlich und falsch bezogen: „Dieses Erfordernis entfällt“ (Satz 3) betrifft die Fortbildung nach Satz 2,
    Satz 3 ersetzt das Prüfungszeugnis nicht, und er wurde gelesen (er ist oben verwendet). Die Nummer steht zudem zwischen 6 und 7.
11. **[3] B:12–13:** „denselben Wortlaut bis auf die Namen des EU-Berufsgesetzes“: auch das Zitat des Strafregistergesetzes (Abs 2) ist anders.
12. **[3] B:448:** „Schischulbetrieb erlaubt“; das Ergebnis heißt ausdrücklich nur `nichtAusgeschlossen`.

## § 1 Abs 2 (bisher nicht blind geprüft)

Aus dem Wortlaut vorab entschieden: Entgelt genügt; die bloße **Absicht** eines sonstigen Vorteils genügt („zur Erzielung“), auch für fremde
oder gemeinnützige Zwecke; ohne beides ist die Tätigkeit nach der Legaldefinition eher nicht erwerbsmäßig. Vergleich: `entgelt || vorteil → gilt`
richtig; `offen` ohne beides ist vorsichtiger als meine Antwort, kein Fehler. **[3]** Annahme 2 (B:47–48) sollte die Gegenlesart (abschließende
Definition, also „nein“) nennen und `vorteil` als „auf einen wirtschaftlichen Vorteil gerichtet“ beschreiben (B:168–169). § 1 Abs 1, 3, 4 und
die Grenze 2./3. 7. 2021: keine Funde. Das Zitat ist wörtlich.

## Was geprüft wurde

| Stelle | Übergang/Beginn | Fristende | Reichweite der Ausnahmen | Sätze nur aus der Definition |
| --- | --- | --- | --- | --- |
| § 1 | §§ 38, 39 gelesen, Fassung 3. 7. 2021 | keines | Abs 4 lit a bis c stimmt | `geltung_fassung_grenze` |
| § 2 | Fassung 2017 verglichen (Fund 2) | keines | Funde 1, 3, 4 | `ausuebung_ohne_befugnis` |
| § 4 | Fassungen 2016, 2020, 2021; Frühjahr 2020: kein Antrag modellierbar, dessen Ergebnis an einer Verfahrensfrist hängt | 3 Monate, 4 Jahre: Grenzen rechnen richtig, Verschiebung als Lesart genannt | Abs 4 Satz 3 richtig; Fund 5, 6 | `unter_18_ausgeschlossen`, `tilgung_hebt_fiktion` |
| § 9 | Abs 1 bis 4 seit 2014 gleich | Verzicht richtig | lit a bis c stimmt | `entzug_ab_drei` (Grenze, in Ordnung) |

Zitate im Kopf und der Rechtssatz zu VwGH 99/10/0126: wörtlich, keine Funde. Fragen 1 bis 3: eigene Antwort gleich. Frage 4: Fund 1.

## Erledigung

* 1: Eingabe `ausflugsverkehr` (§ 2a Abs 1 oder 3, Wertung) und Ausgang `offen`; die Frage nennt die Annahme.
* 2: Frühere Fassung des § 2 richtig wiedergegeben (auch im Prüfblatt).
* 3: Eingabe `alpinerVerein`. 4, 5: Bedeutung von `befugt` und `pruefungAbgelegt` als Annahmen. 6: Prüfungstag nach dem Antragstag zählt nicht.
* 7 bis 12: Texte berichtigt.
