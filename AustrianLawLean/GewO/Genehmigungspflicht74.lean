import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Braucht die Betriebsanlage eine Genehmigung? (§§ 74 bis 76, 76b, 80a und 81 GewO 1994)

Eine ‚Betriebsanlage‘ ist eine ortsgebundene Einrichtung, in der gewerblich gearbeitet wird: eine Werkstatt, ein Lokal, ein Lager. Sie braucht
eine Genehmigung, wenn sie geeignet ist, jemanden zu gefährden oder zu stören. Dieses Modul rechnet die Schwellen, wer ‚Nachbar‘ ist, die Ausnahmen
(Ladestationen, Photovoltaik) und wann eine Änderung neu genehmigt werden muss.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 74 (`NOR40194277`) seit 18. Juli 2017, § 75 (`NOR12082334`) seit 19. März 1994, § 76 (`NOR12089021`) seit 1. Juli 1997, § 76b (`NOR40281318`) seit 30. Oktober 2026, § 80a (`NOR40281319`) seit 30. Oktober 2026, § 81 (`NOR40277601`) seit 20. Mai 2026. Vorfassung: § 81 (`NOR40194279`, 18. Juli 2017 bis 19. Mai 2026).

Die Freistellungen der §§ 76a, 76b und 80a und der Bestandsschutz des § 376 Z 73 (`NOR40281316`, seit 30. Oktober 2026) gehen in die Gesamtfragen ein; § 376 gehört sonst zum Übergangsrecht (§ 382: `NOR40281317`).
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 74 GewO** (`NOR40194277`):
  * § 74 Abs 1: „Unter einer gewerblichen Betriebsanlage ist jede örtlich gebundene Einrichtung zu verstehen, die der Entfaltung einer gewerblichen Tätigkeit nicht bloß vorübergehend zu dienen bestimmt ist.“
  * § 74 Abs 2 Satz 1: „Gewerbliche Betriebsanlagen dürfen nur mit Genehmigung der Behörde errichtet oder betrieben werden, wenn sie wegen der Verwendung von Maschinen und Geräten, wegen ihrer Betriebsweise, wegen ihrer Ausstattung oder sonst geeignet sind,“
  * § 74 Abs 2 Z 1: „das Leben oder die Gesundheit des Gewerbetreibenden, der nicht den Bestimmungen des ArbeitnehmerInnenschutzgesetzes, BGBl. Nr. 450/1994, in der jeweils geltenden Fassung, unterliegenden mittätigen Familienangehörigen oder des nicht den Bestimmungen des ArbeitnehmerInnenschutzgesetzes, BGBl. Nr. 450/1994, in der jeweils geltenden Fassung, unterliegenden mittätigen eingetragenen Partners, der Nachbarn oder der Kunden, die die Betriebsanlage der Art des Betriebes gemäß aufsuchen, oder das Eigentum oder sonstige dingliche Rechte der Nachbarn zu gefährden; als dingliche Rechte im Sinne dieses Bundesgesetzes gelten auch die im § 2 Abs. 1 Z 4 lit. g angeführten Nutzungsrechte,“
  * § 74 Abs 2 Z 2: „die Nachbarn durch Geruch, Lärm, Rauch, Staub, Erschütterung oder in anderer Weise zu belästigen,“
  * § 74 Abs 2 Z 3: „die Religionsausübung in Kirchen, den Unterricht in Schulen, den Betrieb von Kranken- und Kuranstalten oder die Verwendung oder den Betrieb anderer öffentlichen Interessen dienender benachbarter Anlagen oder Einrichtungen zu beeinträchtigen,“
  * § 74 Abs 2 Z 4: „die Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs an oder auf Straßen mit öffentlichem Verkehr wesentlich zu beeinträchtigen oder“
  * § 74 Abs 2 Z 5: „eine nachteilige Einwirkung auf die Beschaffenheit der Gewässer herbeizuführen, sofern nicht ohnedies eine Bewilligung auf Grund wasserrechtlicher Vorschriften vorgeschrieben ist.“
  * § 74 Abs 3: „Die Genehmigungspflicht besteht auch dann, wenn die Gefährdungen, Belästigungen, Beeinträchtigungen oder nachteiligen Einwirkungen nicht durch den Inhaber der Anlage oder seine Erfüllungsgehilfen, sondern durch Personen in der Betriebsanlage bewirkt werden können, die die Anlage der Art des Betriebes gemäß in Anspruch nehmen.“
  * § 74 Abs 4 Satz 1: „Bergbauanlagen, in denen vom Bergbauberechtigten auch gewerbliche Tätigkeiten ausgeübt werden, die mit Tätigkeiten der im § 2 Abs. 1 oder im § 107 des Mineralrohstoffgesetzes - MinroG, BGBl. I Nr. 38/1999, in der jeweils geltenden Fassung, genannten Art in wirtschaftlichem und fachlichem Zusammenhang stehen, bedürfen keiner Genehmigung gemäß Abs. 2, wenn sie nach bergrechtlichen Vorschriften bewilligt sind und der Charakter der Anlage als Bergbauanlage gewahrt bleibt.“
  * § 74 Abs 4 Satz 2: „Weist eine Anlage nicht mehr den Charakter einer Bergbauanlage, sondern den Charakter einer gewerblichen Betriebsanlage auf, so hat dies der Anlageninhaber unverzüglich der Bergbehörde, die die Anlage bewilligt hat, und der nunmehr zur Genehmigung der Anlage zuständigen Gewerbebehörde anzuzeigen.“
  * § 74 Abs 4 Satz 3: „Ab dem Einlangen dieser Anzeige bei der Gewerbebehörde gilt die Anlagenbewilligung nach bergrechtlichen Vorschriften als Genehmigung gemäß Abs. 2.“
  * § 74 Abs 5: „Anlagen zur Erzeugung elektrischen Stroms, die auch der mit dieser Tätigkeit in wirtschaftlichem und fachlichem Zusammenhang stehenden Gewinnung und Abgabe von Wärme dienen, bedürfen keiner Genehmigung gemäß Abs. 2, wenn sie nach anderen bundesrechtlichen Vorschriften für derartige Anlagen bewilligt sind und der Charakter der Anlage als Stromerzeugungsanlage gewahrt bleibt.“
  * § 74 Abs 6: „Abs. 4 vorletzter und letzter Satz gilt sinngemäß für eine nach anderen als bergrechtlichen Vorschriften genehmigte oder bewilligte Anlage, die nicht mehr den Charakter einer solchen vom Geltungsbereich dieses Bundesgesetzes ausgenommenen Anlage, sondern den Charakter einer gewerblichen Betriebsanlage im Sinne des Abs. 2 aufweist.“
  * § 74 Abs 7: „Der Bundesminister für wirtschaftliche Angelegenheiten kann Arten von Betriebsanlagen, für die jedenfalls keine Genehmigung erforderlich ist, durch Verordnung bezeichnen, wenn von ihnen erwartet werden kann, daß die gemäß § 74 Abs. 2 wahrzunehmenden Interessen hinreichend geschützt sind.“
* **§ 75 GewO** (`NOR12082334`):
  * § 75 Abs 1: „Unter einer Gefährdung des Eigentums im Sinne des § 74 Abs. 2 Z 1 ist die Möglichkeit einer bloßen Minderung des Verkehrswertes des Eigentums nicht zu verstehen.“
  * § 75 Abs 2 Satz 1: „Nachbarn im Sinne dieses Bundesgesetzes sind alle Personen, die durch die Errichtung, den Bestand oder den Betrieb einer Betriebsanlage gefährdet oder belästigt oder deren Eigentum oder sonstige dingliche Rechte gefährdet werden könnten.“
  * § 75 Abs 2 Satz 2: „Als Nachbarn gelten nicht Personen, die sich vorübergehend in der Nähe der Betriebsanlage aufhalten und nicht im Sinne des vorherigen Satzes dinglich berechtigt sind.“
  * § 75 Abs 2 Satz 3: „Als Nachbarn gelten jedoch die Inhaber von Einrichtungen, in denen sich, wie etwa in Beherbergungsbetrieben, Krankenanstalten und Heimen, regelmäßig Personen vorübergehend aufhalten, hinsichtlich des Schutzes dieser Personen, und die Erhalter von Schulen hinsichtlich des Schutzes der Schüler, der Lehrer und der sonst in Schulen ständig beschäftigten Personen.“
  * § 75 Abs 3: „Als Nachbarn sind auch die im Abs. 2 erster Satz genannten Personen zu behandeln, die auf grenznahen Grundstücken im Ausland wohnen, wenn in dem betreffenden Staat österreichische Nachbarn in den entsprechenden Verfahren rechtlich oder doch tatsächlich den gleichen Nachbarschaftsschutz genießen.“
* **§ 76 GewO** (`NOR12089021`):
  * § 76 Abs 1: „Der Bundesminister für wirtschaftliche Angelegenheiten kann durch Verordnung Maschinen, Geräte und Ausstattungen bezeichnen, deren Verwendung für sich allein die Genehmigungspflicht einer Anlage nicht begründet, weil sie so beschaffen sind oder mit Schutzvorrichtungen so versehen oder für ihre Verwendung andere Schutzmaßnahmen, zu denen auch die Beigabe von Aufstellungs-, Montage-, Bedienungs-, Kontroll- und Wartungsanleitungen zählt, so getroffen sind, daß nach dem Stand der Technik (§ 71a) und dem Stand der medizinischen oder der sonst in Betracht kommenden Wissenschaften zu erwarten ist, daß Gefährdungen, Belästigungen, Beeinträchtigungen oder nachteilige Einwirkungen im Sinne des § 74 Abs. 2 oder Belastungen der Umwelt (§ 69a) vermieden werden.“
  * § 76 Abs 2 Satz 1: „Ist diesbezüglich keine Regelung in einer Verordnung gemäß Abs. 1 erlassen worden, so hat der Bundesminister für wirtschaftliche Angelegenheiten für eine bestimmte Bauart, für eine bestimmte Maschine, für ein bestimmtes Gerät oder für eine bestimmte Ausstattung auf Antrag durch Bescheid festzustellen, ob die Voraussetzungen gemäß Abs. 1 dafür gegeben sind, daß die Verwendung dieser Bauart, dieser Maschine, dieses Gerätes oder dieser Ausstattung für sich allein die Genehmigungspflicht einer Anlage nicht begründet.“
  * § 76 Abs 2 Satz 2: „Der Antrag kann vom Erzeuger oder auch von anderen Personen gestellt werden, die ein sachliches Interesse an der Feststellung nachweisen.“
  * § 76 Abs 3: „Im Genehmigungsverfahren sind unter Abs. 1 oder Abs. 2 fallende Maschinen, Geräte oder Ausstattungen nur dann zu berücksichtigen, wenn durch die Verbindung der Maschine, des Gerätes oder der Ausstattung mit anderen Anlageteilen oder durch die Anzahl der Maschinen, Geräte oder Ausstattungen Gefährdungen, Belästigungen, Beeinträchtigungen oder nachteilige Einwirkungen im Sinne des § 74 Abs. 2 bewirkt werden können.“
* **§ 76b GewO** (`NOR40281318`):
  * § 76b Abs 1: „Für eine gewerbliche Betriebsanlage, welche ausschließlich den Betrieb von E-Ladestationen für elektrisch betriebene Kraftfahrzeuge zum Gegenstand hat, ist keine Genehmigung erforderlich.“
  * § 76b Abs 2 Satz 1: „Gewerbliche Betriebsanlagen im Sinne des Abs. 1 müssen von einem uneingeschränkt zur Ausübung des Gewerbes der Elektrotechnik oder uneingeschränkt zur Ausübung des Gewerbes der Baumeister befugten Gewerbetreibenden geplant und errichtet werden.“
  * § 76b Abs 2 Satz 2: „Eine Gewerbeberechtigung zur Ausübung des Gewerbes der Elektrotechnik, die lediglich die Befugnis zur Planung und Errichtung von Alarmanlagen ausschließt, gilt als uneingeschränkt im Sinne des ersten Satzes.“
  * § 76b Abs 3: „Inhaber gewerblicher Betriebsanlagen im Sinne des Abs. 1 müssen für diese Betriebsanlagen im Abstand von höchstens fünf Jahren, bei außergewöhnlicher Beanspruchung (beispielsweise explosionsgefährdete Bereiche oder Verwendung explosionsgefährlicher Arbeitsstoffe) im Abstand von höchstens drei Jahren, eine wiederkehrende Überprüfung der elektrotechnischen Betriebssicherheit gemäß der Elektroschutzverordnung 2012 (ESV 2012), BGBl. II Nr. 33/2012 in der jeweils geltenden Fassung, und den dem Stand der Technik entsprechenden Regeln der Technik durchführen.“
  * § 76b Abs 4 Satz 1: „Der Prüfbericht und die Dokumentation gemäß Abs. 3 sowie eine Ausführungsbestätigung der Planung und Errichtung durch einen befugten Gewerbetreibenden im Sinne des Abs. 2 sind in der betreffenden gewerblichen Betriebsanlage oder im Fall, dass die Betriebsanlage weder die Eigenschaft des Standortes noch einer gemäß § 46 Abs. 3 geführten Betriebsstätte hat, im Standort der Gewerbeberechtigung, aufzubewahren und zur jederzeitigen Einsichtnahme durch die Behörde bereit zu halten.“
  * § 76b Abs 4 Satz 2: „Sofern die Behörde auf amtswegiges Ersuchen diese Unterlagen vom Inhaber schriftlich übermittelt erhalten hat, müssen diese Unterlagen nicht an Ort und Stelle bereitgehalten werden.“
* **§ 80a GewO** (`NOR40281319`):
  * § 80a Abs 1: „Für Änderungen gewerblicher Betriebsanlagen, welche die Errichtung einer zur Betriebsanlage gehörigen und deren Betrieb dienenden Photovoltaikanlage zum Gegenstand haben, oder welche die Errichtung von zur Betriebsanlage gehörigen E-Ladestationen für elektrisch betriebene Kraftfahrzeuge zum Gegenstand haben, oder welche die Errichtung einer zur Betriebsanlage gehörigen und deren Betrieb dienenden elektrischer Batteriespeicher im Sinne des Anhangs 1 Z 16 lit. c oder Z 17 lit. c Erneuerbaren-Ausbau-Beschleunigungsgesetz – EABG, BGBl. I Nr. 47/2026, zum Gegenstand haben, ist keine Genehmigung erforderlich.“
  * § 80a Abs 2 Satz 1: „Änderungen gewerblicher Betriebsanlagen im Sinne des Abs. 1 müssen von einem uneingeschränkt zur Ausübung des Gewerbes der Elektrotechnik oder uneingeschränkt zur Ausübung des Gewerbes der Baumeister befugten Gewerbetreibenden geplant und errichtet werden.“
  * § 80a Abs 2 Satz 2: „Eine Gewerbeberechtigung zur Ausübung des Gewerbes der Elektrotechnik, die lediglich die Befugnis zur Planung und Errichtung von Alarmanlagen ausschließt, gilt als uneingeschränkt im Sinne des ersten Satzes.“
  * § 80a Abs 3: „Inhaber gewerblicher Betriebsanlagen, in denen Geräte und Ausstattungen im Sinne des Abs. 1 bestehen, müssen für diese Geräte und Ausstattungen im Abstand von höchstens fünf Jahren, bei außergewöhnlicher Beanspruchung (beispielsweise explosionsgefährdete Bereiche oder Verwendung explosionsgefährlicher Arbeitsstoffe) im Abstand von höchstens drei Jahren, eine wiederkehrende Überprüfung der elektrotechnischen Betriebssicherheit gemäß der ESV 2012 und den dem Stand der Technik entsprechenden Regeln der Technik durchführen.“
  * § 80a Abs 4: „Der Prüfbericht und die Dokumentation gemäß Abs. 3 sowie eine Ausführungsbestätigung der Planung und Errichtung durch einen befugten Gewerbetreibenden im Sinne des Abs. 2 sind in der betreffenden gewerblichen Betriebsanlage aufzubewahren und zur jederzeitigen Einsichtnahme durch die Behörde bereit zu halten.“
* **§ 81 GewO** (`NOR40277601`):
  * § 81 Abs 1 Satz 1: „Wenn es zur Wahrung der im § 74 Abs. 2 umschriebenen Interessen erforderlich ist, bedarf auch die Änderung einer genehmigten Betriebsanlage einer Genehmigung im Sinne der vorstehenden Bestimmungen.“
  * § 81 Abs 1 Satz 2: „Diese Genehmigung hat auch die bereits genehmigte Anlage so weit zu umfassen, als es wegen der Änderung zur Wahrung der im § 74 Abs. 2 umschriebenen Interessen gegenüber der bereits genehmigten Anlage erforderlich ist.“
  * § 81 Abs 2 Satz 1: „Eine Genehmigungspflicht nach Abs. 1 ist jedenfalls in folgenden Fällen nicht gegeben:“
  * § 81 Abs 2 Z 1: „bescheidmäßig zugelassene Änderungen gemäß § 79c Abs. 2,“
  * § 81 Abs 2 Z 2: „Änderungen zur Einhaltung von anderen oder zusätzlichen Auflagen gemäß § 79 Abs. 1 oder § 79b,“
  * § 81 Abs 2 Z 3: „Änderungen zur Anpassung an Verordnungen auf Grund des § 82 Abs. 1,“
  * § 81 Abs 2 Z 4: „Bescheiden gemäß § 82 Abs. 3 oder 4 entsprechende Änderungen,“
  * § 81 Abs 2 Z 5: „Ersatz von Maschinen, Geräten oder Ausstattungen durch gleichartige Maschinen, Geräte oder Ausstattungen; Maschinen, Geräte oder Ausstattungen sind gleichartig, wenn ihr Verwendungszweck dem der in der Anlage befindlichen Maschinen, Geräte oder Ausstattungen entspricht und die von ihnen zu erwartenden Auswirkungen von den Auswirkungen der in der Anlage befindlichen Maschinen, Geräte oder Ausstattungen nicht so abweichen, daß der Ersatz als genehmigungspflichtige Änderung gemäß Abs. 1 zu behandeln ist.“
  * § 81 Abs 2 Z 6: „Änderungen durch den Einsatz von Maschinen, Geräten oder Ausstattungen, die unter Verordnungen gemäß § 76 Abs. 1 fallen oder in Bescheiden gemäß § 76 Abs. 2 angeführt sind, sofern § 76 Abs. 3 nicht entgegensteht,“
  * § 81 Abs 2 Z 7: „Änderungen, die das Emissionsverhalten der Anlage zu den Nachbarn nicht nachteilig beeinflussen und die auf Grund der besonderen Situation des Einzelfalles erwarten lassen, dass überhaupt oder bei Einhaltung der erforderlichenfalls vorzuschreibenden Auflagen Gefährdungen des Lebens oder der Gesundheit von Personen vermieden und Beeinträchtigungen oder nachteilige Einwirkungen im Sinne des § 74 Abs. 2 Z 3 bis 5 auf ein zumutbares Maß beschränkt werden,“
  * § 81 Abs 2 Z 8: „Sanierung gemäß § 12 des Luftreinhaltegesetzes für Kesselanlagen, BGBl. Nr. 380/1988,“
  * § 81 Abs 2 Z 9: „Änderungen, die das Emissionsverhalten der Anlage nicht nachteilig beeinflussen,“
  * § 81 Abs 2 Z 10: „Fortschreibung des Abfallwirtschaftskonzeptes (§ 353 Z 1 lit. c),“
  * § 81 Abs 2 Z 11: „Änderungen von vorübergehender, sechs Wochen nicht überschreitender Dauer, die keine Gefährdung des Lebens oder der Gesundheit von Personen bewirken und aus Anlass von Ereignissen oder Veranstaltungen, die in kulturellem oder sportlichem Interesse überregional breiter Kreise der Bevölkerung stattfinden, vorgenommen werden.“
  * § 81 Abs 3: „Änderungen gemäß Abs. 2 Z 7 sind der zur Genehmigung der Anlage zuständigen Behörde vorher anzuzeigen.“
  * § 81 Abs 4 Satz 1: „Im Fall einer genehmigungspflichtigen Änderung nach Abs. 1, jedoch mindestens alle sieben Jahre, ist das Abfallwirtschaftskonzept fortzuschreiben.“
  * § 81 Abs 4 Satz 2: „Die Fortschreibung einer gültigen Umwelterklärung gemäß der Verordnung (EG) Nr. 1221/2009 über die freiwillige Teilnahme von Organisationen an einem Gemeinschaftssystem für Umweltmanagement und Umweltbetriebsprüfung (EMAS), ABl. Nr. L 342 vom 22. 12. 2009, S. 1, gilt als Fortschreibung im Sinne dieses Bundesgesetzes.“
* **§ 376 GewO** (`NOR40281316`):
  * § 376 Z 73 Satz 1: „E-Ladestationen für elektrisch betriebene Kraftfahrzeuge, Photovoltaikanlagen und elektrische Batteriespeicher im Sinne des Anhangs 1 Z 16 lit. c oder Z 17 lit. c EABG, die Gegenstand oder Bestandteil einer gewerblichen Betriebsanlage sind und bis zum Tag vor dem Inkrafttreten dieses Bundesgesetzes errichtet und betrieben worden sind, bedürfen keiner Genehmigung im Sinne des Ersten Hauptstücks, 8. Kapitel.“
  * § 376 Z 73 Satz 2: „Sofern für solche Geräte und Ausstattungen nicht entweder a) eine höchstens fünf Jahre alte Ausführungsbestätigung durch einen uneingeschränkt im Sinne der §§ 76b Abs. 2 und 80a Abs. 2 zur Ausübung des Gewerbes der Elektrotechnik oder uneingeschränkt zur Ausübung des Gewerbes der Baumeister befugten Gewerbetreibenden, oder b) ein höchstens fünf Jahre, bei außergewöhnlicher Beanspruchung (beispielsweise explosionsgefährdete Bereiche oder Verwendung explosionsgefährlicher Arbeitsstoffe) ein höchstens drei Jahre, alter Prüfbericht und die Dokumentation zur Überprüfung der elektrotechnischen Betriebssicherheit gemäß der ESV 2012 und den dem Stand der Technik entsprechenden Regeln der Technik, erstellt worden ist und im Sinne der §§ 76b Abs. 4 oder 80a Abs. 4 zur jederzeitigen Einsicht durch die Behörde bereit gehalten wird, muss für solche Geräte und Ausstattungen bis spätestens sechs Monate nach dem im § 382 Abs. 122 bestimmten Zeitpunkt eine Überprüfung der elektrotechnischen Betriebssicherheit gemäß den dem Stand der Technik entsprechenden Regeln der Technik durchgeführt und der Prüfbericht und die Dokumentation im Sinne der §§ 76b Abs. 4 oder §80a Abs. 4 zur jederzeitigen Einsicht durch die Behörde bereitgehalten werden.“
* **§ 382 GewO** (`NOR40282672`):
  * § 382 Abs 122: „§ 81 Abs. 2 Z 11 in der Fassung des Bundesgesetzes BGBl. I Nr. 33/2026 tritt mit Ablauf des Tages seiner Kundmachung in Kraft.“
  * § 382 Abs 123: „§ 2 Abs. 1 Z 14 und Abs. 4 Z 10, § 57 Abs. 5, § 76b, § 79d Abs. 2 Z 2, § 80 Abs. 1 und 3, § 80a, § 82c, § 90a, § 114, § 144 Abs. 2 Z 4, § 333b, § 358a, § 366 Abs. 1 Z 3b und 11, § 367 Z 24b bis 24d und § 376 Z 73 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2026 treten mit Ablauf des Tages der Kundmachung in Kraft; gleichzeitig tritt § 54 Abs. 3 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Ab 1. Jänner 2027 (EABG):** Die Freistellung des § 80a ist von § 13 EABG zu unterscheiden: Eine Solaranlage auf oder an
einem Gebäude, die nicht vor allem der Erzeugung dient, ist in der Regel frei (§ 13 Abs 4 EABG, `EABG.Verfahren.verfahren`); für
andere Energieanlagen gilt das Verfahren nach dem EABG. Dieses Modul rechnet nur die Gewerbeordnung.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 nach Rechtssätzen; nicht alle Treffer gelesen, die Liste ist eine Auswahl.

VwGH, § 74 mit Suchwort ‚Eignung‘ (42 Treffer, 10 gelesen):
* Ra 2023/04/0275, ECLI:AT:VWGH:2024:RA2023040275.L01: »begründet schon die (grundsätzliche) Eignung einer Betriebsanlage« – das Modell verlangt daher nur die Eignung.
* Ra 2021/04/0111, ECLI:AT:VWGH:2021:RA2021040111.L03: »nicht von vornherein ausgeschlossen werden können«
* Ro 2015/04/0002, ECLI:AT:VWGH:2015:RO2015040002.J04: »die gesamte gewerbliche Betriebsanlage, die eine Einheit darstellt« – Gegenstand der Genehmigung.
* Ra 2023/04/0262, ECLI:AT:VWGH:2026:RA2023040262.L02: »schon an die Errichtung (und nicht erst den Betrieb) der Betriebsanlage«

VwGH, § 75 (173 Treffer, 10 gelesen):
* Ra 2025/04/0151, ECLI:AT:VWGH:2026:RA2025040151.L03: »nur den Schutz seines Eigentums vor der Vernichtung der Substanz« – passt zu `wertminderung_keine_gefaehrdung`.

VwGH, § 81 mit Suchwort ‚Emissionsverhalten‘ (15 Treffer, 10 gelesen):
* Ra 2017/04/0048, ECLI:AT:VWGH:2017:RA2017040048.L03: »auf den durch die erteilten Genehmigungen bestehenden Konsens« – Vergleichsmaßstab für Änderungen ist der Konsens, nicht der tatsächliche Zustand; im Modell Eingabe.

VfGH, § 74 (9 Treffer, nur Leitsätze und Rechtssätze): die Treffer betreffen vor allem das vereinfachte Verfahren (§ 359b) und die Gastgärten; keiner ist in diesem Modul zitiert.

§§ 76, 76b und 80a wurden nicht eigens abgefragt; § 364a ABGB wird im ABGB-Modul zum Nachbarrecht behandelt.

## Spannungen

**Wortlautfragen:**

* § 80a Abs 1 spricht von ‚Änderungen gewerblicher Betriebsanlagen‘, nicht von genehmigten. Ob er auch für eine noch nicht genehmigte Anlage gilt, sagt er nicht; das Modell gibt dort ‚offen‘.
* § 74 Abs 6 verweist auf den ‚vorletzten und letzten Satz‘ von Abs 4: das sind die Sätze 2 und 3 (Anzeige und Fortgeltung). Abs 4 hat drei Sätze, der Verweis passt.
* § 376 Z 73 knüpft die Sechsmonatsfrist an den ‚im § 382 Abs. 122 bestimmten Zeitpunkt‘ (ebenso § 366 Abs 1 Z 3b). Abs 122 betrifft § 81 Abs 2 Z 11 (BGBl. I Nr. 33/2026), das Inkrafttreten der Novelle steht in Abs 123.
  So steht es auch im BGBl. I Nr. 100/2026 (Seite unter `site/fehler/`). Das Modell rechnet beide Lesarten und gibt `offen`, wo sie verschieden ausgehen.
* § 376 Z 73 sagt nicht, an welchem Tag die Ausführungsbestätigung bzw. der Prüfbericht höchstens fünf oder drei Jahre alt sein muss; das Alter ist daher eine Eingabe (Wertung).
* § 76 Abs 3 und § 81 Abs 2 Z 6 gehören zusammen: Eine freigestellte Maschine ist nur dann unbeachtlich, wenn Verbindung oder Zahl keine Gefährdung bewirken können.

## Befunde

* **Es genügt die Eignung, nicht der Schaden (`eignung_genuegt`).**
* **Gast im Hotel ist kein Nachbar, der Hotelinhaber für seine Gäste schon (`gast_kein_nachbar`, `hotel_fuer_gaeste`).**
* **Ein bloß geringerer Verkaufswert des Hauses ist keine Gefährdung des Eigentums (`wertminderung_keine_gefaehrdung`).**
* **Seit 30. Oktober 2026 brauchen reine Ladestationsanlagen und Photovoltaik an genehmigten Anlagen keine Genehmigung, auch Bestandsgeräte nicht (`freistellung_in_beiden_fragen`).**
* **Bestandsgeräte ohne frische Bestätigung sind binnen sechs Monaten zu überprüfen, wann die Frist endet, ist wegen eines Verweisfehlers offen (`bestandsgeraet_frist_je_lesart`).**
* **Seit 20. Mai 2026 dürfen vorübergehende Veranstaltungsänderungen sechs statt vier Wochen dauern (`veranstaltung_laenger`).**

## Annahmen

* ‚Nicht bloß vorübergehend‘, ‚geeignet‘, ‚wesentlich‘ und ‚erforderlich‘ sind Wertungen.
* ‚Vorher anzeigen‘: Eine Anzeige am selben Tag wie die Änderung bleibt offen.

## Nicht modelliert

* Die Verordnungen nach § 74 Abs 7 (etwa die 2. Genehmigungsfreistellungsverordnung, BGBl. II Nr. 80/2015): Ob eine Verordnung die Anlage freistellt, ist eine Eingabe.
* Welche Betriebsanlagen eine Verordnung nach § 74 Abs 7 oder Maschinen nach § 76 Abs 1 freistellt (die Freistellung ist Eingabe).
* @nicht-modelliert 10007517/p74/abs7: Verordnungsermächtigung des Bundesministers; die Freistellung nach einer solchen Verordnung ist Eingabe von `genehmigungspflichtig`.
* @nicht-modelliert 10007517/p76/abs1: Verordnungsermächtigung; die Freistellung durch eine Verordnung ist Eingabe von `freigestellteMaschineBeachtlich`.
* Die Gewerbeordnung 1994 selbst rechnet das Modul nur für die genannten Stellen; das Verfahren (§§ 353 bis 360) gehört zu späteren Paketen.
* Die Strafen nach § 366 Abs 1 Z 3b und § 367 Z 24b und das übrige Übergangsrecht (§§ 376, 382) gehören zu einem späteren Paket.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74, 75, 76, 76b, 80a, 81 Abs 1 bis 4, 376 Z 73 GewO | `eignung_genuegt`, `gast_kein_nachbar`, `hotel_fuer_gaeste`, `wertminderung_keine_gefaehrdung`, `veranstaltung_laenger`, `freistellung_in_beiden_fragen`, `bestandsgeraet_frist_je_lesart`

namespace AustrianLawLean.GewO.Genehmigungspflicht74

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der gelesenen Fassung des § 74. -/
def fassung74 : Datum := ⟨2017, 7, 18⟩
/-- Beginn der gelesenen Fassung des § 75. -/
def fassung75 : Datum := ⟨1994, 3, 19⟩
/-- Beginn der gelesenen Fassung des § 76. -/
def fassung76 : Datum := ⟨1997, 7, 1⟩
/-- Beginn der §§ 76b und 80a (BGBl. I Nr. 100/2026). -/
def fassung2026 : Datum := ⟨2026, 10, 30⟩
/-- Beginn der Vorfassung des § 81. -/
def fassung81alt : Datum := ⟨2017, 7, 18⟩
/-- Beginn der sechs Wochen im § 81 Abs 2 Z 11 (BGBl. I Nr. 33/2026). -/
def fassung81neu : Datum := ⟨2026, 5, 20⟩

/-! ## § 74 Abs 1: was eine Betriebsanlage ist -/

/-- **§ 74 Abs 1:** Eine gewerbliche Betriebsanlage ist eine örtlich gebundene Einrichtung, die nicht bloß vorübergehend einer gewerblichen Tätigkeit dienen soll.
    * @key 10007517/p74/abs1 -/
def betriebsanlage (tag : Datum) (oertlichGebunden gewerblicheTaetigkeit : Bool) (nichtBlossVoruebergehendBestimmt : Wertung) : Option Wertung :=
  seit fassung74 tag
    (Wertung.und (Wertung.ofBool (oertlichGebunden && gewerblicheTaetigkeit)) nichtBlossVoruebergehendBestimmt)

/-! ## § 74 Abs 2: die Eignung und ihre fünf Richtungen -/

/-- Wer nach Z 1 geschützt sein kann. -/
inductive Person where
  /-- Der Gewerbetreibende selbst. -/
  | gewerbetreibender
  /-- Ein mittätiger Familienangehöriger; das ArbeitnehmerInnenschutzgesetz gilt für ihn oder nicht. -/
  | familienangehoeriger (unterliegtASchG : Bool)
  /-- Der mittätige eingetragene Partner. -/
  | eingetragenerPartner (unterliegtASchG : Bool)
  /-- Ein Nachbar (§ 75 Abs 2). -/
  | nachbar
  /-- Ein Kunde, der die Anlage der Art des Betriebes gemäß aufsucht. -/
  | kunde (artGemaess : Bool)
  /-- Ein Arbeitnehmer (für ihn gilt das Arbeitnehmerschutzrecht). -/
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- **§ 74 Abs 2 Z 1:** Ob Leben und Gesundheit dieser Person vom Schutz der Z 1 erfasst sind.
    * @key 10007517/p74/abs2/z1 -/
def vonZ1Erfasst : Person → Bool
  | .gewerbetreibender => true
  | .familienangehoeriger aschg => !aschg
  | .eingetragenerPartner aschg => !aschg
  | .nachbar => true
  | .kunde artGemaess => artGemaess
  | .arbeitnehmer => false

/-- Das Recht des Nachbarn, das gefährdet wird. -/
inductive Recht where
  | eigentum
  | sonstigesDingliches
  /-- Ein Nutzungsrecht nach § 2 Abs 1 Z 4 lit. g (gilt als dingliches Recht). -/
  | nutzungsrechtNachParagraph2
  /-- Ein bloß schuldrechtliches Recht, etwa die Miete. -/
  | schuldrechtlich
  deriving DecidableEq, Repr

/-- **§ 74 Abs 2 Z 1:** Die Gefährdung des Eigentums oder der dinglichen Rechte der Nachbarn zählt, nicht die eines bloß schuldrechtlichen Rechts
    (ein Mieter ist als Person über Leben und Gesundheit geschützt, `vonZ1Erfasst`). -/
def rechtErfasst : Recht → Bool
  | .eigentum => true
  | .sonstigesDingliches => true
  | .nutzungsrechtNachParagraph2 => true
  | .schuldrechtlich => false

/-- Die Merkmale der Eignung; jede Richtung mit ihrer eigenen Schwelle. -/
structure Eignung where
  /-- Z 1: die Anlage ist geeignet, das Leben oder die Gesundheit dieser Person zu gefährden. -/
  lebenOderGesundheit : Person × Wertung
  /-- Z 1: die Anlage ist geeignet, dieses Recht der Nachbarn zu gefährden. -/
  eigentumOderRecht : Recht × Wertung
  /-- Z 2: geeignet, die Nachbarn durch Geruch, Lärm, Rauch, Staub, Erschütterung oder sonst zu belästigen. -/
  belaestigtNachbarn : Wertung
  /-- Z 3: geeignet, Religionsausübung, Unterricht, Kranken- und Kuranstalten oder andere öffentlichen Interessen dienende Einrichtungen zu beeinträchtigen. -/
  beeintraechtigtOeffentlicheEinrichtungen : Wertung
  /-- Z 4: Straße mit öffentlichem Verkehr. -/
  strasseMitOeffentlichemVerkehr : Bool
  /-- Z 4: geeignet, Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs wesentlich zu beeinträchtigen. -/
  wesentlichFuerVerkehr : Wertung
  /-- Z 5: geeignet, nachteilig auf die Beschaffenheit der Gewässer einzuwirken. -/
  wirktNachteiligAufGewaesser : Wertung
  /-- Z 5: ist ohnedies eine wasserrechtliche Bewilligung vorgeschrieben? -/
  wasserrechtlicheBewilligungVorgeschrieben : Bool

/-- **§ 74 Abs 2:** Die Anlage ist geeignet, etwas aus Z 1 bis Z 5 zu bewirken. Bloße Eignung genügt.
    * @key 10007517/p74/abs2/z1
    * @key 10007517/p74/abs2/z2
    * @key 10007517/p74/abs2/z3
    * @key 10007517/p74/abs2/z4
    * @key 10007517/p74/abs2/z5 -/
def geeignet (e : Eignung) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool (vonZ1Erfasst e.lebenOderGesundheit.1)) e.lebenOderGesundheit.2)
  (Wertung.oder (Wertung.und (Wertung.ofBool (rechtErfasst e.eigentumOderRecht.1)) e.eigentumOderRecht.2)
  (Wertung.oder e.belaestigtNachbarn
  (Wertung.oder e.beeintraechtigtOeffentlicheEinrichtungen
  (Wertung.oder (Wertung.und (Wertung.ofBool e.strasseMitOeffentlichemVerkehr) e.wesentlichFuerVerkehr)
    (Wertung.und (Wertung.ofBool (!e.wasserrechtlicheBewilligungVorgeschrieben)) e.wirktNachteiligAufGewaesser)))))

/-! ## § 74 Abs 3: auch die Kunden zählen -/

/-- Wer die Wirkung verursachen kann. -/
inductive Urheber where
  | inhaberOderGehilfe
  /-- Personen in der Anlage, die sie der Art des Betriebes gemäß in Anspruch nehmen (etwa Gäste). -/
  | nutzerArtGemaess
  /-- Personen, die die Anlage nicht der Art des Betriebes gemäß nutzen. -/
  | nutzerNichtArtGemaess
  deriving DecidableEq, Repr

/-- **§ 74 Abs 3:** Die Genehmigungspflicht besteht auch, wenn nicht der Inhaber, sondern Kunden oder Gäste die Wirkung bewirken können. Zu Personen, die die Anlage nicht
    ihrer Art gemäß nutzen, sagt der Satz nichts.
    * @key 10007517/p74/abs3 -/
def urheberZaehlt : Urheber → Wertung
  | .inhaberOderGehilfe => .ja
  | .nutzerArtGemaess => .ja
  | .nutzerNichtArtGemaess => .offen

/-! ## § 74 Abs 4 bis 6: andere Bewilligungen -/

/-- **§ 74 Abs 4 Satz 1:** Eine Bergbauanlage, in der auch gewerblich gearbeitet wird, braucht keine Genehmigung, wenn sie bergrechtlich bewilligt ist, die gewerblichen Tätigkeiten
    in wirtschaftlichem und fachlichem Zusammenhang mit Tätigkeiten des § 2 Abs 1 GewO oder § 107 MinroG stehen und der Bergbaucharakter gewahrt bleibt.
    * @key 10007517/p74/abs4/satz1 -/
def bergbauAnlageFrei (tag : Datum) (bergrechtlichBewilligt : Bool) (zusammenhang charakterGewahrt : Wertung) : Option Wertung :=
  seit fassung74 tag
    (Wertung.und (Wertung.ofBool bergrechtlichBewilligt) (Wertung.und zusammenhang charakterGewahrt))

/-- **§ 74 Abs 4 Satz 2 und Abs 6:** Verliert eine nach anderen Vorschriften bewilligte Anlage ihren Charakter und hat sie den einer gewerblichen Betriebsanlage, ist das unverzüglich
    anzuzeigen: der bisher bewilligenden Behörde und der Gewerbebehörde.
    * @key 10007517/p74/abs4/satz2
    * @key 10007517/p74/abs6 -/
def anzeigepflichtCharakterwechsel (tag : Datum) (andererCharakterVerloren jetztGewerblicheAnlage : Wertung) : Option Wertung :=
  seit fassung74 tag (Wertung.und andererCharakterVerloren jetztGewerblicheAnlage)

/-- **§ 74 Abs 4 Satz 3 und Abs 6:** Ab dem Einlangen der Anzeige bei der Gewerbebehörde gilt die bisherige Anlagenbewilligung als Genehmigung; davor nicht. Der Tag des Einlangens zählt.
    * @key 10007517/p74/abs4/satz3 -/
def giltAlsGenehmigt (tag anzeigeEingelangt : Datum) (bisherBewilligt : Bool) : Option Bool :=
  seit fassung74 tag (bisherBewilligt && Datum.le anzeigeEingelangt tag)

/-- **§ 74 Abs 5:** Eine Stromerzeugungsanlage, die auch Wärme gewinnt und abgibt, braucht keine Genehmigung, wenn sie nach anderen Bundesvorschriften bewilligt ist und ihr Charakter gewahrt bleibt.
    * @key 10007517/p74/abs5 -/
def stromanlageFrei (tag : Datum) (dientAuchDerWaerme : Bool) (zusammenhang nachAnderemBundesrechtBewilligt charakterGewahrt : Wertung) : Option Wertung :=
  seit fassung74 tag (Wertung.und (Wertung.ofBool dientAuchDerWaerme)
    (Wertung.und zusammenhang (Wertung.und nachAnderemBundesrechtBewilligt charakterGewahrt)))

/-! ## § 75: Eigentum und Nachbarn -/

/-- **§ 75 Abs 1:** Die bloße Möglichkeit, dass der Verkehrswert sinkt, ist keine Gefährdung des Eigentums.
    * @key 10007517/p75/abs1 -/
def eigentumGefaehrdet (tag : Datum) (nurVerkehrswertKannSinken : Bool) (andereGefaehrdung : Wertung) : Option Wertung :=
  seit fassung75 tag (if nurVerkehrswertKannSinken then .nein else andereGefaehrdung)

/-- **§ 75 Abs 2 Satz 1 und 2:** Nachbar ist, wer gefährdet oder belästigt werden könnte oder dessen Eigentum oder dingliches Recht gefährdet werden könnte; wer sich nur
    vorübergehend in der Nähe aufhält und nicht dinglich berechtigt ist, ist keiner.
    * @key 10007517/p75/abs2/satz1
    * @key 10007517/p75/abs2/satz2 -/
def nachbar (tag : Datum) (koennteBetroffenSein : Wertung) (nurVoruebergehend dinglichBerechtigt : Bool) : Option Wertung :=
  seit fassung75 tag (if nurVoruebergehend && !dinglichBerechtigt then .nein else koennteBetroffenSein)

/-- Einrichtungen, deren Inhaber für die dort Verweilenden als Nachbar gilt. -/
inductive Einrichtung where
  | beherbergungsbetrieb
  | krankenanstalt
  | heim
  /-- Eine andere Einrichtung mit regelmäßig vorübergehend anwesenden Personen (‚wie etwa‘). -/
  | andere (regelmaessigVoruebergehend : Wertung)
  deriving DecidableEq, Repr

/-- **§ 75 Abs 2 Satz 3 erster Teil:** Der Inhaber einer Einrichtung, in der sich regelmäßig Personen vorübergehend aufhalten, ist Nachbar, soweit es um den Schutz dieser Personen geht.
    * @key 10007517/p75/abs2/satz3 -/
def inhaberAlsNachbar (tag : Datum) (e : Einrichtung) (personenKoennenBetroffenSein : Wertung) : Option Wertung :=
  seit fassung75 tag (Wertung.und
    (match e with
      | .andere w => w
      | _ => .ja) personenKoennenBetroffenSein)

/-- **§ 75 Abs 2 Satz 3 zweiter Teil:** Der Schulerhalter ist Nachbar hinsichtlich der Schüler, Lehrer und ständig Beschäftigten der Schule. -/
def schulerhalterAlsNachbar (tag : Datum) (schutzPersonImSinneDesSatzes : Bool) (koenntenBetroffenSein : Wertung) : Option Wertung :=
  seit fassung75 tag (Wertung.und (Wertung.ofBool schutzPersonImSinneDesSatzes) koenntenBetroffenSein)

/-- **§ 75 Abs 3:** Wer auf einem grenznahen Grundstück im Ausland wohnt, ist als Nachbar zu behandeln, wenn österreichische Nachbarn dort rechtlich oder tatsächlich gleich geschützt sind.
    * @key 10007517/p75/abs3 -/
def nachbarAusland (tag : Datum) (erfuelltAbs2Satz1 : Wertung) (wohntAufGrenznahemGrundstueck : Bool) (gleicherSchutzRechtlichOderTatsaechlich : Wertung) : Option Wertung :=
  seit fassung75 tag (if wohntAufGrenznahemGrundstueck then Wertung.und erfuelltAbs2Satz1 gleicherSchutzRechtlichOderTatsaechlich else .offen)

/-! ## § 76: freigestellte Maschinen -/

/-- **§ 76 Abs 2 Satz 1:** Ohne Verordnung zu dieser Bauart oder Maschine stellt der Minister auf Antrag mit Bescheid fest, ob sie allein keine Genehmigungspflicht begründet.
    * @key 10007517/p76/abs2/satz1 -/
def feststellungsbescheidMoeglich (tag : Datum) (verordnungRegeltEsSchon antragGestellt : Bool) : Option Bool :=
  seit fassung76 tag (!verordnungRegeltEsSchon && antragGestellt)

/-- **§ 76 Abs 2 Satz 2:** Antragsberechtigt sind der Erzeuger und andere Personen, die ein sachliches Interesse nachweisen.
    * @key 10007517/p76/abs2/satz2 -/
def antragsberechtigt (tag : Datum) (erzeuger : Bool) (sachlichesInteresseNachgewiesen : Wertung) : Option Wertung :=
  seit fassung76 tag (Wertung.oder (Wertung.ofBool erzeuger) sachlichesInteresseNachgewiesen)

/-- **§ 76 Abs 3:** Eine nach Abs 1 oder 2 freigestellte Maschine zählt im Verfahren nur, wenn durch ihre Verbindung mit anderen Teilen oder ihre Anzahl Gefährdungen bewirkt werden können.
    * @key 10007517/p76/abs3 -/
def freigestellteMaschineBeachtlich (tag : Datum) (durchVerbindung durchAnzahl : Wertung) : Option Wertung :=
  seit fassung76 tag (Wertung.oder durchVerbindung durchAnzahl)

/-! ## §§ 76b und 80a: Ladestationen, Photovoltaik, Batterien -/

/-- **§ 76b Abs 1:** Eine Anlage, die ausschließlich E-Ladestationen betreibt, braucht keine Genehmigung. Trifft das nicht zu, sagt der Absatz dazu nichts.
    * @key 10007517/p76b/abs1 -/
def ladestationAnlageFrei (tag : Datum) (ausschliesslichLadestationen : Bool) : Option Wertung :=
  seit fassung2026 tag (if ausschliesslichLadestationen then .ja else .offen)

/-- Der Gegenstand einer Änderung nach § 80a Abs 1. -/
inductive Errichtung where
  /-- Photovoltaikanlage, zur Betriebsanlage gehörig und ihrem Betrieb dienend. -/
  | photovoltaik (zurAnlageGehoerig dientDemBetrieb : Bool)
  /-- E-Ladestationen, zur Betriebsanlage gehörig. -/
  | ladestationen (zurAnlageGehoerig : Bool)
  /-- Batteriespeicher im Sinne des Anhangs 1 Z 16 lit. c oder Z 17 lit. c EABG, zur Anlage gehörig und ihrem Betrieb dienend. -/
  | batteriespeicher (zurAnlageGehoerig dientDemBetrieb erfuelltEabgAnhang : Bool)
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 80a Abs 1:** Solche Änderungen brauchen keine Genehmigung. Für eine noch nicht genehmigte Anlage lässt der Wortlaut es offen; bei anderen Änderungen sagt der Absatz nichts.
    * @key 10007517/p80a/abs1 -/
def aenderungFrei80a (tag : Datum) (anlageGenehmigt : Bool) (e : Errichtung) : Option Wertung :=
  seit fassung2026 tag
    (let erfasst := match e with
      | .photovoltaik z d => z && d
      | .ladestationen z => z
      | .batteriespeicher z d a => z && d && a
      | .sonstiges => false
     if erfasst then (if anlageGenehmigt then .ja else .offen) else .offen)

/-- Der befugte Planer und Errichter. -/
inductive Befugnis where
  | elektrotechnikUneingeschraenkt
  /-- Elektrotechnik, deren Berechtigung nur Alarmanlagen ausschließt (gilt als uneingeschränkt). -/
  | elektrotechnikOhneAlarmanlagen
  | elektrotechnikSonstEingeschraenkt
  | baumeisterUneingeschraenkt
  | andere
  deriving DecidableEq, Repr

/-- **§ 76b Abs 2 und § 80a Abs 2:** Nur ein uneingeschränkt befugter Elektrotechniker oder Baumeister darf planen und errichten.
    * @key 10007517/p76b/abs2/satz1
    * @key 10007517/p76b/abs2/satz2
    * @key 10007517/p80a/abs2/satz1
    * @key 10007517/p80a/abs2/satz2 -/
def darfPlanenUndErrichten (tag : Datum) (b : Befugnis) : Option Bool :=
  seit fassung2026 tag
    (match b with
      | .elektrotechnikUneingeschraenkt | .elektrotechnikOhneAlarmanlagen | .baumeisterUneingeschraenkt => true
      | .elektrotechnikSonstEingeschraenkt | .andere => false)

/-- **§ 76b Abs 3 und § 80a Abs 3:** Prüfabstand höchstens fünf, bei außergewöhnlicher Beanspruchung höchstens drei Jahre. -/
def pruefabstandJahre : Wertung → Option Nat
  | .ja => some 3
  | .nein => some 5
  | .offen => none

/-- **§ 76b Abs 3 und § 80a Abs 3:** Ist die nächste Prüfung am Tag `pruefung` rechtzeitig, die letzte war am Tag `letzte`? Ist die Beanspruchung nicht eingeordnet, zählt nur, was
    für beide Abstände gilt.
    * @key 10007517/p76b/abs3
    * @key 10007517/p80a/abs3 -/
def pruefungRechtzeitig (tag : Datum) (aussergewoehnlich : Wertung) (letzte pruefung : Datum) : Option Wertung :=
  seit fassung2026 tag
    (match pruefabstandJahre aussergewoehnlich with
      | some j => Wertung.ofBool (Datum.le pruefung (Datum.plusJahre letzte j))
      | none =>
        if Datum.le pruefung (Datum.plusJahre letzte 3) then .ja
        else if Datum.le pruefung (Datum.plusJahre letzte 5) then .offen else .nein)

/-- Wo die Unterlagen liegen müssen. -/
inductive Aufbewahrungsort where
  | inDerBetriebsanlage
  | amStandortDerGewerbeberechtigung
  | nichtVorOrtNoetig
  deriving DecidableEq, Repr

/-- **§ 76b Abs 4:** Prüfbericht, Dokumentation und Ausführungsbestätigung liegen in der Anlage; hat die Anlage weder Standort noch weitere Betriebsstätte, am Standort der Gewerbeberechtigung.
    Hat die Behörde sie auf Ersuchen schriftlich erhalten, muss nichts vor Ort liegen.
    * @key 10007517/p76b/abs4/satz1
    * @key 10007517/p76b/abs4/satz2 -/
def aufbewahrung76b (tag : Datum) (anlageIstStandortOderBetriebsstaette aufErsuchenUebermittelt : Bool) : Option Aufbewahrungsort :=
  seit fassung2026 tag
    (if aufErsuchenUebermittelt then .nichtVorOrtNoetig
     else if anlageIstStandortOderBetriebsstaette then .inDerBetriebsanlage else .amStandortDerGewerbeberechtigung)

/-- **§ 80a Abs 4:** Die Unterlagen sind in der Betriebsanlage aufzubewahren (einen Ausweichort nennt der Absatz nicht); hat die Behörde sie auf Ersuchen erhalten, nimmt § 82c die Pflicht weg.
    * @key 10007517/p80a/abs4 -/
def aufbewahrung80a (tag : Datum) (aufErsuchenUebermittelt : Bool) : Option Aufbewahrungsort :=
  seit fassung2026 tag (if aufErsuchenUebermittelt then .nichtVorOrtNoetig else .inDerBetriebsanlage)

/-! ## § 81: Änderungen genehmigter Anlagen -/

/-- **§ 81 Abs 1 Satz 1:** Die Änderung einer genehmigten Anlage braucht eine Genehmigung, wenn es zur Wahrung der Interessen des § 74 Abs 2 erforderlich ist. Für eine nicht genehmigte
    Anlage sagt der Satz nichts.
    * @key 10007517/p81/abs1/satz1 -/
def aenderungNachAbs1 (tag : Datum) (anlageGenehmigt : Bool) (erforderlich : Wertung) : Option Wertung :=
  seit fassung81alt tag (if anlageGenehmigt then erforderlich else .offen)

/-- **§ 81 Abs 1 Satz 2:** Wie weit die bereits genehmigte Anlage mit genehmigt werden muss: so weit es wegen der Änderung erforderlich ist.
    * @key 10007517/p81/abs1/satz2 -/
def altbestandMitgenehmigen (tag : Datum) (aenderungGenehmigungspflichtig altbestandWegenAenderungBetroffen : Wertung) : Option Wertung :=
  seit fassung81alt tag (Wertung.und aenderungGenehmigungspflichtig altbestandWegenAenderungBetroffen)

/-- Die elf Ausnahmen des § 81 Abs 2. -/
inductive Ausnahme81 where
  /-- Z 1: nach § 79c Abs 2 mit Bescheid zugelassene Änderung. -/
  | zugelassen79c (bescheidmaessigZugelassen : Bool)
  /-- Z 2: zur Einhaltung von Auflagen nach § 79 Abs 1 oder § 79b. -/
  | einhaltungNachtraeglicherAuflagen (dientDerEinhaltung : Bool)
  /-- Z 3: Anpassung an eine Verordnung nach § 82 Abs 1. -/
  | verordnungsAnpassung (dientDerAnpassung : Bool)
  /-- Z 4: Änderung, die einem Bescheid nach § 82 Abs 3 oder 4 entspricht. -/
  | entsprichtBescheid82 (entspricht : Bool)
  /-- Z 5: Ersatz durch gleichartige Maschinen, Geräte, Ausstattungen. -/
  | gleichartigerErsatz (verwendungszweckEntspricht auswirkungenNichtSoAbweichend : Wertung)
  /-- Z 6: Einsatz freigestellter Maschinen, sofern § 76 Abs 3 nicht entgegensteht. -/
  | freigestellteMaschine (unterVerordnungOderBescheid76 : Bool) (abs3Entgegen : Wertung)
  /-- Z 7: Emissionsverhalten zu den Nachbarn nicht nachteilig, Gefährdungen vermieden, Z 3 bis 5 zumutbar. -/
  | ohneNachteilFuerNachbarn (nichtNachteiligFuerNachbarn gefaehrdungenVermieden beeintraechtigungenZumutbar : Wertung)
  /-- Z 8: Sanierung einer Kesselanlage nach § 12 Luftreinhaltegesetz. -/
  | sanierungKesselanlage (istSolcheSanierung : Bool)
  /-- Z 9: Emissionsverhalten der Anlage nicht nachteilig. -/
  | ohneNachteiligesEmissionsverhalten (nichtNachteilig : Wertung)
  /-- Z 10: Fortschreibung des Abfallwirtschaftskonzeptes. -/
  | abfallkonzept (istFortschreibung : Bool)
  /-- Z 11: vorübergehende Änderung für eine überregionale Kultur- oder Sportveranstaltung. -/
  | veranstaltung (dauerTage : Nat) (keineGefaehrdung ueberregionalerAnlass : Wertung)

/-- Die Höchstdauer der Z 11 in Tagen am Stichtag: vier Wochen bis 19. Mai 2026, seither sechs Wochen. -/
def hoechstdauerVeranstaltungTage (tag : Datum) : Nat :=
  if Datum.le fassung81neu tag then 42 else 28

/-- **§ 81 Abs 2:** Liegt der Fall vor, ist eine Genehmigungspflicht nach Abs 1 jedenfalls nicht gegeben.
    * @key 10007517/p81/abs2/satz1
    * @key 10007517/p81/abs2/z1
    * @key 10007517/p81/abs2/z2
    * @key 10007517/p81/abs2/z3
    * @key 10007517/p81/abs2/z4
    * @key 10007517/p81/abs2/z5
    * @key 10007517/p81/abs2/z6
    * @key 10007517/p81/abs2/z7
    * @key 10007517/p81/abs2/z8
    * @key 10007517/p81/abs2/z9
    * @key 10007517/p81/abs2/z10
    * @key 10007517/p81/abs2/z11 -/
def ausgenommen (tag : Datum) : Ausnahme81 → Option Wertung
  | a => seit fassung81alt tag
    (match a with
      | .zugelassen79c b => Wertung.ofBool b
      | .einhaltungNachtraeglicherAuflagen b => Wertung.ofBool b
      | .verordnungsAnpassung b => Wertung.ofBool b
      | .entsprichtBescheid82 b => Wertung.ofBool b
      | .gleichartigerErsatz v w => Wertung.und v w
      | .freigestellteMaschine f e => Wertung.und (Wertung.ofBool f) (Wertung.nicht e)
      | .ohneNachteilFuerNachbarn n g z => Wertung.und n (Wertung.und g z)
      | .sanierungKesselanlage b => Wertung.ofBool b
      | .ohneNachteiligesEmissionsverhalten w => w
      | .abfallkonzept b => Wertung.ofBool b
      | .veranstaltung d g u =>
        Wertung.und (Wertung.ofBool (decide (d ≤ hoechstdauerVeranstaltungTage tag))) (Wertung.und g u))

/-- **§ 81 Abs 3:** Eine Änderung nach Abs 2 Z 7 ist vorher anzuzeigen; eine Anzeige am Tag der Änderung bleibt offen.
    * @key 10007517/p81/abs3 -/
def anzeigeZ7Rechtzeitig (tag anzeige aenderung : Datum) : Option Wertung :=
  seit fassung81alt tag
    (if Datum.lt anzeige aenderung then .ja else if anzeige == aenderung then .offen else .nein)

/-- **§ 81 Abs 4 Satz 1:** Das Abfallwirtschaftskonzept ist bei jeder genehmigungspflichtigen Änderung, spätestens aber sieben Jahre nach der letzten Fassung fortzuschreiben.
    * @key 10007517/p81/abs4/satz1 -/
def konzeptFortschreibungFaellig (tag letzteFassung : Datum) (genehmigungspflichtigeAenderung : Bool) : Option Bool :=
  seit fassung81alt tag (genehmigungspflichtigeAenderung || Datum.lt (Datum.plusJahre letzteFassung 7) tag)

/-- **§ 81 Abs 4 Satz 2:** Die Fortschreibung einer gültigen EMAS-Umwelterklärung gilt als Fortschreibung.
    * @key 10007517/p81/abs4/satz2 -/
def emasErsetzt (tag : Datum) (umwelterklaerungGueltig fortgeschrieben : Bool) : Option Bool :=
  seit fassung81alt tag (umwelterklaerungGueltig && fortgeschrieben)

/-! ## § 376 Z 73: Bestandsgeräte -/

/-- **§ 376 Z 73:** Ein Bestandsgerät (Ladestation, Photovoltaikanlage, Batteriespeicher) ist bis zum Tag vor dem Inkrafttreten der Novelle errichtet und betrieben worden. -/
def istBestandsgeraet (errichtet : Datum) (betriebenBisDahin : Bool) : Bool := Datum.lt errichtet fassung2026 && betriebenBisDahin

/-- Die Kundmachung, an die der Wortlaut (‚§ 382 Abs. 122‘) die Frist knüpft: BGBl. I Nr. 33/2026, ausgegeben am 19. Mai 2026. -/
def kundmachung382Abs122 : Datum := ⟨2026, 5, 19⟩
/-- Die Kundmachung, von der § 382 Abs 123 handelt: BGBl. I Nr. 100/2026, ausgegeben am 29. Oktober 2026. -/
def kundmachung382Abs123 : Datum := ⟨2026, 10, 29⟩

/-- Sechs Monate nach dem Ablauf des Tages der Kundmachung. -/
def fristEnde376 (kundmachung : Datum) : Datum := Datum.plusMonate kundmachung 6

/-- **§ 376 Z 73:** Ist die Überprüfung am Tag `durchgefuehrt` rechtzeitig? Der Verweis auf ‚§ 382 Abs. 122‘ steht so im Bundesgesetzblatt, meint aber der Sache nach wohl Abs 123. Gehen die
    Lesarten auseinander, ist das Ergebnis `offen`. -/
def ueberpruefungRechtzeitig376 (tag durchgefuehrt : Datum) : Option Wertung :=
  seit fassung2026 tag
    (match rechtzeitigMitOderOhneVerschiebung (fristEnde376 kundmachung382Abs122) durchgefuehrt,
        rechtzeitigMitOderOhneVerschiebung (fristEnde376 kundmachung382Abs123) durchgefuehrt with
     | .ja, .ja => .ja
     | .nein, .nein => .nein
     | _, _ => .offen)

/-- **§ 376 Z 73:** Muss ein Bestandsgerät überprüft werden? Nicht, wenn eine höchstens fünf Jahre alte Ausführungsbestätigung eines befugten Gewerbetreibenden (lit. a) oder ein höchstens fünf
    (bei außergewöhnlicher Beanspruchung drei) Jahre alter Prüfbericht samt Dokumentation (lit. b) erstellt ist und bereitgehalten wird (oder der Behörde übermittelt wurde). -/
def ueberpruefungNoetig376 (tag : Datum) (bestandsgeraet : Bool) (bestaetigungHoechstensFuenfJahreAlt pruefberichtNichtZuAlt : Wertung) (bereitgehaltenOderUebermittelt : Bool) : Option Wertung :=
  seit fassung2026 tag
    (Wertung.und (Wertung.ofBool bestandsgeraet)
      (Wertung.nicht (Wertung.und (Wertung.oder bestaetigungHoechstensFuenfJahreAlt pruefberichtNichtZuAlt) (Wertung.ofBool bereitgehaltenOderUebermittelt))))

/-! ## Die Gesamtfragen: braucht die Anlage, braucht die Änderung eine Genehmigung? -/

/-- Freistellungen, die eine Genehmigung ersetzen. -/
structure Freistellungen where
  /-- § 76a: Es geht nur um einen Gastgarten, der ohne Genehmigung betrieben werden darf (`Gastgarten76a.betrieb`). -/
  nurFreierGastgarten : Bool
  /-- § 76b Abs 1: Die Anlage betreibt ausschließlich E-Ladestationen. -/
  ausschliesslichLadestationen : Bool
  /-- § 80a Abs 1: Gegenstand der Änderung, sonst `sonstiges`. -/
  errichtung : Errichtung
  /-- § 376 Z 73: Es geht um ein Bestandsgerät (`istBestandsgeraet`). -/
  bestandsgeraet : Bool

/-- Keine Freistellung liegt vor. -/
def keineFreistellung : Freistellungen := ⟨false, false, .sonstiges, false⟩

/-- Ist die Genehmigung am Tag ersetzt? §§ 76b, 80a und 376 Z 73 gelten erst seit dem 30. Oktober 2026; davor entscheiden die allgemeinen Regeln. -/
def freigestellt (tag : Datum) (anlageGenehmigt : Bool) (f : Freistellungen) : Bool :=
  f.nurFreierGastgarten || (Datum.le fassung2026 tag &&
    (f.ausschliesslichLadestationen || f.bestandsgeraet || aenderungFrei80a tag anlageGenehmigt f.errichtung == some .ja))

/-- **§ 74 Abs 2 und 3:** Genehmigungspflicht einer Betriebsanlage: Eignung durch einen zählenden Urheber, keine Freistellung durch eine Verordnung nach Abs 7 und keine nach §§ 76a, 76b oder 376 Z 73.
    Vor Abs 4 bis 6 zu lesen.
    * @key 10007517/p74/abs2/satz1 -/
def genehmigungspflichtig (tag : Datum) (anlage : Wertung) (e : Eignung) (urheber : Urheber) (freigestelltDurchVerordnung : Wertung) (f : Freistellungen) : Option Wertung :=
  seit fassung74 tag
    (if freigestellt tag false f then .nein
     else Wertung.und (Wertung.nicht freigestelltDurchVerordnung)
      (Wertung.und anlage (Wertung.und (geeignet e) (urheberZaehlt urheber))))

/-- **§ 81 Abs 1 und 2:** Braucht die Änderung eine Genehmigung? Die Freistellung und die Ausnahme gehen vor. -/
def aenderungGenehmigungspflichtig (tag : Datum) (anlageGenehmigt : Bool) (erforderlich : Wertung) (ausnahme : Ausnahme81) (f : Freistellungen) : Option Wertung :=
  match aenderungNachAbs1 tag anlageGenehmigt erforderlich, ausgenommen tag ausnahme with
  | some r, some a => some (if freigestellt tag anlageGenehmigt f then .nein else Wertung.und (Wertung.nicht a) r)
  | _, _ => none

/-! ## Sätze -/

/-- Muster: nur Lärm gegenüber Nachbarn. -/
def musterEignung : Eignung :=
  { lebenOderGesundheit := (.nachbar, .nein), eigentumOderRecht := (.eigentum, .nein), belaestigtNachbarn := .ja,
    beeintraechtigtOeffentlicheEinrichtungen := .nein, strasseMitOeffentlichemVerkehr := false, wesentlichFuerVerkehr := .nein,
    wirktNachteiligAufGewaesser := .nein, wasserrechtlicheBewilligungVorgeschrieben := false }

/-- Eignung zur Belästigung genügt, auch wenn niemand geschädigt ist. -/
theorem eignung_genuegt : geeignet musterEignung = .ja := by decide

/-- Gäste, die nur vorübergehend da sind und kein dingliches Recht haben, sind keine Nachbarn; der Eigentümer des Nachbarhauses ist es auch ohne dort zu wohnen. -/
theorem gast_kein_nachbar :
    nachbar ⟨2026, 1, 1⟩ .ja true false = some .nein ∧ nachbar ⟨2026, 1, 1⟩ .ja true true = some .ja := by decide

/-- Der Hotelinhaber ist für die Gäste Nachbar. -/
theorem hotel_fuer_gaeste : inhaberAlsNachbar ⟨2026, 1, 1⟩ .beherbergungsbetrieb .ja = some .ja := by decide

/-- Sinkt nur der Verkehrswert, liegt keine Gefährdung des Eigentums vor, was immer sonst offen ist. -/
theorem wertminderung_keine_gefaehrdung (tag : Datum) (w : Wertung) (h : Datum.le fassung75 tag = true) :
    eigentumGefaehrdet tag true w = some .nein := by
  simp [eigentumGefaehrdet, seit, h]

/-- Fünf Wochen Veranstaltungsänderung: am 19. Mai 2026 zu lang, am 20. Mai 2026 ausgenommen. -/
theorem veranstaltung_laenger :
    ausgenommen ⟨2026, 5, 19⟩ (.veranstaltung 35 .ja .ja) = some .nein ∧
    ausgenommen ⟨2026, 5, 20⟩ (.veranstaltung 35 .ja .ja) = some .ja := by decide

/-- Derselbe Fall bekommt überall dieselbe Antwort: Photovoltaik an genehmigter Anlage und reine Ladestationsanlage sind seit 30. Oktober 2026 frei, davor nicht. -/
theorem freistellung_in_beiden_fragen :
    let pv : Freistellungen := { keineFreistellung with errichtung := .photovoltaik true true }
    let lade : Freistellungen := { keineFreistellung with ausschliesslichLadestationen := true }
    aenderungGenehmigungspflichtig ⟨2026, 10, 30⟩ true .ja (.abfallkonzept false) pv = some .nein ∧
    aenderungGenehmigungspflichtig ⟨2026, 10, 29⟩ true .ja (.abfallkonzept false) pv = some .ja ∧
    aenderungGenehmigungspflichtig ⟨2026, 10, 30⟩ false .ja (.abfallkonzept false) pv = some .offen ∧
    aenderungGenehmigungspflichtig ⟨2026, 10, 30⟩ true .ja (.abfallkonzept false) lade = some .nein ∧
    genehmigungspflichtig ⟨2026, 10, 30⟩ .ja musterEignung .inhaberOderGehilfe .nein lade = some .nein ∧
    genehmigungspflichtig ⟨2026, 10, 29⟩ .ja musterEignung .inhaberOderGehilfe .nein lade = some .ja ∧
    genehmigungspflichtig ⟨2026, 10, 29⟩ .ja musterEignung .inhaberOderGehilfe .nein { keineFreistellung with nurFreierGastgarten := true } = some .nein ∧
    genehmigungspflichtig ⟨2026, 12, 25⟩ .ja musterEignung .inhaberOderGehilfe .nein { keineFreistellung with bestandsgeraet := true } = some .nein ∧
    genehmigungspflichtig ⟨2026, 12, 25⟩ .ja musterEignung .inhaberOderGehilfe .nein { keineFreistellung with errichtung := .photovoltaik true true } = some .ja := by decide

/-- Bestandsgeräte ohne frische Bestätigung sind zu überprüfen; die Sechsmonatsfrist läuft je nach Lesart bis 19. November 2026 oder bis 29. April 2027. -/
theorem bestandsgeraet_frist_je_lesart :
    fristEnde376 kundmachung382Abs122 = ⟨2026, 11, 19⟩ ∧ fristEnde376 kundmachung382Abs123 = ⟨2027, 4, 29⟩ ∧
    ueberpruefungNoetig376 ⟨2026, 12, 25⟩ true .nein .nein true = some .ja ∧
    ueberpruefungRechtzeitig376 ⟨2026, 12, 25⟩ ⟨2026, 11, 19⟩ = some .ja ∧
    ueberpruefungRechtzeitig376 ⟨2026, 12, 25⟩ ⟨2026, 11, 20⟩ = some .offen ∧
    ueberpruefungRechtzeitig376 ⟨2027, 5, 3⟩ ⟨2027, 4, 29⟩ = some .offen ∧
    ueberpruefungRechtzeitig376 ⟨2027, 5, 3⟩ ⟨2027, 4, 30⟩ = some .nein := by decide

/-- Personenkreis der Z 1: Arbeitnehmer und dem Arbeitnehmerschutz unterliegende Angehörige zählen nicht. -/
theorem z1_personenkreis :
    vonZ1Erfasst .arbeitnehmer = false ∧ vonZ1Erfasst (.familienangehoeriger true) = false ∧
    vonZ1Erfasst (.familienangehoeriger false) = true ∧ vonZ1Erfasst (.kunde false) = false := by decide

/-! ## Grenzfälle: jede Bedingung einzeln, beide Seiten der Schwellen -/

def musterEignungLeer : Eignung :=
  { lebenOderGesundheit := (.arbeitnehmer, .nein), eigentumOderRecht := (.schuldrechtlich, .nein), belaestigtNachbarn := .nein,
    beeintraechtigtOeffentlicheEinrichtungen := .nein, strasseMitOeffentlichemVerkehr := false, wesentlichFuerVerkehr := .nein,
    wirktNachteiligAufGewaesser := .nein, wasserrechtlicheBewilligungVorgeschrieben := false }

set_option maxRecDepth 4000 in
theorem grenze_betriebsanlage :
    let t : Datum := ⟨2017, 7, 18⟩
    betriebsanlage t true true .ja = some .ja ∧
    betriebsanlage t false true .ja = some .nein ∧
    betriebsanlage t true false .ja = some .nein ∧
    betriebsanlage t true true .nein = some .nein ∧
    betriebsanlage t true true .offen = some .offen ∧
    betriebsanlage ⟨2017, 7, 17⟩ true true .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_eignung :
    let e := musterEignungLeer
    geeignet e = .nein ∧
    geeignet { e with lebenOderGesundheit := (.nachbar, .ja) } = .ja ∧
    geeignet { e with lebenOderGesundheit := (.gewerbetreibender, .ja) } = .ja ∧
    geeignet { e with lebenOderGesundheit := (.familienangehoeriger false, .ja) } = .ja ∧
    geeignet { e with lebenOderGesundheit := (.familienangehoeriger true, .ja) } = .nein ∧
    geeignet { e with lebenOderGesundheit := (.eingetragenerPartner false, .ja) } = .ja ∧
    geeignet { e with lebenOderGesundheit := (.eingetragenerPartner true, .ja) } = .nein ∧
    geeignet { e with lebenOderGesundheit := (.kunde true, .ja) } = .ja ∧
    geeignet { e with lebenOderGesundheit := (.kunde false, .ja) } = .nein ∧
    geeignet { e with lebenOderGesundheit := (.nachbar, .nein) } = .nein ∧
    geeignet { e with eigentumOderRecht := (.eigentum, .ja) } = .ja ∧
    geeignet { e with eigentumOderRecht := (.sonstigesDingliches, .ja) } = .ja ∧
    geeignet { e with eigentumOderRecht := (.nutzungsrechtNachParagraph2, .ja) } = .ja ∧
    geeignet { e with eigentumOderRecht := (.eigentum, .nein) } = .nein ∧
    geeignet { e with belaestigtNachbarn := .ja } = .ja ∧
    geeignet { e with beeintraechtigtOeffentlicheEinrichtungen := .ja } = .ja ∧
    geeignet { e with strasseMitOeffentlichemVerkehr := true, wesentlichFuerVerkehr := .ja } = .ja ∧
    geeignet { e with strasseMitOeffentlichemVerkehr := true } = .nein ∧
    geeignet { e with wesentlichFuerVerkehr := .ja } = .nein ∧
    geeignet { e with wirktNachteiligAufGewaesser := .ja } = .ja ∧
    geeignet { e with wirktNachteiligAufGewaesser := .ja, wasserrechtlicheBewilligungVorgeschrieben := true } = .nein := by decide

set_option maxRecDepth 4000 in
theorem grenze_genehmigungspflicht :
    let t : Datum := ⟨2017, 7, 18⟩
    let e : Eignung := { musterEignungLeer with belaestigtNachbarn := .ja }
    genehmigungspflichtig t .ja e .inhaberOderGehilfe .nein keineFreistellung = some .ja ∧
    genehmigungspflichtig t .ja e .nutzerArtGemaess .nein keineFreistellung = some .ja ∧
    genehmigungspflichtig t .ja e .nutzerNichtArtGemaess .nein keineFreistellung = some .offen ∧
    genehmigungspflichtig t .ja e .inhaberOderGehilfe .ja keineFreistellung = some .nein ∧
    genehmigungspflichtig t .nein e .inhaberOderGehilfe .nein keineFreistellung = some .nein ∧
    genehmigungspflichtig t .ja musterEignungLeer .inhaberOderGehilfe .nein keineFreistellung = some .nein ∧
    genehmigungspflichtig ⟨2017, 7, 17⟩ .ja e .inhaberOderGehilfe .nein keineFreistellung = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_bergbau_und_strom :
    let t : Datum := ⟨2017, 7, 18⟩
    let v : Datum := ⟨2017, 7, 17⟩
    bergbauAnlageFrei t true .ja .ja = some .ja ∧
    bergbauAnlageFrei t false .ja .ja = some .nein ∧
    bergbauAnlageFrei t true .nein .ja = some .nein ∧
    bergbauAnlageFrei t true .ja .nein = some .nein ∧
    bergbauAnlageFrei v true .ja .ja = none ∧
    anzeigepflichtCharakterwechsel t .ja .ja = some .ja ∧
    anzeigepflichtCharakterwechsel t .nein .ja = some .nein ∧
    anzeigepflichtCharakterwechsel t .ja .nein = some .nein ∧
    anzeigepflichtCharakterwechsel v .ja .ja = none ∧
    giltAlsGenehmigt t t true = some true ∧
    giltAlsGenehmigt t ⟨2017, 7, 19⟩ true = some false ∧
    giltAlsGenehmigt t t false = some false ∧
    giltAlsGenehmigt v t true = none ∧
    stromanlageFrei t true .ja .ja .ja = some .ja ∧
    stromanlageFrei t false .ja .ja .ja = some .nein ∧
    stromanlageFrei t true .nein .ja .ja = some .nein ∧
    stromanlageFrei t true .ja .nein .ja = some .nein ∧
    stromanlageFrei t true .ja .ja .nein = some .nein ∧
    stromanlageFrei v true .ja .ja .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_nachbar :
    let t : Datum := ⟨1994, 3, 19⟩
    let v : Datum := ⟨1994, 3, 18⟩
    eigentumGefaehrdet t true .ja = some .nein ∧
    eigentumGefaehrdet t false .ja = some .ja ∧
    eigentumGefaehrdet v false .ja = none ∧
    nachbar t .ja false false = some .ja ∧
    nachbar t .ja true false = some .nein ∧
    nachbar t .ja true true = some .ja ∧
    nachbar v .ja false false = none ∧
    inhaberAlsNachbar t .beherbergungsbetrieb .ja = some .ja ∧
    inhaberAlsNachbar t .krankenanstalt .nein = some .nein ∧
    inhaberAlsNachbar t .heim .ja = some .ja ∧
    inhaberAlsNachbar t (.andere .nein) .ja = some .nein ∧
    inhaberAlsNachbar v .heim .ja = none ∧
    schulerhalterAlsNachbar t true .ja = some .ja ∧
    schulerhalterAlsNachbar t false .ja = some .nein ∧
    schulerhalterAlsNachbar t true .nein = some .nein ∧
    schulerhalterAlsNachbar v true .ja = none ∧
    nachbarAusland t .ja true .ja = some .ja ∧
    nachbarAusland t .nein true .ja = some .nein ∧
    nachbarAusland t .ja true .nein = some .nein ∧
    nachbarAusland t .ja false .ja = some .offen ∧
    nachbarAusland v .ja true .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_feststellung :
    let t : Datum := ⟨1997, 7, 1⟩
    let v : Datum := ⟨1997, 6, 30⟩
    feststellungsbescheidMoeglich t false true = some true ∧
    feststellungsbescheidMoeglich t true true = some false ∧
    feststellungsbescheidMoeglich t false false = some false ∧
    feststellungsbescheidMoeglich v false true = none ∧
    antragsberechtigt t true .nein = some .ja ∧
    antragsberechtigt t false .ja = some .ja ∧
    antragsberechtigt t false .nein = some .nein ∧
    antragsberechtigt v true .ja = none ∧
    freigestellteMaschineBeachtlich t .ja .nein = some .ja ∧
    freigestellteMaschineBeachtlich t .nein .ja = some .ja ∧
    freigestellteMaschineBeachtlich t .nein .nein = some .nein ∧
    freigestellteMaschineBeachtlich v .ja .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_76b_80a_2026 :
    let t : Datum := ⟨2026, 10, 30⟩
    let v : Datum := ⟨2026, 10, 29⟩
    ladestationAnlageFrei t true = some .ja ∧
    ladestationAnlageFrei t false = some .offen ∧
    ladestationAnlageFrei v true = none ∧
    aenderungFrei80a t true (.photovoltaik true true) = some .ja ∧
    aenderungFrei80a t true (.photovoltaik false true) = some .offen ∧
    aenderungFrei80a t true (.photovoltaik true false) = some .offen ∧
    aenderungFrei80a t true (.ladestationen true) = some .ja ∧
    aenderungFrei80a t true (.ladestationen false) = some .offen ∧
    aenderungFrei80a t true (.batteriespeicher true true true) = some .ja ∧
    aenderungFrei80a t true (.batteriespeicher false true true) = some .offen ∧
    aenderungFrei80a t true (.batteriespeicher true false true) = some .offen ∧
    aenderungFrei80a t true (.batteriespeicher true true false) = some .offen ∧
    aenderungFrei80a t true .sonstiges = some .offen ∧
    aenderungFrei80a t false (.ladestationen true) = some .offen ∧
    aenderungFrei80a v true (.ladestationen true) = none ∧
    darfPlanenUndErrichten t .elektrotechnikUneingeschraenkt = some true ∧
    darfPlanenUndErrichten t .elektrotechnikOhneAlarmanlagen = some true ∧
    darfPlanenUndErrichten t .baumeisterUneingeschraenkt = some true ∧
    darfPlanenUndErrichten t .elektrotechnikSonstEingeschraenkt = some false ∧
    darfPlanenUndErrichten t .andere = some false ∧
    darfPlanenUndErrichten v .andere = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_pruefung_aufbewahrung :
    let t : Datum := ⟨2026, 10, 30⟩
    let v : Datum := ⟨2026, 10, 29⟩
    let l : Datum := ⟨2026, 11, 2⟩
    pruefabstandJahre .ja = some 3 ∧ pruefabstandJahre .nein = some 5 ∧ pruefabstandJahre .offen = none ∧
    pruefungRechtzeitig t .ja l ⟨2029, 11, 2⟩ = some .ja ∧
    pruefungRechtzeitig t .ja l ⟨2029, 11, 3⟩ = some .nein ∧
    pruefungRechtzeitig t .nein l ⟨2031, 11, 2⟩ = some .ja ∧
    pruefungRechtzeitig t .nein l ⟨2031, 11, 3⟩ = some .nein ∧
    pruefungRechtzeitig t .offen l ⟨2029, 11, 2⟩ = some .ja ∧
    pruefungRechtzeitig t .offen l ⟨2029, 11, 3⟩ = some .offen ∧
    pruefungRechtzeitig t .offen l ⟨2031, 11, 2⟩ = some .offen ∧
    pruefungRechtzeitig t .offen l ⟨2031, 11, 3⟩ = some .nein ∧
    pruefungRechtzeitig v .ja l l = none ∧
    aufbewahrung76b t true false = some .inDerBetriebsanlage ∧
    aufbewahrung76b t false false = some .amStandortDerGewerbeberechtigung ∧
    aufbewahrung76b t true true = some .nichtVorOrtNoetig ∧
    aufbewahrung76b v true true = none ∧
    aufbewahrung80a t false = some .inDerBetriebsanlage ∧
    aufbewahrung80a t true = some .nichtVorOrtNoetig ∧
    aufbewahrung80a v true = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_aenderung :
    let t : Datum := ⟨2017, 7, 18⟩
    let v : Datum := ⟨2017, 7, 17⟩
    aenderungNachAbs1 t true .ja = some .ja ∧
    aenderungNachAbs1 t true .nein = some .nein ∧
    aenderungNachAbs1 t false .ja = some .offen ∧
    aenderungNachAbs1 v true .ja = none ∧
    altbestandMitgenehmigen t .ja .ja = some .ja ∧
    altbestandMitgenehmigen t .nein .ja = some .nein ∧
    altbestandMitgenehmigen t .ja .nein = some .nein ∧
    altbestandMitgenehmigen v .ja .ja = none ∧
    anzeigeZ7Rechtzeitig t ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    anzeigeZ7Rechtzeitig t ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    anzeigeZ7Rechtzeitig t ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    anzeigeZ7Rechtzeitig v ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = none ∧
    konzeptFortschreibungFaellig ⟨2026, 3, 2⟩ ⟨2019, 3, 2⟩ false = some false ∧
    konzeptFortschreibungFaellig ⟨2026, 3, 3⟩ ⟨2019, 3, 2⟩ false = some true ∧
    konzeptFortschreibungFaellig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true = some true ∧
    konzeptFortschreibungFaellig v ⟨2000, 1, 1⟩ true = none ∧
    emasErsetzt t true true = some true ∧
    emasErsetzt t false true = some false ∧
    emasErsetzt t true false = some false ∧
    emasErsetzt v true true = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_ausnahmen81 :
    let t : Datum := ⟨2026, 5, 20⟩
    ausgenommen t (.zugelassen79c true) = some .ja ∧
    ausgenommen t (.zugelassen79c false) = some .nein ∧
    ausgenommen t (.einhaltungNachtraeglicherAuflagen true) = some .ja ∧
    ausgenommen t (.einhaltungNachtraeglicherAuflagen false) = some .nein ∧
    ausgenommen t (.verordnungsAnpassung true) = some .ja ∧
    ausgenommen t (.verordnungsAnpassung false) = some .nein ∧
    ausgenommen t (.entsprichtBescheid82 true) = some .ja ∧
    ausgenommen t (.entsprichtBescheid82 false) = some .nein ∧
    ausgenommen t (.gleichartigerErsatz .ja .ja) = some .ja ∧
    ausgenommen t (.gleichartigerErsatz .nein .ja) = some .nein ∧
    ausgenommen t (.freigestellteMaschine true .nein) = some .ja ∧
    ausgenommen t (.freigestellteMaschine false .nein) = some .nein ∧
    ausgenommen t (.freigestellteMaschine true .ja) = some .nein ∧
    ausgenommen t (.ohneNachteilFuerNachbarn .ja .ja .ja) = some .ja ∧
    ausgenommen t (.ohneNachteilFuerNachbarn .nein .ja .ja) = some .nein ∧
    ausgenommen t (.ohneNachteilFuerNachbarn .ja .nein .ja) = some .nein ∧
    ausgenommen t (.ohneNachteilFuerNachbarn .ja .ja .nein) = some .nein ∧
    ausgenommen t (.sanierungKesselanlage true) = some .ja ∧
    ausgenommen t (.sanierungKesselanlage false) = some .nein ∧
    ausgenommen t (.ohneNachteiligesEmissionsverhalten .ja) = some .ja ∧
    ausgenommen t (.ohneNachteiligesEmissionsverhalten .nein) = some .nein ∧
    ausgenommen t (.abfallkonzept true) = some .ja ∧
    ausgenommen t (.abfallkonzept false) = some .nein ∧
    ausgenommen t (.veranstaltung 42 .ja .ja) = some .ja ∧
    ausgenommen t (.veranstaltung 43 .ja .ja) = some .nein ∧
    ausgenommen t (.veranstaltung 1 .nein .ja) = some .nein ∧
    ausgenommen t (.veranstaltung 1 .ja .nein) = some .nein ∧
    ausgenommen ⟨2026, 5, 19⟩ (.veranstaltung 28 .ja .ja) = some .ja ∧
    ausgenommen ⟨2026, 5, 19⟩ (.veranstaltung 29 .ja .ja) = some .nein ∧
    ausgenommen ⟨2017, 7, 17⟩ (.zugelassen79c true) = none ∧
    aenderungGenehmigungspflichtig t true .ja (.abfallkonzept false) keineFreistellung = some .ja ∧
    aenderungGenehmigungspflichtig t true .ja (.abfallkonzept true) keineFreistellung = some .nein ∧
    aenderungGenehmigungspflichtig t true .nein (.abfallkonzept false) keineFreistellung = some .nein ∧
    aenderungGenehmigungspflichtig t false .ja (.abfallkonzept false) keineFreistellung = some .offen ∧
    aenderungGenehmigungspflichtig ⟨2017, 7, 17⟩ true .ja (.abfallkonzept true) keineFreistellung = none := by decide

theorem grenze_376 :
    let t : Datum := ⟨2026, 10, 30⟩
    let v : Datum := ⟨2026, 10, 29⟩
    istBestandsgeraet v true = true ∧ istBestandsgeraet t true = false ∧ istBestandsgeraet v false = false ∧
    ueberpruefungNoetig376 t true .ja .nein true = some .nein ∧
    ueberpruefungNoetig376 t true .nein .ja true = some .nein ∧
    ueberpruefungNoetig376 t true .ja .ja false = some .ja ∧
    ueberpruefungNoetig376 t false .nein .nein false = some .nein ∧
    ueberpruefungNoetig376 t true .offen .nein true = some .offen ∧
    ueberpruefungNoetig376 v true .nein .nein false = none ∧
    ueberpruefungRechtzeitig376 v v = none ∧
    freigestellt t true { keineFreistellung with bestandsgeraet := true } = true ∧
    freigestellt v true { keineFreistellung with bestandsgeraet := true } = false ∧
    freigestellt t true keineFreistellung = false := by decide

theorem grenze_schuldrecht :
    geeignet { musterEignungLeer with eigentumOderRecht := (.schuldrechtlich, .ja) } = .nein := by decide

end AustrianLawLean.GewO.Genehmigungspflicht74
