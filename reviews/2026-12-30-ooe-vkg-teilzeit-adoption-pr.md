# Review (PR): Oö. Väter-Karenzgesetz §§ 5, 6, 8a, 9 bis 12, 16

Keine Rechtsauskunft. Siehe README.

Vorgehen: zuerst nur Gesetzestext, Fragen und Signaturen, eigene Antworten und Grenztage; dann die Module verglichen. Lean und das
Gate wurden nicht ausgeführt, keine RIS-Abfrage. Die „…“-Zitate in `OoeVaeKG/Adoption.lean` und `OoeVaeKG/Teilzeit.lean` stehen
wörtlich im Gesetzestext. Aus dem Prüfblatt nachgelesen (`no effect`): §§ 1, 8, 14/15.

Die Antworten aller Fragen in `Fragen/OoeVaeterKarenz.lean` und die geprüften Grenztage (18., 24., 36., 84. Lebensmonat,
29. Februar, Ablehnungsfrist, vier Monate nach dem Kündigungsschutz) stimmen mit meinen überein. Keine Funde der Klasse 1.

## Klasse 2

1. `OoeVaeKG/Teilzeit.lean`, `anspruchBisMonat` (über `NOeVKG.Teilzeit.anspruchBisMonat`): Sind `unterMonate` und `ueberMonate`
   beide größer als null, kommt `none`, und der Docstring nennt das „unmögliche Eingaben“. Der Fall ist möglich und im Gesetz
   angelegt: § 2 Abs 5a (Mutter ohne Karenzanspruch, Vater tritt mindestens zwei Monate nach dem frühesten Zeitpunkt an, Karenz
   bis zum 24. Lebensmonat). Dann fehlen Monate vor dem ersten Geburtstag, und zwölf liegen danach; § 9 Abs 4 („nicht oder über …
   hinaus“) erfasst beides, etwa 36 + 4 − 12 = 28. Vorschlag: beide zulassen und saldieren, oder im Docstring sagen, dass die
   Eingabe der Saldo ist und `none` den ungesaldierten Fall ablehnt, nicht einen unmöglichen.
2. `OoeVaeKG/Adoption.lean`, Kopf „Geltungsbeginn“: „Vor dem jeweiligen Tag geben die Funktionen `none`“. Für § 6 stimmt das
   nicht: `verhinderungsAnspruch` hat keinen Tag und liefert für jeden Zeitpunkt `ja`/`nein`/`offen`; `verhinderungsEnde` prüft
   die Geburt (vor 2002), nicht den Tag der Verhinderung. Vorschlag: den Satz für § 6 einschränken.

## Klasse 3 und 4

3. `OoeVaeKG/Teilzeit.lean`, `adoptivTeilzeitMonate`: Die Schranke 24 gilt ohne Rücksicht auf die Stufe nach § 5. Bei einem
   fünfjährigen Kind (§ 5 Abs 5, sechs Monate Karenz) liefert `8` nicht genommene Monate `some 16`, obwohl höchstens sechs
   offen sein können. Vorschlag: Stufe als Eingabe (Schranke 6 in Abs 4 und 5) oder die Grenze im Docstring nennen.
4. `OoeVaeKG/Adoption.lean`, „Nicht modelliert“: „§ 8 und § 8a Abs 1 Betrag: die Geringfügigkeitsgrenze …“. § 8 regelt sonstige
   Bezüge und Urlaub (§ 10 Abs 2 und 3 Oö. MSchG), nicht die Geringfügigkeitsgrenze; ein eigener Grund für § 8 fehlt.
   Vorschlag: zwei Listenpunkte.

## Erledigung

- 1: Docstring sagt, dass die Eingabe der Saldo ist
- 2: Satz zum Geltungsbeginn für § 6 eingeschränkt
- 3: Grenze der Stufe nach § 5 im Docstring
- 4: „Nicht modelliert“ in zwei Punkte geteilt
