import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Fischereigesetz: Fischereiaufsicht und Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 20 (`LVB40041922`), § 22 (`LVB40045596`), § 30 (`LVB40045598`);
Gesetzesnummer `20000571`, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000; § 20 in der Fassung LGBl Nr 74/2021,
§§ 22 und 30 in der Fassung LGBl Nr 12/2026.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 20 Abs 1:** „Für jedes Fischereirevier ist vom Bewirtschafter des Fischereireviers, sofern er die Fischereiaufsicht nicht selbst
  ausübt, mindestens eine Person als Fischereiaufseher zu bestellen.“
* **§ 20 Abs 3:** „Als Fischereiaufseher kann nur bestellt werden, wer a) Inländer ist, b) volljährig ist, c) für diese Tätigkeit
  körperlich und kognitiv geeignet und im Hinblick auf diese als verlässlich anzusehen ist, d) den Fischerausweis (§ 14) besitzt und
  e) für diese Tätigkeit fachlich geeignet ist.“
* **§ 20 Abs 4 lit b:** Als verlässlich gilt nicht, wer „in den letzten drei Jahren vor der Bestellung mehr als zwei Mal wegen einer
  Übertretung fischereirechtlicher Vorschriften bestraft worden ist.“
* **§ 22 Abs 4:** „Der Fischereiaufseher kann Personen, die bei Übertretungen nach § 30 auf frischer Tat betreten werden, auffordern,
  ihm zur Behörde zu folgen“.
* **§ 30 Abs 2 und 3:** „mit einer Geldstrafe bis zu 5.000 Euro“ (lit a bis k), „mit einer Geldstrafe bis zu 1.000 Euro“ (lit l und m).
* **§ 30 Abs 5:** „Der Versuch ist strafbar.“

## Geltungsbeginn

§ 20 gilt in dieser Fassung seit 1. Jänner 2022; davor verlangte lit b die Vollendung des 19. Lebensjahres und es gab keine
Vermutung der Unverlässlichkeit (`LVB40007514`, am 31. Dezember 2021 gelesen). §§ 22 und 30 gelten in dieser Fassung seit 20. Februar
2026; die am 1. Jänner 2026 geltende Fassung des § 30 (`LVB40021291`) hatte dieselben Strafrahmen, verwies aber in lit d und l auf
§ 13 statt § 12. Für frühere Tage antworten die Funktionen mit `none`.

## Lesarten

* **„wegen … Diebstahls“:** Abs 4 lit a zählt die vorsätzliche, mit mehr als einjähriger Freiheitsstrafe bedrohte Handlung, den
  Diebstahl von Fischen oder Geräten, die Sachbeschädigung an Geräten und den Eingriff in ein fremdes Fischereirecht nebeneinander auf.
  Ob eine Verurteilung getilgt ist oder der beschränkten Auskunft unterliegt, ist Eingabe.
* **Drei Jahre vor der Bestellung:** Sicher gezählt werden Bestrafungen nach dem Tag drei Jahre vor der Bestellung und vor ihrem Tag.
  Ob der Tag, der genau drei Jahre zurückliegt, noch dazugehört und ob eine Bestrafung am Tag der Bestellung „vor der Bestellung“ liegt,
  sagt der Text nicht: Dort ist die Verlässlichkeit offen, wenn es auf diese Tage ankommt.
* **„Inländer“ (§ 20 Abs 3 lit a):** Das Gesetz erklärt den Begriff nicht; wer dazugehört, ist Eingabe. Ob Unionsrecht eine
  Gleichstellung verlangt, ist nicht geprüft.
* **Gründe in lit c:** Greift keine Vermutung nach Abs 4, bleibt die Verlässlichkeit eine Wertung.
* **Gerichtlich strafbare Taten:** § 30 bestimmt nichts Abweichendes; nach § 22 Abs 1 VStG (`NOR40147707`) ist die Tat dann keine
  Verwaltungsübertretung (etwa vorsätzliches Fischen in fremdem Fischereirecht, § 137 StGB). Ob das zutrifft, ist Eingabe.
* **Verfall:** § 30 Abs 4 regelt das Eigentum nicht; nach § 17 Abs 1 VStG (`NOR12063099`) nur bei Gegenständen des Täters oder
  Mitschuldigen oder ihm unter den dort genannten Umständen überlassenen (Eingabe). Rechte Dritter (Abs 2) sind nicht modelliert.
* **§ 22 Abs 4 lit a:** unbekannt, ohne Ausweis und ohne sonstige Feststellbarkeit der Identität, alle drei zusammen.

## Rechtsprechung

Abfragen am 25. Dezember 2026 (VwGH und Justiz, Suchwort ‚Fischereiaufseher‘): keine Treffer.

## Befunde

* **Drei Bestrafungen schaden, zwei nicht (`verlaesslich_drei_strafen`):** Mehr als zwei Bestrafungen in drei Jahren schließen die
  Bestellung aus, auch bei sonst bejahter Eignung.
* **Nur Inländer (`bestellbar_kein_inlaender`):** Wer nicht Inländer ist, kann nicht bestellt werden, auch wenn alle Wertungen
  offen sind.

## Nicht modelliert

* @nicht-modelliert 20000571/p20/abs5: Verordnungsermächtigung zur fachlichen Eignung.
* @nicht-modelliert 20000571/p22/abs1: hier nicht; siehe `VbgFischG.Aufseher.unverzueglichAnzuzeigen`.
* @nicht-modelliert 20000571/p22/abs2: hier nicht; siehe `VbgFischG.Aufseher.aufsehervorschriftsmaessig`.
* @nicht-modelliert 20000571/p30/abs1: die einzelnen Tatbestände im Wortlaut; hier nur als Kennung der litera.
* @nicht-modelliert 20000571/p22/abs3: hier nicht; siehe `VbgFischG.Aufseher.darfAnhalten` und `VbgFischG.Aufseher.darfDurchsuchen`.
* § 21 (Bewilligung, Widerruf, Angelobung): `VbgFischG.Aufseher`; § 30 Abs 1 im Wortlaut der einzelnen Tatbestände (hier nur als Kennung der litera).
* Die Verfolgungs- und Strafbarkeitsverjährung nach § 31 VStG und die Tilgung: eigene Module (`VStG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 22 und 30 Vbg. Fischereigesetz: Fischereiaufseher, Verlässlichkeit, Aufforderung zur Behörde, Strafrahmen | `verlaesslich_drei_strafen`, `bestellbar_kein_inlaender`, `hoechststrafe_hoechstens`

namespace AustrianLawLean.VbgFischG.Aufsicht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der gelesenen Fassung von § 20. -/
def standAufseher : Datum := ⟨2022, 1, 1⟩
/-- Beginn der gelesenen Fassung der §§ 22 und 30. -/
def standStrafen : Datum := ⟨2026, 2, 20⟩

/-! ## Braucht es einen Fischereiaufseher? (§ 20 Abs 1 und 2) -/

/-- § 20 Abs 1 und 2: Muss der Bewirtschafter eine andere Person bestellen? `selbst`: er will die Aufsicht selbst ausüben;
`geeignet`: er erfüllt die Voraussetzungen nach Abs 3. Ob er bei eigener Aufsicht auch eine Bewilligung der Behörde braucht
(Abs 2 Satz 2: §§ 21 und 22 sinngemäß), prüft die Funktion nicht; `nein` heißt nur, dass er keine andere Person bestellen muss.

@key p20/abs1
@key p20/abs2 -/
def andererAufseherNoetig (stichtag : Datum) (selbst : Bool) (geeignet : Wertung) : Option Wertung :=
  if Datum.lt stichtag standAufseher then none else some (nicht (und (ofBool selbst) geeignet))

example : andererAufseherNoetig ⟨2026, 1, 1⟩ true ja = some nein ∧ andererAufseherNoetig ⟨2026, 1, 1⟩ false ja = some ja ∧
    andererAufseherNoetig ⟨2026, 1, 1⟩ true nein = some ja ∧ andererAufseherNoetig ⟨2026, 1, 1⟩ true offen = some offen ∧
    andererAufseherNoetig ⟨2021, 12, 31⟩ true ja = none := by decide

/-! ## Verlässlichkeit (§ 20 Abs 4) -/

/-- Vorgeschichte der Person: eine der in lit a genannten, weder getilgte noch beschränkt auskunftsfähige Verurteilung, und die Tage
der Bestrafungen wegen Übertretungen fischereirechtlicher Vorschriften. -/
structure Vorgeschichte where
  verurteiltLitA : Bool
  strafen : List Datum
  deriving DecidableEq, Repr

/-- Zahl der Bestrafungen zwischen `ab` und `bis`; `ein = true` zählt beide Grenztage mit, `false` keinen. -/
def zaehle (strafen : List Datum) (ab bis : Datum) (ein : Bool) : Nat :=
  (strafen.filter fun d =>
    (if ein then Datum.le ab d else Datum.lt ab d) && (if ein then Datum.le d bis else Datum.lt d bis)).length

/-- § 20 Abs 4 und Abs 3 lit c: Ist die Person verlässlich? Bei einem Grund nach Abs 4 `nein`, sonst die allgemeine Wertung
`allgemein`; hängt die Zahl der Strafen an dem Tag genau drei Jahre vor der Bestellung oder am Tag der Bestellung selbst, ist das Ergebnis
offen.

@key p20/abs4 -/
def verlaesslich (bestellung : Datum) (v : Vorgeschichte) (allgemein : Wertung) : Option Wertung :=
  if Datum.lt bestellung standAufseher then none else
    let ab := Datum.plusMonate ⟨bestellung.jahr - 3, bestellung.monat, bestellung.tag⟩ 0
    let strikt := zaehle v.strafen ab bestellung false
    let weit := zaehle v.strafen ab bestellung true
    some <|
      if v.verurteiltLitA || decide (2 < strikt) then nein
      else if 2 < weit then und offen allgemein
      else allgemein

/-- Bestellung am 1. März 2026: Drei Strafen seit März 2023 und vor der Bestellung machen unverlässlich, zwei nicht; eine Strafe vom
1. März 2023 oder vom 1. März 2026 zählt nur vielleicht, eine vom 28. Februar 2023 nicht. -/
theorem verlaesslich_drei_strafen :
    verlaesslich ⟨2026, 3, 1⟩ ⟨false, [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 2, 28⟩]⟩ ja = some nein ∧
    verlaesslich ⟨2026, 3, 1⟩ ⟨false, [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 3, 1⟩]⟩ ja = some offen ∧
    verlaesslich ⟨2026, 3, 1⟩ ⟨false, [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 3, 2⟩]⟩ ja = some ja ∧
    verlaesslich ⟨2026, 3, 1⟩ ⟨false, [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩]⟩ ja = some ja ∧
    verlaesslich ⟨2026, 3, 1⟩ ⟨false, [⟨2023, 3, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩]⟩ ja = some offen ∧
    verlaesslich ⟨2026, 3, 1⟩ ⟨false, [⟨2023, 2, 28⟩, ⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩]⟩ ja = some ja := by decide

example : verlaesslich ⟨2026, 3, 1⟩ ⟨true, []⟩ ja = some nein ∧ verlaesslich ⟨2026, 3, 1⟩ ⟨false, []⟩ offen = some offen ∧
    verlaesslich ⟨2021, 3, 1⟩ ⟨false, []⟩ ja = none := by decide

/-! ## Bestellbarkeit (§ 20 Abs 3) -/

/-- Was § 20 Abs 3 verlangt. -/
structure Bewerber where
  inlaender : Bool
  geburt : Datum
  geeignet : Wertung
  fischerausweis : Bool
  fachlich : Wertung
  vorgeschichte : Vorgeschichte

/-- § 20 Abs 3: Kann die Person (am Tag der Bestellung) bestellt werden? Volljährig ist, wer das 18. Lebensjahr vollendet hat
(§ 21 Abs 2 ABGB).

@key p20/abs3 -/
def bestellbar (bestellung : Datum) (b : Bewerber) : Option Wertung :=
  (verlaesslich bestellung b.vorgeschichte b.geeignet).map fun v =>
    und (ofBool (b.inlaender && b.fischerausweis && decide (18 ≤ Datum.lebensalter b.geburt bestellung))) (und v b.fachlich)

/-- Wer nicht Inländer ist, kann nicht bestellt werden, auch wenn die Wertungen offen sind. (Ausgewiesen: entfaltet die Definition.) -/
theorem bestellbar_kein_inlaender (t : Datum) (b : Bewerber) (h : b.inlaender = false) (hs : Datum.lt t standAufseher = false) :
    bestellbar t b = some nein := by
  simp [bestellbar, verlaesslich, hs, h, und, ofBool]

def musterBewerber : Bewerber := ⟨true, ⟨2008, 3, 1⟩, ja, true, ja, ⟨false, []⟩⟩

example : bestellbar ⟨2026, 3, 1⟩ musterBewerber = some ja ∧ bestellbar ⟨2026, 2, 28⟩ musterBewerber = some nein ∧
    bestellbar ⟨2026, 3, 1⟩ { musterBewerber with fischerausweis := false } = some nein ∧
    bestellbar ⟨2026, 3, 1⟩ { musterBewerber with fachlich := offen } = some offen ∧
    bestellbar ⟨2026, 3, 1⟩ { musterBewerber with geeignet := nein } = some nein := by decide

example : bestellbar ⟨2026, 3, 1⟩ { musterBewerber with inlaender := false, geeignet := offen } = some nein :=
  bestellbar_kein_inlaender _ _ rfl (by decide)

/-! ## Aufforderung zur Behörde (§ 22 Abs 4) -/

/-- Die Umstände beim Betreten auf frischer Tat. -/
structure Betretung where
  aufFrischerTat : Bool
  unbekannt : Bool
  ohneAusweis : Bool
  identitaetNichtFeststellbar : Bool
  verdachtFlucht : Wertung
  /-- § 22 Abs 4 lit c: verharrt trotz Abmahnung in der strafbaren Handlung oder sucht sie zu wiederholen. -/
  verharrtOderVersuchtWiederholung : Bool

/-- § 22 Abs 4: Darf der Aufseher zum Folgen zur Behörde auffordern? (Befugnis.)

@key p22/abs4 -/
def darfAuffordern (stichtag : Datum) (b : Betretung) : Option Wertung :=
  if Datum.lt stichtag standStrafen then none else some <|
    und (ofBool b.aufFrischerTat)
      (oder (ofBool (b.unbekannt && b.ohneAusweis && b.identitaetNichtFeststellbar))
        (oder b.verdachtFlucht (ofBool b.verharrtOderVersuchtWiederholung)))

def musterBetretung : Betretung := ⟨true, true, true, false, nein, false⟩

example : darfAuffordern ⟨2026, 6, 1⟩ musterBetretung = some nein ∧
    darfAuffordern ⟨2026, 6, 1⟩ { musterBetretung with identitaetNichtFeststellbar := true } = some ja ∧
    darfAuffordern ⟨2026, 6, 1⟩ { musterBetretung with verdachtFlucht := offen } = some offen ∧
    darfAuffordern ⟨2026, 6, 1⟩ { musterBetretung with verharrtOderVersuchtWiederholung := true } = some ja ∧
    darfAuffordern ⟨2026, 6, 1⟩ { musterBetretung with aufFrischerTat := false, verharrtOderVersuchtWiederholung := true } = some nein ∧
    darfAuffordern ⟨2026, 2, 19⟩ musterBetretung = none := by decide

/-! ## Strafen (§ 30) -/

/-- Die Tatbestände des § 30 Abs 1 nach ihrer litera. -/
inductive Litera where
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  deriving DecidableEq, Repr

/-- § 30 Abs 2 und 3: Höchststrafe in Euro. `gerichtlich`: die Tat ist eine gerichtlich strafbare Handlung (§ 22 Abs 1 VStG), dann
keine Verwaltungsstrafe (`none`, ebenso vor dem 20. Februar 2026).

@key p30/abs2
@key p30/abs3 -/
def hoechststrafe (tattag : Datum) (gerichtlich : Bool) (lit : Litera) : Option Nat :=
  if Datum.lt tattag standStrafen || gerichtlich then none else
    match lit with
    | .l | .m => some 1000
    | _ => some 5000

/-- Keine Höchststrafe des § 30 übersteigt 5 000 Euro. (Ausgewiesen: entfaltet die Definition.) -/
theorem hoechststrafe_hoechstens (d : Datum) (g : Bool) (lit : Litera) (h : Nat) (e : hoechststrafe d g lit = some h) : h ≤ 5000 := by
  unfold hoechststrafe at e
  split at e
  · simp at e
  · cases lit <;> simp at e <;> omega

example : hoechststrafe ⟨2026, 6, 1⟩ false .c = some 5000 ∧ hoechststrafe ⟨2026, 6, 1⟩ false .k = some 5000 ∧
    hoechststrafe ⟨2026, 6, 1⟩ false .l = some 1000 ∧ hoechststrafe ⟨2026, 6, 1⟩ false .m = some 1000 ∧
    hoechststrafe ⟨2026, 6, 1⟩ true .c = none ∧ hoechststrafe ⟨2026, 2, 19⟩ false .c = none := by decide

example : ∀ h, hoechststrafe ⟨2026, 6, 1⟩ false .a = some h → h ≤ 5000 := fun h e => hoechststrafe_hoechstens _ _ _ h e

/-- § 30 Abs 1 und 4 mit § 17 Abs 1 VStG: Dürfen Gegenstände für verfallen erklärt werden? Nur bei lit c und m, wenn sie aus der
Übertretung herrühren oder zu ihr benützt wurden und `taeterSphaere` (Eigentum des Täters oder Mitschuldigen oder Überlassung an ihn,
deren Zweck der Berechtigte hätte erkennen müssen) zutrifft (Befugnis). `none`: vor dem 20. Februar 2026 oder gerichtlich strafbar.

@key p30/abs4 -/
def verfallMoeglich (tattag : Datum) (gerichtlich : Bool) (lit : Litera) (herruehrendOderBenuetzt : Bool) (taeterSphaere : Wertung) :
    Option Wertung :=
  if Datum.lt tattag standStrafen || gerichtlich then none else
    some (und (ofBool (herruehrendOderBenuetzt && (lit == .c || lit == .m))) taeterSphaere)

example : verfallMoeglich ⟨2026, 6, 1⟩ false .c true ja = some ja ∧ verfallMoeglich ⟨2026, 6, 1⟩ false .m true ja = some ja ∧
    verfallMoeglich ⟨2026, 6, 1⟩ false .f true ja = some nein ∧ verfallMoeglich ⟨2026, 6, 1⟩ false .c false ja = some nein ∧
    verfallMoeglich ⟨2026, 6, 1⟩ false .c true nein = some nein ∧ verfallMoeglich ⟨2026, 6, 1⟩ false .c true offen = some offen ∧
    verfallMoeglich ⟨2026, 6, 1⟩ true .c true ja = none := by decide

/-- § 30 Abs 5: Der Versuch ist strafbar, im Rahmen derselben Höchststrafe (Lesart: Abs 5 nennt keine eigene).

@key p30/abs5 -/
def hoechststrafeVersuch (tattag : Datum) (gerichtlich : Bool) (lit : Litera) : Option Nat := hoechststrafe tattag gerichtlich lit

example : hoechststrafeVersuch ⟨2026, 6, 1⟩ false .f = some 5000 := by decide

end AustrianLawLean.VbgFischG.Aufsicht
