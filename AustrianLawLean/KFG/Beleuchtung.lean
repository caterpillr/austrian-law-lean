import AustrianLawLean.Grundlagen.Wertung

/-!
# Licht am Auto und Motorrad, Lichthupe, Warnleuchten (§§ 99, 100 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 99 (`NOR40227853`), § 100 (`NOR12147241`).

* **Dämmerung, Dunkelheit:** Beim Fahren muss mindestens Abblendlicht an sein. Begrenzungslicht allein reicht nicht.
* **Tunnel:** immer Abblendlicht, auch bei Tag und in einem beleuchteten Tunnel.
* **Regen, Schnee, Nebel:** Abblendlicht oder Nebellicht, sobald die Sicht dadurch behindert ist. Tagfahrlicht reicht dann nicht.
* **Motorrad und Moped:** immer Abblendlicht oder Tagfahrlicht, auch bei Sonnenschein.
* **Fernlicht:** im Ortsgebiet nur, wo man schneller als 50 km/h fahren darf und die Fahrbahn zu dunkel ist. Nie, wenn es Entgegenkommende blendet.
* **Nebelschlussleuchte:** nur bei behinderter Sicht.
* **Seit wann:** § 99 gilt in dieser Fassung seit 16. Dezember 2020, § 100 seit 1. Jänner 1972. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (Norm `KFG 1967 §99` und `§100` beim VwGH, nur Rechtssätze): 35 und 16 Treffer, alle gelesen.

* **VwGH 95/03/0226, 28. 2. 1996** (`ECLI:AT:VWGH:1996:1995030226.X01`): »nicht schon jede Sichtbehinderung (hier: durch Schneefall)« verpflichtet zu Abblendlicht oder Nebellicht. Die Behörde muss feststellen, wie weit man sehen konnte. Eine feste Zahl nennt der VwGH nicht. In 2311/79 (27. 11. 1979) genügte eine Sichtweite von mindestens 200 m nicht für eine Strafe.
* **VwGH 88/18/0354, 22. 3. 1989** (`ECLI:AT:VWGH:1989:1988180354.X02`): Wer ein einspuriges Kraftrad lenkt, braucht das Licht »während des Fahrens immer, dh auch bei Tageslicht«. Damals nur mit Abblendlicht, heute reicht auch Tagfahrlicht.
* **VwGH 3538/80, 18. 9. 1981** (`ECLI:AT:VWGH:1981:1980003538.X01`): Für fahrende Kraftfahrzeuge gilt § 99 KFG und nicht § 60 Abs 3 StVO.
* **VwGH 1367/77, 6. 3. 1979** (`ECLI:AT:VWGH:1979:1977001367.X01`): Wie lange man blinken darf, hängt davon ab, ob die Warnung noch etwas bringt und ob sie den Verkehr stärker gefährdet als hilft.
* **VwGH 96/03/0384, 18. 6. 1997, wiederholt in 2007/02/0282, 30. 11. 2007** (`ECLI:AT:VWGH:1997:1996030384.X01`): Nach § 100 ist nur strafbar, wer anders als mit kurzem Blinken warnt, eine andere Vorrichtung verwendet oder zu lange blinkt. Ob es einen guten Grund zum Warnen gab, prüft § 100 nicht.
* **Überholt:** Nach älteren Entscheidungen (1747/76, 3198/80) reichte bei guter Straßenbeleuchtung Begrenzungslicht. Im heutigen Text steht diese Ausnahme nicht mehr.

## Zweifel

* **Ab wann die Sicht »behindert« ist**, sagt das Gesetz nicht in Metern. Das ist eine Eingabe des Modells.
* **Nebelscheinwerfer ohne Abblendlicht bei klarer Nacht:** § 99 verbietet das nicht ausdrücklich, erlaubt es aber auch nicht klar. Ergebnis `offen`.
* **Fernlicht am Tag oder in der Dämmerung auf Freilandstraßen:** Die Verbote des Abs 4 gelten nach dem Wortlaut nur bei Dunkelheit. Blendet man trotzdem jemanden, ist das Ergebnis `offen`; die StVO kann es verbieten.
* **Lichthupe auf einer beleuchteten Freilandstraße:** Ob das Verbot des Fernlichts auch für kurzes Blinken gilt, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10011384/p99/abs1/satz3: Zusatzscheinwerfer am Schneepflug.
* @nicht-modelliert 10011384/p99/abs8/satz1: Blaulicht bei Fahrzeugen von Ärzten, Tierärzten und Hebammen.
* @nicht-modelliert 10011384/p99/abs8/satz2: Verordnung dazu.
* Einsatzübungen des Bundesheers (Abs 1). Licht am Fahrrad und am stehenden Fahrzeug: `StVO.FahrzeugUndLadung`.
* Welche Leuchten ein Fahrzeug haben muss (§§ 14 bis 20).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 99, 100 KFG: Abblendlicht, Fernlicht, Tagfahrlicht, Nebellicht, Tunnel, Motorrad, Lichthupe, gelbe Warnleuchten | `tunnel_immer_abblendlicht`, `motorrad_immer_licht`, `lichthupe_grenzen`

namespace AustrianLawLean.KFG.Beleuchtung

open Grundlagen.Wertung (Wertung)

inductive Zeit where
  | tag
  | daemmerung
  | dunkelheit
  deriving DecidableEq, Repr

/-- Wie gut man sieht. `klar` heißt: Regen, Schnee oder Nebel behindern die Sicht nicht oder nur unerheblich. -/
inductive Sicht where
  | klar
  | regenOderSchnee
  | nebel
  deriving DecidableEq, Repr

/-- Auf wen man beim Fernlicht Rücksicht nehmen muss (§ 99 Abs 4 lit c bis f).
    * @key 10011384/p99/abs4/litc
    * @key 10011384/p99/abs4/litd
    * @key 10011384/p99/abs4/lite
    * @key 10011384/p99/abs4/litf -/
inductive Ruecksicht where
  /-- Jemand kommt entgegen und würde geblendet. -/
  | gegenverkehr
  /-- Man fährt knapp hinter einem Kraftfahrzeug, ohne zu überholen. -/
  | dichtDahinter
  /-- Vor einer Gruppe von Fußgängern. -/
  | fussgruppe
  /-- Eine Bahn oder ein Schiff kommt unmittelbar neben der Fahrbahn näher. -/
  | bahnOderSchiff
  deriving DecidableEq, Repr

structure Lage where
  zeit : Zeit
  sicht : Sicht
  /-- Ortsgebiet (auch die Autobahn darin) statt Freilandstraße. -/
  ortsgebiet : Bool
  /-- Man darf hier schneller als 50 km/h fahren. -/
  ueber50Erlaubt : Bool
  /-- Straßenlampen beleuchten die Fahrbahn ausreichend. -/
  strasseBeleuchtet : Bool
  /-- Das Fahrzeug fährt. -/
  faehrt : Bool
  ruecksicht : Option Ruecksicht
  deriving DecidableEq, Repr

/-- § 99 Abs 3 Satz 1, Abs 4 Satz 2, Abs 5 Satz 1: Ist Fernlicht erlaubt?
    * @key 10011384/p99/abs3/satz1
    * @key 10011384/p99/abs4/satz2
    * @key 10011384/p99/abs4/lita
    * @key 10011384/p99/abs4/litb -/
def fernlicht (l : Lage) : Wertung :=
  if l.sicht ≠ .klar then
    if l.zeit = .tag ∧ l.sicht = .regenOderSchnee then (if l.ruecksicht.isSome then .offen else .ja) else .nein
  else if l.ortsgebiet then Wertung.ofBool (l.faehrt && l.ueber50Erlaubt && !l.strasseBeleuchtet && l.ruecksicht.isNone)
  else if l.zeit = .dunkelheit then Wertung.ofBool (l.faehrt && !l.strasseBeleuchtet && l.ruecksicht.isNone)
  else if l.ruecksicht.isSome then .offen else .ja

/-- Womit man fährt. Es ist jeweils das stärkste eingeschaltete Licht nach vorne. -/
inductive Licht where
  | keines
  | tagfahrlicht
  | begrenzungslicht
  /-- Nebelscheinwerfer ohne Abblendlicht. -/
  | nebellicht
  | abblendlicht
  | fernlicht
  deriving DecidableEq, Repr

/-- § 99 Abs 1, 1a, 3 bis 5a: Darf man während der Fahrt mit diesem Licht fahren? `einspurig`: Motorrad oder Moped ohne Beiwagen.
    * @key 10011384/p99/abs1/satz1
    * @key 10011384/p99/abs1/satz2
    * @key 10011384/p99/abs1a
    * @key 10011384/p99/abs3/satz2
    * @key 10011384/p99/abs4/satz1
    * @key 10011384/p99/abs5/satz1
    * @key 10011384/p99/abs5/satz3
    * @key 10011384/p99/abs5a -/
def fahrenMit (l : Lage) (tunnel einspurig : Bool) (licht : Licht) : Wertung :=
  let hell := l.zeit = .tag ∧ l.sicht = .klar ∧ tunnel = false
  match licht with
  | .abblendlicht => .ja
  | .fernlicht => fernlicht { l with faehrt := true }
  | .nebellicht =>
    if l.sicht ≠ .klar then .ja else if tunnel then .nein else if l.zeit = .tag then (if einspurig then .offen else .ja) else .offen
  | .tagfahrlicht => if hell then .ja else .nein
  | .keines | .begrenzungslicht => if hell ∧ einspurig = false then .ja else .nein

/-- § 99 Abs 5 Satz 2: Darf die Nebelschlussleuchte (das rote Nebellicht hinten) an sein?
    * @key 10011384/p99/abs5/satz2 -/
def nebelschlussleuchte (s : Sicht) : Bool := s != .klar

/-- § 99 Abs 7: Reichen beim Halten oder Parken die Parkleuchten? Sonst braucht es bei Dunkelheit das Begrenzungslicht, wenn das Fahrzeug nicht anders erkennbar ist.
    * @key 10011384/p99/abs7 -/
def parkleuchtenReichen (ortsgebiet kraftwagen anhaenger : Bool) : Bool := ortsgebiet && kraftwagen && !anhaenger

/-- § 100, § 99 Abs 3: Darf man mit der Lichthupe warnen? `kurz`: Es bleibt bei kurzem Blinken, solange die Warnung noch etwas bringt.
    * @key 10011384/p100/t1/satz1
    * @key 10011384/p100/t1/satz2 -/
def lichthupe (l : Lage) (kurz : Wertung) : Wertung :=
  let licht : Wertung :=
    if l.ruecksicht.isSome ∧ (l.ortsgebiet = true ∨ l.zeit = .dunkelheit) then .nein
    else if l.ortsgebiet then Wertung.ofBool l.faehrt
    else if l.ruecksicht.isSome ∨ (l.zeit = .dunkelheit ∧ (l.strasseBeleuchtet = true ∨ l.faehrt = false)) then .offen
    else .ja
  Wertung.und kurz licht

/-- § 99 Abs 2: Ladung oder Aufbau verdeckt eine Leuchte. Darf man so fahren? Nur wenn es nicht anders geht und eine gleich wirksame Ersatzleuchte angebracht ist.
    * @key 10011384/p99/abs2 -/
def verdeckteLeuchte (unvermeidbar ersatz : Bool) : Bool := unvermeidbar && ersatz

/-- § 99 Abs 6 Satz 1: Such- und Arbeitsscheinwerfer.
    * @key 10011384/p99/abs6/satz1 -/
def arbeitsscheinwerfer (fuerIhrenZweck blendetAndere : Bool) : Bool := fuerIhrenZweck && !blendetAndere

/-- Wofür ein Fahrzeug mit gelber Warnleuchte (Drehlicht) unterwegs ist (§ 99 Abs 6 lit a bis p). -/
inductive Einsatz where
  /-- Telefon, Strom, Gas, Wasser. -/
  | leitungsdienst
  | eisenbahndienst
  | heerFernsprechbau
  /-- Heeresfahrzeug mit Anhänger, der die Höchstmaße überschreitet. `wesentlich`: deutlich darüber. -/
  | heerAnhaenger (wesentlich : Wertung)
  | abschleppen
  /-- Straßendienst, Müllabfuhr, Kanalwartung. -/
  | strassendienst
  /-- Ein Bescheid schreibt die Leuchte vor, etwa für einen Sondertransport. -/
  | auflageImBescheid
  /-- Begleitfahrzeug, das ein solcher Bescheid vorschreibt. -/
  | begleitfahrzeug
  /-- Einsatzfahrzeuge mit Blaulicht (§ 20 Abs 1 Z 4 und Abs 5). -/
  | einsatzfahrzeug
  | pannenhilfe (steht : Bool)
  /-- Schulbus. `steigenEin`: Er steht, damit Schüler ein- oder aussteigen. -/
  | schuelertransport (steigenEin : Bool)
  /-- Gefahrgut oder Begleitung. `vorgesehen`: Die StVO oder eine Verordnung dazu sieht die Leuchte vor. -/
  | gefahrgut (vorgesehen : Bool)
  /-- Laden mit Hubladebühne oder Ladekran. -/
  | ladetaetigkeit
  /-- Landwirtschaft. Breite und Überstand in Zentimetern. -/
  | landwirtschaft (breite vorne hinten : Nat)
  /-- Absicherung einer behördlich bewilligten Sportveranstaltung. -/
  | sportveranstaltung
  /-- Eich- und Vermessungswesen. -/
  | vermessung (stehtOderSchritt : Bool)
  /-- Alles andere, auch private Fahrten. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 99 Abs 6 Satz 2: Darf die gelbe Warnleuchte leuchten? `blaulichtAn`: Gleichzeitig ist Blaulicht eingeschaltet, das ist nie erlaubt.
    * @key 10011384/p99/abs6/satz2
    * @key 10011384/p99/abs6/lita
    * @key 10011384/p99/abs6/litb
    * @key 10011384/p99/abs6/litc
    * @key 10011384/p99/abs6/litd
    * @key 10011384/p99/abs6/lite
    * @key 10011384/p99/abs6/litf
    * @key 10011384/p99/abs6/litg
    * @key 10011384/p99/abs6/lith
    * @key 10011384/p99/abs6/liti
    * @key 10011384/p99/abs6/litj
    * @key 10011384/p99/abs6/litk
    * @key 10011384/p99/abs6/litl
    * @key 10011384/p99/abs6/litm
    * @key 10011384/p99/abs6/litn
    * @key 10011384/p99/abs6/lito
    * @key 10011384/p99/abs6/litp
    * @key 10011384/p99/abs6/s1 -/
def gelbeWarnleuchte (e : Einsatz) (blaulichtAn : Bool) : Wertung :=
  if blaulichtAn then .nein else
  match e with
  | .anderes => .nein
  | .heerAnhaenger w => w
  | .pannenhilfe b | .schuelertransport b | .gefahrgut b | .vermessung b => Wertung.ofBool b
  | .landwirtschaft breite vorne hinten => Wertung.ofBool (decide (260 < breite) || decide (250 < vorne) || decide (250 < hinten))
  | _ => .ja

/-! ### Sätze -/

/-- Beispiel: nachts auf einer unbeleuchteten Freilandstraße, klare Sicht, niemand in der Nähe. -/
def nachtsFreiland : Lage := ⟨.dunkelheit, .klar, false, true, false, true, none⟩

/-- Beispiel: am Tag bei Sonnenschein in der Stadt. -/
def tagsStadt : Lage := ⟨.tag, .klar, true, false, false, true, none⟩

/-- **Mit Abblendlicht fährt man nach § 99 in jeder Lage richtig.** -/
theorem abblendlicht_immer_richtig (l : Lage) (t e : Bool) : fahrenMit l t e .abblendlicht = .ja := rfl

/-- **Tunnel:** Tagfahrlicht, Begrenzungslicht und Fahren ohne Licht sind dort immer verboten, auch bei Tag. -/
theorem tunnel_immer_abblendlicht (l : Lage) (e : Bool) :
    fahrenMit l true e .tagfahrlicht = .nein ∧ fahrenMit l true e .begrenzungslicht = .nein ∧ fahrenMit l true e .keines = .nein := by
  simp [fahrenMit]

/-- **Motorrad und Moped:** Ohne Licht oder nur mit Begrenzungslicht darf man nie fahren. Bei Tag und klarer Sicht reicht Tagfahrlicht, mit dem Auto sogar kein Licht. -/
theorem motorrad_immer_licht :
    (∀ (l : Lage) (t : Bool), fahrenMit l t true .keines = .nein ∧ fahrenMit l t true .begrenzungslicht = .nein) ∧
    fahrenMit tagsStadt false true .tagfahrlicht = .ja ∧ fahrenMit tagsStadt false false .keines = .ja ∧ fahrenMit tagsStadt false false .begrenzungslicht = .ja := by
  refine ⟨fun l t => by simp [fahrenMit], by decide⟩

/-- **Dämmerung, Dunkelheit, Regen, Schnee, Nebel:** Tagfahrlicht und Begrenzungslicht reichen nicht. -/
theorem tagfahrlicht_reicht_nicht (l : Lage) (t e : Bool) (h : l.zeit ≠ .tag ∨ l.sicht ≠ .klar) :
    fahrenMit l t e .tagfahrlicht = .nein ∧ fahrenMit l t e .begrenzungslicht = .nein ∧ fahrenMit l t e .keines = .nein := by
  rcases h with h | h <;> simp [fahrenMit, h]

/-- **Nebellicht ohne Abblendlicht:** bei behinderter Sicht erlaubt, im Tunnel bei klarer Sicht nicht, in klarer Nacht `offen`. -/
theorem nebellicht_beispiele :
    fahrenMit { nachtsFreiland with sicht := .nebel } false false .nebellicht = .ja ∧ fahrenMit { nachtsFreiland with sicht := .regenOderSchnee } true false .nebellicht = .ja ∧
    fahrenMit nachtsFreiland true false .nebellicht = .nein ∧ fahrenMit nachtsFreiland false false .nebellicht = .offen ∧
    fahrenMit tagsStadt false false .nebellicht = .ja ∧ fahrenMit tagsStadt false true .nebellicht = .offen ∧ fahrenMit { nachtsFreiland with zeit := .daemmerung } false false .nebellicht = .offen ∧
    nebelschlussleuchte .klar = false ∧ nebelschlussleuchte .nebel = true ∧ nebelschlussleuchte .regenOderSchnee = true := by decide

/-- **Fernlicht auf Freilandstraßen bei Dunkelheit:** erlaubt, aber nicht bei Gegenverkehr, guter Straßenbeleuchtung oder im Stehen. -/
theorem fernlicht_freiland :
    fernlicht nachtsFreiland = .ja ∧ fahrenMit { nachtsFreiland with faehrt := false } false false .fernlicht = .ja ∧
    fernlicht { nachtsFreiland with ruecksicht := some .gegenverkehr } = .nein ∧ fernlicht { nachtsFreiland with ruecksicht := some .dichtDahinter } = .nein ∧
    fernlicht { nachtsFreiland with ruecksicht := some .fussgruppe } = .nein ∧ fernlicht { nachtsFreiland with ruecksicht := some .bahnOderSchiff } = .nein ∧
    fernlicht { nachtsFreiland with strasseBeleuchtet := true } = .nein ∧ fernlicht { nachtsFreiland with faehrt := false } = .nein ∧
    fernlicht { nachtsFreiland with zeit := .daemmerung } = .ja ∧ fernlicht { nachtsFreiland with zeit := .daemmerung, ruecksicht := some .gegenverkehr } = .offen := by decide

/-- **Fernlicht im Ortsgebiet:** nur wo mehr als 50 km/h erlaubt sind und die Fahrbahn schlecht beleuchtet ist, nie bei Gegenverkehr. -/
theorem fernlicht_ortsgebiet :
    fernlicht { nachtsFreiland with ortsgebiet := true } = .ja ∧ fernlicht { nachtsFreiland with ortsgebiet := true, ueber50Erlaubt := false } = .nein ∧
    fernlicht { nachtsFreiland with ortsgebiet := true, strasseBeleuchtet := true } = .nein ∧ fernlicht { nachtsFreiland with ortsgebiet := true, faehrt := false } = .nein ∧
    fernlicht { nachtsFreiland with ortsgebiet := true, ruecksicht := some .gegenverkehr } = .nein := by decide

/-- **Fernlicht bei Regen, Schnee und Nebel:** nur bei Tag und nicht bei Nebel. -/
theorem fernlicht_schlechte_sicht :
    fernlicht { tagsStadt with sicht := .regenOderSchnee } = .ja ∧ fernlicht { tagsStadt with sicht := .nebel } = .nein ∧ fernlicht { tagsStadt with sicht := .regenOderSchnee, ruecksicht := some .gegenverkehr } = .offen ∧
    fernlicht { nachtsFreiland with sicht := .regenOderSchnee } = .nein ∧ fernlicht { nachtsFreiland with sicht := .nebel, zeit := .daemmerung } = .nein := by decide

/-- **Lichthupe:** kurzes Blinken ist auch im Ortsgebiet erlaubt, aber nicht, wenn es Entgegenkommende blendet. Langes Blinken geht nur mit der Alarmblinkanlage. -/
theorem lichthupe_grenzen :
    lichthupe tagsStadt .ja = .ja ∧ lichthupe tagsStadt .nein = .nein ∧ lichthupe tagsStadt .offen = .offen ∧ lichthupe { tagsStadt with ruecksicht := some .gegenverkehr } .ja = .nein ∧ lichthupe { tagsStadt with faehrt := false } .ja = .nein ∧
    lichthupe nachtsFreiland .ja = .ja ∧ lichthupe { nachtsFreiland with ruecksicht := some .gegenverkehr } .ja = .nein ∧ lichthupe { nachtsFreiland with strasseBeleuchtet := true } .ja = .offen ∧
    lichthupe { nachtsFreiland with faehrt := false } .ja = .offen ∧ lichthupe { nachtsFreiland with zeit := .tag, ruecksicht := some .gegenverkehr } .ja = .offen ∧ lichthupe { nachtsFreiland with zeit := .tag, faehrt := false } .ja = .ja := by decide

/-- **Gelbes Drehlicht:** privat verboten, bei der Pannenhilfe nur im Stehen, in der Landwirtschaft ab mehr als 2,60 m Breite oder mehr als 2,50 m Überstand. Nie zusammen mit Blaulicht. -/
theorem drehlicht_gelb :
    gelbeWarnleuchte .anderes false = .nein ∧ gelbeWarnleuchte (.pannenhilfe true) false = .ja ∧ gelbeWarnleuchte (.pannenhilfe false) false = .nein ∧
    gelbeWarnleuchte (.landwirtschaft 260 250 250) false = .nein ∧ gelbeWarnleuchte (.landwirtschaft 261 0 0) false = .ja ∧ gelbeWarnleuchte (.landwirtschaft 250 251 0) false = .ja ∧ gelbeWarnleuchte (.landwirtschaft 250 0 251) false = .ja ∧
    gelbeWarnleuchte .abschleppen false = .ja ∧ gelbeWarnleuchte (.heerAnhaenger .offen) false = .offen ∧ gelbeWarnleuchte (.schuelertransport true) false = .ja ∧ gelbeWarnleuchte (.gefahrgut false) false = .nein ∧ gelbeWarnleuchte (.vermessung true) false = .ja ∧
    (∀ e, gelbeWarnleuchte e true = .nein) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, fun e => rfl⟩

/-- **Kleinere Regeln:** Parkleuchten nur im Ortsgebiet und ohne Anhänger; verdeckte Leuchten nur mit Ersatz; Arbeitsscheinwerfer dürfen nicht blenden. -/
theorem licht_kleine_regeln :
    parkleuchtenReichen true true false = true ∧ parkleuchtenReichen false true false = false ∧ parkleuchtenReichen true true true = false ∧ parkleuchtenReichen true false false = false ∧
    verdeckteLeuchte true true = true ∧ verdeckteLeuchte true false = false ∧ verdeckteLeuchte false true = false ∧
    arbeitsscheinwerfer true false = true ∧ arbeitsscheinwerfer true true = false ∧ arbeitsscheinwerfer false false = false := by decide

end AustrianLawLean.KFG.Beleuchtung
