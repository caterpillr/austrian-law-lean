# Zweites Review: SchOG § 7 Abs 8 und EuWO §§ 79, 80 (23. 12. 2026)

Umfang: die Änderungen in `AustrianLawLean/SchOG/Schulversuche.lean`, `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean`,
`AustrianLawLean/Fragen/Schulversuche.lean`, `AustrianLawLean/EuWO/Wahlvorschlag.lean`, `AustrianLawLean/Fragen/Europawahl.lean`,
`CORRECTIONS.md` und `site/befunde.md`. Verglichen mit `NOR40264621` (§ 7 SchOG), AB 1707 BlgNR XXV. GP (Bericht und Gesetzestext),
Antrag 2254/A XXV. GP, `NOR12015733` (§ 79 EuWO), `NOR40116112` (§ 80), `NOR40137016` (§ 84), `NOR40161140` (§ 77), `NOR40166685`
(§ 67 VfGG), `NOR40166299` (§ 68 VfGG) und den gespeicherten RIS-Ausgaben zu den VfGH-Entscheidungen. Keine neuen RIS-Abrufe,
kein Build. Keine Rechtsauskunft.

## Ergebnis

Klasse 1: keine. Klasse 2: ein Fund. Klasse 3: zwei Funde. Klasse 4: fünf Punkte.

## Klasse 2: Ergebnis widerspricht dem Text

### 1. Bescheid vor der Verlautbarung der Bundeswahlbehörde: ziffernmäßige Rüge an keinem Tag möglich
`EuWO/Wahlvorschlag.lean`: `befund` (Zweig `.ziffernmaessig`), `bescheid`, `ziffern_rechtzeitig_gdw`.

§ 79 Abs 1 erlaubt den Einspruch auch gegen die Ermittlungen einer Landeswahlbehörde, binnen drei Tagen nach deren Verlautbarung
(§ 76 Abs 6). Die Bundeswahlbehörde stellt ihr Ergebnis erst auf Grund der Niederschriften nach § 76 fest (§ 77 Abs 1). Ein
abweisender Bescheid kann also vor der Verlautbarung nach § 78 Abs 4 zugestellt werden; die Texte schließen das nicht aus (§§ 76 und
78 lagen hier nicht vor). Das Modell lässt diese Eingabe zu (`bescheid` verlangt nur, dass die Zustellung nicht vor dem Einspruch
liegt) und rechnet die Woche allein ab der Zustellung.

Gegenbeispiel (aus dem Code gerechnet, Tageszahlen): Verlautbarung nach § 80 am Tag 100, Ermittlungen der Landeswahlbehörde am
Tag 80 verlautbart, Einspruch am Tag 81, Bescheid am Tag 85 zugestellt. Vor Tag 100 ist das Ergebnis `zuFrueh`, ab Tag 100 immer
`verspaetet`. Die Anfechtung ginge damit nie. Bei Zustellung am Tag 95 endet die Frist am Tag 102 statt am Tag 107.

§ 80 lässt die Feststellung „Innerhalb einer Woche vom Tag der Verlautbarung“ anfechten, und vor der Verlautbarung ist die
Anfechtung unzulässig (VfGH WI2/2024). WI2/2014 verschiebt den Beginn auf die Zustellung; zu einem Bescheid, der vor der
Verlautbarung zugestellt wird, sagt die Entscheidung nichts. Ein festes `verspaetet` trägt keine der Quellen.

Vorschlag: bei Zustellung vor der Verlautbarung `offen` ausgeben (in `ziffern_rechtzeitig_gdw` die Bedingung `v ≤ z` ergänzen) und
ein Beispiel mit Einspruch gegen eine Landeswahlbehörde aufnehmen. `musterWeg` deckt nur den Fall ab, in dem die angegriffene
Ermittlung am Tag der Verlautbarung nach § 80 verlautbart wird.

## Klasse 3: Aussagen weiter als Quellen oder Satz

### 2. Ein Einspruch ohne Begründung gilt als wirksam
`einspruchWirksam`, `Einspruchsweg.betrifftPunkt`, `zwei_wege`, `frage_anfechtung_nach_einspruch`.

§ 79 Abs 2 verlangt, hinreichend glaubhaft zu machen, warum die Ermittlungen dem Gesetz nicht entsprechen; sonst kann der
Einspruch ohne Überprüfung abgewiesen werden. Der Rechtssatz WI-1/87, auf den die Analogie zum Instanzenzug gestützt ist, stellt
darauf ab, welche Rechtswidrigkeiten der Einspruch »hinlänglich und wirksam substantiierend« geltend gemacht hat (zu § 105 Abs 2
NRWO 1971). Das Modell gibt `rechtzeitig` aus, wenn der Einspruch den Punkt nur rügt. „Nicht modelliert“ nennt die Begründung,
Satz und Frage setzen aber nichts dazu voraus, und die Antwort ist ein „Ja“.

Vorschlag: im Docstring von `betrifftPunkt` und in den Annahmen der Frage „hinlänglich begründet (§ 79 Abs 2)“ ergänzen.

### 3. `site/befunde.md`: „andere Rügen sind dann schon verspätet“
Der neue Eintrag sagt das ohne Bedingung. `zwei_wege` hat die Voraussetzung `v + 7 < e`: Verspätet sind andere Rügen nur, wenn seit
der Verlautbarung mehr als eine Woche vergangen ist. Wird der Bescheid rasch zugestellt, sind sie noch offen. Außerdem fehlt, dass
der Satz zum Fristbeginn in WI2/2014 das Ergebnis nicht trug und dass „nicht neu in Gang gesetzt“ eine Analogie zu WI-1/87
(Nationalratswahl) ist. Beides steht im Modul, nicht im Eintrag.

Vorschlag: „… andere Rügen können dann schon verspätet sein“, mit einem halben Satz zur Reichweite der Entscheidung.

## Klasse 4: kleinere Unschärfen

4. `SchOG/Schulversuche.lean`, `## Nicht modelliert`, nennt weiter „Privatschulen mit Öffentlichkeitsrecht (Abs 2)“. Sie zählen
   jetzt beim Anteil mit. In `SchulversucheAllaussagen.lean` ist der Satz auf das Einvernehmen mit dem Schulerhalter eingeschränkt,
   im Ausgangsmodul nicht.
5. `SchOG/Schulversuche.lean`, Kopf: „die Trennung der Pflichtschulen nach Bundesländern hebt das nicht auf“ ist in beide
   Richtungen lesbar. Gemeint ist offenbar: ‚schulartübergreifend‘ hebt die Trennung nach Bundesländern nicht auf.
6. `EuWO/Wahlvorschlag.lean`, Befund „Zwei Wege“: „Ohne fristgerechten Einspruch zum gerügten Punkt … (`ohne_einspruch_nie`)“.
   Der Satz deckt nur `einspruch = none`; den verspäteten oder den falschen Punkt betreffenden Einspruch trägt
   `ziffern_rechtzeitig_gdw`.
7. `befund` rechnet auch die Woche ab Zustellung ohne Verschiebung am Wochenende. Das setzt voraus, dass § 84 Abs 1 EuWO auch
   für diese Frist gilt, deren Beginn nach WI2/2014 aus § 68 Abs 1 VfGG kommt. Die Annahme sollte beim Docstring stehen.
8. `CORRECTIONS.md` hat keine Zeile zur EuWO. Die veröffentlichte Fristrechnung und `frage_anfechtung` sind jetzt auf Rügen
   eingeschränkt, die nicht die ziffernmäßigen Ermittlungen betreffen (geschärfte Lesart, `AGENTS.md` 3.4).

## Ohne Fund

* **SchOG:** Das Materialienzitat steht wörtlich (samt Schreibfehler) im Bericht AB 1707 und im Antrag 2254/A unter
  ‚Zu Z 4, 51 (§ 7, § 130b – Schulversuche)‘. Abs 8 im Gesetzestext des Berichts gleicht `NOR40264621`. Die Zählung nach den
  Materialien ist als Lesart ausgewiesen. Die Sätze sagen, was Befunde und Fragen sagen; die beiden Gegenbeispiele zu den
  Umkehrungen stimmen.
* **EuWO, Zitate:** Die Zitate aus §§ 67, 68 VfGG, §§ 79, 80, 84 EuWO, WI2/2014 (Entscheidungstext Punkt 1.3 und Rechtssatz),
  WI-1/87 (Leitsatz und Rechtssatz), WI1/2025, WI4/2013 stehen wörtlich in den Quellen; Daten und ECLI passen. WI9/2020 und
  WI2/2020 sind richtig wiedergegeben.
* **Fristende:** Einspruch bis zum dritten Tag ohne Verschiebung (§ 84 Abs 1), Anfechtung bis zum siebten Tag.
* **Wahlwerber:** `wahlwerberLegitimation` behauptet nie `ja`; die Übertragung von den Gemeindewahlen ist als Analogie
  gekennzeichnet, die abweichende Stelle WI4/2013 genannt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 2: Zustellung vor der Verlautbarung | `befund` gibt dann `offen`; `ziffern_rechtzeitig_gdw` verlangt die Zustellung nicht vor der Verlautbarung; Beispiel ergänzt. |
| Klasse 3: Einspruch ohne Begründung | `betrifftPunkt` und die Annahmen der Frage verlangen die hinlängliche Begründung. |
| Klasse 3: Befund auf der Seite | Voraussetzung (mehr als eine Woche), Analogie und Gewicht des Satzes aus WI2/2014 ergänzt. |
| Klasse 4: Privatschulen unter Nicht modelliert | Auf die Regeln in Abs 2 eingeschränkt. |
| Klasse 4: ‚hebt das nicht auf‘ | Umformuliert. |
| Klasse 4: `ohne_einspruch_nie` | Satz auf jeden unwirksamen Einspruch verallgemeinert. |
| Klasse 4: § 84 Abs 1 beim Ende ab Zustellung | Als Annahme bei `befund` genannt. |
| Klasse 4: `CORRECTIONS.md` | Zeile ergänzt. |
