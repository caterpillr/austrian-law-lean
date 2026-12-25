import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Was im Gewerberegister (GISA) steht und wann es gelöscht wird (§§ 365, 365a, 365b, 365d GewO 1994)

Das Gewerbeinformationssystem Austria (GISA) ist das Register aller Gewerbeberechtigungen. Für natürliche Personen (Inhaber, Geschäftsführer) und für Gesellschaften ist genau aufgezählt, welche Daten einzutragen
sind, und wann Daten wieder zu löschen sind. Wer die Daten sehen darf, regelt § 365e (eigenes Modul).

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 365 (`NOR40204192`) seit 1. Oktober 2018, § 365a (`NOR40263426`) und § 365b (`NOR40263427`) seit
23. Juli 2024, § 365d (`NOR40204200`) seit 1. Oktober 2018. Das Modul rechnet jede Regel ab dem Beginn ihrer Fassung. Die Ministerbezeichnungen in älteren Sätzen meinen denselben Minister.

Zitate:
* **§ 365 GewO 1994:**
  * § 365 Abs 1 Satz 1: „Das Gewerbeinformationssystem Austria (GISA) und auf dessen Basis das Versicherungs- und Kreditvermittlerregister sowie das Reiseinsolvenzabsicherungsverzeichnis werden automationsunterstützt geführt.“
  * § 365 Abs 1 Satz 2: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort, die Bundesländer und die Städte mit eigenem Statut sind als gemeinsam Verantwortliche gemäß Art. 4 Z 7 in Verbindung mit Art. 26 Abs. 1 DSGVO ermächtigt, die für die Wahrnehmung der ihnen nach diesem Bundesgesetz übertragenen Aufgaben erforderlichen personenbezogenen Daten gemeinsam zu verarbeiten.“
  * § 365 Abs 1 Satz 3: „Die Behörden haben Daten über natürliche Personen und andere Rechtsträger als natürliche Personen und die Änderung dieser Daten nach Maßgabe der §§ 365a, 365b und 365d in das GISA einzutragen.“
  * § 365 Abs 2 Satz 1: „Die Erfüllung von Informations-, Auskunfts-, Berichtigungs-, Löschungs- und sonstigen Pflichten nach den Bestimmungen der DSGVO gegenüber den Betroffenen obliegt jedem Verantwortlichen hinsichtlich jener Daten, die im Zusammenhang mit den von ihm geführten Verfahren oder den von ihm gesetzten Maßnahmen verarbeitet werden.“
  * § 365 Abs 2 Satz 2: „Nimmt eine betroffene Person ein Recht nach der DSGVO gegenüber einem gemäß dem ersten Satz unzuständigen Verantwortlichen wahr, ist er an den zuständigen Verantwortlichen zu verweisen.“
  * § 365 Abs 3 Satz 1: „Die Stadt Wien übt die Funktion des Auftragsverarbeiters gemäß Art. 4 Z 8 DSGVO aus.“
  * § 365 Abs 3 Satz 2: „Sie ist in dieser Funktion verpflichtet, die Datenschutzpflichten gemäß Art. 28 Abs. 3 DSGVO wahrzunehmen.“
  * § 365 Abs 3 Satz 3: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort hat unbeschadet des Rechts der betroffenen Person auf Auskunft nach Art. 15 DSGVO jeder betroffenen Person sowie bei Anfragen von Behörden auf Antrag binnen zwölf Wochen alle Auskünfte zu geben, die notwendig sind, um den für die Verarbeitung ihrer Daten im Gewerbeinformationssystem Austria Verantwortlichen festzustellen.“
  * § 365 Abs 3 Satz 4: „Sie trifft überdies die Verantwortung für die Umsetzung geeigneter technischer und organisatorischer Maßnahmen zur Gewährleistung der Datensicherheit.“
* **§ 365a GewO 1994:**
  * § 365a Abs 1 Satz 1: „Die Behörde hat natürliche Personen in das GISA einzutragen, die in der Funktion als Gewerbeinhaber, Fortbetriebsberechtigte, Geschäftsführer oder Filialgeschäftsführer tätig sind.“
  * § 365a Abs 1 Satz 2: „Hinsichtlich der genannten Personen sind folgende Daten in das GISA einzutragen:“
  * § 365a Abs 1 Z 1: „die Funktion, in der die natürliche Person tätig wird,“
  * § 365a Abs 1 Z 2: „Familienname und Vorname,“
  * § 365a Abs 1 Z 3: „akademische Grade, akademische Berufsbezeichnungen sowie Standesbezeichnungen,“
  * § 365a Abs 1 Z 4: „Geburtsdatum,“
  * § 365a Abs 1 Z 5: „die genaue Bezeichnung des Gewerbes,“
  * § 365a Abs 1 Z 6: „der Standort der Gewerbeberechtigung und die Standorte weiterer Betriebsstätten,“
  * § 365a Abs 1 Z 7: „das Datum des Entstehens und der Endigung der Gewerbeberechtigung und des Beginns und der Einstellung der Ausübung des Gewerbes in einer weiteren Betriebsstätte,“
  * § 365a Abs 1 Z 8: „die Angabe, durch wen die Bestellung des Geschäftsführers oder des Filialgeschäftsführers vorgenommen wurde,“
  * § 365a Abs 1 Z 9: „Beginn und Ende der Funktion als Geschäftsführer oder Filialgeschäftsführer,“
  * § 365a Abs 1 Z 10: „die Art des Fortbetriebes,“
  * § 365a Abs 1 Z 11: „die GISA-Zahl und die Global Location Number (GLN),“
  * § 365a Abs 1 Z 12: „die Firma und die Firmenbuchnummer,“
  * § 365a Abs 1 Z 13 Satz 1: „beim Gewerbe des Immobilientreuhänders eine Haftungsabsicherung gemäß § 117 Abs. 7 sowie bei Gewerbetreibenden, die die Gewerbe Gewerbliche Vermögensberatung (§ 94 Z 75), sofern die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, oder Versicherungsvermittlung, sei es auch nur als Nebengewerbe oder als Nebentätigkeit (§ 94 Z 76), angemeldet haben, auch“
  * § 365a Abs 1 Z 13 lit a: „jene anderen Vertragsstaaten des EWR, in denen der Versicherungsvermittler tätig ist einschließlich die Adresse einer ausländischen Niederlassung, Familienname und Vorname des Repräsentanten dieser Niederlassung,“
  * § 365a Abs 1 Z 13 lit b: „die Bezeichnung, Rechtsform und Firmenbuchnummer die Haftung absichernder Unternehmen im Sinne des § 137c Abs. 1 oder 2,“
  * § 365a Abs 1 Z 13 lit c: „einen Hinweis, ob die Absicherung nach § 137c Abs. 1 oder 2 erfolgt,“
  * § 365a Abs 1 Z 13 lit d: „eine Haftungsabsicherung gemäß § 136a Abs. 12,“
  * § 365a Abs 1 Z 13 lit e: „gegebenenfalls entweder die Tätigkeit als Wertpapiervermittler oder als gebundener Vermittler,“
  * § 365a Abs 1 Z 13 lit f: „der Vermerk der Einleitung eines Entziehungsverfahrens und“
  * § 365a Abs 1 Z 13 lit g: „im Fall von Verständigungen gemäß § 137b Abs. 7, die in diesen enthaltenen Daten,“
  * § 365a Abs 1 Z 14: „einen Hinweis, ob das Gewerbe der Versicherungsvermittlung entweder in der Form … Versicherungsagent … oder in der Form … Versicherungsmakler und Berater in Versicherungsangelegenheiten … ausgeübt wird; bei Gewerblichen Vermögensberatern, sofern die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, dass Versicherungsvermittlung bezüglich Lebens- und Unfallversicherungen zulässig ist, sowie bei Gewerbetreibenden, die die Versicherungsvermittlung als Nebengewerbe oder als Nebentätigkeit angemeldet haben, den Vermerk … Nebengewerbe … bzw. … Nebentätigkeit … , sowie in allen diesen Fällen die Ausübungsform entweder als … Versicherungsagent … oder als … Versicherungsmakler … ,“
  * § 365a Abs 1 Z 15: „alle Agenturverhältnisse eines Vermittlers einschließlich Versicherungszweig(e), wobei die Meldung gegenüber dem GISA über Abschluss und Beendigung auch durch das Versicherungsunternehmen, und zwar auch in automationsunterstützter Form, erfolgen kann,“
  * § 365a Abs 1 Z 16: „bei Gewerbetreibenden, die die Gewerbe Gewerbliche Vermögensberatung (§ 94 Z 75) sofern die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, oder Versicherungsvermittlung, sei es auch nur als Nebengewerbe oder als Nebentätigkeit (§ 94 Z 76), angemeldet haben, wenn eine Berechtigung zum Empfang von Prämien für ein Versicherungsunternehmen oder von für den Kunden bestimmten Beträgen besteht, das Bestehen dieser Empfangsberechtigung sowie der Name des Versicherungsunternehmens,“
  * § 365a Abs 1 Z 17: „bei Gewerbetreibenden, die das Baumeistergewerbe (§ 94 Z 5) oder ein dem Baumeistergewerbe entstammendes Teilgewerbe ausüben, der Bestand einer Haftpflichtversicherung im Sinne des § 99 Abs. 7,“
  * § 365a Abs 1 Z 18: „bei Versicherungsvermittlern im Sinne des § 137 Abs. 2, Immobilientreuhändern im Sinne des § 117, Gewerbetreibenden, die das Baumeistergewerbe (§ 94 Z 5) oder ein dem Baumeistergewerbe entstammendes Teilgewerbe ausüben und Gewerblichen Vermögensberatern im Sinne des § 136a das Ruhen und die Wiederaufnahme der Gewerbeausübung,“
  * § 365a Abs 1 Z 19: „bei Gewerbetreibenden, die zur Kreditvermittlung befugt sind, in welchen Mitgliedstaaten der EU oder Vertragsstaaten des EWR die betreffenden Kreditvermittler im Rahmen der Niederlassungsfreiheit oder der Dienstleistungsfreiheit ihre Tätigkeit ausüben, und ob die Kreditvermittler gebunden sind oder nicht; im Falle von Mitteilungen gemäß § 136g die in diesen Mitteilungen enthaltenen Daten, und“
  * § 365a Abs 1 Z 20: „Vermerke über die Einleitung eines Entziehungsverfahrens gemäß § 87 Abs. 9 sowie die Einleitung eines Verfahrens des Widerrufs eines Geschäftsführers oder Filialgeschäftsführers gemäß § 91 Abs. 1 aus dem Grund des Abs. 1 Z 3a.“
  * § 365a Abs 2 Satz 1: „Weiters sind in das GISA einzutragen:“
  * § 365a Abs 2 Z 1: „der Familienname vor der ersten Eheschließung oder vor der ersten Begründung einer eingetragenen Partnerschaft,“
  * § 365a Abs 2 Z 2: „das Geschlecht,“
  * § 365a Abs 2 Z 3: „das Geburtsland und der Geburtsort,“
  * § 365a Abs 2 Z 4: „die Wohnanschrift,“
  * § 365a Abs 2 Z 5: „die Staatsangehörigkeit,“
  * § 365a Abs 2 Z 6: „die Sozialversicherungsnummer und nach Maßgabe des § 39 Abs. 4 die Dienstgeberkontonummer,“
  * § 365a Abs 2 Z 7: „Nachsichtsvermerke und Vermerke über die Feststellung der individuellen Befähigung gemäß § 19,“
  * § 365a Abs 2 Z 8: „Anerkennungen gemäß § 373c und Gleichhaltungen gemäß §§ 373d und 373e,“
  * § 365a Abs 2 Z 9: „die Gründe für die Endigung der Gewerbeberechtigung und für den Widerruf der Bestellung zum Geschäftsführer oder Filialgeschäftsführer,“
  * § 365a Abs 2 Z 10 Satz 1: „folgende Daten über natürliche Personen, bei denen ein Verfahren auf Feststellung der individuellen Befähigung, auf Erteilung einer Nachsicht von den Voraussetzungen für die Ausübung von Gewerben, auf Erteilung einer Anerkennung gemäß § 373c oder einer Gleichhaltung gemäß §§ 373d oder 373e geführt wurde und die nicht nach Abs. 1 einzutragen sind:“
  * § 365a Abs 2 Z 10 lit a: „die in Abs. 1 Z 2 bis 5 genannten Daten,“
  * § 365a Abs 2 Z 10 lit b: „Ausgang des Verfahrens, zuständige Behörde sowie das Datum und die Geschäftszahl der Erledigung.“
  * § 365a Abs 2 Z 10 Schlussteil: „In Fällen, in denen das Verfahren mit Abweisung, Zurückweisung, Untersagung der Ausübung des Gewerbes oder Zurückziehen des Antrages geendet hat, hat die Behörde die Daten aus dem GISA nach Ablauf eines Jahres nach der Eintragung zu löschen.“
  * § 365a Abs 2 Z 11: „aus dem Tätigkeitsbereich Wirtschaft bPK-WT unverschlüsselt und aus dem Tätigkeitsbereich Personenidentität und Bürgerrechte (zur Person) bPK-ZP verschlüsselt (§ 9 E-Government-Gesetz – E-GovG, BGBl. I Nr. 10/2004, in der jeweils geltenden Fassung),“
  * § 365a Abs 2 Z 12: „die Kennzahl Unternehmerregister (KUR),“
  * § 365a Abs 2 Z 13 Satz 1: „folgende Daten über natürliche Personen, zu denen ein Ausschluss von der Ausübung eines Gewerbes gemäß § 13 Abs. 8 eingetreten ist:“
  * § 365a Abs 2 Z 13 lit a: „die in Abs. 1 Z 2 bis 4 genannten Daten,“
  * § 365a Abs 2 Z 13 lit b: „der Umstand, dass ein Ausschluss von der Ausübung eines Gewerbes gemäß § 13 Abs. 8 vorliegt,“
  * § 365a Abs 2 Z 13 lit c: „das Datum des Eintretens des Ausschlusses und das Datum des Endes der Wirksamkeit des Ausschlusses.“
  * § 365a Abs 2 Z 13 Schlussteil: „Die Behörde hat die Daten aus dem GISA am Folgetag des Endes der Wirksamkeit des Ausschlusses oder am Folgetag, nachdem der Behörde bekannt geworden ist, dass die betreffende Person verstorben ist, zu löschen.“
  * § 365a Abs 3 Satz 1: „Daten über strafgerichtliche Verurteilungen dürfen in das GISA nicht eingetragen werden.“
  * § 365a Abs 3 Satz 2: „Daten über strafgerichtliche Verurteilungen dürfen ausschließlich zum amtlichen Gebrauch während eines von der Behörde durchzuführenden Verfahrens, höchstens jedoch drei Tage lang, im GISA gespeichert werden.“
  * § 365a Abs 4: „Betrifft eine Eingabe bei der Behörde die Tätigkeit einer natürlichen Person als Gewerbeinhaber, Fortbetriebsberechtigter, Geschäftsführer, Filialgeschäftsführer oder befähigter Arbeitnehmer gemäß § 37 Abs. 1, so hat die Partei der Behörde die Sozialversicherungsnummer der betreffenden natürlichen Person bekanntzugeben.“
  * § 365a Abs 5 Satz 1: „Die Behörde ist zur Abfrage folgender Daten mittels automationsunterstützter Datenübermittlung befugt, soweit das Erfassen der Daten zur Vollziehung der gewerberechtlichen Vorschriften erforderlich ist:“
  * § 365a Abs 5 Z 1: „aus dem Zentralen Personenstandsregister Familienname, Vorname, Geburtsdatum, Geburtsort, Geschlecht, Staatsangehörigkeit und den Zeitpunkt des Todes der natürlichen Person;“
  * § 365a Abs 5 Z 2: „aus dem Zentralen Melderegister Familienname, Vorname, Geburtsdatum, Geburtsort, Geschlecht, Staatsangehörigkeit und die Wohnanschrift; die Berechtigung zur Abfrage des Zentralen Melderegisters umfasst auch Verknüpfungsabfragen im Sinne des § 16a Abs. 3 Meldegesetz 1991;“
  * § 365a Abs 5 Z 3: „aus dem Strafregister Daten über nicht getilgte strafgerichtliche Verurteilungen, auch wenn die verhängte Freiheitsstrafe drei Monate oder die Geldstrafe 180 Tagessätze nicht übersteigt;“
  * § 365a Abs 5 Z 4 Satz 1: „aus dem Datenbestand des Dachverbandes der Sozialversicherungsträger“
  * § 365a Abs 5 Z 4 lit a: „Sozialversicherungsnummern der im Abs. 4 genannten natürlichen Personen und Dienstgeberkontonummern von nach diesem Bundesgesetz zu bestellenden Geschäftsführern, die Arbeitnehmer sind, und“
  * § 365a Abs 5 Z 4 lit b: „Versicherungsdaten über Dienstverhältnisse; und“
  * § 365a Abs 5 Z 5: „aus dem Finanzstrafregister Daten über Finanzvergehen gemäß § 13 Abs. 2.“
  * § 365a Abs 5 Schlussteil Satz 1: „Der Bundesminister für Inneres ist verpflichtet, dem Bundesminister für Wissenschaft, Forschung und Wirtschaft zum Zweck des Aufbaus und der Führung von GISA in geeigneter elektronischer Form aus dem Zentralen Melderegister einmal die in Z 2 genannten Daten über natürliche Personen, die gemäß Abs. 1 und Abs. 2 Z 10 und gemäß § 365b Abs. 2 Z 3 in das GISA einzutragen sind und für die ein bPK berechnet worden ist, zu übermitteln.“
  * § 365a Abs 5 Schlussteil Satz 2: „Danach ist der Änderungsdienst gemäß § 16c Meldegesetz zu verwenden, wobei die Kosten im Einvernehmen zwischen dem Bundesminister für Inneres und dem Bundesminister für Wissenschaft, Forschung und Wirtschaft vereinbart werden.“
  * § 365a Abs 5 Schlussteil Satz 3: „Steht zum Zeitpunkt der Inbetriebnahme von GISA der Änderungsdienst noch nicht zur Verfügung, hat der Bundesminister für Inneres dem Bundesminister für Wissenschaft, Forschung und Wirtschaft vor Inanspruchnahme des Änderungsdienstes die in Z 2 genannten Daten über natürliche Personen, die gemäß Abs. 1 und Abs. 2 Z 10 und gemäß § 365b Abs. 2 Z 3 in das GISA einzutragen sind und für die ein bPK berechnet worden ist, aktualisiert in geeigneter elektronischer Form aus dem Zentralen Melderegister nochmals zu übermitteln.“
  * § 365a Abs 5 Schlussteil Satz 4: „Weiters ist der Bundesminister für Inneres verpflichtet, dem Bundesminister für Wissenschaft, Forschung und Wirtschaft ab Inbetriebnahme von GISA die Daten betreffend den Tag und Ort des Todes von natürlichen Personen, die gemäß Abs. 1 und Abs. 2 Z 10 und gemäß § 365b Abs. 2 Z 3 in das GISA einzutragen sind, aus dem Zentralen Personenstandsregister zu übermitteln.“
* **§ 365b GewO 1994:**
  * § 365b Abs 1 Satz 1: „Die Behörde hat andere Rechtsträger als natürliche Personen in das GISA einzutragen, die ein Gewerbe in der Funktion als Gewerbeinhaber oder Fortbetriebsberechtigte ausüben.“
  * § 365b Abs 1 Satz 2: „Hinsichtlich der genannten Rechtsträger sind folgende Daten in das GISA einzutragen:“
  * § 365b Abs 1 Z 1: „die Funktion, in der der Rechtsträger das Gewerbe ausübt,“
  * § 365b Abs 1 Z 2: „die genaue Bezeichnung des Gewerbes,“
  * § 365b Abs 1 Z 3: „der Standort der Gewerbeberechtigung und die Standorte weiterer Betriebsstätten,“
  * § 365b Abs 1 Z 4: „die für Zustellungen maßgebliche Geschäftsanschrift,“
  * § 365b Abs 1 Z 5: „das Datum des Entstehens und der Endigung der Gewerbeberechtigung und des Beginns und der Einstellung der Ausübung des Gewerbes in einer weiteren Betriebsstätte,“
  * § 365b Abs 1 Z 6: „die Art des Fortbetriebes,“
  * § 365b Abs 1 Z 7: „die Rechtsform,“
  * § 365b Abs 1 Z 8: „die GISA-Zahl und die Global Location Number (GLN),“
  * § 365b Abs 1 Z 9: „die Firma und die Firmenbuchnummer oder die ZVR-Zahl,“
  * § 365b Abs 1 Z 10 Satz 1: „beim Gewerbe des Immobilientreuhänders eine Haftungsabsicherung gemäß § 117 Abs. 7 sowie bei Gewerbetreibenden, die die Gewerbe Gewerbliche Vermögensberatung (§ 94 Z 75), sofern die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, oder Versicherungsvermittlung, sei es auch nur als Nebengewerbe oder als Nebentätigkeit (§ 94 Z 76), angemeldet haben, auch“
  * § 365b Abs 1 Z 10 lit a: „die Namen der vertretungsbefugten Mitglieder des Leitungsorgans (Hinweis auf das Firmenbuch),“
  * § 365b Abs 1 Z 10 lit b: „jene anderen Vertragsstaaten des EWR, in denen der Versicherungsvermittler tätig ist einschließlich die Adresse einer ausländischen Niederlassung, Familienname und Vorname des Repräsentanten dieser Niederlassung,“
  * § 365b Abs 1 Z 10 lit c: „die Bezeichnung, Rechtsform und Firmenbuchnummer die Haftung absichernder Unternehmen im Sinne des § 137c Abs. 1 oder 2,“
  * § 365b Abs 1 Z 10 lit d: „einen Hinweis, ob die Absicherung nach § 137c Abs. 1 oder 2 erfolgt,“
  * § 365b Abs 1 Z 10 lit e: „eine Haftungsabsicherung gemäß § 136a Abs. 12,“
  * § 365b Abs 1 Z 10 lit f: „gegebenenfalls entweder die Tätigkeit als Wertpapiervermittler oder als gebundener Vermittler,“
  * § 365b Abs 1 Z 10 lit g: „der Vermerk der Einleitung eines Entziehungsverfahrens und“
  * § 365b Abs 1 Z 10 lit h: „im Fall von Verständigungen gemäß § 137b Abs. 7, die in diesen enthaltenen Daten,“
  * § 365b Abs 1 Z 11: „einen Hinweis, ob das Gewerbe der Versicherungsvermittlung entweder in der Form … Versicherungsagent … oder in der Form … Versicherungsmakler und Berater in Versicherungsangelegenheiten … ausgeübt wird; bei Gewerblichen Vermögensberatern, sofern die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, dass Versicherungsvermittlung bezüglich Lebens- und Unfallversicherungen zulässig ist sowie bei Gewerbetreibenden, die die Versicherungsvermittlung als Nebengewerbe oder als Nebentätigkeit angemeldet haben, den Vermerk … Nebengewerbe … bzw. … Nebentätigkeit … , sowie in allen diesen Fällen die Ausübungsform entweder als … Versicherungsagent … oder als … Versicherungsmakler … ,“
  * § 365b Abs 1 Z 12: „alle Agenturverhältnisse eines Vermittlers einschließlich Versicherungszweig(e), wobei die Meldung gegenüber dem GISA über Abschluss und Beendigung auch durch das Versicherungsunternehmen und zwar auch in automationsunterstützter Form erfolgen kann,“
  * § 365b Abs 1 Z 13: „bei Gewerbetreibenden, die die Gewerbe Gewerbliche Vermögensberatung (§ 94 Z 75) sofern die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, oder Versicherungsvermittlung, sei es auch nur als Nebengewerbe oder als Nebentätigkeit (§ 94 Z 76), angemeldet haben, wenn eine Berechtigung zum Empfang von Prämien für ein Versicherungsunternehmen oder von für den Kunden bestimmten Beträgen besteht, das Bestehen dieser Empfangsberechtigung sowie der Name des Versicherungsunternehmens,“
  * § 365b Abs 1 Z 14: „bei Gewerbetreibenden, die das Baumeistergewerbe (§ 94 Z 5) oder ein dem Baumeistergewerbe entstammendes Teilgewerbe ausüben, der Bestand einer Haftpflichtversicherung im Sinne des § 99 Abs. 7,“
  * § 365b Abs 1 Z 15: „bei Versicherungsvermittlern im Sinne des § 137 Abs. 2, Immobilientreuhändern im Sinne des § 117, Gewerbetreibenden, die das Baumeistergewerbe (§ 94 Z 5) oder ein dem Baumeistergewerbe entstammendes Teilgewerbe ausüben und Gewerblichen Vermögensberatern im Sinne des § 136a das Ruhen und die Wiederaufnahme der Gewerbeausübung,“
  * § 365b Abs 1 Z 16: „bei Gewerbetreibenden, die zur Kreditvermittlung befugt sind, in welchen Mitgliedstaaten der EU oder Vertragsstaaten des EWR die betreffenden Kreditvermittler im Rahmen der Niederlassungsfreiheit oder der Dienstleistungsfreiheit ihre Tätigkeit ausüben und ob die Kreditvermittler gebunden sind oder nicht; im Falle von Mitteilungen gemäß § 136g die in diesen Mitteilungen enthaltenen Daten, und“
  * § 365b Abs 1 Z 17: „Vermerke über die Einleitung eines Entziehungsverfahrens gemäß § 87 Abs. 9 sowie die Einleitung eines Verfahrens des Widerrufs eines Geschäftsführers oder Filialgeschäftsführers gemäß § 91 Abs. 1 aus dem Grund des Abs. 1 Z 3a oder der Entfernung einer natürlichen Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, gemäß § 91 Abs. 2 aus dem Grund des Abs. 1 Z3a.“
  * § 365b Abs 2 Satz 1: „Weiters sind in das GISA einzutragen:“
  * § 365b Abs 2 Z 1: „Nachsichtsvermerke,“
  * § 365b Abs 2 Z 2: „die Gründe für die Endigung einer Gewerbeberechtigung,“
  * § 365b Abs 2 Z 3 Satz 1: „folgende Daten über natürliche Personen, denen ein maßgebender Einfluss auf den Betrieb der Geschäfte eines im GISA einzutragenden anderen Rechtsträgers als einer natürlichen Person zusteht:“
  * § 365b Abs 2 Z 3 lit a: „die in § 365a Abs. 1 Z 2 bis 4 genannten Daten,“
  * § 365b Abs 2 Z 3 lit b: „die in § 365a Abs. 2 Z 1 bis 6 und Z 11 genannten Daten,“
  * § 365b Abs 2 Z 3 lit c: „das Sterbedatum,“
  * § 365b Abs 2 Z 3 lit d Satz 1: „in Fällen, in denen ein Verfahren auf Erteilung einer Nachsicht von den Voraussetzungen für die Ausübung von Gewerben geführt wurde:“
  * § 365b Abs 2 Z 3 lit d lit aa: „Nachsichtsvermerke,“
  * § 365b Abs 2 Z 3 lit d lit bb: „Ausgang des Verfahrens, zuständige Behörde sowie das Datum und die Geschäftszahl der Erledigung.“
  * § 365b Abs 2 Z 3 lit d Schlussteil: „In Fällen, in denen das Verfahren auf Erteilen einer Nachsicht mit Abweisung, Zurückweisung oder Zurückziehen des Antrages geendet hat, hat die Behörde die Daten aus dem GISA nach Ablauf eines Jahres nach der Eintragung zu löschen.“
  * § 365b Abs 2 Z 4: „die in Abs. 1 Z 4, 7 und 9 sowie die in Abs. 2 Z 1 genannten Daten über andere Rechtsträger als natürliche Personen, denen ein maßgebender Einfluss auf den Betrieb der Geschäfte eines im GISA einzutragenden anderen Rechtsträgers als einer natürlichen Person zusteht,“
  * § 365b Abs 2 Z 5 Satz 1: „folgende Daten über andere Rechtsträger als natürliche Personen, bei denen ein Verfahren auf Erteilung einer Nachsicht von den Voraussetzungen für die Ausübung von Gewerben geführt wurde und die nicht nach Abs. 1 einzutragen sind:“
  * § 365b Abs 2 Z 5 lit a: „die in Abs. 1 Z 4, 7 und 9 sowie die in Abs. 2 Z 1 genannten Daten,“
  * § 365b Abs 2 Z 5 lit b: „Ausgang des Verfahrens, zuständige Behörde sowie das Datum und die Geschäftszahl der Erledigung.“
  * § 365b Abs 2 Z 5 Schlussteil: „In Fällen, in denen das Verfahren mit Abweisung, Zurückweisung oder Zurückziehen des Antrages geendet hat, hat die Behörde die Daten aus dem GISA nach Ablauf eines Jahres nach der Eintragung zu löschen.“
  * § 365b Abs 2 Z 6: „die Kennzahl Unternehmerregister (KUR),“
  * § 365b Abs 2 Z 7 Satz 1: „folgende Daten über andere Rechtsträger als natürliche Personen, zu denen ein Ausschluss von der Ausübung eines Gewerbes gemäß § 13 Abs. 8 eingetreten ist:“
  * § 365b Abs 2 Z 7 lit a: „die Firma, die Bezeichnung oder den Namen des Rechtsträgers,“
  * § 365b Abs 2 Z 7 lit b: „die Rechtsform,“
  * § 365b Abs 2 Z 7 lit c: „die für Zustellungen maßgebliche Geschäftsanschrift,“
  * § 365b Abs 2 Z 7 lit d: „die Firmenbuchnummer oder die ZVR-Zahl,“
  * § 365b Abs 2 Z 7 lit e: „die Global Location Number (GLN),“
  * § 365b Abs 2 Z 7 lit f: „der Umstand, dass ein Ausschluss von der Ausübung eines Gewerbes gemäß § 13 Abs. 8 vorliegt,“
  * § 365b Abs 2 Z 7 lit g: „das Datum des Eintretens des Ausschlusses und das Datum des Endes der Wirksamkeit des Ausschlusses.“
  * § 365b Abs 2 Z 7 Schlussteil: „Die Behörde hat die Daten aus dem GISA am Folgetag des Endes der Wirksamkeit des Ausschlusses oder am Folgetag, nachdem der Behörde bekannt geworden ist, dass der andere Rechtsträger als die natürliche Person rechtswirksam nicht mehr besteht, zu löschen.“
* **§ 365d GewO 1994:**
  * § 365d Satz 1: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort hat bei Gewerbetreibenden, die Pauschalreisen veranstalten oder verbundene Reiseleistungen vermitteln, bezüglich dieser Tätigkeiten folgende durch Verordnung gemäß § 127 Abs. 1 näher zu bestimmende Daten in das Reiseinsolvenzabsicherungsverzeichnis (GISA) einzutragen:“
  * § 365d Z 1: „Die Reiseleistungsausübungsberechtigung,“
  * § 365d Z 2: „den Umsatz,“
  * § 365d Z 3: „die Art und Höhe der Sicherheitsleistung,“
  * § 365d Z 4: „den die Sicherheit gewährenden Versicherer oder Garanten,“
  * § 365d Z 5: „das die Abwicklung von Ansprüchen gemäß § 127 Abs. 1 Z 1 und 2 vornehmende Unternehmen,“
  * § 365d Z 6: „die Zahlungsmodalitäten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* Die Sätze über gescheiterte Verfahren sagen ‚nach Ablauf eines Jahres nach der Eintragung‘, die Sätze über Ausschlüsse ‚am Folgetag‘. Beim Jahr ist die Löschung im Modell ab dem Tag nach dem Jahrestag fällig, beim
  Ausschluss genau am Folgetag.

## Befunde

* **Ins Register kommen bei natürlichen Personen das Geburtsdatum, bei allen Standort und GISA-Zahl; die Versicherungsdaten nur bei Vermittlern (`datenumfang`).**
* **Abgewiesene oder zurückgezogene Nachsichtsanträge stehen höchstens ein Jahr im Register (`loeschung_nach_einem_jahr`).**
* **Strafdaten dürfen nicht eingetragen werden, nur für höchstens drei Tage gespeichert (`strafdaten_drei_tage`).**
* **Wer wissen will, wer für seine Daten verantwortlich ist, bekommt die Auskunft binnen zwölf Wochen (`zustaendigen_verantwortlichen_erfragen`).**

## Annahmen

* Speichertage zählen ab dem Tag der Speicherung; der vierte Tag nach der Speicherung liegt jedenfalls außerhalb, der dritte ist offen.
* Die Zwölfwochenfrist ist eine Frist der Behörde; fällt ihr Ende auf einen freien Tag, ist offen, ob sie bis zum nächsten Werktag läuft.
* ‚Löschung‘ meint die Löschung aus dem GISA.

## Nicht modelliert

Die Organisation der Datenverarbeitung (Abs 1 Satz 1 und 2, Abs 3 Satz 1, 2 und 4 des § 365) und die Meldungen zwischen Bundesministern (§ 365a Abs 5 Schlussteil) betreffen nur die Behörden.

@nicht-modelliert 10007517/p365/abs1/satz1: Beschreibung der Registerführung, keine Rechtsfolge für Betriebe
@nicht-modelliert 10007517/p365/abs1/satz2: gemeinsame Verantwortlichkeit, Organisation der Behörden
@nicht-modelliert 10007517/p365/abs1/satz3: Verweis auf die §§ 365a, 365b und 365d, die die Eintragung regeln und dort gerechnet sind
@nicht-modelliert 10007517/p365/abs3/satz1: Auftragsverarbeiterfunktion der Stadt Wien
@nicht-modelliert 10007517/p365/abs3/satz2: Datenschutzpflichten der Stadt Wien als Auftragsverarbeiter
@nicht-modelliert 10007517/p365/abs3/satz4: Datensicherheit, Organisation der Stadt Wien
@nicht-modelliert 10007517/p365a/abs5/s1/satz1: Übermittlung aus dem Melderegister zwischen Bundesministern
@nicht-modelliert 10007517/p365a/abs5/s1/satz2: Änderungsdienst nach dem Meldegesetz, Verfahren zwischen Ministern
@nicht-modelliert 10007517/p365a/abs5/s1/satz3: Übergangsregel zur Inbetriebnahme, Verfahren zwischen Ministern
@nicht-modelliert 10007517/p365a/abs5/s1/satz4: Übermittlung von Sterbedaten zwischen Ministern

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 365, 365a, 365b, 365d GewO 1994 | `datenumfang`, `haftung_je_gewerbe`, `loeschung_nach_einem_jahr`, `loeschung_nach_ausschluss`, `strafdaten_drei_tage`, `zustaendigen_verantwortlichen_erfragen`

namespace AustrianLawLean.GewO.Gisa365

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

def fassung365 : Datum := ⟨2018, 10, 1⟩
def fassung365a : Datum := ⟨2024, 7, 23⟩
def fassung365d : Datum := ⟨2018, 10, 1⟩

/-! ## Datenarten -/

/-- § 365a Abs 1 Z 1 bis 20: natürliche Personen in Funktionen. -/
inductive NatAbs1 where
  | z1Funktion | z2Name | z3Grade | z4Geburtsdatum | z5Gewerbe | z6Standorte | z7Entstehen | z8Bestellung | z9BeginnEnde | z10Fortbetriebsart
  | z11GisaZahlGln | z12Firma
  /-- Z 13: Haftungsabsicherung des Immobilientreuhänders (§ 117 Abs 7). -/
  | z13Haftung117
  /-- Z 13 lit a bis g, nur bei Vermittlern. -/
  | z13aEwr | z13bHaftendeUnternehmen | z13cHinweis137c | z13dHaftung136a | z13eWertpapierOderGebunden | z13fEntziehungsvermerk | z13gVerstaendigungen137b
  | z14Form | z15Agenturverhaeltnisse | z16Empfangsberechtigung | z17Haftpflicht | z18Ruhen | z19Kreditvermittlung | z20Vermerke
  deriving DecidableEq, Repr

/-- § 365a Abs 2 Z 1 bis 13. -/
inductive NatAbs2 where
  | z1FrueherName | z2Geschlecht | z3Geburtsort | z4Wohnanschrift | z5Staatsangehoerigkeit | z6Sozialversicherungsnummer | z7Nachsicht | z8Anerkennung | z9Gruende
  | z10Verfahrensdaten | z11Bpk | z12Kur | z13Ausschlussdaten
  deriving DecidableEq, Repr

/-- § 365b Abs 1 Z 1 bis 17: andere Rechtsträger. -/
inductive RtAbs1 where
  | z1Funktion | z2Gewerbe | z3Standorte | z4Geschaeftsanschrift | z5Entstehen | z6Fortbetriebsart | z7Rechtsform | z8GisaZahlGln | z9Firma
  /-- Z 10: Haftungsabsicherung des Immobilientreuhänders (§ 117 Abs 7). -/
  | z10Haftung117
  /-- Z 10 lit a bis h, nur bei Vermittlern. -/
  | z10aLeitungsorgan | z10bEwr | z10cHaftendeUnternehmen | z10dHinweis137c | z10eHaftung136a | z10fWertpapierOderGebunden | z10gEntziehungsvermerk | z10hVerstaendigungen137b
  | z11Form | z12Agenturverhaeltnisse | z13Empfangsberechtigung | z14Haftpflicht | z15Ruhen | z16Kreditvermittlung | z17Vermerke
  deriving DecidableEq, Repr

/-- § 365b Abs 2 Z 1 bis 7. -/
inductive RtAbs2 where
  | z1Nachsicht | z2Gruende | z3PersonenMitEinfluss | z4RechtstraegerMitEinfluss | z5Nachsichtsverfahren | z6Kur | z7Ausschlussdaten
  deriving DecidableEq, Repr

/-- § 365d Z 1 bis 6: Reiseinsolvenzabsicherungsverzeichnis. -/
inductive Reise where
  | z1Berechtigung | z2Umsatz | z3Sicherheit | z4Versicherer | z5Abwickler | z6Zahlungsmodalitaeten
  deriving DecidableEq, Repr

/-! ## Wer und was eingetragen wird -/

/-- Die Funktion, in der eine natürliche Person auftritt. -/
inductive NatFunktion where
  | gewerbeinhaber
  | fortbetriebsberechtigt
  | geschaeftsfuehrer
  | filialgeschaeftsfuehrer
  /-- Zum Beispiel nur Arbeitnehmerin oder Arbeitnehmer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 365a Abs 1 Satz 1:** Einzutragen sind natürliche Personen, die als Gewerbeinhaber, Fortbetriebsberechtigte, Geschäftsführer oder Filialgeschäftsführer tätig sind; für andere sagt der Satz nichts
    (weitere Personen nennen Abs 2 und § 365b Abs 2).
    * @key 10007517/p365a/abs1/satz1 -/
def natuerlichEinzutragen (tag : Datum) (f : NatFunktion) : Option (Aussage Bool) :=
  seit fassung365a tag (match f with
    | .andere => .nichtGeregelt
    | _ => .gilt true)

/-- **§ 365b Abs 1 Satz 1:** Andere Rechtsträger nur als Gewerbeinhaber oder Fortbetriebsberechtigte.
    * @key 10007517/p365b/abs1/satz1 -/
def rechtstraegerEinzutragen (tag : Datum) (f : NatFunktion) : Option (Aussage Bool) :=
  seit fassung365a tag (match f with
    | .gewerbeinhaber | .fortbetriebsberechtigt => .gilt true
    | _ => .nichtGeregelt)

/-- Die Merkmale des Gewerbes, an die die besonderen Daten anknüpfen. -/
structure Merkmale where
  immobilientreuhaender : Bool
  /-- Versicherungsvermittlung (auch Nebengewerbe oder Nebentätigkeit). -/
  versicherungsvermittlung : Bool
  /-- Gewerbliche Vermögensberatung. -/
  vermoegensberatung : Bool
  /-- Die Versicherungsvermittlung ist im Gewerbeumfang der Vermögensberatung ausgeschlossen. -/
  versicherungAusgeschlossen : Bool
  /-- Berechtigt, Prämien oder Kundengelder zu empfangen. -/
  empfangsberechtigt : Bool
  /-- Baumeistergewerbe oder ein daraus entstammendes Teilgewerbe. -/
  baumeister : Bool
  /-- Zur Kreditvermittlung befugt. -/
  kreditvermittler : Bool

/-- Versicherungsvermittelnd nach Z 13, 14 und 16: eigens oder über die Vermögensberatung. -/
def Merkmale.vermittelt (m : Merkmale) : Bool := m.versicherungsvermittlung || (m.vermoegensberatung && !m.versicherungAusgeschlossen)

/-- Die Stelle sagt ja, wenn die Voraussetzung erfüllt ist, sonst nichts. -/
def wenn (b : Bool) : Aussage Bool := if b then .gilt true else .nichtGeregelt

/-- **§ 365a Abs 1 Z 1 bis 20:** Gehört die Datenart zum Eintrag einer natürlichen Person? Z 13 bis 19 nur bei den genannten Gewerben; sonst sagt der Satz nichts.
    * @key 10007517/p365a/abs1/satz2
    * @key 10007517/p365a/abs1/z1
    * @key 10007517/p365a/abs1/z2
    * @key 10007517/p365a/abs1/z3
    * @key 10007517/p365a/abs1/z4
    * @key 10007517/p365a/abs1/z5
    * @key 10007517/p365a/abs1/z6
    * @key 10007517/p365a/abs1/z7
    * @key 10007517/p365a/abs1/z8
    * @key 10007517/p365a/abs1/z9
    * @key 10007517/p365a/abs1/z10
    * @key 10007517/p365a/abs1/z11
    * @key 10007517/p365a/abs1/z12
    * @key 10007517/p365a/abs1/z13
    * @key 10007517/p365a/abs1/z13/lita
    * @key 10007517/p365a/abs1/z13/litb
    * @key 10007517/p365a/abs1/z13/litc
    * @key 10007517/p365a/abs1/z13/litd
    * @key 10007517/p365a/abs1/z13/lite
    * @key 10007517/p365a/abs1/z13/litf
    * @key 10007517/p365a/abs1/z13/litg
    * @key 10007517/p365a/abs1/z14
    * @key 10007517/p365a/abs1/z15
    * @key 10007517/p365a/abs1/z16
    * @key 10007517/p365a/abs1/z17
    * @key 10007517/p365a/abs1/z18
    * @key 10007517/p365a/abs1/z19
    * @key 10007517/p365a/abs1/z20 -/
def gehoertZuNatuerlich (tag : Datum) (m : Merkmale) (d : NatAbs1) : Option (Aussage Bool) :=
  seit fassung365a tag (wenn (match d with
    | .z13Haftung117 => m.immobilientreuhaender
    | .z13aEwr | .z13bHaftendeUnternehmen | .z13cHinweis137c | .z13eWertpapierOderGebunden | .z13fEntziehungsvermerk | .z13gVerstaendigungen137b => m.vermittelt
    | .z13dHaftung136a => m.vermittelt && m.vermoegensberatung
    | .z14Form => m.vermittelt
    | .z15Agenturverhaeltnisse => m.vermittelt
    | .z16Empfangsberechtigung => m.vermittelt && m.empfangsberechtigt
    | .z17Haftpflicht => m.baumeister
    | .z18Ruhen => m.versicherungsvermittlung || m.immobilientreuhaender || m.baumeister || m.vermoegensberatung
    | .z19Kreditvermittlung => m.kreditvermittler
    | _ => true))

/-- **§ 365b Abs 1 Z 1 bis 17:** Gehört die Datenart zum Eintrag eines anderen Rechtsträgers?
    * @key 10007517/p365b/abs1/satz2
    * @key 10007517/p365b/abs1/z1
    * @key 10007517/p365b/abs1/z2
    * @key 10007517/p365b/abs1/z3
    * @key 10007517/p365b/abs1/z4
    * @key 10007517/p365b/abs1/z5
    * @key 10007517/p365b/abs1/z6
    * @key 10007517/p365b/abs1/z7
    * @key 10007517/p365b/abs1/z8
    * @key 10007517/p365b/abs1/z9
    * @key 10007517/p365b/abs1/z10
    * @key 10007517/p365b/abs1/z10/lita
    * @key 10007517/p365b/abs1/z10/litb
    * @key 10007517/p365b/abs1/z10/litc
    * @key 10007517/p365b/abs1/z10/litd
    * @key 10007517/p365b/abs1/z10/lite
    * @key 10007517/p365b/abs1/z10/litf
    * @key 10007517/p365b/abs1/z10/litg
    * @key 10007517/p365b/abs1/z10/lith
    * @key 10007517/p365b/abs1/z11
    * @key 10007517/p365b/abs1/z12
    * @key 10007517/p365b/abs1/z13
    * @key 10007517/p365b/abs1/z14
    * @key 10007517/p365b/abs1/z15
    * @key 10007517/p365b/abs1/z16
    * @key 10007517/p365b/abs1/z17 -/
def gehoertZuRechtstraeger (tag : Datum) (m : Merkmale) (d : RtAbs1) : Option (Aussage Bool) :=
  seit fassung365a tag (wenn (match d with
    | .z10Haftung117 => m.immobilientreuhaender
    | .z10aLeitungsorgan | .z10bEwr | .z10cHaftendeUnternehmen | .z10dHinweis137c | .z10fWertpapierOderGebunden | .z10gEntziehungsvermerk | .z10hVerstaendigungen137b => m.vermittelt
    | .z10eHaftung136a => m.vermittelt && m.vermoegensberatung
    | .z11Form => m.vermittelt
    | .z12Agenturverhaeltnisse => m.vermittelt
    | .z13Empfangsberechtigung => m.vermittelt && m.empfangsberechtigt
    | .z14Haftpflicht => m.baumeister
    | .z15Ruhen => m.versicherungsvermittlung || m.immobilientreuhaender || m.baumeister || m.vermoegensberatung
    | .z16Kreditvermittlung => m.kreditvermittler
    | _ => true))

/-- Die Anlässe der weiteren Eintragungen (§ 365a Abs 2, § 365b Abs 2). -/
inductive Anlass2 where
  /-- Die Person ist nach Abs 1 eingetragen. -/
  | eingetragen
  /-- Ein Verfahren über Befähigung, Nachsicht, Anerkennung oder Gleichhaltung wurde geführt und die Person ist nicht nach Abs 1 einzutragen. -/
  | verfahrenOhneEintragung
  /-- Ein Ausschluss nach § 13 Abs 8 ist eingetreten. -/
  | ausschluss13Abs8
  deriving DecidableEq, Repr

/-- **§ 365a Abs 2:** Welche Angaben des Abs 2 eingetragen werden. Z 10 betrifft Verfahren von Personen, die nicht nach Abs 1 einzutragen sind, Z 13 den Ausschluss; die übrigen ergänzen den Eintrag.
    * @key 10007517/p365a/abs2/satz1
    * @key 10007517/p365a/abs2/z1
    * @key 10007517/p365a/abs2/z2
    * @key 10007517/p365a/abs2/z3
    * @key 10007517/p365a/abs2/z4
    * @key 10007517/p365a/abs2/z5
    * @key 10007517/p365a/abs2/z6
    * @key 10007517/p365a/abs2/z7
    * @key 10007517/p365a/abs2/z8
    * @key 10007517/p365a/abs2/z9
    * @key 10007517/p365a/abs2/z10
    * @key 10007517/p365a/abs2/z10/lita
    * @key 10007517/p365a/abs2/z10/litb
    * @key 10007517/p365a/abs2/z11
    * @key 10007517/p365a/abs2/z12
    * @key 10007517/p365a/abs2/z13
    * @key 10007517/p365a/abs2/z13/lita
    * @key 10007517/p365a/abs2/z13/litb
    * @key 10007517/p365a/abs2/z13/litc -/
def weitereNatuerlich (tag : Datum) (a : Anlass2) (d : NatAbs2) : Option (Aussage Bool) :=
  seit fassung365a tag (wenn (match d with
    | .z10Verfahrensdaten => a == .verfahrenOhneEintragung
    | .z13Ausschlussdaten => a == .ausschluss13Abs8
    | _ => a == .eingetragen))

/-- **§ 365b Abs 2:** Weitere Angaben bei anderen Rechtsträgern.
    * @key 10007517/p365b/abs2/satz1
    * @key 10007517/p365b/abs2/z1
    * @key 10007517/p365b/abs2/z2
    * @key 10007517/p365b/abs2/z3
    * @key 10007517/p365b/abs2/z3/lita
    * @key 10007517/p365b/abs2/z3/litb
    * @key 10007517/p365b/abs2/z3/litc
    * @key 10007517/p365b/abs2/z3/litd
    * @key 10007517/p365b/abs2/z3/litd/litaa
    * @key 10007517/p365b/abs2/z3/litd/litbb
    * @key 10007517/p365b/abs2/z4
    * @key 10007517/p365b/abs2/z5
    * @key 10007517/p365b/abs2/z5/lita
    * @key 10007517/p365b/abs2/z5/litb
    * @key 10007517/p365b/abs2/z6
    * @key 10007517/p365b/abs2/z7
    * @key 10007517/p365b/abs2/z7/lita
    * @key 10007517/p365b/abs2/z7/litb
    * @key 10007517/p365b/abs2/z7/litc
    * @key 10007517/p365b/abs2/z7/litd
    * @key 10007517/p365b/abs2/z7/lite
    * @key 10007517/p365b/abs2/z7/litf
    * @key 10007517/p365b/abs2/z7/litg -/
def weitereRechtstraeger (tag : Datum) (a : Anlass2) (d : RtAbs2) : Option (Aussage Bool) :=
  seit fassung365a tag (wenn (match d with
    | .z5Nachsichtsverfahren => a == .verfahrenOhneEintragung
    | .z7Ausschlussdaten => a == .ausschluss13Abs8
    | _ => a == .eingetragen))

/-- **§ 365d:** Bei Pauschalreisen und verbundenen Reiseleistungen sind die Daten Z 1 bis 6 einzutragen (näher durch Verordnung).
    * @key 10007517/p365d/t1/satz1
    * @key 10007517/p365d/z1
    * @key 10007517/p365d/z2
    * @key 10007517/p365d/z3
    * @key 10007517/p365d/z4
    * @key 10007517/p365d/z5
    * @key 10007517/p365d/z6 -/
def reiseDaten (tag : Datum) (veranstaltetPauschalreisenOderVermitteltVerbundene : Bool) : Option (Aussage (List Reise)) :=
  seit fassung365d tag (
    if veranstaltetPauschalreisenOderVermitteltVerbundene then .gilt [.z1Berechtigung, .z2Umsatz, .z3Sicherheit, .z4Versicherer, .z5Abwickler, .z6Zahlungsmodalitaeten]
    else .nichtGeregelt)

/-! ## Löschung -/

/-- Wie ein Verfahren über Befähigung, Nachsicht, Anerkennung oder Gleichhaltung endete. -/
inductive Verfahrensende where
  | stattgegeben
  | abweisung
  | zurueckweisung
  | untersagung
  | zurueckziehung
  deriving DecidableEq, Repr

/-- Bei diesem Ende ist zu löschen. Die Untersagung ist nur in § 365a genannt. -/
def Verfahrensende.loeschungNatuerlich : Verfahrensende → Bool
  | .stattgegeben => false
  | _ => true

/-- **§ 365a Abs 2 Z 10 Schlussteil:** Nach Ablauf eines Jahres nach der Eintragung zu löschen.
    * @key 10007517/p365a/abs2/z10/s1 -/
def loeschenNatuerlichVerfahren (tag : Datum) (e : Verfahrensende) (eingetragen heute : Datum) : Option Bool :=
  seit fassung365a tag (e.loeschungNatuerlich && Datum.lt (Datum.plusJahre eingetragen 1) heute)

/-- **§ 365b Abs 2 Z 3 lit d Schlussteil und Z 5 Schlussteil:** Ebenso bei anderen Rechtsträgern, aber nicht bei Untersagung (dort nicht genannt): dann ist offen.
    * @key 10007517/p365b/abs2/z3/litd/s1
    * @key 10007517/p365b/abs2/z5/s1 -/
def loeschenRechtstraegerVerfahren (tag : Datum) (e : Verfahrensende) (eingetragen heute : Datum) : Option (Aussage Bool) :=
  seit fassung365a tag (match e with
    | .untersagung => .nichtGeregelt
    | .stattgegeben => .gilt false
    | _ => .gilt (Datum.lt (Datum.plusJahre eingetragen 1) heute))

/-- **§ 365a Abs 2 Z 13 Schlussteil und § 365b Abs 2 Z 7 Schlussteil:** Am Folgetag des Ausschlussendes oder des Tages, an dem der Tod oder das Ende des Rechtsträgers bekannt wurde.
    * @key 10007517/p365a/abs2/z13/s1
    * @key 10007517/p365b/abs2/z7/s1 -/
def loeschtagAusschluss (tag : Datum) (ausschlussEnde todOderEndeBekannt : Option Datum) : Option (Option Datum) :=
  seit fassung365a tag (
    match ausschlussEnde, todOderEndeBekannt with
    | some a, some t => some (Datum.folgetag (if Datum.lt t a then t else a))
    | some a, none => some a.folgetag
    | none, some t => some t.folgetag
    | none, none => none)

/-- **§ 365a Abs 3:** Strafgerichtliche Verurteilungen dürfen nicht eingetragen werden.
    * @key 10007517/p365a/abs3/satz1 -/
def strafdatenEintragbar (tag : Datum) : Option Bool := seit fassung365a tag false

/-- **§ 365a Abs 3 Satz 2:** Speichern nur zum amtlichen Gebrauch im Verfahren, höchstens drei Tage lang. Am dritten Tag nach der Speicherung ist offen, am vierten unzulässig.
    * @key 10007517/p365a/abs3/satz2 -/
def strafdatenSpeicherbar (tag : Datum) (verfahrenDerBehoerde : Bool) (seitTag heute : Datum) : Option Wertung :=
  seit fassung365a tag (
    if !verfahrenDerBehoerde then .nein
    else if Datum.le heute (Datum.plusTage seitTag 2) then .ja
    else if Datum.le heute (Datum.plusTage seitTag 3) then .offen
    else .nein)

/-! ## § 365a Abs 4 und 5 -/

/-- Die abfragbaren Angaben. -/
inductive Abfragedatum where
  | name | geburtsdatum | geburtsort | geschlecht | staatsangehoerigkeit | todeszeitpunkt | wohnanschrift
  | nichtGetilgteVerurteilungen | versicherungsUndDienstgeberkontonummern | dienstverhaeltnisse | finanzvergehen13Abs2
  deriving DecidableEq, Repr

/-- **§ 365a Abs 4:** Bei Eingaben über die Tätigkeit dieser Personen hat die Partei die Sozialversicherungsnummer anzugeben.
    * @key 10007517/p365a/abs4 -/
def svNummerAnzugeben (tag : Datum) (eingabeUeberTaetigkeit : Bool) (f : NatFunktion) (befaehigterArbeitnehmer37 : Bool) : Option (Aussage Bool) :=
  seit fassung365a tag (
    if eingabeUeberTaetigkeit && (befaehigterArbeitnehmer37 || f != .andere) then .gilt true else .nichtGeregelt)

/-- Die Register, aus denen die Behörde abfragen darf. -/
inductive Register where
  | personenstand
  | melderegister
  | strafregister
  | sozialversicherung
  | finanzstrafregister
  deriving DecidableEq, Repr

/-- **§ 365a Abs 5 Z 1 bis 5:** Welche Daten die Behörde aus dem Register abfragen darf, soweit das Erfassen erforderlich ist; sonst keine.
    * @key 10007517/p365a/abs5/satz1
    * @key 10007517/p365a/abs5/z1
    * @key 10007517/p365a/abs5/z2
    * @key 10007517/p365a/abs5/z3
    * @key 10007517/p365a/abs5/z4
    * @key 10007517/p365a/abs5/z4/lita
    * @key 10007517/p365a/abs5/z4/litb
    * @key 10007517/p365a/abs5/z5 -/
def abfrageDaten (tag : Datum) (r : Register) (erforderlich : Bool) : Option (List Abfragedatum) :=
  seit fassung365a tag (
    if !erforderlich then []
    else match r with
      | .personenstand => [.name, .geburtsdatum, .geburtsort, .geschlecht, .staatsangehoerigkeit, .todeszeitpunkt]
      | .melderegister => [.name, .geburtsdatum, .geburtsort, .geschlecht, .staatsangehoerigkeit, .wohnanschrift]
      | .strafregister => [.nichtGetilgteVerurteilungen]
      | .sozialversicherung => [.versicherungsUndDienstgeberkontonummern, .dienstverhaeltnisse]
      | .finanzstrafregister => [.finanzvergehen13Abs2])

/-! ## § 365 Abs 2 und 3 -/

/-- Was ein Verantwortlicher mit der Anfrage einer betroffenen Person tut. -/
inductive Anfrage where
  | pflichtenErfuellen
  | anZustaendigenVerweisen
  deriving DecidableEq, Repr

/-- **§ 365 Abs 2:** Die DSGVO-Pflichten hat der Verantwortliche, der das Verfahren führt oder die Maßnahme setzt; ein unzuständiger verweist an den zuständigen.
    * @key 10007517/p365/abs2/satz1
    * @key 10007517/p365/abs2/satz2 -/
def dsgvoAnfrage (tag : Datum) (datenAusEigenemVerfahren : Bool) : Option Anfrage :=
  seit fassung365 tag (if datenAusEigenemVerfahren then .pflichtenErfuellen else .anZustaendigenVerweisen)

/-- Das Ende der Zwölfwochenfrist des § 365 Abs 3 Satz 3. -/
def auskunftFristEnde (antrag : Datum) : Datum := Datum.plusTage antrag 84

/-- **§ 365 Abs 3 Satz 3:** Der Minister gibt die Auskünfte zum Verantwortlichen binnen zwölf Wochen. Fällt das Ende auf einen freien Tag, ist offen.
    * @key 10007517/p365/abs3/satz3 -/
def auskunftRechtzeitig (tag : Datum) (antrag erledigt : Datum) : Option Wertung :=
  seit fassung365 tag (rechtzeitigMitOderOhneVerschiebung (auskunftFristEnde antrag) erledigt)

/-! ## Sätze -/

/-- Ein Gewerbe ohne besondere Merkmale. -/
def ohneMerkmale : Merkmale := ⟨false, false, false, false, false, false, false⟩

/-- **§§ 365a, 365b Abs 1:** Grunddaten immer, besondere Daten nur beim passenden Gewerbe; wen ein Satz nicht nennt, dazu sagt er nichts. -/
theorem datenumfang :
    let t := fassung365a
    let v : Merkmale := { ohneMerkmale with versicherungsvermittlung := true }
    let g : Merkmale := { ohneMerkmale with vermoegensberatung := true }
    natuerlichEinzutragen t .geschaeftsfuehrer = some (.gilt true) ∧ natuerlichEinzutragen t .andere = some .nichtGeregelt ∧
    rechtstraegerEinzutragen t .gewerbeinhaber = some (.gilt true) ∧ rechtstraegerEinzutragen t .geschaeftsfuehrer = some .nichtGeregelt ∧
    gehoertZuNatuerlich t ohneMerkmale .z4Geburtsdatum = some (.gilt true) ∧ gehoertZuNatuerlich t ohneMerkmale .z14Form = some .nichtGeregelt ∧
    gehoertZuNatuerlich t v .z14Form = some (.gilt true) ∧ gehoertZuNatuerlich t v .z16Empfangsberechtigung = some .nichtGeregelt ∧
    gehoertZuNatuerlich t { v with empfangsberechtigt := true } .z16Empfangsberechtigung = some (.gilt true) ∧
    gehoertZuNatuerlich t g .z14Form = some (.gilt true) ∧ gehoertZuNatuerlich t g .z15Agenturverhaeltnisse = some (.gilt true) ∧
    gehoertZuNatuerlich t { g with versicherungAusgeschlossen := true } .z14Form = some .nichtGeregelt ∧
    gehoertZuNatuerlich t { g with versicherungAusgeschlossen := true } .z15Agenturverhaeltnisse = some .nichtGeregelt ∧
    gehoertZuNatuerlich t { g with versicherungAusgeschlossen := true } .z18Ruhen = some (.gilt true) ∧
    gehoertZuRechtstraeger t { ohneMerkmale with baumeister := true } .z14Haftpflicht = some (.gilt true) ∧
    gehoertZuRechtstraeger t { ohneMerkmale with kreditvermittler := true } .z16Kreditvermittlung = some (.gilt true) ∧
    weitereNatuerlich t .eingetragen .z4Wohnanschrift = some (.gilt true) ∧ weitereNatuerlich t .eingetragen .z13Ausschlussdaten = some .nichtGeregelt ∧
    weitereNatuerlich t .ausschluss13Abs8 .z13Ausschlussdaten = some (.gilt true) ∧
    weitereRechtstraeger t .eingetragen .z3PersonenMitEinfluss = some (.gilt true) ∧
    weitereRechtstraeger t .verfahrenOhneEintragung .z5Nachsichtsverfahren = some (.gilt true) ∧
    reiseDaten t true = some (.gilt [.z1Berechtigung, .z2Umsatz, .z3Sicherheit, .z4Versicherer, .z5Abwickler, .z6Zahlungsmodalitaeten]) ∧
    reiseDaten t false = some .nichtGeregelt ∧ gehoertZuNatuerlich ⟨2024, 7, 22⟩ v .z14Form = none := by decide

set_option maxRecDepth 20000 in
/-- Jedes Merkmal öffnet seine Datenarten für sich allein; Grunddaten brauchen keines. Die Buchstaben der Z 13 bzw. Z 10 gelten nur für Vermittler, die Haftung nach § 117 Abs 7 nur für Immobilientreuhänder. -/
theorem merkmale_einzeln :
    let t := fassung365a
    let i : Merkmale := { ohneMerkmale with immobilientreuhaender := true }
    let v : Merkmale := { ohneMerkmale with versicherungsvermittlung := true }
    let g : Merkmale := { ohneMerkmale with vermoegensberatung := true }
    let nat : List NatAbs1 := [.z13aEwr, .z13bHaftendeUnternehmen, .z13cHinweis137c, .z13eWertpapierOderGebunden, .z13fEntziehungsvermerk, .z13gVerstaendigungen137b, .z14Form, .z15Agenturverhaeltnisse]
    let rt : List RtAbs1 := [.z10aLeitungsorgan, .z10bEwr, .z10cHaftendeUnternehmen, .z10dHinweis137c, .z10fWertpapierOderGebunden, .z10gEntziehungsvermerk, .z10hVerstaendigungen137b, .z11Form, .z12Agenturverhaeltnisse]
    nat.map (gehoertZuNatuerlich t v) = List.replicate 8 (some (.gilt true)) ∧ nat.map (gehoertZuNatuerlich t g) = List.replicate 8 (some (.gilt true)) ∧
    nat.map (gehoertZuNatuerlich t i) = List.replicate 8 (some .nichtGeregelt) ∧ nat.map (gehoertZuNatuerlich t ohneMerkmale) = List.replicate 8 (some .nichtGeregelt) ∧
    rt.map (gehoertZuRechtstraeger t v) = List.replicate 9 (some (.gilt true)) ∧ rt.map (gehoertZuRechtstraeger t g) = List.replicate 9 (some (.gilt true)) ∧
    rt.map (gehoertZuRechtstraeger t i) = List.replicate 9 (some .nichtGeregelt) ∧ rt.map (gehoertZuRechtstraeger t ohneMerkmale) = List.replicate 9 (some .nichtGeregelt) := by decide +kernel

set_option maxRecDepth 20000 in
/-- Die Haftung nach § 117 Abs 7 und nach § 136a Abs 12 und die übrigen bedingten Datenarten. -/
theorem haftung_je_gewerbe :
    let t := fassung365a
    let i : Merkmale := { ohneMerkmale with immobilientreuhaender := true }
    let v : Merkmale := { ohneMerkmale with versicherungsvermittlung := true }
    let b : Merkmale := { ohneMerkmale with baumeister := true }
    let g : Merkmale := { ohneMerkmale with vermoegensberatung := true }
    gehoertZuNatuerlich t i .z13Haftung117 = some (.gilt true) ∧ gehoertZuRechtstraeger t i .z10Haftung117 = some (.gilt true) ∧
    gehoertZuNatuerlich t v .z13Haftung117 = some .nichtGeregelt ∧ gehoertZuRechtstraeger t v .z10Haftung117 = some .nichtGeregelt ∧
    gehoertZuNatuerlich t g .z13dHaftung136a = some (.gilt true) ∧ gehoertZuRechtstraeger t g .z10eHaftung136a = some (.gilt true) ∧
    gehoertZuNatuerlich t v .z13dHaftung136a = some .nichtGeregelt ∧ gehoertZuRechtstraeger t v .z10eHaftung136a = some .nichtGeregelt ∧
    gehoertZuNatuerlich t { g with versicherungAusgeschlossen := true } .z13dHaftung136a = some .nichtGeregelt ∧
    gehoertZuRechtstraeger t { g with versicherungAusgeschlossen := true } .z10eHaftung136a = some .nichtGeregelt ∧
    [NatAbs1.z16Empfangsberechtigung, .z17Haftpflicht, .z19Kreditvermittlung].map (gehoertZuNatuerlich t ohneMerkmale) = List.replicate 3 (some .nichtGeregelt) ∧
    [RtAbs1.z13Empfangsberechtigung, .z14Haftpflicht, .z15Ruhen, .z16Kreditvermittlung].map (gehoertZuRechtstraeger t ohneMerkmale) = List.replicate 4 (some .nichtGeregelt) ∧
    gehoertZuNatuerlich t ohneMerkmale .z18Ruhen = some .nichtGeregelt ∧ gehoertZuRechtstraeger t ohneMerkmale .z2Gewerbe = some (.gilt true) ∧
    gehoertZuRechtstraeger t v .z13Empfangsberechtigung = some .nichtGeregelt ∧
    gehoertZuRechtstraeger t { v with empfangsberechtigt := true } .z13Empfangsberechtigung = some (.gilt true) ∧
    gehoertZuRechtstraeger t { ohneMerkmale with empfangsberechtigt := true } .z13Empfangsberechtigung = some .nichtGeregelt ∧
    [i, v, b, g].map (fun m => gehoertZuNatuerlich t m .z18Ruhen) = List.replicate 4 (some (.gilt true)) ∧
    [i, v, b, g].map (fun m => gehoertZuRechtstraeger t m .z15Ruhen) = List.replicate 4 (some (.gilt true)) := by decide +kernel

/-- Weitere Angaben: Jede Datenart gehört zu genau einem Anlass. -/
theorem weitere_angaben_je_anlass :
    let t := fassung365a
    weitereNatuerlich t .verfahrenOhneEintragung .z10Verfahrensdaten = some (.gilt true) ∧ weitereNatuerlich t .eingetragen .z10Verfahrensdaten = some .nichtGeregelt ∧
    weitereNatuerlich t .verfahrenOhneEintragung .z2Geschlecht = some .nichtGeregelt ∧
    weitereRechtstraeger t .eingetragen .z7Ausschlussdaten = some .nichtGeregelt ∧ weitereRechtstraeger t .ausschluss13Abs8 .z7Ausschlussdaten = some (.gilt true) ∧
    weitereRechtstraeger t .eingetragen .z6Kur = some (.gilt true) ∧ weitereRechtstraeger t .verfahrenOhneEintragung .z6Kur = some .nichtGeregelt ∧
    weitereRechtstraeger t .ausschluss13Abs8 .z6Kur = some .nichtGeregelt ∧
    loeschenRechtstraegerVerfahren t .stattgegeben ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ = some (.gilt false) ∧
    loeschenRechtstraegerVerfahren t .abweisung ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some (.gilt false) := by decide

/-- Ein Jahr ab Eintragung, samt Tag davor und danach. -/
theorem loeschung_nach_einem_jahr :
    let t := fassung365a
    let e : Datum := ⟨2027, 3, 1⟩
    loeschenNatuerlichVerfahren t .abweisung e ⟨2028, 3, 1⟩ = some false ∧ loeschenNatuerlichVerfahren t .abweisung e ⟨2028, 3, 2⟩ = some true ∧
    loeschenNatuerlichVerfahren t .untersagung e ⟨2028, 3, 2⟩ = some true ∧ loeschenNatuerlichVerfahren t .stattgegeben e ⟨2030, 1, 1⟩ = some false ∧
    loeschenRechtstraegerVerfahren t .zurueckweisung e ⟨2028, 3, 2⟩ = some (.gilt true) ∧
    loeschenRechtstraegerVerfahren t .untersagung e ⟨2028, 3, 2⟩ = some .nichtGeregelt ∧
    loeschenNatuerlichVerfahren ⟨2024, 7, 22⟩ .abweisung e e = none := by decide

/-- Am Folgetag, auch beim früheren Tod. -/
theorem loeschung_nach_ausschluss :
    let t := fassung365a
    loeschtagAusschluss t (some ⟨2027, 3, 1⟩) none = some (some ⟨2027, 3, 2⟩) ∧
    loeschtagAusschluss t (some ⟨2027, 3, 1⟩) (some ⟨2027, 2, 1⟩) = some (some ⟨2027, 2, 2⟩) ∧
    loeschtagAusschluss t none (some ⟨2027, 3, 31⟩) = some (some ⟨2027, 4, 1⟩) ∧
    loeschtagAusschluss t none none = some none ∧ loeschtagAusschluss ⟨2024, 7, 22⟩ none none = none := by decide

/-- Drei Tage: bis zum zweiten Tag sicher, der dritte offen, der vierte nicht mehr. -/
theorem strafdaten_drei_tage :
    let t := fassung365a
    let s : Datum := ⟨2027, 3, 1⟩
    strafdatenEintragbar t = some false ∧ strafdatenSpeicherbar t true s ⟨2027, 3, 3⟩ = some .ja ∧
    strafdatenSpeicherbar t true s ⟨2027, 3, 4⟩ = some .offen ∧ strafdatenSpeicherbar t true s ⟨2027, 3, 5⟩ = some .nein ∧
    strafdatenSpeicherbar t false s s = some .nein ∧ strafdatenEintragbar ⟨2024, 7, 22⟩ = none := by decide

set_option maxRecDepth 10000 in
/-- SV-Nummer, Abfragen, Verantwortliche. -/
theorem zustaendigen_verantwortlichen_erfragen :
    let t := fassung365a
    svNummerAnzugeben t true .geschaeftsfuehrer false = some (.gilt true) ∧ svNummerAnzugeben t true .andere true = some (.gilt true) ∧
    svNummerAnzugeben t true .andere false = some .nichtGeregelt ∧ svNummerAnzugeben t false .gewerbeinhaber false = some .nichtGeregelt ∧
    abfrageDaten t .strafregister true = some [.nichtGetilgteVerurteilungen] ∧
    abfrageDaten t .personenstand true = some [.name, .geburtsdatum, .geburtsort, .geschlecht, .staatsangehoerigkeit, .todeszeitpunkt] ∧
    abfrageDaten t .melderegister true = some [.name, .geburtsdatum, .geburtsort, .geschlecht, .staatsangehoerigkeit, .wohnanschrift] ∧ abfrageDaten t .melderegister false = some [] ∧
    abfrageDaten t .finanzstrafregister true = some [.finanzvergehen13Abs2] ∧ (abfrageDaten t .personenstand true).map List.length = some 6 ∧
    (abfrageDaten t .melderegister true).map (List.contains · .wohnanschrift) = some true ∧ (abfrageDaten t .sozialversicherung true).map List.length = some 2 ∧
    dsgvoAnfrage t true = some .pflichtenErfuellen ∧ dsgvoAnfrage t false = some .anZustaendigenVerweisen ∧
    auskunftFristEnde ⟨2027, 3, 1⟩ = ⟨2027, 5, 24⟩ ∧
    auskunftRechtzeitig t ⟨2027, 3, 1⟩ ⟨2027, 5, 24⟩ = some .ja ∧ auskunftRechtzeitig t ⟨2027, 3, 1⟩ ⟨2027, 5, 26⟩ = some .nein ∧
    auskunftRechtzeitig ⟨2018, 9, 30⟩ t t = none := by decide

set_option maxRecDepth 20000 in
/-- Beginn der Fassungen der §§ 365, 365a, 365b und 365d. -/
theorem beginn_365_bis_365d :
    (natuerlichEinzutragen ⟨2024, 7, 23⟩ .andere).isSome = true ∧ (natuerlichEinzutragen ⟨2024, 7, 22⟩ .andere).isSome = false ∧
    (rechtstraegerEinzutragen ⟨2024, 7, 23⟩ .andere).isSome = true ∧ (rechtstraegerEinzutragen ⟨2024, 7, 22⟩ .andere).isSome = false ∧
    (gehoertZuNatuerlich ⟨2024, 7, 23⟩ ohneMerkmale .z2Name).isSome = true ∧ (gehoertZuNatuerlich ⟨2024, 7, 22⟩ ohneMerkmale .z2Name).isSome = false ∧
    (gehoertZuRechtstraeger ⟨2024, 7, 23⟩ ohneMerkmale .z2Gewerbe).isSome = true ∧ (gehoertZuRechtstraeger ⟨2024, 7, 22⟩ ohneMerkmale .z2Gewerbe).isSome = false ∧
    (weitereNatuerlich ⟨2024, 7, 23⟩ .eingetragen .z2Geschlecht).isSome = true ∧ (weitereNatuerlich ⟨2024, 7, 22⟩ .eingetragen .z2Geschlecht).isSome = false ∧
    (weitereRechtstraeger ⟨2024, 7, 23⟩ .eingetragen .z6Kur).isSome = true ∧ (weitereRechtstraeger ⟨2024, 7, 22⟩ .eingetragen .z6Kur).isSome = false ∧
    (loeschenRechtstraegerVerfahren ⟨2024, 7, 23⟩ .abweisung ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩).isSome = true ∧ (loeschenRechtstraegerVerfahren ⟨2024, 7, 22⟩ .abweisung ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩).isSome = false ∧
    (strafdatenSpeicherbar ⟨2024, 7, 23⟩ true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩).isSome = true ∧ (strafdatenSpeicherbar ⟨2024, 7, 22⟩ true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩).isSome = false ∧
    (svNummerAnzugeben ⟨2024, 7, 23⟩ true .andere true).isSome = true ∧ (svNummerAnzugeben ⟨2024, 7, 22⟩ true .andere true).isSome = false ∧
    (abfrageDaten ⟨2024, 7, 23⟩ .strafregister true).isSome = true ∧ (abfrageDaten ⟨2024, 7, 22⟩ .strafregister true).isSome = false ∧
    (reiseDaten ⟨2018, 10, 1⟩ true).isSome = true ∧ (reiseDaten ⟨2018, 9, 30⟩ true).isSome = false ∧
    (dsgvoAnfrage ⟨2018, 10, 1⟩ true).isSome = true ∧ (dsgvoAnfrage ⟨2018, 9, 30⟩ true).isSome = false ∧
    (auskunftRechtzeitig ⟨2018, 10, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩).isSome = true ∧ (auskunftRechtzeitig ⟨2018, 9, 30⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Gisa365
