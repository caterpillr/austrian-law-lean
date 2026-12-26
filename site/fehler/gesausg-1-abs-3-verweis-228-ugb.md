---
titel: GesAusG § 1 Abs 3 verweist auf § 228 UGB, den es seit 2015 nicht mehr gibt
bestimmung: § 1 Abs 3 Gesellschafter-Ausschlussgesetz (GesAusG)
art: Verweis auf eine aufgehobene Stelle
issue: keines
modul: AustrianLawLean/GesAusG/Voraussetzungen.lean
kurz: Welche Unternehmen verbunden sind, soll § 228 Abs 3 UGB sagen. Der ist seit 20. Juli 2015 außer Kraft. Eine neue Definition steht in § 189a Z 8 UGB.
---

## Wortlaut

§ 1 Abs 3 GesAusG (`NOR40109030`): „Als Anteile, die dem Hauptgesellschafter gehören, gelten auch Anteile anderer mit dem Hauptgesellschafter verbundener Unternehmen (§ 228 Abs. 3 UGB)“.

§ 8 GesAusG (`NOR40078152`): Verweise auf andere Bundesgesetze meinen diese „in ihrer jeweils geltenden Fassung“.

## Was ungereimt ist

Das Rechnungslegungs-Änderungsgesetz 2014 (BGBl. I Nr. 22/2015) hat § 228 UGB aufgehoben. § 906 Abs 28 UGB (`NOR40279624`) zählt ihn unter den Paragraphen auf, die „mit 20. Juli 2015 außer Kraft“ treten. Seither definiert § 189a Z 8 UGB (`NOR40275555`) verbundene Unternehmen als „zwei oder mehrere Unternehmen innerhalb einer Gruppe, wobei eine Gruppe das Mutterunternehmen und alle Tochterunternehmen bilden“.

Dasselbe Gesetz hat sieben weitere Gesetze geändert, darunter das Aktiengesetz und das GmbH-Gesetz, das GesAusG aber nicht. Der Fehler steht also so im Bundesgesetzblatt. § 16 Abs 5 des Übernahmegesetzes (`NOR40195747`) verweist heute auf § 189a Z 8 UGB.

## Folge

Vermutlich klein. Der frühere § 228 Abs 3 UGB (`NOR40069943`) stellte auf den Konzernabschluss des obersten Mutterunternehmens ab, § 189a Z 8 auf Mutter und alle Töchter. Beides meint den Konzern. Ob sich am Rand Unterschiede ergeben, ist hier nicht geprüft. § 906 Abs 28 lässt das alte Recht nur für Unterlagen der Rechnungslegung über ältere Geschäftsjahre weiter gelten.

## Rechtsprechung

Zu diesem Verweis nicht gefunden (RIS, Justiz und VwGH, Abfrage nach §§ 1 bis 11 GesAusG; VfGH, Suchwort „Gesellschafter-AusschlussG“; 26. Dezember 2026). VfGH G 30/2017 vom 27. Juni 2018 gibt § 1 Abs 3 samt dem Verweis wieder.

## Was das Modell tut

`GesAusG.Voraussetzungen.anteileMitVerbundenen` nimmt als Eingabe, ob ein Unternehmen verbunden ist. Der Dateikopf liest den Verweis als § 189a Z 8 UGB und nennt das eine Lesart.
