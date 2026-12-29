import AustrianLawLean.TirFischG.Pacht

/-!
# Tiroler Fischereigesetz 2020: Meldungen, Besatz, Nahrungsentnahme, Weidgerechtigkeit (§§ 20 bis 22, 33)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 20 (`LTI40045326`), § 21 (`LTI40045327`), § 22
(`LTI40045328`), § 33 (`LTI40045339`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 20 Abs 4:** Inhaber einer Jahreslizenz melden „bis zum 15. Jänner des Folgejahres“; der Fischereiausübungsberechtigte
  legt Besatzmeldung und Fangverzeichnis „bis zum 28. Februar des Folgejahres“ dem Tiroler Fischereiverband vor.
* **§ 21 Abs 2:** Anzeigepflichtige Arten dürfen erst ausgesetzt werden, „wenn die Bezirksverwaltungsbehörde dem schriftlich
  zugestimmt hat oder das Aussetzen nicht innerhalb von vier Wochen nach dem Einlangen der vollständigen Anzeige“ mit Bescheid
  untersagt hat.
* **§ 21 Abs 4:** „Das Aussetzen von invasiven gebietsfremden Arten ist jedenfalls unzulässig.“
* **§ 21 Abs 6:** Das Aussetzen von Fischen, die das Brittelmaß erreicht haben, ist, „außer aufgrund einer bescheidmäßigen
  Anordnung nach Abs. 5, verboten“.
* **§ 22 Abs 3:** „Die Bewilligung ist auf längstens drei Jahre zu befristen.“
* **§ 33 Abs 2:** Jedenfalls nicht weidgerecht ist der Fischfang bei „Sprengstoffe, Schusswaffen, Harpunen, Betäubungsmittel und
  Gifte“, „Fischfallen und ständige Fangvorrichtungen in fließenden Gewässern“ und anderen Geräten dieses Absatzes.
* **§ 33 Abs 5:** „Von Berufsfischern dürfen Fischnetze verwendet werden, sofern in einer Verordnung nach Abs. 9 nicht anderes
  bestimmt ist.“
* **§ 33 Abs 7:** Ein Abfischen durch Beauftragte des Fischereirevierausschusses ist „im Vorhinein, spätestens am Vortag,
  anzuzeigen“.
* **§ 33 Abs 8:** „Die Abs. 1 bis 6 gelten nicht für das Fangen von Wassertieren im Rahmen notwendiger wiederkehrender
  Fischbestandsuntersuchungen“.

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1).

## Rechtsprechung

Zu §§ 20 bis 22 und 33 ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG,
Justiz zu ‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Invasive Arten auch nicht durch Anordnung (`invasiv_nie_tir`,** ausgewiesen: folgt unmittelbar aus der Definition).
* **Die Ausnahme des § 33 Abs 8 erfasst den ganzen Katalog (`untersuchung_nicht_erfasst`):** Sie nimmt die Abs 1 bis 6 aus, also
  auch die Verbote von Sprengstoffen und Giften und eine Verordnung nach Abs 4, nicht aber eine nach Abs 9; ob andere Gesetze sie verbieten, sagt das Modell nicht.
* **Nach vier Wochen ohne Untersagung darf ausgesetzt werden (`schweigen_erlaubt_besatz`).**

## Annahmen und Lesarten

* **Invasive Arten:** Ob eine Art invasiv ist, richtet sich nach dem Unionsrecht und ist Eingabe (`Art.invasiv`).
* **Verordnungen:** Die Listen nach § 21 Abs 1 und 2 sind nicht modelliert; die Art ist Eingabe.
* **§ 33 Abs 1:** Ob ein hier nicht genanntes Gerät geeignet ist, ist eine Wertung (`offen`); eine Verordnung nach Abs 4 kann
  weitere verbieten.
* **Vorjahr und Vortag:** ‚Spätestens am Vortag‘ heißt, der Tag der Anzeige liegt vor dem Tag des Abfischens.

## Nicht modelliert

* § 20 Abs 1 (Bewirtschaftungsziel), Abs 2 (Meldepflicht bei Missständen), Abs 3, Abs 5; § 21 Abs 3 Sätze 2 und 3 (Bewilligungsvoraussetzungen), Abs 7 und 8
  (Umweltorganisationen); § 20 Abs 4 Satz 2 die Meldung der Tageslizenz-Inhaber; § 22 Abs 1 (Voraussetzungen der
  Bewilligung), Abs 2, Abs 4; § 33 Inhalt der Verordnungen nach Abs 4 und 9, Abs 10.
* § 23 (Bewirtschaftungsbeschränkungen, vor allem für Hochgebirgsseen, etwa beim Besatz und bei den Lizenzen): Ein solcher
  Bescheid steht neben `aussetzenErlaubt` und `erteilbar` und ist dort nicht berücksichtigt. § 24 (Betreten fremder Grundstücke).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 20 Abs 4, 21, 22, 33 (Meldungen, Besatz, Weidgerechtigkeit) | `schweigen_erlaubt_besatz`, `untersuchung_nicht_erfasst`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 20 Abs 4: Fangverzeichnis und Besatzmeldung -/

/-- § 20 Abs 4 Satz 2: Meldung eines Jahreslizenz-Inhabers für das Jahr `j` bis 15. Jänner des Folgejahres. -/
def jahreslizenzMeldung (j : Nat) (eingang : Datum) : Option Wertung :=
  if vorInkrafttreten ⟨j, 12, 31⟩ then none else some (fristGewahrt ⟨j + 1, 1, 15⟩ eingang)

/-- § 20 Abs 4 Satz 3: Vorlage an den Verband bis 28. Februar des Folgejahres. -/
def fangverzeichnisVorlage (j : Nat) (eingang : Datum) : Option Wertung :=
  if vorInkrafttreten ⟨j, 12, 31⟩ then none else some (fristGewahrt ⟨j + 1, 2, 28⟩ eingang)

example : jahreslizenzMeldung 2026 ⟨2027, 1, 15⟩ = some ja := by decide +kernel
/-- Der 15. Jänner 2028 ist ein Samstag. -/
example : jahreslizenzMeldung 2027 ⟨2028, 1, 17⟩ = some offen := by decide +kernel
example : jahreslizenzMeldung 2027 ⟨2028, 1, 18⟩ = some nein := by decide +kernel
/-- Der 28. Februar 2027 ist ein Sonntag. -/
example : fangverzeichnisVorlage 2026 ⟨2027, 3, 1⟩ = some offen := by decide +kernel
example : fangverzeichnisVorlage 2026 ⟨2027, 3, 2⟩ = some nein := by decide +kernel
/-- Im Schaltjahr 2028 ist der 29. Februar nach dem 28. -/
example : fangverzeichnisVorlage 2027 ⟨2028, 2, 29⟩ = some nein := by decide +kernel
example : fangverzeichnisVorlage 2019 ⟨2020, 2, 1⟩ = none := by decide +kernel

/-! ## § 21: Aussetzen von Wassertieren -/

inductive Art where
  /-- in der Verordnung nach Abs 1 genannt. -/
  | freigestellt
  /-- in der Verordnung nach Abs 2 genannt. -/
  | anzeigepflichtig
  | invasiv
  | andere
  deriving DecidableEq, Repr

/-- Der Stand der Anzeige nach § 21 Abs 2: Einlangen der vollständigen Anzeige, schriftliche Zustimmung, Untersagung. -/
structure Anzeige where
  vollstaendig : Datum
  zustimmung : Bool
  untersagung : Option Datum

structure Besatz where
  art : Art
  brittelmassErreicht : Bool
  /-- Anordnung nach § 21 Abs 5. -/
  angeordnet : Bool
  anzeige : Option Anzeige
  /-- Bewilligung der Landesregierung nach Abs 3. -/
  bewilligt : Bool
  /-- Besatz in einer Fisch- oder Krebszucht (§ 34 Abs 11) oder einem Angelteich (§ 35 Abs 5): § 21 gilt nur mit Abs 4. -/
  zuchtOderAngelteich : Bool

/-- § 21 Abs 1 bis 6, § 34 Abs 11, § 35 Abs 5: `ja` heißt, dass § 21 dem Aussetzen am `tag` nicht entgegensteht. `none` vor
2021. -/
def aussetzenErlaubt (b : Besatz) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten tag then none
  else some <|
    if b.art = .invasiv then nein
    else if b.zuchtOderAngelteich then ja
    else if b.angeordnet then ja
    else if b.brittelmassErreicht then nein
    else match b.art with
      | .freigestellt => ja
      | .anzeigepflichtig =>
        match b.anzeige with
        | some a => if a.zustimmung then ja else fiktion (a.vollstaendig.plusTage 28) a.untersagung tag
        | none => nein
      | .andere => if b.bewilligt then ja else nein
      | .invasiv => nein

def musterBesatz : Besatz :=
  { art := .anzeigepflichtig, brittelmassErreicht := false, angeordnet := false,
    anzeige := some ⟨⟨2026, 3, 2⟩, false, none⟩, bewilligt := false,
    zuchtOderAngelteich := false }

/-- § 21 Abs 4: Invasive Arten sind auch bei Anordnung oder Bewilligung unzulässig. -/
theorem invasiv_nie_tir (b : Besatz) (tag : Datum) (h : b.art = .invasiv) (ht : vorInkrafttreten tag = false) :
    aussetzenErlaubt b tag = some nein := by
  simp [aussetzenErlaubt, ht, h]

example : aussetzenErlaubt { musterBesatz with art := .invasiv, angeordnet := true, bewilligt := true } ⟨2026, 6, 1⟩ =
    some nein := invasiv_nie_tir _ _ rfl (by decide +kernel)

theorem schweigen_erlaubt_besatz :
    aussetzenErlaubt musterBesatz ⟨2026, 3, 30⟩ = some nein ∧ aussetzenErlaubt musterBesatz ⟨2026, 3, 31⟩ = some ja := by
  decide +kernel

example : aussetzenErlaubt { musterBesatz with anzeige := none } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aussetzenErlaubt { musterBesatz with anzeige := some ⟨⟨2026, 3, 2⟩, true, none⟩ } ⟨2026, 3, 3⟩ = some ja := by
  decide +kernel
example : aussetzenErlaubt { musterBesatz with anzeige := some ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 20⟩⟩ } ⟨2026, 6, 1⟩ =
    some nein := by decide +kernel
example : aussetzenErlaubt { musterBesatz with brittelmassErreicht := true } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aussetzenErlaubt { musterBesatz with brittelmassErreicht := true, angeordnet := true } ⟨2026, 6, 1⟩ = some ja := by
  decide +kernel
example : aussetzenErlaubt { musterBesatz with art := .freigestellt, anzeige := none } ⟨2026, 6, 1⟩ = some ja := by
  decide +kernel
example : aussetzenErlaubt { musterBesatz with art := .andere } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aussetzenErlaubt { musterBesatz with art := .andere, bewilligt := true } ⟨2026, 6, 1⟩ = some ja := by
  decide +kernel
example : aussetzenErlaubt musterBesatz ⟨2020, 6, 1⟩ = none := by decide +kernel
example : aussetzenErlaubt { musterBesatz with zuchtOderAngelteich := true, brittelmassErreicht := true, anzeige := none }
    ⟨2026, 6, 1⟩ = some ja := by decide +kernel
example : aussetzenErlaubt { musterBesatz with zuchtOderAngelteich := true, art := .invasiv } ⟨2026, 6, 1⟩ = some nein := by
  decide +kernel

/-! ## § 22: Entnahme von Nahrung -/

/-- § 22 Abs 1 und 3: Die Bewilligung trägt am `tag`, wenn sie erteilt, nicht abgelaufen und nicht wegen Widerspruchs zur
Verordnung widerrufen ist. -/
def nahrungsbewilligungTraegt (erteilt ablauf tag : Datum) (widerrufen : Bool) : Bool :=
  Datum.le erteilt tag && Datum.le tag ablauf && !widerrufen

/-- § 22 Abs 3 Satz 1: Die Behörde darf auf längstens drei Jahre befristen. Ob eine längere Befristung den Bescheid unwirksam
macht, sagt der Text nicht. -/
def nahrungsBefristungZulaessig (erteilt ablauf : Datum) : Bool := Datum.le ablauf (erteilt.plusJahre 3)

example : nahrungsbewilligungTraegt ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ ⟨2028, 6, 1⟩ false = true := by decide +kernel
example : nahrungsbewilligungTraegt ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ ⟨2029, 1, 2⟩ false = false := by decide +kernel
example : nahrungsbewilligungTraegt ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ ⟨2028, 6, 1⟩ true = false := by decide +kernel
example : nahrungsBefristungZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = true := by decide +kernel
example : nahrungsBefristungZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩ = false := by decide +kernel

/-! ## § 33: Weidgerechtigkeit -/

/-- Fanggerät, Fangmittel oder Methode nach § 33 Abs 2 und 3. -/
inductive Fangmittel where
  | sprengstoffOderGift
  /-- Schusswaffen oder Harpunen. -/
  | schussOderHarpune
  | elektrofischen
  /-- Fischfallen und ständige Fangvorrichtungen in fließenden Gewässern. -/
  | falleFliessend
  | netz
  /-- Handdaubel zum Köderfischfang. -/
  | handdaubelKoeder
  /-- Stechen, Anreißen, Prellen, Keulen. -/
  | anreissenStechenKeulen
  | kuenstlichesLicht
  | vomFlugzeugOderFahrzeug
  | anderes
  deriving DecidableEq, Repr

/-- Die Umstände, unter denen § 33 Ausnahmen vorsieht. -/
structure Fang where
  mittel : Fangmittel
  berufsfischer : Bool
  /-- Gewinnung von Laichmaterial zu Aufzuchtzwecken. -/
  laichgewinnung : Bool
  /-- Ausnahmebewilligung nach Abs 6, die Gerät und Wasser deckt. -/
  bewilligt : Bool
  /-- Abfischung nach Abs 7: durch Beauftragte des Ausschusses, im Auftrag des Ausübungsberechtigten, zu einem der dort
  genannten Zwecke und unter Einhaltung der Vorgaben nach Abs 6 (hier zu einer Tatsache zusammengefasst). -/
  ausschussAbfischung : Bool
  /-- Anzeige der Abfischung spätestens am Vortag. -/
  amVortagAngezeigt : Bool
  /-- Untersuchung nach Art 5 oder 8 oder Programm nach Art 11 der Richtlinie 2000/60/EG. -/
  wasserrahmenUntersuchung : Bool
  /-- Eine Verordnung nach Abs 4 verbietet es (fällt unter die Ausnahme des Abs 8). -/
  verordnungAbs4Verbietet : Bool
  /-- Eine Verordnung nach Abs 9 verbietet es (bleibt auch bei Abs 8). -/
  verordnungAbs9Verbietet : Bool

/-- Ergebnis zu § 33. -/
inductive Weidgerecht where
  /-- § 33 Abs 1 bis 6 gelten nicht (Abs 8). -/
  | nichtErfasst
  | verboten
  /-- durch eine Ausnahme des § 33 gedeckt, im Übrigen nach Abs 1 zu beurteilen. -/
  | ausnahme
  /-- nicht im Katalog: ob geeignet, ist Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Ausnahmen für elektrischen Strom (Abs 6 und 7). -/
def stromGedeckt (f : Fang) : Bool :=
  f.bewilligt || (f.ausschussAbfischung && f.amVortagAngezeigt)

/-- § 33 Abs 2 bis 9. Abs 8 nimmt nur die Abs 1 bis 6 aus; ein Verbot der Verordnung nach Abs 9 bleibt. -/
def weidgerecht (f : Fang) : Weidgerecht :=
  if f.verordnungAbs9Verbietet then .verboten
  else if f.wasserrahmenUntersuchung then .nichtErfasst
  else if f.verordnungAbs4Verbietet then .verboten
  else match f.mittel with
    | .sprengstoffOderGift => .verboten
    | .schussOderHarpune => .verboten
    | .elektrofischen => if stromGedeckt f then .ausnahme else .verboten
    | .falleFliessend => .verboten
    | .netz => if f.berufsfischer || f.laichgewinnung || stromGedeckt f then .ausnahme else .verboten
    | .handdaubelKoeder => .ausnahme
    | .anreissenStechenKeulen => .verboten
    | .kuenstlichesLicht => .verboten
    | .vomFlugzeugOderFahrzeug => .verboten
    | .anderes => .offen

def musterFang : Fang :=
  { mittel := .netz, berufsfischer := false, laichgewinnung := false, bewilligt := false, ausschussAbfischung := false,
    amVortagAngezeigt := false, wasserrahmenUntersuchung := false,
    verordnungAbs4Verbietet := false, verordnungAbs9Verbietet := false }

/-- § 33 Abs 8: Bei einer Bestandsuntersuchung gilt für jedes Fangmittel weder der Katalog der Abs 2 und 3 noch eine Verordnung
nach Abs 4; nur ein Verbot nach Abs 9 bleibt. -/
theorem untersuchung_nicht_erfasst (f : Fang) (hu : f.wasserrahmenUntersuchung = true) (h9 : f.verordnungAbs9Verbietet = false) :
    weidgerecht f = .nichtErfasst := by
  simp [weidgerecht, hu, h9]

example : weidgerecht { musterFang with mittel := .sprengstoffOderGift, wasserrahmenUntersuchung := true } = .nichtErfasst :=
  untersuchung_nicht_erfasst _ rfl rfl
example : weidgerecht { musterFang with wasserrahmenUntersuchung := true, verordnungAbs4Verbietet := true } = .nichtErfasst := by
  decide
example : weidgerecht { musterFang with wasserrahmenUntersuchung := true, verordnungAbs9Verbietet := true } = .verboten := by
  decide
example : weidgerecht { musterFang with berufsfischer := true, verordnungAbs4Verbietet := true } = .verboten := by decide

/-- Sprengstoffe, Betäubungsmittel und Gifte: keine Ausnahme außer Abs 8. -/
theorem sprengstoff_immer_verboten (f : Fang) (h : f.mittel = .sprengstoffOderGift)
    (hu : f.wasserrahmenUntersuchung = false) : weidgerecht f = .verboten := by
  unfold weidgerecht; rw [hu, h]; cases f.verordnungAbs9Verbietet <;> cases f.verordnungAbs4Verbietet <;> rfl

example : weidgerecht { musterFang with mittel := .sprengstoffOderGift, berufsfischer := true, bewilligt := true } =
    .verboten := sprengstoff_immer_verboten _ rfl rfl
example : weidgerecht musterFang = .verboten := by decide
example : weidgerecht { musterFang with berufsfischer := true } = .ausnahme := by decide
example : weidgerecht { musterFang with laichgewinnung := true } = .ausnahme := by decide
example : weidgerecht { musterFang with berufsfischer := true, verordnungAbs9Verbietet := true } = .verboten := by decide
example : weidgerecht { musterFang with mittel := .elektrofischen, berufsfischer := true } = .verboten := by decide
example : weidgerecht { musterFang with mittel := .elektrofischen, bewilligt := true } = .ausnahme := by decide
example : weidgerecht { musterFang with mittel := .elektrofischen, ausschussAbfischung := true } = .verboten := by decide
example : weidgerecht { musterFang with mittel := .elektrofischen, ausschussAbfischung := true, amVortagAngezeigt := true } =
    .ausnahme := by decide
example : weidgerecht { musterFang with mittel := .handdaubelKoeder } = .ausnahme := by decide
example : weidgerecht { musterFang with mittel := .anreissenStechenKeulen } = .verboten := by decide
example : weidgerecht { musterFang with mittel := .anderes } = .offen := by decide

/-- § 33 Abs 7 Satz 2: Anzeige spätestens am Vortag. -/
def vortagsAnzeige (anzeige abfischung : Datum) : Bool := Datum.lt anzeige abfischung

example : vortagsAnzeige ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = true ∧ vortagsAnzeige ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ = false := by decide

/-- § 33 Abs 6 letzter Satz: Ausnahmebewilligung auf längstens drei Jahre. -/
def ausnahmeBefristungZulaessig (erteilt ablauf : Datum) : Bool := Datum.le ablauf (erteilt.plusJahre 3)

example : ausnahmeBefristungZulaessig ⟨2026, 5, 1⟩ ⟨2029, 5, 1⟩ = true := by decide +kernel
example : ausnahmeBefristungZulaessig ⟨2026, 5, 1⟩ ⟨2029, 5, 2⟩ = false := by decide +kernel

/-- § 33 Abs 6: Die Bewilligung ist auf Antrag zu erteilen, wenn der Zweck (Forschung oder Fischereiwirtschaft) und die vier
Voraussetzungen der lit a bis d vorliegen und kein Verbot einer Verordnung nach Abs 9 entgegensteht. -/
def ausnahmeZuBewilligen (antrag : Bool) (zweck geeignet fachkundig einrichtungen keineNachbarBeeintraechtigung : Wertung)
    (verordnungAbs9Verbietet : Bool) : Wertung :=
  if !antrag || verordnungAbs9Verbietet then nein
  else zweck.und (geeignet.und (fachkundig.und (einrichtungen.und keineNachbarBeeintraechtigung)))

example : ausnahmeZuBewilligen true ja ja ja ja ja false = ja := by decide
example : ausnahmeZuBewilligen true ja ja ja ja offen false = offen := by decide
example : ausnahmeZuBewilligen true ja ja nein ja offen false = nein := by decide
example : ausnahmeZuBewilligen true ja ja ja ja ja true = nein := by decide
example : ausnahmeZuBewilligen false ja ja ja ja ja false = nein := by decide

end AustrianLawLean.TirFischG
