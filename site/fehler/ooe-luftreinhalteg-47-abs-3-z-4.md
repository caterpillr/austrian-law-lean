---
titel: Oö. LuftEG § 47: Der Strafrahmen bis 3.000 Euro für versäumte Registereintragungen kommt nie zum Zug
bestimmung: § 47 Abs 2 Z 5 und Abs 3 Z 1 und Z 4 Oö. Luftreinhalte- und Energietechnikgesetz 2002
art: Wertungswiderspruch (ein Strafrahmen und eine Wiederholungsregel laufen leer)
issue: keines
modul: AustrianLawLean/OoeLuftEG/Register.lean
kurz: Wer eine Anlage nicht ins Register einträgt, soll beim ersten Mal höchstens 3.000 Euro zahlen; dieselbe Tat fällt aber unter die 10.000-Euro-Regel für Anlagen ab 1 MW.
---

## Wortlaut

Alle drei Stellen stehen so im Landesgesetzblatt, LGBl. Nr. 65/2018 (kundgemacht am 31. August 2018):

> § 47 Abs 2: „… mit Geldstrafe bis zu 3.000 Euro zu bestrafen, wer … 5. als verfügungsberechtigte Person entgegen § 18a Abs. 1 oder 3 - allenfalls iVm. § 38 Abs. 3 - oder entgegen § 52 Abs. 11 oder 12 eine Eintragung in das Register nicht oder nicht rechtzeitig durchführt, …“

> § 47 Abs 3: „… mit Geldstrafe bis zu 10.000 Euro zu bestrafen, wer 1. als verfügungsberechtigte Person im Wiederholungsfall entgegen § 18a Abs. 1 oder 3 - allenfalls iVm. § 38 Abs. 3 - oder entgegen § 52 Abs. 11 oder 12 eine Eintragung in das Register nicht oder nicht rechtzeitig durchführt, … 4. eine Verwaltungsübertretung nach Abs. 2 begeht, die im Zusammenhang mit einer Feuerungsanlage oder einer sonstigen Gasanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW steht.“

## Was ungereimt ist

Die Eintragungspflichten, die Abs 2 Z 5 nennt, treffen Anlagen ab 1 MW: § 18a Abs 1 beginnt mit „Die Betreiberin bzw. der Betreiber einer Feuerungsanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW“, § 52 Abs 11 und 12 nennen dieselbe Schwelle. Damit ist jede Übertretung nach Abs 2 Z 5 zugleich eine nach Abs 3 Z 4, und der Rahmen bis 3.000 Euro bleibt leer. Auch die Wiederholungsregel des Abs 3 Z 1 ändert nichts, weil schon die erste Tat bis 10.000 Euro reicht.

Eine Lesart, die Abs 3 Z 4 auf die übrigen Ziffern beschränkt, gibt dem Rahmen bis 3.000 Euro wieder einen Sinn; der Wortlaut („eine Verwaltungsübertretung nach Abs. 2“) macht diese Einschränkung nicht.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung zu § 47 Abs 3 Z 4: keine gefunden.

## Was das Modell tut

`OoeLuftEG.Register.hoechststrafeCent` gibt für die erste versäumte Eintragung keinen Betrag aus (offen) und nennt für die Wiederholung 10.000 Euro.
