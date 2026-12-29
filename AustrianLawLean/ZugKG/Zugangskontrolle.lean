import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zugangskontrollgesetz: Verbot von Umgehungsvorrichtungen, Strafe und Verwaltungsübertretung (§§ 4, 10, 13 ZugKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20000792), CC BY 4.0. Dokumentnummern der zitierten
Bestimmungen: § 2 (`NOR40009630`), § 4 (`NOR40009632`), § 10 (`NOR40009638`), § 13 (`NOR40017350`), § 17 (`NOR40017351`). Die Begriffe des § 2 (Umgehungsvorrichtung,
Zugangskontrolle) sind Wertungen und Eingaben; die Rechtsbegriffe „gewerbsmäßig (§ 70 StGB)“ und ‚wissentlich‘ ebenfalls.

Zitate (Wortlaut der geltenden Fassung, gekürzt mit „[…]“):

* **§ 4 Abs 1 (Schluss):** „[…] sind, soweit damit gewerbliche Zwecke verfolgt werden, verboten.“
* **§ 4 Abs 3:** „Die Verbote nach den Abs. 1 und 2 erfassen alle im Inland begangenen oder verwirklichten Handlungen
  unabhängig davon, wo sich der den Verboten zuwider Handelnde niedergelassen hat.“
* **§ 10 Abs 1:** „[…] ist vom Gericht mit Freiheitsstrafe bis zu zwei Jahren oder mit Geldstrafe bis zu 360 Tagessätzen zu
  bestrafen.“
* **§ 10 Abs 3:** „Wer Umgehungsvorrichtungen ausschließlich zum privaten Gebrauch einführt, erwirbt oder sich sonst verschafft,
  ist nicht als Beteiligter (§ 12 StGB) zu bestrafen.“
* **§ 10 Abs 5:** „Der Täter ist nur auf Verlangen des in seinen Rechten verletzten Diensteanbieters zu verfolgen.“
* **§ 13 Abs 1 (Eingang):** „Eine Verwaltungsübertretung begeht und ist mit Geldstrafe bis zu 15 000 Euro zu bestrafen, wer
  gewerbsmäßig (§ 70 StGB) und wissentlich […]“
* **§ 13 Abs 5 (Satz 1):** „Eine Verwaltungsübertretung nach Abs. 1 oder 2 liegt nicht vor, wenn die Tat den Tatbestand einer in
  die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit
  strengerer Strafe bedroht ist.“
* **§ 17 (Schluss):** „[…] treten mit 1. April 2001 in Kraft.“

## Geltungsbeginn

Die Bestimmungen des § 13 Abs 5 und des § 17 in der Fassung BGBl. I Nr. 32/2001 gelten seit 1. 4. 2001. Die Fassung des § 13 bis
31. 3. 2001 (frühere Dokumentnummer, nicht im Kopf geführt) ist nicht abgerufen und nicht gerechnet; die Funktionen unten rechnen mit der geltenden
Fassung. Für Taten vor dem 1. 4. 2001 gibt `verwaltungsuebertretungAm` `none` (offen), weil das Modell die alte Fassung nicht kennt;
`verwaltungsuebertretung` selbst rechnet nur mit der geltenden Fassung.

## Rechtsprechung

Abfrage im RIS nach dem Titel (Vwgh, Lvwg, Vfgh): keine Rechtssätze. Keine Rechtsprechungssätze in diesem Modul.

## Befunde

* Eine Handlung im Ausland erfasst dieses Verbot nach § 4 Abs 3 nicht (`verboten` gibt `none`, ‚nicht erfasst‘, nicht ‚nein‘).
  Ob der Handelnde im Inland niedergelassen ist, geht nicht in das Ergebnis ein (`verboten_egal_wo_niedergelassen`; das Modell
  kennt die Niederlassung nicht).
* Der private Erwerb ist nicht strafbar, wenn er ausschließlich privat ist (§ 10 Abs 3). Ist er es nicht, gilt Abs 2: Strafbar ist er
  nur bei Gewerbsmäßigkeit und dem Vorsatz der Weitergabe.
* Ein Verfolgungsverlangen fehlt, bis es gestellt ist (§ 10 Abs 5): Das Modell macht daraus `offen`, nicht `nein`.
* Die Verwaltungsübertretung des § 13 Abs 1 setzt Gewerbsmäßigkeit, Wissentlichkeit, eine der Tätigkeiten Z 1 oder Z 2 und eine
  Umgehungsvorrichtung voraus; sie entfällt bei Straflosigkeit nach § 13 Abs 3 mit § 10 Abs 4 und bei Subsidiarität (§ 13 Abs 5).

## Nicht modelliert

* § 2 (Begriffsbestimmungen): Diensteanbieter, geschützter Dienst, Zugangskontrolle, Umgehungsvorrichtung sind Eingaben (Wertungen),
  nicht definiert. Die Wortlaut-Bedeutung der Zugangskontrolle ist nicht geprüft.
* § 4 Abs 2: Werbung und Förderung des In-Verkehr-Bringens haben im Modell dieselben Voraussetzungen wie die Tätigkeiten nach
  Abs 1 (Umgehungsvorrichtung, gewerblich, Inland). Ob eine Werbemaßnahme unter „Maßnahmen zur Förderung“ fällt, ist nicht geprüft.
* § 5 bis § 9 (Unterlassung, Beseitigung, Schadenersatz, Gewinnherausgabe, Rechnungslegung, einstweilige Verfügung): Zivilrecht, nicht
  berechnet. § 6 Abs 3 (Entschädigung statt Vernichtung) und § 7 Abs 3 (doppeltes Entgelt) enthalten Beträge, die vom Einzelfall abhängen.
* § 10 Abs 4 (Bedienstete auf Anordnung): nur als Eingabe `ausnahmeAbhaengigkeit` übernommen; die wirtschaftliche Abhängigkeit ist eine
  Wertung und wird nicht entschieden.
* § 11 (Einziehung) und § 12 (Beschlagnahme): Verfahrensrecht, ausgenommen die Verweise auf die StPO.
* § 13 Abs 2: Inhaber eines Unternehmens, der eine Handlung nicht verhindert (vorsätzlich), ist nicht modelliert.
* § 13 Abs 4: Anstiftung oder Beihilfe bei rein privatem Gebrauch (§ 7 VStG) ist nicht modelliert.
* § 13 Abs 3 ist mit der Eingabe `ausnahme` (§ 10 Abs 4) modelliert.
* § 10 Abs 2 zweiter Satzteil („oder dass mit ihrer Hilfe anderen der Zugang … ermöglicht wird“) ist nicht als eigene Vorsatzform
  modelliert: die Eingabe `vorsatzWeitergabe` deckt beides ab.
* Der Strafrahmen von § 10 (Freiheitsstrafe bis zu zwei Jahren, Geldstrafe bis zu 360 Tagessätzen) ist als Text übernommen, nicht
  in Euro gerechnet: die Tagessatzhöhe bestimmt das Gericht.

## Stellen ohne Rechenregel

§ 1, § 3 (ausschließliches Recht des Diensteanbieters), § 14 bis § 16 (Verweisungen, Vollzug, Umsetzungshinweis).

-/

-- Modultabelle: §§ 4, 10 und 13 ZugKG | `verboten`, `strafbarNachSec10`, `verwaltungsuebertretung`

namespace AustrianLawLean.ZugKG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Eine Handlung, die § 4 erfassen kann. `inland` und `erfasst` sind Tatsachen: `inland` nach § 4 Abs 3, `erfasst` ob die Handlung
eine Tätigkeit des § 4 Abs 1 oder Werbung nach § 4 Abs 2 ist. Ob die Sache eine Umgehungsvorrichtung ist (§ 2 Z 8) und ob gewerbliche
Zwecke verfolgt werden („soweit damit gewerbliche Zwecke verfolgt werden“), sind Wertungen mit Voreinstellung `offen`. -/
structure Handlung where
  /-- § 4 Abs 3: im Inland begangen oder verwirklicht. -/
  inland : Bool
  /-- § 4 Abs 1 und 2: die Handlung ist eine der aufgezählten Tätigkeiten (Abs 1) oder Werbung und Förderung (Abs 2). -/
  erfasst : Bool
  /-- § 2 Z 8 und § 4 Abs 1 und 2: die Sache ist eine Umgehungsvorrichtung. -/
  umgehungsvorrichtung : Wertung := .offen
  /-- § 4 Abs 1 und 2: „soweit damit gewerbliche Zwecke verfolgt werden“. -/
  gewerblich : Wertung := .offen

/-- § 4 Abs 1 bis 3: Im Inland begangen, verbietet das Gesetz eine aufgezählte Tätigkeit oder Werbung, die eine Umgehungsvorrichtung
betrifft und gewerblich ist (Kleene-Verknüpfung). Ist die Handlung im Inland, aber keine aufgezählte Tätigkeit, ist sie nicht verboten
(`nein`, die Liste ist abschließend). Im Ausland erfasst das Gesetz sie nicht (`none`). -/
def verboten (h : Handlung) : Option Wertung :=
  if h.inland then
    (if h.erfasst then some (und h.umgehungsvorrichtung h.gewerblich) else some .nein)
  else none

example : verboten { inland := true, erfasst := true, umgehungsvorrichtung := .ja, gewerblich := .ja } = some .ja := by decide
example : verboten { inland := true, erfasst := true, umgehungsvorrichtung := .ja, gewerblich := .nein } = some .nein := by decide
example : verboten { inland := true, erfasst := true, umgehungsvorrichtung := .ja } = some .offen := by decide
example : verboten { inland := true, erfasst := false, umgehungsvorrichtung := .ja, gewerblich := .ja } = some .nein := by decide
example : verboten { inland := false, erfasst := true, umgehungsvorrichtung := .ja, gewerblich := .ja } = none := by decide

/-- § 4 Abs 3: Eine Handlung außerhalb des Inlands wird von diesem Verbot nicht erfasst, egal welche Eigenschaften sie sonst hat. -/
theorem verboten_egal_wo_niedergelassen (h : Handlung) (hA : h.inland = false) : verboten h = none := by
  simp [verboten, hA]

/-- Die Tat nach § 10: Abs 1 (gewerbsmäßiges Vertreiben, Verkaufen, Vermieten, Verpachten), Abs 2 (gewerbsmäßiges Herstellen,
Einführen, Erwerben oder Innehaben mit dem Vorsatz der Weitergabe), Abs 3 (Einführen, Erwerben oder sich Verschaffen für den privaten
Gebrauch). -/
inductive Tat where
  | vertrieb
  | beteiligung
  | privat
  deriving DecidableEq, Repr

/-- Ein Sachverhalt nach § 10. Tatsachen sind Pflichtfelder (`tat`, `ausschliesslichPrivat`). Wertungen haben die Voreinstellung
`offen`: `umgehung` (§ 2 Z 8), `gewerblich` („gewerbsmäßig (§ 70 StGB)“), `vorsatzWeitergabe` (§ 10 Abs 2: Vorsatz, dass die Vorrichtung
in Verkehr gebracht oder zum Zugang anderer genutzt wird), `verlangt` (§ 10 Abs 5) und `ausnahme` (§ 10 Abs 4: Bedienstete auf
Anordnung mit wirtschaftlicher Abhängigkeit; wer sie bejaht, ist straffrei). -/
structure Sachverhalt where
  tat : Tat
  /-- § 10 Abs 3: ausschließlich zum privaten Gebrauch (Tatsache). -/
  ausschliesslichPrivat : Bool
  umgehung : Wertung := .offen
  gewerblich : Wertung := .offen
  vorsatzWeitergabe : Wertung := .offen
  verlangt : Wertung := .offen
  ausnahme : Wertung := .offen

/-- Strafbarkeit nach § 10 Abs 1 bis 5 (Gericht). `ja` heißt strafbar, `nein` nicht strafbar, `offen` nicht entschieden.
Die Verfolgung setzt ein Verlangen voraus (§ 10 Abs 5); fehlt es (`nein`), ist die Frage `offen`, weil es noch gestellt werden kann. -/
def strafbar (s : Sachverhalt) : Wertung :=
  let grund :=
    match s.tat with
    | .vertrieb => und s.umgehung s.gewerblich
    | .beteiligung => und (und s.umgehung s.gewerblich) s.vorsatzWeitergabe
    | .privat =>
        if s.ausschliesslichPrivat then .nein
        else und (und s.umgehung s.gewerblich) s.vorsatzWeitergabe
  let verfolgbar := if s.verlangt == .nein then .offen else s.verlangt
  und (und grund verfolgbar) (nicht s.ausnahme)

example : strafbar { tat := .vertrieb, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .ja, verlangt := .ja, ausnahme := .nein } = .ja := by decide
example : strafbar { tat := .vertrieb, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .nein, verlangt := .ja, ausnahme := .nein } = .nein := by decide
example : strafbar { tat := .vertrieb, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .ja, verlangt := .ja, ausnahme := .ja } = .nein := by decide
example : strafbar { tat := .vertrieb, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .ja, verlangt := .nein, ausnahme := .nein } = .offen := by decide
example : strafbar { tat := .privat, ausschliesslichPrivat := true, umgehung := .ja, gewerblich := .ja, vorsatzWeitergabe := .ja, verlangt := .ja, ausnahme := .nein } = .nein := by decide
example : strafbar { tat := .privat, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .ja, vorsatzWeitergabe := .nein, verlangt := .ja, ausnahme := .nein } = .nein := by decide
example : strafbar { tat := .privat, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .ja, vorsatzWeitergabe := .ja, verlangt := .ja, ausnahme := .nein } = .ja := by decide

/-- § 10 Abs 3: Ist die Tat ausschließlich zum privaten Gebrauch begangen, ist sie nicht strafbar, unabhängig von Gewerblichkeit,
Vorsatz und Verlangen. -/
theorem privat_ausschliesslich_nein (s : Sachverhalt) (h : s.tat = .privat) (hp : s.ausschliesslichPrivat = true) :
    strafbar s = .nein := by
  simp [strafbar, h, hp, und]

/-- § 10 Abs 5: Ohne Verlangen des Diensteanbieters ist nicht sicher strafbar: die Frage bleibt `offen`, kein `ja`. -/
theorem ohne_verlangen_nicht_ja (s : Sachverhalt) (h : s.verlangt = .nein) : strafbar s ≠ .ja := by
  rcases s with ⟨tat, priv, umg, gew, vor, verl, ausn⟩
  subst h
  cases tat <;> cases umg <;> cases gew <;> cases vor <;> cases ausn <;> cases priv <;> decide

/-- Strafrahmen § 10 Abs 1 (Gericht): Freiheitsstrafe bis zu zwei Jahren (24 Monate). -/
def freiheitsstrafeMonateMax : Nat := 24

/-- Strafrahmen § 10 Abs 1: Geldstrafe bis zu 360 Tagessätzen. -/
def tagessaetzeMax : Nat := 360

example : freiheitsstrafeMonateMax = 24 := by decide
example : tagessaetzeMax = 360 := by decide

/-- § 13 Abs 1 bis 5: Verwaltungsübertretung, wenn gewerbsmäßig und wissentlich eine der Tätigkeiten Z 1 oder Z 2 an einer
Umgehungsvorrichtung begangen wird, keine Straflosigkeit nach § 13 Abs 3 mit § 10 Abs 4 (`ausnahme`) greift und keine gerichtlich
strafbare Handlung oder strengere Verwaltungsstrafe vorliegt (`subsidiaer`). `ja` heißt: liegt vor (Geldstrafe bis 15 000 Euro,
KommAustria). -/
def verwaltungsuebertretung (gewerbsmaessig wissentlich taetig umgehung ausnahme subsidiaer : Wertung) : Wertung :=
  und (und (und (und gewerbsmaessig wissentlich) (und taetig umgehung)) (nicht ausnahme)) (nicht subsidiaer)

example : verwaltungsuebertretung .ja .ja .ja .ja .nein .nein = .ja := by decide
example : verwaltungsuebertretung .ja .ja .ja .ja .ja .nein = .nein := by decide
example : verwaltungsuebertretung .ja .ja .ja .ja .nein .ja = .nein := by decide
example : verwaltungsuebertretung .ja .ja .nein .ja .nein .nein = .nein := by decide
example : verwaltungsuebertretung .ja .offen .ja .ja .nein .nein = .offen := by decide

/-- § 13 Abs 5: Liegt eine gerichtlich strafbare Handlung oder eine strengere Verwaltungsstrafe vor, bleibt die Verwaltungsübertretung
aus, auch bei gewerbsmäßiger, wissentlicher Tat. -/
theorem subsidiaer_schliesst_aus (g w t u a : Wertung) : verwaltungsuebertretung g w t u a ja = nein := by
  cases g <;> cases w <;> cases t <;> cases u <;> cases a <;> rfl

/-- Geldstrafe nach § 13 Abs 1: bis zu 15 000 Euro, in Cent. -/
def verwaltungsGeldstrafeMaxCent : Nat := 1500000

example : verwaltungsGeldstrafeMaxCent = 1500000 := by decide

/-- § 13 Abs 1 und Abs 5 nach dem Stichtag der Tat (`stichtag`, Geltungsbeginn): Die Fassung von § 13 Abs 5 und § 17 gilt seit 1. 4. 2001 (BGBl. I Nr. 32/2001). Für
eine Tat vor dem 1. 4. 2001 ist `none` (offen): die frühere Fassung des § 13 ist nicht gerechnet. Ein ungültiges Datum ist `none`. -/
def verwaltungsuebertretungAm (stichtag : Datum) (gewerbsmaessig wissentlich taetig umgehung ausnahme subsidiaer : Wertung) :
    Option Wertung :=
  if Datum.gueltig stichtag then
    (if Datum.lt stichtag ⟨2001, 4, 1⟩ then none
     else some (verwaltungsuebertretung gewerbsmaessig wissentlich taetig umgehung ausnahme subsidiaer))
  else none

example : verwaltungsuebertretungAm ⟨2001, 4, 1⟩ .ja .ja .ja .ja .nein .nein = some .ja := by decide
example : verwaltungsuebertretungAm ⟨2001, 3, 31⟩ .ja .ja .ja .ja .nein .nein = none := by decide

end AustrianLawLean.ZugKG
