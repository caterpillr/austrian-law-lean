import AustrianLawLean.WrPSMG.Bescheinigung

/-!
# Salzburger Pflanzenschutzmittelgesetz 2014: Ausbildungsbescheinigung (§ 6 Abs 4 bis 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Pflanzenschutzmittelgesetz 2014 (Gesetzesnummer `20000878`), § 6 in der Fassung
`LSB40030719` (seit 1. Juli 2026). Die Fassung davor (`LSB40019460`, 1. Juli 2017 bis 30. Juni 2026) hat in den Abs 4 bis 12
denselben Wortlaut; neu ist nur Abs 13 (Behörde).

Zitate (wörtlich):
* **§ 6 Abs 4:** „Die Behörde hat auf Antrag Ausbildungsbescheinigungen auszustellen oder die Gültigkeit bereits ausgestellter
  Ausbildungsbescheinigungen zu verlängern, wenn die Antragsteller/innen zur Verwendung von Pflanzenschutzmitteln fachlich geeignet
  (Abs 5) und zuverlässig (Abs 6) sind.“
* **§ 6 Abs 5:** „Als fachlich geeignet gilt, wer eine der folgenden Ausbildungen und, wenn die Ausbildung bereits mehr als zwei
  Jahre vor dem Zeitpunkt der Antragstellung abgeschlossen wurde, innerhalb der letzten zwei Jahre vor dem Zeitpunkt der
  Antragstellung eine der folgenden Fortbildungen erfolgreich abgeschlossen hat:“
* **§ 6 Abs 6:** „Die erforderliche Zuverlässigkeit ist nicht gegeben, wenn der Antragsteller oder die Antragstellerin innerhalb der
  letzten fünf Jahre vor der Antragstellung auf Erteilung einer Ausbildungsbescheinigung oder auf Verlängerung der Gültigkeit der
  Ausbildungsbescheinigung“ „wegen eines Verbrechens oder Vergehens im Zusammenhang mit Pflanzenschutzmitteln, Chemikalien oder
  sonstigen giftigen Stoffen rechtskräftig gerichtlich verurteilt oder“ „mehr als einmal wegen Übertretungen von
  pflanzenschutzmittel- oder chemikalienrechtlichen Vorschriften rechtskräftig verwaltungsbehördlich bestraft worden ist.“
* **§ 6 Abs 8:** „Die Gültigkeit einer Ausbildungsbescheinigung ist um weitere sechs Jahre zu verlängern, wenn vor Ablauf ihrer
  Gültigkeit darum angesucht wird.“
* **§ 6 Abs 9:** „Die Ausbildungsbescheinigung ist nur in Verbindung mit einem amtlichen Lichtbildausweis gültig“
* **§ 6 Abs 10 Z 1:** „mit Ablauf des Tages, an dem die Gültigkeit der Ausbildungsbescheinigung endet (Abs 9 Z 4) oder“
* **§ 6 Abs 11:** „Die Behörde hat eine Ausbildungsbescheinigung mit Bescheid für ungültig zu erklären und einzuziehen, wenn die
  Voraussetzungen für ihre Erteilung oder für die Verlängerung ihrer Gültigkeit nicht mehr vorliegen oder hervorkommt, dass die
  Voraussetzungen für ihre Erteilung oder für die Verlängerung ihrer Gültigkeit schon anfänglich nicht vorgelegen sind.“
* **§ 6 Abs 12:** „Weist eine derartige Bescheinigung nach den für ihre Ausstellung geltenden Bestimmungen kein Lichtbild des
  Besitzers oder der Besitzerin auf, hat der Besitzer bzw die Besitzerin der Bescheinigung“ „einen gültigen amtlichen
  Lichtbildausweis mit sich zu führen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Beantwortet werden Anträge ab dem 1. Juli 2017 (Beginn der Fassung `LSB40019460`), davor `none`. Die Übergangsregel des § 29 Abs 4
(Anträge bis 25. November 2015) liegt ganz davor.

## Rechtsprechung

Abgefragt im RIS (Titel „Salzburger Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026; Suchworte zu Aufzeichnungen, Bescheinigung und Beschlagnahme bei Lvwg und Vwgh,
31. 12. 2026): keine Entscheidung mit
diesem Gesetz als Fundstelle.

## Lesarten

* **Zwei Jahre (§ 6 Abs 5):** vom Antragstag zurückgerechnet, ohne Verschiebung (bloßer Zeitablauf; Gegenlesart: der vorangehende
  Werktag des zurückgerechneten Tages). Ein Abschluss genau zwei Jahre vor dem Antrag ist nicht „mehr als zwei Jahre“ her; dieselbe
  Rechnung gilt für die Fortbildung „innerhalb der letzten zwei Jahre“.
* **Fünf Jahre (§ 6 Abs 6):** vom Antragstag zurück, gerechnet wie in `StmkPSMG.Bescheinigung.verlaesslich`; der fünfte Jahrestag ist
  `offen`. Maßgeblich ist der Tag der Verurteilung bzw. Bestrafung; der Aufrufer gibt nur rechtskräftige an.
* **„vor Ablauf ihrer Gültigkeit“:** Der letzte Gültigkeitstag zählt noch (Abs 10 Z 1: ungültig erst „mit Ablauf des Tages“).
  Ein Ansuchen danach ist höchstens `offen`: nur soweit das Ende nach § 33 Abs 2 AVG oder Art 5 EuFrÜb auf einen Werktag rückt oder
  im Frühjahr 2020 verlängert war (`Grundlagen.GrundverkehrFrist.antragsfrist`; das Ansuchen ist eine befristete Handlung, anders
  als die Rückrechnung von zwei und fünf Jahren). Gegenlesart: Die Gültigkeit endet nach Abs 10 und nichts rückt.
* **29. Februar:** Beim Zurückrechnen wird er auf den 28. Februar gesetzt (siehe `WrPSMG.Bescheinigung`).

## Befunde

* **Verlängern braucht auch Eignung und Zuverlässigkeit (`sbg_verlaengerung_ohne_fortbildung_nein`):** Abs 8 Satz 2 nennt nur das
  rechtzeitige Ansuchen; Abs 4 verlangt für die Verlängerung zusätzlich die fachliche Eignung. Wer seine Ausbildung vor mehr als zwei
  Jahren abgeschlossen hat, braucht eine Fortbildung aus den letzten zwei Jahren.

## Nicht modelliert

* **§ 6 Abs 5 Z 1 bis 4:** welche Aus- und Fortbildungen zählen; der Abschlusstag einer zählenden ist Eingabe.
* **§ 6 Abs 7:** Beilagen und Erklärung.
* **§ 6 Abs 12 letzter Satz:** die Voraussetzungen der Untersagung bei Bescheinigungen anderer Länder; die Untersagung ist Eingabe.
* **§ 29 Abs 1, 3 und 4:** Übergang 2013 bis 2015.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p6/abs7: Beilagen zum Antrag (Verfahren).
* @nicht-modelliert p6/abs13: Zuständige Behörde.
-/

-- Modultabelle: § 6 Abs 4 bis 12 Sbg. PflSchMG 2014 (Ausbildungsbescheinigung: Eignung, Zuverlässigkeit, Verlängerung, Ungültigkeit) | `sbg_verlaengerung_ohne_fortbildung_nein`

namespace AustrianLawLean.SbgPSMG.Bescheinigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StmkPSMG.Bescheinigung (Vorgeschichte verlaesslich)
open AustrianLawLean.WrPSMG.Bescheinigung (nichtAelterAls)

/-- Ab diesem Antragstag wird geantwortet (1. Juli 2017). -/
def geltungsbeginn : Datum := ⟨2017, 7, 1⟩

/-- Die Tatsachen eines Antrags auf Ausstellung oder Verlängerung. -/
structure Antrag where
  antragstag : Datum
  /-- Tatsache: Abschlusstag der Ausbildung nach Abs 5. -/
  ausbildung : Datum
  /-- Tatsache: Abschlusstag der jüngsten Fortbildung nach Abs 5, sonst `none`. -/
  fortbildung : Option Datum
  /-- Rechtskräftige Verurteilungen und Verwaltungsstrafen nach Abs 6. -/
  vorgeschichte : Vorgeschichte

/-- **Fachlich geeignet** (§ 6 Abs 5): Ausbildung; ist sie älter als zwei Jahre, zusätzlich eine Fortbildung aus den letzten zwei
    Jahren. Ein Abschluss nach dem Antragstag zählt nicht.

@key p6/abs5 -/
def Antrag.geeignet (a : Antrag) : Wertung :=
  if Datum.lt a.antragstag a.ausbildung then .nein
  else
    oder (nichtAelterAls a.ausbildung 2 a.antragstag)
      (match a.fortbildung with
        | none => .nein
        | some f => nichtAelterAls f 2 a.antragstag)

/-- **Zuverlässig** (§ 6 Abs 6), bezogen auf den Antragstag.

@key p6/abs6 -/
def Antrag.zuverlaessig (a : Antrag) : Wertung := verlaesslich a.vorgeschichte a.antragstag

/-- Ob die Behörde erstmals auszustellen hat (§ 6 Abs 4); sonst ist der Antrag abzuweisen.

@key p6/abs4 -/
def Antrag.ausstellen (a : Antrag) : Option Wertung :=
  if Datum.lt a.antragstag geltungsbeginn then none else some (und a.geeignet a.zuverlaessig)

/-- Ob die Behörde eine Bescheinigung mit dem letzten Gültigkeitstag `ablauf` (ausgestellt am `ausgestellt`) um sechs Jahre zu
    verlängern hat (§ 6 Abs 4 und Abs 8 Satz 2).

@key p6/abs8 -/
def Antrag.verlaengern (a : Antrag) (ausgestellt ablauf : Datum) : Option Wertung :=
  if Datum.lt a.antragstag geltungsbeginn then none
  else
    let frist := GrundverkehrFrist.antragsfrist ausgestellt ablauf a.antragstag
    some (und (if Datum.lt ablauf a.antragstag then und frist .offen else frist) (und a.geeignet a.zuverlaessig))

/-- **Gültig am Tag `t`** (§ 6 Abs 10): bis zum Ende des Ablauftags, wenn sie nicht beschädigt oder unkenntlich ist.

@key p6/abs10 -/
def gueltigAm (ablauf t : Datum) (beschaedigt : Bool) : Bool := Datum.le t ablauf && !beschaedigt

/-- Ob eine Bescheinigung beim Verwenden reicht (§ 6 Abs 9 und 12): gültig; die Salzburger nur mit Lichtbildausweis, eine aus
    einem anderen Bundesland braucht ihn, wenn sie selbst kein Lichtbild hat, und reicht nicht, wenn die Behörde die Befugnisse mit
    Bescheid untersagt hat (`untersagt`).

@key p6/abs9
@key p6/abs12 -/
def reicht (salzburger ohneLichtbild gueltig ausweisDabei untersagt : Bool) : Bool :=
  gueltig && (salzburger || !untersagt) && (ausweisDabei || (!salzburger && !ohneLichtbild))

/-- Ob die Bescheinigung für ungültig zu erklären ist (§ 6 Abs 11): Die Voraussetzungen liegen nicht mehr vor oder lagen schon
    anfangs nicht vor.

@key p6/abs11 -/
def fuerUngueltigZuErklaeren (liegenVor lagenAnfaenglichVor : Wertung) : Wertung :=
  oder (nicht liegenVor) (nicht lagenAnfaenglichVor)

/-! ## Sätze und Beispiele -/

/-- Ohne Fortbildung und mit einer Ausbildung, die mehr als zwei Jahre zurückliegt, wird nicht verlängert. -/
theorem sbg_verlaengerung_ohne_fortbildung_nein (a : Antrag) (g h : Datum) (hf : a.fortbildung = none)
    (halt : nichtAelterAls a.ausbildung 2 a.antragstag = .nein) (hg : Datum.lt a.antragstag geltungsbeginn = false) :
    a.verlaengern g h = some .nein := by
  unfold Antrag.verlaengern Antrag.geeignet
  simp only [hg, hf, halt]
  cases (GrundverkehrFrist.antragsfrist g h a.antragstag) <;>
    cases (Datum.lt h a.antragstag) <;>
    cases (if Datum.lt a.antragstag a.ausbildung then true else false) <;>
    cases a.zuverlaessig <;> simp [und, oder]

/-- Muster: Verlängerungsantrag am 1. März 2027, Ausbildung 2021, Fortbildung am 1. März 2025 (genau zwei Jahre). -/
def musterAntrag : Antrag := ⟨⟨2027, 3, 1⟩, ⟨2021, 3, 1⟩, some ⟨2025, 3, 1⟩, ⟨[], []⟩⟩

example : musterAntrag.verlaengern ⟨2021, 4, 1⟩ ⟨2027, 3, 31⟩ = some .ja ∧ musterAntrag.ausstellen = some .ja := by
  decide +kernel

/-- Fortbildung genau zwei Jahre alt: `ja`; einen Tag älter (28. Februar 2025): `nein`. -/
example : musterAntrag.geeignet = .ja ∧ ({ musterAntrag with fortbildung := some ⟨2025, 2, 28⟩ } : Antrag).geeignet = .nein := by decide +kernel

/-- Ausbildung vom 1. März 2025 reicht ohne Fortbildung; die von 2021 nicht. -/
example : ({ musterAntrag with ausbildung := ⟨2025, 3, 1⟩, fortbildung := none } : Antrag).ausstellen = some .ja ∧
    ({ musterAntrag with fortbildung := none } : Antrag).verlaengern ⟨2021, 4, 1⟩ ⟨2027, 3, 31⟩ = some .nein := by
  decide +kernel

/-- Ablauf am Samstag, 27. Februar 2027: am Montag, 1. März, `offen`, am Dienstag `nein`. -/
example : musterAntrag.verlaengern ⟨2021, 2, 1⟩ ⟨2027, 2, 27⟩ = some .offen ∧
    ({ musterAntrag with antragstag := ⟨2027, 3, 2⟩, ausbildung := ⟨2027, 1, 4⟩ } : Antrag).verlaengern
      ⟨2021, 2, 1⟩ ⟨2027, 2, 27⟩ = some .nein := by decide +kernel

/-- Verlängern nach Ablauf: nein; am Ablauftag: ja. -/
example : musterAntrag.verlaengern ⟨2021, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    musterAntrag.verlaengern ⟨2021, 2, 1⟩ ⟨2027, 2, 25⟩ = some .nein := by decide +kernel

/-- Zwei rechtskräftige Strafen in fünf Jahren: nicht zuverlässig. -/
example : ({ musterAntrag with vorgeschichte := ⟨[], [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩]⟩ } : Antrag).ausstellen = some .nein := by
  decide +kernel

/-- Vor dem 1. Juli 2017 keine Antwort. -/
example : ({ musterAntrag with antragstag := ⟨2017, 6, 30⟩ } : Antrag).ausstellen = none := by decide +kernel

/-- Gültigkeit: am Ablauftag gültig, am Tag danach nicht. -/
example : gueltigAm ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ false = true ∧ gueltigAm ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ false = false ∧
    gueltigAm ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ true = false := by decide

/-- Die Salzburger Bescheinigung gilt nur mit Ausweis; eine aus einem anderen Land mit Lichtbild auch ohne. -/
example : reicht true false true false false = false ∧ reicht true false true true false = true ∧
    reicht false false true false false = true ∧ reicht false true true false false = false ∧
    reicht false true true true false = true ∧ reicht true false false true false = false ∧
    reicht false false true true true = false := by decide

example : fuerUngueltigZuErklaeren .ja .nein = .ja ∧ fuerUngueltigZuErklaeren .ja .ja = .nein ∧
    fuerUngueltigZuErklaeren .offen .ja = .offen := by decide

end AustrianLawLean.SbgPSMG.Bescheinigung
