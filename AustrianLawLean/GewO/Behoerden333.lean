import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Holzbau149

/-!
# Gewerbeordnung: Behörden und Verfahren (§§ 333 bis 336a GewO 1994)

Erste Instanz ist, wenn nichts anderes bestimmt ist, die Bezirksverwaltungsbehörde. Schriften und Zeugnisse nach der Gewerbeordnung sind von Stempelgebühren und Bundesverwaltungsabgaben befreit;
Beilagen zu Eingaben um solche Schriften dürfen auf Englisch sein. Liegt eine Betriebsanlage in mehreren Bezirken, entscheidet der größte Teil der Grundfläche. Die Polizei wirkt nur bei bestimmten Übertretungen mit, und die
Gewerbebehörde überwacht für Versicherungsvermittler bestimmte Rechtsakte der EU.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 333 (`NOR40215010`) seit 1. Jänner 2020, § 333a (`NOR40194333`) seit 18. Juli 2017,
§ 333b (`NOR40281322`) seit 30. Oktober 2026, § 334 (`NOR40032669`) seit 1. August 2002, § 335 (`NOR40150268`) seit 1. Jänner 2014, § 335a (`NOR40272179`) seit 1. November 2025, § 336
(`NOR40194292`) seit 1. Mai 2018, § 336a (`NOR40138983`) seit 1. September 2012. Vor dem Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 333 GewO** (`NOR40215010`):
  * § 333 Abs 1: „Soweit nicht ausdrücklich anderes bestimmt ist, ist Behörde im Sinne dieses Bundesgesetzes, und zwar Behörde erster Instanz, die Bezirksverwaltungsbehörde.“
  * § 333 Abs 2 Satz 1: „Gewerbetreibende können die Meldung, die sie als Pflichtversicherte zu Beginn der Pflichtversicherung bei der Sozialversicherungsanstalt der Selbständigen abzugeben und die Anzeige, die sie als Abgabepflichtige bei Aufnahme ihrer Geschäftstätigkeit an das zuständige Finanzamt zu erstatten haben, auch bei der Gewerbebehörde auf automationsunterstütztem Wege einbringen.“
  * § 333 Abs 2 Satz 2: „Die Gewerbebehörde hat die Meldung des Pflichtversicherten unverzüglich an die Sozialversicherungsanstalt der Selbständigen und die Anzeige des Abgabepflichtigen an das zuständige Finanzamt zu übermitteln.“
* **§ 333a GewO** (`NOR40194333`):
  * § 333a: „Schriften und Zeugnisse, die auf Grundlage dieses Bundesgesetzes erstellt und ausgestellt werden, sowie Eingaben, die auf das Erstellen und das Ausstellen von Schriften auf Grundlage dieses Bundesgesetzes gerichtet sind, sind von den Stempelgebühren und Verwaltungsabgaben des Bundes befreit.“
* **§ 333b GewO** (`NOR40281322`):
  * § 333b Abs 1 Satz 1: „Beilagen zu Eingaben, die auf das Erstellen und das Ausstellen von Schriften auf Grundlage dieses Bundesgesetzes gerichtet sind, können auch in englischer Sprache ausgeführt sein und sind in dieser Ausführung von der Behörde dem Verfahren zu Grunde zu legen.“
  * § 333b Abs 1 Satz 2: „Die Behörde kann bei begründeten Bedenken eine Übersetzung verlangen.“
  * § 333b Abs 1 Satz 3: „Text- und Wortbedeutungen in Beilagen, die in englischer Sprache ausgeführt sind, sind in der Variante der englischen Sprache zu verstehen, die von der die Beilage ausstellenden Person verwendet wird.“
  * § 333b Abs 1 Satz 4: „Ist die verwendete Variante der englischen Sprache nicht aus der Beilage unmittelbar erkennbar, so ist beim Verständnis der Text- und Wortbedeutungen die Variante des britischen Englisch zu verwenden.“
  * § 333b Abs 2: „Über den Abs. 1 hinausgehende weitere Rechte hinsichtlich der für Beilagen zu Eingaben oder für Urkundenvorlagen verwendeten Sprachen, die entweder auf Grundlage dieses Bundesgesetzes oder auf Grundlage des Volksgruppengesetzes – VoGrG, BGBl. Nr. 396/1976, in der jeweils geltenden Fassung, eingeräumt werden, bleiben unberührt.“
* **§ 334 GewO** (`NOR40032669`):
  * § 334 Satz 1: „Ist in einer Sache der Bundesminister für Wirtschaft und Arbeit in erster Instanz zuständig, so kann er mit der Durchführung des Verfahrens ganz oder teilweise die nachgeordnete Behörde betrauen und diese auch ermächtigen, in seinem Namen zu entscheiden.“
  * § 334 Satz 2: „Gesetzliche Mitwirkungs- und Anhörungsrechte werden hiedurch nicht berührt.“
* **§ 335 GewO** (`NOR40150268`):
  * § 335 Satz 1: „Ist in Verfahren betreffend Betriebsanlagen in erster Instanz die örtliche Zuständigkeit mehrerer Bezirksverwaltungsbehörden gegeben (§ 333), ist diejenige Bezirksverwaltungsbehörde örtlich zuständig, in deren Bereich sich der größte Teil der Grundfläche der Betriebsanlage befindet.“
  * § 335 Satz 2: „Die übrigen betroffenen Bezirksverwaltungsbehörden sind zu hören.“
* **§ 335a GewO** (`NOR40272179`):
  * § 335a Abs 1 Satz 1: „Die Behörde hat die Einhaltung“
  * § 335a Abs 1 Z 1: „der Verordnung (EU) Nr. 1286/2014 über Basisinformationsblätter für verpackte Anlageprodukte für Kleinanleger und Versicherungsanlageprodukte (PRIIP), ABl. Nr. L 352 vom 09.12.2014 S. 1, in der Fassung der Berichtigung ABl. Nr. L 358 vom 13.12.2014 S. 50, und der Verordnung (EU) 2016/2340 zur Änderung der Verordnung (EU) Nr. 1286/2014 über Basisinformationsblätter für verpackte Anlageprodukte für Kleinanleger und Versicherungsanlageprodukte im Hinblick auf den Geltungsbeginn, ABl. Nr. L 354 vom 23.12.2016 S. 35, sowie“
  * § 335a Abs 1 Z 2 Satz 1: „der auf deren Grundlage erlassenen delegierten Rechtsakte der Europäischen Kommission“
  * § 335a Abs 1 Z 2 lit a: „Delegierte Verordnung (EU) 2017/653 zur Ergänzung der Verordnung (EU) Nr. 1286/2014 über Basisinformationsblätter für verpackte Anlageprodukte für Kleinanleger und Versicherungsanlageprodukte (PRIIP) durch technische Regulierungsstandards in Bezug auf die Darstellung, den Inhalt, die Überprüfung und die Überarbeitung dieser Basisinformationsblätter sowie die Bedingungen für die Erfüllung der Verpflichtung zu ihrer Bereitstellung, ABl. Nr. L 100 vom 12.04.2017 S. 1, zuletzt berichtigt durch ABl. Nr. L 186 vom 19.07.2017 S. 17, sowie“
  * § 335a Abs 1 Z 2 lit b: „Delegierte Verordnung (EU) 2016/1904 zur Ergänzung der Verordnung (EU) Nr. 1286/2014 im Hinblick auf die Produktintervention, ABl. Nr. L 295 vom 29.10.2016 S. 11,“
  * § 335a Abs 1 Schlussteil: „durch Versicherungsvermittler (§ 94 Z 75 und 76), gemäß § 338 zu überwachen.“
  * § 335a Abs 2 Satz 1: „Die Behörde hat die Einhaltung der delegierten Verordnungen gemäß Art. 38 der Richtlinie (EU) 2016/97“
  * § 335a Abs 2 Z 1: „Durchführungsverordnung (EU) 2017/1469 zur Festlegung eines Standardformats für das Informationsblatt zu Versicherungsprodukten, ABl. Nr. L 209 vom 12.08.2017 S. 19,“
  * § 335a Abs 2 Z 2: „Delegierte Verordnung (EU) 2017/2358 zur Ergänzung der Richtlinie (EU) 2016/97 in Bezug auf die Aufsichts- und Lenkungsanforderungen für Versicherungsunternehmen und Versicherungsvertreiber, ABl. Nr. L 341 vom 20.12.2017 S. 1, sowie“
  * § 335a Abs 2 Z 3: „Delegierte Verordnung (EU) 2017/2359 zur Ergänzung der Richtlinie (EU) 2016/97 in Bezug auf die für den Vertrieb von Versicherungsanlageprodukten geltenden Informationspflichten und Wohlverhaltensregeln, ABl. Nr. L 341 vom 20.12.2017 S. 8,“
  * § 335a Abs 2 Schlussteil: „durch Versicherungsvermittler (§ 94 Z 75 und 76) gemäß § 338 zu überwachen.“
  * § 335a Abs 3 Satz 1: „Die Behörde hat die Einhaltung“
  * § 335a Abs 3 Z 1: „der Art. 1 bis 9 und 12, 13 und 15 der Verordnung (EU) 2019/2088 über nachhaltigkeitsbezogene Offenlegungspflichten im Finanzdienstleistungssektor, ABl. Nr. L 317 vom 9.12.2019 S. 1, soweit nicht eine Ausnahme nach Art. 17 dieser Verordnung besteht,“
  * § 335a Abs 3 Z 2: „der Delegierten Verordnung (EU) 2022/1288 zur Ergänzung der Verordnung (EU) 2019/2088 im Hinblick auf technische Regulierungsstandards zur Festlegung der Einzelheiten des Inhalts und der Darstellung von Informationen in Zusammenhang mit dem Grundsatz der Vermeidung erheblicher Beeinträchtigungen, des Inhalts, der Methoden und der Darstellung von Informationen in Zusammenhang mit Nachhaltigkeitsindikatoren und nachteiligen Nachhaltigkeitsauswirkungen sowie des Inhalts und der Darstellung von Informationen in Zusammenhang mit der Bewerbung ökologischer oder sozialer Merkmale und nachhaltiger Investitionsziele in vorvertraglichen Dokumenten, auf Internetseiten und in regelmäßigen Berichten, ABl. Nr. L 196 vom 25.7.2022 S. 1,“
  * § 335a Abs 3 Z 3: „der Art. 5, 6 und 7 der Verordnung (EU) 2020/852 über die Einrichtung eines Rahmens zur Erleichterung nachhaltiger Investitionen und zur Änderung der Verordnung (EU) 2019/2088, ABl. Nr. L 198 vom 22.6.2020 S. 13,“
  * § 335a Abs 3 Z 4: „der Delegierten Verordnung (EU) 2021/1257 zur Änderung der Delegierten Verordnungen (EU) 2017/2358 und (EU) 2017/2359 im Hinblick auf die Einbeziehung von Nachhaltigkeitsfaktoren, -risiken und -präferenzen in die Aufsichts- und Lenkungsanforderungen an Versicherungsunternehmen und Versicherungsvertreiber sowie in die für den Vertrieb von Versicherungsanlageprodukten geltenden Informationspflichten und Wohlverhaltensregeln, ABl. Nr. L 277 vom 2.8.2021 S. 18,“
  * § 335a Abs 3 Z 5: „der Delegierten Verordnung (EU) 2021/2139 zur Ergänzung der Verordnung (EU) 2020/852 durch Festlegung der technischen Bewertungskriterien, anhand deren bestimmt wird, unter welchen Bedingungen davon auszugehen ist, dass eine Wirtschaftstätigkeit einen wesentlichen Beitrag zum Klimaschutz oder zur Anpassung an den Klimawandel leistet, und anhand deren bestimmt wird, ob diese Wirtschaftstätigkeit erhebliche Beeinträchtigungen eines der übrigen Umweltziele vermeidet, ABl. Nr. L 442 vom 9.12.2021 S. 1,“
  * § 335a Abs 3 Z 6: „der Delegierten Verordnung (EU) 2021/2178 zur Ergänzung der Verordnung (EU) 2020/852 durch Festlegung des Inhalts und der Darstellung der Informationen, die von Unternehmen, die unter Artikel 19a oder Artikel 29a der Richtlinie 2013/34/EU fallen, in Bezug auf ökologisch nachhaltige Wirtschaftstätigkeiten offenzulegen sind, und durch Festlegung der Methode, anhand deren die Einhaltung dieser Offenlegungspflicht zu gewährleisten ist, ABl. Nr. L 443 vom 10.12.2021 S. 9,“
  * § 335a Abs 3 Z 7: „der Delegierten Verordnung (EU) 2023/2485 zur Änderung der delegierten Verordnung (EU) 2021/2139 durch Festlegung zusätzlicher technischer Bewertungskriterien, anhand deren bestimmt wird, unter welchen Bedingungen davon auszugehen ist, dass bestimmte Wirtschaftstätigkeiten einen wesentlichen Beitrag zum Klimaschutz oder zur Anpassung an den Klimawandel leisten, und anhand deren bestimmt wird, ob diese Tätigkeiten erhebliche Beeinträchtigungen eines der übrigen Umweltziele vermeiden, ABl. L Nr. 2023/2485, 21.11.2023,“
  * § 335a Abs 3 Z 8: „der Delegierten Verordnung (EU) 2023/2486 zur Ergänzung der Verordnung (EU) 2020/852 durch Festlegung der technischen Bewertungskriterien, anhand deren bestimmt wird, unter welchen Bedingungen davon auszugehen ist, dass eine Wirtschaftstätigkeit einen wesentlichen Beitrag zur nachhaltigen Nutzung und zum Schutz von Wasser- und Meeresressourcen, zum Übergang zu einer Kreislaufwirtschaft, zur Vermeidung und Verminderung der Umweltverschmutzung oder zum Schutz und zur Wiederherstellung der Biodiversität und der Ökosysteme leistet, und anhand deren bestimmt wird, ob diese Wirtschaftstätigkeit erhebliche Beeinträchtigungen eines der übrigen Umweltziele vermeidet, und zur Änderung der Delegierten Verordnung (EU) 2021/2178 in Bezug auf besondere Offenlegungspflichten für diese Wirtschaftstätigkeiten, ABl. L Nr. 2023/2485, 21.11.2023, sowie“
  * § 335a Abs 3 Z 9: „auf diesen Grundlagen in Verordnungsform erlassener weiterer delegierter Rechtsakte oder Durchführungsrechtsakte der Europäischen Kommission durch Versicherungsvermittler (§ 94 Z 75 und 76)“
  * § 335a Abs 3 Schlussteil: „gemäß § 338 zu überwachen sowie im Sinne von Art. 14 der Verordnung (EU) 2019/2088 sowie im Sinne von Art. 21 Abs. 2 der Verordnung (EU) 2020/852 zusammenzuarbeiten.“
  * § 335a Abs 4 Satz 1: „Die Behörde hat die Einhaltung“
  * § 335a Abs 4 Z 1: „der Art. 3, 5, 10, 11, 14, 18, 22, 23, 24, 25, 26, 29, 33, 34, 50, und 71 der Verordnung (EU) 2019/1238 über ein Paneuropäisches Privates Pensionsprodukt (PEPP), ABl. Nr. L 198 vom 25.7.2019 S. 1 durch Versicherungsvermittler (§ 94 Z 75 und 76) unter Beachtung von Art. 12, 13, 16, 50 Abs. 6 und Abs. 7, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70 und 71 der genannten Verordnung,“
  * § 335a Abs 4 Z 2: „der Delegierten Verordnung (EU) 2021/473 zur Ergänzung der Verordnung (EU) 2019/1238 durch technische Regulierungsstandards zur Präzisierung der Anforderungen an die Informationsblätter, die für die Kostenobergrenze zu berücksichtigenden Kosten und Gebühren und die Risikominderungstechniken für das Paneuropäische Private Pensionsprodukt (PEPP), ABl. Nr. L 99 vom 22.3.2021 S. 1,“
  * § 335a Abs 4 Z 3: „der Delegierten Verordnung (EU) 2021/895 zur Ergänzung der Verordnung (EU) 2019/1238 im Hinblick auf Produktintervention, ABl. Nr. 197 vom 4.6.2021, S. 5,“
  * § 335a Abs 4 Z 4: „der Delegierten Verordnung (EU) 2021/896 zur Ergänzung der Verordnung (EU) 2019/1238 über ein Paneuropäisches Privates Pensionsprodukt (PEPP) durch zusätzliche Angaben zur Sicherstellung konvergenter aufsichtlicher Meldungen, ABl. Nr. 197 vom 4.6.2021, S. 5,“
  * § 335a Abs 4 Z 5: „der Durchführungsverordnung (EU) 2021/897 zur Festlegung technischer Durchführungsstandards für die Anwendung der Verordnung (EU) 2019/1238 im Hinblick auf das Format aufsichtlicher Meldungen an die zuständigen Behörden sowie die Zusammenarbeit und den Informationsaustausch zwischen den zuständigen Behörden und zwischen den zuständigen Behörden und der Europäischen Aufsichtsbehörde für das Versicherungswesen und die betriebliche Altersversorgung, ABl. Nr. 197 vom 4.6.2021, S 7, sowie“
  * § 335a Abs 4 Z 6: „etwaiger sonstiger auf dieser Grundlage in Verordnungsform erlassener delegierter Rechtsakte oder Durchführungsrechtsakte der Europäischen Kommission“
  * § 335a Abs 4 Schlussteil: „gemäß § 338 zu überwachen und mit den anderen zuständigen Behörden zusammenzuarbeiten.“
* **§ 336 GewO** (`NOR40194292`):
  * § 336 Abs 1: „Die Organe des öffentlichen Sicherheitsdienstes haben durch Maßnahmen zur Vorbeugung gegen drohende Verwaltungsübertretungen und Maßnahmen, die für die Einleitung von Verwaltungsstrafverfahren erforderlich sind, an der Vollziehung der §§ 366 Abs. 1 Z 1, 2, 3, 3a, 10, 367 Z 8, 35, 50 und 51, 366b und 367a sowie bei Verstößen gegen die Bestimmungen über Sperrstunden (§ 113) mitzuwirken.“
  * § 336 Abs 2: „Die Organe des öffentlichen Sicherheitsdienstes haben im selben Umfang an der Vollziehung des § 367 Z 25 mitzuwirken, sofern es sich um im Hinblick auf musikalische Darbietungen vorgeschriebene Auflagen oder Aufträge handelt, die die Betriebsanlage eines Gastgewerbebetriebes betreffen.“
  * § 336 Abs 3: „Die Organe des öffentlichen Sicherheitsdienstes haben im selben Umfang an der Vollziehung des § 368 mitzuwirken, sofern es sich um die in § 76a Abs. 1 oder Abs. 2 geregelten Zeiten oder Voraussetzungen handelt.“
  * § 336 Abs 4: „Soweit der Behörde für die im Abs. 1 angeführten Aufgaben andere geeignete Organe zur Verfügung stehen, hat sie sich dieser anstelle der Organe des öffentlichen Sicherheitsdienstes zu bedienen.“
* **§ 336a GewO** (`NOR40138983`):
  * § 336a Abs 1 Satz 1: „Die Bezirksverwaltungsbehörden, in Gebieten von Gemeinden, für die Landespolizeidirektionen zugleich Sicherheitsbehörde erster Instanz sind, diese, haben als Sicherheitsbehörden bei den im § 95 angeführten Gewerben bei der in dieser Bestimmung vorgeschriebenen Überprüfung der Zuverlässigkeit mitzuwirken.“
  * § 336a Abs 1 Satz 2: „In Fällen, in denen dieses Bundesgesetz eine Mitwirkung des Bundesministers für Inneres oder der Landespolizeidirektion im Verfahren zur Erlangung einer Gewerbeberechtigung vorsieht (§§ 107 Abs. 5, 132 Abs. 1, 141 Abs. 1 und 148), obliegt diesen Behörden auch die Mitwirkung an der Feststellung der erforderlichen Zuverlässigkeit.“
  * § 336a Abs 2: „Die Behörden gemäß Abs. 1, die auf Grund dieses Bundesgesetzes die Zuverlässigkeit einer Person sicherheitspolizeilich zu überprüfen haben, sind ermächtigt, die personenbezogenen Daten, die sie bei der Vollziehung von Bundes- oder Landesgesetzen über diese Person ermittelt haben, zu verarbeiten und Daten, die Bedenken an der Zuverlässigkeit des Betroffenen begründen, in den Fällen des Abs. 1 der Gewerbebehörde mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026: VwGH zu § 333 vier Rechtssätze (keiner zum Inhalt dieses Moduls ausgewertet), zu § 333a keiner. Zu §§ 333b bis 336a nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 335a Abs 3 Z 8 nennt die „Delegierten Verordnung (EU) 2023/2486“ und am Ende „ABl. L Nr. 2023/2485, 21.11.2023“; das ist die Nummer der Z 7. `ueberwacht` kennt den Rechtsakt nach seiner Nummer; die
  Fundstelle ist nicht geprüft.
* § 335 Satz 1 sagt nicht, was bei gleich großen Teilen der Grundfläche gilt; `zustaendigBetriebsanlage` gibt dann offen.
* § 336 Abs 4 gilt nur für die Aufgaben des Abs 1; für die Aufgaben der Abs 2 und 3 ist die Nachrangigkeit offen.

## Befunde

* **Ohne andere Bestimmung ist die Bezirksverwaltungsbehörde erste Instanz (`bvb_im_zweifel`).**
* **Beilagen sind von den Gebühren nicht nach § 333a befreit (`beilagen_nicht_genannt`).**
* **Die Polizei wirkt bei Verstößen gegen Sperrstunden mit, bei den meisten anderen Übertretungen nicht (`polizei_nur_genannte`).**
* **Die Sicherheitsbehörde darf Bedenken gegen die Zuverlässigkeit der Gewerbebehörde nur in den Fällen des Abs 1 mitteilen (`mitteilung_nur_in_faellen_des_abs1`).**

## Annahmen

* Die Flächenanteile werden als Zahlen übergeben, ‚vorgeschrieben im Hinblick auf musikalische Darbietungen‘ und die begründeten Bedenken als Wahrheitswerte.
* Für Art 1 bis 9 der Verordnung (EU) 2019/2088 usw. ist Art 17 dieser Verordnung eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p333b/abs2: Weitergehende Sprachrechte bleiben unberührt; nichts zu rechnen.
* @nicht-modelliert 10007517/p334/t1/satz2: Gesetzliche Mitwirkungs- und Anhörungsrechte bleiben unberührt; nichts zu rechnen.
* Die Pflichten zur Zusammenarbeit mit anderen Behörden (§ 335a Abs 3 und 4 Schlussteil) und die in § 335a Abs 4 Z 1 genannten zu beachtenden Artikel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 333 bis 336a GewO | `bvb_im_zweifel`, `beilagen_nicht_genannt`, `polizei_nur_genannte`, `mitteilung_nur_in_faellen_des_abs1`

namespace AustrianLawLean.GewO.Behoerden333

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Holzbau149 (Befugnis)

/-- Beginn der gelesenen Fassung des § 333. -/
def fassung333 : Datum := ⟨2020, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 333a. -/
def fassung333a : Datum := ⟨2017, 7, 18⟩
/-- Beginn der gelesenen Fassung des § 333b. -/
def fassung333b : Datum := ⟨2026, 10, 30⟩
/-- Beginn der gelesenen Fassung des § 334. -/
def fassung334 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 335. -/
def fassung335 : Datum := ⟨2014, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 335a. -/
def fassung335a : Datum := ⟨2025, 11, 1⟩
/-- Beginn der gelesenen Fassung des § 336. -/
def fassung336 : Datum := ⟨2018, 5, 1⟩
/-- Beginn der gelesenen Fassung des § 336a. -/
def fassung336a : Datum := ⟨2012, 9, 1⟩

/-! ## §§ 333 bis 334: erste Instanz, Gebühren, Sprache -/

/-- Wer in erster Instanz zuständig ist. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde | andere
  deriving DecidableEq, Repr

/-- **§ 333 Abs 1:** Soweit nicht ausdrücklich anderes bestimmt ist, die Bezirksverwaltungsbehörde.
    * @key 10007517/p333/abs1 -/
def ersteInstanz (tag : Datum) (ausdruecklichAnderesBestimmt : Bool) : Option Behoerde :=
  seit fassung333 tag (if ausdruecklichAnderesBestimmt then .andere else .bezirksverwaltungsbehoerde)

/-- Die Meldungen, die Gewerbetreibende auch bei der Gewerbebehörde einbringen können. -/
inductive Meldung where
  /-- Meldung als Pflichtversicherte zu Beginn der Pflichtversicherung. -/
  | pflichtversicherung
  /-- Anzeige als Abgabepflichtige bei Aufnahme der Geschäftstätigkeit. -/
  | abgaben
  | sonstige
  deriving DecidableEq, Repr

/-- Wohin die Gewerbebehörde weiterleitet. -/
inductive Empfaenger where
  | sozialversicherung | finanzamt
  deriving DecidableEq, Repr

/-- **§ 333 Abs 2:** Diese Meldung und Anzeige können auch bei der Gewerbebehörde automationsunterstützt eingebracht werden; sie leitet unverzüglich weiter.
    * @key 10007517/p333/abs2/satz1
    * @key 10007517/p333/abs2/satz2 -/
def weiterleitung (tag : Datum) (m : Meldung) : Option (Aussage Empfaenger) :=
  seit fassung333 tag (match m with | .pflichtversicherung => .gilt .sozialversicherung | .abgaben => .gilt .finanzamt | .sonstige => .nichtGeregelt)

/-- Was eingereicht oder ausgestellt wird. -/
inductive Schriftstueck where
  /-- Schrift oder Zeugnis auf Grundlage der GewO. -/
  | schriftOderZeugnis
  /-- Eingabe, die auf das Erstellen und Ausstellen solcher Schriften gerichtet ist. -/
  | eingabeAufSchrift
  | beilage | sonstiges
  deriving DecidableEq, Repr

/-- **§ 333a:** Befreit von Stempelgebühren und Verwaltungsabgaben des Bundes. Beilagen und sonstiges nennt der Satz nicht.
    * @key 10007517/p333a/t1 -/
def gebuehrenfrei (tag : Datum) (s : Schriftstueck) : Option Befugnis :=
  seit fassung333a tag (match s with | .schriftOderZeugnis | .eingabeAufSchrift => .ja | .beilage => .ausDieserStelleNicht | .sonstiges => .ausDieserStelleNicht)

/-- **§ 333b Abs 1 Satz 1 und 2:** Beilagen zu Eingaben, die auf das Erstellen und Ausstellen von Schriften nach der GewO gerichtet sind, dürfen englisch sein und sind so zu Grunde zu legen; bei
    begründeten Bedenken kann die Behörde eine Übersetzung verlangen. Für andere Beilagen sagt der Absatz nichts.
    * @key 10007517/p333b/abs1/satz1
    * @key 10007517/p333b/abs1/satz2 -/
def uebersetzungVerlangbar (tag : Datum) (beilageZuSchriftEingabe beilageEnglisch begruendeteBedenken : Bool) : Option (Aussage Bool) :=
  seit fassung333b tag (if beilageZuSchriftEingabe && beilageEnglisch then .gilt begruendeteBedenken else .nichtGeregelt)

/-- Variante der englischen Sprache. -/
inductive Englisch where
  | britisch | andere
  deriving DecidableEq, Repr

/-- **§ 333b Abs 1 Satz 3 und 4:** Zu verstehen in der Variante der ausstellenden Person; ist sie nicht unmittelbar erkennbar, britisches Englisch. Nur für Beilagen nach Satz 1.
    * @key 10007517/p333b/abs1/satz3
    * @key 10007517/p333b/abs1/satz4 -/
def zugrundeZuLegendeVariante (tag : Datum) (beilageZuSchriftEingabe : Bool) (erkennbar : Option Englisch) : Option (Aussage Englisch) :=
  seit fassung333b tag (if beilageZuSchriftEingabe then .gilt (erkennbar.getD .britisch) else .nichtGeregelt)

/-- **§ 334 Satz 1:** Ist der Bundesminister in erster Instanz zuständig, kann er die nachgeordnete Behörde betrauen und ermächtigen, in seinem Namen zu entscheiden.
    * @key 10007517/p334/t1/satz1 -/
def betrauungZulaessig (tag : Datum) (ministerErsteInstanz : Bool) : Option Befugnis :=
  seit fassung334 tag (.aus (.ofBool ministerErsteInstanz))

/-! ## § 335: Betriebsanlage in mehreren Bezirken -/

/-- Zuständigkeit nach der Grundfläche. -/
inductive Zustaendig where
  | bezirk (nr : Nat)
  /-- Gleich große größte Teile: nicht geregelt. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 335 Satz 1:** Zuständig ist die Behörde, in deren Bereich sich der größte Teil der Grundfläche befindet. `flaechen`: Nummer des Bezirks und Fläche der Anlage darin.
    * @key 10007517/p335/t1/satz1 -/
def zustaendigBetriebsanlage (tag : Datum) (flaechen : List (Nat × Nat)) : Option Zustaendig :=
  seit fassung335 tag (
    let groesste := flaechen.foldl (fun m p => Nat.max m p.2) 0
    match flaechen.filter (fun p => p.2 == groesste) with
    | [p] => .bezirk p.1
    | _ => .offen)

/-- **§ 335 Satz 2:** Die übrigen betroffenen Behörden sind zu hören.
    * @key 10007517/p335/t1/satz2 -/
def anhoerungErfolgt (tag : Datum) (betroffene gehoerte : List Nat) (zustaendige : Nat) : Option Bool :=
  seit fassung335 tag (betroffene.all (fun b => b == zustaendige || gehoerte.contains b))

/-! ## § 335a: Überwachung von Rechtsakten der EU -/

/-- Die Rechtsakte des § 335a; die Nummer beim ersten steht für die Verordnung selbst. -/
inductive Rechtsakt where
  /-- Abs 1: PRIIP-Verordnung (EU) Nr 1286/2014, die Änderung 2016/2340, Delegierte Verordnungen 2017/653 und 2016/1904. -/
  | priip
  /-- Abs 2: Durchführungsverordnung 2017/1469, Delegierte Verordnungen 2017/2358 und 2017/2359. -/
  | versicherungsvertrieb
  /-- Abs 3 Z 1: Verordnung (EU) 2019/2088, mit Artikel und Ausnahme nach Art 17. -/
  | offenlegung (artikel : Nat) (ausnahmeArt17 : Bool)
  /-- Abs 3 Z 3: Verordnung (EU) 2020/852. -/
  | taxonomie (artikel : Nat)
  /-- Abs 3 Z 2 und 4 bis 9: Delegierte Verordnungen 2022/1288, 2021/1257, 2021/2139, 2021/2178, 2023/2485, 2023/2486 und weitere auf diesen Grundlagen. -/
  | nachhaltigkeitDelegiert
  /-- Abs 4 Z 1: Verordnung (EU) 2019/1238. -/
  | pepp (artikel : Nat)
  /-- Abs 4 Z 2 bis 6: Delegierte und Durchführungsverordnungen zu 2019/1238. -/
  | peppDelegiert
  | nichtGenannt
  deriving DecidableEq, Repr

/-- **§ 335a:** Die Gewerbebehörde überwacht den Rechtsakt bei Versicherungsvermittlern (§ 94 Z 75 und 76). Nicht genannte Rechtsakte und andere Gewerbe folgen nicht aus diesem Paragraphen.
    * @key 10007517/p335a/abs1/satz1
    * @key 10007517/p335a/abs1/z1
    * @key 10007517/p335a/abs1/z2/satz1
    * @key 10007517/p335a/abs1/z2/lita
    * @key 10007517/p335a/abs1/z2/litb
    * @key 10007517/p335a/abs1/s1
    * @key 10007517/p335a/abs2/satz1
    * @key 10007517/p335a/abs2/z1
    * @key 10007517/p335a/abs2/z2
    * @key 10007517/p335a/abs2/z3
    * @key 10007517/p335a/abs2/s1
    * @key 10007517/p335a/abs3/satz1
    * @key 10007517/p335a/abs3/z1
    * @key 10007517/p335a/abs3/z2
    * @key 10007517/p335a/abs3/z3
    * @key 10007517/p335a/abs3/z4
    * @key 10007517/p335a/abs3/z5
    * @key 10007517/p335a/abs3/z6
    * @key 10007517/p335a/abs3/z7
    * @key 10007517/p335a/abs3/z8
    * @key 10007517/p335a/abs3/z9
    * @key 10007517/p335a/abs3/s1
    * @key 10007517/p335a/abs4/satz1
    * @key 10007517/p335a/abs4/z1
    * @key 10007517/p335a/abs4/z2
    * @key 10007517/p335a/abs4/z3
    * @key 10007517/p335a/abs4/z4
    * @key 10007517/p335a/abs4/z5
    * @key 10007517/p335a/abs4/z6
    * @key 10007517/p335a/abs4/s1 -/
def ueberwacht (tag : Datum) (versicherungsvermittler : Bool) (r : Rechtsakt) : Option Befugnis :=
  seit fassung335a tag (.aus (.ofBool (versicherungsvermittler && (match r with
    | .priip | .versicherungsvertrieb | .nachhaltigkeitDelegiert | .peppDelegiert => true
    | .offenlegung a ausnahme => (decide (1 ≤ a ∧ a ≤ 9) || a == 12 || a == 13 || a == 15) && !ausnahme
    | .taxonomie a => a == 5 || a == 6 || a == 7
    | .pepp a => [3, 5, 10, 11, 14, 18, 22, 23, 24, 25, 26, 29, 33, 34, 50, 71].contains a
    | .nichtGenannt => false))))

/-! ## §§ 336 und 336a: Mitwirkung -/

/-- Übertretungen und Verstöße, an deren Vollziehung die Polizei mitwirken soll. -/
inductive Verstoss where
  /-- § 366 Abs 1 Z …; `z3a` steht für Z 3a. -/
  | p366abs1 (z : Nat) (z3a : Bool)
  /-- § 367 Z …; bei Z 25 nur Auflagen für musikalische Darbietungen in Gastgewerbe-Betriebsanlagen. -/
  | p367 (z : Nat) (musikAuflageGastgewerbe : Bool)
  | p366b | p367a | sperrstunden
  /-- § 368: nur Zeiten und Voraussetzungen nach § 76a Abs 1 oder 2. -/
  | p368 (betrifftParagraf76aZeiten : Bool)
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 336 Abs 1 bis 3:** Die Organe des öffentlichen Sicherheitsdienstes wirken an der Vollziehung mit.
    * @key 10007517/p336/abs1
    * @key 10007517/p336/abs2
    * @key 10007517/p336/abs3 -/
def polizeiWirktMit (tag : Datum) (v : Verstoss) : Option Befugnis :=
  seit fassung336 tag (.aus (.ofBool (match v with
    | .p366abs1 z a => (z == 1 && !a) || (z == 2 && !a) || z == 3 || (z == 10 && !a)
    | .p367 z musik => z == 8 || z == 35 || z == 50 || z == 51 || (z == 25 && musik)
    | .p366b | .p367a | .sperrstunden => true
    | .p368 zeiten => zeiten
    | .sonstiger => false)))

/-- **§ 336 Abs 4:** Stehen der Behörde für die Aufgaben des Abs 1 andere geeignete Organe zur Verfügung, bedient sie sich ihrer statt der Polizei. Für Abs 2 und 3 sagt er nichts.
    * @key 10007517/p336/abs4 -/
def andereOrganeStattPolizei (tag : Datum) (aufgabeNachAbs1 andereVerfuegbar : Bool) : Option Wertung :=
  seit fassung336 tag (if aufgabeNachAbs1 then .ofBool andereVerfuegbar else .offen)

/-- Wobei mitzuwirken ist. -/
inductive Zuverlaessigkeitssache where
  /-- Ein Gewerbe nach § 95. -/
  | gewerbeNach95
  /-- Verfahren nach §§ 107 Abs 5, 132 Abs 1, 141 Abs 1 oder 148, mit Mitwirkung des Innenministers oder der Landespolizeidirektion. -/
  | verfahrenMitMitwirkung
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer mitwirkt. -/
inductive Mitwirkende where
  | bvbOderLpd | innenministerOderLpd
  deriving DecidableEq, Repr

/-- **§ 336a Abs 1:** Bei den Gewerben nach § 95 wirken die Bezirksverwaltungsbehörden (oder Landespolizeidirektionen) als Sicherheitsbehörden bei der Zuverlässigkeit mit; in den genannten Verfahren
    die dort genannten Behörden.
    * @key 10007517/p336a/abs1/satz1
    * @key 10007517/p336a/abs1/satz2 -/
def mitwirkungZuverlaessigkeit (tag : Datum) (s : Zuverlaessigkeitssache) : Option (Aussage Mitwirkende) :=
  seit fassung336a tag (match s with | .gewerbeNach95 => .gilt .bvbOderLpd | .verfahrenMitMitwirkung => .gilt .innenministerOderLpd | .sonstiges => .nichtGeregelt)

/-- Was die Sicherheitsbehörde mit den Daten tun will. -/
inductive Datenvorgang where
  | verarbeiten
  /-- An die Gewerbebehörde mitteilen. -/
  | mitteilen (begruendetBedenken : Bool) (sache : Zuverlaessigkeitssache)

/-- **§ 336a Abs 2:** Die Behörden nach Abs 1, die die Zuverlässigkeit sicherheitspolizeilich zu überprüfen haben, dürfen die Daten verarbeiten, die sie bei der Vollziehung von Bundes- oder
    Landesgesetzen über die Person ermittelt haben, und Daten, die Bedenken an der Zuverlässigkeit begründen, in den Fällen des Abs 1 der Gewerbebehörde mitteilen. Datenschutzrecht ist nicht
    mitgerechnet.
    * @key 10007517/p336a/abs2 -/
def datenErmaechtigung (tag : Datum) (behoerdeNachAbs1 mussZuverlaessigkeitPruefen beiGesetzesvollziehungErmittelt : Bool) (v : Datenvorgang) : Option Befugnis :=
  seit fassung336a tag (.aus (.ofBool (behoerdeNachAbs1 && mussZuverlaessigkeitPruefen && beiGesetzesvollziehungErmittelt && (match v with
    | .verarbeiten => true
    | .mitteilen bedenken sache => bedenken && sache != .sonstiges))))

/-! ## Sätze -/

/-- Ohne andere Bestimmung die Bezirksverwaltungsbehörde. -/
theorem bvb_im_zweifel : ersteInstanz ⟨2026, 12, 25⟩ false = some .bezirksverwaltungsbehoerde ∧ ersteInstanz ⟨2026, 12, 25⟩ true = some .andere := by
  decide

/-- Eine Beilage ist nach § 333a nicht befreit, eine Eingabe schon. -/
theorem beilagen_nicht_genannt :
    gebuehrenfrei ⟨2026, 12, 25⟩ .beilage = some .ausDieserStelleNicht ∧ gebuehrenfrei ⟨2026, 12, 25⟩ .eingabeAufSchrift = some .ja := by
  decide

/-- Sperrstunden ja, § 367 Z 25 nur bei Musikauflagen, sonstige Verstöße nein. -/
theorem polizei_nur_genannte :
    polizeiWirktMit ⟨2026, 12, 25⟩ .sperrstunden = some .ja ∧ polizeiWirktMit ⟨2026, 12, 25⟩ (.p367 25 false) = some .ausDieserStelleNicht ∧
    polizeiWirktMit ⟨2026, 12, 25⟩ (.p367 25 true) = some .ja ∧ polizeiWirktMit ⟨2026, 12, 25⟩ .sonstiger = some .ausDieserStelleNicht := by
  decide

/-- Mitteilen darf die Behörde nur Daten, die Bedenken begründen, und nur in den Fällen des Abs 1. -/
theorem mitteilung_nur_in_faellen_des_abs1 :
    datenErmaechtigung ⟨2026, 12, 25⟩ true true true (.mitteilen true .gewerbeNach95) = some .ja ∧
    datenErmaechtigung ⟨2026, 12, 25⟩ true true true (.mitteilen true .sonstiges) = some .ausDieserStelleNicht ∧
    datenErmaechtigung ⟨2026, 12, 25⟩ true true true (.mitteilen false .gewerbeNach95) = some .ausDieserStelleNicht := by
  decide

/-- Ohne Versicherungsvermittler folgt aus § 335a für keinen Rechtsakt eine Überwachung. -/
theorem ueberwacht_nur_vermittler (r : Rechtsakt) : ueberwacht ⟨2026, 12, 25⟩ false r = some .ausDieserStelleNicht := by
  rfl

/-! ## Grenzfälle -/

theorem grenze_datenermaechtigung :
    let t : Datum := ⟨2012, 9, 1⟩
    datenErmaechtigung t true true true .verarbeiten = some .ja ∧ datenErmaechtigung t false true true .verarbeiten = some .ausDieserStelleNicht ∧
    datenErmaechtigung t true false true .verarbeiten = some .ausDieserStelleNicht ∧ datenErmaechtigung t true true false .verarbeiten = some .ausDieserStelleNicht ∧
    datenErmaechtigung t true true true (.mitteilen true .verfahrenMitMitwirkung) = some .ja ∧ datenErmaechtigung ⟨2012, 8, 31⟩ true true true .verarbeiten = none := by decide

theorem grenze_behoerde_sprache :
    let t : Datum := ⟨2026, 10, 30⟩
    ersteInstanz ⟨2019, 12, 31⟩ false = none ∧ ersteInstanz ⟨2020, 1, 1⟩ false = some .bezirksverwaltungsbehoerde ∧
    weiterleitung t .pflichtversicherung = some (.gilt .sozialversicherung) ∧ weiterleitung t .abgaben = some (.gilt .finanzamt) ∧
    weiterleitung t .sonstige = some .nichtGeregelt ∧ weiterleitung ⟨2019, 12, 31⟩ .abgaben = none ∧
    gebuehrenfrei t .schriftOderZeugnis = some .ja ∧ gebuehrenfrei t .sonstiges = some .ausDieserStelleNicht ∧ gebuehrenfrei ⟨2017, 7, 17⟩ .beilage = none ∧
    uebersetzungVerlangbar t true true true = some (.gilt true) ∧ uebersetzungVerlangbar t true true false = some (.gilt false) ∧
    uebersetzungVerlangbar t true false true = some .nichtGeregelt ∧ uebersetzungVerlangbar t false true true = some .nichtGeregelt ∧
    uebersetzungVerlangbar ⟨2026, 10, 29⟩ true true true = none ∧
    zugrundeZuLegendeVariante t true none = some (.gilt .britisch) ∧ zugrundeZuLegendeVariante t true (some .andere) = some (.gilt .andere) ∧
    zugrundeZuLegendeVariante t true (some .britisch) = some (.gilt .britisch) ∧ zugrundeZuLegendeVariante t false none = some .nichtGeregelt ∧
    zugrundeZuLegendeVariante ⟨2026, 10, 29⟩ true none = none ∧
    betrauungZulaessig t true = some .ja ∧ betrauungZulaessig t false = some .ausDieserStelleNicht ∧ betrauungZulaessig ⟨2002, 7, 31⟩ true = none := by decide

theorem grenze_groesster_grundflaechenteil :
    let t : Datum := ⟨2014, 1, 1⟩
    zustaendigBetriebsanlage t [(1, 100), (2, 99)] = some (.bezirk 1) ∧ zustaendigBetriebsanlage t [(1, 99), (2, 100)] = some (.bezirk 2) ∧
    zustaendigBetriebsanlage t [(1, 100), (2, 100)] = some .offen ∧ zustaendigBetriebsanlage t [] = some .offen ∧
    zustaendigBetriebsanlage ⟨2013, 12, 31⟩ [(1, 1)] = none ∧
    anhoerungErfolgt t [1, 2, 3] [2, 3] 1 = some true ∧ anhoerungErfolgt t [1, 2, 3] [2] 1 = some false ∧ anhoerungErfolgt ⟨2013, 12, 31⟩ [] [] 1 = none := by decide

theorem grenze_rechtsakte :
    let t : Datum := ⟨2025, 11, 1⟩
    ueberwacht t true .priip = some .ja ∧ ueberwacht t false .priip = some .ausDieserStelleNicht ∧ ueberwacht t true .versicherungsvertrieb = some .ja ∧
    ueberwacht t true .nachhaltigkeitDelegiert = some .ja ∧ ueberwacht t true .peppDelegiert = some .ja ∧ ueberwacht t true .nichtGenannt = some .ausDieserStelleNicht ∧
    ueberwacht t true (.offenlegung 1 false) = some .ja ∧ ueberwacht t true (.offenlegung 9 false) = some .ja ∧
    ueberwacht t true (.offenlegung 0 false) = some .ausDieserStelleNicht ∧ ueberwacht t true (.offenlegung 10 false) = some .ausDieserStelleNicht ∧
    ueberwacht t true (.offenlegung 11 false) = some .ausDieserStelleNicht ∧ ueberwacht t true (.offenlegung 12 false) = some .ja ∧
    ueberwacht t true (.offenlegung 13 false) = some .ja ∧ ueberwacht t true (.offenlegung 14 false) = some .ausDieserStelleNicht ∧
    ueberwacht t true (.offenlegung 15 false) = some .ja ∧ ueberwacht t true (.offenlegung 16 false) = some .ausDieserStelleNicht ∧
    ueberwacht t true (.offenlegung 12 true) = some .ausDieserStelleNicht ∧
    ueberwacht t true (.taxonomie 4) = some .ausDieserStelleNicht ∧ ueberwacht t true (.taxonomie 5) = some .ja ∧
    ueberwacht t true (.taxonomie 6) = some .ja ∧ ueberwacht t true (.taxonomie 7) = some .ja ∧ ueberwacht t true (.taxonomie 8) = some .ausDieserStelleNicht ∧
    ueberwacht t true (.pepp 3) = some .ja ∧ ueberwacht t true (.pepp 71) = some .ja ∧ ueberwacht t true (.pepp 12) = some .ausDieserStelleNicht ∧
    ueberwacht ⟨2025, 10, 31⟩ true .priip = none := by decide

theorem grenze_mitwirkung :
    let t : Datum := ⟨2018, 5, 1⟩
    polizeiWirktMit t (.p366abs1 1 false) = some .ja ∧ polizeiWirktMit t (.p366abs1 2 false) = some .ja ∧ polizeiWirktMit t (.p366abs1 3 true) = some .ja ∧
    polizeiWirktMit t (.p366abs1 3 false) = some .ja ∧ polizeiWirktMit t (.p366abs1 10 false) = some .ja ∧
    polizeiWirktMit t (.p366abs1 1 true) = some .ausDieserStelleNicht ∧ polizeiWirktMit t (.p366abs1 2 true) = some .ausDieserStelleNicht ∧
    polizeiWirktMit t (.p366abs1 10 true) = some .ausDieserStelleNicht ∧ polizeiWirktMit t (.p366abs1 4 false) = some .ausDieserStelleNicht ∧
    polizeiWirktMit t (.p367 8 false) = some .ja ∧ polizeiWirktMit t (.p367 35 false) = some .ja ∧ polizeiWirktMit t (.p367 50 false) = some .ja ∧
    polizeiWirktMit t (.p367 51 false) = some .ja ∧ polizeiWirktMit t (.p367 9 true) = some .ausDieserStelleNicht ∧
    polizeiWirktMit t .p366b = some .ja ∧ polizeiWirktMit t .p367a = some .ja ∧
    polizeiWirktMit t (.p368 true) = some .ja ∧ polizeiWirktMit t (.p368 false) = some .ausDieserStelleNicht ∧
    polizeiWirktMit ⟨2018, 4, 30⟩ .sperrstunden = none ∧
    andereOrganeStattPolizei t true true = some .ja ∧ andereOrganeStattPolizei t true false = some .nein ∧
    andereOrganeStattPolizei t false true = some .offen ∧ andereOrganeStattPolizei ⟨2018, 4, 30⟩ true true = none ∧
    mitwirkungZuverlaessigkeit t .gewerbeNach95 = some (.gilt .bvbOderLpd) ∧
    mitwirkungZuverlaessigkeit t .verfahrenMitMitwirkung = some (.gilt .innenministerOderLpd) ∧
    mitwirkungZuverlaessigkeit t .sonstiges = some .nichtGeregelt ∧ mitwirkungZuverlaessigkeit ⟨2012, 8, 31⟩ .gewerbeNach95 = none := by decide

/-- Am ersten Tag der jeweiligen Fassung wird schon gerechnet. -/
theorem grenze_behoerden_beginn :
    gebuehrenfrei ⟨2017, 7, 18⟩ .beilage = some .ausDieserStelleNicht ∧ gebuehrenfrei ⟨2017, 7, 18⟩ .eingabeAufSchrift = some .ja ∧
    betrauungZulaessig ⟨2002, 8, 1⟩ true = some .ja ∧ mitwirkungZuverlaessigkeit ⟨2012, 9, 1⟩ .sonstiges = some .nichtGeregelt := by decide

/-- Genau diese Artikel der PEPP-Verordnung. -/
theorem grenze_pepp_artikel :
    (List.range 80).filter (fun a => ueberwacht ⟨2026, 12, 25⟩ true (.pepp a) == some .ja) =
      [3, 5, 10, 11, 14, 18, 22, 23, 24, 25, 26, 29, 33, 34, 50, 71] := by decide

end AustrianLawLean.GewO.Behoerden333
