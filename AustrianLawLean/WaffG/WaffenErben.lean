import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
@@KOPF@@
-/

namespace AustrianLawLean.WaffG.WaffenErben

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Melden (§ 43 Abs 1 und 6) -/

/-- Was im Nachlass ist. -/
inductive Nachlassstueck where
  | kategorieB
  | kategorieC
  /-- Verbotene Waffe, auch Kategorie A, zum Beispiel ein Schlagring. -/
  | verboten
  | kriegsmaterial
  /-- Minderwirksame Waffe nach § 45, etwa ein Luftdruckgewehr unter 6 mm oder ein Gewehr von 1860. § 43 gilt für sie nicht. -/
  | minderwirksam
  /-- Andere Waffe, etwa ein Säbel. -/
  | andereWaffe
  deriving DecidableEq, Repr

/-- Wo der Fund im Nachlass zu melden ist. -/
inductive Meldestelle where
  | keine
  | waffenbehoerde
  | militaerOderSicherheitsdienststelle
  deriving DecidableEq, Repr

/-- § 43 Abs 1: Wo ist es unverzüglich zu melden?
    * @key p43/abs1/satz1 -/
def Nachlassstueck.meldenBei : Nachlassstueck → Meldestelle
  | .kategorieB | .kategorieC | .verboten => .waffenbehoerde
  | .kriegsmaterial => .militaerOderSicherheitsdienststelle
  | .minderwirksam | .andereWaffe => .keine

/-- Wer melden muss. -/
inductive Meldepflichtiger where
  | werDieWaffeHat
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 6: Wer muss melden? Es kommt auf die Obhut an, nicht darauf, wer erbt.
    * @key p43/abs6/satz1 -/
def werMeldet (alterDesObhutTraegers : Nat) : Meldepflichtiger := if alterDesObhutTraegers < 18 then .gesetzlicherVertreter else .werDieWaffeHat

/-! ### Bewilligung für Erben (§ 43 Abs 4) -/

/-- § 43 Abs 4 Satz 1: Genügt die Erbschaft als Grund für die Bewilligung? Der Wortlaut nennt nur sichergestellte Gegenstände. Für andere ist es `offen` (siehe „Auslegung“).
    * @key p43/abs4/satz1 -/
def erbschaftGenuegtAlsGrund (stueck : Nachlassstueck) (sichergestellt : Bool) : Wertung :=
  match stueck with
  | .kategorieB | .kategorieC => if sichergestellt then ja else offen
  | _ => nein

/-! ### Fristen (§ 43 Abs 2, 4 und 5) -/

/-- Ende der zwölf Monate ab dem Erwerb des Eigentums, in der Regel ab der Einantwortung. -/
def jahresfrist (eigentumSeit : Datum) : Datum := eigentumSeit.plusMonate 12

/-- § 43 Abs 2 Z 1 und Abs 4 Satz 2: Kann der Erbe seine Berechtigung noch nachweisen? `antrag`: Tag des Antrags. `entschieden`: Tag der Entscheidung darüber.
    * @key p43/abs2/z1
    * @key p43/abs4/satz2 -/
def nachweisMoeglich (eigentumSeit heute : Datum) (antrag entschieden : Option Datum) : Bool :=
  Datum.le heute (jahresfrist eigentumSeit) ||
  match antrag, entschieden with
  | some a, none => Datum.le a (jahresfrist eigentumSeit)
  | some a, some e => Datum.le a (jahresfrist eigentumSeit) && Datum.le heute e
  | none, _ => false

/-- Was mit sichergestellten Waffen geschieht. -/
inductive Ausgang where
  | anErben
  | anBenanntePerson
  /-- Die Behörde verwahrt sie weiter, weil die Frist noch läuft. -/
  | abwarten
  /-- Das Eigentum geht auf den Bund über (§ 43 Abs 3). -/
  | anBund
  deriving DecidableEq, Repr

/-- § 43 Abs 2 und 3: Wer bekommt die sichergestellte Waffe? `benannterBerechtigt`: Der Erbe hat jemanden genannt, der sie besitzen darf.
    * @key p43/abs2/satz1
    * @key p43/abs2/z2
    * @key p43/abs3/satz1 -/
def ausfolgen (erbeBerechtigt benannterBerechtigt fristLaeuft : Bool) : Ausgang :=
  if benannterBerechtigt then .anBenanntePerson else if !fristLaeuft then .anBund else if erbeBerechtigt then .anErben else .abwarten

/-- § 43 Abs 3: Bekommt der Erbe eine Entschädigung, wenn die Waffe an den Bund fällt?
    * @key p43/abs3/satz2 -/
def entschaedigung (verstorbenerDurfteBesitzen : Bool) (eigentumBundSeit verlangtAm : Datum) : Bool := verstorbenerDurfteBesitzen && Datum.le verlangtAm (eigentumBundSeit.plusMonate 12)

/-- Stand eines Antrags auf eine Bewilligung. -/
inductive Antragsstand where
  | keiner
  | laeuft
  /-- Abgelehnt; `rechtskraft`: Tag, an dem die Ablehnung rechtskräftig wurde. -/
  | abgelehnt (rechtskraft : Datum)
  deriving DecidableEq, Repr

/-- § 43 Abs 5: Die Waffe ist nicht sichergestellt, der Erbe hat keine Bewilligung. Darf er sie noch zu Hause haben? Wenn das Verfahren länger als zwölf Monate dauert, ist es `offen` (siehe „Auslegung“).
    * @key p43/abs5/satz1
    * @key p43/abs5/satz2 -/
def nochZuHause (eigentumSeit heute : Datum) (antrag : Antragsstand) : Wertung :=
  let imJahr := Datum.le heute (jahresfrist eigentumSeit)
  match antrag with
  | .keiner => ofBool imJahr
  | .laeuft => if imJahr then ja else offen
  | .abgelehnt r => if Datum.le heute (r.plusTage 14) then (if imJahr then ja else offen) else nein

/-- § 43 Abs 7: Bis wann muss der Erbe ein Gewehr der Kategorie C auf sich registrieren lassen?
    * @key p43/abs7 -/
def registrierenBis (eigentumSeit : Datum) : Datum := eigentumSeit.plusMonate 12

/-! ### Sätze -/

/-- Befund: Pistole und Gewehr sind der Waffenbehörde zu melden, Kriegsmaterial der Polizei oder dem Bundesheer, das Luftdruckgewehr gar nicht. -/
theorem waffg_erbe_melden :
    Nachlassstueck.kategorieB.meldenBei = .waffenbehoerde ∧ Nachlassstueck.kategorieC.meldenBei = .waffenbehoerde ∧ Nachlassstueck.verboten.meldenBei = .waffenbehoerde ∧
    Nachlassstueck.kriegsmaterial.meldenBei = .militaerOderSicherheitsdienststelle ∧ Nachlassstueck.minderwirksam.meldenBei = .keine ∧ Nachlassstueck.andereWaffe.meldenBei = .keine ∧
    werMeldet 17 = .gesetzlicherVertreter ∧ werMeldet 18 = .werDieWaffeHat := by
  decide

/-- Befund: Für sichergestellte Pistolen und Gewehre genügt die Erbschaft als Grund für die Bewilligung, für verbotene Waffen und Kriegsmaterial nicht. -/
theorem waffg_erbe_grund :
    erbschaftGenuegtAlsGrund .kategorieB true = ja ∧ erbschaftGenuegtAlsGrund .kategorieC true = ja ∧ erbschaftGenuegtAlsGrund .kategorieB false = offen ∧
    erbschaftGenuegtAlsGrund .verboten true = nein ∧ erbschaftGenuegtAlsGrund .kriegsmaterial true = nein ∧ erbschaftGenuegtAlsGrund .minderwirksam true = nein := by
  decide

/-- Befund: Der Erbe hat zwölf Monate für den Nachweis. Ein Antrag in dieser Zeit verlängert die Frist bis zur Entscheidung, ein verspäteter nicht. -/
theorem waffg_erbe_nachweis :
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ none none = true ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ none none = false ∧
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 1⟩ (some ⟨2028, 2, 1⟩) none = true ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 1⟩ (some ⟨2028, 2, 2⟩) none = false ∧
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 1⟩ (some ⟨2028, 1, 1⟩) (some ⟨2028, 5, 1⟩) = true ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 2⟩ (some ⟨2028, 1, 1⟩) (some ⟨2028, 5, 1⟩) = false ∧
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 1⟩ (some ⟨2028, 2, 2⟩) (some ⟨2028, 5, 1⟩) = false := by
  decide

/-- Befund: Der Erbe kann auch jemand anderen nennen, der die Waffe haben darf. Sonst fällt sie nach Ablauf der Frist an den Bund. -/
theorem waffg_erbe_ausfolgen :
    ausfolgen true false true = .anErben ∧ ausfolgen false true true = .anBenanntePerson ∧ ausfolgen true true true = .anBenanntePerson ∧ ausfolgen false false true = .abwarten ∧ ausfolgen false false false = .anBund ∧
    ausfolgen true false false = .anBund := by
  decide

/-- Befund: Eine Entschädigung gibt es nur, wenn der Verstorbene die Waffe haben durfte, und nur auf Verlangen binnen zwölf Monaten. -/
theorem waffg_erbe_entschaedigung :
    entschaedigung true ⟨2028, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧ entschaedigung true ⟨2028, 3, 1⟩ ⟨2029, 3, 2⟩ = false ∧ entschaedigung false ⟨2028, 3, 1⟩ ⟨2028, 4, 1⟩ = false := by
  decide

/-- Befund: Ohne Bewilligung darf die Waffe höchstens zwölf Monate zu Hause bleiben. Nach einer Ablehnung sind es zwei Wochen. -/
theorem waffg_erbe_zu_hause :
    nochZuHause ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ .keiner = ja ∧ nochZuHause ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ .keiner = nein ∧ nochZuHause ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ .laeuft = ja ∧ nochZuHause ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ .laeuft = offen ∧
    nochZuHause ⟨2027, 2, 1⟩ ⟨2027, 6, 15⟩ (.abgelehnt ⟨2027, 6, 1⟩) = ja ∧ nochZuHause ⟨2027, 2, 1⟩ ⟨2027, 6, 16⟩ (.abgelehnt ⟨2027, 6, 1⟩) = nein ∧
    nochZuHause ⟨2027, 2, 1⟩ ⟨2028, 6, 15⟩ (.abgelehnt ⟨2028, 6, 1⟩) = offen ∧ registrierenBis ⟨2027, 2, 1⟩ = ⟨2028, 2, 1⟩ := by
  decide

end AustrianLawLean.WaffG.WaffenErben
