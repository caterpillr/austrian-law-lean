import AustrianLawLean.Grundlagen.Gremienbeschluss

/-!
# Oberösterreich: Beschlüsse der Gesundheitsplattform und der Landes-Zielsteuerungskommission
(Oö. Gesundheitsfonds-Gesetz 2013, §§ 6, 9, 10 und 12)

Fassung: RIS, Oö. Gesundheitsfonds-Gesetz 2013 (Gesetzesnummer `20000754`), geltende Fassung am 30. Dezember 2026:
§ 6 (`LOO40026286`), § 9 (`LOO40025876`), § 10 (`LOO40025880`), § 12 (`LOO40018248`).

Wortlaut § 9 Abs 1 (Auszug): „Die Gesundheitsplattform ist beschlussfähig, wenn die Mitglieder ordnungsgemäß geladen und mindestens die Hälfte der jeweils stimmberechtigten Mitglieder (Ersatzmitglieder) anwesend sind.“

Wortlaut § 9 Abs 2 Z 1: „in Angelegenheiten des Fonds gemäß § 8 Abs. 2 sind die Mitglieder gemäß § 6 Abs. 1 Z 1 stimmberechtigt, wobei für die Beschlussfassung die einfache Mehrheit der abgegebenen Stimmen erforderlich ist;“

Wortlaut § 9 Abs 2 Z 5 (Auszug): „Wird von diesem Vetorecht Gebrauch gemacht, kann in dieser Angelegenheit frühestens in der nächsten Sitzung ein Beschluss gemäß Z 1 gefasst werden. In diesem Fall ist ein neuerliches Veto nicht mehr zulässig;“

## Geltungsbeginn

§ 9 Abs 1 und 2 lauten in den Fassungen zum 1. Jänner 2013, 2017, 2020, 2024 und heute gleich, § 12 Abs 1 und 2 im
Ergebnis ebenso (§ 12 Abs 2 Z 3 nannte 2013 den ‚Bundes-Zielsteuerungsvertrag‘, seit 2017 den
‚Zielsteuerungsvertrag‘); neu ist seit der Kundmachung von LGBl. Nr. 22/2025 (13. März 2025) nur § 9 Abs 2a. Das Gesetz trat rückwirkend
mit 1. Jänner 2013 in Kraft (§ 21 Abs 1); gerechnet werden Sitzungen ab dem 1. Jänner 2014, davor `offen` (vorsichtige Lesart: Das Gesetz trat rückwirkend in
Kraft, der Tag seiner Kundmachung ist nicht gelesen). Geändert hat
sich die Zahl der Mitglieder: fünf je für Land und Sozialversicherung vor 2024, sechs seit dem 1. Jänner 2024
(Art. II Abs 2 des LGBl. Nr. 22/2025, rückwirkend). Beschlüsse zwischen dem 1. Jänner 2024 und der Kundmachung, die
nach den früheren Regeln zustande kamen, gelten insoweit als Beschlüsse nach neuem Recht (Art. II Abs 3). Die
Aussetzung von Fristen im Frühjahr 2020 betrifft Verfahren vor Behörden und Gerichten; die Wochenfrist für das Veto in
einem Gremium wird davon nicht berührt.

§ 8 Abs 3 verlangte den gesondert ausgewiesenen Anteil in der Fassung `LOO40018245` (abgefragt zum 1. Juni 2024) „jährlich
in den Jahren 2013 bis 2022“; ohne Befristung gilt er erst in der Fassung `LOO40025875`. Art. II Abs 2 des LGBl. Nr. 22/2025
nennt § 8 nicht; die neue Fassung gilt mit Ablauf des 13. März 2025 (Art. II Abs 1). Für die Vergabe in Sitzungen vom 1.
Jänner 2023 bis 13. März 2025 liefert `beschluss` deshalb `offen` (Lesart: maßgeblich ist der Sitzungstag).

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (Trefferzahlen): ‚GFG 2013‘ VwGH 0, LVwG 0; ‚Gesundheitsplattform‘ VwGH 28, VfGH 15,
LVwG 25, OGH 4; ‚Landes-Zielsteuerungskommission‘ VwGH 5, VfGH 11, LVwG 16, OGH 0. Gespeichert und angesehen sind nur einzelne Volltexte; keiner davon betrifft diese Beschlussregeln, und
keine Entscheidung wird zitiert.

## Befunde

* In Angelegenheiten des Fonds stimmen nur die Mitglieder des Landes (§ 9 Abs 2 Z 1; `fonds_nur_land`). Das für das
  Krankenanstaltenwesen zuständige Regierungsmitglied kann dagegen ein Veto einlegen, aber nur einmal in derselben
  Angelegenheit (Z 5; `zweites_veto_wirkungslos`).
* Bei allgemeinen gesundheitspolitischen Belangen zählen drei Viertel der abgegebenen Stimmen von Land,
  Sozialversicherung und Bund (Z 2).
* Die Vergabe der Mittel nach § 8 Abs 3 und die Übertragung von Aufgaben brauchen je eine Mehrheit bei Land und
  Sozialversicherung (Z 3; der Satz `vergabe_braucht_beide` zeigt es für die Vergabe).

## Annahmen

* Gezählt werden Ja- und Nein-Stimmen; eine Vertretung gibt auch die Stimme des Vertretenen ab (§ 9 Abs 2 Z 6). Mehr
  Stimmen als Sitze gibt es nicht; solche Eingaben liefern `offen`. Ohne bestellte Stimmberechtigte liefert die
  Beschlussfähigkeit `offen`, ebenso die Landes-Zielsteuerungskommission bei einer Kurie ohne bestellte Mitglieder. Für die Anwesenheit zählen die anwesenden Personen, nicht die Vertretenen.
* **Lesart (Gleichstand):** Eine einfache Mehrheit braucht mehr Ja- als Nein-Stimmen; einen Stichentscheid nennt das
  Gesetz nicht.
* **Lesarten (Beschlussfähigkeit):** „die Hälfte der jeweils stimmberechtigten Mitglieder“ kann die nach Abs 1 Satz 2
  Stimmberechtigten (Z 1 bis 3) meinen oder die beim jeweiligen Gegenstand Stimmberechtigten (im Fonds nur das Land).
  Stimmen beide überein, steht `ja` oder `nein`, sonst `offen`. Nicht bestellte Mitglieder bleiben außer Betracht
  (§ 6 Abs 4).
* **Lesart (Veto bei der Vergabe):** Die Mittel nach § 8 Abs 3 sind Teil der Zuschüsse nach § 8 Abs 2 Z 4, also eine
  Angelegenheit des Fonds; das Veto nach Z 5 gilt auch dort. Ob nach einem früheren Veto die Sätze über den „Beschluss
  gemäß Z 1“ auch für die Vergabe gelten, ist `offen` (ein neuerliches Veto dort bleibt offen). Die Übertragung (§ 8 Abs 8) fällt nicht unter § 8 Abs 2.

## Nicht modelliert

@nicht-modelliert 20000754/p6/abs1/satz1: Einleitungssatz der Aufzählung.
@nicht-modelliert 20000754/p6/abs1/z4a: Beratendes Mitglied (Landeszahnärztekammer), ohne Stimme.
@nicht-modelliert 20000754/p6/abs1/s1: Anmerkung zu den Änderungen, kein Regelungsinhalt.
@nicht-modelliert 20000754/p9/abs2/satz1: Einleitungssatz der Aufzählung.
@nicht-modelliert 20000754/p12/abs2/s1: Anmerkung zu den Änderungen, kein Regelungsinhalt.
@nicht-modelliert 20000754/p12/abs2/satz1: Einleitungssatz der Aufzählung.
@nicht-modelliert 20000754/p6/abs1/z4-12: Beratende Mitglieder (§ 9 Abs 1 Satz 2), ohne Stimme.
@nicht-modelliert 20000754/p6/abs3: Bestellung von Ersatzmitgliedern und Vertretung; die Stimme der Vertretenen zählt mit (§ 9 Abs 2 Z 6).
@nicht-modelliert 20000754/p6/abs5: Vorsitz, Stellvertretung und Vertretung des Fonds nach außen.
@nicht-modelliert 20000754/p6/abs6: Ehrenamt.
@nicht-modelliert 20000754/p6/abs7: Geheimhaltungspflicht.
@nicht-modelliert 20000754/p9/abs2a: Ausweis des Beschlussquorums je Tagesordnungspunkt.
@nicht-modelliert 20000754/p9/abs3: Umlaufbeschluss in dringenden Fällen; Form und Frist stehen in der Geschäftsordnung.
@nicht-modelliert 20000754/p9/abs4: Sinngemäße Geltung der Abs 1 bis 3 für organisatorische Angelegenheiten; welche Stimmregel dort passt, sagt der Wortlaut nicht.
@nicht-modelliert 20000754/p10/abs2: Co-Vorsitz.
@nicht-modelliert 20000754/p12/abs3: Umlaufbeschluss innerhalb einer Kurie.
@nicht-modelliert 20000754/p12/abs4: Sinngemäße Geltung des Abs 2 für organisatorische Angelegenheiten.

Die Erfordernisse des § 9 Abs 2 Z 2 gelten auch für den Beschluss über die Geschäftsordnung der Gesundheitsplattform, § 12
Abs 2 für den über die Geschäftsordnung der Landes-Zielsteuerungskommission (§ 13).

Die übrigen Paragraphen des Gesetzes (Mittel, Zuständigkeiten, Geschäftsordnung, Zielsteuerung, Strukturplan, Daten)
sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 6, 9, 10, 12 Oö. Gesundheitsfonds-Gesetz 2013, Beschlüsse der Gesundheitsplattform und der Landes-Zielsteuerungskommission | `fonds_nur_land`, `zweites_veto_wirkungslos`

namespace AustrianLawLean.OoGFG2013.Beschlussfassung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Gremienbeschluss

/-- Zahlen der Stimmberechtigten nach § 6 Abs 1 Z 1 bis 3: Land, Sozialversicherung, Bund (bestellt oder anwesend). -/
structure Besetzung where
  land : Nat
  sv : Nat
  bund : Nat
  deriving DecidableEq, Repr

/-- Die Sitze je für Land und für Sozialversicherung am Sitzungstag: fünf vor 2024, seither sechs.

@key 20000754/p6/abs1/z1
@key 20000754/p6/abs1/z2
@key 20000754/p6/abs1/z3
@key 20000754/p6/abs2
-/
def sitze (stichtag : Datum) : Nat :=
  if Datum.lt stichtag ⟨2024, 1, 1⟩ then 5 else 6

/-- Stimmen einer Sitzung der Gesundheitsplattform, je Gruppe. -/
structure Abstimmung where
  /-- Mitglieder des Landes: Ja-Stimmen. -/
  landJa : Nat
  /-- Mitglieder des Landes: Nein-Stimmen. -/
  landNein : Nat
  /-- Sozialversicherung: Ja-Stimmen. -/
  svJa : Nat
  /-- Sozialversicherung: Nein-Stimmen. -/
  svNein : Nat
  /-- Bund: Ja-Stimmen. -/
  bundJa : Nat
  /-- Bund: Nein-Stimmen. -/
  bundNein : Nat
  deriving DecidableEq, Repr

/-- Nicht mehr Stimmen als Sitze. -/
def Abstimmung.moeglich (a : Abstimmung) (stichtag : Datum) : Bool :=
  decide (a.landJa + a.landNein ≤ sitze stichtag ∧ a.svJa + a.svNein ≤ sitze stichtag ∧ a.bundJa + a.bundNein ≤ 1)

/-- Die Angelegenheiten, die § 9 Abs 2 getrennt regelt. -/
inductive Angelegenheit where
  /-- Angelegenheiten des Fonds nach § 8 Abs 2 (Z 1). -/
  | fonds
  /-- allgemeine gesundheitspolitische Belange nach § 8 Abs 7 (Z 2). -/
  | gesundheitspolitisch
  /-- Vergabe der Mittel nach § 8 Abs 3 (Z 3). -/
  | vergabeAnteil
  /-- Übertragung einzelner Aufgaben an die Landes-Zielsteuerungskommission nach § 8 Abs 8 (Z 3). -/
  | uebertragung
  deriving DecidableEq, Repr

/-- Einfache Mehrheit der abgegebenen Stimmen (Lesart: Gleichstand ist keine Mehrheit). -/
def einfacheMehrheit (ja nein : Nat) : Wertung :=
  if nein < ja then .ja else .nein

/-- Zustimmung von mindestens drei Vierteln der abgegebenen Stimmen; ohne eine Ja-Stimme gibt es keine.

@key 20000754/p9/abs2/z2
-/
def dreiViertel (ja nein : Nat) : Wertung :=
  if 0 < ja ∧ 3 * (ja + nein) ≤ 4 * ja then .ja else .nein

/-- Vor 2014 wird nicht gerechnet (rückwirkendes Inkrafttreten mit 1. Jänner 2013). -/
def vorBeginn (stichtag : Datum) : Bool :=
  Datum.lt stichtag ⟨2014, 1, 1⟩

/-- Zeitraum, in dem § 8 Abs 3 keinen Anteil verlangte: 1. Jänner 2023 bis 13. März 2025 (Fassung `LOO40018245` nennt nur
die Jahre 2013 bis 2022). -/
def anteilNichtVorgesehen (stichtag : Datum) : Bool :=
  Datum.le ⟨2023, 1, 1⟩ stichtag && Datum.le stichtag ⟨2025, 3, 13⟩

/-- **Beschluss** der Gesundheitsplattform in einer Sitzung am `stichtag`, ohne die Vetorechte.

@key 20000754/p9/abs2/z1
@key 20000754/p9/abs2/z3
@key 20000754/p9/abs2/z6
-/
def beschluss (stichtag : Datum) (g : Angelegenheit) (a : Abstimmung) : Wertung :=
  if vorBeginn stichtag || !a.moeglich stichtag then .offen
  else if g = .vergabeAnteil ∧ anteilNichtVorgesehen stichtag = true then .offen
  else match g with
  | .fonds => einfacheMehrheit a.landJa a.landNein
  | .gesundheitspolitisch =>
      dreiViertel (a.landJa + a.svJa + a.bundJa) (a.landNein + a.svNein + a.bundNein)
  | .vergabeAnteil | .uebertragung =>
      (einfacheMehrheit a.landJa a.landNein).und (einfacheMehrheit a.svJa a.svNein)

/-- **Beschlussfähigkeit** der Gesundheitsplattform (§ 9 Abs 1): die Hälfte der stimmberechtigten Mitglieder, in beiden
Lesarten von „jeweils“.

@key 20000754/p9/abs1
@key 20000754/p6/abs4
-/
def beschlussfaehigkeit (stichtag : Datum) (g : Angelegenheit) (geladen : Wertung) (bestellt anwesend : Besetzung) :
    Wertung :=
  let jeweils (b : Besetzung) : Nat :=
    match g with
    | .fonds => b.land
    | .gesundheitspolitisch => b.land + b.sv + b.bund
    | .vergabeAnteil | .uebertragung => b.land + b.sv
  if vorBeginn stichtag then .offen
  else if ¬ (anwesend.land ≤ bestellt.land ∧ anwesend.sv ≤ bestellt.sv ∧ anwesend.bund ≤ bestellt.bund ∧
      bestellt.land ≤ sitze stichtag ∧ bestellt.sv ≤ sitze stichtag ∧ bestellt.bund ≤ 1 ∧ 0 < jeweils bestellt) then .offen
  else geladen.und (einig
    [decide (bestellt.land + bestellt.sv + bestellt.bund ≤ 2 * (anwesend.land + anwesend.sv + anwesend.bund)),
     decide (jeweils bestellt ≤ 2 * jeweils anwesend)])

/-- Ob in derselben Angelegenheit schon ein Veto des Regierungsmitglieds eingelegt wurde. -/
inductive Vorveto where
  | keines
  /-- in dieser Sitzung -/
  | dieseSitzung
  /-- in einer früheren Sitzung -/
  | fruehereSitzung
  deriving DecidableEq, Repr

/-- **Wirksamkeit** eines Beschlusses der Gesundheitsplattform: das Vetorecht des Bundes (Z 4, nur bei einem Vetogrund)
und das des Regierungsmitglieds in Angelegenheiten des Fonds (Z 5). `landVeto`: es wird gegen diesen Beschluss
eingelegt; `vorveto`: es wurde in dieser Angelegenheit schon früher eingelegt.

**Lesart:** Das erste Veto wirkt auch bei der Vergabe der gesondert ausgewiesenen Mittel, weil § 8 Abs 3 sie als Teil der
Mittel nach § 8 Abs 2 Z 4 nennt. Gegenlesart: Z 5 meint nur Beschlüsse nach Z 1; dann ginge die Vergabe aus wie die
Übertragung (das Beispiel unten zeigt beide: `nein` gegen `ja`).

@key 20000754/p9/abs2/z4
@key 20000754/p9/abs2/z5
-/
def wirksamPlattform (g : Angelegenheit) (b bundAusgeuebt verstoss : Wertung) (landVeto : Bool) (vorveto : Vorveto) :
    Wertung :=
  let nachBund := mitVeto b bundAusgeuebt verstoss
  match g, vorveto with
  | .fonds, .keines => if landVeto then .nein else nachBund
  | .fonds, .dieseSitzung => .nein
  | .fonds, .fruehereSitzung => nachBund
  | .vergabeAnteil, .keines => if landVeto then .nein else nachBund
  | .vergabeAnteil, .dieseSitzung => nachBund.und .offen
  | .vergabeAnteil, .fruehereSitzung => if landVeto then nachBund.und .offen else nachBund
  | .gesundheitspolitisch, _ => nachBund
  | .uebertragung, _ => nachBund

/-- **Beschluss der Landes-Zielsteuerungskommission** (§ 12) ohne Vetorecht: mindestens die Hälfte der bestellten
Mitglieder jeder Kurie anwesend, einfache Mehrheit in der Kurie des Landes, Einvernehmen mit der Kurie der
Sozialversicherung (`svEntscheidung`).

@key 20000754/p10/abs1
@key 20000754/p10/abs3
@key 20000754/p12/abs1
@key 20000754/p12/abs2/z1
@key 20000754/p12/abs2/z2
@key 20000754/p12/abs2/z4
-/
def lzkBeschluss (stichtag : Datum) (geladen : Wertung) (bestelltLand landAnwesend bestelltSv svAnwesend landJa
    landNein : Nat) (svEntscheidung : Wertung) : Wertung :=
  if vorBeginn stichtag then .offen
  else if ¬ (landAnwesend ≤ bestelltLand ∧ svAnwesend ≤ bestelltSv ∧ bestelltLand ≤ sitze stichtag ∧
      bestelltSv ≤ sitze stichtag ∧ 0 < bestelltLand ∧ 0 < bestelltSv ∧
      landJa + landNein ≤ bestelltLand ∧ (landJa + landNein = 0 ∨ 0 < landAnwesend)) then .offen
  else
    let faehig : Wertung :=
      geladen.und (if 2 * landAnwesend < bestelltLand ∨ 2 * svAnwesend < bestelltSv then .nein else .ja)
    (faehig.und (einfacheMehrheit landJa landNein)).und svEntscheidung

/-- **Wirksamkeit** eines Beschlusses der Landes-Zielsteuerungskommission mit dem Vetorecht des Bundes.

@key 20000754/p12/abs2/z3/satz1
-/
def lzkWirksam (beschluss ausgeuebt verstoss : Wertung) : Wertung :=
  mitVeto beschluss ausgeuebt verstoss

/-- Das schriftliche Veto des verhinderten Bundes (§ 12 Abs 2 Z 3 Satz 2).

@key 20000754/p12/abs2/z3/satz2
-/
def bundesvetoSchriftlich (sitzung eingang : Datum) (verhindert schriftlich begruendet : Bool) : Wertung :=
  schriftlichesVeto sitzung eingang verhindert schriftlich begruendet

/-- **Satz:** In Angelegenheiten des Fonds entscheidet bei der Abstimmung die Mehrheit des Landes, wie immer
Sozialversicherung und Bund stimmen (ohne Prüfung der Beschlussfähigkeit und der Vetorechte). -/
theorem fonds_nur_land (s : Datum) (a : Abstimmung) (hs : vorBeginn s = false) (hm : a.moeglich s = true)
    (h : a.landNein < a.landJa) : beschluss s .fonds a = .ja := by
  simp [beschluss, hs, hm, einfacheMehrheit, h]

example : beschluss ⟨2025, 6, 1⟩ .fonds ⟨4, 2, 0, 6, 0, 1⟩ = .ja :=
  fonds_nur_land _ _ (by decide) (by decide) (by decide)

/-- **Satz:** Eine gefasste Vergabe hat eine Mehrheit beim Land und bei der Sozialversicherung. -/
theorem vergabe_braucht_beide (s : Datum) (a : Abstimmung) (h : beschluss s .vergabeAnteil a = .ja) :
    a.landNein < a.landJa ∧ a.svNein < a.svJa := by
  unfold beschluss einfacheMehrheit at h
  split at h
  · exact absurd h (by decide)
  split at h
  · exact absurd h (by decide)
  · by_cases h1 : a.landNein < a.landJa
    · by_cases h2 : a.svNein < a.svJa
      · exact ⟨h1, h2⟩
      · simp [h1, h2, Wertung.und] at h
    · simp [h1, Wertung.und] at h

example : (1 : Nat) < 5 ∧ (2 : Nat) < 4 :=
  vergabe_braucht_beide ⟨2025, 6, 1⟩ ⟨5, 1, 4, 2, 0, 1⟩ (by decide)

/-- **Satz:** Wurde das Veto in derselben Angelegenheit schon in einer früheren Sitzung eingelegt, ändert ein neuerliches
Veto nichts (Fondsangelegenheit; Entfaltung der Definition). -/
theorem zweites_veto_wirkungslos (b a v : Wertung) :
    wirksamPlattform .fonds b a v true .fruehereSitzung = wirksamPlattform .fonds b a v false .fruehereSitzung := rfl

example : wirksamPlattform .fonds .ja .nein .nein true .fruehereSitzung = .ja := by decide

/-- **Satz:** Bei allgemeinen gesundheitspolitischen Belangen wirkt das Veto des Regierungsmitglieds nicht. -/
theorem landveto_nicht_gesundheitspolitisch (b a v : Wertung) (x : Bool) (w : Vorveto) :
    wirksamPlattform .gesundheitspolitisch b a v x w = mitVeto b a v := by
  cases w <;> rfl

example : wirksamPlattform .gesundheitspolitisch .ja .nein .nein true .keines = .ja := by decide

/-- Fonds: vier gegen zwei Stimmen des Landes, die Sozialversicherung dagegen: gefasst; bei der Vergabe nicht. -/
example : beschluss ⟨2025, 6, 1⟩ .fonds ⟨4, 2, 0, 6, 0, 1⟩ = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .vergabeAnteil ⟨4, 2, 0, 6, 0, 1⟩ = .nein ∧
    beschluss ⟨2025, 6, 1⟩ .fonds ⟨3, 3, 6, 0, 1, 0⟩ = .nein := by decide
/-- Vergabe zwischen 2023 und dem 13. März 2025: offen; bis Ende 2022 und ab 14. März 2025 gerechnet. Die Übertragung
ist davon nicht betroffen. -/
example : beschluss ⟨2022, 12, 31⟩ .vergabeAnteil ⟨5, 0, 5, 0, 0, 0⟩ = .ja ∧
    beschluss ⟨2023, 1, 1⟩ .vergabeAnteil ⟨5, 0, 5, 0, 0, 0⟩ = .offen ∧
    beschluss ⟨2025, 3, 13⟩ .vergabeAnteil ⟨6, 0, 6, 0, 0, 0⟩ = .offen ∧
    beschluss ⟨2025, 3, 14⟩ .vergabeAnteil ⟨6, 0, 6, 0, 0, 0⟩ = .ja ∧
    beschluss ⟨2024, 6, 1⟩ .uebertragung ⟨6, 0, 6, 0, 0, 0⟩ = .ja := by decide
/-- Drei Viertel: neun Ja gegen drei Nein genügen, acht gegen vier nicht. -/
example : beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨6, 0, 3, 3, 0, 0⟩ = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨6, 0, 2, 4, 0, 0⟩ = .nein := by decide
/-- Sechs Stimmen des Landes sind vor 2024 nicht möglich; vor 2014 wird nicht gerechnet. -/
example : beschluss ⟨2023, 12, 31⟩ .fonds ⟨6, 0, 0, 0, 0, 0⟩ = .offen ∧
    beschluss ⟨2023, 12, 31⟩ .fonds ⟨5, 0, 0, 0, 0, 0⟩ = .ja ∧
    beschluss ⟨2024, 1, 1⟩ .fonds ⟨6, 0, 0, 0, 0, 0⟩ = .ja ∧
    beschluss ⟨2013, 12, 31⟩ .fonds ⟨5, 0, 0, 0, 0, 0⟩ = .offen ∧
    beschluss ⟨2014, 1, 1⟩ .fonds ⟨5, 0, 0, 0, 0, 0⟩ = .ja := by decide
/-- Alle 13 bestellt: sieben Anwesende bei allgemeinen Belangen genügen, sechs nicht. Im Fonds: drei vom Land ohne
die anderen sind offen; drei vom Land und vier weitere genügen nach beiden Lesarten. -/
example : beschlussfaehigkeit ⟨2025, 6, 1⟩ .gesundheitspolitisch .ja ⟨6, 6, 1⟩ ⟨3, 3, 1⟩ = .ja ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .gesundheitspolitisch .ja ⟨6, 6, 1⟩ ⟨3, 3, 0⟩ = .nein ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨6, 6, 1⟩ ⟨3, 0, 0⟩ = .offen ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨6, 6, 1⟩ ⟨3, 4, 0⟩ = .ja ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨6, 6, 1⟩ ⟨2, 1, 0⟩ = .nein ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .offen ⟨6, 6, 1⟩ ⟨6, 6, 1⟩ = .offen := by decide
/-- Veto des Regierungsmitglieds: wirkt im Fonds; in derselben Sitzung gibt es danach keinen Beschluss; ein neuerliches Veto
bei der Vergabe offen; bei der Übertragung nie. -/
example : wirksamPlattform .fonds .ja .nein .nein true .keines = .nein ∧
    wirksamPlattform .fonds .ja .nein .nein false .dieseSitzung = .nein ∧
    wirksamPlattform .vergabeAnteil .ja .nein .nein true .keines = .nein ∧
    wirksamPlattform .vergabeAnteil .ja .nein .nein false .fruehereSitzung = .ja ∧
    wirksamPlattform .vergabeAnteil .ja .nein .nein true .fruehereSitzung = .offen ∧
    wirksamPlattform .uebertragung .ja .nein .nein true .keines = .ja ∧
    wirksamPlattform .fonds .ja .ja .ja false .keines = .nein := by decide
/-- Ohne bestellte oder anwesende Mitglieder des Landes entsteht aus Stimmen kein Beschluss. -/
example : lzkBeschluss ⟨2025, 6, 1⟩ .ja 0 0 6 6 4 0 .ja = .offen ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 6 0 6 6 4 0 .ja = .offen ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨0, 0, 0⟩ ⟨0, 0, 0⟩ = .offen := by decide
/-- Landes-Zielsteuerungskommission: drei von sechs je Kurie genügen, zwei nicht; ohne Einvernehmen kein Beschluss. -/
example : lzkBeschluss ⟨2025, 6, 1⟩ .ja 6 3 6 3 2 1 .ja = .ja ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 6 2 6 3 2 0 .ja = .nein ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 6 4 6 4 2 2 .ja = .nein ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 6 4 6 4 4 0 .nein = .nein ∧
    lzkBeschluss ⟨2013, 12, 31⟩ .ja 5 4 5 4 4 0 .ja = .offen := by decide
example : lzkWirksam .ja .ja .ja = .nein ∧ lzkWirksam .ja .ja .nein = .ja := by decide
example : bundesvetoSchriftlich ⟨2025, 6, 10⟩ ⟨2025, 6, 18⟩ true true true = .offen := by decide

example : lzkWirksam .nein .nein .nein = .nein ∧ lzkWirksam .ja .nein .ja = .ja := by decide

/-- Sitzzahlen (§§ 6, 10: seit 2024 sechs, sechs und eins): voll besetzt möglich, je eine Stimme mehr nicht. -/
example : sitze ⟨2023, 12, 31⟩ = 5 ∧ sitze ⟨2024, 1, 1⟩ = 6 ∧
    [(⟨3, 3, 3, 3, 1, 0⟩ : Abstimmung), ⟨4, 3, 0, 0, 0, 0⟩, ⟨0, 0, 4, 3, 0, 0⟩, ⟨0, 0, 0, 0, 1, 1⟩].map
      (·.moeglich ⟨2025, 6, 1⟩) = [true, false, false, false] := by decide
/-- Drei Viertel: eine einzige Ja-Stimme genügt, ohne Stimmen nicht; die Stimme des Bundes zählt mit. -/
example : dreiViertel 1 0 = .ja ∧ dreiViertel 0 0 = .nein ∧ dreiViertel 3 1 = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨4, 2, 4, 1, 1, 0⟩ = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨4, 2, 5, 0, 0, 1⟩ = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨4, 2, 4, 1, 0, 1⟩ = .nein := by decide
/-- Beschlussfähigkeit: alle anwesend, die Hälfte genau, ein einziges bestelltes Mitglied; zwei beim Bund und
Sitzungen vor 2014 liefern `offen`. -/
example : beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨6, 6, 1⟩ ⟨6, 6, 1⟩ = .ja ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨6, 6, 0⟩ ⟨3, 3, 0⟩ = .ja ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨1, 0, 0⟩ ⟨1, 0, 0⟩ = .ja ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .fonds .ja ⟨6, 6, 2⟩ ⟨6, 6, 2⟩ = .offen ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .gesundheitspolitisch .ja ⟨6, 6, 1⟩ ⟨6, 0, 0⟩ = .nein ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .vergabeAnteil .ja ⟨6, 6, 1⟩ ⟨3, 3, 1⟩ = .ja ∧
    beschlussfaehigkeit ⟨2013, 12, 31⟩ .fonds .ja ⟨5, 5, 1⟩ ⟨5, 5, 1⟩ = .offen := by decide
/-- Nach einem Veto in derselben Sitzung ist die Vergabe offen, nicht gefasst. -/
example : wirksamPlattform .vergabeAnteil .ja .nein .nein false .dieseSitzung = .offen := by decide
/-- Landes-Zielsteuerungskommission, Grenzen: alle anwesend, je ein bestelltes Mitglied, niemand vom Land anwesend
(ohne Stimmen `nein`, mit Stimmen `offen`), zwei von sechs der Sozialversicherung genügen nicht; eine Kurie ohne
bestellte Mitglieder und mehr Stimmen als Mitglieder sind `offen`. -/
example : [(6, 6, 6, 6, 4, 2), (1, 1, 6, 6, 1, 0), (6, 6, 1, 1, 4, 0), (6, 0, 6, 6, 0, 0), (6, 0, 6, 6, 2, 2),
    (6, 6, 6, 2, 4, 0), (0, 0, 6, 6, 0, 0), (6, 6, 0, 0, 4, 0), (6, 6, 6, 6, 4, 3)].map (fun (x : Nat × Nat × Nat × Nat × Nat × Nat) =>
      lzkBeschluss ⟨2025, 6, 1⟩ .ja x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2 .ja) =
    [.ja, .ja, .ja, .nein, .offen, .nein, .offen, .offen, .offen] := by decide
-- Mutation, gleichwertig: `mitVeto` ist in Ausübung und Verstoß symmetrisch (`lzkWirksam`);
-- `zweites_veto_wirkungslos` ist die Entfaltung der Definition.

end AustrianLawLean.OoGFG2013.Beschlussfassung
