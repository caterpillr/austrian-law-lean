import AustrianLawLean.KtnWBFG.Foerderungswerber
import AustrianLawLean.Grundlagen.Datum

/-!
# K-WBFG 2017: Ersterwerb von Wohnraum und Ende der Annuitätenzuschüsse (§§ 9, 22 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 27. Dezember 2026: § 9 (`LKT40011829`),
§ 22 (`LKT40011842`), beide seit 1. Jänner 2018. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 9 Abs 2 (`LKT40011829`):** „Allfällige nach den Richtlinien (Abs. 1) gewährte Annuitätenzuschüsse sind jedenfalls einzustellen und
  allfällige zu Unrecht empfangene Annuitätenzuschüsse rückzuerstatten, wenn 1. das Wohnobjekt weder vom Förderungswerber noch einer
  nahestehenden Person regelmäßig und ganzjährig zur Befriedigung eines dringenden Wohnbedürfnisses bewohnt wird und kein Grund für eine
  berechtigte Abwesenheit iSd § 12 Abs. 2 Z 1 vorliegt, oder 2. der Förderungskredit gekündigt wurde, oder 3. das Wohnobjekt anderen
  Personen überlassen wird, 4. das Eigentum am Wohnobjekt übertragen wird, oder 5. der Förderungskredit zur Gänze getilgt wurde.“; „Im Falle
  der Kündigung des Förderungskredits sind die seit dem Bestehen des Kündigungsgrundes ausgezahlten Annuitätenzuschüsse rückzuerstatten.“
* **§ 22 Abs 1 (`LKT40011842`, Auszüge):** „die Förderung an begünstigte Personen erfolgt, die Eigentümer (Miteigentümer) der Bauliegenschaft
  sind“; „für die Errichtung des zu erwerbenden Wohnraumes keine öffentlichen Mitteln gewährt und in Anspruch genommen worden sind“; „der zu
  erwerbende Wohnraum den Bestimmungen des I. Abschnittes entspricht“; „die Nutzfläche jeder Wohnung 130 m², bei mehr als fünf im gemeinsamen
  Haushalt lebenden Personen 150 m² nicht übersteigt“; „beim Ersterwerb von Eigenheimen die Baubewilligung für die Errichtung des Eigenheimes
  nicht länger als fünf Jahre zurückliegt“; „bei Wohnobjekten mit mehr als zwei Wohnungen eine barrierefreie Ausbildung des
  Erschließungsbereiches, des Parkplatzes (Tiefgarage) und aller Wohnungen durchgeführt wird“; „der in den Richtlinien der Landesregierung
  festgelegte höchstzulässige Verkaufspreis je m² Nutzfläche einer Wohnung nicht überschritten wird“; „der Kauf zu Fixpreisen oder, wenn es sich
  um eine gemeinnützige Bauvereinigung handelt, maximal zu den nach dem Wohnungsgemeinnützigkeitsgesetz zulässigen Preisen erfolgt“; „der
  Kaufvertrag dem Land vorgelegt wird und den Gesichtspunkten des Konsumentenschutzes, vor allem hinsichtlich Gewährleistung und
  Rücktrittsrecht des Käufers, entspricht“.
* **§ 22 Abs 2 Satz 1 und 3:** „Bei Wohnhäusern mit mehr als zwei Wohnungen und Bauvorhaben im Gruppenwohnbau darf eine Förderung ferner nur
  dann gewährt werden, wenn vor der Errichtung des Wohnhauses über Antrag des Bauorganisators (Abs. 1 Z 9) seitens des Landes Kärnten eine
  Zusage der grundsätzlichen Förderungsbereitschaft erfolgt ist.“; „Die Zusage darf nur erteilt werden, wenn die Voraussetzungen des Abs. 1 Z
  1, 2, 3, 4, 7, 8, 10, 11 und 12 und die Anforderungen der Richtlinien erfüllt sind.“
* **§ 22 Abs 2 letzter Satz:** „Werden Förderungsansuchen nicht spätestens innerhalb von drei Jahren nach dem festgesetzten Termin für die
  Vollendung des Bauvorhabens gestellt, verliert die Zusage ihre Gültigkeit.“
* **§ 5 Z 20 (`LKT40019910`):** „als Ersterwerb: der erstmalige Eigentumserwerb von Wohnraum direkt vom Errichter“.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Seit 1. Jänner 2018. Für Vorhaben nach dem IV. Abschnitt des alten Gesetzes, für die die Zusage der Förderungsbereitschaft vor diesem Tag erteilt
wurde, gilt das alte Recht (§ 50 Abs 5): `ersterwerb` liefert dafür `none`, ebenso für Anträge vor 2018.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (siehe `KtnWBFG.Mietwohnbau`): kein Rechtssatz zum K-WBFG.

## Befunde

* **Die fünf Jahre gelten nicht für Eigentumswohnungen** (`bewilligung_nicht_bei_wohnung`): Dort ist eine ältere Baubewilligung kein
  Hindernis.
* **Ein getilgter Kredit beendet den Zuschuss** (`zuschuss_endet`): Schon die vollständige Tilgung (Z 5), ebenso jede Überlassung oder
  Übertragung, beendet ihn, gleich ob dort noch gewohnt wird.

## Lesarten

* Z 6 nennt „Eigenheimen“; die Einleitung des Abs 1 nennt die Eigenheime im Gruppenwohnbau eigens, und § 5 Z 1 zählt sie zum Gruppenwohnbau aus
  Eigenheimen. Ob Z 6 auch für sie gilt, ist offen (`bewilligungW`).
* Die Zusage gilt, wenn das Ansuchen bis zum dritten Jahrestag des Vollendungstermins gestellt wird.
* Die fünf Jahre (Z 6) zählen ab dem Tag der Baubewilligung bis zum Tag des Antrags; am fünften Jahrestag ist die Voraussetzung noch erfüllt.
* Z 12 („die förderbare Nutzfläche § 15 Abs. 3 entspricht“) ist nicht gerechnet: Der Wortlaut lässt offen, was entsprechen heißt. Er ist die
  Eingabe `foerderflaecheEntspricht`.
* Für die Zusage nach Abs 2 nimmt das Modell die Tatsache, dass sie vor der Errichtung erfolgt ist.

## Nicht modelliert

* § 2 Abs 3 (Förderantrag, gesicherte Finanzierung) und § 43 Abs 1 (kein Baubeginn vor Annahme der Zusicherung): als erfüllt angenommen.
* Die Richtlinien nach § 22 Abs 3 (Höchstpreis, Förderungsausmaß) als Zahlen; sie sind Eingaben.
* § 22 Abs 1 Z 1 außer dem Verweis auf das Gesetz und die Richtlinien.
* § 9 Abs 1 (Höhe und Voraussetzungen der Zuschüsse nach den Richtlinien).
-/

-- Modultabelle: §§ 9 Abs 2, 22 K-WBFG 2017 (Ersterwerb, Annuitätenzuschüsse) | `bewilligung_nicht_bei_wohnung`, `zuschuss_endet`

namespace AustrianLawLean.KtnWBFG.Ersterwerb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnWBFG.Foerderungswerber

/-- Art des Objekts. -/
inductive Objekt where
  /-- Eigenheim (Einfamilienhaus). -/
  | eigenheim
  /-- Eigenheim im Gruppenwohnbau. -/
  | gruppenwohnbau
  /-- Eigentumswohnung. -/
  | eigentumswohnung
  deriving DecidableEq, Repr

/-- Der Ersterwerb mit den Voraussetzungen des § 22 Abs 1 Z 2 bis 12 und Abs 2. -/
structure Kauf where
  objekt : Objekt
  /-- Tag des Förderungsantrags. -/
  antrag : Datum
  /-- § 5 Z 20: erstmaliger Eigentumserwerb direkt vom Errichter. -/
  vomErrichter : Bool
  /-- § 50 Abs 5: Zusage der Förderungsbereitschaft nach dem alten Gesetz, vor dem 1. Jänner 2018. -/
  alteZusage : Bool
  /-- Z 2: die Käuferin ist Eigentümerin oder Miteigentümerin der Bauliegenschaft. -/
  eigentumAnLiegenschaft : Bool
  /-- Z 3: keine öffentlichen Mittel für die Errichtung. -/
  keineOeffentlichenMittel : Bool
  /-- Z 4: entspricht dem I. Abschnitt. -/
  abschnittEins : Bool
  /-- Z 5: Nutzfläche in m². -/
  flaecheM2 : Nat
  /-- Z 6: Tag der Baubewilligung (nur beim Eigenheim von Bedeutung). -/
  baubewilligung : Datum
  /-- Z 7: Wohnungen im Objekt. -/
  wohnungen : Nat
  /-- Z 7: barrierefreie Ausbildung von Erschließung, Parkplatz und allen Wohnungen. -/
  barrierefrei : Bool
  /-- Z 8: Verkaufspreis je m² in Cent. -/
  preisJeM2 : Nat
  /-- Z 8: Höchstpreis je m² in Cent nach den Richtlinien. -/
  hoechstPreisJeM2 : Nat
  /-- Z 9: Verkäufer ist Gemeinde, gemeinnützige Bauvereinigung oder befugter Bauträger oder Baumeister und grundbücherlicher Eigentümer. -/
  verkaeuferBefugtUndEigentuemer : Bool
  /-- Z 10: Fixpreis, oder bei gemeinnütziger Bauvereinigung höchstens der WGG-Preis. -/
  preisartZulaessig : Bool
  /-- Z 11: Kaufvertrag wird dem Land vorgelegt. -/
  vertragVorgelegt : Bool
  /-- Z 11: der Vertrag entspricht dem Konsumentenschutz (Wertung). -/
  konsumentenschutz : Wertung
  /-- Z 12: förderbare Nutzfläche entspricht § 15 Abs 3 (Eingabe, siehe Lesarten). -/
  foerderflaecheEntspricht : Wertung
  /-- Abs 2: Zusage der Förderungsbereitschaft vor der Errichtung. -/
  zusage : Bool
  /-- Abs 2 letzter Satz: der mit der Zusage festgesetzte Termin für die Vollendung. -/
  vollendungstermin : Datum
  deriving Repr

/-- § 50 Abs 1: Geltungsbeginn am 1. Jänner 2018; `stichtag` ist der Tag des Förderungsantrags. -/
def vorGeltungsbeginn (stichtag : Datum) : Bool := Datum.lt stichtag ⟨2018, 1, 1⟩

/-- § 22 Abs 1 Z 6: liegt die Baubewilligung beim Antrag nicht länger als fünf Jahre zurück? -/
def bewilligungJung (bewilligung antrag : Datum) : Bool := Datum.le antrag (Datum.plusJahre bewilligung 5)

/-- § 22 Abs 2: Ist eine Zusage vor der Errichtung nötig? -/
def zusageNoetig (objekt : Objekt) (wohnungen : Nat) : Bool := decide (objekt = .gruppenwohnbau) || decide (2 < wohnungen)

/-- § 22 Abs 2 letzter Satz: Die Zusage gilt noch, wenn das Ansuchen spätestens drei Jahre nach dem festgesetzten Vollendungstermin gestellt wird. -/
def zusageGilt (vollendungstermin antrag : Datum) : Bool := Datum.le antrag (Datum.plusJahre vollendungstermin 3)

/-- § 22 Abs 1 Z 6: die Fünfjahresgrenze. Beim Eigenheim im Gruppenwohnbau ist offen, ob sie gilt (Lesart, siehe Kopf). -/
def bewilligungW (objekt : Objekt) (bewilligung antrag : Datum) : Wertung :=
  match objekt with
  | .eigenheim => Wertung.ofBool (bewilligungJung bewilligung antrag)
  | .gruppenwohnbau => if bewilligungJung bewilligung antrag then .ja else .offen
  | .eigentumswohnung => .ja

/-- Die feststehenden Voraussetzungen (ohne die Wertungen, die Person und Z 6). -/
def tatsachen (k : Kauf) (haushalt : Nat) : Bool :=
  k.vomErrichter && k.eigentumAnLiegenschaft && k.keineOeffentlichenMittel && k.abschnittEins
  && decide (k.flaecheM2 ≤ ersterwerbNutzflaecheGrenzeM2 haushalt)
  && (!decide (2 < k.wohnungen) || k.barrierefrei)
  && decide (k.preisJeM2 ≤ k.hoechstPreisJeM2)
  && k.verkaeuferBefugtUndEigentuemer && k.preisartZulaessig && k.vertragVorgelegt
  && (!zusageNoetig k.objekt k.wohnungen || (k.zusage && zusageGilt k.vollendungstermin k.antrag))

/-- § 22: Ergebnis für die Förderung des Ersterwerbs. `none`: altes Recht (Antrag vor 2018 oder alte Zusage). Die Kürzung bei der
    Einkommensüberschreitung (§ 5a) kommt von der Person (`KtnWBFG.Foerderungswerber.ausgang`); ein feststehender Mangel des Kaufs geht vor offenen
    Wertungen. -/
def ersterwerb (g : Grenzen) (p : Person) (k : Kauf) : Option Ausgang :=
  if vorGeltungsbeginn k.antrag || k.alteZusage then none
  else some (
    if tatsachen k p.haushalt = false then .versagt
    else
      match ausgang g p, Wertung.und (bewilligungW k.objekt k.baubewilligung k.antrag)
        (Wertung.und k.konsumentenschutz k.foerderflaecheEntspricht) with
      | .versagt, _ => .versagt
      | _, .nein => .versagt
      | _, .offen => .offen
      | a, .ja => a)

/-- § 9 Abs 2: Die Tatsachen, die den Annuitätenzuschuss beenden. -/
structure Zuschuss where
  /-- Z 1: Förderungswerber oder eine nahestehende Person wohnt dort regelmäßig und ganzjährig. -/
  bewohnt : Bool
  /-- Z 1: ein Grund für eine berechtigte Abwesenheit nach § 12 Abs 2 Z 1. -/
  abwesenheitBerechtigt : Bool
  /-- Z 2: der Förderungskredit ist gekündigt. -/
  gekuendigt : Bool
  /-- Z 3: das Objekt wird anderen überlassen. -/
  anderenUeberlassen : Bool
  /-- Z 4: das Eigentum wird übertragen. -/
  eigentumUebertragen : Bool
  /-- Z 5: der Förderungskredit ist zur Gänze getilgt. -/
  kreditGetilgt : Bool
  deriving Repr

/-- § 9 Abs 2: Ist der Annuitätenzuschuss einzustellen? `none` für eine vor 2018 beantragte Förderung (`stichtag`). -/
def einzustellen (stichtag : Datum) (z : Zuschuss) : Option Bool :=
  if vorGeltungsbeginn stichtag then none
  else some ((!z.bewohnt && !z.abwesenheitBerechtigt) || z.gekuendigt || z.anderenUeberlassen || z.eigentumUebertragen || z.kreditGetilgt)

/-- § 9 Abs 2 letzter Satz: Bei Kündigung sind die seit dem Bestehen des Kündigungsgrundes ausgezahlten Zuschüsse zurückzuzahlen. `monatlich`
    sind die Zuschüsse je Monat in Cent, `seit` die Monate seit dem Entstehen des Grundes. -/
def rueckzuerstattenWegenKuendigung (stichtag : Datum) (gekuendigt : Bool) (monatlich seit : Nat) : Option Nat :=
  if vorGeltungsbeginn stichtag then none else some (if gekuendigt then monatlich * seit else 0)

/-! ## Beispiele -/

/-- Eine Eigentumswohnung mit 100 m² von 2026, alles erfüllt. -/
def beispielKauf : Kauf :=
  { objekt := .eigentumswohnung, antrag := ⟨2026, 5, 4⟩, vomErrichter := true, alteZusage := false, eigentumAnLiegenschaft := true, keineOeffentlichenMittel := true,
    abschnittEins := true, flaecheM2 := 100, baubewilligung := ⟨2015, 1, 1⟩, wohnungen := 8, barrierefrei := true, preisJeM2 := 400000,
    hoechstPreisJeM2 := 400000, verkaeuferBefugtUndEigentuemer := true, preisartZulaessig := true, vertragVorgelegt := true,
    konsumentenschutz := .ja, foerderflaecheEntspricht := .ja, zusage := true, vollendungstermin := ⟨2025, 1, 1⟩ }

example : ersterwerb geltend beispielPerson beispielKauf = some (.gefoerdert 0) := by decide +kernel
example : ersterwerb geltend beispielPersonCentUeber beispielKauf = some (.gefoerdert 25) := by decide +kernel
example : ersterwerb geltend beispielDreissigProzentPlus beispielKauf = some .versagt := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with antrag := ⟨2017, 12, 31⟩ } = none := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with alteZusage := true } = none := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with flaecheM2 := 131 } = some .versagt := by decide +kernel
example : ersterwerb geltend { beispielPerson with haushalt := 6 } { beispielKauf with flaecheM2 := 150 } = some (.gefoerdert 0) := by
  decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with preisJeM2 := 400001 } = some .versagt := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with barrierefrei := false } = some .versagt := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with barrierefrei := false, wohnungen := 2 } = some (.gefoerdert 0) := by
  decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with zusage := false } = some .versagt := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with zusage := false, wohnungen := 1, barrierefrei := false } =
    some (.gefoerdert 0) := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with konsumentenschutz := .offen } = some .offen := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with foerderflaecheEntspricht := .nein } = some .versagt := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with vomErrichter := false } = some .versagt := by decide +kernel
/-- Zusage: Vollendungstermin 4. Mai 2023, Antrag am 4. Mai 2026 noch rechtzeitig, bei Termin 3. Mai 2023 nicht mehr. -/
example : ersterwerb geltend beispielPerson { beispielKauf with vollendungstermin := ⟨2023, 5, 4⟩ } = some (.gefoerdert 0) ∧
    ersterwerb geltend beispielPerson { beispielKauf with vollendungstermin := ⟨2023, 5, 3⟩ } = some .versagt := by decide +kernel
example : ersterwerb geltend beispielPerson { beispielKauf with objekt := .gruppenwohnbau, baubewilligung := ⟨1980, 1, 1⟩ } = some .offen ∧
    ersterwerb geltend beispielPerson { beispielKauf with objekt := .gruppenwohnbau, baubewilligung := ⟨2024, 1, 1⟩ } =
      some (.gefoerdert 0) := by decide +kernel
/-- Eigenheim: Bewilligung am 4. Mai 2021, Antrag am 4. Mai 2026 noch innerhalb, am 5. Mai 2026 nicht mehr. -/
example : bewilligungJung ⟨2021, 5, 4⟩ ⟨2026, 5, 4⟩ = true ∧ bewilligungJung ⟨2021, 5, 4⟩ ⟨2026, 5, 5⟩ = false := by decide
example : einzustellen ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, false⟩ = some false := by decide
example : einzustellen ⟨2026, 1, 1⟩ ⟨false, true, false, false, false, false⟩ = some false := by decide
example : einzustellen ⟨2026, 1, 1⟩ ⟨false, false, false, false, false, false⟩ = some true := by decide
example : einzustellen ⟨2026, 1, 1⟩ ⟨true, false, true, false, false, false⟩ = some true ∧ einzustellen ⟨2026, 1, 1⟩ ⟨true, false, false, true, false, false⟩ = some true ∧
    einzustellen ⟨2026, 1, 1⟩ ⟨true, false, false, false, true, false⟩ = some true := by decide
example : rueckzuerstattenWegenKuendigung ⟨2026, 1, 1⟩ true 10000 7 = some 70000 ∧
    rueckzuerstattenWegenKuendigung ⟨2026, 1, 1⟩ false 10000 7 = some 0 := by decide
example : einzustellen ⟨2017, 12, 31⟩ ⟨false, false, false, false, false, false⟩ = none ∧
    rueckzuerstattenWegenKuendigung ⟨2017, 12, 31⟩ true 10000 7 = none := by decide

/-! ## Sätze -/

/-- § 22 Abs 1 Z 6: Bei Eigentumswohnungen hängt das Ergebnis nicht vom Tag der Baubewilligung ab. -/
theorem bewilligung_nicht_bei_wohnung (g : Grenzen) (p : Person) (k : Kauf) (d : Datum) (h : k.objekt = .eigentumswohnung) :
    ersterwerb g p { k with baubewilligung := d } = ersterwerb g p k := by
  obtain ⟨objekt, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _⟩ := k
  subst h
  rfl

example : ersterwerb geltend beispielPerson { beispielKauf with baubewilligung := ⟨1980, 1, 1⟩ } =
    ersterwerb geltend beispielPerson beispielKauf :=
  bewilligung_nicht_bei_wohnung _ _ _ _ rfl

/-- § 9 Abs 2 Z 5: Ein zur Gänze getilgter Kredit beendet den Zuschuss, gleich was sonst gilt. -/
theorem zuschuss_endet (d : Datum) (hd : vorGeltungsbeginn d = false) (z : Zuschuss)
    (h : z.kreditGetilgt = true ∨ z.anderenUeberlassen = true ∨ z.eigentumUebertragen = true) :
    einzustellen d z = some true := by
  rcases h with h | h | h <;> simp [einzustellen, hd, h]

example : einzustellen ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, true⟩ = some true :=
  zuschuss_endet _ (by decide) _ (Or.inl rfl)

end AustrianLawLean.KtnWBFG.Ersterwerb
