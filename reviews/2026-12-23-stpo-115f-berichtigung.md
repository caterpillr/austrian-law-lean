# § 115f Abs 4 StPO: Berichtigung der Lesart zur vorläufigen Einsicht

**Anlass:** Beim Review von PR #1311 (FinStrG, §§ 89 bis 97) fiel auf, dass § 92b FinStrG und § 115f Abs 4 StPO gleich gebaut sind, unser veröffentlichtes StPO-Modul den Satz aber enger las.

**Bisher:** „In diesem Fall“ (Abs 4 Satz 2) meinte nur die Z 3 (flüchtiger Beschuldigter). Der Bericht `2026-12-11-ap195a.md` hielt fest, dass die Materialien nicht gelesen waren.

**Gelesen:** Ausschussbericht 16 BlgNR XXVIII. GP, zu § 115f. Er nennt die Fälle der Z 1 bis 3, erlaubt bei Gefahr im Verzug vorläufig ‚auch Zugang zu den Daten‘ und beschränkt das auf ‚die im Gesetz genannten und klar definierten (engen) Ausnahmefälle‘ (Mehrzahl). Ein umfassender Zugang zu allen Daten ist davon nicht gedeckt.

**Jetzt:** `einsichtVorlaeufig` gilt in jedem der drei Fälle und setzt voraus, dass die Sicherstellung selbst zulässig ist (`einsicht_setzt_sicherstellung_voraus`). Die engere Lesart rechnet `einsichtVorlaeufigEng`; beide stehen nebeneinander in `einsicht_in_jedem_fall_des_abs4`. Angepasst sind auch die Frage zum Handy und der Praxisfall zur Hausdurchsuchung.

## Gate

Volles Gate am 23. Dezember 2026 auf `d0dd4633`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
