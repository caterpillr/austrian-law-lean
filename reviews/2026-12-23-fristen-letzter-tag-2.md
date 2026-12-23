# Bericht: Fristen bei ORF-Beitrag, eingetragener Partnerschaft und Erwachsenenvertretung, 23. 12. 2026

Branch `fristen-letzter-tag-2`. Fortsetzung von `reviews/2026-12-22-fristen-letzter-tag.md` für drei Stellen, die das Review zu PR #1267 gemeldet hat. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Die drei Stellen

| Norm | Definition | Fehler | Jetzt |
|---|---|---|---|
| § 17 Abs 6 ORFBeitrG | `ORFBeitrG/Verfahren.verjaehrt` | volle Jahre, am letzten Tag schon verjährt | Kalendertage; freier letzter Tag rückt (Folgerung: Art 5 EuFrÜb, VwGH 95/18/0786) |
| § 11 Abs 3 EPG | `EPG/Pflichten.verjaehrt` | freier letzter Tag rückte nicht | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) |
| § 246 Abs 1 Z 5 und 6 ABGB | `ABGB/Erwachsenenschutz.abgelaufen` | volle Monate, am letzten Tag schon abgelaufen | Kalendertage; freier letzter Tag rückt **nicht** (Folgerung) |

## Rechtslage

* **ORF-Beitrag:** § 12 Abs 1 ORFBeitrG verweist auf das AVG, nicht auf die BAO. Das AVG hat keine Regeln zur Verjährung, und die des ABGB gelten im öffentlichen Recht nicht ohne Weiteres (VwGH 2010/17/0022). Beginn, wahrende Handlung und Hemmung sind darum nicht geregelt: Die Tage sind Eingaben, eine behauptete Hemmung gibt `offen`.
* **EPG:** § 1495 Satz 2 ABGB: Die Verjährung läuft auch während der Partnerschaft; ein anhängiges Verfahren über die Abgeltung hemmt sie.
* **Erwachsenenvertretung:** Sie endet durch bloßen Zeitablauf. § 903 Satz 3 ABGB und Art 5 EuFrÜb setzen eine Handlung voraus, die in der Frist vorzunehmen ist; darum rückt das Ende nicht. Bei der gerichtlichen legt der Beschluss das Ende fest (§ 123 Abs 1 Z 4 AußStrG, OGH 6 Ob 198/25y, 9 Ob 122/25v). Die Verlängerung der Höchstfrist von drei auf fünf Jahre (1. 7. 2025) ändert einen festgesetzten Tag nicht. Ein vorher begonnenes Erneuerungsverfahren hält die Bestellung aufrecht (§ 128 Abs 4 AußStrG).

## Antworten, die sich ändern

Keine. `Fragen/Erwachsenenschutz` (`tochter_gesetzlich`) und `Faelle/Vorsorge` (`karl_ohne_vorsorge`) zeigen jetzt die beiden Grenztage statt der Monatszahlen.

## Gleiche Stelle, nicht geändert

`ABGB/VerjaehrungKurzeFristen.verjaehrt1486a` (§ 1486a ABGB) hat denselben Wortlaut wie § 11 Abs 3 EPG für Ehegatten und verschiebt einen freien letzten Tag ebenfalls nicht.

## Prüfungen

PRUEFUNGEN
