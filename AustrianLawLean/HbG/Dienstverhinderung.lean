import AustrianLawLean.HbG.Entgelt
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Hausbesorgergesetz: Dienstverhinderung und Vertretung (§§ 14, 14b, 17, 31 Abs 1c HbG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970, zuletzt geändert
durch BGBl. I Nr. 138/2013 (Gesetzesnummer `10008251`): § 14 (`NOR40157318`, in Kraft seit 1. 6. 2014), § 14b (`NOR40124807`), § 17 (`NOR40124808`, beide seit 31. 12. 2010; davor `NOR12096152` und
`NOR12096155`, 1. 1. 1993 bis 30. 12. 2010, für die Funktionen hier gleichlautend). **Frühere Fassungen**
des § 14 (historisch): `NOR12096150` (1. 9. 1974 bis 31. 12. 2000), `NOR40009482` (1. 1. 2001 bis 30. 12. 2010),
`NOR40124805` (31. 12. 2010 bis 31. 5. 2014). § 31 (`NOR40124809`).

Zitate:
* **§ 14 Abs 1 Satz 1 HbG:** „Ist der Hausbesorger nach Antritt des Dienstes durch Krankheit (Unglücksfall) an der Leistung seiner
  Dienste verhindert, ohne dass er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt hat, so behält er
  seinen Anspruch auf das gesamte Entgelt (§§ 7, 12 und 13) bis zur Dauer von sechs Wochen.“
* **§ 14 Abs 2 HbG:** „Kur- und Erholungsaufenthalte, Aufenthalte in Heil- und Pflegeanstalten, Rehabilitationszentren und
  Rekonvaleszentenheimen, die aus Gründen der Erhaltung, Besserung oder Wiederherstellung der Arbeitsfähigkeit von einem Träger
  der Sozialversicherung, einem Sozialministeriumservice oder einer Landesregierung aufgrund eines Behindertengesetzes auf deren
  Rechnung bewilligt oder angeordnet wurden, sind unbeschadet allfälliger Zuzahlungen durch den Versicherten (Beschädigten) der
  Arbeitsverhinderung gemäß Abs. 1 gleichzuhalten.“
* **§ 14 Abs 5 HbG:** „Wird ein in Abs. 2 genannter Aufenthalt nach einem Arbeitsunfall oder einer Berufskrankheit bewilligt
  oder angeordnet, so richtet sich der Anspruch nach Abs. 4.“
* **§ 14b HbG:** „(1) Für die Dauer der Beschäftigungsverbote gemäß § 3 Abs. 1 und 3 und des § 5 Abs. 1 des Mutterschutzgesetzes,
  BGBl. Nr. 221/1979, und einer Karenz nach dem MSchG oder Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989, entfällt der
  Entgeltanspruch nach §§ 7 und 12 und der Anspruch auf Materialkostenersatz gemäß § 8. (2) Für die Dauer einer Freistellung nach
  § 117 ArbVG und der erweiterten Bildungsfreistellung nach § 119 ArbVG entfällt der Anspruch auf Materialkostenersatz gemäß § 8.
  Der Anspruch auf Entgelt richtet sich nach den Bestimmungen der §§ 117 bis 119 ArbVG.“
* **§ 17 Abs 1 HbG:** „Ist der Hausbesorger verhindert, seinen Obliegenheiten nachzukommen, so hat er auf seine Kosten für eine
  Vertretung durch eine andere geeignete Person zu sorgen. Dies gilt solange nicht, als der Hausbesorger infolge einer plötzlich
  auftretenden Dienstverhinderung durch Krankheit oder Unfall dieser Pflicht nicht nachzukommen vermag; hiedurch wird jedoch eine
  besondere Pflicht des Hauseigentümers, für einen solchen Fall im voraus vorzusorgen, nicht begründet.“
* **§ 17 Abs 2 HbG:** „In den Fällen der Dienstverhinderung wegen Krankheit oder Unfall (§ 14), des Urlaubes (§ 15) und der
  Bildungsfreistellung gemäß § 118 ArbVG hat der Hauseigentümer dem Hausbesorger die Kosten für die Vertretung bis zum
  Höchstausmaß des dem Hausbesorger sonst für diesen Zeitraum gebührenden durchschnittlichen Monatsbruttoentgelts zu ersetzen.“
* **§ 17 Abs 3 HbG:** „Für die Dauer der Beschäftigungsverbote gemäß §§ 3 bis 5 Abs. 1 MSchG und der Karenz nach dem MSchG oder
  VKG, der Freistellung nach § 117 ArbVG und der erweiterten Bildungsfreistellung nach § 119 ArbVG hat der Hauseigentümer auf
  seine Kosten für eine Vertretung zu sorgen. Der Anspruch des Hausbesorgers auf Beibehaltung der Dienstwohnung bleibt
  unberührt. Vereinbarungen mit dem Hausbesorger über Tätigkeiten, die mit der Dienstwohnung in unmittelbarem Zusammenhang
  stehen, sind für Zeiten des Karenzurlaubes, der Freistellung nach § 117 ArbVG und der erweiterten Bildungsfreistellung nach
  § 119 ArbVG zulässig.“
* **§ 31 Abs 1a HbG:** „Die §§ 14b Abs. 1 und 17 Abs. 3, in der Fassung des BGBl. Nr. 833/1992, treten mit 1. Jänner 1993 in
  Kraft.“
* **§ 31 Abs 1c HbG:** „§ 14 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 44/2000 tritt mit 1. Jänner 2001 in Kraft und
  ist auf Arbeitsverhinderungen anzuwenden, die in nach dem 31. Dezember 2000 begonnenen Arbeitsjahren eingetreten sind.“
* **§ 14 Abs 1 HbG in der Fassung bis 31. Dezember 2000** (`NOR12096150`): „Ist der Hausbesorger durch Krankheit (Unglücksfall)
  an der Leistung seiner Dienste verhindert, ohne daß er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit
  herbeigeführt hat, so behält er seinen Anspruch auf das gesamte Entgelt (§§ 7, 12 und 13) bis zur Dauer von vier Wochen. Der
  Anspruch auf Entgelt erhöht sich auf die Dauer von sechs Wochen, wenn das Arbeitsverhältnis fünf Jahre, von acht Wochen, wenn
  es fünfzehn Jahre und von zehn Wochen, wenn es fünfundzwanzig Jahre ununterbrochen gedauert hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Webseite, Justiz): Norm „HbG §14“ (keine Treffer), „HbG §17“ (sechs Rechtssätze).

* **OGH RS0134746** (8 ObA 41/23x; ECLI:AT:OGH0002:2024:RS0134746): »§ 17 Abs 2 HBG über den Anspruch auf Ersatz von
  Vertretungskosten gegen den Hauseigentümer umfasst nicht den Fall einer Absonderung nach dem EpidemieG.« **Rechtsprechungssatz**
  `absonderung_kein_ersatz`.
* Die übrigen Rechtssätze zu § 17 betreffen die Überwälzung der Ersätze als Betriebskosten (MRG) und die Sozialversicherung; hier
  nicht modelliert.

## Geltungsbeginn

Das Gesetz gilt nur für Dienstverhältnisse, die vor dem 1. Juli 2000 abgeschlossen wurden (§ 31 Abs 5, `HbG.Geltung`). § 14 Abs 1
in der geltenden Fassung gilt nur für Arbeitsverhinderungen in Arbeitsjahren, die nach dem 31. Dezember 2000 begonnen haben
(§ 31 Abs 1c); für frühere Arbeitsjahre rechnet `entgelt` die Fassung bis 2000 (4, 6, 8 und 10 Wochen, kein halbes Entgelt,
ohne ‚nach Antritt des Dienstes‘), für Arbeitsjahre vor dem 1. September 1974 `nichtGeregelt`. § 14 Abs 2 nennt je nach Zeit
andere Stellen (`gleichgehalten`). § 14b Abs 1 und § 17 Abs 3 in dieser Fassung gelten ab 1. Jänner 1993 (§ 31 Abs 1a):
`vertretungSorgt` und `entfaellt14b` geben für frühere Tage `none`.

## Befunde

* **Die Fassung bis 2000 gibt in keiner Woche mehr** (`fassung2000_nie_mehr`): Für Arbeitsjahre bis 2000 sind es je nach
  Dienstdauer bei Krankheit zwei Wochen weniger volles Entgelt und kein halbes (`hbg_entgelt_beispiele`).
* **Ein Arbeitsunfall schließt die Verschuldensfrage nicht** (`entgelt_unfall_verschuldet_offen`): Die Ausnahme ‚vorsätzlich oder
  durch grobe Fahrlässigkeit‘ steht in § 14 Abs 1; Abs 4 nennt sie für Arbeitsunfall und Berufskrankheit nicht und sagt „ohne
  Rücksicht auf andere Zeiten“. Ob sie dort gilt, lässt das Modell offen (**Lesart**).
* **Beschäftigungsverbote nennt § 17 Abs 3 Satz 3 nicht** (`vereinbarung_beschaeftigungsverbot_offen`): Zulässig erklärt sind
  Vereinbarungen über wohnungsnahe Tätigkeiten für Karenzurlaub und die Freistellungen nach §§ 117 und 119 ArbVG, obwohl Satz 1
  auch die Beschäftigungsverbote nennt. Ob sie dort unzulässig sind, sagt der Text nicht: `offen`.
* **Der Kostenersatz ist doppelt gedeckelt** (`vertretungsersatz_le_kosten`, `ersatz_le_deckel`): Ersetzt werden die Kosten der
  Vertretung, nie mehr als sie sind und nie mehr als das durchschnittliche Monatsbruttoentgelt des Zeitraums.

## Nicht modelliert

* Die Anrechnung der Tage nach § 14 Abs 3 neben Abs 1 und 2, mehrere Krankenstände eines Dienstjahres und die Verweisung des § 14a
  auf das EFZG (Melde- und Nachweispflichten).
* Das Entgelt während der Freistellungen nach §§ 117 bis 119 ArbVG (§ 14b Abs 2 Satz 2 verweist darauf; `nachArbVG`).
* Wie das ‚durchschnittliche Monatsbruttoentgelt‘ des Zeitraums berechnet wird (Eingabe).
* § 14a (Verweis auf Bestimmungen des EFZG), auch in seiner Fassung bis 30. Juni 2000.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 14b, 17, 31 Abs 1a und 1c HbG | `fassung2000_nie_mehr`, `vereinbarung_beschaeftigungsverbot_offen`, `ersatz_le_deckel`, `absonderung_kein_ersatz`, `entgelt_monoton`

namespace AustrianLawLean.HbG.Dienstverhinderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EFZG.Krankenstand (Ursache)
open AustrianLawLean.HbG.Entgelt (prozentInWoche)

/-! ## Anspruch auf Entgelt bei Krankheit und Unfall (§ 14 Abs 1 und 4) -/

/-- Eine Woche einer Dienstverhinderung (§ 14 Abs 1 und 4). Tatsachen sind Pflichtfelder; die Verschuldenswertung ist `offen`. -/
structure Verhinderung where
  /-- Krankheit (Unglücksfall) oder Arbeitsunfall bzw. Berufskrankheit. -/
  ursache : Ursache
  /-- § 14 Abs 1: „nach Antritt des Dienstes“. -/
  nachDienstantritt : Bool
  /-- § 14 Abs 1: vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt. -/
  vorsaetzlichOderGrobFahrlaessig : Wertung := .offen
  /-- Beginn des Arbeitsjahres, in dem die Verhinderung eingetreten ist (§ 31 Abs 1c). -/
  arbeitsjahrBeginn : Datum
  /-- Vollendete Dienstjahre. -/
  dienstjahre : Nat
  /-- Woche der Verhinderung, ab 1 (erster Krankenstand im Dienstjahr). -/
  woche : Nat

/-- Was das Gesetz für die Woche sagt. -/
inductive Entgeltfolge where
  /-- So viel Prozent des Entgelts (100, 50 oder 0). -/
  | prozent (p : Nat)
  /-- Die Verschuldenswertung ist offen und entscheidet über den Anspruch. -/
  | offen
  /-- Das Modell kennt keine Regel (Arbeitsjahr vor dem 1. September 1974, oder in der geltenden Fassung eine Krankheit
      vor Dienstantritt). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 31 Abs 1c: Ist die Fassung BGBl. I Nr. 44/2000 des § 14 Abs 1 anzuwenden, weil das Arbeitsjahr nach dem 31. Dezember 2000
    begonnen hat? -/
def fassung2001 (arbeitsjahrBeginn : Datum) : Bool := Datum.lt ⟨2000, 12, 31⟩ arbeitsjahrBeginn

/-- § 14 Abs 1 Fassung bis 2000: Wochen mit vollem Entgelt bei Krankheit: 4, ab 5 Dienstjahren 6, ab 15 Jahren 8, ab 25 Jahren 10. -/
def volleWochenKrankheit2000 (dienstjahre : Nat) : Nat :=
  if 25 ≤ dienstjahre then 10 else if 15 ≤ dienstjahre then 8 else if 5 ≤ dienstjahre then 6 else 4

/-- Prozente der Woche je nach Fassung: seit 2001 die Staffel mit halbem Entgelt (`HbG.Entgelt.prozentInWoche`), bis 2000 nur
    volles Entgelt. Abs 4 (Arbeitsunfall) lautet in beiden Fassungen gleich. -/
def prozentStand (neu : Bool) (u : Ursache) (dienstjahre woche : Nat) : Nat :=
  if neu then prozentInWoche u dienstjahre woche
  else match u with
    | .krankheit => if woche ≠ 0 ∧ woche ≤ volleWochenKrankheit2000 dienstjahre then 100 else 0
    | .arbeitsunfallOderBerufskrankheit => prozentInWoche u dienstjahre woche

/-- § 14 Abs 1 und 4: Entgelt in der Woche, in der Fassung, die für das Arbeitsjahr gilt. Steht fest, dass ohnehin keines
    gebührt (Staffel ausgeschöpft), bleibt die Verschuldenswertung ohne Belang. Bei Arbeitsunfall und vorsätzlicher oder grob
    fahrlässiger Herbeiführung: `offen` (**Lesart**, Befunde). ‚Nach Antritt des Dienstes‘ steht erst in der Fassung seit 2001
    und nur in Abs 1 (Krankheit), nicht in Abs 4. -/
def entgelt (v : Verhinderung) : Entgeltfolge :=
  if Datum.lt v.arbeitsjahrBeginn ⟨1974, 9, 1⟩ then .nichtGeregelt
  else if fassung2001 v.arbeitsjahrBeginn && !v.nachDienstantritt && decide (v.ursache = .krankheit) then .nichtGeregelt
  else
    let p := prozentStand (fassung2001 v.arbeitsjahrBeginn) v.ursache v.dienstjahre v.woche
    if p = 0 then .prozent 0
    else match v.ursache, v.vorsaetzlichOderGrobFahrlaessig with
      | _, .nein => .prozent p
      | .krankheit, .ja => .prozent 0
      | .krankheit, .offen => .offen
      | .arbeitsunfallOderBerufskrankheit, _ => .offen

/-- **Satz (Fassung bis 2000 nie günstiger):** In keiner Woche und bei keiner Dienstdauer gibt die Fassung bis 2000 mehr Entgelt
    als die geltende. -/
theorem fassung2000_nie_mehr (u : Ursache) (dj w : Nat) : prozentStand false u dj w ≤ prozentStand true u dj w := by
  cases u
  · simp only [prozentStand, Bool.false_eq_true, ↓reduceIte, prozentInWoche, HbG.Entgelt.volleWochen,
      HbG.Entgelt.halbeWochen, HbG.Entgelt.volleWochenKrankheit, volleWochenKrankheit2000]
    repeat' split
    all_goals omega
  · simp [prozentStand]

example : prozentStand false .krankheit 6 3 ≤ prozentStand true .krankheit 6 3 := fassung2000_nie_mehr .krankheit 6 3

/-- **Satz (Verschulden nimmt den Anspruch):** Bei Krankheit, die vorsätzlich oder grob fahrlässig herbeigeführt wurde, gebührt
    nach § 14 Abs 1 (beide Fassungen) in keiner Woche und bei keiner Dienstdauer Entgelt (nach Dienstantritt). -/
theorem entgelt_krankheit_verschuldet (v : Verhinderung) (hk : v.ursache = .krankheit)
    (hv : v.vorsaetzlichOderGrobFahrlaessig = .ja) (ha : Datum.lt v.arbeitsjahrBeginn ⟨1974, 9, 1⟩ = false)
    (hd : v.nachDienstantritt = true) : entgelt v = .prozent 0 := by
  unfold entgelt
  simp [hk, hv, ha, hd]

example : entgelt
    { ursache := .krankheit, nachDienstantritt := true, vorsaetzlichOderGrobFahrlaessig := .ja,
      arbeitsjahrBeginn := ⟨2026, 1, 1⟩, dienstjahre := 3, woche := 2 } = .prozent 0 :=
  entgelt_krankheit_verschuldet _ rfl rfl (by decide) rfl

/-- **Satz (Unfall und Verschulden offen):** Bei Arbeitsunfall und vorsätzlicher Herbeiführung ist der Anspruch in jeder Woche der
    Staffel offen (**Lesart**). -/
theorem entgelt_unfall_verschuldet_offen (v : Verhinderung) (hk : v.ursache = .arbeitsunfallOderBerufskrankheit)
    (hv : v.vorsaetzlichOderGrobFahrlaessig = .ja) (ha : Datum.lt v.arbeitsjahrBeginn ⟨1974, 9, 1⟩ = false)
    (hd : v.nachDienstantritt = true)
    (hp : prozentStand (fassung2001 v.arbeitsjahrBeginn) v.ursache v.dienstjahre v.woche ≠ 0) : entgelt v = .offen := by
  unfold entgelt
  rw [hk] at hp
  simp [hk, hv, ha, hd, hp]

example : entgelt
    { ursache := .arbeitsunfallOderBerufskrankheit, nachDienstantritt := true, vorsaetzlichOderGrobFahrlaessig := .ja,
      arbeitsjahrBeginn := ⟨2026, 1, 1⟩, dienstjahre := 3, woche := 2 } = .offen :=
  entgelt_unfall_verschuldet_offen _ rfl rfl (by decide) rfl (by decide)

/-- **Satz (Ohne Verschulden wie die Staffel):** Ist kein Vorsatz und keine grobe Fahrlässigkeit, gilt die Staffel der für das
    Arbeitsjahr geltenden Fassung. -/
theorem entgelt_unverschuldet (v : Verhinderung) (hv : v.vorsaetzlichOderGrobFahrlaessig = .nein)
    (ha : Datum.lt v.arbeitsjahrBeginn ⟨1974, 9, 1⟩ = false) (hd : v.nachDienstantritt = true) :
    entgelt v = .prozent (prozentStand (fassung2001 v.arbeitsjahrBeginn) v.ursache v.dienstjahre v.woche) := by
  unfold entgelt
  simp only [ha, hd, Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.and_false, hv]
  split <;> simp_all

example : entgelt
    { ursache := .krankheit, nachDienstantritt := true, vorsaetzlichOderGrobFahrlaessig := .nein,
      arbeitsjahrBeginn := ⟨2026, 1, 1⟩, dienstjahre := 3, woche := 2 } = .prozent (prozentStand (fassung2001 ⟨2026, 1, 1⟩) .krankheit 3 2) :=
  entgelt_unverschuldet _ rfl (by decide) rfl

/-- **Beispiele (Grenzen, § 31 Abs 1c und Dienstantritt):** Arbeitsjahr ab dem 31. Dezember 2000: alte Fassung (vier
    Dienstjahre: 4 Wochen, Woche 5 nichts); ab dem 1. Jänner 2001 die neue (Woche 5 voll). Vor dem 1. September 1974 nicht
    geregelt; vor Dienstantritt nur in der neuen Fassung nicht. Vier Dienstjahre: Woche 7 halb, 11 nichts; verschuldete Krankheit
    nichts, offene Wertung offen. -/
theorem hbg_entgelt_beispiele :
    entgelt ⟨.krankheit, true, .nein, ⟨2000, 12, 31⟩, 4, 4⟩ = .prozent 100 ∧
    entgelt ⟨.krankheit, true, .nein, ⟨2000, 12, 31⟩, 4, 5⟩ = .prozent 0 ∧
    entgelt ⟨.krankheit, false, .nein, ⟨2000, 12, 31⟩, 5, 6⟩ = .prozent 100 ∧
    entgelt ⟨.krankheit, true, .nein, ⟨2001, 1, 1⟩, 4, 5⟩ = .prozent 100 ∧
    entgelt ⟨.krankheit, true, .nein, ⟨1974, 8, 31⟩, 4, 1⟩ = .nichtGeregelt ∧
    entgelt ⟨.krankheit, true, .nein, ⟨1974, 9, 1⟩, 4, 1⟩ = .prozent 100 ∧
    entgelt ⟨.krankheit, false, .nein, ⟨2026, 1, 1⟩, 4, 6⟩ = .nichtGeregelt ∧
    entgelt ⟨.krankheit, true, .nein, ⟨2026, 1, 1⟩, 4, 7⟩ = .prozent 50 ∧
    entgelt ⟨.krankheit, true, .offen, ⟨2026, 1, 1⟩, 4, 11⟩ = .prozent 0 ∧
    entgelt ⟨.krankheit, true, .ja, ⟨2026, 1, 1⟩, 4, 1⟩ = .prozent 0 ∧
    entgelt ⟨.krankheit, true, .offen, ⟨2026, 1, 1⟩, 4, 1⟩ = .offen ∧
    entgelt ⟨.arbeitsunfallOderBerufskrankheit, false, .nein, ⟨2026, 1, 1⟩, 4, 1⟩ = .prozent 100 ∧
    entgelt ⟨.arbeitsunfallOderBerufskrankheit, true, .nein, ⟨2026, 1, 1⟩, 15, 10⟩ = .prozent 100 ∧
    entgelt ⟨.arbeitsunfallOderBerufskrankheit, true, .ja, ⟨2026, 1, 1⟩, 15, 1⟩ = .offen := by
  decide

/-- Verfeinerung der Eingabe: nur die Verschuldenswertung wird entschieden. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Verhinderung :=
  ⟨fun v v' => ∃ w, v' = { v with vorsaetzlichOderGrobFahrlaessig := w } ∧
      Wertung.Verfeinert v.vorsaetzlichOderGrobFahrlaessig w,
   fun v => v.vorsaetzlichOderGrobFahrlaessig ≠ .offen⟩

/-- Das Ergebnis mit dem Offen-Ausgang `Entgeltfolge.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Entgeltfolge :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Entgeltfolge.offen

/-- **Satz (Monotonie):** Entscheidet man die Verschuldenswertung, bleibt jedes entschiedene Ergebnis. -/
theorem entgelt_monoton : Grundlagen.WertungSchnittstelle.Monoton entgelt := by
  rintro v v' ⟨w, rfl, hw⟩
  show entgelt v = .offen ∨ entgelt v = entgelt { v with vorsaetzlichOderGrobFahrlaessig := w }
  rcases hw with hw | hw
  · unfold entgelt
    simp only [hw]
    cases h0 : Datum.lt v.arbeitsjahrBeginn ⟨1974, 9, 1⟩ <;>
      cases h1 : fassung2001 v.arbeitsjahrBeginn <;> cases h2 : v.nachDienstantritt <;> simp
    all_goals by_cases hp : prozentStand (fassung2001 v.arbeitsjahrBeginn) v.ursache v.dienstjahre v.woche = 0 <;>
      simp [h1] at hp <;> simp [hp]
    all_goals cases v.ursache <;> simp
  · right
    rw [← hw]

/-! ## Kur- und Erholungsaufenthalte (§ 14 Abs 2 und 5) -/

/-- Art des Aufenthalts; die Liste des § 14 Abs 2 ist abschließend aufgezählt. -/
inductive Aufenthaltsart where
  | kurOderErholung
  | heilOderPflegeanstalt
  | rehabilitationszentrum
  | rekonvaleszentenheim
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer bewilligt oder angeordnet hat. Die Stellen hießen je nach Zeit anders. -/
inductive Stelle where
  | sozialversicherungstraeger
  | landesregierungBehindertengesetz
  /-- Bundesministerium für soziale Verwaltung gemäß § 12 Abs 4 Opferfürsorgegesetz (bis 30. Dezember 2010). -/
  | sozialministeriumOFG
  /-- Landesinvalidenamt (bis 30. Dezember 2010). -/
  | landesinvalidenamt
  /-- Bundessozialamt (31. Dezember 2010 bis 31. Mai 2014). -/
  | bundessozialamt
  /-- Sozialministeriumservice (seit 1. Juni 2014). -/
  | sozialministeriumservice
  | sonstige
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Ist die Stelle in der am Tag `s` geltenden Fassung genannt? -/
def stelleGenannt (s : Datum) : Stelle → Bool
  | .sozialversicherungstraeger | .landesregierungBehindertengesetz => true
  | .sozialministeriumOFG | .landesinvalidenamt => Datum.lt s ⟨2010, 12, 31⟩
  | .bundessozialamt => !Datum.lt s ⟨2010, 12, 31⟩ && Datum.lt s ⟨2014, 6, 1⟩
  | .sozialministeriumservice => !Datum.lt s ⟨2014, 6, 1⟩
  | .sonstige => false

/-- Ein Aufenthalt. -/
structure Aufenthalt where
  art : Aufenthaltsart
  /-- „aus Gründen der Erhaltung, Besserung oder Wiederherstellung der Arbeitsfähigkeit“. -/
  zurArbeitsfaehigkeit : Bool
  stelle : Stelle
  /-- „auf deren Rechnung bewilligt oder angeordnet“. -/
  aufRechnungDerStelle : Bool
  /-- Zuzahlung durch den Versicherten: nach Abs 2 ohne Bedeutung. -/
  zuzahlung : Bool

/-- § 14 Abs 2: Ist der Aufenthalt der Arbeitsverhinderung gleichzuhalten? Maßgeblich ist die am Tag `stichtag` geltende
    Fassung; vor dem 1. September 1974 `none`. -/
def gleichgehalten (stichtag : Datum) (a : Aufenthalt) : Option Bool :=
  if Datum.lt stichtag ⟨1974, 9, 1⟩ then none
  else some (decide (a.art ≠ .sonstiger) && a.zurArbeitsfaehigkeit && stelleGenannt stichtag a.stelle && a.aufRechnungDerStelle)

/-- § 14 Abs 5: Nach einem Arbeitsunfall oder einer Berufskrankheit richtet sich der Anspruch beim Aufenthalt nach Abs 4, sonst
    nach Abs 1. -/
def ursacheBeimAufenthalt (nachArbeitsunfallOderBerufskrankheit : Bool) : Ursache :=
  if nachArbeitsunfallOderBerufskrankheit then .arbeitsunfallOderBerufskrankheit else .krankheit

/-- **Satz (Zuzahlung unerheblich):** Eine Zuzahlung des Versicherten ändert nichts („unbeschadet allfälliger Zuzahlungen“). -/
theorem zuzahlung_unerheblich (s : Datum) (a : Aufenthalt) (z : Bool) :
    gleichgehalten s { a with zuzahlung := z } = gleichgehalten s a := rfl

example : gleichgehalten ⟨2026, 3, 2⟩ ⟨.kurOderErholung, true, .sozialversicherungstraeger, true, true⟩ =
    gleichgehalten ⟨2026, 3, 2⟩ ⟨.kurOderErholung, true, .sozialversicherungstraeger, true, false⟩ :=
  zuzahlung_unerheblich ⟨2026, 3, 2⟩ ⟨.kurOderErholung, true, .sozialversicherungstraeger, true, false⟩ true

/-- **Beispiele:** Rehabilitation auf Rechnung der Sozialversicherung zählt, auch mit Zuzahlung; ein privat bezahlter Aufenthalt,
    ein anderer Zweck oder ein sonstiger Aufenthalt nicht. Das Sozialministeriumservice zählt seit dem 1. Juni 2014, davor das
    Bundessozialamt, bis 30. Dezember 2010 das Landesinvalidenamt. Nach Arbeitsunfall gilt Abs 4. -/
theorem hbg_aufenthalt_beispiele :
    gleichgehalten ⟨2026, 3, 1⟩ ⟨.rehabilitationszentrum, true, .sozialversicherungstraeger, true, true⟩ = some true ∧
    gleichgehalten ⟨2026, 3, 1⟩ ⟨.kurOderErholung, true, .landesregierungBehindertengesetz, true, false⟩ = some true ∧
    gleichgehalten ⟨2026, 3, 1⟩ ⟨.kurOderErholung, true, .sozialversicherungstraeger, false, true⟩ = some false ∧
    gleichgehalten ⟨2026, 3, 1⟩ ⟨.heilOderPflegeanstalt, false, .sozialministeriumservice, true, false⟩ = some false ∧
    gleichgehalten ⟨2026, 3, 1⟩ ⟨.sonstiger, true, .sozialversicherungstraeger, true, false⟩ = some false ∧
    gleichgehalten ⟨2014, 6, 1⟩ ⟨.kurOderErholung, true, .sozialministeriumservice, true, false⟩ = some true ∧
    gleichgehalten ⟨2014, 5, 31⟩ ⟨.kurOderErholung, true, .sozialministeriumservice, true, false⟩ = some false ∧
    gleichgehalten ⟨2014, 5, 31⟩ ⟨.kurOderErholung, true, .bundessozialamt, true, false⟩ = some true ∧
    gleichgehalten ⟨2010, 12, 30⟩ ⟨.kurOderErholung, true, .landesinvalidenamt, true, false⟩ = some true ∧
    gleichgehalten ⟨2010, 12, 31⟩ ⟨.kurOderErholung, true, .landesinvalidenamt, true, false⟩ = some false ∧
    gleichgehalten ⟨1974, 8, 31⟩ ⟨.kurOderErholung, true, .sozialversicherungstraeger, true, false⟩ = none ∧
    ursacheBeimAufenthalt true = .arbeitsunfallOderBerufskrankheit ∧ ursacheBeimAufenthalt false = .krankheit := by
  decide

/-! ## Wer für die Vertretung sorgt und sie bezahlt (§§ 17, 14b) -/

/-- Der Grund der Abwesenheit. -/
inductive Abwesenheit where
  /-- Krankheit oder Unfall (§ 14). -/
  | krankheitOderUnfall
  /-- Urlaub (§ 15). -/
  | urlaub
  /-- Beschäftigungsverbot nach § 3 Abs 1 oder 3 oder § 5 Abs 1 MSchG (in § 14b Abs 1 und § 17 Abs 3 genannt). -/
  | beschaeftigungsverbotMSchG
  /-- Anderes Beschäftigungsverbot aus den §§ 3 bis 5 Abs 1 MSchG, etwa nach § 4: nur § 17 Abs 3 nennt es, § 14b Abs 1 nicht. -/
  | uebrigesBeschaeftigungsverbotMSchG
  /-- Karenz nach dem MSchG oder VKG. -/
  | karenz
  /-- Freistellung nach § 117 ArbVG. -/
  | freistellung117
  /-- Bildungsfreistellung nach § 118 ArbVG. -/
  | bildungsfreistellung118
  /-- Erweiterte Bildungsfreistellung nach § 119 ArbVG. -/
  | bildungsfreistellung119
  /-- Absonderung nach dem Epidemiegesetz (RS0134746). -/
  | absonderungEpidemieG
  /-- Eine sonstige Verhinderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ob § 17 Abs 3 die Abwesenheit nennt (Beschäftigungsverbot, Karenz, §§ 117 und 119 ArbVG). -/
def inAbs3 : Abwesenheit → Bool
  | .beschaeftigungsverbotMSchG | .uebrigesBeschaeftigungsverbotMSchG | .karenz | .freistellung117
  | .bildungsfreistellung119 => true
  | _ => false

/-- Wer für die Vertretung sorgen muss. -/
inductive Sorgepflicht where
  /-- Der Hausbesorger auf seine Kosten (Abs 1 Satz 1). -/
  | hausbesorger
  /-- Die Pflicht ruht, solange er wegen plötzlicher Krankheit oder Unfalls nicht kann (Abs 1 Satz 2); der Hauseigentümer muss
      nicht im Voraus vorsorgen. -/
  | ruht
  /-- Der Hauseigentümer auf seine Kosten (Abs 3). -/
  | hauseigentuemer
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 3: Wer sorgt für die Vertretung? `ausserStandeWegenPloetzlich`: der Hausbesorger kann infolge einer
    plötzlich auftretenden Verhinderung durch Krankheit oder Unfall nicht vorsorgen. Vor dem 1. Jänner 1993 `none` (Abs 3 in
    dieser Fassung noch nicht in Kraft, § 31 Abs 1a). -/
def vertretungSorgt (stichtag : Datum) (a : Abwesenheit) (ausserStandeWegenPloetzlich : Bool) : Option Sorgepflicht :=
  if Datum.lt stichtag ⟨1993, 1, 1⟩ then none
  else if inAbs3 a then some .hauseigentuemer
  else if decide (a = .krankheitOderUnfall) && ausserStandeWegenPloetzlich then some .ruht
  else some .hausbesorger

/-- § 17 Abs 2: Ersatz der Vertretungskosten in Cent an den Hausbesorger: bei Krankheit, Unfall, Urlaub und Bildungsfreistellung
    nach § 118 ArbVG bis zum Höchstausmaß des durchschnittlichen Monatsbruttoentgelts für diesen Zeitraum; `none` für die anderen
    Gründe (Abs 2 nennt sie nicht; bei denen des Abs 3 trägt der Hauseigentümer selbst). -/
def vertretungskostenErsatz (a : Abwesenheit) (kostenCent entgeltImZeitraumCent : Nat) : Option Nat :=
  match a with
  | .krankheitOderUnfall | .urlaub | .bildungsfreistellung118 => some (min kostenCent entgeltImZeitraumCent)
  | _ => none

/-- **Rechtsprechungssatz (OGH RS0134746, 2024):** Bei einer Absonderung nach dem Epidemiegesetz gibt es keinen Ersatz der
    Vertretungskosten nach Abs 2, gleich wie hoch Kosten und Entgelt sind. (ausgewiesen: Entfaltung eines Zweigs.) -/
theorem absonderung_kein_ersatz (k e : Nat) : vertretungskostenErsatz .absonderungEpidemieG k e = none := rfl

example : vertretungskostenErsatz .absonderungEpidemieG 80000 120000 = none := absonderung_kein_ersatz 80000 120000

/-- **Satz (nie mehr als die Kosten):** Der Ersatz übersteigt die Kosten der Vertretung nicht. -/
theorem vertretungsersatz_le_kosten (a : Abwesenheit) (k e x : Nat) (h : vertretungskostenErsatz a k e = some x) : x ≤ k := by
  cases a <;> simp [vertretungskostenErsatz] at h <;> omega

example : ∀ x, vertretungskostenErsatz .urlaub 80000 120000 = some x → x ≤ 80000 :=
  fun x h => vertretungsersatz_le_kosten .urlaub 80000 120000 x h

/-- **Satz (Deckel):** Der Ersatz übersteigt das durchschnittliche Monatsbruttoentgelt des Zeitraums nicht. -/
theorem ersatz_le_deckel (a : Abwesenheit) (k e x : Nat) (h : vertretungskostenErsatz a k e = some x) : x ≤ e := by
  cases a <;> simp [vertretungskostenErsatz] at h <;> omega

example : ∀ x, vertretungskostenErsatz .urlaub 150000 120000 = some x → x ≤ 120000 :=
  fun x h => ersatz_le_deckel .urlaub 150000 120000 x h

/-- **Satz (Abs 2 und Abs 3 schließen sich aus):** Wo der Hauseigentümer nach Abs 3 selbst für die Vertretung sorgt, ersetzt
    Abs 2 nichts. -/
theorem abs3_kein_ersatz (a : Abwesenheit) (h : inAbs3 a = true) (k e : Nat) : vertretungskostenErsatz a k e = none := by
  cases a <;> simp_all [inAbs3, vertretungskostenErsatz]

example : vertretungskostenErsatz .karenz 80000 120000 = none := abs3_kein_ersatz .karenz rfl 80000 120000

/-- **Beispiele (Grenzen):** Plötzlich krank und außerstande: die Pflicht ruht; krank mit Vorsorge möglich und Urlaub: der
    Hausbesorger; Karenz: der Hauseigentümer; vor 1993 nicht beurteilt. Vertretung 1 200 € bei 1 000 € Monatsentgelt: ersetzt
    werden 1 000 €; 800 € voll. -/
theorem hbg_vertretung_beispiele :
    vertretungSorgt ⟨2026, 3, 1⟩ .krankheitOderUnfall true = some .ruht ∧
    vertretungSorgt ⟨2026, 3, 1⟩ .krankheitOderUnfall false = some .hausbesorger ∧
    vertretungSorgt ⟨2026, 3, 1⟩ .urlaub true = some .hausbesorger ∧
    vertretungSorgt ⟨2026, 3, 1⟩ .karenz false = some .hauseigentuemer ∧
    vertretungSorgt ⟨1992, 12, 31⟩ .karenz false = none ∧
    vertretungSorgt ⟨1993, 1, 1⟩ .bildungsfreistellung119 false = some .hauseigentuemer ∧
    vertretungskostenErsatz .urlaub 120000 100000 = some 100000 ∧
    vertretungskostenErsatz .krankheitOderUnfall 80000 100000 = some 80000 ∧
    vertretungskostenErsatz .karenz 80000 100000 = none ∧
    vertretungskostenErsatz .absonderungEpidemieG 80000 100000 = none := by decide

/-- § 17 Abs 3 Satz 3: Sind Vereinbarungen über Tätigkeiten in unmittelbarem Zusammenhang mit der Dienstwohnung zulässig? Der
    Text nennt Karenzurlaub und die Freistellungen nach §§ 117 und 119 ArbVG; für die Beschäftigungsverbote und alle anderen
    Zeiten sagt er nichts (`offen`). -/
def wohnungsnaheVereinbarung : Abwesenheit → Wertung
  | .karenz | .freistellung117 | .bildungsfreistellung119 => .ja
  | _ => .offen

/-- **Satz (Beschäftigungsverbot):** Satz 3 nennt es nicht: `offen`, obwohl Satz 1 es nennt. -/
theorem vereinbarung_beschaeftigungsverbot_offen :
    wohnungsnaheVereinbarung .beschaeftigungsverbotMSchG = .offen ∧ inAbs3 .beschaeftigungsverbotMSchG = true ∧
    wohnungsnaheVereinbarung .karenz = .ja ∧ wohnungsnaheVereinbarung .freistellung117 = .ja ∧
    wohnungsnaheVereinbarung .bildungsfreistellung119 = .ja ∧ wohnungsnaheVereinbarung .urlaub = .offen := by decide

/-- Die Ansprüche, die § 14b entfallen lassen kann. -/
inductive Anspruch where
  /-- Entgelt nach §§ 7 und 12. -/
  | entgelt
  /-- Materialkostenersatz nach § 8. -/
  | materialkosten
  deriving DecidableEq, Repr

/-- Folge des § 14b für einen Anspruch. -/
inductive Folge14b where
  /-- Der Anspruch entfällt. -/
  | entfaellt
  /-- Der Anspruch richtet sich nach §§ 117 bis 119 ArbVG (Abs 2 Satz 2), hier nicht modelliert. -/
  | nachArbVG
  /-- § 14b sagt zu diesem Fall nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 14b Abs 1 und 2 (ab 1. Jänner 1993, § 31 Abs 1a; davor `none`). Abs 1 nennt nur die Verbote nach § 3 Abs 1 und 3 und
    § 5 Abs 1 MSchG; für die übrigen sagt § 14b nichts. -/
def entfaellt14b (stichtag : Datum) (a : Abwesenheit) (x : Anspruch) : Option Folge14b :=
  if Datum.lt stichtag ⟨1993, 1, 1⟩ then none
  else some (match a, x with
    | .beschaeftigungsverbotMSchG, _ | .karenz, _ => .entfaellt
    | .freistellung117, .materialkosten | .bildungsfreistellung119, .materialkosten => .entfaellt
    | .freistellung117, .entgelt | .bildungsfreistellung119, .entgelt => .nachArbVG
    | _, _ => .nichtGeregelt)

/-- **Beispiele (§ 14b):** Karenz: Entgelt und Materialkosten entfallen; Freistellung nach § 117: Materialkosten entfallen, das
    Entgelt richtet sich nach dem ArbVG; Urlaub: nicht geregelt. -/
theorem entfaellt_beispiele :
    entfaellt14b ⟨2026, 3, 1⟩ .karenz .entgelt = some .entfaellt ∧
    entfaellt14b ⟨2026, 3, 1⟩ .beschaeftigungsverbotMSchG .materialkosten = some .entfaellt ∧
    entfaellt14b ⟨2026, 3, 1⟩ .uebrigesBeschaeftigungsverbotMSchG .entgelt = some .nichtGeregelt ∧
    inAbs3 .uebrigesBeschaeftigungsverbotMSchG = true ∧
    entfaellt14b ⟨2026, 3, 1⟩ .freistellung117 .materialkosten = some .entfaellt ∧
    entfaellt14b ⟨2026, 3, 1⟩ .bildungsfreistellung119 .entgelt = some .nachArbVG ∧
    entfaellt14b ⟨2026, 3, 1⟩ .urlaub .entgelt = some .nichtGeregelt ∧
    entfaellt14b ⟨1992, 12, 31⟩ .karenz .entgelt = none := by decide

/-! ## Weitere Verhinderung im selben Dienstjahr (§ 14 Abs 3) -/

/-- Was § 14 Abs 3 für eine weitere Verhinderung sagt. -/
inductive Weitere where
  /-- So viel Prozent des Entgelts für bis zu so vielen Tagen. -/
  | anspruch (prozent tage : Nat)
  /-- Die Verschuldenswertung ist nicht verneint; ob sie den Anspruch nach Abs 3 ausschließt, lässt das Modell offen. -/
  | offen
  /-- Abs 3 gilt nicht; der Anspruch richtet sich nach Abs 1 oder 4. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 14 Abs 3: Nach ausgeschöpftem Anspruch aus Abs 1 und 2 gebührt bei einer **weiteren** Verhinderung infolge Krankheit
    (Unglücksfall) im selben Dienstjahr das Entgelt mit 49 v.H. für bis zu so vielen Tagen. Den Ausschluss bei Vorsatz oder
    grober Fahrlässigkeit wiederholt Abs 3 nicht: Ist er nicht verneint, `offen` (**Lesart**, wie bei Abs 4). -/
def weitereVerhinderung (ausgeschoepft selbesDienstjahr : Bool) (u : Ursache) (dienstjahre : Nat)
    (vorsaetzlichOderGrobFahrlaessig : Wertung) : Weitere :=
  if ausgeschoepft && selbesDienstjahr && decide (u = .krankheit) then
    match vorsaetzlichOderGrobFahrlaessig with
    | .nein => .anspruch HbG.Entgelt.weitereProzent (HbG.Entgelt.weitereTage dienstjahre)
    | _ => .offen
  else .nichtAnwendbar

/-- **Beispiele (§ 14 Abs 3):** Ausgeschöpft, selbes Dienstjahr, Krankheit ohne Verschulden, sechs Dienstjahre: 49 v.H. bis
    28 Tage; mit Verschulden oder offener Wertung offen; ohne Ausschöpfung, in einem neuen Dienstjahr oder bei Arbeitsunfall
    gilt Abs 3 nicht. -/
theorem hbg_weitere_verhinderung_beispiele :
    weitereVerhinderung true true .krankheit 6 .nein = .anspruch 49 28 ∧
    weitereVerhinderung true true .krankheit 1 .nein = .anspruch 49 14 ∧
    weitereVerhinderung true true .krankheit 6 .ja = .offen ∧ weitereVerhinderung true true .krankheit 6 .offen = .offen ∧
    weitereVerhinderung false true .krankheit 6 .nein = .nichtAnwendbar ∧
    weitereVerhinderung true false .krankheit 6 .nein = .nichtAnwendbar ∧
    weitereVerhinderung true true .arbeitsunfallOderBerufskrankheit 6 .nein = .nichtAnwendbar := by decide

end AustrianLawLean.HbG.Dienstverhinderung
