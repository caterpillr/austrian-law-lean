import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AussStrG.Geltung

/-!
# Rechtskraft, Wirkungen und vorläufige Wirkungen (§§ 42 bis 44 AußStrG)

Rechtskraft gegenüber der Partei, Eintritt der Wirkungen (Verbindlichkeit, Rechtsgestaltung, Vollstreckbarkeit je getrennt) und die vorläufige Zuerkennung. **Ab wann:** §§ 43 und 44 nur, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt (§ 203 Abs 6, `Geltung.stand`); § 42 ab 1. Jänner 2005.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 42 (`NOR40046670`), § 43 (`NOR40046671`), § 44 (`NOR40046672`).

Zitate:
* **§ 42 AußStrG:**
  * § 42: „Soweit eine Partei einen Beschluss nicht mehr anfechten kann, erwächst er ihr gegenüber in Rechtskraft.“
* **§ 43 AußStrG:**
  * § 43 Abs 1: „Mit der Rechtskraft eines Beschlusses treten Vollstreckbarkeit, Verbindlichkeit der Feststellung oder Rechtsgestaltung ein.“
  * § 43 Abs 2: „Erstreckt sich die Wirkung eines Beschlusses kraft der Beschaffenheit des Rechtsverhältnisses oder kraft gesetzlicher Vorschriften auf alle aktenkundigen Parteien, so treten seine Wirkungen jedoch erst ein, wenn er von keiner Partei mehr angefochten werden kann.“
  * § 43 Abs 3: „Ist in einem Beschluss eine Leistungsfrist oder ein Fälligkeitszeitpunkt bestimmt, so tritt die Vollstreckbarkeit erst nach dem Ablauf der Leistungsfrist beziehungsweise dem Verstreichen des Fälligkeitszeitpunkts ein.“
  * § 43 Abs 4: „Wurde auf Rechtsmittel gegen einen mündlich verkündeten Beschluss verzichtet, ist aber die schriftliche Ausfertigung des Beschlusses zuzustellen, so treten seine Wirkungen mit der Zustellung ein.“
  * § 43 Abs 5: „Verfahrensleitende Beschlüsse werden bei mündlicher Verkündung mit dieser, sonst mit der Zustellung ihrer schriftlichen Ausfertigung für die Partei verbindlich.“
* **§ 44 AußStrG:**
  * § 44 Abs 1 Satz 1: „Sofern es sich nicht um eine Personenstandssache handelt, kann das Gericht einem Beschluss vorläufig Verbindlichkeit oder Vollstreckbarkeit zuerkennen, soweit es dies zur Vermeidung erheblicher Nachteile für eine Partei oder die Allgemeinheit für notwendig erachtet.“
  * § 44 Abs 1 Satz 2: „Die vorläufigen Beschlusswirkungen treten ein, sobald der Beschluss über ihre Zuerkennung zugestellt wurde, und wirken bis zum Eintritt der Rechtskraft der Entscheidung über die Sache, auch wenn der Beschluss inzwischen aufgehoben oder durch einen anderen Beschluss ersetzt wurde.“
  * § 44 Abs 1 Satz 3: „Die Entscheidung über die Zuerkennung kann geändert werden, insbesondere wenn einem Rekurswerber erheblichere Nachteile drohen, die bei einem Erfolg seines Rekurses nicht beseitigt werden könnten.“
  * § 44 Abs 1 Satz 4: „Für solche Entscheidungen ist nach der Vorlage des Rechtsmittels das Rechtsmittelgericht zuständig.“
  * § 44 Abs 2: „Gegen Entscheidungen über die vorläufige Verbindlichkeit oder Vollstreckbarkeit ist ein Rechtsmittel nicht zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, bis zu 50 Treffer je Paragraf (§ 42: 8, § 43: 65, davon die ersten 50, § 44: 11 Treffer). VfGH und VwGH nicht abgefragt. Die Rechtssätze sind nur im Wortlaut gelesen.
* § 42, OGH **RS0124572** (`ECLI:AT:OGH0002:2008:RS0124572`, 2Ob173/08t; 5Ob37/10t; 1Ob179/11x; 2026-04-28): »Das AußStrG geht grundsätzlich von der aufschiebenden Wirkung eines Rechtsmittels aus; der Eintritt der Wirkungen eines Beschlusses wird bis zu dessen Rechtskraft gehemmt. Als Ausnahme von dieser Grundregel sieht § 44 AußStrG - sofern es sich nicht um eine Personenstandsache handelt - die Möglichkeit vor, einem Beschluss vorläufige Wirksamkeit zu verleihen.« Einordnung: im Modell berücksichtigt: ohne § 44 treten die Wirkungen erst mit Rechtskraft ein (`AustrianLawLean.AussStrG.Rechtskraft.wirktAb`).
* § 42, OGH **RS0007477** (`ECLI:AT:OGH0002:1966:RS0007477`, 6Ob79/66; 7Ob75/67 (7Ob76/67); 8Ob263/70; 2026-04-29): »Auch im außerstreitigen Verfahren ist die materielle (Teilkraft) Rechtskraft einer Entscheidung in jeder Lage des Verfahrens von Amts wegen zu beachten.« Einordnung: nicht modelliert: Beachtung der Rechtskraft von Amts wegen.
* § 43, OGH **RS0120299** (`ECLI:AT:OGH0002:2005:RS0120299`, 4Ob181/05d; 10Ob18/08g; 6Ob244/11t; 2026-09-17): »Im Gegensatz zu § 12 AußStrG aF lässt § 43 Abs 1 AußStrG nF die Vollstreckbarkeit, Verbindlichkeit der Feststellung oder Rechtsgestaltung (erst) mit der Rechtskraft des Beschlusses eintreten. Dies gilt - mangels einer Sonderregelung - auch für Umbestellungsbeschlüsse des Sachwalterschaftsgerichts. Die Rechtsprechung zur fehlenden Rechtsmittelbefugnis des bisherigen Sachwalters gegen den Umstellungsbeschluss kann damit nicht fortgeschrieben werden.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Rechtskraft.wirktAb`.
* § 44, OGH **RS0122828** (`ECLI:AT:OGH0002:2007:RS0122828`, 1Ob190/07h; 1Ob166/08f; 1Ob157/09h; 2026-01-28): »Gemäß § 44 Abs 2 AußStrG ist gegen Entscheidungen über die vorläufige Verbindlichkeit oder Vollstreckbarkeit ein Rechtsmittel nicht zulässig. Der Rechtsmittelwerber kann in seinem Rechtsmittel gegen den vorläufig wirksamen Beschluss die Abänderung dieser vorläufigen Wirksamkeit nur anregen. Der Antrag ist daher zurückzuweisen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Rechtskraft.rechtsmittelGegenZuerkennung44`.
* § 44, OGH **RS0123257** (`ECLI:AT:OGH0002:2008:RS0123257`, 7Ob197/07g; 10Ob17/15w; 2Ob190/23i; 2025-01-21): »In Außerstreitsachen geht ein Aufschiebungsantrag ins Leere, weil Rechtsmittel die Entscheidungswirkungen schon grundsätzlich aufschieben, die Wirkungen eines Beschlusses also ohnehin erst mit dessen formeller Rechtskraft eintreten.« Einordnung: ein Aufschiebungsantrag geht ins Leere, weil das Rechtsmittel die Wirkungen ohnehin aufschiebt; im Modell in `wirktAb` (keine Wirkung vor Rechtskraft) enthalten.

Gelesen und ohne Beitrag zu den §§ 42 bis 44: materielle Rechtskraft, Bindungswirkung und res iudicata (RS0041511, RS0041483, RS0007084, RS0007469, RS0041582, RS0107666, RS0041180, RS0041321, RS0039347, RS0102102), Abhandlung, Obsorge, Grundbuch und Kuratoren (RS0115918, RS0007648, RS0006229, RS0007145, RS0007148, RS0143769, RS0135444, RS0006598, RS0126077, RS0006496, RS0007595, RS0007591).

## Spannungen

**Wortlautfrage.** § 44 Abs 1 Satz 2 lässt die vorläufigen Wirkungen „bis zum Eintritt der Rechtskraft“ wirken; am Tag der Rechtskraft selbst lösen die endgültigen Wirkungen ab. Für diesen Tag gibt das Modell ‚offen‘ aus.

## Befunde

* **Verfahrensleitende Beschlüsse haben eigene Regeln (`ausstr_verfahrensleitend_wirkung`).**
* **Die Vollstreckbarkeit kann später eintreten als die Verbindlichkeit (`ausstr_vollstreckbar_nach_leistungsfrist`).**
* **Vorläufige Wirkungen brauchen nicht die Rechtskraft, aber einen zugestellten Zuerkennungsbeschluss.**

## Annahmen

* Die Tage, an denen eine Partei das Anfechtungsrecht verliert, und der letzte Tag einer Leistungsfrist sind Eingaben (`Beschluesse.leistungsfristEnde37`).
* Eine noch mögliche Anfechtung ist durch den fehlenden Tag (‚none‘) ausgedrückt.

## Nicht modelliert

* **Materielle Rechtskraft und Bindungswirkung** (nur zitiert).
* **§ 44 Abs 1 Satz 1, „soweit“:** die Zuerkennung für Teile des Beschlusses wird nicht aufgeteilt; das Ergebnis gilt je Teil.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 44 AußStrG, OGH RS0120299, RS0122828, RS0124572 (Rechtskraft, Wirkungen, vorläufige Verbindlichkeit) | `ausstr_rechtskraft_gegenueber`, `ausstr_wirkung_erstreckt`

namespace AustrianLawLean.AussStrG.Rechtskraft

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Ob eine Partei den Beschluss (oder den Teil) noch anfechten kann. -/
inductive Anfechtungsstand where
  /-- Die Frist läuft noch. -/
  | fristLaeuft
  /-- Ein Rechtsmittel ist anhängig. -/
  | rechtsmittelAnhaengig
  /-- Die Frist ist ungenützt verstrichen. -/
  | fristVersaeumt
  /-- Verzicht auf Rechtsmittel. -/
  | verzichtet
  /-- Der Beschluss ist von vornherein nicht anfechtbar. -/
  | unanfechtbar
  deriving DecidableEq, Repr

/-- **§ 42:** Ist der Beschluss dieser Partei gegenüber (insoweit) rechtskräftig? Soweit sie ihn nicht mehr anfechten kann.
    * @key 20003047/p42/t1 -/
def rechtskraeftigGegenueber : Anfechtungsstand → Bool
  | .fristLaeuft | .rechtsmittelAnhaengig => false
  | .fristVersaeumt | .verzichtet | .unanfechtbar => true

/-- Die Wirkung, nach der gefragt wird (§ 43 Abs 1). -/
inductive Wirkung43 where
  | verbindlichkeit
  | rechtsgestaltung
  | vollstreckbarkeit
  deriving DecidableEq, Repr

/-- Ein Beschluss, soweit es auf den Eintritt der Wirkungen ankommt. -/
structure Wirkungslage where
  /-- Ab diesem Tag kann diese Partei nicht mehr anfechten (‚none‘: sie kann noch). -/
  parteiNichtMehrAnfechtbarAb : Option Tag
  /-- Ab diesem Tag kann keine Partei mehr anfechten (‚none‘: eine kann noch). -/
  allenNichtMehrAnfechtbarAb : Option Tag
  /-- Die Wirkung erstreckt sich kraft Rechtsverhältnis oder Gesetz auf alle aktenkundigen Parteien. -/
  erstrecktSichAufAlle : Bool
  /-- Letzter Tag der bestimmten Leistungsfrist oder der Fälligkeitszeitpunkt. -/
  leistungsfristEnde : Option Tag
  /-- Diese Partei hat auf Rechtsmittel gegen den mündlich verkündeten Beschluss verzichtet, die Ausfertigung ist aber zuzustellen: Tag der Zustellung (‚none‘: dieser Fall liegt nicht vor). -/
  zustellungNachVerzicht : Option Tag

/-- **§ 43 Abs 1 bis 4:** Der erste Tag der Wirkung für diese Partei (‚none‘: noch nicht eingetreten). Mit der Rechtskraft; bei Erstreckung erst, wenn keine Partei mehr anfechten kann (Abs 2); nach Verzicht bei
    mündlicher Verkündung mit Zustellung (Abs 4); die Vollstreckbarkeit erst nach Ablauf der Leistungsfrist (Abs 3). Abs 2 gilt neben Abs 4: Bei Erstreckung entscheidet der spätere der beiden Tage, und der
    Verzicht einer Partei ersetzt nicht den der anderen (Lesart: Abs 4 knüpft an den Verzicht der Partei an, Abs 2 an alle).
    * @key 20003047/p43/abs1
    * @key 20003047/p43/abs2
    * @key 20003047/p43/abs3
    * @key 20003047/p43/abs4 -/
def wirktAb (w : Wirkung43) (l : Wirkungslage) : Option Tag :=
  let basis : Option Tag :=
    match l.zustellungNachVerzicht with
    | some z => if l.erstrecktSichAufAlle then l.allenNichtMehrAnfechtbarAb.map (max z) else some z
    | none => if l.erstrecktSichAufAlle then l.allenNichtMehrAnfechtbarAb else l.parteiNichtMehrAnfechtbarAb
  match w, l.leistungsfristEnde with
  | .vollstreckbarkeit, some ende => basis.map (fun b => max b (ende + 1))
  | _, _ => basis

/-- **§ 43 Abs 5:** Ab wann ist ein verfahrensleitender Beschluss für die Partei verbindlich? Bei mündlicher Verkündung mit dieser, sonst mit der Zustellung der schriftlichen Ausfertigung.
    * @key 20003047/p43/abs5 -/
def verfahrensleitendVerbindlichAb (verkuendetAm zugestelltAm : Option Tag) : Option Tag :=
  match verkuendetAm with
  | some v => some v
  | none => zugestelltAm

/-- **§ 44 Abs 1 Satz 1:** Darf das Gericht vorläufige Verbindlichkeit oder Vollstreckbarkeit zuerkennen? Nicht in Personenstandssachen; sonst soweit zur Vermeidung erheblicher Nachteile notwendig (Wertung).
    * @key 20003047/p44/abs1/satz1 -/
def vorlaeufigZuerkennbar (personenstandssache : Bool) (notwendig : Wertung) : Ausgang :=
  if personenstandssache then .ausgeschlossen else Ausgang.ausWertung notwendig

/-- **§ 44 Abs 1 Satz 2:** Wirken die vorläufigen Wirkungen am Tag ‚tag‘? Ab Zustellung des Zuerkennungsbeschlusses bis zum Eintritt der Rechtskraft der Sachentscheidung, auch wenn diese inzwischen aufgehoben oder
    ersetzt wurde. Am Tag der Rechtskraft: offen.
    * @key 20003047/p44/abs1/satz2 -/
def vorlaeufigWirksam (zugestelltAm : Option Tag) (rechtskraftSacheAm : Option Tag) (tag : Tag) : Wertung :=
  match zugestelltAm with
  | none => .nein
  | some z =>
    if tag < z then .nein
    else
      match rechtskraftSacheAm with
      | none => .ja
      | some r => if tag < r then .ja else if tag = r then .offen else .nein

/-- **§ 44 Abs 1 Satz 3:** Darf die Entscheidung über die Zuerkennung geändert werden? „kann … geändert werden, insbesondere wenn …“: Drohen dem Rekurswerber die erheblicheren Nachteile, ja. Sonst offen:
    „insbesondere“ nennt nur ein Beispiel, die anderen Gründe und ihre Maßstäbe nennt der Satz nicht.
    * @key 20003047/p44/abs1/satz3 -/
def zuerkennungAenderbar (erheblichereNachteileDesRekurswerbers : Wertung) : Ausgang :=
  if erheblichereNachteileDesRekurswerbers = .ja then .besteht else .offen

/-- Wer über die Änderung entscheidet. -/
inductive Zustaendig44 where
  | rechtsmittelgericht
  deriving DecidableEq, Repr

/-- **§ 44 Abs 1 Satz 4:** Nach der Vorlage des Rechtsmittels das Rechtsmittelgericht; davor sagt der Satz nichts.
    * @key 20003047/p44/abs1/satz4 -/
def zustaendigFuerZuerkennung (rechtsmittelVorgelegt : Bool) : Option Zustaendig44 :=
  if rechtsmittelVorgelegt then some .rechtsmittelgericht else none

/-- **§ 44 Abs 2:** Ist ein Rechtsmittel gegen eine Entscheidung über die vorläufige Verbindlichkeit oder Vollstreckbarkeit zulässig?
    * @key 20003047/p44/abs2 -/
def rechtsmittelGegenZuerkennung44 (betrifftVorlaeufigkeit : Bool) : Ausgang :=
  if betrifftVorlaeufigkeit then .ausgeschlossen else .nichtGeregelt

theorem ausstr_rechtskraft_gegenueber :
    rechtskraeftigGegenueber .fristLaeuft = false ∧ rechtskraeftigGegenueber .rechtsmittelAnhaengig = false ∧ rechtskraeftigGegenueber .fristVersaeumt = true ∧
    rechtskraeftigGegenueber .verzichtet = true ∧ rechtskraeftigGegenueber .unanfechtbar = true := by decide

theorem ausstr_wirkung_einzeln :
    wirktAb .verbindlichkeit ⟨some 10, some 20, false, none, none⟩ = some 10 ∧ wirktAb .rechtsgestaltung ⟨some 10, some 20, false, none, none⟩ = some 10 ∧
    wirktAb .verbindlichkeit ⟨none, none, false, none, none⟩ = none := by decide

theorem ausstr_wirkung_erstreckt :
    wirktAb .verbindlichkeit ⟨some 10, some 20, true, none, none⟩ = some 20 ∧ wirktAb .verbindlichkeit ⟨some 10, none, true, none, none⟩ = none := by decide

theorem ausstr_vollstreckbar_nach_leistungsfrist :
    wirktAb .vollstreckbarkeit ⟨some 10, some 10, false, some 24, none⟩ = some 25 ∧ wirktAb .verbindlichkeit ⟨some 10, some 10, false, some 24, none⟩ = some 10 ∧
    wirktAb .vollstreckbarkeit ⟨some 30, some 30, false, some 24, none⟩ = some 30 ∧ wirktAb .vollstreckbarkeit ⟨none, none, false, some 24, none⟩ = none ∧
    wirktAb .vollstreckbarkeit ⟨some 10, some 10, false, none, none⟩ = some 10 := by decide

theorem ausstr_wirkung_mit_zustellung :
    wirktAb .verbindlichkeit ⟨none, none, false, none, some 7⟩ = some 7 ∧ wirktAb .vollstreckbarkeit ⟨none, none, false, some 14, some 7⟩ = some 15 ∧
    wirktAb .verbindlichkeit ⟨some 7, none, true, none, some 7⟩ = none ∧ wirktAb .verbindlichkeit ⟨some 7, some 20, true, none, some 9⟩ = some 20 ∧
    wirktAb .verbindlichkeit ⟨some 7, some 5, true, none, some 9⟩ = some 9 := by decide

theorem ausstr_verfahrensleitend_wirkung :
    verfahrensleitendVerbindlichAb (some 5) (some 9) = some 5 ∧ verfahrensleitendVerbindlichAb none (some 9) = some 9 ∧ verfahrensleitendVerbindlichAb none none = none := by decide

theorem ausstr_vorlaeufig_zuerkennbar :
    vorlaeufigZuerkennbar true .ja = .ausgeschlossen ∧ vorlaeufigZuerkennbar false .ja = .besteht ∧ vorlaeufigZuerkennbar false .nein = .nichtGeregelt ∧
    vorlaeufigZuerkennbar false .offen = .offen := by decide

theorem ausstr_vorlaeufig_wirksam :
    vorlaeufigWirksam (some 10) (some 30) 9 = .nein ∧ vorlaeufigWirksam (some 10) (some 30) 10 = .ja ∧ vorlaeufigWirksam (some 10) (some 30) 29 = .ja ∧
    vorlaeufigWirksam (some 10) (some 30) 30 = .offen ∧ vorlaeufigWirksam (some 10) (some 30) 31 = .nein ∧ vorlaeufigWirksam (some 10) none 1000 = .ja ∧
    vorlaeufigWirksam none none 10 = .nein := by decide

theorem ausstr_zuerkennung_aendern :
    zuerkennungAenderbar .ja = .besteht ∧ zuerkennungAenderbar .nein = .offen ∧ zustaendigFuerZuerkennung true = some .rechtsmittelgericht ∧
    zustaendigFuerZuerkennung false = none ∧ rechtsmittelGegenZuerkennung44 true = .ausgeschlossen ∧ rechtsmittelGegenZuerkennung44 false = .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.Rechtskraft
