import AustrianLawLean.SPG.DiagrammFingerabdruecke
import AustrianLawLean.WaffG.AusnahmenVomWaffengesetz
import AustrianLawLean.WaffG.UeberlassenKategorieB

/-!
# Entscheidungsbaum ‚Darf ich diese Schusswaffe haben und mitnehmen?‘

Der Baum zu §§ 11, 11a, 12, 17, 20, 34 und 45 WaffG führt mit höchstens sieben Fragen zum Ergebnis. ‚Mitnehmen‘ heißt im Gesetz ‚führen‘ (§ 7): die Waffe außerhalb der eigenen Wohnung oder des eigenen Betriebs griffbereit bei sich haben.
Vermerke im Waffenpass und in der Waffenbesitzkarte (§ 21 Abs 1a, 3 und 4) sind mitgefragt. Er stimmt mit dem Modell überein (`waffe_baum_wie_modell`). Was unbekannt ist, führt aus dem Baum hinaus zu `none`, im Bild steht dafür der Rat in der Überschrift.

## Befunde

* **Befund:** Eine Waffenbesitzkarte allein führt nie zu ‚mitnehmen‘ (`waffe_baum_besitzkarte`). Dafür braucht es einen Waffenpass, eine Jagdkarte oder einen der Anlässe im Kasten.
* **Befund:** Auch ein Waffenpass reicht nicht immer (`waffe_baum_vermerk`): Wurde er nur für eine bestimmte Tätigkeit ausgestellt und übt man sie nicht mehr aus, darf man die Pistole noch haben, aber nicht mehr mitnehmen.
* **Befund:** Mit der Jagdkarte darf man das Gewehr der Kategorie C haben und mitnehmen, die Pistole aber nicht einmal besitzen (`waffe_baum_beispiele`).

## Nicht modelliert

* Ob man ein Papier bekommt; siehe `WaffG.Dokumente` und `WaffG.GewehreKategorieC`.
* Pfefferspray, Messer und andere Waffen, die keine Schusswaffen sind; siehe `WaffG.Waffenbegriff` und `WaffG.Jugendliche`.
* Ob die Behörde eine Ausnahme für verbotene Waffen oder Kriegsmaterial bewilligt; siehe `WaffG.Kategorien`. Der Baum endet dort bei einem eigenen Kasten. Auch der Schalldämpfer für Jäger (§ 17 Abs 3b) steht nur im Text des Kastens.
* Unter 18 die Ausnahme der Behörde (§ 11 Abs 2) und die Lehre (§ 11 Abs 3); sie stehen im Text des Kastens.
* Wartefrist, Registrierung und Verwahrung; siehe `WaffG.Registrierung`.
* Waffenverbotszonen und Versammlungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 11a, 12, 17, 20, 34, 45 WaffG als Entscheidungsbaum | `waffe_baum_wie_modell`, `waffe_baum_unter_18`, `waffe_baum_besitzkarte`, `waffe_baum_vermerk`, `waffe_baum_beispiele`, `waffe_baum_jedes_blatt`, `waffe_baum_antwort_hat_pfeil`, `waffe_baum_fundstellen`

set_option autoImplicit false

namespace AustrianLawLean.WaffG.DiagrammWaffe

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open SPG.DiagrammFingerabdruecke (Frage Baum auswerten ohneDoppelte knoten antwortenHabenPfeil)
open Besitzverbot (Mensch erwachsen)
open Kategorien (Kategorie)

/-! ## Der Baum -/

/-- Was man über den Menschen und seine Waffe weiß. -/
structure Lage where
  /-- Waffenverbot, oder das Verbot für Drittstaatsangehörige trifft ihn. -/
  verbot : Wertung
  volljaehrig : Wertung
  /-- Waffe nach § 45. -/
  schwach : Wertung
  /-- Kategorie A. -/
  verboten : Wertung
  kategorieB : Wertung
  /-- Waffenbesitzkarte oder Waffenpass für Kategorie B mit freiem Platz, und kein Vermerk schließt diese Waffe aus. -/
  papierB : Wertung
  fuehrenB : Wertung
  /-- Papier für Kategorie C, Schützenvereinigung oder altes Gewehr. -/
  papierC : Wertung
  fuehrenC : Wertung
  deriving DecidableEq, Repr

inductive Blatt where
  | verbot
  | jung
  | ausnahmeNoetig
  | ohnePapier
  | nurHaben
  | beides
  deriving DecidableEq, Repr

def waffg7 : String := "NOR12066044"
def waffg11 : String := "NOR40271899"
def waffg12 : String := "NOR40271900"
def waffg17 : String := "NOR40271905"
def waffg19 : String := "NOR40119230"
def waffg20 : String := "NOR40271907"
def waffg34 : String := "NOR40271915"
def waffg45 : String := "NOR40271945"

def fragVerbot : Frage Lage := ⟨"verbot", "Haben Sie ein Waffenverbot, oder sind Ihnen\nWaffen verboten, weil Sie Bürger eines Staates\naußerhalb von EWR und Schweiz sind?\n(Wen das trifft, steht unter dem Bild.)", Lage.verbot, waffg12⟩
def fragVolljaehrig : Frage Lage := ⟨"volljaehrig", "Sind Sie mindestens 18?", Lage.volljaehrig, waffg11⟩
def fragSchwach : Frage Lage := ⟨"schwach", "Ist es eine schwache oder sehr alte Waffe?\n• Luftdruck- oder CO2-Waffe unter 6 mm\n• Vorderlader mit einem Schuss\n• Baujahr vor 1871\n• Zimmer- oder Prangerstutzen", Lage.schwach, waffg45⟩
def fragVerboten : Frage Lage := ⟨"verboten", "Ist es eine verbotene Waffe\noder Kriegsmaterial?\n(Etwa Pumpgun, Maschinenpistole oder\neine Waffe mit zu großem Magazin.)", Lage.verboten, waffg17⟩
def fragKategorieB : Frage Lage := ⟨"kategorieb", "Ist es eine Pistole, ein Revolver,\nein halbautomatisches Gewehr\noder eine Repetierflinte?", Lage.kategorieB, waffg19⟩
def fragPapierB : Frage Lage := ⟨"papierb", "Haben Sie dafür eine Waffenbesitzkarte\noder einen Waffenpass, ist diese Waffe\nvon der erlaubten Stückzahl gedeckt, und\nschließt kein Vermerk in der Karte sie aus?\n(Manche gelten bis 25 nicht für\nPistolen und Revolver.)", Lage.papierB, waffg20⟩
def fragFuehrenB : Frage Lage := ⟨"fuehrenb", "Trifft eines davon zu?\n• Sie haben einen Waffenpass, und kein\nVermerk darin verbietet das Mitnehmen. (Er\nkann etwa nur gelten, solange Sie eine\nbestimmte Tätigkeit ausüben.)\n• Sie haben eine Waffenbesitzkarte und eine\ngültige Jagdkarte und jagen gerade.", Lage.fuehrenB, waffg20⟩
def fragPapierC : Frage Lage := ⟨"papierc", "Trifft eines davon zu?\n• Waffenpass, Waffenbesitzkarte\noder gültige Jagdkarte\n• Bestätigung Ihrer Schützenvereinigung\n• altes Gewehr, das Sie weiter haben dürfen", Lage.papierC, waffg34⟩
def fragFuehrenC : Frage Lage := ⟨"fuehrenc", "Trifft eines davon zu?\n• Waffenpass, der noch zum Mitnehmen\nberechtigt, oder gültige Jagdkarte\n• Sie rücken mit Ihrer Schützenvereinigung aus.\n• Sie sind Sportschütze am Weg zur genehmigten\nSchießstätte, die Waffe ist nicht geladen.", Lage.fuehrenC, waffg34⟩

def baum : Baum Lage Blatt :=
  let mitnehmenC : Baum Lage Blatt := .frage fragFuehrenC (.blatt .beides) (.blatt .nurHaben)
  .frage fragVerbot (.blatt .verbot)
    (.frage fragVolljaehrig
      (.frage fragSchwach mitnehmenC
        (.frage fragVerboten (.blatt .ausnahmeNoetig)
          (.frage fragKategorieB
            (.frage fragPapierB (.frage fragFuehrenB (.blatt .beides) (.blatt .nurHaben)) (.blatt .ohnePapier))
            (.frage fragPapierC mitnehmenC (.blatt .ohnePapier)))))
      (.blatt .jung))

/-! ## Vergleich mit dem Modell -/

/-- Um welche Schusswaffe es geht. -/
inductive Waffe where
  /-- Waffe nach § 45, etwa Luftdruckgewehr unter 6 mm. -/
  | minderwirksam
  /-- Waffe der Kategorie B. `faustfeuerwaffe`: Pistole oder Revolver, sonst etwa halbautomatisches Gewehr. -/
  | b (faustfeuerwaffe : Bool)
  | c
  deriving DecidableEq, Repr

/-- Ein Mensch mit seinen Papieren und einer Waffe. Ist sein Waffenpass nach § 21 Abs 4 nur mehr zum Besitz gut, steht er in `papiere` als Waffenbesitzkarte. -/
structure Fall extends GewehreKategorieC.Person where
  waffe : Waffe
  /-- Sein bestes Papier für Kategorie B. -/
  papierB : UeberlassenKategorieB.Papier
  platzFrei : Bool
  /-- Vermerk in diesem Papier: bis 25 keine Pistolen und Revolver (§ 21 Abs 1a, Abs 3). -/
  vermerkFaustfeuerwaffen : Bool
  /-- Vermerk im Waffenpass: Er gilt zum Führen nur, solange er eine bestimmte Tätigkeit ausübt (§ 21 Abs 4). -/
  vermerkTaetigkeit : Bool
  /-- Er übt diese Tätigkeit noch aus. -/
  taetigkeitAufrecht : Bool
  /-- Er hat eine gültige Jagdkarte und jagt gerade. -/
  jagtMitJagdkarte : Bool
  /-- Wobei er ein Gewehr der Kategorie C oder eine minderwirksame Waffe bei sich hat. -/
  anlass : GewehreKategorieC.Anlass
  deriving DecidableEq, Repr

/-- § 21 Abs 1a und 3: Schließt der Vermerk diese Waffe aus? Nur Pistolen und Revolver, nur bis zur Vollendung des 25. Lebensjahres. -/
def Fall.vermerkTrifft (f : Fall) : Bool := f.vermerkFaustfeuerwaffen && f.waffe == .b true && decide (f.alter < 25)

/-- Erlaubt das Papier den Besitz dieser Waffe der Kategorie B? In der Waffenbesitzkarte verbietet der Vermerk auch den Besitz, im Waffenpass nur das Führen. -/
def Fall.papierDeckt (f : Fall) : Bool := f.papierB.schusswaffeB && f.platzFrei && !(f.papierB == .waffenbesitzkarteB && f.vermerkTrifft)

/-- Darf er sie haben? Nach den Modulen zu §§ 28, 34 und 45. -/
def Fall.darfHaben (f : Fall) : Wertung :=
  match f.waffe with
  | .minderwirksam => AusnahmenVomWaffengesetz.darfMinderwirksameHaben f.toMensch
  | .b _ => und (UeberlassenKategorieB.Empfaenger.darfPistole { f.toMensch with papier := f.papierB, platzFrei := f.platzFrei, einwilligungFehlt := false }) (ofBool (!(f.papierB == .waffenbesitzkarteB && f.vermerkTrifft)))
  | .c => f.toPerson.darfBesitzen

/-- § 20 Abs 1 und 2 mit § 21 Abs 3 und 4: Erlaubt sein Papier das Führen einer Schusswaffe der Kategorie B? -/
def Fall.fuehrtB (f : Fall) : Bool := Dokumente.fuhrenKatBZulaessig (f.papierB == .waffenpassB && !f.vermerkTrifft && Dokumente.umfang f.vermerkTaetigkeit f.taetigkeitAufrecht == .fuehrenUndBesitz) (f.papierB == .waffenbesitzkarteB) f.jagtMitJagdkarte f.jagtMitJagdkarte

/-- Darf er sie führen? -/
def Fall.darfFuehren (f : Fall) : Wertung :=
  match f.waffe with
  | .minderwirksam => AusnahmenVomWaffengesetz.darfMinderwirksameFuehren f.toMensch f.papiere f.anlass
  | .b _ => und f.darfHaben (ofBool f.fuehrtB)
  | .c => f.toPerson.darfFuehren f.anlass

/-- Was der Baum zu diesem Fall fragt. -/
def lageZu (f : Fall) : Lage where
  verbot := oder (ofBool f.waffenverbot) f.verbot11a
  volljaehrig := ofBool (decide (18 ≤ f.alter))
  schwach := ofBool (f.waffe == .minderwirksam)
  verboten := nein
  kategorieB := ofBool (f.waffe == .b true || f.waffe == .b false)
  papierB := ofBool f.papierDeckt
  fuehrenB := ofBool f.fuehrtB
  papierC := ofBool (f.papiere.any GewehreKategorieC.Papier.besitz || f.toPerson.schuetzeOhnePapier || f.darfBehalten)
  fuehrenC := ofBool (f.papiere.any GewehreKategorieC.Papier.fuehren || f.anlass.erlaubt)

/-- Ab 18 zählen nur das Waffenverbot und das Verbot für Drittstaatsangehörige. -/
theorem verboten_ab_18 (m : Mensch) (h : 18 ≤ m.alter) (s : Jugendliche.Sache) : m.verboten s = oder (ofBool m.waffenverbot) m.verbot11a := by
  have h' : decide (m.alter < 18) = false := by simp; omega
  simp only [Mensch.verboten, Jugendliche.Fall.verboten, h', Bool.false_and]
  cases m.waffenverbot <;> cases m.verbot11a <;> cases Jugendliche.Fall.bewilligungDeckt _ <;> rfl

/-- **Satz:** Für Erwachsene endet der Baum genau dann bei ‚haben und mitnehmen‘, wenn das Modell beides erlaubt, und genau dann bei ‚nur haben‘, wenn es nur den Besitz erlaubt. Bei ‚Waffenverbot‘ und ‚ohne Papier‘ endet er genau dann, wenn der Besitz verboten ist und feststeht, ob ein Waffenverbot gilt. -/
theorem waffe_baum_wie_modell (f : Fall) (h : 18 ≤ f.alter) :
    (auswerten (lageZu f) baum = some .beides ↔ f.darfHaben = ja ∧ f.darfFuehren = ja) ∧ (auswerten (lageZu f) baum = some .nurHaben ↔ f.darfHaben = ja ∧ f.darfFuehren = nein) ∧
    (auswerten (lageZu f) baum = some .verbot ∨ auswerten (lageZu f) baum = some .ohnePapier ↔ f.darfHaben = nein ∧ (lageZu f).verbot ≠ offen) := by
  have hv := verboten_ab_18 f.toMensch h
  have h18 : decide (18 ≤ f.alter) = true := by simpa using h
  have hj : decide (f.alter < 18) = false := by simp; omega
  simp only [Fall.darfHaben, Fall.darfFuehren, Fall.papierDeckt, AusnahmenVomWaffengesetz.darfMinderwirksameHaben, AusnahmenVomWaffengesetz.darfMinderwirksameFuehren, UeberlassenKategorieB.Empfaenger.darfPistole,
    GewehreKategorieC.Person.darfFuehren, GewehreKategorieC.Person.darfBesitzen, GewehreKategorieC.Person.darfErwerben, hv, hj, lageZu, h18, Bool.false_or, Bool.not_false, Bool.and_true]
  generalize oder (ofBool f.waffenverbot) f.verbot11a = v
  generalize f.papiere.any GewehreKategorieC.Papier.besitz = a
  generalize f.toPerson.schuetzeOhnePapier = b
  generalize f.darfBehalten = c
  generalize (f.papiere.any GewehreKategorieC.Papier.fuehren || f.anlass.erlaubt) = d
  generalize f.papierB.schusswaffeB = e
  generalize f.platzFrei = p
  generalize (f.papierB == .waffenbesitzkarteB && f.vermerkTrifft) = z
  generalize f.fuehrtB = g
  generalize f.waffe = w
  cases w
  · cases v <;> cases d <;> decide +revert
  · cases v <;> cases e <;> cases p <;> cases z <;> cases g <;> decide +revert
  · cases v <;> cases a <;> cases b <;> cases c <;> cases d <;> decide +revert

/-- **Satz:** Unter 18 endet der Baum ohne Waffenverbot immer beim Kasten für Jüngere. Ohne Ausnahmebewilligung darf man dann keine der drei Arten haben. -/
theorem waffe_baum_unter_18 (f : Fall) (h : f.alter < 18) (hv : oder (ofBool f.waffenverbot) f.verbot11a = nein) (ha : f.ausnahme = none) :
    auswerten (lageZu f) baum = some .jung ∧ f.darfHaben = nein := by
  have h18 : decide (18 ≤ f.alter) = false := by simp; omega
  have hj : decide (f.alter < 18) = true := by simpa using h
  refine ⟨by simp only [baum, auswerten, fragVerbot, fragVolljaehrig, lageZu, hv, h18]; rfl, ?_⟩
  have hs : ∀ s : Jugendliche.Sache, s.erfasst = true → f.toMensch.verboten s = ja := by
    intro s hs
    simp only [Mensch.verboten, Jugendliche.Fall.verboten, Jugendliche.Fall.bewilligungDeckt, ha, hj, hs]
    cases f.waffenverbot <;> cases f.verbot11a <;> rfl
  have h1 := hs .minderwirksam rfl
  have h2 := hs (.schusswaffe .b) rfl
  have h3 := hs (.schusswaffe .c) rfl
  simp only [Fall.darfHaben, AusnahmenVomWaffengesetz.darfMinderwirksameHaben, UeberlassenKategorieB.Empfaenger.darfPistole, GewehreKategorieC.Person.darfBesitzen, GewehreKategorieC.Person.darfErwerben, h1, h2, h3]
  cases f.waffe
  · rfl
  · generalize ofBool _ = x
    generalize ofBool _ = y
    cases x <;> cases y <;> rfl
  · generalize ofBool f.darfBehalten = x
    generalize ofBool _ = y
    cases x <;> cases y <;> rfl

/-- Ein Mensch von 30 Jahren ohne Papier, mit einem Gewehr der Kategorie C. -/
def ohneAlles : Fall := { GewehreKategorieC.ohnePapier with waffe := .c, papierB := .keines, platzFrei := false, vermerkFaustfeuerwaffen := false, vermerkTaetigkeit := false, taetigkeitAufrecht := false, jagtMitJagdkarte := false, anlass := .sonst }

/-- Eine Jägerin mit gültiger Jagdkarte. -/
def jaegerin : Fall := { ohneAlles with papiere := [.jagdkarte true], papierB := .jagdkarte }

/-- Jemand mit Waffenbesitzkarte für Kategorie B und einer Pistole. -/
def mitBesitzkarte : Fall := { ohneAlles with papiere := [.waffenbesitzkarte false], waffe := .b true, papierB := .waffenbesitzkarteB, platzFrei := true }

/-- **Befund:** Eine Waffenbesitzkarte genügt für Pistole und Gewehr zu Hause, zum Mitnehmen nicht. -/
theorem waffe_baum_besitzkarte :
    [mitBesitzkarte, { mitBesitzkarte with waffe := .c }, { mitBesitzkarte with waffe := .c, anlass := .wegZurSchiessstaette false }, { mitBesitzkarte with anlass := .wegZurSchiessstaette false }, { mitBesitzkarte with jagtMitJagdkarte := true }].map (fun f => auswerten (lageZu f) baum) =
      [some .nurHaben, some .nurHaben, some .beides, some .nurHaben, some .beides] := by
  decide

/-- Jemand von 23 Jahren mit Waffenpass und einer Pistole. -/
def mitWaffenpass : Fall := { mitBesitzkarte with alter := 23, papiere := [.waffenpass false], papierB := .waffenpassB }

/-- **Befund:** Ein Vermerk im Waffenpass kann das Mitnehmen verbieten: bis 25 bei Pistolen und Revolvern, oder sobald man die Tätigkeit nicht mehr ausübt, für die er ausgestellt wurde. Haben darf man die Pistole trotzdem. In der Waffenbesitzkarte verbietet der Vermerk bis 25 auch das Haben. -/
theorem waffe_baum_vermerk :
    [mitWaffenpass, { mitWaffenpass with vermerkTaetigkeit := true }, { mitWaffenpass with vermerkTaetigkeit := true, taetigkeitAufrecht := true }, { mitWaffenpass with vermerkFaustfeuerwaffen := true }, { mitWaffenpass with vermerkFaustfeuerwaffen := true, waffe := .b false }, { mitWaffenpass with vermerkFaustfeuerwaffen := true, alter := 24 }, { mitWaffenpass with vermerkFaustfeuerwaffen := true, alter := 25 },
      { mitBesitzkarte with vermerkFaustfeuerwaffen := true, alter := 24 }, { mitBesitzkarte with vermerkFaustfeuerwaffen := true, alter := 24, waffe := .b false }, { mitBesitzkarte with vermerkFaustfeuerwaffen := true, alter := 25 }].map (fun f => auswerten (lageZu f) baum) =
      [some .beides, some .nurHaben, some .beides, some .nurHaben, some .beides, some .nurHaben, some .beides, some .ohnePapier, some .nurHaben, some .nurHaben] := by
  decide

/-- **Befund:** Mit der Jagdkarte darf man das Gewehr haben und mitnehmen, die Pistole nicht haben. Das Luftdruckgewehr braucht zu Hause kein Papier. -/
theorem waffe_baum_beispiele :
    [ohneAlles, { ohneAlles with darfBehalten := true }, { ohneAlles with waffe := .minderwirksam }, jaegerin, { jaegerin with waffe := .b true }, { mitBesitzkarte with papierB := .waffenpassB }, { mitBesitzkarte with platzFrei := false },
      { mitBesitzkarte with waffenverbot := true }, { mitBesitzkarte with verbot11a := offen }].map (fun f => auswerten (lageZu f) baum) =
      [some .ohnePapier, some .nurHaben, some .nurHaben, some .beides, some .ohnePapier, some .beides, some .ohnePapier, some .verbot, none] := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem waffe_baum_jedes_blatt :
    [(⟨ja, ja, ja, ja, ja, ja, ja, ja, ja⟩ : Lage), ⟨nein, nein, ja, ja, ja, ja, ja, ja, ja⟩, ⟨nein, ja, nein, ja, ja, ja, ja, ja, ja⟩, ⟨nein, ja, nein, nein, ja, nein, ja, ja, ja⟩, ⟨nein, ja, nein, nein, nein, ja, ja, ja, nein⟩, ⟨nein, ja, nein, nein, ja, ja, ja, nein, nein⟩].map (auswerten · baum) =
      [some .verbot, some .jung, some .ausnahmeNoetig, some .ohnePapier, some .nurHaben, some .beides] := by
  decide

/-! ## Die Zeichnung -/

def Blatt.text : Blatt → String
  | .verbot => "Nein. Sie dürfen\nkeine Waffe haben."
  | .jung => "Nein, mit zwei Ausnahmen:\n• Die Behörde hat es bewilligt. Das geht\nab 16 für Jagd und Sport, nur für Gewehre\nder Kategorie C und schwache Waffen.\n• Sie brauchen die Waffe in der Lehre\noder Berufsausbildung."
  | .ausnahmeNoetig => "Nein, außer die Behörde hat\nfür Sie eine Ausnahme bewilligt.\nEinen Schalldämpfer dürfen Sie haben,\nwenn Sie mit gültiger Jagdkarte\nregelmäßig jagen."
  | .ohnePapier => "Nein. Ihnen fehlt\ndas richtige Papier.\nHaben Sie die Waffe schon?\nLesen Sie unter dem Bild."
  | .nurHaben => "Haben ja, mitnehmen nein.\nErlaubt ist nur der Transport:\nungeladen, im geschlossenen Behältnis\nund nur, um sie woandershin zu bringen."
  | .beides => "Ja, Sie dürfen sie haben\nund mitnehmen."

def Blatt.kennung : Blatt → String
  | .verbot => "b-verbot" | .jung => "b-jung" | .ausnahmeNoetig => "b-ausnahme" | .ohnePapier => "b-ohnepapier" | .nurHaben => "b-nurhaben" | .beides => "b-beides"

/-- Bestimmung zum Ergebnis; § 7 regelt, was Führen ist und was Transport. -/
def Blatt.nor : Blatt → String
  | .verbot => waffg12
  | .jung => waffg11
  | .ausnahmeNoetig => waffg17
  | .ohnePapier | .beides => waffg20
  | .nurHaben => waffg7

def diagramm : Diagramm where
  titel := "Darf ich diese Schusswaffe haben und mitnehmen?\nMitnehmen heißt: griffbereit bei sich haben, außerhalb von Wohnung und Betrieb.\nUnsicher bei einer Frage? Dann fragen Sie die Waffenbehörde."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.WaffG.DiagrammWaffe `AustrianLawLean.WaffG.DiagrammWaffe.waffe_baum_wie_modell
    (ohneDoppelte Frage.id baum.fragen).map (fun f => knoten f.id f.text (if f.id == "verbot" then .anfang else .zwischen) link f.nor) ++
    [Blatt.verbot, .jung, .ausnahmeNoetig, .ohnePapier, .nurHaben, .beides].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (baum.kanten Blatt.kennung)

/-- **Satz:** Jede Antwort hat ihren Pfeil, und es gibt keine weiteren: Von jeder der neun Fragen gehen genau zwei aus. -/
theorem waffe_baum_antwort_hat_pfeil : antwortenHabenPfeil Blatt.kennung baum diagramm = true ∧ diagramm.kanten.length = 18 := by decide +kernel

/-- **Satz:** Jeder Kasten verweist auf die richtige Bestimmung. -/
theorem waffe_baum_fundstellen :
    diagramm.knoten.map (fun k => (k.id, k.ris)) =
      [("verbot", "NOR40271900"), ("volljaehrig", "NOR40271899"), ("schwach", "NOR40271945"), ("fuehrenc", "NOR40271915"), ("verboten", "NOR40271905"), ("kategorieb", "NOR40119230"), ("papierb", "NOR40271907"), ("fuehrenb", "NOR40271907"), ("papierc", "NOR40271915"), ("b-verbot", "NOR40271900"), ("b-jung", "NOR40271899"), ("b-ausnahme", "NOR40271905"), ("b-ohnepapier", "NOR40271907"), ("b-nurhaben", "NOR12066044"), ("b-beides", "NOR40271907")].map
        (fun p => (p.1, risOderLeer p.2)) := by
  decide +kernel

/-- **Satz:** Das Bild hat genau einen Anfang, und nur die sechs Ergebnisse sind Endkästen. -/
theorem waffe_baum_anfang :
    (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verbot"] ∧ (diagramm.knoten.filter (fun k => decide (k.art = .ende))).length = 6 := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem waffe_baum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem waffe_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.WaffG.DiagrammWaffe
