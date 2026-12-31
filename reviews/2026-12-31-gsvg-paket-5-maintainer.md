# GSVG, Paket 5 (§§ 111 bis 129): Endkontrolle

Stand 31. Dezember 2026. Inoffiziell, keine Rechtsauskunft.

## Gelesen

Die vier Module `GSVG.PvZeiten`, `GSVG.PvWartezeit`, `GSVG.PvBemessung` und `GSVG.PvWanderversicherung`, die Fragen, die
Befunde und die Zeilen für Fristen und Beträge.

## Am Normtext verglichen

§§ 111 bis 123, 125 bis 127, 127b, 127c, 128 und 129 GSVG, § 298 Abs 4 GSVG, § 236 Abs 4 und 4a ASVG.

## Bestätigt

* Wartezeit, Rahmenzeitraum und die Wege des § 120 Abs 6; Rangfolgen der §§ 119, 119a und 129 Abs 4.
* Unwirksame Beiträge nach dem Stichtag samt allen Ausnahmen des § 118 Abs 2.
* Teiler und Monatszahl der Übergangsjahre nach § 298 Abs 4.
* Nachkauf: 22,8 % vom Dreißigfachen der Höchstbeitragsgrundlage.

## Geändert

* `ersatzzeit116`: Kriegs- und Wehrdienstzeiten (Z 2) zählten ohne die Bedingung des § 116 Abs 4 Satz 2, dass eine Beitrags-
  oder Ersatzzeit nach dem GSVG vorangeht oder nachfolgt. Die Bedingung war nur als eigene Funktion da. Jetzt ist sie Eingabe.
* `ersatzzeit116` kennt nun auch die frühere selbständige Erwerbstätigkeit (Z 1) samt der Sperre des Abs 4 Satz 1.
* `artErfuellt`: Ist die Behinderung nach Z 4 weggefallen (Abs 4 Satz 4), zählt die Zeit nicht; die Eingabe fehlte.
* `schulzeitMonate`: Der Ausschluss des Abs 3 (schon in einer anderen Pensionsversicherung berücksichtigt) fehlte.
* § 116 Abs 1 Z 1 Satz 3 war als gerechnet markiert, ist es aber nicht; jetzt unter „Nicht modelliert“.
* § 120 Abs 7 Schlussteil: Die Begründung sagte, die Folge entfalle. Offen ist, ob die 180 Beitragsmonate der lit. a gemeint
  sein könnten; das steht jetzt dort. § 236 Abs 4a ASVG hat denselben leeren Verweis.
* § 127b: Die Beiträge sind aufgewertet einzugeben. Befund zu § 129 Abs 3 an die Spannung im Modul angeglichen.
* Frage zum Nachkauf: Hinweis auf den Faktor ab dem 40. Geburtstag.

## Mutation

`artErfuellt` 47 gültig, 42 getötet; vier Überlebende sind gleichwertig (vertauschte Eingaben einer Und- oder Oder-Verknüpfung),
für den fünften (Staatsbürgerschaft nur 1938 bei Anstaltspflege) gibt es jetzt ein Beispiel. `ersatzzeit116` 14 von 14 getötet.

## Nicht nachgelesen

* Die importierten ASVG-Module und § 16 APG, § 298 Abs 6, §§ 117a und 117b nur gegen die Kurzfassung im Modul.
* Rechtssätze des OGH, Entscheidungen des VwGH, VO (EG) 883/2004.

## Offen

* Verordnung mit dem Faktor für den Nachkauf nach dem 40. Geburtstag nicht gefunden.
* § 116 Abs 4 Satz 3 nach dem 1. April 1959; § 129 Abs 3 bei Gleichstand und letztem Monat in der dritten Versicherung.
* Fristenden an freien Tagen.

Keine Rechtsauskunft.
