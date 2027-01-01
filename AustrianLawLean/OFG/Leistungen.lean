import AustrianLawLean.KOVG.Rente

/-!
# Ausweis und Opferrente nach dem Opferfürsorgegesetz: §§ 4 und 11 Abs 2 OFG 1947

Fassung: RIS, geltende Fassung am 14. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 4 (`NOR40136925`, seit 1. 4. 2012), § 11 (`NOR40170130`, seit 1. 7. 2015). Quelle aller Zitate: Rechtsinformationssystem
des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 4 Abs 1 OFG:** „Wird dem Antrag (§ 3) auf Anerkennung der Anspruchsberechtigung nach § 1 Abs. 1, Abs. 2 lit. c oder
  Abs. 3 lit. a oder b stattgegeben, so hat das Bundesamt für Soziales und Behindertenwesen eine „Amtsbescheinigung“
  auszustellen […]“
* **§ 4 Abs 3 OFG:** „Wird dem Antrag (§ 3) auf Anerkennung der Anspruchsberechtigung nach § 1 Abs. 2 oder Abs. 3 lit. c
  oder d stattgegeben, so hat das Bundesamt für Soziales und Behindertenwesen einen „Opferausweis“ auszustellen […]“
* **§ 4 Abs 5 OFG:** „Opfern der politischen Verfolgung, die den Voraussetzungen des § 1 Abs. 2 entsprechen, ist an Stelle
  eines Opferausweises eine Amtsbescheinigung nach § 1 Abs. 1 lit. d beziehungsweise e auszustellen, wenn im Zuge der
  Verfolgung eine Schädigung im Ausmaße der Bestimmungen des § 1 Abs. 1 lit. d beziehungsweise e erfolgte.“
* **§ 11 Abs 2 OFG:** „Opferrente gebührt Opfern, die Inhaber einer Amtsbescheinigung sind; sie ist in der Höhe der für
  Beschädigte nach den Bestimmungen des Kriegsopferversorgungsgesetzes 1957 in Betracht kommenden Grundrenten zu bemessen.
  Hat der Inhaber einer Amtsbescheinigung das 75. Lebensjahr vollendet, so wird zu seinen Gunsten vermutet, daß die
  verfolgungsbedingte Minderung der Erwerbsfähigkeit 30 vH beträgt.“

## Rechtsprechung

Zu § 4 und § 11 Abs 2 OFG liegt in der Abfrage `OFG §11` (VwGH, 101 Treffer, nur die ersten zehn gesichtet) kein Rechtssatz
vor, der die Auswahl des Ausweises oder die Vermutung auslegt; der Treffer VwGH 2009/09/0026 betrifft § 1 Abs 3 lit b
und § 11 Abs 6 OFG und wird hier nicht verwendet. Die Kausalität der Gesundheitsschädigung steht in
`OFG/Anspruch.lean` (VwGH 2009/09/0062).

## Befunde

* **Der Ausweis folgt dem Buchstaben (`ausweis_nach_buchstabe`):** Kampfopfer nach § 1 Abs 1 und Verfolgte nach § 1 Abs 2
  lit c erhalten eine Amtsbescheinigung, die übrigen Verfolgten einen Opferausweis. Nur die Schädigung im Ausmaß der lit d
  oder e (§ 4 Abs 5) bringt Verfolgte zur Amtsbescheinigung. Die Amtsbescheinigung ist das Stärkere: Sie bringt die
  Opferrente (§ 11 Abs 2) mit sich, der Opferausweis nur eine Empfehlung (§ 4 Abs 4).
* **Die Vermutung wirkt ab dem 75. Geburtstag, nur zugunsten (`vermutung_mindestens_30`, am Beispiel `vermutung_ab_75`):**
  Ab Vollendung des 75. Lebensjahres gilt im Modell eine Minderung von mindestens 30 vH. Mit 74 Jahren wird nichts vermutet, 10 vH liegen unter der Schwelle von
  20 vH für die Grundrente; mit 75 Jahren erreicht die Vermutung 30 vH und damit die Grundrente zu 20 Prozent.
* **Die Vermutung kann nicht senken (`vermutetMde_mindestens`):** Der Wert nach der Vermutung ist nie niedriger als der
  festgestellte Wert. Das folgt aus der Lesart „zu seinen Gunsten“; siehe Annahme 2. Sie ist auch monoton
  (`vermutetMde_mono`).

**Annahmen:** (1) Die Auswahl des Ausweises ist eine Rechtsfolge der Anerkennung nach § 1 (`Anspruchsgrund`); der
Anerkennungsbescheid selbst ist nicht modelliert. (2) Lesart: „zu seinen Gunsten vermutet“ heißt, dass die Vermutung nur
angewendet wird, wenn sie den Hundertsatz erhöht. Der Wortlaut lässt auch die Lesart zu, die Vermutung ersetze den
festgestellten Wert stets; das Modell folgt ihr nicht, weil es dem Opfer schaden könnte. (3) Die Grundrente nach
`KOVG.Rente.grundrentenProzent` ist der Hundertsatz der Opferrente; die Beträge in € (2026 und 2027) rechnet `KOVG.Rente.grundrenteCent`, hier sind sie nicht eingesetzt.

## Nicht modelliert

* § 11 Abs 13 OFG: Der Anspruch auf Rentenfürsorge besteht auch, wenn die Amtsbescheinigung nur wegen fehlender österreichischer
  Staatsbürgerschaft nach dem 27. April 1945 nicht zusteht; das Modell verlangt die Amtsbescheinigung ausnahmslos.
* Ausweise für Hinterbliebene (§ 1 Abs 3 lit a bis d, § 4 Abs 1 und 3 für sie): nur Opfer nach § 1 Abs 1 und Abs 2 sind im Modell.
* In diesem Modul nicht: die Unterhaltsrente (§ 11 Abs 5), die Zulagen und § 11 Abs 6 ff. stehen in
  `AustrianLawLean.OFG.Rentenfuersorge`; die Hinterbliebenenrente (§ 11 Abs 3) der Höhe nach ist nicht modelliert.
* Heilfürsorge (§ 12: `AustrianLawLean.OFG.Heilfuersorge`), Begünstigungen (§§ 5a bis 7: `AustrianLawLean.OFG.Beguenstigungen`),
  Verfahren (§§ 3, 16, 18: `AustrianLawLean.OFG.Verfahren`); die übrigen Begünstigungen und Fürsorgemaßnahmen (§§ 2, 8 bis
  10, 13, 13e, 15a). Die Entschädigungen der §§ 13a, 13c und 14 bis 14d stehen in
  `AustrianLawLean.OFG.Haftentschaedigung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 11 Abs 2 OFG | `ausweis_nach_buchstabe`, `vermutung_ab_75`, `vermutetMde_mono`

namespace AustrianLawLean.OFG.Leistungen

/-- Die Ausweise nach § 4 OFG. -/
inductive Ausweis where
  /-- Amtsbescheinigung (§ 4 Abs 1, Abs 5). -/
  | amtsbescheinigung
  /-- Opferausweis (§ 4 Abs 3). -/
  | opferausweis
  /-- Kein Ausweis (Anspruch nicht anerkannt, oder nicht geregelt). -/
  | keiner
  deriving DecidableEq, Repr

/-- Grundlage der Anerkennung, für die Auswahl des Ausweises. -/
inductive Anspruchsgrund where
  /-- § 1 Abs 1 OFG: Kampf um ein freies Österreich (lit d oder e, und die übrigen Buchstaben). -/
  | kampf
  /-- § 1 Abs 2 lit c OFG: politische Verfolgung mit Gesundheitsschädigung ab 50 vH. -/
  | verfolgungGesundheit
  /-- § 1 Abs 2 OFG, andere Buchstaben (a, b, d bis j). -/
  | verfolgungSonst
  deriving DecidableEq, Repr

/-- § 4 Abs 1, Abs 3 und Abs 5 OFG: Welcher Ausweis ausgestellt wird. `schadenWieLitDE` ist der Fall des § 4 Abs 5:
Verfolgung mit Schädigung im Ausmaß des § 1 Abs 1 lit d oder e (Pflichtfeld, Tatsache). Ist die Anerkennung nicht
erteilt (`anerkannt = false`), gibt es keinen Ausweis. -/
def ausweis (grund : Anspruchsgrund) (anerkannt : Bool) (schadenWieLitDE : Bool) : Ausweis :=
  if !anerkannt then .keiner
  else match grund with
    | .kampf => .amtsbescheinigung
    | .verfolgungGesundheit => .amtsbescheinigung
    | .verfolgungSonst => if schadenWieLitDE then .amtsbescheinigung else .opferausweis

/-- § 11 Abs 2 Satz 2 OFG, Lesart „zu seinen Gunsten“: Ab 75 Jahren gilt mindestens 30 vH, nie weniger als der
festgestellte Wert. -/
def vermutetMde (alter mde : Nat) : Nat :=
  if 75 ≤ alter then max mde 30 else mde

/-- § 11 Abs 2 OFG: Hundertsatz der Opferrente, nur für Inhaber einer Amtsbescheinigung; sonst keine Opferrente.
Maßstab: die Grundrente nach dem KOVG (§ 11 Abs 1 KOVG). -/
def opferrentenProzent (alter mde : Nat) (amtsbescheinigung : Bool) : Option Nat :=
  if !amtsbescheinigung then none
  else AustrianLawLean.KOVG.Rente.grundrentenProzent (vermutetMde alter mde)

/-! ## Beispiele und Sätze -/

/-- § 4 Abs 1, 3 und 5 OFG: Kampfopfer und Verfolgte mit lit c bekommen die Amtsbescheinigung; andere Verfolgte den
Opferausweis, außer bei Schaden im Ausmaß lit d oder e. -/
theorem ausweis_nach_buchstabe :
    ausweis .kampf true false = .amtsbescheinigung ∧
    ausweis .verfolgungGesundheit true false = .amtsbescheinigung ∧
    ausweis .verfolgungSonst true false = .opferausweis ∧
    ausweis .verfolgungSonst true true = .amtsbescheinigung ∧
    ausweis .kampf false true = .keiner := by decide

/-- § 11 Abs 2 Satz 2: Die Vermutung gilt von 75 Jahren an; mit 74 Jahren gibt es bei 10 vH keine Opferrente (Grundrente
erst ab 20 vH), mit 75 Jahren ergeben die vermuteten 30 vH die Grundrente zu 20 vH. -/
theorem vermutung_ab_75 :
    opferrentenProzent 74 10 true = none ∧ opferrentenProzent 75 10 true = some 20 := by decide

/-- § 11 Abs 2 Satz 2, Lesart „zu seinen Gunsten“: Eine höhere festgestellte Minderung bleibt, die Vermutung senkt nie. -/
theorem vermutung_nur_guenstig : vermutetMde 80 60 = 60 ∧ vermutetMde 80 10 = 30 ∧ vermutetMde 70 10 = 10 := by decide

/-- Im Modell: ohne Amtsbescheinigung keine Opferrente, auch nicht mit Vermutung (Ausnahme des § 11 Abs 13 OFG nicht modelliert). -/
theorem ohne_amtsbescheinigung_keine :
    opferrentenProzent 80 90 false = none ∧ opferrentenProzent 80 90 true = some 100 := by decide

/-- § 11 Abs 2 Satz 2, Lesart „zu seinen Gunsten“, für alle Werte: Ab 75 Jahren ist die Minderung mindestens 30 vH. -/
theorem vermutung_mindestens_30 (alter m : Nat) (h : 75 ≤ alter) : 30 ≤ vermutetMde alter m := by
  unfold vermutetMde
  simp [h]
  omega

/-- Ausweisen (Entfaltung der Definition `vermutetMde`): Die Vermutung senkt nie: Der Wert nach der Vermutung ist mindestens der festgestellte Wert. -/
theorem vermutetMde_mindestens (alter m : Nat) : m ≤ vermutetMde alter m := by
  unfold vermutetMde
  split <;> omega

/-- Ausweisen (Entfaltung der Definition `vermutetMde`): Die Vermutung ist monoton in der festgestellten Minderung: Ein höherer Wert ergibt nie einen niedrigeren Wert nach der
Vermutung. -/
theorem vermutetMde_mono (alter m n : Nat) (h : m ≤ n) : vermutetMde alter m ≤ vermutetMde alter n := by
  unfold vermutetMde
  split <;> omega

end AustrianLawLean.OFG.Leistungen
