import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.HaftHoechstdauer
import AustrianLawLean.StPO.HausarrestBewaehrungshilfe
import AustrianLawLean.StPO.FestnahmeAnordnungDurchfuehrung
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Haftverhandlung und Aufhebung der Untersuchungshaft (§§ 176, 177 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 176 (`NOR40281255`), § 177 (`NOR40181048`).

Das Modul rechnet, **wann das Gericht von Amts wegen eine Haftverhandlung anzuberaumen hat** (§ 176 Abs 1; die Frist „vor Ablauf der Haftfrist“ mit `StPO.HaftHoechstdauer.haftfristEnde`), **wer teilnimmt, wer vorzuführen und zu vertreten ist** (Abs 2 und 3),
**wie die Verhandlung abläuft** (Abs 4) und **wie lange die Beschwerde möglich ist** (§ 176 Abs 5, § 177 Abs 4 Satz 3: drei Tage). Von § 177 rechnet es die **Pflicht, auf möglichst kurze Haft hinzuwirken**
(Abs 1), die **Freilassung, sobald die Voraussetzungen wegfallen oder die Dauer unverhältnismäßig wäre** (Abs 2), die **Aufhebung auf Antrag der Staatsanwaltschaft** (Abs 3 und 4) und die **Verständigung des Opfers bei der Freilassung** (Abs 5, mit
`StPO.FestnahmeAnordnungDurchfuehrung.opferZuVerstaendigen`). Die Voraussetzungen der Untersuchungshaft (§ 173) und die Haftfristen (§ 175) rechnet `StPO.Haft`; die Höchstdauer (§ 178) `StPO.HaftHoechstdauer`; den Hausarrest (§ 173a) `StPO.HausarrestBewaehrungshilfe`.

Zitate:
* **§ 176 StPO:**
  * § 176 Abs 1 Satz 1: „Eine Haftverhandlung hat das Gericht von Amts wegen anzuberaumen:“
  * § 176 Abs 1 Z 1: „vor Ablauf der Haftfrist,“
  * § 176 Abs 1 Z 2: „ohne Verzug, wenn der Beschuldigte seine Freilassung beantragt und sich die Staatsanwaltschaft dagegen ausspricht oder die Anordnung des Hausarrests (§ 173a) beantragt wird,“
  * § 176 Abs 1 Z 3: „sofern das Gericht Bedenken gegen die Fortsetzung der Untersuchungshaft hegt.“
  * § 176 Abs 2 Satz 1: „Die Haftverhandlung leitet das Gericht; sie ist nicht öffentlich.“
  * § 176 Abs 2 Satz 2: „Die Staatsanwaltschaft, der Beschuldigte, sein gesetzlicher Vertreter, sein Verteidiger, die Kriminalpolizei, soweit sie darum ersucht hat, und der Bewährungshelfer sind vom Termin zu verständigen.“
  * § 176 Abs 3 Satz 1: „Der Beschuldigte ist zur Verhandlung vorzuführen, es sei denn, dass dies wegen Krankheit nicht möglich ist oder dies wegen seines Zustandes nicht oder nur unter erheblicher Gefährdung seiner Gesundheit möglich ist.“
  * § 176 Abs 3 Satz 2: „Er muss durch einen Verteidiger vertreten sein.“
  * § 176 Abs 3 Satz 3: „Anstelle der Vorführung kann in den in § 174 Abs. 1 geregelten Fällen sowie bei Beschuldigten, die in einer Außenstelle der Justizanstalt des zuständigen Gerichts oder in einer anderen als der Justizanstalt des zuständigen Gerichts (§ 183) angehalten werden, gemäß § 153 Abs. 4 vorgegangen werden.“
  * § 176 Abs 4 Satz 1: „Zunächst trägt die Staatsanwaltschaft ihren Antrag auf Fortsetzung der Untersuchungshaft vor und begründet ihn.“
  * § 176 Abs 4 Satz 2: „Der Beschuldigte, sein gesetzlicher Vertreter und sein Verteidiger haben das Recht zu erwidern.“
  * § 176 Abs 4 Satz 3: „Der Bewährungshelfer kann sich zur Haftfrage äußern.“
  * § 176 Abs 4 Satz 4: „Staatsanwaltschaft und Beschuldigter können ergänzende Feststellungen aus dem Akt begehren.“
  * § 176 Abs 4 Satz 5: „Das Gericht kann von Amts wegen oder auf Anregung Zeugen vernehmen oder andere Beweise aufnehmen, soweit dies für die Beurteilung der Haftfrage erforderlich ist.“
  * § 176 Abs 4 Satz 6: „Dem Beschuldigten oder seinem Verteidiger gebührt das Recht der letzten Äußerung.“
  * § 176 Abs 4 Satz 7: „Sodann entscheidet das Gericht über die Aufhebung oder Fortsetzung der Untersuchungshaft.“
  * § 176 Abs 4 Satz 8: „§ 174 Abs. 3 Z 1 bis 5 und 8 gilt sinngemäß.“
  * § 176 Abs 5: „Eine Beschwerde gegen einen Beschluss nach Abs. 4 ist binnen drei Tagen nach Verkündung des Beschlusses einzubringen; § 174 Abs. 4 zweiter Satz ist anzuwenden.“
* **§ 177 StPO:**
  * § 177 Abs 1 Satz 1: „Sämtliche am Strafverfahren beteiligten Behörden sind verpflichtet, darauf hinzuwirken, dass die Haft so kurz wie möglich dauere.“
  * § 177 Abs 1 Satz 2: „Die Ermittlungen sind von Staatsanwaltschaft und Kriminalpolizei mit Nachdruck und unter besonderer Beschleunigung zu führen.“
  * § 177 Abs 2: „Der Beschuldigte ist sogleich freizulassen und gelindere Mittel sind aufzuheben, sobald die Voraussetzungen der Anhaltung, der Untersuchungshaft oder der Anwendung gelinderer Mittel nicht mehr vorliegen oder ihre Dauer unverhältnismäßig wäre.“
  * § 177 Abs 3: „Ist die Staatsanwaltschaft der Ansicht, dass die Untersuchungshaft aufzuheben sei, so beantragt sie dies beim Gericht, das den Beschuldigten sogleich freizulassen hat.“
  * § 177 Abs 4 Satz 1: „Ist die Staatsanwaltschaft der Ansicht, dass die Aufhebung gelinderer Mittel zu verfügen sei, so beantragt sie dies beim Gericht, das daraufhin entsprechend zu verfügen hat.“
  * § 177 Abs 4 Satz 2: „Beantragt die Staatsanwaltschaft eine Änderung oder der Beschuldigte eine Aufhebung oder Änderung gelinderer Mittel und spricht sich die Staatsanwaltschaft dagegen aus, so hat das Gericht zu entscheiden.“
  * § 177 Abs 4 Satz 3: „Eine Beschwerde gegen diesen Beschluss ist binnen drei Tagen ab seiner Bekanntmachung einzubringen.“
  * § 177 Abs 5: „Wird der Beschuldigte freigelassen, so hat das Gericht nach § 172 Abs. 4 erster und zweiter Satz vorzugehen und auch die Kriminalpolizei von diesen Verständigungen zu informieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 176: 19 Treffer (10 gelesen), § 177: 18 Treffer (10 gelesen). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0125117** (`ECLI:AT:OGH0002:2009:RS0125117`, 15Os110/09d; 2025-09-09; zu § 176 Abs 3 Satz 2): »Die Vertretung durch einen unzuständigen Verteidiger (hier: den früheren Verfahrenshilfeverteidiger anstelle des aktuellen Wahlverteidigers ) ändert nichts daran, dass der Beschuldigte in der Haftverhandlung durch einen Verteidiger vertreten ist (§ 176 Abs 3 zweiter Satz StPO). Nur auf die in § 48 Abs 1 Z 4 erster Satzteil StPO definierte Berechtigung zur Verteidigung, nicht auf den Akt der Bestellung kommt es an, sonst hätte das Gesetz nicht einen unbestimmten Artikel verwendet (vgl RIS-Justiz RS0098186; Ratz, WK-StPO § 281 Rz 146 f).«
  Gerechnet in `vertretungErfuellt`: Es kommt auf die Berechtigung zur Verteidigung an (§ 48 Abs 1 Z 4), nicht auf den Akt der Bestellung.
* **OGH RS0131221** (`ECLI:AT:OGH0002:2017:RS0131221`, 12Os146/16m (12Os147/16h); 2017-01-26; zu § 176 Abs 1 Z 3 mit § 177 Abs 3): »Gemäß § 176 Abs 1 Z 3 StPO hat das Gericht bei Bedenken gegen die Fortsetzung der Untersuchungshaft eine Haftverhandlung anzuberaumen. Eine Enthaftung ohne Haftverhandlung ist nur zulässig, wenn die Staatsanwaltschaft die Aufhebung der Untersuchungshaft beantragt (§ 177 Abs 3 StPO). In allen anderen Fällen darf die Freilassung nur nach Durchführung einer Haftverhandlung erfolgen.«
  Gerechnet in `enthaftungOhneHaftverhandlungZulaessig`: Der Rechtssatz nennt eine notwendige Bedingung (‚nur zulässig, wenn‘): Ohne Antrag der Staatsanwaltschaft auf Aufhebung ist die Enthaftung ohne Haftverhandlung `ausgeschlossen`. Dass mit Antrag die Enthaftung ohne Haftverhandlung zulässig ist (`besteht`), sagt nicht der ‚nur‘-Satz des Rechtssatzes, sondern § 177 Abs 3 (das Gericht hat dann sogleich freizulassen).
* **OGH RS0130186** (`ECLI:AT:OGH0002:2015:RS0130186`, 14Os75/15h (14Os76/15f); 2015-08-04; zu § 176 Abs 4 Satz 1): »Richteramtsanwärter ohne Richteramtsprüfung können in Haftverhandlungen als Vertreter der Staatsanwaltschaft einschreiten und sind dort ermächtigt, die für Verhängung und Fortsetzung der Haft (der vorläufigen Anhaltung) zwingend erforderlichen (§§ 173 Abs 1, 176 Abs 4 StPO) Anträge zu stellen. Dies gilt auch für Rechtspraktikanten, die im Rahmen der Ausbildung zu Tätigkeiten innerhalb der Staatsanwaltschaft heranzuziehen sind. Der in § 5 Abs 2 letzter Satz RechtspraktikantenG enthaltene Verweis auf § 32 Abs 3 StAG bedeutet nämlich nichts anderes, als dass Rechtspraktikanten hinsichtlich der Vertretungsbefugnis vor Gericht Richteramtsanwärtern, die die Richteramtsprüfung noch nicht abgelegt haben, gleichgestellt sind.«
  Gerechnet in `vertreterDerStaatsanwaltschaftBefugt`: Richteramtsanwärter ohne Richteramtsprüfung und Rechtspraktikanten sind befugt; für andere Personen sagt der Rechtssatz nichts.
* **OLG Graz RG0000147** (`ECLI:AT:OLG0639:2017:RG0000147`, 10Bs334/17v; 2017-11-09; zu § 176 Abs 1): »Wurde die Untersuchungshaft unter der auflösenden Bedingung des Erlags einer Sicherheit fortgesetzt, ist über die Frage der Annahme einer vom Angeklagten angebotenen Sicherheit (ohne Durchführung einer Haftverhandlung) mit Beschluss zu entscheiden. Dieser ist mit Beschwerde anfechtbar.«
  Gerechnet in `annahmeDerSicherheitOhneHaftverhandlung` und `annahmeBeschwerdefaehig`.
* **OGH RS0061308** (`ECLI:AT:OGH0002:1994:RS0061308`, 14Os30/94; 2023-04-19; zu § 177 Abs 2): »Bei der Prüfung der Verhältnismäßigkeit der Untersuchungshaft in Bezug auf die zu erwartende (Freiheitsstrafe) Strafe ist die Möglichkeit einer bedingten Entlassung aus der Strafhaft zu berücksichtigen.«
  Gerechnet in `bedingteEntlassungMitrechnen` und `haftdauerUnverhaeltnismaessig` (eine Lesart, siehe Spannungen).
* **OGH RS0123343** (`ECLI:AT:OGH0002:2008:RS0123343`, 15Os27/08x; 2023-04-19; zu § 177 Abs 2): »Bei der Prüfung der Verhältnismäßigkeit der Untersuchungshaft im Vergleich zu der zu erwartenden Strafe ist es im Grundrechtsbeschwerdeverfahren ohne Bedeutung, ob nach der Verurteilung die Möglichkeit einer bedingten Entlassung besteht.«
  Gerechnet in `bedingteEntlassungMitrechnen` (die andere Lesart, im Grundrechtsbeschwerdeverfahren).
* **OLG Graz RG0000188** (`ECLI:AT:OLG0639:2020:RG0000188`, 10Bs338/20m; 2020-11-26; zu § 177 Abs 4 Satz 1): »Die über Antrag der Staatsanwaltschaft vom Gericht vorzunehmende Aufhebung gelinderer Mittel erfolgt in Form einer Verfügung.«
  Gerechnet in `formDerEntscheidung`.
* **OLG Graz RG0000134** (`ECLI:AT:OLG0639:2017:RG0000134`, 9Bs111/17t; 2017-04-06; zu § 177 Abs 1 (mit § 9 Abs 2)): »Wird ein auf die Verletzung des besonderen Beschleunigungsgebots in Haftsachen (§§ 9 Abs 2, 177 Abs 1 StPO) gestützter Antrag auf Enthaftung erhoben, so kann die Verletzung des Beschleunigungsgebots nicht parallel im Wege eines Einspruchs wegen Rechtsverletzung gemäß § 106 Abs 1 StPO geltend gemacht werden.«
  Gerechnet in `einspruchNebenEnthaftungsantrag`.
* **OGH RS0124006** (`ECLI:AT:OGH0002:2008:RS0124006`, 14Os108/08a; 2026-04-07; zu § 177 Abs 1 Satz 2): »so kann nicht zweifelhaft sein, dass diese Pflicht per analogiam auch bezüglich der in Haftsachen ergehenden gerichtlichen Entscheidungen besteht, weil sonst das Beschleunigungsgebot in Haftsachen, das wegen seiner grundrechtlichen Bedeutung gleich zweimal als subjektives Recht des Beschuldigten (§ 48 Abs 2 StPO) ausdrücklich im neuen Gesetz hervorgestrichen wird, weitgehend der gerichtlichen Kontrolle entzogen würde und gegenüber dem alten Recht eine vom Gesetzgeber keinesfalls beabsichtigte, nicht hinnehmbare Lücke im (Grund-)Rechtsschutz entstünde. Dem Gericht ist mithin die Anordnung konkreter verfahrensbeschleunigender Maßnahmen keineswegs untersagt«
  Gerechnet in `staatsanwaltschaftBefolgtHaftentscheidung` und `gerichtlicheBeschleunigungsanordnung`.

Gelesen und nicht übernommen:
* RS0120790 (OGH): Prüfungsmaßstab des OGH in der Grundrechtsbeschwerde (zwei Schritte, Vertretbarkeit; nennt § 180 Abs 1 und § 193 Abs 1 in der früheren Zählung); Maßstab des Rechtsmittelgerichts, keine Rechenregel für die Haftverhandlung.
* RS0124552 (OGH): Die Haftverhandlung 14 Tage nach dem Enthaftungsantrag erfolgte unter den genannten Umständen (Übermittlung, Stellungnahme und Ausschreibung binnen vier Tagen, zwei Wochenenden und Weihnachtsfeiertage) ‚ohne Verzug‘. Einzelfallwertung des unbestimmten Rechtsbegriffs ‚ohne Verzug‘ (Z 2); das Modell führt ‚ohne Verzug‘ als Terminvorgabe, nicht als Tageszahl.
* RS0061004, RS0111222, RS0106274 (OGH): Gegenstand und Voraussetzungen der Grundrechtsbeschwerde (richterlicher Hoheitsakt, effektive Verletzung, nicht vollzogener Haftbefehl); gehören zum Grundrechtsbeschwerdegesetz.
* RS0132992 (OGH): Entscheidungsbefugnis des Oberlandesgerichts bei erfolgreicher Beschwerde der Staatsanwaltschaft gegen die Enthaftung (aufheben und zurückverweisen); gehört zur Beschwerdeentscheidung (§ 89) und ist nicht modelliert.
* RS0125694 (OGH): Aufklärungsverlangen des Oberlandesgerichts nach § 89 Abs 5 ist keine Säumigkeit; betrifft die Beschwerdeentscheidung, nicht § 177.
* RS0097928 (OGH): zum Beschleunigungsgebot in der früheren Zählung (§ 193 Abs 1 und 4 alt); der Verweis auf den Haftverlängerungsantrag gehört zur Höchstdauer (`StPO.HaftHoechstdauer`).

## Spannungen

**Grenze zu `StPO.Haft` (Folgearbeit):** § 175 Abs 4 StPO (Verzicht des Beschuldigten durch seinen Verteidiger auf eine bevorstehende Haftverhandlung; der Beschluss über Aufhebung oder Fortsetzung kann dann ohne mündliche Verhandlung schriftlich ergehen) ist in `StPO.Haft` nicht gerechnet. Er berührt `haftverhandlungAnzuberaumen`: Die Pflicht des Gerichts, vor Ablauf der Haftfrist eine Haftverhandlung anzuberaumen (Z 1), kann bei einem Verzicht entfallen; das Modell rechnet die Pflicht ohne diese Ausnahme. Nach einem Verzicht ist das Ergebnis `besteht` also zu weit. Ebenso nicht gerechnet: § 174 Abs 3 Z 6 und 7 (siehe `gilt174Abs3SinngemaessFuer`). § 175 Abs 3 (Verlegung auf einen der drei folgenden Arbeitstage) rechnet `haftverhandlungRechtzeitig` mit `Haft.verlegbar`.

* **Bedingte Entlassung bei der Verhältnismäßigkeit (Art: Einschränkung):** RS0061308 (OGH): Bei der Prüfung der Verhältnismäßigkeit der Untersuchungshaft in Bezug auf die zu erwartende Strafe ist die Möglichkeit einer bedingten Entlassung zu berücksichtigen. RS0123343 (OGH): Im Grundrechtsbeschwerdeverfahren ist es dafür ohne Bedeutung, ob nach der Verurteilung die Möglichkeit einer bedingten Entlassung besteht. Das Modell hält beide Lesarten offen (`bedingteEntlassungMitrechnen` führt je Prüfungsrahmen die Lesart; `haftdauerUnverhaeltnismaessig` nimmt sie als Wertung entgegen): Mit der Entlassung gerechnet kann dieselbe Haftdauer unverhältnismäßig sein, ohne sie bleibt es offen (`lesarten_bedingte_entlassung`). Dass RS0123343 nur den Prüfungsrahmen der Grundrechtsbeschwerde nennt und RS0061308 allgemein spricht, ändert nichts an der Spannung im Wortlaut.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Ohne Verzug‘ (§ 176 Abs 1 Z 2):** Terminvorgabe ohne Tageszahl; sie ist nicht gerechnet.
* **‚Vor Ablauf der Haftfrist‘ (§ 176 Abs 1 Z 1):** Das Modell rechnet den letzten Tag der Haftfrist als noch rechtzeitig (`Ende.rechtzeitig`, gleiches Ende wie bei `StPO.HaftHoechstdauer.haftfristEnde`).
* **‚Soweit er nicht … nicht möglich ist‘ (§ 176 Abs 3 Satz 1):** Die Vorführung ist Pflicht; die Ausnahmen (Krankheit, Zustand, erhebliche Gefährdung der Gesundheit) sind Wertungen und führen nicht zum Verbot (`nichtGeregelt`).
* **‚Kann‘ (§ 176 Abs 4 Satz 3 und 5, Abs 3 Satz 3):** Befugnisse; ohne die Voraussetzung `nichtGeregelt`.
* **‚Gebührt das Recht der letzten Äußerung‘ (Abs 4 Satz 6):** Das Recht steht dem Beschuldigten oder seinem Verteidiger zu; wer es ausübt, wird nicht gerechnet.
* **‚Soweit erforderlich‘ (Abs 4 Satz 5):** Die Erforderlichkeit der Beweisaufnahme ist eine Wertung (Eingabe).
* **‚Unverhältnismäßig‘ (§ 177 Abs 2):** Wertung. Das Modell kennt nur den sicheren Fall (Haftdauer länger als die zu erwartende Strafe, `ja`), sonst bleibt es offen.
* **‚Gebührt‘ und ‚hat zu entscheiden‘ (§ 177 Abs 4 Satz 2):** Der Wortlaut nennt als Antragsteller den Beschuldigten und die Staatsanwaltschaft; ‚spricht sich die Staatsanwaltschaft dagegen aus‘ ist nur für den Antrag des Beschuldigten sinnvoll; das Modell verlangt Antrag und Widerspruch als Eingaben.

## Befunde

* **Anberaumung (`haftverhandlung_anberaumung_beispiele`, `haftverhandlung_bruecke_hausarrest`):** Haftfrist, Freilassungsantrag mit Widerspruch der Staatsanwaltschaft oder Hausarrestantrag (Brücke zu `HausarrestBewaehrungshilfe`) und Bedenken des Gerichts; Terminvorgabe ‚vor Ablauf der Haftfrist‘ (auch mit Verlegung nach § 175 Abs 3) und ‚ohne Verzug‘; ohne die Ausnahme des Verzichts nach § 175 Abs 4 (siehe Spannungen).
* **Ablauf und Beteiligte (`haftverhandlung_ablauf_beispiele`, `haftverhandlung_beteiligte_beispiele`):** Die Staatsanwaltschaft trägt zuerst vor; das Gericht entscheidet zuletzt, nach der letzten Äußerung; Verständigung der Beteiligten; Vertretung durch einen zur Verteidigung Berechtigten (RS0125117).
* **Inhalt des Beschlusses (`haftbeschluss_inhalt_beispiele`):** Abs 4 Satz 8 verweist auf § 174 Abs 3 Z 1 bis 5 und 8; die Z 6 und 7 gelten nicht.
* **Beschwerde (`beschwerdefrist_haft_beispiele`):** Drei Tage statt 14 (`Beschluesse.beschwerdefristEnde`).
* **Aufhebung (`freilassung_177_beispiele`, `aufhebung_gelindere_mittel_beispiele`, `freilassung_verstaendigung_beispiele`):** Freilassung bei Wegfall der Voraussetzungen oder unverhältnismäßiger Dauer; auf Antrag der Staatsanwaltschaft sogleich; gelindere Mittel auf Antrag der Staatsanwaltschaft durch Verfügung (RG0000188); Verständigung des Opfers und Information der Kriminalpolizei.

**Annahmen:** Alle Wertungen sind Eingaben. Der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 100 Mutanten, 95 gültig, 93 getötet, 2 überlebt, 5 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig) und die beiden Zahlenargumente von `fristende` (die Addition ist vertauschbar). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten, oder ihre einzigen gültigen Mutanten sind gleichwertig): `haftbeschluss_inhalt_beispiele`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Dauer ‚ohne Verzug‘, die einzelnen Zeugenvernehmungen und Beweise der Haftverhandlung (Abs 4 Satz 5), das Vorgehen nach § 153 Abs 4 im Einzelnen (Abs 3 Satz 3) und § 174 Abs 3 Z 6 und 7.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 176, 177 StPO, OGH RS0125117, RS0131221, RS0130186, RS0061308, RS0123343, RS0124006, OLG Graz RG0000147, RG0000188, RG0000134 | `haftverhandlung_anberaumung_beispiele`, `haftverhandlung_bruecke_hausarrest`, `haftverhandlung_ablauf_beispiele`, `haftverhandlung_beteiligte_beispiele`, `haftbeschluss_inhalt_beispiele`, `beschwerdefrist_haft_beispiele`, `freilassung_177_beispiele`, `lesarten_bedingte_entlassung`, `aufhebung_gelindere_mittel_beispiele`, `freilassung_verstaendigung_beispiele`

namespace AustrianLawLean.StPO.Haftverhandlung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende tagesfristRechtzeitig)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 176 Abs 1: Anberaumung -/

/-- Was für den Termin der Haftverhandlung gilt (§ 176 Abs 1): vor Ablauf der Haftfrist (Z 1) und ohne Verzug (Z 2). -/
inductive Terminvorgabe where
  | vorAblaufDerHaftfrist
  | ohneVerzug
  deriving DecidableEq, Repr

/-- § 176 Abs 1: Eine Haftverhandlung hat das Gericht von Amts wegen anzuberaumen: vor Ablauf der Haftfrist (Z 1); ohne Verzug, wenn der Beschuldigte seine Freilassung beantragt und sich die Staatsanwaltschaft dagegen ausspricht oder die Anordnung des Hausarrests beantragt wird (Z 2); sofern das Gericht Bedenken gegen die Fortsetzung der Untersuchungshaft hegt (Z 3). Hinreichend (jede Ziffer für sich): `besteht`, wenn eine Ziffer erfüllt ist; sonst `nichtGeregelt`; bei offener Wertung der Bedenken `offen`. Grenze: Der Verzicht des Beschuldigten auf die Haftverhandlung (§ 175 Abs 4) ist nicht gerechnet (siehe Spannungen im Modulkopf).
    * @key p176/abs1/satz1
    * @key p176/abs1/z1
    * @key p176/abs1/z2
    * @key p176/abs1/z3 -/
def haftverhandlungAnzuberaumen (haftfristLaeuft freilassungBeantragtUndStaWiderspricht hausarrestBeantragt : Bool) (bedenken : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.oder (Wertung.ofBool haftfristLaeuft)
      (Wertung.oder (Wertung.ofBool (freilassungBeantragtUndStaWiderspricht || hausarrestBeantragt)) bedenken))

/-- Die Terminvorgaben des Abs 1: vor Ablauf der Haftfrist (Z 1, wenn eine Haftfrist läuft) und ohne Verzug (Z 2, bei Freilassungsantrag mit Widerspruch oder Hausarrestantrag).
    * @key p176/abs1/z1
    * @key p176/abs1/z2 -/
def terminvorgaben (haftfristLaeuft freilassungBeantragtUndStaWiderspricht hausarrestBeantragt : Bool) : List Terminvorgabe :=
  (if haftfristLaeuft then [Terminvorgabe.vorAblaufDerHaftfrist] else []) ++
    (if freilassungBeantragtUndStaWiderspricht || hausarrestBeantragt then [Terminvorgabe.ohneVerzug] else [])

/-- § 176 Abs 1 Z 1: Ist die Haftverhandlung an einem bestimmten Tag noch vor Ablauf der Haftfrist? Das Ende steht fest oder ist offen (`StPO.HaftHoechstdauer.haftfristEnde`, Monatsfristen mit und ohne Verschiebung nach § 84 Abs 1 Z 5): `ja` bis zum rechnerischen Ende einschließlich, `nein` danach, dazwischen `offen`.
    * @key p176/abs1/z1 -/
def haftverhandlungVorAblauf (haftfristEnde : Ende) (termin : Tag) : Wertung :=
  haftfristEnde.rechtzeitig termin

/-- § 176 Abs 1 Z 1 mit § 175 Abs 3: Ist die Durchführung der Haftverhandlung vor Ablauf der Haftfrist wegen eines unvorhersehbaren oder unabwendbaren Ereignisses unmöglich, kann sie auf einen der drei dem Fristablauf folgenden Arbeitstage verlegt werden (`Haft.verlegbar`); die Haftfrist verlängert sich entsprechend (die verlängerte Frist rechnet das Modell nicht). Die Haftverhandlung ist rechtzeitig, wenn sie vor Ablauf der Haftfrist liegt (`haftverhandlungVorAblauf`) oder, bei einem solchen Ereignis, auf einen der drei folgenden Arbeitstage verlegt ist (Kleene-„oder“); die Zahl der Arbeitstage nach dem Ablauf ist Eingabe (0, wenn der Termin vor dem Ablauf liegt). Das Ereignis ist eine Tatsache, die der Aufrufer feststellt.
    * @key p176/abs1/z1 -/
def haftverhandlungRechtzeitig (haftfristEnde : Ende) (termin : Tag) (ereignisMachtVerhandlungUnmoeglich : Bool) (arbeitstageNachAblauf : Nat) : Wertung :=
  Wertung.oder (haftverhandlungVorAblauf haftfristEnde termin) (Wertung.ofBool (Haft.verlegbar ereignisMachtVerhandlungUnmoeglich arbeitstageNachAblauf))

/-- Zwei Teile mit verschiedener Grundlage: Ohne Antrag der Staatsanwaltschaft auf Aufhebung ist die Enthaftung ohne Haftverhandlung `ausgeschlossen`; das ist die notwendige Bedingung des Rechtssatzes RS0131221 (OGH: ‚nur zulässig, wenn‘, ‚in allen anderen Fällen‘ nach Durchführung einer Haftverhandlung). Mit diesem Antrag `besteht` die Zulässigkeit; das trägt § 177 Abs 3 (Freilassung sogleich durch das Gericht), nicht der ‚nur‘-Satz des Rechtssatzes, der für sich nur die notwendige Bedingung nennt.
    * @key p176/abs1/z3
    * @key p177/abs3
    * Rechtsprechung zu § 176 Abs 1 Z 3 (RS0131221). -/
def enthaftungOhneHaftverhandlungZulaessig (staatsanwaltschaftBeantragtAufhebung : Bool) : Ausgang :=
  if staatsanwaltschaftBeantragtAufhebung then .besteht else .ausgeschlossen

/-- RG0000147 (OLG Graz): Wurde die Untersuchungshaft unter der auflösenden Bedingung des Erlags einer Sicherheit fortgesetzt, ist über die Annahme der vom Angeklagten angebotenen Sicherheit ohne Haftverhandlung zu entscheiden (`ausgeschlossen` ist die Haftverhandlung dafür); sonst `nichtGeregelt`.
    * @key p176/abs1/satz1
    * Rechtsprechung zu § 176 Abs 1 (RG0000147). -/
def annahmeDerSicherheitOhneHaftverhandlung (fortgesetztUnterAufloesenderBedingungDesErlags : Bool) : Ausgang :=
  if fortgesetztUnterAufloesenderBedingungDesErlags then .ausgeschlossen else .nichtGeregelt

/-- RG0000147 (OLG Graz): Der Beschluss über die Annahme der Sicherheit ist mit Beschwerde anfechtbar (`besteht`), wenn die Haft unter der auflösenden Bedingung des Erlags fortgesetzt wurde; sonst `nichtGeregelt`.
    * @key p176/abs1/satz1
    * Rechtsprechung zu § 176 Abs 1 (RG0000147). -/
def annahmeBeschwerdefaehig (fortgesetztUnterAufloesenderBedingungDesErlags : Bool) : Ausgang :=
  if fortgesetztUnterAufloesenderBedingungDesErlags then .besteht else .nichtGeregelt

/-! ## § 176 Abs 2 und 3: Beteiligte, Vorführung, Vertretung -/

/-- Die Beteiligten der Haftverhandlung (§ 176 Abs 2 Satz 2 und Abs 4). -/
inductive Beteiligter where
  | staatsanwaltschaft
  | beschuldigter
  | gesetzlicherVertreter
  | verteidiger
  | kriminalpolizei
  | bewaehrungshelfer
  | andere
  deriving DecidableEq, Repr

/-- § 176 Abs 2 Satz 1: Die Haftverhandlung leitet das Gericht (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p176/abs2/satz1 -/
def haftverhandlungLeitung (s : Stelle) : Ausgang :=
  if s = .gericht then .besteht else .nichtGeregelt

/-- § 176 Abs 2 Satz 1: Die Haftverhandlung ist nicht öffentlich: Ist sie öffentlich, ist das `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p176/abs2/satz1 -/
def oeffentlichkeitZulaessig (oeffentlich : Bool) : Ausgang :=
  if oeffentlich then .ausgeschlossen else .nichtGeregelt

/-- § 176 Abs 2 Satz 2: Vom Termin zu verständigen sind die Staatsanwaltschaft, der Beschuldigte, sein gesetzlicher Vertreter (wenn er einen hat), sein Verteidiger, die Kriminalpolizei, soweit sie darum ersucht hat, und der Bewährungshelfer (wenn einer bestellt ist). `besteht` für die Genannten unter diesen Voraussetzungen; sonst `nichtGeregelt`.
    * @key p176/abs2/satz2 -/
def vomTerminZuVerstaendigen (b : Beteiligter) (vorhanden kriminalpolizeiHatErsucht : Bool) : Ausgang :=
  match b with
  | .staatsanwaltschaft => .besteht
  | .beschuldigter => .besteht
  | .verteidiger => .besteht
  | .gesetzlicherVertreter => if vorhanden then .besteht else .nichtGeregelt
  | .bewaehrungshelfer => if vorhanden then .besteht else .nichtGeregelt
  | .kriminalpolizei => if kriminalpolizeiHatErsucht then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- § 176 Abs 3 Satz 1: Der Beschuldigte ist zur Verhandlung vorzuführen, es sei denn, dass dies wegen Krankheit nicht möglich ist oder wegen seines Zustandes nicht oder nur unter erheblicher Gefährdung seiner Gesundheit möglich ist. Hinreichend: Ist die Vorführung nicht unmöglich (Wertung), besteht die Pflicht; ist sie unmöglich, sagt der Satz nichts (`nichtGeregelt`, kein Verbot).
    * @key p176/abs3/satz1 -/
def vorfuehrungPflicht (vorfuehrungUnmoeglich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht vorfuehrungUnmoeglich)

/-- § 176 Abs 3 Satz 2 mit RS0125117: Der Beschuldigte muss durch einen Verteidiger vertreten sein. Notwendige Bedingung: Ein Verteidiger ist anwesend und zur Verteidigung berechtigt (§ 48 Abs 1 Z 4; auf den Akt der Bestellung kommt es nicht an) ergibt `besteht`; sonst `ausgeschlossen` (Verhandlung ohne Vertretung).
    * @key p176/abs3/satz2
    * Rechtsprechung zu § 176 Abs 3 Satz 2 (RS0125117). -/
def vertretungErfuellt (verteidigerAnwesend zurVerteidigungBerechtigt : Bool) : Ausgang :=
  if verteidigerAnwesend && zurVerteidigungBerechtigt then .besteht else .ausgeschlossen

/-- § 176 Abs 3 Satz 3: Anstelle der Vorführung kann in den in § 174 Abs 1 geregelten Fällen sowie bei Beschuldigten, die in einer Außenstelle oder in einer anderen Justizanstalt (§ 183) angehalten werden, gemäß § 153 Abs 4 (Wort- und Bildübertragung) vorgegangen werden: Befugnis (`besteht`) in diesen Fällen; sonst `nichtGeregelt`.
    * @key p176/abs3/satz3 -/
def uebertragungAnstelleVorfuehrung (fallDes174Abs1 inAussenstelleOderAndererAnstalt : Bool) : Ausgang :=
  if fallDes174Abs1 || inAussenstelleOderAndererAnstalt then .besteht else .nichtGeregelt

/-! ## § 176 Abs 4 und 5: Ablauf, Beschluss, Beschwerde -/

/-- Die Schritte der Haftverhandlung nach Abs 4. -/
inductive Schritt where
  | antragDerStaatsanwaltschaft
  | erwiderung
  | aeusserungDesBewaehrungshelfers
  | ergaenzendeFeststellungen
  | beweisaufnahme
  | letzteAeusserung
  | entscheidung
  deriving DecidableEq, Repr

/-- § 176 Abs 4 Satz 1, 6 und 7: Zunächst trägt die Staatsanwaltschaft ihren Antrag vor (Satz 1); dem Beschuldigten oder seinem Verteidiger gebührt das Recht der letzten Äußerung (Satz 6); sodann entscheidet das Gericht (Satz 7). `besteht`, wenn der erste Schritt vor dem zweiten kommt: der Antrag vor jedem anderen Schritt, alle Schritte vor der Entscheidung, die letzte Äußerung nach allen Schritten außer der Entscheidung; sonst `nichtGeregelt` (der Wortlaut ordnet die übrigen Schritte nicht).
    * @key p176/abs4/satz1
    * @key p176/abs4/satz6
    * @key p176/abs4/satz7 -/
def kommtVor (a b : Schritt) : Ausgang :=
  if a = .antragDerStaatsanwaltschaft && b ≠ .antragDerStaatsanwaltschaft then .besteht
  else if b = .entscheidung && a ≠ .entscheidung then .besteht
  else if b = .letzteAeusserung && a ≠ .letzteAeusserung && a ≠ .entscheidung then .besteht
  else .nichtGeregelt

/-- Wer als Vertreter der Staatsanwaltschaft in der Haftverhandlung einschreiten kann. -/
inductive Vertreterart where
  | staatsanwalt
  | richteramtsanwaerterOhnePruefung
  | rechtspraktikant
  | sonstiger
  deriving DecidableEq, Repr

/-- RS0130186 (OGH): Richteramtsanwärter ohne Richteramtsprüfung und Rechtspraktikanten können in der Haftverhandlung als Vertreter der Staatsanwaltschaft einschreiten und die für Verhängung und Fortsetzung der Haft erforderlichen Anträge (§ 176 Abs 4 Satz 1) stellen (`besteht`, ebenso der Staatsanwalt); für sonstige Personen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p176/abs4/satz1
    * Rechtsprechung zu § 176 Abs 4 Satz 1 (RS0130186). -/
def vertreterDerStaatsanwaltschaftBefugt : Vertreterart → Ausgang
  | .staatsanwalt => .besteht
  | .richteramtsanwaerterOhnePruefung => .besteht
  | .rechtspraktikant => .besteht
  | .sonstiger => .nichtGeregelt

/-- § 176 Abs 4 Satz 2: Der Beschuldigte, sein gesetzlicher Vertreter und sein Verteidiger haben das Recht zu erwidern (`besteht`); für andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p176/abs4/satz2 -/
def rechtAufErwiderung : Beteiligter → Ausgang
  | .beschuldigter => .besteht
  | .gesetzlicherVertreter => .besteht
  | .verteidiger => .besteht
  | _ => .nichtGeregelt

/-- § 176 Abs 4 Satz 3: Der Bewährungshelfer kann sich zur Haftfrage äußern: Befugnis (`besteht`) für den Bewährungshelfer; für andere sagt der Satz nichts.
    * @key p176/abs4/satz3 -/
def aeusserungZurHaftfrage : Beteiligter → Ausgang
  | .bewaehrungshelfer => .besteht
  | _ => .nichtGeregelt

/-- § 176 Abs 4 Satz 4: Staatsanwaltschaft und Beschuldigter können ergänzende Feststellungen aus dem Akt begehren: Befugnis (`besteht`); für andere sagt der Satz nichts.
    * @key p176/abs4/satz4 -/
def begehrenErgaenzenderFeststellungen : Beteiligter → Ausgang
  | .staatsanwaltschaft => .besteht
  | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- § 176 Abs 4 Satz 5: Das Gericht kann von Amts wegen oder auf Anregung Zeugen vernehmen oder andere Beweise aufnehmen, soweit dies für die Beurteilung der Haftfrage erforderlich ist. Hinreichend (Befugnis): bei Erforderlichkeit `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p176/abs4/satz5 -/
def beweisaufnahmeZulaessig (erforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend erforderlich

/-- § 176 Abs 4 Satz 6: Dem Beschuldigten oder seinem Verteidiger gebührt das Recht der letzten Äußerung (`besteht`); für andere sagt der Satz nichts.
    * @key p176/abs4/satz6 -/
def rechtAufLetzteAeusserung : Beteiligter → Ausgang
  | .beschuldigter => .besteht
  | .verteidiger => .besteht
  | _ => .nichtGeregelt

/-- Was ein Beschluss nach § 174 Abs 3 enthält (Z 1 bis 8), soweit hier gerechnet. -/
inductive Beschlussinhalt where
  | namenUndPersonenangaben
  | strafbareHandlung
  | haftgrund
  | bestimmteTatsachen
  | wirksamkeitsmitteilung
  | verstaendigungsmoeglichkeit
  | verteidigerpflichtMitteilung
  | beschwerdeUndEnthaftungsantrag
  deriving DecidableEq, Repr

/-- § 176 Abs 4 Satz 8: § 174 Abs 3 Z 1 bis 5 und 8 gilt sinngemäß: Der Beschluss über die Fortsetzung oder Aufhebung enthält diese Angaben (`besteht`); die Z 6 und 7 (Verständigungsmöglichkeit, Verteidigerpflicht) sind nicht genannt (`nichtGeregelt`, kein ‚nur‘).
    * @key p176/abs4/satz8 -/
def gilt174Abs3SinngemaessFuer : Beschlussinhalt → Ausgang
  | .namenUndPersonenangaben => .besteht
  | .strafbareHandlung => .besteht
  | .haftgrund => .besteht
  | .bestimmteTatsachen => .besteht
  | .wirksamkeitsmitteilung => .besteht
  | .beschwerdeUndEnthaftungsantrag => .besteht
  | .verstaendigungsmoeglichkeit => .nichtGeregelt
  | .verteidigerpflichtMitteilung => .nichtGeregelt

/-- § 176 Abs 5 Satz 1 und § 177 Abs 4 Satz 3: Eine Beschwerde gegen den Beschluss ist binnen drei Tagen nach Verkündung (§ 176 Abs 5) bzw. ab Bekanntmachung (§ 177 Abs 4 Satz 3) einzubringen: Das Ende ist die Tagesfrist von drei Tagen (`Fristberechnung84.fristende`, nach Z 5 verschoben).
    * @key p176/abs5
    * @key p177/abs4/satz3 -/
def haftBeschwerdefristEnde (k : Fristkalender) (verkuendungOderBekanntmachung : Tag) : Tag :=
  fristende k verkuendungOderBekanntmachung 3

/-- § 176 Abs 5 (mit § 174 Abs 4 Satz 2): Ein auf die Beschwerde ergehender Beschluss des Oberlandesgerichts auf Fortsetzung der Untersuchungshaft löst die nächste Haftfrist aus (`Haft.haftfrist`): nach der Zahl der bisherigen Fortsetzungen die Frist der nächsten.
    * @key p176/abs5 -/
def naechsteHaftfristNachBeschwerde (fortsetzungenBisher : Nat) : Haft.Dauer :=
  Haft.haftfrist (fortsetzungenBisher + 1)

/-! ## § 177: Aufhebung -/

/-- § 177 Abs 1 Satz 1: Sämtliche am Strafverfahren beteiligten Behörden sind verpflichtet, darauf hinzuwirken, dass die Haft so kurz wie möglich dauere: Pflicht (`besteht`) einer am Strafverfahren beteiligten Behörde; sonst `nichtGeregelt`.
    * @key p177/abs1/satz1 -/
def hinwirkenAufKurzeHaft (amStrafverfahrenBeteiligteBehoerde : Bool) : Ausgang :=
  if amStrafverfahrenBeteiligteBehoerde then .besteht else .nichtGeregelt

/-- § 177 Abs 1 Satz 2: Die Ermittlungen sind von Staatsanwaltschaft und Kriminalpolizei mit Nachdruck und unter besonderer Beschleunigung zu führen: Pflicht (`besteht`) für Staatsanwaltschaft (auch die Zentrale Staatsanwaltschaft) und Kriminalpolizei in einer Haftsache; sonst `nichtGeregelt`.
    * @key p177/abs1/satz2 -/
def ermittlungenMitNachdruck (s : Stelle) (inHaftsache : Bool) : Ausgang :=
  if inHaftsache && (s = .staatsanwaltschaft || s = .wksta || s = .kriminalpolizei) then .besteht else .nichtGeregelt

/-- RS0124006 (OGH): Die Staatsanwaltschaft hat die in Haftsachen ergehenden gerichtlichen Entscheidungen entsprechend § 107 Abs 4 (per analogiam) durch Herstellung des entsprechenden Rechtszustands zu befolgen (`besteht`); für andere Stellen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p177/abs1/satz2
    * Rechtsprechung zu § 177 Abs 1 (RS0124006). -/
def staatsanwaltschaftBefolgtHaftentscheidung (s : Stelle) (entscheidungInHaftsache : Bool) : Ausgang :=
  if entscheidungInHaftsache && (s = .staatsanwaltschaft || s = .wksta) then .besteht else .nichtGeregelt

/-- RS0124006 (OGH): Dem Gericht ist die Anordnung konkreter verfahrensbeschleunigender Maßnahmen keineswegs untersagt (`besteht` als Zulässigkeit); für andere Stellen sagt der Rechtssatz nichts.
    * @key p177/abs1/satz2
    * Rechtsprechung zu § 177 Abs 1 (RS0124006). -/
def gerichtlicheBeschleunigungsanordnung (s : Stelle) : Ausgang :=
  if s = .gericht then .besteht else .nichtGeregelt

/-- RG0000134 (OLG Graz): Wird ein auf die Verletzung des besonderen Beschleunigungsgebots in Haftsachen gestützter Antrag auf Enthaftung erhoben, so kann die Verletzung nicht parallel durch Einspruch wegen Rechtsverletzung (§ 106 Abs 1) geltend gemacht werden: `ausgeschlossen`; sonst `nichtGeregelt`.
    * @key p177/abs1/satz1
    * Rechtsprechung zu § 177 Abs 1 (RG0000134). -/
def einspruchNebenEnthaftungsantrag (enthaftungsantragAufBeschleunigungsgebotGestuetzt : Bool) : Ausgang :=
  if enthaftungsantragAufBeschleunigungsgebotGestuetzt then .ausgeschlossen else .nichtGeregelt

/-- Der Prüfungsrahmen der Verhältnismäßigkeit der Untersuchungshaft. -/
inductive Pruefungsrahmen where
  | haftentscheidung
  | grundrechtsbeschwerde
  deriving DecidableEq, Repr

/-- Die Lesart zur bedingten Entlassung bei der Verhältnismäßigkeit je Prüfungsrahmen: nach RS0061308 (allgemein, Haftentscheidung) wird die Möglichkeit der bedingten Entlassung berücksichtigt (`ja`), nach RS0123343 im Grundrechtsbeschwerdeverfahren nicht (`nein`). Das Ergebnis dient als Eingabe für `haftdauerUnverhaeltnismaessig`; der Gegensatz bleibt als Spannung stehen.
    * @key p177/abs2
    * Rechtsprechung zu § 177 Abs 2 (RS0061308, RS0123343). -/
def bedingteEntlassungMitrechnen : Pruefungsrahmen → Wertung
  | .haftentscheidung => .ja
  | .grundrechtsbeschwerde => .nein

/-- Die Haftdauer ist unverhältnismäßig (Wertung): Sicher `ja`, wenn die Haft länger dauert als die zu erwartende Strafe, oder, wenn die bedingte Entlassung mitgerechnet wird (Lesart je Prüfungsrahmen, siehe Spannungen), länger als bis zur frühestmöglichen bedingten Entlassung; sonst bleibt es offen (die Verhältnismäßigkeit unterhalb der Strafdauer ist eine Wertung).
    * @key p177/abs2 -/
def haftdauerUnverhaeltnismaessig (mitEntlassung : Wertung) (haftMonate strafMonate fruehesteEntlassungMonate : Nat) : Wertung :=
  if strafMonate < haftMonate then .ja
  else match mitEntlassung with
    | .ja => if fruehesteEntlassungMonate < haftMonate then .ja else .offen
    | _ => .offen

/-- § 177 Abs 2: Der Beschuldigte ist sogleich freizulassen und gelindere Mittel sind aufzuheben, sobald die Voraussetzungen der Anhaltung, der Untersuchungshaft oder der Anwendung gelinderer Mittel nicht mehr vorliegen oder ihre Dauer unverhältnismäßig wäre. Hinreichend: einer der beiden Gründe (Kleene-„oder“) ergibt `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p177/abs2 -/
def freilassungPflicht (voraussetzungenWeggefallen dauerUnverhaeltnismaessig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder voraussetzungenWeggefallen dauerUnverhaeltnismaessig)

/-- § 177 Abs 3: Ist die Staatsanwaltschaft der Ansicht, dass die Untersuchungshaft aufzuheben sei, so beantragt sie dies beim Gericht, das den Beschuldigten sogleich freizulassen hat: Pflicht des Gerichts (`besteht`) mit diesem Antrag; sonst `nichtGeregelt`.
    * @key p177/abs3 -/
def freilassungAufAntragDerStaatsanwaltschaft (antragAufAufhebung : Bool) : Ausgang :=
  if antragAufAufhebung then .besteht else .nichtGeregelt

/-- Die Form der gerichtlichen Entscheidung über gelindere Mittel: Verfügung oder Beschluss. -/
inductive Entscheidungsform where
  | verfuegung
  | beschluss
  deriving DecidableEq, Repr

/-- § 177 Abs 4 Satz 1 mit RG0000134: Ist die Staatsanwaltschaft der Ansicht, dass die Aufhebung gelinderer Mittel zu verfügen sei, so beantragt sie dies, und das Gericht hat daraufhin entsprechend zu verfügen: Pflicht (`besteht`) mit diesem Antrag; sonst `nichtGeregelt`.
    * @key p177/abs4/satz1 -/
def aufhebungGelindererMittelAufAntrag (antragDerStaatsanwaltschaft : Bool) : Ausgang :=
  if antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- RG0000188 (OLG Graz) und § 177 Abs 4 Satz 3: Die über Antrag der Staatsanwaltschaft vorzunehmende Aufhebung gelinderer Mittel erfolgt in Form einer Verfügung; die Entscheidung bei Widerspruch der Staatsanwaltschaft (Satz 2) ergeht mit Beschluss (Satz 3 spricht von ‚diesem Beschluss‘).
    * @key p177/abs4/satz1
    * Rechtsprechung zu § 177 Abs 4 Satz 1 (RG0000188). -/
def formDerEntscheidung (staatsanwaltschaftBeantragtAufhebung : Bool) : Entscheidungsform :=
  if staatsanwaltschaftBeantragtAufhebung then .verfuegung else .beschluss

/-- § 177 Abs 4 Satz 2: Beantragt die Staatsanwaltschaft eine Änderung oder der Beschuldigte eine Aufhebung oder Änderung gelinderer Mittel und spricht sich die Staatsanwaltschaft dagegen aus, so hat das Gericht zu entscheiden: Pflicht (`besteht`) mit Antrag und Widerspruch; sonst `nichtGeregelt`.
    * @key p177/abs4/satz2 -/
def gerichtEntscheidetUeberGelindereMittel (antragGestellt staatsanwaltschaftSprichtDagegen : Bool) : Ausgang :=
  if antragGestellt && staatsanwaltschaftSprichtDagegen then .besteht else .nichtGeregelt

/-- § 177 Abs 5 (erster Teil): Wird der Beschuldigte freigelassen, so hat das Gericht nach § 172 Abs 4 erster und zweiter Satz vorzugehen: Das Opfer ist zu verständigen, soweit es dies beantragt hat, und von Amts wegen bei Opfern nach § 65 Abs 1 Z 1 lit a und besonders schutzbedürftigen Opfern (`FestnahmeAnordnungDurchfuehrung.opferZuVerstaendigen`). Ohne Freilassung `nichtGeregelt`.
    * @key p177/abs5 -/
def opferBeiFreilassung (freigelassen antragGestellt opferNach65Abs1Z1LitA : Bool) (besondersSchutzbeduerftig : Wertung) : Ausgang :=
  if freigelassen then FestnahmeAnordnungDurchfuehrung.opferZuVerstaendigen antragGestellt opferNach65Abs1Z1LitA besondersSchutzbeduerftig else .nichtGeregelt

/-- § 177 Abs 5 (zweiter Teil): Das Gericht hat auch die Kriminalpolizei von diesen Verständigungen zu informieren: Pflicht (`besteht`) bei Freilassung; sonst `nichtGeregelt`.
    * @key p177/abs5 -/
def kriminalpolizeiZuInformieren (freigelassen : Bool) : Ausgang :=
  if freigelassen then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 176 Abs 1: Haftfrist, Freilassungsantrag mit Widerspruch, Hausarrestantrag oder Bedenken lösen die Anberaumung aus; ohne alles `nichtGeregelt`, bei offenen Bedenken `offen`; die Terminvorgaben folgen den Ziffern; ‚vor Ablauf‘ rechnet das Ende der Haftfrist (Ende am 24. Dezember 2026: bis dahin `ja`, am Tag danach `nein`, bei offenem Ende `offen`); Verlegung wegen eines Ereignisses auf einen der drei folgenden Arbeitstage (§ 175 Abs 3); Enthaftung ohne Haftverhandlung nur auf Antrag der Staatsanwaltschaft (ohne Antrag ausgeschlossen, mit Antrag zulässig nach § 177 Abs 3); die Annahme der Sicherheit ohne Haftverhandlung. -/
theorem haftverhandlung_anberaumung_beispiele :
    haftverhandlungAnzuberaumen true false false .nein = .besteht ∧ haftverhandlungAnzuberaumen false true false .nein = .besteht ∧
    haftverhandlungAnzuberaumen false false true .nein = .besteht ∧ haftverhandlungAnzuberaumen false false false .ja = .besteht ∧
    haftverhandlungAnzuberaumen false false false .nein = .nichtGeregelt ∧ haftverhandlungAnzuberaumen false false false .offen = .offen ∧
    terminvorgaben true false false = [.vorAblaufDerHaftfrist] ∧ terminvorgaben false true false = [.ohneVerzug] ∧
    terminvorgaben true false true = [.vorAblaufDerHaftfrist, .ohneVerzug] ∧ terminvorgaben false false false = [] ∧
    haftverhandlungVorAblauf (.am (tagNr 2026 12 24)) (tagNr 2026 12 24) = .ja ∧
    haftverhandlungVorAblauf (.am (tagNr 2026 12 24)) (tagNr 2026 12 25) = .nein ∧
    haftverhandlungVorAblauf (.offen (tagNr 2027 1 10) (tagNr 2027 1 11)) (tagNr 2027 1 11) = .offen ∧
    haftverhandlungRechtzeitig (.am (tagNr 2026 12 24)) (tagNr 2026 12 28) true 1 = .ja ∧
    haftverhandlungRechtzeitig (.am (tagNr 2026 12 24)) (tagNr 2026 12 30) true 3 = .ja ∧
    haftverhandlungRechtzeitig (.am (tagNr 2026 12 24)) (tagNr 2026 12 31) true 4 = .nein ∧
    haftverhandlungRechtzeitig (.am (tagNr 2026 12 24)) (tagNr 2026 12 28) false 1 = .nein ∧
    haftverhandlungRechtzeitig (.am (tagNr 2026 12 24)) (tagNr 2026 12 24) false 0 = .ja ∧
    enthaftungOhneHaftverhandlungZulaessig true = .besteht ∧ enthaftungOhneHaftverhandlungZulaessig false = .ausgeschlossen ∧
    annahmeDerSicherheitOhneHaftverhandlung true = .ausgeschlossen ∧ annahmeDerSicherheitOhneHaftverhandlung false = .nichtGeregelt ∧
    annahmeBeschwerdefaehig true = .besteht ∧ annahmeBeschwerdefaehig false = .nichtGeregelt := by
  decide

/-- Brücke zu § 173a: Der Hausarrestantrag löst die Haftverhandlung aus (Z 2), und über den Antrag ist in einer Haftverhandlung zu entscheiden (§ 173a Abs 2 Satz 1, `HausarrestBewaehrungshilfe.entscheidungInHaftverhandlung`): Beides stimmt für `true` überein. -/
theorem haftverhandlung_bruecke_hausarrest :
    haftverhandlungAnzuberaumen false false true .nein = HausarrestBewaehrungshilfe.entscheidungInHaftverhandlung true ∧
    terminvorgaben false false true = [.ohneVerzug] := by
  decide

/-- Beispiele zum Ablauf: Der Antrag der Staatsanwaltschaft kommt vor allen anderen Schritten; die Entscheidung zuletzt; die letzte Äußerung vor der Entscheidung und nach allem anderen; dazwischen ordnet der Wortlaut nichts (`nichtGeregelt`); Vertreter der Staatsanwaltschaft, Erwiderung, Äußerung, Begehren, Beweisaufnahme und letztes Wort. -/
theorem haftverhandlung_ablauf_beispiele :
    kommtVor .antragDerStaatsanwaltschaft .erwiderung = .besteht ∧ kommtVor .erwiderung .antragDerStaatsanwaltschaft = .nichtGeregelt ∧
    kommtVor .letzteAeusserung .entscheidung = .besteht ∧ kommtVor .entscheidung .letzteAeusserung = .nichtGeregelt ∧
    kommtVor .beweisaufnahme .letzteAeusserung = .besteht ∧ kommtVor .letzteAeusserung .beweisaufnahme = .nichtGeregelt ∧
    kommtVor .erwiderung .beweisaufnahme = .nichtGeregelt ∧
    kommtVor .entscheidung .entscheidung = .nichtGeregelt ∧ kommtVor .letzteAeusserung .letzteAeusserung = .nichtGeregelt ∧
    vertreterDerStaatsanwaltschaftBefugt .rechtspraktikant = .besteht ∧ vertreterDerStaatsanwaltschaftBefugt .richteramtsanwaerterOhnePruefung = .besteht ∧
    vertreterDerStaatsanwaltschaftBefugt .sonstiger = .nichtGeregelt ∧
    rechtAufErwiderung .verteidiger = .besteht ∧ rechtAufErwiderung .staatsanwaltschaft = .nichtGeregelt ∧
    aeusserungZurHaftfrage .bewaehrungshelfer = .besteht ∧ aeusserungZurHaftfrage .verteidiger = .nichtGeregelt ∧
    begehrenErgaenzenderFeststellungen .beschuldigter = .besteht ∧ begehrenErgaenzenderFeststellungen .verteidiger = .nichtGeregelt ∧
    beweisaufnahmeZulaessig .ja = .besteht ∧ beweisaufnahmeZulaessig .nein = .nichtGeregelt ∧ beweisaufnahmeZulaessig .offen = .offen ∧
    rechtAufLetzteAeusserung .verteidiger = .besteht ∧ rechtAufLetzteAeusserung .beschuldigter = .besteht ∧ rechtAufLetzteAeusserung .gesetzlicherVertreter = .nichtGeregelt := by
  decide

/-- Beispiele zu Leitung, Beteiligten, Vorführung und Vertretung: Das Gericht leitet; öffentlich ist ausgeschlossen; verständigt werden die Staatsanwaltschaft, der Beschuldigte und der Verteidiger immer, der gesetzliche Vertreter und der Bewährungshelfer, wenn vorhanden, die Kriminalpolizei auf Ersuchen; Vorführung nur, wenn nicht unmöglich; Vertretung durch einen zur Verteidigung Berechtigten (auch ohne Bestellung), sonst unzulässig. -/
theorem haftverhandlung_beteiligte_beispiele :
    haftverhandlungLeitung .gericht = .besteht ∧ haftverhandlungLeitung .staatsanwaltschaft = .nichtGeregelt ∧
    oeffentlichkeitZulaessig true = .ausgeschlossen ∧ oeffentlichkeitZulaessig false = .nichtGeregelt ∧
    vomTerminZuVerstaendigen .staatsanwaltschaft false false = .besteht ∧ vomTerminZuVerstaendigen .verteidiger false false = .besteht ∧
    vomTerminZuVerstaendigen .gesetzlicherVertreter true false = .besteht ∧ vomTerminZuVerstaendigen .gesetzlicherVertreter false false = .nichtGeregelt ∧
    vomTerminZuVerstaendigen .bewaehrungshelfer true false = .besteht ∧ vomTerminZuVerstaendigen .bewaehrungshelfer false true = .nichtGeregelt ∧
    vomTerminZuVerstaendigen .kriminalpolizei false true = .besteht ∧ vomTerminZuVerstaendigen .kriminalpolizei true false = .nichtGeregelt ∧
    vomTerminZuVerstaendigen .andere true true = .nichtGeregelt ∧
    vorfuehrungPflicht .nein = .besteht ∧ vorfuehrungPflicht .ja = .nichtGeregelt ∧ vorfuehrungPflicht .offen = .offen ∧
    vertretungErfuellt true true = .besteht ∧ vertretungErfuellt true false = .ausgeschlossen ∧ vertretungErfuellt false true = .ausgeschlossen ∧
    uebertragungAnstelleVorfuehrung true false = .besteht ∧ uebertragungAnstelleVorfuehrung false true = .besteht ∧
    uebertragungAnstelleVorfuehrung false false = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 4 Satz 8: Gilt für die Z 1 bis 5 und 8 des § 174 Abs 3, nicht für die Z 6 und 7. -/
theorem haftbeschluss_inhalt_beispiele :
    gilt174Abs3SinngemaessFuer .namenUndPersonenangaben = .besteht ∧ gilt174Abs3SinngemaessFuer .strafbareHandlung = .besteht ∧
    gilt174Abs3SinngemaessFuer .haftgrund = .besteht ∧ gilt174Abs3SinngemaessFuer .bestimmteTatsachen = .besteht ∧
    gilt174Abs3SinngemaessFuer .wirksamkeitsmitteilung = .besteht ∧ gilt174Abs3SinngemaessFuer .beschwerdeUndEnthaftungsantrag = .besteht ∧
    gilt174Abs3SinngemaessFuer .verstaendigungsmoeglichkeit = .nichtGeregelt ∧ gilt174Abs3SinngemaessFuer .verteidigerpflichtMitteilung = .nichtGeregelt := by
  decide

/-- Beispiele zur Beschwerdefrist (Kalender `argKalender .offen`): Verkündung am Montag, 14. Dezember 2026: Ende nach drei Tagen am Donnerstag, 17. Dezember 2026; Verkündung am Mittwoch, 16. Dezember: Ende am Samstag, 19., verschoben auf Montag, 21. Dezember; die allgemeine Beschwerdefrist von 14 Tagen (`Beschluesse.beschwerdefristEnde`) endet später (28. Dezember 2026 statt 17. Dezember). Die nächste Haftfrist nach dem Beschluss des Oberlandesgerichts: nach der Verhängung ein Monat (`Haft.fristNachBeschwerde`). -/
theorem beschwerdefrist_haft_beispiele :
    haftBeschwerdefristEnde (argKalender .offen) (tagNr 2026 12 14) = tagNr 2026 12 17 ∧
    haftBeschwerdefristEnde (argKalender .offen) (tagNr 2026 12 16) = tagNr 2026 12 21 ∧
    Beschluesse.beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 14) = tagNr 2026 12 28 ∧
    naechsteHaftfristNachBeschwerde 0 = Haft.fristNachBeschwerde ∧ naechsteHaftfristNachBeschwerde 1 = .monate 2 := by
  decide +kernel

/-- Beispiele zu § 177 Abs 1 bis 3: Hinwirken und Nachdruck; die Staatsanwaltschaft befolgt die Haftentscheidung (RS0124006), das Gericht darf beschleunigen; kein Einspruch neben dem Enthaftungsantrag (RG0000134); Freilassung bei Wegfall der Voraussetzungen oder unverhältnismäßiger Dauer; auf Antrag der Staatsanwaltschaft sogleich. -/
theorem freilassung_177_beispiele :
    hinwirkenAufKurzeHaft true = .besteht ∧ hinwirkenAufKurzeHaft false = .nichtGeregelt ∧
    ermittlungenMitNachdruck .staatsanwaltschaft true = .besteht ∧ ermittlungenMitNachdruck .kriminalpolizei true = .besteht ∧
    ermittlungenMitNachdruck .wksta true = .besteht ∧ ermittlungenMitNachdruck .gericht true = .nichtGeregelt ∧
    ermittlungenMitNachdruck .staatsanwaltschaft false = .nichtGeregelt ∧
    staatsanwaltschaftBefolgtHaftentscheidung .staatsanwaltschaft true = .besteht ∧ staatsanwaltschaftBefolgtHaftentscheidung .staatsanwaltschaft false = .nichtGeregelt ∧
    staatsanwaltschaftBefolgtHaftentscheidung .gericht true = .nichtGeregelt ∧
    gerichtlicheBeschleunigungsanordnung .gericht = .besteht ∧ gerichtlicheBeschleunigungsanordnung .kriminalpolizei = .nichtGeregelt ∧
    einspruchNebenEnthaftungsantrag true = .ausgeschlossen ∧ einspruchNebenEnthaftungsantrag false = .nichtGeregelt ∧
    freilassungPflicht .ja .nein = .besteht ∧ freilassungPflicht .nein .ja = .besteht ∧ freilassungPflicht .nein .nein = .nichtGeregelt ∧
    freilassungPflicht .nein .offen = .offen ∧
    freilassungAufAntragDerStaatsanwaltschaft true = .besteht ∧ freilassungAufAntragDerStaatsanwaltschaft false = .nichtGeregelt := by
  decide

/-- Beispiele zur Spannung RS0061308/RS0123343: Haft von 20 Monaten bei erwarteten 24 Monaten und frühester bedingter Entlassung nach 16 Monaten: Wird die Entlassung mitgerechnet (Haftentscheidung), ist die Dauer sicher unverhältnismäßig; im Grundrechtsbeschwerdeverfahren bleibt es offen. Dauert die Haft länger als die erwartete Strafe (25 gegen 24 Monate), ist es in beiden Lesarten `ja`. -/
theorem lesarten_bedingte_entlassung :
    haftdauerUnverhaeltnismaessig (bedingteEntlassungMitrechnen .haftentscheidung) 20 24 16 = .ja ∧
    haftdauerUnverhaeltnismaessig (bedingteEntlassungMitrechnen .grundrechtsbeschwerde) 20 24 16 = .offen ∧
    haftdauerUnverhaeltnismaessig (bedingteEntlassungMitrechnen .haftentscheidung) 25 24 16 = .ja ∧
    haftdauerUnverhaeltnismaessig (bedingteEntlassungMitrechnen .grundrechtsbeschwerde) 25 24 16 = .ja ∧
    haftdauerUnverhaeltnismaessig (bedingteEntlassungMitrechnen .haftentscheidung) 16 24 16 = .offen ∧
    bedingteEntlassungMitrechnen .haftentscheidung = .ja ∧ bedingteEntlassungMitrechnen .grundrechtsbeschwerde = .nein ∧
    haftdauerUnverhaeltnismaessig .nein 24 24 16 = .offen := by
  decide

/-- Beispiele zu Abs 4: Aufhebung gelinderer Mittel auf Antrag der Staatsanwaltschaft durch Verfügung (RG0000188), bei Widerspruch durch Beschluss; das Gericht entscheidet bei Antrag und Widerspruch. -/
theorem aufhebung_gelindere_mittel_beispiele :
    aufhebungGelindererMittelAufAntrag true = .besteht ∧ aufhebungGelindererMittelAufAntrag false = .nichtGeregelt ∧
    formDerEntscheidung true = .verfuegung ∧ formDerEntscheidung false = .beschluss ∧
    gerichtEntscheidetUeberGelindereMittel true true = .besteht ∧ gerichtEntscheidetUeberGelindereMittel true false = .nichtGeregelt ∧
    gerichtEntscheidetUeberGelindereMittel false true = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 5: Bei Freilassung wird das Opfer auf Antrag oder von Amts wegen (Opfer nach § 65 Abs 1 Z 1 lit a, besonders schutzbedürftig) verständigt; ohne Freilassung nicht geregelt; die Kriminalpolizei wird informiert. -/
theorem freilassung_verstaendigung_beispiele :
    opferBeiFreilassung true true false .nein = .besteht ∧ opferBeiFreilassung true false true .nein = .besteht ∧
    opferBeiFreilassung true false false .ja = .besteht ∧ opferBeiFreilassung true false false .nein = .nichtGeregelt ∧
    opferBeiFreilassung true false false .offen = .offen ∧ opferBeiFreilassung false true true .ja = .nichtGeregelt ∧
    kriminalpolizeiZuInformieren true = .besteht ∧ kriminalpolizeiZuInformieren false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.Haftverhandlung
