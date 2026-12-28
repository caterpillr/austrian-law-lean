import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Nebenbeschäftigung (§ 14, § 79 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 14 (`LOO40015966`, seit 1. 1. 2015; Vorfassung `LOO40011649`,
1. 12. 2011 bis 31. 12. 2014), § 79 (`LOO40000916`, seit 1. 4. 2001), Abruf vom 28. Dezember 2026.
Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 14 Abs 1**, Satz 3: „Keine Nebenbeschäftigungen sind politische Funktionen, organschaftliche Tätigkeiten in gesetzlich eingerichteten
  beruflichen Interessenvertretungen sowie die Tätigkeit in der eigenen Land- und Forstwirtschaft.“
* **§ 14 Abs 4**: „wenn das daraus erzielte Entgelt (bar oder in Güterform) - bei mehreren Nebenbeschäftigungen in Summe -
  voraussichtlich den Betrag von 400 Euro in einem Kalendermonat überschreitet.“
* **§ 14 Abs 6a**: „höchstens aber für sechs Monate ab Einbringung des Ansuchens durch Weisung untersagen.“
* **§ 14 Abs 7**, Satz 2: „längstens aber bis zum Ablauf von sechs Monaten ab Einbringung des Ansuchens vorläufig als erteilt, wenn
  binnen zwei Monaten ab Einbringung des Ansuchens“ kein Auftrag zur Mängelbehebung erfolgt und die Ausübung nicht vorläufig untersagt
  wurde.
* **§ 14 Abs 9**: „Die Abs. 3 bis 8 gelten nicht für Konsiliarfachärzte.“
* **§ 79 Abs 3**: „bereits genehmigte bzw. nicht untersagte Nebenbeschäftigungen gelten im Sinn des § 14 Oö. LVBG in der Fassung der
  Oö. LVBG-Novelle 2000 als genehmigt.“

## Geltungsbeginn

Die Grenze des Abs 4 war in der Vorfassung 291 Euro statt 400 Euro; `ansuchenNoetig` rechnet nach dem Stichtag und gibt vor dem
1. Dezember 2011 `none`. `vorlaeufigErlaubt` gibt bei einer Einbringung vor dem 1. Dezember 2011 `none`. Die Verbotsgründe (`verboten`)
sind nach dem heutigen Wortlaut gefasst; ältere Fassungen (seit 1994) wurden nicht verglichen. Auch `istNebenbeschaeftigung` mit den
Ausnahmen des Abs 1 Satz 3 folgt dem heutigen Wortlaut; die Fassung bis 31. Dezember 2014 kennt diese Ausnahmen nicht.

## Rechtsprechung

Abgefragt am 28. 12. 2026 im RIS nach der Norm (Justiz, VwGH, LVwG) zu § 14: je 0 Treffer. Nach Wortlaut in den Entscheidungstexten wurde nicht gesucht.

## Befunde

* **Bis einschließlich 400 Euro ohne Ansuchen.** Genehmigungspflicht besteht erst, wenn das voraussichtliche Entgelt aller Nebenbeschäftigungen 400 Euro im
  Kalendermonat überschreitet (`genehmigungspflicht_grenze`).
* **Schweigen genehmigt nur vorläufig.** Ohne Mängelauftrag und ohne Untersagung binnen zwei Monaten gilt die Genehmigung ab dem Ablauf
  dieser Frist, längstens bis sechs Monate ab Einbringung (`vorlaeufig_beispiele`).

## Lesarten

* **Zwei Monate:** Das Ende wird nach Art 5 EuFrÜb verschoben (Handlung des Dienstgebers); zwischen dem rechnerischen und dem
  verschobenen Tag bleibt die Fiktion offen. Die sechs Monate sind ein bloßer Zeitablauf und werden nicht verschoben.
* **Vor Ablauf der zwei Monate** gilt nichts als genehmigt (Abs 7a: „erst nach erteilter Genehmigung“).
* **Abs 7a Satz 2:** Wird die Grenze bei einer schon ausgeübten Nebenbeschäftigung erstmals erreicht, darf sie bis zur Entscheidung
  weiter ausgeübt werden.

## Nicht modelliert

* § 2 (ausgenommene Gruppen wie Lehrlinge, Kollektivvertragsbedienstete): vorausgesetzt ist eine Person, für die das Gesetz gilt.

* § 14 Abs 3 (Vorrang), Abs 5 und 6 (Angaben, Mängelbehebung mit Frist; `maengelauftrag` ist Eingabe), Abs 8 Satz 2 (Widerruf), das
  Verfahren der endgültigen Entscheidung. Die Pflichten nach § 6 und § 2 (ausgenommene Gruppen) sind vorausgesetzt.
-/

-- Modultabelle: §§ 14, 79 Abs 3 OÖ LVBG, Nebenbeschäftigung: 400 Euro, sechs und zwei Monate | `genehmigungspflicht_grenze`, `vorlaeufig_beispiele`

namespace AustrianLawLean.OoeLVBG.Nebenbeschaeftigung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Die Art der Tätigkeit nach Abs 1 Satz 3. -/
inductive Art where
  | politischeFunktion
  | interessenvertretung
  | eigeneLandwirtschaft
  | sonstige
  deriving DecidableEq

/-- § 14 Abs 1: eine Nebenbeschäftigung außerhalb des Dienstverhältnisses, die Einnahmen bezweckt und keine der ausgenommenen Arten ist.
    @key 10000420/p14/abs1 -/
def istNebenbeschaeftigung (a : Art) (bezwecktEinnahmen : Bool) : Bool :=
  bezwecktEinnahmen && decide (a = .sonstige)

/-- § 14 Abs 2 Z 1 bis 5: die fünf Verbotsgründe als Wertungen. -/
structure Hindernisse where
  behindertAufgaben : Wertung
  befangenheit : Wertung
  zusaetzlicheBelastung : Wertung
  widersprichtTeilzeit : Wertung
  interessenDesLandes : Wertung

/-- § 14 Abs 2: die Nebenbeschäftigung darf nicht ausgeübt werden, wenn einer der Gründe zutrifft. `ja` heißt verboten.
    @key 10000420/p14/abs2
    @nicht-modelliert 10000420/p14/abs3: Vorrang der dienstlichen Tätigkeit, ohne eigene Rechnung -/
def verboten (h : Hindernisse) : Wertung :=
  h.behindertAufgaben.oder (h.befangenheit.oder (h.zusaetzlicheBelastung.oder
    (h.widersprichtTeilzeit.oder h.interessenDesLandes)))

/-- § 14 Abs 4: die Entgeltsgrenze in Cent am Stichtag: 400 Euro ab 1. 1. 2015, 291 Euro ab 1. 12. 2011. -/
def grenzeCent (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2015, 1, 1⟩ stichtag = true then some 40000
  else if Datum.le ⟨2011, 12, 1⟩ stichtag = true then some 29100
  else none

/-- § 14 Abs 4 und 9: Ist vor der Aufnahme ein schriftliches Ansuchen nötig? Bei mehr als der Grenze (`grenzeCent`: heute 400 Euro) voraussichtlich im
    Kalendermonat, bei mehreren Nebenbeschäftigungen in Summe; nicht für Konsiliarfachärzte.
    @key 10000420/p14/abs4
    @key 10000420/p14/abs9
    @nicht-modelliert 10000420/p14/abs5: Angaben im Ansuchen, ohne Zahl
    @nicht-modelliert 10000420/p14/abs6: Mängelbehebung mit vom Dienstgeber bestimmter Frist -/
def ansuchenNoetig (stichtag : Datum) (entgelteCent : List Nat) (konsiliarfacharzt : Bool) : Option Bool :=
  (grenzeCent stichtag).map fun g => !konsiliarfacharzt && decide (g < entgelteCent.sum)

/-- Kein Verbotsgrund. -/
def keine : Hindernisse := ⟨.nein, .nein, .nein, .nein, .nein⟩

/-- § 14 Abs 8 Satz 1 und Abs 7 Satz 1: der Dienstgeber hat zu untersagen, wenn die Tätigkeit den Gründen widerspricht, sonst zu
    genehmigen. `none`: Konsiliarfacharzt. `ja` heißt: die Genehmigung ist zu erteilen. Lesart: `nein` setzt voraus, dass auch
    Bedingungen, Befristungen oder Auflagen den Grund nicht ausräumen.
    @key 10000420/p14/abs7/satz1
    @key 10000420/p14/abs8/satz1
    @nicht-modelliert 10000420/p14/abs8/satz2: Widerruf einer erteilten Genehmigung; nicht bearbeitet -/
def zuGenehmigen (h : Hindernisse) (konsiliarfacharzt : Bool) : Option Wertung :=
  if konsiliarfacharzt = true then none else some (verboten h).nicht

/-- Stand eines Ansuchens am Tag `heute`, soweit keine endgültige Entscheidung vorliegt. -/
structure Ansuchen where
  einbringung : Datum
  /-- § 14 Abs 6: ein Auftrag zur Mängelbehebung binnen zwei Monaten. -/
  maengelauftrag : Bool
  /-- § 14 Abs 6a: vorläufige Untersagung durch Weisung. -/
  untersagt : Bool
  /-- § 14 Abs 7a Satz 2: eine bereits zulässig ohne Genehmigung ausgeübte Tätigkeit erreicht erstmals die Entgeltsgrenze. -/
  grenzeErstmals : Bool
  /-- § 14 Abs 6a: vorläufige Genehmigung durch Weisung. -/
  genehmigtVorlaeufig : Bool

/-- Das Ende der zwei Monate nach § 14 Abs 7 Satz 2: zwischen dem rechnerischen Tag und dem nach Art 5 EuFrÜb verschobenen
    (Lesart: ob verschoben wird, sagt der Text nicht). -/
def zweiMonateEnde (a : Ansuchen) (k : Fristkalender) : Nat × Nat :=
  let r := (a.einbringung.plusMonate 2).toTag
  (r, (Regel.zivilrecht.ende k r).spaet)

/-- § 14 Abs 6a, 7 und 7a: darf die Nebenbeschäftigung am Tag `heute` ohne endgültige Entscheidung ausgeübt werden? `none`: Einbringung vor dem 1. 12. 2011, nach Ablauf von
    sechs Monaten ab Einbringung (die vorläufige Erlaubnis endet; die endgültige Entscheidung liegt nicht vor) oder vor der Einbringung.
    Vorausgesetzt: die Tätigkeit ist genehmigungspflichtig und die Person kein Konsiliarfacharzt. Bei `grenzeErstmals` darf sie
    ‚jedenfalls‘ bis zur Entscheidung ausgeübt werden; ob eine vorläufige Untersagung das aufhebt, ist offen.
    @key 10000420/p14/abs6a
    @key 10000420/p14/abs7/satz2
    @key 10000420/p14/abs7/z1
    @key 10000420/p14/abs7/z2
    @nicht-modelliert 10000420/p14/abs7/s1: Anmerkung zur Änderung durch das Landesgesetzblatt -/
def vorlaeufigErlaubt (a : Ansuchen) (heute : Datum) (k : Fristkalender) : Option Wertung :=
  if Datum.lt a.einbringung ⟨2011, 12, 1⟩ = true ∨ Datum.lt heute a.einbringung = true then none
  else if a.grenzeErstmals = true then some (if a.untersagt = true then .offen else .ja)
  else if Datum.lt (a.einbringung.plusMonate 6) heute = true then none
  else if a.untersagt = true then some .nein
  else if a.genehmigtVorlaeufig = true then some .ja
  else if a.maengelauftrag = true then some .nein
  else
    let e := zweiMonateEnde a k
    let t := heute.toTag
    some (if e.2 < t then .ja else if t ≤ e.1 then .nein else .offen)

/-- § 14 Abs 2 und 7a: darf ausgeübt werden? Nie, wenn ein Verbotsgrund nach Abs 2 zutrifft (auch für Konsiliarfachärzte und unter der
    Grenze); sonst mit Genehmigung, ohne Genehmigungspflicht, oder wenn die Grenze bei einer schon zulässig ausgeübten Tätigkeit erstmals
    erreicht wird und noch nicht entschieden ist. `genehmigt` schließt die vorläufig als erteilt geltende Genehmigung ein (Abs 6a, 7;
    zu prüfen mit `vorlaeufigErlaubt`). `none`: Stichtag vor dem 1. 12. 2011.
    @key 10000420/p14/abs7a -/
def darfAusgeuebt (stichtag : Datum) (h : Hindernisse) (genehmigt : Bool) (entgelteCent : List Nat)
    (konsiliarfacharzt grenzeErstmals entschieden : Bool) : Option Wertung :=
  (ansuchenNoetig stichtag entgelteCent konsiliarfacharzt).map fun n =>
    (verboten h).nicht.und (if genehmigt || (grenzeErstmals && !entschieden) || !n then .ja else .nein)

/-- § 79 Abs 3: Zum Inkrafttreten der Novelle 2000 genehmigte oder nicht untersagte Nebenbeschäftigungen gelten als genehmigt.
    @key 10000420/p79/abs3
    @nicht-modelliert 10000420/p79/abs1: Übergang zur Verjährung nach § 21a, betrifft `OoeLVBG.Auszahlung`
    @nicht-modelliert 10000420/p79/abs2: Übergang zum Vorrückungsstichtag nach § 32 -/
def altGenehmigt (bestandBeiNovelle genehmigtOderNichtUntersagt : Bool) : Bool :=
  bestandBeiNovelle && genehmigtOderNichtUntersagt

/-- § 14 Abs 4: heute lösen 400 Euro noch kein Ansuchen aus, 400,01 Euro schon; zwei Tätigkeiten zählen zusammen; bis Ende 2014 lag die
    Grenze bei 291 Euro. -/
theorem genehmigungspflicht_grenze :
    ansuchenNoetig ⟨2026, 1, 1⟩ [40000] false = some false ∧ ansuchenNoetig ⟨2026, 1, 1⟩ [40001] false = some true ∧
    ansuchenNoetig ⟨2015, 1, 1⟩ [20000, 20000] false = some false ∧ ansuchenNoetig ⟨2015, 1, 1⟩ [20000, 20001] false = some true ∧
    ansuchenNoetig ⟨2026, 1, 1⟩ [900000] true = some false ∧ ansuchenNoetig ⟨2014, 12, 31⟩ [29100] false = some false ∧
    ansuchenNoetig ⟨2014, 12, 31⟩ [29101] false = some true ∧ ansuchenNoetig ⟨2011, 11, 30⟩ [90000] false = none := by decide

/-- § 14 Abs 4: Für jede Aufteilung entscheidet die Summe. -/
theorem summe_entscheidet (s : Datum) (l₁ l₂ : List Nat) (k : Bool) (h : l₁.sum = l₂.sum) :
    ansuchenNoetig s l₁ k = ansuchenNoetig s l₂ k := by
  simp [ansuchenNoetig, h]

example : ansuchenNoetig ⟨2026, 1, 1⟩ [15000, 15000, 10001] false = ansuchenNoetig ⟨2026, 1, 1⟩ [40001] false :=
  summe_entscheidet _ _ _ _ (by decide)

/-- § 14 Abs 2: Schon ein einziger zutreffender Grund verbietet, gleich wie die anderen ausgehen. -/
theorem ein_grund_genuegt (h : Hindernisse)
    (g : h.behindertAufgaben = .ja ∨ h.befangenheit = .ja ∨ h.zusaetzlicheBelastung = .ja ∨ h.widersprichtTeilzeit = .ja ∨
      h.interessenDesLandes = .ja) : verboten h = .ja := by
  cases h with
  | mk a b c d e => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all [verboten, Wertung.oder]

example : verboten ⟨.offen, .ja, .nein, .offen, .nein⟩ = .ja := ein_grund_genuegt _ (Or.inr (Or.inl rfl))

/-- § 14 Abs 2 und 7: Beispiele für Genehmigung, Untersagung, offene Wertung und Konsiliarfacharzt. -/
theorem genehmigung_beispiele :
    zuGenehmigen ⟨.nein, .nein, .nein, .nein, .nein⟩ false = some .ja ∧
    zuGenehmigen ⟨.nein, .nein, .nein, .ja, .nein⟩ false = some .nein ∧
    zuGenehmigen ⟨.offen, .nein, .nein, .nein, .nein⟩ false = some .offen ∧
    zuGenehmigen ⟨.ja, .nein, .nein, .nein, .nein⟩ true = none ∧
    istNebenbeschaeftigung .sonstige true = true ∧ istNebenbeschaeftigung .politischeFunktion true = false ∧
    istNebenbeschaeftigung .eigeneLandwirtschaft true = false ∧ istNebenbeschaeftigung .interessenvertretung true = false ∧
    istNebenbeschaeftigung .sonstige false = false := by decide

/-- Ein Muster: Ansuchen am 1. 6. 2026 ohne jede Reaktion. -/
def muster : Ansuchen :=
  { einbringung := ⟨2026, 6, 1⟩, maengelauftrag := false, untersagt := false, grenzeErstmals := false,
    genehmigtVorlaeufig := false }

/-- § 14 Abs 6a und 7: Ohne Reaktion gilt die Genehmigung sicher ab 4. 8. 2026 (die zwei Monate enden rechnerisch am Samstag, 1. 8., nach Art 5 EuFrÜb am
    Montag, 3. 8.; dazwischen offen), längstens bis 1. 12. 2026; Untersagung und Mängelauftrag hindern sie, die vorläufige Weisung erlaubt sofort. -/
theorem vorlaeufig_beispiele :
    vorlaeufigErlaubt muster ⟨2026, 7, 1⟩ kalender2026 = some .nein ∧
    vorlaeufigErlaubt muster ⟨2026, 8, 1⟩ kalender2026 = some .nein ∧
    vorlaeufigErlaubt muster ⟨2026, 8, 3⟩ kalender2026 = some .offen ∧
    vorlaeufigErlaubt muster ⟨2026, 8, 4⟩ kalender2026 = some .ja ∧
    vorlaeufigErlaubt muster ⟨2026, 12, 1⟩ kalender2026 = some .ja ∧
    vorlaeufigErlaubt muster ⟨2026, 12, 2⟩ kalender2026 = none ∧
    vorlaeufigErlaubt muster ⟨2026, 5, 31⟩ kalender2026 = none ∧
    vorlaeufigErlaubt { muster with untersagt := true } ⟨2026, 9, 1⟩ kalender2026 = some .nein ∧
    vorlaeufigErlaubt { muster with maengelauftrag := true } ⟨2026, 9, 1⟩ kalender2026 = some .nein ∧
    vorlaeufigErlaubt { muster with genehmigtVorlaeufig := true } ⟨2026, 6, 2⟩ kalender2026 = some .ja ∧
    vorlaeufigErlaubt { muster with grenzeErstmals := true, maengelauftrag := true } ⟨2027, 3, 1⟩ kalender2026 = some .ja ∧
    vorlaeufigErlaubt { muster with grenzeErstmals := true, untersagt := true } ⟨2026, 7, 1⟩ kalender2026 = some .offen := by
  decide +kernel

/-- § 14 Abs 2, 7a und § 79 Abs 3: Beispiele. -/
theorem ausuebung_beispiele :
    darfAusgeuebt ⟨2026, 1, 1⟩ keine false [50000] false false false = some .nein ∧
    darfAusgeuebt ⟨2026, 1, 1⟩ keine true [50000] false false false = some .ja ∧
    darfAusgeuebt ⟨2026, 1, 1⟩ keine false [50000] false true false = some .ja ∧
    darfAusgeuebt ⟨2026, 1, 1⟩ keine false [50000] false true true = some .nein ∧
    darfAusgeuebt ⟨2026, 1, 1⟩ keine false [30000] false false false = some .ja ∧
    darfAusgeuebt ⟨2026, 1, 1⟩ { keine with befangenheit := .ja } false [30000] false false false = some .nein ∧
    darfAusgeuebt ⟨2026, 1, 1⟩ { keine with befangenheit := .offen } false [30000] false false false = some .offen ∧
    darfAusgeuebt ⟨2014, 1, 1⟩ keine false [30000] false false false = some .nein ∧
    altGenehmigt true true = true ∧ altGenehmigt false true = false ∧ altGenehmigt true false = false := by decide

end AustrianLawLean.OoeLVBG.Nebenbeschaeftigung
