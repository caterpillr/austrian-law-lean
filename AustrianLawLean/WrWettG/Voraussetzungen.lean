import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wettengesetz: Voraussetzungen der Bewilligung und Antrag (§§ 4, 5, 6 und 10)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000511): § 4 (`LWI40012697`), § 5 (`LWI40012698`),
§ 6 (`LWI40014284`), § 10 (`LWI40012702`), § 30 (`LWI40013323`).

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 4 Abs 3:** „Die Bewilligung der Tätigkeit als Vermittlerin oder Vermittler darf nur erteilt werden, wenn die Vermittlung an eine
  Wettunternehmerin oder einen Wettunternehmer mit aufrechter Bewilligung für diese Tätigkeit in der jeweiligen Betriebsstätte
  erfolgt.“
* **§ 5 Abs 1 lit a:** „für jede Betriebsstätte jeweils mindestens eine verantwortliche Person bestellt wird, welche die
  Voraussetzungen nach § 4 Abs. 1 lit. a bis c erfüllt und in der Lage ist sowie die entsprechende Anordnungsbefugnis besitzt, die
  Einhaltung der Bestimmungen dieses Gesetzes zu gewährleisten; betreibt eine Wettunternehmerin oder ein Wettunternehmer mehrere
  Betriebsstätten, so muss je Wiener Gemeindebezirk nur eine verantwortliche Person namhaft gemacht werden“.
* **§ 6 Abs 5 Satz 1:** „Wird die Betriebsstätte geändert und werden dadurch die in § 5 Abs. 1 lit. b genannten Interessen berührt, so
  hat die Bewilligungsinhaberin oder der Bewilligungsinhaber neuerlich um Feststellung der Eignung der Betriebsstätte anzusuchen.“
* **§ 6 Abs 6 Satz 2:** „§ 3 letzter Halbsatz sowie § 4 Abs. 1 lit. f sind auf diese Wettunternehmerinnen oder Wettunternehmer und
  deren Betriebsstätten nicht anwendbar.“
* **§ 30 Abs 4:** „§ 3, § 4, § 5, § 6 Abs. 1 und 2, § 7, § 8 Abs. 2 lit. a, § 10, § 11 Abs. 1, § 18 Abs. 3, § 19 und § 28 in der
  Fassung des Landesgesetzes LGBl. Nr. 40/2018 treten mit Ablauf von sechs Monaten nach Kundmachung in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 4, 5 und 10 gelten in dieser Gliederung erst seit dem 7. Jänner 2019 (LGBl. Nr. 40/2018, § 30 Abs 4). Die Stammfassung (ab
14. Mai 2016) hatte andere Voraussetzungen (dort § 5) und eine eigene Standortbewilligung (dort § 4). Für einen Stichtag vor dem
7. Jänner 2019 geben die Funktionen mit Stichtag und `Option`-Ergebnis `none`; die Bausteine ohne Stichtag (`persoenlich`,
`staettenAbgedeckt`, `antragZiffern`, `neuerlicheEignungNoetig`) geben den geltenden Text wieder. Die Trafik-Ausnahme des § 6 Abs 6
kam erst mit der Fassung ab 7. August 2019 dazu. Die Trafik-Ausnahme und die Eignungsfeststellung gelten je Betriebsstätte; ohne
Betriebsstätte (leere Liste) geben die Funktionen `none`.

## Rechtsprechung

* **VwGH 16. 3. 2023, Ro 2023/02/0004** (ECLI:AT:VWGH:2023:RO2023020004.J01): Eine Betriebsstätte ist geeignet, wenn je
  Betriebsstätte mindestens eine verantwortliche Person bestellt ist, die die Voraussetzungen des § 4 Abs 1 lit a bis c erfüllt;
  dazu gehört die Zuverlässigkeit nach § 11 (dort Abs 1 auch für die verantwortliche Person).

Abgefragt: `ris.py judikatur "WettenG Wr §4"` (14 Treffer, 10 gesehen: Zuverlässigkeit, Vermittlung, Terminals, Unionsrecht; keiner
zur Vermittlungsbedingung des Abs 3), `"WettenG Wr §5"` (6 Treffer: Zuverlässigkeit, ständige Aufsicht, Wettannahmeschalter).

## Befunde

* **Ein fehlendes Tatsachenmerkmal schließt die Bewilligung aus, auch wenn die Zuverlässigkeit offen ist (`fehlend_schlaegt_offen`).**
* **Tabaktrafiken brauchen keine Eignungsfeststellung (`trafik_ohne_eignung`):** § 6 Abs 6 nimmt Betriebsstätten, die unter das
  Tabakmonopolgesetz fallen und § 19 Abs 8 erfüllen, von § 4 Abs 1 lit f aus (seit 7. August 2019).
* **Juristische Personen (Lesart):** § 4 Abs 2 lit c verlangt „die in Abs. 1 lit. d bis h geforderten Voraussetzungen“, aber nicht
  Abs 1 lit a bis c. Abs 2 nennt keine Zuverlässigkeit der Gesellschaft selbst; § 11 (Abs 3, Insolvenz) und § 8 Abs 2 lit a
  setzen sie voraus, daher verlangt das Modell sie zusätzlich zu der der Geschäftsführung.

## Nicht modelliert

* Die Inhalte der Konzepte nach § 4 Abs 1 lit g und h und der Stand der Technik (§ 5 Abs 1 lit b Satz 2 und 3): Eingaben.
* Die Gleichstellung von Drittstaatsangehörigen nach Unionsrecht und der Zweckumfang des Aufenthaltstitels: Tatsachen (Eingabe).
* § 6 Abs 2 (Spruchinhalt), die Auflagen und Bedingungen; die Kenntnisnahme und das Verfahren.
* § 11 Abs 4: Die Nachweise zur Zuverlässigkeit dürfen bei der Vorlage nicht älter als zwei Monate sein.
* Angaben in § 10 Abs 1 Z 1 bis 3 (Namen, Geburtsdaten, Wohnsitze) und der Lageplan: Nur ob die Anlage da ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6 Abs 5 und 6, 10 Wiener Wettengesetz, VwGH Ro 2023/02/0004 | `fehlend_schlaegt_offen`, `trafik_ohne_eignung`, `vermittler_braucht_bewilligten_abnehmer`

namespace AustrianLawLean.WrWettG.Voraussetzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der §§ 4, 5, 6 Abs 1 und 2 und 10 in der geltenden Gliederung (§ 30 Abs 4; RIS: ab 7. Jänner 2019). -/
def geltungAb : Datum := ⟨2019, 1, 7⟩

/-- § 4 Abs 1: die Tatsachen und die Wertung zu einer natürlichen Person. -/
structure Person where
  /-- lit a: eigenberechtigt. -/
  eigenberechtigt : Bool
  /-- lit b, erster Teil: Österreich, EU, EWR, Schweiz oder unionsrechtlich gleichgestellter Drittstaat. -/
  staatsbuergerschaftGleichgestellt : Bool
  /-- lit b, zweiter Teil: Drittstaatsangehörige oder Staatenlose mit Aufenthaltstitel mit entsprechendem Zweckumfang. -/
  aufenthaltstitelMitZweck : Bool
  /-- lit c: Zuverlässigkeit (§ 11), etwa aus `Bewilligung.zuverlaessig`. -/
  zuverlaessig : Wertung

/-- § 4 Abs 1 lit a bis c: die persönlichen Voraussetzungen. -/
def persoenlich (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (p.eigenberechtigt && (p.staatsbuergerschaftGleichgestellt || p.aufenthaltstitelMitZweck)))
    p.zuverlaessig

/-- § 4 Abs 1 lit d, e, g und h: die Unterlagen und Konzepte. Lit f (Eignung der Betriebsstätte) steht je Betriebsstätte in
`Feststellung`. -/
structure Unterlagen where
  bonitaetsnachweis : Bool
  wettreglement : Bool
  schulungskonzept : Bool
  warnsystemkonzept : Bool

/-- § 6 Abs 6 steht erst seit der Fassung ab 7. August 2019 im Gesetz. -/
def trafikAusnahmeAb : Datum := ⟨2019, 8, 7⟩

/-- Die Angaben zu einer Betriebsstätte für § 4 Abs 1 lit f und § 6 Abs 6. `trafikAusnahme` ist nur `ja`, wenn sie unter das
    Tabakmonopolgesetz fällt **und** § 19 Abs 8 erfüllt (`Spielerschutz.ausnahmeGilt`). -/
structure Feststellung where
  trafikAusnahme : Wertung
  eignungFestgestellt : Wertung

/-- § 4 Abs 1 lit f mit § 6 Abs 6: Jede Betriebsstätte braucht die Eignungsfeststellung oder die Trafik-Ausnahme. `none` ohne
    Betriebsstätte. -/
def staettenErfuellt (stichtag : Datum) (staetten : List Feststellung) : Option Wertung :=
  if staetten.isEmpty then none
  else some (staetten.foldr (fun s w => Wertung.und
    (Wertung.oder (if Datum.lt stichtag trafikAusnahmeAb then .nein else s.trafikAusnahme) s.eignungFestgestellt) w) .ja)

/-- § 4 Abs 1 lit d bis h: alle Unterlagen und je Betriebsstätte die Eignung (oder die Trafik-Ausnahme). `none` ohne
    Betriebsstätte. -/
def unterlagenErfuellt (stichtag : Datum) (u : Unterlagen) (staetten : List Feststellung) : Option Wertung :=
  (staettenErfuellt stichtag staetten).map
    (Wertung.und (Wertung.ofBool (u.bonitaetsnachweis && u.wettreglement && u.schulungskonzept && u.warnsystemkonzept)))

/-- § 4 Abs 1: Voraussetzungen für eine natürliche Person am Stichtag; `none` vor dem 7. Jänner 2019 und ohne Betriebsstätte. -/
def natuerlichePerson (stichtag : Datum) (p : Person) (u : Unterlagen) (staetten : List Feststellung) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else (unterlagenErfuellt stichtag u staetten).map (Wertung.und (persoenlich p))

/-- Eine Geschäftsführerin oder ein Geschäftsführer (§ 4 Abs 2 lit b). -/
structure Geschaeftsfuehrung where
  person : Person
  anordnungsbefugnis : Bool

/-- § 4 Abs 2: Voraussetzungen für eine juristische Person oder Personengesellschaft. `sitz`: Sitz im Inland, in EU oder EWR, in der
    Schweiz oder in einem gleichzustellenden Drittstaat (lit a). `gesellschaftZuverlaessig`: § 11 spricht auch von der
    Zuverlässigkeit der Bewilligungswerberin selbst (Abs 3: Insolvenz); bei einer Gesellschaft ist das eine Eingabe. Es genügt eine Geschäftsführung, die alles erfüllt (lit b). -/
def juristischePerson (stichtag : Datum) (sitz : Bool) (gesellschaftZuverlaessig : Wertung)
    (gf : List Geschaeftsfuehrung) (u : Unterlagen) (staetten : List Feststellung) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else (unterlagenErfuellt stichtag u staetten).map fun unterlagen =>
    Wertung.und (Wertung.und (Wertung.ofBool sitz) gesellschaftZuverlaessig)
      (Wertung.und (gf.foldr (fun g w => Wertung.oder
          (Wertung.und (Wertung.ofBool g.anordnungsbefugnis) (persoenlich g.person)) w) .nein)
        unterlagen)

/-- § 4 Abs 3: Eine Vermittlerbewilligung darf nur erteilt werden, wenn an jemanden mit aufrechter Bewilligung für diese Tätigkeit in
    der jeweiligen Betriebsstätte vermittelt wird. `ja` heißt hier nur: die Bedingung steht nicht entgegen. -/
def vermittlungsbedingung (stichtag : Datum) (abnehmerBewilligtInBetriebsstaette : Bool) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some abnehmerBewilligtInBetriebsstaette

/-- § 5 Abs 1 lit a: Jede Betriebsstätte (angegeben durch ihren Gemeindebezirk) ist durch eine Benennung im selben Bezirk gedeckt.
    **Lesart:** Die Erleichterung „je Wiener Gemeindebezirk nur eine verantwortliche Person“ gilt für mehrere Betriebsstätten desselben
    Unternehmens; ob eine Person mehrere Bezirke abdecken darf, sagt der Wortlaut nicht, das Modell fragt nur nach dem Bezirk. -/
def staettenAbgedeckt (benannteBezirke staettenBezirke : List Nat) : Bool :=
  staettenBezirke.all benannteBezirke.contains

/-- Eine Betriebsstätte für § 5 Abs 1 und 2. `personErfuellt`, `ungefaehrlich` und `spielerschutz19` sind die Wertungen zu dieser
    Betriebsstätte, `terminal` die Voraussetzungen des Abs 2 (`none`: keine Wettterminals; `some (v, e)`: Verfügungsberechtigung,
    Eigenschaften nach § 13). -/
structure Betriebsstaette where
  bezirk : Nat
  personErfuellt : Wertung
  /-- § 5 Abs 1 lit b: keine Gefahr, keine unzumutbare Belästigung. -/
  ungefaehrlich : Wertung
  /-- § 5 Abs 1 lit b: § 19 eingehalten. -/
  spielerschutz19 : Wertung
  terminal : Option (Bool × Bool)

/-- § 5 Abs 1 und 2: Eignung aller Betriebsstätten. `none` vor dem 7. Jänner 2019 und ohne Betriebsstätte. -/
def eignung (stichtag : Datum) (benannte : List Nat) (staetten : List Betriebsstaette) : Option Wertung :=
  if Datum.lt stichtag geltungAb || staetten.isEmpty then none
  else some (staetten.foldr (fun s w => Wertung.und
    (Wertung.und (Wertung.ofBool (staettenAbgedeckt benannte [s.bezirk] && s.terminal.all (fun t => t.1 && t.2)))
      (Wertung.und s.personErfuellt (Wertung.und s.ungefaehrlich s.spielerschutz19))) w) .ja)

/-- § 6 Abs 5: Ist nach einer Änderung der Betriebsstätte neuerlich um die Eignungsfeststellung anzusuchen? -/
def neuerlicheEignungNoetig (geaendert : Bool) (interessenBeruehrt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool geaendert) interessenBeruehrt

/-- § 10 Abs 1 Z 1 bis 11: Welche Angaben und Nachweise (Ziffern) der Antrag enthalten muss. Z 2 nur bei juristischen Personen
    und Personengesellschaften, Z 11 nur bei Vermittlerinnen und Vermittlern. -/
def antragZiffern (juristisch vermittlung : Bool) : List Nat :=
  [1, 3, 4, 5, 6, 7, 8, 9, 10] ++ (if juristisch then [2] else []) ++ (if vermittlung then [11] else [])

/-- § 10 Abs 1 und 2: Der schriftliche Antrag ist vollständig: alle Ziffern, bei Wettterminals außerdem das technische Gutachten
    mit Typenbezeichnung und Seriennummer und die übrigen Unterlagen zu § 5 Abs 2 (`terminalUnterlagen`, etwa zur
    Verfügungsberechtigung; Abs 2). -/
def antragVollstaendig (stichtag : Datum) (schriftlich juristisch vermittlung terminal gutachtenMitSeriennummer terminalUnterlagen : Bool)
    (vorhanden : List Nat) : Option Bool :=
  if Datum.lt stichtag geltungAb then none
  else some (schriftlich && (antragZiffern juristisch vermittlung).all vorhanden.contains
    && (!terminal || (gutachtenMitSeriennummer && terminalUnterlagen)))

/-! ## Sätze -/

/-- Fehlt ein Tatsachenmerkmal (Eigenberechtigung), steht `nein` fest, auch wenn die Zuverlässigkeit offen ist. -/
theorem fehlend_schlaegt_offen (s : Datum) (p : Person) (u : Unterlagen) (t : List Feststellung) (w : Wertung)
    (hs : Datum.lt s geltungAb = false) (h : p.eigenberechtigt = false) (hw : natuerlichePerson s p u t = some w) :
    w = .nein := by
  unfold natuerlichePerson persoenlich at hw
  rw [hs] at hw
  simp only [Bool.false_eq_true, ite_false] at hw
  cases ht : unterlagenErfuellt s u t with
  | none => simp [ht] at hw
  | some v =>
    rw [ht] at hw
    simp only [Option.map_some, Option.some.injEq] at hw
    rw [← hw]
    cases p.zuverlaessig <;> cases v <;> simp [h, Wertung.ofBool, Wertung.und]

/-- § 6 Abs 6: Bei der Trafik-Ausnahme kommt es auf die Eignungsfeststellung nicht an. -/
theorem trafik_ohne_eignung (s : Datum) (u : Unterlagen) (e w : Wertung) (hs : Datum.lt s trafikAusnahmeAb = false) :
    unterlagenErfuellt s u [⟨.ja, e⟩] = unterlagenErfuellt s u [⟨.ja, w⟩] := by
  unfold unterlagenErfuellt staettenErfuellt
  rw [hs]
  cases e <;> cases w <;> rfl

/-- § 4 Abs 3: Ohne bewilligten Abnehmer ist die Bedingung für die Vermittlerbewilligung nie erfüllt. -/
theorem vermittler_braucht_bewilligten_abnehmer (s : Datum) :
    vermittlungsbedingung s false ≠ some true := by
  unfold vermittlungsbedingung
  split <;> simp

/-- Ein Antrag ohne die Zustimmungserklärung der verantwortlichen Person (Z 4) ist nie vollständig. -/
theorem ohne_zustimmung_unvollstaendig (s : Datum) (a b c d e f : Bool) (v : List Nat) (h : v.contains 4 = false) :
    antragVollstaendig s a b c d e f v ≠ some true := by
  unfold antragVollstaendig
  split
  · simp
  · intro hh
    simp only [Option.some.injEq, Bool.and_eq_true] at hh
    have := List.all_eq_true.mp hh.1.2 4 (by unfold antragZiffern; simp)
    rw [h] at this
    exact Bool.false_ne_true this

/-! ## Beispiele -/

/-- Musterperson: Österreicherin, eigenberechtigt, Zuverlässigkeit festgestellt. -/
def musterPerson : Person := ⟨true, true, false, .ja⟩
/-- Musterunterlagen: alle vorgelegt. -/
def musterUnterlagen : Unterlagen := ⟨true, true, true, true⟩
/-- Eine Betriebsstätte mit festgestellter Eignung, keine Trafik. -/
def musterStaetten : List Feststellung := [⟨.nein, .ja⟩]

/-- Die Trafik-Ausnahme zählt am 6. August 2019 noch nicht, am 7. August 2019 schon. Zwei Lokale: Die Ausnahme des einen hilft
dem anderen nicht. -/
example : unterlagenErfuellt ⟨2019, 8, 6⟩ musterUnterlagen [⟨.ja, .nein⟩] = some .nein ∧
    unterlagenErfuellt ⟨2019, 8, 7⟩ musterUnterlagen [⟨.ja, .nein⟩] = some .ja ∧
    unterlagenErfuellt ⟨2026, 3, 1⟩ musterUnterlagen [⟨.ja, .nein⟩, ⟨.nein, .nein⟩] = some .nein ∧
    unterlagenErfuellt ⟨2026, 3, 1⟩ musterUnterlagen [⟨.ja, .nein⟩, ⟨.nein, .ja⟩] = some .ja ∧
    unterlagenErfuellt ⟨2026, 3, 1⟩ musterUnterlagen [] = none := by decide

example : natuerlichePerson ⟨2026, 3, 1⟩ musterPerson musterUnterlagen musterStaetten = some .ja ∧
    natuerlichePerson ⟨2019, 1, 6⟩ musterPerson musterUnterlagen musterStaetten = none ∧
    natuerlichePerson ⟨2019, 1, 7⟩ musterPerson musterUnterlagen musterStaetten = some .ja ∧
    natuerlichePerson ⟨2026, 3, 1⟩ { musterPerson with eigenberechtigt := false, zuverlaessig := .offen }
      musterUnterlagen musterStaetten = some .nein ∧
    natuerlichePerson ⟨2026, 3, 1⟩ { musterPerson with zuverlaessig := .offen } musterUnterlagen musterStaetten = some .offen ∧
    natuerlichePerson ⟨2026, 3, 1⟩ musterPerson musterUnterlagen [] = none := by decide

/-- Drittstaatsangehörige mit passendem Aufenthaltstitel erfüllen lit b, ohne ihn nicht. -/
example : persoenlich ⟨true, false, true, .ja⟩ = .ja ∧ persoenlich ⟨true, false, false, .ja⟩ = .nein := by decide

/-- Juristische Person: eine passende Geschäftsführung genügt neben einer unpassenden. -/
example : juristischePerson ⟨2026, 3, 1⟩ true .ja [⟨musterPerson, false⟩, ⟨musterPerson, true⟩] musterUnterlagen musterStaetten
      = some .ja ∧
    juristischePerson ⟨2026, 3, 1⟩ true .ja [⟨musterPerson, false⟩] musterUnterlagen musterStaetten = some .nein ∧
    juristischePerson ⟨2026, 3, 1⟩ false .ja [⟨musterPerson, true⟩] musterUnterlagen musterStaetten = some .nein ∧
    juristischePerson ⟨2026, 3, 1⟩ true .ja [] musterUnterlagen musterStaetten = some .nein ∧
    juristischePerson ⟨2026, 3, 1⟩ true .nein [⟨musterPerson, true⟩] musterUnterlagen musterStaetten = some .nein := by decide

/-- Zwei Lokale im 10. und eines im 3. Bezirk: je eine Benennung in beiden Bezirken genügt; der 3. allein nicht. -/
example : staettenAbgedeckt [10, 3] [10, 10, 3] = true ∧ staettenAbgedeckt [3] [10, 10, 3] = false := by decide

/-- Ein Lokal ohne Mängel im 10. Bezirk. -/
def musterStaette : Betriebsstaette := ⟨10, .ja, .ja, .ja, none⟩

example : eignung ⟨2026, 3, 1⟩ [10] [musterStaette] = some .ja ∧
    eignung ⟨2026, 3, 1⟩ [10] [{ musterStaette with terminal := some (true, false) }] = some .nein ∧
    eignung ⟨2026, 3, 1⟩ [10] [{ musterStaette with ungefaehrlich := .offen, terminal := some (true, true) }] = some .offen ∧
    eignung ⟨2026, 3, 1⟩ [10] [musterStaette, { musterStaette with personErfuellt := .nein }] = some .nein ∧
    eignung ⟨2026, 3, 1⟩ [3] [musterStaette] = some .nein ∧ eignung ⟨2026, 3, 1⟩ [10] [] = none ∧
    eignung ⟨2019, 1, 6⟩ [10] [musterStaette] = none := by decide

example : neuerlicheEignungNoetig true .ja = .ja ∧ neuerlicheEignungNoetig false .offen = .nein ∧
    neuerlicheEignungNoetig true .offen = .offen := by decide

/-- Vollständiger Antrag einer natürlichen Person, die bucht: Z 1, 3 bis 10; ohne Z 10 unvollständig; mit Terminal ohne Gutachten
    unvollständig. -/
example : antragVollstaendig ⟨2026, 3, 1⟩ true false false false false true [1, 3, 4, 5, 6, 7, 8, 9, 10] = some true ∧
    antragVollstaendig ⟨2026, 3, 1⟩ true false false false false true [1, 3, 4, 5, 6, 7, 8, 9] = some false ∧
    antragVollstaendig ⟨2026, 3, 1⟩ true false false true false true [1, 3, 4, 5, 6, 7, 8, 9, 10] = some false ∧
    antragVollstaendig ⟨2026, 3, 1⟩ true false true false false true [1, 3, 4, 5, 6, 7, 8, 9, 10] = some false ∧
    antragVollstaendig ⟨2026, 3, 1⟩ true false false true true false [1, 3, 4, 5, 6, 7, 8, 9, 10] = some false ∧
    antragVollstaendig ⟨2026, 3, 1⟩ false false false false false true [1, 3, 4, 5, 6, 7, 8, 9, 10] = some false := by decide

/-- Jede der vier Unterlagen ist nötig. -/
example : unterlagenErfuellt ⟨2026, 1, 1⟩ { musterUnterlagen with bonitaetsnachweis := false } musterStaetten = some .nein ∧
    unterlagenErfuellt ⟨2026, 1, 1⟩ { musterUnterlagen with wettreglement := false } musterStaetten = some .nein ∧
    unterlagenErfuellt ⟨2026, 1, 1⟩ { musterUnterlagen with schulungskonzept := false } musterStaetten = some .nein ∧
    unterlagenErfuellt ⟨2026, 1, 1⟩ { musterUnterlagen with warnsystemkonzept := false } musterStaetten = some .nein := by decide

/-- Grenztage 6. und 7. Jänner 2019. -/
example : juristischePerson ⟨2019, 1, 6⟩ true .ja [⟨musterPerson, true⟩] musterUnterlagen musterStaetten = none ∧
    juristischePerson ⟨2019, 1, 7⟩ true .ja [⟨musterPerson, true⟩] musterUnterlagen musterStaetten = some .ja ∧
    eignung ⟨2019, 1, 7⟩ [10] [musterStaette] = some .ja := by decide

end AustrianLawLean.WrWettG.Voraussetzungen
