# Review: Berufsanerkennung Kärnten und Oberösterreich (zweite Durchsicht, 31. 12. 2026)

Geprüft: Normtexte im Zwischenspeicher zuerst, eigene Antworten, dann Diff (Berufsanerkennung.Anerkennung, KBQAG, OoeBQAG, Fragen, zwei Fristenzeilen),
Zitate, Köpfe, Prüfblatt und die Behebungen des früheren Reviews. Ohne lake, ohne RIS-Abruf, nichts im Repository geändert.
Übereinstimmung: Grenztage des Prüfblatts, Wege der Berufserfahrung, Ausgleichsmaßnahmen beider Länder, die zitierten Wortlaute (mit dem Text verglichen),
die Behebungen des früheren Reviews (außer Nr. 3, siehe unten). „Wirkt nicht“: Oö. §§ 3, 25, 31 zutreffend.

## Klasse 1: falsches Ergebnis

1. **Oö., Meldung aus einem anderen Bundesland wartet einen Monat** (`OoeBQAG.dienstleistungNachAnzeige`). § 15 Abs 2 knüpft die Monatsfrist nur an die
   Anzeige „gemäß § 14 Abs. 1“; § 14 Abs 3 verlangt bloß die Information „vor der Ausübung“. Das Modell behandelt beide gleich: Information am 1. 3. 2026,
   Tag 2. 3. 2026, Gesundheitsberuf: `nein`. Der Text ordnet das Warten hier nicht an (anders K § 16 Abs 3: „Abs. 1 oder 3“).
   Vorschlag: Eingabe, ob die Anzeige durch die Information nach Abs 3 ersetzt ist; dann vor Bescheid `offen`, Lesart im Kopf.

## Klasse 2: Aussage nicht durch die Quelle gedeckt

2. **Fristenzeilen, Spalte „Freie Tage“** (`site/beitraege/fristen/{KBQAG,OoeBQAG}.md`, `Alltagsfristen.{KBQAG,OoeBQAG}.frei`). „nächster Werktag, auch nach
   dem 24.12.“ widerspricht dem Modell: `pruefungEntschieden` rechnet über `verfahrensfrist` (`endeAvgOderArt5`), Karfreitag und 24. Dezember sind dort `offen`
   (auch Kopf von `Berufsanerkennung/Fristen.lean`). Beispiel: Anzeige samt Unterlagen 24. 11. 2026, Tag 28. 12. 2026: `offen`; ebenso 3. 3. 2026, Tag 7. 4. 2026.
   Vorschlag: Zelle „nächster Werktag; an Karfreitag und 24.12. nicht sicher“, `frei` passend (`.offen`), Prüfsummen neu.
3. **Fristenzeilen, fehlende Bedingungen.** Frist und Erlaubnis gelten nur bei der **erstmaligen** Anzeige (K § 16 Abs 1 und 3, Oö. § 15 Abs 1 und 2). „dürfen Sie
   danach beginnen“ setzt die Berechtigung nach K § 14 Abs 1 bzw. Oö. § 13 Abs 2 voraus (bei dort nicht geregeltem Beruf ein Jahr in zehn Jahren).
   Vorschlag: „zeigen erstmals an“; in „Versäumt?“: „… dürfen Sie beginnen, wenn Sie im Herkunftsstaat dazu berechtigt sind (nicht geregelter Beruf: ein Jahr Praxis)“.
4. **Ein Feld für zwei verschiedene Anforderungen** (`Berufsanerkennung.Erfahrung.unselbstaendig`, Docstring `Taetigkeit` „zusammenhängende Tätigkeit“).
   K § 10 Abs 1 lit b Z 2 und Oö. § 9 Z 1 lit c verlangen drei Jahre abhängig **ohne** „ununterbrochen“, lit c bzw. Z 2 **mit**. Wer 24 Monate selbständig und
   36 Monate abhängig in zwei Abschnitten hat und dem Docstring folgt, bekommt `nein` statt `ja`; gibt er die Summe ein, gilt sie auch für lit c.
   Vorschlag: zweites Feld (Summe abhängig, auch unterbrochen) für den Weg `zweiUndDrei`.

## Klasse 3: kleiner

5. `ausweisGiltAlsAnzeige` (beide): K § 15 Abs 4 und Oö. § 14 Abs 4 Satz 2 (Verlängerung, Erweiterung, Ausweis eines anderen Bundeslandes: „für die Dauer
   ihrer Gültigkeit“) sind nicht abgebildet und stehen nicht unter „Nicht modelliert“; nach 18 Monaten kommt `nein`. Docstring auf den ersten Ausweis einschränken.
6. `Stand.eignungspruefung zugestellt …`: `tag` vor `zugestellt` wird nicht abgefangen (Tag 2. 3., zugestellt 15. 3., bestanden `ja`: am 2. 3. schon `ja`).
7. K `information` nennt die Meldung am Tag des Beginns rechtzeitig, `dienstleistungNachAnzeige` gibt für Gesundheitsberufe dann einen Monat lang `nein`.
   § 16 Abs 3 („Abs. 1 oder 3“) trägt das, die Spannung zu „spätestens mit Beginn“ sollte aber unter den Lesarten stehen.
8. `KBQAG.strafrahmen`: `_tat` wird nicht gelesen und kein Satz zeigt die Unerheblichkeit (AGENTS.md 3.2). Satz ergänzen oder Parameter streichen.

## Klasse 4: Prosa

9. `KBQAG.ohne_anzeige_nie`: Docstring weiter „Ohne Anzeige darf nie erbracht werden“, obwohl auch der Ersatz nach § 15 Abs 3, 4 zählt (früherer Fund 3:
   Docstring hier nicht eingeschränkt). Vorschlag: „Ohne Anzeige und ohne ihren Ersatz …“.
10. Kopf `KBQAG.Dienstleistung`: „Vor dem jeweiligen Tag gibt jede Funktion `none`“: `vorwarnpflichtig` hat keinen Stichtag; `schweizerArbeitstageGewahrt`
    sperrt bis 31. 10. 2020, § 2 gilt laut Kopf seit 29. 10. 2020.
11. Spannungen K: neben § 20 lit e und § 16 Abs 5 verweist auch § 16 Abs 4 ins Leere („Abs. 3 Z 1 lit. a“; Z 1 hat keine Buchstaben, gemeint offenbar Z 2 lit a).

Keine Rechtsauskunft.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | Eingabe, ob die Information nach § 14 Abs 3 die Anzeige ersetzt; dann vor einem Bescheid `offen`, Lesart im Kopf |
| 2, 3 | Die beiden Fristenzeilen samt Übersichtsmodulen entfernt: Für die Spalte der freien Tage und die Bedingungen gab es keinen ehrlichen Tabelleneintrag |
| 4 | eigenes Feld `dreiJahreUnunterbrochen` für den Weg ohne selbständige Zeit |
| 5 bis 11 | Docstrings, Kopftexte, Lesarten, Spannung zu § 16 Abs 4 und ein Satz zum Strafrahmen ergänzt; eine vor dem Tag liegende Zustellung wird abgefangen |
