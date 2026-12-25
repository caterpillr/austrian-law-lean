import AustrianLawLean.AktG.VorstandVertretung
import AustrianLawLean.AktG.VorstandPflichten
import AustrianLawLean.GmbHG.Liquidation89
import AustrianLawLean.AktG.JahresabschlussFeststellung

/-!
# Aktiengesellschaft: die Abwickler, ihre Vertretung und ihre Bilanzen (§§ 209 bis 211 AktG)

Nach der Auflösung wird die Gesellschaft **abgewickelt** (liquidiert): Die **Abwickler** beenden die laufenden Geschäfte, ziehen Forderungen ein, machen das Vermögen zu Geld und
zahlen die Gläubiger. Das Modul erfasst, was sie dürfen (§ 209), wer die Gesellschaft mit wem vertritt und was mit der **Prokura** (einer umfassenden Vollmacht) geschieht
(§ 210) und welche Abschlüsse sie vorlegen (§ 211). Eine **Handlungsvollmacht** ist eine engere Vollmacht. Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem
Beginn der gelesenen Fassung ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 209 (`NOR40109351`), seit 1. August 2009, § 210 (`NOR40109352`), seit 1. August 2009,
§ 211 (`NOR40167757`), seit 20. Juli 2015. Die Vorfassungen (§ 209 bis 31. Juli 2009, § 210 von 1. Juli 2006 bis 31. Juli 2009, § 211 vom 1. August 2009 bis 19. Juli 2015) werden nicht gerechnet.

Übergang (§ 262 Abs 34 AktG, BGBl. I Nr. 22/2015): § 211 Abs 2 in der neuen Fassung gilt erstmals für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen; für ältere gilt die alte
Fassung weiter. Sie unterscheidet sich in Satz 2 in den genannten Paragraphen des UGB; diese Frage wird für ein älteres Geschäftsjahr nicht beantwortet (`ugbVorschrift211`). Satz 1 und der
Verweis auf die §§ 96 Abs 1 und 104 Abs 1 bis 3 lauten in der alten Fassung gleich. Für die §§ 96 und 104 gilt die gelesene Fassung ab 19. Februar 2026 (`AktG.JahresabschlussFeststellung`).

Zitate:
* **§ 209 AktG:**
  * § 209 Abs 1 AktG: „Die Abwickler haben die laufenden Geschäfte zu beenden, die Forderungen einzuziehen, das übrige Vermögen in Geld umzusetzen und die Gläubiger zu befriedigen; um schwebende Geschäfte zu beenden, können sie auch neue eingehen.“
  * § 209 Abs 2 AktG: „Im übrigen haben die Abwickler innerhalb ihres Geschäftskreises die Rechte und Pflichten des Vorstands; sie unterliegen wie dieser der Überwachung durch den Aufsichtsrat.“
  * § 209 Abs 3 AktG: „Das Wettbewerbsverbot des § 79 gilt für sie nicht.“
* **§ 210 AktG:**
  * § 210 Abs 1 AktG: „Die Abwickler vertreten die Gesellschaft gerichtlich und außergerichtlich.“
  * § 210 Abs 2 Satz 1 AktG: „Sind mehrere Abwickler bestellt, so sind, wenn in der Satzung oder bei ihrer Bestellung nichts anderes bestimmt ist, sämtliche Abwickler nur gemeinschaftlich zur Abgabe von Willenserklärungen und zur Zeichnung für die Gesellschaft befugt.“
  * § 210 Abs 2 Satz 2 AktG: „In der Satzung oder bei der Bestellung kann auch bestimmt werden, daß einzelne Abwickler allein zur Vertretung der Gesellschaft befugt sein sollen; gleiches kann der Aufsichtsrat bestimmen, wenn die Satzung oder ein Beschluß der Hauptversammlung ihn hiezu ermächtigt hat.“
  * § 210 Abs 2 Satz 3 AktG: „Die Abwickler können durch Beschluß einzelne von ihnen zur Vornahme bestimmter Geschäfte oder bestimmter Arten von Geschäften ermächtigen.“
  * § 210 Abs 2 Satz 4 AktG: „Ist eine Willenserklärung der Gesellschaft gegenüber abzugeben, so genügt die Abgabe gegenüber einem Abwickler.“
  * § 210 Abs 3 AktG: „Die Abwickler haben in der Weise zu zeichnen, daß sie der Firma einen die Abwicklung andeutenden Zusatz und ihre Namensunterschrift hinzufügen.“
  * § 210 Abs 4 AktG: „Dritten gegenüber ist eine Beschränkung der Vertretungsbefugnis der Abwickler unwirksam.“
  * § 210 Abs 5 Satz 1 AktG: „Prokuristen können nicht bestellt werden.“
  * § 210 Abs 5 Satz 2 AktG: „Bestehende Prokuren erlöschen und gelten als Handlungsvollmachten.“
  * § 210 Abs 5 Satz 3 AktG: „Das Erlöschen der Prokuren ist zum Firmenbuch anzumelden.“
* **§ 211 AktG:**
  * § 211 Abs 1 AktG: „Die Abwickler haben für den Beginn der Abwicklung eine Bilanz (Eröffnungsbilanz) und weiterhin für den Schluß jedes Jahres einen Jahresabschluß und einen Lagebericht sowie gegebenenfalls einen Corporate Governance-Bericht aufzustellen; das bisherige Geschäftsjahr der Gesellschaft kann beibehalten werden.“
  * § 211 Abs 2 Satz 1 AktG: „Die Hauptversammlung beschließt über die Eröffnungsbilanz, den Jahresabschluß und über die Entlastung der Abwickler und des Aufsichtsrats.“
  * § 211 Abs 2 Satz 2 AktG: „Für den Jahresabschluß und den Lagebericht gelten sinngemäß die §§ 96 Abs. 1 und 104 Abs. 1 bis 3 dieses Bundesgesetzes sowie die §§ 222, 236 bis 243b, 277 bis 279 und 281 UGB.“
  * § 211 Abs 3 Satz 1 AktG: „Die §§ 201 bis 211 über die Wertansätze in der Jahresbilanz sowie die §§ 224 bis 230 über die Gliederung und die §§ 269 bis 276 über die Prüfung des Jahresabschlusses des UGB gelten nicht.“
  * § 211 Abs 3 Satz 2 AktG: „Das Gericht hat jedoch auf Antrag von Aktionären, deren Anteile zusammen fünf vom Hundert des Grundkapitals oder den anteiligen Betrag von 350 000 Euro erreichen, aus wichtigem Grund eine Prüfung des Jahresabschlusses anzuordnen; in diesem Fall gelten die §§ 269 bis 276 UGB sinngemäß.“
  * § 211 Abs 4 AktG: „Die Vorschriften des Unternehmensgesetzbuches über die Bücher sind anzuwenden.“
  * § 211 Abs 5 AktG: „Die Vorschriften für den Jahresabschluß gelten sinngemäß für die Eröffnungsbilanz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze: ‚AktG §209‘ und ‚AktG §211‘ keine Treffer, ‚AktG §210‘ zwei Treffer, beide gelesen. Die Entscheidungstexte wurden zu §§ 209 bis 211 nicht durchsucht.

* **OGH RS0121129** (6Ob15/05g, `ECLI:AT:OGH0002:2006:RS0121129`), zu § 210 Abs 3: »Die Verwendung eines auf die Abwicklung hinweisenden Zusatzes (zB „in Abwicklung", „in Liquidation"), mit dem die Abwickler zeichnen sollen (§ 210 Abs 3 AktG), führt nicht zu einer Firmenänderung und bedarf daher keiner Satzungsänderung.«
  Deshalb ist die Zeichnung nach § 210 Abs 3 eine reine Form der Unterschrift (`zeichnungFormgerecht210`).
* **OGH RS0049328** (7Ob584/77, `ECLI:AT:OGH0002:1977:RS0049328`), zu § 210 (frühere Fassung): »Einzelermächtigung eines von mehreren kollektivvertretungsbefugten Abwicklern einer Aktiengesellschaft zum Abverkauf eines Warenlagers als Handlungsvollmacht im Sinne des § 54 HGB.«
  Ein Beispiel für die Ermächtigung nach § 210 Abs 2 Satz 3 (`wirksamMitErmaechtigung210`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Neue Geschäfte (§ 209 Abs 1):** ‚um schwebende Geschäfte zu beenden, können sie auch neue eingehen‘ sagt nicht, ob eine Beschränkung darauf auch Dritten gegenüber wirkt; § 210 Abs 4 erklärt nur ‚eine Beschränkung der Vertretungsbefugnis‘ für unwirksam. Ob der Zweck eine solche Beschränkung ist, ist `offen` (`unwirksamGegenDritte210`).
* **Aufsichtsrat (§ 210 Abs 2 Satz 2):** ‚gleiches kann der Aufsichtsrat bestimmen‘ bezieht sich auf die Einzelvertretung. Ob der ermächtigte Aufsichtsrat auch eine Gesamtvertretung zu zweit festlegen kann, sagt der Text nicht: `offen` (`wirksamVertreten210`).
* **Corporate Governance-Bericht (§ 211 Abs 1):** ‚gegebenenfalls‘ nennt die Voraussetzung nicht; ob einer aufzustellen ist, ist eine Eingabe (`aufstellung211`).

## Befunde

* **Ohne besondere Regel müssen alle Abwickler gemeinsam handeln (`vertretung210_gesetz`):** Wer allein oder zu zweit von dreien handelt, bindet die Gesellschaft nicht. Ist nur ein Abwickler bestellt, genügt er.
* **Eine Einzelbefugnis kommt durch Satzung oder Bestellung, durch den Aufsichtsrat nur mit Ermächtigung (`vertretung210_aufsichtsrat`):** Die Ermächtigung kann in der Satzung oder in einem Beschluss der Hauptversammlung stehen. Beim Vorstand (§ 71 Abs 3) nennt der Text nur die Satzung.
* **Für Erklärungen an die Gesellschaft genügt ein Abwickler (`passiv210_beispiele`).**
* **Eine neue Prokura gibt es nicht, eine bestehende wird zur Handlungsvollmacht (`prokura210_beispiele`):** Die §§ 89 bis 95 GmbHG (`GmbHG.Liquidation89`) nennen die Prokura nicht; dieser Satz gilt nur für die AG.
* **Das Wettbewerbsverbot des § 79 gilt für Abwickler nicht (`wettbewerb209_abwickler`),** für den Vorstand weiter.
* **Auch in der Abwicklung muss der Aufsichtsrat in zwei Monaten prüfen und die Hauptversammlung in den ersten acht Monaten tagen (`fristen211_beispiele`).**
* **Eine Prüfung der Abwicklungsbilanz verlangt eine Minderheit mit 5 Prozent oder 350 000 Euro anteiligem Betrag und einem wichtigen Grund (`pruefung211_beispiele`).** Sonst wird nicht geprüft.

**Annahmen:** (1) Kodierung: `besteht` = Pflicht, Befugnis oder Rechtsfolge, `ausgeschlossen` = ausdrücklich ausgeschlossen oder eine notwendige Bedingung fehlt, `nichtGeregelt` = der Text sagt nichts, `offen` = eine Wertung oder Lesart fehlt. (2) Die Gesellschaft ist aufgelöst und wird abgewickelt; wann das so ist, regeln §§ 203 bis 205 (hier nicht).

## Nicht modelliert

* Auflösungsgründe, Bestellung und Abberufung der Abwickler, Gläubigeraufruf (§§ 203 bis 208).
* @nicht-modelliert 10002070/p209/abs2: Pauschalverweis auf die Rechte und Pflichten des Vorstands und die Überwachung durch den Aufsichtsrat; die einzelnen Regeln stehen in ihren Paragraphen (etwa `AktG.VorstandPflichten`), der Satz hat kein eigenes Merkmal.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 209, 210, 211 AktG, OGH RS0121129, RS0049328 | `vertretung210_aufsichtsrat`, `fristen211_beispiele`, `prokura210_beispiele`, `wettbewerb209_abwickler`, `pruefung211_beispiele`

namespace AustrianLawLean.AktG.Abwickler209

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.AktG.VorstandPflichten (Taetigkeit79 verstoss79)
open AustrianLawLean.GmbHG.Liquidation89 (Unterlage91 VorschriftUgb91 pruefung91 ugbVorschrift91 ersterSchluss91)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Erster Tag der gelesenen Fassungen der §§ 209 und 210. -/
def ab209 : Datum := ⟨2009, 8, 1⟩

/-- Erster Tag der gelesenen Fassung des § 211. -/
def ab211 : Datum := ⟨2015, 7, 20⟩

/-! ## Geschäfte (§ 209) -/

/-- **§ 209 Abs 1 (letzter Halbsatz):** Dürfen die Abwickler ein neues Geschäft eingehen? Es `besteht` die Befugnis, wenn es schwebende Geschäfte beendet (Wertung); sonst sagt
    der Satz nichts. Die Aufgaben im ersten Halbsatz (Geschäfte beenden, Forderungen einziehen, Vermögen in Geld umsetzen, Gläubiger befriedigen) sind reine Pflichten ohne
    weiteres Merkmal.
    * @key 10002070/p209/abs1 -/
def neuesGeschaeft209 (tag : Datum) (beendetSchwebendeGeschaefte : Wertung) : Option Ausgang :=
  giltAb ab209 tag (folgeWenn beendetSchwebendeGeschaefte)

/-- **§ 209 Abs 3 mit § 79:** Verstößt die Tätigkeit gegen das Wettbewerbsverbot? Für Abwickler `ausgeschlossen` (das Verbot ‚gilt für sie nicht‘); für Vorstandsmitglieder, die
    nicht abwickeln, rechnet `AktG.VorstandPflichten.verstoss79`.
    * @key 10002070/p209/abs3 -/
def verstossAbwickler209 (tag gjBeginn : Datum) (istAbwickler : Bool) (t : Taetigkeit79) (imGeschaeftszweig einwilligung : Wertung) : Option Ausgang :=
  if istAbwickler then giltAb ab209 tag .ausgeschlossen else verstoss79 tag gjBeginn t imGeschaeftszweig einwilligung

/-! ## Vertretung (§ 210) -/

/-- Eine besondere Art der Vertretung. -/
inductive Art210 where
  /-- Ein einzelner Abwickler vertritt allein. -/
  | einzeln
  /-- `k` Abwickler vertreten gemeinsam. -/
  | gemeinsam (k : Nat)
  deriving DecidableEq, Repr

/-- Woher die besondere Vertretungsregel kommt. -/
inductive Quelle210 where
  /-- Nichts anderes bestimmt: alle gemeinsam (Satz 1). -/
  | gesetz
  /-- Satzung oder die Bestellung bestimmt anderes (Satz 1 und 2). -/
  | satzungOderBestellung (a : Art210)
  /-- Der Aufsichtsrat bestimmt; `ermaechtigt`: die Satzung oder ein Beschluss der Hauptversammlung hat ihn dazu ermächtigt (Satz 2). -/
  | aufsichtsrat (a : Art210) (ermaechtigt : Bool)
  deriving DecidableEq, Repr

/-- **§ 210 Abs 1 und Abs 2 Satz 1 und 2:** Bindet der Akt von `handelnde` der `abwickler` Abwickler die Gesellschaft? Alle gemeinsam vertreten immer; ein einzelner Abwickler, der allein
    bestellt ist, ebenso. Sonst gilt die Regel: ohne Bestimmung `ausgeschlossen`; eine Einzelvertretung bindet, wenn ein dazu berechtigter Abwickler handelt. Der Aufsichtsrat wirkt
    nur mit Ermächtigung; ohne sie bleibt es bei der Gesamtvertretung. Eine andere Regel als die Einzelvertretung durch den ermächtigten Aufsichtsrat ist `offen`. Mehr Handelnde als
    Abwickler oder keine Abwickler: `none`.
    * @key 10002070/p210/abs1
    * @key 10002070/p210/abs2/satz1
    * @key 10002070/p210/abs2/satz2 -/
def wirksamVertreten210 (tag : Datum) (q : Quelle210) (abwickler handelnde : Nat) (berechtigterDabei : Bool) : Option Ausgang :=
  if abwickler = 0 || abwickler < handelnde then none
  else giltAb ab209 tag (
    if handelnde = abwickler then .besteht
    else
      let wirkt : Art210 → Ausgang := fun a => match a with
        | .einzeln => if berechtigterDabei && 0 < handelnde then .besteht else .ausgeschlossen
        | .gemeinsam k => if 0 < k && k ≤ handelnde then .besteht else .ausgeschlossen
      match q with
      | .gesetz => .ausgeschlossen
      | .satzungOderBestellung a => wirkt a
      | .aufsichtsrat .einzeln e => if e then wirkt .einzeln else .ausgeschlossen
      | .aufsichtsrat (.gemeinsam _) e => if e then .offen else .ausgeschlossen)

/-- **§ 210 Abs 2 Satz 3:** Hat ein Beschluss der Abwickler einen von ihnen zu diesem Geschäft oder dieser Art von Geschäften ermächtigt, bindet sein Handeln, wo die Regel sonst
    ausschließt oder offen ist. Ob die Ermächtigung vorliegt, kann offen sein.
    * @key 10002070/p210/abs2/satz3 -/
def wirksamMitErmaechtigung210 (tag : Datum) (q : Quelle210) (abwickler handelnde : Nat) (berechtigterDabei : Bool) (ermaechtigt : Wertung) : Option Ausgang :=
  match wirksamVertreten210 tag q abwickler handelnde berechtigterDabei with
  | some .ausgeschlossen =>
    if 0 < handelnde then
      some (match ermaechtigt with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)
    else some .ausgeschlossen
  | some .offen => if 0 < handelnde && ermaechtigt = .ja then some .besteht else some .offen
  | x => x

/-- **§ 210 Abs 2 Satz 4:** Für eine Erklärung gegenüber der Gesellschaft genügt die Abgabe an einen Abwickler; bei anderen Empfängern sagt der Satz nichts.
    * @key 10002070/p210/abs2/satz4 -/
def passivvertretung210 (tag : Datum) (empfaengerIstAbwickler : Bool) : Option Ausgang :=
  giltAb ab209 tag (folgeWenn (Wertung.ofBool empfaengerIstAbwickler))

/-- **§ 210 Abs 3:** Gezeichnet wird, indem der Firma ein die Abwicklung andeutender Zusatz und die Namensunterschrift beigefügt werden. Eine Folge der Abweichung nennt der Satz nicht.
    * @key 10002070/p210/abs3 -/
def zeichnungFormgerecht210 (firma zusatzAbwicklung unterschrift : Bool) : Bool :=
  firma && zusatzAbwicklung && unterschrift

/-- Was Dritten gegenüber beschränkt sein soll. -/
inductive Beschraenkung210 where
  /-- Eine Beschränkung der Vertretungsbefugnis (durch Satzung, Beschluss oder Weisung). -/
  | vertretungsbefugnis
  /-- Der Zweck ‚um schwebende Geschäfte zu beenden‘ für neue Geschäfte (§ 209 Abs 1). -/
  | zweckNeuerGeschaefte
  deriving DecidableEq, Repr

/-- **§ 210 Abs 4:** Ist die Beschränkung Dritten gegenüber unwirksam? Eine Beschränkung der Vertretungsbefugnis: `besteht`. Der Zweck neuer Geschäfte: `offen` (Wortlautfrage).
    * @key 10002070/p210/abs4 -/
def unwirksamGegenDritte210 (tag : Datum) (b : Beschraenkung210) : Option Ausgang :=
  giltAb ab209 tag (match b with
    | .vertretungsbefugnis => .besteht
    | .zweckNeuerGeschaefte => .offen)

/-- Was mit einer Prokura in der Abwicklung geschieht. -/
inductive Prokura210 where
  /-- Eine neue Prokura soll bestellt werden. -/
  | neueBestellung
  /-- Eine Prokura besteht bereits. -/
  | bestehende
  deriving DecidableEq, Repr

/-- Die Folgen für die Prokura. -/
structure ProkuraFolge210 where
  /-- Bestellung eines Prokuristen. -/
  bestellung : Ausgang
  /-- Die bestehende Prokura erlischt. -/
  erloeschen : Ausgang
  /-- Sie gilt als Handlungsvollmacht. -/
  alsHandlungsvollmacht : Ausgang
  /-- Das Erlöschen ist zum Firmenbuch anzumelden. -/
  anmeldung : Ausgang
  deriving DecidableEq, Repr

/-- **§ 210 Abs 5:** Die Folgen in der Abwicklung; außerhalb der Abwicklung sagt der Absatz nichts.
    * @key 10002070/p210/abs5/satz1
    * @key 10002070/p210/abs5/satz2
    * @key 10002070/p210/abs5/satz3 -/
def prokura210 (tag : Datum) (inAbwicklung : Bool) (p : Prokura210) : Option ProkuraFolge210 :=
  giltAb ab209 tag (
    if !inAbwicklung then ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩
    else match p with
      | .neueBestellung => ⟨.ausgeschlossen, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩
      | .bestehende => ⟨.nichtGeregelt, .besteht, .besteht, .besteht⟩)

/-! ## Bilanzen und Abschlüsse (§ 211) -/

/-- **§ 211 Abs 1 erster Halbsatz:** Haben die Abwickler die Unterlage aufzustellen? Eröffnungsbilanz, Jahresabschluss und Lagebericht `besteht`; den Corporate Governance-Bericht
    nur ‚gegebenenfalls‘ (Eingabe).
    * @key 10002070/p211/abs1 -/
def aufstellung211 (tag : Datum) (u : Unterlage91) (cgBerichtGeboten : Wertung) : Option Ausgang :=
  giltAb ab211 tag (match u with
    | .eroeffnungsbilanz | .jahresabschluss | .lagebericht => .besteht
    | .corporateGovernanceBericht => folgeWenn cgBerichtGeboten)

/-- **§ 211 Abs 1 letzter Halbsatz:** Der Schluss des ersten Geschäftsjahres der Abwicklung, wie `GmbHG.Liquidation89.ersterSchluss91`: Wird das bisherige Geschäftsjahr beibehalten, sein
    nächster Bilanzstichtag (Eingabe), sonst der Tag vor dem Jahrestag des Beginns.
    * @key 10002070/p211/abs1 -/
def ersterSchluss211 (tag : Datum) (beginn : KalenderTag) (bisherigerStichtag : Option KalenderTag) : Option Datum :=
  giltAb ab211 tag (ersterSchluss91 beginn bisherigerStichtag)

/-- Ein Gegenstand, über den die Hauptversammlung beschließt. -/
inductive Gegenstand211 where
  | eroeffnungsbilanz
  | jahresabschluss
  | entlastungDerAbwickler
  | entlastungDesAufsichtsrats
  | anderer
  deriving DecidableEq, Repr

/-- **§ 211 Abs 2 Satz 1:** Beschließt die Hauptversammlung über den Gegenstand? Über die vier genannten ja; über andere sagt der Satz nichts.
    * @key 10002070/p211/abs2/satz1 -/
def beschlussGegenstand211 (tag : Datum) (g : Gegenstand211) : Option Ausgang :=
  giltAb ab211 tag (if g = .anderer then .nichtGeregelt else .besteht)

/-- Erster Geschäftsjahresbeginn, für den die neue Fassung des § 211 Abs 2 gilt (§ 262 Abs 34 AktG). -/
def ab211Geschaeftsjahr : Datum := ⟨2016, 1, 1⟩

/-- **§ 211 Abs 2 Satz 2, Abs 3 Satz 1, Abs 4 und 5:** Gilt die Vorschrift des UGB? Wie `GmbHG.Liquidation89.ugbVorschrift91`, das dieselben Sätze für die GmbH sinngemäß rechnet.
    `gjBeginn` ist der Beginn des betroffenen Geschäftsjahrs: Die Vorschriften für den Jahresabschluss aus Abs 2 Satz 2 werden für vor 2016 begonnene Geschäftsjahre nicht
    beantwortet (§ 262 Abs 34: alte Fassung).
    * @key 10002070/p211/abs2/satz2
    * @key 10002070/p211/abs3/satz1
    * @key 10002070/p211/abs4
    * @key 10002070/p211/abs5 -/
def ugbVorschrift211 (tag gjBeginn : Datum) (u : Unterlage91) (v : VorschriftUgb91) (pruefungAngeordnet : Bool) : Option Ausgang :=
  if v = .jahresabschlussVorschriften && Datum.lt gjBeginn ab211Geschaeftsjahr then none
  else giltAb ab211 tag (ugbVorschrift91 u v pruefungAngeordnet)

/-- **§ 211 Abs 2 Satz 2 mit § 96 Abs 1:** Bis wann prüft der Aufsichtsrat Jahresabschluss und Lagebericht der Abwicklung und berichtet? Sinngemäß zwei Monate nach der Vorlage
    (`AktG.JahresabschlussFeststellung.pruefungsfristEnde96`, ab 19. Februar 2026).
    * @key 10002070/p211/abs2/satz2 -/
def pruefungsfristEnde211 (k : Fristkalender) (vorlage : Datum) : Option Ende :=
  AustrianLawLean.AktG.JahresabschlussFeststellung.pruefungsfristEnde96 k vorlage

/-- **§ 211 Abs 2 Satz 2 mit § 104 Abs 1:** Ist die Hauptversammlung in den ersten acht Monaten des Geschäftsjahrs der Abwicklung? Gerechnet wie bei der werbenden Gesellschaft
    (`AktG.JahresabschlussFeststellung.hauptversammlungRechtzeitig104`, ab 19. Februar 2026). Die Tagesordnung (§ 104 Abs 2) und die Feststellung (§ 104 Abs 3) rechnet das Modul nicht.
    * @key 10002070/p211/abs2/satz2 -/
def hauptversammlungRechtzeitig211 (k : Fristkalender) (beginnGeschaeftsjahr versammlung : Datum) : Option Wertung :=
  AustrianLawLean.AktG.JahresabschlussFeststellung.hauptversammlungRechtzeitig104 k beginnGeschaeftsjahr versammlung

/-- **§ 211 Abs 3 Satz 2:** Hat das Gericht eine Prüfung des Jahresabschlusses anzuordnen? Antragsteller mit 5 Prozent des Grundkapitals oder dem anteiligen Betrag von
    350 000 Euro (Beträge in Cent) und ein wichtiger Grund (Wertung), gerechnet wie `GmbHG.Liquidation89.pruefung91`. Ohne Antrag oder unter der Schwelle sagt der Satz nichts.
    * @key 10002070/p211/abs3/satz2 -/
def pruefung211 (tag : Datum) (antrag : Bool) (anteil grundkapital : Nat) (wichtigerGrund : Wertung) : Option Ausgang :=
  (pruefung91 antrag anteil grundkapital wichtigerGrund).bind (giltAb ab211 tag)

/-! ## Sätze -/

/-- **§ 210 Abs 2 Satz 1:** Ohne besondere Bestimmung bindet nur das gemeinsame Handeln aller; ein einziger Abwickler genügt, wenn nur er bestellt ist. -/
theorem vertretung210_gesetz :
    wirksamVertreten210 ⟨2026, 12, 24⟩ .gesetz 3 3 false = some .besteht ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ .gesetz 3 2 true = some .ausgeschlossen ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ .gesetz 1 1 false = some .besteht ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ .gesetz 3 4 false = none ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ .gesetz 0 0 false = none ∧
    wirksamVertreten210 ⟨2009, 8, 1⟩ .gesetz 2 2 false = some .besteht ∧
    wirksamVertreten210 ⟨2009, 7, 31⟩ .gesetz 2 2 false = none := by decide

/-- **§ 210 Abs 2 Satz 2:** Satzung oder Bestellung geben eine Einzelbefugnis; der Aufsichtsrat nur mit Ermächtigung; eine Gesamtvertretung zu zweit durch ihn ist offen. -/
theorem vertretung210_aufsichtsrat :
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung .einzeln) 3 1 true = some .besteht ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung .einzeln) 3 1 false = some .ausgeschlossen ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung (.gemeinsam 2)) 3 2 false = some .besteht ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung (.gemeinsam 2)) 3 1 true = some .ausgeschlossen ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.aufsichtsrat .einzeln true) 3 1 true = some .besteht ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.aufsichtsrat .einzeln false) 3 1 true = some .ausgeschlossen ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.aufsichtsrat (.gemeinsam 2) true) 3 2 false = some .offen ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.aufsichtsrat (.gemeinsam 2) false) 3 2 false = some .ausgeschlossen := by decide

/-- **§ 210 Abs 2 Satz 3:** Die Ermächtigung durch Beschluss der Abwickler heilt den Ausschluss für den Handelnden. -/
theorem ermaechtigung210_beispiele :
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ (.aufsichtsrat (.gemeinsam 2) true) 3 0 true .ja ≠ some .besteht ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ (.aufsichtsrat (.gemeinsam 2) true) 3 1 true .ja = some .besteht ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ (.aufsichtsrat (.gemeinsam 2) true) 3 1 true .nein = some .offen ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ (.aufsichtsrat (.gemeinsam 2) true) 3 1 true .offen = some .offen ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ .gesetz 3 1 false .ja = some .besteht ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ .gesetz 3 1 false .nein = some .ausgeschlossen ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ .gesetz 3 1 false .offen = some .offen ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ .gesetz 3 0 false .ja = some .ausgeschlossen ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ .gesetz 3 3 false .nein = some .besteht := by decide

/-- **§ 210 Abs 2 Satz 4 und Abs 3:** Die Abgabe an einen Abwickler genügt; gezeichnet wird mit Firma, Zusatz und Unterschrift. -/
theorem passiv210_beispiele :
    passivvertretung210 ⟨2026, 12, 24⟩ true = some .besteht ∧ passivvertretung210 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    zeichnungFormgerecht210 true true true = true ∧ zeichnungFormgerecht210 true false true = false ∧
    zeichnungFormgerecht210 false true true = false ∧ zeichnungFormgerecht210 true true false = false ∧
    unwirksamGegenDritte210 ⟨2026, 12, 24⟩ .vertretungsbefugnis = some .besteht ∧
    unwirksamGegenDritte210 ⟨2026, 12, 24⟩ .zweckNeuerGeschaefte = some .offen ∧
    neuesGeschaeft209 ⟨2026, 12, 24⟩ .ja = some .besteht ∧ neuesGeschaeft209 ⟨2026, 12, 24⟩ .nein = some .nichtGeregelt ∧
    neuesGeschaeft209 ⟨2026, 12, 24⟩ .offen = some .offen ∧ neuesGeschaeft209 ⟨2009, 7, 31⟩ .ja = none := by decide

/-- **§ 210 Abs 5:** Neu nicht bestellbar, Bestehendes erlischt, gilt als Handlungsvollmacht und ist anzumelden; außerhalb der Abwicklung nichts. -/
theorem prokura210_beispiele :
    prokura210 ⟨2026, 12, 24⟩ true .neueBestellung = some ⟨.ausgeschlossen, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧
    prokura210 ⟨2026, 12, 24⟩ true .bestehende = some ⟨.nichtGeregelt, .besteht, .besteht, .besteht⟩ ∧
    prokura210 ⟨2026, 12, 24⟩ false .neueBestellung = some ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧
    prokura210 ⟨2009, 7, 31⟩ true .bestehende = none := by decide

/-- **§ 209 Abs 3:** Dieselbe Tätigkeit, die beim Vorstand ein Verstoß ist, ist es beim Abwickler nicht. -/
theorem wettbewerb209_abwickler :
    verstossAbwickler209 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ true .unternehmenBetreiben .ja .nein = some .ausgeschlossen ∧
    verstossAbwickler209 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ false .unternehmenBetreiben .ja .nein = some .besteht ∧
    verstossAbwickler209 ⟨2009, 7, 31⟩ ⟨2026, 1, 1⟩ true .unternehmenBetreiben .ja .nein = none := by decide

/-- **§ 211 Abs 1 bis 5:** Die Aufstellungspflicht, die Beschlussgegenstände und die Geltung des UGB. -/
theorem aufstellung211_beispiele :
    aufstellung211 ⟨2026, 12, 24⟩ .eroeffnungsbilanz .nein = some .besteht ∧ aufstellung211 ⟨2026, 12, 24⟩ .lagebericht .nein = some .besteht ∧
    aufstellung211 ⟨2026, 12, 24⟩ .corporateGovernanceBericht .ja = some .besteht ∧ aufstellung211 ⟨2026, 12, 24⟩ .corporateGovernanceBericht .nein = some .nichtGeregelt ∧
    aufstellung211 ⟨2015, 7, 19⟩ .jahresabschluss .ja = none ∧ aufstellung211 ⟨2015, 7, 20⟩ .jahresabschluss .ja = some .besteht ∧
    beschlussGegenstand211 ⟨2026, 12, 24⟩ .entlastungDerAbwickler = some .besteht ∧ beschlussGegenstand211 ⟨2026, 12, 24⟩ .anderer = some .nichtGeregelt ∧
    ersterSchluss211 ⟨2026, 12, 24⟩ (kt 2026 3 1) none = some ⟨2027, 2, 28⟩ ∧ ersterSchluss211 ⟨2026, 12, 24⟩ (kt 2026 3 1) (some (kt 2026 12 31)) = some ⟨2026, 12, 31⟩ ∧
    ugbVorschrift211 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .eroeffnungsbilanz .wertansaetze false = some .ausgeschlossen ∧
    ugbVorschrift211 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .jahresabschluss .buecher false = some .besteht ∧
    ugbVorschrift211 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .lagebericht .jahresabschlussVorschriften false = some .besteht := by decide +kernel

/-- **§ 211 Abs 2 Satz 2:** Für ein 2015 begonnenes Geschäftsjahr keine Antwort zu den Vorschriften für den Jahresabschluss; die §§ 96 und 104 wirken in der Abwicklung mit
    zwei Monaten Prüfung und acht Monaten für die Hauptversammlung. -/
theorem fristen211_beispiele :
    ugbVorschrift211 ⟨2026, 12, 24⟩ ⟨2015, 12, 31⟩ .jahresabschluss .jahresabschlussVorschriften false = none ∧
    ugbVorschrift211 ⟨2026, 12, 24⟩ ⟨2016, 1, 1⟩ .jahresabschluss .jahresabschlussVorschriften false = some .besteht ∧
    ugbVorschrift211 ⟨2026, 12, 24⟩ ⟨2015, 1, 1⟩ .jahresabschluss .buecher false = some .besteht ∧
    pruefungsfristEnde211 argKalender ⟨2026, 3, 10⟩ = AustrianLawLean.AktG.JahresabschlussFeststellung.pruefungsfristEnde96 argKalender ⟨2026, 3, 10⟩ ∧
    (pruefungsfristEnde211 argKalender ⟨2026, 3, 10⟩).map (·.rechtzeitig (Datum.toTag ⟨2026, 5, 11⟩)) = some .ja ∧
    (pruefungsfristEnde211 argKalender ⟨2026, 3, 10⟩).map (·.rechtzeitig (Datum.toTag ⟨2026, 5, 12⟩)) = some .nein ∧
    hauptversammlungRechtzeitig211 argKalender ⟨2026, 3, 1⟩ ⟨2026, 10, 15⟩ = some .ja ∧
    hauptversammlungRechtzeitig211 argKalender ⟨2026, 3, 1⟩ ⟨2026, 12, 15⟩ = some .nein := by decide +kernel

/-- **§ 211 Abs 3 Satz 2:** Genau 5 Prozent reichen (50 000 von 1 000 000 Euro), ein Cent weniger nicht; genau 350 000 Euro reichen auch bei großem Grundkapital; ohne wichtigen Grund oder Antrag nichts. -/
theorem pruefung211_beispiele :
    pruefung211 ⟨2026, 12, 24⟩ true 5000000 100000000 .ja = some .besteht ∧
    pruefung211 ⟨2026, 12, 24⟩ true 4999999 100000000 .ja = some .nichtGeregelt ∧
    pruefung211 ⟨2026, 12, 24⟩ true 35000000 10000000000 .ja = some .besteht ∧
    pruefung211 ⟨2026, 12, 24⟩ true 34999999 10000000000 .ja = some .nichtGeregelt ∧
    pruefung211 ⟨2026, 12, 24⟩ true 5000000 100000000 .nein = some .nichtGeregelt ∧
    pruefung211 ⟨2026, 12, 24⟩ true 5000000 100000000 .offen = some .offen ∧
    pruefung211 ⟨2026, 12, 24⟩ false 100000000 100000000 .ja = some .nichtGeregelt ∧
    pruefung211 ⟨2026, 12, 24⟩ true 1 0 .ja = none ∧
    pruefung211 ⟨2015, 7, 19⟩ true 5000000 100000000 .ja = none := by decide

/-- **Fassungsgrenzen (§§ 209 bis 211):** Am Tag vor dem Beginn der Fassung keine Antwort, am ersten Tag eine. -/
theorem fassung209_grenzen :
    neuesGeschaeft209 ⟨2009, 7, 31⟩ .ja = none ∧ neuesGeschaeft209 ⟨2009, 8, 1⟩ .ja = some .besteht ∧
    verstossAbwickler209 ⟨2009, 8, 1⟩ ⟨2009, 1, 1⟩ true .unternehmenBetreiben .nein .nein = some .ausgeschlossen ∧
    wirksamVertreten210 ⟨2009, 7, 31⟩ .gesetz 1 1 false = none ∧ wirksamVertreten210 ⟨2009, 8, 1⟩ .gesetz 1 1 false = some .besteht ∧
    passivvertretung210 ⟨2009, 7, 31⟩ true = none ∧ passivvertretung210 ⟨2009, 8, 1⟩ true = some .besteht ∧
    unwirksamGegenDritte210 ⟨2009, 7, 31⟩ .vertretungsbefugnis = none ∧ unwirksamGegenDritte210 ⟨2009, 8, 1⟩ .vertretungsbefugnis = some .besteht ∧
    unwirksamGegenDritte210 ⟨2009, 8, 1⟩ .zweckNeuerGeschaefte = some .offen ∧
    (prokura210 ⟨2009, 7, 31⟩ true .bestehende).isNone ∧ (prokura210 ⟨2009, 8, 1⟩ true .bestehende).isSome ∧
    aufstellung211 ⟨2015, 7, 19⟩ .jahresabschluss .ja = none ∧ aufstellung211 ⟨2015, 7, 20⟩ .jahresabschluss .ja = some .besteht ∧
    (ersterSchluss211 ⟨2015, 7, 19⟩ (kt 2015 1 1) none).isNone ∧ (ersterSchluss211 ⟨2015, 7, 20⟩ (kt 2015 1 1) none).isSome ∧
    beschlussGegenstand211 ⟨2015, 7, 19⟩ .jahresabschluss = none ∧ beschlussGegenstand211 ⟨2015, 7, 20⟩ .jahresabschluss = some .besteht ∧
    beschlussGegenstand211 ⟨2015, 7, 20⟩ .anderer = some .nichtGeregelt ∧
    ugbVorschrift211 ⟨2015, 7, 19⟩ ⟨2026, 1, 1⟩ .jahresabschluss .pruefung true = none ∧ ugbVorschrift211 ⟨2015, 7, 20⟩ ⟨2026, 1, 1⟩ .jahresabschluss .pruefung true = some .besteht ∧
    ugbVorschrift211 ⟨2015, 7, 20⟩ ⟨2026, 1, 1⟩ .jahresabschluss .pruefung false = some .ausgeschlossen ∧
    pruefung211 ⟨2015, 7, 19⟩ true 1 10 .ja = none ∧ pruefung211 ⟨2015, 7, 20⟩ true 1 10 .ja = some .besteht := by decide +kernel

/-- **§ 210 Abs 1 und 2:** Wer allein handelt, braucht die Einzelbefugnis; eine Quote ab eins; die Ermächtigung ersetzt, was die Regel schon gibt, nicht. -/
theorem vertretung210_randfaelle :
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung .einzeln) 3 0 true = some .ausgeschlossen ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung (.gemeinsam 1)) 3 1 false = some .besteht ∧
    wirksamVertreten210 ⟨2026, 12, 24⟩ (.satzungOderBestellung (.gemeinsam 0)) 3 0 false = some .ausgeschlossen ∧
    wirksamMitErmaechtigung210 ⟨2026, 12, 24⟩ (.satzungOderBestellung .einzeln) 3 1 true .nein = some .besteht := by decide

end AustrianLawLean.AktG.Abwickler209
