import AustrianLawLean.WrKGG.Verordnung

/-!
# Wiener Kindergartenverordnung: Ausstattung, Raumgrößen und Nachsicht (§§ 4 bis 8, 10 WKGVO)

Fassung: RIS, Fassung vom 28. Dezember 2026, CC BY 4.0. Wiener Kindergartenverordnung – WKGVO, LGBl. für Wien Nr. 29/2003, zuletzt
geändert durch LGBl. für Wien Nr. 5/2024 (Gesetzesnummer `20000264`).
Fassung: § 4 (`LWI40009915`, ab 10. Mai 2014), § 5 (`LWI40004987`, ab 9. Juli 2003), § 6 (`LWI40009917`, ab 10. Mai 2014), §
7 (`LWI40009918`, ab 10. Mai 2014), § 8 (`LWI40009919`, ab 10. Mai 2014), § 10 (`LWI40009921`, ab 10. Mai 2014) WKGVO,
Gesetzesnummer `20000264`.

Zitate:
* **§ 5 WKGVO:** „Für jedes in einer Gruppe betreute Kind muss das Mindestausmaß an bespielbarer Bodenfläche 3 m2
  betragen.“
* **§ 6 Abs 2 WKGVO:** „Die Raumtemperatur hat während der Öffnungszeit mindestens 21° C zu betragen.“
* **§ 8 Abs 5 WKGVO:** „Das Kochen von Speisen ist in Küchenzellen (§ 4 Abs. 6 Z 1) nicht gestattet.“
* **§ 10 WKGVO (Einleitung):** „Bei Kindergärten gemäß § 16 Abs. 2 des Wiener Kindergartengesetzes kann gemäß § 16 Abs.
  3 des Wiener Kindergartengesetzes von folgenden Bestimmungen Nachsicht erteilt werden, wenn die Erfüllung der
  Anforderungen wirtschaftlich unzumutbar ist:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 5 (Raumgrößen) hat im RIS nur eine Fassung, gültig ab 9. Juli 2003 (`LWI40004987`). Für §§ 4, 6, 7, 8 und 10 gilt die gelesene
Fassung seit 10. Mai 2014; frühere Fassungen wurden nicht gelesen. `flaecheReicht` und `raeumeErfuellt` nehmen einen `stichtag`
und antworten davor `none`, `flaecheReicht` schon bis 1. März 2006: So lange hatten Kindergärten mit einer Altbewilligung Zeit,
der Verordnung zu entsprechen (§ 16 Abs 3 WKGG, `LWI40015684`). Eine bis 31. Dezember 2012 erteilte Nachsicht von der Bodenfläche
(§ 16 Abs 3a WKGG) berücksichtigt `flaecheReicht` nicht. Die übrigen Funktionen beschreiben die oben genannten Fassungen und sagen nichts über frühere Zeiten.
Kindergärten nach dem früheren Kindertagesheimrecht: § 10 (Nachsicht) und `nachsichtMoeglich`.

## Rechtsprechung

Siehe `WrKGG.Verordnung`: Keine gelesene Entscheidung legt §§ 4 bis 8 oder 10 WKGVO aus.

## Befunde

* **Die Fläche begrenzt die Gruppe zusätzlich zur Höchstzahl (`gruppenflaeche_grenze`, `hoechstens_nach_beidem`):** Eine
  Kindergartengruppe mit 25 Kindern braucht mindestens 75 m² bespielbare Bodenfläche.
* **Familiengruppe ohne Kinder unter zwei Jahren braucht keinen Wickeltisch (`wickel_folge`):** Es genügt die Auflage, der Kübel und
  das Desinfektionsmittel.
* **Nachsicht nur auf Antrag, für vier Bestimmungen und nur für Altbewilligungen (`nachsicht_gdw`).**

## Nicht modelliert

Die Schutz- und Hygienevorgaben in § 4 Abs 1, 2, 4 und 5, § 6 Abs 1, 5 und 6 und § 8 Abs 2, 4 und 6; die Spielgeräte-Prüfung und
die Ersatzlösung für den Spielplatz (§ 4 Abs 3); Personaltoilette, Feuerlöscher und Verbandskästen (§ 4 Abs 7); die Anordnung von
Gruppenraum und Garderobe (§ 4 Abs 8); Fenster und Heizkörper (§ 6 Abs 3 Satz 1 und 3); die 2 m hohen Trennwände und die
Handtuchspender (§ 7 Abs 1 Z 1 und 3), die 1,5 m abwaschbarer Wand, das Verbot von Teppichen und Matten und die Lüftung (§ 7 Abs 2 und 3), die Töpfe statt Baby-WC in
Kleinkindergruppen (§ 7 Abs 4, `toilettenMindestzahl` berücksichtigt das nicht); das Handwaschbecken der Küche (§ 8 Abs 1); die
sinngemäße Anwendung in Schulgebäuden (§ 9a); der Widerruf der Nachsicht und die Nachsicht von der Bodenfläche bis 31. Dezember 2012
(§ 16 Abs 3 und 3a WKGG); Projekte mit Abweichungen (§ 3 Abs 1b WKGG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 8 und 10 WKGVO | `gruppenflaeche_grenze`, `hoechstens_nach_beidem`, `wickel_folge`, `nachsicht_gdw`, `raeume_gdw`

namespace AustrianLawLean.WrKGG.Raeume

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WrKGG.Gruppen (Gruppenart)
open AustrianLawLean.WrKGG.Verordnung (Gruppe Stufe hoechstzahl)

/-! ## Raumgrößen (§ 5) -/

/-- § 5: „Für jedes in einer Gruppe betreute Kind muss das Mindestausmaß an bespielbarer Bodenfläche 3 m2 betragen.“
    `flaecheDm2` ist die bespielbare Bodenfläche in dm² einschließlich des Anteils am Bewegungsraum.
    `none` bis 1. März 2006 (§ 16 Abs 3 WKGG). Vorausgesetzt ist, dass keine Nachsicht nach § 16 Abs 3a WKGG erteilt wurde. -/
def flaecheReicht (stichtag : Datum) (flaecheDm2 kinder : Nat) : Option Bool :=
  if Datum.le ⟨2006, 3, 2⟩ stichtag then some (decide (300 * kinder ≤ flaecheDm2)) else none

/-- **Satz:** 25 Kinder brauchen 75 m²; 74,99 m² genügen nicht. -/
theorem gruppenflaeche_grenze :
    flaecheReicht ⟨2027, 1, 1⟩ 7500 25 = some true ∧ flaecheReicht ⟨2027, 1, 1⟩ 7499 25 = some false ∧
    flaecheReicht ⟨2006, 3, 1⟩ 9000 1 = none ∧ flaecheReicht ⟨2006, 3, 2⟩ 9000 1 = some true := by decide

/-- Höchstzahl an Kindern nach § 2 und § 5 zusammen: die kleinere der beiden Grenzen. -/
def hoechstens (g : Gruppe) (unterDrei flaecheDm2 : Nat) : Nat := min (hoechstzahl g unterDrei) (flaecheDm2 / 300)

/-- **Satz:** Eine Belegung ist genau dann nach beiden Grenzen zulässig, wenn sie das Minimum nicht übersteigt. -/
theorem hoechstens_nach_beidem (g : Gruppe) (u f k : Nat) :
    k ≤ hoechstens g u f ↔ k ≤ hoechstzahl g u ∧ 300 * k ≤ f := by
  unfold hoechstens
  have : k ≤ f / 300 ↔ 300 * k ≤ f := by omega
  omega

example : hoechstens (.regel .kindergarten) 0 6000 = 20 ∧ hoechstens (.regel .kindergarten) 0 9000 = 25 := by decide

/-! ## Räumlichkeiten und Ausstattung (§ 4) -/

/-- § 4 Abs 6 Z 1: Art der Kochgelegenheit. -/
inductive Kueche where
  | kueche
  /-- Küchenzelle mit fest montierter, geschlossener Abtrennung der Höhe in Zentimetern. -/
  | zelle (abtrennungCm : Nat)
  | keine
  deriving DecidableEq, Repr

/-- § 4 Abs 6 Z 1: Küche oder Küchenzelle mit mindestens 2 m hoher Abtrennung. -/
def kuecheReicht : Kueche → Bool
  | .kueche => true
  | .zelle h => decide (200 ≤ h)
  | .keine => false

/-- § 8 Abs 5: „Das Kochen von Speisen ist in Küchenzellen (§ 4 Abs. 6 Z 1) nicht gestattet.“ Das `false` für gar keine Kochgelegenheit folgt nicht aus Abs 5, sondern daraus,
    dass es dort nichts zum Kochen gibt. -/
def kochenGestattet : Kueche → Bool
  | .kueche => true
  | _ => false

/-- Räume eines Kindergartens nach § 4 Abs 6. -/
structure Raumbestand where
  kueche : Kueche
  gruppen : Nat
  gruppenraeume : Nat
  garderobe : Bool
  sanitaerraum : Bool
  /-- Z 5: „ausreichende“ Abstellfläche für Kinderwagen bzw. Rollstühle. -/
  abstellflaeche : Wertung

/-- § 4 Abs 6 Z 1 bis 5, ab 10. Mai 2014. -/
def raeumeErfuellt (stichtag : Datum) (r : Raumbestand) : Option Wertung :=
  if Datum.le ⟨2014, 5, 10⟩ stichtag then
    some (if kuecheReicht r.kueche && decide (r.gruppen ≤ r.gruppenraeume) && r.garderobe && r.sanitaerraum then r.abstellflaeche
      else .nein)
  else none

/-- **Satz:** Erfüllt genau dann, wenn Küche, Gruppenräume, Garderobe und Sanitärraum da sind und die Abstellfläche reicht. -/
theorem raeume_gdw (t : Datum) (r : Raumbestand) (ht : Datum.le ⟨2014, 5, 10⟩ t = true) :
    raeumeErfuellt t r = some .ja ↔
      kuecheReicht r.kueche = true ∧ r.gruppen ≤ r.gruppenraeume ∧ r.garderobe = true ∧ r.sanitaerraum = true ∧
        r.abstellflaeche = .ja := by
  unfold raeumeErfuellt
  rw [ite_eq_left ht]
  simp only [Option.some.injEq]
  split
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    simp [h1, h2, h3, h4]
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    constructor
    · intro hc; cases hc
    · rintro ⟨h1, h2, h3, h4, _⟩
      exact absurd ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ h

/-- Bestand eines Kindergartens mit zwei Gruppen und Küchenzelle. -/
def musterBestand : Raumbestand :=
  { kueche := .zelle 200, gruppen := 2, gruppenraeume := 2, garderobe := true, sanitaerraum := true, abstellflaeche := .ja }

example : raeumeErfuellt ⟨2027, 1, 1⟩ musterBestand = some .ja :=
  (raeume_gdw _ _ (by decide)).mpr (by decide)

example : raeumeErfuellt ⟨2027, 1, 1⟩ { musterBestand with kueche := .zelle 199 } = some .nein ∧
    raeumeErfuellt ⟨2027, 1, 1⟩ { musterBestand with gruppenraeume := 1 } = some .nein ∧
    raeumeErfuellt ⟨2027, 1, 1⟩ { musterBestand with abstellflaeche := .offen } = some .offen ∧
    raeumeErfuellt ⟨2014, 5, 9⟩ musterBestand = none ∧ kochenGestattet (.zelle 200) = false := by decide

/-! ## Temperatur, Verglasung, Sanitärraum, Küche (§§ 6 bis 8) -/

/-- § 6 Abs 2: Während der Öffnungszeit mindestens 21 °C; `zehntelGrad` in Zehntelgrad. -/
def temperaturReicht (zehntelGrad : Nat) : Bool := decide (210 ≤ zehntelGrad)

/-- § 6 Abs 3 Satz 2: Türen mit Glasflächen und bis zum Boden reichende Fenster sind bis 1,20 m bruchsicher zu verglasen oder
    abzusichern; `gesichertBisCm` ist die Höhe der Sicherung. -/
def glasGesichert (gesichertBisCm : Nat) : Bool := decide (120 ≤ gesichertBisCm)

/-- § 7 Abs 1 Z 1: je Gruppe zwei Toiletten. -/
def toilettenMindestzahl (gruppen : Nat) : Nat := 2 * gruppen

/-- § 7 Abs 1 Z 2: Das Wasser der Waschtische darf 38 °C nicht überschreiten. -/
def wasserZulaessig (zehntelGrad : Nat) : Bool := decide (zehntelGrad ≤ 380)

/-- § 8 Abs 3: Geschirr im Geschirrspüler bei mindestens 65 °C; sonst Heißwasser und Desinfektion. -/
def geschirrReinigungZulaessig (spuelerGrad : Option Nat) (nichtSpuelbar heisswasserUndDesinfektion : Bool) : Bool :=
  if nichtSpuelbar then heisswasserUndDesinfektion else spuelerGrad.any (fun g => decide (65 ≤ g))

/-- **Satz (Grenzen der Zahlen):** 21 °C, 1,20 m, 38 °C und 65 °C sind jeweils noch in Ordnung. -/
theorem zahlen_grenzen :
    temperaturReicht 210 = true ∧ temperaturReicht 209 = false ∧ glasGesichert 120 = true ∧ glasGesichert 119 = false ∧
    wasserZulaessig 380 = true ∧ wasserZulaessig 381 = false ∧ toilettenMindestzahl 3 = 6 ∧
    geschirrReinigungZulaessig (some 65) false false = true ∧ geschirrReinigungZulaessig (some 64) false true = false ∧
    geschirrReinigungZulaessig none true true = true := by decide

/-- Was § 6 Abs 4 beim Wickeln verlangt. -/
inductive Wickeln where
  /-- Wickeltisch mit Auflage, Waschbecken, Desinfektionsmittel und Windelkübel (Sätze 1 bis 3). -/
  | tisch
  /-- Auflage, Windelkübel und Desinfektionsmittel genügen (Satz 4). -/
  | auflageGenuegt
  /-- § 6 Abs 4 verlangt für diese Gruppe nichts. -/
  | nichtVerlangt
  /-- Der Text sagt nicht, ob die Integrationsgruppe der Kleinkinder als „Kleinkindergruppe“ zählt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 4 Satz 1 und 4. **Lesart:** Satz 4 erleichtert die Pflicht des Satzes 1, betrifft also die Familiengruppe bis zur
    Schulpflicht; die Familiengruppe von 3 bis 10 Jahren nennt Satz 1 nicht. -/
def wickeln (g : Gruppe) (kinderUnterZwei : Nat) : Wickeln :=
  match g with
  | .regel .kleinkind => .tisch
  | .regel .familieBisSchulpflicht => if kinderUnterZwei = 0 then .auflageGenuegt else .tisch
  | .integration .kleinkind => .offen
  | _ => .nichtVerlangt

/-- **Satz:** Schon ein Kind unter zwei Jahren verlangt den Wickeltisch. -/
theorem wickel_folge (n : Nat) :
    wickeln (.regel .familieBisSchulpflicht) 0 = .auflageGenuegt ∧
    wickeln (.regel .familieBisSchulpflicht) (n + 1) = .tisch := by
  simp [wickeln]

example : wickeln (.regel .familieBisSchulpflicht) 1 = .tisch := (wickel_folge 0).2

example : wickeln (.regel .kleinkind) 0 = .tisch ∧ wickeln (.integration .kleinkind) 3 = .offen ∧
    wickeln (.regel .hort) 0 = .nichtVerlangt := by decide

/-! ## Nachsicht (§ 10) -/

/-- Bestimmungen, die § 10 nennt, und Beispiele anderer. -/
inductive Vorschrift where
  /-- § 4 Abs 7 Z 1: Personaltoilette. -/
  | personaltoilette
  /-- § 7 Abs 1 Z 1: Toiletten. -/
  | toiletten
  /-- § 7 Abs 1 Z 2: Waschtische. -/
  | waschtische
  /-- § 8 Abs 1: Handwaschbecken der Küche. -/
  | kuechenwaschbecken
  | bodenflaeche
  | hoechstzahl
  deriving DecidableEq, Repr

/-- § 10: Von den vier genannten Bestimmungen kann bei Kindergärten nach § 16 Abs 2 WKGG (Bewilligung aus der Zeit des
    Kindertagesheimrechts) Nachsicht erteilt werden, wenn die Erfüllung wirtschaftlich unzumutbar ist, nach § 16 Abs 3 Satz 2
    WKGG nur „auf Antrag“. „kann“: `ja` heißt, die
    Nachsicht ist möglich, nicht geschuldet. -/
def nachsichtMoeglich (antrag altbewilligung : Bool) (v : Vorschrift) (unzumutbar : Wertung) : Wertung :=
  match v with
  | .bodenflaeche | .hoechstzahl => .nein
  | _ => if antrag && altbewilligung then unzumutbar else .nein

/-- **Satz:** Möglich genau auf Antrag, bei Altbewilligung, einer der vier Bestimmungen und Unzumutbarkeit. -/
theorem nachsicht_gdw (g a : Bool) (v : Vorschrift) (u : Wertung) :
    nachsichtMoeglich g a v u = .ja ↔ g = true ∧ a = true ∧ u = .ja ∧ v ≠ .bodenflaeche ∧ v ≠ .hoechstzahl := by
  cases g <;> cases a <;> cases v <;> cases u <;> decide

example : nachsichtMoeglich true true .toiletten .ja = .ja ∧ nachsichtMoeglich false true .toiletten .ja = .nein ∧
    nachsichtMoeglich true true .bodenflaeche .ja = .nein ∧ nachsichtMoeglich true false .toiletten .ja = .nein ∧
    nachsichtMoeglich true true .waschtische .offen = .offen := by decide

end AustrianLawLean.WrKGG.Raeume
