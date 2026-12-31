import AustrianLawLean.Grundlagen.Entscheidungsbaum

/-!
# Entscheidungsbäume zum Grunderwerb: gemeinsame Fragen

Dieses Modul zitiert keine Norm. Es ist Technik für die Bäume ‚Grundstück kaufen: Brauche ich eine Genehmigung?‘ der Länder: die Lage, die Art des Erwerbs und die Folge eines Ergebnisses.
Was die Antworten bedeuten, legt jeder Baum für sein Land fest.

## Nicht modelliert

* Ob die Fragen und Texte das jeweilige Landesgesetz richtig wiedergeben; das prüfen die Sätze der Länder-Module.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Fragen der Bäume zum Grunderwerb | `wasFrage_wert`, `frageAusnahme_offen`, `frageSicher_offen`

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
  /-- Ausnahme als Miteigentümer. -/
  miteigentum : Wertung := .offen
  /-- Ausnahme nach Scheidung oder Trennung. -/
  trennung : Wertung := .offen
  /-- Ausnahme für kleine Flächen. -/
  klein : Wertung := .offen
  /-- Einzelne Ausnahmefragen beim Land- und Forstgrund (Familie, Miteigentum oder Scheidung, Pacht, kleine Fläche, übrige). -/
  lfFam : Wertung := .offen
  lfAnteil : Wertung := .offen
  lfPacht : Wertung := .offen
  lfKlein : Wertung := .offen
  lfSonst : Wertung := .offen
  /-- Einzelne Ausnahmefragen beim Bauland (Familie, Miteigentum, kleine Fläche, Garage, übrige). -/
  bauFam : Wertung := .offen
  bauAnteil : Wertung := .offen
  bauKlein : Wertung := .offen
  bauGarage : Wertung := .offen
  bauSonst : Wertung := .offen
  /-- Wohnsitz für Beruf oder Ruhestand. -/
  beruf : Wertung := .offen
  /-- Schenkung auf den Todesfall an Personen außerhalb des engen Kreises. -/
  todesfall : Wertung := .offen

/-- Die ruhige Lage: jede Frage mit ‚nein‘ beantwortet. Die Beispiele ändern davon einzelne Antworten. -/
def leer : Lage :=
  { miete := .nein, ausl := .nein, gemeinsam := .nein, lf := .nein, bau := .nein, ort := .nein, nahe := .nein, sonst := .nein, freizeit := .nein, unbebaut := .nein, erkl := .nein, miteigentum := .nein, trennung := .nein, klein := .nein, lfFam := .nein, lfAnteil := .nein, lfPacht := .nein, lfKlein := .nein, lfSonst := .nein, bauFam := .nein, bauAnteil := .nein, bauKlein := .nein, bauGarage := .nein, bauSonst := .nein, beruf := .nein, todesfall := .nein }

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

/-- Eine Frage mit den gezeichneten Antworten ‚ja‘, ‚nein‘ und ‚weiß nicht‘. -/
def frageSicher {B : Type} (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein weissNicht : Baum Lage B) : Baum Lage B :=
  .frage { id, text, nor, url, zahl := 3
           antwort := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "weiß nicht"
           wert := fun l => stelle (wert l) } (drei ja nein weissNicht)

/-- Eine Frage nach einer Ausnahme: Nur ‚ja‘ führt zu ihr, ‚weiß nicht‘ zählt wie ‚nein‘. Die Überschrift des Bildes sagt das. -/
def frageAusnahme {B : Type} (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein : Baum Lage B) : Baum Lage B :=
  .frage { id, text, nor, url, zahl := 2
           antwort := fun i => if i = 0 then "ja" else "nein"
           wert := fun l => if wert l = .ja then 0 else 1 } fun i => if i = 0 then ja else nein

/-- **Satz:** Eine unbeantwortete Ausnahmefrage führt in den Nein-Ast. -/
theorem frageAusnahme_offen {B : Type} (id text : String) (wert : Lage → Wertung) (nor url : String) (j n : Baum Lage B) (l : Lage) (h : wert l ≠ .ja) :
    auswerten l (frageAusnahme id text wert nor url j n) = auswerten l n := by
  simp [frageAusnahme, auswerten, h]

/-- **Satz:** ‚Weiß nicht‘ führt in den dritten Ast. -/
theorem frageSicher_offen {B : Type} (id text : String) (wert : Lage → Wertung) (nor url : String) (j n u : Baum Lage B) (l : Lage) (h : wert l = .offen) :
    auswerten l (frageSicher id text wert nor url j n u) = auswerten l u := by
  simp [frageSicher, auswerten, h, stelle, drei]

end AustrianLawLean.Grundlagen.Grunderwerb
