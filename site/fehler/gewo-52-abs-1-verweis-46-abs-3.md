---
titel: GewO § 52 Abs 1 verweist für die angezeigte Betriebsstätte auf die Ausnahmen des § 46 Abs 3
bestimmung: § 52 Abs 1 Gewerbeordnung 1994 (GewO)
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/GewO/AusserHaus50.lean
kurz: Die Anzeige eines Automaten entfällt in einer ‚gemäß § 46 Abs. 3 geführten Betriebsstätte‘. Seit 2002 steht die angezeigte Betriebsstätte in § 46 Abs 2; Abs 3 zählt Ausnahmen von der Anzeige auf.
---

## Wortlaut

§ 52 Abs 1 Satz 1 GewO (`NOR40194275`): „Die Ausübung gewerblicher Tätigkeiten mittels Automaten, die für die Selbstbedienung durch Kunden bestimmt sind, unterliegt nicht dem § 46 Abs. 1 bis 3, jedoch haben die Gewerbetreibenden die Aufstellung derartiger Automaten außerhalb des Standortes und außerhalb einer gemäß § 46 Abs. 3 geführten Betriebsstätte der Bezirksverwaltungsbehörde vorher anzuzeigen.“

§ 46 Abs 3 in der Fassung bis 31. Juli 2002 (`NOR12082299`): „Das Recht zur Ausübung eines Gewerbes in einer weiteren Betriebsstätte wird durch die hievon bei der Behörde erstattete Anzeige des Gewerbeinhabers begründet (§ 345 Abs. 4).“

## Was ungereimt ist

Bis 2002 begründete § 46 Abs 3 die weitere Betriebsstätte durch die Anzeige. Seit 1. August 2002 steht die Anzeige in § 46 Abs 2, und Abs 3 zählt auf, wofür es keine Anzeige braucht (etwa Messen und Lagerräume). § 52 wurde nicht
angepasst.

## Folge

Nach dem Wortlaut bräuchte ein Automat in einer angezeigten weiteren Betriebsstätte eine zweite Anzeige; nach dem Sinn des früheren Verweises nicht. Der VwGH zitiert den Satz im Jahr 2026 unverändert (Ra 2026/04/0008), ohne den
Verweis zu erörtern. Die Materialien sind nicht geprüft.

## Was das Modell tut

`GewO.AusserHaus50.automatAnzeigePflichtig` antwortet nur dort mit ja oder nein, wo beide Lesarten gleich antworten; für die angezeigte weitere Betriebsstätte `offen`.
