import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Kleingartengebietsverordnung: zulässige Bauten im Kleingartengebiet (§ 1, § 2 Abs 1 und 2, § 3)

Keine Rechtsauskunft. Siehe README.

Gesetz: Kleingartengebietsverordnung (Salzburg), Gesetzesnummer 20000704, Landesrecht Salzburg.

Fassung: Gesetzesnummer 20000704, RIS, geltend am 1. Jänner 2027. § 1 (`LSB40012154`), § 2 (`LSB40012155`), § 3 (`LSB40012156`), seit 1. März 2011.
Keine frühere Fassung dieser Verordnung ist im Modell; die Vorgängerverordnung vom 9. Februar 2004 (LGBl Nr 21/2004) trat am
1. März 2011 außer Kraft (§ 3 Abs 2) und ist nicht modelliert.

Zitate (RIS, CC BY 4.0):
* **§ 1:** „Als Bauten, die für die Nutzung einer im Flächenwidmungsplan als Kleingartengebiet (§ 36 Abs. 1 Z 2 ROG 2009) ausgewiesenen
  Grundfläche notwendig sind, sind nur zulässig:“ (Z 1: „Bauten, die tagsüber dem Aufenthalt von Personen für die kleingärtnerische
  Nutzung und der gesicherten Aufbewahrung von Gartenwerkzeugen dienen;“ Z 2: „Gewächshäuser.“)
* **§ 2 Abs 1:** „Auch als gemäß § 1 zugelassene Bauten dürfen in Kleingartengebieten nicht errichtet werden:“ (Z 1: „Bauten mit mehr als
  einem Geschoß;“ Z 2: „Bauten mit einer Heizung oder einer Feuerstätte, Rauch- oder Abgasfängen;“ Z 3 lit a: „in anderer als
  Holzbauweise;“ lit b: „mit einer Standfläche von über 14 m², worauf eine allfällige Veranda nicht anzurechnen ist;“ lit c: „mit einer
  Veranda von über 10 m²;“ Z 4: „Bauten gemäß § 1 Z 2 mit einer Standfläche von mehr als 10 m².“). Satz nach der Liste: „Diese Verbote
  gelten auch für die Änderung von Bauten.“
* **§ 2 Abs 2:** „Zu Zwecken des Wetterschutzes kann die Veranda auch mit aushängbaren Fenstern versehen werden.“
* **§ 3 Abs 1:** „Diese Verordnung tritt mit 1. März 2011 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage mit dem Titel ‚Kleingartengebietsverordnung‘ (VwGH, LVwG, VfGH, Justiz): kein Rechtssatz im RIS (Stand 1. Jänner 2027).
Das Modell setzt keine Rechtsprechung voraus.

## Geltungsbeginn

Die Verordnung gilt für Bauten, die ab dem 1. März 2011 errichtet oder geändert werden (§ 3 Abs 1). Für ältere Vorgänge gibt
`ergebnis` `none` aus, nie die heutige Regel. Die Vorgängerverordnung von 2004 ist hier nicht geprüft.

## Annahmen

* **Kleingartengebiet (Eingabe):** Ob die Grundfläche im Flächenwidmungsplan als Kleingartengebiet ausgewiesen ist, ist eine Tatsache, die
  der Aufrufer angibt. Ist sie nicht gegeben, gilt die Verordnung nicht; das ist `none` (nicht geregelt) und nicht `false`.
* **Notwendigkeit (Eingabe):** Ob der Bau für die Nutzung notwendig ist, zeigt die Art des Baus (`Art`); andere Bauten sind nach § 1
  nicht zulässig.
* **Nur notwendige Bedingung:** § 1 sagt „sind nur zulässig“. `stehtNichtEntgegen` gibt `true`, wenn diese Verordnung nicht entgegensteht; ob
  eine Bewilligung oder Anzeige nach dem Baupolizeigesetz nötig ist und was der Pachtvertrag sagt, ist nicht geprüft.
* **Standfläche und Veranda in Quadratzentimetern:** Die Grenzen 14 m² und 10 m² sind in cm² (140 000 und 100 000) gerechnet. Die
  Standfläche ohne Veranda ist die Eingabe `standflaecheCm2`. Den Abzug der Veranda nennt nur Z 3; beim Gewächshaus (Z 4) ignoriert das
  Modell `verandaCm2` (Lesart: ein Gewächshaus hat keine Veranda, eine angebaute Fläche zählt der Anwender zur Standfläche).
* **„Über“ und „mehr als“ sind echte Obergrenzen:** Ein Wert genau auf der Grenze ist zulässig; erst darüber greift das Verbot.
* **Verbote gelten auch für zugelassene Bauten:** Die Liste des § 2 Abs 1 gilt nach § 1 ebenso für die in § 1 genannten Bauten.

## Nicht modelliert

@nicht-modelliert 20000704/p2/abs2: Befugnis zu aushängbaren Fenstern an der Veranda; ohne Einfluss auf ein Verbot.
@nicht-modelliert 20000704/p3/abs2: Außerkrafttreten der Vorgängerverordnung von 2004; deren Inhalt ist nicht gelesen.

* Baurecht und Naturschutz außerhalb dieser Verordnung (Baubewilligung, Abstände, andere Landesgesetze).
* § 36 Abs 1 Z 2 ROG 2009 (Ausweisung im Flächenwidmungsplan): Eingabe, nicht geprüft.

## Befunde

* **Einem Bau mit mehr als einem Geschoß oder mit Heizung steht die Verordnung immer entgegen (`geschosse_heizung_verbot`):** Das gilt für beide Arten nach § 1
  und für die Änderung.
* **Die Holzbauweise wird nur bei Aufenthaltsbauten verlangt (`holzbau_nur_aufenthalt`, `holzbau_bei_gewaechshaus_ohne_wirkung`):** Ein Gewächshaus braucht keine Holzbauweise; die
  Grenze der Standfläche von 10 m² gilt aber für Gewächshäuser (§ 2 Abs 1 Z 4).
* **Vor dem 1. März 2011 gibt es keine Antwort aus dieser Verordnung (`stichtag_2011`, geprüft am 28. Februar 2011).**

## Beispiele
-/
-- Modultabelle: §§ 1 bis 3 Salzburger Kleingartengebietsverordnung (zulässige Bauten, Verbote, Stichtag) | `stichtag_2011`

namespace AustrianLawLean.SbgKGV.Bauten

open AustrianLawLean.Grundlagen

/-- Art des Baus nach § 1: Z 1 dient dem Aufenthalt tagsüber und der Aufbewahrung von Gartenwerkzeugen, Z 2 ist ein Gewächshaus.
    `andere` fällt unter keine Nummer des § 1 und ist nicht zulässig. -/
inductive Art where
  | aufenthalt
  | gewaechshaus
  | andere
  deriving DecidableEq, Repr

/-- Ein Bau mit den Tatsachen des § 2 Abs 1. Alle Felder sind Pflichtfelder (Eingaben in der kleinsten Einheit). -/
structure Bau where
  /-- Art nach § 1 (Z 1 oder Z 2) oder `andere`. -/
  art : Art
  /-- Anzahl der Geschoße (§ 2 Abs 1 Z 1). -/
  geschosse : Nat
  /-- Heizung, Feuerstätte, Rauch- oder Abgasfang (§ 2 Abs 1 Z 2). -/
  beheizt : Bool
  /-- Holzbauweise (§ 2 Abs 1 Z 3 lit a); nur für `aufenthalt` geprüft. -/
  holzbau : Bool
  /-- Standfläche in cm², ohne Veranda (§ 2 Abs 1 Z 3 lit b und Z 4). -/
  standflaecheCm2 : Nat
  /-- Veranda in cm² (§ 2 Abs 1 Z 3 lit c); `0`, wenn keine Veranda. -/
  verandaCm2 : Nat

/-- **§ 2 Abs 1 (Verbote):** `true`, wenn ein Verbot des § 2 Abs 1 greift. Für `andere` greift es immer (§ 1: nur zulässig sind die
    Bauten nach Z 1 und Z 2).

    @key 20000704/p2/abs1/satz1
    @key 20000704/p2/abs1/z1
    @key 20000704/p2/abs1/z2
    @key 20000704/p2/abs1/z3
    @key 20000704/p2/abs1/z4
    @key 20000704/p2/abs1/s1 -/
def verbotGreift (b : Bau) : Bool :=
  decide (1 < b.geschosse) || b.beheizt ||
    (match b.art with
     | .aufenthalt => !b.holzbau || decide (140000 < b.standflaecheCm2) || decide (100000 < b.verandaCm2)
     | .gewaechshaus => decide (100000 < b.standflaecheCm2)
     | .andere => true)

/-- **§ 1 und § 2 Abs 1:** `true`, wenn diese Verordnung dem Bau nicht entgegensteht: er ist von einer Art des § 1 und kein Verbot des § 2 Abs 1
    greift. § 1 sagt „nur zulässig“; `true` ist deshalb keine Zulässigkeit (Baurecht und Pachtvertrag sind nicht geprüft).

    @key 20000704/p1/t1/satz1
    @key 20000704/p1/z1
    @key 20000704/p1/z2 -/
def stehtNichtEntgegen (b : Bau) : Bool :=
  b.art != .andere && !verbotGreift b

/-- **Anwendung der Verordnung (Ergebnis):** `some true` heißt nur ‚diese Verordnung steht nicht entgegen‘; `none`, wenn die Grundfläche kein Kleingartengebiet ist oder der Bau vor dem 1. März 2011
    errichtet oder geändert wurde (`stichtag`); sonst `some (stehtNichtEntgegen b)`.

    @key 20000704/p3/abs1 -/
def ergebnis (inKleingarten : Bool) (stichtag : Datum) (b : Bau) : Option Bool :=
  if !inKleingarten then none
  else if Datum.lt stichtag ⟨2011, 3, 1⟩ then none
  else some (stehtNichtEntgegen b)

/-! ## Sätze -/

/-- **Mehrgeschoßig oder beheizt ist immer verboten (§ 2 Abs 1 Z 1 und 2):** Gleich welche Art und Maße, die Verordnung steht einem Bau mit mehr als einem Geschoß
    oder mit Heizung entgegen. Der Satz gilt auch für die Änderung eines Baus. -/
theorem geschosse_heizung_verbot (b : Bau) (h : 1 < b.geschosse ∨ b.beheizt = true) : stehtNichtEntgegen b = false := by
  have h' : (decide (1 < b.geschosse) || b.beheizt) = true := by
    rcases h with h1 | h2
    · simp [decide_eq_true h1]
    · simp [h2]
  unfold stehtNichtEntgegen verbotGreift
  rw [h']
  simp

/-- **Holzbau nur bei Aufenthaltsbauten (§ 2 Abs 1 Z 3 lit a):** Einem Aufenthaltsbau aus anderer Bauweise, sonst gleich, steht die Verordnung entgegen;
    ein Gewächshaus wird wegen der Holzbauweise nicht geprüft. -/
theorem holzbau_nur_aufenthalt (b : Bau) (h : b.art = .aufenthalt) (hk : b.holzbau = false) :
    stehtNichtEntgegen b = false := by
  unfold stehtNichtEntgegen verbotGreift
  simp [h, hk]

/-- **Vor 2011 keine Antwort (§ 3 Abs 1):** Für eine Errichtung am 28. Februar 2011 gibt es keine Antwort aus dieser Verordnung. -/
theorem stichtag_2011 (b : Bau) : ergebnis true ⟨2011, 2, 28⟩ b = none := by
  unfold ergebnis
  simp [Datum.lt]

/-- **Nicht im Kleingartengebiet ist nichts geregelt (Umkehrschluss ausgeschlossen):** Ohne Ausweisung gibt es keine Antwort `false`. -/
theorem kleingarten_ausserhalb_nicht_geregelt (b : Bau) (d : Datum) : ergebnis false d b = none := by
  unfold ergebnis
  simp

/-- **Holzbau ist für Gewächshäuser ohne Wirkung (§ 2 Abs 1 Z 3 lit a):** Die Holzbauweise nennt nur Aufenthaltsbauten; für ein
    Gewächshaus ändert ein anderer Wert von `holzbau` das Ergebnis nicht. -/
theorem holzbau_bei_gewaechshaus_ohne_wirkung (b : Bau) (h : b.art = .gewaechshaus) :
    stehtNichtEntgegen b = stehtNichtEntgegen { b with holzbau := !b.holzbau } := by
  unfold stehtNichtEntgegen verbotGreift
  simp [h]

/-! ## Beispiele

Jede Grenze wird an beiden Seiten gezeigt: 14 m² und 10 m² sind noch zulässig, darüber nicht. -/

/-- Ein Aufenthaltsbau mit 14 m² Standfläche und 10 m² Veranda, aus Holz, eingeschossig, unbeheizt. -/
def beispielAufenthalt : Bau :=
  { art := .aufenthalt, geschosse := 1, beheizt := false, holzbau := true,
    standflaecheCm2 := 140000, verandaCm2 := 100000 }

example : stehtNichtEntgegen beispielAufenthalt = true := by decide

/-- Derselben Hütte mit 14,0001 m² Standfläche steht die Verordnung entgegen. -/
example : stehtNichtEntgegen { beispielAufenthalt with standflaecheCm2 := 140001 } = false := by decide

/-- Eine Veranda von 10,0001 m² verbietet die Hütte. -/
example : stehtNichtEntgegen { beispielAufenthalt with verandaCm2 := 100001 } = false := by decide

/-- Ein Gewächshaus mit 10 m² (Grenze) und mit 10,0001 m² (darüber). -/
def beispielGewaechshaus : Bau := { art := .gewaechshaus, geschosse := 1, beheizt := false, holzbau := false, standflaecheCm2 := 100000, verandaCm2 := 0 }

example : stehtNichtEntgegen beispielGewaechshaus = true := by decide

example : stehtNichtEntgegen { beispielGewaechshaus with standflaecheCm2 := 100001 } = false := by decide

/-- Eine Garage ist kein Bau nach § 1; die Verordnung steht ihr entgegen, auch wenn sie klein ist. -/
example : stehtNichtEntgegen { beispielGewaechshaus with art := .andere } = false := by decide

/-- Die Antwort `none` tritt vor dem Stichtag und außerhalb des Kleingartengebiets ein, `some` danach. -/
example : ergebnis true ⟨2011, 3, 1⟩ beispielAufenthalt = some true := by decide

/-- Andere Bauten als die genannten sind vom Verbot erfasst. -/
theorem andere_art_verboten : verbotGreift { beispielAufenthalt with art := .andere } = true := by decide

end AustrianLawLean.SbgKGV.Bauten
