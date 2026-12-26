import AustrianLawLean.KtnSHG.Arbeitskraft
/-!
# K-SHG 2021: Soziale Notlage, Subsidiarität und Einsatz der Arbeitskraft (§§ 7 und 10 Abs 1 bis 4)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 7
(`LKT40015146`), § 10 (`LKT40015149`).

Zitate (wörtlich, Auszüge):
* **§ 7 Abs 1 Satz 1:** „Die Leistung der Sozialhilfe setzt eine soziale Notlage voraus.“
* **§ 7 Abs 1 Satz 2:** „Eine soziale Notlage liegt nicht vor, wenn auf Grundlage anderer Gesetze für die Situation der Hilfe
  suchenden Person ausreichend Vorsorge getroffen wurde oder durch andere Gesetze zur Sicherung von Interessen Dritter Zugriffe
  unter das jeweilige Leistungsniveau der Sozialhilfe zugelassen sind.“
* **§ 7 Abs 2 (Auszug):** „2. Ansprüche gegen Dritte nach Maßgabe dieses Gesetzes verfolgt werden“
* **§ 10 Abs 2 Satz 1 (Auszug):** „bei Bezug von Arbeitslosengeld nach den für dieses geltenden Kriterien“
* **§ 10 Abs 4 Satz 1 (Auszug):** „wenn dadurch die Vermittelbarkeit am Arbeitsmarkt ermöglicht oder erhöht wird“

## Geltungsbeginn
Die §§ 7 und 10 gelten unverändert seit 1. Jänner 2021 (das RIS führt nur die Stammfassung); davor `none`.

## Rechtsprechung
Abgefragt am 26. 12. 2026 unter „SHG Krnt 2021“ beim LVwG Kärnten.
* KLVwG-1157/4/2022 (8. September 2022) zu §§ 7 und 8: wie `KtnSHG.Einsatz`.
* KLVwG-820/7/2022 (4. Juli 2022) und KLVwG-94/5/2022 (10. März 2022) zu § 10: Für Menschen mit Behinderung geht das Kärntner
  Chancengleichheitsgesetz vor (Vorrang nicht modelliert). Nach KLVwG-94/5/2022 ist § 10 K-SHG auch im Rahmen des K-ChG anzuwenden.

## Befunde
* **Wer nur wegen eines gesetzlich erlaubten Zugriffs Dritter unter das Sozialhilfeniveau fällt, hat keine soziale Notlage
  (`nur_zugriff_keine_notlage`).**
* **Fehlt auch ohne den Zugriff etwas, ist es offen (`zugriff_sonst_offen`):** § 7 Abs 1 Satz 2 sagt nicht, ob der erlaubte
  Zugriff dann die Notlage für den ganzen Bedarf ausschließt. **Lesart** (nicht gewählt): Er schließt sie ganz aus.
* **Die Befreiung vom Einsatz der Arbeitskraft (§ 10 Abs 5) sagt nichts über die Maßnahmen zur Integration, die § 7 Abs 2 Z 3
  daneben nennt:** Fehlt dort die Bereitschaft, bleibt das Ergebnis offen (`befreit_und_integration`).

## Nicht modelliert
* Was „ausreichend Vorsorge“ und ein zugelassener Zugriff sind (§ 7 Abs 1 Satz 2): Wertungen, Eingaben.
* Die Zumutbarkeit nach dem AlVG selbst und die Bedachtnahme auf Gesundheit, Alter und Betreuungspflichten (§ 10 Abs 2
  Satz 2): Eingabe `arbeitBereit`; der Vorrang des K-ChG.
* § 10 Abs 3 (Umfang der arbeitsmarktbezogenen Leistungen) als eigene Aufzählung; sie gehört zu `arbeitBereit`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 7, 10 Abs 1 bis 4 K-SHG 2021 (soziale Notlage, Subsidiarität, Arbeitsbereitschaft) | `nur_zugriff_keine_notlage`, `befreit_und_integration`
namespace AustrianLawLean.KtnSHG.Notlage
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Fassungen

/-- Die Angaben zu § 7. -/
structure Lage where
  /-- Abs 1 Satz 1: Der Bedarf ist nicht gedeckt. -/
  bedarfUngedeckt : Wertung
  /-- Abs 1 Satz 2: auf Grundlage anderer Gesetze ist für diese Situation ausreichend Vorsorge getroffen. -/
  andereVorsorge : Wertung
  /-- Abs 1 Satz 2: andere Gesetze lassen für diese Situation Zugriffe Dritter unter das Leistungsniveau zu (etwa eine Exekution). -/
  zugriffZugelassen : Wertung
  /-- Ist der Bedarf nur wegen dieser Zugriffe ungedeckt (ohne sie wäre er gedeckt)? -/
  nurWegenZugriffUngedeckt : Wertung
  /-- Abs 2 Z 2: Ansprüche gegen Dritte werden nach Maßgabe des Gesetzes verfolgt. -/
  anspruecheVerfolgt : Wertung
  /-- Abs 2 Z 3, § 10 Abs 1: Bereitschaft zum zumutbaren Einsatz der Arbeitskraft samt arbeitsmarktbezogenen Leistungen. -/
  arbeitBereit : Wertung
  /-- § 10 Abs 5: vom Einsatz der Arbeitskraft befreit (`KtnSHG.Arbeitskraft.befreit`). -/
  befreit : Wertung
  /-- Abs 2 Z 3 letzter Teil: Bereitschaft zu den erforderlichen Maßnahmen zur Integration. -/
  integrationBereit : Wertung

/-- § 7 Abs 1 Satz 2, zweiter Fall: `ja` = der Zugriff schließt die Notlage nicht aus. Ohne zugelassenen Zugriff nicht; kommt die
    Lücke nur vom zugelassenen Zugriff, schließt er aus; sonst sagt der Satz es nicht (`offen`). -/
def keinAusschlussDurchZugriff : Wertung → Wertung → Wertung
  | .nein, _ => ja
  | .ja, .ja => nein
  | _, _ => offen

/-- § 7 Abs 1: soziale Notlage. `none` vor 2021. -/
def sozialeNotlage (stichtag : Datum) (l : Lage) : Option Wertung :=
  (fassung stichtag).map (fun _ => und l.bedarfUngedeckt (und (nicht l.andereVorsorge)
    (keinAusschlussDurchZugriff l.zugriffZugelassen l.nurWegenZugriffUngedeckt)))

/-- § 7 Abs 2 Z 3 mit § 10 Abs 1 und 5: Ist die Bereitschaft gegeben? Wer befreit ist, braucht keine Arbeitsbereitschaft. Ob die
    Befreiung auch die Maßnahmen zur Integration ergreift, sagt das Gesetz nicht: Fehlt dort die Bereitschaft, ist das Ergebnis
    für Befreite offen (**Lesart**). -/
def bereitschaft (stichtag : Datum) (l : Lage) : Option Wertung :=
  (fassung stichtag).map (fun _ =>
    und (oder l.arbeitBereit l.befreit)
      (oder l.integrationBereit (und l.befreit offen)))

/-- § 7: `ja` = die sachlichen Voraussetzungen liegen vor (Notlage, Ansprüche verfolgt, Bereitschaft). `none` vor 2021. -/
def voraussetzungen (stichtag : Datum) (l : Lage) : Option Wertung :=
  match sozialeNotlage stichtag l, bereitschaft stichtag l with
  | some n, some b => some (und n (und l.anspruecheVerfolgt b))
  | _, _ => none

/-- § 7 Abs 2 Z 1: Nur insoweit, als der Bedarf nicht durch eigene Mittel oder einbringliche Leistungen Dritter gedeckt ist. -/
def ungedeckt (bedarfCent mittelCent : Nat) : Nat := bedarfCent - mittelCent

/-- Muster: alle Voraussetzungen erfüllt, ohne Befreiung. -/
def musterLage : Lage :=
  { bedarfUngedeckt := ja, andereVorsorge := nein, zugriffZugelassen := nein, nurWegenZugriffUngedeckt := nein,
    anspruecheVerfolgt := ja, arbeitBereit := ja, befreit := nein, integrationBereit := ja }

theorem ktn_muster_voraussetzungen : voraussetzungen ⟨2026, 1, 1⟩ musterLage = some ja ∧ voraussetzungen ⟨2020, 12, 31⟩ musterLage = none := by
  decide

/-- Kommt die Lücke nur von einem zugelassenen Zugriff, liegt keine Notlage vor. -/
theorem nur_zugriff_keine_notlage (s : Datum) (l : Lage) (h : l.zugriffZugelassen = ja)
    (k : l.nurWegenZugriffUngedeckt = ja) : sozialeNotlage s l = (fassung s).map (fun _ => nein) := by
  simp only [sozialeNotlage, h, k, keinAusschlussDurchZugriff]
  cases fassung s <;> cases l.bedarfUngedeckt <;> cases l.andereVorsorge <;> rfl

/-- Fehlt auch ohne den Zugriff etwas (oder ist das unklar), bleibt das Ergebnis bei ungedecktem Bedarf und ohne andere Vorsorge
    offen. -/
theorem zugriff_sonst_offen (s : Datum) (l : Lage) (h : l.zugriffZugelassen = ja) (k : l.nurWegenZugriffUngedeckt ≠ ja)
    (b : l.bedarfUngedeckt = ja) (v : l.andereVorsorge = nein) :
    sozialeNotlage s l = (fassung s).map (fun _ => offen) := by
  have z : keinAusschlussDurchZugriff l.zugriffZugelassen l.nurWegenZugriffUngedeckt = offen := by
    rw [h]
    cases hk : l.nurWegenZugriffUngedeckt <;> first | (exact absurd hk k) | rfl
  simp only [sozialeNotlage, z, b, v]
  cases fassung s <;> rfl

example : sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with zugriffZugelassen := ja, nurWegenZugriffUngedeckt := ja } = some nein := by decide
example : sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with zugriffZugelassen := ja } = some offen := by decide
example : sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with andereVorsorge := ja } = some nein := by decide
example : sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with zugriffZugelassen := offen, nurWegenZugriffUngedeckt := ja } = some offen := by
  decide
example : sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with nurWegenZugriffUngedeckt := ja } = some ja := by decide
example : sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with bedarfUngedeckt := nein, andereVorsorge := offen } = some nein := by decide

/-- Ohne Befreiung zählt die fehlende Arbeitsbereitschaft; mit Befreiung nicht. Die fehlende Bereitschaft zur Integration schließt
    ohne Befreiung aus und bleibt mit Befreiung offen. -/
theorem befreit_und_integration :
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with arbeitBereit := nein } = some nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with arbeitBereit := nein, befreit := ja } = some ja ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with integrationBereit := nein } = some nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with integrationBereit := nein, befreit := ja } = some offen ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with anspruecheVerfolgt := nein } = some nein := by decide

theorem ungedeckt_grenze : ungedeckt 100000 99999 = 1 ∧ ungedeckt 100000 100000 = 0 ∧ ungedeckt 100000 100001 = 0 := by decide

/-- § 10 Abs 2 Satz 1: Nach welchen Kriterien werden Arbeitsfähigkeit und Zumutbarkeit beurteilt? -/
inductive Massstab where
  | arbeitslosengeld
  | notstandshilfe
  deriving DecidableEq, Repr

/-- § 10 Abs 2: Bei Bezug von Arbeitslosengeld dessen Kriterien, sonst jene der Notstandshilfe (auch ohne jeden Bezug aus der
    Arbeitslosenversicherung). `none` vor 2021. -/
def massstab (stichtag : Datum) (bezugArbeitslosengeld : Bool) : Option Massstab :=
  (fassung stichtag).map (fun _ => if bezugArbeitslosengeld then .arbeitslosengeld else .notstandshilfe)

/-- Ausgewiesen: beide Fälle und vor 2021. -/
theorem massstab_faelle : massstab ⟨2026, 1, 1⟩ true = some .arbeitslosengeld ∧
    massstab ⟨2026, 1, 1⟩ false = some .notstandshilfe ∧ massstab ⟨2020, 12, 31⟩ true = none := by decide

/-- § 10 Abs 4: Darf die Behörde im Bescheid arbeitsqualifizierende Maßnahmen vorsehen? Eine Befugnis, kein Anspruch.
    `vermittelbarkeit` = die Maßnahme ermöglicht oder erhöht die Vermittelbarkeit am Arbeitsmarkt. `befreit`: vom Einsatz der Arbeitskraft befreit (§ 10 Abs 5);
    ob dann trotzdem solche Maßnahmen vorgesehen werden dürfen, sagt Abs 4 nicht (**Lesart**: offen). -/
def massnahmeZulaessig (stichtag : Datum) (vermittelbarkeit befreit : Wertung) : Option Wertung :=
  (fassung stichtag).map (fun _ => und vermittelbarkeit (oder (nicht befreit) offen))

/-- Ohne Befreiung folgt die Befugnis der Wertung; mit Befreiung steht sie nie fest. -/
theorem massnahme_folgt : massnahmeZulaessig ⟨2026, 1, 1⟩ offen nein = some offen ∧
    massnahmeZulaessig ⟨2026, 1, 1⟩ ja nein = some ja ∧ massnahmeZulaessig ⟨2026, 1, 1⟩ nein nein = some nein ∧
    massnahmeZulaessig ⟨2026, 1, 1⟩ ja ja = some offen ∧ massnahmeZulaessig ⟨2026, 1, 1⟩ nein ja = some nein := by decide

end AustrianLawLean.KtnSHG.Notlage
