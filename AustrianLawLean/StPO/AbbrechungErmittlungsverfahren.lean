import AustrianLawLean.StPO.KautionSicherheitsleistung
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Abbrechung des Ermittlungsverfahrens und sicheres Geleit (§ 197 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 197 (`NOR40181052`).

Das Modul rechnet, **wann das Ermittlungsverfahren trotz flüchtigem oder unbekanntem Beschuldigten fortzuführen ist** (Abs 1: soweit zur Sicherung von Spuren und Beweisen erforderlich, auch bei unbekannten
Tätern nach Abs 2), **wann Beweise in Abwesenheit des Beschuldigten aufgenommen werden dürfen**, **wann der Beschuldigte ausgeschrieben werden kann**, **wann das Verfahren abzubrechen und wann es fortzusetzen ist**
(Abs 1 Satz 4, Abs 2a bei Verfolgungshindernis, Abs 2b bei schwerwiegender Erkrankung), **wer davon zu verständigen ist** (Abs 3) und **wann sicheres Geleit erteilt werden kann** (Abs 4: Bundesministerium
für Justiz nach Stellungnahme der Oberstaatsanwaltschaft). Die Brücke führt zu `StPO.KautionSicherheitsleistung` (Sicherheitsleistung, Verfall nach § 180); die Voraussetzungen der Ausschreibung selbst stehen in `StPO.FahndungAnordnung`.

* **§ 197 StPO:**
  * § 197 Abs 1 Satz 1: „Wenn der Beschuldigte flüchtig oder unbekannten Aufenthalts ist, ist das Ermittlungsverfahren soweit fortzuführen, als dies zur Sicherung von Spuren und Beweisen erforderlich ist.“
  * § 197 Abs 1 Satz 2: „Ermittlungshandlungen und Beweisaufnahmen, bei denen der Beschuldigte das Recht hat, sich zu beteiligen (§§ 150, 165), können in diesem Fall auch in seiner Abwesenheit durchgeführt werden.“
  * § 197 Abs 1 Satz 3: „Der Beschuldigte kann zur Ermittlung seines Aufenthalts oder zur Festnahme ausgeschrieben werden.“
  * § 197 Abs 1 Satz 4: „Danach hat die Staatsanwaltschaft das Verfahren abzubrechen und nach Ausforschung des Beschuldigten fortzusetzen.“
  * § 197 Abs 2: „In Verfahren gegen unbekannte Täter ist Abs. 1 sinngemäß anzuwenden.“
  * § 197 Abs 2a Satz 1: „Das Verfahren gegen eine Person, gegen die nach einer gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann, ist abzubrechen und nach Wegfall des Hinderungsgrundes fortzusetzen.“
  * § 197 Abs 2a Satz 2: „Maßnahmen zur Sicherung und Aufnahme von Beweisen dürfen nur vorgenommen werden, soweit dies nach den das Verfolgungshindernis betreffenden Bestimmungen zulässig ist.“
  * § 197 Abs 2b: „Wenn eine Vernehmung des Beschuldigten (§§ 164, 165 StPO) wegen dessen schwerwiegender Erkrankung nicht in absehbarer Zeit durchgeführt werden kann, ist sinngemäß nach Abs. 2a erster Satz vorzugehen.“
  * § 197 Abs 3: „Von der Abbrechung des Verfahrens gegen einen bekannten Täter und von der Fortsetzung oder Einleitung des Verfahrens sind die Kriminalpolizei und das Opfer zu verständigen.“
  * § 197 Abs 4 Satz 1: „Einem abwesenden oder flüchtigen Beschuldigten, der freiwillig erklärt, sich dem Verfahren stellen zu wollen, kann sicheres Geleit vom Bundesministerium für Justiz nach Stellungnahme der Oberstaatsanwaltschaft, in deren Sprengel die zuständige Staatsanwaltschaft ihren Sitz hat, allenfalls gegen Sicherheitsleistung sowie gegen Ablegung der im § 173 Abs. 5 Z 1 und 2 erwähnten Gelöbnisse mit der Wirkung erteilt werden, dass der Beschuldigte wegen der Straftat, für die das sichere Geleit erteilt wurde, bis zur Urteilsfällung in erster Instanz von der Haft befreit bleiben soll.“
  * § 197 Abs 4 Satz 2: „Für die Sicherheitsleistung, ihren Verfall und den Verlust der Wirkung des sicheren Geleits gilt § 180 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 197: 3 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.

* **OGH RS0130014** (`ECLI:AT:OGH0002:2015:RS0130014`, 25Os1/15g; 2022-04-25; zu § 197 Abs 1): »Die Abbrechung eines Disziplinarverfahrens in sinngemäßer Anwendung des § 427 Abs 2 zweiter Satz (§ 197 Abs 1) StPO ist - ebenso wie die gerichtliche Abbrechung eines Strafverfahrens - prozessleitender Natur (§ 35 Abs 2 zweiter Fall StPO) und daher nicht mit Beschwerde bekämpfbar«
  Gerechnet in `beschwerdeGegenAbbrechung`: Die gerichtliche Abbrechung eines Strafverfahrens und die sinngemäße Abbrechung eines Disziplinarverfahrens sind prozessleitend und nicht mit Beschwerde bekämpfbar; zur Abbrechung durch die Staatsanwaltschaft sagt der Rechtssatz nichts.

Gelesen und nicht übernommen:
* RS0072282 und RS0054824 (OGH): Nach dem Verzicht auf die Ausübung der Rechtsanwaltschaft und der Löschung in der Rechtsanwaltsliste unterliegt der Rechtsanwalt nicht mehr der Disziplinarbehandlung, das Verfahren über seine Berufung ist abzubrechen. Betrifft das Disziplinarrecht der Rechtsanwälte, nicht die Abbrechung nach § 197 StPO.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Danach‘ in Abs 1 Satz 4:** Die Abbrechung folgt der Fortführung zur Sicherung der Spuren und Beweise und der Ausschreibung; ohne beides sagt der Satz nichts (`nichtGeregelt`), er verbietet die frühere Abbrechung nicht ausdrücklich.
* **‚Bekannter Täter‘ in Abs 3:** Der Text bindet ‚einen bekannten Täter‘ an die Abbrechung; für die Fortsetzung oder Einleitung des Verfahrens nennt er keine Einschränkung. Das Modell verlangt den bekannten Täter nur bei der Abbrechung.
* **‚Sinngemäß‘ (Abs 2, Abs 2b):** Abs 2 wendet Abs 1 auf Verfahren gegen unbekannte Täter an (Fortführung zur Sicherung, Abbrechung, Fortsetzung); die Ausschreibung und die Abwesenheit des Beschuldigten (Sätze 2 und 3) setzen einen bekannten Beschuldigten voraus und sind dort nicht gerechnet. Abs 2b wendet Abs 2a Satz 1 an: Abbrechung bei schwerwiegender Erkrankung, Fortsetzung nach Wegfall; Satz 2 des Abs 2a (Beschränkung der Beweissicherung) ist nicht übertragen.
* **‚Wirkung des sicheren Geleits‘ (Abs 4 Satz 1):** ‚Soll von der Haft befreit bleiben‘ ist als Wirkung bis zur Urteilsfällung in erster Instanz gelesen und nur für die Straftat, für die das Geleit erteilt wurde.
* **‚Sinngemäß § 180‘ (Abs 4 Satz 2):** Das Modell überträgt, wenn das Geleit gegen Sicherheitsleistung erteilt ist, die Höhe (Abs 2, Gericht auf Antrag der Staatsanwaltschaft; ob ‚sinngemäß‘ die Zuständigkeit verschiebt, sagt der Text nicht), die Arten der Sicherheit (Abs 3), den Verfall (Abs 4) und die Einziehung mit Opfervorrang (Abs 5). Der Entzug vom Antritt der Strafe (Abs 4 Satz 1) kommt beim Geleit nach dem Wortlaut kaum vor, weil es nur bis zur Urteilsfällung in erster Instanz wirkt; er geht als eigene Eingabe in den Verfall ein (nicht fest ‚nein‘) und bleibt eine Lesart. Der ‚Verlust der Wirkung‘ ist im Text nur im Verweis genannt; das Modell setzt ihn bei Entziehen vom Verfahren an (§ 180 Abs 4 Satz 1: ohne Erlaubnis vom Wohnort entfernen, Ladung nicht befolgen) und lässt die Haftbefreiung dann enden. Welche weiteren Gründe zum Verlust führen (etwa die Fälle des § 181 Abs 1, den § 197 nicht nennt), ist offen und nicht gerechnet.

## Befunde

* **Fortführung und Beweise (`fortfuehrung_abbrechung_beispiele`):** Bei flüchtigem oder unbekanntem Beschuldigten oder unbekanntem Täter so weit, wie es zur Sicherung erforderlich ist; Beweisaufnahmen mit Beteiligungsrecht auch in Abwesenheit; die Ausschreibung ist möglich.
* **Abbrechung und Fortsetzung (`abbrechung_beispiele`, `fortsetzung_abbrechung_beispiele`):** Bei flüchtigem Beschuldigten oder unbekanntem Täter erst nach Sicherung und Ausschreibung; bei Verfolgungshindernis und schwerwiegender Erkrankung sofort; Fortsetzung nach Ausforschung oder Wegfall des Hindernisses; im Hindernisfall Beweissicherung nur, soweit die Bestimmungen es zulassen.
* **Verständigung und Beschwerde (`verstaendigung_abbrechung_beispiele`, `beschwerde_abbrechung_beispiele`):** Kriminalpolizei und Opfer bei Abbrechung gegen bekannten Täter sowie bei Fortsetzung und Einleitung; keine Beschwerde gegen die gerichtliche Abbrechung.
* **Sicheres Geleit (`geleit_beispiele`):** Das Bundesministerium für Justiz erteilt es nach Stellungnahme der Oberstaatsanwaltschaft; bei Geleit gegen Sicherheit gelten Höhe, Arten, Verfall und Einziehung wie bei der Kaution (Brücke zu `KautionSicherheitsleistung`); der Verlust der Wirkung beendet die Haftbefreiung.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 48 Mutanten, 47 gültig, 44 getötet, 3 überlebt, 1 ungültig. Die 3 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig) und die Argumente des symmetrischen `Wertung.oder` in `verfallZuErklaeren` und des symmetrischen `&&` in `opferVorrang` (über `geleitVerfaellt` und `geleitOpferVorrang`). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten, oder ihre einzigen gültigen Mutanten sind gleichwertig): `beschwerde_abbrechung_beispiele`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: Art und Umfang der Ermittlungshandlungen, die zur Sicherung von Spuren erforderlich sind (Eingabe), und die Gelöbnisse nach § 173 Abs 5 Z 1 und 2, die dem sicheren Geleit beigegeben werden können (sie sind nicht Voraussetzung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 197 StPO, OGH RS0130014 | `fortfuehrung_abbrechung_beispiele`, `abbrechung_beispiele`, `fortsetzung_abbrechung_beispiele`, `verstaendigung_abbrechung_beispiele`, `beschwerde_abbrechung_beispiele`, `geleit_beispiele`

namespace AustrianLawLean.StPO.AbbrechungErmittlungsverfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.KautionSicherheitsleistung (Sicherheitsart sicherheitsartGenuegt verfallZuErklaeren hoeheBestimmt einziehungFuerBund opferVorrang)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1, 2, 2a, 2b: Fortführung, Abbrechung, Fortsetzung -/

/-- Warum das Verfahren abzubrechen ist: Der Beschuldigte ist flüchtig oder unbekannten Aufenthalts (Abs 1), der Täter ist unbekannt (Abs 2), es besteht ein Verfolgungshindernis (Abs 2a) oder eine schwerwiegende Erkrankung verhindert die Vernehmung (Abs 2b). -/
inductive Grund where
  | beschuldigterFluechtigOderAufenthaltUnbekannt
  | taeterUnbekannt
  | verfolgungshindernis
  | schwereErkrankung
  deriving DecidableEq, Repr

/-- § 197 Abs 1 Satz 1 und Abs 2: Ist der Beschuldigte flüchtig oder unbekannten Aufenthalts, ist das Ermittlungsverfahren so weit fortzuführen, als dies zur Sicherung von Spuren und Beweisen erforderlich ist (Pflicht und Grenze: ‚soweit‘); in Verfahren gegen unbekannte Täter gilt das sinngemäß. Für ein Verfolgungshindernis oder eine Erkrankung regelt die Bestimmung die Fortführung nicht (`nichtGeregelt`).
    * @key p197/abs1/satz1
    * @key p197/abs2 -/
def fortzufuehren (g : Grund) (grundLiegtVor : Bool) (erforderlichZurSicherungVonSpurenUndBeweisen : Wertung) : Ausgang :=
  match g with
  | .beschuldigterFluechtigOderAufenthaltUnbekannt | .taeterUnbekannt =>
    if grundLiegtVor then vonWertungAusloesend erforderlichZurSicherungVonSpurenUndBeweisen else .nichtGeregelt
  | .verfolgungshindernis | .schwereErkrankung => .nichtGeregelt

/-- § 197 Abs 1 Satz 2: Ermittlungshandlungen und Beweisaufnahmen, bei denen der Beschuldigte das Recht hat, sich zu beteiligen (§§ 150, 165), können in diesem Fall (flüchtig oder unbekannten Aufenthalts) auch in seiner Abwesenheit durchgeführt werden (Ermächtigung, `besteht`; sonst `nichtGeregelt`).
    * @key p197/abs1/satz2 -/
def inAbwesenheitDurchfuehrbar (beschuldigterFluechtigOderAufenthaltUnbekannt beteiligungsrechtDesBeschuldigten : Bool) : Ausgang :=
  if beschuldigterFluechtigOderAufenthaltUnbekannt && beteiligungsrechtDesBeschuldigten then .besteht else .nichtGeregelt

/-- § 197 Abs 1 Satz 3: Der Beschuldigte kann zur Ermittlung seines Aufenthalts oder zur Festnahme ausgeschrieben werden (Ermächtigung, wenn er flüchtig oder unbekannten Aufenthalts ist; die Voraussetzungen der §§ 167 bis 169 regelt `StPO.FahndungAnordnung`).
    * @key p197/abs1/satz3 -/
def ausschreibungMoeglich (beschuldigterFluechtigOderAufenthaltUnbekannt : Bool) : Ausgang :=
  if beschuldigterFluechtigOderAufenthaltUnbekannt then .besteht else .nichtGeregelt

/-- § 197 Abs 1 Satz 4, Abs 2, Abs 2a Satz 1 und Abs 2b: Die Staatsanwaltschaft hat das Verfahren abzubrechen. Beim flüchtigen oder unbekannten Beschuldigten und beim unbekannten Täter erst danach (nach der Fortführung zur Sicherung und der Ausschreibung); bei einem Verfolgungshindernis (die Verfolgung kann nach einer gesetzlichen Vorschrift nicht eingeleitet oder fortgesetzt werden) und bei schwerwiegender Erkrankung (Vernehmung nicht in absehbarer Zeit möglich) sogleich. Pflicht (`besteht`), wenn der Grund vorliegt; sonst `nichtGeregelt`; offen bleibt offen.
    * @key p197/abs1/satz4
    * @key p197/abs2a/satz1
    * @key p197/abs2b -/
def abzubrechen (g : Grund) (grundLiegtVor : Wertung) (sicherungUndAusschreibungErfolgt : Bool) : Ausgang :=
  match g with
  | .beschuldigterFluechtigOderAufenthaltUnbekannt | .taeterUnbekannt =>
    vonWertungHinreichend (Wertung.und grundLiegtVor (Wertung.ofBool sicherungUndAusschreibungErfolgt))
  | .verfolgungshindernis | .schwereErkrankung => vonWertungHinreichend grundLiegtVor

/-- § 197 Abs 1 Satz 4 und Abs 2a Satz 1: Das abgebrochene Verfahren ist nach Ausforschung des Beschuldigten (Abs 1) bzw. nach Wegfall des Hinderungsgrundes (Abs 2a, sinngemäß bei Erkrankung nach Abs 2b) fortzusetzen (Pflicht, `besteht`; sonst `nichtGeregelt`).
    * @key p197/abs1/satz4
    * @key p197/abs2a/satz1 -/
def fortzusetzen (verfahrenAbgebrochen : Bool) (ausgeforschtOderHindernisWeggefallen : Wertung) : Ausgang :=
  if verfahrenAbgebrochen then vonWertungHinreichend ausgeforschtOderHindernisWeggefallen else .nichtGeregelt

/-- § 197 Abs 2a Satz 2: Maßnahmen zur Sicherung und Aufnahme von Beweisen dürfen bei einem Verfolgungshindernis nur vorgenommen werden, soweit dies nach den das Verfolgungshindernis betreffenden Bestimmungen zulässig ist (notwendige Bedingung: ‚nur‘).
    * @key p197/abs2a/satz2 -/
def beweissicherungBeiHindernis (nachDenBestimmungenZumHindernisZulaessig : Wertung) : Ausgang :=
  vonWertungNotwendig nachDenBestimmungenZumHindernisZulaessig

/-! ## Abs 3: Verständigung, Rechtsprechung -/

/-- Wovon die Kriminalpolizei und das Opfer zu verständigen sind (Abs 3). -/
inductive Anlass where
  | abbrechung
  | fortsetzung
  | einleitung
  deriving DecidableEq, Repr

/-- § 197 Abs 3: Von der Abbrechung des Verfahrens gegen einen bekannten Täter und von der Fortsetzung oder Einleitung des Verfahrens sind die Kriminalpolizei und das Opfer zu verständigen (Pflicht, `besteht`; bei der Abbrechung nur, wenn der Täter bekannt ist; sonst `nichtGeregelt`).
    * @key p197/abs3 -/
def zuVerstaendigen (a : Anlass) (taeterBekannt : Bool) : Ausgang :=
  match a with
  | .abbrechung => if taeterBekannt then .besteht else .nichtGeregelt
  | .fortsetzung | .einleitung => .besteht

/-- Wer das Verfahren abbricht: die Staatsanwaltschaft im Ermittlungsverfahren, das Gericht im gerichtlichen Strafverfahren, die Disziplinarbehörde im sinngemäß geführten Disziplinarverfahren. -/
inductive Abbrechender where
  | staatsanwaltschaft
  | gerichtImStrafverfahren
  | disziplinarbehoerde
  deriving DecidableEq, Repr

/-- Rechtsprechung zu § 197 Abs 1 (RS0130014): Die gerichtliche Abbrechung eines Strafverfahrens und die sinngemäße Abbrechung eines Disziplinarverfahrens sind prozessleitend und nicht mit Beschwerde bekämpfbar (`ausgeschlossen`); zur Abbrechung durch die Staatsanwaltschaft sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p197/abs1/satz4 -/
def beschwerdeGegenAbbrechung : Abbrechender → Ausgang
  | .gerichtImStrafverfahren => .ausgeschlossen
  | .disziplinarbehoerde => .ausgeschlossen
  | .staatsanwaltschaft => .nichtGeregelt

/-! ## Abs 4: Sicheres Geleit -/

/-- § 197 Abs 4 Satz 1: Einem abwesenden oder flüchtigen Beschuldigten, der freiwillig erklärt, sich dem Verfahren stellen zu wollen, kann sicheres Geleit vom Bundesministerium für Justiz nach Stellungnahme der Oberstaatsanwaltschaft, in deren Sprengel die zuständige Staatsanwaltschaft ihren Sitz hat, erteilt werden (Ermächtigung, `besteht`; sonst `nichtGeregelt`; der Satz gibt die Befugnis dem Bundesministerium für Justiz).
    * @key p197/abs4/satz1 -/
def sicheresGeleitErteilbar (s : Stelle) (abwesendOderFluechtig freiwilligStellenWollen stellungnahmeDerZustaendigenOberstaatsanwaltschaft : Bool) : Ausgang :=
  if s = .bundesministerJustiz ∧ abwesendOderFluechtig = true ∧ freiwilligStellenWollen = true ∧ stellungnahmeDerZustaendigenOberstaatsanwaltschaft = true then .besteht
  else .nichtGeregelt

/-- § 197 Abs 4 Satz 1, Wirkung: Der Beschuldigte soll wegen der Straftat, für die das sichere Geleit erteilt wurde, bis zur Urteilsfällung in erster Instanz von der Haft befreit bleiben (`besteht` während der Wirkung; danach, für andere Straftaten und nach Verlust der Wirkung (`geleitWirkungVerloren`) `nichtGeregelt`).
    * @key p197/abs4/satz1 -/
def haftbefreiung (geleitErteilt urteilErsterInstanzGefaellt dieselbeStraftat wirkungVerloren : Bool) : Ausgang :=
  if geleitErteilt && !urteilErsterInstanzGefaellt && dieselbeStraftat && !wirkungVerloren then .besteht else .nichtGeregelt

/-- § 197 Abs 4 Satz 2 mit § 180 Abs 3 sinngemäß: Wird das sichere Geleit gegen Sicherheitsleistung erteilt (‚allenfalls gegen Sicherheitsleistung‘, Satz 1), ist die Sicherheit in einer der Arten des § 180 Abs 3 Satz 1 zu erbringen (Brücke zu `KautionSicherheitsleistung.sicherheitsartGenuegt`); ohne Sicherheitsleistung gibt es nichts zu beurteilen (`nichtGeregelt`).
    * @key p197/abs4/satz2 -/
def sicherheitFuerGeleitGenuegt (gegenSicherheitserteilt : Bool) (a : Sicherheitsart) : Ausgang :=
  if gegenSicherheitserteilt then sicherheitsartGenuegt a else .nichtGeregelt

/-- § 197 Abs 4 Satz 2 mit § 180 Abs 2 sinngemäß: Die Höhe der Sicherheitsleistung ist unter Bedachtnahme auf das Gewicht der Straftat, die Verhältnisse des Beschuldigten und das Vermögen des Leistenden zu bestimmen; das Gericht bestimmt sie auf Antrag der Staatsanwaltschaft (Brücke zu `KautionSicherheitsleistung.hoeheBestimmt`). Ob ‚sinngemäß‘ die Zuständigkeit auf das Bundesministerium für Justiz verschiebt, das das Geleit erteilt, sagt der Text nicht; das Modell nennt nur das Gericht auf Antrag (`besteht`), jede andere Stelle bleibt `nichtGeregelt`, ebenso ohne Sicherheitsleistung.
    * @key p197/abs4/satz2 -/
def geleitSicherheitHoeheBestimmt (gegenSicherheitserteilt : Bool) (s : Stelle) (antragDerStaatsanwaltschaft : Bool) : Ausgang :=
  if gegenSicherheitserteilt then hoeheBestimmt s antragDerStaatsanwaltschaft else .nichtGeregelt

/-- § 197 Abs 4 Satz 2 mit § 180 Abs 4 Satz 1 sinngemäß: Die für das sichere Geleit geleistete Sicherheit ist für verfallen zu erklären, wenn sich der Beschuldigte dem Verfahren entzieht oder, falls die Sicherheit nach der Urteilsfällung fortwirkt, dem Antritt der Strafe (beide Wertungen sind Eingaben, Kleene-„oder“; ein Entzug von der Strafvollstreckung kommt nach dem Wortlaut des Satzes 1, der Wirkung nur bis zur Urteilsfällung in erster Instanz, kaum vor, ist aber nicht ausgeschlossen: Lesart, siehe Spannungen). Pflicht (`besteht`) bei Entziehen; sonst `nichtGeregelt`, bei offener Wertung `offen`; ohne Sicherheitsleistung `nichtGeregelt`.
    * @key p197/abs4/satz2 -/
def geleitVerfaellt (gegenSicherheitserteilt : Bool) (entziehtSichDemVerfahren entziehtSichDemStrafantritt : Wertung) : Ausgang :=
  if gegenSicherheitserteilt then verfallZuErklaeren entziehtSichDemVerfahren entziehtSichDemStrafantritt else .nichtGeregelt

/-- § 197 Abs 4 Satz 2 (‚Verlust der Wirkung des sicheren Geleits‘) mit § 180 Abs 4 Satz 1 sinngemäß: Das sichere Geleit verliert seine Wirkung (die Haftbefreiung), wenn sich der Beschuldigte dem Verfahren entzieht, insbesondere indem er sich ohne Erlaubnis von seinem Wohnort entfernt oder eine Ladung nicht befolgt. Der Satz nennt die Rechtsfolge ‚Verlust der Wirkung‘ nur im Verweis; das Modell setzt sie bei Entziehen vom Verfahren an (Lesart, siehe Spannungen). Hinreichend: Entziehen (Wertung) ergibt `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`; ohne erteiltes Geleit `nichtGeregelt`. Das Entziehen von der Strafvollstreckung wirkt hier nicht, weil die Wirkung ohnehin mit der Urteilsfällung in erster Instanz endet.
    * @key p197/abs4/satz2 -/
def geleitWirkungVerloren (geleitErteilt : Bool) (entziehtSichDemVerfahren : Wertung) : Ausgang :=
  if geleitErteilt then vonWertungHinreichend entziehtSichDemVerfahren else .nichtGeregelt

/-- § 197 Abs 4 Satz 2 mit § 180 Abs 5 Satz 1 sinngemäß: Mit Rechtskraft des Verfallsbeschlusses ist die verfallene Sicherheit für den Bund einzuziehen (Brücke zu `KautionSicherheitsleistung.einziehungFuerBund`); ohne Sicherheitsleistung `nichtGeregelt`.
    * @key p197/abs4/satz2 -/
def geleitSicherheitEinzuziehen (gegenSicherheitserteilt verfallsbeschlussRechtskraeftig : Bool) : Ausgang :=
  if gegenSicherheitserteilt then einziehungFuerBund verfallsbeschlussRechtskraeftig else .nichtGeregelt

/-- § 197 Abs 4 Satz 2 mit § 180 Abs 5 letzter Teil sinngemäß: Das Opfer kann verlangen, dass seine Entschädigungsansprüche aus der verfallenen Sicherheit oder ihrem Verwertungserlös vorrangig befriedigt werden (Brücke zu `KautionSicherheitsleistung.opferVorrang`); ohne Sicherheitsleistung `nichtGeregelt`.
    * @key p197/abs4/satz2 -/
def geleitOpferVorrang (gegenSicherheitserteilt verfallsbeschlussRechtskraeftig opferVerlangt : Bool) : Ausgang :=
  if gegenSicherheitserteilt then opferVorrang verfallsbeschlussRechtskraeftig opferVerlangt else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zur Fortführung: Beim flüchtigen Beschuldigten und beim unbekannten Täter ist fortzuführen, soweit erforderlich (nicht, wenn nicht erforderlich); ohne den Grund oder bei Verfolgungshindernis ist nichts geregelt; in Abwesenheit nur bei Beteiligungsrecht; die Ausschreibung nur bei flüchtigem oder unbekanntem Aufenthalt -/
theorem fortfuehrung_abbrechung_beispiele :
    fortzufuehren .beschuldigterFluechtigOderAufenthaltUnbekannt true .ja = .besteht ∧
    fortzufuehren .beschuldigterFluechtigOderAufenthaltUnbekannt true .nein = .ausgeschlossen ∧
    fortzufuehren .taeterUnbekannt true .ja = .besteht ∧
    fortzufuehren .taeterUnbekannt true .offen = .offen ∧
    fortzufuehren .taeterUnbekannt false .ja = .nichtGeregelt ∧
    fortzufuehren .verfolgungshindernis true .ja = .nichtGeregelt ∧
    inAbwesenheitDurchfuehrbar true true = .besteht ∧
    inAbwesenheitDurchfuehrbar true false = .nichtGeregelt ∧
    inAbwesenheitDurchfuehrbar false true = .nichtGeregelt ∧
    ausschreibungMoeglich true = .besteht ∧
    ausschreibungMoeglich false = .nichtGeregelt := by
  decide

/-- Beispiele zur Abbrechung: Beim flüchtigen Beschuldigten oder unbekannten Täter erst nach Sicherung und Ausschreibung; bei Verfolgungshindernis und schwerwiegender Erkrankung sogleich; die Beweissicherung beim Hindernis nur, soweit die Bestimmungen es zulassen. -/
theorem abbrechung_beispiele :
    abzubrechen .beschuldigterFluechtigOderAufenthaltUnbekannt .ja true = .besteht ∧
    abzubrechen .beschuldigterFluechtigOderAufenthaltUnbekannt .ja false = .nichtGeregelt ∧
    abzubrechen .taeterUnbekannt .ja true = .besteht ∧
    abzubrechen .taeterUnbekannt .nein true = .nichtGeregelt ∧
    abzubrechen .verfolgungshindernis .ja false = .besteht ∧
    abzubrechen .schwereErkrankung .ja false = .besteht ∧
    abzubrechen .schwereErkrankung .nein false = .nichtGeregelt ∧
    abzubrechen .verfolgungshindernis .offen false = .offen ∧
    beweissicherungBeiHindernis .ja = .nichtGeregelt ∧
    beweissicherungBeiHindernis .nein = .ausgeschlossen ∧
    beweissicherungBeiHindernis .offen = .offen := by
  decide

/-- Beispiele zur Fortsetzung: Nur nach Abbrechung, und dann bei Ausforschung oder Wegfall des Hindernisses. -/
theorem fortsetzung_abbrechung_beispiele :
    fortzusetzen true .ja = .besteht ∧
    fortzusetzen true .nein = .nichtGeregelt ∧
    fortzusetzen true .offen = .offen ∧
    fortzusetzen false .ja = .nichtGeregelt := by
  decide

/-- Beispiele zur Verständigung: Bei der Abbrechung nur beim bekannten Täter, bei Fortsetzung und Einleitung stets. -/
theorem verstaendigung_abbrechung_beispiele :
    zuVerstaendigen .abbrechung true = .besteht ∧
    zuVerstaendigen .abbrechung false = .nichtGeregelt ∧
    zuVerstaendigen .fortsetzung false = .besteht ∧
    zuVerstaendigen .einleitung false = .besteht := by
  decide

/-- Beispiele zur Beschwerde (RS0130014): keine Beschwerde gegen die gerichtliche Abbrechung und die sinngemäße Abbrechung im Disziplinarverfahren; die Abbrechung durch die Staatsanwaltschaft nennt der Rechtssatz nicht. -/
theorem beschwerde_abbrechung_beispiele :
    beschwerdeGegenAbbrechung .gerichtImStrafverfahren = .ausgeschlossen ∧
    beschwerdeGegenAbbrechung .disziplinarbehoerde = .ausgeschlossen ∧
    beschwerdeGegenAbbrechung .staatsanwaltschaft = .nichtGeregelt := by
  decide

/-- Beispiele zum sicheren Geleit: Das Bundesministerium für Justiz erteilt es, wenn der Beschuldigte abwesend oder flüchtig ist, freiwillig sich stellen will und die Oberstaatsanwaltschaft Stellung genommen hat; eine andere Stelle oder fehlende Voraussetzung ergibt nichts Geregeltes; die Haftbefreiung wirkt bis zum Urteil erster Instanz und nur für dieselbe Straftat; bei Geleit gegen Sicherheit genügt Bargeld, die andere Art nicht (ohne Sicherheitsleistung ist nichts zu beurteilen); die Höhe bestimmt das Gericht auf Antrag; der Verfall folgt dem Entziehen vom Verfahren oder vom Strafantritt, der Verlust der Wirkung nur dem Entziehen vom Verfahren und beendet die Haftbefreiung; Einziehung und Opfervorrang erst ab Rechtskraft des Verfallsbeschlusses. -/
theorem geleit_beispiele :
    sicheresGeleitErteilbar .bundesministerJustiz true true true = .besteht ∧
    sicheresGeleitErteilbar .oberstaatsanwaltschaft true true true = .nichtGeregelt ∧
    sicheresGeleitErteilbar .bundesministerJustiz true true false = .nichtGeregelt ∧
    sicheresGeleitErteilbar .bundesministerJustiz false true true = .nichtGeregelt ∧
    haftbefreiung true false true false = .besteht ∧
    haftbefreiung true true true false = .nichtGeregelt ∧
    haftbefreiung true false false false = .nichtGeregelt ∧
    haftbefreiung false false true false = .nichtGeregelt ∧
    haftbefreiung true false true true = .nichtGeregelt ∧
    sicherheitFuerGeleitGenuegt true .bargeld = .besteht ∧
    sicherheitFuerGeleitGenuegt true .andere = .nichtGeregelt ∧
    sicherheitFuerGeleitGenuegt false .bargeld = .nichtGeregelt ∧
    geleitSicherheitHoeheBestimmt true .gericht true = .besteht ∧
    geleitSicherheitHoeheBestimmt true .gericht false = .nichtGeregelt ∧
    geleitSicherheitHoeheBestimmt true .bundesministerJustiz true = .nichtGeregelt ∧
    geleitSicherheitHoeheBestimmt false .gericht true = .nichtGeregelt ∧
    geleitVerfaellt true .ja .nein = .besteht ∧
    geleitVerfaellt true .nein .ja = .besteht ∧
    geleitVerfaellt true .nein .nein = .nichtGeregelt ∧
    geleitVerfaellt true .nein .offen = .offen ∧
    geleitVerfaellt false .ja .ja = .nichtGeregelt ∧
    geleitWirkungVerloren true .ja = .besteht ∧
    geleitWirkungVerloren true .nein = .nichtGeregelt ∧
    geleitWirkungVerloren true .offen = .offen ∧
    geleitWirkungVerloren false .ja = .nichtGeregelt ∧
    geleitSicherheitEinzuziehen true true = .besteht ∧
    geleitSicherheitEinzuziehen true false = .nichtGeregelt ∧
    geleitSicherheitEinzuziehen false true = .nichtGeregelt ∧
    geleitOpferVorrang true true true = .besteht ∧
    geleitOpferVorrang true true false = .nichtGeregelt ∧
    geleitOpferVorrang false true true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AbbrechungErmittlungsverfahren
