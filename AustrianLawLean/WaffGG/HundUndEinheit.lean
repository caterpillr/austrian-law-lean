import AustrianLawLean.WaffGG.Lebensgefahr

/-!
# Polizeihund und geschlossene Einheit: Wer darf den Einsatz befehlen? (§§ 10 bis 16 WaffGG)

Fassung: RIS, Waffengebrauchsgesetz 1969 (Gesetzesnummer `10005345`), geltende Fassung am 27. Dezember 2026. § 10 (`NOR12059398`) in Kraft ab 1. Jänner 1975, §§ 11 bis 14 (`NOR12059399`, `NOR12059400`, `NOR12059401`, `NOR12059402`) und § 16 (`NOR12059404`) in Kraft ab 1. September 1969,
§ 15 (`NOR40185318`) in Kraft ab 31. Juli 2016.

* **Hund auf einen Menschen hetzen:** nur bei Notwehr, bei aktivem gewaltsamem Widerstand und bei Festnahme oder Flucht wegen einer schweren Vorsatztat oder eines allgemein gefährlichen Geisteskranken (so das Wort im Gesetz).
* **Geschlossene Einheit,** etwa eine Polizeikette mit Wasserwerfer: Waffen nur auf ausdrückliche Weisung der Sicherheitsbehörde, die auch die Waffenart bestimmt.
* **Bei Gefahr im Verzug** entscheidet der Kommandant, wenn die Weisung nicht rechtzeitig kommt.
* **Zuerst mehrmals auffordern und warnen.** Notwehr bleibt jedem einzelnen Polizisten immer erlaubt.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach den §§ 10 bis 14 WaffGG. Zu §§ 11 bis 13 gab es keine Treffer; der eine zu § 14 legt ihn nicht aus.

* **VfGH B1172/87** (Dokumentnummer `JFR_10108989_87B01172_01`): Den Hund »mit dem Befehl "Faß!"« auf jemanden zu hetzen, ist Zwangsgewalt. Geschieht es offenkundig gegen das Gesetz, ist es »im allgemeinen« eine unmenschliche und erniedrigende Behandlung.

## Befunde

* **Bei bloß passivem Widerstand kein Hund** (`waffgg_hund`): Wer sich nur hinsetzt oder schwer macht, gegen den ist der scharfe Einsatz verboten. Das ist strenger als bei den Dienstwaffen (§ 2 Z 2).
* **Strenger auch bei der Flucht** (`waffgg_hund`): Ein kleiner Verdacht oder eine Verwaltungsübertretung genügt nicht; allgemein gefährlich muss der Verdächtige anders als beim Schuss aber nicht sein.
* **Ohne Weisung keine Waffe der Einheit** (`waffgg_einheit`), außer bei Gefahr im Verzug.
* **Eine Weisung ohne Angabe der Waffenart ist mangelhaft** (`waffgg_einheit`).

## Auslegung

* **Scharfer Einsatz:** Nach der Regierungsvorlage 497 der Beilagen, XI. GP, ist es der ‚Einsatz des Diensthundes ohne Maulkorb‘ auf den Befehl „Faß!“.
* **Der Einsatz ist nicht automatisch lebensgefährlich:** Der Ausschussbericht 1193 der Beilagen, XI. GP, geht davon aus und betont, dass alle allgemeinen Regeln gelten, vor allem die §§ 4 und 6. Führt er im Einzelfall doch zu Lebensgefahr, sagt § 10 nichts zu den §§ 7 und 8.
* **Einzelne Polizisten in der Gruppe:** Setzt ein Polizist die Waffe aus eigenem Entschluss ein, gelten die Regeln für geschlossene Einheiten nach der Regierungsvorlage nicht.
* **Mängel der Weisung:** Welche Folge ein übergangenes Anhören des Kommandanten hat, sagt das Gesetz nicht. Das Modell nennt nur, ob die Weisung alles einhält.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder: § 10 seit 1. Jänner 1975, §§ 11 bis 14 seit 1. September 1969. Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p12/abs1/satz3: Innerhalb der Einheit gibt der Kommandant die Befehle und führt die Weisung durch.
* @nicht-modelliert p15/abs1, p15/abs2, p15/abs3, p15/abs4, p15/abs5: Inkrafttreten.
* @nicht-modelliert p16/t1: Vollziehung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 12, 13, 14 WaffGG, VfGH B1172/87 | `waffgg_hund`, `waffgg_einheit`, `waffgg_einheit_erst_warnen`, `waffgg_einheit_notwehr`

namespace AustrianLawLean.WaffGG.HundUndEinheit

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Diensthund (§ 10) -/

/-- § 10: Der Grund, den Hund auf einen Menschen zu hetzen. -/
inductive Hundeinsatz where
  | notwehr (gerecht : Wertung)
  /-- `aktivGewaltsam`: Der Widerstand gegen die Staatsgewalt ist aktiv und gewaltsam, nicht nur passiv. -/
  | widerstand (aktivGewaltsam : Wertung)
  /-- Rechtmäßige Festnahme oder Flucht aus rechtmäßiger Haft. -/
  | verdaechtiger (rechtmaessig : Wertung) (tat : Lebensgefahr.Tat)
  /-- Ebenso bei einem Geisteskranken, der für Menschen oder Eigentum allgemein gefährlich ist. -/
  | geisteskrank (rechtmaessig krankheit allgemeinGefaehrlich : Wertung)
  | andererGrund
  deriving DecidableEq, Repr

/-- § 10 Z 1 bis 3: Reicht der Grund für den scharfen Einsatz?
    * @key p10/z1
    * @key p10/z2
    * @key p10/z3 -/
def Hundeinsatz.grundReicht : Hundeinsatz → Wertung
  | .notwehr w | .widerstand w => w
  | .verdaechtiger r tat => und r tat.schwerGenug
  | .geisteskrank r krank gefaehrlich => und r (und krank gefaehrlich)
  | .andererGrund => nein

/-- § 10 Einleitung: Darf der Hund auf einen Menschen gehetzt werden? Die allgemeinen Regeln (§§ 2 bis 6) gelten sinngemäß; `allgemein` ist ihr Ergebnis nach `Waffengebrauch.Einsatz.erlaubt`.
    * @key p10/t1 -/
def Hundeinsatz.erlaubt (h : Hundeinsatz) (allgemein : Waffengebrauch.Einsatz) : Wertung := und h.grundReicht allgemein.erlaubt

/-! ## Geschlossene Einheit (§§ 11 bis 14) -/

/-- Eine Gruppe von Polizisten im Einsatz. -/
structure Formation where
  militaerischeOrdnung : Bool
  einheitlichesKommando : Bool
  gemeinsameZielsetzung : Bool
  deriving DecidableEq, Repr

/-- § 11: Ist das eine geschlossene Einheit?
    * @key p11/t1 -/
def Formation.geschlosseneEinheit (f : Formation) : Bool := f.militaerischeOrdnung && f.einheitlichesKommando && f.gemeinsameZielsetzung

/-- Die Weisung, Waffen einzusetzen. -/
structure Weisung where
  /-- Vom Leiter der zuständigen Sicherheitsbehörde oder seinem Vertreter an den Kommandanten. -/
  vomBehoerdenleiter : Bool
  ausdruecklich : Bool
  kommandantVorherAngehoert : Bool
  bestimmtWaffenart : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 1 Satz 1 und 2: Hält die Weisung alles ein?
    * @key p12/abs1/satz1
    * @key p12/abs1/satz2 -/
def Weisung.ordnungsgemaess (w : Weisung) : Bool := w.vomBehoerdenleiter && w.ausdruecklich && w.kommandantVorherAngehoert && w.bestimmtWaffenart

/-- §§ 12, 13: Darf die Einheit die Waffen einsetzen, was die Entscheidung betrifft? `weisungKommtZuSpaet`: Die behördliche Anordnung kann nicht rechtzeitig erteilt werden; dann entscheidet bei Gefahr im Verzug der Kommandant.
    * @key p13/t1 -/
def richtigEntschieden (weisung : Option Weisung) (weisungKommtZuSpaet gefahrImVerzug : Wertung) (kommandantEntscheidet : Bool) : Wertung := match weisung with
  | some w => ofBool w.ordnungsgemaess
  | none => und (ofBool kommandantEntscheidet) (und weisungKommtZuSpaet gefahrImVerzug)

/-- § 14: Darf der Einsatz schon angeordnet werden? `anderesErfolglos`: Alle erfolgversprechenden Möglichkeiten sind gescheitert, vor allem wiederholte Aufforderung und wiederholte Warnung.
    * @key p14/t1 -/
def darfAngeordnetWerden (anderesErfolglos gefahrImVerzug : Wertung) : Wertung := oder anderesErfolglos gefahrImVerzug

/-- § 12 Abs 2: Darf ein einzelner Polizist der Einheit die Waffe einsetzen? Entweder ist der Einsatz der Einheit richtig entschieden, oder er handelt in Notwehr.
    * @key p12/abs2 -/
def einzelnerDarf (richtigEntschieden gerechteNotwehr : Wertung) : Wertung := oder richtigEntschieden gerechteNotwehr

/-- Befund: Bei passivem Widerstand oder kleinen Taten ist der scharfe Hundeeinsatz verboten. Die allgemeinen Regeln gelten zusätzlich. -/
theorem waffgg_hund :
    let e := Waffengebrauch.beispielEinsatz
    let w := { e with anlass := .widerstand ja ja }
    let f := { e with anlass := .festnahme ja }
    (Hundeinsatz.notwehr ja).erlaubt e = ja ∧ (Hundeinsatz.notwehr nein).erlaubt e = nein ∧ (Hundeinsatz.widerstand ja).erlaubt w = ja ∧ (Hundeinsatz.widerstand nein).erlaubt w = nein ∧ w.erlaubt = ja ∧
    (Hundeinsatz.verdaechtiger ja ⟨true, true, 13, ja⟩).erlaubt f = ja ∧ (Hundeinsatz.verdaechtiger ja ⟨true, true, 12, ja⟩).erlaubt f = nein ∧ (Hundeinsatz.verdaechtiger nein ⟨true, true, 13, ja⟩).erlaubt f = nein ∧
    (Hundeinsatz.geisteskrank ja ja ja).erlaubt f = ja ∧ (Hundeinsatz.geisteskrank ja ja nein).erlaubt f = nein ∧ (Hundeinsatz.geisteskrank ja nein ja).erlaubt f = nein ∧ (Hundeinsatz.geisteskrank nein ja ja).erlaubt f = nein ∧
    Hundeinsatz.andererGrund.erlaubt e = nein ∧ (Hundeinsatz.notwehr ja).erlaubt { e with mildere := ⟨nein, nein⟩ } = nein := by
  decide

/-- Befund: Die Einheit braucht eine vollständige Weisung der Behörde. Nur bei Gefahr im Verzug entscheidet der Kommandant selbst. -/
theorem waffgg_einheit :
    let w : Weisung := ⟨true, true, true, true⟩
    Formation.geschlosseneEinheit ⟨true, true, true⟩ = true ∧ Formation.geschlosseneEinheit ⟨true, false, true⟩ = false ∧ Formation.geschlosseneEinheit ⟨false, true, true⟩ = false ∧ Formation.geschlosseneEinheit ⟨true, true, false⟩ = false ∧
    richtigEntschieden (some w) nein nein false = ja ∧ richtigEntschieden (some { w with bestimmtWaffenart := false }) nein nein false = nein ∧ richtigEntschieden (some { w with ausdruecklich := false }) nein nein false = nein ∧
    richtigEntschieden (some { w with kommandantVorherAngehoert := false }) nein nein false = nein ∧ richtigEntschieden (some { w with vomBehoerdenleiter := false }) nein nein false = nein ∧
    richtigEntschieden none ja ja true = ja ∧ richtigEntschieden none ja nein true = nein ∧ richtigEntschieden none nein ja true = nein ∧ richtigEntschieden none ja ja false = nein := by
  decide

/-- Zuerst muss alles andere gescheitert sein, außer bei Gefahr im Verzug. -/
theorem waffgg_einheit_erst_warnen :
    darfAngeordnetWerden ja nein = ja ∧ darfAngeordnetWerden nein nein = nein ∧ darfAngeordnetWerden nein ja = ja ∧ darfAngeordnetWerden offen nein = offen := by
  decide

/-- In Notwehr darf sich jeder Polizist der Einheit auch ohne Weisung verteidigen, sonst nicht. -/
theorem waffgg_einheit_notwehr :
    einzelnerDarf nein ja = ja ∧ einzelnerDarf nein nein = nein ∧ einzelnerDarf ja nein = ja := by
  decide

end AustrianLawLean.WaffGG.HundUndEinheit
