import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Erwachsenenschutz: Vertretungsarten, Beginn, Ende (§§ 24, 242, 245, 246, 258, 260 bis 275, 865 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB (Gesetzesnummer 10001622):
§ 24 (`NOR40193041`), § 242 (`NOR40193048`), § 245 (`NOR40193051`), § 246 (`NOR40269688`),
§ 258 (`NOR40193064`), § 260 (`NOR40193066`), § 262 (`NOR40193068`), § 263 (`NOR40193069`),
§ 264 (`NOR40193070`), § 266 (`NOR40193072`), § 267 (`NOR40193073`), § 268 (`NOR40193023`),
§ 269 (`NOR40193024`), § 270 (`NOR40193025`), § 271 (`NOR40193026`), § 274 (`NOR40269689`),
§ 865 (`NOR40193077`).

Zitate:
* **§ 24 Abs 2 ABGB:** „Entscheidungsfähig ist, wer die Bedeutung und die Folgen seines Handelns im
  jeweiligen Zusammenhang verstehen, seinen Willen danach bestimmen und sich entsprechend verhalten
  kann. Dies wird im Zweifel bei Volljährigen vermutet.“
* **§ 242 Abs 1 ABGB:** „Die Handlungsfähigkeit einer vertretenen Person wird durch eine
  Vorsorgevollmacht oder eine Erwachsenenvertretung nicht eingeschränkt.“
* **§ 242 Abs 3 ABGB:** „Schließt eine volljährige Person, die nicht entscheidungsfähig ist, ein
  Rechtsgeschäft des täglichen Lebens, das ihre Lebensverhältnisse nicht übersteigt, so wird dieses –
  sofern in diesem Bereich kein Genehmigungsvorbehalt nach Abs. 2 angeordnet wurde – mit der Erfüllung
  der sie treffenden Pflichten rückwirkend rechtswirksam.“
* **§ 865 Abs 3 ABGB:** „Rechtsgeschäftliches Handeln von nicht geschäftsfähigen Volljährigen ist zur
  Gänze unwirksam, es sei denn, sie haben für das betreffende Rechtsgeschäft einen vertretungsbefugten
  Vorsorgebevollmächtigten oder Erwachsenenvertreter. In diesem Fall ist das rechtsgeschäftliche Handeln
  mit Genehmigung des Vertreters und gegebenenfalls auch des Gerichts wirksam.“
* **§ 245 ABGB:** „(1) Eine Vorsorgevollmacht ist wirksam, wenn und soweit der Eintritt des
  Vorsorgefalls im Österreichischen Zentralen Vertretungsverzeichnis eingetragen ist. (2) Eine gewählte
  oder gesetzliche Erwachsenenvertretung entsteht mit ihrer Eintragung im Österreichischen Zentralen
  Vertretungsverzeichnis. (3) Eine gerichtliche Erwachsenenvertretung entsteht mit der Bestellung durch
  das Gericht.“ Und Abs 4: „Solange die Vertretungsbefugnis eines Vorsorgebevollmächtigten oder
  Erwachsenenvertreters im Österreichischen Zentralen Vertretungsverzeichnis eingetragen ist, besteht
  sie fort, auch wenn die vertretene Person im Wirkungsbereich ihres Vertreters handlungsfähig ist oder
  ihre Handlungsfähigkeit erlangt.“
* **§ 246 Abs 1 ABGB** (Auszug): „Die Vertretungsbefugnis des Vorsorgebevollmächtigten oder des
  Erwachsenenvertreters endet 1. mit dem Tod der vertretenen Person oder ihres Vertreters, 2. durch
  gerichtliche Entscheidung, 3. durch die Eintragung des Widerrufs oder der Kündigung einer
  Vorsorgevollmacht oder des Wegfalls des Vorsorgefalls im Österreichischen Zentralen
  Vertretungsverzeichnis, 4. durch die Eintragung des Widerrufs oder der Kündigung einer gewählten
  Erwachsenenvertretung im Österreichischen Zentralen Vertretungsverzeichnis, 5. bei einer gesetzlichen
  Erwachsenenvertretung durch die Eintragung des Widerspruchs der vertretenen Person oder ihres Vertreters
  im Österreichischen Zentralen Vertretungsverzeichnis oder mit dem Ablauf von drei Jahren, sofern sie
  nicht zuvor erneut eingetragen wird, oder 6. bei einer gerichtlichen Erwachsenenvertretung spätestens
  mit dem Ablauf von fünf Jahren nach Beschlussfassung erster Instanz über die Bestellung, sofern sie
  nicht erneuert wird; die Änderung oder Übertragung der Erwachsenenvertretung verlängert diese Frist
  nicht.“
* **§ 1503 Abs 27 Satz 1 ABGB** (`NOR40279769`): „§ 246 Abs. 1 Z 6 und § 275 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, treten
  mit 1. Juli 2025 in Kraft und sind auf alle ab diesem Zeitpunkt neu zu bestellenden und auf alle bereits eingerichteten gerichtlichen
  Erwachsenenvertretungen anzuwenden.“ Davor waren es drei Jahre (OGH 6 Ob 198/25y, Rz 12).
* **§ 1503 Abs 9 Z 10, 14 und 17 ABGB** (Auszüge): „10. Sachwalter, die vor dem 1. Juli 2018 bestellt wurden, sind nach dem 30. Juni 2018 gerichtliche
  Erwachsenenvertreter.“ Z 14 Satz 2: „Eine gerichtliche Erwachsenenvertretung im Sinn der Z 10 endet jedenfalls mit 1. Jänner 2024, es sei denn, es
  wurde davor ein Erneuerungsverfahren eingeleitet; diesfalls bleibt die Erwachsenenvertretung bis zur rechtskräftigen Entscheidung über die
  Erneuerung aufrecht.“ Z 17 Satz 1: „Vertretungsbefugnisse nächster Angehöriger, die vor dem 1. Juli 2018 registriert worden sind, bleiben bestehen und
  enden spätestens mit Ablauf des 30. Juni 2021.“
* **§ 123 Abs 1 Z 4 AußStrG** (`NOR40192615`): Der Beschluss über die Bestellung hat zu enthalten „den konkreten Zeitpunkt, in dem die
  Erwachsenenvertretung endet, wenn nicht zuvor ein Erneuerungsverfahren eingeleitet wird (§ 128)“.
* **§ 128 Abs 4 Satz 2 AußStrG** (`NOR40272257`): „Wurde vor dem in § 123 Abs. 1 Z 4 genannten Zeitpunkt ein Antrag auf Erneuerung gestellt oder das
  Verfahren über die Erneuerung von Amts wegen mit Beschluss eingeleitet, so bleibt die Bestellung des gerichtlichen Erwachsenenvertreters bis
  zur rechtskräftigen Entscheidung über die Erneuerung aufrecht.“
* **§ 260 ABGB:** „Eine Vorsorgevollmacht ist eine Vollmacht, die nach ihrem Inhalt dann wirksam werden
  soll, wenn der Vollmachtgeber die zur Besorgung der anvertrauten Angelegenheiten erforderliche
  Entscheidungsfähigkeit verliert.“
* **§ 262 Abs 1 ABGB:** „Die Vorsorgevollmacht ist vor einem Notar, einem Rechtsanwalt oder einem
  Erwachsenenschutzverein (§ 1 ErwSchVG) höchstpersönlich und schriftlich zu errichten.“ Abs 2: „Der
  Vollmachtgeber ist über 1. die Rechtsfolgen einer Vorsorgevollmacht, 2. die Möglichkeit, allgemein oder
  in bestimmten Angelegenheiten die Weitergabe der Vorsorgevollmacht zu untersagen oder eine gemeinsame
  Vertretung durch zwei oder mehrere Bevollmächtigte vorzusehen, sowie 3. die Möglichkeit des
  jederzeitigen Widerrufs persönlich zu belehren.“
* **§ 263 Abs 1 ABGB:** „Die Vorsorgevollmacht und der Eintritt des Vorsorgefalls sind von einem Notar,
  einem Rechtsanwalt oder einem Erwachsenenschutzverein (§ 1 ErwSchVG) im Österreichischen Zentralen
  Vertretungsverzeichnis einzutragen. Der Eintritt des Vorsorgefalls darf nur insoweit eingetragen
  werden, als der Vollmachtgeber die zur Besorgung der anvertrauten Angelegenheiten erforderliche
  Entscheidungsfähigkeit verloren hat.“ Abs 2 (Auszug): „Hegt der Notar, der Rechtsanwalt oder der
  Mitarbeiter des Erwachsenenschutzvereins begründete Zweifel am Vorliegen der Entscheidungsfähigkeit des
  Vollmachtgebers im Zeitpunkt der Errichtung der Vorsorgevollmacht, am Eintritt des Vorsorgefalls oder
  an der Eignung des Bevollmächtigten, so hat er die Errichtung der Vorsorgevollmacht bzw. die
  Eintragung des Vorsorgefalls abzulehnen“.
* **§ 264 ABGB:** „Soweit eine volljährige Person ihre Angelegenheiten aufgrund einer psychischen
  Krankheit oder einer vergleichbaren Beeinträchtigung ihrer Entscheidungsfähigkeit nicht für sich selbst
  besorgen kann, dafür keinen Vertreter hat und eine Vorsorgevollmacht nicht mehr errichten kann, aber
  noch fähig ist, die Bedeutung und Folgen einer Bevollmächtigung in Grundzügen zu verstehen, ihren
  Willen danach zu bestimmen und sich entsprechend zu verhalten, kann sie eine oder mehrere ihr nahe
  stehende Personen als Erwachsenenvertreter zur Besorgung dieser Angelegenheiten auswählen.“
* **§ 266 Abs 1 ABGB:** „Die Vereinbarung einer gewählten Erwachsenenvertretung muss höchstpersönlich und
  schriftlich vor einem Notar, einem Rechtsanwalt oder einem Erwachsenenschutzverein (§ 1 ErwSchVG)
  errichtet werden.“ § 267 Abs 2 und § 270 Abs 2 verlangen dieselbe Ablehnung der Eintragung bei
  begründeten Zweifeln.
* **§ 268 Abs 1 ABGB:** „Eine volljährige Person kann in den in § 269 angeführten Angelegenheiten von
  einem oder mehreren nächsten Angehörigen vertreten werden, soweit sie 1. diese Angelegenheiten aufgrund
  einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung ihrer Entscheidungsfähigkeit
  nicht ohne Gefahr eines Nachteils für sich selbst besorgen kann, 2. dafür keinen Vertreter hat, 3.
  einen solchen nicht mehr wählen kann oder will und 4. der gesetzlichen Erwachsenenvertretung nicht vorab
  widersprochen hat und dies im Österreichischen Zentralen Vertretungsregister registriert wurde.“
  Abs 2: „Nächste Angehörige sind die Eltern und Großeltern, volljährige Kinder und Enkelkinder,
  Geschwister, Nichten und Neffen der volljährigen Person, ihr Ehegatte oder eingetragener Partner und
  ihr Lebensgefährte, wenn dieser mit ihr seit mindestens drei Jahren im gemeinsamen Haushalt lebt, sowie
  die von der volljährigen Person in einer Erwachsenenvertreter-Verfügung bezeichnete Person.“
* **§ 269 Abs 1 ABGB** (Auszug): „Die Vertretungsbefugnisse können folgende Bereiche betreffen: 1.
  Vertretung in Verwaltungsverfahren und verwaltungsgerichtlichen Verfahren, 2. Vertretung in
  gerichtlichen Verfahren, 3. Verwaltung von Einkünften, Vermögen und Verbindlichkeiten, 4. Abschluss von
  Rechtsgeschäften zur Deckung des Pflege- und Betreuungsbedarfs, 5. Entscheidung über medizinische
  Behandlungen und Abschluss von damit im Zusammenhang stehenden Verträgen, 6. Änderung des Wohnortes und
  Abschluss von Heimverträgen, 7. Vertretung in nicht in Z 5 und 6 genannten personenrechtlichen
  Angelegenheiten sowie 8. Abschluss von nicht in Z 4 bis 6 genannten Rechtsgeschäften.“ Abs 2: „Vom
  Wirkungsbereich der in Abs. 1 Z 3 bis 8 geregelten Angelegenheiten ist immer auch die Vertretung vor
  Gericht […] mitumfasst“.
* **§ 271 ABGB:** „Einer volljährigen Person ist vom Gericht auf ihren Antrag oder von Amts wegen
  insoweit ein gerichtlicher Erwachsenenvertreter zu bestellen, als 1. sie bestimmte Angelegenheiten
  aufgrund einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung ihrer
  Entscheidungsfähigkeit nicht ohne Gefahr eines Nachteils für sich selbst besorgen kann, 2. sie dafür
  keinen Vertreter hat, 3. sie einen solchen nicht wählen kann oder will und 4. eine gesetzliche
  Erwachsenenvertretung nicht in Betracht kommt.“
* **§ 274 Abs 1 bis 3 ABGB:** „Zum Erwachsenenvertreter ist vorrangig mit deren Zustimmung die Person zu
  bestellen, die aus einer Vorsorgevollmacht, einer Vereinbarung einer gewählten Erwachsenenvertretung
  oder einer Erwachsenenvertreter-Verfügung hervorgeht.“ „Ist eine solche Person nicht verfügbar oder
  geeignet, so ist mit deren Zustimmung eine der volljährigen Person nahestehende und für die Aufgabe
  geeignete Person zu bestellen.“ „Kommt eine solche Person nicht in Betracht, so ist mit dessen
  Zustimmung ein Erwachsenenschutzverein (§ 1 ErwSchVG) zu bestellen.“ Abs 4: „Ist auch die Bestellung
  eines Erwachsenenschutzvereins nicht möglich, so ist – nach Maßgabe des § 275 – ein Notar
  (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) oder mit deren Zustimmung eine andere
  geeignete Person zu bestellen.“
* **§ 258 Abs 4 ABGB:** „Vertretungshandlungen eines Erwachsenenvertreters in Vermögensangelegenheiten
  bedürfen zu ihrer Rechtswirksamkeit der Genehmigung des Gerichtes, sofern die Vermögensangelegenheit
  nicht zum ordentlichen Wirtschaftsbetrieb gehört.“ Abs 5: „Ist ein Vorsorgebevollmächtigter mit der
  Verwaltung des Vermögens oder des Einkommens der vertretenen Person betraut, so gelten die §§ 215 bis
  221, soweit dies in der Vorsorgevollmacht verfügt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §246" --gericht Justiz` (24 Treffer, die ersten zehn angesehen) und
mit `Abs1 Z6`.
* **OGH RS0143702** (9Ob122/25v u. a., `ECLI:AT:OGH0002:2026:RS0143702`): »Die Frist für den Ablauf der
  gerichtlichen Erwachsenenvertretung ist eine Höchstfrist, die das Gericht nicht ausschöpfen muss.« Das
  Modell setzt das um: Maßgeblich ist der Tag, den der Beschluss nennt (`Befristung.festgesetzt`).
* **OGH 6 Ob 198/25y** (18. 3. 2026, `JJT_20260318_OGH0002_0060OB00198_25Y0000_000`, Rz 18 und 23, im Anschluss an 9 Ob 122/25v): Das Gericht lege mit dem
  im Spruch angegebenen Zeitpunkt »konstitutiv die konkrete (weitere) Dauer der gerichtlichen Erwachsenenvertretung (im Rahmen der anzuwendenden
  gesetzlichen Höchstfrist) fest«. Eine spätere Verlängerung der Höchstfrist ändert diesen Tag nicht. Wurde der Antrag auf Erneuerung vorher
  gestellt, bleibt die Bestellung bis zur rechtskräftigen Entscheidung aufrecht (Rz 36).
* **OGH RS0143717** (6Ob198/25y u. a., `ECLI:AT:OGH0002:2026:RS0143717`): »Eine Verlängerung einer
  aufrechten gerichtlichen Erwachsenenvertretung nach § 246 Abs 1 Z 6 ABGB idF BudgetbegleitG 2025, BGBl
  I 2025/25, und § 1503 Abs 27 ABGB um zwei Jahre ohne Durchführung eines Erneuerungsverfahrens ist
  nicht zulässig.« Ein vor dem 1. Juli 2025 festgesetzter Tag gilt darum im Modell weiter; die fünf Jahre gelten erst für neue Beschlüsse. Nennt ein
  älterer Beschluss keinen Tag, ist das Ergebnis zwischen drei und fünf Jahren `offen`.

## Befunde

* **Vorrang der Vertretungsarten (`gerichtlich_nur_ohne_andere_moeglichkeit`, `hoechstens_eine_art`):**
  Eine gerichtliche Erwachsenenvertretung kommt nur in Betracht, wenn weder die gewählte noch die
  gesetzliche möglich ist; die Voraussetzungen der drei Arten schließen einander im Modell aus. Hat die
  Person schon einen Vertreter, ist keine der drei Arten vorgesehen (`mit_vertreter_keine_neue`).
* **Eintragung entscheidet (`vorsorge_ohne_eintragung_unwirksam`, `gerichtlich_ohne_register`):**
  Eine Vorsorgevollmacht wirkt erst mit der Eintragung des Vorsorgefalls, gewählte und gesetzliche
  Erwachsenenvertretung entstehen erst mit der Eintragung im ÖZVV. Die gerichtliche entsteht mit der
  Bestellung. Die Eintragung gilt fort, auch wenn die Person wieder entscheidungsfähig ist
  (`besteht_trotz_handlungsfaehigkeit`).
* **Die Frist ist je nach Art verschieden (`gesetzlich_endet_frueher`, `abgelaufen_monoton`):** Die
  gesetzliche Erwachsenenvertretung endet mit dem Ablauf von drei Jahren, die gerichtliche an dem Tag, den der Beschluss nennt, spätestens nach
  fünf Jahren, jeweils vom Beginn oder der Erneuerung an; am letzten Tag besteht sie noch (`bis_zum_letzten_tag_nicht_abgelaufen`); Widerspruch gibt es nur bei der
  gesetzlichen, Widerruf nur bei Vorsorgevollmacht und gewählter Vertretung (der Widerspruch ist durch
  `widerspruch_nur_gesetzlich` bewiesen, der Widerruf nur durch Beispiele, siehe `beendetDurch`).
* **Vertretung nimmt die Handlungsfähigkeit nicht (`vertretung_schraenkt_nicht_ein`):** Wer
  entscheidungsfähig ist, handelt wirksam, auch mit Erwachsenenvertreter; nur bei einem gerichtlich
  angeordneten Genehmigungsvorbehalt braucht es die Genehmigung. Wer nicht entscheidungsfähig ist und
  keinen vertretungsbefugten Vertreter hat, handelt unwirksam; Alltagsgeschäfte werden mit der Erfüllung
  rückwirkend wirksam (`ohne_vertreter_unwirksam`, `alltagsgeschaeft_mit_erfuellung`).
* **Bestellungsreihenfolge (`vorrang_der_vorsorge`, `verein_nur_ohne_nahestehende`):** Nach § 274 ist
  zuerst die aus Vorsorgevollmacht, Vereinbarung oder Verfügung hervorgehende Person zu bestellen, dann
  eine nahestehende, dann ein Erwachsenenschutzverein, zuletzt Notar, Rechtsanwalt oder andere Person.
  Verfügbarkeit und Eignung sind Parameter.

**Annahmen:** (1) Die Fristen des § 246 rechnen in Kalendertagen (§ 902 Abs 2 ABGB, `NOR12018626`): Der letzte Tag ist der Tag mit derselben Zahl im
letzten Jahr, fehlt er, der letzte des Monats. An diesem Tag besteht die Vertretung noch; dasselbe gilt für den im Beschluss genannten Tag
(Folgerung aus „mit dem Ablauf“). (2) Ein freier letzter Tag rückt nicht. § 903 Satz 3 ABGB und Art 5 EuFrÜb setzen eine Erklärung, Leistung oder
Handlung voraus, die in der Frist vorzunehmen ist; hier endet die Vertretung durch bloßen Zeitablauf, und die Erneuerung muss „zuvor“ geschehen
(Folgerung, keine Entscheidung gefunden: Entscheidungstexte der Justiz, 23. 12. 2026, ‚Erwachsenenvertretung‘ mit ‚mit Ablauf von drei Jahren‘,
‚mit dem Ablauf von drei Jahren‘ und ‚§ 902‘, vier Texte gelesen). (3) Nennt der Beschluss einen späteren Tag als die Höchstfrist, gilt die Höchstfrist
(„spätestens“). (4) Liegt der Beginn
vor dem 1. Juli 2018, gilt § 1503 Abs 9: Die Sachwalterschaft endet „mit 1. Jänner 2024“; ob dieser Tag noch dazugehört, sagt der Wortlaut nicht, an
diesem Tag ist das Ergebnis `offen`. Die Vertretung durch nächste Angehörige endet mit Ablauf des 30. Juni 2021. Ein in einem alten Beschluss
genannter früherer Tag ist nicht geprüft und ergibt bis zum 1. Jänner 2024 `offen`.

## Nicht modelliert

* Ob eine psychische Krankheit oder vergleichbare Beeinträchtigung vorliegt, ob jemand ohne Gefahr eines
  Nachteils für sich selbst handeln kann und ob eine Person entscheidungsfähig ist (§ 24 Abs 2): Parameter.
  Auch Eignung und Zustimmung bei der Bestellung (§ 274), die Auswahl nach den Wünschen der Person
  (§ 273) und die Notarpflichten nach § 275.
* Die Wirkung des Widerspruchs im Einzelnen und das Gerichtsverfahren (AußStrG). Die Erwachsenenvertreter-
  Verfügung (§ 244) steht in `ABGB.ErwachsenenvertretungGrundsaetze`, die Vertretung vor Gericht bei
  gewählter Vertretung (§ 265 Abs 4), die Auswahl (§ 273) und die Ablehnung durch Notare (§ 275) in
  `ABGB.ErwachsenenvertretungBestellung`, Berichts- und Rechnungslegungspflichten (§ 259) in
  `ABGB.ErwachsenenvertreterPflichten`, die Entschädigung (§ 276) in `ABGB.ErwachsenenvertreterEntschaedigung`,
  die Kuratel (§§ 277 ff) in `ABGB.Kuratel`.
* § 258 Abs 5: Für Vorsorgebevollmächtigte gilt die Gerichtsgenehmigung nur, wenn die Vollmacht das
  verfügt; das Modell gibt dafür `none` (kennt die Vollmacht nicht).
* Der Vorsorgefall beim Wegfall der Entscheidungsfähigkeit im Einzelnen (ärztliches Zeugnis, § 140h NO).
* Übergangsrecht zum Zweiten Erwachsenenschutz-Gesetz, außer dem Ende der älteren Vertretungen (§ 1503 Abs 9 Z 10, 14 und 17).
* Die Fassung ab 1. Jänner 2029 (AP 108, `NOR40272240`): § 274 Abs 1 bis 4 sind wörtlich gleich, Abs 5 (Notar
  oder Rechtsanwalt „vor allem dann“, wenn die Besorgung der Angelegenheiten vorwiegend Rechtskenntnisse
  erfordert) steht wieder im Gesetz; bis 31. Dezember 2028 steht dieser Inhalt in § 275 Abs 1
  (`NOR40269690`), ab 2029 hat § 275 eine andere Fassung (`NOR40272241`, nur noch Ablehnungsgründe;
  § 1503 Abs 27, `NOR40279769`). Das Modell nutzt weder Abs 5 noch § 275 und bleibt gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 242, 245, 246, 258, 260 bis 274, 865 ABGB, OGH RS0143702, RS0143717 | `hoechstens_eine_art`, `gerichtlich_nur_ohne_andere_moeglichkeit`, `gesetzlich_endet_frueher`, `vertretung_schraenkt_nicht_ein`, `vorrang_der_vorsorge`

namespace AustrianLawLean.ABGB.Erwachsenenschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die vier Vertretungsarten: Vorsorgevollmacht (§§ 260 ff), gewählte (§§ 264 ff), gesetzliche
    (§§ 268 ff) und gerichtliche Erwachsenenvertretung (§§ 271 ff). -/
inductive Art where
  | vorsorgevollmacht
  | gewaehlt
  | gesetzlich
  | gerichtlich
  deriving DecidableEq, Repr

/-- Die Bereiche der Vertretungsbefugnis nach § 269 Abs 1 Z 1 bis 8 ABGB (der Katalog steht
    ausdrücklich bei der gesetzlichen Erwachsenenvertretung; das Modell verwendet ihn für alle Arten). -/
inductive Bereich where
  /-- Z 1: Vertretung in Verwaltungsverfahren und verwaltungsgerichtlichen Verfahren. -/
  | verwaltungsverfahren
  /-- Z 2: Vertretung in gerichtlichen Verfahren. -/
  | gerichtsverfahren
  /-- Z 3: Verwaltung von Einkünften, Vermögen und Verbindlichkeiten. -/
  | vermoegen
  /-- Z 4: Rechtsgeschäfte zur Deckung des Pflege- und Betreuungsbedarfs. -/
  | pflegeBetreuung
  /-- Z 5: Entscheidung über medizinische Behandlungen und damit zusammenhängende Verträge. -/
  | medizin
  /-- Z 6: Änderung des Wohnortes und Abschluss von Heimverträgen. -/
  | wohnortHeim
  /-- Z 7: Sonstige personenrechtliche Angelegenheiten. -/
  | personenrechtSonst
  /-- Z 8: Sonstige Rechtsgeschäfte. -/
  | rechtsgeschaefteSonst
  deriving DecidableEq, Repr

/-- § 269 Abs 2: Bei den Bereichen Z 3 bis 8 ist die Vertretung vor Gericht immer mitumfasst; Z 2 ist
    sie selbst; bei Z 1 (Verwaltungsverfahren) ist sie nicht kraft Abs 2 mitumfasst (Abs 2 nennt Z 1
    nicht; das Modell liest das als „nicht mitumfasst“). -/
def Bereich.vertretungVorGericht : Bereich → Bool
  | .verwaltungsverfahren => false
  | _ => true

/-! ## Welche Art kommt in Betracht? (§§ 264, 268, 271) -/

/-- Die Lage einer volljährigen Person. Die unbestimmten Begriffe sind Parameter. -/
structure Lage where
  /-- Die Person ist volljährig (§§ 264, 268, 271). -/
  volljaehrig : Bool := true
  /-- Die Person kann ihre Angelegenheiten aufgrund einer psychischen Krankheit oder einer
      vergleichbaren Beeinträchtigung der Entscheidungsfähigkeit nicht (ohne Gefahr eines Nachteils)
      besorgen (§ 264, § 268 Abs 1 Z 1, § 271 Z 1). Wertung, daher Parameter. -/
  beeintraechtigung : Bool := true
  /-- Die Person hat für die Angelegenheit schon einen Vertreter (§ 264, § 268 Z 2, § 271 Z 2). -/
  hatVertreter : Bool := false
  /-- Die Person kann noch eine Vorsorgevollmacht errichten (§ 264). -/
  kannVorsorgevollmachtErrichten : Bool := false
  /-- Die Person versteht die Bedeutung und Folgen einer Bevollmächtigung in Grundzügen (§ 264). -/
  kannWaehlen : Bool := false
  /-- Die Person will einen Erwachsenenvertreter wählen (§ 268 Abs 1 Z 3, § 271 Z 3). -/
  willWaehlen : Bool := false
  /-- Es gibt eine nahe stehende Person, die gewählt werden könnte (§ 264). -/
  nahestehendePerson : Bool := false
  /-- Es gibt einen nächsten Angehörigen im Sinn des § 268 Abs 2. -/
  naechsterAngehoeriger : Bool := false
  /-- Die Person hat der gesetzlichen Erwachsenenvertretung vorab widersprochen, und das ist im
      Register eingetragen (§ 268 Abs 1 Z 4). -/
  widerspruchRegistriert : Bool := false
  deriving DecidableEq, Repr

/-- § 264: Voraussetzungen der gewählten Erwachsenenvertretung (die Person will wählen). -/
def gewaehltMoeglich (l : Lage) : Bool :=
  l.volljaehrig && l.beeintraechtigung && !l.hatVertreter && !l.kannVorsorgevollmachtErrichten
    && l.kannWaehlen && l.willWaehlen && l.nahestehendePerson

/-- § 268 Abs 1 Z 1 bis 4: Voraussetzungen der gesetzlichen Erwachsenenvertretung; ein nächster
    Angehöriger nach Abs 2 muss vorhanden sein. -/
def gesetzlichMoeglich (l : Lage) : Bool :=
  l.volljaehrig && l.beeintraechtigung && !l.hatVertreter && !(l.kannWaehlen && l.willWaehlen)
    && !l.widerspruchRegistriert && l.naechsterAngehoeriger

/-- § 271 Z 1 bis 4: Voraussetzungen der gerichtlichen Erwachsenenvertretung; Z 4 (eine gesetzliche
    Erwachsenenvertretung kommt nicht in Betracht) ist als Verneinung von `gesetzlichMoeglich`
    umgesetzt. -/
def gerichtlichMoeglich (l : Lage) : Bool :=
  l.volljaehrig && l.beeintraechtigung && !l.hatVertreter && !(l.kannWaehlen && l.willWaehlen)
    && !(l.naechsterAngehoeriger && !l.widerspruchRegistriert)

/-- Die Art, die für die Person in Betracht kommt: gewählt vor gesetzlich vor gerichtlich. `none`
    heißt: Keine der drei Arten ist nach den Voraussetzungen vorgesehen (zum Beispiel weil die Person
    schon einen Vertreter hat, noch selbst handeln kann oder will und kann wählen, aber keine nahestehende
    Person da ist); das Gesetz regelt das nicht als eigene Rechtsfolge. Dass die Person noch eine
    Vorsorgevollmacht errichten könnte, schließt nur die gewählte Vertretung aus
    (`kannVorsorgevollmachtErrichten` steht nur in `gewaehltMoeglich`); die gesetzliche und die
    gerichtliche bleiben im Modell möglich (§ 268 Abs 1 Z 3: „nicht mehr wählen kann oder will“). -/
def welcheArt (l : Lage) : Option Art :=
  if gewaehltMoeglich l then some .gewaehlt
  else if gesetzlichMoeglich l then some .gesetzlich
  else if gerichtlichMoeglich l then some .gerichtlich
  else none

set_option synthInstance.maxSize 1024 in
/-- Befund: Die Voraussetzungen der gewählten, der gesetzlichen und der gerichtlichen Vertretung
    schließen einander paarweise aus (§ 268 Abs 1 Z 3 und § 271 Z 3 und 4). -/
theorem hoechstens_eine_art (l : Lage) :
    (gewaehltMoeglich l = true → gesetzlichMoeglich l = false) ∧
    (gewaehltMoeglich l = true → gerichtlichMoeglich l = false) ∧
    (gesetzlichMoeglich l = true → gerichtlichMoeglich l = false) := by
  cases l with
  | mk a b c d e f g h i =>
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;>
      cases h <;> cases i <;> simp [gewaehltMoeglich, gesetzlichMoeglich, gerichtlichMoeglich]

/-- Befund (§ 271 Z 4, Subsidiarität): Die gerichtliche Erwachsenenvertretung kommt nur in Betracht,
    wenn weder die gewählte noch die gesetzliche möglich ist. -/
theorem gerichtlich_nur_ohne_andere_moeglichkeit (l : Lage) (h : welcheArt l = some .gerichtlich) :
    gewaehltMoeglich l = false ∧ gesetzlichMoeglich l = false := by
  unfold welcheArt at h
  cases h1 : gewaehltMoeglich l <;> cases h2 : gesetzlichMoeglich l <;> simp_all

/-- Befund (§ 264, § 268 Abs 1 Z 2, § 271 Z 2): Hat die Person schon einen Vertreter, so ist keine
    neue Vertretung vorgesehen. -/
theorem mit_vertreter_keine_neue (l : Lage) (h : l.hatVertreter = true) : welcheArt l = none := by
  simp [welcheArt, gewaehltMoeglich, gesetzlichMoeglich, gerichtlichMoeglich, h]

/-- Beispiele: Eine Tochter vertritt die demente Mutter gesetzlich (die Mutter kann nicht mehr wählen,
    keine Vorsorgevollmacht, kein Widerspruch); mit Widerspruch oder ohne Angehörige bleibt die
    gerichtliche; wer noch wählen kann und will, wählt; wer schon einen Vertreter hat, braucht keine
    neue Art. -/
example :
    welcheArt { naechsterAngehoeriger := true } = some .gesetzlich ∧
    welcheArt { naechsterAngehoeriger := true, widerspruchRegistriert := true } = some .gerichtlich ∧
    welcheArt {} = some .gerichtlich ∧
    welcheArt { kannWaehlen := true, willWaehlen := true, nahestehendePerson := true,
                naechsterAngehoeriger := true } = some .gewaehlt ∧
    welcheArt { hatVertreter := true } = none ∧
    welcheArt { kannWaehlen := true, willWaehlen := true } = none := by
  decide

/-! ## Beginn und Registrierung (§§ 245, 262 bis 270) -/

/-- § 245: Die Vertretung ist entstanden. `imZvv`: Bei der Vorsorgevollmacht ist der Eintritt des
    Vorsorgefalls im Österreichischen Zentralen Vertretungsverzeichnis eingetragen (Abs 1), bei der
    gewählten und gesetzlichen die Erwachsenenvertretung (Abs 2). `bestellt`: das Gericht hat bestellt
    (Abs 3). -/
def entstanden (a : Art) (imZvv bestellt : Bool) : Bool :=
  match a with
  | .vorsorgevollmacht => imZvv
  | .gewaehlt => imZvv
  | .gesetzlich => imZvv
  | .gerichtlich => bestellt

/-- Befund (§ 245 Abs 1): Eine Vorsorgevollmacht ohne eingetragenen Vorsorgefall ist nicht wirksam,
    auch wenn die Vollmacht errichtet wurde. -/
theorem vorsorge_ohne_eintragung_unwirksam (bestellt : Bool) :
    entstanden .vorsorgevollmacht false bestellt = false := rfl

/-- Befund (§ 245 Abs 3): Die gerichtliche Erwachsenenvertretung hängt nicht vom Register ab. -/
theorem gerichtlich_ohne_register (imZvv : Bool) : entstanden .gerichtlich imZvv true = true := rfl

/-- § 245 Abs 4: Solange die Vertretungsbefugnis eingetragen ist, besteht sie fort, unabhängig davon,
    ob die vertretene Person im Wirkungsbereich handlungsfähig ist oder wird. -/
def besteht (eingetragen _personEntscheidungsfaehig : Bool) : Bool := eingetragen

/-- Befund (§ 245 Abs 4): Die Eintragung bleibt, auch wenn die Person die Entscheidungsfähigkeit
    wiedererlangt; dann ist der Wegfall des Vorsorgefalls (§ 263 Abs 3) oder der Widerruf einzutragen. -/
theorem besteht_trotz_handlungsfaehigkeit (e p : Bool) : besteht e p = besteht e false := rfl

/-- Form der Errichtung einer Vorsorgevollmacht (§ 262) oder der Vereinbarung über eine gewählte
    Erwachsenenvertretung (§ 266). -/
structure Form where
  /-- Höchstpersönlich errichtet (§ 262 Abs 1, § 266 Abs 1). -/
  hoechstpersoenlich : Bool
  /-- Schriftlich errichtet. -/
  schriftlich : Bool
  /-- Vor einem Notar, einem Rechtsanwalt oder einem Erwachsenenschutzverein. -/
  vorBerufsperson : Bool
  /-- Persönlich belehrt (§ 262 Abs 2, § 266 Abs 2). -/
  belehrt : Bool
  /-- Die Belehrung ist in der Urkunde dokumentiert (§ 262 Abs 2 Satz 2, § 266 Abs 2 Satz 2). -/
  belehrungDokumentiert : Bool
  deriving DecidableEq, Repr

/-- Die Formerfordernisse der §§ 262 und 266 sind erfüllt. -/
def Form.erfuellt (f : Form) : Bool :=
  f.hoechstpersoenlich && f.schriftlich && f.vorBerufsperson && f.belehrt && f.belehrungDokumentiert

/-- Ergebnis der Prüfung vor der Eintragung ins ÖZVV. -/
inductive Eintragung where
  /-- Die Eintragung erfolgt. -/
  | eintragen
  /-- Die Eintragung ist abzulehnen (begründete Zweifel); bei Anhaltspunkten für Gefährdung ist das
      Pflegschaftsgericht zu verständigen. -/
  | ablehnen
  deriving DecidableEq, Repr

/-- §§ 263 Abs 2, 267 Abs 2, 270 Abs 2: Hegt der Notar, Rechtsanwalt oder Mitarbeiter des Vereins
    begründete Zweifel (an der Entscheidungsfähigkeit bei Errichtung, am Vorsorgefall, an den
    Voraussetzungen oder an der Eignung des Vertreters), hat er die Eintragung abzulehnen. Die
    gerichtliche Erwachsenenvertretung wird nicht von diesen Personen eingetragen (`none`). -/
def eintragung (a : Art) (begruendeZweifel : Bool) : Option Eintragung :=
  match a with
  | .gerichtlich => none
  | _ => some (if begruendeZweifel then .ablehnen else .eintragen)

/-- Befund: Bei begründeten Zweifeln wird nie eingetragen (alle drei registrierbaren Arten). -/
theorem zweifel_keine_eintragung (a : Art) (h : a ≠ .gerichtlich) :
    eintragung a true = some .ablehnen := by
  cases a <;> simp_all [eintragung]

/-- § 263 Abs 1 Satz 2: Der Eintritt des Vorsorgefalls darf nur eingetragen werden, soweit der
    Vollmachtgeber die erforderliche Entscheidungsfähigkeit verloren hat. -/
def vorsorgefallEintragbar (entscheidungsfaehigkeitVerloren : Bool) : Bool :=
  entscheidungsfaehigkeitVerloren

/-- Beispiele: Die Form ist erfüllt, wenn alles vorliegt, und nicht, wenn die Belehrung nicht
    dokumentiert ist; Entstehen und Eintragen erreichen beide Ausgänge; der Vorsorgefall ist nur bei
    verlorener Entscheidungsfähigkeit eintragbar. -/
example :
    ({ hoechstpersoenlich := true, schriftlich := true, vorBerufsperson := true, belehrt := true,
       belehrungDokumentiert := true } : Form).erfuellt = true ∧
    ({ hoechstpersoenlich := true, schriftlich := true, vorBerufsperson := true, belehrt := true,
       belehrungDokumentiert := false } : Form).erfuellt = false ∧
    entstanden .vorsorgevollmacht true false = true ∧
    entstanden .gesetzlich false false = false ∧
    entstanden .gerichtlich false true = true ∧
    eintragung .gewaehlt false = some .eintragen ∧
    eintragung .gesetzlich true = some .ablehnen ∧
    eintragung .gerichtlich false = none ∧
    vorsorgefallEintragbar true = true ∧ vorsorgefallEintragbar false = false := by
  decide

/-! ## Ende (§ 246) -/

/-- Beendigungsgründe nach § 246 Abs 1 Z 1 bis 6. -/
inductive Endegrund where
  /-- Z 1: Tod der vertretenen Person oder des Vertreters. -/
  | tod
  /-- Z 2: gerichtliche Entscheidung. -/
  | gerichtlicheEntscheidung
  /-- Z 3 und 4: eingetragener Widerruf oder eingetragene Kündigung. -/
  | widerrufEingetragen
  /-- Z 3: eingetragener Wegfall des Vorsorgefalls. -/
  | vorsorgefallWegfallEingetragen
  /-- Z 5: eingetragener Widerspruch gegen die gesetzliche Erwachsenenvertretung. -/
  | widerspruchEingetragen
  /-- Z 5 und 6: Ablauf der Frist ohne Erneuerung. -/
  | fristablauf
  deriving DecidableEq, Repr

/-- § 246 Abs 1: Welcher Grund beendet welche Art. -/
def beendetDurch : Art → Endegrund → Bool
  | _, .tod => true
  | _, .gerichtlicheEntscheidung => true
  | .vorsorgevollmacht, .widerrufEingetragen => true
  | .vorsorgevollmacht, .vorsorgefallWegfallEingetragen => true
  | .gewaehlt, .widerrufEingetragen => true
  | .gesetzlich, .widerspruchEingetragen => true
  | .gesetzlich, .fristablauf => true
  | .gerichtlich, .fristablauf => true
  | _, _ => false

/-- Befund (§ 246 Abs 1 Z 5): Den Widerspruch gibt es nur bei der gesetzlichen Erwachsenenvertretung. -/
theorem widerspruch_nur_gesetzlich (a : Art) :
    beendetDurch a .widerspruchEingetragen = true → a = .gesetzlich := by
  cases a <;> simp [beendetDurch]

/-- Befund (§ 246 Abs 1 Z 3 bis 6): Eine gerichtliche Erwachsenenvertretung endet nur durch Tod,
    gerichtliche Entscheidung oder Fristablauf, nicht durch Widerruf, Widerspruch oder Wegfall. -/
theorem gerichtlich_nicht_durch_eintragung (g : Endegrund)
    (h : beendetDurch .gerichtlich g = true) :
    g = .tod ∨ g = .gerichtlicheEntscheidung ∨ g = .fristablauf := by
  cases g <;> simp_all [beendetDurch]

/-- Tatsachen zum Fristablauf (§ 246 Abs 1 Z 5 und 6). Keine Voreinstellungen. -/
structure Befristung where
  /-- Gesetzlich: Tag der letzten Eintragung. Gerichtlich: Tag des Beschlusses erster Instanz über die Bestellung oder die letzte Erneuerung; die
      Änderung oder Übertragung verlängert die Frist nicht und zählt nicht. -/
  beginn : Datum
  /-- Gerichtlich: der Tag, den der Beschluss als Ende nennt (§ 123 Abs 1 Z 4 AußStrG); `none`, wenn er keinen nennt. Bei den anderen Arten ohne
      Bedeutung. -/
  festgesetzt : Option Datum
  /-- Gerichtlich: Die Erneuerung wurde vor dem Ende beantragt oder eingeleitet und ist noch nicht rechtskräftig entschieden (§ 128 Abs 4 AußStrG). -/
  erneuerungAnhaengig : Bool
  deriving DecidableEq, Repr

/-- § 246 Abs 1 Z 5 und 6: Der frühestmögliche und der spätestmögliche letzte Tag der Vertretung. Gesetzlich drei Jahre. Gerichtlich der festgesetzte
    Tag, höchstens fünf Jahre; ohne festgesetzten Tag fünf Jahre, bei einem Beschluss vor dem 1. 7. 2025 (damals drei Jahre) einer der beiden.
    Beginn vor dem 1. 7. 2018 (§ 1503 Abs 9): Vertretung durch nächste Angehörige bis 30. 6. 2021 (Z 17), Sachwalter bis 31. 12. 2023 oder 1. 1. 2024
    (Z 14, „mit 1. Jänner 2024“). Vorsorgevollmacht und gewählte Vertretung sind nicht befristet (`none`). -/
def letzteTage (a : Art) (b : Befristung) : Option (Datum × Datum) :=
  if Datum.lt b.beginn ⟨2018, 7, 1⟩ then
    match a, b.festgesetzt with
    | .gesetzlich, _ => some (⟨2021, 6, 30⟩, ⟨2021, 6, 30⟩)
    | .gerichtlich, some d => some (if Datum.lt d ⟨2023, 12, 31⟩ then d else ⟨2023, 12, 31⟩, ⟨2024, 1, 1⟩)
    | .gerichtlich, none => some (⟨2023, 12, 31⟩, ⟨2024, 1, 1⟩)
    | _, _ => none
  else
    match a, b.festgesetzt with
    | .gesetzlich, _ => some (b.beginn.plusJahre 3, b.beginn.plusJahre 3)
    | .gerichtlich, some d =>
      if Datum.le d (b.beginn.plusJahre 5) then some (d, d) else some (b.beginn.plusJahre 5, b.beginn.plusJahre 5)
    | .gerichtlich, none =>
      if Datum.lt b.beginn ⟨2025, 7, 1⟩ then some (b.beginn.plusJahre 3, b.beginn.plusJahre 5)
      else some (b.beginn.plusJahre 5, b.beginn.plusJahre 5)
    | _, _ => none

/-- § 246 Abs 1 Z 5 und 6: Ist die Vertretung am Tag `tag` durch Fristablauf beendet? Am letzten Tag `nein`, am Tag danach `ja`. Läuft bei der
    gerichtlichen ein rechtzeitig begonnenes Erneuerungsverfahren, `nein` (§ 128 Abs 4 AußStrG, § 1503 Abs 9 Z 14). -/
def abgelaufen (a : Art) (b : Befristung) (tag : Datum) : Wertung :=
  match letzteTage a b with
  | none => .nein
  | some (frueh, spaet) =>
    if a == .gerichtlich && b.erneuerungAnhaengig then .nein
    else if Datum.le tag frueh then .nein
    else if Datum.le tag spaet then .offen
    else .ja

/-- Beispiele zu den letzten Tagen an den Grenzen: Beginn am 30. 6. und 1. 7. 2018, am 30. 6. und 1. 7. 2025; festgesetzter Tag knapp vor und knapp nach
    der Höchstfrist und dem 31. 12. 2023. -/
theorem letzte_tage_beispiele :
    letzteTage .gesetzlich ⟨⟨2018, 6, 30⟩, none, false⟩ = some (⟨2021, 6, 30⟩, ⟨2021, 6, 30⟩) ∧
    letzteTage .gesetzlich ⟨⟨2018, 7, 1⟩, none, false⟩ = some (⟨2021, 7, 1⟩, ⟨2021, 7, 1⟩) ∧
    letzteTage .gerichtlich ⟨⟨2018, 6, 30⟩, none, false⟩ = some (⟨2023, 12, 31⟩, ⟨2024, 1, 1⟩) ∧
    letzteTage .gerichtlich ⟨⟨2010, 5, 3⟩, some ⟨2023, 12, 30⟩, false⟩ = some (⟨2023, 12, 30⟩, ⟨2024, 1, 1⟩) ∧
    letzteTage .gerichtlich ⟨⟨2010, 5, 3⟩, some ⟨2024, 6, 1⟩, false⟩ = some (⟨2023, 12, 31⟩, ⟨2024, 1, 1⟩) ∧
    letzteTage .gerichtlich ⟨⟨2026, 12, 1⟩, some ⟨2031, 11, 30⟩, false⟩ = some (⟨2031, 11, 30⟩, ⟨2031, 11, 30⟩) ∧
    letzteTage .gerichtlich ⟨⟨2026, 12, 1⟩, some ⟨2031, 12, 2⟩, false⟩ = some (⟨2031, 12, 1⟩, ⟨2031, 12, 1⟩) ∧
    letzteTage .gerichtlich ⟨⟨2025, 6, 30⟩, none, false⟩ = some (⟨2028, 6, 30⟩, ⟨2030, 6, 30⟩) ∧
    letzteTage .gerichtlich ⟨⟨2025, 7, 1⟩, none, false⟩ = some (⟨2030, 7, 1⟩, ⟨2030, 7, 1⟩) := by
  decide +kernel

/-- Beispieldaten: Eintragung oder Beschluss am 1. 12. 2026, kein Tag festgesetzt, kein Erneuerungsverfahren. -/
def abDezember2026 : Befristung := { beginn := ⟨2026, 12, 1⟩, festgesetzt := none, erneuerungAnhaengig := false }

/-- **Befund (§ 246 Abs 1 Z 5 und 6):** Die gesetzliche Erwachsenenvertretung endet früher als die gerichtliche. Beginn 1. 12. 2026: Die gesetzliche besteht
    noch am Samstag, 1. 12. 2029, und ist am Sonntag, 2. 12. 2029, abgelaufen (der freie Tag rückt nicht); die gerichtliche besteht dann noch, bis zum
    1. 12. 2031. -/
theorem gesetzlich_endet_frueher :
    abgelaufen .gesetzlich abDezember2026 ⟨2029, 12, 1⟩ = .nein ∧ abgelaufen .gesetzlich abDezember2026 ⟨2029, 12, 2⟩ = .ja ∧
    abgelaufen .gerichtlich abDezember2026 ⟨2029, 12, 2⟩ = .nein ∧ abgelaufen .gerichtlich abDezember2026 ⟨2031, 12, 1⟩ = .nein ∧
    abgelaufen .gerichtlich abDezember2026 ⟨2031, 12, 2⟩ = .ja := by
  decide +kernel

/-- **Befund:** Bis zum frühestmöglichen letzten Tag, diesen eingeschlossen, ist die Vertretung nicht abgelaufen. -/
theorem bis_zum_letzten_tag_nicht_abgelaufen (a : Art) (b : Befristung) (tag frueh spaet : Datum) (he : letzteTage a b = some (frueh, spaet))
    (h : Datum.le tag frueh = true) : abgelaufen a b tag = .nein := by
  simp [abgelaufen, he, h]

/-- Hilfssatz: Liegt der spätere Tag nicht nach `e`, dann auch der frühere nicht. -/
theorem le_von_frueherem {t t' e : Datum} (h : Datum.le t t' = true) (h' : Datum.le t' e = true) : Datum.le t e = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- **Befund:** Ist die Frist abgelaufen, so bleibt sie es mit der Zeit (ohne Erneuerung). -/
theorem abgelaufen_monoton (a : Art) (b : Befristung) (t t' : Datum) (h : Datum.le t t' = true) (hm : abgelaufen a b t = .ja) :
    abgelaufen a b t' = .ja := by
  unfold abgelaufen at *
  cases he : letzteTage a b with
  | none => simp [he] at hm
  | some p =>
    obtain ⟨frueh, spaet⟩ := p
    simp only [he] at hm ⊢
    split at hm
    · simp at hm
    · split at hm
      · simp at hm
      · split at hm
        · simp at hm
        · rename_i h2 h3 h4
          rw [ite_eq_right h2, ite_eq_right fun x => h3 (le_von_frueherem h x), ite_eq_right fun x => h4 (le_von_frueherem h x)]

/-- **Befund (RS0143702, 6 Ob 198/25y):** Bei der gerichtlichen gilt der festgesetzte Tag. Beschluss vom 19. 7. 2022 mit Ende am 19. 7. 2025: am 19. 7. nicht
    abgelaufen, am 20. 7. abgelaufen, obwohl die Höchstfrist seit 1. 7. 2025 fünf Jahre beträgt; läuft ein rechtzeitiges Erneuerungsverfahren, nicht
    abgelaufen. Nennt der Beschluss keinen Tag, zwischen drei und fünf Jahren `offen`. Ein Tag nach der Höchstfrist (31. 12. 2033 bei einem Beschluss vom
    1. 12. 2026) hilft nicht. -/
theorem festgesetzter_tag_beispiele :
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, some ⟨2025, 7, 19⟩, false⟩ ⟨2025, 7, 19⟩ = .nein ∧
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, some ⟨2025, 7, 19⟩, false⟩ ⟨2025, 7, 20⟩ = .ja ∧
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, some ⟨2025, 7, 19⟩, true⟩ ⟨2025, 7, 20⟩ = .nein ∧
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, none, false⟩ ⟨2025, 7, 19⟩ = .nein ∧
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, none, false⟩ ⟨2025, 7, 20⟩ = .offen ∧
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, none, false⟩ ⟨2027, 7, 19⟩ = .offen ∧
    abgelaufen .gerichtlich ⟨⟨2022, 7, 19⟩, none, false⟩ ⟨2027, 7, 20⟩ = .ja ∧
    abgelaufen .gerichtlich ⟨⟨2025, 7, 1⟩, none, false⟩ ⟨2030, 7, 1⟩ = .nein ∧
    abgelaufen .gerichtlich { abDezember2026 with festgesetzt := some ⟨2033, 12, 31⟩ } ⟨2031, 12, 2⟩ = .ja := by
  decide +kernel

/-- Weitere Beispiele: Bei der gesetzlichen sind ein festgesetzter Tag und ein Erneuerungsverfahren ohne Bedeutung, es zählt nur die neue Eintragung.
    Eintragung am 29. 2. 2024: letzter Tag 28. 2. 2027. Vorsorgevollmacht und gewählte
    Vertretung laufen nicht ab. -/
theorem fristablauf_beispiele :
    abgelaufen .gesetzlich ⟨⟨2026, 12, 1⟩, some ⟨2027, 12, 1⟩, true⟩ ⟨2029, 12, 1⟩ = .nein ∧
    abgelaufen .gesetzlich ⟨⟨2026, 12, 1⟩, some ⟨2027, 12, 1⟩, true⟩ ⟨2029, 12, 2⟩ = .ja ∧
    abgelaufen .gesetzlich ⟨⟨2024, 2, 29⟩, none, false⟩ ⟨2027, 2, 28⟩ = .nein ∧
    abgelaufen .gesetzlich ⟨⟨2024, 2, 29⟩, none, false⟩ ⟨2027, 3, 1⟩ = .ja ∧
    abgelaufen .vorsorgevollmacht abDezember2026 ⟨2126, 12, 1⟩ = .nein ∧ abgelaufen .gewaehlt abDezember2026 ⟨2126, 12, 1⟩ = .nein := by
  decide +kernel

/-- Beispiele: Zwei Beendigungsgründe, die nur bei einer Art gelten, und einer für alle. -/
example :
    beendetDurch .gesetzlich .widerspruchEingetragen = true ∧
    beendetDurch .gerichtlich .widerspruchEingetragen = false ∧
    beendetDurch .gewaehlt .widerrufEingetragen = true ∧
    beendetDurch .gesetzlich .widerrufEingetragen = false ∧
    beendetDurch .vorsorgevollmacht .vorsorgefallWegfallEingetragen = true ∧
    beendetDurch .gerichtlich .tod = true := by
  decide

/-- **Beispiele (§ 1503 Abs 9 ABGB, ältere Vertretungen):** Sachwalter, bestellt am 3. 5. 2010: am 31. 12. 2023 nicht abgelaufen, am 1. 1. 2024 `offen`, am
    2. 1. 2024 abgelaufen, bei einem davor eingeleiteten Erneuerungsverfahren nicht. Nennt der alte Beschluss einen früheren Tag, danach `offen`, einen
    späteren, bleibt es beim 1. 1. 2024. Vertretung durch nächste Angehörige, registriert am 30. 6. 2018: letzter Tag 30. 6. 2021; mit Beginn am
    1. 7. 2018 gelten schon die drei Jahre des § 246, letzter Tag 1. 7. 2021. -/
theorem uebergang_2018_beispiele :
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, none, false⟩ ⟨2023, 12, 31⟩ = .nein ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, none, false⟩ ⟨2024, 1, 1⟩ = .offen ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, none, false⟩ ⟨2024, 1, 2⟩ = .ja ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, none, true⟩ ⟨2024, 1, 2⟩ = .nein ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, some ⟨2020, 5, 3⟩, false⟩ ⟨2020, 5, 3⟩ = .nein ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, some ⟨2020, 5, 3⟩, false⟩ ⟨2020, 5, 4⟩ = .offen ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, some ⟨2030, 5, 3⟩, false⟩ ⟨2024, 1, 2⟩ = .ja ∧
    abgelaufen .gerichtlich ⟨⟨2010, 5, 3⟩, some ⟨2030, 5, 3⟩, false⟩ ⟨2024, 1, 1⟩ = .offen ∧
    abgelaufen .gesetzlich ⟨⟨2018, 6, 30⟩, none, false⟩ ⟨2021, 6, 30⟩ = .nein ∧
    abgelaufen .gesetzlich ⟨⟨2018, 6, 30⟩, none, false⟩ ⟨2021, 7, 1⟩ = .ja ∧
    abgelaufen .gesetzlich ⟨⟨2018, 7, 1⟩, none, false⟩ ⟨2021, 7, 1⟩ = .nein ∧
    abgelaufen .gesetzlich ⟨⟨2018, 7, 1⟩, none, false⟩ ⟨2021, 7, 2⟩ = .ja := by
  decide +kernel

/-! ## Vertretene Person handelt selbst (§§ 24, 242, 865) -/

/-- Wirkung eines rechtsgeschäftlichen Handelns einer volljährigen Person. -/
inductive Wirkung where
  /-- Wirksam. -/
  | wirksam
  /-- Zur Gänze unwirksam (§ 865 Abs 3 Satz 1). -/
  | unwirksam
  /-- Noch nicht wirksam, bis die Genehmigung des Vertreters (und gegebenenfalls des Gerichts)
      vorliegt (§ 865 Abs 3 Satz 2, § 242 Abs 2); der andere Teil ist gebunden (§ 865 Abs 5). -/
  | schwebendBisGenehmigung
  /-- Wirksam erst mit der Erfüllung der Pflichten, dann rückwirkend (§ 242 Abs 3). -/
  | wirksamErstMitErfuellung
  deriving DecidableEq, Repr

/-- Das Handeln einer volljährigen Person. -/
structure Handeln where
  /-- Die Person ist im jeweiligen Zusammenhang entscheidungsfähig (§ 24 Abs 2). -/
  entscheidungsfaehig : Bool
  /-- Sie hat für das Rechtsgeschäft einen vertretungsbefugten Vorsorgebevollmächtigten oder
      Erwachsenenvertreter (§ 865 Abs 3). -/
  vertretungsbefugt : Bool := false
  /-- Das Gericht hat einen Genehmigungsvorbehalt angeordnet (§ 242 Abs 2). -/
  genehmigungsvorbehalt : Bool := false
  /-- Der Vertreter hat genehmigt. -/
  vertreterGenehmigt : Bool := false
  /-- Auch die Genehmigung des Gerichts ist erforderlich (§ 865 Abs 3 Satz 2, § 258 Abs 4). -/
  gerichtGenehmigungNoetig : Bool := false
  /-- Das Gericht hat genehmigt. -/
  gerichtGenehmigt : Bool := false
  /-- Rechtsgeschäft des täglichen Lebens, das die Lebensverhältnisse nicht übersteigt
      (§ 242 Abs 3). Wertung, daher Parameter. -/
  alltagsgeschaeft : Bool := false
  /-- Die Pflichten aus dem Geschäft sind erfüllt (§ 242 Abs 3). -/
  erfuellt : Bool := false
  deriving DecidableEq, Repr

/-- Die erforderlichen Genehmigungen liegen vor: die des Vertreters und, wenn nötig, die des
    Gerichts. -/
def Handeln.genehmigt (h : Handeln) : Bool :=
  h.vertreterGenehmigt && (!h.gerichtGenehmigungNoetig || h.gerichtGenehmigt)

/-- Wirkung des Handelns nach § 865 Abs 3 und § 242: Wer entscheidungsfähig ist, handelt wirksam
    (Abs 1), außer bei einem angeordneten Genehmigungsvorbehalt (Abs 2). Wer nicht entscheidungsfähig
    ist, handelt bei Alltagsgeschäften mit der Erfüllung rückwirkend wirksam (Abs 3, nicht bei
    Genehmigungsvorbehalt), sonst nur mit Genehmigung eines vertretungsbefugten Vertreters, ohne
    solchen zur Gänze unwirksam. -/
def Handeln.wirkung (h : Handeln) : Wirkung :=
  if h.entscheidungsfaehig then
    (if h.genehmigungsvorbehalt then
      (if h.genehmigt then .wirksam else .schwebendBisGenehmigung) else .wirksam)
  else if h.alltagsgeschaeft && !h.genehmigungsvorbehalt then
    (if h.erfuellt then .wirksam else .wirksamErstMitErfuellung)
  else if h.vertretungsbefugt then
    (if h.genehmigt then .wirksam else .schwebendBisGenehmigung)
  else .unwirksam

/-- Befund (§ 242 Abs 1): Wer entscheidungsfähig ist, handelt auch mit Vertreter wirksam, solange das
    Gericht keinen Genehmigungsvorbehalt angeordnet hat. -/
theorem vertretung_schraenkt_nicht_ein (h : Handeln) (hf : h.entscheidungsfaehig = true)
    (hv : h.genehmigungsvorbehalt = false) : h.wirkung = .wirksam := by
  simp [Handeln.wirkung, hf, hv]

/-- Befund (§ 242 Abs 2): Mit Genehmigungsvorbehalt ist das Handeln der entscheidungsfähigen Person
    ohne Genehmigung noch nicht wirksam. -/
theorem vorbehalt_braucht_genehmigung (h : Handeln) (hf : h.entscheidungsfaehig = true)
    (hv : h.genehmigungsvorbehalt = true) (hg : h.genehmigt = false) :
    h.wirkung = .schwebendBisGenehmigung := by
  simp [Handeln.wirkung, hf, hv, hg]

/-- Befund (§ 865 Abs 3 Satz 1): Wer nicht entscheidungsfähig ist, kein Alltagsgeschäft schließt und
    keinen vertretungsbefugten Vertreter hat, handelt zur Gänze unwirksam. -/
theorem ohne_vertreter_unwirksam (h : Handeln) (hf : h.entscheidungsfaehig = false)
    (ha : h.alltagsgeschaeft = false) (hv : h.vertretungsbefugt = false) :
    h.wirkung = .unwirksam := by
  simp [Handeln.wirkung, hf, ha, hv]

/-- Befund (§ 242 Abs 3): Ein Alltagsgeschäft der nicht entscheidungsfähigen Person ohne
    Genehmigungsvorbehalt wird erst mit der Erfüllung wirksam, unabhängig vom Vertreter. -/
theorem alltagsgeschaeft_mit_erfuellung (h : Handeln) (hf : h.entscheidungsfaehig = false)
    (ha : h.alltagsgeschaeft = true) (hv : h.genehmigungsvorbehalt = false) :
    h.wirkung = (if h.erfuellt then .wirksam else .wirksamErstMitErfuellung) := by
  simp [Handeln.wirkung, hf, ha, hv]

/-- Beispiele für alle Ausgänge: eine entscheidungsfähige Person handelt wirksam; ohne Vertreter und
    nicht entscheidungsfähig ist das Handeln unwirksam; Alltagsgeschäft erst mit Erfüllung; mit
    Vertreter schwebend bis zur Genehmigung, dann wirksam; mit Genehmigungsvorbehalt schwebend. -/
example :
    ({ entscheidungsfaehig := true, vertretungsbefugt := true } : Handeln).wirkung = .wirksam ∧
    ({ entscheidungsfaehig := false } : Handeln).wirkung = .unwirksam ∧
    ({ entscheidungsfaehig := false, alltagsgeschaeft := true } : Handeln).wirkung
      = .wirksamErstMitErfuellung ∧
    ({ entscheidungsfaehig := false, alltagsgeschaeft := true, erfuellt := true } : Handeln).wirkung
      = .wirksam ∧
    ({ entscheidungsfaehig := false, vertretungsbefugt := true } : Handeln).wirkung
      = .schwebendBisGenehmigung ∧
    ({ entscheidungsfaehig := false, vertretungsbefugt := true, vertreterGenehmigt := true } :
      Handeln).wirkung = .wirksam ∧
    ({ entscheidungsfaehig := false, vertretungsbefugt := true, vertreterGenehmigt := true,
       gerichtGenehmigungNoetig := true } : Handeln).wirkung = .schwebendBisGenehmigung ∧
    ({ entscheidungsfaehig := true, genehmigungsvorbehalt := true } : Handeln).wirkung
      = .schwebendBisGenehmigung := by
  decide

/-! ## Gerichtsgenehmigung bei Vermögensangelegenheiten (§ 258) -/

/-- § 258 Abs 4: Vertretungshandlungen eines Erwachsenenvertreters in Vermögensangelegenheiten
    brauchen die Genehmigung des Gerichts, wenn die Angelegenheit nicht zum ordentlichen
    Wirtschaftsbetrieb gehört (Wertung, Parameter). Bei der Vorsorgevollmacht richtet sich das nach
    der Vollmacht (§ 258 Abs 5): `none`. -/
def gerichtsgenehmigungVermoegen (a : Art) (ordentlicherWirtschaftsbetrieb : Bool) : Option Bool :=
  match a with
  | .vorsorgevollmacht => none
  | _ => some (!ordentlicherWirtschaftsbetrieb)

/-- Beispiele: Nur der Erwachsenenvertreter braucht außerhalb des ordentlichen Wirtschaftsbetriebs die
    Genehmigung; innerhalb nicht; die Vorsorgevollmacht entscheidet das Modell nicht. -/
example :
    gerichtsgenehmigungVermoegen .gerichtlich false = some true ∧
    gerichtsgenehmigungVermoegen .gesetzlich true = some false ∧
    gerichtsgenehmigungVermoegen .vorsorgevollmacht false = none := by
  decide

/-! ## Bestellung des gerichtlichen Erwachsenenvertreters (§ 274) -/

/-- Die vier Stufen der Auswahl nach § 274 Abs 1 bis 4. -/
inductive Kandidat where
  /-- Abs 1: Die aus Vorsorgevollmacht, Vereinbarung einer gewählten Erwachsenenvertretung oder
      Erwachsenenvertreter-Verfügung hervorgehende Person. -/
  | ausVorsorgeOderVereinbarung
  /-- Abs 2: Eine nahestehende, geeignete Person. -/
  | nahestehend
  /-- Abs 3: Ein Erwachsenenschutzverein. -/
  | erwachsenenschutzverein
  /-- Abs 4: Notar, Rechtsanwalt oder eine andere geeignete Person. -/
  | notarAnwaltOderAndere
  deriving DecidableEq, Repr

/-- Die Reihenfolge der Stufen (§ 274 Abs 1 bis 4). -/
def kandidatenfolge : List Kandidat :=
  [.ausVorsorgeOderVereinbarung, .nahestehend, .erwachsenenschutzverein, .notarAnwaltOderAndere]

/-- Wer zu bestellen ist: die erste Stufe, auf der jemand verfügbar und geeignet ist und zustimmt
    (`verfuegbar`, Parameter). `none`: auf keiner Stufe; das Gesetz regelt das nicht. -/
def bestellung (verfuegbar : Kandidat → Bool) : Option Kandidat :=
  kandidatenfolge.find? verfuegbar

/-- Befund (§ 274 Abs 1): Ist die Person aus Vorsorgevollmacht oder Vereinbarung verfügbar, wird sie
    bestellt, auch wenn auf den anderen Stufen jemand verfügbar ist. -/
theorem vorrang_der_vorsorge (v : Kandidat → Bool) (h : v .ausVorsorgeOderVereinbarung = true) :
    bestellung v = some .ausVorsorgeOderVereinbarung := by
  simp [bestellung, kandidatenfolge, h]

/-- Befund (§ 274 Abs 3): Ein Erwachsenenschutzverein wird nur bestellt, wenn weder die Person aus
    Abs 1 noch eine nahestehende Person verfügbar ist. -/
theorem verein_nur_ohne_nahestehende (v : Kandidat → Bool)
    (h : bestellung v = some .erwachsenenschutzverein) :
    v .ausVorsorgeOderVereinbarung = false ∧ v .nahestehend = false := by
  cases h1 : v .ausVorsorgeOderVereinbarung <;> cases h2 : v .nahestehend <;>
    simp_all [bestellung, kandidatenfolge, List.find?]

/-- Befund: Ohne Verfügbare auf allen Stufen wird niemand bestellt. -/
theorem keine_verfuegbar_keine_bestellung (v : Kandidat → Bool) (h : ∀ k, v k = false) :
    bestellung v = none := by
  simp [bestellung, kandidatenfolge, List.find?, h]

/-- Beispiele: jede Stufe wird erreicht, wenn die früheren fehlen; ohne jemanden `none`. -/
example :
    bestellung (fun _ => true) = some .ausVorsorgeOderVereinbarung ∧
    bestellung (fun k => k != .ausVorsorgeOderVereinbarung) = some .nahestehend ∧
    bestellung (fun k => k == .erwachsenenschutzverein || k == .notarAnwaltOderAndere)
      = some .erwachsenenschutzverein ∧
    bestellung (fun k => k == .notarAnwaltOderAndere) = some .notarAnwaltOderAndere ∧
    bestellung (fun _ => false) = none := by
  decide

end AustrianLawLean.ABGB.Erwachsenenschutz
