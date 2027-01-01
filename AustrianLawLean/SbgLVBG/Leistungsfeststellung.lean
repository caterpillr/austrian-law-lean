import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Leistungsfeststellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 21b (`LSB40020219`, ab
1. 11. 2017), § 21d (`LSB40017243`, ab 1. 6. 2015) und § 21e (`LSB40020221`, ab 1. 11. 2017), Abruf vom 31. Dezember 2026.
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 21b Abs 1**: „bis spätestens 31. Oktober eines Kalenderjahres“; „erheblich überschritten hat (Übernorm)“. **Abs 2**:
  „mindestens während 13 Wochen oder an 65 Arbeitstagen Dienst versehen hat.“
* **§ 21d Abs 1**: „bis spätestens 31. Oktober eines Kalenderjahres eine Leistungsfeststellung über das vorangegangene Kalenderjahr
  beantragen.“ Das gilt nicht für Bedienstete, die „nicht mehr befördert werden können“.
* **§ 21e Abs 1**: „binnen drei Monaten zu treffen.“ **Abs 2**: „Die Wirkung der Leistungsfeststellung endet drei Jahre ab Abgabe
  der Dienstgebererklärung“; „Innerhalb der Frist kann ein Bericht nach § 21b Abs 1 nicht erstattet und ein Antrag nach § 21d nicht
  gestellt werden.“ **Abs 3**: „binnen vier Wochen an das Landesverwaltungsgericht wenden.“

@nicht-modelliert 20000034/p21d/abs2: Stellungnahme des Vorgesetzten (vier Wochen) und Äußerung (zwei Wochen): Fristen ohne Säumnisfolge im Gesetz; wer sie versäumt, verliert nichts nach dieser Vorschrift.
@nicht-modelliert 20000034/p21e/abs2/satz1: Bezugsjahr der Feststellung; ihr Gegenstand, nicht Teil der Rechnung.
@nicht-modelliert 20000034/p21e/abs2/satz3: Berücksichtigung zum folgenden Vorrückungstermin (Kann-Vorschrift).
@nicht-modelliert 20000034/p21e/abs4: Einstellung des Verfahrens mit Anhörung und Beirat; keine Zahl, die Überprüfung läuft wie Abs 3.

## Geltungsbeginn

Die §§ 21b, 21d und 21e gelten in den gelesenen Fassungen seit den genannten Tagen. Nach § 87 Abs 34 L-VBG (LGBl. Nr. 68/2026)
treten die §§ 21a bis 27 mit 1. 7. 2027 in einer neuen Fassung in Kraft; sie entfallen nicht. Im RIS (Abruf zum 1. Juli 2027):
§ 21a beschränkt die §§ 21a bis 21e auf Bedienstete im alten Gehaltssystem; der Antrag bis 31. Oktober steht dann in
§ 21c, die Entscheidungsfrist, die Wirkung und die vier Wochen beim Landesverwaltungsgericht in § 21d. Die neue Fassung ist nicht modelliert. Funktionen mit `stichtag` geben außerhalb der genannten Zeiträume `none`. Fristen, die in die Unterbrechung durch das COVID-19-VwBG (22. 3. bis 30. 4. 2020) reichen,
sind nicht gerechnet: `fristLvwg` gibt für Zustellungen vom 22. 2. bis 30. 4. 2020 `none`.

## Lesarten

* **31. Oktober am freien Tag.** Ob sich das Ende auf den nächsten Werktag verschiebt, sagt der Text nicht: bis zum 31. Oktober
  ist die Antwort im Fristpunkt `ja`, nach dem verschobenen Tag `nein`, dazwischen `offen`.
* **Vier Wochen beim Landesverwaltungsgericht** laufen ab Zustellung der Dienstgebererklärung, gerechnet nach § 33 Abs 2 AVG
  (Abs 3 Satz 2 verweist für das Verfahren auf die Beschwerden gegen Bescheide).
* **‚Endet drei Jahre ab Abgabe‘:** Die Wirkung besteht bis zum Tag vor dem dritten Jahrestag; am Jahrestag selbst ist offen.
* **Karenz nach MSchG oder VKG hemmt** den Ablauf: Ihre Tage werden dem Ende zugerechnet (`karenzTage`). Für Erklärungen vor dem
  1. 11. 2017 ist die Wirkung `offen` (frühere Fassung).
* **Frühjahr 2020.** Die Entscheidungsfrist des § 21e Abs 1 ist eine Frist des Dienstgebers im privatrechtlichen Dienstverhältnis
  und wird nicht um die COVID-19-Zeit verlängert gerechnet.

## Rechtsprechung

Gesucht am 31. Dezember 2026 im RIS (Norm ‚Slbg LVBG 2000‘ bei VwGH und OGH): keine Entscheidung zu den §§ 21b, 21d oder 21e.

## Befunde

* **Wer nicht mehr befördert werden kann, stellt keinen Antrag** (`sbgLf_ohne_befoerderung`); der Vorgesetzte darf berichten, wenn
  die Feststellung sonst von Bedeutung ist.
* **Während der dreijährigen Wirkung gibt es weder Bericht noch Antrag** (`sbgLf_sperre`).

## Nicht modelliert

* Die Feststellung selbst, also ob der Arbeitserfolg tatsächlich Übernorm ist (Ansicht bzw. Meinung genügt für Antrag und Bericht), § 21d Abs 2 (Stellungnahme: vier und zwei Wochen; der Verweis auf § 21a Abs 2 letzter Satz:
  das RIS führt § 21a seit 1. 7. 2026 nicht als geltend, ob das dem Gesetz entspricht, ist nicht geprüft), § 21e Abs 4 (Einstellung
  des Verfahrens), § 21e Abs 2 Satz 3 (Berücksichtigung zum folgenden Vorrückungstermin), eine abweichende Bestimmung der Wirkung, § 21f (Senat).
-/

-- Modultabelle: §§ 21b, 21d, 21e L-VBG 2000 (Leistungsfeststellung: Bericht, Antrag, Wirkung, Frist) | `sbgLf_ohne_befoerderung`, `sbgLf_sperre`, `sbgLf_bericht_grenze`

namespace AustrianLawLean.SbgLVBG.Leistungsfeststellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Kuendigungstermin (monatsfrist)

/-- Gilt am `stichtag` die gelesene Fassung? `ab` ist ihr Inkrafttreten; das Ende ist der 30. 6. 2027 (§ 87 Abs 34). -/
def inFassung (ab stichtag : Datum) : Bool := Datum.le ab stichtag && Datum.le stichtag ⟨2027, 6, 30⟩

/-- Ist der Tag bis spätestens 31. Oktober seines Jahres? Am freien Tag mit und ohne Verschiebung gerechnet. -/
def bisOktober (tag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨tag.jahr, 10, 31⟩ tag

/-- § 21b Abs 2: genügend Dienst für einen Bericht.
@key 20000034/p21b/abs2 -/
def genugDienst (wochen arbeitstage : Nat) : Bool := decide (13 ≤ wochen) || decide (65 ≤ arbeitstage)

/-- Bericht oder Antrag. -/
structure Anstoss where
  /-- Der Vorgesetzte berichtet (§ 21b) oder der Bedienstete beantragt (§ 21d). -/
  bericht : Bool
  /-- § 21d Abs 1 letzter Satz: nur noch Vorrückung, keine Beförderung mehr. -/
  nurVorrueckung : Bool
  /-- § 21b Abs 3: Die Feststellung ist sonst von Bedeutung. -/
  sonstBedeutsam : Wertung
  wochenDienst : Nat
  arbeitstageDienst : Nat
  /-- Liegt der Tag noch in der Wirkungszeit einer früheren Feststellung? -/
  innerhalbWirkung : Wertung

/-- §§ 21b, 21d, 21e Abs 2: Ist am `tag` ein Bericht oder Antrag über das Vorjahr zulässig und rechtzeitig? `ja` heißt: keine der
genannten Bestimmungen steht entgegen.
@key 20000034/p21b/abs1
@key 20000034/p21b/abs3
@key 20000034/p21d/abs1/satz1
@key 20000034/p21d/abs1/satz2
@key 20000034/p21e/abs2/satz5 -/
def anstossZulaessig (tag : Datum) (a : Anstoss) : Option Wertung :=
  if !inFassung ⟨2017, 11, 1⟩ tag then none
  else
    let rechtzeitig := bisOktober tag
    some <|
      if a.innerhalbWirkung = .ja ∨ rechtzeitig = .nein then .nein
      else if !a.bericht ∧ a.nurVorrueckung then .nein
      else if a.bericht ∧ !genugDienst a.wochenDienst a.arbeitstageDienst then .nein
      else
        let befoerderung : Wertung := if a.bericht ∧ a.nurVorrueckung then a.sonstBedeutsam else .ja
        if befoerderung = .nein then .nein
        else if a.innerhalbWirkung = .offen ∨ rechtzeitig = .offen ∨ befoerderung = .offen then .offen
        else .ja

/-- § 21e Abs 1: Ende der Entscheidungsfrist von drei Monaten ab Einlangen des Berichts oder Antrags.
@key 20000034/p21e/abs1/satz1
@key 20000034/p21e/abs1/satz2 -/
def entscheidungsEnde (einlangen : Datum) : Option Ende :=
  if inFassung ⟨2017, 11, 1⟩ einlangen then some (monatsfrist einlangen 3) else none

/-- § 21e Abs 2: Wirkt die Feststellung am `tag` noch? `abgabe`: Abgabe der Dienstgebererklärung; `karenzTage`: die Hemmung.
@key 20000034/p21e/abs2/satz2
@key 20000034/p21e/abs2/satz4 -/
def wirkung (abgabe : Datum) (karenzTage : Nat) (tag : Datum) : Option Wertung :=
  let ende := Datum.toTag (Datum.plusJahre abgabe 3) + karenzTage
  if !inFassung ⟨2017, 11, 1⟩ tag then none
  else some <|
  if Datum.lt abgabe ⟨2017, 11, 1⟩ then .offen
  else if Datum.toTag tag < Datum.toTag abgabe then .nein
  else if Datum.toTag tag < ende then .ja
  else if Datum.toTag tag = ende then .offen
  else .nein

/-- § 21e Abs 3: Ende der vierwöchigen Frist zum Landesverwaltungsgericht ab Zustellung; `none` in der COVID-Zeit.
@key 20000034/p21e/abs3/satz1
@key 20000034/p21e/abs3/satz2 -/
def fristLvwg (zustellung : Datum) : Option Ende :=
  if !inFassung ⟨2017, 11, 1⟩ zustellung then none
  else if Datum.le ⟨2020, 2, 22⟩ zustellung && Datum.le zustellung ⟨2020, 4, 30⟩ then none
  else some (Regel.avg33.ende argKalender (Datum.toTag zustellung + 28))

/-! ## Sätze -/

/-- Wer nur noch vorrückt, kann selbst keinen Antrag stellen. -/
theorem sbgLf_ohne_befoerderung (tag : Datum) (a : Anstoss) (h : inFassung ⟨2017, 11, 1⟩ tag = true)
    (hb : a.bericht = false) (hn : a.nurVorrueckung = true) : anstossZulaessig tag a = some .nein := by
  unfold anstossZulaessig
  simp [h, hb, hn]

/-- In der Wirkungszeit einer früheren Feststellung gibt es weder Bericht noch Antrag. -/
theorem sbgLf_sperre (tag : Datum) (a : Anstoss) (h : inFassung ⟨2017, 11, 1⟩ tag = true) (hw : a.innerhalbWirkung = .ja) :
    anstossZulaessig tag a = some .nein := by
  unfold anstossZulaessig
  simp [h, hw]

/-- § 21b Abs 2: 13 Wochen oder 65 Arbeitstage, eines genügt. -/
theorem sbgLf_bericht_grenze :
    genugDienst 13 0 = true ∧ genugDienst 0 65 = true ∧ genugDienst 12 64 = false := by decide

def muster : Anstoss :=
  { bericht := false, nurVorrueckung := false, sonstBedeutsam := .ja, wochenDienst := 30, arbeitstageDienst := 100,
    innerhalbWirkung := .nein }

/-- Der 31. Oktober 2026 ist ein Samstag: Der 2. November ist noch offen. -/
theorem sbgLf_frist_beispiele :
    anstossZulaessig ⟨2026, 10, 31⟩ muster = some .ja ∧ anstossZulaessig ⟨2026, 11, 2⟩ muster = some .offen ∧
    anstossZulaessig ⟨2026, 11, 3⟩ muster = some .nein ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with sonstBedeutsam := .offen, bericht := true, nurVorrueckung := true } = some .offen ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with sonstBedeutsam := .nein, bericht := true, nurVorrueckung := true } = some .nein ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with innerhalbWirkung := .offen } = some .offen ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with bericht := true, wochenDienst := 12, arbeitstageDienst := 64 } = some .nein ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with bericht := true, nurVorrueckung := true } = some .ja ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with bericht := true, nurVorrueckung := true, sonstBedeutsam := .nein } = some .nein ∧
    anstossZulaessig ⟨2026, 9, 1⟩ { muster with bericht := true, nurVorrueckung := true, sonstBedeutsam := .offen } =
      some .offen ∧
    anstossZulaessig ⟨2027, 7, 1⟩ muster = none ∧ anstossZulaessig ⟨2017, 10, 31⟩ muster = none := by decide +kernel

theorem sbgLf_wirkung_beispiele :
    wirkung ⟨2024, 3, 1⟩ 0 ⟨2027, 2, 28⟩ = some .ja ∧ wirkung ⟨2024, 3, 1⟩ 0 ⟨2027, 3, 1⟩ = some .offen ∧
    wirkung ⟨2024, 3, 1⟩ 0 ⟨2027, 3, 2⟩ = some .nein ∧ wirkung ⟨2024, 3, 1⟩ 30 ⟨2027, 3, 30⟩ = some .ja ∧
    wirkung ⟨2024, 3, 1⟩ 30 ⟨2027, 3, 31⟩ = some .offen ∧ wirkung ⟨2024, 3, 1⟩ 30 ⟨2027, 4, 1⟩ = some .nein ∧ wirkung ⟨2024, 3, 1⟩ 0 ⟨2027, 7, 1⟩ = none ∧
    wirkung ⟨2024, 3, 1⟩ 0 ⟨2024, 2, 29⟩ = some .nein ∧ wirkung ⟨2024, 3, 1⟩ 0 ⟨2024, 3, 1⟩ = some .ja := by decide +kernel

theorem sbgLf_fristen_beispiele :
    entscheidungsEnde ⟨2027, 1, 4⟩ = some (.am (Datum.toTag ⟨2027, 4, 5⟩)) ∧ entscheidungsEnde ⟨2027, 7, 1⟩ = none ∧
    fristLvwg ⟨2027, 1, 4⟩ = some (.am (Datum.toTag ⟨2027, 2, 1⟩)) ∧
    fristLvwg ⟨2027, 2, 26⟩ = some (.am (Datum.toTag ⟨2027, 3, 30⟩)) := by decide +kernel

theorem sbgLf_covid :
    fristLvwg ⟨2020, 2, 21⟩ = some (.am (Datum.toTag ⟨2020, 3, 20⟩)) ∧ fristLvwg ⟨2020, 2, 22⟩ = none ∧
    fristLvwg ⟨2020, 4, 30⟩ = none ∧ fristLvwg ⟨2020, 5, 4⟩ = some (.am (Datum.toTag ⟨2020, 6, 2⟩)) := by decide +kernel

example : anstossZulaessig ⟨2026, 9, 1⟩ { muster with nurVorrueckung := true } = some .nein :=
  sbgLf_ohne_befoerderung _ _ (by decide) rfl rfl

example : anstossZulaessig ⟨2026, 9, 1⟩ { muster with innerhalbWirkung := .ja } = some .nein :=
  sbgLf_sperre _ _ (by decide) rfl

end AustrianLawLean.SbgLVBG.Leistungsfeststellung
