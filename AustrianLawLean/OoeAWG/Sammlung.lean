import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Abfallwirtschaftsgesetz 2009: Sammelabstände (§ 5 Abs 2, 3 und 5)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 23. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0.
Oö. Abfallwirtschaftsgesetz 2009 (`LOO`, Gesetzesnummer `20000574`). Dokumentnummer von § 5: `LOO40022853`, ab 18. August 2021 (Änderung LGBl. Nr. 86/2021). Frühere Fassungen dieser Bestimmung sind nicht abgefragt; das Modell sagt für Tage davor nichts (`none`).

Zitate:
* **§ 5 Abs 2 Satz 1 Oö AWG 2009:** „Die Sammlung der Hausabfälle im Abholbereich hat durch die Gemeinde in regelmäßigen, vier Wochen nicht übersteigenden Abständen durch Abholung zu erfolgen.“
* **§ 5 Abs 2 Satz 2 Oö AWG 2009:** „In Gemeindegebieten, in denen die Abholung der Biotonnenabfälle gemäß Abs. 3 oder 4 erfolgt oder eine ordnungsgemäße Eigenkompostierung erfolgt, verlängert sich dieser Zeitraum auf höchstens sechs Wochen.“
* **§ 5 Abs 3 Satz 1 Oö AWG 2009:** „Die Sammlung der Biotonnenabfälle im Abholbereich hat durch die Gemeinde in regelmäßigen, zwei Wochen nicht übersteigenden Abständen durch Abholung zu erfolgen.“
* **§ 5 Abs 3 Satz 3 Oö AWG 2009:** „Wenn regelmäßig geeignete biologische Substanzen oder andere geeignete technische Maßnahmen, die den Fäulnisprozess in den Biotonnen wirksam verlangsamen, verwendet werden, verlängert sich dieser Zeitraum auf höchstens vier Wochen.“
* **§ 5 Abs 3 Satz 4 Oö AWG 2009:** „Eine Abholung der Biotonnenabfälle durch die Gemeinde hat nicht zu erfolgen, wenn diese einer ordnungsgemäßen Eigenkompostierung zugeführt werden.“
* **§ 5 Abs 5 Oö AWG 2009:** „Die Sammlung der haushaltsähnlichen Gewerbeabfälle kann durch die Gemeinde durch Abholung erfolgen, wenn die Gemeinde dies in der Abfallordnung festgelegt hat; eine Abholung ist in regelmäßigen, vier Wochen nicht übersteigenden Abständen durchzuführen. In Gemeindegebieten, in denen die Abholung der Biotonnenabfälle gemäß Abs. 3 oder 4 erfolgt, verlängert sich dieser Zeitraum auf höchstens sechs Wochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS beim Verwaltungsgerichtshof, beim Verfassungsgerichtshof und bei den Landesverwaltungsgerichten, je Rechtssätze und Entscheidungstexte getrennt. Norm ‚AWG OÖ 2009 §5‘: 0 Treffer in allen sechs Abfragen. Suchworte ‚Oö. AWG 2009‘ (‚Oö AWG 2009‘ ebenso): Verwaltungsgerichtshof 9 Rechtssätze und 21 Texte, Verfassungsgerichtshof 0 und 2, Landesverwaltungsgerichte 13 und 13. Suchworte ‚'AWG 2009' UND Biotonne‘: 0 Treffer. Von den Treffern sind nur die Trefferlisten angesehen, kein Volltext ist gelesen; eine Entscheidung zu § 5 ist dabei nicht aufgefallen.

## Geltungsbeginn

Gelesen: § 29 Inkrafttreten (1. August 2009) und § 28 Übergangsbestimmungen (Anpassung der Abfallordnungen bis 31. Dezember 2010; für die Abholabstände ohne Wirkung, weil die Frist 2010 abgelaufen ist). § 5 trägt die Anmerkung LGBl. Nr. 86/2021; die RIS-Fassung gilt ab 18. August 2021 (Dokument `LOO40022853`). Für Abholungen vor diesem Tag gibt `abstandGilt` `false`, und die Abstandsfunktionen liefern `none`.

## Befunde

* **Vier Wochen sind 28 Tage, sechs Wochen 42 Tage (`hausabfallAbstand`):** Das Modell rechnet Wochen zu sieben Tagen (Lesart). Der Abstand ist die Zahl der Tage zwischen zwei Abholungen; die Grenze ist „nicht übersteigend“, also 28 Tage ja, 29 nein.
* **Der Hausabfall-Abstand wird durch die Biotonne oder die Eigenkompostierung verlängert (`hausabfall_verlaengerung_monoton`):** Die Verlängerung ist eine Tatfrage (Eingabe `verlaengert`). Was ohne sie zulässig ist, bleibt mit ihr zulässig.
* **Biotonne: zwei Wochen, mit Verlangsamung vier Wochen (`biotonneAbstandZulaessig`, `biotonne_grenze`):** Die Biotonne ist ohne Verlangsamung strenger als der Hausabfall: ein Abstand von 15 Tagen ist beim Hausabfall zulässig, bei der Biotonne nicht (`biotonne_strenger_beispiel`, `biotonne_strenger_als_hausabfall`).
* **Vor dem 18. August 2021 sagt das Modell nichts (`abstandGilt`):** Die Fassung von § 5 vor der Änderung LGBl. Nr. 86/2021 ist hier nicht abgefragt. Ein Tag davor ergibt `none`, nie eine Ersatzzahl.

* **Bei Eigenkompostierung keine Biotonnen-Abholung (`biotonneAbstand`):** Werden die Biotonnenabfälle ordnungsgemäß selbst kompostiert, hat die Gemeinde sie nicht abzuholen; das Modell gibt dann ‚keine Abholpflicht‘ und beurteilt keinen Abstand (`ooe_eigenkompost_keine_pflicht`).
* **Haushaltsähnliche Gewerbeabfälle: vier oder sechs Wochen (`gewerbeAbstand`):** Die Abstände gelten, wenn die Gemeinde die Abholung in der Abfallordnung festgelegt hat; sonst gibt das Modell keine Antwort. Auf sechs Wochen verlängert nur die Abholung der Biotonnenabfälle, nicht schon die Eigenkompostierung (anders als beim Hausabfall).

**Annahmen (Lesarten):** (1) Eine Woche sind sieben Tage; der Abstand ist eine Tageszahl zwischen zwei Abholungen. (2) Ob der Abholbereich das ganze Gemeindegebiet umfasst (§ 5 Abs 2 Satz 3) und ob eine Ausnahme in der Abfallordnung gilt, ist nicht geprüft; die Eingabe `verlaengert` sagt nur, ob die Verlängerung nach Satz 2 gilt. (3) Der Abstand ist nur für die regelmäßige Abholung; das Modell beurteilt keine einzelne Abholung.

## Nicht modelliert

Die Abholung im Abholbereich nach der Abfallordnung (§ 5 Abs 2 Satz 3, § 6), der Sammelbetrieb mit Sammelstellen (§ 5 Abs 4), die Sammlung von Grünabfällen (§ 5 Abs 4), die Eigenkompostierung als Voraussetzung im Einzelfall, die Pflicht zur Sammlung sperriger Abfälle (§ 5 Abs 6), die Vereinbarung mit der Gemeinde (§ 5 Abs 7), der Geltungsbereich (§ 3 Abs 2: unter anderem keine gefährlichen Abfälle) und die Fassung vor 18. August 2021.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 2, 3 und 5 Oö AWG 2009 | `hausabfallAbstand`, `biotonneAbstand`, `gewerbeAbstand`

namespace AustrianLawLean.OoeAWG.Sammlung

open AustrianLawLean.Grundlagen (Datum)

/-- Gilt die Fassung von § 5 (ab 18. August 2021)? Frühere Fassungen sind nicht abgefragt. -/
def abstandGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2021, 8, 18⟩ stichtag

/-- § 5 Abs 2 Satz 1 und 2: Hausabfall-Abstand höchstens vier Wochen (28 Tage), bei Biotonne oder Eigenkompostierung höchstens sechs Wochen (42 Tage). -/
def hausabfallAbstandZulaessig (tage : Nat) (verlaengert : Bool) : Bool :=
  decide (tage ≤ if verlaengert then 42 else 28)

/-- § 5 Abs 3 Satz 1 und 3: Biotonnen-Abstand höchstens zwei Wochen (14 Tage), mit Verlangsamung höchstens vier Wochen (28 Tage). -/
def biotonneAbstandZulaessig (tage : Nat) (verlangsamt : Bool) : Bool :=
  decide (tage ≤ if verlangsamt then 28 else 14)

/-- Der Hausabfall-Abstand am Stichtag (Tag der Abholung);  `none`, wo die Fassung nicht abgefragt ist. -/
def hausabfallAbstand (stichtag : Datum) (tage : Nat) (verlaengert : Bool) : Option Bool :=
  if abstandGilt stichtag then some (hausabfallAbstandZulaessig tage verlaengert) else none

/-- Was für die Biotonnen-Abholung an einem Abstand folgt. -/
inductive Biotonne where
  | zulaessig
  | unzulaessig
  /-- § 5 Abs 3 Satz 4: Bei ordnungsgemäßer Eigenkompostierung hat die Gemeinde nicht abzuholen. -/
  | keineAbholpflicht
  deriving DecidableEq, Repr

/-- § 5 Abs 3 am Stichtag (Tag der Abholung); `none`, wo die Fassung nicht abgefragt ist. -/
def biotonneAbstand (stichtag : Datum) (tage : Nat) (verlangsamt eigenkompostiert : Bool) : Option Biotonne :=
  if !abstandGilt stichtag then none
  else some (
    if eigenkompostiert then .keineAbholpflicht
    else if biotonneAbstandZulaessig tage verlangsamt then .zulaessig else .unzulaessig)

/-- § 5 Abs 5: Abstand der Abholung haushaltsähnlicher Gewerbeabfälle: höchstens 28 Tage, bei Abholung der Biotonnenabfälle höchstens 42.
    `none`, wo die Fassung nicht abgefragt ist oder die Abfallordnung keine Abholung vorsieht (dann nennt der Text keinen Abstand). -/
def gewerbeAbstand (stichtag : Datum) (tage : Nat) (abholungFestgelegt biotonnenAbholung : Bool) : Option Bool :=
  if abstandGilt stichtag && abholungFestgelegt then some (decide (tage ≤ if biotonnenAbholung then 42 else 28)) else none

/-- Bei Eigenkompostierung gibt es für die Biotonne keine Abholpflicht, auch bei einem langen Abstand; ohne sie sind 21 Tage zu lang. -/
theorem ooe_eigenkompost_keine_pflicht :
    biotonneAbstand ⟨2026, 12, 1⟩ 21 false true = some .keineAbholpflicht ∧
      biotonneAbstand ⟨2026, 12, 1⟩ 21 false false = some .unzulaessig ∧
      biotonneAbstand ⟨2026, 12, 1⟩ 14 false false = some .zulaessig := by
  decide

/-- § 5 Abs 5, Grenzen: 28 und 42 Tage; ohne festgelegte Abholung keine Antwort. -/
theorem ooe_gewerbe_grenze :
    gewerbeAbstand ⟨2026, 12, 1⟩ 28 true false = some true ∧ gewerbeAbstand ⟨2026, 12, 1⟩ 29 true false = some false ∧
      gewerbeAbstand ⟨2026, 12, 1⟩ 42 true true = some true ∧ gewerbeAbstand ⟨2026, 12, 1⟩ 43 true true = some false ∧
      gewerbeAbstand ⟨2026, 12, 1⟩ 7 false true = none := by
  decide

/-- § 5 Abs 2: 35 Tage gehen beim Hausabfall nur mit Verlängerung. -/
theorem ooe_hausabfall_verlaengert :
    hausabfallAbstand ⟨2026, 12, 1⟩ 35 true = some true ∧ hausabfallAbstand ⟨2026, 12, 1⟩ 35 false = some false := by
  decide

/-! ## Grenzen -/

theorem hausabfall_grenze :
    hausabfallAbstandZulaessig 28 false = true ∧ hausabfallAbstandZulaessig 29 false = false ∧
      hausabfallAbstandZulaessig 42 true = true ∧ hausabfallAbstandZulaessig 43 true = false := by
  decide

theorem biotonne_grenze :
    biotonneAbstandZulaessig 14 false = true ∧ biotonneAbstandZulaessig 15 false = false ∧
      biotonneAbstandZulaessig 28 true = true ∧ biotonneAbstandZulaessig 29 true = false := by
  decide

/-! ## Sätze -/

/-- Die Verlängerung macht den Hausabfall-Abstand nie strenger: was ohne Verlängerung zulässig ist, ist mit ihr zulässig. -/
theorem hausabfall_verlaengerung_monoton (t : Nat) (h : hausabfallAbstandZulaessig t false = true) :
    hausabfallAbstandZulaessig t true = true := by
  unfold hausabfallAbstandZulaessig at *
  simp at *
  omega

/-- Die Biotonne ist ohne Verlangsamung strenger als der Hausabfall: jeder Abstand, den die Biotonne zulässt, lässt auch der Hausabfall zu. -/
theorem biotonne_strenger_als_hausabfall (t : Nat) (h : biotonneAbstandZulaessig t false = true) :
    hausabfallAbstandZulaessig t false = true := by
  unfold biotonneAbstandZulaessig hausabfallAbstandZulaessig at *
  simp at *
  omega

/-- Ein Abstand von 15 Tagen ist beim Hausabfall zulässig, bei der Biotonne ohne Verlangsamung nicht. -/
theorem biotonne_strenger_beispiel :
    hausabfallAbstandZulaessig 15 false = true ∧ biotonneAbstandZulaessig 15 false = false := by
  decide

/-- Vor der Fassung vom 18. August 2021 sagt das Modell nichts: `none`, auch für einen Abstand, der sonst passt. -/
theorem abstand_vor_fassung :
    hausabfallAbstand ⟨2021, 8, 17⟩ 7 false = none ∧
      hausabfallAbstand ⟨2021, 8, 18⟩ 7 false = some true := by
  decide
/-- Anwendung: 21 Tage sind beim Hausabfall ohne Verlängerung zulässig, also auch mit ihr. -/
example : hausabfallAbstandZulaessig 21 true = true :=
  hausabfall_verlaengerung_monoton 21 (by decide)

/-- Anwendung: was bei der Biotonne mit 14 Tagen zulässig ist, ist es auch beim Hausabfall. -/
example : hausabfallAbstandZulaessig 14 false = true :=
  biotonne_strenger_als_hausabfall 14 (by decide)

end AustrianLawLean.OoeAWG.Sammlung
