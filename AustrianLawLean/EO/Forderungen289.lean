import AustrianLawLean.EO.Unterhaltsexekution
import AustrianLawLean.EO.Verteilung122
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Exekution auf Geldforderungen: Grundsatz, unpfändbare und beschränkt pfändbare Forderungen, Sonderzahlungen, Vorschüsse, Berechnungsgrundlage (§§ 289 bis 291 EO)

Wie die Exekution auf Geldforderungen geführt wird und wann ein Verwalter zu bestellen ist (§ 289), welche Forderungen unpfändbar (§ 290) und welche nur beschränkt pfändbar sind (§ 290a), der eigene Freibetrag der Sonderzahlungen (§ 290b), Vorschüsse, Darlehen und Nachzahlungen (§ 290c) und die Berechnungsgrundlage (§ 291). Das ältere Modul `Existenzminimum` rechnet die Freibeträge der §§ 291 und 291a schon (ohne Stellenschlüssel); dieses Modul ändert und kopiert es nicht, sondern rechnet über `Existenzminimum.berechnungsgrundlage`, `Existenzminimum.freibetrag`, `Existenzminimum.pfaendbar` und `Existenzminimum.allgemeinerGrundbetrag`, bei Unterhalt über `Unterhaltsexekution.freibetrag291b` und `Unterhaltsexekution.pfaendbar291b`, und bildet die Stellen mit Schlüsseln ab. Die Aufteilung des Freibetrags auf Teilzahlungen rechnet über `Verteilung122.tilgungNach125`, die Sichten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 289 (`NOR40233790`), § 290 (`NOR40233791`), § 290a (`NOR40234147`), § 290b (`NOR40041590`), § 290c (`NOR40234149`), § 291 (`NOR40041591`).

Zitierte Normen außerhalb der Fassung: EO § 125 Abs 2 (`NOR40237160`, in `Verteilung122`, über `Verteilung122.tilgungNach125`), § 291a (`NOR40233792`, in `Existenzminimum`), § 291b (`NOR40234151`, in `Unterhaltsexekution`), § 291d (`NOR40234153`, nur im Zitat, Tatsache), § 292 Abs 4 (`NOR40187912`, gerechnet in `mindestbetrag290c`), § 295 (`NOR40233801`, nur im Zitat, Tatsache), § 321 (`NOR40233841`, nur im Zitat, Tatsache); §§ 18 bis 20a KOVG nur im Rechtssatz RS0109675 (Tatsache).

Verweisziel des § 290c Abs 1 Satz 1: § 292 Abs 4 Satz 2 EO (`NOR40187912`): „Dem Verpflichteten hat jedoch von den Geldforderungen mindestens der halbe allgemeine Grundbetrag nach § 291a Abs. 1 oder § 291b Abs. 2 in Verbindung mit § 291a Abs. 1 zu verbleiben.“

Frühere Fassungen (Geltung nach RIS): § 289 regelte bis 30. 6. 2021 (zuletzt `NOR12038175`, ab 1. 7. 1996) den Rekurs gegen die Bewilligung der Verwahrung (‚Gegen Beschlüsse, durch die die Verwahrung bewilligt wird, ist kein Rekurs zulässig.‘); der Grundsatz der Exekution auf Geldforderungen ist erst seit 1. 7. 2021 dort. § 290 lautete in der am 11. 3. 1998 geltenden Fassung (`NOR12037741`) und von 1. 1. 2012 bis 30. 6. 2021 (`NOR40134794`) in Abs 2 und 3 wie heute. § 290a Abs 1 Z 11 lautete in der am 3. 9. 2008 geltenden Fassung (`NOR40099726`, ohne Z 5 lit g) und von 2. 1. 2017 bis 30. 6. 2021 (`NOR40187911`) wie heute. § 290b nannte in der am 16. 1. 1997 geltenden Fassung (`NOR12021218`) die im Mai und im Oktober bezogenen Renten und den Freibetrag ‚nach § 291a Abs. 1 Z 1 und Abs. 4 bis 7‘; die geltende Fassung gilt seit 1. 1. 2004. § 290c lautete von 1. 3. 1992 bis 30. 6. 2021 (`NOR12021219`) wie heute in alter Schreibung. § 291 lautete in der am 29. 8. 2001 geltenden Fassung (`NOR12021220`) in Abs 1 Z 1 bis 4 wie heute, ohne Z 1a und mit Schillingbeträgen in Abs 2; die geltende Fassung gilt seit 1. 1. 2004. § 292 Abs 4 nannte in der am 10. 7. 1997 geltenden Fassung (`NOR12021226`) feste Schillingbeträge.

Zitate:
* **§ 289 EO:**
  * § 289 Abs 1 Satz 1: „Die Exekution auf Geldforderungen des Verpflichteten erfolgt durch Pfändung und Überweisung an den betreibenden Gläubiger oder durch Pfändung und Einziehung durch den Verwalter.“
  * § 289 Abs 1 Satz 2: „Wenn das Gericht auf Antrag des betreibenden Gläubigers nichts anderes bestimmt, erfasst die Exekution auf Geldforderungen alle Forderungen des Verpflichteten, außer die nach § 321.“
  * § 289 Abs 2 Satz 1: „Es ist ein Verwalter zu bestellen, der – wenn es rechtzeitig möglich ist, unter Zuziehung des Verpflichteten – unverzüglich pfändbare Forderungen zu ermitteln hat.“
  * § 289 Abs 2 Satz 2: „Von der Bestellung ist abzusehen, wenn der betreibende Gläubiger Exekution nur“
  * § 289 Abs 2 Z 1: „auf einzelne im Antrag genannte Forderungen oder“
  * § 289 Abs 2 Z 2: „auf Geldforderungen bei unbekanntem Drittschuldner nach § 295 oder“
  * § 289 Abs 2 Z 3: „auf einzelne im Antrag genannte Forderungen und auf Geldforderungen bei unbekanntem Drittschuldner nach § 295“
  * § 289 Abs 2 Schlussteil: „führt.“
  * § 289 Abs 3: „Bezüge im Sinne dieser Abteilung sind regelmäßig wiederkehrende Geldleistungen, insbesondere Einkünfte aus einem Arbeitsverhältnis oder sonstige wiederkehrende Leistungen mit Einkommensersatzfunktion.“
* **§ 290 EO:**
  * § 290 Abs 1 Satz 1: „Unpfändbar sind Forderungen auf folgende Leistungen:“
  * § 290 Abs 1 Z 1: „Aufwandsentschädigungen, soweit sie den in Ausübung der Berufstätigkeit tatsächlich erwachsenden Mehraufwand abgelten, insbesondere für auswärtige Arbeiten, für Arbeitsmaterial und Arbeitsgerät, das vom Arbeitnehmer selbst beigestellt wird, sowie für Kauf und Reinigen typischer Arbeitskleidung;“
  * § 290 Abs 1 Z 2: „gesetzliche Beihilfen und Zulagen, die zur Abdeckung des Mehraufwands wegen körperlicher oder geistiger Behinderung, Hilflosigkeit oder Pflegebedürftigkeit zu gewähren sind, wie zB das Pflegegeld;“
  * § 290 Abs 1 Z 3: „Beihilfen des Arbeitsmarktservice, soweit sie nicht unter § 290a Abs. 1 Z 8 fallen, sowie einem Versehrten gewährte berufliche Maßnahmen der Rehabilitation, die die Fortsetzung der Erwerbstätigkeit ermöglichen;“
  * § 290 Abs 1 Z 4: „Ersatz der Kosten, die der Arbeitnehmer für seine Vertretung aufwenden muss;“
  * § 290 Abs 1 Z 5: „Beiträge für Bestattungskosten;“
  * § 290 Abs 1 Z 6: „Rückersätze und Kostenvergütungen für Sachleistungsansprüche sowie Kostenersätze aus der gesetzlichen Sozialversicherung und Entschädigungen für aufgewendete Heilungskosten;“
  * § 290 Abs 1 Z 7: „Leistungen aus dem Unterstützungsfonds und besondere Unterstützungen nach den Sozialversicherungsgesetzen;“
  * § 290 Abs 1 Z 8: „gesetzliche Beihilfen zur Zahlung des Mietzinses oder zur Deckung des sonstigen Wohnungsaufwands;“
  * § 290 Abs 1 Z 9: „gesetzliche Familienbeihilfe einschließlich Mehrkindzuschlag und Schulfahrtbeihilfe sowie die nach den jeweils geltenden einkommensteuerrechtlichen Bestimmungen zur Abgeltung gesetzlicher Unterhaltsverpflichtungen gegenüber Kindern auszuzahlenden Absetzbeträge;“
  * § 290 Abs 1 Z 10: „gesetzliche Leistungen, die aus Anlass der Geburt eines Kindes zu gewähren sind, soweit sie nicht unter § 290a Abs. 1 Z 6 fallen, insbesondere das pauschale Kinderbetreuungsgeld und die Beihilfe zum pauschalen Kinderbetreuungsgeld;“
  * § 290 Abs 1 Z 11: „Beihilfen und Stipendien, die Schülern und Studenten gewährt werden;“
  * § 290 Abs 1 Z 14: „Leistungen nach dem Kriegsopferversorgungsgesetz und dem Opferfürsorgegesetz;“
  * § 290 Abs 1 Z 15: „Leistungen der Tuberkulosehilfe, soweit es sich nicht um regelmäßige Geldbeihilfen handelt;“
  * § 290 Abs 1 Z 16: „Ansprüche auf die Arbeitsvergütung nach dem Strafvollzugsgesetz und daraus herrührende Beträge während der Haft, soweit sie nicht unter § 291d fallen.“
  * § 290 Abs 2: „Die Unpfändbarkeit gilt nicht, wenn die Exekution wegen einer Forderung geführt wird, zu deren Begleichung die Leistung widmungsgemäß bestimmt ist.“
  * § 290 Abs 3: „Die Unpfändbarkeit von Renten und Beihilfen nach Abs. 1 Z 14 gilt nicht bei einer Exekution wegen einer Forderung nach § 291b Abs. 1 Z 1.“
* **§ 290a EO:**
  * § 290a Abs 1 Satz 1: „Forderungen auf folgende Leistungen dürfen nur nach Maßgabe des § 291a oder des § 291b gepfändet werden:“
  * § 290a Abs 1 Z 1: „Einkünfte aus einem privat- oder öffentlich-rechtlichen Arbeitsverhältnis, einem Lehr- oder sonstigen Ausbildungsverhältnis und die gesetzlichen Leistungen an Präsenz- oder Ausbildungs- oder Zivildienstleistende;“
  * § 290a Abs 1 Z 2: „sonstige wiederkehrende Vergütungen für Arbeitsleistungen aller Art, die die Erwerbstätigkeit des Verpflichteten vollständig oder zu einem wesentlichen Teil in Anspruch nehmen;“
  * § 290a Abs 1 Z 3: „Bezüge, die ein Arbeitnehmer zum Ausgleich für Wettbewerbsbeschränkungen für die Zeit nach Beendigung seines Arbeitsverhältnisses beanspruchen kann;“
  * § 290a Abs 1 Z 4: „Ruhe-, Versorgungs- und andere Bezüge für frühere Arbeitsleistungen, wie zB die Pensionen aus der gesetzlichen Sozialversicherung einschließlich der Ausgleichszulagen und die gesetzlichen Leistungen an Kleinrentner;“
  * § 290a Abs 1 Z 5 Satz 1: „gesetzliche Leistungen und satzungsgemäße Mehrleistungen, die aus Anlass einer Beeinträchtigung der Arbeits- oder Erwerbsfähigkeit zu gewähren sind und Entgeltersatzfunktion haben, insbesondere solche der Sozialversicherung; das sind vor allem“
  * § 290a Abs 1 Z 5 lit a: „Versehrtenrente,“
  * § 290a Abs 1 Z 5 lit b: „Versehrtengeld,“
  * § 290a Abs 1 Z 5 lit c: „Übergangsrente,“
  * § 290a Abs 1 Z 5 lit d: „Übergangsgeld,“
  * § 290a Abs 1 Z 5 lit e: „Familien- und Taggeld,“
  * § 290a Abs 1 Z 5 lit f: „Krankengeld,“
  * § 290a Abs 1 Z 5 lit g: „Rehabilitationsgeld;“
  * § 290a Abs 1 Z 6: „Leistungen der gesetzlichen Sozialversicherung aus dem Versicherungsfall der Mutterschaft, insbesondere das Wochengeld und die Betriebshilfe, sowie das Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens nach dem Kinderbetreuungsgeldgesetz;“
  * § 290a Abs 1 Z 7: „Leistungen, die für die Dauer der Arbeitslosigkeit zu gewähren sind, wie das Arbeitslosengeld, die Notstandshilfe, die Überbrückungshilfe und die erweiterte Überbrückungshilfe nach dem Überbrückungshilfegesetz, das Weiterbildungsgeld sowie die Sonderunterstützung nach dem Sonderunterstützungsgesetz;“
  * § 290a Abs 1 Z 8: „Beihilfen des Arbeitsmarktservice, die zur Deckung des Lebensunterhalts gewährt werden;“
  * § 290a Abs 1 Z 9: „wiederkehrende Leistungen aus Versicherungsverträgen, wenn diese Verträge zur Versorgung des Versicherungsnehmers oder seiner unterhaltsberechtigten Angehörigen eingegangen sind;“
  * § 290a Abs 1 Z 10: „gesetzliche Unterhaltsleistungen;“
  * § 290a Abs 1 Z 11: „wiederkehrende Leistungen, die auf Grund eines Ausgedingsvertrags oder eines Unterhaltszwecken dienenden Leibrentenvertrags zu gewähren sind;“
  * § 290a Abs 1 Z 12: „Leistungen wegen Minderung der Erwerbsfähigkeit, für Verdienstentgang, zur Sicherung des Lebensunterhalts und an die Hinterbliebenen für entgangenen Unterhalt, die wegen Tötung, Körperverletzung, Gesundheitsschädigung oder Krankheit zu gewähren sind, insbesondere Schadenersatzrenten.“
  * § 290a Abs 2: „Die Pfändung der in Abs. 1 genannten Leistungen umfasst alle Beträge, die im Rahmen des der gepfändeten Forderung zugrunde liegenden Rechtsverhältnisses geleistet werden; insbesondere umfassen die in Abs. 1 Z 1 und 2 genannten Leistungen alle Vorteile aus diesen Tätigkeiten ohne Rücksicht auf ihre Benennung und Berechnungsart.“
  * § 290a Abs 3: „Gesetzliche Ansprüche auf Vorschüsse sowie der Anspruch auf Insolvenz-Entgelt sind wie die Leistungen, für die der Vorschuss gewährt wird, pfändbar.“
* **§ 290b EO:**
  * § 290b Satz 1: „Auch vom 14. Monatsbezug (Urlaubszuschuss, Urlaubsbeihilfe, Renten- oder Pensionssonderzahlung, die zu den im April oder Mai bezogenen Renten bzw. Pensionen gebührt, und dergleichen) und vom 13. Monatsbezug (Weihnachtszuwendung, Weihnachtsremuneration, Renten- oder Pensionssonderzahlung, die zu den im September oder Oktober bezogenen Renten bzw. Pensionen gebührt, und dergleichen) hat dem Verpflichteten ein unpfändbarer Freibetrag nach § 291a zu verbleiben.“
  * § 290b Satz 2: „Wird die Sonderzahlung in Teilzahlungen geleistet, so ist der unpfändbare Freibetrag auf die Teilzahlungen entsprechend deren Höhe aufzuteilen.“
* **§ 290c EO:**
  * § 290c Abs 1 Satz 1: „Der Drittschuldner kann für die Einbringung eines dem Verpflichteten gewährten Vorschusses den Betrag, der sich aus dem Unterschied zwischen den in § 292 Abs. 4 genannten Beträgen und dem unpfändbaren Freibetrag ergibt, abziehen.“
  * § 290c Abs 1 Satz 2: „Soweit der Vorschuss daraus nicht gedeckt wird, steht dem Drittschuldner auch ein Abzug vom pfändbaren Betrag zu.“
  * § 290c Abs 1 Satz 3: „Der unpfändbare Freibetrag ist so zu berechnen, als ob kein Vorschuss geleistet worden wäre.“
  * § 290c Abs 2: „Beträge zur Rückzahlung eines vom Drittschuldner zugezählten Gelddarlehens sind den Beträgen zur Einbringung eines Vorschusses gleichzuhalten.“
  * § 290c Abs 3: „Nachzahlungen sind für den Zeitraum zu berücksichtigen, auf den sie sich beziehen.“
* **§ 291 EO:**
  * § 291 Abs 1 Satz 1: „Bei der Ermittlung der Berechnungsgrundlage für den unpfändbaren Freibetrag (§ 291a) sind vom Gesamtbezug abzuziehen:“
  * § 291 Abs 1 Z 1: „Beträge, die unmittelbar auf Grund steuer- oder sozialrechtlicher Vorschriften zur Erfüllung gesetzlicher Verpflichtungen des Verpflichteten abzuführen sind;“
  * § 291 Abs 1 Z 1a: „Beiträge nach dem Betrieblichen Mitarbeitervorsorgegesetz;“
  * § 291 Abs 1 Z 2: „die der Pfändung entzogenen Forderungen und Forderungsteile;“
  * § 291 Abs 1 Z 3: „Beiträge, die der Verpflichtete an seine betrieblichen und überbetrieblichen Interessenvertretungen zu entrichten hat und auch entrichtet;“
  * § 291 Abs 1 Z 4: „Beiträge, die der Verpflichtete zu einer Versicherung, deren Leistungen nach Art und Umfang jenen der gesetzlichen Sozialversicherung entsprechen, für sich oder seine unterhaltsberechtigten Angehörigen leistet, sofern kein Schutz aus der gesetzlichen Pflichtversicherung besteht.“
  * § 291 Abs 2: „Der sich nach Abs. 1 ergebende Betrag ist abzurunden, und zwar bei Auszahlung für Monate auf einen durch 20, bei Auszahlung für Wochen auf einen durch fünf teilbaren Betrag und bei Auszahlung für Tage auf einen ganzen Betrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 289 (9 Treffer), § 290 (15 Treffer), § 290a (14 Treffer), § 290b (1 Treffer), § 290c (5 Treffer), § 291 (23 Treffer); zu §§ 290, 290a und 291 sind nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: LG für ZRS Wien (RWZ0000219), LG Klagenfurt (RKL0000051), OLG Wien (RW0000413), LG Wiener Neustadt (RWN0000027), LG Feldkirch (RFE0000181). Alle Treffer zu § 289 betreffen den früheren § 289 (Verwahrung, Rekurs) oder andere Fragen, keiner den geltenden Grundsatz; die Treffer zu § 291 über den Pflichtteil betreffen § 291 in der Fassung vor der EO-Novelle 1991 (im RIS nicht abrufbar; Folgerung aus dem Wortlaut der Rechtssätze). Rechtssätze im Wortlaut:
* § 289, OGH **RS0109007** (`ECLI:AT:OGH0002:1997:RS0109007`, 3Ob242/97b; 1997-10-15): »Auch wenn die Verwahrung gleichzeitig mit der Pfändung bewilligt wurde, ist der Rekurs unzulässig.« Einordnung: Zu § 289 in der Fassung bis 30. 6. 2021 (`NOR12038175`, Rekurs gegen die Bewilligung der Verwahrung); nicht einschlägig, nicht modelliert.
* § 289, OGH **RS0003699** (`ECLI:AT:OGH0002:1963:RS0003699`, 3Ob71/63; 3Ob87/63; 3Ob147/81; 3Ob242/97b; 1997-10-15): »Gegen einen Beschluß, mit dem nach Exekutionsbewilligung die Verwahrung angeordnet wird, ist ein Rekurs unzulässig (siehe auch SZ 13/234); SZ 17/45 hat diese Frage nicht gelöst.« Einordnung: Wie RS0109007, frühere Fassung; nicht modelliert.
* § 289, OGH **RS0003790** (`ECLI:AT:OGH0002:1984:RS0003790`, 3Ob103/84; 1984-10-03): »Der Rechtsmittelausschluß setzt voraus, daß die Übersendung vom Exekutionsgericht "der Exekutionsordnung gemäß" bewilligt wurde. Gemeint ist damit, daß nur eindeutig gesetzwidrige Anordnungen trotz Rechtsmittelausschluß anfechtbar sind, weil andernfalls die Bestimmung des § 289 EO ihren Anwendungsbereich verlöre.« Einordnung: Rekursausschluss des früheren § 289 (Fassung vor 1996); nicht modelliert.
* § 289, OGH **RS0003791** (`ECLI:AT:OGH0002:1967:RS0003791`, 3Ob52/67; 1967-05-03): »Gegen die Verweigerung der im § 289 EO vorgesehenen Maßnahmen (hier Verweigerung der Überstellung der gepfändeten Fahrnisse in die Auktionshalle) ist ein Rekurs zulässig.« Einordnung: Früherer § 289 (Überstellung in die Auktionshalle); nicht modelliert.
* § 289, OGH **RS0003726** (`ECLI:AT:OGH0002:1956:RS0003726`, 3Ob267/56; 7Ob466/57; 1957-10-16): »Die Überstellung gepfändeter Gegenstände in das Dorotheum zum Zwecke des Verkaufes ist unanfechtbar.« Einordnung: Früherer § 289 (Überstellung ins Dorotheum); nicht modelliert.
* § 289, OGH **RS0001969** (`ECLI:AT:OGH0002:1956:RS0001969`, 1Ob748/55; 1956-02-22): »Die Aufschiebung einer Forderungsexekution ist auch nach dem Überweisungs- und Erfolglassungsbeschluß möglich, denn erst die tatsächliche Ausfolgung eines Geldbetrages tilgt die Verpflichtung des Erlagsgerichtes zur Ausfolgung eines bestimmten Betrages.« Einordnung: Aufschiebung der Forderungsexekution (§§ 42 ff); nicht § 289 in der geltenden Fassung, nicht modelliert.
* § 289, OGH **RS0001076** (`ECLI:AT:OGH0002:1953:RS0001076`, 1Ob639/53; 3Ob429/32; 1953-09-16): »Bei Forderungs- und Anspruchspfändungen ist ein Widerspruch Dritter nach § 37 EO in folgenden zwei Fällen möglich: a) Der Kommittent kann gegen die Exekution, die von Gläubigern des Kommissionärs auf eine Forgerung geführt wird, die der Kommissionär nach § 392 Abs 1 HGB dem Kommittenten abzutreten hätte, Widerspruch erheben. b) Auch derjenige, der behauptet, der Gläubiger einer durch einen bestimmten Entstehungstatbestand charakterisierten Forderung zu sein, kann Widerspruch erheben gegen eine Pfändung, die diese Forderung für eine andere Person in Anspruch nimmt.« Einordnung: Widerspruch Dritter nach § 37 bei Forderungspfändung; nicht modelliert.
* § 289, OGH **RS0003788** (`ECLI:AT:OGH0002:1952:RS0003788`, 1Ob259/52 (1Ob260/52, 1Ob261/52); 1952-03-19): »Wenn in einer einstweiligen Verfügung die gerichtliche Verwahrung von Gegenständen angeordnet und die gefährdete Partei zum Verwahrer bestellt wird, kann mit Rekurs die Bestellung eines anderen Verwahrers begehrt werden.« Einordnung: Verwahrer bei einstweiliger Verfügung, früherer § 289; nicht modelliert.
* § 289, OGH **RS0003793** (`ECLI:AT:OGH0002:1931:RS0003793`, 4Ob539/31; 1931-11-05): »Auch gegen die Ablehnung der Aufschiebung einer bewilligten Verwahrung ist Rekurs unzulässig.« Einordnung: Früherer § 289 (Rekurs gegen die Ablehnung der Aufschiebung der Verwahrung); nicht modelliert.
* § 290, OGH **RS0003799** (`ECLI:AT:OGH0002:1992:RS0003799`, 1Ob614/92; 1Ob621/93; 4Ob557/94; 3Ob503/96; 3Ob56/95; 10Ob2416/96h; 6Ob99/97w; 3Ob250/97d; 4Ob210/98f; 1Ob115/98p; 1Ob337/99m; 4Ob42/01g; 7Ob14/02p; 3Ob81/02m; 6Ob200/08t; 6Ob219/08m; 7Ob223/08g; 10Ob112/08f; 4Ob218/08z; 10Ob8/09p; 10Ob7/09s; 6Ob148/09x; 10Ob40/09v; 4Ob133/09a; 10Ob76/09p; 1Ob22/09f; 3Ob134/10t; 7Ob179/11s; 3Ob63/13f; 3Ob118/13v; 1Ob159/13h; 7Ob16/14z; 3Ob235/15b; 6Ob153/16t; 1Ob155/20f; 9Ob59/22z; 3Ob110/23g; 8Ob147/24m; 2025-08-12): »Unter Einkommen wird die Summe aller dem Unterhaltsschuldner tatsächlich zufließenden Mittel unter Berücksichtigung unterhaltsrechtlich beachtlicher Abzüge und Aufwendungen verstanden. Auch das Karenzurlaubsgeld ist ungeachtet seiner Unpfändbarkeit der Unterhaltsbemessung zugrunde zu legendes Einkommen des Unterhaltspflichtigen.« Einordnung: Unterhaltsbemessung (Einkommen trotz Unpfändbarkeit); nicht einschlägig, nicht modelliert.
* § 290, OGH **RS0134333** (`ECLI:AT:OGH0002:2023:RS0134333`, 3Ob42/23g; 2023-04-19): »§ 290 EO ist auf Ansprüche auf Beihilfen der COFAG nicht analog anzuwenden.« Einordnung: Bestätigt, dass eine nicht genannte Leistung nicht nach § 290 unpfändbar ist (`unpfaendbar290` gibt bei `Leistung290.andere` ‚nicht geregelt‘, keine Analogie).
* § 290, LG für ZRS Wien **RWZ0000219** (`ECLI:AT:LG00003:2020:RWZ0000219`, 47R173/20v; 2020-09-03): »Leistungen nach dem Härtefallfondsgesetz sind unpfändbar im Sinn des § 290 Abs 1 EO und genießen Kontenschutz nach § 292i EO.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; Leistungen nach dem Härtefallfondsgesetz einer Ziffer des § 290 Abs 1 zuzuordnen, ist Eingabe (welche, sagt der Rechtssatz nicht); Kontenschutz nach § 292i nicht modelliert.
* § 290, OGH **RS0126374** (`ECLI:AT:OGH0002:2010:RS0126374`, 13Bkd1/10; 6Ob37/18m; 2018-05-24): »Auch Anderkonten eines Rechtsanwalts sind grundsätzlich pfändbar, weil sich auf derartigen Konten auch Eigengelder des Anwalts befinden können. Naturgemäß ist es einem betreibenden Gläubiger vor der Pfändung nicht möglich, zu klären, welcher Art auf einem zu pfändenden Konto befindliche Gelder sind, inwieweit es sich also um Honorargelder, Honoraransprüche und Fremdgelder handelt. Erst nach der Pfändung kann eine entsprechende Klärung mit Hilfe der verpflichteten Partei erfolgen, wobei von einem Rechtsanwalt zu verlangen ist, dass er im Fall der Pfändung von Fremdgeldern auf einem von ihm verwalteten Konto die jeweiligen Treugeber bzw Anspruchsberechtigten von der Tatsache der Pfändung verständigt, verbunden mit der Rechtsbelehrung, welche Schritte zu unternehmen sind. Es kann daher erst nach der Pfändung, erforderlichenfalls im Wege der Exszindierung geklärt werden, was Fremdvermögen ist und sohin nicht zu Lasten des Verpflichteten erfolgreich gepfändet werden kann.« Einordnung: Anderkonten; nicht einschlägig, nicht modelliert.
* § 290, OGH **RS0013254** (`ECLI:AT:OGH0002:1993:RS0013254`, 10ObS146/93; 10ObS210/98z; 10ObS245/98x; 10ObS392/98i; 10ObS123/01p; 10ObS119/01z; 10ObS252/01h; 10ObS152/01b; 10ObS131/01i; 10ObS10/02x; 10ObS233/02s; 10ObS54/11f; 10ObS22/14d; 10ObS82/14b; 10ObS48/17g; 10ObS128/17x; 2017-11-14): »Die Pfändungsbeschränkungen der Exekutionsordnung stehen auch in der Fassung der die EO-Novelle 1991 einer Aufrechnung bis zur Hälfte der vom Versicherungsträger zu erbringenden Geldleistung im Sinne des § 103 Abs 2 ASVG nicht entgegen.« Einordnung: Aufrechnung nach § 103 ASVG; nicht modelliert.
* § 290, LG Klagenfurt **RKL0000051** (`ECLI:AT:LGKL729:2008:RKL0000051`, 3R51/08x; 2008-02-27): »Pflegegeld nur pfändbar, zur Abdeckung von Pflegekosten, die im entsprechenden Bezugszeitraum angefallen sind; Kongruenz zwischen Leistung und gepfändeter Forderung.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; schränkt § 290 Abs 2 beim Pflegegeld ein (siehe Spannungen): `unpfaendbarNach290`. Abs 2 lautete 1998 (`NOR12037741`) und von 1. 1. 2012 bis 30. 6. 2021 (`NOR40134794`) wie heute; für 2008 ist das Folgerung.
* § 290, OGH **RS0116636** (`ECLI:AT:OGH0002:2002:RS0116636`, 3Ob200/01k; 2002-06-26): »Aufwandsentschädigungen müssen als solche bezahlt werden, um unpfändbar zu sein. Ein höheres Entgelt, mit dem der Arbeitnehmer selbst alle zur Erzielung des Arbeitserfolgs notwendigen Auslagen zu decken hat, ist daher auch nicht teilweise als Aufwandsentschädigung im gesetzlichen Sinn zu qualifizieren; diesfalls können derartige Auslagen nur nach einem Antrag gemäß §292a Z3 EO zugunsten des Verpflichteten berücksichtigt werden.« Einordnung: Schränkt § 290 Abs 1 Z 1 ein (siehe Spannungen): `katalogNach290`, `teil290z1`; § 292a Z 3 nicht modelliert. Z 1 lautete in der am 11. 3. 1998 geltenden Fassung (`NOR12037741`) wie heute; dass sie auch 2002 so lautete, ist Folgerung (die Fassung von 2002 ist nicht eigens gelesen).
* § 290, OGH **RS0116637** (`ECLI:AT:OGH0002:2002:RS0116637`, 3Ob200/01k; 2002-06-26): »§290 Abs 1 EO stellt auf Bezüge oder Bezugsbestandteile ab, deren Zuordnung schon auf Grund ihrer Widmung und Rechtsgrundlage möglich ist. Auf die nach Auffassung des Verpflichteten (rein) wirtschaftliche Betrachtungsweise kommt es dagegen nicht an.« Einordnung: Quelle der Annahme, dass die Zuordnung einer Leistung zu einer Ziffer Eingabe nach Widmung und Rechtsgrundlage ist (`Leistung290`).
* § 290, OGH **RS0112760** (`ECLI:AT:OGH0002:1999:RS0112760`, 3Ob93/98t; 1999-10-20): »Die unmittelbare oder analoge Anwendung der Bestimmung des § 290 Abs 2 EO scheidet, bezüglich einer Angelegenheit, für welche die Gesetzgebung den Ländern zukommt, zumal sie sich erkennbar nur auf die nach § 290 Abs 1 EO unpfändbaren Forderungen bezieht. Dies gilt hier auf Grund Art VII Abs 1 B-VG-Nov 1988 nicht nur für die Festlegung der Unpfändbarkeit, sondern auch für die Festlegung von Ausnahmen hievon.« Einordnung: Landesrechtliche Unpfändbarkeit; nicht modelliert.
* § 290, OGH **RS0109675** (`ECLI:AT:OGH0002:1998:RS0109675`, 3Ob390/97t; 1998-03-11): »Die Pflegezulage, die Hilflosenzulage, die Blindenzulage, die Blindenführzulage und die Pauschalbeträge für außergewöhnlichen Kleiderverbrauch und Wäscheverbrach (§§ 18 bis 20a KOVG) sind auch zugunsten gesetzlicher Unterhaltsansprüche unpfändbar.« Einordnung: Schränkt § 290 Abs 3 ein (siehe Spannungen): `unpfaendbarNach290`. Abs 3 lautete 1998 wie heute (`NOR12037741`).
* § 290a, OGH **RS0129304** (`ECLI:AT:OGH0002:2014:RS0129304`, 9ObA14/14w; 2014-01-29): »Jubiläumsgelder, die aufgrund eines Arbeitsverhältnisses zu erbringen sind, gehören zu den beschränkt pfändbaren Forderungen gemäß § 290a Abs 1 Z 1 und Abs 2 EO. Sie sind keine einmaligen Leistungen mit Ersatzcharakter iSd § 291d EO.« Einordnung: Quelle: Jubiläumsgelder sind Leistungen der Z 1 und von der Pfändung nach Abs 2 umfasst (`umfang290a`, Eingabe); § 291d nicht modelliert.
* § 290a, OGH **RS0115610** (`ECLI:AT:OGH0002:2001:RS0115610`, 3Ob104/01t; 3Ob35/07d; 3Ob16/12t; 2012-06-14): »Für den Fall, dass keine fortlaufenden Bezüge gepfändet wurden, erfasst die Pfändung nur die im Zeitpunkt der Zustellung der Exekutionsbewilligung an den Drittschuldner (§ 294 Abs 3 EO) jeweils schon entstandenen (Werklohn)forderungen.« Einordnung: Umfang der Pfändung bei nicht fortlaufenden Bezügen (§ 294 Abs 3); nicht modelliert.
* § 290a, OGH **RS0005038** (`ECLI:AT:OGH0002:1993:RS0005038`, 3Ob117/92; 3Ob191/10z; 2011-06-08): »Die Bewilligung einer Lohnpfändungsexekution unter Bezugnahme auf die vom Bundesminister für Justiz im Verordnungsweg kundgemachten Tabellen für die Berechnung der unpfändbaren Freibeträge stellt gegenüber einer unbeschränkten Exekution durch Pfändung und Überweisung ein Minus dar. Enthält der Antrag auf Pfändung und Überweisung von Forderungen keine Bezugnahme auf die Tabelle und keinen Hinweis auf die sich nach § 290 a EO ergebenden Pfändungsbeschränkungen, so ist die Exekution daher nicht zu versagen, sondern unter Bezugnahme auf die Tabelle zu bewilligen, weil die beschränkte Pfändbarkeit nach § 290 a EO von Amts wegen zu beachten ist.« Einordnung: Die beschränkte Pfändbarkeit ist von Amts wegen zu beachten: `pfaendung290a` wendet die Grenze ohne Antrag an. Bewilligungsverfahren nicht modelliert.
* § 290a, OGH **RS0045818** (`ECLI:AT:OGH0002:1995:RS0045818`, 3Ob21/95; 3Ob101/08m; 2008-09-03): »Für die Unpfändbarkeit der Leibrentenforderung genügt, dass der Leibrentenberechtigte nach seinen jeweiligen Einkommensverhältnissen und Vermögensverhältnissen zur Deckung seines Unterhaltes auf die Leibrente angewiesen ist; dieser Umstand muss nicht vom Vertragszweck umfasst sein.« Einordnung: Ergänzt § 290a Abs 1 Z 11 (siehe Spannungen): `katalogNach290a`. Z 11 lautete 2008 wie heute (`NOR40099726`).
* § 290a, OLG Wien **RW0000413** (`ECLI:AT:OLG0009:2008:RW0000413`, 28R268/07y; 2008-03-27): »Bei einer Sondermasse, die sich aus den Erlösen der gepfändeten Tantiemenforderungen des Gemeinschuldners gegenüber den Verwertungsgesellschaften bildet, sind die Einkommensteuer und die Beiträge zur gesetzlichen Sozialversicherung keine Sondermassekosten.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; Sondermassekosten in der Insolvenz; nicht einschlägig, nicht modelliert.
* § 290a, OGH **RS0121279** (`ECLI:AT:OGH0002:2006:RS0121279`, 9Ob83/06f; 2006-09-27): »Die Exekutionsführung auf eine (einem anderen zustehende) Unterhaltsforderung hängt zwar nicht von ihrer gerichtlichen Geltendmachung ab, doch muss in der Drittschuldnerklage das Vorliegen eines Unterhaltsanspruchs schlüssig behauptet werden. Der Hinweis auf § 94 ABGB allein reicht im Allgemeinen (hier: getrennte Haushalte) nicht aus, weil die gesetzliche Regelung gegenüber der autonomen Gestaltung der ehelichen Lebensgemeinschaft subsidiär ist.« Einordnung: Drittschuldnerklage bei gepfändeter Unterhaltsforderung; nicht modelliert.
* § 290a, OGH **RS0118992** (`ECLI:AT:OGH0002:2004:RS0118992`, 6Ob89/03m; 2004-04-29): »Der Anwendungsbereich des § 308a EO bezieht sich nicht nur auf beschränkt pfändbare Forderungen nach § 290a EO, sondern auch auf die übrigen beschränkt pfändbaren Forderungen. Die Frage, ob bei besonderer Interessenlage des Verpflichteten die analoge Anwendung des § 308a EO bei unbeschränkt pfändbaren Forderungen zu bejahen ist, muss hier nicht abschließend beantwortet werden.« Einordnung: § 308a; nicht modelliert.
* § 290a, OGH **RS0116952** (`ECLI:AT:OGH0002:2002:RS0116952`, 3Ob43/02y; 2002-09-19): »§293 Abs3 EO stellt kein Hindernis dar, dass der Unterhaltsberechtigte im Exekutionsverfahren des betreibenden Unterhaltsschuldners (in casu: wegen einer Prozesskostenforderung) mit einem pfändungsfreien (§290a Abs1 Z10 iVm §§291b, 291c EO) Anspruch auf gesetzliche rückständige Unterhaltsleistungen einseitig aufrechnet.« Einordnung: Aufrechnung mit unpfändbarem Unterhalt (§ 293 Abs 3); nicht modelliert.
* § 290a, OGH **RS0116635** (`ECLI:AT:OGH0002:2002:RS0116635`, 3Ob200/01k; 2002-06-26): »§290a Abs 1 Z2 EO bezieht sich auf Einkünfte aus laufenden, wiederkehrenden Leistungen, denen kein Verhältnis persönlicher und wirtschaftlicher Abhängigkeit des Verpflichteten zugrunde liegt.« Einordnung: Abgrenzung der Z 2 von der Z 1 (ohne persönliche und wirtschaftliche Abhängigkeit); die Zuordnung ist Eingabe (`Leistung290a`).
* § 290a, OGH **RS0114055** (`ECLI:AT:OGH0002:2000:RS0114055`, 3Ob75/00a; 2000-08-23): »Seit Inkrafttreten der EO-Novelle 1991 kann auf Grund der umfassenden Formulierung des § 290a Abs 2 EO kein Zweifel mehr daran bestehen, dass auch "freiwillige" Abfertigungen, soweit sie auf einer Verpflichtung beruhen, von der Pfändung des Arbeitseinkommens umfasst sind. Ebenso anwendbar für Ausgleichszahlungen für Wettbewerbsbeschränkungen, sofern es sich um eine einmalige (wenn auch in Teilzahlungen) zustehende Leistung handelt; darauf ist § 291d Abs 3 EO anzuwenden, der auf Abs 1 Satz 1 verweist.« Einordnung: Quelle: freiwillige Abfertigungen aus einer Verpflichtung sind nach Abs 2 umfasst (`umfang290a`); § 291d Abs 3 nicht modelliert.
* § 290b, OGH **RS0106529** (`ECLI:AT:OGH0002:1997:RS0106529`, 8ObA2250/96g; 1997-01-16): »Auch wenn die Sonderzahlungen in Teilbeträgen oder von mehreren Dienstgebern zu verschiedenen Fälligkeiten geleistet werden, stehen nur für zwei Sonderzahlungen jährlich jeweils bis zur Höhe eines Monatsbezuges eigene pfändungsfreie Beträge zu.« Einordnung: Schränkt § 290b Satz 1 ein (siehe Spannungen): `eigenerFreibetragNach290b`. Die Begrenzung auf die Höhe eines Monatsbezugs ist nicht modelliert. § 290b lautete 1997 mit anderen Monaten (`NOR12021218`), die Begrenzung auf zwei Sonderzahlungen folgt aus der Rechtsprechung, nicht aus dem Text.
* § 290c, LG Wiener Neustadt **RWN0000027** (`ECLI:AT:LG00239:2017:RWN0000027`, 17R46/17m; 2017-04-19): »Eine Gutschrift aus einer Arbeitnehmerveranlagung ist als Nachzahlung iSd § 290c EO zu qualifizieren und daher für den Zeitraum zu berücksichtigen, auf den sie sich bezieht. Dem Verpflichteten bzw Schuldner hat jener Freibetrag zu verbleiben, der sich unter Zugrundelegung des Gesamtbezuges (inklusive Gutschrift) ergibt.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zur Rechtslage vor dem 1. 7. 2021; Quelle für die Rechnung des § 290c Abs 3 (`nachzahlung290c`: der Freibetrag aus dem Gesamtbezug samt Nachzahlung); dass eine Gutschrift aus der Arbeitnehmerveranlagung eine Nachzahlung ist, ist Eingabe. Seit 1. 7. 2021 regelt § 291f Abs 1 das Abgabenguthaben aus der Arbeitnehmerveranlagung (Modul `Einmalig291d`); für ein solches Guthaben ist der Rechtssatz zu früherer Rechtslage.
* § 290c, LG Feldkirch **RFE0000181** (`ECLI:AT:LG00929:2009:RFE0000181`, 2R9/09b; 2009-01-15): »Gutschriften aus der Arbeitnehmerveranlagung für die Jahre vor Konkurseröffnung fallen im Abschöpfungsverfahren nicht in die Abschöpfungsmasse und sind nicht der Treuhänderin zur Verteilung an die Konkursgläubiger zu überlassen. Vielmehr sind sie einer Nachtragsverteilung iSd § 138 KO zu unterziehen, wenn sie unter Berücksichtigung des sonstigen Einkommens in der jeweiligen Veranlagungsperiode über dem unpfändbaren Freibetrag liegen.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; Abschöpfungsverfahren und Nachtragsverteilung, nicht modelliert; die Rechnung über dem Freibetrag je Veranlagungsperiode entspricht `nachzahlung290c`.
* § 290c, OGH **RS0088820** (`ECLI:AT:OGH0002:1995:RS0088820`, 4Ob552/95; 8ObA126/97f; 1997-07-10): »Daß dem Arbeitnehmer im Falle der Gewährung von Vorschüssen oder Darlehen mindestens die Hälfte des allgemeinen Grundbetrages zu verbleiben hat, ist zwingendes Recht. Gerät er, nachdem er den Vorschuß genommen hat, in Zahlungsschwierigkeiten und muß eine Lohnpfändung durchgeführt werden, so wäre es unbillig, ihm in diesen Fällen überhaupt nichts auszuzahlen.« Einordnung: Quelle für die Untergrenze in `rechnung290c` (`rechnung290c_grenzen`); § 290c Abs 1 lautete 1995 wie heute (`NOR12021219`).
* § 290c, OGH **RS0108182** (`ECLI:AT:OGH0002:1997:RS0108182`, 8ObA126/97f; 1997-07-10): »Kein Einbehalt für im Auszahlungsmonat akontierte Lohnteile dieses Monats.« Einordnung: Schränkt § 290c Abs 1 ein (siehe Spannungen): `abzugNach290c`. § 290c Abs 1 lautete 1997 wie heute (`NOR12021219`).
* § 290c, OGH **RS0088821** (`ECLI:AT:OGH0002:1995:RS0088821`, 4Ob552/95; 1995-08-10): »Treffen mehrere beschränkt pfändbare Geldforderungen gegen verschiedene Drittschuldner zusammen und wurde bei einer ein Vorschuß (Darlehen) ausgezahlt, dann ist das Existenzminimum von dieser Forderung zu gewähren, um dem Drittschuldner die Einbehaltung zur Deckung des Vorschusses oder der Darlehensrückzahlungen im Sinne des § 290 c EO allerdings auch nur in diesem Ausmaß zu ermöglichen. Auch anläßlich der Bestimmung jenes Drittschuldners, der die unpfändbaren Grundbeträge zu gewähren hat, kann das Gericht auf diese Mindestrechte des Drittschuldners, der den Vorschuß oder das Darlehen gewährt hat, Bedacht nehmen.« Einordnung: Zusammenrechnung bei mehreren Drittschuldnern (§ 292); nicht modelliert.
* § 291, OGH **RS0079861** (`ECLI:AT:OGH0002:1995:RS0079861`, 1Ob590/95; 1Ob115/98p; 6Ob233/00h; 1Ob133/01t; 6Ob184/06m; 4Ob79/26k; 2026-09-15): »Die Gerichte haben einen Ermessensspielraum bei der Festlegung des unpfändbaren Freibetrages. Der Gesetzgeber hat durch § 292b EO zum Ausdruck gebracht, daß Unterhaltsforderungen Priorität genießen.« Einordnung: Ermessen bei der Festsetzung des Freibetrags (§ 292b); nicht modelliert.
* § 291, OLG Wien **RW0000413** (`ECLI:AT:OLG0009:2008:RW0000413`, 28R268/07y; 2008-03-27): »Bei einer Sondermasse, die sich aus den Erlösen der gepfändeten Tantiemenforderungen des Gemeinschuldners gegenüber den Verwertungsgesellschaften bildet, sind die Einkommensteuer und die Beiträge zur gesetzlichen Sozialversicherung keine Sondermassekosten.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; Sondermassekosten; nicht einschlägig, nicht modelliert.
* § 291, OGH **RS0003863** (`ECLI:AT:OGH0002:1969:RS0003863`, 6Ob200/69; 8Ob42/06v; 2006-03-30): »Pflichtteilsansprüche des Gemeinschuldners fallen nur in die Konkursmasse, soweit sie der Exekution unterworfen sind, das heißt erst wenn sie gerichtlich geltend gemacht oder anerkannt worden sind.« Einordnung: Zu § 291 in der Fassung vor der EO-Novelle 1991 (Pflichtteilsanspruch; Folgerung aus dem Wortlaut von RS0003813); nicht einschlägig, nicht modelliert.
* § 291, OGH **RS0003854** (`ECLI:AT:OGH0002:1960:RS0003854`, 3Ob160/60; 7Ob105/72 (7Ob106/72 - 7Ob110/72); 6Ob726/83; 6Ob263/03z; 1Ob191/05b; 2005-10-18): »Der Pflichtteilsanspruch geht grundsätzlich auf den Erben des Berechtigten über, wenn letzterer den Tod des ersten Erblassers noch erlebt hat.« Einordnung: Vererblichkeit des Pflichtteilsanspruchs, frühere Fassung; nicht modelliert.
* § 291, OGH **RS0115582** (`ECLI:AT:OGH0002:2001:RS0115582`, 3Ob201/01g; 2001-08-29): »Darunter fallen auch Beiträge für die (freiwillige) Weiterversicherung in der gesetzlichen Krankenversicherung und Pensionsversicherung. Dabei ist als Beitragsgrundlage für eine freiwillige Weiterversicherung in der gesetzlichen Pensionsversicherung das letzte Arbeitseinkommen des Verpflichteten beim Drittschuldner heranzuziehen, eine freiwillige Höherversicherung in der gesetzlichen Sozialversicherung ist jedoch nicht zu berücksichtigen.« Einordnung: Quelle für die Wertung der Z 4 (`Abzug291.z4`): Weiterversicherung entspricht, Höherversicherung nicht; die Beitragsgrundlage ist nicht modelliert. § 291 Abs 1 Z 4 lautete 2001 wie heute (`NOR12021220`).
* § 291, OGH **RS0115457** (`ECLI:AT:OGH0002:2001:RS0115457`, 1Ob133/01t; 2001-06-26): »Die Berechnungsgrundlage für den unpfändbaren Freibetrag gemäß § 291 EO ist nicht mit der Unterhaltsbemessungsgrundlage gleichzusetzen.« Einordnung: Abgrenzung zur Unterhaltsbemessung; nicht modelliert.
* § 291, OGH **RS0003813** (`ECLI:AT:OGH0002:1954:RS0003813`, 3Ob449/54; 3Ob218/00f; 2000-12-20): »Gemäß § 291 EO ist der Pflichtteilsanspruch nur dann pfändbar, wenn er durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht worden ist. Als ein obligatorischer Anspruch gegen den Nachlaß bzw nach der Einantwortung gegen die Erben müßte dieser Vertrag oder Vergleich mit dem Schuldner, also dem Nachlaß oder den Erben geschlossen worden sein.« Einordnung: Zu § 291 in der Fassung vor der EO-Novelle 1991 (Pflichtteil); nicht einschlägig, nicht modelliert.
* § 291, OGH **RS0003847** (`ECLI:AT:OGH0002:1988:RS0003847`, 9ObA87/88; 9ObA109/99s; 1999-05-05): »Dem § 10 Abs 2 LPfG wurde durch die Regelung der §§ 99 ABGB, 291 EO für den Fall, daß der Drittschuldner der Ehegatte des Verpflichteten ist (und der Anspruch nach § 98 EheG nicht durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht worden ist) derogiert.« Einordnung: Zu § 291 in der Fassung vor der EO-Novelle 1991 (Anspruch nach § 98 ABGB); nicht einschlägig, nicht modelliert.
* § 291, OGH **RS0003841** (`ECLI:AT:OGH0002:1988:RS0003841`, 9ObA87/88; 9ObA109/99s; 1999-05-05): »Wurde der Anspruch auf Abgeltung der Mitwirkung im Erwerb (Unternehmen) im Sinne des § 98 ABGB weder durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht, ist er gemäß § 291 EO nicht pfändbar und fällt damit auch nicht unter das zur Konkursmasse gehörende, der Exekution unterworfene Vermögen, das der Gemeinschuldner während des Konkurses erlangt hat (§ 1 KO).« Einordnung: Wie RS0003847, frühere Fassung; nicht modelliert.
* § 291, OGH **RS0110622** (`ECLI:AT:OGH0002:1998:RS0110622`, 10ObS245/98x; 10ObS392/98i; 1998-12-01): »Nach dem Willen des Gesetzgebers fallen unter die sozialrechtlichen Vorschriften ua die Sozialversicherungsbeiträge und die Pensionsbeiträge.« Einordnung: Quelle für die Z 1 (`Abzug291.z1`: Sozialversicherungs- und Pensionsbeiträge sind abzuführen).

## Spannungen

### Aufwandsentschädigung, die nicht als solche bezahlt wird
**Art:** Einschränkung

**Wortlaut:** § 290 Abs 1 Z 1 EO (`NOR40233791`): „Aufwandsentschädigungen, soweit sie den in Ausübung der Berufstätigkeit tatsächlich erwachsenden Mehraufwand abgelten, insbesondere für auswärtige Arbeiten, für Arbeitsmaterial und Arbeitsgerät, das vom Arbeitnehmer selbst beigestellt wird, sowie für Kauf und Reinigen typischer Arbeitskleidung;“

**Rechtsprechung:** OGH RS0116636, 3Ob200/01k, 2002-06-26: »Aufwandsentschädigungen müssen als solche bezahlt werden, um unpfändbar zu sein. Ein höheres Entgelt, mit dem der Arbeitnehmer selbst alle zur Erzielung des Arbeitserfolgs notwendigen Auslagen zu decken hat, ist daher auch nicht teilweise als Aufwandsentschädigung im gesetzlichen Sinn zu qualifizieren«

**Modell:** `katalogNach290` gibt bei einer nicht als solche bezahlten Entschädigung nach dem Wortlaut offen, nach der Rechtsprechung nein; `unpfaendbar290` zusammen offen, `teil290z1` den Rahmen von null bis zum Mehraufwand (`unpfaendbar290_beispiele`, `teil290z1_grenzen`).

### Pflegegeld: Kosten aus dem Bezugszeitraum
**Art:** Einschränkung

**Wortlaut:** § 290 Abs 2 EO (`NOR40233791`): „Die Unpfändbarkeit gilt nicht, wenn die Exekution wegen einer Forderung geführt wird, zu deren Begleichung die Leistung widmungsgemäß bestimmt ist.“

**Rechtsprechung:** LG Klagenfurt RKL0000051, 3R51/08x, 2008-02-27: »Pflegegeld nur pfändbar, zur Abdeckung von Pflegekosten, die im entsprechenden Bezugszeitraum angefallen sind; Kongruenz zwischen Leistung und gepfändeter Forderung.«

**Modell:** `unpfaendbarNach290` verlangt beim Pflegegeld in der Sicht der Rechtsprechung zusätzlich Kosten aus dem Bezugszeitraum; `unpfaendbar290` gibt sonst offen (`unpfaendbar290_beispiele`). Für andere Leistungen der Z 2 gilt der Wortlaut (der Rechtssatz nennt nur das Pflegegeld). Nach dem Wortlaut ist eine widmungsgemäße Forderung nie unpfändbar (`unpfaendbar290_abs2`).

### Zulagen nach dem KOVG bei Unterhaltsexekution
**Art:** Einschränkung

**Wortlaut:** § 290 Abs 3 EO (`NOR40233791`): „Die Unpfändbarkeit von Renten und Beihilfen nach Abs. 1 Z 14 gilt nicht bei einer Exekution wegen einer Forderung nach § 291b Abs. 1 Z 1.“

**Rechtsprechung:** OGH RS0109675, 3Ob390/97t, 1998-03-11: »Die Pflegezulage, die Hilflosenzulage, die Blindenzulage, die Blindenführzulage und die Pauschalbeträge für außergewöhnlichen Kleiderverbrauch und Wäscheverbrach (§§ 18 bis 20a KOVG) sind auch zugunsten gesetzlicher Unterhaltsansprüche unpfändbar.«

**Modell:** `unpfaendbarNach290` nimmt in der Sicht der Rechtsprechung die Zulagen von Abs 3 aus; `unpfaendbar290` gibt bei einer solchen Zulage und Unterhaltsexekution offen, bei einer anderen Rente pfändbar (`unpfaendbar290_beispiele`).

### Leibrente: Angewiesensein statt Vertragszweck
**Art:** Ergänzung

**Wortlaut:** § 290a Abs 1 Z 11 EO (`NOR40234147`): „wiederkehrende Leistungen, die auf Grund eines Ausgedingsvertrags oder eines Unterhaltszwecken dienenden Leibrentenvertrags zu gewähren sind;“

**Rechtsprechung:** OGH RS0045818, 3Ob21/95; 3Ob101/08m, 2008-09-03: »Für die Unpfändbarkeit der Leibrentenforderung genügt, dass der Leibrentenberechtigte nach seinen jeweiligen Einkommensverhältnissen und Vermögensverhältnissen zur Deckung seines Unterhaltes auf die Leibrente angewiesen ist; dieser Umstand muss nicht vom Vertragszweck umfasst sein.«

**Modell:** `katalogNach290a` liest nach dem Wortlaut den Vertragszweck, nach der Rechtsprechung genügt auch das Angewiesensein; `katalog290a` gibt beim Angewiesensein ohne Vertragszweck offen (`katalog290a_beispiele`). Der Rechtssatz spricht von ‚Unpfändbarkeit‘; gemeint ist der Schutz nach § 290a (Folgerung).

### Dritte und weitere Sonderzahlung
**Art:** Einschränkung

**Wortlaut:** § 290b Satz 1 EO (`NOR40041590`): „Auch vom 14. Monatsbezug (Urlaubszuschuss, Urlaubsbeihilfe, Renten- oder Pensionssonderzahlung, die zu den im April oder Mai bezogenen Renten bzw. Pensionen gebührt, und dergleichen) und vom 13. Monatsbezug (Weihnachtszuwendung, Weihnachtsremuneration, Renten- oder Pensionssonderzahlung, die zu den im September oder Oktober bezogenen Renten bzw. Pensionen gebührt, und dergleichen) hat dem Verpflichteten ein unpfändbarer Freibetrag nach § 291a zu verbleiben.“

**Rechtsprechung:** OGH RS0106529, 8ObA2250/96g, 1997-01-16: »Auch wenn die Sonderzahlungen in Teilbeträgen oder von mehreren Dienstgebern zu verschiedenen Fälligkeiten geleistet werden, stehen nur für zwei Sonderzahlungen jährlich jeweils bis zur Höhe eines Monatsbezuges eigene pfändungsfreie Beträge zu.«

**Modell:** `eigenerFreibetragNach290b` gibt nach dem Wortlaut jeder Sonderzahlung der Art ‚und dergleichen‘ einen eigenen Freibetrag, nach der Rechtsprechung nur den ersten beiden im Jahr; `eigenerFreibetrag290b` gibt bei der dritten offen (`sonderzahlung290b_beispiele`).

### Akonto im Auszahlungsmonat
**Art:** Einschränkung

**Wortlaut:** § 290c Abs 1 Satz 1 EO (`NOR40234149`): „Der Drittschuldner kann für die Einbringung eines dem Verpflichteten gewährten Vorschusses den Betrag, der sich aus dem Unterschied zwischen den in § 292 Abs. 4 genannten Beträgen und dem unpfändbaren Freibetrag ergibt, abziehen.“

**Rechtsprechung:** OGH RS0108182, 8ObA126/97f, 1997-07-10: »Kein Einbehalt für im Auszahlungsmonat akontierte Lohnteile dieses Monats.«

**Modell:** `abzugNach290c` behandelt einen im selben Monat akontierten Lohnteil nach dem Wortlaut als Vorschuss, nach der Rechtsprechung ist der Einbehalt ausgeschlossen; `abzug290c` gibt offen (`abzug290c_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚der halbe allgemeine Grundbetrag nach § 291a Abs. 1‘ (§ 292 Abs 4 Satz 2 über § 290c Abs 1 Satz 1):** Mit oder ohne die Erhöhung um ein Sechstel nach § 291a Abs 2 Z 1: Lesart `Grundbetrag290c`; ein halber Cent bei Unterhalt: Lesart `Cent290c` (`mindestbetrag290c_grenzen`).
* **‚entsprechend deren Höhe‘ (§ 290b Satz 2):** Rundung der Anteile über `Verteilung122.Rundung125` (Lesart, `aufteilung290b_rundung`).
* **‚durch den Verwalter‘ (§ 289 Abs 1 Satz 1):** Die Einziehung durch den Verwalter setzt einen Verwalter voraus; ist von der Bestellung abzusehen (Abs 2), gibt es sie nicht (`weg289`, `weg289_beispiele`).
* **‚oder … Überweisung‘ (§ 289 Abs 1 Satz 1, Review-Fix Paket 17):** Ist ein Verwalter zu bestellen, geht die Überweisung an den Gläubiger nur auf Antrag (§ 308 Abs 4); `weg289` gibt dann ‚nicht geregelt‘ und überlässt die Antwort `Verwalter308.ueberweisung308`. Ohne Verwalter steht die Überweisung offen wie nach § 303 Abs 1 (`Ueberweisung303.berechtigt303_weg289_glaeubiger`, für alle Anträge gleich).
* **Sonderzahlung als Monatsbezug (§ 290b Satz 1):** Der Freibetrag der Sonderzahlung wird wie für einen Monat gerechnet, wie in `Existenzminimum.pfaendbarSonderzahlung` (Annahme).

## Befunde

Das Modul `Forderungen289` bildet §§ 289 bis 291 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 289 Abs 2 (`bestellung289_grenzen`):** Für alle Anträge ist von der Bestellung eines Verwalters genau dann abzusehen, wenn die Exekution keine sonstigen Forderungen erfasst und einzelne genannte Forderungen oder solche bei unbekanntem Drittschuldner betrifft.
* **§ 290 Abs 2 (`unpfaendbar290_abs2`):** Für alle Leistungen ist eine Forderung nach dem Wortlaut nie unpfändbar, wenn wegen einer Forderung Exekution geführt wird, zu deren Begleichung sie widmungsgemäß bestimmt ist.
* **§ 290a mit § 291b (`pfaendung290a_unterhalt`):** Für alle Eingaben darf bei einer Exekution wegen Unterhalt mindestens gepfändet werden, was bei gewöhnlicher Exekution gepfändet werden darf.
* **§ 290b mit `Existenzminimum` (`sonderzahlung290b_bruecke`):** Für alle Eingaben rechnet `pfaendbarSonderzahlung290b` ohne Abzüge wie `Existenzminimum.pfaendbarSonderzahlung`; Abzüge nach § 291 senken den pfändbaren Teil oder lassen ihn gleich. `Existenzminimum.pfaendbarSonderzahlung` kennt keine Abzüge.
* **§ 290b Satz 2 (`aufteilung290b_hoechstens`, `aufteilung290b_rundung`):** Die Anteile am Freibetrag ergeben zusammen nie mehr als den Freibetrag der ganzen Sonderzahlung, keine Teilzahlung erhält mehr als ihren Betrag; die Rundungen weichen um weniger Cent ab, als es Teilzahlungen gibt.
* **§ 290c Abs 1 (`rechnung290c_grenzen`, `vorschuss290c_beispiele`):** Für alle Beträge bleibt dem Verpflichteten vom Freibetrag mindestens das Kleinere aus Freibetrag und Mindestbetrag (OGH RS0088820); vom pfändbaren Betrag wird nur abgezogen, wenn der Spielraum im Freibetrag erschöpft ist.
* **§ 290c Abs 3 (`nachzahlung290c_hoechstens`, `nachzahlung290c_beispiele`):** Der Mehrbetrag aus einer Nachzahlung ist nie negativ und bleibt unter der Nachzahlung zuzüglich eines Abrundungsschritts; wegen der Abrundung nach § 291 Abs 2 kann eine Nachzahlung von einem Cent den pfändbaren Betrag um 20 Euro erhöhen.
* **§ 291 mit `Existenzminimum` (`berechnungsgrundlage291_bruecke`, `berechnungsgrundlage291_grenzen`):** Für alle Eingaben liegt die untere Berechnungsgrundlage nicht über der oberen, ebenso der pfändbare Betrag; ohne offene Posten fallen beide mit `Existenzminimum.berechnungsgrundlage` zusammen. Grenzen der Abrundung je Zeitraum.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur‘ (§ 290a Abs 1 Satz 1) = notwendige Bedingung; ‚ist abzusehen‘, ‚gilt nicht‘, ‚außer‘ = `ausgeschlossen`; Schweigen des Textes und ‚soweit nicht‘ außerhalb = ‚nicht geregelt‘. Bei § 290 bedeutet `besteht` unpfändbar, `ausgeschlossen` die Ausnahme der Abs 2 und 3; bei § 289 Abs 1 Satz 2 heißt `ausgeschlossen` nicht erfasst.
* Beträge in Cent. Richtsatz, Zeitraum, Zahl der Unterhaltsberechtigten und Sonderzahlungen wie in `Existenzminimum`. Die Art der Leistung, Widmung, Bezugszeitraum, Unterhaltsforderung, gesetzlicher Vorschuss, Darlehensgeber und die Merkmale der Abzüge sind Tatsachen; Mehraufwand, Entgeltersatzfunktion, Versorgungszweck, Angewiesensein, regelmäßige Wiederkehr, Gleichwertigkeit einer Versicherung und rechtzeitige Möglichkeit der Zuziehung sind Wertungen.
* Übersteigen die Abzüge den Gesamtbezug, ist die Berechnungsgrundlage null (wie `Existenzminimum.berechnungsgrundlage`; möglich etwa bei hohen Versicherungsbeiträgen nach Z 4).
* Unmögliche Eingaben ergeben `none`: ein Antrag auf nichts (`bestellung289`, `weg289`, `aufgabe289`), mehr Exekution führende als Unterhaltsberechtigte (`grenze290a`, `pfaendung290a`, `vorschussUnterhalt290c`), die Sonderzahlung Nummer null (`eigenerFreibetragNach290b`), keine Teilzahlung (`aufteilung290b`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Forderungen289`. Erster Lauf: 154 Mutanten, 130 gültig, 118 getötet, 12 überlebt, 24 ungültig (Fehler in einer Definition). Fünf Überlebende waren echt: `katalogNach290` mit ja statt offen (Wortlaut) und offen statt nein (Rechtsprechung) bei der nicht als solche bezahlten Aufwandsentschädigung und `unpfaendbarNach290` mit verkehrter Sicht bei der Zulage nach dem KOVG (die Rechnung über beide Sichten bleibt dabei offen), `mindestbetrag290c` mit einem Schritt mehr bei der Rundung aufwärts (nur bei geradem Betrag sichtbar) und `vorschussUnterhalt290c` mit verneinten Sonderzahlungen (sichtbar erst mit Abzug vom pfändbaren Betrag und in der Lesart mit Erhöhung); seither prüfen `unpfaendbar290_beispiele` beide Sichten einzeln, `abzug290c_beispiele` einen geraden Betrag und `vorschuss290c_beispiele` einen Vorschuss von 1 500 Euro bei Unterhaltsexekution mit und ohne Sonderzahlungen. Nachlauf `--def katalogNach290 --def unpfaendbarNach290 --def mindestbetrag290c --def vorschussUnterhalt290c`: 46 Mutanten, 41 gültig, 41 getötet, 0 überlebt, 5 ungültig. Die übrigen sieben Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `unpfaendbar290`, `eigenerFreibetrag290b` und `abzug290c`, von `Wertung.und` in `bezug289` und `abzuziehen291` und von `Wertung.oder` in `katalogNach290a` (alle symmetrisch).

Ohne gültigen Mutanten des Werkzeugs blieben `weg289`, `beschraenkt290a` und `abzugNach290c`. Vier Handmutanten (Kopien unter `~/scratch/eo/tmp-B15/`): Einziehung stets zulässig (bricht `weg289_beispiele`), freiwilliger Vorschuss wie ein gesetzlicher (bricht `umfang290a_beispiele`), Darlehen des Drittschuldners ohne Abzug und Akonto nach der Rechtsprechung mit Abzug (brechen `abzug290c_beispiele`). Ohne brechenden Mutanten sind nur die privaten Hilfssätze über das Abrunden und `aufteilung290b_rundung` (die Rundung liegt in `Verteilung122`).

**Review-Fix (Paket 17, Befund 1):** `weg289` gibt für die Überweisung bei zu bestellendem Verwalter ‚nicht geregelt‘ (§ 308 Abs 4 auf Antrag); neues Beispiel in `weg289_beispiele`. Nachlauf `--def weg289` mit `-j 2`: 4 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 2 ungültig.

## Nicht modelliert

* § 290 Abs 1 Z 12 und 13 sind aufgehoben (BGBl. Nr. 624/1994); die Anmerkung steht im Schlüssel der Z 11 (`p290/abs1/z11`), eigene Schlüssel gibt es nicht.
* Die Begrenzung des eigenen Freibetrags der Sonderzahlung auf die Höhe eines Monatsbezugs (OGH RS0106529), die Zusammenrechnung (§ 292), Sachleistungen (§ 292 Abs 4 Satz 1), die Festsetzung durch das Gericht (§ 292a, § 292b) und einmalige Leistungen (§ 291d).
* Wer den Verwalter bestellt und wie er ermittelt (§ 289 Abs 2), die Exekution bei unbekanntem Drittschuldner (§ 295) und die Forderungen nach § 321 sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 289, 290, 290a, 290b, 290c, 291 EO, OGH RS0116636, RS0109675, RS0045818, RS0106529, RS0108182 | `bestellung289_grenzen`, `unpfaendbar290_abs2`, `pfaendung290a_unterhalt`, `sonderzahlung290b_bruecke`, `rechnung290c_grenzen`, `nachzahlung290c_hoechstens`, `berechnungsgrundlage291_bruecke`

namespace AustrianLawLean.EO.Forderungen289

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Existenzminimum (Zeitraum berechnungsgrundlage freibetrag pfaendbar
  pfaendbarSonderzahlung allgemeinerGrundbetrag freibetrag_le freibetrag_monoton pfaendbar_monoton)
open AustrianLawLean.EO.Unterhaltsexekution (freibetrag291b pfaendbar291b)
open AustrianLawLean.EO.Verteilung122 (Rundung125 tilgungNach125 tilgung125_hoechstens)

/-! ## Grundsatz (§ 289) -/

/-- Die zwei Wege der Exekution auf Geldforderungen (§ 289 Abs 1 Satz 1). -/
inductive Weg289 where
  /-- Pfändung und Überweisung an den betreibenden Gläubiger. -/
  | ueberweisung
  /-- Pfändung und Einziehung durch den Verwalter. -/
  | einziehung
  deriving DecidableEq, Repr

/-- **§ 289 Abs 1 Satz 2:** Erfasst die Exekution auf Geldforderungen eine Forderung des Verpflichteten? Hat das Gericht auf Antrag des betreibenden Gläubigers etwas anderes bestimmt (Tatsache), regelt Satz 2 nichts (es gilt der Beschluss): ‚nicht geregelt‘. Sonst alle Forderungen (`besteht`), ‚außer die nach § 321‘ (Tatsache): `ausgeschlossen`.
    * @key p289/abs1/satz2 -/
def erfasst289 (anderesBestimmt nach321 : Bool) : Ausgang :=
  if anderesBestimmt then .nichtGeregelt
  else if nach321 then .ausgeschlossen
  else .besteht

/-- Worauf der betreibende Gläubiger die Exekution führt (§ 289 Abs 2): einzelne im Antrag genannte Forderungen, Geldforderungen bei unbekanntem Drittschuldner nach § 295 und darüber hinaus sonstige (alle übrigen) Geldforderungen. -/
structure Antrag289 where
  einzelne : Bool
  unbekannt295 : Bool
  sonstige : Bool
  deriving DecidableEq, Repr

/-- **§ 289 Abs 2:** Ist ein Verwalter zu bestellen? Führt der Gläubiger Exekution ‚nur‘ auf einzelne genannte Forderungen (Z 1), nur nach § 295 (Z 2) oder nur auf beides (Z 3): ‚ist abzusehen‘, `ausgeschlossen`. Erfasst sie darüber hinaus sonstige Forderungen: Satz 1, `besteht`. Ein Antrag auf gar nichts ist unmöglich: `none`.
    * @key p289/abs2/satz1
    * @key p289/abs2/satz2
    * @key p289/abs2/z1
    * @key p289/abs2/z2
    * @key p289/abs2/z3
    * @key p289/abs2/s1 -/
def bestellung289 (a : Antrag289) : Option Ausgang :=
  if a.sonstige then some .besteht
  else if a.einzelne || a.unbekannt295 then some .ausgeschlossen
  else none

/-- **§ 289 Abs 1 Satz 1 mit Abs 2:** Steht der Weg nach dem Antrag offen? Pfändung und Einziehung ‚durch den Verwalter‘ setzt einen Verwalter voraus: ist nach `bestellung289` einer zu bestellen, `besteht`; ist von der Bestellung abzusehen, gibt es keinen Verwalter, der einzieht (`ausgeschlossen`). Pfändung und Überweisung an den betreibenden Gläubiger: ohne Verwalter `besteht`. Ist ein Verwalter zu bestellen (Abs 2 setzt ihn als Regel), trägt das ‚oder‘ des Satzes 1 die Überweisung nicht allein: sie hängt dann vom Antrag nach § 308 Abs 4 ab, den § 289 nicht regelt (‚nicht geregelt‘; die Antwort gibt `Verwalter308.ueberweisung308`). Leerer Antrag: `none` wie `bestellung289`.
    * @key p289/abs1/satz1 -/
def weg289 (a : Antrag289) (w : Weg289) : Option Ausgang :=
  match bestellung289 a with
  | none => none
  | some v => some (match w with
    | .ueberweisung => if v == .besteht then .nichtGeregelt else .besteht
    | .einziehung => v)

/-- **§ 289 Abs 2 Satz 1 (Aufgabe):** Die Pflichten des Verwalters nach dem Antrag: Ist einer zu bestellen (`bestellung289`), hat er unverzüglich pfändbare Forderungen zu ermitteln (erstes Glied, `besteht`), und zwar unter Zuziehung des Verpflichteten, ‚wenn es rechtzeitig möglich ist‘ (Wertung; zweites Glied, nicht möglich: ‚nicht geregelt‘). Ohne Verwalter sagt Satz 1 nichts. Leerer Antrag: `none`.
    * @key p289/abs2/satz1 -/
def aufgabe289 (a : Antrag289) (rechtzeitigMoeglich : Wertung) : Option (Ausgang × Ausgang) :=
  match bestellung289 a with
  | none => none
  | some .besteht => some (.besteht, folgeWenn rechtzeitigMoeglich)
  | some _ => some (.nichtGeregelt, .nichtGeregelt)

/-- **§ 289 Abs 3:** Ist eine Leistung ein Bezug? Eine Geldleistung (Tatsache), die regelmäßig wiederkehrt (Wertung); die Einkünfte aus einem Arbeitsverhältnis und wiederkehrende Leistungen mit Einkommensersatzfunktion sind Beispiele (‚insbesondere‘), keine weiteren Voraussetzungen. Keine Geldleistung: `nein`.
    * @key p289/abs3 -/
def bezug289 (geldleistung : Bool) (regelmaessigWiederkehrend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool geldleistung) regelmaessigWiederkehrend

/-! ## Unpfändbare Forderungen (§ 290) -/

/-- Die Leistungen des § 290 Abs 1 mit den Merkmalen, von denen ihre Aufnahme abhängt. Die Zuordnung folgt der Widmung und Rechtsgrundlage der Leistung (OGH RS0116637), sie ist Eingabe. -/
inductive Leistung290 where
  /-- Z 1: Aufwandsentschädigung; ob sie als solche bezahlt wird (Tatsache). -/
  | z1 (alsSolcheBezahlt : Bool)
  /-- Z 2: gesetzliche Beihilfen und Zulagen wegen Behinderung, Hilflosigkeit oder Pflegebedürftigkeit; ob es Pflegegeld ist (Tatsache, für OGH RKL0000051). -/
  | z2 (pflegegeld : Bool)
  /-- Z 3: Beihilfen des Arbeitsmarktservice und berufliche Rehabilitation; ob die Beihilfe unter § 290a Abs 1 Z 8 fällt (Tatsache). -/
  | z3 (unter290aZ8 : Bool)
  /-- Z 4: Ersatz der Vertretungskosten. -/
  | z4
  /-- Z 5: Beiträge für Bestattungskosten. -/
  | z5
  /-- Z 6: Rückersätze, Kostenvergütungen und Kostenersätze der Sozialversicherung, Heilungskosten. -/
  | z6
  /-- Z 7: Unterstützungsfonds und besondere Unterstützungen. -/
  | z7
  /-- Z 8: gesetzliche Wohnbeihilfen. -/
  | z8
  /-- Z 9: Familienbeihilfe und Absetzbeträge für Kinder. -/
  | z9
  /-- Z 10: Leistungen aus Anlass der Geburt; ob sie unter § 290a Abs 1 Z 6 fällt (Tatsache). -/
  | z10 (unter290aZ6 : Bool)
  /-- Z 11: Beihilfen und Stipendien für Schüler und Studenten. -/
  | z11
  /-- Z 14: Leistungen nach dem KOVG und dem OFG; ob es eine Rente oder Beihilfe ist (Abs 3) und ob eine Zulage nach §§ 18 bis 20a KOVG (OGH RS0109675; alles Tatsachen). -/
  | z14 (renteOderBeihilfe zulageKOVG : Bool)
  /-- Z 15: Tuberkulosehilfe; ob es eine regelmäßige Geldbeihilfe ist (Tatsache). -/
  | z15 (regelmaessigeGeldbeihilfe : Bool)
  /-- Z 16: Arbeitsvergütung nach dem StVG; ob sie unter § 291d fällt (Tatsache). -/
  | z16 (unter291d : Bool)
  /-- Eine andere Leistung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 290 Abs 1:** Nennt der Katalog die Leistung? Die Vorbehalte der Z 3, 10, 15 und 16 (‚soweit nicht‘) nehmen die Leistung heraus (`nein`). Z 1 je Sicht: als solche bezahlt `ja`; sonst nach dem Wortlaut `offen` (ob ein Entgelt, das die Auslagen mitdeckt, teilweise eine Aufwandsentschädigung ist, sagt der Text nicht), nach der Rechtsprechung `nein` (OGH RS0116636).
    * @key p290/abs1/satz1
    * @key p290/abs1/z1
    * @key p290/abs1/z2
    * @key p290/abs1/z3
    * @key p290/abs1/z4
    * @key p290/abs1/z5
    * @key p290/abs1/z6
    * @key p290/abs1/z7
    * @key p290/abs1/z8
    * @key p290/abs1/z9
    * @key p290/abs1/z10
    * @key p290/abs1/z11
    * @key p290/abs1/z14
    * @key p290/abs1/z15
    * @key p290/abs1/z16 -/
def katalogNach290 (s : Sicht5b) : Leistung290 → Wertung
  | .z1 alsSolche => if alsSolche then .ja else match s with
    | .wortlaut => .offen
    | .rechtsprechung => .nein
  | .z3 b | .z10 b | .z15 b | .z16 b => Wertung.ofBool !b
  | .andere => .nein
  | _ => .ja

/-- Die betriebene Forderung, soweit § 290 Abs 2 und 3 auf sie abstellen: ob die Leistung widmungsgemäß zu ihrer Begleichung bestimmt ist, ob die Kosten im Bezugszeitraum des Pflegegelds angefallen sind (OGH RKL0000051, LG Klagenfurt), und ob sie eine Forderung nach § 291b Abs 1 Z 1 (gesetzlicher Unterhalt) ist (alles Tatsachen). -/
structure Forderung290 where
  widmungsgemaess : Bool
  imBezugszeitraum : Bool
  unterhalt291b : Bool
  deriving DecidableEq, Repr

/-- **§ 290 (je Sicht):** Ist die Forderung auf die Leistung unpfändbar? Nennt sie der Katalog nicht, sagt § 290 nichts (‚nicht geregelt‘, kein Umkehrschluss; offen bleibt offen). Abs 2: wird wegen einer Forderung Exekution geführt, zu deren Begleichung die Leistung widmungsgemäß bestimmt ist, gilt die Unpfändbarkeit nicht (`ausgeschlossen`); beim Pflegegeld nach der Rechtsprechung des LG Klagenfurt (RKL0000051) nur, wenn die Pflegekosten im Bezugszeitraum angefallen sind. Abs 3: Renten und Beihilfen der Z 14 sind bei Exekution wegen Unterhalt pfändbar (`ausgeschlossen`), nach der Rechtsprechung (OGH RS0109675) nicht die Zulagen nach §§ 18 bis 20a KOVG. Sonst `besteht`.
    * @key p290/abs1/satz1
    * @key p290/abs2
    * @key p290/abs3 -/
def unpfaendbarNach290 (s : Sicht5b) (l : Leistung290) (f : Forderung290) : Ausgang :=
  match katalogNach290 s l with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    let kongruenz := match l, s with
      | .z2 true, .rechtsprechung => f.imBezugszeitraum
      | _, _ => true
    let abs2 := f.widmungsgemaess && kongruenz
    let abs3 := match l with
      | .z14 rente zulage => rente && f.unterhalt291b && (s == .wortlaut || !zulage)
      | _ => false
    if abs2 || abs3 then .ausgeschlossen else .besteht

/-- **§ 290 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p290/abs1/satz1
    * @key p290/abs2
    * @key p290/abs3 -/
def unpfaendbar290 (l : Leistung290) (f : Forderung290) : Ausgang :=
  beide5b (unpfaendbarNach290 .wortlaut l f) (unpfaendbarNach290 .rechtsprechung l f)

/-- **§ 290 Abs 1 Z 1 (Höhe):** Der unpfändbare Teil einer Aufwandsentschädigung (Cent) als Rahmen (unten, oben): ‚soweit sie den … tatsächlich erwachsenden Mehraufwand abgelten‘, also höchstens der Mehraufwand (Cent). Als solche bezahlt: in beiden Sichten das Kleinere aus Entschädigung und Mehraufwand. Sonst nach der Rechtsprechung nichts (OGH RS0116636), nach dem Wortlaut offen zwischen nichts und diesem Betrag; der Rahmen umfasst beide.
    * @key p290/abs1/z1 -/
def teil290z1 (alsSolcheBezahlt : Bool) (entschaedigung mehraufwand : Nat) : Nat × Nat :=
  if alsSolcheBezahlt then (min entschaedigung mehraufwand, min entschaedigung mehraufwand)
  else (0, min entschaedigung mehraufwand)

/-! ## Beschränkt pfändbare Forderungen (§ 290a) -/

/-- Leibrente oder Ausgedinge (§ 290a Abs 1 Z 11). -/
inductive Vertrag290a where
  /-- Ausgedingsvertrag. -/
  | ausgedinge
  /-- Leibrentenvertrag: ob er nach seinem Zweck Unterhaltszwecken dient (Tatsache) und ob der Berechtigte nach seinen Verhältnissen zur Deckung des Unterhalts auf die Rente angewiesen ist (Wertung, OGH RS0045818). -/
  | leibrente (zweckUnterhalt : Bool) (angewiesen : Wertung)
  deriving DecidableEq, Repr

/-- Die Leistungen des § 290a Abs 1 mit den Merkmalen, von denen ihre Aufnahme abhängt. -/
inductive Leistung290a where
  /-- Z 1: Einkünfte aus einem Arbeits-, Lehr- oder Ausbildungsverhältnis, Präsenz-, Ausbildungs- und Zivildienst. -/
  | z1
  /-- Z 2: sonstige wiederkehrende Vergütungen für Arbeitsleistungen; ob sie die Erwerbstätigkeit ganz oder zu einem wesentlichen Teil in Anspruch nehmen (Wertung). -/
  | z2 (wesentlich : Wertung)
  /-- Z 3: Ausgleich für Wettbewerbsbeschränkungen. -/
  | z3
  /-- Z 4: Ruhe- und Versorgungsbezüge, Pensionen. -/
  | z4
  /-- Z 5: Leistungen wegen Beeinträchtigung der Arbeits- oder Erwerbsfähigkeit; ob sie Entgeltersatzfunktion haben (Wertung; lit a bis g sind Beispiele, ‚vor allem‘). -/
  | z5 (entgeltersatz : Wertung)
  /-- Z 6: Leistungen aus dem Versicherungsfall der Mutterschaft, Kinderbetreuungsgeld als Einkommensersatz. -/
  | z6
  /-- Z 7: Leistungen für die Dauer der Arbeitslosigkeit. -/
  | z7
  /-- Z 8: Beihilfen des Arbeitsmarktservice zur Deckung des Lebensunterhalts. -/
  | z8
  /-- Z 9: wiederkehrende Leistungen aus Versicherungsverträgen; ob der Vertrag zur Versorgung eingegangen wurde (Wertung). -/
  | z9 (versorgung : Wertung)
  /-- Z 10: gesetzliche Unterhaltsleistungen. -/
  | z10
  /-- Z 11: wiederkehrende Leistungen aus Ausgedinge oder Leibrente. -/
  | z11 (v : Vertrag290a)
  /-- Z 12: Leistungen wegen Tötung, Körperverletzung, Gesundheitsschädigung oder Krankheit, etwa Schadenersatzrenten. -/
  | z12
  /-- Eine andere Leistung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 290a Abs 1 (je Sicht):** Nennt der Katalog die Leistung? Z 2, Z 5 und Z 9: die Wertung. Z 11 bei der Leibrente: nach dem Wortlaut der Unterhaltszweck des Vertrags (‚eines Unterhaltszwecken dienenden Leibrentenvertrags‘), nach der Rechtsprechung genügt auch, dass der Berechtigte auf die Rente angewiesen ist (OGH RS0045818). Andere Leistung: `nein`.
    * @key p290a/abs1/satz1
    * @key p290a/abs1/z1
    * @key p290a/abs1/z2
    * @key p290a/abs1/z3
    * @key p290a/abs1/z4
    * @key p290a/abs1/z5/satz1
    * @key p290a/abs1/z5/lita
    * @key p290a/abs1/z5/litb
    * @key p290a/abs1/z5/litc
    * @key p290a/abs1/z5/litd
    * @key p290a/abs1/z5/lite
    * @key p290a/abs1/z5/litf
    * @key p290a/abs1/z5/litg
    * @key p290a/abs1/z6
    * @key p290a/abs1/z7
    * @key p290a/abs1/z8
    * @key p290a/abs1/z9
    * @key p290a/abs1/z10
    * @key p290a/abs1/z11
    * @key p290a/abs1/z12 -/
def katalogNach290a (s : Sicht5b) : Leistung290a → Wertung
  | .z2 w | .z5 w | .z9 w => w
  | .z11 .ausgedinge => .ja
  | .z11 (.leibrente zweck angewiesen) => match s with
    | .wortlaut => Wertung.ofBool zweck
    | .rechtsprechung => Wertung.oder (Wertung.ofBool zweck) angewiesen
  | .andere => .nein
  | _ => .ja

/-- **§ 290a Abs 1 (beide Sichten):** gleich, dann dieser Wert; sonst `offen`.
    * @key p290a/abs1/satz1 -/
def katalog290a (l : Leistung290a) : Wertung :=
  let a := katalogNach290a .wortlaut l
  let b := katalogNach290a .rechtsprechung l
  if a = b then a else .offen

/-- Wegen welcher Forderung Exekution geführt wird (§ 290a Abs 1 Satz 1: ‚nach Maßgabe des § 291a oder des § 291b‘): einer gewöhnlichen (§ 291a) oder einer Unterhaltsforderung nach § 291b Abs 1, mit der Zahl der Unterhaltsberechtigten, die selbst Exekution führen. -/
inductive Exekution290a where
  | gewoehnlich
  | unterhalt (fuehrende : Nat)
  deriving DecidableEq, Repr

/-- **§ 290a Abs 1 Satz 1 mit §§ 291a und 291b (Höhe):** Der höchstens pfändbare Betrag (Cent) bei der Berechnungsgrundlage im Auszahlungszeitraum, dem Richtsatz, dem Merkmal, dass Sonderzahlungen bezogen werden, und der Zahl der Unterhaltsberechtigten; gerechnet über `Existenzminimum.pfaendbar` und `Unterhaltsexekution.pfaendbar291b`. Führen mehr Unterhaltsberechtigte Exekution, als der Verpflichtete hat, ist die Eingabe unmöglich: `none`.
    * @key p290a/abs1/satz1 -/
def grenze290a (e : Exekution290a) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool) (n bg : Nat) : Option Nat :=
  match e with
  | .gewoehnlich => some (pfaendbar z r sonderzahlungen n bg)
  | .unterhalt k => if k ≤ n then some (pfaendbar291b z r sonderzahlungen n k bg) else none

/-- **§ 290a Abs 1 Satz 1 (Pfändung):** Darf ein Betrag (Cent) von der Leistung gepfändet werden? Nennt der Katalog die Leistung nicht, sagt § 290a nichts. Sonst ‚nur nach Maßgabe‘ der §§ 291a, 291b: über dem Betrag nach `grenze290a` `ausgeschlossen`, bis dahin ‚nicht geregelt‘ (notwendige Bedingung); offen bleibt offen. `none` wie `grenze290a`.
    * @key p290a/abs1/satz1 -/
def pfaendung290a (l : Leistung290a) (e : Exekution290a) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool)
    (n bg betrag : Nat) : Option Ausgang :=
  match grenze290a e z r sonderzahlungen n bg with
  | none => none
  | some g => some (match katalog290a l with
    | .nein => .nichtGeregelt
    | .offen => if betrag ≤ g then .nichtGeregelt else .offen
    | .ja => notwendigeBedingung (Wertung.ofBool (betrag ≤ g)))

/-- **§ 290a Abs 2:** Umfasst die Pfändung einer Leistung des Abs 1 einen Betrag? Alle Beträge, die im Rahmen des zugrunde liegenden Rechtsverhältnisses geleistet werden (Tatsache), bei Z 1 und Z 2 insbesondere alle Vorteile aus der Tätigkeit ohne Rücksicht auf Benennung und Berechnungsart (Tatsache): `besteht`. Sonst sagt Abs 2 nichts.
    * @key p290a/abs2 -/
def umfang290a (l : Leistung290a) (imRahmen vorteilAusTaetigkeit : Bool) : Ausgang :=
  let ersteZwei := match l with
    | .z1 | .z2 _ => true
    | _ => false
  if imRahmen || (ersteZwei && vorteilAusTaetigkeit) then .besteht else .nichtGeregelt

/-- Der Anspruch, auf den § 290a Abs 3 abstellt: ein Vorschuss (ob ein gesetzlicher Anspruch, Tatsache) für eine Leistung, das Insolvenz-Entgelt für eine Leistung, oder die Leistung selbst. -/
inductive Anspruch290a where
  | vorschuss (gesetzlich : Bool) (fuer : Leistung290a)
  | insolvenzEntgelt (fuer : Leistung290a)
  | leistung (l : Leistung290a)
  deriving DecidableEq, Repr

/-- **§ 290a Abs 3:** Ist der Anspruch beschränkt pfändbar? Gesetzliche Ansprüche auf Vorschüsse und das Insolvenz-Entgelt sind ‚wie die Leistungen, für die der Vorschuss gewährt wird, pfändbar‘: es gilt der Katalog für diese Leistung (`katalog290a`, `ja` gibt `besteht`). Ein Vorschuss ohne gesetzlichen Anspruch: Abs 3 sagt nichts.
    * @key p290a/abs3 -/
def beschraenkt290a (a : Anspruch290a) : Ausgang :=
  match a with
  | .vorschuss false _ => .nichtGeregelt
  | .vorschuss true l | .insolvenzEntgelt l | .leistung l => folgeWenn (katalog290a l)

/-! ## Sonderzahlungen (§ 290b) -/

/-- **§ 290b Satz 1 (Höhe):** Der pfändbare Teil einer Sonderzahlung (13. oder 14. Monatsbezug, Cent) mit eigenem Freibetrag nach § 291a, gerechnet wie ein Monatsbezug (Annahme) mit dem Merkmal Sonderzahlungen (§ 291a Abs 2 Z 1) und mit den Abzügen nach § 291 (Cent) über `Existenzminimum.berechnungsgrundlage`; übersteigen die Abzüge die Sonderzahlung, ist die Grundlage null.
    * @key p290b/t1/satz1 -/
def pfaendbarSonderzahlung290b (r n sonderzahlung abzuege : Nat) : Nat :=
  pfaendbar .monat r true n (berechnungsgrundlage .monat sonderzahlung abzuege)

/-- **§ 290b Satz 1 (je Sicht):** Hat die Sonderzahlung einen eigenen Freibetrag? Ob die Zahlung ein 13. oder 14. Monatsbezug ‚und dergleichen‘ ist (Wertung) und die wievielte Sonderzahlung im Jahr sie ist (ab 1). Nach dem Wortlaut jede solche Zahlung; nach der Rechtsprechung nur zwei Sonderzahlungen jährlich (OGH RS0106529), jede weitere `ausgeschlossen`. Die Nummer null ist unmöglich: `none`.
    * @key p290b/t1/satz1 -/
def eigenerFreibetragNach290b (s : Sicht5b) (sonderzahlung : Wertung) (nummer : Nat) : Option Ausgang :=
  if nummer = 0 then none
  else match s with
    | .wortlaut => some (folgeWenn sonderzahlung)
    | .rechtsprechung => if 2 < nummer then some .ausgeschlossen else some (folgeWenn sonderzahlung)

/-- **§ 290b Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `eigenerFreibetragNach290b`.
    * @key p290b/t1/satz1 -/
def eigenerFreibetrag290b (sonderzahlung : Wertung) (nummer : Nat) : Option Ausgang :=
  match eigenerFreibetragNach290b .wortlaut sonderzahlung nummer,
      eigenerFreibetragNach290b .rechtsprechung sonderzahlung nummer with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 290b Satz 2:** Der Freibetrag (Cent) der in Teilzahlungen (Cent) geleisteten Sonderzahlung wird auf die Teilzahlungen ‚entsprechend deren Höhe‘ aufgeteilt; gerechnet wie die Tilgung nach dem Verhältnis über `Verteilung122.tilgungNach125` (je Rundung, Annahme). Der Freibetrag gehört zur Summe der Teilzahlungen mit den Abzügen nach § 291 (`pfaendbarSonderzahlung290b`). Ergebnis: je Teilzahlung ihr Anteil am Freibetrag. Ohne Teilzahlung ist die Eingabe unmöglich: `none`.
    * @key p290b/t1/satz2 -/
def aufteilung290b (rd : Rundung125) (r n abzuege : Nat) (teile : List Nat) : Option (List Nat) :=
  if teile = [] then none
  else some (tilgungNach125 rd (freibetrag .monat r true n (berechnungsgrundlage .monat teile.sum abzuege)) teile)

/-! ## Vorschüsse und Nachzahlungen (§ 290c) -/

/-- Was der Drittschuldner einbringen will (§ 290c Abs 1 und 2). -/
inductive Einbringung290c where
  /-- Ein dem Verpflichteten gewährter Vorschuss. -/
  | vorschuss
  /-- Ein im Auszahlungsmonat akontierter Lohnteil dieses Monats (OGH RS0108182). -/
  | akontoGleicherMonat
  /-- Die Rückzahlung eines Gelddarlehens; ob es der Drittschuldner zugezählt hat (Tatsache). -/
  | darlehen (vomDrittschuldner : Bool)
  /-- Eine andere Forderung des Drittschuldners. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 290c Abs 1 Satz 1 und Abs 2 (je Sicht):** Kann der Drittschuldner nach § 290c abziehen? Vorschuss und vom Drittschuldner zugezähltes Darlehen (‚gleichzuhalten‘): `besteht`. Ein im selben Monat akontierter Lohnteil: nach dem Wortlaut ein Vorschuss (`besteht`), nach der Rechtsprechung kein Einbehalt (OGH RS0108182, `ausgeschlossen`). Sonst sagt § 290c nichts.
    * @key p290c/abs1/satz1
    * @key p290c/abs2 -/
def abzugNach290c (s : Sicht5b) : Einbringung290c → Ausgang
  | .vorschuss => .besteht
  | .darlehen true => .besteht
  | .akontoGleicherMonat => match s with
    | .wortlaut => .besteht
    | .rechtsprechung => .ausgeschlossen
  | _ => .nichtGeregelt

/-- **§ 290c Abs 1 Satz 1 und Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p290c/abs1/satz1
    * @key p290c/abs2 -/
def abzug290c (e : Einbringung290c) : Ausgang :=
  beide5b (abzugNach290c .wortlaut e) (abzugNach290c .rechtsprechung e)

/-- Wie ‚der halbe allgemeine Grundbetrag nach § 291a Abs. 1‘ (§ 292 Abs 4 Satz 2, über § 290c Abs 1 Satz 1) zu lesen ist (Wortlautfrage, keine Voreinstellung). -/
inductive Grundbetrag290c where
  /-- Der Betrag des § 291a Abs 1 ohne die Erhöhung um ein Sechstel nach Abs 2 Z 1. -/
  | abs1
  /-- Der allgemeine Grundbetrag samt der Erhöhung, wenn keine Sonderzahlungen bezogen werden. -/
  | mitErhoehung
  deriving DecidableEq, Repr

/-- Wie ein Bruchteil eines Cent gerundet wird (Lesart, keine Voreinstellung): beim halben Betrag nach § 290c, auch bei den Anteilen von 30 und 10 Prozent nach § 291f Abs 1 (Modul `Einmalig291d`). -/
inductive Cent290c where
  | abwaerts
  | aufwaerts
  deriving DecidableEq, Repr

/-- **§ 290c Abs 1 Satz 1 mit § 292 Abs 4 Satz 2:** Der Betrag (Cent), der dem Verpflichteten mindestens zu verbleiben hat: der halbe allgemeine Grundbetrag für den Auszahlungszeitraum, je Lesart mit oder ohne Erhöhung (abhängig davon, ob Sonderzahlungen bezogen werden), bei einer Exekution wegen Unterhalt (§ 291b Abs 2 mit § 291a Abs 1) davon 75 Prozent; ein halber Cent je Lesart ab- oder aufgerundet. Gerechnet über `Existenzminimum.allgemeinerGrundbetrag`.
    * @key p290c/abs1/satz1 -/
def mindestbetrag290c (lg : Grundbetrag290c) (lc : Cent290c) (z : Zeitraum) (r : Nat) (sonderzahlungen unterhalt : Bool) :
    Nat :=
  let g := allgemeinerGrundbetrag (z.basis r) (match lg with
    | .abs1 => true
    | .mitErhoehung => sonderzahlungen)
  let x := if unterhalt then g * 75 / 100 else g
  match lc with
  | .abwaerts => x / 2
  | .aufwaerts => (x + 1) / 2

/-- Die Einbringung eines Vorschusses nach § 290c Abs 1 (Cent): was aus dem Freibetrag, was aus dem pfändbaren Betrag abgezogen wird, und was vom Freibetrag dem Verpflichteten verbleibt. -/
structure Abzug290c where
  ausFreibetrag : Nat
  ausPfaendbar : Nat
  verbleibt : Nat
  deriving DecidableEq, Repr

/-- **§ 290c Abs 1 Satz 1 und 2 (Rechnung):** Aus dem Freibetrag (Cent) darf der Drittschuldner den Unterschied zum Mindestbetrag (Cent) abziehen; liegt der Freibetrag nicht darüber, nichts. Was der Vorschuss (Cent) danach noch offen hat, darf er vom pfändbaren Betrag (Cent) abziehen, höchstens diesen.
    * @key p290c/abs1/satz1
    * @key p290c/abs1/satz2 -/
def rechnung290c (freib pfaendb mindest vorschuss : Nat) : Abzug290c :=
  let spielraum := if freib ≤ mindest then 0 else freib - mindest
  let ausF := min vorschuss spielraum
  { ausFreibetrag := ausF, ausPfaendbar := min (vorschuss - ausF) pfaendb, verbleibt := freib - ausF }

/-- **§ 290c Abs 1 (gewöhnliche Exekution):** Die Rechnung mit dem Freibetrag und dem pfändbaren Betrag aus `Existenzminimum.freibetrag` und `Existenzminimum.pfaendbar`, beide auf der vollen Berechnungsgrundlage, ‚als ob kein Vorschuss geleistet worden wäre‘ (Satz 3).
    * @key p290c/abs1/satz1
    * @key p290c/abs1/satz2
    * @key p290c/abs1/satz3 -/
def vorschuss290c (lg : Grundbetrag290c) (lc : Cent290c) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool)
    (n bg vorschuss : Nat) : Abzug290c :=
  rechnung290c (freibetrag z r sonderzahlungen n bg) (pfaendbar z r sonderzahlungen n bg)
    (mindestbetrag290c lg lc z r sonderzahlungen false) vorschuss

/-- **§ 290c Abs 1 (Exekution wegen Unterhalt):** wie `vorschuss290c` mit `Unterhaltsexekution.freibetrag291b` und dem Mindestbetrag für Unterhalt; mehr Exekution führende als Unterhaltsberechtigte: `none`.
    * @key p290c/abs1/satz1
    * @key p290c/abs1/satz2
    * @key p290c/abs1/satz3 -/
def vorschussUnterhalt290c (lg : Grundbetrag290c) (lc : Cent290c) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool)
    (n k bg vorschuss : Nat) : Option Abzug290c :=
  if k ≤ n then
    some (rechnung290c (freibetrag291b z r sonderzahlungen n k bg) (pfaendbar291b z r sonderzahlungen n k bg)
      (mindestbetrag290c lg lc z r sonderzahlungen true) vorschuss)
  else none

/-- **§ 290c Abs 3:** Um wie viel (Cent) erhöht eine Nachzahlung (Cent) den pfändbaren Betrag des Zeitraums, auf den sie sich bezieht? Gesamtbezug und Abzüge (Cent) des Zeitraums, mit und ohne Nachzahlung über `Existenzminimum.berechnungsgrundlage` und `Existenzminimum.pfaendbar` gerechnet; der Unterschied (nie negativ, `nachzahlung290c_hoechstens`).
    * @key p290c/abs3 -/
def nachzahlung290c (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool) (n gesamt abzuege nachzahlung : Nat) : Nat :=
  pfaendbar z r sonderzahlungen n (berechnungsgrundlage z (gesamt + nachzahlung) abzuege)
    - pfaendbar z r sonderzahlungen n (berechnungsgrundlage z gesamt abzuege)

/-! ## Berechnungsgrundlage (§ 291) -/

/-- Ein Betrag, der vom Gesamtbezug abgezogen werden könnte (§ 291 Abs 1). -/
inductive Abzug291 where
  /-- Z 1: ob er unmittelbar auf Grund steuer- oder sozialrechtlicher Vorschriften zur Erfüllung gesetzlicher Verpflichtungen abzuführen ist (Tatsache). -/
  | z1 (unmittelbar : Bool)
  /-- Z 1a: Beiträge nach dem BMSVG. -/
  | z1a
  /-- Z 2: ein Forderungsteil, ob er der Pfändung entzogen ist (Wertung, etwa aus `unpfaendbar290`). -/
  | z2 (entzogen : Wertung)
  /-- Z 3: Beitrag an Interessenvertretungen; ob er zu entrichten ist und ob er entrichtet wird (Tatsachen). -/
  | z3 (zuEntrichten entrichtet : Bool)
  /-- Z 4: Versicherungsbeitrag; ob die Leistungen nach Art und Umfang jenen der gesetzlichen Sozialversicherung entsprechen (Wertung; Weiterversicherung ja, Höherversicherung nein nach OGH RS0115582) und ob kein Schutz aus der Pflichtversicherung besteht (Tatsache). -/
  | z4 (entspricht : Wertung) (keinPflichtschutz : Bool)
  /-- Ein anderer Betrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 291 Abs 1:** Ist der Betrag vom Gesamtbezug abzuziehen? Je Ziffer die Merkmale.
    * @key p291/abs1/satz1
    * @key p291/abs1/z1
    * @key p291/abs1/z1a
    * @key p291/abs1/z2
    * @key p291/abs1/z3
    * @key p291/abs1/z4 -/
def abzuziehen291 : Abzug291 → Wertung
  | .z1 u => Wertung.ofBool u
  | .z1a => .ja
  | .z2 w => w
  | .z3 a b => Wertung.ofBool (a && b)
  | .z4 w kein => Wertung.und w (Wertung.ofBool kein)
  | .anderer => .nein

/-- Die Summe der Beträge (Cent) der Posten, deren Abzug die Wertung erlaubt: mit `offen` als Abzug (hoch) oder nicht (tief).
    * Keine Stelle des Gesetzes; Baustein für `berechnungsgrundlage291`. -/
def summe291 (hoch : Bool) : List (Abzug291 × Nat) → Nat
  | [] => 0
  | (a, b) :: ps =>
    (match abzuziehen291 a with
      | .ja => b
      | .offen => if hoch then b else 0
      | .nein => 0) + summe291 hoch ps

/-- **§ 291 Abs 1 und 2:** Die Berechnungsgrundlage (Cent) aus dem Gesamtbezug (Cent) und den Posten als Rahmen (unten, oben): unten mit allen offenen Posten abgezogen, oben ohne sie; je über `Existenzminimum.berechnungsgrundlage` (Abrundung nach Abs 2 auf 20, 5 oder 1 Euro). Übersteigen die Abzüge den Gesamtbezug, ist die Grundlage null.
    * @key p291/abs1/satz1
    * @key p291/abs2 -/
def berechnungsgrundlage291 (z : Zeitraum) (gesamt : Nat) (posten : List (Abzug291 × Nat)) : Nat × Nat :=
  (berechnungsgrundlage z gesamt (summe291 true posten), berechnungsgrundlage z gesamt (summe291 false posten))

/-- **§ 291 mit § 291a (Rahmen):** Der pfändbare Betrag (Cent) auf der unteren und der oberen Berechnungsgrundlage nach `berechnungsgrundlage291`, über `Existenzminimum.pfaendbar`.
    * @key p291/abs1/satz1 -/
def pfaendbar291 (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool) (n gesamt : Nat) (posten : List (Abzug291 × Nat)) :
    Nat × Nat :=
  let g := berechnungsgrundlage291 z gesamt posten
  (pfaendbar z r sonderzahlungen n g.1, pfaendbar z r sonderzahlungen n g.2)

/-! ## Sätze -/

/-- Hilfssatz: Abrunden nimmt nie zu. -/
private theorem abrunden_le289 (k x : Nat) : Existenzminimum.abrunden k x ≤ x :=
  Nat.div_mul_le_self x k

/-- Hilfssatz: Abrunden ist monoton. -/
private theorem abrunden_mono289 (k : Nat) {x y : Nat} (h : x ≤ y) :
    Existenzminimum.abrunden k x ≤ Existenzminimum.abrunden k y :=
  Nat.mul_le_mul_right k (Nat.div_le_div_right h)

/-- Hilfssatz: Abrunden nimmt weniger als einen Schritt weg. -/
private theorem abrunden_gt289 (k x : Nat) (hk : 0 < k) : x < Existenzminimum.abrunden k x + k := by
  unfold Existenzminimum.abrunden
  have h1 := Nat.div_add_mod x k
  have h2 := Nat.mod_lt x hk
  rw [Nat.mul_comm] at h1
  omega

/-- Hilfssatz: Der Abrundungsschritt jedes Zeitraums ist positiv. -/
private theorem schritt_pos289 (z : Zeitraum) : 0 < z.schritt := by
  cases z <;> decide

/-- **§ 289 Abs 1 (Beispiele):** Überweisung steht ohne Verwalter offen, mit zu bestellendem Verwalter regelt § 289 sie nicht (§ 308 Abs 4); Einziehung durch den Verwalter, wenn einer zu bestellen ist, nicht bei Exekution nur auf eine genannte Forderung. Satz 2: ohne abweichende Bestimmung erfasst die Exekution jede Forderung außer nach § 321; mit abweichender Bestimmung sagt Satz 2 nichts. -/
theorem weg289_beispiele :
    weg289 ⟨true, false, false⟩ .ueberweisung = some .besteht ∧ weg289 ⟨false, false, true⟩ .einziehung = some .besteht ∧
    weg289 ⟨true, false, false⟩ .einziehung = some .ausgeschlossen ∧ weg289 ⟨false, false, false⟩ .ueberweisung = none ∧
    weg289 ⟨true, false, true⟩ .ueberweisung = some .nichtGeregelt ∧
    erfasst289 false false = .besteht ∧ erfasst289 false true = .ausgeschlossen ∧
    erfasst289 true false = .nichtGeregelt ∧ erfasst289 true true = .nichtGeregelt := by
  decide

/-- **§ 289 Abs 2 (Grenzen, für alle Anträge):** Von der Bestellung ist genau dann abzusehen, wenn keine sonstigen Forderungen erfasst sind und der Antrag einzelne Forderungen oder solche bei unbekanntem Drittschuldner nennt (Z 1 bis 3); `none` genau beim leeren Antrag. -/
theorem bestellung289_grenzen (a : Antrag289) :
    (bestellung289 a = some .ausgeschlossen ↔ a.sonstige = false ∧ (a.einzelne = true ∨ a.unbekannt295 = true)) ∧
    (bestellung289 a = none ↔ a.sonstige = false ∧ a.einzelne = false ∧ a.unbekannt295 = false) := by
  rcases a with ⟨e, u, s⟩
  cases e <;> cases u <;> cases s <;> decide

/-- **§ 289 Abs 2 und 3 (Beispiele):** Z 1, Z 2 und Z 3 je allein: absehen; mit sonstigen Forderungen: bestellen. Der Verwalter ermittelt und zieht den Verpflichteten zu, wenn es rechtzeitig möglich ist; ohne Verwalter sagt Satz 1 nichts. Ein Bezug ist eine regelmäßig wiederkehrende Geldleistung. -/
theorem bestellung289_beispiele :
    bestellung289 ⟨true, false, false⟩ = some .ausgeschlossen ∧
    bestellung289 ⟨false, true, false⟩ = some .ausgeschlossen ∧
    bestellung289 ⟨true, true, false⟩ = some .ausgeschlossen ∧
    bestellung289 ⟨true, true, true⟩ = some .besteht ∧
    bestellung289 ⟨false, false, true⟩ = some .besteht ∧
    aufgabe289 ⟨false, false, true⟩ .ja = some (.besteht, .besteht) ∧
    aufgabe289 ⟨false, false, true⟩ .nein = some (.besteht, .nichtGeregelt) ∧
    aufgabe289 ⟨false, false, true⟩ .offen = some (.besteht, .offen) ∧
    aufgabe289 ⟨true, false, false⟩ .ja = some (.nichtGeregelt, .nichtGeregelt) ∧
    aufgabe289 ⟨false, false, false⟩ .ja = none ∧
    bezug289 true .ja = .ja ∧ bezug289 false .ja = .nein ∧ bezug289 true .offen = .offen ∧
    bezug289 true .nein = .nein := by
  decide

/-- **§ 290 Abs 2 (Wortlaut, für alle Leistungen):** Wird wegen einer Forderung Exekution geführt, zu deren Begleichung die Leistung widmungsgemäß bestimmt ist, ist sie nach dem Wortlaut nie unpfändbar. -/
theorem unpfaendbar290_abs2 (b u : Bool) (l : Leistung290) :
    unpfaendbarNach290 .wortlaut l ⟨true, b, u⟩ ≠ .besteht := by
  cases l <;> (try (rename_i x; revert x)) <;> (try (rename_i x; revert x)) <;> revert b u <;> decide

/-- **§ 290 (Beispiele):** Familienbeihilfe bei gewöhnlicher Exekution unpfändbar; eine nicht genannte Leistung: nicht geregelt; AMS-Beihilfe nach § 290a Abs 1 Z 8: nicht geregelt. Pflegegeld bei Exekution wegen Pflegekosten des Bezugszeitraums pfändbar, wegen anderer Pflegekosten offen (LG Klagenfurt); eine andere Beihilfe der Z 2 bei widmungsgemäßer Forderung pfändbar. Rente nach dem KOVG bei Unterhaltsexekution pfändbar (Abs 3), eine Zulage nach §§ 18 bis 20a KOVG offen (OGH RS0109675), bei gewöhnlicher Exekution unpfändbar. Eine Aufwandsentschädigung, die nicht als solche bezahlt wird: offen (je Sicht: nach dem Wortlaut offen, nach der Rechtsprechung nicht im Katalog). Je Sicht bei der Zulage nach dem KOVG und Unterhaltsexekution: nach dem Wortlaut pfändbar, nach der Rechtsprechung unpfändbar. -/
theorem unpfaendbar290_beispiele :
    unpfaendbar290 .z9 ⟨false, false, false⟩ = .besteht ∧
    unpfaendbar290 .andere ⟨true, true, true⟩ = .nichtGeregelt ∧
    unpfaendbar290 (.z3 true) ⟨false, false, false⟩ = .nichtGeregelt ∧
    unpfaendbar290 (.z3 false) ⟨false, false, false⟩ = .besteht ∧
    unpfaendbar290 (.z10 true) ⟨false, false, false⟩ = .nichtGeregelt ∧
    unpfaendbar290 (.z15 true) ⟨false, false, false⟩ = .nichtGeregelt ∧
    unpfaendbar290 (.z16 true) ⟨false, false, false⟩ = .nichtGeregelt ∧
    unpfaendbar290 (.z16 false) ⟨false, false, false⟩ = .besteht ∧
    unpfaendbar290 (.z2 true) ⟨true, true, false⟩ = .ausgeschlossen ∧
    unpfaendbar290 (.z2 true) ⟨true, false, false⟩ = .offen ∧
    unpfaendbar290 (.z2 false) ⟨true, false, false⟩ = .ausgeschlossen ∧
    unpfaendbar290 (.z2 true) ⟨false, false, true⟩ = .besteht ∧
    unpfaendbar290 .z9 ⟨true, false, false⟩ = .ausgeschlossen ∧
    unpfaendbar290 (.z14 true false) ⟨false, false, true⟩ = .ausgeschlossen ∧
    unpfaendbar290 (.z14 true true) ⟨false, false, true⟩ = .offen ∧
    unpfaendbar290 (.z14 true true) ⟨false, false, false⟩ = .besteht ∧
    unpfaendbar290 (.z14 false false) ⟨false, false, true⟩ = .besteht ∧
    unpfaendbar290 (.z1 true) ⟨false, false, false⟩ = .besteht ∧
    unpfaendbar290 (.z1 false) ⟨false, false, false⟩ = .offen ∧
    katalogNach290 .wortlaut (.z1 false) = .offen ∧ katalogNach290 .rechtsprechung (.z1 false) = .nein ∧
    unpfaendbarNach290 .wortlaut (.z14 true true) ⟨false, false, true⟩ = .ausgeschlossen ∧
    unpfaendbarNach290 .rechtsprechung (.z14 true true) ⟨false, false, true⟩ = .besteht := by
  decide

/-- **§ 290 Abs 1 Z 1 (Höhe, für alle Beträge):** Der unpfändbare Teil liegt stets im Rahmen, nie über dem Mehraufwand und nie über der Entschädigung; als solche bezahlt ist er bestimmt. Beispiel: 300 Euro Entschädigung, 200 Euro Mehraufwand: 200 Euro unpfändbar, sonst zwischen 0 und 200 Euro. -/
theorem teil290z1_grenzen (a : Bool) (e m : Nat) :
    (teil290z1 a e m).1 ≤ (teil290z1 a e m).2 ∧ (teil290z1 a e m).2 ≤ m ∧ (teil290z1 a e m).2 ≤ e ∧
    (a = true → (teil290z1 a e m).1 = (teil290z1 a e m).2) ∧
    teil290z1 true 30000 20000 = (20000, 20000) ∧ teil290z1 false 30000 20000 = (0, 20000) := by
  cases a <;> simp [teil290z1] <;> omega

/-- **§ 290a Abs 1 (Beispiele):** Eine Leibrente aus einem Vertrag mit Unterhaltszweck ist beschränkt pfändbar; ohne diesen Zweck, aber angewiesen: offen (OGH RS0045818); ohne beides: nein. Ausgedinge ja; Z 5 nur mit Entgeltersatzfunktion. -/
theorem katalog290a_beispiele :
    katalog290a (.z11 (.leibrente true .nein)) = .ja ∧
    katalog290a (.z11 (.leibrente false .ja)) = .offen ∧
    katalog290a (.z11 (.leibrente false .nein)) = .nein ∧
    katalog290a (.z11 .ausgedinge) = .ja ∧
    katalog290a (.z5 .nein) = .nein ∧ katalog290a (.z5 .offen) = .offen ∧
    katalog290a (.z2 .ja) = .ja ∧ katalog290a (.z9 .nein) = .nein ∧
    katalog290a .z12 = .ja ∧ katalog290a .andere = .nein := by
  decide

/-- **§ 290a Abs 1 mit §§ 291a und 291b (Beispiele, Richtsatz 2026, Monat, mit Sonderzahlungen):** Bei 2 000 Euro Berechnungsgrundlage ohne Unterhaltspflichten sind 484,40 Euro pfändbar: 484,40 Euro dürfen gepfändet werden, 484,41 Euro nicht. Bei einer Unterhaltsexekution des einzigen Unterhaltsberechtigten 863,30 Euro. Für eine Leistung außerhalb des Katalogs sagt § 290a nichts; mehr führende als Berechtigte: `none`. -/
theorem pfaendung290a_beispiele :
    grenze290a .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 = some 48440 ∧
    grenze290a (.unterhalt 1) .monat Existenzminimum.richtsatz2026 true 1 200000 = some 86330 ∧
    pfaendung290a .z1 .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 48440 = some .nichtGeregelt ∧
    pfaendung290a .z1 .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 48441 = some .ausgeschlossen ∧
    pfaendung290a (.z5 .offen) .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 48441 = some .offen ∧
    pfaendung290a (.z5 .offen) .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 48440 = some .nichtGeregelt ∧
    pfaendung290a .andere .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 200000 = some .nichtGeregelt ∧
    pfaendung290a .z1 (.unterhalt 1) .monat Existenzminimum.richtsatz2026 true 1 200000 86330 = some .nichtGeregelt ∧
    pfaendung290a .z1 (.unterhalt 2) .monat Existenzminimum.richtsatz2026 true 1 200000 0 = none := by
  decide

/-- **§ 290a Abs 1 (Unterhalt, für alle Eingaben):** Was bei gewöhnlicher Exekution gepfändet werden darf, darf es auch bei einer Exekution wegen Unterhalt (über `Unterhaltsexekution.unterhaltsexekution_nie_weniger_pfaendbar`). -/
theorem pfaendung290a_unterhalt (l : Leistung290a) (z : Zeitraum) (r : Nat) (s : Bool) (n k bg betrag : Nat)
    (hk : k ≤ n) (h : pfaendung290a l .gewoehnlich z r s n bg betrag = some .nichtGeregelt) :
    pfaendung290a l (.unterhalt k) z r s n bg betrag = some .nichtGeregelt := by
  have m := Unterhaltsexekution.unterhaltsexekution_nie_weniger_pfaendbar z r s n k bg
  simp only [pfaendung290a, grenze290a, hk, ↓reduceIte] at h ⊢
  by_cases hb : betrag ≤ pfaendbar z r s n bg
  · have hb2 : betrag ≤ pfaendbar291b z r s n k bg := Nat.le_trans hb m
    cases katalog290a l <;> simp [notwendigeBedingung, Wertung.ofBool, hb2]
  · revert h
    cases katalog290a l <;> simp [notwendigeBedingung, Wertung.ofBool, hb]

/-- **§ 290a Abs 2 und 3 (Beispiele):** Ein Betrag im Rahmen des Rechtsverhältnisses ist umfasst; bei Z 1 und Z 2 auch jeder Vorteil aus der Tätigkeit, bei Z 4 nicht. Gesetzlicher Vorschuss auf Arbeitseinkommen und Insolvenz-Entgelt: beschränkt pfändbar wie dieses; ein freiwilliger Vorschuss: Abs 3 sagt nichts; ein Vorschuss für eine Leistung außerhalb des Katalogs: nicht geregelt. -/
theorem umfang290a_beispiele :
    umfang290a .z4 true false = .besteht ∧ umfang290a .z1 false true = .besteht ∧
    umfang290a (.z2 .ja) false true = .besteht ∧ umfang290a .z4 false true = .nichtGeregelt ∧
    umfang290a .z1 false false = .nichtGeregelt ∧
    beschraenkt290a (.vorschuss true .z1) = .besteht ∧ beschraenkt290a (.vorschuss false .z1) = .nichtGeregelt ∧
    beschraenkt290a (.insolvenzEntgelt .z1) = .besteht ∧ beschraenkt290a (.vorschuss true .andere) = .nichtGeregelt ∧
    beschraenkt290a (.leistung (.z5 .offen)) = .offen := by
  decide

/-- **§ 290b mit `Existenzminimum` (Brücke, für alle Eingaben):** Ohne Abzüge rechnet `pfaendbarSonderzahlung290b` wie `Existenzminimum.pfaendbarSonderzahlung`; Abzüge nach § 291 machen den pfändbaren Teil nie größer. -/
theorem sonderzahlung290b_bruecke (r n x a : Nat) :
    pfaendbarSonderzahlung290b r n x 0 = pfaendbarSonderzahlung r n x ∧
    pfaendbarSonderzahlung290b r n x a ≤ pfaendbarSonderzahlung r n x := by
  refine ⟨rfl, ?_⟩
  unfold pfaendbarSonderzahlung290b pfaendbarSonderzahlung berechnungsgrundlage
  exact pfaendbar_monoton _ _ _ _ (abrunden_mono289 _ (by omega))

/-- **§ 290b (Beispiele):** Eine Sonderzahlung von 2 000 Euro ohne Unterhaltspflichten: 484,40 Euro pfändbar, mit 300 Euro Abzügen 274,40 Euro. Die dritte Sonderzahlung im Jahr: offen (OGH RS0106529), die zweite hat einen eigenen Freibetrag. Zwei gleiche Teilzahlungen teilen den Freibetrag von 1 515,60 Euro je zur Hälfte, ungleiche nach dem Verhältnis; der Rest von einem Cent geht nach `Rundung125.restAnErsten` an die erste; liegt die ganze Sonderzahlung (1 300 Euro) unter dem Freibetrag, bleibt jede Teilzahlung ganz frei. Ohne Teilzahlung: `none`. -/
theorem sonderzahlung290b_beispiele :
    pfaendbarSonderzahlung290b Existenzminimum.richtsatz2026 0 200000 0 = 48440 ∧
    pfaendbarSonderzahlung290b Existenzminimum.richtsatz2026 0 200000 30000 = 27440 ∧
    eigenerFreibetrag290b .ja 2 = some .besteht ∧ eigenerFreibetrag290b .ja 3 = some .offen ∧
    eigenerFreibetrag290b .nein 1 = some .nichtGeregelt ∧ eigenerFreibetrag290b .nein 3 = some .offen ∧
    eigenerFreibetrag290b .ja 0 = none ∧
    eigenerFreibetragNach290b .rechtsprechung .ja 3 = some .ausgeschlossen ∧
    aufteilung290b .abwaerts Existenzminimum.richtsatz2026 0 0 [100000, 100000] = some [75780, 75780] ∧
    aufteilung290b .abwaerts Existenzminimum.richtsatz2026 0 0 [100001, 50000, 49999] = some [75780, 37890, 37889] ∧
    aufteilung290b .restAnErsten Existenzminimum.richtsatz2026 0 0 [100001, 50000, 49999] = some [75781, 37890, 37889] ∧
    aufteilung290b .restAnErsten Existenzminimum.richtsatz2026 0 0 [100000, 30000] = some [100000, 30000] ∧
    aufteilung290b .abwaerts Existenzminimum.richtsatz2026 0 0 [] = none := by
  decide

/-- **§ 290b Satz 2 (für alle Eingaben):** Die Anteile der Teilzahlungen am Freibetrag ergeben zusammen nie mehr als den Freibetrag der ganzen Sonderzahlung, jede Teilzahlung erhält höchstens ihren Betrag (über `Verteilung122.tilgung125_hoechstens`). -/
theorem aufteilung290b_hoechstens (rd : Rundung125) (r n a : Nat) (teile anteile : List Nat)
    (h : aufteilung290b rd r n a teile = some anteile) :
    anteile.sum ≤ freibetrag .monat r true n (berechnungsgrundlage .monat teile.sum a) ∧
    anteile.length = teile.length ∧ ∀ p ∈ anteile.zip teile, p.1 ≤ p.2 := by
  unfold aufteilung290b at h
  split at h
  · cases h
  · cases h
    exact tilgung125_hoechstens rd _ teile

/-- **§ 290b Satz 2 (Rundung, für alle Eingaben):** Die beiden Rundungen nach `Verteilung122.Rundung125` weichen in der Summe um weniger Cent ab, als es Teilzahlungen gibt, und je Teilzahlung gibt die Rundung abwärts nie mehr (über `Verteilung122.rundung125_grenze`). -/
theorem aufteilung290b_rundung (r n a : Nat) (teile ab auf : List Nat)
    (h1 : aufteilung290b .abwaerts r n a teile = some ab) (h2 : aufteilung290b .restAnErsten r n a teile = some auf) :
    ab.sum ≤ auf.sum ∧ auf.sum < ab.sum + teile.length ∧ ∀ p ∈ ab.zip auf, p.1 ≤ p.2 := by
  unfold aufteilung290b at h1 h2
  split at h1
  · cases h1
  · rename_i hne
    simp only [hne, ↓reduceIte, Option.some.injEq] at h2
    cases h1
    cases h2
    exact Verteilung122.rundung125_grenze _ teile hne

/-- **§ 290c Abs 1 und 2 (Beispiele):** Vorschuss und Darlehen des Drittschuldners: Abzug; Darlehen eines anderen: nicht geregelt; Akonto im selben Monat: offen (OGH RS0108182). Mindestbetrag 2026 je Monat 654 Euro, bei Unterhalt 490,50 Euro, je Woche 152,50 Euro; bei geradem Betrag ändert die Rundung aufwärts nichts. -/
theorem abzug290c_beispiele :
    abzug290c .vorschuss = .besteht ∧ abzug290c (.darlehen true) = .besteht ∧
    abzug290c (.darlehen false) = .nichtGeregelt ∧ abzug290c .andere = .nichtGeregelt ∧
    abzug290c .akontoGleicherMonat = .offen ∧
    mindestbetrag290c .abs1 .abwaerts .monat Existenzminimum.richtsatz2026 false false = 65400 ∧
    mindestbetrag290c .mitErhoehung .abwaerts .monat Existenzminimum.richtsatz2026 false false = 76300 ∧
    mindestbetrag290c .mitErhoehung .abwaerts .monat Existenzminimum.richtsatz2026 true false = 65400 ∧
    mindestbetrag290c .abs1 .abwaerts .monat Existenzminimum.richtsatz2026 true true = 49050 ∧
    mindestbetrag290c .abs1 .abwaerts .woche Existenzminimum.richtsatz2026 true false = 15250 ∧
    mindestbetrag290c .abs1 .abwaerts .monat 130100 true true = 48787 ∧
    mindestbetrag290c .abs1 .aufwaerts .monat 130100 true true = 48788 ∧
    mindestbetrag290c .abs1 .aufwaerts .monat Existenzminimum.richtsatz2026 false false = 65400 := by
  decide

/-- **§ 290c Abs 1 mit § 292 Abs 4 (Rundung, für alle Eingaben):** Die beiden Rundungen liegen höchstens einen Cent auseinander; mit Erhöhung ist der Mindestbetrag nie kleiner als ohne. -/
theorem mindestbetrag290c_grenzen (lg : Grundbetrag290c) (z : Zeitraum) (r : Nat) (s u : Bool) :
    mindestbetrag290c lg .abwaerts z r s u ≤ mindestbetrag290c lg .aufwaerts z r s u ∧
    mindestbetrag290c lg .aufwaerts z r s u ≤ mindestbetrag290c lg .abwaerts z r s u + 1 ∧
    mindestbetrag290c .abs1 .abwaerts z r s u ≤ mindestbetrag290c .mitErhoehung .abwaerts z r s u := by
  refine ⟨?_, ?_, ?_⟩
  · cases lg <;> simp only [mindestbetrag290c] <;> omega
  · cases lg <;> simp only [mindestbetrag290c] <;> omega
  · simp only [mindestbetrag290c]
    cases s
    · have : allgemeinerGrundbetrag (z.basis r) true ≤ allgemeinerGrundbetrag (z.basis r) false := by
        unfold allgemeinerGrundbetrag Existenzminimum.abrunden
        exact Nat.mul_le_mul_right 100 (Nat.div_le_div_right (by simp))
      cases u <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
        first
        | exact Nat.div_le_div_right this
        | exact Nat.div_le_div_right (Nat.div_le_div_right (Nat.mul_le_mul_right 75 this))
    · exact Nat.le_refl _

/-- **§ 290c Abs 1 (für alle Beträge, OGH RS0088820):** Dem Verpflichteten verbleibt vom Freibetrag stets mindestens das Kleinere aus Freibetrag und Mindestbetrag; der Abzug übersteigt nie den Vorschuss, der Abzug vom pfändbaren Betrag nie diesen; aus dem pfändbaren Betrag wird nur abgezogen, was der Spielraum im Freibetrag nicht deckt. -/
theorem rechnung290c_grenzen (f p m v : Nat) :
    min f m ≤ (rechnung290c f p m v).verbleibt ∧
    (rechnung290c f p m v).ausFreibetrag + (rechnung290c f p m v).ausPfaendbar ≤ v ∧
    (rechnung290c f p m v).ausPfaendbar ≤ p ∧
    (rechnung290c f p m v).verbleibt + (rechnung290c f p m v).ausFreibetrag = f ∧
    (0 < (rechnung290c f p m v).ausPfaendbar → (rechnung290c f p m v).verbleibt = min f m) := by
  simp only [rechnung290c]
  by_cases h1 : f ≤ m <;> simp only [h1, ↓reduceIte] <;> omega

/-- **§ 290c Abs 1 (Beispiele, Richtsatz 2026, Monat, 2 000 Euro, mit Sonderzahlungen):** Freibetrag 1 515,60 Euro. Ein Vorschuss von 500 Euro wird ganz aus dem Freibetrag eingebracht; einer von 1 500 Euro mit 861,60 Euro aus dem Freibetrag (es bleiben 654 Euro) und 484,40 Euro aus dem pfändbaren Betrag. Ohne Sonderzahlungen (Freibetrag 1 668,20 Euro) in der Lesart mit Erhöhung: 905,20 Euro aus dem Freibetrag (es bleiben 763 Euro) und 331,80 Euro aus dem pfändbaren Betrag. Bei einer Unterhaltsexekution (§ 291b) bleiben nach 500 Euro Vorschuss 636,70 Euro; ein Vorschuss von 1 500 Euro wird in der Lesart mit Erhöhung mit 646,20 Euro aus dem Freibetrag (es bleiben 490,50 Euro) und 853,80 Euro aus dem pfändbaren Betrag eingebracht, ohne Sonderzahlungen mit 678,90 Euro (es bleiben 572,25 Euro) und 748,85 Euro; mehr führende als Berechtigte: `none`. -/
theorem vorschuss290c_beispiele :
    vorschuss290c .abs1 .abwaerts .monat Existenzminimum.richtsatz2026 true 0 200000 50000 = ⟨50000, 0, 101560⟩ ∧
    vorschuss290c .abs1 .abwaerts .monat Existenzminimum.richtsatz2026 true 0 200000 150000 = ⟨86160, 48440, 65400⟩ ∧
    vorschuss290c .mitErhoehung .abwaerts .monat Existenzminimum.richtsatz2026 false 0 200000 150000 =
      ⟨90520, 33180, 76300⟩ ∧
    vorschussUnterhalt290c .abs1 .abwaerts .monat Existenzminimum.richtsatz2026 true 1 1 200000 50000 = some ⟨50000, 0, 63670⟩ ∧
    vorschussUnterhalt290c .mitErhoehung .abwaerts .monat Existenzminimum.richtsatz2026 true 1 1 200000 150000 =
      some ⟨64620, 85380, 49050⟩ ∧
    vorschussUnterhalt290c .mitErhoehung .abwaerts .monat Existenzminimum.richtsatz2026 false 1 1 200000 150000 =
      some ⟨67890, 74885, 57225⟩ ∧
    vorschussUnterhalt290c .abs1 .abwaerts .monat Existenzminimum.richtsatz2026 true 1 2 200000 50000 = none := by
  decide

/-- **§ 290c Abs 3 (für alle Eingaben):** Der Mehrbetrag aus einer Nachzahlung ist genau der Unterschied der pfändbaren Beträge (die Subtraktion schneidet nie ab) und bleibt unter der Nachzahlung zuzüglich eines Abrundungsschritts nach § 291 Abs 2. -/
theorem nachzahlung290c_hoechstens (z : Zeitraum) (r : Nat) (s : Bool) (n g a x : Nat) :
    pfaendbar z r s n (berechnungsgrundlage z g a) ≤ pfaendbar z r s n (berechnungsgrundlage z (g + x) a) ∧
    nachzahlung290c z r s n g a x < x + z.schritt := by
  have hm : berechnungsgrundlage z g a ≤ berechnungsgrundlage z (g + x) a :=
    abrunden_mono289 _ (by omega)
  refine ⟨pfaendbar_monoton z r s n hm, ?_⟩
  have h1 := abrunden_le289 z.schritt (g + x - a)
  have h2 := abrunden_gt289 z.schritt (g - a) (schritt_pos289 z)
  have h3 := freibetrag_monoton z r s n hm
  have h4 := freibetrag_le z r s n (berechnungsgrundlage z g a)
  have h5 := freibetrag_le z r s n (berechnungsgrundlage z (g + x) a)
  unfold nachzahlung290c pfaendbar
  unfold berechnungsgrundlage at *
  omega

/-- **§ 290c Abs 3 (Beispiele, Befund):** Eine Nachzahlung von 300 Euro zu 2 000 Euro erhöht den pfändbaren Betrag um 210 Euro; über der Höchstberechnungsgrundlage erhöht eine Nachzahlung von einem Cent zu 6 999,99 Euro den pfändbaren Betrag wegen der Abrundung auf 20 Euro um 20 Euro, also um mehr als die Nachzahlung. -/
theorem nachzahlung290c_beispiele :
    nachzahlung290c .monat Existenzminimum.richtsatz2026 true 0 200000 0 30000 = 21000 ∧
    nachzahlung290c .monat Existenzminimum.richtsatz2026 true 0 699999 0 1 = 2000 := by
  decide

/-- **§ 291 Abs 1 (Beispiele):** Abzuziehen sind Steuern und Pflichtbeiträge, BMSVG-Beiträge, entzogene Teile, entrichtete Kammerumlagen und Beiträge zu gleichwertiger Versicherung ohne Pflichtschutz; nicht ein geschuldeter, aber nicht entrichteter Beitrag, nicht eine Versicherung neben Pflichtschutz, nicht ein anderer Betrag. -/
theorem abzuziehen291_beispiele :
    abzuziehen291 (.z1 true) = .ja ∧ abzuziehen291 (.z1 false) = .nein ∧ abzuziehen291 .z1a = .ja ∧
    abzuziehen291 (.z2 .offen) = .offen ∧ abzuziehen291 (.z3 true true) = .ja ∧
    abzuziehen291 (.z3 true false) = .nein ∧ abzuziehen291 (.z3 false true) = .nein ∧
    abzuziehen291 (.z4 .ja true) = .ja ∧ abzuziehen291 (.z4 .ja false) = .nein ∧
    abzuziehen291 (.z4 .offen true) = .offen ∧ abzuziehen291 .anderer = .nein := by
  decide

/-- Hilfssatz: Ohne offene Posten rechnen beide Summen gleich. -/
private theorem summe291_entschieden (ps : List (Abzug291 × Nat)) (h : ∀ p ∈ ps, abzuziehen291 p.1 ≠ .offen) :
    summe291 true ps = summe291 false ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨a, b⟩ := p
    have ha := h (a, b) (List.mem_cons_self ..)
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp only [summe291, ht]
    revert ha
    cases abzuziehen291 a <;> simp

/-- Hilfssatz: Die hohe Summe ist nie kleiner als die tiefe. -/
private theorem summe291_le (ps : List (Abzug291 × Nat)) : summe291 false ps ≤ summe291 true ps := by
  induction ps with
  | nil => exact Nat.le_refl 0
  | cons p ps ih =>
    obtain ⟨a, b⟩ := p
    simp only [summe291]
    cases abzuziehen291 a <;> simp <;> omega

/-- **§ 291 mit `Existenzminimum` (Brücke, für alle Eingaben):** Die untere Berechnungsgrundlage ist nie größer als die obere, ebenso der pfändbare Betrag. Sind alle Posten entschieden, fallen beide zusammen und sind `Existenzminimum.berechnungsgrundlage` mit der Summe der abzuziehenden Posten. -/
theorem berechnungsgrundlage291_bruecke (z : Zeitraum) (r : Nat) (s : Bool) (n g : Nat) (ps : List (Abzug291 × Nat)) :
    (berechnungsgrundlage291 z g ps).1 ≤ (berechnungsgrundlage291 z g ps).2 ∧
    (pfaendbar291 z r s n g ps).1 ≤ (pfaendbar291 z r s n g ps).2 ∧
    ((∀ p ∈ ps, abzuziehen291 p.1 ≠ .offen) →
      berechnungsgrundlage291 z g ps = (berechnungsgrundlage z g (summe291 false ps), berechnungsgrundlage z g (summe291 false ps))) := by
  have hb : (berechnungsgrundlage291 z g ps).1 ≤ (berechnungsgrundlage291 z g ps).2 :=
    abrunden_mono289 _ (by have := summe291_le ps; omega)
  refine ⟨hb, pfaendbar_monoton z r s n hb, fun h => ?_⟩
  simp only [berechnungsgrundlage291, summe291_entschieden ps h]

/-- **§ 291 Abs 2 (Grenzen):** Monat: 1 999,99 Euro ergibt 1 980 Euro, 2 000 Euro bleiben; Woche: 49,99 Euro ergibt 45 Euro, 50 Euro bleiben; Tag: 1,99 Euro ergibt 1 Euro. Übersteigen die Abzüge den Bezug: null. Beispiel mit Posten: 2 500 Euro, 400 Euro Steuern und Beiträge, 100 Euro offene Versicherung, 50 Euro anderes: Grundlage 2 000 bis 2 100 Euro, pfändbar 484,40 bis 554,40 Euro. -/
theorem berechnungsgrundlage291_grenzen :
    berechnungsgrundlage291 .monat 199999 [] = (198000, 198000) ∧
    berechnungsgrundlage291 .monat 200000 [] = (200000, 200000) ∧
    berechnungsgrundlage291 .woche 4999 [] = (4500, 4500) ∧
    berechnungsgrundlage291 .woche 5000 [] = (5000, 5000) ∧
    berechnungsgrundlage291 .tag 199 [] = (100, 100) ∧
    berechnungsgrundlage291 .monat 10000 [(.z1 true, 20000)] = (0, 0) ∧
    berechnungsgrundlage291 .monat 250000 [(.z1 true, 40000), (.z4 .offen true, 10000), (.anderer, 5000)] = (200000, 210000) ∧
    pfaendbar291 .monat Existenzminimum.richtsatz2026 true 0 250000
      [(.z1 true, 40000), (.z4 .offen true, 10000), (.anderer, 5000)] = (48440, 55440) := by
  decide

end AustrianLawLean.EO.Forderungen289
