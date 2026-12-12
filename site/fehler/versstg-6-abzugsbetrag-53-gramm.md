---
titel: VersStG § 6 Abs 1 Z 2 lit c sublit cc: Ein Abzug von der Leistung in Kilowatt „von 53 Gramm pro Kilometer“
bestimmung: § 6 Abs 1 Z 2 lit c sublit cc erster Teilstrich Versicherungssteuergesetz 1953 (VersStG)
art: Einheitenfehler (mutmaßlich aus dem nächsten Teilstrich kopiert)
issue: keines
modul: AustrianLawLean/VersStG/Motorbezogen.lean
kurz: Der Abzug von der Leistung des Verbrennungsmotors läuft in Kilowatt von 65 auf 53, die Fortschreibung ab 2033 geht aber „von 53 Gramm pro Kilometer“ aus.
---

## Wortlaut vorher

Bis 31. März 2025 (`NOR40246250`) gab es keine Tabelle der Abzugsbeträge; der Abzug war fest:

> „… um 0,72 Euro je Kilowatt der um **65 Kilowatt** verringerten Leistung des Verbrennungsmotors sowie 0,72 Euro je Gramm des um **115 Gramm pro Kilometer** verringerten Wertes der CO 2 -Emissionen in Gramm pro Kilometer; es sind aber mindestens 5 Kilowatt und mindestens 5 Gramm pro Kilometer anzusetzen“

Die Ausgangswerte der heutigen Tabelle (2020: 65 und 115) sind dieselben, mit denselben Einheiten: Kilowatt bei der Leistung, Gramm pro Kilometer beim CO₂.

## Wortlaut nachher

Seit 1. April 2025 (`NOR40268817`; die Fassung ab 1. Jänner 2027, `NOR40273612`, hat diese Stelle unverändert):

> § 6 Abs. 1 Z 2 lit. c sublit. cc: „Der Abzugsbetrag – von der Leistung des Verbrennungsmotors in Kilowatt beträgt für Kraftfahrzeuge, die im jeweiligen Jahr erstmalig zugelassen werden, in Kilowatt 2020 2021 2022 2023 2024 2025 2026 2027 2028 2029 2030 2031 2032 65 64 63 62 61 60 59 58 57 56 55 54 53 ausgehend von einem Abzugsbetrag von **53 Gramm pro Kilometer** wird der Abzugsbetrag ab 1. Jänner 2033 weiter jährlich um den Wert 1 abgesenkt; – von den kombinierten CO 2 -Emissionen in Gramm pro Kilometer, beträgt […] 115 112 109 106 103 100 97 94 91 88 85 82 79 ausgehend von einem Abzugsbetrag von 79 Gramm pro Kilometer wird der Abzugsbetrag ab 1. Jänner 2033 weiter jährlich um den Wert 3 abgesenkt; – von den gewichtet kombinierten CO 2 -Emissionen in Gramm pro Kilometer beträgt […] ausgehend von einem Abzugsbetrag von 32 Gramm pro Kilometer wird der Abzugsbetrag ab 1. Jänner 2033 weiter jährlich um den Wert 1 abgesenkt.“

Der erste Teilstrich gilt nach sublit aa (extern aufladbare Hybride) und sublit bb (nicht extern aufladbare Hybride und Verbrenner) für die Leistung des Verbrennungsmotors, jeweils bei Erstzulassung nach dem 30. September 2020: „0,72 Euro je Kilowatt der um einen Abzugsbetrag gemäß sublit. cc erster Teilstrich verringerten Leistung des Verbrennungsmotors in Kilowatt“.

## Was ungereimt ist

Der erste Teilstrich regelt den Abzug von einer **Leistung in Kilowatt**; seine Tabelle ist ausdrücklich „in Kilowatt“ und endet bei 53. Der Satz zur Fortschreibung ab 1. Jänner 2033 geht aber „von einem Abzugsbetrag von 53 **Gramm pro Kilometer**“ aus. Gramm pro Kilometer ist die Einheit des CO₂-Werts und kann von einer Leistung nicht abgezogen werden. Die Einheit stimmt in den zwei nachfolgenden Teilstrichen (79 und 32 Gramm pro Kilometer sind richtig, dort geht es um CO₂); mutmaßlich wurde sie in den ersten Teilstrich kopiert. Der Satz endet jeweils mit einem Strichpunkt, die drei Sätze sind gleich gebaut.

Gemeint sind offensichtlich 53 Kilowatt. Praktisch wirksam wird der Fehler erst für Erstzulassungen ab 1. Jänner 2033; für 2020 bis 2032 ist der Abzug in der Tabelle eindeutig.

## Aussage der Materialien

Keine Materialien gefunden, die auf diese Stelle eingehen. Rechtsprechung: keine gefunden (VwGH-Abfrage zu § 6 VersStG: die Treffer betreffen die Lebensversicherung und eine alte Fassung des Abs 4, nicht die motorbezogene Versicherungssteuer).

## Was das Modell tut

Das Modell liest 53 **Kilowatt** und setzt die Reihe ohne Sprung fort: Annahme (8) im Kopf von `VersStG.Motorbezogen` (Wortlaut „53 Gramm pro Kilometer“, gelesen als Einheit der Reihe, der der Satz folgt). Der Satz `VersStG.Motorbezogen.abzugKw_formel` zeigt, dass die Tabelle (`VersStG.Motorbezogen.reiheKw`) und die Fortschreibung zusammen „65 Kilowatt minus ein Kilowatt je Jahr seit 2020“ ergeben. Der Fund wurde zuerst im Review `reviews/2026-12-10-versstg-motorbezogen-grenzen.md` (Fund 7) festgehalten. Ein Issue gibt es noch nicht.
