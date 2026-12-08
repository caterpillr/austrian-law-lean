import AustrianLawLean.Faelle.Abgabenjahr

/-!
# Prüfung: Die eigene Aufstellung der Abgaben eines Haushalts

Eine Aufstellung (Abgabe und Betrag in Cent, frei erfunden) wird gegen die Liste geprüft, die `Abgaben.Lebenslage.abgaben`
für dieselbe Lebenslage liefert (Fassung der Normen: RIS, 7. Dezember 2026; die Normen stehen in den Modulen, die
`Abgaben.Lebenslage` aufruft). Die Prüfung findet fünf Arten von Befunden (`Befund`): eine Abgabe der Liste
fehlt in der Aufstellung, eine Abgabe der Aufstellung steht nicht in der Liste (ihre Bedingung ist für diese Lebenslage nicht
erfüllt), eine Abgabe steht mehrfach in der Aufstellung (`doppelt`: Es zählt dann nur der erste Posten, der Befund weist darauf hin),
der Betrag weicht ab, oder das Modell nennt für die Abgabe keinen Betrag (nicht berechenbar), die Aufstellung
lässt sich dann nicht prüfen. Ein nicht prüfbarer Betrag ist kein Fehler der Aufstellung und kein Beweis ihrer Richtigkeit.

**Prüfstufen:** (1) Fehlt eine Abgabe der Liste? (2) Steht eine Abgabe in der Aufstellung, die in der Liste nicht steht?
(3) Steht eine Abgabe mehrfach in der Aufstellung? (4) Stimmt der Betrag, wo das Modell einen nennt? (5) Wo das Modell keinen Betrag
nennt, ist die Abgabe nicht prüfbar.

**Wichtig:** Die Liste gilt nur im Rahmen des Modells (Dateikopf von `Abgaben.Lebenslage`: Eingaben, Annahmen zur Überwälzung, Lesarten
und die nicht modellierten Abgaben). „Fehlt“ heißt: fehlt gegenüber dem Modell, nicht: fehlt nach dem Gesetz.

## Geprüftes Musterdokument (Aufstellung der Abgaben der Familie aus `Faelle.Abgabenjahr`, frei erfunden)

Aufstellung für das Jahr 2026 mit 15 Posten: Lohnsteuer (Jahresrechnung der Arbeitnehmerveranlagung, nicht die einbehaltene Lohnsteuer) 4.877,00 Euro, Umsatzsteuer 461,41 Euro, Mineralölsteuer 18,60 Euro,
CO2-Bepreisung 4,99 Euro, Versicherungssteuer 112,00 Euro, motorbezogene Versicherungssteuer 397,44 Euro, Grundsteuer 0 Euro,
Hundeabgabe 72,67 Euro, Wasserbezugsgebühr 300,00 Euro, Abfallgebühr 0 Euro, ORF-Beitrag 183,60 Euro, Parkabgabe 40,00 Euro,
Vignette 106,80 Euro, Reisedokumentgebühr 112,00 Euro, Elektrizitätsabgabe 3,50 Euro.

## Nicht modelliert

Siehe `Abgaben.Lebenslage` (Nicht modelliert). Außerdem: ob die Beträge in der Aufstellung zutreffende Eingaben haben,
Zahlungstermine und die Zuordnung zu einem Zahlungsempfänger.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Abgabenliste

open AustrianLawLean.Abgaben.Lebenslage AustrianLawLean.Faelle.Abgabenjahr

/-- Ein Posten der Aufstellung: Abgabe und Betrag in Cent. -/
structure Eintrag where
  /-- Die Abgabe. -/
  name : Name
  /-- Der Betrag in Cent. -/
  betragCent : Nat
  deriving DecidableEq, Repr

/-- Ein Befund der Prüfung. -/
inductive Befund where
  /-- Die Abgabe steht in der Liste des Modells, aber nicht in der Aufstellung. -/
  | fehlt (n : Name)
  /-- Die Abgabe steht in der Aufstellung, aber nicht in der Liste des Modells. -/
  | ueberzaehlig (n : Name)
  /-- Der Betrag der Aufstellung weicht vom Betrag des Modells ab (Aufstellung, Modell, in Cent). -/
  | abweichend (n : Name) (aufstellung modell : Nat)
  /-- Die Abgabe steht mehrfach in der Aufstellung (geprüft wird nur der erste Posten). -/
  | doppelt (n : Name)
  /-- Das Modell nennt für die Abgabe keinen Betrag (nicht berechenbar): Der Betrag der Aufstellung lässt sich nicht prüfen. -/
  | nichtPruefbar (n : Name) (grund : Grund)
  deriving DecidableEq, Repr

/-- Der Befund zu einem Posten der Liste des Modells. -/
def pruefePosten (auf : List Eintrag) (a : Abgabe) : List Befund :=
  match auf.find? (fun e => e.name == a.name) with
  | none => [.fehlt a.name]
  | some e =>
    match a.betrag with
    | .cent c => if e.betragCent = c then [] else [.abweichend a.name e.betragCent c]
    | .nichtBerechenbar g => [.nichtPruefbar a.name g]

/-- Die Abgaben, die in der Aufstellung mehrfach stehen (jede einmal). -/
def doppelte (auf : List Eintrag) : List Name :=
  ((auf.map (·.name)).filter fun n => (auf.filter fun e => e.name == n).length > 1).eraseDups

/-- Die Befunde zur Aufstellung `auf` für die Lebenslage `l`: zuerst die zur Liste des Modells, dann die überzähligen Posten,
    zuletzt die mehrfach genannten Abgaben. -/
def pruefe (l : Lebenslage) (auf : List Eintrag) : List Befund :=
  (abgaben l).flatMap (pruefePosten auf) ++
    (auf.filter (fun e => !(namen l).contains e.name)).map (fun e => .ueberzaehlig e.name) ++
    (doppelte auf).map .doppelt

/-- Die Aufstellung des Musterdokuments. -/
def muster : List Eintrag :=
  [⟨.lohnsteuerJahresrechnung, 487700⟩, ⟨.umsatzsteuer, 46141⟩, ⟨.mineraloelsteuer, 1860⟩, ⟨.co2Bepreisung, 499⟩,
   ⟨.versicherungssteuer, 11200⟩, ⟨.motorbezogeneVersicherungssteuer, 39744⟩, ⟨.grundsteuer, 0⟩,
   ⟨.hundeabgabe, 7267⟩, ⟨.wasserbezugsgebuehr, 30000⟩, ⟨.abfallgebuehr, 0⟩, ⟨.orfBeitrag, 18360⟩,
   ⟨.parkabgabe, 4000⟩, ⟨.vignette, 10680⟩, ⟨.reisedokumentgebuehr, 11200⟩, ⟨.elektrizitaetsabgabe, 350⟩]

/-- **Das Musterdokument besteht:** Alle Beträge stimmen mit denen des Modells überein; die einzigen Befunde sind
    Grundsteuer und Abfallgebühr, für die das Modell keinen Betrag nennt (nicht prüfbar, nicht falsch). -/
theorem muster_besteht :
    pruefe familie muster =
      [.nichtPruefbar .grundsteuer .eingabeFehlt, .nichtPruefbar .abfallgebuehr .eingabeFehlt] := by
  decide

/-- Gegenbeispiel: Fehlt die Vignette in der Aufstellung, meldet die Prüfung `fehlt`. -/
theorem ohne_vignette_fehlt :
    .fehlt .vignette ∈ pruefe familie (muster.filter fun e => e.name != .vignette) := by
  decide

/-- Gegenbeispiel: Eine Einfuhrumsatzsteuer in der Aufstellung, obwohl die Familie nichts bestellt hat, ist überzählig. -/
theorem einfuhrumsatzsteuer_ueberzaehlig :
    .ueberzaehlig .einfuhrumsatzsteuer ∈ pruefe familie (muster ++ [⟨.einfuhrumsatzsteuer, 2000⟩]) := by
  decide

/-- Gegenbeispiel: Eine Hundeabgabe von 100 Euro statt 72,67 Euro weicht ab. -/
theorem hundeabgabe_weicht_ab :
    .abweichend .hundeabgabe 10000 7267 ∈
      pruefe familie (muster.map fun e => if e.name == .hundeabgabe then ⟨.hundeabgabe, 10000⟩ else e) := by
  decide

/-- Gegenbeispiel: Steht die Hundeabgabe zweimal in der Aufstellung, meldet die Prüfung `doppelt` (der erste Posten wird geprüft, der
    zweite nicht addiert). -/
theorem hundeabgabe_doppelt :
    .doppelt .hundeabgabe ∈ pruefe familie (muster ++ [⟨.hundeabgabe, 7267⟩]) ∧
    .doppelt .hundeabgabe ∉ pruefe familie muster := by
  decide

/-- Eine überzählige Abgabe steht nie in der Liste des Modells (Satz über jede Aufstellung und Lebenslage). -/
theorem ueberzaehlig_nicht_in_liste (l : Lebenslage) (auf : List Eintrag) (n : Name)
    (h : .ueberzaehlig n ∈ pruefe l auf) : n ∉ namen l := by
  unfold pruefe at h
  rw [List.mem_append, List.mem_append] at h
  rcases h with (h | h) | h
  · obtain ⟨a, _, hb⟩ := List.mem_flatMap.mp h
    unfold pruefePosten at hb
    split at hb
    · simp at hb
    · split at hb
      · split at hb <;> simp at hb
      · simp at hb
  · obtain ⟨e, he, heq⟩ := List.mem_map.mp h
    obtain ⟨_, hc⟩ := List.mem_filter.mp he
    cases heq
    simpa using hc
  · obtain ⟨_, _, heq⟩ := List.mem_map.mp h
    cases heq

end AustrianLawLean.Pruefungen.Abgabenliste
