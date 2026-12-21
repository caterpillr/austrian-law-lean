import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Inkrafttretensregeln: Schema, Verweisungen und Bezeichnungen (§§ 515, 517 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 515 (`NOR40050676`), § 517 (`NOR40050678`).

Das Modul gibt den Inkrafttretensregeln des § 514 (Modul `StPO.KraftTretenDaten`) ihr **Schema**: eine Wirkung (in Kraft, außer Kraft) tritt an einem Kalendertag, mit Ablauf eines Kalendertags, am Tag nach der Kundmachung oder am Monatsersten nach der Kundmachung ein (`Zeit`, `Eintrag`, `Zeit.wirksamAb`, `Eintrag.eingetreten`, `imFenster` für befristete Fassungen). Die Kundmachung ist Eingabe, nicht Gesetzestext. Dazu die zwei Regeln des § 515: **dynamische Verweisungen** auf Bundesrecht und unmittelbar anwendbare Rechtsakte (Abs 1 Satz 1, `massgebendeFassung`), Umlenkung von Verweisen anderer Bundesgesetze auf die neuen Bestimmungen (Satz 2, `verweisAufNeue`) und die **geschlechtsneutrale Auslegung** (Abs 2). § 517 (Vollziehungsklausel) hat keine Rechenregel.

Zitate:
* **§ 515 StPO:**
  * § 515 Abs 1 Satz 1: „Verweisungen in diesem Gesetz auf andere Rechtsvorschriften des Bundes oder auf unmittelbar anwendbare Rechtsakte der Europäischen Gemeinschaft sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * § 515 Abs 1 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem In-Kraft-Treten des Strafprozessreformgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
  * § 515 Abs 2 Satz 1: „Soweit in diesem Gesetz personenbezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise.“
  * § 515 Abs 2 Satz 2: „Bei der Anwendung auf bestimmte Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 517 StPO:**
  * § 517: „Mit der Vollziehung dieses Gesetzes ist der Bundesminister für Justiz betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 515 (1 Treffer), § 517 (0). 0 Treffer heißt nur, dass unter der Norm im RIS nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

* § 515 Abs 1, OGH **RS0126821** (`ECLI:AT:OGH0002:2011:RS0126821`, 15Os172/10y (15Os173/10w); 2011-04-13): »§ 103 Abs 4 letzter Satz TKG 2003 bietet eine hinreichende Grundlage dafür, dass ein Betreiber seiner auf § 110 Abs 1 StPO gegründeten Auskunftsverpflichtung betreffend Stammdaten gegenüber gerichtlichen, aber seit 1. Jänner 2008 auch staatsanwaltlichen (§ 515 Abs 1 StPO) Auskunftsersuchen zwecks Aufklärung und Verfolgung einer bestimmten Straftat nachkommen kann, indem er – gegebenenfalls zur Verifizierung der Stammdaten erforderliche – Verkehrsdaten speichert und verarbeitet.« Der Rechtssatz wendet die Umlenkung der Verweisung (Satz 2) an: Ein Verweis des TKG auf gerichtliche Ersuchen erfasst seit dem 1. Jänner 2008 auch staatsanwaltliche. Das Modell rechnet die Umlenkung allgemein (`verweisAufNeue`), nicht das TKG.

## Spannungen

## Befunde

* **Zeitpunkte (`wirksamAb_beispiele`, `eingetreten_beispiele`, `imFenster_beispiele`):** ‚Mit Ablauf des 31. Dezember 2028‘ wirkt erst am 1. Jänner 2029; ‚mit dem auf den Tag der Kundmachung folgenden Monatsersten‘ ist auch bei einer Kundmachung an einem Monatsersten der nächste Monatserste. Die befristete Fassung (Beginn, Ende ‚mit Ablauf‘) ist am letzten Tag noch in Kraft.
* **Dynamische Verweisung (`dynamische_verweisung_beispiele`, `massgebende_fassung_beispiele`):** Auf Bundesrecht und unmittelbar anwendbare Rechtsakte der Europäischen Gemeinschaft verweist die StPO dynamisch; die Fassung bestimmt sich nach dem Anwendungstag, unabhängig von der Reihenfolge, in der die Fassungsbeginne vorliegen. Für andere Ziele (Landesrecht, Richtlinien) trifft Satz 1 keine Aussage (`nichtGeregelt`).
* **Umlenkung (`verweis_auf_neue_beispiele`):** Wo eine neue Bestimmung an die Stelle der alten tritt, geht der Verweis auf die neue, sonst bleibt er.
* **Bezeichnungen (`geschlechtsneutral_beispiele`):** Frauen und Männer sind erfasst; für andere Personen nennt der Text weder eine Erfassung noch eine Form (`nichtGeregelt`).

**Annahmen:**

* Der Beginn eines in Kraft tretenden ‚mit 1. Jänner‘ ist der Beginn des Tages; ‚mit Ablauf des 31. Dezember‘ tritt die Wirkung ab dem Folgetag ein.
* Die Kundmachung ist ein Datum, das der Aufrufer liefert; das Modul kennt keine Bundesgesetzblätter.

## Mutationstest

`tools/mutiere.py`, `-j 2`, Endstand 21. 12. 2026: 41 Mutanten, 33 gültig, 32 getötet, 1 überlebt, 8 ungültig. Der Überlebende ist gleichwertig: `Datum.le` statt `Datum.lt` in `geltendeFassung` (bei gleichen Tagen ist beides dasselbe Datum). `dynamischeVerweisung`, `verweisAufNeue` und `bezeichnungErfasst` bekommen vom Werkzeug keinen gültigen Mutanten (Aufzählung, Einzeiler); dafür 7 Handmutanten, alle getötet. Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

* @nicht-modelliert p517/t1: Vollziehungsklausel (‚Mit der Vollziehung dieses Gesetzes ist der Bundesminister für Justiz betraut.‘): Organisationsnorm ohne Zahl, Frist, Voraussetzung oder Ausnahme; es gibt nichts zu rechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 515, 517 StPO (Inkrafttretensregeln: Schema, Verweisungen, Bezeichnungen), OGH RS0126821 | `wirksamAb_beispiele`, `eingetreten_beispiele`, `imFenster_beispiele`, `massgebende_fassung_beispiele`, `verweis_auf_neue_beispiele`

namespace AustrianLawLean.StPO.KraftTreten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Schema für Inkrafttretensregeln -/

/-- Ein Bundesgesetzblatt der Reihe I (nur die Reihe I kommt in § 514 vor), etwa `BGBl. I Nr. 52/2009` als Jahr 2009, Nummer 52. -/
structure Novelle where
  /-- Jahr der Kundmachung. -/
  jahr : Nat
  /-- Nummer im Jahr. -/
  nr : Nat
  deriving DecidableEq, Repr

/-- Wann eine Wirkung eintritt: mit einem Kalendertag, mit Ablauf eines Kalendertags, mit dem der Kundmachung folgenden Tag oder mit dem auf den Tag der Kundmachung folgenden Monatsersten. -/
inductive Zeit where
  /-- ‚mit 1. Jänner 2008‘: Beginn des genannten Tages (Lesart, siehe Kopf). -/
  | ab (tag : Datum)
  /-- ‚mit Ablauf des 31. Dezember 2016‘: der genannte Tag gilt noch, ab dem Folgetag tritt die Wirkung ein. -/
  | mitAblauf (tag : Datum)
  /-- ‚mit dem der Kundmachung folgenden Tag‘. -/
  | folgetagKundmachung
  /-- ‚mit dem auf den Tag der Kundmachung folgenden Monatsersten‘. -/
  | ersterNachKundmachung
  deriving DecidableEq, Repr

/-- Die Wirkung, die ein Absatz anordnet: Inkrafttreten oder (wieder) Außerkrafttreten. -/
inductive Wirkung where
  | inKraft
  | ausserKraft
  deriving DecidableEq, Repr

/-- Ein Eintrag der Inkrafttretensregeln: Absatz (mit Satz), das Bundesgesetz oder die Bundesgesetze, in deren Fassung die Bestimmungen stehen (leer, wenn der Absatz keines nennt), die Wirkung und der Zeitpunkt. -/
structure Eintrag where
  /-- Bezeichnung des Absatzes in § 514, etwa ‚5/1‘ für Absatz 5 Satz 1. -/
  absatz : String
  /-- Genannte Bundesgesetze. -/
  novellen : List Novelle
  /-- Inkrafttreten oder Außerkrafttreten. -/
  wirkung : Wirkung
  /-- Zeitpunkt der Wirkung. -/
  zeit : Zeit
  deriving DecidableEq, Repr

/-- Erster Tag des Monats nach dem Monat des gegebenen Tages (Dezember: Jänner des Folgejahres). -/
def ersterDesFolgemonats (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Der erste Kalendertag, an dem die Wirkung gilt. Die Kundmachung ist Eingabe: Ohne sie lassen sich die auf die Kundmachung bezogenen Zeiten nicht berechnen (`none`).
    `Zeit.ab d` wirkt am Tag `d` selbst, `Zeit.mitAblauf d` am Folgetag von `d`. -/
def Zeit.wirksamAb (z : Zeit) (kundmachung : Option Datum) : Option Datum :=
  match z with
  | .ab tag => some tag
  | .mitAblauf tag => some tag.folgetag
  | .folgetagKundmachung => kundmachung.map Datum.folgetag
  | .ersterNachKundmachung => kundmachung.map ersterDesFolgemonats

/-- Ob die Wirkung des Eintrags am gegebenen Tag schon eingetreten ist: `ja` ab dem ersten Tag der Wirkung, davor `nein`; fehlt die Kundmachung, auf die sich die Zeit bezieht, `offen`. -/
def Eintrag.eingetreten (e : Eintrag) (kundmachung : Option Datum) (tag : Datum) : Wertung :=
  match e.zeit.wirksamAb kundmachung with
  | some ab => Wertung.ofBool (Datum.le ab tag)
  | none => Wertung.offen

/-- Ob die Bestimmung am gegebenen Tag in Kraft ist, wenn ein Eintrag sie in Kraft setzt und ein zweiter sie wieder außer Kraft setzt (befristete Fassung): in Kraft, sobald der erste Eintrag wirkt und der zweite noch nicht. -/
def imFenster (beginn ende : Eintrag) (kundmachungBeginn kundmachungEnde : Option Datum) (tag : Datum) : Wertung :=
  Wertung.und (beginn.eingetreten kundmachungBeginn tag) (Wertung.nicht (ende.eingetreten kundmachungEnde tag))

/-- Beispieleintrag: Inkrafttreten ‚mit 1. Jänner 2017‘ (Beispielwert, Absatz ‚35‘). -/
def beispielBeginn : Eintrag := ⟨"35", [⟨2016, 121⟩], .inKraft, .ab ⟨2017, 1, 1⟩⟩

/-- Beispieleintrag: Außerkrafttreten ‚mit Ablauf des 31. Dezember 2028‘ (Beispielwert, Absatz ‚35/5‘). -/
def beispielEnde : Eintrag := ⟨"35/5", [⟨2016, 121⟩], .ausserKraft, .mitAblauf ⟨2028, 12, 31⟩⟩

/-- Beispieleintrag: Inkrafttreten ‚mit dem der Kundmachung folgenden Tag‘ (Beispielwert, Absatz ‚45‘). -/
def beispielKundmachung : Eintrag := ⟨"45", [⟨2020, 24⟩], .inKraft, .folgetagKundmachung⟩

/-- Beispieleintrag: Inkrafttreten ‚mit dem auf den Tag der Kundmachung folgenden Monatsersten‘ (Beispielwert, Absatz ‚49‘). -/
def beispielMonatserster : Eintrag := ⟨"49", [⟨2021, 190⟩], .inKraft, .ersterNachKundmachung⟩

/-- Beispiele zur Berechnung des ersten Tages: ‚mit Ablauf‘ rückt auf den Folgetag, auch über Monat und Jahr; Kundmachung 31. 12. gibt 1. 1.; der Monatserster folgt dem Kundmachungstag streng (auch wenn die Kundmachung auf einen Monatsersten fällt); ohne Kundmachung ist nichts zu berechnen. -/
theorem wirksamAb_beispiele :
    beispielBeginn.zeit.wirksamAb none = some ⟨2017, 1, 1⟩ ∧
    beispielEnde.zeit.wirksamAb none = some ⟨2029, 1, 1⟩ ∧
    (Zeit.mitAblauf ⟨2026, 2, 28⟩).wirksamAb none = some ⟨2026, 3, 1⟩ ∧
    beispielKundmachung.zeit.wirksamAb (some ⟨2020, 4, 30⟩) = some ⟨2020, 5, 1⟩ ∧
    beispielKundmachung.zeit.wirksamAb (some ⟨2020, 12, 31⟩) = some ⟨2021, 1, 1⟩ ∧
    beispielKundmachung.zeit.wirksamAb none = none ∧
    beispielMonatserster.zeit.wirksamAb (some ⟨2021, 6, 15⟩) = some ⟨2021, 7, 1⟩ ∧
    beispielMonatserster.zeit.wirksamAb (some ⟨2021, 6, 1⟩) = some ⟨2021, 7, 1⟩ ∧
    beispielMonatserster.zeit.wirksamAb (some ⟨2021, 12, 3⟩) = some ⟨2022, 1, 1⟩ ∧
    beispielMonatserster.zeit.wirksamAb none = none := by
  decide

/-- Beispiele zum Eintreten: am Vortag des ersten Tages `nein`, am ersten Tag `ja`; ‚mit Ablauf des 31. 12. 2028‘ ist am 31. 12. 2028 noch nicht eingetreten, am 1. 1. 2029 schon; ohne Kundmachung `offen`. -/
theorem eingetreten_beispiele :
    beispielBeginn.eingetreten none ⟨2016, 12, 31⟩ = .nein ∧
    beispielBeginn.eingetreten none ⟨2017, 1, 1⟩ = .ja ∧
    beispielEnde.eingetreten none ⟨2028, 12, 31⟩ = .nein ∧
    beispielEnde.eingetreten none ⟨2029, 1, 1⟩ = .ja ∧
    beispielKundmachung.eingetreten (some ⟨2020, 4, 30⟩) ⟨2020, 4, 30⟩ = .nein ∧
    beispielKundmachung.eingetreten (some ⟨2020, 4, 30⟩) ⟨2020, 5, 1⟩ = .ja ∧
    beispielKundmachung.eingetreten none ⟨2020, 5, 1⟩ = .offen := by
  decide

/-- Beispiele zur befristeten Fassung (Beginn 1. 1. 2017, Ende ‚mit Ablauf des 31. 12. 2028‘): davor nicht, in der Mitte und am letzten Tag des Fensters in Kraft, danach nicht mehr; ohne die nötige Kundmachung offen, außer nach dem Ende der Frist (dann nein, weil die Fassung jedenfalls abgelaufen ist). -/
theorem imFenster_beispiele :
    imFenster beispielBeginn beispielEnde none none ⟨2016, 12, 31⟩ = .nein ∧
    imFenster beispielBeginn beispielEnde none none ⟨2017, 1, 1⟩ = .ja ∧
    imFenster beispielBeginn beispielEnde none none ⟨2028, 12, 31⟩ = .ja ∧
    imFenster beispielBeginn beispielEnde none none ⟨2029, 1, 1⟩ = .nein ∧
    imFenster beispielKundmachung beispielEnde none none ⟨2028, 12, 31⟩ = .offen ∧
    imFenster beispielKundmachung beispielEnde none none ⟨2029, 1, 1⟩ = .nein := by
  decide

/-! ## § 515: Verweisungen und geschlechtsneutrale Auslegung -/

/-- Worauf eine Verweisung der StPO zeigt: auf eine Rechtsvorschrift des Bundes, auf einen unmittelbar anwendbaren Rechtsakt der Europäischen Gemeinschaft oder auf etwas anderes (Landesrecht, nicht unmittelbar anwendbares Unionsrecht, Normen anderer Staaten). -/
inductive Verweisziel where
  | bundesrecht
  | unmittelbarAnwendbarerRechtsakt
  | sonstiges
  deriving DecidableEq, Repr

/-- § 515 Abs 1 Satz 1: Verweisungen auf andere Bundesvorschriften oder unmittelbar anwendbare Rechtsakte sind Verweisungen auf die jeweils geltende Fassung (dynamisch, `besteht`). Für sonstige Ziele sagt der Satz nichts (`nichtGeregelt`, kein ‚nur‘: Er schließt eine dynamische Verweisung auf anderes nicht aus).
    @key p515/abs1/satz1 -/
def dynamischeVerweisung (z : Verweisziel) : Ausgang :=
  match z with
  | .bundesrecht => .besteht
  | .unmittelbarAnwendbarerRechtsakt => .besteht
  | .sonstiges => .nichtGeregelt

/-- Welche Fassung einer Vorschrift eine Verweisung trifft. -/
inductive Massgeblich where
  /-- Die Fassung, die an dem genannten Tag zu gelten begann. -/
  | fassungVon (beginn : Datum)
  /-- Am Tag war keine Fassung in Kraft. -/
  | keineFassung
  /-- Das Verweisziel ist nicht von § 515 Abs 1 Satz 1 erfasst. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die jüngste Fassung, deren Beginn am gegebenen Tag schon erreicht ist (`none`, wenn keine). -/
def geltendeFassung (fassungsbeginne : List Datum) (tag : Datum) : Option Datum :=
  fassungsbeginne.foldl
    (fun acc b =>
      if Datum.le b tag then
        match acc with
        | none => some b
        | some a => if Datum.lt a b then some b else some a
      else acc)
    none

/-- § 515 Abs 1 Satz 1 gerechnet: Für ein Bundesrecht-Ziel oder einen unmittelbar anwendbaren Rechtsakt trifft die Verweisung die am Anwendungstag jeweils geltende Fassung (jüngster Fassungsbeginn bis zu diesem Tag), für ein sonstiges Ziel nichts Geregeltes.
    @key p515/abs1/satz1 -/
def massgebendeFassung (z : Verweisziel) (fassungsbeginne : List Datum) (anwendungstag : Datum) : Massgeblich :=
  match dynamischeVerweisung z with
  | .besteht =>
    match geltendeFassung fassungsbeginne anwendungstag with
    | some b => .fassungVon b
    | none => .keineFassung
  | _ => .nichtGeregelt

/-- Beispiele zu Satz 1: Fassungen ab 1. 1. 2020 und 1. 7. 2023 (Beispielwerte, unabhängig von der Reihenfolge in der Liste): vor der ersten keine, dazwischen die erste, am Beginn der zweiten schon die zweite; für ein sonstiges Ziel nichts Geregeltes. -/
theorem massgebende_fassung_beispiele :
    massgebendeFassung .bundesrecht [⟨2020, 1, 1⟩, ⟨2023, 7, 1⟩] ⟨2019, 12, 31⟩ = .keineFassung ∧
    massgebendeFassung .bundesrecht [⟨2020, 1, 1⟩, ⟨2023, 7, 1⟩] ⟨2022, 5, 5⟩ = .fassungVon ⟨2020, 1, 1⟩ ∧
    massgebendeFassung .bundesrecht [⟨2020, 1, 1⟩, ⟨2023, 7, 1⟩] ⟨2024, 1, 1⟩ = .fassungVon ⟨2023, 7, 1⟩ ∧
    massgebendeFassung .bundesrecht [⟨2023, 7, 1⟩, ⟨2020, 1, 1⟩] ⟨2023, 7, 1⟩ = .fassungVon ⟨2023, 7, 1⟩ ∧
    massgebendeFassung .unmittelbarAnwendbarerRechtsakt [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ = .fassungVon ⟨2020, 1, 1⟩ ∧
    massgebendeFassung .sonstiges [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ = .nichtGeregelt := by
  decide

/-- Beispiele: Bundesrecht und unmittelbar anwendbare Rechtsakte verweisen dynamisch, für sonstige Ziele ist nichts geregelt. -/
theorem dynamische_verweisung_beispiele :
    dynamischeVerweisung .bundesrecht = .besteht ∧
    dynamischeVerweisung .unmittelbarAnwendbarerRechtsakt = .besteht ∧
    dynamischeVerweisung .sonstiges = .nichtGeregelt := by
  decide

/-- § 515 Abs 1 Satz 2: Wird in einem anderen Bundesgesetz auf eine Bestimmung verwiesen, an deren Stelle mit dem Inkrafttreten des Strafprozessreformgesetzes eine neue tritt, so gilt die Verweisung der neuen Bestimmung. Ersetzt wird, was die gegebene Abbildung ersetzt; sonst bleibt die Verweisung.
    @key p515/abs1/satz2 -/
def verweisAufNeue {α : Type} (ersatz : α → Option α) (alt : α) : α :=
  (ersatz alt).getD alt

/-- Beispiele (Zahlen als beliebige Bestimmungsnummern): ersetzt 1 durch 10, nicht 2. -/
theorem verweis_auf_neue_beispiele :
    verweisAufNeue (fun n => if n = 1 then some 10 else none) 1 = 10 ∧
    verweisAufNeue (fun n => if n = 1 then some 10 else none) 2 = 2 := by
  decide

/-- Wer von einer nur männlich gefassten Bezeichnung erfasst ist. -/
inductive Person where
  | frau
  | mann
  | andere
  deriving DecidableEq, Repr

/-- Die sprachliche Form, die bei der Anwendung auf eine bestimmte Person zu verwenden ist. -/
inductive Form where
  | weiblich
  | maennlich
  /-- Für die Person nennt Satz 2 keine Form. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 515 Abs 2 Satz 1: Eine nur männlich angeführte personenbezogene Bezeichnung bezieht sich auf Frauen und Männer in gleicher Weise (`besteht`); für andere Personen sagt der Text nichts (`nichtGeregelt`).
    @key p515/abs2/satz1 -/
def bezeichnungErfasst (p : Person) : Ausgang :=
  match p with
  | .frau => .besteht
  | .mann => .besteht
  | .andere => .nichtGeregelt

/-- § 515 Abs 2 Satz 2: Bei der Anwendung auf bestimmte Personen ist die jeweils geschlechtsspezifische Form zu verwenden; für andere Personen nennt der Text keine Form.
    @key p515/abs2/satz2 -/
def anwendungsform (p : Person) : Form :=
  match p with
  | .frau => .weiblich
  | .mann => .maennlich
  | .andere => .nichtGeregelt

/-- Beispiele zu beiden Sätzen von Abs 2. -/
theorem geschlechtsneutral_beispiele :
    bezeichnungErfasst .frau = .besteht ∧ bezeichnungErfasst .mann = .besteht ∧
    bezeichnungErfasst .andere = .nichtGeregelt ∧
    anwendungsform .frau = .weiblich ∧ anwendungsform .mann = .maennlich ∧
    anwendungsform .andere = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.KraftTreten
