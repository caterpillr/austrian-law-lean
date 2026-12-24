---
titel: WEG § 53 verweist auf TP 12 lit. c Z 6 GGG, dort steht heute der Notweg
bestimmung: § 53 Wohnungseigentumsgesetz 2002 (WEG 2002)
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/WEG/VerfahrenGebuehren.lean
kurz: Für wohnungseigentumsrechtliche Verfahren nennt das Gesetz eine Ziffer im Gerichtsgebührentarif, die inzwischen die Einräumung eines Notwegs betrifft. Am Betrag ändert das nichts.
---

## Wortlaut

§ 53 WEG 2002 (`NOR40029938`): „Für die in § 52 Abs. 1 genannten Verfahren ist die in der Tarifpost 12 lit. c Z 6 GGG bestimmte Pauschalgebühr zu entrichten.“

Tarifpost 12 lit. c GGG in der Fassung vom 1. Juli 2002 bis 31. Dezember 2003 (`NOR40030319`): Z 6 betraf die ‚Verfahren vor dem Bezirksgericht nach dem Mietrechtsgesetz‘.

Tarifpost 12 lit. c GGG heute (`NOR40280379`): Z 4 sind die Verfahren vor dem Bezirksgericht nach § 37 MRG, Z 6 ist die „Einräumung eines Notwegs“.

## Was ungereimt ist

Der Tarif wurde zwischen der Fassung von 2002 (`NOR40030319`) und jener ab 1. Juni 2011 (`NOR40124872`) neu nummeriert, § 53 WEG 2002 aber nicht angepasst. Sein Verweis zeigt jetzt auf den Notweg statt auf das Verfahren nach dem Mietrechtsgesetz.

## Folge

Keine für den Betrag: Alle Ziffern der lit. c kosten gleich viel, seit 1. August 2026 113 Euro.

## Was das Modell tut

`GGG.TarifAusserstreit` rechnet § 53 WEG nicht eigens; die Gebühren für das Verfahren nach dem Mietrechtsgesetz und für den Notweg haben dort denselben Betrag (`litBC87`), für den Betrag wirkt sich der Verweis also nicht aus.
