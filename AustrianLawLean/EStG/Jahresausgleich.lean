import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Jahresausgleich, seine Durchführung und die Lohnsteuerkarte (§§ 72, 73, 74 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 72 (`NOR12051440`), § 73 (`NOR12052255`), § 74 (`NOR12050395`).
**Bezugszeitraum:** Die RIS-Dokumente der §§ 72, 73 und 74 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen). Daten aus späteren Jahren in diesem Modul sind reine Rechenbeispiele.
Das Modul bestimmt, wer den Jahresausgleich durchführt (Arbeitgeber, Finanzamt von Amts wegen, Finanzamt auf Antrag; § 72), wie er rechnet (Kürzungen, zwölf Monatsteile, Gegenüberstellung mit der einbehaltenen Lohnsteuer; § 73) und welche Fristen und Regeln für die Lohnsteuerkarte gelten (§ 74). Die Beträge stehen im Text in Schilling; das Modul rechnet in ganzen Schilling und rechnet nicht um. Die Veranlagung (§ 41) steht in `Veranlagung`, die Jahresrechnung der Arbeitnehmerveranlagung in `Lohnsteuer`. Die Lohnsteuer nach dem Lohnsteuertarif (§ 66) ist Eingabe.

Zitate:
* **§ 72 EStG 1988:**
  * § 72 Abs 1 Satz 1: „Der Arbeitgeber hat ohne Antragstellung einen Jahresausgleich durchzuführen, wenn der Arbeitnehmer in einem Kalenderjahr ständig nur von diesem Arbeitgeber Arbeitslohn (§ 25) erhalten hat, eine Lohnsteuerkarte ohne Ordnungszahl vorgelegt wurde und keine Freibeträge auf Grund einer Mitteilung zur Vorlage beim Arbeitgeber (§ 63) berücksichtigt wurden.“
  * § 72 Abs 1 Satz 2: „Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden gemäß § 16 Abs. 1 Z 3 lit. b bei Einkünften, die den Anspruch auf den Pensionistenabsetzbetrag begründen und tatsächlich geleistete Beiträge an gesetzlich anerkannte Kirchen und Religionsgesellschaften gemäß § 18 Abs. 1 Z 5 sind zu berücksichtigen, wenn dem Arbeitgeber die entsprechenden Belege bis 31. Jänner des Folgejahres vorgelegt werden.“
  * § 72 Abs 1 Satz 3: „Der Jahresausgleich ist vom Arbeitgeber auch für Arbeitnehmer durchzuführen, die infolge Krankheit oder Karenzurlaub für bestimmte Lohnzahlungszeiträume des Kalenderjahres keinen Arbeitslohn erhalten haben und bei denen keine Bezüge gemäß § 69 Abs. 2 und 3 vorliegen.“
  * § 72 Abs 1 Satz 4: „Wurde vom Arbeitgeber nach Ablauf des Kalenderjahres ein Lohnzettel (§ 84) ausgestellt, so ist die Durchführung eines Jahresausgleichs für das Jahr, für das der Lohnzettel ausgestellt ist, durch den Arbeitgeber unzulässig.“
  * § 72 Abs 2 Satz 1: „Liegen die Voraussetzungen für die Durchführung eines Jahresausgleichs von Amts wegen (Abs. 3) nicht vor, so hat das Finanzamt auf Antrag des Arbeitnehmers einen Jahresausgleich durchzuführen, wenn“
  * § 72 Abs 2 Z 1: „die Zuständigkeit des Arbeitgebers gemäß Abs. 1 nicht gegeben ist oder vom Arbeitgeber vor Durchführung eines Jahresausgleichs ein Lohnzettel (§ 84) ausgestellt wurde oder“
  * § 72 Abs 2 Z 2: „der Arbeitnehmer den Alleinverdienerabsetzbetrag oder den Alleinerzieherabsetzbetrag nicht fristgerecht geltend gemacht hat oder ein Unterhaltsabsetzbetrag im Sinne des § 57 Abs. 2 Z 3 lit. b geltend gemacht wird oder“
  * § 72 Abs 2 Z 3: „ein Freibetragsbescheid ausgestellt wurde oder vom Arbeitnehmer Werbungskosten, Sonderausgaben oder außergewöhnliche Belastungen geltend gemacht werden oder“
  * § 72 Abs 2 Z 4: „der Alleinverdienerabsetzbetrag bei mindestens einem Kind (§ 106 Abs. 1) oder der Alleinerzieherabsetzbetrag gutzuschreiben ist (§ 33 Abs. 8).“
  * § 72 Abs 2 Schlussteil Satz 1: „Erklärungen für die Durchführung eines Jahresausgleichs von Amts wegen sowie Einkommensteuererklärungen, wenn eine Veranlagung (§ 41 Abs. 2) nicht durchzuführen ist, gelten als solche Anträge.“
  * § 72 Abs 2 Schlussteil Satz 2: „Der Antrag kann bis zum Ende des zweitfolgenden Kalenderjahres beim Wohnsitzfinanzamt oder einem anderen sich aus § 57 Abs. 4 Bundesabgabenordnung ergebenden Finanzamt gestellt werden.“
  * § 72 Abs 3 Satz 1: „Das Wohnsitzfinanzamt des Arbeitnehmers hat einen Jahresausgleich von Amts wegen durchzuführen, wenn“
  * § 72 Abs 3 Z 1 Satz 1: „im Kalenderjahr steuerpflichtige Einkünfte zumindest zeitweise gleichzeitig von zwei oder mehreren Arbeitgebern (§ 47) bezogen worden sind, deren Summe 120 000 S übersteigt.“
  * § 72 Abs 3 Z 1 Satz 2: „Dies gilt auch, wenn ein Arbeitnehmer vom selben Arbeitgeber mehrere Bezüge im Sinne des § 71 zweiter Satz erhalten hat,“
  * § 72 Abs 3 Z 2: „Bezüge gemäß § 69 Abs. 2 und 3 zugeflossen sind und die Summe der nichtselbständigen Einkünfte insgesamt 120 000 S übersteigt,“
  * § 72 Abs 3 Z 3: „in einem Freibetragsbescheid berücksichtigte besondere Verhältnisse gemäß § 63 Abs. 1 im betreffenden Kalenderjahr nicht in der berücksichtigten Höhe getätigt wurden, ein Jahresausgleich gemäß Abs. 2 nicht beantragt wurde und eine Veranlagung nicht durchzuführen ist,“
  * § 72 Abs 3 Z 4: „der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag berücksichtigt wurde, aber die Voraussetzungen nicht vorlagen und weder ein Jahresausgleich gemäß Abs. 2 beantragt wurde noch eine Veranlagung durchzuführen ist.“
  * § 72 Abs 3 Schlussteil Satz 1: „Zur Durchführung des Jahresausgleichs haben die Arbeitgeber dem Wohnsitzfinanzamt ohne Aufforderung bis zum 31. Jänner des folgenden Kalenderjahres Lohnzettel (§ 84) jener Arbeitnehmer zu übermitteln, die keine oder eine Lohnsteuerkarte mit Ordnungszahl vorgelegt haben.“
  * § 72 Abs 3 Schlussteil Satz 2: „Dies kann entfallen, wenn die entsprechenden Daten im Wege eines Datenträgeraustausches übermittelt werden.“
  * § 72 Abs 3 Schlussteil Satz 3: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt der Meldung und das Verfahren des Datenträgeraustausches mit Verordnung festzulegen.“
  * § 72 Abs 4: „Ein Jahresausgleich gemäß Abs. 2 oder 3 hat zu unterbleiben, wenn die Einkünfte aus nichtselbständiger Arbeit gemäß § 41 zur Einkommensteuer veranlagt werden.“
  * § 72 Abs 5: „Eine Abgabenfestsetzung hat zu unterbleiben, wenn der Jahresausgleich eine Nachforderung von nicht mehr als 100 S ergibt.“
  * § 72 Abs 6: „Auf Anträgen auf Durchführung eines Jahresausgleichs (Abs. 2) sowie auf Erklärungen für die Durchführung eines Jahresausgleichs von Amts wegen ist die Versicherungsnummer gemäß § 31 ASVG anzugeben.“
* **§ 73 EStG 1988:**
  * § 73 Abs 1 Satz 1: „Bei Durchführung des Jahresausgleichs ist die Lohnsteuer neu zu berechnen.“
  * § 73 Abs 1 Satz 2: „In diese Berechnung sind Bezüge nicht einzubeziehen, die gemäß §§ 67 oder 68 steuerfrei bleiben oder mit den festen Steuersätzen des § 67 oder mit den Pauschsätzen des § 69 Abs. 1 zu versteuern waren.“
  * § 73 Abs 1 Satz 3: „Ungeachtet des vorläufigen Steuerabzugs gemäß § 69 Abs. 2 gilt ein Siebentel dieser Bezüge als ein Bezug, der mit dem festen Steuersatz des § 67 Abs. 1 zu versteuern war und von dem 6% Lohnsteuer einbehalten wurde.“
  * § 73 Abs 2 Satz 1: „Unter Beachtung des Abs. 1 zweiter Satz ist bei der Neuberechnung der im Kalenderjahr tatsächlich zugeflossene steuerpflichtige Arbeitslohn (§ 25)“
  * § 73 Abs 2 Z 1 Satz 1: „durch das Finanzamt um“
  * § 73 Abs 2 Z 1 Strich 1: „Werbungskosten (§ 16)“
  * § 73 Abs 2 Z 1 Strich 2: „Sonderausgaben (§ 18 Abs. 1 bis 5)“
  * § 73 Abs 2 Z 1 Strich 3: „außergewöhnliche Belastungen (§§ 34 und 35)“
  * § 73 Abs 2 Z 1 Strich 4: „den Landarbeiterfreibetrag (§ 104)“
  * § 73 Abs 2 Z 1 Strich 5: „den Freibetrag gemäß § 105“
  * § 73 Abs 2 Z 2 Satz 1: „durch den Arbeitgeber um“
  * § 73 Abs 2 Z 2 Strich 1: „Pauschbeträge gemäß §§ 16 Abs. 3 und 18 Abs. 2“
  * § 73 Abs 2 Z 2 Strich 2: „Beträge gemäß § 62 Abs. 2 Z 1 bis 5, 7 bis 9“
  * § 73 Abs 2 Z 2 Strich 3: „tatsächlich geleistete Beiträge an gesetzlich anerkannte Kirchen und Religionsgesellschaften gemäß § 18 Abs. 1 Z 5“
  * § 73 Abs 2 Z 2 Strich 4: „bei Einkünften, die den Anspruch auf den Pensionistenabsetzbetrag begründen, Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden und Interessenvertretungen, die nicht nach § 62 Abs. 2 Z 1 zu berücksichtigen waren,“
  * § 73 Abs 2 Schlussteil Satz 1: „zu kürzen.“
  * § 73 Abs 2 Schlussteil Satz 2: „Der sich so ergebende Unterschiedsbetrag ist in zwölf gleichen Teilen auf die Monate des Kalenderjahres als Lohnzahlungszeiträume zu verteilen.“
  * § 73 Abs 2 Schlussteil Satz 3: „Auf den sich so ergebenden Monatslohn wird unter Berücksichtigung der Steuerabsetzbeträge (§ 57 Abs. 1 bis 4) der Lohnsteuertarif angewendet.“
  * § 73 Abs 3 Satz 1: „Die Summe der auf die zwölf monatlichen Lohnzahlungszeiträume entfallenden Lohnsteuer ist der einbehaltenen Lohnsteuer gegenüberzustellen, wobei jedoch die von solchen Bezügen einbehaltene Lohnsteuer auszuscheiden ist, die gemäß Abs. 1 in die Durchführung des Jahresausgleichs nicht einzubeziehen sind.“
  * § 73 Abs 3 Satz 2: „Ist der verbleibende Teil der einbehaltenen Lohnsteuer höher, so ist der Mehrbetrag zu erstatten; ist er niedriger, so ist der Unterschiedsbetrag vorzuschreiben.“
  * § 73 Abs 3 Satz 3: „§ 33 Abs. 8 ist anzuwenden.“
  * § 73 Abs 3 Satz 4: „Der vorzuschreibende Steuerbetrag darf bei Vorliegen von zwei oder mehreren Bezügen im Sinne des § 72 Abs. 3 Z 1 und 2 nicht höher sein als der 120 000 S übersteigende Betrag.“
* **§ 74 EStG 1988:**
  * § 74 Abs 1 Satz 1: „Der Arbeitnehmer hat dem Arbeitgeber seine Lohnsteuerkarte nach ihrer Ausschreibung oder vor der erstmaligen Auszahlung von Arbeitslohn im Sinne des § 25 sowie die Mitteilung gemäß § 63 vorzulegen.“
  * § 74 Abs 1 Satz 2: „Der Arbeitgeber hat die Lohnsteuerkarte sowie die Mitteilung so lange aufzubewahren, als dem Arbeitnehmer Arbeitslohn zufließt.“
  * § 74 Abs 2 Satz 1: „Benötigt der Arbeitnehmer die Lohnsteuerkarte zur Vorlage bei einer Behörde, so hat ihm der Arbeitgeber die Lohnsteuerkarte auszuhändigen.“
  * § 74 Abs 2 Satz 2: „Nach Ablauf der Gültigkeitsdauer der Lohnsteuerkarte oder nach der letztmaligen Auszahlung von Arbeitslohn im Sinne des § 25 hat der Arbeitgeber die Lohnsteuerkarte sowie die Mitteilung gemäß § 63 dem Arbeitnehmer zurückzugeben.“
  * § 74 Abs 2 Satz 3: „Hinsichtlich der Rückgabe der Lohnsteuerkarten kann der Bundesminister für Finanzen zu statistischen Zwecken ein anderes Verfahren vorschreiben; dies gilt nicht für Dauerlohnsteuerkarten im Sinne des § 48 Abs. 3.“
  * § 74 Abs 3: „Weigert sich der Arbeitgeber, die Lohnsteuerkarte dem Arbeitnehmer zurückzugeben oder vorübergehend auszuhändigen, so hat das Finanzamt der Betriebsstätte (§ 81) die körperliche Übergabe der Lohnsteuerkarte an den Arbeitnehmer mit Bescheid anzuordnen.“
  * § 74 Abs 4: „In den Fällen der §§ 69, 70 und 92 ist vom Arbeitnehmer keine Lohnsteuerkarte vorzulegen.“
  * § 74 Abs 5 Satz 1: „Lohnsteuerkarten können grundsätzlich nur zu Beginn eines Kalenderjahres ausgetauscht werden.“
  * § 74 Abs 5 Satz 2: „Der entsprechende Antrag ist bis 31. März dieses Kalenderjahres beim Wohnsitzfinanzamt oder einem anderen sich aus § 57 Abs. 4 Bundesabgabenordnung ergebenden Finanzamt zu stellen.“
  * § 74 Abs 5 Satz 3: „Während des Kalenderjahres können Lohnsteuerkarten über entsprechenden Antrag beim Wohnsitzfinanzamt oder einem anderen sich aus § 57 Abs. 4 Bundesabgabenordnung ergebenden Finanzamt nur ausgetauscht werden, wenn der Arbeitslohn, der nach der Ersten Lohnsteuerkarte versteuert wird, nicht mehr zufließt.“
  * § 74 Abs 6 Satz 1: „Wenn nach einem verstorbenen Arbeitnehmer an dessen Rechtsnachfolger kein laufender Arbeitslohn bezahlt wird, hat die Versteuerung von Bezügen auf Grund der dem Arbeitgeber vorliegenden Lohnsteuerkarte des verstorbenen Arbeitnehmers zu erfolgen.“
  * § 74 Abs 6 Satz 2: „Soweit solche Bezüge in den Jahresausgleich einzubeziehen sind, sind sie bei Durchführung des Jahresausgleichs des verstorbenen Arbeitnehmers zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 72 (0 Treffer), § 73 (0 Treffer), § 74 (0 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* § 72 Abs 3 zählt vier Ziffern ohne „oder“ auf; das Modell liest sie als Alternativen (`amtswegig`). Z 1 und Z 2 verlangen die Summe über 120 000 S, Z 3 und Z 4 verlangen, dass weder ein Jahresausgleich beantragt noch eine Veranlagung durchzuführen ist; dass die Bedingung „weder … noch“ nur an Z 3 und Z 4 hängt, folgt aus dem Satzbau (bei Z 1 und 2 steht sie nicht).
* § 72 Abs 2: Es sagt „Liegen die Voraussetzungen … von Amts wegen (Abs. 3) nicht vor“; das Modell prüft deshalb zuerst Abs 3 (`zustaendigkeit`); dieser Vorbehalt regelt nur Abs 2 gegen Abs 3. Abs 1 und Abs 3 sowie Abs 1 und Abs 2 haben keinen Vorbehalt füreinander: Treffen sie zusammen, weist das Modell beide aus, der Vorrang ist offen. Wer bei veranlagten Einkünften den Jahresausgleich des Arbeitgebers (Abs 1) durchführt, sagt Abs 4 nicht (er nennt nur Abs 2 und 3); das Modell lässt den Arbeitgeber vor Abs 4 gelten.
* § 72 Abs 1 Satz 3: „bestimmte Lohnzahlungszeiträume … keinen Arbeitslohn“ ersetzt im Modell die Bedingung „ständig nur von diesem Arbeitgeber“.
* § 73 Abs 2 Satz 2: „in zwölf gleichen Teilen“ lässt die Rundung offen; das Modell rundet ab (`monatsteil_zwoelf`).
* § 73 Abs 3 Satz 4: „der 120 000 S übersteigende Betrag“ ist die Summe der Einkünfte nach § 72 Abs 3 Z 1 und 2 abzüglich 120 000 S; die Summe ist Eingabe.
* § 74 Abs 5 Satz 3: „nur“ nennt eine notwendige Bedingung; das Modell gibt `offen`, wenn sie erfüllt ist, nie `ja`.
* § 72 Abs 2 Z 1: Die zweite Alternative („vom Arbeitgeber vor Durchführung eines Jahresausgleichs ein Lohnzettel (§ 84) ausgestellt wurde“) nennt keinen Zeitpunkt im Jahr; das Modell führt dafür ein eigenes Feld (`lohnzettelVorDurchfuehrungAusgestellt`), das vom „nach Ablauf des Kalenderjahres“ des Abs 1 Satz 4 getrennt ist.
* § 72 Abs 3 Schlussteil Satz 2: „Dies kann entfallen“ räumt ein Ermessen oder eine Befreiung ein; das Modell gibt bei Datenträgeraustausch `offen`.
* § 74 Abs 1 Satz 1: „nach ihrer Ausschreibung oder vor der erstmaligen Auszahlung“ verbindet zwei Zeitpunkte mit „oder“; das Modell erkennt nur die Vorlage an einem Tag vor der erstmaligen Auszahlung als gewiss rechtzeitig (`vorlageRechtzeitig`), alles andere bleibt offen.
* Die Fristen (31. Jänner, 31. März, 31. Dezember) sind hier ohne Verschiebung gerechnet; nach § 108 Abs 3 BAO rückt ein Fristende am Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag.
* Die Beträge sind Schilling-Beträge; ob und wie der Jahresausgleich heute angewendet wird, sagt der Text nicht.

## Befunde

* **Zuständigkeit (`arbeitgeber_zustaendig_faelle`, `krankheit_karenz`, `amtswegig_summengrenze`, `amtswegig_z3_z4`, `antrag_und_veranlagung`, `antragsgrund_je_ziffer`, `nicht_geregelt_unerreichbar`, `lohnzettel_vor_durchfuehrung`):** Der Arbeitgeber führt durch, solange keine Störung vorliegt (ein Zusammentreffen mit Abs 3 oder einem Antrag nach Abs 2 wird ausgewiesen, `zusammentreffen_beispiele`); sonst von Amts wegen (Summe über 120 000 S, Z 3 und 4 ohne Antrag und Veranlagung) oder auf Antrag; bei Veranlagung unterbleibt es.
* **Fristen und Grenzen (`antragsfrist_grenze`, `festsetzung_grenze`, `gilt_als_antrag_beispiele`, `fristende_woertlich`, `belege_frist`, `lohnzettel_abs3`):** Der Antrag gilt bis Ende des zweitfolgenden Jahres; 100 S Nachforderung bleiben noch ohne Festsetzung.
* **Durchführung (`einbeziehen_beispiele`, `siebentel_beispiel`, `siebentel_rechenbeispiel`, `unterschiedsbetrag_beispiele`, `monatsteil_zwoelf`, `ausgleich_beispiele`):** Nur laufende Bezüge fließen ein; Kürzungen durch Finanzamt und Arbeitgeber; zwölf Monatsteile; Erstattung oder Vorschreibung, bei mehreren Bezügen begrenzt durch die Summe über 120 000 S.
* **Lohnsteuerkarte (`vorlage_beispiele`, `austausch_beispiele`, `lohnsteuerkarte_zeitpunkte`):** Keine Vorlage in den Fällen §§ 69, 70, 92; Vorlage an einem Tag vor der erstmaligen Auszahlung gewiss rechtzeitig, am selben Tag offen; Aufbewahrung, solange Arbeitslohn zufließt; Versteuerung nach dem Tod auf Grund der Karte; Antrag auf Austausch bis 31. März.

**Annahmen:**

Alle Beträge in ganzen Schilling, wie im Text; die Lohnsteuer des Lohnsteuertarifs (neu berechnet und einbehalten) ist Eingabe. Die Umstände (Ordnungszahl, Freibeträge, gleichzeitige Arbeitgeber, Antrag, Veranlagung) sind Tatsachen des Aufrufers. Ohne Zuständigkeit des Arbeitgebers prüft das Modell die Reihenfolge Veranlagung, Amts wegen, Antrag.

## Mutationstest

`tools/mutiere.py` (Stand der Korrekturrunde): 174 Mutanten, 171 gültig, 170 getötet, 1 überlebt, 3 ungültig; Sätze ohne brechenden Mutanten: keine; Definitionen ohne Killer: keine.
Überlebende Mutanten und ihre Behandlung:
* `zustaendigkeit` (`else .nichtGeregelt` zu `else .arbeitgeber`): gleichwertig, der Zweig ist unerreichbar (`nicht_geregelt_unerreichbar`): Abs 2 Z 1 deckt jeden Fall ohne Zuständigkeit des Arbeitgebers.

## Nicht modelliert

* @nicht-modelliert p72/abs3/s1/satz3: Verordnungsermächtigung für den Inhalt der Meldung und das Verfahren des Datenträgeraustausches, keine Rechenregel
* @nicht-modelliert p72/abs6: Pflicht, auf Anträgen und Erklärungen die Versicherungsnummer anzugeben; Formvorschrift ohne Zahl oder Frist
* @nicht-modelliert p73/abs3/satz3: Verweis auf § 33 Abs 8 (Gutschrift der Absetzbeträge); die Berechnung der Absetzbeträge steht in `Absetzbetraege`
* @nicht-modelliert p74/abs2: Pflichten zur Aushändigung und Rückgabe der Lohnsteuerkarte sowie Verordnungsermächtigung, ohne Frist oder Betrag
* @nicht-modelliert p74/abs3: Zuständigkeit des Finanzamts der Betriebsstätte, die Übergabe der Lohnsteuerkarte mit Bescheid anzuordnen: Verfahrensvorschrift ohne Zahl oder Frist
* @nicht-modelliert p74/abs5/satz1: Grundsatz, dass Lohnsteuerkarten nur zu Beginn eines Kalenderjahres ausgetauscht werden; die Frist des Satzes 2 und die Ausnahme des Satzes 3 stehen in `austauschAntragRechtzeitig` und `austauschWaehrendJahr`


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 73, 74 EStG 1988 (Jahresausgleich durch Arbeitgeber, Finanzamt von Amts wegen und auf Antrag, Durchführung, Lohnsteuerkarte) | `arbeitgeber_zustaendig_faelle`, `amtswegig_summengrenze`, `antragsfrist_grenze`, `monatsteil_zwoelf`

namespace AustrianLawLean.EStG.Jahresausgleich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer den Jahresausgleich durchführt (§ 72)

Die Beträge des Textes stehen in Schilling (S); das Modul rechnet in ganzen Schilling und rechnet nicht um. -/

/-- 120 000 S. -/
def grenzeSchilling : Nat := 120000

/-- Der Fall eines Arbeitnehmers im Kalenderjahr. -/
structure Fall where
  /-- Abs 1 Satz 1: ständig nur von diesem Arbeitgeber Arbeitslohn im Kalenderjahr. -/
  nurDieserArbeitgeber : Bool
  /-- Eine Lohnsteuerkarte ohne Ordnungszahl wurde vorgelegt. -/
  lohnsteuerkarteOhneOrdnungszahl : Bool
  /-- Auf Grund einer Mitteilung nach § 63 wurden Freibeträge berücksichtigt. -/
  freibetraegeNach63 : Bool
  /-- Abs 1 Satz 3: für bestimmte Lohnzahlungszeiträume wegen Krankheit oder Karenzurlaub kein Arbeitslohn. -/
  krankheitOderKarenzOhneLohn : Bool
  /-- Es liegen Bezüge nach § 69 Abs 2 und 3 vor. -/
  bezuegeNach69Abs2Und3 : Bool
  /-- Abs 1 Satz 4: Nach Ablauf des Kalenderjahres wurde vom Arbeitgeber ein Lohnzettel ausgestellt. -/
  lohnzettelNachAblaufAusgestellt : Bool
  /-- Abs 4: Die Einkünfte werden nach § 41 zur Einkommensteuer veranlagt. -/
  veranlagt : Bool
  /-- Abs 3 Z 1: gleichzeitig Einkünfte von zwei oder mehreren Arbeitgebern (§ 47), oder mehrere Bezüge im
      Sinne des § 71 zweiter Satz vom selben Arbeitgeber. -/
  gleichzeitigMehrere : Bool
  /-- Die Summe der steuerpflichtigen (nichtselbständigen) Einkünfte in Schilling. -/
  summeEinkuenfteSchilling : Nat
  /-- Abs 3 Z 3: im Freibetragsbescheid berücksichtigte Verhältnisse wurden nicht in der Höhe getätigt. -/
  freibetragsbescheidNichtInHoehe : Bool
  /-- Abs 3 Z 4: Der Alleinverdiener- oder Alleinerzieherabsetzbetrag wurde berücksichtigt, aber die
      Voraussetzungen lagen nicht vor. -/
  absetzbetragZuUnrecht : Bool
  /-- Ein Jahresausgleich nach Abs 2 wurde beantragt. -/
  antragGestellt : Bool
  /-- Eine Veranlagung ist durchzuführen. -/
  veranlagungDurchzufuehren : Bool
  /-- Abs 2 Z 2: der Absetzbetrag wurde nicht fristgerecht geltend gemacht oder ein Unterhaltsabsetzbetrag
      wird geltend gemacht. -/
  absetzbetragNichtFristgerechtOderUnterhalt : Bool
  /-- Abs 2 Z 3: Freibetragsbescheid ausgestellt, oder Werbungskosten, Sonderausgaben oder außergewöhnliche
      Belastungen werden geltend gemacht. -/
  freibetragsbescheidOderAbzuege : Bool
  /-- Abs 2 Z 4: Der Alleinverdienerabsetzbetrag bei mindestens einem Kind oder der Alleinerzieherabsetzbetrag
      ist gutzuschreiben (§ 33 Abs 8). -/
  absetzbetragGutzuschreiben : Bool
  /-- Abs 2 Z 1 zweite Alternative: Der Arbeitgeber hat vor Durchführung eines Jahresausgleichs einen Lohnzettel
      (§ 84) ausgestellt (etwa bei Beendigung im Lauf des Jahres; anders als Abs 1 Satz 4 nicht „nach Ablauf
      des Kalenderjahres“). -/
  lohnzettelVorDurchfuehrungAusgestellt : Bool

/-- @key p72/abs1/satz1, p72/abs1/satz2, p72/abs1/satz3, p72/abs1/satz4
    Der Arbeitgeber führt den Jahresausgleich ohne Antrag durch, wenn der Arbeitnehmer ständig nur von ihm
    Arbeitslohn erhalten hat (oder wegen Krankheit oder Karenzurlaub zeitweise keinen und ohne Bezüge nach
    § 69 Abs 2 und 3), eine Lohnsteuerkarte ohne Ordnungszahl vorgelegt wurde und keine Freibeträge nach § 63
    berücksichtigt wurden; hat er nach Ablauf des Kalenderjahres schon einen Lohnzettel ausgestellt, ist es
    unzulässig. Satz 3 heilt nur Lücken beim Lohn: Wer sich darauf stützt, darf keine gleichzeitigen Bezüge
    im Sinne des Abs 3 Z 1 haben. -/
def arbeitgeberZustaendig (f : Fall) : Bool :=
  !f.lohnzettelNachAblaufAusgestellt && f.lohnsteuerkarteOhneOrdnungszahl && !f.freibetraegeNach63 &&
    (f.nurDieserArbeitgeber || (f.krankheitOderKarenzOhneLohn && !f.bezuegeNach69Abs2Und3 && !f.gleichzeitigMehrere))

/-- @key p72/abs1/satz2
    Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden (bei Einkünften, die den Anspruch auf den
    Pensionistenabsetzbetrag begründen) und Beiträge an Kirchen und Religionsgesellschaften sind beim
    Jahresausgleich des Arbeitgebers zu berücksichtigen, wenn ihm die Belege bis 31. Jänner des Folgejahres
    vorgelegt werden (`kalenderjahr` ist das Jahr des Jahresausgleichs). Später vorgelegt: der Text sagt
    nichts (`offen`). -/
def beitraegeZuBeruecksichtigen (kalenderjahr : Nat) (belegeVorgelegt : Datum) : Wertung :=
  if Datum.le belegeVorgelegt ⟨kalenderjahr + 1, 1, 31⟩ then .ja else .offen

/-- @key p72/abs3/s1/satz1, p72/abs3/s1/satz2
    Die Arbeitgeber übermitteln dem Wohnsitzfinanzamt ohne Aufforderung bis 31. Jänner des folgenden
    Kalenderjahres die Lohnzettel jener Arbeitnehmer, die keine oder eine Lohnsteuerkarte mit Ordnungszahl
    vorgelegt haben (Satz 1); die Übermittlung kann entfallen, wenn die Daten im Wege eines
    Datenträgeraustausches übermittelt werden (Satz 2; „kann“: dann `offen`). Für andere Arbeitnehmer sagt die
    Bestimmung nichts (`offen`). -/
def lohnzettelAnWohnsitzfinanzamt (karteOhneOderMitOrdnungszahl datentraegeraustausch : Bool) : Wertung :=
  if !karteOhneOderMitOrdnungszahl || datentraegeraustausch then .offen else .ja

/-- @key p72/abs3/s1/satz1
    Die Frist zur Übermittlung nach Abs 3: 31. Jänner des Folgejahres (der Tag selbst ist noch rechtzeitig). -/
def lohnzettelFristAbs3 (kalenderjahr : Nat) (uebermittelt : Datum) : Bool :=
  Datum.le uebermittelt ⟨kalenderjahr + 1, 1, 31⟩

/-- @key p72/abs3/satz1, p72/abs3/z1/satz1, p72/abs3/z1/satz2, p72/abs3/z2, p72/abs3/z3, p72/abs3/z4
    Das Wohnsitzfinanzamt führt den Jahresausgleich von Amts wegen durch (die vier Ziffern lesen wir als
    Alternativen): Z 1 gleichzeitig mehrere Bezüge und Summe über 120 000 S; Z 2 Bezüge nach § 69 Abs 2 und 3 und
    Summe über 120 000 S; Z 3 und Z 4 nur, wenn weder ein Jahresausgleich beantragt wurde noch eine Veranlagung
    durchzuführen ist. -/
def amtswegig (f : Fall) : Bool :=
  (f.gleichzeitigMehrere && grenzeSchilling < f.summeEinkuenfteSchilling) ||
  (f.bezuegeNach69Abs2Und3 && grenzeSchilling < f.summeEinkuenfteSchilling) ||
  (f.freibetragsbescheidNichtInHoehe && !f.antragGestellt && !f.veranlagungDurchzufuehren) ||
  (f.absetzbetragZuUnrecht && !f.antragGestellt && !f.veranlagungDurchzufuehren)

/-- @key p72/abs2/satz1, p72/abs2/z1, p72/abs2/z2, p72/abs2/z3, p72/abs2/z4
    Liegen die Voraussetzungen von Amts wegen nicht vor, führt das Finanzamt auf Antrag durch, wenn eine der
    vier Ziffern zutrifft (Z 1: die Zuständigkeit des Arbeitgebers fehlt oder er hat vor Durchführung eines Jahresausgleichs einen
    Lohnzettel ausgestellt, unabhängig vom Zeitpunkt im Jahr). -/
def antragsgrund (f : Fall) : Bool :=
  !arbeitgeberZustaendig f || f.lohnzettelVorDurchfuehrungAusgestellt || f.absetzbetragNichtFristgerechtOderUnterhalt || f.freibetragsbescheidOderAbzuege ||
    f.absetzbetragGutzuschreiben

/-- Wer den Jahresausgleich durchführt. -/
inductive Zustaendigkeit where
  | arbeitgeber
  | finanzamtVonAmtsWegen
  | finanzamtAufAntrag
  /-- Die Voraussetzungen des Abs 1 (Arbeitgeber) und des Abs 3 (von Amts wegen) liegen nebeneinander vor. Keiner
      der beiden Absätze hat einen Vorbehalt für den anderen; ein Vorrang folgt nicht aus dem Text (offen). -/
  | arbeitgeberUndVonAmtsWegen
  /-- Die Voraussetzungen des Abs 1 liegen vor, und ein gestellter Antrag nach Abs 2 hat einen Grund. Abs 2 Satz 1
      nimmt nur Abs 3 aus, nicht Abs 1; ein Vorrang folgt nicht aus dem Text (offen). -/
  | arbeitgeberUndAufAntrag
  /-- Abs 4: Der Jahresausgleich nach Abs 2 oder 3 hat zu unterbleiben. -/
  | unterbleibt
  /-- Der Text regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- @key p72/abs4
    Ist der Arbeitgeber zuständig (Abs 1) und werden die Einkünfte nicht veranlagt, wird ein Zusammentreffen mit
    Abs 3 oder mit einem gestellten Antrag nach Abs 2 ausgewiesen; sonst gilt der Arbeitgeber. Ist er nicht
    zuständig, unterbleibt der Jahresausgleich des Finanzamts bei Veranlagung; sonst von Amts wegen (Abs 3), sonst
    auf Antrag (Abs 2); sonst nichts gesagt. Hat der Arbeitgeber nach Ablauf des Kalenderjahres schon einen
    Lohnzettel ausgestellt, ist er nicht zuständig und es kommt der Antrag nach Abs 2 Z 1 in Betracht. Lesart:
    Abs 4 nennt nur Abs 2 und 3, der Arbeitgeber bleibt daher auch bei Veranlagung zuständig. -/
def zustaendigkeit (f : Fall) : Zustaendigkeit :=
  if arbeitgeberZustaendig f then
    if !f.veranlagt && amtswegig f then .arbeitgeberUndVonAmtsWegen
    else if !f.veranlagt && f.antragGestellt && antragsgrund f then .arbeitgeberUndAufAntrag
    else .arbeitgeber
  else if f.veranlagt then .unterbleibt
  else if amtswegig f then .finanzamtVonAmtsWegen
  else if antragsgrund f then .finanzamtAufAntrag
  else .nichtGeregelt

/-- @key p72/abs2/s1/satz2
    Der Antrag kann bis zum Ende des zweitfolgenden Kalenderjahres gestellt werden: für das Jahr `kj` bis
    31. Dezember `kj + 2`. -/
def antragsfristEnde (kj : Nat) : Datum := ⟨kj + 2, 12, 31⟩

/-- Der Antrag ist rechtzeitig, wenn er spätestens am Fristende gestellt wird. -/
def antragRechtzeitig (kj : Nat) (gestellt : Datum) : Bool := Datum.le gestellt (antragsfristEnde kj)

/-- @key p72/abs2/s1/satz1
    Erklärungen für den Jahresausgleich von Amts wegen sowie Einkommensteuererklärungen, wenn eine Veranlagung
    nicht durchzuführen ist, gelten als Anträge. -/
def gilltAlsAntrag (erklaerungAmtswegigerJahresausgleich einkommensteuererklaerung veranlagungDurchzufuehren : Bool) : Bool :=
  erklaerungAmtswegigerJahresausgleich || (einkommensteuererklaerung && !veranlagungDurchzufuehren)

/-- @key p72/abs5
    Eine Abgabenfestsetzung hat zu unterbleiben, wenn der Jahresausgleich eine Nachforderung von nicht mehr
    als 100 S ergibt. -/
def festsetzungUnterbleibt (nachforderungSchilling : Nat) : Bool := nachforderungSchilling ≤ 100

/-! ## Durchführung (§ 73) -/

/-- Die Behandlung eines Bezugs bei der Neuberechnung. -/
inductive Bezugsbehandlung where
  /-- Nach §§ 67 oder 68 steuerfrei. -/
  | steuerfrei67Oder68
  /-- Mit den festen Steuersätzen des § 67 versteuert. -/
  | festerSatz67
  /-- Mit den Pauschsätzen des § 69 Abs 1 versteuert. -/
  | pauschsatz69Abs1
  /-- Laufender Bezug. -/
  | laufend
  deriving DecidableEq, Repr

/-- @key p73/abs1/satz1, p73/abs1/satz2
    In die Neuberechnung sind Bezüge nicht einzubeziehen, die nach §§ 67 oder 68 steuerfrei bleiben oder mit den
    festen Sätzen des § 67 oder den Pauschsätzen des § 69 Abs 1 zu versteuern waren. -/
def einzubeziehen (b : Bezugsbehandlung) : Bool :=
  match b with
  | .laufend => true
  | _ => false

/-- @key p73/abs1/satz3
    Ungeachtet des vorläufigen Steuerabzugs gilt ein Siebentel der Bezüge nach § 69 Abs 2 als Bezug, der mit dem
    festen Steuersatz des § 67 Abs 1 versteuert wurde und von dem 6 % Lohnsteuer einbehalten wurden. Ergebnis:
    der Siebentelbetrag und die als einbehalten geltende Lohnsteuer (abgerundet). -/
def siebentelAlsFesterBezug (bezuegeNach69Abs2 : Nat) : Nat × Nat :=
  (bezuegeNach69Abs2 / 7, bezuegeNach69Abs2 / 7 * 6 / 100)

/-- Wer eine Kürzung vornimmt. -/
inductive Stelle where
  | finanzamt
  | arbeitgeber
  deriving DecidableEq, Repr

/-- Die Kürzungen des Abs 2. -/
inductive Kuerzung where
  | werbungskosten
  | sonderausgaben
  | aussergewoehnlicheBelastungen
  | landarbeiterfreibetrag
  | freibetrag105
  | pauschbetraege
  | betraegeNach62Abs2
  | kirchenbeitraege
  | berufsverbandsbeitraege
  deriving DecidableEq, Repr

/-- Das Finanzamt kürzt um Werbungskosten, Sonderausgaben, außergewöhnliche Belastungen, den Landarbeiterfreibetrag
    und den Freibetrag nach § 105; der Arbeitgeber um die Pauschbeträge, die Beträge nach § 62 Abs 2 Z 1 bis 5 und
    7 bis 9, Kirchenbeiträge und Berufsverbandsbeiträge. Lesart von `unterschiedsbetrag`: Die Listen sagen, wer
    welchen Posten berücksichtigt; das Ergebnis enthält alle. Nach dem Wortlaut könnte das Finanzamt auch nur um
    Z 1 kürzen; dann fielen dort die Pauschbeträge weg.
    @key p73/abs2/z1/satz1, p73/abs2/z1/strich1, p73/abs2/z1/strich2, p73/abs2/z1/strich3, p73/abs2/z1/strich4, p73/abs2/z1/strich5, p73/abs2/z2/satz1, p73/abs2/z2/strich1, p73/abs2/z2/strich2, p73/abs2/z2/strich3, p73/abs2/z2/strich4 -/
def wer (k : Kuerzung) : Stelle :=
  match k with
  | .werbungskosten | .sonderausgaben | .aussergewoehnlicheBelastungen | .landarbeiterfreibetrag | .freibetrag105 =>
    .finanzamt
  | _ => .arbeitgeber

/-- Die Summe der Kürzungen einer Stelle (ganze Schilling). -/
def summeDurch (s : Stelle) (l : List (Kuerzung × Nat)) : Nat :=
  (l.filter (fun p => wer p.1 == s)).foldl (fun a p => a + p.2) 0

/-- @key p73/abs2/satz1, p73/abs2/s1/satz1
    Der Unterschiedsbetrag: der tatsächlich zugeflossene steuerpflichtige Arbeitslohn, gekürzt um alle
    Kürzungen (nicht unter null). -/
def unterschiedsbetrag (arbeitslohn : Nat) (l : List (Kuerzung × Nat)) : Nat :=
  arbeitslohn - summeDurch .finanzamt l - summeDurch .arbeitgeber l

/-- @key p73/abs2/s1/satz2
    Der Unterschiedsbetrag wird in zwölf gleichen Teilen auf die Monate verteilt (der Text sagt nichts zur
    Rundung; das Modell rundet ab). -/
def monatsteil (unterschied : Nat) : Nat := unterschied / 12

/-- Das Ergebnis der Gegenüberstellung. -/
inductive Ausgleich where
  /-- Der Mehrbetrag wird erstattet (ganze Schilling). -/
  | erstattung (betrag : Nat)
  /-- Der Unterschiedsbetrag wird vorgeschrieben (ganze Schilling). -/
  | vorschreibung (betrag : Nat)
  /-- Beide sind gleich hoch. -/
  | keineDifferenz
  deriving DecidableEq, Repr

/-- @key p73/abs3/satz1, p73/abs3/satz2, p73/abs3/satz4, p73/abs2/s1/satz3
    Die Lohnsteuer der zwölf Monate nach dem Lohnsteuertarif unter Berücksichtigung der Steuerabsetzbeträge (Abs 2
    Satz 3) ist Eingabe `neuSchilling`. Die einbehaltene Lohnsteuer (ohne die auszuscheidende) wird der neu berechneten gegenübergestellt: ist
    sie höher, wird der Mehrbetrag erstattet, ist sie niedriger, wird der Unterschied vorgeschrieben. Bei zwei
    oder mehr Bezügen im Sinne des § 72 Abs 3 Z 1 und 2 darf die Vorschreibung den Betrag nicht übersteigen, um
    den die Summe der Einkünfte 120 000 S übersteigt (`summeMehrere`). -/
def ausgleich (einbehaltenSchilling neuSchilling : Nat) (summeMehrere : Option Nat) : Ausgleich :=
  if neuSchilling < einbehaltenSchilling then .erstattung (einbehaltenSchilling - neuSchilling)
  else if einbehaltenSchilling < neuSchilling then
    .vorschreibung (match summeMehrere with
      | some s => min (neuSchilling - einbehaltenSchilling) (s - grenzeSchilling)
      | none => neuSchilling - einbehaltenSchilling)
  else .keineDifferenz

/-! ## Lohnsteuerkarte (§ 74) -/

/-- @key p74/abs1/satz1, p74/abs4
    In den Fällen der §§ 69, 70 und 92 ist vom Arbeitnehmer keine Lohnsteuerkarte vorzulegen (`nein`); sonst
    hat er sie dem Arbeitgeber vorzulegen (Abs 1 Satz 1: `ja`). -/
def lohnsteuerkarteVorzulegen (fall69 fall70 fall92 : Bool) : Wertung :=
  if fall69 || fall70 || fall92 then .nein else .ja

/-- @key p74/abs1/satz1
    Zeitpunkt der Vorlage: „nach ihrer Ausschreibung oder vor der erstmaligen Auszahlung von Arbeitslohn“. Wird
    sie an einem Tag vor der erstmaligen Auszahlung vorgelegt, ist das gewiss rechtzeitig (`ja`); am selben Tag
    (die Reihenfolge ist bei Tagesangaben unbekannt) oder später entscheidet die andere Alternative („nach ihrer Ausschreibung“), deren Auslegung offen ist
    (`offen`). -/
def vorlageRechtzeitig (erstauszahlung vorgelegt : Datum) : Wertung :=
  if Datum.lt vorgelegt erstauszahlung then .ja else .offen

/-- @key p74/abs1/satz2
    Der Arbeitgeber hat die Lohnsteuerkarte und die Mitteilung aufzubewahren, solange dem Arbeitnehmer
    Arbeitslohn zufließt (`ja`); danach sagt der Text nichts (`offen`). -/
def aufbewahrenErforderlich (arbeitslohnFliesstZu : Bool) : Wertung := if arbeitslohnFliesstZu then .ja else .offen

/-- @key p74/abs6/satz1
    Wird nach einem verstorbenen Arbeitnehmer an dessen Rechtsnachfolger kein laufender Arbeitslohn bezahlt, ist
    die Versteuerung der Bezüge auf Grund der vorliegenden Lohnsteuerkarte vorzunehmen (`ja`); sonst sagt die
    Bestimmung nichts (`offen`). -/
def versteuerungNachTodAufKarte (laufenderLohnAnRechtsnachfolger : Bool) : Wertung :=
  if laufenderLohnAnRechtsnachfolger then .offen else .ja

/-- @key p74/abs6/satz2
    Soweit solche Bezüge in den Jahresausgleich einzubeziehen sind, sind sie beim Jahresausgleich des
    verstorbenen Arbeitnehmers zu berücksichtigen (`ja`); sonst sagt der Text nichts (`offen`). -/
def beiJahresausgleichDesVerstorbenen (einzubeziehen : Bool) : Wertung := if einzubeziehen then .ja else .offen

/-- @key p74/abs5/satz2
    Der Antrag auf Austausch zu Beginn des Kalenderjahres ist bis 31. März dieses Kalenderjahres zu stellen. -/
def austauschAntragRechtzeitig (kalenderjahr : Nat) (gestellt : Datum) : Bool :=
  gestellt.jahr = kalenderjahr && Datum.le gestellt ⟨kalenderjahr, 3, 31⟩

/-- @key p74/abs5/satz3
    Während des Kalenderjahres kann die Lohnsteuerkarte nur ausgetauscht werden, wenn der nach der ersten
    Lohnsteuerkarte versteuerte Arbeitslohn nicht mehr zufließt. Fließt er weiter zu: `nein`; sonst bleibt es
    offen (die Bedingung ist nur notwendig). -/
def austauschWaehrendJahr (arbeitslohnFliesstWeiterZu : Bool) : Wertung :=
  if arbeitslohnFliesstWeiterZu then .nein else .offen

/-! ## Sätze -/

/-- Muster eines Falles ohne alle Umstände. -/
def leererFall : Fall :=
  { nurDieserArbeitgeber := false, lohnsteuerkarteOhneOrdnungszahl := false, freibetraegeNach63 := false,
    krankheitOderKarenzOhneLohn := false, bezuegeNach69Abs2Und3 := false, lohnzettelNachAblaufAusgestellt := false,
    veranlagt := false, gleichzeitigMehrere := false, summeEinkuenfteSchilling := 0,
    freibetragsbescheidNichtInHoehe := false, absetzbetragZuUnrecht := false, antragGestellt := false,
    veranlagungDurchzufuehren := false, absetzbetragNichtFristgerechtOderUnterhalt := false,
    freibetragsbescheidOderAbzuege := false, absetzbetragGutzuschreiben := false,
    lohnzettelVorDurchfuehrungAusgestellt := false }

/-- Muster: ein einziger Arbeitgeber, Karte ohne Ordnungszahl. -/
def einArbeitgeber : Fall :=
  { leererFall with nurDieserArbeitgeber := true, lohnsteuerkarteOhneOrdnungszahl := true }

/-- Abs 1: Arbeitgeber zuständig mit einem Arbeitgeber und Karte ohne Ordnungszahl; jede Störung nimmt die
    Zuständigkeit. -/
theorem arbeitgeber_zustaendig_faelle :
    zustaendigkeit einArbeitgeber = .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with freibetraegeNach63 := true } ≠ .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with lohnsteuerkarteOhneOrdnungszahl := false } ≠ .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with lohnzettelNachAblaufAusgestellt := true } ≠ .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with nurDieserArbeitgeber := false } ≠ .arbeitgeber := by decide

/-- Krankheit oder Karenzurlaub ersetzt „ständig nur von diesem Arbeitgeber“, aber nicht bei Bezügen nach
    § 69 Abs 2 und 3. -/
theorem krankheit_karenz :
    arbeitgeberZustaendig { einArbeitgeber with nurDieserArbeitgeber := false, krankheitOderKarenzOhneLohn := true } = true ∧
    arbeitgeberZustaendig { einArbeitgeber with nurDieserArbeitgeber := false, krankheitOderKarenzOhneLohn := true, bezuegeNach69Abs2Und3 := true } = false := by decide

/-- Abs 3 Z 1: 120 000 S sind nicht genug, 120 001 S schon. -/
theorem amtswegig_summengrenze :
    amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120000 } = false ∧
    amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120001 } = true ∧
    amtswegig { leererFall with bezuegeNach69Abs2Und3 := true, summeEinkuenfteSchilling := 120001 } = true ∧
    amtswegig { leererFall with bezuegeNach69Abs2Und3 := true, summeEinkuenfteSchilling := 120000 } = false ∧
    amtswegig { leererFall with summeEinkuenfteSchilling := 500000 } = false := by decide

/-- Abs 3 Z 3 und Z 4: nur ohne Antrag und ohne Veranlagung. -/
theorem amtswegig_z3_z4 :
    amtswegig { leererFall with freibetragsbescheidNichtInHoehe := true } = true ∧
    amtswegig { leererFall with freibetragsbescheidNichtInHoehe := true, antragGestellt := true } = false ∧
    amtswegig { leererFall with absetzbetragZuUnrecht := true } = true ∧
    amtswegig { leererFall with absetzbetragZuUnrecht := true, veranlagungDurchzufuehren := true } = false := by decide

/-- Abs 2: Antragsgründe; ohne jeden Grund sagt der Text nichts; bei Veranlagung (Abs 4) unterbleibt es. -/
theorem antrag_und_veranlagung :
    zustaendigkeit { leererFall with freibetragsbescheidOderAbzuege := true } = .finanzamtAufAntrag ∧
    zustaendigkeit { leererFall with absetzbetragGutzuschreiben := true } = .finanzamtAufAntrag ∧
    zustaendigkeit { leererFall with absetzbetragNichtFristgerechtOderUnterhalt := true } = .finanzamtAufAntrag ∧
    zustaendigkeit { leererFall with freibetragsbescheidOderAbzuege := true, veranlagt := true } = .unterbleibt ∧
    zustaendigkeit { einArbeitgeber with lohnzettelNachAblaufAusgestellt := true } = .finanzamtAufAntrag ∧
    zustaendigkeit { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120001, veranlagt := true } = .unterbleibt ∧
    zustaendigkeit { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120001 } = .finanzamtVonAmtsWegen := by
  decide

/-- Antragsfrist: bis Ende des zweitfolgenden Kalenderjahres beidseitig. -/
theorem antragsfrist_grenze :
    antragRechtzeitig 2024 ⟨2026, 12, 31⟩ = true ∧ antragRechtzeitig 2024 ⟨2027, 1, 1⟩ = false ∧
    antragRechtzeitig 2024 ⟨2024, 1, 1⟩ = true := by decide

/-- Erklärungen gelten als Anträge. -/
theorem gilt_als_antrag_beispiele :
    gilltAlsAntrag true false false = true ∧ gilltAlsAntrag false true false = true ∧
    gilltAlsAntrag false true true = false ∧ gilltAlsAntrag false false false = false := by decide

/-- Abgabenfestsetzung: 100 S noch nicht, 101 S schon. -/
theorem festsetzung_grenze : festsetzungUnterbleibt 100 = true ∧ festsetzungUnterbleibt 101 = false := by decide

/-- Nur laufende Bezüge werden einbezogen. -/
theorem einbeziehen_beispiele :
    einzubeziehen .laufend = true ∧ einzubeziehen .steuerfrei67Oder68 = false ∧ einzubeziehen .festerSatz67 = false ∧
    einzubeziehen .pauschsatz69Abs1 = false := by decide

/-- Ein Siebentel von 700 sind 100, davon 6 % sind 6. -/
theorem siebentel_beispiel :
    siebentelAlsFesterBezug 700 = (100, 6) ∧ siebentelAlsFesterBezug 6 = (0, 0) := by decide

/-- Kürzungen: Finanzamt und Arbeitgeber, der Unterschiedsbetrag wird nicht negativ. -/
theorem unterschiedsbetrag_beispiele :
    wer .werbungskosten = .finanzamt ∧ wer .freibetrag105 = .finanzamt ∧ wer .pauschbetraege = .arbeitgeber ∧
    wer .kirchenbeitraege = .arbeitgeber ∧ wer .berufsverbandsbeitraege = .arbeitgeber ∧
    unterschiedsbetrag 100000 [(.werbungskosten, 3000), (.pauschbetraege, 2000), (.kirchenbeitraege, 500)] = 94500 ∧
    unterschiedsbetrag 1000 [(.sonderausgaben, 3000)] = 0 ∧ unterschiedsbetrag 1000 [] = 1000 ∧
    summeDurch .finanzamt [(.werbungskosten, 3000), (.pauschbetraege, 2000)] = 3000 ∧
    summeDurch .arbeitgeber [(.werbungskosten, 3000), (.pauschbetraege, 2000)] = 2000 := by decide

/-- Zwölf gleiche Teile: der Monatsteil mal zwölf ist höchstens der Unterschiedsbetrag. -/
theorem monatsteil_zwoelf (u : Nat) : 12 * monatsteil u ≤ u ∧ u < 12 * monatsteil u + 12 := by
  unfold monatsteil
  omega

/-- Gegenüberstellung: Erstattung, Vorschreibung, Deckelung bei mehreren Bezügen. -/
theorem ausgleich_beispiele :
    ausgleich 1000 800 none = .erstattung 200 ∧ ausgleich 800 1000 none = .vorschreibung 200 ∧
    ausgleich 800 800 none = .keineDifferenz ∧
    ausgleich 800 1000 (some 120100) = .vorschreibung 100 ∧ ausgleich 800 1000 (some 130000) = .vorschreibung 200 ∧
    ausgleich 800 1000 (some 120000) = .vorschreibung 0 := by decide

/-- Lohnsteuerkarte: in den Fällen §§ 69, 70, 92 keine Vorlage. -/
theorem vorlage_beispiele :
    lohnsteuerkarteVorzulegen false false false = .ja ∧ lohnsteuerkarteVorzulegen true false false = .nein ∧
    lohnsteuerkarteVorzulegen false true false = .nein ∧ lohnsteuerkarteVorzulegen false false true = .nein := by decide

/-- Austausch: bis 31. März beidseitig, nur im selben Kalenderjahr; während des Jahres nur wenn der Lohn nicht
    mehr zufließt. -/
theorem austausch_beispiele :
    austauschAntragRechtzeitig 2027 ⟨2027, 3, 31⟩ = true ∧ austauschAntragRechtzeitig 2027 ⟨2027, 4, 1⟩ = false ∧
    austauschAntragRechtzeitig 2027 ⟨2026, 12, 31⟩ = false ∧ austauschWaehrendJahr true = .nein ∧
    austauschWaehrendJahr false = .offen := by decide

/-- Jede Ziffer des Abs 2 trägt den Antrag für sich: bei zuständigem Arbeitgeber begründet nur eine zutreffende
    Ziffer den Antrag, mehrere nicht notwendig zusammen. -/
theorem antragsgrund_je_ziffer :
    antragsgrund einArbeitgeber = false ∧
    antragsgrund { einArbeitgeber with absetzbetragNichtFristgerechtOderUnterhalt := true } = true ∧
    antragsgrund { einArbeitgeber with freibetragsbescheidOderAbzuege := true } = true ∧
    antragsgrund { einArbeitgeber with absetzbetragGutzuschreiben := true } = true ∧
    antragsgrund { einArbeitgeber with lohnzettelNachAblaufAusgestellt := true } = true ∧
    antragsgrund { einArbeitgeber with lohnzettelVorDurchfuehrungAusgestellt := true } = true := by decide

/-- Abs 2 Z 1 deckt jeden Fall, in dem der Arbeitgeber nicht zuständig ist: der Rückfall „nicht geregelt“ des
    Modells tritt nie ein (die Lücke im Text zeigt sich erst in den Eingaben, nicht im Ablauf). -/
theorem nicht_geregelt_unerreichbar (f : Fall) : zustaendigkeit f ≠ .nichtGeregelt := by
  unfold zustaendigkeit
  by_cases h1 : arbeitgeberZustaendig f = true
  · simp only [h1, ite_true]
    split
    · simp
    · split <;> simp
  · by_cases h2 : f.veranlagt = true
    · simp [h1, h2]
    · by_cases h3 : amtswegig f = true
      · simp [h1, h2, h3]
      · have h4 : antragsgrund f = true := by
          unfold antragsgrund
          simp [h1]
        simp [h1, h2, h3, h4]

/-- Das Fristende des Antrags ist der 31. Dezember des zweitfolgenden Jahres; das Datum 32. März ist nie
    rechtzeitig. -/
theorem fristende_woertlich :
    antragsfristEnde 2027 = ⟨2029, 12, 31⟩ ∧ antragRechtzeitig 2027 ⟨2029, 12, 31⟩ = true ∧
    antragRechtzeitig 2027 ⟨2030, 1, 1⟩ = false ∧ austauschAntragRechtzeitig 2027 ⟨2027, 3, 32⟩ = false := by decide

/-- Ein Siebentel von 700 000 ist 100 000; davon gelten 6 000 als einbehalten. -/
theorem siebentel_rechenbeispiel : siebentelAlsFesterBezug 700000 = (100000, 6000) := by decide

/-- Das Muster eines leeren Falles enthält keinen Umstand (Wertungsfelder falsch, Summe null). -/
theorem leerer_fall_leer :
    leererFall.nurDieserArbeitgeber = false ∧ leererFall.lohnsteuerkarteOhneOrdnungszahl = false ∧
    leererFall.freibetraegeNach63 = false ∧ leererFall.krankheitOderKarenzOhneLohn = false ∧
    leererFall.bezuegeNach69Abs2Und3 = false ∧ leererFall.lohnzettelNachAblaufAusgestellt = false ∧
    leererFall.veranlagt = false ∧ leererFall.gleichzeitigMehrere = false ∧ leererFall.summeEinkuenfteSchilling = 0 ∧
    leererFall.freibetragsbescheidNichtInHoehe = false ∧ leererFall.absetzbetragZuUnrecht = false ∧
    leererFall.antragGestellt = false ∧ leererFall.veranlagungDurchzufuehren = false ∧
    leererFall.absetzbetragNichtFristgerechtOderUnterhalt = false ∧ leererFall.freibetragsbescheidOderAbzuege = false ∧
    leererFall.absetzbetragGutzuschreiben = false ∧ leererFall.lohnzettelVorDurchfuehrungAusgestellt = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Zusammentreffen: Krankheit neben gleichzeitigen Bezügen trägt den Arbeitgeber nicht; neben Abs 3 Z 4 oder neben
    einem gestellten Antrag nach Abs 2 werden beide Wege ausgewiesen; bei Veranlagung bleibt der Arbeitgeber. -/
theorem zusammentreffen_beispiele :
    zustaendigkeit { einArbeitgeber with nurDieserArbeitgeber := false, krankheitOderKarenzOhneLohn := true, gleichzeitigMehrere := true, summeEinkuenfteSchilling := 130000 }
      = .finanzamtVonAmtsWegen ∧
    zustaendigkeit { einArbeitgeber with absetzbetragZuUnrecht := true } = .arbeitgeberUndVonAmtsWegen ∧
    zustaendigkeit { einArbeitgeber with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 130000 } = .arbeitgeberUndVonAmtsWegen ∧
    zustaendigkeit { einArbeitgeber with freibetragsbescheidOderAbzuege := true, antragGestellt := true } = .arbeitgeberUndAufAntrag ∧
    zustaendigkeit { einArbeitgeber with freibetragsbescheidOderAbzuege := true } = .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with antragGestellt := true } = .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with freibetragsbescheidOderAbzuege := true, antragGestellt := true, veranlagt := true } = .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with absetzbetragZuUnrecht := true, veranlagt := true } = .arbeitgeber := by decide

/-- Abs 2 Z 1 zweite Alternative: ein im Lauf des Jahres ausgestellter Lohnzettel (nicht „nach Ablauf des
    Kalenderjahres“) lässt den Antrag zu, ohne die Zuständigkeit des Arbeitgebers nach Abs 1 zu ändern. -/
theorem lohnzettel_vor_durchfuehrung :
    arbeitgeberZustaendig { einArbeitgeber with lohnzettelVorDurchfuehrungAusgestellt := true } = true ∧
    zustaendigkeit { einArbeitgeber with lohnzettelVorDurchfuehrungAusgestellt := true } = .arbeitgeber ∧
    zustaendigkeit { einArbeitgeber with lohnzettelVorDurchfuehrungAusgestellt := true, lohnzettelNachAblaufAusgestellt := true } = .finanzamtAufAntrag := by decide

/-- Abs 1 Satz 2: Belege bis 31. Jänner des Folgejahres beidseitig; später offen. -/
theorem belege_frist :
    beitraegeZuBeruecksichtigen 2026 ⟨2027, 1, 31⟩ = .ja ∧ beitraegeZuBeruecksichtigen 2026 ⟨2027, 2, 1⟩ = .offen ∧
    beitraegeZuBeruecksichtigen 2026 ⟨2026, 12, 31⟩ = .ja ∧ beitraegeZuBeruecksichtigen 2026 ⟨2027, 1, 32⟩ = .offen := by decide

/-- Abs 3 Schlussteil: Lohnzettel bis 31. Jänner; nur für Arbeitnehmer ohne oder mit Ordnungszahl, nicht bei
    Datenträgeraustausch. -/
theorem lohnzettel_abs3 :
    lohnzettelFristAbs3 2026 ⟨2027, 1, 31⟩ = true ∧ lohnzettelFristAbs3 2026 ⟨2027, 1, 32⟩ = false ∧ lohnzettelFristAbs3 2026 ⟨2027, 2, 1⟩ = false ∧
    lohnzettelAnWohnsitzfinanzamt true false = .ja ∧ lohnzettelAnWohnsitzfinanzamt false false = .offen ∧
    lohnzettelAnWohnsitzfinanzamt true true = .offen := by decide

/-- § 74 Abs 1: Vorlage vor der erstmaligen Auszahlung; Aufbewahrung; Abs 6 nach dem Tod. -/
theorem lohnsteuerkarte_zeitpunkte :
    vorlageRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .ja ∧ vorlageRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    vorlageRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
    aufbewahrenErforderlich true = .ja ∧ aufbewahrenErforderlich false = .offen ∧
    versteuerungNachTodAufKarte false = .ja ∧ versteuerungNachTodAufKarte true = .offen ∧
    beiJahresausgleichDesVerstorbenen true = .ja ∧ beiJahresausgleichDesVerstorbenen false = .offen := by decide

end AustrianLawLean.EStG.Jahresausgleich
