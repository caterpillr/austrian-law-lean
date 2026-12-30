---
titel: Wiener Pflanzenschutzmittelgesetz § 11 Abs 1 Z 2 verweist in lit c und d je auf den Absatz davor
bestimmung: § 11 Abs 1 Z 2 lit c und d Wiener Pflanzenschutzmittelgesetz, Strafen für das Fehlen der Ausbildungsbescheinigung und des Lichtbildausweises
art: Verweis auf das falsche Ziel (Fehler im Landesgesetzblatt)
issue: 1570
modul: AustrianLawLean/WrPSMG/Strafen.lean
kurz: § 11 Abs 1 Z 2 lit c nennt § 4 Abs 2 und lit d § 4 Abs 3. Die Pflichten stehen in § 4 Abs 3 und 4. So steht es schon im Landesgesetzblatt Nr. 46/2024.
---

## Wortlaut

Geltende Fassung (`LWI40017163`): Bis zu 1.000 Euro, wer

> „c) bei der Verwendung bzw. Anwendung von Pflanzenschutzmitteln (§ 2) den mit der Überwachung betrauten Aufsichtsorganen (§ 10 Abs. 2) keine gültige Ausbildungsbescheinigung vorweisen kann (§ 4 Abs. 2) oder d) entgegen § 4 Abs. 3 keinen gültigen Lichtbildausweis mit sich führt und vorweisen kann.“

§ 4 Abs 2 regelt die Ausbildung als Voraussetzung des Tätigwerdens. Das Mitführen und Vorweisen der Bescheinigung steht in § 4 Abs 3, der Lichtbildausweis in § 4 Abs 4.

## Fassungsgeschichte

* **Bis 13. Dezember 2024** (`LWI40010731`): lit c nannte „§ 4 Abs. 3“, lit d „§ 4 Abs. 4“.
* **LGBl. für Wien Nr. 46/2024:** Das Gesetzblatt selbst druckt in lit c „§ 4 Abs. 2“ und in lit d „§ 4 Abs. 3“. § 4 Abs 3 und 4 haben ihre Nummern behalten.

## Was ungereimt ist

Die beiden Verweise zeigen je einen Absatz zu früh. Ob die Strafe trotzdem greift, sagt der Text nicht. Beide Punkte beschreiben die verbotene Handlung auch selbst.

## Aussage der Materialien

Nicht durchgesehen.

## Was das Modell tut

`WrPSMG.Strafen` übernimmt den Höchstbetrag von 1.000 Euro nach dem Wortlaut. Ob die Strafe trotz des Verweises greift, führt `verweisTrifft` als offen. Das Modell ändert den Gesetzestext nicht. Issue #1570.
