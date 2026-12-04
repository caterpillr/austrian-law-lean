import AustrianLawLean.HBeG.Betreuung

/-!
# Förderung der 24-Stunden-Betreuung (Richtlinie, nur als Parameter)

Die Förderung der 24-Stunden-Betreuung beruht **nicht auf einem Gesetz**, sondern auf Richtlinien des
Sozialministeriums, die das Sozialministeriumservice als freiwillige Leistung vollzieht. Die
Richtlinie steht nicht im RIS; dieses Modul zitiert deshalb keinen Wortlaut und keine Dokumentnummer.
Das HBeG selbst (`NOR40097466`, § 1) regelt nur, für welche Betreuungsverhältnisse die arbeitsrechtlichen
Sonderbestimmungen gelten; es knüpft keine Förderung an.

**Alle Zahlen dieses Moduls sind Platzhalter** (`beispielRichtlinie`), nicht der Richtlinie
entnommen und nicht geprüft. Wer rechnen will, setzt die aktuellen Werte der Richtlinie als
`Richtlinie` ein. Der Aufbau (Pflegestufe, Einkommensgrenze, Zuschuss je Beschäftigungsart,
Rechtmäßigkeit des Betreuungsverhältnisses) folgt dem, was die Richtlinie üblicherweise verlangt; ob und
wie genau, ist hier nicht geprüft.

## Rechtsprechung

Keine. Es gibt keine Rechtsvorschrift, nach der eine Förderung gesucht werden könnte; die Abfrage
`ris.py judikatur "HBeG §1" --gericht Justiz` ergab zudem keine Treffer (siehe `HBeG.Betreuung`).

## Befunde

* **Förderung ist nie höher als der Aufwand (`zuschuss_le_aufwand`):** Der Zuschuss beträgt höchstens
  die tatsächlichen Kosten der Betreuung, in jedem Fall höchstens den Satz der Richtlinie.
* **Höheres Einkommen hilft nie (`einkommen_monoton`):** Wer bei einem Einkommen gefördert wird, wird
  auch bei einem niedrigeren gefördert; ein Einkommen über der Grenze schließt aus
  (`ueber_einkommensgrenze_kein_zuschuss`).
* **Keine Förderung ohne rechtmäßiges Betreuungsverhältnis (`ohne_rechtmaessigkeit_kein_zuschuss`):** Ob
  die Betreuung als Arbeitsverhältnis (HBeG) oder als Gewerbe (§ 159 GewO) organisiert ist, ändert den
  Satz, nicht die Voraussetzung.
* **Kein Rechtsanspruch:** Das Ergebnis heißt `voraussetzungenErfuellt`, nicht „Anspruch“; die Förderung
  ist eine freiwillige Leistung nach Maßgabe der Mittel.

## Nicht modelliert

* Der Wortlaut der Richtlinie, die tatsächlichen Beträge (Platzhalter), Zuschläge, Anrechnung von
  Vermögen und Unterhaltsansprüchen, Nachweise (Qualitätszertifikat, Hausbesuch), Fristen und
  Antragstellung, Ausnahmen bei Demenz (Pflegestufe 1 oder 2), die Sonderregeln bei mehr als einer zu
  betreuenden Person.
* Die Einkommensanrechnung von Pflegegeld (Pflegegeld zählt nicht zum Einkommen: Annahme des Modells,
  nicht geprüft; der Aufrufer setzt das Einkommen selbst ein).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HBeG.Foerderung

open Betreuung

/-- Die Beschäftigungsart der Betreuungskraft: Gewerbe oder Arbeitsverhältnis. -/
inductive Art where
  | selbstaendig
  | unselbstaendig
  deriving DecidableEq, Repr

/-- Die Parameter der Richtlinie (alles Platzhalter, siehe Dateikopf). -/
structure Richtlinie where
  /-- Mindestpflegestufe der zu betreuenden Person. -/
  mindestPflegestufe : Nat
  /-- Einkommensgrenze der zu betreuenden Person je Monat in Cent. -/
  einkommensgrenzeCent : Nat
  /-- Zuschuss je Monat für eine selbständig tätige Betreuungskraft in Cent. -/
  zuschussSelbstaendigCent : Nat
  /-- Zuschuss je Monat für eine unselbständig tätige Betreuungskraft in Cent. -/
  zuschussUnselbstaendigCent : Nat
  deriving DecidableEq, Repr

/-- Platzhalter, **nicht** die Werte der Richtlinie: Stufe 3, Einkommensgrenze 2 500 Euro, Zuschuss
    selbständig 400 Euro, unselbständig 800 Euro je Monat. -/
def beispielRichtlinie : Richtlinie :=
  { mindestPflegestufe := 3, einkommensgrenzeCent := 250000,
    zuschussSelbstaendigCent := 40000, zuschussUnselbstaendigCent := 80000 }

/-- Der Antrag. -/
structure Antrag where
  /-- Pflegestufe der zu betreuenden Person (Nummer nach BPGG oder Landesgesetz). -/
  pflegestufe : Nat
  /-- Einkommen der zu betreuenden Person je Monat in Cent. -/
  einkommenCent : Nat
  /-- Art der Betreuungskraft. -/
  art : Art
  /-- Tatsächliche Kosten der Betreuung je Monat in Cent. -/
  aufwandCent : Nat
  /-- Das Betreuungsverhältnis ist rechtmäßig (Arbeitsverhältnis angemeldet oder Gewerbe
      angemeldet); Wertung des Aufrufers. -/
  rechtmaessig : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach der Richtlinie. -/
inductive Ergebnis where
  /-- Die Voraussetzungen sind erfüllt; der Zuschuss je Monat in Cent. Kein Rechtsanspruch. -/
  | voraussetzungenErfuellt (zuschussCent : Nat)
  /-- Die Pflegestufe ist zu niedrig. -/
  | pflegestufeZuNiedrig
  /-- Das Einkommen übersteigt die Grenze. -/
  | einkommenZuHoch
  /-- Das Betreuungsverhältnis ist nicht rechtmäßig. -/
  | nichtRechtmaessig
  deriving DecidableEq, Repr

/-- Satz je Monat nach Art der Betreuungskraft. -/
def satz (r : Richtlinie) : Art → Nat
  | .selbstaendig => r.zuschussSelbstaendigCent
  | .unselbstaendig => r.zuschussUnselbstaendigCent

/-- Prüfung nach der Richtlinie (Parameter). Der Zuschuss ist der Satz, höchstens die tatsächlichen
    Kosten. -/
def pruefe (r : Richtlinie) (a : Antrag) : Ergebnis :=
  if a.pflegestufe < r.mindestPflegestufe then .pflegestufeZuNiedrig
  else if r.einkommensgrenzeCent < a.einkommenCent then .einkommenZuHoch
  else if !a.rechtmaessig then .nichtRechtmaessig
  else .voraussetzungenErfuellt (min (satz r a.art) a.aufwandCent)

/-- Der Zuschuss in Cent, 0 ohne erfüllte Voraussetzungen. -/
def zuschuss (r : Richtlinie) (a : Antrag) : Nat :=
  match pruefe r a with
  | .voraussetzungenErfuellt z => z
  | _ => 0

/-- Hilfssatz: Der Zuschuss ist 0, oder das Minimum aus Satz und Kosten. -/
theorem zuschuss_cases (r : Richtlinie) (a : Antrag) :
    zuschuss r a = 0 ∨ zuschuss r a = min (satz r a.art) a.aufwandCent := by
  by_cases h1 : a.pflegestufe < r.mindestPflegestufe
  · left; simp [zuschuss, pruefe, h1]
  by_cases h2 : r.einkommensgrenzeCent < a.einkommenCent
  · left; simp [zuschuss, pruefe, h1, h2]
  by_cases h3 : a.rechtmaessig = true
  · right; simp [zuschuss, pruefe, h1, h2, h3]
  · left; simp [zuschuss, pruefe, h1, h2, h3]

/-- Der Zuschuss ist nie höher als die tatsächlichen Kosten. -/
theorem zuschuss_le_aufwand (r : Richtlinie) (a : Antrag) : zuschuss r a ≤ a.aufwandCent := by
  rcases zuschuss_cases r a with h | h <;> omega

/-- Der Zuschuss ist nie höher als der Satz der Richtlinie. -/
theorem zuschuss_le_satz (r : Richtlinie) (a : Antrag) : zuschuss r a ≤ satz r a.art := by
  rcases zuschuss_cases r a with h | h <;> omega

/-- Ein Einkommen über der Grenze schließt die Förderung aus (bei ausreichender Pflegestufe). -/
theorem ueber_einkommensgrenze_kein_zuschuss (r : Richtlinie) (a : Antrag)
    (hs : r.mindestPflegestufe ≤ a.pflegestufe) (he : r.einkommensgrenzeCent < a.einkommenCent) :
    pruefe r a = .einkommenZuHoch := by
  have h1 : ¬ a.pflegestufe < r.mindestPflegestufe := by omega
  simp [pruefe, h1, he]

/-- Ohne rechtmäßiges Betreuungsverhältnis keine Förderung. -/
theorem ohne_rechtmaessigkeit_kein_zuschuss (r : Richtlinie) (a : Antrag) (h : a.rechtmaessig = false) :
    zuschuss r a = 0 := by
  by_cases h1 : a.pflegestufe < r.mindestPflegestufe
  · simp [zuschuss, pruefe, h1]
  by_cases h2 : r.einkommensgrenzeCent < a.einkommenCent
  · simp [zuschuss, pruefe, h1, h2]
  · simp [zuschuss, pruefe, h1, h2, h]

/-- Höheres Einkommen hilft nie: Wer bei Einkommen `e'` gefördert wird, wird bei jedem niedrigeren
    Einkommen `e` (sonst gleicher Antrag) auch gefördert. -/
theorem einkommen_monoton (r : Richtlinie) (a : Antrag) (e : Nat) (h : e ≤ a.einkommenCent)
    (z : Nat) (hf : pruefe r a = .voraussetzungenErfuellt z) :
    pruefe r { a with einkommenCent := e } = .voraussetzungenErfuellt z := by
  unfold pruefe at hf ⊢
  by_cases h1 : a.pflegestufe < r.mindestPflegestufe
  · simp [h1] at hf
  by_cases h2 : r.einkommensgrenzeCent < a.einkommenCent
  · simp [h1, h2] at hf
  have h3 : ¬ r.einkommensgrenzeCent < e := by omega
  simp only [h1, h2, h3, ↓reduceIte] at hf ⊢
  exact hf

/-! ### Nicht-Leerheit -/

/-- Beispielantrag: Stufe 4, 1 800 Euro Einkommen, selbständige Betreuung für 1 500 Euro im Monat. -/
def beispielAntrag : Antrag :=
  { pflegestufe := 4, einkommenCent := 180000, art := .selbstaendig, aufwandCent := 150000,
    rechtmaessig := true }

theorem pruefe_alle_ausgaenge :
    pruefe beispielRichtlinie beispielAntrag = .voraussetzungenErfuellt 40000 ∧
    pruefe beispielRichtlinie { beispielAntrag with art := .unselbstaendig } = .voraussetzungenErfuellt 80000 ∧
    -- Kosten unter dem Satz: nur die Kosten
    pruefe beispielRichtlinie { beispielAntrag with aufwandCent := 30000 } = .voraussetzungenErfuellt 30000 ∧
    pruefe beispielRichtlinie { beispielAntrag with pflegestufe := 2 } = .pflegestufeZuNiedrig ∧
    pruefe beispielRichtlinie { beispielAntrag with einkommenCent := 250001 } = .einkommenZuHoch ∧
    pruefe beispielRichtlinie { beispielAntrag with einkommenCent := 250000 } = .voraussetzungenErfuellt 40000 ∧
    pruefe beispielRichtlinie { beispielAntrag with rechtmaessig := false } = .nichtRechtmaessig := by
  decide

theorem einkommen_monoton_beispiel :
    pruefe beispielRichtlinie { beispielAntrag with einkommenCent := 100000 } = .voraussetzungenErfuellt 40000 := by
  exact einkommen_monoton beispielRichtlinie beispielAntrag 100000 (by decide) 40000 (by decide)

end AustrianLawLean.HBeG.Foerderung
