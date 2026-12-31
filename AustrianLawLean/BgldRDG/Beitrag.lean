import AustrianLawLean.BgldRDG.Anerkennung

/-!
# Rettungsbeitrag (§§ 12 und 21 Abs 3 bis 5 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer 20001447, gelesen am 28. Dezember 2026. Dokumentnummern: § 12 `LBG40029851` (ab 23. Dezember 2026,
LGBl. Nr. 92/2026), früher `LBG40028651` (25. Oktober 2025 bis 22. Dezember 2026, LGBl. Nr. 80/2025) und `LBG40026281`
(1. Juli 2024 bis 24. Oktober 2025, LGBl. Nr. 18/2024); § 21 `LBG40029852`.

Zitate (geltende Fassung):
* **§ 12 Abs 1:** „Der Rettungsbeitrag ist zur Hälfte von den Gemeinden und zur Hälfte vom Land zu übernehmen.“
* **§ 12 Abs 2:** „Die Höhe des Rettungsbeitrages ist durch Verordnung der Landesregierung als Fixbetrag je Einwohner festzusetzen;
  diese Verordnung kann für das laufende Kalenderjahr auch rückwirkend erlassen werden.“
* **§ 12 Abs 5:** „Der Rettungsbeitrag ist durch das Land Burgenland an die anerkannten Rettungsorganisationen je zur Hälfte bis zum
  30. April und bis zum 31. Oktober zu überweisen.“
* **§ 21 Abs 5:** „§ 12 Abs. 2 in der Fassung des Gesetzes LGBl. Nr. 92/2026 tritt mit dem der Kundmachung folgenden Tag in
  Kraft.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1). § 12 Abs 1, 2 und 4 in der Fassung LGBl. Nr. 80/2025 gilt seit dem
25. Oktober 2025 (§ 21 Abs 4; kundgemacht am 24. Oktober 2025), § 12 Abs 2 in der Fassung LGBl. Nr. 92/2026 seit dem 23. Dezember
2026 (§ 21 Abs 5; kundgemacht am 22. Dezember 2026). `fassungAm` wählt die Fassung nach dem Stichtag. Die Fassungen selbst sagen
nichts darüber, ob eine früher erlassene Verordnung an die neue Fassung anzupassen ist.

## Befunde

* **Die Wertanpassung ist entfallen:** Bis 22. Dezember 2026 war der Fixbetrag ‚jährlich indexiert‘, seit 23. Dezember 2026 nicht
  mehr (`indexierung_entfallen`).
* **Der Beitrag des Jahres 2024 richtet sich nach zwei Gesetzen** (§ 12 Abs 8): bis 30. Juni nach § 9 des Gesetzes von 1995, ab
  1. Juli nach diesem Gesetz.

## Lesarten

* „Für das laufende Kalenderjahr auch rückwirkend“: Für ein früheres Jahr sagt der Text nichts (`offen`, nicht „nein“); die
  Stammfassung sagte zur Rückwirkung gar nichts (`offen`). Ob eine Verordnung ohne gesetzliche Ermächtigung nach allgemeinem
  Verfassungsrecht rückwirken darf, wurde nicht geprüft.
* Zahlungstermine: Fällt ein Termin auf einen Samstag, Sonntag oder Feiertag, ist die Überweisung am nächsten Werktag noch
  rechtzeitig (Art 5 EuFrÜb wie § 33 Abs 2 AVG); wo die Regeln auseinandergehen, `offen`.
* Übersteigen die anzurechnenden Geld- und Sachleistungen (Abs 6) den Beitrag, sagt das Gesetz nicht, was gilt: `none`.

## Spannungen

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 12 Abs 7 nennt die Einwohnerzahl zum Stichtag 31. Oktober,
die „bis zum November des der Kundmachung nächstfolgenden Kalenderjahres kundgemacht wird, und wirkt mit dem Beginn des der
Kundmachung nächstfolgenden Kalenderjahres“; welche Kundmachung die erste Wendung meint, bleibt offen. Das Modell rechnet nur die
zweite Aussage: eine im Jahr K kundgemachte Zahl wirkt ab dem Jahr K + 1 (`einwohnerzahlWirktAb`).

## Rechtsprechung

Abfrage am 28. 12. 2026 (RIS, VfGH, VwGH, LVwG, OGH, Suchwort ‚Rettungsbeitrag‘): keine Entscheidung zu § 12 Bgld. RettungsG 2024.
Die Treffer betreffen andere Länder oder das Gesetz von 1995 (VwGH 2000/11/0190, dort zur Frage, ob eine Gemeinde nur mit einer
Organisation abschließen darf; nicht übertragen).

## Nicht modelliert

* Die Höhe des Rettungsbeitrages selbst (Verordnung der Landesregierung; nicht abgerufen) und die Berechnung der Anpassung mit dem
  Verbraucherpreisindex in der Fassung LGBl. Nr. 80/2025.
* Die Berücksichtigung der tatsächlich erbrachten Leistungen (Abs 1, 2) und der Kosten sparsamer Wirtschaftsführung (Abs 2): keine
  Rechenregel.
* Der Vorwegabzug der Ertragsanteile als Vorgang (Abs 1, 3) und das FAG 2024.
* Die sinngemäße Anwendung der §§ 189 und 195 bis 211 UGB (Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 und 21 Bgld. RettungsG 2024 (Rettungsbeitrag: Hälften, Indexierung, Rückwirkung, Zahlungstermine, Anrechnung, Sonderausgaben) | `indexierung_entfallen`, `haelften_ergeben_ganzes`

namespace AustrianLawLean.BgldRDG.Beitrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BgldRDG.Anerkennung

/-! ## Fassungen (§ 21 Abs 1, 4 und 5) -/

/-- § 21 Abs 4: Kundmachung LGBl. Nr. 80/2025. -/
def kundmachung80 : Datum := ⟨2025, 10, 24⟩
/-- § 21 Abs 5: Kundmachung LGBl. Nr. 92/2026. -/
def kundmachung92 : Datum := ⟨2026, 12, 22⟩

/-- „mit dem der Kundmachung folgenden Tag“. -/
def inkraft80 : Datum := Datum.folgetag kundmachung80
def inkraft92 : Datum := Datum.folgetag kundmachung92

theorem inkraft_tage : inkraft80 = ⟨2025, 10, 25⟩ ∧ inkraft92 = ⟨2026, 12, 23⟩ := by decide +kernel

/-- Die Fassungen des § 12. -/
inductive Fassung
  /-- LGBl. Nr. 18/2024. -/
  | stamm
  /-- LGBl. Nr. 80/2025. -/
  | novelle2025
  /-- LGBl. Nr. 92/2026. -/
  | novelle2026
  deriving DecidableEq, Repr

/-- Die am `stichtag` geltende Fassung; `none` vor dem 1. Juli 2024. -/
def fassungAm (stichtag : Datum) : Option Fassung :=
  if vorInkrafttreten stichtag then none
  else if Datum.lt stichtag inkraft80 then some .stamm
  else if Datum.lt stichtag inkraft92 then some .novelle2025
  else some .novelle2026

example : fassungAm ⟨2024, 6, 30⟩ = none := by decide +kernel
example : fassungAm ⟨2024, 7, 1⟩ = some .stamm := by decide +kernel
example : fassungAm ⟨2025, 10, 24⟩ = some .stamm := by decide +kernel
example : fassungAm ⟨2025, 10, 25⟩ = some .novelle2025 := by decide +kernel
example : fassungAm ⟨2026, 12, 22⟩ = some .novelle2025 := by decide +kernel
example : fassungAm ⟨2026, 12, 23⟩ = some .novelle2026 := by decide +kernel

/-! ## Abs 2: Indexierung und Rückwirkung -/

/-- Ist der Fixbetrag nach der am `stichtag` geltenden Fassung zu indexieren? -/
def indexiert (stichtag : Datum) : Option Bool :=
  (fassungAm stichtag).map fun
    | .stamm => true
    | .novelle2025 => true
    | .novelle2026 => false

/-- Bis 22. Dezember 2026 war der Fixbetrag indexiert, seit 23. Dezember 2026 ist er es nicht mehr. -/
theorem indexierung_entfallen : indexiert ⟨2026, 12, 22⟩ = some true ∧ indexiert ⟨2026, 12, 23⟩ = some false := by
  decide +kernel

example : indexiert ⟨2024, 7, 1⟩ = some true := by decide +kernel
example : indexiert ⟨2024, 6, 30⟩ = none := by decide +kernel

/-- Darf die am `erlassenAm` erlassene Verordnung den Betrag für das Kalenderjahr `jahr` rückwirkend festsetzen? Für künftige Jahre
    stellt sich die Frage nicht (`ja`: keine Rückwirkung). -/
def rueckwirkendZulaessig (erlassenAm : Datum) (jahr : Nat) : Wertung :=
  match fassungAm erlassenAm with
  | none => .offen
  | some f =>
    if erlassenAm.jahr < jahr then .ja
    else if jahr < erlassenAm.jahr then .offen
    else match f with
      | .stamm => .offen
      | _ => .ja

/-- Ab der Novelle 2025 darf die Verordnung für das laufende Jahr rückwirken. -/
theorem laufendes_jahr_rueckwirkend (e : Datum) (f : Fassung) (h : fassungAm e = some f) (hf : f ≠ .stamm) :
    rueckwirkendZulaessig e e.jahr = .ja := by
  unfold rueckwirkendZulaessig
  rw [h]
  cases f <;> simp at hf ⊢

example : rueckwirkendZulaessig ⟨2026, 3, 1⟩ 2026 = .ja :=
  laufendes_jahr_rueckwirkend _ .novelle2025 (by decide +kernel) (by decide)
example : rueckwirkendZulaessig ⟨2025, 3, 1⟩ 2025 = .offen := by decide +kernel
example : rueckwirkendZulaessig ⟨2026, 3, 1⟩ 2025 = .offen := by decide +kernel
example : rueckwirkendZulaessig ⟨2026, 3, 1⟩ 2027 = .ja := by decide +kernel
example : rueckwirkendZulaessig ⟨2024, 6, 1⟩ 2024 = .offen := by decide +kernel

/-! ## Abs 1, 2 und 6: Höhe, Hälften, Anrechnung -/

/-- Abs 2: Fixbetrag je Einwohner (in Cent, aus der Verordnung) mal Einwohnerzahl. -/
def gesamtbeitragCent (fixCentJeEinwohner einwohner : Nat) : Nat := fixCentJeEinwohner * einwohner

/-- Abs 1: die Hälfte (in Cent als Bruch, das Gesetz nennt keine Rundung). -/
def haelfte (cent : Nat) : Rat := (cent : Rat) / 2

/-- Die Hälfte der Gemeinden und die Hälfte des Landes ergeben das Ganze. -/
theorem haelften_ergeben_ganzes (c : Nat) : haelfte c + haelfte c = (c : Rat) := by
  unfold haelfte
  grind

example : haelfte 101 + haelfte 101 = 101 := haelften_ergeben_ganzes 101
example : gesamtbeitragCent 1000 300 = 300000 := rfl
example : haelfte 300000 = 150000 := by decide +kernel

/-- Abs 6: Vom Beitrag einer Seite werden die von ihr erbrachten, dem Rettungsdienst zuzuordnenden Geld- und Sachleistungen
    abgezogen. Übersteigen sie den Beitrag, sagt das Gesetz nichts (`none`). -/
def nachAnrechnung (beitragCent leistungenCent : Nat) : Option Nat :=
  if leistungenCent ≤ beitragCent then some (beitragCent - leistungenCent) else none

/-- Die Anrechnung erhöht den Beitrag nie. -/
theorem rettungsbeitrag_anrechnung_nie_mehr (b l r : Nat) (h : nachAnrechnung b l = some r) : r ≤ b := by
  unfold nachAnrechnung at h
  split at h
  · cases h
    omega
  · cases h

example : nachAnrechnung 1000 400 = some 600 := rfl
example : (600 : Nat) ≤ 1000 := rettungsbeitrag_anrechnung_nie_mehr 1000 400 600 rfl
example : nachAnrechnung 1000 1000 = some 0 := rfl
example : nachAnrechnung 1000 1001 = none := rfl

/-! ## Abs 3: Sonderausgaben -/

/-- Wann die Sonderausgabe feststeht. -/
inductive Sonderausgabe
  /-- „akut“. -/
  | akut
  /-- Vorab schon für das kommende Jahr feststehend. -/
  | vorabFuerKommendesJahr
  /-- Sonst. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wie der Gemeindeanteil erhoben wird. -/
inductive Erhebung
  | direktMitGemeindeVerrechnet
  | vonErtragsanteilenEinbehalten
  | vorgeschrieben
  deriving DecidableEq, Repr

def gemeindeanteilErhebung : Sonderausgabe → Erhebung
  | .akut => .direktMitGemeindeVerrechnet
  | .vorabFuerKommendesJahr => .vonErtragsanteilenEinbehalten
  | .sonst => .vorgeschrieben

example : gemeindeanteilErhebung .akut = .direktMitGemeindeVerrechnet := rfl
example : gemeindeanteilErhebung .vorabFuerKommendesJahr = .vonErtragsanteilenEinbehalten := rfl
example : gemeindeanteilErhebung .sonst = .vorgeschrieben := rfl

/-! ## Abs 4: Vorlage und Genehmigung -/

/-- Was eine anerkannte Organisation jährlich vorlegen muss. -/
structure Vorlage where
  jahresabschluss : Bool
  voranschlagKommendesJahr : Bool
  /-- Alle Einnahmen und Ausgaben aus dem Bereich des Rettungsdienstes sind aufgenommen. -/
  vollstaendigErfasst : Bool

def Vorlage.erfuellt (v : Vorlage) : Bool := v.jahresabschluss && v.voranschlagKommendesJahr && v.vollstaendigErfasst

example : (Vorlage.mk true true true).erfuellt = true := rfl
example : (Vorlage.mk true false true).erfuellt = false := rfl
example : (Vorlage.mk true true false).erfuellt = false := rfl

/-! ## Abs 5: Zahlungstermine -/

/-- Welche der beiden Hälften. -/
inductive Rate
  | erste
  | zweite
  deriving DecidableEq, Repr

/-- Der rechnerische Termin im Jahr `jahr`. -/
def termin (jahr : Nat) : Rate → Datum
  | .erste => ⟨jahr, 4, 30⟩
  | .zweite => ⟨jahr, 10, 31⟩

/-- Ist die am Tag `ueberwiesen` erfolgte Überweisung der Hälfte des Jahres `jahr` rechtzeitig? Für 2024 regelt Abs 8 die
    anteilige Leistung; ob die Termine des Abs 5 für das zweite Halbjahr gelten, sagt er nicht (`offen`). Davor gilt das alte Gesetz. -/
def rateRechtzeitig (jahr : Nat) (r : Rate) (ueberwiesen : Datum) : Wertung :=
  if jahr < 2025 then .offen
  else rechtzeitigAvgOderArt5 (termin jahr r) ueberwiesen

example : rateRechtzeitig 2026 .erste ⟨2026, 4, 30⟩ = .ja := by decide +kernel
example : rateRechtzeitig 2026 .erste ⟨2026, 5, 4⟩ = .nein := by decide +kernel
/-- Der 31. Oktober 2026 ist ein Samstag: Am Montag, 2. November, ist die Überweisung noch rechtzeitig. -/
example : rateRechtzeitig 2026 .zweite ⟨2026, 10, 31⟩ = .ja := by decide +kernel
example : rateRechtzeitig 2026 .zweite ⟨2026, 11, 2⟩ = .ja := by decide +kernel
example : rateRechtzeitig 2026 .zweite ⟨2026, 11, 3⟩ = .nein := by decide +kernel
example : rateRechtzeitig 2024 .erste ⟨2024, 4, 1⟩ = .offen := by decide +kernel

/-! ## Abs 7: Einwohnerzahl -/

/-- Eine im Kalenderjahr `kundgemachtIm` kundgemachte Zahl wirkt ab dem folgenden Jahr. Abs 7 gilt nach seinem Wortlaut ‚ab dem
    Jahr 2025‘; die Funktion prüft das nicht. -/
def einwohnerzahlWirktAb (kundgemachtIm : Nat) : Nat := kundgemachtIm + 1

example : einwohnerzahlWirktAb 2025 = 2026 := rfl

/-! ## Abs 8 und § 21 Abs 3: Übergang -/

/-- Grundlage des Beitrags für einen Monat `monat` des Jahres `jahr`. -/
inductive Grundlage
  /-- § 9 des Burgenländischen Rettungsgesetzes 1995. -/
  | gesetz1995
  | dieses
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 8: 2024 bis Juni nach dem Gesetz von 1995, ab Juli nach diesem Gesetz. Für frühere Jahre sagt das Gesetz nichts. -/
def beitragsgrundlage (jahr monat : Nat) : Grundlage :=
  if jahr < 2024 || monat = 0 || 12 < monat then .offen
  else if jahr = 2024 && monat ≤ 6 then .gesetz1995
  else .dieses

example : beitragsgrundlage 2024 6 = .gesetz1995 := rfl
example : beitragsgrundlage 2024 7 = .dieses := rfl
example : beitragsgrundlage 2025 1 = .dieses := rfl
example : beitragsgrundlage 2023 12 = .offen := rfl

/-- § 21 Abs 3: Verordnungen und Richtlinien auf Grund des Gesetzes von 1995 gelten, bis neue den jeweiligen Gegenstand
    betreffende erlassen sind. -/
def altverordnungGilt (neueZumGegenstandErlassen : Bool) : Bool := !neueZumGegenstandErlassen

example : altverordnungGilt false = true := rfl
example : altverordnungGilt true = false := rfl

end AustrianLawLean.BgldRDG.Beitrag
