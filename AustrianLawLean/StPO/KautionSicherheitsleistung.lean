import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Diversion

/-!
# Sicherheitsleistung bei der Festnahme und Kaution (§§ 172a, 180, 181 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 172a (`NOR40173768`), § 180 (`NOR40050639`), § 181 (`NOR40050640`).

Das Modul rechnet, **wann der Beschuldigte bei der Festnahme zur Sicherheitsleistung aufgefordert werden kann** und wer sie anordnet und einhebt (§ 172a Abs 1 und 2), **wann die Sicherheit frei wird** (§ 172a Abs 3, § 181 Abs 2),
**wann sie für verfallen zu erklären ist** und was darauf folgt (§ 172a Abs 4, § 180 Abs 4 und 5), **wann der Untersuchungshäftling gegen Kaution oder Bürgschaft freizulassen ist** (§ 180 Abs 1; Grundlage ist der Haftgrund nach `StPO.Haft.haftgrund`),
wie die Sicherheit **bemessen und geleistet** wird (§ 180 Abs 2 und 3) und **wann der Beschuldigte trotz Sicherheit festzunehmen** ist (§ 181 Abs 1). Die Höhe der Sicherheit selbst (Geldbetrag) ist eine Entscheidung des Gerichts und nicht gerechnet.

Zitate:
* **§ 172a StPO:**
  * § 172a Abs 1: „Der Auftrag an den Beschuldigten, eine angemessene Sicherheit zur Sicherstellung der Durchführung des Strafverfahrens, der Zahlung der zu erwartenden Geldstrafe und der Kosten des Verfahrens sowie der dem Opfer zustehenden Entschädigung (§ 67 Abs. 1) zu leisten, ist zulässig, wenn der Beschuldigte einer bestimmten Straftat dringend verdächtig ist sowie zur Sache, zum Tatverdacht und zu den Voraussetzungen der Sicherheitsleistung vernommen wurde und auf Grund bestimmter Tatsachen zu besorgen ist, dass sich der Beschuldigte dem Verfahren entziehen oder die Durchführung des Strafverfahrens sonst offenbar unmöglich oder wesentlich erschwert sein werde.“
  * § 172a Abs 2 Satz 1: „Die Sicherheitsleistung und deren Höhe sind von der Staatsanwaltschaft anzuordnen und von der Kriminalpolizei durchzuführen.“
  * § 172a Abs 2 Satz 2: „Für den Fall, dass die aufgetragene Sicherheitsleistung nicht unverzüglich in barem Geld erfolgt, hat die Kriminalpolizei Gegenstände zwangsweise sicherzustellen, die der Beschuldigte mit sich führt, die ihm allem Anschein nach gehören und deren Wert nach Möglichkeit die Höhe des zulässigen Betrags der Sicherheit nicht übersteigt.“
  * § 172a Abs 2 Satz 3: „Die Kriminalpolizei hat der Staatsanwaltschaft die Ergebnisse der Ermittlungen samt der übergebenen Sicherheit oder den sichergestellten Gegenständen unverzüglich zu übermitteln.“
  * § 172a Abs 3 Satz 1: „Die Sicherheit wird frei, sobald das Strafverfahren rechtswirksam beendet ist, im Fall der Verurteilung des Angeklagten jedoch erst, sobald er die Geldstrafe und die ihm auferlegten Kosten des Verfahrens und gegebenenfalls dem Privatbeteiligten die im Strafurteil zugesprochene Entschädigung gezahlt sowie im Fall einer nicht bedingt nachgesehenen Geld – oder Freiheitsstrafe die Freiheitsstrafe angetreten hat.“
  * § 172a Abs 3 Satz 2: „Als Sicherheit sichergestellte Gegenstände und Vermögenswerte werden auch frei, sobald der Beschuldigte die aufgetragene Sicherheit in Geld erlegt oder ein Dritter, dem keine Beteiligung an der Tat zur Last liegt, Rechte an den Gegenständen oder Vermögenswerten glaubhaft macht.“
  * § 172a Abs 4 Satz 1: „Die Sicherheit ist vom Gericht auf Antrag der Staatsanwaltschaft oder von Amts wegen mit Beschluss für verfallen zu erklären, wenn sich der Beschuldigte dem Verfahren oder der Vollstreckung der Strafe und der Kosten des Verfahrens oder der Zahlung der Entschädigung an den Privatbeteiligten entzieht, insbesondere dadurch, dass er eine Ladung oder die Aufforderung zum Strafantritt oder Zahlung der Geldstrafe oder der Kosten des Verfahrens nicht befolgt.“
  * § 172a Abs 4 Satz 2: „§ 180 Abs. 4 letzter Satz und Abs. 5 gelten sinngemäß.“
* **§ 180 StPO:**
  * § 180 Abs 1: „Gegen Kaution oder Bürgschaft sowie gegen Ablegung der im § 173 Abs. 5 Z 1 und 2 erwähnten Gelöbnisse kann der Beschuldigte freigelassen werden, sofern ausschließlich der Haftgrund der Fluchtgefahr (§ 173 Abs. 2 Z 1) vorliegt; dies hat zu erfolgen, wenn die Straftat nicht strenger als mit fünfjähriger Freiheitsstrafe bedroht ist.“
  * § 180 Abs 2: „Die Höhe der Sicherheitsleistung ist vom Gericht auf Antrag der Staatsanwaltschaft unter Bedachtnahme auf das Gewicht der dem Beschuldigten angelasteten Straftat, seine persönlichen und wirtschaftlichen Verhältnisse sowie das Vermögen der Person zu bestimmen, welche die Sicherheit leistet.“
  * § 180 Abs 3 Satz 1: „Die Sicherheit ist entweder in barem Geld oder in mündelsicheren Wertpapieren, nach dem Börsekurs des Erlagstages berechnet, gerichtlich zu hinterlegen oder durch Belastung oder Verpfändung von Liegenschaften oder Rechten, die in einem öffentlichen Buch eingetragen sind, oder durch taugliche Bürgen (§ 1374 ABGB), die sich zugleich als Zahler verpflichten, zu leisten.“
  * § 180 Abs 3 Satz 2: „Wenn besondere Umstände den Verdacht nahe legen, dass die angebotene Sicherheit aus einer Straftat des Beschuldigten herrührt, hat das Gericht vor der Annahme der Sicherheitsleistung Ermittlungen über die Redlichkeit der Herkunft zu veranlassen.“
  * § 180 Abs 4 Satz 1: „Die Sicherheit ist vom Gericht auf Antrag der Staatsanwaltschaft oder von Amts wegen mit Beschluss für verfallen zu erklären, wenn sich der Beschuldigte dem Verfahren oder, im Fall der Verurteilung zu einer nicht bedingt nachgesehenen Freiheitsstrafe, dem Antritt dieser Strafe entzieht, insbesondere dadurch, dass er sich ohne Erlaubnis von seinem Wohnort entfernt oder eine Ladung nicht befolgt.“
  * § 180 Abs 4 Satz 2: „Diese Ladung und der Beschluss über den Verfall sind dem Beschuldigten im Falle seiner Nichtauffindung nach § 8 Abs. 2 des Zustellgesetzes zuzustellen.“
  * § 180 Abs 5: „Mit Rechtskraft des Beschlusses nach Abs. 4 ist die verfallene Sicherheit für den Bund einzuziehen, doch hat das Opfer das Recht zu verlangen, dass seine Entschädigungsansprüche aus der Sicherheit oder ihrem Verwertungserlös vorrangig befriedigt werden.“
* **§ 181 StPO:**
  * § 181 Abs 1: „Wenn der Beschuldigte nach seiner Freilassung gegen Sicherheit seine Flucht vorbereitet oder wenn neue Umstände hervorkommen, die seine Verhaftung erfordern, so ist er ungeachtet der Sicherheit festzunehmen, doch wird in diesen Fällen die Sicherheitsleistung frei.“
  * § 181 Abs 2: „Dasselbe ist der Fall, sobald das Strafverfahren rechtswirksam beendet ist, bei Verurteilung zu einer nicht bedingt nachgesehenen Freiheitsstrafe aber erst, sobald der Verurteilte die Strafe angetreten hat.“
  * § 181 Abs 3: „Über die Freigabe der Sicherheit entscheidet das Gericht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 172a: 0 Treffer, § 180: 155 Treffer (10 gelesen), § 181: 36 Treffer (10 gelesen). Nicht abgefragt: VwGH und VfGH. ‚0 Treffer‘ heißt nur, dass unter der Norm ‚StPO §172a‘ nichts verzeichnet ist.

Gelesen und nicht übernommen: Die zehn Rechtssätze zu § 180 und die zehn zu § 181 nennen die Bestimmungen in der früheren Zählung der StPO (vor dem Strafprozessreformgesetz): Der frühere § 180 ist der heutige § 173 (Haftgründe), der frühere § 181 der heutige § 175 (Haftfristen), der frühere § 179 der heutige § 174. Die Kaution ist heute § 180; die gelesenen Rechtssätze betreffen sie nicht.

* § 180 (früher § 173): RS0061296, RS0118185, RS0116422, RS0117806, RS0120790, RS0061107, RS0120049, RS0117747, RS0061132, RS0108401 (alle OGH): Grundrechtsbeschwerde, dringender Tatverdacht, gelindere Mittel, Verhältnismäßigkeit der Haftdauer; sie gehören zu `StPO.Haft` (§ 173).
* § 181 (früher § 175, Haftfristen): RS0109708, RS0097630, RS0109169, RS0098186, RS0109313, RS0107397, RS0119507, RS0097642, RS0121627, RS0097664 (alle OGH): Haftfrist, Mitteilung der Haftfrist, Haftverhandlung; sie gehören zu `StPO.Haft` (§ 175) und `StPO.Haftverhandlung`.

## Spannungen

Keine Spannung zwischen Rechtssätzen (keiner der gelesenen betrifft die geltende Fassung der §§ 172a, 180, 181).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sofern ausschließlich der Haftgrund der Fluchtgefahr vorliegt‘ (§ 180 Abs 1):** ‚Sofern‘ schränkt die Befugnis ein; liegt auch ein anderer Haftgrund vor, ist die Freilassung gegen Kaution ausgeschlossen (die Befugnis fehlt, `ausgeschlossen`). Liegt gar kein Haftgrund vor, gibt es keine Haft und die Vorschrift sagt nichts (`nichtGeregelt`). ‚Dies hat zu erfolgen‘ (Satz 2) ist eine Pflicht bei Drohung bis zu fünf Jahren Freiheitsstrafe; sie ist hinreichend, das Gegenteil (über fünf Jahre) macht aus der Pflicht eine Befugnis, nicht ein Verbot.
* **‚Fluchtgefahr (§ 173 Abs 2 Z 1)‘:** gerechnet wird `Haft.fluchtgefahrAnnehmbar` (einschließlich der Ausnahme des § 173 Abs 3), nicht die rohe Eingabe.
* **‚Erst, sobald‘ (§ 172a Abs 3 Satz 1):** ‚Erst‘ ist eine notwendige Bedingung (ohne die Zahlung wird die Sicherheit bei Verurteilung nicht frei: `ausgeschlossen`); ‚sobald‘ allein genügt für die Freigabe nach Beendigung ohne Verurteilung (`besteht`).
* **‚Nach Möglichkeit‘ (§ 172a Abs 2 Satz 2):** Der Wert der sichergestellten Gegenstände soll den zulässigen Betrag nicht übersteigen; das ist ein Sollen für die Auswahl, keine Voraussetzung der Pflicht zur Sicherstellung, und geht nicht in die Rechnung ein.
* **‚Entziehen‘ (§ 172a Abs 4, § 180 Abs 4):** Ob sich der Beschuldigte dem Verfahren entzieht, ist eine Wertung und wird als Eingabe übergeben.

## Befunde

* **Sicherheitsleistung bei Festnahme (`sicherheit_172a_beispiele`):** Der Auftrag ist bei dringendem Tatverdacht, Vernehmung und Besorgnis des Entziehens zulässig; angeordnet von der Staatsanwaltschaft, durchgeführt von der Kriminalpolizei; Sicherstellung mitgeführter Gegenstände, wenn nicht unverzüglich bar bezahlt wird.
* **Freiwerden und Verfall (`freiwerden_beispiele`, `verfall_kaution_beispiele`):** Bei Verurteilung wird die Sicherheit erst nach Zahlung und, bei unbedingter Freiheitsstrafe, nach Strafantritt frei (§ 172a Abs 3) bzw. nach Antritt der Freiheitsstrafe (§ 181 Abs 2).
* **Kaution (`kaution_180_beispiele`, `kaution_setzt_haftgrund_voraus`):** Gegen Sicherheit freizulassen, wenn ausschließlich Fluchtgefahr vorliegt und die Strafdrohung fünf Jahre nicht übersteigt; die Brücke zu `Haft.haftgrund` ist bewiesen.
* **Festnahme trotz Sicherheit (`festnahme_trotz_sicherheit_beispiele`):** Bei Fluchtvorbereitung oder neuen Umständen (`festnahmeTrotzSicherheit`); die Sicherheit wird dann frei (`sicherheitFrei181Abs1`, zweiter Halbsatz des Abs 1).

**Annahmen:** Alle Wertungen sind Eingaben. Die Höhe der Sicherheit und die Bemessungsgesichtspunkte des § 180 Abs 2 gehen nicht ein (Ermessen des Gerichts).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 80 Mutanten, 64 gültig, 60 getötet, 4 überlebt, 16 ungültig. Die 4 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Höhe der Sicherheit, die gerichtliche Hinterlegung und der Börsekurs der Wertpapiere (§ 180 Abs 3 Satz 1), die Taugsamkeit der Bürgen nach § 1374 ABGB im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 172a, 180, 181 StPO | `sicherheit_172a_beispiele`, `freiwerden_beispiele`, `verfall_kaution_beispiele`, `kaution_180_beispiele`, `kaution_setzt_haftgrund_voraus`, `sicherheitsarten_beispiele`, `festnahme_trotz_sicherheit_beispiele`

namespace AustrianLawLean.StPO.KautionSicherheitsleistung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Diversion (hoechstmassUeber)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 172a: Sicherheitsleistung bei der Festnahme -/

/-- § 172a Abs 1: Der Auftrag an den Beschuldigten, eine angemessene Sicherheit zu leisten (zur Sicherstellung der Durchführung des Strafverfahrens, der Zahlung der zu erwartenden Geldstrafe und der Kosten sowie der dem Opfer zustehenden Entschädigung), ist zulässig, wenn der Beschuldigte einer bestimmten Straftat dringend verdächtig ist, zur Sache, zum Tatverdacht und zu den Voraussetzungen der Sicherheitsleistung vernommen wurde und auf Grund bestimmter Tatsachen zu besorgen ist, dass er sich dem Verfahren entziehen oder die Durchführung des Verfahrens sonst offenbar unmöglich oder wesentlich erschwert sein werde. Hinreichend (Ermächtigung, kein ‚nur‘): alle drei zusammen (Kleene-„und“) ergeben `besteht`, sonst `nichtGeregelt`, offen `offen`.
    * @key p172a/abs1 -/
def sicherheitsauftragZulaessig (dringenderTatverdacht vernommen besorgnisEntziehen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und dringenderTatverdacht (Wertung.und vernommen besorgnisEntziehen))

/-- § 172a Abs 2 Satz 1: Die Sicherheitsleistung und deren Höhe sind von der Staatsanwaltschaft anzuordnen (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p172a/abs2/satz1 -/
def sicherheitAnordnendeStelle (s : Stelle) : Ausgang :=
  if s = .staatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 172a Abs 2 Satz 1 zweiter Teil: Die Sicherheitsleistung ist von der Kriminalpolizei durchzuführen (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p172a/abs2/satz1 -/
def sicherheitDurchfuehrendeStelle (s : Stelle) : Ausgang :=
  if s = .kriminalpolizei then .besteht else .nichtGeregelt

/-- § 172a Abs 2 Satz 2: Erfolgt die aufgetragene Sicherheitsleistung nicht unverzüglich in barem Geld, so hat die Kriminalpolizei Gegenstände zwangsweise sicherzustellen, die der Beschuldigte mit sich führt und die ihm allem Anschein nach gehören. Pflicht (`besteht`), wenn nicht bar bezahlt wird und der Gegenstand mitgeführt wird und anscheinend dem Beschuldigten gehört; sonst `nichtGeregelt`. (Der Wert ‚nach Möglichkeit‘ geht nicht ein.)
    * @key p172a/abs2/satz2 -/
def gegenstandSicherzustellen (barUnverzueglich mitgefuehrt anscheinendBeschuldigtem : Bool) : Ausgang :=
  if !barUnverzueglich && mitgefuehrt && anscheinendBeschuldigtem then .besteht else .nichtGeregelt

/-- § 172a Abs 2 Satz 3: Die Ergebnisse der Ermittlungen samt der übergebenen Sicherheit oder den sichergestellten Gegenständen sind der Staatsanwaltschaft unverzüglich zu übermitteln: Pflicht (`besteht`) der Kriminalpolizei gegenüber der Staatsanwaltschaft; für andere Paare sagt der Satz nichts.
    * @key p172a/abs2/satz3 -/
def uebermittlungPflicht (von an : Stelle) : Ausgang :=
  if von = .kriminalpolizei && an = .staatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 172a Abs 3 Satz 1: Die Sicherheit wird frei, sobald das Strafverfahren rechtswirksam beendet ist, im Fall der Verurteilung jedoch erst, sobald der Verurteilte die Geldstrafe und die Verfahrenskosten (und gegebenenfalls die Entschädigung des Privatbeteiligten) gezahlt hat, und im Fall einer nicht bedingt nachgesehenen Freiheitsstrafe diese angetreten hat. Ohne Beendigung sagt der Satz nichts (`nichtGeregelt`); bei Beendigung ohne Verurteilung `besteht`; bei Verurteilung `besteht`, wenn gezahlt ist und (bei unbedingter Freiheitsstrafe) die Strafe angetreten ist, sonst `ausgeschlossen` (‚erst‘).
    * @key p172a/abs3/satz1 -/
def sicherheitFrei172a (beendet verurteilt gezahlt unbedingteFreiheitsstrafe strafeAngetreten : Bool) : Ausgang :=
  if !beendet then .nichtGeregelt
  else if !verurteilt then .besteht
  else if gezahlt && (!unbedingteFreiheitsstrafe || strafeAngetreten) then .besteht
  else .ausgeschlossen

/-- § 172a Abs 3 Satz 2: Als Sicherheit sichergestellte Gegenstände und Vermögenswerte werden auch frei, sobald der Beschuldigte die aufgetragene Sicherheit in Geld erlegt oder ein Dritter, dem keine Beteiligung an der Tat zur Last liegt, Rechte an den Gegenständen oder Vermögenswerten glaubhaft macht. Hinreichend: Erlag oder glaubhaft gemachte Rechte eines unbeteiligten Dritten ergeben `besteht`; sonst `nichtGeregelt`.
    * @key p172a/abs3/satz2 -/
def sichergestellteGegenstaendeFrei (geldErlegt dritterMachtRechteGlaubhaft dritterOhneBeteiligung : Bool) : Ausgang :=
  if geldErlegt || (dritterMachtRechteGlaubhaft && dritterOhneBeteiligung) then .besteht else .nichtGeregelt

/-- § 172a Abs 4 Satz 1 und § 180 Abs 4 Satz 1: Die Sicherheit ist vom Gericht auf Antrag der Staatsanwaltschaft oder von Amts wegen mit Beschluss für verfallen zu erklären, wenn sich der Beschuldigte dem Verfahren oder dem Strafantritt (bei der Kaution) bzw. der Vollstreckung der Strafe, der Kosten oder der Zahlung der Entschädigung (bei der Sicherheit nach § 172a) entzieht. Pflicht (`besteht`) bei dieser Wertung (Kleene-„oder“ der Entziehungsformen); sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p172a/abs4/satz1
    * @key p180/abs4/satz1 -/
def verfallZuErklaeren (entziehtVerfahren entziehtStrafvollstreckungOderZahlung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder entziehtVerfahren entziehtStrafvollstreckungOderZahlung)

/-- Wer für den Verfall zuständig ist: das Gericht (Beschluss auf Antrag der Staatsanwaltschaft oder von Amts wegen). -/
def verfallZustaendig (s : Stelle) : Ausgang :=
  if s = .gericht then .besteht else .nichtGeregelt

/-- Zustellart für Ladung und Verfallsbeschluss: § 172a Abs 4 Satz 2 mit § 180 Abs 4 Satz 2: Diese Ladung und der Beschluss über den Verfall sind dem Beschuldigten im Fall seiner Nichtauffindung nach § 8 Abs 2 des Zustellgesetzes zuzustellen. Hinreichend: bei Nichtauffindung `besteht`; sonst `nichtGeregelt`.
    * @key p180/abs4/satz2
    * @key p172a/abs4/satz2 -/
def zustellungNachZustG8Abs2 (nichtAufgefunden : Bool) : Ausgang :=
  if nichtAufgefunden then .besteht else .nichtGeregelt

/-- § 180 Abs 5 Satz 1 (mit § 172a Abs 4 Satz 2): Mit Rechtskraft des Verfallsbeschlusses ist die verfallene Sicherheit für den Bund einzuziehen: Pflicht (`besteht`) ab Rechtskraft; vorher `nichtGeregelt`.
    * @key p180/abs5 -/
def einziehungFuerBund (beschlussRechtskraeftig : Bool) : Ausgang :=
  if beschlussRechtskraeftig then .besteht else .nichtGeregelt

/-- § 180 Abs 5 letzter Teil: Das Opfer hat das Recht, zu verlangen, dass seine Entschädigungsansprüche aus der Sicherheit oder ihrem Verwertungserlös vorrangig befriedigt werden: das Recht (`besteht`) besteht, wenn das Opfer es verlangt und der Beschluss rechtskräftig ist; sonst `nichtGeregelt`.
    * @key p180/abs5 -/
def opferVorrang (beschlussRechtskraeftig opferVerlangt : Bool) : Ausgang :=
  if beschlussRechtskraeftig && opferVerlangt then .besteht else .nichtGeregelt

/-! ## § 180: Kaution -/

/-- Die Art der Freilassung gegen Sicherheit nach § 180 Abs 1: Pflicht, Befugnis, ausgeschlossen oder nicht geregelt (kein Haftgrund, keine Haft). -/
inductive Freilassungsgrad where
  | geboten
  | zulaessig
  | ausgeschlossen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 180 Abs 1: Gegen Kaution oder Bürgschaft sowie gegen Gelöbnisse nach § 173 Abs 5 Z 1 und 2 kann der Beschuldigte freigelassen werden, sofern ausschließlich Fluchtgefahr vorliegt; dies hat zu erfolgen, wenn die Straftat nicht strenger als mit fünfjähriger Freiheitsstrafe bedroht ist. Grundlage ist `Haft.haftgrund`: ohne Haftgrund `nichtGeregelt`; liegt neben der Fluchtgefahr (nach der Ausnahme des § 173 Abs 3, `Haft.fluchtgefahrAnnehmbar`) ein anderer Haftgrund vor, `ausgeschlossen` (‚sofern ausschließlich‘); sonst `geboten` bei Drohung bis zu 60 Monaten und `zulaessig` darüber.
    * @key p180/abs1 -/
def freilassungGegenSicherheit (l : Haft.Haftlage) : Freilassungsgrad :=
  if !Haft.haftgrund l then .nichtGeregelt
  else if Haft.fluchtgefahrAnnehmbar l && !l.verdunkelungsgefahr && !Haft.tatbegehungAnnehmbar l then
    (if hoechstmassUeber l.drohung 60 then .zulaessig else .geboten)
  else .ausgeschlossen

/-- Brücke zu `Haft`: Wo § 180 Abs 1 etwas regelt (Pflicht, Befugnis oder Ausschluss), liegt ein Haftgrund nach `Haft.haftgrund` vor. -/
theorem kaution_setzt_haftgrund_voraus (l : Haft.Haftlage) (h : freilassungGegenSicherheit l ≠ .nichtGeregelt) :
    Haft.haftgrund l = true := by
  unfold freilassungGegenSicherheit at h
  cases hg : Haft.haftgrund l <;> simp_all

/-- § 180 Abs 2: Die Höhe der Sicherheitsleistung ist vom Gericht auf Antrag der Staatsanwaltschaft zu bestimmen (unter Bedachtnahme auf das Gewicht der Tat, die persönlichen und wirtschaftlichen Verhältnisse des Beschuldigten und das Vermögen des Leistenden): Das Gericht bestimmt (`besteht`) nur mit Antrag der Staatsanwaltschaft; ohne Antrag oder für andere Stellen `nichtGeregelt`. Die Bemessung selbst ist nicht gerechnet.
    * @key p180/abs2 -/
def hoeheBestimmt (s : Stelle) (antragDerStaatsanwaltschaft : Bool) : Ausgang :=
  if s = .gericht && antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- Die Arten der Sicherheit nach § 180 Abs 3 Satz 1: bares Geld, mündelsichere Wertpapiere (gerichtlich zu hinterlegen), Belastung oder Verpfändung von Liegenschaften oder Rechten in einem öffentlichen Buch, taugliche Bürgen (§ 1374 ABGB), die sich zugleich als Zahler verpflichten, oder eine andere Art. -/
inductive Sicherheitsart where
  | bargeld
  | muendelsichereWertpapiere
  | belastungOeffentlichesBuch
  | buerge (tauglich zahlerverpflichtet : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 180 Abs 3 Satz 1: Die Sicherheit ist entweder in barem Geld oder mündelsicheren Wertpapieren (gerichtlich zu hinterlegen) oder durch Belastung oder Verpfändung von Liegenschaften oder Rechten, die in einem öffentlichen Buch eingetragen sind, oder durch taugliche Bürgen, die sich zugleich als Zahler verpflichten, zu leisten. Die genannten Arten (mit tauglichem, als Zahler verpflichtetem Bürgen) ergeben `besteht`; ein nicht tauglicher oder nicht als Zahler verpflichteter Bürge und jede andere Art sind nicht geregelt (`nichtGeregelt`; kein ‚nur‘).
    * @key p180/abs3/satz1 -/
def sicherheitsartGenuegt : Sicherheitsart → Ausgang
  | .bargeld => .besteht
  | .muendelsichereWertpapiere => .besteht
  | .belastungOeffentlichesBuch => .besteht
  | .buerge tauglich zahler => if tauglich && zahler then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- § 180 Abs 3 Satz 2: Legen besondere Umstände den Verdacht nahe, dass die angebotene Sicherheit aus einer Straftat des Beschuldigten herrührt, so hat das Gericht vor der Annahme Ermittlungen über die Redlichkeit der Herkunft zu veranlassen: Pflicht bei diesem (als Wertung übergebenen) Verdacht, sonst `nichtGeregelt`.
    * @key p180/abs3/satz2 -/
def herkunftErmittlungPflicht (verdachtNahegelegt : Wertung) : Ausgang :=
  vonWertungHinreichend verdachtNahegelegt

/-! ## § 181: Festnahme trotz Sicherheit, Freigabe -/

/-- § 181 Abs 1 erster Teil: Bereitet der Beschuldigte nach der Freilassung gegen Sicherheit seine Flucht vor oder kommen neue Umstände hervor, die seine Verhaftung erfordern, so ist er ungeachtet der Sicherheit festzunehmen. Hinreichend: einer der beiden Fälle ergibt `besteht` (Kleene-„oder“), sonst `nichtGeregelt`. Das Freiwerden der Sicherheit in diesen Fällen (zweiter Halbsatz) rechnet `sicherheitFrei181Abs1`.
    * @key p181/abs1 -/
def festnahmeTrotzSicherheit (fluchtVorbereitet neueUmstaendeErfordernVerhaftung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder fluchtVorbereitet neueUmstaendeErfordernVerhaftung)

/-- § 181 Abs 1 zweiter Halbsatz: ‚Doch wird in diesen Fällen die Sicherheitsleistung frei‘: In den Fällen, in denen der Beschuldigte ungeachtet der Sicherheit festzunehmen ist (Fluchtvorbereitung oder neue Umstände, die die Verhaftung erfordern), wird die Sicherheit frei (`besteht`; dieselben Bedingungen wie bei `festnahmeTrotzSicherheit`, Kleene-„oder“); sonst sagt der Halbsatz nichts (`nichtGeregelt`), bei offener Wertung `offen`. Anders als bei der Beendigung des Verfahrens (Abs 2, `sicherheitFrei181`) kommt es auf Verurteilung und Strafantritt nicht an.
    * @key p181/abs1 -/
def sicherheitFrei181Abs1 (fluchtVorbereitet neueUmstaendeErfordernVerhaftung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder fluchtVorbereitet neueUmstaendeErfordernVerhaftung)

/-- § 181 Abs 2: Dasselbe (Freiwerden der Sicherheit) ist der Fall, sobald das Strafverfahren rechtswirksam beendet ist, bei Verurteilung zu einer nicht bedingt nachgesehenen Freiheitsstrafe aber erst, sobald der Verurteilte die Strafe angetreten hat. Ohne Beendigung `nichtGeregelt`; bei Beendigung ohne unbedingte Freiheitsstrafe `besteht`, mit unbedingter Freiheitsstrafe `besteht` erst nach Strafantritt, vorher `ausgeschlossen`.
    * @key p181/abs2 -/
def sicherheitFrei181 (beendet unbedingteFreiheitsstrafe strafeAngetreten : Bool) : Ausgang :=
  if !beendet then .nichtGeregelt
  else if !unbedingteFreiheitsstrafe || strafeAngetreten then .besteht
  else .ausgeschlossen

/-- § 181 Abs 3: Über die Freigabe der Sicherheit entscheidet das Gericht (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p181/abs3 -/
def freigabeEntscheidet (s : Stelle) : Ausgang :=
  if s = .gericht then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 172a Abs 1 und 2: Der Auftrag braucht alle drei Voraussetzungen; die Staatsanwaltschaft ordnet an, die Kriminalpolizei führt durch; Sicherstellung nur, wenn nicht unverzüglich bar bezahlt wird und der Gegenstand mitgeführt wird und anscheinend dem Beschuldigten gehört. -/
theorem sicherheit_172a_beispiele :
    sicherheitsauftragZulaessig .ja .ja .ja = .besteht ∧ sicherheitsauftragZulaessig .ja .ja .nein = .nichtGeregelt ∧
    sicherheitsauftragZulaessig .ja .nein .ja = .nichtGeregelt ∧ sicherheitsauftragZulaessig .nein .ja .ja = .nichtGeregelt ∧
    sicherheitsauftragZulaessig .ja .ja .offen = .offen ∧
    sicherheitAnordnendeStelle .staatsanwaltschaft = .besteht ∧ sicherheitAnordnendeStelle .gericht = .nichtGeregelt ∧
    sicherheitDurchfuehrendeStelle .kriminalpolizei = .besteht ∧ sicherheitDurchfuehrendeStelle .staatsanwaltschaft = .nichtGeregelt ∧
    gegenstandSicherzustellen false true true = .besteht ∧ gegenstandSicherzustellen true true true = .nichtGeregelt ∧
    gegenstandSicherzustellen false false true = .nichtGeregelt ∧ gegenstandSicherzustellen false true false = .nichtGeregelt ∧
    uebermittlungPflicht .kriminalpolizei .staatsanwaltschaft = .besteht ∧ uebermittlungPflicht .staatsanwaltschaft .gericht = .nichtGeregelt ∧
    uebermittlungPflicht .kriminalpolizei .gericht = .nichtGeregelt ∧ uebermittlungPflicht .staatsanwaltschaft .staatsanwaltschaft = .nichtGeregelt := by
  decide

/-- Beispiele zum Freiwerden: Ohne Beendigung nichts; bei Beendigung ohne Verurteilung frei; bei Verurteilung erst nach Zahlung und (bei unbedingter Freiheitsstrafe) Strafantritt (§ 172a Abs 3 Satz 1) bzw. nach Strafantritt (§ 181 Abs 2); sichergestellte Gegenstände auch bei Erlag oder glaubhaft gemachten Rechten Dritter. -/
theorem freiwerden_beispiele :
    sicherheitFrei172a false false false false false = .nichtGeregelt ∧ sicherheitFrei172a true false false false false = .besteht ∧
    sicherheitFrei172a true true true false false = .besteht ∧ sicherheitFrei172a true true false false false = .ausgeschlossen ∧
    sicherheitFrei172a true true true true false = .ausgeschlossen ∧ sicherheitFrei172a true true true true true = .besteht ∧
    sicherheitFrei181 false false false = .nichtGeregelt ∧ sicherheitFrei181 true false false = .besteht ∧
    sicherheitFrei181 true true false = .ausgeschlossen ∧ sicherheitFrei181 true true true = .besteht ∧
    sichergestellteGegenstaendeFrei true false false = .besteht ∧ sichergestellteGegenstaendeFrei false true true = .besteht ∧
    sichergestellteGegenstaendeFrei false true false = .nichtGeregelt ∧ sichergestellteGegenstaendeFrei false false true = .nichtGeregelt := by
  decide

/-- Beispiele zu Verfall und Folgen: Entziehen ergibt die Pflicht; das Gericht ist zuständig; die Zustellung nach dem Zustellgesetz bei Nichtauffindung; Einziehung und Opfervorrang erst ab Rechtskraft. -/
theorem verfall_kaution_beispiele :
    verfallZuErklaeren .ja .nein = .besteht ∧ verfallZuErklaeren .nein .ja = .besteht ∧ verfallZuErklaeren .nein .nein = .nichtGeregelt ∧
    verfallZuErklaeren .nein .offen = .offen ∧
    verfallZustaendig .gericht = .besteht ∧ verfallZustaendig .staatsanwaltschaft = .nichtGeregelt ∧
    zustellungNachZustG8Abs2 true = .besteht ∧ zustellungNachZustG8Abs2 false = .nichtGeregelt ∧
    einziehungFuerBund true = .besteht ∧ einziehungFuerBund false = .nichtGeregelt ∧
    opferVorrang true true = .besteht ∧ opferVorrang true false = .nichtGeregelt ∧ opferVorrang false true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 180 Abs 1: Nur Fluchtgefahr bei Strafdrohung bis fünf Jahre (60 Monate): Freilassung geboten; über fünf Jahre (61 Monate): zulässig; zusätzliche Verdunkelungsgefahr: ausgeschlossen; Fluchtgefahr, die wegen geordneter Verhältnisse nicht annehmbar ist, ergibt keinen Haftgrund (`nichtGeregelt`); ohne Haftgrund `nichtGeregelt`. -/
theorem kaution_180_beispiele :
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true } = .geboten ∧
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 61, fluchtgefahr := true } = .zulaessig ∧
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true, verdunkelungsgefahr := true } = .ausgeschlossen ∧
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true, tatbegehungsgefahr := true } = .ausgeschlossen ∧
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true, geordneteVerhaeltnisse := true, festerWohnsitzInland := true } = .nichtGeregelt ∧
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 61, fluchtgefahr := true, geordneteVerhaeltnisse := true, festerWohnsitzInland := true } = .zulaessig ∧
    freilassungGegenSicherheit { drohung := .freiheitsstrafeMonate 0 60 } = .nichtGeregelt ∧
    hoeheBestimmt .gericht true = .besteht ∧ hoeheBestimmt .gericht false = .nichtGeregelt ∧ hoeheBestimmt .staatsanwaltschaft true = .nichtGeregelt ∧
    herkunftErmittlungPflicht .ja = .besteht ∧ herkunftErmittlungPflicht .nein = .nichtGeregelt ∧ herkunftErmittlungPflicht .offen = .offen := by
  decide

/-- Beispiele zu den Sicherheitsarten (§ 180 Abs 3 Satz 1): Bargeld, Wertpapiere, Belastung öffentlicher Bücher und taugliche Bürgen mit Zahlerverpflichtung genügen; ein untauglicher oder nicht als Zahler verpflichteter Bürge und andere Arten sind nicht geregelt. -/
theorem sicherheitsarten_beispiele :
    sicherheitsartGenuegt .bargeld = .besteht ∧ sicherheitsartGenuegt .muendelsichereWertpapiere = .besteht ∧
    sicherheitsartGenuegt .belastungOeffentlichesBuch = .besteht ∧ sicherheitsartGenuegt (.buerge true true) = .besteht ∧
    sicherheitsartGenuegt (.buerge false true) = .nichtGeregelt ∧ sicherheitsartGenuegt (.buerge true false) = .nichtGeregelt ∧
    sicherheitsartGenuegt .andere = .nichtGeregelt := by
  decide

/-- Beispiele zu § 181 Abs 1: Fluchtvorbereitung oder neue Umstände ergeben die Festnahme trotz Sicherheit und das Freiwerden der Sicherheit; ohne beides `nichtGeregelt`; die Freigabe entscheidet das Gericht. -/
theorem festnahme_trotz_sicherheit_beispiele :
    festnahmeTrotzSicherheit .ja .nein = .besteht ∧ festnahmeTrotzSicherheit .nein .ja = .besteht ∧
    festnahmeTrotzSicherheit .nein .nein = .nichtGeregelt ∧ festnahmeTrotzSicherheit .nein .offen = .offen ∧
    sicherheitFrei181Abs1 .ja .nein = .besteht ∧ sicherheitFrei181Abs1 .nein .ja = .besteht ∧
    sicherheitFrei181Abs1 .nein .nein = .nichtGeregelt ∧ sicherheitFrei181Abs1 .nein .offen = .offen ∧
    freigabeEntscheidet .gericht = .besteht ∧ freigabeEntscheidet .staatsanwaltschaft = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.KautionSicherheitsleistung
