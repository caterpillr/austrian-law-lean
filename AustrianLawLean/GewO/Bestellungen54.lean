import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Bestellungen sammeln und entgegennehmen, Werbeveranstaltungen und Gewerbelegitimation (§§ 54, 57 bis 59, 61, 62 und 62a GewO 1994)

Wann darf ein Vertreter bei Ihnen läuten, was darf er verkaufen, wann ist eine Werbefahrt verboten und wann dürfen Sie dort nichts bestellen. Dazu die Ausweiskarte (Gewerbelegitimation), die mitzuführen ist.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 54 (`NOR40281308`) und § 57 (`NOR40281309`) seit 30. Oktober 2026 (BGBl. I Nr. 100/2026),
§ 58 (`NOR40247748`), § 62 (`NOR40247749`) und § 62a (`NOR40247759`) seit 1. Jänner 2025, § 59 (`NOR12082314`) seit 19. März 1994, § 61 (`NOR40032589`) seit 1. August 2002. Vor dem Beginn der jeweiligen
Fassung gibt das Modul keine Antwort. Für die Vorfassungen: § 54 bis 29. Oktober 2026 (`NOR12082309`), § 57 vom 1. Jänner 2025 bis 29. Oktober 2026 (`NOR40247747`).

Zitate:
* **§ 54 GewO** (`NOR40281308`):
  * § 54 Abs 1 Satz 1: „Die Gewerbetreibenden dürfen selbst oder durch ihre bevollmächtigten Arbeitnehmer Personen überall aufsuchen, um Bestellungen auf Dienstleistungen, die Gegenstand ihres Gewerbes sind, zu sammeln, sofern nicht in sonstigen Rechtsvorschriften anderes bestimmt ist.“
  * § 54 Abs 1 Satz 2: „Jedenfalls verboten ist das Aufsuchen von Privatpersonen (§ 57 Abs. 1), wenn hiebei in irgendeiner Form der Eindruck erweckt wird, daß das für die bestellten Dienstleistungen geforderte Entgelt zumindest zum Teil gemeinnützigen, mildtätigen oder kirchlichen Zwecken zugute kommt.“
  * § 54 Abs 2 Satz 1: „Wenn es wegen der besonderen Gefahr einer Irreführung oder Benachteiligung der Bevölkerung erforderlich ist, hat der Bundesminister für wirtschaftliche Angelegenheiten mit Verordnung die Dienstleistungen zu bezeichnen, hinsichtlich derer das Aufsuchen von Privatpersonen (§ 57 Abs. 1) und die Entgegennahme von Bestellungen bei Privatpersonen (§ 57 Abs. 1) außerhalb der Betriebsstätte oder der Wohnung des Gewerbetreibenden jedenfalls verboten ist.“
  * § 54 Abs 3 in der Fassung bis 29. Oktober 2026 (`NOR12082309`): „Werden Bestellungen auf Dienstleistungen entgegen einer Verordnung gemäß Abs. 2 aufgesucht oder entgegengenommen, so hat der Besteller das Recht, innerhalb einer Woche nach Abschluß des Vertrages zurückzutreten. Der Rücktritt ist bei sonstiger Rechtsunwirksamkeit schriftlich zu erklären. Es genügt, wenn die schriftliche Erklärung des Rücktrittes binnen des genannten Zeitraumes abgesendet wird.“
* **§ 57 GewO** (`NOR40281309`):
  * § 57 Abs 1 Satz 1: „Das Aufsuchen von Privatpersonen zum Zwecke des Sammelns von Bestellungen auf Waren ist hinsichtlich des Vertriebes von Nahrungsergänzungsmitteln, Giften, Arzneimitteln, Heilbehelfen, Waffen und Munition, pyrotechnischen Artikeln, Grabsteinen und Grabdenkmälern und deren Zubehör sowie Kränzen und sonstigem Gräberschmuck verboten.“
  * § 57 Abs 1 Satz 2: „Weiters verboten ist das Aufsuchen von Privatpersonen, wenn hiebei in irgendeiner Form der Eindruck erweckt wird, dass das für die bestellten Waren geforderte Entgelt zumindest zum Teil gemeinnützigen, mildtätigen oder kirchlichen Zwecken zugute kommt.“
  * § 57 Abs 2: „Der Bundesminister für Wirtschaft und Arbeit hat, wenn es Gründe der öffentlichen Sicherheit erfordern, im Einvernehmen mit dem Bundesminister für Inneres, wenn es Gründe der Volksgesundheit oder des Jugendschutzes erfordern, im Einvernehmen mit dem Bundesminister für Gesundheit, Familie und Jugend, wenn es Gründe des Konsumentenschutzes erfordern, im Einvernehmen mit dem Bundesminister für Soziales und Konsumentenschutz, oder wenn es – neben den Fällen des Abs. 1 – wegen der besonderen Gefahr einer Irreführung oder Benachteiligung der Bevölkerung erforderlich ist, mit Verordnung auch weitere Waren zu bezeichnen, hinsichtlich derer das Aufsuchen von Privatpersonen jedenfalls verboten ist.“
  * § 57 Abs 3 Satz 1: „Hinsichtlich anderer Waren ist das Aufsuchen von Privatpersonen zum Zwecke des Sammelns von Bestellungen den Gewerbetreibenden, die zum Verkauf oder zur Vermittlung dieser Waren berechtigt sind, und ihren Bevollmächtigten (Handlungsreisenden) gestattet.“
  * § 57 Abs 3 Satz 2: „Die Gewerbetreibenden und die Bevollmächtigten müssen Gewerbelegitimationen im Sinne des § 62 mit sich führen und diese auf Verlangen der behördlichen Organe vorweisen.“
  * § 57 Abs 4 Satz 1: „Hinsichtlich der in Abs. 1 angeführten Waren sind Werbeveranstaltungen einschließlich Werbe- und Beratungspartys, die sich an Privatpersonen richten, verboten, gleichgültig, ob die Werbeveranstaltung vom Gewerbetreibenden selbst oder von jemand anderem organisiert wird.“
  * § 57 Abs 4 Satz 2: „Dieses Verbot gilt auch für Waren, die in einer Verordnung gemäß Abs. 2 bezeichnet werden.“
  * § 57 Abs 5 Satz 1: „Die Gewerbetreibenden haben Werbeveranstaltungen, die nicht nach Abs. 4 verboten sind und außerhalb von Betriebsstätten oder der Wohnung des Gewerbetreibenden stattfinden, der nach dem Ort der Veranstaltung zuständigen Behörde spätestens vier Wochen vor der Veranstaltung anzuzeigen.“
  * § 57 Abs 5 Satz 2: „Findet eine solche Werbeveranstaltung im Ausland statt, so ist die Veranstaltung der nach dem Ort des Anbietens (Standort oder weitere Betriebsstätte des Gewerbetreibenden oder der Ort, an dem die Teilnehmer versammelt werden) zuständigen Behörde spätestens vier Wochen vor dem Anbieten anzuzeigen.“
  * § 57 Abs 5 Z 1: „den Namen (die Firma) des Gewerbetreibenden und eine ladungsfähige Anschrift,“
  * § 57 Abs 5 Z 2: „Zeitpunkt und Ort der Veranstaltung,“
  * § 57 Abs 5 Z 3: „die Art der angebotenen Waren und gegebenenfalls der angebotenen Dienstleistungen,“
  * § 57 Abs 5 Z 4: „den Text der geplanten an die Privatpersonen gerichteten Werbezusendung und“
  * § 57 Abs 5 Z 5: „den Namen (die Firma) und eine ladungsfähige Anschrift desjenigen, dessen Waren oder Dienstleistungen beworben werden.“
  * § 57 Abs 6 Z 1: „den Namen (die Firma) des Gewerbetreibenden, eine ladungsfähige Anschrift sowie Zeitpunkt und Ort der Veranstaltung,“
  * § 57 Abs 6 Z 2: „die Charakterisierung der angebotenen Waren, gegebenenfalls der angebotenen Dienstleistungen, im Fall der Bewerbung von Reisen, den Namen (die Firma) sowie den Standort des Reiseveranstalters und“
  * § 57 Abs 6 Z 3: „einen Hinweis auf das bestehende Verbot der Entgegennahme von Bestellungen und des Barverkaufes im Rahmen der Veranstaltung.“
  * § 57 Abs 7 Satz 1: „Werden bei Werbeveranstaltungen, die im Inland stattfinden, die in Abs. 5 und 6 festgelegten Verpflichtungen nicht erfüllt oder liegen wiederholte Verstöße gegen die Bestimmungen der Abs. 5 und 6 vor, so hat die Behörde die Werbeveranstaltung zu untersagen.“
  * § 57 Abs 7 Satz 2: „Wird der Untersagungsbescheid nicht spätestens zwei Wochen vor der geplanten und ordnungsgemäß entsprechend Abs. 5 angezeigten Veranstaltung erlassen, so darf diese durchgeführt werden.“
  * § 57 Abs 7a Satz 1: „Werden bei Werbeveranstaltungen, die im Ausland stattfinden, die in Abs. 5 und 6 festgelegten Verpflichtungen nicht erfüllt oder liegen wiederholte Verstöße gegen die Bestimmungen der Abs. 5 und 6 vor, so hat die Behörde das Anbieten zu untersagen.“
  * § 57 Abs 7a Satz 2: „Wird der Untersagungsbescheid nicht spätestens zwei Wochen vor dem geplanten und ordnungsgemäß entsprechend Abs. 5 angezeigten Anbieten erlassen, so darf diese Veranstaltung angeboten werden.“
  * § 57 Abs 8: „Die Bestimmungen der Abs. 5 bis 7 gelten nicht für in Privathaushalten stattfindende Werbeveranstaltungen.“
  * § 57 Abs 5 in der Fassung bis 29. Oktober 2026 (`NOR40247747`): ‚spätestens sechs Wochen vor‘, sonst gleich.
* **§ 58 GewO** (`NOR40247748`):
  * § 58 Satz 1: „Gewerbetreibende, die den Handel und die Vermittlung des Handels mit vervielfältigten Schriften oder vervielfältigten bildlichen Darstellungen ausüben, dürfen Bestellungen auf diese Druckwerke von Haus zu Haus entweder selbst sammeln oder durch ihre Bevollmächtigten (Handlungsreisenden) sammeln lassen.“
  * § 58 Satz 2: „Die Gewerbetreibenden und die Bevollmächtigten müssen Gewerbelegitimationen im Sinne des § 62 mit sich führen und diese auf Verlangen der behördlichen Organe vorweisen.“
  * § 58 Satz 3: „Das Sammeln solcher Bestellungen an sonstigen Orten, insbesondere auf der Straße, ist verboten.“
  * § 58 Satz 4: „§ 57 findet keine Anwendung.“
* **§ 59 GewO** (`NOR12082314`):
  * § 59 Abs 1 Satz 1: „Bestellungen auf Waren von Privatpersonen dürfen nur entgegengenommen werden“
  * § 59 Abs 1 Z 1: „in den Betriebsstätten oder der Wohnung des Gewerbetreibenden,“
  * § 59 Abs 1 Z 2: „auf Messen, messeähnlichen Veranstaltungen, Märkten und marktähnlichen Veranstaltungen,“
  * § 59 Abs 1 Z 3: „anläßlich des gemäß §§ 57 und 58 zulässigen Sammelns von Bestellungen und“
  * § 59 Abs 1 Z 4: „bei Vorführungen von Modewaren (Modellen) oder Luxusartikeln vor einem geladenen Publikum, soweit es sich um solche Waren handelt.“
  * § 59 Abs 2 Satz 1: „In allen anderen als den im Abs. 1 genannten Fällen, insbesondere auf der Straße, ist die Entgegennahme von Bestellungen auf Waren von Privatpersonen unzulässig.“
  * § 59 Abs 2 Satz 2: „Eine unzulässige Entgegennahme von Bestellungen liegt auch vor, wenn die während einer Werbeveranstaltung von den Veranstaltungsbesuchern ausgefüllten Bestellscheine von einem Dritten zur Weiterleitung an den Gewerbetreibenden übernommen werden.“
* **§ 61 GewO** (`NOR40032589`):
  * § 61: „Die Bestimmungen der §§ 57 bis 59 gelten sinngemäß für das Sammeln und die Entgegennahme von Bestellungen auf das Vermieten von Waren.“
* **§ 62 GewO** (`NOR40247749`):
  * § 62 Abs 1 Satz 1: „Dem Gewerbetreibenden, der dazu verpflichtet ist, eine Gewerbelegitimation mitzuführen und diese auf Verlangen der behördlichen Organe vorzuweisen, ist auf Antrag eine Gewerbelegitimation von der Behörde auszustellen.“
  * § 62 Abs 1 Satz 2: „Auf Antrag des Gewerbetreibenden, dessen Arbeitnehmer dazu verpflichtet ist, eine Gewerbelegitimation mitzuführen und auf Verlangen der behördlichen Organe vorzuweisen, ist jenem Arbeitnehmer eine Gewerbelegitimation von der Behörde auszustellen.“
  * § 62 Abs 1 Satz 3: „Hinsichtlich des Arbeitnehmers ist gleichzeitig das Bestehen eines Arbeitsverhältnisses zum Gewerbetreibenden nachzuweisen.“
  * § 62 Abs 1 Satz 4: „Der Antrag hat die für die Ausstellung der Gewerbelegitimation jeweils erforderlichen Daten im Sinne des § 62a Abs. 1 oder Abs. 2 sowie einen Nachweis der Identität des Antragstellers zu enthalten.“
  * § 62 Abs 3 Satz 1: „Die Behörde hat dem Gewerbetreibenden eine mit zwei Monaten befristet gültige Bestätigung über die Einbringung des Antrags auszustellen.“
  * § 62 Abs 3 Satz 3: „Die Bestätigung gilt für die Dauer ihrer Gültigkeit als Gewerbelegitimation im Sinne des § 57 Abs. 3, § 58, § 108 Abs. 6 oder 7 oder § 130 Abs. 6.“
  * § 62 Abs 3 Satz 4: „Die Gültigkeit der Bestätigung als Gewerbelegitimation endet spätestens mit der bescheidmäßigen Versagung der Ausstellung der Gewerbelegitimation.“
  * § 62 Abs 4 Satz 1: „Die Ausstellung einer Gewerbelegitimation ist mit Bescheid zu versagen, wenn der Gewerbetreibende nicht zur Ausübung der betreffenden gewerblichen Tätigkeit berechtigt ist.“
  * § 62 Abs 4 Satz 2: „Die Ausstellung der Gewerbelegitimation für einen Arbeitnehmer ist mit Bescheid zu versagen, wenn der Arbeitnehmer von einem Gericht zu einer drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen verurteilt worden ist, die Verurteilung nicht getilgt ist und nach der Eigenart der strafbaren Handlung und der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen Straftat bei der Beschäftigung im Geschäftsbetrieb zu befürchten ist.“
  * § 62 Abs 4 Satz 3: „Die Gewerbelegitimation ist durch die Behörde zu entziehen, wenn sich ergibt, dass die im ersten oder zweiten Satz angeführten Umstände nach Zustellung der Gewerbelegitimation eingetreten sind.“
  * § 62 Abs 5 Z 3: „bei Verlust oder Diebstahl der Gewerbelegitimation unter Vorlage einer behördlichen Bestätigung, dass die Verlust- oder Diebstahlsanzeige bei der dafür zuständigen Behörde erstattet wurde;“
  * § 62 Abs 6 Satz 1: „Die Gültigkeit der Gewerbelegitimation endet zehn Jahre nach dem Tag der Ausstellung.“
  * § 62 Abs 6 Satz 2: „Die Ausstellung einer neuen Gewerbelegitimation ist frühestens sechs Monate vor dem Ende der Gültigkeit zu beantragen.“
  * § 62 Abs 6 Satz 3: „Eine Gewerbelegitimation verliert schon vor Ablauf der Frist im Sinne des ersten Satzes ihre Gültigkeit, wenn behördliche Eintragungen – etwa durch Beschädigungen – unkenntlich geworden sind, das Lichtbild den Inhaber nicht mehr zweifelsfrei erkennen lässt, das Dienstverhältnis des Arbeitnehmers, für den die Gewerbelegitimation ausgestellt wurde, beendet wird oder mit der Ausstellung einer neuen Gewerbelegitimation.“
* **§ 62a GewO** (`NOR40247759`):
  * § 62a Abs 4 Satz 1: „Die verarbeiteten Daten im Sinne des Abs. 1 und Abs. 2 sind durch die Verantwortlichen und durch den Auftragsverarbeiter zu löschen, sobald diese für den Zweck der Ausstellung einer Gewerbelegitimation nicht mehr benötigt werden, spätestens jedoch nach Ablauf von sechs Monaten nach Zustellung der Gewerbelegitimation.“
  * § 62a Abs 4 Satz 2: „Zum Zweck der Ausstellung von neuen Gewerbelegitimationen in den Fällen des § 62 Abs. 5 darf die Behörde die Legitimationskartennummer, den Vor- und Nachnamen des Legitimationsinhabers und das Datum des Ablaufs der Gültigkeit bis zum Zeitpunkt der Ausstellung einer neuen Gewerbelegitimation oder bis spätestens zwei Jahre nach Ablauf der Gültigkeit speichern Diese Löschungsverpflichtungen beziehen sich nicht auf die elektronische Aktenführung (ELAK) der Behörden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 57‘ 6, ‚§ 59‘ 7 Treffer; Justiz ‚§ 57‘ 2, ‚§ 59‘ keine; VfGH ‚§ 57‘ keine. Volltext gelesen: VwGH 2000/04/0210.
Die Entscheidungen zu §§ 57 und 59 ergingen zu älteren Fassungen; § 57 Abs 1, 3 und 5 sind seither geändert oder neu gefasst.

* **VwGH 2009/04/0213** (Rechtssatz, 6. Oktober 2009, § 57 Abs 5):
  Die Anzeigepflicht trifft nur den Gewerbetreibenden: ECLI:AT:VWGH:2009:2009040213.X01 »trifft nach dem klaren Wortlaut dieser Bestimmung nur den Gewerbetreibenden«.
* **VwGH 2000/04/0210** (Rechtssatz, 9. Oktober 2002, §§ 57 und 59):
  § 57 betrifft die Vertriebsmethode, § 59 den Bestellvorgang: ECLI:AT:VWGH:2002:2000040210.X01 »hat demnach § 57 GewO 1994 eine Vertriebsmethode als solche zum Gegenstand«.
  Bestellungen auf Werbeparties sind nicht gestattet: ECLI:AT:VWGH:2002:2000040210.X04 »wonach die Entgegennahme von Bestellungen bei so genannten "Werbeparties" nicht gestattet ist«.
* **VwGH 2001/04/0074** (Rechtssatz, 14. September 2005, § 59 Abs 2):
  Das gilt unabhängig vom Sitz des Unternehmens: ECLI:AT:VWGH:2005:2001040074.X01 »grundsätzlich jedermann verboten und unabhängig vom Standort des Unternehmens unzulässig«.
* **OGH 4 Ob 4/95** (Rechtssätze, 31. Jänner 1995, § 57 einer Vorfassung):
  RS0060157 »Die Auffassung, daß Hörgeräte nicht vom Hausierverbot des § 57 Abs 1 GewO 1994 erfaßt werden, ist vertretbar.«. Heute nennt § 57 Abs 1 Heilbehelfe.

## Befunde

* **Ein Vertreter darf Privatpersonen nicht wegen Vitaminpillen, Arzneimitteln oder Grabsteinen aufsuchen (`verbotene_warengruppen`).** Auch eine Werbeparty dafür ist verboten, wer immer sie veranstaltet (`werbeveranstaltung_verboten`).
* **Eine verbotene Werbeveranstaltung darf nie stattfinden (`verbotene_darf_nie`).** Das gilt auch dann, wenn niemand sie untersagt hat.
* **Bei einer Werbeveranstaltung darf eine Privatperson keine Bestellung auf Waren aufgeben, außer in den Geschäftsräumen oder der Wohnung des Händlers (`bestellung_werbeveranstaltung`).** Auch ein Dritter darf die Bestellscheine nicht weiterreichen.
* **Die Anzeige einer Werbeveranstaltung ab dem 30. Oktober 2026 muss vier statt sechs Wochen vorher einlangen (`werbeveranstaltung_vier_wochen`).** Für Veranstaltungen davor bleibt es bei sechs Wochen (`anzeige_alte_veranstaltung`).
* **Kommt kein Untersagungsbescheid zwei Wochen vorher, darf eine ordnungsgemäß angezeigte Veranstaltung stattfinden (`keine_untersagung`).**
* **Das Rücktrittsrecht des § 54 Abs 3 gibt es für Verträge ab dem 30. Oktober 2026 nicht mehr (`ruecktritt_neu_weg`).** Die Rücktrittsrechte nach dem KSchG (`KSchG.Ruecktritt`) und dem FAGG (`FAGG.Verbraucherkauf`) bleiben davon unberührt.

## Annahmen

* Fand die Veranstaltung vor dem 30. Oktober 2026 statt, galten sechs Wochen. Sonst zählt für eine Anzeige ab diesem Tag die neue Frist; eine Anzeige davor, die die alte Frist
  versäumt, die neue aber wahrt, ist `offen` (keine Übergangsregel).
* § 57 Abs 5 nennt Privatpersonen nicht als Voraussetzung der Anzeigepflicht. Nur Z 4 spricht von der an sie gerichteten Werbezusendung. Richtet sich die Veranstaltung nicht an
  Privatpersonen, gibt `anzeigepflichtig` deshalb `offen`.
* Die Anzeige und die Untersagung (Abs 5 bis 7a) greifen nicht, wenn die Veranstaltung nach Abs 4 verboten ist oder in einem Privathaushalt stattfindet (Abs 8; Abs 7a wird mit
  Abs 7 gelesen, denn ohne Pflichten nach Abs 5 und 6 gibt es keinen Grund zur Untersagung).
* Abs 6 (Werbezusendungen) spricht von ‚die Veranstaltung‘. Ob er auch in Betriebsstätte oder Wohnung des Gewerbetreibenden gilt, ist `offen`; ebenso, ob dort nach Abs 7 wegen eines
  Verstoßes zu untersagen ist.
* Drei Monate Freiheitsstrafe entsprechen 89 bis 92 Tagen; bei Eingaben in Monaten und Tagen, die so nicht vergleichbar sind, ist das Ergebnis `offen`.
* Ebenso ist für einen Rücktritt, der nach dem 29. Oktober 2026 zu einem Vertrag von vorher abgesendet wird, `offen`, ob das alte Recht fortwirkt.
* Die Anzeigefrist (`anzeigeRechtzeitig`) richtet sich nach dem Tag der Veranstaltung und dem Einlangen; vor 2025 gibt es keine Antwort.
* Die zurückberechneten Fristen rechnet das Modell mit `Grundlagen.Fristende` (beide Lesarten; fallen sie auseinander, `offen`), Kalender `argKalender`.
* Ob eine Ware in einer Verordnung nach § 57 Abs 2 bezeichnet ist, ob eine Dienstleistung in einer nach § 54 Abs 2 bezeichnet ist und ob ein Spendeneindruck erweckt wird, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p54/abs2/satz2: Anmerkung der Redaktion zur Aufhebung des Abs 3, kein Gesetzestext.
* @nicht-modelliert 10007517/p57/abs2: Verordnungsermächtigung; ob eine Ware bezeichnet ist, ist Eingabe.
* @nicht-modelliert 10007517/p57/abs3/satz2: Pflicht, die Gewerbelegitimation mitzuführen und vorzuweisen; hier knüpft keine eigene Rechtsfolge daran. Wer sie mitführen muss, hat den Anspruch nach § 62 (`anspruchAufLegitimation`, Eingabe).
* @nicht-modelliert 10007517/p58/t1/satz2: dieselbe Pflicht beim Sammeln auf Druckwerke.
* @nicht-modelliert 10007517/p58/t1/satz4: Abgrenzung; `sammelnDruckwerke` rechnet ohne die Regeln des § 57.
* @nicht-modelliert 10007517/p62/abs1/satz5: Entfall der Angaben, die aus Registern abfragbar sind; er steckt in der Eingabe, ob die nötigen Daten vorliegen.
* @nicht-modelliert 10007517/p62/abs2/satz1: Inhalt der Karte; Liste der Angaben (§ 62a Abs 1) ohne eigene Rechtsfolge.
* @nicht-modelliert 10007517/p62/abs2/satz2: Inhalt der Karte für Arbeitnehmer (§ 62a Abs 2).
* @nicht-modelliert 10007517/p62a/abs1: Liste der Daten auf der Karte des Gewerbetreibenden, ohne eigene Rechtsfolge.
* @nicht-modelliert 10007517/p62a/abs2: Liste der Daten auf der Karte des Arbeitnehmers, ohne eigene Rechtsfolge.
* @nicht-modelliert 10007517/p62/abs2/satz3: Befassung des Auftragsverarbeiters ohne Aufschub.
* @nicht-modelliert 10007517/p62/abs3/satz2: Name des Arbeitnehmers in der Bestätigung.
* @nicht-modelliert 10007517/p62/abs7/satz1: Anforderungen an die Legitimationen (Ermessensbegriff).
* @nicht-modelliert 10007517/p62/abs7/satz2: Verordnungsermächtigung; die Gewerbelegitimationen-Verordnung 2024 (BGBl. II Nr. 312/2024) legt Ausstattung und Muster fest.
* @nicht-modelliert 10007517/p62/abs7/satz3: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p62/abs7/satz4: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p62/abs7/satz5: Anmerkung der Redaktion, kein Gesetzestext.
* @nicht-modelliert 10007517/p62/abs8/satz3: Anmerkung der Redaktion zur Verordnung, kein Gesetzestext.
* @nicht-modelliert 10007517/p62a/abs3/satz1: gemeinsamer Auftragsverarbeiter (Datenschutz).
* @nicht-modelliert 10007517/p62a/abs3/satz2: Ermächtigung zur Vereinbarung.
* @nicht-modelliert 10007517/p62a/abs3/satz3: Pflichten des Auftragsverarbeiters nach der DSGVO.
* @nicht-modelliert 10007517/p62a/abs5: Zustellung durch den Auftragsverarbeiter.
* Die Verordnungen nach § 54 Abs 2 und § 57 Abs 2 (nicht nachgesehen); zivilrechtliche Folgen verbotener Bestellungen (`KSchG.Ruecktritt`, FAGG); § 62 Abs 8 steht in `GewO.AusserHaus50`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 57 bis 59, 61, 62, 62a GewO | `verbotene_warengruppen`, `werbeveranstaltung_verboten`, `verbotene_darf_nie`, `bestellung_werbeveranstaltung`, `werbeveranstaltung_vier_wochen`, `keine_untersagung`

namespace AustrianLawLean.GewO.Bestellungen54

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

def fassung54 : Datum := ⟨2026, 10, 30⟩
def fassung57 : Datum := ⟨2026, 10, 30⟩
def fassung57alt : Datum := ⟨2025, 1, 1⟩
def fassung58 : Datum := ⟨2025, 1, 1⟩
def fassung59 : Datum := ⟨1994, 3, 19⟩
def fassung61 : Datum := ⟨2002, 8, 1⟩
def fassung62 : Datum := ⟨2025, 1, 1⟩

/-- Ergebnis zu einer Handlung. -/
inductive Erlaubnis where
  | gestattet
  | verboten
  /-- Der Satz sagt darüber nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

private def ausW (bei sonst : Erlaubnis) (w : Wertung) : Erlaubnis :=
  match w with | .ja => bei | .nein => sonst | .offen => .offen

/-! ## § 54: Bestellungen auf Dienstleistungen -/

/-- Die Eingaben zum Aufsuchen wegen Dienstleistungen. -/
structure Dienstbesuch where
  /-- Der Gewerbetreibende selbst oder ein bevollmächtigter Arbeitnehmer. -/
  selbstOderArbeitnehmer : Bool
  gegenstandDesGewerbes : Bool
  andereRechtsvorschrift : Wertung
  privatperson : Bool
  spendeneindruck : Wertung
  /-- In einer Verordnung nach Abs 2 bezeichnet. -/
  inVerordnung : Wertung
  /-- Außerhalb der Betriebsstätte oder Wohnung des Gewerbetreibenden. -/
  ausserhalbBetriebsstaetteUndWohnung : Bool
  deriving Repr

/-- **§ 54 Abs 1 und 2:** Darf man Personen aufsuchen, um Bestellungen auf Dienstleistungen zu sammeln? Der Spendeneindruck und die
    Verordnung verbieten es bei Privatpersonen.

    @key 10007517/p54/abs1/satz1
    @key 10007517/p54/abs1/satz2
    @key 10007517/p54/abs2/satz1 -/
def aufsuchenDienstleistung (tag : Datum) (d : Dienstbesuch) : Option Erlaubnis :=
  seit fassung54 tag (
    let spende := if d.privatperson then d.spendeneindruck else .nein
    let vo := if d.privatperson && d.ausserhalbBetriebsstaetteUndWohnung then d.inVerordnung else .nein
    match Wertung.oder spende vo with
    | .ja => .verboten
    | .offen => .offen
    | .nein =>
      if d.selbstOderArbeitnehmer && d.gegenstandDesGewerbes then ausW .nichtGeregelt .gestattet d.andereRechtsvorschrift
      else .nichtGeregelt)

/-- **§ 54 Abs 2 Satz 1:** Darf eine Bestellung auf eine Dienstleistung entgegengenommen werden? Die Verordnung verbietet es außerhalb der
    Betriebsstätte und Wohnung bei Privatpersonen; sonst ist hier nichts gesagt. -/
def entgegennahmeDienstleistung (tag : Datum) (privatperson ausserhalbBetriebsstaetteUndWohnung : Bool) (inVerordnung : Wertung) : Option Erlaubnis :=
  seit fassung54 tag (if privatperson && ausserhalbBetriebsstaetteUndWohnung then ausW .verboten .nichtGeregelt inVerordnung else .nichtGeregelt)

/-- **§ 54 Abs 3 in der Fassung bis 29. Oktober 2026:** Rücktritt von einem Vertrag, der entgegen einer Verordnung nach Abs 2 zustande kam:
    schriftlich, binnen einer Woche nach Abschluss, Absendung genügt. Verträge ab dem 30. Oktober 2026 nach dieser Regel nicht mehr. -/
def ruecktritt54alt (abschluss absendung : Datum) (entgegenVerordnung : Wertung) (schriftlich : Bool) : Option Wertung :=
  if Datum.le fassung54 abschluss then some .nein
  else if Datum.le ⟨1994, 3, 19⟩ abschluss && Datum.le abschluss absendung then
    let frist := (Fristfunktion.zivilrecht.ende (argKalender .offen) (abschluss.toTag + 7)).rechtzeitig absendung.toTag
    let grund := Wertung.und entgegenVerordnung (Wertung.und (Wertung.ofBool schriftlich) frist)
    some (if Datum.le fassung54 absendung then (match grund with | .nein => .nein | _ => .offen) else grund)
  else none

/-! ## § 57: Waren beim Aufsuchen von Privatpersonen -/

/-- Die Warengruppen des § 57 Abs 1 und die übrigen. -/
inductive Ware where
  | nahrungsergaenzungsmittel
  | gift
  | arzneimittel
  | heilbehelf
  | waffenMunition
  | pyrotechnik
  | grabsteineUndZubehoer
  | graeberschmuck
  /-- Andere Ware; `inVerordnung`: nach § 57 Abs 2 bezeichnet. -/
  | andere (inVerordnung : Wertung)
  deriving Repr

/-- Ist das Aufsuchen wegen dieser Ware verboten (Abs 1 oder Verordnung nach Abs 2)? -/
def warenVerbot : Ware → Wertung
  | .andere v => v
  | _ => .ja

/-- **§ 57 Abs 1 bis 3:** Darf man eine Privatperson aufsuchen, um Bestellungen auf diese Ware zu sammeln? Gestattet ist es Gewerbetreibenden,
    die zu Verkauf oder Vermittlung berechtigt sind, und ihren Bevollmächtigten; sonst sagt Abs 3 nichts.

    @key 10007517/p57/abs1/satz1
    @key 10007517/p57/abs1/satz2
    @key 10007517/p57/abs3/satz1 -/
def aufsuchenWare (tag : Datum) (w : Ware) (privatperson berechtigtOderBevollmaechtigt : Bool) (spendeneindruck : Wertung) : Option Erlaubnis :=
  seit fassung57 tag (
    if privatperson = false then .nichtGeregelt
    else match Wertung.oder (warenVerbot w) spendeneindruck with
    | .ja => .verboten
    | .offen => .offen
    | .nein => if berechtigtOderBevollmaechtigt then .gestattet else .nichtGeregelt)

/-! ## § 57 Abs 4 bis 8: Werbeveranstaltungen -/

/-- Eine Werbeveranstaltung für Privatpersonen. -/
structure Veranstaltung where
  ware : Ware
  anPrivatpersonen : Bool
  inBetriebsstaetteOderWohnungDesGewerbetreibenden : Bool
  imPrivathaushalt : Bool
  imAusland : Bool
  deriving Repr

/-- **§ 57 Abs 4:** Ist die Werbeveranstaltung verboten? Wer sie organisiert, ist gleichgültig.

    @key 10007517/p57/abs4/satz1
    @key 10007517/p57/abs4/satz2 -/
def veranstaltungVerboten (tag : Datum) (v : Veranstaltung) : Option Wertung :=
  seit fassung57 tag (if v.anPrivatpersonen then warenVerbot v.ware else .nein)

/-- Steht fest, dass sie nach Abs 4 verboten ist? -/
def verbotFestgestellt (v : Veranstaltung) : Bool :=
  v.anPrivatpersonen && (match warenVerbot v.ware with | .ja => true | .nein => false | .offen => false)

/-- **§ 57 Abs 8:** Gelten die Abs 6 und 7 für sie? Nicht im Privathaushalt (Abs 8) und nicht für eine nach Abs 4 verbotene Veranstaltung. -/
def abs6und7Greifen (v : Veranstaltung) : Bool := !v.imPrivathaushalt && !verbotFestgestellt v

/-- **§ 57 Abs 5 Satz 1 und Abs 8:** Gilt Abs 5 für sie? Zusätzlich nur außerhalb der Betriebsstätte oder Wohnung des Gewerbetreibenden. -/
def abs5Greift (v : Veranstaltung) : Bool := abs6und7Greifen v && !v.inBetriebsstaetteOderWohnungDesGewerbetreibenden

/-- **§ 57 Abs 5 Satz 1 und Abs 8:** Ist sie anzuzeigen? Nicht, wenn sie verboten ist, in Betriebsstätte oder Wohnung des Gewerbetreibenden oder
    in einem Privathaushalt stattfindet. Richtet sie sich nicht an Privatpersonen, ist es offen: Abs 5 nennt sie nicht als Voraussetzung, nur Z 4
    spricht von der an sie gerichteten Werbezusendung (Lesart).

    @key 10007517/p57/abs5/satz1
    @key 10007517/p57/abs8 -/
def anzeigepflichtig (tag : Datum) (v : Veranstaltung) : Option Wertung :=
  seit fassung57 tag (
    if abs5Greift v = false then .nein
    else if v.anPrivatpersonen = false then .offen
    else Wertung.nicht (warenVerbot v.ware))

/-- Welche Behörde nach dem Ort zuständig ist. -/
inductive Behoerdenort where
  | ortDerVeranstaltung
  | ortDesAnbietens
  /-- Abs 5 gilt nicht: nichts anzuzeigen. -/
  | keineAnzeige
  deriving DecidableEq, Repr

/-- **§ 57 Abs 5 Satz 1 und 2:** Bei Veranstaltungen im Ausland zählt der Ort des Anbietens; die Frist rechnet dann bis zum Anbieten.

    @key 10007517/p57/abs5/satz2 -/
def behoerdenort (tag : Datum) (v : Veranstaltung) : Option Behoerdenort :=
  seit fassung57 tag (if abs5Greift v = false then .keineAnzeige else if v.imAusland then .ortDesAnbietens else .ortDerVeranstaltung)

private def fristWochen (stichtag einlangen : Datum) (tageVorher : Nat) : Wertung :=
  (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (stichtag.toTag - tageVorher)).rechtzeitig einlangen.toTag

/-- Ob die Anzeige rechtzeitig war. -/
inductive Anzeigefrist where
  | rechtzeitig
  | verspaetet
  | offen
  /-- Abs 5 gilt nicht. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

private def ausFrist (w : Wertung) : Anzeigefrist :=
  match w with | .ja => .rechtzeitig | .nein => .verspaetet | .offen => .offen

/-- **§ 57 Abs 5:** Ist die Anzeige rechtzeitig? `stichtag` ist die Veranstaltung, im Ausland das Anbieten. Für Veranstaltungen vor dem
    30. Oktober 2026 sechs Wochen vorher. Für spätere vier Wochen; eine Anzeige vor dem 30. Oktober 2026, die die alte Frist versäumt, die neue
    aber wahrt, ist `offen`. -/
def anzeigeRechtzeitig (v : Veranstaltung) (stichtag einlangen : Datum) : Option Anzeigefrist :=
  if Datum.lt stichtag fassung57alt || Datum.lt einlangen fassung57alt then none
  else if abs5Greift v = false then some .nichtAnwendbar
  else if Datum.lt stichtag fassung57 then some (ausFrist (fristWochen stichtag einlangen 42))
  else if Datum.le fassung57 einlangen then some (ausFrist (fristWochen stichtag einlangen 28))
  else some (match fristWochen stichtag einlangen 42, fristWochen stichtag einlangen 28 with
    | .ja, _ => .rechtzeitig
    | .nein, .nein => .verspaetet
    | _, _ => .offen)

/-- Die fünf Angaben der Anzeige. -/
structure Anzeigeinhalt where
  nameUndAnschrift : Bool
  zeitUndOrt : Bool
  artDerWaren : Bool
  textDerWerbezusendung : Bool
  nameUndAnschriftDesBeworbenen : Bool
  deriving Repr

/-- Ob Angaben vollständig sind. -/
inductive Angabenstand where
  | vollstaendig
  | unvollstaendig
  /-- Ob die Pflicht gilt, lässt der Text offen. -/
  | offen
  /-- Die Pflicht zu diesen Angaben gilt für die Veranstaltung nicht. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

private def ausAngaben (greift alle : Bool) : Angabenstand :=
  if !greift then .nichtAnwendbar else if alle then .vollstaendig else .unvollstaendig

/-- **§ 57 Abs 5 Satz 3:** Ist der Inhalt der Anzeige vollständig?

    @key 10007517/p57/abs5/satz3
    @key 10007517/p57/abs5/z1
    @key 10007517/p57/abs5/z2
    @key 10007517/p57/abs5/z3
    @key 10007517/p57/abs5/z4
    @key 10007517/p57/abs5/z5 -/
def inhaltVollstaendig (tag : Datum) (v : Veranstaltung) (a : Anzeigeinhalt) : Option Angabenstand :=
  seit fassung57 tag (ausAngaben (abs5Greift v)
    (a.nameUndAnschrift && a.zeitUndOrt && a.artDerWaren && a.textDerWerbezusendung && a.nameUndAnschriftDesBeworbenen))

/-- Die Angaben der Werbezusendung; bei Reisen auch Name und Standort des Reiseveranstalters. -/
structure Werbezusendung where
  nameAnschriftZeitOrt : Bool
  charakterisierung : Bool
  bewirbtReisen : Bool
  reiseveranstalterGenannt : Bool
  hinweisAufVerbot : Bool
  deriving Repr

/-- **§ 57 Abs 6:** Ist die Werbezusendung vollständig?

    @key 10007517/p57/abs6/satz1
    @key 10007517/p57/abs6/z1
    @key 10007517/p57/abs6/z2
    @key 10007517/p57/abs6/z3

    Abs 6 spricht von ‚die Veranstaltung‘ und knüpft damit an die anzuzeigende nach Abs 5 an. Für Veranstaltungen in Betriebsstätte oder Wohnung
    des Gewerbetreibenden ist es deshalb `offen`. -/
def zusendungVollstaendig (tag : Datum) (v : Veranstaltung) (w : Werbezusendung) : Option Angabenstand :=
  seit fassung57 tag (
    if abs6und7Greifen v && v.inBetriebsstaetteOderWohnungDesGewerbetreibenden then .offen
    else ausAngaben (abs6und7Greifen v)
      (w.nameAnschriftZeitOrt && w.charakterisierung && (!w.bewirbtReisen || w.reiseveranstalterGenannt) && w.hinweisAufVerbot))

/-- Ob die Behörde untersagen muss. -/
inductive Untersagung where
  | zuUntersagen
  | keinGrund
  | offen
  /-- Abs 7 und 7a gelten nicht (Privathaushalt oder schon nach Abs 4 verboten). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- **§ 57 Abs 7 Satz 1 und Abs 7a Satz 1:** Muss die Behörde untersagen? Die Veranstaltung im Inland, das Anbieten im Ausland.

    @key 10007517/p57/abs7/satz1
    @key 10007517/p57/abs7a/satz1 -/
def mussUntersagen (tag : Datum) (v : Veranstaltung) (pflichtenNichtErfuellt wiederholteVerstoesse : Wertung) : Option Untersagung :=
  seit fassung57 tag (
    if abs6und7Greifen v = false then .nichtAnwendbar
    else match Wertung.oder pflichtenNichtErfuellt wiederholteVerstoesse with
    | .ja => if v.inBetriebsstaetteOderWohnungDesGewerbetreibenden then .offen else .zuUntersagen
    | .nein => .keinGrund
    | .offen => .offen)

/-- Ob die Veranstaltung stattfinden darf. -/
inductive Durchfuehrung where
  | darf
  | untersagt
  | verbotenNachAbs4
  | offen
  /-- Abs 7 Satz 2 gilt nicht (Privathaushalt, Betriebsstätte oder Wohnung des Gewerbetreibenden). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- **§ 57 Abs 7 Satz 2 und Abs 7a Satz 2 mit Abs 4:** Darf sie durchgeführt (angeboten) werden, obwohl ein Untersagungsgrund vorliegt? Nie, wenn
    sie nach Abs 4 verboten ist. Ja, wenn die ordnungsgemäß angezeigte Veranstaltung nicht bis zwei Wochen vorher untersagt wurde. Ist die Anzeige
    nicht ordnungsgemäß oder das Verbot offen, sagt der Satz nichts (`offen`).

    @key 10007517/p57/abs7/satz2
    @key 10007517/p57/abs7a/satz2 -/
def darfDennochStattfinden (stichtag : Datum) (v : Veranstaltung) (ordnungsgemaessAngezeigt : Wertung) (bescheid : Option Datum) :
    Option Durchfuehrung :=
  seit fassung57 stichtag (
    let rechtzeitigerBescheid : Wertung := match bescheid with
      | none => .nein
      | some b => (Fristfunktion.rueckwaerts.ende (argKalender .offen) (stichtag.toTag - 14)).rechtzeitig b.toTag
    if verbotFestgestellt v then .verbotenNachAbs4
    else if abs5Greift v = false then .nichtAnwendbar
    else match rechtzeitigerBescheid with
      | .ja => .untersagt
      | .offen => .offen
      | .nein =>
        match Wertung.und ordnungsgemaessAngezeigt (Wertung.nicht (if v.anPrivatpersonen then warenVerbot v.ware else .nein)) with
        | .ja => .darf
        | _ => .offen)

/-! ## § 58: Druckwerke -/

/-- Wo Bestellungen auf Druckwerke gesammelt werden. -/
inductive Sammelort where
  | vonHausZuHaus
  | strasse
  | sonst
  deriving DecidableEq, Repr

/-- **§ 58 Satz 1 und 3:** Darf man Bestellungen auf Druckwerke sammeln? Von Haus zu Haus, an anderen Orten nicht; ‚§ 57 findet keine Anwendung‘.

    @key 10007517/p58/t1/satz1
    @key 10007517/p58/t1/satz3 -/
def sammelnDruckwerke (tag : Datum) (haendlerOderVermittlerVonDruckwerken : Bool) (ort : Sammelort) : Option Erlaubnis :=
  seit fassung58 tag (match ort with
    | .vonHausZuHaus => if haendlerOderVermittlerVonDruckwerken then .gestattet else .nichtGeregelt
    | .strasse => .verboten
    | .sonst => .verboten)

/-! ## §§ 59 und 61: Entgegennahme von Bestellungen -/

/-- Wo die Bestellung einer Privatperson entgegengenommen wird. -/
inductive Annahmeort where
  | betriebsstaetteOderWohnung
  | messeOderMarkt
  /-- Anlässlich des nach den §§ 57 und 58 zulässigen Sammelns. -/
  | beimZulaessigenSammeln
  | modevorfuehrung (geladenesPublikum solcheWaren : Bool)
  /-- Werbeveranstaltung außerhalb von Betriebsstätte und Wohnung. -/
  | werbeveranstaltung
  | strasse
  | sonst
  deriving DecidableEq, Repr

/-- Ware oder Vermietung; Dienstleistungen regelt § 54. -/
inductive Gegenstand where
  | ware
  | vermietung
  | dienstleistung
  deriving DecidableEq, Repr

/-- **§ 61:** Die §§ 57 bis 59 gelten sinngemäß für das Vermieten von Waren.

    @key 10007517/p61/t1 -/
def p57bis59Anwendbar (tag : Datum) (g : Gegenstand) : Option Bool :=
  seit fassung61 tag (match g with | .ware => true | .vermietung => true | .dienstleistung => false)

/-- **§ 59 Abs 1 und 2 Satz 1:** Darf die Bestellung entgegengenommen werden? Nur an den genannten Orten, sonst unzulässig; Dienstleistungen regelt § 54.

    @key 10007517/p59/abs1/satz1
    @key 10007517/p59/abs1/z1
    @key 10007517/p59/abs1/z2
    @key 10007517/p59/abs1/z3
    @key 10007517/p59/abs1/z4
    @key 10007517/p59/abs2/satz1 -/
def entgegennahme (tag : Datum) (g : Gegenstand) (privatperson : Bool) (o : Annahmeort) : Option Erlaubnis :=
  seit fassung59 tag (
    if privatperson = false ∨ g = .dienstleistung then .nichtGeregelt
    else match o with
    | .betriebsstaetteOderWohnung => .gestattet
    | .messeOderMarkt => .gestattet
    | .beimZulaessigenSammeln => .gestattet
    | .modevorfuehrung geladen solche => if geladen && solche then .gestattet else .verboten
    | .werbeveranstaltung => .verboten
    | .strasse => .verboten
    | .sonst => .verboten)

/-- **§ 59 Abs 2 Satz 2:** Unzulässig ist auch, dass ein Dritter die bei der Veranstaltung ausgefüllten Bestellscheine zur Weiterleitung übernimmt.

    @key 10007517/p59/abs2/satz2 -/
def bestellscheineDurchDritte (tag : Datum) (beiWerbeveranstaltungAusgefuellt drittenZurWeiterleitungUebergeben : Bool) : Option Erlaubnis :=
  seit fassung59 tag (if beiWerbeveranstaltungAusgefuellt && drittenZurWeiterleitungUebergeben then .verboten else .nichtGeregelt)

/-! ## §§ 62 und 62a: Gewerbelegitimation -/

/-- Für wen die Legitimation beantragt wird. -/
inductive Antragsteller where
  | gewerbetreibender
  /-- Für einen Arbeitnehmer, auf Antrag des Gewerbetreibenden, mit Nachweis des Arbeitsverhältnisses. -/
  | arbeitnehmer (arbeitsverhaeltnisNachgewiesen : Bool)
  deriving Repr

/-- Der Stand des Anspruchs auf Ausstellung. -/
inductive Anspruch62 where
  | besteht
  /-- Der Antrag enthält die nötigen Daten oder den Identitätsnachweis nicht (Satz 4); was daraus folgt, sagt die Stelle nicht. -/
  | antragUnvollstaendig
  | keinAnspruch
  deriving DecidableEq, Repr

/-- **§ 62 Abs 1 Satz 1 bis 4:** Besteht der Anspruch auf Ausstellung? Wer mitführen muss, hat ihn auf Antrag; der Antrag muss die Daten und den
    Identitätsnachweis enthalten.

    @key 10007517/p62/abs1/satz1
    @key 10007517/p62/abs1/satz2
    @key 10007517/p62/abs1/satz3
    @key 10007517/p62/abs1/satz4 -/
def anspruchAufLegitimation (tag : Datum) (a : Antragsteller) (mussMitfuehren antrag identitaetNachgewiesen datenEnthalten : Bool) :
    Option Anspruch62 :=
  seit fassung62 tag (
    let nachweis := match a with | .gewerbetreibender => true | .arbeitnehmer n => n
    if !(mussMitfuehren && antrag && nachweis) then .keinAnspruch
    else if !(identitaetNachgewiesen && datenEnthalten) then .antragUnvollstaendig
    else .besteht)

/-- Eine Verurteilung des Arbeitnehmers. -/
structure Verurteilung where
  /-- Freiheitsstrafe in Monaten und zusätzlichen Tagen. -/
  freiheitsstrafeMonate : Nat
  freiheitsstrafeTage : Nat
  geldstrafeTagessaetze : Nat
  getilgt : Bool
  /-- Begehung der gleichen oder einer ähnlichen Straftat im Geschäftsbetrieb zu befürchten. -/
  wiederholungZuBefuerchten : Wertung
  deriving Repr

/-- **§ 62 Abs 4 Satz 2:** Übersteigt die Freiheitsstrafe drei Monate? Drei Monate sind 89 bis 92 Tage; wo das nicht entscheidet, `offen`. -/
def ueberDreiMonate (monate tage : Nat) : Wertung :=
  if 3 < monate ∨ (monate = 3 ∧ 0 < tage) ∨ 92 < monate * 28 + tage then .ja
  else if 28 ≤ tage then .offen
  else .nein

/-- **§ 62 Abs 4 Satz 1 und 2:** Ist die Ausstellung zu versagen? Für den Gewerbetreibenden ohne Berechtigung; für den Arbeitnehmer bei mehr als
    drei Monaten Freiheitsstrafe oder mehr als 180 Tagessätzen, nicht getilgt und zu befürchtender Wiederholung.

    @key 10007517/p62/abs4/satz1
    @key 10007517/p62/abs4/satz2 -/
def zuVersagen (tag : Datum) (gewerbetreibenderBerechtigt : Bool) (arbeitnehmerVerurteilung : Option Verurteilung) : Option Wertung :=
  seit fassung62 tag (
    if gewerbetreibenderBerechtigt = false then .ja
    else match arbeitnehmerVerurteilung with
    | none => .nein
    | some v =>
      Wertung.und (Wertung.oder (ueberDreiMonate v.freiheitsstrafeMonate v.freiheitsstrafeTage) (Wertung.ofBool (decide (180 < v.geldstrafeTagessaetze))))
        (Wertung.und (Wertung.ofBool (!v.getilgt)) v.wiederholungZuBefuerchten))

/-- **§ 62 Abs 4 Satz 3:** Zu entziehen, wenn die Umstände der Sätze 1 und 2 nach der Zustellung eintreten. Am Zustelltag selbst hängt es an der
    Uhrzeit (`offen`).

    @key 10007517/p62/abs4/satz3 -/
def zuEntziehen (tag zustellung eintritt : Datum) (umstandEingetreten : Wertung) : Option Wertung :=
  seit fassung62 tag (
    if Datum.lt zustellung eintritt then umstandEingetreten
    else if zustellung = eintritt then Wertung.und umstandEingetreten .offen
    else .nein)

/-- **§ 62 Abs 3 Satz 1, 3 und 4:** Gilt die Antragsbestätigung an diesem Tag als Legitimation? Zwei Monate ab Ausstellung, längstens bis zur Versagung.

    @key 10007517/p62/abs3/satz1
    @key 10007517/p62/abs3/satz3
    @key 10007517/p62/abs3/satz4 -/
def bestaetigungGilt (ausstellung tag : Datum) (versagung : Option Datum) : Option Bool :=
  seit fassung62 ausstellung (
    Datum.le ausstellung tag && Datum.le tag (ausstellung.plusMonate 2) &&
      (match versagung with | none => true | some v => Datum.lt tag v))

/-- Warum eine neue Legitimation beantragt wird. -/
inductive Neuantrag where
  | ablaufStehtBevor
  | gueltigkeitVerloren
  | verlustOderDiebstahl (bestaetigungUeberAnzeige : Bool)
  | eintragungWuerdeUnrichtig
  deriving Repr

/-- Die Gültigkeit endet zehn Jahre nach der Ausstellung (Abs 6 Satz 1). -/
def ablauf (ausstellung : Datum) : Datum := ausstellung.plusMonate 120

/-- **§ 62 Abs 5 und Abs 6 Satz 2:** Kann heute eine neue Legitimation beantragt werden? Vor dem Ablauf frühestens sechs Monate davor.

    @key 10007517/p62/abs5/satz1
    @key 10007517/p62/abs5/z1
    @key 10007517/p62/abs5/z2
    @key 10007517/p62/abs5/z3
    @key 10007517/p62/abs5/z4
    @key 10007517/p62/abs6/satz2 -/
def neuerAntragMoeglich (tag ausstellung : Datum) (grund : Neuantrag) : Option Bool :=
  seit fassung62 tag (match grund with
    | .ablaufStehtBevor => Datum.le (ausstellung.plusMonate 114) tag
    | .gueltigkeitVerloren => true
    | .verlustOderDiebstahl b => b
    | .eintragungWuerdeUnrichtig => true)

/-- Vorzeitiger Verlust der Gültigkeit (Abs 6 letzter Satz). -/
structure Verlust where
  eintragungenUnkenntlich : Bool
  lichtbildNichtMehrErkennbar : Bool
  dienstverhaeltnisBeendet : Bool
  neueAusgestellt : Bool
  deriving Repr

/-- **§ 62 Abs 6 Satz 1 und 3:** Ist die Legitimation an diesem Tag noch gültig? Der Tag zehn Jahre nach der Ausstellung zählt noch.

    @key 10007517/p62/abs6/satz1
    @key 10007517/p62/abs6/satz3 -/
def gueltig (tag ausstellung : Datum) (v : Verlust) : Option Bool :=
  seit fassung62 tag (
    Datum.le ausstellung tag && Datum.le tag (ablauf ausstellung) &&
      !(v.eintragungenUnkenntlich || v.lichtbildNichtMehrErkennbar || v.dienstverhaeltnisBeendet || v.neueAusgestellt))

/-- **§ 62a Abs 4:** Spätester Löschtag der Daten aus dem Antrag (sechs Monate nach Zustellung) und der für neue Legitimationen gespeicherten
    Nummer, Namen und Ablaufdatum (zwei Jahre nach Ablauf); früher, sobald nicht mehr benötigt. Die elektronische Aktenführung ist ausgenommen.

    @key 10007517/p62a/abs4/satz1
    @key 10007517/p62a/abs4/satz2 -/
def loeschfristen (zustellung ausstellung : Datum) : Option (Datum × Datum) :=
  seit fassung62 zustellung (zustellung.plusMonate 6, (ablauf ausstellung).plusMonate 24)

/-! ## Sätze und Beispiele -/

def tag0 : Datum := ⟨2026, 11, 2⟩

theorem verbotene_warengruppen :
    aufsuchenWare tag0 .nahrungsergaenzungsmittel true true .nein = some .verboten ∧
    aufsuchenWare tag0 .gift true true .nein = some .verboten ∧ aufsuchenWare tag0 .arzneimittel true true .nein = some .verboten ∧
    aufsuchenWare tag0 .heilbehelf true true .nein = some .verboten ∧ aufsuchenWare tag0 .waffenMunition true true .nein = some .verboten ∧
    aufsuchenWare tag0 .pyrotechnik true true .nein = some .verboten ∧ aufsuchenWare tag0 .grabsteineUndZubehoer true true .nein = some .verboten ∧
    aufsuchenWare tag0 .graeberschmuck true true .nein = some .verboten ∧ aufsuchenWare tag0 (.andere .ja) true true .nein = some .verboten ∧
    aufsuchenWare tag0 (.andere .nein) true true .nein = some .gestattet ∧ aufsuchenWare tag0 (.andere .nein) true true .ja = some .verboten ∧
    aufsuchenWare tag0 (.andere .nein) true false .nein = some .nichtGeregelt ∧ aufsuchenWare tag0 .arzneimittel false true .nein = some .nichtGeregelt ∧
    aufsuchenWare tag0 (.andere .offen) true true .nein = some .offen ∧ aufsuchenWare ⟨2026, 10, 29⟩ .gift true true .nein = none := by
  decide +kernel

def beispielBesuch : Dienstbesuch :=
  { selbstOderArbeitnehmer := true, gegenstandDesGewerbes := true, andereRechtsvorschrift := .nein, privatperson := true,
    spendeneindruck := .nein, inVerordnung := .nein, ausserhalbBetriebsstaetteUndWohnung := true }

theorem dienstleistungen :
    aufsuchenDienstleistung tag0 beispielBesuch = some .gestattet ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with spendeneindruck := .ja } = some .verboten ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with inVerordnung := .ja } = some .verboten ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with privatperson := false, inVerordnung := .ja } = some .gestattet ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with inVerordnung := .ja, ausserhalbBetriebsstaetteUndWohnung := false } = some .gestattet ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with spendeneindruck := .offen } = some .offen ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with selbstOderArbeitnehmer := false } = some .nichtGeregelt ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with gegenstandDesGewerbes := false } = some .nichtGeregelt ∧
    aufsuchenDienstleistung tag0 { beispielBesuch with andereRechtsvorschrift := .ja } = some .nichtGeregelt ∧
    entgegennahmeDienstleistung tag0 true true .ja = some .verboten ∧ entgegennahmeDienstleistung tag0 true true .nein = some .nichtGeregelt ∧
    entgegennahmeDienstleistung tag0 false true .ja = some .nichtGeregelt ∧ entgegennahmeDienstleistung tag0 true false .ja = some .nichtGeregelt ∧
    aufsuchenDienstleistung ⟨2026, 10, 29⟩ beispielBesuch = none := by decide +kernel

theorem ruecktritt_neu_weg :
    ruecktritt54alt ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩ .ja true = some .nein ∧
    ruecktritt54alt ⟨2026, 10, 30⟩ ⟨2026, 10, 30⟩ .ja true = some .nein ∧
    ruecktritt54alt ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ .ja true = some .ja ∧
    ruecktritt54alt ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ .ja true = some .nein ∧
    ruecktritt54alt ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ .nein true = some .nein ∧
    ruecktritt54alt ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ .ja false = some .nein ∧
    ruecktritt54alt ⟨2026, 10, 28⟩ ⟨2026, 11, 2⟩ .ja true = some .offen ∧
    ruecktritt54alt ⟨2026, 10, 28⟩ ⟨2026, 10, 29⟩ .ja true = some .ja ∧
    ruecktritt54alt ⟨2026, 10, 28⟩ ⟨2026, 11, 20⟩ .ja true = some .nein ∧
    ruecktritt54alt ⟨1994, 3, 18⟩ ⟨1994, 3, 21⟩ .ja true = none := by decide +kernel

def beispielParty : Veranstaltung :=
  { ware := .andere .nein, anPrivatpersonen := true, inBetriebsstaetteOderWohnungDesGewerbetreibenden := false, imPrivathaushalt := false, imAusland := false }

theorem werbeveranstaltung_verboten :
    veranstaltungVerboten tag0 { beispielParty with ware := .nahrungsergaenzungsmittel } = some .ja ∧
    veranstaltungVerboten tag0 { beispielParty with ware := .andere .ja } = some .ja ∧
    veranstaltungVerboten tag0 beispielParty = some .nein ∧
    veranstaltungVerboten tag0 { beispielParty with ware := .gift, anPrivatpersonen := false } = some .nein ∧
    anzeigepflichtig tag0 beispielParty = some .ja ∧
    anzeigepflichtig tag0 { beispielParty with imPrivathaushalt := true } = some .nein ∧
    anzeigepflichtig tag0 { beispielParty with inBetriebsstaetteOderWohnungDesGewerbetreibenden := true } = some .nein ∧
    anzeigepflichtig tag0 { beispielParty with anPrivatpersonen := false } = some .offen ∧
    anzeigepflichtig tag0 { beispielParty with anPrivatpersonen := false, imPrivathaushalt := true } = some .nein ∧
    anzeigepflichtig tag0 { beispielParty with ware := .gift } = some .nein ∧
    anzeigepflichtig tag0 { beispielParty with ware := .andere .offen } = some .offen ∧
    behoerdenort tag0 { beispielParty with imAusland := true } = some .ortDesAnbietens ∧
    behoerdenort tag0 beispielParty = some .ortDerVeranstaltung ∧
    behoerdenort tag0 { beispielParty with imPrivathaushalt := true } = some .keineAnzeige := by decide +kernel

/-- Veranstaltung am Do, 10. Dezember 2026; vier Wochen vorher ist Do, 12. November. -/
theorem werbeveranstaltung_vier_wochen :
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 10⟩ ⟨2026, 11, 11⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 10⟩ ⟨2026, 11, 12⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 10⟩ ⟨2026, 11, 13⟩ = some .verspaetet ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 20⟩ ⟨2026, 11, 20⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 20⟩ ⟨2026, 11, 22⟩ = some .offen ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 11, 20⟩ ⟨2026, 10, 20⟩ = some .offen ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 11, 20⟩ ⟨2026, 10, 5⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 11, 10⟩ ⟨2026, 10, 20⟩ = some .verspaetet ∧
    anzeigeRechtzeitig { beispielParty with imPrivathaushalt := true } ⟨2026, 12, 10⟩ ⟨2026, 11, 13⟩ = some .nichtAnwendbar ∧
    anzeigeRechtzeitig { beispielParty with ware := .gift } ⟨2026, 12, 10⟩ ⟨2026, 11, 13⟩ = some .nichtAnwendbar ∧
    anzeigeRechtzeitig beispielParty ⟨2025, 3, 10⟩ ⟨2024, 12, 31⟩ = none ∧
    anzeigeRechtzeitig beispielParty ⟨2024, 12, 31⟩ ⟨2025, 1, 2⟩ = none := by decide +kernel

/-- Veranstaltungen vor dem 30. Oktober 2026: sechs Wochen, auch wenn vier gewahrt wären. -/
theorem anzeige_alte_veranstaltung :
    anzeigeRechtzeitig beispielParty ⟨2025, 3, 10⟩ ⟨2025, 2, 3⟩ = some .verspaetet ∧
    anzeigeRechtzeitig beispielParty ⟨2025, 3, 10⟩ ⟨2025, 1, 27⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 10, 29⟩ ⟨2026, 9, 18⟩ = some .verspaetet ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 10, 29⟩ ⟨2026, 11, 2⟩ = some .verspaetet ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 10, 30⟩ ⟨2026, 9, 25⟩ = some .offen := by decide +kernel

/-- Untersagung bis zwei Wochen vor dem 10. Dezember 2026. -/
theorem keine_untersagung :
    darfDennochStattfinden ⟨2026, 12, 10⟩ beispielParty .ja none = some .darf ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ beispielParty .ja (some ⟨2026, 11, 26⟩) = some .untersagt ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ beispielParty .ja (some ⟨2026, 11, 27⟩) = some .darf ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ beispielParty .nein none = some .offen ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ { beispielParty with anPrivatpersonen := false } .ja none = some .darf ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ beispielParty .offen none = some .offen ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ beispielParty .nein (some ⟨2026, 11, 26⟩) = some .untersagt ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ { beispielParty with imPrivathaushalt := true } .ja none = some .nichtAnwendbar ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ { beispielParty with inBetriebsstaetteOderWohnungDesGewerbetreibenden := true } .ja none =
      some .nichtAnwendbar ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ { beispielParty with ware := .andere .offen } .ja none = some .offen ∧
    mussUntersagen tag0 beispielParty .nein .ja = some .zuUntersagen ∧ mussUntersagen tag0 beispielParty .ja .nein = some .zuUntersagen ∧
    mussUntersagen tag0 beispielParty .nein .nein = some .keinGrund ∧ mussUntersagen tag0 beispielParty .offen .nein = some .offen ∧
    mussUntersagen tag0 { beispielParty with imPrivathaushalt := true } .ja .ja = some .nichtAnwendbar := by decide +kernel

/-- Eine Waffen-Party, angezeigt und ohne Bescheid, darf nicht stattfinden. -/
theorem verbotene_darf_nie :
    darfDennochStattfinden ⟨2026, 12, 10⟩ { beispielParty with ware := .waffenMunition } .ja none = some .verbotenNachAbs4 ∧
    darfDennochStattfinden ⟨2026, 12, 10⟩ { beispielParty with ware := .waffenMunition, imPrivathaushalt := true } .ja none =
      some .verbotenNachAbs4 ∧
    mussUntersagen tag0 { beispielParty with ware := .waffenMunition } .ja .ja = some .nichtAnwendbar := by decide +kernel

theorem anzeigeinhalt_alle :
    inhaltVollstaendig tag0 beispielParty ⟨true, true, true, true, true⟩ = some .vollstaendig ∧
    inhaltVollstaendig tag0 beispielParty ⟨false, true, true, true, true⟩ = some .unvollstaendig ∧
    inhaltVollstaendig tag0 beispielParty ⟨true, false, true, true, true⟩ = some .unvollstaendig ∧
    inhaltVollstaendig tag0 beispielParty ⟨true, true, false, true, true⟩ = some .unvollstaendig ∧
    inhaltVollstaendig tag0 beispielParty ⟨true, true, true, false, true⟩ = some .unvollstaendig ∧
    inhaltVollstaendig tag0 beispielParty ⟨true, true, true, true, false⟩ = some .unvollstaendig ∧
    inhaltVollstaendig tag0 { beispielParty with imPrivathaushalt := true } ⟨false, true, true, true, true⟩ = some .nichtAnwendbar ∧
    zusendungVollstaendig tag0 beispielParty ⟨true, true, false, false, true⟩ = some .vollstaendig ∧
    zusendungVollstaendig tag0 beispielParty ⟨true, true, true, false, true⟩ = some .unvollstaendig ∧
    zusendungVollstaendig tag0 beispielParty ⟨true, true, true, true, true⟩ = some .vollstaendig ∧
    zusendungVollstaendig tag0 beispielParty ⟨false, true, false, false, true⟩ = some .unvollstaendig ∧
    zusendungVollstaendig tag0 beispielParty ⟨true, false, false, false, true⟩ = some .unvollstaendig ∧
    zusendungVollstaendig tag0 beispielParty ⟨true, true, false, false, false⟩ = some .unvollstaendig ∧
    zusendungVollstaendig tag0 { beispielParty with imPrivathaushalt := true } ⟨false, true, false, false, true⟩ = some .nichtAnwendbar ∧
    zusendungVollstaendig tag0 { beispielParty with inBetriebsstaetteOderWohnungDesGewerbetreibenden := true } ⟨false, true, false, false, true⟩ =
      some .offen ∧
    mussUntersagen tag0 { beispielParty with inBetriebsstaetteOderWohnungDesGewerbetreibenden := true } .ja .nein = some .offen ∧
    mussUntersagen tag0 { beispielParty with inBetriebsstaetteOderWohnungDesGewerbetreibenden := true } .nein .nein = some .keinGrund := by
  decide +kernel

theorem druckwerke :
    sammelnDruckwerke tag0 true .vonHausZuHaus = some .gestattet ∧ sammelnDruckwerke tag0 false .vonHausZuHaus = some .nichtGeregelt ∧
    sammelnDruckwerke tag0 true .strasse = some .verboten ∧ sammelnDruckwerke tag0 true .sonst = some .verboten := by decide +kernel

theorem bestellung_werbeveranstaltung :
    entgegennahme tag0 .ware true .werbeveranstaltung = some .verboten ∧
    entgegennahme tag0 .vermietung true .strasse = some .verboten ∧
    entgegennahme tag0 .ware true .betriebsstaetteOderWohnung = some .gestattet ∧
    entgegennahme tag0 .ware true .messeOderMarkt = some .gestattet ∧
    entgegennahme tag0 .ware true .beimZulaessigenSammeln = some .gestattet ∧
    entgegennahme tag0 .ware true (.modevorfuehrung true true) = some .gestattet ∧
    entgegennahme tag0 .ware true (.modevorfuehrung false true) = some .verboten ∧
    entgegennahme tag0 .ware true (.modevorfuehrung true false) = some .verboten ∧
    entgegennahme tag0 .ware true .sonst = some .verboten ∧
    entgegennahme tag0 .ware false .strasse = some .nichtGeregelt ∧
    entgegennahme tag0 .dienstleistung true .strasse = some .nichtGeregelt ∧
    bestellscheineDurchDritte tag0 true true = some .verboten ∧ bestellscheineDurchDritte tag0 true false = some .nichtGeregelt ∧
    bestellscheineDurchDritte tag0 false true = some .nichtGeregelt ∧
    p57bis59Anwendbar tag0 .vermietung = some true ∧ p57bis59Anwendbar tag0 .dienstleistung = some false := by decide +kernel

theorem legitimation_versagung :
    anspruchAufLegitimation tag0 .gewerbetreibender true true true true = some .besteht ∧
    anspruchAufLegitimation tag0 .gewerbetreibender true true false true = some .antragUnvollstaendig ∧
    anspruchAufLegitimation tag0 .gewerbetreibender true true true false = some .antragUnvollstaendig ∧
    anspruchAufLegitimation tag0 (.arbeitnehmer false) true true true true = some .keinAnspruch ∧
    anspruchAufLegitimation tag0 (.arbeitnehmer true) true false true true = some .keinAnspruch ∧
    anspruchAufLegitimation tag0 .gewerbetreibender false true false false = some .keinAnspruch ∧
    zuVersagen tag0 false none = some .ja ∧ zuVersagen tag0 true none = some .nein ∧
    zuVersagen tag0 true (some ⟨4, 0, 0, false, .ja⟩) = some .ja ∧ zuVersagen tag0 true (some ⟨3, 0, 180, false, .ja⟩) = some .nein ∧
    zuVersagen tag0 true (some ⟨3, 1, 0, false, .ja⟩) = some .ja ∧ zuVersagen tag0 true (some ⟨0, 181, 0, false, .ja⟩) = some .ja ∧
    zuVersagen tag0 true (some ⟨0, 0, 181, false, .ja⟩) = some .ja ∧ zuVersagen tag0 true (some ⟨4, 0, 0, true, .ja⟩) = some .nein ∧
    zuVersagen tag0 true (some ⟨4, 0, 0, false, .offen⟩) = some .offen ∧
    ueberDreiMonate 2 27 = .nein ∧ ueberDreiMonate 2 28 = .offen ∧ ueberDreiMonate 0 92 = .offen ∧ ueberDreiMonate 0 93 = .ja ∧
    ueberDreiMonate 3 0 = .nein ∧ ueberDreiMonate 2 36 = .offen ∧ ueberDreiMonate 2 37 = .ja ∧
    zuEntziehen tag0 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = some .offen ∧ zuEntziehen tag0 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ .nein = some .nein ∧
    zuEntziehen tag0 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .ja = some .ja ∧ zuEntziehen tag0 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ .ja = some .nein := by
  decide +kernel

theorem legitimation_dauer :
    bestaetigungGilt ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ none = some true ∧ bestaetigungGilt ⟨2026, 3, 2⟩ ⟨2026, 5, 3⟩ none = some false ∧
    bestaetigungGilt ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ none = some false ∧
    bestaetigungGilt ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 1⟩) = some false ∧
    bestaetigungGilt ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ (some ⟨2026, 4, 1⟩) = some true ∧
    gueltig ⟨2035, 3, 2⟩ ⟨2025, 3, 2⟩ ⟨false, false, false, false⟩ = some true ∧
    gueltig ⟨2035, 3, 3⟩ ⟨2025, 3, 2⟩ ⟨false, false, false, false⟩ = some false ∧
    gueltig ⟨2026, 3, 3⟩ ⟨2025, 3, 2⟩ ⟨true, false, false, false⟩ = some false ∧
    gueltig ⟨2026, 3, 3⟩ ⟨2025, 3, 2⟩ ⟨false, true, false, false⟩ = some false ∧
    gueltig ⟨2026, 3, 3⟩ ⟨2025, 3, 2⟩ ⟨false, false, true, false⟩ = some false ∧
    gueltig ⟨2026, 3, 3⟩ ⟨2025, 3, 2⟩ ⟨false, false, false, true⟩ = some false ∧
    neuerAntragMoeglich ⟨2034, 9, 2⟩ ⟨2025, 3, 2⟩ .ablaufStehtBevor = some true ∧
    neuerAntragMoeglich ⟨2034, 9, 1⟩ ⟨2025, 3, 2⟩ .ablaufStehtBevor = some false ∧
    neuerAntragMoeglich ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ (.verlustOderDiebstahl false) = some false ∧
    neuerAntragMoeglich ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ (.verlustOderDiebstahl true) = some true ∧
    loeschfristen ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some (⟨2026, 9, 2⟩, ⟨2038, 3, 2⟩) := by decide +kernel

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen54 :
    (aufsuchenDienstleistung ⟨2026, 10, 30⟩ beispielBesuch).isSome = true ∧
    (aufsuchenDienstleistung ⟨2026, 10, 29⟩ beispielBesuch).isSome = false ∧
    (entgegennahmeDienstleistung ⟨2026, 10, 30⟩ true true .ja).isSome = true ∧
    (entgegennahmeDienstleistung ⟨2026, 10, 29⟩ true true .ja).isSome = false ∧
    (aufsuchenWare ⟨2026, 10, 30⟩ .gift true true .nein).isSome = true ∧
    (aufsuchenWare ⟨2026, 10, 29⟩ .gift true true .nein).isSome = false ∧
    (veranstaltungVerboten ⟨2026, 10, 30⟩ beispielParty).isSome = true ∧
    (veranstaltungVerboten ⟨2026, 10, 29⟩ beispielParty).isSome = false ∧
    (anzeigepflichtig ⟨2026, 10, 30⟩ beispielParty).isSome = true ∧
    (anzeigepflichtig ⟨2026, 10, 29⟩ beispielParty).isSome = false ∧
    (behoerdenort ⟨2026, 10, 30⟩ beispielParty).isSome = true ∧
    (behoerdenort ⟨2026, 10, 29⟩ beispielParty).isSome = false ∧
    (inhaltVollstaendig ⟨2026, 10, 30⟩ beispielParty ⟨true, true, true, true, true⟩).isSome = true ∧
    (inhaltVollstaendig ⟨2026, 10, 29⟩ beispielParty ⟨true, true, true, true, true⟩).isSome = false ∧
    (zusendungVollstaendig ⟨2026, 10, 30⟩ beispielParty ⟨true, true, true, true, true⟩).isSome = true ∧
    (zusendungVollstaendig ⟨2026, 10, 29⟩ beispielParty ⟨true, true, true, true, true⟩).isSome = false ∧
    (mussUntersagen ⟨2026, 10, 30⟩ beispielParty .ja .ja).isSome = true ∧
    (mussUntersagen ⟨2026, 10, 29⟩ beispielParty .ja .ja).isSome = false ∧
    (darfDennochStattfinden ⟨2026, 10, 30⟩ beispielParty .ja none).isSome = true ∧
    (darfDennochStattfinden ⟨2026, 10, 29⟩ beispielParty .ja none).isSome = false ∧
    (sammelnDruckwerke ⟨2025, 1, 1⟩ true .strasse).isSome = true ∧
    (sammelnDruckwerke ⟨2024, 12, 31⟩ true .strasse).isSome = false ∧
    (p57bis59Anwendbar ⟨2002, 8, 1⟩ .ware).isSome = true ∧
    (p57bis59Anwendbar ⟨2002, 7, 31⟩ .ware).isSome = false ∧
    (entgegennahme ⟨1994, 3, 19⟩ .ware true .strasse).isSome = true ∧
    (entgegennahme ⟨1994, 3, 18⟩ .ware true .strasse).isSome = false ∧
    (bestellscheineDurchDritte ⟨1994, 3, 19⟩ true true).isSome = true ∧
    (bestellscheineDurchDritte ⟨1994, 3, 18⟩ true true).isSome = false ∧
    (anspruchAufLegitimation ⟨2025, 1, 1⟩ .gewerbetreibender true true true true).isSome = true ∧
    (anspruchAufLegitimation ⟨2024, 12, 31⟩ .gewerbetreibender true true true true).isSome = false ∧
    (zuVersagen ⟨2025, 1, 1⟩ true none).isSome = true ∧
    (zuVersagen ⟨2024, 12, 31⟩ true none).isSome = false ∧
    (zuEntziehen ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .ja).isSome = true ∧
    (zuEntziehen ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ .ja).isSome = false ∧
    (bestaetigungGilt ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ none).isSome = true ∧
    (bestaetigungGilt ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ none).isSome = false ∧
    (neuerAntragMoeglich ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .gueltigkeitVerloren).isSome = true ∧
    (neuerAntragMoeglich ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ .gueltigkeitVerloren).isSome = false ∧
    (gueltig ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨false, false, false, false⟩).isSome = true ∧
    (gueltig ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ ⟨false, false, false, false⟩).isSome = false ∧
    (loeschfristen ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩).isSome = true ∧
    (loeschfristen ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩).isSome = false ∧
    (anzeigeRechtzeitig beispielParty ⟨2025, 6, 2⟩ ⟨2025, 1, 1⟩).isSome = true ∧
    (anzeigeRechtzeitig beispielParty ⟨2025, 6, 2⟩ ⟨2024, 12, 31⟩).isSome = false ∧
    (ruecktritt54alt ⟨1994, 3, 19⟩ ⟨1994, 3, 19⟩ .ja true).isSome = true ∧
    (ruecktritt54alt ⟨1994, 3, 18⟩ ⟨1994, 3, 18⟩ .ja true).isSome = false := by decide +kernel

/-- Die Grenzen der alten und der neuen Anzeigefrist. -/
theorem anzeigefrist_grenzen :
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 3⟩ ⟨2026, 10, 22⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 12, 3⟩ ⟨2026, 10, 23⟩ = some .offen ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 11, 12⟩ ⟨2026, 10, 15⟩ = some .offen ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 11, 12⟩ ⟨2026, 10, 16⟩ = some .verspaetet ∧
    anzeigeRechtzeitig beispielParty ⟨2026, 11, 27⟩ ⟨2026, 10, 30⟩ = some .rechtzeitig ∧
    anzeigeRechtzeitig beispielParty ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = some .verspaetet := by decide +kernel

/-- Rücktritt nach altem Recht: eine Woche, am Karfreitag offen, ob er als freier Tag zählt. -/
theorem ruecktrittsfrist_grenzen :
    ruecktritt54alt ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ .ja true = some .ja ∧ ruecktritt54alt ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ .ja true = some .ja ∧
    ruecktritt54alt ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ .ja true = some .offen ∧ ruecktritt54alt ⟨1994, 3, 19⟩ ⟨1994, 3, 21⟩ .ja true = some .ja ∧
    ruecktritt54alt ⟨2026, 10, 28⟩ ⟨2026, 10, 30⟩ .ja true = some .offen := by
  decide +kernel

theorem neuantrag_und_vermietung :
    neuerAntragMoeglich ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ .gueltigkeitVerloren = some true ∧
    neuerAntragMoeglich ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ .eintragungWuerdeUnrichtig = some true ∧
    p57bis59Anwendbar tag0 .ware = some true ∧
    bestaetigungGilt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ none = some true ∧
    gueltig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨false, false, false, false⟩ = some true := by decide +kernel

end AustrianLawLean.GewO.Bestellungen54
