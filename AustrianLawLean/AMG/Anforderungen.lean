import AustrianLawLean.AMG.Begriffe

/-!
# Verbote bei gefährlichen, schlechten oder irreführenden Arzneimitteln (§§ 3 bis 6 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 3 (`NOR40256791`), § 4 (`NOR40256792`), § 5 (`NOR40256793`), § 6 (`NOR40148008`).

* **Sicherheit (§ 3):** „Es ist verboten, Arzneimittel in Verkehr zu bringen, bei denen es nach dem jeweiligen Stand der wissenschaftlichen Erkenntnisse und nach den praktischen Erfahrungen nicht als gesichert erscheint, daß sie bei bestimmungsgemäßem Gebrauch keine schädliche Wirkung haben, die über ein nach den Erkenntnissen der medizinischen Wissenschaft vertretbares Maß hinausgeht.“
* **Qualität (§ 4):** Verboten sind Herstellen und Inverkehrbringen, wenn die Qualität nicht dem Stand der Wissenschaft entspricht; außerdem abgelaufene oder schlecht verpackte Ware. Für das Bundesheer gibt es eine Ausnahme für Abgelaufenes.
* **Irreführung (§ 6):** Verboten sind falsche oder irreführende Bezeichnungen, Aufmachungen und Angaben und Gegenstände, die wie Arzneimittel wirken, ohne es zu sein.
* **Seit wann:** § 3 und § 4 Abs 3 Z 2, 3 und Abs 4 gelten in dieser Fassung seit 1. Jänner 2024 (§ 95 Abs 22 in der Fassung BGBl. I Nr. 186/2023), § 6 nach dem RIS seit 13. März 2013. Davor antwortet das Modell `offen`.

## Rechtsprechung

Gesucht am 1. Jänner 2027 über die Normen `AMG §3`, `§4`, `§6` bei OGH (Justiz) und VwGH, Rechtssätze zu § 6 alle gelesen:

* **Nicht belegte Wirkung:** »Gesundheitsbezogene Angaben sind dann irreführend, wenn Wirkungen behauptet werden, die nach dem jeweiligen Stand der wissenschaftlichen Erkenntnis nicht hinreichend belegt sind« (OGH RS0051518, zuletzt 4 Ob 58/22s, mit Hinweis auf § 6 Abs 3 Z 1).
* **Nur Beispiele:** § 6 Abs 3 zählt nur beispielsweise auf (RS0118492, zuletzt 4 Ob 136/17d). `irrefuehrend` prüft deshalb auch die Grundregel.
* **Strenger Maßstab**, auch bei Werbung gegenüber Fachleuten (RS0121785, zuletzt 4 Ob 200/19v). Einen zivilrechtlichen Anspruch auf Unterlassung gibt § 6 nicht, wohl aber § 2 UWG (RS0051513, zuletzt 4 Ob 136/17d).

Zu §§ 3 und 4 ist nichts tragend übernommen. Zu abgelaufener Ware siehe `AMG.Zulassungspflicht`.

## Spannungen

### Altes Wehrgesetz in § 4 Abs 4

* **Art:** Wortlaut.
* **Wortlaut:** § 4 Abs 4 nennt den Einsatz des Bundesheeres „gemäß § 2 Abs. 1 lit. a des Wehrgesetzes 1990, BGBl. Nr. 305“, § 8 Abs 1 Z 3 lit a dagegen ‚des Wehrgesetzes 2001, BGBl. I Nr. 146‘.
* **Rechtsprechung:** Keine gefunden.
* **Modell:** Der Einsatz des Bundesheeres ist Eingabe, ohne Gesetzesfassung.

## Annahmen

* **Abgelaufene Ware für das Bundesheer:** § 4 Abs 4 nennt nur das überschrittene Verfalldatum. Ist auch die Haltbarkeit nicht mehr gegeben (Abs 3 Z 1), ist offen, ob die Ausnahme hilft.
* **Arzneibuch (§ 4 Abs 2 Z 1):** Gibt es eine Norm im österreichischen oder einem anderen Arzneibuch des EWR, genügt dem Modell die Angabe, ob die Ware diese Norm erfüllt.

## Nicht modelliert

* @nicht-modelliert p5/abs1: Verordnungspflicht des Ministers ohne Rechtsfolge für Private; der Wortlaut nennt ein Ministerium ‚für Gesundheit und Umweltschutz‘.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 6 AMG: Verbote für unsichere, schlechte, abgelaufene und irreführende Arzneimittel, Ausnahmen von Verordnungen | `amg_unsicher_verboten`, `amg_bundesheer_ausnahme`, `amg_irrefuehrung_beispiele`

namespace AustrianLawLean.AMG.Anforderungen

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 3: Sicherheit -/

/-- § 3: Ist es verboten, dieses Arzneimittel in Verkehr zu bringen? `gesichertVertretbar`: Es erscheint gesichert, dass es bei bestimmungsgemäßem Gebrauch keine über das vertretbare Maß hinausgehende schädliche Wirkung hat; `inVerkehr`: Es wird in Verkehr gebracht. `nein` heißt nur: nicht nach § 3.
    * @key p3/t1 -/
def verbotenNachP3 (tag : Datum) (inVerkehr gesichertVertretbar : Wertung) : Wertung :=
  if Begriff.heutigeFassung tag then und inVerkehr gesichertVertretbar.nicht else .offen

/-- **Unsicheres darf nicht in Verkehr:** Ist die Sicherheit nicht gesichert, ist das Inverkehrbringen verboten. -/
theorem amg_unsicher_verboten : verbotenNachP3 ⟨2027, 1, 1⟩ .ja .nein = .ja := by decide

/-- Alle Ausgänge des § 3. -/
theorem amg_sicherheit_beispiele :
    verbotenNachP3 ⟨2027, 1, 1⟩ .ja .ja = .nein ∧ verbotenNachP3 ⟨2027, 1, 1⟩ .nein .nein = .nein ∧ verbotenNachP3 ⟨2027, 1, 1⟩ .ja .offen = .offen ∧
    verbotenNachP3 ⟨2023, 12, 31⟩ .ja .nein = .offen ∧ verbotenNachP3 ⟨2024, 1, 1⟩ .ja .nein = .ja := by
  decide

/-! ## § 4: Qualität -/

/-- Stand einer Qualitätsnorm: es gibt keine, oder die Ware erfüllt sie oder verletzt sie. -/
inductive Normstand where
  | keine
  | erfuellt
  | verletzt
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Entspricht die Qualität nicht dem Stand der Wissenschaft? Maßgeblich ist die erste vorhandene Norm: Arzneibuch (Z 1), anderes gleichwertiges Arzneibuch (Z 2), international anerkannte Mindestnorm (Z 3), Norm des Herstellers (Z 4). Wird sie verletzt, `ja`; sonst bleibt es offen, denn die Aufzählung ist nur ein Beispiel (‚insbesondere‘).
    * @key p4/abs2 -/
def qualitaetUngenuegend (z1 z2 z3 z4 : Normstand) : Wertung :=
  let massgeblich := if z1 != .keine then z1 else if z2 != .keine then z2 else if z3 != .keine then z3 else z4
  if massgeblich == .verletzt then .ja else .offen

/-- § 4 Abs 1: Verboten ist, Arzneimittel oder Wirkstoffe mit ungenügender Qualität herzustellen oder in Verkehr zu bringen. `herstellenOderInverkehr`: eines der beiden geschieht.
    * @key p4/abs1 -/
def verbotenNachP4Abs1 (herstellenOderInverkehr qualitaetUngenuegend : Wertung) : Wertung := und herstellenOderInverkehr qualitaetUngenuegend

/-- Eigenschaften für § 4 Abs 3 und 4. -/
structure Ware where
  /-- Die Haltbarkeit ist nicht mehr gegeben. -/
  haltbarkeitWeg : Wertung
  /-- Verfalldatum. -/
  verfall : Datum
  /-- Die Handelspackung kann die Qualität nachteilig beeinflussen. -/
  packungSchaedlich : Wertung
  /-- Es ist eine Arzneispezialität. -/
  arzneispezialitaet : Bool

/-- Der Einsatz des Bundesheeres (§ 4 Abs 4). -/
structure Bundesheer where
  /-- Für den Fall eines Einsatzes nach dem Wehrgesetz. -/
  einsatzfall : Bool
  /-- Für die Arzneimittelversorgung unerlässlich. -/
  unerlaesslich : Wertung
  /-- Durch Untersuchungen ist festgestellt, dass der Gesundheitsschutz gewahrt bleibt. -/
  untersuchtSicher : Wertung

/-- Kein Einsatz. -/
def keinEinsatz : Bundesheer := ⟨false, .nein, .nein⟩

/-- § 4 Abs 4: Die Ausnahme für abgelaufene Arzneispezialitäten greift.
    * @key p4/abs4 -/
def bundesheerAusnahme (w : Ware) (b : Bundesheer) : Wertung :=
  if w.arzneispezialitaet && b.einsatzfall then und b.unerlaesslich b.untersuchtSicher else .nein

/-- § 4 Abs 3 mit Abs 4: Ist das Inverkehrbringen am Tag `heute` wegen Haltbarkeit, Verfalldatum oder Packung verboten? Die Ausnahme für das Bundesheer nimmt nur das Verfalldatum weg; ob sie auch die fehlende Haltbarkeit deckt, ist offen (Lesart). `nein` heißt nur: nicht nach § 4 Abs 3.
    * @key p4/abs3 -/
def verbotenNachP4Abs3 (heute : Datum) (w : Ware) (b : Bundesheer) : Wertung :=
  if !Begriff.heutigeFassung heute then .offen
  else
    let abgelaufen := ofBool (Datum.lt w.verfall heute)
    let heer := bundesheerAusnahme w b
    let haltbarkeit := if heer == .nein then w.haltbarkeitWeg else und w.haltbarkeitWeg .offen
    oder haltbarkeit (oder (und abgelaufen heer.nicht) w.packungSchaedlich)

/-- **Bundesheer:** Mit Unerlässlichkeit und Untersuchung darf eine Spezialität nach dem Verfalldatum in Verkehr bleiben, wenn sie noch haltbar ist und die Packung nicht schadet. -/
theorem amg_bundesheer_ausnahme :
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ ⟨true, .ja, .ja⟩ = .nein := by decide

/-- Alle Ausgänge des § 4: letzter Tag der Haltbarkeit, Tag danach, Bundesheer ohne Untersuchung, Wirkstoff, Packung, Qualitätsnormen. -/
theorem amg_qualitaet_beispiele :
    verbotenNachP4Abs3 ⟨2027, 1, 31⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ keinEinsatz = .nein ∧
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ keinEinsatz = .ja ∧
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ ⟨true, .ja, .nein⟩ = .ja ∧
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ ⟨true, .nein, .ja⟩ = .ja ∧
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, false⟩ ⟨true, .ja, .ja⟩ = .ja ∧
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ ⟨false, .ja, .ja⟩ = .ja ∧
    verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.ja, ⟨2027, 1, 31⟩, .nein, true⟩ ⟨true, .ja, .ja⟩ = .offen ∧
    verbotenNachP4Abs3 ⟨2027, 1, 1⟩ ⟨.ja, ⟨2027, 1, 31⟩, .nein, true⟩ keinEinsatz = .ja ∧
    verbotenNachP4Abs3 ⟨2027, 1, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .ja, true⟩ ⟨true, .ja, .ja⟩ = .ja ∧
    verbotenNachP4Abs3 ⟨2023, 12, 31⟩ ⟨.ja, ⟨2023, 1, 31⟩, .ja, true⟩ keinEinsatz = .offen ∧
    qualitaetUngenuegend .verletzt .erfuellt .erfuellt .erfuellt = .ja ∧ qualitaetUngenuegend .erfuellt .verletzt .verletzt .verletzt = .offen ∧
    qualitaetUngenuegend .keine .verletzt .erfuellt .erfuellt = .ja ∧ qualitaetUngenuegend .keine .erfuellt .verletzt .verletzt = .offen ∧
    qualitaetUngenuegend .keine .keine .verletzt .erfuellt = .ja ∧ qualitaetUngenuegend .keine .keine .erfuellt .verletzt = .offen ∧
    qualitaetUngenuegend .keine .keine .keine .verletzt = .ja ∧ qualitaetUngenuegend .keine .keine .keine .keine = .offen ∧
    verbotenNachP4Abs1 .ja .ja = .ja ∧ verbotenNachP4Abs1 .nein .ja = .nein ∧ verbotenNachP4Abs1 .ja .offen = .offen := by
  decide

/-! ## § 5 Abs 2 und 3: Ausnahmen von einer Verordnung -/

/-- § 5 Abs 2 und Abs 3 Satz 1: Kann eine Arzneispezialität von der Verordnung ausgenommen werden? Ist eine Gefährdung der Arzneimittelsicherheit zu besorgen, nein; sonst liegt es im Ermessen (`offen`).
    * @key p5/abs2
    * @key p5/abs3/satz1 -/
def ausnahmeVonVerordnung (gefaehrdungNichtZuBesorgen : Wertung) : Wertung :=
  if gefaehrdungNichtZuBesorgen == .nein then .nein else .offen

/-- § 5 Abs 3 Satz 2: Der Bescheid ist zu widerrufen, wenn nachträglich bekannt wird, dass die Voraussetzungen nicht gegeben sind.
    * @key p5/abs3/satz2 -/
def widerrufNoetig (nachtraeglichNichtGegeben : Bool) : Wertung := if nachtraeglichNichtGegeben then .ja else .offen

/-- Ausnahme und Widerruf. -/
theorem amg_ausnahme_beispiele :
    ausnahmeVonVerordnung .nein = .nein ∧ ausnahmeVonVerordnung .ja = .offen ∧ ausnahmeVonVerordnung .offen = .offen ∧ widerrufNoetig true = .ja ∧ widerrufNoetig false = .offen := by
  decide

/-! ## § 6: Irreführung -/

/-- Merkmale einer möglichen Irreführung (§ 6 Abs 3). -/
structure Angabe where
  /-- Die Angabe entspricht nicht den Tatsachen oder ist sonst zur Irreführung geeignet. -/
  unwahrOderGeeignet : Wertung
  /-- Z 1: Wirksamkeit oder Eigenschaft wird behauptet, die nicht hinreichend belegt ist. -/
  nichtBelegt : Wertung
  /-- Z 2: erweckt fälschlich den Eindruck sicheren Erfolgs oder fehlender schädlicher Wirkungen. -/
  falscheSicherheit : Wertung
  /-- Z 3: Bezeichnung oder Aufmachung zur Verwechslung geeignet. -/
  verwechslungsfaehig : Wertung

/-- § 6 Abs 3: Irreführend nach einem der Beispiele oder der Grundregel.
    * @key p6/abs3 -/
def irrefuehrend (a : Angabe) : Wertung := oder a.unwahrOderGeeignet (oder a.nichtBelegt (oder a.falscheSicherheit a.verwechslungsfaehig))

/-- § 6 Abs 1: Inverkehrbringen mit irreführender Bezeichnung oder Aufmachung ist verboten.
    * @key p6/abs1 -/
def verbotenNachP6Abs1 (inVerkehr : Wertung) (aufmachung : Angabe) : Wertung := und inVerkehr (irrefuehrend aufmachung)

/-- § 6 Abs 2: Auch Angaben im Zusammenhang mit dem Inverkehrbringen sind verboten, wenn sie irreführen.
    * @key p6/abs2 -/
def verbotenNachP6Abs2 (imZusammenhangMitInverkehrbringen : Wertung) (angabe : Angabe) : Wertung := und imZusammenhangMitInverkehrbringen (irrefuehrend angabe)

/-- § 6 Abs 4: Gegenstände für den Körper, die wie Arzneimittel wirken, aber keine sind: Ankündigen und Inverkehrbringen sind verboten.
    * @key p6/abs4 -/
def verbotenNachP6Abs4 (ankuendigenOderInverkehr fuerDenKoerper weckFalschErwartung : Wertung) : Wertung :=
  und ankuendigenOderInverkehr (und fuerDenKoerper weckFalschErwartung)

/-- Eine Angabe ohne jeden Mangel. -/
def unbedenklicheAngabe : Angabe := ⟨.nein, .nein, .nein, .nein⟩

/-- Jede der Gruppen genügt; ohne Mangel ist es keine Irreführung. -/
theorem amg_irrefuehrung_beispiele :
    irrefuehrend { unbedenklicheAngabe with unwahrOderGeeignet := .ja } = .ja ∧ irrefuehrend { unbedenklicheAngabe with nichtBelegt := .ja } = .ja ∧
    irrefuehrend { unbedenklicheAngabe with falscheSicherheit := .ja } = .ja ∧ irrefuehrend { unbedenklicheAngabe with verwechslungsfaehig := .ja } = .ja ∧
    irrefuehrend unbedenklicheAngabe = .nein ∧ irrefuehrend { unbedenklicheAngabe with unwahrOderGeeignet := .offen } = .offen ∧
    verbotenNachP6Abs1 .ja { unbedenklicheAngabe with nichtBelegt := .ja } = .ja ∧ verbotenNachP6Abs1 .nein { unbedenklicheAngabe with nichtBelegt := .ja } = .nein ∧
    verbotenNachP6Abs2 .ja { unbedenklicheAngabe with falscheSicherheit := .ja } = .ja ∧ verbotenNachP6Abs2 .ja unbedenklicheAngabe = .nein ∧
    verbotenNachP6Abs4 .ja .ja .ja = .ja ∧ verbotenNachP6Abs4 .ja .ja .nein = .nein ∧ verbotenNachP6Abs4 .ja .nein .ja = .nein ∧ verbotenNachP6Abs4 .nein .ja .ja = .nein := by
  decide

example : keinEinsatz = ⟨false, .nein, .nein⟩ := rfl

end AustrianLawLean.AMG.Anforderungen
