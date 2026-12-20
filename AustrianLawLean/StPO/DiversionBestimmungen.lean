import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Diversion: Rechte der Opfer, Information des Beschuldigten, gemeinsame Bestimmungen (§§ 206, 207, 208, 209 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 206 (`NOR40217882`), § 207 (`NOR40092949`), § 208 (`NOR40189466`), § 209 (`NOR40092951`).

Das Modul rechnet die Schlussbestimmungen des 11. Hauptstücks (Diversion): **die Rechte und Interessen der Opfer** (§ 206: Interessenprüfung, Vertrauensperson, Information, Zeit zur Stellungnahme, Verständigung bei Wiedergutmachung), **die Information des Beschuldigten** (§ 207), **die Abklärung durch den Tatausgleich und die Änderung eines Anbots** (§ 208 Abs 1 und 2), **die Verständigung vom Rücktritt** (§ 208 Abs 3) und **den Rücktritt, die Beschlüsse und die Beschwerde** (§ 209: Wege vor und nach der Anklage, Beschlussfassung, Anhörung der Staatsanwaltschaft, Beschwerderecht, Hauptverhandlung und aufschiebende Wirkung). Die Voraussetzungen und Formen der Diversion selbst (§§ 198 bis 205) stehen in `StPO.Diversion`; das Modul führt zu `StPO.Beschluesse` (aufschiebende Wirkung) und zu `StPO.Diversion` (Voraussetzungen der §§ 198 f als Eingabe des Rechts auf Diversion, nachträgliche Fortsetzung nach § 205) Brücken.

Zitate:
* **§ 206 StPO:**
  * § 206 Abs 1 Satz 1: „Bei einem Vorgehen nach diesem Hauptstück sind stets die Interessen des Opfers, insbesondere jenes auf Wiedergutmachung zu prüfen und im größtmöglichen Ausmaß zu fördern.“
  * § 206 Abs 1 Satz 2: „Das Opfer hat das Recht, eine Vertrauensperson beizuziehen.“
  * § 206 Abs 1 Satz 3: „Jedenfalls sind Opfer unverzüglich im Sinne von § 70 Abs. 1 über ihre Rechte, insbesondere jenes auf Prozessbegleitung und die in Betracht kommenden Opferschutzeinrichtungen zu informieren.“
  * § 206 Abs 1 Satz 4: „Soweit dies zur Wahrung ihrer Interessen und Rechte, insbesondere jenem auf Schadensgutmachung geboten erscheint, ist ihnen und ihrer Vertretung, jedenfalls im Fall eines erteilten Betretungs- und Annäherungsverbotes zum Schutz vor Gewalt nach § 38a Abs. 1 SPG und bei Opfern im Sinn des § 65 Z 1 lit. a vor einem Rücktritt von der Verfolgung ausreichend Zeit zur Stellungnahme zu geben.“
  * § 206 Abs 2 Satz 1: „Das Opfer ist jedenfalls zu verständigen, wenn sich der Beschuldigte bereit erklärt, aus der Tat entstandenen Schaden gutzumachen oder sonst zum Ausgleich der Folgen der Tat beizutragen.“
  * § 206 Abs 2 Satz 2: „Gleiches gilt für den Fall, dass der Beschuldigte eine Pflicht übernimmt, welche die Interessen des Geschädigten unmittelbar berührt.“
* **§ 207 StPO:**
  * § 207: „Bei einem Vorgehen nach diesem Hauptstück ist der Beschuldigte eingehend über seine Rechte zu informieren, insbesondere über die Voraussetzungen für einen Rücktritt von der Verfolgung, über das Erfordernis seiner Zustimmung, über seine Möglichkeit, eine Fortsetzung des Verfahrens zu verlangen, über die sonstigen Umstände, die eine Fortsetzung des Verfahrens bewirken können (§ 205 Abs. 2) und über die Notwendigkeit eines Pauschalkostenbeitrags (§ 388).“
* **§ 208 StPO:**
  * § 208 Abs 1: „Um die Voraussetzungen für ein Vorgehen nach diesem Hauptstück abzuklären, kann die Staatsanwaltschaft den Leiter der für den Tatausgleich zuständigen Einrichtung ersuchen, mit dem Opfer, mit dem Beschuldigten und gegebenenfalls auch mit jener Einrichtung, bei der gemeinnützige Leistungen zu erbringen oder eine Schulung oder ein Kurs zu besuchen wären, Verbindung aufzunehmen und sich dazu zu äußern, ob die Zahlung eines Geldbetrages, die Erbringung gemeinnütziger Leistungen, die Bestimmung einer Probezeit, die Übernahme bestimmter Pflichten, die Betreuung durch einen Bewährungshelfer oder ein Tatausgleich zweckmäßig wäre.“
  * § 208 Abs 2: „Auf begründeten Antrag des Beschuldigten kann ein nach § 200 festgesetzter Geldbetrag niedriger bemessen oder das gestellte Anbot geändert werden, wenn neu hervorgekommene oder nachträglich eingetretene Umstände ein solches Vorgehen erfordern.“
  * § 208 Abs 3 Satz 1: „Vom Rücktritt von der Verfolgung hat die Staatsanwaltschaft die Kriminalpolizei, den Beschuldigten, das Opfer und, sofern es mit dem Verfahren befasst war, das Gericht zu verständigen.“
  * § 208 Abs 3 Satz 2: „Hat das Gericht das Verfahren gemäß § 199 eingestellt, obliegen die Verständigungen diesem.“
  * § 208 Abs 3 Satz 3: „In der Verständigung sind die maßgebenden Umstände für die Erledigung in Schlagworten darzustellen.“
* **§ 209 StPO:**
  * § 209 Abs 1 Satz 1: „Die Staatsanwaltschaft kann nach diesem Hauptstück von der Verfolgung zurücktreten, solange sie noch nicht Anklage eingebracht hat.“
  * § 209 Abs 1 Satz 2: „Danach hat sie bei Gericht zu beantragen, das Verfahren einzustellen (§ 199).“
  * § 209 Abs 2 Satz 1: „Gerichtliche Beschlüsse nach diesem Hauptstück sind in der Hauptverhandlung vom erkennenden Gericht, sonst vom Vorsitzenden, in der Hauptverhandlung vor dem Geschworenengericht jedoch vom Schwurgerichtshof zu fassen.“
  * § 209 Abs 2 Satz 2: „Bevor das Gericht dem Beschuldigten eine Mitteilung nach den §§ 200 Abs. 4, 201 Abs. 4, 203 Abs. 3 oder einen Beschluss, mit dem das Verfahren eingestellt wird, zustellt, hat es die Staatsanwaltschaft zu hören.“
  * § 209 Abs 2 Satz 3: „Gegen einen solchen Beschluss steht nur der Staatsanwaltschaft Beschwerde zu; dem Beschuldigten ist dieser Beschluss erst dann zuzustellen, wenn er der Staatsanwaltschaft gegenüber in Rechtskraft erwachsen ist.“
  * § 209 Abs 3 Satz 1: „Solange über eine Beschwerde gegen einen Beschluss, mit dem ein Antrag auf Einstellung des Strafverfahrens nach diesem Hauptstück abgewiesen wurde, noch nicht entschieden wurde, ist die Durchführung einer Hauptverhandlung nicht zulässig.“
  * § 209 Abs 3 Satz 2: „Eine Beschwerde gegen die nachträgliche Fortsetzung des Strafverfahrens hat aufschiebende Wirkung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 206: 7 Treffer, alle gelesen; § 207: 28 Treffer, 10 gelesen; § 208: 2 Treffer, beide gelesen; § 209: 17 Treffer, 10 gelesen. Nicht abgefragt: die übrigen Treffer zu § 207 und § 209 sowie VwGH und VfGH.

* **OGH RS0128395** (`ECLI:AT:OGH0002:2012:RS0128395`, 17Os11/12i; 2012-12-10; zu § 208): »Der Oberste Gerichtshof hat zur Rechtsnatur von Diversionsvorschlägen klargestellt, dass der Beschuldigte (§ 48 Abs 2 StPO) zwar ein von §§ 198 f StPO garantiertes (subjektives) Recht auf ein Vorgehen nach dem 11. Hauptstück der StPO, nicht aber auf eine bestimmte Art diversioneller Erledigung hat (12 Os 84/12p).«
  Gerechnet in `rechtAufDiversion`: Das Recht auf ein Vorgehen nach dem 11. Hauptstück besteht, wenn die Voraussetzungen der §§ 198 f vorliegen; ein Recht auf eine bestimmte Art besteht nicht.
* **OGH RS0128231** (`ECLI:AT:OGH0002:2012:RS0128231`, 11Os15/12h; 2026-07-01; zu § 209): »Diversionsentscheidungen sind keine Entscheidungen über die Stichhaltigkeit der Anklage.«
  Gerechnet in `stichhaltigkeitEntschieden`.
* **OGH RS0128369** (`ECLI:AT:OGH0002:2012:RS0128369`, 12Os84/12p; 2019-03-05; zu § 209): »Der Staatsanwaltschaft kommt gegen diversionelle Erledigungen ein Beschwerderecht zu dem Zweck zu, im Fall des Fehlens der gesetzlichen Voraussetzungen (beispielsweise wegen spezialpräventiver Bedenken) eine Überprüfung der Verfahrenseinstellung durch das Rechtsmittelgericht und die Fortführung des Verfahrens zu erwirken, nicht aber um bloß die Anwendung einer anderen, aus ihrer Sicht zweckmäßigeren Diversionsform anzustreben.«
  Gerechnet in `beschwerdeZweckZulaessig`.
* **OGH RS0132562** (`ECLI:AT:OGH0002:2019:RS0132562`, 14Os144/18k; 2019-03-05; zu § 209): »Die Einschränkung des Beschwerderechts der Staatsanwaltschaft auf die Einwendung der Nichterfüllung der Bedingungen für eine endgültige Diversionsentscheidung greift nur, wenn in einer insoweit unangefochten gebliebenen oder vom Beschwerdegericht getroffenen Entscheidung über eine vorläufige Verfahrenseinstellung (gemäß § 201 Abs 1 StPO iVm § 199 StPO) die Diversionsvoraussetzungen bejaht wurden.«
  Gerechnet in `einschraenkungBeschwerderechtGreift`: notwendige Bedingung (‚nur wenn‘), nicht hinreichend.
* **OGH RS0132561** (`ECLI:AT:OGH0002:2019:RS0132561`, 14Os144/18k; 2019-03-05; zu § 207 und § 209): »Das Gericht, das eine Verfahrenseinstellung nach § 199 iVm § 201 Abs 4 StPO ins Auge fasst, hat dem Angeklagten das entsprechende Angebot erst nach Anhörung der Staatsanwaltschaft zur Kenntnis zu bringen (§ 209 Abs 2 zweiter Satz StPO) und ihn dabei auch darüber aufzuklären (§ 207 StPO), dass der mit einer solchen Vorgangsweise nicht einverstandenen Anklagebehörde gemäß § 87 Abs 1, § 209 Abs 2 StPO ein Beschwerderecht gegen die vorläufige Verfahrenseinstellung zukommt.«
  Gerechnet in `angebotZurKenntnis` und `aufklaerungUeberBeschwerderecht`.
* **OGH RS0128154** (`ECLI:AT:OGH0002:2012:RS0128154`, 12Os65/12v; 2012-08-09; zu § 209): »Will das Gericht eine Verfahrenseinstellung nach § 201 Abs 4 StPO iVm § 199 StPO vorschlagen, so ist das Angebot dem Angeklagten gemäß § 209 Abs 2 zweiter Satz StPO erst nach Anhörung der Staatsanwaltschaft zur Kenntnis zu bringen. Die nach Beschlussfassung gemeinsam mit der Rechtsmittelerklärung geäußerte ‑ im Übrigen nicht erforderliche ‑ Zustimmung der Bezirksanwältin ersetzt die Anhörung vor Beschlussfassung nicht.«
  Gerechnet in `angebotZurKenntnis`: Nur die Anhörung vor der Beschlussfassung genügt, eine spätere Zustimmung nicht.
* **OGH RS0132560** (`ECLI:AT:OGH0002:2019:RS0132560`, 14Os144/18k; 2019-03-05; zu § 209): »Voraussetzung für einen Verstoß gegen das „Doppelverfolgungsverbot“ iSd Art 4 7. ZPMRK ist ein durch rechtskräftige Verurteilung oder rechtskräftigen Freispruch endgültig abgeschlossenes strafrechtliches Verfahren. Einem rechtskräftigen Freispruch in diesem Sinn kommt auch eine rechtskräftige endgültige Vefahrenseinstellung aus den in §§ 198 ff StPO genannten Gründen gleich.«
  Gerechnet in `doppelverfolgungVoraussetzung`: notwendige Bedingung für den Verstoß; die endgültige rechtskräftige Einstellung nach den §§ 198 ff steht dem Freispruch gleich.
* **OLG Linz RL0000158** (`ECLI:AT:OLG0459:2015:RL0000158`, 8Bs22/15i; 2015-02-26; zu § 209): »(Auch) eine Einstellung des Verfahrens nach den §§ 199, 204 Abs 3 letzter Satz StPO stellt einen Beschluss iSd § 209 Abs 2 (zweiter Satz) StPO dar; dies selbst dann, wenn die beschwerdeverfangene Ausfertigung keine Rechtsmittelbelehrung enthielt.«
  Gerechnet in `beschlussNachAbs2`: Die Rechtsmittelbelehrung ist für die Einordnung ohne Belang und deshalb keine Eingabe.

Gelesen und nicht übernommen:
* RS0098187, RS0096422, RS0104977, RS0104959, RS0097637, RS0097646, RS0096461 (alle OGH, zu § 206): Sie betreffen den Polygraphen, die materielle Wahrheit, Geständnisse und die Untersuchungsrichter-Pflicht zur Ermittlung des Tatbestands, nicht die Rechte der Opfer bei Diversion (aktueller § 206). Sie passen zu keinem Absatz der geltenden §§ 206 bis 207; ob sie zu einer früheren Fassung gehören, wurde nicht geprüft.
* RS0097711, RS0097725, RS0097672, RS0097717, RS0097649, RS0097745, RS0122740 (alle OGH, zu § 207): Sie betreffen den Inhalt und die Bindungswirkung der Anklage (Alternativanklage, Anklagetenor, Tat), nicht die Information des Beschuldigten bei Diversion (aktueller § 207); der Gegenstand steht in § 211. RS0090571 (OGH) betrifft den Begriff der Tat und ist in `StPO.Grundbegriffe` und im Strafrecht (§ 28 StGB) verortet.
* RS0119663 (OGH, zu § 207): Es betrifft die Mitteilung nach § 90c Abs 4 StPO in einer früheren Gliederung (11. Hauptstück vor der Neunummerierung der Diversion); das Modell rechnet die geltende Mitteilung nicht, da die §§ 200 bis 203 nicht in diesem Paket stehen.
* RS0108341 (OGH, zu § 208): Es betrifft die Schließung der Voruntersuchung (§ 111 alt), nicht die gemeinsamen Bestimmungen der Diversion.
* RS0097825 (OGH, zu § 209): Es betrifft die Vorbereitungsfrist des § 221 und die Nichtigkeit nach § 281 Abs 1 Z 3 und kommt im Modul zu den Vorbereitungen der Hauptverhandlung (§ 221) vor.
* RS0130526 (OGH) und RKL0000060 (LG Klagenfurt, zu § 209): Sie betreffen die vorläufige Einstellung und die Fortsetzung nach §§ 35, 37 SMG, nicht die Diversion nach dem 11. Hauptstück der StPO; die Beschwerde- und Fortsetzungsregeln des SMG sind nicht Gegenstand dieses Moduls (nicht modelliert).

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Vor einem Rücktritt‘ in § 206 Abs 1 Satz 4:** Der Text lässt offen, ob sich ‚vor einem Rücktritt‘ nur auf Opfer im Sinn des § 65 Z 1 lit a oder auch auf den Fall eines Betretungs- und Annäherungsverbots bezieht. Das Modell führt beide Lesarten als Eingabe (`Rueckrittsbezug`).
* **‚Solange‘ in § 209 Abs 1 Satz 1:** Der Rücktritt ist bis zur Anklage vorgesehen, danach nennt Satz 2 den Antrag auf Einstellung (§ 199). Das Modell rechnet den Rücktritt nach der Anklage nicht als verboten, sondern als in Satz 1 nicht geregelt; Satz 2 gibt den Weg.
* **‚Jedenfalls‘ in § 206 Abs 2:** Die Verständigung des Opfers ist bei Wiedergutmachungsbereitschaft vorgeschrieben (hinreichend); ob sie auch in anderen Fällen vorgeschrieben ist, sagt der Text nicht (nicht geregelt).

## Befunde

* **Opfer und Beschuldigter (`opfer_diversion_beispiele`, `beschuldigter_information_beispiele`):** Die Rechte der Opfer bestehen bei einem Vorgehen nach dem 11. Hauptstück; Zeit zur Stellungnahme hängt von der Gebotenheit oder den ‚Jedenfalls‘-Fällen ab; der Beschuldigte ist über fünf Gegenstände zu informieren.
* **Abklärung und Anbot (`abklaerung_beispiele`):** Die Staatsanwaltschaft kann den Tatausgleich ersuchen; ein niedrigerer Geldbetrag oder ein geändertes Anbot nur auf begründeten Antrag und bei erfordernden neuen Umständen.
* **Verständigung (`verstaendigung_ruecktritt_beispiele`):** Vom Rücktritt sind Kriminalpolizei, Beschuldigter, Opfer und das befasste Gericht zu verständigen; hat das Gericht eingestellt, obliegt es diesem.
* **Beschlüsse und Beschwerde (`beschluesse_diversion_beispiele`, `beschwerde_diversion_beispiele`, `rechtsprechung_diversion_beispiele`):** Beschlussfassung nach Verfahrensstand; Anhörung vor Beschlussfassung; Beschwerde nur der Staatsanwaltschaft und nur zum Zweck des Fehlens der Voraussetzungen; Hauptverhandlung nach unerledigter Beschwerde nicht zulässig.
* **Brücke zu `StPO.Diversion` (`recht_auf_diversion_gdw_diversion_geboten`, `diversion_bruecke_beispiele`):** Das Recht auf ein Vorgehen nach dem 11. Hauptstück besteht genau dann, wenn die Prüfung nach § 198 Diversion gebietet (sonst nicht geregelt); die aufschiebende Wirkung der Beschwerde knüpft an die nachträgliche Fortsetzung nach § 205.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 70 Mutanten, 66 gültig, 63 getötet, 3 überlebt, 4 ungültig. Zwei Überlebende vertauschen nur die Operanden von `Wertung.oder` (gleichwertig); der dritte ersetzt in `aufschiebendeWirkungBeiFortsetzung` `aufschiebendeWirkungGegenFortsetzung` durch `umstaendeDarzustellen`, das für `Bool` dieselbe Abbildung (`true` auf `besteht`, `false` auf `nichtGeregelt`) liefert (gleichwertig). Acht Definitionen haben keinen gültigen Mutanten (Aufzählungen, `if … then .besteht else .nichtGeregelt` und die Brücke `voraussetzungenDerDiversionGegeben` über `Wertung.ofBool`); deshalb bricht auch der Satz `recht_auf_diversion_gdw_diversion_geboten` kein Mutant. Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt der eingehenden Information (‚eingehend‘ in § 207), der Umfang der ‚größtmöglichen‘ Förderung der Opferinteressen (§ 206 Abs 1 Satz 1), die Entscheidung über die Zweckmäßigkeit des Tatausgleichs (§ 208 Abs 1) und die Bemessung des niedrigeren Geldbetrags im Einzelnen (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 206, 207, 208, 209 StPO, OGH RS0128395, RS0128231, RS0128369, RS0132562, RS0132561, RS0128154, RS0132560, OLG Linz RL0000158 | `opfer_diversion_beispiele`, `beschuldigter_information_beispiele`, `abklaerung_beispiele`, `verstaendigung_ruecktritt_beispiele`, `beschluesse_diversion_beispiele`, `beschwerde_diversion_beispiele`, `rechtsprechung_diversion_beispiele`, `recht_auf_diversion_gdw_diversion_geboten`, `diversion_bruecke_beispiele`

namespace AustrianLawLean.StPO.DiversionBestimmungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 206: Rechte und Interessen der Opfer -/

/-- Die Rechte und Pflichten zugunsten des Opfers bei einem Vorgehen nach dem 11. Hauptstück (Abs 1 Satz 1 bis 3). -/
inductive Opferrecht where
  /-- Die Interessen des Opfers, insbesondere die Wiedergutmachung, sind zu prüfen und im größtmöglichen Ausmaß zu fördern. -/
  | interessenFoerdern
  /-- Das Opfer kann eine Vertrauensperson beiziehen. -/
  | vertrauenspersonBeiziehen
  /-- Das Opfer ist unverzüglich im Sinn des § 70 Abs 1 über seine Rechte zu informieren. -/
  | rechteInformation
  deriving DecidableEq, Repr

/-- § 206 Abs 1 Satz 1 bis 3: Bei einem Vorgehen nach dem 11. Hauptstück sind die Interessen des Opfers zu prüfen und zu fördern (Satz 1), hat das Opfer das Recht, eine Vertrauensperson beizuziehen (Satz 2), und ist es unverzüglich über seine Rechte zu informieren (Satz 3). Pflicht und Recht, `besteht` nur, wenn ein Vorgehen nach diesem Hauptstück vorliegt und die Person Opfer ist; sonst nicht geregelt.
    * @key p206/abs1/satz1
    * @key p206/abs1/satz2
    * @key p206/abs1/satz3 -/
def opferrecht (vorgehenNachDiesemHauptstueck istOpfer : Bool) (r : Opferrecht) : Ausgang :=
  match r with
  | .interessenFoerdern | .vertrauenspersonBeiziehen | .rechteInformation =>
    if vorgehenNachDiesemHauptstueck && istOpfer then .besteht else .nichtGeregelt

/-- Die zwei Lesarten, worauf sich ‚vor einem Rücktritt‘ in Abs 1 Satz 4 bezieht (siehe Spannungen): nur auf Opfer nach § 65 Z 1 lit a, oder auf beide ‚Jedenfalls‘-Fälle. -/
inductive Rueckrittsbezug where
  | nurOpferLitA
  | beideFaelle
  deriving DecidableEq, Repr

/-- § 206 Abs 1 Satz 4: Soweit es zur Wahrung der Interessen und Rechte der Opfer, insbesondere der Schadensgutmachung, geboten erscheint, ist ihnen und ihrer Vertretung ausreichend Zeit zur Stellungnahme zu geben, jedenfalls im Fall eines erteilten Betretungs- und Annäherungsverbots nach § 38a Abs 1 SPG und bei Opfern im Sinn des § 65 Z 1 lit a vor einem Rücktritt (hinreichende Bedingungen; die Wertung ‚geboten‘ ist Eingabe, der Bezug von ‚vor einem Rücktritt‘ eine Lesart).
    * @key p206/abs1/satz4 -/
def zeitZurStellungnahme (lesart : Rueckrittsbezug) (geboten : Wertung) (betretungsverbotErteilt opferNach65Z1litA vorEinemRuecktritt : Bool) : Ausgang :=
  let jedenfalls : Bool :=
    match lesart with
    | .nurOpferLitA => betretungsverbotErteilt || (opferNach65Z1litA && vorEinemRuecktritt)
    | .beideFaelle => (betretungsverbotErteilt || opferNach65Z1litA) && vorEinemRuecktritt
  vonWertungHinreichend (Wertung.oder geboten (Wertung.ofBool jedenfalls))

/-- § 206 Abs 2 Satz 1 und 2: Das Opfer ist jedenfalls zu verständigen, wenn sich der Beschuldigte bereit erklärt, aus der Tat entstandenen Schaden gutzumachen oder sonst zum Ausgleich der Folgen der Tat beizutragen (Satz 1), und ebenso, wenn er eine Pflicht übernimmt, welche die Interessen des Geschädigten unmittelbar berührt (Satz 2). Pflicht, hinreichende Bedingungen (beide Wertungen sind Eingaben).
    * @key p206/abs2/satz1
    * @key p206/abs2/satz2 -/
def opferZuVerstaendigen (erklaertBereitschaftZurWiedergutmachungOderZumAusgleich uebernimmtPflichtMitUnmittelbarerBeruehrungDerInteressen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder erklaertBereitschaftZurWiedergutmachungOderZumAusgleich uebernimmtPflichtMitUnmittelbarerBeruehrungDerInteressen)

/-! ## § 207: Information des Beschuldigten -/

/-- Worüber der Beschuldigte bei einem Vorgehen nach dem 11. Hauptstück eingehend zu informieren ist (§ 207). -/
inductive Informationsgegenstand where
  | ruecktrittsvoraussetzungen
  | zustimmungserfordernis
  | fortsetzungVerlangen
  | fortsetzungsumstaendeNach205Abs2
  | pauschalkostenbeitragNach388
  deriving DecidableEq, Repr

/-- § 207: Bei einem Vorgehen nach dem 11. Hauptstück ist der Beschuldigte eingehend über seine Rechte zu informieren, insbesondere über die Voraussetzungen für einen Rücktritt, das Erfordernis seiner Zustimmung, die Möglichkeit, die Fortsetzung des Verfahrens zu verlangen, die sonstigen Umstände, die eine Fortsetzung bewirken können (§ 205 Abs 2), und die Notwendigkeit eines Pauschalkostenbeitrags (§ 388). Pflicht für die fünf genannten Gegenstände; ‚insbesondere‘ schließt weitere Rechte nicht aus (ohne Vorgehen nach dem Hauptstück ist nichts geregelt: `none`).
    * @key p207/t1 -/
def zuInformierenUeber (vorgehenNachDiesemHauptstueck : Bool) : Option (List Informationsgegenstand) :=
  if vorgehenNachDiesemHauptstueck then
    some [.ruecktrittsvoraussetzungen, .zustimmungserfordernis, .fortsetzungVerlangen, .fortsetzungsumstaendeNach205Abs2, .pauschalkostenbeitragNach388]
  else none

/-! ## § 208: Gemeinsame Bestimmungen -/

/-- § 208 Abs 1: Um die Voraussetzungen für ein Vorgehen nach diesem Hauptstück abzuklären, kann die Staatsanwaltschaft den Leiter der für den Tatausgleich zuständigen Einrichtung ersuchen, mit dem Opfer, dem Beschuldigten und gegebenenfalls der Einrichtung, bei der gemeinnützige Leistungen zu erbringen oder eine Schulung oder ein Kurs zu besuchen wären, Verbindung aufzunehmen und sich zur Zweckmäßigkeit zu äußern. Ermächtigung der Staatsanwaltschaft (`besteht`), zu dem Zweck; sonst nicht geregelt.
    * @key p208/abs1 -/
def abklaerungErsuchen (s : Stelle) (zurAbklaerungDerVoraussetzungen : Bool) : Ausgang :=
  if s = .staatsanwaltschaft && zurAbklaerungDerVoraussetzungen then .besteht else .nichtGeregelt

/-- Was nach Abs 2 auf Antrag geändert werden kann: ein nach § 200 festgesetzter Geldbetrag niedriger bemessen (alter und neuer Betrag in Cent) oder das gestellte Anbot geändert. -/
inductive Aenderung where
  | geldbetragNiedriger (alt neu : Nat)
  | anbotGeaendert
  deriving DecidableEq, Repr

/-- § 208 Abs 2: Auf begründeten Antrag des Beschuldigten kann ein nach § 200 festgesetzter Geldbetrag niedriger bemessen oder das gestellte Anbot geändert werden, wenn neu hervorgekommene oder nachträglich eingetretene Umstände ein solches Vorgehen erfordern. Ermächtigung (hinreichende Bedingung, `besteht`); ein niedrigerer Geldbetrag muss tatsächlich niedriger sein (sonst nicht geregelt), ohne begründeten Antrag nicht geregelt.
    * @key p208/abs2 -/
def aenderungMoeglich (begruendeterAntragDesBeschuldigten : Bool) (a : Aenderung) (umstaendeErfordernVorgehen : Wertung) : Ausgang :=
  let sachlichMoeglich : Bool :=
    match a with
    | .geldbetragNiedriger alt neu => decide (neu < alt)
    | .anbotGeaendert => true
  if begruendeterAntragDesBeschuldigten && sachlichMoeglich then vonWertungHinreichend umstaendeErfordernVorgehen else .nichtGeregelt

/-- Wer vom Rücktritt von der Verfolgung zu verständigen ist (Abs 3 Satz 1). -/
inductive Empfaenger where
  | kriminalpolizei
  | beschuldigter
  | opfer
  | gericht
  deriving DecidableEq, Repr

/-- § 208 Abs 3 Satz 1: Vom Rücktritt von der Verfolgung hat die Staatsanwaltschaft die Kriminalpolizei, den Beschuldigten, das Opfer und, sofern es mit dem Verfahren befasst war, das Gericht zu verständigen (Pflicht, `besteht`; das Gericht nur, wenn es befasst war, sonst nicht geregelt).
    * @key p208/abs3/satz1 -/
def zuVerstaendigen (e : Empfaenger) (gerichtBefasst : Bool) : Ausgang :=
  match e with
  | .kriminalpolizei | .beschuldigter | .opfer => .besteht
  | .gericht => if gerichtBefasst then .besteht else .nichtGeregelt

/-- § 208 Abs 3 Satz 2: Hat das Gericht das Verfahren gemäß § 199 eingestellt, obliegen die Verständigungen diesem Gericht, sonst der Staatsanwaltschaft (Satz 1).
    * @key p208/abs3/satz2 -/
def verstaendigendeStelle (gerichtHatNach199Eingestellt : Bool) : Stelle :=
  if gerichtHatNach199Eingestellt then .gericht else .staatsanwaltschaft

/-- § 208 Abs 3 Satz 3: In der Verständigung sind die maßgebenden Umstände für die Erledigung in Schlagworten darzustellen (Pflicht, wenn eine Verständigung erfolgt; sonst nicht geregelt).
    * @key p208/abs3/satz3 -/
def umstaendeDarzustellen (verstaendigungErfolgt : Bool) : Ausgang :=
  if verstaendigungErfolgt then .besteht else .nichtGeregelt

/-! ## § 209: Rücktritt, Beschlüsse, Beschwerde -/

/-- Der Weg, auf dem die Staatsanwaltschaft nach dem 11. Hauptstück vorgeht: Rücktritt von der Verfolgung (Abs 1 Satz 1) oder Antrag bei Gericht auf Einstellung nach § 199 (Abs 1 Satz 2). -/
inductive Weg where
  | ruecktritt
  | einstellungsantrag
  deriving DecidableEq, Repr

/-- § 209 Abs 1: Die Staatsanwaltschaft kann nach diesem Hauptstück von der Verfolgung zurücktreten, solange sie noch nicht Anklage eingebracht hat (Satz 1); danach hat sie bei Gericht zu beantragen, das Verfahren einzustellen (Satz 2). Vor der Anklage Ermächtigung zum Rücktritt (`besteht`, wenn sie nach diesem Hauptstück vorgeht), nach der Anklage Pflicht zum Antrag; der jeweils andere Weg ist nicht geregelt.
    * @key p209/abs1/satz1
    * @key p209/abs1/satz2 -/
def weg (w : Weg) (anklageEingebracht : Bool) (staatsanwaltschaftGehtNachDiesemHauptstueckVor : Wertung) : Ausgang :=
  match w with
  | .ruecktritt => if anklageEingebracht then .nichtGeregelt else vonWertungHinreichend staatsanwaltschaftGehtNachDiesemHauptstueckVor
  | .einstellungsantrag => if anklageEingebracht then vonWertungHinreichend staatsanwaltschaftGehtNachDiesemHauptstueckVor else .nichtGeregelt

/-- Wer einen gerichtlichen Beschluss nach dem 11. Hauptstück fasst (Abs 2 Satz 1). -/
inductive Beschlussfasser where
  | erkennendesGericht
  | vorsitzender
  | schwurgerichtshof
  deriving DecidableEq, Repr

/-- § 209 Abs 2 Satz 1: Gerichtliche Beschlüsse nach diesem Hauptstück sind in der Hauptverhandlung vom erkennenden Gericht, sonst vom Vorsitzenden, in der Hauptverhandlung vor dem Geschworenengericht jedoch vom Schwurgerichtshof zu fassen.
    * @key p209/abs2/satz1 -/
def beschlussfasser (inHauptverhandlung vorGeschworenengericht : Bool) : Beschlussfasser :=
  if inHauptverhandlung then (if vorGeschworenengericht then .schwurgerichtshof else .erkennendesGericht) else .vorsitzender

/-- Wann die Staatsanwaltschaft angehört worden ist: vor der Beschlussfassung, nur als Zustimmung nach der Beschlussfassung (etwa mit der Rechtsmittelerklärung) oder gar nicht. -/
inductive Anhoerung where
  | vorBeschlussfassung
  | zustimmungNachBeschlussfassung
  | unterblieben
  deriving DecidableEq, Repr

/-- § 209 Abs 2 Satz 2 mit RS0132561 und RS0128154: Bevor das Gericht dem Beschuldigten eine Mitteilung nach den §§ 200 Abs 4, 201 Abs 4, 203 Abs 3 oder einen Beschluss, mit dem das Verfahren eingestellt wird, zustellt (das Angebot zur Kenntnis bringt), hat es die Staatsanwaltschaft zu hören. Nur die Anhörung vor der Beschlussfassung genügt; die nach der Beschlussfassung geäußerte Zustimmung ersetzt sie nicht (RS0128154). Die Zustellung ohne vorherige Anhörung ist `ausgeschlossen`; mit ihr nicht geregelt.
    * @key p209/abs2/satz2 -/
def angebotZurKenntnis (a : Anhoerung) : Ausgang :=
  match a with
  | .vorBeschlussfassung => .nichtGeregelt
  | .zustimmungNachBeschlussfassung | .unterblieben => .ausgeschlossen

/-- Rechtsprechung (RS0132561): Das Gericht, das eine Verfahrenseinstellung nach § 199 iVm § 201 Abs 4 ins Auge fasst, hat den Angeklagten dabei auch darüber aufzuklären (§ 207), dass der nicht einverstandenen Anklagebehörde ein Beschwerderecht gegen die vorläufige Verfahrenseinstellung zukommt (Pflicht, wenn diese Einstellung ins Auge gefasst wird; sonst nicht geregelt).
    * Rechtsprechung zu § 207 und § 209. -/
def aufklaerungUeberBeschwerderecht (einstellungNach199MitEinstellungNach201Abs4InsAugeGefasst : Bool) : Ausgang :=
  if einstellungNach199MitEinstellungNach201Abs4InsAugeGefasst then .besteht else .nichtGeregelt

/-- Die Beteiligten, denen gegen einen Beschluss nach dem 11. Hauptstück die Beschwerde zusteht oder nicht. -/
inductive Beteiligter where
  | staatsanwaltschaft
  | beschuldigter
  deriving DecidableEq, Repr

/-- § 209 Abs 2 Satz 3 erster Teil: Gegen einen solchen Beschluss steht nur der Staatsanwaltschaft Beschwerde zu: der Staatsanwaltschaft `besteht` sie, dem Beschuldigten ist sie `ausgeschlossen` (‚nur‘).
    * @key p209/abs2/satz3 -/
def beschwerdeBerechtigt (b : Beteiligter) : Ausgang :=
  match b with
  | .staatsanwaltschaft => .besteht
  | .beschuldigter => .ausgeschlossen

/-- § 209 Abs 2 Satz 3 zweiter Teil: Dem Beschuldigten ist der Beschluss erst zuzustellen, wenn er der Staatsanwaltschaft gegenüber in Rechtskraft erwachsen ist (die Zustellung davor ist `ausgeschlossen`, danach nicht geregelt).
    * @key p209/abs2/satz3 -/
def zustellungAnBeschuldigten (rechtskraeftigGegenueberStaatsanwaltschaft : Bool) : Ausgang :=
  if rechtskraeftigGegenueberStaatsanwaltschaft then .nichtGeregelt else .ausgeschlossen

/-- Welche Art Verfahrenseinstellung vorliegt (für RL0000158). -/
inductive Einstellung where
  | nach199
  | nach199Und204Abs3LetzterSatz
  | sonstige
  deriving DecidableEq, Repr

/-- Rechtsprechung (RL0000158): Auch eine Einstellung nach den §§ 199, 204 Abs 3 letzter Satz stellt einen Beschluss im Sinn des § 209 Abs 2 zweiter Satz dar, auch ohne Rechtsmittelbelehrung in der Ausfertigung (die Belehrung ist keine Eingabe). Für sonstige Einstellungen sagt der Rechtssatz nichts (nicht geregelt).
    * Rechtsprechung zu § 209. -/
def beschlussNachAbs2 (e : Einstellung) : Ausgang :=
  match e with
  | .nach199 | .nach199Und204Abs3LetzterSatz => .besteht
  | .sonstige => .nichtGeregelt

/-- Die Gründe, aus denen die Staatsanwaltschaft Beschwerde gegen eine diversionelle Erledigung erheben kann. -/
inductive Beschwerdegrund where
  /-- Es fehlen die gesetzlichen Voraussetzungen (etwa wegen spezialpräventiver Bedenken). -/
  | fehlenDerVoraussetzungen
  /-- Die Staatsanwaltschaft strebt bloß eine andere, aus ihrer Sicht zweckmäßigere Diversionsform an. -/
  | andereDiversionsform
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0128369): Die Staatsanwaltschaft hat das Beschwerderecht zu dem Zweck, im Fall des Fehlens der gesetzlichen Voraussetzungen eine Überprüfung und Fortführung des Verfahrens zu erwirken (hinreichend: `besteht`), nicht aber um bloß eine andere Diversionsform anzustreben (`ausgeschlossen`).
    * Rechtsprechung zu § 209. -/
def beschwerdeZweckZulaessig (g : Beschwerdegrund) (voraussetzungenFehlen : Wertung) : Ausgang :=
  match g with
  | .fehlenDerVoraussetzungen => vonWertungHinreichend voraussetzungenFehlen
  | .andereDiversionsform => .ausgeschlossen

/-- Rechtsprechung (RS0132562): Die Einschränkung des Beschwerderechts der Staatsanwaltschaft auf die Einwendung der Nichterfüllung der Bedingungen für eine endgültige Diversionsentscheidung greift nur, wenn in einer unangefochten gebliebenen oder vom Beschwerdegericht getroffenen Entscheidung über die vorläufige Verfahrenseinstellung die Diversionsvoraussetzungen bejaht wurden (notwendige Bedingung: sonst `ausgeschlossen`; sonst nicht geregelt).
    * Rechtsprechung zu § 209. -/
def einschraenkungBeschwerderechtGreift (voraussetzungenInUnangefochtenerOderBeschwerdegerichtlicherEntscheidungBejaht : Wertung) : Ausgang :=
  vonWertungNotwendig voraussetzungenInUnangefochtenerOderBeschwerdegerichtlicherEntscheidungBejaht

/-- § 209 Abs 3 Satz 1: Solange über eine Beschwerde gegen einen Beschluss, mit dem ein Antrag auf Einstellung des Strafverfahrens nach diesem Hauptstück abgewiesen wurde, noch nicht entschieden wurde, ist die Durchführung einer Hauptverhandlung nicht zulässig (`ausgeschlossen`, solange sie offen ist; sonst nicht geregelt).
    * @key p209/abs3/satz1 -/
def hauptverhandlungZulaessig (beschwerdeGegenAbweisungUnerledigt : Bool) : Ausgang :=
  if beschwerdeGegenAbweisungUnerledigt then .ausgeschlossen else .nichtGeregelt

/-- § 209 Abs 3 Satz 2: Eine Beschwerde gegen die nachträgliche Fortsetzung des Strafverfahrens hat aufschiebende Wirkung (`besteht`; die ausdrückliche Anordnung genügt § 87 Abs 3, Brücke zu `StPO.Beschluesse.aufschiebendeWirkung`).
    * @key p209/abs3/satz2 -/
def aufschiebendeWirkungGegenFortsetzung (beschwerdeGegenNachtraeglicheFortsetzung : Bool) : Ausgang :=
  if beschwerdeGegenNachtraeglicheFortsetzung then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0128395): Der Beschuldigte hat ein von den §§ 198 f garantiertes Recht auf ein Vorgehen nach dem 11. Hauptstück, nicht aber auf eine bestimmte Art diversioneller Erledigung. -/
inductive Gegenstand where
  | vorgehenNachHauptstueck
  | bestimmteArtDerErledigung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0128395): Das Recht auf ein Vorgehen nach dem 11. Hauptstück besteht, wenn die Voraussetzungen der §§ 198 f vorliegen (hinreichend); auf eine bestimmte Art diversioneller Erledigung hat der Beschuldigte kein Recht (`ausgeschlossen`).
    * Rechtsprechung zu § 208. -/
def rechtAufDiversion (g : Gegenstand) (voraussetzungenNach198f : Wertung) : Ausgang :=
  match g with
  | .vorgehenNachHauptstueck => vonWertungHinreichend voraussetzungenNach198f
  | .bestimmteArtDerErledigung => .ausgeschlossen

/-- Brücke zu `StPO.Diversion.ergebnis` (§§ 198 f): Die Voraussetzungen der §§ 198 f liegen vor (`ja`), wenn die Prüfung nach § 198 zu dem Ergebnis kommt, dass nach dem 11. Hauptstück vorzugehen ist; sonst fehlt eine Voraussetzung (`nein`: Sachverhalt nicht geklärt, Einstellung geht vor, Diversion unzulässig oder Bestrafung geboten). Der Fall ist ein Tatsachenbefund; die Wertungen darin stehen als Eingaben im Fall.
    * @key p209/abs1/satz1 -/
def voraussetzungenDerDiversionGegeben (f : Diversion.Fall) : Wertung :=
  Wertung.ofBool (decide (Diversion.ergebnis f = .diversionGeboten))

/-- Brücke zu `StPO.Diversion.fortsetzung` (§ 205 Abs 1 bis 3) und § 209 Abs 3 Satz 2: Die aufschiebende Wirkung der Beschwerde (`besteht`) knüpft an die nachträgliche Fortsetzung des Strafverfahrens; diese liegt vor, wenn die Prüfung nach § 205 `fortsetzen` ergibt. Bei einem endgültigen Rücktritt (`nurWiederaufnahme`), bei möglichem Absehen und ohne Fortsetzungsgrund liegt keine Fortsetzung nach § 205 vor (`nichtGeregelt`).
    * @key p209/abs3/satz2 -/
def aufschiebendeWirkungBeiFortsetzung (v : Diversion.Vorgang) : Ausgang :=
  aufschiebendeWirkungGegenFortsetzung (decide (Diversion.fortsetzung v = .fortsetzen))

/-- Die Art einer Entscheidung, für die geprüft wird, ob sie über die Stichhaltigkeit der Anklage entscheidet (RS0128231). -/
inductive Entscheidungsart where
  | diversionsentscheidung
  | sonstige
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0128231): Diversionsentscheidungen sind keine Entscheidungen über die Stichhaltigkeit der Anklage (`ausgeschlossen`); für sonstige Entscheidungen sagt der Rechtssatz nichts (nicht geregelt).
    * Rechtsprechung zu § 209. -/
def stichhaltigkeitEntschieden (e : Entscheidungsart) : Ausgang :=
  match e with
  | .diversionsentscheidung => .ausgeschlossen
  | .sonstige => .nichtGeregelt

/-- Wie ein Strafverfahren abgeschlossen worden ist (RS0132560). -/
inductive Abschluss where
  | verurteilung
  | freispruch
  | endgueltigeEinstellungNach198ff
  | vorlaeufigeEinstellung
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0132560): Voraussetzung für einen Verstoß gegen das Doppelverfolgungsverbot ist ein durch rechtskräftige Verurteilung oder rechtskräftigen Freispruch endgültig abgeschlossenes Verfahren; einem rechtskräftigen Freispruch steht die rechtskräftige endgültige Verfahrenseinstellung aus den in den §§ 198 ff genannten Gründen gleich. Notwendige Bedingung (`nichtGeregelt`, wenn sie erfüllt ist, sonst `ausgeschlossen`).
    * Rechtsprechung zu § 209. -/
def doppelverfolgungVoraussetzung (a : Abschluss) (rechtskraeftig : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (rechtskraeftig && (a = .verurteilung || a = .freispruch || a = .endgueltigeEinstellungNach198ff)))

/-! ## Beispiele -/

/-- Beispiele zu § 206. -/
theorem opfer_diversion_beispiele :
    opferrecht true true .interessenFoerdern = .besteht ∧ opferrecht true true .vertrauenspersonBeiziehen = .besteht ∧
    opferrecht true true .rechteInformation = .besteht ∧ opferrecht false true .rechteInformation = .nichtGeregelt ∧
    opferrecht true false .vertrauenspersonBeiziehen = .nichtGeregelt ∧
    zeitZurStellungnahme .nurOpferLitA .nein true false false = .besteht ∧
    zeitZurStellungnahme .beideFaelle .nein true false false = .nichtGeregelt ∧
    zeitZurStellungnahme .beideFaelle .nein true false true = .besteht ∧
    zeitZurStellungnahme .beideFaelle .nein false true true = .besteht ∧ zeitZurStellungnahme .beideFaelle .nein false false true = .nichtGeregelt ∧
    zeitZurStellungnahme .nurOpferLitA .nein false true true = .besteht ∧
    zeitZurStellungnahme .nurOpferLitA .nein false true false = .nichtGeregelt ∧
    zeitZurStellungnahme .nurOpferLitA .ja false false false = .besteht ∧
    zeitZurStellungnahme .nurOpferLitA .offen false false false = .offen ∧
    opferZuVerstaendigen .ja .nein = .besteht ∧ opferZuVerstaendigen .nein .ja = .besteht ∧
    opferZuVerstaendigen .nein .nein = .nichtGeregelt ∧ opferZuVerstaendigen .nein .offen = .offen := by
  decide

/-- Beispiele zu § 207. -/
theorem beschuldigter_information_beispiele :
    zuInformierenUeber true = some [.ruecktrittsvoraussetzungen, .zustimmungserfordernis, .fortsetzungVerlangen, .fortsetzungsumstaendeNach205Abs2, .pauschalkostenbeitragNach388] ∧ zuInformierenUeber false = none ∧
    (zuInformierenUeber true).map (fun l => l.contains .pauschalkostenbeitragNach388) = some true := by
  decide

/-- Beispiele zu § 208 Abs 1 und 2. -/
theorem abklaerung_beispiele :
    abklaerungErsuchen .staatsanwaltschaft true = .besteht ∧ abklaerungErsuchen .staatsanwaltschaft false = .nichtGeregelt ∧
    abklaerungErsuchen .gericht true = .nichtGeregelt ∧
    aenderungMoeglich true (.geldbetragNiedriger 50000 30000) .ja = .besteht ∧
    aenderungMoeglich true (.geldbetragNiedriger 30000 50000) .ja = .nichtGeregelt ∧
    aenderungMoeglich true (.geldbetragNiedriger 30000 30000) .ja = .nichtGeregelt ∧
    aenderungMoeglich true .anbotGeaendert .ja = .besteht ∧
    aenderungMoeglich false .anbotGeaendert .ja = .nichtGeregelt ∧
    aenderungMoeglich true .anbotGeaendert .nein = .nichtGeregelt ∧
    aenderungMoeglich true .anbotGeaendert .offen = .offen := by
  decide

/-- Beispiele zu § 208 Abs 3. -/
theorem verstaendigung_ruecktritt_beispiele :
    zuVerstaendigen .kriminalpolizei false = .besteht ∧ zuVerstaendigen .beschuldigter false = .besteht ∧
    zuVerstaendigen .opfer false = .besteht ∧ zuVerstaendigen .gericht true = .besteht ∧ zuVerstaendigen .gericht false = .nichtGeregelt ∧
    verstaendigendeStelle true = .gericht ∧ verstaendigendeStelle false = .staatsanwaltschaft ∧
    umstaendeDarzustellen true = .besteht ∧ umstaendeDarzustellen false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 209 Abs 1 und 2 (Wege, Beschlussfassung, Anhörung). -/
theorem beschluesse_diversion_beispiele :
    weg .ruecktritt false .ja = .besteht ∧ weg .ruecktritt true .ja = .nichtGeregelt ∧
    weg .einstellungsantrag true .ja = .besteht ∧ weg .einstellungsantrag false .ja = .nichtGeregelt ∧
    weg .ruecktritt false .nein = .nichtGeregelt ∧ weg .ruecktritt false .offen = .offen ∧
    beschlussfasser true false = .erkennendesGericht ∧ beschlussfasser true true = .schwurgerichtshof ∧
    beschlussfasser false false = .vorsitzender ∧ beschlussfasser false true = .vorsitzender ∧
    angebotZurKenntnis .vorBeschlussfassung = .nichtGeregelt ∧ angebotZurKenntnis .zustimmungNachBeschlussfassung = .ausgeschlossen ∧
    angebotZurKenntnis .unterblieben = .ausgeschlossen ∧
    aufklaerungUeberBeschwerderecht true = .besteht ∧ aufklaerungUeberBeschwerderecht false = .nichtGeregelt ∧
    beschlussNachAbs2 .nach199 = .besteht ∧ beschlussNachAbs2 .nach199Und204Abs3LetzterSatz = .besteht ∧ beschlussNachAbs2 .sonstige = .nichtGeregelt := by
  decide

/-- Beispiele zu § 209 Abs 2 Satz 3 und Abs 3 mit der Brücke zu § 87 Abs 3. -/
theorem beschwerde_diversion_beispiele :
    beschwerdeBerechtigt .staatsanwaltschaft = .besteht ∧ beschwerdeBerechtigt .beschuldigter = .ausgeschlossen ∧
    zustellungAnBeschuldigten false = .ausgeschlossen ∧ zustellungAnBeschuldigten true = .nichtGeregelt ∧
    hauptverhandlungZulaessig true = .ausgeschlossen ∧ hauptverhandlungZulaessig false = .nichtGeregelt ∧
    aufschiebendeWirkungGegenFortsetzung true = .besteht ∧ aufschiebendeWirkungGegenFortsetzung false = .nichtGeregelt ∧
    Beschluesse.aufschiebendeWirkung .ja = .nichtGeregelt := by
  decide

/-- Brücke zu `StPO.Diversion` (§§ 198 f): Das Recht auf ein Vorgehen nach dem 11. Hauptstück besteht genau dann, wenn die Prüfung nach § 198 ergibt, dass nach dem 11. Hauptstück vorzugehen ist (RS0128395: hinreichende Bedingung, `besteht`; fehlt sie, `nichtGeregelt`, kein Umkehrschluss auf ein fehlendes Recht). -/
theorem recht_auf_diversion_gdw_diversion_geboten (f : Diversion.Fall) :
    rechtAufDiversion .vorgehenNachHauptstueck (voraussetzungenDerDiversionGegeben f) = .besteht ↔ Diversion.ergebnis f = .diversionGeboten := by
  unfold rechtAufDiversion voraussetzungenDerDiversionGegeben
  by_cases h : Diversion.ergebnis f = .diversionGeboten <;> simp [h, vonWertungHinreichend, Wertung.ofBool]

/-- Beispiele zu den Brücken zu `StPO.Diversion`: Körperverletzung mit sechs Monaten bis fünf Jahren Strafdrohung (§ 198 Abs 2 Z 1: gerade noch zulässig) gibt das Recht auf das Vorgehen; bei schwerer Schuld (Z 2) oder sechs Jahren Höchstmaß nicht (`nichtGeregelt`); bei nicht geklärtem Sachverhalt ebenfalls nicht. Die nachträgliche Fortsetzung nach § 205 Abs 2 Z 1 (Leistung fehlt) hat aufschiebende Wirkung der Beschwerde; nach endgültigem Rücktritt oder ohne Fortsetzungsgrund gibt es keine Fortsetzung nach § 205. -/
theorem diversion_bruecke_beispiele :
    rechtAufDiversion .vorgehenNachHauptstueck (voraussetzungenDerDiversionGegeben { drohung := .freiheitsstrafeMonate 6 60 }) = .besteht ∧
    rechtAufDiversion .vorgehenNachHauptstueck (voraussetzungenDerDiversionGegeben { drohung := .freiheitsstrafeMonate 6 72 }) = .nichtGeregelt ∧
    rechtAufDiversion .vorgehenNachHauptstueck (voraussetzungenDerDiversionGegeben { drohung := .freiheitsstrafeMonate 0 12, schwereSchuld := true }) = .nichtGeregelt ∧
    rechtAufDiversion .vorgehenNachHauptstueck (voraussetzungenDerDiversionGegeben { drohung := .freiheitsstrafeMonate 0 12, sachverhaltGeklaert := false }) = .nichtGeregelt ∧
    rechtAufDiversion .bestimmteArtDerErledigung (voraussetzungenDerDiversionGegeben { drohung := .freiheitsstrafeMonate 6 60 }) = .ausgeschlossen ∧
    aufschiebendeWirkungBeiFortsetzung { leistungFehlt := true } = .besteht ∧
    aufschiebendeWirkungBeiFortsetzung { endgueltigZurueckgetreten := true, leistungFehlt := true } = .nichtGeregelt ∧
    aufschiebendeWirkungBeiFortsetzung { pflichtenVerletzt := true, absehenVertretbar := true } = .nichtGeregelt ∧
    aufschiebendeWirkungBeiFortsetzung {} = .nichtGeregelt := by
  decide

/-- Beispiele zu den Rechtssätzen (Beschwerdezweck, Einschränkung, Recht auf Diversion, Stichhaltigkeit, Doppelverfolgung). -/
theorem rechtsprechung_diversion_beispiele :
    beschwerdeZweckZulaessig .fehlenDerVoraussetzungen .ja = .besteht ∧ beschwerdeZweckZulaessig .fehlenDerVoraussetzungen .nein = .nichtGeregelt ∧
    beschwerdeZweckZulaessig .andereDiversionsform .ja = .ausgeschlossen ∧
    einschraenkungBeschwerderechtGreift .ja = .nichtGeregelt ∧ einschraenkungBeschwerderechtGreift .nein = .ausgeschlossen ∧
    einschraenkungBeschwerderechtGreift .offen = .offen ∧
    rechtAufDiversion .vorgehenNachHauptstueck .ja = .besteht ∧ rechtAufDiversion .vorgehenNachHauptstueck .nein = .nichtGeregelt ∧
    rechtAufDiversion .bestimmteArtDerErledigung .ja = .ausgeschlossen ∧
    stichhaltigkeitEntschieden .diversionsentscheidung = .ausgeschlossen ∧ stichhaltigkeitEntschieden .sonstige = .nichtGeregelt ∧
    doppelverfolgungVoraussetzung .verurteilung true = .nichtGeregelt ∧ doppelverfolgungVoraussetzung .freispruch true = .nichtGeregelt ∧
    doppelverfolgungVoraussetzung .endgueltigeEinstellungNach198ff true = .nichtGeregelt ∧
    doppelverfolgungVoraussetzung .endgueltigeEinstellungNach198ff false = .ausgeschlossen ∧
    doppelverfolgungVoraussetzung .vorlaeufigeEinstellung true = .ausgeschlossen ∧
    doppelverfolgungVoraussetzung .sonstiger true = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.DiversionBestimmungen
