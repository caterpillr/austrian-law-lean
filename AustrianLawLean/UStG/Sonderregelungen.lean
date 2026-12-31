import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Steuersatz

/-!
# Sonderregelungen für Drittlandsunternehmer, Einfuhr-Versandhandel und Einfuhr (§§ 25a, 25b, 26a UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 25a (`NOR40218718`), § 25b (`NOR40246176`), § 26a (`NOR40278069`).

Künftige Fassung (ab 1. Jänner 2027): § 25b `NOR40282578`.

Die drei Regelungen sind je eine Sonderregelung mit eigenem Antrags- und Erklärungsverfahren (Portal des Bundesministeriums für Finanzen). Modelliert sind die Rechenregeln: Fristen, Zeiträume, Grenzen, Wirkungsbeginn. Verweise auf § 3a, § 3 Abs 8a, § 21 und § 27 liegen in anderen Teilen des Gesetzes, die Art. 25a des Anhangs (Binnenmarkt) und die Richtlinie 2006/112/EG nur im Text.

Zitate:
* **§ 25a UStG:**
  * § 25a Abs 1 Satz 1: „Ein Unternehmer, der im Gemeinschaftsgebiet weder sein Unternehmen betreibt noch eine Betriebsstätte hat, kann auf Antrag für sonstige Leistungen an Nichtunternehmer gemäß § 3a Abs. 5 Z 3, die im Gemeinschaftsgebiet ausgeführt werden, abweichend von den allgemeinen Vorschriften, die nachstehende Sonderregelung in Anspruch nehmen, wenn dies nicht nach Abs. 10, § 25b Abs. 8 Z 1, Art. 25a Abs. 8 oder einer vergleichbaren Sperrfrist in einem anderen Mitgliedstaat ausgeschlossen ist und er in keinem anderen Mitgliedstaat der Sonderregelung gemäß Art. 358 bis 369 der Richtlinie 2006/112/EG unterliegt.“
  * § 25a Abs 1 Satz 2: „Der Antrag auf Inanspruchnahme der Sonderregelung ist über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal einzubringen.“
  * § 25a Abs 1 Satz 3: „Unterliegt ein Unternehmer in einem anderen Mitgliedstaat der Sonderregelung gemäß Art. 358 bis 369 der Richtlinie 2006/112/EG, gelten die folgenden Absätze sinngemäß.“
  * § 25a Abs 2 Satz 1: „Die Sonderregelung ist ab dem ersten Tag des auf den Antrag nach Abs. 1 folgenden Kalendervierteljahres anzuwenden.“
  * § 25a Abs 2 Satz 2: „Abweichend davon ist sie ab dem Tag der Erbringung der ersten sonstigen Leistung im Sinne des Abs. 1 anzuwenden, wenn der Unternehmer die Aufnahme der Tätigkeit spätestens am zehnten Tag des auf die erste Leistungserbringung folgenden Monates meldet.“
  * § 25a Abs 2 Satz 3: „Letzteres gilt sinngemäß auch bei einem Wechsel von der Sonderregelung gemäß Art. 25a zur Sonderregelung gemäß § 25a.“
  * § 25a Abs 3 Satz 1: „Der Unternehmer hat spätestens am letzten Tag des auf einen Erklärungszeitraum folgenden Monates eine Steuererklärung über alle in diesem Erklärungszeitraum ausgeführten steuerpflichtigen Umsätze, die unter die Sonderregelung fallen, über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal abzugeben.“
  * § 25a Abs 3 Satz 2: „Eine Steuererklärung ist auch dann abzugeben, wenn im Erklärungszeitraum keine Umsätze ausgeführt worden sind.“
  * § 25a Abs 3 Satz 3: „Die für den Erklärungszeitraum zu entrichtende Steuer ist selbst zu berechnen.“
  * § 25a Abs 3 Satz 4: „Der Erklärungszeitraum ist das Kalendervierteljahr.“
  * § 25a Abs 4 Satz 1: „In der Steuererklärung sind die unter die Sonderregelung fallenden Umsätze, die darauf anzuwendenden Steuersätze und die zu entrichtende Steuer hinsichtlich jedes Mitgliedstaates sowie die gesamte zu entrichtende Steuer anzugeben.“
  * § 25a Abs 4 Satz 2: „Weiters ist die eigens für diese Sonderregelung vom Finanzamt zu erteilende Identifikationsnummer anzugeben.“
  * § 25a Abs 5 Satz 1: „Die Beträge in der Steuererklärung sind in Euro anzugeben.“
  * § 25a Abs 5 Satz 2: „Der Unternehmer hat zur Berechnung der Steuer Werte in fremder Währung nach den Kursen umzurechnen, die für den letzten Tag des Erklärungszeitraumes von der Europäischen Zentralbank festgestellt worden sind.“
  * § 25a Abs 5 Satz 3: „Sind für diesen Tag keine Umrechnungskurse festgestellt worden, hat der Unternehmer die Steuer nach den für den nächsten Tag nach Ablauf des Erklärungszeitraumes von der Europäischen Zentralbank festgestellten Umrechnungskursen umzurechnen.“
  * § 25a Abs 6 Satz 1: „Änderungen der Bemessungsgrundlage der Umsätze gemäß Abs. 1 durch den Unternehmer sind innerhalb von drei Jahren ab dem Tag, an dem die ursprüngliche Erklärung abzugeben war, durch Aufnahme in eine spätere Erklärung vorzunehmen.“
  * § 25a Abs 6 Satz 2: „Aus der späteren Erklärung muss der Besteuerungszeitraum und der Steuerbetrag, für den die Änderungen erforderlich sind, hervorgehen.“
  * § 25a Abs 7 Satz 1: „Die Steuer ist spätestens am letzten Tag (Fälligkeitstag) des auf den Erklärungszeitraum, in dem die sonstige Leistung im Sinne des Abs. 1 ausgeführt worden ist, folgenden Monates zu entrichten.“
  * § 25a Abs 7 Satz 2: „Die Zahlung erfolgt unter Hinweis auf die zugrundeliegende Steuererklärung.“
  * § 25a Abs 8 Satz 1: „Ein Unternehmer kann die Inanspruchnahme dieser Sonderregelung beenden, unabhängig davon, ob er weiterhin sonstige Leistungen erbringt, die unter diese Sonderregelung fallen können.“
  * § 25a Abs 8 Satz 2: „Die Beendigung der Sonderregelung kann nur mit Wirkung von Beginn eines Kalendervierteljahres an erfolgen.“
  * § 25a Abs 8 Satz 3: „Sie ist spätestens fünfzehn Tage vor Ablauf des diesem vorangehenden Kalendervierteljahres über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu erklären.“
  * § 25a Abs 9 Satz 1: „In folgenden Fällen ist ein Unternehmer von der Inanspruchnahme der Sonderregelung auszuschließen:“
  * § 25a Abs 9 Z 1: „der Unternehmer teilt mit, dass er keine unter die Sonderregelung fallenden sonstigen Leistungen mehr erbringt;“
  * § 25a Abs 9 Z 2: „es werden während eines Zeitraums von acht aufeinanderfolgenden Kalendervierteljahren keine sonstigen Leistungen im Sinne des Abs. 1 erbracht;“
  * § 25a Abs 9 Z 3: „der Unternehmer erfüllt die Voraussetzungen für die Inanspruchnahme dieser Sonderregelung nicht mehr;“
  * § 25a Abs 9 Z 4: „der Unternehmer verstößt wiederholt gegen die Vorschriften dieser Sonderregelung.“
  * § 25a Abs 9 Schlussteil Satz 1: „Die Ausschlussentscheidung ist elektronisch zu übermitteln und wirkt ab dem ersten Tag des Kalendervierteljahres, das auf die Übermittlung der Ausschlussentscheidung folgt.“
  * § 25a Abs 9 Schlussteil Satz 2: „Ist der Ausschluss jedoch auf eine Verlegung des Ortes, von dem aus der Unternehmer sein Unternehmen betreibt, ins Gemeinschaftsgebiet oder auf eine Begründung einer Betriebsstätte im Gemeinschaftsgebiet zurückzuführen, so ist der Ausschluss ab dem Tag dieser Änderung wirksam.“
  * § 25a Abs 10 Satz 1: „Erfolgt ein Ausschluss gemäß Abs. 9 Z 4, kann der Unternehmer diese Sonderregelung zwei Jahre ab Wirksamkeit des Ausschlusses nicht in Anspruch nehmen.“
  * § 25a Abs 10 Satz 2: „Der Ausschluss gilt auch für die Sonderregelungen gemäß § 25b und Art. 25a.“
  * § 25a Abs 11: „Der Unternehmer hat die Beendigung seiner dieser Sonderregelung unterliegenden Tätigkeit, Änderungen, durch die er die Voraussetzungen für die Inanspruchnahme dieser Sonderregelung nicht mehr erfüllt, sowie Änderungen der im Rahmen der Sonderregelung mitgeteilten Angaben bis zum zehnten Tag des folgenden Monates über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu melden.“
  * § 25a Abs 12 Satz 1: „Die Aufzeichnungen über die nach dieser Sonderregelung getätigten Umsätze haben getrennt nach den Mitgliedstaaten zu erfolgen, in denen die Umsätze ausgeführt worden sind.“
  * § 25a Abs 12 Satz 2: „Die Aufzeichnungen sind zehn Jahre aufzubewahren und über Aufforderung der zuständigen Behörde elektronisch zur Verfügung zu stellen.“
  * § 25a Abs 13 Satz 1: „Unterlässt der Unternehmer die Einreichung der Steuererklärung pflichtwidrig oder erweist sich die Steuererklärung als unvollständig oder die Selbstberechnung als unrichtig, so hat das Finanzamt die Steuer festzusetzen, soweit es sich um im Inland ausgeführte Umsätze im Sinne des Abs. 1 handelt.“
  * § 25a Abs 13 Satz 2: „Die festgesetzte Steuer hat den im Abs. 7 genannten Fälligkeitstag.“
  * § 25a Abs 14: „Die Steuerschuld für im Inland ausgeführte Umsätze gemäß Abs. 1 entsteht in dem Zeitpunkt, in dem die sonstigen Leistungen ausgeführt werden.“
  * § 25a Abs 15: „Für im Inland ausgeführte Umsätze gemäß Abs. 1 sind § 19 Abs. 1 zweiter Satz, § 21 Abs. 1 bis 6 und § 27 Abs. 7 zweiter Satz nicht anzuwenden.“
* **§ 25b UStG:**
  * § 25b Abs 1 Satz 1: „Unternehmer gemäß Z 1 können für Einfuhr-Versandhandel gemäß § 3 Abs. 8a, bei dem der Einzelwert der Waren je Sendung 150 Euro nicht übersteigt, auf Antrag, abweichend von den allgemeinen Vorschriften, die nachstehende Sonderregelung in Anspruch nehmen, wenn dies nicht nach Abs. 8, § 25a Abs. 10, Art. 25a Abs. 10 oder einer vergleichbaren Sperrfrist in einem anderen Mitgliedstaat ausgeschlossen ist.“
  * § 25b Abs 1 Satz 2: „Diese Bestimmung gilt nicht für verbrauchsteuerpflichtige Waren.“
  * § 25b Abs 1 Satz 3: „Der Antrag ist über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal einzureichen.“
  * § 25b Abs 1 Z 1 Satz 1: „Folgende Unternehmer können die Sonderregelung in Anspruch nehmen:“
  * § 25b Abs 1 Z 1 lit a: „Unternehmer im Sinne des Art. 25a Abs. 1 Z 1 lit. a bis c;“
  * § 25b Abs 1 Z 1 lit b: „andere Unternehmer, die ihr Unternehmen in einem Drittland betreiben, mit dem die Europäische Union ein Abkommen über gegenseitige Amtshilfe geschlossen hat, dessen Anwendungsbereich der Richtlinie 2010/24/EU und der Verordnung (EU) Nr. 904/2010 ähnelt, wenn die Gegenstände aus diesem Land ins Inland gelangen;“
  * § 25b Abs 1 Z 1 lit c: „Unternehmer, die von einem Vertreter gemäß Z 2 vertreten werden.“
  * § 25b Abs 1 Z 1 idF BGBl. I Nr. 129/2026, für Umsätze nach dem 31. Dezember 2026 (§ 28 Abs 72 Z 1): lit a erhält den Zusatz „, die die Kleinunternehmerregelung gemäß § 6 Abs. 1 Z 27 nicht in Anspruch nehmen“, lit c den Zusatz „und weder die Kleinunternehmerregelung gemäß § 6 Abs. 1 Z 27 noch eine vergleichbare Sonderregelung in einem anderen Mitgliedstaat in Anspruch nehmen“.
  * § 25b Abs 1 Z 2 Satz 1: „Ein Vertreter im Sinne der Z 1 lit. c ist ein Unternehmer im Sinne des Art. 25a Abs. 1 Z 1 lit. a bis c, der von einem anderen Unternehmer für Einfuhr-Versandhandel als Steuerschuldner und zur Erfüllung der Verpflichtungen gemäß dieser Sonderregelung im Namen und für Rechnung des anderen Unternehmers benannt wird, wenn dies nicht nach Abs. 8 Z 2 oder einer vergleichbaren Sperrfrist in einem anderen Mitgliedstaat ausgeschlossen ist.“
  * § 25b Abs 1 Z 2 Satz 2: „Zudem muss der Vertreter die Voraussetzungen im Sinne des § 27 Abs. 8 erfüllen, wobei hinsichtlich § 27 Abs. 8 zweiter Satz eine Betriebsstätte im Inland ausreichend ist.“
  * § 25b Abs 2 Satz 1: „Liegen die Voraussetzungen nach Abs. 1 vor, ist dem Unternehmer eine Identifikationsnummer für die Ausübung dieser Sonderregelung zu erteilen.“
  * § 25b Abs 2 Satz 2: „Die Sonderregelung ist ab dem Tag der Erteilung dieser Nummer anwendbar.“
  * § 25b Abs 3 Satz 1: „Der Unternehmer oder sein Vertreter hat spätestens am letzten Tag des auf einen Erklärungszeitraum folgenden Monates eine Steuererklärung über alle Umsätze, die unter die Sonderregelung fallen und für die im Erklärungszeitraum die Zahlung angenommen wurde, über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal abzugeben.“
  * § 25b Abs 3 Satz 2: „Eine Steuererklärung ist auch dann abzugeben, wenn im Erklärungszeitraum keine Umsätze ausgeführt worden sind.“
  * § 25b Abs 3 Satz 3: „Der Erklärungszeitraum ist der Kalendermonat.“
  * § 25b Abs 4 Satz 1: „In der Steuererklärung sind anzugeben:“
  * § 25b Abs 4 Z 1: „Die nach Abs. 2 erteilte Identifikationsnummer für die Ausübung dieser Sonderregelung;“
  * § 25b Abs 4 Z 2: „für jeden Mitgliedstaat die Summe der steuerpflichtigen Umsätze, die unter die Sonderregelung fallen und für die im Erklärungszeitraum die Zahlung angenommen wurde, und die darauf entfallende Steuer, aufgegliedert nach Steuersätzen;“
  * § 25b Abs 5 Satz 1: „Die Beträge in der Steuererklärung sind in Euro anzugeben.“
  * § 25b Abs 5 Satz 2: „Der Unternehmer hat zur Berechnung der Steuer Werte in fremder Währung nach den Kursen umzurechnen, die für den letzten Tag des Erklärungszeitraumes von der Europäischen Zentralbank festgestellt worden sind.“
  * § 25b Abs 5 Satz 3: „Sind für diesen Tag keine Umrechnungskurse festgestellt worden, hat der Unternehmer die Steuer nach den für den nächsten Tag nach Ablauf des Erklärungszeitraumes von der Europäischen Zentralbank festgestellten Umrechnungskursen umzurechnen.“
  * § 25b Abs 6 Satz 1: „Ein Unternehmer kann die Inanspruchnahme dieser Sonderregelung beenden, unabhängig davon, ob er weiterhin Umsätze ausführt, die unter diese Sonderregelung fallen können.“
  * § 25b Abs 6 Satz 2: „Die Beendigung der Sonderregelung kann nur mit Wirkung von Beginn eines Kalendermonates an erfolgen.“
  * § 25b Abs 6 Satz 3: „Sie ist spätestens fünfzehn Tage vor Ablauf des diesem vorangehenden Kalendermonates über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu erklären.“
  * § 25b Abs 6 Satz 4: „Die nach Abs. 2 erteilte Identifikationsnummer für die Ausübung dieser Sonderregelung bleibt bis zu zwei Monate nach Wirksamkeit der Beendigung gültig, wenn dies für die Einfuhr von Gegenständen notwendig ist, die vor Wirksamkeit der Beendigung geliefert wurden.“
  * § 25b Abs 7 Z 1 Satz 1: „In folgenden Fällen ist ein Unternehmer von der Inanspruchnahme der Sonderregelung auszuschließen:“
  * § 25b Abs 7 Z 1 lit a: „der Unternehmer teilt mit, dass er keine unter die Sonderregelung fallenden Umsätze mehr ausführt;“
  * § 25b Abs 7 Z 1 lit b: „es werden während eines Zeitraums von 24 aufeinanderfolgenden Kalendermonaten keine Umsätze im Sinne des Abs. 1 erbracht;“
  * § 25b Abs 7 Z 1 lit c: „der Unternehmer erfüllt die Voraussetzungen für die Inanspruchnahme dieser Sonderregelung nicht mehr;“
  * § 25b Abs 7 Z 1 lit d: „der Unternehmer verstößt wiederholt gegen die Vorschriften dieser Sonderregelung.“
  * § 25b Abs 7 Z 1 Schlussteil Satz 1: „Die Ausschlussentscheidung ist elektronisch zu übermitteln und wirkt ab dem ersten Tag des Kalendermonates, das auf die Übermittlung der Ausschlussentscheidung folgt.“
  * § 25b Abs 7 Z 1 Schlussteil Satz 2: „Ist der Ausschluss jedoch auf eine Änderung des Ortes, von dem aus der Unternehmer sein Unternehmen betreibt oder auf eine Änderung des Ortes der Betriebsstätte zurückzuführen, ist der Ausschluss ab dem Tag dieser Änderung wirksam.“
  * § 25b Abs 7 Z 1 Schlussteil Satz 3: „Ein Ausschluss gemäß lit. d wirkt ab dem Tag, der auf den Tag folgt, an dem die Entscheidung über den Ausschluss dem Steuerpflichtigen elektronisch übermittelt wurde. Abs. 6 letzter Satz gilt sinngemäß, wenn kein Ausschluss gemäß lit. d vorliegt.“
  * § 25b Abs 7 Z 2 Satz 1: „In folgenden Fällen ist dem Vertreter gemäß Abs. 1 Z 2 das Recht zu entziehen, andere Unternehmer im Rahmen dieser Sonderregelung zu vertreten:“
  * § 25b Abs 7 Z 2 lit a: „der Vertreter war während eines Zeitraums von sechs aufeinanderfolgenden Kalendermonaten nicht als Vertreter im Auftrag eines diese Sonderregelung in Anspruch nehmenden Steuerpflichtigen tätig;“
  * § 25b Abs 7 Z 2 lit b: „der Vertreter erfüllt die Voraussetzungen für ein Tätigwerden als Vertreter nicht mehr;“
  * § 25b Abs 7 Z 2 lit c: „der Vertreter verstößt wiederholt gegen die Vorschriften dieser Sonderregelung.“
  * § 25b Abs 7 Z 2 Schlussteil Satz 1: „Die Entscheidung über den Entzug des Rechts, andere Unternehmer im Rahmen dieser Sonderregelung zu vertreten, ist dem Vertreter und den Personen, die er vertritt elektronisch zu übermitteln und wirkt ab dem ersten Tag des Kalendermonates, das auf die Übermittlung der Entzugsentscheidung folgt.“
  * § 25b Abs 7 Z 2 Schlussteil Satz 2: „Ist der Entzug des Vertretungsrechts jedoch auf eine Änderung des Ortes, von dem aus der Unternehmer sein Unternehmen betreibt oder auf eine Änderung des Ortes der Betriebsstätte zurückzuführen, ist der Ausschluss ab dem Tag dieser Änderung wirksam.“
  * § 25b Abs 7 Z 2 Schlussteil Satz 3: „Ein Entzug des Vertretungsrechts gemäß lit. c wirkt ab dem Tag, der auf den Tag folgt, an dem die Entscheidung elektronisch übermittelt wurde.“
  * § 25b Abs 8 Z 1 Satz 1: „Erfolgt ein Ausschluss gemäß Abs. 7 Z 1 lit. d, kann der Unternehmer diese Sonderregelung zwei Jahre ab Wirksamkeit des Ausschlusses nicht in Anspruch nehmen.“
  * § 25b Abs 8 Z 1 Satz 2: „Der Ausschluss gilt auch für die Sonderregelungen gemäß § 25a und Art. 25a.“
  * § 25b Abs 8 Z 2: „Erfolgt ein Entzug des Vertretungsrechts gemäß Abs. 7 Z 2 lit. c, kann der Unternehmer für zwei Jahre nach dem Monat, in dem der Entzug wirksam wurde, nicht mehr als Vertreter im Sinne von Abs. 1 tätig werden.“
  * § 25b Abs 9: „Der Unternehmer oder sein Vertreter hat die Beendigung seiner dieser Sonderregelung unterliegenden Tätigkeit, Änderungen, durch die er die Voraussetzungen für die Inanspruchnahme dieser Sonderregelung nicht mehr erfüllt, sowie Änderungen der im Rahmen der Sonderregelung mitgeteilten Angaben bis zum zehnten Tag des folgenden Monates über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu melden.“
  * § 25b Abs 10 Satz 1: „Die Aufzeichnungen über die nach dieser Sonderregelung getätigten Umsätze haben getrennt nach den Mitgliedstaaten zu erfolgen, in denen die Umsätze ausgeführt worden sind.“
  * § 25b Abs 10 Satz 2: „Die Aufzeichnungen sind zehn Jahre aufzubewahren und über Aufforderung der zuständigen Behörde vom Unternehmer oder seinem Vertreter elektronisch zur Verfügung zu stellen.“
  * § 25b Abs 11: „Die Abs. 2 bis 10 sind für die im Inland ausgeführten, der Sonderregelung unterliegenden steuerpflichtigen Umsätze sinngemäß anzuwenden, wenn der Unternehmer in einem anderen Mitgliedstaat der Sonderregelung gemäß Art. 369l bis 369x der Richtlinie 2006/112/EG unterliegt.“
  * § 25b Abs 12 Satz 1: „Änderungen der Bemessungsgrundlage von Umsätzen gemäß Abs. 11 durch den Unternehmer oder seinen Vertreter sind innerhalb von drei Jahren ab dem Tag, an dem die ursprüngliche Erklärung abzugeben war, in eine spätere Erklärung aufzunehmen.“
  * § 25b Abs 12 Satz 2: „Dabei ist auf den Steuerzeitraum und den Steuerbetrag, für den Änderungen erforderlich sind, zu verweisen.“
  * § 25b Abs 13 Satz 1: „Die Steuerschuld für Umsätze gemäß Abs. 11 entsteht im Zeitpunkt, in dem die Zahlung angenommen wird.“
  * § 25b Abs 13 Satz 2: „Die Steuer ist spätestens am letzten Tag (Fälligkeitstag) des folgenden Monates zu entrichten.“
  * § 25b Abs 13 Satz 3: „Für diese Umsätze ist § 21 Abs. 1 bis 6 nicht anzuwenden.“
  * § 25b Abs 14 Satz 1: „Unterlässt der Unternehmer oder sein Vertreter die Einreichung der Steuererklärung pflichtwidrig oder erweist sich die Steuererklärung als unvollständig oder die Selbstberechnung als unrichtig, hat das Finanzamt die Steuer für Umsätze im Sinne des Abs. 11 festzusetzen.“
  * § 25b Abs 14 Satz 2: „Die festgesetzte Steuer hat den im Abs. 13 genannten Fälligkeitstag.“
  * § 25b Abs 15: „Ein Unternehmer, der Umsätze erbringt, die einer Sonderregelung gemäß Art. 369l bis 369x der Richtlinie 2006/112/EG im Inland oder in einem anderen Mitgliedstaat unterliegen, und der nicht verpflichtet ist, gemäß § 21 Abs. 4 eine Steuererklärung abzugeben, hat den mit diesen Umsätzen in Zusammenhang stehenden Vorsteuerabzug unter Anwendung des § 21 Abs. 9 vorzunehmen, unabhängig davon, ob es sich um einen im Inland ansässigen Unternehmer handelt.“
* **§ 26a UStG:**
  * § 26a Abs 1 Satz 1: „Für die Einfuhr von Waren, deren Einzelwert je Sendung 150 Euro nicht übersteigt, kann die Person, die die Gegenstände im Namen der Person, für die die Gegenstände bestimmt sind, im Inland dem Zoll gestellt, die nachstehende Sonderregelung in Anspruch nehmen.“
  * § 26a Abs 1 Satz 2: „Dies gilt nicht bei verbrauchsteuerpflichtigen Waren oder wenn die Sonderregelung gemäß § 25b in Anspruch genommen wird.“
  * § 26a Abs 2 Satz 1: „Für die Zwecke dieser Sonderregelung ist“
  * § 26a Abs 2 lit a: „Steuerschuldner: die Person, für die die Gegenstände bestimmt sind;“
  * § 26a Abs 2 lit b: „Abfuhrverpflichteter: die Person, die die Gegenstände dem Zoll gestellt.“
  * § 26a Abs 3: „Der Abfuhrverpflichtete hat geeignete Maßnahmen zu ergreifen, um sicherzustellen, dass der richtige Steuerbetrag entrichtet wird.“
  * § 26a Abs 4: „§ 10 Abs. 1a bis 4 findet für Einfuhren von Gegenständen im Rahmen dieser Sonderregelung keine Anwendung.“
  * § 26a Abs 5 Satz 1: „Der Abfuhrverpflichtete hat die Steuer monatlich auf elektronischem Weg zu erklären.“
  * § 26a Abs 5 Satz 2: „Aus der Erklärung muss der Gesamtbetrag der während des betreffenden Monates unter Anwendung dieser Sonderregelung erhobenen Mehrwertsteuer hervorgehen.“
  * § 26a Abs 5 Satz 3: „Die Summe der einzelnen Zollanmeldungen des betreffenden Monates für die unter diese Sonderregelung fallenden Einfuhren gilt als monatliche Erklärung im Sinne dieser Bestimmung.“
  * § 26a Abs 5 Satz 4: „Die Steuer ist spätestens am 15. des Folgemonates zu entrichten.“
  * § 26a Abs 6 Satz 1: „Der Abfuhrverpflichtete führt Aufzeichnungen über die Geschäftsvorgänge im Rahmen dieser Sonderregelung.“
  * § 26a Abs 6 Satz 2: „Diese Aufzeichnungen müssen so ausführlich sein, dass festgestellt werden kann, ob die erklärte Steuer korrekt ist.“
  * § 26a Abs 6 Satz 3: „Sie sind sieben Jahre lang aufzubewahren und über Aufforderung der zuständigen Behörde elektronisch zur Verfügung zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 25a, § 25b und § 26a (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 25a Abs 8 Satz 3 und § 25b Abs 6 Satz 3: „spätestens fünfzehn Tage vor Ablauf des diesem vorangehenden Kalendervierteljahres“ (Kalendermonates). Ob der Tag des Ablaufs der letzte Tag der Vorperiode oder der Beginn des Wirkungstags ist, sagt der Text nicht; zwei Lesarten liegen einen Tag auseinander (`Sonderregelungen.lesarten_beendigung_ein_tag`).
* § 25a Abs 10 und § 25b Abs 8 Z 1: „zwei Jahre ab Wirksamkeit“: ob der zweite Jahrestag noch gesperrt ist, sagt der Text nicht; das Modell lässt die Sperre mit dem Tag vor dem zweiten Jahrestag enden (`Sonderregelungen.sperre_beidseitig`).
* § 25a Abs 6 und § 25b Abs 12: „innerhalb von drei Jahren ab dem Tag“: ob der Tag drei Jahre danach noch zählt, ist offen; das Modell zählt ihn mit (`Sonderregelungen.aenderung_beidseitig`).
* § 25a Abs 9 Schlussteil und § 25b Abs 7 Z 1: Beim Ausschluss wegen wiederholten Verstoßes wirkt der Ausschluss nach § 25b ab dem Tag nach der Übermittlung, nach § 25a nach dem Wortlaut erst ab dem Vierteljahr danach; das Modell folgt je dem Wortlaut (`Sonderregelungen.ausschluss_wirkung_beispiele`).
* § 25b Abs 13 Satz 2: Der Fälligkeitstag knüpft an den „folgenden Monat“ der Zahlungsannahme an; bei einem Monat als Erklärungszeitraum fällt das mit der Frist des Abs 3 zusammen.
* § 25b Abs 6 Satz 4 und Abs 7 Z 1 Schlussteil Satz 3: „wenn dies für die Einfuhr von Gegenständen notwendig ist“ ist eine Wertung; das Modell führt sie als Eingabe mit `.offen` ohne Angabe (`Sonderregelungen.nummer_gueltigkeit_faelle`, `Sonderregelungen.nummer_nach_ausschluss_faelle`). Die sinngemäße Anwendung nach einem Ausschluss ohne lit d ist als `Sonderregelungen.nummerNachAusschluss` modelliert.
* § 26a Abs 4: Der Satz nach Abs 1 (20 %) wird nicht genannt, folgt aber daraus, dass § 10 Abs 1a bis 4 nicht gilt (`Sonderregelungen.satz26a_kein_ermaessigter`).

## Befunde

* **Nullerklärung, Festsetzung, Steuerschuld und Beginn (`Sonderregelungen.nullerklaerung_noetig`, `Sonderregelungen.festsetzung_gruende`, `Sonderregelungen.steuerschuld_beidseitig`, `Sonderregelungen.anwendbar_beidseitig`, `Sonderregelungen.monatserklaerung_summe`):** Die Erklärungspflicht hängt nicht von den Umsätzen ab; die festgesetzte Steuer hat dieselbe Frist wie die Erklärung.
* **Die Erklärung ist am letzten Tag des Folgemonats fällig (`Sonderregelungen.frist_quartal_beidseitig`, `Sonderregelungen.rechtzeitig_beidseitig`),** beim Vierteljahr vom 31. Jänner des Folgejahres im vierten Quartal.
* **Beginn der Sonderregelung (`Sonderregelungen.beginn_regel`, `Sonderregelungen.beginn_abweichung_beidseitig`):** Regel: erster Tag des nächsten Vierteljahres; wer die erste Leistung bis zum 10. des Folgemonats meldet, beginnt am Tag der Leistung.
* **Beendigung (`Sonderregelungen.beendigung_beidseitig`):** nur zum Beginn einer Periode und mit Erklärung bis fünfzehn Tage vor Ablauf der vorangehenden.
* **Ausschluss (`Sonderregelungen.ohne_umsaetze_beidseitig`):** acht Vierteljahre bzw. 24 Monate ohne Leistungen, sechs Monate Untätigkeit des Vertreters (`Sonderregelungen.untaetigkeit_beidseitig`).
* **Sperre nach wiederholtem Verstoß (`Sonderregelungen.sperre_beidseitig`, `Sonderregelungen.vertretersperre_beispiel`):** zwei Jahre.
* **150 Euro je Sendung (`Sonderregelungen.sendung_beidseitig`);** beide Sonderregelungen für dieselbe Einfuhr schließen einander aus (`Sonderregelungen.nicht_beide_sonderregelungen`).
* **Fälligkeit der Einfuhrregelung (`Sonderregelungen.faelligkeit26a_beispiele`):** am 15. des Folgemonats.

**Annahmen:** Beträge in ganzen Cent, Tage als Kalenderdaten (`Datum`). Die Fristen sind rechnerische Tage ohne Verschiebung auf einen Werktag (die Bestimmungen nennen keine). Erste Lesart der Fünfzehn-Tage-Frist: Ablauf der Vorperiode = ihr letzter Tag. Die Sperre endet am Tag vor dem zweiten Jahrestag. Die Zahl der Jahre der Aufbewahrung (10 bzw. 7) ist festgehalten, ihr Beginn offen.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 221 Mutanten, 205 gültig, 205 getötet, 0 überlebt, 16 ungültig. Ohne gültigen Mutanten sind `Sonderregelungen.monatsletzter` und `Sonderregelungen.satz26a` (Konstante); der Satz `Sonderregelungen.satz26a_kein_ermaessigter` ohne brechenden Mutanten hängt daran. Eigene Mutanten: `satz26a` mit `.zehn` statt `.normal`: Satz bricht; `monatsletzter` mit festem Tag 30 statt `Datum.tageImMonat`: 2 Fehler.

## Nicht modelliert

* @nicht-modelliert p25a/abs1/satz1: Antragsvoraussetzungen (Unternehmer ohne Sitz im Gemeinschaftsgebiet, Leistungen nach § 3a Abs 5 Z 3, Sperrfristen anderer Mitgliedstaaten); verweist auf § 3a und Unionsrecht, nicht modelliert.
* @nicht-modelliert p25a/abs1/satz2: Antrag über das Portal des Bundesministeriums für Finanzen: Form ohne Rechenregel.
* @nicht-modelliert p25a/abs1/satz3: Sinngemäße Anwendung bei Unterwerfung unter die Sonderregelung eines anderen Mitgliedstaats; Verweisung ohne eigene Rechenregel.
* @nicht-modelliert p25a/abs3/satz2: Pflicht zur Nullerklärung ohne Zahl oder Frist über die des Satzes 1 hinaus.
* @nicht-modelliert p25a/abs3/satz3: Selbstberechnung der Steuer: Pflicht ohne eigene Rechenregel (die Steuer folgt aus den §§ 4 bis 10).
* @nicht-modelliert p25a/abs4: Inhalt der Steuererklärung (Umsätze, Steuersätze, Steuer je Mitgliedstaat, Identifikationsnummer): Formvorschrift ohne Rechenregel.
* @nicht-modelliert p25a/abs5/satz1: Beträge in Euro: Formvorschrift.
* @nicht-modelliert p25a/abs6/satz2: Inhalt der berichtigenden Erklärung (Besteuerungszeitraum und Steuerbetrag): Formvorschrift.
* @nicht-modelliert p25a/abs7/satz2: Zahlung unter Hinweis auf die Steuererklärung: Formvorschrift.
* @nicht-modelliert p25a/abs12/satz1: Getrennte Aufzeichnungen nach Mitgliedstaaten: Formvorschrift ohne Zahl oder Frist.
* @nicht-modelliert p25a/abs13: Festsetzung durch das Finanzamt bei Unterlassung oder Unrichtigkeit: Verfahrensnorm; der Fälligkeitstag ist der des Abs 7 (siehe `Sonderregelungen.erklaerungsfrist`).
* @nicht-modelliert p25a/abs14: Entstehung der Steuerschuld im Zeitpunkt der Leistung: Eingabe gleich Ergebnis, keine Rechenregel.
* @nicht-modelliert p25a/abs15: Ausschluss anderer Vorschriften (§ 19 Abs 1 zweiter Satz, § 21 Abs 1 bis 6, § 27 Abs 7 zweiter Satz): Verweisung ohne eigene Rechenregel.
* @nicht-modelliert p25b/abs1/satz3: Antrag über das Portal des Bundesministeriums für Finanzen: Form ohne Rechenregel.
* @nicht-modelliert p25b/abs1/z1: Kreis der Unternehmer, die die Sonderregelung in Anspruch nehmen können (Verweis auf Art. 25a des Anhangs, Drittländer mit Amtshilfeabkommen, Vertreter): Verweisungen auf andere Teile des Gesetzes und Unionsrecht.
* @nicht-modelliert p25b/abs1/z2: Begriff des Vertreters (Verweis auf Art. 25a des Anhangs und § 27 Abs 8, Sperrfristen): Verweisung ohne eigene Rechenregel.
* @nicht-modelliert p25b/abs2/satz1: Pflicht zur Erteilung der Identifikationsnummer, wenn die Voraussetzungen des Abs 1 vorliegen: Verwaltungsakt; die Voraussetzungen stehen in Abs 1 (siehe dort), die Erteilung selbst hat keine Rechenregel.
* @nicht-modelliert p25b/abs3/satz2: Pflicht zur Nullerklärung ohne Zahl oder Frist über die des Satzes 1 hinaus.
* @nicht-modelliert p25b/abs4: Inhalt der Steuererklärung (Identifikationsnummer, Umsätze je Mitgliedstaat nach Steuersätzen): Formvorschrift ohne Rechenregel.
* @nicht-modelliert p25b/abs5/satz1: Beträge in Euro: Formvorschrift.
* @nicht-modelliert p25b/abs10/satz1: Getrennte Aufzeichnungen nach Mitgliedstaaten: Formvorschrift ohne Zahl oder Frist.
* @nicht-modelliert p25b/abs11: Sinngemäße Anwendung der Abs 2 bis 10 bei Sonderregelungen anderer Mitgliedstaaten: Verweisung ohne eigene Rechenregel.
* @nicht-modelliert p25b/abs12/satz2: Inhalt der berichtigenden Erklärung (Steuerzeitraum und Steuerbetrag): Formvorschrift.
* @nicht-modelliert p25b/abs13/satz1: Entstehung der Steuerschuld im Zeitpunkt der Zahlungsannahme: Eingabe gleich Ergebnis, keine Rechenregel.
* @nicht-modelliert p25b/abs13/satz3: Ausschluss des § 21 Abs 1 bis 6: Verweisung ohne eigene Rechenregel.
* @nicht-modelliert p25b/abs14: Festsetzung durch das Finanzamt bei Unterlassung oder Unrichtigkeit: Verfahrensnorm; der Fälligkeitstag ist der des Abs 13 (siehe `Sonderregelungen.erklaerungsfrist`).
* @nicht-modelliert p25b/abs15: Vorsteuerabzug nach § 21 Abs 9 bei Umsätzen unter einer Sonderregelung: Verweisung auf § 21 (anderes Paket).
* @nicht-modelliert p26a/abs2: Begriffsbestimmung (Steuerschuldner: die Person, für die die Gegenstände bestimmt sind; Abfuhrverpflichteter: die Person, die sie dem Zoll gestellt): Rollenbestimmung ohne Rechenregel.
* @nicht-modelliert p26a/abs3: Pflicht zu „geeigneten Maßnahmen“: unbestimmter Rechtsbegriff ohne Zahl oder Frist.
* @nicht-modelliert p26a/abs5/satz1: Monatliche elektronische Erklärung: Formvorschrift; die Frist zur Entrichtung steht in Satz 4.
* @nicht-modelliert p26a/abs5/satz2: Inhalt der Erklärung (Gesamtbetrag der Mehrwertsteuer des Monats): Formvorschrift.
* @nicht-modelliert p26a/abs5/satz3: Die Summe der Zollanmeldungen des Monats gilt als Erklärung: Fiktion ohne Rechenregel.
* @nicht-modelliert p26a/abs6/satz1: Pflicht zur Führung von Aufzeichnungen: ohne Zahl oder Frist.
* @nicht-modelliert p26a/abs6/satz2: Aufzeichnungen so ausführlich, dass die Richtigkeit der Steuer festgestellt werden kann: unbestimmter Rechtsbegriff.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25a, 25b, 26a UStG 1994 | `frist_quartal_beidseitig`, `beendigung_beidseitig`, `lesarten_beendigung_ein_tag`, `sperre_beidseitig`, `sendung_beidseitig`, `nicht_beide_sonderregelungen`

namespace AustrianLawLean.UStG.Sonderregelungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Steuersatz

/-! ## Gemeinsame Rechenbausteine der Fristen -/

/-- Der Erklärungszeitraum: § 25a Abs 3 Satz 4 nennt das Kalendervierteljahr, § 25b Abs 3 Satz 3 den Kalendermonat. -/
inductive Periode where
  /-- Kalendervierteljahr (§ 25a). -/
  | quartal
  /-- Kalendermonat (§ 25b). -/
  | monat
  deriving DecidableEq, Repr

/-- Der letzte Tag des Monats `m` im Jahr `j`. -/
def monatsletzter (j m : Nat) : Datum := ⟨j, m, Datum.tageImMonat j m⟩

/-- Der letzte Tag des Monats, der auf den Monat `m` des Jahres `j` folgt. -/
def folgemonatsletzter (j m : Nat) : Datum :=
  if m = 12 then monatsletzter (j + 1) 1 else monatsletzter j (m + 1)

/-- Der zehnte Tag des Monats, der auf den Monat des Datums `d` folgt. -/
def zehnterFolgemonat (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 10⟩ else ⟨d.jahr, d.monat + 1, 10⟩

/-- Der erste Tag der Periode, die auf die Periode des Datums `d` folgt. -/
def periodenbeginnNach (p : Periode) (d : Datum) : Datum :=
  match p with
  | .monat => if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩
  | .quartal => if 10 ≤ d.monat then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, 3 * ((d.monat - 1) / 3 + 1) + 1, 1⟩

/-- Ob `d` der erste Tag einer Periode ist. -/
def istPeriodenbeginn (p : Periode) (d : Datum) : Bool :=
  d.tag == 1 && (match p with | .monat => true | .quartal => d.monat % 3 == 1)

/-- Das Ende des Erklärungszeitraums: der letzte Tag der Periode Nummer `n` (Monat 1 bis 12 bzw. Quartal 1 bis 4) im Jahr `j`. -/
def periodenende (p : Periode) (j n : Nat) : Datum :=
  match p with
  | .monat => monatsletzter j n
  | .quartal => monatsletzter j (3 * n)

/-- Die Frist zur Abgabe der Steuererklärung und zugleich der Fälligkeitstag: der letzte Tag des Monats, der auf den
    Erklärungszeitraum folgt (§ 25a Abs 3 Satz 1 und Abs 7 Satz 1, § 25b Abs 3 Satz 1 und Abs 13 Satz 2).
    Die festgesetzte Steuer hat denselben Fälligkeitstag (§ 25a Abs 13 Satz 2, § 25b Abs 14 Satz 2).
    @key p25a/abs3/satz1, p25a/abs3/satz4, p25a/abs7/satz1, p25b/abs3/satz1, p25b/abs3/satz3, p25b/abs13/satz2, p25a/abs13/satz2, p25b/abs14/satz2 -/
def erklaerungsfrist (p : Periode) (j n : Nat) : Datum :=
  let e := periodenende p j n
  folgemonatsletzter e.jahr e.monat

theorem frist_quartal_beidseitig :
    erklaerungsfrist .quartal 2026 1 = ⟨2026, 4, 30⟩ ∧ erklaerungsfrist .quartal 2026 4 = ⟨2027, 1, 31⟩ ∧
      erklaerungsfrist .monat 2026 12 = ⟨2027, 1, 31⟩ ∧ erklaerungsfrist .monat 2028 1 = ⟨2028, 2, 29⟩ := by
  decide

/-- Eine Steuererklärung ist rechtzeitig, wenn sie spätestens am Fristende abgegeben wird. -/
def erklaerungRechtzeitig (p : Periode) (j n : Nat) (abgabe : Datum) : Bool :=
  Datum.le abgabe (erklaerungsfrist p j n)

theorem rechtzeitig_beidseitig :
    erklaerungRechtzeitig .quartal 2026 3 ⟨2026, 10, 31⟩ = true ∧
      erklaerungRechtzeitig .quartal 2026 3 ⟨2026, 11, 1⟩ = false := by
  decide

/-- § 25a Abs 3 Satz 2 und § 25b Abs 3 Satz 2: Wer die Sonderregelung in Anspruch nimmt, muss eine Steuererklärung auch dann abgeben, wenn im
    Erklärungszeitraum keine Umsätze ausgeführt worden sind. Die Zahl der Umsätze ist daher ohne Einfluss (absichtlich unbenutzter Parameter,
    siehe `Sonderregelungen.nullerklaerung_noetig`).
    @key p25a/abs3/satz2, p25b/abs3/satz2 -/
def erklaerungspflichtig (inAnspruchGenommen : Bool) (_umsaetze : Nat) : Bool := inAnspruchGenommen

theorem nullerklaerung_noetig (n : Nat) :
    erklaerungspflichtig true 0 = true ∧ erklaerungspflichtig true n = true ∧ erklaerungspflichtig false n = false := by
  simp [erklaerungspflichtig]

/-- § 25a Abs 13 Satz 1 und § 25b Abs 14 Satz 1: Das Finanzamt hat die Steuer festzusetzen, wenn der Unternehmer (oder sein Vertreter) die
    Steuererklärung pflichtwidrig nicht einreicht, sie unvollständig ist oder die Selbstberechnung unrichtig ist. Den Fälligkeitstag der
    festgesetzten Steuer gibt `Sonderregelungen.erklaerungsfrist`.
    @key p25a/abs13/satz1, p25b/abs14/satz1 -/
def festsetzungNoetig (unterlassen unvollstaendig unrichtig : Bool) : Bool := unterlassen || unvollstaendig || unrichtig

theorem festsetzung_gruende :
    festsetzungNoetig true false false = true ∧ festsetzungNoetig false true false = true ∧ festsetzungNoetig false false true = true ∧
      festsetzungNoetig false false false = false := by
  decide

theorem festsetzung_faellig_wie_erklaerung : erklaerungsfrist .quartal 2026 4 = ⟨2027, 1, 31⟩ := by decide

/-- § 25a Abs 14 (Zeitpunkt der Leistung) und § 25b Abs 13 Satz 1 (Zeitpunkt der Zahlungsannahme): Die Steuerschuld ist entstanden, sobald
    der maßgebende Zeitpunkt erreicht ist.
    @key p25a/abs14, p25b/abs13/satz1 -/
def steuerschuldEntstanden (zeitpunkt heute : Datum) : Bool := Datum.le zeitpunkt heute

theorem steuerschuld_beidseitig :
    steuerschuldEntstanden ⟨2026, 11, 20⟩ ⟨2026, 11, 19⟩ = false ∧ steuerschuldEntstanden ⟨2026, 11, 20⟩ ⟨2026, 11, 20⟩ = true := by
  decide

/-- § 25b Abs 2 Satz 2: Die Sonderregelung ist ab dem Tag der Erteilung der Identifikationsnummer anwendbar.
    @key p25b/abs2/satz2 -/
def sonderregelungAnwendbar (erteilung heute : Datum) : Bool := Datum.le erteilung heute

theorem anwendbar_beidseitig :
    sonderregelungAnwendbar ⟨2026, 11, 20⟩ ⟨2026, 11, 19⟩ = false ∧ sonderregelungAnwendbar ⟨2026, 11, 20⟩ ⟨2026, 11, 20⟩ = true := by
  decide

/-! ## Beginn der Sonderregelung (§ 25a Abs 2) -/

/-- § 25a Abs 2: Die Sonderregelung gilt ab dem ersten Tag des Kalendervierteljahres, das auf den Antrag folgt. Abweichend gilt
    sie ab dem Tag der ersten Leistung, wenn der Unternehmer die Aufnahme der Tätigkeit spätestens am zehnten Tag des auf die erste
    Leistung folgenden Monats meldet (ersteLeistung und meldung; ohne erste Leistung: keine Abweichung). Dass die Abweichung auch
    bei einem Wechsel von der Sonderregelung nach Art. 25a gilt (Satz 3), ist ein weiterer Anwendungsfall derselben Rechnung.
    @key p25a/abs2/satz1, p25a/abs2/satz2, p25a/abs2/satz3 -/
def beginn25a (antrag : Datum) (ersteLeistung : Option Datum) (meldung : Datum) : Datum :=
  match ersteLeistung with
  | some l => if Datum.le meldung (zehnterFolgemonat l) then l else periodenbeginnNach .quartal antrag
  | none => periodenbeginnNach .quartal antrag

theorem beginn_regel : beginn25a ⟨2026, 11, 20⟩ none ⟨2026, 11, 20⟩ = ⟨2027, 1, 1⟩ := by decide

theorem beginn_abweichung_beidseitig :
    beginn25a ⟨2026, 11, 20⟩ (some ⟨2026, 8, 17⟩) ⟨2026, 9, 10⟩ = ⟨2026, 8, 17⟩ ∧
      beginn25a ⟨2026, 11, 20⟩ (some ⟨2026, 8, 17⟩) ⟨2026, 9, 11⟩ = ⟨2027, 1, 1⟩ := by
  decide

/-! ## Umrechnung, Änderungen, Beendigung -/

/-- § 25a Abs 5 Satz 2 und 3, § 25b Abs 5: Umrechnung nach dem EZB-Kurs des letzten Tages des Erklärungszeitraums; ist für diesen Tag
    keiner festgestellt, nach dem Kurs des nächsten Tages nach Ablauf des Erklärungszeitraums. (Fehlt auch dieser Kurs, regelt der Text
    nichts.)
    @key p25a/abs5/satz2, p25a/abs5/satz3, p25b/abs5/satz2, p25b/abs5/satz3 -/
def umrechnungstag (ende : Datum) (kursAmLetztenTag : Bool) : Datum := if kursAmLetztenTag then ende else Datum.folgetag ende

/-- § 25a Abs 6 Satz 1, § 25b Abs 12 Satz 1: Änderungen der Bemessungsgrundlage innerhalb von drei Jahren ab dem Tag, an dem die
    ursprüngliche Erklärung abzugeben war (Annahme: der Tag drei Jahre danach zählt noch mit).
    @key p25a/abs6/satz1, p25b/abs12/satz1 -/
def aenderungMoeglich (urspruenglicheFrist aenderung : Datum) : Bool :=
  Datum.le aenderung (Datum.plusJahre urspruenglicheFrist 3)

theorem aenderung_beidseitig :
    aenderungMoeglich ⟨2026, 4, 30⟩ ⟨2029, 4, 30⟩ = true ∧ aenderungMoeglich ⟨2026, 4, 30⟩ ⟨2029, 5, 1⟩ = false := by
  decide

/-- Der späteste Tag der Erklärung der Beendigung bei Wirkung vom Beginn `wirkung` (§ 25a Abs 8 Satz 3, § 25b Abs 6 Satz 3: spätestens
    fünfzehn Tage vor Ablauf der vorangehenden Periode). Lesart: Die vorangehende Periode läuft mit ihrem letzten Tag ab; fünfzehn Tage
    davor ist der Tag, der um fünfzehn Tage früher liegt. -/
def beendigungsfrist (wirkung : Datum) : Datum := Datum.ofTag (Datum.toTag (Datum.vortag wirkung) - 15)

/-- Zweite Lesart: Die vorangehende Periode „läuft ab“ mit dem Beginn des Tages, an dem die Wirkung eintritt; fünfzehn Tage davor ist
    dann der Tag `wirkung - 15`. -/
def beendigungsfristLesartB (wirkung : Datum) : Datum := Datum.ofTag (Datum.toTag wirkung - 15)

/-- Die Beendigung ist möglich, wenn sie mit Wirkung vom Beginn einer Periode erfolgt und rechtzeitig erklärt wird (erste Lesart).
    @key p25a/abs8/satz1, p25a/abs8/satz2, p25a/abs8/satz3, p25b/abs6/satz1, p25b/abs6/satz2, p25b/abs6/satz3 -/
def beendigungMoeglich (p : Periode) (wirkung erklaerung : Datum) : Bool :=
  istPeriodenbeginn p wirkung && Datum.le erklaerung (beendigungsfrist wirkung)

theorem beendigung_beidseitig :
    beendigungMoeglich .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 16⟩ = true ∧
      beendigungMoeglich .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 17⟩ = false ∧
      beendigungMoeglich .quartal ⟨2027, 2, 1⟩ ⟨2026, 12, 1⟩ = false ∧
      beendigungMoeglich .monat ⟨2027, 2, 1⟩ ⟨2027, 1, 16⟩ = true := by
  decide +kernel

/-- Die beiden Lesarten der Fünfzehn-Tage-Frist liegen einen Tag auseinander. -/
theorem lesarten_beendigung_ein_tag : beendigungsfristLesartB ⟨2027, 1, 1⟩ = ⟨2026, 12, 17⟩ ∧ beendigungsfrist ⟨2027, 1, 1⟩ = ⟨2026, 12, 16⟩ := by
  decide +kernel

/-- § 25b Abs 6 Satz 4: Die Identifikationsnummer bleibt bis zu zwei Monate nach Wirksamkeit der Beendigung gültig, wenn dies für die
    Einfuhr von Gegenständen notwendig ist, die vor der Wirksamkeit geliefert wurden.
    @key p25b/abs6/satz4 -/
def identifikationsnummerGueltigBis (wirkung : Datum) : Datum := Datum.plusMonate wirkung 2

/-- Die Identifikationsnummer ist nach der Beendigung (oder dem Ausschluss) noch gültig, wenn der Tag nicht nach dem Ende der Zweimonatsfrist
    liegt und die Fortgeltung für die Einfuhr von Gegenständen notwendig ist, die vor der Wirksamkeit geliefert wurden. Die Bedingung der Notwendigkeit für die Einfuhr ist eine Wertung (`.offen` ohne Angabe); ein Tag nach der Frist entscheidet feststehend mit `nein`.
    @key p25b/abs6/satz4 -/
def identifikationsnummerNochGueltig (wirkung heute : Datum) (fuerEinfuhrNotwendig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.le heute (identifikationsnummerGueltigBis wirkung))) fuerEinfuhrNotwendig

theorem nummer_gueltigkeit_faelle :
    identifikationsnummerNochGueltig ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ .ja = .ja ∧
      identifikationsnummerNochGueltig ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ .nein = .nein ∧
      identifikationsnummerNochGueltig ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ .offen = .offen ∧
      identifikationsnummerNochGueltig ⟨2026, 11, 1⟩ ⟨2027, 1, 2⟩ .ja = .nein ∧
      identifikationsnummerNochGueltig ⟨2026, 11, 1⟩ ⟨2027, 1, 2⟩ .offen = .nein := by
  decide

/-! ## Ausschluss und Sperre -/

/-- § 25a Abs 9 Satz 1 und § 25b Abs 7 Z 1 lit a bis d: Ein Unternehmer ist auszuschließen, wenn einer der vier Gründe vorliegt
    (Mitteilung, dass keine Leistungen mehr erbracht werden; Zeitraum ohne Leistungen; Voraussetzungen nicht mehr erfüllt; wiederholter
    Verstoß).
    @key p25a/abs9/satz1, p25a/abs9/z1, p25a/abs9/z2, p25a/abs9/z3, p25a/abs9/z4, p25b/abs7/z1/satz1, p25b/abs7/z1/lita, p25b/abs7/z1/litb, p25b/abs7/z1/litc, p25b/abs7/z1/litd -/
def auszuschliessen (mitteilung keineUmsaetzeImZeitraum nichtMehrErfuellt wiederholterVerstoss : Bool) : Bool :=
  mitteilung || keineUmsaetzeImZeitraum || nichtMehrErfuellt || wiederholterVerstoss

/-- Zahl aufeinanderfolgender Perioden ohne Leistung, ab der der Ausschluss vorgesehen ist: acht Kalendervierteljahre (§ 25a Abs 9 Z 2),
    vierundzwanzig Kalendermonate (§ 25b Abs 7 Z 1 lit b). -/
def zeitraumOhneUmsaetze (p : Periode) : Nat := match p with | .quartal => 8 | .monat => 24

/-- Der Zeitraum ohne Leistungen genügt für den Ausschluss. -/
def keineUmsaetzeAusreichend (p : Periode) (perioden : Nat) : Bool := decide (zeitraumOhneUmsaetze p ≤ perioden)

theorem ohne_umsaetze_beidseitig :
    keineUmsaetzeAusreichend .quartal 7 = false ∧ keineUmsaetzeAusreichend .quartal 8 = true ∧
      keineUmsaetzeAusreichend .monat 23 = false ∧ keineUmsaetzeAusreichend .monat 24 = true := by
  decide

/-- Wirkung des Ausschlusses nach § 25a Abs 9 Schlussteil: ab dem ersten Tag des Vierteljahres, das auf die Übermittlung folgt; bei
    Verlegung des Ortes der Unternehmensleitung ins Gemeinschaftsgebiet oder Begründung einer Betriebsstätte (aenderung) ab dem Tag
    der Änderung.
    @key p25a/abs9/s1/satz1, p25a/abs9/s1/satz2 -/
def ausschlussWirkung25a (uebermittlung : Datum) (aenderung : Option Datum) : Datum :=
  match aenderung with
  | some d => d
  | none => periodenbeginnNach .quartal uebermittlung

/-- Wirkung des Ausschlusses nach § 25b Abs 7 Z 1 Schlussteil: ab dem ersten Tag des Monats nach der Übermittlung, bei Änderung des
    Ortes ab dem Tag der Änderung; ein Ausschluss wegen wiederholten Verstoßes (lit d) wirkt ab dem Tag nach der Übermittlung.
    @key p25b/abs7/z1/s1/satz1, p25b/abs7/z1/s1/satz2, p25b/abs7/z1/s1/satz3 -/
def ausschlussWirkung25b (wiederholterVerstoss : Bool) (uebermittlung : Datum) (aenderung : Option Datum) : Datum :=
  match aenderung with
  | some d => d
  | none => if wiederholterVerstoss then Datum.folgetag uebermittlung else periodenbeginnNach .monat uebermittlung

/-- § 25b Abs 7 Z 1 Schlussteil Satz 3 zweiter Halbsatz: Wird ein Unternehmer ausgeschlossen, aber nicht wegen wiederholten Verstoßes (lit d),
    gilt § 25b Abs 6 letzter Satz sinngemäß: die Nummer bleibt zwei Monate nach Wirksamkeit gültig, wenn das für die Einfuhr notwendig ist.
    Bei einem Ausschluss nach lit d gilt das nicht (`nein`).
    @key p25b/abs7/z1/s1/satz3 -/
def nummerNachAusschluss (wiederholterVerstoss : Bool) (wirkung heute : Datum) (fuerEinfuhrNotwendig : Wertung) : Wertung :=
  if wiederholterVerstoss then .nein else identifikationsnummerNochGueltig wirkung heute fuerEinfuhrNotwendig

theorem nummer_nach_ausschluss_faelle :
    nummerNachAusschluss true ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ .ja = .nein ∧ nummerNachAusschluss false ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ .ja = .ja ∧
      nummerNachAusschluss false ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ .offen = .offen := by
  decide

theorem ausschluss_wirkung_beispiele :
    ausschlussWirkung25a ⟨2026, 11, 20⟩ none = ⟨2027, 1, 1⟩ ∧
      ausschlussWirkung25a ⟨2026, 12, 31⟩ none = ⟨2027, 1, 1⟩ ∧
      ausschlussWirkung25b false ⟨2026, 11, 20⟩ none = ⟨2026, 12, 1⟩ ∧
      ausschlussWirkung25b true ⟨2026, 11, 20⟩ none = ⟨2026, 11, 21⟩ ∧
      ausschlussWirkung25b true ⟨2026, 11, 20⟩ (some ⟨2026, 11, 5⟩) = ⟨2026, 11, 5⟩ := by
  decide

/-- Sperre nach einem Ausschluss wegen wiederholten Verstoßes: Zwei Jahre ab Wirksamkeit kann die Sonderregelung nicht in Anspruch genommen
    werden (§ 25a Abs 10 Satz 1, § 25b Abs 8 Z 1 Satz 1). Annahme: Die Sperre endet mit Ablauf des Tages vor dem zweiten Jahrestag
    der Wirksamkeit; am zweiten Jahrestag ist die Inanspruchnahme wieder möglich.
    @key p25a/abs10/satz1, p25b/abs8/z1/satz1 -/
def gesperrt (wirksamkeit heute : Datum) : Bool := Datum.lt heute (Datum.plusJahre wirksamkeit 2)

/-- Die Sperre gilt auch für die jeweils anderen Sonderregelungen (nach § 25a Abs 10 Satz 2 für § 25b und Art. 25a, nach § 25b Abs 8 Z 1
    Satz 2 für § 25a und Art. 25a); sperreAusgeloest ist das Ereignis des Ausschlusses.
    @key p25a/abs10/satz2, p25b/abs8/z1/satz2 -/
def anderweitigGesperrt (sperreAusgeloest : Bool) (wirksamkeit heute : Datum) : Bool := sperreAusgeloest && gesperrt wirksamkeit heute

theorem sperre_beidseitig :
    gesperrt ⟨2026, 11, 1⟩ ⟨2028, 10, 31⟩ = true ∧ gesperrt ⟨2026, 11, 1⟩ ⟨2028, 11, 1⟩ = false := by
  decide

/-- Sperre des Vertreters nach Entzug des Vertretungsrechts wegen wiederholten Verstoßes: zwei Jahre nach dem Monat der Wirksamkeit,
    also bis zum Ende des gleichnamigen Monats zwei Jahre später (§ 25b Abs 8 Z 2).
    @key p25b/abs8/z2 -/
def vertreterGesperrtBis (wirksamkeit : Datum) : Datum := monatsletzter (wirksamkeit.jahr + 2) wirksamkeit.monat

theorem vertretersperre_beispiel : vertreterGesperrtBis ⟨2026, 11, 15⟩ = ⟨2028, 11, 30⟩ := by decide

/-- § 25b Abs 7 Z 2 lit a: Das Vertretungsrecht ist zu entziehen, wenn der Vertreter sechs aufeinanderfolgende Kalendermonate nicht
    tätig war.
    @key p25b/abs7/z2/satz1, p25b/abs7/z2/lita -/
def vertretungsrechtEntziehenWegenUntaetigkeit (monateUntaetig : Nat) : Bool := decide (6 ≤ monateUntaetig)

/-- § 25b Abs 7 Z 2 lit b und c: weitere Entzugsgründe.
    @key p25b/abs7/z2/litb, p25b/abs7/z2/litc -/
def vertretungsrechtEntziehen (untaetig voraussetzungenFehlen wiederholterVerstoss : Bool) : Bool :=
  untaetig || voraussetzungenFehlen || wiederholterVerstoss

theorem untaetigkeit_beidseitig :
    vertretungsrechtEntziehenWegenUntaetigkeit 5 = false ∧ vertretungsrechtEntziehenWegenUntaetigkeit 6 = true := by
  decide

/-- Wirkung des Entzugs des Vertretungsrechts (§ 25b Abs 7 Z 2 Schlussteil): ab dem ersten Tag des Folgemonats nach der Übermittlung, bei
    Ortsänderung ab dem Tag der Änderung, beim Entzug wegen wiederholten Verstoßes (lit c) ab dem Tag nach der Übermittlung.
    @key p25b/abs7/z2/s1/satz1, p25b/abs7/z2/s1/satz2, p25b/abs7/z2/s1/satz3 -/
def entzugWirkung (wiederholterVerstoss : Bool) (uebermittlung : Datum) (aenderung : Option Datum) : Datum :=
  ausschlussWirkung25b wiederholterVerstoss uebermittlung aenderung

/-! ## Meldepflichten -/

/-- Meldung von Beendigung, Änderungen und geänderten Angaben bis zum zehnten Tag des folgenden Monats (§ 25a Abs 11, § 25b Abs 9). -/
def meldungRechtzeitig (ereignis meldung : Datum) : Bool := Datum.le meldung (zehnterFolgemonat ereignis)

/-- Die Frist für die Meldung (der zehnte Tag des folgenden Monats).
    @key p25a/abs11, p25b/abs9 -/
def meldefrist (ereignis : Datum) : Datum := zehnterFolgemonat ereignis

theorem meldung_beidseitig :
    meldungRechtzeitig ⟨2026, 12, 20⟩ ⟨2027, 1, 10⟩ = true ∧ meldungRechtzeitig ⟨2026, 12, 20⟩ ⟨2027, 1, 11⟩ = false := by
  decide

/-! ## Aufzeichnungen -/

/-- Aufbewahrungsdauer der Aufzeichnungen nach § 25a Abs 12 Satz 2 und § 25b Abs 10 Satz 2: zehn Jahre. Beginn und Ende der Frist nennt
    der Text nicht.
    @key p25a/abs12/satz2, p25b/abs10/satz2 -/
def aufbewahrungJahre : Nat := 10

theorem aufbewahrung_zehn : aufbewahrungJahre = 10 := rfl

/-! ## Einfuhr-Versandhandel (§ 25b Abs 1) und Sonderregelung für die Einfuhr (§ 26a Abs 1) -/

/-- 150 Euro in Cent: Höchstwert der Sendung. -/
def hoechstwertSendung : Nat := 15000

/-- Der Einzelwert je Sendung übersteigt 150 Euro nicht (§ 25b Abs 1 Satz 1, § 26a Abs 1 Satz 1).
    @key p25b/abs1/satz1, p26a/abs1/satz1 -/
def sendungErfasst (einzelwertCent : Nat) : Bool := decide (einzelwertCent ≤ hoechstwertSendung)

theorem sendung_beidseitig : sendungErfasst 15000 = true ∧ sendungErfasst 15001 = false := by decide

/-- § 25b Abs 1 Satz 2: Die Sonderregelung gilt nicht für verbrauchsteuerpflichtige Waren.
    @key p25b/abs1/satz2 -/
def sonderregelung25bFuerWare (einzelwertCent : Nat) (verbrauchsteuerpflichtig : Bool) : Bool :=
  sendungErfasst einzelwertCent && !verbrauchsteuerpflichtig

/-- § 26a Abs 1 Satz 2: Die Sonderregelung für die Einfuhr gilt nicht bei verbrauchsteuerpflichtigen Waren oder wenn die Sonderregelung
    nach § 25b in Anspruch genommen wird.
    @key p26a/abs1/satz2 -/
def sonderregelung26aFuerWare (einzelwertCent : Nat) (verbrauchsteuerpflichtig sonderregelung25bInAnspruch : Bool) : Bool :=
  sendungErfasst einzelwertCent && !verbrauchsteuerpflichtig && !sonderregelung25bInAnspruch

theorem nicht_beide_sonderregelungen (w : Nat) (v : Bool) :
    sonderregelung26aFuerWare w v true = false := by
  simp [sonderregelung26aFuerWare]

/-- § 26a Abs 4: § 10 Abs 1a bis 4 findet keine Anwendung; es bleibt der Satz nach Abs 1 (20 %), den der Text nicht ausdrücklich nennt
    (Folgerung: die ermäßigten Sätze und der Satz für Jungholz und Mittelberg sind ausgeschlossen).
    @key p26a/abs4 -/
def satz26a : Satz := .normal

theorem satz26a_kein_ermaessigter : satz26a = .normal ∧ satz26a ≠ .viereinhalbNeun ∧ satz26a ≠ .zehn ∧ satz26a ≠ .dreizehn ∧
    satz26a ≠ .jungholzMittelberg := by
  decide

/-- § 26a Abs 5 Satz 3: Die Summe der einzelnen Zollanmeldungen des Monats für die unter die Sonderregelung fallenden Einfuhren (Mehrwertsteuer je
    Anmeldung in Cent) gilt als monatliche Erklärung.
    @key p26a/abs5/satz3 -/
def monatserklaerung26a (anmeldungen : List Nat) : Nat := anmeldungen.foldl (· + ·) 0

theorem monatserklaerung_summe : monatserklaerung26a [] = 0 ∧ monatserklaerung26a [1500, 250, 40] = 1790 := by decide

/-- § 26a Abs 5 Satz 4: Die Steuer ist spätestens am 15. des Folgemonats zu entrichten.
    @key p26a/abs5/satz4 -/
def faelligkeit26a (j m : Nat) : Datum := if m = 12 then ⟨j + 1, 1, 15⟩ else ⟨j, m + 1, 15⟩

theorem faelligkeit26a_beispiele : faelligkeit26a 2026 12 = ⟨2027, 1, 15⟩ ∧ faelligkeit26a 2026 3 = ⟨2026, 4, 15⟩ := by decide

/-- § 26a Abs 6 Satz 3: Aufbewahrungsdauer der Aufzeichnungen in Jahren.
    @key p26a/abs6/satz3 -/
def aufbewahrung26aJahre : Nat := 7

theorem aufbewahrung26a_sieben : aufbewahrung26aJahre = 7 := rfl

theorem quartalsbeginn_alle_monate :
    (List.range' 1 12).map (fun m => periodenbeginnNach .quartal ⟨2026, m, 15⟩) =
      [⟨2026, 4, 1⟩, ⟨2026, 4, 1⟩, ⟨2026, 4, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩,
        ⟨2027, 1, 1⟩, ⟨2027, 1, 1⟩, ⟨2027, 1, 1⟩] := by
  decide

theorem monatsbeginn_alle_monate :
    (List.range' 1 12).map (fun m => periodenbeginnNach .monat ⟨2026, m, 15⟩) =
      [⟨2026, 2, 1⟩, ⟨2026, 3, 1⟩, ⟨2026, 4, 1⟩, ⟨2026, 5, 1⟩, ⟨2026, 6, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 8, 1⟩, ⟨2026, 9, 1⟩, ⟨2026, 10, 1⟩,
        ⟨2026, 11, 1⟩, ⟨2026, 12, 1⟩, ⟨2027, 1, 1⟩] := by
  decide

theorem periodenbeginn_erkennung :
    (List.range' 1 12).map (fun m => istPeriodenbeginn .quartal ⟨2026, m, 1⟩) =
      [true, false, false, true, false, false, true, false, false, true, false, false] ∧
    (List.range' 1 12).map (fun m => istPeriodenbeginn .monat ⟨2026, m, 1⟩) = List.replicate 12 true ∧
    istPeriodenbeginn .monat ⟨2026, 5, 2⟩ = false ∧ istPeriodenbeginn .quartal ⟨2026, 4, 2⟩ = false := by
  decide

theorem umrechnung_faelle :
    umrechnungstag ⟨2026, 3, 31⟩ true = ⟨2026, 3, 31⟩ ∧ umrechnungstag ⟨2026, 3, 31⟩ false = ⟨2026, 4, 1⟩ := by
  decide

theorem identifikationsnummer_zwei_monate : identifikationsnummerGueltigBis ⟨2026, 11, 1⟩ = ⟨2027, 1, 1⟩ := by decide

theorem ausschluss_gruende :
    auszuschliessen true false false false = true ∧ auszuschliessen false true false false = true ∧
      auszuschliessen false false true false = true ∧ auszuschliessen false false false true = true ∧
      auszuschliessen false false false false = false := by
  decide

theorem anderweitige_sperre_faelle :
    anderweitigGesperrt true ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = true ∧ anderweitigGesperrt false ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ = false ∧
      anderweitigGesperrt true ⟨2026, 11, 1⟩ ⟨2028, 11, 1⟩ = false := by
  decide

theorem entzugsgruende :
    vertretungsrechtEntziehen true false false = true ∧ vertretungsrechtEntziehen false true false = true ∧
      vertretungsrechtEntziehen false false true = true ∧ vertretungsrechtEntziehen false false false = false := by
  decide

theorem entzug_wirkung_beispiele :
    entzugWirkung true ⟨2026, 11, 20⟩ none = ⟨2026, 11, 21⟩ ∧ entzugWirkung false ⟨2026, 11, 20⟩ none = ⟨2026, 12, 1⟩ := by
  decide

theorem meldefrist_beispiel : meldefrist ⟨2026, 12, 20⟩ = ⟨2027, 1, 10⟩ ∧ meldefrist ⟨2026, 3, 20⟩ = ⟨2026, 4, 10⟩ := by decide

theorem sonderregelungen_fuer_ware :
    sonderregelung25bFuerWare 15000 false = true ∧ sonderregelung25bFuerWare 15001 false = false ∧
      sonderregelung25bFuerWare 15000 true = false ∧ sonderregelung25bFuerWare 15001 true = false ∧
    sonderregelung26aFuerWare 15000 false false = true ∧ sonderregelung26aFuerWare 15001 false false = false ∧
      sonderregelung26aFuerWare 15000 true false = false ∧ sonderregelung26aFuerWare 15000 false true = false := by
  decide

end AustrianLawLean.UStG.Sonderregelungen