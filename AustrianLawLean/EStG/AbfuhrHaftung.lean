import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abfuhr, Lohnsteueranmeldung, Betriebsstätte, Haftung und Steuerschuldner (§§ 79 bis 83 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 79 (`NOR40217571`), § 80 (`NOR40217572`), § 81 (`NOR40217573`), § 82 (`NOR40123071`), § 82a (`NOR40274898`), § 83 (`NOR40230865`).
Das Modul rechnet die Fälligkeit der Abfuhr (15. Tag nach Ablauf des Kalendermonats, Vorjahresbezüge), die Lohnsteueranmeldung auf Verlangen des Finanzamts, die Betriebsstätte, die Haftung des Arbeitgebers, die unmittelbare Inanspruchnahme des Arbeitnehmers als Steuerschuldner und die Haftung des Auftraggebers bei Bauleistungen (5 % und 8 %). Das Lohnkonto und die Einbehaltung stehen in `LohnkontoEinbehaltung`, der Lohnzettel in `Lohnzettel`. Das Finanzstrafrecht der Nichtabgabe (Rechtssatz RS0123007) ist nicht Teil des Moduls.

Zitate:
* **§ 79 EStG 1988:**
  * § 79 Abs 1 Satz 1: „Der Arbeitgeber hat die gesamte Lohnsteuer, die in einem Kalendermonat einzubehalten war, spätestens am 15. Tag nach Ablauf des Kalendermonates in einem Betrag an sein Finanzamt abzuführen.“
  * § 79 Abs 1 Satz 2: „Die Lohnsteuer von Bezügen (Löhnen), die regelmäßig wiederkehrend bis zum 15. Tag eines Kalendermonats für den vorangegangenen Kalendermonat ausbezahlt werden, gilt als Lohnsteuer, die im vorangegangenen Kalendermonat einzubehalten war.“
  * § 79 Abs 2 Satz 1: „Werden Bezüge für das Vorjahr nach dem 15. Jänner bis zum 15. Februar ausgezahlt, ist die Lohnsteuer bis zum 15. Februar als Lohnsteuer für das Vorjahr abzuführen.“
  * § 79 Abs 2 Satz 2: „§ 67 Abs. 8 lit. c ist nicht anzuwenden.“
  * § 79 Abs 3: „Das Finanzamt hat die Höhe der rückständigen Lohnsteuer zu schätzen und den Arbeitgeber in Höhe des geschätzten Rückstandes haftbar zu machen (§ 82), wenn die fällige Abfuhr der Lohnsteuer unterbleibt oder die geleistete Abfuhr auffallend gering erscheint und eine besondere Erinnerung keinen Erfolg hat.“
* **§ 80 EStG 1988:**
  * § 80 Abs 1 Satz 1: „Das Finanzamt des Arbeitgebers kann verlangen, daß ein Arbeitgeber, der die Lohnsteuer nicht ordnungsmäßig abführt, eine Lohnsteueranmeldung abgibt.“
  * § 80 Abs 1 Satz 2: „Die Lohnsteueranmeldung ist spätestens am 15. Tag nach Ablauf des Kalendermonates dem Finanzamt des Arbeitgebers zu übersenden.“
  * § 80 Abs 1 Satz 3: „Der Arbeitgeber hat in der Lohnsteueranmeldung unabhängig davon, ob er die einbehaltene Lohnsteuer an das Finanzamt abgeführt hat oder nicht, zu erklären, wieviel Lohnsteuer im Kalendermonat einzubehalten war (§ 79 Abs. 1).“
  * § 80 Abs 2 Satz 1: „Hat das Finanzamt des Arbeitgebers die Abgabe der Lohnsteueranmeldung verlangt, so muß der Arbeitgeber die Lohnsteueranmeldung auch dann abgeben, wenn er im Anmeldungszeitraum keine Lohnsteuer einzubehalten hatte.“
  * § 80 Abs 2 Satz 2: „Der Arbeitgeber hat in diesem Fall in der Lohnsteueranmeldung zu erklären, daß er im Anmeldungszeitraum keine Lohnsteuer einzubehalten hatte.“
  * § 80 Abs 2 Satz 3: „Der Arbeitgeber wird von der Verpflichtung zur Abgabe weiterer Lohnsteueranmeldungen befreit, wenn er Arbeitnehmer nicht mehr beschäftigt und dies dem Finanzamt mitteilt.“
* **§ 81 EStG 1988:**
  * § 81 Satz 1: „Als Betriebsstätte für Zwecke des Steuerabzuges vom Arbeitslohn gilt jede vom Arbeitgeber im Inland für die Dauer von mehr als einem Monat unterhaltene feste örtliche Anlage oder Einrichtung, wenn sie der Ausübung der durch den Arbeitnehmer ausgeführten Tätigkeit dient; § 29 Abs. 2 der Bundesabgabenordnung gilt entsprechend.“
  * § 81 Satz 2: „Als Betriebsstätte gilt auch der Heimathafen österreichischer Handelsschiffe, wenn die Reederei im Inland keine Niederlassung hat.“
* **§ 82 EStG 1988:**
  * § 82 Satz 1: „Der Arbeitgeber haftet dem Bund für die Einbehaltung und Abfuhr der vom Arbeitslohn einzubehaltenden Lohnsteuer.“
  * § 82 Satz 2: „Der Umstand, daß die Voraussetzungen des § 83 Abs. 2 Z 1 und 4 oder Abs. 3 vorliegen, steht einer Inanspruchnahme des Arbeitgebers nicht entgegen.“
* **§ 82a EStG 1988:**
  * § 82a Abs 1: „Wird die Erbringung von Bauleistungen nach § 19 Abs. 1a UStG 1994 von einem Unternehmen (Auftrag gebendes Unternehmen) an ein anderes Unternehmen (beauftragtes Unternehmen) ganz oder teilweise weitergegeben, so haftet das Auftrag gebende Unternehmen für die vom Finanzamt einzuhebenden lohnabhängigen Abgaben, die das beauftragte Unternehmen abzuführen hat, bis zum Höchstausmaß von 5% des geleisteten Werklohnes, erfolgt die Leistungserbringung in Form einer Arbeitskräfteüberlassung bis zum Ausmaß von 8 %.“
  * § 82a Abs 2 Satz 1: „Die Haftung nach Abs. 1 tritt mit dem Zeitpunkt der Zahlung des Werklohnes ein und umfasst die vom beauftragten Unternehmen zu entrichtenden und vom Finanzamt einzuhebenden lohnabhängigen Abgaben, die bis zum 15. Tag nach Ablauf des Kalendermonats fällig werden, in dem die Leistung des Werklohnes erfolgt.“
  * § 82a Abs 2 Satz 2: „Als Werklohn gilt das gesamte für die Erfüllung des Auftrages zu leistende Entgelt.“
  * § 82a Abs 2 Satz 3: „Als Leistung des Werklohnes gilt auch jede Teilleistung dieses Entgeltes.“
  * § 82a Abs 2 Satz 4: „Als Leistung gilt insbesondere auch die Erfüllung durch Aufrechnung seitens des Auftrag gebenden Unternehmens oder des beauftragten Unternehmens.“
  * § 82a Abs 2 Satz 5: „Die Haftung kann geltend gemacht werden, wenn beim beauftragten Unternehmen zur Einbringung der vom Finanzamt einzuhebenden lohnabhängigen Abgaben erfolglos Exekution geführt wurde oder bezüglich des beauftragten Unternehmens ein Insolvenztatbestand nach § 1 IESG vorliegt.“
  * § 82a Abs 3 Satz 1: „Die Haftung nach Abs. 1 entfällt,“
  * § 82a Abs 3 Z 1: „wenn das beauftragte Unternehmen zum Zeitpunkt der Leistung des Werklohnes in der Gesamtliste der haftungsfreistellenden Unternehmen (HFU-Gesamtliste) nach § 67b Abs. 6 ASVG geführt wird oder“
  * § 82a Abs 3 Z 2: „– wenn Z 1 nicht zutrifft – das Auftrag gebende Unternehmen 5 % des zu leistenden Werklohnes (Haftungsbetrag), bei Leistungserbringung in Form einer Arbeitskräfteüberlassung 8 %, gleichzeitig mit der Leistung des Werklohnes an das Dienstleistungszentrum bei der Österreichischen Gesundheitskasse (§ 67c ASVG) überweist.“
  * § 82a Abs 3 Schlussteil: „Die beiden letzten Sätze des § 67a Abs. 3 ASVG gelten entsprechend.“
  * § 82a Abs 4 Satz 1: „Der Haftungsbetrag nach Abs. 3 Z 2 wirkt gegenüber dem beauftragten Unternehmen schuldbefreiend; er gilt als Drittleistung und unterliegt nicht dem Zweiten Abschnitt des Ersten Teiles/Erstes Hauptstück der Insolvenzordnung.“
  * § 82a Abs 4 Satz 2: „Der Haftungsbetrag ist, sofern auch eine Überweisung nach § 67a Abs. 3 Z 2 ASVG erfolgt, gemeinsam mit dieser abzuführen.“
  * § 82a Abs 4 Satz 3: „Für Zwecke der Weiterleitung des Haftungsbetrages nach Abs. 3 Z 2 an das Finanzamt sind die Umsatzsteuer-Identifikationsnummer, oder, wenn nicht vorhanden, die Steuernummer des beauftragten Unternehmens mitzuteilen.“
  * § 82a Abs 4 Satz 4: „Erfolgt eine Überweisung nach § 82a Abs. 3 Z 2 gemeinsam mit der Überweisung nach § 67a Abs. 3 Z 2 ASVG sind auch die in § 67a Abs. 4 ASVG genannten Daten anzugeben.“
  * § 82a Abs 4 Satz 5: „Das beauftragte Unternehmen ist verpflichtet, dem Auftrag gebenden Unternehmen seine Umsatzsteuer-Identifikationsnummer oder, wenn nicht vorhanden, seine Steuernummer bekannt zu geben.“
  * § 82a Abs 5 Satz 1: „Die beim Dienstleistungszentrum der Österreichischen Gesundheitskasse einlangenden Haftungsbeträge sind folgendermaßen zuzuordnen:“
  * § 82a Abs 5 Z 1: „80% entfällt auf den Haftungsbeitrag nach § 67a Abs. 3 Z 2 ASVG und 20% auf den Haftungsbetrag nach § 82a Abs. 3 Z 2.“
  * § 82a Abs 5 Z 2: „Abweichend von Z 1 kann das Auftrag gebende Unternehmen mittels Verrechnungsweisung den Haftungsbetrag nach § 67a Abs. 3 Z 2 ASVG unter der Bezeichnung … AGH-SV … und den Haftungsbetrag nach § 82a Abs. 3 Z 2 unter der Bezeichnung … AGH-LSt … betragsmäßig bestimmen.“
  * § 82a Abs 5 Z 3: „Bestehen für das beauftragte Unternehmen bei den österreichischen Krankenversicherungsträgern weder Beitrags- noch Meldepflichten nach dem ASVG, so entfällt abweichend von Z 1 der vom Auftrag gebenden Unternehmen entrichtete Haftungsbetrag zur Gänze auf den Haftungsbetrag nach § 82a Abs. 3 Z 2.“
  * § 82a Abs 5 Schlussteil Satz 1: „Der Bundesminister für Finanzen wird ermächtigt, das Verfahren des Zusammenwirkens zwischen dem Dienstleistungszentrum der Österreichischen Gesundheitskasse und den Finanzämtern hinsichtlich der Auftraggeberhaftung für vom Finanzamt einzuhebende lohnabhängige Abgaben im Einvernehmen mit dem Bundesminister für Arbeit, Soziales und Konsumentenschutz mit Verordnung festzulegen.“
  * § 82a Abs 5 Schlussteil Satz 2: „Der Bundesminister für Finanzen hat die der Österreichischen Gesundheitskasse aufgrund dieses Gesetzes erwachsenden Adaptierungs- und Betriebskosten zu tragen, wobei die Beauftragung dieser Arbeiten durch die Österreichische Gesundheitskasse im Einvernehmen mit dem Bundesminister für Finanzen zu erfolgen hat.“
  * § 82a Abs 6 Satz 1: „Das für die Erhebung der Lohnsteuer zuständige Finanzamt kann die Streichung von der HFU-Liste beantragen, wenn fällige lohnabhängige Abgaben nicht entrichtet wurden.“
  * § 82a Abs 6 Satz 2: „Eine neuerliche Aufnahme in die HFU-Liste bedarf der Zustimmung des Finanzamtes.“
  * § 82a Abs 7: „Haftungsbeträge nach Abs. 3 Z 2 sind in erster Linie mit fälligen Lohnabgaben zu verrechnen, in weiterer Folge ist die Verrechnung gemäß § 214 Abs. 1 BAO vorzunehmen.“
* **§ 83 EStG 1988:**
  * § 83 Abs 1: „Der Arbeitnehmer ist beim Lohnsteuerabzug Steuerschuldner.“
  * § 83 Abs 2 Satz 1: „Der Arbeitnehmer wird unmittelbar in Anspruch genommen, wenn“
  * § 83 Abs 2 Z 1: „die Voraussetzungen des § 41 Abs. 1 vorliegen,“
  * § 83 Abs 2 Z 2: „ein Arbeitgeber ohne inländische Betriebsstätte die Einkommensteuer durch Abzug vom Arbeitslohn (§ 47 Abs. 1 lit. b) nicht entsprechend den Vorschriften dieses Bundesgesetzes berechnet und abgeführt hat.“
  * § 83 Abs 2 Z 3: „die Voraussetzungen für eine Nachversteuerung gemäß § 18 Abs. 4 vorliegen,“
  * § 83 Abs 2 Z 4: „eine Veranlagung auf Antrag (§ 41 Abs. 2) durchgeführt wird,“
  * § 83 Abs 2 Z 5: „eine ausländische Einrichtung im Sinne des § 5 Z 4 des Pensionskassengesetzes die Einkommensteuer durch Abzug vom Arbeitslohn (§ 47) nicht erhoben hat.“
  * § 83 Abs 3: „Der Arbeitnehmer kann unmittelbar in Anspruch genommen werden, wenn er und der Arbeitgeber vorsätzlich zusammenwirken um sich einen gesetzeswidrigen Vorteil zu verschaffen, der eine Verkürzung der vorschriftsmäßig zu berechnenden und abzuführenden Lohnsteuer bewirkt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 79 (1 Treffer), § 80 (0 Treffer), § 81 (0 Treffer), § 82 (2 Treffer), § 82a (0 Treffer), § 83 (0 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.
* § 79, OGH **RS0123007** (`ECLI:AT:OGH0002:2007:RS0123007`, 14Os51/07t; 2007-12-04): gelesen; er betrifft die Strafbarkeit der Nichtabgabe von Lohnsteueranmeldungen nach dem FinStrG (»Die Nichtabgabe von Lohnsteueranmeldungen, zu denen der Steuerpflichtige mit Bescheid verpflichtet wurde, ist eine Verletzung einer Offenlegungspflicht iSd § 33 Abs 1 FinStrG.«); er ändert die Rechenregeln dieses Moduls nicht und ist im Modul nicht modelliert (Finanzstrafrecht).
* § 82, OGH **RS0030848** (`ECLI:AT:OGH0002:1980:RS0030848`, 4Ob79/80; 2024-06-26): »Arbeitnehmer und Arbeitgeber haften für die Steuerverbindlichkeit des Arbeitnehmers gemeinsam als Gesamtschuldner im Sinne des § 891 ABGB.« Im Modell: Der Arbeitnehmer ist Steuerschuldner (`steuerschuldner`), der Arbeitgeber haftet daneben (`haftungsbetragCent`); die Haftung des Arbeitgebers bleibt auch bei unmittelbarer Inanspruchnahme des Arbeitnehmers in den Fällen des Satzes 2 (`haftungBleibt`). Der Rechtssatz zitiert „§ 82 Abs 1“ und „§ 82 Abs 2“; die geltende Fassung kennt keine Absätze (Satz 1 und 2); die Zuordnung ist eine Analogie des Modells.
* § 82, OGH **RS0115086** (`ECLI:AT:OGH0002:2001:RS0115086`, 6Ob37/01m; 2016-10-18): »Ein auf den Haftungstatbestand des § 82 EStG 1988 gegründetes Abgabenschuldverhältnis entsteht erst dann, wenn der Haftungstatbestand (Nichtabfuhr bei Fälligkeit) verwirklicht und die Haftung des Arbeitgebers bescheidmäßig geltend gemacht wird.« Im Modell: `haftungsschuldEntstanden` verlangt beides.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* § 79 Abs 1: Der Termin ist hier ohne Verschiebung gerechnet; nach § 210 Abs 3 BAO gilt bei Fälligkeit an einem Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember der nächste andere Tag.
* § 79 Abs 2 Satz 1 sagt „nach dem 15. Jänner bis zum 15. Februar“; für Auszahlungen bis zum 15. Jänner gilt nach dem Text Abs 1; das Modell gibt dann `none`.
* § 80 Abs 1 Satz 1: „nicht ordnungsmäßig abführt“ ist Voraussetzung des Verlangens; das Modell nimmt das Verlangen des Finanzamts als Tatsache.
* § 81: „für die Dauer von mehr als einem Monat“: ob der letzte Tag mitzählt, sagt der Text nicht; das Modell zählt beide Tage mit (`betriebsstaette_beispiele`). Der Verweis auf § 29 Abs 2 BAO („gilt entsprechend“) ist nicht modelliert.
* § 82a Abs 3: „überweist … 5 % des zu leistenden Werklohnes (Haftungsbetrag)“: Ein geringerer oder höherer überwiesener Betrag ist nicht geregelt; das Modell lässt das offen (`entfallen_beispiele`).
* § 82a Abs 3 Z 2: Der Haftungsbetrag knüpft an den „zu leistenden“ Werklohn an (das gesamte Entgelt, Abs 2 Satz 2), der Höchstbetrag der Haftung nach Abs 1 an den „geleisteten“; das Modell hält beide getrennt (`haftungsbetragZ2Cent`, `haftungsHoechstbetragCent`). „Gleichzeitig mit der Leistung“ und „an das Dienstleistungszentrum“ sind Eingaben; fehlt eine Bedingung, ist das Ergebnis offen.
* § 82a Abs 4 Satz 1: „wirkt schuldbefreiend“ nennt das Ausmaß nicht; das Modell mindert die Schuld des beauftragten Unternehmens um den Haftungsbetrag (`schuldNachHaftungsbetragCent`).
* § 82a Abs 5 Z 2: Die Verrechnungsweisung bestimmt beide Beträge „betragsmäßig“; ergeben sie nicht den eingelangten Betrag, sagt der Text nichts (`none`).
* § 82a Abs 5 Z 2 und Z 3 sind beide „abweichend von Z 1“; treffen sie zusammen, sagt der Text nicht, was vorgeht; das Modell gibt `none`. Die Rundung der 80 % und 20 % sagt der Text nicht; das Modell rundet den ersten Teil ab und gibt den Rest dem zweiten.
* § 83: Abs 2 zählt fünf Fälle mit Kommas und einem Punkt in Z 2 auf, ohne „oder“; das Modell liest sie als Alternativen.

## Befunde

* **Abfuhr (`faelligkeit_beispiele`, `faelligkeit_november`, `einbehaltungsmonat_beispiele`, `vorjahresbezug_beispiele`, `abs8_litc_gilt_nicht`, `haftbar_machen_beispiele`):** Der 15. des Folgemonats ist noch rechtzeitig, der 16. nicht; regelmäßig wiederkehrende Bezüge für den Vormonat gehören bis zum 15. zum Vormonat; Haftbarmachung nur bei erfolgloser Erinnerung.
* **Anmeldung und Betriebsstätte (`anmeldung_beispiele`, `betriebsstaette_beispiele`, `heimathafen_beispiele`):** Anmeldung nur auf Verlangen, auch als Nullmeldung; genau ein Monat ist keine Betriebsstätte, ein Tag mehr schon.
* **Haftung und Steuerschuldner (`haftung_beispiele`, `haftungsschuld_rs0115086`, `arbeitnehmer_ist_schuldner`, `inanspruchnahme_beispiele`):** Der Arbeitgeber haftet für die nicht einbehaltene oder abgeführte Lohnsteuer, auch wenn der Arbeitnehmer unmittelbar in Anspruch genommen wird (Z 1, Z 4, Abs 3); für Z 2, 3, 5 sagt der Text nichts.
* **Auftraggeberhaftung (`haftung_82a_beispiele`, `umfang_beispiele`, `leistung_und_geltendmachung`, `entfallen_beispiele`, `geleistet_und_zu_leisten_getrennt`, `aufteilung_beispiele`, `schuldbefreiung_beispiele`, `verrechnung_beispiele`):** 5 % (bei Arbeitskräfteüberlassung 8 %) des geleisteten Werklohns als Höchstmaß der Haftung; entfällt bei HFU-Liste oder bei Überweisung genau des Haftungsbetrags (5 % bzw. 8 % des zu leistenden Werklohns) gleichzeitig mit der Leistung an das Dienstleistungszentrum; Aufteilung 80 zu 20 oder nach der Verrechnungsweisung (beide Beträge); Schuldbefreiung und Verrechnung zuerst auf fällige Lohnabgaben.

**Annahmen:**

Beträge in Cent, Prozentsätze abgerundet. Ob die Abfuhr „auffallend gering erscheint“, ob die Anlage der Tätigkeit „dient“ und ob ein vorsätzliches Zusammenwirken vorliegt, sind Wertungen des Aufrufers (Voreinstellung offen). Die Voraussetzungen der Ziffern des § 83 Abs 2 sind Tatsachen des Aufrufers; ebenso Gleichzeitigkeit und Empfänger der Überweisung nach § 82a Abs 3 Z 2; die Voraussetzungen des § 41 und § 18 Abs 4 werden nicht nachgerechnet.

## Mutationstest

`tools/mutiere.py` (Stand der Korrekturrunde): 171 Mutanten, 154 gültig, 150 getötet, 4 überlebt, 17 ungültig; Sätze ohne brechenden Mutanten: keine; Definitionen ohne gültigen Mutanten: `haftungsbetragZ2Cent` (alle Mutanten sind ungültig).
Überlebende Mutanten und ihre Behandlung:
* `haftbarMachen` (vertauschte Argumente von `Wertung.oder`): gleichwertig, kommutativ.
* `anmeldungFrist`, `haftungUmfasstAbgabe` (`abfuhrFaelligkeit` statt `fuenfzehnterDesFolgemonats`): gleichwertig, die erste Funktion ist per Definition die zweite.
* `haftungEntfaellt` (`haftungsHoechstbetragCent` statt `haftungsbetragZ2Cent`): gleichwertig, `haftungsbetragZ2Cent` ist per Definition dieselbe Rechnung (der Unterschied liegt im Eingabewert, den `geleistet_und_zu_leisten_getrennt` zeigt).
* Der Monat November (Mutant `monat / 11`) ist durch `faelligkeit_november` getötet.

## Nicht modelliert

* @nicht-modelliert p82a/abs3/s1: Verweis: die beiden letzten Sätze des § 67a Abs 3 ASVG gelten entsprechend; § 67a ASVG ist nicht Teil dieses Gesetzes
* @nicht-modelliert p82a/abs4/satz2: Pflicht, den Haftungsbetrag gemeinsam mit der Überweisung nach § 67a Abs 3 Z 2 ASVG abzuführen: Verfahrensregel ohne Zahl oder Frist
* @nicht-modelliert p82a/abs4/satz3: Mitteilung der Umsatzsteuer-Identifikationsnummer oder der Steuernummer, Datenangabe ohne Rechenregel
* @nicht-modelliert p82a/abs4/satz4: Angabe der in § 67a Abs 4 ASVG genannten Daten: Datenangabe ohne Rechenregel
* @nicht-modelliert p82a/abs4/satz5: Pflicht des beauftragten Unternehmens, seine Umsatzsteuer-Identifikationsnummer oder Steuernummer bekannt zu geben: Datenangabe ohne Rechenregel
* @nicht-modelliert p82a/abs5/s1: Verordnungsermächtigung für das Verfahren zwischen Dienstleistungszentrum und Finanzämtern und Kostentragung, ohne Zahl oder Frist
* @nicht-modelliert p82a/abs6: Antrag des Finanzamts auf Streichung von der HFU-Liste und Zustimmungserfordernis: Ermessen und Verfahren ohne Zahl oder Frist


**Änderung BGBl. I Nr. 129/2026** (§ 79 Abs 2, `NOR40282705`, § 124b Z 513): „Werden nach dem 15. Jänner bis zum 15. Februar Bezüge für das Vorjahr ausgezahlt oder eine Neuberechnung der Lohnsteuer vorgenommen, ist die Lohnsteuer bis zum 15. Februar als Lohnsteuer für das Vorjahr abzuführen.“ Neuberechnung in `abfuhrVorjahresNeuberechnung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79 bis 83 EStG 1988 (Abfuhr, Lohnsteueranmeldung, Betriebsstätte, Haftung, Auftraggeberhaftung bei Bauleistungen, Steuerschuldner), OGH RS0030848, RS0115086, RS0123007 | `faelligkeit_beispiele`, `haftung_beispiele`, `inanspruchnahme_beispiele`, `entfallen_beispiele`

namespace AustrianLawLean.EStG.AbfuhrHaftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abfuhr (§ 79) -/

/-- Der 15. Tag nach Ablauf des Kalendermonats `monat` (1 bis 12) im Jahr `jahr`: der 15. des Folgemonats (bei
    Dezember: der 15. Jänner des Folgejahres). Hier ohne Verschiebung gerechnet; nach § 210 Abs 3 BAO gilt bei
    Fälligkeit an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember der nächste andere Tag. -/
def fuenfzehnterDesFolgemonats (jahr monat : Nat) : Datum := ⟨jahr + monat / 12, monat % 12 + 1, 15⟩

/-- @key p79/abs1/satz1
    Die gesamte Lohnsteuer, die in einem Kalendermonat einzubehalten war, ist spätestens am 15. Tag nach Ablauf
    des Kalendermonats in einem Betrag an das Finanzamt abzuführen. -/
def abfuhrFaelligkeit (jahr monat : Nat) : Datum := fuenfzehnterDesFolgemonats jahr monat

/-- Die Abfuhr ist rechtzeitig, wenn sie spätestens am Fälligkeitstag erfolgt (am 15. selbst noch). -/
def abfuhrRechtzeitig (jahr monat : Nat) (abgefuehrt : Datum) : Bool := Datum.le abgefuehrt (abfuhrFaelligkeit jahr monat)

/-- @key p79/abs1/satz2
    Die Lohnsteuer von Bezügen, die regelmäßig wiederkehrend bis zum 15. Tag eines Kalendermonats für den
    vorangegangenen Kalendermonat ausbezahlt werden, gilt als im vorangegangenen Kalendermonat einzubehalten.
    Ergebnis: (Jahr, Monat) des Kalendermonats, in dem die Lohnsteuer einzubehalten war. -/
def einbehaltungsmonat (zahlung : Datum) (regelmaessigWiederkehrendFuerVormonat : Bool) : Nat × Nat :=
  if regelmaessigWiederkehrendFuerVormonat && zahlung.tag ≤ 15 then
    (if zahlung.monat = 1 then (zahlung.jahr - 1, 12) else (zahlung.jahr, zahlung.monat - 1))
  else (zahlung.jahr, zahlung.monat)

/-- @key p79/abs2/satz1
    Werden Bezüge für das Vorjahr nach dem 15. Jänner bis zum 15. Februar ausgezahlt, ist die Lohnsteuer bis
    zum 15. Februar als Lohnsteuer für das Vorjahr abzuführen (`kj` ist das Jahr der Auszahlung). Sonst sagt
    Abs 2 nichts (`none`). -/
def abfuhrVorjahresbezug (kj : Nat) (ausgezahlt : Datum) (fuerVorjahr : Bool) : Option Datum :=
  if fuerVorjahr && Datum.lt ⟨kj, 1, 15⟩ ausgezahlt && Datum.le ausgezahlt ⟨kj, 2, 15⟩ then some ⟨kj, 2, 15⟩ else none

/-- @key p79/abs2/satz2
    § 67 Abs 8 lit c ist auf diese Abfuhr nicht anzuwenden. -/
def abs67Abs8LitCAnwendbar : Bool := false

/-- @key p79/abs3
    Das Finanzamt hat den Rückstand zu schätzen und den Arbeitgeber in Höhe des geschätzten Rückstandes haftbar
    zu machen, wenn die fällige Abfuhr unterbleibt oder die geleistete Abfuhr auffallend gering erscheint
    (Wertung) und eine besondere Erinnerung keinen Erfolg hat. -/
def haftbarMachen (abfuhrUnterbleibt : Bool) (auffallendGering : Wertung) (erinnerungErfolglos : Bool) : Wertung :=
  Wertung.und (Wertung.oder (Wertung.ofBool abfuhrUnterbleibt) auffallendGering) (Wertung.ofBool erinnerungErfolglos)

/-! ## Lohnsteueranmeldung (§ 80) -/

/-- Was § 80 vom Arbeitgeber verlangt. -/
inductive Anmeldung where
  /-- Das Finanzamt hat keine Anmeldung verlangt: § 80 sagt dann nichts. -/
  | nichtAngefordert
  /-- Anzugeben ist die im Kalendermonat einzubehaltende Lohnsteuer (Cent), ob abgeführt oder nicht. -/
  | abzugeben (einzubehaltenCent : Nat)
  /-- Anzugeben ist, dass keine Lohnsteuer einzubehalten war. -/
  | nullmeldung
  deriving DecidableEq, Repr

/-- @key p80/abs1/satz1, p80/abs1/satz3, p80/abs2/satz1, p80/abs2/satz2
    Hat das Finanzamt die Anmeldung verlangt (bei nicht ordnungsmäßiger Abfuhr), ist die einzubehaltende
    Lohnsteuer des Kalendermonats zu erklären, unabhängig von der Abfuhr; war keine einzubehalten, ist das zu
    erklären. -/
def anmeldung (verlangt : Bool) (einzubehaltenCent : Nat) : Anmeldung :=
  if !verlangt then .nichtAngefordert else if einzubehaltenCent = 0 then .nullmeldung else .abzugeben einzubehaltenCent

/-- @key p80/abs1/satz2
    Die Lohnsteueranmeldung ist spätestens am 15. Tag nach Ablauf des Kalendermonats zu übersenden. -/
def anmeldungFrist (jahr monat : Nat) : Datum := fuenfzehnterDesFolgemonats jahr monat

/-- @key p80/abs2/satz3
    Befreit von weiteren Anmeldungen ist der Arbeitgeber, der Arbeitnehmer nicht mehr beschäftigt und das
    dem Finanzamt mitteilt. -/
def befreitVonAnmeldung (keineArbeitnehmerMehr mitgeteilt : Bool) : Bool := keineArbeitnehmerMehr && mitgeteilt

/-! ## Betriebsstätte (§ 81) -/

/-- Wurde die Anlage mehr als einen Monat unterhalten? Vom ersten bis zum letzten Tag (beide eingeschlossen):
    genau ein Monat (1. 1. bis 31. 1.) ist nicht „mehr als ein Monat“, ein Tag mehr schon. -/
def mehrAlsEinMonat (von bis : Datum) : Bool := Datum.le (Datum.plusMonate von 1) bis

/-- @key p81/t1/satz1
    Betriebsstätte ist jede vom Arbeitgeber im Inland für mehr als einen Monat unterhaltene feste örtliche
    Anlage oder Einrichtung, wenn sie der Ausübung der durch den Arbeitnehmer ausgeführten Tätigkeit dient
    (Wertung `dientTaetigkeit`); § 29 Abs 2 BAO gilt entsprechend (nicht modelliert). -/
def anlageIstBetriebsstaette (imInland : Bool) (von bis : Datum) (dientTaetigkeit : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (imInland && mehrAlsEinMonat von bis)) dientTaetigkeit

/-- @key p81/t1/satz2
    Als Betriebsstätte gilt auch der Heimathafen österreichischer Handelsschiffe, wenn die Reederei im Inland
    keine Niederlassung hat. -/
def heimathafenIstBetriebsstaette (oesterreichischesHandelsschiff reedereiOhneInlandsniederlassung : Bool) : Bool :=
  oesterreichischesHandelsschiff && reedereiOhneInlandsniederlassung

/-! ## Haftung (§ 82) und Steuerschuldner (§ 83) -/

/-- @key p82/t1/satz1
    Der Arbeitgeber haftet dem Bund für die Einbehaltung und Abfuhr: in Höhe der nicht einbehaltenen oder nicht
    abgeführten Lohnsteuer (nicht unter null). -/
def haftungsbetragCent (einzubehaltenCent abgefuehrtCent : Nat) : Nat := einzubehaltenCent - abgefuehrtCent

/-- Die Fälle, in denen der Arbeitnehmer unmittelbar in Anspruch genommen wird (§ 83 Abs 2 Z 1 bis 5, Abs 3). -/
inductive Fall83 where
  | z1
  | z2
  | z3
  | z4
  | z5
  | abs3
  deriving DecidableEq, Repr

/-- @key p82/t1/satz2
    Dass die Voraussetzungen des § 83 Abs 2 Z 1 und 4 oder Abs 3 vorliegen, steht einer Inanspruchnahme des
    Arbeitgebers nicht entgegen (`some true`: die Haftung bleibt). Für Z 2, 3 und 5 sagt der Text nichts
    (`none`). -/
def haftungBleibt (f : Fall83) : Option Bool :=
  match f with
  | .z1 | .z4 | .abs3 => some true
  | _ => none

/-- Der Rechtssatz RS0115086: Das Abgabenschuldverhältnis aus dem Haftungstatbestand des § 82 entsteht erst,
    wenn der Haftungstatbestand (Nichtabfuhr bei Fälligkeit) verwirklicht ist und die Haftung des
    Arbeitgebers bescheidmäßig geltend gemacht wird. -/
def haftungsschuldEntstanden (nichtAbgefuehrtBeiFaelligkeit haftungPerBescheidGeltendGemacht : Bool) : Bool :=
  nichtAbgefuehrtBeiFaelligkeit && haftungPerBescheidGeltendGemacht

/-- Die Rolle beim Lohnsteuerabzug. -/
inductive Rolle where
  | arbeitnehmer
  | arbeitgeber
  deriving DecidableEq, Repr

/-- @key p83/abs1
    Der Arbeitnehmer ist beim Lohnsteuerabzug Steuerschuldner (der Arbeitgeber haftet nach § 82). -/
def steuerschuldner : Rolle := .arbeitnehmer

/-- Die Umstände des § 83 Abs 2 und 3. -/
structure Umstaende83 where
  /-- Z 1: Die Voraussetzungen des § 41 Abs 1 (Pflichtveranlagung) liegen vor. -/
  veranlagungspflicht41Abs1 : Bool
  /-- Z 2: Ein Arbeitgeber ohne inländische Betriebsstätte hat die Einkommensteuer durch Abzug vom Arbeitslohn
      (§ 47 Abs 1 lit b) nicht vorschriftsmäßig berechnet und abgeführt. -/
  arbeitgeberOhneBetriebsstaetteNichtVorschriftsmaessig : Bool
  /-- Z 3: Die Voraussetzungen einer Nachversteuerung nach § 18 Abs 4 liegen vor. -/
  nachversteuerung18Abs4 : Bool
  /-- Z 4: Eine Veranlagung auf Antrag (§ 41 Abs 2) wird durchgeführt. -/
  veranlagungAufAntrag : Bool
  /-- Z 5: Eine ausländische Einrichtung im Sinne des § 5 Z 4 des Pensionskassengesetzes hat die
      Einkommensteuer durch Abzug (§ 47) nicht erhoben. -/
  auslaendischePensionskasseNichtErhoben : Bool
  /-- Abs 3: Arbeitnehmer und Arbeitgeber wirken vorsätzlich zusammen, um sich einen gesetzwidrigen Vorteil zu
      verschaffen (Wertung). -/
  vorsaetzlichesZusammenwirken : Wertung := .offen

/-- Wie der Arbeitnehmer in Anspruch genommen wird. -/
inductive Inanspruchnahme where
  /-- Abs 2: „wird unmittelbar in Anspruch genommen“. -/
  | unmittelbar
  /-- Abs 3: „kann unmittelbar in Anspruch genommen werden“ (Ermessen). -/
  | kannUnmittelbar
  /-- Offen, solange das vorsätzliche Zusammenwirken nicht entschieden ist. -/
  | offen
  /-- Der Text regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- @key p83/abs2/satz1, p83/abs2/z1, p83/abs2/z2, p83/abs2/z3, p83/abs2/z4, p83/abs2/z5, p83/abs3
    Der Arbeitnehmer wird unmittelbar in Anspruch genommen, wenn einer der fünf Fälle des Abs 2 vorliegt
    (feststehend schlägt offen); bei vorsätzlichem Zusammenwirken kann er es werden (Abs 3). -/
def inanspruchnahme (u : Umstaende83) : Inanspruchnahme :=
  if u.veranlagungspflicht41Abs1 || u.arbeitgeberOhneBetriebsstaetteNichtVorschriftsmaessig || u.nachversteuerung18Abs4 ||
     u.veranlagungAufAntrag || u.auslaendischePensionskasseNichtErhoben then .unmittelbar
  else match u.vorsaetzlichesZusammenwirken with
    | .ja => .kannUnmittelbar
    | .offen => .offen
    | .nein => .nichtGeregelt

/-! ## Haftung bei Beauftragung zur Erbringung von Bauleistungen (§ 82a) -/

/-- Wie die Leistung erbracht wird. -/
inductive Leistung where
  | bauleistung
  | arbeitskraefteueberlassung
  deriving DecidableEq, Repr

/-- @key p82a/abs1
    Die Haftung des Auftrag gebenden Unternehmens beträgt bis zu 5 % des geleisteten Werklohnes, bei
    Arbeitskräfteüberlassung bis zu 8 % (abgerundet auf ganze Cent). -/
def haftungsHoechstbetragCent (werklohnCent : Nat) (l : Leistung) : Nat :=
  match l with
  | .bauleistung => werklohnCent * 5 / 100
  | .arbeitskraefteueberlassung => werklohnCent * 8 / 100

/-- Die Haftung: die lohnabhängigen Abgaben des beauftragten Unternehmens, höchstens der Höchstbetrag. -/
def haftungCent (werklohnCent : Nat) (l : Leistung) (abgabenCent : Nat) : Nat :=
  min abgabenCent (haftungsHoechstbetragCent werklohnCent l)

/-- @key p82a/abs2/satz1
    Die Haftung umfasst die vom beauftragten Unternehmen zu entrichtenden Abgaben, die bis zum 15. Tag nach
    Ablauf des Kalendermonats fällig werden, in dem der Werklohn geleistet wird. -/
def haftungUmfasstAbgabe (leistungsjahr leistungsmonat : Nat) (faellig : Datum) : Bool :=
  Datum.le faellig (fuenfzehnterDesFolgemonats leistungsjahr leistungsmonat)

/-- Wie der Werklohn erfüllt wird. -/
inductive Erfuellung where
  | zahlung
  | teilleistung
  | aufrechnung
  | andere
  deriving DecidableEq, Repr

/-- @key p82a/abs2/satz2, p82a/abs2/satz3, p82a/abs2/satz4
    Als Werklohn gilt das gesamte Entgelt; als Leistung gilt auch jede Teilleistung und insbesondere die
    Erfüllung durch Aufrechnung. Andere Erfüllungsarten: der Text sagt „insbesondere“, nicht „nur“: `offen`. -/
def gilltAlsLeistung (e : Erfuellung) : Wertung :=
  match e with
  | .andere => .offen
  | _ => .ja

/-- @key p82a/abs2/satz5
    Die Haftung kann geltend gemacht werden, wenn beim beauftragten Unternehmen erfolglos Exekution geführt
    wurde oder ein Insolvenztatbestand nach § 1 IESG vorliegt. Andernfalls sagt der Text nicht, dass sie
    ausgeschlossen ist (`offen`). -/
def haftungGeltendMachbar (exekutionErfolglos insolvenztatbestandIESG : Bool) : Wertung :=
  if exekutionErfolglos || insolvenztatbestandIESG then .ja else .offen

/-- @key p82a/abs3/z2
    Der Haftungsbetrag nach Abs 3 Z 2: 5 % des zu leistenden Werklohnes (das gesamte für die Erfüllung des
    Auftrages zu leistende Entgelt, Abs 2 Satz 2), bei Arbeitskräfteüberlassung 8 % (abgerundet). Er ist vom
    „geleisteten“ Werklohn des Abs 1 getrennt zu halten, an den der Höchstbetrag der Haftung anknüpft. -/
def haftungsbetragZ2Cent (zuLeistenderWerklohnCent : Nat) (l : Leistung) : Nat :=
  haftungsHoechstbetragCent zuLeistenderWerklohnCent l

/-- @key p82a/abs3/satz1, p82a/abs3/z1, p82a/abs3/z2
    Die Haftung entfällt, wenn das beauftragte Unternehmen zum Zeitpunkt der Leistung in der HFU-Gesamtliste
    geführt wird (Z 1) oder das Auftrag gebende Unternehmen den Haftungsbetrag (5 % des zu leistenden
    Werklohnes, bei Arbeitskräfteüberlassung 8 %) gleichzeitig mit der Leistung des Werklohnes an das
    Dienstleistungszentrum bei der Österreichischen Gesundheitskasse überweist (Z 2). Gleichzeitigkeit und
    Empfänger sind Eingaben; fehlt eine der drei Bedingungen der Z 2 oder weicht der Betrag ab, sagt der Text
    nichts (`offen`). -/
def haftungEntfaellt (hfuGelistet : Bool) (ueberwiesenCent zuLeistenderWerklohnCent : Nat) (l : Leistung)
    (gleichzeitigMitLeistung anDienstleistungszentrum : Bool) : Wertung :=
  if hfuGelistet then .ja
  else if ueberwiesenCent = haftungsbetragZ2Cent zuLeistenderWerklohnCent l && gleichzeitigMitLeistung &&
      anDienstleistungszentrum then .ja
  else .offen

/-- @key p82a/abs4/satz1
    Der Haftungsbetrag nach Abs 3 Z 2 wirkt gegenüber dem beauftragten Unternehmen schuldbefreiend: dessen
    Schuld mindert sich um den überwiesenen Betrag (nicht unter null; der Text bestimmt das Ausmaß der
    Befreiung nicht ausdrücklich, das Modell nimmt die Minderung um den Betrag an). Er gilt als Drittleistung
    und unterliegt nicht dem Zweiten Abschnitt des Ersten Teiles (Erstes Hauptstück) der Insolvenzordnung. -/
def schuldNachHaftungsbetragCent (schuldCent haftungsbetragCent : Nat) : Nat := schuldCent - haftungsbetragCent

/-- @key p82a/abs4/satz1
    Die Wirkung als Drittleistung: der Haftungsbetrag unterliegt nicht dem Zweiten Abschnitt des Ersten Teiles
    (Erstes Hauptstück) der Insolvenzordnung (Anfechtung): `false`. Das Modell prüft die Insolvenzordnung nicht
    selbst; es gibt nur die Aussage des Textes wieder. -/
def unterliegtInsolvenzordnungAbschnitt2 : Bool := false

/-- @key p82a/abs5/satz1, p82a/abs5/z1, p82a/abs5/z2, p82a/abs5/z3
    Die beim Dienstleistungszentrum einlangenden Haftungsbeträge: 80 % für den Haftungsbetrag nach § 67a Abs 3
    Z 2 ASVG und 20 % für den nach § 82a Abs 3 Z 2 (Rest, damit nichts verloren geht); abweichend kann der
    Auftraggeber mit Verrechnungsweisung beide Beträge betragsmäßig bestimmen (Anteil ASVG, Anteil
    Lohnsteuer; `weisung`); ergeben sie nicht den eingelangten Betrag, sagt der Text nichts (`none`). Bestehen
    keine ASVG-Pflichten, entfällt alles auf den Haftungsbetrag nach § 82a. Treffen Verrechnungsweisung und Z 3
    zusammen, sagt der Text nicht, was vorgeht (`none`). Ergebnis: (Anteil ASVG, Anteil Lohnsteuer). -/
def aufteilung (betragCent : Nat) (weisung : Option (Nat × Nat)) (keinePflichtenNachAsvg : Bool) : Option (Nat × Nat) :=
  if keinePflichtenNachAsvg then
    (match weisung with
     | some _ => none
     | none => some (0, betragCent))
  else
    (match weisung with
     | some (a, l) => if a + l = betragCent then some (a, l) else none
     | none => some (betragCent * 80 / 100, betragCent - betragCent * 80 / 100))

/-- @key p82a/abs7
    Haftungsbeträge nach Abs 3 Z 2 sind in erster Linie mit fälligen Lohnabgaben zu verrechnen, in weiterer
    Folge nach § 214 Abs 1 BAO. Ergebnis: (Teil auf fällige Lohnabgaben, Rest für die Verrechnung nach § 214
    Abs 1 BAO; deren Regeln sind nicht Teil des Modells). -/
def verrechnung (haftungsbetragCent faelligeLohnabgabenCent : Nat) : Nat × Nat :=
  (min haftungsbetragCent faelligeLohnabgabenCent, haftungsbetragCent - min haftungsbetragCent faelligeLohnabgabenCent)

/-! ## Sätze -/

/-- Fälligkeit: der 15. des Folgemonats, im Dezember der 15. Jänner; am 15. noch rechtzeitig, am 16. nicht. -/
theorem faelligkeit_beispiele :
    abfuhrFaelligkeit 2026 5 = ⟨2026, 6, 15⟩ ∧ abfuhrFaelligkeit 2026 12 = ⟨2027, 1, 15⟩ ∧
    abfuhrRechtzeitig 2026 5 ⟨2026, 6, 15⟩ = true ∧ abfuhrRechtzeitig 2026 5 ⟨2026, 6, 16⟩ = false ∧
    abfuhrRechtzeitig 2026 12 ⟨2027, 1, 15⟩ = true ∧ abfuhrRechtzeitig 2026 12 ⟨2027, 1, 16⟩ = false := by decide

/-- Regelmäßig wiederkehrende Bezüge für den Vormonat, bis zum 15. ausbezahlt, gehören zum Vormonat (auch über
    den Jahreswechsel); danach oder ohne Regelmäßigkeit zum laufenden Monat. -/
theorem einbehaltungsmonat_beispiele :
    einbehaltungsmonat ⟨2026, 6, 15⟩ true = (2026, 5) ∧ einbehaltungsmonat ⟨2026, 6, 16⟩ true = (2026, 6) ∧
    einbehaltungsmonat ⟨2026, 1, 10⟩ true = (2025, 12) ∧ einbehaltungsmonat ⟨2026, 6, 10⟩ false = (2026, 6) := by decide

/-- Vorjahresbezüge: nach dem 15. Jänner bis zum 15. Februar: Abfuhr bis 15. Februar; am 15. Jänner selbst und
    nach dem 15. Februar sagt Abs 2 nichts. -/
theorem vorjahresbezug_beispiele :
    abfuhrVorjahresbezug 2027 ⟨2027, 1, 16⟩ true = some ⟨2027, 2, 15⟩ ∧ abfuhrVorjahresbezug 2027 ⟨2027, 1, 15⟩ true = none ∧
    abfuhrVorjahresbezug 2027 ⟨2027, 2, 15⟩ true = some ⟨2027, 2, 15⟩ ∧ abfuhrVorjahresbezug 2027 ⟨2027, 2, 16⟩ true = none ∧
    abfuhrVorjahresbezug 2027 ⟨2027, 2, 1⟩ false = none := by decide

/-- § 67 Abs 8 lit c gilt für diese Abfuhr nicht. -/
theorem abs8_litc_gilt_nicht : abs67Abs8LitCAnwendbar = false := rfl

/-- Haftbarmachung: ein feststehender Mangel einer Voraussetzung (keine Erfolglosigkeit der Erinnerung oder
    weder unterbleibende noch auffallend geringe Abfuhr) schlägt offene Wertungen. -/
theorem haftbar_machen_beispiele :
    haftbarMachen true .nein true = .ja ∧ haftbarMachen false .ja true = .ja ∧ haftbarMachen false .offen true = .offen ∧
    haftbarMachen false .nein true = .nein ∧ haftbarMachen true .ja false = .nein ∧ haftbarMachen false .offen false = .nein := by
  decide

/-- Lohnsteueranmeldung: nur auf Verlangen; auch eine Nullmeldung; Frist 15. des Folgemonats. -/
theorem anmeldung_beispiele :
    anmeldung false 1000 = .nichtAngefordert ∧ anmeldung false 0 = .nichtAngefordert ∧ anmeldung true 1000 = .abzugeben 1000 ∧
    anmeldung true 0 = .nullmeldung ∧ anmeldungFrist 2026 12 = ⟨2027, 1, 15⟩ ∧
    befreitVonAnmeldung true true = true ∧ befreitVonAnmeldung true false = false ∧ befreitVonAnmeldung false true = false := by
  decide

/-- Betriebsstätte: genau ein Monat (1. 1. bis 31. 1.) genügt nicht, ein Tag mehr schon; im Ausland nie. -/
theorem betriebsstaette_beispiele :
    mehrAlsEinMonat ⟨2026, 1, 1⟩ ⟨2026, 1, 31⟩ = false ∧ mehrAlsEinMonat ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = true ∧
    mehrAlsEinMonat ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ = false ∧ mehrAlsEinMonat ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = true ∧
    anlageIstBetriebsstaette true ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ .ja = .ja ∧ anlageIstBetriebsstaette true ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ .offen = .offen ∧
    anlageIstBetriebsstaette false ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ .ja = .nein ∧ anlageIstBetriebsstaette true ⟨2026, 1, 1⟩ ⟨2026, 1, 31⟩ .offen = .nein ∧
    anlageIstBetriebsstaette true ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ .nein = .nein := by decide

/-- Heimathafen: nur bei österreichischem Handelsschiff und Reederei ohne inländische Niederlassung. -/
theorem heimathafen_beispiele :
    heimathafenIstBetriebsstaette true true = true ∧ heimathafenIstBetriebsstaette true false = false ∧
    heimathafenIstBetriebsstaette false true = false := by decide

/-- Haftung: Nichteinbehaltung und Nichtabfuhr; Haftung bleibt in den Fällen § 83 Abs 2 Z 1 und 4 und Abs 3;
    in den übrigen sagt der Text nichts. -/
theorem haftung_beispiele :
    haftungsbetragCent 10000 4000 = 6000 ∧ haftungsbetragCent 10000 10000 = 0 ∧ haftungsbetragCent 10000 12000 = 0 ∧
    haftungBleibt .z1 = some true ∧ haftungBleibt .z4 = some true ∧ haftungBleibt .abs3 = some true ∧
    haftungBleibt .z2 = none ∧ haftungBleibt .z3 = none ∧ haftungBleibt .z5 = none := by decide

/-- RS0115086: nur beides zusammen begründet das Haftungsschuldverhältnis. -/
theorem haftungsschuld_rs0115086 :
    haftungsschuldEntstanden true true = true ∧ haftungsschuldEntstanden true false = false ∧
    haftungsschuldEntstanden false true = false := by decide

/-- Der Arbeitnehmer ist Steuerschuldner. -/
theorem arbeitnehmer_ist_schuldner : steuerschuldner = .arbeitnehmer := rfl

/-- Keine Umstände des § 83. -/
def keineUmstaende : Umstaende83 :=
  { veranlagungspflicht41Abs1 := false, arbeitgeberOhneBetriebsstaetteNichtVorschriftsmaessig := false,
    nachversteuerung18Abs4 := false, veranlagungAufAntrag := false, auslaendischePensionskasseNichtErhoben := false }

/-- Jede der fünf Ziffern des Abs 2 führt zur unmittelbaren Inanspruchnahme, auch bei verneintem Zusammenwirken
    (feststehend schlägt offen); Abs 3 nur „kann“; offen bleibt offen; sonst nicht geregelt. -/
theorem inanspruchnahme_beispiele :
    inanspruchnahme { keineUmstaende with veranlagungspflicht41Abs1 := true } = .unmittelbar ∧
    inanspruchnahme { keineUmstaende with arbeitgeberOhneBetriebsstaetteNichtVorschriftsmaessig := true } = .unmittelbar ∧
    inanspruchnahme { keineUmstaende with nachversteuerung18Abs4 := true } = .unmittelbar ∧
    inanspruchnahme { keineUmstaende with veranlagungAufAntrag := true } = .unmittelbar ∧
    inanspruchnahme { keineUmstaende with auslaendischePensionskasseNichtErhoben := true } = .unmittelbar ∧
    inanspruchnahme { keineUmstaende with veranlagungAufAntrag := true, vorsaetzlichesZusammenwirken := .offen } = .unmittelbar ∧
    inanspruchnahme { keineUmstaende with vorsaetzlichesZusammenwirken := .ja } = .kannUnmittelbar ∧
    inanspruchnahme { keineUmstaende with vorsaetzlichesZusammenwirken := .offen } = .offen ∧
    inanspruchnahme { keineUmstaende with vorsaetzlichesZusammenwirken := .nein } = .nichtGeregelt := by decide

/-- § 82a: 5 % und 8 %; die Haftung ist durch die Abgaben und den Höchstbetrag begrenzt. -/
theorem haftung_82a_beispiele :
    haftungsHoechstbetragCent 100000 .bauleistung = 5000 ∧ haftungsHoechstbetragCent 100000 .arbeitskraefteueberlassung = 8000 ∧
    haftungCent 100000 .bauleistung 3000 = 3000 ∧ haftungCent 100000 .bauleistung 7000 = 5000 ∧
    haftungCent 100000 .arbeitskraefteueberlassung 7000 = 7000 ∧ haftungCent 100000 .arbeitskraefteueberlassung 9000 = 8000 := by
  decide

/-- Umfang: Abgaben, die bis zum 15. des Folgemonats der Leistung fällig werden, am 15. noch, am 16. nicht. -/
theorem umfang_beispiele :
    haftungUmfasstAbgabe 2026 5 ⟨2026, 6, 15⟩ = true ∧ haftungUmfasstAbgabe 2026 5 ⟨2026, 6, 16⟩ = false ∧
    haftungUmfasstAbgabe 2026 12 ⟨2027, 1, 15⟩ = true ∧ haftungUmfasstAbgabe 2026 12 ⟨2027, 1, 16⟩ = false := by decide

/-- Leistung des Werklohnes und Geltendmachung. -/
theorem leistung_und_geltendmachung :
    gilltAlsLeistung .zahlung = .ja ∧ gilltAlsLeistung .teilleistung = .ja ∧ gilltAlsLeistung .aufrechnung = .ja ∧
    gilltAlsLeistung .andere = .offen ∧ haftungGeltendMachbar true false = .ja ∧ haftungGeltendMachbar false true = .ja ∧
    haftungGeltendMachbar false false = .offen := by decide

/-- Entfallen: HFU-Liste, oder genau der Haftungsbetrag, gleichzeitig und an das Dienstleistungszentrum; weniger
    oder mehr, nicht gleichzeitig oder an einen anderen Empfänger: offen. -/
theorem entfallen_beispiele :
    haftungEntfaellt true 0 100000 .bauleistung false false = .ja ∧
    haftungEntfaellt false 5000 100000 .bauleistung true true = .ja ∧
    haftungEntfaellt false 4999 100000 .bauleistung true true = .offen ∧ haftungEntfaellt false 5001 100000 .bauleistung true true = .offen ∧
    haftungEntfaellt false 5000 100000 .bauleistung false true = .offen ∧ haftungEntfaellt false 5000 100000 .bauleistung true false = .offen ∧
    haftungEntfaellt false 8000 100000 .arbeitskraefteueberlassung true true = .ja ∧
    haftungEntfaellt false 5000 100000 .arbeitskraefteueberlassung true true = .offen := by
  decide

/-- Der Haftungsbetrag richtet sich nach dem zu leistenden, der Höchstbetrag nach dem geleisteten Werklohn:
    bei Teilleistung von 20 000 auf einen Auftrag von 100 000 (Cent) ist der Höchstbetrag 1 000, der Haftungsbetrag
    nach Z 2 aber 5 000. -/
theorem geleistet_und_zu_leisten_getrennt :
    haftungsHoechstbetragCent 20000 .bauleistung = 1000 ∧ haftungsbetragZ2Cent 100000 .bauleistung = 5000 ∧
    haftungEntfaellt false 1000 100000 .bauleistung true true = .offen ∧
    haftungEntfaellt false 5000 100000 .bauleistung true true = .ja := by decide

/-- Aufteilung der Haftungsbeträge: 80 zu 20 (der Rest geht an die Lohnsteuer), mit Verrechnungsweisung (beide
    Beträge, Summe gleich dem Betrag), ohne ASVG-Pflichten alles an § 82a; Weisung über oder unter dem Betrag
    und Weisung mit Z 3 zugleich: offen. -/
theorem aufteilung_beispiele :
    aufteilung 1000 none false = some (800, 200) ∧ aufteilung 1001 none false = some (800, 201) ∧
    aufteilung 1000 (some (300, 700)) false = some (300, 700) ∧ aufteilung 1000 (some (1000, 1000)) false = none ∧
    aufteilung 1000 (some (300, 600)) false = none ∧ aufteilung 1000 (some (1000, 0)) false = some (1000, 0) ∧
    aufteilung 1000 none true = some (0, 1000) ∧ aufteilung 1000 (some (300, 700)) true = none := by decide

/-- Schuldbefreiung: die Schuld sinkt um den Haftungsbetrag, nicht unter null; die Insolvenzordnung erfasst ihn
    nicht. -/
theorem schuldbefreiung_beispiele :
    schuldNachHaftungsbetragCent 10000 5000 = 5000 ∧ schuldNachHaftungsbetragCent 3000 5000 = 0 ∧
    unterliegtInsolvenzordnungAbschnitt2 = false := by decide

/-- Verrechnung: zuerst fällige Lohnabgaben, der Rest nach § 214 Abs 1 BAO. -/
theorem verrechnung_beispiele :
    verrechnung 5000 3000 = (3000, 2000) ∧ verrechnung 5000 8000 = (5000, 0) ∧ verrechnung 5000 0 = (0, 5000) := by decide

/-- Die Fälligkeit im November ist der 15. Dezember desselben Jahres (kein Sprung über den Jahreswechsel). -/
theorem faelligkeit_november :
    fuenfzehnterDesFolgemonats 2026 11 = ⟨2026, 12, 15⟩ ∧ abfuhrFaelligkeit 2026 11 = ⟨2026, 12, 15⟩ ∧
    anmeldungFrist 2026 11 = ⟨2026, 12, 15⟩ ∧ fuenfzehnterDesFolgemonats 2026 1 = ⟨2026, 2, 15⟩ ∧
    haftungUmfasstAbgabe 2026 11 ⟨2026, 12, 15⟩ = true ∧ haftungUmfasstAbgabe 2026 11 ⟨2026, 12, 16⟩ = false := by decide

/-- § 79 Abs 2 Satz 1 in der Fassung des BGBl. I Nr. 129/2026 (§ 124b Z 513: erstmalig für Lohnzahlungszeiträume
    nach dem 31. Dezember 2025): Auch wenn nach dem 15. Jänner bis zum 15. Februar nur eine Neuberechnung der
    Lohnsteuer für das Vorjahr vorgenommen wird, ist die Lohnsteuer bis zum 15. Februar abzuführen (`kj` ist das
    laufende Jahr, `tag` der Tag der Neuberechnung). `none` für `kj` vor 2027 (dort sagt Abs 2 nur etwas zu
    Bezügen) und außerhalb der Spanne. Fällt der 15. Februar auf einen Samstag, Sonntag, Feiertag, Karfreitag oder
    24. Dezember, rücken Ende der Spanne und Fälligkeit auf den nächsten anderen Tag (§ 108 Abs 3, § 210 Abs 3 BAO).
    @key p79/abs2/satz1 -/
def abfuhrVorjahresNeuberechnung (kj : Nat) (tag : Datum) : Option Datum :=
  let ende := AustrianLawLean.Grundlagen.Fristende.fristendeBao108 ⟨kj, 2, 15⟩
  if 2027 ≤ kj && Datum.lt ⟨kj, 1, 15⟩ tag && Datum.le tag ende then some ende else none

theorem neuberechnung_abfuhr_grenzen :
    abfuhrVorjahresNeuberechnung 2027 ⟨2027, 1, 16⟩ = some ⟨2027, 2, 15⟩ ∧
    abfuhrVorjahresNeuberechnung 2027 ⟨2027, 1, 15⟩ = none ∧
    abfuhrVorjahresNeuberechnung 2027 ⟨2027, 2, 16⟩ = none ∧
    abfuhrVorjahresNeuberechnung 2026 ⟨2026, 2, 1⟩ = none ∧
    abfuhrVorjahresNeuberechnung 2031 ⟨2031, 2, 17⟩ = some ⟨2031, 2, 17⟩ ∧
    abfuhrVorjahresNeuberechnung 2031 ⟨2031, 2, 18⟩ = none := by decide +kernel

end AustrianLawLean.EStG.AbfuhrHaftung
