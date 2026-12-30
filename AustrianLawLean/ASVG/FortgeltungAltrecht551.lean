import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fortgeltendes altes Recht in den Schlussbestimmungen (§§ 547 bis 593 ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 547 (`NOR12115963`),
§ 548 (`NOR12115964`), § 549 (`NOR12115965`), § 550 (`NOR12115966`), § 551 (`NOR40027974`), § 552 (`NOR12115968`), § 553
(`NOR40043272`), § 554 (`NOR12115970`), § 555 (`NOR12115971`), § 557 (`NOR12115972`), § 558 (`NOR12115973`), § 559
(`NOR12115974`), § 560 (`NOR12115975`), § 560a (`NOR12115976`), § 561 (`NOR12094180`), § 562 (`NOR12115977`), § 563
(`NOR40023776`), § 564 (`NOR12115980`), § 565 (`NOR12115981`), § 566 (`NOR12115982`), § 567 (`NOR40034327`), § 568
(`NOR12115985`), § 569 (`NOR12115987`), § 570 (`NOR12115988`), § 571 (`NOR12115989`), § 572 (`NOR40122508`), § 573
(`NOR12115992`), § 574 (`NOR12115993`), § 575 (`NOR40146961`), § 576 (`NOR12116981`), § 577 (`NOR12117012`), § 578
(`NOR12117013`), § 579 (`NOR12116959`), § 580 (`NOR40049915`), § 581 (`NOR40027976`), § 582 (`NOR40024580`), § 583
(`NOR40003884`), § 584 (`NOR40003910`), § 585 (`NOR40110559`), § 585a (`NOR40018104`), § 585b (`NOR40023780`), § 586
(`NOR40011866`), § 587 (`NOR40016425`), § 588 (`NOR40043275`), § 590 (`NOR40061181`), § 591 (`NOR40016752`), § 593
(`NOR40137771`).

Die Schlussbestimmungen von 1991 bis 2001 sind fast ganz Inkrafttretensdaten und Einmalregeln. Hier sind die Sätze gerechnet, nach
denen für lebende Versicherte oder Bezieher noch altes Recht gilt oder eine Pflichtversicherung fortdauert; alle anderen stehen unter
‚Nicht modelliert‘.

Zitate:
* **§ 551 Abs 10 ASVG:** „Ein Antrag auf eine vorzeitige Alterspension gemäß § 253c, § 253d, § 276c oder § 276d ist in diesem Fall unzulässig.“
* **§ 551 Abs 11 ASVG:** „und zwar so, dass der Kinderzuschuss ab 1. Jänner 2002 mindestens 29,07 € beträgt.“
* **§ 572 Abs 4 ASVG:** „und zwar so lange, als die selbständige Erwerbstätigkeit, die diese Pflichtversicherung begründet hat, ausgeübt wird und keine Änderung des maßgeblichen Sachverhaltes eintritt.“
* **§ 575 Abs 3 ASVG:** „als die Tätigkeit als geschäftsführender Gesellschafter, die die Pflichtversicherung nach dem GSVG begründet hat, weiter ausgeübt wird und keine Änderung des maßgeblichen Sachverhaltes eintritt.“
* **§ 581 Abs 5 ASVG:** „Der Steigerungsbetrag nach Z 4 ist nach oben hin mit 80% der zur Anwendung kommenden Bemessungsgrundlage begrenzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz), Norm § 551: 9 Rechtssätze, gelesen; § 563: 3 (zu § 563 Abs 3, 20 und § 100), gelesen; § 572, § 575: keine.
VwGH und VfGH nicht abgefragt.

* OGH RS0089482 (`ECLI:AT:OGH0002:1995:RS0089482`): ‚Geminderte Arbeitsfähigkeit‘ in § 551 Abs 10 umfasst auch die dauernde Erwerbsunfähigkeit nach GSVG und BSVG.
* OGH RS0089950 (`ECLI:AT:OGH0002:1995:RS0089950`): »Bei Pensionen aus dem Versicherungsfall der geminderten Arbeitsfähigkeit, deren Stichtag vor dem 1. Juli 1993 liegt, ist bei Frauen, bei Vollendung des 60. Lebensjahres § 253 ASVG in der am 30. Juni 1993 geltenden Fassung weiterhin anzuwenden.«
* OGH RS0089947 (`ECLI:AT:OGH0002:1995:RS0089947`): Kindererziehungszeiten der neuen Fassung werden dabei nicht angerechnet (nicht gerechnet).

## Befunde

* **Eine vor dem 1. Juli 1993 zuerkannte Invaliditätspension hält das alte Recht fest (`asvg_551_10_altes_recht`):** Wer später die
  Alterspension beantragt, wird nach dem am 30. Juni 1993 geltenden Recht beurteilt, sofern die Invaliditätspension nicht entzogen wurde
  (§ 551 Abs 10).

## Spannungen

**Offene Frage Witwenpension Oktober bis Dezember 2000.** § 575 Abs 15 hält § 264 Abs 1 alt für Stichtage vor 2001, § 588 Abs 10
wendet § 264 idF BGBl. I Nr. 92/2000 auf Stichtage ab Oktober 2000 an; für diese drei Monate ist die Fassung im Modell offen.

## Annahmen

(1) Beträge in Cent, Hundertsätze in Tausendstel Prozent (80 % = 80 000). (2) Bei § 581 Abs 5 ist der Steigerungsbetrag der
weggefallenen Leistung schon nach § 108h Abs 4 angepasst; die Bemessungsgrundlage nach § 238 ist Eingabe; das Ergebnis ist ein
exakter Bruch, das Gesetz sagt nichts zur Rundung. Die Darstellung des Bruchs (Zähler, Nenner) ist nicht gekürzt. (3) Rechtskraft (‚besteht oder bestanden hat‘) und Entziehung sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10008147/p548/abs1: Inkrafttreten 1. September 1992.
* @nicht-modelliert 10008147/p548/abs2: Fortdauer eines am 31. August 1992 bestehenden Krankenversicherungsanspruchs von Angehörigen, die 1992 die Angehörigeneigenschaft verloren: nur solange die damaligen Voraussetzungen ununterbrochen fortbestehen; nach 34 Jahren ohne praktische Fälle.
* @nicht-modelliert 10008147/p548/abs3: § 252 Abs 2 Z 1 idF 1992 für Kinder mit 18. Geburtstag ab 1988: jedes heute 18-jährige Kind erfüllt das.
* @nicht-modelliert 10008147/p548/abs4: Beitragsgrundlage der Selbstversicherung längstens bis 30. September 1992.
* @nicht-modelliert 10008147/p548/abs5: Alte Kindeseigenschaft für Studierende mit 18. Geburtstag vor September 1992: diese Kinder sind über fünfzig, die Studentenkindschaft endet mit 27.
* @nicht-modelliert 10008147/p549: Inkrafttreten 1. Jänner 1993.
* @nicht-modelliert 10008147/p550: Inkrafttreten 1. Jänner 1993 (§ 293 Abs 1 und 2).
* @nicht-modelliert 10008147/p551/abs1: Inkrafttreten der 51. Novelle; keine Anwendungsregel in der Liste.
* @nicht-modelliert 10008147/p551/abs2: Außerkrafttreten mit der Krankenanstaltenvereinbarung 1991 bis 1994.
* @nicht-modelliert 10008147/p551/abs4/satz2: Verweist auf Art II Abs 4 und 5 der 36. Novelle, deren Text nicht im Korpus ist.
* @nicht-modelliert 10008147/p551/abs5: Beiträge für Weiter- und Selbstversicherungszeiten bis 30. Juni 1999: abgelaufen.
* @nicht-modelliert 10008147/p551/abs6: Neues Leistungsrecht nur für Stichtage nach dem 30. Juni 1993: jeder heutige Stichtag erfüllt das.
* @nicht-modelliert 10008147/p551/abs7: Neubemessung von Amts wegen für Stichtage im ersten Halbjahr 1993: vollzogen.
* @nicht-modelliert 10008147/p551/abs8: Günstigkeitsrecht für Stichtage 1995 und 1996: abgelaufen.
* @nicht-modelliert 10008147/p551/abs9: Zerlegung in Pension und Ergänzungsbetrag zu Abs 8: nur für die 1995/1996 zuerkannten Pensionen, seither nur Anpassung nach § 108h.
* @nicht-modelliert 10008147/p551/abs12: § 262 nur für Leistungen nach dem 30. Juni 1993: jede neue Leistung.
* @nicht-modelliert 10008147/p551/abs13: Sinngemäße Anwendung von Abs 8 bei Sonderunterstützung: nur für Stichtage 1995 und 1996.
* @nicht-modelliert 10008147/p551/abs14: § 264 für Stichtage nach dem 30. Juni 1993, seither durch §§ 575 Abs 15 und 588 Abs 10 und spätere Fassungen überholt.
* @nicht-modelliert 10008147/p551/abs19: Verwaltungsaufwand der Pensionsversicherungsträger im Geschäftsjahr 1993.
* @nicht-modelliert 10008147/p552: Inkrafttreten 1. August 1993.
* @nicht-modelliert 10008147/p553/abs1: Inkrafttreten der 52. Novelle.
* @nicht-modelliert 10008147/p553/abs2: Amtsdauer und Entsendung der Verwaltungskörper 1993/1994: Trägerorganisation, erledigt.
* @nicht-modelliert 10008147/p553/abs3: Auftrag an den Hauptverband, die Richtlinien in angemessener Zeit zu erlassen: Trägerorganisation.
* @nicht-modelliert 10008147/p553/abs4: Pensionsanwartschaften der Funktionäre vor 1994: Trägerorganisation, Ansprüche aus dem Amt.
* @nicht-modelliert 10008147/p553/abs5: Gewahrte Anwartschaften derselben Funktionäre: Trägerorganisation.
* @nicht-modelliert 10008147/p553/abs6: Anwartschaften der Stellvertreter in Landesstellenausschüssen: Trägerorganisation.
* @nicht-modelliert 10008147/p553/abs7: Entschädigungen ausgeschiedener Funktionäre: Trägerorganisation.
* @nicht-modelliert 10008147/p553/abs7a: Pensionssicherungsbeitrag von 3,3 % und 8 % der Funktionsgebühr für Funktionärspensionen vor 1994: nur ein abgeschlossener Kreis ehemaliger Funktionäre der Träger.
* @nicht-modelliert 10008147/p553/abs8: Kollektivvertragsfähigkeit der Träger und der Eisenbahnversicherung: Organisation.
* @nicht-modelliert 10008147/p553/abs9: Bundesbeitrag zu vor 1994 genehmigten Bauvorhaben der Träger.
* @nicht-modelliert 10008147/p553/abs10: Letzter Bundesbeitrag zu Umbauten vor 1993.
* @nicht-modelliert 10008147/p554: Inkrafttreten 1. Juli 1994.
* @nicht-modelliert 10008147/p555: Inkrafttreten 1. Juli 1994 und 1. Jänner 1995.
* @nicht-modelliert 10008147/p557: Inkrafttreten 1. Jänner 1995.
* @nicht-modelliert 10008147/p558/abs1: Inkrafttreten und Aufhebung 1. Jänner 1995.
* @nicht-modelliert 10008147/p558/abs2: § 264 für Todesfälle mit Stichtag nach 1994, seither durch §§ 575 Abs 15 und 588 Abs 10 und spätere Fassungen überholt; die Witwerpensionen nach der 36. Novelle sind seit Jahrzehnten bemessen.
* @nicht-modelliert 10008147/p559/abs1: Inkrafttreten 1995/1996.
* @nicht-modelliert 10008147/p559/abs2: Nur für Versicherungsfälle der vorzeitigen Alterspensionen nach dem 30. Juni 1995; diese Pensionsarten sind ausgelaufen.
* @nicht-modelliert 10008147/p559/abs3: Alte Fassung der §§ 253b und 276b für das Kalenderjahr 1995.
* @nicht-modelliert 10008147/p560: Inkrafttreten 1. Jänner 1996.
* @nicht-modelliert 10008147/p560a: Inkrafttreten 1. Jänner 1996.
* @nicht-modelliert 10008147/p561: Zuwendungen an Krankenversicherungsträger für 1996: Trägerrecht, erledigt.
* @nicht-modelliert 10008147/p562: Inkrafttreten 1. April 1996.
* @nicht-modelliert 10008147/p563/abs1: Inkrafttreten des Strukturanpassungsgesetzes 1996.
* @nicht-modelliert 10008147/p563/abs1a: Befristetes Außerkrafttreten des § 447g Abs 8 Ende 1997: Trägerrecht.
* @nicht-modelliert 10008147/p563/abs3: Vorschusszahlung zum Jahreswechsel 1996/1997 an damalige Bezieher: geleistet.
* @nicht-modelliert 10008147/p563/abs4: Dasselbe für Hinterbliebene dieser Bezieher: Ausnahme vom Beginn der Hinterbliebenenpension nach den Todesfällen dieser Bezieher; heute nur noch, wenn ein Bezieher von damals stirbt. Der Verweis auf die Vorschusszahlung ist nicht gerechnet.
* @nicht-modelliert 10008147/p563/abs5: §§ 154a, 155, 302 und 307d idF 1996 bei Unterbringungen ab Juli 1996: jede heutige Unterbringung.
* @nicht-modelliert 10008147/p563/abs6: Nachkauf von Ersatzzeiten nach damaliger Beitragsgrundlage für Anträge bis Ende 1996: Frist und Zahlungsfristen abgelaufen.
* @nicht-modelliert 10008147/p563/abs7: Nachkauf für Anträge vor Juli 1996: erledigt.
* @nicht-modelliert 10008147/p563/abs9: Verordnungen nach § 227 Abs 3 ab Kundmachung 1996: erledigt.
* @nicht-modelliert 10008147/p563/abs9a: Wartezeit der §§ 236, 253a, 253b, 253d, 276a, 276b und 276d für von der Pflichtversicherung Befreite; die vorzeitigen Pensionen sind abgeschafft.
* @nicht-modelliert 10008147/p563/abs10: Monatsstaffel für die vorzeitige Alterspension bei langer Versicherungsdauer (§§ 253b, 276b), abgeschafft.
* @nicht-modelliert 10008147/p563/abs12: Anpassungsfaktor 1,000 für 1997: in den seitherigen Anpassungen enthalten.
* @nicht-modelliert 10008147/p563/abs13: Zusätzliche Ausgleichszulage Jänner und Juli 1997: einmalig.
* @nicht-modelliert 10008147/p563/abs14: Betrag dieser Einmalzahlung.
* @nicht-modelliert 10008147/p563/abs15: Kürzung dieser Einmalzahlung.
* @nicht-modelliert 10008147/p563/abs16: Nichtanrechnung dieser Einmalzahlung und der Vorschüsse beim Nettoeinkommen: einmalig.
* @nicht-modelliert 10008147/p563/abs18: Aufwand und § 299 zu dieser Einmalzahlung.
* @nicht-modelliert 10008147/p563/abs19: Pensionsberechnung nach dem Recht vom 31. August 1996 für Männer bis Jahrgang 1936 und Frauen bis 1941: diese Pensionen sind bemessen.
* @nicht-modelliert 10008147/p563/abs20: Bemessungszeitraum für Stichtage September bis Dezember 1996: abgelaufen.
* @nicht-modelliert 10008147/p563/abs22: Arbeitslosengeldbezug vor 1996 für die vorzeitige Alterspension nach § 253d, abgeschafft.
* @nicht-modelliert 10008147/p565: Inkrafttreten 1. Juli 1996.
* @nicht-modelliert 10008147/p566/abs1: Inkrafttreten 1996/1997.
* @nicht-modelliert 10008147/p566/abs2: Fortdauer im Kundmachungsmonat 1996 gemeldeter Pflichtversicherungen: erledigt.
* @nicht-modelliert 10008147/p567/abs1: Inkrafttreten 1996/1997.
* @nicht-modelliert 10008147/p567/abs2: Inkrafttreten mit 1. Jänner 1997.
* @nicht-modelliert 10008147/p567/abs4: Ausführungsgesetze der Länder zur Krankenanstaltenfinanzierung 1997.
* @nicht-modelliert 10008147/p567/abs5: Fortgeltung der Verträge mit landesfondsfinanzierten Krankenanstalten ab 1997: Vertragsrecht der Träger.
* @nicht-modelliert 10008147/p567/abs6: Ausgaben für Verpflegskosten 1997: Trägerrecht.
* @nicht-modelliert 10008147/p567/abs7: § 332 in alter Fassung für Anstaltspflege vor 1997: Verjährung der Ersatzansprüche längst eingetreten.
* @nicht-modelliert 10008147/p567/abs8: Aufbringung der Krankenanstaltenmittel 1998 bis 2000 durch die Träger.
* @nicht-modelliert 10008147/p567/abs9: § 63b gilt nicht für Zusatzbeiträge 1997 bis 2000.
* @nicht-modelliert 10008147/p568/abs1: Inkrafttreten 1. Juli 1997.
* @nicht-modelliert 10008147/p568/abs2: Außerkrafttreten mit 30. Juni 1997.
* @nicht-modelliert 10008147/p569: Inkrafttreten 1. August 1997 und Vorrang landesgesetzlicher Bezügebegrenzungen für die betroffenen §§ 70, 225, 230, 243 und 420; die Landesregelungen sind nicht im Korpus.
* @nicht-modelliert 10008147/p570: Inkrafttreten 1997.
* @nicht-modelliert 10008147/p571: Inkrafttreten und Außerkrafttreten mit 30. Juni 1997.
* @nicht-modelliert 10008147/p572/abs1: Inkrafttreten der Teile zwischen 1997 und 2005.
* @nicht-modelliert 10008147/p572/abs2: Außerkrafttreten einzelner Bestimmungen.
* @nicht-modelliert 10008147/p572/abs3: Aufhebung des § 360 Abs 4.
* @nicht-modelliert 10008147/p572/abs4a: Kunstschaffende nach § 4 Abs 4 erst ab 2001: erledigt.
* @nicht-modelliert 10008147/p572/abs4b: Richtlinienauftrag an den Hauptverband bis Jänner 1998.
* @nicht-modelliert 10008147/p572/abs5: Verordnungen nach § 49 Abs 7 ab Kundmachung 1997: erledigt.
* @nicht-modelliert 10008147/p572/abs6: Prozentsatz 202 statt 203 im Jahr 1998.
* @nicht-modelliert 10008147/p572/abs7/satz1: Einleitung zu Z 1 und Z 2; Z 2 siehe NachantraegeAltfaelle547.
* @nicht-modelliert 10008147/p572/abs7/z1: § 77 Abs 6 für Anträge auf Weiterversicherung ab 1998: jeder heutige Antrag.
* @nicht-modelliert 10008147/p572/abs9/satz3: Anmerkung zu den 2003 aufgehobenen Abs 10 und 10a.
* @nicht-modelliert 10008147/p572/abs11: Begrenzung des Anrechnungsbetrags der Teilpension mit 10 bis 40 % in den Kalenderjahren 2001 bis 2004: abgelaufen.
* @nicht-modelliert 10008147/p572/abs12: Rückwirkende Neubemessung wegen Kindererziehungsmonaten bei Pensionen 1996 bis 1999: von Amts wegen vollzogen.
* @nicht-modelliert 10008147/p572/abs13: Erhöhung der Prozentsätze bei derselben Neubemessung: vollzogen.
* @nicht-modelliert 10008147/p572/abs14: Gleitpensionen mit Stichtag vor 1998: seit Jahrzehnten in Alterspensionen übergegangen.
* @nicht-modelliert 10008147/p572/abs15: Anpassungsfaktor 1998.
* @nicht-modelliert 10008147/p572/abs16: Zusätzliche Ausgleichszulage Jänner und Juli 1998: einmalig.
* @nicht-modelliert 10008147/p572/abs17: Betrag dieser Einmalzahlung.
* @nicht-modelliert 10008147/p572/abs18: Kürzung dieser Einmalzahlung.
* @nicht-modelliert 10008147/p572/abs19: Nichtanrechnung beim Nettoeinkommen 1998.
* @nicht-modelliert 10008147/p572/abs20: Aufwand und § 299 zu dieser Einmalzahlung.
* @nicht-modelliert 10008147/p573: Inkrafttreten 1997/1998.
* @nicht-modelliert 10008147/p574: Inkrafttreten 1. Jänner 1998.
* @nicht-modelliert 10008147/p575/abs1: Inkrafttreten der 55. Novelle; keine Anwendungsregel in der Liste.
* @nicht-modelliert 10008147/p575/abs2: Außerkrafttreten 1998 und 1999.
* @nicht-modelliert 10008147/p575/abs4: Inkrafttreten zweier Bestimmungen erst mit einer Verordnung über die Gleichwertigkeit des Landesdienstrechts; ob sie ergangen ist, wurde nicht geprüft.
* @nicht-modelliert 10008147/p575/abs5: Zuordnung alter Eisenbahnzeiten für die Leistungszugehörigkeit nach §§ 245 und 246; diese Zugehörigkeit ist nicht modelliert.
* @nicht-modelliert 10008147/p575/abs6: Erklärung zur Zusatzversicherung bis Ende 1998: Frist abgelaufen.
* @nicht-modelliert 10008147/p575/abs8: §§ 70 Abs 2 und 70a Abs 3 erstmals für 1998.
* @nicht-modelliert 10008147/p575/abs9: § 70a Abs 1 alt für 1997 bis 1999.
* @nicht-modelliert 10008147/p575/abs10: Keine Anwendung des § 90 auf Alterspensionen vor Juli 1993 und Erstattung ruhender Beträge mit Antrag bis Ende 1998: Antragsfrist abgelaufen, betroffene Pensionen mehr als dreißig Jahre alt.
* @nicht-modelliert 10008147/p575/abs12: Nur für Stichtage nach 1999: jeder heutige Stichtag.
* @nicht-modelliert 10008147/p575/abs13: Ausnahme für Anträge bis Ende 1999.
* @nicht-modelliert 10008147/p575/abs14: Gleitpensionen mit Stichtag 1998 bei Antrag bis Ende 1998: abgelaufen.
* @nicht-modelliert 10008147/p575/abs17: Kostenbeitrag bis Ende 1999.
* @nicht-modelliert 10008147/p576: Inkrafttreten 1. Jänner 1999 (§ 476).
* @nicht-modelliert 10008147/p577: Zusätzliche Ausgleichszulage Jänner 1999: einmalig.
* @nicht-modelliert 10008147/p578: Besondere Pensionszulage Juni 1999: einmalig.
* @nicht-modelliert 10008147/p579: Inkrafttreten 1. Jänner 1999.
* @nicht-modelliert 10008147/p580: Inkrafttreten und Krankenversicherungsträger beim Betriebsübergang der Wiener Linien: Trägerzuordnung einer bestimmten Belegschaft.
* @nicht-modelliert 10008147/p581/abs1: Inkrafttreten 1999 bis 2005.
* @nicht-modelliert 10008147/p581/abs1a/satz1: Fortdauer der Versicherung selbständiger Künstler bis Ende 2000: abgelaufen.
* @nicht-modelliert 10008147/p581/abs2a: Besonderer Steigerungsbetrag aus Zuschussleistungen des Pensionsinstituts für Verkehr zum 31. Dezember 1999 an damals Anspruchsberechtigte: einmalig durch Bescheid festgestellt, seither nur angepasst.
* @nicht-modelliert 10008147/p581/abs3: Neubemessung mit Antrag bis Ende 1999: abgelaufen.
* @nicht-modelliert 10008147/p581/abs4: Übergangsprozentsätze 1999 bis 2013: abgelaufen.
* @nicht-modelliert 10008147/p582: Inkrafttreten und alte Fassung des § 110 für damals anhängige Gerichtsverfahren.
* @nicht-modelliert 10008147/p583: Inkrafttreten 1. Jänner 2000.
* @nicht-modelliert 10008147/p584/abs1: Inkrafttreten 1. Jänner 2000.
* @nicht-modelliert 10008147/p584/abs2: § 108 Abs 5 vorletzter Satz 1999 nicht anzuwenden.
* @nicht-modelliert 10008147/p584/abs3: Gestaffelte Pensionserhöhung für 2000: in den seitherigen Anpassungen enthalten.
* @nicht-modelliert 10008147/p584/abs4: Gesamtpensionseinkommen zu dieser Erhöhung 2000.
* @nicht-modelliert 10008147/p584/abs5: Aufteilung dieser Erhöhung.
* @nicht-modelliert 10008147/p585: Inkrafttreten 1. Jänner 2000.
* @nicht-modelliert 10008147/p585a: Inkrafttreten 1. Juni 2000.
* @nicht-modelliert 10008147/p585b: Inkrafttreten 1. Juli 2000.
* @nicht-modelliert 10008147/p586: Inkrafttreten 1. Jänner 2001.
* @nicht-modelliert 10008147/p587/abs1: Inkrafttreten 1. Juli 2000.
* @nicht-modelliert 10008147/p587/abs2: Außerkrafttreten mit 30. Juni 2000.
* @nicht-modelliert 10008147/p587/abs3: Alte Fassung für vorzeitige Alterspensionen wegen geminderter Arbeitsfähigkeit mit Stichtag vor Juli 2000; diese sind längst in Alterspensionen übergegangen.
* @nicht-modelliert 10008147/p587/abs4: Anträge zwischen 23. Mai und 2. Juni 2000 als Invaliditätsanträge: erledigt.
* @nicht-modelliert 10008147/p587/abs5: § 255 Abs 4 nur bei Stichtag nach Juni 2000: jeder heutige Stichtag; die Regel selbst ist ersetzt.
* @nicht-modelliert 10008147/p587/abs6: Neubestellung der Versicherungsvertreter 2000.
* @nicht-modelliert 10008147/p587/abs7: Amtsdauer der Verwaltungskörper bis 2005.
* @nicht-modelliert 10008147/p587/abs8: Neubestellung im Beirat des Hauptverbands 2000.
* @nicht-modelliert 10008147/p588/abs1: Inkrafttreten 2000 bis 2003.
* @nicht-modelliert 10008147/p588/abs2: Außerkrafttreten mit 30. September 2000.
* @nicht-modelliert 10008147/p588/abs3: § 108d erstmals für den Anpassungsrichtwert 2001.
* @nicht-modelliert 10008147/p588/abs4: Anpassungsfaktoren 2001 bis 2003.
* @nicht-modelliert 10008147/p588/abs6: Anhebung der Anfallsalter vorzeitiger Pensionen für Stichtage 2000 bis 2002; diese Pensionsarten sind ausgelaufen.
* @nicht-modelliert 10008147/p588/abs7a: Unterstützungen aus dem Unterstützungsfonds 2001 bis 2003, Ermessen.
* @nicht-modelliert 10008147/p588/abs8: Kürzung der Pensionsabschläge für Stichtage ab Oktober 2000 mit Sonderstaffel bis 2002: abgelaufen.
* @nicht-modelliert 10008147/p588/abs9: Mindestsätze der Invaliditätspension bei Stichtagen 2001 bis 2004: abgelaufen.
* @nicht-modelliert 10008147/p588/abs11: Mindestsätze der Knappschaftsvollpension bei Stichtagen 2001 bis 2004: abgelaufen.
* @nicht-modelliert 10008147/p588/abs12: Fristen für den Hauptverband und die Satzungen 2000/2001.
* @nicht-modelliert 10008147/p588/abs14: Verwaltungskostenbremse der Träger 2001 bis 2003.
* @nicht-modelliert 10008147/p588/abs15: § 253b alt für gelöste Arbeitsverhältnisse bis Stichtag Februar 2001: abgelaufen.
* @nicht-modelliert 10008147/p590: Inkrafttreten, Behandlungsbeitrag-Ambulanz ab März 2001 und Verpflegskosten 2001: abgelaufen.
* @nicht-modelliert 10008147/p591: Zusätzliche Ausgleichszulage Februar 2001: einmalig.
* @nicht-modelliert 10008147/p593/abs1: Inkrafttreten der 58. Novelle.
* @nicht-modelliert 10008147/p593/abs2: Außerkrafttreten 2000 und 2001.
* @nicht-modelliert 10008147/p593/abs3: Außerkrafttreten alter Verlautbarungen der Zeitschrift ‚Soziale Sicherheit‘ Ende 2005 samt Weitergeltung für ältere Sachverhalte; die Verlautbarungen sind nicht im Korpus.
* @nicht-modelliert 10008147/p593/abs4: § 447b erstmals für 2000.
* @nicht-modelliert 10008147/p593/abs5: Keine Zuführung zur Rücklage 2001.
* @nicht-modelliert 10008147/p593/abs6: Konstituierung des Verwaltungsrats bis September 2001.
* @nicht-modelliert 10008147/p593/abs8: Geschäftsführung bis zur Konstituierung 2001.

Mutationsprüfung: alle Überlebenden sind durch Beispiele an den Grenzen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 547 bis 593 ASVG (fortgeltendes altes Recht), OGH RS0089482, RS0089950 | `asvg_551_10_altes_recht`, `asvg_581_5_beispiele`, `asvg_572_4_beispiele`, `asvg_563_8_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.FortgeltungAltrecht551

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 551 Abs 10: Alterspension nach einer alten Pension -/

/-- Die beantragte Pension. -/
inductive NeuerAntrag where
  /-- §§ 253a, 253b, 276a, 276b. -/
  | vorzeitigArbeitslosOderLang
  /-- §§ 253c, 253d, 276c, 276d. -/
  | vorzeitigGleitOderMinderung
  /-- §§ 253, 276. -/
  | alterspension
  deriving DecidableEq, Repr

/-- Die früher zuerkannte Pension. -/
inductive Vorpension where
  /-- Geminderte Arbeitsfähigkeit oder dauernde Erwerbsunfähigkeit (ASVG, GSVG, BSVG; OGH RS0089482). -/
  | minderung
  /-- Vorzeitige Alterspension bei Arbeitslosigkeit oder langer Versicherungsdauer. -/
  | vorzeitig
  deriving DecidableEq, Repr

/-- Was § 551 Abs 10 sagt. -/
inductive Folge where
  /-- Das am 30. Juni 1993 geltende Recht gilt weiter. -/
  | altesRecht
  /-- Der Antrag ist unzulässig. -/
  | unzulaessig
  /-- § 551 Abs 10 erfasst den Antrag nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 551 Abs 10 Sätze 1 bis 3: Voraussetzung ist der rechtskräftig zuerkannte Anspruch auf die Vorpension (besteht oder bestanden hat) mit
    Stichtag vor dem 1. Juli 1993. ‚Nicht entzogen‘ verlangt nur Satz 1 (geminderte Arbeitsfähigkeit), nicht Satz 3 (vorzeitige Pension).
    @key 10008147/p551/abs10/satz1
    @key 10008147/p551/abs10/satz2
    @key 10008147/p551/abs10/satz3 -/
def abs10 (antrag : NeuerAntrag) (vor : Vorpension) (stichtagVor : Datum) (rechtskraeftig entzogen : Bool) : Folge :=
  if !(rechtskraeftig && Datum.lt stichtagVor ⟨1993, 7, 1⟩) then .nichtErfasst
  else if vor == .minderung && entzogen then .nichtErfasst
  else match vor, antrag with
    | .minderung, .vorzeitigArbeitslosOderLang | .minderung, .alterspension => .altesRecht
    | .minderung, .vorzeitigGleitOderMinderung => .unzulaessig
    | .vorzeitig, .alterspension => .altesRecht
    | .vorzeitig, _ => .nichtErfasst

/-- § 551 Abs 10 Satz 4: Wurde bei 65 (Männer) oder 60 (Frauen) keine Alterspension beantragt, gilt für die alte Pension weiter das Recht
    vom 30. Juni 1993.
    @key 10008147/p551/abs10/satz4 -/
def abs10Satz4 (stichtagVor : Datum) (keinAntragBeiRegelalter : Bool) : Folge :=
  if Datum.lt stichtagVor ⟨1993, 7, 1⟩ && keinAntragBeiRegelalter then .altesRecht else .nichtErfasst

/-- Invaliditätspension mit Stichtag 30. 6. 1993: altes Recht; mit 1. 7. 1993 nicht mehr. Gleitpension danach unzulässig. -/
theorem asvg_551_10_altes_recht :
    abs10 .alterspension .minderung ⟨1993, 6, 30⟩ true false = .altesRecht ∧
    abs10 .alterspension .minderung ⟨1993, 7, 1⟩ true false = .nichtErfasst ∧
    abs10 .alterspension .minderung ⟨1993, 6, 30⟩ false false = .nichtErfasst ∧
    abs10 .vorzeitigArbeitslosOderLang .minderung ⟨1990, 1, 1⟩ true false = .altesRecht ∧
    abs10 .vorzeitigGleitOderMinderung .minderung ⟨1990, 1, 1⟩ true false = .unzulaessig ∧
    abs10 .alterspension .vorzeitig ⟨1990, 1, 1⟩ true false = .altesRecht ∧
    abs10 .vorzeitigArbeitslosOderLang .vorzeitig ⟨1990, 1, 1⟩ true false = .nichtErfasst ∧
    abs10 .alterspension .minderung ⟨1990, 1, 1⟩ true true = .nichtErfasst ∧
    abs10 .alterspension .vorzeitig ⟨1990, 1, 1⟩ true true = .altesRecht ∧
    abs10Satz4 ⟨1993, 6, 30⟩ true = .altesRecht ∧ abs10Satz4 ⟨1993, 6, 30⟩ false = .nichtErfasst ∧
    abs10Satz4 ⟨1993, 7, 1⟩ true = .nichtErfasst := by decide +kernel

/-! ## § 581 Abs 5: Steigerungsbetrag nach dem alten Recht -/

/-- Welche Regel ab 1. Jänner 2000 den Steigerungsbetrag bestimmt. -/
inductive Berechnung where
  /-- Kein weiterer Beitragsmonat: § 253 Abs 2 bzw. § 276 Abs 2 alt. -/
  | altParagraph253
  /-- Mindestens einer: Z 3 bis 5. -/
  | ziffern3bis5
  deriving DecidableEq, Repr

/-- § 581 Abs 5 Z 1, 2 und 6.
    @key 10008147/p581/abs5/satz1
    @key 10008147/p581/abs5/z1
    @key 10008147/p581/abs5/z2
    @key 10008147/p581/abs5/z6 -/
def berechnung (weitererBeitragsmonat : Bool) : Berechnung :=
  if weitererBeitragsmonat then .ziffern3bis5 else .altParagraph253

/-- § 581 Abs 5 Z 3 bis 5: neuer Steigerungsbetrag als Bruch (Zähler, Nenner) in Cent. Hundertsätze der alten Leistung mal Monate neu
    durch Monate alt, höchstens 80 %; Bemessungsgrundlage aus dem alten Betrag (Betrag durch Hundertsätze), oder die nach § 238, wenn
    diese höher ist. `none`, wenn alte Sätze oder Monate null sind.
    @key 10008147/p581/abs5/z3
    @key 10008147/p581/abs5/z4
    @key 10008147/p581/abs5/z5 -/
def steigerungsbetrag (betragAlt saetzeAlt monateAlt monateNeu bgl238 : Nat) : Option (Nat × Nat) :=
  if saetzeAlt = 0 ∨ monateAlt = 0 then none
  else
    let gedeckelt := decide (saetzeAlt * monateNeu > 80000 * monateAlt)
    if bgl238 * saetzeAlt ≤ betragAlt * 100000 then
      -- Bemessungsgrundlage aus dem alten Betrag: betragAlt * 100000 / saetzeAlt
      if gedeckelt then some (betragAlt * 80000, saetzeAlt) else some (betragAlt * monateNeu, monateAlt)
    else
      if gedeckelt then some (bgl238 * 80000, 100000) else some (bgl238 * saetzeAlt * monateNeu, monateAlt * 100000)

/-- 1 000 € bei 50 % und 360 Monaten, neu 480: 1 333,33 € (4000/3 €); bei 720 Monaten gedeckelt auf 80 % der Grundlage von 2 000 €
    (1 600 €); höhere Grundlage nach § 238 (3 000 €) geht vor. -/
theorem asvg_581_5_beispiele :
    steigerungsbetrag 100000 50000 360 480 0 = some (100000 * 480, 360) ∧
    (100000 * 480 / 360 = 133333) ∧
    steigerungsbetrag 100000 50000 360 720 0 = some (100000 * 80000, 50000) ∧ (100000 * 80000 / 50000 = 160000) ∧
    steigerungsbetrag 100000 50000 360 480 300000 = some (300000 * 50000 * 480, 360 * 100000) ∧
    (300000 * 50000 * 480 / (360 * 100000) = 200000) ∧
    steigerungsbetrag 100000 50000 360 720 300000 = some (300000 * 80000, 100000) ∧
    steigerungsbetrag 100000 0 360 480 0 = none ∧ steigerungsbetrag 100000 50000 0 480 0 = none ∧
    steigerungsbetrag 100000 50000 360 480 200000 = some (100000 * 480, 360) ∧
    steigerungsbetrag 100000 50000 360 480 200001 = some (200001 * 50000 * 480, 360 * 100000) ∧
    steigerungsbetrag 100000 1 2 160000 0 = some (100000 * 160000, 2) ∧
    steigerungsbetrag 100000 1 1 80001 0 = some (100000 * 80000, 1) ∧
    berechnung true = .ziffern3bis5 ∧ berechnung false = .altParagraph253 := by decide

/-! ## § 551 Abs 11: alter Kinderzuschuss -/

/-- § 551 Abs 11: Ein am 30. Juni 1993 bestandener Kinderzuschuss bleibt, solange die Voraussetzungen nach altem Recht bestehen;
    ab 2002 mindestens 29,07 €. `none`: diese Regel gibt keinen Anspruch.
    @key 10008147/p551/abs11 -/
def kinderzuschuss (bestandAm30Juni1993 altVoraussetzungen : Bool) (betragAlt : Nat) (tag : Datum) : Option Nat :=
  if !(bestandAm30Juni1993 && altVoraussetzungen) then none
  else if Datum.lt tag ⟨2002, 1, 1⟩ then some betragAlt
  else some (max betragAlt 2907)

/-- Ab 1. 1. 2002 mindestens 29,07 €, höhere Beträge bleiben, ohne Anspruch nichts. -/
theorem asvg_551_11_beispiele :
    kinderzuschuss true true 2000 ⟨2001, 12, 31⟩ = some 2000 ∧ kinderzuschuss true true 2000 ⟨2002, 1, 1⟩ = some 2907 ∧
    kinderzuschuss true true 4000 ⟨2026, 1, 1⟩ = some 4000 ∧ kinderzuschuss true false 2000 ⟨2026, 1, 1⟩ = none ∧
    kinderzuschuss false true 2000 ⟨2026, 1, 1⟩ = none := by decide +kernel

/-! ## Fortdauernde Pflicht- und Zweigzugehörigkeit -/

/-- § 551 Abs 16: Wer am 30. Juni 1993 knappschaftlich versichert war oder aus dieser Versicherung eine Leistung der
    Arbeitsmarktverwaltung bezog, bleibt es für spätere Zeiten in einem knappschaftlichen Betrieb. Sonst sagt der Satz nichts.
    @key 10008147/p551/abs16 -/
def bleibtKnappschaftlich (am30Juni1993VersichertOderBezug imKnappschaftlichenBetrieb : Bool) : Wertung :=
  if am30Juni1993VersichertOderBezug && imKnappschaftlichenBetrieb then .ja else .offen

/-- Ja nur mit beidem. -/
theorem asvg_551_16_beispiele :
    bleibtKnappschaftlich true true = .ja ∧ bleibtKnappschaftlich true false = .offen ∧ bleibtKnappschaftlich false true = .offen := by
  decide

/-- Was seit dem Stichtag eingetreten ist. -/
inductive Aenderung where
  | keine
  /-- Nur eine Pension ist angefallen. -/
  | pensionAngefallen
  /-- Nur das Ruhen nach § 22a Künstler-Sozialversicherungsfondsgesetz. -/
  | ruhenKSVF
  | andereAenderung
  deriving DecidableEq, Repr

/-- § 572 Abs 4 mit § 581 Abs 1a: Die nach § 4 Abs 3 Pflichtversicherten bleiben in der Kranken- und Unfallversicherung, solange die
    selbständige Tätigkeit ausgeübt wird und sich der Sachverhalt nicht ändert. Maßgeblich ist der 31. Dezember 1999, bei selbständigen
    Musikern, Artisten und Kabarettisten der 31. Dezember 2000 (`versichertAmStichtag`).
    @key 10008147/p572/abs4/satz1
    @key 10008147/p572/abs4/satz2
    @key 10008147/p581/abs1a/satz2 -/
def bleibtVersichert572 (versichertAmStichtag taetigkeitAusgeuebt : Bool) (a : Aenderung) : Bool :=
  versichertAmStichtag && taetigkeitAusgeuebt && (a != .andereAenderung)

/-- Stichtag des § 572 Abs 4 bzw. § 581 Abs 1a.
    @key 10008147/p581/abs1a/satz2 -/
def stichtag572 (musikerArtistKabarettist : Bool) : Datum :=
  if musikerArtistKabarettist then ⟨2000, 12, 31⟩ else ⟨1999, 12, 31⟩

/-- Pensionsanfall und Ruhen ändern nichts; Ende der Tätigkeit oder andere Änderung beenden die Fortdauer. -/
theorem asvg_572_4_beispiele :
    bleibtVersichert572 true true .keine = true ∧ bleibtVersichert572 true true .pensionAngefallen = true ∧
    bleibtVersichert572 true true .ruhenKSVF = true ∧ bleibtVersichert572 true true .andereAenderung = false ∧
    bleibtVersichert572 true false .keine = false ∧ bleibtVersichert572 false true .keine = false ∧
    stichtag572 true = ⟨2000, 12, 31⟩ ∧ stichtag572 false = ⟨1999, 12, 31⟩ := by decide

/-- § 575 Abs 3: Der neue § 4 Abs 2 zweiter Satz gilt nicht für geschäftsführende GmbH-Gesellschafter, die am 31. Dezember 1998 nach
    § 2 Abs 1 Z 3 GSVG versichert waren, solange sie die Tätigkeit unverändert ausüben.
    @key 10008147/p575/abs3 -/
def neuerAbs2NichtAnwendbar (gsvgAm31Dez1998 taetigkeitWeiter ohneAenderung : Bool) : Bool :=
  gsvgAm31Dez1998 && taetigkeitWeiter && ohneAenderung

/-- Alle drei Voraussetzungen sind nötig. -/
theorem asvg_575_3_beispiele :
    neuerAbs2NichtAnwendbar true true true = true ∧ neuerAbs2NichtAnwendbar false true true = false ∧
    neuerAbs2NichtAnwendbar true false true = false ∧ neuerAbs2NichtAnwendbar true true false = false := by decide

/-! ## Alte Fassung oder neue -/

/-- Welche Fassung anzuwenden ist. -/
inductive Fassung where
  | alt
  | neu
  /-- Die Übergangsregeln widersprechen sich oder schweigen. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 575 Abs 15 und 588 Abs 10: § 264 bei Witwen- und Witwerpensionen. Stichtage vor Oktober 2000: alt; ab 2001 neu; dazwischen offen.
    @key 10008147/p575/abs15
    @key 10008147/p588/abs10 -/
def fassungWitwen264 (stichtag : Datum) : Fassung :=
  if Datum.lt stichtag ⟨2000, 10, 1⟩ then .alt
  else if Datum.lt stichtag ⟨2001, 1, 1⟩ then .offen
  else .neu

/-- § 572 Abs 9 Satz 2: Für Bezieher einer Invaliditäts-, Berufsunfähigkeits- oder Knappschaftsvollpension mit Stichtag vor 2001 gelten
    §§ 91 Abs 2, 95 Abs 1, 261, 261a, 264 Abs 1 Z 4, 274, 284, 284a und 285 Abs 3 in der Fassung vom 31. Dezember 1999.
    @key 10008147/p572/abs9/satz1
    @key 10008147/p572/abs9/satz2 -/
def fassungInvaliditaet572 (stichtag : Datum) : Fassung :=
  if Datum.lt stichtag ⟨2001, 1, 1⟩ then .alt else .neu

/-- § 572 Abs 9 Satz 2 zweiter Halbsatz: Anspruch auf Übergangsgeld am 31. Dezember 2000 hält § 306 Abs 2 alt fest.
    @key 10008147/p572/abs9/satz2 -/
def fassungUebergangsgeld306 (anspruchAm31Dez2000 : Bool) : Fassung := if anspruchAm31Dez2000 then .alt else .neu

/-- § 563 Abs 11: Aufnahme in ein pensionsversicherungsfreies Dienstverhältnis vor dem 1. Juli 1996 hält § 308 Abs 3 alt (auch für die
    Rückzahlung nach §§ 311 bis 313).
    @key 10008147/p563/abs11 -/
def fassung308 (aufnahme : Datum) : Fassung := if Datum.lt aufnahme ⟨1996, 7, 1⟩ then .alt else .neu

/-- § 568 Abs 3: Ansprüche aus Geburten vor dem 1. Juli 1997 richten sich für §§ 2 Abs 2 Z 11, 5 Abs 2, 122, 176, 227a, 238 Abs 2 Z 2 und
    447g nach dem Stand vom 30. Juni 1997.
    @key 10008147/p568/abs3 -/
def fassungGeburt568 (geburt : Datum) : Fassung := if Datum.lt geburt ⟨1997, 7, 1⟩ then .alt else .neu

/-- § 547 Abs 9: Ruhte Krankengeld ausschließlich nach § 143 Abs 1 Z 2 vor 1992, gelten §§ 227 Abs 1 Z 6 und 238 Abs 4 Z 1 alt für
    Stichtage ab 1992.
    @key 10008147/p547/abs9 -/
def fassungKrankengeldRuhen (ruhtVor1992Nach143Z2 : Bool) (stichtag : Datum) : Fassung :=
  if ruhtVor1992Nach143Z2 && Datum.lt ⟨1991, 12, 31⟩ stichtag then .alt else .neu

/-- § 551 Abs 3: Zurechnungs- und Kinderzuschlag nach § 95 bei Leistungen mit Stichtag vor dem 1. Juli 1993 nach altem Recht.
    @key 10008147/p551/abs3 -/
def fassung95 (stichtag : Datum) : Fassung := if Datum.lt stichtag ⟨1993, 7, 1⟩ then .alt else .neu

/-- § 575 Abs 16: § 278 alt für bei Antragstellung knappschaftlich Zugehörige.
    @key 10008147/p575/abs16 -/
def fassung278 (knappschaftlichBeiAntrag : Bool) : Fassung := if knappschaftlichBeiAntrag then .alt else .neu

/-- Jede Weiche an ihrem Grenztag. -/
theorem asvg_fassungen_beispiele :
    fassungWitwen264 ⟨2000, 9, 30⟩ = .alt ∧ fassungWitwen264 ⟨2000, 10, 1⟩ = .offen ∧ fassungWitwen264 ⟨2000, 12, 31⟩ = .offen ∧ fassungWitwen264 ⟨2001, 1, 1⟩ = .neu ∧
    fassungInvaliditaet572 ⟨2000, 12, 31⟩ = .alt ∧ fassungInvaliditaet572 ⟨2001, 1, 1⟩ = .neu ∧
    fassungUebergangsgeld306 true = .alt ∧ fassungUebergangsgeld306 false = .neu ∧
    fassung308 ⟨1996, 6, 30⟩ = .alt ∧ fassung308 ⟨1996, 7, 1⟩ = .neu ∧
    fassungGeburt568 ⟨1997, 6, 30⟩ = .alt ∧ fassungGeburt568 ⟨1997, 7, 1⟩ = .neu ∧
    fassungKrankengeldRuhen true ⟨1991, 12, 31⟩ = .neu ∧ fassungKrankengeldRuhen true ⟨1992, 1, 1⟩ = .alt ∧
    fassungKrankengeldRuhen false ⟨2026, 1, 1⟩ = .neu ∧
    fassung95 ⟨1993, 6, 30⟩ = .alt ∧ fassung95 ⟨1993, 7, 1⟩ = .neu ∧
    fassung278 true = .alt ∧ fassung278 false = .neu := by decide +kernel

/-! ## Zeiten und Einkommen -/

/-- § 563 Abs 8: Wieviel Sechstel der Ausbildungszeiten (§§ 227 Abs 1 Z 1, 228 Abs 1 Z 3) ohne Beitrag anspruchswirksam sind.
    @key 10008147/p563/abs8 -/
def sechstelAusbildungszeit (maennlich : Bool) (jahrgang : Nat) : Nat :=
  let letzterVoll := if maennlich then 1936 else 1941
  6 - (jahrgang - letzterVoll)

/-- Männer 1936 voll, 1941 ein Sechstel, 1942 nichts; Frauen fünf Jahre später. -/
theorem asvg_563_8_beispiele :
    sechstelAusbildungszeit true 1936 = 6 ∧ sechstelAusbildungszeit true 1937 = 5 ∧ sechstelAusbildungszeit true 1941 = 1 ∧
    sechstelAusbildungszeit true 1942 = 0 ∧ sechstelAusbildungszeit false 1941 = 6 ∧ sechstelAusbildungszeit false 1942 = 5 ∧
    sechstelAusbildungszeit false 1946 = 1 ∧ sechstelAusbildungszeit false 1947 = 0 ∧ sechstelAusbildungszeit true 1900 = 6 := by
  decide

/-- § 564 Abs 13 Z 1: Zeiten der geistlichen Amtsträger von der Ordination bis 1. August 1996 zählen als Beitragszeiten, wenn dafür Beiträge
    nach Abs 16 entrichtet werden.
    @key 10008147/p564/abs13/satz1
    @key 10008147/p564/abs13/z1 -/
def amtszeitIstBeitragszeit (beitraegeNachAbs16 : Bool) : Wertung := if beitraegeNachAbs16 then .ja else .offen

/-- Ohne Beiträge sagt Z 1 nichts. -/
theorem asvg_564_13_beispiele : amtszeitIstBeitragszeit true = .ja ∧ amtszeitIstBeitragszeit false = .offen := by decide

/-- § 564 Abs 13 Z 2 und 3: letzte 180 Monate vor dem 1. August 1996 mit dem kirchlichen Einkommen als Beitragsgrundlage, § 70 gilt nicht.
    `monateVorDem1August` zählt von der neuesten Zeit zurück (1 = Juli 1996).
    @key 10008147/p564/abs13/z2
    @key 10008147/p564/abs13/z3 -/
def amtseinkommenIstGrundlage (monateVorDem1August : Nat) : Bool := decide (1 ≤ monateVorDem1August) && decide (monateVorDem1August ≤ 180)

/-- 180. Monat ja, 181. nicht. -/
theorem asvg_564_13_grenze :
    amtseinkommenIstGrundlage 1 = true ∧ amtseinkommenIstGrundlage 180 = true ∧ amtseinkommenIstGrundlage 181 = false ∧ amtseinkommenIstGrundlage 0 = false := by decide

/-- § 572 Abs 8: Bezüge aus einer Funktion, die nicht schon § 23 Abs 2 Bezügegesetz umfasste, gelten nur dann als Erwerbseinkommen,
    wenn die Funktion nach dem 31. Dezember 2000 erstmals oder neuerlich angetreten wird. Sonst bleibt es offen.
    @key 10008147/p572/abs8 -/
def bezugErwerbseinkommen (vonBezuegegesetzUmfasst neuAngetretenNach2000 : Bool) : Wertung :=
  if !vonBezuegegesetzUmfasst && !neuAngetretenNach2000 then .nein else .offen

/-- Nein nur ohne neuen Antritt und außerhalb des Bezügegesetzes. -/
theorem asvg_572_8_beispiele :
    bezugErwerbseinkommen false false = .nein ∧ bezugErwerbseinkommen false true = .offen ∧
    bezugErwerbseinkommen true false = .offen := by decide

/-- § 581 Abs 2: War die Selbstversicherung nach § 18a nur wegen einer Ersatzzeit nach § 227a ausgeschlossen, tritt auf Antrag die
    höhere Beitragsgrundlage nach § 76b Abs 4 an die Stelle der Bemessungsgrundlage nach § 239 Abs 1.
    @key 10008147/p581/abs2 -/
def bemessung581 (nurWegen227a antrag : Bool) (bemessung239 grundlage76b4 : Nat) : Nat :=
  if nurWegen227a && antrag then max bemessung239 grundlage76b4 else bemessung239

/-- Nur wenn die eigene Grundlage niedriger ist, ändert sich etwas, und nur auf Antrag. -/
theorem asvg_581_2_beispiele :
    bemessung581 true true 100 150 = 150 ∧ bemessung581 true true 200 150 = 200 ∧ bemessung581 true false 100 150 = 100 ∧
    bemessung581 false true 100 150 = 100 := by decide

end AustrianLawLean.ASVG.FortgeltungAltrecht551
