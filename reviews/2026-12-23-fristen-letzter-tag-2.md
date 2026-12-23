# Bericht: Fristen bei ORF-Beitrag, Abgeltung der Mitwirkung und Erwachsenenvertretung, 23. 12. 2026

Branch `fristen-letzter-tag-2`. Fortsetzung von `reviews/2026-12-22-fristen-letzter-tag.md` für drei Stellen, die das Review zu PR #1267 gemeldet hat, und für § 1486a ABGB. Kein Mensch hat die rechtliche Richtigkeit geprüft. Der Text ist nach dem Review zu PR #1287 angepasst (`reviews/2026-12-23-pr1287-review.md`, Abschnitt Erledigung).

## Die vier Stellen

| Norm | Definition | Fehler | Jetzt |
|---|---|---|---|
| § 17 Abs 6 ORFBeitrG | `ORFBeitrG/Verfahren.verjaehrt` | volle Jahre, am letzten Tag schon verjährt | Kalendertage; freier letzter Tag rückt (Folgerung: Art 5 EuFrÜb, VwGH 95/18/0786) |
| § 11 Abs 3 EPG | `EPG/Pflichten.verjaehrt` | freier letzter Tag rückte nicht | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb); bis zu 40 Tage länger (§ 2 1. COVID-19-JuBG); vor 2010 `offen` |
| § 1486a ABGB | `ABGB/VerjaehrungKurzeFristen.verjaehrt1486a` | wie § 11 Abs 3 EPG | gemeinsame Funktion auf der Grundlage von `ABGB/VerjaehrungKlage.verjaehrtBeiKlage`; `EPG/Pflichten.verjaehrt` ruft sie auf; Leistungen bis 1999 nach der alten Frist von drei Jahren |
| § 246 Abs 1 Z 5 und 6 ABGB | `ABGB/Erwachsenenschutz.abgelaufen` | volle Monate, am letzten Tag schon abgelaufen | Kalendertage; freier letzter Tag: bis zum nächsten Werktag `offen` |

## Rechtslage

* **ORF-Beitrag:** § 12 Abs 1 ORFBeitrG verweist auf das AVG, nicht auf die BAO. Das AVG hat keine Regeln zur Verjährung, und die des ABGB gelten im öffentlichen Recht nicht ohne Weiteres (VwGH 2010/17/0022). Beginn, wahrende Handlung und Hemmung sind darum nicht geregelt: Die Tage sind Eingaben, eine behauptete Hemmung gibt `offen`.
* **EPG und § 1486a ABGB:** § 1495 Satz 2 ABGB: Die Verjährung läuft auch während der Ehe oder Partnerschaft; ein anhängiges Verfahren über die Abgeltung hemmt sie.
* **Erwachsenenvertretung:** Sie endet durch bloßen Zeitablauf; an ihrem Ende hängt aber die neue Eintragung oder der Antrag auf Erneuerung. Ob ein freier letzter Tag nach § 903 Satz 3 ABGB und Art 5 EuFrÜb rückt, ist nicht entschieden: bis zum nächsten Werktag `offen`. Bei der gerichtlichen legt der Beschluss das Ende fest (§ 123 Abs 1 Z 4 AußStrG, OGH 6 Ob 198/25y, 9 Ob 122/25v). Die Verlängerung der Höchstfrist von drei auf fünf Jahre (1. 7. 2025) ändert einen festgesetzten Tag nicht und gilt nicht für Vertretungen, deren drei Jahre vor dem 1. 7. 2025 endeten (§ 1503 Abs 27: „bereits eingerichteten“). Ein vorher begonnenes Erneuerungsverfahren hält die Bestellung aufrecht (§ 128 Abs 4 AußStrG).
* **Ältere Vertretungen (§ 1503 Abs 9 ABGB):** Sachwalter aus der Zeit vor dem 1. 7. 2018 gelten als gerichtliche Erwachsenenvertreter; ihre Vertretung endet „mit 1. Jänner 2024“, außer es wurde davor ein Erneuerungsverfahren eingeleitet (Z 10, 14). Ob der 1. Jänner selbst dazugehört, ist `offen`. Die Vertretung durch nächste Angehörige endet mit Ablauf des 30. 6. 2021 (Z 17).

## Veröffentlichte Ergebnisse, die sich ändern

* § 246 ABGB: `gesetzlich_endet_frueher` sagte bisher, nach 36 (60) vollen Monaten sei die Vertretung abgelaufen. Am letzten Tag selbst besteht sie noch: Bei einer Eintragung am 1. 12. 2026 ist sie am 1. 12. 2029 noch nicht abgelaufen, erst am 4. 12. 2029; am 2. und 3. 12. ist es `offen`, weil der 1. 12. 2029 ein Samstag ist.
* `Fragen/Erwachsenenschutz` (`tochter_gesetzlich`) und `Faelle/Vorsorge` (`karl_ohne_vorsorge`) zeigen jetzt die beiden Grenztage statt der Monatszahlen. Die Antwort „endet nach drei Jahren“ bleibt.
* `verjaehrung_drei_jahre` (ORF-Beitrag) ist durch `orf_verjaehrung_beispiele` ersetzt; `verjaehrt_beispiel` (EPG) und `verjaehrt_1486a_grenze` haben neue Beispiele, die alten Werte an Werktagen bleiben.

## Prüfungen

Stand nach dem Review: siehe `reviews/2026-12-23-pr1287-review.md`, Abschnitt Erledigung.
