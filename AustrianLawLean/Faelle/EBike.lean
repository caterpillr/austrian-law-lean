import AustrianLawLean.ABGB.Eigentum
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.Jugendschutz

/-!
# Fall 4.1: Das E-Bike der Großmutter

## Sachverhalt

Olga leiht ihrem Enkel Max für den Sommer ihr E-Bike. Max ist 15 und wohnt in Wien. Eines Abends um
23:30 trifft er auf der Straße Carla (30). Er gibt das Rad als seines aus und verkauft es ihr um
900 Euro. Carla glaubt ihm. Sie vereinbaren, dass sie in einer Woche zahlt, und Max übergibt ihr das Rad
gleich. Ein paar Tage später schenkt Carla das Rad ihrem Freund David. David weiß, dass es eigentlich
Olga gehört hat. Olga verlangt das Rad von David zurück. Max' Eltern haben vom Verkauf erfahren und
noch nicht entschieden, ob sie ihn genehmigen.

Durfte Max um diese Zeit draußen sein? Ist der Kaufvertrag wirksam? Wer ist Eigentümer geworden,
Carla, David, oder ist es noch Olga? Kann Olga das Rad von David herausverlangen? Und was ändert sich,
wenn Max das Rad gestohlen hat, wenn er erst 6 ist oder wenn Carla Bescheid wusste?

## Was der Fall zeigt

Ein einziger Sachverhalt geht durch drei Module: Jugendschutz Wien, Geschäftsfähigkeit Minderjähriger
und Eigentumserwerb. Vier Rechtssätze des OGH sind darin als Sätze oder Definitionen eingebaut. Das
Ergebnis: Ob das Rad am Ende Olga oder David gehört, entscheiden Max' Eltern, obwohl weder Olga noch
David am Vertrag beteiligt sind (`eltern_entscheiden`). Und für *alle* Varianten ist bewiesen: David
wird nie Eigentümer, ohne dass Carla es vorher war (`david_nur_ueber_carla`).

## Verwendete Normen

RIS, geltende Fassung am 3. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in den Modulen
`ABGB.Eigentum`, `ABGB.Geschaeftsfaehigkeit` und `WrJSchG.Ausgehzeiten`.

* § 8 Abs 1 WrJSchG 2002 (LWI40013307): Aufenthalt an allgemein zugänglichen Orten „von der Vollendung
  des 14. Lebensjahres bis zur Vollendung des 16. Lebensjahres nur in der Zeit von 5 Uhr bis 1 Uhr
  erlaubt“.
* § 170 Abs 1 ABGB (NOR40146782): „Ein minderjähriges Kind kann ohne ausdrückliche oder
  stillschweigende Einwilligung seines gesetzlichen Vertreters rechtsgeschäftlich weder verfügen noch
  sich verpflichten.“
* § 865 Abs 4 ABGB (NOR40193077): „Rechtsgeschäftliches Handeln von Minderjährigen unter sieben Jahren
  ist zur Gänze unwirksam. Bei anderen Minderjährigen ist das rechtsgeschäftliche Handeln mit
  Genehmigung ihres Vertreters und gegebenenfalls auch des Gerichts wirksam.“
* § 380 ABGB (NOR12018108): „Ohne Titel und ohne rechtliche Erwerbungsart kann kein Eigenthum erlangt
  werden.“
* § 367 Abs 1 ABGB (NOR40070091): Wer „die Sache gegen Entgelt […] von jemandem erworben hat, dem sie der
  vorige Eigentümer anvertraut hatte“, erwirbt als „rechtmäßige[r] und redliche[r] Besitzer das
  Eigentum“.
* § 366 ABGB (NOR12018094): Der Eigentümer kann „seine ihm vorenthaltene Sache von jedem Inhaber durch die
  Eigenthumsklage gerichtlich […] fordern“.
* OGH RS0010872 (gültiger Titel), RS0075168 (Vertrauensmann), RS0116643 (Entgelt, auch unbezahlt),
  RS0012000 (Wissen des Nachmanns schadet nicht); Wortlaut und ECLI in `ABGB.Eigentum`.

## Nicht modelliert

* Olgas Ansprüche gegen Max aus der Leihe und auf Schadenersatz (§ 367 Abs 1 letzter Satz lässt sie
  „unberührt“), Carlas Ansprüche gegen Max, Bereicherungsrecht, strafrechtliche Fragen.
* Ob die Eltern genehmigen: Das ist ihre Entscheidung, also ein Parameter.
* Der Schwebezustand bis zur Genehmigung (§ 865 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.EBike

open ABGB.Eigentum ABGB.Geschaeftsfaehigkeit

inductive Person
  | olga
  | max
  | carla
  | david
  deriving DecidableEq, Repr

inductive Sache
  | ebike
  deriving DecidableEq, Repr

/-- Was der Sachverhalt offenlässt oder eine Variante ändert. -/
structure Umstaende where
  /-- Alter von Max beim Verkauf. -/
  alterMax : Nat
  /-- Max' Eltern, seine gesetzlichen Vertreter, genehmigen den Verkauf. -/
  elternGenehmigen : Bool
  /-- Olga hat Max das Rad geliehen (sonst hat er es ihr weggenommen). -/
  geliehen : Bool
  /-- Carla glaubt, dass das Rad Max gehört. -/
  carlaRedlich : Bool
  deriving DecidableEq, Repr

/-- Der Sachverhalt wie erzählt. Offen ist nur, ob die Eltern genehmigen. -/
def wieErzaehlt (genehmigt : Bool) : Umstaende := ⟨15, genehmigt, true, true⟩

/-- Am Anfang gehört das Rad Olga. -/
def anfang : Zustand Person Sache := fun _ => .olga

/-- Der Kaufvertrag, aus Sicht des minderjährigen Max (§ 170 ABGB): 900 Euro für ein E-Bike sind kein
    Alltagsgeschäft, und das Rad war ihm nicht zur freien Verfügung überlassen, sondern geliehen. -/
def kaufvertrag (u : Umstaende) : Geschaeft :=
  { alter := u.alterMax, genehmigt := u.elternGenehmigen, nurVorteil := false,
    freieVerfuegung := false, alltagsgeschaeft := false, erfuellt := false }

/-- Max verkauft und übergibt das Rad an Carla. -/
def verkauf (u : Umstaende) : Erwerb Person Sache :=
  { von := .max, an := .carla, sache := .ebike,
    -- RS0010872: Der gute Glaube braucht einen gültigen Titel, und der hängt an § 170.
    titel := (kaufvertrag u).wirksam,
    -- Übergabe
    modus := true,
    redlich := u.carlaRedlich,
    -- 900 Euro vereinbart, noch nicht bezahlt: RS0116643
    entgelt := true,
    -- RS0075168: Vertrauensmann nur, wenn das Rad mit Olgas Willen zu Max kam.
    umstand := if u.geliehen then .anvertraut else .sonstig }

/-- Carla schenkt das Rad David, der Bescheid weiß. -/
def schenkung : Erwerb Person Sache :=
  { von := .carla, an := .david, sache := .ebike, titel := true, modus := true,
    redlich := false, entgelt := false, umstand := .sonstig }

/-- Wem das Rad nach dem Verkauf gehört. -/
def nachVerkauf (u : Umstaende) : Zustand Person Sache := anwenden anfang (verkauf u)

/-- Wem das Rad am Ende gehört. -/
def amEnde (u : Umstaende) : Zustand Person Sache := kette anfang [verkauf u, schenkung]

/-- Kann Olga das Rad von David herausverlangen (§ 366)? -/
def olgaKannFordern (u : Umstaende) : Bool := eigentumsklage (amEnde u) .olga .david .ebike false

/-- **Frage:** Durfte Max mit 15 um 23:30 allein auf der Straße sein?
    **Antwort:** Ja. Von 14 bis 16 gilt in Wien die Zeit von 5 bis 1 Uhr (§ 8 WrJSchG 2002). Mit 13
    hätte er um diese Zeit nicht allein draußen sein dürfen, strafbar wäre er aber auch dann nicht
    (§ 4 Abs 1 VStG). -/
theorem frage_ausgehzeit :
    Jugendschutz.aufenthaltErlaubt .wien
      { alter := 15, ort := Grundlagen.Ort.strasse, zeit := Grundlagen.Uhrzeit.um 23 30,
        begleitung := none, rechtfertigenderGrund := false, behoerdlichBeschraenkt := false }
      = some true ∧
    Jugendschutz.aufenthaltErlaubt .wien
      { alter := 13, ort := Grundlagen.Ort.strasse, zeit := Grundlagen.Uhrzeit.um 23 30,
        begleitung := none, rechtfertigenderGrund := false, behoerdlichBeschraenkt := false }
      = some false ∧
    Jugendschutz.strafen .wien
      { alter := 13, gewinnabsicht := false, erziehungsberechtigtOderBegleitperson := false }
      = some [] := by
  decide

/-- **Frage:** Ist der Kaufvertrag zwischen Max und Carla wirksam?
    **Antwort:** Nur wenn Max' Eltern ihn genehmigen. Max ist minderjährig (§ 21 Abs 2 ABGB), 900 Euro
    für ein E-Bike sind keine geringfügige Angelegenheit des täglichen Lebens (§ 170 Abs 3), und das
    Rad war ihm nicht zur freien Verfügung überlassen (§ 170 Abs 2). Es bleibt die Genehmigung
    (§ 170 Abs 1, § 865 Abs 4 ABGB). -/
theorem frage_vertrag (g : Bool) : (kaufvertrag (wieErzaehlt g)).wirksam = g := by
  cases g <;> decide

/-- **Frage:** Ist Carla Eigentümerin geworden, obwohl Max nicht Eigentümer war und sie noch nicht
    bezahlt hat?
    **Antwort:** Genau dann, wenn die Eltern genehmigen. Dann hat sie einen gültigen Titel
    (RS0010872) und die Übergabe (§ 380 ABGB). Max ist Vertrauensmann, weil Olga ihm das Rad selbst
    gegeben hat (RS0075168), Carla ist redlich, und dass sie noch nicht gezahlt hat, schadet nicht
    (RS0116643). Also § 367 ABGB. Ohne Genehmigung ersetzt ihr guter Glaube den fehlenden Titel nicht. -/
theorem frage_carla (g : Bool) : nachVerkauf (wieErzaehlt g) .ebike = .carla ↔ g = true := by
  cases g <;> decide

/-- **Frage:** Ist David Eigentümer geworden, obwohl er wusste, dass das Rad Olga gehört hat, und
    nichts dafür gezahlt hat?
    **Antwort:** Genau dann, wenn Carla Eigentümerin war. Dann erwirbt er vom Eigentümer, und sein
    Wissen schadet nicht (RS0012000), ebenso wenig, dass es ein Geschenk war. War Carla nicht
    Eigentümerin, erwirbt David nichts: Niemand kann mehr Recht übertragen, als er hat (§ 442 ABGB),
    und § 367 schützt weder unentgeltlichen noch unredlichen Erwerb. -/
theorem frage_david (g : Bool) :
    amEnde (wieErzaehlt g) .ebike = .david ↔ nachVerkauf (wieErzaehlt g) .ebike = .carla := by
  cases g <;> decide

/-- **Frage:** Kann Olga das Rad von David herausverlangen?
    **Antwort:** Nur wenn Max' Eltern den Verkauf nicht genehmigen. Dann ist sie Eigentümerin
    geblieben (§ 366 ABGB). Sonst bleiben ihr Ansprüche gegen Max, etwa auf Schadenersatz (§ 367
    Abs 1 letzter Satz); die erfasst das Modell nicht. -/
theorem frage_olga (g : Bool) : olgaKannFordern (wieErzaehlt g) = !g := by
  cases g <;> decide

/-- **Frage:** Wem gehört das Rad am Ende?
    **Antwort:** David, wenn Max' Eltern den Verkauf genehmigen, sonst Olga. Die Entscheidung der
    Eltern bestimmt den Eigentümer, obwohl weder Olga noch David am Vertrag beteiligt waren. -/
theorem eltern_entscheiden (g : Bool) :
    amEnde (wieErzaehlt g) .ebike = if g then .david else .olga := by
  cases g <;> decide

/-- **Frage:** Variante: Max hat das Rad nicht geliehen, sondern Olga heimlich weggenommen. Kann Carla
    dann Eigentümerin werden?
    **Antwort:** Nein, auch nicht mit Genehmigung der Eltern und auch nicht, wenn sie redlich ist. Max
    ist kein Vertrauensmann, denn das Rad kam nicht mit Olgas Willen zu ihm (RS0075168), und vom Dieb
    erwirbt man kein Eigentum. Das Rad bleibt Olgas, auch bei David. -/
theorem variante_gestohlen (g r : Bool) :
    nachVerkauf ⟨15, g, false, r⟩ .ebike = .olga ∧ amEnde ⟨15, g, false, r⟩ .ebike = .olga := by
  cases g <;> cases r <;> decide

/-- **Frage:** Variante: Max ist erst 6. Hilft dann die Genehmigung der Eltern?
    **Antwort:** Nein. Rechtsgeschäftliches Handeln von Kindern unter sieben ist zur Gänze unwirksam
    (§ 865 Abs 4 ABGB; zur Lesart siehe `ABGB.Geschaeftsfaehigkeit`). Das Rad bleibt Olgas. -/
theorem variante_sechs (g : Bool) : amEnde ⟨6, g, true, true⟩ .ebike = .olga := by
  cases g <;> decide

/-- **Frage:** Variante: Max ist schon 18. Wird Carla dann Eigentümerin, auch ohne die Eltern?
    **Antwort:** Ja. Als Volljähriger schließt Max den Vertrag selbst wirksam, und David erwirbt von
    Carla. -/
theorem variante_volljaehrig (g : Bool) :
    nachVerkauf ⟨18, g, true, true⟩ .ebike = .carla ∧ amEnde ⟨18, g, true, true⟩ .ebike = .david := by
  cases g <;> decide

/-- **Frage:** Variante: Carla wusste, dass das Rad Olga gehört. Wird sie mit Genehmigung der Eltern
    Eigentümerin?
    **Antwort:** Nein. Die Genehmigung macht den Vertrag wirksam, aber nicht Max zum Eigentümer, und
    § 367 schützt nur den redlichen Erwerber. -/
theorem variante_carla_weiss : nachVerkauf ⟨15, true, true, false⟩ .ebike = .olga := by
  decide

/-- **Frage:** Kann David in irgendeiner Variante Eigentümer werden, ohne dass Carla es vorher war?
    **Antwort:** Nein, für jedes Alter von Max und jede Kombination der übrigen Umstände. -/
theorem david_nur_ueber_carla (u : Umstaende) (h : amEnde u .ebike = .david) :
    nachVerkauf u .ebike = .carla := by
  revert h
  simp only [amEnde, nachVerkauf, kette, List.foldl, verkauf]
  generalize (kaufvertrag u).wirksam = w
  generalize u.carlaRedlich = r
  generalize u.geliehen = l
  revert w r l
  decide

end AustrianLawLean.Faelle.EBike
