import AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung
import AustrianLawLean.StPO.Uebersetzungshilfe
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Protokollierung

/-!
# Vernehmung des Beschuldigten und Beweisverbot (§§ 164, 166 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 164 (`NOR40261195`), § 166 (`NOR40092939`).

Das Modul rechnet, **wie der Beschuldigte zu vernehmen ist, worüber er zu informieren ist, wann der Verteidiger beizuziehen oder davon abzusehen ist, wie die Frist von 24 Stunden für die Begründung läuft und welche Mittel und Fragen unzulässig sind** (§ 164), sowie **wann Aussagen zum Nachteil des Beschuldigten nicht als Beweis verwendet werden dürfen und nichtig sind** (§ 166). Die kontradiktorische Vernehmung (§ 165) steht in `StPO.KontradiktorischeVernehmung`. Es bindet sich an `StPO.Rechte` (§ 59), `StPO.Uebersetzungshilfe` (§ 56), `StPO.Protokollierung` (§ 97), `StPO.Fristberechnung84` (§ 84 Abs 1 Z 4 und 5) und `StPO.ZeugenvernehmungDurchfuehrung` (§ 161 Abs 3 Satz 1).

Zitate:
* **§ 164 StPO:**
  * § 164 Abs 1 Satz 1: „Vor Beginn der Vernehmung ist zu prüfen, ob Übersetzungshilfe gemäß § 56 erforderlich ist.“
  * § 164 Abs 1 Satz 2: „Anschließend ist dem Beschuldigten mitzuteilen, welcher Tat er verdächtig ist.“
  * § 164 Abs 1 Satz 3: „Sodann ist er im Sinn des Abs. 2 und darüber zu informieren, dass er berechtigt sei, sich zur Sache zu äußern oder nicht auszusagen und sich zuvor mit einem Verteidiger zu beraten, soweit dieser Kontakt nicht gemäß § 59 Abs. 2 beschränkt werden kann.“
  * § 164 Abs 1 Satz 4: „Der Beschuldigte ist auch darauf aufmerksam zu machen, dass seine Aussage seiner Verteidigung dienen, aber auch als Beweis gegen ihn Verwendung finden könne.“
  * § 164 Abs 2 Satz 1: „Der Beschuldigte hat das Recht, seiner Vernehmung einen Verteidiger beizuziehen; § 59 Abs. 1 gilt sinngemäß.“
  * § 164 Abs 2 Satz 2: „Nimmt er dieses Recht in Anspruch, so ist die Vernehmung bis zum Eintreffen des Verteidigers aufzuschieben.“
  * § 164 Abs 2 Satz 3: „Der Verteidiger darf sich an der Vernehmung selbst auf keine Weise beteiligen, jedoch nach deren Abschluss oder nach thematisch zusammenhängenden Abschnitten Fragen an den Beschuldigten richten und Erklärungen abgeben.“
  * § 164 Abs 2 Satz 4: „Über die Beantwortung einzelner Fragen darf sich jedoch der Beschuldigte nicht mit dem Verteidiger beraten.“
  * § 164 Abs 2 Satz 5: „Von der Beiziehung eines Verteidigers darf nur abgesehen werden, soweit dies aufgrund besonderer Umstände unbedingt erforderlich erscheint, um durch eine sofortige Vernehmung oder andere unverzügliche Ermittlungen eine erhebliche Gefahr für die Ermittlungen oder eine Beeinträchtigung von Beweismitteln abzuwenden.“
  * § 164 Abs 2 Satz 6: „In diesem Fall ist dem Beschuldigten sogleich oder innerhalb von 24 Stunden eine Anordnung der Staatsanwaltschaft oder eine schriftliche Begründung der Kriminalpolizei für diese Beschränkung zuzustellen und nach Möglichkeit eine Ton- oder Bildaufnahme (§ 97) anzufertigen.“
  * § 164 Abs 3 Satz 1: „Der Beschuldigte ist zunächst über seine persönlichen Verhältnisse zu befragen.“
  * § 164 Abs 3 Satz 2: „Dann ist ihm Gelegenheit zu geben, sich in einer zusammenhängenden Darstellung zu dem gegen ihn erhobenen Tatvorwurf zu äußern.“
  * § 164 Abs 3 Satz 3: „Zu schwierigen Fragen, die besondere Sachkunde voraussetzen oder eine Beurteilung durch einen Sachverständigen erfordern, ist ihm zu gestatten, sich binnen angemessener Frist ergänzend schriftlich zu äußern.“
  * § 164 Abs 4 Satz 1: „Es dürfen weder Versprechungen oder Vorspiegelungen noch Drohungen oder Zwangsmittel angewendet werden, um den Beschuldigten zu einem Geständnis oder zu anderen Angaben zu bewegen.“
  * § 164 Abs 4 Satz 2: „Die Freiheit seiner Willensentschließung und seiner Willensbetätigung sowie sein Erinnerungsvermögen und seine Einsichtsfähigkeit dürfen durch keinerlei Maßnahmen oder gar Eingriffe in seine körperliche Integrität beeinträchtigt werden.“
  * § 164 Abs 4 Satz 3: „Dem Beschuldigten gestellte Fragen müssen deutlich und klar verständlich und dürfen nicht unbestimmt, mehrdeutig oder verfänglich sein.“
  * § 164 Abs 4 Satz 4: „Fragen, mit denen ihm Umstände vorgehalten werden, die erst durch seine Antwort festgestellt werden sollen, dürfen nur dann gestellt werden, wenn dies zum Verständnis des Zusammenhanges erforderlich ist; solche Fragen und die darauf gegebenen Antworten sind wörtlich zu protokollieren.“
  * § 164 Abs 4 Satz 5: „Fragen, die eine vom Beschuldigten nicht zugestandene Tatsache als bereits zugestanden behandeln, sind nicht zulässig.“
* **§ 166 StPO:**
  * § 166 Abs 1 Satz 1: „Zum Nachteil eines Beschuldigten – außer gegen eine Person, die im Zusammenhang mit einer Vernehmung einer Rechtsverletzung beschuldigt ist – dürfen seine Aussagen sowie jene von Zeugen und Mitbeschuldigten nicht als Beweis verwendet werden, soweit sie:“
  * § 166 Abs 1 Z 1: „unter Folter (Art. 7 des Internationalen Pakts über bürgerliche und politische Rechte, BGBl. Nr. 591/1978, Art. 3 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, und Art. 1 Abs. 1 sowie 15 des Übereinkommens gegen Folter und andere grausame, unmenschliche oder erniedrigende Behandlung, BGBl. Nr. 492/1987) zustande gekommen sind, oder“
  * § 166 Abs 1 Z 2: „sonst durch unerlaubte Einwirkung auf die Freiheit der Willensentschließung oder Willensbetätigung oder durch unzulässige Vernehmungsmethoden, soweit sie fundamentale Verfahrensgrundsätze verletzen, gewonnen wurden und ihr Ausschluss zur Wiedergutmachung dieser Verletzung unerlässlich ist.“
  * § 166 Abs 2: „Aussagen, die auf die im Abs. 1 beschriebene Art und Weise zustande gekommen sind oder gewonnen wurden, sind nichtig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 164: 14 Treffer, § 166: 7 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: § 164 (4 Rechtssätze nicht abgefragt).
* § 164, OGH **RS0132356** (`ECLI:AT:OGH0002:2018:RS0132356`, 11Os108/18v; 2018-12-11): »Dem Angeklagten darf aus seinem Verteidigungsverhalten im Strafverfahren prinzipiell (auch bei der Sanktionsfindung) kein Nachteil erwachsen. Dies folgt aus dem – verfassungsrechtlich aus Art 6 Abs 2 MRK abzuleitenden, einfachgesetzlich in § 7 Abs 2 erster Satz StPO ausdrücklich normierten – Verbot des Zwangs zur Selbstbelastung (nemo tenetur se ipsum accusare) und aus dem Recht des Beschuldigten, seine Verantwortung (überhaupt) frei zu wählen (§§ 49 Z 4, 164 Abs 1, Abs 4, 245 Abs 2 StPO).« Dem Angeklagten darf aus seinem Verteidigungsverhalten im Strafverfahren prinzipiell kein Nachteil erwachsen (Verbot des Zwangs zur Selbstbelastung, § 7 Abs 2, §§ 49 Z 4, 164 Abs 1 und 4); ‚prinzipiell‘ ist eine Lesart-Eingabe in `nachteilAusVerteidigungsverhalten`.
* § 164, OGH **RS0131635** (`ECLI:AT:OGH0002:2017:RS0131635`, 14Os52/17d; 2018-11-13): »Die Bestimmungen der §§ 5 Abs 3, 152 Abs 1, 166 Abs 1 Z 2 und 164 Abs 1 StPO richten sich ausdrücklich nur an Strafverfolgungsorgane. Eigenmächtig agierende Privatpersonen (auch Privatbeteiligtenvertreter, Verteidiger oder Dolmetscher), die Straftaten ohne amtlichen Auftrag erforschen, zählen nicht zum Adressatenkreis. Den Wert eines Geständnisses abzuschätzen, das eine aus eigenem Antrieb handelnde Privatperson – wenn auch allenfalls durch fragwürdige Methoden – erwirkt hat, bleibt vielmehr alleine dem Gericht überlassen.« Die Bestimmungen der §§ 5 Abs 3, 152 Abs 1, 164 Abs 1 und 166 Abs 1 Z 2 richten sich nur an Strafverfolgungsorgane; eigenmächtig agierende Privatpersonen (auch Verteidiger, Dolmetscher) zählen nicht zum Adressatenkreis (`bindungAnDieBestimmungen`).
* § 164, OGH **RS0126133** (`ECLI:AT:OGH0002:2010:RS0126133`, 15Os80/10v (15Os109/10h); 2012-03-28): »Die Vernehmung eines Beschuldigten durch einen Rechtspraktikanten ohne zumindest nachträgliche Bestätigung der Angaben durch den Vernommenen vor einer gesetzlich vernehmungsbefugten Person stellt keine zur Durchführung eines Abwesenheitsverfahrens iSd § 427 Abs 1 StPO berechtigende Vernehmung iSd §§ 164, 165 StPO dar.« Die Vernehmung eines Beschuldigten durch einen Rechtspraktikanten ohne zumindest nachträgliche Bestätigung der Angaben durch den Vernommenen vor einer gesetzlich vernehmungsbefugten Person ist keine Vernehmung im Sinn der §§ 164 und 165, die zur Durchführung eines Abwesenheitsverfahrens berechtigt (`vernehmungImSinnDerParagraphen164Und165`).
* § 164, OGH **RS0126995** (`ECLI:AT:OGH0002:2011:RS0126995`, 13Os43/11i; 2011-07-14): »Es ist unter dem Gesichtspunkt der Freiheit von Selbstbelastungszwang keineswegs erforderlich, Beschuldigte (§ 48 Abs 2 StPO) über die Rechtsbelehrung des § 50 StPO hinaus bei der Befundaufnahme durch einen psychiatrischen Sachverständigen erneut darüber zu belehren, dass es ihnen freisteht, sich zum Vorwurf zu äußern oder nichts auszusagen.« Beschuldigte sind bei der Befundaufnahme durch einen psychiatrischen Sachverständigen über die Rechtsbelehrung des § 50 hinaus nicht erneut darüber zu belehren, dass es ihnen freisteht, sich zum Vorwurf zu äußern oder nichts auszusagen (`neueBelehrungBeiSachverstaendigenbefund`).
* § 164, OGH **RS0124026** (`ECLI:AT:OGH0002:2008:RS0124026`, 11Os110/08y; 2008-09-16): »Fragen, mit denen einem Beschuldigten oder Zeugen Umstände vorgehalten werden, die erst durch seine Antwort festgestellt werden sollen, dürfen nur dann gestellt werden, wenn dies zum Verständnis des Zusammenhangs erforderlich ist - sie sind also keineswegs verboten, allerdings sind solche Fragen und die darauf gegebenen Antworten wörtlich zu protokollieren (§§ 164 Abs 4, 161 Abs 3 StPO; vgl Kirchbacher, WK-StPO § 200 aF Rz 3). Grundsätzlich zeigt die Vernehmungsrealität, dass es fast unmöglich ist, ohne Suggestivfragen auszukommen, wenn man in einer allgemein verständlichen Weise fragen will (Graßberger, Psychologie des Strafverfahrens² 146) - vor allem mit Bezug auf rechtlich relevante subjektive Momente.« Fragen, mit denen Umstände vorgehalten werden, die erst durch die Antwort festgestellt werden sollen, dürfen nur gestellt werden, wenn dies zum Verständnis des Zusammenhangs erforderlich ist; sie sind nicht verboten, aber wörtlich zu protokollieren (`vorhaltFrageNachAbs4`, Brücke `vorhalt_wie_161_abs3`).
* § 166, OGH **RS0130052** (`ECLI:AT:OGH0002:2015:RS0130052`, 11Os48/15s; 2025-01-07): »Nach österreichischem Recht besteht keine Fernwirkung von Beweisverwertungsverboten in der Hinsicht, dass Beweismittel, die auf Grund unverwertbaren Beweismaterials aufgefunden wurden, ihrerseits aus diesem Grund jedenfalls unverwertbar wären.« Nach österreichischem Recht besteht keine Fernwirkung von Beweisverwertungsverboten (`fernwirkungDesBeweisverbots`).
* § 166, OGH **RS0128604** (`ECLI:AT:OGH0002:2012:RS0128604`, 12Os134/12s; 2018-11-13): »Das zum Antrag auf „Nichtverlesung der Zeugenaussagen“ erstattete Vorbringen, diese Zeugen seien zum Zeitpunkt ihrer ersten Befragung bereits eines Körperverletzungsdelikts verdächtig gewesen und hätten daher als Beschuldigte unter Belehrung über ihr Aussageverweigerungsrecht vernommen werden müssen, spricht keinen schweren Vernehmungsfehler (§ 166 Abs 1 Z 2 StPO) an, der ein Beweisverbot iSd § 166 Abs 2 StPO bewirkt.« Das Vorbringen, Zeugen seien bei der ersten Befragung bereits verdächtig gewesen und hätten als Beschuldigte vernommen werden müssen, spricht keinen schweren Vernehmungsfehler an, der ein Beweisverbot bewirkt (`begruendetBeweisverbot`).
Gelesen und nicht übernommen:
* RS0097629 (Suggestivfragen weder verboten noch ist die Missachtung der Formvorschrift mit Nichtigkeit bedroht, zu §§ 167, 200 alt): Rechtssatz zur Fassung vor der Reform; der heutige § 164 Abs 4 Satz 4 und § 161 Abs 3 Satz 1 binden die Frage an die Erforderlichkeit (RS0124026). Eine Nichtigkeitsfolge nennt der Text nicht.
* RS0132444 (die Erstinformation nach § 50 Abs 1 kann mündlich oder schriftlich erteilt werden; Umfang abhängig vom Verfahrensstand): betrifft § 50 (`StPO.Rechte`), nicht § 164.
* RS0130417 (Erkundigungen und andere Beweisaufnahmen im Ermittlungsverfahren sind erst nichtig, wenn die Tatsachengrundlage offenbar wird): gerechnet in `StPO.ErkundigungenVernehmungen.umgehungsnichtigkeit`; § 164 und § 166 nennen die Nichtigkeit selbst (§ 166 Abs 2).
* RG0000079 (kein subjektives Recht, Ladungen nicht zu befolgen; jederzeit frei, auszusagen oder die Aussage zu verweigern): der erste Teil gerechnet in `StPO.ErkundigungenVernehmungen.subjektivesRechtAufNichtbefolgen`; der zweite Teil (Aussagefreiheit) wiederholt § 164 Abs 1 Satz 3 (`informationErforderlich`, Gegenstand `aeusserungFreiheit`) und § 7 Abs 2 und ist nicht eigens gerechnet.
* RS0126444 (die Verlesung der Aussage eines geständigen, polizeilich vernommenen Zeugen verstößt nicht gegen das Umgehungsverbot des § 252 Abs 4, weil § 157 Abs 1 Z 1 auch für kriminalpolizeiliche Vernehmungen gilt): betrifft § 252 und § 157 Abs 1 Z 1, nicht Gegenstand dieses Moduls.
* RS0131635 zu § 166 (siehe oben, gerechnet bei § 164).
* RS0132343 (Mitwirkungspflichten im Asylverfahren machen Protokolle nicht zu erzwungenen Beweismitteln): Fremdenrecht; ob Zwang vorlag, ist die Wertung der Eingabe `folter` und `unerlaubteEinwirkung` in `verwendungDerAussage`.
* RS0128191 (Nichtigkeit bei Abweisung eines Antrags, der einen Widerspruch gegen die Vorführung des Protokolls vorbereiten sollte): Rechtsmittelrecht, nicht Gegenstand dieses Moduls.
* RS0096202 (die Tatbestandsmerkmale der ‚förmlichen Vernehmung zur Sache‘ bei Falschaussage, § 288 StGB, schließen die Strafbarkeit falscher Angaben zur Person oder ohne die vorgeschriebene Form aus): Strafbarkeit der Falschaussage, `StGB`, nicht Gegenstand dieses Moduls.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sodann ist er im Sinn des Abs. 2 und darüber zu informieren‘ (§ 164 Abs 1 Satz 3):** Das Modell rechnet die Informationsgegenstände (Recht auf Verteidiger nach Abs 2, Freiheit, sich zur Sache zu äußern oder nicht auszusagen, vorherige Beratung mit einem Verteidiger); die Beratung entfällt, soweit der Kontakt nach § 59 Abs 2 beschränkt werden kann (Eingabe).
* **‚Sinngemäß‘ (§ 164 Abs 2 Satz 1, § 59 Abs 1):** Das Recht, einen Verteidiger beizuziehen, gilt wie bei § 59 Abs 1; das Modell rechnet nur das Recht und seine Folgen (`StPO.Rechte`).
* **‚Sogleich oder innerhalb von 24 Stunden‘ (§ 164 Abs 2 Satz 6):** Das Gesetz nennt eine nach Stunden bestimmte Frist, deren Beginn die Beschränkung der Beiziehung ist; das Modell rechnet sie als Stundenfrist von Moment zu Moment (`Fristberechnung84.stundenfristRechtzeitig`; der Zeitpunkt des Beginns ist Eingabe). Ob § 84 Abs 1 Z 5 (Verschiebung auf den nächsten Werktag) eine Stundenfrist erfasst, sagt der Text nicht: `Fristberechnung84` führt dazu `offen`.
* **‚Soweit dies aufgrund besonderer Umstände unbedingt erforderlich erscheint‘ (§ 164 Abs 2 Satz 5):** ‚Nur … soweit‘ macht die unbedingte Erforderlichkeit zur notwendigen Bedingung (Wertung als Eingabe); ist sie gegeben, sagt der Satz nichts darüber, ob abgesehen werden muss.
* **‚Nach Möglichkeit eine Ton- oder Bildaufnahme‘ (§ 164 Abs 2 Satz 6):** Die Möglichkeit ist Eingabe; sie richtet sich nach § 97 (Brücke `aufnahme_wie_97`).
* **‚Dürfen weder … angewendet werden‘ und ‚durch keinerlei Maßnahmen … beeinträchtigt‘ (§ 164 Abs 4 Satz 1 und 2):** Verbote ohne Ausnahme; das Modell rechnet sie als ausgeschlossen, wenn das Mittel zu einem Geständnis oder zu anderen Angaben dient (Satz 1) bzw. die Beeinträchtigung vorliegt (Satz 2).
* **‚Soweit sie fundamentale Verfahrensgrundsätze verletzen und ihr Ausschluss zur Wiedergutmachung unerlässlich ist‘ (§ 166 Abs 1 Z 2):** Alle drei Merkmale (unerlaubte Einwirkung oder unzulässige Methode, Verletzung fundamentaler Verfahrensgrundsätze, Unerlässlichkeit des Ausschlusses) sind hinreichend gemeinsam für das Verbot; Folter (Z 1) genügt allein.
* **‚Außer gegen eine Person, die im Zusammenhang mit einer Vernehmung einer Rechtsverletzung beschuldigt ist‘ (§ 166 Abs 1 Satz 1):** Für diese Person gilt das Beweisverbot nicht (Eingabe).

## Befunde

* **Informationen und Verteidiger (`information_beispiele_164`, `verteidiger_beispiele`, `uebersetzung_wie_56`):** Prüfung der Übersetzungshilfe, Mitteilung der Tat, Information über Verteidiger, Äußerungsfreiheit und Beratung (außer bei Beschränkung nach § 59 Abs 2), Hinweis auf die Verwendung; Verteidigerrechte, Aufschub bis zum Eintreffen, Absehen nur bei unbedingter Erforderlichkeit, Zustellung der Begründung binnen 24 Stunden mit Aufnahme nach Möglichkeit.
* **Frist (`frist_24_stunden_beispiele`, `frist_24_wie_59_abs2`, `aufnahme_wie_97`):** Die Zustellung der Begründung ist bis zum rechnerischen Ende rechtzeitig, danach nicht (zwischen rechnerischem und verschobenem Ende offen).
* **Ablauf und Fragen (`ablauf_beispiele_164`, `fragen_beispiele_164`, `vorhalt_wie_161_abs3`):** Befragung zur Person, zusammenhängende Darstellung, schriftliche Ergänzung; unzulässige Mittel, Beeinträchtigungen, unklare, mehrdeutige und verfängliche Fragen, Vorhaltfragen nur bei Erforderlichkeit und wörtlich protokolliert, Fragen, die Nichtzugestandenes als zugestanden behandeln.
* **Rechtsprechung (`rechtsprechung_164_beispiele`):** kein Nachteil aus Verteidigungsverhalten (Lesart), Adressaten, Vernehmung durch Rechtspraktikanten, keine erneute Belehrung beim Befund des Sachverständigen.
* **Beweisverbot (`beweisverbot_beispiele`, `nichtigkeit_beispiele_164`, `fernwirkung_beispiele`):** Folter oder unerlaubte Einwirkung mit Verletzung fundamentaler Verfahrensgrundsätze und unerlässlichem Ausschluss ergeben das Verbot und die Nichtigkeit; keine Fernwirkung; Zeugen statt Beschuldigter allein genügt nicht.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Die Information nach § 50 steht in `StPO.Rechte`, die Aufnahme in `StPO.Protokollierung`.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 59 Mutanten, 54 gültig, 53 getötet, 1 überlebt, 5 ungültig. Der Überlebende vertauscht nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke): `vorhalt_wie_161_abs3`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen die Merkmale der Beschränkung nach § 59 Abs 2 im Einzelnen (Eingabe) und die Art der Übersetzungshilfe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 164, 166 StPO, OGH RS0132356, RS0131635, RS0126133, RS0126995, RS0124026, RS0130052, RS0128604 | `information_beispiele_164`, `uebersetzung_wie_56`, `verteidiger_beispiele`, `frist_24_stunden_beispiele`, `frist_24_wie_59_abs2`, `aufnahme_wie_97`, `ablauf_beispiele_164`, `fragen_beispiele_164`, `vorhalt_wie_161_abs3`, `rechtsprechung_164_beispiele`, `beweisverbot_beispiele`, `nichtigkeit_beispiele_164`, `fernwirkung_beispiele`

namespace AustrianLawLean.StPO.VernehmungBeschuldigter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 164: Vernehmung des Beschuldigten -/

/-- § 164 Abs 1 Satz 1: Vor Beginn der Vernehmung ist zu prüfen, ob Übersetzungshilfe gemäß § 56 erforderlich ist (`besteht`, wenn eine Vernehmung beginnt); sonst `nichtGeregelt`. Ob sie erforderlich ist, regelt § 56 (`Uebersetzungshilfe.dolmetschRecht`, Brücke `uebersetzung_wie_56`).
    * @key p164/abs1/satz1 -/
def uebersetzungshilfePruefen (vernehmungBeginnt : Bool) : Ausgang :=
  if vernehmungBeginnt then .besteht else .nichtGeregelt

/-- § 164 Abs 1 Satz 2: Anschließend ist dem Beschuldigten mitzuteilen, welcher Tat er verdächtig ist (`besteht`); sonst `nichtGeregelt`.
    * @key p164/abs1/satz2 -/
def tatverdachtMitzuteilen (vernehmungBeginnt : Bool) : Ausgang :=
  if vernehmungBeginnt then .besteht else .nichtGeregelt

/-- Die Gegenstände der Information nach § 164 Abs 1 Satz 3: Recht auf Verteidiger (Abs 2), Freiheit, sich zur Sache zu äußern oder nicht auszusagen, vorherige Beratung mit einem Verteidiger; alles andere ist ‚anderes‘. -/
inductive Informationsgegenstand where
  | verteidigerBeiziehung
  | aeusserungFreiheit
  | beratungMitVerteidiger
  | anderes
  deriving DecidableEq, Repr

/-- § 164 Abs 1 Satz 3: Sodann ist der Beschuldigte im Sinn des Abs 2 (Verteidiger) und darüber zu informieren, dass er berechtigt sei, sich zur Sache zu äußern oder nicht auszusagen und sich zuvor mit einem Verteidiger zu beraten, soweit dieser Kontakt nicht gemäß § 59 Abs 2 beschränkt werden kann (`besteht`; die Information über die Beratung entfällt, soweit der Kontakt beschränkt werden kann: `nichtGeregelt`); für anderes sagt der Satz nichts.
    * @key p164/abs1/satz3 -/
def informationErforderlich (g : Informationsgegenstand) (kontaktNachParagraph59Abs2Beschraenkbar : Bool) : Ausgang :=
  match g with
  | .verteidigerBeiziehung | .aeusserungFreiheit => .besteht
  | .beratungMitVerteidiger => if kontaktNachParagraph59Abs2Beschraenkbar then .nichtGeregelt else .besteht
  | .anderes => .nichtGeregelt

/-- § 164 Abs 1 Satz 4: Der Beschuldigte ist auch darauf aufmerksam zu machen, dass seine Aussage seiner Verteidigung dienen, aber auch als Beweis gegen ihn Verwendung finden könne (`besteht`, wenn eine Vernehmung beginnt); sonst `nichtGeregelt`.
    * @key p164/abs1/satz4 -/
def hinweisAufVerwendung (vernehmungBeginnt : Bool) : Ausgang :=
  if vernehmungBeginnt then .besteht else .nichtGeregelt

/-- § 164 Abs 2 Satz 1: Der Beschuldigte hat das Recht, seiner Vernehmung einen Verteidiger beizuziehen (`besteht`, wenn er als Beschuldigter vernommen wird); sonst `nichtGeregelt`. § 59 Abs 1 gilt sinngemäß (`StPO.Rechte`).
    * @key p164/abs2/satz1 -/
def verteidigerBeiziehbar (alsBeschuldigterVernommen : Bool) : Ausgang :=
  if alsBeschuldigterVernommen then .besteht else .nichtGeregelt

/-- § 164 Abs 2 Satz 2: Nimmt der Beschuldigte dieses Recht in Anspruch, ist die Vernehmung bis zum Eintreffen des Verteidigers aufzuschieben (`besteht`); trifft der Verteidiger ein oder nimmt er das Recht nicht in Anspruch, sagt der Satz nichts (`nichtGeregelt`).
    * @key p164/abs2/satz2 -/
def vernehmungAufzuschieben (rechtInAnspruchGenommen verteidigerEingetroffen : Bool) : Ausgang :=
  if rechtInAnspruchGenommen && !verteidigerEingetroffen then .besteht else .nichtGeregelt

/-- Was der Verteidiger bei der Vernehmung tut (§ 164 Abs 2 Satz 3 und 4). -/
inductive Verteidigerhandlung where
  | beteiligungWaehrendDerVernehmung
  | frageNachAbschlussOderAbschnitt
  | erklaerungNachAbschlussOderAbschnitt
  | beratungUeberEinzelneFrage
  deriving DecidableEq, Repr

/-- § 164 Abs 2 Satz 3 und 4: Der Verteidiger darf sich an der Vernehmung selbst auf keine Weise beteiligen (`ausgeschlossen`), jedoch nach deren Abschluss oder nach thematisch zusammenhängenden Abschnitten Fragen richten und Erklärungen abgeben (`besteht`); über die Beantwortung einzelner Fragen darf sich der Beschuldigte nicht mit dem Verteidiger beraten (`ausgeschlossen`).
    * @key p164/abs2/satz3
    * @key p164/abs2/satz4 -/
def verteidigerDarf : Verteidigerhandlung → Ausgang
  | .beteiligungWaehrendDerVernehmung | .beratungUeberEinzelneFrage => .ausgeschlossen
  | .frageNachAbschlussOderAbschnitt | .erklaerungNachAbschlussOderAbschnitt => .besteht

/-- § 164 Abs 2 Satz 5: Von der Beiziehung eines Verteidigers darf „nur“ abgesehen werden, soweit dies auf Grund besonderer Umstände unbedingt erforderlich erscheint, um durch eine sofortige Vernehmung oder andere unverzügliche Ermittlungen eine erhebliche Gefahr für die Ermittlungen oder eine Beeinträchtigung von Beweismitteln abzuwenden: notwendige Bedingung (`ausgeschlossen`, wenn sie fehlt; `nichtGeregelt`, wenn sie vorliegt; offen bleibt `offen`).
    * @key p164/abs2/satz5 -/
def absehenVonVerteidiger (unbedingtErforderlichUmErheblicheGefahrAbzuwenden : Wertung) : Ausgang :=
  vonWertungNotwendig unbedingtErforderlichUmErheblicheGefahrAbzuwenden

/-- § 164 Abs 2 Satz 6 (erster Teil): In diesem Fall (Absehen von der Beiziehung) ist dem Beschuldigten sogleich oder innerhalb von 24 Stunden eine Anordnung der Staatsanwaltschaft oder eine schriftliche Begründung der Kriminalpolizei für diese Beschränkung zuzustellen (`besteht`); ohne Absehen sagt der Satz nichts (`nichtGeregelt`). Die Frist von 24 Stunden rechnet `zustellungRechtzeitig`.
    * @key p164/abs2/satz6 -/
def zustellungDerBegruendung (vonBeiziehungAbgesehen : Bool) : Ausgang :=
  if vonBeiziehungAbgesehen then .besteht else .nichtGeregelt

/-- § 164 Abs 2 Satz 6 (Frist): ‚Sogleich oder innerhalb von 24 Stunden‘: Die Frist läuft von dem Zeitpunkt, in dem die Beiziehung beschränkt wird, 24 Stunden von Moment zu Moment (`Fristberechnung84.stundenfristRechtzeitig`: `ja` bis zum rechnerischen Ende; fällt es auf einen freien Tag, bleibt die Verschiebung nach § 84 Abs 1 Z 5 `offen`, sonst `nein`).
    * @key p164/abs2/satz6 -/
def zustellungRechtzeitig (k : Fristkalender) (beschraenkungDerBeiziehung zustellung : Zeitpunkt) : Wertung :=
  AustrianLawLean.StPO.Fristberechnung84.stundenfristRechtzeitig k beschraenkungDerBeiziehung 24 zustellung

/-- § 164 Abs 2 Satz 6 (zweiter Teil): Nach Möglichkeit ist eine Ton- oder Bildaufnahme (§ 97) anzufertigen (`besteht`, wenn von der Beiziehung abgesehen wurde und die Aufnahme möglich ist); sonst `nichtGeregelt`.
    * @key p164/abs2/satz6 -/
def aufnahmeNachMoeglichkeit (vonBeiziehungAbgesehen aufnahmeMoeglich : Bool) : Ausgang :=
  if vonBeiziehungAbgesehen && aufnahmeMoeglich then .besteht else .nichtGeregelt

/-- § 164 Abs 3 Satz 1: Der Beschuldigte ist „zunächst“, also nach der Information nach Abs 1 und 2, über seine persönlichen Verhältnisse zu befragen (`besteht`, wenn die Information erfolgt ist); sonst `nichtGeregelt` (der Text nennt für eine abweichende Reihenfolge keine Rechtsfolge).
    * @key p164/abs3/satz1 -/
def persoenlicheVerhaeltnisseBefragen (informationNachAbs1Und2Erfolgt : Bool) : Ausgang :=
  if informationNachAbs1Und2Erfolgt then .besteht else .nichtGeregelt

/-- § 164 Abs 3 Satz 2: „Dann“, also nach der Befragung zur Person, ist ihm Gelegenheit zu geben, sich in einer zusammenhängenden Darstellung zu dem gegen ihn erhobenen Tatvorwurf zu äußern (`besteht`, wenn die Befragung zur Person erfolgt ist); sonst `nichtGeregelt`.
    * @key p164/abs3/satz2 -/
def gelegenheitZurDarstellung (befragungZurPersonErfolgt : Bool) : Ausgang :=
  if befragungZurPersonErfolgt then .besteht else .nichtGeregelt

/-- § 164 Abs 3 Satz 3: Zu schwierigen Fragen, die besondere Sachkunde voraussetzen oder eine Beurteilung durch einen Sachverständigen erfordern, ist ihm zu gestatten, sich binnen angemessener Frist ergänzend schriftlich zu äußern (hinreichende Bedingung der Pflicht, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p164/abs3/satz3 -/
def schriftlicheErgaenzungZuGestatten (schwierigeFrageMitBesondererSachkundeOderSachverstaendigenbeurteilung : Wertung) : Ausgang :=
  vonWertungHinreichend schwierigeFrageMitBesondererSachkundeOderSachverstaendigenbeurteilung

/-- Die Mittel nach § 164 Abs 4 Satz 1: Versprechungen, Vorspiegelungen, Drohungen, Zwangsmittel oder anderes. -/
inductive Einwirkungsmittel where
  | versprechung
  | vorspiegelung
  | drohung
  | zwangsmittel
  | anderes
  deriving DecidableEq, Repr

/-- § 164 Abs 4 Satz 1: Es dürfen weder Versprechungen oder Vorspiegelungen noch Drohungen oder Zwangsmittel angewendet werden, um den Beschuldigten zu einem Geständnis oder zu anderen Angaben zu bewegen (`ausgeschlossen`, wenn das Mittel zu diesem Zweck angewendet wird); sonst `nichtGeregelt`.
    * @key p164/abs4/satz1 -/
def einwirkungMittel (m : Einwirkungsmittel) (umZuGestaendnisOderAngabenZuBewegen : Bool) : Ausgang :=
  match m with
  | .anderes => .nichtGeregelt
  | _ => if umZuGestaendnisOderAngabenZuBewegen then .ausgeschlossen else .nichtGeregelt

/-- Was nicht beeinträchtigt werden darf (§ 164 Abs 4 Satz 2). -/
inductive Beeintraechtigung where
  | freiheitDerWillensentschliessung
  | freiheitDerWillensbetaetigung
  | erinnerungsvermoegen
  | einsichtsfaehigkeit
  | eingriffInDieKoerperlicheIntegritaet
  | anderes
  deriving DecidableEq, Repr

/-- § 164 Abs 4 Satz 2: Die Freiheit seiner Willensentschließung und seiner Willensbetätigung sowie sein Erinnerungsvermögen und seine Einsichtsfähigkeit dürfen durch keinerlei Maßnahmen oder gar Eingriffe in seine körperliche Integrität beeinträchtigt werden (`ausgeschlossen`, wenn die Beeinträchtigung eintritt); sonst `nichtGeregelt`.
    * @key p164/abs4/satz2 -/
def beeintraechtigungVerboten (b : Beeintraechtigung) (tritttEin : Bool) : Ausgang :=
  match b with
  | .anderes => .nichtGeregelt
  | _ => if tritttEin then .ausgeschlossen else .nichtGeregelt

/-- Was an einer Frage fehlen kann (§ 164 Abs 4 Satz 3). -/
inductive Fragemangel where
  | nichtDeutlichUndKlar
  | unbestimmt
  | mehrdeutig
  | verfaenglich
  deriving DecidableEq, Repr

/-- § 164 Abs 4 Satz 3: Dem Beschuldigten gestellte Fragen müssen deutlich und klar verständlich sein und dürfen nicht unbestimmt, mehrdeutig oder verfänglich sein. Die Funktion zählt auf, was fehlt; eine Rechtsfolge nennt der Satz nicht.
    * @key p164/abs4/satz3 -/
def fragemaengel (deutlichUndKlarVerstaendlich unbestimmt mehrdeutig verfaenglich : Bool) : List Fragemangel :=
  (if deutlichUndKlarVerstaendlich then [] else [.nichtDeutlichUndKlar]) ++ (if unbestimmt then [.unbestimmt] else []) ++
  (if mehrdeutig then [.mehrdeutig] else []) ++ (if verfaenglich then [.verfaenglich] else [])

/-- § 164 Abs 4 Satz 4: Fragen, mit denen dem Beschuldigten Umstände vorgehalten werden, die erst durch seine Antwort festgestellt werden sollen, dürfen nur gestellt werden, wenn dies zum Verständnis des Zusammenhanges erforderlich ist (wie § 161 Abs 3 Satz 1: `ZeugenvernehmungDurchfuehrung.vorhaltFrageZulaessig`; nicht verboten, RS0124026); solche Fragen und die Antworten sind wörtlich zu protokollieren.
    * @key p164/abs4/satz4 -/
def vorhaltFrageNachAbs4 (erforderlichZumVerstaendnisDesZusammenhangs : Wertung) : Ausgang :=
  AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.vorhaltFrageZulaessig erforderlichZumVerstaendnisDesZusammenhangs

/-- § 164 Abs 4 Satz 5: Fragen, die eine vom Beschuldigten nicht zugestandene Tatsache als bereits zugestanden behandeln, sind nicht zulässig (`ausgeschlossen`); sonst `nichtGeregelt`.
    * @key p164/abs4/satz5 -/
def frageAlsZugestandenBehandelt (tatsacheNichtZugestandenAlsZugestandenBehandelt : Bool) : Ausgang :=
  if tatsacheNichtZugestandenAlsZugestandenBehandelt then .ausgeschlossen else .nichtGeregelt

/-- RS0132356 (zu § 164 Abs 1 und 4, § 49 Z 4, § 7 Abs 2): Dem Angeklagten darf aus seinem Verteidigungsverhalten prinzipiell kein Nachteil erwachsen (`ausgeschlossen`, der Nachteil); ‚prinzipiell‘ lässt Ausnahmen offen: Liegt eine Ausnahme vom Prinzip vor, sagt der Rechtssatz nichts (`nichtGeregelt`; offen bleibt `offen`).
    * Rechtsprechung zu § 164 Abs 1 und 4 (RS0132356). -/
def nachteilAusVerteidigungsverhalten (ausnahmeVomPrinzip : Wertung) : Ausgang :=
  match ausnahmeVomPrinzip with
  | .nein => .ausgeschlossen
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- Wer an die Bestimmungen gebunden ist (RS0131635). -/
inductive Handelnder where
  | strafverfolgungsorgan
  | eigenmaechtigePrivatperson
  deriving DecidableEq, Repr

/-- RS0131635 (zu § 164 Abs 1, § 166 Abs 1 Z 2): Die Bestimmungen richten sich nur an Strafverfolgungsorgane (`besteht`); eigenmächtig agierende Privatpersonen (auch Verteidiger oder Dolmetscher) ohne amtlichen Auftrag zählen nicht zum Adressatenkreis (`ausgeschlossen`).
    * Rechtsprechung zu § 164 Abs 1 (RS0131635). -/
def bindungAnDieBestimmungen : Handelnder → Ausgang
  | .strafverfolgungsorgan => .besteht
  | .eigenmaechtigePrivatperson => .ausgeschlossen

/-- RS0126133 (zu §§ 164 und 165; Rechtssatz des OGH): Die Vernehmung eines Beschuldigten durch einen Rechtspraktikanten ohne zumindest nachträgliche Bestätigung der Angaben durch den Vernommenen vor einer gesetzlich vernehmungsbefugten Person ist keine Vernehmung im Sinn der §§ 164 und 165, die ein Abwesenheitsverfahren nach § 427 Abs 1 erlaubt (`ausgeschlossen`). Der Rechtssatz sagt nur das Negative: Mit Bestätigung folgt daraus allein noch keine Vernehmung im Sinn der §§ 164 und 165 (`nichtGeregelt`); ebenso für eine Vernehmung durch eine andere Person.
    * Rechtsprechung zu § 164 (RS0126133). -/
def vernehmungImSinnDerParagraphen164Und165 (durchRechtspraktikanten nachtraeglichVorBefugterPersonBestaetigt : Bool) : Ausgang :=
  if durchRechtspraktikanten && !nachtraeglichVorBefugterPersonBestaetigt then .ausgeschlossen else .nichtGeregelt

/-- RS0126995 (zu § 164 Abs 1 Satz 3): Beschuldigte sind bei der Befundaufnahme durch einen psychiatrischen Sachverständigen über die Rechtsbelehrung des § 50 hinaus nicht erneut darüber zu belehren, dass es ihnen freisteht, sich zum Vorwurf zu äußern oder nichts auszusagen: Ist die Belehrung nach § 50 erfolgt, besteht die Pflicht zur erneuten Belehrung nicht (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 164 Abs 1 Satz 3 (RS0126995). -/
def neueBelehrungBeiSachverstaendigenbefund (bereitsNachParagraph50Belehrt : Bool) : Ausgang :=
  if bereitsNachParagraph50Belehrt then .ausgeschlossen else .nichtGeregelt

/-! ## § 166: Beweisverbot -/

/-- § 166 Abs 1 Satz 1, Z 1 und 2: Zum Nachteil eines Beschuldigten dürfen seine Aussagen sowie jene von Zeugen und Mitbeschuldigten nicht als Beweis verwendet werden (`ausgeschlossen`), soweit sie unter Folter zustande gekommen sind (Z 1) oder sonst durch unerlaubte Einwirkung auf die Freiheit der Willensentschließung oder Willensbetätigung oder durch unzulässige Vernehmungsmethoden, soweit sie fundamentale Verfahrensgrundsätze verletzen, gewonnen wurden und ihr Ausschluss zur Wiedergutmachung dieser Verletzung unerlässlich ist (Z 2: alle drei Merkmale). Das gilt nur „zum Nachteil eines Beschuldigten“ (Eingabe ‚zum Nachteil des Beschuldigten‘): Wird die Aussage nicht zu seinem Nachteil verwendet, sagt der Satz nichts (`nichtGeregelt`, keine Aussage über die Verwendung zugunsten des Beschuldigten). Das Verbot gilt nicht gegen eine Person, die im Zusammenhang mit einer Vernehmung einer Rechtsverletzung beschuldigt ist (`nichtGeregelt`). Sonst `nichtGeregelt`; offene Wertungen bleiben `offen` (feststehend `ja` schlägt `offen`).
    * @key p166/abs1/satz1
    * @key p166/abs1/z1
    * @key p166/abs1/z2 -/
def verwendungDerAussage (zumNachteilDesBeschuldigten gegenPersonDieDerRechtsverletzungBeschuldigtIst : Bool) (folter unerlaubteEinwirkungOderUnzulaessigeMethode verletztFundamentaleVerfahrensgrundsaetze ausschlussUnerlaesslichZurWiedergutmachung : Wertung) : Ausgang :=
  if !zumNachteilDesBeschuldigten || gegenPersonDieDerRechtsverletzungBeschuldigtIst then .nichtGeregelt
  else AustrianLawLean.StPO.AntragEinstellung.vonWertungVerbot
    (Wertung.oder folter (Wertung.und unerlaubteEinwirkungOderUnzulaessigeMethode (Wertung.und verletztFundamentaleVerfahrensgrundsaetze ausschlussUnerlaesslichZurWiedergutmachung)))

/-- § 166 Abs 2: Aussagen, die auf die in Abs 1 beschriebene Art und Weise zustande gekommen sind oder gewonnen wurden, sind nichtig (`besteht`, wenn das Beweisverbot nach Abs 1 `ausgeschlossen` ist); sonst `nichtGeregelt`; ist das Verbot `offen`, bleibt das Ergebnis `offen`.
    * @key p166/abs2 -/
def nichtigkeitDerAussage (verwendungNachAbs1 : Ausgang) : Ausgang :=
  match verwendungNachAbs1 with
  | .ausgeschlossen => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Die Art des Vernehmungsfehlers (RS0128604): Befragung von Verdächtigen als Zeugen statt als Beschuldigte, unerlaubte Einwirkung oder anderer Fehler. -/
inductive Vernehmungsfehler where
  | zeugeStattBeschuldigterVernommen
  | unerlaubteEinwirkung
  | anderer
  deriving DecidableEq, Repr

/-- RS0128604 (zu § 166 Abs 1 Z 2): Das Vorbringen, Zeugen seien bei der ersten Befragung bereits verdächtig gewesen und hätten als Beschuldigte unter Belehrung über ihr Aussageverweigerungsrecht vernommen werden müssen, spricht keinen schweren Vernehmungsfehler an, der ein Beweisverbot bewirkt (`nichtGeregelt`); für unerlaubte Einwirkung und andere Fehler ist das Verbot nach `verwendungDerAussage` zu rechnen (hier `offen`, weil weitere Eingaben nötig sind).
    * Rechtsprechung zu § 166 Abs 1 Z 2 (RS0128604). -/
def begruendetBeweisverbot : Vernehmungsfehler → Ausgang
  | .zeugeStattBeschuldigterVernommen => .nichtGeregelt
  | .unerlaubteEinwirkung | .anderer => .offen

/-- RS0130052 (zu § 166): Nach österreichischem Recht besteht keine Fernwirkung von Beweisverwertungsverboten in der Hinsicht, dass Beweismittel, die auf Grund unverwertbaren Beweismaterials aufgefunden wurden, ihrerseits aus diesem Grund „jedenfalls“ unverwertbar wären. Der Rechtssatz schließt nur die automatische Unverwertbarkeit aus dem Auffinden aus (`ausgeschlossen`: kein Verbot allein aus diesem Grund); ‚jedenfalls‘ lässt Ausnahmen oder andere Gründe der Unverwertbarkeit offen (Eingabe ‚Ausnahme oder anderer Grund der Unverwertbarkeit‘, Lesart wie bei `nachteilAusVerteidigungsverhalten`): Liegt einer vor, sagt der Rechtssatz nichts (`nichtGeregelt`; offen bleibt `offen`). Wurde das Beweismittel nicht auf Grund unverwertbaren Materials aufgefunden, stellt sich die Frage nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 166 (RS0130052). -/
def fernwirkungDesBeweisverbots (aufGrundUnverwertbarenBeweismaterialsAufgefunden : Bool) (ausnahmeOderAndererGrundDerUnverwertbarkeit : Wertung) : Ausgang :=
  if aufGrundUnverwertbarenBeweismaterialsAufgefunden then
    (match ausnahmeOderAndererGrundDerUnverwertbarkeit with
     | .nein => .ausgeschlossen
     | .ja => .nichtGeregelt
     | .offen => .offen)
  else .nichtGeregelt

/-! ## Sätze -/

/-- Beispiele zu § 164 Abs 1: Prüfung der Übersetzungshilfe, Mitteilung der Tat, Informationsgegenstände (die Beratung entfällt, soweit der Kontakt beschränkbar ist), Hinweis auf die Verwendung. -/
theorem information_beispiele_164 :
    uebersetzungshilfePruefen true = .besteht ∧ uebersetzungshilfePruefen false = .nichtGeregelt ∧ tatverdachtMitzuteilen true = .besteht ∧ tatverdachtMitzuteilen false = .nichtGeregelt ∧
    informationErforderlich .verteidigerBeiziehung false = .besteht ∧ informationErforderlich .aeusserungFreiheit true = .besteht ∧
    informationErforderlich .beratungMitVerteidiger false = .besteht ∧ informationErforderlich .beratungMitVerteidiger true = .nichtGeregelt ∧
    informationErforderlich .anderes false = .nichtGeregelt ∧ hinweisAufVerwendung true = .besteht ∧ hinweisAufVerwendung false = .nichtGeregelt := by
  decide

/-- Brücke zu § 56 (`Uebersetzungshilfe.dolmetschRecht`): Die Prüfung der Übersetzungshilfe nach § 164 Abs 1 Satz 1 hat das Ergebnis, dass das Dolmetschrecht besteht, wenn der Beschuldigte die Verfahrenssprache nicht spricht oder nicht versteht. -/
theorem uebersetzung_wie_56 :
    uebersetzungshilfePruefen true = .besteht ∧ AustrianLawLean.StPO.Uebersetzungshilfe.dolmetschRecht false true = .besteht ∧
    AustrianLawLean.StPO.Uebersetzungshilfe.dolmetschRecht true true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 164 Abs 2: Recht auf Verteidiger, Aufschub, Handlungen des Verteidigers, Absehen nur bei unbedingter Erforderlichkeit, Zustellung, Aufnahme. -/
theorem verteidiger_beispiele :
    verteidigerBeiziehbar true = .besteht ∧ verteidigerBeiziehbar false = .nichtGeregelt ∧
    vernehmungAufzuschieben true false = .besteht ∧ vernehmungAufzuschieben true true = .nichtGeregelt ∧ vernehmungAufzuschieben false false = .nichtGeregelt ∧
    verteidigerDarf .beteiligungWaehrendDerVernehmung = .ausgeschlossen ∧ verteidigerDarf .beratungUeberEinzelneFrage = .ausgeschlossen ∧
    verteidigerDarf .frageNachAbschlussOderAbschnitt = .besteht ∧ verteidigerDarf .erklaerungNachAbschlussOderAbschnitt = .besteht ∧
    absehenVonVerteidiger .nein = .ausgeschlossen ∧ absehenVonVerteidiger .ja = .nichtGeregelt ∧ absehenVonVerteidiger .offen = .offen ∧
    zustellungDerBegruendung true = .besteht ∧ zustellungDerBegruendung false = .nichtGeregelt ∧
    aufnahmeNachMoeglichkeit true true = .besteht ∧ aufnahmeNachMoeglichkeit true false = .nichtGeregelt ∧ aufnahmeNachMoeglichkeit false true = .nichtGeregelt := by
  decide

/-- Beispiele zur 24-Stunden-Frist (§ 164 Abs 2 Satz 6): Beschränkung am Montag, dem 14. Dezember 2026, um 10:00 Uhr; die Begründung ist bis Dienstag, 15. Dezember 2026, 10:00 Uhr rechtzeitig, eine Minute später nicht. Beschränkung am Freitag, dem 11. Dezember 2026, um 10:00 Uhr: Das rechnerische Ende ist Samstag, 12. Dezember, 10:00 Uhr (`ja` bis dahin), danach bis zum Ende des nächsten Werktags `offen` (Lesart der Verschiebung nach § 84 Abs 1 Z 5), danach `nein`. -/
theorem frist_24_stunden_beispiele :
    zustellungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 0) = .ja ∧
    zustellungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 1) = .nein ∧
    zustellungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 0) = .ja ∧
    zustellungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 1) = .offen ∧
    zustellungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) = .nein := by
  decide +kernel

/-- Brücke zu § 97 Abs 1 Satz 1 (`Protokollierung.aufnahmeZulaessig`): Die Aufnahme nach § 164 Abs 2 Satz 6 ist nach § 97 zulässig, wenn der Beschuldigte ausdrücklich informiert wurde und zur Gänze aufgenommen wird. -/
theorem aufnahme_wie_97 :
    aufnahmeNachMoeglichkeit true true = .besteht ∧ AustrianLawLean.StPO.Protokollierung.aufnahmeZulaessig .ja .ja = .besteht ∧
    AustrianLawLean.StPO.Protokollierung.aufnahmeZulaessig .ja .nein = .ausgeschlossen := by
  decide

/-- Brücke zu § 59 Abs 2 Satz 2 (`Rechte.begruendungRechtzeitig`): Die 24 Stunden sind in beiden Normen dieselbe Frist. Liegt der Eingang genau n Stunden nach der Beschränkung, so ist die Stundenzahl-Probe `Rechte.begruendungRechtzeitig` genau dann wahr, wenn die Fristrechnung über § 84 (`zustellungRechtzeitig`, `Fristberechnung84.stundenfristRechtzeitig`) `ja` ergibt. Die Frist wird damit nur einmal gerechnet (über § 84); `Rechte.begruendungRechtzeitig` prüft dieselbe Frist nur als Stundenzahl. -/
theorem frist_24_wie_59_abs2 (k : Fristkalender) (beginn eingang : Zeitpunkt) (n : Nat) (h : eingang.minuten = beginn.minuten + n * 60) :
    AustrianLawLean.StPO.Rechte.begruendungRechtzeitig n = true ↔ zustellungRechtzeitig k beginn eingang = Wertung.ja := by
  unfold zustellungRechtzeitig AustrianLawLean.StPO.Fristberechnung84.stundenfristRechtzeitig AustrianLawLean.StPO.Rechte.begruendungRechtzeitig
  unfold AustrianLawLean.StPO.Fristberechnung84.stundenfristEndeMinuten
  constructor
  · intro hr
    have h1 : n ≤ 24 := by simpa using hr
    have h2 : eingang.minuten ≤ beginn.minuten + 60 * 24 := by omega
    simp [h2]
  · intro hj
    by_cases hc : eingang.minuten ≤ beginn.minuten + 60 * 24
    · have : n ≤ 24 := by omega
      simpa using this
    · simp only [hc, ite_false] at hj
      split at hj <;> simp at hj

/-- Beispiele zu § 164 Abs 3: Befragung zur Person, Gelegenheit zur Darstellung, schriftliche Ergänzung. -/
theorem ablauf_beispiele_164 :
    persoenlicheVerhaeltnisseBefragen true = .besteht ∧ persoenlicheVerhaeltnisseBefragen false = .nichtGeregelt ∧
    gelegenheitZurDarstellung true = .besteht ∧ gelegenheitZurDarstellung false = .nichtGeregelt ∧
    schriftlicheErgaenzungZuGestatten .ja = .besteht ∧ schriftlicheErgaenzungZuGestatten .nein = .nichtGeregelt ∧ schriftlicheErgaenzungZuGestatten .offen = .offen := by
  decide

/-- Beispiele zu § 164 Abs 4: Unzulässige Mittel, Beeinträchtigungen, Fragemängel, Vorhaltfragen, Fragen, die Nichtzugestandenes als zugestanden behandeln. -/
theorem fragen_beispiele_164 :
    einwirkungMittel .versprechung true = .ausgeschlossen ∧ einwirkungMittel .vorspiegelung true = .ausgeschlossen ∧ einwirkungMittel .drohung true = .ausgeschlossen ∧
    einwirkungMittel .zwangsmittel true = .ausgeschlossen ∧ einwirkungMittel .drohung false = .nichtGeregelt ∧ einwirkungMittel .anderes true = .nichtGeregelt ∧
    beeintraechtigungVerboten .freiheitDerWillensentschliessung true = .ausgeschlossen ∧ beeintraechtigungVerboten .freiheitDerWillensbetaetigung true = .ausgeschlossen ∧
    beeintraechtigungVerboten .erinnerungsvermoegen true = .ausgeschlossen ∧ beeintraechtigungVerboten .einsichtsfaehigkeit true = .ausgeschlossen ∧
    beeintraechtigungVerboten .eingriffInDieKoerperlicheIntegritaet true = .ausgeschlossen ∧ beeintraechtigungVerboten .erinnerungsvermoegen false = .nichtGeregelt ∧
    beeintraechtigungVerboten .anderes true = .nichtGeregelt ∧
    fragemaengel true false false false = [] ∧ fragemaengel false false false false = [.nichtDeutlichUndKlar] ∧ fragemaengel true true false false = [.unbestimmt] ∧
    fragemaengel true false true false = [.mehrdeutig] ∧ fragemaengel true false false true = [.verfaenglich] ∧
    fragemaengel false true true true = [.nichtDeutlichUndKlar, .unbestimmt, .mehrdeutig, .verfaenglich] ∧
    vorhaltFrageNachAbs4 .nein = .ausgeschlossen ∧ vorhaltFrageNachAbs4 .ja = .nichtGeregelt ∧ vorhaltFrageNachAbs4 .offen = .offen ∧
    frageAlsZugestandenBehandelt true = .ausgeschlossen ∧ frageAlsZugestandenBehandelt false = .nichtGeregelt := by
  decide

/-- Brücke zu § 161 Abs 3 Satz 1 (`ZeugenvernehmungDurchfuehrung.vorhaltFrageZulaessig`): Für den Beschuldigten und den Zeugen gilt dieselbe Regel für Vorhaltfragen (RS0124026). -/
theorem vorhalt_wie_161_abs3 (w : Wertung) :
    vorhaltFrageNachAbs4 w = AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.vorhaltFrageZulaessig w := rfl

/-- Beispiele zur Rechtsprechung zu § 164: Kein Nachteil aus dem Verteidigungsverhalten (prinzipiell), Adressaten, Vernehmung durch Rechtspraktikanten, erneute Belehrung beim Befund. -/
theorem rechtsprechung_164_beispiele :
    nachteilAusVerteidigungsverhalten .nein = .ausgeschlossen ∧ nachteilAusVerteidigungsverhalten .ja = .nichtGeregelt ∧ nachteilAusVerteidigungsverhalten .offen = .offen ∧
    bindungAnDieBestimmungen .strafverfolgungsorgan = .besteht ∧ bindungAnDieBestimmungen .eigenmaechtigePrivatperson = .ausgeschlossen ∧
    vernehmungImSinnDerParagraphen164Und165 true false = .ausgeschlossen ∧ vernehmungImSinnDerParagraphen164Und165 true true = .nichtGeregelt ∧
    vernehmungImSinnDerParagraphen164Und165 false false = .nichtGeregelt ∧
    neueBelehrungBeiSachverstaendigenbefund true = .ausgeschlossen ∧ neueBelehrungBeiSachverstaendigenbefund false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 166 Abs 1: Folter genügt allein; die unerlaubte Einwirkung braucht alle drei Merkmale; ohne Verwendung zum Nachteil des Beschuldigten sagt der Satz nichts; die Person, die der Rechtsverletzung beschuldigt ist, ist ausgenommen; offene Wertungen bleiben offen (feststehend `ja` schlägt `offen`). -/
theorem beweisverbot_beispiele :
    verwendungDerAussage true false .ja .nein .nein .nein = .ausgeschlossen ∧ verwendungDerAussage true false .nein .ja .ja .ja = .ausgeschlossen ∧
    verwendungDerAussage true false .nein .ja .ja .nein = .nichtGeregelt ∧ verwendungDerAussage true false .nein .ja .nein .ja = .nichtGeregelt ∧
    verwendungDerAussage true false .nein .nein .ja .ja = .nichtGeregelt ∧ verwendungDerAussage true true .ja .ja .ja .ja = .nichtGeregelt ∧
    verwendungDerAussage true false .nein .ja .ja .offen = .offen ∧ verwendungDerAussage true false .ja .offen .offen .offen = .ausgeschlossen ∧
    verwendungDerAussage false false .ja .ja .ja .ja = .nichtGeregelt ∧ verwendungDerAussage false false .ja .nein .nein .nein = .nichtGeregelt := by
  decide

/-- Beispiele zu § 166 Abs 2 und RS0128604: Nichtigkeit folgt dem Beweisverbot; Zeugen statt Beschuldigter allein begründen es nicht. -/
theorem nichtigkeit_beispiele_164 :
    nichtigkeitDerAussage (verwendungDerAussage true false .ja .nein .nein .nein) = .besteht ∧ nichtigkeitDerAussage (verwendungDerAussage true false .nein .nein .nein .nein) = .nichtGeregelt ∧
    nichtigkeitDerAussage (verwendungDerAussage true false .nein .ja .ja .offen) = .offen ∧
    begruendetBeweisverbot .zeugeStattBeschuldigterVernommen = .nichtGeregelt ∧ begruendetBeweisverbot .unerlaubteEinwirkung = .offen ∧ begruendetBeweisverbot .anderer = .offen := by
  decide

/-- RS0130052: Das Auffinden auf Grund unverwertbaren Materials macht ein Beweismittel allein nicht unverwertbar; liegt eine Ausnahme oder ein anderer Grund vor, sagt der Rechtssatz nichts; ohne Auffinden stellt sich die Frage nicht. -/
theorem fernwirkung_beispiele :
    fernwirkungDesBeweisverbots true .nein = .ausgeschlossen ∧ fernwirkungDesBeweisverbots true .ja = .nichtGeregelt ∧
    fernwirkungDesBeweisverbots true .offen = .offen ∧ fernwirkungDesBeweisverbots false .nein = .nichtGeregelt := by decide

end AustrianLawLean.StPO.VernehmungBeschuldigter
