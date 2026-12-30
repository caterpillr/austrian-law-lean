import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.EStG.Tarif

/-!
# Tarif, Absetzbeträge und Inflationsanpassung: Stellen von § 33 und § 33a EStG 1988

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 33 (`NOR40282717`), § 33a (`NOR40247560`).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 33 `NOR40279893`.

§ 33 ist der längste Paragraph dieses Teils des Gesetzes: der Tarif (Abs 1), die Inflationsanpassung (Abs 1a), die Reihenfolge der Abzüge (Abs 2), Kinderabsetzbetrag (Abs 3), Familienbonus Plus (Abs 3a), Alleinverdiener-, Alleinerzieher- und Unterhaltsabsetzbetrag (Abs 4), Verkehrsabsetzbetrag und Pendlereuro (Abs 5), Pensionistenabsetzbetrag (Abs 6), Kindermehrbetrag und Erstattung (Abs 7 und 8) und der Durchschnittssteuersatz (Abs 10); § 33a regelt die Inflationsanpassung. Der Tarif und die Absetzbeträge sind in den Modulen `EStG.Tarif` und `EStG.Absetzbetraege` (mit `EStG.AbsetzbetraegeAllaussagen`) modelliert. Dieses Modul ordnet jede Stelle von § 33 und § 33a einer Deklaration zu: Es weist die Zahlen des Gesetzestexts an den bestehenden Definitionen nach (jede Stufengrenze, jeder Betrag, jede Einschleifgrenze, beidseitig) und ergänzt, was dort fehlt: Kinderabsetzbetrag, Partnerbegriff des Familienbonus Plus, Wahl des Alleinverdienerabsetzbetrags zwischen den Partnern, Berechtigung zum Kindermehrbetrag, Durchschnittssteuersatz, Inflationsrate und Anpassung nach § 33a.

Zitate:
* **§ 33 EStG 1988:**
  * § 33 Abs 1: „Die Einkommensteuer beträgt jährlich für die ersten 13 539 Euro … 0% für Einkommensteile über 13 539 Euro … bis 21 992 Euro … 20% für Einkommensteile über 21 992 Euro … bis 36 458 Euro … 30% für Einkommensteile über 36 458 Euro … bis 70 365 Euro … 40% für Einkommensteile über 70 365 Euro … bis 104 859 Euro … 48% für Einkommensteile über 104 859 Euro … 50% Für Einkommensteile über eine Million Euro beträgt der Steuersatz in den Kalenderjahren 2016 bis 2029 55%.“
  * § 33 Abs 1a Satz 1: „Die für die Anwendung der Steuersätze für Einkommensteile bis eine Million Euro festgesetzten Grenzbeträge sowie die für die Anwendung des Abs. 4, des Abs. 5 Z 1 bis 3, des Abs. 6 und des Abs. 8 festgesetzten Beträge unterliegen einer Inflationsanpassung nach Maßgabe des § 33a.“
  * § 33 Abs 1a Satz 2: „Gleiches gilt für die in § 1 Abs. 4, § 34 Abs. 4 zweiter Teilstrich, § 35 Abs. 1 dritter Teilstrich, § 42 Abs. 1 Z 3 und Abs. 2, § 99 Abs. 2 Z 2 und § 102 Abs. 3 festgesetzten Beträge, die Freigrenze für das Jahressechstel gemäß § 67 Abs. 1 zweiter und dritter Satz, § 41 Abs. 4 zweiter Satz und § 77 Abs. 4 erster Satz sowie die Grenze für die Anwendung der 30% gemäß § 41 Abs. 4 vierter Satz und § 77 Abs. 4 letzter Satz..“
  * § 33 Abs 2 Satz 1: „Von dem sich nach Abs. 1 ergebenden Betrag sind Absetzbeträge in folgender Reihenfolge abzuziehen:“
  * § 33 Abs 2 Z 1: „Der Familienbonus Plus gemäß Abs. 3a; der Familienbonus Plus ist insoweit nicht abzuziehen, als er jene Steuer übersteigt, die auf das gemäß Abs. 1 zu versteuernde Einkommen entfällt.“
  * § 33 Abs 2 Z 2: „Die Absetzbeträge nach Abs. 4 bis 6.“
  * § 33 Abs 3 Z 1 Satz 1: „Steuerpflichtigen, denen auf Grund des Familienlastenausgleichsgesetzes 1967 Familienbeihilfe gewährt wird, steht im Wege der gemeinsamen Auszahlung mit der Familienbeihilfe ein Kinderabsetzbetrag von monatlich 67,80 Euro … für jedes Kind zu.“
  * § 33 Abs 3 Z 1 Satz 2: „Für Kinder, die sich ständig außerhalb eines Mitgliedstaates der Europäischen Union, eines Staates des Europäischen Wirtschaftsraumes oder der Schweiz aufhalten, steht kein Kinderabsetzbetrag zu.“
  * § 33 Abs 3 Z 1 Satz 3: „Wurden Kinderabsetzbeträge zu Unrecht bezogen, ist § 26 des Familienlastenausgleichsgesetzes 1967 anzuwenden.“
  * § 33 Abs 3 Z 2 Satz 1: „Der Kinderabsetzbetrag ist mit Wirksamkeit ab 1. Jänner eines jeden Kalenderjahres mit dem Anpassungsfaktor des § 108f ASVG zu vervielfachen.“
  * § 33 Abs 3 Z 2 Satz 2: „Der Vervielfachung ist der im vorangegangenen Kalenderjahr geltende Betrag zugrunde zu legen.“
  * § 33 Abs 3 Z 2 Satz 3: „Der vervielfachte Betrag ist kaufmännisch auf eine Dezimalstelle zu runden.“
  * § 33 Abs 3 Z 2 Satz 4: „Der Bundesminister für Finanzen hat den für das folgende Kalenderjahr geltenden Betrag bis spätestens 15. November jeden Jahres zu ermitteln und mit Verordnung kundzumachen.“
  * § 33 Abs 3a Satz 1: „Für ein Kind, für das Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967 gewährt wird und das sich ständig in einem Mitgliedstaat der EU oder Hoheitsgebiet einer anderen Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum oder der Schweiz aufhält, steht auf Antrag ein Familienbonus Plus nach Maßgabe der folgenden Bestimmungen zu:“
  * § 33 Abs 3a Z 1 Satz 1: „Der Familienbonus Plus beträgt“
  * § 33 Abs 3a Z 1 lit a: „bis zum Ablauf des Monats, in dem das Kind das 18. Lebensjahr vollendet, für jeden Kalendermonat 166,68 Euro,“
  * § 33 Abs 3a Z 1 lit b Satz 1: „nach Ablauf des Monats, in dem das Kind das 18. Lebensjahr vollendet, für jeden Kalendermonat 58,34 Euro.“
  * § 33 Abs 3a Z 3 Satz 1: „Der Familienbonus Plus ist in der Veranlagung entsprechend der Antragstellung durch den Steuerpflichtigen wie folgt zu berücksichtigen:“
  * § 33 Abs 3a Z 3 lit a Satz 1: „Für ein Kind, für das im jeweiligen Monat kein Unterhaltsabsetzbetrag nach Abs. 4 Z 3 zusteht:“
  * § 33 Abs 3a Z 3 lit a Strich 1: „Beim Familienbeihilfenberechtigten oder dessen (Ehe-)Partner der nach Z 1 oder Z 2 zustehende Betrag oder“
  * § 33 Abs 3a Z 3 lit a Strich 2: „beim Familienbeihilfenberechtigten und dessen (Ehe-)Partner jeweils die Hälfte des nach Z 1 oder Z 2 zustehenden Betrages.“
  * § 33 Abs 3a Z 3 lit b Satz 1: „Für ein Kind, für das im jeweiligen Monat ein Unterhaltsabsetzbetrag nach Abs. 4 Z 3 zusteht:“
  * § 33 Abs 3a Z 3 lit b Strich 1: „Beim Familienbeihilfenberechtigten oder vom Steuerpflichtigen, dem für das Kind der Unterhaltsabsetzbetrag zusteht, der nach Z 1 oder Z 2 zustehende Betrag oder“
  * § 33 Abs 3a Z 3 lit b Strich 2: „beim Familienbeihilfenberechtigten und dem Steuerpflichtigen, dem für das Kind der Unterhaltsabsetzbetrag zusteht, jeweils die Hälfte des nach Z 1 oder Z 2 zustehenden Betrages.“
  * § 33 Abs 3a Z 3 lit b Schlussteil: „Für einen Monat, für den kein Unterhaltsabsetzbetrag zusteht, steht dem Unterhaltsverpflichteten kein Familienbonus Plus zu.“
  * § 33 Abs 3a Z 3 lit c Satz 1: „Die Aufteilung des Familienbonus Plus gemäß lit. a und b ist bei gleichbleibenden Verhältnissen für das gesamte Kalenderjahr einheitlich zu beantragen.“
  * § 33 Abs 3a Z 3 lit c Satz 2: „Wird von den Anspruchsberechtigten die Berücksichtigung in einer Höhe beantragt, die insgesamt über das nach Z 1 oder Z 2 zustehende Ausmaß hinausgeht, ist jeweils die Hälfte des monatlich zustehenden Betrages zu berücksichtigen.“
  * § 33 Abs 3a Z 3 lit d: „Stellt sich für das Finanzamt nach Eintritt der Rechtskraft heraus, dass kein oder ein niedrigerer Anspruch auf den Familienbonus Plus besteht, gilt dies als rückwirkendes Ereignis im Sinne des § 295a der Bundesabgabenordnung.“
  * § 33 Abs 3a Z 3 lit e Satz 1: „Der Antrag kann zurückgezogen werden.“
  * § 33 Abs 3a Z 3 lit e Satz 2: „Ein Zurückziehen ist bis fünf Jahre nach Eintritt der Rechtskraft des Bescheides möglich und gilt nach Eintritt der Rechtskraft als rückwirkendes Ereignis im Sinne des § 295a der Bundesabgabenordnung sowohl für den Zurückziehenden als auch für den anderen Antragsberechtigten gemäß lit. a oder b. Wird der Antrag zurückgezogen, kann der gemäß lit. a oder b andere Antragsberechtigte den ganzen nach Z 1 oder Z 2 zustehenden Betrag beantragen.“
  * § 33 Abs 3a Z 4 Satz 1: „(Ehe-) Partner im Sinne der Z 3 ist eine Person, mit der der Familienbeihilfenberechtigte verheiratet ist, eine eingetragene Partnerschaft nach dem Eingetragene Partnerschaft-Gesetz – EPG begründet hat oder für mehr als sechs Monate im Kalenderjahr in einer Lebensgemeinschaft lebt.“
  * § 33 Abs 3a Z 4 Satz 2: „Die Frist von sechs Monaten im Kalenderjahr gilt nicht, wenn dem nicht die Familienbeihilfe beziehenden Partner in den restlichen Monaten des Kalenderjahres, in denen die Lebensgemeinschaft nicht besteht, der Unterhaltsabsetzbetrag für dieses Kind zusteht.“
  * § 33 Abs 3a Z 6: „In der Steuererklärung ist die Sozialversicherungsnummer oder die persönliche Kennnummer der Europäischen Krankenversicherungskarte (§ 31a ASVG) jedes Kindes, für das ein Familienbonus Plus beantragt wird, anzugeben.“
  * § 33 Abs 3a Z 7: „Der Bundesminister für Finanzen hat die technischen Voraussetzungen für die Berücksichtigung des Familienbonus Plus im Rahmen der Veranlagung zur Verfügung zu stellen.“
  * § 33 Abs 4 Satz 1: „Darüber hinaus stehen folgende Absetzbeträge zu, wenn sich das Kind ständig in einem Mitgliedstaat der EU oder Hoheitsgebiet einer anderen Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum oder der Schweiz aufhält:“
  * § 33 Abs 4 Z 1 Satz 1: „Alleinverdienenden steht ein Alleinverdienerabsetzbetrag zu.“
  * § 33 Abs 4 Z 1 Satz 2: „Dieser beträgt jährlich“
  * § 33 Abs 4 Z 1 Strich 1: „bei einem Kind (§ 106 Abs. 1) 612 Euro … ,“
  * § 33 Abs 4 Z 1 Strich 2: „bei zwei Kindern (§ 106 Abs. 1) 828 Euro … .“
  * § 33 Abs 4 Z 1 Schlussteil Satz 1: „Dieser Betrag erhöht sich für das dritte und jedes weitere Kind (§ 106 Abs. 1) um jeweils 273 Euro … jährlich.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 2: „Alleinverdienende sind Steuerpflichtige mit mindestens einem Kind (§ 106 Abs. 1), die mehr als sechs Monate im Kalenderjahr verheiratet oder eingetragene Partner sind und von ihren unbeschränkt steuerpflichtigen Ehegatten oder eingetragenen Partnern nicht dauernd getrennt leben oder die mehr als sechs Monate mit einer unbeschränkt steuerpflichtigen Person in einer Lebensgemeinschaft leben.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 3: „Für Steuerpflichtige im Sinne des § 1 Abs. 4 ist die unbeschränkte Steuerpflicht des Ehegatten oder eingetragenen Partners nicht erforderlich.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 4: „Voraussetzung ist, dass der (Ehe-)Partner (§ 106 Abs. 3) Einkünfte von höchstens 7 411 Euro … jährlich erzielt.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 5: „Die nach § 3 Abs. 1 Z 4 lit. a, weiters nach § 3 Abs. 1 Z 10, 11 und 32 und auf Grund zwischenstaatlicher oder anderer völkerrechtlicher Vereinbarungen steuerfreien Einkünfte sind in diese Grenzen mit einzubeziehen.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 6: „Andere steuerfreie Einkünfte sind nicht zu berücksichtigen.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 7: „Der Alleinverdienerabsetzbetrag steht nur einem der (Ehe-)Partner zu.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 8: „Erfüllen beide (Ehe-)Partner die Voraussetzungen im Sinne der vorstehenden Sätze, hat jener (Ehe-)Partner Anspruch auf den Alleinverdienerabsetzbetrag, der die höheren Einkünfte im Sinne der Z 1 erzielt.“
  * § 33 Abs 4 Z 1 Schlussteil Satz 9: „Haben beide (Ehe-)Partner keine oder gleich hohe Einkünfte im Sinne der Z 1, steht der Absetzbetrag dem haushaltsführenden (Ehe-)Partner zu.“
  * § 33 Abs 4 Z 2 Satz 1: „Alleinerziehenden steht ein Alleinerzieherabsetzbetrag zu.“
  * § 33 Abs 4 Z 2 Satz 2: „Dieser beträgt jährlich“
  * § 33 Abs 4 Z 2 Strich 1: „bei einem Kind (§ 106 Abs. 1) 612 Euro … ,“
  * § 33 Abs 4 Z 2 Strich 2: „bei zwei Kindern (§ 106 Abs. 1) 828 Euro … .“
  * § 33 Abs 4 Z 2 Schlussteil Satz 1: „Dieser Betrag erhöht sich für das dritte und jedes weitere Kind (§ 106 Abs. 1) um jeweils 273 Euro … jährlich.“
  * § 33 Abs 4 Z 2 Schlussteil Satz 2: „Alleinerziehende sind Steuerpflichtige, die mit mindestens einem Kind (§ 106 Abs. 1) mehr als sechs Monate im Kalenderjahr nicht in einer Gemeinschaft mit einem (Ehe)Partner leben.“
  * § 33 Abs 4 Z 3 Satz 1: „Steuerpflichtigen, die für ein Kind den gesetzlichen Unterhalt leisten, steht ein Unterhaltsabsetzbetrag von 38 Euro … monatlich zu.“
  * § 33 Abs 4 Z 3 Satz 2: „Dabei gilt:“
  * § 33 Abs 4 Z 3 lit a: „Der Unterhaltsabsetzbetrag steht zu, wenn das Kind nicht dem Haushalt des Steuerpflichtigen zugehört (§ 2 Abs. 5 Familienlastenausgleichsgesetz 1967) und weder ihm noch seinem von ihm nicht dauernd getrennt lebenden (Ehe-)Partner Familienbeihilfe für das Kind gewährt wird.“
  * § 33 Abs 4 Z 3 lit b: „Leistet ein Steuerpflichtiger für mehr als ein nicht haushaltszugehöriges Kind den gesetzlichen Unterhalt, steht für das zweite Kind ein Absetzbetrag von 56 Euro … und für jedes weitere Kind ein Absetzbetrag von jeweils 75 Euro … monatlich zu.“
  * § 33 Abs 4 Z 3 lit c: „Erfüllen mehrere Personen in Bezug auf ein Kind die Voraussetzungen für den Unterhaltsabsetzbetrag, steht der Absetzbetrag nur einmal zu.“
  * § 33 Abs 4 Z 3 lit d: „Wird die Unterhaltsverpflichtung im Kalenderjahr nicht zur Gänze erfüllt, steht der Unterhaltsabsetzbetrag nur für jene Monate zu, für die rechnerisch die volle Unterhaltsleistung erfüllt wurde, wobei vorrangig die zeitlich am weitesten zurückliegende Unterhaltsverpflichtung getilgt wird.“
  * § 33 Abs 4 Z 3 lit e Satz 1: „Nachzahlungen von gesetzlichen Unterhaltsleistungen sind ausschließlich im Kalenderjahr der Zahlung zu berücksichtigen.“
  * § 33 Abs 5 Satz 1: „Bei Einkünften aus einem bestehenden Dienstverhältnis stehen folgende Absetzbeträge zu:“
  * § 33 Abs 5 Z 1: „Ein Verkehrsabsetzbetrag von 496 Euro … jährlich.“
  * § 33 Abs 5 Z 2 Satz 1: „Bei Anspruch auf ein Pendlerpauschale gemäß § 16 Abs. 1 Z 6 erhöht sich der Verkehrsabsetzbetrag auf 853 Euro … , wenn das Einkommen des Steuerpflichtigen 15 069 Euro … im Kalenderjahr nicht übersteigt.“
  * § 33 Abs 5 Z 2 Satz 2: „Der erhöhte Verkehrsabsetzbetrag vermindert sich zwischen Einkommen von 15 069 Euro … und 16 056 Euro … gleichmäßig einschleifend auf 496 Euro … .“
  * § 33 Abs 5 Z 3 Satz 1: „Der Verkehrsabsetzbetrag gemäß Z 1 oder 2 erhöht sich um 804 Euro … (Zuschlag), wenn das Einkommen des Steuerpflichtigen 19 761 Euro … im Kalenderjahr nicht übersteigt.“
  * § 33 Abs 5 Z 3 Satz 2: „Der Zuschlag vermindert sich zwischen Einkommen von 19 761 Euro … und 30 259 Euro … gleichmäßig einschleifend auf null.“
  * § 33 Abs 5 Z 4 Satz 1: „Ein Pendlereuro in Höhe von jährlich sechs Euro pro Kilometer der einfachen Fahrtstrecke zwischen Wohnung und Arbeitsstätte, wenn der Arbeitnehmer Anspruch auf ein Pendlerpauschale gemäß § 16 Abs. 1 Z 6 hat.“
  * § 33 Abs 5 Z 4 Satz 2: „Für die Berücksichtigung des Pendlereuros gelten die Bestimmungen des § 16 Abs. 1 Z 6 lit. b und lit. e bis j entsprechend.“
  * § 33 Abs 6 Satz 1: „Stehen einem Steuerpflichtigen die Absetzbeträge nach Abs. 5 nicht zu und erhält er Bezüge oder Vorteile im Sinne des § 25 Abs. 1 Z 1 oder 2 für frühere Dienstverhältnisse, Pensionen und gleichartige Bezüge im Sinne des § 25 Abs. 1 Z 3 oder Abs. 1 Z 4 bis 5, steht ein Pensionistenabsetzbetrag gemäß Z 1 und Z 2 oder gemäß Z 3 zu.“
  * § 33 Abs 6 Satz 2: „Bei Einkünften, die den Anspruch auf einen Pensionistenabsetzbetrag begründen, steht der Werbungskostenpauschbetrag nach § 16 Abs. 3 nicht zu.“
  * § 33 Abs 6 Satz 3: „Für die Berücksichtigung des Pensionistenabsetzbetrages gilt:“
  * § 33 Abs 6 Z 1 Satz 1: „Ein erhöhter Pensionistenabsetzbetrag steht zu, wenn“
  * § 33 Abs 6 Z 1 Strich 1: „der Steuerpflichtige mehr als sechs Monate im Kalenderjahr verheiratet oder eingetragener Partner ist und vom (Ehe-)Partner nicht dauernd getrennt lebt,“
  * § 33 Abs 6 Z 1 Strich 2: „der (Ehe-)Partner (§ 106 Abs. 3) Einkünfte im Sinne des Abs. 4 Z 1 von höchstens 2 720 Euro … jährlich erzielt und“
  * § 33 Abs 6 Z 1 Strich 3: „der Steuerpflichtige keinen Anspruch auf den Alleinverdienerabsetzbetrag hat.“
  * § 33 Abs 6 Z 2 Satz 1: „Der erhöhte Pensionistenabsetzbetrag beträgt 1 502 Euro … , wenn die laufenden Pensionseinkünfte des Steuerpflichtigen 24 616 Euro … im Kalenderjahr nicht übersteigen.“
  * § 33 Abs 6 Z 2 Satz 2: „Dieser Absetzbetrag vermindert sich gleichmäßig einschleifend zwischen zu versteuernden laufenden Pensionseinkünften von 24 616 Euro … und 31 494 Euro … auf null.“
  * § 33 Abs 6 Z 3 Satz 1: „Liegen die Voraussetzungen für einen erhöhten Pensionistenabsetzbetrag nach der Z 1 nicht vor, beträgt der Pensionistenabsetzbetrag 1 020 Euro … .“
  * § 33 Abs 6 Z 3 Satz 2: „Dieser Absetzbetrag vermindert sich gleichmäßig einschleifend zwischen zu versteuernden laufenden Pensionseinkünften von 21 614 Euro … und 31 494 Euro … auf null.“
  * § 33 Abs 7 Satz 1: „Ergibt sich bei Steuerpflichtigen, die“
  * § 33 Abs 7 Strich 1: „zumindest an 30 Tagen im Kalenderjahr steuerpflichtige Einkünfte gemäß § 2 Abs. 3 Z 1 bis 4 erzielen, oder“
  * § 33 Abs 7 Strich 2: „im gesamten Kalenderjahr nur Leistungen nach dem Kinderbetreuungsgeldgesetz (KBGG), BGBl. I Nr. 103/2001, Wochengeld oder Pflegekarenzgeld bezogen haben,“
  * § 33 Abs 7 Schlussteil: „nach Abs. 1 eine Einkommensteuer unter 700 Euro, gilt bei Vorhandensein eines Kindes (§ 106 Abs. 1) Folgendes: Die Differenz zwischen 700 Euro und der Einkommensteuer nach Abs. 1 ist als Kindermehrbetrag zu erstatten, wenn“
  * § 33 Abs 7 lit a: „der Alleinverdiener- oder Alleinerzieherabsetzbetrag zusteht, sofern nicht der (Ehe)Partner nach lit. b Anspruch auf den Kindermehrbetrag hat, oder“
  * § 33 Abs 7 lit b: „sich auch beim (Ehe)Partner gemäß § 106 Abs. 3, der Einkünfte gemäß § 2 Abs. 3 Z 1 bis 4 erzielt, eine Einkommensteuer nach Abs. 1 unter 700 Euro ergibt; in diesem Fall hat nur der Familienbeihilfeberechtigte Anspruch auf den Kindermehrbetrag.“
  * § 33 Abs 7 Schlussteil Satz 1: „Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den Betrag von 700 Euro.“
  * § 33 Abs 7 Schlussteil Satz 2: „Auf Grund zwischenstaatlicher oder anderer völkerrechtlicher Vereinbarungen steuerfreie Einkünfte sind für Zwecke der Berechnung der Einkommensteuer wie steuerpflichtige Einkünfte zu behandeln.“
  * § 33 Abs 8 Z 1: „Ergibt sich nach Abs. 1 und 2 eine Einkommensteuer unter null, ist insoweit der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag zu erstatten.“
  * § 33 Abs 8 Z 2 Satz 1: „Ergibt sich bei Steuerpflichtigen, die Anspruch auf den Verkehrsabsetzbetrag haben, nach Abs. 1 und 2 eine Einkommensteuer unter null, sind 55% der Werbungskosten im Sinne des § 16 Abs. 1 Z 3 lit. a (ausgenommen Betriebsratsumlagen) und des § 16 Abs. 1 Z 4 und 5, höchstens aber 496 Euro … jährlich rückzuerstatten (SV-Rückerstattung).“
  * § 33 Abs 8 Z 2 Satz 2: „Bei Steuerpflichtigen, die Anspruch auf ein Pendlerpauschale gemäß § 16 Abs. 1 Z 6 haben, sind höchstens 750 Euro … rückzuerstatten.“
  * § 33 Abs 8 Z 2 Satz 3: „Bei Steuerpflichtigen, die Anspruch auf den Zuschlag gemäß Abs. 5 Z 3 haben, ist der maximale Betrag der SV-Rückerstattung um 804 Euro … zu erhöhen (SV-Bonus).“
  * § 33 Abs 8 Z 3 Satz 1: „Ergibt sich bei Steuerpflichtigen, die Anspruch auf den (erhöhten) Pensionistenabsetzbetrag haben, nach Abs. 1 und 2 eine Einkommensteuer unter null, sind 80% der Werbungskosten im Sinne des § 16 Abs. 1 Z 4, höchstens aber 723 Euro … jährlich, rückzuerstatten (SV-Rückerstattung).“
  * § 33 Abs 8 Z 3 Satz 2: „Die Rückerstattung vermindert sich um steuerfreie Zulagen gemäß § 3 Abs. 1 Z 4 lit. f.“
  * § 33 Abs 8 Z 4 Satz 1: „Auf Grund zwischenstaatlicher oder anderer völkerrechtlicher Vereinbarungen steuerfreie Einkünfte sind für Zwecke der Berechnung der Einkommensteuer gemäß Z 1 bis 3 wie steuerpflichtige Einkünfte zu behandeln.“
  * § 33 Abs 8 Z 4 Satz 2: „Der Kinderabsetzbetrag gemäß Abs. 3 bleibt bei der Berechnung außer Ansatz.“
  * § 33 Abs 8 Z 5: „Die Erstattung erfolgt im Wege der Veranlagung gemäß § 41 und ist mit der nach Abs. 1 und 2 berechneten Einkommensteuer unter null begrenzt.“
  * § 33 Abs 10 Satz 1: „Ist bei der Berechnung der Steuer ein Durchschnittssteuersatz bzw. Progressionsvorbehalt zu berücksichtigen, gilt Folgendes: Der Durchschnittssteuersatz ist zunächst ohne Berücksichtigung der Abzüge gemäß Abs. 3a bis 6 zu ermitteln.“
  * § 33 Abs 10 Satz 2: „Von der unter Anwendung dieses Durchschnittssteuersatzes ermittelten Steuer sind die Abzüge gemäß Abs. 3a bis 6 abzuziehen.“
  * § 33 Abs 10 Satz 3: „(________________ Anm. 1: gemäß BGBl. II Nr. 314/2024 für 2025: 70,9 € Anm. 2: gemäß BGBl. II Nr. 260/2026 für 2027: 13 846 Euro Anm. 3: für 2027: 22 491 Euro Anm. 4: für 2027: 37 285 Euro Anm. 5: für 2027: 71 960 Euro Anm. 6: für 2027: 107 236 Euro Anm. 7: für 2027: 626 Euro Anm. 8: für 2027: 847 Euro Anm. 9: für 2027: 280 Euro Anm. 10: für 2027: 7 579 Euro Anm. 11: für 2027: 39 Euro Anm. 12: für 2027: 58 Euro Anm. 13: für 2027: 77 Euro Anm. 14: für 2027: 508 Euro Anm. 15: für 2027: 873 Euro Anm. 16: für 2027: 15 411 Euro Anm. 17: für 2027: 16 420 Euro Anm. 18: für 2027: 823 Euro Anm. 19: für 2027: 20 209 Euro Anm. 20: für 2027: 30 945 Euro Anm. 21: für 2027: 2 782 Euro Anm. 22: für 2027: 1 537 Euro Anm. 23: für 2027: 25 174 Euro Anm. 24: für 2027: 32 208 Euro Anm. 25: für 2027: 1 044 Euro Anm. 26: für 2027: 22 104 Euro Anm. 27: für 2027: 767 Euro Anm. 28: für 2027: 740 Euro)“
* **§ 33a EStG 1988:**
  * § 33a Abs 1: „Die steuerliche Mehrbelastung durch die kalte Progression (Abs. 2) ist nach Maßgabe der folgenden Bestimmungen abzugelten.“
  * § 33a Abs 2: „Als kalte Progression ist das inflationsbedingte Mehraufkommen an Einkommensteuer zu verstehen, das sich für das jeweilige Folgejahr als Differenz aus dem Steueraufkommen auf Grundlage von noch nicht nach § 33 Abs. 1a inflationsangepassten Beträgen und dem Steueraufkommen bei einer Inflationsanpassung nach Maßgabe des § 33 Abs. 1a unter Zugrundelegung einer gemäß Abs. 3 ermittelten positiven Inflationsrate ergibt.“
  * § 33a Abs 3 Satz 1: „Für die Ermittlung der Inflationsrate ist das arithmetische Mittel der für die Monate Juli des vorangegangenen Jahres bis Mai des laufenden Jahres sowie des vorläufigen Wertes für Juni des laufenden Jahres der von der Bundesanstalt Statistik Österreich veröffentlichten Jahresinflationsraten des Verbraucherpreisindexes heranzuziehen.“
  * § 33a Abs 3 Satz 2: „Das arithmetische Mittel ist auf das Zehntel eines Prozentpunktes zu runden.“
  * § 33a Abs 4 Satz 1: „Für jedes Kalenderjahr erfolgt eine Anpassung der Beträge gemäß § 33 Abs. 1a im Ausmaß von zwei Dritteln der positiven Inflationsrate (Abs. 3).“
  * § 33a Abs 4 Satz 2: „Die so ermittelten Beträge sind auf volle Euro aufzurunden.“
  * § 33a Abs 4 Satz 3: „Der Bundesminister für Finanzen hat die für das Folgejahr angepassten Beträge jeweils bis zum 31. August des laufenden Kalenderjahres im Wege einer Verordnung kundzumachen.“
  * § 33a Abs 5 Satz 1: „Zur Abgeltung der noch nicht gemäß Abs. 4 berücksichtigten Inflationswirkungen hat die Bundesregierung bis 15. September jeden Jahres einen Ministerratsbeschluss zu fassen, der im Umfang des noch nicht erfassten Volumens der kalten Progression Entlastungsmaßnahmen für Bezieher von Einkünften, vor allem im Bereich der Einkommensteuer, zum Gegenstand hat.“
  * § 33a Abs 5 Satz 2: „Grundlage dafür bildet ein bis 31. Juli vorzulegender Progressionsbericht (Abs. 6), der auch dem Nationalrat vorzulegen ist.“
  * § 33a Abs 5 Satz 3: „Die zuständigen Bundesminister haben Gesetzesvorschläge für die Entlastungsmaßnahmen auszuarbeiten, die eine Wirksamkeit mit 1. Jänner des folgenden Kalenderjahres vorsehen.“
  * § 33a Abs 6 Satz 1: „Für den Progressionsbericht gilt:“
  * § 33a Abs 6 Z 1 Satz 1: „Für das jeweilige Folgejahr sind darzustellen:“
  * § 33a Abs 6 Z 1 lit a: „Die Höhe der Inflationsrate gemäß Abs. 3,“
  * § 33a Abs 6 Z 1 lit b: „das prognostizierte Einkommensteueraufkommen auf Grundlage noch nicht nach § 33 Abs. 1a inflationsangepassten Beträgen,“
  * § 33a Abs 6 Z 1 lit c: „das prognostizierte Einkommensteueraufkommen bei einer Inflationsanpassung nach Maßgabe des § 33 Abs. 1a sowie bei Inflationsanpassung des für die Anwendung des Höchststeuersatzes maßgebenden Grenzbetrages unter Zugrundelegung einer positiven Inflationsrate gemäß Abs. 3 sowie“
  * § 33a Abs 6 Z 1 lit d: „das prognostizierte Einkommensteueraufkommen unter Berücksichtigung der Inflationsanpassung gemäß Abs. 4.“
  * § 33a Abs 6 Z 1 Schlussteil: „Für das prognostizierte Einkommensteueraufkommen ist die für das Folgejahr maßgebende Rechtslage heranzuziehen.“
  * § 33a Abs 6 Z 2: „Der Ermittlung des prognostizierten Einkommensteueraufkommens gemäß Z 1 lit. b bis d ist eine wissenschaftlich fundierte geschätzte und simulierte Verteilung von Einkommen und relevanter sozioökonomischer Charakteristika zu Grunde zu legen.“
  * § 33a Abs 6 Z 3 Satz 1: „Der Bundesminister für Finanzen hat zwei wirtschaftswissenschaftliche Forschungsinstitute mit der Erstellung des Progressionsberichtes zu betrauen und in einer Verordnung nähere Regelungen für die Erstellung des Berichtes sowie eine durchzuführende Evaluierung vorzusehen.“
  * § 33a Abs 6 Z 3 Satz 2: „(__________________ Anm. 1: vgl. BGBl. II Nr. 251/2023, BGBl. II Nr. 232/2024, BGBl. II Nr. 191/2025 und BGBl. II Nr. 260/2026)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 33 (2 Treffer), § 33a (0 Treffer). Nicht abgefragt: VwGH und VfGH (in `EStG.Absetzbetraege` stehen einzelne VwGH-Entscheidungen zum Familienbonus Plus und zum Unterhaltsabsetzbetrag).

* § 33, OGH **RS0121799** (`ECLI:AT:OGH0002:2007:RS0121799`, 6Ob44/07z; 10Ob49/10v; 2010-08-17): »Hinter den in § 33 Abs 1 EStG seit 1. 1. 2005 enthaltenen Formeln stehen nach wie vor Grenzsteuersätze, die sich lediglich in anderer mathematischer Form (Bruchrechnung) und unter Hinzurechnung der (summierten Höchst-)Steuer aus den darunter liegenden Klassen ergeben.« Einordnung: trägt die Rechenform des Abs 1: Die Formeln sind Grenzsteuersätze, die sich mit der summierten Steuer der darunter liegenden Klassen ergeben. Genau so rechnet `Tarif.steuerGenau`; die Summe der Klassen an jeder Stufengrenze ist in `abs1_stufen_2026` nachgerechnet, der Grenzsteuersatz in `Tarif.grenzsteuersatz`.
* § 33, OGH **RS0009541** (`ECLI:AT:OGH0002:1993:RS0009541`, 7Ob531/93; 7Ob1698/95; 1995-12-13): »Dem "Lohnsteuerkinderzuschlag" iS des § 33 Abs 4 EStG fehlt eine Zweckwidmung. Er ist gleich einer Lohnsteuerrückvergütung als Einkommen des Unterhaltsberechtigten anzusehen.« Einordnung: nicht einschlägig für das Modell: Der Rechtssatz betrifft den früheren Lohnsteuerkinderzuschlag nach Abs 4 und seine Behandlung als Einkommen des Unterhaltsberechtigten (Unterhaltsrecht). Der Wortlaut des geltenden Abs 4 kennt diesen Zuschlag nicht; nicht modelliert.

## Spannungen

Keine neuen belegten Spannungen. Die Spannung zum Kindermehrbetrag (Wortlaut gegenüber Materialien) steht in `EStG.Absetzbetraege` (`kindermehrbetrag_lesarten_unterschied`).

## Befunde

* Die Zahlen des Tarifs (13 539, 21 992, 36 458, 70 365, 104 859 Euro und eine Million Euro) und die Summen der Klassen an den Stufengrenzen stimmen mit dem Gesetzestext 2026 überein (`abs1_stufen_2026`); die Anmerkungen am Ende des § 33 (Werte für 2027 und Kinderabsetzbetrag 2025) stimmen mit den Werten in `Tarif.tarif2027` und `Absetzbetraege.betraege2027` überein (`anmerkungen_2027`).
* Die Anpassung nach § 33a Abs 4 (zwei Drittel der Inflationsrate, auf volle Euro aufgerundet) ist bei einer Rate von 3,4 % für alle Beträge dieselbe Rechnung wie die Verordnung für 2027 (`anpassung_2027_ist_verordnung`).
* An den Grenzen der Absetzbeträge ändert sich der Betrag stetig, außer an den Voraussetzungen: AVAB nur bei mehr als sechs Monaten Partnerschaft und Partnereinkünften bis 7 411 Euro, AEAB nur bei mehr als sechs Monaten ohne Partner; bei genau sechs Monaten besteht weder der eine noch der andere Anspruch (`abs4_betraege_2026`).
* Der Alleinverdienerabsetzbetrag steht bei gleich hohen Einkünften der Partner dem haushaltsführenden Partner zu (`avab_wer_bekommt_ihn`).
* **Gehört der Höchststeuersatz-Grenzbetrag zum abzugeltenden Volumen? (Offenes Recht Befund 24, teilweise)** Abs 1 und Abs 5 sprechen von der „kalten Progression“, die Abs 2 nur mit § 33 Abs 1a definiert (also ohne den Grenzbetrag über einer Million Euro); Abs 6 Z 1 lit c verlangt den Bericht aber auch mit diesem Grenzbetrag, und der Bericht ist „Grundlage“ (Abs 5 Satz 2). Der Wortlaut spricht für Abs 2, weil Abs 5 den definierten Begriff gebraucht; ob die Zahl des Berichts gilt, sagt er nicht ausdrücklich (`restVolumen`, `restVolumen_lesarten_weichen_ab_gdw`). Materialien nicht durchgesehen.

**Annahmen:** Beträge sind ganze Cent, soweit nicht ausdrücklich Euro genannt sind (die Absetzbeträge in `Betraege` stehen in Euro). Die Tarifbeträge sind die des Jahres 2026 (Fassung vom 3. Dezember 2026); die Beträge 2027 stehen in `Tarif.tarif2027` und `Absetzbetraege.betraege2027`. Die Inflationsrate rundet kaufmännisch auf das Zehntel; bei genau der Hälfte wird aufgerundet (der Text sagt nur „auf das Zehntel eines Prozentpunktes zu runden“). Der Durchschnittssteuersatz wird als Bruch Steuer durch Einkommen geführt und abgerundet angewandt. Der Kinderabsetzbetrag ist ein Parameter, weil er jährlich valorisiert wird; der Gesetzestext nennt 67,80 Euro und die Anmerkung für 2025 70,90 Euro. Die Berechtigung zum Kindermehrbetrag fasst die Ziffern des Abs 7 zusammen; wann sich beim Partner eine Einkommensteuer unter 700 Euro ergibt, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert p33/abs1a/satz2: Aufzählung weiterer inflationsangepasster Beträge in anderen Paragraphen (§ 1 Abs 4, § 34 Abs 4, § 35 Abs 1, § 42, § 99 Abs 2 Z 2, § 102 Abs 3, § 67 Abs 1, § 41 Abs 4, § 77 Abs 4): jeder Betrag gehört zu seinem Paragraphen; die in diesem Teil des Gesetzes stehenden finden sich in `EStG.Belastung`, `EStG.Veranlagung` und `EStG.Sonderzahlungen`, die übrigen sind nicht modelliert.
* @nicht-modelliert p33/abs3/z1/satz3: Verweis auf § 26 des Familienlastenausgleichsgesetzes 1967 (Rückforderung zu Unrecht bezogener Kinderabsetzbeträge): Rückforderungsverfahren, keine Rechenregel hier.
* @nicht-modelliert p33/abs3/z2/satz4: Pflicht des Bundesministers für Finanzen, den Betrag bis 15. November jeden Jahres zu ermitteln und mit Verordnung kundzumachen: Organisationsvorschrift; der Betrag selbst ist ein Parameter von `kinderabsetzbetragJahrCent`.
* @nicht-modelliert p33/abs3a/z3/litd: Verfahrensfolge nach der Rechtskraft (rückwirkendes Ereignis nach § 295a der Bundesabgabenordnung): Verfahrensrecht, nicht in diesem Modul.
* @nicht-modelliert p33/abs3a/z3/lite: Zurückziehen des Antrags bis fünf Jahre nach Rechtskraft und rückwirkendes Ereignis nach § 295a BAO: Verfahrensrecht.
* @nicht-modelliert p33/abs3a/z4/satz3: Anmerkung: Aufhebung der Z 5 durch Art. 2 Z 4, BGBl. I Nr. 135/2022; keine Regel.
* @nicht-modelliert p33/abs3a/z6: Angabe der Sozialversicherungsnummer oder der Kennnummer der Europäischen Krankenversicherungskarte jedes Kindes in der Steuererklärung: Formvorschrift.
* @nicht-modelliert p33/abs3a/z7: Pflicht des Bundesministers für Finanzen, die technischen Voraussetzungen im Rahmen der Veranlagung bereitzustellen: Organisationsvorschrift.
* @nicht-modelliert p33/abs4/z1/s1/satz2: Der Begriff „Alleinverdienende“ ist nur teilweise modelliert: `Absetzbetraege.avabAnspruch` prüft Kind, Dauer der Partnerschaft und Partnereinkünfte, nicht aber die unbeschränkte Steuerpflicht des Partners und dessen dauerndes Getrenntleben (beides keine Eingaben).
* @nicht-modelliert p33/abs4/z1/s1/satz3: Ausnahme für Steuerpflichtige im Sinn des § 1 Abs 4 (unbeschränkte Steuerpflicht des Partners nicht erforderlich): im Modell ist die unbeschränkte Steuerpflicht des Partners keine Eingabe, die Ausnahme hat daher keinen Anwendungsfall.
* @nicht-modelliert p33/abs4/z1/s1/satz5: Zusammenrechnung der steuerfreien Einkünfte des Partners (§ 3 Abs 1 Z 4 lit a, Z 10, 11, 32, zwischenstaatliche Vereinbarungen): Die Eingabe `partnerEinkuenfteEuro` ist bereits der nach Satz 5 und 6 gebildete Betrag.
* @nicht-modelliert p33/abs4/z1/s1/satz6: Andere steuerfreie Einkünfte sind nicht zu berücksichtigen: siehe Satz 5, die Eingabe ist bereits so gebildet.
* @nicht-modelliert p33/abs4/z3/litc: Der Unterhaltsabsetzbetrag steht für ein Kind nur einmal zu, wenn mehrere Personen die Voraussetzungen erfüllen: Zuordnung auf mehrere Personen, im Modell je Steuerpflichtigem gerechnet.
* @nicht-modelliert p33/abs4/z3/lite: Nachzahlungen werden im Kalenderjahr der Zahlung berücksichtigt (Satz 1) und Anmerkung zur Aufhebung der Z 4 und 5 (Satz 2): Die Eingabe `gezahltCent` von `uabErfuellteMonate` ist schon die im Kalenderjahr gezahlte Summe.
* @nicht-modelliert p33/abs5/z4/satz2: Verweis auf § 16 Abs 1 Z 6 lit b und lit e bis j (Voraussetzungen des Pendlerpauschales): modelliert in `EStG.Werbungskosten`, nicht in diesem Modul.
* @nicht-modelliert p33/abs5/z4/satz3: Anmerkung: Aufhebung der Z 5 durch BGBl. I Nr. 118/2015; keine Regel.
* @nicht-modelliert p33/abs6/satz2: Bei Einkünften, die den Anspruch auf einen Pensionistenabsetzbetrag begründen, steht der Werbungskostenpauschbetrag nach § 16 Abs 3 nicht zu: Regel des Werbungskostenpauschbetrags, nicht dieses Moduls.
* @nicht-modelliert p33/abs7/s2/satz2: Zwischenstaatlich steuerfreie Einkünfte werden für die Berechnung wie steuerpflichtige behandelt: Zuordnung der Einkünfte als Eingabe der Steuer nach Abs 1.
* @nicht-modelliert p33/abs8/z3/satz2: Die Rückerstattung der Pensionisten vermindert sich um steuerfreie Zulagen nach § 3 Abs 1 Z 4 lit f: Dieser Abzug ist im Modell `svRueckerstattungCent` nicht vorgesehen.
* @nicht-modelliert p33/abs8/z4: Zwischenstaatlich steuerfreie Einkünfte werden wie steuerpflichtige behandelt, und der Kinderabsetzbetrag bleibt außer Ansatz: Zuordnung der Eingaben (Steuer nach Abs 1 und 2) ohne eigene Rechenregel.
* @nicht-modelliert p33/abs8/satz1: Anmerkung des RIS (Abs 9 und 9a aufgehoben), kein Normtext.
* @nicht-modelliert p33a/abs5: Pflicht der Bundesregierung, bis 15. September einen Ministerratsbeschluss über Entlastungsmaßnahmen zu fassen, auf Grundlage des bis 31. Juli vorzulegenden Progressionsberichts: politische Organisationsvorschrift ohne unmittelbare Rechtsfolge für die Steuerberechnung.
* @nicht-modelliert p33a/abs6: Inhalt, Erstellung und Beauftragung des Progressionsberichts (zwei Forschungsinstitute, Verordnung): Organisations- und Berichtsvorschrift.
* @nicht-modelliert p33a/abs4/satz4: Verweis auf Anmerkung 1 (Verordnungen BGBl. II Nr. 251/2023, 232/2024, 191/2025, 260/2026): Fundstellenhinweis; der Inhalt der Verordnung für 2027 steht in `Tarif.tarif2027` und `Absetzbetraege.betraege2027`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 33a EStG 1988, RS0121799 | `abs1_stufen_2026`, `abs3a_betraege_und_aufteilung`, `abs8_erstattung_2026`, `anpassung_2027_ist_verordnung`

namespace AustrianLawLean.EStG.Tarifstellen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EStG.Absetzbetraege

/-! ## § 33 Abs 1 und 1a: der Tarif und seine Inflationsanpassung -/

/-- Die Stufen des Tarifs 2026 laut Abs 1, in den Grenzen nachgerechnet: Bei jeder Stufengrenze ist die
    Steuer genau die Summe der Teilbeträge der darunter liegenden Klassen (Hundertstel Cent). 13 539 Euro
    sind steuerfrei (0 %), danach 20 %, 30 %, 40 %, 48 %, 50 % bis eine Million Euro und 55 % darüber
    (Einkommensteile über einer Million Euro: 55 % in den Kalenderjahren 2016 bis 2029).
    @key p33/abs1 -/
theorem abs1_stufen_2026 :
    Tarif.tarif2026.g1 = 13539 ∧ Tarif.tarif2026.g2 = 21992 ∧ Tarif.tarif2026.g3 = 36458 ∧
    Tarif.tarif2026.g4 = 70365 ∧ Tarif.tarif2026.g5 = 104859 ∧ Tarif.eineMillion = 1000000 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 13539) = 0 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 21992) = 16906000 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 36458) = 60304000 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 70365) = 195932000 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 104859) = 361503200 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 1000000) = 4837208200 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 1000000 + 100) = 4837213700 ∧
    Tarif.spitzensatz 2029 = 55 ∧ Tarif.spitzensatz 2030 = 50 := by
  decide

/-- Beidseitiger Grenzfall an der ersten Stufe: Bei 13 539 Euro ist die Steuer null, ein Cent mehr
    ergibt 20 Hundertstel Cent (20 % von einem Cent). -/
theorem abs1_erste_stufe_beidseitig :
    Tarif.steuerGenau Tarif.tarif2026 (100 * 13539) = 0 ∧
    Tarif.steuerGenau Tarif.tarif2026 (100 * 13539 + 1) = 20 := by
  decide

/-- Abs 1a Satz 1: Die Grenzbeträge der Steuersätze bis eine Million Euro sowie die Beträge der Abs 4,
    5 Z 1 bis 3, 6 und 8 unterliegen einer Inflationsanpassung nach § 33a. Für 2027 stimmen alle fünf
    Tarifgrenzen und alle Beträge mit der Rechenvorschrift der Verordnung überein
    (`Tarif.tarif2027_nach_verordnung`, `Absetzbetraege.betraege2027_nach_verordnung`); die Grenze von
    einer Million Euro bleibt stehen (`Tarif.eineMillion`), ebenso die Beträge, die nicht in `Betraege`
    stehen (Familienbonus Plus, Pendlereuro, Kindermehrbetrag: sie sind Konstanten ohne Jahr).
    @key p33/abs1a/satz1 -/
theorem abs1a_anpassung_2027 :
    Tarif.tarif2027.g1 = Tarif.anheben2027 Tarif.tarif2026.g1 ∧
    Tarif.tarif2027.g5 = Tarif.anheben2027 Tarif.tarif2026.g5 ∧
    betraege2027.avab1 = Tarif.anheben2027 betraege2026.avab1 ∧
    Tarif.eineMillion = 1000000 ∧ fbpMonatCent false = 16668 ∧ pendlereuroCent true true 1 = 600 ∧
    kindermehrbetragCent true 1 0 = 70000 := by
  decide

/-! ## Abs 2: Reihenfolge der Absetzbeträge -/

/-- Abs 2 Z 1 und Z 2: Von der Tarifsteuer wird zuerst der Familienbonus Plus abgezogen, und zwar nur
    „insoweit“, als er die Steuer nicht übersteigt; danach die Absetzbeträge nach Abs 4 bis 6. Ein
    Familienbonus Plus über der Steuer wird nicht negativ angerechnet.
    @key p33/abs2 -/
theorem abs2_familienbonus_hoechstens_steuer (steuer fbp : Nat) (h : steuer ≤ fbp) (uebrige : Nat) :
    steuerNachAbsetzbetraegen steuer fbp uebrige = -(uebrige : Int) := by
  unfold steuerNachAbsetzbetraegen
  dsimp only
  have : steuer - min steuer fbp = 0 := by omega
  rw [this]
  simp

/-! ## Abs 3: Kinderabsetzbetrag -/

/-- Abs 3 Z 1 Satz 1 und 2: Der Kinderabsetzbetrag steht im Wege der gemeinsamen Auszahlung mit der
    Familienbeihilfe „für jedes Kind“ monatlich zu; für Kinder, die sich ständig außerhalb der EU,
    des EWR und der Schweiz aufhalten, steht keiner zu. Der Monatsbetrag (67,80 Euro im Gesetzestext,
    laut Anmerkung für 2025: 70,90 Euro) ist ein Parameter in Cent, weil er jährlich valorisiert wird.
    Ergebnis: Jahresbetrag in Cent für `kinderImRaum` Kinder (Aufenthalt in EU, EWR oder Schweiz) und
    `monate` Monate Familienbeihilfe.
    @key p33/abs3/z1/satz1, p33/abs3/z1/satz2 -/
def kinderabsetzbetragJahrCent (monatsbetragCent kinderImRaum monate : Nat) : Nat :=
  monatsbetragCent * kinderImRaum * min monate 12

/-- Abs 3 Z 2 Satz 1 bis 3: Der Betrag wird ab 1. Jänner mit dem Anpassungsfaktor des § 108f ASVG
    vervielfacht, ausgehend vom Betrag des vorangegangenen Kalenderjahres, und kaufmännisch auf eine
    Dezimalstelle (zehn Cent) gerundet. Der Faktor ist ein Bruch `zaehler / nenner`.
    @key p33/abs3/z2/satz1, p33/abs3/z2/satz2, p33/abs3/z2/satz3 -/
def kinderabsetzbetragValorisiertCent (vorjahrCent zaehler nenner : Nat) : Nat :=
  (vorjahrCent * zaehler + 5 * nenner) / (10 * nenner) * 10

theorem kab_rundung_grenzfall :
    kinderabsetzbetragValorisiertCent 1005 1 1 = 1010 ∧ kinderabsetzbetragValorisiertCent 1004 1 1 = 1000 ∧
    kinderabsetzbetragJahrCent 7090 2 12 = 170160 ∧ kinderabsetzbetragJahrCent 7090 0 12 = 0 := by
  decide

/-- Das Ergebnis liegt immer auf einem Vielfachen von zehn Cent. -/
theorem kab_valorisiert_dezimalstelle (v z n : Nat) :
    kinderabsetzbetragValorisiertCent v z n % 10 = 0 := by
  unfold kinderabsetzbetragValorisiertCent
  omega

/-! ## Abs 3a: Familienbonus Plus -/

/-- Abs 3a Z 1 und Z 3: Der Familienbonus Plus beträgt bis zum Ablauf des Monats, in dem das Kind das
    18. Lebensjahr vollendet, 166,68 Euro monatlich, danach 58,34 Euro; die Aufteilung auf zwei
    Berechtigte (jeweils die Hälfte oder alles bei einem, 2026) und die Kürzung bei Überantragung
    stehen in `Absetzbetraege`. Hier: die Beträge in Cent und die zulässigen Aufteilungen.
    @key p33/abs3a/satz1, p33/abs3a/z1, p33/abs3a/z3/satz1, p33/abs3a/z3/lita, p33/abs3a/z3/litb/satz1, p33/abs3a/z3/litb/strich1, p33/abs3a/z3/litb/strich2, p33/abs3a/z3/litb/s1, p33/abs3a/z3/litc/satz1, p33/abs3a/z3/litc/satz2 -/
theorem abs3a_betraege_und_aufteilung :
    fbpMonatCent false = 16668 ∧ fbpMonatCent true = 5834 ∧ fbpJahrCent false = 200016 ∧
    aufteilungZulaessig2026 false .ganz .null = true ∧ aufteilungZulaessig2026 false .halb .halb = true ∧
    aufteilungZulaessig2026 false .dreiViertel .einViertel = false ∧
    aufteilungZulaessig2026 true .ganz .null = true ∧ aufteilungZulaessig2026 true .halb .halb = false ∧
    bereinigeAntrag .ganz .halb = (.halb, .halb) ∧ bereinigeAntrag .halb .halb = (.halb, .halb) ∧
    fbpUnterhaltsverpflichteterViertelCent 0 false .ganz = 0 := by
  decide

/-- Abs 3a Z 4 Satz 1 und 2: (Ehe-)Partner ist, wer mit dem Familienbeihilfenberechtigten verheiratet ist,
    eine eingetragene Partnerschaft begründet hat oder für mehr als sechs Monate im Kalenderjahr in
    einer Lebensgemeinschaft lebt. Die Frist von sechs Monaten gilt nicht, wenn dem nicht die
    Familienbeihilfe beziehenden Partner in den restlichen Monaten, in denen die
    Lebensgemeinschaft nicht besteht, der Unterhaltsabsetzbetrag für das Kind zusteht (Lesart: es muss
    dann überhaupt eine Lebensgemeinschaft in mindestens einem Monat bestanden haben).
    @key p33/abs3a/z4/satz1, p33/abs3a/z4/satz2 -/
def istPartnerFuerFbp (verheiratetOderEingetragen : Bool) (monateLebensgemeinschaft : Nat)
    (unterhaltsabsetzbetragInRestmonaten : Bool) : Bool :=
  verheiratetOderEingetragen || 6 < monateLebensgemeinschaft ||
    (0 < monateLebensgemeinschaft && unterhaltsabsetzbetragInRestmonaten)

theorem partner_grenzfall :
    istPartnerFuerFbp false 6 false = false ∧ istPartnerFuerFbp false 7 false = true ∧
    istPartnerFuerFbp false 6 true = true ∧ istPartnerFuerFbp false 0 true = false ∧
    istPartnerFuerFbp true 0 false = true := by
  decide

/-! ## Abs 4: Alleinverdiener-, Alleinerzieher- und Unterhaltsabsetzbetrag -/

/-- Abs 4 Z 1 und Z 2 Satz 1 bis 3 und Z 3: die Beträge laut Gesetzestext 2026 und die
    Voraussetzungen (mindestens ein Kind, mehr als sechs Monate in einer Partnerschaft bzw. mehr als
    sechs Monate nicht, Partnereinkünfte höchstens 7 411 Euro; Grenzfall beidseitig).
    @key p33/abs4/satz1, p33/abs4/z1/satz1, p33/abs4/z1/satz2, p33/abs4/z1/strich1, p33/abs4/z1/strich2, p33/abs4/z1/s1/satz1, p33/abs4/z1/s1/satz4, p33/abs4/z2/satz1, p33/abs4/z2/satz2, p33/abs4/z2/strich1, p33/abs4/z2/strich2, p33/abs4/z2/s1, p33/abs4/z3/satz1, p33/abs4/z3/satz2, p33/abs4/z3/litb -/
theorem abs4_betraege_2026 :
    avabEuro betraege2026 0 = 0 ∧ avabEuro betraege2026 1 = 612 ∧ avabEuro betraege2026 2 = 828 ∧
    avabEuro betraege2026 3 = 1101 ∧ avabEuro betraege2026 4 = 1374 ∧
    betraege2026.partnerGrenze = 7411 ∧
    avabAnspruch betraege2026 1 7 7411 = true ∧ avabAnspruch betraege2026 1 7 7412 = false ∧
    avabAnspruch betraege2026 1 6 0 = false ∧ avabAnspruch betraege2026 0 12 0 = false ∧
    aeabAnspruch 1 5 = true ∧ aeabAnspruch 1 6 = false ∧
    uabMonatEuro betraege2026 1 = 38 ∧ uabMonatEuro betraege2026 2 = 94 ∧ uabMonatEuro betraege2026 3 = 169 := by
  decide

/-- Abs 4 Z 1 Schlussteil Satz 7 bis 9: Der Alleinverdienerabsetzbetrag steht nur einem der (Ehe-)Partner
    zu; erfüllen beide die Voraussetzungen, dem mit den höheren Einkünften im Sinn der Z 1; haben
    beide keine oder gleich hohe Einkünfte, dem haushaltsführenden Partner. Ergebnis: `some true`, wenn er
    dem Partner A zusteht (Einkünfte in Euro), `some false`, wenn dem Partner B. `haushaltsfuehrendIstA` ist
    `none`, wenn beide oder keiner den Haushalt führt: Bei Gleichstand ohne eindeutig haushaltsführenden
    Partner schweigt der Text, das Ergebnis ist dann `none`.
    @key p33/abs4/z1/s1/satz7, p33/abs4/z1/s1/satz8, p33/abs4/z1/s1/satz9 -/
def avabStehtA (einkuenfteA einkuenfteB : Nat) (haushaltsfuehrendIstA : Option Bool) : Option Bool :=
  if einkuenfteA = einkuenfteB then haushaltsfuehrendIstA else some (decide (einkuenfteB < einkuenfteA))

theorem avab_wer_bekommt_ihn :
    avabStehtA 20000 10000 (some false) = some true ∧ avabStehtA 10000 20000 (some true) = some false ∧
    avabStehtA 20000 10000 none = some true ∧
    avabStehtA 0 0 (some true) = some true ∧ avabStehtA 0 0 (some false) = some false ∧
    avabStehtA 12000 12000 (some false) = some false ∧ avabStehtA 12000 12000 none = none := by
  decide

/-- Abs 4 Z 3 lit a: Der Unterhaltsabsetzbetrag steht zu, wenn das Kind nicht dem Haushalt des
    Steuerpflichtigen zugehört und weder ihm noch seinem nicht dauernd getrennt lebenden (Ehe-)Partner
    Familienbeihilfe für das Kind gewährt wird.
    @key p33/abs4/z3/lita -/
def uabVoraussetzung (haushaltszugehoerig familienbeihilfeDemSteuerpflichtigenOderPartner : Bool) : Bool :=
  !haushaltszugehoerig && !familienbeihilfeDemSteuerpflichtigenOderPartner

/-- Abs 4 Z 3 lit d: Wird die Unterhaltsverpflichtung nicht zur Gänze erfüllt, steht der Absetzbetrag nur
    für jene Monate zu, für die rechnerisch die volle Unterhaltsleistung erfüllt wurde
    (`Absetzbetraege.uabErfuellteMonate`; Beispiel in `Absetzbetraege.uab_teilzahlung_beispiel`).
    @key p33/abs4/z3/litd -/
theorem abs4_z3_litd_beispiel :
    uabErfuellteMonate 300000 40000 = 7 ∧ uabErfuellteMonate 280000 40000 = 7 ∧
    uabErfuellteMonate 279999 40000 = 6 ∧ uabErfuellteMonate 0 0 = 0 := by
  decide

/-! ## Abs 5 und 6: Verkehrsabsetzbetrag, Pendlereuro, Pensionistenabsetzbetrag -/

/-- Abs 5 Z 1 bis 3 und Z 4: Verkehrsabsetzbetrag 496 Euro; bei Pendlerpauschale 853 Euro bis 15 069 Euro
    Einkommen, einschleifend auf 496 Euro bis 16 056 Euro; Zuschlag 804 Euro bis 19 761 Euro,
    einschleifend auf null bis 30 259 Euro; Pendlereuro 6 Euro je Kilometer. Grenzfälle beidseitig
    (Cent).
    @key p33/abs5/satz1, p33/abs5/z1, p33/abs5/z2/satz1, p33/abs5/z2/satz2, p33/abs5/z3/satz1, p33/abs5/z3/satz2, p33/abs5/z4/satz1 -/
theorem abs5_betraege_und_grenzen_2026 :
    verkehrsabsetzbetragCent betraege2026 true false 3025900 = 49600 ∧
    verkehrsabsetzbetragCent betraege2026 true false 3100000 = 49600 ∧
    verkehrsabsetzbetragCent betraege2026 true false 1976100 = 49600 + 80400 ∧
    verkehrsabsetzbetragCent betraege2026 true true 1506900 = 85300 + 80400 ∧
    verkehrsabsetzbetragCent betraege2026 true true 1605600 = 49600 + 80400 ∧
    verkehrsabsetzbetragCent betraege2026 false true 1000000 = 0 ∧
    pendlereuroCent true true 10 = 6000 ∧ pendlereuroCent true false 10 = 0 ∧
    pendlereuroCent false true 10 = 0 := by
  decide

/-- Abs 6 Z 1 bis 3: Pensionistenabsetzbetrag 1 020 Euro, einschleifend zwischen 21 614 und 31 494 Euro
    auf null; erhöhter Pensionistenabsetzbetrag 1 502 Euro bei Ehegatten mit Partnereinkünften bis
    2 720 Euro ohne Anspruch auf den Alleinverdienerabsetzbetrag, einschleifend zwischen 24 616 und
    31 494 Euro. Er steht nur zu, wenn Abs 5 nicht zusteht (Dienstverhältnis).
    @key p33/abs6/satz1, p33/abs6/satz3, p33/abs6/z1/satz1, p33/abs6/z1/strich1, p33/abs6/z1/strich2, p33/abs6/z1/strich3, p33/abs6/z2/satz1, p33/abs6/z2/satz2, p33/abs6/z3/satz1, p33/abs6/z3/satz2 -/
theorem abs6_betraege_und_grenzen_2026 :
    pensionistenabsetzbetragCent betraege2026 false true false false 0 2161400 = 102000 ∧
    pensionistenabsetzbetragCent betraege2026 false true false false 0 3149400 = 0 ∧
    pensionistenabsetzbetragCent betraege2026 false true true false 2720 2461600 = 150200 ∧
    pensionistenabsetzbetragCent betraege2026 false true true false 2720 3149400 = 0 ∧
    pensionistenabsetzbetragCent betraege2026 false true true false 2721 2461600 = 102000 - 102000 * (2461600 - 2161400) / (3149400 - 2161400) ∧
    pensionistenabsetzbetragCent betraege2026 false true true true 2720 2461600 =
      pensionistenabsetzbetragCent betraege2026 false true false false 0 2461600 ∧
    pensionistenabsetzbetragCent betraege2026 true true true false 2720 2461600 = 0 := by
  decide

/-! ## Abs 7 und 8: Kindermehrbetrag und Erstattung -/

/-- Abs 7 Strich 1 und 2 sowie lit a und b Satz 1: Anspruch auf den Kindermehrbetrag haben
    Steuerpflichtige, die zumindest an 30 Tagen im Kalenderjahr steuerpflichtige Einkünfte nach
    § 2 Abs 3 Z 1 bis 4 erzielen oder im gesamten Kalenderjahr nur Kinderbetreuungsgeld, Wochengeld
    oder Pflegekarenzgeld bezogen haben, mit Kind (§ 106 Abs 1), wenn der Alleinverdiener- oder
    Alleinerzieherabsetzbetrag zusteht oder sich auch beim (Ehe-)Partner mit Einkünften eine
    Einkommensteuer unter 700 Euro ergibt (dann nur der Familienbeihilfeberechtigte).
    Wortlaut bis 2025; den Vorbehalt des BGBl. I Nr. 129/2026 zu lit a rechnet
    `kindermehrbetragBerechtigtImJahr`.
    @key p33/abs7/satz1, p33/abs7/strich1, p33/abs7/strich2, p33/abs7/litb -/
def kindermehrbetragBerechtigt (tageMitEinkuenften : Nat) (ganzesJahrNurTransferleistungen : Bool)
    (kinder : Nat) (avabOderAeab partnerSteuerUnter700 familienbeihilfeberechtigt : Bool) : Bool :=
  (30 ≤ tageMitEinkuenften || ganzesJahrNurTransferleistungen) && 0 < kinder &&
    (avabOderAeab || (partnerSteuerUnter700 && familienbeihilfeberechtigt))

/-- Wie `kindermehrbetragBerechtigt`, nach Kalenderjahr: Lit a gilt seit BGBl. I Nr. 129/2026 nur, „sofern nicht
    der (Ehe)Partner nach lit. b Anspruch auf den Kindermehrbetrag hat“ (`Absetzbetraege.kindermehrLitA`; für 2026
    offen).
    @key p33/abs7/lita -/
def kindermehrbetragBerechtigtImJahr (jahr tageMitEinkuenften : Nat) (ganzesJahrNurTransferleistungen : Bool)
    (kinder : Nat) (avabOderAeab partnerAnspruchLitB partnerSteuerUnter700 familienbeihilfeberechtigt : Bool) :
    Wertung :=
  Wertung.und (Wertung.ofBool ((30 ≤ tageMitEinkuenften || ganzesJahrNurTransferleistungen) && decide (0 < kinder)))
    (Wertung.oder (kindermehrLitA jahr avabOderAeab partnerAnspruchLitB)
      (Wertung.ofBool (partnerSteuerUnter700 && familienbeihilfeberechtigt)))

theorem abs7_vorbehalt_partner :
    kindermehrbetragBerechtigtImJahr 2025 30 false 1 true true false false = .ja ∧
    kindermehrbetragBerechtigtImJahr 2026 30 false 1 true true false false = .offen ∧
    kindermehrbetragBerechtigtImJahr 2027 30 false 1 true true false false = .nein ∧
    kindermehrbetragBerechtigtImJahr 2027 30 false 1 true false false false = .ja ∧
    kindermehrbetragBerechtigtImJahr 2027 30 false 1 false false true true = .ja ∧
    kindermehrbetragBerechtigtImJahr 2027 29 false 1 true false true true = .nein ∧
    kindermehrbetragBerechtigtImJahr 2027 0 true 1 true false false false = .ja ∧
    kindermehrbetragBerechtigtImJahr 2027 30 false 0 true false true true = .nein ∧
    kindermehrbetragBerechtigtImJahr 2027 30 false 1 false false true false = .nein ∧
    kindermehrbetragBerechtigtImJahr 2027 30 false 1 false false false true = .nein := by decide

/-- Abs 7: Der Kindermehrbetrag: 700 Euro für das erste Kind, für jedes weitere Kind 700 Euro mehr,
    abzüglich der Steuer nach Abs 1 (Lesart der Materialien, siehe `Absetzbetraege.kindermehrbetragCent`).
    Grenzfälle beidseitig an der Schwelle von 30 Tagen und von 700 Euro Steuer.
    @key p33/abs7/s1, p33/abs7/s2/satz1 -/
theorem abs7_kindermehrbetrag_grenzfaelle :
    kindermehrbetragBerechtigt 29 false 1 true false false = false ∧
    kindermehrbetragBerechtigt 30 false 1 true false false = true ∧
    kindermehrbetragBerechtigt 0 true 1 true false false = true ∧
    kindermehrbetragBerechtigt 30 false 0 true false false = false ∧
    kindermehrbetragBerechtigt 30 false 1 false true true = true ∧
    kindermehrbetragBerechtigt 30 false 1 false true false = false ∧
    kindermehrbetragCent true 1 0 = 70000 ∧ kindermehrbetragCent true 1 69999 = 1 ∧
    kindermehrbetragCent true 1 70000 = 0 ∧ kindermehrbetragCent true 2 0 = 140000 := by
  decide

/-- Abs 8 Z 1 bis 3 und 5: Ergibt sich nach Abs 1 und 2 eine Steuer unter null, wird insoweit der
    Alleinverdiener- bzw. Alleinerzieherabsetzbetrag erstattet, höchstens in Höhe der negativen Steuer;
    ebenso 55 % der Sozialversicherungsbeiträge (höchstens der Verkehrsabsetzbetrag, 750 Euro bei
    Pendlerpauschale, plus 804 Euro bei Zuschlag) bzw. 80 % bei Pensionisten (höchstens 723 Euro),
    jeweils begrenzt durch die negative Steuer.
    @key p33/abs8/z1, p33/abs8/z2, p33/abs8/z3/satz1, p33/abs8/z5 -/
theorem abs8_erstattung_2026 :
    avabErstattungCent (-50000) 61200 = 50000 ∧ avabErstattungCent (-70000) 61200 = 61200 ∧
    avabErstattungCent 0 61200 = 0 ∧
    svDeckelArbeitnehmerCent betraege2026 false false = 49600 ∧
    svDeckelArbeitnehmerCent betraege2026 true false = 75000 ∧
    svDeckelArbeitnehmerCent betraege2026 true true = 75000 + 80400 ∧
    svRueckerstattungCent (-100000) 55 60000 49600 = 33000 ∧
    svRueckerstattungCent (-100000) 55 200000 49600 = 49600 ∧
    svRueckerstattungCent (-20000) 55 200000 49600 = 20000 ∧
    svRueckerstattungCent (-100000) 80 100000 (100 * betraege2026.svPensionMax) = 72300 := by
  decide

/-! ## Abs 10: Durchschnittssteuersatz -/

/-- Abs 10 Satz 1 und 2: Ist ein Durchschnittssteuersatz (Progressionsvorbehalt) zu berücksichtigen, wird
    er zunächst ohne die Abzüge nach Abs 3a bis 6 ermittelt, und von der damit ermittelten Steuer
    werden die Abzüge abgezogen. Modell: Der Satz ist `steuerCent / einkommenCent`, er wird auf den
    Einkommensteil `teilCent` angewandt (Kreuzmultiplikation, abgerundet), danach werden die Abzüge
    abgezogen (die Steuer kann negativ werden).
    @key p33/abs10/satz1, p33/abs10/satz2 -/
def steuerMitDurchschnittssatz (steuerCent einkommenCent teilCent abzuegeCent : Nat) : Int :=
  ((if einkommenCent = 0 then 0 else steuerCent * teilCent / einkommenCent : Nat) : Int) - (abzuegeCent : Int)

theorem durchschnittssatz_beispiel :
    steuerMitDurchschnittssatz 100000 400000 100000 0 = 25000 ∧
    steuerMitDurchschnittssatz 100000 400000 100000 30000 = -5000 ∧
    steuerMitDurchschnittssatz 100000 400000 400000 30000 = 70000 := by
  decide

/-- Die Anmerkungen am Ende des § 33 nennen die Beträge für 2027 (BGBl. II Nr. 260/2026) und den
    Kinderabsetzbetrag 2025 (70,90 Euro, BGBl. II Nr. 314/2024); sie stimmen mit den Werten in
    `Tarif.tarif2027` und `Absetzbetraege.betraege2027` überein.
    @key p33/abs10/satz3 -/
theorem anmerkungen_2027 :
    Tarif.tarif2027.g1 = 13846 ∧ Tarif.tarif2027.g2 = 22491 ∧ Tarif.tarif2027.g3 = 37285 ∧
    Tarif.tarif2027.g4 = 71960 ∧ Tarif.tarif2027.g5 = 107236 ∧
    betraege2027.avab1 = 626 ∧ betraege2027.avab2 = 847 ∧ betraege2027.avabWeitere = 280 ∧
    betraege2027.partnerGrenze = 7579 ∧ betraege2027.uab1 = 39 ∧ betraege2027.uab2 = 58 ∧
    betraege2027.uabWeitere = 77 ∧ betraege2027.vab = 508 ∧ betraege2027.vabErhoeht = 873 ∧
    betraege2027.vabErhoehtUnter = 15411 ∧ betraege2027.vabErhoehtOber = 16420 ∧
    betraege2027.vabZuschlag = 823 ∧ betraege2027.vabZuschlagUnter = 20209 ∧
    betraege2027.vabZuschlagOber = 30945 ∧ betraege2027.pabPartnerGrenze = 2782 ∧
    betraege2027.pabErhoeht = 1537 ∧ betraege2027.pabErhoehtUnter = 25174 ∧
    betraege2027.pabOber = 32208 ∧ betraege2027.pab = 1044 ∧ betraege2027.pabUnter = 22104 ∧
    betraege2027.svPendlerMax = 767 ∧ betraege2027.svPensionMax = 740 := by
  decide

/-! ## § 33a: Inflationsanpassung -/

/-- Abs 2: Die kalte Progression ist das inflationsbedingte Mehraufkommen an Einkommensteuer, die
    Differenz zwischen dem Aufkommen auf Grundlage nicht angepasster Beträge und dem Aufkommen bei
    Anpassung nach § 33 Abs 1a mit einer gemäß Abs 3 ermittelten positiven Inflationsrate (Cent).
    @key p33a/abs1, p33a/abs2 -/
def kalteProgressionCent (aufkommenOhneAnpassungCent aufkommenMitAnpassungCent : Nat) : Nat :=
  aufkommenOhneAnpassungCent - aufkommenMitAnpassungCent

/-- Abs 3: Die Inflationsrate ist das arithmetische Mittel der Jahresinflationsraten des
    Verbraucherpreisindexes für Juli des Vorjahres bis Mai des laufenden Jahres sowie des vorläufigen
    Werts für Juni (zwölf Werte, in Zehntel Prozentpunkten), auf das Zehntel eines Prozentpunktes
    gerundet. Das Modell rundet kaufmännisch (bei genau der Hälfte auf).
    @key p33a/abs3/satz1, p33a/abs3/satz2 -/
def inflationsrateZehntel (raten : List Int) : Option Int :=
  if raten.length = 12 then some ((2 * raten.foldl (· + ·) 0 + 12) / 24) else none

theorem inflationsrate_beispiele :
    inflationsrateZehntel (List.replicate 12 34) = some 34 ∧
    inflationsrateZehntel [30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 31] = some 30 ∧
    inflationsrateZehntel [30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 31, 31] = some 30 ∧
    inflationsrateZehntel [30, 30, 30, 30, 30, 30, 30, 30, 30, 31, 31, 31] = some 30 ∧
    inflationsrateZehntel [30, 30, 30, 30, 30, 30, 31, 31, 31, 31, 31, 31] = some 31 ∧
    inflationsrateZehntel [30, 30] = none := by
  decide

/-- Abs 4 Satz 1 und 2: Die Beträge werden im Ausmaß von zwei Dritteln der positiven Inflationsrate
    (in Zehntel Prozentpunkten: Faktor `(3000 + 2 r) / 3000`) angepasst und auf volle Euro aufgerundet;
    bei einer Rate von null oder darunter bleibt der Betrag unverändert (das Gesetz nennt nur die
    positive Inflationsrate).
    @key p33a/abs4/satz1, p33a/abs4/satz2 -/
def angepasst (betrag : Nat) (inflationZehntel : Int) : Nat :=
  if inflationZehntel ≤ 0 then betrag
  else (betrag * (3000 + 2 * inflationZehntel.toNat) + 2999) / 3000

/-- Bei der Rate 3,4 % (34 Zehntel) ist das genau die Rechenvorschrift der Verordnung für 2027
    (`Tarif.anheben2027`: Faktor 767/750). -/
theorem anpassung_2027_ist_verordnung (g : Nat) : angepasst g 34 = Tarif.anheben2027 g := by
  unfold angepasst Tarif.anheben2027
  have h : (34 : Int).toNat = 34 := rfl
  have h2 : ¬ ((34 : Int) ≤ 0) := by decide
  simp only [h2, h, ↓reduceIte]
  omega

theorem anpassung_grenzfaelle :
    angepasst 13539 34 = 13846 ∧ angepasst 13539 0 = 13539 ∧ angepasst 13539 (-5) = 13539 ∧
    angepasst 1 1 = 2 := by
  decide

/-- Abs 4 Satz 3: Die für das Folgejahr angepassten Beträge sind bis zum 31. August des laufenden
    Kalenderjahres mit Verordnung kundzumachen.
    @key p33a/abs4/satz3 -/
def kundmachungRechtzeitig (kundmachung : Datum) (laufendesJahr : Nat) : Bool :=
  Datum.le kundmachung ⟨laufendesJahr, 8, 31⟩

theorem kundmachung_grenzfall :
    kundmachungRechtzeitig ⟨2026, 8, 31⟩ 2026 = true ∧ kundmachungRechtzeitig ⟨2026, 9, 1⟩ 2026 = false := by
  decide

/-! ## Weitere Grenzfälle -/

/-- Abs 3 Z 1: Das Kinderabsetzbetrag-Jahr zählt höchstens zwölf Monate. -/
theorem kab_monate_grenzfaelle :
    kinderabsetzbetragJahrCent 8000 2 12 = 192000 ∧ kinderabsetzbetragJahrCent 8000 1 13 = 96000 ∧
    kinderabsetzbetragJahrCent 8000 1 6 = 48000 := by
  decide

/-- Abs 3 Z 2: Valorisierung mit Rundung auf zehn Cent. -/
theorem kab_valorisierung_beispiel :
    kinderabsetzbetragValorisiertCent 1005 1041 1000 = 1050 := by
  decide

/-- Abs 3a Z 4: Eine einzige Lebensgemeinschaft in einem Monat genügt, wenn der Unterhaltsabsetzbetrag
    in den übrigen Monaten zusteht. -/
theorem partner_ein_monat : istPartnerFuerFbp false 1 true = true := by decide

/-- Abs 4 Z 3 lit a: Beide Bedingungen müssen vorliegen. -/
theorem uab_voraussetzung_kombinationen :
    uabVoraussetzung false false = true ∧ uabVoraussetzung true false = false ∧
    uabVoraussetzung false true = false ∧ uabVoraussetzung true true = false := by
  decide

/-- Abs 10: Bei einem Einkommen von einem Cent oder null wird richtig gerechnet bzw. null gesetzt. -/
theorem durchschnittssatz_kleine_einkommen :
    steuerMitDurchschnittssatz 100 1 1 0 = 100 ∧ steuerMitDurchschnittssatz 100 0 50 0 = 0 := by
  decide

/-- § 33a Abs 2: Kalte Progression ist die Differenz der Aufkommen. -/
theorem kalte_progression_beispiel : kalteProgressionCent 1000 400 = 600 := by decide

/-- § 33a Abs 3: Die Rundung ist beidseitig: fünf Zehntel von zwölf Werten sind ein Mittel von 0,42,
    gerundet 0 Zehntel. -/
theorem inflationsrate_runden_ab :
    inflationsrateZehntel [0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1] = some 0 := by
  decide

/-! ## § 33a Abs 2 und Abs 6 Z 1 lit c: das abzugeltende Restvolumen -/

/-- Das noch nicht nach Abs 4 erfasste Volumen: Aufkommen nach der Anpassung gemäß Abs 4 minus Aufkommen bei voller
    Anpassung. `mitHoechststeuersatz = false` misst die volle Anpassung wie Abs 2 (nur die Beträge nach § 33 Abs 1a),
    `true` wie der Progressionsbericht nach Abs 6 Z 1 lit c, der zusätzlich den Grenzbetrag des Höchststeuersatzes
    anpasst. -/
def restVolumen (mitHoechststeuersatz : Bool) (aufkommenAbs4 angepasstAbs2 angepasstLitC : Int) : Int :=
  aufkommenAbs4 - (if mitHoechststeuersatz then angepasstLitC else angepasstAbs2)

/-- Die Lesarten weichen genau dann ab, wenn die Anpassung des Höchststeuersatz-Grenzbetrags das Aufkommen ändert. -/
theorem restVolumen_lesarten_weichen_ab_gdw (d a c : Int) :
    restVolumen false d a c ≠ restVolumen true d a c ↔ a ≠ c := by
  unfold restVolumen
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

/-- Zahlenbeispiel: 100 nach Abs 4, 90 nach Abs 2, 89 mit Höchststeuersatz: 10 oder 11. -/
theorem restVolumen_fall : restVolumen false 100 90 89 = 10 ∧ restVolumen true 100 90 89 = 11 := by decide

end AustrianLawLean.EStG.Tarifstellen
