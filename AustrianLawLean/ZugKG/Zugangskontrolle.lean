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
31. 3. 2001 (frühere Dokumentnummer, nicht im Kopf geführt) ist nicht verglichen und nicht gerechnet; die Funktionen unten rechnen mit der geltenden
Fassung. Für Taten vor dem 1. 4. 2001 gibt `verwaltungsuebertretungAm` `none` (offen), weil das Modell die alte Fassung nicht kennt;
`verwaltungsuebertretung` selbst rechnet nur mit der geltenden Fassung.

## Rechtsprechung

Abfrage im RIS nach dem Titel (Vwgh, Lvwg, Vfgh): keine Rechtssätze. Keine Rechtsprechungssätze in diesem Modul.

## Befunde

* Eine Handlung im Ausland erfasst dieses Verbot nach § 4 Abs 3 nicht (`verboten` gibt `none`, ‚nicht erfasst‘, nicht ‚nein‘).
  Die Niederlassung des Handelnden ist keine Eingabe (§ 4 Abs 3).
* Als unmittelbarer Täter ist nach § 10 Abs 1 und 2 nur strafbar, wer gewerbsmäßig handelt (`ohne_gewerbsmaessigkeit_nein`).
  Erwerben und Innehaben verlangen zusätzlich den Vorsatz der Weitergabe; Herstellen und Einführen nicht.
* Wer ausschließlich zum privaten Gebrauch einführt, erwirbt oder sich verschafft, ist nicht als Beteiligter zu bestrafen
  (§ 10 Abs 3, `beteiligterAusgenommen`).
* Ein Verfolgungsverlangen fehlt, bis es gestellt ist (§ 10 Abs 5): Das Modell macht daraus `offen`, nicht `nein`, sofern die Tat nicht
  schon aus anderem Grund straflos ist.
* Die Verwaltungsübertretung des § 13 Abs 1 setzt Gewerbsmäßigkeit, Wissentlichkeit, eine der Tätigkeiten Z 1 oder Z 2 und eine
  Umgehungsvorrichtung voraus; sie entfällt bei Straflosigkeit nach § 13 Abs 3 mit § 10 Abs 4 und bei Subsidiarität (§ 13 Abs 5).

## Nicht modelliert

* § 2 (Begriffsbestimmungen): Diensteanbieter, geschützter Dienst, Zugangskontrolle, Umgehungsvorrichtung sind Eingaben (Wertungen),
  nicht definiert. Die Wortlaut-Bedeutung der Zugangskontrolle ist nicht geprüft.
* § 4 Abs 2: Werbung und Förderung des In-Verkehr-Bringens haben im Modell dieselben Voraussetzungen wie die Tätigkeiten nach
  Abs 1 (Umgehungsvorrichtung, gewerblich, Inland). Ob eine Werbemaßnahme unter „Maßnahmen zur Förderung“ fällt, ist nicht geprüft.
* § 5 bis § 9 (Unterlassung, Beseitigung, Schadenersatz, Gewinnherausgabe, Rechnungslegung, einstweilige Verfügung): Zivilrecht, nicht
  berechnet. § 6 Abs 3 (Entschädigung statt Vernichtung) und § 7 Abs 3 (doppeltes Entgelt) enthalten Beträge, die vom Einzelfall abhängen.
* § 10 Abs 4 (Bedienstete auf Anordnung): nur als Eingabe `ausnahme` übernommen; die wirtschaftliche Abhängigkeit ist eine
  Wertung und wird nicht entschieden.
* § 11 (Einziehung der Vorrichtungen) und § 12 (Beschlagnahme, mit Frist in Abs 2): nicht modelliert.
* Allgemeines Verwaltungsstrafrecht für § 13 (außerordentliche Milderung § 20, Absehen und Ermahnung § 45 Abs 1, Verfolgungs- und
  Strafbarkeitsverjährung § 31 VStG): nicht geprüft.
* Beteiligung (§ 12 StGB) über den Ausschluss des § 10 Abs 3 hinaus.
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

-- Modultabelle: §§ 4, 10 und 13 ZugKG | `verboten`, `strafbar`, `herstellen_einfuehren_ohne_vorsatz`, `verwaltungsuebertretung`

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

/-- § 4 Abs 3: Eine Handlung außerhalb des Inlands wird von diesem Verbot nicht erfasst, egal welche Eigenschaften sie sonst hat
(`none`, ‚nicht erfasst‘). Die Niederlassung des Handelnden ist keine Eingabe. -/
theorem verboten_ausland_nicht_erfasst (h : Handlung) (hA : h.inland = false) : verboten h = none := by
  simp [verboten, hA]

/-- Die Handlung des unmittelbaren Täters: Abs 1 (vertreiben, verkaufen, vermieten, verpachten), Abs 2 (herstellen, einführen,
erwerben, innehaben) und das in Abs 3 genannte Sich-sonst-Verschaffen, das in Abs 1 und 2 nicht vorkommt. -/
inductive Tat where
  | vertrieb
  | herstellen
  | einfuehren
  | erwerben
  | innehaben
  | sichVerschaffen
  deriving DecidableEq, Repr

/-- Ein Sachverhalt nach § 10. `tat` ist eine Tatsache. Wertungen haben die Voreinstellung `offen`: `umgehung` (§ 2),
`gewerbsmaessig` („gewerbsmäßig (§ 70 StGB)“), `vorsatzWeitergabe` (§ 10 Abs 2, nur bei Erwerben und Innehaben verlangt),
`verlangt` (§ 10 Abs 5) und `ausnahme` (§ 10 Abs 4: Bedienstete auf Anordnung mit wirtschaftlicher Abhängigkeit; wer sie bejaht,
ist straffrei). -/
structure Sachverhalt where
  tat : Tat
  umgehung : Wertung := .offen
  gewerbsmaessig : Wertung := .offen
  vorsatzWeitergabe : Wertung := .offen
  verlangt : Wertung := .offen
  ausnahme : Wertung := .offen

/-- Strafbarkeit des unmittelbaren Täters nach § 10 Abs 1, 2, 4 und 5 (Gericht). Vertreiben (Abs 1), Herstellen und Einführen
(Abs 2) verlangen eine Umgehungsvorrichtung und Gewerbsmäßigkeit; Erwerben und Innehaben (Abs 2) zusätzlich den Vorsatz der
Weitergabe oder Zugangsverschaffung. Das bloße Sich-Verschaffen steht in keinem der beiden Absätze (`nein`). `ja` heißt strafbar,
`nein` nicht strafbar, `offen` nicht entschieden. Die Verfolgung setzt ein Verlangen voraus (§ 10 Abs 5); fehlt es (`nein`), ist
die Frage `offen`, weil es noch gestellt werden kann (ergeben Grundtatbestand oder Ausnahme schon `nein`, bleibt es `nein`). Beteiligung (§ 12 StGB) rechnet die Funktion nicht. Den Vorsatz zur Tat selbst setzt `ja` voraus (er ist keine Eingabe). -/
def strafbar (s : Sachverhalt) : Wertung :=
  let grund :=
    match s.tat with
    | .vertrieb | .herstellen | .einfuehren => und s.umgehung s.gewerbsmaessig
    | .erwerben | .innehaben => und (und s.umgehung s.gewerbsmaessig) s.vorsatzWeitergabe
    | .sichVerschaffen => .nein
  let verfolgbar := if s.verlangt == .nein then .offen else s.verlangt
  und (und grund verfolgbar) (nicht s.ausnahme)

example : strafbar { tat := .vertrieb, umgehung := .ja, gewerbsmaessig := .ja, verlangt := .ja, ausnahme := .nein } = .ja := by decide
example : strafbar { tat := .vertrieb, umgehung := .ja, gewerbsmaessig := .nein, verlangt := .ja, ausnahme := .nein } = .nein := by decide
example : strafbar { tat := .vertrieb, umgehung := .ja, gewerbsmaessig := .ja, verlangt := .ja, ausnahme := .ja } = .nein := by decide
example : strafbar { tat := .vertrieb, umgehung := .ja, gewerbsmaessig := .ja, verlangt := .nein, ausnahme := .nein } = .offen := by decide
example : strafbar { tat := .einfuehren, umgehung := .ja, gewerbsmaessig := .ja, vorsatzWeitergabe := .nein, verlangt := .ja, ausnahme := .nein } = .ja := by decide
example : strafbar { tat := .herstellen, umgehung := .ja, gewerbsmaessig := .ja, verlangt := .ja, ausnahme := .nein } = .ja := by decide
example : strafbar { tat := .erwerben, umgehung := .ja, gewerbsmaessig := .ja, vorsatzWeitergabe := .nein, verlangt := .ja, ausnahme := .nein } = .nein := by decide
example : strafbar { tat := .innehaben, umgehung := .ja, gewerbsmaessig := .ja, vorsatzWeitergabe := .ja, verlangt := .ja, ausnahme := .nein } = .ja := by decide
example : strafbar { tat := .sichVerschaffen, umgehung := .ja, gewerbsmaessig := .ja, verlangt := .ja, ausnahme := .nein } = .nein := by decide

/-- § 10 Abs 2: Beim Herstellen und Einführen ist der Vorsatz der Weitergabe ohne Einfluss; er gehört nur zum Erwerben und
Innehaben. -/
theorem herstellen_einfuehren_ohne_vorsatz (s : Sachverhalt) (h : s.tat = .herstellen ∨ s.tat = .einfuehren) (v w : Wertung) :
    strafbar { s with vorsatzWeitergabe := v } = strafbar { s with vorsatzWeitergabe := w } := by
  rcases h with h | h <;> simp [strafbar, h]

example : ({ tat := .einfuehren } : Sachverhalt).tat = .herstellen ∨ ({ tat := .einfuehren } : Sachverhalt).tat = .einfuehren :=
  Or.inr rfl

/-- § 10 Abs 3: Wer Umgehungsvorrichtungen ausschließlich zum privaten Gebrauch einführt, erwirbt oder sich sonst verschafft, ist
nicht als Beteiligter zu bestrafen. `true` heißt: diese Ausnahme greift. Über die unmittelbare Täterschaft sagt sie nichts
(dafür `strafbar`). -/
def beteiligterAusgenommen (tat : Tat) (ausschliesslichPrivat : Bool) : Bool :=
  ausschliesslichPrivat && (tat == .einfuehren || tat == .erwerben || tat == .sichVerschaffen)

example : beteiligterAusgenommen .erwerben true = true := by decide
example : beteiligterAusgenommen .erwerben false = false := by decide
example : beteiligterAusgenommen .vertrieb true = false := by decide

/-- § 10 Abs 1 und 2: Wer nicht gewerbsmäßig handelt, ist als unmittelbarer Täter nicht strafbar, bei jeder Handlung. -/
theorem ohne_gewerbsmaessigkeit_nein (s : Sachverhalt) (h : s.gewerbsmaessig = .nein) : strafbar s = .nein := by
  rcases s with ⟨tat, umg, gew, vor, verl, ausn⟩
  subst h
  cases tat <;> cases umg <;> cases vor <;> cases verl <;> cases ausn <;> decide

example : ({ tat := .einfuehren, gewerbsmaessig := .nein } : Sachverhalt).gewerbsmaessig = .nein := rfl

/-- § 10 Abs 5: Ohne Verlangen des Diensteanbieters ist nicht sicher strafbar: die Frage bleibt `offen`, kein `ja`. -/
theorem ohne_verlangen_nicht_ja (s : Sachverhalt) (h : s.verlangt = .nein) : strafbar s ≠ .ja := by
  rcases s with ⟨tat, umg, gew, vor, verl, ausn⟩
  subst h
  cases tat <;> cases umg <;> cases gew <;> cases vor <;> cases ausn <;> decide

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
