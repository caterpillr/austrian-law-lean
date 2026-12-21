import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verteidiger
import AustrianLawLean.StPO.Privatanklaeger
import AustrianLawLean.StPO.EinspruchAnklageschrift
import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Vorbereitungen zur Hauptverhandlung (§§ 220 bis 223, 226, 227 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 220 (`NOR40092953`), § 221 (`NOR40202507`), § 222 (`NOR40164030`), § 223 (`NOR12030527`), § 226 (`NOR40092956`), § 227 (`NOR40092957`).

Das Modul rechnet das 13. Hauptstück bis zur Hauptverhandlung: **wer Beteiligter des Hauptverfahrens ist** (§ 220), **wen das Gericht zur Hauptverhandlung lädt und verständigt** und welche **Vorbereitungsfrist** dem Angeklagten bleiben muss (§ 221: acht Tage, 14 Tage bei längerer Dauer; zwei Enden nach § 84 Abs 1 Z 3 und 5, `StPO.Fristberechnung84`), **welche Beweisanträge vor der Hauptverhandlung** zu stellen sind und was der Vorsitzende damit tut (§ 222), **wann die Hauptverhandlung vertagt werden kann** (§ 226) und **was der Rücktritt von der Anklage und das Zurückziehen mit neuer Anklageschrift bewirken** (§ 227). Brücken führen zu `StPO.Verteidiger` (notwendige Verteidigung), `StPO.Privatanklaeger` (§ 72 Abs 3), `StPO.EinspruchAnklageschrift` (Einspruchsfrist gegen die neue Anklageschrift) und `StPO.SachlicheZustaendigkeit` (§ 32 Abs 2).

Zitate:
* **§ 220 StPO:**
  * § 220: „Beteiligte des Hauptverfahrens sind neben der Staatsanwaltschaft (§ 210 Abs. 2) der Angeklagte (§ 48 Abs. 1 Z 2), der Haftungsbeteiligte (§ 64), der Privatankläger (§ 71), der Subsidiarankläger (§ 72) sowie der Privatbeteiligte (§ 67).“
* **§ 221 StPO:**
  * § 221 Abs 1 Satz 1: „Zur Hauptverhandlung sind die Beteiligten sowie deren Vertreter zu laden.“
  * § 221 Abs 1 Satz 2: „Die Ladung des Angeklagten hat die Androhung zu enthalten, dass im Falle seines Nichterscheinens je nach den Umständen entweder die Hauptverhandlung und Urteilsfällung in seiner Abwesenheit vorgenommen oder seine Vorführung angeordnet oder, falls dies nicht zeitgerecht möglich ist, die Hauptverhandlung auf seine Kosten vertagt und er zur Verhandlung vorgeführt wird.“
  * § 221 Abs 1 Satz 3: „Vom Termin der Hauptverhandlung sind gegebenenfalls die Einrichtung, die Prozessbegleitung gewährt, und ein Bewährungshelfer sowie die Kriminalpolizei, soweit sie darum ersucht hat, zu verständigen.“
  * § 221 Abs 1 Satz 4: „Opfer sind vom Termin der Hauptverhandlung nur zu verständigen, soweit sie dies im Rahmen einer Vernehmung nach § 165 verlangt haben und nicht ohnedies im Wege einer Ladung als Zeuge oder der ihnen gewährten Prozessbegleitung von diesem Termin Kenntnis erhalten.“
  * § 221 Abs 1 Satz 5: „Erforderlichenfalls ist für die Bestellung eines Verteidigers und die Beiziehung eines Dolmetschers Vorsorge zu treffen (§§ 61 und 126).“
  * § 221 Abs 1 Satz 6: „Die Ladung von Privatbeteiligten darf insoweit unterbleiben, als diese einem Auftrag gemäß § 10 des Zustellgesetzes nicht entsprochen oder auf ihr Recht, während der Hauptverhandlung anwesend zu sein, verzichtet haben.“
  * § 221 Abs 1 Satz 7: „Gleiches gilt unabhängig von diesen Voraussetzungen, wenn eine Ausforschung des Aufenthalts von Opfern und Privatbeteiligten oder die Zustellung einer Ladung oder Verständigung an diese im Rechtshilfeweg zu einer erheblichen Verzögerung des Verfahrens, insbesondere einer bedeutenden Verlängerung der Haft des Angeklagten führen würde.“
  * § 221 Abs 2 Satz 1: „Der Vorsitzende hat den Tag der Hauptverhandlung in der Art zu bestimmen, dass dem Angeklagten und seinem Verteidiger bei sonstiger Nichtigkeit von der Zustellung der Ladung (§§ 61 Abs. 3 und 63) eine Frist von wenigstens acht Tagen, im Fall des Abs. 4 jedoch 14 Tagen zur Vorbereitung der Verteidigung bleibt, sofern diese nicht selbst in eine Verkürzung dieser Frist einwilligen.“
  * § 221 Abs 2 Satz 2: „Durch den Wechsel der Person des Verteidigers wird die dem Verteidiger zustehende Vorbereitungsfrist nicht verlängert.“
  * § 221 Abs 2 Satz 3: „Die Ladung von Zeugen, Sachverständigen und Dolmetschern soll grundsätzlich so erfolgen, dass zwischen der Zustellung und dem Tag, an dem ihre Anwesenheit in der Hauptverhandlung erforderlich ist, eine Frist von wenigstens drei Tagen liegt.“
  * § 221 Abs 3: „Die Hauptverhandlung findet grundsätzlich am Sitz des Landesgerichts statt; zu Zwecken der Wahrheitsfindung kann der Vorsitzende die Hauptverhandlung an einem anderen im Sprengel des Landesgerichts gelegenen Ort durchführen.“
  * § 221 Abs 4 Satz 1: „Ist zu erwarten, dass die Hauptverhandlung von längerer Dauer sein wird, so ist für den Fall der Verhinderung eines Richters oder Schöffen die erforderliche Anzahl von Ersatzrichtern und Ersatzschöffen, und zwar nach der in der Geschäftsverteilung beziehungsweise Dienstliste (§§ 13 und 14 des Geschworenen- und Schöffengesetzes – GSchG, BGBl. Nr. 256/1990) zu bestimmenden Reihenfolge zu laden.“
  * § 221 Abs 4 Satz 2: „Auf § 32 Abs. 2 ist Bedacht zu nehmen.“
* **§ 222 StPO:**
  * § 222 Abs 1 Satz 1: „Beweise, die nicht bereits nach der Anklageschrift oder dem über den Einspruch ergangenen Beschluss aufzunehmen sind, sollen Beteiligte des Verfahrens so rechtzeitig beantragen (§ 55 Abs. 1), dass die Beweisaufnahme noch zum Termin der Hauptverhandlung vorgenommen werden kann.“
  * § 222 Abs 1 Satz 2: „Der Antrag ist in so vielen Ausfertigungen einzubringen, dass jedem der Beteiligten eine Ausfertigung zugestellt werden kann.“
  * § 222 Abs 2 Satz 1: „Ist dem Antrag stattzugeben, so hat der Vorsitzende die Liste der neuen Beweismittel samt jeweiligem Beweisthema den übrigen Beteiligten längstens drei Tage vor der Hauptverhandlung mitzuteilen.“
  * § 222 Abs 2 Satz 2: „Im gegenteiligen Fall hat der Vorsitzende die Entscheidung über den Beweisantrag einer erneuten Antragstellung in der Hauptverhandlung vorzubehalten (§ 238) und davon den Antragsteller und die übrigen Beteiligten durch Zustellung einer Ausfertigung des Antrags (Abs. 1 letzter Satz) zu verständigen.“
  * § 222 Abs 3 Satz 1: „Dem Verteidiger steht es auch frei, eine schriftliche Gegenäußerung (§ 244 Abs. 3) zur Anklageschrift einzubringen, in die er die Anträge gemäß Abs. 1 aufzunehmen hat.“
  * § 222 Abs 3 Satz 2: „Für eine solche Gegenäußerung gilt Abs. 1; stützt sich die Anklageschrift auf Befund und Gutachten eines Sachverständigen, so kann der Gegenäußerung eine Stellungnahme samt Schlussfolgerungen einer Person mit besonderem Fachwissen zur Begründung eines Beweisantrags nach Abs. 1 angeschlossen werden.“
* **§ 223 StPO:**
  * § 223: „(Aufgehoben)“
* **§ 226 StPO:**
  * § 226 Abs 1 Satz 1: „Die Hauptverhandlung kann auf Antrag eines Beteiligten des Verfahrens oder von Amts wegen durch Beschluss des Vorsitzenden vertagt werden, wenn“
  * § 226 Abs 1 Z 1: „sich dem rechtzeitigen Erscheinen eines Beteiligten ein für ihn unabwendbares oder doch ein sehr erhebliches Hindernis entgegenstellt;“
  * § 226 Abs 1 Z 2: „das Gericht durch anderweitige unaufschiebbare Amtshandlungen oder aus sonstigen wichtigen Gründen an der Durchführung der Hauptverhandlung verhindert ist;“
  * § 226 Abs 1 Z 3: „eine in der Hauptverhandlung nicht sofort durchführbare, für die Urteilsfällung jedoch wesentliche Beweisaufnahme angeordnet wird;“
  * § 226 Abs 1 Z 4: „die Hauptverhandlung aus anderen Gründen nicht geschlossen werden kann.“
  * § 226 Abs 2: „Ein Antrag auf Vertagung ist zu begründen, gegebenenfalls vorhandene Bescheinigungsmittel sind vorzulegen.“
  * § 226 Abs 3 Satz 1: „Wegen einer Verhinderung des Verteidigers findet eine Vertagung nur dann statt, wenn das Hindernis dem Angeklagten oder dem Gericht so spät bekannt wurde, dass ein anderer Verteidiger nicht mehr bestellt werden konnte.“
  * § 226 Abs 3 Satz 2: „Wegen Verhinderung anderer Beteiligter als des Angeklagten findet eine Vertagung nur statt, soweit dies nicht zu einer erheblichen Verzögerung des Verfahrens, insbesondere einer bedeutenden Verlängerung der Haft des Angeklagten führen würde.“
  * § 226 Abs 4: „Gegen einen Beschluss gemäß Abs. 1 steht den Beteiligten ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel nicht zu.“
* **§ 227 StPO:**
  * § 227 Abs 1: „Tritt die Staatsanwaltschaft vor Beginn der Hauptverhandlung von der Anklage zurück, so ist nach § 72 Abs. 3 vorzugehen, im Übrigen jedoch das Verfahren durch Beschluss des Vorsitzenden einzustellen.“
  * § 227 Abs 2 Satz 1: „Die Staatsanwaltschaft hat das Recht, die von ihr eingebrachte Anklageschrift unter gleichzeitiger Einbringung einer neuen zurückzuziehen, wenn dies erforderlich ist, um eine gemeinsame Verfahrensführung wegen neuer Vorwürfe oder einer auf Grund neuer Tatsachen oder Beweismittel geänderten rechtlichen Beurteilung zu ermöglichen.“
  * § 227 Abs 2 Satz 2: „Mit der neuen Anklageschrift ist sodann nach den im 12. Hauptstück enthaltenen Bestimmungen zu verfahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 220: 9 Treffer, alle gelesen; § 221: 68 Treffer, 10 gelesen; § 222: 8 Treffer, alle gelesen; § 223: 0 Treffer (heißt nur: unter dieser Norm ist im RIS nichts verzeichnet); § 226: 22 Treffer, 10 gelesen; § 227: 18 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 58 Treffer zu § 221, 12 zu § 226 und 8 zu § 227 sowie VwGH und VfGH.

* **OGH RS0125789** (`ECLI:AT:OGH0002:2010:RS0125789`, 15Os184/09m (15Os185/09h, 15Os186/09f); 2010-03-17; zu § 220): »Aus § 238 Abs 3 iVm § 86 Abs 3 zweiter Satz StPO ist abzuleiten, dass Zwischenentscheidungen in der Hauptverhandlung - von ausdrücklich gesetzlich normierten Ausnahmen abgesehen (§ 243 Abs 1 StPO) - von Personen, die nicht Beteiligte iSd § 220 StPO sind, nicht angefochten werden können.«
  Gerechnet in `zwischenentscheidungAnfechtbar`.
* **OGH RS0098367** (`ECLI:AT:OGH0002:1989:RS0098367`, 14Os128/89; 2026-10-20; zu § 221): »Bei Ausdehnung der Anklage in der Hauptverhandlung gemäß § 263 StPO besteht ebensowenig ein Recht des Angeklagten auf Wahrung einer Vorbereitungsfrist wie bei einer bloßen Anklagemodifizierung, die die Tatidentität unberührt lässt. Wäre der Angeklagte aber in der Lage gewesen, zur Widerlegung der zusätzlichen Vorwürfe noch etwas vorzubringen oder hätte er sich zu diesem Behufe noch vorbereiten müssen, so wäre es ihm unbenommen gewesen, mit entsprechender Begründung auf Wiedereröffnung des Beweisverfahrens oder Vertagung der Hauptverhandlung anzutragen und ein allfällig abweisendes Zwischenerkenntnis unter den dafür erforderlichen sonstigen Voraussetzungen sodann zum Gegenstand einer Verfahrensrüge nach § 281 Abs 1 Z 4 StPO zu machen.«
  Gerechnet in `vorbereitungsfristErforderlich` (Anklageausdehnung nach § 263; die Frage der Wiedereröffnung des Beweisverfahrens und der Vertagung bleibt nach dem Rechtssatz offen und ist nicht gerechnet).
* **OGH RS0098365** (`ECLI:AT:OGH0002:1976:RS0098365`, 9Os149/76; 2025-11-11; zu § 221): »Aus einer Anklageausdehnung kann ein Verstoß gegen die Vorbereitungsfrist nicht abgeleitet werden (so schon 9 Os 178/66 = EvBl 125/1967).«
  Gerechnet in `vorbereitungsfristErforderlich`.
* **OGH RS0098279** (`ECLI:AT:OGH0002:1972:RS0098279`, 9Os86/72; 2025-11-11; zu § 221): »Die einzige Anordnung des § 221 StPO, deren Verletzung eine Nichtigkeit im Sinne des § 281 Abs 1 Z 3 StPO verwirklicht, regelt (im ersten Satz des Abs 1 des § 221) die Bestimmung des Tages der Hauptverhandlung durch den Vorsitzenden. Sie stellt nicht auf den Zeitpunkt der Versetzung in den Anklagestand ab. Die Vorschrift des § 221 Abs 1 Satz 1 StPO wird durch eine Verurteilung des Angeklagten wegen weiterer Straftaten, auf welche die Anklage vom Staatsanwalt erst in der Hauptverhandlung gemäß § 263 Abs 1 StPO ausgedehnt wurde, nicht verletzt.«
  Gerechnet in `vorbereitungsfristErforderlich`. Der Rechtssatz nennt die Vorschrift „im ersten Satz des Abs 1“ des § 221: die Zählung stammt aus einer älteren Fassung; die Frist steht heute in Abs 2 Satz 1 (die Frage nach dem Anklagestand stellt sich nicht mehr).
* **OGH RS0098329** (`ECLI:AT:OGH0002:1958:RS0098329`, 9Os122/58; 2026-10-20; zu § 221): »Eine trotz Wahrung der Vorschrift des § 221 Abs 1 StPO durch unabwendbare Umstände eingetretene Behinderung in der Vorbereitung der Angeklagten während der ihr gewährleisteten Vorbereitungsfrist kann niemals den Nichtigkeitsgrund der Z 3 des § 281 StPO bilden, sondern nur im Falle der ungerechtfertigten Ablehnung eines sich darauf beziehenden Antrages durch das Erstgericht unter dem Nichtigkeitsgrund der Z 4 des § 281 StPO geltend gemacht werden.«
  Gerechnet in `nichtigkeitsgrundBeiBehinderung`. Der Rechtssatz nennt „§ 221 Abs 1“ (ältere Zählung; gemeint ist die Vorbereitungsfrist, heute Abs 2 Satz 1).
* **OGH RS0098306** (`ECLI:AT:OGH0002:1955:RS0098306`, 5Os380/55; 2026-11-18; zu § 221): »Nur dem Angeklagten, nicht auch dem Verteidiger muss bei sonstiger Nichtigkeit die im § 221 StPO vorgesehene Vorbereitungsfrist zu Gebote stehen.«
  Gerechnet in `nichtigkeitWegenKurzerFrist` (Spannung zum Wortlaut, siehe unten).
* **OGH RS0098369** (`ECLI:AT:OGH0002:1995:RS0098369`, 14Os120/95; 2025-06-04; zu § 221): »War der Angeklagte im Vorverfahren und in der Hauptverhandlung umfassend geständig und wird auch in der Beschwerde die Notwendigkeit einer besonderen Vorbereitung der Verteidigung nicht dargetan, so ist unzweifelhaft erkennbar, daß die Verkürzung der Vorbereitungsfrist auf die Entscheidung keinen dem Angeklagten nachteiligen Einfluß üben konnte.«
  Gerechnet in `nichtigkeitWegenKurzerFrist` und `keinNachteiligerEinfluss` (zweite Spannung, siehe unten).
* **OGH RS0098131** (`ECLI:AT:OGH0002:1992:RS0098131`, 11Os117/92; 2025-07-24; zu § 221): »Ob gemäß dem § 41 Abs 4 StPO für die Hauptverhandlung vor dem Einzelrichter Verteidigerzwang besteht, hängt ausschließlich davon ab, ob die vom Anklagevorwurf umfaßte Tat mit mehr als dreijähriger Freiheitsstrafe bedroht ist. Ist dies der Fall, so bewirkt das Unterlassen der Zuziehung eines Verteidigers in der Hauptverhandlung auch dann absolute Urteilsnichtigkeit nach § 281 Abs 1 Z 1 a StPO, wenn der Schuldspruch schließlich nur wegen einer Tat erging, die nicht mit einer drei Jahre übersteigenden Freiheitsstrafe bedroht ist.«
  Gerechnet in `absoluteNichtigkeitOhneVerteidiger`. Der Rechtssatz nennt § 41 Abs 4 (ältere Fassung); die geltende Regel steht in § 61 Abs 1 Z 5 (`StPO.Verteidiger.hauptverhandlungNotwendig`); gerechnet ist, dass der Anklagevorwurf maßgeblich ist (nicht der Schuldspruch).
* **OGH RS0130225** (`ECLI:AT:OGH0002:2015:RS0130225`, 15Os147/14b; 2022-06-02; zu § 222): »Will der Vorsitzende einem vor Beginn der Hauptverhandlung gestellten Antrag auf Enthebung eines Sachverständigen nicht Folge geben, hat er diesen nicht beschlussmäßig abzuweisen, sondern die (dann dem Senat zukommende) Entscheidung einer erneuten Antragstellung in der Hauptverhandlung vorzubehalten.«
  Gerechnet in `abweisungVorHauptverhandlung`.
* **OGH RS0133044** (`ECLI:AT:OGH0002:2020:RS0133044`, 14Os135/19p (14Os4/20z); 2020-02-25; zu § 222): »Von Privaten beigezogene Personen sind keine Sachverständigen im Sinn der StPO, weshalb ihre Schlussfolgerungen und Meinungen keinen eigenen Beweiswert haben und die Schlussfolgerungen einer privaten Person mit besonderem Fachwissen zur Begründung eines Beweisantrags lediglich im Fall der beabsichtigten Widerlegung eines die Anklage stützenden Sachverständigengutachtens (§ 222 Abs 3 StPO) zu berücksichtigen sind.«
  Gerechnet in `eigenerBeweiswert` und `schlussfolgerungPrivaterBeruecksichtigen`.
* **OGH RS0098392** (`ECLI:AT:OGH0002:1978:RS0098392`, 10Os91/77; 1981-11-03; zu § 222): »Ein Verstoß gegen § 222 StPO ist ohne Nichtigkeitssanktion.«
  Gerechnet in `folgeNichtRechtzeitigerBeweisantrag`.
* **OGH RS0097853** (`ECLI:AT:OGH0002:1956:RS0097853`, 5Os116/56; 1984-12-06; zu § 222): »Weder in der Unterlassung des Einspruches gegen die Anklageschrift, noch in einem nicht rechtzeitig gestellten Antrag auf Vorladung von Zeugen deren Aussagen nach den Anträgen der Anklageschrift in der Hauptverhandlung verlesen werden sollen, kann ein stillschweigendes, nicht mehr zurückziehbares Einverständnis zur Verlesung dieser Zeugenaussagen erblickt werden. Eine derartige Auffassung widerspricht auch den Grundsätzen der Mündlichkeit und Unmittelbarkeit des Verfahrens. Es muß daher jeder Partei in jedem Stadium des Verfahrens unbenommen bleiben, Beweisanträge zu stellen, ohne daß eine Präklusion im Sinne des § 222 StPO eintritt. Die Ablehnung solcher Beweisanträge wäre nur dann gerechtfertigt, wenn diese nur mutwillig zur Verschleppung des Verfahrens gestellt würden.«
  Gerechnet in `folgeNichtRechtzeitigerBeweisantrag` (Präklusion und Ablehnung; die Verlesung nach den Anträgen der Anklageschrift ist nicht gerechnet).
* **OGH RS0132094** (`ECLI:AT:OGH0002:2018:RS0132094`, 14Os39/18v; 2018-07-03; zu § 226): »Eine Vertagung der Hauptverhandlung zum Zweck, Beweisergebnisse abzuwarten, die in einem anderen Strafverfahren erst gewonnen werden sollen, entspricht nicht dem Gesetz.«
  Gerechnet in `vertagungMoeglich`.
* **OGH RS0097914** (`ECLI:AT:OGH0002:1975:RS0097914`, 13Os154/75; 2006-02-17; zu § 226): »Bezüglich eines Angeklagten, dessen Verhandlungsfähigkeit nicht außer Zweifel steht, darf - vor Behebung dieser Zweifel - eine Hauptverhandlung nicht angeordnet werden bzw ist die etwa trotzdem angeordnete Hauptverhandlung zu vertagen.«
  Gerechnet in `verhandlungsfaehigkeitsZweifel`.
* **OGH RS0124430** (`ECLI:AT:OGH0002:2009:RS0124430`, 7Bkd2/08; 2009-02-04; zu § 226): »Der - weder im Disziplinarstatut noch in der subsidiär sinngemäß anzuwendenden Strafprozessordnung (§ 77 Abs 3 DSt) vorgesehene - Unterbrechungsbeschluss stellt sich der Sache nach als Beschluss auf Vertagung der Disziplinarverhandlung auf unbestimmte Zeit (hier: bis zum Vorliegen der bezughabenden Entscheidung des Verfassungsgerichtshofs [§ 15 StPO]) im Sinne des § 276 StPO dar. Nach der dafür geltenden - hier gleichfalls sinngemäße anzuwendenden - Bestimmung des § 226 Abs 4 StPO steht jedoch gegen einen derartigen Beschluss ein Rechtsmittel nicht zu.«
  Gerechnet in `selbstaendigesRechtsmittel` (Disziplinarverfahren, sinngemäße Anwendung).
* **OGH RS0099099** (`ECLI:AT:OGH0002:1991:RS0099099`, 15Os5/91; 2026-09-23; zu § 226): »Nur Beweisanträge, die während der Hauptverhandlung gestellt wurden, können Grundlage einer Verfahrensrüge sein. Anträge, die in Schriftsätzen außerhalb der Hauptverhandlung eingebracht wurden, erfüllen diese Voraussetzungen nur, wenn sie vom Antragsteller in der Hauptverhandlung wiederholt wurden. Eine bloße Verlesung (durch das Gericht) ersetzt die Antragstellung in der Hauptverhandlung nicht. Das gilt auch, wenn sich das Gericht - demnach überflüssig - in einem Zwischenerkenntnis mit dem in den Schriftsätzen enthaltenen Beweisanträgen auseinandersetzte.«
  Gerechnet in `nichtigkeitsgrundZ4Moeglich`.
* **OGH RS0099244** (`ECLI:AT:OGH0002:1959:RS0099244`, 8Os279/59; 2026-03-24; zu § 226): »Voraussetzung für die Geltendmachung des Nichtigkeitsgrundes der Z 4 des § 281 StPO ist ua ein in der Hauptverhandlung gestellter Antrag des Beschwerdeführers. Der Beschwerdeführer kann jedoch auch den von einem anderen (zB vom Staatsanwalt) gestellten Antrag dadurch, dass er sich ihm anschließt, zu seinem eigenen machen.«
  Gerechnet in `nichtigkeitsgrundZ4Moeglich`.
* **OGH RS0098653** (`ECLI:AT:OGH0002:1991:RS0098653`, 15Os4/91; 2012-01-25; zu § 226): »Der Nichtigkeitsgrund des § 281 Abs 1 Z 4 StPO kann nur geltend gemacht werden, wenn der Antrag, dessen Ablehnung den Beschwerdegrund bildet, nach dem Inhalt des Protokolls über die Hauptverhandlung gestellt worden ist.«
  Gerechnet in `nichtigkeitsgrundZ4Moeglich`.
* **OGH RS0098081** (`ECLI:AT:OGH0002:1984:RS0098081`, 13Os82/84; 2008-08-19; zu § 227): »Rücktritt in der Hauptverhandlung ist (auch nach Vertagung über Monatsfrist) mit Freispruch zu erledigen, Zurückziehung der Anklage außerhalb der Hauptverhandlung mit Einstellungsbeschluss.«
  Gerechnet in `erledigungDesRuecktritts`.
* **OGH RS0098086** (`ECLI:AT:OGH0002:1977:RS0098086`, 13Os11/77; 2002-12-05; zu § 227): »Keine Beeinträchtigung der Rechte der Staatsanwaltschaft und damit auch nicht deren Legitimation zu einer Nichtigkeitsbeschwerde, wenn ein Faktum, von dem ein Rücktritt außerhalb der Hauptverhandlung erfolgte, nicht beschlußmäßig eingestellt, sondern (formal unrichtig) hievon gemäß Z 2 des § 259 StPO freigesprochen wurde.«
  Gerechnet in `staatsanwaltschaftBeschwert`.
* **OGH RS0098099** (`ECLI:AT:OGH0002:1959:RS0098099`, 8Os67/59; 2018-06-27; zu § 227): »Zumindest, wenn nicht die Voraussetzungen des § 227 Abs 2 StPO gegeben sind, liegt es nicht in dem Ermessen des Staatsanwaltes, nach Anordnung der Hauptverhandlung das vereinfachte Verfahren durch einen Austausch des Strafantrages im vereinfachten Verfahren gegen eine Anklageschrift in das ordentliche Verfahren überzuleiten. Dies stellt die Vorschrift des § 488 Z 8 StPO außer Zweifel. Dieser Vorgang kann vom OGH nur im Rahmen einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes behoben werden. Einer der im § 281 StPO angeführten Nichtigkeitsgründe wird aber hiedurch nicht begründet. Es kann nicht davon die Rede sein, dass das Strafverfahren deshalb, weil die Staatsanwaltschaft im Zuge eines Einzelrichterverfahrens unzulässigerweise den Strafantrag gegen eine Anklageschrift ausgetauscht hat, ohne den Antrag eines gesetzlichen berechtigten Anklägers eingeleitet oder gegen dessen Willen fortgesetzt worden sei (§ 259 Z 1 StPO). Durch diesen Vorgang ist auch das Verfolgungsrecht der Staatsanwaltschaft nicht ausgeschlossen (§ 281 Z 9b StPO).«
  Gerechnet in `austauschMoeglich` (Strafantrag gegen Anklageschrift nach Anordnung der Hauptverhandlung; der Rechtssatz nennt § 488 Z 8, ältere Fassung).
* **OGH RS0121277** (`ECLI:AT:OGH0002:2006:RS0121277`, 11Os21/06g (11Os71/06k); 2006-09-19; zu § 227): »Ein Austausch der Anklageschrift außerhalb der (vertagten) Hauptverhandlung kann nicht auf die von der Rechtsprechung schon bisher behandelte Verfahrenskonstellation der Zurückweisung einer Strafsache an die erste Instanz nach Urteilsaufhebung beschränkt bleiben, sondern ist in gleicher Weise nach jeder Vertagung bei Vorliegen zwischenzeitiger, die sachliche Zuständigkeit verändernder gerichtlicher Erhebungen vor dem Beginn der nächsten Hauptverhandlung zulässig. Das (Klammer-)Zitat des § 227 StPO in § 224 Abs2 StPO steht diesem Ergebnis nicht entgegen, werden hiemit doch nur die in §227 Abs 1 und Abs 2 StPO bezeichneten Dispositionsbefugnisse des Anklägers als Ausnahme von der Regel genannt, dass die Erörterung der Ergebnisse nachträglicher gerichtlicher Erhebungen der Hauptverhandlung vorbehalten bleibt. Eine zeitliche Beschränkung dieser Befugnisse auf das Zwischenverfahren ist daraus nicht ableitbar.«
  Gerechnet in `austauschMoeglich` (Austausch nach Vertagung).
* **OGH RS0128877** (`ECLI:AT:OGH0002:2013:RS0128877`, 15Ns32/13v; 2013-06-26; zu § 227): »Im Fall der Aussetzung der Entscheidung des Geschworenengerichts (§ 334 Abs 1 StPO) ist eine vor der Verweisung der Sache an ein anderes Geschworenengericht durch den Obersten Gerichtshof (§ 334 Abs 2 StPO) erfolgte Zurückziehung der Anklage (hier: unter gleichzeitiger Einbringung eines Strafantrags; § 227 Abs 2 StPO) unzulässig und vermag keine Wirkung zu entfalten (§ 310 Abs 2 StPO).«
  Gerechnet in `austauschMoeglich` (Geschworenengericht, Aussetzung).
* **OGH RS0111320** (`ECLI:AT:OGH0002:1998:RS0111320`, 11Os126/98 (11Os127/98); 1998-11-03; zu § 227 Abs 1): »In einem nach § 57 StPO getrennt geführten Verfahren steht dem ehemaligen Beschuldigten nach Einstellung gemäß § 227 Abs 1 StPO (hier aus dem Grund des § 34 Abs 2 StPO) nur dann ein Anspruch auf Kostenersatz nach § 393a StPO zu, wenn das konnexe Verfahren nicht mit einem Schuldspruch geendet hat.«
  Gerechnet in `kostenersatzNach393a`.

Gelesen und nicht übernommen:
* RS0074875 (OGH, zu § 220): Es betrifft die Verteidigerpflicht und Art 6 Abs 3 lit c MRK, nicht die Beteiligten des Hauptverfahrens.
* RS0096298, RS0119766 (OGH, zu § 220): Sie betreffen die Bestellung eines Verteidigers im früheren Zwischenverfahren (Untersuchungsrichter, Anklagestand, Ratskammer, § 220 Abs 3 in älterer Fassung); sie gehören zur früheren Gliederung.
* RS0097079, RS0096227 (OGH, zu § 220): Es sind Rechtssätze zur Ratskammer im früheren Zwischenverfahren; es gibt sie nicht mehr.
* RS0096367 (OGH, zu § 220): Es betrifft die Vernehmung des Beschuldigten durch den Einzelrichter im früheren vereinfachten Verfahren und Rechtshilfe; es gehört zur früheren Gliederung.
* RS0108341 (OGH, zu § 220): Es betrifft die Tätigkeit des Untersuchungsrichters nach Schließung der Voruntersuchung; es gibt ihn nicht mehr.
* RS0097387 (OGH, zu § 220): Es betrifft das frühere „Präsidentenverhör“ des § 220 Abs 1 in älterer Fassung und die Ausschließung; das Hauptstück hat diese Regel nicht mehr.
* RS0129952 (OGH, zu § 221): Die Hauptverhandlung ist auch bei mehreren Verhandlungstagen eine Einheit; es sagt zur Vorbereitungsfrist nichts, das sich rechnen ließe (keine Zahl, keine Bedingung).
* RS0126739 (OGH, zu § 221 und § 226): Es betrifft Entschädigungsansprüche nach dem MedienG und die Rücktrittsvermutung des § 71 Abs 6; es gehört zu `StPO.Privatanklaeger` und zum MedienG.
* RS0097942 (OGH, zu § 221): Wer die verspätete Zustellung der Ladung in der Hauptverhandlung nicht gerügt hat, kann die Nichtigkeit dennoch geltend machen. Das Modell hat keine Eingabe „Rüge“; ein Parameter, der nichts ändert, wäre wirkungslos. Der Rechtssatz ist deshalb nur hier festgehalten: Die Nichtigkeit hängt nicht von einer Rüge ab (`nichtigkeitWegenKurzerFrist` kennt keine).
* RS0121297 (OGH, zu § 222): Es betrifft die Beiziehung von Sachverständigen nach der Fachkenntnis der Mitglieder des Spruchkörpers (Nichtigkeitsbeschwerde), nicht § 222.
* RS0098313 (OGH, zu § 222): Es betrifft den Erkundungsbeweis und die Nichtigkeit nach § 281 Abs 1 Z 4; es gehört zu `StPO.Beweisantraege`.
* RS0098393 (OGH, zu § 222): Es stammt aus dem Jahr 1922 und betrifft die Verlesung von Protokollen nach der damaligen Zählung (§ 252/4); ältere Fassung.
* RS0098275 (OGH, zu § 222): Es betrifft § 437 zweiter Satz in älterer Fassung (vereinfachtes Verfahren); ältere Fassung.
* RS0117395 (OGH, zu § 226): Es grenzt Prozessfähigkeit, Verhandlungsfähigkeit und Beteiligungsfähigkeit ab (Begriffe) und sagt, ein Mangel „kann“ einen Verfahrensmangel nach Z 4 bewirken; eine Rechenregel ergibt sich daraus nicht.
* RS0125707 (OGH, zu § 226): Es betrifft die prozessleitende Natur der Verfügung nach § 238 Abs 1 (kein Beschluss im Sinn des § 35 Abs 2); das gehört zu den Bestimmungen über die Hauptverhandlung.
* RS0131479 (OGH, zu § 226): Es betrifft die analoge Anwendung des § 62a Abs 6 VfGG (Verfassungsgerichtshof) nach einer Urteilskassation; es hat mit der Vertagung nichts zu tun.
* RS0124396 (OGH, zu § 227 Abs 1): Es betrifft den Rücktritt „gemäß §§ 227 Abs 1, 447 StPO aF“ (frühere Fassung; Wirkung als Beendigung ohne Privatbeteiligtenanschluss, Beschluss als „bloß deklarativ“, Sperrwirkung). Ob und wie weit der Rechtssatz auf die geltende Fassung übertragbar ist, sagt er selbst nicht; das Modell rechnet die geltende Fassung des Textes (Beschluss des Vorsitzenden) und führt die Frage unten als Wortlautfrage.
* RS0126907 (OGH, zu § 227): Es sagt, der Austausch der Anklageschrift habe „vor allem prozessökonomische Bedeutung“; das ist eine Wertung ohne Rechenregel.
* RS0097966 (OGH, zu § 227): Es stammt aus dem Jahr 1937 und betrifft die Kosten des Subsidiarklägers nach Wiederübernahme der Verfolgung (frühere Gliederung).
* RS0096698 (OGH, zu § 227): Es betrifft die örtliche Zuständigkeit nach § 219 (nicht in diesem Paket) und deren Perpetuierung.

## Spannungen

### Wortlaut: „dem Angeklagten und seinem Verteidiger bei sonstiger Nichtigkeit“ (§ 221 Abs 2 Satz 1); Rechtssatz: nur dem Angeklagten (RS0098306)
**Art:** Einschränkung

**Wortlaut:** § 221 Abs 2 Satz 1 „Der Vorsitzende hat den Tag der Hauptverhandlung in der Art zu bestimmen, dass dem Angeklagten und seinem Verteidiger bei sonstiger Nichtigkeit von der Zustellung der Ladung (§§ 61 Abs. 3 und 63) eine Frist von wenigstens acht Tagen, im Fall des Abs. 4 jedoch 14 Tagen zur Vorbereitung der Verteidigung bleibt, sofern diese nicht selbst in eine Verkürzung dieser Frist einwilligen.“ (NOR40202507)

**Rechtsprechung:** OGH RS0098306 (`ECLI:AT:OGH0002:1955:RS0098306`), 2026-11-18: »Nur dem Angeklagten, nicht auch dem Verteidiger muss bei sonstiger Nichtigkeit die im § 221 StPO vorgesehene Vorbereitungsfrist zu Gebote stehen.«

**Modell:** Beide Lesarten stehen nebeneinander: `nichtigkeitWegenKurzerFrist` hat die Eingabe Lesart (Wortlaut: bei Verletzung der Frist gegenüber dem Angeklagten und dem Verteidiger Nichtigkeit; Rechtssatz: nur gegenüber dem Angeklagten, für den Verteidiger ausgeschlossen).

### Wortlaut: „bei sonstiger Nichtigkeit“ ohne Einflussprüfung (§ 221 Abs 2 Satz 1); Rechtssatz: Verkürzung ohne nachteiligen Einfluss (RS0098369)
**Art:** Einschränkung

**Wortlaut:** Wie oben: „bei sonstiger Nichtigkeit … eine Frist von wenigstens acht Tagen“ (NOR40202507).

**Rechtsprechung:** OGH RS0098369 (`ECLI:AT:OGH0002:1995:RS0098369`), 2025-06-04: »War der Angeklagte im Vorverfahren und in der Hauptverhandlung umfassend geständig und wird auch in der Beschwerde die Notwendigkeit einer besonderen Vorbereitung der Verteidigung nicht dargetan, so ist unzweifelhaft erkennbar, daß die Verkürzung der Vorbereitungsfrist auf die Entscheidung keinen dem Angeklagten nachteiligen Einfluß üben konnte.«

**Modell:** Dieselbe Lesart: Nach dem Wortlaut ist die Nichtigkeit nicht an einen Einfluss auf die Entscheidung gebunden; nach dem Rechtssatz bleibt die Verkürzung folgenlos, wenn unzweifelhaft erkennbar ist, dass sie keinen nachteiligen Einfluss üben konnte (`keinNachteiligerEinfluss`: umfassend geständig und keine besondere Vorbereitung dargetan). Der Rechtssatz sagt nicht ausdrücklich „Nichtigkeit entfällt“; er stellt fest, der Einfluss sei auszuschließen. Das Modell liest das als Ausschluss der Nichtigkeit und trägt die Lesart als Eingabe. Der Rechtssatz nennt eine hinreichende Bedingung für den fehlenden Nachteil; fehlt eine der beiden Voraussetzungen, folgt daraus kein nachteiliger Einfluss, das Ergebnis ist `offen` (`keinNachteiligerEinfluss`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Wenigstens acht Tage … bleibt‘ (§ 221 Abs 2 Satz 1):** Der Text sagt nicht, ob der Tag der Hauptverhandlung selbst noch zur Frist zählt oder die Frist vorher abgelaufen sein muss. Das Modell führt beide Lesarten (`Zaehlung`): Die Frist beginnt nach § 84 Abs 1 Z 3 mit dem Tag nach der Zustellung; die Hauptverhandlung muss entweder nach dem Fristende liegen oder darf am Fristende stattfinden.
* **Verschiebung des Fristendes nach § 84 Abs 1 Z 5:** Der Text nennt die Vorbereitungsfrist eine „Frist“, die „bleibt“; ob eine solche Mindestfrist, die zurückgerechnet gegen den Verhandlungstag läuft, auf den nächsten Werktag rückt, sagt § 84 nicht. Das Modell führt beide Enden (rechnerisch und verschoben, `Ende`); dazwischen ist das Ergebnis offen.
* **‚Längstens drei Tage vor der Hauptverhandlung‘ (§ 222 Abs 2 Satz 1):** Gemeint ist nach dem Sinn („mitzuteilen“) eine Frist, die spätestens drei Tage vor der Hauptverhandlung liegt; das Modell liest „längstens“ als „spätestens“ und rechnet die Mindestfrist von drei Tagen zwischen Mitteilung und Hauptverhandlung wie bei § 221 (`mitteilungRechtzeitig`).
* **‚Soll‘ in § 221 Abs 2 Satz 3 und § 222 Abs 1 Satz 1:** Die Sollvorschriften (Ladung von Zeugen drei Tage vor; Beweisanträge so rechtzeitig, dass die Beweisaufnahme noch möglich ist) nennen keine Rechtsfolge. Das Modell rechnet nur, ob die Sollfrist eingehalten ist (`zeugenladungSollfrist`), und für § 222 die Folgen, die die Rechtssätze ausschließen (`folgeNichtRechtzeitigerBeweisantrag`).
* **‚Gleiches gilt‘ in § 221 Abs 1 Satz 7:** Satz 7 überträgt die Ausnahme auf Opfer und Privatbeteiligte bei erheblicher Verzögerung; für Opfer betrifft sie die Verständigung (Satz 4), für Privatbeteiligte die Ladung (Satz 6). Das Modell wendet Satz 7 so an.
* **‚In die er die Anträge gemäß Abs. 1 aufzunehmen hat‘ (§ 222 Abs 3 Satz 1):** Der Text nennt für die Pflicht des Verteidigers keine Rechtsfolge; das Modell rechnet nur das Recht zur Gegenäußerung (`gegenaeusserungMoeglich`).
* **‚Im Übrigen‘ in § 227 Abs 1:** Der Text sagt nicht, in welchen Fällen § 72 Abs 3 „vorzugehen“ ist, und nicht, ob „im Übrigen“ bedeutet ‚soweit nach § 72 Abs 3 nichts zu veranlassen ist‘ oder ‚darüber hinaus in jedem Fall‘. Das Modell übernimmt die Antwort der Brücke `StPO.Privatanklaeger.verstaendigungErforderlich` und führt die Lesart als Eingabe (`einstellungDurchVorsitzenden`, Voreinstellung der Wertung: `offen`): Die Lesarten gehen nur auseinander, wenn nach § 72 Abs 3 vorzugehen ist; dann ist das Ergebnis `offen`.
* **Rücktritt als Beendigung (RS0124396):** Ob der Rücktritt vor der Hauptverhandlung das Verfahren auch ohne Beschluss beendet (Rechtssatz zur Fassung §§ 227 Abs 1, 447 aF), sagt der geltende Text nicht; das Modell rechnet nur den Beschluss.

## Befunde

* **Beteiligte (`beteiligter_beispiele`):** Staatsanwaltschaft, Angeklagter, Haftungsbeteiligter, Privatankläger, Subsidiarankläger und Privatbeteiligter sind Beteiligte; wer es nicht ist, kann Zwischenentscheidungen in der Hauptverhandlung nicht anfechten, außer eine Ausnahme sagt es ausdrücklich (RS0125789).
* **Ladung und Verständigung (`ladung_beispiele_stpo221`, `verstaendigung_beispiele_stpo221`):** Pflicht zur Ladung der Beteiligten und Vertreter; Privatbeteiligte entfallen bei Nichtbefolgung eines Auftrags, Verzicht oder erheblicher Verzögerung; Opfer nur auf Verlangen und ohne anderweitige Kenntnis.
* **Fristen (`vorbereitungsfrist_beispiele`, `verteidiger_wechsel_beispiele`, `vorbereitungsfrist_bruecken`):** acht Tage, bei längerer Dauer 14 Tage, mit zwei Enden; Nichtigkeit nach Lesart; Wechsel des Verteidigers verlängert nicht; Anklageausdehnung löst keine neue Frist aus.
* **Beweisanträge (`beweisantrag_beispiele`, `beweisantrag_rechtsprechung_beispiele`):** Liste der Beweismittel samt Beweisthema spätestens drei Tage vor der Hauptverhandlung; sonst Vorbehalt; ein verspäteter Antrag führt weder zur Nichtigkeit noch zur Präklusion.
* **Vertagung (`vertagung_beispiele`, `vertagung_rechtsprechung_beispiele`):** Vertagungsgründe; Grenzen bei Verhinderung des Verteidigers und anderer Beteiligter; kein selbständiges Rechtsmittel.
* **Rücktritt und Zurückziehen (`ruecktritt_beispiele_stpo227`, `austausch_beispiele_stpo227`, `austausch_bruecke`):** Rücktritt vor der Hauptverhandlung (§ 72 Abs 3 oder Einstellungsbeschluss), in der Hauptverhandlung (Freispruch); Austausch der Anklageschrift unter den Voraussetzungen des Abs 2.

**Annahmen:** Alle Wertungen und Lesarten sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender`; die Tage sind Kalendertage.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 123 Mutanten, 107 gültig, 98 getötet, 9 überlebt, 16 ungültig. Die 9 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` oder die Argumente von `mindestfristEnde` (Tag und Anzahl sind vertauschbar); sie sind gleichwertig. Die Sätze `beweisantrag_rechtsprechung_beispiele` und `vertagung_rechtsprechung_beispiele` prüfen nur Definitionen, für die das Werkzeug keinen gültigen Mutanten bildet (Aufzählungen und `match` über Wertungen); sie sind deshalb von Hand gegengeprüft: je Definition ein Mutant (`vonWertungNotwendig` durch `vonWertungAusloesend` oder `vonWertungHinreichend` ersetzt, ein `ausgeschlossen`-Zweig auf `nichtGeregelt` gesetzt, ein Zweig der Aufzählung geändert); alle zehn Mutanten brechen einen Beispielsatz (`folgeNichtRechtzeitigerBeweisantrag`, `abweisungVorHauptverhandlung`, `eigenerBeweiswert`, `schlussfolgerungPrivaterBeruecksichtigen`, `verhandlungsfaehigkeitsZweifel`, `nichtigkeitsgrundZ4Moeglich`). Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

* @nicht-modelliert p223/t1: Der Paragraph ist aufgehoben (Text „(Aufgehoben)“); er enthält keine Rechenregel.

Nicht gerechnet: der Inhalt des Beschlusses des Vorsitzenden im Einzelnen, die Zustellung der Ladung selbst (§ 83, `StPO.AnzeigeBekanntmachung`) und die Wiedereröffnung des Beweisverfahrens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 220, 221, 222, 223, 226, 227 StPO, OGH RS0125789, RS0098367, RS0098365, RS0098279, RS0098329, RS0098306, RS0098369, RS0098131, RS0130225, RS0133044, RS0098392, RS0097853, RS0132094, RS0097914, RS0124430, RS0099099, RS0099244, RS0098653, RS0098081, RS0098086, RS0098099, RS0121277, RS0128877, RS0111320 | `beteiligter_beispiele`, `ladung_beispiele_stpo221`, `verstaendigung_beispiele_stpo221`, `vorbereitungsfrist_beispiele`, `verteidiger_wechsel_beispiele`, `vorbereitungsfrist_bruecken`, `beweisantrag_beispiele`, `beweisantrag_rechtsprechung_beispiele`, `vertagung_beispiele`, `vertagung_rechtsprechung_beispiele`, `ruecktritt_beispiele_stpo227`, `austausch_beispiele_stpo227`, `austausch_bruecke`

namespace AustrianLawLean.StPO.VorbereitungHauptverhandlung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.Verteidiger (Verteidigerlage Verteidigerstufe notwendigeVerteidigung ohneHaft)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 220: Beteiligte des Hauptverfahrens -/

/-- Die Personen und Stellen, die im Hauptverfahren eine Rolle spielen können. -/
inductive Rolle where
  | staatsanwaltschaft
  | angeklagter
  | haftungsbeteiligter
  | privatanklaeger
  | subsidiaranklaeger
  | privatbeteiligter
  /-- Der Verteidiger (nicht Beteiligter, sondern Vertreter des Angeklagten). -/
  | verteidiger
  /-- Der Vertreter eines Beteiligten. -/
  | vertreterEinesBeteiligten
  | opfer
  | zeuge
  | sachverstaendiger
  deriving DecidableEq, Repr

/-- § 220: Beteiligte des Hauptverfahrens sind neben der Staatsanwaltschaft der Angeklagte, der Haftungsbeteiligte, der Privatankläger, der Subsidiarankläger und der Privatbeteiligte (`besteht`); wer nicht genannt ist (Verteidiger, Opfer ohne Privatbeteiligung, Zeugen, Sachverständige), ist damit nicht ausgeschlossen, der Text zählt „sind“ auf, ohne „nur“ (`nichtGeregelt`).
    * @key p220/t1 -/
def beteiligterDesHauptverfahrens : Rolle → Ausgang
  | .staatsanwaltschaft | .angeklagter | .haftungsbeteiligter | .privatanklaeger | .subsidiaranklaeger | .privatbeteiligter => .besteht
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0125789): Zwischenentscheidungen in der Hauptverhandlung können von Personen, die nicht Beteiligte im Sinn des § 220 sind (zum Beispiel Zeugen), nicht angefochten werden, von ausdrücklich gesetzlich normierten Ausnahmen abgesehen (§ 243 Abs 1): Für Nichtbeteiligte ohne Ausnahme ausgeschlossen; der Verteidiger und der Vertreter eines Beteiligten handeln für einen Beteiligten, der Rechtssatz sagt zu ihnen nichts (`nichtGeregelt`), ebenso für Beteiligte und bei einer ausdrücklichen gesetzlichen Ausnahme.
    * Rechtsprechung zu § 220. -/
def zwischenentscheidungAnfechtbar (r : Rolle) (ausdruecklicheGesetzlicheAusnahme : Bool) : Ausgang :=
  if beteiligterDesHauptverfahrens r = .besteht || r = .verteidiger || r = .vertreterEinesBeteiligten || ausdruecklicheGesetzlicheAusnahme
  then .nichtGeregelt else .ausgeschlossen

/-! ## § 221 Abs 1: Ladung und Verständigung -/

/-- Eine Ausnahme von einer Pflicht: Trifft sie zu (`ja`), entfällt die Pflicht (`ausgeschlossen`), sonst besteht sie; offen bleibt offen. -/
def entfaelltBei (ausnahme : Wertung) (pflicht : Ausgang) : Ausgang :=
  match ausnahme with
  | .ja => if pflicht = .besteht then .ausgeschlossen else pflicht
  | .nein => pflicht
  | .offen => if pflicht = .besteht then .offen else pflicht

/-- § 221 Abs 1 Satz 6 und 7: Die Ladung von Privatbeteiligten darf unterbleiben, soweit sie einem Auftrag nach § 10 des Zustellgesetzes nicht entsprochen oder auf ihr Recht auf Anwesenheit verzichtet haben; unabhängig davon, wenn die Ausforschung des Aufenthalts oder die Zustellung im Rechtshilfeweg zu einer erheblichen Verzögerung des Verfahrens, insbesondere einer bedeutenden Verlängerung der Haft, führen würde (Ermächtigung: hinreichende Bedingung; für andere Rollen sagt der Text nichts).
    * @key p221/abs1/satz6
    * @key p221/abs1/satz7 -/
def ladungDarfUnterbleiben (r : Rolle) (auftragNichtEntsprochen verzichtetAufAnwesenheit erheblicheVerzoegerung : Wertung) : Ausgang :=
  match r with
  | .privatbeteiligter => vonWertungHinreichend (Wertung.oder (Wertung.oder auftragNichtEntsprochen verzichtetAufAnwesenheit) erheblicheVerzoegerung)
  | _ => .nichtGeregelt

/-- § 221 Abs 1 Satz 1: Zur Hauptverhandlung sind die Beteiligten sowie deren Vertreter zu laden (Pflicht, `besteht`); die Pflicht entfällt bei Privatbeteiligten, soweit die Ladung nach Satz 6 oder 7 unterbleiben darf (`ausgeschlossen`); für Personen, die weder Beteiligte noch Vertreter sind, sagt Satz 1 nichts.
    * @key p221/abs1/satz1 -/
def ladungspflicht (r : Rolle) (auftragNichtEntsprochen verzichtetAufAnwesenheit erheblicheVerzoegerung : Wertung) : Ausgang :=
  match r with
  | .privatbeteiligter => entfaelltBei
      (Wertung.oder (Wertung.oder auftragNichtEntsprochen verzichtetAufAnwesenheit) erheblicheVerzoegerung) .besteht
  | .staatsanwaltschaft | .angeklagter | .haftungsbeteiligter | .privatanklaeger | .subsidiaranklaeger | .vertreterEinesBeteiligten => .besteht
  | _ => .nichtGeregelt

/-- Die Folgen, die die Ladung des Angeklagten bei Nichterscheinen androhen muss. -/
inductive Androhung where
  /-- Hauptverhandlung und Urteilsfällung in seiner Abwesenheit. -/
  | abwesenheitsverhandlung
  /-- Seine Vorführung. -/
  | vorfuehrung
  /-- Falls die Vorführung nicht zeitgerecht möglich ist: Vertagung auf seine Kosten und Vorführung zur Verhandlung. -/
  | vertagungAufKostenMitVorfuehrung
  deriving DecidableEq, Repr

/-- § 221 Abs 1 Satz 2: Die Ladung des Angeklagten hat die Androhung zu enthalten (Pflicht, `besteht`); für andere Rollen sagt Satz 2 nichts.
    * @key p221/abs1/satz2 -/
def androhungspflicht (r : Rolle) : Ausgang := if r = .angeklagter then .besteht else .nichtGeregelt

/-- Die Androhungen, die der Ladung des Angeklagten nach Satz 2 fehlen (alle drei Folgen sind zu nennen; die Auswahl „je nach den Umständen“ trifft das Gericht später).
    * @key p221/abs1/satz2 -/
def fehlendeAndrohungen (enthalten : Androhung → Bool) : List Androhung :=
  [Androhung.abwesenheitsverhandlung, .vorfuehrung, .vertagungAufKostenMitVorfuehrung].filter (fun a => !enthalten a)

/-- Wer vom Termin der Hauptverhandlung nach Satz 3 zu verständigen ist. -/
inductive Verstaendigter where
  /-- Die Einrichtung, die Prozessbegleitung gewährt (gegebenenfalls). -/
  | prozessbegleitung
  /-- Der Bewährungshelfer (gegebenenfalls). -/
  | bewaehrungshelfer
  /-- Die Kriminalpolizei, soweit sie darum ersucht hat. -/
  | kriminalpolizei
  deriving DecidableEq, Repr

/-- § 221 Abs 1 Satz 3: Vom Termin sind gegebenenfalls die Einrichtung, die Prozessbegleitung gewährt, und ein Bewährungshelfer sowie die Kriminalpolizei, soweit sie darum ersucht hat, zu verständigen. Die Bedingung ist: Prozessbegleitung gewährt, Bewährungshelfer bestellt, Kriminalpolizei hat um die Verständigung ersucht. Ist sie erfüllt, besteht die Pflicht; sonst sagt der Text nichts.
    * @key p221/abs1/satz3 -/
def zuVerstaendigen (v : Verstaendigter) (bedingungErfuellt : Wertung) : Ausgang :=
  match v with
  | .prozessbegleitung | .bewaehrungshelfer | .kriminalpolizei => vonWertungHinreichend bedingungErfuellt

/-- § 221 Abs 1 Satz 4 und 7: Opfer sind vom Termin „nur zu verständigen, soweit“ sie dies im Rahmen einer Vernehmung nach § 165 verlangt haben und nicht ohnedies durch eine Ladung als Zeuge oder durch die gewährte Prozessbegleitung Kenntnis erhalten: Das ist eine notwendige Bedingung (fehlt sie, `ausgeschlossen`; ist sie erfüllt, sagt der Satz nicht mehr, `nichtGeregelt`; offen bleibt `offen`). Die Verständigung darf bei erheblicher Verzögerung des Verfahrens unterbleiben (Satz 7, `ausgeschlossen`); ist die Verzögerung offen, bleibt es `offen`, sofern die Bedingung des Satzes 4 nicht ohnehin fehlt.
    * @key p221/abs1/satz4
    * @key p221/abs1/satz7 -/
def opferZuVerstaendigen (verlangtNach165 alsZeugeGeladen prozessbegleitungGewaehrt erheblicheVerzoegerung : Wertung) : Ausgang :=
  let satz4 := vonWertungNotwendig (Wertung.und verlangtNach165 (Wertung.nicht (Wertung.oder alsZeugeGeladen prozessbegleitungGewaehrt)))
  match erheblicheVerzoegerung with
  | .ja => .ausgeschlossen
  | .nein => satz4
  | .offen => if satz4 = .ausgeschlossen then .ausgeschlossen else .offen

/-- § 221 Abs 1 Satz 5: Erforderlichenfalls ist für die Bestellung eines Verteidigers und die Beiziehung eines Dolmetschers Vorsorge zu treffen (§§ 61 und 126): Ist es erforderlich, `besteht` die Pflicht; sonst sagt der Text nichts.
    * @key p221/abs1/satz5 -/
def vorsorgeZuTreffen (erforderlich : Wertung) : Ausgang := vonWertungHinreichend erforderlich

/-- Brücke zu `StPO.Verteidiger.notwendigeVerteidigung` (§ 61 Abs 1): Ist die Verteidigung notwendig und noch kein Verteidiger bestellt, ist die Vorsorge erforderlich (`ja`); ist ein Verteidiger bestellt, nicht (`nein`); ist die Verteidigung nicht notwendig, kann die Vorsorge aus anderen Gründen erforderlich sein (`offen`).
    * @key p221/abs1/satz5 -/
def verteidigerVorsorgeErforderlich (notwendig : Ausgang) (schonBestellt : Bool) : Wertung :=
  match notwendig with
  | .besteht => if schonBestellt then .nein else .ja
  | _ => .offen

/-! ## § 221 Abs 2: Vorbereitungsfrist -/

/-- § 221 Abs 2 Satz 1 mit Abs 4: Die Vorbereitungsfrist beträgt wenigstens acht Tage, im Fall des Abs 4 (Hauptverhandlung von längerer Dauer) 14 Tage.
    * @key p221/abs2/satz1 -/
def vorbereitungstage (fallDesAbs4 : Bool) : Nat := if fallDesAbs4 then 14 else 8

/-- Die zwei Enden einer Mindestfrist von einer Zahl von Tagen ab der Zustellung (dem Ereignis): das rechnerische Ende ohne Verschiebung und das nach § 84 Abs 1 Z 5 auf den nächsten Werktag verschobene Ende (`StPO.Fristberechnung84.fristende`); fallen sie zusammen, steht das Ende fest, sonst ist es offen.
    * @key p221/abs2/satz1 -/
def mindestfristEnde (k : Fristkalender) (ereignis : Tag) (tage : Nat) : Ende := Ende.aus (ereignis + tage) (fristende k ereignis tage)

/-- Wie die Hauptverhandlung zur Frist liegen muss (siehe Spannungen): nach dem Fristende, oder auch am Fristende. -/
inductive Zaehlung where
  | verhandlungNachFristende
  | verhandlungAmFristendeZulaessig
  deriving DecidableEq, Repr

/-- Ob die Mindestfrist bis zum Tag der Hauptverhandlung gewahrt ist: `ja`, wenn es bei beiden Enden gilt, `nein`, wenn bei keinem, sonst `offen`.
    * @key p221/abs2/satz1 -/
def mindestfristGewahrt (z : Zaehlung) (e : Ende) (verhandlung : Tag) : Wertung :=
  match z with
  | .verhandlungNachFristende =>
    if e.spaet < verhandlung then .ja else if verhandlung ≤ e.frueh then .nein else .offen
  | .verhandlungAmFristendeZulaessig =>
    if e.spaet ≤ verhandlung then .ja else if verhandlung < e.frueh then .nein else .offen

/-- § 221 Abs 2 Satz 1: Ob dem Angeklagten (oder seinem Verteidiger) von der Zustellung der Ladung bis zum Tag der Hauptverhandlung die Vorbereitungsfrist von acht (im Fall des Abs 4: 14) Tagen bleibt.
    * @key p221/abs2/satz1 -/
def vorbereitungsfristGewahrt (k : Fristkalender) (z : Zaehlung) (fallDesAbs4 : Bool) (zustellung verhandlung : Tag) : Wertung :=
  mindestfristGewahrt z (mindestfristEnde k zustellung (vorbereitungstage fallDesAbs4)) verhandlung

/-- Lesart der Nichtigkeit bei zu kurzer Frist (siehe Spannungen): Wortlaut des Abs 2 Satz 1 oder Rechtssätze RS0098306 und RS0098369. -/
inductive Lesart where
  | wortlaut
  | rechtssatz
  deriving DecidableEq, Repr

/-- Wem gegenüber die Frist zu wahren ist. -/
inductive Person where
  | angeklagter
  | verteidiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098369): Ist der Angeklagte im Vorverfahren und in der Hauptverhandlung umfassend geständig und wird die Notwendigkeit einer besonderen Vorbereitung der Verteidigung nicht dargetan, so ist unzweifelhaft erkennbar, dass die Verkürzung keinen nachteiligen Einfluss üben konnte (`ja`). Das ist eine hinreichende Bedingung: Fehlt eines von beidem, schließt der Rechtssatz andere Wege zum fehlenden Nachteil nicht aus, das Ergebnis ist `offen` (nie `nein`); offene Eingaben bleiben offen. Das Ergebnis `ja` heißt ‚kein Einfluss unzweifelhaft erkennbar‘; `nein` an der Stelle der Eingabe von `nichtigkeitWegenKurzerFrist` heißt ‚ein nachteiliger Einfluss steht fest‘.
    * Rechtsprechung zu § 221. -/
def keinNachteiligerEinfluss (umfassendGestaendig besondereVorbereitungNichtDargetan : Wertung) : Wertung :=
  match Wertung.und umfassendGestaendig besondereVorbereitungNichtDargetan with
  | .ja => .ja
  | _ => .offen

/-- § 221 Abs 2 Satz 1 („bei sonstiger Nichtigkeit“) mit RS0098306 und RS0098369: Die Nichtigkeit tritt ein (`besteht`), wenn die Frist nicht gewahrt ist und die Betroffenen nicht in die Verkürzung eingewilligt haben (`ausgeschlossen`, wenn sie gewahrt ist oder eingewilligt wurde). Nach dem Wortlaut gilt das für den Angeklagten und den Verteidiger; nach dem Rechtssatz RS0098306 nur für den Angeklagten (für den Verteidiger `ausgeschlossen`), und nach RS0098369 nicht, wenn unzweifelhaft erkennbar ist, dass die Verkürzung ohne nachteiligen Einfluss war (`ausgeschlossen`). Eine Rüge in der Hauptverhandlung ist keine Voraussetzung (RS0097942, siehe oben).
    * @key p221/abs2/satz1 -/
def nichtigkeitWegenKurzerFrist (l : Lesart) (p : Person) (fristGewahrt einwilligungInVerkuerzung keinNachteiligerEinfluss : Wertung) : Ausgang :=
  let verletzt := Wertung.und (Wertung.nicht fristGewahrt) (Wertung.nicht einwilligungInVerkuerzung)
  match l, p with
  | .wortlaut, _ => vonWertungAusloesend verletzt
  | .rechtssatz, .verteidiger => .ausgeschlossen
  | .rechtssatz, .angeklagter => vonWertungAusloesend (Wertung.und verletzt (Wertung.nicht keinNachteiligerEinfluss))

/-- § 221 Abs 2 Satz 2: Durch den Wechsel der Person des Verteidigers wird die dem Verteidiger zustehende Vorbereitungsfrist nicht verlängert: Maßgeblich bleibt die Zustellung der Ladung an den früheren Verteidiger, sofern es sie gab; sonst die an den neuen.
    * @key p221/abs2/satz2 -/
def massgeblicheZustellungVerteidiger (fruehererVerteidiger : Option Tag) (neuerVerteidiger : Tag) : Tag :=
  match fruehererVerteidiger with
  | some t => t
  | none => neuerVerteidiger

/-- § 221 Abs 2 Satz 3: Die Ladung von Zeugen, Sachverständigen und Dolmetschern soll grundsätzlich so erfolgen, dass zwischen der Zustellung und dem Tag, an dem ihre Anwesenheit erforderlich ist, eine Frist von wenigstens drei Tagen liegt: Sollfrist ohne Rechtsfolge (nur ob sie eingehalten ist, `ja`, nicht eingehalten, `nein`, oder offen, siehe Spannungen).
    * @key p221/abs2/satz3 -/
def zeugenladungSollfrist (k : Fristkalender) (z : Zaehlung) (zustellung anwesenheitstag : Tag) : Wertung :=
  mindestfristGewahrt z (mindestfristEnde k zustellung 3) anwesenheitstag

/-- Der Anlass, zu dem sich die Frage einer Vorbereitungsfrist stellt. -/
inductive Fristanlass where
  | ladungZurHauptverhandlung
  /-- Die Ausdehnung der Anklage in der Hauptverhandlung (§ 263). -/
  | anklageausdehnungInDerHauptverhandlung
  /-- Eine bloße Anklagemodifizierung, die die Tatidentität unberührt lässt. -/
  | anklagemodifizierung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098367, RS0098365, RS0098279): Bei der Ladung zur Hauptverhandlung muss die Vorbereitungsfrist bestehen (`besteht`); bei Ausdehnung der Anklage in der Hauptverhandlung (§ 263) und bei bloßer Modifizierung der Anklage ohne Änderung der Tatidentität besteht kein Recht auf eine Vorbereitungsfrist (`ausgeschlossen`; ein Antrag auf Wiedereröffnung des Beweisverfahrens oder Vertagung bleibt dem Angeklagten unbenommen, das ist nicht gerechnet).
    * Rechtsprechung zu § 221. -/
def vorbereitungsfristErforderlich : Fristanlass → Ausgang
  | .ladungZurHauptverhandlung => .besteht
  | .anklageausdehnungInDerHauptverhandlung | .anklagemodifizierung => .ausgeschlossen

/-- Der Nichtigkeitsgrund, auf den sich eine Behinderung bei der Vorbereitung stützen könnte: die Verletzung einer Vorschrift mit ausdrücklich angeordneter Nichtigkeit (Z 3 des § 281) oder die ungerechtfertigte Ablehnung eines Antrags (Z 4). Teil des Katalogs in `Nichtigkeitsgruende.Nichtigkeitsgrund` (Einbettung: `Nichtigkeitsgruende.Nichtigkeitsgrund.vonVorbereitung`). -/
inductive Nichtigkeitsgrund where
  | z3
  | z4
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098329): Eine trotz Wahrung der Vorbereitungsfrist durch unabwendbare Umstände eingetretene Behinderung in der Vorbereitung kann niemals die Nichtigkeit nach Z 3 begründen (`ausgeschlossen`), sondern nur im Fall der ungerechtfertigten Ablehnung eines darauf bezüglichen Antrags die nach Z 4 (nur dann: notwendige, nicht hinreichende Bedingung, `nichtGeregelt`, sonst `ausgeschlossen`).
    * Rechtsprechung zu § 221. -/
def nichtigkeitsgrundBeiBehinderung (g : Nichtigkeitsgrund) (antragUngerechtfertigtAbgelehnt : Wertung) : Ausgang :=
  match g with
  | .z3 => .ausgeschlossen
  | .z4 => vonWertungNotwendig antragUngerechtfertigtAbgelehnt

/-- Rechtsprechung (RS0098131): Ob nach dem früheren § 41 Abs 4 (heute § 61 Abs 1 Z 5) für die Hauptverhandlung vor dem Einzelrichter Verteidigerzwang besteht, hängt ausschließlich davon ab, ob die vom Anklagevorwurf umfasste Tat mit mehr als dreijähriger Freiheitsstrafe bedroht ist (das Höchstmaß der Verteidigerlage ist das des Anklagevorwurfs, nicht des Schuldspruchs); unterbleibt die Zuziehung eines Verteidigers, ist die Nichtigkeit nach Z 1a die Folge (`besteht`), auch wenn der Schuldspruch schließlich nur wegen einer Tat erging, die nicht mit mehr als drei Jahren bedroht ist (Brücke zu `StPO.Verteidiger.notwendigeVerteidigung`); sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 221. -/
def absoluteNichtigkeitOhneVerteidiger (l : Verteidigerlage) (verteidigerZugezogen : Bool) : Ausgang :=
  if l.stufe = .hauptverhandlung && l.gericht = .landesgerichtEinzelrichter && notwendigeVerteidigung l = .besteht && !verteidigerZugezogen
  then .besteht else .nichtGeregelt

/-! ## § 221 Abs 3 und 4: Ort und Ersatzrichter -/

/-- Der Ort der Hauptverhandlung. -/
inductive Ort where
  | sitzDesLandesgerichts
  | andererOrtImSprengel
  deriving DecidableEq, Repr

/-- § 221 Abs 3: Die Hauptverhandlung findet grundsätzlich am Sitz des Landesgerichts statt (`besteht`); zu Zwecken der Wahrheitsfindung kann der Vorsitzende sie an einem anderen im Sprengel des Landesgerichts gelegenen Ort durchführen (Ermächtigung: hinreichend; außerhalb des Sprengels sagt der Text nichts).
    * @key p221/abs3 -/
def verhandlungsortErlaubt (o : Ort) (zweckWahrheitsfindung : Wertung) (imSprengel : Bool) : Ausgang :=
  match o with
  | .sitzDesLandesgerichts => .besteht
  | .andererOrtImSprengel => vonWertungHinreichend (Wertung.und zweckWahrheitsfindung (Wertung.ofBool imSprengel))

/-- § 221 Abs 4 Satz 1: Ist zu erwarten, dass die Hauptverhandlung von längerer Dauer sein wird, ist die erforderliche Anzahl von Ersatzrichtern und Ersatzschöffen nach der Reihenfolge der Geschäftsverteilung beziehungsweise Dienstliste zu laden (Pflicht bei Erwartung längerer Dauer, `besteht`; sonst sagt der Text nichts).
    * @key p221/abs4/satz1 -/
def ersatzrichterZuLaden (laengereDauerZuErwarten : Wertung) : Ausgang := vonWertungHinreichend laengereDauerZuErwarten

/-- § 221 Abs 4 Satz 2 (Brücke zu `StPO.SachlicheZustaendigkeit.geschlechterregelErfuellt`, § 32 Abs 2): Auf § 32 Abs 2 ist Bedacht zu nehmen: Sind Ersatzrichter und Ersatzschöffen zu laden (Satz 1, `besteht`), ist die Geschlechterregel an der Besetzung nach dem Eintritt der Ersatzleute zu messen. Ist die Regel dann verletzt, muss bei der Auswahl der Ersatzleute Bedacht auf sie genommen werden (`besteht`); ist sie erfüllt oder sind keine Ersatzleute zu laden, ist nichts zu veranlassen (`nichtGeregelt`); offene Eingaben bleiben `offen`. Der Satz ist eine Sollvorschrift ohne genannte Rechtsfolge: Er knüpft weder Nichtigkeit noch ein Verbot an eine nicht erfüllte Regel.
    * @key p221/abs4/satz2 -/
def ersatzbesetzungBedachtErforderlich {G : Type} [DecidableEq G] (laengereDauerZuErwarten : Wertung) (s : Hauptverfahrensgericht)
    (t : AustrianLawLean.StPO.SachlicheZustaendigkeit.Straftatbestand) (angeklagter verletzte : G)
    (geschworeneNachEintritt richterUndSchoeffenNachEintritt : List G) : Ausgang :=
  let regel := AustrianLawLean.StPO.SachlicheZustaendigkeit.geschlechterregelErfuellt s t angeklagter verletzte geschworeneNachEintritt richterUndSchoeffenNachEintritt
  match ersatzrichterZuLaden laengereDauerZuErwarten with
  | .besteht =>
    match regel with
    | .nein => .besteht
    | .offen => .offen
    | .ja => .nichtGeregelt
  | .offen => if regel = .ja then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-! ## § 222: Beweisanträge vor der Hauptverhandlung -/

/-- Die Folgen, die ein nicht rechtzeitig gestellter Beweisantrag haben könnte. -/
inductive Folge where
  /-- Nichtigkeit wegen Verstoßes gegen § 222. -/
  | nichtigkeit
  /-- Präklusion des Antrags. -/
  | praeklusion
  /-- Ablehnung des Antrags. -/
  | ablehnung
  deriving DecidableEq, Repr

/-- § 222 Abs 1 Satz 1 mit RS0098392 und RS0097853: Beteiligte sollen Beweise, die nicht schon nach der Anklageschrift oder dem Beschluss über den Einspruch aufzunehmen sind, so rechtzeitig beantragen, dass die Beweisaufnahme noch zum Termin möglich ist. Ein Verstoß ist ohne Nichtigkeitssanktion (`ausgeschlossen`), eine Präklusion tritt nicht ein (`ausgeschlossen`), und die Ablehnung eines solchen Antrags wäre nur gerechtfertigt, wenn er nur mutwillig zur Verschleppung gestellt würde (nur dann: notwendige, nicht hinreichende Bedingung, `nichtGeregelt`, sonst `ausgeschlossen`).
    * @key p222/abs1/satz1 -/
def folgeNichtRechtzeitigerBeweisantrag (f : Folge) (mutwilligZurVerschleppung : Wertung) : Ausgang :=
  match f with
  | .nichtigkeit | .praeklusion => .ausgeschlossen
  | .ablehnung => vonWertungNotwendig mutwilligZurVerschleppung

/-- § 222 Abs 1 Satz 2 und Abs 3 Satz 2: Der Antrag ist in so vielen Ausfertigungen einzubringen, dass jedem der Beteiligten eine Ausfertigung zugestellt werden kann; dasselbe gilt für die Gegenäußerung (Abs 3 Satz 2). `ja`, wenn mindestens so viele Ausfertigungen eingebracht werden, wie Beteiligten zuzustellen ist.
    * @key p222/abs1/satz2
    * @key p222/abs3/satz2 -/
def ausfertigungenAusreichend (beteiligteMitZustellung eingebrachteAusfertigungen : Nat) : Wertung :=
  Wertung.ofBool (decide (beteiligteMitZustellung ≤ eingebrachteAusfertigungen))

/-- § 222 Abs 2 Satz 1: Ist dem Antrag stattzugeben, hat der Vorsitzende die Liste der neuen Beweismittel samt Beweisthema den übrigen Beteiligten spätestens drei Tage vor der Hauptverhandlung mitzuteilen (Pflicht, `besteht`; sonst sagt Satz 1 nichts).
    * @key p222/abs2/satz1 -/
def mitteilungDerListe (stattzugeben : Wertung) : Ausgang := vonWertungHinreichend stattzugeben

/-- § 222 Abs 2 Satz 1, Frist: Ob die Mitteilung rechtzeitig ist, wenn die Mitteilung drei Tage vor der Hauptverhandlung liegen muss (zwei Enden wie bei der Vorbereitungsfrist; siehe Spannungen zu „längstens“).
    * @key p222/abs2/satz1 -/
def mitteilungRechtzeitig (k : Fristkalender) (z : Zaehlung) (mitteilung verhandlung : Tag) : Wertung :=
  mindestfristGewahrt z (mindestfristEnde k mitteilung 3) verhandlung

/-- § 222 Abs 2 Satz 2: Im gegenteiligen Fall (dem Antrag ist nicht stattzugeben) hat der Vorsitzende die Entscheidung über den Beweisantrag einer erneuten Antragstellung in der Hauptverhandlung vorzubehalten (§ 238) und den Antragsteller und die übrigen Beteiligten durch Zustellung einer Ausfertigung des Antrags zu verständigen (Pflicht, `besteht`; sonst sagt Satz 2 nichts).
    * @key p222/abs2/satz2 -/
def entscheidungVorbehalten (stattzugeben : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht stattzugeben)

/-- Rechtsprechung (RS0130225): Will der Vorsitzende einem vor Beginn der Hauptverhandlung gestellten Antrag auf Enthebung eines Sachverständigen nicht Folge geben, hat er ihn nicht beschlussmäßig abzuweisen (`ausgeschlossen`), sondern die Entscheidung, die dann dem Senat zukommt, einer erneuten Antragstellung in der Hauptverhandlung vorzubehalten; gibt er ihm Folge, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 222. -/
def abweisungVorHauptverhandlung (vorsitzenderWillNichtFolgeGeben : Wertung) : Ausgang :=
  match vorsitzenderWillNichtFolgeGeben with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- § 222 Abs 3 Satz 1: Dem Verteidiger steht es frei, eine schriftliche Gegenäußerung zur Anklageschrift einzubringen (Recht, `besteht`); für andere Rollen sagt der Text nichts.
    * @key p222/abs3/satz1 -/
def gegenaeusserungMoeglich (r : Rolle) : Ausgang := if r = .verteidiger then .besteht else .nichtGeregelt

/-- § 222 Abs 3 Satz 2, zweiter Halbsatz: Stützt sich die Anklageschrift auf Befund und Gutachten eines Sachverständigen, kann der Gegenäußerung eine Stellungnahme samt Schlussfolgerungen einer Person mit besonderem Fachwissen zur Begründung eines Beweisantrags angeschlossen werden (Ermächtigung: hinreichend).
    * @key p222/abs3/satz2 -/
def stellungnahmeAnschliessbar (anklageStuetztSichAufSachverstaendigengutachten : Wertung) : Ausgang :=
  vonWertungHinreichend anklageStuetztSichAufSachverstaendigengutachten

/-- Von wem eine Person mit besonderem Fachwissen beigezogen wurde. -/
inductive Beizieher where
  | privater
  | gericht
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0133044): Von Privaten beigezogene Personen sind keine Sachverständigen im Sinn der StPO, ihre Schlussfolgerungen und Meinungen haben keinen eigenen Beweiswert (für private Beiziehung `ausgeschlossen`; für die Beiziehung durch das Gericht sagt der Rechtssatz nichts).
    * Rechtsprechung zu § 222. -/
def eigenerBeweiswert : Beizieher → Ausgang
  | .privater => .ausgeschlossen
  | .gericht => .nichtGeregelt

/-- Rechtsprechung (RS0133044): Die Schlussfolgerungen einer privaten Person mit besonderem Fachwissen sind zur Begründung eines Beweisantrags »lediglich im Fall« der beabsichtigten Widerlegung eines die Anklage stützenden Sachverständigengutachtens (§ 222 Abs 3) zu berücksichtigen: notwendige, nicht hinreichende Bedingung (ohne Widerlegungsabsicht `ausgeschlossen`; mit ihr sagt der Rechtssatz nicht mehr, `nichtGeregelt`).
    * Rechtsprechung zu § 222. -/
def schlussfolgerungPrivaterBeruecksichtigen (widerlegungDesAnklagegutachtens : Wertung) : Ausgang :=
  vonWertungNotwendig widerlegungDesAnklagegutachtens

/-! ## § 226: Vertagung -/

/-- Der Zweck einer Vertagung, soweit ihn die Rechtsprechung anspricht. -/
inductive Vertagungszweck where
  /-- Abwarten von Beweisergebnissen, die in einem anderen Strafverfahren erst gewonnen werden sollen. -/
  | beweisergebnisAusAnderemVerfahrenAbwarten
  | sonstiger
  deriving DecidableEq, Repr

/-- § 226 Abs 1: Die Hauptverhandlung kann auf Antrag eines Beteiligten oder von Amts wegen durch Beschluss des Vorsitzenden vertagt werden, wenn sich dem rechtzeitigen Erscheinen eines Beteiligten ein unabwendbares oder sehr erhebliches Hindernis entgegenstellt (Z 1), das Gericht durch unaufschiebbare Amtshandlungen oder aus sonstigen wichtigen Gründen verhindert ist (Z 2), eine in der Hauptverhandlung nicht sofort durchführbare, für die Urteilsfällung wesentliche Beweisaufnahme angeordnet wird (Z 3) oder die Hauptverhandlung aus anderen Gründen nicht geschlossen werden kann (Z 4) (Ermächtigung: hinreichend, wenn einer der vier Gründe vorliegt). Eine Vertagung zum Zweck, Beweisergebnisse abzuwarten, die in einem anderen Strafverfahren erst gewonnen werden sollen, entspricht nicht dem Gesetz (RS0132094, `ausgeschlossen`).
    * @key p226/abs1/satz1
    * @key p226/abs1/z1
    * @key p226/abs1/z2
    * @key p226/abs1/z3
    * @key p226/abs1/z4 -/
def vertagungMoeglich (zweck : Vertagungszweck) (z1Hindernis z2GerichtVerhindert z3BeweisaufnahmeAngeordnet z4NichtZuSchliessen : Wertung) : Ausgang :=
  match zweck with
  | .beweisergebnisAusAnderemVerfahrenAbwarten => .ausgeschlossen
  | .sonstiger =>
    vonWertungHinreichend (Wertung.oder (Wertung.oder z1Hindernis z2GerichtVerhindert) (Wertung.oder z3BeweisaufnahmeAngeordnet z4NichtZuSchliessen))

/-- § 226 Abs 2: Ein Antrag auf Vertagung ist zu begründen, gegebenenfalls vorhandene Bescheinigungsmittel sind vorzulegen: Ob der Antrag das erfüllt (begründet, und: sind Bescheinigungsmittel vorhanden, auch vorgelegt); keine Rechtsfolge im Text.
    * @key p226/abs2 -/
def vertagungsantragVollstaendig (begruendet bescheinigungsmittelVorhanden vorgelegt : Bool) : Bool :=
  begruendet && (!bescheinigungsmittelVorhanden || vorgelegt)

/-- Wessen Verhinderung eine Vertagung begründen soll. -/
inductive Verhinderter where
  | verteidiger
  | angeklagter
  | andererBeteiligter
  deriving DecidableEq, Repr

/-- § 226 Abs 3 mit Abs 1 Z 1: Wegen einer Verhinderung des Verteidigers findet eine Vertagung nur dann statt, wenn das Hindernis dem Angeklagten oder dem Gericht so spät bekannt wurde, dass ein anderer Verteidiger nicht mehr bestellt werden konnte (Satz 1); wegen Verhinderung anderer Beteiligter als des Angeklagten nur, soweit das nicht zu einer erheblichen Verzögerung des Verfahrens, insbesondere einer bedeutenden Verlängerung der Haft des Angeklagten, führen würde (Satz 2). Grenzen: ist die Bedingung nicht erfüllt, ist die Vertagung ausgeschlossen; ist sie erfüllt, entscheidet der Grund des Abs 1 Z 1 (Ermächtigung, hinreichend); für die Verhinderung des Angeklagten sagt Abs 3 nichts.
    * @key p226/abs3/satz1
    * @key p226/abs3/satz2 -/
def vertagungWegenVerhinderung (v : Verhinderter) (z1Hindernis hindernisSoSpaetBekannt erheblicheVerzoegerung : Wertung) : Ausgang :=
  let grenze :=
    match v with
    | .verteidiger => vonWertungNotwendig hindernisSoSpaetBekannt
    | .andererBeteiligter => vonWertungNotwendig (Wertung.nicht erheblicheVerzoegerung)
    | .angeklagter => Ausgang.nichtGeregelt
  match grenze with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => if vonWertungHinreichend z1Hindernis = .besteht then .offen else vonWertungHinreichend z1Hindernis
  | _ => vonWertungHinreichend z1Hindernis

/-- Die Art des Beschlusses, gegen den sich ein Rechtsmittel richten könnte. -/
inductive Beschlussart where
  /-- Der Beschluss auf Vertagung nach Abs 1. -/
  | vertagungNachAbs1
  /-- Ein Unterbrechungsbeschluss im Disziplinarverfahren (§ 77 Abs 3 DSt), der der Sache nach eine Vertagung auf unbestimmte Zeit ist. -/
  | unterbrechungImDisziplinarverfahren
  deriving DecidableEq, Repr

/-- § 226 Abs 4 und RS0124430: Gegen einen Beschluss gemäß Abs 1 steht den Beteiligten ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel nicht zu (`ausgeschlossen`); im Disziplinarverfahren gilt das sinngemäß für einen Unterbrechungsbeschluss, der sich der Sache nach als Vertagung auf unbestimmte Zeit darstellt (Lesart als Eingabe); für Nichtbeteiligte sagt Abs 4 nichts.
    * @key p226/abs4 -/
def selbstaendigesRechtsmittel (b : Beschlussart) (beteiligter : Bool) (sachlichVertagungAufUnbestimmteZeit : Wertung) : Ausgang :=
  if !beteiligter then .nichtGeregelt
  else
    match b with
    | .vertagungNachAbs1 => .ausgeschlossen
    | .unterbrechungImDisziplinarverfahren =>
      match sachlichVertagungAufUnbestimmteZeit with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- Ob die Hauptverhandlung schon angeordnet ist. -/
inductive Stand where
  | nochNichtAngeordnet
  | angeordnet
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097914): Bezüglich eines Angeklagten, dessen Verhandlungsfähigkeit nicht außer Zweifel steht, darf vor Behebung dieser Zweifel eine Hauptverhandlung nicht angeordnet werden (noch nicht angeordnet: Anordnung `ausgeschlossen`) beziehungsweise ist die trotzdem angeordnete zu vertagen (angeordnet: die Vertagung ist geboten, `besteht`); steht die Verhandlungsfähigkeit außer Zweifel, sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 226. -/
def verhandlungsfaehigkeitsZweifel (s : Stand) (verhandlungsfaehigkeitAusserZweifel : Wertung) : Ausgang :=
  match Wertung.nicht verhandlungsfaehigkeitAusserZweifel with
  | .ja => (match s with | .nochNichtAngeordnet => .ausgeschlossen | .angeordnet => .besteht)
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Wie der Antrag, dessen Ablehnung als Nichtigkeit gerügt wird, gestellt wurde. -/
inductive Antragsweg where
  | inDerHauptverhandlungGestellt
  /-- Ein Antrag aus einem Schriftsatz außerhalb der Hauptverhandlung, den der Antragsteller in der Hauptverhandlung wiederholt hat. -/
  | schriftsatzInDerHauptverhandlungWiederholt
  /-- Ein Antrag aus einem Schriftsatz, der in der Hauptverhandlung nur vom Gericht verlesen oder gar nicht wiederholt wurde. -/
  | schriftsatzOhneWiederholung
  /-- Ein von einem anderen (zum Beispiel vom Staatsanwalt) gestellter Antrag, dem sich der Beschwerdeführer angeschlossen hat. -/
  | anschlussAnAntragEinesAnderen
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0099099, RS0099244, RS0098653): Der Nichtigkeitsgrund der Z 4 des § 281 kann nur geltend gemacht werden, wenn der Antrag in der Hauptverhandlung gestellt wurde (auch durch Wiederholung eines Schriftsatzes oder Anschluss an den Antrag eines anderen; bloße Verlesung genügt nicht, `ausgeschlossen`) und nach dem Inhalt des Protokolls gestellt worden ist (nur dann: notwendige, nicht hinreichende Bedingung, `nichtGeregelt`, sonst `ausgeschlossen`).
    * Rechtsprechung zu § 226. -/
def nichtigkeitsgrundZ4Moeglich (w : Antragsweg) (nachProtokollGestellt : Wertung) : Ausgang :=
  match w with
  | .schriftsatzOhneWiederholung => .ausgeschlossen
  | _ => vonWertungNotwendig nachProtokollGestellt

/-! ## § 227: Rücktritt und Zurückziehen der Anklage -/

/-- § 227 Abs 1, erster Teil: Tritt die Staatsanwaltschaft vor Beginn der Hauptverhandlung von der Anklage zurück, so ist nach § 72 Abs 3 vorzugehen; die Antwort, ob und was dort zu veranlassen ist, kommt aus `StPO.Privatanklaeger.verstaendigungErforderlich` (Brücke; `besteht`, `nichtGeregelt` oder `offen`). Außerhalb eines Rücktritts vor Beginn der Hauptverhandlung sagt Abs 1 nichts.
    * @key p227/abs1 -/
def nach72Abs3Vorzugehen (ruecktrittVorBeginnDerHauptverhandlung : Bool) (verstaendigungNach72Abs3 : Ausgang) : Ausgang :=
  if ruecktrittVorBeginnDerHauptverhandlung then verstaendigungNach72Abs3 else .nichtGeregelt

/-- § 227 Abs 1, zweiter Teil („im Übrigen“): Der Text sagt nicht, ob das Verfahren auch dann durch Beschluss des Vorsitzenden einzustellen ist, wenn nach § 72 Abs 3 vorzugehen ist; die Lesart ist die Eingabe einstellungAuchNebenDemVorgehenNach72Abs3: `nein` liest „im Übrigen“ als ‚soweit nach § 72 Abs 3 nichts zu veranlassen ist‘ (dann `besteht` die Einstellung nur, wenn die Brücke `nichtGeregelt` liefert; ist nach § 72 Abs 3 vorzugehen, steht die Einstellung dort, `nichtGeregelt`), `ja` liest es als ‚darüber hinaus‘ (die Einstellung `besteht` in jedem Fall des Rücktritts vor Beginn), bei `offen` ist das Ergebnis `offen`, sobald die Lesarten auseinandergehen (die Brücke liefert `besteht` oder `offen`). Außerhalb eines Rücktritts vor Beginn der Hauptverhandlung sagt Abs 1 nichts.
    * @key p227/abs1 -/
def einstellungDurchVorsitzenden (ruecktrittVorBeginnDerHauptverhandlung : Bool) (verstaendigungNach72Abs3 : Ausgang)
    (einstellungAuchNebenDemVorgehenNach72Abs3 : Wertung) : Ausgang :=
  if !ruecktrittVorBeginnDerHauptverhandlung then .nichtGeregelt
  else
    match verstaendigungNach72Abs3 with
    | .besteht => vonWertungHinreichend einstellungAuchNebenDemVorgehenNach72Abs3
    | .offen => if einstellungAuchNebenDemVorgehenNach72Abs3 = .ja then .besteht else .offen
    | _ => .besteht

/-- Wie ein Rücktritt der Staatsanwaltschaft zu erledigen ist. -/
inductive Erledigung where
  | freispruch
  | einstellungsbeschluss
  deriving DecidableEq, Repr

/-- Die Lage, in der die Staatsanwaltschaft von der Anklage zurücktritt, soweit RS0098081 sie nennt. -/
inductive Ruecktrittslage where
  /-- Der Rücktritt in der Hauptverhandlung (auch nach Vertagung über Monatsfrist). -/
  | inDerHauptverhandlung
  /-- Die Zurückziehung der Anklage außerhalb der Hauptverhandlung. -/
  | ausserhalbDerHauptverhandlung
  /-- Jede andere Lage; der Rechtssatz sagt dazu nichts. -/
  | andereLage
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098081): Der Rücktritt in der Hauptverhandlung ist (auch nach Vertagung über Monatsfrist) mit Freispruch zu erledigen (`some freispruch`), die Zurückziehung der Anklage außerhalb der Hauptverhandlung mit Einstellungsbeschluss (`some einstellungsbeschluss`); für andere Lagen sagt der Rechtssatz nichts (`none`).
    * Rechtsprechung zu § 227. -/
def erledigungDesRuecktritts : Ruecktrittslage → Option Erledigung
  | .inDerHauptverhandlung => some .freispruch
  | .ausserhalbDerHauptverhandlung => some .einstellungsbeschluss
  | .andereLage => none

/-- Rechtsprechung (RS0098086): Keine Beeinträchtigung der Rechte der Staatsanwaltschaft und damit nicht deren Legitimation zur Nichtigkeitsbeschwerde, wenn ein Faktum, von dem ein Rücktritt außerhalb der Hauptverhandlung erfolgte, nicht beschlussmäßig eingestellt, sondern (formal unrichtig) freigesprochen wurde (`ausgeschlossen`); sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 227. -/
def staatsanwaltschaftBeschwert (ruecktrittAusserhalbDerHauptverhandlung freigesprochenStattEingestellt : Bool) : Ausgang :=
  if ruecktrittAusserhalbDerHauptverhandlung && freigesprochenStattEingestellt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0111320): In einem nach § 57 getrennt geführten Verfahren steht dem ehemaligen Beschuldigten nach Einstellung gemäß § 227 Abs 1 ein Anspruch auf Kostenersatz nach § 393a nur dann zu, wenn das konnexe Verfahren nicht mit einem Schuldspruch geendet hat (notwendige, nicht hinreichende Bedingung: `nichtGeregelt` bei Erfüllung, `ausgeschlossen` sonst); für andere Verfahren sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 227. -/
def kostenersatzNach393a (getrenntGefuehrtNach57 einstellungNach227Abs1 : Bool) (konnexesVerfahrenNichtMitSchuldspruchGeendet : Wertung) : Ausgang :=
  if getrenntGefuehrtNach57 && einstellungNach227Abs1 then vonWertungNotwendig konnexesVerfahrenNichtMitSchuldspruchGeendet else .nichtGeregelt

/-- Die Lage, in der die Staatsanwaltschaft die Anklageschrift austauscht. -/
inductive Austauschlage where
  /-- Vor Beginn der Hauptverhandlung (Wortlaut des Abs 2). -/
  | vorBeginnDerHauptverhandlung
  /-- Außerhalb der vertagten Hauptverhandlung vor deren Fortsetzung (RS0121277). -/
  | nachVertagungVorNaechsterHauptverhandlung
  /-- Austausch eines Strafantrags im vereinfachten Verfahren gegen eine Anklageschrift nach Anordnung der Hauptverhandlung (RS0098099). -/
  | strafantragGegenAnklageschriftNachAnordnung
  /-- Aussetzung der Entscheidung des Geschworenengerichts (§ 334 Abs 1) vor der Verweisung durch den Obersten Gerichtshof (RS0128877). -/
  | geschworenengerichtAusgesetztVorVerweisung
  deriving DecidableEq, Repr

/-- § 227 Abs 2 Satz 1 mit RS0098099, RS0121277 und RS0128877: Die Staatsanwaltschaft hat das Recht, die eingebrachte Anklageschrift unter gleichzeitiger Einbringung einer neuen zurückzuziehen, wenn dies erforderlich ist, um eine gemeinsame Verfahrensführung wegen neuer Vorwürfe oder einer auf Grund neuer Tatsachen oder Beweismittel geänderten rechtlichen Beurteilung zu ermöglichen (Recht, hinreichend); nach Anordnung der Hauptverhandlung liegt es ‚zumindest, wenn nicht die Voraussetzungen des § 227 Abs 2 gegeben sind‘ nicht im Ermessen der Staatsanwaltschaft, den Strafantrag gegen eine Anklageschrift auszutauschen (ohne die Voraussetzungen `ausgeschlossen`; sind sie gegeben, sagt der Rechtssatz nichts, `nichtGeregelt`; Abs 2 spricht nur von der Anklageschrift); nach einer Vertagung ist der Austausch bei zwischenzeitigen, die sachliche Zuständigkeit verändernden gerichtlichen Erhebungen zulässig (hinreichend); bei Aussetzung der Entscheidung des Geschworenengerichts ist das Zurückziehen vor der Verweisung unzulässig und wirkungslos (`ausgeschlossen`).
    * @key p227/abs2/satz1 -/
def austauschMoeglich (l : Austauschlage) (voraussetzungenDesAbs2 zwischenzeitigeErhebungenAendernZustaendigkeit : Wertung) : Ausgang :=
  match l with
  | .vorBeginnDerHauptverhandlung => vonWertungHinreichend voraussetzungenDesAbs2
  | .nachVertagungVorNaechsterHauptverhandlung => vonWertungHinreichend zwischenzeitigeErhebungenAendernZustaendigkeit
  | .strafantragGegenAnklageschriftNachAnordnung => vonWertungNotwendig voraussetzungenDesAbs2
  | .geschworenengerichtAusgesetztVorVerweisung => .ausgeschlossen

/-- § 227 Abs 2 Satz 2: Mit der neuen Anklageschrift ist nach den Bestimmungen des 12. Hauptstücks zu verfahren (Pflicht, `besteht`, wenn sie eingebracht wurde; sonst sagt der Text nichts). Die Brücke zu `StPO.EinspruchAnklageschrift.einspruchFristEnde` zeigt, was das für den Einspruch heißt (neue Zustellung, neue Frist).
    * @key p227/abs2/satz2 -/
def verfahrenNachNeuerAnklageschrift (neueAnklageschriftEingebracht : Bool) : Ausgang :=
  if neueAnklageschriftEingebracht then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 220 und RS0125789. -/
theorem beteiligter_beispiele :
    beteiligterDesHauptverfahrens .staatsanwaltschaft = .besteht ∧ beteiligterDesHauptverfahrens .angeklagter = .besteht ∧
    beteiligterDesHauptverfahrens .haftungsbeteiligter = .besteht ∧ beteiligterDesHauptverfahrens .privatanklaeger = .besteht ∧
    beteiligterDesHauptverfahrens .subsidiaranklaeger = .besteht ∧ beteiligterDesHauptverfahrens .privatbeteiligter = .besteht ∧
    beteiligterDesHauptverfahrens .opfer = .nichtGeregelt ∧ beteiligterDesHauptverfahrens .verteidiger = .nichtGeregelt ∧
    zwischenentscheidungAnfechtbar .zeuge false = .ausgeschlossen ∧ zwischenentscheidungAnfechtbar .zeuge true = .nichtGeregelt ∧
    zwischenentscheidungAnfechtbar .angeklagter false = .nichtGeregelt ∧
    zwischenentscheidungAnfechtbar .verteidiger false = .nichtGeregelt ∧ zwischenentscheidungAnfechtbar .vertreterEinesBeteiligten false = .nichtGeregelt ∧
    zwischenentscheidungAnfechtbar .opfer false = .ausgeschlossen ∧ zwischenentscheidungAnfechtbar .sachverstaendiger false = .ausgeschlossen := by
  decide

/-- Beispiele zur Ladung (§ 221 Abs 1 Satz 1, 2, 6 und 7). -/
theorem ladung_beispiele_stpo221 :
    ladungspflicht .angeklagter .nein .nein .nein = .besteht ∧ ladungspflicht .vertreterEinesBeteiligten .nein .nein .nein = .besteht ∧
    ladungspflicht .zeuge .nein .nein .nein = .nichtGeregelt ∧
    ladungspflicht .privatbeteiligter .nein .nein .nein = .besteht ∧ ladungspflicht .privatbeteiligter .ja .nein .nein = .ausgeschlossen ∧
    ladungspflicht .privatbeteiligter .nein .ja .nein = .ausgeschlossen ∧ ladungspflicht .privatbeteiligter .nein .nein .ja = .ausgeschlossen ∧
    ladungspflicht .privatbeteiligter .nein .nein .offen = .offen ∧ ladungspflicht .angeklagter .ja .ja .ja = .besteht ∧
    ladungDarfUnterbleiben .privatbeteiligter .ja .nein .nein = .besteht ∧ ladungDarfUnterbleiben .privatbeteiligter .nein .nein .nein = .nichtGeregelt ∧
    ladungDarfUnterbleiben .angeklagter .ja .ja .ja = .nichtGeregelt ∧
    androhungspflicht .angeklagter = .besteht ∧ androhungspflicht .privatbeteiligter = .nichtGeregelt ∧
    fehlendeAndrohungen (fun _ => true) = [] ∧ fehlendeAndrohungen (fun a => a != .vorfuehrung) = [.vorfuehrung] ∧
    fehlendeAndrohungen (fun _ => false) = [.abwesenheitsverhandlung, .vorfuehrung, .vertagungAufKostenMitVorfuehrung] := by
  decide

/-- Beispiele zur Verständigung (§ 221 Abs 1 Satz 3, 4, 5 und 7) und zur Brücke zu § 61 (`StPO.Verteidiger`). -/
theorem verstaendigung_beispiele_stpo221 :
    zuVerstaendigen .prozessbegleitung .ja = .besteht ∧ zuVerstaendigen .bewaehrungshelfer .nein = .nichtGeregelt ∧
    zuVerstaendigen .kriminalpolizei .ja = .besteht ∧ zuVerstaendigen .kriminalpolizei .offen = .offen ∧
    opferZuVerstaendigen .ja .nein .nein .nein = .nichtGeregelt ∧ opferZuVerstaendigen .nein .nein .nein .offen = .ausgeschlossen ∧ opferZuVerstaendigen .nein .nein .nein .nein = .ausgeschlossen ∧
    opferZuVerstaendigen .ja .ja .nein .nein = .ausgeschlossen ∧ opferZuVerstaendigen .ja .nein .ja .nein = .ausgeschlossen ∧
    opferZuVerstaendigen .ja .nein .nein .ja = .ausgeschlossen ∧ opferZuVerstaendigen .ja .nein .nein .offen = .offen ∧
    opferZuVerstaendigen .offen .nein .nein .nein = .offen ∧
    vorsorgeZuTreffen .ja = .besteht ∧ vorsorgeZuTreffen .nein = .nichtGeregelt ∧ vorsorgeZuTreffen .offen = .offen ∧
    verteidigerVorsorgeErforderlich (notwendigeVerteidigung (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 37)) false = .ja ∧
    verteidigerVorsorgeErforderlich (notwendigeVerteidigung (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 37)) true = .nein ∧
    verteidigerVorsorgeErforderlich (notwendigeVerteidigung (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 36)) false = .offen := by
  decide

/-- Beispiele zur Vorbereitungsfrist (Kalender `argKalender .offen`). Zustellung am Donnerstag, 10. Dezember 2026: acht Tage enden am Freitag, 18. Dezember 2026 (beide Enden gleich); bei 14 Tagen am Donnerstag, 24. Dezember 2026. Verhandlung am 21. Dezember: Frist gewahrt; am 18. Dezember selbst: je nach Zählung nein oder ja. Zustellung am Freitag, 4. Dezember 2026: das rechnerische Ende ist Samstag, der 12. Dezember, das verschobene Montag, der 14. Dezember: Verhandlung am Montag offen, am Dienstag ja, am Freitag davor nein. Zeugenladung: drei Tage ab dem 10. Dezember enden am 13. Dezember (Sonntag), verschoben auf den 14. Dezember. -/
theorem vorbereitungsfrist_beispiele :
    vorbereitungstage false = 8 ∧ vorbereitungstage true = 14 ∧
    mindestfristEnde (argKalender .offen) (tagNr 2026 12 10) 8 = .am (tagNr 2026 12 18) ∧
    mindestfristEnde (argKalender .offen) (tagNr 2026 12 4) 8 = .offen (tagNr 2026 12 12) (tagNr 2026 12 14) ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende false (tagNr 2026 12 10) (tagNr 2026 12 21) = .ja ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende false (tagNr 2026 12 10) (tagNr 2026 12 18) = .nein ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungAmFristendeZulaessig false (tagNr 2026 12 10) (tagNr 2026 12 18) = .ja ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungAmFristendeZulaessig false (tagNr 2026 12 10) (tagNr 2026 12 17) = .nein ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende true (tagNr 2026 12 10) (tagNr 2026 12 21) = .nein ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende true (tagNr 2026 12 10) (tagNr 2026 12 28) = .ja ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende false (tagNr 2026 12 4) (tagNr 2026 12 14) = .offen ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende false (tagNr 2026 12 4) (tagNr 2026 12 15) = .ja ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende false (tagNr 2026 12 4) (tagNr 2026 12 11) = .nein ∧
    zeugenladungSollfrist (argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 10) (tagNr 2026 12 15) = .ja ∧
    zeugenladungSollfrist (argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 10) = .nein ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungAmFristendeZulaessig false (tagNr 2026 12 4) (tagNr 2026 12 12) = .offen ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungAmFristendeZulaessig false (tagNr 2026 12 4) (tagNr 2026 12 13) = .offen ∧
    zeugenladungSollfrist (argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 10) (tagNr 2026 12 14) = .offen ∧
    zeugenladungSollfrist (argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 10) (tagNr 2026 12 12) = .nein ∧
    nichtigkeitWegenKurzerFrist .wortlaut .angeklagter .nein .nein .nein = .besteht ∧
    nichtigkeitWegenKurzerFrist .wortlaut .verteidiger .nein .nein .nein = .besteht ∧
    nichtigkeitWegenKurzerFrist .rechtssatz .verteidiger .nein .nein .nein = .ausgeschlossen ∧
    nichtigkeitWegenKurzerFrist .rechtssatz .angeklagter .nein .nein .nein = .besteht ∧
    nichtigkeitWegenKurzerFrist .rechtssatz .angeklagter .nein .nein .ja = .ausgeschlossen ∧
    nichtigkeitWegenKurzerFrist .wortlaut .angeklagter .nein .nein .ja = .besteht ∧
    nichtigkeitWegenKurzerFrist .wortlaut .angeklagter .ja .nein .nein = .ausgeschlossen ∧
    nichtigkeitWegenKurzerFrist .wortlaut .angeklagter .nein .ja .nein = .ausgeschlossen ∧
    nichtigkeitWegenKurzerFrist .wortlaut .angeklagter .offen .nein .nein = .offen ∧
    keinNachteiligerEinfluss .ja .ja = .ja ∧ keinNachteiligerEinfluss .ja .nein = .offen ∧ keinNachteiligerEinfluss .nein .ja = .offen ∧
    keinNachteiligerEinfluss .nein .nein = .offen ∧ keinNachteiligerEinfluss .ja .offen = .offen ∧
    nichtigkeitWegenKurzerFrist .rechtssatz .angeklagter .nein .nein (keinNachteiligerEinfluss .ja .ja) = .ausgeschlossen ∧
    nichtigkeitWegenKurzerFrist .rechtssatz .angeklagter .nein .nein (keinNachteiligerEinfluss .ja .nein) = .offen := by
  decide +kernel

/-- Beispiele zum Wechsel des Verteidigers und zu den Rechtssätzen zur Frist (RS0098367, RS0098365, RS0098279, RS0098329, RS0098131). -/
theorem verteidiger_wechsel_beispiele :
    massgeblicheZustellungVerteidiger (some (tagNr 2026 12 10)) (tagNr 2026 12 15) = tagNr 2026 12 10 ∧
    massgeblicheZustellungVerteidiger none (tagNr 2026 12 15) = tagNr 2026 12 15 ∧
    vorbereitungsfristGewahrt (argKalender .offen) .verhandlungNachFristende false
      (massgeblicheZustellungVerteidiger (some (tagNr 2026 12 10)) (tagNr 2026 12 15)) (tagNr 2026 12 21) = .ja ∧
    vorbereitungsfristErforderlich .ladungZurHauptverhandlung = .besteht ∧
    vorbereitungsfristErforderlich .anklageausdehnungInDerHauptverhandlung = .ausgeschlossen ∧
    vorbereitungsfristErforderlich .anklagemodifizierung = .ausgeschlossen ∧
    nichtigkeitsgrundBeiBehinderung .z3 .ja = .ausgeschlossen ∧ nichtigkeitsgrundBeiBehinderung .z4 .ja = .nichtGeregelt ∧
    nichtigkeitsgrundBeiBehinderung .z4 .nein = .ausgeschlossen ∧ nichtigkeitsgrundBeiBehinderung .z4 .offen = .offen ∧
    absoluteNichtigkeitOhneVerteidiger (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 37) false = .besteht ∧
    absoluteNichtigkeitOhneVerteidiger (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 37) true = .nichtGeregelt ∧
    absoluteNichtigkeitOhneVerteidiger (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 36) false = .nichtGeregelt ∧
    absoluteNichtigkeitOhneVerteidiger (ohneHaft .bezirksgericht .hauptverhandlung 60) false = .nichtGeregelt := by
  decide +kernel

/-- Brücken der Vorbereitungsfrist: Der Ort (§ 221 Abs 3) und die Ersatzrichter (Abs 4) hängen an der Frist: Bei erwarteter längerer Dauer sind Ersatzrichter zu laden und gilt die 14-tägige Frist. -/
theorem vorbereitungsfrist_bruecken :
    verhandlungsortErlaubt .sitzDesLandesgerichts .nein false = .besteht ∧
    verhandlungsortErlaubt .andererOrtImSprengel .ja true = .besteht ∧ verhandlungsortErlaubt .andererOrtImSprengel .nein true = .nichtGeregelt ∧
    verhandlungsortErlaubt .andererOrtImSprengel .ja false = .nichtGeregelt ∧ verhandlungsortErlaubt .andererOrtImSprengel .offen true = .offen ∧
    ersatzrichterZuLaden .ja = .besteht ∧ vorbereitungstage (decide (ersatzrichterZuLaden .ja = .besteht)) = 14 ∧
    ersatzrichterZuLaden .nein = .nichtGeregelt ∧ vorbereitungstage (decide (ersatzrichterZuLaden .nein = .besteht)) = 8 ∧
    ersatzbesetzungBedachtErforderlich .ja .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, true] = .besteht ∧
    ersatzbesetzungBedachtErforderlich .ja .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, false] = .nichtGeregelt ∧
    ersatzbesetzungBedachtErforderlich .ja .schoeffengericht ⟨127, 0, none, none, none⟩ true false [] [true, true] = .nichtGeregelt ∧
    ersatzbesetzungBedachtErforderlich .nein .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, true] = .nichtGeregelt ∧
    ersatzbesetzungBedachtErforderlich .offen .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, true] = .offen ∧
    ersatzbesetzungBedachtErforderlich .offen .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, false] = .nichtGeregelt := by
  decide

/-- Beispiele zu den Beweisanträgen (§ 222 Abs 1 bis 3; Kalender `argKalender .offen`): Mitteilung am Montag, 14. Dezember 2026, Hauptverhandlung am Freitag, 18. Dezember: drei Tage sind bis zum 17. Dezember gewahrt. -/
theorem beweisantrag_beispiele :
    ausfertigungenAusreichend 4 4 = .ja ∧ ausfertigungenAusreichend 4 3 = .nein ∧ ausfertigungenAusreichend 0 0 = .ja ∧
    mitteilungDerListe .ja = .besteht ∧ mitteilungDerListe .nein = .nichtGeregelt ∧ mitteilungDerListe .offen = .offen ∧
    entscheidungVorbehalten .nein = .besteht ∧ entscheidungVorbehalten .ja = .nichtGeregelt ∧ entscheidungVorbehalten .offen = .offen ∧
    mitteilungRechtzeitig (argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 14) (tagNr 2026 12 18) = .ja ∧
    mitteilungRechtzeitig (argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 14) (tagNr 2026 12 17) = .nein ∧
    mitteilungRechtzeitig (argKalender .offen) .verhandlungAmFristendeZulaessig (tagNr 2026 12 14) (tagNr 2026 12 17) = .ja ∧
    gegenaeusserungMoeglich .verteidiger = .besteht ∧ gegenaeusserungMoeglich .angeklagter = .nichtGeregelt ∧
    stellungnahmeAnschliessbar .ja = .besteht ∧ stellungnahmeAnschliessbar .nein = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu den Rechtssätzen zu § 222 (RS0098392, RS0097853, RS0130225, RS0133044). -/
theorem beweisantrag_rechtsprechung_beispiele :
    folgeNichtRechtzeitigerBeweisantrag .nichtigkeit .nein = .ausgeschlossen ∧ folgeNichtRechtzeitigerBeweisantrag .praeklusion .ja = .ausgeschlossen ∧
    folgeNichtRechtzeitigerBeweisantrag .ablehnung .nein = .ausgeschlossen ∧ folgeNichtRechtzeitigerBeweisantrag .ablehnung .ja = .nichtGeregelt ∧
    folgeNichtRechtzeitigerBeweisantrag .ablehnung .offen = .offen ∧
    abweisungVorHauptverhandlung .ja = .ausgeschlossen ∧ abweisungVorHauptverhandlung .nein = .nichtGeregelt ∧
    abweisungVorHauptverhandlung .offen = .offen ∧
    eigenerBeweiswert .privater = .ausgeschlossen ∧ eigenerBeweiswert .gericht = .nichtGeregelt ∧
    schlussfolgerungPrivaterBeruecksichtigen .ja = .nichtGeregelt ∧ schlussfolgerungPrivaterBeruecksichtigen .nein = .ausgeschlossen ∧
    schlussfolgerungPrivaterBeruecksichtigen .offen = .offen := by
  decide

/-- Beispiele zur Vertagung (§ 226 Abs 1 bis 4). -/
theorem vertagung_beispiele :
    vertagungMoeglich .sonstiger .ja .nein .nein .nein = .besteht ∧ vertagungMoeglich .sonstiger .nein .nein .ja .nein = .besteht ∧
    vertagungMoeglich .sonstiger .nein .nein .nein .nein = .nichtGeregelt ∧ vertagungMoeglich .sonstiger .nein .offen .nein .nein = .offen ∧
    vertagungsantragVollstaendig true true true = true ∧ vertagungsantragVollstaendig true false false = true ∧
    vertagungsantragVollstaendig true true false = false ∧ vertagungsantragVollstaendig false false false = false ∧
    vertagungWegenVerhinderung .verteidiger .ja .ja .nein = .besteht ∧ vertagungWegenVerhinderung .verteidiger .ja .nein .nein = .ausgeschlossen ∧
    vertagungWegenVerhinderung .verteidiger .ja .offen .nein = .offen ∧ vertagungWegenVerhinderung .verteidiger .nein .offen .nein = .nichtGeregelt ∧
    vertagungWegenVerhinderung .andererBeteiligter .ja .nein .nein = .besteht ∧
    vertagungWegenVerhinderung .andererBeteiligter .ja .nein .ja = .ausgeschlossen ∧
    vertagungWegenVerhinderung .andererBeteiligter .nein .nein .nein = .nichtGeregelt ∧
    vertagungWegenVerhinderung .angeklagter .ja .nein .ja = .besteht ∧
    selbstaendigesRechtsmittel .vertagungNachAbs1 true .nein = .ausgeschlossen ∧
    selbstaendigesRechtsmittel .vertagungNachAbs1 false .nein = .nichtGeregelt ∧
    selbstaendigesRechtsmittel .unterbrechungImDisziplinarverfahren true .ja = .ausgeschlossen ∧
    selbstaendigesRechtsmittel .unterbrechungImDisziplinarverfahren true .nein = .nichtGeregelt ∧
    selbstaendigesRechtsmittel .unterbrechungImDisziplinarverfahren true .offen = .offen := by
  decide

/-- Beispiele zu den Rechtssätzen zu § 226 (RS0132094, RS0097914, RS0099099, RS0099244, RS0098653). -/
theorem vertagung_rechtsprechung_beispiele :
    vertagungMoeglich .beweisergebnisAusAnderemVerfahrenAbwarten .ja .ja .ja .ja = .ausgeschlossen ∧
    verhandlungsfaehigkeitsZweifel .nochNichtAngeordnet .nein = .ausgeschlossen ∧
    verhandlungsfaehigkeitsZweifel .angeordnet .nein = .besteht ∧ verhandlungsfaehigkeitsZweifel .angeordnet .ja = .nichtGeregelt ∧
    verhandlungsfaehigkeitsZweifel .angeordnet .offen = .offen ∧
    nichtigkeitsgrundZ4Moeglich .inDerHauptverhandlungGestellt .ja = .nichtGeregelt ∧ nichtigkeitsgrundZ4Moeglich .inDerHauptverhandlungGestellt .nein = .ausgeschlossen ∧
    nichtigkeitsgrundZ4Moeglich .schriftsatzInDerHauptverhandlungWiederholt .ja = .nichtGeregelt ∧
    nichtigkeitsgrundZ4Moeglich .schriftsatzOhneWiederholung .ja = .ausgeschlossen ∧
    nichtigkeitsgrundZ4Moeglich .anschlussAnAntragEinesAnderen .ja = .nichtGeregelt ∧
    nichtigkeitsgrundZ4Moeglich .anschlussAnAntragEinesAnderen .offen = .offen := by
  decide

/-- Beispiele zum Rücktritt (§ 227 Abs 1; Brücke zu `StPO.Privatanklaeger.verstaendigungErforderlich`, § 72 Abs 3). -/
theorem ruecktritt_beispiele_stpo227 :
    nach72Abs3Vorzugehen true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich true false false) = .besteht ∧
    einstellungDurchVorsitzenden true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich true false false) .nein = .nichtGeregelt ∧
    einstellungDurchVorsitzenden true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich true false false) .ja = .besteht ∧
    einstellungDurchVorsitzenden true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich true false false) .offen = .offen ∧
    nach72Abs3Vorzugehen true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich false false false) = .nichtGeregelt ∧
    einstellungDurchVorsitzenden true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich false false false) .nein = .besteht ∧
    einstellungDurchVorsitzenden true (AustrianLawLean.StPO.Privatanklaeger.verstaendigungErforderlich false false false) .offen = .besteht ∧
    nach72Abs3Vorzugehen false .besteht = .nichtGeregelt ∧ einstellungDurchVorsitzenden false .nichtGeregelt .ja = .nichtGeregelt ∧
    einstellungDurchVorsitzenden true .offen .nein = .offen ∧ einstellungDurchVorsitzenden true .offen .ja = .besteht ∧
    erledigungDesRuecktritts .inDerHauptverhandlung = some .freispruch ∧ erledigungDesRuecktritts .ausserhalbDerHauptverhandlung = some .einstellungsbeschluss ∧
    erledigungDesRuecktritts .andereLage = none ∧
    staatsanwaltschaftBeschwert true true = .ausgeschlossen ∧ staatsanwaltschaftBeschwert true false = .nichtGeregelt ∧
    staatsanwaltschaftBeschwert false true = .nichtGeregelt ∧
    kostenersatzNach393a true true .ja = .nichtGeregelt ∧ kostenersatzNach393a true true .nein = .ausgeschlossen ∧
    kostenersatzNach393a true true .offen = .offen ∧ kostenersatzNach393a false true .nein = .nichtGeregelt ∧
    kostenersatzNach393a true false .nein = .nichtGeregelt := by
  decide

/-- Beispiele zum Austausch der Anklageschrift (§ 227 Abs 2). -/
theorem austausch_beispiele_stpo227 :
    austauschMoeglich .vorBeginnDerHauptverhandlung .ja .nein = .besteht ∧ austauschMoeglich .vorBeginnDerHauptverhandlung .nein .ja = .nichtGeregelt ∧
    austauschMoeglich .vorBeginnDerHauptverhandlung .offen .nein = .offen ∧
    austauschMoeglich .nachVertagungVorNaechsterHauptverhandlung .nein .ja = .besteht ∧
    austauschMoeglich .nachVertagungVorNaechsterHauptverhandlung .ja .nein = .nichtGeregelt ∧
    austauschMoeglich .strafantragGegenAnklageschriftNachAnordnung .ja .nein = .nichtGeregelt ∧
    austauschMoeglich .strafantragGegenAnklageschriftNachAnordnung .nein .ja = .ausgeschlossen ∧
    austauschMoeglich .strafantragGegenAnklageschriftNachAnordnung .offen .nein = .offen ∧
    austauschMoeglich .geschworenengerichtAusgesetztVorVerweisung .ja .ja = .ausgeschlossen ∧
    verfahrenNachNeuerAnklageschrift true = .besteht ∧ verfahrenNachNeuerAnklageschrift false = .nichtGeregelt := by
  decide

/-- Brücke zum Einspruch (`StPO.EinspruchAnklageschrift.einspruchFristEnde`): Wird die Anklageschrift zurückgezogen und eine neue eingebracht, beginnt der Einspruch gegen die neue mit deren Zustellung: Zustellung am Donnerstag, 10. Dezember 2026, Ende der 14 Tage am Donnerstag, 24. Dezember 2026. -/
theorem austausch_bruecke :
    verfahrenNachNeuerAnklageschrift true = .besteht ∧
    AustrianLawLean.StPO.EinspruchAnklageschrift.einspruchFristEnde (argKalender .offen) false (some (tagNr 2026 12 10)) none =
      some (.am (tagNr 2026 12 24)) := by
  decide +kernel

end AustrianLawLean.StPO.VorbereitungHauptverhandlung
