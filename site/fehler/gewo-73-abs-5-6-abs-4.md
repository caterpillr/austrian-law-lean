---
titel: GewO § 73 Abs 5 und 6 verweisen auf einen Abs 4, der aufgehoben ist
bestimmung: § 73 Abs 5 und 6 Gewerbeordnung 1994 (GewO)
art: Verweis ins Leere (das Ziel wurde aufgehoben, die verweisenden Absätze blieben)
issue: keines
modul: AustrianLawLean/GewO/KundenUndLaerm72.lean
kurz: Zwei Absätze regeln Verordnungen „gemäß Abs. 4“, obwohl Abs 4 seit 2010 aufgehoben ist.
---

## Wortlaut vorher und nachher

Bis 20. Mai 2010 (`NOR12082331`) enthielt § 73 Abs 4 eine Verordnungsermächtigung zum Verhalten bei Krediten an Verbraucher:

> § 73 Abs. 4 GewO alt: „Der Bundesminister für wirtschaftliche Angelegenheiten kann im Einvernehmen mit dem Bundesminister für Gesundheit, Sport und Konsumentenschutz zum Schutz der Informationsbedürfnisse der Verbraucher durch Verordnung festlegen, welche Verhaltensweisen Gewerbetreibende, die einem Verbraucher einen Kredit in Form eines Zahlungsaufschubs, eines Darlehens oder einer sonstigen ähnlichen Finanzierungshilfe gewähren oder zu gewähren versprechen (Kreditgewährung), anläßlich der Kreditgewährung und des Anbietens von Krediten einzuhalten haben.“

Seit 21. Mai 2010 (`NOR40117883`, BGBl. I Nr. 28/2010) ist Abs 4 aufgehoben. Abs 5 und 6 lauten unverändert:

> § 73 Abs. 5 GewO: „Verordnungen gemäß Abs. 4 können insbesondere Bestimmungen über Informationspflichten hinsichtlich der Kreditkosten (etwa Gesamtkreditkosten, Jahreszinssatz uä.) und der Zahlungsmodalitäten in bezug auf zu gewährende Kredite sowie Methoden für die Berechnung der Kreditkosten zum Gegenstand haben. […]“

> § 73 Abs. 6 GewO: „Bis zum Inkrafttreten einer Verordnung gemäß Abs. 4 und 5 bleibt § 73 Abs. 6 und 7 in der Fassung der Gewerberechtsnovelle 1988, BGBl. Nr. 399, weiterhin in Geltung.“

## Was ungereimt ist

Eine Verordnung „gemäß Abs. 4“ kann nicht mehr erlassen werden. Abs 5 regelt damit den Inhalt einer Verordnung, die es nicht geben kann. Abs 6 lässt alte Regeln bis zu einem Ereignis weitergelten, das nach dem Wortlaut nicht eintreten kann.

## Woher der Verweis stammt

Die Absätze 5 und 6 wurden bei der Aufhebung des Abs 4 durch BGBl. I Nr. 28/2010 nicht angepasst. Weshalb, haben wir nicht geprüft; den Text der Novelle und die alten Absätze 6 und 7 der Fassung von 1988 haben wir nicht gelesen.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung dazu wurde nicht gesucht.

## Was das Modell tut

`GewO.KundenUndLaerm72` rechnet die alten Regeln als weiterhin in Geltung, solange keine Verordnung nach Abs 4 und 5 in Kraft ist (`GewO.KundenUndLaerm72.alteRegelnGelten`). Ihren Inhalt rechnet es nicht.
