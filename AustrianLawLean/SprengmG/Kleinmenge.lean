import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SprengmG.Lager

/-!
# Sprengmittellagerverordnung § 23: Aufbewahrung von Kleinmengen Schieß- und Sprengmittel

Fassung: RIS, Bundesrecht, Sprengmittellagerverordnung (Gesetzesnummer `20007123`), geltende Fassung am 1. Jänner 2027:
§ 23 (`NOR40126270`).

Heranzuziehen sind §§ 22 und 34 des Sprengmittelgesetzes 2010 und § 4 Abs 1 (Alter); sie stehen in `SprengmG.Besitz`
und `SprengmG.Lager`. Hier wird nur zusammengeführt, was für die Aufbewahrung außerhalb bewilligter Lager **alles** erfüllt
sein muss.

## Geltungsbeginn

Die Verordnung wurde 2010 kundgemacht (BGBl. II Nr. 483/2010). Das Modell hat keine Datumseingabe und antwortet für die
geltende Fassung; frühere Zeitpunkte sind nicht modelliert.

## Annahmen und Lesarten

* Die Berechtigung zum Besitz (Sprengmittelschein oder Schießmittelschein, oder eine gesetzliche Ausnahme wie § 6 Abs 6 oder
  § 23 Abs 2 SprengmG) ist eine Eingabe. Sie muss Art und Menge decken; dazu gehören die Auflagen des Scheins (§ 24 Abs 3).
* Die Verordnung gilt nicht für Lager nach dem MinroG, dem Munitionslagergesetz und § 2 Abs 16 GewO (§ 1). Dann ist das
  Ergebnis `offen`.
* § 23 nennt kein Gebot, Zünder getrennt von Sprengstoff aufzubewahren; Zündmittel dürfen nur in der Originalverpackung
  gelagert werden (Abs 5).
* Die angebrochene Verpackungseinheit und die Zündmittel: Gibt es keine, ist die Eingabe `ja` (erfüllt).
* `nein` heißt nur: diese Bedingung fehlt. `ja` heißt: nach § 34 Abs 2 und § 23 steht nichts entgegen, wenn alle Eingaben
  stimmen; Baurecht, Gewerberecht und Arbeitnehmerschutz bleiben daneben.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Alle Bedingungen zusammen (`kleinmengeErlaubt`):** Auch bis zehn Kilogramm darf nur aufbewahrt werden, wer zum Besitz
  berechtigt ist; der Raum muss geeignet, das Behältnis versperrt sein.

## Nicht modelliert

* Die Bauvorschriften für bewilligte Lager (§§ 3 bis 22) und § 25 (Übergang); die Bergbau-Sprengmittellagerungsverordnung.
* Ob ein Raum dem dauernden Aufenthalt dient, brandgefährdet oder trocken und frostsicher ist: Tatfragen, Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Sprengmittellagerverordnung mit §§ 22 und 34 Sprengmittelgesetz 2010 (Kleinmengen) | `kleinmengeErlaubt`, `wettbewerbFahrzeug`

namespace AustrianLawLean.SprengmG.Kleinmenge

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SprengmG.Lager (kleinmengeGramm)

/-- Die Tatsachen zu einer Aufbewahrung außerhalb bewilligter Lager. Jede Wertung sagt, ob die Bedingung erfüllt ist. -/
structure Aufbewahrung where
  /-- Die Verordnung gilt (§ 1: kein Lager nach MinroG, Munitionslagergesetz oder § 2 Abs 16 GewO). -/
  verordnungGilt : Wertung
  /-- Bewilligung zum Besitz dieser Stoffe (§§ 22, 23 SprengmG) oder gesetzliche Ausnahme, Menge und Auflagen gedeckt. -/
  berechtigt : Wertung
  /-- § 4 Abs 1 SprengmG: Mindestalter erreicht. -/
  alterErreicht : Wertung
  /-- Gesamte außerhalb bewilligter Lager an diesem Ort gelagerte Menge. -/
  gramm : Nat
  /-- § 23 Abs 1: Behältnis versperrt. -/
  behaeltnisVersperrt : Wertung
  /-- Abs 2 Z 1: Der Raum dient nicht dem dauernden Aufenthalt von Personen. -/
  keinAufenthaltsraum : Wertung
  /-- Abs 2 Z 2: kein allgemein zugänglicher Teil eines Hauses und kein Dachboden. -/
  nichtAllgemeinNochDachboden : Wertung
  /-- Abs 2 Z 3: kein brandgefährdeter Raum (Heizraum, Brennstofflager). -/
  nichtBrandgefaehrdet : Wertung
  /-- Abs 2 Z 4: trocken, frostsicher, höchstens 50 Grad. -/
  trockenFrostsicherBis50Grad : Wertung
  /-- Abs 3 Satz 1: geeignete Löschhilfen. -/
  loeschhilfen : Wertung
  /-- Abs 3 Satz 1: Vorkehrungen gegen unbefugten Zugriff. -/
  zugriffVerhindert : Wertung
  /-- Abs 3 Satz 2: angebrochene Verpackungseinheiten geschützt (oder keine vorhanden). -/
  anbruchGesichert : Wertung
  /-- Abs 4 Satz 1: kein Rauchen, kein Feuer, kein offenes Licht, keine funkenziehenden Werkzeuge. -/
  keinFeuer : Wertung
  /-- Abs 4 Satz 2: Hinweistafel am Eingang. -/
  hinweistafel : Wertung
  /-- Abs 5: Zündmittel nur in der Originalverpackung (oder keine vorhanden). -/
  zuendmittelOriginal : Wertung
  deriving Repr

/-- Muster: alle Bedingungen erfüllt, ein Kilogramm. -/
def musterErfuellt : Aufbewahrung :=
  { verordnungGilt := .ja, berechtigt := .ja, alterErreicht := .ja, gramm := 1000, behaeltnisVersperrt := .ja,
    keinAufenthaltsraum := .ja, nichtAllgemeinNochDachboden := .ja, nichtBrandgefaehrdet := .ja,
    trockenFrostsicherBis50Grad := .ja, loeschhilfen := .ja, zugriffVerhindert := .ja, anbruchGesichert := .ja,
    keinFeuer := .ja, hinweistafel := .ja, zuendmittelOriginal := .ja }

/-- Alle Bedingungen zugleich (Kleene-„und“): `nein` schlägt `offen`. -/
def alle (bs : List Wertung) : Wertung :=
  bs.foldr Wertung.und .ja

/-- Die Bedingungen von § 34 Abs 2 SprengmG und § 23 Abs 1 bis 5 der Verordnung. -/
def Aufbewahrung.bedingungen (a : Aufbewahrung) : List Wertung :=
  [Wertung.ofBool (decide (a.gramm ≤ kleinmengeGramm)), a.berechtigt, a.alterErreicht, a.behaeltnisVersperrt,
    a.keinAufenthaltsraum, a.nichtAllgemeinNochDachboden, a.nichtBrandgefaehrdet, a.trockenFrostsicherBis50Grad,
    a.loeschhilfen, a.zugriffVerhindert, a.anbruchGesichert, a.keinFeuer, a.hinweistafel, a.zuendmittelOriginal]

/-- Darf so aufbewahrt werden (§ 34 Abs 2 SprengmG, § 23 Abs 1 bis 5)? `ja` nur, wenn alle Bedingungen bejaht sind und die
    Menge höchstens zehn Kilogramm beträgt; `nein`, wenn eine sicher fehlt oder die Menge darüber liegt; sonst `offen`. Gilt
    die Verordnung nicht sicher, ist das Ergebnis `offen`.
    @key 20007123/p23/abs1
    @key 20007123/p23/abs2/satz1
    @key 20007123/p23/abs2/z1
    @key 20007123/p23/abs2/z2
    @key 20007123/p23/abs2/z3
    @key 20007123/p23/abs2/z4
    @key 20007123/p23/abs3/satz1
    @key 20007123/p23/abs3/satz2
    @key 20007123/p23/abs4/satz1
    @key 20007123/p23/abs4/satz2
    @key 20007123/p23/abs5 -/
def kleinmengeErlaubt (a : Aufbewahrung) : Wertung :=
  if a.verordnungGilt = .ja then alle a.bedingungen else .offen

/-- § 23 Abs 6: Aus Anlass eines Schießwettbewerbs dürfen Schießmittel bis zehn Kilogramm im verschlossenen Fahrzeug, im
    geschlossenen Behältnis, von außen nicht sichtbar und nur für die unbedingt erforderliche Dauer aufbewahrt werden. Die
    Berechtigung zum Besitz bleibt Voraussetzung. Gilt nur für Schießmittel, nicht für Sprengmittel.
    @key 20007123/p23/abs6/satz1
    @key 20007123/p23/abs6/satz2 -/
def wettbewerbFahrzeug (berechtigt anlassWettbewerb nurSchiessmittel : Wertung) (gramm : Nat)
    (fahrzeugVerschlossen behaeltnisGeschlossen nichtSichtbar nurErforderlicheDauer : Wertung) : Wertung :=
  Wertung.und berechtigt (Wertung.und anlassWettbewerb (Wertung.und nurSchiessmittel
    (Wertung.und (Wertung.ofBool (decide (gramm ≤ kleinmengeGramm))) (Wertung.und fahrzeugVerschlossen
      (Wertung.und behaeltnisGeschlossen (Wertung.und nichtSichtbar nurErforderlicheDauer))))))

/-! ## Beispiele -/

example : kleinmengeErlaubt musterErfuellt = .ja := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with gramm := 10000 } = .ja := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with gramm := 10001 } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with berechtigt := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with berechtigt := .offen } = .offen := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with alterErreicht := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with behaeltnisVersperrt := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with keinAufenthaltsraum := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with nichtAllgemeinNochDachboden := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with nichtBrandgefaehrdet := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with trockenFrostsicherBis50Grad := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with loeschhilfen := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with zugriffVerhindert := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with anbruchGesichert := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with keinFeuer := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with hinweistafel := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with zuendmittelOriginal := .nein } = .nein := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with verordnungGilt := .offen } = .offen := by decide +kernel
example : kleinmengeErlaubt { musterErfuellt with verordnungGilt := .nein } = .offen := by decide +kernel

example : wettbewerbFahrzeug .ja .ja .ja 10000 .ja .ja .ja .ja = .ja := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .ja 10001 .ja .ja .ja .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .nein .ja .ja 1 .ja .ja .ja .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .nein .ja 1 .ja .ja .ja .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .nein 1 .ja .ja .ja .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .ja 1 .nein .ja .ja .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .ja 1 .ja .nein .ja .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .ja 1 .ja .ja .nein .ja = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .ja 1 .ja .ja .ja .nein = .nein := by decide +kernel
example : wettbewerbFahrzeug .ja .ja .ja 1 .ja .ja .ja .offen = .offen := by decide +kernel

/-! ## Sätze -/

/-- Ohne Berechtigung zum Besitz (§ 22 SprengmG) ist auch die kleinste Menge nicht erlaubt, wie gut der Raum auch ist. -/
theorem sprengm_kleinmenge_ohne_bewilligung_nie (a : Aufbewahrung) (h : a.berechtigt = .nein)
    (hv : a.verordnungGilt = .ja) : kleinmengeErlaubt a = .nein := by
  unfold kleinmengeErlaubt
  rw [ite_eq_left hv]
  unfold Aufbewahrung.bedingungen alle
  rw [h]
  simp only [List.foldr_cons]
  cases Wertung.ofBool (decide (a.gramm ≤ kleinmengeGramm)) <;> rfl

example : kleinmengeErlaubt { musterErfuellt with berechtigt := .nein, gramm := 1 } = .nein :=
  sprengm_kleinmenge_ohne_bewilligung_nie _ rfl rfl

end AustrianLawLean.SprengmG.Kleinmenge
