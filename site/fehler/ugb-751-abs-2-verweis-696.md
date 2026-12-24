---
titel: UGB § 751 Abs 2: Für gerettete Güter verweist das Gesetz auf eine Regel, die es seit 2007 nicht mehr gibt
bestimmung: § 751 Abs 2 Unternehmensgesetzbuch (UGB), Geltendmachung des Pfandrechts wegen Bergungs- und Hilfskosten, mit § 696 UGB (Befriedigung des Bodmereigläubigers, aufgehoben)
art: Verweis auf eine aufgehobene Stelle (Aufhebung des Ziels im Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/UGB/BergelohnPfandrecht.lean
kurz: Wer Güter aus Seenot rettet, hat ein Pfandrecht daran. Wie er es durchsetzt, sollte § 696 sagen; den gibt es seit 2007 nicht mehr. Für Schiff und Fracht hilft § 761, für die Güter fehlen Klage-Regel und Schutz gutgläubiger Käufer.
---

## Wortlaut

> § 751 Abs 2 UGB (`NOR12022288`, geltende Fassung, Fassung vom 24. 12. 2026): „Auf die Geltendmachung des Pfandrechts finden die Vorschriften des § 696 entsprechende Anwendung.“

> § 696 UGB, frühere Fassung (`NOR12022233`, in Geltung bis 31. 12. 2006, RIS-Kopf: ‚aufgehoben durch BGBl. I Nr. 120/2005‘): „(1) Wird zur Zahlungszeit die Bodmereischuld nicht bezahlt, so kann sich der Gläubiger aus den verbodmeten Gegenständen befriedigen. Die Befriedigung erfolgt nach den für die Zwangsvollstreckung geltenden Vorschriften. (2) In Ansehung des Schiffes und der Fracht ist die Klage gegen den Schiffer oder den Reeder zu richten; das gegen den Schiffer ergangene Urteil ist auch gegenüber dem Reeder wirksam. In Ansehung der Ladung ist die Klage vor der Auslieferung gegen den Schiffer zu richten. (3) Zum Nachteil eines dritten Erwerbers, der den Besitz der verbodmeten Ladung in gutem Glauben erlangt hat, kann der Gläubiger von seinen Rechten keinen Gebrauch machen.“

## Fassungsgeschichte

* **Bis 31. 12. 2006:** § 696 gehört zum Sechsten Abschnitt ‚Bodmerei‘ (§§ 679 bis 699) und steht im RIS mit Inkrafttreten 1. 3. 1939.
* **Ab 1. 1. 2007:** Das Handelsrechts-Änderungsgesetz, BGBl. I Nr. 120/2005, hat die §§ 679 bis 699 aufgehoben (§ 906 Abs 14 UGB: „treten mit Ablauf des 31. Dezember 2006 außer Kraft“). § 751 Abs 2 wurde dabei nicht geändert. Auf Sachverhalte vor 2007 ist das bisherige Recht weiter anzuwenden (§ 906 Abs 14).

## Was trotzdem gilt

Bergungs- und Hilfskosten sind Forderungen eines Schiffsgläubigers (§ 754 Z 4 UGB). Für **Schiff und Fracht** regelt das deshalb § 761 UGB selbst: Befriedigung nach den Regeln der Zwangsvollstreckung (Abs 1), Klage gegen Reeder oder Schiffer, wobei das Urteil gegen den Schiffer auch gegen den Reeder wirkt (Abs 2). Das entspricht weitgehend dem alten § 696 Abs 1 und Abs 2 Satz 1.

## Was fehlt

Für die geretteten **Güter** (die Ladung) sagte nur § 696, gegen wen geklagt wird (gegen den Schiffer, vor der Auslieferung) und dass ein gutgläubiger Erwerber geschützt ist (§ 696 Abs 2 Satz 2 und Abs 3). Seit 2007 steht dazu nichts mehr da. Für die große Haverei gibt es eine Regel zum gutgläubigen Erwerber in § 725 UGB; § 751 verweist nicht auf sie.

Art. XXX Abs 2 des Änderungsgesetzes sagt (Bundesgesetzblatt, im RIS kein eigenes Dokument): ‚Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes einschließlich der Übergangsvorschriften.‘ Das Änderungsgesetz selbst enthält für § 696 keine entsprechende Bestimmung; seine Übergangsvorschrift erhält nur das alte Recht für frühere Sachverhalte. Welche Regeln heute für die Güter gelten, entscheidet diese Seite nicht. Die Verweise der §§ 759 und 777 auf § 679 betreffen die Bodmerei selbst und haben für neue Sachverhalte keinen Gegenstand.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: am 24. 12. 2026 zu ‚UGB §751‘ und ‚HGB §751‘ (Justiz) kein Treffer.

## Was das Modell tut

`UGB.BergelohnPfandrecht` führt den Verweis als Ziel je nach Tag des Sachverhalts (`verweisziel751`): bis Ende 2006 § 696, seit 2007 keine entsprechende Bestimmung. Die Klage gegen Reeder und Schiffer nach § 761 steht in `UGB.SchiffsglaeubigerForderungen` (`klageNach761`). Das Modell ändert den Gesetzestext nicht und erfindet keine Ersatzregel.
