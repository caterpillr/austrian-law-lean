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
  zwischen 366 Tagen und einem Jahr zuzüglich der je Kalenderjahr höchstens 91 Tage bleibt das Ergebnis offen.

## Lesarten

* 13 Wochen sind 91 Kalendertage; gezählt werden die Kalendertage der Zuteilung je Kalenderjahr (Eingabe `tageJeKalenderjahr`).
* Die Grenze des Abs 2 gilt je Kalenderjahr; mehrere Zuteilungen desselben Jahres sind vom Aufrufer zusammenzurechnen (ob sie
  zusammenzählen, sagt der Text nicht eigens). Die ‚Dauer von einem Jahr‘ misst die Summe der Einträge.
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
  /-- § 10a ist nach § 72a Abs 3 (Verwaltungspraktikum), § 30a Abs 4 (Mandat) oder § 23e Abs 3 (Nachtarbeit) nicht
  anzuwenden. -/
  ausgenommen : Bool
  /-- Kalendertage der Zuteilung, je Kalenderjahr ein Eintrag (bei Jahreswechsel mehrere). -/
  tageJeKalenderjahr : List Nat
  /-- § 10a Abs 3: der Dienstbetrieb kann anders nicht aufrechterhalten werden. -/
  betriebNotwendig : Wertung

/-- § 10a Abs 2 und 3 ohne Zustimmung: in jedem Kalenderjahr bis 91 Tage ja; sonst nur, wenn der Betrieb es verlangt und die ganze
    Zuteilung (Summe) höchstens ein Jahr dauert; darüber offen, solange der Teil über die je Kalenderjahr höchstens 91 Tage ein Jahr nicht
    übersteigt (Lesart: nur dieser Teil wird gemessen). -/
def dauerZulaessig (z : Zuteilung) : Wertung :=
  if z.zustimmung = true ∨ z.tageJeKalenderjahr.all (· ≤ 91) = true then .ja
  else if z.tageJeKalenderjahr.sum ≤ 365 then z.betriebNotwendig
  else if z.tageJeKalenderjahr.sum ≤ 365 + (z.tageJeKalenderjahr.map (min · 91)).sum then z.betriebNotwendig.und .offen
  else .nein

/-- § 10a Abs 2 bis 4: ist die Zuteilung zulässig? `none`: Zuweisung zur Ausbildung, die nicht als Dienstzuteilung gilt, § 10a ist
    ausgenommen, Stichtag vor dem 1. März 1994 oder mehr als 366 Tage in einem Kalenderjahr.
    @key 10000420/p10a/abs2
    @key 10000420/p10a/abs3
    @key 10000420/p10a/abs4
    @nicht-modelliert 10000420/p10a/abs1: Begriff der Dienstzuteilung; die Zuweisung mit Aufgaben ist vorausgesetzt
    @nicht-modelliert 10000420/p10a/abs1a: Zuteilung an andere Rechtsträger in Krisenfällen mit Zustimmung; eigener Tatbestand -/
def zulaessig (z : Zuteilung) : Option Wertung :=
  if z.zurAusbildung = true ∨ z.ausgenommen = true ∨ Datum.lt z.stichtag ⟨1994, 3, 1⟩ = true ∨
      z.tageJeKalenderjahr.any (366 < ·) = true then none
  else some (z.dienstlicheGruende.und (dauerZulaessig z))

/-- Ein Muster: aus dienstlichen Gründen, ohne Zustimmung, 91 Tage. -/
def muster : Zuteilung :=
  { stichtag := ⟨2026, 12, 28⟩, zurAusbildung := false, dienstlicheGruende := .ja, zustimmung := false, ausgenommen := false,
    tageJeKalenderjahr := [91], betriebNotwendig := .nein }

/-- § 10a: 91 Tage ohne Zustimmung zulässig, 92 nur bei betrieblicher Notwendigkeit; 90 und 90 Tage in zwei Jahren zulässig, 365 und 60
    nicht ohne weiteres; mit Zustimmung auch 200 Tage. -/
theorem zulaessig_ohne_zustimmung_beispiele :
    zulaessig muster = some .ja ∧
    zulaessig { muster with tageJeKalenderjahr := [92] } = some .nein ∧
    zulaessig { muster with tageJeKalenderjahr := [92], betriebNotwendig := .ja } = some .ja ∧
    zulaessig { muster with tageJeKalenderjahr := [90, 90] } = some .ja ∧
    zulaessig { muster with tageJeKalenderjahr := [365, 60] } = some .nein ∧
    zulaessig { muster with tageJeKalenderjahr := [200], zustimmung := true } = some .ja ∧
    zulaessig { muster with dienstlicheGruende := .nein, zustimmung := true } = some .nein ∧
    zulaessig { muster with tageJeKalenderjahr := [300, 65], betriebNotwendig := .ja } = some .ja ∧
    zulaessig { muster with tageJeKalenderjahr := [300, 66], betriebNotwendig := .ja } = some .offen ∧
    zulaessig { muster with tageJeKalenderjahr := [300, 157], betriebNotwendig := .ja } = some .offen ∧
    zulaessig { muster with tageJeKalenderjahr := [365, 92], betriebNotwendig := .ja } = some .offen ∧
    zulaessig { muster with tageJeKalenderjahr := [366, 181], betriebNotwendig := .ja } = some .offen ∧
    zulaessig { muster with tageJeKalenderjahr := [366, 182], betriebNotwendig := .ja } = some .nein ∧
    zulaessig { muster with tageJeKalenderjahr := [367] } = none ∧
    zulaessig { muster with zurAusbildung := true } = none ∧ zulaessig { muster with ausgenommen := true } = none ∧
    zulaessig { muster with stichtag := ⟨1994, 2, 28⟩ } = none ∧ zulaessig { muster with stichtag := ⟨1994, 3, 1⟩ } = some .ja := by
  decide

/-- § 10a Abs 2 Satz 1: Ohne dienstliche Gründe ist keine Zuteilung zulässig, auch nicht mit Zustimmung. -/
theorem ohne_gruende_nie (z : Zuteilung) (w : Wertung) (h : zulaessig z = some w) (hg : z.dienstlicheGruende = .nein) :
    w = .nein := by
  unfold zulaessig at h
  split at h
  · simp at h
  · rw [hg] at h; simpa [Wertung.und] using h.symm

example : (Wertung.nein : Wertung) = .nein :=
  ohne_gruende_nie { muster with dienstlicheGruende := .nein } .nein (by decide) rfl

/-- § 10a Abs 2 Satz 2: Mit Zustimmung entscheiden nur noch die dienstlichen Gründe, für jede Dauer. -/
theorem mit_zustimmung (z : Zuteilung) (w : Wertung) (h : zulaessig z = some w) (hz : z.zustimmung = true) :
    w = z.dienstlicheGruende := by
  unfold zulaessig at h
  split at h
  · simp at h
  · have hd : dauerZulaessig z = .ja := by simp [dauerZulaessig, hz]
    rw [hd] at h
    cases hg : z.dienstlicheGruende <;> rw [hg] at h <;> simpa [Wertung.und] using h.symm

example : (Wertung.ja : Wertung) = .ja :=
  mit_zustimmung { muster with zustimmung := true, tageJeKalenderjahr := [365, 365] } .ja (by decide) rfl

end AustrianLawLean.OoeLVBG.Zuteilung
