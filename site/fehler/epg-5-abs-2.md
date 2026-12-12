---
titel: EPG § 5 Abs 2 verweist auf „Abs. 1 Z 2“, seit 1. August 2025 ist das ein anderes Verbot
bestimmung: § 5 Abs 2 Eingetragene Partnerschaft-Gesetz (EPG)
art: Verweis auf das falsche Ziel (nicht nachgezogen)
issue: 167
modul: AustrianLawLean/EPG/Begruendung.lean
kurz: Die Ausnahme für die Wiederholung der Begründung bei Zweifeln verweist auf „Z 2“; das war die Doppelbindung, ist seit 1. 8. 2025 aber das Verwandtenverbot.
---

## Wortlaut vorher

Bis 31. Juli 2025 (`NOR40199482`):

> § 5 Abs. 2: „Das Verbot des Abs. 1 Z 2 steht einer Wiederholung der Begründung der eingetragenen Partnerschaft nicht entgegen, wenn die eingetragenen Partner Zweifel an der Gültigkeit oder dem Fortbestand ihrer eingetragenen Partnerschaft hegen.“

Abs 1 Z 2 war damals: „2. mit einer Person, die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft begründet hat;“ (das Verbot der Doppelbindung; Z 1 war durch den VfGH aufgehoben).

## Wortlaut nachher

Seit 1. August 2025 (`NOR40270619`):

> § 5 Abs. 2: „Das Verbot des Abs. 1 Z 2 steht einer Wiederholung der Begründung der eingetragenen Partnerschaft nicht entgegen, wenn die eingetragenen Partner Zweifel an der Gültigkeit oder dem Fortbestand ihrer eingetragenen Partnerschaft hegen.“ (**unverändert**)

> Abs. 1 Z 1 (neu): „mit einer Person, die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft begründet hat;“ Z 2 (neu): „zwischen Verwandten in gerader Linie, zwischen Verwandten bis zum vierten Grad der Seitenlinie sowie zwischen einem Adoptivkind und seinen Nachkommen sowie Verwandten bis zum vierten Grad der Seitenlinie einerseits und dem Adoptivelternteil andererseits, solange das durch die Adoption begründete Rechtsverhältnis besteht.“

## Was ungereimt ist

Das EPaRÄG 2025 (BGBl. I Nr. 46/2025, Art 2 Z 1) hat nur § 5 Abs 1 neu gefasst. Dadurch ist die Doppelbindung von Z 2 nach Z 1 gerückt, und in Z 2 stehen jetzt die Verwandtenverbote. Abs 2 verweist unverändert auf „Z 2“. Nach dem Wortlaut hebt Abs 2 damit seit 1. August 2025 das **Verwandtenverbot** für die Wiederholung auf, wenn Zweifel „an der Gültigkeit oder dem Fortbestand“ der Partnerschaft bestehen. Diese Voraussetzung passt inhaltlich zur Doppelbindung (Besteht die frühere Bindung noch?), kaum zum Verwandtenverbot. Mutmaßlich ist ein Verweis nicht nachgezogen worden.

Zur Einordnung: Für eine Wiederholung der Begründung **nach** dem 31. Juli 2025 ist die neue Fassung von Abs 1 maßgeblich. Ob eine solche Wiederholung für § 45 Abs 5 Z 2 EPG (`NOR40270621`, „vor Inkrafttreten … begründet“) als neue Begründung zählt, behandelt diese Seite nicht.

## Aussage der Materialien

ErläutRV 97 BlgNR XXVIII. GP, zu § 5 Abs. 1 EPG: „Die vorgeschlagene Z 1 entspricht unverändert der geltenden Z 2.“ **Zu § 5 Abs 2 sagen die Erläuterungen nichts**; in der Textgegenüberstellung bleibt Abs 2 unverändert. Rechtsprechung zu § 5 EPG: keine gefunden (Justiz, VwGH, VfGH).

## Was das Modell tut

Abs 2 ist nicht modelliert (`EPG.Begruendung`, Abschnitt „Nicht modelliert“). Die Frage steht als Spannung im Kopf des Moduls: Nach der Normgeschichte meinte der Verweis das Verbot der Doppelbindung, das seit 1. August 2025 in Z 1 steht; nach dem Wortlaut verweist er jetzt auf das Verwandtschaftsverbot. Damit bleibt sie eine offene Auslegungsfrage; das Modell entscheidet sie nicht (Issue #167, siehe auch die Schwesterstelle [§ 19 Abs 2 Z 4](fehler/epg-19-abs-2-z-4.html)).
