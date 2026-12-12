---
titel: LVR 2014 § 18b Z 7 verweist auf § 24f Abs 6 LFG, der seit 1. Oktober 2026 aufgehoben ist
bestimmung: § 18b Z 7 Luftverkehrsregeln 2014 (LVR 2014), § 24f Abs 6 und § 173 Abs 49 Luftfahrtgesetz (LFG)
art: Verweis ins Leere (Verordnung nicht an die Aufhebung angepasst)
issue: keines
modul: AustrianLawLean/LFG/Luftverkehrsregeln.lean
kurz: Die Kategorie 7 der geografischen UAS-Gebiete nennt eine Bewilligung nach § 24f Abs 6 LFG; diese Bestimmung ist seit 1. 10. 2026 außer Kraft.
---

## Wortlaut vorher

Bis 30. September 2026 (§ 24f LFG: `NOR40236145`):

> § 24f Abs. 6 LFG: „Der Betrieb eines unbemannten Luftfahrzeuges der Klasse 1 innerhalb von Sicherheitszonen bei Militärflugplätzen ist nur mit Bewilligung des Bundesministers für Landesverteidigung und Sport zulässig. […]“

> § 18b Z 7 LVR 2014 (`NOR40268453`): „Sicherheitszonen von Militärflugplätzen gemäß Verordnungen der Bundesministerin bzw. des Bundesministers für Landesverteidigung, in welchen der Betrieb von unbemannten Luftfahrzeugen mit Bewilligung gemäß § 24f Abs. 6 LFG zulässig ist (Kategorie 7).“

Der Verweis traf damals sein Ziel.

## Wortlaut nachher

Seit 1. Oktober 2026 (§ 24f LFG: `NOR40280129`; § 173: `NOR40280181`):

> § 24f LFG, Anmerkung des RIS am Ende: „(Anm.: Abs. 6 aufgehoben durch Z 19, BGBl. I Nr. 80/2026)“

> § 173 Abs. 49 LFG: „… § 24j Abs. 2 und 2a und § 24m samt Überschrift in der Fassung des BGBl. I Nr. 80/2026 treten mit 1. Oktober 2026 in Kraft. Gleichzeitig tritt § 24f Abs. 6 außer Kraft. […]“

§ 18b Z 7 LVR 2014 lautet unverändert (`NOR40268453`, Abfrage vom 12. Dezember 2026).

## Was ungereimt ist

Die Kategorie 7 der geografischen UAS-Gebiete verweist für ihre Bewilligung auf eine Bestimmung, die es nicht mehr gibt. Die Verordnung wurde der Gesetzesänderung nicht angepasst. Was an die Stelle der Bewilligung getreten ist (etwa nach § 24j LFG), ist nicht Gegenstand dieser Seite. Der Fund betrifft eine **Verordnung**, die jederzeit durch eine Novelle bereinigt werden kann.

## Aussage der Materialien

Nicht durchgesehen (Regierungsvorlage zur LFG-Novelle BGBl. I Nr. 80/2026 und Erläuterungen zur Verordnung); in den Lean-Modulen steht dazu nichts. Rechtsprechung: zu den Höhen- und Zonengrenzen der LVR 2014 keine gefunden.

## Was das Modell tut

`LFG.Luftverkehrsregeln` zeigt den Verweis als Befund: `LFG.Luftverkehrsregeln.kategorie7VerweisAufgehoben` ist ab dem 1. Oktober 2026 wahr, vorher falsch (`LFG.Luftverkehrsregeln.kategorie7_verweis_ins_leere`). Das Modell bildet die Kategorie 7 nach dem Wortlaut ab („Bewilligung nach § 24f Abs 6 LFG laut Wortlaut“) und ergänzt nichts. Ein Issue gibt es noch nicht.
