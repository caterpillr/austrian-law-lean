import AustrianLawLean.SPG.Erkennungsdienst

/-!
# Darf die Polizei mir DNA abnehmen? (§§ 67, 70 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 67 (`NOR40202139`) und § 70 (`NOR40202142`) in Kraft ab 25. Mai 2018.

* **Strenger als bei Fingerabdrücken:** Es muss um ein Sexualdelikt gehen oder um eine vorsätzliche Tat, bei der die Höchststrafe mindestens ein Jahr beträgt.
* **Dazu eine Prognose für genau diesen Menschen:** Zu befürchten sind weitere gefährliche Angriffe, bei denen er DNA-Spuren hinterlässt.
* **Nur zum Wiedererkennen:** Das Labor darf keine Krankheiten oder Eigenschaften untersuchen und erfährt den Namen nicht.
* **Unverdächtige:** nur, soweit es nötig ist, um vorhandene DNA-Spuren auszuwerten.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 67 und 70 SPG.

* **VfGH E3481/2022** (Dokumentnummer `JFR_20240226_22E03481_01`): Die Prognose muss »aus einer auf den Einzelfall bezogenen Begründung hervorgehen«. Bei einer Frau, die mit dem Auto Widerstand geleistet haben soll, genügte der Hinweis auf fehlende Einsicht nicht.
* **VwGH Ro 2022/04/0002** (Dokumentnummer `JWR_2022040002_20250320J01`): Es genügt, dass die Tat »mit mindestens bis zu einem Jahr Freiheitsstrafe bedroht ist«. Gemeint ist die Höchststrafe.
* **VwGH Ra 2021/01/0267** (Dokumentnummer `JWR_2021010267_20210915L01`): § 67 Abs 1 ist gegenüber § 65 Abs 1 »lex specialis«. Nötig sind der Verdacht und die Erwartung, dass der Betroffene bei weiteren Angriffen Spuren hinterlässt.
* **VfGH G76/12** (Dokumentnummer `JFR_20130312_13G00076_01`): Die frühere Fassung war verfassungswidrig, weil sie »selbst Vorsatztaten der leichtesten Vermögenskriminalität« erfasste.
* **OGH 3 Ob 2/12h** (Dokumentnummer `JJR_20120118_OGH0002_0030OB00002_12H0000_001`): Solche DNA-Daten dürfen »nicht zur Verwertung in einem Abstammungsverfahren ausgefolgt werden«.
* **VwGH 2006/01/0369** (Dokumentnummer `JWR_2006010369_20080904X01`): Die Auswertung von Spuren auf einem Glas im Auftrag des Gerichts war »keine der Sicherheitspolizei zurechenbare erkennungsdienstliche Maßnahme«.
* **EuGH C-205/21, C-80/23, C-371/24:** Die Behörde muss für jeden Einzelfall prüfen, ob genetische Daten unbedingt erforderlich sind (`SPG/Erkennungsdienst`).

## Befunde

* **Ein Jahr Strafdrohung** (`spg_dna_strafdrohung`): Gemeint ist die Höchststrafe. Bei sechs Monaten, etwa beim einfachen Diebstahl, darf die Polizei keine DNA zur Vorbeugung abnehmen.
* **Zwei Prognosen** (`spg_dna_prognose`): Es genügt nicht, dass weitere Taten drohen. Der Betroffene müsste dabei auch Spuren hinterlassen.
* **Nicht zur bloßen Feststellung der Identität** (`spg_dna_andere`): Wer sich nicht ausweisen kann, muss nach dem SPG keine DNA abgeben.

## Auslegung

* **DNA nur zur Identität** (§ 65 Abs 3): § 67 nennt diesen Fall nicht. Weil § 67 für DNA die speziellere Regel ist (VwGH Ra 2021/01/0267), antwortet das Modell `nein`.
* **Sexualdelikt:** Dafür verlangt das Gesetz keine Mindeststrafe.
* **Unbedingt erforderlich:** wie bei Fingerabdrücken eine Voraussetzung jeder Abnahme (§ 51 Abs 1 SPG, § 39 DSG, Art 10 der Richtlinie (EU) 2016/680).
* **Vermisste und Leichen:** Aufforderung und Bescheid gibt es für sie nicht (`schritt = none`).
* **Aufklärung einer Tat:** Für den Vergleich mit einer Tatortspur gilt die Strafprozessordnung (`StPO/IdentitaetKoerperlicheUntersuchung`), nicht § 67.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Sie gilt so seit 25. Mai 2018; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* Löschen der DNA-Daten (`SPG/ErkennungsdienstLoeschung`).
* Vertrag mit dem Labor nach dem Datenschutzgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67, 70 SPG; VfGH E3481/2022, G76/12; VwGH Ro 2022/04/0002, Ra 2021/01/0267; EuGH C-205/21; OGH 3 Ob 2/12h | `spg_dna_strafdrohung`, `spg_dna_prognose`, `spg_dna_andere`, `spg_dna_ablauf`, `spg_dna_labor`, `spg_dna_spurenevidenz`

namespace AustrianLawLean.SPG.DnaUntersuchung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Erkennungsdienst (Verdachtslage Anlass Befuerchtung Aufenthalt Schritt naechsterSchritt anLeiche)

/-- Der Verdacht, auf den sich die DNA-Abnahme stützt. -/
structure Dnaverdacht where
  lage : Verdachtslage
  /-- Strafbare Handlung gegen die sexuelle Integrität und Selbstbestimmung. -/
  sexualdelikt : Wertung
  /-- Höchststrafe in Monaten; `none`: lebenslang. -/
  hoechststrafe : Option Nat
  /-- Wegen der Tat oder der Persönlichkeit sind weitere gefährliche Angriffe zu befürchten, begründet für diesen Menschen. -/
  weitereAngriffe : Wertung
  /-- Dabei wird er wohl Spuren hinterlassen, an denen man ihn durch die DNA wiedererkennt. -/
  dabeiSpuren : Wertung
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 1, VwGH Ro 2022/04/0002: Ist die Tat schwer genug? Die Höchststrafe muss mindestens ein Jahr betragen, außer bei Sexualdelikten. -/
def Dnaverdacht.schwerGenug (d : Dnaverdacht) : Wertung := oder d.sexualdelikt (ofBool (match d.hoechststrafe with | none => true | some n => decide (12 ≤ n)))

/-- Warum die Polizei DNA ermitteln will. -/
inductive Dnaanlass where
  | verdacht (d : Dnaverdacht)
  /-- Ein Unverdächtiger hatte Gelegenheit, Spuren zu hinterlassen. `notwendig`: um vorhandene DNA-Spuren auszuwerten. -/
  | spurenAussortieren (vorsatztat gelegenheit notwendig : Wertung)
  /-- Nur um festzustellen, wer jemand ist. -/
  | nurIdentitaet
  /-- Ein Vermisster (§ 65a). -/
  | vermisst (b : Befuerchtung) (tatsachen : Wertung)
  /-- Eine Leiche (§ 66). -/
  | leiche (identitaetStehtFest spurenEinesAngriffs vermutlichVonIhm : Wertung)
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 1 und 2, Abs 1a: Trägt der Anlass?
    * @key p67/abs1/satz1
    * @key p67/abs1/satz2
    * @key p67/abs1a -/
def Dnaanlass.traegt : Dnaanlass → Wertung
  | .verdacht d => und d.lage.besteht (und d.schwerGenug (und d.weitereAngriffe d.dabeiSpuren))
  | .spurenAussortieren vorsatztat gelegenheit notwendig => (Anlass.spurenAussortieren vorsatztat gelegenheit notwendig).traegt
  | .nurIdentitaet => nein
  | .vermisst b tatsachen => b.vermisstenspuren tatsachen
  | .leiche fest spuren vonIhm => anLeiche fest spuren vonIhm

/-- §§ 67, 29, 51 Abs 1: Darf die Polizei die DNA ermitteln? `unbedingtErforderlich`: wie bei `Erkennungsdienst.darfBehandeln`. -/
def darfErmitteln (a : Dnaanlass) (unbedingtErforderlich : Wertung) : Wertung := und a.traegt unbedingtErforderlich

/-- § 67 Abs 1 Satz 3: Der Ablauf bei Verdächtigen und Unverdächtigen ist derselbe wie bei Fingerabdrücken (§§ 65 Abs 4, 77). Für Vermisste und Leichen gibt es keinen solchen Ablauf (`none`).
    * @key p67/abs1/satz3 -/
def schritt (a : Dnaanlass) (unbedingtErforderlich : Wertung) (aufgefordertMitGrund machtMit : Bool) (wo : Aufenthalt) : Option Schritt := match a with
  | .vermisst .. | .leiche .. => none
  | _ => some (naechsterSchritt (darfErmitteln a unbedingtErforderlich) aufgefordertMitGrund machtMit wo)

/-! ## Labor -/

inductive Auswertung where
  | wiedererkennung
  /-- Krankheiten, Herkunft, Aussehen oder andere Eigenschaften. -/
  | eigenschaften
  /-- Verwandtschaft, zum Beispiel für ein Pflegschaftsverfahren. -/
  | abstammung
  deriving DecidableEq, Repr

/-- § 67 Abs 2 Satz 1: Darf die DNA dafür ausgewertet werden?
    * @key p67/abs2/satz1 -/
def Auswertung.erlaubt : Auswertung → Bool
  | .wiedererkennung => true
  | .eigenschaften | .abstammung => false

/-- Was an das Labor geht. -/
structure Laborauftrag where
  /-- Das Labor ist Auftragsverarbeiter und nicht die Polizei selbst. -/
  auftragsverarbeiter : Bool
  gesamtesMaterial : Bool
  /-- Name, Geburtsdatum und andere Identitätsdaten sind dabei. -/
  mitIdentitaetsdaten : Bool
  deriving DecidableEq, Repr

/-- § 67 Abs 2 Satz 2: Ist der Auftrag richtig?
    * @key p67/abs2/satz2 -/
def Laborauftrag.richtig (l : Laborauftrag) : Bool := l.auftragsverarbeiter && l.gesamtesMaterial && !l.mitIdentitaetsdaten

/-- Was der Vertrag mit dem Labor vorschreibt. -/
structure Laborvertrag where
  nurBereicheZurWiedererkennung : Bool
  /-- Das Material wird vernichtet, wenn die Polizei die Daten löschen muss. -/
  vernichtungBeiLoeschung : Bool
  deriving DecidableEq, Repr

/-- § 67 Abs 3: Genügt der Vertrag?
    * @key p67/abs3 -/
def Laborvertrag.genuegt (v : Laborvertrag) : Bool := v.nurBereicheZurWiedererkennung && v.vernichtungBeiLoeschung

/-! ## Spuren der Polizei selbst -/

/-- § 70 Satz 1: Darf das Innenministerium Fingerabdrücke oder DNA in der Spurenausscheidungsevidenz speichern? `organDerBehoerde`: Der Betroffene arbeitet für eine Sicherheitsbehörde. `regelmaessigGelegenheit`: Er kann im Beruf regelmäßig Spuren an Tatorten hinterlassen.
    * @key p70/t1/satz1 -/
def inSpurenevidenz (organDerBehoerde : Bool) (regelmaessigGelegenheit : Wertung) : Wertung := und (ofBool organDerBehoerde) regelmaessigGelegenheit

inductive Evidenzzweck where
  /-- Spuren der eigenen Leute aussortieren. -/
  | spurenAussortieren
  | anderer
  deriving DecidableEq, Repr

/-- § 70 Satz 2: Darf die Evidenz dafür verwendet werden?
    * @key p70/t1/satz2 -/
def Evidenzzweck.erlaubt : Evidenzzweck → Bool
  | .spurenAussortieren => true
  | .anderer => false

/-! ## Sätze -/

/-- Verdacht einer vorsätzlichen Tat mit bis zu einem Jahr Haft; weitere Angriffe mit Spuren sind zu befürchten. -/
def beispielDna : Dnaverdacht := ⟨⟨ja, false, ja⟩, nein, some 12, ja, ja⟩

/-- Befund: Ein Jahr Höchststrafe genügt, elf Monate nicht. Bei Sexualdelikten kommt es auf die Strafe nicht an. -/
theorem spg_dna_strafdrohung :
    darfErmitteln (.verdacht beispielDna) ja = ja ∧ darfErmitteln (.verdacht { beispielDna with hoechststrafe := some 11 }) ja = nein ∧ darfErmitteln (.verdacht { beispielDna with hoechststrafe := some 6 }) ja = nein ∧
    darfErmitteln (.verdacht { beispielDna with hoechststrafe := none }) ja = ja ∧ darfErmitteln (.verdacht { beispielDna with hoechststrafe := some 6, sexualdelikt := ja }) ja = ja := by
  decide

/-- Befund: Verdacht, weitere Angriffe und Spuren dabei: Fehlt eines, ist die Abnahme nicht erlaubt. Auch hier muss sie unbedingt erforderlich und verhältnismäßig sein. -/
theorem spg_dna_prognose :
    darfErmitteln (.verdacht { beispielDna with weitereAngriffe := nein }) ja = nein ∧ darfErmitteln (.verdacht { beispielDna with dabeiSpuren := nein }) ja = nein ∧
    darfErmitteln (.verdacht { beispielDna with lage := ⟨nein, false, ja⟩ }) ja = nein ∧ darfErmitteln (.verdacht { beispielDna with lage := ⟨ja, false, nein⟩ }) ja = nein ∧
    darfErmitteln (.verdacht { beispielDna with dabeiSpuren := offen }) ja = offen ∧ darfErmitteln (.verdacht beispielDna) nein = nein := by
  decide

/-- Befund: Unverdächtige nur zum Aussortieren von Spuren. Zur bloßen Feststellung der Identität gar nicht. Bei Vermissten und Leichen wie bei Fingerabdrücken. -/
theorem spg_dna_andere :
    darfErmitteln (.spurenAussortieren ja ja ja) ja = ja ∧ darfErmitteln (.spurenAussortieren ja ja nein) ja = nein ∧ darfErmitteln .nurIdentitaet ja = nein ∧
    darfErmitteln (.vermisst .suizid ja) ja = ja ∧ darfErmitteln (.vermisst .anderes ja) ja = nein ∧ darfErmitteln (.leiche nein nein nein) ja = ja ∧ darfErmitteln (.leiche ja nein nein) ja = nein := by
  decide

/-- Zuerst die Aufforderung mit Grund, dann der Bescheid. Trägt der Anlass nicht, gibt es keinen. Bei Vermissten und Leichen gibt es diesen Ablauf nicht. -/
theorem spg_dna_ablauf :
    schritt (.verdacht beispielDna) ja false false .inFreiheit = some .auffordern ∧ schritt (.verdacht beispielDna) ja true false .inFreiheit = some .bescheid ∧
    schritt (.verdacht beispielDna) ja true false .zurVernehmungDa = some .pflichtOhneBescheid ∧ schritt (.verdacht { beispielDna with hoechststrafe := some 6 }) ja true false .inFreiheit = some .nichtErlaubt ∧
    schritt (.spurenAussortieren ja ja ja) ja false false .inFreiheit = some .auffordern ∧ schritt .nurIdentitaet ja false false .inFreiheit = some .nichtErlaubt ∧
    schritt (.vermisst .suizid ja) ja true false .inFreiheit = none ∧ schritt (.leiche nein nein nein) ja true false .inFreiheit = none := by
  decide

/-- Nur zum Wiedererkennen. Das Labor bekommt das ganze Material, aber keinen Namen, und muss es bei Löschung vernichten. -/
theorem spg_dna_labor :
    Auswertung.wiedererkennung.erlaubt = true ∧ Auswertung.eigenschaften.erlaubt = false ∧ Auswertung.abstammung.erlaubt = false ∧
    (Laborauftrag.mk true true false).richtig = true ∧ (Laborauftrag.mk true true true).richtig = false ∧ (Laborauftrag.mk false true false).richtig = false ∧ (Laborauftrag.mk true false false).richtig = false ∧
    (Laborvertrag.mk true true).genuegt = true ∧ (Laborvertrag.mk false true).genuegt = false ∧ (Laborvertrag.mk true false).genuegt = false := by
  decide

/-- In der Spurenausscheidungsevidenz stehen nur eigene Leute, und nur zum Aussortieren von Spuren. -/
theorem spg_dna_spurenevidenz :
    inSpurenevidenz true ja = ja ∧ inSpurenevidenz true nein = nein ∧ inSpurenevidenz false ja = nein ∧ Evidenzzweck.spurenAussortieren.erlaubt = true ∧ Evidenzzweck.anderer.erlaubt = false := by
  decide

end AustrianLawLean.SPG.DnaUntersuchung
