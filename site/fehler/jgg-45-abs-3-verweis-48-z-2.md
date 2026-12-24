---
titel: JGG § 45 Abs 3 nennt für die Jugenderhebungen § 48 Z 2, sie stehen in Z 1
bestimmung: § 45 Abs 3 Jugendgerichtsgesetz 1988 (JGG)
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/JGG/PrivatanklageKosten.lean
kurz: Seit 30. Oktober 2026 dürfen die Kosten der Jugenderhebungen den Verurteilten nicht verrechnet werden. Als Stelle der Jugenderhebungen nennt das Gesetz aber die Ziffer für Tatausgleich und gemeinnützige Leistungen.
---

## Wortlaut

§ 45 Abs 3 JGG (`NOR40281177`, angefügt durch BGBl. I Nr. 91/2026): „Die durch eine Ton- und Bildaufnahme einer Vernehmung (§ 36a Abs. 2), eine medizinische Untersuchung (§ 37a) sowie durch Jugenderhebungen (§§ 43, 48 Z 2) verursachten Kosten sind bei der Bemessung der Kosten eines Strafverfahrens sowie des Pauschalkostenbeitrages (§§ 381, 388 StPO) nicht zu berücksichtigen.“

§ 48 Z 1 JGG (`NOR40221702`): „die Lebens- und Familienverhältnisse eines Unmündigen oder Jugendlichen samt dem wirtschaftlichen und sozialen Hintergrund, seine Entwicklung und seinen Reifegrad sowie alle anderen Umstände zu erheben, die zur Beurteilung der Person und seiner körperlichen, geistigen und seelischen Eigenart dienen können (Jugenderhebungen);“

§ 48 Z 2 JGG: „an einem Tatausgleich oder an der Vermittlung und Durchführung von gemeinnützigen Leistungen, Schulungen und Kursen mitzuwirken;“

## Was ungereimt ist

Das Wort „Jugenderhebungen“ und die Ziffer passen nicht zusammen: Die Jugenderhebungen sind in Z 1 beschrieben. Der Fehler steht schon im Bundesgesetzblatt (BGBl. I Nr. 91/2026), nicht erst in der Wiedergabe im RIS.

## Folge

Vermutlich keine: Das Wort „Jugenderhebungen“ und der daneben genannte § 43 sagen klar, welche Kosten gemeint sind. Die Materialien (ErläutRV 625 BlgNR XXVIII. GP, ‚Zu Z 2‘) wiederholen ‚§§ 43, 48 Z 2‘ neben den Jugenderhebungen, ohne die Ziffer zu erklären.

## Was das Modell tut

`JGG.PrivatanklageKosten.kostenBemessung45` rechnet nach dem Wort: Die Kosten der Jugenderhebungen bleiben außer Betracht.
