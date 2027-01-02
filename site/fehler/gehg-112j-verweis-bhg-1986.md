---
titel: GehG § 112j verweist auf das Bundeshaushaltsgesetz 1986, das seit 2013 nicht mehr gilt
bestimmung: § 112j Abs 1 Gehaltsgesetz 1956 (GehG), Leistungsprämie im Rahmen der Flexibilisierungsklausel; für Vertragsbedienstete des Bundes über § 22b VBG
art: Verweis auf ein außer Kraft getretenes Gesetz
issue: keines
modul: AustrianLawLean/VBG/Nebengebuehren.lean
kurz: Die Leistungsprämie setzt Voraussetzungen der §§ 17a und 17b des Bundeshaushaltsgesetzes 1986 voraus; dieses Gesetz ist mit Ablauf des 31. 12. 2012 außer Kraft getreten.
---

## Wortlaut

§ 112j Abs 1 GehG (`NOR40060393`, Fassung vom 1. 1. 2027):

> „Unter den Voraussetzungen der §§ 17a und 17b des Bundeshaushaltsgesetzes, BGBl. Nr. 213/1986, insbesondere des § 17a Abs. 5 letzter Satz und des § 17b Abs. 2 letzter Satz, können vom Leiter der in diesen Bestimmungen umschriebenen Organisationseinheit einem Beamten […] eine Leistungsprämie nach Abs. 2 oder Belohnungen nach Abs. 3 gewährt werden.“

§ 22b VBG wendet § 112j Abs 1 bis 3 GehG auf Vertragsbedienstete an, mit dem Monatsentgelt an Stelle des Monatsbezugs.

§ 122 Abs 3 Bundeshaushaltsgesetz 2013 (`NOR40269879`, Fassung vom 1. 1. 2027):

> „Das Bundeshaushaltsgesetz, BGBl. Nr. 213/1986, tritt mit Ablauf des 31. Dezember 2012 mit folgenden Maßgaben außer Kraft“

Die Maßgaben betreffen den Übergang der Verrechnung zum Finanzjahr 2013. Eine Regel, dass Verweise auf die §§ 17a und 17b als
Verweise auf das Bundeshaushaltsgesetz 2013 gelten, steht darin nicht.

## Was ungereimt ist

Die Leistungsprämie ist an eine Organisationseinheit und einen „haushaltsrechtlichen Erfolg“ nach Bestimmungen geknüpft,
die nicht mehr gelten. Nach dem Wortlaut ist unklar, ob sie noch gewährt werden kann. Das Gesetz sagt weder, dass sie
entfallen ist, noch was an die Stelle der Flexibilisierungsklausel getreten ist.

## Nicht geprüft

Materialien, andere Überleitungsbestimmungen außerhalb des § 122 Abs 3 BHG 2013 und Rechtsprechung haben wir nicht
durchgesehen.

## Was das Modell tut

`leistungspraemieMoeglich` gibt für Zeiten nach dem 31. 12. 2012 „offen“ zurück, auch wenn alle übrigen Voraussetzungen
feststehen (`vbg_leistungspraemie_nach_haushaltsrecht_offen`).
