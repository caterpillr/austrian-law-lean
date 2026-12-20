import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.BeweiswuerdigungFreispruch
import AustrianLawLean.StPO.VerlesungProtokolle
import AustrianLawLean.StPO.Verteidiger
import AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil
import AustrianLawLean.StPO.VorbereitungHauptverhandlung

/-!
# Nichtigkeitsgründe gegen das Urteil des Schöffengerichts (§§ 281, 281a StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 281 (`NOR40267191`), § 281a (`NOR40093271`).

Das Modul rechnet, **ob ein Nichtigkeitsgrund mit der Nichtigkeitsbeschwerde geltend gemacht werden kann**: gegen welches Urteil und in welche Richtung (Abs 1 Satz 1), aus welchem Grund des Katalogs (Z 1 bis 11), welche Gründe nie zum Nachteil des Angeklagten wirken (Abs 2), unter welchen Bedingungen Z 2, 3 und 4 zum Vorteil oder zum Nachteil des Angeklagten geltend gemacht werden können (Abs 3), die Rügeausnahme der Z 1 und den Sondergrund des § 281a. Ob der Grund selbst vorliegt, ist Sache der Module der jeweiligen Verfahrensvorschrift; das Modul nimmt deren **Ergebnis als Eingabe** und verbindet es mit den Sperren dieses Paragraphen (`geltendmachungMoeglich`). Echte Brücken (gerechnete Ergebnisse fremder Module als Eingabe) stehen in `nichtigkeitOhneVerteidigerBeschwerde` (Z 1a), `z3ProtokollBeschwerde` (Z 3), `z4AntragBeschwerde` (Z 4) und `z5BeweismittelBeschwerde` (Z 5).

Zitate:
* **§ 281 StPO:**
  * § 281 Abs 1 Satz 1: „Die Nichtigkeitsbeschwerde kann gegen ein freisprechendes Urteil nur zum Nachteile, gegen ein verurteilendes sowohl zum Vorteile als auch zum Nachteile des Angeklagten ergriffen werden, jedoch, sofern sie nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen ist, nur wegen eines der folgenden Nichtigkeitsgründe:“
  * § 281 Abs 1 Z 1: „wenn das Schöffengericht nicht gehörig besetzt war, wenn nicht alle Richter der ganzen Verhandlung beiwohnten oder wenn sich ein ausgeschlossener Richter (§§ 43 und 46) an der Entscheidung beteiligte; es sei denn, daß der die Nichtigkeit begründende Tatumstand dem Beschwerdeführer noch vor oder während der Hauptverhandlung bekannt und von ihm nicht gleich beim Beginne der Hauptverhandlung oder sofort, nachdem er in dessen Kenntnis gelangt war, geltend gemacht wurde;“
  * § 281 Abs 1 Z 1a: „wenn der Angeklagte nicht während der ganzen Hauptverhandlung durch einen Verteidiger vertreten war, obwohl dies zwingend vorgeschrieben war;“
  * § 281 Abs 1 Z 2: „wenn ein Protokoll oder ein anderes amtliches Schriftstück über eine nichtige Erkundigung oder Beweisaufnahme im Ermittlungsverfahren trotz Widerspruchs des Beschwerdeführers in der Hauptverhandlung verlesen wurde;“
  * § 281 Abs 1 Z 3: „wenn in der Hauptverhandlung eine Bestimmung verletzt oder missachtet worden ist, deren Einhaltung das Gesetz bei sonstiger Nichtigkeit anordnet (§§ 115j Abs. 1, 126 Abs. 4, 140 Abs. 1, 144 Abs. 1, 155 Abs. 1, 157 Abs. 2 und 159 Abs. 3, 221 Abs. 2, 228, 240a, 250, 252, 260, 271, 427, 434d Abs. 1 und 2 sowie 439 Abs. 1 und 2);“
  * § 281 Abs 1 Z 4: „wenn während der Hauptverhandlung über einen Antrag des Beschwerdeführers nicht erkannt worden ist oder wenn durch einen gegen seinen Antrag oder Widerspruch gefassten Beschluss Gesetze oder Grundsätze des Verfahrens hintangesetzt oder unrichtig angewendet worden sind, deren Beobachtung durch grundrechtliche Vorschriften, insbesondere durch Art. 6 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, oder sonst durch das Wesen eines die Strafverfolgung und die Verteidigung sichernden, fairen Verfahrens geboten ist;“
  * § 281 Abs 1 Z 5: „wenn der Ausspruch des Schöffengerichts über entscheidende Tatsachen (§ 270 Abs. 2 Z. 4 und 5) undeutlich, unvollständig oder mit sich selbst im Widerspruch ist; wenn für diesen Ausspruch keine oder nur offenbar unzureichende Gründe angegeben sind; oder wenn zwischen den Angaben der Entscheidungsgründe über den Inhalt einer bei den Akten befindlichen Urkunde oder über eine Aussage und der Urkunde oder dem Vernehmungs- oder Sitzungsprotokoll selbst ein erheblicher Widerspruch besteht;“
  * § 281 Abs 1 Z 5a: „wenn sich aus den Akten erhebliche Bedenken gegen die Richtigkeit der dem Ausspruch über die Schuld zugrunde gelegten entscheidenden Tatsachen ergeben;“
  * § 281 Abs 1 Z 6: „wenn das Schöffengericht zu Unrecht seine Unzuständigkeit (§ 261) ausgesprochen hat;“
  * § 281 Abs 1 Z 7: „wenn das ergangene Endurteil die Anklage nicht erledigt oder“
  * § 281 Abs 1 Z 8: „diese gegen die Vorschrift der § 262, § 263, § 267 und § 434b Abs. 3 überschritten hat;“
  * § 281 Abs 1 Z 9 Satz 1: „wenn durch den Ausspruch über die Frage,“
  * § 281 Abs 1 Z 9 lit a: „ob die dem Angeklagten zur Last fallende Tat eine zur Zuständigkeit der Gerichte gehörige strafbare Handlung begründe,“
  * § 281 Abs 1 Z 9 lit b: „ob Umstände vorhanden seien, durch die die Strafbarkeit der Tat aufgehoben oder die Verfolgung wegen der Tat ausgeschlossen ist, endlich“
  * § 281 Abs 1 Z 9 lit c: „ob die nach dem Gesetz erforderliche Anklage fehle,“
  * § 281 Abs 1 Z 9 Schlussteil: „ein Gesetz verletzt oder unrichtig angewendet wurde;“
  * § 281 Abs 1 Z 10: „wenn die der Entscheidung zugrunde liegende Tat durch unrichtige Gesetzesauslegung einem Strafgesetz unterzogen wurde, das darauf nicht anzuwenden ist;“
  * § 281 Abs 1 Z 10a: „wenn nach der Bestimmung des § 199 über die Einstellung des Verfahrens, anderen auf sie verweisenden Vorschriften oder nach § 37 SMG vorzugehen gewesen wäre;“
  * § 281 Abs 1 Z 11: „wenn das Schöffengericht seine Strafbefugnis überschritten oder bei dem Ausspruch über die Strafe für die Strafbemessung maßgebende entscheidende Tatsachen offenbar unrichtig beurteilt oder in unvertretbarer Weise gegen Bestimmungen über die Strafbemessung verstoßen hat.“
  * § 281 Abs 2: „Die im Abs. 1 Z. 1a und 5a erwähnten Nichtigkeitsgründe können zum Nachteil des Angeklagten nicht geltend gemacht werden.“
  * § 281 Abs 3 Satz 1: „Die unter Abs. 1 Z. 2, 3 und 4 erwähnten Nichtigkeitsgründe können zum Vorteile des Angeklagten nicht geltend gemacht werden, wenn unzweifelhaft erkennbar ist, daß die Formverletzung auf die Entscheidung keinen dem Angeklagten nachteiligen Einfluß üben konnte.“
  * § 281 Abs 3 Satz 2: „Zum Nachteile des Angeklagten können sie, abgesehen von dem im § 282 Abs. 2 geregelten Fall, nur geltend gemacht werden, wenn erkennbar ist, daß die Formverletzung einen die Anklage beeinträchtigenden Einfluß auf die Entscheidung zu üben vermochte, und wenn außerdem der Ankläger sich ihr widersetzt, die Entscheidung des Schöffengerichts begehrt und sich sofort nach der Verweigerung oder Verkündung dieser Entscheidung die Nichtigkeitsbeschwerde vorbehalten hat.“
* **§ 281a StPO:**
  * § 281a: „Der Umstand, dass ein unzuständiges Oberlandesgericht die Rechtswirksamkeit der Anklageschrift festgestellt hat (§ 215), kann mit einer gegen das Urteil gerichteten Nichtigkeitsbeschwerde geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 281 je Nichtigkeitsgrund (Z 1, 1a, 2, 4, 5, 5a, 6, 7, 8, 9, 10a, 11, 3 und Abs 3) die ersten 10 Treffer je Abfrage, bei den Gründen mit mehr als 10 Treffern (Z 1: 100, Z 1a: 32, Z 2: 43, Z 4: 460, Z 5: 416, Z 5a: 100, Z 6: 18, Z 7: 31, Z 8: 103, Z 9: 237, Z 10a: 16, Z 11: 335, Abs 3: 58) **nur diese ersten 10 gelesen**, die übrigen nicht abgefragt; § 281a: 8 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH. Die Auswahl hat die tragenden Rechtssätze je Nichtigkeitsgrund genommen, die einen gesetzlichen Satz in eine Bedingung der Geltendmachung übersetzen; Rechtssätze zur Ausführung der Rüge (Darstellung, Begründungspflichten des Beschwerdeführers) und zur Beweiswürdigung im Einzelfall sind nicht gerechnet.
* **OGH RS0106091** (`ECLI:AT:OGH0002:1996:RS0106091`): »Bei der Beurteilung, ob dem Beschwerdeführer der die Nichtigkeit nach § 281 Abs 1 Z 1 StPO begründende Tatumstand schon vor (oder spätestens bis zum Ende) der Hauptverhandlung bekannt geworden ist, ist auf objektive Kriterien, nämlich im gegebenen Konnex auf die Zugänglichkeit des relevanten Tatsachensubstrats, nicht aber auf das darauf basierende individuell unterschiedliche, letztlich unüberprüfbare Erfassen der sich daraus ergebenden rechtlichen Konsequenzen abzustellen.« Gerechnet in `z1AusnahmeGesperrt` (Eingabe: Bekanntwerden nach objektiven Kriterien, das Modell rechnet die Zugänglichkeit des Tatsachensubstrats nicht selbst, sondern nimmt die Wertung als Eingabe).
* **OGH RS0119225** (`ECLI:AT:OGH0002:2004:RS0119225`): »Wird der die Nichtigkeit begründende Tatumstand dem Beschwerdeführer vor oder während der Hauptverhandlung bekannt und dennoch erstmalig - und daher objektiv verspätet - in der Nichtigkeitsbeschwerde geltend gemacht, hat der Beschwerdeführer darzulegen, aus welchem Grund er an der Rüge allenfalls bei Beginn oder im Verlauf der Hauptverhandlung gehindert war.« Gerechnet in `z1AusnahmeGesperrt` (objektiv verspätete Geltendmachung: gesperrt; ob der Beschwerdeführer an der Rüge gehindert war, ist die Wertung der Eingabe, ob rechtzeitig geltend gemacht wurde).
* **OGH RS0099146** (`ECLI:AT:OGH0002:1976:RS0099146`): »Dass die Entscheidung durch ein Gericht höherer Ordnung (vorliegend Schöffengericht statt Einzelrichter) ergangen ist, begründet niemals Nichtigkeit.« Gerechnet in `besetzungMangelNichtigkeit` (Entscheidung durch ein Gericht höherer Ordnung begründet niemals Nichtigkeit: `ausgeschlossen`).
* **OGH RS0126676** (`ECLI:AT:OGH0002:2011:RS0126676`): »Nichtigkeit nach Z 1a liegt vor, wenn der Angeklagte nicht während der ganzen Hauptverhandlung durch einen Verteidiger vertreten war, obwohl dies zwingend vorgeschrieben war. Verteidiger im Sinn dieser Bestimmung ist nach der Legaldefinition des § 48 Abs 1 Z 4 StPO „eine zur Ausübung der Rechtsanwaltschaft, eine sonst gesetzlich zur Vertretung im Strafverfahren berechtigte oder eine Person, die an einer inländischen Universität die Lehrbefugnis für Strafrecht und Strafprozessrecht erworben hat“, sowie eine „bei Gericht tätige, zum Richteramt befähigte Person“, welche nach § 62 StPO als Rechtsbeistand des Angeklagten (§ 48 Abs 2 StPO) bestellt werden kann.« Gerechnet in `verteidigerFehltInAbschnitt` und `nichtigkeitOhneVerteidigerBeschwerde` (Verteidiger ist, wer die Funktion in der Hauptverhandlung förmlich ausübt).
* **OGH RS0098019** (`ECLI:AT:OGH0002:1972:RS0098019`): »Fehlt bei notwendiger Verteidigung der Verteidiger auch nur bei der Urteilsverkündung und Rechtsmittelbelehrung, ist das Urteil nichtig (RZ 1962,273; RZ 1971,12; EvBl 1971/114).« Gerechnet in `verteidigerFehltInAbschnitt` (Fehlt der Verteidiger auch nur bei der Urteilsverkündung oder der Rechtsmittelbelehrung, ist das Urteil nichtig).
* **OGH RS0129161** (`ECLI:AT:OGH0002:2013:RS0129161`): »Die kontradiktorische Vernehmung (§ 165 StPO) ist - ungeachtet einer Verlesung des darüber aufgenommenen Protokolls oder Vorführung der Ton- und Bildaufnahmen (§ 252 Abs 1 Z 2a StPO) - nicht Teil der "ganzen Hauptverhandlung" iSd § 281 Abs 1 Z 1a StPO.« Gerechnet in `verteidigerFehltInAbschnitt` (die kontradiktorische Vernehmung ist nicht Teil der ganzen Hauptverhandlung: `ausgeschlossen`).
* **OGH RS0099257** (`ECLI:AT:OGH0002:1991:RS0099257`): »Ein Angeklagter ist nicht zur Geltendmachung des behaupteten Beschwerdegrundes einer mangelnden Vertretung eines Mitangeklagten legitimiert, denn Rechtsmittel setzen grundsätzlich eine Beeinträchtigung der Rechte dessen voraus, zu dessen Gunsten sie ergriffen werden (Mayerhofer-Rieder StPO 3.Auflage E 1 zu § 282).« Gerechnet in `z1aLegitimiert` (ein Angeklagter ist nicht legitimiert, die mangelnde Vertretung eines Mitangeklagten zu rügen).
* **OGH RS0099358** (`ECLI:AT:OGH0002:1961:RS0099358`): »Unter einem nach dem Gesetz nichtigen Vorerhebungsakt und Voruntersuchungsakt kann nur ein solcher verstanden werden, dessen Nichtigkeit durch die StPO normiert wird.« Gerechnet in `z2NichtigerVorerhebungsakt` (nichtig ist nur, was die StPO selbst als nichtig anordnet).
* **OGH RS0099326** (`ECLI:AT:OGH0002:1982:RS0099326`): »Voraussetzung für das Vorliegen dieses Nichtigkeitsgrundes ist die Verwahrung, das ist ein zwar nicht an eine bestimmte Form gebundener, aber doch unmissverständlich und ausdrücklich erklärter Widerspruch gegen eine beabsichtigte Verlesung; eine nachträgliche Verwahrung hingegen ist nur dann wirksam, wenn der Beschwerdeführer an einem rechtzeitigen Widerspruch gehindert worden wäre, wie etwa durch den Beginn der Verlesung ohne vorherige Ankündigung.« Gerechnet in `z2Verwahrung` (ausdrücklicher, unmissverständlicher Widerspruch als Voraussetzung: notwendige Bedingung).
* **OGH RS0116040** (`ECLI:AT:OGH0002:2002:RS0116040`): »Zur Geltendmachung des Nichtigkeitsgrundes nach § 281 Abs 1 Z 2 StPO ist der Beschwerdeführer nicht legitimiert, wenn er sich mit der Verlesung sämtlicher Schriftstücke uneingeschränkt und somit die ursprüngliche Verwahrung widerrufend einverstanden erklärt hat.« Gerechnet in `z2Verwahrung` (wer der Verlesung sämtlicher Schriftstücke uneingeschränkt zustimmt, ist zur Rüge nicht legitimiert).
* **OGH RS0097908** (`ECLI:AT:OGH0002:1991:RS0097908`): »Ein Verstoß gegen § 153 StPO ist nicht mit Nichtigkeit bedroht.« Gerechnet in `z3Nichtigkeit` (ein Verstoß gegen § 153 StPO ist nicht mit Nichtigkeit bedroht), ebenso RS0097980 (§ 241), RS0098061 (§ 245) und RS0098133 (§ 247): die Klammerliste der Z 3 ist abschließend, andere Vorschriften sind `ausgeschlossen`.
* **OGH RS0098944** (`ECLI:AT:OGH0002:1969:RS0098944`): »Bei einer Entfernung des Angeklagten aus dem Sitzungssaal nach § 234 StPO kann die Verhandlung in seiner Abwesenheit bis zum Schluss durchgeführt werden, ohne dass dies von Nichtigkeit bedroht wäre (so schon RZ 1936,204, EvBl 1947/708).« Gerechnet in `z3Nichtigkeit` (Entfernung des Angeklagten nach § 234 ist nicht Teil der Liste: `ausgeschlossen`; die Fortführung der Verhandlung in seiner Abwesenheit ist nicht nichtig).
* **OGH RS0098023** (`ECLI:AT:OGH0002:1977:RS0098023`): »Die Nichtverlesung der Anklageschrift in einer gemäß § 276 a StPO neu durchgeführten Verhandlung ist nach § 281 Abs 1 Z 3 StPO nichtig.« Gerechnet in `z3Nichtigkeit` (die Nichtverlesung der Anklageschrift in der nach § 276a neu durchgeführten Verhandlung ist als Verletzung des § 244 nichtig; Eingabe `verletzt`).
* **OGH RS0098495** (`ECLI:AT:OGH0002:1950:RS0098495`): »Wenngleich das Gericht nach § 258 StPO in der Beweiswürdigung vollkommen freie Hand hat, so ist es doch verpflichtet, im Urteil bei sonstiger Nichtigkeit zu zeigen, dass es alle vorgekommenen entscheidenden Beweismittel gewürdigt habe, und zu erörtern, wie es über die seinen Feststellungen entgegenstehenden Beweistatsachen hinweggekommen ist (KH 2642). Ein Urteil ist daher wegen Unvollständigkeit des Ausspruches über entscheidende Tatsachen nichtig, wenn das Gericht bei der Feststellung einer entscheidenden Tatsache in der Hauptverhandlung erörterte Tatsachen oder aufgenommene Beweise mit Stillschweigen übergeht oder ungewürdigt lässt (SSt XI/21, VIII/16, VI/16 ua).« Gerechnet in `z5BeweismittelBeschwerde` (Pflicht, alle vorgekommenen entscheidenden Beweismittel zu würdigen; Brücke zu `BeweiswuerdigungFreispruch`).
* **OGH RS0098653** (`ECLI:AT:OGH0002:1991:RS0098653`): »Der Nichtigkeitsgrund des § 281 Abs 1 Z 4 StPO kann nur geltend gemacht werden, wenn der Antrag, dessen Ablehnung den Beschwerdegrund bildet, nach dem Inhalt des Protokolls über die Hauptverhandlung gestellt worden ist.« Gerechnet in `z4AntragBeschwerde` über `VorbereitungHauptverhandlung.nichtigkeitsgrundZ4Moeglich` (Antrag nach dem Inhalt des Protokolls).
* **OGH RS0099244** (`ECLI:AT:OGH0002:1959:RS0099244`): »Voraussetzung für die Geltendmachung des Nichtigkeitsgrundes der Z 4 des § 281 StPO ist ua ein in der Hauptverhandlung gestellter Antrag des Beschwerdeführers. Der Beschwerdeführer kann jedoch auch den von einem anderen (zB vom Staatsanwalt) gestellten Antrag dadurch, dass er sich ihm anschließt, zu seinem eigenen machen.« Gerechnet in `z4AntragBeschwerde` (Anschluss an den Antrag eines anderen genügt).
* **OGH RS0098840** (`ECLI:AT:OGH0002:1958:RS0098840`): »Ein nicht auf § 261 StPO gestütztes, sondern wegen sonstiger sachlicher Unzuständigkeit gefälltes Unzuständigkeitsurteil kann mit dem Nichtigkeitsgrund der Z 6 des § 281 StPO nicht bekämpft werden. Ein solches dem Gesetze nicht entsprechendes Urteil kann nur im Wege einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes beseitigt werden.« Gerechnet in `z6Unzustaendigkeitsurteil` (ein nicht auf § 261 gestütztes Unzuständigkeitsurteil kann mit Z 6 nicht bekämpft werden: `ausgeschlossen`).
* **OGH RS0099866** (`ECLI:AT:OGH0002:1994:RS0099866`): »Der Nichtigkeitsgrund nach § 281 a StPO liegt nur dann vor, wenn der einer Anklage Folge gebende (§ 214) oder einen Anklagebeschluß fassende (§ 218) Gerichtshof zweiter Instanz örtlich unzuständig war.« Gerechnet in `nichtigkeitNach281a` (nur wenn der Gerichtshof zweiter Instanz örtlich unzuständig war).
* **OGH RS0099868** (`ECLI:AT:OGH0002:1995:RS0099868`): »Der Beschwerdeführer hat nach der Aktenlage keinen Einspruch gegen die Anklageschrift erhoben, sodaß der Nichtigkeitsgrund des § 281 a StPO bei ihm schon von vornherein nicht verwirklicht worden sein konnte.« Gerechnet in `nichtigkeitNach281a` (ohne Einspruch gegen die Anklageschrift kann der Grund nicht verwirklicht sein: `ausgeschlossen`).
* **OGH RS0126141** (`ECLI:AT:OGH0002:2010:RS0126141`): »Bei Geltendmachung des Nichtigkeitsgrundes des § 281a StPO ist auf die Verdachtsannahmen des Oberlandesgerichts abzustellen.« Gerechnet in `nichtigkeitNach281a` (maßgeblich sind die Verdachtsannahmen des Oberlandesgerichts: Eingabe `ortUnzustaendig`).
* **OGH RS0125453** (`ECLI:AT:OGH0002:2009:RS0125453`): »Eine nach § 213 Abs 4 StPO getroffene, nicht mit Beschwerde anfechtbare Entscheidung,« Gerechnet in `nichtigkeitNach281a` (die Entscheidung nach § 213 Abs 4, dass die Anklageschrift rechtswirksam sei, bewirkt keine Rechtswirksamkeit im Sinne des § 281a: nur die Feststellung nach § 215 Abs 6: Eingabe `feststellungNach215Abs6`).
* **OGH RS0088035** (`ECLI:AT:OGH0002:1993:RS0088035`): »Nichtigkeit (Z 11) nur bei gänzlicher Unterlassung einer Verhältnismäßigkeitsprüfung; andernfalls nur mit Berufung anfechtbare Ermessensentscheidung.« Gerechnet in `z11Nichtigkeit` (nur bei gänzlicher Unterlassung der Verhältnismäßigkeitsprüfung Nichtigkeit; sonst Berufungsgrund).
* **OGH RS0099865** (`ECLI:AT:OGH0002:1994:RS0099865`): »Die Nichtgewährung (teilbedingter) bedingter Strafnachsicht gibt bloß einen Berufungsgrund ab, sofern die Anwendbarkeit des § 43 (beziehungsweise 43a) StGB nicht grundsätzlich verneint wurde.« Gerechnet in `z11Nichtigkeit` (Nichtgewährung bedingter Strafnachsicht ist nur dann Nichtigkeit, wenn die Anwendbarkeit des § 43 StGB grundsätzlich verneint wurde).
* **OGH RS0133791** (`ECLI:AT:OGH0002:2021:RS0133791`): »Bei der Geltendmachung von Verfahrensmängeln zum Nachteil des Angeklagten trifft den Ankläger eine verschärfte (dreifache) Rügeobliegenheit. Demnach hat er sich der Formverletzung bzw dem Vorgang zu widersetzen, eine Entscheidung des Schöffengerichts über seinen auf Einhaltung der (verletzten) Verfahrensvorschrift abzielenden Antrag (Widerspruch) zu begehren und sich sofort nach der negativen Entscheidung darüber die Nichtigkeitsbeschwerde vorzubehalten. Entsprechend der Rügeobliegenheit nach § 281 Abs 1 Z 2 StPO ist hinsichtlich des „Widersetzens“ (Widerspruch) zu verlangen, dass dies unmissverständlich, ausdrücklich und vor der kritischen Formverletzung bzw dem Vorgang erfolgt.« Gerechnet in `z234ZumNachteil` (dreifache Rügeobliegenheit des Anklägers: Widersetzen, Entscheidung begehren, Vorbehalt).
* **OGH RS0133152** (`ECLI:AT:OGH0002:2020:RS0133152`): »Der Oberste Gerichtshof ist bei der Beurteilung potenzieller Auswirkungen einer Formverletzung auf die Entscheidung nicht an die Urteilsgründe gebunden.« Gerechnet in `z234ZumNachteil` und `z234ZumVorteil` (der Oberste Gerichtshof ist bei der Beurteilung des Einflusses nicht an die Urteilsgründe gebunden: die Wertung der Eingabe ist keine Rechtsfrage der Gründe).
* **OGH RS0099629** (`ECLI:AT:OGH0002:1994:RS0099629`): »Die Kritik an dem kritisch - psychologischen Vorgang der Bewertung der Beweiskraft einer Aussage und damit an der Beweiswürdigung der Tatrichter im engeren Sinn ist auch im Rahmen einer Tatsachenrüge unzulässig.« Gerechnet in `z5aTatsachenruege` (Kritik an der Beweiswürdigung im engeren Sinn ist auch mit der Tatsachenrüge unzulässig).
* **OGH RS0121607** (`ECLI:AT:OGH0002:2006:RS0121607`): »Die Summe der einem Angeklagten in der Anklage zur Last gelegten Tathandlungen muss der Summe der im Urteil durch Schuld- (§ 260 Abs 1 Z 2 StPO) oder Freispruch (§ 259 StPO) erledigten entsprechen (WK-StPO § 281 Rz 502).« Gerechnet in `z7Nichterledigung` (die Summe der angeklagten Tathandlungen muss der Summe der durch Schuld- oder Freispruch erledigten entsprechen).
* **OGH RS0099656** (`ECLI:AT:OGH0002:1977:RS0099656`): »Dieser Nichtigkeitsgrund kann nicht vom Angeklagten geltend gemacht werden.« Gerechnet in `z7Legitimation` (der Grund der Z 7 kann nicht vom Angeklagten geltend gemacht werden).
* **OGH RS0113142** (`ECLI:AT:OGH0002:2000:RS0113142`): »Ob das Urteil die Anklage überschreitet, ist an Hand des prozessualen Tatbegriffes zu beurteilen. Meinen Anklage und Urteil denselben Sachverhalt, dieselbe Tat, liegt Anklageüberschreitung nicht vor.« Gerechnet in `z8Anklageueberschreitung` (nach dem prozessualen Tatbegriff keine Überschreitung bei derselben Tat).
* **OGH RS0132243** (`ECLI:AT:OGH0002:2018:RS0132243`): »Verfolgungshindernisse wirken – sofern das Gesetz nichts anderes bestimmt – nur für denjenigen Täter, bei dem sie vorliegen. Jenes des § 133 Abs 5 StPO, für das eine derartige Ausnahme nicht normiert ist, käme daher nur im Fall einer den Täter selbst betreffenden Beeinflussung durch eine Ermittlungsbehörde (zB im Wege einer Vertrauensperson oder eines verdeckten Ermittlers) – allenfalls nach Art einer (Ketten‑)Bestimmung im Sinn des § 12 zweiter Fall StGB – zugute.« Gerechnet in `z9bVerfolgungshindernis` (Verfolgungshindernisse wirken nur für den Täter, bei dem sie vorliegen).
* **OGH RS0125740** (`ECLI:AT:OGH0002:2010:RS0125740`): »Aus dem Verzicht auf einen Schlussvortrag durch den Staatsanwalt kann nicht eo ipso auf einen Rücktritt von der Anklage geschlossen werden. Dazu bedürfte es eines unmissverständlichen Akts, also einer ausdrücklichen oder wenigstens sinngemäßen, aber nach dem Erklärungsinhalt eindeutigen Bekundung. Bloßes Schweigen oder der Verzicht auf ein Plädoyer beinhalten allerdings keine schlüssige Erklärung im Sinn eines Verfolgungsverzichts nach § 259 Z 2 StPO.« Gerechnet in `ruecktrittAusSchlussvortragsverzicht` (aus dem Verzicht auf den Schlussvortrag folgt nicht ohne Weiteres der Rücktritt von der Anklage).
* **OGH RS0116299** (`ECLI:AT:OGH0002:2002:RS0116299`): »Die Möglichkeit einer Diversion hängt unter anderem auch von der Haltung des Beschuldigten ab und setzt Schuldeinsicht, demnach seine Bereitschaft voraus, Verantwortung für das ihm zur Last gelegte Tatgeschehen zu übernehmen.« Gerechnet in `z10aDiversion` (die Möglichkeit der Diversion setzt Schuldeinsicht voraus).

Gelesen und nicht übernommen: RS0120944 (der Verzicht auf die Geltendmachung der Teilnahme eines ausgeschlossenen Richters ist mit Art 6 MRK vereinbar: bestätigt die Sperre der Z 1, ohne neuen Rechenschritt), RS0105624 (EGMR: Verzicht auf ein MRK-Recht muss unmissverständlich sein; allgemein, ohne Bezug auf die Sperre der Z 1), RS0125767 (der Oberste Gerichtshof prüft die tatsächlichen Voraussetzungen der Ausgeschlossenheit in freier Beweiswürdigung: Verfahrensfrage), RS0098279 (zu § 221: der Rechtssatz nennt als einzige nichtigkeitsbedrohte Anordnung den ersten Satz des Abs 1; die Klammerliste der Z 3 nennt heute § 221 Abs 2, der Rechtssatz stammt aus einer früheren Fassung: nicht übernommen, siehe Spannungen), RS0098329 und RS0098365 (Vorbereitungsfrist: Einzelfälle), RS0097367, RS0097381, RS0097556, RS0108365 und RS0130417 (Einzelfälle zu nichtigen Erkundigungen), RS0116259 (Verfahrensmangel statt Verwertungsverbot), RS0118016, RS0118977 und RS0120127 (Prüfungsmaßstab des Obersten Gerichtshofs bei prozessleitenden Verfügungen), RS0124172 und RS0116504 (Ausführung der Rüge), RS0117961 und RS0128874 (Tatsachenrüge: Reichweite der Kritik an der Beweiswürdigung), RS0099419 (die freie Beweiswürdigung ist der Anfechtung nach Z 5 und 5a entzogen: Wertung im Einzelfall), RS0108488 (die Nichtigkeitsgründe prüfen nur die Gesetzmäßigkeit des Verfahrens erster Instanz: Allgemeinsatz), RS0122321 (keine Analogie der Z 4 im Grundrechtsbeschwerdeverfahren), RS0125706 (Verteidigerzwang bei kontradiktorischer Vernehmung: Einzelfall zu RS0129161), und die Rechtssätze zu Z 8 bis 10, Z 10a und Z 11 mit Einzelfallbezug (zum Beispiel RS0113754, RS0097238, RS0094455, RS0116021, RS0119091, RS0090897, RS0091126): sie beschreiben die Anwendung der Gründe auf Sachverhalte, nicht die Bedingungen der Geltendmachung; ihr Gegenstand ist die Subsumtion im Urteil.

## Spannungen

* **§ 221 in der Klammerliste der Z 3 (RS0098279):** Der Rechtssatz sagt, die einzige nichtigkeitsbedrohte Anordnung des § 221 stehe im ersten Satz des Abs 1 (Bestimmung des Tages der Hauptverhandlung). Die geltende Klammerliste der Z 3 nennt § 221 Abs 2, und RS0125453 stützt die Rüge auf die Vorbereitungsfrist des § 221 Abs 2. Das Modell folgt dem Gesetzestext (`p221Abs2`); der Rechtssatz ist einer früheren Fassung zuzuordnen und bleibt ungerechnet.
* **‚Nur wegen eines der folgenden Nichtigkeitsgründe‘ und ‚sofern nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen‘ (Abs 1 Satz 1):** Der Text lässt offen, ob der Vorbehalt der besonderen Vorschriften auch die Beschränkung auf den Nachteil beim Freispruch trägt. Das Modell liest ihn wortnah nur bei der Beschränkung auf den Katalog der Gründe (‚in anderen Fällen‘ nach ‚nur wegen eines der folgenden‘); beim Freispruch zum Vorteil bleibt es bei `ausgeschlossen`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Unzweifelhaft erkennbar‘ (Abs 3 Satz 1), ‚erkennbar‘ (Abs 3 Satz 2):** Der Grad der Erkennbarkeit des Einflusses ist eine Wertung und Eingabe.
* **‚Gleich beim Beginne‘ und ‚sofort‘ (Abs 1 Z 1):** Wertungen; RS0106091 gibt objektive Kriterien für das Bekanntwerden, nicht für die Rechtzeitigkeit.
* **‚Sofort nach der Verweigerung oder Verkündung‘ (Abs 3 Satz 2):** Wertung.

## Befunde

* **Der Freispruch zum Vorteil des Angeklagten (`ergreifbarGegenUrteil`):** Die Nichtigkeitsbeschwerde gegen ein freisprechendes Urteil ist nur zum Nachteil zulässig; zum Vorteil ist sie `ausgeschlossen` (kein Rechtsschutzinteresse zu unterstellen).
* **Die Sperren verbinden sich zum Ausschluss (`geltendmachungMoeglich`):** Eine einzige Sperre (`ausgeschlossen`) genügt, der vorliegende Grund hilft dann nicht; sind alle Sperren frei und liegt der Grund vor, `besteht` die Geltendmachung.
* **Die Klammerliste der Z 3 ist abschließend (`z3Nichtigkeit`):** Nach RS0097908, RS0097980, RS0098061 und RS0098133 stehen Verstöße gegen §§ 153, 241, 245, 247 nicht unter Nichtigkeitssanktion.

**Annahmen:** Ob der Grund selbst vorliegt (Z 1 bis 11), ist die Eingabe `liegtVor` (Ergebnis des Moduls der jeweiligen Verfahrensvorschrift oder Wertung). Die Wertungen (Erkennbarkeit des Einflusses, rechtzeitige Rüge, Verwahrung) und die Tatsachen (Urteilsart, Richtung, Beschwerdeführer) sind Eingaben. Das Modell setzt § 282 voraus (wer die Nichtigkeitsbeschwerde ergreifen kann: Modul `RechtsmittelBerechtigte`).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 98 Mutanten, 76 gültig, 69 getötet, 7 überlebt, 22 ungültig. Alle sieben Überlebenden sind gleichwertig: vier vertauschen nur Operanden von `Wertung.und` (`z1AusnahmeGesperrt`, `z8Anklageueberschreitung`, `z10aDiversion`, `z234ZumNachteil`; kommutativ und assoziativ, auch mit ‚offen‘); drei betreffen Zweige von `z3ProtokollBeschwerde`, die die Brücke `nichtigkeitWegenFehlendemProtokoll` mit einer Bool-Eingabe nie liefert (`ausgeschlossen`, `offen`) oder die Wahl der Vorschrift in `some …`, die `z3Nichtigkeit` nicht unterscheidet. Der Satz `geltendmachung_281_beispiele` bricht keinen Mutanten, weil das Werkzeug für `sperrenVerbinden` und `geltendmachungMoeglich` keinen gültigen Mutanten bildet; von Hand sind alle fünf Zeilen je Funktion durch ein Beispiel belegt. Die Rangzahlen von `Nichtigkeitsgrund.reihenfolge` sind durch den Satz `katalog_281_beispiele` festgelegt. Definitionen ohne gültigen Mutanten: `ergreifbarGegenUrteil`, `z2NichtigerVorerhebungsakt`, `z2Verwahrung`, `z3Nichtigkeit`, `z4AntragBeschwerde`, `z11Nichtigkeit`, `z11Nachsicht`, `z7Nichterledigung`, `abs2Sperre`, `z234ZumVorteil`, `sperrenVerbinden`, `geltendmachungMoeglich`.

## Nicht modelliert

* @nicht-modelliert p281/abs1/z9/lita: Ob die Tat eine zur Zuständigkeit der Gerichte gehörige strafbare Handlung begründet, ist die rechtliche Beurteilung im Einzelfall; der Text nennt weder Zahl noch Frist noch Voraussetzung, die rechenbar wäre; das Ergebnis ist die Eingabe `liegtVor`.
* @nicht-modelliert p281/abs1/z10: Ob die Tat durch unrichtige Gesetzesauslegung einem darauf nicht anzuwendenden Strafgesetz unterzogen wurde, ist die rechtliche Beurteilung im Einzelfall (Subsumtion); das Ergebnis ist die Eingabe `liegtVor`.
* @nicht-modelliert p281/abs1/z11: Die Überschreitung der Strafbefugnis und die offenbar unrichtige Beurteilung maßgebender Strafbemessungstatsachen sind Strafzumessung im Einzelfall; gerechnet sind nur die Grenzen der Geltendmachung (`z11Nichtigkeit`, `z11Nachsicht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 281, 281a StPO, OGH RS0106091, RS0119225, RS0099146, RS0126676, RS0098019, RS0129161, RS0099257, RS0099358, RS0099326, RS0116040, RS0097908, RS0098944, RS0098023, RS0098495, RS0098653, RS0099244, RS0098840, RS0099866, RS0099868, RS0126141, RS0125453, RS0088035, RS0099865, RS0133791, RS0133152, RS0099629, RS0121607, RS0099656, RS0113142, RS0132243, RS0125740, RS0116299 | `richtung_urteil_beispiele`, `katalog_281_beispiele`, `z1_281_beispiele`, `z1a_beispiele`, `z2_z3_beispiele`, `z4_z5_beispiele`, `z6_bis_z11_beispiele`, `abs3_281_beispiele`, `paragraph281a_beispiele`, `geltendmachung_281_beispiele`

namespace AustrianLawLean.StPO.Nichtigkeitsgruende

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 281 Abs 1: Der Katalog der Nichtigkeitsgründe -/

/-- Die Nichtigkeitsgründe des § 281 Abs 1 (Z 9 in drei Fällen: Buchstaben a bis c). -/
inductive Nichtigkeitsgrund where
  /-- Z 1: Schöffengericht nicht gehörig besetzt, nicht alle Richter beigewohnt oder ausgeschlossener Richter beteiligt. -/
  | z1
  /-- Z 1a: Der Angeklagte war trotz zwingender Vorschrift nicht während der ganzen Hauptverhandlung durch einen Verteidiger vertreten. -/
  | z1a
  /-- Z 2: Verlesung eines Protokolls oder amtlichen Schriftstücks über eine nichtige Erkundigung oder Beweisaufnahme trotz Widerspruchs. -/
  | z2
  /-- Z 3: Verletzung einer bei sonstiger Nichtigkeit angeordneten Bestimmung in der Hauptverhandlung. -/
  | z3
  /-- Z 4: Unterlassene Erkenntnis über einen Antrag oder gesetzwidriger Beschluss gegen Antrag oder Widerspruch. -/
  | z4
  /-- Z 5: Undeutlicher, unvollständiger oder widersprüchlicher Ausspruch über entscheidende Tatsachen, fehlende Gründe oder erheblicher Widerspruch zur Aktenlage. -/
  | z5
  /-- Z 5a: Erhebliche Bedenken gegen die Richtigkeit der dem Schuldspruch zugrunde gelegten entscheidenden Tatsachen. -/
  | z5a
  /-- Z 6: Zu Unrecht ausgesprochene Unzuständigkeit (§ 261). -/
  | z6
  /-- Z 7: Das Endurteil erledigt die Anklage nicht. -/
  | z7
  /-- Z 8: Das Endurteil überschreitet die Anklage. -/
  | z8
  /-- Z 9 lit a: Die Tat begründet keine zur Zuständigkeit der Gerichte gehörige strafbare Handlung. -/
  | z9a
  /-- Z 9 lit b: Strafbarkeit aufgehoben oder Verfolgung ausgeschlossen. -/
  | z9b
  /-- Z 9 lit c: Die erforderliche Anklage fehlt. -/
  | z9c
  /-- Z 10: Die Tat wurde durch unrichtige Gesetzesauslegung einem darauf nicht anzuwendenden Strafgesetz unterzogen. -/
  | z10
  /-- Z 10a: Es wäre nach § 199 (Diversion), verweisenden Vorschriften oder § 37 SMG vorzugehen gewesen. -/
  | z10a
  /-- Z 11: Überschreitung der Strafbefugnis oder offenbar unrichtige Beurteilung maßgebender Strafbemessungstatsachen. -/
  | z11
  deriving DecidableEq, Repr

/-- Die Stellung des Grundes in der Aufzählung des Abs 1 (für Bereichsangaben wie „Z 1 bis 5a“; die Buchstaben der Z 9 teilen eine Stelle). -/
def Nichtigkeitsgrund.reihenfolge : Nichtigkeitsgrund → Nat
  | .z1 => 1 | .z1a => 2 | .z2 => 3 | .z3 => 4 | .z4 => 5 | .z5 => 6 | .z5a => 7 | .z6 => 8 | .z7 => 9 | .z8 => 10
  | .z9a | .z9b | .z9c => 11 | .z10 => 12 | .z10a => 13 | .z11 => 14

/-- Der Grund liegt im Bereich von einem bis zu einem anderen Grund der Aufzählung (einschließlich beider Enden). -/
def Nichtigkeitsgrund.imBereich (g von bis : Nichtigkeitsgrund) : Bool :=
  von.reihenfolge ≤ g.reihenfolge && g.reihenfolge ≤ bis.reihenfolge

/-- Die Richtung der Nichtigkeitsbeschwerde. -/
inductive Richtung where
  /-- Zum Vorteil des Angeklagten. -/
  | zumVorteil
  /-- Zum Nachteil des Angeklagten. -/
  | zumNachteil
  deriving DecidableEq, Repr

/-- § 281 Abs 1 Satz 1, erster Teil: Die Nichtigkeitsbeschwerde kann gegen ein freisprechendes Urteil nur zum Nachteil des Angeklagten, gegen ein verurteilendes sowohl zum Vorteil als auch zum Nachteil ergriffen werden. Gegen den Freispruch zum Vorteil ist sie `ausgeschlossen` („nur“: notwendige Bedingung der Richtung); alles andere sagt der Teilsatz nicht (`nichtGeregelt`: die Zulässigkeit hängt von weiteren Voraussetzungen ab, die hier nicht geprüft werden).
    * @key p281/abs1/satz1 -/
def ergreifbarGegenUrteil (u : Urteilsart) (r : Richtung) : Ausgang :=
  match u, r with
  | .freispruch, .zumVorteil => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- § 281 Abs 1 Satz 1, zweiter Teil: Die Nichtigkeitsbeschwerde kann, sofern sie nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen ist, nur wegen eines der Gründe des Katalogs ergriffen werden. Ein Grund außerhalb des Katalogs (`none`) ist ohne besondere Vorschrift `ausgeschlossen`, mit besonderer Vorschrift sagt der Satz nichts (`nichtGeregelt`); ein Grund des Katalogs erfüllt die notwendige Bedingung (`nichtGeregelt`, die Voraussetzungen der Geltendmachung stehen in den folgenden Absätzen).
    * @key p281/abs1/satz1 -/
def grundImKatalog (g : Option Nichtigkeitsgrund) (besondereVorschriftLaesstAndereGruendeZu : Bool) : Ausgang :=
  match g with
  | some _ => .nichtGeregelt
  | none => if besondereVorschriftLaesstAndereGruendeZu then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu Abs 1 Satz 1: Zum Vorteil gegen den Freispruch ist die Beschwerde ausgeschlossen, im Übrigen sagt der Teilsatz nichts; ein Grund außerhalb des Katalogs ist ausgeschlossen, außer eine besondere Vorschrift lässt ihn zu. -/
theorem richtung_urteil_beispiele :
    ergreifbarGegenUrteil .freispruch .zumVorteil = .ausgeschlossen ∧ ergreifbarGegenUrteil .freispruch .zumNachteil = .nichtGeregelt ∧
    ergreifbarGegenUrteil .schuldspruch .zumVorteil = .nichtGeregelt ∧ ergreifbarGegenUrteil .schuldspruch .zumNachteil = .nichtGeregelt ∧
    grundImKatalog none false = .ausgeschlossen ∧ grundImKatalog none true = .nichtGeregelt ∧
    grundImKatalog (some .z4) false = .nichtGeregelt := by
  decide

/-- Beispiele zum Katalog: Die Bereiche der Aufzählung (Z 1 bis 5a, Z 6 bis 7 und so weiter) und die gemeinsame Stelle der drei Fälle der Z 9. -/
theorem katalog_281_beispiele :
    [Nichtigkeitsgrund.z1, .z1a, .z2, .z3, .z4, .z5, .z5a, .z6, .z7, .z8, .z9a, .z9b, .z9c, .z10, .z10a, .z11].map Nichtigkeitsgrund.reihenfolge =
      [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 11, 11, 12, 13, 14] ∧
    Nichtigkeitsgrund.z1.imBereich .z1 .z5a = true ∧ Nichtigkeitsgrund.z5a.imBereich .z1 .z5a = true ∧
    Nichtigkeitsgrund.z6.imBereich .z1 .z5a = false ∧ Nichtigkeitsgrund.z6.imBereich .z6 .z7 = true ∧ Nichtigkeitsgrund.z8.imBereich .z6 .z7 = false ∧
    Nichtigkeitsgrund.z9a.imBereich .z9b .z9c = true ∧ Nichtigkeitsgrund.z10.imBereich .z9a .z9c = false ∧
    Nichtigkeitsgrund.z10a.imBereich .z10a .z10a = true ∧ Nichtigkeitsgrund.z11.imBereich .z1 .z10a = false := by
  decide

/-! ## Z 1: Besetzung, Richter -/

/-- § 281 Abs 1 Z 1, Schlussteil (Ausnahme, RS0106091, RS0119225): Die Nichtigkeit wegen Besetzungsmangels kann nicht geltend gemacht werden, wenn der Tatumstand dem Beschwerdeführer vor oder während der Hauptverhandlung bekannt war und er ihn nicht gleich beim Beginn oder sofort nach Kenntnis geltend gemacht hat (`ausgeschlossen`). Sonst sagt die Ausnahme nichts (`nichtGeregelt`); sind Kenntnis oder Rechtzeitigkeit offen, ist das Ergebnis `offen`. Die Kenntnis richtet sich nach objektiven Kriterien (Zugänglichkeit des Tatsachensubstrats); beides sind Eingaben.
    * @key p281/abs1/z1 -/
def z1AusnahmeGesperrt (bekanntVorOderWaehrendDerHauptverhandlung rechtzeitigGeltendGemacht : Wertung) : Ausgang :=
  vonWertungVerbot (Wertung.und bekanntVorOderWaehrendDerHauptverhandlung (Wertung.nicht rechtzeitigGeltendGemacht))

/-- Rechtsprechung (RS0099146) zu Z 1: Dass die Entscheidung durch ein Gericht höherer Ordnung ergangen ist (zum Beispiel das Schöffengericht statt des Einzelrichters), begründet niemals Nichtigkeit (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 281. -/
def besetzungMangelNichtigkeit (entscheidungDurchGerichtHoehererOrdnung : Bool) : Ausgang :=
  if entscheidungDurchGerichtHoehererOrdnung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu Z 1: Bekannt und nicht rechtzeitig gerügt sperrt; fehlt eine der beiden Bedingungen, sagt die Ausnahme nichts; offene Wertungen bleiben offen; höhere Ordnung begründet keine Nichtigkeit. -/
theorem z1_281_beispiele :
    z1AusnahmeGesperrt .ja .nein = .ausgeschlossen ∧ z1AusnahmeGesperrt .ja .ja = .nichtGeregelt ∧
    z1AusnahmeGesperrt .nein .nein = .nichtGeregelt ∧ z1AusnahmeGesperrt .ja .offen = .offen ∧
    z1AusnahmeGesperrt .offen .nein = .offen ∧ z1AusnahmeGesperrt .nein .offen = .nichtGeregelt ∧
    besetzungMangelNichtigkeit true = .ausgeschlossen ∧ besetzungMangelNichtigkeit false = .nichtGeregelt := by
  decide

/-! ## Z 1a: Verteidiger -/

/-- Ein Abschnitt der Hauptverhandlung, in dem der Verteidiger fehlen kann. -/
inductive Abschnitt where
  /-- Das Beweisverfahren. -/
  | beweisverfahren
  /-- Die Urteilsverkündung. -/
  | urteilsverkuendung
  /-- Die Rechtsmittelbelehrung. -/
  | rechtsmittelbelehrung
  /-- Eine kontradiktorische Vernehmung im Ermittlungsverfahren (§ 165). -/
  | kontradiktorischeVernehmung
  deriving DecidableEq, Repr

/-- § 281 Abs 1 Z 1a mit RS0098019 und RS0129161: Fehlt der Verteidiger bei notwendiger Verteidigung auch nur bei der Urteilsverkündung oder der Rechtsmittelbelehrung oder im Beweisverfahren, ist die Voraussetzung der „ganzen Hauptverhandlung“ verletzt (`besteht`); die kontradiktorische Vernehmung ist nicht Teil der ganzen Hauptverhandlung (`ausgeschlossen`). Ohne notwendige Verteidigung sagt die Z nichts (`nichtGeregelt`).
    * @key p281/abs1/z1a -/
def verteidigerFehltInAbschnitt (verteidigungNotwendig : Bool) (a : Abschnitt) : Ausgang :=
  if !verteidigungNotwendig then .nichtGeregelt
  else match a with
    | .beweisverfahren | .urteilsverkuendung | .rechtsmittelbelehrung => .besteht
    | .kontradiktorischeVernehmung => .ausgeschlossen

/-- Rechtsprechung (RS0099257): Ein Angeklagter ist nicht legitimiert, den Beschwerdegrund der mangelnden Vertretung eines Mitangeklagten geltend zu machen (`ausgeschlossen`); er ist es, wenn seine eigene Vertretung fehlte (`nichtGeregelt`: die Legitimation allein begründet den Grund nicht).
    * Rechtsprechung zu § 281. -/
def z1aLegitimiert (eigeneVertretungFehlte : Bool) : Ausgang :=
  if eigeneVertretungFehlte then .nichtGeregelt else .ausgeschlossen

/-- Brücke Z 1a (Ergebnis des Moduls `Verteidiger`): Die Nichtigkeit nach Z 1a, wenn die Verteidigung notwendig war und der Verteidiger nicht während der ganzen Hauptverhandlung vertreten hat (`Verteidiger.nichtigkeitOhneVerteidiger`); die Eingabe ist, ob der Verteidiger während der ganzen Hauptverhandlung anwesend war. Das Ergebnis nimmt die Sperre der Legitimation (RS0099257) auf.
    * @key p281/abs1/z1a -/
def nichtigkeitOhneVerteidigerBeschwerde (verteidigungNotwendig verteidigerWaehrendGanzerHauptverhandlung eigeneVertretungFehlte : Bool) : Ausgang :=
  match AustrianLawLean.StPO.Verteidiger.nichtigkeitOhneVerteidiger verteidigungNotwendig verteidigerWaehrendGanzerHauptverhandlung, z1aLegitimiert eigeneVertretungFehlte with
  | _, .ausgeschlossen => .ausgeschlossen
  | r, _ => r

/-- Beispiele zu Z 1a: Fehlen bei Urteilsverkündung oder Rechtsmittelbelehrung genügt, die kontradiktorische Vernehmung zählt nicht, ohne notwendige Verteidigung ist nichts geregelt; ein Mitangeklagter ist nicht legitimiert; die Brücke liefert `besteht` nur bei notwendiger Verteidigung ohne durchgehenden Verteidiger und eigener Vertretung. -/
theorem z1a_beispiele :
    verteidigerFehltInAbschnitt true .urteilsverkuendung = .besteht ∧ verteidigerFehltInAbschnitt true .rechtsmittelbelehrung = .besteht ∧
    verteidigerFehltInAbschnitt true .beweisverfahren = .besteht ∧ verteidigerFehltInAbschnitt true .kontradiktorischeVernehmung = .ausgeschlossen ∧
    verteidigerFehltInAbschnitt false .urteilsverkuendung = .nichtGeregelt ∧
    z1aLegitimiert true = .nichtGeregelt ∧ z1aLegitimiert false = .ausgeschlossen ∧
    nichtigkeitOhneVerteidigerBeschwerde true false true = .besteht ∧ nichtigkeitOhneVerteidigerBeschwerde true false false = .ausgeschlossen ∧
    nichtigkeitOhneVerteidigerBeschwerde true true true = .nichtGeregelt ∧ nichtigkeitOhneVerteidigerBeschwerde false false true = .nichtGeregelt := by
  decide

/-! ## Z 2 und Z 3 -/

/-- § 281 Abs 1 Z 2 mit RS0099358: Nichtig im Sinn der Z 2 ist nur eine Erkundigung oder Beweisaufnahme, deren Nichtigkeit die StPO selbst anordnet. Die Eingabe sagt, ob die StPO die Nichtigkeit dieses Aktes anordnet: `nein` heißt `ausgeschlossen`, `ja` erfüllt die notwendige Bedingung (`nichtGeregelt`), `offen` bleibt `offen`.
    * @key p281/abs1/z2 -/
def z2NichtigerVorerhebungsakt (stpoOrdnetNichtigkeitAn : Wertung) : Ausgang :=
  vonWertungNotwendig stpoOrdnetNichtigkeitAn

/-- § 281 Abs 1 Z 2 mit RS0099326 und RS0116040: Voraussetzung ist die Verlesung trotz Widerspruchs des Beschwerdeführers (ausdrücklich und unmissverständlich); wer der Verlesung sämtlicher Schriftstücke uneingeschränkt zugestimmt hat, ist nicht legitimiert. Fehlt der Widerspruch (`nein`), ist die Geltendmachung `ausgeschlossen`; ist er erfolgt (`ja`), erfüllt das nur eine notwendige Bedingung (`nichtGeregelt`).
    * @key p281/abs1/z2 -/
def z2Verwahrung (widerspruchInDerHauptverhandlung : Wertung) : Ausgang :=
  vonWertungNotwendig widerspruchInDerHauptverhandlung

/-- Eine Bestimmung der Klammerliste der Z 3 (§ 281 Abs 1 Z 3): die Vorschriften, deren Einhaltung das Gesetz bei sonstiger Nichtigkeit anordnet. -/
inductive Z3Vorschrift where
  | p115jAbs1
  | p126Abs4
  | p140Abs1
  | p144Abs1
  | p155Abs1
  | p157Abs2
  | p159Abs3
  | p221Abs2
  | p228
  | p240a
  | p250
  | p252
  | p260
  | p271
  | p427
  | p434dAbs1
  | p434dAbs2
  | p439Abs1
  | p439Abs2
  deriving DecidableEq, Repr

/-- § 281 Abs 1 Z 3 mit RS0097908, RS0097980, RS0098061, RS0098133 und RS0098944: Die Klammerliste ist abschließend; ein Verstoß gegen eine nicht genannte Vorschrift (`none`: zum Beispiel §§ 153, 241, 245, 247, die Entfernung nach § 234) ist `ausgeschlossen`. Bei einer genannten Vorschrift entscheidet die Verletzung: verletzt (`ja`) ist `besteht`, nicht verletzt `nichtGeregelt`, offen bleibt `offen`.
    * @key p281/abs1/z3 -/
def z3Nichtigkeit (v : Option Z3Vorschrift) (verletzt : Wertung) : Ausgang :=
  match v with
  | none => .ausgeschlossen
  | some _ => vonWertungHinreichend verletzt

/-- Brücke Z 3 (Ergebnis des Moduls `ProtokollHauptverhandlungUrteil`): Fehlt das Protokoll (§ 271), liefert `nichtigkeitWegenFehlendemProtokoll` den Grund `besteht`; das Ergebnis gilt als Verletzung der genannten Vorschrift § 271.
    * @key p281/abs1/z3 -/
def z3ProtokollBeschwerde (protokollAufgenommen : Bool) : Ausgang :=
  z3Nichtigkeit (some .p271) (match AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil.nichtigkeitWegenFehlendemProtokoll protokollAufgenommen with
    | .besteht => .ja
    | .ausgeschlossen => .nein
    | .nichtGeregelt => .nein
    | .offen => .offen)

/-- Beispiele zu Z 2 und Z 3: Nichtig ist nur, was die StPO anordnet; ohne Widerspruch ist Z 2 ausgeschlossen; die Klammerliste ist abschließend; die Brücke zum Protokoll liefert `besteht` ohne Protokoll. -/
theorem z2_z3_beispiele :
    z2NichtigerVorerhebungsakt .nein = .ausgeschlossen ∧ z2NichtigerVorerhebungsakt .ja = .nichtGeregelt ∧ z2NichtigerVorerhebungsakt .offen = .offen ∧
    z2Verwahrung .nein = .ausgeschlossen ∧ z2Verwahrung .ja = .nichtGeregelt ∧ z2Verwahrung .offen = .offen ∧
    z3Nichtigkeit none .ja = .ausgeschlossen ∧ z3Nichtigkeit (some .p228) .ja = .besteht ∧ z3Nichtigkeit (some .p228) .nein = .nichtGeregelt ∧
    z3Nichtigkeit (some .p221Abs2) .offen = .offen ∧
    z3ProtokollBeschwerde false = .besteht ∧ z3ProtokollBeschwerde true = .nichtGeregelt := by
  decide

/-! ## Z 4 und Z 5 -/

/-- Brücke Z 4 (Ergebnis des Moduls `VorbereitungHauptverhandlung`): Der Nichtigkeitsgrund der Z 4 setzt einen in der Hauptverhandlung gestellten Antrag voraus (RS0098653, RS0099244: auch durch Wiederholung oder Anschluss; bloße Verlesung genügt nicht) und liefert über `nichtigkeitsgrundZ4Moeglich` `ausgeschlossen` oder `nichtGeregelt`.
    * @key p281/abs1/z4 -/
def z4AntragBeschwerde (w : AustrianLawLean.StPO.VorbereitungHauptverhandlung.Antragsweg) (nachProtokollGestellt : Wertung) : Ausgang :=
  AustrianLawLean.StPO.VorbereitungHauptverhandlung.nichtigkeitsgrundZ4Moeglich w nachProtokollGestellt

/-- Brücke Z 5 (Ergebnis des Moduls `BeweiswuerdigungFreispruch`): Die Nichtigkeit wegen Unvollständigkeit (entscheidende Tatsache, Übergehen erörterter Tatsachen oder Beweise) und wegen eines nicht vorgekommenen Beweismittels (RS0098495) verbinden sich: ist eine von beiden `besteht`, liegt der Grund der Z 5 vor; sonst gilt das Ergebnis der Unvollständigkeit. Die Eingaben sind die der beiden Funktionen.
    * @key p281/abs1/z5 -/
def z5BeweismittelBeschwerde (a : AustrianLawLean.StPO.VerlesungProtokolle.Vorbringensart) (vortragZulaessig : Ausgang) (ueberzeugungStuetztSichAuchDarauf : Wertung)
    (entscheidendeTatsache : Bool) (erOerterteTatsachenOderBeweiseUebergangen : Wertung) : Ausgang :=
  match AustrianLawLean.StPO.BeweiswuerdigungFreispruch.nichtigkeitWegenNichtVorgekommenemBeweismittel a vortragZulaessig ueberzeugungStuetztSichAuchDarauf,
        AustrianLawLean.StPO.BeweiswuerdigungFreispruch.nichtigkeitWegenUnvollstaendigkeit entscheidendeTatsache erOerterteTatsachenOderBeweiseUebergangen with
  | .besteht, _ => .besteht
  | _, .besteht => .besteht
  | .offen, _ => .offen
  | _, .offen => .offen
  | _, r => r

/-- Beispiele zu Z 4 und Z 5: Ohne Wiederholung in der Hauptverhandlung ist ein Schriftsatzantrag ausgeschlossen; Anträge in der Hauptverhandlung sind eine notwendige Bedingung; bei Z 5 genügt eine der beiden Nichtigkeiten, sonst entscheidet die Unvollständigkeit. -/
theorem z4_z5_beispiele :
    z4AntragBeschwerde .schriftsatzOhneWiederholung .ja = .ausgeschlossen ∧ z4AntragBeschwerde .inDerHauptverhandlungGestellt .ja = .nichtGeregelt ∧
    z4AntragBeschwerde .anschlussAnAntragEinesAnderen .nein = .ausgeschlossen ∧ z4AntragBeschwerde .inDerHauptverhandlungGestellt .offen = .offen ∧
    z5BeweismittelBeschwerde .nichtsDergleichen .nichtGeregelt .ja true .nein = .besteht ∧
    z5BeweismittelBeschwerde .nichtsDergleichen .nichtGeregelt .nein true .ja = .besteht ∧
    z5BeweismittelBeschwerde .nichtsDergleichen .nichtGeregelt .nein true .nein = .nichtGeregelt ∧
    z5BeweismittelBeschwerde .verlesungOderVorfuehrung .nichtGeregelt .ja false .ja = .nichtGeregelt ∧
    z5BeweismittelBeschwerde .nichtsDergleichen .nichtGeregelt .offen true .nein = .offen ∧
    z5BeweismittelBeschwerde .verlesungOderVorfuehrung .nichtGeregelt .ja true .offen = .offen := by
  decide

/-! ## Z 6 bis Z 11 -/

/-- § 281 Abs 1 Z 6 mit RS0098840: Z 6 erfasst nur das Unzuständigkeitsurteil nach § 261; ein wegen sonstiger sachlicher Unzuständigkeit gefälltes Urteil kann damit nicht bekämpft werden (`ausgeschlossen`). Stützt es sich auf § 261, ist die Voraussetzung erfüllt (`nichtGeregelt`: ob die Unzuständigkeit zu Unrecht ausgesprochen wurde, ist die Wertung des Falles).
    * @key p281/abs1/z6 -/
def z6Unzustaendigkeitsurteil (aufParagraph261Gestuetzt : Bool) : Ausgang :=
  if aufParagraph261Gestuetzt then .nichtGeregelt else .ausgeschlossen

/-- § 281 Abs 1 Z 11, erster Fall, mit RS0088035: Nichtigkeit nur bei gänzlicher Unterlassung der Verhältnismäßigkeitsprüfung; andernfalls ist die Entscheidung eine nur mit Berufung anfechtbare Ermessensentscheidung (`ausgeschlossen`). Fehlte die Prüfung gänzlich, wird die Nichtigkeit nicht ausgeschlossen (`nichtGeregelt`), offen bleibt `offen`.
    * @key p281/abs1/z11 -/
def z11Nichtigkeit (verhaeltnismaessigkeitspruefungGaenzlichUnterlassen : Wertung) : Ausgang :=
  vonWertungNotwendig verhaeltnismaessigkeitspruefungGaenzlichUnterlassen

/-- § 281 Abs 1 Z 11 mit RS0099865: Die Nichtgewährung bedingter oder teilbedingter Strafnachsicht gibt nur einen Berufungsgrund (`ausgeschlossen`), sofern die Anwendbarkeit des § 43 StGB nicht grundsätzlich verneint wurde; dann (`ja`) sagt der Rechtssatz nichts (`nichtGeregelt`), offen bleibt `offen`.
    * @key p281/abs1/z11 -/
def z11Nachsicht (anwendbarkeitGrundsaetzlichVerneint : Wertung) : Ausgang :=
  vonWertungNotwendig anwendbarkeitGrundsaetzlichVerneint

/-- § 281 Abs 1 Z 5a mit RS0099629: Aus den Akten ergebende erhebliche Bedenken gegen die Richtigkeit der entscheidenden Tatsachen (hinreichende Bedingung: `ja` ist `besteht`, `nein` sagt nichts, `offen` bleibt `offen`); die Kritik an dem kritisch-psychologischen Vorgang der Beweiswürdigung im engeren Sinn ist auch im Rahmen der Tatsachenrüge unzulässig (`ausgeschlossen`).
    * @key p281/abs1/z5a -/
def z5aTatsachenruege (erheblicheBedenkenAusDenAkten : Wertung) (kritikAnDerBeweiswuerdigungImEngerenSinn : Bool) : Ausgang :=
  if kritikAnDerBeweiswuerdigungImEngerenSinn then .ausgeschlossen else vonWertungHinreichend erheblicheBedenkenAusDenAkten

/-- § 281 Abs 1 Z 7 mit RS0121607: Das Endurteil erledigt die Anklage nicht, wenn die angeklagten Tathandlungen nicht alle durch Schuld- oder Freispruch erledigt sind (hinreichende Bedingung: Nichterledigung ist `besteht`, vollständige Erledigung sagt nichts, `offen` bleibt `offen`).
    * @key p281/abs1/z7 -/
def z7Nichterledigung (alleAngeklagtenTatenErledigt : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht alleAngeklagtenTatenErledigt)

/-- Rechtsprechung (RS0099656) zu Z 7: Dieser Nichtigkeitsgrund kann nicht vom Angeklagten geltend gemacht werden (`ausgeschlossen`); für andere Beschwerdeführer sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 281. -/
def z7Legitimation (beschwerdefuehrerIstAngeklagter : Bool) : Ausgang :=
  if beschwerdefuehrerIstAngeklagter then .ausgeschlossen else .nichtGeregelt

/-- § 281 Abs 1 Z 8 mit RS0113142: Das Urteil überschreitet die Anklage, wenn es nicht dieselbe Tat im Sinn des prozessualen Tatbegriffs betrifft und die Abweichung auch nicht nach den Vorschriften der §§ 262, 263, 267 und 434b Abs 3 zulässig war (hinreichende Bedingung). Meinen Anklage und Urteil dieselbe Tat, liegt Anklageüberschreitung nicht vor (`ausgeschlossen`); sind die Tat und die Zulässigkeit nicht entschieden, bleibt es `offen`.
    * @key p281/abs1/z8 -/
def z8Anklageueberschreitung (selbeTat abweichungNachDenVorschriftenZulaessig : Wertung) : Ausgang :=
  match selbeTat with
  | .ja => .ausgeschlossen
  | _ => vonWertungHinreichend (Wertung.und (Wertung.nicht selbeTat) (Wertung.nicht abweichungNachDenVorschriftenZulaessig))

/-- § 281 Abs 1 Z 9 lit b mit RS0132243: Verfolgungshindernisse wirken, sofern das Gesetz nichts anderes bestimmt, nur für den Täter, bei dem sie vorliegen. Liegt das Hindernis beim Beschwerdeführer nicht vor und gibt es keine gesetzliche Ausnahme für andere Täter, ist die Geltendmachung `ausgeschlossen`; liegt es vor, ist die notwendige Bedingung erfüllt (`nichtGeregelt`), `offen` bleibt `offen`; bei gesetzlicher Ausnahme sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p281/abs1/z9/satz1, p281/abs1/z9/litb, p281/abs1/z9/s1 -/
def z9bVerfolgungshindernis (gesetzlicheAusnahmeFuerAndereTaeter : Bool) (hindernisLiegtBeimBeschwerdefuehrerVor : Wertung) : Ausgang :=
  if gesetzlicheAusnahmeFuerAndereTaeter then .nichtGeregelt else vonWertungNotwendig hindernisLiegtBeimBeschwerdefuehrerVor

/-- § 281 Abs 1 Z 9 lit c mit RS0125740: Aus dem Verzicht auf einen Schlussvortrag durch den Staatsanwalt kann nicht ohne Weiteres auf einen Rücktritt von der Anklage geschlossen werden; dazu bedarf es eines unmissverständlichen Akts. Ein ausdrücklicher Akt ist der Rücktritt (`besteht`); nur der Verzicht auf den Schlussvortrag ohne ausdrücklichen Akt ist es nicht (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Das Ergebnis ist die Eingabe für das Fehlen der Anklage.
    * @key p281/abs1/z9/litc -/
def ruecktrittAusSchlussvortragsverzicht (ausdruecklicherAktDerStaatsanwaltschaft verzichtAufSchlussvortrag : Bool) : Ausgang :=
  if ausdruecklicherAktDerStaatsanwaltschaft then .besteht
  else if verzichtAufSchlussvortrag then .ausgeschlossen
  else .nichtGeregelt

/-- § 281 Abs 1 Z 10a mit RS0116299: Das Vorgehen nach § 199 (Diversion) setzt die Zulässigkeit nach § 198 (Eingabe, zum Beispiel das Ergebnis von `Diversion.zulaessig`) und die Schuldeinsicht des Angeklagten (Bereitschaft zur Verantwortungsübernahme) voraus. Fehlt eines von beiden, ist die Rüge `ausgeschlossen`; sind beide erfüllt und wäre nach Wertung vorzugehen gewesen, `besteht` sie; wäre es nicht der Fall, sagt die Z nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p281/abs1/z10a -/
def z10aDiversion (diversionZulaessig : Bool) (schuldeinsicht vorzugehenGewesen : Wertung) : Ausgang :=
  if !diversionZulaessig then .ausgeschlossen
  else match schuldeinsicht with
    | .nein => .ausgeschlossen
    | _ => vonWertungHinreichend (Wertung.und schuldeinsicht vorzugehenGewesen)

/-- Beispiele zu Z 6 bis Z 11: Ein anderes Unzuständigkeitsurteil ist nicht mit Z 6 bekämpfbar; bei Z 11 genügt nur die gänzlich unterlassene Prüfung; die Nachsicht ist nur bei grundsätzlicher Verneinung Nichtigkeit. -/
theorem z6_bis_z11_beispiele :
    z6Unzustaendigkeitsurteil false = .ausgeschlossen ∧ z6Unzustaendigkeitsurteil true = .nichtGeregelt ∧
    z11Nichtigkeit .nein = .ausgeschlossen ∧ z11Nichtigkeit .ja = .nichtGeregelt ∧ z11Nichtigkeit .offen = .offen ∧
    z11Nachsicht .nein = .ausgeschlossen ∧ z11Nachsicht .ja = .nichtGeregelt ∧ z11Nachsicht .offen = .offen ∧
    z5aTatsachenruege .ja false = .besteht ∧ z5aTatsachenruege .ja true = .ausgeschlossen ∧ z5aTatsachenruege .nein false = .nichtGeregelt ∧
    z5aTatsachenruege .offen false = .offen ∧
    z7Nichterledigung .nein = .besteht ∧ z7Nichterledigung .ja = .nichtGeregelt ∧ z7Nichterledigung .offen = .offen ∧
    z7Legitimation true = .ausgeschlossen ∧ z7Legitimation false = .nichtGeregelt ∧
    z8Anklageueberschreitung .ja .nein = .ausgeschlossen ∧ z8Anklageueberschreitung .nein .nein = .besteht ∧
    z8Anklageueberschreitung .nein .ja = .nichtGeregelt ∧ z8Anklageueberschreitung .nein .offen = .offen ∧
    z8Anklageueberschreitung .offen .nein = .offen ∧
    z9bVerfolgungshindernis false .nein = .ausgeschlossen ∧ z9bVerfolgungshindernis false .ja = .nichtGeregelt ∧
    z9bVerfolgungshindernis true .nein = .nichtGeregelt ∧ z9bVerfolgungshindernis false .offen = .offen ∧
    ruecktrittAusSchlussvortragsverzicht true false = .besteht ∧ ruecktrittAusSchlussvortragsverzicht false true = .ausgeschlossen ∧
    ruecktrittAusSchlussvortragsverzicht false false = .nichtGeregelt ∧
    z10aDiversion false .ja .ja = .ausgeschlossen ∧ z10aDiversion true .nein .ja = .ausgeschlossen ∧ z10aDiversion true .ja .ja = .besteht ∧
    z10aDiversion true .ja .nein = .nichtGeregelt ∧ z10aDiversion true .offen .ja = .offen := by
  decide

/-! ## Abs 2 und Abs 3: Richtung und Voraussetzungen -/

/-- § 281 Abs 2: Die in Abs 1 Z 1a und 5a erwähnten Nichtigkeitsgründe können zum Nachteil des Angeklagten nicht geltend gemacht werden (`ausgeschlossen`); zum Vorteil und bei anderen Gründen sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p281/abs2 -/
def abs2Sperre (g : Nichtigkeitsgrund) (r : Richtung) : Ausgang :=
  match g, r with
  | .z1a, .zumNachteil | .z5a, .zumNachteil => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- § 281 Abs 3 Satz 1 (mit RS0133152): Die Gründe der Z 2, 3 und 4 können zum Vorteil des Angeklagten nicht geltend gemacht werden, wenn unzweifelhaft erkennbar ist, dass die Formverletzung auf die Entscheidung keinen dem Angeklagten nachteiligen Einfluss üben konnte (hinreichende Bedingung des Verbots): `ja` ist `ausgeschlossen`, `nein` sagt nichts (`nichtGeregelt`), `offen` bleibt `offen`. Andere Gründe und die Richtung zum Nachteil sind nicht betroffen (`nichtGeregelt`).
    * @key p281/abs3/satz1 -/
def z234ZumVorteil (g : Nichtigkeitsgrund) (r : Richtung) (unzweifelhaftKeinNachteiligerEinfluss : Wertung) : Ausgang :=
  match g, r with
  | .z2, .zumVorteil | .z3, .zumVorteil | .z4, .zumVorteil => vonWertungVerbot unzweifelhaftKeinNachteiligerEinfluss
  | _, _ => .nichtGeregelt

/-- § 281 Abs 3 Satz 2 (mit RS0133791 und RS0133152): Zum Nachteil des Angeklagten können die Gründe der Z 2, 3 und 4 „nur“ geltend gemacht werden, wenn erkennbar ist, dass die Formverletzung einen die Anklage beeinträchtigenden Einfluss zu üben vermochte, und wenn außerdem der Ankläger sich ihr widersetzt, die Entscheidung des Schöffengerichts begehrt und sich sofort die Nichtigkeitsbeschwerde vorbehalten hat. Das sind vier notwendige Bedingungen (Wertungen): eine verneinte macht die Geltendmachung `ausgeschlossen`, alle bejaht erfüllt die Bedingung nur (`nichtGeregelt`), sonst bleibt es `offen`. Ausgenommen ist der in § 282 Abs 2 geregelte Fall des Privatbeteiligten (`fallDes282Abs2`: Abs 3 Satz 2 sagt dann nichts, `nichtGeregelt`).
    * @key p281/abs3/satz2 -/
def z234ZumNachteil (g : Nichtigkeitsgrund) (r : Richtung) (fallDes282Abs2 : Bool)
    (einflussErkennbar widersetzt entscheidungBegehrt vorbehaltSofort : Wertung) : Ausgang :=
  match g, r with
  | .z2, .zumNachteil | .z3, .zumNachteil | .z4, .zumNachteil =>
    if fallDes282Abs2 then .nichtGeregelt
    else vonWertungNotwendig (Wertung.und (Wertung.und einflussErkennbar widersetzt) (Wertung.und entscheidungBegehrt vorbehaltSofort))
  | _, _ => .nichtGeregelt

/-- Beispiele zu Abs 2 und Abs 3: Z 1a und Z 5a nie zum Nachteil; Z 2 bis 4 zum Vorteil nicht bei unzweifelhaft fehlendem Einfluss; zum Nachteil nur bei allen vier Bedingungen (eine fehlende sperrt, offene bleiben offen), der Fall des Privatbeteiligten ist ausgenommen. -/
theorem abs3_281_beispiele :
    abs2Sperre .z1a .zumNachteil = .ausgeschlossen ∧ abs2Sperre .z5a .zumNachteil = .ausgeschlossen ∧
    abs2Sperre .z1a .zumVorteil = .nichtGeregelt ∧ abs2Sperre .z4 .zumNachteil = .nichtGeregelt ∧
    z234ZumVorteil .z4 .zumVorteil .ja = .ausgeschlossen ∧ z234ZumVorteil .z2 .zumVorteil .nein = .nichtGeregelt ∧
    z234ZumVorteil .z3 .zumVorteil .offen = .offen ∧ z234ZumVorteil .z5 .zumVorteil .ja = .nichtGeregelt ∧
    z234ZumVorteil .z4 .zumNachteil .ja = .nichtGeregelt ∧
    z234ZumNachteil .z4 .zumNachteil false .ja .ja .ja .ja = .nichtGeregelt ∧
    z234ZumNachteil .z4 .zumNachteil false .ja .nein .ja .ja = .ausgeschlossen ∧
    z234ZumNachteil .z4 .zumNachteil false .ja .ja .nein .ja = .ausgeschlossen ∧
    z234ZumNachteil .z4 .zumNachteil false .ja .ja .ja .nein = .ausgeschlossen ∧
    z234ZumNachteil .z3 .zumNachteil false .ja .ja .ja .offen = .offen ∧
    z234ZumNachteil .z2 .zumNachteil false .nein .ja .ja .ja = .ausgeschlossen ∧
    z234ZumNachteil .z4 .zumNachteil true .nein .nein .nein .nein = .nichtGeregelt ∧
    z234ZumNachteil .z4 .zumVorteil false .nein .nein .nein .nein = .nichtGeregelt ∧
    z234ZumNachteil .z5 .zumNachteil false .nein .nein .nein .nein = .nichtGeregelt := by
  decide

/-! ## § 281a: Unzuständiges Oberlandesgericht -/

/-- § 281a mit RS0099866, RS0099868, RS0126141 und RS0125453: Der Umstand, dass ein unzuständiges Oberlandesgericht die Rechtswirksamkeit der Anklageschrift festgestellt hat (§ 215), kann mit der Nichtigkeitsbeschwerde geltend gemacht werden (`besteht`), wenn das Oberlandesgericht (nach seinen Verdachtsannahmen) örtlich unzuständig war und die Feststellung nach § 215 Abs 6 getroffen wurde. Ohne Einspruch gegen die Anklageschrift kann der Grund nicht verwirklicht sein (`ausgeschlossen`); fehlt eine der übrigen Voraussetzungen, sagt § 281a nichts (`nichtGeregelt`).
    * @key p281a/t1 -/
def nichtigkeitNach281a (einspruchErhoben ortUnzustaendig feststellungNach215Abs6 : Bool) : Ausgang :=
  if !einspruchErhoben then .ausgeschlossen
  else if ortUnzustaendig && feststellungNach215Abs6 then .besteht
  else .nichtGeregelt

/-- Beispiele zu § 281a: Ohne Einspruch ausgeschlossen; mit Einspruch, örtlicher Unzuständigkeit und Feststellung nach § 215 Abs 6 besteht der Grund; fehlt eines von beiden, ist nichts geregelt. -/
theorem paragraph281a_beispiele :
    nichtigkeitNach281a false true true = .ausgeschlossen ∧ nichtigkeitNach281a true true true = .besteht ∧
    nichtigkeitNach281a true false true = .nichtGeregelt ∧ nichtigkeitNach281a true true false = .nichtGeregelt := by
  decide

/-! ## Die Verbindung: Geltendmachung -/

/-- Zwei Sperren verbinden: Eine `ausgeschlossen` genügt; sonst bleibt `offen`, wenn eine offen ist; sonst keine Sperre (`nichtGeregelt`). -/
def sperrenVerbinden : Ausgang → Ausgang → Ausgang
  | .ausgeschlossen, _ => .ausgeschlossen
  | _, .ausgeschlossen => .ausgeschlossen
  | .offen, _ => .offen
  | _, .offen => .offen
  | _, _ => .nichtGeregelt

/-- Die Geltendmachung eines Nichtigkeitsgrundes: Ist eine Sperre (`sperre`, verbunden mit `sperrenVerbinden` aus den Funktionen dieses Moduls) `ausgeschlossen` oder liegt der Grund selbst nicht vor (`ausgeschlossen`), ist die Geltendmachung `ausgeschlossen`; ist eines von beiden `offen`, ist sie `offen`; liegt der Grund vor (`besteht`) und ist keine Sperre erfüllt, `besteht` sie; sonst sagt das Gesetz nichts (`nichtGeregelt`).
    * @key p281/abs1/satz1 -/
def geltendmachungMoeglich (sperre grundLiegtVor : Ausgang) : Ausgang :=
  match sperre, grundLiegtVor with
  | .ausgeschlossen, _ => .ausgeschlossen
  | _, .ausgeschlossen => .ausgeschlossen
  | .offen, _ => .offen
  | _, .offen => .offen
  | _, .besteht => .besteht
  | _, .nichtGeregelt => .nichtGeregelt

/-- Beispiele zur Verbindung: Eine Sperre schlägt den vorliegenden Grund; offene Sperre oder offener Grund bleiben offen; ohne Sperre trägt der vorliegende Grund; Beispielrechnung: ein Freispruch zum Vorteil sperrt auch den vorliegenden Grund der Z 4. -/
theorem geltendmachung_281_beispiele :
    sperrenVerbinden .ausgeschlossen .nichtGeregelt = .ausgeschlossen ∧ sperrenVerbinden .nichtGeregelt .ausgeschlossen = .ausgeschlossen ∧
    sperrenVerbinden .offen .nichtGeregelt = .offen ∧ sperrenVerbinden .nichtGeregelt .offen = .offen ∧
    sperrenVerbinden .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧ sperrenVerbinden .offen .ausgeschlossen = .ausgeschlossen ∧
    geltendmachungMoeglich .ausgeschlossen .besteht = .ausgeschlossen ∧ geltendmachungMoeglich .nichtGeregelt .ausgeschlossen = .ausgeschlossen ∧
    geltendmachungMoeglich .offen .besteht = .offen ∧ geltendmachungMoeglich .nichtGeregelt .offen = .offen ∧
    geltendmachungMoeglich .nichtGeregelt .besteht = .besteht ∧ geltendmachungMoeglich .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧
    geltendmachungMoeglich (sperrenVerbinden (ergreifbarGegenUrteil .freispruch .zumVorteil) (abs2Sperre .z4 .zumVorteil))
      (z4AntragBeschwerde .inDerHauptverhandlungGestellt .ja) = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.Nichtigkeitsgruende
