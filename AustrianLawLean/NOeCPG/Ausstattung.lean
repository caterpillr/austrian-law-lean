import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Campingplatzgesetz 1999: Zufahrt, Sanitäranlagen, Abwasser, Beleuchtung, Brandschutz, Erste Hilfe und Hinweistafeln (§§ 5 bis 9 NÖ CPG)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 14. Dezember 2026, CC BY 4.0. NÖ Campingplatzgesetz 1999 (Gesetzesnummer `20000657`), § 5 (`LNO40005915`), § 6 (`LNO40005916`), § 7
(`LNO40005917`), § 8 (`LNO40005918`), § 9 (`LNO40005919`), alle seit 1. Jänner 2015.

## Geltungsbeginn

Die §§ 5 bis 9 gelten in der gelesenen Fassung seit 1. Jänner 2015; die Funktionen ohne Stichtag beschreiben diese Fassung. Für
bestehende Plätze aus der Zeit vor dem Gesetz gilt § 12 Abs 1 (`NOeCPG.Strafen.anpassungspflichtig`).

Zitat:
* **§ 6 Abs 2 NÖ CPG (Aufzählung im RIS):** „Auf einem Campingplatz muß für je angefangene - 8 Standplätze - ein Waschbecken - ein Klosett - 20 Standplätze eine Dusche - 30 Standplätze - ein Geschirrspülbecken - ein Wäschespülbecken oder eine Waschmaschine vorgesehen sein.“ Die Gliederung mit Gedankenstrichen gibt das RIS so wieder; die Mengen 8, 20 und 30 stehen je vor ihrer Einrichtung.

* **§ 6 Abs 4 NÖ CPG:** „Kein Standplatz darf mehr als 200 m von Anlagen nach Abs. 2 und einer Trinkwasserzapfstelle entfernt sein.“

Der Wortlaut ist in der Gliederung des RIS als Aufzählung mit drei Mengenangaben gefasst (8, 20, 30 Standplätze). Das Modell liest „je angefangene“ als Aufrunden auf die nächste volle Gruppe (Lesart, die Gruppe mit den Angaben 8, 20 und 30 Standplätze gilt je für jede angefangene Gruppe).

* **§ 6 Abs 3 NÖ CPG:** „Ein Klosett muß behindertengerecht (Benutzung durch Rollstuhlfahrer) eingerichtet sein. Die Klosette und
  Duschen sind je zur Hälfte für Männer und Frauen getrennt anzuordnen. Bei der erforderlichen Anzahl der Klosette für Männer darf die
  Hälfte durch Pißstände ersetzt werden.“
* **§ 8 Abs 1 NÖ CPG:** „Zu den an einen Campingplatz angrenzenden Grundstücken ist ein ausreichend breiter Brandschutzstreifen
  freizuhalten, wenn dies im Interesse des Brandschutzes erforderlich ist.“
* **§ 9 Abs 1 NÖ CPG:** „Jeder Campingplatz muß mit geeigneten Einrichtungen zur Leistung von Erster Hilfe ausgestattet sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 6 Abs 2 NÖ CPG gefunden (siehe `NOeCPG.Errichtung`, Abschnitt Rechtsprechung, zur Suche).

## Befunde

* **Die Grenzen sind scharf (`achter_grenzen`, `zwanzig_grenzen`, `dreissig_grenzen`):** Bei 8 Standplätzen genügt ein Waschbecken und ein Klosett, bei 9 braucht es das zweite; bei 20 genügt eine Dusche, bei 21 die zweite; bei 30 genügt ein Geschirrspülbecken, bei 31 das zweite.
* **Aufrunden ist genau richtig (`achter_genuegt`, `achter_knapp`, `zwanzig_genuegt`, `dreissig_genuegt`):** Die Anzahl deckt jede Zahl von Standplätzen für alle drei Gruppen, und für Waschbecken und Klosette (achter-Gruppe) ist ein Gerät weniger für mehr als null Standplätze zu wenig (`achter_knapp`, für `n ≥ 1`).
* **Mehr Standplätze verlangen nie weniger Waschbecken und Klosette (`achter_monoton`):** Die Anzahl ist in der Standplatzzahl monoton (für die achter-Gruppe bewiesen).

**Annahmen (Lesarten):** (1) „je angefangene“ = Aufrunden (`(n + 7) / 8` usw.). (2) Die Gruppen von 8, 20 und 30 gelten für die genannten Einrichtungen, die Warm- und Kaltwasserpflicht (§ 6 Abs 2 letzter Satz) ist nicht modelliert. (3) Der Abstand von 200 m (§ 6 Abs 4) ist eine Zahl in Metern; die Messart ist nicht modelliert.

## Nicht modelliert

Die Trinkwassermenge (§ 6 Abs 1) und die Warm- und Kaltwasserpflicht (§ 6 Abs 2 letzter Satz) sind nur Tatfragen; die Angaben der
Hinweistafel stehen als Liste der Punkte, ohne Prüfung ihrer Richtigkeit. Die Trennung der Duschen nach Geschlechtern (§ 6 Abs 3)
ist nicht modelliert.

## Weitere Befunde

* **Ungerade Zahl (`trennung_ungerade`):** Bei drei Klosetts kann nicht „je zur Hälfte“ geteilt werden; das Modell lässt jede
  Aufteilung in zwei und eines offen.
* **Pissstände (`pissstand_haelfte`):** Von den vier Männerklosetts bei acht dürfen zwei Pissstände sein, drei nicht.
* **Abwasser (`abwasser_faelle`):** Gibt es einen Kanalanschluss, ist er zu nutzen; die Senkgrube kommt nur in Betracht, wenn die
  Kläranlage wirtschaftlich nicht zumutbar ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 9 NÖ CPG | `achter_grenzen`, `achter_knapp`, `wasser_weg_grenze`, `trennung_ungerade`, `pissstand_haelfte`, `abwasser_faelle`

namespace AustrianLawLean.NOeCPG.Ausstattung

/-! ## Anzahl je angefangene Gruppe -/

/-- § 6 Abs 2 (Lesart: je angefangene 8 Standplätze): Anzahl der Waschbecken bzw. Klosette. -/
def achterGruppe (standplaetze : Nat) : Nat :=
  (standplaetze + 7) / 8

/-- § 6 Abs 2: eine Dusche je angefangene 20 Standplätze. -/
def zwanzigerGruppe (standplaetze : Nat) : Nat :=
  (standplaetze + 19) / 20

/-- § 6 Abs 2: je angefangene 30 Standplätze ein Geschirrspülbecken und dazu ein Wäschespülbecken oder eine Waschmaschine. -/
def dreissigerGruppe (standplaetze : Nat) : Nat :=
  (standplaetze + 29) / 30

/-! ## Grenzen -/

theorem achter_grenzen : achterGruppe 8 = 1 ∧ achterGruppe 9 = 2 := by
  decide

theorem zwanzig_grenzen : zwanzigerGruppe 20 = 1 ∧ zwanzigerGruppe 21 = 2 := by
  decide

theorem dreissig_grenzen : dreissigerGruppe 30 = 1 ∧ dreissigerGruppe 31 = 2 := by
  decide

/-! ## Allgemeine Aussagen (für alle Standplatzzahlen) -/

/-- Die Anzahl deckt alle Standplätze ab: acht je Einrichtung und Gruppe reichen für `n` Standplätze. -/
theorem achter_genuegt (n : Nat) : n ≤ 8 * achterGruppe n := by
  unfold achterGruppe
  omega

/-- Die Anzahl ist knapp: ein Waschbecken weniger deckte nicht mehr alle Standplätze (für `n ≥ 1`). -/
theorem achter_knapp (n : Nat) (h : 0 < n) : 8 * (achterGruppe n - 1) < n := by
  unfold achterGruppe
  omega

/-- Mehr Standplätze verlangen nie weniger Waschbecken und Klosette. -/
theorem achter_monoton (a b : Nat) (h : a ≤ b) : achterGruppe a ≤ achterGruppe b := by
  unfold achterGruppe
  omega

/-- Die Dusch-Anzahl deckt alle Standplätze ab (zwanzig je Dusche). -/
theorem zwanzig_genuegt (n : Nat) : n ≤ 20 * zwanzigerGruppe n := by
  unfold zwanzigerGruppe
  omega

/-- Die Geschirr- und Wäsche-Anzahl deckt alle Standplätze ab (dreißig je Gerät). -/
theorem dreissig_genuegt (n : Nat) : n ≤ 30 * dreissigerGruppe n := by
  unfold dreissigerGruppe
  omega

/-- Gruppe ohne Standplatz verlangt nichts, mit einem Standplatz genau eine Einrichtung. -/
theorem gruppen_null_eins :
    achterGruppe 0 = 0 ∧ achterGruppe 1 = 1 ∧ zwanzigerGruppe 0 = 0 ∧ zwanzigerGruppe 1 = 1 ∧
      dreissigerGruppe 0 = 0 ∧ dreissigerGruppe 1 = 1 := by
  decide

/-- Beispiel: Ein Campingplatz mit 45 Standplätzen braucht sechs Waschbecken und Klosette, drei Duschen und zwei Geschirrspülbecken. -/
theorem beispiel_45 :
    achterGruppe 45 = 6 ∧ zwanzigerGruppe 45 = 3 ∧ dreissigerGruppe 45 = 2 := by
  decide

/-- Beispiel: Bei 12 Standplätzen genügen zwei Waschbecken und Klosette, eine Dusche und ein Geschirrspülbecken. -/
theorem beispiel_12 :
    achterGruppe 12 = 2 ∧ zwanzigerGruppe 12 = 1 ∧ dreissigerGruppe 12 = 1 := by
  decide

/-! ## Abstand zu Sanitäranlagen (§ 6 Abs 4) -/

/-- § 6 Abs 4: Kein Standplatz darf mehr als 200 m von den Anlagen nach Abs 2 und einer Trinkwasserzapfstelle entfernt sein (Lesart: Entfernung in Metern). -/
def wasserWegGenuegt (meter : Nat) : Bool :=
  decide (meter ≤ 200)

theorem wasser_weg_grenze :
    wasserWegGenuegt 200 = true ∧ wasserWegGenuegt 201 = false := by
  decide

/-! ## Die allgemeinen Sätze an Zahlen -/

/-- 45 Standplätze: sechs Waschbecken decken 48 Standplätze, fünf deckten nur 40 (`achter_genuegt`, `achter_knapp`); 50 Standplätze verlangen nicht weniger (`achter_monoton`); drei Duschen decken 60, zwei Geschirrspülbecken 60 (`zwanzig_genuegt`, `dreissig_genuegt`). -/
example : 45 ≤ 8 * achterGruppe 45 ∧ 8 * (achterGruppe 45 - 1) < 45 ∧ achterGruppe 45 ≤ achterGruppe 50 ∧
    45 ≤ 20 * zwanzigerGruppe 45 ∧ 45 ≤ 30 * dreissigerGruppe 45 :=
  ⟨achter_genuegt 45, achter_knapp 45 (by decide), achter_monoton 45 50 (by decide),
    zwanzig_genuegt 45, dreissig_genuegt 45⟩

/-! ## Zufahrt (§ 5 Abs 1 und 2) -/

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 5 Abs 1 und 2: Anschluss an eine öffentliche Verkehrsfläche, Zufahrt für Einsatzfahrzeuge und Verkehrssicherheit,
    Standplätze mit gewährleisteter Zufahrt, Abtransport und Sicherheit. -/
structure Verkehr where
  /-- Anschluss an eine öffentliche Verkehrsfläche. -/
  anschluss : Bool
  /-- Zufahrt von Einsatzfahrzeugen benutzbar. -/
  einsatzfahrzeuge : Wertung := .offen
  /-- Sicherheit und Flüssigkeit des Verkehrs auf den öffentlichen Flächen. -/
  verkehrssicher : Wertung := .offen
  /-- Standplätze so angelegt, dass Zufahrt, Abtransport und Sicherheit gewährleistet sind. -/
  standplaetzeSicher : Wertung := .offen

/-- § 5 Abs 1 und 2: Ist die Verkehrserschließung erfüllt? -/
def erschliessung (v : Verkehr) : Wertung :=
  (Wertung.ofBool v.anschluss).und <| v.einsatzfahrzeuge.und <| v.verkehrssicher.und v.standplaetzeSicher

theorem erschliessung_faelle :
    erschliessung { anschluss := true, einsatzfahrzeuge := .ja, verkehrssicher := .ja, standplaetzeSicher := .ja } = .ja ∧
      erschliessung { anschluss := false, einsatzfahrzeuge := .ja, verkehrssicher := .ja, standplaetzeSicher := .ja } = .nein ∧
      erschliessung { anschluss := true, einsatzfahrzeuge := .nein, verkehrssicher := .ja, standplaetzeSicher := .ja } = .nein ∧
      erschliessung { anschluss := true, einsatzfahrzeuge := .ja, verkehrssicher := .nein, standplaetzeSicher := .ja } = .nein ∧
      erschliessung { anschluss := true, einsatzfahrzeuge := .ja, verkehrssicher := .ja, standplaetzeSicher := .nein } = .nein ∧
      erschliessung { anschluss := true } = .offen := by
  decide

/-! ## Klosette: Trennung und Pissstände (§ 6 Abs 3) -/

/-- § 6 Abs 3: Klosette für Männer und Frauen und Pissstände. Die Pissstände ersetzen höchstens die Hälfte der für Männer
    erforderlichen Klosette; „je zur Hälfte“ gibt bei ungerader Gesamtzahl keine feste Zahl (`offen`). -/
def trennungGenuegt (standplaetze maenner frauen pissstaende : Nat) (einBehindertengerecht : Bool) : Wertung :=
  let soll := achterGruppe standplaetze
  if soll = 0 then .ja
  else if einBehindertengerecht = false then .nein
  else if maenner + min pissstaende ((soll + 1) / 4) + frauen < soll then .nein
  else if soll % 2 = 0 then
    Wertung.ofBool (decide (soll / 2 ≤ maenner + min pissstaende (soll / 4)) && decide (soll / 2 ≤ frauen))
  else if decide ((soll + 1) / 2 ≤ maenner + min pissstaende ((soll + 1) / 4)) && decide ((soll + 1) / 2 ≤ frauen) then .ja
  else if decide (soll / 2 ≤ maenner + min pissstaende (soll / 4)) && decide (soll / 2 ≤ frauen) then .offen
  else .nein

/-- Bei 64 Standplätzen (acht Klosette): zwei der vier Männerklosette dürfen Pissstände sein, mehr zählen nicht. -/
theorem pissstand_haelfte :
    trennungGenuegt 64 4 4 0 true = .ja ∧ trennungGenuegt 64 2 4 2 true = .ja ∧ trennungGenuegt 64 1 4 3 true = .nein ∧
      trennungGenuegt 64 4 3 1 true = .nein ∧ trennungGenuegt 64 4 4 0 false = .nein := by
  decide

/-- Bei 24 Standplätzen (drei Klosette): zwei je Geschlecht genügt sicher, zwei und eines bleiben offen. -/
theorem trennung_ungerade :
    trennungGenuegt 24 2 2 0 true = .ja ∧ trennungGenuegt 24 2 1 0 true = .offen ∧ trennungGenuegt 24 1 2 0 true = .offen ∧
      trennungGenuegt 24 3 0 0 true = .nein ∧ trennungGenuegt 24 1 1 0 true = .nein ∧
      trennungGenuegt 8 0 0 1 true = .nein := by
  decide

/-! ## Abwasser (§ 6 Abs 5) -/

/-- Die Entsorgungswege. -/
inductive Abwasserweg where
  /-- in den öffentlichen Kanal -/
  | kanal
  /-- über eine wasserrechtlich genehmigte Kläranlage -/
  | klaeranlage
  /-- in einer flüssigkeitsdichten Senkgrube -/
  | senkgrube
  deriving DecidableEq, Repr

/-- § 6 Abs 5: Welcher Weg wird mindestens verlangt? (Ist die Kläranlage unzumutbar, genügt die Senkgrube; eine freiwillige
    Kläranlage bleibt zulässig.) `none`: die Zumutbarkeit der Kläranlage ist offen. -/
def abwasserweg (kanalAnschlussMoeglich : Bool) (klaeranlageUnzumutbar : Wertung) : Option Abwasserweg :=
  if kanalAnschlussMoeglich then some .kanal
  else match klaeranlageUnzumutbar with
    | .nein => some .klaeranlage
    | .ja => some .senkgrube
    | .offen => none

theorem abwasser_faelle :
    abwasserweg true .ja = some .kanal ∧ abwasserweg false .nein = some .klaeranlage ∧
      abwasserweg false .ja = some .senkgrube ∧ abwasserweg false .offen = none := by
  decide

/-! ## Beleuchtung, Brandschutz, Erste Hilfe (§§ 7 Abs 1, 8, 9 Abs 1) -/

/-- § 8 Abs 1 und 2: Ein Brandschutzstreifen bzw. eine Brandschutzeinrichtung ist nur geschuldet, wenn erforderlich. -/
def brandschutzErfuellt (erforderlich : Wertung) (vorhanden : Bool) : Wertung :=
  erforderlich.nicht.oder (Wertung.ofBool vorhanden)

/-- § 7 Abs 1 und § 9 Abs 1: allgemein zugängliche Teile ausreichend beleuchtet, Erste-Hilfe-Einrichtungen vorhanden. -/
def grundausstattung (beleuchtet ersteHilfe : Wertung) : Wertung := beleuchtet.und ersteHilfe

theorem ausstattung_faelle :
    brandschutzErfuellt .nein false = .ja ∧ brandschutzErfuellt .ja false = .nein ∧ brandschutzErfuellt .ja true = .ja ∧
      brandschutzErfuellt .offen false = .offen ∧
      grundausstattung .ja .ja = .ja ∧ grundausstattung .nein .offen = .nein ∧ grundausstattung .ja .offen = .offen := by
  decide

/-! ## Hinweistafel (§ 9 Abs 2) und Übersichtsplan (Abs 3) -/

/-- § 9 Abs 2: die Angaben der Hinweistafel. -/
inductive Tafelangabe where
  /-- Inhaber oder verantwortliche Person -/
  | inhaber
  /-- nächster erreichbarer Arzt -/
  | arzt
  /-- nächste Apotheke -/
  | apotheke
  /-- zuständiges Gemeindeamt -/
  | gemeindeamt
  /-- nächste Sicherheitsdienststelle -/
  | sicherheitsdienst
  /-- nächstes Krankenhaus -/
  | krankenhaus
  /-- nächste Feuerwehr -/
  | feuerwehr
  /-- nächste Rot-Kreuz-Rettungsstelle -/
  | rettung
  /-- Lage der nächsten Fernsprechstelle -/
  | fernsprechstelle
  deriving DecidableEq, Repr

/-- Alle Angaben in der Reihenfolge des Gesetzes. -/
def tafelangaben : List Tafelangabe :=
  [.inhaber, .arzt, .apotheke, .gemeindeamt, .sicherheitsdienst, .krankenhaus, .feuerwehr, .rettung, .fernsprechstelle]

/-- § 9 Abs 2: Was fehlt auf der Tafel? -/
def fehlendeAngaben (angegeben : List Tafelangabe) : List Tafelangabe :=
  tafelangaben.filter (fun a => !angegeben.contains a)

theorem tafel_faelle :
    fehlendeAngaben tafelangaben = [] ∧ fehlendeAngaben [] = tafelangaben ∧
      fehlendeAngaben [.inhaber, .arzt, .gemeindeamt, .sicherheitsdienst, .krankenhaus, .feuerwehr, .rettung,
        .fernsprechstelle] = [.apotheke] := by
  decide

/-- § 9 Abs 3: Übersichtslageplan an jedem Eingang (`eingaenge` Zahl der Eingänge, `plaene` mit Plan). -/
def lageplaeneGenuegen (eingaenge eingaengeMitPlan : Nat) : Bool := decide (eingaenge ≤ eingaengeMitPlan)

theorem lageplan_faelle : lageplaeneGenuegen 2 2 = true ∧ lageplaeneGenuegen 2 1 = false := by decide

end AustrianLawLean.NOeCPG.Ausstattung
