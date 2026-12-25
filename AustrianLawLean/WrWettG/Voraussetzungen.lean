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
kam erst mit der Fassung ab 7. August 2019 dazu.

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

/-- § 4 Abs 1 lit d bis h, die Unterlagen und Konzepte. -/
structure Unterlagen where
  bonitaetsnachweis : Bool
  wettreglement : Bool
  /-- lit f: die Eignung der Betriebsstätte wird gleichzeitig festgestellt. -/
  eignungFestgestellt : Wertung
  schulungskonzept : Bool
  warnsystemkonzept : Bool

/-- § 6 Abs 6 steht erst seit der Fassung ab 7. August 2019 im Gesetz. -/
def trafikAusnahmeAb : Datum := ⟨2019, 8, 7⟩

/-- § 6 Abs 6: Betriebsstätte, die unter das Tabakmonopolgesetz fällt und § 19 Abs 8 erfüllt (`Spielerschutz.ausnahmeGilt`). `trafikAusnahme` ist nur `ja`, wenn
    beides zutrifft; sie gilt je Betriebsstätte. -/
def unterlagenErfuellt (stichtag : Datum) (u : Unterlagen) (trafikAusnahme : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (u.bonitaetsnachweis && u.wettreglement && u.schulungskonzept && u.warnsystemkonzept))
    (Wertung.oder (if Datum.lt stichtag trafikAusnahmeAb then .nein else trafikAusnahme) u.eignungFestgestellt)

/-- § 4 Abs 1: Voraussetzungen für eine natürliche Person am Stichtag; `none` vor dem 7. Jänner 2019. -/
def natuerlichePerson (stichtag : Datum) (p : Person) (u : Unterlagen) (trafikAusnahme : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und (persoenlich p) (unterlagenErfuellt stichtag u trafikAusnahme))

/-- Eine Geschäftsführerin oder ein Geschäftsführer (§ 4 Abs 2 lit b). -/
structure Geschaeftsfuehrung where
  person : Person
  anordnungsbefugnis : Bool

/-- § 4 Abs 2: Voraussetzungen für eine juristische Person oder Personengesellschaft. `sitz`: Sitz im Inland, in EU oder EWR, in der
    Schweiz oder in einem gleichzustellenden Drittstaat (lit a). `gesellschaftZuverlaessig`: § 11 spricht auch von der
    Zuverlässigkeit der Bewilligungswerberin selbst (Abs 3: Insolvenz); bei einer Gesellschaft ist das eine Eingabe. Es genügt eine Geschäftsführung, die alles erfüllt (lit b). -/
def juristischePerson (stichtag : Datum) (sitz : Bool) (gesellschaftZuverlaessig : Wertung)
    (gf : List Geschaeftsfuehrung) (u : Unterlagen)
    (trafikAusnahme : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und (Wertung.und (Wertung.ofBool sitz) gesellschaftZuverlaessig)
    (Wertung.und (gf.foldr (fun g w => Wertung.oder
        (Wertung.und (Wertung.ofBool g.anordnungsbefugnis) (persoenlich g.person)) w) .nein)
      (unterlagenErfuellt stichtag u trafikAusnahme)))

/-- § 4 Abs 3: Eine Vermittlerbewilligung darf nur erteilt werden, wenn an jemanden mit aufrechter Bewilligung für diese Tätigkeit in
    der jeweiligen Betriebsstätte vermittelt wird. `ja` heißt hier nur: die Bedingung steht nicht entgegen. -/
def vermittlungsbedingung (stichtag : Datum) (abnehmerBewilligtInBetriebsstaette : Bool) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some abnehmerBewilligtInBetriebsstaette

/-- § 5 Abs 1 lit a: Jede Betriebsstätte (angegeben durch ihren Gemeindebezirk) ist durch eine Benennung im selben Bezirk gedeckt.
    **Lesart:** Die Erleichterung „je Wiener Gemeindebezirk nur eine verantwortliche Person“ gilt für mehrere Betriebsstätten desselben
    Unternehmens; ob eine Person mehrere Bezirke abdecken darf, sagt der Wortlaut nicht, das Modell fragt nur nach dem Bezirk. -/
def staettenAbgedeckt (benannteBezirke staettenBezirke : List Nat) : Bool :=
  staettenBezirke.all benannteBezirke.contains

/-- § 5 Abs 1 und 2: Eignung der Betriebsstätten. `ungefaehrlich` und `spielerschutz19` sind die Wertungen der lit b (keine Gefahr,
    keine unzumutbare Belästigung; § 19 eingehalten), `terminal` die Voraussetzungen des Abs 2 (`none`: keine Wettterminals;
    `some (v, e)`: Verfügungsberechtigung, Eigenschaften nach § 13). -/
def eignung (stichtag : Datum) (benannte staetten : List Nat) (personErfuellt ungefaehrlich spielerschutz19 : Wertung)
    (terminal : Option (Bool × Bool)) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und
    (Wertung.ofBool (staettenAbgedeckt benannte staetten && terminal.all (fun t => t.1 && t.2)))
    (Wertung.und personErfuellt (Wertung.und ungefaehrlich spielerschutz19)))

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
theorem fehlend_schlaegt_offen (s : Datum) (p : Person) (u : Unterlagen) (t : Wertung)
    (hs : Datum.lt s geltungAb = false) (h : p.eigenberechtigt = false) :
    natuerlichePerson s p u t = some .nein := by
  unfold natuerlichePerson persoenlich
  rw [hs]
  cases p.zuverlaessig <;> cases unterlagenErfuellt s u t <;> simp [h, Wertung.ofBool, Wertung.und]

/-- § 6 Abs 6: Bei der Trafik-Ausnahme kommt es auf die Eignungsfeststellung nicht an. -/
theorem trafik_ohne_eignung (s : Datum) (u : Unterlagen) (w : Wertung) (hs : Datum.lt s trafikAusnahmeAb = false) :
    unterlagenErfuellt s u .ja = unterlagenErfuellt s { u with eignungFestgestellt := w } .ja := by
  unfold unterlagenErfuellt
  rw [hs]
  cases u.eignungFestgestellt <;> cases w <;> rfl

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

/-- Die Trafik-Ausnahme zählt am 6. August 2019 noch nicht, am 7. August 2019 schon. -/
example : unterlagenErfuellt ⟨2019, 8, 6⟩ ⟨true, true, .nein, true, true⟩ .ja = .nein ∧
    unterlagenErfuellt ⟨2019, 8, 7⟩ ⟨true, true, .nein, true, true⟩ .ja = .ja := by decide

/-- Musterperson: Österreicherin, eigenberechtigt, Zuverlässigkeit festgestellt. -/
def musterPerson : Person := ⟨true, true, false, .ja⟩
/-- Musterunterlagen: alles vorgelegt, Eignung festgestellt. -/
def musterUnterlagen : Unterlagen := ⟨true, true, .ja, true, true⟩

example : natuerlichePerson ⟨2026, 3, 1⟩ musterPerson musterUnterlagen .nein = some .ja ∧
    natuerlichePerson ⟨2019, 1, 6⟩ musterPerson musterUnterlagen .nein = none ∧
    natuerlichePerson ⟨2019, 1, 7⟩ musterPerson musterUnterlagen .nein = some .ja ∧
    natuerlichePerson ⟨2026, 3, 1⟩ { musterPerson with eigenberechtigt := false, zuverlaessig := .offen }
      musterUnterlagen .nein = some .nein ∧
    natuerlichePerson ⟨2026, 3, 1⟩ { musterPerson with zuverlaessig := .offen } musterUnterlagen .nein = some .offen := by
  decide

/-- Drittstaatsangehörige mit passendem Aufenthaltstitel erfüllen lit b, ohne ihn nicht. -/
example : persoenlich ⟨true, false, true, .ja⟩ = .ja ∧ persoenlich ⟨true, false, false, .ja⟩ = .nein := by decide

/-- Juristische Person: eine passende Geschäftsführung genügt neben einer unpassenden. -/
example : juristischePerson ⟨2026, 3, 1⟩ true .ja [⟨musterPerson, false⟩, ⟨musterPerson, true⟩] musterUnterlagen .nein = some .ja ∧
    juristischePerson ⟨2026, 3, 1⟩ true .ja [⟨musterPerson, false⟩] musterUnterlagen .nein = some .nein ∧
    juristischePerson ⟨2026, 3, 1⟩ false .ja [⟨musterPerson, true⟩] musterUnterlagen .nein = some .nein ∧
    juristischePerson ⟨2026, 3, 1⟩ true .ja [] musterUnterlagen .nein = some .nein ∧
    juristischePerson ⟨2026, 3, 1⟩ true .nein [⟨musterPerson, true⟩] musterUnterlagen .nein = some .nein := by decide

/-- Zwei Lokale im 10. und eines im 3. Bezirk: je eine Benennung in beiden Bezirken genügt; der 3. allein nicht. -/
example : staettenAbgedeckt [10, 3] [10, 10, 3] = true ∧ staettenAbgedeckt [3] [10, 10, 3] = false := by decide

example : eignung ⟨2026, 3, 1⟩ [10] [10] .ja .ja .ja none = some .ja ∧
    eignung ⟨2026, 3, 1⟩ [10] [10] .ja .ja .ja (some (true, false)) = some .nein ∧
    eignung ⟨2026, 3, 1⟩ [10] [10] .ja .offen .ja (some (true, true)) = some .offen := by decide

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

end AustrianLawLean.WrWettG.Voraussetzungen
