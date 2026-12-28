import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Spitäler an der Grenze und Organspende (§§ 3c bis 3f KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 3c (`NOR40179622`), § 3d (`NOR40211918`), § 3e (`NOR40143493`), § 3f (`NOR40143494`).

* **Abteilung jenseits der Grenze:** Ein österreichisches Spital nahe der Grenze darf einzelne Abteilungen im Nachbarland unterbringen. Dafür braucht es die Genehmigung der Landesregierung.
* **Was für Patienten gleich bleibt:** Behandelt wird nur durch Personal des österreichischen Spitals und mindestens nach österreichischem Standard. Für den Vertrag gilt österreichisches Recht, und man kann in Österreich klagen.
* **Ausländisches Spital in Österreich:** Es behandelt dort nur seine eigenen Patienten mit eigenem Personal.
* **Organspende:** Spitäler, die Organe entnehmen oder verpflanzen, müssen den Weg jedes Organs lückenlos dokumentieren und die Unterlagen mindestens 30 Jahre aufheben.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 3c gilt in dieser Fassung seit 24. Februar 2016, § 3d seit 16. Jänner 2019, §§ 3e und 3f seit 14. Dezember 2012. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §3c`, `§3d`, `§3e` und `§3f`. Es gab nur einen Treffer.

* **OGH 28. 3. 2012, 7 Ob 15/12z** (RS0127804): § 3d erlaubt keine Unterbringung nach dem Unterbringungsgesetz im Ausland. Eine zwangsweise Überstellung in ein ausländisches Spital ist damit nicht möglich.

## Zweifel

* **Beginn der 30 Jahre:** Das Gesetz nennt ihn nicht. `nochAufheben` rechnet ab dem Tag, den man eingibt. Vorsichtig ist der Tag des letzten Eintrags.
* **Nach 30 Jahren:** Das Gesetz sagt „mindestens“. Ob danach weiter aufzuheben ist, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p3c: Forschung und Lehre in Universitätskliniken.
* @nicht-modelliert 10010285/p3e/abs2: mobile Teams für die Entnahme.
* @nicht-modelliert 10010285/p3e/abs3/satz1: Inhalt des Qualitätssystems.
* @nicht-modelliert 10010285/p3f/abs2: Prüfung vor der Transplantation nach dem Organtransplantationsgesetz.
* @nicht-modelliert 10010285/p3f/abs3/satz1: Inhalt des Qualitätssystems.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3c bis 3f KAKuG: Abteilungen im Nachbarland, Entnahmeeinheiten, Transplantationszentren, Unterlagen 30 Jahre | `abteilung_im_ausland_nur_mit_schutz`, `keine_zwangsunterbringung_im_ausland`, `organunterlagen_30_jahre`

namespace AustrianLawLean.KAKuG.OrganeUndAusland

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Eine Abteilung eines österreichischen Spitals im Nachbarland. -/
structure Auslandsabteilung where
  /-- Beide Häuser liegen nahe der Staatsgrenze. -/
  beideGrenznah : Wertung
  /-- Nur einzelne Abteilungen, diese aber zur Gänze. -/
  einzelneZurGaenze : Bool
  standardMindestensOesterreich : Wertung
  /-- In den Verordnungen nach § 23 oder § 24 G-ZG vorgesehen. -/
  imPlan : Bool
  finanzierungBeruecksichtigt : Wertung
  oesterreichischesRechtUndGericht : Bool
  /-- Es behandelt nur Personal des österreichischen Spitals unter dessen Leitung. -/
  nurEigenesPersonal : Bool
  deriving DecidableEq, Repr

/-- § 3d Abs 1: Sind alle Voraussetzungen für die Genehmigung nachgewiesen? -/
def voraussetzungenErfuellt (a : Auslandsabteilung) : Wertung :=
  und (ofBool (a.einzelneZurGaenze && a.imPlan && a.oesterreichischesRechtUndGericht && a.nurEigenesPersonal))
    (und a.beideGrenznah (und a.standardMindestensOesterreich a.finanzierungBeruecksichtigt))

/-- § 3d Abs 1: Darf die Landesregierung genehmigen? „Nur dann“: Fehlt eine Voraussetzung, darf sie es nicht. Sonst sagt das Gesetz nicht, dass sie es muss, das Ergebnis ist `offen`.
    * @key 10010285/p3d/abs1 -/
def genehmigen (a : Auslandsabteilung) : Wertung := if voraussetzungenErfuellt a = .nein then .nein else .offen

/-- § 3d Abs 2: Muss sie eine erteilte Genehmigung widerrufen, weil eine Voraussetzung fehlt oder weggefallen ist?
    * @key 10010285/p3d/abs2 -/
def widerrufen (a : Auslandsabteilung) : Wertung := nicht (voraussetzungenErfuellt a)

/-- § 3d Abs 3: Ist diese Behandlung in der österreichischen Außenstelle eines ausländischen Spitals zulässig? `eigenerPatient`: Patient des ausländischen Spitals. `eigenesPersonalUndLeitung`: dessen Personal unter dessen Leitung.
    * @key 10010285/p3d/abs3 -/
def aussenstelleDarfBehandeln (eigenerPatient eigenesPersonalUndLeitung : Bool) : Bool := eigenerPatient && eigenesPersonalUndLeitung

/-- Warum jemand in der Auslandsabteilung ist. -/
inductive Aufenthalt where
  | freiwillig
  /-- Zwangsweise nach dem Unterbringungsgesetz. -/
  | unterbringung
  deriving DecidableEq, Repr

/-- § 3d in der Auslegung des OGH (7 Ob 15/12z): Kann dieser Aufenthalt in einer genehmigten Auslandsabteilung auf § 3d gestützt werden? -/
def deckt3d : Aufenthalt → Bool
  | .freiwillig => true
  | .unterbringung => false

/-- § 3e Abs 1: Ist das Haus eine Entnahmeeinheit? `organeBereitstellen`: Es führt die Bereitstellung von Organen durch oder koordiniert sie.
    * @key 10010285/p3e/abs1 -/
def entnahmeeinheit (rechtskraeftigBewilligt organeBereitstellen : Bool) : Bool := rechtskraeftigBewilligt && organeBereitstellen

/-- § 3f Abs 1: Ist das Haus ein Transplantationszentrum? Die Bewilligung des Landes muss Transplantationen umfassen.
    * @key 10010285/p3f/abs1 -/
def transplantationszentrum (transplantiert bewilligungUmfasstDas : Bool) : Bool := transplantiert && bewilligungUmfasstDas

/-- § 3e Abs 3 und § 3f Abs 3: Müssen die Unterlagen über den Weg eines Organs an diesem Tag noch aufgehoben werden? `ab`: Tag, ab dem man rechnet.
    * @key 10010285/p3e/abs3/satz2
    * @key 10010285/p3f/abs3/satz2 -/
def nochAufheben (ab heute : Datum) : Wertung := if heute.le (ab.plusJahre 30) then .ja else .offen

/-- Alle Voraussetzungen sind erfüllt. -/
def muster : Auslandsabteilung := ⟨.ja, true, .ja, true, .ja, true, true⟩

/-- **Abteilung im Nachbarland:** Fehlt nur ein Punkt, darf das Land nicht genehmigen und muss eine erteilte Genehmigung widerrufen. -/
theorem abteilung_im_ausland_nur_mit_schutz :
    genehmigen muster = .offen ∧ widerrufen muster = .nein ∧
    [{ muster with beideGrenznah := .nein }, { muster with einzelneZurGaenze := false }, { muster with standardMindestensOesterreich := .nein }, { muster with imPlan := false }, { muster with finanzierungBeruecksichtigt := .nein }, { muster with oesterreichischesRechtUndGericht := false }, { muster with nurEigenesPersonal := false }].all
      (fun a => genehmigen a == .nein && widerrufen a == .ja) = true ∧
    genehmigen { muster with standardMindestensOesterreich := .offen } = .offen ∧ widerrufen { muster with standardMindestensOesterreich := .offen } = .offen := by decide

/-- **Außenstelle eines ausländischen Spitals:** Sie darf nur eigene Patienten mit eigenem Personal behandeln. -/
theorem auslaendisches_spital_nur_eigene_patienten :
    aussenstelleDarfBehandeln true true = true ∧ aussenstelleDarfBehandeln false true = false ∧ aussenstelleDarfBehandeln true false = false := by decide

/-- **Kein Zwang über die Grenze:** Eine Unterbringung gegen den Willen ist in der Auslandsabteilung nicht möglich. -/
theorem keine_zwangsunterbringung_im_ausland : deckt3d .freiwillig = true ∧ deckt3d .unterbringung = false := by decide

/-- **Organe entnehmen und verpflanzen:** Beides setzt eine Bewilligung voraus. -/
theorem organe_nur_mit_bewilligung :
    entnahmeeinheit true true = true ∧ entnahmeeinheit false true = false ∧ entnahmeeinheit true false = false ∧ transplantationszentrum true true = true ∧ transplantationszentrum true false = false ∧ transplantationszentrum false true = false := by decide

/-- **Unterlagen zur Organspende:** mindestens 30 Jahre. Danach sagt das Gesetz nichts. -/
theorem organunterlagen_30_jahre :
    nochAufheben ⟨2027, 3, 1⟩ ⟨2057, 3, 1⟩ = .ja ∧ nochAufheben ⟨2027, 3, 1⟩ ⟨2057, 3, 2⟩ = .offen := by decide +kernel

end AustrianLawLean.KAKuG.OrganeUndAusland
