import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Pflichtschablone

/-!
# Gruppengrößen in Oberösterreichs Kinderbildungs- und -betreuungseinrichtungen (§ 7 Oö. KBBG)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 13. Dezember 2026, am 22. Dezember 2026 erneut mit
der Gesamtfassung verglichen (CC BY 4.0). Oö. Kinderbildungs- und
-betreuungsgesetz (Oö. KBBG, Gesetzesnummer 20000460): § 7 (`LOO40024980`, seit 24. Mai 2024, mit dem Vermerk ‚bis 2028-08-31‘ im
RIS; die Fassung ab 1. September 2028 ist als `LOO40026859` kundgemacht und gilt am Stichtag 13. Dezember 2026 nicht), Artikel III
Abs 5 LGBl Nr 56/2023 (`LOO40024232`) und Artikel II Abs 4 LGBl Nr 45/2024 (`LOO40024978`).

Zitate:
* **§ 7 Abs 1 (Tabelle, im RIS-Text in einer Zeile):** „Organisationsform mindestens höchstens 1. Krabbelstubengruppe 6 10 2.
  Kindergartengruppe 10 21 3. Hortgruppe 10 23 4. Alterserweiterte Kindergartengruppe mit höchstens fünf Kindern unter drei
  Jahren 11 18 5. Alterserweiterte Kindergartengruppe mit höchstens neun Kindern im volksschulpflichtigen Alter 11 21 6.
  Alterserweiterte Kindergartengruppe mit höchstens fünf Kindern im volksschulpflichtigen Alter und höchstens fünf Kindern
  unter drei Jahren 12 20 7. Integrationsgruppe in einer Krabbelstube 6 8 8. Integrationsgruppe in einem Kindergarten oder
  Hort mit einem Kind mit Beeinträchtigung 10 20 9. Integrationsgruppe in einem Kindergarten oder Hort mit zwei bis vier
  Kindern mit Beeinträchtigung 10 15 10. Heilpädagogische Gruppe 5 12 11. Heilpädagogische Gruppe mit Kindern mit
  schwerster Beeinträchtigung 5 8 12. Alterserweiterte heilpädagogische Kindergartengruppe 6 8“
* **Anmerkung zu § 7 Abs 1 (Übergang):** „Für Z 2 (Kindergartengruppen) und Z 5 (alterserweiterte Kindergartengruppe mit
  höchstens neun Kindern im volksschulpflichtigen Alter) beträgt die zulässige Zahl der Kinder bis 31. August 2025 höchstens 23
  und bis 31. August 2028 höchstens 22 (vgl. dazu die Übergangsbestimmung im Artikel III Abs. 5 des LGBl.Nr. 56/2023)“
* **Artikel III Abs 5 LGBl Nr 56/2023:** „Abweichend von Art. I Z 15 beträgt die zulässige Zahl der Kinder bis 31. August 2025
  höchstens 23 und bis 31. August 2028 höchstens 22.“
* **§ 7 Abs 4:** „Übersteigt die Anzahl der Kinder, welche die Kinderbildungs- und -betreuungseinrichtung besuchen, die jeweilige
  Gruppenhöchstzahl, sind die Kinder auf mehrere Gruppen aufzuteilen, soweit nicht Abs. 5 bis 7 anzuwenden sind. Dabei ist darauf
  zu achten, dass möglichst gleich große Gruppen entstehen.“
* **§ 7 Abs 5 Z 1:** „In einer Krabbelstubengruppe dürfen zwei Plätze zwischen jeweils zwei Kindern geteilt werden; es dürfen aber
  nicht mehr als zehn Kinder gleichzeitig betreut werden.“
* **§ 7 Abs 6:** „In den Gruppen einer Kinderbildungs- und -betreuungseinrichtung ist mit Zustimmung der Bildungsdirektion eine
  Überschreitung der zulässigen Kinderhöchstzahl um maximal zwei Kinder zulässig, wenn die Notwendigkeit der Überschreitung auf
  Grund der Berufstätigkeit, Arbeitssuche oder Ausbildung der Eltern oder auf Grund sonstiger familiärer oder sozialer Verhältnisse
  gegeben ist und die personellen und räumlichen Voraussetzungen eine Überschreitung zulassen. In alterserweiterten Gruppen mit
  Kindern unter drei Jahren und in Integrationsgruppen darf maximal um ein Kind überschritten werden, wobei die maximale Zahl
  der Kinder mit Beeinträchtigung und der unter dreijährigen Kinder nicht überschritten werden darf.“
* **§ 7 Abs 7 Satz 1:** „Eine Überschreitung, die in einem besonders begründeten Einzelfall über das im Abs. 6 definierte Ausmaß
  hinausgeht, bedarf einer Zustimmung der Bildungsdirektion.“
* **§ 7 Abs 8 Satz 1:** „Eine Unterschreitung der Mindestzahl ist nur mit Zustimmung der Bildungsdirektion zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "OöKBBG §7"` beim Landesverwaltungsgericht (Lvwg) und
`"Kinderbildungs- und -betreuungsgesetz"` bei VwGH, VfGH und Lvwg: zu § 7 keine Rechtsprechung (die zwei Rechtssätze des
LVwG Oberösterreich vom 21. und 27. Mai 2019 betreffen §§ 12, 15 und 28 und die Elternbeitragsverordnung). Alles hier ist Wortlaut
oder Lesart.

## Befunde

* **Die Höchstzahl sinkt nach dem Stichtag (`hoechst_fallend`, `kindergartengruppe_hoechstzahl_stufen`):** Für
  Kindergartengruppen und alterserweiterte Gruppen mit höchstens neun Kindern im volksschulpflichtigen Alter gilt 23 bis
  einschließlich 31. August 2025, 22 bis einschließlich 31. August 2028, danach 21. Die Höchstzahl wird mit dem Datum nie größer
  (für jedes Paar von Stichtagen).
* **Plätze teilen statt Gruppen teilen (`krabbelstube_teilung_grenzen`, `vs_teilung_grenzen`):** Nach Abs 5 dürfen mehr Kinder
  angemeldet sein, als gleichzeitig betreut werden; in der Krabbelstube bei zwei geteilten Plätzen, solange höchstens zehn Kinder
  gleichzeitig da sind. Elf gleichzeitig Betreute deckt Abs 5 nicht.
* **Aufteilen führt zu kleinen Gruppen (`aufteilung_unter_mindest_formen`, `elf_krabbelkinder`):** § 7 Abs 4 verlangt bei Überschreiten der
  Höchstzahl möglichst gleich große Gruppen, soweit nicht Abs 5 bis 7 anzuwenden sind. **Unter der Annahme** der gleichmäßigen Aufteilung
  auf zwei Gruppen derselben Organisationsform (§ 7 Abs 4 schreibt die Form nicht vor; ohne Abs 5 bis 7) unterschreitet bei 7 der 12 Organisationsformen die kleinere Gruppe die Mindestzahl, sobald
  genau ein Kind über der Höchstzahl liegt (Stichtag 13. Dezember 2026; etwa elf Krabbelstubenkinder ohne geteilte Plätze: Gruppen zu
  6 und 5). Dann bleibt die Überschreitung nach Abs 6 oder die Zustimmung nach Abs 8.
* **Aufteilung hält die Höchstzahl (`aufteilung_haelt_hoechstzahl`):** Die gleichmäßige Aufteilung auf `gruppenzahl` Gruppen
  überschreitet die Höchstzahl in keiner Gruppe (für jede positive Höchstzahl und jede Kinderzahl).
* **Überschreitung in alterserweiterten Gruppen (`alterserweitert_u3_entscheidet`):** Ob um eins oder um zwei überschritten werden darf,
  hängt davon ab, ob Kinder unter drei Jahren tatsächlich in der Gruppe sind, nicht von der Organisationsform allein.

**Annahmen:** (1) Der Stichtag ist der Tag, an dem die Gruppe geführt wird; „bis 31. August 2025“ schließt den 31. August ein. (2) Die
Übergangshöchstzahl 23/22 gilt für Z 2 und Z 5 (Anmerkung zu Abs 1) und bei der Teilung von Plätzen nach Abs 5 Z 3 für die gleichzeitig
Betreuten (Anmerkung zu Abs 5, Artikel II Abs 4 LGBl Nr 45/2024). Artikel III Abs 5 LGBl Nr 56/2023 nennt die Gruppen nicht selbst; dass er
Z 2 und Z 5 meint, sagt nur die Anmerkung des RIS. (3) Die geteilten Plätze nach Abs 5 sind Plätze innerhalb der
Höchstzahl; das Modell prüft die Zahl der geteilten Plätze und der gleichzeitig Betreuten, nicht die Zahl der Angemeldeten.
`belegung` zählt die Kinder der Gruppe (§ 7 Abs 1: ‚Zahl der Kinder pro Gruppe‘, Abs 4) ohne geteilte Plätze; auf die gleichzeitig
Anwesenden kommt es nur beim Teilen nach Abs 5 an.
(4) `gruppenzahl` ist die kleinste Zahl von Gruppen, die ausreicht; der Text sagt nur „auf mehrere Gruppen“.
(5) Die alterserweiterte heilpädagogische Gruppe (Z 12) zählt bei der Überschreitung nach `kinderUnterDrei`: eins nur, wenn Kinder unter
drei Jahren tatsächlich in der Gruppe sind.

## Nicht modelliert

* Aufnahme der Kinder, Bewilligung, Aufsicht (§ 25) und Finanzierung (6. Abschnitt) der Einrichtungen sowie Strafen.
* Die Zustimmung der Bildungsdirektion selbst und ihre Voraussetzungen (Abs 6 Satz 1: Notwendigkeit, personelle und räumliche
  Voraussetzungen; Abs 7 Satz 2; Abs 8 Satz 2): nur als Ausgang `unterMindestzahl` bzw. `ueberHoechstzahl` benannt.
* Dass bei Überschreitung nach Abs 6 Satz 2 die maximale Zahl der Kinder mit Beeinträchtigung und der unter dreijährigen Kinder nicht
  überschritten werden darf (Gruppenzusammensetzung).
* Die Zusammensetzung der Gruppen (Abs 1 Z 4 bis 6 und 8, 9: Höchstzahlen einzelner Kindergruppen), Abs 2 bis 3a (Alter in Krabbelstube
  und alterserweiterten Gruppen) und Abs 3b (Integrationsgruppe als alterserweiterte Gruppe: niedrigere Höchstzahl).
* Die Fassung ab 1. September 2028 (`LOO40026859`, am 22. Dezember 2026 gelesen) wird nicht eigens modelliert: Gegenüber der geltenden
  Fassung entfallen nach diesem Vergleich nur die Übergangsanmerkungen; die Höchstzahlen ab diesem Tag sind die der Tabelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Oö. KBBG mit Übergangsrecht LGBl 56/2023, 45/2024 | `hoechst_fallend`, `mindest_le_hoechst`, `krabbelstube_teilung_grenzen`, `aufteilung_haelt_hoechstzahl`, `aufteilung_unter_mindest_formen`

namespace AustrianLawLean.OoeKBBG.Gruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Organisationsformen der Tabelle in § 7 Abs 1, Z 1 bis 12. -/
inductive Form where
  /-- Z 1. -/
  | krabbelstube
  /-- Z 2. -/
  | kindergarten
  /-- Z 3. -/
  | hort
  /-- Z 4: Alterserweiterte Kindergartengruppe mit höchstens fünf Kindern unter drei Jahren. -/
  | alterserweitertU3
  /-- Z 5: Alterserweiterte Kindergartengruppe mit höchstens neun Kindern im volksschulpflichtigen Alter. -/
  | alterserweitertVs
  /-- Z 6: Alterserweiterte Kindergartengruppe mit höchstens fünf Kindern im volksschulpflichtigen Alter und höchstens fünf Kindern
      unter drei Jahren. -/
  | alterserweitertVsU3
  /-- Z 7: Integrationsgruppe in einer Krabbelstube. -/
  | integrationKrabbelstube
  /-- Z 8: Integrationsgruppe in einem Kindergarten oder Hort mit einem Kind mit Beeinträchtigung. -/
  | integrationEinKind
  /-- Z 9: Integrationsgruppe in einem Kindergarten oder Hort mit zwei bis vier Kindern mit Beeinträchtigung. -/
  | integrationZweiBisVier
  /-- Z 10: Heilpädagogische Gruppe. -/
  | heilpaedagogisch
  /-- Z 11: Heilpädagogische Gruppe mit Kindern mit schwerster Beeinträchtigung. -/
  | heilpaedagogischSchwerste
  /-- Z 12: Alterserweiterte heilpädagogische Kindergartengruppe. -/
  | alterserweitertHeilpaedagogisch
  deriving DecidableEq, Repr

/-- Alle zwölf Formen (Z 1 bis 12). -/
def Form.alle : List Form :=
  [.krabbelstube, .kindergarten, .hort, .alterserweitertU3, .alterserweitertVs, .alterserweitertVsU3,
   .integrationKrabbelstube, .integrationEinKind, .integrationZweiBisVier, .heilpaedagogisch,
   .heilpaedagogischSchwerste, .alterserweitertHeilpaedagogisch]

/-- § 7 Abs 1, Spalte „mindestens“. -/
def Form.mindest : Form → Nat
  | .krabbelstube => 6
  | .kindergarten => 10
  | .hort => 10
  | .alterserweitertU3 => 11
  | .alterserweitertVs => 11
  | .alterserweitertVsU3 => 12
  | .integrationKrabbelstube => 6
  | .integrationEinKind => 10
  | .integrationZweiBisVier => 10
  | .heilpaedagogisch => 5
  | .heilpaedagogischSchwerste => 5
  | .alterserweitertHeilpaedagogisch => 6

/-- Die Höchstzahl der Tabelle ohne die Übergangsregel (Spalte „höchstens“ des § 7 Abs 1; Z 2 und Z 5 mit 21). -/
def Form.hoechstTabelle : Form → Nat
  | .krabbelstube => 10
  | .kindergarten => 21
  | .hort => 23
  | .alterserweitertU3 => 18
  | .alterserweitertVs => 21
  | .alterserweitertVsU3 => 20
  | .integrationKrabbelstube => 8
  | .integrationEinKind => 20
  | .integrationZweiBisVier => 15
  | .heilpaedagogisch => 12
  | .heilpaedagogischSchwerste => 8
  | .alterserweitertHeilpaedagogisch => 8

/-- § 7 Abs 1 mit der Anmerkung (Artikel III Abs 5 LGBl Nr 56/2023): Für Z 2 und Z 5 beträgt die Höchstzahl bis einschließlich 31. August
    2025 höchstens 23, bis einschließlich 31. August 2028 höchstens 22, danach 21; alle anderen Formen haben den Wert der Tabelle.
    Gemeint für Stichtage ab 1. September 2023 (Geltung der Tabelle); für frühere liefert die Funktion keinen historischen Stand. -/
def Form.hoechst (f : Form) (stichtag : Datum) : Nat :=
  match f with
  | .kindergarten | .alterserweitertVs =>
    if Datum.le stichtag ⟨2025, 8, 31⟩ then 23 else if Datum.le stichtag ⟨2028, 8, 31⟩ then 22 else 21
  | _ => f.hoechstTabelle

/-- Befund: Die Höchstzahl wird mit späterem Stichtag nie größer (für jede Form und jedes Paar von Stichtagen). -/
theorem hoechst_fallend (f : Form) (d1 d2 : Datum) (h : Datum.le d1 d2 = true) :
    f.hoechst d2 ≤ f.hoechst d1 := by
  cases f <;> simp only [Form.hoechst, Form.hoechstTabelle, Nat.le_refl]
  all_goals
    by_cases a2 : Datum.le d2 ⟨2025, 8, 31⟩ = true
    · simp [a2, Pflichtschablone.le_trans h a2]
    · by_cases b2 : Datum.le d2 ⟨2028, 8, 31⟩ = true
      · by_cases a1 : Datum.le d1 ⟨2025, 8, 31⟩ = true <;> simp [a2, b2, a1, Pflichtschablone.le_trans h b2]
      · by_cases a1 : Datum.le d1 ⟨2025, 8, 31⟩ = true <;> by_cases b1 : Datum.le d1 ⟨2028, 8, 31⟩ = true <;>
          simp [a2, b2, a1, b1]

/-- Beispiel: Die Höchstzahl der Kindergartengruppe an den Grenzen der Stufen, beidseitig: 23 am 31. August 2025, 22 am 1. September 2025,
    22 am 31. August 2028, 21 am 1. September 2028. -/
theorem kindergartengruppe_hoechstzahl_stufen :
    Form.hoechst .kindergarten ⟨2025, 8, 31⟩ = 23 ∧ Form.hoechst .kindergarten ⟨2025, 9, 1⟩ = 22 ∧
    Form.hoechst .kindergarten ⟨2028, 8, 31⟩ = 22 ∧ Form.hoechst .kindergarten ⟨2028, 9, 1⟩ = 21 := by decide

/-- Beispiel: Z 5 hat dieselben Stufen; die Hortgruppe (Z 3) hat keine Übergangsregel. -/
theorem andere_formen_stufen :
    Form.hoechst .alterserweitertVs ⟨2026, 12, 13⟩ = 22 ∧ Form.hoechst .hort ⟨2026, 12, 13⟩ = 23 ∧
    Form.hoechst .hort ⟨2029, 1, 1⟩ = 23 := by decide

/-- Zu jedem Stichtag und jeder Form ist die Mindestzahl nicht größer als die Höchstzahl (die Tabelle ist mit den Übergangsstufen in
    sich stimmig). -/
theorem mindest_le_hoechst (f : Form) (d : Datum) : f.mindest ≤ f.hoechst d := by
  cases f <;> simp only [Form.mindest, Form.hoechst, Form.hoechstTabelle] <;> (try split) <;> (try split) <;> omega

/-- § 7 Abs 1: Die zwölf Paare aus Mindest- und Höchstzahl der Tabelle (ohne Übergangsregel), Z 1 bis 12. -/
theorem tabelle_mindest_hoechst : Form.alle.map (fun f => (f.mindest, f.hoechstTabelle)) =
    [(6, 10), (10, 21), (10, 23), (11, 18), (11, 21), (12, 20), (6, 8), (10, 20), (10, 15), (5, 12), (5, 8), (6, 8)] := by decide

/-! ## Überschreitung und Unterschreitung (Abs 6 bis 8) -/

/-- § 7 Abs 6 Satz 1 und 2: Um wie viele Kinder die Höchstzahl mit Zustimmung der Bildungsdirektion überschritten werden darf: um
    höchstens eins in Integrationsgruppen (Z 7 bis 9) und in alterserweiterten Gruppen (Z 4, 5, 6, 12), die tatsächlich Kinder unter drei
    Jahren haben (`kinderUnterDrei`), sonst um höchstens zwei. -/
def Form.ueberschreitung (f : Form) (kinderUnterDrei : Bool) : Nat :=
  match f with
  | .integrationKrabbelstube | .integrationEinKind | .integrationZweiBisVier => 1
  | .alterserweitertU3 | .alterserweitertVs | .alterserweitertVsU3 | .alterserweitertHeilpaedagogisch =>
    if kinderUnterDrei then 1 else 2
  | _ => 2

/-- Eine Integrationsgruppe darf um höchstens ein Kind überschritten werden, gleich ob Kinder unter drei Jahren da sind. -/
theorem integration_ueberschreitung_unabhaengig (u : Bool) :
    Form.ueberschreitung .integrationKrabbelstube u = 1 ∧ Form.ueberschreitung .integrationEinKind u = 1 ∧
    Form.ueberschreitung .integrationZweiBisVier u = 1 := ⟨rfl, rfl, rfl⟩

/-- § 7 Abs 6: Das Ausmaß der Überschreitung je Form, ohne und mit Kindern unter drei Jahren. -/
theorem tabelle_ueberschreitung : Form.alle.map (fun f => (f.ueberschreitung false, f.ueberschreitung true)) =
    [(2, 2), (2, 2), (2, 2), (2, 1), (2, 1), (2, 1), (1, 1), (1, 1), (1, 1), (2, 2), (2, 2), (2, 1)] := by decide

/-- Die Lage einer Gruppe mit `n` Kindern nach § 7. Es gibt keinen Ausgang ‚unzulässig‘: Jede Abweichung ist nur mit Zustimmung der
    Bildungsdirektion möglich (Abs 6 bis 8; deren Voraussetzungen und ihr Vorliegen sind hier nicht modelliert). -/
inductive Belegung where
  /-- Mindestzahl bis Höchstzahl: nach der Gesamtzahl ohne Zustimmung; die Zusammensetzung der Gruppe ist nicht geprüft. -/
  | regulaer
  /-- Abs 8: Unterschreitung der Mindestzahl, nur mit Zustimmung der Bildungsdirektion. -/
  | unterMindestzahl
  /-- Abs 6: Überschreitung der Höchstzahl im Ausmaß des Abs 6 (um eins oder zwei), mit Zustimmung der Bildungsdirektion. -/
  | ueberHoechstzahl
  /-- Abs 7: Überschreitung über das Ausmaß des Abs 6 hinaus, im besonders begründeten Einzelfall mit Zustimmung. -/
  | ueberAbs6
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 6 bis 8: Die Lage einer Gruppe der Form `f` mit `n` Kindern am `stichtag`, ohne Teilung von
    Plätzen (Abs 5, `teilungErlaubt`; Annahme 3). `kinderUnterDrei`: in der Gruppe sind Kinder unter drei Jahren (Abs 6 Satz 2). -/
def belegung (f : Form) (stichtag : Datum) (kinderUnterDrei : Bool) (n : Nat) : Belegung :=
  if n < f.mindest then .unterMindestzahl
  else if n ≤ f.hoechst stichtag then .regulaer
  else if n ≤ f.hoechst stichtag + f.ueberschreitung kinderUnterDrei then .ueberHoechstzahl
  else .ueberAbs6

/-- Ausgewiesen (entfaltet `belegung`): Ohne Teilung von Plätzen ist `regulaer` genau, wer zwischen Mindest- und Höchstzahl liegt. -/
theorem belegung_regulaer_gdw (f : Form) (d : Datum) (u : Bool) (n : Nat) :
    belegung f d u n = .regulaer ↔ f.mindest ≤ n ∧ n ≤ f.hoechst d := by
  unfold belegung
  by_cases a : n < f.mindest <;> by_cases b : n ≤ f.hoechst d <;> by_cases c : n ≤ f.hoechst d + f.ueberschreitung u <;>
    simp [a, b, c] <;> omega

/-- Die vier Ausgänge teilen die Kinderzahlen lückenlos auf; ob die Zustimmung zu erteilen ist, sagt das Modell nicht. -/
theorem belegung_total (f : Form) (d : Datum) (u : Bool) (n : Nat) :
    (n < f.mindest ∧ belegung f d u n = .unterMindestzahl) ∨
    (f.mindest ≤ n ∧ n ≤ f.hoechst d ∧ belegung f d u n = .regulaer) ∨
    (f.hoechst d < n ∧ n ≤ f.hoechst d + f.ueberschreitung u ∧ belegung f d u n = .ueberHoechstzahl) ∨
    (f.hoechst d + f.ueberschreitung u < n ∧ belegung f d u n = .ueberAbs6) := by
  have h := mindest_le_hoechst f d
  unfold belegung
  by_cases a : n < f.mindest <;> by_cases b : n ≤ f.hoechst d <;> by_cases c : n ≤ f.hoechst d + f.ueberschreitung u <;>
    simp [a, b, c] <;> omega

/-- Beispiel (Grenzen beidseitig, Krabbelstubengruppe, Höchstzahl 10, Überschreitung um zwei): 5 Kinder unter der Mindestzahl, 6 und 10
    regulär, 11 und 12 Überschreitung nach Abs 6, 13 darüber (Abs 7). -/
theorem krabbelstube_grenzen :
    belegung .krabbelstube ⟨2026, 12, 13⟩ true 5 = .unterMindestzahl ∧ belegung .krabbelstube ⟨2026, 12, 13⟩ true 6 = .regulaer ∧
    belegung .krabbelstube ⟨2026, 12, 13⟩ true 10 = .regulaer ∧ belegung .krabbelstube ⟨2026, 12, 13⟩ true 11 = .ueberHoechstzahl ∧
    belegung .krabbelstube ⟨2026, 12, 13⟩ true 12 = .ueberHoechstzahl ∧ belegung .krabbelstube ⟨2026, 12, 13⟩ true 13 = .ueberAbs6 := by
  decide

/-- Beispiel (Integrationsgruppe Z 9, Höchstzahl 15, Überschreitung nur um eins): 16 Kinder noch nach Abs 6, 17 nach Abs 7. -/
theorem integration_ueberschreitung_eins :
    belegung .integrationZweiBisVier ⟨2026, 12, 13⟩ false 15 = .regulaer ∧
    belegung .integrationZweiBisVier ⟨2026, 12, 13⟩ false 16 = .ueberHoechstzahl ∧
    belegung .integrationZweiBisVier ⟨2026, 12, 13⟩ false 17 = .ueberAbs6 := by decide

/-- Beispiel (Z 4, Höchstzahl 18): Mit Kindern unter drei Jahren ist bei 20 Kindern Abs 6 überschritten, ohne solche Kinder nicht. -/
theorem alterserweitert_u3_entscheidet :
    belegung .alterserweitertU3 ⟨2026, 12, 13⟩ true 19 = .ueberHoechstzahl ∧
    belegung .alterserweitertU3 ⟨2026, 12, 13⟩ true 20 = .ueberAbs6 ∧
    belegung .alterserweitertU3 ⟨2026, 12, 13⟩ false 20 = .ueberHoechstzahl ∧
    belegung .alterserweitertVsU3 ⟨2026, 12, 13⟩ true 22 = .ueberAbs6 ∧
    belegung .alterserweitertVs ⟨2026, 12, 13⟩ false 24 = .ueberHoechstzahl ∧
    belegung .alterserweitertHeilpaedagogisch ⟨2026, 12, 13⟩ true 10 = .ueberAbs6 := by decide

/-- Beispiel (Kindergartengruppe, Übergangsstufen): 22 Kinder sind am 31. August 2025 und am 1. September 2025 regulär (Höchstzahl 23
    bzw. 22), am 1. September 2028 nur mit Zustimmung (Höchstzahl 21); 23 Kinder sind am 31. August 2025 regulär, am 1. September 2025 nur
    mit Zustimmung (Z 5 ebenso). -/
theorem kindergartengruppe_22_kinder :
    belegung .kindergarten ⟨2025, 8, 31⟩ false 22 = .regulaer ∧ belegung .kindergarten ⟨2025, 9, 1⟩ false 22 = .regulaer ∧
    belegung .kindergarten ⟨2028, 9, 1⟩ false 22 = .ueberHoechstzahl ∧
    belegung .kindergarten ⟨2025, 8, 31⟩ false 23 = .regulaer ∧ belegung .kindergarten ⟨2025, 9, 1⟩ false 23 = .ueberHoechstzahl ∧
    belegung .alterserweitertVs ⟨2025, 8, 31⟩ false 23 = .regulaer ∧
    belegung .alterserweitertVs ⟨2025, 9, 1⟩ false 23 = .ueberHoechstzahl := by decide

/-! ## Teilung von Plätzen (Abs 5) -/

/-- Die fünf Fälle des § 7 Abs 5, in denen Plätze geteilt werden dürfen. -/
inductive Teilung where
  /-- Z 1: Krabbelstubengruppe, zwei Plätze. -/
  | krabbelstube
  /-- Z 2: alterserweiterte Kindergartengruppe mit höchstens fünf Kindern unter drei Jahren, maximal zwei Plätze zwischen Kindern unter
      drei Jahren. -/
  | alterserweitertU3
  /-- Z 3: alterserweiterte Kindergartengruppe mit Kindern im volksschulpflichtigen Alter und keinen Kindern unter drei Jahren, fünf
      Plätze, sofern es die räumlichen Voraussetzungen zulassen. -/
  | alterserweitertVs
  /-- Z 4: Hortgruppe, fünf Plätze. -/
  | hort
  /-- Z 5: heilpädagogische Hortgruppe, zwei Plätze. -/
  | heilpaedagogischerHort
  deriving DecidableEq, Repr

/-- § 7 Abs 5: Wie viele Plätze geteilt werden dürfen. -/
def Teilung.plaetze : Teilung → Nat
  | .krabbelstube | .alterserweitertU3 | .heilpaedagogischerHort => 2
  | .alterserweitertVs | .hort => 5

/-- § 7 Abs 5: Wie viele Kinder höchstens gleichzeitig betreut werden dürfen; bei Z 3 bis 31. August 2025 23 und bis 31. August 2028 22
    (Anmerkung, Artikel II Abs 4 LGBl Nr 45/2024). -/
def Teilung.gleichzeitigHoechst (t : Teilung) (stichtag : Datum) : Nat :=
  match t with
  | .krabbelstube => 10
  | .alterserweitertU3 => 18
  | .alterserweitertVs => Form.hoechst .alterserweitertVs stichtag
  | .hort => 23
  | .heilpaedagogischerHort => 12

/-- § 7 Abs 5: Ist die Belegung mit `geteilt` geteilten Plätzen und `gleichzeitig` gleichzeitig betreuten Kindern erlaubt? `uebrige`
    ist die Wertung der übrigen Voraussetzungen der Ziffer (Z 2: die Teilenden sind unter drei Jahre alt und die Zusammensetzung nach
    Z 4 der Tabelle gewahrt; Z 3: keine Kinder unter drei Jahren und die Räume lassen es zu; Z 1, 4 und 5 nennen keine). Die
    Mindestzahl (Abs 8) prüft `belegung`, nicht diese Funktion, ebenso nicht die Höchstzahl 8 der Z 11 bei Kindern mit schwerster
    Beeinträchtigung in einer heilpädagogischen Hortgruppe. -/
def teilungErlaubt (t : Teilung) (stichtag : Datum) (geteilt gleichzeitig : Nat) (uebrige : Wertung) : Wertung :=
  if geteilt ≤ t.plaetze ∧ gleichzeitig ≤ t.gleichzeitigHoechst stichtag then
    (match t with
    | .alterserweitertU3 | .alterserweitertVs => uebrige
    | _ => .ja)
  else .nein

/-- § 7 Abs 5 Z 1 beidseitig: Zwei geteilte Plätze bei zehn gleichzeitig Betreuten sind erlaubt, drei geteilte Plätze oder elf
    gleichzeitig Betreute nicht. -/
theorem krabbelstube_teilung_grenzen :
    teilungErlaubt .krabbelstube ⟨2026, 12, 13⟩ 2 10 .offen = .ja ∧
    teilungErlaubt .krabbelstube ⟨2026, 12, 13⟩ 3 10 .offen = .nein ∧
    teilungErlaubt .krabbelstube ⟨2026, 12, 13⟩ 2 11 .offen = .nein := by decide

/-- Beispiel (Z 3, Übergang): 23 gleichzeitig Betreute am 31. August 2025 noch erlaubt, am 1. September 2025 nicht; ohne Wertung der Räume
    bleibt es offen. -/
theorem vs_teilung_grenzen :
    teilungErlaubt .alterserweitertVs ⟨2025, 8, 31⟩ 5 23 .ja = .ja ∧
    teilungErlaubt .alterserweitertVs ⟨2025, 9, 1⟩ 5 23 .ja = .nein ∧
    teilungErlaubt .alterserweitertVs ⟨2025, 9, 1⟩ 5 22 .offen = .offen ∧
    teilungErlaubt .alterserweitertVs ⟨2028, 9, 1⟩ 5 22 .ja = .nein := by decide

/-- Beispiel (Z 2, 4 und 5 des Abs 5): je die Grenze der geteilten Plätze und der gleichzeitig Betreuten. -/
example : teilungErlaubt .alterserweitertU3 ⟨2026, 12, 13⟩ 2 18 .ja = .ja ∧
    teilungErlaubt .alterserweitertU3 ⟨2026, 12, 13⟩ 2 19 .ja = .nein ∧
    teilungErlaubt .hort ⟨2026, 12, 13⟩ 5 23 .offen = .ja ∧ teilungErlaubt .hort ⟨2026, 12, 13⟩ 6 23 .offen = .nein ∧
    teilungErlaubt .hort ⟨2026, 12, 13⟩ 5 24 .offen = .nein ∧
    teilungErlaubt .heilpaedagogischerHort ⟨2026, 12, 13⟩ 2 12 .offen = .ja ∧
    teilungErlaubt .heilpaedagogischerHort ⟨2026, 12, 13⟩ 2 13 .offen = .nein := by decide

/-! ## Aufteilen auf mehrere Gruppen (Abs 4) -/

/-- § 7 Abs 4 Satz 1: Auf wie viele Gruppen sind `n` Kinder aufzuteilen, wenn jede höchstens `h` Kinder haben darf (kleinste
    Gruppenzahl)? Für `h = 0` ist das Ergebnis 0 (Lean-Konvention, ohne Bedeutung im Gesetz). -/
def gruppenzahl (n h : Nat) : Nat := (n + h - 1) / h

/-- `gruppenzahl n h` ist die kleinste ausreichende Gruppenzahl: Jede Zahl `k` von Gruppen, die alle Kinder fasst, ist mindestens so groß. -/
theorem gruppenzahl_minimal (n h k : Nat) (hh : 0 < h) (hk : n ≤ k * h) : gruppenzahl n h ≤ k := by
  unfold gruppenzahl
  have : (n + h - 1) / h < k + 1 := by
    rw [Nat.div_lt_iff_lt_mul hh, Nat.add_mul, Nat.one_mul]
    omega
  omega

/-- § 7 Abs 4 Satz 2 („möglichst gleich große Gruppen“): Die größte Gruppe bei gleichmäßiger Aufteilung von `n` Kindern auf `k` Gruppen;
    dieselbe aufrundende Teilung wie `gruppenzahl`. -/
def groessteGruppe (n k : Nat) : Nat := gruppenzahl n k

/-- Die kleinste Gruppe bei gleichmäßiger Aufteilung von `n` Kindern auf `k` Gruppen. -/
def kleinsteGruppe (n k : Nat) : Nat := n / k

/-- Befund: Die kleinste Gruppenzahl reicht für die Höchstzahl: `gruppenzahl n h` Gruppen zu je höchstens `h` Kindern fassen alle `n` Kinder. -/
theorem gruppenzahl_reicht (n h : Nat) (hh : 0 < h) : n ≤ gruppenzahl n h * h := by
  unfold gruppenzahl
  have h1 := Nat.div_add_mod (n + h - 1) h
  have h2 := Nat.mod_lt (n + h - 1) hh
  rw [Nat.mul_comm] at h1
  omega

/-- Befund: Bei gleichmäßiger Aufteilung auf `gruppenzahl n h` Gruppen hat keine Gruppe mehr als `h` Kinder (für jede positive
    Höchstzahl und jede Kinderzahl). -/
theorem aufteilung_haelt_hoechstzahl (n h : Nat) (hh : 0 < h) :
    groessteGruppe n (gruppenzahl n h) ≤ h := by
  by_cases hn : n = 0
  · subst hn
    have h0 : (h - 1) / h = 0 := Nat.div_eq_of_lt (by omega)
    simp [groessteGruppe, gruppenzahl, h0]
  · have hk : 0 < gruppenzahl n h := by
      unfold gruppenzahl
      apply Nat.div_pos <;> omega
    have hr := gruppenzahl_reicht n h hh
    have hr' : n ≤ h * gruppenzahl n h := by rw [Nat.mul_comm]; exact hr
    unfold groessteGruppe
    change (n + gruppenzahl n h - 1) / gruppenzahl n h ≤ h
    have : (n + gruppenzahl n h - 1) / gruppenzahl n h < h + 1 := by
      rw [Nat.div_lt_iff_lt_mul hk]
      rw [Nat.add_mul, Nat.one_mul]
      omega
    omega

/-- Gleichmäßige Aufteilung der Kinder einer Form auf zwei Gruppen derselben Organisationsform, wenn die Höchstzahl um genau ein Kind überschritten ist: Liegt die
    kleinere Gruppe unter der Mindestzahl? -/
def halbierungUnterMindest (f : Form) (d : Datum) : Bool :=
  decide (kleinsteGruppe (f.hoechst d + 1) 2 < f.mindest)

/-- Befund (Stichtag 13. Dezember 2026): Bei 7 der 12 Formen führt die gleichmäßige Aufteilung von ‚Höchstzahl plus eins‘ Kindern auf
    zwei Gruppen derselben Organisationsform zu einer Gruppe unter der Mindestzahl, und zwar bei Krabbelstube, alterserweiterter Gruppe mit Kindern unter drei
    Jahren (Z 4 und Z 6), Integrationsgruppen in Krabbelstube und mit zwei bis vier Kindern mit Beeinträchtigung sowie bei den
    heilpädagogischen Formen mit schwerster Beeinträchtigung und der alterserweiterten heilpädagogischen Gruppe. Unter der Annahme
    des Dateikopfs (gleichmäßige Aufteilung, ohne Abs 5 bis 7). -/
theorem aufteilung_unter_mindest_formen :
    (Form.alle.filter (fun f => halbierungUnterMindest f ⟨2026, 12, 13⟩)) =
      [.krabbelstube, .alterserweitertU3, .alterserweitertVsU3, .integrationKrabbelstube, .integrationZweiBisVier,
       .heilpaedagogischSchwerste, .alterserweitertHeilpaedagogisch] := by decide

/-- Beispiel: 11 Kinder in einer Krabbelstube. Die Höchstzahl 10 ist überschritten; zwei Krabbelstubengruppen ergeben 6 und 5 Kinder, die kleinere
    liegt unter der Mindestzahl 6 (Abs 8: nur mit Zustimmung); eine einzige Gruppe mit 11 gleichzeitig Betreuten ist eine Überschreitung nach Abs 6 (Abs 5 Z 1 hilft
    dabei nicht, `krabbelstube_teilung_grenzen`). -/
theorem elf_krabbelkinder :
    gruppenzahl 11 10 = 2 ∧ groessteGruppe 11 2 = 6 ∧ kleinsteGruppe 11 2 = 5 ∧
    belegung .krabbelstube ⟨2026, 12, 13⟩ true (kleinsteGruppe 11 2) = .unterMindestzahl ∧
    belegung .krabbelstube ⟨2026, 12, 13⟩ true 11 = .ueberHoechstzahl := by decide

/-- Gegenbeispiel zur Annahme: Bei einer Kindergartengruppe (Höchstzahl 22 am 13. Dezember 2026) ergibt ‚Höchstzahl plus eins‘ zwei
    Gruppen mit 11 und 12 Kindern, beide mindestens bei der Mindestzahl 10: Dort ist die Aufteilung unproblematisch. -/
theorem dreiundzwanzig_kindergartenkinder :
    gruppenzahl 23 22 = 2 ∧ kleinsteGruppe 23 2 = 11 ∧
    belegung .kindergarten ⟨2026, 12, 13⟩ false (kleinsteGruppe 23 2) = .regulaer := by decide

/-- Beispiele zu den allgemeinen Sätzen: `hoechst_fallend` und `gruppenzahl_minimal` an Zahlen. -/
example : Form.hoechst .kindergarten ⟨2028, 9, 1⟩ ≤ Form.hoechst .kindergarten ⟨2026, 12, 13⟩ :=
  hoechst_fallend .kindergarten ⟨2026, 12, 13⟩ ⟨2028, 9, 1⟩ (by decide)

example : gruppenzahl 45 21 ≤ 3 := gruppenzahl_minimal 45 21 3 (by decide) (by decide)

end AustrianLawLean.OoeKBBG.Gruppen
