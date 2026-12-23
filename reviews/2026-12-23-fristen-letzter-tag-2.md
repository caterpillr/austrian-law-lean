# Bericht: Fristen bei ORF-Beitrag, Abgeltung der Mitwirkung und Erwachsenenvertretung, 23. 12. 2026

Branch `fristen-letzter-tag-2`. Fortsetzung von `reviews/2026-12-22-fristen-letzter-tag.md` für drei Stellen, die das Review zu PR #1267 gemeldet hat, und für § 1486a ABGB. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Die vier Stellen

| Norm | Definition | Fehler | Jetzt |
|---|---|---|---|
| § 17 Abs 6 ORFBeitrG | `ORFBeitrG/Verfahren.verjaehrt` | volle Jahre, am letzten Tag schon verjährt | Kalendertage; freier letzter Tag rückt (Folgerung: Art 5 EuFrÜb, VwGH 95/18/0786) |
| § 11 Abs 3 EPG | `EPG/Pflichten.verjaehrt` | freier letzter Tag rückte nicht | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) |
| § 1486a ABGB | `ABGB/VerjaehrungKurzeFristen.verjaehrt1486a` | wie § 11 Abs 3 EPG | gemeinsame Funktion; `EPG/Pflichten.verjaehrt` ruft sie auf |
| § 246 Abs 1 Z 5 und 6 ABGB | `ABGB/Erwachsenenschutz.abgelaufen` | volle Monate, am letzten Tag schon abgelaufen | Kalendertage; freier letzter Tag rückt **nicht** (Folgerung) |

## Rechtslage

* **ORF-Beitrag:** § 12 Abs 1 ORFBeitrG verweist auf das AVG, nicht auf die BAO. Das AVG hat keine Regeln zur Verjährung, und die des ABGB gelten im öffentlichen Recht nicht ohne Weiteres (VwGH 2010/17/0022). Beginn, wahrende Handlung und Hemmung sind darum nicht geregelt: Die Tage sind Eingaben, eine behauptete Hemmung gibt `offen`.
* **EPG und § 1486a ABGB:** § 1495 Satz 2 ABGB: Die Verjährung läuft auch während der Ehe oder Partnerschaft; ein anhängiges Verfahren über die Abgeltung hemmt sie.
* **Erwachsenenvertretung:** Sie endet durch bloßen Zeitablauf. § 903 Satz 3 ABGB und Art 5 EuFrÜb setzen eine Handlung voraus, die in der Frist vorzunehmen ist; darum rückt das Ende nicht. Bei der gerichtlichen legt der Beschluss das Ende fest (§ 123 Abs 1 Z 4 AußStrG, OGH 6 Ob 198/25y, 9 Ob 122/25v). Die Verlängerung der Höchstfrist von drei auf fünf Jahre (1. 7. 2025) ändert einen festgesetzten Tag nicht. Ein vorher begonnenes Erneuerungsverfahren hält die Bestellung aufrecht (§ 128 Abs 4 AußStrG).
* **Ältere Vertretungen (§ 1503 Abs 9 ABGB):** Sachwalter aus der Zeit vor dem 1. 7. 2018 gelten als gerichtliche Erwachsenenvertreter; ihre Vertretung endet „mit 1. Jänner 2024“, außer es wurde davor ein Erneuerungsverfahren eingeleitet (Z 10, 14). Ob der 1. Jänner selbst dazugehört, ist `offen`. Die Vertretung durch nächste Angehörige endet mit Ablauf des 30. 6. 2021 (Z 17).

## Veröffentlichte Ergebnisse, die sich ändern

* § 246 ABGB: `gesetzlich_endet_frueher` sagte bisher, nach 36 (60) vollen Monaten sei die Vertretung abgelaufen. Am letzten Tag selbst besteht sie noch: Bei einer Eintragung am 1. 12. 2026 ist sie am 1. 12. 2029 noch nicht abgelaufen, erst am 2. 12. 2029.
* `Fragen/Erwachsenenschutz` (`tochter_gesetzlich`) und `Faelle/Vorsorge` (`karl_ohne_vorsorge`) zeigen jetzt die beiden Grenztage statt der Monatszahlen. Die Antwort „endet nach drei Jahren“ bleibt.
* `verjaehrung_drei_jahre` (ORF-Beitrag) ist durch `orf_verjaehrung_beispiele` ersetzt; `verjaehrt_beispiel` (EPG) und `verjaehrt_1486a_grenze` haben neue Beispiele, die alten Werte an Werktagen bleiben.

## Prüfungen

* Bau der vier Module und ihrer acht direkten Aufrufer außerhalb des Pakets (`--wfail`): grün.
* `mutiere.py` für die geänderten Definitionen: 105 gültige Mutanten, 102 getötet. Die drei überlebenden (alle in `letzteTage`) sind gleichwertig: Sie ändern nur, welcher Zweig am Grenztag selbst gilt, und beide Zweige ergeben dort denselben Tag. Für `EPG/Pflichten.verjaehrungsEnde` erzeugt das Werkzeug keinen gültigen Mutanten; die Definition ruft nur `ende1486a` auf.
* `check_sources.sh --ohne-tests` und die Selbsttests `verify/test_*.py`: ohne Fehler.
* `zitate_gate.py`: endet örtlich mit einer Meldung zu `BVG/Gleichheit`, das dieser PR nicht ändert (ein Zitat fehlt nur im örtlichen Zwischenspeicher).
* Nicht gelaufen: Gate, voller Build, Link-Check der Webseite.
