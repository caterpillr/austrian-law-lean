import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Reiten, Vieh treiben und Weiden an Straßen (§§ 79, 80, 81 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 79 (`NOR40214083`) in Kraft ab 1. Juni 2019; § 80 (`NOR12155432`) in Kraft ab 1. Oktober 1994; § 81 (`NOR12146676`) in Kraft ab 1. Juli 1983.

* **Reiten auf der Straße:** allein ab 16, jünger nur in Begleitung Erwachsener. Im landwirtschaftlichen Betrieb darf man ab 12 allein reiten.
* **Wo:** auf der Fahrbahn; gibt es einen Reitweg, nur auf diesem. Der Gehsteig ist verboten. Die Fahrregeln gelten auch für Reiter.
* **Licht:** Bei Dunkelheit braucht man auf der Fahrbahn links eine hell leuchtende Laterne, wenn es sonst nicht hell genug ist.
* **Vieh treiben:** auf der rechten Fahrbahnseite, mit genug Treibern; lagern darf das Vieh auf der Straße nicht. Zug- und Reittiere darf eine Person höchstens zu dritt führen.
* **Weide ohne Zaun:** An Autobahnen, Vorrangstraßen und unübersichtlichen Straßen muss jemand das Vieh beaufsichtigen, wenn die Behörde das Gebiet nicht ausgenommen hat.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §79“, „StVO §80“ und „StVO §81“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Vom VwGH und VfGH fand sich keiner.

* **OGH 2 Ob 40/03a** (Dokumentnummer `JJR_20030327_OGH0002_0020OB00040_03A0000_001`): Das Reitverbot am Gehsteig schützt die Fußgänger, nicht Autolenker vor einem Zusammenstoß mit Pferden.
* **OGH 2 Ob 168/73** (Dokumentnummer `JJR_19731115_OGH0002_0020OB00168_7300000_001`): Auch auf das richtige Verhalten von Reitern darf man vertrauen.
* **OGH 2 Ob 560/84** (Dokumentnummer `JJR_19850115_OGH0002_0020OB00560_8400000_001`): Wer als Aufsicht mit jemandem ausreitet, der nicht reiten kann, haftet für den Reitunfall auf der Straße.
* **OGH 2 Ob 33/78** (Dokumentnummer `JJR_19780406_OGH0002_0020OB00033_7800000_001`): Wer das Vieh nachts anders sichert als vorgeschrieben, muss beweisen, dass der Schaden auch sonst eingetreten wäre.
* **OGH 2 Ob 111/73** (Dokumentnummer `JJR_19730913_OGH0002_0020OB00111_7300000_002`): Der Tierhalter muss sicherstellen, »daß der Viehtrieb nur die rechte Fahrbahnhälfte benützt«.
* **OGH 2 Ob 2326/96i** (Dokumentnummer `JJR_19961017_OGH0002_0020OB02326_96I0000_001`) und **8 Ob 204/75** (Dokumentnummer `JJR_19751008_OGH0002_0080OB00204_7500000_001`): Weder altes Herkommen noch das Zeichen „Achtung Tiere“ ersetzt die Aufsicht, wenn die Behörde keine Ausnahme verordnet hat.
* **OGH 2 Ob 347/68** (Dokumentnummer `JJR_19681121_OGH0002_0020OB00347_6800000_003`): »§ 81 Abs 2 StVO ist auf Hühner nicht anzuwenden.« Nach § 1320 ABGB muss der Halter sie laut Entscheidungstext trotzdem von der Straße fernhalten, wenn sein Haus nahe an einer einigermaßen häufig befahrenen Straße steht.
* **OGH 8 Ob 201/79** (`ECLI:AT:OGH0002:1979:RS0030386`): Der Landwirt muss als Tierhalter die richtige Verwahrung und Beaufsichtigung nach einem Schaden nicht beweisen, »wenn er nach § 81 Abs 3 StVO zum unbeaufsichtigten Weidegang berechtigt war«. Das gilt nicht, wenn er eine bösartige Eigenschaft des Tieres kannte oder kennen musste.
* **OGH 1 Ob 571/82** (Dokumentnummer `JJR_19820331_OGH0002_0010OB00571_8200000_001`): Wer sein Auto im Alpgebiet mit herkömmlich freiem Weidegang abseits stark befahrener Straßen abstellt, tut das in der Regel auf eigene Gefahr.

## Befunde

* **Ab 12 allein am Pferd** (`reiten_beispiele`): Das gilt nur im Rahmen eines landwirtschaftlichen Betriebs. Beim Ausritt in der Freizeit braucht man bis 16 einen erwachsenen Begleiter.
* **Vier Pferde an der Leine** (`koppel_beispiele`): Drei darf eine Person führen, vier nicht.
* **„Das war immer schon so“ genügt nicht** (`weide_beispiele`): Ohne Verordnung muss das Vieh an der Vorrangstraße beaufsichtigt sein, auch wenn freier Weidegang dort üblich ist.
* **Alm:** Für unübersichtliche Nebenstraßen muss die Behörde Alpgebiete ausnehmen, für Autobahnen und Vorrangstraßen nur ohne erhebliche Sicherheitsbedenken.

## Auslegung

* **Erwachsener Begleiter:** Das Gesetz sagt „Erwachsener“. Das Modell nimmt 18 Jahre an (§ 21 ABGB).
* **Reiter auf dem Bankett:** § 79 nennt „nur die Fahrbahn“; das Modell hält daher auch das Bankett für verboten.
* **Hühner an Autobahn und Vorrangstraße:** Der OGH hat nur Abs 2 (andere Straßen) ausgeschlossen, mit der Begründung, dass die Begriffe des Gesetzes auf Hühner nicht passen. Das spräche auch gegen Abs 1; weil es dazu keine Entscheidung gibt, bleibt das Ergebnis `offen`.
* **Längeres Halten mit Tieren:** § 80 Abs 5 verlangt beim kurzen Halten Vorsorge. Ein Verbot, länger zu halten, liest das Modell nicht hinein.
* **Reiter von Dienstpferden:** Ausgenommen sind nur Organe der Bundespolizei und nur von Abs 2 und 3, nicht vom Alter und der Eignung.

## Zeitlicher Bereich

* Die Ausnahme für die Polizei gilt seit 1. Juni 2019. Bis 30. September 1994 durfte man Vieh auf Gehsteigen, Radwegen und Banketten auch nicht treiben; heute verbietet § 80 Abs 4 dort nur mehr das Lagern. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Haftung des Tierhalters: § 1320 ABGB. Hunde: Landesrecht. Gespanne: `StVO.Fuhrwerk`. Reitwegzeichen: `StVO.Verkehrszeichen`.
* @nicht-modelliert p79/abs2/satz2-3: Verweis auf die Fahrregeln und auf Arm- und Lichtzeichen.
* @nicht-modelliert p80/abs2/satz2: Besondere Sicherheitsmaßnahmen bei Stieren; das Gesetz nennt keine.
* @nicht-modelliert p80/abs2/satz3: Gruppen und größere Abstände bei größeren Viehtrieben; ohne Zahlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 80, 81 StVO | `reiten_beispiele`, `reitort_beispiele`, `koppel_beispiele`, `viehtrieb_beispiele`, `weide_beispiele`

namespace AustrianLawLean.StVO.Tiere

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Reiten (§ 79) -/

/-- § 79 Abs 1: Darf jemand in diesem Alter auf der Straße reiten? Allein ab 16; jünger nur mit einem Erwachsenen (`begleiterAlter`) oder ab 12 im Rahmen eines landwirtschaftlichen Betriebs. Immer muss man geeignet und des Reitens kundig sein.
    * @key p79/abs1/satz1
    * @key p79/abs1/satz2 -/
def reitenErlaubt (alter : Nat) (begleiterAlter : Option Nat) (landwirtschaft : Bool) (geeignetUndKundig : Wertung) : Wertung :=
  let begleitet := match begleiterAlter with | some b => decide (18 ≤ b) | none => false
  und (ofBool (decide (16 ≤ alter) || begleitet || (landwirtschaft && decide (12 ≤ alter)))) geeignetUndKundig

/-- Befund (Grenzen beidseitig): Mit 16 darf man allein ausreiten, mit 15 nur mit einem Erwachsenen. Am Bauernhof genügen 12 Jahre. -/
theorem reiten_beispiele :
    reitenErlaubt 16 none false ja = ja ∧ reitenErlaubt 15 none false ja = nein ∧ reitenErlaubt 15 (some 18) false ja = ja ∧ reitenErlaubt 15 (some 17) false ja = nein ∧ reitenErlaubt 12 none true ja = ja ∧ reitenErlaubt 11 none true ja = nein ∧
    reitenErlaubt 11 (some 40) true ja = ja ∧ reitenErlaubt 30 none false nein = nein := by
  decide

/-- Teil der Straße. -/
inductive Flaeche where
  | fahrbahn
  | reitweg
  | gehsteig
  | gehweg
  | radfahranlage
  | bankett
  /-- Fläche neben der Straße. -/
  | nebenDerStrasse
  deriving DecidableEq, Repr

/-- § 79 Abs 2 Satz 1, Abs 4: Entspricht das Reiten hier dem Abs 2? Nur auf der Fahrbahn; hat die Straße einen Reitweg, nur auf diesem. Neben der Straße gilt die StVO nicht (`none`).
    Für die Bundespolizei auf Dienstpferden heißt `some true` nur, dass Abs 2 sie nicht bindet (Abs 4), nicht, dass das Reiten dort eigens erlaubt ist.
    * @key p79/abs2/satz1
    * @key p79/abs4 -/
def reitort (f : Flaeche) (reitwegVorhanden bundespolizei : Bool) : Option Bool :=
  if f = .nebenDerStrasse then none else some (bundespolizei || f == (if reitwegVorhanden then .reitweg else .fahrbahn))

/-- § 79 Abs 3 und 4: Braucht der Reiter links eine hell leuchtende Laterne? Auf der Fahrbahn bei Dämmerung, Dunkelheit, starkem Nebel oder entsprechender Witterung (`sichtVerlangtLicht`), wenn anderes Licht nicht ausreicht; die Bundespolizei nicht.
    * @key p79/abs3 -/
def laterneNoetig (f : Flaeche) (sichtVerlangtLicht andereBeleuchtungReicht : Wertung) (bundespolizei : Bool) : Wertung :=
  und (ofBool (f == .fahrbahn && !bundespolizei)) (und sichtVerlangtLicht (nicht andereBeleuchtungReicht))

/-- Befund: Am Gehsteig darf man nicht reiten. Gibt es einen Reitweg, ist auch die Fahrbahn verboten. -/
theorem reitort_beispiele :
    reitort .fahrbahn false false = some true ∧ reitort .fahrbahn true false = some false ∧ reitort .reitweg true false = some true ∧ reitort .gehsteig false false = some false ∧ reitort .bankett false false = some false ∧ reitort .gehsteig false true = some true ∧
    reitort .nebenDerStrasse false false = none ∧
    laterneNoetig .fahrbahn ja nein false = ja ∧ laterneNoetig .fahrbahn ja ja false = nein ∧ laterneNoetig .fahrbahn nein nein false = nein ∧ laterneNoetig .reitweg ja nein false = nein ∧ laterneNoetig .fahrbahn ja nein true = nein := by
  decide

/-! ## Viehtrieb (§ 80) -/

/-- § 80 Abs 2 Satz 1: Darf eine Person eine Koppel mit so vielen Zug- oder Reittieren führen? Höchstens drei.
    * @key p80/abs2/satz1 -/
def koppelErlaubt (tiere : Nat) : Bool := decide (tiere ≤ 3)

/-- Befund (Grenze beidseitig): Drei Pferde darf eine Person in einer Koppel führen, vier nicht. -/
theorem koppel_beispiele : koppelErlaubt 3 = true ∧ koppelErlaubt 4 = false := by
  decide

/-- Viehtrieb auf der Straße. -/
structure Viehtrieb where
  /-- Treiber und Führer sind für Zahl und Art der Tiere und für die Straße körperlich und geistig geeignet (Abs 1). -/
  geeignet : Wertung
  /-- Die Zahl der Treiber ist angemessen. -/
  genugTreiber : Wertung
  rechteFahrbahnseite : Bool
  /-- Der übrige Verkehr wird möglichst wenig behindert. -/
  wenigBehindert : Wertung
  deriving DecidableEq, Repr

/-- § 80 Abs 1 und 3: Wird das Vieh richtig getrieben?
    * @key p80/abs1
    * @key p80/abs3/satz1
    * @key p80/abs3/satz2 -/
def Viehtrieb.richtig (v : Viehtrieb) : Wertung := und (ofBool v.rechteFahrbahnseite) (und v.geeignet (und v.genugTreiber v.wenigBehindert))

/-- § 80 Abs 4: Verbietet es das Gesetz, das Vieh hier lagern zu lassen? Auf Fahrbahn, Gehweg, Gehsteig, Radfahranlage und Bankett. `false` heißt nur, dass Abs 4 es nicht verbietet; den Reitweg nennt er nicht.
    * @key p80/abs4 -/
def lagernVerboten : Flaeche → Bool
  | .fahrbahn | .gehweg | .gehsteig | .radfahranlage | .bankett => true
  | .reitweg | .nebenDerStrasse => false

/-- § 80 Abs 5: Haben die Treiber beim kurzen Halten auf der Straße richtig vorgesorgt? Gegen das Behindern und gegen das Gefährden anderer.
    * @key p80/abs5 -/
def halteVorsorge (gegenBehindern gegenGefaehrden : Wertung) : Wertung := und gegenBehindern gegenGefaehrden

/-- Lampen beim Viehtrieb. -/
inductive Lampen where
  | keine
  /-- Eine hell leuchtende Lampe. -/
  | eineHelle
  /-- Vorne ein Treiber mit weißem Licht nach vorne, hinten einer mit rotem nach hinten. -/
  | vorneWeissHintenRot
  /-- Hängt von den Lichtverhältnissen ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 80 Abs 6: Welche Lampen braucht der Viehtrieb? Bei Dämmerung, Dunkelheit, starkem Nebel oder entsprechender Witterung, wenn anderes Licht nicht ausreicht.
    * @key p80/abs6/satz1
    * @key p80/abs6/satz2 -/
def lampen (einzelneTiere : Bool) (sichtVerlangtLicht andereBeleuchtungReicht : Wertung) : Lampen :=
  match und sichtVerlangtLicht (nicht andereBeleuchtungReicht) with
  | ja => if einzelneTiere then .eineHelle else .vorneWeissHintenRot
  | nein => .keine
  | Wertung.offen => .offen

/-- Befund: Die Herde geht rechts auf der Fahrbahn und darf dort nicht lagern. Nachts braucht sie vorne weißes und hinten rotes Licht, die einzelne Kuh nur eine Lampe. -/
theorem viehtrieb_beispiele :
    let v : Viehtrieb := ⟨ja, ja, true, ja⟩
    v.richtig = ja ∧ ({ v with rechteFahrbahnseite := false } : Viehtrieb).richtig = nein ∧ ({ v with genugTreiber := nein } : Viehtrieb).richtig = nein ∧ ({ v with geeignet := nein } : Viehtrieb).richtig = nein ∧ ({ v with wenigBehindert := nein } : Viehtrieb).richtig = nein ∧
    lagernVerboten .fahrbahn = true ∧ lagernVerboten .bankett = true ∧ lagernVerboten .gehweg = true ∧ lagernVerboten .gehsteig = true ∧ lagernVerboten .radfahranlage = true ∧ lagernVerboten .reitweg = false ∧ lagernVerboten .nebenDerStrasse = false ∧
    halteVorsorge ja ja = ja ∧ halteVorsorge ja nein = nein ∧ halteVorsorge nein ja = nein ∧
    lampen false ja nein = .vorneWeissHintenRot ∧ lampen true ja nein = .eineHelle ∧ lampen false ja ja = .keine ∧ lampen false nein nein = .keine ∧ lampen false ja Wertung.offen = .offen := by
  decide

/-! ## Weiden an Straßen (§ 81) -/

/-- Weidende Tiere. -/
inductive Weidetier where
  | vieh
  | huhn
  deriving DecidableEq, Repr

/-- Straße neben der Weide. -/
inductive Strasse where
  | autobahn
  | vorrangstrasse
  /-- Andere Straße; `ausreichendeSicht`: Man sieht von ihr aus genug auf die Weide. -/
  | andere (ausreichendeSicht : Wertung)
  deriving DecidableEq, Repr

/-- § 81 Abs 1, 2 und 4: Muss jemand die weidenden Tiere beaufsichtigen und von der Straße fernhalten? Auf nicht abgezäunten Flächen an Autobahnen und Vorrangstraßen und an anderen Straßen ohne ausreichende Sicht. Nur eine an der Amtstafel kundgemachte Verordnung (`ausgenommen`) befreit davon. Bei Hühnern heißt `nein` nur, dass § 81 nicht gilt; die Haftung nach § 1320 ABGB bleibt.
    * @key p81/abs1
    * @key p81/abs2
    * @key p81/abs4 -/
def aufsichtNoetig (t : Weidetier) (abgezaeunt : Bool) (s : Strasse) (ausgenommen : Bool) : Wertung :=
  if abgezaeunt || ausgenommen then nein
  else match s, t with
    | .andere sicht, .vieh => nicht sicht
    | .andere _, .huhn => nein
    | _, .vieh => ja
    | _, .huhn => Wertung.offen

/-- § 81 Abs 3: Muss die Behörde das Gebiet ausnehmen? Alpgebiete und Gebiete mit herkömmlich freiem Weidegang (`alpeOderHerkommen`): für andere Straßen immer, für Autobahnen und Vorrangstraßen nur ohne erhebliche Bedenken der Verkehrssicherheit.
    * @key p81/abs3 -/
def ausnahmeZuVerordnen (s : Strasse) (alpeOderHerkommen erheblicheBedenken : Wertung) : Wertung :=
  match s with
  | .andere _ => alpeOderHerkommen
  | .autobahn | .vorrangstrasse => und alpeOderHerkommen (nicht erheblicheBedenken)

/-- Befund: An der Vorrangstraße braucht die Weide einen Zaun oder eine Aufsicht. Dass freier Weidegang dort üblich ist, befreit erst, wenn die Behörde es verordnet. -/
theorem weide_beispiele :
    aufsichtNoetig .vieh false .vorrangstrasse false = ja ∧ aufsichtNoetig .vieh false .autobahn false = ja ∧ aufsichtNoetig .vieh true .vorrangstrasse false = nein ∧ aufsichtNoetig .vieh false .vorrangstrasse true = nein ∧
    aufsichtNoetig .vieh false (.andere nein) false = ja ∧ aufsichtNoetig .vieh false (.andere ja) false = nein ∧ aufsichtNoetig .huhn false (.andere nein) false = nein ∧ aufsichtNoetig .huhn false .vorrangstrasse false = Wertung.offen ∧
    ausnahmeZuVerordnen (.andere nein) ja ja = ja ∧ ausnahmeZuVerordnen (.andere nein) nein nein = nein ∧ ausnahmeZuVerordnen .vorrangstrasse ja nein = ja ∧ ausnahmeZuVerordnen .vorrangstrasse ja ja = nein ∧ ausnahmeZuVerordnen .autobahn nein nein = nein ∧ ausnahmeZuVerordnen .autobahn ja ja = nein := by
  decide

end AustrianLawLean.StVO.Tiere
