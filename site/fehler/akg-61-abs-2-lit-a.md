---
titel: AKG § 61 Abs 2 verweist auf „§ 45 Abs. 1 lit. a“ ASVG, der Absatz hat keine Litera
bestimmung: § 61 Abs 2 Arbeiterkammergesetz 1992 (AKG) und § 45 Abs 1 ASVG
art: Verweis ins Leere (eine Litera, die es nicht gibt; das Ziel ist erkennbar)
issue: 895
modul: AustrianLawLean/AKG/Umlage.lean
kurz: Die Höchstgrenze der Arbeiterkammerumlage verweist auf eine Litera a in § 45 Abs 1 ASVG; dort gibt es keine Litera.
---

## Wortlaut vorher und nachher

Der Verweis ist seit mindestens 1. Jänner 1995 unverändert (Fassung vom 1. 1. 1995: `NOR12105833`; seit 2010 und heute: `NOR40114698`):

> § 61 Abs. 2 AKG: „Die Höhe der Umlage wird für die einzelnen Arbeiterkammern von der Hauptversammlung der Bundesarbeitskammer beschlossen. Sie darf höchstens 0,5% der für die gesetzliche Krankenversicherung geltenden allgemeinen Beitragsgrundlage betragen, dabei darf die Höchstbeitragsgrundlage nach § 45 Abs. 1 **lit. a** des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, nicht überschritten werden.“

> § 45 Abs. 1 ASVG (`NOR12113450`; Wortlaut in den Fassungen vom 1. 1. 2005 und heute gleich, ohne „lit.“): „Die allgemeine Beitragsgrundlage, die im Durchschnitt des Beitragszeitraumes oder des Teiles des Beitragszeitraumes, in dem Beitragspflicht bestanden hat, auf den Kalendertag entfällt, darf die Höchstbeitragsgrundlage nicht überschreiten. Als Höchstbeitragsgrundlage gilt der gemäß § 108 Abs. 1 und 3 festgestellte Betrag. […]“

## Was ungereimt ist

§ 45 Abs 1 ASVG ist in drei Sätze gegliedert, hat aber keine Litera. Eine „lit. a“ gibt es dort nicht. Das Ziel ist trotzdem gut erkennbar: die Höchstbeitragsgrundlage nach § 45 Abs 1 ASVG, die über § 108 Abs 1 und 3 ASVG festgestellt wird.

## Woher die „lit. a“ stammt

Der Absatz war früher gegliedert. Die Pensionsversicherung hatte ihren Höchstbetrag in einer lit. b (VwGH 2009/08/0106, `ECLI:AT:VWGH:2012:2009080106.X00`), und der OGH schrieb im November 1989 zu einem solchen Verweis bereits »§ 45 Abs 1 lit b ASVG (nunmehr § 45 Abs 1 ASVG)« (9 ObS 26/89, `ECLI:AT:OGH0002:1989:009OBS00026.89.1122.000`). Nach derselben Entscheidung gilt das seit der 45. ASVG-Novelle, BGBl. Nr. 283/1988. Die Gliederung war also weg, bevor das AKG 1992 erlassen wurde. Daraus schließen wir: Der Verweis ging von Anfang an ins Leere. Die Formel stammt anscheinend aus dem Arbeiterkammergesetz 1954. So gibt jedenfalls der OGH (2 Ob 543/90) die Begründung des Berufungsgerichts wieder. Gemeint war nach dem Zusammenhang der Höchstbetrag der Krankenversicherung. Die Novelle selbst und das Gesetz von 1954 haben wir nicht gelesen. Fundstellen: VwGH 2009/08/0106, OGH 9 ObS 26/89 und OGH 2 Ob 543/90, alle im Rechtsinformationssystem des Bundes.

## Aussage der Materialien

Nicht durchgesehen (das AKG 1992 geht auf die Stammfassung BGBl. Nr. 626/1991 zurück). Rechtsprechung dazu, wie der Verweis heute zu lesen ist: keine gefunden.

## Was das Modell tut

`AKG.Umlage` rechnet die Umlage mit der Höchstbeitragsgrundlage nach § 45 Abs 1 in Verbindung mit § 108 ASVG und liest den Verweis so (Annahme (2) im Kopf des Moduls; die Höchstbeitragsgrundlage je Tag ist ein Parameter, `AKG.Umlage.umlage`).
