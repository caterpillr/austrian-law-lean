import AustrianLawLean.Pruefungen.Arbeitsvertrag
import AustrianLawLean.AVRAG.Konkurrenzklausel
import AustrianLawLean.AVRAG.Ausbildungskosten
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.Grundlagen.Datum


/-!
# Prüfung 11: Der Arbeitsvertrags-Check als Anwendung der Bibliothek

Die Prüfung 4 (`Pruefungen.Arbeitsvertrag`) prüft einen Arbeitsvertrag-Entwurf, dessen Eingaben der Aufrufer
schon aufbereitet hat (Fristen, Urlaubstage, Arbeitszeitmodell, Angaben des Dienstzettels), und die Module
`AVRAG.Konkurrenzklausel` und `AVRAG.Ausbildungskosten` prüfen je eine Klausel. Diese Prüfung nimmt den
**Vertrag, wie er vorliegt**: Tatsachen (Angestellter oder Arbeiter, Abschlusstag, Beginn, Wochenstunden,
Monatsentgelt in Cent, Teilzeit, Befristung) und die Klauseln mit ihren Zahlen und ihren Nummern im
Formular. Sie leitet daraus die Eingaben der Prüfung 4 und der Einzelmodule ab, rechnet nach der **Fassung
des Abschlusstags** (Konkurrenzklausel und Ausbildungskostenrückersatz gelten in der Fassung BGBl. I
Nr. 152/2015 nur für Vereinbarungen ab dem 29. Dezember 2015, das Pauschalentgelt nach § 2g AVRAG ab dem
1. Jänner 2016, der Dienstzettel nach § 2 Abs 2 bis 6 AVRAG ab dem 28. März 2024) und gibt eine Liste von
**Befunden** aus: je Befund der Mangel, die Klausel (mit ihrer Nummer), die Norm (mit RIS-Dokumentnummer der
Fassung des Abschlusstags), die OGH-Rechtssätze, die Rechtsfolge und die gesetzliche Frist (mit dem Ende der
Frist als Datum). Das Ergebnis ist als Text lesbar (`bericht`). Gebaut ist sie wie die Prüfung 10
(`Pruefungen.Mietvertragscheck`).

## Dokument (erfundenes Formular)

Die Nordlicht Handels GmbH (erfunden) stellt am 2. Februar 2026 eine Angestellte zum 1. März 2026 an. Das
Formular hat neun Klauseln mit Feld im Wert (`formularText`; die Nummern 1 bis 3, 5 bis 8, 10 und 11 folgen dem
ursprünglichen Formular mit vierzehn Klauseln, die harmlosen Klauseln 4, 9, 12, 13 und 14 haben kein Feld und stehen
nicht im Text) und den Dienstzettel; fünfzehn Befunde ergeben sich aus acht der neun Klauseln
und aus dem Dienstzettel (`beispiel_maengel`): eine Probezeit von drei Monaten, eine Kündigungsfrist der Arbeitgeberin von vier Wochen
(gesetzlich sechs) und der Angestellten von drei Monaten mit einer Vertragsstrafe bei ihrer Kündigung, eine
Konkurrenzklausel über zwei Jahre mit zwölf Nettomonatsentgelten Strafe, ein Ausbildungskostenrückersatz mit
60 Monaten Bindung ohne Aliquotierung, ein Entgelt als Gesamtsumme ohne ausgewiesenes Grundgehalt (alle
Überstunden abgegolten), 25 Werktage Urlaub mit Verfall und Ablöse, Arbeitszeit bis 13 Stunden täglich mit
25 Prozent Zuschlag, eine Verfallsfrist von zwei Monaten und ein Dienstzettel ohne Kündigungsverfahren und
Sozialversicherungsträger. Daneben stehen ein **Mustervertrag** (`musterVertrag`) ohne Befund und das Formular
mit dem Abschlusstag 28. Dezember 2015 (`beispielAlt`, alte Rechtslage).

## Was die Prüfung zeigt

* **Die Zuordnung ist total:** `norm` ist eine Funktion auf allen Mängeln (jeder hat genau eine Norm samt
  Dokumentnummer), die Nummer liegt im Bereich der NOR-Nummern der zitierten Gesetze (`norm_total`: nur dieser
  Bereich, nicht dass die Nummer im RIS die genannte Norm bezeichnet; das ist von Hand gegen das RIS
  geprüft), und die Befunde sind genau die Mängel (`befunde_mangel`, `Mangel.alle_vollstaendig`,
  `mem_maengel`).
* **Abwärtsverträglichkeit zur Prüfung 4:** Die Prüfung 4 findet bei dem abgeleiteten Entwurf genau dann keine
  Klausel mit Rechtsfolge, wenn diese Prüfung in den Gruppen Kündigung, Kette, Urlaub und Arbeitszeit keinen
  Mangel findet (`abwaerts_p4_klauseln`); ein Vertrag ohne Mangel besteht also die Klauselstufe der Prüfung 4
  (`abwaerts_p4_zulaessig`; der Dienstzettel der Prüfung 4 ist nur bei Verträgen ab dem 28. 3. 2024 Teil der
  Gesamtprüfung), und bei Verträgen ab dem 28. 3. 2024 meldet diese Prüfung den Dienstzettel genau
  dann als unvollständig, wenn es die Prüfung 4 tut (`abwaerts_p4_dienstzettel`).
* **Abwärtsverträglichkeit zu den Einzelmodulen:** Für Vereinbarungen ab dem 29. 12. 2015 ist die
  Konkurrenzprüfung die des Moduls `AVRAG.Konkurrenzklausel` (`abwaerts_konkurrenz_ergebnis`,
  `abwaerts_konkurrenz`), und die Ausbildungsvereinbarung hat genau dann keinen Grund der Unwirksamkeit, wenn
  `Ausbildungskosten.rueckersatz` bei einer Kündigung des Arbeitnehmers nach null Monaten einen Betrag ergibt
  (`abwaerts_ausbildung`). Davor rechnet das Modell mit
  siebzehn statt zwanzig Höchstbeitragsgrundlagen und mit fünf statt vier Jahren Bindung.
* **Monotonie:** Wer eine Klausel durch die in `ersetze` festgelegte Ersatzklausel ersetzt, bekommt nie einen
  Mangel dazu (`ersetze_monoton`, bewiesen gruppenweise für jede Klauselart, nicht durch Durchrechnen). Die
  Aussage betrifft die Menge der Mängel, nicht Zahlen im Bericht.
* **Stichtage:** Eine Konkurrenzklausel mit einem Entgelt zwischen dem Siebzehn- und dem Zwanzigfachen der
  Höchstbeitragsgrundlage ist wegen der Entgeltgrenze mangelhaft genau dann, wenn der Vertrag am oder nach dem
  29. 12. 2015 abgeschlossen wurde (`stichtag_konkurrenz_entgelt`); eine aliquote Bindung von 49 bis 60
  Monaten ist am 28. 12. 2015 zulässig und am 29. 12. 2015 nicht mehr (`stichtag_ausbildung_bindung`); die
  Gesamtsumme ohne Grundgehalt ist mangelhaft genau ab dem 1. 1. 2016 (`stichtag_allin`).
* **Beispiele:** Mustervertrag ohne Befund, auch für Arbeiter (`muster_ohne_befund`); der Beispielvertrag
  hat genau fünfzehn Mängel (`beispiel_maengel`); beim Abschluss vor dem 29. 12. 2015 zwölf
  (`beispiel_alt_maengel`); Dokumentnummern nach Fassung (`beispiel_dokumentnummern`); Fristenden
  (`beispiel_fristen`).

## Verwendete Normen (RIS, selbst gelesen, geltende Fassung am 6. Dezember 2026, CC BY 4.0)

* **§ 19 Abs 2 AngG** (`NOR12092388`): „Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer eines
  Monats vereinbart und während dieser Zeit von jedem Vertragsteil jederzeit gelöst werden.“ Für Arbeiter
  **§ 1158 Abs 2 ABGB** (`NOR40198683`, vor 2016 `NOR12018891`): „Ein auf Probe oder nur für die Zeit eines
  vorübergehenden Bedarfes vereinbartes Dienstverhältnis kann während des ersten Monates von beiden Teilen
  jederzeit gelöst werden.“
* **§ 20 Abs 3 und 4 AngG** (`NOR40198599`, vor 2018 `NOR12092389`): „Die Kündigungsfrist kann durch
  Vereinbarung nicht unter die im Absatz 2 bestimmte Dauer herabgesetzt werden; jedoch kann vereinbart
  werden, daß die Kündigungsfrist am Fünfzehnten oder am Letzten eines Kalendermonats endigt.“ Und: „Diese
  Kündigungsfrist kann durch Vereinbarung bis zu einem halben Jahr ausgedehnt werden; doch darf die vom
  Dienstgeber einzuhaltende Frist nicht kürzer sein als die mit dem Angestellten vereinbarte
  Kündigungsfrist.“ Für Arbeiter **§ 1159 ABGB** in der Fassung ab 1. Jänner 2026 (`NOR40273789`; davor
  `NOR40273790` für 1. 7. bis 31. 12. 2025, `NOR40198684` für 1. 10. 2021 bis 30. 6. 2025, bis 30. 9. 2021
  `NOR12018892`): „Die Kündigungsfrist kann durch Vereinbarung nicht unter die im
  Absatz 2 bestimmte Dauer herabgesetzt werden; jedoch kann vereinbart werden, dass die Kündigungsfrist am
  Fünfzehnten oder am Letzten des Kalendermonats endigt.“
* **§ 36 AngG** (`NOR40177169`, Fassung ab 29. 12. 2015; vorher `NOR40075899`): „Eine Vereinbarung, durch die
  der Angestellte für die Zeit nach der Beendigung des Dienstverhältnisses in seiner Erwerbstätigkeit
  beschränkt wird (Konkurrenzklausel), ist nur insoweit wirksam, als:“ der Angestellte nicht minderjährig
  ist, die Beschränkung sich auf den Geschäftszweig bezieht und „den Zeitraum eines Jahres nicht übersteigt“
  und keine unbillige Erschwerung des Fortkommens enthält (Abs 1 Z 1 bis 3). Abs 2 (neu): „Eine Vereinbarung
  nach Abs. 1 ist unwirksam, wenn sie im Rahmen eines Dienstverhältnisses getroffen wird, bei dem das für den
  letzten Monat des Dienstverhältnisses gebührende Entgelt das Zwanzigfache der Höchstbeitragsgrundlage nach
  § 45 ASVG nicht übersteigt.“ Alt: „das Siebzehnfache der Höchstbeitragsgrundlage nach § 45 ASVG nicht
  übersteigt“ (`NOR40075899`). Arbeiter: **§ 2c AVRAG** (`NOR40177160`, vorher `NOR40075982`), wortgleich.
* **§ 37 Abs 3 AngG** (`NOR40177170`; Arbeiter § 2c Abs 5 AVRAG, `NOR40177160`): „Eine für den Fall des
  Zuwiderhandelns gegen die Konkurrenzklausel vereinbarte Konventionalstrafe ist nur insoweit wirksam, als
  diese das Sechsfache des für den letzten Monat des Dienstverhältnisses gebührenden Nettomonatsentgelts nicht
  übersteigt.“ Das Mäßigungsrecht: **§ 2e AVRAG** (`NOR40177163`): „Konventionalstrafen unterliegen dem
  richterlichen Mäßigungsrecht.“ (§ 38 AngG, `NOR12092407`, gleich).
* **§ 2d Abs 3 AVRAG** (`NOR40177161`, vorher `NOR40075983`): Eine Verpflichtung zur Rückerstattung besteht
  insbesondere dann nicht, wenn „das Arbeitsverhältnis nach mehr als vier Jahren, in besonderen Fällen nach
  mehr als acht Jahren nach dem Ende der Ausbildung nach Abs. 1 oder vorher durch Fristablauf (Befristung)
  geendet hat“ oder „die Höhe der Rückerstattungsverpflichtung nicht aliquot, berechnet für jedes
  zurückgelegte Monat vom Zeitpunkt der Beendigung der Ausbildung bis zum Ende der zulässigen Bindungsdauer,
  vereinbart wird“. Nach der Fassung vor dem 29. 12. 2015 waren es fünf (acht) Jahre.
* **§ 2g AVRAG** (`NOR40177165`, für ab dem 1. 1. 2016 neu abgeschlossene Pauschalentgeltvereinbarungen):
  „hat dieser/diese Arbeitnehmer/in zwingend Anspruch auf den Grundgehalt oder -lohn einschließlich der
  branchen- und ortsüblichen Überzahlungen“, wenn die Gesamtsumme das Grundgehalt nicht betragsmäßig anführt.
* **§ 2 Abs 2 AVRAG** in der Fassung ab 28. 3. 2024 (`NOR40260833`, vorher `NOR40142985`): Der Dienstzettel
  hat zu enthalten (Z 5) „Dauer der Kündigungsfrist, Kündigungstermin, Hinweis auf das einzuhaltende
  Kündigungsverfahren“ und (Z 13) „Name und Anschrift des Trägers der Sozialversicherung und der Betrieblichen
  Vorsorgekasse (BV-Kasse) des Arbeitnehmers“; der Prüfer prüft die Angaben der Prüfung 4.
* **§ 2 Abs 1 UrlG** (`NOR40144614`): „Das Urlaubsausmaß beträgt bei einer Dienstzeit von weniger als 25 Jahren
  30 Werktage und erhöht sich nach Vollendung des 25. Jahres auf 36 Werktage.“ **§ 4 Abs 5 UrlG**
  (`NOR40137145`): „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in
  dem er entstanden ist.“ **§ 7 UrlG** (`NOR12097976`): „Vereinbarungen zwischen Arbeitgeber und
  Arbeitnehmer, die für den Nichtverbrauch des Urlaubes Geld oder sonstige vermögenswerte Leistungen des
  Arbeitgebers vorsehen, sind rechtsunwirksam.“
* **§ 3 Abs 1 AZG** (`NOR12095918`): „Die tägliche Normalarbeitszeit darf acht Stunden, die wöchentliche
  Normalarbeitszeit vierzig Stunden nicht überschreiten, soweit im folgenden nicht anderes bestimmt wird.“
  **§ 9 Abs 1 AZG** (`NOR40206201` ab 1. 9. 2018, davor `NOR40196088` ab 1. 1. 2018, `NOR40188868` ab 1. 1. 2017,
  `NOR40090338`; bis zum 31. 8. 2018 galten zehn Stunden täglich und 50 Stunden wöchentlich, siehe
  `Hinweis.arbeitszeitHoechstgrenzeAlt`) und Abs 4 (48 Stunden im Durchschnitt von 17 Wochen): „Die Tagesarbeitszeit darf zwölf Stunden und die
  Wochenarbeitszeit 60 Stunden nicht überschreiten, sofern die Abs. 2 bis 4 nicht anderes bestimmen.“
  **§ 10 Abs 1 AZG** (`NOR40206202` ab 1. 9. 2018, vorher `NOR12113699`): „Für Überstunden gebührt 1. ein Zuschlag von 50%
  oder 2. eine Abgeltung durch Zeitausgleich.“ Weiter § 11 Abs 1 (`NOR40196082` ab 1. 8. 2017, vorher `NOR40166321`) und § 12
  Abs 1 und 3 AZG (`NOR40206203` ab 1. 9. 2018, `NOR40177198` ab 1. 1. 2016, vorher `NOR12113701`).
* **§ 19 Abs 1 AVRAG** (`NOR40279649`, Inkrafttreten): Z 32 (für § 2c, § 2d und die §§ 36, 37 AngG), Z 34 (§ 2g) und
  Z 57 (§ 2 Abs 2 bis 6) sind die Stichtage 29. 12. 2015, 1. 1. 2016 und 28. 3. 2024 des Moduls
  (`stichtag2015`, `stichtag2016`, `stichtag2024`); der Wortlaut steht an den Stichtagen. Z 32 und Z 34 sagen
  „nach dem Inkrafttreten neu abgeschlossene“ (Z 57: „ab diesem Zeitpunkt“): Dass ein Abschluss am Tag des
  Inkrafttretens selbst (29. 12. 2015, 1. 1. 2016) schon zählt, ist die Lesart des Prüfers; eine Entscheidung
  dazu wurde nicht gelesen.
* **§ 1486 Z 5 ABGB** (`NOR40108842`): In drei Jahren sind verjährt die Forderungen „der Dienstnehmer wegen
  des Entgelts und des Auslagenersatzes aus den Dienstverträgen von Hilfsarbeitern, Taglöhnern, Dienstboten und
  allen Privatbediensteten“. Danach rechnet der Bericht das Fristende der Entgeltforderung; **§ 879 Abs 1
  ABGB** (`NOR12018602`) trägt die Verfallsklausel (Sittenwidrigkeit, OGH RS0016688).
* Die gesetzliche Höchstbeitragsgrundlage je Kalendertag (§ 108 Abs 3 ASVG, Modul `ASVG.Beitragsgrundlage`)
  nimmt der Prüfer aus den Kundmachungen (je Art 1 § 1 Z 2): 2015 155,00 Euro (BGBl. II Nr. 288/2014), 2016
  162,00 Euro (BGBl. II Nr. 417/2015), 2026 231,00 Euro (BGBl. II Nr. 263/2025), 2027
  247,00 Euro (BGBl. II Nr. 386/2026); für andere Abschlussjahre wurde
  keine gelesen und die Entgeltgrenze ist dann nicht prüfbar (`Hinweis.entgeltgrenzeUnbekannt`). Der Betrag 2027
  folgt auch aus der Formel des § 108 Abs 3 ASVG (`ASVG.Beitragsgrundlage.hbg2027Euro`). Welches Jahr
  maßgeblich ist, sagt das Gesetz nicht (es spricht vom Entgelt des letzten Monats des Arbeitsverhältnisses); der
  Prüfer nimmt das Jahr des Abschlusses (Annahme, `Hinweis.entgeltLetzterMonat`).
  **Stand der Fundstellen zu Issue #114 (9. 12. 2026, im RIS und auf parlament.gv.at gelesen, keine bindende
  Entscheidung der Streitfrage):** Eine Entscheidung des OGH, bei der Abschluss und Ende in verschiedenen Jahren
  liegen und die ausdrücklich ein Jahr als maßgeblich nennt, wurde nicht gefunden. Die gelesenen Entscheidungen
  rechnen mit dem Jahr des letzten Monats: OGH 9 ObA 154/09a, 11. 5. 2010 (ECLI:AT:OGH0002:2010:009OBA00154,
  `JJT_20100511_OGH0002_009OBA00154_09A0000_000`): Das Entgelt liege „deutlich unter dem für November 2007, dem
  letzten Beschäftigungsmonat des Beklagten bei der Klägerin, geltenden Siebzehnfachen der Höchstbeitragsgrundlage
  nach den §§ 45, 108 ASVG iVm Art I § 1 Z 2 der Kundmachung BGBl II 2006/532“ (die Beschäftigung begann im
  August 2007, Abschluss und Ende liegen im selben Jahr). OGH 9 ObA 159/11i, 29. 5. 2012
  (`JJT_20120529_OGH0002_009OBA00159_11I0000_000`): Vertrag vom 8. 9. 2009, die Grenze nennt der OGH „im Jahr
  2010: 2.329 EUR [… Kundmachung BGBl II 2009/450]“ (das Ende des Arbeitsverhältnisses nennt der Text nicht).
  Ausdrücklich auf die Beendigung stellt nur ein Berufungsgericht ab: OLG Wien 8 Ra 15/09y, 15. 5. 2009
  (ECLI:AT:OLG0009:2009:0080RA00015; Dienstvertrag vom 18. 1. 2007, Auflösung im Frühjahr 2008): Das Erstgericht
  habe „den im Jahre 2008 – und damit bei der Beendigung des Dienstverhältnisses - geltenden Grenzbetrag […] mit
  einem Betrag von EUR 2.227,-- ermittelt“ (131 Euro mal 17, BGBl II 2007/359), „zutreffend und von den Parteien
  nicht bestritten“. Mit dem Jahr der Beendigung rechnet, ohne es zu begründen, auch OLG Graz 6 Ra 55/24s,
  16. 1. 2025 (ECLI:AT:OLG0639:2025:0060RA00055; Arbeitsvertrag vom 1. 1. 2019, Ende 31. 8. 2023): „für das
  Kalenderjahr 2023 ein Grenzwert von EUR 3.900,00“. Beide sind
  Entscheidungen der zweiten Instanz und binden nicht. Die Materialien sagen zum Jahr nichts: ErläutRV 903 d. B.
  XXV. GP (ARÄG 2015, BGBl. I Nr. 152/2015), Besonderer Teil zu Z 4 (§ 2c AVRAG), S. 2 von 8: „Bei der Ermittlung
  der Entgeltgrenze ist weiterhin von dem ‚für den letzten Monat des Arbeitsverhältnisses gebührenden Entgelts‘
  auszugehen“; die Grenze betrage „damit für das Jahr 2016 € 3.240“ (20 mal 162 Euro;
  eine Aussage zum Stichtag der Höchstbeitragsgrundlage ist das nicht). Der Ausschussbericht 1215 d. B. XXII. GP
  (2005, Einführung der Entgeltgrenze) nennt keine Höchstbeitragsgrundlage eines Jahres. Das Modell bleibt
  deshalb bei der Annahme (Abschlussjahr), obwohl die gelesenen Entscheidungen eher für das Jahr der Beendigung
  sprechen (eigene Würdigung); danach würde ein Abschluss 2025 mit Ende 2027 mit der Höchstbeitragsgrundlage 2027 geprüft.

## Rechtsprechung (OGH-Rechtssätze, im RIS gelesen)

* **RS0028444** (9ObA161/91 u. a.): ‚Das nur für kurze Dauer von höchstens einem Monat zulässige
  Probearbeitsverhältnis soll dem Arbeitgeber die Möglichkeit geben, sich davon zu überzeugen, ob der
  Arbeitnehmer sich für die zugedachte Stellung eignet‘.
* **RS0028854** (4Ob105/85 u. a.): ‚dem Angestellten die Lösbarkeit des Dienstverhältnisses jedenfalls nicht
  schwerer gemacht werden darf als dem Dienstgeber‘. **RS0028265** (9ObA142/92 u. a.): Das Kündigungsrecht
  darf auch nicht durch andere Abreden erschwert werden, ‚wie zB den Verfall von Kautionen, die Vereinbarung
  von Vertragsstrafen‘.
* **RS0028327** (9ObA118/88 u. a.): ‚Kettenarbeitsverträge sind nur dann rechtmäßig, wenn die Aneinanderreihung
  einzelner auf bestimmte Zeit abgeschlossener Arbeitsverträge im Einzelfall durch besondere soziale oder
  wirtschaftliche Gründe gerechtfertigt ist.‘
* **RS0029953** (4Ob138/82 u. a.): ‚Die Konkurrenzklausel ist hinsichtlich des den Zeitraum von einem Jahr
  übersteigenden Zeitraumes teilnichtig‘; die Konventionalstrafe ist mit dem zulässigen Höchstausmaß in
  Einklang zu bringen.
* **RS0127499** (9ObA125/11i u. a.): Die schriftliche Vereinbarung über den Rückersatz von Ausbildungskosten
  muss ‚noch vor einer bestimmten Ausbildung‘ geschlossen werden und die konkrete Höhe nennen. **RS0125435**
  (9ObA53/09y u. a.): Ausbildungskosten sind nach der Verwertbarkeit auf dem Arbeitsmarkt zu beurteilen.
  **RS0133779** (9ObA66/21b): Die Vereinbarung eines Minderjährigen hängt von der Zustimmung des gesetzlichen
  Vertreters ab, nicht von einer gerichtlichen Genehmigung. **RS0124682** (9ObA126/08g u. a.): Eine
  Vereinbarung, die die Höhe nicht aliquot ausweist, ‚ist nichtig und zur Gänze unwirksam‘.
* **RS0077517** (4Ob28/84): Der Verfall des Urlaubs zum 30. April des Folgejahres ‚steht mit der
  unabdingbaren Bestimmung des § 4 Abs 5 UrlG über die Verjährung des Urlaubsanspruches in Widerspruch und ist
  daher rechtsunwirksam (§ 12 UrlG)‘. **RS0134421** (8ObA23/23z): ‚Der unionsrechtlich gesicherte
  Urlaubsanspruch kann nicht verjähren, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber
  dem Arbeitnehmer nicht nachgekommen ist.‘
* **RS0016688** (4Ob17/68 u. a.): ‚Verfallsklauseln sind nur dann sittenwidrig, wenn sie die Geltendmachung von
  Ansprüchen ohne sachlichen Grund übermäßig erschweren‘.
* **RS0027889** (9ObA126/87 u. a.): Der Dienstzettel ist eine bloße Wissenserklärung; fehlen Angaben, bleibt
  der Arbeitsvertrag wirksam und es besteht ein Anspruch auf Ausstellung (siehe `Pruefungen.Arbeitsvertrag`).

## Spannungen

* **Konkurrenzklausel über ein Jahr: Reduktion oder Nichtigkeit?** § 36 Abs 1 AngG sagt „ist nur insoweit
  wirksam, als“; für das Jahr ist die Folge danach die Reduktion, und RS0029953 bestätigt die Teilnichtigkeit
  (und passt die Strafe an). Abs 2 sagt dagegen für die Entgeltgrenze „ist unwirksam“, und bei der Minderjährigkeit
  (Abs 1 Z 1) gibt es nichts zu reduzieren. Der Prüfer trennt danach: `nurBisHoechstmass` bei der Dauer,
  `vereinbarungUnwirksam` bei den anderen Gründen. Dass auch die Strafe bei Dauer über einem Jahr zu hoch
  gezählt wird, ist eine eigene Prüfung (Sechsfaches, `strafeZuHoch`), kein Teil der Reduktion; eine
  Entscheidung zum Zusammentreffen beider Obergrenzen wurde nicht gelesen.
* **Ausbildungsvereinbarung ohne Aliquotierung: Wortlaut und Rechtssatz.** § 2d Abs 3 AVRAG sagt, eine Pflicht
  zur Rückerstattung „besteht insbesondere dann nicht“, wenn die Höhe nicht aliquot vereinbart wird; RS0124682
  macht daraus die Nichtigkeit der Vereinbarung „zur Gänze“. Der Prüfer folgt dem Rechtssatz
  (`vereinbarungUnwirksam`). Dass auch eine zu lange Bindung (über vier Jahre) als „nicht aliquot“ gezählt
  wird, ist eine Lesart des Moduls `AVRAG.Ausbildungskosten`: Z 2 spricht vom Ende des Arbeitsverhältnisses
  nach mehr als vier Jahren, Z 3 vom „Ende der zulässigen Bindungsdauer“; eine Entscheidung, die eine längere
  vereinbarte Bindung behandelt, wurde nicht gelesen.
* **Verfallsfrist: ein Rechtssatz, keine Zahl.** § 1486 Z 5 ABGB nennt die Verjährung von drei Jahren; für
  Verfallsfristen gibt es im RIS-Gesetzestext keine Mindestdauer, RS0016688 verlangt nur, dass sie die
  Geltendmachung nicht ‚ohne sachlichen Grund übermäßig‘ erschweren. Die Schwelle von drei Monaten im Prüfer
  (`Wertungen.verfallSchwelleMonate`) ist eine Vorgabe des Prüfers, keine Zahl des Gesetzes, und der sachliche
  Grund ist ein Parameter (`Wertungen.verfallSachlich`). Sie stützt sich auf Beisätze zu RS0016688: Eine
  Kürzung der Frist unter drei Monate „erweckt aber Bedenken“ (4Ob110/84, 9ObA166/00b), Ausschlussfristen von
  drei oder vier Monaten gelten als nicht übermäßig erschwerend (1Ob606/94, 9ObA63/05p, 8ObS14/06a); „Bedenken“
  ist weniger als ein entschiedener Verstoß, der Mangel also eine Lesart. Als Rechtsfolge ist `vereinbarungUnwirksam`
  ebenfalls eine Lesart (Sittenwidrigkeit, § 879 ABGB). Näher am Modell ist OGH 2 Ob 50/05z (RS0016688, T31 und
  T32): ‚Je kürzer die Verfallsfrist sein soll, desto triftiger muss der Rechtfertigungsgrund sein‘; das Drängen
  der Konzernmutter auf einen frühen Abschluss des Geschäftsjahres ‚reicht als Rechtfertigungsgrund für eine
  zweimonatige Verfallsfrist […] nicht aus‘ (dort bei der Abrechnung von Gutscheinen, kein Entgelt). Dagegen hatte
  der OGH ‚[k]eine Bedenken gegen die nur 2-monatige Verfallsfrist‘ eines Kollektivvertrags für
  Überstundenzuschläge (T16); Kollektivverträge prüft das Modell nicht.
* **Kette von Befristungen: Wortlaut und Rechtsfolge.** § 19 Abs 1 AngG und § 1158 Abs 1 ABGB sagen nur, dass das
  Dienstverhältnis mit Ablauf der Zeit endet; Zulässigkeit und Rechtsfolge der Kette stammen aus der
  Rechtsprechung (RS0028327; Beisatz 8ObA116/04y: ohne sachlichen Grund ist von einem unbefristeten
  Arbeitsverhältnis auszugehen).
* **Urlaubsverjährung: Wortlaut und Unionsrecht.** § 4 Abs 5 UrlG lässt den Anspruch nach zwei Jahren
  verjähren; RS0134421 sagt für den unionsrechtlich gesicherten Urlaub, er verjähre nicht ohne Hinweis des
  Arbeitgebers. Das Fristende im Bericht (zwei Jahre nach Ende des ersten Urlaubsjahres) ist deshalb die
  Frist des Wortlauts; der Bericht nennt den Vorbehalt.
* **Kündigungserschwerung: Wortlaut und Rechtssatz.** § 20 Abs 4 AngG verlangt nur, dass die Frist des
  Dienstgebers nicht kürzer ist als die des Angestellten; Vertragsstrafe und Kautionsverfall bei Kündigung des
  Angestellten stehen nicht im Wortlaut, sie folgen aus RS0028265 (Gebot, die Kündigungsfreiheit nicht
  stärker zu beschränken als beim Arbeitgeber). Der Prüfer meldet sie als Mangel der Kündigungsklausel.
* **Probezeit über einem Monat: Rechtsfolge ohne Entscheidung.** § 19 Abs 2 AngG erlaubt die Probezeit „nur
  für die Höchstdauer eines Monats“; was mit einer längeren Vereinbarung geschieht (Probezeit ein Monat, übrige
  Zeit gewöhnliches Arbeitsverhältnis mit Kündigungsfrist, oder Vereinbarung ganz unwirksam), sagt der Text
  nicht. Der Prüfer liest `nurBisHoechstmass`; eine Entscheidung dazu wurde nicht gelesen. Für Arbeiter nennt
  § 1158 Abs 2 ABGB keine Höchstdauer (nur „während des ersten Monates“), der Bericht weist darauf hin
  (`Hinweis.probezeitArbeiter`).

## Nicht modelliert

* Kollektivverträge und Betriebsvereinbarungen: Sie stehen nicht im RIS und können Kündigung, Arbeitszeit,
  Verfallsfristen und anderes abweichend regeln; der Bericht weist darauf hin (`Hinweis.kollektivvertrag`).
  Arbeitskräfteüberlassung, Lehrlinge, freie Dienstnehmer und Sonderrecht (Hausbesorger, Landarbeiter) sind
  nicht geprüft.
* Die gesetzliche Kündigungsfrist wächst mit den Dienstjahren; geprüft wird beim Beginn (null Dienstjahre).
  Ob eine Gesamtsumme (All-in) die tatsächlichen Überstunden deckt, ist nicht geprüft
  (`Hinweis.allInDeckungNichtGeprueft`); ebenso Teilzeit (Mehrarbeit, Zuschläge) und die Entgeltgrenze bei
  Abschlussjahren ohne gelesene Höchstbeitragsgrundlage.
* Die Dokumentnummern wechseln an den Tagen, an denen das RIS eine neue Fassung der zitierten Stelle führt
  (zwischen dem 28. 12. 2015 und heute für jede Stelle ermittelt); davor gilt die Fassung vom 28. 12. 2015
  (`Hinweis.fassungVor2015`). Die Prüfung der Arbeitszeit nimmt die Grenzen von heute auch für ältere Verträge
  (`Hinweis.arbeitszeitHoechstgrenzeAlt`).
* Die Wertungen (unbillige Erschwerung, Gründe der Befristung, Verfallsfrist) und die Zuordnung zum Geschäftszweig
  (`Konkurrenz.imGeschaeftszweig`, seit AP 209c Gruppe 8 eine Tatsache ohne Voreinstellung) sind Parameter
  des Prüfers (`Wertungen`), nicht Ergebnis der Prüfung. Die Rechtssätze sind eine Auswahl, keine
  vollständige Übersicht; wo keiner gelesen wurde, steht „keiner gelesen“.
* Das Entgelt für die Entgeltgrenze und die Strafe ist das des Vertrags (nicht das des letzten Monats); die
  Fristenden sind gerechnet für das Entgelt des ersten Monats und den Urlaub des ersten Arbeitsjahres, ohne Hemmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 11: strukturierter Arbeitsvertrag (Angestellter oder Arbeiter, Abschlusstag, Klauseln mit Zahlen) mit Befunden samt Norm in der Fassung des Abschlusstags, OGH-Rechtssatz, Rechtsfolge und Frist; §§ 19, 20, 36, 37 AngG, §§ 1158, 1159, 1486 ABGB, §§ 2, 2c, 2d, 2g, 19 AVRAG, §§ 2, 4, 7 UrlG, §§ 3, 9 bis 12 AZG, OGH RS0028444, RS0028854, RS0028265, RS0028327, RS0029953, RS0124682, RS0077517, RS0134421, RS0016688, RS0027889 u. a. | `abwaerts_p4_klauseln`, `abwaerts_p4_zulaessig`, `abwaerts_konkurrenz`, `abwaerts_ausbildung`, `ersetze_monoton`, `stichtag_konkurrenz_entgelt`, `stichtag_ausbildung_bindung`, `stichtag_allin`, `norm_total`, `beispiel_maengel`, `muster_ohne_befund`

namespace AustrianLawLean.Pruefungen.Arbeitsvertragscheck

open Grundlagen AngG.Arbeitsvertrag AVRAG

/-! ## Stichtage -/

/-- Der 29. Dezember 2015: Beginn der Geltung von § 2c, § 2d Abs 3 Z 2 und 3 AVRAG und §§ 36, 37 AngG in der
    Fassung BGBl. I Nr. 152/2015 für neu abgeschlossene Vereinbarungen (§ 19 Abs 1 Z 32 AVRAG: „treten mit dem der
    Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft und gelten für […] neu abgeschlossene Vereinbarungen“;
    kundgemacht am 28. 12. 2015). Der Abschluss am 29. 12. 2015 selbst zählt nach der Lesart des Prüfers dazu. -/
def stichtag2015 : Datum := ⟨2015, 12, 29⟩

/-- Der 1. Jänner 2016: § 2g AVRAG gilt für „neu abgeschlossene Pauschalentgeltvereinbarungen“ (§ 19 Abs 1 Z 34). -/
def stichtag2016 : Datum := ⟨2016, 1, 1⟩

/-- Der 28. März 2024: § 2 Abs 2 bis 6 AVRAG in der Fassung BGBl. I Nr. 11/2024 gilt für ab diesem Zeitpunkt
    abgeschlossene Arbeitsverträge (§ 19 Abs 1 Z 57; kundgemacht am 27. 3. 2024). -/
def stichtag2024 : Datum := ⟨2024, 3, 28⟩

/-- Wurde am oder nach dem 29. Dezember 2015 abgeschlossen? -/
def ab2015 (d : Datum) : Bool := Datum.le stichtag2015 d

/-- Wurde am oder nach dem 1. Jänner 2016 abgeschlossen? -/
def ab2016 (d : Datum) : Bool := Datum.le stichtag2016 d

/-- Wurde am oder nach dem 28. März 2024 abgeschlossen? -/
def ab2024 (d : Datum) : Bool := Datum.le stichtag2024 d

/-- Das Vielfache der täglichen Höchstbeitragsgrundlage, das die Entgeltgrenze der Konkurrenzklausel bestimmt:
    siebzehn vor dem 29. 12. 2015 (§ 2c Abs 2 AVRAG, § 36 Abs 2 AngG alt), danach zwanzig. -/
def entgeltFaktor (abschluss : Datum) : Nat := if ab2015 abschluss then 20 else 17

/-- Die tägliche Höchstbeitragsgrundlage nach § 108 Abs 3 ASVG in Cent für das Jahr, soweit sie in einer
    Kundmachung im RIS gelesen wurde: 2015 (BGBl. II Nr. 288/2014, Art 1 § 1 Z 2: 155,00 Euro), 2016
    (BGBl. II Nr. 417/2015: 162,00 Euro), 2026 (BGBl. II Nr. 263/2025: 231,00 Euro), 2027 (BGBl. II Nr. 386/2026: 247,00 Euro). Andere Jahre: `none`,
    der Betrag wird nicht hochgerechnet. -/
def hbgTagFuer : Nat → Option Nat
  | 2015 => some 15500
  | 2016 => some 16200
  | 2026 => some 23100
  | 2027 => some ASVG.Beitragsgrundlage.hbgTag2027
  | _ => none

theorem hbgTagFuer_2026 : hbgTagFuer 2026 = some ASVG.Beitragsgrundlage.hbgTag2026 := rfl

/-- 2027: das 20fache der Höchstbeitragsgrundlage sind 4 940 Euro (20 mal 247 Euro); 2028 ist nicht modelliert. -/
theorem hbgTagFuer_2027 : hbgTagFuer 2027 = some 24700 ∧ (hbgTagFuer 2027).map (20 * ·) = some 494000 ∧ hbgTagFuer 2028 = none := by decide

/-! ## Eingabe: der Vertrag, wie er vorliegt -/

/-- Art des Dienstverhältnisses (freie Dienstnehmer sind nicht Gegenstand der Prüfung). -/
inductive Art
  | angestellter
  | arbeiter
  deriving DecidableEq, Repr

/-- Die Art als Eingabe der Prüfung 4. -/
def Art.zuP4 : Art → DienstverhaeltnisArt
  | .angestellter => .angestellter
  | .arbeiter => .arbeiter

/-- Eine Konkurrenzklausel mit ihren Zahlen (§ 36 AngG, § 2c AVRAG). -/
structure Konkurrenz where
  /-- Dauer der Beschränkung in ganzen Monaten (Abs 1 Z 2). -/
  dauerMonate : Nat
  /-- Die Beschränkung bleibt im Geschäftszweig des Arbeitgebers (Abs 1 Z 2). Tatsache (Zuordnung zur Branche des
      Arbeitgebers; Mischbetriebe sind ein Folgekandidat für eine Wertung), seit AP 209c Gruppe 8 **Pflichtfeld** ohne stille
      Voreinstellung `true` (früher `Bool := true`: ohne Angabe galt die Beschränkung als im Geschäftszweig). Die Beispiele
      dieses Moduls nehmen ausdrücklich `true` an (Annahme: gleiche Branche). -/
  imGeschaeftszweig : Bool
  /-- Die Beschränkung erschwert das Fortkommen unbillig (Abs 1 Z 3; Wertung: ja, nein oder offen, Voreinstellung
      `offen`). -/
  unbilligeErschwerung : Grundlagen.Wertung.Wertung := .offen
  /-- Konventionalstrafe für den Verstoß in Cent, falls vereinbart (Abs 5). -/
  strafeCent : Option Nat := none
  deriving DecidableEq, Repr

/-- **Wertungen des Prüfers:** Hier endet, was Gesetz und Rechtssatz in Zahlen sagen. Ob eine Verfallsfrist
    ohne sachlichen Grund die Geltendmachung übermäßig erschwert (OGH RS0016688), entscheidet am Ende das
    Gericht; die Schwelle von drei Monaten ist eine Vorgabe des Prüfers, keine Zahl des Gesetzes. -/
structure Wertungen where
  /-- OGH RS0028327: Es liegen besondere soziale oder wirtschaftliche Gründe für die Kette von Befristungen vor. -/
  kettenGruende : Bool := false
  /-- Verfallsfristen für Entgelt unter dieser Zahl von Monaten gelten dem Prüfer als übermäßig erschwerend. -/
  verfallSchwelleMonate : Nat := 3
  /-- Für die Verfallsfrist gibt es einen sachlichen Grund (OGH RS0016688). -/
  verfallSachlich : Bool := false
  deriving DecidableEq, Repr

/-- Die Klauselarten des Formulars (für Zuordnung, Bericht und Ersatz). -/
inductive Klauselart
  | probezeit | kuendigung | befristung | konkurrenz | ausbildung | entgelt | urlaub | arbeitszeit
  | verfall | dienstzettel
  deriving DecidableEq, Repr

/-- Ein Arbeitsvertrag in strukturierter Form: Tatsachen (Art, Abschluss, Beginn, Wochenstunden, Entgelt,
    Befristung) und die Klauseln mit ihren Zahlen. -/
structure Vertrag where
  /-- Tag des Vertragsabschlusses (Stichtage: § 19 Abs 1 AVRAG; Fassung der Normen). -/
  abschluss : Datum
  /-- Beginn des Arbeitsverhältnisses. -/
  beginn : Datum
  art : Art
  /-- Der Arbeitnehmer war beim Abschluss minderjährig (§ 36 Abs 1 Z 1 AngG, § 2d Abs 3 Z 1 AVRAG). -/
  minderjaehrig : Bool := false
  /-- Vereinbarte Wochenstunden (Teilzeit unter vierzig). -/
  wochenstunden : Nat := 40
  /-- Monatsentgelt ohne Sonderzahlungen in Cent (brutto). -/
  entgeltCent : Nat
  /-- Nettomonatsentgelt ohne Sonderzahlungen in Cent (für § 2c Abs 5, § 37 Abs 3 AngG). -/
  nettoCent : Nat
  /-- Betragsmäßig angeführtes Grundgehalt oder -lohn in Cent (§ 2 Abs 2 Z 9 AVRAG), falls im Vertrag ausgewiesen. -/
  grundgehaltCent : Option Nat := none
  /-- Das Entgelt ist als Gesamtsumme vereinbart, die Grundgehalt und andere Entgeltbestandteile
      (etwa Überstunden) einschließt (§ 2g AVRAG). -/
  allIn : Bool := false
  /-- Ende der Befristung, falls befristet. -/
  befristetBis : Option Datum := none
  /-- Zahl der unmittelbar aneinandergereihten befristeten Verträge (null: unbefristet). -/
  anzahlBefristungen : Nat := 0
  /-- Vereinbarte Probezeit in ganzen Monaten (§ 19 Abs 2 AngG, § 1158 Abs 2 ABGB). -/
  probezeitMonate : Option Nat := none
  /-- Vereinbarte Kündigungsfrist des Arbeitgebers, des Arbeitnehmers und der Termin des Arbeitgebers. -/
  agFrist : FristDauer
  anFrist : FristDauer
  agTermin : Kuendigungstermin
  /-- Vertragsstrafe oder Kautionsverfall bei Kündigung durch den Arbeitnehmer (OGH RS0028265). -/
  erschwerungAnKuendigung : Bool := false
  konkurrenz : Option Konkurrenz := none
  ausbildung : Option Ausbildungskosten.Vereinbarung := none
  /-- Vereinbartes Urlaubsausmaß in Werktagen im ersten Dienstjahr (§ 2 Abs 1 UrlG). -/
  urlaubWerktage : Nat := 30
  /-- Klausel über Verfall von Urlaub vor Ablauf der Verjährung (§ 4 Abs 5 UrlG, OGH RS0077517). -/
  urlaubVerfall : Bool := false
  /-- Klausel, die für den Nichtverbrauch des Urlaubs Geld oder Vermögenswerte vorsieht (§ 7 UrlG). -/
  urlaubAbloese : Bool := false
  arbeitszeit : ArbeitszeitModell
  /-- Verfallsfrist für Entgeltansprüche in Monaten, falls vereinbart. -/
  verfallMonate : Option Nat := none
  /-- Welche Angaben des Dienstzettels (§ 2 AVRAG) der Vertrag enthält. Befristung, Probezeit und Grundgehalt
      leitet `dienstzettelP4` aus den Tatsachen oben ab. -/
  dienstzettel : DienstzettelInhalt
  wertungen : Wertungen := {}
  /-- Klauselnummern des Formulars, nur für den Bericht. -/
  nummern : List (Klauselart × Nat) := []

/-! ## Die Übersetzung in die Eingabe der Prüfung 4 und der Einzelmodule -/

/-- Der Dienstzettel der Prüfung 4: die Angaben des Vertrags, mit Befristung, Probezeit und betragsmäßigem
    Grundgehalt aus den Tatsachen (eine Angabe zum Grundgehalt gilt nur, wenn der Vertrag ein Grundgehalt
    ausweist, § 2 Abs 5 AVRAG). -/
def dienstzettelP4 (v : Vertrag) : DienstzettelInhalt :=
  { v.dienstzettel with
    istBefristet := v.befristetBis.isSome
    probezeitVereinbart := v.probezeitMonate.isSome
    z9GrundgehaltBetragsmaessig := v.dienstzettel.z9GrundgehaltBetragsmaessig && v.grundgehaltCent.isSome }

/-- Der Arbeitsvertrag der Prüfung 4, abgeleitet aus dem Vertrag (Dienstjahre: null, der Vertrag wird beim
    Beginn geprüft). -/
def zuP4 (v : Vertrag) : Pruefungen.Arbeitsvertrag.ArbeitsvertragEntwurf :=
  { dienstzettel := dienstzettelP4 v
    art := v.art.zuP4
    vollendeteDienstjahre := 0
    agFrist := v.agFrist
    anFrist := v.anFrist
    agTermin := v.agTermin
    wirtschaftlicheErschwerungAnKuendigung := v.erschwerungAnKuendigung
    anzahlBefristungen := v.anzahlBefristungen
    besondereGruendeBefristung := v.wertungen.kettenGruende
    urlaubWerktage := v.urlaubWerktage
    vorzeitigerUrlaubsverfall := v.urlaubVerfall
    urlaubsabloeseVereinbart := v.urlaubAbloese
    arbeitszeit := v.arbeitszeit }

/-- Die Klausel des Moduls `AVRAG.Konkurrenzklausel` für die Konkurrenzklausel des Vertrags
    (Entgelt des letzten Monats: das Monatsentgelt des Vertrags, Annahme des Prüfers). -/
def klauselVon (v : Vertrag) (k : Konkurrenz) : Konkurrenzklausel.Klausel :=
  { grundlage := match v.art with | .angestellter => .angG | .arbeiter => .avrag
    minderjaehrigBeiAbschluss := v.minderjaehrig
    dauerMonate := k.dauerMonate
    imGeschaeftszweig := k.imGeschaeftszweig
    unbilligeErschwerung := k.unbilligeErschwerung
    entgeltLetzterMonat := v.entgeltCent }

/-- Wie `Konkurrenzklausel.pruefe`, mit dem Vielfachen der Höchstbeitragsgrundlage als Parameter (siebzehn
    nach der Fassung vor dem 29. 12. 2015). -/
def konkErgebnis (faktor hbgTag : Nat) (k : Konkurrenzklausel.Klausel) : Konkurrenzklausel.Ergebnis :=
  if k.minderjaehrigBeiAbschluss then .unwirksamMinderjaehrig
  else if k.entgeltLetzterMonat ≤ faktor * hbgTag then .unwirksamEntgeltgrenze
  else if !k.imGeschaeftszweig then .unwirksamGeschaeftszweig
  else
    match k.unbilligeErschwerung with
    | .ja => .unwirksamUnbilligeErschwerung
    | .offen => .offen
    | .nein => if 12 < k.dauerMonate then .nurBisZumHoechstmass else .wirksam

/-- Mit dem Faktor zwanzig ist `konkErgebnis` die Prüfung des Moduls `AVRAG.Konkurrenzklausel`. -/
theorem konkErgebnis_zwanzig (hbgTag : Nat) (k : Konkurrenzklausel.Klausel) :
    konkErgebnis 20 hbgTag k = Konkurrenzklausel.pruefe hbgTag k := rfl

/-- Die Höchstbeitragsgrundlage je Kalendertag für das Abschlussjahr (null, wo keine gelesen wurde; dann
    prüft das Modell die Entgeltgrenze nicht, siehe `Hinweis.entgeltgrenzeUnbekannt`). -/
def hbgFuer (v : Vertrag) : Option Nat := hbgTagFuer v.abschluss.jahr

/-- Die längste zulässige Bindungsdauer des Ausbildungskostenrückersatzes in Monaten nach der Fassung des
    Abschlusses (§ 2d Abs 3 Z 2 AVRAG: vor dem 29. 12. 2015 fünf Jahre, danach vier; in besonderen Fällen acht). -/
def hoechstBindungFuer (abschluss : Datum) (besondererFall : Bool) : Nat :=
  if ab2015 abschluss then Ausbildungskosten.hoechstBindung besondererFall
  else if besondererFall then 96 else 60

/-- Der erste Grund, aus dem die Vereinbarung über den Ausbildungskostenrückersatz nach § 2d AVRAG nichts
    bewirkt (dieselbe Reihenfolge wie `Ausbildungskosten.rueckersatz`, mit der Höchstdauer nach der Fassung des
    Abschlusses). -/
def ausbildungGrund (abschluss : Datum) (a : Ausbildungskosten.Vereinbarung) : Option Ausbildungskosten.Grund :=
  if !a.schriftlich then some .nichtSchriftlich
  else if !a.vorAusbildungMitHoehe then some .nichtVorAusbildungMitHoehe
  else if !a.ausbildungskosten then some .keineAusbildungskosten
  else if a.minderjaehrig && !a.zustimmungVertreter then some .minderjaehrigOhneZustimmung
  else if !a.aliquotVereinbart || hoechstBindungFuer abschluss a.besondererFall < a.bindungMonate ||
      a.bindungMonate = 0 then some .nichtAliquot
  else none

/-! ## Mängel -/

/-- Ein Mangel des Arbeitsvertrags. -/
inductive Mangel
  | probezeitZuLang
  | kuendigungsfristAG
  | kuendigungsfristAN
  | kuendigungstermin
  | kuendigungErschwert
  | kettenbefristung
  | konkurrenzMinderjaehrig
  | konkurrenzEntgeltgrenze
  | konkurrenzGeschaeftszweig
  | konkurrenzUnbillig
  | konkurrenzUeberEinJahr
  | konkurrenzStrafe
  | ausbildungNichtSchriftlich
  | ausbildungNichtVorAusbildung
  | ausbildungKeineAusbildungskosten
  | ausbildungMinderjaehrig
  | ausbildungNichtAliquot
  | allInOhneGrundgehalt
  | urlaubUnterGesetz
  | urlaubVerfall
  | urlaubAbloese
  | normalarbeitszeitUeber
  | hoechstgrenzeUeber
  | ueberstundenzuschlagZuNiedrig
  | ruhepauseFehlt
  | ruhezeitZuKurz
  | verfallsklausel
  | dienstzettelUnvollstaendig
  deriving DecidableEq, Repr

/-- Alle Mängel (für die Totalität der Zuordnung). -/
def Mangel.alle : List Mangel :=
  [.probezeitZuLang, .kuendigungsfristAG, .kuendigungsfristAN, .kuendigungstermin, .kuendigungErschwert,
   .kettenbefristung, .konkurrenzMinderjaehrig, .konkurrenzEntgeltgrenze, .konkurrenzGeschaeftszweig,
   .konkurrenzUnbillig, .konkurrenzUeberEinJahr, .konkurrenzStrafe, .ausbildungNichtSchriftlich,
   .ausbildungNichtVorAusbildung, .ausbildungKeineAusbildungskosten, .ausbildungMinderjaehrig,
   .ausbildungNichtAliquot, .allInOhneGrundgehalt, .urlaubUnterGesetz, .urlaubVerfall, .urlaubAbloese,
   .normalarbeitszeitUeber, .hoechstgrenzeUeber, .ueberstundenzuschlagZuNiedrig, .ruhepauseFehlt,
   .ruhezeitZuKurz, .verfallsklausel, .dienstzettelUnvollstaendig]

theorem Mangel.alle_vollstaendig (m : Mangel) : m ∈ Mangel.alle := by
  cases m <;> simp [Mangel.alle]

/-- § 19 Abs 2 AngG, § 1158 Abs 2 ABGB: Probezeit über einem Monat. -/
def probezeitMaengel (v : Vertrag) : List Mangel :=
  match v.probezeitMonate with
  | some m => if 1 < m then [.probezeitZuLang] else []
  | none => []

/-- § 20 Abs 2 bis 5 AngG, § 1159 Abs 2 bis 5 ABGB, OGH RS0028854, RS0028265: die Mängel der Kündigungsklauseln
    (die Teile von `kuendigungsvereinbarungZulaessig` der Prüfung 4, beim Beginn, null Dienstjahre). -/
def kuendigungMaengel (v : Vertrag) : List Mangel :=
  (if (gesetzlicheAgFrist v.art.zuP4 0).inTagen ≤ v.agFrist.inTagen then [] else [.kuendigungsfristAG]) ++
  (if v.anFrist.inTagen ≤ 180 && v.anFrist.inTagen ≤ v.agFrist.inTagen then [] else [.kuendigungsfristAN]) ++
  (if v.agTermin != .jederTag then [] else [.kuendigungstermin]) ++
  (if v.erschwerungAnKuendigung then [.kuendigungErschwert] else [])

/-- OGH RS0028327: Kette von Befristungen ohne besondere Gründe. -/
def kettenMaengel (v : Vertrag) : List Mangel :=
  if kettenarbeitsvertragZulaessig v.anzahlBefristungen v.wertungen.kettenGruende then []
  else [.kettenbefristung]

/-- Der Mangel zum Ergebnis der Konkurrenzprüfung (`wirksam` hat keinen; `offen` hat keinen **feststehenden**: Ob die
    Klausel unbillig ist, ist nicht entschieden, die Prüfung meldet es als `Hinweis.konkurrenzUnbilligOffen`). -/
def konkMangel : Konkurrenzklausel.Ergebnis → List Mangel
  | .wirksam => []
  | .offen => []
  | .unwirksamMinderjaehrig => [.konkurrenzMinderjaehrig]
  | .unwirksamEntgeltgrenze => [.konkurrenzEntgeltgrenze]
  | .unwirksamGeschaeftszweig => [.konkurrenzGeschaeftszweig]
  | .unwirksamUnbilligeErschwerung => [.konkurrenzUnbillig]
  | .nurBisZumHoechstmass => [.konkurrenzUeberEinJahr]

/-- Das Ergebnis der Prüfung der Konkurrenzklausel nach der Fassung des Abschlusses (`none`: keine Klausel
    oder keine Höchstbeitragsgrundlage für das Abschlussjahr gelesen; die Entgeltgrenze ist dann nicht
    prüfbar und die Klausel wird mit Grenze null geprüft, `Hinweis.entgeltgrenzeUnbekannt`). -/
def konkErgebnisV (v : Vertrag) (k : Konkurrenz) : Konkurrenzklausel.Ergebnis :=
  konkErgebnis (entgeltFaktor v.abschluss) ((hbgFuer v).getD 0) (klauselVon v k)

/-- Ist die Wirksamkeit der Konkurrenzklausel offen, weil nur die Unbilligkeit (Abs 1 Z 3) nicht entschieden ist? Ein
    feststehender Mangel (Minderjährigkeit, Entgeltgrenze, Geschäftszweig) schlägt die offene Wertung: Dann ist es `false`. -/
def konkurrenzOffen (v : Vertrag) : Bool :=
  match v.konkurrenz with
  | some k => decide (konkErgebnisV v k = .offen)
  | none => false

/-- Ist die Konventionalstrafe höher als das Sechsfache des Nettomonatsentgelts (§ 2c Abs 5, § 37 Abs 3 AngG, nur
    für Vereinbarungen ab dem 29. 12. 2015, und nur bei einer Klausel, die sonst wirkt)? Bei offener Unbilligkeit ist die
    Frage offen und wird nicht gestellt (`Hinweis.konkurrenzUnbilligOffen`). -/
def strafeZuHoch (v : Vertrag) (k : Konkurrenz) : Bool :=
  ab2015 v.abschluss &&
  (konkErgebnisV v k == .wirksam || konkErgebnisV v k == .nurBisZumHoechstmass) &&
  (match k.strafeCent with
   | some s => decide (Konkurrenzklausel.wirksameStrafe v.nettoCent s < s)
   | none => false)

/-- § 36 AngG, § 2c AVRAG: die Mängel der Konkurrenzklausel. -/
def konkurrenzMaengel (v : Vertrag) : List Mangel :=
  match v.konkurrenz with
  | none => []
  | some k => konkMangel (konkErgebnisV v k) ++ (if strafeZuHoch v k then [.konkurrenzStrafe] else [])

/-- Der Mangel zum Grund des Ausbildungskostenrückersatzes (nur die Gründe der Klausel). -/
def ausbildungMangel : Ausbildungskosten.Grund → List Mangel
  | .nichtSchriftlich => [.ausbildungNichtSchriftlich]
  | .nichtVorAusbildungMitHoehe => [.ausbildungNichtVorAusbildung]
  | .keineAusbildungskosten => [.ausbildungKeineAusbildungskosten]
  | .minderjaehrigOhneZustimmung => [.ausbildungMinderjaehrig]
  | .nichtAliquot => [.ausbildungNichtAliquot]
  | .nachBindungOderBefristung => []
  | .endeSchliesstAus => []

/-- § 2d AVRAG: die Mängel der Vereinbarung über den Ausbildungskostenrückersatz. -/
def ausbildungMaengel (v : Vertrag) : List Mangel :=
  match v.ausbildung with
  | none => []
  | some a =>
    match ausbildungGrund v.abschluss a with
    | some g => ausbildungMangel g
    | none => []

/-- § 2g AVRAG (für Pauschalentgeltvereinbarungen ab dem 1. 1. 2016): Gesamtsumme ohne betragsmäßiges Grundgehalt. -/
def allInMaengel (v : Vertrag) : List Mangel :=
  if ab2016 v.abschluss && v.allIn && v.grundgehaltCent.isNone then [.allInOhneGrundgehalt] else []

/-- §§ 2, 4 Abs 5, 7 UrlG: die Mängel der Urlaubsklauseln (die Teile von `urlaubsklauselZulaessig`). -/
def urlaubMaengel (v : Vertrag) : List Mangel :=
  (if jahresurlaubWerktage 0 ≤ v.urlaubWerktage then [] else [.urlaubUnterGesetz]) ++
  (if v.urlaubVerfall then [.urlaubVerfall] else []) ++
  (if v.urlaubAbloese then [.urlaubAbloese] else [])

/-- §§ 3, 9, 10, 11, 12 AZG: die Mängel der Arbeitszeitklauseln (die Teile von `arbeitszeitZulaessig`). -/
def arbeitszeitMaengel (v : Vertrag) : List Mangel :=
  let a := v.arbeitszeit
  (if (a.andereVerteilungNormalarbeitszeit || a.normalTagStunden ≤ 8) && a.normalWocheStunden ≤ 40 then []
   else [.normalarbeitszeitUeber]) ++
  (if a.maxTagStunden ≤ 12 && a.maxWocheStunden ≤ 60 && a.durchschnittWocheStunden ≤ 48 then []
   else [.hoechstgrenzeUeber]) ++
  (if 50 ≤ a.ueberstundenZuschlagProzent then [] else [.ueberstundenzuschlagZuNiedrig]) ++
  (if a.maxTagStunden ≤ 6 || (if a.pausenverkuerzung11Abs5 then 15 else 30) ≤ a.ruhepauseMinuten then []
   else [.ruhepauseFehlt]) ++
  (if (if a.kvRuhezeitverkuerzung12Abs2 then 8 else 11) ≤ a.taeglicheRuhezeitStunden &&
      36 ≤ a.wochenruheStunden then [] else [.ruhezeitZuKurz])

/-- OGH RS0016688: Verfallsfrist für Entgelt unter der Schwelle des Prüfers ohne sachlichen Grund. -/
def verfallMaengel (v : Vertrag) : List Mangel :=
  match v.verfallMonate with
  | some m =>
    if decide (m < v.wertungen.verfallSchwelleMonate) && !v.wertungen.verfallSachlich
    then [.verfallsklausel] else []
  | none => []

/-- § 2 AVRAG (Fassung ab 28. 3. 2024): unvollständiger Dienstzettel (Prüfung 4, Stufe 1). -/
def dienstzettelMaengelV (v : Vertrag) : List Mangel :=
  if ab2024 v.abschluss && !(dienstzettelMaengel (dienstzettelP4 v)).isEmpty then [.dienstzettelUnvollstaendig]
  else []

/-- **Die Gesamtprüfung:** alle Mängel des Vertrags, in der Reihenfolge der Klauselarten. -/
def maengel (v : Vertrag) : List Mangel :=
  probezeitMaengel v ++ kuendigungMaengel v ++ kettenMaengel v ++ konkurrenzMaengel v ++ ausbildungMaengel v ++
  allInMaengel v ++ urlaubMaengel v ++ arbeitszeitMaengel v ++ verfallMaengel v ++ dienstzettelMaengelV v

theorem mem_maengel (v : Vertrag) (m : Mangel) :
    m ∈ maengel v ↔ m ∈ probezeitMaengel v ∨ m ∈ kuendigungMaengel v ∨ m ∈ kettenMaengel v ∨
      m ∈ konkurrenzMaengel v ∨ m ∈ ausbildungMaengel v ∨ m ∈ allInMaengel v ∨ m ∈ urlaubMaengel v ∨
      m ∈ arbeitszeitMaengel v ∨ m ∈ verfallMaengel v ∨ m ∈ dienstzettelMaengelV v := by
  simp only [maengel, List.mem_append, or_assoc]

/-- Steht fest, dass der Vertrag zulässig ist? Ja, wenn die Gesamtprüfung keinen Mangel findet **und** keine Wertung offen
    ist (die Wirksamkeit der Konkurrenzklausel, `konkurrenzOffen`). `maengel` enthält nur feststehende Mängel; bei offener
    Unbilligkeit ist der Vertrag weder als zulässig noch als mangelhaft festgestellt. -/
def zulaessigFeststehend (v : Vertrag) : Bool := (maengel v).isEmpty && !konkurrenzOffen v

/-! ## Befunde: Norm, Rechtssatz, Rechtsfolge, Frist -/

/-- Eine Norm mit der Dokumentnummer des RIS (`NOR` und die Ziffern in `nor`). -/
structure Norm where
  kurz : String
  nor : Nat
  deriving DecidableEq, Repr

/-- Die Dokumentnummer als Text. -/
def Norm.dokumentnummer (n : Norm) : String := s!"NOR{n.nor}"

/-- Ein OGH-Rechtssatz: die Nummer (`RS` und die Ziffern) und die erste Geschäftszahl. -/
structure Rechtssatz where
  nr : Nat
  geschaeftszahl : String
  deriving DecidableEq, Repr

/-- Ab dem Tag `j.m.t` gilt die Dokumentnummer `neu`, davor `alt` (eine Fassung des RIS). -/
def ab (d : Datum) (j m t : Nat) (neu alt : Nat) : Nat := if Datum.le ⟨j, m, t⟩ d then neu else alt

/-- Die Hauptnorm des Mangels in der Fassung des Abschlusstags. Die Dokumentnummern wechseln an den Tagen, die
    mit `python3 tools/ris.py ... --datum` zwischen dem 28. 12. 2015 und dem 6. 12. 2026 ermittelt sind (für
    jede der hier zitierten Stellen, Tag für Tag halbiert); für Abschlusstage vor dem 28. 12. 2015 gilt die
    Nummer der Fassung vom 28. 12. 2015 (`Hinweis.fassungVor2015`). Die Zuordnung ist total: jeder Mangel hat
    genau eine. -/
def norm (d : Datum) (art : Art) : Mangel → Norm
  | .probezeitZuLang =>
      match art with
      | .angestellter => ⟨"§ 19 Abs 2 AngG", 12092388⟩
      | .arbeiter => ⟨"§ 1158 Abs 2 ABGB", ab d 2021 10 1 40198683 12018891⟩
  | .kuendigungsfristAG | .kuendigungsfristAN | .kuendigungstermin | .kuendigungErschwert =>
      match art with
      | .angestellter => ⟨"§ 20 AngG", ab d 2018 1 1 40198599 12092389⟩
      | .arbeiter => ⟨"§ 1159 ABGB", ab d 2026 1 1 40273789 (ab d 2025 7 1 40273790 (ab d 2021 10 1 40198684 12018892))⟩
  | .kettenbefristung =>
      match art with
      | .angestellter => ⟨"§ 19 Abs 1 AngG", 12092388⟩
      | .arbeiter => ⟨"§ 1158 Abs 1 ABGB", ab d 2021 10 1 40198683 12018891⟩
  | .konkurrenzMinderjaehrig | .konkurrenzEntgeltgrenze | .konkurrenzGeschaeftszweig | .konkurrenzUnbillig
  | .konkurrenzUeberEinJahr =>
      match art with
      | .angestellter => ⟨"§ 36 AngG", ab d 2015 12 29 40177169 40075899⟩
      | .arbeiter => ⟨"§ 2c AVRAG", ab d 2015 12 29 40177160 40075982⟩
  | .konkurrenzStrafe =>
      -- Die Deckelung gilt nur für Vereinbarungen ab dem 29. 12. 2015 (`strafeZuHoch`); eine Fassung davor gibt es nicht.
      match art with
      | .angestellter => ⟨"§ 37 Abs 3 AngG", 40177170⟩
      | .arbeiter => ⟨"§ 2c Abs 5 AVRAG", 40177160⟩
  | .ausbildungNichtSchriftlich | .ausbildungNichtVorAusbildung | .ausbildungKeineAusbildungskosten
  | .ausbildungMinderjaehrig | .ausbildungNichtAliquot => ⟨"§ 2d AVRAG", ab d 2015 12 29 40177161 40075983⟩
  | .allInOhneGrundgehalt => ⟨"§ 2g AVRAG", 40177165⟩
  | .urlaubUnterGesetz => ⟨"§ 2 Abs 1 UrlG", 40144614⟩
  | .urlaubVerfall => ⟨"§ 4 Abs 5 UrlG", 40137145⟩
  | .urlaubAbloese => ⟨"§ 7 UrlG", 12097976⟩
  | .normalarbeitszeitUeber => ⟨"§ 3 Abs 1 AZG", 12095918⟩
  | .hoechstgrenzeUeber =>
      ⟨"§ 9 Abs 1 und 4 AZG",
        ab d 2018 9 1 40206201 (ab d 2018 1 1 40196088 (ab d 2017 1 1 40188868 40090338))⟩
  | .ueberstundenzuschlagZuNiedrig => ⟨"§ 10 Abs 1 AZG", ab d 2018 9 1 40206202 12113699⟩
  | .ruhepauseFehlt => ⟨"§ 11 Abs 1 AZG", ab d 2017 8 1 40196082 40166321⟩
  | .ruhezeitZuKurz => ⟨"§ 12 Abs 1 und 3 AZG", ab d 2018 9 1 40206203 (ab d 2016 1 1 40177198 12113701)⟩
  | .verfallsklausel => ⟨"§ 879 Abs 1 ABGB", 12018602⟩
  | .dienstzettelUnvollstaendig =>
      -- Gemeldet nur ab dem 28. 3. 2024 (`dienstzettelMaengelV`); davor war die Fassung eine andere.
      ⟨"§ 2 Abs 2 bis 5 AVRAG", ab d 2024 3 28 40260833 (ab d 2015 12 29 40177159 40142985)⟩

/-- Die Norm, die die Rechtsfolge anordnet, wo sie eine andere ist als die Hauptnorm. -/
def rechtsfolgeNorm (_d : Datum) (_art : Art) : Mangel → Option Norm
  | .urlaubUnterGesetz | .urlaubVerfall | .urlaubAbloese => some ⟨"§ 12 UrlG", 12097982⟩
  | .verfallsklausel => some ⟨"§ 1486 Z 5 ABGB (an die Stelle der Klausel tritt die dreijährige Verjährung)", 40108842⟩
  | _ => none

/-- Die OGH-Rechtssätze zum Mangel (im RIS gelesen, siehe Dateikopf). Wo es keinen gibt, steht die Liste leer;
    das heißt nicht, dass es keine Rechtsprechung gibt, nur dass keiner gelesen wurde. -/
def rechtssaetze : Mangel → List Rechtssatz
  | .probezeitZuLang => [⟨28444, "9ObA161/91"⟩]
  | .kuendigungsfristAN | .kuendigungErschwert =>
      [⟨28854, "4Ob105/85"⟩, ⟨28265, "9ObA142/92"⟩]
  | .kettenbefristung => [⟨28327, "9ObA118/88"⟩]
  | .konkurrenzUeberEinJahr | .konkurrenzStrafe => [⟨29953, "4Ob138/82"⟩]
  | .ausbildungNichtSchriftlich | .ausbildungNichtVorAusbildung => [⟨127499, "9ObA125/11i"⟩]
  | .ausbildungKeineAusbildungskosten => [⟨125435, "9ObA53/09y"⟩]
  | .ausbildungMinderjaehrig => [⟨133779, "9ObA66/21b"⟩]
  | .ausbildungNichtAliquot => [⟨124682, "9ObA126/08g"⟩]
  | .urlaubVerfall => [⟨77517, "4Ob28/84"⟩, ⟨134421, "8ObA23/23z"⟩]
  | .verfallsklausel => [⟨16688, "4Ob17/68"⟩]
  | .dienstzettelUnvollstaendig => [⟨27889, "9ObA126/87"⟩]
  | _ => []

/-- Wie die Rechtsfolge des Mangels lautet. -/
inductive Rechtsfolge
  /-- Teilnichtigkeit: Die Klausel ist unwirksam, an ihre Stelle tritt das Gesetz; der Vertrag bleibt. -/
  | klauselUnwirksamGesetzGilt
  /-- Die Vereinbarung ist ganz unwirksam; der Vertrag bleibt. -/
  | vereinbarungUnwirksam
  /-- Die Klausel ist nur insoweit wirksam, als sie das Höchstmaß nicht übersteigt (Reduktion). -/
  | nurBisHoechstmass
  /-- Die Konventionalstrafe ist nur bis zum Sechsfachen des Nettomonatsentgelts wirksam. -/
  | strafeBegrenzt
  /-- Das Arbeitsverhältnis gilt als auf unbestimmte Zeit abgeschlossen. -/
  | giltAlsUnbefristet
  /-- § 2g AVRAG: zwingender Anspruch auf das Ist-Grundgehalt. -/
  | istGrundgehaltGeschuldet
  /-- Der Vertrag bleibt wirksam; es besteht ein Anspruch auf vollständige Ausstellung des Dienstzettels. -/
  | anspruchAufAusstellung
  deriving DecidableEq, Repr

/-- Was die Rechtsfolge bedeutet, in einem Satz. -/
def Rechtsfolge.text : Rechtsfolge → String
  | .klauselUnwirksamGesetzGilt => "Die Klausel ist teilnichtig; an ihre Stelle tritt das Gesetz, der übrige Vertrag bleibt."
  | .vereinbarungUnwirksam => "Die Vereinbarung ist unwirksam beziehungsweise bewirkt nichts; der übrige Vertrag bleibt."
  | .nurBisHoechstmass => "Die Klausel ist nur insoweit wirksam, als sie das gesetzliche Höchstmaß nicht übersteigt."
  | .strafeBegrenzt => "Die Konventionalstrafe ist nur bis zum Sechsfachen des Nettomonatsentgelts wirksam (und unterliegt dem richterlichen Mäßigungsrecht, § 38 AngG, § 2e AVRAG)."
  | .giltAlsUnbefristet => "Die Befristung ist unwirksam; das Arbeitsverhältnis gilt als auf unbestimmte Zeit geschlossen."
  | .istGrundgehaltGeschuldet => "Die Arbeitnehmerin hat zwingend Anspruch auf das Ist-Grundgehalt samt branchen- und ortsüblichen Überzahlungen; es ist der Berechnung der abgegoltenen Entgeltbestandteile zugrunde zu legen."
  | .anspruchAufAusstellung => "Der Vertrag bleibt wirksam; der Dienstzettel ist ein Wissensnachweis (RS0027889), es besteht ein Anspruch auf vollständige Ausstellung."

/-- Die Rechtsfolge des Mangels. -/
def rechtsfolge : Mangel → Rechtsfolge
  | .probezeitZuLang => .nurBisHoechstmass
  | .kuendigungsfristAG | .kuendigungsfristAN | .kuendigungstermin | .kuendigungErschwert =>
      .klauselUnwirksamGesetzGilt
  | .kettenbefristung => .giltAlsUnbefristet
  | .konkurrenzMinderjaehrig | .konkurrenzEntgeltgrenze | .konkurrenzGeschaeftszweig | .konkurrenzUnbillig =>
      .vereinbarungUnwirksam
  | .konkurrenzUeberEinJahr => .nurBisHoechstmass
  | .konkurrenzStrafe => .strafeBegrenzt
  | .ausbildungNichtSchriftlich | .ausbildungNichtVorAusbildung | .ausbildungKeineAusbildungskosten
  | .ausbildungMinderjaehrig | .ausbildungNichtAliquot => .vereinbarungUnwirksam
  | .allInOhneGrundgehalt => .istGrundgehaltGeschuldet
  | .urlaubUnterGesetz | .urlaubVerfall | .urlaubAbloese => .klauselUnwirksamGesetzGilt
  | .normalarbeitszeitUeber | .hoechstgrenzeUeber | .ueberstundenzuschlagZuNiedrig | .ruhepauseFehlt
  | .ruhezeitZuKurz => .klauselUnwirksamGesetzGilt
  | .verfallsklausel => .vereinbarungUnwirksam
  | .dienstzettelUnvollstaendig => .anspruchAufAusstellung

/-- Die Klauselart, an der der Mangel hängt. -/
def klauselart : Mangel → Klauselart
  | .probezeitZuLang => .probezeit
  | .kuendigungsfristAG | .kuendigungsfristAN | .kuendigungstermin | .kuendigungErschwert => .kuendigung
  | .kettenbefristung => .befristung
  | .konkurrenzMinderjaehrig | .konkurrenzEntgeltgrenze | .konkurrenzGeschaeftszweig | .konkurrenzUnbillig
  | .konkurrenzUeberEinJahr | .konkurrenzStrafe => .konkurrenz
  | .ausbildungNichtSchriftlich | .ausbildungNichtVorAusbildung | .ausbildungKeineAusbildungskosten
  | .ausbildungMinderjaehrig | .ausbildungNichtAliquot => .ausbildung
  | .allInOhneGrundgehalt => .entgelt
  | .urlaubUnterGesetz | .urlaubVerfall | .urlaubAbloese => .urlaub
  | .normalarbeitszeitUeber | .hoechstgrenzeUeber | .ueberstundenzuschlagZuNiedrig | .ruhepauseFehlt
  | .ruhezeitZuKurz => .arbeitszeit
  | .verfallsklausel => .verfall
  | .dienstzettelUnvollstaendig => .dienstzettel

/-- Eine Frist, die das Gesetz an den Mangel knüpft (hier nur Verjährungen). -/
structure Frist where
  stelle : String
  jahre : Nat
  beginn : String
  /-- Das Fristende, wo es sich aus den Angaben berechnen lässt (§ 902 Abs 2 ABGB, Modul
      `ABGB.VerjaehrungHemmung`, ohne Hemmung). -/
  ende : Option Datum := none
  deriving DecidableEq, Repr

/-- Ende einer Frist von `jahre` Jahren ab `beginn` ohne Hemmung. -/
def fristEnde (jahre : Nat) (beginn : Datum) : Datum :=
  Datum.ofTag (ABGB.VerjaehrungHemmung.hemmungsEnde jahre beginn [])

/-- § 902 Abs 2 ABGB: Ohne Hemmung ist das Ende nur die Frist ab Beginn. -/
theorem fristEnde_ohne_hemmung (jahre : Nat) (beginn : Datum) :
    ABGB.VerjaehrungHemmung.hemmungsEnde jahre beginn [] = ABGB.Verjaehrung.endeNach jahre beginn := by
  rfl

/-- Der Letzte des Monats, in den der Tag fällt. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 1486 Z 5 ABGB: Verjährung der Entgeltforderung in drei Jahren. Das Ende ist gerechnet für das Entgelt des
    ersten Monats, das am Letzten des Beginnmonats fällig wird (§ 1154 Abs 2 ABGB; für Angestellte, wenn
    die Zahlung zum Monatsschluss vereinbart ist, § 15 AngG; sonst ist die Hälfte schon am 15. fällig). -/
def entgeltVerjaehrung (v : Vertrag) : Frist :=
  { stelle := "§ 1486 Z 5 ABGB"
    jahre := 3
    beginn := "ab Fälligkeit des jeweiligen Entgelts; gerechnet für das Entgelt des ersten Monats, fällig am Letzten des Beginnmonats (§ 1154 Abs 2 ABGB; Angestellte bei Zahlung zum Monatsschluss, § 15 AngG)"
    ende := some (fristEnde 3 (monatsletzter v.beginn)) }

/-- § 4 Abs 5 UrlG: Verjährung des Urlaubsanspruchs zwei Jahre nach dem Ende des Urlaubsjahres. Gerechnet für den
    Anspruch des ersten Arbeitsjahres (Urlaubsjahr gleich Arbeitsjahr, § 2 Abs 1 UrlG; eine Umstellung
    nach § 2 Abs 4 UrlG ist nicht berücksichtigt). Der unionsrechtlich gesicherte Urlaub verjährt nicht, solange
    der Arbeitgeber seiner Aufforderungs- und Hinweispflicht nicht nachgekommen ist (OGH RS0134421). -/
def urlaubVerjaehrung (v : Vertrag) : Frist :=
  { stelle := "§ 4 Abs 5 UrlG"
    jahre := 2
    beginn := "ab dem Ende des Urlaubsjahres (gerechnet für das erste Arbeitsjahr, Urlaubsjahr gleich Arbeitsjahr); verlängert um die Karenz; der unionsrechtlich gesicherte Urlaub verjährt nicht ohne Hinweis des Arbeitgebers (RS0134421)"
    ende := some (fristEnde 2 (Datum.vortag (Datum.plusJahre v.beginn 1))) }

/-- Die Fristen des Mangels. -/
def fristen (v : Vertrag) : Mangel → List Frist
  | .allInOhneGrundgehalt => [entgeltVerjaehrung v]
  | .verfallsklausel => [entgeltVerjaehrung v]
  | .urlaubVerfall => [urlaubVerjaehrung v]
  | .urlaubUnterGesetz => [urlaubVerjaehrung v]
  | _ => []

/-- Ein Befund der Gesamtprüfung. -/
structure Befund where
  mangel : Mangel
  klausel : Klauselart
  nummer : Option Nat
  norm : Norm
  rechtsfolgeNorm : Option Norm
  rechtssaetze : List Rechtssatz
  rechtsfolge : Rechtsfolge
  fristen : List Frist
  deriving DecidableEq, Repr

/-- Die Klauselnummer des Formulars für die Klauselart. -/
def Vertrag.nummerVon (v : Vertrag) (k : Klauselart) : Option Nat :=
  (v.nummern.find? fun p => p.1 == k).map (·.2)

/-- Der Befund zu einem Mangel (die Zuordnung ist total: `mkBefund` ist für jeden Mangel definiert). -/
def mkBefund (v : Vertrag) (m : Mangel) : Befund :=
  { mangel := m
    klausel := klauselart m
    nummer := v.nummerVon (klauselart m)
    norm := norm v.abschluss v.art m
    rechtsfolgeNorm := rechtsfolgeNorm v.abschluss v.art m
    rechtssaetze := rechtssaetze m
    rechtsfolge := rechtsfolge m
    fristen := fristen v m }

/-- Die Befunde der Gesamtprüfung. -/
def befunde (v : Vertrag) : List Befund := (maengel v).map (mkBefund v)

/-- **Totalität der Zuordnung, schwache Fassung:** Die Dokumentnummer jeder Norm (für jeden Mangel, jede Art und
    jeden Abschlusstag) liegt im Bereich der NOR-Nummern der hier zitierten Gesetze (12 000 000 bis 40 999 999).
    Das beweist nicht, dass die Nummer im RIS die genannte Norm bezeichnet; das ist von Hand und mit
    `tools/ris.py` gegen das RIS geprüft. Dass jeder Mangel überhaupt eine Norm hat, folgt schon daraus, dass
    `norm` eine Funktion auf allen Mängeln ist. -/
theorem norm_total (d : Datum) (a : Art) (m : Mangel) :
    12000000 ≤ (norm d a m).nor ∧ (norm d a m).nor < 41000000 := by
  cases m <;> cases a <;> simp only [norm, ab] <;> (repeat' split) <;> omega

theorem befunde_mangel (v : Vertrag) : (befunde v).map (·.mangel) = maengel v := by
  simp [befunde, List.map_map, Function.comp_def, mkBefund]

/-! ## Hinweise -/

/-- Ein Hinweis, der keinen Mangel darstellt, aber zeigt, was die Prüfung nicht prüft. -/
inductive Hinweis
  /-- Kollektivverträge und Betriebsvereinbarungen stehen nicht im RIS. -/
  | kollektivvertrag
  /-- Die gesetzliche Kündigungsfrist steigt mit den Dienstjahren; geprüft wird beim Beginn. -/
  | kuendigungsfristSteigt
  /-- Der Vertrag enthält eine Gesamtsumme; ob sie die tatsächlichen Überstunden deckt, ist nicht geprüft. -/
  | allInDeckungNichtGeprueft
  /-- Die Pauschale ist vor dem 1. 1. 2016 vereinbart: § 2g AVRAG gilt dafür nicht. -/
  | allInVorStichtag
  /-- Der Vertrag ist vor dem 28. 3. 2024 geschlossen: Die Dienstzettelangaben der Prüfung 4 gelten nicht. -/
  | dienstzettelAltesRecht
  /-- Für das Abschlussjahr wurde keine Höchstbeitragsgrundlage gelesen. -/
  | entgeltgrenzeUnbekannt
  /-- Maßgeblich ist das Entgelt des letzten Monats, nicht das beim Abschluss. -/
  | entgeltLetzterMonat
  /-- Abschluss vor dem 28. 12. 2015: ältere Fassungen wurden nicht gelesen. -/
  | fassungVor2015
  /-- Abschluss vor dem 1. 9. 2018: Die Höchstgrenzen des § 9 Abs 1 AZG waren zehn und 50 Stunden. -/
  | arbeitszeitHoechstgrenzeAlt
  /-- Teilzeit: Regeln zu Mehrarbeit und Zuschlägen sind nicht geprüft. -/
  | teilzeit
  /-- Arbeiter: § 1158 Abs 2 ABGB nennt keine Höchstdauer der Probezeit; das Modell wendet den Gedanken an. -/
  | probezeitArbeiter
  /-- Die Konkurrenzklausel: Ob sie das Fortkommen unbillig erschwert (Abs 1 Z 3), ist offen; die Prüfung meldet weder einen
      Mangel noch die Wirksamkeit und prüft die Konventionalstrafe nicht. -/
  | konkurrenzUnbilligOffen
  deriving DecidableEq, Repr

/-- Die Hinweise zum Vertrag. -/
def hinweise (v : Vertrag) : List Hinweis :=
  [.kollektivvertrag, .kuendigungsfristSteigt] ++
  (if v.allIn then [.allInDeckungNichtGeprueft] else []) ++
  (if v.allIn && !ab2016 v.abschluss then [.allInVorStichtag] else []) ++
  (if !ab2024 v.abschluss then [.dienstzettelAltesRecht] else []) ++
  (if v.konkurrenz.isSome && (hbgFuer v).isNone then [.entgeltgrenzeUnbekannt] else []) ++
  (if v.konkurrenz.isSome then [.entgeltLetzterMonat] else []) ++
  (if Datum.le v.abschluss ⟨2015, 12, 27⟩ then [.fassungVor2015] else []) ++
  (if Datum.le v.abschluss ⟨2018, 8, 31⟩ then [.arbeitszeitHoechstgrenzeAlt] else []) ++
  (if v.wochenstunden < 40 then [.teilzeit] else []) ++
  (if v.art == .arbeiter && v.probezeitMonate.any (1 < ·) then [.probezeitArbeiter] else []) ++
  (if konkurrenzOffen v then [.konkurrenzUnbilligOffen] else [])

/-! ## Der Prüfbericht als Text -/

/-- Eine Frist als Text. -/
def fristDauerText : FristDauer → String
  | .wochen n => s!"{n} Wochen"
  | .monate n => s!"{n} Monate"

/-- Die Angabe des Dienstzettels (§ 2 AVRAG), die fehlt, in Worten. -/
def dienstzettelName : DienstzettelMangel → String
  | .z1ArbeitgeberFehlt => "Z 1 (Arbeitgeber)"
  | .z2ArbeitnehmerFehlt => "Z 2 (Arbeitnehmerin)"
  | .z3BeginnFehlt => "Z 3 (Beginn)"
  | .z4EndeFehltBeiBefristung => "Z 4 (Ende der Befristung)"
  | .z5KuendigungOderVerfahrenFehlt => "Z 5 (Kündigungsfrist, Kündigungstermin, Kündigungsverfahren)"
  | .z6ArbeitsortOderSitzFehlt => "Z 6 (Arbeitsort und Sitz des Unternehmens)"
  | .z7EinstufungFehlt => "Z 7 (Einstufung)"
  | .z8VerwendungOderBeschreibungFehlt => "Z 8 (Verwendung und Beschreibung)"
  | .z9GrundgehaltNichtBetragsmaessig => "Z 9 (Grundgehalt betragsmäßig)"
  | .z9WeitereEntgeltOderFaelligkeitFehlt => "Z 9 (weitere Entgeltbestandteile, Fälligkeit)"
  | .z10UrlaubFehlt => "Z 10 (Urlaub)"
  | .z11NormalarbeitszeitFehlt => "Z 11 (Normalarbeitszeit)"
  | .z12KvOderAuflageraumFehlt => "Z 12 (Kollektivvertrag, Auflageraum)"
  | .z13SvTraegerOderBvKasseFehlt => "Z 13 (Sozialversicherungsträger, BV-Kasse)"
  | .z14ProbezeitFehlt => "Z 14 (Probezeit)"
  | .z15FortbildungFehlt => "Z 15 (Fortbildung)"
  | .abs3AuslandsangabenFehlen => "Abs 3 (Auslandsangaben)"

/-- Zwei Ziffern. -/
def zweistellig (n : Nat) : String := if n < 10 then s!"0{n}" else s!"{n}"

/-- Ein Betrag in Cent als Euro-Text. -/
def euro (c : Nat) : String := s!"{c / 100},{zweistellig (c % 100)} Euro"

/-- Ein Datum als Text. -/
def datumText (d : Datum) : String := s!"{d.tag}. {d.monat}. {d.jahr}"

/-- Die Rechtssatznummer im Format des RIS. -/
def Rechtssatz.text (r : Rechtssatz) : String :=
  let z := toString r.nr
  s!"OGH RS{String.ofList (List.replicate (7 - z.length) '0')}{z} ({r.geschaeftszahl})"

/-- Der Name der Klauselart. -/
def Klauselart.name : Klauselart → String
  | .probezeit => "Probezeit"
  | .kuendigung => "Kündigung"
  | .befristung => "Befristung"
  | .konkurrenz => "Konkurrenzklausel"
  | .ausbildung => "Ausbildungskostenrückersatz"
  | .entgelt => "Entgelt"
  | .urlaub => "Urlaub"
  | .arbeitszeit => "Arbeitszeit"
  | .verfall => "Verfall von Entgeltansprüchen"
  | .dienstzettel => "Dienstzettel"

/-- Der Mangel in einem Satz. -/
def Mangel.titel : Mangel → String
  | .probezeitZuLang => "Die Probezeit ist länger als ein Monat."
  | .kuendigungsfristAG => "Die Kündigungsfrist des Arbeitgebers ist kürzer als die gesetzliche."
  | .kuendigungsfristAN => "Die Kündigungsfrist der Arbeitnehmerin ist länger als sechs Monate oder länger als die des Arbeitgebers."
  | .kuendigungstermin => "Der Kündigungstermin des Arbeitgebers ist jeder Tag."
  | .kuendigungErschwert => "Die Kündigung durch die Arbeitnehmerin ist wirtschaftlich erheblich erschwert (Vertragsstrafe, Kautionsverfall)."
  | .kettenbefristung => "Eine Kette von Befristungen ohne besondere soziale oder wirtschaftliche Gründe."
  | .konkurrenzMinderjaehrig => "Die Konkurrenzklausel wurde mit einer Minderjährigen vereinbart."
  | .konkurrenzEntgeltgrenze => "Das Entgelt erreicht die Entgeltgrenze für eine Konkurrenzklausel nicht."
  | .konkurrenzGeschaeftszweig => "Die Konkurrenzklausel geht über den Geschäftszweig des Arbeitgebers hinaus."
  | .konkurrenzUnbillig => "Die Konkurrenzklausel erschwert das Fortkommen unbillig (Wertung)."
  | .konkurrenzUeberEinJahr => "Die Konkurrenzklausel dauert länger als ein Jahr."
  | .konkurrenzStrafe => "Die Konventionalstrafe übersteigt das Sechsfache des Nettomonatsentgelts."
  | .ausbildungNichtSchriftlich => "Der Ausbildungskostenrückersatz ist nicht schriftlich vereinbart."
  | .ausbildungNichtVorAusbildung => "Die Rückersatzvereinbarung wurde nicht vor der Ausbildung oder ohne die Höhe der Kosten geschlossen."
  | .ausbildungKeineAusbildungskosten => "Die Kosten sind keine Ausbildungskosten im Sinn des Gesetzes (Wertung)."
  | .ausbildungMinderjaehrig => "Die Vereinbarung wurde mit einer Minderjährigen ohne Zustimmung des gesetzlichen Vertreters geschlossen."
  | .ausbildungNichtAliquot => "Die Rückersatzverpflichtung ist nicht aliquot oder die Bindung länger als zulässig."
  | .allInOhneGrundgehalt => "Das Entgelt ist als Gesamtsumme vereinbart, ohne das Grundgehalt betragsmäßig anzuführen."
  | .urlaubUnterGesetz => "Der vereinbarte Urlaub ist kürzer als der gesetzliche."
  | .urlaubVerfall => "Der Urlaub verfällt vor Ablauf der gesetzlichen Verjährungsfrist."
  | .urlaubAbloese => "Für den Nichtverbrauch des Urlaubs sind Geld oder Vermögenswerte vorgesehen."
  | .normalarbeitszeitUeber => "Die Normalarbeitszeit übersteigt acht Stunden täglich oder vierzig Stunden wöchentlich."
  | .hoechstgrenzeUeber => "Die Höchstgrenzen der Arbeitszeit (zwölf Stunden täglich, 60 Stunden wöchentlich, 48 Stunden im Durchschnitt) sind überschritten."
  | .ueberstundenzuschlagZuNiedrig => "Der Überstundenzuschlag ist niedriger als 50 Prozent."
  | .ruhepauseFehlt => "Die Ruhepause bei mehr als sechs Stunden Arbeitszeit ist kürzer als gesetzlich vorgesehen."
  | .ruhezeitZuKurz => "Die tägliche oder wöchentliche Ruhezeit ist kürzer als gesetzlich vorgesehen."
  | .verfallsklausel => "Die Verfallsfrist für Entgeltansprüche ist nach der Wertung des Prüfers übermäßig kurz."
  | .dienstzettelUnvollstaendig => "Der Dienstzettel (der Vertrag) enthält nicht alle Pflichtangaben nach § 2 AVRAG."

/-- Die Zahlen zum Mangel (leer, wo es keine gibt). -/
def detail (v : Vertrag) : Mangel → String
  | .probezeitZuLang =>
      match v.probezeitMonate with
      | some m => s!"Vereinbart sind {m} Monate; höchstens ein Monat." ++
          (if v.art == .arbeiter then " Für Arbeiter nennt § 1158 Abs 2 ABGB keine Höchstdauer, sondern die Lösbarkeit im ersten Monat; die Prüfung wendet den Gedanken an (Lesart)."
           else " Zur Rechtsfolge einer längeren Vereinbarung wurde keine Entscheidung gelesen: Lesart, dass nur der erste Monat Probezeit ist.")
      | none => ""
  | .kuendigungsfristAG =>
      s!"Vereinbart ist {fristDauerText v.agFrist}; gesetzlich mindestens {fristDauerText (gesetzlicheAgFrist v.art.zuP4 0)} (steigt mit den Dienstjahren)."
  | .kuendigungsfristAN => s!"Vereinbart sind für die Arbeitnehmerin {fristDauerText v.anFrist} und für den Arbeitgeber {fristDauerText v.agFrist}; die Frist der Arbeitnehmerin darf höchstens sechs Monate betragen und nicht länger sein als die des Arbeitgebers."
  | .konkurrenzEntgeltgrenze =>
      match hbgFuer v with
      | some h => s!"Entgelt {euro v.entgeltCent}; die Grenze ist das {entgeltFaktor v.abschluss}fache der täglichen Höchstbeitragsgrundlage {euro h} des Jahres {v.abschluss.jahr}, also {euro (entgeltFaktor v.abschluss * h)}; das Entgelt muss sie übersteigen. Maßgeblich ist das Entgelt des letzten Monats."
      | none => ""
  | .konkurrenzUeberEinJahr =>
      match v.konkurrenz with
      | some k => s!"Vereinbart sind {k.dauerMonate} Monate; wirksam sind höchstens zwölf (RS0029953: im Übrigen teilnichtig)."
      | none => ""
  | .konkurrenzStrafe =>
      match v.konkurrenz with
      | some ⟨_, _, _, some s⟩ => s!"Vereinbart sind {euro s}; wirksam sind höchstens {euro (6 * v.nettoCent)} (das Sechsfache von {euro v.nettoCent})."
      | _ => ""
  | .ausbildungNichtAliquot =>
      match v.ausbildung with
      | some a => s!"Bindung {a.bindungMonate} Monate, aliquot vereinbart: {if a.aliquotVereinbart then "ja" else "nein"}; zulässig sind höchstens {hoechstBindungFuer v.abschluss a.besondererFall} Monate nach dem Ende der Ausbildung."
      | none => ""
  | .allInOhneGrundgehalt =>
      s!"Vereinbart ist eine Gesamtsumme von {euro v.entgeltCent} im Monat; geschuldet ist das Ist-Grundgehalt (Höhe nach dem üblichen Entgelt, nicht aus dem Vertrag zu entnehmen)."
  | .urlaubUnterGesetz => s!"Vereinbart sind {v.urlaubWerktage} Werktage; gesetzlich {jahresurlaubWerktage 0} Werktage (nach 25 Dienstjahren 36)."
  | .normalarbeitszeitUeber => s!"Vereinbart sind {v.arbeitszeit.normalTagStunden} Stunden täglich und {v.arbeitszeit.normalWocheStunden} Stunden wöchentlich."
  | .hoechstgrenzeUeber => s!"Vorgesehen sind bis zu {v.arbeitszeit.maxTagStunden} Stunden täglich, {v.arbeitszeit.maxWocheStunden} Stunden wöchentlich und {v.arbeitszeit.durchschnittWocheStunden} Stunden im Durchschnitt."
  | .ueberstundenzuschlagZuNiedrig => s!"Vereinbart sind {v.arbeitszeit.ueberstundenZuschlagProzent} Prozent."
  | .verfallsklausel =>
      match v.verfallMonate with
      | some m => s!"Vereinbart sind {m} Monate; die Schwelle des Prüfers (Wertung, keine Zahl des Gesetzes) liegt bei {v.wertungen.verfallSchwelleMonate} Monaten. Zulässig sind Verfallsklauseln, solange sie die Geltendmachung nicht ohne sachlichen Grund übermäßig erschweren (RS0016688); die Verjährung des Entgelts beträgt drei Jahre."
      | none => ""
  | .dienstzettelUnvollstaendig =>
      s!"Es fehlt: {String.intercalate ", " ((dienstzettelMaengel (dienstzettelP4 v)).map dienstzettelName)}."
  | _ => ""

/-- Eine Frist als Text. -/
def Frist.text (f : Frist) : String :=
  let ende := match f.ende with
    | some d => s!"; Ende (ohne Hemmung) am {datumText d}"
    | none => ""
  s!"Verjährung {f.stelle}: {f.jahre} Jahre, {f.beginn}{ende}"

/-- Der Befund als Text für Juristinnen und Juristen. -/
def Befund.text (v : Vertrag) (nr : Nat) (b : Befund) : String :=
  let kl := match b.nummer with
    | some n => s!"Klausel {n} ({b.klausel.name})"
    | none => s!"{b.klausel.name}"
  let rs := if b.rechtssaetze.isEmpty then "keiner gelesen"
    else String.intercalate "; " (b.rechtssaetze.map Rechtssatz.text)
  let folgeNorm := match b.rechtsfolgeNorm with
    | some n => s!" ({n.kurz}, {n.dokumentnummer})"
    | none => ""
  let fr := if b.fristen.isEmpty then "keine im Gesetz genannt"
    else String.intercalate " | " (b.fristen.map Frist.text)
  let d := detail v b.mangel
  String.intercalate "\n" <|
    [s!"[{nr}] {kl}: {b.mangel.titel}"] ++
    (if d = "" then [] else [s!"    Zahlen:       {d}"]) ++
    [s!"    Norm:         {b.norm.kurz} ({b.norm.dokumentnummer})",
     s!"    Rechtssatz:   {rs}",
     s!"    Rechtsfolge:  {b.rechtsfolge.text}{folgeNorm}",
     s!"    Frist:        {fr}"]

/-- Der Text eines Hinweises. -/
def Hinweis.text : Hinweis → String
  | .kollektivvertrag => "Kollektivverträge und Betriebsvereinbarungen stehen nicht im RIS und sind nicht geprüft; sie können günstigere Regeln enthalten oder vom Gesetz ermächtigt abweichen (etwa bei Arbeitszeit, Kündigung, Verfallsfristen). Arbeitskräfteüberlassung und Lehrlinge sind nicht geprüft."
  | .kuendigungsfristSteigt => "Die gesetzliche Kündigungsfrist des Arbeitgebers steigt mit den Dienstjahren (nach dem vollendeten zweiten, fünften, fünfzehnten und 25. Dienstjahr); eine feste Frist im Vertrag ist insoweit später zu kurz. Geprüft ist der Beginn."
  | .allInDeckungNichtGeprueft => "Ob die Gesamtsumme die tatsächlich geleisteten Überstunden und das Grundgehalt samt Zuschlägen deckt, ist nicht geprüft; was nicht gedeckt ist, ist zusätzlich zu bezahlen (Überstundenentgelt, § 10 AZG; zum Anspruch OGH RS0051431)."
  | .allInVorStichtag => "Die Pauschalentgeltvereinbarung ist vor dem 1. 1. 2016 geschlossen: § 2g AVRAG gilt dafür nicht (§ 19 Abs 1 Z 34 AVRAG); der Prüfer meldet keinen Mangel."
  | .dienstzettelAltesRecht => "Der Vertrag wurde vor dem 28. 3. 2024 geschlossen: § 2 Abs 2 bis 6 AVRAG gilt in der Fassung vor BGBl. I Nr. 11/2024 (§ 19 Abs 1 Z 57 AVRAG); die Dienstzettelangaben sind nicht geprüft."
  | .entgeltgrenzeUnbekannt => "Für das Jahr des Abschlusses wurde keine Höchstbeitragsgrundlage im RIS gelesen; die Entgeltgrenze der Konkurrenzklausel ist nicht prüfbar (das Modell rechnet mit null)."
  | .entgeltLetzterMonat => "Für die Entgeltgrenze zählt das Entgelt des letzten Monats des Arbeitsverhältnisses (§ 36 Abs 2 AngG, § 2c Abs 2 AVRAG), ohne Sonderzahlungen; die Prüfung nimmt das Entgelt des Vertrags und die Höchstbeitragsgrundlage des Abschlussjahres an (das Gesetz nennt das maßgebliche Jahr nicht)."
  | .fassungVor2015 => "Der Vertrag wurde vor dem 28. 12. 2015 geschlossen: Die Dokumentnummern sind die der Fassung vom 28. 12. 2015; ältere Fassungen wurden nicht gelesen."
  | .arbeitszeitHoechstgrenzeAlt => "Der Vertrag wurde vor dem 1. 9. 2018 geschlossen: Nach § 9 Abs 1 AZG in der damaligen Fassung (NOR40090338, NOR40188868, NOR40196088) galten zehn Stunden täglich und 50 Stunden wöchentlich. Die Prüfung rechnet mit den Grenzen von heute (zwölf und 60 Stunden), meldet eine Tagesarbeitszeit von 11 bis 12 Stunden also nicht."
  | .teilzeit => "Teilzeit: Regeln zur Mehrarbeit und zu Zuschlägen bei Teilzeit sind nicht geprüft."
  | .konkurrenzUnbilligOffen => "Ob die Konkurrenzklausel das Fortkommen unbillig erschwert (§ 36 Abs 1 Z 3 AngG, § 2c Abs 1 Z 3 AVRAG), ist eine Wertung und offen: Die Prüfung meldet weder einen Mangel noch die Wirksamkeit der Klausel und prüft die Konventionalstrafe (Abs 5) nicht; wird die Klausel als unbillig beurteilt, ist sie unwirksam, sonst gelten Dauer und Strafe."
  | .probezeitArbeiter => "Für Arbeiter sagt § 1158 Abs 2 ABGB nur, dass das Dienstverhältnis im ersten Monat jederzeit gelöst werden kann; eine ausdrückliche Höchstdauer wie in § 19 Abs 2 AngG steht dort nicht (Wortlaut)."

/-- Eine Befristung als Text. -/
def befristungText (v : Vertrag) : String :=
  match v.befristetBis with
  | some d => s!"befristet bis {datumText d}"
  | none => "unbefristet"

/-- **Der Prüfbericht.** `titel` nennt den Vertrag. -/
def bericht (titel : String) (v : Vertrag) : String :=
  let bs := befunde v
  let kopf :=
    [s!"PRÜFBERICHT: {titel}",
     s!"Abschluss: {datumText v.abschluss}, Beginn: {datumText v.beginn}, {if v.art == .angestellter then "Angestellte" else "Arbeiterin"}, {v.wochenstunden} Wochenstunden, {befristungText v}.",
     s!"Fassung der Normen: die am Abschlusstag geltende ({if ab2015 v.abschluss then "Abschluss ab dem 29. 12. 2015" else "Abschluss vor dem 29. 12. 2015, alte Rechtslage zu Konkurrenzklausel und Ausbildungskosten"}); die Dokumentnummer steht bei jedem Befund.",
     s!"Ergebnis: {if bs.isEmpty then "kein Mangel gefunden" else s!"{bs.length} Befunde"}."]
  let koerper := (bs.zipIdx).map fun (b, i) => Befund.text v (i + 1) b
  let hs := (hinweise v).map fun h => s!"Hinweis: {h.text}"
  String.intercalate "\n" (kopf ++ [""] ++ (koerper.map (· ++ "\n")) ++ hs ++
    ["Keine Rechtsauskunft. Die Wertungen (Unbilligkeit, Verfallsfrist, Gründe der Befristung) und die Zuordnung zum Geschäftszweig sind Parameter des Prüfers."])

/-! ## Abwärtsverträglichkeit: Prüfung 4 und die Einzelmodule -/

/-- Für Angestellte und Arbeiter ist die Art der Prüfung 4 nie ein freier Dienstnehmer. -/
theorem zuP4_art_ne (v : Vertrag) : (zuP4 v).art ≠ .freierDienstnehmer := by
  cases h : v.art <;> simp [zuP4, h, Art.zuP4]

/-- Die vier Klauselgruppen der Prüfung 4 als Aussage über die Mängel dieser Prüfung. -/
theorem kuend_ok (v : Vertrag) :
    kuendigungsvereinbarungZulaessig v.art.zuP4 0 v.agFrist v.anFrist v.agTermin v.erschwerungAnKuendigung = true
      ↔ kuendigungMaengel v = [] := by
  cases h : v.art <;> cases h3 : v.agFrist <;> cases h4 : v.anFrist <;> cases h5 : v.agTermin <;>
  cases h6 : v.erschwerungAnKuendigung <;>
  simp [kuendigungsvereinbarungZulaessig, kuendigungMaengel, Art.zuP4, h, h3, h4, h5, h6, List.append_eq_nil_iff,
    ite_eq_left_iff, gesetzlicheAgFrist, agKuendigungsfristRegulaer, decide_eq_true_eq] <;> (try simp only [FristDauer.inTagen]) <;> omega

theorem kette_ok (v : Vertrag) :
    kettenarbeitsvertragZulaessig v.anzahlBefristungen v.wertungen.kettenGruende = true
      ↔ kettenMaengel v = [] := by
  unfold kettenMaengel
  cases kettenarbeitsvertragZulaessig v.anzahlBefristungen v.wertungen.kettenGruende <;> simp

theorem urlaub_ok (v : Vertrag) :
    urlaubsklauselZulaessig 0 v.urlaubWerktage v.urlaubVerfall v.urlaubAbloese = true
      ↔ urlaubMaengel v = [] := by
  simp [urlaubsklauselZulaessig, urlaubMaengel, List.append_eq_nil_iff, ite_eq_left_iff, and_assoc]

theorem az_ok (v : Vertrag) :
    arbeitszeitZulaessig v.arbeitszeit = true ↔ arbeitszeitMaengel v = [] := by
  cases h1 : v.arbeitszeit.kvRuhezeitverkuerzung12Abs2 <;> cases h2 : v.arbeitszeit.pausenverkuerzung11Abs5 <;>
  cases h3 : v.arbeitszeit.andereVerteilungNormalarbeitszeit <;>
  simp [arbeitszeitZulaessig, arbeitszeitMaengel, List.append_eq_nil_iff, ite_eq_left_iff, h1, h2, h3] <;> omega

/-- **Abwärtsverträglichkeit zur Prüfung 4 (Stufe 2):** Die Prüfung 4 findet bei einem Vertrag genau dann keine
    Klausel mit Rechtsfolge, wenn diese Prüfung in den vier Gruppen Kündigung, Kette, Urlaub und Arbeitszeit
    keinen Mangel findet. Die Gesamtprüfung ist also nie milder als die Prüfung 4. -/
theorem abwaerts_p4_klauseln (v : Vertrag) :
    Pruefungen.Arbeitsvertrag.pruefeKlauselRechtsfolgen (zuP4 v) = [] ↔
      (kuendigungMaengel v = [] ∧ kettenMaengel v = [] ∧ urlaubMaengel v = [] ∧ arbeitszeitMaengel v = []) := by
  have e : Pruefungen.Arbeitsvertrag.pruefeKlauselRechtsfolgen (zuP4 v) =
      (if kuendigungsvereinbarungZulaessig v.art.zuP4 0 v.agFrist v.anFrist v.agTermin v.erschwerungAnKuendigung
        then [] else [.kuendigungsklauselUnwirksamGesetzGilt]) ++
      (if kettenarbeitsvertragZulaessig v.anzahlBefristungen v.wertungen.kettenGruende
        then [] else [.kettenbefristungUnwirksamGiltAlsUnbefristet]) ++
      (if urlaubsklauselZulaessig 0 v.urlaubWerktage v.urlaubVerfall v.urlaubAbloese
        then [] else [.urlaubsklauselUnwirksamUrlgGilt]) ++
      (if arbeitszeitZulaessig v.arbeitszeit then [] else [.arbeitszeitklauselUnwirksamAzgGilt]) := by
    unfold Pruefungen.Arbeitsvertrag.pruefeKlauselRechtsfolgen
    cases ha : v.art <;> simp [zuP4, Art.zuP4, ha] <;> rfl
  rw [e]
  simp only [List.append_eq_nil_iff, ite_eq_left_iff, ← kuend_ok, ← kette_ok, ← urlaub_ok, ← az_ok]
  simp [and_assoc]

/-- Ein zulässiger Vertrag besteht die Prüfung 4 (Stufe 2) ohne Befund. -/
theorem abwaerts_p4_zulaessig (v : Vertrag) (h : maengel v = []) :
    Pruefungen.Arbeitsvertrag.pruefeKlauselRechtsfolgen (zuP4 v) = [] := by
  rw [abwaerts_p4_klauseln]
  simp only [maengel, List.append_eq_nil_iff] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨_, hk⟩, hke⟩, _⟩, _⟩, _⟩, hur⟩, haz⟩, _⟩, _⟩ := h
  exact ⟨hk, hke, hur, haz⟩


/-- **Abwärtsverträglichkeit zur Prüfung 4 (Stufe 1):** Für Verträge ab dem 28. 3. 2024 meldet die Gesamtprüfung
    den Dienstzettel genau dann als unvollständig, wenn die Prüfung 4 es tut. -/
theorem abwaerts_p4_dienstzettel (v : Vertrag) (h : ab2024 v.abschluss = true) :
    dienstzettelMaengelV v = [] ↔
      Pruefungen.Arbeitsvertrag.pruefeDienstzettel (zuP4 v) = .vollstaendig := by
  unfold Pruefungen.Arbeitsvertrag.pruefeDienstzettel dienstzettelMaengelV
  simp only [h, Bool.true_and, zuP4]
  have key : ∀ l : List DienstzettelMangel,
      ((if (!l.isEmpty) = true then [Mangel.dienstzettelUnvollstaendig] else []) = [] ↔
        (if l.isEmpty = true then Pruefungen.Arbeitsvertrag.DienstzettelBefund.vollstaendig
          else Pruefungen.Arbeitsvertrag.DienstzettelBefund.unvollstaendigVertragBleibtWirksam l) =
          Pruefungen.Arbeitsvertrag.DienstzettelBefund.vollstaendig) := by
    intro l; cases l <;> simp
  cases ha : v.art <;> simp only [Art.zuP4] <;> exact key _

/-- Ohne Klausel mit Mangel gibt es keinen Mangel der Konkurrenzgruppe: Hilfssatz zu `konkMangel`. -/
theorem konkMangel_leer (r : Konkurrenzklausel.Ergebnis) : konkMangel r = [] ↔ r = .wirksam ∨ r = .offen := by
  cases r <;> simp [konkMangel]

/-- **Abwärtsverträglichkeit zu `AVRAG.Konkurrenzklausel`:** Für Vereinbarungen ab dem 29. 12. 2015 ist die
    Prüfung dieses Moduls die der Gesamtprüfung (`konkErgebnisV` ist `Konkurrenzklausel.pruefe`). -/
theorem abwaerts_konkurrenz_ergebnis (v : Vertrag) (k : Konkurrenz) (h : ab2015 v.abschluss = true) :
    konkErgebnisV v k = Konkurrenzklausel.pruefe ((hbgFuer v).getD 0) (klauselVon v k) := by
  have : entgeltFaktor v.abschluss = 20 := by simp [entgeltFaktor, h]
  simp only [konkErgebnisV, this]
  rfl

/-- Findet die Gesamtprüfung bei der Konkurrenzklausel keinen Mangel, so ist sie nach `AVRAG.Konkurrenzklausel`
    wirksam oder, wenn die Unbilligkeit offen ist, `offen` (Vereinbarung ab dem 29. 12. 2015); ist die Wirksamkeit nicht
    offen (`konkurrenzOffen`), ist sie wirksam (`abwaerts_konkurrenz_wirksam`). -/
theorem abwaerts_konkurrenz (v : Vertrag) (k : Konkurrenz) (h : ab2015 v.abschluss = true)
    (hk : v.konkurrenz = some k) (hm : konkurrenzMaengel v = []) :
    Konkurrenzklausel.pruefe ((hbgFuer v).getD 0) (klauselVon v k) = .wirksam ∨
    Konkurrenzklausel.pruefe ((hbgFuer v).getD 0) (klauselVon v k) = .offen := by
  rw [← abwaerts_konkurrenz_ergebnis v k h]
  simp only [konkurrenzMaengel, hk, List.append_eq_nil_iff] at hm
  exact (konkMangel_leer _).1 hm.1

/-- Findet die Gesamtprüfung keinen Mangel und ist die Wirksamkeit nicht offen, so ist die Klausel nach
    `AVRAG.Konkurrenzklausel` wirksam (Vereinbarung ab dem 29. 12. 2015). -/
theorem abwaerts_konkurrenz_wirksam (v : Vertrag) (k : Konkurrenz) (h : ab2015 v.abschluss = true)
    (hk : v.konkurrenz = some k) (hm : konkurrenzMaengel v = []) (ho : konkurrenzOffen v = false) :
    Konkurrenzklausel.pruefe ((hbgFuer v).getD 0) (klauselVon v k) = .wirksam := by
  rcases abwaerts_konkurrenz v k h hk hm with hw | hw
  · exact hw
  · exfalso
    rw [← abwaerts_konkurrenz_ergebnis v k h] at hw
    simp [konkurrenzOffen, hk, hw] at ho

/-- **Abwärtsverträglichkeit zu `AVRAG.Ausbildungskosten`:** Für Vereinbarungen ab dem 29. 12. 2015 hat die
    Vereinbarung genau dann keinen Grund der Unwirksamkeit, wenn das Modul bei einer Kündigung des Arbeitnehmers
    nach null Monaten einen Betrag ergibt. -/
theorem abwaerts_ausbildung (abschluss : Datum) (a : Ausbildungskosten.Vereinbarung)
    (h : ab2015 abschluss = true) :
    ausbildungGrund abschluss a = none ↔
      ∃ c, Ausbildungskosten.rueckersatz a .kuendigungDurchAN 0 = .betrag c := by
  have hb : hoechstBindungFuer abschluss a.besondererFall = Ausbildungskosten.hoechstBindung a.besondererFall := by
    simp [hoechstBindungFuer, h]
  unfold ausbildungGrund Ausbildungskosten.rueckersatz
  rw [hb]
  repeat' split
  all_goals simp_all [Ausbildungskosten.endeSchliesstAus]
  all_goals omega

/-! ## Stichtage -/

/-- **Stichtagssatz Konkurrenzklausel:** Liegt das Monatsentgelt über siebzehn und höchstens bei zwanzig Mal der
    täglichen Höchstbeitragsgrundlage, so ist die Klausel eines volljährigen Arbeitnehmers wegen der Entgeltgrenze
    mangelhaft genau dann, wenn der Vertrag am oder nach dem 29. 12. 2015 abgeschlossen wurde. -/
theorem stichtag_konkurrenz_entgelt {g : Nat} (v : Vertrag) (k : Konkurrenz) (hk : v.konkurrenz = some k)
    (hmj : v.minderjaehrig = false) (hg : hbgFuer v = some g)
    (h1 : 17 * g < v.entgeltCent) (h2 : v.entgeltCent ≤ 20 * g) :
    Mangel.konkurrenzEntgeltgrenze ∈ konkurrenzMaengel v ↔ ab2015 v.abschluss = true := by
  have hs : ∀ r, Mangel.konkurrenzEntgeltgrenze ∈ konkMangel r ↔ r = .unwirksamEntgeltgrenze := by
    intro r; cases r <;> simp [konkMangel]
  simp only [konkurrenzMaengel, hk, List.mem_append, hs]
  have hx : Mangel.konkurrenzEntgeltgrenze ∉ (if strafeZuHoch v k = true then [Mangel.konkurrenzStrafe] else []) := by
    split <;> simp
  simp only [hx, or_false]
  by_cases h : ab2015 v.abschluss = true
  · simp only [h, iff_true, konkErgebnisV, entgeltFaktor, klauselVon, hmj, hg, konkErgebnis, ite_true, Option.getD_some]
    simp [h2]
  · simp only [h, konkErgebnisV, entgeltFaktor, klauselVon, hmj, hg, konkErgebnis, Option.getD_some]
    simp [Bool.not_eq_true] at h
    have hn : ¬ v.entgeltCent ≤ 17 * g := by omega
    simp [hn]
    repeat' split
    all_goals (intro hh; cases hh)

/-- **Stichtagssatz Ausbildungsbindung:** Eine aliquote Bindung von 49 bis 60 Monaten ist bei Abschluss am
    28. 12. 2015 zulässig und bei Abschluss am 29. 12. 2015 nicht mehr (vier statt fünf Jahre). -/
theorem stichtag_ausbildung_bindung (a : Ausbildungskosten.Vereinbarung) (hs : a.schriftlich = true)
    (hv : a.vorAusbildungMitHoehe = true) (hka : a.ausbildungskosten = true)
    (hmin : (a.minderjaehrig && !a.zustimmungVertreter) = false) (hal : a.aliquotVereinbart = true)
    (hnb : a.besondererFall = false) (hlo : 48 < a.bindungMonate) (hhi : a.bindungMonate ≤ 60) :
    ausbildungGrund ⟨2015, 12, 28⟩ a = none ∧ ausbildungGrund ⟨2015, 12, 29⟩ a = some .nichtAliquot := by
  have e1 : ab2015 ⟨2015, 12, 28⟩ = false := by decide
  have e2 : ab2015 ⟨2015, 12, 29⟩ = true := by decide
  constructor
  · simp [ausbildungGrund, hoechstBindungFuer, e1, hs, hv, hka, hmin, hal, hnb]
    omega
  · simp [ausbildungGrund, hoechstBindungFuer, e2, Ausbildungskosten.hoechstBindung, hs, hv, hka, hmin, hal, hnb]
    omega

/-- **Stichtagssatz Pauschalentgelt (§ 2g AVRAG):** Eine Gesamtsumme ohne betragsmäßig ausgewiesenes Grundgehalt
    ist mangelhaft genau dann, wenn der Vertrag am oder nach dem 1. 1. 2016 abgeschlossen wurde. -/
theorem stichtag_allin (v : Vertrag) (h1 : v.allIn = true) (h2 : v.grundgehaltCent = none) :
    allInMaengel v ≠ [] ↔ ab2016 v.abschluss = true := by
  simp [allInMaengel, h1, h2]


/-! ## Monotonie beim Ersetzen -/

/-- Der Dienstzettel, den `ersetze` einsetzt: der vollständige Muster-Dienstzettel, mit Ende der Befristung. -/
def dienstzettelErsatz : DienstzettelInhalt :=
  { Pruefungen.Arbeitsvertrag.musterDienstzettel with z4EndeBeiBefristung := true }

/-- Die Ersatzklausel je Klauselart: die zulässige Fassung (kürzere Probezeit, gesetzliche Fristen, höchstens
    eine Befristung, keine Konkurrenzklausel, keine Ausbildungsvereinbarung, kein Pauschalentgelt, gesetzliches
    Urlaubsausmaß ohne Verfall und Ablöse, das Arbeitszeitmuster, keine Verfallsfrist, voller Dienstzettel). -/
def ersetze (k : Klauselart) (v : Vertrag) : Vertrag :=
  match k with
  | .probezeit => { v with probezeitMonate := v.probezeitMonate.map (fun m => min m 1) }
  | .kuendigung =>
    { v with agFrist := gesetzlicheAgFrist v.art.zuP4 0, anFrist := .monate 1, agTermin := .monatsletzter,
             erschwerungAnKuendigung := false }
  | .befristung => { v with anzahlBefristungen := min v.anzahlBefristungen 1 }
  | .konkurrenz => { v with konkurrenz := none }
  | .ausbildung => { v with ausbildung := none }
  | .entgelt => { v with allIn := false }
  | .urlaub => { v with urlaubWerktage := max v.urlaubWerktage 30, urlaubVerfall := false, urlaubAbloese := false }
  | .arbeitszeit => { v with arbeitszeit := Pruefungen.Arbeitsvertrag.musterArbeitszeit }
  | .verfall => { v with verfallMonate := none }
  | .dienstzettel => { v with dienstzettel := dienstzettelErsatz }

/-- Eine Gruppe, die `ersetze` nicht anfasst, bleibt gleich: jeder Mangel danach war schon da. -/
theorem ersetze_probezeit (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ probezeitMaengel (ersetze k v), m ∈ probezeitMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · cases hp : v.probezeitMonate <;> simp [probezeitMaengel, ersetze, hp] at hm ⊢
    exact absurd hm.1 (by omega)

theorem ersetze_kuendigung (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ kuendigungMaengel (ersetze k v), m ∈ kuendigungMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · have : kuendigungMaengel (ersetze .kuendigung v) = [] := by
      rw [← kuend_ok]
      cases h : v.art <;> simp [ersetze, kuendigungsvereinbarungZulaessig, Art.zuP4, h, gesetzlicheAgFrist,
        agKuendigungsfristRegulaer, FristDauer.inTagen]
    rw [this] at hm; cases hm

theorem ersetze_ketten (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ kettenMaengel (ersetze k v), m ∈ kettenMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · have : kettenMaengel (ersetze .befristung v) = [] := by
      rw [← kette_ok]
      simp [ersetze, kettenarbeitsvertragZulaessig]
      left; exact decide_eq_true (Nat.min_le_right _ _)
    rw [this] at hm; cases hm

theorem ersetze_konkurrenz (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ konkurrenzMaengel (ersetze k v), m ∈ konkurrenzMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · simp [konkurrenzMaengel, ersetze] at hm

theorem ersetze_ausbildung (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ ausbildungMaengel (ersetze k v), m ∈ ausbildungMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · simp [ausbildungMaengel, ersetze] at hm

theorem ersetze_allin (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ allInMaengel (ersetze k v), m ∈ allInMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · simp [allInMaengel, ersetze] at hm

theorem ersetze_urlaub (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ urlaubMaengel (ersetze k v), m ∈ urlaubMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · have : urlaubMaengel (ersetze .urlaub v) = [] := by
      rw [← urlaub_ok]
      simp [ersetze, urlaubsklauselZulaessig, jahresurlaubWerktage]
      omega
    rw [this] at hm; cases hm

theorem ersetze_arbeitszeit (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ arbeitszeitMaengel (ersetze k v), m ∈ arbeitszeitMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · have : arbeitszeitMaengel (ersetze .arbeitszeit v) = [] := by
      have hz : arbeitszeitZulaessig Pruefungen.Arbeitsvertrag.musterArbeitszeit = true := by decide
      exact (az_ok (ersetze .arbeitszeit v)).1 hz
    rw [this] at hm; cases hm

theorem ersetze_verfall (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ verfallMaengel (ersetze k v), m ∈ verfallMaengel v := by
  intro m hm
  cases k <;> first | exact hm | skip
  · simp [verfallMaengel, ersetze] at hm

theorem ersetze_dienstzettel (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ dienstzettelMaengelV (ersetze k v), m ∈ dienstzettelMaengelV v := by
  intro m hm
  cases k
  · -- Probezeit: die Angabe `probezeitVereinbart` bleibt gleich
    have e : dienstzettelP4 (ersetze .probezeit v) = dienstzettelP4 v := by
      simp [dienstzettelP4, ersetze]
    have e2 : dienstzettelMaengelV (ersetze .probezeit v) = dienstzettelMaengelV v := by
      unfold dienstzettelMaengelV; rw [e]; rfl
    rw [e2] at hm; exact hm
  · exact hm
  · exact hm
  · exact hm
  · exact hm
  · exact hm
  · exact hm
  · exact hm
  · exact hm
  · -- Dienstzettel ersetzt
    by_cases hg : v.grundgehaltCent.isSome = true
    · exfalso
      have e : dienstzettelMaengel (dienstzettelP4 (ersetze .dienstzettel v)) = [] := by
        simp only [dienstzettelP4, ersetze, dienstzettelErsatz, hg, Bool.and_true,
          Pruefungen.Arbeitsvertrag.musterDienstzettel]
        cases v.befristetBis.isSome <;> cases v.probezeitMonate.isSome <;> simp [dienstzettelMaengel]
      unfold dienstzettelMaengelV at hm
      rw [e] at hm
      simp at hm
    · have hf : v.grundgehaltCent.isSome = false := by simpa using hg
      have h9 : (dienstzettelP4 v).z9GrundgehaltBetragsmaessig = false := by
        simp [dienstzettelP4, hf]
      have hmem := grundgehalt_nie_nur_verweis _ h9
      have hne : (dienstzettelMaengel (dienstzettelP4 v)).isEmpty = false := by
        cases hl : dienstzettelMaengel (dienstzettelP4 v) with
        | nil => rw [hl] at hmem; cases hmem
        | cons _ _ => rfl
      have hab : ab2024 (ersetze .dienstzettel v).abschluss = ab2024 v.abschluss := rfl
      unfold dienstzettelMaengelV at hm ⊢
      rw [hab] at hm
      cases h24 : ab2024 v.abschluss
      · simp [h24] at hm
      · simp only [h24, hne, Bool.true_and, Bool.not_false] at hm ⊢
        have h1 : m ∈ [Mangel.dienstzettelUnvollstaendig] := by
          split at hm
          · exact hm
          · simp at hm
        simpa using h1

/-- **Monotonie:** Wer eine Klausel durch die Ersatzklausel von `ersetze` ersetzt, bekommt nie einen Mangel dazu,
    der vorher nicht schon da war. Bewiesen gruppenweise, nicht durch Durchrechnen: jede Gruppe, die `ersetze`
    nicht anfasst, bleibt gleich; die ersetzte Gruppe hat entweder keinen Mangel mehr oder nur solche, die schon da
    waren. -/
theorem ersetze_monoton (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ maengel (ersetze k v), m ∈ maengel v := by
  intro m hm
  rw [mem_maengel] at hm ⊢
  rcases hm with h | h | h | h | h | h | h | h | h | h
  · exact Or.inl (ersetze_probezeit k v m h)
  · exact Or.inr (Or.inl (ersetze_kuendigung k v m h))
  · exact Or.inr (Or.inr (Or.inl (ersetze_ketten k v m h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (ersetze_konkurrenz k v m h))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (ersetze_ausbildung k v m h)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (ersetze_allin k v m h))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (ersetze_urlaub k v m h)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (ersetze_arbeitszeit k v m h))))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (ersetze_verfall k v m h)))))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (ersetze_dienstzettel k v m h)))))))))


/-! ## Das erfundene Vertragsformular -/

/-- Die Klauselnummern des Formulars. -/
def formularNummern : List (Klauselart × Nat) :=
  [(.probezeit, 2), (.kuendigung, 3), (.konkurrenz, 5), (.ausbildung, 6), (.entgelt, 7), (.urlaub, 8),
   (.arbeitszeit, 10), (.verfall, 11)]

/-- Die Arbeitszeitklausel des Formulars: bis zu 13 Stunden täglich und nur 25 Prozent Zuschlag. -/
def arbeitszeitFormular : ArbeitszeitModell :=
  { Pruefungen.Arbeitsvertrag.musterArbeitszeit with maxTagStunden := 13, ueberstundenZuschlagProzent := 25 }

/-- Der Dienstzettel des Formulars: ohne Hinweis auf das Kündigungsverfahren und ohne Sozialversicherungsträger. -/
def dienstzettelFormular : DienstzettelInhalt :=
  { Pruefungen.Arbeitsvertrag.musterDienstzettel with
    z5KuendigungUndVerfahren := false, z13SvTraegerUndBvKasse := false }

/-- Die Ausbildungsvereinbarung des Formulars: Kurs für 6 000 Euro, 60 Monate Bindung, volle Rückzahlung. -/
def ausbildungFormular : Ausbildungskosten.Vereinbarung :=
  { schriftlich := true, vorAusbildungMitHoehe := true, ausbildungskosten := true, minderjaehrig := false
    zustimmungVertreter := false, aliquotVereinbart := false, bindungMonate := 60, besondererFall := false
    kosten := 600000, freigestellt := false, fortgezahltesEntgelt := 0 }

/-- **Das Formular mit Mängeln:** Die Nordlicht Handels GmbH (erfunden) stellt am 2. Februar 2026 eine
    Angestellte zum 1. März 2026 an; ein Formular mit neun Klauseln mit Feld im Wert (Nummern 1 bis 3, 5 bis 8, 10 und 11;
    die harmlosen Klauseln 4, 9, 12, 13 und 14 des ursprünglichen Formulars haben kein Feld), acht davon mangelhaft. -/
def beispielVertrag : Vertrag :=
  { abschluss := ⟨2026, 2, 2⟩
    beginn := ⟨2026, 3, 1⟩
    art := .angestellter
    entgeltCent := 520000
    nettoCent := 340000
    grundgehaltCent := none
    allIn := true
    probezeitMonate := some 3
    agFrist := .wochen 4
    anFrist := .monate 3
    agTermin := .fuenfzehnterOderLetzter
    erschwerungAnKuendigung := true
    konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 24, strafeCent := some 4080000, unbilligeErschwerung := .nein }
    ausbildung := some ausbildungFormular
    urlaubWerktage := 25
    urlaubVerfall := true
    urlaubAbloese := true
    arbeitszeit := arbeitszeitFormular
    verfallMonate := some 2
    dienstzettel := dienstzettelFormular
    nummern := formularNummern }

/-- Eine Monatszahl mit richtiger Einzahl oder Mehrzahl („1 Monat“, „24 Monate“). -/
def monateText (n : Nat) : String := s!"{n} {if n == 1 then "Monat" else "Monate"}"

/-- Eine Frist als Text für den Dokumenttext, mit richtiger Einzahl („1 Woche“, „1 Monat“); der Prüfbericht verwendet
    `fristDauerText` unverändert. -/
def fristDauerFormText : FristDauer → String
  | .wochen n => s!"{n} {if n == 1 then "Woche" else "Wochen"}"
  | .monate n => monateText n

/-- Ein Datum mit ausgeschriebenem Monat (österreichisch „4. Jänner 2016“, „2. Februar 2026“). -/
def datumTextLang (d : Datum) : String :=
  let monate := ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober",
    "November", "Dezember"]
  let monat := if 1 ≤ d.monat then (monate[d.monat - 1]?).getD (toString d.monat) else toString d.monat
  s!"{d.tag}. {monat} {d.jahr}"

/-- Eine Wertung als Text (`ja`, `nein`, `offen`). -/
def wertungText : Grundlagen.Wertung.Wertung → String
  | .ja => "ja"
  | .nein => "nein"
  | .offen => "offen"

/-- Der Kündigungstermin des Arbeitgebers als Text. -/
def terminText : Kuendigungstermin → String
  | .quartalsende => "Quartalsende"
  | .fuenfzehnterOderLetzter => "15. oder Letzten eines Monats"
  | .monatsletzter => "Monatsletzten"
  | .jederTag => "jeden Tag"

/-- Einordnung der Konkurrenzklausel für den Dokumenttext, abgeleitet mit derselben Funktion `konkErgebnisV`
    wie `konkurrenzOffen` und `konkurrenzMaengel`. -/
inductive KonkurrenzStatus where
  /-- Keine Konkurrenzklausel vereinbart. -/
  | keine
  /-- Konkurrenzklausel vereinbart, Unbilligkeitswertung nach § 36 Abs 1 Z 3 AngG / § 2c Abs 1 Z 3 AVRAG offen. -/
  | offen
  /-- Konkurrenzklausel vereinbart und im Modell entschieden (wirksam, gekürzt oder unwirksam). -/
  | entschieden
  deriving DecidableEq, Repr

/-- Die Einordnung der Konkurrenzklausel aus `konkErgebnisV`. -/
def konkurrenzStatus (v : Vertrag) : KonkurrenzStatus :=
  match v.konkurrenz with
  | none => .keine
  | some k => if konkErgebnisV v k == .offen then .offen else .entschieden

/-- Text und Prüfer ordnen die offene Konkurrenzklausel gleich ein. -/
theorem konkurrenzStatus_offen (v : Vertrag) :
    (konkurrenzStatus v == .offen) = konkurrenzOffen v := by
  unfold konkurrenzStatus konkurrenzOffen
  cases h : v.konkurrenz with
  | none => rfl
  | some k =>
      cases hc : konkErgebnisV v k <;> simp [hc]

/-- Das Formular als Text, erzeugt direkt aus den Feldern von `Vertrag` (Issue #903). Jedes Feld, das die Prüfung
    liest, kommt im Text vor; die Konkurrenzklausel verwendet dieselbe Einordnung wie `konkurrenzOffen`
    (`konkurrenzStatus_offen`). -/
def formularText (titel : String) (v : Vertrag) : String :=
  let artText := if v.art == .angestellter then "Angestellte" else "Arbeiterin"
  let befrText :=
    match v.befristetBis with
    | none => "unbefristet"
    | some d =>
        s!"befristet bis {datumTextLang d} ({v.anzahlBefristungen} {if v.anzahlBefristungen == 1 then "Befristung" else "Befristungen"}, besondere Gründe für Kette: {if v.wertungen.kettenGruende then "ja" else "nein"})"
  let probeText :=
    match v.probezeitMonate with
    | none => "keine Probezeit vereinbart."
    | some m => s!"{monateText m} (beiderseits jederzeit lösbar)."
  let kuendErschw :=
    if v.erschwerungAnKuendigung then "kündigt die Arbeitnehmerin, ist die Kündigung wirtschaftlich erschwert (Vertragsstrafe/Kautionsverfall)."
    else "keine wirtschaftliche Erschwerung der Arbeitnehmerkündigung."
  let konkText :=
    match v.konkurrenz with
    | none => "keine Konkurrenzklausel vereinbart."
    | some k =>
        let strafe := match k.strafeCent with | some s => s!"Konventionalstrafe {euro s}" | none => "keine Konventionalstrafe"
        let status := match konkurrenzStatus v with
          | .offen => " (Prüfstatus: offen)"
          | _ => ""
        s!"{monateText k.dauerMonate} nach Ende des Arbeitsverhältnisses, im Geschäftszweig ({if k.imGeschaeftszweig then "ja" else "nein"}), unbillige Erschwerung ({wertungText k.unbilligeErschwerung}), {strafe}{status}."
  let ausbText :=
    match v.ausbildung with
    | none => "keine Ausbildungskostenrückersatzklausel vereinbart."
    | some a =>
        s!"Kosten {euro a.kosten}, Bindung {monateText a.bindungMonate} (schriftlich: {if a.schriftlich then "ja" else "nein"}, vor Ausbildung mit Höhe: {if a.vorAusbildungMitHoehe then "ja" else "nein"}, Ausbildungskosten: {if a.ausbildungskosten then "ja" else "nein"}, minderjährig: {if a.minderjaehrig then "ja" else "nein"}, Zustimmung Vertreter: {if a.zustimmungVertreter then "ja" else "nein"}, aliquot: {if a.aliquotVereinbart then "ja" else "nein"}, besonderer Fall: {if a.besondererFall then "ja" else "nein"}, freigestellt: {if a.freigestellt then "ja" else "nein"}, fortgezahltes Entgelt {euro a.fortgezahltesEntgelt})."
  let grundgehaltText :=
    match v.grundgehaltCent with
    | some g => s!"Grundgehalt betragsmäßig ausgewiesen: {euro g}"
    | none => "Grundgehalt nicht betragsmäßig ausgewiesen"
  let allInText := if v.allIn then "Pauschalentgelt (All-in)" else "kein Pauschalentgelt (kein All-in)"
  let az := v.arbeitszeit
  let verfallText :=
    match v.verfallMonate with
    | none => "keine Verfallsklausel vereinbart (gesetzliche Verjährung gilt)."
    | some m =>
        s!"{monateText m} (Prüferschwelle {monateText v.wertungen.verfallSchwelleMonate}, sachlicher Grund: {if v.wertungen.verfallSachlich then "ja" else "nein"})."
  let dzFehlen := dienstzettelMaengel (dienstzettelP4 v)
  let dzText :=
    if dzFehlen.isEmpty then "alle Pflichtangaben nach § 2 AVRAG vorhanden."
    else (if dzFehlen.length == 1 then "es fehlt 1 Pflichtangabe nach § 2 AVRAG: "
          else s!"es fehlen {dzFehlen.length} Pflichtangaben nach § 2 AVRAG: ") ++
         String.intercalate ", " (dzFehlen.map dienstzettelName) ++ "."
  String.intercalate "\n"
    [s!"ARBEITSVERTRAG ({titel}, am {datumTextLang v.abschluss})",
     s!"1. Parteien: Arbeitgeberin und {artText} (minderjährig bei Abschluss: {if v.minderjaehrig then "ja" else "nein"}); Beginn {datumTextLang v.beginn}, {befrText}, {v.wochenstunden} Wochenstunden.",
     s!"2. Probezeit: {probeText}",
     s!"3. Kündigung: Arbeitgeberin {fristDauerFormText v.agFrist} zum {terminText v.agTermin}, Arbeitnehmerin {fristDauerFormText v.anFrist}; {kuendErschw}",
     s!"5. Konkurrenz: {konkText}",
     s!"6. Ausbildung: {ausbText}",
     s!"7. Entgelt: {euro v.entgeltCent} brutto ({euro v.nettoCent} netto) im Monat; {allInText}; {grundgehaltText}.",
     s!"8. Urlaub: {v.urlaubWerktage} Werktage im Jahr; Verfallsklausel vor Verjährung: {if v.urlaubVerfall then "ja" else "nein"}; Ablöse in Geld: {if v.urlaubAbloese then "ja" else "nein"}.",
     s!"10. Arbeitszeit: Normalarbeitszeit {az.normalTagStunden} h/Tag, {az.normalWocheStunden} h/Woche (andere Verteilung: {if az.andereVerteilungNormalarbeitszeit then "ja" else "nein"}); Höchstgrenzen {az.maxTagStunden} h/Tag, {az.maxWocheStunden} h/Woche, {az.durchschnittWocheStunden} h im Durchschnitt; Überstundenzuschlag {az.ueberstundenZuschlagProzent} %; Ruhepause {az.ruhepauseMinuten} min (Verkürzung § 11 Abs 5: {if az.pausenverkuerzung11Abs5 then "ja" else "nein"}); tägliche Ruhezeit {az.taeglicheRuhezeitStunden} h (KV-Verkürzung § 12 Abs 2: {if az.kvRuhezeitverkuerzung12Abs2 then "ja" else "nein"}); Wochenruhe {az.wochenruheStunden} h.",
     s!"11. Verfall: {verfallText}",
     s!"Dienstzettel (§ 2 AVRAG): {dzText}"]

/-- Ein Dokumenttext mit Überschrift für die Ausgabe, die nur der Schnappschuss prüft (nicht die Webseite). -/
def zusatzText (titel : String) (v : Vertrag) : String :=
  s!"ZUSATZ-SCHNAPPSCHUSS: {titel}\n{formularText titel v}"

/-- **Der zulässige Mustervertrag:** gleicher Sachverhalt, aber Probezeit ein Monat, gesetzliche Fristen, Konkurrenzklausel
    für ein Jahr mit Strafe unter dem Sechsfachen, aliquote Ausbildungsvereinbarung, ausgewiesenes Grundgehalt. -/
def musterVertrag : Vertrag :=
  { abschluss := ⟨2026, 2, 2⟩
    beginn := ⟨2026, 3, 1⟩
    art := .angestellter
    entgeltCent := 520000
    nettoCent := 340000
    grundgehaltCent := some 440000
    probezeitMonate := some 1
    agFrist := .wochen 6
    anFrist := .monate 1
    agTermin := .monatsletzter
    konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, strafeCent := some 2000000, unbilligeErschwerung := .nein }
    ausbildung := some { ausbildungFormular with aliquotVereinbart := true, bindungMonate := 36 }
    urlaubWerktage := 30
    arbeitszeit := Pruefungen.Arbeitsvertrag.musterArbeitszeit
    verfallMonate := some 6
    dienstzettel := Pruefungen.Arbeitsvertrag.musterDienstzettel
    nummern := formularNummern }

/-- Das Formular mit dem Abschlusstag 28. Dezember 2015 und Beginn am 4. Jänner 2016 (alte Rechtslage). -/
def beispielAlt : Vertrag :=
  { beispielVertrag with abschluss := ⟨2015, 12, 28⟩, beginn := ⟨2016, 1, 4⟩ }

/-! ## Sätze an den Beispielen -/

/-- Ein Vertrag steht als zulässig fest genau dann, wenn die Gesamtprüfung keinen Mangel findet und die Wirksamkeit der
    Konkurrenzklausel nicht offen ist. -/
theorem zulaessig_iff (v : Vertrag) : zulaessigFeststehend v = true ↔ maengel v = [] ∧ konkurrenzOffen v = false := by
  simp [zulaessigFeststehend]

/-- **Beispiel (offene Unbilligkeit, AP 209c):** Ist die Unbilligkeit der Konkurrenzklausel offen, meldet die Prüfung keinen
    Mangel, aber den Hinweis `konkurrenzUnbilligOffen`, und der Vertrag steht nicht als zulässig fest. Mit `nein` steht
    er als zulässig fest (ohne Hinweis), mit `ja` meldet die Prüfung den Mangel `konkurrenzUnbillig`; ein feststehender
    Mangel (Entgeltgrenze) schlägt die offene Wertung (kein Hinweis). Bei offener Unbilligkeit wird die Konventionalstrafe nicht
    geprüft (auch eine zu hohe Strafe ergibt keinen Mangel, nur den Hinweis); mit `nein` ergibt dieselbe Strafe den Mangel
    `konkurrenzStrafe`. Ein Vertrag ohne Konkurrenzklausel steht als zulässig fest, ohne den Hinweis. -/
theorem konkurrenz_unbilligkeit_offen :
    let mitWertung (w : Grundlagen.Wertung.Wertung) : Vertrag :=
      { musterVertrag with
        konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, strafeCent := some 2000000, unbilligeErschwerung := w } }
    maengel (mitWertung .offen) = [] ∧ Hinweis.konkurrenzUnbilligOffen ∈ hinweise (mitWertung .offen) ∧
    zulaessigFeststehend (mitWertung .offen) = false ∧
    maengel (mitWertung .nein) = [] ∧ Hinweis.konkurrenzUnbilligOffen ∉ hinweise (mitWertung .nein) ∧
    zulaessigFeststehend (mitWertung .nein) = true ∧
    maengel (mitWertung .ja) = [.konkurrenzUnbillig] ∧ Hinweis.konkurrenzUnbilligOffen ∉ hinweise (mitWertung .ja) ∧
    zulaessigFeststehend (mitWertung .ja) = false ∧
    Hinweis.konkurrenzUnbilligOffen ∉ hinweise { mitWertung .offen with entgeltCent := 400000 } ∧
    maengel { mitWertung .offen with entgeltCent := 400000 } = [.konkurrenzEntgeltgrenze] ∧
    maengel { musterVertrag with
      konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, strafeCent := some 4080000, unbilligeErschwerung := .offen } } = [] ∧
    Hinweis.konkurrenzUnbilligOffen ∈ hinweise { musterVertrag with
      konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, strafeCent := some 4080000, unbilligeErschwerung := .offen } } ∧
    maengel { musterVertrag with
      konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, strafeCent := some 4080000, unbilligeErschwerung := .nein } } =
        [.konkurrenzStrafe] ∧
    zulaessigFeststehend { musterVertrag with konkurrenz := none } = true ∧
    Hinweis.konkurrenzUnbilligOffen ∉ hinweise { musterVertrag with konkurrenz := none } := by
  decide

/-- **Beispiel (Geschäftszweig, AP 209c Gruppe 8):** Die Zuordnung der Beschränkung zum Geschäftszweig (`imGeschaeftszweig`, § 36
    Abs 1 Z 2 AngG) ist eine Tatsache und ein Pflichtfeld. Reicht die Beschränkung über den Geschäftszweig des Arbeitgebers
    hinaus (`false`), meldet die Prüfung den Mangel `konkurrenzGeschaeftszweig`, auch bei offener Unbilligkeit (der feststehende
    Mangel schlägt die offene Wertung: dann kein Hinweis) und der Vertrag steht nicht als zulässig fest; bleibt sie im
    Geschäftszweig (`true`), gibt es keinen Mangel. -/
theorem konkurrenz_geschaeftszweig_beispiele :
    let mitZweig (b : Bool) (w : Grundlagen.Wertung.Wertung) : Vertrag :=
      { musterVertrag with
        konkurrenz := some { imGeschaeftszweig := b, dauerMonate := 12, strafeCent := some 2000000, unbilligeErschwerung := w } }
    maengel (mitZweig false .nein) = [.konkurrenzGeschaeftszweig] ∧
    maengel (mitZweig false .offen) = [.konkurrenzGeschaeftszweig] ∧
    Hinweis.konkurrenzUnbilligOffen ∉ hinweise (mitZweig false .offen) ∧
    zulaessigFeststehend (mitZweig false .nein) = false ∧
    maengel (mitZweig true .nein) = [] ∧ zulaessigFeststehend (mitZweig true .nein) = true := by
  decide

/-- **Frage:** Besteht der Mustervertrag die Prüfung ohne Befund?
    **Antwort:** Ja; auch bei einem Arbeiter statt einer Angestellten (die Normen wechseln, die Zahlen nicht). -/
theorem muster_ohne_befund :
    maengel musterVertrag = [] ∧ maengel { musterVertrag with art := .arbeiter } = [] := by
  decide

/-- Der Beispielvertrag hat genau diese fünfzehn Mängel, aus acht der neun Klauseln des Formulars (mit Feld im Wert) und
    aus dem Dienstzettel (der Dienstzettel ist keine Klausel des Formulars). -/
theorem beispiel_maengel :
    maengel beispielVertrag =
      [.probezeitZuLang, .kuendigungsfristAG, .kuendigungsfristAN, .kuendigungErschwert, .konkurrenzUeberEinJahr,
       .konkurrenzStrafe, .ausbildungNichtAliquot, .allInOhneGrundgehalt, .urlaubUnterGesetz, .urlaubVerfall,
       .urlaubAbloese, .hoechstgrenzeUeber, .ueberstundenzuschlagZuNiedrig, .verfallsklausel,
       .dienstzettelUnvollstaendig] := by
  decide

/-- Mit dem Abschlusstag 28. 12. 2015 entfallen drei Mängel (die Deckelung der Konventionalstrafe, § 2g AVRAG und
    der Dienstzettel nach der Fassung ab 2024); die Bindung von 60 Monaten ist dann zulässig, die fehlende
    Aliquotierung bleibt ein Mangel. -/
theorem beispiel_alt_maengel :
    (maengel beispielAlt).length = 12 ∧
    Mangel.konkurrenzStrafe ∉ maengel beispielAlt ∧ Mangel.allInOhneGrundgehalt ∉ maengel beispielAlt ∧
    Mangel.dienstzettelUnvollstaendig ∉ maengel beispielAlt ∧
    Mangel.ausbildungNichtAliquot ∈ maengel beispielAlt := by
  decide

/-- Die Befunde tragen die Dokumentnummer der Fassung des Abschlusstags: § 36 AngG ist im Beispielvertrag
    `NOR40177169` (Fassung ab 29. 12. 2015), im alten Vertrag `NOR40075899`. -/
theorem beispiel_dokumentnummern :
    (norm beispielVertrag.abschluss .angestellter .konkurrenzUeberEinJahr).nor = 40177169 ∧
    (norm beispielAlt.abschluss .angestellter .konkurrenzUeberEinJahr).nor = 40075899 ∧
    (norm beispielVertrag.abschluss .angestellter .konkurrenzStrafe).nor = 40177170 := by
  decide

/-- Die Fristen mit Enddatum: Die Verjährung des Entgelts für den ersten Monat endet am 31. 3. 2029, die des
    Urlaubs des ersten Arbeitsjahres am 28. 2. 2029; beim Vertrag mit Beginn am 4. 1. 2016 am 31. 1. 2019. -/
theorem beispiel_fristen :
    (entgeltVerjaehrung beispielVertrag).ende = some ⟨2029, 3, 31⟩ ∧
    (urlaubVerjaehrung beispielVertrag).ende = some ⟨2029, 2, 28⟩ ∧
    (entgeltVerjaehrung beispielAlt).ende = some ⟨2019, 1, 31⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Die Dokumentnummern wechseln an den Tagen der RIS-Fassungen (mit `tools/ris.py --datum` ermittelt):
    § 1159 ABGB (Arbeiter, Kündigung) ist am 30. 9. 2021 `NOR12018892`, am 1. 10. 2021 `NOR40198684`, am
    1. 7. 2025 `NOR40273790` und am 1. 1. 2026 `NOR40273789`; § 9 AZG am 31. 8. 2018 `NOR40196088` und am
    1. 9. 2018 `NOR40206201`. -/
theorem dokumentnummern_je_fassung :
    (norm ⟨2021, 9, 30⟩ .arbeiter .kuendigungsfristAG).nor = 12018892 ∧
    (norm ⟨2021, 10, 1⟩ .arbeiter .kuendigungsfristAG).nor = 40198684 ∧
    (norm ⟨2025, 7, 1⟩ .arbeiter .kuendigungsfristAG).nor = 40273790 ∧
    (norm ⟨2026, 1, 1⟩ .arbeiter .kuendigungsfristAG).nor = 40273789 ∧
    (norm ⟨2018, 8, 31⟩ .angestellter .hoechstgrenzeUeber).nor = 40196088 ∧
    (norm ⟨2018, 9, 1⟩ .angestellter .hoechstgrenzeUeber).nor = 40206201 := by
  decide

/-- **Nicht leer:** Die Voraussetzungen von `stichtag_konkurrenz_entgelt` und `stichtag_ausbildung_bindung` sind
    erfüllbar. Ein Vertrag vom 28. 12. 2015 mit 3 000 Euro Monatsentgelt (über 17 mal 155 Euro, unter 20 mal
    155 Euro) hat die Konkurrenzklausel ohne Entgeltmangel, derselbe am 29. 12. 2015 (Höchstbeitragsgrundlage
    dann ebenfalls die von 2015) mit Entgeltmangel; eine aliquote Bindung von 60 Monaten ist am 28. 12. 2015
    ohne, am 29. 12. 2015 mit Mangel. -/
theorem stichtage_nicht_leer :
    let v (tag : Datum) : Vertrag :=
      { musterVertrag with
        abschluss := tag
        beginn := tag
        entgeltCent := 300000
        konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, unbilligeErschwerung := .nein } }
    Mangel.konkurrenzEntgeltgrenze ∉ konkurrenzMaengel (v ⟨2015, 12, 28⟩) ∧
    Mangel.konkurrenzEntgeltgrenze ∈ konkurrenzMaengel (v ⟨2015, 12, 29⟩) ∧
    ausbildungGrund ⟨2015, 12, 28⟩ { ausbildungFormular with aliquotVereinbart := true } = none ∧
    ausbildungGrund ⟨2015, 12, 29⟩ { ausbildungFormular with aliquotVereinbart := true } = some .nichtAliquot := by
  decide

/-- Jeder Befund des Beispielvertrags gehört zu einem Mangel der Liste, in derselben Reihenfolge. -/
theorem beispiel_befunde : (befunde beispielVertrag).map (·.mangel) = maengel beispielVertrag :=
  befunde_mangel _

#eval IO.println (formularText "erfundenes Formular der Nordlicht Handels GmbH, Wien" beispielVertrag)
#eval IO.println (bericht "Arbeitsvertrag Nordlicht Handels GmbH mit Mängeln (Beispielvertrag)" beispielVertrag)
#eval IO.println (bericht "Mustervertrag Nordlicht Handels GmbH (zulässig)" musterVertrag)
#eval IO.println (bericht "Beispielvertrag, Abschluss am 28. 12. 2015 (alte Rechtslage)" beispielAlt)

-- NUR SCHNAPPSCHUSS: Ab hier steht die Ausgabe nicht auf der Webseite (site/build.py schneidet sie ab), sie hält nur
-- die Zweige von `formularText` im Schnappschuss fest.
#eval IO.println (zusatzText "Mustervertrag Nordlicht Handels GmbH (zulässig)" musterVertrag)
#eval IO.println (zusatzText "Beispielvertrag, alte Rechtslage (Beginn 4. Jänner 2016)" beispielAlt)
#eval IO.println (zusatzText "Arbeiterin, Kettenbefristung, offene Konkurrenzklausel, ohne Ausbildung/Probezeit/Verfall"
  { musterVertrag with
      art := .arbeiter, befristetBis := some ⟨2027, 2, 28⟩, anzahlBefristungen := 3,
      probezeitMonate := none,
      konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 12, unbilligeErschwerung := .offen },
      ausbildung := none, verfallMonate := none })
#eval IO.println (zusatzText "Minderjährige, Kündigungstermin Quartalsende, Ausbildung mit Zustimmung der Vertreter"
  { musterVertrag with
      minderjaehrig := true, agTermin := .quartalsende, agFrist := .wochen 1, anFrist := .monate 1,
      probezeitMonate := some 1, konkurrenz := none,
      ausbildung := some { ausbildungFormular with
        minderjaehrig := true, zustimmungVertreter := true, aliquotVereinbart := true, bindungMonate := 1 } })

end AustrianLawLean.Pruefungen.Arbeitsvertragscheck
