import AustrianLawLean.GmbHG.Nachschuesse72
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.GmbHG.Geschaeftsanteile75
import AustrianLawLean.GmbHG.Beschlussanfechtung41
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Verschmelzung (§§ 96 bis 101 GmbHG)

Das Modul erfasst die Verschmelzung von Gesellschaften mit beschränkter Haftung: Begriff und Arten (Aufnahme, Neugründung) unter Ausschluss der Abwicklung (§ 96 Abs 1) und den Verweis auf die §§ 220 bis 233 AktG (Abs 2, mit Schlussbilanzfrist, Zustimmung, Form, Wirkungen der Eintragung und Gläubigerschutz); Übersendung der Unterlagen, die Wartezeit von 14 Tagen, den Entfall von Einreichung und Veröffentlichung und das Auskunftsrecht (§ 97); Mehrheit, weitere Erfordernisse und Beurkundung des Beschlusses (§ 98); die Zustimmungserfordernisse und die Zustimmung außerhalb der Generalversammlung (§ 99); den Verzicht auf Bericht und Prüfung, die Prüfung auf Verlangen und den Widerspruch (§ 100); die Kapitalerhöhung zur Durchführung (§ 101). Der Verweis rechnet über `verweisung96` und `Nachschuesse72.anwenden73`, die Mehrheit über `Generalversammlung34.angenommen39`, die Ersetzung der Zustimmung über `Geschaeftsanteile75.gestattung77`, die Anfechtung über `Beschlussanfechtung41.klageberechtigt41`, das Vorrecht über `Kapitalerhoehung52.vorrecht52`, die Fristen über `Kapitalherabsetzung54.rahmenOffen54`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 96 (`NOR12038612`), § 97 (`NOR12038613`), § 98 (`NOR12038614`), § 99 (`NOR12038615`), § 100 (`NOR40130182`), § 101 (`NOR12038617`).

Zitate:
* **§ 96 GmbHG:**
  * § 96 Abs 1 Satz 1: „Gesellschaften mit beschränkter Haftung können unter Ausschluß der Abwicklung verschmolzen werden.“
  * § 96 Abs 1 Satz 2: „Die Verschmelzung kann erfolgen“
  * § 96 Abs 1 Z 1: „durch Übertragung des Vermögens einer Gesellschaft oder mehrerer Gesellschaften (übertragende Gesellschaften) im Wege der Gesamtrechtsnachfolge auf eine andere bestehende Gesellschaft (übernehmende Gesellschaft) gegen Gewährung von Geschäftsanteilen dieser Gesellschaft (Verschmelzung durch Aufnahme) oder“
  * § 96 Abs 1 Z 2: „durch Übertragung der Vermögen zweier oder mehrerer Gesellschaften (übertragende Gesellschaften) jeweils im Wege der Gesamtrechtsnachfolge auf eine von ihnen dadurch gegründete neue Gesellschaft gegen Gewährung von Geschäftsanteilen dieser Gesellschaft (Verschmelzung durch Neugründung).“
  * § 96 Abs 2: „Soweit im folgenden nichts Abweichendes bestimmt wird, sind die §§ 220 bis 233 AktG sinngemäß anzuwenden.“
* **§ 97 GmbHG:**
  * § 97 Abs 1 Satz 1: „Unbeschadet von § 100 sind die gemäß § 221a Abs. 2 AktG erforderlichen Unterlagen den Gesellschaftern zu übersenden.“
  * § 97 Abs 1 Satz 2: „Zwischen dem Tag der Aufgabe der Sendung zur Post und der Beschlußfassung muß mindestens ein Zeitraum von 14 Tagen liegen.“
  * § 97 Abs 1 Satz 3: „Die Einreichung der Unterlagen bei dem Gericht und die Veröffentlichung eines Hinweises darauf sowie die Auflegung zur Einsicht sind nicht erforderlich.“
  * § 97 Abs 2 Satz 1: „Die Geschäftsführer haben jedem Gesellschafter auf Verlangen ab dem Zeitpunkt der Einberufung jederzeit Auskunft auch über alle für die Verschmelzung wesentlichen Angelegenheiten der anderen Gesellschaft zu geben.“
  * § 97 Abs 2 Satz 2: „In der Einberufung ist auf dieses Recht ausdrücklich hinzuweisen.“
* **§ 98 GmbHG:**
  * § 98 Satz 1: „Der Beschluß der Gesellschafter über die Verschmelzung bedarf einer Mehrheit von drei Vierteln der abgegebenen Stimmen.“
  * § 98 Satz 2: „Er kann im Gesellschaftsvertrag an weitere Erfordernisse geknüpft sein.“
  * § 98 Satz 3: „Der Beschluß bedarf der notariellen Beurkundung.“
* **§ 99 GmbHG:**
  * § 99 Abs 1: „Werden bei der übertragenden Gesellschaft durch die Verschmelzung die einzelnen Gesellschaftern durch den Gesellschaftsvertrag eingeräumten Rechte, insbesondere Rechte in der Geschäftsführung der Gesellschaft oder bei der Bestellung der Geschäftsführer oder des Aufsichtsrats beeinträchtigt, so bedarf der Verschmelzungsbeschluß der übertragenden Gesellschaft der Zustimmung dieses Gesellschafters, es sei denn, daß die übernehmende oder neu gegründete Gesellschaft gleichwertige Rechte gewährt.“
  * § 99 Abs 2: „Sieht der Gesellschaftsvertrag einer beteiligten Gesellschaft ein Zustimmungsrecht bei der Übertragung von Geschäftsanteilen vor, so bedarf der Verschmelzungsbeschluß der Zustimmung dieses Gesellschafters; § 77 erster und zweiter Satz ist sinngemäß anwendbar.“
  * § 99 Abs 3: „Sieht der Gesellschaftsvertrag einer beteiligten Gesellschaft für einzelne Beschlußgegenstände, die nach dem Gesetz nur einer Mehrheit von drei Viertel der abgegebenen Stimmen oder einer geringeren Mehrheit bedürfen, eine darüber hinausgehende Beschlußmehrheit vor, so bedarf auch der Verschmelzungsbeschluß dieser Gesellschaft derselben Mehrheit, es sei denn, daß im Gesellschaftsvertrag der übernehmenden oder der neu gegründeten Gesellschaft durch entsprechende Anhebung der Mehrheitserfordernisse für dieselben Beschlußgegenstände die Rechte der Minderheit gewahrt werden.“
  * § 99 Abs 4: „Sind die Geschäftsanteile der übertragenden Gesellschaft frei übertragbar und macht der Gesellschaftsvertrag der übernehmenden oder neu gegründeten Gesellschaft die Übertragung von bestimmten Voraussetzungen, insbesondere von der Zustimmung der Gesellschaft, abhängig, so bedarf der Verschmelzungsbeschluß der Zustimmung aller Gesellschafter der übertragenden Gesellschaft.“
  * § 99 Abs 5: „Sind bei einer beteiligten Gesellschaft die Einzahlungen auf die bar zu leistenden Stammeinlagen noch nicht vollständig geleistet, so bedarf der Verschmelzungsbeschluß der Zustimmung aller Gesellschafter der übrigen Gesellschaften.“
  * § 99 Abs 6 Satz 1: „Ist nach den vorhergehenden Vorschriften die Zustimmung eines Gesellschafters erforderlich, so kann diese auch außerhalb der Generalversammlung erteilt werden.“
  * § 99 Abs 6 Satz 2: „In diesem Fall muß sie gerichtlich oder notariell beglaubigt unterfertigt sein und der übernehmenden Gesellschaft spätestens innerhalb einer Frist von drei Monaten nach der Beschlußfassung zugehen; der Verschmelzungsvertrag ist in die Zustimmungserklärung aufzunehmen oder dieser als Anlage beizufügen.“
* **§ 100 GmbHG:**
  * § 100 Abs 1: „Der Bericht der Geschäftsführer gemäß § 220a AktG und gegebenenfalls die Prüfung durch den Aufsichtsrat gemäß § 220c AktG sind nicht erforderlich, wenn alle Gesellschafter schriftlich oder in der Niederschrift zur Generalversammlung darauf verzichten.“
  * § 100 Abs 2 Satz 1: „Der Verschmelzungsvertrag oder sein Entwurf ist auf Verlangen eines ihrer Gesellschafter gemäß § 220b AktG zu prüfen.“
  * § 100 Abs 2 Satz 2: „Ist kein Aufsichtsrat bestellt, so bestellt das Gericht den Prüfer auf Antrag der Geschäftsführer.“
  * § 100 Abs 2 Satz 3: „Die Kosten trägt die Gesellschaft.“
  * § 100 Abs 2 Satz 4: „Wurde dem Verlangen eines Gesellschafters auf Prüfung der Verschmelzung nicht entsprochen, so hat er dies anläßlich der Beschlußfassung zur Niederschrift zu erklären.“
  * § 100 Abs 2 Satz 5: „Dies gilt auch als Widerspruch gegen den Verschmelzungsbeschluß.“
* **§ 101 GmbHG:**
  * § 101: „Erhöht die übernehmende Gesellschaft zur Durchführung der Verschmelzung das Stammkapital, so entfällt die Übernahmserklärung; § 52 Abs. 2 bis 5 und § 53 Abs. 2 Z 1 sind nicht anwendbar.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40070163`):**
  * § 220 Abs 3 Satz 3 AktG: „Die Schlußbilanzen müssen auf einen höchstens neun Monate vor der Anmeldung der Verschmelzung liegenden Stichtag aufgestellt werden.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40109363`):**
  * § 220a Satz 1 AktG: „Die Vorstände jeder der an der Verschmelzung beteiligten Gesellschaften haben einen ausführlichen schriftlichen Bericht zu erstatten, in dem die voraussichtlichen Folgen der Verschmelzung, der Verschmelzungsvertrag oder dessen Entwurf und insbesondere das Umtauschverhältnis der Aktien, gegebenenfalls die Höhe der baren Zuzahlungen sowie die Maßnahmen gemäß § 226 Abs. 3 rechtlich und wirtschaftlich erläutert und begründet werden.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40109364`):**
  * § 220b Abs 1 AktG: „Der Verschmelzungsvertrag oder dessen Entwurf ist für jede der an der Verschmelzung beteiligten Gesellschaften durch einen Verschmelzungsprüfer zu prüfen.“
  * § 220b Abs 2 Satz 1 AktG: „Der Verschmelzungsprüfer wird für jede der beteiligten Gesellschaften vom Aufsichtsrat bestellt.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40130154`):**
  * § 220c Satz 1 AktG: „Die Aufsichtsräte der an der Verschmelzung beteiligten Gesellschaften haben die beabsichtigte Verschmelzung auf der Grundlage des Verschmelzungsberichts und des Prüfungsberichts zu prüfen und darüber einen schriftlichen Bericht zu erstatten; § 118 Abs. 3 ist sinngemäß anzuwenden.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40109366`):**
  * § 221 Abs 1 AktG: „Der Verschmelzungsvertrag wird nur wirksam, wenn die Hauptversammlung jeder Gesellschaft ihm zustimmt.“
  * § 221 Abs 2 Satz 1 AktG: „Der Beschluß der Hauptversammlung bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40194646`):**
  * § 221a Abs 1 Satz 1 AktG: „Die Vorstände der beteiligten Gesellschaften haben mindestens einen Monat vor dem Tag der Hauptversammlung, die über die Zustimmung zur Verschmelzung beschließen soll, den Verschmelzungsvertrag oder dessen Entwurf nach Prüfung durch den jeweiligen Aufsichtsrat bei den Gerichten, in deren Sprengel die beteiligten Gesellschaften ihren Sitz haben, einzureichen und einen Hinweis auf diese Einreichung gemäß § 18 zu veröffentlichen.“
  * § 221a Abs 2 Satz 1 AktG: „Bei jeder der beteiligten Gesellschaften sind mindestens während eines Monats vor dem Tag der Hauptversammlung, die über die Zustimmung zur Verschmelzung beschließen soll, gemäß § 108 Abs. 3 bis 5 bereit zu stellen:“
  * § 221a Abs 2 Z 1 AktG: „der Verschmelzungsvertrag oder dessen Entwurf (§ 220 Abs. 1 und 2);“
  * § 221a Abs 2 Z 2 AktG: „die Jahresabschlüsse und die Lageberichte sowie gegebenenfalls die Corporate Governance-Berichte der an der Verschmelzung beteiligten Gesellschaften für die letzten drei Geschäftsjahre, weiters die Schlußbilanz (§ 220 Abs. 3), wenn der Verschmelzungsstichtag vom Stichtag des letzten Jahresabschlusses abweicht und die Schlußbilanz bereits in geprüfter Form vorliegt;“
  * § 221a Abs 2 Z 3 AktG: „falls sich der letzte Jahresabschluß auf ein Geschäftsjahr bezieht, das mehr als sechs Monate vor dem Abschluß des Verschmelzungsvertrages oder der Aufstellung des Entwurfs abgelaufen ist, eine Bilanz auf einen Stichtag, der nicht vor dem ersten Tag des dritten Monats liegt, welcher dem Monat des Abschlusses oder der Aufstellung vorausgeht (Zwischenbilanz);“
  * § 221a Abs 2 Z 4 AktG: „die Verschmelzungsberichte (§ 220a);“
  * § 221a Abs 2 Z 5 AktG: „die Prüfungsberichte (§ 220b);“
  * § 221a Abs 2 Z 6 AktG: „die Berichte der Aufsichtsräte (§ 220c).“
  * § 221a Abs 5 Satz 1 AktG: „In der Hauptversammlung sind die in Abs. 2 bezeichneten Unterlagen aufzulegen.“
  * § 221a Abs 6 Satz 1 AktG: „Jedem Aktionär ist auf Verlangen in der Hauptversammlung Auskunft auch über alle für die Verschmelzung wesentlichen Angelegenheiten der anderen beteiligten Gesellschaften zu geben.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR12038728`):**
  * § 222 AktG: „Der Verschmelzungsvertrag bedarf der notariellen Beurkundung.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR12038732`):**
  * § 225a Abs 3 Satz 1 AktG: „Mit der Eintragung der Verschmelzung bei der übernehmenden Gesellschaft treten folgende Rechtswirkungen ein:“
  * § 225a Abs 3 Z 1 Satz 1 AktG: „Das Vermögen der übertragenden Gesellschaft geht einschließlich der Schulden auf die übernehmende Gesellschaft über.“
  * § 225a Abs 3 Z 2 Satz 1 AktG: „Die übertragende Gesellschaft erlischt.“
  * § 225a Abs 3 Z 4 AktG: „Der Mangel der notariellen Beurkundung des Verschmelzungsvertrags wird geheilt.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40248483`):**
  * § 226 Abs 1 Satz 1 AktG: „Den Gläubigern der beteiligten Gesellschaften ist, wenn sie sich binnen sechs Monaten nach der Eintragung der Verschmelzung zu diesem Zwecke melden, Sicherheit zu leisten, soweit sie nicht Befriedigung verlangen können; dieses Recht steht den Gläubigern jedoch nur zu, wenn sie glaubhaft machen, daß durch die Verschmelzung die Erfüllung ihrer Forderung gefährdet wird.“
  * § 226 Abs 2 AktG: „Das Recht, Sicherheitsleistung zu verlangen, steht solchen Gläubigern nicht zu, die im Insolvenzverfahren ein Recht auf vorzugsweise Befriedigung aus einer nach gesetzlicher Vorschrift zu ihrem Schutz errichteten und behördlich überwachten Deckungsmasse haben.“
  * § 226 Abs 3 AktG: „Den Inhabern von Schuldverschreibungen und Genußrechten sind gleichwertige Rechte zu gewähren oder die Änderung der Rechte oder das Recht selbst angemessen abzugelten.“
* **Verweisziel des § 96 Abs 2 (AktG, Gesetzesnummer `10002070`, `NOR40130158`):**
  * § 232 Abs 2 AktG: „Die §§ 220a bis 220c und § 221a Abs. 1 bis 3 sind nicht anzuwenden, wenn sämtliche Aktionäre aller beteiligten Gesellschaften schriftlich oder in der Niederschrift zur Hauptversammlung auf die Einhaltung dieser Bestimmungen verzichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 96 (16 Treffer), § 97 (0 Treffer), § 98 (7 Treffer, alle gelesen), § 99 (7 Treffer, alle gelesen), § 100 (0 Treffer), § 101 (0 Treffer). Zu § 96 sind nur die ersten zehn Treffer gelesen, die übrigen sechs nicht. Sechs Rechtssätze stehen bei § 98 und § 99 zugleich und sind nur einmal aufgeführt. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 96, OGH **RS0132979** (`ECLI:AT:OGH0002:2019:RS0132979`, 5Ob136/19i; 1Ob173/19a; 5Ob215/21k; 6Ob101/24g; 6Ob123/24t; 2025-07-03): »Ein zugunsten der übertragenden Gesellschaft bestehendes Wiederkaufsrecht geht durch die Verschmelzung nicht unter, sondern auf die aufnehmende Gesellschaft über.« Einordnung: Ein Wiederkaufsrecht geht mit der Gesamtrechtsnachfolge über: `wirkung96` mit `Position96.wiederkaufsrecht`.
* § 96, OGH **RS0060147** (`ECLI:AT:OGH0002:1994:RS0060147`, 7Ob639/94; 6Ob178/98i; 8Ob174/98s; 3Ob81/01k; 5Ob252/03z; 5Ob97/05h; 4Ob51/07i; 5Ob15/08d; 4Ob69/13w; 9ObA105/19k; 6Ob17/25f; 2025-06-04): »Die übernehmende Gesellschaft tritt in jeder rechtlichen Hinsicht an die Stelle der übertragenden Gesellschaft. Die einzelnen verschmolzenen selbständigen Gesellschaften werden zu einer einzigen Rechtsperson. Die Verschmelzung wird mit Eintragung im Firmenbuch wirksam.« Einordnung: Bestätigt § 225a Abs 3 AktG über den Verweis: Wirkung erst ab der Eintragung (`wirkung96`).
* § 96, OGH **RS0114787** (`ECLI:AT:OGH0002:2001:RS0114787`, 7Ob24/01g; 7Ob74/17h; 7Ob5/25y; 2025-03-19): »Bei Verschmelzung von Kapitalgesellschaften nach den §§ 219 ff AktG beziehungsweise §§ 96 ff GmbHG kommt es nicht zu einem Übergang des Versicherungsverhältnisses im Sinne des § 69 VersVG. § 69 VersVG hat nur Veräußerungsfälle im Wege der Einzelrechtsnachfolge zum Inhalt, während es sich bei der Verschmelzung von Kapitalgesellschaften um einen Fall der Gesamtrechtsnachfolge handelt.« Einordnung: Gesamtrechtsnachfolge, kein Übergang im Sinn des § 69 VersVG: `wirkung96` mit `Position96.uebergangNach69VersVG` (`ausgeschlossen`).
* § 96, OGH **RS0112744** (`ECLI:AT:OGH0002:1999:RS0112744`, 6Ob4/99b; 6Ob288/99t; 4Ob252/02s; 6Ob235/07p; 6Ob236/07k; 6Ob267/08w; 6Ob226/09t; 6Ob203/20a; 2020-11-25): »1. Wenn bei einer Konzernverschmelzung von Gesellschaften mit beschränkter Haftung von einer übertragenden 100 % Muttergesellschaft auf ihre übernehmende Tochtergesellschaft (Verschmelzung down stream) gemäß § 96 GmbHG, die ohne Erhöhung des Stammkapitals der Tochtergesellschaft durchgeführt werden soll, die Gesellschafter der Muttergesellschaft im gleichen Verhältnis wie bisher Gesellschafter der Tochtergesellschaft werden, ist das Verbot der Einlagenrückgewähr gemäß § 82 Abs 1 GmbHG kein Verschmelzungshindernis; ebenso auch nicht das Verbot nach § 81 GmbHG, dass die Gesellschaft keine eigenen Anteile besitzen darf. Der Erwerb der Geschäftsanteile durch die Gesellschafter der Muttergesellschaft erfolgt ipso iure durch die Verschmelzung. 2. Die Verschmelzung setzt einen positiven Verkehrswert des übertragenen Vermögens der Muttergesellschaft voraus. 3. Die Verschmelzung von einer mit einem höheren Stammkapital ausgestatteten Muttergesellschaft auf eine Tochtergesellschaft mit niedrigerem Stammkapital hat kapitalherabsetzenden Effekt. Zum Schutz der Gläubiger der übertragenden Kapitalgesellschaft ist der Kapitalerhaltungsgrundsatz zu beachten. Die Verschmelzung darf im Firmenbuch nur eingetragen werden, wenn vor der Verschmelzung bei der übertragenden Gesellschaft eine ordentliche Kapitalherabsetzung auf das Ausstattungsniveau der Tochtergesellschaft durchgeführt wurde oder dem Firmenbuchgericht die Befriedigung oder Sicherstellung der Gläubiger in sinngemäßer Anwendung der §§ 54 ff GmbHG nachgewiesen wird. 4. Die fusionsrechtlichen Gläubigerschutzbestimmungen der §§ 226 ff AktG verdrängen die gesetzlichen Regeln über die Kapitalerhaltung nicht.« Einordnung: Verschmelzung down stream; siehe Spannungen (`eintragungDownstreamNach96`). Punkt 4 (die §§ 226 ff AktG verdrängen die Kapitalerhaltung nicht) zeigt sich darin, dass `sicherheit96` und `eintragungDownstreamNach96` nebeneinander rechnen.
* § 96, OGH **RS0117801** (`ECLI:AT:OGH0002:2003:RS0117801`, 6Ob70/03t; 6Ob203/20a; 2020-11-25): »Die Gläubigergefährdung durch eine Verschmelzung ist evident, wenn die Bilanzen der übertragenden und der übernehmenden Gesellschaften auf einen negativen Verkehrswert hinweisen.« Einordnung: Glaubhaftmachung der Gefährdung nach § 226 Abs 1 AktG: `gefaehrdung96` (negative Bilanzen genügen).
* § 96, OGH **RS0118486** (`ECLI:AT:OGH0002:2003:RS0118486`, 5Ob252/03z; 2003-11-11): »Eine Klagsanmerkung nach § 27 Abs 2 WEG 2002 ist auch gegen eine in einem Verschmelzungsvorgang übernehmende Gesellschaft zulässig, selbst wenn grundbücherlich noch keine Berichtigung nach § 136 GBG durchgeführt wurde, wobei der Verschmelzungsvorgang durch eine Amtsbestätigung des Firmenbuchgerichts nachgewiesen werden kann.« Einordnung: Grundbuchs- und Wohnungseigentumsrecht; nicht modelliert.
* § 96, OGH **RS0114789** (`ECLI:AT:OGH0002:2001:RS0114789`, 7Ob24/01g; 2001-02-28): »Eine Doppelversicherung, die ex lege infolge des Überganges der Versicherungssache im Wege der Gesamtrechtsnachfolge (hier: Verschmelzung) entsteht, kann ungeachtet der Art der Versicherungen beseitigt werden, wobei der übergegangene und damit "jüngere" Vertrag der Korrektur nach § 60 VersVG unterliegt. Auf die Kenntnis des Erwerbers (im Sinne des § 60 Abs 1 VersVG; Übernehmergesellschaft) kommt es hiebei nicht an. Weitere Voraussetzung für die Modifizierung des übergegangenen Vertrages in analoger Anwendung des § 60 VersVG ist die Identität desselben versicherten Interesses gegen dieselbe Gefahr bei mehreren Versicherern.« Einordnung: Doppelversicherung nach § 60 VersVG; nicht modelliert.
* § 96, OGH **RS0114788** (`ECLI:AT:OGH0002:2001:RS0114788`, 7Ob24/01g; 2001-02-28): »Bei der Verschmelzung ist der Übernehmergesellschaft das Kündigungsrecht als Erwerber im Sinne des § 70 Abs 2 VersVG verschlossen.« Einordnung: Kein Kündigungsrecht als Erwerber: `wirkung96` mit `Position96.kuendigungNach70VersVG` (`ausgeschlossen`).
* § 96, OGH **RS0112786** (`ECLI:AT:OGH0002:1999:RS0112786`, 6Ob163/99k; 1999-11-25): »Ist die übernehmende Gesellschaft die (alleinige) Gesellschafterin der von ihr übernommenen Gesellschaft mbH, setzt die Verschmelzung wie in 6 Ob 4/99b ausgeführt, voraus, dass der übernehmenden (Tochter-)Gesellschaft im Wege der Gesamtrechtsnachfolge ein positiver Verkehrswert zukommt (wobei der Wert der Beteiligung an der Tochtergesellschaft außer Betracht zu bleiben hat). Bei Verschmelzungen, die zu einer Gesamtrechtsnachfolge geführt haben und bei denen auf den aufnehmenden Rechtsträger ohne Verschmelzungsvorgang jedenfalls § 221 Abs 4 Z 1 HGB anzuwenden wäre, ist diese Bestimmung auch für den Jahresabschluss nach Verschmelzung heranzuziehen.« Einordnung: Positiver Verkehrswert als Voraussetzung wie RS0112744 Punkt 2 (`Downstream96`, siehe Spannungen); der Satz zum Jahresabschluss (§ 221 Abs 4 Z 1 HGB) ist nicht modelliert.
* § 96, OGH **RS0112745** (`ECLI:AT:OGH0002:1999:RS0112745`, 6Ob4/99b; 1999-11-11): »Aus dieser Norm ist die grundsätzliche Zulässigkeit einer down-stream-Verschmelzung von Aktiengesellschaften ableitbar, was auf Grund der Verweisungsbestimmung des § 96 Abs 2 GmbH auch für die Verschmelzung von Gesellschaften mbH gelten muss. Die übernehmende Gesellschaft erwirbt Aktien, die im Wege der Gesamtrechtsnachfolge zulässigerweise (§ 65 Abs 1 Z 3 AktG) zu eigenen Aktien werden, welche sie aber unmittelbar an die Aktionäre der übertragenden Gesellschaft weiterleiten (auskehren) muß; dies ist schon im Verschmelzungsvertrag bei sonstiger Nichtigkeit festzulegen.« Einordnung: Zulässigkeit down stream und Auskehrung im Vertrag bei sonstiger Nichtigkeit; siehe Spannungen (`eintragungDownstreamNach96`).
* § 98, § 99, OGH **RS0109698** (`ECLI:AT:OGH0002:1998:RS0109698`, 6Ob335/97a; 7Ob38/98h; 6Ob231/05x; 6Ob57/19d; 2019-05-23): »Aufgriffsrechte sind als korporative Satzungsbestandteile objektiv auszulegen.« Einordnung: Auslegung von Aufgriffsrechten (Satzungsauslegung); keine Rechenregel, nicht modelliert.
* § 98, § 99, OGH **RS0109700** (`ECLI:AT:OGH0002:1998:RS0109700`, 6Ob335/97a; 7Ob38/98h; 6Ob76/17w; 2017-05-29): »Der Umwandlungsbeschluss kann nicht wegen Verletzung gesellschaftsrechtlicher Treuepflicht sondern nur wegen Rechtsmissbrauchs angefochten werden. Rechtsmissbrauch liegt nicht schon dann vor, wenn das Motiv für die Umwandlung der Ausschluss des Minderheitsgesellschafters war.« Einordnung: Umwandlung; Anfechtung nur wegen Rechtsmissbrauchs. Betrifft nicht die Verschmelzung; nicht modelliert.
* § 98, OGH **RS0117286** (`ECLI:AT:OGH0002:2003:RS0117286`, 6Ob111/02w; 6Ob21/14b; 6Ob253/16y; 2017-02-27): »Für die Fristwahrung ist nicht unbedingt die vollständige Anmeldung notwendig, wenn fehlende Unterlagen nachgereicht werden können. Nur bei schwerwiegenden Mängeln (wie beim Fehlen des Verschmelzungsvertrages oder des Umwandlungsplanes überhaupt), die einen Verbesserungsauftrag des Firmenbuchgerichtes im Sinn des § 17 FBG ausschließen, kann die neunmonatige Frist des § 220 Abs 3 AktG nicht gewahrt werden.« Einordnung: Fristwahrung trotz unvollständiger Anmeldung, außer bei schwerwiegendem Mangel: `schlussbilanzFrist96` (der Mangel ist Eingabe), wie `UmgrStG.Gesellschaftsrecht.fristGewahrt`.
* § 98, § 99, OGH **RS0109701** (`ECLI:AT:OGH0002:1998:RS0109701`, 6Ob335/97a; 7Ob38/98h; 6Ob27/99k; 6Ob317/00m; 6Ob235/07p; 6Ob236/07k; 6Ob267/08w; 2008-12-17): »Die sich an der errichteten Kommanditgesellschaft beteiligenden Gesellschafter müssen Kommanditeinlagen übernehmen, die dem Ausmaß ihrer Stammeinlagen in der übertragenden Gesellschaft mit beschränkter Haftung entsprechen. Es muss nicht nur das Verhältnis (der Prozentsatz) sondern auch die Höhe der Einlagen gleich bleiben. Dies ergibt sich aus Gründen des Gläubigerschutzes und aus den Rechnungslegungsvorschriften des Handelsgesetzbuches.« Einordnung: Umwandlung in eine Kommanditgesellschaft; nicht modelliert.
* § 98, § 99, OGH **RS0109702** (`ECLI:AT:OGH0002:1998:RS0109702`, 6Ob335/97a; 7Ob38/98h; 6Ob27/99k; 1999-05-20): »Der ausgeschlossene Minderheitsgesellschafter kann die Verletzung zwingender Umwandlungsvorschriften (der Beteiligungsvorschrift des § 5 Abs 1 UmwG idgF; des § 7 Abs 1 UmwG alt) mit Anfechtungsklage nach § 41 GmbHG bekämpfen.« Einordnung: Umwandlung; Anfechtung nach § 41. Betrifft nicht die Verschmelzung; nicht modelliert.
* § 98, § 99, OGH **RS0109699** (`ECLI:AT:OGH0002:1998:RS0109699`, 6Ob335/97a; 7Ob38/98h; 1998-05-19): »Der Umwandlungsbeschluß bedarf keiner sachlichen Rechtfertigung und trägt diese in sich.« Einordnung: Umwandlung; keine sachliche Rechtfertigung nötig. Nicht modelliert (§ 98 nennt für die Verschmelzung ebenfalls keine).
* § 98, § 99, OGH **RS0109697** (`ECLI:AT:OGH0002:1998:RS0109697`, 6Ob335/97a; 7Ob38/98h; 1998-05-19): »Der Minderheitsgesellschafter einer Gesellschaft mit beschränkter Haftung hat gegen die mit qualifizierter Mehrheit von den Hauptgesellschaftern beschlossene errichtende Umwandlung der Gesellschaft mit beschränkter Haftung in eine Kommanditgesellschaft kein Zustimmungsrecht (Vetorecht), selbst wenn ihm in der übertragenden Gesellschaft ein Aufgriffsrecht (Sonderrecht) eingeräumt ist.« Einordnung: Umwandlung: kein Vetorecht trotz Aufgriffsrecht. Für die Verschmelzung verlangt § 99 Abs 2 die Zustimmung des Berechtigten (`zustimmungVinkulierung99`); der Rechtssatz betrifft die Umwandlung und ist nicht modelliert.
* § 99, OGH **RS0123152** (`ECLI:AT:OGH0002:2007:RS0123152`, 1Ob130/07k; 2007-11-29): »Die Gesamtrechtsnachfolge auf Grund von Verschmelzung erfasst auch vinkulierte Anteile an einer Kapitalgesellschaft. Die Anteile gehen ohne Zustimmung des jeweils Berechtigten auf die übernehmende Gesellschaft über.« Einordnung: Vinkulierte Anteile, die eine übertragende Gesellschaft an einer anderen Kapitalgesellschaft hält, gehen ohne Zustimmung über: `wirkung96` mit `Position96.vinkulierteAnteile`. Das betrifft nicht die Zustimmung nach § 99 Abs 2 zum Beschluss.

## Spannungen

### Verschmelzung der Mutter auf die Tochter (down stream)
**Art:** Ergänzung

**Wortlaut:** § 96 Abs 1 Z 1 GmbHG: „durch Übertragung des Vermögens einer Gesellschaft oder mehrerer Gesellschaften (übertragende Gesellschaften) im Wege der Gesamtrechtsnachfolge auf eine andere bestehende Gesellschaft (übernehmende Gesellschaft) gegen Gewährung von Geschäftsanteilen dieser Gesellschaft (Verschmelzung durch Aufnahme) oder“ (`NOR12038612`)

**Rechtsprechung:** OGH RS0112744, Entscheidungen von 1999 bis 2020: »Die Verschmelzung setzt einen positiven Verkehrswert des übertragenen Vermögens der Muttergesellschaft voraus.« und »Die Verschmelzung darf im Firmenbuch nur eingetragen werden, wenn vor der Verschmelzung bei der übertragenden Gesellschaft eine ordentliche Kapitalherabsetzung auf das Ausstattungsniveau der Tochtergesellschaft durchgeführt wurde oder dem Firmenbuchgericht die Befriedigung oder Sicherstellung der Gläubiger in sinngemäßer Anwendung der §§ 54 ff GmbHG nachgewiesen wird.« OGH RS0112745, Entscheidung von 1999: die Anteile sind an die Gesellschafter der Mutter auszukehren; »dies ist schon im Verschmelzungsvertrag bei sonstiger Nichtigkeit festzulegen.«

**Modell:** `eintragungDownstreamNach96` rechnet beide Sichten: Nach dem Wortlaut nennen §§ 96 ff für die Verschmelzung down stream keine eigenen Voraussetzungen (‚nicht geregelt‘); nach der Rechtsprechung sind positiver Verkehrswert, bei höherem Stammkapital der Mutter Kapitalherabsetzung oder Gläubigerschutz, und die Auskehrung im Vertrag notwendige Bedingungen. `eintragungDownstream96` führt beide zusammen; `downstream96_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bereitstellung und Auflegung (§ 97 Abs 1 Satz 3):** Nicht erforderlich ist ‚die Auflegung zur Einsicht‘. § 221a Abs 2 AktG spricht heute von ‚bereit zu stellen‘ gemäß § 108 Abs 3 bis 5 AktG, § 221a Abs 5 AktG von der Auflegung in der Versammlung. Ob beides unter die ‚Auflegung zur Einsicht‘ fällt, sagt der Text nicht: `offen` (`verweisung96`, `handlung97`).
* **Verzicht nach § 232 Abs 2 AktG (§ 96 Abs 2):** Ob der Verzicht aller Gesellschafter aller beteiligten Gesellschaften neben § 100 Abs 1 auch die Übersendung nach § 97 Abs 1 entfallen lässt, sagt der Text nicht: `offen` (`verweisung96`).
* **14 Tage (§ 97 Abs 1 Satz 2):** ‚Zwischen dem Tag der Aufgabe … und der Beschlußfassung muß mindestens ein Zeitraum von 14 Tagen liegen‘: als Differenz der Tage (Beschluss am 14. Tag, `Lesart97.differenz`, wie `UmgrStG.Gesellschaftsrecht.uebersendungRechtzeitig`) oder als 14 volle Tage dazwischen (`Lesart97.volleTage`). Beide rechnen (`beschlussRechtzeitigNach97`), zusammen `beschlussRechtzeitig97`; `frist97_samstag`, `frist97_feiertag`.
* **Ende an einem freien Tag:** Ob die neun Monate des § 220 Abs 3 AktG und die Wartezeit des § 97 Abs 1 bei einem Ende am Samstag, Sonn- oder Feiertag verschoben werden, sagt der Text nicht (zur Rückrechnung als strittig bezeugt, siehe `UmgrStG.Gesellschaftsrecht`): offener Rahmen zwischen keiner Verschiebung und Art 5 EuFrÜb (`anmeldungEnde96`, `beschlussRechtzeitigNach97`). Die Meldefrist des § 226 AktG und die Zustimmungsfrist des § 99 Abs 6 sind Handlungen der Gläubiger und Gesellschafter: zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb wie § 55 (`meldefristEnde96`, `zustimmungsfristEnde99`).
* **Neun Monate im Frühjahr 2020 (§ 2 1. COVID-19-JuBG, `NOR40221458`):** Die Zeit vom 22. März bis 30. April 2020 zählt nicht, wenn bei einem Gericht ein Antrag zu erheben oder eine Erklärung abzugeben ist. Ob die neun Monate des § 220 Abs 3 AktG, als Höchstalter der Bilanz formuliert, so eine Zeit sind, ist ungeklärt (keine Rechtsprechung gefunden): in den zusätzlichen Tagen `offen` (`anmeldungEnde96`, `schlussbilanz96_fruehjahr_2020`).
* **Notariatsakt (§ 98 Satz 3):** Ob ein Notariatsakt über die Erklärungen der Gesellschafter die ‚notarielle Beurkundung‘ des Beschlusses ist, sagt der Satz nicht: `offen` (`form98`, wie § 49 Abs 1 nach dem Wortlaut).
* **Zustimmungsrecht der Gesellschaft (§ 99 Abs 2):** ‚der Zustimmung dieses Gesellschafters‘ setzt ein Zustimmungsrecht eines Gesellschafters voraus; der Verweis auf § 77 betrifft die Zustimmung der Gesellschaft. Ob auch ein Zustimmungsrecht der Gesellschaft (der Regelfall der Vinkulierung) die Zustimmung eines Gesellschafters verlangt, sagt der Text nicht: `offen` (`zustimmungVinkulierung99`).
* **Beifügung des Vertrags (§ 99 Abs 6 Satz 2):** Ob die Aufnahme oder Beifügung des Verschmelzungsvertrags Bedingung der Wirksamkeit der Zustimmung ist oder Ordnungsvorschrift, sagt der Text nicht: fehlt sie, höchstens `offen` (`zustimmungAusserhalb99`).
* **‚alle Gesellschafter‘ (§ 100 Abs 1):** Alle Gesellschafter der Gesellschaft, deren Bericht entfallen soll (`Lesart100.jeGesellschaft`), oder alle Gesellschafter aller beteiligten Gesellschaften wie § 232 Abs 2 AktG (`Lesart100.alleBeteiligten`); `bericht100_lesarten`.
* **Prüfung ohne Verlangen (§ 100 Abs 2 Satz 1):** Der Satz enthält kein ‚nur‘. Ob ohne Verlangen nicht geprüft werden muss (abweichende Bestimmung im Sinn des § 96 Abs 2) oder § 220b AktG über § 96 Abs 2 stets gilt, sagt der Text nicht (`LesartPruefung100`, `pruefung100`).
* **‚§ 53 Abs. 2 Z 1‘ (§ 101):** § 53 Abs 2 hat heute keine Ziffern; er ordnet die Beilage der Übernahmserklärungen an, den früheren Inhalt der Z 1. Entweder ist der ganze Abs 2 gemeint (`Lesart101.ganzerAbsatz`) oder der Verweis geht ins Leere (`Lesart101.insLeere`); `lesarten101_abweichung`.

## Befunde

Das Modul `Verschmelzung96` bildet §§ 96 bis 101 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Umfang des Verweises (`verweisung96_umfang`):** § 221 Abs 2 AktG (§ 98) und § 221a Abs 1 AktG (§ 97 Abs 1 Satz 3) sind ausgeschlossen, Bereitstellung, Auflegung in der Versammlung und § 232 Abs 2 AktG `offen`, alle übrigen Vorschriften der §§ 220 bis 233 AktG gelten sinngemäß; nie ‚nicht geregelt‘.
* **Abgleich mit `UmgrStG.Gesellschaftsrecht` (`schlussbilanz96_feiertag`, `frist97_wie_umgrstg`, `mehrheit98_und_umgrstg`):** Stichtag 8. 3. 2026: Die neun Monate enden am Feiertag 8. 12. 2026; die Anmeldung am 9. 12. ist hier `offen`, dort verspätet (dort keine Verschiebung). Die 14 Tage rechnen in der Lesart der Differenz ohne Verschiebung für alle Tage wie `UmgrStG.Gesellschaftsrecht.uebersendungRechtzeitig`. Die Mehrheit verfehlt ohne Enthaltungen bei wenigstens einer Ja-Stimme genau dann, wenn `UmgrStG.Gesellschaftsrecht.beschlussGmbH` sie verfehlt; ohne jede Stimme ist der Beschluss hier nicht gefasst, dort zustande gekommen.
* **Abgleich mit `GmbHG.Vertragsaenderung49` (`mehrheit98_wie_50`, `form98_wie_49`, `zustimmungRechte99_und_50`):** Die Mehrheit des § 98 rechnet für alle Zahlen wie die einer Vertragsänderung nach § 50 Abs 1, die Form für alle Formen wie § 49 Abs 1 nach dem Wortlaut. § 99 Abs 1 verlangt die Zustimmung des Beeinträchtigten wie § 50 Abs 4, aber nicht, wenn die übernehmende Gesellschaft gleichwertige Rechte gewährt.
* **Abgleich mit `GmbHG.Geschaeftsanteile75` (`ersetzung99_wie_77`, `vinkulierung99_beispiele`):** Die Ersetzung der Zustimmung rechnet für alle Anträge und Sichten wie die Gestattung nach § 77 Satz 1; § 77 Satz 3 ist nicht verwiesen.
* **Abgleich mit `GmbHG.Kapitalerhoehung52` (`vorrecht101_wie_52`, `kapitalerhoehung101_beispiele`):** Ohne Erhöhung zur Durchführung der Verschmelzung rechnet das Vorrecht für alle Eingaben wie § 52 Abs 3; bei der Erhöhung zur Durchführung entfallen Vorrecht und Form der Übernahmserklärung.
* **Abgleich mit `GmbHG.Beschlussanfechtung41` (`pruefung100_beispiele`):** Die Erklärung nach § 100 Abs 2 Satz 4 macht den erschienenen Gesellschafter klageberechtigt, auch ohne sonstigen Widerspruch und auch nach der Rechtsprechung zum Zeitpunkt des Widerspruchs.
* **Fristen (`sicherheit96_beispiele`, `zustimmung99_fristen`, `frist97_samstag`, `frist97_feiertag`):** Eintragung am 8. 6. 2026: Meldung der Gläubiger bis 9. 12. 2026; Eintragung am 5. 6. 2026: am 7. 12. `offen` (Eintragungen vor dem 1. Dezember 2022: ab der Veröffentlichung). Beschluss am 8. 9. 2026: Zustimmung außerhalb der Versammlung bis 9. 12. 2026; am 5. 9. 2026: am 7. 12. `offen`. Aufgabe zur Post am Samstag, 21. 11. 2026: Beschluss am 4. 12. zu früh, 5. bis 7. 12. `offen`, ab 8. 12. rechtzeitig.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`, ausdrücklich ausgeschlossen (‚nicht erforderlich‘, ‚entfällt‘, ‚nicht anwendbar‘, abweichend bestimmt) = `ausgeschlossen`, ‚bedarf‘ und ‚nur wirksam, wenn‘ = notwendige Bedingung (erfüllt = ‚nicht geregelt‘), Norm schweigt = ‚nicht geregelt‘. Ein Verweisziel gilt mit seinem ganzen Ergebnis (`Nachschuesse72.anwenden73`).
* Beträge in Cent, Tage als `KalenderTag`, Monate mit `Datum.plusMonate`. Ein Beschluss vor der Aufgabe zur Post liegt in der Wartezeit (kein `none`), eine Zustimmung vor der Beschlussfassung ist rechtzeitig (‚spätestens‘); eine Anmeldung vor dem Stichtag und eine Meldung vor der Eintragung sind `none`.
* Das Auskunftsrecht des § 97 Abs 2 endet nach dem Text nicht; es gilt auch in der Versammlung (wie § 221a Abs 6 AktG). Die Erklärung nach § 100 Abs 2 Satz 4 wirkt wie ein Widerspruch nach der Beschlussfassung.
* Bei mehreren Beschlussgegenständen nach § 99 Abs 3 gilt jeder; der Aufrufer führt sie mit `kombiniere` zusammen.

## Mutationstest

`tools/mutiere.py` mit `-j 1` (voller Lauf): 290 Mutanten, 237 gültig, 194 getötet, 43 überlebt, 53 ungültig. Mit neuen Teilsätzen getötet (18): die Grenzen `<` statt `≤` für `none` in `schlussbilanzFrist96` und `sicherheit96` (Anmeldung am Stichtag, Meldung am Tag der Eintragung), `1` statt `0` beim Stammkapital der Tochter in `eintragungDownstreamNach96`, der vertauschte Bericht in `erforderlicheUnterlagen97`, `15` statt `14` in `letzterSperrtag97` (Aufgabe am 1. 12. 2026, `frist97_feiertag`), sechs Mutanten der Ja-Stimme in `erreicht99` und drei der Schwelle von drei Vierteln in `mehrheit99` (`mehrheit99_beispiele`), `1` statt `0` in `zustimmungAbs5_99`, zwei Grenzen in `berichtNach100` (dabei ist die Grenze ‚nicht mehr Gesellschafter aller Gesellschaften als dieser‘ im Code auf `≤` berichtigt) und der offene Zweig von `sperre101` (`sperre101_beispiele`). Nachlauf mit `-j 1` über diese zehn Definitionen: 130 Mutanten, 106 gültig, 101 getötet, 5 überlebt, 24 ungültig; die fünf Überlebenden gehören zu den gleichwertigen unten.

Gleichwertig und deshalb überlebend (25 im vollen Lauf):
* Zwölf Tausche des Verweisziels zwischen Zielen mit gleichem Ergebnis von `verweisung96` (alle `besteht`) in `schlussbilanzFrist96`, `formVertrag96` (2), `wirkung96`, `auskunft97`, `berichtNach100`, `pruefungDurchAufsichtsrat100`, `pruefungNach100`; zwischen den beiden `offen`-Zielen in `handlung97`; zwischen § 77 Satz 1 und 2 (beide `besteht`) in `ersetzung99`; zwischen § 52 Abs 3, 4 und 5 (alle ‚nicht anwendbar‘) in `vorrecht101` und `formUebernahme101`. Der Umfang ist durch `verweisung96_umfang` und `vinkulierung99_beispiele` gebunden.
* Neun vertauschte Argumente kommutativer Verknüpfungen (Kleene-‚und‘ und ‚oder‘, `kombiniere`, `Vertragsaenderung49.beide49`) in `sicherheit96` (seit der Aufteilung `sicherheitKern96`), `eintragungDownstreamNach96`, `eintragungDownstream96`, `beschluss98`, `zustimmungRechte99`, `mehrheit99`, `bericht100`, `pruefung100`, `anwendbar101`.
* Drei vertauschte Argumente von `Nachschuesse72.anwenden73` in `uebersendung97`, `auskunft97` und `anhoerung99`: Mit dem Verweis `besteht` und einem Ziel aus `besteht`, ‚nicht geregelt‘ oder (bei `folgeWenn`) `offen` ist `anwenden73` dort symmetrisch.
* `pruefung100` mit verneintem Verlangen in der Lesart `LesartPruefung100.stetsNach220b`, die das Verlangen nicht liest.

Handmutanten für Definitionen ohne gültigen Werkzeug-Mutanten (Kopien unter `~/scratch/gmbhg/tmp-Verschmelzung96/`), alle getötet: `verweisung96` ohne Ausschluss des § 221a Abs 1 AktG (`verweisung96_umfang`, `unterlagen97_beispiele`), `anmeldungEnde96` mit `Regel.abgb903` statt `Regel.keine` und mit `Regel.keine` statt `Regel.art5` (`schlussbilanz96_feiertag`), `wartezeitEndeNach97` stets mit der Differenz (`frist97_feiertag`), `beschlussRechtzeitigNach97` ohne Verneinung (`frist97_samstag`, `frist97_feiertag`), `form98` mit ‚nicht geregelt‘ für den Notariatsakt (`form98_wie_49`, `beschluss98_beispiele`), `verweisung77_99` mit Verweis auf § 77 Satz 3 (`vinkulierung99_beispiele`).

Nachlauf nach dem Review (§ 226 Abs 2 und 3 AktG in `sicherheit96`, neu `rechteInhaber96`) mit `-j 1` über `sicherheit96`, `rechteInhaber96` und `verweisung96`: 17 Mutanten, 12 gültig, 9 getötet, 3 überlebt, 5 ungültig. Die drei Überlebenden sind gleichwertig: zwei Tausche des Verweisziels zwischen § 226 Abs 1, 2 und 3 AktG (alle `besteht` in `verweisung96`) und ein Tausch der Glieder des Kleene-‚und‘.

## Nicht modelliert

Nicht abgebildet sind Inhalt und Aufstellung von Verschmelzungsvertrag, Bericht, Prüfung und Schlussbilanz (§§ 220 bis 220c AktG über den Verweis), der Inhalt der Zwischenbilanz (§ 221a Abs 3 und 4 AktG), die Verschmelzung ohne Gewährung von Anteilen (§ 224 AktG), die Eintragung (§ 225a Abs 1 und 2 AktG), die Haftung der Organe und die Überprüfung des Umtauschverhältnisses (§§ 225b ff, 227 ff AktG), die Konzernverschmelzung nach § 232 Abs 1 und 1a AktG, die Umwandlung (RS0109700, RS0109701, RS0109702, RS0109699, RS0109697), die Auslegung von Aufgriffsrechten (RS0109698) und die versicherungs-, grundbuchs- und bilanzrechtlichen Rechtssätze RS0114789, RS0118486 und der zweite Satz von RS0112786.

Alle Stellen der §§ 96 bis 101 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96, 97, 98, 99, 100, 101 GmbHG, OGH RS0112744, RS0112745, RS0117286, RS0060147, RS0117801, RS0123152 | `downstream96_wortlaut_und_rechtsprechung`, `sicherheit96_beispiele`, `schlussbilanz96_feiertag`, `schlussbilanz96_fruehjahr_2020`, `frist97_wie_umgrstg`, `mehrheit98_wie_50`, `ersetzung99_wie_77`, `vorrecht101_wie_52`

namespace AustrianLawLean.GmbHG.Verschmelzung96

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Stammeinlagen61 (ausWertung61)
open AustrianLawLean.GmbHG.Nachschuesse72 (anwenden73)

/-! ## Begriff und Arten (§ 96 Abs 1) -/

/-- Worauf das Vermögen übertragen wird (§ 96 Abs 1 Z 1 und 2). -/
inductive Ziel96 where
  /-- Auf eine andere bestehende Gesellschaft (übernehmende Gesellschaft). -/
  | bestehendeGesellschaft
  /-- Auf eine von den übertragenden Gesellschaften dadurch gegründete neue Gesellschaft. -/
  | neueGesellschaft
  deriving DecidableEq, Repr

/-- Die Arten der Verschmelzung nach § 96 Abs 1 Satz 2. -/
inductive Art96 where
  /-- Z 1: Verschmelzung durch Aufnahme. -/
  | aufnahme
  /-- Z 2: Verschmelzung durch Neugründung. -/
  | neugruendung
  /-- Keine der beiden Arten (etwa eine einzige übertragende Gesellschaft auf eine neue). -/
  | keineDerArten
  deriving DecidableEq, Repr

/-- **§ 96 Abs 1 Satz 2, Z 1 und 2:** Welche Art liegt vor? Aufnahme: das Vermögen ‚einer Gesellschaft oder mehrerer Gesellschaften‘ auf eine andere bestehende; Neugründung: die Vermögen ‚zweier oder mehrerer Gesellschaften‘ auf eine neue. Eine einzige übertragende Gesellschaft auf eine neue ist keine der Arten. Keine übertragende Gesellschaft: `none`.
    * @key 10001720/p96/abs1/satz2
    * @key 10001720/p96/abs1/z1
    * @key 10001720/p96/abs1/z2 -/
def art96 (ziel : Ziel96) (uebertragende : Nat) : Option Art96 :=
  if uebertragende = 0 then none
  else match ziel with
    | .bestehendeGesellschaft => some .aufnahme
    | .neueGesellschaft => some (if uebertragende < 2 then .keineDerArten else .neugruendung)

/-- **§ 96 Abs 1 Satz 1 und 2:** Können die Gesellschaften nach § 96 verschmolzen werden? Befugnis (‚können … verschmolzen werden‘, ‚kann erfolgen‘): `besteht`, wenn alle beteiligten Gesellschaften solche mit beschränkter Haftung sind und eine der Arten des Satzes 2 vorliegt (`art96`); sonst sagt § 96 nichts (‚nicht geregelt‘: andere Rechtsformen regeln andere Gesetze). `none` wie `art96`.
    * @key 10001720/p96/abs1/satz1
    * @key 10001720/p96/abs1/satz2 -/
def verschmelzbar96 (alleGmbH : Bool) (ziel : Ziel96) (uebertragende : Nat) : Option Ausgang :=
  (art96 ziel uebertragende).map fun a =>
    if alleGmbH && a != .keineDerArten then .besteht else .nichtGeregelt

/-- **§ 96 Abs 1 Satz 1:** Die Verschmelzung erfolgt ‚unter Ausschluß der Abwicklung‘: Ist sie nach § 96 möglich (`verschmelzbar96` = `besteht`), ist die Abwicklung der übertragenden Gesellschaft `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * @key 10001720/p96/abs1/satz1 -/
def abwicklung96 (verschmelzbar : Ausgang) : Ausgang :=
  if verschmelzbar = .besteht then .ausgeschlossen else .nichtGeregelt

/-! ## Verweis auf das AktG (§ 96 Abs 2) -/

/-- Die Vorschriften der §§ 220 bis 233 AktG, für die § 96 Abs 2 eine Abweichung in §§ 97 bis 101 hat oder die das Modul rechnet. -/
inductive ZielAktG96 where
  /-- § 220 AktG: Verschmelzungsvertrag, Inhalt, Schlussbilanz (Abs 3). -/
  | p220
  /-- § 220a AktG: Verschmelzungsbericht (dazu § 100 Abs 1). -/
  | p220a
  /-- § 220b AktG: Verschmelzungsprüfung (dazu § 100 Abs 2). -/
  | p220b
  /-- § 220c AktG: Prüfung durch den Aufsichtsrat (dazu § 100 Abs 1). -/
  | p220c
  /-- § 221 Abs 1 AktG: Zustimmung jeder Gesellschaft. -/
  | p221abs1
  /-- § 221 Abs 2 AktG: Mehrheit des vertretenen Grundkapitals (abweichend § 98). -/
  | p221abs2
  /-- § 221 Abs 4 AktG: Vertrag in die Niederschrift. -/
  | p221abs4
  /-- § 221a Abs 1 AktG: Einreichung bei Gericht und Veröffentlichung eines Hinweises (abweichend § 97 Abs 1 Satz 3). -/
  | p221aAbs1
  /-- § 221a Abs 2 Z 1 bis 6 AktG: die Unterlagen (§ 97 Abs 1 Satz 1 nennt sie). -/
  | p221aAbs2Unterlagen
  /-- § 221a Abs 2 Satz 1 AktG: Bereitstellung der Unterlagen gemäß § 108 Abs 3 bis 5 AktG. -/
  | p221aAbs2Bereitstellung
  /-- § 221a Abs 5 Satz 1 AktG: Auflegung der Unterlagen in der Versammlung. -/
  | p221aAbs5Auflegung
  /-- § 221a Abs 6 AktG: Auskunft in der Versammlung (dazu § 97 Abs 2). -/
  | p221aAbs6
  /-- § 222 AktG: notarielle Beurkundung des Verschmelzungsvertrags. -/
  | p222
  /-- § 225a Abs 3 AktG: Wirkungen der Eintragung. -/
  | p225aAbs3
  /-- § 226 Abs 1 AktG: Gläubigerschutz. -/
  | p226abs1
  /-- § 226 Abs 2 AktG: kein Recht auf Sicherheit bei vorzugsweiser Befriedigung aus einer Deckungsmasse. -/
  | p226abs2
  /-- § 226 Abs 3 AktG: gleichwertige Rechte oder Abgeltung für Inhaber von Schuldverschreibungen und Genussrechten. -/
  | p226abs3
  /-- § 232 Abs 2 AktG: Verzicht aller Aktionäre auf §§ 220a bis 220c und § 221a Abs 1 bis 3. -/
  | p232abs2
  /-- Die übrigen Vorschriften der §§ 220 bis 233 AktG. -/
  | uebrige
  deriving DecidableEq, Repr

/-- **§ 96 Abs 2 (Umfang des Verweises):** ‚Soweit im folgenden nichts Abweichendes bestimmt wird, sind die §§ 220 bis 233 AktG sinngemäß anzuwenden.‘ Grundsätzlich `besteht`. Abweichend bestimmt sind die Mehrheit (§ 98 statt § 221 Abs 2 AktG) und Einreichung und Veröffentlichung (§ 97 Abs 1 Satz 3 statt § 221a Abs 1 AktG): `ausgeschlossen`. `offen` (Wortlautfragen): ob die Bereitstellung nach § 221a Abs 2 AktG (heute ‚bereit zu stellen‘ gemäß § 108 Abs 3 bis 5 AktG) und die Auflegung in der Versammlung (§ 221a Abs 5 AktG) die ‚Auflegung zur Einsicht‘ des § 97 Abs 1 Satz 3 ist; ob der Verzicht nach § 232 Abs 2 AktG neben § 100 Abs 1 gilt.
    * @key 10001720/p96/abs2
    * @key 10001720/p97/abs1/satz3 -/
def verweisung96 : ZielAktG96 → Ausgang
  | .p221abs2 | .p221aAbs1 => .ausgeschlossen
  | .p221aAbs2Bereitstellung | .p221aAbs5Auflegung | .p232abs2 => .offen
  | _ => .besteht

/-- **§ 96 Abs 2 mit § 220 Abs 3 Satz 3 AktG (Ende, offener Rahmen):** Die Schlussbilanz muss auf einen ‚höchstens neun Monate vor der Anmeldung der Verschmelzung liegenden Stichtag‘ aufgestellt sein: Die Anmeldung muss spätestens neun Monate nach dem Stichtag einlangen (`UmgrStG.Gesellschaftsrecht.spaetesteAnmeldung`). Ob ein Ende an einem freien Tag verschoben wird, ist strittig (siehe `UmgrStG.Gesellschaftsrecht`): zwischen `Regel.keine` und `Regel.art5` (`Kapitalherabsetzung54.rahmenOffen54`). `offen` ist auch, ob die Tage vom 22. März bis 30. April 2020 mitzählen (§ 2 1. COVID-19-JuBG, `Grundlagen.HemmungFruehjahr2020`); der Rahmen reicht dann bis zum verlängerten Ende.
    * @key 10001720/p96/abs2 -/
def anmeldungEnde96 (k : Fristkalender) (stichtag : KalenderTag) : Ende :=
  let ende := Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (UmgrStG.Gesellschaftsrecht.spaetesteAnmeldung stichtag.val).toTag
  let gehemmt := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .art5 k stichtag.val UmgrStG.Gesellschaftsrecht.spaetesteAnmeldung
  Ende.aus ende.frueh (max ende.spaet gehemmt.spaet)

/-- **§ 96 Abs 2 mit § 220 Abs 3 Satz 3 AktG:** Wahrt die Anmeldung vom Tag `anmeldung` die neun Monate ab dem Stichtag der Schlussbilanz? Notwendige Bedingung der Eintragung (‚müssen‘): rechtzeitig und ohne schwerwiegenden Mangel (OGH RS0117286: fehlende Unterlagen können nachgereicht werden, nur ein schwerwiegender Mangel wie das Fehlen des Verschmelzungsvertrags überhaupt wahrt die Frist nicht), durch den Verweis (`verweisung96 .p220`). Eine Anmeldung vor dem Stichtag: `none`.
    * @key 10001720/p96/abs2 -/
def schlussbilanzFrist96 (k : Fristkalender) (stichtag anmeldung : KalenderTag) (schwerwiegenderMangel : Bool) : Option Ausgang :=
  if anmeldung.val.toTag < stichtag.val.toTag then none
  else some (anwenden73 (verweisung96 .p220)
    (notwendigeBedingung (Wertung.und ((anmeldungEnde96 k stichtag).rechtzeitig anmeldung.val.toTag) (Wertung.ofBool !schwerwiegenderMangel))))

/-- **§ 96 Abs 2 mit § 221 Abs 1 AktG:** Der Verschmelzungsvertrag wird ‚nur wirksam, wenn‘ jede Gesellschaft ihm zustimmt (notwendige Bedingung, Kleene-‚und‘ über die Zustimmungsbeschlüsse, je eine Wertung). Weniger als zwei beteiligte Gesellschaften: `none`.
    * @key 10001720/p96/abs2 -/
def vertragWirksam96 (zustimmungen : List Wertung) : Option Ausgang :=
  if zustimmungen.length < 2 then none
  else some (anwenden73 (verweisung96 .p221abs1) (notwendigeBedingung (zustimmungen.foldr Wertung.und .ja)))

/-- **§ 96 Abs 2 mit § 222 und § 225a Abs 3 Z 4 AktG:** Der Verschmelzungsvertrag bedarf der notariellen Beurkundung (notwendige Bedingung); der Mangel wird mit der Eintragung bei der übernehmenden Gesellschaft geheilt. Beurkundet oder eingetragen: ‚nicht geregelt‘ (erfüllt), sonst `ausgeschlossen`.
    * @key 10001720/p96/abs2 -/
def formVertrag96 (beurkundet eingetragen : Bool) : Ausgang :=
  if eingetragen then anwenden73 (verweisung96 .p225aAbs3) .nichtGeregelt
  else anwenden73 (verweisung96 .p222) (notwendigeBedingung (Wertung.ofBool beurkundet))

/-- Was mit der Verschmelzung auf die übernehmende Gesellschaft übergeht oder sie trifft. -/
inductive Position96 where
  /-- Das Vermögen einschließlich der Schulden (§ 225a Abs 3 Z 1 AktG). -/
  | vermoegenUndSchulden
  /-- Das Erlöschen der übertragenden Gesellschaft (§ 225a Abs 3 Z 2 AktG). -/
  | erloeschenDerUebertragenden
  /-- Ein zugunsten der übertragenden Gesellschaft bestehendes Wiederkaufsrecht (OGH RS0132979). -/
  | wiederkaufsrecht
  /-- Vinkulierte Anteile an einer Kapitalgesellschaft, ohne Zustimmung des Berechtigten (OGH RS0123152). -/
  | vinkulierteAnteile
  /-- Ein Übergang des Versicherungsverhältnisses im Sinn des § 69 VersVG (OGH RS0114787). -/
  | uebergangNach69VersVG
  /-- Das Kündigungsrecht des Erwerbers nach § 70 Abs 2 VersVG (OGH RS0114788). -/
  | kuendigungNach70VersVG
  deriving DecidableEq, Repr

/-- **§ 96 Abs 2 mit § 225a Abs 3 AktG:** Tritt am Tag `tag` die Wirkung ein? Erst ‚mit der Eintragung‘ (OGH RS0060147: die übernehmende Gesellschaft tritt in jeder rechtlichen Hinsicht an die Stelle der übertragenden, die Verschmelzung wird mit Eintragung wirksam); vorher und ohne Eintragung ‚nicht geregelt‘. Ab der Eintragung: Vermögen und Schulden gehen über, die übertragende Gesellschaft erlischt, ein Wiederkaufsrecht (RS0132979) und vinkulierte Anteile ohne Zustimmung des Berechtigten (RS0123152) gehen über, jeweils `besteht`; ein Übergang im Sinn des § 69 VersVG (RS0114787: Gesamt-, nicht Einzelrechtsnachfolge) und das Kündigungsrecht nach § 70 Abs 2 VersVG (RS0114788) `ausgeschlossen`.
    * @key 10001720/p96/abs2 -/
def wirkung96 (eintragung : Option KalenderTag) (tag : KalenderTag) (p : Position96) : Ausgang :=
  match eintragung with
  | none => .nichtGeregelt
  | some e =>
    if tag.val.toTag < e.val.toTag then .nichtGeregelt
    else anwenden73 (verweisung96 .p225aAbs3) (match p with
      | .vermoegenUndSchulden | .erloeschenDerUebertragenden | .wiederkaufsrecht | .vinkulierteAnteile => .besteht
      | .uebergangNach69VersVG | .kuendigungNach70VersVG => .ausgeschlossen)

/-- **§ 96 Abs 2 mit § 226 Abs 1 Satz 1 AktG (Ende, offener Rahmen):** Sechs Monate nach der Eintragung (`Datum.plusMonate`). Die Meldung ist eine Handlung des Gläubigers: zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb wie die Meldefrist des § 55 (`Kapitalherabsetzung54.rahmenOffen54`).
    * @key 10001720/p96/abs2 -/
def meldefristEnde96 (k : Fristkalender) (eintragung : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate eintragung.val 6).toTag

/-- **§ 96 Abs 2 mit § 226 Abs 1 Satz 1 AktG (Gefährdung):** Ob die Gefährdung glaubhaft gemacht ist (Wertung). Weisen die Bilanzen der übertragenden und der übernehmenden Gesellschaften auf einen negativen Verkehrswert hin, ist die Gefährdung evident (OGH RS0117801): `ja`.
    * @key 10001720/p96/abs2 -/
def gefaehrdung96 (glaubhaftGemacht : Wertung) (bilanzenNegativ : Bool) : Wertung :=
  if bilanzenNegativ then .ja else glaubhaftGemacht

/-- **§ 96 Abs 2 mit § 226 Abs 1 Satz 1 AktG (Rechenkern ohne Datumsgrenze):** Ist dem Gläubiger Sicherheit zu leisten? Meldung binnen sechs Monaten ab `fristbeginn` (`meldefristEnde96`) und glaubhaft gemachte Gefährdung (‚nur, wenn‘; `gefaehrdung96`): `besteht`; fehlt eines, `ausgeschlossen`; offen bleibt `offen`. ‚Soweit‘ er Befriedigung verlangen kann, ist keine Sicherheit zu leisten (`ausgeschlossen`; bei Teilansprüchen je Anspruch). Hat er im Insolvenzverfahren ein Recht auf vorzugsweise Befriedigung aus einer gesetzlichen, behördlich überwachten Deckungsmasse, ‚steht‘ ihm das Recht ‚nicht zu‘ (§ 226 Abs 2 AktG): `ausgeschlossen`, über den Verweis (`verweisung96 .p226abs2`). Meldung vor dem Fristbeginn: `none`. Inhaber von Schuldverschreibungen und Genussrechten: `rechteInhaber96` (§ 226 Abs 3 AktG); der Text nimmt sie vom Recht auf Sicherheit nicht aus.
    * @key 10001720/p96/abs2 -/
def sicherheitKern96 (k : Fristkalender) (fristbeginn meldung : KalenderTag) (deckungsmasse : Bool) (gefaehrdung befriedigungVerlangbar : Wertung) :
    Option Ausgang :=
  if meldung.val.toTag < fristbeginn.val.toTag then none
  else if deckungsmasse then some (anwenden73 (verweisung96 .p226abs2) .ausgeschlossen)
  else some (anwenden73 (verweisung96 .p226abs1)
    (ausWertung61 (Wertung.und ((meldefristEnde96 k fristbeginn).rechtzeitig meldung.val.toTag)
      (Wertung.und gefaehrdung (Wertung.nicht befriedigungVerlangbar)))))

/-- **§ 96 Abs 2 mit § 226 Abs 1 Satz 1 AktG:** Sicherheit nach `sicherheitKern96`. Für Eintragungen vor dem 1. Dezember 2022 (§ 262 Abs 44 AktG) laufen die sechs Monate ‚nach der Veröffentlichung der Eintragung‘ (`NOR40119932`); dann ist deren Tag anzugeben, ohne ihn keine Antwort. Seither zählt die Eintragung.
    * @key 10001720/p96/abs2 -/
def sicherheit96 (k : Fristkalender) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (meldung : KalenderTag) (deckungsmasse : Bool)
    (gefaehrdung befriedigungVerlangbar : Wertung) : Option Ausgang :=
  if Datum.lt eintragung.val ⟨2022, 12, 1⟩ then
    veroeffentlichung.bind (fun v => sicherheitKern96 k v meldung deckungsmasse gefaehrdung befriedigungVerlangbar)
  else sicherheitKern96 k eintragung meldung deckungsmasse gefaehrdung befriedigungVerlangbar

/-- **§ 96 Abs 2 mit § 226 Abs 3 AktG:** Den Inhabern von Schuldverschreibungen und Genussrechten ‚sind gleichwertige Rechte zu gewähren oder die Änderung der Rechte oder das Recht selbst angemessen abzugelten‘. Für einen solchen Inhaber `besteht` die Pflicht (über den Verweis `verweisung96 .p226abs3`); für andere Gläubiger sagt Abs 3 nichts. Was gleichwertig oder angemessen ist, rechnet das Modell nicht.
    * @key 10001720/p96/abs2 -/
def rechteInhaber96 (inhaberSchuldverschreibungOderGenussrecht : Bool) : Ausgang :=
  if inhaberSchuldverschreibungOderGenussrecht then anwenden73 (verweisung96 .p226abs3) .besteht else .nichtGeregelt

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht96 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Eine Verschmelzung der Mutter auf ihre 100-%-Tochter (down stream, OGH RS0112744, RS0112745, RS0112786); jedes Merkmal ohne Voreinstellung. -/
structure Downstream96 where
  /-- Wertung: Das übertragene Vermögen der Mutter hat einen positiven Verkehrswert (die Beteiligung an der Tochter außer Betracht). -/
  verkehrswertPositiv : Wertung
  /-- Das Stammkapital der Mutter (in Cent). -/
  stammkapitalMutter : Nat
  /-- Das Stammkapital der Tochter (in Cent). -/
  stammkapitalTochter : Nat
  /-- Wertung: Bei der Mutter ist eine ordentliche Kapitalherabsetzung auf das Niveau der Tochter durchgeführt oder die Befriedigung oder Sicherstellung der Gläubiger in sinngemäßer Anwendung der §§ 54 ff nachgewiesen. -/
  herabsetzungOderGlaeubigerschutz : Wertung
  /-- Wertung: Der Verschmelzungsvertrag legt die Auskehrung der Anteile an die Gesellschafter der Mutter fest. -/
  auskehrungFestgelegt : Wertung
  deriving DecidableEq, Repr

/-- **§ 96 Abs 1 und 2, Verschmelzung down stream (eine Sicht):** Darf sie im Firmenbuch eingetragen werden? Nach dem **Wortlaut** nennen §§ 96 ff keine besonderen Voraussetzungen (‚nicht geregelt‘). Nach der **Rechtsprechung** ist sie zulässig (RS0112745; §§ 81 und 82 sind kein Hindernis, RS0112744), aber mit notwendigen Bedingungen (Kleene-‚und‘): positiver Verkehrswert (RS0112744 Punkt 2, RS0112786), bei höherem Stammkapital der Mutter Kapitalherabsetzung oder Gläubigerschutz (RS0112744 Punkt 3), Auskehrung im Vertrag ‚bei sonstiger Nichtigkeit‘ (RS0112745). Ein Stammkapital null: `none`. Siehe Spannungen.
    * @key 10001720/p96/abs1/z1
    * @key 10001720/p96/abs2 -/
def eintragungDownstreamNach96 (s : Sicht96) (d : Downstream96) : Option Ausgang :=
  if d.stammkapitalMutter = 0 ∨ d.stammkapitalTochter = 0 then none
  else match s with
    | .wortlaut => some .nichtGeregelt
    | .rechtsprechung =>
      let kapital := if d.stammkapitalTochter < d.stammkapitalMutter then d.herabsetzungOderGlaeubigerschutz else .ja
      some (notwendigeBedingung (Wertung.und d.verkehrswertPositiv (Wertung.und kapital d.auskehrungFestgelegt)))

/-- **§ 96, Verschmelzung down stream (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Vertragsaenderung49.beide49`).
    * @key 10001720/p96/abs2 -/
def eintragungDownstream96 (d : Downstream96) : Option Ausgang :=
  match eintragungDownstreamNach96 .wortlaut d, eintragungDownstreamNach96 .rechtsprechung d with
  | some w, some r => some (Vertragsaenderung49.beide49 w r)
  | _, _ => none

/-! ## Unterlagen, Frist und Auskunft (§ 97) -/

/-- Die Unterlagen nach § 221a Abs 2 Z 1 bis 6 AktG. -/
inductive Unterlage97 where
  /-- Z 1: Verschmelzungsvertrag oder Entwurf. -/
  | vertrag
  /-- Z 2: Jahresabschlüsse und Lageberichte der letzten drei Geschäftsjahre (gegebenenfalls Schlussbilanz). -/
  | jahresabschluesse
  /-- Z 3: Zwischenbilanz. -/
  | zwischenbilanz
  /-- Z 4: Verschmelzungsberichte (§ 220a AktG). -/
  | verschmelzungsbericht
  /-- Z 5: Prüfungsberichte (§ 220b AktG). -/
  | pruefungsbericht
  /-- Z 6: Berichte der Aufsichtsräte (§ 220c AktG). -/
  | aufsichtsratsbericht
  deriving DecidableEq, Repr

/-- **§ 97 Abs 1 Satz 1 mit § 221a Abs 2 Z 3 AktG:** Ist eine Zwischenbilanz nötig? Wenn das letzte Geschäftsjahr ‚mehr als sechs Monate vor dem Abschluß des Verschmelzungsvertrages oder der Aufstellung des Entwurfs abgelaufen ist‘. Zurückgerechnet vom Abschluss (OGH RS0116195, 5Ob137/01k: Rückberechnungsfrist; fehlt der entsprechende Tag, gilt der letzte Tag des Monats; `Grundlagen.DatumZurueck.monateZurueck`): nötig, wenn das Geschäftsjahr vor diesem Tag endet. Vorwärts vom Geschäftsjahresende zu rechnen, gäbe am Monatsende ein anderes Ergebnis (31. August mit Ende 28. Februar).
    * @key 10001720/p97/abs1/satz1 -/
def zwischenbilanzNoetig97 (geschaeftsjahrEnde abschluss : KalenderTag) : Bool :=
  decide (geschaeftsjahrEnde.val.toTag < (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck abschluss.val 6).toTag)

/-- **§ 97 Abs 1 Satz 1 (‚unbeschadet von § 100‘):** Die ‚gemäß § 221a Abs. 2 AktG erforderlichen Unterlagen‘: Vertrag und Jahresabschlüsse stets, die Zwischenbilanz, wenn nötig (`zwischenbilanzNoetig97`), Verschmelzungsbericht, Prüfungsbericht und Bericht des Aufsichtsrats nur, wenn sie zu erstatten sind (nach § 100 entfallen sie bei Verzicht oder ohne Verlangen; Eingabe).
    * @key 10001720/p97/abs1/satz1 -/
def erforderlicheUnterlagen97 (zwischenbilanz bericht pruefung aufsichtsrat : Bool) : List Unterlage97 :=
  [.vertrag, .jahresabschluesse] ++ (if zwischenbilanz then [.zwischenbilanz] else []) ++
    (if bericht then [.verschmelzungsbericht] else []) ++ (if pruefung then [.pruefungsbericht] else []) ++
    (if aufsichtsrat then [.aufsichtsratsbericht] else [])

/-- **§ 97 Abs 1 Satz 1:** Ist die Unterlage den Gesellschaftern zu übersenden? Pflicht (‚sind … zu übersenden‘) für jede erforderliche Unterlage (`besteht`, über den Verweis `verweisung96 .p221aAbs2Unterlagen`), sonst ‚nicht geregelt‘. Die Folge einer unterlassenen Übersendung nennt der Satz nicht.
    * @key 10001720/p97/abs1/satz1 -/
def uebersendung97 (erforderlich : List Unterlage97) (u : Unterlage97) : Ausgang :=
  anwenden73 (verweisung96 .p221aAbs2Unterlagen) (if u ∈ erforderlich then .besteht else .nichtGeregelt)

/-- Was neben der Übersendung nach dem AktG zu tun wäre (§ 97 Abs 1 Satz 3). -/
inductive Handlung97 where
  /-- Einreichung des Vertrags bei Gericht (§ 221a Abs 1 AktG). -/
  | einreichung
  /-- Veröffentlichung eines Hinweises darauf (§ 221a Abs 1 AktG). -/
  | veroeffentlichung
  /-- Bereitstellung der Unterlagen gemäß § 108 Abs 3 bis 5 AktG (§ 221a Abs 2 AktG). -/
  | bereitstellung
  /-- Auflegung der Unterlagen in der Versammlung (§ 221a Abs 5 AktG). -/
  | auflegungInDerVersammlung
  deriving DecidableEq, Repr

/-- **§ 97 Abs 1 Satz 3:** Ist die Handlung erforderlich? ‚Die Einreichung der Unterlagen bei dem Gericht und die Veröffentlichung eines Hinweises darauf sowie die Auflegung zur Einsicht sind nicht erforderlich.‘ Einreichung und Veröffentlichung `ausgeschlossen`; Bereitstellung und Auflegung in der Versammlung `offen` (`verweisung96`, Wortlautfrage).
    * @key 10001720/p97/abs1/satz3 -/
def handlung97 : Handlung97 → Ausgang
  | .einreichung | .veroeffentlichung => verweisung96 .p221aAbs1
  | .bereitstellung => verweisung96 .p221aAbs2Bereitstellung
  | .auflegungInDerVersammlung => verweisung96 .p221aAbs5Auflegung

/-- Was ‚zwischen dem Tag der Aufgabe … und der Beschlußfassung muß mindestens ein Zeitraum von 14 Tagen liegen‘ meint (Lesart, keine Voreinstellung). -/
inductive Lesart97 where
  /-- Die Differenz der Tage ist mindestens 14: Beschluss frühestens am 14. Tag nach der Aufgabe (wie `UmgrStG.Gesellschaftsrecht.uebersendungRechtzeitig`). -/
  | differenz
  /-- 14 volle Tage liegen dazwischen: Beschluss frühestens am 15. Tag nach der Aufgabe. -/
  | volleTage
  deriving DecidableEq, Repr

/-- **§ 97 Abs 1 Satz 2 (letzter gesperrter Tag):** Der letzte Tag, an dem nach der Lesart noch nicht beschlossen werden darf. -/
def letzterSperrtag97 (l : Lesart97) (post : KalenderTag) : Tag :=
  post.val.toTag + match l with
    | .differenz => 13
    | .volleTage => 14

/-- **§ 97 Abs 1 Satz 2 (eine Lesart, eine Regel):** Ende der Wartezeit nach der Regel `r`.
    * @key 10001720/p97/abs1/satz2 -/
def wartezeitEndeNach97 (l : Lesart97) (r : Regel) (k : Fristkalender) (post : KalenderTag) : Ende :=
  r.ende k (letzterSperrtag97 l post)

/-- **§ 97 Abs 1 Satz 2 (eine Lesart):** Ist der Beschluss am Tag `beschluss` nach der Wartezeit gefasst? Die 14 Tage sind eine Wartezeit für die Gesellschaft; ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen `Regel.keine` und `Regel.art5` (`Kapitalherabsetzung54.rahmenOffen54`). Ein Beschluss vor der Aufgabe zur Post liegt in der Wartezeit (`nein`).
    * @key 10001720/p97/abs1/satz2 -/
def beschlussRechtzeitigNach97 (l : Lesart97) (k : Fristkalender) (post beschluss : KalenderTag) : Wertung :=
  Wertung.nicht ((Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (letzterSperrtag97 l post)).rechtzeitig beschluss.val.toTag)

/-- **§ 97 Abs 1 Satz 2 (beide Lesarten):** gleich, dann diese Wertung; sonst `offen`. Die Frist ist eine Bedingung des Beschlusses; ihre Folge (Anfechtbarkeit) nennt der Satz nicht.
    * @key 10001720/p97/abs1/satz2 -/
def beschlussRechtzeitig97 (k : Fristkalender) (post beschluss : KalenderTag) : Wertung :=
  let a := beschlussRechtzeitigNach97 .differenz k post beschluss
  let b := beschlussRechtzeitigNach97 .volleTage k post beschluss
  if a = b then a else .offen

/-- **§ 97 Abs 2 Satz 1:** Haben die Geschäftsführer dem Gesellschafter am Tag `tag` Auskunft über eine Angelegenheit der anderen Gesellschaft zu geben? Pflicht ‚auf Verlangen ab dem Zeitpunkt der Einberufung jederzeit‘, wenn die Angelegenheit für die Verschmelzung wesentlich ist (Wertung, `folgeWenn`). Ohne Verlangen, ohne Einberufung oder vor ihr ‚nicht geregelt‘. Ein Ende nennt der Satz nicht (Annahme: auch in der Versammlung, wie § 221a Abs 6 AktG, `verweisung96 .p221aAbs6`).
    * @key 10001720/p97/abs2/satz1 -/
def auskunft97 (verlangt : Bool) (einberufung : Option KalenderTag) (tag : KalenderTag) (wesentlich : Wertung) : Ausgang :=
  match einberufung with
  | none => .nichtGeregelt
  | some e =>
    if !verlangt || decide (tag.val.toTag < e.val.toTag) then .nichtGeregelt
    else anwenden73 (verweisung96 .p221aAbs6) (folgeWenn wesentlich)

/-- **§ 97 Abs 2 Satz 2:** In der Einberufung einer Versammlung über die Verschmelzung ist auf das Auskunftsrecht ausdrücklich hinzuweisen: Pflicht `besteht`, sonst ‚nicht geregelt‘. Eine Folge des fehlenden Hinweises nennt der Satz nicht; das Auskunftsrecht hängt nicht davon ab (keine Eingabe von `auskunft97`).
    * @key 10001720/p97/abs2/satz2 -/
def hinweis97 (einberufungUeberVerschmelzung : Bool) : Ausgang :=
  if einberufungUeberVerschmelzung then .besteht else .nichtGeregelt

/-! ## Beschluss (§ 98) -/

/-- **§ 98 Satz 1:** Der Beschluss ‚bedarf einer Mehrheit von drei Vierteln der abgegebenen Stimmen‘: notwendige Bedingung (‚bedarf‘); ob Enthaltungen abgegebene Stimmen sind, rechnet `Generalversammlung34.angenommen39` in beiden Lesarten. Nicht erreicht `ausgeschlossen`, erreicht ‚nicht geregelt‘.
    * @key 10001720/p98/t1/satz1 -/
def mehrheit98 (ja nein enthaltungen : Nat) : Ausgang :=
  notwendigeBedingung (Generalversammlung34.angenommen39 .dreiViertel ja nein enthaltungen)

/-- **§ 98 Satz 2:** Knüpft der Gesellschaftsvertrag den Beschluss an weitere Erfordernisse, sind sie notwendige Bedingung (Wertung); sonst ‚nicht geregelt‘. Gleich lautend mit § 50 Abs 1 Satz 2: `Vertragsaenderung49.weitereErfordernisse50`.
    * @key 10001720/p98/t1/satz2 -/
def weitere98 (vertragKnuepftAnWeitere : Bool) (weitereErfuellt : Wertung) : Ausgang :=
  Vertragsaenderung49.weitereErfordernisse50 vertragKnuepftAnWeitere weitereErfuellt

/-- **§ 98 Satz 3:** Der Beschluss ‚bedarf der notariellen Beurkundung‘ (notwendige Bedingung): beurkundet ‚nicht geregelt‘, andere Form `ausgeschlossen`; ob ein Notariatsakt über die Erklärungen der Gesellschafter genügt, sagt der Satz nicht (`offen`, wie § 49 Abs 1 nach dem Wortlaut).
    * @key 10001720/p98/t1/satz3 -/
def form98 : Vertragsaenderung49.Beurkundung49 → Ausgang
  | .notarielleBeurkundung => .nichtGeregelt
  | .notariatsakt => .offen
  | .andere => .ausgeschlossen

/-- **§ 98:** Mehrheit, weitere Erfordernisse und Form zusammen (`kombiniere`): `ausgeschlossen`, `offen` oder ‚nicht geregelt‘ (alle Bedingungen erfüllt).
    * @key 10001720/p98/t1/satz1
    * @key 10001720/p98/t1/satz2
    * @key 10001720/p98/t1/satz3 -/
def beschluss98 (ja nein enthaltungen : Nat) (vertragKnuepftAnWeitere : Bool) (weitereErfuellt : Wertung)
    (f : Vertragsaenderung49.Beurkundung49) : Ausgang :=
  kombiniere (mehrheit98 ja nein enthaltungen) (kombiniere (weitere98 vertragKnuepftAnWeitere weitereErfuellt) (form98 f))

/-! ## Zustimmungen (§ 99) -/

/-- **§ 99 Abs 1:** Bedarf der Verschmelzungsbeschluss der übertragenden Gesellschaft der Zustimmung des Gesellschafters, dessen Rechte aus dem Gesellschaftsvertrag beeinträchtigt werden? Erfordernis (‚bedarf‘), wenn die Rechte beeinträchtigt sind (Wertung) und die übernehmende oder neue Gesellschaft keine gleichwertigen Rechte gewährt (‚es sei denn‘, Wertung): ohne Zustimmung `ausgeschlossen`, mit ‚nicht geregelt‘. Bei der übernehmenden Gesellschaft ‚nicht geregelt‘.
    * @key 10001720/p99/abs1 -/
def zustimmungRechte99 (beiDerUebertragenden : Bool) (beeintraechtigt gleichwertigeRechte : Wertung) (zugestimmt : Bool) : Ausgang :=
  if !beiDerUebertragenden || zugestimmt then .nichtGeregelt
  else ausschlussWenn (Wertung.und beeintraechtigt (Wertung.nicht gleichwertigeRechte))

/-- Wem der Gesellschaftsvertrag das Zustimmungsrecht bei der Übertragung von Geschäftsanteilen gibt (§ 99 Abs 2). -/
inductive Berechtigter99 where
  /-- Einem Gesellschafter. -/
  | gesellschafter
  /-- Der Gesellschaft (wie in § 77). -/
  | gesellschaft
  deriving DecidableEq, Repr

/-- Die Sätze des § 77, auf die verwiesen sein könnte. -/
inductive Satz77_99 where
  | satz1
  | satz2
  | satz3
  deriving DecidableEq, Repr

/-- **§ 99 Abs 2 (Umfang des Verweises):** ‚§ 77 erster und zweiter Satz ist sinngemäß anwendbar‘: Satz 1 und 2 `besteht`, Satz 3 ‚nicht geregelt‘.
    * @key 10001720/p99/abs2 -/
def verweisung77_99 : Satz77_99 → Ausgang
  | .satz1 | .satz2 => .besteht
  | .satz3 => .nichtGeregelt

/-- **§ 99 Abs 2 mit § 77 Satz 1:** Kann das Gericht die verweigerte Zustimmung ersetzen? `Geschaeftsanteile75.gestattung77` in der gewählten Sicht, sinngemäß (die Zustimmung des Gesellschafters an Stelle der der Gesellschaft), durch den Verweis. `none` wie dort.
    * @key 10001720/p99/abs2 -/
def ersetzung99 (s : Geschaeftsanteile75.Sicht77) (a : Geschaeftsanteile75.Antrag77) : Option Ausgang :=
  (Geschaeftsanteile75.gestattung77 s a).map (anwenden73 (verweisung77_99 .satz1))

/-- **§ 99 Abs 2 mit § 77 Satz 2:** Das Gericht hat vor der Entscheidung die Geschäftsführer zu hören (`Geschaeftsanteile75.anhoerung77`), durch den Verweis.
    * @key 10001720/p99/abs2 -/
def anhoerung99 (ueberErsetzungZuEntscheiden : Bool) : Ausgang :=
  anwenden73 (verweisung77_99 .satz2) (Geschaeftsanteile75.anhoerung77 ueberErsetzungZuEntscheiden)

/-- **§ 99 Abs 2:** Bedarf der Beschluss der Zustimmung? Hat ein Gesellschafter das Zustimmungsrecht, ‚so bedarf der Verschmelzungsbeschluß der Zustimmung dieses Gesellschafters‘: erteilt oder vom Gericht ersetzt (`ersetzung99` = `besteht`) ‚nicht geregelt‘, Ersetzung `offen` `offen`, sonst `ausgeschlossen`. Ob ein Zustimmungsrecht der Gesellschaft erfasst ist, sagt der Text nicht (‚dieses Gesellschafters‘ setzt einen Gesellschafter voraus, der Verweis auf § 77 die Gesellschaft): `offen`. Ohne Zustimmungsrecht ‚nicht geregelt‘.
    * @key 10001720/p99/abs2 -/
def zustimmungVinkulierung99 (b : Option Berechtigter99) (zugestimmt : Bool) (ersetzung : Ausgang) : Ausgang :=
  match b with
  | none => .nichtGeregelt
  | some .gesellschaft => .offen
  | some .gesellschafter =>
    if zugestimmt || ersetzung = .besteht then .nichtGeregelt
    else if ersetzung = .offen then .offen else .ausgeschlossen

/-- Eine Mehrheit als Bruch der abgegebenen Stimmen. -/
structure Quote99 where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- **§ 99 Abs 3 (Mehrheit erreicht):** Wenigstens eine Ja-Stimme und Ja-Stimmen mindestens im Bruch der abgegebenen; beide Lesarten zu den Enthaltungen (wie `Generalversammlung34.angenommen39`).
    * @key 10001720/p99/abs3 -/
def erreicht99 (q : Quote99) (ja nein enthaltungen : Nat) : Wertung :=
  let x := decide (0 < ja) && decide (q.zaehler * (ja + nein) ≤ q.nenner * ja)
  let y := decide (0 < ja) && decide (q.zaehler * (ja + nein + enthaltungen) ≤ q.nenner * ja)
  if x = y then Wertung.ofBool x else .offen

/-- **§ 99 Abs 3:** Verlangt der Vertrag für einen Beschlussgegenstand, der nach dem Gesetz ‚nur einer Mehrheit von drei Viertel … oder einer geringeren Mehrheit‘ bedarf, eine höhere Mehrheit, ‚so bedarf auch der Verschmelzungsbeschluß dieser Gesellschaft derselben Mehrheit, es sei denn‘, die Rechte der Minderheit werden im Vertrag der übernehmenden oder neuen Gesellschaft gewahrt (Wertung). Notwendige Bedingung: Mehrheit erreicht oder Rechte gewahrt (Kleene-‚oder‘). Nicht erfasst: ‚nicht geregelt‘. Ein Nenner null oder ein Zähler über dem Nenner: `none`. Bei mehreren Gegenständen gilt jeder (Annahme; der Aufrufer führt sie mit `kombiniere` zusammen).
    * @key 10001720/p99/abs3 -/
def mehrheit99 (gesetzlich vertraglich : Quote99) (minderheitGewahrt : Wertung) (ja nein enthaltungen : Nat) : Option Ausgang :=
  if gesetzlich.nenner = 0 ∨ vertraglich.nenner = 0 ∨ gesetzlich.nenner < gesetzlich.zaehler ∨ vertraglich.nenner < vertraglich.zaehler then none
  else if gesetzlich.zaehler * 4 ≤ gesetzlich.nenner * 3 ∧ gesetzlich.zaehler * vertraglich.nenner < vertraglich.zaehler * gesetzlich.nenner then
    some (notwendigeBedingung (Wertung.oder (erreicht99 vertraglich ja nein enthaltungen) minderheitGewahrt))
  else some .nichtGeregelt

/-- **§ 99 Abs 4:** Sind die Anteile der übertragenden Gesellschaft frei übertragbar und macht der Vertrag der übernehmenden oder neuen Gesellschaft die Übertragung von Voraussetzungen abhängig, bedarf der Beschluss der Zustimmung ‚aller Gesellschafter der übertragenden Gesellschaft‘: ohne alle `ausgeschlossen`, mit allen ‚nicht geregelt‘. Kein Gesellschafter oder mehr Zustimmende als Gesellschafter: `none`.
    * @key 10001720/p99/abs4 -/
def zustimmungAbs4_99 (freiUebertragbar beschraenktBeiDerUebernehmenden : Bool) (gesellschafter zustimmende : Nat) : Option Ausgang :=
  if gesellschafter = 0 ∨ gesellschafter < zustimmende then none
  else some (if freiUebertragbar && beschraenktBeiDerUebernehmenden && decide (zustimmende < gesellschafter) then .ausgeschlossen
    else .nichtGeregelt)

/-- Eine beteiligte Gesellschaft für § 99 Abs 5. -/
structure Beteiligte99 where
  /-- Summe der bar zu leistenden Stammeinlagen (in Cent). -/
  barEinlagen : Nat
  /-- Darauf eingezahlt (in Cent). -/
  eingezahlt : Nat
  /-- Zahl der Gesellschafter. -/
  gesellschafter : Nat
  /-- Zahl der Gesellschafter, die zustimmen. -/
  zustimmende : Nat
  deriving DecidableEq, Repr

/-- **§ 99 Abs 5:** Sind bei einer beteiligten Gesellschaft die bar zu leistenden Stammeinlagen nicht vollständig eingezahlt, bedarf der Beschluss ‚der Zustimmung aller Gesellschafter der übrigen Gesellschaften‘. `ausgeschlossen`, wenn bei einer Gesellschaft, für die eine andere offene Einlagen hat, nicht alle zustimmen; sonst ‚nicht geregelt‘. Weniger als zwei Gesellschaften, eine ohne Gesellschafter, mehr Zustimmende als Gesellschafter oder mehr eingezahlt als geschuldet: `none`.
    * @key 10001720/p99/abs5 -/
def zustimmungAbs5_99 (l : List Beteiligte99) : Option Ausgang :=
  if l.length < 2 ∨ l.any (fun b => b.gesellschafter = 0 ∨ b.gesellschafter < b.zustimmende ∨ b.barEinlagen < b.eingezahlt) then none
  else
    let offen : Beteiligte99 → Bool := fun b => decide (b.eingezahlt < b.barEinlagen)
    let n := (l.filter offen).length
    some (if l.any (fun b => decide (0 < n - (if offen b then 1 else 0)) && decide (b.zustimmende < b.gesellschafter)) then .ausgeschlossen
      else .nichtGeregelt)

/-- Die Form einer Zustimmung außerhalb der Generalversammlung (§ 99 Abs 6). -/
inductive Form99 where
  | gerichtlichBeglaubigt
  | notariellBeglaubigt
  | andere
  deriving DecidableEq, Repr

/-- **§ 99 Abs 6 Satz 2 (Ende, offener Rahmen):** Drei Monate nach der Beschlussfassung (`Datum.plusMonate`). Der Zugang ist eine Handlung des Gesellschafters: zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb (`Kapitalherabsetzung54.rahmenOffen54`).
    * @key 10001720/p99/abs6/satz2 -/
def zustimmungsfristEnde99 (k : Fristkalender) (beschluss : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate beschluss.val 3).toTag

/-- **§ 99 Abs 6:** Ist die außerhalb der Generalversammlung erteilte Zustimmung wirksam? Befugnis (Satz 1, ‚kann‘) mit notwendigen Bedingungen (Satz 2, ‚muß‘): gerichtlich oder notariell beglaubigt unterfertigt und der übernehmenden Gesellschaft ‚spätestens innerhalb einer Frist von drei Monaten‘ zugegangen (`zustimmungsfristEnde99`; ein Zugang vor der Beschlussfassung ist ‚spätestens‘ rechtzeitig). Kleene-‚und‘: `besteht`, `ausgeschlossen` oder `offen`. Ob die Aufnahme oder Beifügung des Verschmelzungsvertrags Bedingung der Wirksamkeit ist, sagt der Text nicht: fehlt sie, höchstens `offen`.
    * @key 10001720/p99/abs6/satz1
    * @key 10001720/p99/abs6/satz2 -/
def zustimmungAusserhalb99 (k : Fristkalender) (f : Form99) (vertragAufgenommen : Bool) (beschluss zugang : KalenderTag) : Ausgang :=
  let w := Wertung.und (Wertung.ofBool (f != .andere)) ((zustimmungsfristEnde99 k beschluss).rechtzeitig zugang.val.toTag)
  let w' := if vertragAufgenommen then w else Wertung.und w .offen
  ausWertung61 w'

/-! ## Bericht und Prüfung (§ 100) -/

/-- Wie verzichtet wird (§ 100 Abs 1). -/
inductive Verzichtsform100 where
  | schriftlich
  | inDerNiederschrift
  | andere
  deriving DecidableEq, Repr

/-- Was ‚alle Gesellschafter‘ in § 100 Abs 1 meint (Lesart, keine Voreinstellung). -/
inductive Lesart100 where
  /-- Alle Gesellschafter der Gesellschaft, deren Bericht entfallen soll. -/
  | jeGesellschaft
  /-- Alle Gesellschafter aller beteiligten Gesellschaften (wie § 232 Abs 2 AktG). -/
  | alleBeteiligten
  deriving DecidableEq, Repr

/-- Die Zahlen zum Verzicht. -/
structure Verzicht100 where
  /-- Gesellschafter der Gesellschaft. -/
  gesellschafterDieser : Nat
  /-- Davon verzichtend. -/
  verzichtendeDieser : Nat
  /-- Gesellschafter aller beteiligten Gesellschaften (einschließlich dieser). -/
  gesellschafterAlle : Nat
  /-- Davon verzichtend (einschließlich dieser). -/
  verzichtendeAlle : Nat
  deriving DecidableEq, Repr

/-- **§ 100 Abs 1 (eine Lesart):** Entfällt der Bericht (über den Verweis `verweisung96 .p220a`)? Ohne wirksamen Verzicht `besteht` die Pflicht nach § 220a AktG; bei Verzicht aller in der Form (‚schriftlich oder in der Niederschrift‘) ist er ‚nicht erforderlich‘ (`ausgeschlossen`). Unmögliche Zahlen (keine Gesellschafter, mehr Verzichtende als Gesellschafter, nicht mehr Gesellschafter aller Gesellschaften als dieser, mehr Verzichtende dieser als aller): `none`.
    * @key 10001720/p100/abs1 -/
def berichtNach100 (l : Lesart100) (f : Verzichtsform100) (v : Verzicht100) : Option Ausgang :=
  if v.gesellschafterDieser = 0 ∨ v.gesellschafterDieser < v.verzichtendeDieser ∨ v.gesellschafterAlle < v.verzichtendeAlle
      ∨ v.gesellschafterAlle ≤ v.gesellschafterDieser ∨ v.verzichtendeAlle < v.verzichtendeDieser
      ∨ v.gesellschafterAlle - v.gesellschafterDieser < v.verzichtendeAlle - v.verzichtendeDieser then none
  else
    let alle := match l with
      | .jeGesellschaft => v.verzichtendeDieser = v.gesellschafterDieser
      | .alleBeteiligten => v.verzichtendeAlle = v.gesellschafterAlle
    some (anwenden73 (verweisung96 .p220a) (if f != .andere && alle then .ausgeschlossen else .besteht))

/-- **§ 100 Abs 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key 10001720/p100/abs1 -/
def bericht100 (f : Verzichtsform100) (v : Verzicht100) : Option Ausgang :=
  match berichtNach100 .jeGesellschaft f v, berichtNach100 .alleBeteiligten f v with
  | some a, some b => some (Vertragsaenderung49.beide49 a b)
  | _, _ => none

/-- **§ 100 Abs 1 (Aufsichtsrat):** Die Prüfung durch den Aufsichtsrat nach § 220c AktG ‚gegebenenfalls‘: nur wenn ein Aufsichtsrat besteht (sonst ‚nicht geregelt‘); entfällt wie der Bericht (`bericht100`), über den Verweis `verweisung96 .p220c`.
    * @key 10001720/p100/abs1 -/
def pruefungDurchAufsichtsrat100 (aufsichtsrat : Bool) (f : Verzichtsform100) (v : Verzicht100) : Option Ausgang :=
  if aufsichtsrat then (bericht100 f v).map (anwenden73 (verweisung96 .p220c)) else
    (bericht100 f v).map fun _ => .nichtGeregelt

/-- Ob § 100 Abs 2 Satz 1 die Prüfung nach § 220b AktG abschließend regelt (Lesart, keine Voreinstellung). -/
inductive LesartPruefung100 where
  /-- Geprüft wird nur auf Verlangen; ohne Verlangen weicht § 100 Abs 2 von § 220b ab (§ 96 Abs 2: ‚soweit … nichts Abweichendes‘). -/
  | nurAufVerlangen
  /-- § 100 Abs 2 gibt nur ein zusätzliches Recht; § 220b gilt über § 96 Abs 2 stets. -/
  | stetsNach220b
  deriving DecidableEq, Repr

/-- **§ 100 Abs 2 Satz 1 (eine Lesart):** Ist der Vertrag zu prüfen? Auf Verlangen eines Gesellschafters dieser Gesellschaft `besteht` (über den Verweis `verweisung96 .p220b`). Ohne Verlangen: nach `nurAufVerlangen` `ausgeschlossen` (abweichend bestimmt), nach `stetsNach220b` `besteht`.
    * @key 10001720/p100/abs2/satz1 -/
def pruefungNach100 (l : LesartPruefung100) (verlangt : Bool) : Ausgang :=
  anwenden73 (verweisung96 .p220b) (if verlangt then .besteht else match l with
    | .nurAufVerlangen => .ausgeschlossen
    | .stetsNach220b => .besteht)

/-- **§ 100 Abs 2 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key 10001720/p100/abs2/satz1 -/
def pruefung100 (verlangt : Bool) : Ausgang :=
  Vertragsaenderung49.beide49 (pruefungNach100 .nurAufVerlangen verlangt) (pruefungNach100 .stetsNach220b verlangt)

/-- Wer den Prüfer bestellt. -/
inductive Bestellender100 where
  /-- Der Aufsichtsrat (§ 220b Abs 2 Satz 1 AktG). -/
  | aufsichtsrat
  /-- Das Gericht auf Antrag der Geschäftsführer (§ 100 Abs 2 Satz 2). -/
  | gerichtAufAntragDerGeschaeftsfuehrer
  deriving DecidableEq, Repr

/-- **§ 100 Abs 2 Satz 2:** ‚Ist kein Aufsichtsrat bestellt, so bestellt das Gericht den Prüfer auf Antrag der Geschäftsführer‘; sonst der Aufsichtsrat nach § 220b Abs 2 Satz 1 AktG.
    * @key 10001720/p100/abs2/satz2 -/
def bestellung100 (aufsichtsratBestellt : Bool) : Bestellender100 :=
  if aufsichtsratBestellt then .aufsichtsrat else .gerichtAufAntragDerGeschaeftsfuehrer

/-- **§ 100 Abs 2 Satz 3:** ‚Die Kosten trägt die Gesellschaft‘: Pflicht der Gesellschaft `besteht`, wenn auf Verlangen geprüft wird, sonst ‚nicht geregelt‘.
    * @key 10001720/p100/abs2/satz3 -/
def kosten100 (pruefungAufVerlangen : Bool) : Ausgang :=
  if pruefungAufVerlangen then .besteht else .nichtGeregelt

/-- **§ 100 Abs 2 Satz 4 und 5:** Der Widerspruch, mit dem der Gesellschafter in der Versammlung gerechnet wird. Hat er erklärt, dass seinem Verlangen auf Prüfung nicht entsprochen wurde, ‚gilt‘ das ‚auch als Widerspruch‘: wie ein Widerspruch nach der Beschlussfassung (Annahme: ‚anläßlich der Beschlußfassung zur Niederschrift‘). Sonst bleibt der übrige Widerspruch.
    * @key 10001720/p100/abs2/satz4
    * @key 10001720/p100/abs2/satz5 -/
def widerspruch100 (verlangenNichtEntsprochen erklaertZurNiederschrift : Bool) (sonst : Beschlussanfechtung41.Widerspruch41) :
    Beschlussanfechtung41.Widerspruch41 :=
  if verlangenNichtEntsprochen && erklaertZurNiederschrift then .nachDerBeschlussfassung else sonst

/-- **§ 100 Abs 2 Satz 5 mit § 41 Abs 2:** Ist der in der Versammlung erschienene Gesellschafter zur Anfechtung des Verschmelzungsbeschlusses berechtigt? `Beschlussanfechtung41.klageberechtigt41` mit dem Widerspruch nach `widerspruch100`.
    * @key 10001720/p100/abs2/satz5 -/
def klageberechtigt100 (s : Beschlussanfechtung41.Sicht41) (verlangenNichtEntsprochen erklaertZurNiederschrift : Bool)
    (sonst : Beschlussanfechtung41.Widerspruch41) : Option Ausgang :=
  Beschlussanfechtung41.klageberechtigt41 s .generalversammlung
    (.erschienenerGesellschafter (widerspruch100 verlangenNichtEntsprochen erklaertZurNiederschrift sonst))

/-! ## Kapitalerhöhung zur Durchführung (§ 101) -/

/-- Die Vorschriften über die Kapitalerhöhung, die § 101 nennt oder nicht nennt. -/
inductive Vorschrift101 where
  | uebernahmserklaerung
  | p52abs1
  | p52abs2
  | p52abs3
  | p52abs4
  | p52abs5
  | p52abs6
  | p53abs1
  | p53abs2
  deriving DecidableEq, Repr

/-- Was ‚§ 53 Abs. 2 Z 1‘ heute meint; § 53 Abs 2 hat keine Ziffern mehr (Lesart, keine Voreinstellung). -/
inductive Lesart101 where
  /-- Der ganze heutige Abs 2 (Beilage der Übernahmserklärungen, der frühere Inhalt der Z 1). -/
  | ganzerAbsatz
  /-- Der Verweis geht ins Leere; § 53 Abs 2 bleibt anwendbar. -/
  | insLeere
  deriving DecidableEq, Repr

/-- **§ 101 (eine Lesart):** Erhöht die übernehmende Gesellschaft ‚zur Durchführung der Verschmelzung‘ das Stammkapital, ‚entfällt die Übernahmserklärung‘ und ‚§ 52 Abs. 2 bis 5 und § 53 Abs. 2 Z 1 sind nicht anwendbar‘: `ausgeschlossen`; § 52 Abs 1 und 6 und § 53 Abs 1 nennt § 101 nicht (‚nicht geregelt‘), § 53 Abs 2 nach der Lesart. Ohne Erhöhung zur Durchführung ‚nicht geregelt‘.
    * @key 10001720/p101/t1 -/
def anwendbarNach101 (l : Lesart101) (zurDurchfuehrung : Bool) (v : Vorschrift101) : Ausgang :=
  if !zurDurchfuehrung then .nichtGeregelt
  else match v with
    | .uebernahmserklaerung | .p52abs2 | .p52abs3 | .p52abs4 | .p52abs5 => .ausgeschlossen
    | .p52abs1 | .p52abs6 | .p53abs1 => .nichtGeregelt
    | .p53abs2 => match l with
      | .ganzerAbsatz => .ausgeschlossen
      | .insLeere => .nichtGeregelt

/-- **§ 101 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key 10001720/p101/t1 -/
def anwendbar101 (zurDurchfuehrung : Bool) (v : Vorschrift101) : Ausgang :=
  Vertragsaenderung49.beide49 (anwendbarNach101 .ganzerAbsatz zurDurchfuehrung v) (anwendbarNach101 .insLeere zurDurchfuehrung v)

/-- **§ 101 (Wirkung auf eine Vorschrift):** Ist sie `ausgeschlossen` (‚nicht anwendbar‘), folgt aus ihr nichts (‚nicht geregelt‘); ist es `offen`, bleibt ein Ergebnis ‚nicht geregelt‘, sonst `offen`; sonst gilt ihr Ergebnis.
    * Keine Stelle des Gesetzes; Baustein für § 101. -/
def sperre101 (anwendbar ziel : Ausgang) : Ausgang :=
  match anwendbar with
  | .ausgeschlossen => .nichtGeregelt
  | .offen => if ziel = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => ziel

/-- **§ 101 mit § 52 Abs 3:** Vorrecht der bisherigen Gesellschafter: `Kapitalerhoehung52.vorrecht52`, bei der Erhöhung zur Durchführung nicht anwendbar. `none` wie dort.
    * @key 10001720/p101/t1 -/
def vorrecht101 (zurDurchfuehrung : Bool) (k : Fristkalender) (anderweitigFestgesetzt : Bool) (beschluss ausuebung : Datum)
    (eigene summe erhoehung begehrt : Nat) : Option Ausgang :=
  (Kapitalerhoehung52.vorrecht52 k anderweitigFestgesetzt beschluss ausuebung eigene summe erhoehung begehrt).map
    (sperre101 (anwendbar101 zurDurchfuehrung .p52abs3))

/-- **§ 101 mit § 52 Abs 4:** Form der Übernahmserklärung: `Kapitalerhoehung52.formUebernahme52`, bei der Erhöhung zur Durchführung nicht anwendbar (die Erklärung entfällt).
    * @key 10001720/p101/t1 -/
def formUebernahme101 (zurDurchfuehrung : Bool) (f : Gesellschaftsvertrag4.Form4) : Ausgang :=
  sperre101 (anwendbar101 zurDurchfuehrung .p52abs4) (Kapitalerhoehung52.formUebernahme52 f)

/-! ## Sätze -/

/-- **§ 96 Abs 1:** Aufnahme mit einer übertragenden Gesellschaft, Neugründung mit zweien; eine einzige auf eine neue ist keine der Arten (‚nicht geregelt‘); andere Rechtsformen ‚nicht geregelt‘; keine übertragende `none`. Ist die Verschmelzung möglich, ist die Abwicklung ausgeschlossen. -/
theorem art96_beispiele :
    art96 .bestehendeGesellschaft 1 = some .aufnahme ∧ art96 .neueGesellschaft 2 = some .neugruendung ∧
    art96 .neueGesellschaft 1 = some .keineDerArten ∧ art96 .bestehendeGesellschaft 0 = none ∧
    verschmelzbar96 true .bestehendeGesellschaft 2 = some .besteht ∧ verschmelzbar96 true .neueGesellschaft 1 = some .nichtGeregelt ∧
    verschmelzbar96 false .bestehendeGesellschaft 1 = some .nichtGeregelt ∧ verschmelzbar96 true .neueGesellschaft 0 = none ∧
    abwicklung96 .besteht = .ausgeschlossen ∧ abwicklung96 .nichtGeregelt = .nichtGeregelt := by decide

/-- **§ 96 Abs 2, Umfang des Verweises (für alle Ziele; entfaltet `verweisung96`, bindet den Umfang für den Mutationstest):** Ausgeschlossen sind genau § 221 Abs 2 AktG (§ 98) und § 221a Abs 1 AktG (§ 97 Abs 1 Satz 3); offen genau die Bereitstellung, die Auflegung in der Versammlung und der Verzicht nach § 232 Abs 2 AktG; alles andere gilt sinngemäß. -/
theorem verweisung96_umfang (z : ZielAktG96) :
    (verweisung96 z = .ausgeschlossen ↔ z = .p221abs2 ∨ z = .p221aAbs1) ∧
    (verweisung96 z = .offen ↔ z = .p221aAbs2Bereitstellung ∨ z = .p221aAbs5Auflegung ∨ z = .p232abs2) ∧
    verweisung96 z ≠ .nichtGeregelt := by
  cases z <;> decide

/-- **§ 96 Abs 2 mit § 220 Abs 3 AktG, Fristende auf einem Feiertag:** Stichtag 8. 3. 2026; die neun Monate enden rechnerisch am Feiertag 8. 12. 2026, nach Art 5 EuFrÜb am 9. 12. Anmeldung am 8. 12. rechtzeitig, am 9. 12. `offen`, am 10. 12. zu spät; mit schwerwiegendem Mangel nie (RS0117286); am Stichtag selbst rechtzeitig, vor dem Stichtag `none`. **Abweichung von `UmgrStG.Gesellschaftsrecht`:** Dort ist die Anmeldung am 9. 12. verspätet (keine Verschiebung). -/
theorem schlussbilanz96_feiertag :
    anmeldungEnde96 (argKalender .offen) (kt 2026 3 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2026 3 8) (kt 2026 12 8) false = some .nichtGeregelt ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2026 3 8) (kt 2026 12 9) false = some .offen ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2026 3 8) (kt 2026 12 10) false = some .ausgeschlossen ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2026 3 8) (kt 2026 12 8) true = some .ausgeschlossen ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2026 3 8) (kt 2026 3 7) false = none ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2026 3 8) (kt 2026 3 8) false = some .nichtGeregelt ∧
    UmgrStG.Gesellschaftsrecht.fristGewahrt ⟨2026, 3, 8⟩ ⟨⟨2026, 12, 8⟩, false⟩ = .ja ∧
    UmgrStG.Gesellschaftsrecht.fristGewahrt ⟨2026, 3, 8⟩ ⟨⟨2026, 12, 9⟩, false⟩ = .nein := by
  decide +kernel

/-- **§ 96 Abs 2 mit § 220 Abs 3 AktG im Frühjahr 2020 (§ 2 1. COVID-19-JuBG):** Stichtag 30. 6. 2019: Anmeldung am 30. 3. 2020 rechtzeitig, vom 31. 3. bis Montag, 11. 5. 2020, `offen`, am 12. 5. zu spät. -/
theorem schlussbilanz96_fruehjahr_2020 :
    schlussbilanzFrist96 (argKalender .offen) (kt 2019 6 30) (kt 2020 3 30) false = some .nichtGeregelt ∧ schlussbilanzFrist96 (argKalender .offen) (kt 2019 6 30) (kt 2020 3 31) false = some .offen ∧
    schlussbilanzFrist96 (argKalender .offen) (kt 2019 6 30) (kt 2020 5 11) false = some .offen ∧ schlussbilanzFrist96 (argKalender .offen) (kt 2019 6 30) (kt 2020 5 12) false = some .ausgeschlossen := by
  decide +kernel

/-- **§ 96 Abs 2 mit §§ 221, 222 und 225a AktG:** Zustimmung beider Gesellschaften erfüllt die Bedingung, eine fehlende schließt aus, eine offene bleibt offen, eine einzige Gesellschaft `none`. Ohne Beurkundung ausgeschlossen, mit Eintragung geheilt. -/
theorem vertrag96_beispiele :
    vertragWirksam96 [.ja, .ja] = some .nichtGeregelt ∧ vertragWirksam96 [.ja, .nein] = some .ausgeschlossen ∧
    vertragWirksam96 [.ja, .offen, .ja] = some .offen ∧ vertragWirksam96 [.ja] = none ∧
    formVertrag96 true false = .nichtGeregelt ∧ formVertrag96 false false = .ausgeschlossen ∧
    formVertrag96 false true = .nichtGeregelt := by decide

/-- **§ 96 Abs 2 mit § 225a Abs 3 AktG:** Eintragung am 9. 12. 2026: am 8. 12. keine Wirkung, ab dem 9. 12. gehen Vermögen, Wiederkaufsrecht und vinkulierte Anteile über und die übertragende Gesellschaft erlischt; § 69 und § 70 Abs 2 VersVG sind ausgeschlossen. Ohne Eintragung keine Wirkung. Rechtssätze: siehe `wirkung96`. -/
theorem wirkung96_beispiele :
    wirkung96 (some (kt 2026 12 9)) (kt 2026 12 8) .vermoegenUndSchulden = .nichtGeregelt ∧
    wirkung96 (some (kt 2026 12 9)) (kt 2026 12 9) .vermoegenUndSchulden = .besteht ∧
    wirkung96 (some (kt 2026 12 9)) (kt 2026 12 9) .erloeschenDerUebertragenden = .besteht ∧
    wirkung96 (some (kt 2026 12 9)) (kt 2027 1 4) .wiederkaufsrecht = .besteht ∧
    wirkung96 (some (kt 2026 12 9)) (kt 2026 12 9) .vinkulierteAnteile = .besteht ∧
    wirkung96 (some (kt 2026 12 9)) (kt 2026 12 9) .uebergangNach69VersVG = .ausgeschlossen ∧
    wirkung96 (some (kt 2026 12 9)) (kt 2026 12 9) .kuendigungNach70VersVG = .ausgeschlossen ∧
    wirkung96 none (kt 2026 12 9) .vermoegenUndSchulden = .nichtGeregelt := by decide +kernel

/-- **§ 96 Abs 2 mit § 226 Abs 1 AktG, Feiertag und Samstag:** Eintragung am 8. 6. 2026: Die sechs Monate enden am Feiertag 8. 12., in beiden Rahmen am 9. 12.; Meldung am 9. 12. mit glaubhafter Gefährdung: Sicherheit; am 10. 12. ausgeschlossen. Ohne Gefährdung ausgeschlossen, bei negativen Bilanzen evident (`gefaehrdung96`). Kann der Gläubiger Befriedigung verlangen, ausgeschlossen (‚soweit sie nicht‘). Für Eintragungen vor dem 1. Dezember 2022 zählt die Veröffentlichung (Eintragung 1. 6. 2022, Veröffentlichung 1. 7.: Meldung am 2. 1. 2023 noch rechtzeitig), ohne ihren Tag keine Antwort. Eintragung am 5. 6. 2026 (Ende am Samstag, 5. 12.): Meldung am 7. 12. `offen`. Meldung am Tag der Eintragung rechtzeitig, vor ihr `none`. Gläubiger mit Vorrecht aus einer Deckungsmasse (§ 226 Abs 2 AktG): ausgeschlossen. Inhaber von Schuldverschreibungen oder Genussrechten: Pflicht nach § 226 Abs 3 AktG. -/
theorem sicherheit96_beispiele :
    meldefristEnde96 (argKalender .offen) (kt 2026 6 8) = .am (tagNr 2026 12 9) ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .ja .nein = some .besteht ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 10) false .ja .nein = some .ausgeschlossen ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .nein .nein = some .ausgeschlossen ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false (gefaehrdung96 .nein true) .nein = some .besteht ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .ja .ja = some .ausgeschlossen ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .ja .offen = some .offen ∧
    meldefristEnde96 (argKalender .offen) (kt 2026 6 5) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 5) none (kt 2026 12 7) false .ja .nein = some .offen ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 5) none (kt 2026 12 8) false .ja .nein = some .ausgeschlossen ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 6 8) false .ja .nein = some .besteht ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 6 7) false .ja .nein = none ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) true .ja .nein = some .ausgeschlossen ∧
    sicherheit96 (argKalender .offen) (kt 2026 6 8) none (kt 2026 6 7) true .ja .nein = none ∧
    rechteInhaber96 true = .besteht ∧ sicherheit96 (argKalender .offen) (kt 2022 6 1) (some (kt 2022 7 1)) (kt 2023 1 2) false .ja .nein = some .besteht ∧
    sicherheit96 (argKalender .offen) (kt 2022 6 1) (some (kt 2022 7 1)) (kt 2023 1 3) false .ja .nein = some .ausgeschlossen ∧
    sicherheit96 (argKalender .offen) (kt 2022 6 1) none (kt 2022 12 30) false .ja .nein = none ∧
    sicherheit96 (argKalender .offen) (kt 2022 11 30) none (kt 2022 12 30) false .ja .nein = none ∧
    sicherheit96 (argKalender .offen) (kt 2022 12 1) none (kt 2022 12 30) false .ja .nein = some .besteht ∧
    rechteInhaber96 false = .nichtGeregelt := by
  decide +kernel

/-- **Spannung (RS0112744, RS0112745, RS0112786):** Mutter mit 100 000 Euro auf Tochter mit 35 000 Euro Stammkapital, positiver Verkehrswert, Auskehrung festgelegt, aber keine Kapitalherabsetzung und kein Gläubigerschutz: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen, zusammen `offen`. Mit Gläubigerschutz in beiden Sichten erfüllt. Ohne Auskehrung oder ohne positiven Verkehrswert ausgeschlossen; ist die Mutter nicht höher ausgestattet, zählt die Herabsetzung nicht. Ein Stammkapital null `none`. -/
theorem downstream96_wortlaut_und_rechtsprechung :
    eintragungDownstreamNach96 .wortlaut ⟨.ja, 10000000, 3500000, .nein, .ja⟩ = some .nichtGeregelt ∧
    eintragungDownstreamNach96 .rechtsprechung ⟨.ja, 10000000, 3500000, .nein, .ja⟩ = some .ausgeschlossen ∧
    eintragungDownstream96 ⟨.ja, 10000000, 3500000, .nein, .ja⟩ = some .offen ∧
    eintragungDownstream96 ⟨.ja, 10000000, 3500000, .ja, .ja⟩ = some .nichtGeregelt ∧
    eintragungDownstreamNach96 .rechtsprechung ⟨.ja, 10000000, 3500000, .ja, .nein⟩ = some .ausgeschlossen ∧
    eintragungDownstreamNach96 .rechtsprechung ⟨.nein, 10000000, 3500000, .ja, .ja⟩ = some .ausgeschlossen ∧
    eintragungDownstreamNach96 .rechtsprechung ⟨.ja, 3500000, 3500000, .nein, .ja⟩ = some .nichtGeregelt ∧
    eintragungDownstreamNach96 .rechtsprechung ⟨.offen, 3500000, 3500000, .nein, .ja⟩ = some .offen ∧
    eintragungDownstreamNach96 .rechtsprechung ⟨.ja, 10000000, 1, .ja, .ja⟩ = some .nichtGeregelt ∧
    eintragungDownstream96 ⟨.ja, 0, 3500000, .ja, .ja⟩ = none ∧ eintragungDownstream96 ⟨.ja, 10000000, 0, .ja, .ja⟩ = none := by decide

/-- **§ 97 Abs 1 Satz 1 und 3:** Geschäftsjahr bis 31. 12. 2025, Vertrag am 1. 7. 2026: Zwischenbilanz nötig, am 30. 6. 2026 nicht. Ohne Bericht und Prüfung nur Vertrag und Jahresabschlüsse; den Bericht zu übersenden ist dann ‚nicht geregelt‘. Einreichung und Veröffentlichung nicht erforderlich, Bereitstellung und Auflegung `offen`. -/
theorem unterlagen97_beispiele :
    zwischenbilanzNoetig97 (kt 2025 12 31) (kt 2026 7 1) = true ∧ zwischenbilanzNoetig97 (kt 2025 12 31) (kt 2026 6 30) = false ∧
    zwischenbilanzNoetig97 (kt 2026 2 28) (kt 2026 8 31) = false ∧ zwischenbilanzNoetig97 (kt 2026 2 27) (kt 2026 8 31) = true ∧
    erforderlicheUnterlagen97 false false false false = [.vertrag, .jahresabschluesse] ∧
    erforderlicheUnterlagen97 true true false true = [.vertrag, .jahresabschluesse, .zwischenbilanz, .verschmelzungsbericht, .aufsichtsratsbericht] ∧
    erforderlicheUnterlagen97 false false true false = [.vertrag, .jahresabschluesse, .pruefungsbericht] ∧
    uebersendung97 (erforderlicheUnterlagen97 false false false false) .vertrag = .besteht ∧
    uebersendung97 (erforderlicheUnterlagen97 false false false false) .verschmelzungsbericht = .nichtGeregelt ∧
    handlung97 .einreichung = .ausgeschlossen ∧ handlung97 .veroeffentlichung = .ausgeschlossen ∧
    handlung97 .bereitstellung = .offen ∧ handlung97 .auflegungInDerVersammlung = .offen := by decide +kernel

/-- **§ 97 Abs 1 Satz 2, Samstag:** Aufgabe zur Post am Samstag, 21. 11. 2026. Nach der Differenz endet die Wartezeit am 4. 12., nach vollen Tagen am Samstag, 5. 12. (nach Art 5 EuFrÜb am Montag, 7. 12.): Beschluss am 4. 12. zu früh, am 5. bis 7. 12. `offen`, am 8. 12. rechtzeitig; am Tag der Aufgabe und davor zu früh. -/
theorem frist97_samstag :
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 21) (kt 2026 12 4) = .nein ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 21) (kt 2026 12 5) = .offen ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 21) (kt 2026 12 7) = .offen ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 21) (kt 2026 12 8) = .ja ∧
    beschlussRechtzeitigNach97 .differenz (argKalender .offen) (kt 2026 11 21) (kt 2026 12 5) = .ja ∧
    beschlussRechtzeitigNach97 .volleTage (argKalender .offen) (kt 2026 11 21) (kt 2026 12 5) = .nein ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 21) (kt 2026 11 21) = .nein ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 21) (kt 2026 11 20) = .nein := by decide +kernel

/-- **§ 97 Abs 1 Satz 2, Feiertag:** Aufgabe am 24. 11. 2026. Nach vollen Tagen endet die Wartezeit am Feiertag 8. 12. (nach Art 5 EuFrÜb am 9. 12.): Beschluss am 8. 12. nach der Differenz rechtzeitig, nach vollen Tagen zu früh, zusammen `offen`; am 9. 12. `offen`, am 10. 12. rechtzeitig. Aufgabe am Dienstag, 1. 12. 2026 (Ende an einem Werktag): nach vollen Tagen Beschluss am 16. 12., nach der Differenz schon am 15. 12. -/
theorem frist97_feiertag :
    wartezeitEndeNach97 .volleTage .art5 (argKalender .offen) (kt 2026 11 24) = .am (tagNr 2026 12 9) ∧
    beschlussRechtzeitigNach97 .differenz (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) = .ja ∧
    beschlussRechtzeitigNach97 .volleTage (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) = .nein ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) = .offen ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 9) = .offen ∧
    beschlussRechtzeitig97 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) = .ja ∧
    beschlussRechtzeitigNach97 .volleTage (argKalender .offen) (kt 2026 12 1) (kt 2026 12 16) = .ja ∧
    beschlussRechtzeitigNach97 .volleTage (argKalender .offen) (kt 2026 12 1) (kt 2026 12 15) = .nein ∧
    beschlussRechtzeitigNach97 .differenz (argKalender .offen) (kt 2026 12 1) (kt 2026 12 15) = .ja := by decide +kernel

/-- **Abgleich mit `UmgrStG.Gesellschaftsrecht` (§ 97 Abs 1 Satz 2, für alle Tage und Kalender):** Die Lesart der Differenz ohne Verschiebung rechnet genau wie `uebersendungRechtzeitig`. -/
theorem frist97_wie_umgrstg (k : Fristkalender) (post beschluss : KalenderTag) :
    Wertung.nicht ((wartezeitEndeNach97 .differenz .keine k post).rechtzeitig beschluss.val.toTag)
      = Wertung.ofBool (UmgrStG.Gesellschaftsrecht.uebersendungRechtzeitig post.val beschluss.val) := by
  unfold wartezeitEndeNach97
  rw [Grundlagen.Fristende.ende_keine]
  simp only [Ende.rechtzeitig, letzterSperrtag97, UmgrStG.Gesellschaftsrecht.uebersendungRechtzeitig]
  by_cases h : beschluss.val.toTag ≤ post.val.toTag + 13
  · have h2 : ¬ (post.val.toTag + 14 ≤ beschluss.val.toTag) := by omega
    simp [h, h2, Wertung.ofBool, Wertung.nicht]
  · have h2 : post.val.toTag + 14 ≤ beschluss.val.toTag := by omega
    simp [h, h2, Wertung.ofBool, Wertung.nicht]

/-- **§ 97 Abs 2:** Einberufung am 1. 12. 2026: Auskunft über eine wesentliche Angelegenheit auf Verlangen ab dem 1. 12., nicht am 30. 11.; ohne Verlangen oder Einberufung ‚nicht geregelt‘; offene Wesentlichkeit `offen`. Hinweis in der Einberufung Pflicht. -/
theorem auskunft97_beispiele :
    auskunft97 true (some (kt 2026 12 1)) (kt 2026 12 1) .ja = .besteht ∧
    auskunft97 true (some (kt 2026 12 1)) (kt 2026 11 30) .ja = .nichtGeregelt ∧
    auskunft97 false (some (kt 2026 12 1)) (kt 2026 12 2) .ja = .nichtGeregelt ∧
    auskunft97 true none (kt 2026 12 2) .ja = .nichtGeregelt ∧
    auskunft97 true (some (kt 2026 12 1)) (kt 2026 12 2) .offen = .offen ∧
    auskunft97 true (some (kt 2026 12 1)) (kt 2026 12 2) .nein = .nichtGeregelt ∧
    hinweis97 true = .besteht ∧ hinweis97 false = .nichtGeregelt := by decide +kernel

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 98 Satz 1 mit § 50 Abs 1, für alle Zahlen):** Die Mehrheit rechnet wie die einer Vertragsänderung ohne besondere Bestimmung. -/
theorem mehrheit98_wie_50 (ja nein e : Nat) :
    mehrheit98 ja nein e = Vertragsaenderung49.mehrheit50 .sonstige none ja nein e := by
  simp [mehrheit98, Vertragsaenderung49.mehrheit50, Vertragsaenderung49.mehrheitErreicht50,
    Vertragsaenderung49.erforderlicheMehrheitNach50]

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 98 Satz 3 mit § 49 Abs 1 Satz 2, für alle Formen):** Die Form rechnet wie die einer Vertragsänderung nach dem Wortlaut. -/
theorem form98_wie_49 (f : Vertragsaenderung49.Beurkundung49) (a b : Bool) :
    form98 f = Vertragsaenderung49.formBeschlussNach49 .wortlaut f a b := by
  cases f <;> rfl

/-- **Abgleich mit `UmgrStG.Gesellschaftsrecht` (§ 98 Satz 1, ohne Enthaltungen, für alle Zahlen mit wenigstens einer Ja-Stimme):** Die Mehrheit verfehlt genau dann, wenn `beschlussGmbH` sie verfehlt. Auch ohne jede Stimme stimmen beide überein: kein Beschluss (in `beschlussGmbH` seit f6bf60c7 berichtigt). § 221 Abs 2 AktG (Grundkapital) gilt nicht. -/
theorem mehrheit98_und_umgrstg (ja nein : Nat) (h : 0 < ja) :
    (mehrheit98 ja nein 0 = .ausgeschlossen ↔
      UmgrStG.Gesellschaftsrecht.beschlussGmbH ja nein true = .gesetzlicheMehrheitVerfehlt) ∧
    mehrheit98 0 0 0 = .ausgeschlossen ∧ UmgrStG.Gesellschaftsrecht.beschlussGmbH 0 0 true = .gesetzlicheMehrheitVerfehlt ∧
    verweisung96 .p221abs2 = .ausgeschlossen := by
  refine ⟨?_, by decide, by decide, rfl⟩
  have hj : decide (0 < ja) = true := by simp [h]
  have h0 : ja ≠ 0 := by omega
  by_cases hm : 3 * (ja + nein) ≤ 4 * ja
  · have h2 : ¬ ((ja + nein) * 3 > ja * 4) := by omega
    simp [mehrheit98, Generalversammlung34.angenommen39, Generalversammlung34.angenommenNach39, Gesellschafter.angenommen,
      notwendigeBedingung, Wertung.ofBool, UmgrStG.Gesellschaftsrecht.beschlussGmbH, hj, hm, h2, h0]
  · have h2 : (ja + nein) * 3 > ja * 4 := by omega
    simp [mehrheit98, Generalversammlung34.angenommen39, Generalversammlung34.angenommenNach39, Gesellschafter.angenommen,
      notwendigeBedingung, Wertung.ofBool, UmgrStG.Gesellschaftsrecht.beschlussGmbH, hj, hm, h2, h0]

/-- **§ 98:** 3 Ja, 1 Nein: erfüllt; 2 Ja, 1 Nein: ausgeschlossen; mit einer Enthaltung je nach Lesart `offen`; andere Form ausgeschlossen, Notariatsakt `offen`; weiteres Erfordernis nicht erfüllt ausgeschlossen. -/
theorem beschluss98_beispiele :
    beschluss98 3 1 0 false .ja .notarielleBeurkundung = .nichtGeregelt ∧
    beschluss98 2 1 0 false .ja .notarielleBeurkundung = .ausgeschlossen ∧
    beschluss98 3 1 1 false .ja .notarielleBeurkundung = .offen ∧
    beschluss98 3 1 0 false .ja .andere = .ausgeschlossen ∧
    beschluss98 3 1 0 false .ja .notariatsakt = .offen ∧
    beschluss98 3 1 0 true .nein .notarielleBeurkundung = .ausgeschlossen ∧
    beschluss98 3 1 0 true .ja .notarielleBeurkundung = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 99 Abs 1 und § 50 Abs 4):** Beeinträchtigte Rechte ohne Zustimmung: nach beiden ausgeschlossen. **Abweichung:** Gewährt die übernehmende Gesellschaft gleichwertige Rechte, braucht § 99 Abs 1 keine Zustimmung, § 50 Abs 4 für die Verkürzung schon. Bei der übernehmenden Gesellschaft und mit Zustimmung ‚nicht geregelt‘. -/
theorem zustimmungRechte99_und_50 :
    zustimmungRechte99 true .ja .nein false = .ausgeschlossen ∧
    Vertragsaenderung49.zustimmung50 .rechteverkuerzung 3 2 1 0 = some .ausgeschlossen ∧
    zustimmungRechte99 true .ja .ja false = .nichtGeregelt ∧
    zustimmungRechte99 true .ja .offen false = .offen ∧
    zustimmungRechte99 false .ja .nein false = .nichtGeregelt ∧
    zustimmungRechte99 true .ja .nein true = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Geschaeftsanteile75` (§ 99 Abs 2 mit § 77 Satz 1, für alle Anträge und Sichten):** Die Ersetzung rechnet wie die Gestattung nach § 77. -/
theorem ersetzung99_wie_77 (s : Geschaeftsanteile75.Sicht77) (a : Geschaeftsanteile75.Antrag77) :
    ersetzung99 s a = Geschaeftsanteile75.gestattung77 s a := by
  unfold ersetzung99
  cases Geschaeftsanteile75.gestattung77 s a with
  | none => rfl
  | some v => cases v <;> rfl

/-- **§ 99 Abs 2:** Der Gesellschafter mit Zustimmungsrecht stimmt nicht zu: ausgeschlossen, mit gerichtlicher Ersetzung (Musterantrag) erfüllt, offene Ersetzung `offen`; ein Zustimmungsrecht der Gesellschaft `offen`; ohne Zustimmungsrecht ‚nicht geregelt‘. Anhörung nach § 77 Satz 2; § 77 Satz 3 nicht verwiesen. -/
theorem vinkulierung99_beispiele :
    ersetzung99 .wortlaut Geschaeftsanteile75.musterAntrag77 = some .besteht ∧
    zustimmungVinkulierung99 (some .gesellschafter) false .besteht = .nichtGeregelt ∧
    zustimmungVinkulierung99 (some .gesellschafter) false .nichtGeregelt = .ausgeschlossen ∧
    zustimmungVinkulierung99 (some .gesellschafter) false .offen = .offen ∧
    zustimmungVinkulierung99 (some .gesellschafter) true .nichtGeregelt = .nichtGeregelt ∧
    zustimmungVinkulierung99 (some .gesellschaft) false .nichtGeregelt = .offen ∧
    zustimmungVinkulierung99 none false .nichtGeregelt = .nichtGeregelt ∧
    anhoerung99 true = .besteht ∧ anhoerung99 false = .nichtGeregelt ∧
    verweisung77_99 .satz3 = .nichtGeregelt := by decide

/-- **§ 99 Abs 3:** Gesetz drei Viertel, Vertrag neun Zehntel: 9 zu 1 erreicht; 8 zu 2 ausgeschlossen, außer die Minderheit ist bei der übernehmenden Gesellschaft gewahrt; offen gewahrt `offen`; mit einer Enthaltung je nach Lesart `offen`. Gesetz vier Fünftel (mehr als drei Viertel), Einstimmigkeit nach dem Gesetz oder keine höhere Mehrheit im Vertrag: ‚nicht geregelt‘. Gesetz die Hälfte, Vertrag drei Viertel: eine einzige Ja-Stimme erreicht, keine Stimme nicht. Nenner null `none`. -/
theorem mehrheit99_beispiele :
    mehrheit99 ⟨3, 4⟩ ⟨9, 10⟩ .nein 9 1 0 = some .nichtGeregelt ∧
    mehrheit99 ⟨3, 4⟩ ⟨9, 10⟩ .nein 8 2 0 = some .ausgeschlossen ∧
    mehrheit99 ⟨3, 4⟩ ⟨9, 10⟩ .ja 8 2 0 = some .nichtGeregelt ∧
    mehrheit99 ⟨3, 4⟩ ⟨9, 10⟩ .offen 8 2 0 = some .offen ∧
    mehrheit99 ⟨3, 4⟩ ⟨9, 10⟩ .nein 9 1 1 = some .offen ∧
    mehrheit99 ⟨1, 1⟩ ⟨1, 1⟩ .nein 8 2 0 = some .nichtGeregelt ∧
    mehrheit99 ⟨1, 2⟩ ⟨3, 4⟩ .nein 2 1 0 = some .ausgeschlossen ∧
    mehrheit99 ⟨3, 4⟩ ⟨3, 4⟩ .nein 2 1 0 = some .nichtGeregelt ∧
    mehrheit99 ⟨1, 2⟩ ⟨3, 4⟩ .nein 1 0 0 = some .nichtGeregelt ∧ mehrheit99 ⟨1, 2⟩ ⟨3, 4⟩ .nein 0 0 0 = some .ausgeschlossen ∧
    mehrheit99 ⟨4, 5⟩ ⟨9, 10⟩ .nein 8 2 0 = some .nichtGeregelt ∧
    mehrheit99 ⟨3, 0⟩ ⟨9, 10⟩ .nein 9 1 0 = none ∧ mehrheit99 ⟨3, 4⟩ ⟨11, 10⟩ .nein 9 1 0 = none := by decide

/-- **§ 99 Abs 4 und 5:** Frei übertragbar, bei der übernehmenden beschränkt: zwei von drei ausgeschlossen, alle drei erfüllt. Abs 5: Hat die erste Gesellschaft offene Bareinlagen, müssen alle drei Gesellschafter der zweiten zustimmen; die erste braucht keine Zustimmung aller, wenn sonst niemand offen hat; haben beide offen, brauchen beide alle. Unmögliche Eingaben `none`. -/
theorem abs4_abs5_99_beispiele :
    zustimmungAbs4_99 true true 3 2 = some .ausgeschlossen ∧ zustimmungAbs4_99 true true 3 3 = some .nichtGeregelt ∧
    zustimmungAbs4_99 false true 3 2 = some .nichtGeregelt ∧ zustimmungAbs4_99 true false 3 2 = some .nichtGeregelt ∧
    zustimmungAbs4_99 true true 0 0 = none ∧ zustimmungAbs4_99 true true 3 4 = none ∧
    zustimmungAbs5_99 [⟨1000000, 500000, 2, 2⟩, ⟨1000000, 1000000, 3, 2⟩] = some .ausgeschlossen ∧
    zustimmungAbs5_99 [⟨1000000, 500000, 2, 1⟩, ⟨1000000, 1000000, 3, 3⟩] = some .nichtGeregelt ∧
    zustimmungAbs5_99 [⟨1000000, 500000, 2, 1⟩, ⟨1000000, 500000, 3, 3⟩] = some .ausgeschlossen ∧
    zustimmungAbs5_99 [⟨1000000, 1000000, 2, 1⟩, ⟨1000000, 1000000, 3, 1⟩] = some .nichtGeregelt ∧
    zustimmungAbs5_99 [⟨1000000, 500000, 1, 1⟩, ⟨1000000, 1000000, 1, 1⟩] = some .nichtGeregelt ∧
    zustimmungAbs5_99 [⟨1000000, 500000, 2, 2⟩] = none ∧
    zustimmungAbs5_99 [⟨1000000, 1000001, 2, 2⟩, ⟨1000000, 1000000, 3, 3⟩] = none := by decide

/-- **§ 99 Abs 6, Feiertag und Samstag:** Beschluss am 8. 9. 2026: Die drei Monate enden am Feiertag 8. 12., in beiden Rahmen am 9. 12.; Zugang am 9. 12. notariell beglaubigt wirksam, am 10. 12. nicht, am Tag des Beschlusses und davor wirksam; ohne Beglaubigung ausgeschlossen; ohne Vertrag `offen`. Beschluss am 5. 9. 2026 (Ende am Samstag, 5. 12.): Zugang am 5. 12. wirksam, am 7. 12. `offen`, am 8. 12. nicht. -/
theorem zustimmung99_fristen :
    zustimmungsfristEnde99 (argKalender .offen) (kt 2026 9 8) = .am (tagNr 2026 12 9) ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt true (kt 2026 9 8) (kt 2026 12 9) = .besteht ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt true (kt 2026 9 8) (kt 2026 12 10) = .ausgeschlossen ∧
    zustimmungAusserhalb99 (argKalender .offen) .gerichtlichBeglaubigt true (kt 2026 9 8) (kt 2026 9 1) = .besteht ∧
    zustimmungAusserhalb99 (argKalender .offen) .gerichtlichBeglaubigt true (kt 2026 9 8) (kt 2026 9 8) = .besteht ∧
    zustimmungAusserhalb99 (argKalender .offen) .andere true (kt 2026 9 8) (kt 2026 12 9) = .ausgeschlossen ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt false (kt 2026 9 8) (kt 2026 12 9) = .offen ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt false (kt 2026 9 8) (kt 2026 12 10) = .ausgeschlossen ∧
    zustimmungsfristEnde99 (argKalender .offen) (kt 2026 9 5) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt true (kt 2026 9 5) (kt 2026 12 5) = .besteht ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt true (kt 2026 9 5) (kt 2026 12 7) = .offen ∧
    zustimmungAusserhalb99 (argKalender .offen) .notariellBeglaubigt true (kt 2026 9 5) (kt 2026 12 8) = .ausgeschlossen := by
  decide +kernel

/-- **§ 100 Abs 1, Lesarten:** Beide Gesellschafter dieser Gesellschaft verzichten schriftlich, von fünf aller Gesellschaften drei: Nach `jeGesellschaft` entfällt der Bericht, nach `alleBeteiligten` (§ 232 Abs 2 AktG) nicht, zusammen `offen`. Verzichten alle, entfällt er; mündlich nicht. Ohne Aufsichtsrat ist dessen Prüfung ‚nicht geregelt‘. Unmögliche Zahlen `none`. -/
theorem bericht100_lesarten :
    berichtNach100 .jeGesellschaft .schriftlich ⟨2, 2, 5, 3⟩ = some .ausgeschlossen ∧
    berichtNach100 .alleBeteiligten .schriftlich ⟨2, 2, 5, 3⟩ = some .besteht ∧
    bericht100 .schriftlich ⟨2, 2, 5, 3⟩ = some .offen ∧
    bericht100 .inDerNiederschrift ⟨2, 2, 5, 5⟩ = some .ausgeschlossen ∧
    bericht100 .andere ⟨2, 2, 5, 5⟩ = some .besteht ∧
    bericht100 .schriftlich ⟨2, 1, 5, 4⟩ = some .besteht ∧
    pruefungDurchAufsichtsrat100 true .schriftlich ⟨2, 2, 5, 3⟩ = some .offen ∧
    pruefungDurchAufsichtsrat100 false .schriftlich ⟨2, 2, 5, 3⟩ = some .nichtGeregelt ∧
    bericht100 .schriftlich ⟨2, 3, 5, 3⟩ = none ∧ bericht100 .schriftlich ⟨0, 0, 5, 3⟩ = none ∧
    bericht100 .schriftlich ⟨2, 0, 5, 4⟩ = none ∧ bericht100 .schriftlich ⟨2, 2, 2, 2⟩ = none ∧
    bericht100 .schriftlich ⟨2, 1, 5, 1⟩ = some .besteht := by decide

/-- **§ 100 Abs 2:** Auf Verlangen ist zu prüfen; ohne Verlangen je nach Lesart ausgeschlossen oder nach § 220b AktG geboten (`offen`). Ohne Aufsichtsrat bestellt das Gericht. Kosten bei Prüfung auf Verlangen. Die Erklärung zur Niederschrift gilt als Widerspruch: klageberechtigt ohne sonstigen Widerspruch, auch nach der Rechtsprechung; ohne Erklärung nicht. -/
theorem pruefung100_beispiele :
    pruefung100 true = .besteht ∧ pruefung100 false = .offen ∧
    pruefungNach100 .nurAufVerlangen false = .ausgeschlossen ∧ pruefungNach100 .stetsNach220b false = .besteht ∧
    bestellung100 false = .gerichtAufAntragDerGeschaeftsfuehrer ∧ bestellung100 true = .aufsichtsrat ∧
    kosten100 true = .besteht ∧ kosten100 false = .nichtGeregelt ∧
    klageberechtigt100 .rechtsprechung true true .keiner = some .besteht ∧
    klageberechtigt100 .rechtsprechung true false .keiner = some .nichtGeregelt ∧
    klageberechtigt100 .rechtsprechung false true .keiner = some .nichtGeregelt ∧
    klageberechtigt100 .rechtsprechung true true .nachDemSchluss = some .besteht ∧
    klageberechtigt100 .rechtsprechung false false .nachDemSchluss = some .nichtGeregelt := by decide

/-- **§ 101, Lesarten (für alle Eingaben):** Die Lesarten weichen genau bei § 53 Abs 2 in einer Erhöhung zur Durchführung ab. -/
theorem lesarten101_abweichung (zurDurchfuehrung : Bool) (v : Vorschrift101) :
    (anwendbarNach101 .ganzerAbsatz zurDurchfuehrung v ≠ anwendbarNach101 .insLeere zurDurchfuehrung v ↔
      zurDurchfuehrung = true ∧ v = .p53abs2) := by
  cases zurDurchfuehrung <;> cases v <;> decide

/-- **§ 101, Wirkung auf eine Vorschrift (`sperre101`):** Nicht anwendbar: aus ihr folgt nichts; offen: ein Ergebnis bleibt `offen`, ‚nicht geregelt‘ bleibt; sonst ihr Ergebnis. -/
theorem sperre101_beispiele :
    sperre101 .ausgeschlossen .besteht = .nichtGeregelt ∧ sperre101 .offen .besteht = .offen ∧
    sperre101 .offen .ausgeschlossen = .offen ∧ sperre101 .offen .nichtGeregelt = .nichtGeregelt ∧
    sperre101 .nichtGeregelt .ausgeschlossen = .ausgeschlossen ∧ sperre101 .besteht .offen = .offen := by decide

/-- **Abgleich mit `GmbHG.Kapitalerhoehung52` (§ 101 und § 52 Abs 3, für alle Eingaben):** Ohne Erhöhung zur Durchführung der Verschmelzung rechnet das Vorrecht wie § 52 Abs 3. -/
theorem vorrecht101_wie_52 (k : Fristkalender) (a : Bool) (b u : Datum) (e s er bg : Nat) :
    vorrecht101 false k a b u e s er bg = Kapitalerhoehung52.vorrecht52 k a b u e s er bg := by
  unfold vorrecht101
  cases Kapitalerhoehung52.vorrecht52 k a b u e s er bg with
  | none => rfl
  | some v => cases v <;> rfl

/-- **§ 101:** Bei der Erhöhung zur Durchführung entfällt das Vorrecht (sonst besteht es) und die Form der Übernahmserklärung (sonst ausgeschlossen ohne Notariatsakt); § 53 Abs 2 `offen`, § 52 Abs 1 ‚nicht geregelt‘, die Übernahmserklärung ausgeschlossen. -/
theorem kapitalerhoehung101_beispiele :
    vorrecht101 true (argKalender .offen) false ⟨2026, 9, 8⟩ ⟨2026, 9, 20⟩ 4 10 10 4 = some .nichtGeregelt ∧
    vorrecht101 false (argKalender .offen) false ⟨2026, 9, 8⟩ ⟨2026, 9, 20⟩ 4 10 10 4 = some .besteht ∧
    formUebernahme101 true .andereForm = .nichtGeregelt ∧ formUebernahme101 false .andereForm = .ausgeschlossen ∧
    anwendbar101 true .p53abs2 = .offen ∧ anwendbar101 true .p52abs1 = .nichtGeregelt ∧
    anwendbar101 true .uebernahmserklaerung = .ausgeschlossen ∧ anwendbar101 false .p52abs3 = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.GmbHG.Verschmelzung96
