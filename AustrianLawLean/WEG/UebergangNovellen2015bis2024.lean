import AustrianLawLean.WEG.UebergangNovellen2006bis2012
import AustrianLawLean.WEG.MindestanteilBindung

/-!
# Übergang zu den Novellen 2015 bis 2024 (§§ 58c, 58d, 58e, 58f, 58h, 59 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 58c (`NOR40167132`), § 58d (`NOR40173261`), § 58e (`NOR40205008`), § 58f (`NOR40225244`), § 58h (`NOR40263404`), § 59 (`NOR40080408`).

Zitate:
* **§ 58c WEG 2002:**
  * § 58c Abs 1 Satz 1: „§ 5 Abs. 3 in der Fassung der Wohnrechtsnovelle 2015, BGBl. I Nr. 100/2014, tritt mit 1. Jänner 2015 in Kraft.“
  * § 58c Abs 1 Satz 2: „Die Bestimmung gilt in dieser Fassung auch für Eintragungen, die vor ihrem Inkrafttreten vorgenommen wurden.“
  * § 58c Abs 1 Satz 3: „Sie ist auch in gerichtlichen Verfahren anzuwenden, die zum Zeitpunkt ihres Inkrafttretens bereits anhängig geworden, aber noch nicht rechtskräftig entschieden worden sind.“
  * § 58c Abs 2 Satz 1: „§ 5 Abs. 4 in der Fassung der Wohnrechtsnovelle 2015, BGBl. I Nr. 100/2014, tritt mit 1. Jänner 2015 in Kraft.“
  * § 58c Abs 2 Satz 2: „Die Bestimmung gilt in dieser Fassung auch für Übertragungen, die vor ihrem Inkrafttreten vorgenommen wurden.“
  * § 58c Abs 2 Satz 3: „Sie ist auch in gerichtlichen Verfahren anzuwenden, die zum Zeitpunkt ihres Inkrafttretens bereits anhängig geworden, aber noch nicht rechtskräftig entschieden worden sind.“
* **§ 58d WEG 2002:**
  * § 58d Satz 1: „Die §§ 12 Abs. 3 und 14 Abs. 3, 5 und 7 in der Fassung des Erbrechts-Änderungsgesetzes 2015 (ErbRÄG 2015), BGBl. I Nr. 87/2015, treten mit 17. August 2015 in Kraft.“
  * § 58d Satz 2: „Die §§ 12 Abs. 3 und 14 Abs. 7 sind anzuwenden, wenn der Wohnungseigentümer bzw. der Partner an oder nach diesem Tag gestorben ist.“
* **§ 58e WEG 2002:**
  * § 58e: „Die §§ 24 und 52 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, treten mit 1. August 2018 in Kraft; § 52 ist auf Verfahren anzuwenden, die nach dem 31. Juli 2018 anhängig sind oder anhängig werden.“
* **§ 58f WEG 2002:**
  * § 58f: „§ 12 in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2020 tritt mit 1. Oktober 2020 in Kraft und ist anzuwenden, wenn der Antrag auf Einverleibung nach dem 30. September 2020 gestellt wird.“
* **§ 58h WEG 2002:**
  * § 58h: „§ 16 Abs. 2 und 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2024 tritt mit 1. September 2024 in Kraft.“
* **§ 59 WEG 2002:**
  * § 59: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), erste 10 Treffer: §§ 58c, 58d, 58e, 58f, 58h und 59 je 0 Treffer. Das heißt nur, dass unter diesen Normen
nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 58c Abs 1 Satz 3: ‚bereits anhängig geworden‘ liest das Modell als vor dem 1. Jänner 2015 eingebracht, ‚noch nicht rechtskräftig entschieden‘ als
  Rechtskraft nicht vor diesem Tag.
* § 58d Satz 2 nennt nur § 12 Abs 3 und § 14 Abs 7; für § 14 Abs 3 und 5 gibt es nur das Inkrafttreten.
* § 58e: Ein Verfahren, das nach dem 31. Juli 2018 anhängig ist oder wird, endet danach; es kommt deshalb nur auf den Tag der Beendigung an.

## Befunde

* **Rückwirkung nur passend (`erfasst58c_beispiele`):** § 58c Abs 1 Satz 2 erfasst frühere Eintragungen (§ 5 Abs 3), Abs 2 Satz 2 frühere
  Übertragungen (§ 5 Abs 4).
* **Sterbetag (`tod58d_grenzen`):** ‚An oder nach diesem Tag‘: ein Tod am 17. August 2015 fällt darunter.
* **Anhängigkeit (`verfahren58e_grenzen`):** Ein am 31. Juli 2018 beendetes Verfahren fällt nicht unter § 58e.

**Annahmen:** ‚Nach dem X‘ heißt ab dem Folgetag. ‚Beendet‘ ist der letzte Tag, an dem das Verfahren anhängig ist. `grundbuch58d` rechnet mit dem
geltenden Wortlaut von § 12 Abs 3. § 58f knüpft die Fassung des § 12 nach BGBl. I Nr. 81/2020 an einen Einverleibungsantrag nach dem
30. September 2020; ob dieses Gesetz Abs 3 geändert hat (dann gälte für frühere Anträge eine andere Fassung), ist nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p59/t1: Vollziehungsklausel ohne Voraussetzung, Zahl, Frist oder Ausnahme.
* Der Inhalt der geänderten Bestimmungen (etwa § 16 Abs 2 und 5 nach § 58h) steht in den Modulen zu diesen Paragraphen, nicht hier.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 51 Mutanten, 46 gültig, 46 getötet, 0 überlebt, 5 ungültig; kein Satz ohne brechenden Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58c–58f, 58h, 59 WEG 2002 | `erfasst58c_beispiele`, `verfahren58c_grenzen`, `tod58d_grenzen`, `verfahren58e_grenzen`, `antrag58f_grenzen`, `inkraft58h_grenzen`

namespace AustrianLawLean.WEG.UebergangNovellen2015bis2024

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.WEG.UebergangNovellen2006bis2012 (Stichtag Anwendung anwendung inKraft Erfassung)
open AustrianLawLean.WEG.MindestanteilBindung (Grundbuchsfrist Grundbuch12 grundbuchAntrag)

/-! ## § 58c: Wohnrechtsnovelle 2015 -/

/-- Welche der beiden Bestimmungen. -/
inductive Bestimmung58c where
  /-- § 5 Abs 3. -/
  | paragraph5Abs3
  /-- § 5 Abs 4. -/
  | paragraph5Abs4
  deriving DecidableEq, Repr

/-- Was stattgefunden hat. -/
inductive Vorgang58c where
  | eintragung
  | uebertragung
  deriving DecidableEq, Repr

/-- § 58c Abs 1 Satz 1 und 2, Abs 2 Satz 1 und 2: Beide Bestimmungen stehen seit 1. Jänner 2015 in Kraft; § 5 Abs 3 gilt auch für frühere
    Eintragungen, § 5 Abs 4 auch für frühere Übertragungen.

    @key p58c/abs1/satz1
    @key p58c/abs1/satz2
    @key p58c/abs2/satz1
    @key p58c/abs2/satz2 -/
def erfasst58c (b : Bestimmung58c) (v : Vorgang58c) (tag : Datum) : Erfassung :=
  if inKraft ⟨2015, 1, 1⟩ tag then .abInkrafttreten
  else match b, v with
    | .paragraph5Abs3, .eintragung => .rueckwirkend
    | .paragraph5Abs4, .uebertragung => .rueckwirkend
    | _, _ => .nichtGeregelt

/-- Frühere Eintragung nur nach § 5 Abs 3, frühere Übertragung nur nach § 5 Abs 4; ab 1. Jänner 2015 jeder Vorgang. -/
theorem erfasst58c_beispiele :
    erfasst58c .paragraph5Abs3 .eintragung ⟨2014, 12, 31⟩ = .rueckwirkend ∧ erfasst58c .paragraph5Abs3 .uebertragung ⟨2014, 12, 31⟩ = .nichtGeregelt ∧
    erfasst58c .paragraph5Abs4 .uebertragung ⟨2014, 12, 31⟩ = .rueckwirkend ∧ erfasst58c .paragraph5Abs4 .eintragung ⟨2014, 12, 31⟩ = .nichtGeregelt ∧
    erfasst58c .paragraph5Abs3 .uebertragung ⟨2015, 1, 1⟩ = .abInkrafttreten := by decide

/-- § 58c Abs 1 Satz 3 und Abs 2 Satz 3: Ist die neue Fassung in einem gerichtlichen Verfahren anzuwenden? Verfahren ab dem 1. Jänner 2015: ohnehin;
    früher anhängige, wenn bei Inkrafttreten noch nicht rechtskräftig entschieden (`rechtskraft` `none`: noch nicht entschieden).

    @key p58c/abs1/satz3
    @key p58c/abs2/satz3 -/
def verfahren58c (anhaengig : Datum) (rechtskraft : Option Datum) : Erfassung :=
  if !(Stichtag.mk .vor ⟨2015, 1, 1⟩).trifft anhaengig then .abInkrafttreten
  else match rechtskraft with
    | some r => if (Stichtag.mk .vor ⟨2015, 1, 1⟩).trifft r then .nichtGeregelt else .rueckwirkend
    | none => .rueckwirkend

/-- Beide Grenztage. -/
theorem verfahren58c_grenzen :
    verfahren58c ⟨2014, 12, 31⟩ none = .rueckwirkend ∧ verfahren58c ⟨2015, 1, 1⟩ none = .abInkrafttreten ∧
    verfahren58c ⟨2013, 1, 1⟩ (some ⟨2014, 12, 31⟩) = .nichtGeregelt ∧ verfahren58c ⟨2013, 1, 1⟩ (some ⟨2015, 1, 1⟩) = .rueckwirkend := by decide

/-! ## § 58d: ErbRÄG 2015 -/

/-- § 58d Satz 1: §§ 12 Abs 3 und 14 Abs 3, 5 und 7 (BGBl. I Nr. 87/2015) treten mit 17. August 2015 in Kraft.

    @key p58d/t1/satz1 -/
def inkraft58d : Datum := ⟨2015, 8, 17⟩

/-- § 58d Satz 2: §§ 12 Abs 3 und 14 Abs 7 sind anzuwenden, wenn der Wohnungseigentümer bzw. der Partner an oder nach dem 17. August 2015 gestorben
    ist.

    @key p58d/t1/satz2 -/
def tod58d (tod : Datum) : Anwendung := anwendung ⟨.abDem, inkraft58d⟩ (some tod)

/-- Vor, am und nach dem Tag; das Inkrafttreten trennt am selben Tag. -/
theorem tod58d_grenzen :
    tod58d ⟨2015, 8, 16⟩ = .nichtGeregelt ∧ tod58d ⟨2015, 8, 17⟩ = .neueFassung ∧ tod58d ⟨2015, 8, 18⟩ = .neueFassung ∧
    inKraft inkraft58d ⟨2015, 8, 16⟩ = false ∧ inKraft inkraft58d ⟨2015, 8, 17⟩ = true := by decide

/-- § 58d Satz 2 mit § 12 Abs 3: Was tut das Grundbuchsgericht nach der neuen Fassung (`MindestanteilBindung.grundbuchAntrag`)? `none`, wenn der
    Todesfall davor liegt. -/
def grundbuch58d (tod : Datum) (mehrheitVonTodesWegen partnerschaft : Bool) (frist : Grundbuchsfrist) : Option Grundbuch12 :=
  if tod58d tod = .neueFassung then some (grundbuchAntrag mehrheitVonTodesWegen partnerschaft frist) else none

/-- Ab dem Stichtag die neue Regel. -/
theorem grundbuch58d_beispiele :
    grundbuch58d ⟨2015, 8, 17⟩ true false .nochNichtGesetzt = some .abweisenHinweisFrist ∧
    grundbuch58d ⟨2015, 8, 16⟩ true false .nochNichtGesetzt = none := by decide

/-! ## § 58e: BGBl. I Nr. 58/2018 -/

/-- § 58e erster Halbsatz: §§ 24 und 52 treten mit 1. August 2018 in Kraft.

    @key p58e/t1 -/
def inkraft58e : Datum := ⟨2018, 8, 1⟩

/-- § 58e zweiter Halbsatz: § 52 ist auf Verfahren anzuwenden, die nach dem 31. Juli 2018 anhängig sind oder werden; `beendet` ist `none`, solange
    das Verfahren läuft.

    @key p58e/t1 -/
def verfahren58e (beendet : Option Datum) : Anwendung :=
  match beendet with
  | none => .neueFassung
  | some d => anwendung ⟨.nach, ⟨2018, 7, 31⟩⟩ (some d)

/-- Laufend oder nach dem 31. Juli beendet. -/
theorem verfahren58e_grenzen :
    verfahren58e none = .neueFassung ∧ verfahren58e (some ⟨2018, 7, 31⟩) = .nichtGeregelt ∧ verfahren58e (some ⟨2018, 8, 1⟩) = .neueFassung ∧
    inKraft inkraft58e ⟨2018, 7, 31⟩ = false ∧ inKraft inkraft58e ⟨2018, 8, 1⟩ = true := by decide

/-! ## §§ 58f und 58h -/

/-- § 58f: § 12 (BGBl. I Nr. 81/2020) tritt mit 1. Oktober 2020 in Kraft.

    @key p58f/t1 -/
def inkraft58f : Datum := ⟨2020, 10, 1⟩

/-- § 58f: § 12 ist anzuwenden, wenn der Antrag auf Einverleibung nach dem 30. September 2020 gestellt wird.

    @key p58f/t1 -/
def antragFassung58f (antrag : Datum) : Anwendung := anwendung ⟨.nach, ⟨2020, 9, 30⟩⟩ (some antrag)

/-- Grenztage. -/
theorem antrag58f_grenzen :
    antragFassung58f ⟨2020, 9, 30⟩ = .nichtGeregelt ∧ antragFassung58f ⟨2020, 10, 1⟩ = .neueFassung ∧
    inKraft inkraft58f ⟨2020, 9, 30⟩ = false ∧ inKraft inkraft58f ⟨2020, 10, 1⟩ = true := by decide

/-- § 58h: § 16 Abs 2 und 5 (BGBl. I Nr. 92/2024) tritt mit 1. September 2024 in Kraft; einen eigenen Anwendungsbereich nennt § 58h nicht.

    @key p58h/t1 -/
def inkraft58h : Datum := ⟨2024, 9, 1⟩

/-- Grenztage. -/
theorem inkraft58h_grenzen : inKraft inkraft58h ⟨2024, 8, 31⟩ = false ∧ inKraft inkraft58h ⟨2024, 9, 1⟩ = true := by decide

end AustrianLawLean.WEG.UebergangNovellen2015bis2024
