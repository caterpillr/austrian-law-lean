import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AlVG.ZustaendigkeitAntragVerfahren

/-!
# Kontrollmeldung, Anzeigepflicht, Auszahlung und Mitwirkung der Gemeinden (Art. 3 §§ 49 bis 55 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 3 § 49 (`NOR40174007`), Art. 3 § 50 (`NOR40149273`), Art. 3 § 51 (`NOR40210710`), Art. 3 § 52 (`NOR40030005`), Art. 3 § 53 (`NOR12109075`), Art. 3 § 54 (`NOR40210711`), Art. 3 § 55 (`NOR40262567`).

Dieses Modul schließt an die Zuständigkeit und das Antragsverfahren im Modul `AlVG.ZustaendigkeitAntragVerfahren` an. § 49 verpflichtet zur wöchentlichen persönlichen Kontrollmeldung bei der regionalen Geschäftsstelle und lässt Nachsicht, Herabsetzung und öftere Meldungen zu; wer sie trotz Belehrung ohne triftigen Grund unterlässt, verliert den Anspruch vom Tag der versäumten Meldung bis zur Geltendmachung des Fortbezuges. § 50 regelt die Anzeigepflicht (Aufnahme einer Tätigkeit unverzüglich, Änderungen der Verhältnisse ohne Verzug, spätestens binnen einer Woche). § 51 regelt die Zahlbarstellung (monatlich im Nachhinein auf ein Konto im Inland, im Europäischen Wirtschaftsraum oder in der Schweiz), die vorzeitige Auszahlung und den Einbehalt von Gebühren und Service-Entgelt. § 52 verlangt Zahlungen in Euro und Cent, § 53 regelt Auszahlungen an Dritte, § 54 enthält eine Verordnungsermächtigung und § 55 die Mitwirkung der Gemeinden. Die Frist der Anzeigepflicht läuft im Verfahren vor dem Arbeitsmarktservice und wird nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben. Nicht verschoben werden Zeiträume, die Dauern sind (die 62 Tage des § 49 Abs 2), und die Frist des Dachverbands zur Datenübermittlung (§ 51 Abs 4 Satz 3), weil sie nicht im Verfahren gegenüber einer Partei läuft.

Zitate:
* **Art. 3 § 49 AlVG:**
  * § 49 Abs 1 Satz 1: „Zur Sicherung des Anspruches auf den Bezug von Arbeitslosengeld bzw. Notstandshilfe hat sich der Arbeitslose wöchentlich mindestens einmal bei der nach seinem Wohnort zuständigen regionalen Geschäftsstelle persönlich zu melden.“
  * § 49 Abs 1 Satz 2: „Je nach der Situation auf dem Arbeitsmarkt kann die regionale Geschäftsstelle die Einhaltung von Kontrollmeldungen gänzlich nachsehen, die Zahl der einzuhaltenden Kontrollmeldungen herabsetzen oder öftere Kontrollmeldungen vorschreiben.“
  * § 49 Abs 1 Satz 3: „Die regionale Geschäftsstelle kann auch öftere Kontrollmeldungen vorschreiben, wenn der begründete Verdacht besteht, daß das Arbeitslosengeld bzw. die Notstandshilfe nicht gebührt.“
  * § 49 Abs 1 Satz 4: „Die näheren Bestimmungen über die Kontrollmeldungen trifft die Landesgeschäftsstelle.“
  * § 49 Abs 1 Satz 5: „Die Landesgeschäftsstelle kann auch andere Stellen als Meldestellen bezeichnen.“
  * § 49 Abs 2 Satz 1: „Ein Arbeitsloser, der trotz Belehrung über die Rechtsfolgen eine Kontrollmeldung unterläßt, ohne sich mit triftigen Gründen zu entschuldigen, verliert vom Tage der versäumten Kontrollmeldung an bis zur Geltendmachung des Fortbezuges den Anspruch auf Arbeitslosengeld bzw. Notstandshilfe.“
  * § 49 Abs 2 Satz 2: „Liegen zwischen dem Tag der versäumten Kontrollmeldung und der Geltendmachung mehr als 62 Tage, so erhält er für den übersteigenden Zeitraum kein Arbeitslosengeld bzw. keine Notstandshilfe.“
  * § 49 Abs 2 Satz 3: „Der Zeitraum des Anspruchsverlustes verkürzt sich um die Tage einer arbeitslosenversicherungspflichtigen Beschäftigung, die er in diesem Zeitraum ausgeübt hat.“
  * § 49 Abs 2 Satz 4: „Ist die Frage strittig, ob ein triftiger Grund für die Unterlassung der Kontrollmeldung vorliegt, so ist der Regionalbeirat anzuhören.“
* **Art. 3 § 50 AlVG:**
  * § 50 Abs 1 Satz 1: „Wer Leistungen aus der Arbeitslosenversicherung bezieht, ist verpflichtet, die Aufnahme einer Tätigkeit gemäß § 12 Abs. 3 unverzüglich der zuständigen regionalen Geschäftsstelle anzuzeigen.“
  * § 50 Abs 1 Satz 2: „Darüber hinaus ist jede andere für das Fortbestehen und das Ausmaß des Anspruches maßgebende Änderung der wirtschaftlichen Verhältnisse des Arbeitslosen sowie jede Wohnungsänderung der regionalen Geschäftsstelle ohne Verzug, spätestens jedoch binnen einer Woche seit dem Eintritt des Ereignisses anzuzeigen.“
  * § 50 Abs 1 Satz 3: „Bei Bezug von Arbeitslosengeld gemäß § 18 Abs. 5 trifft die Anzeigepflicht auch den Träger der Einrichtung.“
  * § 50 Abs 1 Satz 4: „Bei Bezug von Weiterbildungsgeld oder Bildungsteilzeitgeld trifft die Anzeigepflicht auch den Arbeitgeber.“
  * § 50 Abs 2: „Die regionale Geschäftsstelle ist berechtigt, das Vorliegen der Anspruchsvoraussetzungen durch zweckdienliche Erhebungen zu überprüfen.“
* **Art. 3 § 51 AlVG:**
  * § 51 Abs 1 Satz 1: „Die Mitwirkung bei der Berechnung und die Zahlbarstellung der Leistungen nach diesem Bundesgesetz (§ 6 Abs. 1) obliegen nach Maßgabe des § 2 Abs. 1 bis 4 des Bundesgesetzes über die Bundesrechenzentrum GmbH, BGBl. Nr. 757/1996, der Bundesrechenzentrum GmbH.“
  * § 51 Abs 1 Satz 2: „Generelle Änderungen in der Höhe dieser Leistungen sind auf Mitteilung des Arbeitsmarktservice von der Bundesrechenzentrum GmbH vorzunehmen, sofern sie automationsunterstützt durchführbar sind.“
  * § 51 Abs 2 Satz 1: „Die Auszahlung der Leistungen nach diesem Bundesgesetz erfolgt jeweils an einem bestimmten Tag im Monat für einen Monat im Nachhinein über die Österreichische Postsparkasse auf ein Konto des Leistungsbeziehers bei einer Kreditunternehmung im Inland, in einem anderen Mitgliedstaat des Europäischen Wirtschaftsraums oder in der Schweiz.“
  * § 51 Abs 2 Satz 2: „Ist die Überweisung auf ein Konto nicht möglich, so hat die Auszahlung der Leistungen in einer anderen geeigneten Weise zu erfolgen.“
  * § 51 Abs 2 Satz 3: „In besonders berücksichtigungswürdigen Fällen kann die regionale Geschäftsstelle jeweils eine Sonder- oder Zwischenauszahlung veranlassen.“
  * § 51 Abs 3 Satz 1: „In besonders berücksichtigungswürdigen Fällen, wie zB im Falle einer besonderen finanziellen Notlage oder einer Rückbuchung, kann die regionale Geschäftsstelle eine vorzeitige Auszahlung unter Bedachtnahme auf die vorliegenden Anspruchstage vornehmen.“
  * § 51 Abs 3 Satz 2: „Diese kann auch vor der Zuerkennung des Anspruches erfolgen, sofern mit der Zuerkennung gerechnet werden kann.“
  * § 51 Abs 3 Satz 3: „Eine wiederholte vorzeitige Auszahlung ist jedoch nicht vorzunehmen, wenn sie in der Absicht begehrt wird, die im Abs. 2 festgelegte monatliche Auszahlung zu umgehen.“
  * § 51 Abs 4 Satz 1: „Die von den Leistungsbeziehern zu entrichtende Gebühr für Krankenscheine (§ 135 Abs. 3 ASVG) und Zahnbehandlungsscheine (§ 153 Abs. 4 ASVG) sowie das Service-Entgelt (§ 31c Abs. 2 ASVG) sind vom auszuzahlenden Betrag einzubehalten.“
  * § 51 Abs 4 Satz 2: „Das Service-Entgelt ist höchstens bis zur Höhe der für den Monat November gebührenden Leistung Anfang Dezember an die Krankenkassen abzuführen.“
  * § 51 Abs 4 Satz 3: „Der Dachverband hat dem Arbeitsmarktservice alle zur Einhebung des Service-Entgelts notwendigen Daten jeweils bis 20. November eines Jahres elektronisch zur Verfügung zu stellen.“
* **Art. 3 § 52 AlVG:**
  * § 52: „Alle Zahlungen sind in Euro und Cent zu leisten.“
* **Art. 3 § 53 AlVG:**
  * § 53 Abs 1: „Solange ein zuschlagsberechtigter Angehöriger nicht in die häusliche Gemeinschaft des Arbeitslosen aufgenommen wird oder wenn ein Arbeitsloser seiner gesetzlichen Unterhaltspflicht gegenüber einem zuschlagsberechtigten Angehörigen nicht nachkommt, kann die regionale Geschäftsstelle anordnen, daß ein angemessener Teil des Arbeitslosengeldes dem Angehörigen oder der Person, Anstalt oder Behörde ausgezahlt wird, in deren Obhut er sich befindet.“
  * § 53 Abs 2: „Ist der Bezugsberechtigte handlungsunfähig, so ist die Leistung dessen gesetzlichem Vertreter oder dessen Bevollmächtigtem zur Verwendung für den Bezugsberechtigten auszuzahlen.“
  * § 53 Abs 3: „Ist der Bezugsberechtigte trunksüchtig oder rauschgiftsüchtig, so kann die Leistung verläßlichen Familienangehörigen oder der Aufenthaltsgemeinde zur Verwendung für den Bezugsberechtigten ausgezahlt werden.“
* **Art. 3 § 54 AlVG:**
  * § 54: „Die näheren Bestimmungen über die Auszahlung der Leistungen nach diesem Bundesgesetz werden durch Verordnung der Bundesministerin oder des Bundesministers für Arbeit, Soziales, Gesundheit und Konsumentenschutz im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen erlassen.“
* **Art. 3 § 55 AlVG:**
  * § 55 Abs 1: „Die Gemeinden sind auf Verlangen der Landesgeschäftsstelle verpflichtet, bei der Geltendmachung des Anspruches, bei der Kontrollmeldung und bei der Auszahlung des Arbeitslosengeldes mitzuwirken.“
  * § 55 Abs 2 Satz 1: „Den Gemeinden kann der ihnen aus der Mitwirkung nach Abs. 1 erwachsende Verwaltungsmehraufwand vergütet werden.“
  * § 55 Abs 2 Satz 2: „Das Ausmaß der Vergütung bestimmt der Bundesminister für soziale Verwaltung im Einvernehmen mit dem Bundesminister für Finanzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §49“ bis „AlVG §55“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 50 (1 Treffer), § 51 (1 Treffer), § 55 (1 Treffer), § 49, § 52, § 53 und § 54 je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH (zu Kontrollmeldung und Anzeigepflicht wäre die VwGH-Rechtsprechung die wichtigere Quelle).
* **RS0109800** (`ECLI:AT:OGH0002:1998:RS0109800`, 11Os194/97), zu § 50 Abs 1 AlVG und §§ 119, 120 BAO: »Die Offenlegungspflicht beschränkt sich auf abgabenrelevante Umstände. Darüberhinausgehende für den Steuertatbestand nicht maßgebliche Informationen (etwa über ein strafrechtlich zu ahndendes Verhalten des Abgabeschuldners beim Vertrieb) sind für die Steuerbemessung irrelevant und daher vom Abgabepflichtigen nicht gefordert.« Der Rechtssatz betrifft die abgabenrechtliche Offenlegungspflicht nach der Bundesabgabenordnung und nicht die Anzeigepflicht des Leistungsbeziehers (gelesen, nicht übertragen).
* **RS0114911** (`ECLI:AT:OGH0002:2001:RS0114911`, 10ObS47/01m, 2001-03-20), zu § 51 Abs 2: »Beim Arbeitslosengeld ist - anders als beim Gehalt - grundsätzlich Barauszahlung über die Postsparkasse, das heißt im Wege der Zustellung durch den Briefträger, vorgesehen. Die unbare Auszahlung ist nur auf Antrag des Leistungsbeziehers und überdies nur dann zulässig, wenn die in § 51 Abs 2 letzter Satz AlVG angeführten Voraussetzungen erfüllt sind. Aus diesem Grund dürfen Leistungsbezüge nur auf solche Konten des Leistungsberechtigten gutgeschrieben werden, über die er allein verfügungsberechtigt ist.« Der Rechtssatz beschreibt eine ältere Fassung des § 51 Abs 2 (Barauszahlung als Regel, Überweisung auf Antrag); die geltende Fassung nennt die Überweisung auf ein Konto als Regelfall. Das Modell folgt dem geltenden Text und überträgt den Rechtssatz nicht (gelesen, nicht übertragen).
* **RS0050761** (`ECLI:AT:OGH0002:1966:RS0050761`, 9Os62/66, 1966-07-15), zu „ALVG 1958 §55 Abs1“: »Wissentlich falsche Bestätigung der Arbeitslosigkeit einer Person durch den Bürgermeister einer Gemeinde ist Mißbrauch der Amtsgewalt.« Der Rechtssatz betrifft das Strafrecht und eine Fassung von 1958 (gelesen, nicht übertragen).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 49 Abs 2 Satz 1 und 2: „vom Tage der versäumten Kontrollmeldung an bis zur Geltendmachung des Fortbezuges“ und „zwischen dem Tag der versäumten Kontrollmeldung und der Geltendmachung mehr als 62 Tage“: Das Modell zählt die Tage von der versäumten Kontrollmeldung bis zum Tag der Geltendmachung als Unterschied der Tageszahlen (der Tag der versäumten Meldung zählt mit, der Tag der Geltendmachung nicht); liegt die Geltendmachung vor der versäumten Meldung, gibt das Modell `none`. Gegenlesart: „zwischen“ schließt beide Randtage aus; bei einem Unterschied von 63 Tagen liegen dann 62 Tage dazwischen und nichts übersteigt, nach dem Modell übersteigt ein Tag (`KontrollmeldungAuszahlung.ohneAnspruchUeber62OhneRandtage`, `KontrollmeldungAuszahlung.verlust_beispiele`) und führt den Anspruchsverlust (Satz 1) und den Zeitraum über 62 Tage (Satz 2) als zwei getrennte Größen, weil der Text offen lässt, ob Satz 2 den Verlust ergänzt oder den Zeitraum begrenzt (`KontrollmeldungAuszahlung.verlust_beispiele`).
* § 49 Abs 2 Satz 3: „Zeitraum des Anspruchsverlustes verkürzt sich um die Tage einer arbeitslosenversicherungspflichtigen Beschäftigung“: Das Modell kürzt nur den Verlustzeitraum des Satzes 1, nicht den Zeitraum über 62 Tage; der Text sagt dazu nichts.
* § 49 Abs 1 Satz 1: „persönlich“ und „bei der nach seinem Wohnort zuständigen regionalen Geschäftsstelle“ sind gerechnet: Es zählen nur persönliche Meldungen bei der Stelle, die `ZustaendigkeitAntragVerfahren.zustaendigeStelle` für die Kontrollmeldung ergibt (bei Wohnsitz im Ausland der letzte Beschäftigungsort nach § 44 Abs 2); ist die Stelle nicht zu ermitteln, ist das Ergebnis `offen` (`KontrollmeldungAuszahlung.kontrollmeldung_beispiele`).
* § 49 Abs 1 Satz 2 und 3: Ob die Lage auf dem Arbeitsmarkt eine Nachsicht oder eine öftere Meldung erlaubt und ob der Verdacht „begründet“ ist, sind Wertungen (`offen` bei fehlender Feststellung); das Modell fragt nur, ob die Vorschreibung zulässig ist, nicht ob sie im Ermessen geboten ist (`KontrollmeldungAuszahlung.vorschreibung_beispiele`).
* § 50 Abs 1 Satz 1: „unverzüglich“ ist Wertung; eine Frist nennt der Text hier nicht; das Modell gibt die Wertung „unverzüglich“ unverändert weiter (`offen`, solange sie nicht feststeht) und `nein`, wenn keine Anzeige erstattet wurde (`KontrollmeldungAuszahlung.anzeige_beispiele`).
* § 50 Abs 1 Satz 2: „ohne Verzug, spätestens jedoch binnen einer Woche seit dem Eintritt des Ereignisses“: Die Wochenfrist ist nach § 32 Abs 2 AVG berechnet und, weil die Anzeige im Verfahren vor dem Arbeitsmarktservice zu erstatten ist, nach § 33 Abs 2 AVG verschoben; das ist eine Annahme (siehe unten). Wer binnen der Frist anzeigt, aber nicht „ohne Verzug“, ist `offen`, nicht `ja`.
* § 51 Abs 2 Satz 1: „Konto ... bei einer Kreditunternehmung im Inland, in einem anderen Mitgliedstaat des Europäischen Wirtschaftsraums oder in der Schweiz“: Das Modell prüft die Lage des Kontos; „Kreditunternehmung“ und der „bestimmte Tag im Monat“ sind Eingabe (`KontrollmeldungAuszahlung.auszahlung_beispiele`).
* § 51 Abs 2 Satz 3 und Abs 3: Die Sonder- oder Zwischenauszahlung (Abs 2 Satz 3) hängt nur am besonders berücksichtigungswürdigen Fall; die Bedingungen des Abs 3 (Zuerkennung, Umgehungsabsicht) gelten für die vorzeitige Auszahlung. Ob ein besonders berücksichtigungswürdiger Fall vorliegt und ob die Absicht besteht, die monatliche Auszahlung zu umgehen, ist Wertung; das Modell liefert die Zulässigkeit, nicht das Ermessen („kann“) (`KontrollmeldungAuszahlung.vorzeitig_beispiele`).
* § 51 Abs 4 Satz 1: Übersteigt der Einbehalt den auszuzahlenden Betrag, sagt der Text nichts; das Modell gibt dann `none` (`KontrollmeldungAuszahlung.einbehalt_beispiele`).
* § 51 Abs 4 Satz 2: „Anfang Dezember“ ist kein Datum; das Modell begrenzt nur den abzuführenden Betrag.
* § 53 Abs 3: „kann die Leistung verläßlichen Familienangehörigen oder der Aufenthaltsgemeinde zur Verwendung für den Bezugsberechtigten ausgezahlt werden“ ist eine Ermächtigung, kein Verbot anderer Empfänger. Das Modell fragt, ob Abs 3 zur Auszahlung an den Dritten ermächtigt: für sonstige Dritte `nein`; andere Gründe (Abs 1 und 2) sind damit nicht erfasst. „Verläßlich“ ist Wertung (`KontrollmeldungAuszahlung.dritte_beispiele`).
* § 53 Abs 1: Der Text spricht nur vom Arbeitslosengeld; für die Notstandshilfe gibt das Modell `offen` (`KontrollmeldungAuszahlung.dritte_beispiele`).
* § 55 Abs 1: „des Arbeitslosengeldes“ steht nur bei der Auszahlung; für die Geltendmachung und die Kontrollmeldung gibt das Modell bei jeder Leistungsart `ja`, für die Auszahlung der Notstandshilfe `offen` (`KontrollmeldungAuszahlung.gemeinde_beispiele`).

## Befunde

* **Kontrollmeldung: Mindestmeldungen, Vorschreibung (Nachsicht, Herabsetzung, öftere Meldungen) und Anhörung des Regionalbeirats (`KontrollmeldungAuszahlung.vorschreibung_beispiele`, `KontrollmeldungAuszahlung.kontrollmeldung_beispiele`).**
* **Anspruchsverlust bei versäumter Kontrollmeldung, Zeitraum über 62 Tage und Kürzung um Beschäftigungstage (`KontrollmeldungAuszahlung.verlust_beispiele`).**
* **Anzeigepflicht: wer anzuzeigen hat und die Wochenfrist mit Verschiebung (`KontrollmeldungAuszahlung.anzeige_beispiele`, `KontrollmeldungAuszahlung.pflichtige_beispiele`).**
* **Auszahlung auf ein Konto, Auszahlungsmonat, vorzeitige Auszahlung, Einbehalt, Abfuhr und Datenfrist (`KontrollmeldungAuszahlung.auszahlung_beispiele`, `KontrollmeldungAuszahlung.vorzeitig_beispiele`, `KontrollmeldungAuszahlung.einbehalt_beispiele`).**
* **Zahlungen in Euro und Cent (`KontrollmeldungAuszahlung.cent_beispiele`).**
* **Auszahlung an Dritte und Mitwirkung der Gemeinden (`KontrollmeldungAuszahlung.dritte_beispiele`, `KontrollmeldungAuszahlung.gemeinde_beispiele`).**

**Annahmen:** (1) Beträge sind Cent. (2) Ob eine Person belehrt wurde, ob sie die Meldung unterlassen hat und wann die Geltendmachung erfolgt ist, ist feststehende Eingabe; der triftige Grund, der „begründete“ Verdacht, die Lage am Arbeitsmarkt, „besonders berücksichtigungswürdig“ und „unverzüglich“ sind Wertungen. (3) Die Wochenfrist der Anzeige (§ 50 Abs 1 Satz 2) läuft im Verfahren vor dem Arbeitsmarktservice und wird nach § 33 Abs 2 AVG verschoben; Übergabe an die Post zählt nach § 33 Abs 3 AVG (`AVG.Fristen.rechtzeitigMitPostlauf`). (4) Die 62 Tage des § 49 Abs 2 Satz 2 sind eine Dauer und werden nicht verschoben. (5) Die Frist des 20. November (§ 51 Abs 4 Satz 3) ist eine Pflicht des Dachverbands gegenüber dem Arbeitsmarktservice und wird nicht verschoben.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen), nach der Überarbeitung aus der Prüfung und erneut am 22. Dezember 2026 (§ 53 Abs 3, gleiche Zahlen): 131 Mutanten, 123 gültig, 120 getötet, 3 überlebt, 8 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `Cent` (Typabkürzung auf Nat, kein Rechenwert; jede Änderung des Typs bricht die Definitionen, die damit rechnen) und `sonderauszahlungZulaessig` (reicht die Wertung nur weiter; von Hand mutiert mit verneinter Wertung: getötet). Überlebende: `vorschreibungZulaessig` (`Wertung.oder`), `vorzeitigeAuszahlungZulaessig` und `auszahlungAnDritten` (`Wertung.und`), jeweils mit vertauschten Argumenten: gleichwertig, weil `Wertung.oder` und `Wertung.und` kommutativ sind.

## Nicht modelliert

* @nicht-modelliert art3p49/abs1/satz4: Die näheren Bestimmungen über die Kontrollmeldungen trifft die Landesgeschäftsstelle: Verwaltungsregelung ohne Rechenfolge im Gesetz.
* @nicht-modelliert art3p49/abs1/satz5: Bezeichnung anderer Stellen als Meldestellen durch die Landesgeschäftsstelle: Verwaltungsermessen ohne Maßstab im Text.
* @nicht-modelliert art3p50/abs2: Überprüfung der Anspruchsvoraussetzungen durch zweckdienliche Erhebungen: Befugnis der Behörde ohne Voraussetzung und Rechtsfolge im Text.
* @nicht-modelliert art3p51/abs1/satz1: Mitwirkung der Bundesrechenzentrum GmbH bei Berechnung und Zahlbarstellung: Organisationsvorschrift mit Verweis auf ein anderes Gesetz.
* @nicht-modelliert art3p51/abs1/satz2: Generelle Änderungen der Leistungshöhe durch die Bundesrechenzentrum GmbH: Verwaltungsvorgang ohne Rechtsfolge für den Leistungsbezieher im Text.
* @nicht-modelliert art3p54: Verordnungsermächtigung für nähere Bestimmungen über die Auszahlung: keine Rechtsregel für Einzelfälle.
* @nicht-modelliert art3p55/abs2/satz1: Vergütung des Verwaltungsmehraufwands der Gemeinden: Ermessen ohne Maßstab, Verhältnis zwischen Gemeinde und Bund.
* @nicht-modelliert art3p55/abs2/satz2: Ausmaß der Vergütung durch den Bundesminister im Einvernehmen mit dem Bundesminister für Finanzen: Zuständigkeitsregel ohne Rechenfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 50, 51, 52, 53, 54, 55 AlVG | `verlust_beispiele`, `anzeige_beispiele`, `cent_beispiele`

namespace AustrianLawLean.AlVG.KontrollmeldungAuszahlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen rechtzeitigMitPostlauf tagNr kalender2026)

/-- Beträge in Cent. -/
abbrev Cent := Nat

/-! ## § 49: Kontrollmeldung -/

/-- Wie viele Kontrollmeldungen die regionale Geschäftsstelle vorschreibt. -/
inductive Vorschreibung where
  /-- Die Regel: wöchentlich mindestens einmal. -/
  | regel
  /-- Die Einhaltung ist gänzlich nachgesehen. -/
  | nachgesehen
  /-- Die Zahl der Kontrollmeldungen ist herabgesetzt (auf `n` je Woche). -/
  | herabgesetzt (n : Nat)
  /-- Es sind öftere Kontrollmeldungen vorgeschrieben (`n` je Woche). -/
  | oefter (n : Nat)
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Wöchentlich mindestens einmal; die Zahl der je Woche einzuhaltenden Meldungen nach der Vorschreibung. -/
def sollProWoche : Vorschreibung → Nat
  | .regel => 1
  | .nachgesehen => 0
  | .herabgesetzt n => n
  | .oefter n => n

/-- Abs 1 Satz 2 und 3: Ob die Vorschreibung zulässig ist. Nachsicht oder Herabsetzung hängen von der Lage auf dem Arbeitsmarkt ab, öftere Meldungen
    auch von einem begründeten Verdacht, dass die Leistung nicht gebührt.
    @key art3p49/abs1/satz2, art3p49/abs1/satz3 -/
def vorschreibungZulaessig (v : Vorschreibung) (arbeitsmarktlage verdacht : Wertung) : Wertung :=
  match v with
  | .regel => .ja
  | .nachgesehen => arbeitsmarktlage
  | .herabgesetzt _ => arbeitsmarktlage
  | .oefter _ => Wertung.oder arbeitsmarktlage verdacht

theorem vorschreibung_beispiele :
    vorschreibungZulaessig .regel .nein .nein = .ja ∧
    vorschreibungZulaessig .nachgesehen .ja .nein = .ja ∧ vorschreibungZulaessig .nachgesehen .nein .ja = .nein ∧
    vorschreibungZulaessig (.herabgesetzt 0) .offen .ja = .offen ∧
    vorschreibungZulaessig (.oefter 2) .nein .ja = .ja ∧ vorschreibungZulaessig (.oefter 2) .nein .nein = .nein ∧
    vorschreibungZulaessig (.oefter 2) .offen .ja = .ja ∧ vorschreibungZulaessig (.oefter 2) .offen .nein = .offen := by
  decide

/-- Eine erstattete Kontrollmeldung: persönlich oder nicht, und bei welcher Geschäftsstelle (Gebietsnummer). -/
structure Meldung where
  persoenlich : Bool
  stelle : ZustaendigkeitAntragVerfahren.Gebiet
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Die Kontrollmeldung ist persönlich bei der nach dem Wohnort zuständigen regionalen Geschäftsstelle zu erstatten; die Pflicht ist erfüllt,
    wenn so viele persönliche Meldungen bei der zuständigen Stelle (Modul `ZustaendigkeitAntragVerfahren`, § 44 Abs 1 und 2: bei Wohnsitz im Ausland der
    letzte Beschäftigungsort) vorliegen, wie die Vorschreibung verlangt. Ist die Stelle nicht zu ermitteln, ist das Ergebnis `offen`; bei Nachsicht (null
    Meldungen) ist es `ja`.
    @key art3p49/abs1/satz1 -/
def kontrollmeldungErfuellt (v : Vorschreibung) (p : ZustaendigkeitAntragVerfahren.Person) (meldungen : List Meldung) : Wertung :=
  if sollProWoche v = 0 then .ja
  else
    match ZustaendigkeitAntragVerfahren.zustaendigeStelle p .kontrollmeldung with
    | .regionaleGeschaeftsstelle g =>
      Wertung.ofBool (decide (sollProWoche v ≤ (meldungen.filter fun m => m.persoenlich && m.stelle == g).length))
    | _ => .offen

theorem kontrollmeldung_beispiele :
    -- beispielPerson: Wohnsitz in Gebiet 1
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩] = .ja ∧
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [] = .nein ∧
    -- nicht persönlich oder bei einer anderen Stelle zählt nicht
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [⟨false, 1⟩] = .nein ∧
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 2⟩] = .nein ∧
    kontrollmeldungErfuellt .nachgesehen ZustaendigkeitAntragVerfahren.beispielPerson [] = .ja ∧
    kontrollmeldungErfuellt (.herabgesetzt 1) ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩] = .ja ∧
    kontrollmeldungErfuellt (.oefter 3) ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩, ⟨true, 1⟩] = .nein ∧
    kontrollmeldungErfuellt (.oefter 3) ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩, ⟨true, 1⟩, ⟨true, 1⟩] = .ja ∧
    -- Wohnsitz im Ausland: der letzte Beschäftigungsort (Gebiet 3) ist maßgebend
    kontrollmeldungErfuellt .regel { ZustaendigkeitAntragVerfahren.beispielPerson with wohnsitzImAuslandBezugZulaessig := true } [⟨true, 3⟩] = .ja ∧
    kontrollmeldungErfuellt .regel { ZustaendigkeitAntragVerfahren.beispielPerson with wohnsitzImAuslandBezugZulaessig := true } [⟨true, 1⟩] = .nein ∧
    -- Stelle nicht zu ermitteln
    kontrollmeldungErfuellt .regel { ZustaendigkeitAntragVerfahren.beispielPerson with anknuepfung := ⟨some 9, none, none⟩ } [⟨true, 1⟩] = .offen := by
  decide

/-- Die Lage nach einer versäumten Kontrollmeldung. -/
structure Versaeumnis where
  /-- Der Arbeitslose wurde über die Rechtsfolgen belehrt. -/
  belehrt : Bool
  /-- Die Kontrollmeldung wurde unterlassen. -/
  unterlassen : Bool
  /-- Ob er sich mit triftigen Gründen entschuldigt hat. -/
  triftigerGrund : Wertung
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1: Der Anspruchsverlust tritt ein, wenn trotz Belehrung eine Kontrollmeldung unterlassen wird, ohne sich mit triftigen Gründen zu entschuldigen.
    @key art3p49/abs2/satz1 -/
def verlustTritt (v : Versaeumnis) : Wertung :=
  Wertung.und (Wertung.ofBool (v.belehrt && v.unterlassen)) (Wertung.nicht v.triftigerGrund)

/-- Abs 2 Satz 1 und 2: Die Tage zwischen dem Tag der versäumten Kontrollmeldung und dem Tag der Geltendmachung (Unterschied der Tageszahlen). -/
def zeitraum (versaeumt geltendmachung : Tag) : Option Nat :=
  if versaeumt ≤ geltendmachung then some (geltendmachung - versaeumt) else none

/-- Abs 2 Satz 2: Liegen mehr als 62 Tage dazwischen, gibt es für den übersteigenden Zeitraum kein Arbeitslosengeld bzw. keine Notstandshilfe; die Zahl
    der übersteigenden Tage. Eine Dauer, nicht verschoben.
    @key art3p49/abs2/satz2 -/
def ohneAnspruchUeber62 (versaeumt geltendmachung : Tag) : Option Nat :=
  (zeitraum versaeumt geltendmachung).map (· - 62)

/-- Gegenlesart zu „zwischen“ (Satz 2): Schließt „zwischen“ beide Randtage aus, liegen bei einem Unterschied der Tageszahlen von `d` genau `d - 1` Tage
    dazwischen; der übersteigende Zeitraum ist dann um einen Tag kürzer. -/
def ohneAnspruchUeber62OhneRandtage (versaeumt geltendmachung : Tag) : Option Nat :=
  (zeitraum versaeumt geltendmachung).map (fun d => (d - 1) - 62)

/-- Abs 2 Satz 3: Der Zeitraum des Anspruchsverlustes verkürzt sich um die Tage einer arbeitslosenversicherungspflichtigen Beschäftigung in diesem Zeitraum.
    @key art3p49/abs2/satz3 -/
def verlorenTage (versaeumt geltendmachung : Tag) (beschaeftigungstage : Nat) : Option Nat :=
  (zeitraum versaeumt geltendmachung).map (· - beschaeftigungstage)

/-- Abs 2 Satz 4: Ist strittig, ob ein triftiger Grund vorliegt, ist der Regionalbeirat anzuhören.
    @key art3p49/abs2/satz4 -/
def regionalbeiratAnzuhoeren (strittig : Bool) : Bool := strittig

theorem verlust_beispiele :
    verlustTritt ⟨true, true, .nein⟩ = .ja ∧ verlustTritt ⟨true, true, .ja⟩ = .nein ∧ verlustTritt ⟨true, true, .offen⟩ = .offen ∧
    verlustTritt ⟨false, true, .offen⟩ = .nein ∧ verlustTritt ⟨true, false, .nein⟩ = .nein ∧
    zeitraum 100 110 = some 10 ∧ zeitraum 100 100 = some 0 ∧ zeitraum 110 100 = none ∧
    ohneAnspruchUeber62 100 162 = some 0 ∧ ohneAnspruchUeber62 100 163 = some 1 ∧ ohneAnspruchUeber62 100 110 = some 0 ∧
    ohneAnspruchUeber62 110 100 = none ∧
    -- Gegenlesart: bei 63 Tagen Unterschied liegen 62 Tage dazwischen, nichts übersteigt
    ohneAnspruchUeber62OhneRandtage 100 163 = some 0 ∧ ohneAnspruchUeber62OhneRandtage 100 164 = some 1 ∧
    ohneAnspruchUeber62OhneRandtage 100 100 = some 0 ∧ ohneAnspruchUeber62OhneRandtage 110 100 = none ∧
    verlorenTage 100 110 3 = some 7 ∧ verlorenTage 100 110 0 = some 10 ∧ verlorenTage 100 110 10 = some 0 ∧ verlorenTage 110 100 3 = none ∧
    regionalbeiratAnzuhoeren true = true ∧ regionalbeiratAnzuhoeren false = false := by
  decide

/-! ## § 50: Anzeigepflicht -/

/-- Wer Leistungen bezieht, für den die Anzeigepflicht auch andere trifft. -/
inductive Bezug where
  /-- Arbeitslosengeld nach § 18 Abs 5. -/
  | arbeitslosengeldParagraph18Abs5
  /-- Weiterbildungsgeld. -/
  | weiterbildungsgeld
  /-- Bildungsteilzeitgeld. -/
  | bildungsteilzeitgeld
  /-- Eine andere Leistung aus der Arbeitslosenversicherung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Anzeigepflichtigen. -/
inductive Pflichtiger where
  | leistungsbezieher
  | traegerDerEinrichtung
  | arbeitgeber
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1 bis 4: Anzeigepflichtig ist der Leistungsbezieher; bei Arbeitslosengeld nach § 18 Abs 5 auch der Träger der Einrichtung, bei Weiterbildungsgeld
    und Bildungsteilzeitgeld auch der Arbeitgeber.
    @key art3p50/abs1/satz1, art3p50/abs1/satz3, art3p50/abs1/satz4 -/
def pflichtige : Bezug → List Pflichtiger
  | .arbeitslosengeldParagraph18Abs5 => [.leistungsbezieher, .traegerDerEinrichtung]
  | .weiterbildungsgeld => [.leistungsbezieher, .arbeitgeber]
  | .bildungsteilzeitgeld => [.leistungsbezieher, .arbeitgeber]
  | .sonstige => [.leistungsbezieher]

theorem pflichtige_beispiele :
    pflichtige .sonstige = [.leistungsbezieher] ∧
    pflichtige .arbeitslosengeldParagraph18Abs5 = [.leistungsbezieher, .traegerDerEinrichtung] ∧
    pflichtige .weiterbildungsgeld = [.leistungsbezieher, .arbeitgeber] ∧
    pflichtige .bildungsteilzeitgeld = [.leistungsbezieher, .arbeitgeber] := by
  decide

/-- Abs 1 Satz 1: Die Aufnahme einer Tätigkeit nach § 12 Abs 3 ist unverzüglich anzuzeigen (Wertung, ob „unverzüglich“ erfüllt ist). Ob die Anzeige
    erstattet wurde, ist feststehend.
    @key art3p50/abs1/satz1 -/
def taetigkeitAngezeigt (angezeigt : Bool) (unverzueglich : Wertung) : Wertung :=
  if angezeigt then unverzueglich else .nein

/-- Abs 1 Satz 2: Das Ende der Wochenfrist seit dem Eintritt des Ereignisses (§ 32 Abs 2 AVG für Wochen, danach § 33 Abs 2 AVG). -/
def anzeigeFristEnde (k : Kalender) (eintritt : Tag) : Tag := fristEndeWochen k eintritt 1

/-- Abs 1 Satz 2: Jede andere für das Fortbestehen und das Ausmaß des Anspruches maßgebende Änderung der wirtschaftlichen Verhältnisse und jede
    Wohnungsänderung ist ohne Verzug, spätestens binnen einer Woche seit dem Eintritt des Ereignisses anzuzeigen. Rechtzeitig, wenn spätestens am Ende
    der Wochenfrist übergeben (Postlaufregel); ohne Verzug ist Wertung.
    @key art3p50/abs1/satz2 -/
def aenderungRechtzeitig (k : Kalender) (eintritt uebergabe : Tag) (ohneVerzug : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (rechtzeitigMitPostlauf (anzeigeFristEnde k eintritt) uebergabe)) ohneVerzug

theorem anzeige_beispiele :
    taetigkeitAngezeigt true .ja = .ja ∧ taetigkeitAngezeigt true .offen = .offen ∧ taetigkeitAngezeigt true .nein = .nein ∧
    taetigkeitAngezeigt false .ja = .nein ∧
    -- Eintritt Montag 5. 1. 2026: Wochenfrist bis Montag 12. 1. 2026
    anzeigeFristEnde kalender2026 (tagNr 2026 1 5) = tagNr 2026 1 12 ∧
    -- Eintritt Dienstag 1. 12. 2026: Ende am Feiertag 8. 12. 2026, verschoben auf Mittwoch 9. 12. 2026
    anzeigeFristEnde kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 9 ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 9) .ja = .ja ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 10) .ja = .nein ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 9) .offen = .offen ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 10) .offen = .nein := by
  decide +kernel

/-! ## § 51: Auszahlung -/

/-- Wo das Konto des Leistungsbeziehers geführt wird. -/
inductive Kontoort where
  | inland
  | andererEwrStaat
  | schweiz
  | andererStaat
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1: Konto bei einer Kreditunternehmung im Inland, in einem anderen Mitgliedstaat des Europäischen Wirtschaftsraums oder in der Schweiz. -/
def kontoortZulaessig : Kontoort → Bool
  | .inland => true
  | .andererEwrStaat => true
  | .schweiz => true
  | .andererStaat => false

/-- Der Weg der Auszahlung. -/
inductive Weg where
  | ueberweisungAufKonto
  | andereGeeigneteWeise
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1 und 2: Die Auszahlung erfolgt durch Überweisung auf ein zulässiges Konto; ist die Überweisung nicht möglich, in einer anderen geeigneten Weise.
    @key art3p51/abs2/satz1, art3p51/abs2/satz2 -/
def auszahlungsweg (konto : Option Kontoort) (ueberweisungMoeglich : Bool) : Weg :=
  match konto with
  | some o => if kontoortZulaessig o && ueberweisungMoeglich then .ueberweisungAufKonto else .andereGeeigneteWeise
  | none => .andereGeeigneteWeise

/-- Abs 2 Satz 1: Die Auszahlung erfolgt für einen Monat im Nachhinein, also im Folgemonat (Jahr, Monat); nach Dezember im Jänner des nächsten Jahres.
    @key art3p51/abs2/satz1 -/
def auszahlungsmonat (jahr monat : Nat) : Nat × Nat :=
  if monat = 12 then (jahr + 1, 1) else (jahr, monat + 1)

theorem auszahlung_beispiele :
    auszahlungsweg (some .inland) true = .ueberweisungAufKonto ∧ auszahlungsweg (some .andererEwrStaat) true = .ueberweisungAufKonto ∧
    auszahlungsweg (some .schweiz) true = .ueberweisungAufKonto ∧ auszahlungsweg (some .andererStaat) true = .andereGeeigneteWeise ∧
    auszahlungsweg (some .inland) false = .andereGeeigneteWeise ∧ auszahlungsweg none true = .andereGeeigneteWeise ∧
    auszahlungsmonat 2026 3 = (2026, 4) ∧ auszahlungsmonat 2026 11 = (2026, 12) ∧ auszahlungsmonat 2026 12 = (2027, 1) := by
  decide

/-- Abs 2 Satz 3: In besonders berücksichtigungswürdigen Fällen kann die regionale Geschäftsstelle jeweils eine Sonder- oder Zwischenauszahlung veranlassen.
    Das Ergebnis ist die Zulässigkeit (die Wertung „besonders berücksichtigungswürdig“); die Bedingungen des Abs 3 gelten hier nicht; das Ermessen ist nicht
    modelliert.
    @key art3p51/abs2/satz3 -/
def sonderauszahlungZulaessig (beruecksichtigungswuerdig : Wertung) : Wertung := beruecksichtigungswuerdig

/-- Abs 3: In besonders berücksichtigungswürdigen Fällen kann die regionale Geschäftsstelle eine vorzeitige Auszahlung vornehmen (Satz 1); sie kann auch vor
    der Zuerkennung erfolgen, sofern mit der Zuerkennung gerechnet werden kann (Satz 2); eine wiederholte vorzeitige Auszahlung ist nicht vorzunehmen, wenn
    sie in der Absicht begehrt wird, die monatliche Auszahlung zu umgehen (Satz 3; die Absicht ist Wertung). Das Ergebnis ist die Zulässigkeit; das Ermessen
    ist nicht modelliert.
    @key art3p51/abs3/satz1, art3p51/abs3/satz2, art3p51/abs3/satz3 -/
def vorzeitigeAuszahlungZulaessig (beruecksichtigungswuerdig : Wertung) (zuerkannt : Bool) (zuerkennungZuErwarten : Wertung)
    (wiederholt : Bool) (absichtUmgehung : Wertung) : Wertung :=
  Wertung.und (Wertung.und beruecksichtigungswuerdig (if zuerkannt then .ja else zuerkennungZuErwarten))
    (if wiederholt then Wertung.nicht absichtUmgehung else .ja)

/-- Abs 3 Satz 1: „unter Bedachtnahme auf die vorliegenden Anspruchstage“: Höchstbetrag der vorzeitigen Auszahlung (Tagessatz mal Anspruchstage, in Cent).
    @key art3p51/abs3/satz1 -/
def hoechstbetragVorzeitig (tagessatz : Cent) (anspruchstage : Nat) : Cent := tagessatz * anspruchstage

theorem vorzeitig_beispiele :
    sonderauszahlungZulaessig .ja = .ja ∧ sonderauszahlungZulaessig .nein = .nein ∧ sonderauszahlungZulaessig .offen = .offen ∧
    vorzeitigeAuszahlungZulaessig .ja true .nein false .nein = .ja ∧ vorzeitigeAuszahlungZulaessig .ja false .ja false .nein = .ja ∧
    vorzeitigeAuszahlungZulaessig .ja false .nein false .nein = .nein ∧ vorzeitigeAuszahlungZulaessig .ja false .offen false .nein = .offen ∧
    vorzeitigeAuszahlungZulaessig .nein true .ja false .nein = .nein ∧ vorzeitigeAuszahlungZulaessig .offen true .ja false .nein = .offen ∧
    -- wiederholt: die Absicht, die monatliche Auszahlung zu umgehen, schließt aus; fehlt sie, bleibt es bei der Zulässigkeit; ist sie offen, bleibt es offen
    vorzeitigeAuszahlungZulaessig .ja true .ja true .ja = .nein ∧ vorzeitigeAuszahlungZulaessig .offen true .ja true .ja = .nein ∧
    vorzeitigeAuszahlungZulaessig .ja true .ja true .nein = .ja ∧ vorzeitigeAuszahlungZulaessig .ja true .ja true .offen = .offen ∧
    -- nicht wiederholt: die Absicht spielt keine Rolle
    vorzeitigeAuszahlungZulaessig .ja true .ja false .ja = .ja ∧
    hoechstbetragVorzeitig 2500 10 = 25000 ∧ hoechstbetragVorzeitig 2500 0 = 0 := by
  decide

/-- Abs 4 Satz 1: Gebühr für Krankenscheine und Zahnbehandlungsscheine und Service-Entgelt sind vom auszuzahlenden Betrag einzubehalten. Übersteigt der Einbehalt
    den Betrag, sagt der Text nichts: `none`.
    @key art3p51/abs4/satz1 -/
def auszahlungNachEinbehalt (betrag gebuehr serviceEntgelt : Cent) : Option Cent :=
  if gebuehr + serviceEntgelt ≤ betrag then some (betrag - gebuehr - serviceEntgelt) else none

/-- Abs 4 Satz 2: Das Service-Entgelt ist höchstens bis zur Höhe der für den Monat November gebührenden Leistung an die Krankenkassen abzuführen.
    @key art3p51/abs4/satz2 -/
def abzufuehrendesEntgelt (serviceEntgelt novemberLeistung : Cent) : Cent := min serviceEntgelt novemberLeistung

/-- Abs 4 Satz 3: Der Dachverband hat die Daten jeweils bis 20. November eines Jahres zur Verfügung zu stellen. Eine Pflicht zwischen Rechtsträgern, keine
    Verfahrensfrist: nicht nach § 33 Abs 2 AVG verschoben.
    @key art3p51/abs4/satz3 -/
def datenRechtzeitig (jahr : Nat) (zurVerfuegungGestellt : Datum) : Bool :=
  decide (Datum.toTag zurVerfuegungGestellt ≤ Datum.toTag ⟨jahr, 11, 20⟩)

theorem einbehalt_beispiele :
    auszahlungNachEinbehalt 100000 600 1000 = some 98400 ∧ auszahlungNachEinbehalt 1600 600 1000 = some 0 ∧
    auszahlungNachEinbehalt 1599 600 1000 = none ∧
    abzufuehrendesEntgelt 1000 80000 = 1000 ∧ abzufuehrendesEntgelt 90000 80000 = 80000 ∧
    datenRechtzeitig 2026 ⟨2026, 11, 20⟩ = true ∧ datenRechtzeitig 2026 ⟨2026, 11, 21⟩ = false ∧
    -- 20. 11. 2027 ist ein Samstag: keine Verschiebung auf Montag 22. 11. 2027
    datenRechtzeitig 2027 ⟨2027, 11, 22⟩ = false := by
  decide +kernel

/-! ## § 52: Zahlung in Euro und Cent -/

/-- § 52: Alle Zahlungen sind in Euro und Cent zu leisten: der Betrag in Cent wird als ganze Euro und Rest-Cent geschrieben, ohne weitere Stelle.
    @key art3p52 -/
def euroUndCent (betrag : Cent) : Nat × Nat := (betrag / 100, betrag % 100)

theorem cent_beispiele :
    euroUndCent 0 = (0, 0) ∧ euroUndCent 99 = (0, 99) ∧ euroUndCent 100 = (1, 0) ∧ euroUndCent 123456 = (1234, 56) ∧
    ∀ b : Cent, (euroUndCent b).1 * 100 + (euroUndCent b).2 = b ∧ (euroUndCent b).2 < 100 := by
  refine ⟨rfl, rfl, rfl, rfl, fun b => ⟨?_, ?_⟩⟩ <;> simp [euroUndCent] <;> omega

/-! ## § 53: Auszahlung an Dritte -/

/-- Die Leistungsart. -/
inductive Leistungsart where
  | arbeitslosengeld
  | notstandshilfe
  deriving DecidableEq, Repr

/-- Abs 1: Solange ein zuschlagsberechtigter Angehöriger nicht in die häusliche Gemeinschaft aufgenommen wird oder wenn der Arbeitslose seiner gesetzlichen
    Unterhaltspflicht nicht nachkommt, kann die regionale Geschäftsstelle anordnen, dass ein angemessener Teil an den Angehörigen oder die Person, Anstalt oder
    Behörde in deren Obhut ausgezahlt wird. Der Text nennt nur das Arbeitslosengeld; für die Notstandshilfe ist das Ergebnis `offen`. Ermessen und die Höhe
    des „angemessenen Teils“ sind nicht modelliert.
    @key art3p53/abs1 -/
def anordnungZulaessig (art : Leistungsart) (inHaeuslicheGemeinschaftAufgenommen unterhaltspflichtErfuellt : Bool) : Wertung :=
  match art with
  | .arbeitslosengeld => Wertung.ofBool (!inHaeuslicheGemeinschaftAufgenommen || !unterhaltspflichtErfuellt)
  | .notstandshilfe => .offen

/-- Die Empfänger der Leistung bei Handlungsunfähigkeit. -/
inductive Empfaenger where
  | bezugsberechtigter
  | gesetzlicherVertreter
  | bevollmaechtigter
  deriving DecidableEq, Repr

/-- Wer den Bezugsberechtigten vertritt. -/
inductive Vertretung where
  | gesetzlich
  | bevollmaechtigt
  | keine
  deriving DecidableEq, Repr

/-- Abs 2: Ist der Bezugsberechtigte handlungsunfähig, ist die Leistung dessen gesetzlichem Vertreter oder dessen Bevollmächtigtem zur Verwendung für den
    Bezugsberechtigten auszuzahlen; ohne Vertreter sagt der Text nichts (`none`).
    @key art3p53/abs2 -/
def empfaenger (handlungsunfaehig : Bool) (v : Vertretung) : Option Empfaenger :=
  if handlungsunfaehig = false then some .bezugsberechtigter
  else
    match v with
    | .gesetzlich => some .gesetzlicherVertreter
    | .bevollmaechtigt => some .bevollmaechtigter
    | .keine => none

/-- Die möglichen Dritten bei Sucht. -/
inductive Dritter where
  | familienangehoeriger
  | aufenthaltsgemeinde
  | sonstiger
  deriving DecidableEq, Repr

/-- Abs 3: Ist der Bezugsberechtigte trunksüchtig oder rauschgiftsüchtig, kann die Leistung verlässlichen Familienangehörigen oder der Aufenthaltsgemeinde zur
    Verwendung für den Bezugsberechtigten ausgezahlt werden. Ergebnis: ob **Abs 3** zur Auszahlung an den Dritten ermächtigt. `nein` (etwa für sonstige Dritte) heißt nur, dass Abs 3 nicht
    ermächtigt; andere Gründe (Abs 1 und 2) sind nicht erfasst, und es ist kein Verbot.
    @key art3p53/abs3 -/
def auszahlungAnDritten (suechtig : Wertung) (d : Dritter) (verlaesslich : Wertung) : Wertung :=
  match d with
  | .familienangehoeriger => Wertung.und suechtig verlaesslich
  | .aufenthaltsgemeinde => suechtig
  | .sonstiger => .nein

theorem dritte_beispiele :
    anordnungZulaessig .arbeitslosengeld false true = .ja ∧ anordnungZulaessig .arbeitslosengeld true false = .ja ∧
    anordnungZulaessig .arbeitslosengeld true true = .nein ∧ anordnungZulaessig .notstandshilfe false false = .offen ∧
    empfaenger false .keine = some .bezugsberechtigter ∧ empfaenger true .gesetzlich = some .gesetzlicherVertreter ∧
    empfaenger true .bevollmaechtigt = some .bevollmaechtigter ∧ empfaenger true .keine = none ∧
    auszahlungAnDritten .ja .familienangehoeriger .ja = .ja ∧ auszahlungAnDritten .ja .aufenthaltsgemeinde .nein = .ja ∧
    auszahlungAnDritten .ja .familienangehoeriger .nein = .nein ∧ auszahlungAnDritten .ja .familienangehoeriger .offen = .offen ∧
    auszahlungAnDritten .nein .familienangehoeriger .offen = .nein ∧
    auszahlungAnDritten .offen .aufenthaltsgemeinde .ja = .offen ∧ auszahlungAnDritten .nein .aufenthaltsgemeinde .ja = .nein ∧
    -- andere Dritte: Abs 3 ermächtigt nicht (kein Verbot; Abs 1 und 2 sind nicht erfasst)
    auszahlungAnDritten .ja .sonstiger .ja = .nein ∧ auszahlungAnDritten .offen .sonstiger .offen = .nein := by
  decide

/-! ## § 55: Mitwirkung der Gemeinden -/

/-- Die Aufgaben, bei denen die Gemeinden mitwirken. -/
inductive Aufgabe where
  | geltendmachung
  | kontrollmeldung
  | auszahlung
  | sonstige
  deriving DecidableEq, Repr

/-- Abs 1: Die Gemeinden sind auf Verlangen der Landesgeschäftsstelle verpflichtet, bei der Geltendmachung des Anspruches, bei der Kontrollmeldung und bei
    der Auszahlung des Arbeitslosengeldes mitzuwirken. „des Arbeitslosengeldes“ steht nur bei der Auszahlung; Geltendmachung des Anspruches und Kontrollmeldung
    sind allgemein gefasst (§ 49 nennt Arbeitslosengeld und Notstandshilfe), das Ergebnis ist dort für jede Leistungsart `ja`. Bei der Auszahlung der
    Notstandshilfe ist es `offen`.
    @key art3p55/abs1 -/
def gemeindeMussMitwirken (art : Leistungsart) (verlangtVonLandesgeschaeftsstelle : Bool) (a : Aufgabe) : Wertung :=
  if verlangtVonLandesgeschaeftsstelle = false then .nein
  else
    match art, a with
    | _, .sonstige => .nein
    | .arbeitslosengeld, _ => .ja
    | .notstandshilfe, .auszahlung => .offen
    | .notstandshilfe, _ => .ja

theorem gemeinde_beispiele :
    gemeindeMussMitwirken .arbeitslosengeld true .geltendmachung = .ja ∧ gemeindeMussMitwirken .arbeitslosengeld true .kontrollmeldung = .ja ∧
    gemeindeMussMitwirken .arbeitslosengeld true .auszahlung = .ja ∧ gemeindeMussMitwirken .arbeitslosengeld true .sonstige = .nein ∧
    gemeindeMussMitwirken .arbeitslosengeld false .auszahlung = .nein ∧ gemeindeMussMitwirken .notstandshilfe true .auszahlung = .offen ∧
    gemeindeMussMitwirken .notstandshilfe true .geltendmachung = .ja ∧ gemeindeMussMitwirken .notstandshilfe true .kontrollmeldung = .ja ∧
    gemeindeMussMitwirken .notstandshilfe false .kontrollmeldung = .nein ∧
    gemeindeMussMitwirken .notstandshilfe true .sonstige = .nein := by
  decide

end AustrianLawLean.AlVG.KontrollmeldungAuszahlung
