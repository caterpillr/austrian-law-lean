import AustrianLawLean.Grundlagen.Datum

/-!
# Bestandsschutz aus Novellen ab 2010 (§§ 677, 689, 694 und 710 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 654
(`NOR40121068`), § 655 (`NOR40119802`), § 656 (`NOR40134268`), § 657 (`NOR40123306`), § 659 (`NOR40125036`), § 660
(`NOR40127953`), § 661 (`NOR40130037`), § 662 (`NOR40154339`), § 663 (`NOR40134278`), § 664 (`NOR40136866`), § 665
(`NOR40190828`), § 666 (`NOR40137778`), § 667 (`NOR40147165`), § 668 (`NOR40147036`), § 670 (`NOR40147168`), § 672
(`NOR40149710`), § 673 (`NOR40151870`), § 674 (`NOR40153378`), § 675 (`NOR40167650`), § 676 (`NOR40150996`), § 677
(`NOR40154346`), § 678 (`NOR40154279`), § 679 (`NOR40232075`), § 680 (`NOR40178810`), § 681 (`NOR40161660`), § 682
(`NOR40161671`), § 683 (`NOR40162733`), § 685 (`NOR40164383`), § 686 (`NOR40164105`), § 687
(`NOR40167651`), § 689 (`NOR40218690`), § 690 (`NOR40178812`), § 691 (`NOR40174293`), § 692 (`NOR40174086`), § 693
(`NOR40176647`), § 694 (`NOR40211784`), § 696 (`NOR40180387`), § 697 (`NOR40181332`), § 698 (`NOR40182331`), § 699
(`NOR40185116`), § 700 (`NOR40190835`), § 700a (`NOR40191185`), § 701 (`NOR40190804`), § 702 (`NOR40190900`), § 703
(`NOR40190896`), § 704 (`NOR40191782`), § 706 (`NOR40193182`), § 707 (`NOR40196131`), § 708 (`NOR40196133`), § 710
(`NOR40195862`), § 711 (`NOR40198578`), § 712 (`NOR40198579`).

Die meisten Bestimmungen der §§ 654 bis 712 sind Inkrafttretensdaten, abgelaufene Einmalfristen oder Trägerrecht und stehen unter
‚Nicht modelliert‘. Gerechnet sind hier die Regeln, die alte Rechtsverhältnisse noch fortgelten lassen. Die §§ 658, 669, 671, 688 und 695
stehen in eigenen Modulen (`ASVG/UebergangPension658`, `ASVG/PflegeKindNachtraeglich669`, `ASVG/Berufskrankheit671`), § 666 Abs 4 in
`ASVG/Invaliditaet255`.

Zitate:
* **§ 677 Abs 2 ASVG:** „§ 48 in der Fassung des Bundesgesetzes BGBl. I Nr. 187/2013 ist nur auf Personen anzuwenden, deren
  Einsatzvertrag nach dem 31. Dezember 2013 abgeschlossen wird.“
* **§ 689 Abs 4 ASVG:** „bleiben weiterhin nach diesen Bestimmungen pflichtversichert, und zwar so lange, als die unständige Beschäftigung
  in der Land- und Forstwirtschaft ausgeübt wird und keine Änderung des maßgeblichen Sachverhaltes eintritt.“
* **§ 689 Abs 8 ASVG:** „Auf Meldepflichten, die Beitragszeiträume vor dem 1. Jänner 2019 betreffen, sind die §§ 33, 34, 41, 56, 58 und
  113 in der am 31. Dezember 2018 geltenden Fassung weiterhin anzuwenden.“
* **§ 694 Abs 3 ASVG:** „so bleibt die bisherige Pflichtversicherung oder Befreiung von der Pflichtversicherung so lange aufrecht, als
  das zugrunde liegende Dienstverhältnis fortbesteht, es sei denn, die betreffende Person wünscht die Anwendung der Rechtslage in der
  Fassung des Bundesgesetzes BGBl. I Nr. 162/2015“
* **§ 710 Abs 2 ASVG:** „ist so lange weiterhin auf nicht übertragbare Optionen auf Beteiligungen am Unternehmen des Dienstgebers
  anzuwenden, als der Vorteil aus der Ausübung dieser Optionen einkommensteuerbefreit ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz, Rechtssätze), abgefragt am 30. Dezember 2026: ‚ASVG §689‘, ‚§694‘ und ‚§710‘ je 0 Treffer; zu § 677 nicht abgefragt.
VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Abweichung der Rechtsprechung vom Wortlaut.

## Befunde

* **Alte Versicherung im Auslands- und Exterritorialitätsfall (`asvg_bestandsschutz694`):** Sie endet mit dem Dienstverhältnis; eine
  rechtzeitige Erklärung bis 31. März 2017 wählte die neue Rechtslage ab 1. Jänner 2017.

## Annahmen und Lesarten

* § 694 Abs 3 betrifft nach den bis 2016 gelesenen Fassungen österreichische Beschäftigte amtlicher Vertretungen im Ausland (§ 3 Abs 2
  lit f) und Beschäftigte nicht österreichischer Staatsangehörigkeit bei exterritorialen Dienstgebern (§ 5 Abs 1 Z 9); ob die alte Lage
  bestand und ob die neue sie beenden würde, sind Eingaben.
* Vor dem 1. Jänner 2017 ist nach § 694 Abs 3 nichts zu entscheiden (`none`).
* § 689 Abs 4: Ob die Beschäftigung weiter ausgeübt wird und der Sachverhalt unverändert ist, sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10008147/p654/t1: Inkrafttreten von § 89 Abs 2a mit 1. September 2010.
* @nicht-modelliert 10008147/p655/t1: Inkrafttreten der §§ 65, 67, 67a und 68 mit 1. August 2010.
* @nicht-modelliert 10008147/p656/t1: Inkrafttreten von § 572 Abs 4 mit 1. Jänner 2011.
* @nicht-modelliert 10008147/p657/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten der 74. Novelle.
* @nicht-modelliert 10008147/p657/abs1/z1: Inkrafttreten mit 1. Jänner 2011.
* @nicht-modelliert 10008147/p657/abs1/z2: Inkrafttreten mit 1. Juli 2011.
* @nicht-modelliert 10008147/p657/abs1/z3: Rückwirkendes Inkrafttreten mit 1. September 2010.
* @nicht-modelliert 10008147/p657/abs2: Ermächtigung zur Rückwirkung der Schiedskommissionsverordnung 2010.
* @nicht-modelliert 10008147/p657/abs3/satz1: Verordnung über den technischen Start des Beitragseinbehalts bei ausländischen Renten (§ 73a); Verfahrensbeginn 2011.
* @nicht-modelliert 10008147/p657/abs3/satz2: Zielvorgabe für den Beginn des Einbehalts im Juli 2011.
* @nicht-modelliert 10008147/p657/abs4/satz1: Erstfeststellung durch die Krankenversicherungsträger nur für Pensionen mit Stichtag vor 2011 während der Umstellung; seit 2012 beim Pensionsversicherungsträger (Satz 4).
* @nicht-modelliert 10008147/p657/abs4/satz2: Mitteilung zwischen den Trägern während der Umstellung 2011.
* @nicht-modelliert 10008147/p657/abs4/satz3: Weiterführung der am 31. Dezember 2011 offenen Erstfeststellungen: Trägerzuständigkeit in abgeschlossenen Übergangsfällen.
* @nicht-modelliert 10008147/p657/abs4/satz4: Übernahme der Feststellungen durch den Pensionsversicherungsträger ab 2012: Zuständigkeit der Träger.
* @nicht-modelliert 10008147/p659/abs1: Inkrafttreten mit 1. Jänner 2011.
* @nicht-modelliert 10008147/p659/abs2: Früheres Entsendungsrecht in die Verwaltungskörper nur für Entsendungen im ersten Halbjahr 2011.
* @nicht-modelliert 10008147/p660/t1: Inkrafttreten von § 31 Abs 5 Z 34 und 35 mit 1. Mai 2011.
* @nicht-modelliert 10008147/p661/t1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p661/z1: Inkrafttreten von § 91 Abs 1a mit 1. Juli 2011.
* @nicht-modelliert 10008147/p661/z2: Inkrafttreten von §§ 70 Abs 4 und 248c Abs 1 mit 1. Jänner 2012.
* @nicht-modelliert 10008147/p662/abs1/satz1: Auflösung des Pensionsinstituts für Verkehr mit Ablauf 2014: Trägerorganisation.
* @nicht-modelliert 10008147/p662/abs1/satz2: Abwicklung durch den Vorstand ab 2014.
* @nicht-modelliert 10008147/p662/abs1/satz3: Auftrag an den Bundesgesetzgeber zu einem Auflösungsgesetz bis Juli 2013.
* @nicht-modelliert 10008147/p662/abs2: Gleichstellung der Übertragung der Anwartschaften mit der Kündigung eines Pensionskassenvertrags bei der Auflösung 2014/15; die Folge richtet sich nach dem Pensionskassenrecht, die Übertragung ist abgeschlossen.
* @nicht-modelliert 10008147/p663/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten der 76. Novelle.
* @nicht-modelliert 10008147/p663/abs1/z1: Inkrafttreten mit 1. Jänner 2012.
* @nicht-modelliert 10008147/p663/abs1/z2: Rückwirkendes Inkrafttreten mit 1. Juli 2011.
* @nicht-modelliert 10008147/p663/abs1/z3: Rückwirkendes Inkrafttreten mit 1. Jänner 2011.
* @nicht-modelliert 10008147/p663/abs2/satz1: Einleitung der Liste der Außerkrafttretensdaten.
* @nicht-modelliert 10008147/p663/abs2/z1: Außerkrafttreten von § 625 Abs 8 bis 15 mit Ablauf 2011.
* @nicht-modelliert 10008147/p663/abs2/z2: Rückwirkendes Außerkrafttreten von § 223 Abs 1 Z 2 lit b mit Ablauf 2010.
* @nicht-modelliert 10008147/p663/abs3: Verwaltungskostenziele für 2012.
* @nicht-modelliert 10008147/p663/abs4/satz1: Pensionsanpassung nur für das Kalenderjahr 2012; wirkt nur noch als Teil der heute bezogenen Pensionshöhe, die das Modell nicht rückrechnet.
* @nicht-modelliert 10008147/p663/abs4/satz2: Pensionsanpassung nur für das Kalenderjahr 2012; wirkt nur noch als Teil der heute bezogenen Pensionshöhe, die das Modell nicht rückrechnet.
* @nicht-modelliert 10008147/p663/abs4/z1: Pensionsanpassung nur für das Kalenderjahr 2012; wirkt nur noch als Teil der heute bezogenen Pensionshöhe, die das Modell nicht rückrechnet.
* @nicht-modelliert 10008147/p663/abs4/z2/satz1: Pensionsanpassung nur für das Kalenderjahr 2012; wirkt nur noch als Teil der heute bezogenen Pensionshöhe, die das Modell nicht rückrechnet.
* @nicht-modelliert 10008147/p663/abs4/z2/satz2: Pensionsanpassung nur für das Kalenderjahr 2012; wirkt nur noch als Teil der heute bezogenen Pensionshöhe, die das Modell nicht rückrechnet.
* @nicht-modelliert 10008147/p664/t1: Inkrafttreten mit 1. Juni 2012.
* @nicht-modelliert 10008147/p665/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten und Anmerkung zum aufgehobenen Abs 2.
* @nicht-modelliert 10008147/p665/abs1/z1: Inkrafttreten mit 1. Jänner 2013.
* @nicht-modelliert 10008147/p665/abs1/z2: Rückwirkendes Inkrafttreten mit 1. Jänner 2012.
* @nicht-modelliert 10008147/p665/abs1/z3: Rückwirkendes Inkrafttreten von § 658 Abs 4 mit 1. Jänner 2012.
* @nicht-modelliert 10008147/p665/abs3: Außerkrafttreten mit Ablauf 2012.
* @nicht-modelliert 10008147/p666/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p666/abs1/z1: Inkrafttreten mit 1. Juli 2012.
* @nicht-modelliert 10008147/p666/abs1/z2: Inkrafttreten mit 1. Jänner 2013.
* @nicht-modelliert 10008147/p666/abs1/z3: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p666/abs1/z4: Inkrafttreten mit 1. Jänner 2015.
* @nicht-modelliert 10008147/p666/abs2: Außerkrafttreten mit Ablauf des 30. Juni 2012.
* @nicht-modelliert 10008147/p666/abs3/satz1: Verminderte Pensionsanpassung nur für 2013 und 2014; wirkt nur noch als Teil der heute bezogenen Pensionshöhe.
* @nicht-modelliert 10008147/p666/abs3/z1: Verminderte Pensionsanpassung nur für 2013 und 2014; wirkt nur noch als Teil der heute bezogenen Pensionshöhe.
* @nicht-modelliert 10008147/p666/abs3/z2: Verminderte Pensionsanpassung nur für 2013 und 2014; wirkt nur noch als Teil der heute bezogenen Pensionshöhe.
* @nicht-modelliert 10008147/p666/abs3/s1: Verminderte Pensionsanpassung nur für 2013 und 2014; wirkt nur noch als Teil der heute bezogenen Pensionshöhe.
* @nicht-modelliert 10008147/p666/abs5: Anrechnung eines Ausgedinges bei der Ausgleichszulage nur für 2015.
* @nicht-modelliert 10008147/p667/t1/satz1: Einmalige Zusatzanpassung zum 1. Oktober 2012 für damals bezogene Pensionen; wirkt nur noch als Teil der heute bezogenen Pensionshöhe.
* @nicht-modelliert 10008147/p667/z1: Voraussetzung der einmaligen Anpassung 2012.
* @nicht-modelliert 10008147/p667/z2: Voraussetzung der einmaligen Anpassung 2012.
* @nicht-modelliert 10008147/p667/z3: Voraussetzung der einmaligen Anpassung 2012.
* @nicht-modelliert 10008147/p667/s1: Voraussetzung der einmaligen Anpassung 2012.
* @nicht-modelliert 10008147/p668/abs1: Inkrafttreten von § 4 Abs 1 Z 5 mit 1. Jänner 2013.
* @nicht-modelliert 10008147/p668/abs2: Befristete Einbeziehung der Schülerinnen und Schüler des medizinisch-technischen Fachdienstes bis Ende 2016.
* @nicht-modelliert 10008147/p670/t1: Inkrafttreten mit 1. Jänner 2013.
* @nicht-modelliert 10008147/p672/t1: Inkrafttreten mit 1. Juli 2013.
* @nicht-modelliert 10008147/p673/abs1: Inkrafttreten der Verfahrensänderungen mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p673/abs2: Außerkrafttreten mit Ablauf 2013.
* @nicht-modelliert 10008147/p674/abs1: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p674/abs2: Außerkrafttreten mit Ablauf 2013.
* @nicht-modelliert 10008147/p674/abs3: Frist für Vorschläge von Laienrichtern bis September 2013: abgelaufen.
* @nicht-modelliert 10008147/p675/abs1: Rückwirkendes Inkrafttreten mit 1. Jänner 2013.
* @nicht-modelliert 10008147/p675/abs2: Veröffentlichung der konsolidierten Gesamtverträge zum 1. Juli 2014: einmalige Pflicht, deren Termin vorbei ist.
* @nicht-modelliert 10008147/p675/abs3/satz1: Befristung von Finanzierungsbestimmungen an die Geltung der Vereinbarung nach Art 15a B-VG über das Gesundheitswesen (Zahlungen zwischen Trägern und Ländern, keine Rechte der Versicherten); neu gefasst in § 701 Abs 2.
* @nicht-modelliert 10008147/p675/abs3/satz2: Verordnung, die den Außerkrafttretenstag feststellt; Trägerfinanzierung.
* @nicht-modelliert 10008147/p676/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p676/abs1/z1: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p676/abs1/z2: Rückwirkendes Inkrafttreten mit 1. Februar 2013.
* @nicht-modelliert 10008147/p676/abs2/satz1: Einleitung der Liste der Außerkrafttretensdaten.
* @nicht-modelliert 10008147/p676/abs2/z1: Außerkrafttreten von §§ 291a bis 291j mit Ablauf des 1. Jänner 2014.
* @nicht-modelliert 10008147/p676/abs2/z2: Rückwirkendes Außerkrafttreten mit Ablauf des 31. Jänner 2013.
* @nicht-modelliert 10008147/p676/abs3: Einmalige Überweisung der Mittel des Härteausgleichsfonds am 1. Jänner 2014.
* @nicht-modelliert 10008147/p677/abs1: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p678/t1: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p679/abs1/satz1: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p679/abs1/satz2: Anmerkung: Abs 2 und 3 sind nach § 754 Abs 2 außer Kraft.
* @nicht-modelliert 10008147/p680/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p680/abs1/z1: Inkrafttreten mit 1. Juli 2013.
* @nicht-modelliert 10008147/p680/abs1/z2: Inkrafttreten mit 1. August 2013.
* @nicht-modelliert 10008147/p680/abs1/z3: Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p680/abs1/z4: Inkrafttreten mit 1. Jänner 2015.
* @nicht-modelliert 10008147/p680/abs2: Außerkrafttreten mit Ablauf des 31. Juli 2013.
* @nicht-modelliert 10008147/p680/abs3: Anwendungsbeginn der Zuschüsse nach § 53b Abs 3 bis 5: nur für Unfälle nach dem 30. Juli 2013; entscheidet heute nur noch für Unfälle von davor.
* @nicht-modelliert 10008147/p681/abs1: Inkrafttreten mit 1. Juli 2014.
* @nicht-modelliert 10008147/p681/abs2: Befristete Geltung des § 669 Abs 6a von 2014 bis Ende 2015.
* @nicht-modelliert 10008147/p682/t1: Inkrafttreten von §§ 153a Abs 1 und 343c Abs 1 mit 1. Juli 2015.
* @nicht-modelliert 10008147/p683/t1: Rückwirkendes Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p685/t1: Inkrafttreten mit 1. Juli 2014.
* @nicht-modelliert 10008147/p686/t1: Inkrafttreten mit 1. Juli 2014.
* @nicht-modelliert 10008147/p687/t1: Inkrafttreten mit 1. Jänner 2015.
* @nicht-modelliert 10008147/p689/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten der 85. Novelle.
* @nicht-modelliert 10008147/p689/abs1/z1: Inkrafttreten mit 1. Jänner 2017.
* @nicht-modelliert 10008147/p689/abs1/z2: Inkrafttreten der monatlichen Beitragsgrundlagenmeldung mit 1. Jänner 2019.
* @nicht-modelliert 10008147/p689/abs1a/satz1: Inkrafttreten mit 1. Jänner 2017 oder früher durch Verordnung; beides liegt zurück.
* @nicht-modelliert 10008147/p689/abs1a/satz2: Berichtspflicht des Hauptverbands über die Technik bis 2016 und die Verordnung dazu; abgelaufen.
* @nicht-modelliert 10008147/p689/abs1a/z1: Berichtspflicht des Hauptverbands über die Technik bis 2016 und die Verordnung dazu; abgelaufen.
* @nicht-modelliert 10008147/p689/abs1a/z2: Berichtspflicht des Hauptverbands über die Technik bis 2016 und die Verordnung dazu; abgelaufen.
* @nicht-modelliert 10008147/p689/abs1a/s1: Berichtspflicht des Hauptverbands über die Technik bis 2016 und die Verordnung dazu; abgelaufen.
* @nicht-modelliert 10008147/p689/abs2: Außerkrafttreten mit Ablauf 2018.
* @nicht-modelliert 10008147/p689/abs3/satz1: Evaluierung der Geringfügigkeitsgrenze bis Juni 2019.
* @nicht-modelliert 10008147/p689/abs3/satz2: Weisungsbindung bei der Evaluierung.
* @nicht-modelliert 10008147/p689/abs5: Einschränkung der Satzung zu § 361 Abs 3 auf das Notwendige mit Einführung der Meldung 2019: Auftrag an die Satzungen.
* @nicht-modelliert 10008147/p689/abs6: Technische Vorbereitung der Träger bis Ende 2017.
* @nicht-modelliert 10008147/p689/abs7: Testbetrieb im Jahr 2018.
* @nicht-modelliert 10008147/p689/abs9: Keine Säumniszuschläge für Meldeverstöße von Jänner 2019 bis März 2020: der Schonzeitraum ist abgelaufen und betrifft nur Verstöße aus ihm.
* @nicht-modelliert 10008147/p690/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p690/abs1/z1: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p690/abs1/z2: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p690/abs1/z3/satz1: Inkrafttreten an einen Verordnungszeitpunkt gebunden, frühestens 1. Jänner 2016.
* @nicht-modelliert 10008147/p690/abs1/z3/satz2: Fortsetzung der Aufzählung zur Verordnungsbindung (Beitragssatz-Fassungen).
* @nicht-modelliert 10008147/p690/abs2: Außerkrafttreten mit Ablauf 2015.
* @nicht-modelliert 10008147/p690/abs3/satz1: Außerkrafttreten von § 57a mit Ablauf 2015.
* @nicht-modelliert 10008147/p690/abs3/satz2: Früheres Lehrlingsbeitragsrecht nur für vor 2016 begonnene Lehrverhältnisse; diese sind nach den gesetzlichen Lehrzeiten beendet.
* @nicht-modelliert 10008147/p690/abs4: Abweichender Prozentsatz für die Versicherungsanstalt für Eisenbahnen und Bergbau nur 2016.
* @nicht-modelliert 10008147/p691/abs1: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p691/abs2: Außerkrafttreten mit Ablauf 2015.
* @nicht-modelliert 10008147/p692/abs1: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p692/abs2: Auftrag an die Länder zu Ausführungsbestimmungen innerhalb von sechs Monaten: Frist abgelaufen.
* @nicht-modelliert 10008147/p693/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p693/abs1/z1: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p693/abs1/z2: Rückwirkendes Inkrafttreten mit 1. November 2015.
* @nicht-modelliert 10008147/p693/abs2: Außerkrafttreten mit Ablauf 2015.
* @nicht-modelliert 10008147/p693/abs3: Früheres Recht für die am 31. Dezember 2015 laufenden Auslandsdienste nach § 12b ZDG; diese sind beendet.
* @nicht-modelliert 10008147/p693/abs4/satz1: Entfall von Bundesleistungen für das Jahr 2015.
* @nicht-modelliert 10008147/p693/abs4/satz2: Rückwirkung von § 132b Abs 6 auf Vorsorgeuntersuchungen 2015: abgerechnet.
* @nicht-modelliert 10008147/p694/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p694/abs1/z1: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p694/abs1/z2: Inkrafttreten von § 3 Abs 2 lit f mit 1. Jänner 2017; die Wahrung steht in Abs 3.
* @nicht-modelliert 10008147/p694/abs2/satz1: Einleitung der Liste der Außerkrafttretensdaten.
* @nicht-modelliert 10008147/p694/abs2/z1: Außerkrafttreten von § 67d mit Ablauf 2015.
* @nicht-modelliert 10008147/p694/abs2/z2: Außerkrafttreten von § 5 Abs 1 Z 9 mit Ablauf 2016; die Wahrung steht in Abs 3.
* @nicht-modelliert 10008147/p694/abs4: Früheres Recht für Immobilienfonds der Träger mit Veranlagung vor 2016: Vermögensanlage der Träger.
* @nicht-modelliert 10008147/p694/abs5: Anwendung von § 49 Abs 3 Z 26a auf frühere Sachverhalte, über die am 1. Jänner 2016 noch nicht rechtskräftig entschieden war: nur noch in damals offenen Verwaltungsverfahren von Belang.
* @nicht-modelliert 10008147/p696/abs1/satz1: Einleitung der Inkrafttretensregel.
* @nicht-modelliert 10008147/p696/abs1/z1: Inkrafttreten an die Feststellung zur EU-Beihilfe gebunden.
* @nicht-modelliert 10008147/p696/abs1/z2: Inkrafttreten mit 1. Februar 2016.
* @nicht-modelliert 10008147/p696/abs2: Weitergeltung von § 5 Abs 1 Z 3 lit a bei Austrittsvereinbarung bis 29. Februar 2016 mit Ende bis Ende 2016: abgelaufen.
* @nicht-modelliert 10008147/p696/abs3/satz1: Einleitung der Anrechnungsregeln für Beschäftigte der UniCredit Bank Austria.
* @nicht-modelliert 10008147/p696/abs3/z1: Anrechnung der KFA-Zeiten nur bei Beschäftigten der UniCredit Bank Austria und nur für die Verlängerung nach § 139 Abs 1 (Versicherung in den letzten zwölf Monaten): wirkt nur im ersten Jahr nach der Einbeziehung.
* @nicht-modelliert 10008147/p696/abs3/z2/satz1: Mutterschaft, die vor der Einbeziehung 2016 eingetreten ist.
* @nicht-modelliert 10008147/p696/abs3/z2/lita: Sachleistungen in diesen Altfällen von 2016.
* @nicht-modelliert 10008147/p696/abs3/z2/litb: Wochengeld in diesen Altfällen von 2016.
* @nicht-modelliert 10008147/p696/abs4/satz1: Gleichstellung vor 2016 abgeschlossener Betriebsvereinbarungen eines einzelnen Unternehmens mit § 29 ArbVG: Arbeitsverfassungsrecht, hier nicht gerechnet.
* @nicht-modelliert 10008147/p696/abs4/satz2: Dasselbe für künftige Betriebsvereinbarungen dieses Unternehmens.
* @nicht-modelliert 10008147/p696/abs5: Sonderfall eines Unternehmens: Bis zur Leistung des Überweisungsbetrags von 22,8 % sind die zugesagten Pensionsleistungen und Anwartschaften gleichwertig zu erbringen und zu erfüllen; das betrifft nur die dort Versorgungsberechtigten.
* @nicht-modelliert 10008147/p697/t1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p697/z1: Inkrafttreten mit 1. Juni 2016.
* @nicht-modelliert 10008147/p697/z2: Inkrafttreten einer Überschrift mit 1. Juli 2016.
* @nicht-modelliert 10008147/p697/z3: Rückwirkendes Inkrafttreten an die Feststellung zur EU-Beihilfe gebunden.
* @nicht-modelliert 10008147/p698/abs1: Inkrafttreten mit 1. März 2017 für Geburten nach dem 28. Februar 2017; bei heutigen Geburten ist die Bedingung immer erfüllt; für ältere rechnet § 227a Abs 6 `ASVG.Ersatzzeiten227.vermutungNachGeburt`.
* @nicht-modelliert 10008147/p698/abs2: Inkrafttreten für Versicherungsfälle nach dem 28. Februar 2017; bei heutigen Fällen erfüllt.
* @nicht-modelliert 10008147/p698/abs3: Außerkrafttreten mit Ablauf des 28. Februar 2017.
* @nicht-modelliert 10008147/p699/t1: Inkrafttreten mit 1. September 2016.
* @nicht-modelliert 10008147/p700/abs1: Inkrafttreten mit 1. Jänner 2017.
* @nicht-modelliert 10008147/p700/abs2: Befristete Geltung von §§ 53a Abs 3b und 58 Abs 2 für 2018 bis 2020: abgelaufen.
* @nicht-modelliert 10008147/p700/abs3: Außerkrafttreten mit Ablauf 2016.
* @nicht-modelliert 10008147/p700/abs4/satz1: Evaluierung bis März 2020.
* @nicht-modelliert 10008147/p700/abs4/satz2: Weisungsbindung bei der Evaluierung.
* @nicht-modelliert 10008147/p700/abs5: Erstmalige Anpassung des Richtsatzes für lange Versicherte mit 2018: seither im jährlich kundgemachten Wert enthalten.
* @nicht-modelliert 10008147/p700/abs6: Evaluierung bis 2021.
* @nicht-modelliert 10008147/p700a/abs1: Einmalzahlung von 100 € im Dezember 2016: ausgezahlt.
* @nicht-modelliert 10008147/p700a/abs2: Auszahlungstag 30. Dezember 2016.
* @nicht-modelliert 10008147/p700a/abs3/satz1: Nichtanrechnung der Einmalzahlung 2016 als Nettoeinkommen.
* @nicht-modelliert 10008147/p700a/abs3/satz2: Beitragsfreiheit der Einmalzahlung 2016.
* @nicht-modelliert 10008147/p700a/abs3/satz3: Steuerfreiheit und Unpfändbarkeit der Einmalzahlung 2016.
* @nicht-modelliert 10008147/p701/abs1: Inkrafttreten mit 1. Jänner 2017.
* @nicht-modelliert 10008147/p701/abs2/satz1: Befristung von Finanzierungsbestimmungen an die Geltung der Vereinbarung nach Art 15a B-VG: Zahlungen zwischen Trägern und Ländern, keine Rechte der Versicherten.
* @nicht-modelliert 10008147/p701/abs2/satz2: Verordnung, die den Außerkrafttretenstag feststellt.
* @nicht-modelliert 10008147/p702/t1: Inkrafttreten von § 679 Abs 2 mit 1. Jänner 2017.
* @nicht-modelliert 10008147/p703/t1: Inkrafttreten mit 1. Juli 2017.
* @nicht-modelliert 10008147/p704/t1: Rückwirkendes Inkrafttreten mit 1. Jänner 2017.
* @nicht-modelliert 10008147/p706/abs1: Inkrafttreten mit 1. Jänner 2019.
* @nicht-modelliert 10008147/p706/abs2: Außerkrafttreten mit Ablauf 2018.
* @nicht-modelliert 10008147/p707/abs1: Inkrafttreten mit 1. Juli 2017.
* @nicht-modelliert 10008147/p707/abs2: Auftrag zu einem Gesetzentwurf über Medikamentenmanagement bis Ende 2017.
* @nicht-modelliert 10008147/p708/t1: Inkrafttreten mit 1. Jänner 2018.
* @nicht-modelliert 10008147/p710/abs1: Inkrafttreten mit 1. Jänner 2018.
* @nicht-modelliert 10008147/p711/abs1/satz1: Gestaffelte Pensionsanpassung nur für das Kalenderjahr 2018; wirkt nur noch als Teil der heute bezogenen Pensionshöhe.
* @nicht-modelliert 10008147/p711/abs1/z1: Stufe der Anpassung 2018.
* @nicht-modelliert 10008147/p711/abs1/z2: Stufe der Anpassung 2018.
* @nicht-modelliert 10008147/p711/abs1/z3: Stufe der Anpassung 2018.
* @nicht-modelliert 10008147/p711/abs1/z4: Stufe der Anpassung 2018.
* @nicht-modelliert 10008147/p711/abs1/s1: Obergrenze der Anpassung 2018.
* @nicht-modelliert 10008147/p711/abs2/satz1: Begriff des Gesamtpensionseinkommens für die Anpassung 2018.
* @nicht-modelliert 10008147/p711/abs2/satz2: Ausnahmen davon für 2018.
* @nicht-modelliert 10008147/p711/abs2/satz3: Einbeziehung der Sonderpensionen für 2018.
* @nicht-modelliert 10008147/p711/abs3: Aufteilung des Erhöhungsbetrags 2018.
* @nicht-modelliert 10008147/p711/abs4: Faktor der Richtsätze für 2018.
* @nicht-modelliert 10008147/p711/abs5/satz1: Mitteilungspflicht der Rechtsträger für 2018.
* @nicht-modelliert 10008147/p711/abs5/satz2: Rückmeldung des Pensionsversicherungsträgers für 2018.
* @nicht-modelliert 10008147/p711/abs6: Verfassungsbestimmung zur Obergrenze der Anpassung 2018 von Sonderpensionen.
* @nicht-modelliert 10008147/p712/abs1: Inkrafttreten mit 1. Juli 2018.
* @nicht-modelliert 10008147/p712/abs2: Außerkrafttreten mit Ablauf des 30. Juni 2018.
* @nicht-modelliert 10008147/p712/abs3: Anwendungsbeginn des § 53b Abs 2a: nur für Ereignisse nach dem 30. Juni 2018; entscheidet heute nur noch für frühere.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 677 Abs 2, 689 Abs 4 und 8, 694 Abs 3, 710 Abs 2 ASVG (Bestandsschutz) | `asvg_bestandsschutz694`, `asvg_unstaendige_bleiben`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Bestandsschutz694

open AustrianLawLean.Grundlagen (Datum)

/-- Welche Rechtslage gilt für das Dienstverhältnis nach § 694 Abs 3? -/
inductive Lage where
  | bisherige
  | neue
  deriving DecidableEq, Repr

/-- § 694 Abs 3: `warAlt`: am 31. Dezember 2016 nach § 3 Abs 2 lit f oder § 5 Abs 1 Z 9 pflichtversichert oder befreit;
    `neueWuerdeBeenden`: die neue Fassung würde diese Versicherung oder Befreiung beenden; `erklaerung`: Tag der Erklärung, die neue
    Lage zu wollen. `none` vor dem 1. Jänner 2017.
    @key 10008147/p694/abs3 -/
def lage694 (warAlt neueWuerdeBeenden dienstverhaeltnisBesteht : Bool) (erklaerung : Option Datum) (tag : Datum) : Option Lage :=
  if tag.lt ⟨2017, 1, 1⟩ then none
  else if !(warAlt && neueWuerdeBeenden && dienstverhaeltnisBesteht) then some .neue
  else match erklaerung with
    | some e => some (if e.le ⟨2017, 3, 31⟩ then .neue else .bisherige)
    | none => some .bisherige

theorem asvg_bestandsschutz694 :
    lage694 true true true none ⟨2026, 1, 1⟩ = some .bisherige ∧
    lage694 true true false none ⟨2026, 1, 1⟩ = some .neue ∧
    lage694 false true true none ⟨2026, 1, 1⟩ = some .neue ∧
    lage694 true false true none ⟨2026, 1, 1⟩ = some .neue ∧
    lage694 true true true (some ⟨2017, 3, 31⟩) ⟨2017, 1, 1⟩ = some .neue ∧
    lage694 true true true (some ⟨2017, 4, 1⟩) ⟨2026, 1, 1⟩ = some .bisherige ∧
    lage694 true true true none ⟨2016, 12, 31⟩ = none := by decide

/-- § 689 Abs 4: Bleibt jemand, der am 31. Dezember 2017 nach den §§ 461 bis 471 pflichtversichert war, nach diesen Bestimmungen
    versichert?
    @key 10008147/p689/abs4 -/
def unstaendigBleibt (versichertEnde2017 taetigkeitAusgeuebt sachverhaltUnveraendert : Bool) : Bool :=
  versichertEnde2017 && taetigkeitAusgeuebt && sachverhaltUnveraendert

theorem asvg_unstaendige_bleiben :
    unstaendigBleibt true true true = true ∧ unstaendigBleibt false true true = false ∧
    unstaendigBleibt true false true = false ∧ unstaendigBleibt true true false = false := by decide

/-- § 689 Abs 8: Gelten die Meldebestimmungen (§§ 33, 34, 41, 56, 58, 113) in der Fassung bis 2018? `beitragszeitraum`: erster Tag des
    Beitragszeitraums, den die Meldepflicht betrifft.
    @key 10008147/p689/abs8 -/
def altesMelderecht (beitragszeitraum : Datum) : Bool := beitragszeitraum.lt ⟨2019, 1, 1⟩

theorem asvg_altes_melderecht :
    altesMelderecht ⟨2018, 12, 31⟩ = true ∧ altesMelderecht ⟨2019, 1, 1⟩ = false := by decide

/-- § 677 Abs 2: Ist § 48 (Mindestbeitragsgrundlage) in der Fassung von 2013 (Fachkräfte der Entwicklungshilfe) schon wegen des
    Vertragsdatums ausgeschlossen? Er ist nur anzuwenden, wenn der Einsatzvertrag nach dem 31. Dezember 2013 abgeschlossen wird; ob er
    dann anzuwenden ist, hängt von seinen eigenen Voraussetzungen ab.
    @key 10008147/p677/abs2 -/
def mindestgrundlage2013Ausgeschlossen (einsatzvertrag : Datum) : Bool := einsatzvertrag.le ⟨2013, 12, 31⟩

theorem asvg_einsatzvertrag_stichtag :
    mindestgrundlage2013Ausgeschlossen ⟨2013, 12, 31⟩ = true ∧ mindestgrundlage2013Ausgeschlossen ⟨2014, 1, 1⟩ = false := by decide

/-- § 710 Abs 2: Gilt für eine Option auf Beteiligungen am Unternehmen des Dienstgebers noch § 49 Abs 3 Z 18 lit d in der Fassung bis
    2017?
    @key 10008147/p710/abs2 -/
def optionAltrecht (uebertragbar vorteilEinkommensteuerfrei : Bool) : Bool := !uebertragbar && vorteilEinkommensteuerfrei

theorem asvg_optionen_altrecht :
    optionAltrecht false true = true ∧ optionAltrecht true true = false ∧ optionAltrecht false false = false := by decide

end AustrianLawLean.ASVG.Bestandsschutz694
