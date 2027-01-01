import AustrianLawLean.AZHG.Auslandszulage
import AustrianLawLean.Grundlagen.Wertung

/-!
# Auslandszulagen- und -hilfeleistungsgesetz: weitere Funktionen, Vorschuss und Entlohnung (§§ 9, 14, 15 AZHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Gesetzesnummer 10001585, abgerufen am 30. Dezember 2026: § 9 `NOR40134221` (seit 29. Dezember 2011),
§ 14 `NOR40017127` (seit 1. April 2001), § 15 `NOR40229866` (seit 29. Januar 2020).

* **§ 9 Abs 2:** Der Funktionszuschlag erhöht sich für die Vorgesetzte oder den Vorgesetzten einer entsandten Einheit, „wenn diese Tätigkeit
  zusätzlich zu einer anderen Tätigkeit gemäß Abs. 1 Z 1 bis 4 ausgeübt wird um zwei Werteinheiten“.
* **§ 9 Abs 4:** „Bei der Ausübung von mehr als einer Funktion gemäß Abs. 1 und 3 gebührt der Funktionszuschlag für die am höchsten
  abzugeltende Funktion.“
* **§ 9 Abs 7:** Für Stellvertreterinnen und Stellvertreter der in Abs 1 Z 1 bis 3, Abs 5 Z 1 und Abs 6 genannten Tätigkeiten „um zwei
  Werteinheiten“ weniger.
* **§ 14:** Auf Verlangen ist bei berücksichtigungswürdigen Gründen oder wenn es die Verhältnisse erfordern ein Vorschuss „bis zu zwei
  Drittel der Zulage zu gewähren. Der Vorschuss ist bei der nächsten Auszahlung durch Abzug hereinzubringen.“
* **§ 15 Abs 3 und 4:** Vertragsentgelt nach Entlohnungsgruppe (v1 bis v4) in Stufe 1, bei Leitungs- oder herausragender Funktion bei
  bedeutenden internationalen Einrichtungen in den Stufen 13, 8 oder 5.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 9 rechnet das Modul wie `AZHG.Auslandszulage` erst ab 1. Juli 2018 (davor `none`). § 14 gilt in dieser Fassung seit 1. April 2001,
§ 15 seit 29. Januar 2020; davor `none`.

## Rechtsprechung

VwGH-Rechtssätze, Stand der Abfrage 31. Dezember 2026.

* VwGH 4. 9. 2012, 2012/12/0024 (ECLI:AT:VWGH:2012:2012120024.X03 und .X04): Die Liste des § 9 Abs 1 (damalige Fassungen) ist abschließend; eine
  Erweiterung um andere Verwendungen durch Analogie kommt nicht in Betracht. Zu §§ 14 und 15 ist nichts verwendet.

## Befunde

* **Die Stellvertretung zählt bei Verbands- und Kompaniekommando zwei Werteinheiten weniger** (`stellvertretung_z1bis3_zwei_weniger`); für die
  Stellvertretung der übrigen Funktionen des Abs 1 regelt der Text nichts.
* **Ein Vorgesetzter allein eines Kontingents ab der Stärke eines großen Verbandes** hat einen höheren Zuschlag als jede Funktion nach Abs 1
  ohne die Erhöhung nach Abs 2 (`kontingent_grossverband_hoechster`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Abs 2 neben Abs 4:** Ist die höchste Funktion keine der Ziffern 1 bis 4 des Abs 1, ist offen, ob die zwei Werteinheiten neben ihr
  gebühren (Ergebnis als Spanne).
* **Beobachtertätigkeit (Abs 5) neben anderen Funktionen:** nicht geregelt (`none`).
* **Stellvertretung anderer Funktionen:** Ob sie den vollen oder keinen Zuschlag bringt, sagt Abs 7 nicht (`none`).

## Nicht modelliert

* § 9 Abs 1 allein und Abs 8 (`AZHG.Auslandszulage`); die Werteinheit in Cent (ebenda).
* § 15 Abs 1, 2, 5, 6 (Dienstvertrag, Zusammenhang mit anderen Gesetzen) und Abs 7 Z 1, 3 und 4.
* § 15a (Zuständigkeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 Abs 2 bis 7, 14, 15 Abs 3, 4 und 7 Z 2 AZHG | `stellvertretung_z1bis3_zwei_weniger`, `kontingent_grossverband_hoechster`, `vorschuss_hoechstens_zwei_drittel`

namespace AustrianLawLean.AZHG.Funktionserhoehung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AZHG.Auslandszulage (Funktion funktionWE Anspruchsart funktionszuschlagWE)

/-! ## § 9: weitere Funktionen -/

/-- § 9 Abs 3: Stabs- und Fachfunktionen. -/
inductive Stabsfunktion where
  | chefDesStabes
  | fachexpertin
  | leitendeOffizierin
  | fachoffizierin
  deriving DecidableEq, Repr

/-- § 9 Abs 3 in Werteinheiten.
@key 10001585/p9/abs3/satz1
@key 10001585/p9/abs3/z1
@key 10001585/p9/abs3/z2
@key 10001585/p9/abs3/z3
@key 10001585/p9/abs3/z4 -/
def stabWE : Stabsfunktion → Nat
  | .chefDesStabes => 6
  | .fachexpertin => 6
  | .leitendeOffizierin => 4
  | .fachoffizierin => 3

/-- Größe eines Kontingents (§ 9 Abs 6). -/
inductive Kontingent where
  | grossVerband
  | kleinVerband
  | kompanie
  | zug
  deriving DecidableEq, Repr

/-- § 9 Abs 6: ausschließlich Vorgesetzte eines Kontingents.
@key 10001585/p9/abs6/satz1
@key 10001585/p9/abs6/z1
@key 10001585/p9/abs6/z2
@key 10001585/p9/abs6/z3
@key 10001585/p9/abs6/z4 -/
def kontingentWE : Kontingent → Nat
  | .grossVerband => 12
  | .kleinVerband => 10
  | .kompanie => 8
  | .zug => 6

/-- § 9 Abs 5: Beobachtertätigkeit bei einer eigenständigen Mission (`true`: Sektorkommandant).
@key 10001585/p9/abs5/satz1
@key 10001585/p9/abs5/z1
@key 10001585/p9/abs5/z2 -/
def beobachterWE (sektor : Bool) : Nat := if sektor then 4 else 2

/-- § 9 Abs 7: Zählt die Funktion nach Abs 1 zu den Z 1 bis 3 (Kommando großer oder kleiner Verband, Kompanie)? -/
def abs1Z1bis3 : Funktion → Bool
  | .grossVerband => true
  | .kleinVerband => true
  | .kompanie => true
  | _ => false

/-- § 9 Abs 2: Zählt die Funktion nach Abs 1 zu den Z 1 bis 4? -/
def abs1Z1bis4 : Funktion → Bool
  | .zug => true
  | f => abs1Z1bis3 f

/-- § 9 Abs 7: Werteinheiten einer Funktion nach Abs 1, als Stellvertretung bei Z 1 bis 3 um zwei weniger. Für die Stellvertretung der
anderen Funktionen regelt der Text nichts; `werteinheitenRoh` antwortet dann `none`, und der Wert dieser Funktion hat dort keine
Bedeutung.
@key 10001585/p9/abs7 -/
def abs1WE (f : Funktion) (stellvertretung : Bool) : Nat :=
  if stellvertretung && abs1Z1bis3 f then funktionWE f - 2 else funktionWE f

/-- Eingabe: die ausgeübten Funktionen. Vorausgesetzt ist jeweils eine dauernde Tätigkeit (§ 9 Abs 1 bis 3); nur solche sind einzutragen. -/
structure Taetigkeit where
  /-- Funktionen nach Abs 1 mit der Angabe, ob sie nur vertretungsweise ausgeübt werden. -/
  abs1 : List (Funktion × Bool)
  /-- Funktionen nach Abs 3. -/
  abs3 : List Stabsfunktion
  /-- Abs 5: Beobachtertätigkeit (`true`: Sektorkommandant) und ob vertretungsweise. -/
  beobachter : Option (Bool × Bool)
  /-- Abs 6: Vorgesetzte eines Kontingents (Größe) und ob vertretungsweise. -/
  kontingent : Option (Kontingent × Bool)
  /-- Abs 2: Vorgesetzte oder Vorgesetzter einer entsandten Einheit. -/
  vorgesetzteEinheit : Bool
  deriving Repr

/-- Spanne von Werteinheiten: wo der Text eindeutig ist, sind beide gleich. -/
structure Spanne where
  unten : Nat
  oben : Nat
  deriving DecidableEq, Repr

/-- § 9 Abs 2 bis 7 in ganzen Werteinheiten (ohne die Halbierung des Abs 8). `none`: Der Text regelt die Verbindung nicht (Beobachtertätigkeit
neben anderen Funktionen, gar keine Funktion, oder die
Stellvertretung einer Funktion, die Abs 7 nicht nennt, auch neben einer höheren Funktion, also vorsichtig). Ein Kontingent neben Funktionen nach Abs 1 oder 3 zählt nicht: Abs 6 gilt nur für
den, der „ausschließlich“ diese Tätigkeit wahrnimmt.
@key 10001585/p9/abs2
@key 10001585/p9/abs4 -/
def werteinheitenRoh (t : Taetigkeit) : Option Spanne :=
  let werte := t.abs1.map (fun p => abs1WE p.1 p.2) ++ t.abs3.map stabWE
  if t.abs1.any (fun p => p.2 && !abs1Z1bis3 p.1) then none
  else match werte, t.beobachter, t.kontingent with
  | [], some (sektor, stv), none =>
    if stv && !sektor then none
    else
      let w := beobachterWE sektor - (if stv then 2 else 0)
      some ⟨w, w⟩
  | [], none, some (k, stv) =>
    let w := kontingentWE k - (if stv then 2 else 0)
    some ⟨w, w⟩
  | [], _, _ => none
  | x :: xs, none, _ =>
    let hoechste := xs.foldl max x
    let z14 := t.abs1.any (fun p => abs1Z1bis4 p.1)
    let hoechsteZ14 := t.abs1.any (fun p => abs1Z1bis4 p.1 && decide (abs1WE p.1 p.2 = hoechste))
    if t.vorgesetzteEinheit && z14 then
      some (if hoechsteZ14 then ⟨hoechste + 2, hoechste + 2⟩ else ⟨hoechste, hoechste + 2⟩)
    else some ⟨hoechste, hoechste⟩
  | _ :: _, _, _ => none

/-- § 9 Abs 8 auf die Spanne: bei Z 3 und 4 halb; bei der inländischen Vorbereitung (§ 2 Abs 2 Z 2) gibt es keine Zuschläge. Vor dem 1. Juli 2018: `none`.
@key 10001585/p9/abs8 -/
def funktionszuschlag (stichtag : Datum) (a : Anspruchsart) (t : Taetigkeit) : Option (Rat × Rat) :=
  if Datum.lt stichtag ⟨2018, 7, 1⟩ then none
  else (werteinheitenRoh t).map fun s =>
    match a with
    | .inlandsVorbereitung => (0, 0)
    | .sonstigeVorbereitung => ((s.unten : Rat) / 2, (s.oben : Rat) / 2)
    | .uebung => ((s.unten : Rat) / 2, (s.oben : Rat) / 2)
    | _ => ((s.unten : Rat), (s.oben : Rat))

/-! ## § 14: Vorschuss -/

/-- § 14: Ist ein Vorschuss in der Höhe `betrag` (Cent) auf die monatliche Auslandszulage `zulage` zu gewähren? Voraussetzungen: auf Verlangen,
berücksichtigungswürdige Gründe oder die Verhältnisse, höchstens zwei Drittel. Vor dem 1. April 2001: `none`.
@key 10001585/p14/t1/satz1 -/
def vorschuss (stichtag : Datum) (zulage betrag : Nat) (verlangt : Bool) (gruende verhaeltnisse : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2001, 4, 1⟩ then none
  else if !verlangt then some .nein
  else if decide (2 * zulage < 3 * betrag) then some .nein
  else some (gruende.oder verhaeltnisse)

/-- § 14 Satz 2: Die nächste Auszahlung wird um den Vorschuss gekürzt. `none`, wenn der Vorschuss die Auszahlung übersteigt (dazu sagt der
Text nichts).
@key 10001585/p14/t1/satz2 -/
def naechsteAuszahlung (zulage vorschussBetrag : Nat) : Option Nat :=
  if vorschussBetrag ≤ zulage then some (zulage - vorschussBetrag) else none

/-! ## § 15: Entlohnung beim Dienstverhältnis aus Anlass der Entsendung -/

inductive Dienst where
  | hoeher
  | gehoben
  | fach
  | hilfs
  deriving DecidableEq, Repr

/-- § 15 Abs 3: Entlohnungsgruppe 1 bis 4 (v1 bis v4).
@key 10001585/p15/abs3/satz1
@key 10001585/p15/abs3/s1
@key 10001585/p15/abs3/z1
@key 10001585/p15/abs3/z2
@key 10001585/p15/abs3/z3
@key 10001585/p15/abs3/z4
@nicht-modelliert 10001585/p15/abs1: Die Pflicht zum befristeten Dienstvertrag richtet sich nach dem Vertragsbedienstetengesetz 1948; das
Modul rechnet nur die Einstufung für diesen Vertrag.
@nicht-modelliert 10001585/p15/abs2: Schließt eine Bestimmung des Vertragsbedienstetengesetzes 1948 aus, das nicht modelliert ist.
@nicht-modelliert 10001585/p15/abs5: Die Auslandszulage daneben richtet sich nach `AZHG.Auslandszulage`; die Summe wird nicht gebildet.
@nicht-modelliert 10001585/p15/abs6: Verweis auf das Arbeitsplatz-Sicherungsgesetz 1991, das nicht modelliert ist. -/
def entlohnungsgruppe : Dienst → Nat
  | .hoeher => 1
  | .gehoben => 2
  | .fach => 3
  | .hilfs => 4

/-- Funktion nach § 15 Abs 4 bei einer Einrichtung im Ausland. -/
inductive Auslandsfunktion where
  | keine
  | leitung
  | stellvertretendeLeitung
  | herausragend
  deriving DecidableEq, Repr

/-- § 15 Abs 3 und 4: Entlohnungsstufe. `bedeutend`: Ist die Einrichtung eine bedeutende internationale oder zwischenstaatliche? Offen bei
offener Wertung; vor dem 29. Januar 2020 `none`.
@key 10001585/p15/abs4/satz1
@key 10001585/p15/abs4/s1
@key 10001585/p15/abs4/z1
@key 10001585/p15/abs4/z2
@key 10001585/p15/abs4/z3 -/
def entlohnungsstufe (stichtag : Datum) (f : Auslandsfunktion) (bedeutend : Wertung) : Option Nat :=
  if Datum.lt stichtag ⟨2020, 1, 29⟩ then none
  else
    let leitend : Option Nat := match f with
      | .keine => none
      | .leitung => some 13
      | .stellvertretendeLeitung => some 8
      | .herausragend => some 5
    match leitend with
    | none => some 1
    | some s => match bedeutend with
      | .ja => some s
      | .nein => some 1
      | .offen => none

/-- Dienstgrad nach § 15 Abs 7 Z 2 (militärische Verwendung). -/
inductive Dienstgrad where
  | rekrutBisZugsfuehrer
  | wachtmeister
  | stabswachtmeisterBisVizeleutnant
  | leutnantBisHauptmann
  | majorBisGeneral
  deriving DecidableEq, Repr

/-- Verwendungsgruppe nach § 15 Abs 7 Z 2. -/
inductive Verwendungsgruppe where
  | mZCh
  | mBUO
  | mBO2
  | mBO1
  deriving DecidableEq, Repr

/-- § 15 Abs 7 Z 2: Verwendungsgruppe und Gehaltsstufe. Vor dem 29. Januar 2020 `none`.
@key 10001585/p15/abs7/z2/satz1
@key 10001585/p15/abs7/z2/s1
@key 10001585/p15/abs7/z2/lita
@key 10001585/p15/abs7/z2/litb
@key 10001585/p15/abs7/z2/litc
@key 10001585/p15/abs7/z2/litd
@key 10001585/p15/abs7/z2/lite
@nicht-modelliert 10001585/p15/abs7/satz1: Ob die Abs 1 bis 6 auf diese Personen angewendet werden, steht im Ermessen („können“).
@nicht-modelliert 10001585/p15/abs7/z1: Karenzurlaub aus einem anderen Dienstverhältnis; Dienstrecht außerhalb dieses Moduls.
@nicht-modelliert 10001585/p15/abs7/z3: Ersetzt den Anlass der Entsendung; der Anlass ist hier keine Eingabe.
@nicht-modelliert 10001585/p15/abs7/z4: Verweis auf § 3 Abs 2 bis 4 AuslEG 2001, das nicht modelliert ist. -/
def militaerEinstufung (stichtag : Datum) (g : Dienstgrad) : Option (Verwendungsgruppe × Nat) :=
  if Datum.lt stichtag ⟨2020, 1, 29⟩ then none
  else some <| match g with
    | .rekrutBisZugsfuehrer => (.mZCh, 10)
    | .wachtmeister => (.mBUO, 6)
    | .stabswachtmeisterBisVizeleutnant => (.mBUO, 10)
    | .leutnantBisHauptmann => (.mBO2, 8)
    | .majorBisGeneral => (.mBO1, 8)

/-! ## Sätze -/

/-- Bei den Funktionen der Z 1 bis 3 mindert die Stellvertretung um genau zwei Werteinheiten. -/
theorem stellvertretung_z1bis3_zwei_weniger (f : Funktion) (h : abs1Z1bis3 f = true) : abs1WE f true + 2 = abs1WE f false := by
  cases f <;> first | rfl | simp [abs1Z1bis3] at h

/-- Ohne die Erhöhung nach Abs 2: Keine Funktion nach Abs 1 erreicht den Zuschlag für ein Kontingent ab der Stärke eines großen Verbandes. -/
theorem kontingent_grossverband_hoechster (f : Funktion) (s : Bool) : abs1WE f s < kontingentWE .grossVerband := by
  cases f <;> cases s <;> decide

/-- Wird ein Vorschuss zugesprochen, übersteigt er nie zwei Drittel der Zulage. -/
theorem vorschuss_hoechstens_zwei_drittel (d : Datum) (z b : Nat) (v : Bool) (g h : Wertung)
    (hja : vorschuss d z b v g h = some .ja) : 3 * b ≤ 2 * z := by
  unfold vorschuss at hja
  split at hja
  · simp at hja
  split at hja
  · simp at hja
  split at hja
  · simp at hja
  · rename_i hn
    have := of_decide_eq_false (Bool.not_eq_true _ ▸ hn)
    omega

/-! ## Beispiele -/

/-- Muster: keine Funktion. -/
def musterTaetigkeit : Taetigkeit :=
  { abs1 := [], abs3 := [], beobachter := none, kontingent := none, vorgesetzteEinheit := false }

example : stabWE .chefDesStabes = 6 ∧ stabWE .fachexpertin = 6 ∧ stabWE .leitendeOffizierin = 4 ∧ stabWE .fachoffizierin = 3 := by decide
example : kontingentWE .grossVerband = 12 ∧ kontingentWE .kleinVerband = 10 ∧ kontingentWE .kompanie = 8 ∧ kontingentWE .zug = 6 := by decide
example : werteinheitenRoh { musterTaetigkeit with abs1 := [(.zug, true)] } = none ∧
    werteinheitenRoh { musterTaetigkeit with abs1 := [(.zug, false)], kontingent := some (.grossVerband, false) } = some ⟨4, 4⟩ := by decide
example : abs1WE .kompanie true = 4 ∧ abs1WE .kompanie false = 6 ∧ abs1WE .zug true = 4 := by decide
example : werteinheitenRoh musterTaetigkeit = none := by decide
-- Abs 4: höchste Funktion zählt; Abs 2: plus zwei.
example : werteinheitenRoh { musterTaetigkeit with abs1 := [(.zug, false), (.gruppe, false)] } = some ⟨4, 4⟩ ∧
    werteinheitenRoh { musterTaetigkeit with abs1 := [(.zug, false)], vorgesetzteEinheit := true } = some ⟨6, 6⟩ ∧
    werteinheitenRoh { musterTaetigkeit with abs1 := [(.gruppe, false)], vorgesetzteEinheit := true } = some ⟨2, 2⟩ ∧
    werteinheitenRoh { musterTaetigkeit with abs1 := [(.zug, false)], abs3 := [.chefDesStabes] } = some ⟨6, 6⟩ ∧
    werteinheitenRoh { musterTaetigkeit with abs1 := [(.zug, false)], abs3 := [.chefDesStabes], vorgesetzteEinheit := true } = some ⟨6, 8⟩ := by
  decide
example : werteinheitenRoh { musterTaetigkeit with beobachter := some (true, false) } = some ⟨4, 4⟩ ∧
    werteinheitenRoh { musterTaetigkeit with beobachter := some (true, true) } = some ⟨2, 2⟩ ∧
    werteinheitenRoh { musterTaetigkeit with beobachter := some (false, true) } = none ∧
    werteinheitenRoh { musterTaetigkeit with kontingent := some (.kompanie, true) } = some ⟨6, 6⟩ ∧
    werteinheitenRoh { musterTaetigkeit with abs3 := [.fachoffizierin], beobachter := some (false, false) } = none ∧
    werteinheitenRoh { musterTaetigkeit with beobachter := some (false, false), kontingent := some (.zug, false) } = none := by decide
example : funktionszuschlag ⟨2024, 1, 1⟩ .einsatz { musterTaetigkeit with abs1 := [(.kompanie, false)] } = some (6, 6) ∧
    funktionszuschlag ⟨2024, 1, 1⟩ .uebung { musterTaetigkeit with abs1 := [(.kompanie, false)] } = some (3, 3) ∧
    funktionszuschlag ⟨2024, 1, 1⟩ .sonstigeVorbereitung { musterTaetigkeit with abs1 := [(.halbzug, false)] } = some (3 / 2, 3 / 2) ∧
    funktionszuschlag ⟨2018, 6, 30⟩ .einsatz { musterTaetigkeit with abs1 := [(.zug, false)] } = none := by decide +kernel
example : funktionszuschlag ⟨2024, 1, 1⟩ .inlandsVorbereitung { musterTaetigkeit with abs1 := [(.kompanie, false)] } = some (0, 0) := by
  decide +kernel
example : vorschuss ⟨2024, 1, 1⟩ 300000 200000 true .ja .nein = some .ja ∧
    vorschuss ⟨2024, 1, 1⟩ 300000 200001 true .ja .ja = some .nein ∧
    vorschuss ⟨2024, 1, 1⟩ 300000 100 false .ja .ja = some .nein ∧
    vorschuss ⟨2024, 1, 1⟩ 300000 100 true .nein .offen = some .offen ∧
    vorschuss ⟨2024, 1, 1⟩ 300000 100 true .nein .nein = some .nein ∧
    vorschuss ⟨2001, 3, 31⟩ 300000 100 true .ja .ja = none := by decide +kernel
example : naechsteAuszahlung 300000 200000 = some 100000 ∧ naechsteAuszahlung 100 101 = none := by decide
example : entlohnungsgruppe .hoeher = 1 ∧ entlohnungsgruppe .gehoben = 2 ∧ entlohnungsgruppe .fach = 3 ∧ entlohnungsgruppe .hilfs = 4 := by decide
example : entlohnungsstufe ⟨2024, 1, 1⟩ .leitung .ja = some 13 ∧ entlohnungsstufe ⟨2024, 1, 1⟩ .stellvertretendeLeitung .ja = some 8 ∧
    entlohnungsstufe ⟨2024, 1, 1⟩ .herausragend .ja = some 5 ∧ entlohnungsstufe ⟨2024, 1, 1⟩ .leitung .nein = some 1 ∧
    entlohnungsstufe ⟨2024, 1, 1⟩ .leitung .offen = none ∧ entlohnungsstufe ⟨2024, 1, 1⟩ .keine .offen = some 1 ∧
    entlohnungsstufe ⟨2020, 1, 28⟩ .keine .ja = none := by decide +kernel
example : militaerEinstufung ⟨2024, 1, 1⟩ .rekrutBisZugsfuehrer = some (.mZCh, 10) ∧ militaerEinstufung ⟨2024, 1, 1⟩ .wachtmeister = some (.mBUO, 6) ∧
    militaerEinstufung ⟨2024, 1, 1⟩ .stabswachtmeisterBisVizeleutnant = some (.mBUO, 10) ∧
    militaerEinstufung ⟨2024, 1, 1⟩ .leutnantBisHauptmann = some (.mBO2, 8) ∧
    militaerEinstufung ⟨2024, 1, 1⟩ .majorBisGeneral = some (.mBO1, 8) ∧
    militaerEinstufung ⟨2020, 1, 28⟩ .majorBisGeneral = none := by decide +kernel
example : abs1WE .grossVerband true + 2 = abs1WE .grossVerband false := stellvertretung_z1bis3_zwei_weniger _ rfl
example : abs1WE .grossVerband false < kontingentWE .grossVerband := kontingent_grossverband_hoechster _ _
example : 3 * 200000 ≤ 2 * 300000 :=
  vorschuss_hoechstens_zwei_drittel ⟨2024, 1, 1⟩ 300000 200000 true .ja .nein (by decide +kernel)

end AustrianLawLean.AZHG.Funktionserhoehung
