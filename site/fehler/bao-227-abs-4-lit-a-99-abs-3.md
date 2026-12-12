---
titel: BAO § 227 Abs 4 lit a und § 228 ab 1. 1. 2027: „(§ 99 Abs. 3)“ statt der Zustellregel
bestimmung: § 227 Abs 4 lit a und § 228 Satz 2 Bundesabgabenordnung (BAO), Fassung ab 1. Jänner 2027
art: Verweis auf das falsche Ziel (Absatz verschoben, Verweis nicht mitgenommen)
issue: 477
modul: AustrianLawLean/AbgEO/Vollstreckbarkeit.lean
kurz: Ab 2027 verweist die Mahnung-nicht-erforderlich-Regel auf die Zustellung bei der Vorsteuererstattung; die Zustellregel steht in § 99 Abs 4.
---

## Wortlaut vorher

Bis 31. Dezember 2026 (§ 227: `NOR40246311`; § 228: `NOR40145079`; § 98: `NOR40269939`):

> § 227 Abs. 4: „Eine Mahnung ist nicht erforderlich, a) wenn dem Abgabepflichtigen spätestens eine Woche vor dem Eintritt der Fälligkeit […] eine Verständigung (Buchungsmitteilung, Lastschriftanzeige) zugesendet wurde, die ihn über Art, Höhe und Zeitpunkt der Zahlungsverpflichtung unterrichtet oder der Abgabepflichtige auf elektronischem Wege (**§ 98 Abs. 2**) davon in Kenntnis gesetzt wurde, dass auf dem Abgabenkonto Buchungen erfolgt sind; […]“

> § 98 Abs. 2: „Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers gelangt sind. […]“

## Wortlaut nachher

Ab 1. Jänner 2027 (Abgabenänderungsgesetz 2025, BGBl. I Nr. 97/2025, Art. 13 Z 21 und 22; § 227: `NOR40274686`; § 228: `NOR40274687`; § 99: `NOR40274642`; die Fassung ist kundgemacht und noch nicht in Kraft, Abfrage vom 12. Dezember 2026):

> § 227 Abs. 4 lit. a: „… oder der Abgabepflichtige auf elektronischem Wege (**§ 99 Abs. 3**) davon in Kenntnis gesetzt wurde, dass auf dem Abgabenkonto Buchungen erfolgt sind;“ Ebenso § 228 Satz 2: „… oder der Abgabepflichtige auf elektronischem Wege (§ 99 Abs. 3) davon in Kenntnis gesetzt wurde, dass auf dem Abgabenkonto Buchungen erfolgt sind.“

> § 99 Abs. 3: „Zustellungen im Zusammenhang mit der Erstattung von Vorsteuerbeträgen in einem anderen Mitgliedstaat gemäß § 21 Abs. 11 UStG 1994 haben unabhängig vom Vorliegen einer Zustimmung elektronisch zu erfolgen. […]“ § 99 Abs. 4: „Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers gelangt sind. […]“

## Was ungereimt ist

Der Satz des bisherigen § 98 Abs 2 steht ab 2027 in § 99 **Abs 4**. § 227 Abs 4 lit a und § 228 verweisen aber auf § 99 **Abs 3**, der etwas anderes regelt (die Zustellung bei der Erstattung von Vorsteuerbeträgen in einem anderen Mitgliedstaat). Das Ziel ist also ein anderes als vorher und passt nicht zum Zusammenhang („auf elektronischem Wege davon in Kenntnis gesetzt“). Mutmaßlich wurde beim Verschieben der Absätze der Verweis um eins zu niedrig geschrieben.

## Aussage der Materialien

ErläutRV 294 BlgNR XXVIII. GP (Abgabenänderungsgesetz 2025), zu Art. 13, S. 46 f.: „Zudem wird der Inhalt des bisherigen § 98 Abs. 2 in § 99 übernommen.“ In der Liste der Entsprechungen: „– § 99 Abs. 3 entspricht dem bisherigen § 1 Abs. 4 FOnErklV“ und „– § 99 Abs. 4 entspricht dem bisherigen § 98 Abs. 2“. Zu § 227 Abs 4 lit a und § 228 sagen die Erläuterungen nur, dass sie zu dieser Gruppe von Änderungen gehören. Der Verweis „(§ 99 Abs. 3)“ steht schon so in der Regierungsvorlage und unverändert im BGBl. Eine Berichtigung wurde im RIS nicht gefunden (Abfrage von § 227 mit Datum 2028-01-01: weiter `NOR40274686`).

## Was das Modell tut

`AbgEO.Vollstreckbarkeit` gibt den Klammerausdruck beider Fassungen wieder (`AbgEO.Vollstreckbarkeit.verweisLitA`) und die Stelle der Zustellregel nach den Materialien (`AbgEO.Vollstreckbarkeit.stelleZustellregel`). Der Satz `AbgEO.Vollstreckbarkeit.verweis_lit_a_spannung` zeigt: Bis 2026 fallen beide zusammen, ab 2027 nicht. Ob der Verweis als Verweis auf § 99 Abs 4 zu lesen ist, entscheidet das Modell nicht; die Fälle, in denen keine Mahnung nötig ist, gibt der Aufrufer an. Issue #477 (der Eintrag in `AbgEO.Vollstreckbarkeit` heißt „Ab 2027 verweist § 227 Abs 4 lit a BAO …“, siehe [Spannungen](../spannungen.html)).
