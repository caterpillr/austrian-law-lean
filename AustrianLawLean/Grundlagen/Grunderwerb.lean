import AustrianLawLean.Grundlagen.Entscheidungsbaum

/-!
# Entscheidungsbäume zum Grunderwerb: gemeinsame Fragen

Dieses Modul zitiert keine Norm. Es ist Technik für die Bäume ‚Grundstück kaufen: Brauche ich eine Genehmigung?‘ der Länder: die Lage, die Art des Erwerbs und die Folge eines Ergebnisses.
Was die Antworten bedeuten, legt jeder Baum für sein Land fest.

## Nicht modelliert

* Ob die Fragen und Texte das jeweilige Landesgesetz richtig wiedergeben; das prüfen die Sätze der Länder-Module.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Fragen der Bäume zum Grunderwerb | `wasFrage_wert`

set_option autoImplicit false

namespace AustrianLawLean.Grundlagen.Grunderwerb

open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Was erworben wird. -/
inductive Was where
  | eigentum
  /-- Baurecht, Fruchtgenuss, Gebrauch oder Wohnrecht. -/
  | recht
  | miete
  | erben
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Erwerb weiß. Jedes Feld ist eine Antwort und darf `offen` sein. -/
structure Lage where
  was : Was := .eigentum
  /-- Miete oder Pacht, die das Landesgesetz erfasst. -/
  miete : Wertung := .offen
  /-- Ausländer ohne Gleichstellung. -/
  ausl : Wertung := .offen
  /-- Gemeinsamer Erwerb mit einem österreichischen oder gleichgestellten Partner. -/
  gemeinsam : Wertung := .offen
  /-- Land- oder forstwirtschaftlicher Grund. -/
  lf : Wertung := .offen
  /-- Baugrundstück. -/
  bau : Wertung := .offen
  /-- Lage in einem besonderen Gebiet (Vorbehaltsgemeinde, Zweitwohnsitzgebiet). -/
  ort : Wertung := .offen
  /-- Ausnahme für Angehörige. -/
  nahe : Wertung := .offen
  /-- Eine andere Ausnahme. -/
  sonst : Wertung := .offen
  /-- Nutzung als Freizeitwohnsitz. -/
  freizeit : Wertung := .offen
  /-- Baugrundstück unbebaut. -/
  unbebaut : Wertung := .offen
  /-- Ausnahme von der Erklärung oder Anzeige. -/
  erkl : Wertung := .offen

/-- Die ruhige Lage: jede Frage mit ‚nein‘ beantwortet. Die Beispiele ändern davon einzelne Antworten. -/
def leer : Lage :=
  { miete := .nein, ausl := .nein, gemeinsam := .nein, lf := .nein, bau := .nein, ort := .nein, nahe := .nein, sonst := .nein, freizeit := .nein, unbebaut := .nein, erkl := .nein }

/-- Was das Ergebnis verlangt. -/
inductive Folge where
  | keine
  | genehmigung
  | erklaerung
  | anzeige
  | offen
  deriving DecidableEq, Repr

/-- Die erste Frage: was man erwirbt. Die fünf Äste: Eigentum, Recht, Miete, Erbschaft, unklar. -/
def wasFrage {B : Type} (nor url : String) (eigentum recht miete erben unklar : Baum Lage B) : Baum Lage B :=
  .frage { id := "was", text := "Was bekommen Sie?", zahl := 5
           antwort := fun i => if i = 0 then "Eigentum\n(Kauf, Schenkung,\nTausch)" else if i = 1 then "Baurecht,\nFruchtgenuss,\nWohnrecht" else if i = 2 then "nur Miete\noder Pacht" else if i = 3 then "Erbschaft oder\nVermächtnis" else "weiß nicht"
           wert := fun l => match l.was with | .eigentum => 0 | .recht => 1 | .miete => 2 | .erben => 3 | .unklar => 4
           nor, url } fun i =>
    match i with
    | ⟨0, _⟩ => eigentum
    | ⟨1, _⟩ => recht
    | ⟨2, _⟩ => miete
    | ⟨3, _⟩ => erben
    | ⟨_, _⟩ => unklar

/-- **Satz:** Der Weg folgt der gewählten Art. -/
theorem wasFrage_wert {B : Type} (nor url : String) (e r m x u : Baum Lage B) (l : Lage) :
    auswerten l (wasFrage nor url e r m x u) =
      match l.was with
      | .eigentum => auswerten l e
      | .recht => auswerten l r
      | .miete => auswerten l m
      | .erben => auswerten l x
      | .unklar => auswerten l u := by
  cases h : l.was <;> simp [wasFrage, auswerten, h] <;> rfl

end AustrianLawLean.Grundlagen.Grunderwerb
