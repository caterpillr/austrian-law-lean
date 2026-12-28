import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Dienstzuteilung (§ 10a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 10a (`LOO40021138`, seit 25. 4. 2020), Abruf vom 28. Dezember 2026.
Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 10a Abs 2**: „Eine Dienstzuteilung ist nur aus dienstlichen Gründen zulässig. Sie darf ohne schriftliche Zustimmung des
  Vertragsbediensteten im Kalenderjahr 13 Wochen nicht überschreiten.“
* **§ 10a Abs 3**: „Eine darüber hinausgehende Dienstzuteilung ist bis zur Dauer von einem Jahr jedoch auch ohne Zustimmung des
  Vertragsbediensteten zulässig, wenn der Dienstbetrieb auf andere Weise nicht aufrechterhalten werden kann.“
* **§ 10a Abs 4**: „Nicht als Dienstzuteilung oder Versetzung gilt die Zuweisung zu einer anderen Dienststelle zum Zweck der Ausbildung.“

## Geltungsbeginn

Die Abs 2 bis 4 sind mit der Vorfassung (1. 3. 1994 bis 24. 4. 2020, `LOO12005926`) wortgleich; Abs 1a kam 2020 dazu und ist
nicht modelliert. `zulaessig` gibt vor dem 1. März 1994 `none`.

## Rechtsprechung

Abgefragt am 28. 12. 2026 im RIS nach der Norm (Justiz, VwGH, LVwG) zu § 10a: je 0 Treffer. Nach Wortlaut in den Entscheidungstexten wurde nicht gesucht.

## Befunde

* **Zwei Stufen.** Ohne Zustimmung sind 91 Tage im Kalenderjahr ohne weitere Voraussetzung möglich, mehr nur, wenn der Dienstbetrieb
  anders nicht aufrechtzuerhalten ist (`zulaessig_ohne_zustimmung_beispiele`).
* **Offene Grenze.** Ob die „Dauer von einem Jahr“ die ganze Zuteilung oder nur den Teil über 13 Wochen misst, sagt der Text nicht;
  zwischen 366 und 456 Tagen bleibt das Ergebnis offen.

## Lesarten

* 13 Wochen sind 91 Kalendertage; gezählt werden die Kalendertage der Zuteilung im Kalenderjahr (Eingabe `tageImJahr`).
* Ein Jahr sind 365 Tage; ein Schaltjahr im Zeitraum ist nicht berücksichtigt.
* Die schriftliche Zustimmung hebt nur die Grenzen der Abs 2 und 3 auf, nicht das Erfordernis der dienstlichen Gründe.

## Nicht modelliert

* § 2 (ausgenommene Gruppen wie Lehrlinge, Kollektivvertragsbedienstete): vorausgesetzt ist eine Person, für die das Gesetz gilt.

* § 10 (Versetzung: dienstliches Interesse und Übersiedlungsfrist ohne Zahl), § 10a Abs 1a (Zuteilung in Krisenfällen an andere
  Rechtsträger), § 10b (Hauptdienststelle), § 12 (Entsendung).
-/

-- Modultabelle: § 10a OÖ LVBG, Dienstzuteilung: 13 Wochen und ein Jahr | `zulaessig_ohne_zustimmung_beispiele`

namespace AustrianLawLean.OoeLVBG.Zuteilung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die Angaben zu einer Dienstzuteilung. -/
structure Zuteilung where
  /-- Der Tag, an dem die Zuteilung beurteilt wird. -/
  stichtag : Datum
  /-- § 10a Abs 4: Zuweisung zum Zweck der Ausbildung. -/
  zurAusbildung : Bool
  /-- § 10a Abs 2 Satz 1: dienstliche Gründe. -/
  dienstlicheGruende : Wertung
  /-- § 10a Abs 2 Satz 2: schriftliche Zustimmung. -/
  zustimmung : Bool
  /-- Kalendertage der Zuteilung im Kalenderjahr. -/
  tageImJahr : Nat
  /-- Kalendertage der ganzen Zuteilung (auch über den Jahreswechsel). -/
  tageGesamt : Nat
  /-- § 10a Abs 3: der Dienstbetrieb kann anders nicht aufrechterhalten werden. -/
  betriebNotwendig : Wertung

/-- § 10a Abs 2 und 3 ohne Zustimmung: bis 91 Tage im Kalenderjahr ja; darüber nur, wenn der Betrieb es verlangt und die ganze
    Zuteilung höchstens ein Jahr dauert; zwischen 366 und 456 Tagen offen (Lesart: nur der Teil über 13 Wochen wird gemessen). -/
def dauerZulaessig (z : Zuteilung) : Wertung :=
  if z.zustimmung = true ∨ z.tageImJahr ≤ 91 then .ja
  else if z.tageGesamt ≤ 365 then z.betriebNotwendig
  else if z.tageGesamt ≤ 456 then z.betriebNotwendig.und .offen
  else .nein

/-- § 10a Abs 2 bis 4: ist die Zuteilung zulässig? `none`: Zuweisung zur Ausbildung, die nicht als Dienstzuteilung gilt, oder Stichtag vor dem
    1. März 1994.
    @key 10000420/p10a/abs2
    @key 10000420/p10a/abs3
    @key 10000420/p10a/abs4
    @nicht-modelliert 10000420/p10a/abs1: Begriff der Dienstzuteilung; die Zuweisung mit Aufgaben ist vorausgesetzt
    @nicht-modelliert 10000420/p10a/abs1a: Zuteilung an andere Rechtsträger in Krisenfällen mit Zustimmung; eigener Tatbestand -/
def zulaessig (z : Zuteilung) : Option Wertung :=
  if z.zurAusbildung = true ∨ Datum.lt z.stichtag ⟨1994, 3, 1⟩ = true then none
  else some (z.dienstlicheGruende.und (dauerZulaessig z))

/-- Ein Muster: aus dienstlichen Gründen, ohne Zustimmung, 91 Tage. -/
def muster : Zuteilung :=
  { stichtag := ⟨2026, 12, 28⟩, zurAusbildung := false, dienstlicheGruende := .ja, zustimmung := false, tageImJahr := 91, tageGesamt := 91,
    betriebNotwendig := .nein }

/-- § 10a: 91 Tage ohne Zustimmung zulässig, 92 nur bei betrieblicher Notwendigkeit; mit Zustimmung auch 200 Tage; die Zuweisung zur
    Ausbildung ist keine Dienstzuteilung. -/
theorem zulaessig_ohne_zustimmung_beispiele :
    zulaessig muster = some .ja ∧
    zulaessig { muster with tageImJahr := 92, tageGesamt := 92 } = some .nein ∧
    zulaessig { muster with tageImJahr := 92, tageGesamt := 92, betriebNotwendig := .ja } = some .ja ∧
    zulaessig { muster with tageImJahr := 200, tageGesamt := 200, zustimmung := true } = some .ja ∧
    zulaessig { muster with dienstlicheGruende := .nein, zustimmung := true } = some .nein ∧
    zulaessig { muster with tageImJahr := 300, tageGesamt := 365, betriebNotwendig := .ja } = some .ja ∧
    zulaessig { muster with tageImJahr := 300, tageGesamt := 366, betriebNotwendig := .ja } = some .offen ∧
    zulaessig { muster with tageImJahr := 300, tageGesamt := 457, betriebNotwendig := .ja } = some .nein ∧
    zulaessig { muster with zurAusbildung := true } = none ∧
    zulaessig { muster with stichtag := ⟨1994, 2, 28⟩ } = none ∧ zulaessig { muster with stichtag := ⟨1994, 3, 1⟩ } = some .ja := by
  decide

/-- § 10a Abs 2 Satz 1: Ohne dienstliche Gründe ist keine Zuteilung zulässig, auch nicht mit Zustimmung. -/
theorem ohne_gruende_nie (z : Zuteilung) (ha : z.zurAusbildung = false) (hs : Datum.lt z.stichtag ⟨1994, 3, 1⟩ = false)
    (h : z.dienstlicheGruende = .nein) : zulaessig z = some .nein := by
  cases z; simp_all [zulaessig, Wertung.und]

example : zulaessig { muster with dienstlicheGruende := .nein, tageImJahr := 10 } = some .nein :=
  ohne_gruende_nie _ rfl (by decide) rfl

/-- § 10a Abs 2 Satz 2: Mit Zustimmung entscheiden nur noch die dienstlichen Gründe, für jede Dauer. -/
theorem mit_zustimmung (z : Zuteilung) (ha : z.zurAusbildung = false) (hs : Datum.lt z.stichtag ⟨1994, 3, 1⟩ = false)
    (h : z.zustimmung = true) : zulaessig z = some z.dienstlicheGruende := by
  cases z with
  | mk s a g zu t tg b => cases g <;> simp_all [zulaessig, dauerZulaessig, Wertung.und]

example : zulaessig { muster with zustimmung := true, tageImJahr := 365, tageGesamt := 900 } = some .ja :=
  mit_zustimmung _ rfl (by decide) rfl

end AustrianLawLean.OoeLVBG.Zuteilung
