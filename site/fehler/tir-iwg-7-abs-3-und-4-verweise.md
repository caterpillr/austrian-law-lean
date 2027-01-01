---
titel: Tiroler Informationsweiterverwendungsgesetz: § 7 verweist auf „Abs. 3 lit. a und b“, die Buchstaben stehen in Abs 2
bestimmung: § 7 Abs 3 Satz 1 und Abs 4, § 13 Abs 7 Tiroler Informationsweiterverwendungsgesetz 2021
art: Verweis ins Leere
modul: AustrianLawLean/TirIWG/Verfahren.lean
issue: keines
kurz: Die Verweise in § 7 meinen offenbar die Buchstaben in Abs 2; der Fehler steht so im Landesgesetzblatt Nr. 101/2021.
---

## Wortlaut

Geltende Fassung am 1. Jänner 2027 (`LTI40046125`, `LTI40046129`):

> § 7 Abs. 2: „Abs. 1 gilt nicht a) für öffentliche Stellen, deren Auftrag das Erzielen von Einnahmen erfordert, […] b) für Bibliotheken, Museen und Archive öffentlicher Stellen.“

> § 7 Abs. 3: „In den Fällen nach **Abs. 3 lit. a und b** haben öffentliche Stellen die Gesamtentgelte nach objektiven, transparenten und nachprüfbaren Kriterien zu berechnen.“

> § 7 Abs. 4: „Öffentliche Stellen, deren Auftrag das Erzielen von Einnahmen erfordert, […] (**Abs. 3 lit. a**) haben dies der Landesregierung ehestmöglich mitzuteilen. Die Landesregierung hat eine Liste dieser öffentlichen Stellen und die Berechnungskriterien nach **Abs. 4** möglichst auf ihrer Internetseite zu veröffentlichen.“

> § 13 Abs. 7: „Am 17. Juli 2013 bestehende Ausschließlichkeitsvereinbarungen, auf die die Voraussetzungen nach **Abs. 2 zweiter Satz** nicht zutreffen und die auch nicht unter die Ausnahme des **Abs. 4** fallen, enden mit Vertragsablauf bzw. gelten spätestens mit Ablauf des 18. Juli 2043 als aufgelöst.“

## Was ungereimt ist

§ 7 Abs 3 hat keine Buchstaben a und b; sie stehen in Abs 2. Auch „Berechnungskriterien nach Abs. 4“ in Abs 4 passt nicht, die Kriterien regelt
Abs 3. Gemeint sind offenbar Abs 2 lit a und b und Abs 3. Das Landesgesetzblatt Nr. 101/2021 (kundgemacht am 14. Juli 2021) hat denselben
Wortlaut: Es ist ein Fehler des Gesetzes, keine Abweichung im RIS.

§ 13 Abs 2 hat nur einen Satz; die Ausnahme vom Verbot ausschließlicher Rechte steht in Abs 1 zweiter Satz. Die Ausnahme für die
Digitalisierung von Kulturbeständen, auf die „Abs. 4“ zu verweisen scheint, steht seit der Änderung durch dasselbe Gesetz in Abs 5: Es
fügte einen neuen Abs 4 ein und nummerierte die bisherigen Abs 4 bis 6 auf 5 bis 7 um, ohne den Verweis anzupassen. Bei Abs 2 zweiter Satz
ist die gemeinte Stelle nicht sicher.

## Was das Modell tut

`TirIWG.Verfahren` rechnet die Fristen des § 5 und des § 14; die Entgeltregeln rechnet `IWG.Gemeinsam`, das für die Verweise die
Buchstaben in Abs 2 zugrunde legt.
