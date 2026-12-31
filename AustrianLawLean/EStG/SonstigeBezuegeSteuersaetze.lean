import AustrianLawLean.EStG.Sonderzahlungen
import AustrianLawLean.EStG.Lohnsteuertarif
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Sonstige Bezüge: Abfertigungen, Nachzahlungen, Vergleichssummen und Veranlagung (§ 67 EStG 1988, Ergänzung)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 67 (`NOR40280879`).

Ab 1. Jänner 2028 gilt § 67 in der Fassung `NOR40283076` (BGBl. I Nr. 88/2026): Abs 8 lit e erfasst dann auch Pensionsabfindungen aus Pensionskassen nach
§ 7 Abs 2a PKG, der übrige Wortlaut ist gleich (so schon im Kopf von `Sonderzahlungen`); das Modell rechnet nach der Fassung bis 31. 12. 2027.

Dieses Modul ergänzt `Sonderzahlungen` (Jahressechstel, feste Sätze nach Abs 1, Abfertigung alt und neu, freiwillige Abfertigung nach Abs 6 Z 1 bis 3) um die
übrigen Stellen des § 67: Anwendung von Freibetrag und Freigrenze (Abs 1 Satz 4), die Berechnung des Jahressechstels (Abs 2 Satz 3 bis 6), die Begriffe
und Fälle der Abfertigung (Abs 3), Witwenpensionen (Abs 4), BUAG (Abs 5), Abs 6 Z 4 bis 7, Vergleichssummen, Kündigungsentschädigungen,
Nachzahlungen, Ersatzleistungen, Pensionsabfindungen, Sozialpläne und Insolvenznachzahlungen (Abs 8), Veranlagung (Abs 9 und 11) und die Besteuerung wie ein
laufender Bezug (Abs 10). Das Tarifmodell für „wie ein laufender Bezug“ ist `Lohnsteuertarif` (§ 66). Die Lohnsteuerkarten-Regeln stehen in
`LohnsteuerkarteGemeinde`, die Abzüge in `LohnsteuerAbzugsposten`. Die Pakete 1 und 2 (§ 3, § 41, § 77, BMSVG, ASVG, PKG) werden nur genannt.

Zitate:
* **§ 67 EStG 1988:**
  * § 67 Abs 1 Satz 1: „Erhält der Arbeitnehmer neben dem laufenden Arbeitslohn von demselben Arbeitgeber sonstige, insbesondere einmalige Bezüge (zum Beispiel 13. und 14.“
  * § 67 Abs 1 Satz 2: „Monatsbezug, Belohnungen), beträgt die Lohnsteuer für sonstige Bezüge innerhalb des Jahressechstels gemäß Abs. 2 nach Abzug der in Abs. 12 genannten Beträge“ (es folgt die Tabelle: für die ersten 620 Euro 0 %, die nächsten 24 380 Euro 6 %, die nächsten 25 000 Euro 27 %, die nächsten 33 333 Euro 35,75 %)
  * § 67 Abs 1 Satz 3: „Die Besteuerung der sonstigen Bezüge mit diesen festen Steuersätzen unterbleibt, wenn das Jahressechstel gemäß Abs. 2 höchstens 2 615 Euro … beträgt.“
  * § 67 Abs 1 Satz 4: „Der Freibetrag von 620 Euro und die Freigrenze von 2 615 Euro … sind bei Bezügen gemäß Abs. 3, Abs. 4, Abs. 5 erster Teilstrich, Abs. 6 bis 8 und Abs. 10 nicht zu berücksichtigen.“
  * § 67 Abs 2 Satz 1: „Das Jahressechstel beträgt ein Sechstel der bereits zugeflossenen, auf das Kalenderjahr umgerechneten laufenden Bezüge.“
  * § 67 Abs 2 Satz 2: „Soweit die sonstigen Bezüge gemäß Abs. 1 mehr als das Jahressechstel oder nach Abzug der in Abs. 12 genannten Beträge mehr als 83 333 Euro betragen, sind diese übersteigenden Bezüge im Auszahlungsmonat nach Abs. 10 zu besteuern.“
  * § 67 Abs 2 Satz 3: „Bei der Berechnung des Jahressechstels ist jener laufende Bezug, der zusammen mit dem sonstigen Bezug ausgezahlt wird, bereits zu berücksichtigen.“
  * § 67 Abs 2 Satz 4: „Wird ein sonstiger Bezug in einem Kalenderjahr vor Fälligkeit des ersten laufenden Bezuges ausgezahlt, ist dieser erste laufende Bezug in seiner voraussichtlichen Höhe auf das Kalenderjahr umzurechnen.“
  * § 67 Abs 2 Satz 5: „Steuerfreie laufende Bezüge gemäß § 3, ausgenommen laufende Einkünfte gemäß § 3 Abs. 1 Z 10, 11 und 15 lit. a, erhöhen nicht das Jahressechstel, steuerfreie sonstige Bezüge gemäß § 3, ausgenommen sonstige Einkünfte gemäß § 3 Abs. 1 Z 10 und 11, werden auf das Jahressechstel nicht angerechnet.“
  * § 67 Abs 2 Satz 6: „Der Arbeitgeber darf in einem Kalenderjahr nicht mehr als ein Sechstel der im Kalenderjahr zugeflossenen laufenden Bezüge als sonstige Bezüge mit den festen Steuersätzen gemäß Abs. 1 besteuern (§ 77 Abs. 4a), davon ausgenommen sind die in § 77 Abs. 4a Z 1 lit. a bis lit. j genannten Fälle.“
  * § 67 Abs 3 Satz 1: „Die Lohnsteuer von Abfertigungen, deren Höhe sich nach einem von der Dauer des Dienstverhältnisses abhängigen Mehrfachen des laufenden Arbeitslohnes bestimmt, wird so berechnet, daß die auf den laufenden Arbeitslohn entfallende tarifmäßige Lohnsteuer mit der gleichen Zahl vervielfacht wird, die dem bei der Berechnung des Abfertigungsbetrages angewendeten Mehrfachen entspricht.“
  * § 67 Abs 3 Satz 2: „Ist die Lohnsteuer bei Anwendung des Steuersatzes von 6% niedriger, so erfolgt die Besteuerung der Abfertigungen mit 6%.“
  * § 67 Abs 3 Satz 3: „Unter Abfertigung ist die einmalige Entschädigung durch den Arbeitgeber zu verstehen, die an einen Arbeitnehmer bei Auflösung des Dienstverhältnisses auf Grund“
  * § 67 Abs 3 Strich 1: „gesetzlicher Vorschriften,“
  * § 67 Abs 3 Strich 2: „Dienstordnungen von Gebietskörperschaften,“
  * § 67 Abs 3 Strich 3: „aufsichtsbehördlich genehmigter Dienst(Besoldungs)ordnungen der Körperschaften des öffentlichen Rechts,“
  * § 67 Abs 3 Strich 4: „eines Kollektivvertrages oder“
  * § 67 Abs 3 Strich 5: „der für Bedienstete des Österreichischen Gewerkschaftsbundes geltenden Arbeitsordnung“
  * § 67 Abs 3 Schlussteil Satz 1: „zu leisten ist.“
  * § 67 Abs 3 Schlussteil Satz 2: „Die vorstehenden Bestimmungen sind auf“
  * § 67 Abs 3 Strich 6: „Bezüge und Entschädigungen im Sinne des § 14 des Bezügegesetzes sowie gleichartige Bezüge und Entschädigungen auf Grund landesgesetzlicher Regelungen,“
  * § 67 Abs 3 Strich 7: „Bezüge und Entschädigungen im Sinne des § 5 des Verfassungsgerichtshofgesetzes,“
  * § 67 Abs 3 Strich 8: „Abfertigungen durch die Urlaubs- und Abfertigungskasse auf Grund des Bauarbeiter-Urlaubs- und Abfertigungsgesetzes, BGBl. Nr. 414/1972“
  * § 67 Abs 3 Schlussteil Satz 1: „anzuwenden.“
  * § 67 Abs 3 Schlussteil Satz 2: „Die Lohnsteuer von Abfertigungen sowie von Kapitalbeträgen (§§ 55 und 67 BMSVG) aus BV-Kassen beträgt 6%.“
  * § 67 Abs 3 Schlussteil Satz 3: „Wird der Abfertigungsbetrag oder der Kapitalbetrag an ein Versicherungsunternehmen zur Rentenauszahlung, an ein Kreditinstitut zum ausschließlichen Erwerb von Anteilen an einem prämienbegünstigten Pensionsinvestmentfonds (§ 108b in Verbindung mit § 17 BMSVG oder gleichartigen österreichischen Rechtsvorschriften) oder an eine Pensionskasse oder an eine Einrichtung der zusätzlichen Pensionsversicherung nach § 479 ASVG übertragen, fällt keine Lohnsteuer an.“
  * § 67 Abs 3 Schlussteil Satz 4: „Die Kapitalabfertigung angefallener Renten unterliegt einer Lohnsteuer von 6%.“
  * § 67 Abs 3 Schlussteil Satz 5: „Zusätzliche Abfertigungszahlungen im Sinne dieser Bestimmung für Zeiträume, für die ein Anspruch gegenüber einer BV-Kasse besteht, sind gemäß Abs. 10 zu versteuern.“
  * § 67 Abs 4 Satz 1: „Die Lohnsteuer von Abfertigungen der Witwer- oder Witwenpensionen, die auf Grund bundes- oder landesgesetzlicher Vorschriften aus dem Grunde der Wiederverehelichung geleistet werden, wird so berechnet, daß die auf die letzte laufende Witwer- oder Witwenpension entfallende tarifmäßige Lohnsteuer mit der gleichen Zahl vervielfacht wird, die dem bei der Berechnung des Abfertigungsbetrages angewendeten Mehrfachen entspricht.“
  * § 67 Abs 4 Satz 2: „Ist die Lohnsteuer bei Anwendung des Steuersatzes von 6% niedriger, so erfolgt die Besteuerung der Abfertigung der Witwer- oder Witwenpension mit 6%.“
  * § 67 Abs 4 Satz 3: „Diese Bestimmungen sind auch anzuwenden“
  * § 67 Abs 4 Strich 1: „auf die Ablösung von Witwer- oder Witwenpensionen auf Grund bundes- oder landesgesetzlicher Vorschriften oder auf die Ablösung von Witwer- oder Witwenpensionen auf Grund von Satzungen der Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen sowie“
  * § 67 Abs 4 Strich 2: „auf Abfindungen im Sinne des § 269 ASVG und vergleichbare Abfindungen an Hinterbliebene im Rahmen der gesetzlichen Pensionsversicherung oder vergleichbare Abfindungen an Hinterbliebene auf Grund von Satzungen der Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen.“
  * § 67 Abs 5 Satz 1: „Für Arbeitnehmer, die dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz (BUAG), BGBl. Nr. 414/1972, unterliegen, gilt Folgendes:“
  * § 67 Abs 5 Strich 1: „Von dem Urlaubsentgelt, der Urlaubsersatzleistung oder der Abfindung gemäß den §§ 8 bis 10 BUAG und der Überbrückungsabgeltungen gemäß § 13m Abs. 1 und 3 BUAG, ist die Hälfte als sonstiger Bezug zu behandeln und mit 6% zu besteuern.“
  * § 67 Abs 5 Strich 2 Satz 1: „Weitere sonstige Bezüge sind abweichend von Abs. 2 (Jahressechstel) insoweit gemäß Abs. 1 und 2 zu besteuern, als diese vor Abzug der in Abs. 12 genannten Beiträge innerhalb eines Kalenderjahres ein Zwölftel der bereits zugeflossenen, auf das Kalenderjahr umgerechneten, laufenden Bezüge nicht übersteigen.“
  * § 67 Abs 5 Strich 2 Satz 2: „Übersteigende Beträge sind dem laufenden Bezug des Lohnzahlungszeitraumes zuzurechnen, in dem sie ausgezahlt werden.“
  * § 67 Abs 6 Satz 1: „Sonstige Bezüge, die bei oder nach Beendigung des Dienstverhältnisses anfallen (wie zum Beispiel freiwillige Abfertigungen und Abfindungen, ausgenommen von BV-Kassen ausbezahlte Abfertigungen und Zahlungen für den Verzicht auf Arbeitsleistung für künftige Lohnzahlungszeiträume), sind nach Maßgabe folgender Bestimmungen mit dem Steuersatz von 6% zu versteuern:“
  * § 67 Abs 6 Z 1: „Der Steuersatz von 6% ist auf ein Viertel der laufenden Bezüge der letzten zwölf Monate, höchstens aber auf den Betrag anzuwenden, der dem Neunfachen der monatlichen Höchstbeitragsgrundlage gemäß § 108 ASVG entspricht.“
  * § 67 Abs 6 Z 2 Satz 1: „Über das Ausmaß der Z 1 hinaus ist bei freiwilligen Abfertigungen der Steuersatz von 6% auf einen Betrag anzuwenden, der von der nachgewiesenen Dienstzeit abhängt.“
  * § 67 Abs 6 Z 2 Satz 2: „Bei einer nachgewiesenen Dienstzeit von ist ein Betrag bis zur Höhe von 3 Jahren 2/12 der laufenden Bezüge der letzten 12 Monate 5 Jahren 3/12 der laufenden Bezüge der letzten 12 Monate 10 Jahren 4/12 der laufenden Bezüge der letzten 12 Monate 15 Jahren 6/12 der laufenden Bezüge der letzten 12 Monate 20 Jahren 9/12 der laufenden Bezüge der letzten 12 Monate 25 Jahren 12/12 der laufenden Bezüge der letzten 12 Monate mit dem Steuersatz von 6% zu versteuern.“
  * § 67 Abs 6 Z 2 Satz 3: „Ergibt sich jedoch bei Anwendung der dreifachen monatlichen Höchstbeitragsgrundlage gemäß § 108 ASVG auf die der Berechnung zu Grunde zu legende Anzahl der laufenden Bezüge ein niedrigerer Betrag, ist nur dieser mit 6% zu versteuern.“
  * § 67 Abs 6 Z 3: „Während dieser Dienstzeit bereits erhaltene Abfertigungen im Sinne des Abs. 3 oder gemäß den Bestimmungen dieses Absatzes sowie bestehende Ansprüche auf Abfertigungen im Sinne des Abs. 3 kürzen das sich nach Z 2 ergebende steuerlich begünstigte Ausmaß.“
  * § 67 Abs 6 Z 4 Satz 1: „Den Nachweis über die zu berücksichtigende Dienstzeit sowie darüber, ob und in welcher Höhe Abfertigungen im Sinne des Abs. 3 oder dieses Absatzes bereits früher ausgezahlt worden sind, hat der Arbeitnehmer zu erbringen; bis zu welchem Zeitpunkt zurück die Dienstverhältnisse nachgewiesen werden, bleibt dem Arbeitnehmer überlassen.“
  * § 67 Abs 6 Z 4 Satz 2: „Der Nachweis ist vom Arbeitgeber zum Lohnkonto (§ 76) zu nehmen.“
  * § 67 Abs 6 Z 5: „Abs. 2 ist auf Beträge, die nach Z 1 oder Z 2 mit 6% zu versteuern sind, nicht anzuwenden.“
  * § 67 Abs 6 Z 6: „Soweit die Grenzen der Z 1 und der Z 2 überschritten werden, sind solche sonstigen Bezüge wie ein laufender Bezug im Zeitpunkt des Zufließens nach dem Lohnsteuertarif des jeweiligen Kalendermonats der Besteuerung zu unterziehen.“
  * § 67 Abs 6 Z 7: „Die vorstehenden Bestimmungen gelten nur für jene Zeiträume, für die keine Anwartschaften gegenüber einer BV-Kasse bestehen.“
  * § 67 Abs 8 Satz 1: „Für die nachstehend angeführten sonstigen Bezüge gilt Folgendes:“
  * § 67 Abs 8 lit a Satz 1: „auf gerichtlichen oder außergerichtlichen Vergleichen beruhende Vergleichssummen, sind, soweit sie nicht nach Abs. 3, 6 oder dem letzten Satz mit dem festen Steuersatz zu versteuern sind, gemäß Abs. 10 im Kalendermonat der Zahlung zu erfassen.“
  * § 67 Abs 8 lit a Satz 2: „Dabei ist nach Abzug der darauf entfallenden Beiträge im Sinne des § 62 Z 3, 4 und 5 ein Fünftel steuerfrei zu belassen, höchstens jedoch ein Fünftel des Neunfachen der monatlichen Höchstbeitragsgrundlage gemäß § 108 ASVG; Abs. 2 ist nicht anzuwenden.“
  * § 67 Abs 8 lit a Satz 3: „Fallen derartige Vergleichssummen bei oder nach Beendigung des Dienstverhältnisses an und werden sie für Zeiträume ausbezahlt, für die eine Anwartschaft gegenüber einer BV-Kasse besteht, sind sie bis zu einem Betrag von 7 500 Euro mit dem festen Steuersatz von 6% zu versteuern; Abs. 2 ist nicht anzuwenden.“
  * § 67 Abs 8 lit b Satz 1: „Kündigungsentschädigungen sind gemäß Abs. 10 im Kalendermonat der Zahlung zu erfassen.“
  * § 67 Abs 8 lit b Satz 2: „Dabei ist nach Abzug der darauf entfallenden Beiträge im Sinne des § 62 Z 3, 4 und 5 ein Fünftel steuerfrei zu belassen, höchstens jedoch ein Fünftel des Neunfachen der monatlichen Höchstbeitragsgrundlage gemäß § 108 ASVG.“
  * § 67 Abs 8 lit c Satz 1: „Nachzahlungen für abgelaufene Kalenderjahre, die nicht auf einer willkürlichen Verschiebung des Auszahlungszeitpunktes beruhen, sind, soweit sie nicht nach Abs. 3 oder 6 mit dem festen Steuersatz zu versteuern sind, gemäß Abs. 10 im Kalendermonat der Zahlung zu erfassen.“
  * § 67 Abs 8 lit c Satz 2: „Dabei ist nach Abzug der darauf entfallenden Beiträge im Sinne des § 62 Z 3, 4 und 5 ein Fünftel steuerfrei zu belassen.“
  * § 67 Abs 8 lit c Satz 3: „Soweit die Nachzahlungen laufenden Arbeitslohn für das laufende Kalenderjahr betreffen, ist die Lohnsteuer durch Aufrollen der in Betracht kommenden Lohnzahlungszeiträume zu berechnen.“
  * § 67 Abs 8 lit d: „Ersatzleistungen (Urlaubsentschädigungen, Urlaubsabfindungen sowie freiwillige Abfertigungen oder Abfindungen für diese Ansprüche) für nicht verbrauchten Urlaub sind, soweit sie laufenden Arbeitslohn betreffen, als laufender Arbeitslohn, soweit sie sonstige Bezüge betreffen, als sonstiger Bezug im Kalendermonat der Zahlung zu erfassen.“
  * § 67 Abs 8 lit e: „Zahlungen für Pensionsabfindungen, deren Barwert den Betrag im Sinne des § 1 Abs. 2 Z 1 des Pensionskassengesetzes nicht übersteigt, sind mit der Hälfte des Steuersatzes zu versteuern, der sich bei gleichmäßiger Verteilung des Bezuges auf die Monate des Kalenderjahres als Lohnzahlungszeitraum ergibt.“
  * § 67 Abs 8 lit f: „Bezüge, die bei oder nach Beendigung des Dienstverhältnisses im Rahmen von Sozialplänen als Folge von Betriebsänderungen im Sinne des § 109 Abs. 1 Z 1 bis 6 des Arbeitsverfassungsgesetzes oder vergleichbarer gesetzlicher Bestimmungen anfallen, soweit sie nicht nach Abs. 6 mit dem Steuersatz von 6% zu versteuern sind, sind bis zu einem Betrag von 22 000 Euro mit der Hälfte des Steuersatzes, der sich bei gleichmäßiger Verteilung des Bezuges auf die Monate des Kalenderjahres als Lohnzahlungszeitraum ergibt, zu versteuern.“
  * § 67 Abs 8 lit g Satz 1: „Nachzahlungen in einem Insolvenzverfahren sind, soweit sie Bezüge gemäß § 67 Abs. 3, 6 oder 8 lit. e oder f betreffen, mit 6% zu versteuern.“
  * § 67 Abs 8 lit g Satz 2: „Von den übrigen Nachzahlungen ist nach Abzug der darauf entfallenden Beiträge im Sinne des § 62 Z 3, 4 und 5 ein Fünftel steuerfrei zu belassen.“
  * § 67 Abs 8 lit g Satz 3: „Nachzahlungen für Bezüge gemäß § 3 Abs. 1 Z 10 behalten im Rahmen der gesetzlichen Bestimmungen ihre Steuerfreiheit, wobei in diesen Fällen kein steuerfreies Fünftel zu berücksichtigen ist.“
  * § 67 Abs 8 lit g Satz 4: „Der verbleibende Betrag ist als laufender Bezug mit einer vorläufigen laufenden Lohnsteuer in Höhe von 15% zu versteuern.“
  * § 67 Abs 9 Satz 1: „Sonstige Bezüge, die mit festen Steuersätzen versteuert werden, bleiben bei der Veranlagung der Einkommensteuer außer Betracht.“
  * § 67 Abs 9 Satz 2: „§ 41 Abs. 4 ist zu beachten.“
  * § 67 Abs 9 Satz 3: „Als fester Steuersatz gelten auch die vervielfachte Tariflohnsteuer der Abs. 3 und 4 sowie die Tariflohnsteuer des Abs. 8 lit. e und f.“
  * § 67 Abs 10 Satz 1: „Sonstige Bezüge, die nicht unter Abs. 1 bis 8 fallen, sind wie ein laufender Bezug im Zeitpunkt des Zufließens nach dem Lohnsteuertarif des jeweiligen Kalendermonats der Besteuerung zu unterziehen.“
  * § 67 Abs 10 Satz 2: „Diese Bezüge erhöhen nicht das Jahressechstel gemäß Abs. 2.“
  * § 67 Abs 11: „Die Abs. 1, 2, 6 und 8 sind auch bei der Veranlagung von Arbeitnehmern anzuwenden.“
  * § 67 Abs 12 Satz 1: „Die auf Bezüge, die mit festen Steuersätzen zu versteuern sind, entfallenden Beiträge im Sinne des § 62 Z 3, 4 und 5 sind vor Anwendung der festen Steuersätze in Abzug zu bringen.“
  * § 67 Abs 12 Satz 2: „(___________________ Anm. 1: gemäß BGBl. II Nr. 260/2026 für 2027: 2 675 Euro)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: „EStG 1988 §67“: 3 Treffer, alle drei gelesen. VwGH und VfGH: für § 67 nicht neu abgefragt
(die VwGH-Rechtssätze zu Abs 1 und Abs 2 stehen im Kopf von `Sonderzahlungen`).
* OGH, RS0057947, `ECLI:AT:OGH0002:1992:RS0057947`, 9ObS20/91 u. a.: »Nach den EB zur RV (622 BlgNR 17.GP, 90) soll die Ermittlung des Belastungsprozentsatzes einheitlich mit dem Steuersatz erfolgen, der tarifmäßig dem Arbeitslohn des letzten vollen Kalenderjahres entspricht.« Die Entscheidung betrifft den Belastungsprozentsatz im Insolvenzverfahren zu einer früheren Fassung des Abs 8; das Modell bildet den Satz von Abs 8 lit g nach dem heutigen Wortlaut (6 %, Fünftel, vorläufig 15 %) ab, den Belastungsprozentsatz nicht. Rechtsprechung zu einer früheren Fassung, nicht auf die heutige übertragen.
* OGH, RS0057948, `ECLI:AT:OGH0002:1992:RS0057948`, 9ObS20/91: »Es ist nicht Zweck dieser Regelung, den Arbeitnehmer nicht nur vor einer unverhältnismäßigen Besteuerung von Nachzahlungen zu schützen, sondern ihm noch weitere - bis zur vollen Steuerfreiheit auch erheblicher Nachzahlungen führende - Begünstigungen zu gewähren, und ihn damit ohne sachlichen Grund gegenüber den Arbeitnehmern, deren Lohn rechtzeitig gezahlt wurde, besserzustellen.« Auslegungshinweis zu Nachzahlungen; kein eigener Rechenwert im Modell.
* OGH, RS0057960, `ECLI:AT:OGH0002:1992:RS0057960`, 9ObS20/91: »Durch die Ausnahmsregelung des § 67 Abs 8 EStG wird verhindert, daß die Nachzahlungen nach dem Zuflußprinzip versteuert werden und damit zu einer Erhöhung der Lohnsteuerbemessungsgrundlage und einer entsprechenden Verstärkung der Progression für das laufende Kalenderjahr führen.« Bestätigt den Zweck der Fünftelregel (Abs 8 lit c, g), der im Modell als Zerlegung in steuerfreies Fünftel und Rest erscheint.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung: Die drei Rechtssätze betreffen frühere Fassungen und bestätigen den Zweck, widersprechen dem
heutigen Wortlaut nicht.

## Befunde

* **Freibetrag und Freigrenze gelten nicht für Abfertigungen, Abs 6 bis 8 und Abs 10 (`freibetrag_nicht_bei_abfertigung`).** Beim zweiten Teilstrich des Abs 5 sagt Satz 4
  nichts (`none`).
* **Ein Monat mehr, ein Zwölftel weniger (`sechstel_mit_gleichzeitigem`):** Der gleichzeitig ausgezahlte laufende Bezug zählt mit, und der Auszahlungsmonat gehört
  zu den Monaten der Umrechnung; ein sonstiger Bezug vor dem ersten laufenden Bezug nimmt dessen voraussichtliche Höhe (`erster_bezug_gleich`).
* **Steuerfreie Bezüge im Jahressechstel (`steuerfreie_im_sechstel`):** Nur die Ausnahmen des § 3 Abs 1 Z 10, 11 (und bei laufenden auch 15 lit a) zählen mit.
* **Die Sechstelgrenze des Arbeitgebers (`fest_besteuerbar_grenzen`):** Genau ein Sechstel ist noch zulässig, ein Cent mehr nicht; die Ausnahmen des § 77 Abs 4a Z 1 lit a bis j heben das auf.
* **Das Fünftel wird erst nach den Beiträgen berechnet (`fuenftel_beispiele`)** und bei Vergleichssumme und Kündigungsentschädigung durch ein Fünftel des Neunfachen der monatlichen
  Höchstbeitragsgrundlage gedeckelt, bei Nachzahlungen nicht.
* **Über 7 500 Euro und über 22 000 Euro sagt der Text nichts zum Rest:** Abs 8 lit a Satz 3 und lit f nennen nur den begünstigten Betrag; was darüber liegt, ist im Modell
  ein eigener Posten (`uebrigCent`) ohne Steuer (nicht geregelt in diesen Sätzen, zu prüfen unter Abs 10).
* **Eine feste Rate, kein fester Satz (`fester_steuersatz_nach_satz3`):** Als „fester Steuersatz“ gelten nach Abs 9 Satz 3 auch die vervielfachte Tariflohnsteuer der Abs 3 und 4 und die
  Tariflohnsteuer des Abs 8 lit e und f; sie bleiben bei der Veranlagung außer Betracht, Abs 11 (Anwendung von Abs 1, 2, 6 und 8) bleibt daneben bestehen
  (`anwendbar_bei_veranlagung`).
* **Nachzahlungen nur unter Voraussetzungen (`nachzahlungsweg_monoton`):** lit c Satz 1 und 2 gelten für abgelaufene Kalenderjahre ohne willkürliche Verschiebung; „willkürlich“ ist eine Wertung (Voreinstellung offen), bei Willkür oder anderen Fällen schweigt lit c (`nichtGeregelt`).
* **Abfindungen nur mit Z 1 (`abfindung_nur_z1`):** Z 2 (Dienstzeit-Betrag) gilt nur für freiwillige Abfertigungen; `abs6Aufteilung` unterscheidet die Art.
* **Abs 7 ist aufgehoben** (Anmerkung: „Abs. 7 aufgehoben durch BGBl. I Nr. 118/2015“); der Schlüssel dieser Zeile ist in der Gliederung `abs6/satz1`, er teilt sich ihn mit dem Eingangssatz von Abs 6.

**Satzzählung:** „Satz n“ folgt der Zählung von `tools/saetze.py` (sie trennt § 67 Abs 1 nach „13. und 14.“), im Gesetz sind es einen Satz weniger; die Schlüssel (`abs1/satz3` für „Die Besteuerung … unterbleibt“) gelten in `Sonderzahlungen` und hier gleich.

**Annahmen:** Beträge in Cent, Prozentsätze ganzzahlig und abgerundet (Rundung nach dem Gesetz nicht modelliert), Fünftel abgerundet. Monatsbezüge: Das Jahressechstel wird bei
monatlicher Zahlung mit dem Faktor 12 durch die Zahl der Monate umgerechnet. Der Neunfache der Höchstbeitragsgrundlage (§ 108 ASVG) ist Parameter. Die Lesart der Dienstzeit
und der „Mehrfaches“-Abfertigung ist im Modul `Sonderzahlungen` festgelegt. „Wie ein laufender Bezug“ (Abs 10) wird als Unterschied der Lohnsteuer des Kalendermonats mit und ohne
Bezug gerechnet (Lesart; der Text nennt kein Rechenverfahren). Beim halben Steuersatz (Abs 8 lit e und f) ist der Satz der Quotient aus Lohnsteuer und Bezug bei gleichmäßiger Verteilung
auf zwölf Monate (Lesart); dabei ist die Tariflohnsteuer die des Lohnsteuertarifs ohne Jahresbeträge und ohne Absetzbeträge (ein Monatsanteil von einem Zwölftel des Bezugs), die Monatssteuer wird auf Cent
gerundet (kaufmännisch, § 66), der Quotient abgerundet; Beispiele mit ungeraden Beträgen belegen die Rundung (`steuer_beispiele`).

## Nicht modelliert

* @nicht-modelliert p67/abs6/z4/satz1: Beweislastregel (der Arbeitnehmer erbringt den Nachweis über Dienstzeit und frühere Abfertigungen) ohne Tatbestand und ohne Rechenwert; die nachgewiesene Dienstzeit und die früheren Abfertigungen sind Eingaben in `Sonderzahlungen.beguenstigtCent`.
* @nicht-modelliert p67/abs6/z4/satz2: Aktenführungspflicht des Arbeitgebers (Nachweis zum Lohnkonto nach § 76) ohne Tatbestand, Frist oder Rechenwert.

## Mutationstest

`tools/mutiere.py`: 203 Mutanten, 189 gültig, 186 getötet. Überlebende (3), äquivalent: In `halberSteuersatzSteuerCent` ist der Zweig `none` unerreichbar (der Zeitraum „ein Monat“ liefert immer ein Ergebnis); bei einem Monatsanteil von einem Cent ist die Steuer in beiden Lesarten null;
in `sozialplanBasis` ändert `betrag + schon` statt `betrag - schon` im zweiten `min` nichts, weil die Subtraktion bei null abschneidet. Die früheren Überlebenden bei `zusatzLohnsteuer` (Tausch von Jahresbetrag und Absetzbetrag) und
bei den 1-Cent-Änderungen in `halberSteuersatzSteuerCent` waren nicht äquivalent und sind durch `steuer_beispiele` getötet. Satz ohne brechenden Mutanten: `nachzahlungsweg_monoton` (Monotonie über alle Wertungen; der Mutator erzeugt keinen Mutanten, der sie bricht). `nachzahlung`
hat keinen gültigen Mutanten (Typfehler bei jeder Änderung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 Abs 1 Satz 4, Abs 2 bis 6, 8 bis 11 EStG 1988; OGH RS0057947, RS0057948, RS0057960 | `fuenftel_beispiele`, `abs3_grundlagen`, `buag_beispiele`, `fester_steuersatz_nach_satz3`

namespace AustrianLawLean.EStG.SonstigeBezuegeSteuersaetze

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Allgemeines: sechs Prozent und Lohnsteuer wie bei einem laufenden Bezug -/

/-- Sechs Prozent des Betrags in Cent, abgerundet (die feste Steuer der Abfertigungen). -/
def sechsProzentCent (x : Nat) : Nat := 6 * x / 100

/-- Dasselbe wie die Steuer der BV-Kassen-Abfertigung in `Sonderzahlungen`. -/
theorem sechs_prozent_wie_bv_kasse (x : Nat) : sechsProzentCent x = Sonderzahlungen.bvKasseCent x := rfl

/-- Die Lohnsteuer eines Kalendermonats (Modul `Lohnsteuertarif`) für einen Monatslohn, hochgerechnet, ohne Werbungskosten. -/
def lohnsteuerMonat (t : Tarif.Tarif) (monatslohnCent jahresbetraegeCent absetzbetraegeCent : Nat) : Option Int :=
  Lohnsteuertarif.lohnsteuerCent t (.monate 1) monatslohnCent 0 jahresbetraegeCent absetzbetraegeCent

/-- § 67 Abs 10 Satz 1: Ein sonstiger Bezug nach Abs 10 wird wie ein laufender Bezug im Zeitpunkt des Zufließens nach dem Lohnsteuertarif des
    jeweiligen Kalendermonats besteuert: die zusätzliche Lohnsteuer ist die Lohnsteuer des Monatslohns samt Bezug minus die Lohnsteuer des Monatslohns (Lesart). Die Absetzbeträge kürzen sich dabei bis auf die Rundung heraus; die Jahresbeträge ändern die Tarifstufe (Beispiele in `steuer_beispiele`).
    @key p67/abs10/satz1 -/
def zusatzLohnsteuer (t : Tarif.Tarif) (monatslohnCent sonstigerBezugCent jahresbetraegeCent absetzbetraegeCent : Nat) : Option Int :=
  match lohnsteuerMonat t (monatslohnCent + sonstigerBezugCent) jahresbetraegeCent absetzbetraegeCent,
        lohnsteuerMonat t monatslohnCent jahresbetraegeCent absetzbetraegeCent with
  | some mit, some ohne => some (mit - ohne)
  | _, _ => none

/-- Beispiel: Monatslohn 2 000 Euro, 13. Gehalt 2 000 Euro nach Abs 10 (zum Beispiel, weil das Jahressechstel überschritten ist): Lohnsteuer des Monats 4 000 Euro
    hochgerechnet (48 000 Euro) abzüglich der des Monats mit 2 000 Euro; Tarif 2026 ohne Absetzbeträge. -/
theorem zusatz_lohnsteuer_beispiel :
    Lohnsteuertarif.lohnsteuerCent Tarif.tarif2026 (.monate 1) 200000 0 0 0 = some 19108 ∧
    zusatzLohnsteuer Tarif.tarif2026 200000 0 0 0 = some 0 ∧
    (zusatzLohnsteuer Tarif.tarif2026 200000 200000 0 0).isSome = true := by
  decide

/-- Ein sonstiger Bezug von null erhöht die Lohnsteuer nicht. -/
theorem zusatz_lohnsteuer_null (t : Tarif.Tarif) (l j a : Nat) (h : (lohnsteuerMonat t l j a).isSome = true) :
    zusatzLohnsteuer t l 0 j a = some 0 := by
  unfold zusatzLohnsteuer
  cases hx : lohnsteuerMonat t (l + 0) j a with
  | none => simp at hx; rw [hx] at h; simp at h
  | some mit =>
    cases hy : lohnsteuerMonat t l j a with
    | none => rw [hy] at h; simp at h
    | some ohne =>
      have : mit = ohne := by
        have h0 : l + 0 = l := rfl
        rw [h0, hy] at hx
        exact (Option.some.inj hx).symm
      simp [this]

/-! ## Abs 1 Satz 4: Freibetrag und Freigrenze nicht bei bestimmten Bezügen -/

/-- Die Art des sonstigen Bezugs, soweit Abs 1 Satz 4 sie unterscheidet. -/
inductive Bezugsart where
  /-- Sonstige Bezüge nach Abs 1 (13. und 14. Monatsbezug, Belohnungen). -/
  | abs1
  | abs3
  | abs4
  /-- Abs 5 erster Teilstrich (Urlaubsentgelt, Abfindung nach BUAG: die Hälfte mit 6 %). -/
  | abs5ErsterTeilstrich
  /-- Abs 5 zweiter Teilstrich (weitere sonstige Bezüge bis ein Zwölftel). -/
  | abs5ZweiterTeilstrich
  | abs6
  | abs8
  | abs10
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 4: Freibetrag (620 Euro) und Freigrenze sind bei Bezügen nach Abs 3, Abs 4, Abs 5 erster Teilstrich, Abs 6 bis 8 und Abs 10 nicht zu berücksichtigen
    (`some false`). Bei Bezügen nach Abs 1 gelten sie nach den Sätzen 2 und 3 (`some true`); beim zweiten Teilstrich des Abs 5 sagt Satz 4 nichts (`none`).
    @key p67/abs1/satz4 -/
def freibetragUndFreigrenzeGelten (b : Bezugsart) : Option Bool :=
  match b with
  | .abs1 => some true
  | .abs5ZweiterTeilstrich => none
  | _ => some false

/-- Alle acht Bezugsarten. -/
theorem freibetrag_nicht_bei_abfertigung :
    freibetragUndFreigrenzeGelten .abs1 = some true ∧ freibetragUndFreigrenzeGelten .abs3 = some false ∧
    freibetragUndFreigrenzeGelten .abs4 = some false ∧ freibetragUndFreigrenzeGelten .abs5ErsterTeilstrich = some false ∧
    freibetragUndFreigrenzeGelten .abs5ZweiterTeilstrich = none ∧ freibetragUndFreigrenzeGelten .abs6 = some false ∧
    freibetragUndFreigrenzeGelten .abs8 = some false ∧ freibetragUndFreigrenzeGelten .abs10 = some false := by
  decide

/-! ## Abs 2 Satz 3 bis 6: Das Jahressechstel -/

/-- § 67 Abs 2 Satz 3: Bei der Berechnung des Jahressechstels ist der laufende Bezug, der zusammen mit dem sonstigen Bezug ausgezahlt wird, bereits zu
    berücksichtigen: Die bisher zugeflossenen laufenden Bezüge aus `monateBisher` Monaten und der gleichzeitige laufende Bezug werden auf zwölf Monate umgerechnet
    (der Auszahlungsmonat zählt mit), ein Sechstel davon ist das Jahressechstel (Cent; Annahme monatlicher Zahlung).
    @key p67/abs2/satz3 -/
def jahressechstelMitGleichzeitigem (bisherCent gleichzeitigCent monateBisher : Nat) : Nat :=
  (bisherCent + gleichzeitigCent) * 12 / (monateBisher + 1) / 6

/-- § 67 Abs 2 Satz 4: Wird ein sonstiger Bezug vor Fälligkeit des ersten laufenden Bezuges ausgezahlt, ist dieser erste laufende Bezug in seiner voraussichtlichen
    Höhe auf das Kalenderjahr umzurechnen (zwölf Monate, Annahme monatlicher Zahlung); ein Sechstel davon ist das Jahressechstel.
    @key p67/abs2/satz4 -/
def jahressechstelErsterBezug (voraussichtlichCent : Nat) : Nat := voraussichtlichCent * 12 / 6

/-- Beispiel: drei Monate mit je 2 000 Euro bezahlt und der laufende Bezug des vierten Monats (2 000 Euro) gleichzeitig: 8 000 Euro in vier Monaten, 24 000 Euro im Jahr, Sechstel
    4 000 Euro; vor dem ersten laufenden Bezug von 2 000 Euro ebenso 4 000 Euro. -/
theorem sechstel_mit_gleichzeitigem :
    jahressechstelMitGleichzeitigem 600000 200000 3 = 400000 ∧ jahressechstelMitGleichzeitigem 600000 0 3 = 300000 ∧
    jahressechstelErsterBezug 200000 = 400000 := by
  decide

/-- Wird zugleich der erste laufende Bezug ausgezahlt (keine früheren Monate), stimmen Satz 3 und Satz 4 überein. -/
theorem erster_bezug_gleich (x : Nat) : jahressechstelMitGleichzeitigem 0 x 0 = jahressechstelErsterBezug x := by
  unfold jahressechstelMitGleichzeitigem jahressechstelErsterBezug
  simp

/-- Die Ausnahmen des § 3 Abs 1 für steuerfreie Bezüge im Jahressechstel (Abs 2 Satz 5). -/
inductive Befreiung where
  | z10
  | z11
  | z15lita
  /-- Jede andere Befreiung nach § 3. -/
  | andere
  deriving DecidableEq, Repr

/-- § 67 Abs 2 Satz 5 erster Teil: Steuerfreie laufende Bezüge nach § 3 erhöhen das Jahressechstel nicht, ausgenommen laufende Einkünfte nach § 3 Abs 1 Z 10, 11 und 15 lit a.
    @key p67/abs2/satz5 -/
def laufenderSteuerfreierBezugErhoehtSechstel (b : Befreiung) : Bool :=
  match b with
  | .z10 | .z11 | .z15lita => true
  | .andere => false

/-- § 67 Abs 2 Satz 5 zweiter Teil: Steuerfreie sonstige Bezüge nach § 3 werden auf das Jahressechstel nicht angerechnet, ausgenommen sonstige Einkünfte nach § 3 Abs 1 Z 10 und 11. -/
def sonstigerSteuerfreierBezugAngerechnet (b : Befreiung) : Bool :=
  match b with
  | .z10 | .z11 => true
  | .z15lita | .andere => false

/-- Die Ausnahmen: Z 15 lit a erhöht bei laufenden, wird bei sonstigen nicht angerechnet; Z 10 und 11 in beiden. -/
theorem steuerfreie_im_sechstel :
    laufenderSteuerfreierBezugErhoehtSechstel .z10 = true ∧ laufenderSteuerfreierBezugErhoehtSechstel .z11 = true ∧
    laufenderSteuerfreierBezugErhoehtSechstel .z15lita = true ∧ laufenderSteuerfreierBezugErhoehtSechstel .andere = false ∧
    sonstigerSteuerfreierBezugAngerechnet .z10 = true ∧ sonstigerSteuerfreierBezugAngerechnet .z11 = true ∧
    sonstigerSteuerfreierBezugAngerechnet .z15lita = false ∧ sonstigerSteuerfreierBezugAngerechnet .andere = false := by
  decide

/-- § 67 Abs 2 Satz 6: Der Arbeitgeber darf im Kalenderjahr nicht mehr als ein Sechstel der zugeflossenen laufenden Bezüge als sonstige Bezüge mit festen Steuersätzen
    besteuern (§ 77 Abs 4a), ausgenommen die Fälle des § 77 Abs 4a Z 1 lit a bis j: Mit festen Sätzen darf besteuert werden, was zusammen mit dem schon fest besteuerten
    Betrag ein Sechstel nicht übersteigt, oder was unter eine Ausnahme fällt.
    @key p67/abs2/satz6 -/
def festBesteuerbar (laufendImJahrCent bereitsFestCent neuCent : Nat) (ausnahmeParagraph77Abs4a : Bool) : Bool :=
  ausnahmeParagraph77Abs4a || decide (bereitsFestCent + neuCent ≤ laufendImJahrCent / 6)

/-- Beidseitige Grenzfälle: Bei 12 000 Euro laufenden Bezügen sind 2 000 Euro zulässig, 2 000,01 Euro nicht, mit Ausnahme doch; ein schon verbrauchter Anteil zählt mit. -/
theorem fest_besteuerbar_grenzen :
    festBesteuerbar 1200000 0 200000 false = true ∧ festBesteuerbar 1200000 0 200001 false = false ∧
    festBesteuerbar 1200000 0 200001 true = true ∧ festBesteuerbar 1200000 150000 50000 false = true ∧
    festBesteuerbar 1200000 150000 50001 false = false := by
  decide

/-! ## Abs 3: Abfertigungen -/

/-- Die Rechtsgrundlage einer Abfertigung (Abs 3 Satz 3 Strichliste und Schlussteil Satz 2). -/
inductive Abfertigungsgrundlage where
  /-- Gesetzliche Vorschriften. -/
  | gesetzlicheVorschriften
  /-- Dienstordnungen von Gebietskörperschaften. -/
  | dienstordnungGebietskoerperschaft
  /-- Aufsichtsbehördlich genehmigte Dienst(Besoldungs)ordnungen der Körperschaften des öffentlichen Rechts. -/
  | genehmigteDienstordnung
  /-- Ein Kollektivvertrag. -/
  | kollektivvertrag
  /-- Die für Bedienstete des Österreichischen Gewerkschaftsbundes geltende Arbeitsordnung. -/
  | arbeitsordnungOegb
  /-- Bezüge und Entschädigungen nach § 14 des Bezügegesetzes und gleichartige landesgesetzliche. -/
  | bezuegegesetz
  /-- Bezüge und Entschädigungen nach § 5 des Verfassungsgerichtshofgesetzes. -/
  | verfassungsgerichtshofgesetz
  /-- Abfertigungen der Urlaubs- und Abfertigungskasse nach dem BUAG. -/
  | buagKasse
  /-- Eine andere Grundlage (zum Beispiel Einzelvertrag, freiwillige Abfertigung). -/
  | andere
  deriving DecidableEq, Repr

/-- § 67 Abs 3 Satz 3 und Schlussteil: Eine Abfertigung im Sinne des Abs 3 ist die einmalige Entschädigung durch den Arbeitgeber bei Auflösung des Dienstverhältnisses auf Grund
    der fünf genannten Grundlagen; für die drei weiteren Grundlagen (Bezügegesetz, VfGHG, BUAG) sind die Bestimmungen ebenfalls anzuwenden. Bei einer anderen Grundlage sagt Abs 3 nichts (`none`).
    @key p67/abs3/satz3
    @key p67/abs3/strich1
    @key p67/abs3/strich2
    @key p67/abs3/strich3
    @key p67/abs3/strich4
    @key p67/abs3/strich5
    @key p67/abs3/s1/satz1
    @key p67/abs3/s1/satz2
    @key p67/abs3/strich6
    @key p67/abs3/strich7
    @key p67/abs3/strich8
    @key p67/abs3/s2/satz1 -/
def faelltUnterAbs3 (aufloesungDesDienstverhaeltnisses einmaligeEntschaedigungDurchArbeitgeber : Bool)
    (g : Abfertigungsgrundlage) : Option Bool :=
  match g with
  | .gesetzlicheVorschriften | .dienstordnungGebietskoerperschaft | .genehmigteDienstordnung | .kollektivvertrag | .arbeitsordnungOegb =>
    some (aufloesungDesDienstverhaeltnisses && einmaligeEntschaedigungDurchArbeitgeber)
  | .bezuegegesetz | .verfassungsgerichtshofgesetz | .buagKasse => some true
  | .andere => none

/-- Alle neun Grundlagen: Bei den fünf ersten braucht es Auflösung und einmalige Entschädigung, bei den drei weiteren gilt Abs 3 stets, bei „anderer“ ist es nicht geregelt. -/
theorem abs3_grundlagen :
    faelltUnterAbs3 true true .gesetzlicheVorschriften = some true ∧ faelltUnterAbs3 false true .gesetzlicheVorschriften = some false ∧
    faelltUnterAbs3 true false .dienstordnungGebietskoerperschaft = some false ∧ faelltUnterAbs3 true true .genehmigteDienstordnung = some true ∧
    faelltUnterAbs3 true true .kollektivvertrag = some true ∧ faelltUnterAbs3 false false .arbeitsordnungOegb = some false ∧
    faelltUnterAbs3 false false .bezuegegesetz = some true ∧ faelltUnterAbs3 false false .verfassungsgerichtshofgesetz = some true ∧
    faelltUnterAbs3 false false .buagKasse = some true ∧ faelltUnterAbs3 true true .andere = none := by
  decide

/-- Wohin eine Abfertigung oder ein Kapitalbetrag übertragen wird (Abs 3 Schlussteil Satz 3). -/
inductive Uebertragung where
  | keine
  /-- An ein Versicherungsunternehmen zur Rentenauszahlung. -/
  | versicherungRente
  /-- An ein Kreditinstitut zum ausschließlichen Erwerb von Anteilen an einem prämienbegünstigten Pensionsinvestmentfonds. -/
  | pensionsinvestmentfonds
  /-- An eine Pensionskasse. -/
  | pensionskasse
  /-- An eine Einrichtung der zusätzlichen Pensionsversicherung nach § 479 ASVG. -/
  | zusaetzlichePensionsversicherung
  deriving DecidableEq, Repr

/-- § 67 Abs 3 Schlussteil Satz 3: Wird der Abfertigungsbetrag oder der Kapitalbetrag an eine der genannten Einrichtungen übertragen, fällt keine Lohnsteuer an; sonst bleibt die Steuer.
    @key p67/abs3/s2/satz3 -/
def steuerBeiUebertragung (steuerCent : Nat) (u : Uebertragung) : Nat :=
  match u with
  | .keine => steuerCent
  | _ => 0

/-- § 67 Abs 3 Schlussteil Satz 4: Die Kapitalabfertigung angefallener Renten unterliegt einer Lohnsteuer von 6 %.
    @key p67/abs3/s2/satz4 -/
def kapitalabfertigungRentenCent (kapitalCent : Nat) : Nat := sechsProzentCent kapitalCent

/-- Das Behandlungsergebnis nach Abs 3 Schlussteil Satz 5 und anderen Stellen. -/
inductive Behandlung where
  | sechsProzent
  | wieLaufenderBezug
  deriving DecidableEq, Repr

/-- § 67 Abs 3 Schlussteil Satz 5: Zusätzliche Abfertigungszahlungen für Zeiträume, für die ein Anspruch gegenüber einer BV-Kasse besteht, sind nach Abs 10 zu versteuern
    (wie ein laufender Bezug). Für andere Zeiträume sagt der Satz nichts (`none`).
    @key p67/abs3/s2/satz5 -/
def zusatzAbfertigungBehandlung (fuerZeitraumMitBvKassenAnspruch : Bool) : Option Behandlung :=
  if fuerZeitraumMitBvKassenAnspruch then some .wieLaufenderBezug else none

/-- Übertragungen heben die Steuer auf, jede der vier Einrichtungen; die Rentenkapitalabfertigung trägt 6 %; zusätzliche Zahlungen gehen nach Abs 10. -/
theorem abs3_schlussteil_beispiele :
    steuerBeiUebertragung 6000 .keine = 6000 ∧ steuerBeiUebertragung 6000 .versicherungRente = 0 ∧
    steuerBeiUebertragung 6000 .pensionsinvestmentfonds = 0 ∧ steuerBeiUebertragung 6000 .pensionskasse = 0 ∧
    steuerBeiUebertragung 6000 .zusaetzlichePensionsversicherung = 0 ∧
    kapitalabfertigungRentenCent 100000 = 6000 ∧ zusatzAbfertigungBehandlung true = some .wieLaufenderBezug ∧
    zusatzAbfertigungBehandlung false = none := by
  decide

/-! ## Abs 4: Abfertigungen von Witwer- und Witwenpensionen -/

/-- Die Fälle des Abs 4. -/
inductive Witwenfall where
  /-- Abfertigung einer Witwer- oder Witwenpension wegen Wiederverehelichung nach bundes- oder landesgesetzlichen Vorschriften (Satz 1). -/
  | abfertigungWiederverehelichung
  /-- Ablösung einer solchen Pension nach bundes- oder landesgesetzlichen Vorschriften oder nach Satzungen der Kammern der selbständig Erwerbstätigen (Strich 1). -/
  | abloesung
  /-- Abfindung nach § 269 ASVG oder vergleichbare Abfindung an Hinterbliebene (Strich 2). -/
  | abfindungHinterbliebene
  /-- Ein anderer Fall. -/
  | andere
  deriving DecidableEq, Repr

/-- § 67 Abs 4 Satz 1 und Satz 3: Die vervielfachende Regel gilt für die Abfertigung bei Wiederverehelichung und für die Ablösung und die Abfindungen der beiden Striche; sonst sagt
    Abs 4 nichts (`none`).
    @key p67/abs4/satz3
    @key p67/abs4/strich1
    @key p67/abs4/strich2 -/
def faelltUnterAbs4 (f : Witwenfall) : Option Bool :=
  match f with
  | .andere => none
  | _ => some true

/-- § 67 Abs 4 Satz 1 und 2: Die Lohnsteuer ist die tarifmäßige Lohnsteuer der letzten laufenden Witwer- oder Witwenpension mal dem Mehrfachen, bei 6 % mindestens 6 % der Abfertigung (wie
    Abs 3, `Sonderzahlungen.abfertigungAltCent`).
    @key p67/abs4/satz1
    @key p67/abs4/satz2 -/
def witwenabfertigungCent (tarifLohnsteuerLetztePensionCent mehrfaches abfertigungCent : Nat) : Nat :=
  Sonderzahlungen.abfertigungAltCent tarifLohnsteuerLetztePensionCent mehrfaches abfertigungCent

/-- Die Vervielfachung und die Mindeststeuer von 6 %: Pension mit 100 Euro Lohnsteuer mal 6 gleich 600 Euro gegen 6 % von 5 000 Euro (300 Euro): 600 Euro; bei 20 Euro mal 6 (120 Euro)
    gegen 6 % von 5 000 Euro (300 Euro): 300 Euro. -/
theorem witwenabfertigung_beispiele :
    witwenabfertigungCent 10000 6 500000 = 60000 ∧ witwenabfertigungCent 2000 6 500000 = 30000 ∧
    faelltUnterAbs4 .abfertigungWiederverehelichung = some true ∧ faelltUnterAbs4 .abloesung = some true ∧
    faelltUnterAbs4 .abfindungHinterbliebene = some true ∧ faelltUnterAbs4 .andere = none := by
  decide

/-! ## Abs 5: Bauarbeiter-Urlaubs- und Abfertigungsgesetz -/

/-- § 67 Abs 5 erster Teilstrich: Von dem Urlaubsentgelt, der Urlaubsersatzleistung oder der Abfindung nach §§ 8 bis 10 BUAG und den Überbrückungsabgeltungen nach § 13m Abs 1 und 3 BUAG ist
    die Hälfte als sonstiger Bezug zu behandeln: Cent, abgerundet.
    @key p67/abs5/satz1
    @key p67/abs5/strich1 -/
def buagSonstigerBezugCent (betragCent : Nat) : Nat := betragCent / 2

/-- Die Steuer darauf: 6 %. -/
def buagSteuerCent (betragCent : Nat) : Nat := sechsProzentCent (buagSonstigerBezugCent betragCent)

/-- Die Zerlegung der weiteren sonstigen Bezüge nach dem zweiten Teilstrich. -/
structure ZwoelftelZerlegung where
  /-- Innerhalb des Zwölftels: nach Abs 1 und 2 zu besteuern. -/
  innerhalbCent : Nat
  /-- Übersteigend: dem laufenden Bezug des Lohnzahlungszeitraums zuzurechnen. -/
  uebersteigendCent : Nat
  deriving DecidableEq, Repr

/-- § 67 Abs 5 zweiter Teilstrich: Weitere sonstige Bezüge sind abweichend von Abs 2 insoweit nach Abs 1 und 2 zu besteuern, als sie (vor Abzug der Beiträge nach Abs 12) innerhalb des
    Kalenderjahres ein Zwölftel der zugeflossenen, auf das Kalenderjahr umgerechneten laufenden Bezüge nicht übersteigen; der Rest ist dem laufenden Bezug zuzurechnen. `bereitsCent` sind die schon in
    diesem Kalenderjahr so besteuerten weiteren Bezüge.
    @key p67/abs5/strich2/satz1
    @key p67/abs5/strich2/satz2 -/
def buagWeitere (bereitsCent neuCent laufendJahrCent : Nat) : ZwoelftelZerlegung :=
  let freiRaum := laufendJahrCent / 12 - bereitsCent
  { innerhalbCent := min neuCent freiRaum, uebersteigendCent := neuCent - min neuCent freiRaum }

/-- Beispiele: Hälfte von 3 001 Cent ist 1 500; Steuer auf 10 000 Cent: 5 000 Cent halb, 300 Cent Steuer; ein Zwölftel von 24 000 Euro sind 2 000 Euro: genau 2 000 Euro innerhalb, 2 000,01 Euro nicht. -/
theorem buag_beispiele :
    buagSonstigerBezugCent 3001 = 1500 ∧ buagSteuerCent 10000 = 300 ∧
    buagWeitere 0 200000 2400000 = { innerhalbCent := 200000, uebersteigendCent := 0 } ∧
    buagWeitere 0 200001 2400000 = { innerhalbCent := 200000, uebersteigendCent := 1 } ∧
    buagWeitere 150000 100000 2400000 = { innerhalbCent := 50000, uebersteigendCent := 50000 } ∧
    buagWeitere 250000 100 2400000 = { innerhalbCent := 0, uebersteigendCent := 100 } := by
  decide

/-! ## Abs 6: Bezüge bei oder nach Beendigung (Z 4 bis 7) -/

/-- § 67 Abs 6 Satz 1 (Eingangssatz): Der Anwendungsbereich: sonstige Bezüge bei oder nach Beendigung des Dienstverhältnisses, ausgenommen von BV-Kassen ausbezahlte Abfertigungen und Zahlungen
    für den Verzicht auf Arbeitsleistung für künftige Lohnzahlungszeiträume. (Derselbe Schlüssel `abs6/satz1` bezeichnet in der RIS-Gliederung auch die Zeile „Anm.: Abs. 7 aufgehoben“.)
    @key p67/abs6/satz1 -/
def abs6Anwendbar (beiOderNachBeendigung bvKassenAbfertigung verzichtAufArbeitsleistungKuenftig : Bool) : Bool :=
  beiOderNachBeendigung && !bvKassenAbfertigung && !verzichtAufArbeitsleistungKuenftig

/-- Z 7: Die Bestimmungen gelten nur für Zeiträume, für die keine Anwartschaften gegenüber einer BV-Kasse bestehen.
    @key p67/abs6/z7 -/
def abs6GiltFuerZeitraum (anwartschaftBvKasse : Bool) : Bool := !anwartschaftBvKasse

/-- Die Aufteilung nach Z 1 bis 3 (begünstigtes Ausmaß) und Z 6 (Rest wie ein laufender Bezug). -/
structure Abs6Aufteilung where
  /-- Mit 6 % zu besteuern (Z 1 und 2). -/
  sechsProzentBasisCent : Nat
  /-- Darüber hinaus: wie ein laufender Bezug im Zeitpunkt des Zufließens nach dem Lohnsteuertarif des Kalendermonats (Z 6). -/
  wieLaufenderCent : Nat
  deriving DecidableEq, Repr

/-- Die Art des Bezugs nach Abs 6 Eingangssatz: freiwillige Abfertigung oder Abfindung (Z 2 gilt nur für freiwillige Abfertigungen). -/
inductive Abs6Art where
  | freiwilligeAbfertigung
  | abfindung
  deriving DecidableEq, Repr

/-- § 67 Abs 6 Z 1 und Z 2 Satz 1: Das begünstigte Ausmaß. Nach Z 1 gilt für alle Bezüge des Eingangssatzes ein Viertel der laufenden Bezüge der letzten zwölf Monate, höchstens das Neunfache der Höchstbeitragsgrundlage;
    „über das Ausmaß der Z 1 hinaus“ kommt bei freiwilligen Abfertigungen der Dienstzeit-Betrag der Z 2 dazu (`Sonderzahlungen.beguenstigtCent`), bei Abfindungen nicht (die Stellen-Schlüssel stehen bei `Sonderzahlungen.beguenstigtCent`). -/
def abs6Beguenstigt (art : Abs6Art) (hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent : Nat) : Nat :=
  match art with
  | .freiwilligeAbfertigung => Sonderzahlungen.beguenstigtCent hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent
  | .abfindung => min (laufend12Cent / 4) (9 * hbgMonatCent)

/-- Bei Abfindungen zählt nur Z 1: Das ist das begünstigte Ausmaß einer Abfertigung ohne Dienstzeit-Betrag (Dienstzeit 0, nichts erhalten). -/
theorem abfindung_nur_z1 (h l : Nat) : abs6Beguenstigt .abfindung h l 0 0 = Sonderzahlungen.beguenstigtCent h l 0 0 := by
  unfold abs6Beguenstigt Sonderzahlungen.beguenstigtCent
  have : Sonderzahlungen.dienstzeitZwoelftel 0 = 0 := by decide
  simp [this]

/-- § 67 Abs 6 Z 5 und 6: Der Betrag bis zum begünstigten Ausmaß wird mit 6 % besteuert, ohne dass Abs 2 (Jahressechstel) ihn begrenzt; was darüber liegt, ist wie ein
    laufender Bezug zu besteuern.
    @key p67/abs6/z5
    @key p67/abs6/z6 -/
def abs6Aufteilung (art : Abs6Art) (hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent betragCent : Nat) : Abs6Aufteilung :=
  let g := abs6Beguenstigt art hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent
  { sechsProzentBasisCent := min betragCent g, wieLaufenderCent := betragCent - min betragCent g }

/-- Die 6 % auf den begünstigten Teil in Cent. -/
def abs6SteuerCent (art : Abs6Art) (hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent betragCent : Nat) : Nat :=
  sechsProzentCent (abs6Aufteilung art hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent betragCent).sechsProzentBasisCent

/-- Beispiele zu Z 1, 2, 5 bis 7 und zum Eingangssatz: Laufende Bezüge 42 000 Euro, 12 Dienstjahre, Höchstbeitragsgrundlage 6 000 Euro. Eine freiwillige Abfertigung hat 24 500 Euro begünstigt (Z 1 und Z 2), eine
    Abfindung nur 10 500 Euro (Z 1); bei 30 000 Euro Betrag wird geteilt; die Bedingungen des Eingangssatzes. -/
theorem abs6_beispiele :
    abs6Aufteilung .freiwilligeAbfertigung 600000 4200000 12 0 1000000 = { sechsProzentBasisCent := 1000000, wieLaufenderCent := 0 } ∧
    abs6Aufteilung .freiwilligeAbfertigung 600000 4200000 12 0 3000000 = { sechsProzentBasisCent := 2450000, wieLaufenderCent := 550000 } ∧
    abs6Aufteilung .abfindung 600000 4200000 12 0 3000000 = { sechsProzentBasisCent := 1050000, wieLaufenderCent := 1950000 } ∧
    abs6Aufteilung .abfindung 600000 4200000 12 0 500000 = { sechsProzentBasisCent := 500000, wieLaufenderCent := 0 } ∧
    abs6SteuerCent .freiwilligeAbfertigung 600000 4200000 12 0 3000000 = 147000 ∧
    abs6SteuerCent .abfindung 600000 4200000 12 0 3000000 = 63000 ∧
    abs6Beguenstigt .abfindung 100000 4200000 12 0 = 900000 ∧
    abs6Anwendbar true false false = true ∧ abs6Anwendbar false false false = false ∧
    abs6Anwendbar true true false = false ∧ abs6Anwendbar true false true = false ∧
    abs6GiltFuerZeitraum false = true ∧ abs6GiltFuerZeitraum true = false := by
  decide

/-! ## Abs 8: Vergleichssummen, Kündigungsentschädigungen, Nachzahlungen und mehr -/

/-- Die Zerlegung eines Bezugs in ein steuerfreies Fünftel und den Rest nach Abs 10. -/
structure FuenftelZerlegung where
  /-- Steuerfrei zu belassen. -/
  steuerfreiCent : Nat
  /-- Nach Abs 10 im Kalendermonat der Zahlung zu erfassen (nach Abzug der Beiträge und des steuerfreien Fünftels). -/
  tarifBasisCent : Nat
  deriving DecidableEq, Repr

/-- Das Fünftel nach Abzug der Beiträge (nach § 62 Z 3, 4 und 5), höchstens ein Fünftel des Neunfachen der monatlichen Höchstbeitragsgrundlage, falls eine Obergrenze gilt. -/
def fuenftel (betragCent svAbzugCent : Nat) (hoechstbeitragsgrundlageMonatCent : Option Nat) : FuenftelZerlegung :=
  let nachSv := betragCent - svAbzugCent
  let frei :=
    match hoechstbeitragsgrundlageMonatCent with
    | none => nachSv / 5
    | some h => min (nachSv / 5) (9 * h / 5)
  { steuerfreiCent := frei, tarifBasisCent := nachSv - frei }

/-- § 67 Abs 8 lit a Satz 1 und 2: Vergleichssummen (soweit nicht nach Abs 3, 6 oder lit a Satz 3 fest besteuert) sind gemäß Abs 10 im Kalendermonat der Zahlung zu erfassen; nach
    Abzug der Beiträge ist ein Fünftel steuerfrei zu belassen, höchstens ein Fünftel des Neunfachen der monatlichen Höchstbeitragsgrundlage; Abs 2 ist nicht anzuwenden.
    @key p67/abs8/satz1
    @key p67/abs8/lita/satz1
    @key p67/abs8/lita/satz2 -/
def vergleichssumme (betragCent svAbzugCent hoechstbeitragsgrundlageMonatCent : Nat) : FuenftelZerlegung :=
  fuenftel betragCent svAbzugCent (some hoechstbeitragsgrundlageMonatCent)

/-- § 67 Abs 8 lit b: Kündigungsentschädigungen: wie lit a Satz 2 (ein Fünftel steuerfrei, höchstens ein Fünftel des Neunfachen der Höchstbeitragsgrundlage), Rest nach Abs 10.
    @key p67/abs8/litb/satz1
    @key p67/abs8/litb/satz2 -/
def kuendigungsentschaedigung (betragCent svAbzugCent hoechstbeitragsgrundlageMonatCent : Nat) : FuenftelZerlegung :=
  fuenftel betragCent svAbzugCent (some hoechstbeitragsgrundlageMonatCent)

/-- § 67 Abs 8 lit c Satz 1 und 2: Nachzahlungen für abgelaufene Kalenderjahre (ohne willkürliche Verschiebung, soweit nicht nach Abs 3 oder 6 fest besteuert; diese Voraussetzungen prüft `nachzahlungsweg`, hier ist nur die Zerlegung): nach Abzug der Beiträge ein Fünftel
    steuerfrei (ohne Obergrenze), Rest nach Abs 10 im Kalendermonat der Zahlung.
    @key p67/abs8/litc/satz1
    @key p67/abs8/litc/satz2 -/
def nachzahlung (betragCent svAbzugCent : Nat) : FuenftelZerlegung := fuenftel betragCent svAbzugCent none

/-- § 67 Abs 8 lit a Satz 3: Fallen Vergleichssummen bei oder nach Beendigung an und werden sie für Zeiträume mit BV-Kassen-Anwartschaft ausbezahlt, sind sie bis 7 500 Euro mit 6 % zu versteuern
    (Abs 2 nicht anzuwenden). Was darüber liegt, regelt der Satz nicht (`uebrigCent`, siehe Befunde).
    @key p67/abs8/lita/satz3 -/
def vergleichssummeBvKasse (betragCent : Nat) : Nat × Nat := (min betragCent 750000, betragCent - min betragCent 750000)

/-- Beispiele zum Fünftel: Vergleichssumme 10 000 Euro, 1 000 Euro Beiträge, Höchstbeitragsgrundlage 6 000 Euro: nach Beiträgen 9 000 Euro, Fünftel 1 800 Euro (unter dem
    Deckel 10 800 Euro); bei 60 000 Euro Betrag Deckel 10 800 Euro statt 12 000 Euro; Nachzahlung ohne Deckel; Vergleichssumme BV-Kasse bis 7 500 Euro. -/
theorem fuenftel_beispiele :
    vergleichssumme 1000000 100000 600000 = { steuerfreiCent := 180000, tarifBasisCent := 720000 } ∧
    vergleichssumme 6000000 0 600000 = { steuerfreiCent := 1080000, tarifBasisCent := 4920000 } ∧
    kuendigungsentschaedigung 6000000 0 600000 = { steuerfreiCent := 1080000, tarifBasisCent := 4920000 } ∧
    nachzahlung 6000000 0 = { steuerfreiCent := 1200000, tarifBasisCent := 4800000 } ∧
    nachzahlung 1000000 100000 = { steuerfreiCent := 180000, tarifBasisCent := 720000 } ∧
    vergleichssummeBvKasse 750000 = (750000, 0) ∧ vergleichssummeBvKasse 750001 = (750000, 1) ∧
    vergleichssummeBvKasse 100000 = (100000, 0) := by
  decide

/-- Wie eine Nachzahlung zu behandeln ist (lit c). -/
inductive Nachzahlungsweg where
  /-- Satz 3: Die Lohnsteuer ist durch Aufrollen der in Betracht kommenden Lohnzahlungszeiträume zu berechnen. -/
  | aufrollen
  /-- Satz 1 und 2: im Kalendermonat der Zahlung nach Abs 10, mit dem steuerfreien Fünftel. -/
  | monatDerZahlung
  /-- lit c regelt den Fall nicht (zum Beispiel Nachzahlung für ein abgelaufenes Jahr mit willkürlicher Verschiebung): Abs 10 oder anderes, der Text sagt es nicht. -/
  | nichtGeregelt
  /-- Das Merkmal „willkürlich“ ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Nachzahlungsweg := Verfeinerbar.flach Nachzahlungsweg.offen

/-- § 67 Abs 8 lit c Satz 1 bis 3: Betrifft die Nachzahlung laufenden Arbeitslohn für das laufende Kalenderjahr, ist aufzurollen (Satz 3); eine Nachzahlung für abgelaufene Kalenderjahre ohne willkürliche
    Verschiebung wird im Kalendermonat der Zahlung erfasst (Satz 1 und 2). „Willkürlich“ ist ein unbestimmter Rechtsbegriff (`Wertung`, Voreinstellung `.offen`); bei feststehender Willkür und für alles andere schweigt lit c.
    @key p67/abs8/litc/satz3 -/
def nachzahlungsweg (betrifftLaufendenLohnDesLaufendenJahres fuerAbgelaufenesJahr : Bool) (willkuerlicheVerschiebung : Wertung := .offen) : Nachzahlungsweg :=
  if betrifftLaufendenLohnDesLaufendenJahres then .aufrollen
  else if fuerAbgelaufenesJahr then
    match willkuerlicheVerschiebung with
    | .nein => .monatDerZahlung
    | .ja => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-- **Monotonie:** Wird „willkürlich“ entschieden, ändert das ein bereits entschiedenes Ergebnis nicht. -/
theorem nachzahlungsweg_monoton (a b : Bool) :
    Monoton (fun w : Wertung => nachzahlungsweg a b w) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change nachzahlungsweg a b w = Nachzahlungsweg.offen ∨ nachzahlungsweg a b w = nachzahlungsweg a b w'
  rcases h' with rfl | rfl
  · cases a <;> cases b <;> simp [nachzahlungsweg]
  · right; rfl

/-- Die Art des Bezugs bei Ersatzleistungen (lit d). -/
inductive Lohnart where
  | laufenderArbeitslohn
  | sonstigerBezug
  deriving DecidableEq, Repr

/-- § 67 Abs 8 lit d: Ersatzleistungen für nicht verbrauchten Urlaub sind, soweit sie laufenden Arbeitslohn betreffen, als laufender Arbeitslohn, soweit sie sonstige Bezüge betreffen, als sonstiger
    Bezug im Kalendermonat der Zahlung zu erfassen: Die Einordnung folgt dem Bezug, den die Ersatzleistung betrifft.
    @key p67/abs8/litd -/
def ersatzleistungEinordnung (betrifftLaufendenArbeitslohn : Bool) : Lohnart :=
  if betrifftLaufendenArbeitslohn then .laufenderArbeitslohn else .sonstigerBezug

/-- Die beiden Wege nach lit c Satz 3 und die beiden Einordnungen nach lit d. -/
theorem ersatzleistung_nachzahlung_beispiele :
    nachzahlungsweg true true = .aufrollen ∧ nachzahlungsweg true false .nein = .aufrollen ∧
    nachzahlungsweg false true .nein = .monatDerZahlung ∧ nachzahlungsweg false true .ja = .nichtGeregelt ∧
    nachzahlungsweg false true = .offen ∧ nachzahlungsweg false false .nein = .nichtGeregelt ∧
    ersatzleistungEinordnung true = .laufenderArbeitslohn ∧ ersatzleistungEinordnung false = .sonstigerBezug := by
  decide

/-- Der halbe Steuersatz der lit e und f: Steuersatz = Lohnsteuer des Monatsanteils (ein Zwölftel des Bezugs) durch den Monatsanteil (Lesart: gleichmäßige Verteilung auf zwölf Monate); davon die Hälfte
    auf den ganzen Bezug (abgerundet). Ist der Monatsanteil null, ist die Steuer null.
    @key p67/abs9/satz3 -/
def halberSteuersatzSteuerCent (t : Tarif.Tarif) (betragCent : Nat) : Nat :=
  let monatsanteil := betragCent / 12
  match Lohnsteuertarif.lohnsteuerCent t (.monate 1) monatsanteil 0 0 0 with
  | none => 0
  | some l => if monatsanteil = 0 then 0 else (Int.toNat l) * betragCent / (2 * monatsanteil)

/-- § 67 Abs 8 lit e: Zahlungen für Pensionsabfindungen, deren Barwert den Betrag nach § 1 Abs 2 Z 1 PKG (Parameter) nicht übersteigt, sind mit der Hälfte des Steuersatzes zu versteuern,
    der sich bei gleichmäßiger Verteilung auf die Monate des Kalenderjahres als Lohnzahlungszeitraum ergibt.
    @key p67/abs8/lite -/
def pensionsabfindungSteuerCent (t : Tarif.Tarif) (barwertCent grenzeCent betragCent : Nat) : Option Nat :=
  if barwertCent ≤ grenzeCent then some (halberSteuersatzSteuerCent t betragCent) else none

/-- Die Aufteilung der Sozialplan-Bezüge nach lit f: bis 22 000 Euro mit dem halben Steuersatz, der Rest (`uebrigCent`) ohne Aussage dieses Satzes. -/
def sozialplanBasis (betragCent schonNachAbs6Cent : Nat) : Nat × Nat :=
  (min (betragCent - schonNachAbs6Cent) 2200000, betragCent - schonNachAbs6Cent - min (betragCent - schonNachAbs6Cent) 2200000)

/-- § 67 Abs 8 lit f: Bezüge aus Sozialplänen als Folge von Betriebsänderungen sind, soweit sie nicht nach Abs 6 mit 6 % zu versteuern sind, bis 22 000 Euro mit der Hälfte des Steuersatzes bei gleichmäßiger Verteilung
    auf die Monate zu versteuern; die Steuer auf den begünstigten Teil.
    @key p67/abs8/litf -/
def sozialplanSteuerCent (t : Tarif.Tarif) (betragCent schonNachAbs6Cent : Nat) : Nat :=
  halberSteuersatzSteuerCent t (sozialplanBasis betragCent schonNachAbs6Cent).1

/-- Beispiele: Ein Bezug von 12 000 Euro (Monatsanteil 1 000 Euro, im Jahr 12 000 Euro unter der Steuergrenze 2026): Steuer 0; ein Bezug von 48 000 Euro (Monatsanteil 4 000 Euro, Jahr 48 000 Euro): die Hälfte des Satzes
    des Monats; Pensionsabfindung über der Grenze: nicht geregelt; Sozialplan: 22 000 Euro begünstigt, 3 000 Euro darüber. -/
theorem halber_satz_beispiele :
    halberSteuersatzSteuerCent Tarif.tarif2026 1200000 = 0 ∧ halberSteuersatzSteuerCent Tarif.tarif2026 0 = 0 ∧
    pensionsabfindungSteuerCent Tarif.tarif2026 100 100 1200000 = some 0 ∧ pensionsabfindungSteuerCent Tarif.tarif2026 101 100 1200000 = none ∧
    sozialplanBasis 2500000 0 = (2200000, 300000) ∧ sozialplanBasis 2500000 400000 = (2100000, 0) ∧
    sozialplanBasis 100000 0 = (100000, 0) := by
  decide

/-- Die Ergebnisse der Insolvenz-Nachzahlungen nach lit g. -/
structure InsolvenzErgebnis where
  /-- Satz 1: Bemessung der 6 % für Nachzahlungen, die Bezüge nach Abs 3, 6 oder 8 lit e oder f betreffen. -/
  sechsProzentBasisCent : Nat
  /-- Satz 2: Das steuerfreie Fünftel der übrigen Nachzahlungen. -/
  steuerfreiesFuenftelCent : Nat
  /-- Satz 3: Steuerfrei bleibende Nachzahlungen für Bezüge nach § 3 Abs 1 Z 10. -/
  steuerfreiNachParagraph3Z10Cent : Nat
  /-- Satz 4: Der verbleibende Betrag, als laufender Bezug mit einer vorläufigen laufenden Lohnsteuer zu versteuern. -/
  vorlaeufigBasisCent : Nat
  /-- Die vorläufige Lohnsteuer von 15 % darauf in Cent (abgerundet). -/
  vorlaeufigeLohnsteuerCent : Nat
  deriving DecidableEq, Repr

/-- § 67 Abs 8 lit g: Nachzahlungen in einem Insolvenzverfahren: soweit sie Bezüge nach Abs 3, 6 oder 8 lit e oder f betreffen, 6 %; von den übrigen nach Abzug der Beiträge ein Fünftel steuerfrei; Nachzahlungen
    für Bezüge nach § 3 Abs 1 Z 10 behalten ihre Steuerfreiheit (kein Fünftel); der verbleibende Betrag ist als laufender Bezug mit einer vorläufigen Lohnsteuer von 15 % zu versteuern.
    @key p67/abs8/litg/satz1
    @key p67/abs8/litg/satz2
    @key p67/abs8/litg/satz3
    @key p67/abs8/litg/satz4 -/
def insolvenzNachzahlung (bezuegeNachAbs3Abs6Abs8efCent uebrigeCent svAbzugUebrigeCent paragraph3Z10Cent : Nat) : InsolvenzErgebnis :=
  let z := fuenftel uebrigeCent svAbzugUebrigeCent none
  { sechsProzentBasisCent := bezuegeNachAbs3Abs6Abs8efCent
    steuerfreiesFuenftelCent := z.steuerfreiCent
    steuerfreiNachParagraph3Z10Cent := paragraph3Z10Cent
    vorlaeufigBasisCent := z.tarifBasisCent
    vorlaeufigeLohnsteuerCent := 15 * z.tarifBasisCent / 100 }

/-- Beispiel: 1 000 Euro Bezüge nach Abs 6, übrige Nachzahlung 5 000 Euro bei 500 Euro Beiträgen (Fünftel 900 Euro, Rest 3 600 Euro, vorläufig 15 % gleich 540 Euro), 200 Euro nach § 3 Abs 1 Z 10 steuerfrei. -/
theorem insolvenz_beispiel :
    insolvenzNachzahlung 100000 500000 50000 20000 =
      { sechsProzentBasisCent := 100000, steuerfreiesFuenftelCent := 90000, steuerfreiNachParagraph3Z10Cent := 20000,
        vorlaeufigBasisCent := 360000, vorlaeufigeLohnsteuerCent := 54000 } := by
  decide

/-! ## Abs 9, 10 und 11: Veranlagung und Besteuerung wie ein laufender Bezug -/

/-- Die Besteuerungsarten sonstiger Bezüge. -/
inductive Besteuerung where
  /-- Feste Steuersätze nach Abs 1 (0 %, 6 %, 27 %, 35,75 %), nach Abs 5 erster Teilstrich und nach Abs 3, 6 und 8 mit 6 %. -/
  | festeSaetze
  /-- Die vervielfachte Tariflohnsteuer der Abs 3 und 4. -/
  | vervielfachteTariflohnsteuer
  /-- Die Tariflohnsteuer des Abs 8 lit e und f (halber Steuersatz). -/
  | halbeTariflohnsteuer
  /-- Wie ein laufender Bezug (Abs 10, Abs 8 lit a bis d, Abs 6 Z 6). -/
  | wieLaufenderBezug
  deriving DecidableEq, Repr

/-- § 67 Abs 9 Satz 3: Als fester Steuersatz gelten auch die vervielfachte Tariflohnsteuer der Abs 3 und 4 und die Tariflohnsteuer des Abs 8 lit e und f. -/
def festerSteuersatz (b : Besteuerung) : Bool :=
  match b with
  | .festeSaetze | .vervielfachteTariflohnsteuer | .halbeTariflohnsteuer => true
  | .wieLaufenderBezug => false

/-- § 67 Abs 9 Satz 1 und 2: Sonstige Bezüge, die mit festen Steuersätzen versteuert werden, bleiben bei der Veranlagung außer Betracht; § 41 Abs 4 ist zu beachten
    (Parameter: Der Vorbehalt greift; seine Wirkung steht in `Lohnsteuer`).
    @key p67/abs9/satz1
    @key p67/abs9/satz2 -/
def bleibtBeiVeranlagungAusserBetracht (b : Besteuerung) (paragraph41Abs4Greift : Bool) : Bool :=
  festerSteuersatz b && !paragraph41Abs4Greift

/-- Die festen Sätze, die vervielfachte und die halbe Tariflohnsteuer gelten als fest, die Besteuerung wie ein laufender Bezug nicht; der Vorbehalt des § 41 Abs 4 hebt das Außerbetrachtbleiben auf. -/
theorem fester_steuersatz_nach_satz3 :
    festerSteuersatz .festeSaetze = true ∧ festerSteuersatz .vervielfachteTariflohnsteuer = true ∧
    festerSteuersatz .halbeTariflohnsteuer = true ∧ festerSteuersatz .wieLaufenderBezug = false ∧
    bleibtBeiVeranlagungAusserBetracht .festeSaetze false = true ∧ bleibtBeiVeranlagungAusserBetracht .festeSaetze true = false ∧
    bleibtBeiVeranlagungAusserBetracht .wieLaufenderBezug false = false := by
  decide

/-- Die Art des Bezugs für das Jahressechstel (Abs 10 Satz 2). -/
inductive Bezugsklasse where
  | laufend
  | sonstigerMitFestenSaetzen
  | sonstigerNachAbs10
  deriving DecidableEq, Repr

/-- § 67 Abs 10 Satz 2: Bezüge nach Abs 10 erhöhen das Jahressechstel nicht: Zum Jahressechstel zählen nur die laufenden Bezüge (die Summe der bisher zugeflossenen laufenden Bezüge wächst
    nur durch laufende Bezüge).
    @key p67/abs10/satz2 -/
def laufendeBezuegeNachZufluss (bisherCent : Nat) (k : Bezugsklasse) (betragCent : Nat) : Nat :=
  match k with
  | .laufend => bisherCent + betragCent
  | .sonstigerMitFestenSaetzen | .sonstigerNachAbs10 => bisherCent

/-- Nur laufende Bezüge wachsen, sonstige nicht (auch die nach Abs 10 nicht). -/
theorem abs10_erhoeht_sechstel_nicht :
    laufendeBezuegeNachZufluss 1000 .laufend 200 = 1200 ∧ laufendeBezuegeNachZufluss 1000 .sonstigerNachAbs10 200 = 1000 ∧
    laufendeBezuegeNachZufluss 1000 .sonstigerMitFestenSaetzen 200 = 1000 := by
  decide

/-- § 67 Abs 11: Die Abs 1, 2, 6 und 8 sind auch bei der Veranlagung von Arbeitnehmern anzuwenden. Gesetzt ist die Nummer des Absatzes.
    @key p67/abs11 -/
def anwendbarBeiVeranlagung (absatz : Nat) : Bool := absatz == 1 || absatz == 2 || absatz == 6 || absatz == 8

/-- Die vier Absätze und die Randfälle (Abs 3, 4, 5, 10, 12). -/
theorem anwendbar_bei_veranlagung :
    anwendbarBeiVeranlagung 1 = true ∧ anwendbarBeiVeranlagung 2 = true ∧ anwendbarBeiVeranlagung 6 = true ∧
    anwendbarBeiVeranlagung 8 = true ∧ anwendbarBeiVeranlagung 3 = false ∧ anwendbarBeiVeranlagung 4 = false ∧
    anwendbarBeiVeranlagung 5 = false ∧ anwendbarBeiVeranlagung 10 = false ∧ anwendbarBeiVeranlagung 12 = false := by
  decide

/-- Rechenbeispiele mit Steuer: Ein 13. Gehalt von 2 000 Euro nach Abs 10 erhöht die Lohnsteuer des Kalendermonats von 191,08 Euro (Monatslohn 2 000 Euro) auf 887,27 Euro (4 000 Euro,
    hochgerechnet 48 000 Euro): Zusatz 696,19 Euro; mit Jahresbeträgen von 1 000 Euro und Absetzbeträgen von 50 Euro im Jahr wird Zusatz 300 Euro. Der halbe Steuersatz bei 48 000 Euro:
    Monatsanteil 4 000 Euro, Lohnsteuer 887,27 Euro, Satz 22,18 Prozent, halber Satz auf 48 000 Euro: 5 323,62 Euro; bei 24 000 Euro 1 146,48 Euro. Sozialplan: 22 000 Euro sind die Grenze,
    der schon nach Abs 6 versteuerte Teil zählt nicht doppelt. -/
theorem steuer_beispiele :
    zusatzLohnsteuer Tarif.tarif2026 200000 200000 0 0 = some 69619 ∧
    zusatzLohnsteuer Tarif.tarif2026 200000 100000 100000 5000 = some 30000 ∧
    zusatzLohnsteuer Tarif.tarif2026 200000 100000 1000000 300000 = some 23340 ∧
    zusatzLohnsteuer Tarif.tarif2026 200000 100000 300000 1000000 = some 29173 ∧
    halberSteuersatzSteuerCent Tarif.tarif2026 4800000 = 532362 ∧
    halberSteuersatzSteuerCent Tarif.tarif2026 2400000 = 114648 ∧
    halberSteuersatzSteuerCent Tarif.tarif2026 7221997 = 1024182 ∧ halberSteuersatzSteuerCent Tarif.tarif2026 7468897 = 1083438 ∧
    halberSteuersatzSteuerCent Tarif.tarif2026 7715797 = 1142694 ∧
    sozialplanSteuerCent Tarif.tarif2026 2000000 0 = 64608 ∧
    sozialplanSteuerCent Tarif.tarif2026 2000000 100000 = 54612 ∧
    sozialplanSteuerCent Tarif.tarif2026 4800000 0 = 84648 ∧
    abs6SteuerCent .freiwilligeAbfertigung 600000 4200000 12 0 1000000 = 60000 ∧ abs6SteuerCent .abfindung 600000 4200000 12 0 1000000 = 60000 := by
  decide

end AustrianLawLean.EStG.SonstigeBezuegeSteuersaetze
