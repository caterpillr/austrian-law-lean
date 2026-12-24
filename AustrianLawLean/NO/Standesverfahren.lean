import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NO.Disziplinar
import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Verfahren wegen Standespflichtverletzungen (§§ 157, 159, 161 bis 170 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 157 (`NOR40015836`), § 159 (`NOR40190362`), § 161 (`NOR40271314`), § 162 (`NOR40190363`), § 163 (`NOR40015842`), § 164 (`NOR40156016`), § 165 (`NOR40154380`), § 166 (`NOR40015845`), § 167 (`NOR40156017`), § 168 (`NOR40203020`), § 169 (`NOR40156018`), § 170 (`NOR40114745`)

Zitate:
* **§ 157 NO:**
  * § 157 Abs 1: „Liegen einem Beschuldigten Disziplinarvergehen und Ordnungswidrigkeiten zur Last, die miteinander im Zusammenhang stehen, so obliegt auch die Ahndung der Ordnungswidrigkeiten dem Disziplinargericht, das, soweit im § 158 Abs. 4 nicht anderes bestimmt ist, für Disziplinarvergehen und Ordnungswidrigkeiten nur eine Disziplinarstrafe auszusprechen hat.“
  * § 157 Abs 2: „Die örtliche Zuständigkeit des Disziplinargerichtes und der Notariatskammer richtet sich nach dem Amtssitz des beschuldigten Notars oder dem Dienstort des beschuldigten Notariatskandidaten zum Zeitpunkt der Einleitung des Verfahrens.“
* **§ 159 NO:**
  * § 159 Abs 1 Satz 1: „Die Strafe ist nach der Größe der Pflichtverletzung und der Größe des verursachten oder bevorstehenden Schadens zu bemessen.“
  * § 159 Abs 1 Satz 2: „Namentlich ist auf deren Vorsätzlichkeit, das Maß der Fahrlässigkeit, auf den Einfluß, welchen die Pflichtverletzung auf die Kraft der aufgenommenen Notariatsurkunden und die fernere Vertrauenswürdigkeit des Notars zu üben geeignet ist, und auf den Umstand Rücksicht zu nehmen, ob der Notar bereits mit geringeren Strafen erfolglos belegt worden sei.“
  * § 159 Abs 2: „Die Geldbußen fließen dem Notariatskollegium zu, dem der Verurteilte zum Zeitpunkt der Einleitung des Verfahrens angehört hat.“
  * § 159 Abs 3 Satz 1: „In den Fällen einer rechtskräftigen Verurteilung wegen eines Verstoßes gegen eine Bestimmung, die der Verhinderung oder Bekämpfung der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) dient, hat die Notariatskammer Art und Wesen des Verstoßes, die Identität des Notars und die über diesen verhängte Disziplinar- oder Ordnungsstrafe unverzüglich und allgemein zugänglich auf der Website der Österreichischen Notariatskammer bekanntzumachen und diese Veröffentlichung für einen Zeitraum von zumindest fünf Jahren bereitzustellen.“
  * § 159 Abs 3 Satz 2: „Die Bekanntmachung der Identität des Notars hat zu unterbleiben, wenn die Notariatskammer nach einer fallbezogenen Prüfung zum Ergebnis gelangt, dass eine solche Veröffentlichung unverhältnismäßig wäre.“
  * § 159 Abs 3 Satz 3: „Diesfalls hat eine Bekanntmachung in anonymisierter Form unter sinngemäßer Anwendung des § 15 Abs. 4 OGH-Gesetz zu erfolgen, soweit sich nicht auch eine solche anonymisierte Veröffentlichung wegen der Geringfügigkeit der verhängten Disziplinarstrafe als unverhältnismäßig erweisen würde.“
* **§ 161 NO:**
  * § 161 Abs 1: „Eine gegen einen Notar oder Notariatskandidaten erhobene Beschuldigung einer Standespflichtverletzung oder ein sich ergebender hinreichender Verdacht ist dem Beschuldigten ohne Verzug bekanntzugeben.“
  * § 161 Abs 2: „Die Notariatskammer hat Beschluß zu fassen, ob ein Verfahren eingeleitet wird.“
  * § 161 Abs 3 Satz 1: „Faßt die Notariatskammer einen Einleitungsbeschluß, so hat sie aus der Notarengruppe einen Untersuchungskommissär zu bestellen.“
  * § 161 Abs 3 Satz 2: „Ein Notar, bei dem ein im § 164 Abs. 1 Z 1 und 2 genannter Grund vorliegt, darf nicht zum Untersuchungskommissär bestellt werden.“
  * § 161 Abs 4: „In einfachen Fällen kann sie ohne Bestellung eines Untersuchungskommissärs sogleich eine mündliche Verhandlung anberaumen oder eine Strafverfügung (§ 166) erlassen.“
  * § 161 Abs 5: „Zur Gewährleistung der Effektivität der in den Fällen eines Verstoßes gegen die Bestimmungen zu Verhinderung oder der Bekämpfung der Geldwäscherei oder der Terrorismusfinanzierung oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung gesetzten Maßnahmen und verhängten Disziplinarstrafen hat die Notariatskammer mit anderen für diese Belange zuständigen inländischen Behörden bei der Wahrnehmung ihrer Befugnisse eng zusammenzuarbeiten, sofern dies mit den Besonderheiten des Berufs des Notars vereinbar ist; unter denselben Voraussetzungen hat auch in Fällen mit grenzüberschreitendem Bezug tunlichst eine Koordinierung der Maßnahmen mit den im Ausland zuständigen Behörden zu erfolgen.“
* **§ 162 NO:**
  * § 162 Abs 1 Satz 1: „Der Untersuchungskommissär hat alle zur vollständigen Aufklärung des Sachverhaltes erforderlichen Umstände von Amts wegen zu erheben.“
  * § 162 Abs 1 Satz 2: „Zu diesem Zweck kann er insbesondere den Beschuldigten und Zeugen laden und vernehmen, Sachverständige beiziehen sowie Beweisgegenstände in Augenschein nehmen.“
  * § 162 Abs 1 Satz 3: „Die Weigerung des Beschuldigten, einer Ladung Folge zu leisten oder sich zu den Beschuldigungspunkten zu äußern, hat auf das Verfahren keinen Einfluß.“
  * § 162 Abs 1 Satz 4: „Stößt der Untersuchungskommissär im Rahmen seiner Tätigkeit auf Tatsachen, die mit Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) zusammenhängen, so gilt insoweit § 36c Abs. 1 sinngemäß.“
  * § 162 Abs 2 Satz 1: „Der Untersuchungskommissär hat, wenn es dem Untersuchungszweck nicht widerspricht, den Beschuldigten von seinen Erhebungen zeitgerecht im Voraus zu informieren und ihm binnen angemessener Frist Gelegenheit zur Stellungnahme zu geben.“
  * § 162 Abs 2 Satz 2: „Andernfalls ist der Beschuldigte umgehend im Nachhinein zu informieren, sobald es der Erhebungszweck gestattet.“
  * § 162 Abs 3 Satz 1: „Auf Vernehmungen sind die Vorschriften der Strafprozeßordnung sinngemäß anzuwenden.“
  * § 162 Abs 3 Satz 2: „Bei Vorliegen einer schriftlichen Stellungnahme kann von der Vernehmung einer Person Abstand genommen werden; der Beschuldigte kann jedoch seine Vernehmung verlangen.“
  * § 162 Abs 4 Satz 1: „Soweit es zur Sicherung des Verfahrenszwecks oder wegen der Bedeutung und Eigenart der Sache notwendig oder zweckmäßig ist, kann der Untersuchungskommissär zur Durchführung von Vernehmungen oder anderen Erhebungen die jeweils zuständige Staatsanwaltschaft um Rechtshilfe ersuchen.“
  * § 162 Abs 4 Satz 2: „Die Staatsanwaltschaft hat dabei nach den Bestimmungen der Strafprozessordnung 1975 vorzugehen, wobei die Anwendung von Zwangsmitteln, ausgenommen die Verhängung von Beugestrafen im Fall der ungerechtfertigen Nichtbefolgung von Ladungen, unzulässig ist.“
  * § 162 Abs 4 Satz 3: „Zu Vernehmungen, Befundaufnahmen und zur Vornahme eines Augenscheins sind der Untersuchungskommissär, der Beschuldigte und gegebenenfalls dessen Verteidiger zu laden.“
  * § 162 Abs 4 Satz 4: „Diesen Personen steht das Fragerecht entsprechend den Bestimmungen der Strafprozessordnung 1975 zu.“
  * § 162 Abs 5: „Der Beschuldigte kann einen Notar, einen Notariatskandidaten oder einen Rechtsanwalt als Verteidiger beiziehen.“
* **§ 163 NO:**
  * § 163 Abs 1 Satz 1: „Der Untersuchungskommissär hat über das Ergebnis seiner Erhebungen einen schriftlichen Bericht abzufassen.“
  * § 163 Abs 1 Satz 2: „Hierauf hat die Notariatskammer durch Beschluß zu entscheiden, ob eine mündliche Verhandlung anzuberaumen, eine Strafverfügung (§ 166) zu erlassen oder das Verfahren einzustellen ist.“
  * § 163 Abs 1 Satz 3: „Für den Fall der Anberaumung einer Verhandlung sind die Beschuldigungspunkte bestimmt zu bezeichnen.“
  * § 163 Abs 2 Satz 1: „Dem Beschuldigten und seinem Verteidiger ist Akteneinsicht zu gewähren.“
  * § 163 Abs 2 Satz 2: „Der Untersuchungskommissär kann jedoch bis zur Abfassung seines schriftlichen Berichtes die Akteneinsicht soweit einschränken, als er diese mit dem Zweck des Verfahrens nicht vereinbar findet.“
* **§ 164 NO:**
  * § 164 Abs 1 Satz 1: „Von der Mitwirkung an Verhandlungen, Beratungen und Beschlussfassungen der Notariatskammer sind ausgeschlossen:“
  * § 164 Abs 1 Z 1: „ein Mitglied, bei dem ein in § 127 Abs. 3 genannter Grund vorliegt,“
  * § 164 Abs 1 Z 2: „ein Mitglied, das als Zeuge vernommen werden soll, es sei denn, dass es sich um Wahrnehmungen anlässlich seiner Tätigkeit als Mitglied der Notariatskammer oder des Ständigen Ausschusses handelt,“
  * § 164 Abs 1 Z 3: „der Untersuchungskommissär hinsichtlich der Mitwirkung an Verhandlungen, Beratungen und Beschlussfassungen der Notariatskammer und“
  * § 164 Abs 2 Satz 1: „Sind Gründe vorhanden, die geeignet sind, die Unbefangenheit des Untersuchungskommissärsoder eines Mitglieds der Notariatskammer in Zweifel zu ziehen, so kann der Beschuldigte einen Ablehnungsantrag stellen.“
  * § 164 Abs 2 Satz 2: „Der Beschuldigte hat darüber hinaus das Recht, von den Mitgliedern der Notariatskammer eines auch ohne Angabe von Gründen abzulehnen.“
  * § 164 Abs 3: „Über das Vorliegen von Befangenheitsgründen nach Abs. 2 entscheidet die Notariatskammer.“
  * § 164 Abs 4 Satz 1: „Ist Gegenstand einer dem Beschuldigten zur Last gelegten Standespflichtverletzung ein von diesem gegen die Notariatskammer erhobener Vorwurf, so hat der Ständige Ausschuß auf Antrag des Beschuldigten oder der Notariatskammer die Sache einer anderen Notariatskammer zu übertragen.“
  * § 164 Abs 4 Satz 2: „Ist eine Notariatskammer infolge Ausschließung oder Befangenheit von Mitgliedern beschlußunfähig, so hat der Ständige Ausschuß von Amts wegen die Sache einer anderen Notariatskammer zu übertragen.“
* **§ 165 NO:**
  * § 165 Abs 1 Satz 1: „Zur mündlichen Verhandlung sind der Beschuldigte und, wenn ein Verteidiger beigezogen ist, dieser zu laden.“
  * § 165 Abs 1 Satz 2: „Erscheint der Beschuldigte trotz ordnungsgemäßer Ladung nicht, so kann in seiner Abwesenheit verhandelt werden.“
  * § 165 Abs 1 Satz 3: „Die Verhandlung ist jedoch zu vertagen, wenn die Notariatskammer eine erschöpfende Klärung des Sachverhalts ohne Vernehmung des Beschuldigten nicht für möglich erachtet.“
  * § 165 Abs 2 Satz 1: „Die Verhandlung ist nicht öffentlich.“
  * § 165 Abs 2 Satz 2: „Der Beschuldigte kann verlangen, daß außer seinem Verteidiger einem Notar oder Notariatskandidaten seines Vertrauens die Anwesenheit bei der Verhandlung gestattet wird.“
  * § 165 Abs 2a Satz 1: „Mitteilungen an die Öffentlichkeit über den Verlauf und das Ergebnis der Erhebungen, der mündlichen Verhandlung und der Entscheidungen in Ordnungsstrafsachen sowie über den Inhalt der Disziplinarakten sind untersagt.“
  * § 165 Abs 2a Satz 2: „Der Notar, auf den sich das Verfahren bezogen hat, darf jedoch über dessen Ausgang insoweit berichten, als er damit nicht seine berufliche Verschwiegenheit verletzt.“
  * § 165 Abs 3: „Im übrigen sind, soweit nichts anderes bestimmt ist, die §§ 132, 133, 134 bis 136 und 138 des Richter- und Staatsanwaltschaftsdienstgesetzes, BGBl. Nr. 305/1961, sinngemäß anzuwenden.“
  * § 165 Abs 4 Satz 1: „Die Notariatskammer hat entweder den Beschuldigten von der ihm zur Last gelegten Standespflichtverletzung freizusprechen oder ihn für schuldig zu erklären und eine Ordnungsstrafe zu verhängen, sofern nicht gemäß § 155 Abs. 3 von der Verhängung einer solchen abzusehen ist.“
  * § 165 Abs 4 Satz 2: „Die Ausfertigung des Beschlusses ist dem Beschuldigten, wenn er aber einen Verteidiger hat, diesem innerhalb eines Monats zuzustellen.“
* **§ 166 NO:**
  * § 166 Abs 1: „In einfachen Fällen oder wenn sich der Beschuldigte der ihm zur Last gelegten Standespflichtverletzung für schuldig erklärt, kann die Notariatskammer ohne Anberaumung einer mündlichen Verhandlung eine Ordnungsstrafe durch Strafverfügung aussprechen.“
  * § 166 Abs 2 Satz 1: „Erhebt der Beschuldigte gegen eine Strafverfügung binnen vierzehn Tagen nach Zustellung Einspruch, so tritt sie außer Kraft.“
  * § 166 Abs 2 Satz 2: „Die Notariatskammer hat in diesem Fall eine mündliche Verhandlung anzuberaumen oder nach § 161 Abs. 3 vorzugehen.“
* **§ 167 NO:**
  * § 167 Abs 1 Satz 1: „Gegen den Beschluss der Notariatskammer, der einen Schuldspruch enthält, steht dem Beschuldigten das bei der Notariatskammer einzubringende Rechtsmittel der Berufung an das Oberlandesgericht als Disziplinargericht für Notare zu.“
  * § 167 Abs 1 Satz 2: „Auf das Verfahren vor dem Oberlandesgericht als Disziplinargericht sind die Bestimmungen des III.“
  * § 167 Abs 1 Satz 3: „Abschnitts mit der Maßgabe anzuwenden, dass gegen die Entscheidung über die Berufung oder eine Beschwerde nach Abs. 3 kein weiterer Rechtszug mehr offensteht.“
  * § 167 Abs 2 Satz 1: „Die Berufungsfrist beträgt 14 Tage; sie kann nicht verlängert werden.“
  * § 167 Abs 2 Satz 2: „Sie beginnt mit dem Tag nach der Zustellung des anzufechtenden Bescheides.“
  * § 167 Abs 2 Satz 3: „Der Beginn oder Lauf der Frist wird durch Sonntage und Feiertage nicht gehemmt.“
  * § 167 Abs 2 Satz 4: „Fällt das Ende der Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“
  * § 167 Abs 2 Satz 5: „Die Tage des Postlaufs werden in die Frist nicht eingerechnet.“
  * § 167 Abs 3 Satz 1: „Rechtzeitig eingebrachte Berufungen haben aufschiebende Wirkung.“
  * § 167 Abs 3 Satz 2: „Verspätete oder unzulässige Berufungen sind von der Notariatskammer zurückzuweisen.“
  * § 167 Abs 3 Satz 3: „Gegen die Zurückweisung einer Berufung als verspätet oder unzulässig steht dem Beschuldigten die Beschwerde an das Oberlandesgericht als Disziplinargericht für Notare zu.“
  * § 167 Abs 4: „Im Übrigen sind die Beschlüsse der Notariatskammer im Verfahren wegen Standespflichtverletzungen nicht gesondert anfechtbar.“
* **§ 168 NO:**
  * § 168 Abs 1 Satz 1: „Im Verfahren vor der Notariatskammer richten sich die sich aus Art. 12 bis 22 und Art. 34 DSGVO sowie die sich aus dem Recht auf Auskunft, Richtigstellung und Löschung nach § 1 DSG ergebenden Rechte und Pflichten sowie deren Durchsetzung nach dem II.“
  * § 168 Abs 1 Satz 2: „Abschnitt des X. Hauptstücks dieses Bundesgesetzes.“
  * § 168 Abs 2: „Eine Information oder Auskunft zum Verfahren kann soweit und solange aufgeschoben, eingeschränkt oder unterlassen werden, wie dies im Einzelfall zur Verhütung, Aufdeckung, Ermittlung und Verfolgung von Standespflichtverletzungen unbedingt erforderlich und verhältnismäßig ist.“
* **§ 169 NO:**
  * § 169 Abs 1 Satz 1: „Ergeben sich im Verfahren vor der Notariatskammer hinreichende Gründe für die Annahme, daß die Ahndung der Standespflichtverletzung in die Zuständigkeit des Disziplinargerichts fällt, so ist die Sache in jeder Lage des Verfahrens mit Beschluß dem Disziplinargericht abzutreten und hievon der Beschuldigte zu verständigen.“
  * § 169 Abs 1 Satz 2: „§ 155 Abs. 3 bleibt unberührt.“
  * § 169 Abs 1 Satz 3: „Das Verfahren ist jedoch wieder fortzusetzen, wenn das Disziplinargericht einen Beschluß nach § 176 faßt.“
  * § 169 Abs 2: „Für die Wiederaufnahme des Verfahrens, die Wiedereinsetzung, die Vornahme von Zustellungen, die Begründung von Entscheidungen, die Zulässigkeit von Rechtsmitteln und den Fristenlauf gelten die Bestimmungen der §§ 151 bis 155, 157, 161, 163, 164 Abs. 2 und 3 sowie 165 des Richter- und Staatsanwaltschaftsdienstgesetzes, BGBl. Nr. 305/1961, sinngemäß.“
* **§ 170 NO:**
  * § 170 Abs 1: „Für die Zusammensetzung des Disziplinarsenates und für das Disziplinarverfahren sind die §§ 112 bis 120, 122 bis 129, 130 Abs. 2 bis 4, 131 bis 136, 137 Abs. 1 und 3, 138 bis 141, 143, 151 bis 155, 157, 161, 163 bis 165 des Richter- und Staatsanwaltschaftsdienstgesetzes, BGBl. Nr. 305/1961, sinngemäß anzuwenden, soweit nicht im folgenden etwas anderes bestimmt ist.“
  * § 170 Abs 2 Satz 1: „Die mündliche Verhandlung vor den Disziplinarsenaten des Obersten Gerichtshofs ist auf Antrag des Beschuldigten öffentlich.“
  * § 170 Abs 2 Satz 2: „Die Öffentlichkeit kann jedoch aus den Gründen des § 229 StPO ausgeschlossen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Welche Pflichtverletzung Disziplinarvergehen oder Ordnungswidrigkeit ist, welche Strafen es gibt und wann
die Verfolgung ausgeschlossen ist, rechnet `NO/Disziplinar` (§§ 155, 156, 158, 160). Das Richter- und Staatsanwaltschaftsdienstgesetz (RStDG), auf das die §§ 165, 169 und 170
verweisen, ist nur für den Fristenlauf (§ 165 RStDG) abgebildet.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (Rechtssätze je Paragraph: § 157 26 Treffer, § 159 7, § 161 9, § 162 2, § 163 1, § 164 1, § 165 4, § 167 1, § 169 1, § 170 9; nicht alle Volltexte
gelesen); VfGH unter ‚NO §164‘, ‚§167‘, ‚§169‘ je 0; VwGH unter ‚NO §140h‘ und ‚§154‘ 0 sowie einzelne Entscheidungen zum alten Instanzenzug. Rechtssätze aus der Zeit vor 1983
betreffen die frühere Fassung der §§ 157 bis 172 und sind hier nicht verwendet.

* **RS0131596** (`ECLI:AT:OGH0002:2017:RS0131596`): Vor dem Disziplinargericht gibt es keine analoge Anwendung des Ablehnungsrechts ohne Angabe von Gründen nach § 164 Abs 2
  (betrifft `Standesverfahren.ablehnung164` nur für die Notariatskammer).
* **RS0129410** (OGH Ds 31/13): Die Beschuldigungspunkte bestimmt der Einleitungsbeschluss, nicht der Abtretungsbeschluss; nicht modelliert.
* OGH 3 Ds 2/26p (21. 5. 2026, `ECLI:AT:OGH0002:2026:0030DS00002.26P.0521.000`): Parteistellung im Disziplinarverfahren haben nur der Beschuldigte und der Disziplinaranwalt; einen
  Anzeiger oder ein angebliches Opfer kennt die NO nicht. Zum Verfahren vor der Notariatskammer sagt die Entscheidung nichts Bindendes.
* VwGH 2003/06/0025 (22. 1. 2004): das Ablehnungsrecht ohne Gründe besteht nur für Mitglieder der Notariatskammer (alter Instanzenzug). VwGH Ra 2022/03/0279 (10. 1. 2023): der
  Instanzenzug nach § 167 geht an die ordentlichen Gerichte.

## Spannungen

**Wortlautfragen:**
* Die Berufung nach § 167 Abs 2 verschiebt das Fristende auch vom 24. Dezember, der Einspruch nach § 166 Abs 2 nicht: Für dessen Fristenlauf gilt über § 169 Abs 2 sinngemäß § 165 RStDG,
  der den 24. Dezember nicht nennt (`Standesverfahren.einspruchRechtzeitig166`, `no_fristen_berufung_einspruch_beispiele`).
* § 165 Abs 4 Satz 2 verlangt die Zustellung der Ausfertigung innerhalb eines Monats; eine Folge der Säumnis nennt der Text nicht.
* § 164 Abs 2 Satz 1 schreibt „Untersuchungskommissärsoder“ (fehlendes Leerzeichen im RIS-Text).
* § 164 Abs 2 gibt das Ablehnungsrecht ohne Gründe gegen ein Mitglied; ob auch gegen den Untersuchungskommissär, der Mitglied ist, sagt der Satz nicht.

## Befunde

* **Wohin und wie:** Die Kammer gibt die Beschuldigung bekannt, beschließt die Einleitung, bestellt einen Untersuchungskommissär und entscheidet nach seinem Bericht; in einfachen
  Fällen ohne ihn; bei Gründen für die Zuständigkeit des Disziplinargerichts tritt sie in jeder Lage des bei ihr anhängigen Verfahrens ab (`no_abtretung_169_beispiele`).
* **Eine Strafe:** Treffen Disziplinarvergehen und Ordnungswidrigkeiten zusammen, gibt es nur eine Disziplinarstrafe, neben Suspension oder Entziehung auch eine
  Geldbuße (`no_strafen_157_beispiele`).
* **Berufung:** nur der Beschuldigte, nur gegen den Schuldspruch, binnen 14 Tagen bei der Notariatskammer; ans Oberlandesgericht ohne weiteren Rechtszug; rechtzeitige Berufung
  hat aufschiebende Wirkung (`no_rechtsmittel_167_beispiele`).
* **Einspruch:** Binnen vierzehn Tagen tritt die Strafverfügung außer Kraft (`no_fristen_berufung_einspruch_beispiele`).
* **Veröffentlichung:** Nur bei rechtskräftiger Verurteilung wegen eines Geldwäsche- oder Terrorismusfinanzierungsverstoßes, mit Namen, wenn das nicht unverhältnismäßig ist
  (`no_veroeffentlichung_159_beispiele`).

## Annahmen

* ‚Einfach‘, ‚unverhältnismäßig‘, ‚hinreichende Gründe‘, ‚unbedingt erforderlich‘ sind Wertungen.
* Die 14 Tage beginnen mit dem Tag nach der Zustellung; der letzte Tag rückt nach der Regel der jeweiligen Vorschrift; der Tag der Postaufgabe zählt (Postlauf nicht eingerechnet).
* Der Fristenlauf wird mit den Feiertagen nach dem Arbeitsruhegesetz gerechnet, Ostern auch für den Karfreitag.
* Die Funktionen antworten ab der jüngsten Fassung, die sie brauchen.

## Nicht modelliert

* @nicht-modelliert p159/abs1/satz1: Strafbemessung nach Größe der Verletzung und des Schadens; keine Rechenregel.
* @nicht-modelliert p159/abs1/satz2: Bemessungsgesichtspunkte; keine Rechenregel.
* @nicht-modelliert p161/abs5: Zusammenarbeit mit in- und ausländischen Behörden bei Geldwäsche; ohne Rechtsfolge für die Sache.
* @nicht-modelliert p162/abs1/satz1: Amtswegige Ermittlung; Verfahrensgrundsatz.
* @nicht-modelliert p162/abs1/satz2: Befugnisse zum Laden, Vernehmen, Augenschein.
* @nicht-modelliert p162/abs1/satz3: Weigerung des Beschuldigten ohne Einfluss; keine Rechenregel.
* @nicht-modelliert p162/abs1/satz4: § 36c Abs 1 sinngemäß für den Untersuchungskommissär; Geldwäsche-Modulen.
* @nicht-modelliert p162/abs3/satz1: Sinngemäße Anwendung der Strafprozessordnung auf Vernehmungen.
* @nicht-modelliert p162/abs4/satz1: Ersuchen an die Staatsanwaltschaft um Rechtshilfe; Zweckmäßigkeit.
* @nicht-modelliert p162/abs4/satz3: Ladung des Kommissärs, Beschuldigten und Verteidigers zu Vernehmungen.
* @nicht-modelliert p162/abs4/satz4: Fragerecht nach der Strafprozessordnung.
* @nicht-modelliert p163/abs1/satz1: Schriftlicher Bericht des Kommissärs.
* @nicht-modelliert p163/abs1/satz3: Bestimmte Bezeichnung der Beschuldigungspunkte im Verhandlungsbeschluss.
* @nicht-modelliert p165/abs3: Sinngemäße Anwendung der §§ 132 bis 136 und 138 RStDG; nicht abgebildet.
* @nicht-modelliert p168/abs1/satz1: Datenschutzrechte und ihre Durchsetzung nach dem Gerichtsorganisationsgesetz-Abschnitt; Verweis.
* @nicht-modelliert p168/abs1/satz2: Verweisziel des Satzes 1.
* @nicht-modelliert p169/abs1/satz2: § 155 Abs 3 bleibt unberührt; siehe `NO/Disziplinar`.
* @nicht-modelliert p170/abs1: Zusammensetzung und Verfahren des Disziplinarsenats nach dem RStDG; nicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157, 159, 161 bis 170 NO (Zuständigkeit, Untersuchung, Verhandlung, Strafverfügung, Berufung, Veröffentlichung), OGH RS0129410, RS0131596 | `no_zustaendigkeit_157_beispiele`, `no_strafen_157_beispiele`, `no_verfahren_beispiele`, `no_abtretung_169_beispiele`, `no_ausschluss_164_beispiele`, `no_verhandlung_165_beispiele`, `no_fristen_berufung_einspruch_beispiele`, `no_rechtsmittel_167_beispiele`, `no_veroeffentlichung_159_beispiele`, `no_untersuchung_162_beispiele`

namespace AustrianLawLean.NO.Standesverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-- Eine Wertung als Ausgang: ja besteht, nein ist ausgeschlossen, offen bleibt offen. -/
def alsAusgang : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## Zuständigkeit: § 157 -/

/-- Wer eine Standespflichtverletzung ahndet. -/
inductive Stelle157 where
  /-- Die Notariatskammer (Ordnungsstrafe). -/
  | notariatskammer
  /-- Das Disziplinargericht für Notare. -/
  | disziplinargericht
  deriving DecidableEq, Repr

/-- **§ 157 Abs 1:** Wer eine Tat ahndet. Disziplinarvergehen: das Disziplinargericht. Eine Ordnungswidrigkeit mit Zusammenhang zu Disziplinarvergehen desselben
    Beschuldigten: auch das Disziplinargericht (mit nur einer Disziplinarstrafe, soweit § 158 Abs 4 nichts anderes bestimmt); sonst die Kammer.
    * @key p157/abs1 -/
def zustaendig157 (stichtag : Datum) (tat : Disziplinar.Art) (auchDisziplinarvergehen zusammenhang : Bool) : Option Stelle157 :=
  abFassung ⟨1983, 1, 1⟩ stichtag (match tat with
    | .disziplinarvergehen => .disziplinargericht
    | .ordnungswidrigkeit => if auchDisziplinarvergehen && zusammenhang then .disziplinargericht else .notariatskammer)

/-- Ob eine Liste von Disziplinarstrafen die Obergrenze wahrt: höchstens eine, oder die Geldbuße zugleich mit Suspension oder Entziehung der
    Substitutionsberechtigung (§ 158 Abs 4). -/
def eineDisziplinarstrafe157 : List Disziplinar.Disziplinarstrafe → Bool
  | [] => true
  | [_] => true
  | [.geldbusse _, .suspension _] => true
  | [.suspension _, .geldbusse _] => true
  | [.geldbusse _, .entziehungSubstitution _] => true
  | [.entziehungSubstitution _, .geldbusse _] => true
  | _ => false

/-- **§ 157 Abs 1, zweite Rechtsfolge:** Ahndet das Disziplinargericht Disziplinarvergehen und Ordnungswidrigkeiten im Zusammenhang, „nur eine Disziplinarstrafe“,
    soweit § 158 Abs 4 nichts anderes bestimmt. Nur die Obergrenze; ob überhaupt eine auszusprechen ist, sagt die Stelle nicht. Ohne Zusammentreffen: nicht
    geregelt.
    * @key p157/abs1 -/
def strafen157 (stichtag : Datum) (beidesImZusammenhang : Bool) (strafen : List Disziplinar.Disziplinarstrafe) : Option Ausgang :=
  abFassung ⟨2025, 1, 1⟩ stichtag
    (if !beidesImZusammenhang then .nichtGeregelt else if eineDisziplinarstrafe157 strafen then .besteht else .ausgeschlossen)

/-- Beispiele zur einen Disziplinarstrafe. -/
theorem no_strafen_157_beispiele :
    strafen157 ⟨2026, 12, 24⟩ true [.geldbusse 100] = some .besteht ∧
    strafen157 ⟨2026, 12, 24⟩ true [] = some .besteht ∧
    strafen157 ⟨2026, 12, 24⟩ true [.geldbusse 100, .suspension 3] = some .besteht ∧
    strafen157 ⟨2026, 12, 24⟩ true [.suspension 3, .geldbusse 100] = some .besteht ∧
    strafen157 ⟨2026, 12, 24⟩ true [.geldbusse 100, .entziehungSubstitution 3] = some .besteht ∧
    strafen157 ⟨2026, 12, 24⟩ true [.entziehungSubstitution 3, .geldbusse 100] = some .besteht ∧
    strafen157 ⟨2026, 12, 24⟩ true [.schriftlicherVerweis, .geldbusse 100] = some .ausgeschlossen ∧
    strafen157 ⟨2026, 12, 24⟩ true [.geldbusse 100, .geldbusse 200] = some .ausgeschlossen ∧
    strafen157 ⟨2026, 12, 24⟩ true [.geldbusse 100, .entsetzung] = some .ausgeschlossen ∧
    strafen157 ⟨2026, 12, 24⟩ true [.geldbusse 100, .suspension 3, .schriftlicherVerweis] = some .ausgeschlossen ∧
    strafen157 ⟨2026, 12, 24⟩ false [.schriftlicherVerweis, .geldbusse 100] = some .nichtGeregelt ∧
    strafen157 ⟨2025, 1, 1⟩ true [] = some .besteht ∧
    strafen157 ⟨2024, 12, 31⟩ true [] = none := by decide

/-- Ein Stand der Zuständigkeit: seit wann welcher Ort (Amtssitz oder Dienstort) gilt, aufsteigend. -/
def ortBei157 {α : Type} (verlauf : List (Datum × α)) (einleitung : Datum) : Option α :=
  (verlauf.filter (fun p => Datum.le p.1 einleitung)).getLast?.map (·.2)

/-- **§ 157 Abs 2 und § 159 Abs 2:** Die örtliche Zuständigkeit richtet sich nach dem Amtssitz (Notar) oder Dienstort (Kandidat) bei Einleitung des Verfahrens; dem
    Kollegium, dem der Verurteilte damals angehört hat, fließen die Geldbußen zu. `verlauf`: die Sitze mit Beginndatum, aufsteigend.
    * @key p157/abs2
    * @key p159/abs2 -/
def massgeblicherOrt157 {α : Type} (stichtag : Datum) (verlauf : List (Datum × α)) (einleitung : Datum) : Option (Option α) :=
  abFassung ⟨2017, 6, 26⟩ stichtag (ortBei157 verlauf einleitung)

/-- Beispiele zur Zuständigkeit: Zusammenhang, ohne Zusammenhang, der Sitz bei Einleitung. -/
theorem no_zustaendigkeit_157_beispiele :
    zustaendig157 ⟨2026, 12, 24⟩ .disziplinarvergehen false false = some .disziplinargericht ∧
    zustaendig157 ⟨2026, 12, 24⟩ .ordnungswidrigkeit true true = some .disziplinargericht ∧
    zustaendig157 ⟨2026, 12, 24⟩ .ordnungswidrigkeit true false = some .notariatskammer ∧
    zustaendig157 ⟨2026, 12, 24⟩ .ordnungswidrigkeit false true = some .notariatskammer ∧
    massgeblicherOrt157 ⟨2026, 12, 24⟩ [(⟨2010, 1, 1⟩, 1), (⟨2025, 5, 1⟩, 2)] ⟨2025, 4, 30⟩ = some (some 1) ∧
    massgeblicherOrt157 ⟨2026, 12, 24⟩ [(⟨2010, 1, 1⟩, 1), (⟨2025, 5, 1⟩, 2)] ⟨2025, 5, 1⟩ = some (some 2) ∧
    massgeblicherOrt157 ⟨2026, 12, 24⟩ [(⟨2025, 5, 1⟩, 2)] ⟨2025, 4, 30⟩ = some none := by decide

/-! ## Der Gang des Verfahrens: §§ 161, 163, 166, 167, 169 -/

/-- In welcher Lage die Sache ist. -/
inductive Lage161 where
  /-- Beschuldigung oder Verdacht, noch kein Einleitungsbeschluss. -/
  | beschuldigung
  /-- Das Verfahren ist eingeleitet. -/
  | eingeleitet
  /-- Der Bericht des Untersuchungskommissärs liegt vor. -/
  | nachBericht
  /-- Mündliche Verhandlung. -/
  | verhandlung
  /-- Eine Strafverfügung ist zugestellt. -/
  | strafverfuegung
  /-- Gegen die Strafverfügung wurde rechtzeitig Einspruch erhoben. -/
  | einspruchErhoben
  /-- Schuldspruch. -/
  | schuldspruch
  /-- Freispruch. -/
  | freispruch
  deriving DecidableEq, Repr

/-- Ein Schritt im Verfahren. -/
inductive Schritt161 where
  /-- Die Beschuldigung dem Beschuldigten ohne Verzug bekanntgeben. -/
  | bekanntgeben
  /-- Beschließen, ob eingeleitet wird. -/
  | einleitungEntscheiden
  /-- Untersuchungskommissär aus der Notarengruppe bestellen. -/
  | kommissaerBestellen
  /-- Mündliche Verhandlung anberaumen. -/
  | verhandlungAnberaumen
  /-- Strafverfügung erlassen. -/
  | strafverfuegungErlassen
  /-- Einstellen. -/
  | einstellen
  /-- Freisprechen oder schuldig erklären. -/
  | erkennen
  /-- Einspruch gegen die Strafverfügung. -/
  | einspruch
  /-- Berufung an das Oberlandesgericht. -/
  | berufung
  /-- Abtretung an das Disziplinargericht. -/
  | abtreten
  deriving DecidableEq, Repr

/-- **Welcher Schritt in welcher Lage.** `einfach`: ein einfacher Fall; `gestaendig`: der Beschuldigte erklärt sich für schuldig; `disziplinarGruende`: hinreichende
    Gründe, dass das Disziplinargericht zuständig ist (Abtretung in jeder Lage des Verfahrens vor der Kammer; nach Freispruch oder Schuldspruch ist dort keines
    mehr anhängig, Lesart). `.nichtGeregelt`: die Paragraphen sehen den Schritt in dieser Lage nicht vor.
    * @key p161/abs1
    * @key p161/abs2
    * @key p161/abs3/satz1
    * @key p161/abs4
    * @key p163/abs1/satz2
    * @key p166/abs1
    * @key p166/abs2/satz2
    * @key p169/abs1/satz1 -/
def zulaessig161 (stichtag : Datum) (l : Lage161) (s : Schritt161) (einfach : Wertung) (gestaendig : Bool) (disziplinarGruende : Wertung) : Option Ausgang :=
  abFassung ⟨2025, 9, 1⟩ stichtag (match l, s with
    | .freispruch, .abtreten | .schuldspruch, .abtreten => .nichtGeregelt
    | _, .abtreten => (match disziplinarGruende with | .ja => .besteht | .offen => .offen | .nein => .nichtGeregelt)
    | .beschuldigung, .bekanntgeben | .beschuldigung, .einleitungEntscheiden => .besteht
    | .eingeleitet, .kommissaerBestellen => .besteht
    | .eingeleitet, .verhandlungAnberaumen => alsAusgang einfach
    | .eingeleitet, .strafverfuegungErlassen => alsAusgang (Wertung.oder einfach (Wertung.ofBool gestaendig))
    | .nachBericht, .verhandlungAnberaumen | .nachBericht, .einstellen => .besteht
    | .nachBericht, .strafverfuegungErlassen => alsAusgang (Wertung.oder einfach (Wertung.ofBool gestaendig))
    | .verhandlung, .erkennen => .besteht
    | .strafverfuegung, .einspruch => .besteht
    | .einspruchErhoben, .verhandlungAnberaumen | .einspruchErhoben, .kommissaerBestellen => .besteht
    | .schuldspruch, .berufung => .besteht
    | .freispruch, .berufung => .ausgeschlossen
    | _, _ => .nichtGeregelt)

/-- Beispiele: der gewöhnliche Weg, der einfache Fall, die Strafverfügung mit Einspruch, die Abtretung in jeder Lage. -/
theorem no_verfahren_beispiele :
    zulaessig161 ⟨2026, 12, 24⟩ .beschuldigung .bekanntgeben .nein false .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .eingeleitet .kommissaerBestellen .nein false .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .eingeleitet .verhandlungAnberaumen .nein false .nein = some .ausgeschlossen ∧
    zulaessig161 ⟨2026, 12, 24⟩ .eingeleitet .verhandlungAnberaumen .ja false .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .eingeleitet .strafverfuegungErlassen .nein true .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .nachBericht .strafverfuegungErlassen .offen false .nein = some .offen ∧
    zulaessig161 ⟨2026, 12, 24⟩ .nachBericht .einstellen .nein false .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .strafverfuegung .einspruch .ja false .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .einspruchErhoben .kommissaerBestellen .nein false .nein = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .verhandlung .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .verhandlung .abtreten .nein false .nein = some .nichtGeregelt ∧
    zulaessig161 ⟨2026, 12, 24⟩ .freispruch .berufung .nein false .nein = some .ausgeschlossen ∧
    zulaessig161 ⟨2025, 8, 31⟩ .beschuldigung .bekanntgeben .nein false .nein = none := by decide

/-- **§ 169 Abs 1 Satz 1:** Die Abtretung in jeder Lage des anhängigen Verfahrens, nicht mehr nach dem Erkenntnis. -/
theorem no_abtretung_169_beispiele :
    zulaessig161 ⟨2026, 12, 24⟩ .beschuldigung .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .eingeleitet .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .nachBericht .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .verhandlung .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .strafverfuegung .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .einspruchErhoben .abtreten .nein false .ja = some .besteht ∧
    zulaessig161 ⟨2026, 12, 24⟩ .eingeleitet .abtreten .nein false .offen = some .offen ∧
    zulaessig161 ⟨2026, 12, 24⟩ .freispruch .abtreten .nein false .ja = some .nichtGeregelt ∧
    zulaessig161 ⟨2026, 12, 24⟩ .schuldspruch .abtreten .nein false .ja = some .nichtGeregelt ∧
    zulaessig161 ⟨2026, 12, 24⟩ .freispruch .abtreten .nein false .offen = some .nichtGeregelt ∧
    zulaessig161 ⟨2026, 12, 24⟩ .schuldspruch .abtreten .nein false .offen = some .nichtGeregelt := by decide

/-- **§ 169 Abs 1 Satz 3:** Nach der Abtretung wird das Verfahren vor der Kammer fortgesetzt, wenn das Disziplinargericht nach § 176 beschließt.
    * @key p169/abs1/satz3 -/
def fortsetzen169 (stichtag : Datum) (beschlussNach176 : Bool) : Option Ausgang :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if beschlussNach176 then .besteht else .nichtGeregelt)

/-! ## Ausschließung, Ablehnung, Übertragung: §§ 161 Abs 3, 164 -/

/-- **§ 161 Abs 3 Satz 2:** Untersuchungskommissär darf nur ein Notar ohne Ausschließungsgrund nach § 164 Abs 1 Z 1 und 2 sein.
    * @key p161/abs3/satz2 -/
def kommissaerZulaessig161 (stichtag : Datum) (notar befangen127 alsZeugeZuVernehmen wahrnehmungAlsMitglied : Bool) : Option Bool :=
  abFassung ⟨2025, 9, 1⟩ stichtag (notar && !befangen127 && !(alsZeugeZuVernehmen && !wahrnehmungAlsMitglied))

/-- **§ 164 Abs 1:** Ausgeschlossen von Verhandlungen, Beratungen und Beschlüssen: ein Grund nach § 127 Abs 3 (`befangen127`, Sachverhalt), ein
    Zeuge (außer zu Wahrnehmungen als Mitglied der Kammer oder des Ständigen Ausschusses) und der Untersuchungskommissär.
    * @key p164/abs1/satz1
    * @key p164/abs1/z1
    * @key p164/abs1/z2
    * @key p164/abs1/z3 -/
def ausgeschlossen164 (stichtag : Datum) (befangen127 alsZeugeZuVernehmen wahrnehmungAlsMitglied istKommissaer : Bool) : Option Bool :=
  abFassung ⟨2014, 1, 1⟩ stichtag (befangen127 || (alsZeugeZuVernehmen && !wahrnehmungAlsMitglied) || istKommissaer)

/-- Ein Ablehnungsantrag des Beschuldigten. -/
inductive Ablehnung164 where
  /-- Mit Gründen, die die Unbefangenheit in Zweifel ziehen (Kommissär oder Mitglied). -/
  | mitGruenden (gruende : Wertung)
  /-- Ohne Angabe von Gründen gegen ein Mitglied; `schonEines`: eines wurde schon ohne Gründe abgelehnt. -/
  | ohneGruende (schonEines : Bool)
  deriving DecidableEq, Repr

/-- **§ 164 Abs 2 und 3:** Ablehnung. Mit Gründen entscheidet die Kammer; ohne Gründe kann von den Mitgliedern eines abgelehnt werden, ein zweites Recht sagt der
    Text nicht. Gibt (Ausgang, entscheidet die Kammer).
    * @key p164/abs2/satz1
    * @key p164/abs2/satz2
    * @key p164/abs3 -/
def ablehnung164 (stichtag : Datum) (a : Ablehnung164) : Option (Ausgang × Bool) :=
  abFassung ⟨2014, 1, 1⟩ stichtag (match a with
    | .mitGruenden .ja => (.besteht, true)
    | .mitGruenden .offen => (.offen, true)
    | .mitGruenden .nein => (.ausgeschlossen, true)
    | .ohneGruende schon => (if schon then .nichtGeregelt else .besteht, false))

/-- **§ 164 Abs 4:** Der Ständige Ausschuss überträgt die Sache einer anderen Kammer: auf Antrag, wenn ein Vorwurf des Beschuldigten gegen die Kammer Gegenstand ist;
    von Amts wegen, wenn die Kammer durch Ausschließung oder Befangenheit beschlussunfähig ist.
    * @key p164/abs4/satz1
    * @key p164/abs4/satz2 -/
def uebertragung164 (stichtag : Datum) (vorwurfGegenKammer antrag beschlussunfaehig : Bool) : Option Ausgang :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if (vorwurfGegenKammer && antrag) || beschlussunfaehig then .besteht else .nichtGeregelt)

/-- Beispiele zu Ausschluss, Ablehnung und Übertragung. -/
theorem no_ausschluss_164_beispiele :
    kommissaerZulaessig161 ⟨2026, 12, 24⟩ true false false false = some true ∧
    kommissaerZulaessig161 ⟨2026, 12, 24⟩ true false true false = some false ∧
    kommissaerZulaessig161 ⟨2026, 12, 24⟩ true false true true = some true ∧
    kommissaerZulaessig161 ⟨2026, 12, 24⟩ false false false false = some false ∧
    ausgeschlossen164 ⟨2026, 12, 24⟩ false true true false = some false ∧
    ausgeschlossen164 ⟨2026, 12, 24⟩ false true false false = some true ∧
    ausgeschlossen164 ⟨2026, 12, 24⟩ false false false true = some true ∧
    ablehnung164 ⟨2026, 12, 24⟩ (.ohneGruende false) = some (.besteht, false) ∧
    ablehnung164 ⟨2026, 12, 24⟩ (.ohneGruende true) = some (.nichtGeregelt, false) ∧
    ablehnung164 ⟨2026, 12, 24⟩ (.mitGruenden .offen) = some (.offen, true) ∧
    uebertragung164 ⟨2026, 12, 24⟩ true false false = some .nichtGeregelt ∧
    uebertragung164 ⟨2026, 12, 24⟩ true true false = some .besteht ∧
    uebertragung164 ⟨2026, 12, 24⟩ false false true = some .besteht ∧
    ausgeschlossen164 ⟨2013, 12, 31⟩ true false false false = none := by decide

/-! ## Untersuchung: §§ 162, 163 Abs 2 -/

/-- Wann der Beschuldigte von den Erhebungen erfährt. -/
inductive Zeitpunkt162 where
  /-- Zeitgerecht im Voraus, mit Gelegenheit zur Stellungnahme. -/
  | imVoraus
  /-- Umgehend im Nachhinein, sobald der Zweck es gestattet. -/
  | nachtraeglich
  /-- Hängt von der offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 162 Abs 2:** Information im Voraus, wenn es dem Untersuchungszweck nicht widerspricht, sonst nachträglich.
    * @key p162/abs2/satz1
    * @key p162/abs2/satz2 -/
def information162 (stichtag : Datum) (widersprichtZweck : Wertung) : Option Zeitpunkt162 :=
  abFassung ⟨2017, 1, 1⟩ stichtag (match widersprichtZweck with
    | .nein => .imVoraus
    | .ja => .nachtraeglich
    | .offen => .offen)

/-- **§ 162 Abs 3 Satz 2:** Darf von der Vernehmung abgesehen werden? Bei schriftlicher Stellungnahme, außer der Beschuldigte verlangt seine Vernehmung.
    * @key p162/abs3/satz2 -/
def vernehmungEntbehrlich162 (stichtag : Datum) (schriftlicheStellungnahme beschuldigterSelbst verlangtVernehmung : Bool) : Option Bool :=
  abFassung ⟨2017, 1, 1⟩ stichtag (schriftlicheStellungnahme && !(beschuldigterSelbst && verlangtVernehmung))

/-- **§ 162 Abs 4 Satz 2:** Zwangsmittel bei der Rechtshilfe der Staatsanwaltschaft: unzulässig, außer die Beugestrafe bei ungerechtfertigter Nichtbefolgung von
    Ladungen.
    * @key p162/abs4/satz2 -/
def zwangsmittel162 (stichtag : Datum) (beugestrafeWegenLadung : Bool) : Option Ausgang :=
  abFassung ⟨2017, 1, 1⟩ stichtag (if beugestrafeWegenLadung then .besteht else .ausgeschlossen)

/-- Wen der Beschuldigte als Verteidiger beizieht. -/
inductive Verteidiger162 where
  /-- Notar. -/
  | notar
  /-- Notariatskandidat. -/
  | kandidat
  /-- Rechtsanwalt. -/
  | rechtsanwalt
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 162 Abs 5:** Verteidiger: Notar, Notariatskandidat oder Rechtsanwalt.
    * @key p162/abs5 -/
def verteidigerZulaessig162 (stichtag : Datum) (v : Verteidiger162) : Option Ausgang :=
  abFassung ⟨2017, 1, 1⟩ stichtag (match v with
    | .andere => .nichtGeregelt
    | _ => .besteht)

/-- Die Akteneinsicht des Beschuldigten und seines Verteidigers. -/
inductive Einsicht163 where
  /-- Ist zu gewähren. -/
  | gewaehren
  /-- Der Untersuchungskommissär darf sie einschränken, soweit sie mit dem Verfahrenszweck unvereinbar ist. -/
  | darfEingeschraenktWerden
  /-- Hängt von der offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 163 Abs 2:** Akteneinsicht für Beschuldigten und Verteidiger; bis zum schriftlichen Bericht darf der Kommissär sie einschränken, soweit sie mit dem
    Verfahrenszweck unvereinbar ist. Das ist eine Befugnis, kein Entzug.
    * @key p163/abs2/satz1
    * @key p163/abs2/satz2 -/
def akteneinsicht163 (stichtag : Datum) (berichtVorliegt : Bool) (unvereinbar : Wertung) : Option Einsicht163 :=
  abFassung ⟨1983, 1, 1⟩ stichtag (if berichtVorliegt then .gewaehren else match unvereinbar with
    | .ja => .darfEingeschraenktWerden
    | .nein => .gewaehren
    | .offen => .offen)

/-- Beispiele zur Untersuchung. -/
theorem no_untersuchung_162_beispiele :
    information162 ⟨2026, 12, 24⟩ .nein = some .imVoraus ∧
    information162 ⟨2026, 12, 24⟩ .ja = some .nachtraeglich ∧
    information162 ⟨2026, 12, 24⟩ .offen = some .offen ∧
    vernehmungEntbehrlich162 ⟨2026, 12, 24⟩ true true true = some false ∧
    vernehmungEntbehrlich162 ⟨2026, 12, 24⟩ true false true = some true ∧
    vernehmungEntbehrlich162 ⟨2026, 12, 24⟩ false true false = some false ∧
    zwangsmittel162 ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧
    zwangsmittel162 ⟨2026, 12, 24⟩ true = some .besteht ∧
    verteidigerZulaessig162 ⟨2026, 12, 24⟩ .rechtsanwalt = some .besteht ∧
    verteidigerZulaessig162 ⟨2026, 12, 24⟩ .andere = some .nichtGeregelt ∧
    akteneinsicht163 ⟨2026, 12, 24⟩ true .ja = some .gewaehren ∧
    akteneinsicht163 ⟨2026, 12, 24⟩ false .ja = some .darfEingeschraenktWerden ∧
    akteneinsicht163 ⟨2026, 12, 24⟩ false .nein = some .gewaehren ∧
    akteneinsicht163 ⟨2026, 12, 24⟩ false .offen = some .offen ∧
    information162 ⟨2016, 12, 31⟩ .nein = none := by decide

/-! ## Verhandlung und Erkenntnis: § 165 -/

/-- **§ 165 Abs 1 Satz 2 und 3:** Darf in Abwesenheit verhandelt werden? Nach ordnungsgemäßer Ladung, wenn die Kammer eine erschöpfende Klärung ohne Vernehmung für
    möglich hält.
    * @key p165/abs1/satz2
    * @key p165/abs1/satz3 -/
def inAbwesenheit165 (stichtag : Datum) (ordnungsgemaessGeladen erschienen : Bool) (ohneVernehmungNichtKlaerbar : Wertung) : Option Ausgang :=
  abFassung ⟨2013, 9, 1⟩ stichtag (if erschienen || !ordnungsgemaessGeladen then .nichtGeregelt else alsAusgang (Wertung.nicht ohneVernehmungNichtKlaerbar))

/-- **§ 165 Abs 1 Satz 1:** Zu laden sind der Beschuldigte und, wenn beigezogen, der Verteidiger. Gibt die Zahl der zu ladenden Personen.
    * @key p165/abs1/satz1 -/
def zuLaden165 (stichtag : Datum) (verteidigerBeigezogen : Bool) : Option Nat :=
  abFassung ⟨2013, 9, 1⟩ stichtag (if verteidigerBeigezogen then 2 else 1)

/-- Wer bei der Verhandlung dabei sein will. -/
inductive Anwesender165 where
  /-- Der Beschuldigte oder sein Verteidiger. -/
  | beschuldigterOderVerteidiger
  /-- Ein Notar oder Kandidat seines Vertrauens, dessen Anwesenheit er verlangt. -/
  | vertrauensperson
  /-- Die Öffentlichkeit. -/
  | oeffentlichkeit
  deriving DecidableEq, Repr

/-- **§ 165 Abs 2:** Nicht öffentlich; der Beschuldigte kann verlangen, dass außer dem Verteidiger ein Notar oder Kandidat seines Vertrauens dabei ist.
    * @key p165/abs2/satz1
    * @key p165/abs2/satz2 -/
def anwesenheit165 (stichtag : Datum) (w : Anwesender165) (verlangt : Bool) : Option Ausgang :=
  abFassung ⟨2013, 9, 1⟩ stichtag (match w with
    | .beschuldigterOderVerteidiger => .besteht
    | .vertrauensperson => if verlangt then .besteht else .nichtGeregelt
    | .oeffentlichkeit => .ausgeschlossen)

/-- **§ 165 Abs 2a:** Mitteilungen an die Öffentlichkeit über Verlauf, Ergebnis und Entscheidungen in Ordnungsstrafsachen und über Disziplinarakten sind untersagt; der
    betroffene Notar darf über den Ausgang berichten, soweit er seine Verschwiegenheit nicht verletzt. `bekanntmachungNach159`: die Mitteilung ist die nach
    § 159 Abs 3 vorgeschriebene Bekanntmachung der Kammer (`veroeffentlichung159`); sie ist nicht untersagt (Lesart: § 159 Abs 3 als besondere Pflicht).
    * @key p165/abs2a/satz1
    * @key p165/abs2a/satz2 -/
def mitteilung165 (stichtag : Datum) (betroffenerNotar ueberAusgang verletztVerschwiegenheit bekanntmachungNach159 : Bool) : Option Ausgang :=
  abFassung ⟨2013, 9, 1⟩ stichtag
    (if (bekanntmachungNach159 && Datum.le ⟨2017, 6, 26⟩ stichtag) || (betroffenerNotar && ueberAusgang && !verletztVerschwiegenheit) then .besteht
     else .ausgeschlossen)

/-- Das Erkenntnis. -/
inductive Erkenntnis165 where
  /-- Freispruch. -/
  | freispruch
  /-- Schuldspruch mit Ordnungsstrafe. -/
  | schuldspruchMitStrafe
  /-- Schuldspruch ohne Strafe (§ 155 Abs 3). -/
  | schuldspruchOhneStrafe
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 165 Abs 4 Satz 1:** Freispruch oder Schuldspruch mit Ordnungsstrafe, sofern nicht nach § 155 Abs 3 von ihr abzusehen ist.
    * @key p165/abs4/satz1 -/
def erkenntnis165 (stichtag : Datum) (schuldig : Bool) (absehen : Wertung) : Option Erkenntnis165 :=
  abFassung ⟨2013, 9, 1⟩ stichtag (if !schuldig then .freispruch else match absehen with
    | .ja => .schuldspruchOhneStrafe
    | .nein => .schuldspruchMitStrafe
    | .offen => .offen)

/-- Ende des Monats für die Zustellung der Ausfertigung. -/
def fristEnde165 (beschluss : Datum) : Ende :=
  Regel.zivilrecht.ende (argKalender .offen) (beschluss.plusMonate 1).toTag

/-- Wem die Ausfertigung des Beschlusses zuzustellen ist. -/
inductive Empfaenger165 where
  /-- Dem Beschuldigten. -/
  | beschuldigter
  /-- Seinem Verteidiger. -/
  | verteidiger
  deriving DecidableEq, Repr

/-- **§ 165 Abs 4 Satz 2:** Die Ausfertigung ist innerhalb eines Monats dem Beschuldigten, mit Verteidiger diesem, zuzustellen; die Folge der Säumnis regelt der Text
    nicht. Gibt (Empfänger, fristgerecht).
    * @key p165/abs4/satz2 -/
def zustellung165 (beschluss zugestellt : Datum) (hatVerteidiger : Bool) : Option (Empfaenger165 × Wertung) :=
  abFassung ⟨2013, 9, 1⟩ beschluss
    (if hatVerteidiger then .verteidiger else .beschuldigter, (fristEnde165 beschluss).rechtzeitig zugestellt.toTag)

/-- Beispiele zur Verhandlung. -/
theorem no_verhandlung_165_beispiele :
    inAbwesenheit165 ⟨2026, 12, 24⟩ true false .nein = some .besteht ∧
    inAbwesenheit165 ⟨2026, 12, 24⟩ true false .ja = some .ausgeschlossen ∧
    inAbwesenheit165 ⟨2026, 12, 24⟩ false false .nein = some .nichtGeregelt ∧
    zuLaden165 ⟨2026, 12, 24⟩ true = some 2 ∧
    zuLaden165 ⟨2026, 12, 24⟩ false = some 1 ∧
    anwesenheit165 ⟨2026, 12, 24⟩ .vertrauensperson true = some .besteht ∧
    anwesenheit165 ⟨2026, 12, 24⟩ .oeffentlichkeit true = some .ausgeschlossen ∧
    mitteilung165 ⟨2026, 12, 24⟩ true true false false = some .besteht ∧
    mitteilung165 ⟨2026, 12, 24⟩ true true true false = some .ausgeschlossen ∧
    mitteilung165 ⟨2026, 12, 24⟩ false true false false = some .ausgeschlossen ∧
    mitteilung165 ⟨2026, 12, 24⟩ true false false false = some .ausgeschlossen ∧
    mitteilung165 ⟨2026, 12, 24⟩ false false false true = some .besteht ∧
    mitteilung165 ⟨2017, 6, 25⟩ false false false true = some .ausgeschlossen ∧
    mitteilung165 ⟨2017, 6, 26⟩ false false false true = some .besteht ∧
    erkenntnis165 ⟨2026, 12, 24⟩ true .ja = some .schuldspruchOhneStrafe ∧
    erkenntnis165 ⟨2026, 12, 24⟩ false .ja = some .freispruch ∧
    zustellung165 ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ true = some (.verteidiger, .ja) ∧
    zustellung165 ⟨2026, 9, 1⟩ ⟨2026, 10, 2⟩ false = some (.beschuldigter, .nein) ∧
    zuLaden165 ⟨2013, 8, 31⟩ true = none := by decide

/-! ## Einspruch und Berufung: §§ 166, 167 -/

/-- Ende der Einspruchsfrist: vierzehn Tage nach der Zustellung; Fristenlauf nach § 165 RStDG (Samstag, Sonntag, Feiertag, Karfreitag; nicht der 24. Dezember). -/
def einspruchEnde166 (zustellung : Datum) : Ende :=
  Regel.zpo126.ende (argKalender .offen) (zustellung.toTag + 14)

/-- **§ 166 Abs 2 Satz 1 mit § 169 Abs 2:** Ist der Einspruch rechtzeitig (dann tritt die Strafverfügung außer Kraft)? `aufgabe`: Tag der Postaufgabe oder der
    Abgabe (Postlauf zählt nicht).
    * @key p166/abs2/satz1
    * @key p169/abs2 -/
def einspruchRechtzeitig166 (zustellung aufgabe : Datum) : Option Wertung :=
  abFassung ⟨2014, 1, 1⟩ zustellung ((einspruchEnde166 zustellung).rechtzeitig aufgabe.toTag)

/-- Ende der Berufungsfrist des § 167 Abs 2: vierzehn Tage, auch vom Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember weiter. -/
def berufungEnde167 (zustellung : Datum) : Ende :=
  Regel.avg33.ende (argKalender .offen) (zustellung.toTag + 14)

/-- **§ 167 Abs 2:** Ist die Berufung rechtzeitig? Die Frist ist nicht verlängerbar; Sonn- und Feiertage hemmen den Lauf nicht; Postlauf zählt nicht.
    * @key p167/abs2/satz1
    * @key p167/abs2/satz2
    * @key p167/abs2/satz3
    * @key p167/abs2/satz4
    * @key p167/abs2/satz5 -/
def berufungRechtzeitig167 (zustellung aufgabe : Datum) : Option Wertung :=
  abFassung ⟨2014, 1, 1⟩ zustellung ((berufungEnde167 zustellung).rechtzeitig aufgabe.toTag)

/-- Beispiele an den Grenzen: 24. Dezember 2026 (Zustellung 10. 12.) und Karfreitag 2027 (Zustellung 12. 3.). -/
theorem no_fristen_berufung_einspruch_beispiele :
    berufungRechtzeitig167 ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = some .ja ∧
    berufungRechtzeitig167 ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = some .nein ∧
    einspruchRechtzeitig166 ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = some .ja ∧
    einspruchRechtzeitig166 ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = some .nein ∧
    berufungRechtzeitig167 ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    berufungRechtzeitig167 ⟨2027, 3, 12⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    einspruchRechtzeitig166 ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    einspruchRechtzeitig166 ⟨2027, 3, 12⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    berufungRechtzeitig167 ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = some .ja ∧
    berufungRechtzeitig167 ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = some .nein ∧
    berufungRechtzeitig167 ⟨2013, 12, 31⟩ ⟨2014, 1, 7⟩ = none := by decide

/-- Der Beschluss der Kammer, gegen den ein Rechtsmittel in Frage kommt. -/
inductive Beschluss167 where
  /-- Beschluss mit Schuldspruch. -/
  | schuldspruch
  /-- Zurückweisung einer Berufung als verspätet oder unzulässig. -/
  | zurueckweisung
  /-- Ein anderer Beschluss im Standesverfahren. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Rechtsweg. -/
structure Weg167 where
  /-- Berufung (sonst Beschwerde). -/
  berufung : Bool
  /-- Beim Oberlandesgericht als Disziplinargericht für Notare. -/
  oberlandesgericht : Bool
  /-- Ein weiterer Rechtszug gegen die Entscheidung. -/
  weitererRechtszug : Bool
  deriving DecidableEq, Repr

/-- **§ 167 Abs 1, 3 Satz 3 und 4:** Welches Rechtsmittel dem Beschuldigten zusteht: Berufung gegen den Schuldspruch, Beschwerde gegen die Zurückweisung, beide an
    das Oberlandesgericht ohne weiteren Rechtszug; andere Beschlüsse sind nicht gesondert anfechtbar. Die Berufung ist bei der Notariatskammer einzubringen.
    * @key p167/abs1/satz1
    * @key p167/abs1/satz3
    * @key p167/abs3/satz3
    * @key p167/abs4 -/
def rechtsmittel167 (stichtag : Datum) (b : Beschluss167) (beschuldigter : Bool) : Option (Option Weg167) :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if !beschuldigter then none else match b with
    | .schuldspruch => some ⟨true, true, false⟩
    | .zurueckweisung => some ⟨false, true, false⟩
    | .sonstiger => none)

/-- **§ 167 Abs 1 Satz 2:** Gilt im Verfahren der III. Abschnitt (Disziplinarverfahren)? Auf das Verfahren vor dem Oberlandesgericht als
    Disziplinargericht; die Maßgabe zum Rechtszug (Satz 3) trägt `rechtsmittel167`.
    * @key p167/abs1/satz2 -/
def abschnittIIIAnwendbar167 (stichtag : Datum) (verfahrenVorOlgDisziplinargericht : Bool) : Option Ausgang :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if verfahrenVorOlgDisziplinargericht then .besteht else .nichtGeregelt)

/-- Was mit einer Berufung geschieht. -/
inductive Behandlung167 where
  /-- Aufschiebende Wirkung. -/
  | aufschiebend
  /-- Von der Notariatskammer zurückzuweisen. -/
  | zurueckweisen
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 167 Abs 3 Satz 1 und 2:** Rechtzeitige Berufungen haben aufschiebende Wirkung; verspätete oder unzulässige weist die Kammer zurück.
    * @key p167/abs3/satz1
    * @key p167/abs3/satz2 -/
def behandlung167 (stichtag : Datum) (rechtzeitig : Wertung) (zulaessig : Bool) : Option Behandlung167 :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if !zulaessig then .zurueckweisen else match rechtzeitig with
    | .ja => .aufschiebend
    | .nein => .zurueckweisen
    | .offen => .offen)

/-- Beispiele zum Rechtsweg. -/
theorem no_rechtsmittel_167_beispiele :
    rechtsmittel167 ⟨2026, 12, 24⟩ .schuldspruch true = some (some ⟨true, true, false⟩) ∧
    rechtsmittel167 ⟨2026, 12, 24⟩ .zurueckweisung true = some (some ⟨false, true, false⟩) ∧
    rechtsmittel167 ⟨2026, 12, 24⟩ .sonstiger true = some none ∧
    rechtsmittel167 ⟨2026, 12, 24⟩ .schuldspruch false = some none ∧
    abschnittIIIAnwendbar167 ⟨2026, 12, 24⟩ true = some .besteht ∧
    abschnittIIIAnwendbar167 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    abschnittIIIAnwendbar167 ⟨2014, 1, 1⟩ true = some .besteht ∧
    abschnittIIIAnwendbar167 ⟨2013, 12, 31⟩ true = none ∧
    behandlung167 ⟨2026, 12, 24⟩ .ja true = some .aufschiebend ∧
    behandlung167 ⟨2026, 12, 24⟩ .nein true = some .zurueckweisen ∧
    behandlung167 ⟨2026, 12, 24⟩ .ja false = some .zurueckweisen ∧
    behandlung167 ⟨2026, 12, 24⟩ .offen true = some .offen ∧
    behandlung167 ⟨2013, 12, 31⟩ .ja true = none := by decide

/-! ## Datenschutz und öffentliche Verhandlung: §§ 168, 170 -/

/-- **§ 168 Abs 2:** Information oder Auskunft aufschieben, einschränken oder unterlassen: nur soweit und solange unbedingt erforderlich und verhältnismäßig.
    * @key p168/abs2 -/
def aufschub168 (stichtag : Datum) (unbedingtErforderlich verhaeltnismaessig : Wertung) : Option Wertung :=
  abFassung ⟨2018, 5, 25⟩ stichtag (Wertung.und unbedingtErforderlich verhaeltnismaessig)

/-- Die Öffentlichkeit der Verhandlung vor dem Obersten Gerichtshof. -/
inductive Oeffentlichkeit170 where
  /-- Öffentlich. -/
  | oeffentlich
  /-- Die Öffentlichkeit darf aus den Gründen des § 229 StPO ausgeschlossen werden. -/
  | darfAusgeschlossenWerden
  /-- Ob Gründe vorliegen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 170 Abs 2:** Vor den Disziplinarsenaten des Obersten Gerichtshofs ist die Verhandlung auf Antrag des Beschuldigten öffentlich; die Gründe des § 229 StPO
    erlauben den Ausschluss (Befugnis, keine Pflicht). Für die anderen Senate regelt Abs 2 nichts.
    * @key p170/abs2/satz1
    * @key p170/abs2/satz2 -/
def oeffentlich170 (stichtag : Datum) (ogh antragBeschuldigter : Bool) (gruende229 : Wertung) : Option (Option Oeffentlichkeit170) :=
  abFassung ⟨2010, 1, 1⟩ stichtag
    (if ogh && antragBeschuldigter then some (match gruende229 with
      | .ja => .darfAusgeschlossenWerden
      | .nein => .oeffentlich
      | .offen => .offen) else none)

/-- Beispiele zu Datenschutz und Öffentlichkeit. -/
theorem no_datenschutz_168_beispiele :
    aufschub168 ⟨2026, 12, 24⟩ .ja .ja = some .ja ∧
    aufschub168 ⟨2026, 12, 24⟩ .ja .nein = some .nein ∧
    aufschub168 ⟨2026, 12, 24⟩ .offen .ja = some .offen ∧
    oeffentlich170 ⟨2026, 12, 24⟩ true true .nein = some (some .oeffentlich) ∧
    oeffentlich170 ⟨2026, 12, 24⟩ true true .ja = some (some .darfAusgeschlossenWerden) ∧
    oeffentlich170 ⟨2026, 12, 24⟩ true true .offen = some (some .offen) ∧
    oeffentlich170 ⟨2026, 12, 24⟩ true false .nein = some none ∧
    oeffentlich170 ⟨2026, 12, 24⟩ false true .nein = some none ∧
    fortsetzen169 ⟨2026, 12, 24⟩ true = some .besteht ∧
    fortsetzen169 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    aufschub168 ⟨2018, 5, 24⟩ .ja .ja = none := by decide

/-! ## Veröffentlichung: § 159 Abs 3 -/

/-- Was die Kammer zu veröffentlichen hat. -/
inductive Veroeffentlichung159 where
  /-- Mit Namen (Art und Wesen des Verstoßes, Identität, Strafe). -/
  | mitName
  /-- Anonymisiert. -/
  | anonym
  /-- Gar nicht (auch anonymisiert unverhältnismäßig wegen Geringfügigkeit). -/
  | keine
  /-- Die Vorschrift greift nicht. -/
  | nichtGeregelt
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 159 Abs 3:** Nur bei rechtskräftiger Verurteilung wegen eines Verstoßes gegen die Geldwäsche- oder Terrorismusfinanzierungsbestimmungen.
    * @key p159/abs3/satz1
    * @key p159/abs3/satz2
    * @key p159/abs3/satz3 -/
def veroeffentlichung159 (stichtag : Datum) (rechtskraeftigWegenGeldwaesche : Bool) (identitaetUnverhaeltnismaessig anonymUnverhaeltnismaessig : Wertung) :
    Option Veroeffentlichung159 :=
  abFassung ⟨2017, 6, 26⟩ stichtag (if !rechtskraeftigWegenGeldwaesche then .nichtGeregelt else match identitaetUnverhaeltnismaessig with
    | .nein => .mitName
    | .offen => .offen
    | .ja => (match anonymUnverhaeltnismaessig with
        | .nein => .anonym
        | .ja => .keine
        | .offen => .offen))

/-- **§ 159 Abs 3 Satz 1:** Die Veröffentlichung bleibt mindestens fünf Jahre bereitzustellen; das früheste zulässige Ende.
    * @key p159/abs3/satz1 -/
def fruehestesEnde159 (veroeffentlicht : Datum) : Option Datum :=
  abFassung ⟨2017, 6, 26⟩ veroeffentlicht (veroeffentlicht.plusJahre 5)

/-- Beispiele zur Veröffentlichung. -/
theorem no_veroeffentlichung_159_beispiele :
    veroeffentlichung159 ⟨2026, 12, 24⟩ true .nein .ja = some .mitName ∧
    veroeffentlichung159 ⟨2026, 12, 24⟩ true .ja .nein = some .anonym ∧
    veroeffentlichung159 ⟨2026, 12, 24⟩ true .ja .ja = some .keine ∧
    veroeffentlichung159 ⟨2026, 12, 24⟩ true .offen .ja = some .offen ∧
    veroeffentlichung159 ⟨2026, 12, 24⟩ false .nein .nein = some .nichtGeregelt ∧
    fruehestesEnde159 ⟨2026, 12, 24⟩ = some ⟨2031, 12, 24⟩ ∧
    fruehestesEnde159 ⟨2017, 6, 25⟩ = none := by decide

/-! ## Stichtage und Randfälle -/

/-- Jede Funktion am ersten Tag ihrer Fassung und am Tag davor. -/
theorem no_p6_stichtage_standesverfahren :
    (zustaendig157 ⟨1983, 1, 1⟩ .disziplinarvergehen false false).isSome = true ∧
    (zustaendig157 ⟨1982, 12, 31⟩ .disziplinarvergehen false false).isNone = true ∧
    (massgeblicherOrt157 ⟨2017, 6, 26⟩ [(⟨2000, 1, 1⟩, 1)] ⟨2010, 1, 1⟩).isSome = true ∧
    (massgeblicherOrt157 ⟨2017, 6, 25⟩ [(⟨2000, 1, 1⟩, 1)] ⟨2010, 1, 1⟩).isNone = true ∧
    (zulaessig161 ⟨2025, 9, 1⟩ .beschuldigung .bekanntgeben .nein false .nein).isSome = true ∧
    (zulaessig161 ⟨2025, 8, 31⟩ .beschuldigung .bekanntgeben .nein false .nein).isNone = true ∧
    (fortsetzen169 ⟨2014, 1, 1⟩ true).isSome = true ∧
    (fortsetzen169 ⟨2013, 12, 31⟩ true).isNone = true ∧
    (kommissaerZulaessig161 ⟨2025, 9, 1⟩ true false false false).isSome = true ∧
    (kommissaerZulaessig161 ⟨2025, 8, 31⟩ true false false false).isNone = true ∧
    (ausgeschlossen164 ⟨2014, 1, 1⟩ true false false false).isSome = true ∧
    (ausgeschlossen164 ⟨2013, 12, 31⟩ true false false false).isNone = true ∧
    (ablehnung164 ⟨2014, 1, 1⟩ (.ohneGruende false)).isSome = true ∧
    (ablehnung164 ⟨2013, 12, 31⟩ (.ohneGruende false)).isNone = true ∧
    (uebertragung164 ⟨2014, 1, 1⟩ true true false).isSome = true ∧
    (uebertragung164 ⟨2013, 12, 31⟩ true true false).isNone = true ∧
    (information162 ⟨2017, 1, 1⟩ .nein).isSome = true ∧
    (information162 ⟨2016, 12, 31⟩ .nein).isNone = true ∧
    (vernehmungEntbehrlich162 ⟨2017, 1, 1⟩ true false false).isSome = true ∧
    (vernehmungEntbehrlich162 ⟨2016, 12, 31⟩ true false false).isNone = true ∧
    (zwangsmittel162 ⟨2017, 1, 1⟩ true).isSome = true ∧
    (zwangsmittel162 ⟨2016, 12, 31⟩ true).isNone = true ∧
    (verteidigerZulaessig162 ⟨2017, 1, 1⟩ .notar).isSome = true ∧
    (verteidigerZulaessig162 ⟨2016, 12, 31⟩ .notar).isNone = true ∧
    (akteneinsicht163 ⟨1983, 1, 1⟩ true .ja).isSome = true ∧
    (akteneinsicht163 ⟨1982, 12, 31⟩ true .ja).isNone = true ∧
    (inAbwesenheit165 ⟨2013, 9, 1⟩ true false .nein).isSome = true ∧
    (inAbwesenheit165 ⟨2013, 8, 31⟩ true false .nein).isNone = true ∧
    (zuLaden165 ⟨2013, 9, 1⟩ true).isSome = true ∧
    (zuLaden165 ⟨2013, 8, 31⟩ true).isNone = true ∧
    (anwesenheit165 ⟨2013, 9, 1⟩ .oeffentlichkeit false).isSome = true ∧
    (anwesenheit165 ⟨2013, 8, 31⟩ .oeffentlichkeit false).isNone = true ∧
    (mitteilung165 ⟨2013, 9, 1⟩ true true false false).isSome = true ∧
    (mitteilung165 ⟨2013, 8, 31⟩ true true false false).isNone = true ∧
    (erkenntnis165 ⟨2013, 9, 1⟩ true .ja).isSome = true ∧
    (erkenntnis165 ⟨2013, 8, 31⟩ true .ja).isNone = true ∧
    (zustellung165 ⟨2013, 9, 1⟩ ⟨2026, 1, 1⟩ true).isSome = true ∧
    (zustellung165 ⟨2013, 8, 31⟩ ⟨2026, 1, 1⟩ true).isNone = true ∧
    (einspruchRechtzeitig166 ⟨2014, 1, 1⟩ ⟨2026, 1, 1⟩).isSome = true ∧
    (einspruchRechtzeitig166 ⟨2013, 12, 31⟩ ⟨2026, 1, 1⟩).isNone = true ∧
    (berufungRechtzeitig167 ⟨2014, 1, 1⟩ ⟨2026, 1, 1⟩).isSome = true ∧
    (berufungRechtzeitig167 ⟨2013, 12, 31⟩ ⟨2026, 1, 1⟩).isNone = true ∧
    (rechtsmittel167 ⟨2014, 1, 1⟩ .schuldspruch true).isSome = true ∧
    (rechtsmittel167 ⟨2013, 12, 31⟩ .schuldspruch true).isNone = true ∧
    (behandlung167 ⟨2014, 1, 1⟩ .ja true).isSome = true ∧
    (behandlung167 ⟨2013, 12, 31⟩ .ja true).isNone = true ∧
    (aufschub168 ⟨2018, 5, 25⟩ .ja .ja).isSome = true ∧
    (aufschub168 ⟨2018, 5, 24⟩ .ja .ja).isNone = true ∧
    (oeffentlich170 ⟨2010, 1, 1⟩ true true .nein).isSome = true ∧
    (oeffentlich170 ⟨2009, 12, 31⟩ true true .nein).isNone = true ∧
    (veroeffentlichung159 ⟨2017, 6, 26⟩ true .nein .nein).isSome = true ∧
    (veroeffentlichung159 ⟨2017, 6, 25⟩ true .nein .nein).isNone = true ∧
    (fruehestesEnde159 ⟨2017, 6, 26⟩).isSome = true ∧
    (fruehestesEnde159 ⟨2017, 6, 25⟩).isNone = true := by decide

/-- Randfälle: Grenzen, Karfreitag bei offener Wertung und die übrigen Zweige. -/
theorem no_p6_raender_standesverfahren :
    zulaessig161 ⟨2026, 12, 24⟩ .beschuldigung .erkennen .nein false .nein = some .nichtGeregelt ∧
    ablehnung164 ⟨2026, 12, 24⟩ (.mitGruenden .ja) = some (.besteht, true) ∧
    ablehnung164 ⟨2026, 12, 24⟩ (.mitGruenden .nein) = some (.ausgeschlossen, true) ∧
    anwesenheit165 ⟨2026, 12, 24⟩ .vertrauensperson false = some .nichtGeregelt ∧
    erkenntnis165 ⟨2026, 12, 24⟩ true .nein = some .schuldspruchMitStrafe ∧
    zustellung165 ⟨2027, 2, 26⟩ ⟨2027, 3, 29⟩ false = some (.beschuldigter, .offen) := by decide

end AustrianLawLean.NO.Standesverfahren
