# Zweitreview: Vergabe-Nachprüfung OÖ, Tirol, Wien (Fristen)

Stand 30. 12. 2026. Geprüft ohne RIS-Abfrage gegen die gespeicherten Gesetzestexte und RIS-Seiten. Kein Build und keine Tests
ausgeführt (nur semantische Prüfung). Die sechs Fragen wurden vor dem Öffnen des Codes selbst beantwortet: gleiche Ergebnisse
(OÖ Post: 17. 6. 2026; OÖ Bieter: 30 Tage bis 1. 4. 2026, also Nein; Tirol E-Mail: 12. 6., also Nein; Tirol Feststellung:
28. 2. 2027 ist Sonntag, also 1. 3.; Wien: 27. 7., also Nein; Wien Mutwillen: Deckel 20.000 Euro, also Nein). Zahlen, Fristen,
und/oder, Ausnahmen, Zuständigkeit der Ziffern und Übergang stimmen, soweit nicht unten genannt.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zur Quelle)

**2.1 VwGH Ra 2018/04/0141 nur zur Hälfte wiedergegeben** (`WienVergaberechtsschutz/Fristen.lean:53`). Der Kopf sagt, nach § 36 Abs 2
WVRG 2014 sei die Frist von sechs Monaten ab der Zuschlagserteilung gelaufen, nicht ab der Kenntnis. Der Rechtssatz sagt weiter,
dass diese objektive Frist wegen EuGH C-166/14 (MedEval) und VwGH 2015/04/0004 »unangewendet zu bleiben« hat; sie werde auch nicht
in eine Kenntnisfrist umgedeutet. So wie es steht, liest man, die Frist habe gegolten.
*Fix:* Satz ergänzen: „Diese objektive Frist bleibt nach dem VwGH unionsrechtlich (EuGH C-166/14, MedEval) unangewendet.“

## Klasse 3 (überzogen, Fall fehlt)

**3.1 Postaufgabe wahrt nicht die Grenze Zuschlag** (`LandesVergabe/Fristkern.lean:45-48`; Lesart „Antragstag“ in
`OoeVergaberechtsschutz/Fristen.lean:34`, `TirVergabenachpruefung/Fristen.lean:34`, `WienVergaberechtsschutz/Fristen.lean:36`).
`antragstag` ist auch der Tag der Postaufgabe und wird zugleich mit dem Zuschlag verglichen. § 33 Abs 3 AVG nimmt nur den
Postlauf aus **Fristen** aus; „bis zur Zuschlagserteilung“ ist eine Grenze der Zuständigkeit, für die keine gelesene Fundstelle die
Postaufgabe genügen lässt. Beispiel (OÖ): Post am 5. 6. aufgegeben, Zuschlag am 8. 6., Einlangen am 9. 6.: Das Modell liefert
`.bis 17. 6.` statt „nicht mehr zulässig“ oder offen.
*Fix:* Entweder getrennte Eingabe `einlangen` für die Zuschlagsgrenze, oder Docstring und drei Lesarten ändern: „Für die Grenze
Zuschlag ist `antragstag` als Tag des Einlangens einzusetzen; ob die Postaufgabe genügt, ist nicht belegt.“

## Klasse 4 (Unschärfen)

1. **Amtsstunden zu weit** (dieselben drei Lesarten). LVwG Tirol 1681-5 sagt das für E-Mail, Telefax und ERV; nach derselben
   Kundmachung wahren Eingaben über elektronische Zustelldienste (§ 33 Abs 3 AVG) die Frist auch außerhalb der Amtsstunden.
   Für OÖ und Wien ist es eine Übertragung (Kundmachung des jeweiligen Gerichts nicht gelesen). *Fix:* „per E-Mail, Telefax oder
   ERV“; bei OÖ/Wien „Analogie“.
2. **COVID-Kopf** (`Fristkern.lean:27`): „bis 30. April 2020“ gilt nicht für `antragAusgang`, das `covidBetroffenAntrag` nutzt
   (Beginn bis 5. 4.). *Fix:* „Nachprüfungsanträge nur bei Beginn bis 5. April 2020“.
3. **Entscheidungsfristen an freien Tagen:** Die Länderköpfe nennen nur „Verschiebung nach § 33 Abs 2 AVG“. Die
   Entscheidungsfunktionen geben zwischen rechnerischem und verschobenem Tag `offen`. *Fix:* in den Lesarten nennen.
4. **§ 20/§ 23/§ 27 Abs 2, 15 Tage:** Gerechnet ab dem ersten Einlangen (`entscheidungEinstweilig`); ab Rückkunft der
   Verbesserung wäre auch lesbar, `nein` kann dann zu früh kommen. *Fix:* als Lesart ausweisen.
5. **Ein Prozent ohne Beispiel** in Tirol und Wien: In allen Beispielen bindet nur der Deckel oder beides passt. *Fix:* je
   `100000000 1000000 = some true` und `100000000 1000001 = some false`.
6. **Verhandlung vor Fristbeginn** (`einwendungsFrist`, `Fristkern.lean:132`): Ein Tag vor `beginn` ergibt ein Ende vor dem
   Beginn (OÖ, `muss = true`). *Fix:* `v < beginn` wie `none` behandeln.
7. **OÖ- und Tirol-Befund** (`Ooe…:55`, `Tir…:59`): „ein nicht verbliebener mit Z 3 oder 4 sechs Monate“ ist eine Lesart. *Fix:*
   „nach der Lesart zu Satz 2“.
8. **Wien-Befund zu § 30 Abs 2** (`Wien…:65`): Auch Z 5 außerhalb § 8 Abs 4 Z 3 hat keine Frist. *Fix:* ergänzen.

## Hinweis (kein Fund)

VwGH 2015/04/0005, Rechtssatz 2 (gespeichert), hält die Sechs-Monats-Grenze für das Absehen von der Nichtigerklärung beim Vorgänger
§ 17 Abs 2 Tir. LVergabenachprüfungsG 2006 für gerechtfertigt; sie stützt `abs7Ende` und könnte im Tiroler Kopf stehen.

## Erledigung

Klasse 2 (Ra 2018/04/0141 nur zur Hälfte wiedergegeben): der Unionsrechtsvorbehalt ist ergänzt. Klasse 3 (Postaufgabe und Zuschlag): in den
Lesarten steht, dass das Modell diesen Fall nicht entscheidet. Klasse 4: elektronische Einbringung eingeschränkt, COVID-Stichtag des
Nachprüfungsantrags, Entscheidungsfristen als `offen` und die 15 Tage als Lesart, Beispiele zur Ein-Prozent-Grenze, keine Einwendungsfrist bei
Verhandlung vor dem Beginn (`none`), sechs Monate des nicht verbliebenen Bieters als Lesart, § 30 Abs 2 WVRG zu Z 5 in den Befunden. Aus der
Prüfung der Aussagen: die Sätze `…_bieter_kuerzer` heißen jetzt `…_bieter_beispiel`, die Befunde nennen die Annahme (Mitteilung am Tag des
Zuschlags), reine Entfaltungen sind ausgewiesen und nicht mehr in der Modultabelle.
