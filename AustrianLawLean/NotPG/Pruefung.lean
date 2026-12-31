import AustrianLawLean.RAPG.Pruefung

/-!
# Notariatsprüfungsgesetz: zwei Teilprüfungen, Termine, Verhinderung, Abstimmung und Wiederholung (§§ 2, 6, 9, 10, 16, 18, 19, 23 bis 25 NPG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 10002803, CC BY 4.0. Dokumentnummern: § 2 `NOR12036322`, § 6 `NOR40095108`, § 9 `NOR12034192`, § 10 `NOR40280245`, § 16 `NOR40221887`, § 18 `NOR40280246`, § 19 `NOR40280247`, § 23 `NOR12034206`, § 24 `NOR12034207`, § 25 `NOR12034208`, § 29 `NOR40280248`.
Gelesene frühere Fassungen: § 2 `NOR12034185` (bis 31. 10. 1993), § 10 `NOR12034193`, § 18 `NOR12034201`, § 19 `NOR12034202` (je bis 31. 7. 2026).

## Geltungsbeginn

* **§ 2 Abs 1.** Die zweite Teilprüfung braucht seit 1. 11. 1993 ein weiteres Jahr als Notariatskandidat. Davor waren es eineinhalb Jahre Verwendung, davon eines als Kandidat: `none`.
* **§ 10 Abs 3 und 4** (Verhinderung, Sperre, Abbruch) gibt es erst für Anträge auf Zulassung nach dem 31. Juli 2026 (§ 29 Abs 2); davor regelte § 10 sie nicht (`nichtGeregelt`).
* **Ältere Studien (Art XVII § 6 BGBl. I Nr. 111/2007).** § 7 NPG in der heutigen Fassung ist erst auf Studien anzuwenden, die nach dem 31. August 2009 begonnen werden; das Feld `studium` setzt ein solches voraus, die frühere Fassung ist nicht gelesen.
* **§§ 18 und 19.** Die Zahlen (vier Wochen, höchstens zwei, zwei Wochen) sind durch die Fassung vom 1. August 2026 nicht geändert.

## Rechtsprechung

Abgefragt am 29. 12. 2026: `judikatur "NPG"` (VwGH 6, LVwG 1 Treffer). VwGH 30. 6. 2015, Ro 2015/03/0016 (ECLI:AT:VWGH:2015:RO2015030016.J02 bis J06), betrifft die Übergangsvorschriften für die Prüfungsgegenstände der Ergänzungsprüfung; 17. 12. 2009, 2009/06/0062, sagt, dass eine Teilprüfung allein nicht die Notariatsprüfung ist. Keiner der Treffer entscheidet eine der unten genannten Lesarten.

## Befunde

* Anders als bei der Rechtsanwaltsprüfung nennt § 18 eine Höchstfrist: die mündliche Prüfung findet innerhalb von vier Wochen nach der schriftlichen statt (nach einer Verhinderung gilt § 10 Abs 3; dann `offen`). Zehn Tage nach der schriftlichen ist der Termin hier zulässig, beim Rechtsanwalt nicht (`zehn_tage_gegensatz`).
* Gegen beide Notare kann das Gesamtergebnis nicht ‚bestanden‘ lauten, auch wenn die Stimme des Vorsitzes den Gleichstand entschiede (`gegen_beide_notare_nie`).
* Die erste Teilprüfung darf einmal, die zweite zweimal wiederholt werden (`zwei_oder_drei_antritte`).

## Annahmen und Lesarten

* Die ‚weitere praktische Verwendung‘ für die zweite Teilprüfung ist eine eigene Eingabe neben der für die erste; ob sie nach dem Bestehen liegen muss, sagt der Text nicht.
* ‚Innerhalb einer Frist von vier Wochen‘: bis zum 28. Tag; fällt er auf einen freien Tag, ist der nächste Werktag offen. Der Tag der schriftlichen Prüfung selbst ist nicht ‚nach‘ ihr.
* Die Fristbausteine für §§ 9 und 19 sind die des Rechtsanwaltsprüfungsgesetzes (`RAPG.Pruefung.mindestensVorher`).

## Nicht modelliert

* § 1, §§ 3 bis 5, § 6 Abs 1, §§ 7 und 8, § 9 im Übrigen, § 10 Abs 1 und 2, §§ 11 bis 15, § 16 Abs 1, § 17, § 18 Abs 1 Satz 2 (Dauer), Abs 2 und 3, § 19 Satz 2, § 20 (Prüfungsbereiche, Katalog), §§ 22, 26 bis 28.
* Art III Abs 3 bis 7 (Übergang 1988) und die Anrechnung anderer Prüfungen (Modul `ABAG.Anrechnung`), auch § 13 Abs 2 ABAG (einheitliche Prüfung für Lehrbefugte als Ausnahme von §§ 2 und 25).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6, 9, 10, 16, 18, 19, 23 bis 25 NPG (Teilprüfungen der Notariatsprüfung, Termine, Verhinderung, Abstimmung, Wiederholung) | `zehn_tage_gegensatz`, `gegen_beide_notare_nie`, `zwei_oder_drei_antritte`

namespace AustrianLawLean.NotPG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.RAPG.Pruefung (Folge Ergebnis Antritt)

/-! ## Zulassung (§§ 2, 6 NPG) -/

/-- Die Voraussetzungen der beiden Teilprüfungen. -/
structure Kandidat where
  /-- Studium des österreichischen Rechts abgeschlossen (§ 7). -/
  studium : Bool
  /-- Teilnahme an den verbindlichen Ausbildungsveranstaltungen (§ 2 Abs 2). -/
  ausbildungsveranstaltungen : Bool
  /-- Monate als Notariatskandidat für die erste Teilprüfung. -/
  monateKandidat : Nat
  /-- Erste Teilprüfung bestanden. -/
  ersteBestanden : Bool
  /-- Weitere Monate als Notariatskandidat für die zweite Teilprüfung. -/
  weitereMonate : Nat
  deriving Repr

/-- § 2 Abs 1 Satz 3 und Abs 2: ein Jahr und sechs Monate Verwendung (notwendige Bedingungen). -/
def ersteTeilErfuellt (k : Kandidat) : Bool :=
  k.studium && k.ausbildungsveranstaltungen && decide (18 ≤ k.monateKandidat)

/-- § 2 Abs 1 Satz 4: nach bestandener erster Teilprüfung und einem weiteren Jahr. `none` für Anträge vor dem 1. 11. 1993 (frühere
    Fassung). -/
def zweiteTeilErfuellt (stichtag : Datum) (k : Kandidat) : Option Bool :=
  if Datum.lt stichtag ⟨1993, 11, 1⟩ then none
  else some (k.studium && k.ausbildungsveranstaltungen && k.ersteBestanden && decide (12 ≤ k.weitereMonate))

/-- § 6 Abs 2: frühestens sechs Monate vor Erfüllung der zeitlichen Voraussetzungen, für jede Teilprüfung. -/
def antragFruehGenug (antrag erfuellung : Datum) : Wertung := RAPG.Pruefung.antragFruehGenug antrag erfuellung

/-- Ohne bestandene erste Teilprüfung gibt es keine zweite. -/
theorem zweite_braucht_erste (a : Datum) (k : Kandidat) (h : k.ersteBestanden = false)
    (ha : Datum.lt a ⟨1993, 11, 1⟩ = false) : zweiteTeilErfuellt a k = some false := by
  simp [zweiteTeilErfuellt, ha, h]

example : zweiteTeilErfuellt ⟨2027, 1, 1⟩ ⟨true, true, 40, false, 24⟩ = some false :=
  zweite_braucht_erste _ _ rfl (by decide)
example : ersteTeilErfuellt ⟨true, true, 18, false, 0⟩ = true ∧ ersteTeilErfuellt ⟨true, true, 17, false, 0⟩ = false ∧
    ersteTeilErfuellt ⟨true, false, 18, false, 0⟩ = false ∧ ersteTeilErfuellt ⟨false, true, 18, false, 0⟩ = false := by decide
example : zweiteTeilErfuellt ⟨2027, 1, 1⟩ ⟨true, true, 18, true, 12⟩ = some true ∧
    zweiteTeilErfuellt ⟨2027, 1, 1⟩ ⟨true, true, 18, true, 11⟩ = some false ∧
    zweiteTeilErfuellt ⟨1993, 10, 31⟩ ⟨true, true, 18, true, 12⟩ = none ∧
    zweiteTeilErfuellt ⟨1993, 11, 1⟩ ⟨true, true, 18, true, 12⟩ = some true := by decide
example : antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = .nein := by decide

/-! ## Termine (§§ 9, 18, 19 NPG) -/

/-- § 9: Verständigung mindestens vier Wochen vor der schriftlichen Prüfung. -/
def schriftlichRechtzeitigVerstaendigt (verstaendigung termin : Datum) : Wertung :=
  RAPG.Pruefung.mindestensVorher 28 verstaendigung termin

/-- § 19: mindestens zwei Wochen vorher bekanntzugeben. -/
def muendlichRechtzeitigBekanntgegeben (bekanntgabe termin : Datum) : Wertung :=
  RAPG.Pruefung.mindestensVorher 14 bekanntgabe termin

/-- § 18 Abs 1 Satz 1: die mündliche Prüfung findet innerhalb von vier Wochen nach der schriftlichen statt. `neuTerminisiert`: sie wurde
    wegen einer Verhinderung nach § 10 Abs 3 neu angesetzt; dann gilt dessen Zweijahresgrenze (`muendlichNachVerhinderung`), und diese
    Funktion antwortet `offen`. -/
def muendlichInVierWochen (schriftlich muendlich : Datum) (neuTerminisiert : Bool) : Wertung :=
  if neuTerminisiert then .offen
  else if Datum.le muendlich schriftlich then .nein
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage schriftlich 28) muendlich

/-- § 18 Abs 1 Satz 2: höchstens zwei Prüfungswerber gemeinsam. -/
def gemeinsamZulaessig (anzahl : Nat) : Bool := decide (anzahl ≤ 2)

example : schriftlichRechtzeitigVerstaendigt ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧
    schriftlichRechtzeitigVerstaendigt ⟨2027, 3, 3⟩ ⟨2027, 3, 30⟩ = .nein := by decide +kernel
example : muendlichRechtzeitigBekanntgegeben ⟨2027, 3, 16⟩ ⟨2027, 3, 30⟩ = .ja ∧
    muendlichRechtzeitigBekanntgegeben ⟨2027, 3, 17⟩ ⟨2027, 3, 30⟩ = .nein := by decide +kernel
example : muendlichInVierWochen ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ false = .ja ∧ muendlichInVierWochen ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ false = .nein ∧
    muendlichInVierWochen ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ false = .nein ∧ muendlichInVierWochen ⟨2027, 4, 3⟩ ⟨2027, 5, 3⟩ false = .offen ∧
    muendlichInVierWochen ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ true = .offen := by
  decide +kernel
example : gemeinsamZulaessig 2 = true ∧ gemeinsamZulaessig 3 = false := by decide

/-- **Gegensatz zum RAPG:** Zehn Tage nach der schriftlichen Prüfung darf die mündliche Notariatsprüfung stattfinden, die
    Rechtsanwaltsprüfung nicht. -/
theorem zehn_tage_gegensatz :
    muendlichInVierWochen ⟨2027, 3, 1⟩ ⟨2027, 3, 11⟩ false = .ja ∧
      RAPG.Pruefung.muendlicherAbstand ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 11⟩ = .nein := by decide +kernel

/-! ## Verhinderung, Sperre und Abbruch (§ 10 NPG) -/

/-- § 10 Abs 3 Satz 1 und Abs 4 Satz 1: nicht wahrgenommener Termin, Anträge nach dem 31. 7. 2026 (§ 29 Abs 2). Wortgleich mit dem
    Rechtsanwaltsprüfungsgesetz. -/
def nichtWahrgenommen (antrag : Datum) (grund : Wertung) : Folge := RAPG.Pruefung.nichtWahrgenommen antrag grund

/-- § 10 Abs 4 Satz 2: Abbruch einer begonnenen Prüfung. -/
def abbruch (antrag : Datum) (grund : Wertung) : Folge := RAPG.Pruefung.abbruch antrag grund

/-- § 10 Abs 3 Satz 3: die mündliche nach einer Verhinderung bis längstens zwei Jahre nach dem letzten schriftlichen Termin. -/
def muendlichNachVerhinderung (antrag letzteSchriftliche muendlich : Datum) : Option Wertung :=
  RAPG.Pruefung.muendlichNachVerhinderung antrag letzteSchriftliche muendlich

/-- § 10 Abs 4 Satz 1: neuer Antritt frühestens sechs Monate nach dem unbesucht gebliebenen Termin. -/
def antrittNachSperre (antrag termin antritt : Datum) : Option Wertung := RAPG.Pruefung.antrittNachSperre antrag termin antritt

example : nichtWahrgenommen ⟨2026, 7, 31⟩ .nein = .nichtGeregelt ∧ nichtWahrgenommen ⟨2026, 8, 1⟩ .nein = .sechsMonateSperre ∧
    abbruch ⟨2026, 8, 1⟩ .nein = .nichtBestanden ∧ antrittNachSperre ⟨2026, 8, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .ja ∧
    muendlichNachVerhinderung ⟨2026, 8, 1⟩ ⟨2027, 4, 2⟩ ⟨2029, 4, 4⟩ = some .nein := by decide +kernel

/-! ## Abstimmung und Ergebnis (§§ 23, 24 NPG) -/

/-- § 23 entspricht § 23 RAPG bis auf das Wort ‚überdies‘. -/
def ergebnis (bestanden : Bool) (betraechtlich aussergewoehnlich : Wertung) : Ergebnis :=
  RAPG.Pruefung.ergebnis bestanden betraechtlich aussergewoehnlich

example : ergebnis true .nein .ja = .ausgezeichnet ∧ ergebnis false .ja .ja = .nichtBestanden := by decide

/-- Die vier Stimmen des Senats (§ 11): Vorsitz, ein weiterer Richter, zwei Notare. `true` heißt ‚bestanden‘. -/
structure Stimmen where
  /-- Vorsitz (Präses oder Stellvertreter). -/
  vorsitz : Bool
  /-- Weiterer Richter. -/
  richter : Bool
  /-- Erster Notar. -/
  notar1 : Bool
  /-- Zweiter Notar. -/
  notar2 : Bool
  deriving Repr

/-- Die Zahl der Stimmen für ‚bestanden‘. -/
def Stimmen.ja (s : Stimmen) : Nat :=
  s.vorsitz.toNat + s.richter.toNat + s.notar1.toNat + s.notar2.toNat

/-- § 24: Mehrheit, bei Gleichstand der Vorsitz; gegen beide Notare nie ‚bestanden‘ (Gesamtergebnis). -/
def senatBesteht (s : Stimmen) : Bool :=
  RAPG.Pruefung.senatBesteht s.ja (4 - s.ja) s.vorsitz && (s.notar1 || s.notar2)

/-- Stimmen beide Notare gegen ‚bestanden‘, ist die Prüfung nicht bestanden, wie die Richter auch stimmen. -/
theorem gegen_beide_notare_nie (v r : Bool) : senatBesteht ⟨v, r, false, false⟩ = false := by
  simp [senatBesteht]

/-- Beim Gleichstand zwei zu zwei entscheidet der Vorsitz, außer beide Notare sind dagegen. -/
example : senatBesteht ⟨true, true, false, false⟩ = false := gegen_beide_notare_nie _ _
example : senatBesteht ⟨true, false, true, false⟩ = true ∧ senatBesteht ⟨false, true, true, false⟩ = false ∧
    senatBesteht ⟨false, true, true, true⟩ = true ∧ senatBesteht ⟨true, false, false, true⟩ = true ∧
    RAPG.Pruefung.senatBesteht 2 2 true = true := by decide

/-! ## Wiederholung (§§ 16, 25 NPG) -/

/-- Welche Teilprüfung. -/
inductive Teil where
  /-- Erste Teilprüfung. -/
  | erste
  /-- Zweite Teilprüfung. -/
  | zweite
  deriving DecidableEq, Repr

/-- § 25 Abs 2: die höchste Zahl angerechneter Antritte (erste Teilprüfung eine Wiederholung, zweite zwei). -/
def hoechstzahl : Teil → Nat
  | .erste => 2
  | .zweite => 3

/-- § 16 Abs 2 und § 25 Abs 2: ob noch ein Antritt möglich ist. `none`, wenn ein nach § 10 Abs 3 Satz 3 nicht abgeschlossener
    Antritt angegeben ist, der Antrag aber unter die frühere Fassung fällt. -/
def weitererAntritt (antrag : Datum) (t : Teil) (bisher : List Antritt) : Option Bool :=
  if !RAPG.Pruefung.neueFassung10 antrag && bisher.contains .nichtAbgeschlossen then none
  else some (RAPG.Pruefung.nochEinAntritt (hoechstzahl t) bisher)

/-- Nach zwei beurteilten Antritten ist die erste Teilprüfung ausgeschöpft, die zweite noch nicht. -/
theorem zwei_oder_drei_antritte :
    weitererAntritt ⟨2027, 1, 1⟩ .erste [.beurteilt, .taeuschung] = some false ∧
      weitererAntritt ⟨2027, 1, 1⟩ .zweite [.beurteilt, .taeuschung] = some true ∧
      weitererAntritt ⟨2027, 1, 1⟩ .zweite [.beurteilt, .beurteilt, .beurteilt] = some false ∧
      weitererAntritt ⟨2027, 1, 1⟩ .erste [.beurteilt, .nichtAbgeschlossen] = some true ∧
      weitererAntritt ⟨2023, 1, 1⟩ .erste [.beurteilt, .nichtAbgeschlossen] = none := by decide

/-- § 25 Abs 1: die Wartefrist von drei bis zwölf Monaten, vor deren Ablauf man nicht erneut zu dieser Teilprüfung antreten kann. -/
def wartefristZulaessig (monate : Nat) : Bool := RAPG.Pruefung.wartefristZulaessig monate

/-- § 25 Abs 1: ob nach der Wartefrist wieder angetreten werden kann. -/
def wiederholungNachWartefrist (pruefung : Datum) (monate : Nat) (antritt : Datum) : Wertung :=
  RAPG.Pruefung.nachAblauf (Datum.plusMonate pruefung monate) antritt

example : wartefristZulaessig 3 = true ∧ wartefristZulaessig 13 = false ∧
    wiederholungNachWartefrist ⟨2027, 3, 1⟩ 3 ⟨2027, 5, 31⟩ = .nein ∧
    wiederholungNachWartefrist ⟨2027, 3, 1⟩ 3 ⟨2027, 7, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.NotPG.Pruefung
