import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Arbeitslosenversicherung: Wer ist versichert? (Art. 1 §§ 1 bis 5 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): § 1 (`NOR40269857`), Art. 1 § 1a (`NOR40269866`), Art. 1 § 2 (`NOR12098164`), Art. 1 § 3 (`NOR40210694`), Art. 1 § 4 (`NOR40269858`), Art. 1 § 5 (`NOR40269859`).

Zum 1. Jänner 2027 (BGBl. I Nr. 62/2026, § 79 Abs 193): § 3 Abs 1 (`NOR40280220`) streicht die Worte „auf Grund ihres
Lebensalters“: „wenn diese nicht gemäß § 1 Abs. 2 lit. e von der Arbeitslosenversicherungspflicht ausgenommen sind.“ § 1 Abs 2
lit e (`NOR40280219`) verliert zugleich die Ausnahme für die Korridorpension und die Altersgrenze. Die Funktion
`einbezogen` rechnet nach dem Tag.

Dieses Modul bildet Art. I des AlVG ab: den Kreis der Versicherten (§ 1) samt den Ausnahmen, die mehrfach geringfügig Beschäftigten (§ 1a), die Heimarbeiter (§ 2), die Einbeziehung Selbständiger mit ihren Fristen (§ 3), die Meldepflichten (§ 4) und den erweiterten Dienstgeberbegriff (§ 5). Die Summenregel der Geringfügigkeit (§ 1 Abs 2 lit d und Abs 4 Satz 1, § 5 Abs 2 ASVG) steht schon in `AlVG.Arbeitslosengeld` (`Arbeitslosengeld.arbeitslosenversichert`); hier ist sie die Eingabe `Fall.geringfuegig`. Die Anwartschaft, die Bezugsdauer und die Höhe (§§ 14, 18, 21) stehen ebenfalls dort. Aufgehobene Teile (lit f des Abs 1, die Anmerkungen des RIS) sind nicht modelliert.

Zitate:
* **§ 1 AlVG:**
  * § 1 Satz 1: „Abs. 2 lit. e gilt für Personen, die nach dem 31. Dezember 1952 geboren sind (vgl. § 79 Abs. 124).“
  * § 1 Abs 1 Satz 1: „Für den Fall der Arbeitslosigkeit versichert (arbeitslosenversichert) sind“
  * § 1 Abs 1 lit a: „Dienstnehmer, die bei einem oder mehreren Dienstgebern beschäftigt sind,“
  * § 1 Abs 1 lit b: „Lehrlinge,“
  * § 1 Abs 1 lit c: „Heimarbeiter,“
  * § 1 Abs 1 lit d: „Personen, die zum Zwecke der vorgeschriebenen Ausbildung für den künftigen, abgeschlossene Hochschulbildung erfordernden Beruf nach Abschluß dieser Hochschulbildung beschäftigt sind, wenn die Ausbildung nicht im Rahmen eines Dienst- oder Lehrverhältnisses erfolgt, jedoch mit Ausnahme der Volontäre, die kein Entgelt beziehen,“
  * § 1 Abs 1 lit e: „Personen, die österreichische Staatsbürger oder diesen gleichzustellen sind (wie Staatsangehörige eines Mitgliedstaates des Abkommens über den Europäischen Wirtschaftsraum oder der Schweiz) und gemäß dem Entwicklungshelfergesetz, BGBl. Nr. 574/1983, von einer Entwicklungshilfeorganisation im Rahmen der Entwicklungshilfe als Entwicklungshelfer oder Experten beschäftigt oder ausgebildet werden,“
  * § 1 Abs 1 lit g: „Personen, die an einem Verwaltungspraktikum im Sinne des Abschnittes Ia des Vertragsbedienstetengesetzes 1948, BGBl. Nr. 86, teilnehmen,“
  * § 1 Abs 1 lit h: „Personen, die in einem Ausbildungsverhältnis zur Evangelischen Kirche A. B. oder zur Evangelischen Kirche H. B. stehen (Lehrvikare und Pfarramtskandidaten), sowie nicht definitiv bestellt geistliche Amtsträger dieser Kirchen,“
  * § 1 Abs 1 Schlussteil: „soweit sie in der Krankenversicherung auf Grund gesetzlicher Vorschriften pflichtversichert sind oder Anspruch auf Leistungen einer Krankenfürsorgeanstalt haben und nicht nach Maßgabe der folgenden Bestimmungen versicherungsfrei sind.“
  * § 1 Abs 2 Satz 1: „Ausgenommen von der Arbeitslosenversicherungspflicht sind“
  * § 1 Abs 2 lit a: „Personen, die die allgemeine Schulpflicht noch nicht beendet haben, sowie Personen, die der allgemeinen Schulpflicht nicht unterliegen oder von ihr befreit sind, bis zum 1. Juli des Kalenderjahres, in dem sie das 15. Lebensjahr vollenden;“
  * § 1 Abs 2 lit b: „Dienstnehmer, die in einem öffentlich-rechtlichen Dienstverhältnis zum Bund, zu einem Land, einem Gemeindeverband oder einer Gemeinde sowie zu einem von diesen Körperschaften verwalteten Betrieb, einer solchen Unternehmung, Anstalt, Stiftung oder einem solchen Fonds stehen, sofern sie gemäß § 5 Abs. 1 Z 3, 3a lit. b, 3b lit. b, 4 und 12 des Allgemeinen Sozialversicherungsgesetzes von der Vollversicherung nach § 4 des Allgemeinen Sozialversicherungsgesetzes ausgenommen sind;“
  * § 1 Abs 2 lit c: „Personen, die nach § 2 Abs. 1 Z 2 des Bauern-Sozialversicherungsgesetzes, BGBl. Nr. 559/1978, pflichtversichert sind;“
  * § 1 Abs 2 lit d: „(Freie) Dienstnehmer und Heimarbeiter, die nach der Höhe des Entgelts geringfügig beschäftigt sind und nicht der Pflichtversicherung nach § 1a unterliegen;“
  * § 1 Abs 2 lit e: „Personen, denen eine im § 22 Abs. 1 genannte Leistung zuerkannt wurde oder welche die Anspruchsvoraussetzungen für eine im § 22 Abs. 1 genannte Leistung, ausgenommen die Korridorpension, erfüllen, oder die jenes Lebensalter, das ein Jahr nach dem gesetzlichen Mindestalter für eine Korridorpension liegt, vollendet haben, ab dem Beginn des folgenden Kalendermonats;“
  * § 1 Abs 2 lit f: „Teilnehmerinnen und Teilnehmer am Freiwilligen Sozialjahr, am Freiwilligen Umweltschutzjahr, am Gedenkdienst oder am Friedens- und Sozialdienst im Ausland nach dem Freiwilligengesetz, BGBl. I Nr. 17/2012, hinsichtlich dieser gemäß § 4 Abs. 1 Z 11 ASVG versicherten Tätigkeit;“
  * § 1 Abs 2 lit g: „Teilnehmerinnen und Teilnehmer am Integrationsjahr nach dem Freiwilligengesetz, BGBl. I Nr. 17/2012, hinsichtlich dieser gemäß § 8 Abs. 1 Z 4a ASVG versicherten Tätigkeit.“
  * § 1 Abs 3: „Die Versicherungsfreiheit nach Abs. 2 ist bei Dienstnehmern, die bei demselben Dienstgeber zu versicherungspflichtiger und versicherungsfreier Beschäftigung herangezogen werden, nur dann gegeben, wenn sie überwiegend in versicherungsfreier Beschäftigung tätig sind.“
  * § 1 Abs 4 Satz 1: „Bei der Beurteilung der Frage, ob eine Beschäftigung als geringfügig gilt, ist § 5 Abs. 2 ASVG sinngemäß anzuwenden.“
  * § 1 Abs 4 Satz 2: „Eine Beschäftigung als Hausbesorger im Sinne des Hausbesorgergesetzes, BGBl. Nr. 16/1970, gilt jedoch dann als geringfügig, wenn das Entgelt die im § 5 Abs. 2 ASVG angeführten Beträge nicht überschreitet.“
  * § 1 Abs 5: „Abs. 4 erster Satz gilt sinngemäß für Heimarbeiter.“
  * § 1 Abs 6: „Für Beginn und Ende der Arbeitslosenversicherungspflicht gelten die §§ 10 und 11 des Allgemeinen Sozialversicherungsgesetzes.“
  * § 1 Abs 7: „Abs. 1 (Arbeitslosenversicherungspflicht) ist auf Eisenbahnbedienstete, für deren arbeitsrechtliche Ansprüche der Bund haftet und die unkündbar sind, ab 1. Jänner 2000 anzuwenden.“
  * § 1 Abs 8: „Freie Dienstnehmer im Sinne des § 4 Abs. 4 des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955, sind Dienstnehmern gleich gestellt.“
* **Art. 1 § 1a AlVG:**
  * § 1a: „(Freie) Dienstnehmer, die den Sonderbestimmungen über die Pflichtversicherung bei doppelter oder mehrfacher geringfügiger Beschäftigung nach dem ASVG oder dem DLSG (§§ 471f bis 471m ASVG) unterliegen, sind für die Dauer dieser Pflichtversicherung auch in der Arbeitslosenversicherung pflichtversichert.“
* **Art. 1 § 2 AlVG:**
  * § 2 Satz 1: „Für die Versicherung der in Heimarbeit beschäftigten Personen gilt § 1 Abs. 1 nur insoweit, als nicht durch Verordnung abweichende, die Eigenart dieser Beschäftigungsverhältnisse berücksichtigende Bestimmungen getroffen werden.“
  * § 2 Satz 2: „Diese können sich auf die Meldungen, den Beginn und das Ende der Versicherungspflicht, die Berechnung, Einhebung und Einzahlung der Versicherungsbeiträge sowie auf die Voraussetzungen des Anspruches auf die Versicherungsleistungen beziehen.“
  * § 2 Satz 3: „(BGBl. Nr. 17/1962, Art. I Z. 7; BGBl. Nr. 289/1976, Art. I Z. 2)“
* **Art. 1 § 3 AlVG:**
  * § 3 Abs 1: „Erwerbstätige Personen, die auf Grund einer Erwerbstätigkeit der Pflichtversicherung in der Pensionsversicherung nach dem GSVG unterliegen oder gemäß § 5 GSVG von dieser Pflichtversicherung ausgenommen sind, können nach Maßgabe der folgenden Bestimmungen in die Arbeitslosenversicherung einbezogen werden, wenn diese nicht auf Grund ihres Lebensalters gemäß § 1 Abs. 2 lit. e von der Arbeitslosenversicherungspflicht ausgenommen sind.“
  * § 3 Abs 2 Satz 1: „Personen, die die Voraussetzungen des Abs. 1 erfüllen, werden in die Arbeitslosenversicherung einbezogen, wenn sie fristgerecht ihren Eintritt in die Arbeitslosenversicherung erklären.“
  * § 3 Abs 2 Satz 2: „Diese Personen sind von der Sozialversicherungsanstalt der Selbständigen unmittelbar nach Einlangen der Meldung oder sonstigen Kenntnisnahme der Pflichtversicherung in der Pensionsversicherung oder Ausnahme von der Pflichtversicherung gemäß § 5 GSVG schriftlich auf die maßgeblichen Umstände der Einbeziehung in die Arbeitslosenversicherung, insbesondere die Frist für den zulässigen Eintritt in die Arbeitslosenversicherung, die Bindungsdauer der Entscheidung für oder gegen die Einbeziehung und die Wahlmöglichkeit der Beitragsgrundlage hinzuweisen.“
  * § 3 Abs 3 Satz 1: „Die Frist für den Eintritt in die Arbeitslosenversicherung gemäß Abs. 2 beträgt sechs Monate ab der Verständigung durch die Sozialversicherungsanstalt der Selbständigen.“
  * § 3 Abs 3 Satz 2: „Der Eintritt ist schriftlich mitzuteilen.“
  * § 3 Abs 3 Satz 3: „Wird der Eintritt in die Arbeitslosenversicherung binnen drei Monaten ab der Verständigung mitgeteilt, so erfolgt die Einbeziehung in die Arbeitslosenversicherung ab dem Beginn der die Pflichtversicherung in der Pensionsversicherung oder deren Ausnahme von der Pflichtversicherung gemäß § 5 GSVG begründenden Erwerbstätigkeit, frühestens ab 1. Jänner 2009, in den übrigen Fällen ab dem Beginn des auf das Einlangen der Mitteilung folgenden Kalendermonats.“
  * § 3 Abs 3 Satz 4: „Werden Erwerbstätige rückwirkend in die Pflichtversicherung in der Pensionsversicherung einbezogen, so erfolgt die Einbeziehung in die Arbeitslosenversicherung nur, wenn auch eine laufende Pflichtversicherung besteht, und frühestens ab dem Beginn des auf die Feststellung der Pflichtversicherung in der Pensionsversicherung folgenden Kalendermonats.“
  * § 3 Abs 4 Satz 1: „Personen, die den Eintritt in die Arbeitslosenversicherung erklären, haben eine der gemäß § 2 AMPFG zur Auswahl stehenden Beitragsgrundlagen auszuwählen.“
  * § 3 Abs 4 Satz 2: „Die gewählte Beitragsgrundlage gilt ab dem Beginn der Einbeziehung in die Arbeitslosenversicherung.“
  * § 3 Abs 4 Satz 3: „Die Einbeziehung in die Arbeitslosenversicherung und die gewählte Beitragsgrundlage gelten, soweit kein zulässiger Austritt erfolgt, für alle (künftigen) Zeiträume, in denen die Voraussetzungen des Abs. 1 vorliegen.“
  * § 3 Abs 5 Satz 1: „Personen, deren nicht genützte Eintrittsmöglichkeit in die Arbeitslosenversicherung oder deren Austritt aus der Arbeitslosenversicherung acht Jahre oder ein Vielfaches von acht Jahren zurück liegt, können (neuerlich) in die Arbeitslosenversicherung einbezogen werden.“
  * § 3 Abs 5 Satz 2: „Der Antrag ist bei der Sozialversicherungsanstalt der Selbständigen jeweils binnen sechs Monaten nach Ende des (letzten) achtjährigen Bindungszeitraums einzubringen.“
  * § 3 Abs 5 Satz 3: „Die Frist von sechs Monaten erstreckt sich um Zeiträume, in denen die Voraussetzungen des Abs. 1 nicht vorliegen.“
  * § 3 Abs 5 Satz 4: „Die (neuerliche) Einbeziehung in die Arbeitslosenversicherung erfolgt ab dem Vorliegen der Voraussetzungen, frühestens mit Beginn des folgenden Kalendermonats.“
  * § 3 Abs 6 Satz 1: „Personen, deren (zuletzt erfolgte) Einbeziehung in die Arbeitslosenversicherung gemäß Abs. 1 oder Abs. 5 acht Jahre oder ein Vielfaches von acht Jahren zurück liegt, können aus der Arbeitslosenversicherung austreten.“
  * § 3 Abs 6 Satz 2: „Der Austritt ist der Sozialversicherungsanstalt der Selbständigen jeweils binnen sechs Monaten nach Ende des (letzten) achtjährigen Bindungszeitraums mitzuteilen.“
  * § 3 Abs 6 Satz 3: „Die Frist von sechs Monaten erstreckt sich um Zeiträume, in denen die Voraussetzungen des Abs. 1 nicht vorliegen.“
  * § 3 Abs 6 Satz 4: „Die Arbeitslosenversicherung endet mit dem Ende des auf die Mitteilung des Austritts folgenden Kalendermonats.“
  * § 3 Abs 7 Satz 1: „Für die Durchführung der Arbeitslosenversicherung im Sinne der Abs. 1 bis 6 ist, soweit diese für Pflichtversicherte in der Arbeitslosenversicherung den Krankenversicherungsträgern obliegt (wie insbesondere die Feststellung der Versicherung, die Beitragseinhebung und Beitragsabfuhr) die Sozialversicherungsanstalt der Selbständigen zuständig.“
  * § 3 Abs 7 Satz 2: „Soweit dieses Bundesgesetz oder das AMPFG keine abweichenden Regelungen enthalten, gelten die vom jeweiligen Sozialversicherungsträger anzuwendenden sozialversicherungsrechtlichen Vorschriften.“
  * § 3 Abs 8 Satz 1: „Personen, die gemäß dem Bundesverfassungsgesetz über Kooperation und Solidarität bei der Entsendung von Einheiten und Einzelpersonen in das Ausland (KSE-BVG), BGBl. I Nr. 38/1997, in andere Staaten entsandt werden, sind zur Arbeitslosenversicherung zugelassen.“
  * § 3 Abs 8 Satz 2: „Die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit und Konsumentenschutz kann durch Verordnung weitere Personengruppen, die im Interesse Österreichs Hilfe im Ausland leisten, zur Arbeitslosenversicherung zulassen.“
  * § 3 Abs 8 Satz 3: „Die Arbeitslosenversicherung dieser Personen beginnt mit Antragstellung, frühestens ab Beginn der Tätigkeit, und endet mit Ende der Tätigkeit.“
  * § 3 Abs 8 Satz 4: „Für die Durchführung der Arbeitslosenversicherung dieser Personen ist die Österreichische Gesundheitskasse zuständig.“
* **Art. 1 § 4 AlVG:**
  * § 4 Abs 1: „Dienstgeber sowie gemäß § 3 in die Arbeitslosenversicherung einbezogene Personen sind verpflichtet, dem zuständigen Sozialversicherungsträger alle für die Durchführung der Arbeitslosenversicherung maßgebenden Daten mitzuteilen.“
  * § 4 Abs 2 Satz 1: „Die arbeitslosenversicherungspflichtig beschäftigte Person hat die gemäß Abs. 1 vorgeschriebenen Meldungen zu erstatten, wenn“
  * § 4 Abs 2 Z 1: „der Dienstgeber die Vorrechte der Exterritorialität genießt oder wenn dem Dienstgeber im Zusammenhang mit einem zwischenstaatlichen Vertrag oder der Mitgliedschaft Österreichs bei einer internationalen Organisation besondere Privilegien oder Immunitäten eingeräumt sind oder“
  * § 4 Abs 2 Z 2: „der Dienstgeber im Inland keine Betriebsstätte (Niederlassung, Geschäftsstelle, Niederlage) hat und für diesen keine Meldepflicht besteht.“
  * § 4 Abs 3: „Die An- und Abmeldungen arbeitslosenversicherungspflichtiger Personen zur gesetzlichen Krankenversicherung gelten auch als Meldungen zur Arbeitslosenversicherung.“
* **Art. 1 § 5 AlVG:**
  * § 5: „Unter Dienstgebern im Sinne dieses Bundesgesetzes sind auch Auftraggeber im Sinne des Heimarbeitsgesetzes 1960, BGBl. Nr. 105/1961, und Träger von Ausbildungseinrichtungen zu verstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Norm „AlVG §1“ usw. (der Vorschlag des Vorbereitungswerkzeugs, „AlVG Art1 §1“, fand nichts und wurde ersetzt): § 1 (3 Treffer), § 4 (1 Treffer), § 1a, § 2, § 3 und § 5 (je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH (die VwGH-Rechtsprechung zur Geringfügigkeit steht in `AlVG.Arbeitslosengeld`).
* **RS0050686** (`ECLI:AT:OGH0002:1993:RS0050686`, 10ObS10/93; 1993-01-28), zu § 1: »Bei den nach § 13 SUG sinngemäß anzuwendenden, die Arbeitslosenversicherungspflicht und die Anwartschaft regelnden §§ 1 und 14 ALVG handelt es sich um österreichische Rechtsvorschriften über das Arbeitslosengeld, die also zum sachlichen Geltungsbereich dieses Abkommens zählen.« Betrifft das Sonderunterstützungsgesetz und ein Abkommen, nicht eine Rechenregel dieses Moduls (gelesen, nicht modelliert). RS0076027 (dieselbe Entscheidung) hat denselben Wortlaut.
* **RS0029260** (`ECLI:AT:OGH0002:1994:RS0029260`, 9ObA349/93; 1994-04-06), zu § 1: »Keine Verpflichtung des Arbeitgebers, eine weder gesetzlich noch vertraglich vorgesehene Vorsorge für die negativen vermögensrechtlichen Folgen einer Treuepflichtverletzung, des Arbeitnehmers zu treffen (aus Fürsorgepflicht). Hier: Nach Disziplinarverfahren entlassener definitiv gestellter Angestellter der Z - Bank Austria AG war nach Gesetz nicht arbeitslosenversichert und macht entgangene Leistungen nach AlVG gegen Arbeitgeber geltend.« Arbeitsrechtliche Fürsorgepflicht; berührt die Versicherungspflicht nicht (gelesen, nicht modelliert).
* **RS0050771** (`ECLI:AT:OGH0002:1927:RS0050771`, 1Ob172/27; 1927-03-16), zu § 4: »(Zum ALVG 1920) Haftung des Arbeitgebers für eine wissentlich oder fahrlässig falsche Angabe in einer zur Erlangung der Arbeitslosenunterstützung ausgestellten Bestätigung.« Betrifft das AlVG 1920, nicht die geltende Meldepflicht (nicht einschlägig).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 1 Abs 2 lit a: „bis zum 1. Juli des Kalenderjahres, in dem sie das 15. Lebensjahr vollenden“. Ob der 1. Juli selbst noch ausgenommen ist, sagt der Wortlaut nicht; das Modell liefert dort `offen` (`Versicherungspflicht.schulpflicht_juli_grenzfall`).
* § 1 Abs 3: „überwiegend in versicherungsfreier Beschäftigung“. Das Gesetz nennt keine Messgröße (Zeit, Entgelt); das Modell nimmt die Messgröße als Eingabe und versteht „überwiegend“ als „mehr als“ (`Versicherungspflicht.mischung_gleichstand`).
* § 3 Abs 3 Satz 1, Abs 5 und 6: Monatsfristen ab der Verständigung und nach dem Ende des Bindungszeitraums. Das Modell lässt sie mit dem Tag gleicher Zahl im Zielmonat enden (Klemmregel am Monatsende). Es sind Fristen für Erklärungen und Anträge der Person gegenüber dem Versicherungsträger, also Handlungen der Partei. Ob § 33 Abs 2 AVG (Verfahrensfrist) oder Art 5 EuFrÜb (materiellrechtliche Frist; nach VwGH 95/18/0786, wie es `Grundlagen.Fristende` anführt, die Entscheidung selbst nicht gelesen) gilt, sagt weder das GSVG noch das B-KUVG in den gelesenen Bestimmungen (ob eine Sonderregel besteht, ist nicht abgefragt). Das Modell rechnet daher beide Regeln und gibt `offen`, wo sie auseinandergehen (24. Dezember, Karfreitag); bei einem Ende an einem Samstag, Sonntag oder Feiertag rücken beide auf den nächsten Werktag. Das gilt auch für die Drei-Monats-Grenze des Abs 3 Satz 3: ist offen, ob die Mitteilung noch binnen der drei Monate lag, liefert `einbeziehungsbeginn` das Paar aus frühestem und spätestem Beginn. Nicht verschoben wird die Untergrenze (Ablauf des Bindungszeitraums, ein Anknüpfungstag und kein Fristende). „Folgender Kalendermonat“ in Abs 5 Satz 4 bezieht das Modell auf den Antrag; der Satz nennt den Anknüpfungspunkt nicht. (`Versicherungspflicht.eintrittsfrist_beispiele`, `Versicherungspflicht.einbeziehungsbeginn_beispiele`, `Versicherungspflicht.antragsfenster_beispiele`)
* § 1 Abs 1 Schlussteil: Das Gesetz sagt „soweit“ sie krankenversichert sind; das Modell prüft das als Voraussetzung der Versicherung insgesamt.

## Befunde

* **Ohne Kreis oder ohne Krankenversicherung ordnet § 1 Abs 1 nichts an (`Versicherungspflicht.versichert_braucht_kreis_und_kv`):** Der Ausgang ist dann `nein`, ohne dass eine Ausnahme geprüft wird.
* **Feststehend schlägt offen (`Versicherungspflicht.feststehende_ausnahme_schlaegt_offen`, `Versicherungspflicht.versichert_beispiele`):** Ist lit a am 1. Juli offen, aber eine andere Ausnahme steht fest, ist die Ausnahme entschieden.
* **Die Ausnahme der Pensionisten gilt nur für nach 1952 Geborene (`Versicherungspflicht.lit_e_stichtag`, `Versicherungspflicht.pension_vor_1953_keine_ausnahme`).**
* **Gleichstand der Beschäftigungen heißt pflichtig (`Versicherungspflicht.mischung_gleichstand`).**
* **Heimarbeit (`Versicherungspflicht.heimarbeit_sonstiges_immer_paragraf1`, `Versicherungspflicht.heimarbeit_beispiel`):** Die Verordnung geht nur zu den genannten Gegenständen vor.
* **Fristen mit beidseitigen Grenzfällen (`Versicherungspflicht.eintrittsfrist_beispiele`, `Versicherungspflicht.einbeziehungsbeginn_beispiele`, `Versicherungspflicht.antragsfenster_beispiele`, `Versicherungspflicht.austritt_beispiele`, `Versicherungspflicht.beginn_nie_vor_2009`).**

**Annahmen:** (1) Die Tatsachen zu den Ausnahmen (lit b, c, d, f, g) sind Eingaben; die Summenregel der Geringfügigkeit steht in `AlVG.Arbeitslosengeld`. (2) Die Messgröße für „überwiegend“ ist eine gemeinsame Einheit der beiden Anteile. (3) Zeiträume, um die sich die Fristen des § 3 Abs 5 und 6 erstrecken, kommen als Zahl der Tage in das Modell. (4) Daten sind gültige Kalendertage; Fristen für Handlungen der Person (Abs 3, 5 und 6) enden am nächsten Werktag, wenn ihr letzter Tag auf ein Wochenende oder einen Feiertag fällt; am 24. Dezember und am Karfreitag gehen § 33 Abs 2 AVG und Art 5 EuFrÜb auseinander (offen).

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 158 Mutanten, 141 gültig, 134 getötet, 7 überlebt, 17 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: naechsterMonatsletzter und austrittEnde; gezielt von Hand mutiert (Tag 28, Tag 1 statt des letzten Tages, erster statt letzter Tag, keine Verschiebung): alle getötet durch die Sätze zu den Monatsgrenzen. Überlebende (7), alle gleichwertig: ausnahmeSchulpflicht mit Tag 0 statt 1 (der 0. Juli ist kein gültiges Datum, für gültige Daten dieselbe Entscheidung); fünfmal vertauschte Argumente von spaeter (einbeziehungsbeginn dreimal, neuerlicheEinbeziehung, entsandtenBeginn): spaeter ist symmetrisch (Satz spaeter_comm); in einbeziehungsbeginn kleiner statt kleiner-gleich beim Ordnen des Paares (bei gleichen Tagen ist die Reihenfolge gleichgültig). Nicht mutiert: das Muster musterDienstnehmer (Beispieldaten).

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für die geänderte Definition `einbezogen`: 14 Mutanten, 14 gültig, 14 getötet, 0 überlebt.

## Nicht modelliert

* @nicht-modelliert p1/abs4/satz1: Verweis: Geringfügigkeit nach § 5 Abs 2 ASVG sinngemäß; die Rechenregel (Summenregel) steht in `AlVG.Arbeitslosengeld` und `ASVG.Pflichtversicherung`, nicht doppelt modelliert.
* @nicht-modelliert p1/abs5: Verweis (Abs 4 Satz 1 sinngemäß für Heimarbeiter); die Wirkung steht in `AlVG.Arbeitslosengeld`.
* @nicht-modelliert p1/abs6: Verweis auf §§ 10 und 11 ASVG für Beginn und Ende der Versicherungspflicht; keine eigene Regel im AlVG.
* @nicht-modelliert art1p3/abs2/satz2: Pflicht der Sozialversicherungsanstalt, auf die Umstände der Einbeziehung hinzuweisen (Organisationspflicht ohne prüfbare Rechtsfolge im Modell).
* @nicht-modelliert art1p3/abs4/satz1: Auswahl einer Beitragsgrundlage nach § 2 AMPFG; die Beitragsgrundlagen stehen im AMPFG (anderes Gesetz).
* @nicht-modelliert art1p3/abs4/satz2: Wirkung der gewählten Beitragsgrundlage ab Beginn der Einbeziehung; folgt aus dem Beginn (`Versicherungspflicht.einbeziehungsbeginn`), keine eigene Rechenregel.
* @nicht-modelliert art1p3/abs7: Zuständigkeitsregel (Sozialversicherungsanstalt der Selbständigen, Anwendung der sozialversicherungsrechtlichen Vorschriften): Organisationsnorm ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert art1p3/abs8/satz2: Verordnungsermächtigung der Bundesministerin oder des Bundesministers für weitere Personengruppen; ohne Verordnung keine Regel (keine gelesen).
* @nicht-modelliert art1p3/abs8/satz4: Zuständigkeit der Österreichischen Gesundheitskasse: Organisationsnorm.
* @nicht-modelliert art1p4/abs3: Anrechnungsregel (Meldung zur Krankenversicherung gilt auch für die Arbeitslosenversicherung) ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert art1p5/t1: Erweiterung des Dienstgeberbegriffs (Auftraggeber nach dem Heimarbeitsgesetz 1960, Träger von Ausbildungseinrichtungen): reine Definition ohne eigene Rechenregel.
* @nicht-modelliert art1p2/t1/satz3: Anmerkung des RIS (Fundstellen), kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 3, 4, 5 AlVG | `versichert_beispiele`, `versichert_braucht_kreis_und_kv`, `feststehende_ausnahme_schlaegt_offen`, `schulpflicht_juli_grenzfall`, `lit_e_stichtag`, `pension_vor_1953_keine_ausnahme`

namespace AustrianLawLean.AlVG.Versicherungspflicht

open AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 1: Wer ist arbeitslosenversichert? -/

/-- Die Personenkreise des § 1 Abs 1 lit a bis h (lit f ist aufgehoben). Freie Dienstnehmer im Sinn des § 4 Abs 4 ASVG
    sind Dienstnehmern gleichgestellt und stehen unter `dienstnehmer`.
    @key p1/abs1/satz1, p1/abs1/lita, p1/abs1/litb, p1/abs1/litc, p1/abs1/litd, p1/abs1/lite, p1/abs1/litg, p1/abs1/lith, p1/abs8 -/
inductive Personenkreis where
  /-- lit a: Dienstnehmer (Abs 8: auch freie Dienstnehmer). -/
  | dienstnehmer
  /-- lit b: Lehrlinge. -/
  | lehrling
  /-- lit c: Heimarbeiter. -/
  | heimarbeiter
  /-- lit d: Ausbildung für einen Beruf, der abgeschlossene Hochschulbildung erfordert (nicht im Dienst- oder Lehrverhältnis). -/
  | hochschulAusbildung
  /-- lit e: Entwicklungshelfer und Experten. -/
  | entwicklungshelfer
  /-- lit g: Verwaltungspraktikum nach dem Vertragsbedienstetengesetz 1948. -/
  | verwaltungspraktikum
  /-- lit h: Lehrvikare, Pfarramtskandidaten und nicht definitiv bestellte geistliche Amtsträger der Evangelischen Kirchen. -/
  | evangelischeKirche
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 1 Abs 2 (Ausnahmen), Abs 3 (überwiegend) und zum Schlussteil von Abs 1. Alle Felder sind Pflichtfelder
    (keine stillen Voreinstellungen). -/
structure Fall where
  /-- Gehört die Person zu einem Kreis des Abs 1 lit a bis h? (`none`: nein.) -/
  kreis : Option Personenkreis
  /-- Schlussteil Abs 1: in der Krankenversicherung pflichtversichert oder Anspruch auf Leistungen einer Krankenfürsorgeanstalt. -/
  krankenversichert : Bool
  /-- Abs 2 lit a: Ergebnis von `ausnahmeSchulpflicht` (kann offen sein). -/
  schulpflicht : Wertung
  /-- Abs 2 lit b: öffentlich-rechtliches Dienstverhältnis, von der Vollversicherung nach § 4 ASVG ausgenommen. -/
  oeffentlichRechtlich : Bool
  /-- Abs 2 lit c: nach § 2 Abs 1 Z 2 BSVG pflichtversichert. -/
  bauernPflichtversichert : Bool
  /-- Abs 2 lit d: (freier) Dienstnehmer oder Heimarbeiter, nach der Höhe des Entgelts geringfügig beschäftigt (Abs 4:
      § 5 Abs 2 ASVG sinngemäß). -/
  geringfuegig : Bool
  /-- Abs 2 lit d, Halbsatz 2: unterliegt der Pflichtversicherung nach § 1a. -/
  pflichtversichertNach1a : Bool
  /-- Abs 2 lit e: Anspruch auf eine Leistung nach § 22 Abs 1 (Pension) oder die Anspruchsvoraussetzungen dafür. -/
  pensionsausschluss : Bool
  /-- Geburtstag (Satz „Abs. 2 lit. e gilt für Personen, die nach dem 31. Dezember 1952 geboren sind“). -/
  geburt : Datum
  /-- Abs 2 lit f: Freiwilliges Sozialjahr, Umweltschutzjahr, Gedenkdienst, Friedens- und Sozialdienst (§ 4 Abs 1 Z 11 ASVG). -/
  freiwilligenjahr : Bool
  /-- Abs 2 lit g: Integrationsjahr (§ 8 Abs 1 Z 4a ASVG). -/
  integrationsjahr : Bool
  /-- Abs 3: beim selben Dienstgeber versicherungsfreie und versicherungspflichtige Beschäftigung: (freier Anteil, pflichtiger
      Anteil), in einer gemeinsamen Einheit; `none`: keine gemischte Beschäftigung. -/
  mischung : Option (Nat × Nat)

/-- Abs 2 lit a, erste Alternative: Wer die allgemeine Schulpflicht noch nicht beendet hat, ist ausgenommen. Zweite
    Alternative: Wer ihr nicht unterliegt oder von ihr befreit ist, ist „bis zum 1. Juli des Kalenderjahres, in dem sie das 15.
    Lebensjahr vollenden“, ausgenommen. Ob der 1. Juli selbst noch dazugehört, sagt der Wortlaut nicht: dann `offen`.
    @key p1/abs2/lita -/
def ausnahmeSchulpflicht (schulpflichtNochNichtBeendet unterliegtNichtOderBefreit : Bool) (geburtsjahr : Nat)
    (stichtag : Datum) : Wertung :=
  if schulpflichtNochNichtBeendet then .ja
  else if unterliegtNichtOderBefreit then
    (if Datum.lt stichtag ⟨geburtsjahr + 15, 7, 1⟩ then .ja
     else if stichtag = ⟨geburtsjahr + 15, 7, 1⟩ then .offen else .nein)
  else .nein

/-- „Abs. 2 lit. e gilt für Personen, die nach dem 31. Dezember 1952 geboren sind (vgl. § 79 Abs. 124).“ Das ist
    im RIS-Dokument der Bestimmung ein „Beachte“-Vermerk, kein Normtext; die Regel selbst steht in § 79 Abs 124. -/
def litEAnwendbar (geburt : Datum) : Bool := Datum.lt ⟨1952, 12, 31⟩ geburt

/-- Abs 3: „überwiegend“ in versicherungsfreier Beschäftigung heißt mehr als in versicherungspflichtiger (bei Gleichstand nicht
    überwiegend). Die Messgröße (Zeit oder Entgelt) nennt das Gesetz nicht; sie ist Eingabe.
    @key p1/abs3 -/
def ueberwiegendFrei (frei pflichtig : Nat) : Bool := pflichtig < frei

/-- Abs 2 (und Abs 3): Liegt eine Ausnahme vor? `ja` steht fest, wenn eine Ausnahme sicher vorliegt, `nein`, wenn sicher
    keine, sonst `offen` (nur durch lit a). Bei gemischter Beschäftigung (Abs 3) ist die Versicherungsfreiheit nur gegeben, wenn
    sie überwiegt.
    @key p1/abs2/satz1, p1/abs2/litb, p1/abs2/litc, p1/abs2/litd, p1/abs2/lite, p1/abs2/litf, p1/abs2/litg -/
def ausnahme (f : Fall) : Wertung :=
  let sonst : Bool := f.oeffentlichRechtlich || f.bauernPflichtversichert ||
    (f.geringfuegig && !f.pflichtversichertNach1a) || (f.pensionsausschluss && litEAnwendbar f.geburt) ||
    f.freiwilligenjahr || f.integrationsjahr
  let roh : Wertung := Wertung.oder (if sonst then .ja else .nein) f.schulpflicht
  match f.mischung with
  | none => roh
  | some (frei, pflichtig) => if ueberwiegendFrei frei pflichtig then roh else .nein

/-- Abs 1 mit Abs 2 und Schlussteil: arbeitslosenversichert nach § 1? `ja` nur für einen Kreis des Abs 1 mit Krankenversicherung
    und ohne Ausnahme; `nein`, wenn kein Kreis, keine Krankenversicherung oder sicher eine Ausnahme vorliegt; `offen`, wenn
    nur lit a (1. Juli) offen ist. Eine feststehende Ausnahme schlägt eine offene.
    @key p1/abs1/s1 -/
def versichert (f : Fall) : Wertung :=
  match f.kreis with
  | none => .nein
  | some _ => if f.krankenversichert then Wertung.nicht (ausnahme f) else .nein

/-- Abs 4 Satz 2: Eine Beschäftigung als Hausbesorger gilt als geringfügig, wenn das Entgelt die Beträge des § 5 Abs 2 ASVG
    nicht überschreitet (die Grenze ist Eingabe, in Cent).
    @key p1/abs4/satz2 -/
def hausbesorgerGeringfuegig (grenze entgelt : Nat) : Bool := entgelt ≤ grenze

/-- Abs 7: Für Eisenbahnbedienstete, für deren arbeitsrechtliche Ansprüche der Bund haftet und die unkündbar sind, ist Abs 1
    ab 1. Jänner 2000 anzuwenden.
    @key p1/abs7 -/
def eisenbahnerPflichtig (tag : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ tag

/-! ## § 1a: mehrfache geringfügige Beschäftigung -/

/-- § 1a: (Freie) Dienstnehmer, die den Sonderbestimmungen über die Pflichtversicherung bei doppelter oder mehrfacher
    geringfügiger Beschäftigung unterliegen, sind für die Dauer dieser Pflichtversicherung auch arbeitslosenversichert.
    @key art1p1a/t1 -/
def pflichtNach1a (sonderbestimmungen pflichtversicherungBesteht : Bool) : Bool :=
  sonderbestimmungen && pflichtversicherungBesteht

/-- § 1 Abs 1 bis 3 und § 1a zusammen: Wer nach § 1a pflichtversichert ist, ist arbeitslosenversichert. -/
def versichertGesamt (f : Fall) : Wertung :=
  if f.pflichtversichertNach1a then .ja else versichert f

/-! ## § 2: Heimarbeit -/

/-- Gegenstände, auf die sich eine Verordnung für Heimarbeiter beziehen kann (§ 2 Satz 2). -/
inductive Gegenstand where
  /-- Meldungen. -/
  | meldungen
  /-- Beginn und Ende der Versicherungspflicht. -/
  | beginnEnde
  /-- Berechnung, Einhebung und Einzahlung der Beiträge. -/
  | beitraege
  /-- Voraussetzungen des Anspruchs auf die Versicherungsleistungen. -/
  | anspruchsvoraussetzungen
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer gilt für Heimarbeiter: § 1 Abs 1 oder eine Verordnung. -/
inductive Heimarbeit where
  /-- § 1 Abs 1 gilt. -/
  | paragraf1
  /-- Die Verordnung weicht ab. -/
  | verordnung
  deriving DecidableEq, Repr

/-- § 2 Satz 1 und 2: § 1 Abs 1 gilt für Heimarbeiter nur insoweit, als nicht durch Verordnung abweichende Bestimmungen
    getroffen werden, und diese können sich auf die genannten Gegenstände beziehen. `verordnung g` sagt, ob eine Verordnung
    zum Gegenstand `g` abweichend regelt; zu `sonstiges` trägt die Ermächtigung nicht, dort gilt § 1 Abs 1.
    @key art1p2/t1/satz1, art1p2/t1/satz2 -/
def heimarbeit (verordnung : Gegenstand → Bool) (g : Gegenstand) : Heimarbeit :=
  if g = .sonstiges then .paragraf1 else if verordnung g then .verordnung else .paragraf1

/-! ## § 3: Einbeziehung Selbständiger -/

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- Erster Tag des auf `d` folgenden Kalendermonats. -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Letzter Tag des auf `d` folgenden Kalendermonats. -/
def naechsterMonatsletzter (d : Datum) : Datum :=
  let e := naechsterMonatserster d
  ⟨e.jahr, e.monat, Datum.tageImMonat e.jahr e.monat⟩

/-- Abs 1: Wer der Pflichtversicherung in der Pensionsversicherung nach dem GSVG unterliegt oder nach § 5 GSVG davon
    ausgenommen ist, kann einbezogen werden, wenn er nicht nach § 1 Abs 2 lit e ausgenommen ist. Bis 31. Dezember 2026 zählt
    nur die Ausnahme „auf Grund ihres Lebensalters“ (`litEAlter`), ab 1. Jänner 2027 jede Ausnahme nach lit e, die dann
    keine Altersgrenze mehr hat (`litELeistung`: Leistung zuerkannt oder Anspruchsvoraussetzungen erfüllt, ab dem folgenden
    Kalendermonat). `tag` ist der Tag, für den die Einbeziehung beurteilt wird. Abs 2: Er wird einbezogen, wenn er
    fristgerecht seinen Eintritt erklärt.
    @key art1p3/abs1, art1p3/abs2/satz1 -/
def einbezogen (tag : Datum) (gsvgPensionspflicht gsvgAusnahmeNachParagraf5 litEAlter litELeistung : Bool)
    (eintrittFristgerecht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool ((gsvgPensionspflicht || gsvgAusnahmeNachParagraf5)
    && !(if Datum.le ⟨2027, 1, 1⟩ tag then litELeistung else litEAlter))) eintrittFristgerecht

/-- Abs 3 Satz 1: Der Eintritt ist innerhalb von sechs Monaten ab der Verständigung zu erklären. Der Tag, auf den die Frist
    der Monate nach der Verständigung fällt (gleiche Tageszahl), gehört noch dazu (Annahme, siehe Spannungen). Fällt er auf einen Samstag, Sonntag oder
    Feiertag, endet die Frist am nächsten Werktag; ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt, ist offen, das Ergebnis ist `offen`, wo die Regeln auseinandergehen
    (24. Dezember, Karfreitag; siehe Spannungen).
    @key art1p3/abs3/satz1, art1p3/abs3/satz2 -/
def eintrittFristgerecht (verstaendigung mitteilung : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusMonate verstaendigung 6) mitteilung

/-- Abs 3 Satz 3 und 4: Beginn der Einbeziehung. Binnen drei Monaten ab der Verständigung mitgeteilt: ab Beginn der
    pflichtbegründenden Erwerbstätigkeit, frühestens 1. Jänner 2009; sonst ab Beginn des auf das Einlangen der Mitteilung
    folgenden Kalendermonats. Das Ergebnis ist das Paar aus dem frühesten und dem spätesten möglichen Beginn: sie fallen auseinander, wenn offen ist, ob die Mitteilung noch binnen
    der drei Monate lag (§ 33 Abs 2 AVG gegen Art 5 EuFrÜb). Bei rückwirkender Einbeziehung in die Pensionsversicherung: nur bei laufender
    Pflichtversicherung (sonst `none`) und frühestens ab Beginn des auf die Feststellung folgenden Kalendermonats.
    @key art1p3/abs3/satz3, art1p3/abs3/satz4 -/
def einbeziehungsbeginn (verstaendigung mitteilung beginnErwerbstaetigkeit : Datum)
    (rueckwirkendFestgestellt : Option Datum) (laufendePflichtversicherung : Bool) : Option (Datum × Datum) :=
  let rueckwirkend : Datum := spaeter beginnErwerbstaetigkeit ⟨2009, 1, 1⟩
  let spaet : Datum := naechsterMonatserster mitteilung
  let basis : Datum × Datum :=
    match rechtzeitigAvgOderArt5 (Datum.plusMonate verstaendigung 3) mitteilung with
    | .ja => (rueckwirkend, rueckwirkend)
    | .nein => (spaet, spaet)
    | .offen => if Datum.le rueckwirkend spaet then (rueckwirkend, spaet) else (spaet, rueckwirkend)
  match rueckwirkendFestgestellt with
  | none => some basis
  | some fest =>
    if laufendePflichtversicherung then some (spaeter basis.1 (naechsterMonatserster fest), spaeter basis.2 (naechsterMonatserster fest))
    else none

/-- Abs 4 Satz 3: Die Einbeziehung gilt, soweit kein zulässiger Austritt erfolgt, für alle künftigen Zeiträume, in denen die
    Voraussetzungen des Abs 1 vorliegen.
    @key art1p3/abs4/satz3 -/
def einbezogenAm (beginn : Datum) (austrittsEnde : Option Datum) (voraussetzungenAmTag : Bool) (tag : Datum) : Bool :=
  Datum.le beginn tag && voraussetzungenAmTag &&
    (match austrittsEnde with | none => true | some e => Datum.le tag e)

/-- Abs 5 Satz 1 und 2, Abs 6 Satz 1 und 2: Frühestens, wenn der Bindungszeitraum (acht Jahre oder ein Vielfaches davon
    nach der Einbeziehung oder dem Austritt) abgelaufen ist, und spätestens sechs Monate danach (verlängert um Zeiträume,
    in denen die Voraussetzungen des Abs 1 nicht vorlagen, Satz 3).
    @key art1p3/abs5/satz1, art1p3/abs5/satz2, art1p3/abs5/satz3, art1p3/abs6/satz1, art1p3/abs6/satz2, art1p3/abs6/satz3 -/
def antragFristgerecht (ausgangstag : Datum) (vielfaches : Nat) (luecketage : Nat) (antrag : Datum) : Wertung :=
  let ende := Datum.plusJahre ausgangstag (8 * vielfaches)
  Wertung.und (Wertung.ofBool (1 ≤ vielfaches && Datum.le ende antrag))
    (rechtzeitigAvgOderArt5 (Datum.plusTage (Datum.plusMonate ende 6) luecketage) antrag)

/-- Abs 5 Satz 4: Die neuerliche Einbeziehung erfolgt ab dem Vorliegen der Voraussetzungen, frühestens mit Beginn des
    folgenden Kalendermonats (hier: nach dem Antrag, siehe Spannungen).
    @key art1p3/abs5/satz4 -/
def neuerlicheEinbeziehung (voraussetzungenAb antrag : Datum) : Datum :=
  spaeter voraussetzungenAb (naechsterMonatserster antrag)

/-- Abs 6 Satz 4: Die Arbeitslosenversicherung endet mit dem Ende des auf die Mitteilung des Austritts folgenden Kalendermonats.
    @key art1p3/abs6/satz4 -/
def austrittEnde (mitteilung : Datum) : Datum := naechsterMonatsletzter mitteilung

/-- Abs 8 Satz 1 bis 3: Entsandte nach dem KSE-BVG sind zugelassen; die Versicherung beginnt mit Antragstellung, frühestens
    mit Beginn der Tätigkeit, und endet mit Ende der Tätigkeit.
    @key art1p3/abs8/satz1, art1p3/abs8/satz3 -/
def entsandtenBeginn (antrag taetigkeitsbeginn : Datum) : Datum := spaeter antrag taetigkeitsbeginn

/-! ## § 4: Meldungen -/

/-- Wer erstattet die Meldungen? -/
inductive Melder where
  /-- Der Dienstgeber (Abs 1). -/
  | dienstgeber
  /-- Die arbeitslosenversicherungspflichtig beschäftigte Person selbst (Abs 2). -/
  | beschaeftigter
  deriving DecidableEq, Repr

/-- Abs 1 und 2: Meldepflichtig ist der Dienstgeber; die beschäftigte Person meldet selbst, wenn der Dienstgeber die Vorrechte
    der Exterritorialität oder besondere Privilegien oder Immunitäten genießt (Z 1) oder im Inland keine Betriebsstätte hat
    und für ihn keine Meldepflicht besteht (Z 2).
    @key art1p4/abs1, art1p4/abs2/satz1, art1p4/abs2/z1, art1p4/abs2/z2 -/
def melder (exterritorial keineBetriebsstaette keineMeldepflichtDesDienstgebers : Bool) : Melder :=
  if exterritorial || (keineBetriebsstaette && keineMeldepflichtDesDienstgebers) then .beschaeftigter else .dienstgeber

/-! ## Muster und Sätze -/

/-- Muster: ein Dienstnehmer mit Krankenversicherung, ohne Ausnahme (Nicht-Leerheit: Ausgang `ja`). -/
def musterDienstnehmer : Fall :=
  { kreis := some .dienstnehmer, krankenversichert := true, schulpflicht := .nein, oeffentlichRechtlich := false,
    bauernPflichtversichert := false, geringfuegig := false, pflichtversichertNach1a := false,
    pensionsausschluss := false, geburt := ⟨1990, 5, 1⟩, freiwilligenjahr := false, integrationsjahr := false,
    mischung := none }

/-- Beispiel: ohne Ausnahme `ja`; geringfügig und allein `nein`; geringfügig, aber nach § 1a pflichtversichert `ja`; lit a am
    1. Juli `offen`. -/
theorem versichert_beispiele :
    versichert musterDienstnehmer = .ja ∧
    versichert { musterDienstnehmer with geringfuegig := true } = .nein ∧
    versichertGesamt { musterDienstnehmer with geringfuegig := true, pflichtversichertNach1a := true } = .ja ∧
    versichert { musterDienstnehmer with schulpflicht := .offen } = .offen := by
  decide

/-- Befund: Ohne Krankenversicherung (Schlussteil) und ohne Kreis des Abs 1 ordnet § 1 Abs 1 keine Versicherung an. -/
theorem versichert_braucht_kreis_und_kv (f : Fall) (h : f.kreis = none ∨ f.krankenversichert = false) :
    versichert f = .nein := by
  unfold versichert
  rcases h with h | h
  · simp [h]
  · cases f.kreis <;> simp [h]

/-- Befund: Eine feststehende Ausnahme schlägt eine offene (lit a am 1. Juli): öffentlich-rechtliches Dienstverhältnis macht
    `ja` bei der Ausnahme, auch wenn `schulpflicht` offen ist. -/
theorem feststehende_ausnahme_schlaegt_offen (f : Fall) (h : f.oeffentlichRechtlich = true) (hm : f.mischung = none) :
    ausnahme f = .ja := by
  unfold ausnahme
  simp [h, hm, Wertung.oder]

/-- Beispiel: lit a, zweite Alternative, beidseitig am 1. Juli des Jahres, in dem das 15. Lebensjahr vollendet wird: einen
    Tag davor `ja`, am Tag selbst `offen`, einen Tag danach `nein`. -/
theorem schulpflicht_juli_grenzfall :
    ausnahmeSchulpflicht false true 2010 ⟨2025, 6, 30⟩ = .ja ∧
    ausnahmeSchulpflicht false true 2010 ⟨2025, 7, 1⟩ = .offen ∧
    ausnahmeSchulpflicht false true 2010 ⟨2025, 7, 2⟩ = .nein ∧
    ausnahmeSchulpflicht true false 2010 ⟨2025, 7, 2⟩ = .ja ∧
    ausnahmeSchulpflicht false false 2010 ⟨2020, 1, 1⟩ = .nein := by
  decide

/-- Beispiel: lit e gilt nur für nach dem 31. Dezember 1952 Geborene (beidseitig). -/
theorem lit_e_stichtag :
    litEAnwendbar ⟨1952, 12, 31⟩ = false ∧ litEAnwendbar ⟨1953, 1, 1⟩ = true := by decide

/-- Befund: Wer vor dem Stichtag geboren ist, kann sich nicht auf lit e als Ausnahme berufen. -/
theorem pension_vor_1953_keine_ausnahme :
    ausnahme { musterDienstnehmer with pensionsausschluss := true, geburt := ⟨1952, 12, 31⟩ } = .nein ∧
    ausnahme { musterDienstnehmer with pensionsausschluss := true, geburt := ⟨1953, 1, 1⟩ } = .ja := by
  decide

/-- Befund (Abs 3): „Überwiegend“ ist mehr als die Hälfte; bei Gleichstand ist die Versicherungsfreiheit nicht gegeben. -/
theorem mischung_gleichstand :
    ueberwiegendFrei 5 5 = false ∧ ueberwiegendFrei 6 5 = true ∧
    ausnahme { musterDienstnehmer with geringfuegig := true, mischung := some (5, 5) } = .nein ∧
    ausnahme { musterDienstnehmer with geringfuegig := true, mischung := some (6, 5) } = .ja := by
  decide

/-- Beispiel: Abs 7 beidseitig (31. Dezember 1999 / 1. Jänner 2000) und Abs 4 Satz 2 (Grenze genau erreicht). -/
theorem abs7_und_hausbesorger :
    eisenbahnerPflichtig ⟨1999, 12, 31⟩ = false ∧ eisenbahnerPflichtig ⟨2000, 1, 1⟩ = true ∧
    hausbesorgerGeringfuegig 55100 55100 = true ∧ hausbesorgerGeringfuegig 55100 55101 = false := by
  decide

/-- Befund: Für Heimarbeiter gilt zu allem, was die Verordnungsermächtigung nicht nennt, immer § 1 Abs 1 (auch wenn eine
    Verordnung dazu etwas regeln wollte). -/
theorem heimarbeit_sonstiges_immer_paragraf1 (vo : Gegenstand → Bool) : heimarbeit vo .sonstiges = .paragraf1 := by
  simp [heimarbeit]

/-- Beispiel: Eine Verordnung zu den Meldungen geht vor, zu den Beiträgen ohne Verordnung gilt § 1 Abs 1. -/
theorem heimarbeit_beispiel :
    heimarbeit (fun g => decide (g = .meldungen)) .meldungen = .verordnung ∧
    heimarbeit (fun g => decide (g = .meldungen)) .beitraege = .paragraf1 := by
  decide

/-- Beispiel (Abs 3 Satz 1, beidseitig; Klemmregel): Verständigung am 31. August: Frist bis 28. Februar des Folgejahres. Verständigung am 8. Juni 2024: das rechnerische Ende ist Sonntag, 8. Dezember 2024 (zugleich Feiertag); die Frist
    läuft bis Montag, 9. Dezember. Endet sie am Karfreitag (Verständigung am 3. Oktober 2025, 3. April 2026), ist ein Eintritt bis 3. April `ja`, vom 4. bis 7. April `offen` (Art 5 EuFrÜb: Karfreitag
    offen; § 33 Abs 2 AVG: bis Dienstag, 7. April), danach `nein`; endet sie am 24. Dezember (Verständigung am 24. Juni 2025), ist er bis 24. Dezember `ja`, bis Montag, 29. Dezember
    `offen` (nur § 33 Abs 2 AVG rückt), danach `nein`. -/
theorem eintrittsfrist_beispiele :
    eintrittFristgerecht ⟨2024, 1, 31⟩ ⟨2024, 7, 31⟩ = .ja ∧
    eintrittFristgerecht ⟨2024, 1, 31⟩ ⟨2024, 8, 1⟩ = .nein ∧
    eintrittFristgerecht ⟨2024, 8, 31⟩ ⟨2025, 2, 28⟩ = .ja ∧
    eintrittFristgerecht ⟨2024, 8, 31⟩ ⟨2025, 3, 1⟩ = .nein ∧
    eintrittFristgerecht ⟨2024, 6, 8⟩ ⟨2024, 12, 9⟩ = .ja ∧
    eintrittFristgerecht ⟨2024, 6, 8⟩ ⟨2024, 12, 10⟩ = .nein ∧
    eintrittFristgerecht ⟨2025, 6, 24⟩ ⟨2025, 12, 24⟩ = .ja ∧
    eintrittFristgerecht ⟨2025, 6, 24⟩ ⟨2025, 12, 29⟩ = .offen ∧
    eintrittFristgerecht ⟨2025, 6, 24⟩ ⟨2025, 12, 30⟩ = .nein ∧
    eintrittFristgerecht ⟨2025, 10, 3⟩ ⟨2026, 4, 3⟩ = .ja ∧
    eintrittFristgerecht ⟨2025, 10, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧
    eintrittFristgerecht ⟨2025, 10, 3⟩ ⟨2026, 4, 8⟩ = .nein := by
  decide +kernel

/-- Beispiel (Abs 3 Satz 3 und 4): binnen drei Monaten rückwirkend ab Beginn der Erwerbstätigkeit, nach drei Monaten ab dem
    nächsten Monatsersten, nie vor dem 1. Jänner 2009 (Verständigung am 15. 3. 2024: das rechnerische Ende der drei Monate ist Samstag, 15. 6., die Frist läuft bis Montag, 17. 6.); bei rückwirkender Pensionsversicherung ohne laufende
    Pflichtversicherung keine Einbeziehung. Endet die Drei-Monats-Frist am Karfreitag (Verständigung am 3. 1. 2026), ist eine Mitteilung am 6. 4. offen (Art 5 EuFrÜb:
    Karfreitag offen), der Beginn dann der 10. 5. 2025 oder der 1. 5. 2026. -/
theorem einbeziehungsbeginn_beispiele :
    einbeziehungsbeginn ⟨2024, 3, 15⟩ ⟨2024, 6, 14⟩ ⟨2023, 5, 10⟩ none true = some (⟨2023, 5, 10⟩, ⟨2023, 5, 10⟩) ∧
    einbeziehungsbeginn ⟨2024, 3, 15⟩ ⟨2024, 6, 17⟩ ⟨2023, 5, 10⟩ none true = some (⟨2023, 5, 10⟩, ⟨2023, 5, 10⟩) ∧
    einbeziehungsbeginn ⟨2024, 3, 15⟩ ⟨2024, 6, 18⟩ ⟨2023, 5, 10⟩ none true = some (⟨2024, 7, 1⟩, ⟨2024, 7, 1⟩) ∧
    einbeziehungsbeginn ⟨2008, 3, 15⟩ ⟨2008, 4, 1⟩ ⟨2007, 5, 10⟩ none true = some (⟨2009, 1, 1⟩, ⟨2009, 1, 1⟩) ∧
    einbeziehungsbeginn ⟨2026, 1, 3⟩ ⟨2026, 4, 3⟩ ⟨2025, 5, 10⟩ none true = some (⟨2025, 5, 10⟩, ⟨2025, 5, 10⟩) ∧
    einbeziehungsbeginn ⟨2026, 1, 3⟩ ⟨2026, 4, 6⟩ ⟨2025, 5, 10⟩ none true = some (⟨2025, 5, 10⟩, ⟨2026, 5, 1⟩) ∧
    einbeziehungsbeginn ⟨2026, 1, 3⟩ ⟨2026, 4, 8⟩ ⟨2025, 5, 10⟩ none true = some (⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩) ∧
    einbeziehungsbeginn ⟨2024, 3, 15⟩ ⟨2024, 4, 1⟩ ⟨2023, 5, 10⟩ (some ⟨2024, 9, 12⟩) true = some (⟨2024, 10, 1⟩, ⟨2024, 10, 1⟩) ∧
    einbeziehungsbeginn ⟨2026, 1, 3⟩ ⟨2026, 4, 6⟩ ⟨2025, 5, 10⟩ (some ⟨2025, 9, 12⟩) true = some (⟨2025, 10, 1⟩, ⟨2026, 5, 1⟩) ∧
    einbeziehungsbeginn ⟨2024, 3, 15⟩ ⟨2024, 4, 1⟩ ⟨2023, 5, 10⟩ (some ⟨2024, 9, 12⟩) false = none := by
  decide +kernel

/-- Beispiel (Abs 5 und 6): acht Jahre nach der Einbeziehung am 10. 3. 2020 beginnt das Antragsfenster am 10. 3. 2028 und
    endet sechs Monate später (10. 9. 2028, ein Sonntag, daher erst Montag, 11. 9.), verlängert um Zeiträume ohne Voraussetzungen. Vor Ablauf des Bindungszeitraums
    ist kein Antrag möglich; null Vielfache gibt es nicht. Endet das Fenster am 24. Dezember 2029 (Montag), ist ein Antrag bis dahin `ja`, bis Donnerstag, 27. Dezember, `offen` (nur § 33 Abs 2 AVG rückt), danach `nein`. -/
theorem antragsfenster_beispiele :
    antragFristgerecht ⟨2020, 3, 10⟩ 1 0 ⟨2028, 3, 10⟩ = .ja ∧
    antragFristgerecht ⟨2020, 3, 10⟩ 1 0 ⟨2028, 3, 9⟩ = .nein ∧
    antragFristgerecht ⟨2020, 3, 10⟩ 1 0 ⟨2028, 9, 11⟩ = .ja ∧
    antragFristgerecht ⟨2020, 3, 10⟩ 1 0 ⟨2028, 9, 12⟩ = .nein ∧
    antragFristgerecht ⟨2020, 3, 10⟩ 1 5 ⟨2028, 9, 15⟩ = .ja ∧
    antragFristgerecht ⟨2020, 3, 10⟩ 2 0 ⟨2036, 3, 10⟩ = .ja ∧
    antragFristgerecht ⟨2020, 3, 10⟩ 0 0 ⟨2020, 3, 10⟩ = .nein ∧
    antragFristgerecht ⟨2021, 6, 24⟩ 1 0 ⟨2029, 12, 24⟩ = .ja ∧
    antragFristgerecht ⟨2021, 6, 24⟩ 1 0 ⟨2029, 12, 27⟩ = .offen ∧
    antragFristgerecht ⟨2021, 6, 24⟩ 1 0 ⟨2029, 12, 28⟩ = .nein := by
  decide +kernel

/-- Beispiel: Der Austritt endet mit dem Ende des folgenden Kalendermonats (auch über den Jahreswechsel und im
    Schaltjahr). -/
theorem austritt_beispiele :
    austrittEnde ⟨2025, 1, 15⟩ = ⟨2025, 2, 28⟩ ∧ austrittEnde ⟨2024, 1, 15⟩ = ⟨2024, 2, 29⟩ ∧
    austrittEnde ⟨2025, 12, 31⟩ = ⟨2026, 1, 31⟩ := by
  decide

/-- Beispiel: Neuerliche Einbeziehung frühestens mit dem Monatsersten nach dem Antrag, später bei späteren Voraussetzungen;
    Entsandte ab Antrag, frühestens ab Tätigkeitsbeginn. -/
theorem sonstige_beginne_beispiele :
    neuerlicheEinbeziehung ⟨2028, 1, 1⟩ ⟨2028, 3, 10⟩ = ⟨2028, 4, 1⟩ ∧
    neuerlicheEinbeziehung ⟨2028, 6, 1⟩ ⟨2028, 3, 10⟩ = ⟨2028, 6, 1⟩ ∧
    entsandtenBeginn ⟨2025, 2, 1⟩ ⟨2025, 3, 1⟩ = ⟨2025, 3, 1⟩ ∧
    entsandtenBeginn ⟨2025, 4, 1⟩ ⟨2025, 3, 1⟩ = ⟨2025, 4, 1⟩ := by
  decide

/-- Beispiel: Einbezogen sind nur Selbständige, die Abs 1 erfüllen und fristgerecht eintreten; ein Austritt beendet die
    Einbeziehung am letzten Tag. -/
theorem einbezogen_beispiele :
    einbezogen ⟨2026, 6, 1⟩ true false false false .ja = .ja ∧ einbezogen ⟨2026, 6, 1⟩ false true false false .ja = .ja ∧
    einbezogen ⟨2026, 6, 1⟩ false false false false .ja = .nein ∧ einbezogen ⟨2026, 6, 1⟩ true false true false .ja = .nein ∧
    einbezogen ⟨2026, 6, 1⟩ true false false true .ja = .ja ∧
    einbezogen ⟨2026, 12, 31⟩ true false true false .ja = .nein ∧ einbezogen ⟨2027, 1, 1⟩ true false true false .ja = .ja ∧
    einbezogen ⟨2026, 12, 31⟩ true false false true .ja = .ja ∧ einbezogen ⟨2027, 1, 1⟩ true false false true .ja = .nein ∧
    einbezogen ⟨2027, 1, 1⟩ true false false false .nein = .nein ∧ einbezogen ⟨2027, 1, 1⟩ true false false false .offen = .offen ∧
    einbezogen ⟨2027, 1, 1⟩ false false false false .offen = .nein ∧
    einbezogenAm ⟨2020, 1, 1⟩ (some ⟨2025, 2, 28⟩) true ⟨2025, 2, 28⟩ = true ∧
    einbezogenAm ⟨2020, 1, 1⟩ (some ⟨2025, 2, 28⟩) true ⟨2025, 3, 1⟩ = false ∧
    einbezogenAm ⟨2020, 1, 1⟩ none false ⟨2025, 3, 1⟩ = false := by
  decide

/-- Beispiel: Wer meldet? Der Dienstgeber, außer bei Exterritorialität oder inländischer Betriebsstättenlosigkeit ohne
    Meldepflicht des Dienstgebers. -/
theorem melder_beispiele :
    melder false false false = .dienstgeber ∧ melder true false false = .beschaeftigter ∧
    melder false true true = .beschaeftigter ∧ melder false true false = .dienstgeber ∧
    melder false false true = .dienstgeber := by
  decide

/-- Beispiel: § 1a gilt nur für die Dauer der Pflichtversicherung nach den Sonderbestimmungen. -/
theorem pflicht_nach_1a_beispiele :
    pflichtNach1a true true = true ∧ pflichtNach1a true false = false ∧ pflichtNach1a false true = false := by
  decide

/-- Befund (Gleichwertigkeit): `spaeter` ist symmetrisch; die Reihenfolge der Argumente (und die Behandlung des gleichen Tages)
    ändert nichts. -/
theorem spaeter_comm (a b : Datum) : spaeter a b = spaeter b a := by
  unfold spaeter Datum.lt
  cases a with | mk ja ma ta => cases b with | mk jb mb tb =>
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  split <;> split <;> first | rfl | (simp_all; omega) | (exfalso; omega) | skip
  all_goals (simp_all; first | omega | (congr <;> omega))

/-- Beispiel: Die Ausnahme-Fälle lit f und lit g wirken je allein; eine feststehende Ausnahme kippt die Versicherung nach Abs 1,
    nicht aber die nach § 1a. -/
theorem ausnahmen_einzeln :
    ausnahme { musterDienstnehmer with freiwilligenjahr := true } = .ja ∧
    ausnahme { musterDienstnehmer with integrationsjahr := true } = .ja ∧
    versichert { musterDienstnehmer with oeffentlichRechtlich := true } = .nein ∧
    versichertGesamt { musterDienstnehmer with oeffentlichRechtlich := true, pflichtversichertNach1a := true } = .ja ∧
    versichert { musterDienstnehmer with kreis := none, pflichtversichertNach1a := true } = .nein ∧
    versichertGesamt { musterDienstnehmer with kreis := none, pflichtversichertNach1a := true } = .ja := by
  decide

/-- Beispiel: Monatserster und Monatsletzter über den Jahreswechsel; ein Austritt am letzten Tag des Einbeziehungszeitraums
    zählt noch, am Tag des Beginns auch; ohne Austritt gilt die Einbeziehung (bei Voraussetzungen) unbefristet. -/
theorem monatsgrenzen_und_einbeziehung :
    naechsterMonatserster ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ ∧ naechsterMonatserster ⟨2025, 1, 31⟩ = ⟨2025, 2, 1⟩ ∧
    einbezogenAm ⟨2020, 1, 1⟩ none true ⟨2020, 1, 1⟩ = true ∧ einbezogenAm ⟨2020, 1, 1⟩ none true ⟨2019, 12, 31⟩ = false ∧
    einbezogenAm ⟨2020, 1, 1⟩ none true ⟨2035, 6, 1⟩ = true := by
  decide

end AustrianLawLean.AlVG.Versicherungspflicht
