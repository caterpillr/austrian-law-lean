---
titel: ZPO § 485 verweist auf § 423, dort steht jetzt die Geldstrafe statt des Ergänzungsurteils
bestimmung: § 485 Zivilprozessordnung (ZPO), Aussetzung der Berufungsverhandlung bei beantragter Ergänzung des Urteils, mit §§ 420 und 423
art: Verweis auf das falsche Ziel (Änderungsbefehl der Novelle nicht durchführbar)
issue: 1553
modul: AustrianLawLean/ZPO/Berufungszuruecknahme484.lean
kurz: Die Anti-SLAPP-Novelle hat das Ergänzungsurteil von § 423 nach § 420 verschoben und unter § 423 eine Geldstrafe eingefügt. Der Verweis in § 485 sollte mitgehen; laut RIS konnte die Ersetzung nicht durchgeführt werden.
---

## Wortlaut vorher und nachher

Heute (`NOR12020628`, Fassung vom 29. 12. 2026, Text seit 1922 unverändert):

> § 485: „Die Verhandlung über die Berufung gegen ein Urtheil, dessen Ergänzung gemäß §. 423 (Anm. 1) beantragt wurde, kann auf Antrag ausgesetzt werden, bis entweder das Ergänzungsurtheil ohne Berufung in Rechtskraft erwachsen oder auch die Berufung gegen das Ergänzungsurtheil an das Berufungsgericht gelangt ist. Im letzteren Falle ist die Verhandlung über beide Berufungen zu verbinden.“

Die Anmerkung im RIS dazu:

> „Anm. 1: Art. 2 Z 11b der Anti-SLAPP-Richtlinie-Umsetzungsnovelle – ASRUN, BGBl. I Nr. 110/2026 lautet: „In § 485 wird das Zitat „§ 423“ durch das Zitat „§ 420“ ersetzt.“. Diese Anordnung konnte nicht durchgeführt werden.“

## Fassungsgeschichte

* **Bis 23. Dezember 2026:** Das Ergänzungsurteil stand in § 423, der Verweis in § 485 stimmte.
* **Novelle (BGBl. I Nr. 110/2026, kundgemacht am 23. Dezember 2026):** Art. 2 Z 9 lautet: „Die §§ 423 und 424 erhalten die Paragraphenbezeichnungen „§ 420.“ und „§ 421.“.“ Z 11 fügt einen neuen § 423 ein („Sanktion bei offensichtlich unbegründeter Klage oder missbräuchlicher Klageerhebung gegen öffentliche Beteiligung“). Z 11a passt den Verweis in § 430 an, Z 11b sollte den in § 485 anpassen.
* **§ 636 Abs 8:** Er setzt auch § 485 „in der Fassung der Anti-SLAPP-Richtlinie-Umsetzungsnovelle“ mit Ablauf des Tages der Kundmachung in Kraft.
* **Warum die Ersetzung nicht ging:** Das RIS nennt keinen Grund. Mutmaßlich liegt es an der Schreibweise: § 485 schreibt „§. 423“ mit Punkt, der Änderungsbefehl sucht „§ 423“ ohne Punkt.

## Was ungereimt ist

Wörtlich genommen verweist § 485 auf eine Ergänzung des Urteils nach § 423. Dort geht es seit 24. Dezember 2026 um eine Geldstrafe, nicht um eine Ergänzung. Was gemeint ist, zeigt die Novelle selbst: die Ergänzung nach § 420. Offen ist, ob der Änderungsbefehl trotz der abweichenden Schreibweise wirkt oder ob § 485 nur im Weg der Auslegung auf § 420 zu beziehen ist. In beiden Fällen spricht die Absicht der Novelle dafür, dass die Aussetzung weiter möglich ist.

## Aussage der Materialien

Zu Z 11b nicht durchgesehen. Rechtsprechung zur neuen Fassung gibt es noch nicht.

## Was das Modell tut

`ZPO.Berufungszuruecknahme484.aussetzungNachASRUN` rechnet beide Lesarten: nach dem Wortlaut nicht geregelt, nach der Absicht der Novelle Aussetzung auf Antrag wie bisher. `lesarten485_weichen_ab` zeigt den Unterschied. Das Modell ändert den Gesetzestext nicht und entscheidet nicht. Issue #1553.
