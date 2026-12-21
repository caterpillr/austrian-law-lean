import AustrianLawLean.StPO.EinstellungFortfuehrung
import AustrianLawLean.StPO.Beweisantraege
import AustrianLawLean.StPO.EinspruchRechtsverletzung
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Antrag auf Fortführung und Entscheidung darüber (§§ 195, 196 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 195 (`NOR40267189`), § 196 (`NOR40181051`).

Das Modul rechnet, **wer die Fortführung eines nach §§ 190 bis 192 beendeten Ermittlungsverfahrens beantragen kann** (§ 195 Abs 1 und 2a: das Opfer, der Rechtsschutzbeauftragte in den Fällen des § 194 Abs 3),
**aus welchen Gründen das Gericht sie anordnet** (Abs 1 Z 1 bis 3), **bis wann der Antrag einzubringen ist** (Abs 2: vierzehn Tage, drei Monate, für den Rechtsschutzbeauftragten sechs Monate; die Fristen
mit beiden Enden), **wie die Staatsanwaltschaft den Antrag behandelt** (Abs 3) und **wie das Gericht entscheidet** (§ 196: zurückweisen, abweisen oder stattgeben, wer sich äußern darf, der
Pauschalkostenbeitrag und wer ihn zahlt, kein Rechtsmittel). Die Brücken führen zu `StPO.EinstellungFortfuehrung` (Verständigung, Frist des Rechtsschutzbeauftragten), `StPO.Beweisantraege` (§ 55 Abs 1),
`StPO.EinspruchRechtsverletzung` (§ 107 Abs 2) und `StPO.Rechtsmittelgerichte` (Beschwerde gegen den Pauschalkostenbeitrag).

* **§ 195 StPO:**
  * § 195 Abs 1 Satz 1: „Solange die Strafbarkeit der Tat nicht verjährt ist, hat das Gericht auf Antrag des Opfers die Fortführung eines nach den §§ 190 bis 192 beendeten Ermittlungsverfahrens durch die Staatsanwaltschaft anzuordnen, wenn“
  * § 195 Abs 1 Z 1: „das Gesetz verletzt oder unrichtig angewendet wurde,“
  * § 195 Abs 1 Z 2: „erhebliche Bedenken gegen die Richtigkeit der Tatsachen bestehen, die der Entscheidung über die Beendigung zu Grunde gelegt wurden, oder“
  * § 195 Abs 1 Z 3 Satz 1: „neue Tatsachen oder Beweismittel beigebracht werden, die für sich allein oder im Zusammenhalt mit übrigen Verfahrensergebnissen geeignet erscheinen, den Sachverhalt soweit zu klären, dass nach dem 11. oder 12.“
  * § 195 Abs 1 Z 3 Satz 2: „Hauptstück vorgegangen werden kann.“
  * § 195 Abs 2 Satz 1: „Der Antrag ist binnen vierzehn Tagen nach Verständigung von der Einstellung (§ 194) oder im Fall eines fristgerecht eingebrachten Verlangens nach § 194 Abs. 2 nach Zustellung der Einstellungsbegründung, wurde jedoch das Opfer von der Einstellung nicht verständigt, innerhalb von drei Monaten ab der Einstellung des Verfahrens bei der Staatsanwaltschaft einzubringen.“
  * § 195 Abs 2 Satz 2: „Der Antrag eines minderjährigen Opfers bedarf keiner pflegschaftsgerichtlichen Genehmigung.“
  * § 195 Abs 2 Satz 3: „Der Antrag hat das Verfahren, dessen Fortführung begehrt wird, zu bezeichnen.“
  * § 195 Abs 2 Satz 4: „Überdies sind die Gründe einzeln und bestimmt zu bezeichnen, aus denen die Verletzung oder unrichtige Anwendung des Gesetzes oder die erheblichen Bedenken abzuleiten sind.“
  * § 195 Abs 2 Satz 5: „Werden neue Tatsachen oder Beweismittel vorgebracht, so gilt § 55 Abs. 1 sinngemäß.“
  * § 195 Abs 2a: „In den in § 194 Abs. 3 genannten Fällen steht überdies dem Rechtsschutzbeauftragten das Recht auf Einbringung eines Antrags auf Fortführung des Ermittlungsverfahrens zu.“
  * § 195 Abs 3 Satz 1: „Erachtet die Staatsanwaltschaft den Antrag für berechtigt, so hat sie das Verfahren unabhängig von den Voraussetzungen des § 193 Abs. 2 Z 1 oder 2 fortzuführen.“
  * § 195 Abs 3 Satz 2: „Andernfalls hat sie ihn mit dem Akt und einer Stellungnahme dem Gericht zu übermitteln.“
* **§ 196 StPO:**
  * § 196 Abs 1 Satz 1: „Das Gericht entscheidet in nichtöffentlicher Sitzung, gegen seine Entscheidung steht ein Rechtsmittel nicht zu.“
  * § 196 Abs 1 Satz 2: „Zuvor hat es dem Beschuldigten und dem Antragsteller Gelegenheit zur Äußerung zur Stellungnahme der Staatsanwaltschaft binnen angemessener Frist einzuräumen, wobei der Antragsteller gegebenenfalls auf die Pflicht zur bestimmten Bezeichnung der geltend gemachten Fortführungsgründe hinzuweisen ist.“
  * § 196 Abs 1 Satz 3: „Vor seiner Entscheidung kann es auch die Kriminalpolizei mit Ermittlungen beauftragen oder von der Staatsanwaltschaft tatsächliche Aufklärungen über die behaupteten Rechtsverletzungen oder Verfahrensmängel verlangen.“
  * § 196 Abs 1 Satz 4: „Gegebenenfalls kann es nach § 107 Abs. 2 vorgehen.“
  * § 196 Abs 2 Satz 1: „Anträge, die verspätet oder von einer nicht berechtigten Person eingebracht wurden, bereits rechtskräftig erledigt sind oder den Voraussetzungen des § 195 nicht entsprechen, hat das Gericht als unzulässig zurückzuweisen und im Übrigen in der Sache zu entscheiden.“
  * § 196 Abs 2 Satz 2: „Wird ein Antrag zurück- oder abgewiesen, so ist die Zahlung eines Pauschalkostenbeitrags von 90 Euro aufzutragen.“
  * § 196 Abs 2 Satz 3: „Haben mehrere Opfer wegen derselben Handlung erfolglos eine Fortführung beantragt, so haften sie für den Pauschalkostenbeitrag zur ungeteilten Hand.“
  * § 196 Abs 2 Satz 4: „Minderjährigen Opfern und dem Rechtsschutzbeauftragten ist in keinem Fall ein Pauschalkostenbeitrag aufzuerlegen.“
  * § 196 Abs 2 Satz 5: „§ 391 gilt sinngemäß.“
  * § 196 Abs 3: „Gibt das Gericht dem Antrag statt, so hat die Staatsanwaltschaft das Verfahren fortzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 195: 28 Treffer, 10 gespeichert und gelesen; § 196: 19 Treffer, 10 gespeichert und gelesen. Nicht abgefragt: VwGH und VfGH.

* **OGH RS0127939** (`ECLI:AT:OGH0002:2012:RS0127939`, 13Os38/12f; 2025-11-12; zu § 195 Abs 2 Satz 1): »Ein außerhalb der dreimonatigen Frist des § 195 Abs 2 erster Satz StPO eingebrachter Antrag auf Fortführung ist unabhängig von einer Einstellungsverständigung jedenfalls verspätet.«
  Gerechnet in `opferAntragRechtzeitig`: Die Dreimonatsfrist ab der Einstellung ist die äußerste Grenze, auch wenn das Opfer verständigt wurde und die 14 Tage später enden.
* **OGH RS0142711** (`ECLI:AT:OGH0002:2025:RS0142711`, 12Os121/25y (12Os122/25w); 2025-11-12; zu § 195 Abs 2 Satz 1): »Dem Verfahrenshilfeantrag eines Opfers, das sich als Privatbeteiligter angeschlossen hat, kommt Unterbrechungswirkung zu (§ 67 Abs 7 iVm § 63 Abs 1 StPO), die auch für die Dreimonatsfrist des § 195 Abs 2 StPO gilt«
  Gerechnet in `dreimonatsgrenzeEnde`: Die Dreimonatsfrist beginnt mit dem Tag der Zustellung nach § 63 Abs 1 neu, wenn der Aufrufer ihn meldet (Verfahrenshilfeantrag des privatbeteiligten Opfers, § 67 Abs 7 Satz 3 mit § 63 Abs 1 StPO); gemeldet wird er als Eingabe.
* **OGH RS0130196** (`ECLI:AT:OGH0002:2015:RS0130196`, 17Os3/15t; 2025-10-15; zu § 195 Abs 3 Satz 1): »Die Staatsanwaltschaft hat gemäß § 195 Abs 3 erster Satz StPO das Verfahren (nur) dann fortzuführen, wenn sie den Antrag für berechtigt hält. Sie ist daher - gleich wie das Gericht, dessen Entscheidung sie lediglich vorwegnimmt - an das Antragsvorbringen gebunden«
  Gerechnet in `staatsanwaltschaftFuehrtFort`: Fortführung nur, wenn die Staatsanwaltschaft den Antrag für berechtigt hält (`ausgeschlossen` sonst); die Kontrolle läuft im Ermittlungsverfahren über den Einspruch (§ 106), bei der Urteilsanfechtung über das Verfolgungshindernis (`kontrolleDerFortfuehrung`).
* **OGH RS0126210** (`ECLI:AT:OGH0002:2010:RS0126210`, 12Os29/10x; 2023-01-18; zu § 195 und § 196): »Der Fortführungsantrag begrenzt den Prüfungsumfang. Das Gericht ist weder befugt, vom Fortführungswerber nicht geltend gemachte, sich aus dem Akt ergebende Argumente gegen die Einstellung zu berücksichtigen, noch ist es berechtigt, die Wirkung des stattgebenden Beschlusses amtswegig auf Taten oder Beschuldigte zu erstrecken, hinsichtlich derer eine Fortführung des Verfahrens gar nicht beantragt wurde«
  Gerechnet in `gerichtBefugtZuBeruecksichtigen`: Argumente und Taten oder Beschuldigte, die der Antrag nicht nennt, darf das Gericht nicht berücksichtigen.
* **OGH RS0126211** (`ECLI:AT:OGH0002:2010:RS0126211`, 12Os29/10x; 2020-06-23; zu § 195 Abs 1 Z 2): »Lediglich in einem die Erheblichkeitsschwelle erreichenden Umfang kann unter der Bedingung und nach Maßgabe deutlich und bezeichneter Beweismittel auch die Beweiswürdigung der Staatsanwaltschaft als geradezu willkürlich thematisiert werden«
  Gerechnet in `z2Bedenken`: Kritik an der Beweiswürdigung der Staatsanwaltschaft kann nur in einem die Erheblichkeitsschwelle erreichenden Umfang, als geradezu willkürlich und unter Bezeichnung von Beweismitteln thematisiert werden (notwendige Bedingung, drei Teile: Erheblichkeitsschwelle, geradezu willkürlich, Beweismittel bezeichnet; der Rechtssatz sagt nichts über ‚unerträgliche‘ Fehlentscheidungen).
* **OGH RS0133040** (`ECLI:AT:OGH0002:2020:RS0133040`, 14Os5/20x; 2020-02-25; zu § 195 Abs 1 Z 1 und 2, Abs 2 Satz 4): »Bekämpft somit ein Antrag auf Fortführung des Ermittlungsverfahrens nicht alle die Täterschaft eines Beschuldigten ausschließenden Umstände, die der Einstellungsbegründung zugrunde liegen, oder teilt das Gericht die Argumente des Fortführungswerbers nicht hinsichtlich aller tatbestandausschließenden Annahmen der Staatsanwaltschaft, ist eine Verfahrensfortführung ausgeschlossen«
  Gerechnet in `fortfuehrungsgrund`, **nur soweit** die Einstellung auf Annahmen beruht, die die Täterschaft oder den Tatbestand ausschließen (so sagt es der Rechtssatz): Dann wird nach Z 1 oder Z 2 nur fortgeführt, wenn der Antrag alle diese Annahmen bekämpft und das Gericht die Argumente hinsichtlich aller teilt. Für andere Einstellungsgründe (etwa Rechtfertigung, Schuld, Strafausschluss, Verfahrenshindernis) sagt der Rechtssatz nichts; das Modell überträgt die Bedingung nicht (Analogie wäre eine eigene Lesart).
* **OGH RS0127792** (`ECLI:AT:OGH0002:2012:RS0127792`, 1Präs2690-2113/12i; 2013-06-27; zu § 195 Abs 1 Satz 1): »Wenn die Staatsanwaltschaft einen zur Kenntnis genommenen Sachverhalt ohne Ermittlungen zum Anlass für eine - sozusagen vom Blatt weg getroffene - Entscheidung nach §§ 191 f StPO macht, begründet sie dadurch noch kein Ermittlungsverfahren. Da einer solchen Entscheidung jedoch bejahte Strafbarkeit der angezeigten Tat zugrunde liegt, erscheint die Wertung angebracht, in Betreff solcher Entscheidungen Fortführungsanträge auch zuzulassen«
  Gerechnet in `bezugspunktDesAntrags`: Eine Zurücklegung vom Blatt weg auf Grundlage der Bewertung als Straftat nach § 191 oder § 192 ist als Bezugspunkt gleichgestellt; die Verständigung des Anzeigers als Opfer ohne Bewertung ist es nicht.
* **OGH RS0128150** (`ECLI:AT:OGH0002:2012:RS0128150`, 15Os93/12h; 2014-10-09; zu § 196 Abs 1 Satz 2): »§ 196 Abs 1 zweiter Satz StPO ist so auszulegen, dass dem Beschuldigten neben der Stellungnahme der Staatsanwaltschaft jedenfalls auch der Antrag auf Fortführung zur Äußerung zuzustellen ist«
  Gerechnet in `aeusserungsgelegenheit`: Der Beschuldigte erhält neben der Stellungnahme auch den Antrag zugestellt (RS0128376 sagt dasselbe, gestützt auf § 6 Abs 2).
* **OGH RS0124618** (`ECLI:AT:OGH0002:2008:RS0124618`, 12Os119/08d; 2026-09-07; zu § 196 Abs 1 Satz 1): »Nichts anderes gilt für die Rechtsbehelfe eines Antrags auf Fortführung des Verfahrens nach § 195 Abs 1 StPO und für den Anklageeinspruch nach § 212 StPO, weil in beiden genannten Fällen das Oberlandesgericht in der Sache selbst zwar in erster Instanz, allerdings wiederum mit nicht weiter bekämpfbarem Beschluss entscheidet. Auch hier ergibt sich aus der Entscheidungskonzentration von meritorisch befindendem und über die Fristversäumung absprechendem Gericht einerseits und der Kompetenz desselben Gerichts zur Entscheidung über den Wiedereinsetzungsantrag (§ 364 Abs 2 Z 2 StPO) andererseits, dass der Rechtsmittelausschluss der §§ 196 Abs 1,214 Abs 1 StPO auch für den nach § 364 Abs 1 StPO gefassten Beschluss gilt«
  Gerechnet in `rechtsmittelZulaessig`: Weder die Entscheidung über den Antrag noch der Beschluss über die Wiedereinsetzung ist weiter anfechtbar.
* **OGH RS0130103** (`ECLI:AT:OGH0002:2015:RS0130103`, 15Os128/14h (15Os30/15y); 2020-01-29; zu § 196 Abs 2 Satz 2 und 5): »Wenn das Gericht bei Fassung des einen Fortführungsantrag zurück- oder abweisenden Beschlusses (§ 196 StPO) die unter einem bestimmten Pauschalkosten (§ 196 Abs 2 zweiter Satz StPO) weder in diesem noch mit gesondertem Beschluss für uneinbringlich erklärt, trifft es gerade keine Entscheidung über deren Einbringlichkeit, sondern entfällt diese (§ 391 Abs 2 erster Satz letzter Satzteil StPO), weshalb die Unterlassung der Uneinbringlichkeitserklärung nicht mit Beschwerde geltend gemacht werden kann«
  Gerechnet in `rechtsmittelZulaessig` (Unterlassen der Uneinbringlichkeitserklärung: keine Beschwerde).

Gelesen und nicht übernommen:
* RS0126209 (OGH): Die Einstellungsentscheidung der Staatsanwaltschaft unterliegt nur einer Art Missbrauchskontrolle, die Opferinteressen finden in der Position des Beschuldigten ihre Grenzen. Ordnet die Kontrolle ein, ohne Rechenregel; die Wertungen gehen als Eingaben ein (`fortfuehrungsgrund`).
* RS0133604 und RS0133967 (OGH): zu Abs 2 Satz 3 mit den zur Beurteilung der fristgemäßen Einbringung notwendigen Angaben; diesen Wortlaut hat der Satz 3 in der geltenden Fassung nicht (er verlangt nur die Bezeichnung des Verfahrens). Der Teil, dass Anträge, die den Voraussetzungen des § 195 nicht entsprechen, nach § 196 Abs 2 Satz 1 zurückzuweisen sind, ist in `entscheidung` gerechnet.
* RS0133234 (OGH): nochmalige Führung des Verfahrens nach der Beendigung braucht Anordnung oder Entscheidung; gerechnet in `StPO.EinstellungFortfuehrung.nochmaligeFuehrungGedeckt`.
* RS0132725 und RS0133041 (OGH): Anforderungen an die Begründung des gerichtlichen Beschlusses (Begründungsdefizit nach § 281 Abs 1 Z 5, Darlegung unaufgeklärter Tatsachen bei Verstoß gegen die Wahrheitsforschungspflicht); Wertungen über die Qualität der Begründung, keine Rechenregel.
* RS0134212 (OGH): Der Pauschalkostenbeitrag bezieht sich auf den Antrag, nicht auf Straftaten (anders als die §§ 380 bis 395). Ordnet ein; die Verweisung auf § 391 sagt Abs 2 Satz 5 (`einzutreiben`).
* RS0128376 (OGH): der Beschuldigte hat Anspruch auf Zustellung des Antrags (gestützt auf § 6 Abs 2 Satz 2, früherer Wortlaut des § 196 Abs 3); gerechnet in `aeusserungsgelegenheit` zusammen mit RS0128150.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Lesarten und Grenzen der Rechtssätze** (Review 20. 12. 2026):

* **RS0126211 (Beweiswürdigung):** Der Rechtssatz nennt drei Bedingungen für die Kritik an der Beweiswürdigung: Erheblichkeitsschwelle, ‚geradezu willkürlich‘, bezeichnete Beweismittel. Das Modell führt die ersten beiden als Wertungen (Eingabe), die dritte als Tatsache; es erfindet keinen weiteren Maßstab.
* **RS0133040 (alle ausschließenden Annahmen):** Der Rechtssatz handelt von Umständen, die die Täterschaft ausschließen, und von tatbestandausschließenden Annahmen. Nur dafür rechnet `fortfuehrungsgrund` die Bedingung (Eingabe, ob die Einstellung darauf beruht). Ob sie auch bei anderen Einstellungsgründen gilt, ist eine Auslegungsfrage ohne Rechtssatz; das Modell bejaht sie dort nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Ist die Beendigung erfasst, wenn das Opfer nicht verständigt wurde?‘ (Abs 2 Satz 1):** Für das nicht verständigte Opfer läuft die Frist drei Monate ab der Einstellung; wurde es verständigt, laufen vierzehn Tage; die Dreimonatsgrenze gilt nach RS0127939 in beiden Fällen.
* **‚Nach Zustellung der Einstellungsbegründung‘ (Abs 2 Satz 1):** Der Text nennt keinen Zeitpunkt, bevor die Begründung zugestellt ist; solange sie aussteht, ist die Rechtzeitigkeit offen (`Fristbeginn.begruendungAusstehend`).
* **Frist des Rechtsschutzbeauftragten (Abs 2a mit § 194 Abs 3):** Ohne Übersendung des Aktes gilt die Frist von vierzehn Tagen ab der Verständigung, mit Übersendung sechs Monate (Lesarten in `StPO.EinstellungFortfuehrung.Sechsmonatsfrist`); die Dreimonatsgrenze der RS0127939 gilt für das Opfer, nicht für den Rechtsschutzbeauftragten, dem sonst die Verlängerung nichts brächte.
* **‚Im Übrigen in der Sache zu entscheiden‘ (§ 196 Abs 2 Satz 1):** Ein zulässiger Antrag ist stattzugeben, wenn ein Grund des § 195 Abs 1 vorliegt, sonst abzuweisen (die Abweisung nennt Satz 2).
* **Sinngemäß § 391 (Abs 2 Satz 5):** Das Modell wendet § 391 Abs 1 und 2 auf den Pauschalkostenbeitrag an (Eintreibung nur, soweit der notwendige Unterhalt nicht gefährdet ist; Uneinbringlichkeit bei Mittellosigkeit, soweit tunlich im Beschluss), die Pflicht zur Schadensgutmachung nach Abs 1 nicht, weil der antragstellende Beitragsschuldner keine Pflicht zur Schadensgutmachung hat.

## Befunde

* **Antragsberechtigung und Gründe (`berechtigung_antrag_beispiele`, `fortfuehrungsgrund_beispiele`):** Das Opfer, in den Fällen des § 194 Abs 3 der Rechtsschutzbeauftragte; Gründe sind Z 1 (Gesetzesverletzung), Z 2 (erhebliche Bedenken; Kritik an der Beweiswürdigung nur in erheblichem Umfang, als geradezu willkürlich und mit bezeichneten Beweismitteln) und Z 3 (neue Tatsachen, mit § 55 Abs 1).
* **Frist (`opfer_frist_beispiele`, `rechtsschutzbeauftragter_frist_beispiele`):** Vierzehn Tage ab Verständigung oder Zustellung der Begründung, drei Monate ab der Einstellung bei fehlender Verständigung und als Obergrenze; für den Rechtsschutzbeauftragten sechs Monate mit Akt.
* **Form (`formalia_beispiele`):** Das Verfahren ist bezeichnet, die Gründe einzeln und bestimmt, bei neuen Tatsachen genügt der Antrag den Anforderungen des § 55 Abs 1; beim Minderjährigen entfällt die Genehmigung.
* **Entscheidung (`entscheidung_antrag_beispiele`, `kosten_antrag_beispiele`):** Unzulässig: zurückweisen; zulässig und begründet: stattgeben; zulässig, aber unbegründet: abweisen; Pauschalkostenbeitrag 90 Euro bei Zurück- und Abweisung, nie bei Minderjährigen und dem Rechtsschutzbeauftragten, mehrere Opfer zur ungeteilten Hand.
* **Rechtsmittel (`rechtsmittel_antrag_beispiele`):** Gegen die Entscheidung über den Antrag kein Rechtsmittel, gegen den Pauschalkostenbeitrag die Beschwerde (Brücke zu `Rechtsmittelgerichte`).

**Annahmen:** Alle Wertungen sind Eingaben. Der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`); Daten sind Kalendertage (`Datum.gueltig`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 99 Mutanten, 91 gültig, 78 getötet, 13 überlebt, 8 ungültig; nach der Änderung von `einzutreiben` (Teilbetrag statt Bool, Paket 15, 21. Dezember 2026) neu gelaufen: 102 Mutanten, 94 gültig, 81 getötet, 13 überlebt, 8 ungültig, dieselben Überlebenden. Die 13 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig) und die beiden Zahlenargumente von `fristende` (die Addition ist vertauschbar). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten, oder ihre einzigen gültigen Mutanten sind gleichwertig): `rechtsmittel_antrag_beispiele`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Güte der Begründung des gerichtlichen Beschlusses und der angemessene Zeitraum der Äußerungsfrist (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 195, 196 StPO, OGH RS0127939, RS0142711, RS0130196, RS0126210, RS0126211, RS0133040, RS0127792, RS0128150, RS0124618, RS0130103 | `berechtigung_antrag_beispiele`, `fortfuehrungsgrund_beispiele`, `opfer_frist_beispiele`, `rechtsschutzbeauftragter_frist_beispiele`, `formalia_beispiele`, `staatsanwaltschaft_beispiele`, `entscheidung_antrag_beispiele`, `verfahren_196_beispiele`, `kosten_antrag_beispiele`, `rechtsmittel_antrag_beispiele`

namespace AustrianLawLean.StPO.AntragFortfuehrung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.EinstellungFortfuehrung (Sechsmonatsfrist sechsMonateEnde begruendungVerlangenRechtzeitig)
open AustrianLawLean.StPO.Beweisantraege (Beweisantrag antragFormgerecht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 195 Abs 1 und 2a: Berechtigung und Gründe -/

/-- Wer den Antrag stellt: das Opfer (Abs 1) oder der Rechtsschutzbeauftragte (Abs 2a). -/
inductive Antragsteller where
  | opfer
  | rechtsschutzbeauftragter
  deriving DecidableEq, Repr

/-- § 195 Abs 1 Satz 1 und Abs 2a: Das Opfer ist antragsberechtigt; überdies in den in § 194 Abs 3 genannten Fällen der Rechtsschutzbeauftragte (Abs 2a; der Fall wird als Wertung eingegeben, siehe `StPO.EinstellungFortfuehrung`). Wer weder Opfer noch Rechtsschutzbeauftragter in diesem Fall ist, ist nach § 196 Abs 2 Satz 1 nicht berechtigt (`nein`).
    * @key p195/abs2a -/
def berechtigt (a : Antragsteller) (istOpfer : Bool) (rechtsschutzbeauftragterFall : Wertung) : Wertung :=
  match a with
  | .opfer => Wertung.ofBool istOpfer
  | .rechtsschutzbeauftragter => rechtsschutzbeauftragterFall

/-- Was ein Fortführungsantrag zum Gegenstand haben kann (RS0127792): eine Einstellung nach Ermittlungen, eine Zurücklegung vom Blatt weg auf der Grundlage der Bewertung als Straftat nach §§ 191 oder 192, oder die bloße Verständigung des Anzeigers als Opfer. -/
inductive Bezugspunkt where
  | einstellungNachErmittlungen
  | zuruecklegungVomBlattWeg
  | verstaendigungAlsOpfer
  deriving DecidableEq, Repr

/-- § 195 Abs 1 Satz 1 mit Rechtsprechung (RS0127792): Eine Einstellung nach Ermittlungen ist Bezugspunkt eines Antrags; ebenso die Zurücklegung einer Anzeige vom Blatt weg, die auf der Bewertung als (nach § 191 oder 192 zu behandelnde) Straftat beruht; die in Information und Verständigung zum Ausdruck kommende Beurteilung des Anzeigers als Opfer ist es nicht.
    * @key p195/abs1/satz1 -/
def bezugspunktDesAntrags : Bezugspunkt → Ausgang
  | .einstellungNachErmittlungen => .besteht
  | .zuruecklegungVomBlattWeg => .besteht
  | .verstaendigungAlsOpfer => .ausgeschlossen

/-- § 195 Abs 1 Z 1: Das Gesetz wurde verletzt oder unrichtig angewendet (beides genügt, ‚oder‘).
    * @key p195/abs1/z1 -/
def z1Gesetzesverletzung (verletzt unrichtigAngewendet : Wertung) : Wertung := Wertung.oder verletzt unrichtigAngewendet

/-- § 195 Abs 1 Z 2: Erhebliche Bedenken gegen die Richtigkeit der Tatsachen, die der Entscheidung über die Beendigung zugrunde gelegt wurden. Stützt sich der Antrag auf Kritik an der Beweiswürdigung der Staatsanwaltschaft, genügt das nur, wenn die Kritik die Erheblichkeitsschwelle erreicht, die Beweiswürdigung als geradezu willkürlich thematisiert wird und Beweismittel bezeichnet sind (RS0126211, notwendige Bedingung, drei Teile). Die Wertungen (Erheblichkeit, geradezu willkürlich) sind Eingaben; einen weiteren Maßstab nennt der Rechtssatz nicht.
    * @key p195/abs1/z2 -/
def z2Bedenken (bedenken : Wertung) (kritikAnDerBeweiswuerdigung : Bool) (erheblichkeitsschwelleErreicht geradezuWillkuerlich : Wertung) (beweismittelBezeichnet : Bool) : Wertung :=
  if kritikAnDerBeweiswuerdigung then
    Wertung.und bedenken (Wertung.und erheblichkeitsschwelleErreicht (Wertung.und geradezuWillkuerlich (Wertung.ofBool beweismittelBezeichnet)))
  else bedenken

/-- § 195 Abs 1 Z 3: Neue Tatsachen oder Beweismittel werden beigebracht, die für sich allein oder im Zusammenhalt mit den übrigen Verfahrensergebnissen geeignet erscheinen, den Sachverhalt so weit zu klären, dass nach dem 11. oder 12. Hauptstück vorgegangen werden kann; alle drei Teile sind erforderlich.
    * @key p195/abs1/z3/satz1
    * @key p195/abs1/z3/satz2 -/
def z3NeueTatsachen (beigebracht geeignet : Wertung) (nach11Oder12HauptstueckVorgehbar : Wertung) : Wertung :=
  Wertung.und (Wertung.und beigebracht geeignet) nach11Oder12HauptstueckVorgehbar

/-- Der Grund zur Fortführung nach Abs 1 Z 1 bis 3: Z 1 oder Z 2; beruht die Einstellung auf Annahmen, die die Täterschaft oder den Tatbestand ausschließen, nur, wenn der Antrag alle diese Annahmen bekämpft und das Gericht die Argumente hinsichtlich aller teilt (RS0133040, Verfahrensfortführung sonst ausgeschlossen; der Rechtssatz handelt nur davon, die Bedingung wird für andere Einstellungsgründe nicht übertragen); Z 3 steht für sich. Solange die Strafbarkeit nicht verjährt ist (Satz 1).
    * @key p195/abs1/satz1 -/
def fortfuehrungsgrund (verjaehrt : Bool) (z1 z2 z3 : Wertung) (einstellungStuetztSichAufTaeterschaftOderTatbestand : Bool)
    (antragBekaempftAlleAusschliessendenAnnahmen : Bool) (gerichtTeiltAlleArgumente : Wertung) : Wertung :=
  let bedingung133040 :=
    if einstellungStuetztSichAufTaeterschaftOderTatbestand then
      Wertung.und (Wertung.ofBool antragBekaempftAlleAusschliessendenAnnahmen) gerichtTeiltAlleArgumente
    else .ja
  Wertung.und (Wertung.ofBool !verjaehrt)
    (Wertung.oder (Wertung.und (Wertung.oder z1 z2) bedingung133040) z3)

/-- Rechtsprechung zu § 195 und § 196 (RS0126210): Der Antrag begrenzt den Prüfungsumfang. Argumente gegen die Einstellung, die der Antrag nicht geltend macht, und Taten oder Beschuldigte, hinsichtlich derer keine Fortführung beantragt wurde, darf das Gericht nicht berücksichtigen (notwendige Bedingung: geltend gemacht).
    * @key p196/abs2/satz1 -/
def gerichtBefugtZuBeruecksichtigen (imAntragGeltendGemacht : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool imAntragGeltendGemacht)

/-! ## § 195 Abs 2: Frist und Form -/

/-- Wann die Frist von vierzehn Tagen beginnt (Abs 2 Satz 1): mit der Verständigung von der Einstellung; im Fall eines fristgerecht eingebrachten Verlangens nach § 194 Abs 2 mit der Zustellung der Einstellungsbegründung; wurde das Opfer nicht verständigt, gilt die Frist von drei Monaten ab der Einstellung. Daten sind Kalendertage. -/
inductive Fristbeginn where
  | verstaendigung (tag : { d : Datum // d.gueltig = true })
  | begruendungZugestellt (tag : { d : Datum // d.gueltig = true })
  | begruendungAusstehend
  | nichtVerstaendigt
  deriving DecidableEq

/-- Aus der Verständigung, dem Verlangen nach Begründung und der Zustellung der Begründung folgt der Fristbeginn: Ohne Verständigung `nichtVerstaendigt`; mit fristgerechtem Verlangen (Brücke zu `StPO.EinstellungFortfuehrung.begruendungVerlangenRechtzeitig`) ab der Zustellung der Begründung, solange sie aussteht `begruendungAusstehend`; sonst ab der Verständigung. -/
def opferFristbeginn (k : Fristkalender) (verstaendigung : Option { d : Datum // d.gueltig = true }) (verlangenEingang : Option Tag)
    (zustellungBegruendung : Option { d : Datum // d.gueltig = true }) : Fristbeginn :=
  match verstaendigung with
  | none => .nichtVerstaendigt
  | some v =>
    match verlangenEingang with
    | none => .verstaendigung v
    | some e =>
      if begruendungVerlangenRechtzeitig k v.val.toTag e then
        match zustellungBegruendung with
        | none => .begruendungAusstehend
        | some z => .begruendungZugestellt z
      else .verstaendigung v

/-- Das Ende der Frist des Opfers aus der Verständigung (vierzehn Tage, Tagesfrist, Ende nach § 84 Abs 1 Z 5 verschoben) oder, ohne Verständigung, aus der Einstellung (drei Monate, beide Enden). `none`, solange die Begründung aussteht. Die Einstellung ist ein Kalendertag.
    * @key p195/abs2/satz1 -/
def opferFristEnde (k : Fristkalender) (b : Fristbeginn) (einstellung : { d : Datum // d.gueltig = true }) : Option Ende :=
  match b with
  | .verstaendigung t => some (.am (fristende k t.val.toTag 14))
  | .begruendungZugestellt t => some (.am (fristende k t.val.toTag 14))
  | .begruendungAusstehend => none
  | .nichtVerstaendigt => some (endeMitOderOhneVerschiebung k (einstellung.val.plusMonate 3).toTag)

/-- Die äußerste Grenze für den Antrag des Opfers (RS0127939): drei Monate ab der Einstellung, unabhängig von einer Verständigung; hat das privatbeteiligte Opfer innerhalb der Frist Verfahrenshilfe beantragt, beginnt sie mit dem Tag der Zustellung nach § 63 Abs 1 neu (RS0142711, als Eingabe). -/
def dreimonatsgrenzeEnde (k : Fristkalender) (einstellung : { d : Datum // d.gueltig = true }) (neuerBeginn : Option { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k ((neuerBeginn.getD einstellung).val.plusMonate 3).toTag

/-- Ob der Antrag des Opfers am gegebenen Tag rechtzeitig bei der Staatsanwaltschaft eingebracht ist: innerhalb der Frist des Fristbeginns und innerhalb der Dreimonatsgrenze (RS0127939). Beginnt die Frist erst mit der noch ausstehenden Zustellung der Begründung, bleibt die Frist des Satzes offen und nur die Grenze zählt. `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`. -/
def opferAntragRechtzeitig (k : Fristkalender) (b : Fristbeginn) (einstellung : { d : Datum // d.gueltig = true })
    (neuerBeginn : Option { d : Datum // d.gueltig = true }) (heute : Tag) : Wertung :=
  Wertung.und
    (match opferFristEnde k b einstellung with
      | some e => e.rechtzeitig heute
      | none => .offen)
    ((dreimonatsgrenzeEnde k einstellung neuerBeginn).rechtzeitig heute)

/-- Das Ende der Frist des Rechtsschutzbeauftragten (Abs 2a mit § 194 Abs 3): Ohne Übersendung des Aktes vierzehn Tage ab der Verständigung; mit Übersendung sechs Monate (Brücke zu `StPO.EinstellungFortfuehrung.sechsMonateEnde`, beide Lesarten).
    * @key p195/abs2a -/
def rechtsschutzbeauftragterFristEnde (k : Fristkalender) (lesart : Sechsmonatsfrist) (verstaendigung : { d : Datum // d.gueltig = true })
    (einlangenAkt : Option { d : Datum // d.gueltig = true }) : Ende :=
  match einlangenAkt with
  | none => .am (fristende k verstaendigung.val.toTag 14)
  | some a => sechsMonateEnde k lesart verstaendigung a

/-- § 195 Abs 2 Satz 1 zweiter Teil: Der Antrag ist bei der Staatsanwaltschaft einzubringen: Dort eingebracht, ist der Weg gewahrt (`besteht`); bei einer anderen Stelle sagt der Satz nichts über die Folge (`nichtGeregelt`).
    * @key p195/abs2/satz1 -/
def einbringungsstelle (e : Stelle) : Ausgang :=
  match e with
  | .staatsanwaltschaft => .besteht
  | _ => .nichtGeregelt

/-- § 195 Abs 2 Satz 2: Der Antrag eines minderjährigen Opfers bedarf keiner pflegschaftsgerichtlichen Genehmigung (`ausgeschlossen`); für andere Antragsteller sagt der Satz nichts (`nichtGeregelt`).
    * @key p195/abs2/satz2 -/
def genehmigungErforderlich (minderjaehrigesOpfer : Bool) : Ausgang :=
  if minderjaehrigesOpfer then .ausgeschlossen else .nichtGeregelt

/-- § 195 Abs 2 Sätze 3 bis 5: Der Antrag bezeichnet das Verfahren, dessen Fortführung begehrt wird; die Gründe der Verletzung oder unrichtigen Anwendung des Gesetzes oder der erheblichen Bedenken sind einzeln und bestimmt bezeichnet; werden neue Tatsachen oder Beweismittel vorgebracht, gilt § 55 Abs 1 sinngemäß (Brücke zu `StPO.Beweisantraege.antragFormgerecht`: das Fehlen eines Bestandteils ist `ausgeschlossen`). Alle Teile sind erforderlich; die Frage, ob der Antrag den Voraussetzungen des § 195 entspricht, ist die Bedingung der Zurückweisung nach § 196 Abs 2 Satz 1.
    * @key p195/abs2/satz3
    * @key p195/abs2/satz4
    * @key p195/abs2/satz5 -/
def formErfuellt (verfahrenBezeichnet gruendeEinzelnUndBestimmt : Bool) (neueTatsachenVorgebracht : Bool) (beweisantrag : Beweisantrag) : Wertung :=
  Wertung.ofBool (verfahrenBezeichnet && gruendeEinzelnUndBestimmt &&
    (!neueTatsachenVorgebracht || decide (antragFormgerecht beweisantrag ≠ .ausgeschlossen)))

/-! ## § 195 Abs 3: Behandlung durch die Staatsanwaltschaft -/

/-- Rechtsprechung zu § 195 Abs 3 Satz 1 (RS0130196): Erachtet die Staatsanwaltschaft den Antrag für berechtigt, hat sie das Verfahren unabhängig von den Voraussetzungen des § 193 Abs 2 Z 1 oder 2 fortzuführen (Pflicht, `besteht`); sonst ist die Fortführung durch die Staatsanwaltschaft ausgeschlossen (‚nur dann‘).
    * @key p195/abs3/satz1 -/
def staatsanwaltschaftFuehrtFort (haeltAntragFuerBerechtigt : Wertung) : Ausgang :=
  match haeltAntragFuerBerechtigt with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- § 195 Abs 3 Satz 2: Andernfalls hat die Staatsanwaltschaft den Antrag mit dem Akt und einer Stellungnahme dem Gericht zu übermitteln (Pflicht, wenn sie ihn nicht für berechtigt hält).
    * @key p195/abs3/satz2 -/
def antragZuUebermitteln (haeltAntragFuerBerechtigt : Wertung) : Ausgang :=
  match haeltAntragFuerBerechtigt with
  | .nein => .besteht
  | .ja => .ausgeschlossen
  | .offen => .offen

/-- Die Kontrolle der Entscheidung der Staatsanwaltschaft nach Abs 3 (RS0130196): im Ermittlungsverfahren durch Einspruch (§ 106), bei der Urteilsanfechtung als prozessuales Verfolgungshindernis (§ 281 Abs 1 Z 9 lit b); für das Hauptverfahren nennt der Rechtssatz nichts. -/
inductive Kontrolle where
  | einspruchNach106
  | nichtigkeitNach281Z9litb
  deriving DecidableEq, Repr

/-- Die Kontrolle nach dem Verfahrensabschnitt (RS0130196). `none` heißt hier: Der Rechtssatz nennt für diesen Abschnitt keine Kontrolle (nicht geregelt, kein ‚keine Kontrolle‘). -/
def kontrolleDerFortfuehrung : Verfahrensabschnitt → Option Kontrolle
  | .ermittlungsverfahren => some .einspruchNach106
  | .rechtsmittelverfahren => some .nichtigkeitNach281Z9litb
  | .hauptverfahren => none

/-! ## § 196: Entscheidung des Gerichts -/

/-- Die Form der gerichtlichen Entscheidung (Abs 1 Satz 1): in nichtöffentlicher Sitzung oder in öffentlicher Verhandlung. -/
inductive Verhandlungsform where
  | nichtoeffentlicheSitzung
  | oeffentlicheVerhandlung
  deriving DecidableEq, Repr

/-- § 196 Abs 1 Satz 1 erster Teil: Das Gericht entscheidet in nichtöffentlicher Sitzung.
    * @key p196/abs1/satz1 -/
def entscheidungsform : Verhandlungsform → Ausgang
  | .nichtoeffentlicheSitzung => .besteht
  | .oeffentlicheVerhandlung => .ausgeschlossen

/-- Die Beschlüsse und Teile, gegen die sich ein Rechtsmittel richten könnte. -/
inductive Beschluss where
  /-- Die Entscheidung über den Antrag auf Fortführung (Abs 1 Satz 1). -/
  | entscheidungUeberAntrag
  /-- Der Beschluss über die Wiedereinsetzung gegen die Fristversäumung des Antrags (RS0124618). -/
  | wiedereinsetzung
  /-- Der Auftrag zur Zahlung des Pauschalkostenbeitrags (Abs 2 Satz 2). -/
  | pauschalkostenbeitrag
  /-- Das Unterlassen der Uneinbringlichkeitserklärung (RS0130103). -/
  | unterlassenUneinbringlichkeitserklaerung
  deriving DecidableEq, Repr

/-- § 196 Abs 1 Satz 1 zweiter Teil: Gegen die Entscheidung steht ein Rechtsmittel nicht zu; ebenso gegen den Wiedereinsetzungsbeschluss (RS0124618) und das Unterlassen der Uneinbringlichkeitserklärung, das keine Entscheidung ist (RS0130103). Gegen den Pauschalkostenbeitrag besteht die Beschwerde (`besteht`): § 33 Abs 2 Satz 1 nennt Entscheidungen über den Pauschalkostenbeitrag nach § 196 Abs 2 unter den Beschwerden, über die das Oberlandesgericht (Einzelrichter) entscheidet (Brücke zu `Rechtsmittelgerichte.Rechtsmittelsache.beschwerdeKostenLandesgericht`).
    * @key p196/abs1/satz1 -/
def rechtsmittelZulaessig : Beschluss → Ausgang
  | .entscheidungUeberAntrag => .ausgeschlossen
  | .wiedereinsetzung => .ausgeschlossen
  | .pauschalkostenbeitrag => .besteht
  | .unterlassenUneinbringlichkeitserklaerung => .ausgeschlossen

/-- Wer sich äußern kann (Abs 1 Satz 2): der Beschuldigte oder der Antragsteller. -/
inductive Aeusserungsberechtigter where
  | beschuldigter
  | antragsteller
  deriving DecidableEq, Repr

/-- Wozu sich geäußert werden kann: die Stellungnahme der Staatsanwaltschaft oder der Antrag auf Fortführung. -/
inductive Aeusserungsgegenstand where
  | stellungnahmeDerStaatsanwaltschaft
  | antragAufFortfuehrung
  deriving DecidableEq, Repr

/-- § 196 Abs 1 Satz 2 mit Rechtsprechung (RS0128150, RS0128376): Zuvor hat das Gericht dem Beschuldigten und dem Antragsteller Gelegenheit zur Äußerung zur Stellungnahme der Staatsanwaltschaft binnen angemessener Frist einzuräumen (`besteht`); dem Beschuldigten ist jedenfalls auch der Antrag zuzustellen (`besteht`); dem Antragsteller den eigenen Antrag zuzustellen sagt der Satz nicht (`nichtGeregelt`).
    * @key p196/abs1/satz2 -/
def aeusserungsgelegenheit : Aeusserungsberechtigter → Aeusserungsgegenstand → Ausgang
  | _, .stellungnahmeDerStaatsanwaltschaft => .besteht
  | .beschuldigter, .antragAufFortfuehrung => .besteht
  | .antragsteller, .antragAufFortfuehrung => .nichtGeregelt

/-- § 196 Abs 1 Satz 2 Schlussteil: Der Antragsteller ist gegebenenfalls auf die Pflicht zur bestimmten Bezeichnung der geltend gemachten Fortführungsgründe hinzuweisen: Pflicht, wenn die Gründe nicht bestimmt bezeichnet sind; sonst nicht geregelt.
    * @key p196/abs1/satz2 -/
def hinweisAufBezeichnungspflicht (gruendeBestimmtBezeichnet : Bool) : Ausgang :=
  if gruendeBestimmtBezeichnet then .nichtGeregelt else .besteht

/-- § 196 Abs 1 Satz 3: Vor seiner Entscheidung kann das Gericht auch die Kriminalpolizei mit Ermittlungen beauftragen oder von der Staatsanwaltschaft tatsächliche Aufklärungen über die behaupteten Rechtsverletzungen oder Verfahrensmängel verlangen (Befugnis, nur vor der Entscheidung).
    * @key p196/abs1/satz3 -/
def ermittlungenVorEntscheidung (vorDerEntscheidung : Bool) : Ausgang :=
  if vorDerEntscheidung then .besteht else .nichtGeregelt

/-- § 196 Abs 1 Satz 4: Gegebenenfalls kann das Gericht nach § 107 Abs 2 vorgehen, also von Amts wegen eine mündliche Verhandlung anberaumen, wenn sich die Umstände nur durch unmittelbare Beweisaufnahme klären lassen (Brücke zu `StPO.EinspruchRechtsverletzung.muendlicheVerhandlungAnberaumen`).
    * @key p196/abs1/satz4 -/
def vorgehenNach107Abs2 (umstaendeNurDurchUnmittelbareBeweisaufnahmeKlaerbar : Wertung) : Ausgang :=
  EinspruchRechtsverletzung.muendlicheVerhandlungAnberaumen umstaendeNurDurchUnmittelbareBeweisaufnahmeKlaerbar

/-- Der Ausspruch des Gerichts über den Antrag. -/
inductive Entscheidung where
  | zurueckweisung
  | abweisung
  | stattgabe
  deriving DecidableEq, Repr

/-- § 196 Abs 2 Satz 1 und Abs 3: Anträge, die verspätet oder von einer nicht berechtigten Person eingebracht wurden, bereits rechtskräftig erledigt sind oder den Voraussetzungen des § 195 nicht entsprechen, sind als unzulässig zurückzuweisen; im Übrigen wird in der Sache entschieden: Ist ein Grund des § 195 Abs 1 gegeben, gibt das Gericht dem Antrag statt (Abs 3), sonst weist es ihn ab (Abs 2 Satz 2 nennt die Abweisung). Rechtzeitigkeit, Berechtigung und Form sind Wertungen, die rechtskräftige Erledigung ist ein Merkmal. Das Ergebnis zählt, welcher Ausspruch ergeht (`besteht`), welcher nicht (`ausgeschlossen`) oder noch offen ist.
    * @key p196/abs2/satz1
    * @key p196/abs3 -/
def entscheidung (e : Entscheidung) (rechtzeitig berechtigt formErfuellt : Wertung) (bereitsRechtskraeftigErledigt : Bool) (grundZurFortfuehrung : Wertung) : Ausgang :=
  let zulaessig := Wertung.und (Wertung.und rechtzeitig berechtigt) (Wertung.und formErfuellt (Wertung.ofBool !bereitsRechtskraeftigErledigt))
  match e with
  | .zurueckweisung => vonWertungAusloesend (Wertung.nicht zulaessig)
  | .stattgabe => vonWertungAusloesend (Wertung.und zulaessig grundZurFortfuehrung)
  | .abweisung => vonWertungAusloesend (Wertung.und zulaessig (Wertung.nicht grundZurFortfuehrung))

/-- Der Pauschalkostenbeitrag in Cent (90 Euro, also 9000 Cent), der bei Zurück- oder Abweisung aufzutragen ist (Abs 2 Satz 2); bei Stattgabe fällt keiner an, für Minderjährige und den Rechtsschutzbeauftragten in keinem Fall (Satz 4): dort ist der Betrag 0 Cent (kein Beitrag aufzutragen; das ist geregelt, nicht ‚unbekannt‘). Die Höhe hängt nicht von der Zahl der Opfer ab (Satz 3: ein Betrag, zur ungeteilten Hand).
    * @key p196/abs2/satz2
    * @key p196/abs2/satz4 -/
def pauschalkostenbeitragCent (e : Entscheidung) (a : Antragsteller) (minderjaehrigesOpfer : Bool) : Nat :=
  match e with
  | .stattgabe => 0
  | _ => if a = .rechtsschutzbeauftragter ∨ minderjaehrigesOpfer = true then 0 else 9000

/-- Die Haftung für den Pauschalkostenbeitrag: einzeln oder, bei mehreren Opfern, die wegen derselben Handlung erfolglos eine Fortführung beantragt haben, zur ungeteilten Hand. -/
inductive Haftung where
  | einzeln
  | ungeteilteHand
  deriving DecidableEq, Repr

/-- § 196 Abs 2 Satz 3: Haben mehrere Opfer wegen derselben Handlung erfolglos eine Fortführung beantragt, haften sie für den Pauschalkostenbeitrag zur ungeteilten Hand.
    * @key p196/abs2/satz3 -/
def haftungDerOpfer (opferMitErfolglosemAntragWegenDerselbenHandlung : Nat) : Haftung :=
  if 2 ≤ opferMitErfolglosemAntragWegenDerselbenHandlung then .ungeteilteHand else .einzeln

/-- § 196 Abs 2 Satz 5 mit § 391 Abs 1: Der Pauschalkostenbeitrag ist vom Ersatzpflichtigen nur insoweit einzutreiben, als dadurch der zu einer einfachen Lebensführung notwendige Unterhalt des Ersatzpflichtigen und seiner Familie nicht gefährdet wird: Soll ein Betrag (`betrag`, Cent) von den Kosten (`kosten`, Cent) eingetrieben werden, der den nicht gefährdeten Teil übersteigt (`unterhaltGefaehrdeterTeil`, Cent: der Teil, dessen Eintreibung den Unterhalt gefährden würde, Eingabe aus der Wertung des Gerichts), ist die Eintreibung ausgeschlossen; sonst sagt der Satz nichts (`nichtGeregelt`, notwendige Bedingung). „Insoweit“ betrifft den Teilbetrag, nicht die ganze Eintreibung.
    * @key p196/abs2/satz5 -/
def einzutreiben (kosten betrag unterhaltGefaehrdeterTeil : Nat) : Ausgang :=
  if kosten - unterhaltGefaehrdeterTeil < betrag then .ausgeschlossen else .nichtGeregelt

/-- § 196 Abs 2 Satz 5 mit § 391 Abs 2 Satz 1: Ist mit Grund anzunehmen, dass der Beitrag wegen Mittellosigkeit auch nicht zum Teil hereingebracht werden kann, hat das Gericht, soweit tunlich, gleich im Beschluss den Beitrag für uneinbringlich zu erklären (Pflicht); andernfalls entfällt eine Entscheidung über die Einbringlichkeit (RS0130103).
    * @key p196/abs2/satz5 -/
def uneinbringlichZuErklaeren (mittellosigkeitAnzunehmen : Wertung) (tunlichBeiBeschluss : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.und mittellosigkeitAnzunehmen (Wertung.ofBool tunlichBeiBeschluss))

/-- § 196 Abs 3: Gibt das Gericht dem Antrag statt, hat die Staatsanwaltschaft das Verfahren fortzuführen (Pflicht).
    * @key p196/abs3 -/
def staatsanwaltschaftMussFortfuehren (stattgabe : Bool) : Ausgang := if stattgabe then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zur Berechtigung und den Gründen: Das Opfer ist berechtigt, der Rechtsschutzbeauftragte nur im Fall des § 194 Abs 3; kein Opfer: nicht berechtigt; eine Zurücklegung vom Blatt weg ist Bezugspunkt, die Verständigung als Opfer nicht; Z 2 verlangt bei Kritik an der Beweiswürdigung Erheblichkeit, geradezu willkürliche Beweiswürdigung und bezeichnete Beweismittel; Z 1 oder Z 2 bei einer Einstellung wegen Täterschaft oder Tatbestand nur bei Bekämpfung aller ausschließenden Annahmen, bei anderen Einstellungsgründen nicht; Z 3 für sich; Verjährung nimmt alles. -/
theorem berechtigung_antrag_beispiele :
    berechtigt .opfer true .nein = .ja ∧
    berechtigt .opfer false .nein = .nein ∧
    berechtigt .rechtsschutzbeauftragter false .ja = .ja ∧
    berechtigt .rechtsschutzbeauftragter false .nein = .nein ∧
    bezugspunktDesAntrags .zuruecklegungVomBlattWeg = .besteht ∧
    bezugspunktDesAntrags .verstaendigungAlsOpfer = .ausgeschlossen := by
  decide

/-- Beispiele zu den Gründen (Abs 1). -/
theorem fortfuehrungsgrund_beispiele :
    z1Gesetzesverletzung .nein .ja = .ja ∧
    z2Bedenken .ja true .ja .ja true = .ja ∧
    z2Bedenken .ja true .nein .ja true = .nein ∧
    z2Bedenken .ja true .ja .nein true = .nein ∧
    z2Bedenken .ja true .ja .ja false = .nein ∧
    z2Bedenken .ja false .nein .nein false = .ja ∧
    z3NeueTatsachen .ja .ja .ja = .ja ∧
    z3NeueTatsachen .ja .ja .nein = .nein ∧
    z3NeueTatsachen .ja .nein .ja = .nein ∧
    z3NeueTatsachen .nein .ja .ja = .nein ∧
    fortfuehrungsgrund false .ja .nein .nein true true .ja = .ja ∧
    fortfuehrungsgrund false .ja .nein .nein true false .ja = .nein ∧
    fortfuehrungsgrund false .ja .nein .nein true true .nein = .nein ∧
    fortfuehrungsgrund false .ja .nein .nein false false .nein = .ja ∧
    fortfuehrungsgrund false .nein .nein .ja true false .nein = .ja ∧
    fortfuehrungsgrund true .ja .nein .ja true true .ja = .nein ∧
    gerichtBefugtZuBeruecksichtigen false = .ausgeschlossen ∧
    gerichtBefugtZuBeruecksichtigen true = .nichtGeregelt := by
  decide

/-- Beispiele zur Frist des Opfers (Kalender `argKalender .offen`): Verständigung am Donnerstag, 10. Dezember 2026: vierzehn Tage enden am Donnerstag, 24. Dezember 2026 (steht fest), die Dreimonatsgrenze ab der Einstellung am selben Tag am Mittwoch, 10. März 2027; am 24. Dezember rechtzeitig, am 25. Dezember nicht; mit fristgerechtem Verlangen nach Begründung und Zustellung am 15. Dezember läuft die Frist bis 29. Dezember; solange die Begründung aussteht, ist die Frist offen; nicht verständigt: drei Monate ab der Einstellung am Sonntag, 13. Dezember 2026, rechnerisch Samstag, 13. März 2027, verschoben auf Montag, 15. März 2027 (dazwischen offen); eine späte Verständigung am Montag, 8. März 2027 verlängert die Grenze nicht (Eingang am 11. März ist zu spät, obwohl die 14 Tage erst am 22. März enden), eine frühe Verständigung am 25. Jänner 2027 lässt den Eingang am 1. Februar zu; ein Verfahrenshilfeantrag mit Zustellung am 1. März 2027 verschiebt die Grenze (neuer Beginn) auf den 1. Juni 2027. -/
theorem opfer_frist_beispiele :
    opferFristEnde (argKalender .offen) (.verstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩) ⟨⟨2026, 12, 10⟩, by decide⟩ = some (.am (tagNr 2026 12 24)) ∧
    opferAntragRechtzeitig (argKalender .offen) (.verstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩) ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2026 12 24) = .ja ∧
    opferAntragRechtzeitig (argKalender .offen) (.verstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩) ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2026 12 25) = .nein ∧
    opferFristbeginn (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) (some (tagNr 2026 12 15)) (some ⟨⟨2026, 12, 15⟩, by decide⟩) = .begruendungZugestellt ⟨⟨2026, 12, 15⟩, by decide⟩ ∧
    opferFristEnde (argKalender .offen) (.begruendungZugestellt ⟨⟨2026, 12, 15⟩, by decide⟩) ⟨⟨2026, 12, 10⟩, by decide⟩ = some (.am (tagNr 2026 12 29)) ∧
    opferFristbeginn (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) (some (tagNr 2026 12 15)) none = .begruendungAusstehend ∧
    opferAntragRechtzeitig (argKalender .offen) .begruendungAusstehend ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2026 12 20) = .offen ∧
    opferFristbeginn (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) (some (tagNr 2026 12 28)) (some ⟨⟨2026, 12, 29⟩, by decide⟩) = .verstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩ ∧
    opferFristbeginn (argKalender .offen) none none none = .nichtVerstaendigt ∧
    opferFristbeginn (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) none none = .verstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩ ∧
    opferFristEnde (argKalender .offen) .nichtVerstaendigt ⟨⟨2026, 12, 13⟩, by decide⟩ = some (.offen (tagNr 2027 3 13) (tagNr 2027 3 15)) ∧
    opferAntragRechtzeitig (argKalender .offen) .nichtVerstaendigt ⟨⟨2026, 12, 13⟩, by decide⟩ none (tagNr 2027 3 14) = .offen ∧
    opferAntragRechtzeitig (argKalender .offen) (.verstaendigung ⟨⟨2027, 1, 25⟩, by decide⟩) ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2027 2 1) = .ja ∧
    opferAntragRechtzeitig (argKalender .offen) (.verstaendigung ⟨⟨2027, 3, 8⟩, by decide⟩) ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2027 3 11) = .nein ∧
    dreimonatsgrenzeEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (some ⟨⟨2027, 3, 1⟩, by decide⟩) = .am (tagNr 2027 6 1) := by
  decide +kernel

/-- Beispiele zur Frist des Rechtsschutzbeauftragten: ohne Akt vierzehn Tage ab der Verständigung (Donnerstag, 10. Dezember 2026, Ende Donnerstag, 24. Dezember); mit Akt (Eingang Donnerstag, 17. Dezember 2026) sechs Monate, ab Eingang bis Donnerstag, 17. Juni 2027, ab Verständigung bis Donnerstag, 10. Juni 2027; die Dreimonatsgrenze gilt für ihn nicht. -/
theorem rechtsschutzbeauftragter_frist_beispiele :
    rechtsschutzbeauftragterFristEnde (argKalender .offen) .abEinlangenDesAktes ⟨⟨2026, 12, 10⟩, by decide⟩ none = .am (tagNr 2026 12 24) ∧
    rechtsschutzbeauftragterFristEnde (argKalender .offen) .abEinlangenDesAktes ⟨⟨2026, 12, 10⟩, by decide⟩ (some ⟨⟨2026, 12, 17⟩, by decide⟩) = .am (tagNr 2027 6 17) ∧
    rechtsschutzbeauftragterFristEnde (argKalender .offen) .abVerstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩ (some ⟨⟨2026, 12, 17⟩, by decide⟩) = .am (tagNr 2027 6 10) := by
  decide +kernel

/-- Beispiele zu Form, Stelle und Genehmigung: Verfahren und Gründe bezeichnet, neue Tatsachen mit vollständigem Beweisantrag (§ 55 Abs 1); fehlt das Beweisthema oder ein anderer Bestandteil, ist die Form nicht erfüllt; ohne neue Tatsachen genügt die Bezeichnung; bei der Staatsanwaltschaft eingebracht; kein Genehmigungserfordernis bei Minderjährigen. -/
theorem formalia_beispiele :
    formErfuellt true true true ⟨true, true, true, true, false⟩ = .ja ∧
    formErfuellt true true true ⟨false, true, true, true, false⟩ = .nein ∧
    formErfuellt true true false ⟨false, false, false, false, false⟩ = .ja ∧
    formErfuellt false true false ⟨true, true, true, true, true⟩ = .nein ∧
    formErfuellt true false false ⟨true, true, true, true, true⟩ = .nein ∧
    einbringungsstelle .staatsanwaltschaft = .besteht ∧
    einbringungsstelle .gericht = .nichtGeregelt ∧
    genehmigungErforderlich true = .ausgeschlossen ∧
    genehmigungErforderlich false = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 3: Hält die Staatsanwaltschaft den Antrag für berechtigt, führt sie fort und übermittelt nicht; sonst umgekehrt; die Kontrolle läuft im Ermittlungsverfahren über den Einspruch, bei der Urteilsanfechtung über das Verfolgungshindernis. -/
theorem staatsanwaltschaft_beispiele :
    staatsanwaltschaftFuehrtFort .ja = .besteht ∧
    staatsanwaltschaftFuehrtFort .nein = .ausgeschlossen ∧
    antragZuUebermitteln .nein = .besteht ∧
    antragZuUebermitteln .ja = .ausgeschlossen ∧
    staatsanwaltschaftFuehrtFort .offen = .offen ∧
    kontrolleDerFortfuehrung .ermittlungsverfahren = some .einspruchNach106 ∧
    kontrolleDerFortfuehrung .rechtsmittelverfahren = some .nichtigkeitNach281Z9litb ∧
    kontrolleDerFortfuehrung .hauptverfahren = none := by
  decide

/-- Beispiele zur Entscheidung: Ein verspäteter oder nicht berechtigter oder bereits erledigter oder formwidriger Antrag wird zurückgewiesen, ohne dass es auf den Grund ankommt; ein zulässiger mit Grund erhält Stattgabe, ohne Grund Abweisung; offene Zulässigkeit bleibt offen. -/
theorem entscheidung_antrag_beispiele :
    entscheidung .zurueckweisung .nein .ja .ja false .ja = .besteht ∧
    entscheidung .zurueckweisung .ja .nein .ja false .ja = .besteht ∧
    entscheidung .zurueckweisung .ja .ja .nein false .ja = .besteht ∧
    entscheidung .zurueckweisung .ja .ja .ja true .ja = .besteht ∧
    entscheidung .stattgabe .nein .ja .ja false .ja = .ausgeschlossen ∧
    entscheidung .stattgabe .ja .ja .ja false .ja = .besteht ∧
    entscheidung .abweisung .ja .ja .ja false .nein = .besteht ∧
    entscheidung .abweisung .ja .ja .ja false .ja = .ausgeschlossen ∧
    entscheidung .zurueckweisung .ja .ja .ja false .ja = .ausgeschlossen ∧
    entscheidung .stattgabe .offen .ja .ja false .ja = .offen := by
  decide

/-- Beispiele zum Verfahren: nichtöffentliche Sitzung; Äußerung des Beschuldigten zur Stellungnahme und zum Antrag, des Antragstellers nur zur Stellungnahme; Hinweis auf die Bezeichnungspflicht nur bei unbestimmten Gründen; Ermittlungen nur vor der Entscheidung; mündliche Verhandlung nach § 107 Abs 2 (Brücke); die Staatsanwaltschaft führt nach Stattgabe fort. -/
theorem verfahren_196_beispiele :
    entscheidungsform .nichtoeffentlicheSitzung = .besteht ∧
    entscheidungsform .oeffentlicheVerhandlung = .ausgeschlossen ∧
    aeusserungsgelegenheit .beschuldigter .stellungnahmeDerStaatsanwaltschaft = .besteht ∧
    aeusserungsgelegenheit .beschuldigter .antragAufFortfuehrung = .besteht ∧
    aeusserungsgelegenheit .antragsteller .stellungnahmeDerStaatsanwaltschaft = .besteht ∧
    aeusserungsgelegenheit .antragsteller .antragAufFortfuehrung = .nichtGeregelt ∧
    hinweisAufBezeichnungspflicht false = .besteht ∧
    hinweisAufBezeichnungspflicht true = .nichtGeregelt ∧
    ermittlungenVorEntscheidung true = .besteht ∧
    ermittlungenVorEntscheidung false = .nichtGeregelt ∧
    vorgehenNach107Abs2 .ja = .besteht ∧
    vorgehenNach107Abs2 .nein = .ausgeschlossen ∧
    staatsanwaltschaftMussFortfuehren true = .besteht ∧
    staatsanwaltschaftMussFortfuehren false = .nichtGeregelt := by
  decide

/-- Beispiele zu den Kosten: 90 Euro (9000 Cent) bei Zurück- und Abweisung, keiner bei Stattgabe, nie beim Rechtsschutzbeauftragten oder einem minderjährigen Opfer; mehrere Opfer haften zur ungeteilten Hand; eintreibbar nur, soweit der notwendige Unterhalt nicht gefährdet ist; uneinbringlich zu erklären bei anzunehmender Mittellosigkeit und Tunlichkeit. -/
theorem kosten_antrag_beispiele :
    pauschalkostenbeitragCent .zurueckweisung .opfer false = 9000 ∧
    pauschalkostenbeitragCent .abweisung .opfer false = 9000 ∧
    pauschalkostenbeitragCent .stattgabe .opfer false = 0 ∧
    pauschalkostenbeitragCent .abweisung .rechtsschutzbeauftragter false = 0 ∧
    pauschalkostenbeitragCent .zurueckweisung .opfer true = 0 ∧
    haftungDerOpfer 1 = .einzeln ∧
    haftungDerOpfer 2 = .ungeteilteHand ∧
    einzutreiben 9000 9000 0 = .nichtGeregelt ∧
    einzutreiben 9000 9000 1 = .ausgeschlossen ∧
    einzutreiben 9000 8000 1000 = .nichtGeregelt ∧
    einzutreiben 9000 8001 1000 = .ausgeschlossen ∧
    einzutreiben 9000 1 9000 = .ausgeschlossen ∧
    uneinbringlichZuErklaeren .ja true = .besteht ∧
    uneinbringlichZuErklaeren .ja false = .nichtGeregelt ∧
    uneinbringlichZuErklaeren .nein true = .nichtGeregelt := by
  decide

/-- Beispiele zum Rechtsmittel: Gegen die Entscheidung über den Antrag, den Wiedereinsetzungsbeschluss und das Unterlassen der Uneinbringlichkeitserklärung kein Rechtsmittel; gegen den Pauschalkostenbeitrag die Beschwerde, die nach § 33 Abs 2 Satz 1 an das Oberlandesgericht geht (Brücke zu `Rechtsmittelgerichte`). -/
theorem rechtsmittel_antrag_beispiele :
    rechtsmittelZulaessig .entscheidungUeberAntrag = .ausgeschlossen ∧
    rechtsmittelZulaessig .wiedereinsetzung = .ausgeschlossen ∧
    rechtsmittelZulaessig .unterlassenUneinbringlichkeitserklaerung = .ausgeschlossen ∧
    rechtsmittelZulaessig .pauschalkostenbeitrag = .besteht ∧
    Rechtsmittelgerichte.Rechtsmittelsache.gericht .beschwerdeKostenLandesgericht = .oberlandesgericht := by
  decide

end AustrianLawLean.StPO.AntragFortfuehrung
