import AustrianLawLean.GKTG.Amtshandlungen

/-!
# Gerichtskommissionstarif: Ermäßigung bei mehreren Zahlungspflichtigen und bei schutzberechtigten Erben (§ 6 Abs 2 und 3, § 24 Abs 3 GKTG, § 11 GKG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Gerichtskommissionstarifgesetz (GKTG), BGBl. Nr. 108/1971,
Gesetzesnummer `10002206`: § 5 (`NOR12028902`, ab 1. 4. 1971), § 6 (`NOR12028903`, ab 1. 4. 1971), § 24 (`NOR12028921`, ab 1. 4. 1971).
Gerichtskommissärsgesetz (GKG), BGBl. Nr. 343/1970, Gesetzesnummer `10002173`: § 11 (`NOR40204961`, ab 1. 8. 2018).
Frühere Fassungen von § 11 GKG: `NOR12028609` (ab 1. 12. 1970, ‚Nachlaß‘, ‚pflegebefohlen‘) und `NOR40173194` (ab 17. 8. 2015,
‚Verlassenschaft‘, ‚pflegebefohlen‘); seit 1. 8. 2018 heißt es ‚schutzberechtigt‘. Der Rahmen (gesonderte Bestimmung je
Zahlungspflichtigem, niedrigerer Betrag oder keine Zahlung, Haftung der übrigen) ist in allen drei Fassungen derselbe; die
Voraussetzung ‚minderjährig oder sonst pflegebefohlen/schutzberechtigt‘ ist Eingabe.

Zitate:
* **§ 6 Abs 2 GKTG:** „Sind neben einem nach dem Abs. 1 begünstigten Zahlungspflichtigen noch andere Zahlungspflichtige
  vorhanden, so gilt der Abs. 1 mit folgenden Besonderheiten: 1. Die Gebühr ist auf der Grundlage der vollen Gebühr für jeden
  Zahlungspflichtigen gesondert nach dem Verhältnis zu bestimmen, in dem die Zahlungspflichtigen untereinander zur Tragung der
  Gebühr verpflichtet wären; bei dem begünstigten Zahlungspflichtigen ist jedoch im Sinn des Abs. 1 vorzugehen. 2. Die mehreren
  Zahlungspflichtigen, ausgenommen der nach dem Abs. 1 begünstigte Zahlungspflichtige, haften dem Notar zur ungeteilten Hand
  für die gesamte Gebühr. 3. Die Grundsätze der Z 1 und 2, soweit sie die gesonderte Bestimmung der Zahlungspflicht und die
  Haftung zur ungeteilten Hand regeln, gelten auch für den Ersatz der Barauslagen und der Umsatzsteuer.“
* **§ 6 Abs 3 GKTG:** „Der § 5 Abs. 1 letzter Satz gilt sinngemäß.“ (§ 5 Abs 1 letzter Satz: „In dem Beschluß über die
  Gebührenfestsetzung sind die Gründe anzugeben, die zu der vom Tarif abweichenden Gebührenbestimmung geführt haben.“)
* **§ 24 Abs 3 GKTG:** „Der § 11 des Bundesgesetzes vom 11. November 1970, BGBl. Nr. 343, über die Tätigkeit der Notare als
  Beauftragte des Gerichtes (Gerichtskommissäre) im Verfahren außer Streitsachen bleibt unberührt.“
* **§ 11 Abs 1 GKG:** „Ist eine Verlassenschaft mit Schulden schwer belastet und ein minderjähriger oder sonst
  schutzberechtigter Erbe oder Pflichtteilsberechtigter daran beteiligt, für den die Belastung mit der auf ihn entfallenden
  tarifmäßigen Gebühr, besonders im Hinblick auf seine wirtschaftlichen Verhältnisse, eine besondere Härte darstellen würde, so
  gelten bezüglich der Bestimmung der Gebühr des Gerichtskommissärs folgende Besonderheiten: 1. Die Gebühr des
  Gerichtskommissärs ist auf der Grundlage der vollen tarifmäßigen Gebühr für jeden Zahlungspflichtigen gesondert nach dem
  Verhältnis zu bestimmen, in dem diese Zahlungspflichtigen untereinander zur Tragung der Gebühren verpflichtet wären; bei dem
  minderjährigen oder sonst schutzberechtigten Erben oder Pflichtteilsberechtigten ist jedoch je nach den oben genannten
  Umständen ein niedrigerer Betrag festzusetzen oder von einer Zahlungsverpflichtung abzusehen. 2. Mehrere Zahlungspflichtige,
  ausgenommen die in der Z 1 genannten begünstigten Erben und Pflichtteilsberechtigten, haften gegenüber dem Gerichtskommissär
  zur ungeteilten Hand für die gesamte Gebühr. 3. Die Grundsätze der Z 1 und 2, soweit sie die gesonderte Bestimmung der
  Ersatzpflicht und die Haftung zur ungeteilten Hand regeln, gelten auch für den Ersatz der Barauslagen.“

## Geltungsbeginn

Das GKTG gilt für Amtshandlungen, die nach seinem Inkrafttreten am 1. April 1971 beendet werden (§ 24 Abs 1, § 25 Abs 1);
§ 6 ist seither unverändert. § 11 GKG steht in seiner ersten hier gelesenen Fassung seit 1. 12. 1970 in Kraft. `spielraumPerson`
gibt für einen früheren Stichtag `none` (§ 25 Abs 2: `GKTG/Sonderfaelle.lean`).

## Rechtsprechung

* **LG Eisenstadt 20. 1. 2006, 13 R 305/05h** (RES0000086, `ECLI:AT:LG00309:2006:RES0000086`; Landesgericht als Rekursgericht,
  kein Höchstgericht): »Die Gebühren des Gerichtskommissärs fallen nicht unter § 64 Abs. 1 ZPO.« Entschieden wurde über die
  Verfahrenshilfe. Zum Verhältnis der beiden Ermäßigungen sagt der Entscheidungstext nur in der Begründung nebenbei
  (obiter) (`ECLI:AT:LG00309:2006:01300R00305.05H.0120.000`, gelesen am 25. 12. 2026): »Die
  Ermäßigung darf jedoch nicht unter die Hälfte der tarifmäßigen Gebühr gehen (§ 6 GKTG). Bei minderjährigen oder sonst
  pflegebefohlenen Erben oder Pflichtteilsberechtigten darf die Gebühr auch bis Null ermäßigt werden (§ 11 GKG). In § 24 Abs. 3
  GKTG wird noch ausdrücklich angeordnet, dass § 11 GKG und § 6 GKTG nebeneinander zum Tragen kommen können.« Satz:
  `schutzberechtigte_bis_null`.
* Abgefragt am 25. 12. 2026 (OGD-Schnittstelle, Justiz): Norm ‚GKTG §6‘ (1 Treffer, RES0000086), ‚GKTG‘ (12 Rechtssätze),
  Suchwort ‚Gerichtskommissionstarifgesetz‘ in den Entscheidungstexten (4 Treffer), Norm ‚GKG §11‘ (0 Treffer). Zu § 6 Abs 2
  fand sich nichts.

## Befunde

* **Für minderjährige und schutzberechtigte Erben und Pflichtteilsberechtigte endet die Ermäßigung nicht bei der Hälfte**
  (`schutzberechtigte_bis_null`): § 11 GKG erlaubt, bei ihnen von einer Zahlungspflicht abzusehen. `GKTG.Amtshandlungen.ermaessigung6`
  rechnet nur § 6 GKTG (Untergrenze: die Hälfte) und ist allein kein Ergebnis für diese Personen.
* **Wer haftet für den erlassenen Teil, ist offen** (`haftung_lesarten`): Z 2 lässt die nicht Begünstigten „für die gesamte
  Gebühr“ haften. Ob damit die volle tarifmäßige Gebühr oder die Summe der festgesetzten Beträge gemeint ist, sagt der Text
  nicht; `Haftung` gibt beide Grenzen (**Lesarten**).

## Nicht modelliert

* Die Wertungen selbst (schwere Belastung, besondere Härte, wirtschaftliche Verhältnisse) und die Höhe des festgesetzten Betrags.
* Wer Partei und damit Zahlungspflichtiger ist: `GKTG.Amtshandlungen.zahlungspflichtig`; in welchem Verhältnis die
  Zahlungspflichtigen untereinander tragen (Eingabe: Gewichte).
* Erhöhungen nach § 5 in der Aufteilung (die Funktionen rechnen mit dem Betrag, den der Aufrufer als volle Gebühr eingibt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 2 und 3, § 24 Abs 3 GKTG, § 11 GKG, LG Eisenstadt RES0000086 | `anteile_decken_gebuehr`, `schutzberechtigte_bis_null`, `haftung_lesarten`

namespace AustrianLawLean.GKTG.Zahlung

open Tarif Amtshandlungen
open Grundlagen
open Grundlagen.Wertung

/-! ## § 6 Abs 2 Z 1: gesonderte Bestimmung nach dem Verhältnis -/

/-- § 6 Abs 2 Z 1 GKTG und § 11 Abs 1 Z 1 GKG: der Anteil eines Zahlungspflichtigen an der vollen Gebühr *voll* (Cent) nach
    dem Verhältnis, in dem die Zahlungspflichtigen untereinander tragen (Gewicht *g* von der Summe *summe* aller Gewichte). Auf
    volle 10 Cent aufgerundet (§ 11 GKTG; **Lesart**: auch ein Anteil ist ein Gebührenbetrag). -/
def anteil (voll g summe : Nat) : Nat := aufZehnCent ((voll * g + (summe - 1)) / summe)

private theorem zehn_ge (c : Nat) : c ≤ aufZehnCent c := by unfold aufZehnCent; omega

private theorem summe_anteile (voll summe : Nat) (h : 0 < summe) (gs : List Nat) :
    voll * gs.sum ≤ (gs.map (fun g => anteil voll g summe)).sum * summe := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    have h1 : voll * g ≤ anteil voll g summe * summe := by
      have h2 : voll * g ≤ ((voll * g + (summe - 1)) / summe) * summe := by
        have h3 := Nat.div_add_mod (voll * g + (summe - 1)) summe
        have h4 := Nat.mod_lt (voll * g + (summe - 1)) h
        have h5 : summe * ((voll * g + (summe - 1)) / summe) =
            ((voll * g + (summe - 1)) / summe) * summe := Nat.mul_comm ..
        omega
      exact Nat.le_trans h2 (Nat.mul_le_mul_right _ (zehn_ge _))
    simp only [List.sum_cons, List.map_cons, Nat.mul_add, Nat.add_mul]
    exact Nat.add_le_add h1 ih

/-- **Die gesondert bestimmten Anteile decken zusammen die volle Gebühr** (sie liegen wegen des Aufrundens nie darunter), für
    jede volle Gebühr und jede Verteilung der Gewichte mit positiver Summe. -/
theorem anteile_decken_gebuehr (voll : Nat) (gs : List Nat) (h : 0 < gs.sum) :
    voll ≤ (gs.map (fun g => anteil voll g gs.sum)).sum :=
  Nat.le_of_mul_le_mul_right (summe_anteile voll gs.sum h gs) h

example : ([1, 1, 1].map (fun g => anteil 100000 g 3)).sum = 100020 ∧ anteil 100000 1 3 = 33340 ∧
    ([1, 1].map (fun g => anteil 100000 g 2)) = [50000, 50000] := by decide

example : 100000 ≤ ([1, 2].map (fun g => anteil 100000 g [1, 2].sum)).sum :=
  anteile_decken_gebuehr 100000 [1, 2] (by decide)

/-! ## Der Spielraum für den Begünstigten: § 6 GKTG und § 11 GKG -/

/-- Ein Zahlungspflichtiger, soweit § 6 GKTG und § 11 GKG ihn unterscheiden. Die schwere Belastung betrifft das Vermögen, nicht
    die Person, und ist Parameter der Funktionen. -/
structure Person where
  /-- Besondere Härte für diese Person (Wertung). -/
  haerte : Wertung
  /-- Minderjähriger oder sonst schutzberechtigter Erbe oder Pflichtteilsberechtigter (bis 31. 7. 2018: ‚pflegebefohlen‘). -/
  schutzberechtigt : Bool

/-- § 6 Abs 1 GKTG zusammen mit § 11 Abs 1 Z 1 GKG, nebeneinander (§ 24 Abs 3 GKTG): der Spielraum für den Betrag einer Person
    mit dem Anteil *a* an der vollen Gebühr. *verlassenschaft*: Die Amtshandlung betrifft eine Verlassenschaft (§ 11 GKG
    verlangt das, § 6 GKTG nur ein Vermögen).

    Schutzberechtigte Erben oder Pflichtteilsberechtigte einer schwer belasteten Verlassenschaft bei besonderer Härte: von 0 bis
    *a* (§ 11 GKG: „ein niedrigerer Betrag … oder von einer Zahlungsverpflichtung abzusehen“; dass *a* der Randpunkt ist, ist
    die Vereinfachung von `Amtshandlungen.Spielraum`). Sonst § 6 Abs 1 GKTG (`Amtshandlungen.ermaessigung6`). *stichtag*: Tag,
    an dem die Amtshandlung beendet wurde; vor dem 1. 4. 1971 `none`. -/
def spielraumPerson (stichtag : Datum) (a : Nat) (belastet : Wertung) (verlassenschaft : Bool) (p : Person) :
    Option Festsetzung :=
  if Datum.lt stichtag ⟨1971, 4, 1⟩ then none
  else some <|
    if p.schutzberechtigt && verlassenschaft then
      match Wertung.und belastet p.haerte with
      | .ja => .spielraum ⟨0, a⟩
      | .nein => .spielraum ⟨a, a⟩
      | .offen => .offen
    else ermaessigung6 a belastet p.haerte

/-- **§ 11 GKG: Bei schutzberechtigten Erben darf von der Zahlung ganz abgesehen werden**, für jeden Anteil; bei den übrigen
    endet der Spielraum bei der (aufgerundeten) Hälfte (§ 6 Abs 1 GKTG). Stichtag 2. März 2026. -/
theorem schutzberechtigte_bis_null (a : Nat) :
    spielraumPerson ⟨2026, 3, 2⟩ a .ja true ⟨.ja, true⟩ = some (.spielraum ⟨0, a⟩) ∧
    spielraumPerson ⟨2026, 3, 2⟩ a .ja true ⟨.ja, false⟩ = some (.spielraum ⟨vH 50 a, a⟩) ∧
    spielraumPerson ⟨2026, 3, 2⟩ a .ja false ⟨.ja, true⟩ = some (.spielraum ⟨vH 50 a, a⟩) := by
  have h : Datum.lt ⟨2026, 3, 2⟩ ⟨1971, 4, 1⟩ = false := by decide
  unfold spielraumPerson; rw [h]; exact ⟨rfl, rfl, rfl⟩

/-- Ohne besondere Härte oder ohne schwere Belastung bleibt es für jede Person beim Anteil (ab dem 1. April 1971). -/
theorem ohne_haerte_voll (t : Datum) (ht : Datum.lt t ⟨1971, 4, 1⟩ = false) (a : Nat) (v s : Bool) (w : Wertung) :
    spielraumPerson t a .nein v ⟨w, s⟩ = some (.spielraum ⟨a, a⟩) ∧
    spielraumPerson t a w v ⟨.nein, s⟩ = some (.spielraum ⟨a, a⟩) := by
  unfold spielraumPerson; rw [ht]
  cases v <;> cases s <;> cases w <;> exact ⟨rfl, rfl⟩

/-- **Die Spielräume beider Gesetze passen ineinander:** Sind beide Wertungen bejaht, liegt der Spielraum des § 6 GKTG
    im Spielraum des § 11 GKG (Stichtag 2. März 2026). -/
theorem gkg_weiter_als_gktg (a lo hi : Nat)
    (h : ermaessigung6 a .ja .ja = .spielraum ⟨lo, hi⟩) :
    spielraumPerson ⟨2026, 3, 2⟩ a .ja true ⟨.ja, true⟩ = some (.spielraum ⟨0, a⟩) ∧ 0 ≤ lo ∧ hi ≤ a := by
  refine ⟨(schutzberechtigte_bis_null a).1, Nat.zero_le _, ?_⟩
  have h' : ermaessigung6 a .ja .ja = .spielraum ⟨vH 50 a, a⟩ := rfl
  rw [h'] at h
  simp only [Festsetzung.spielraum.injEq, Spielraum.mk.injEq] at h
  omega

example : spielraumPerson ⟨2026, 3, 2⟩ 100000 .ja true ⟨.ja, true⟩ = some (.spielraum ⟨0, 100000⟩) ∧
    spielraumPerson ⟨2026, 3, 2⟩ 100000 .ja true ⟨.ja, false⟩ = some (.spielraum ⟨50000, 100000⟩) ∧
    spielraumPerson ⟨2026, 3, 2⟩ 100000 .ja true ⟨.offen, true⟩ = some .offen ∧
    spielraumPerson ⟨2026, 3, 2⟩ 100000 .nein true ⟨.offen, true⟩ = some (.spielraum ⟨100000, 100000⟩) ∧
    spielraumPerson ⟨1971, 4, 1⟩ 100000 .ja true ⟨.ja, true⟩ = some (.spielraum ⟨0, 100000⟩) ∧
    spielraumPerson ⟨1971, 3, 31⟩ 100000 .ja true ⟨.ja, true⟩ = none := by decide

example : spielraumPerson ⟨2026, 3, 2⟩ 100000 .nein true ⟨.ja, true⟩ = some (.spielraum ⟨100000, 100000⟩) :=
  (ohne_haerte_voll ⟨2026, 3, 2⟩ (by decide) 100000 true true .ja).1

/-! ## Z 2 und 3: Haftung der übrigen -/

/-- § 6 Abs 2 Z 2 GKTG, § 11 Abs 1 Z 2 GKG: wofür die nicht begünstigten Zahlungspflichtigen zur ungeteilten Hand haften.
    Beide Grenzen in Cent: die volle Gebühr ohne den erlassenen Teil und die volle Gebühr. Gerechnet für einen
    Begünstigten; wegen des Aufrundens in `anteil` kann die Summe der Anteile etwas höher sein. -/
structure Haftung where
  /-- **Lesart 1:** die volle Gebühr, vermindert um den dem Begünstigten erlassenen Teil. -/
  festgesetzt : Nat
  /-- **Lesart 2:** die volle tarifmäßige Gebühr („für die gesamte Gebühr“). -/
  voll : Nat
  deriving DecidableEq, Repr

/-- Die Haftung der übrigen, wenn dem Begünstigten sein Anteil *a* auf *betrag* (höchstens *a*) festgesetzt wurde. -/
def haftungUebrige (voll a betrag : Nat) : Haftung := ⟨voll - (a - betrag), voll⟩

/-- **§ 6 Abs 2 Z 2 ist offen, sobald tatsächlich ermäßigt wird:** Die beiden Lesarten fallen genau dann zusammen, wenn
    nichts erlassen ist, sonst liegt die erste darunter. Für jede volle Gebühr und jeden Anteil bis zu ihr. -/
theorem haftung_lesarten (voll a betrag : Nat) (ha : a ≤ voll) (hb : betrag ≤ a) :
    ((haftungUebrige voll a betrag).festgesetzt = (haftungUebrige voll a betrag).voll ↔ betrag = a) ∧
    (haftungUebrige voll a betrag).festgesetzt ≤ (haftungUebrige voll a betrag).voll := by
  simp only [haftungUebrige]; omega

example : haftungUebrige 100000 50000 25000 = ⟨75000, 100000⟩ ∧ haftungUebrige 100000 50000 50000 = ⟨100000, 100000⟩ ∧
    haftungUebrige 100000 100000 0 = ⟨0, 100000⟩ := by decide

example : (haftungUebrige 100000 50000 25000).festgesetzt ≤ (haftungUebrige 100000 50000 25000).voll :=
  (haftung_lesarten 100000 50000 25000 (by decide) (by decide)).2

/-- § 6 Abs 2 Z 3 GKTG und § 11 Abs 1 Z 3 GKG: welche Nebenbeträge nach denselben Grundsätzen (gesonderte Bestimmung, Haftung zur
    ungeteilten Hand) verteilt werden. Das GKG nennt nur die Barauslagen, das GKTG auch die Umsatzsteuer. -/
inductive Nebenbetrag where
  /-- Barauslagen. -/
  | barauslagen
  /-- Umsatzsteuer. -/
  | umsatzsteuer
  deriving DecidableEq, Repr

/-- Welche Norm begünstigt. -/
inductive Grundlage where
  /-- § 6 Abs 2 GKTG. -/
  | gktg6
  /-- § 11 Abs 1 GKG. -/
  | gkg11
  deriving DecidableEq, Repr

/-- Ob die Norm selbst die Aufteilung auf den Nebenbetrag erstreckt: `some true` steht im Wortlaut, `none` heißt ‚nicht
    geregelt‘ (§ 11 GKG schweigt zur Umsatzsteuer; das ist kein Nein). -/
def aufteilungFuer : Grundlage → Nebenbetrag → Option Bool
  | _, .barauslagen => some true
  | .gktg6, .umsatzsteuer => some true
  | .gkg11, .umsatzsteuer => none

example : aufteilungFuer .gktg6 .umsatzsteuer = some true ∧ aufteilungFuer .gkg11 .umsatzsteuer = none ∧
    aufteilungFuer .gkg11 .barauslagen = some true := by decide

/-! ## Abs 3: Gründe im Beschluss -/

/-- § 6 Abs 3 mit § 5 Abs 1 letzter Satz GKTG (nicht für Ermäßigungen nach § 11 GKG oder Erhöhungen nach § 5 Abs 2, dazu
    ordnet dieser Satz nichts an): Weicht die Gebühr vom Tarif ab (nach oben, § 5 Abs 1, oder nach unten, § 6), müssen
    im Beschluss die Gründe stehen. `true`: Das Gebot ist eingehalten. (Was sonst zu einem vollständigen Beschluss gehört,
    ist nicht geprüft.) -/
def gruendeGebot (tarif festgesetzt : Nat) (gruendeAngegeben : Bool) : Bool := festgesetzt == tarif || gruendeAngegeben

/-- Ohne Abweichung vom Tarif braucht der Beschluss keine Gründe, mit Abweichung nach beiden Seiten schon. -/
theorem gruende_nur_bei_abweichung (t f : Nat) (h : f ≠ t) : gruendeGebot t t false = true ∧ gruendeGebot t f false = false ∧
    gruendeGebot t f true = true := by
  unfold gruendeGebot; refine ⟨by simp, ?_, by simp⟩; simpa using h

example : gruendeGebot 58550 58540 false = false ∧ gruendeGebot 58550 58560 false = false ∧ gruendeGebot 58550 58550 false = true := by
  decide

example : gruendeGebot 100000 75000 false = false := (gruende_nur_bei_abweichung 100000 75000 (by decide)).2.1

end AustrianLawLean.GKTG.Zahlung
