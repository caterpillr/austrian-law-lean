import AustrianLawLean.FeiertagsruheG.Feiertage
import AustrianLawLean.LAG.Ruhezeit

/-!
# Welcher Tag zählt wofür: die Feiertagsbegriffe nebeneinander

Fassung: RIS, geltende Fassungen am 24. Dezember 2026, CC BY 4.0: ARG § 7 (`NOR40213419`), Feiertagsruhegesetz 1957 Art 1 § 1
(`NOR40213432`), Schulzeitgesetz 1985 § 2 (`NOR40244978`), Geschäftsordnung für die Gerichte I. und II. Instanz § 25 (`NOR40159490`),
AVG § 33 (`NOR40254631`), BAO § 108 (`NOR12043881`), ZPO § 126 (`NOR40138482`), StPO § 84 (`NOR40124598`), Wechselgesetz 1955 Art 72
(`NOR12025884`), Scheckgesetz 1955 Art 55 (`NOR12025970`). Schulzeit der Länder: Burgenland § 48 (`LBG40024839`), Kärnten § 74
(`LKT40016992`), Niederösterreich § 83 (`LNO40062503`), Oberösterreich § 2 (`LOO40023614`), Salzburg § 2 (`LSB40025996`), Steiermark
§ 2 (`LST40029542`), Tirol § 110 (`LTI40047584`), Vorarlberg § 3 (`LVB40042855`), Wien § 56 (`LWI40015345`).

Zitate:
* **§ 2 Abs 4 Z 2 Schulzeitgesetz 1985:** „die Sonntage und gesetzlichen Feiertage, der Allerseelentag, in jedem Bundesland der Festtag des Landespatrons sowie der Landesfeiertag, wenn ein solcher in dem betreffenden Bundesland arbeitsfrei begangen wird;“
* **§ 25 Abs 3 Geschäftsordnung für die Gerichte:** „Als Feiertage im Sinne der §§ 100, 126 und 221 ZPO., des § 30 EO. und des § 84 StPO. gelten die im Feiertagsruhegesetz in seiner jeweiligen Fassung genannten Feiertage.“
* **Art 72 Abs 3 Wechselgesetz 1955:** „Feiertage im Sinne der vorstehenden Absätze sind außer den Sonntagen die nach dem Feiertagsruhegesetz 1957, BGBl. Nr. 153, in der jeweils geltenden Fassung als Feiertage bestimmten Tage; Samstage, der Karfreitag und der 24. Dezember werden den Feiertagen gleichgestellt.“
* **Schulzeit der Länder** (schulfreie Tage der Pflichtschulen):
  * Burgenland: „der Allerseelentag, der 11. November;“
  * Kärnten: „der 19. März, der 10. Oktober und der Allerseelentag“
  * Niederösterreich: „der Allerseelentag, sowie der 15. November (Landesfeiertag);“
  * Oberösterreich: „der Allerseelentag und der 4. Mai;“
  * Steiermark: „der 19. März als Festtag des Landespatrons und der Allerseelentag;“
  * Tirol: „der 19. März (Festtag des Landespatrons),“
  * Wien: „der Allerseelentag sowie der 15. November;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesem Vergleich nicht abgefragt.

## Befunde

* **Gerichte und Feiertagsruhegesetz (`gericht_wie_arbeit`):** Was die Geschäftsordnung der Gerichte „Feiertag“ nennt, sind dieselben Tage
  wie im Arbeitsrecht; der Karfreitag gehört nicht dazu (`karfreitag_getrennt`).
* **Fristen rechnen anders (`fristen_2026`):** Ob eine Frist weiterrückt, hängt vom Verfahren ab: am 24. Dezember im Verwaltungs- und
  Abgabenverfahren und bei Wechsel und Scheck ja, in der Zivil- und Strafprozessordnung nein (`heiligerAbend_getrennt`).
* **Landestage (`landestage_gegen_landarbeit`):** Die schulfreien Landestage sind nicht dieselben wie die sonstigen Feiertage der
  Landarbeit (`AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag`): in Oberösterreich Mai statt Juni, in Salzburg, Tirol und Wien gibt es nur
  den Schultag.

**Annahmen:**

* Der Vergleich fragt je Zweck: Zählt der Tag so wie ein Feiertag (arbeitsfrei nach dem Gesetz, schulfrei, oder Fristende rückt)? Die
  Antwort `none` heißt, dass die Bestimmung den Tag nicht eigens nennt oder es von der Schulart abhängt.
* Beim Landespatron im Verwaltungs- und Abgabenverfahren ist offen, ob er „gesetzlicher Feiertag“ ist; die Bestimmungen nennen ihn nicht.
* Die Tage der Länder stehen für die allgemeinbildenden Pflichtschulen (Burgenland, Wien, Kärnten, Niederösterreich, Oberösterreich,
  Salzburg, Steiermark, Tirol, Vorarlberg).

## Nicht modelliert

* Ersatztage, die nur in manchen Jahren frei sind (Salzburg: 25. September, wenn er auf einen Samstag fällt), Allerseelen, Ferien.
* Berufsschulen, Landwirtschaftsschulen, Verordnungen der Bildungsdirektionen und Kollektivverträge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Feiertagsbegriffe in ARG, FRG, SchZG, Geo, AVG, BAO, ZPO, StPO, WechselG, ScheckG und den Schulzeitgesetzen der Länder | `gericht_wie_arbeit`, `karfreitag_getrennt`, `heiligerAbend_getrennt`, `fristen_2026`, `landestage_gegen_landarbeit`

namespace AustrianLawLean.FeiertagsruheG.Vergleich

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Wofür nach dem Tag gefragt wird. -/
inductive Zweck where
  /-- Arbeitsfreier Feiertag nach § 7 Abs 2 ARG und dem Feiertagsruhegesetz. -/
  | arbeit
  /-- Schulfrei an Bundesschulen (§ 2 Abs 4 Schulzeitgesetz 1985). -/
  | schule
  /-- „Feiertag“ bei Gericht (§ 25 Abs 3 Geschäftsordnung: Zustellung, Tagsatzungen, Exekution). -/
  | gericht
  /-- Fristende im Verwaltungsverfahren (§ 33 Abs 2 AVG). -/
  | verwaltungsfrist
  /-- Fristende und Fälligkeit bei Abgaben (§ 108 Abs 3, § 210 Abs 3 BAO). -/
  | abgabenfrist
  /-- Fristende im Zivilprozess (§ 126 Abs 2 ZPO). -/
  | zivilprozessfrist
  /-- Fristende im Strafprozess (§ 84 Abs 1 Z 5 StPO). -/
  | strafprozessfrist
  /-- Wechsel und Scheck (Art 72 Wechselgesetz, Art 55 Scheckgesetz). -/
  | wechselScheck
  deriving DecidableEq, Repr

/-- Die Tage, über die man stolpert. -/
inductive Streittag where
  | karfreitag
  | samstag
  | heiligerAbend
  | silvester
  | mariaeEmpfaengnis
  | landespatron
  deriving DecidableEq, Repr

/-- Zählt der Tag für diesen Zweck? `none`: nicht eigens geregelt oder von der Schulart abhängig. -/
def zaehlt : Zweck → Streittag → Option Bool
  | .arbeit, .mariaeEmpfaengnis => some true
  | .arbeit, _ => some false
  | .gericht, .mariaeEmpfaengnis => some true
  | .gericht, _ => some false
  | .schule, .samstag => none
  | .schule, _ => some true
  | .verwaltungsfrist, .silvester => some false
  | .verwaltungsfrist, .landespatron => none
  | .verwaltungsfrist, _ => some true
  | .abgabenfrist, .silvester => some false
  | .abgabenfrist, .landespatron => none
  | .abgabenfrist, _ => some true
  | .zivilprozessfrist, .heiligerAbend => some false
  | .zivilprozessfrist, .silvester => some false
  | .zivilprozessfrist, .landespatron => some false
  | .zivilprozessfrist, _ => some true
  | .strafprozessfrist, .heiligerAbend => some false
  | .strafprozessfrist, .silvester => some false
  | .strafprozessfrist, .landespatron => some false
  | .strafprozessfrist, _ => some true
  | .wechselScheck, .silvester => some false
  | .wechselScheck, .landespatron => some false
  | .wechselScheck, _ => some true

/-- Die Gerichte meinen mit „Feiertag“ dieselben Tage wie das Arbeitsrecht. -/
theorem gericht_wie_arbeit (t : Streittag) : zaehlt .gericht t = zaehlt .arbeit t := by
  cases t <;> rfl

/-- Der Karfreitag: kein Feiertag für die Arbeit, aber schulfrei und für die Fristen ein freier Tag. -/
theorem karfreitag_getrennt :
    zaehlt .arbeit .karfreitag = some false ∧ zaehlt .schule .karfreitag = some true ∧
    ∀ z, z ≠ .arbeit → z ≠ .gericht → zaehlt z .karfreitag = some true := by
  refine ⟨rfl, rfl, fun z h₁ h₂ => ?_⟩
  cases z <;> first | rfl | exact absurd rfl h₁ | exact absurd rfl h₂

/-- Der 24. Dezember verschiebt eine Frist im Verwaltungsverfahren, im Zivil- und Strafprozess nicht. -/
theorem heiligerAbend_getrennt :
    zaehlt .verwaltungsfrist .heiligerAbend = some true ∧ zaehlt .zivilprozessfrist .heiligerAbend = some false ∧
    zaehlt .strafprozessfrist .heiligerAbend = some false := by decide

/-- Der 31. Dezember ist nur schulfrei. -/
theorem silvester_nur_schule (z : Zweck) : zaehlt z .silvester = some true ↔ z = .schule := by
  cases z <;> simp [zaehlt]

/-- Außerhalb der Schule sagt jede Bestimmung zum 31. Dezember nein; zum Samstag sagt das Schulzeitgesetz je nach Schulart Verschiedenes. -/
theorem silvester_nein_samstag_je_schulart :
    zaehlt .schule .samstag = none ∧ ∀ z, z ≠ .schule → zaehlt z .silvester = some false := by
  refine ⟨rfl, fun z h => ?_⟩
  cases z <;> first | rfl | exact absurd rfl h

/-- Der 8. Dezember zählt für jeden Zweck. -/
theorem mariaeEmpfaengnis_ueberall (z : Zweck) : zaehlt z .mariaeEmpfaengnis = some true := by
  cases z <;> rfl

/-- Der Landespatron ist schulfrei, sonst nirgends ein Feiertag; die Verwaltungs- und Abgabenbestimmungen nennen ihn nicht. -/
theorem landespatron_nur_schule :
    zaehlt .schule .landespatron = some true ∧ zaehlt .arbeit .landespatron = some false ∧
    zaehlt .gericht .landespatron = some false ∧ zaehlt .verwaltungsfrist .landespatron = none ∧
    zaehlt .abgabenfrist .landespatron = none ∧ zaehlt .zivilprozessfrist .landespatron = some false ∧
    zaehlt .strafprozessfrist .landespatron = some false ∧ zaehlt .wechselScheck .landespatron = some false := by decide

/-- Ein Beispieltag aus dem Jahr 2026 je Streittag (der Landespatron hat keinen gemeinsamen Tag). -/
def beispiel2026 : Streittag → Option Datum
  | .karfreitag => some ⟨2026, 4, 3⟩
  | .samstag => some ⟨2026, 12, 19⟩
  | .heiligerAbend => some ⟨2026, 12, 24⟩
  | .silvester => some ⟨2026, 12, 31⟩
  | .mariaeEmpfaengnis => some ⟨2026, 12, 8⟩
  | .landespatron => none

/-- Die Spalte „Arbeit“ ist die Feiertagsliste des Feiertagsruhegesetzes, die Spalten der Verwaltung und des Zivilprozesses sind die
    freien Tage der Fristenrechnung (`Grundlagen.Fristende`). -/
theorem fristen_2026 (s : Streittag) (d : Datum) (h : beispiel2026 s = some d) :
    zaehlt .arbeit s = some (AustrianLawLean.FeiertagsruheG.Feiertage.istFeiertag d) ∧
    zaehlt .verwaltungsfrist s = some (Regel.avg33.frei (argKalender .offen) true d.toTag) ∧
    zaehlt .zivilprozessfrist s = some (Regel.zpo126.frei (argKalender .offen) true d.toTag) := by
  cases s <;> simp only [beispiel2026, Option.some.injEq, reduceCtorEq] at h <;> subst h <;> decide +kernel

/-! ## Die schulfreien Landestage -/

/-- Die schulfreien Tage je Bundesland als (Monat, Tag), die es nur dort gibt. -/
def landesSchultage : Bundesland → List (Nat × Nat)
  | .burgenland => [(11, 11)]
  | .kaernten => [(3, 19), (10, 10)]
  | .niederoesterreich => [(11, 15)]
  | .oberoesterreich => [(5, 4)]
  | .salzburg => [(9, 24)]
  | .steiermark => [(3, 19)]
  | .tirol => [(3, 19)]
  | .vorarlberg => [(3, 19)]
  | .wien => [(11, 15)]

/-- Ist der Tag im Bundesland ein schulfreier Landestag der Pflichtschulen? -/
def schulfreiLandestag (land : Bundesland) (d : Datum) : Bool := (landesSchultage land).contains (d.monat, d.tag)

/-- Die Tage, wie sie in den zitierten Bestimmungen stehen, als (Monat, Tag). -/
theorem landestage_tabelle :
    landesSchultage .burgenland = [(11, 11)] ∧ landesSchultage .kaernten = [(3, 19), (10, 10)] ∧
    landesSchultage .niederoesterreich = [(11, 15)] ∧ landesSchultage .oberoesterreich = [(5, 4)] ∧
    landesSchultage .salzburg = [(9, 24)] ∧ landesSchultage .steiermark = [(3, 19)] ∧ landesSchultage .tirol = [(3, 19)] ∧
    landesSchultage .vorarlberg = [(3, 19)] ∧ landesSchultage .wien = [(11, 15)] := by decide

/-- Jedes Land hat einen oder zwei solche Tage, Kärnten als einziges zwei. -/
theorem landestage_anzahl (l : Bundesland) :
    (landesSchultage l).length = if l = .kaernten then 2 else 1 := by
  cases l <;> rfl

/-- Keiner dieser Tage liegt 2026 auf einem Feiertag des Feiertagsruhegesetzes. -/
theorem landestage_2026_kein_feiertag (l : Bundesland) :
    ∀ md ∈ landesSchultage l, AustrianLawLean.FeiertagsruheG.Feiertage.istFeiertag ⟨2026, md.1, md.2⟩ = false := by
  cases l <;> decide +kernel

/-- Schultag gegen Landarbeit: In Oberösterreich ist der 4. Mai schulfrei, der sonstige Feiertag der Landarbeit aber der 29. Juni; in
    Salzburg, Tirol und Wien hat die Landarbeit keinen solchen Tag; in der Steiermark kennt sie zusätzlich den 29. Juni. -/
theorem landestage_gegen_landarbeit :
    schulfreiLandestag .oberoesterreich ⟨2026, 5, 4⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .oberoesterreich false ⟨2026, 5, 4⟩ = some false ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .oberoesterreich false ⟨2026, 6, 29⟩ = some true ∧
    schulfreiLandestag .oberoesterreich ⟨2026, 6, 29⟩ = false ∧
    schulfreiLandestag .salzburg ⟨2026, 9, 24⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .salzburg false ⟨2026, 9, 24⟩ = some false ∧
    schulfreiLandestag .tirol ⟨2026, 3, 19⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .tirol false ⟨2026, 3, 19⟩ = some false ∧
    schulfreiLandestag .wien ⟨2026, 11, 15⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .wien false ⟨2026, 11, 15⟩ = some false ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .steiermark false ⟨2026, 6, 29⟩ = some true ∧
    schulfreiLandestag .steiermark ⟨2026, 6, 29⟩ = false := by decide +kernel

end AustrianLawLean.FeiertagsruheG.Vergleich
