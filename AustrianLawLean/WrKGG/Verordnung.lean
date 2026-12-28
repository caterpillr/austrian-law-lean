import AustrianLawLean.WrKGG.Gruppen
import AustrianLawLean.WrKGG.Personal

/-!
# Wiener Kindergartenverordnung: Höchstzahl, Betreuungspersonen, Eignung, Fortbildung und Nachtbetreuung (§§ 2, 3, 9 WKGVO)

Fassung: RIS, Fassung vom 28. Dezember 2026, CC BY 4.0. Wiener Kindergartenverordnung – WKGVO, LGBl. für Wien Nr. 29/2003, zuletzt
geändert durch LGBl. für Wien Nr. 5/2024 (Gesetzesnummer `20000264`).
Fassung: § 2 (`LWI40009913`, ab 10. Mai 2014), § 3 (`LWI40016665`, ab 1. September 2024), § 9 (`LWI40015730`, ab 21. Dezember
2022) WKGVO, Gesetzesnummer `20000264`.

Zitate:
* **§ 2 Abs 2 WKGVO (Einleitung):** „In einer Gruppe dürfen höchstens gleichzeitig betreut werden:“
* **§ 2 Abs 2 Z 4 WKGVO:** „wenn in der Gruppe nicht mehr als zwei Kinder unter drei Jahren betreut werden: 22 Kinder,“
* **§ 3 Abs 2 WKGVO:** „In Gruppen mit einer geringeren Betreuungszeit als 8 Stunden am Tag verkürzt sich das
  vorgeschriebene Verwendungsausmaß der Betreuungspersonen im entsprechenden Ausmaß.“
* **§ 3 Abs 3 Satz 2 WKGVO:** „Die gemeinsame Betreuung von Kindern verschiedener Gruppen (Sammelgruppe) jeweils zu
  Beginn des Betriebes und vor Schließung des Kindergartens durch lediglich eine Betreuungsperson gemäß § 3 Abs. 2 Z 1
  bis 5 des Wiener Kindergartengesetzes ist zulässig, wenn die Sammelgruppe bloß eine geringe Anzahl zu betreuender
  Kinder umfasst.“
* **§ 3 Abs 4 Satz 2 WKGVO:** „Es dürfen insbesondere keine der nachfolgend angeführten Umstände vorliegen:“
* **§ 9 Abs 5 WKGVO:** „Die maximale ununterbrochene Aufenthaltsdauer eines Kindes im Kindergarten darf 32 Stunden nicht
  überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Verordnung trat mit Ablauf des Tages ihrer Kundmachung in Kraft (§ 11 Abs 1); die ältesten Fassungen im RIS gelten ab
9. Juli 2003. Die Funktionen mit `stichtag` (`eingehalten`, `posten`, `geeignet`, `fachkraftErfuellt`, `aufenthaltZulaessig`)
antworten für frühere Tage als die gelesene Fassung mit `none`; die übrigen beschreiben die oben genannten Fassungen:
* § 2 (Höchstzahl): Antwort erst ab 2. März 2006. Die Verordnung gilt zwar seit 9. Juli 2003, Kindergärten mit einer Bewilligung
  nach dem früheren Kindertagesheimrecht hatten ihr aber erst „spätestens drei Jahre nach In-Kraft-Treten“ des WKGG
  (1. März 2003) zu entsprechen (§ 16 Abs 3 WKGG, `LWI40015684`); davor `none`. Die Fassung bis 9. Mai 2014 (`LWI40004984`) hat dieselben Zahlen („Kleinkinderkrippe“ statt
  „Kleinkindergruppe“).
* § 3 (Personal, Eignung, Fortbildung): ab 1. September 2024 (`LWI40016665`). Die Fassung 2003 (`LWI40004985`) verlangt in
  Kleinkinder-, Kindergarten- und Familiengruppen bis zur Schulpflicht weniger Personal; die Zwischenfassungen wurden nicht gelesen.
  § 3 Abs 1 Z 2 gilt nach § 11 Abs 2 seit 1. September 2022, Z 1 und 4 nach Abs 3 seit 1. September 2024.
* § 9 (Nacht): ab 21. Dezember 2022 (`LWI40015730`); frühere Fassungen nicht gelesen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS (Suchwort „Kindergartenverordnung“): beim VwGH drei Entscheidungen (zwei zum Widerruf nach
§ 11 WKGG, eine zum Zivildienst), beim VfGH keine, beim Landesverwaltungsgericht Wien vier (drei zum Widerruf oder zur Schließung,
eine zum Trägerwechsel), alle vier gelesen. Zu § 3 Abs 4 WKGVO: **LVwG Wien 27. 4. 2018, VGW-101/073/13330/2017**
(ECLI:AT:LVWGWI:2018:VGW.101.073.13330.2017) liest die Aufzählung der Umstände wegen „insbesondere“ als nicht abschließend und
verneint die Eignung eines Obmanns mangels Vertrauenswürdigkeit; das bestätigt den Wortlaut (`geeignet` mit `gewaehr = .nein`).
Keine gelesene Entscheidung legt §§ 2 oder 9 aus.

## Befunde

* **Die Familiengruppe wächst von 20 auf 22 Kinder, wenn höchstens zwei unter drei sind (`familie_grenze`).**
* **Kürzere Betreuungszeit kürzt das Ausmaß im selben Verhältnis (`verkuerzt_grenze`):** Bei sechs statt acht Stunden genügen drei
  Viertel des vorgeschriebenen Ausmaßes. **Lesart:** „im entsprechenden Ausmaß“ heißt verhältnisgleich.
* **Die Eignungsausschlüsse sind nur Beispiele (`eignung_ausschluss_geht_vor`):** Liegt ein genannter Umstand vor, ist die Person
  ungeeignet; liegt keiner vor, bleibt die Eignung eine Wertung („insbesondere“).

## Nicht modelliert

Die Aufgabe der Verordnung (§ 1), die Vertretung bei Ausfall des Personals (nicht geregelt), Projekte mit Abweichungen (§ 3 Abs 1b WKGG), die Inhalte der Fortbildung, das Inkrafttreten (§ 11) außer als Stichtag; Raum und Ausstattung in
`WrKGG.Raeume`. Die vorübergehende Überschreitung der Höchstzahl nach einem Widerruf steht in `WrKGG.Aufsicht` (§ 11 Abs 3 WKGG),
die Inklusion nach § 3c WKGG in `WrKGG.Betrieb`.
Aus § 9 sind Betten, Ausstattung und Personal der Nacht (Abs 2 bis 4) nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3 und 9 WKGVO | `familie_grenze`, `eingehalten_monoton`, `verkuerzt_grenze`, `eignung_ausschluss_geht_vor`, `uebernachtung_gdw`

namespace AustrianLawLean.WrKGG.Verordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WrKGG.Gruppen (Gruppenart)

/-! ## Gruppen und Höchstzahl (§ 2) -/

/-- Die Altersstufen der Integrationsgruppen (§ 2 Abs 2 Z 6). -/
inductive Stufe where
  | kleinkind
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- Die Stufen der Heilpädagogischen Gruppen (§ 2 Abs 2 Z 7). -/
inductive HeilStufe where
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- Die Gruppen nach § 2 Abs 2 und § 3 Abs 1 Z 1 bis 7. -/
inductive Gruppe where
  | regel (art : Gruppenart)
  | integration (stufe : Stufe)
  | heilpaedagogisch (stufe : HeilStufe)
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Z 1 bis 7: die Höchstzahl gleichzeitig betreuter Kinder; `unterDrei` zählt nur in der Familiengruppe für Kinder bis
    zum Beginn der Schulpflicht. -/
def hoechstzahl (g : Gruppe) (unterDrei : Nat) : Nat :=
  match g with
  | .regel .kleinkind => 15
  | .regel .kindergarten => 25
  | .regel .hort => 25
  | .regel .familieBisSchulpflicht => if unterDrei ≤ 2 then 22 else 20
  | .regel .familie3bis10 => 24
  | .integration .kleinkind => 15
  | .integration .kindergarten => 20
  | .integration .hort => 20
  | .heilpaedagogisch .kindergarten => 12
  | .heilpaedagogisch .hort => 16

/-- § 2 Abs 2: Hält eine Gruppe mit `kinder` gleichzeitig betreuten Kindern am `stichtag` die Höchstzahl ein?
    `none` bis 1. März 2006 (Übergang für Altbewilligungen, § 16 Abs 3 WKGG; siehe „Geltungsbeginn“). -/
def eingehalten (stichtag : Datum) (g : Gruppe) (kinder unterDrei : Nat) : Option Bool :=
  if Datum.le ⟨2006, 3, 2⟩ stichtag then some (decide (kinder ≤ hoechstzahl g unterDrei)) else none

/-- **Satz:** 22 Kinder bei zwei Kindern unter drei, 20 bei drei. -/
theorem familie_grenze :
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 22 2 = some true ∧
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 23 2 = some false ∧
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 21 3 = some false ∧
    eingehalten ⟨2027, 1, 1⟩ (.regel .familieBisSchulpflicht) 20 3 = some true := by decide

/-- **Satz:** Weniger Kinder halten die Höchstzahl erst recht ein. -/
theorem eingehalten_monoton (t : Datum) (g : Gruppe) (k k' u : Nat) (h : k' ≤ k) (hk : eingehalten t g k u = some true) :
    eingehalten t g k' u = some true := by
  unfold eingehalten at *
  split at hk
  · rename_i ht
    rw [ite_eq_left ht]
    simp at hk ⊢
    omega
  · cases hk

example : eingehalten ⟨2027, 1, 1⟩ (.regel .kindergarten) 24 0 = some true :=
  eingehalten_monoton _ _ 25 24 0 (by decide) (by decide)

/-- Bis zum Ende der Übergangszeit für Altbewilligungen sagt das Modell nichts. -/
example : eingehalten ⟨2006, 3, 1⟩ (.regel .kindergarten) 25 0 = none ∧
    eingehalten ⟨2006, 3, 2⟩ (.regel .kindergarten) 25 0 = some true ∧
    eingehalten ⟨2027, 1, 1⟩ (.regel .kindergarten) 26 0 = some false := by decide

/-! ## Betreuungspersonen je Gruppe (§ 3 Abs 1 bis 3) -/

/-- Die Qualifikationen, die § 3 Abs 1 nennt. -/
inductive Qualifikation where
  | elementar
  | hort
  | inklusivElementar
  | inklusivHort
  | assistenz
  /-- Z 5 und Z 6 lit c: Elementar- oder Hortpädagogik. -/
  | elementarOderHort
  /-- Z 7 lit b: Inklusive Hort- oder Elementarpädagogik. -/
  | inklusivHortOderElementar
  deriving DecidableEq, Repr

/-- Ein Posten: Qualifikation und Mindestwochenstunden; `none` heißt „im Ausmaß einer Vollbeschäftigung“. -/
structure Posten where
  qualifikation : Qualifikation
  mindestWochenstunden : Option Nat
  deriving DecidableEq, Repr

/-- Ein vollbeschäftigter Posten. -/
def voll (q : Qualifikation) : Posten := ⟨q, none⟩
/-- Ein Posten mit Mindestwochenstunden. -/
def teil (q : Qualifikation) (stunden : Nat) : Posten := ⟨q, some stunden⟩

/-- § 3 Abs 1 Z 1 bis 7 in der Fassung ab 1. September 2024. Bei Z 7 lit b lässt der Text „zwei Inklusive Hortpädagoginnen … oder
    zwei Inklusive Elementarpädagoginnen“ zu; das Modell führt jeden der beiden Posten mit der Wahl und verlangt nicht, dass beide
    dieselbe Seite wählen (**Vereinfachung**). -/
def mindestPosten : Gruppe → List Posten
  | .regel .kleinkind => [voll .elementar, voll .assistenz, teil .assistenz 15]
  | .regel .kindergarten => [voll .elementar, voll .assistenz]
  | .regel .hort => [voll .hort, teil .assistenz 20]
  | .regel .familieBisSchulpflicht => [voll .elementar, voll .assistenz, teil .assistenz 10]
  | .regel .familie3bis10 => [voll .elementarOderHort, voll .assistenz]
  | .integration .kleinkind => [voll .elementar, teil .elementar 20, voll .assistenz]
  | .integration .kindergarten => [voll .inklusivElementar, teil .elementar 20, voll .assistenz]
  | .integration .hort => [voll .inklusivHort, teil .elementarOderHort 20, teil .assistenz 20]
  | .heilpaedagogisch .kindergarten => [voll .inklusivElementar, voll .inklusivElementar, voll .assistenz]
  | .heilpaedagogisch .hort => [voll .inklusivHortOderElementar, voll .inklusivHortOderElementar, voll .assistenz]

/-- § 3 Abs 1 ab 1. September 2024, davor `none`. -/
def posten (stichtag : Datum) (g : Gruppe) : Option (List Posten) :=
  if Datum.le ⟨2024, 9, 1⟩ stichtag then some (mindestPosten g) else none

/-- **Satz:** Die Kleinkindergruppe braucht neben zwei Vollposten eine zweite Assistenz mit 15 Stunden, die Kindergartengruppe
    nicht; am 31. August 2024 antwortet das Modell nicht. -/
theorem kleinkind_posten :
    posten ⟨2024, 9, 1⟩ (.regel .kleinkind) = some [voll .elementar, voll .assistenz, teil .assistenz 15] ∧
    posten ⟨2024, 9, 1⟩ (.regel .kindergarten) = some [voll .elementar, voll .assistenz] ∧
    posten ⟨2024, 8, 31⟩ (.regel .kleinkind) = none := by decide

/-- § 3 Abs 2: „In Gruppen mit einer geringeren Betreuungszeit als 8 Stunden am Tag verkürzt sich das vorgeschriebene
    Verwendungsausmaß der Betreuungspersonen im entsprechenden Ausmaß.“ Genügen `ist` Wochenstunden, wenn ohne Verkürzung `soll`
    vorgeschrieben sind und die Gruppe `betreuungsMinuten` am Tag offen ist? Das Stundenmaß einer Vollbeschäftigung ist Eingabe
    (`soll`), die Verordnung nennt es nicht. **Lesart:** verhältnisgleich. -/
def ausmassReicht (betreuungsMinuten soll ist : Nat) : Bool :=
  if 480 ≤ betreuungsMinuten then decide (soll ≤ ist) else decide (soll * betreuungsMinuten ≤ ist * 480)

/-- **Satz (Grenze der acht Stunden):** Bei sechs Stunden genügen 30 von 40 Wochenstunden, 29 nicht; ab acht Stunden nur 40. -/
theorem verkuerzt_grenze :
    ausmassReicht 360 40 30 = true ∧ ausmassReicht 360 40 29 = false ∧
    ausmassReicht 480 40 39 = false ∧ ausmassReicht 600 40 40 = true := by decide

/-- § 3 Abs 3 Satz 2: Eine einzige Betreuungsperson in der Sammelgruppe ist zu Beginn des Betriebes und vor der Schließung
    zulässig, wenn die Gruppe bloß eine geringe Anzahl Kinder umfasst (Wertung) und die Person eine nach § 3 Abs 2 Z 1 bis 5 WKGG
    ist (Satz 1). `nein` heißt: Diese Ausnahme von der Mindestbesetzung greift nicht. -/
def sammelgruppeEinePerson (randzeit qualifiziert : Bool) (geringeAnzahl : Wertung) : Wertung :=
  if !randzeit || !qualifiziert then .nein else geringeAnzahl

/-- **Satz:** Mitten am Tag oder mit einer nicht genannten Person nie; sonst entscheidet die Anzahl. -/
theorem sammelgruppe_gdw (r q : Bool) (a : Wertung) :
    sammelgruppeEinePerson r q a = .ja ↔ r = true ∧ q = true ∧ a = .ja := by
  cases r <;> cases q <;> cases a <;> decide

example : sammelgruppeEinePerson true true .offen = .offen ∧ sammelgruppeEinePerson false true .ja = .nein := by decide

/-! ## Eignung (§ 3 Abs 4) -/

/-- § 3 Abs 4 Z 1 bis 3: die Umstände, die nicht vorliegen dürfen. -/
structure Umstaende where
  /-- Z 1: Erkrankung, die geeignet ist, das Wohl der Kinder zu gefährden. -/
  erkrankung : Wertung
  /-- Z 2: Verurteilung, verwaltungsstrafrechtliche Vormerkung oder anhängiges Strafverfahren wegen einer solchen Handlung. -/
  strafsache : Wertung
  /-- Z 2 letzter Halbsatz: Vormerkung nach dem Waffengesetz. -/
  waffengesetzVormerkung : Bool
  /-- Z 3: Insolvenzdatei zeigt Eröffnung oder Nichteröffnung mangels Vermögens. -/
  insolvenzdatei : Bool
  /-- Z 3 gilt „über die Trägerin oder den Träger“. -/
  istTraeger : Bool

/-- § 3 Abs 4: Ein feststehender Umstand schließt aus; sonst entscheidet, ob die Person geeignet ist, die Entwicklung der Kinder
    zu gewährleisten (`gewaehr`), denn die Liste ist „insbesondere“. Offene Umstände halten ein Ja offen. -/
def geeignet (stichtag : Datum) (u : Umstaende) (gewaehr : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 9, 1⟩ then none else some <|
  if u.erkrankung == .ja || u.strafsache == .ja || u.waffengesetzVormerkung || (u.istTraeger && u.insolvenzdatei) then .nein
  else match gewaehr with
    | .nein => .nein
    | .offen => .offen
    | .ja => if u.erkrankung == .nein && u.strafsache == .nein then .ja else .offen

/-- **Satz:** Jeder feststehende Umstand schließt aus, was immer sonst gilt. -/
theorem eignung_ausschluss_geht_vor (t : Datum) (u : Umstaende) (w : Wertung) (ht : Datum.lt t ⟨2024, 9, 1⟩ = false)
    (h : u.erkrankung = .ja ∨ u.strafsache = .ja ∨ u.waffengesetzVormerkung = true ∨
      (u.istTraeger = true ∧ u.insolvenzdatei = true)) : geeignet t u w = some .nein := by
  unfold geeignet
  rcases h with h | h | h | ⟨h1, h2⟩ <;> simp [*]

/-- Person ohne einen der Umstände. -/
def musterUmstaende : Umstaende :=
  { erkrankung := .nein, strafsache := .nein, waffengesetzVormerkung := false, insolvenzdatei := false, istTraeger := false }

example : geeignet ⟨2027, 1, 1⟩ { musterUmstaende with waffengesetzVormerkung := true } .ja = some .nein :=
  eignung_ausschluss_geht_vor _ _ _ (by decide) (Or.inr (Or.inr (Or.inl rfl)))

/-- Die Insolvenzdatei zählt nur beim Träger; ohne Umstand entscheidet die Wertung; vor dem 1. September 2024 keine Antwort. -/
example : geeignet ⟨2024, 9, 1⟩ musterUmstaende .ja = some .ja ∧ geeignet ⟨2027, 1, 1⟩ musterUmstaende .offen = some .offen ∧
    geeignet ⟨2027, 1, 1⟩ { musterUmstaende with insolvenzdatei := true } .ja = some .ja ∧
    geeignet ⟨2027, 1, 1⟩ { musterUmstaende with insolvenzdatei := true, istTraeger := true } .ja = some .nein ∧
    geeignet ⟨2027, 1, 1⟩ { musterUmstaende with strafsache := .offen } .ja = some .offen ∧
    geeignet ⟨2024, 8, 31⟩ musterUmstaende .ja = none := by decide

/-! ## Fortbildung und Sprache (§ 3 Abs 5 und 6) -/

/-- Nachweise einer Fachkraft nach § 3 Abs 2 Z 1 bis 5 WKGG. -/
structure Fachkraft where
  /-- Unterrichtseinheiten im laufenden Jahr. -/
  einheitenImJahr : Nat
  /-- Unterrichtseinheiten zu Kinderschutz und Kinderrechten in den letzten drei Jahren. -/
  kinderschutzInDreiJahren : Nat
  deutschC1 : Bool
  /-- Betreut Kinder mit ÖGS als Erstsprache oder hörende Kinder gehörloser Eltern. -/
  betreutOegs : Bool
  oegsB2 : Bool
  /-- `some n`: Kinderschutzbeauftragte Person, `n` Kalenderjahre seit dem Jahr der Bestellung. -/
  beauftragtSeit : Option Nat
  /-- Unterrichtseinheiten Kinderschutz im laufenden Jahr (zählt für Beauftragte). -/
  kinderschutzImJahr : Nat

/-- § 3 Abs 5 Z 1 und Abs 6: 16 Einheiten im Jahr, davon alle drei Jahre mindestens 4 zu Kinderschutz (**Lesart:** in den
    letzten drei Jahren); Beauftragte absolvieren
    statt dessen die Fortbildung nach § 1a Abs 3 WKGG (`Personal.kinderschutzSoll`), die in die 16 Einheiten eingerechnet ist. -/
def fortbildungReicht (f : Fachkraft) : Bool :=
  decide (16 ≤ f.einheitenImJahr) &&
    match f.beauftragtSeit with
    | none => decide (4 ≤ f.kinderschutzInDreiJahren)
    | some n => decide (Personal.kinderschutzSoll n ≤ f.kinderschutzImJahr)

/-- § 3 Abs 5 Z 2 und 3: Deutsch C1, bei den dort genannten Kindern zusätzlich ÖGS B2. -/
def spracheReicht (f : Fachkraft) : Bool := f.deutschC1 && (!f.betreutOegs || f.oegsB2)

/-- § 3 Abs 5 ab 1. September 2024, davor `none`. -/
def fachkraftErfuellt (stichtag : Datum) (f : Fachkraft) : Option Bool :=
  if Datum.le ⟨2024, 9, 1⟩ stichtag then some (fortbildungReicht f && spracheReicht f) else none

/-- Fachkraft, die beides gerade erfüllt. -/
def musterFachkraft : Fachkraft :=
  { einheitenImJahr := 16, kinderschutzInDreiJahren := 4, deutschC1 := true, betreutOegs := false, oegsB2 := false,
    beauftragtSeit := none, kinderschutzImJahr := 0 }

/-- **Satz (Grenzen der Fortbildung):** 16 und 4 genügen, 15 oder 3 nicht; im Jahr der Bestellung braucht die Beauftragte 10,
    danach 4 Einheiten Kinderschutz; ÖGS B2 nur bei den genannten Kindern. -/
theorem fachkraft_fortbildung_grenzen :
    fachkraftErfuellt ⟨2027, 1, 1⟩ musterFachkraft = some true ∧
    fachkraftErfuellt ⟨2027, 1, 1⟩ { musterFachkraft with einheitenImJahr := 15 } = some false ∧
    fachkraftErfuellt ⟨2027, 1, 1⟩ { musterFachkraft with kinderschutzInDreiJahren := 3 } = some false ∧
    fachkraftErfuellt ⟨2027, 1, 1⟩ { musterFachkraft with beauftragtSeit := some 0, kinderschutzImJahr := 9 } = some false ∧
    fachkraftErfuellt ⟨2027, 1, 1⟩ { musterFachkraft with beauftragtSeit := some 0, kinderschutzImJahr := 10 } = some true ∧
    fachkraftErfuellt ⟨2027, 1, 1⟩ { musterFachkraft with beauftragtSeit := some 1, kinderschutzImJahr := 4 } = some true ∧
    fachkraftErfuellt ⟨2027, 1, 1⟩ { musterFachkraft with betreutOegs := true } = some false ∧
    fachkraftErfuellt ⟨2024, 8, 31⟩ musterFachkraft = none := by decide

/-! ## Betreuung zwischen 20 und 6 Uhr (§ 9) -/

/-- § 9 Abs 1: Übernachten darf nur, wer den Kindergarten auch außerhalb dieser Zeit regelmäßig besucht, und die Geschwister
    solcher Kinder. Das ist eine notwendige Bedingung: Fehlt beides, `nein`; sonst `offen`, weil Abs 1 allein nichts erlaubt. -/
def uebernachtungNachAbs1 (besuchtAuchTagsueber geschwisterEinesSolchen : Bool) : Wertung :=
  if besuchtAuchTagsueber || geschwisterEinesSolchen then .offen else .nein

/-- **Satz:** Ausgeschlossen ist genau, wer weder selbst besucht noch Geschwister eines solchen Kindes ist. -/
theorem uebernachtung_gdw (a b : Bool) : uebernachtungNachAbs1 a b = .nein ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> decide

/-- Grenze nach § 9 Abs 5 (`true`: innerhalb der 32 Stunden, mehr sagt die Funktion nicht): „Die maximale ununterbrochene Aufenthaltsdauer eines Kindes im Kindergarten darf 32 Stunden nicht überschreiten.“
    Ab 21. Dezember 2022, davor `none`. -/
def aufenthaltZulaessig (stichtag : Datum) (minuten : Nat) : Option Bool :=
  if Datum.le ⟨2022, 12, 21⟩ stichtag then some (decide (minuten ≤ 32 * 60)) else none

/-- **Satz:** 32 Stunden sind erlaubt, eine Minute mehr nicht. -/
theorem aufenthalt_grenze :
    aufenthaltZulaessig ⟨2027, 1, 1⟩ 1920 = some true ∧ aufenthaltZulaessig ⟨2027, 1, 1⟩ 1921 = some false ∧
    aufenthaltZulaessig ⟨2022, 12, 20⟩ 60 = none := by decide

end AustrianLawLean.WrKGG.Verordnung
