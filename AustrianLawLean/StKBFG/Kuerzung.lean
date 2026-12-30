import AustrianLawLean.Grundlagen.Datum

/-!
# StKBFG 2019 – Kürzung des Personalbeitrags (§ 4 Abs 2, 4 und 5) und volle Betriebsmonate (§ 1 Abs 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001504`, abgerufen am 29. Dezember 2026 (letzte Änderung LGBl. Nr. 83/2026).
§ 1 (`LST40036602`, ab 14. 9. 2026), § 4 (`LST40036604`, ab 14. 9. 2026).

§ 1 Abs 4 (Wortlaut, Auszug): „Der Monatsbeitrag gebührt für volle Betriebsmonate (Kalendermonate), wobei Restzeiten unter einem Monat
nicht zu berücksichtigen sind“. Z 1: „Der September (Betriebsbeginn) gilt als ein voller Betriebsmonat, sofern der Betrieb mit Beginn des
Betriebsjahres“ aufgenommen wird. Z 2: „gilt ein durchgehender Betrieb von vier Wochen als ein voller Betriebsmonat.“ Z 4: „Ferien gemäß
§ 11 Abs. 1 StKBBG 2019 bis zu einem Ausmaß von maximal drei Kalenderwochen oder Ferien gemäß § 11 Abs. 1 StKBBG 2019 bis zu einem
Ausmaß von maximal zwei Kalenderwochen in Verbindung mit Weihnachtsferien vom 24. Dezember bzw. vom 23. Dezember, sofern dieser auf
einen Montag fällt, bis einschließlich 6. Jänner sind als Betriebszeiten zu rechnen.“

§ 4 Abs 2 (Wortlaut): „Die Förderung ist für Halbtagsgruppen am Nachmittag bei gleichartigen Kinderbildungs- und
-betreuungseinrichtungen nicht zu gewähren, wenn dieselben Kinder auch im Vormittagsbetrieb am selben Standort eingeschrieben sind.“

§ 4 Abs 4 (Wortlaut, Auszug): „ausschließlich wegen verspäteter Antragstellung nicht erteilt werden kann, ist für institutionelle
Kinderbildungs- und -betreuungseinrichtungen die Förderung pro Anlassfall für jeden angefangenen Betriebsmonat um folgende
Prozentsätze zu kürzen“ und die Prozentsätze 10, 30, 50, 70 und „ab dem fünften Monat um 100 %“. Schlussteil: „höchstens ein
Förderverlust von 100% zu berücksichtigen“.

§ 4 Abs 5 (Wortlaut): „In Fällen, in denen die Erhalterinnen/Erhalter den gesetzlichen Bestimmungen zur Personalausstattung nicht
nachkommen, kann ab dem Monat, in den die Frist der sechs Wochen währenden Minderausstattung fällt, eine Kürzung der
Personalförderung um 20 % vorgenommen werden. Für jeden weiteren Monat der Fehlausstattung kann eine Kürzung um weitere 20 % erfolgen,
sodass ab dem 5. Monat ein Förderverlust von 100 % droht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 4 Abs 2, 4 und 5: Die Prozentsätze und die Befugnis des Abs 5 stehen wortgleich schon in den Fassungen ab 1. Jänner 2024
(`LST40031632`, `LST40032736`, `LST40034624`, gelesen am 30. Dezember 2026). `kuerzungSpaetAm` gibt für Monate davor `none`; frühere
Fassungen sind nicht geprüft. § 1 Abs 4: Die Regeln zu September, Ferien, Schließtagen und Zusammenlegung sind mit LGBl. Nr. 83/2026
neu (§ 29a Abs 7: 14. September 2026); die Vorfassung (`LST40031631`) hatte sie nicht. Die Funktionen dazu sind nur für Zeiten ab
diesem Tag zu verwenden.

## Rechtsprechung

Die RIS-Suche vom 30. Dezember 2026 (VwGH: ‚StKBFG‘; LVwG Steiermark: ‚StKBFG‘) ergab keine Entscheidung zu den hier modellierten
Bestimmungen. Die LVwG-Treffer betreffen nach der Trefferliste das Pflichtjahr (LVwG 41.25-7341/2022), die Kommunalsteuer und
Vorgängerbestimmungen (41.15-5884/2014, 30.15-2392/2016).

## Lesarten

* **Abs 5 ist eine Befugnis** (‚kann‘): Das Ergebnis ist die höchste zulässige Kürzung, nicht die verhängte.
* **Ferien mit Weihnachtsferien:** Liegen die Ferien bei höchstens zwei Wochen, zählen sie in beiden Lesarten. Bei drei Wochen neben
  den Weihnachtsferien sagt der Text nicht, ob die erste Alternative gilt (`none`).
* **Deckel von 100 Prozent:** Der Schlussteil nennt ihn bei der Aufrechnung mit anderen Förderungsmitteln; das Modell wendet ihn auf
  die Kürzung je Monat überhaupt an.

## Befunde

* **Verspäteter Antrag kostet ab dem fünften angefangenen Monat alles** (§ 4 Abs 4; `kuerzung_ab_fuenf` entfaltet nur die
  Definition, ausgewiesen), und die Summe mehrerer Anlassfälle übersteigt 100 Prozent im Monat nie (nach der Lesart des Deckels;
  `gesamtkuerzung_hoechstens_hundert`, ausgewiesen).
* **Die Kürzung wächst mit jedem Monat** (`kuerzungSpaet_monoton`, `hoechstkuerzungPersonal_monoton`).

## Nicht modelliert

* Die Beträge und Tabellen (§ 1 Abs 2, 2a, 5 bis 7), die Aufrechnung mit Ansprüchen (§ 4 Abs 3 und 4).
* Wann eine Ausnahmegenehmigung ‚ausschließlich wegen verspäteter Antragstellung‘ nicht erteilt wird (Eingabe des Aufrufers).
* Die Personalvorschriften des StKBBG.
* § 4 Abs 4: Einrichtungen, die in den Hauptferien stilllegen und nur wochenweise geöffnet haben, zählen je angefangene vier Wochen
  statt je Betriebsmonat (Eingabe des Aufrufers: die Zahl der angefangenen Zeiträume).

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert p1/abs1: Anspruch und Wahl zwischen den Abs 2 und 2a, Zuständigkeit
@nicht-modelliert p1/abs2: Beitragstabellen mit Gehaltsvoraussetzungen, nicht Teil dieses Pakets
@nicht-modelliert p1/abs2a: Beitragstabellen, nicht Teil dieses Pakets
@nicht-modelliert p1/abs5: Valorisierung nach dem Entgelt, das der Text nicht zahlenmäßig nennt
@nicht-modelliert p1/abs6: Auszahlung als Pauschalbetrag
@nicht-modelliert p1/abs7: Nachmittagsbetreuung, Betrag mit Valorisierung
@nicht-modelliert p4/abs1: Fördervoraussetzungen (Einnahmen, Bedarf, Elternbeitrag, Material)
@nicht-modelliert p4/abs3: Rückzahlung und Aufrechnung
-/

namespace AustrianLawLean.StKBFG.Kuerzung

open AustrianLawLean.Grundlagen

/-- Beginn der ältesten geprüften Fassung mit diesen Prozentsätzen. -/
def inkraft2024 : Datum := ⟨2024, 1, 1⟩

/-- § 4 Abs 4: Kürzung in Prozent für den `n`-ten angefangenen Betriebsmonat eines Anlassfalls (ab 1).
@key p4/abs4 -/
def kuerzungSpaet : Nat → Nat
  | 0 => 0
  | 1 => 10
  | 2 => 30
  | 3 => 50
  | 4 => 70
  | _ => 100

/-- § 4 Abs 4: die Kürzung für den Monat, der am `monatsbeginn` beginnt; vor 2024 `none`. -/
def kuerzungSpaetAm (monatsbeginn : Datum) (n : Nat) : Option Nat :=
  if Datum.lt monatsbeginn inkraft2024 then none else some (kuerzungSpaet n)

/-- § 4 Abs 4 Schlussteil: mehrere Anlassfälle in einem Monat, höchstens 100 Prozent. `monate` sind die angefangenen Monate jedes
Anlassfalls. -/
def gesamtkuerzung (monate : List Nat) : Nat := min 100 ((monate.map kuerzungSpaet).sum)

/-- § 4 Abs 5: höchste zulässige Kürzung in Prozent im `n`-ten Monat der Minderausstattung, gezählt ab dem Monat, in den die
sechs Wochen fallen (ab 1); 0, wenn die sechs Wochen nicht erreicht sind.
@key p4/abs5 -/
def hoechstkuerzungPersonal (sechsWochenErreicht : Bool) (n : Nat) : Nat :=
  if sechsWochenErreicht then min 100 (20 * n) else 0

/-- § 4 Abs 2: keine Förderung für die Halbtagsgruppe am Nachmittag bei gleichartiger Einrichtung, wenn dieselben Kinder am selben
Standort auch am Vormittag eingeschrieben sind. `false` sagt nur, dass Abs 2 nicht entgegensteht.
@key p4/abs2 -/
def ausgeschlossenNachAbsZwei (halbtagsgruppeNachmittag gleichartigeEinrichtung dieselbenKinderVormittagSelberStandort : Bool) :
    Bool :=
  halbtagsgruppeNachmittag && gleichartigeEinrichtung && dieselbenKinderVormittagSelberStandort

/-- § 1 Abs 4 Z 4: Beginn der Weihnachtsferien im Jahr `j`: der 24. Dezember, der 23., wenn dieser ein Montag ist. -/
def weihnachtsferienBeginn (j : Nat) : Datum :=
  if Datum.wochentag ⟨j, 12, 23⟩ = 0 then ⟨j, 12, 23⟩ else ⟨j, 12, 24⟩

/-- § 1 Abs 4 Z 4: wie viele Ferienwochen (ohne die Weihnachtsferien) als Betriebszeit zählen: ‚bis zu einem Ausmaß von
maximal drei Kalenderwochen‘, neben den Weihnachtsferien zwei. `mitWeihnachtsferien`: die Ferien schließen daran an. Mehr als
zwei Wochen neben den Weihnachtsferien: der Text sagt nicht, ob die erste Alternative gilt (`none`). -/
def ferienBetriebswochen (wochen : Nat) (mitWeihnachtsferien : Bool) : Option Nat :=
  if mitWeihnachtsferien then (if wochen ≤ 2 then some wochen else none) else some (min wochen 3)

/-- § 1 Abs 4 Z 3 und 5: welche Unterbrechung als Betriebszeit zählt. -/
inductive Unterbrechung where
  | schliesstag
  | gefaehrdung
  | stilllegungNachParagraf46
  | zusammenlegung
  | sonstige
  deriving DecidableEq

/-- § 1 Abs 4 Z 3 und 5: Schließtage, kurzfristige Stilllegung wegen Gefährdung, Stilllegung nach § 46 Abs 3 StKBBG und
Zusammenlegung von Gruppen sind als Betriebszeiten zu rechnen; für `sonstige` Unterbrechungen sagen Z 3 und 5 nichts (`none`).
@key p1/abs4 -/
def zaehltAlsBetriebszeit : Unterbrechung → Option Bool
  | .sonstige => none
  | _ => some true

/-- § 1 Abs 4 Z 2: in den Hauptferien ist bei nur zeitweiser Stilllegung je vier durchgehende Wochen ein voller Betriebsmonat.
Kürzere Restzeiten bleiben unberücksichtigt. -/
def sommerMonate (durchgehendeWochen : Nat) : Nat := durchgehendeWochen / 4

/-- § 1 Abs 4 Z 1: der September gilt als voller Betriebsmonat, wenn der Betrieb mit Beginn des Betriebsjahres aufgenommen wird;
sonst sagt Z 1 nichts (`none`). -/
def septemberVoll (betriebMitBeginnAufgenommen : Bool) : Option Bool :=
  if betriebMitBeginnAufgenommen then some true else none

/-! ## Sätze -/

/-- **Die Kürzung wegen verspäteten Antrags wächst mit jedem Monat.** -/
theorem kuerzungSpaet_monoton {a b : Nat} (h : a ≤ b) : kuerzungSpaet a ≤ kuerzungSpaet b := by
  have hs : ∀ n, kuerzungSpaet n ≤ kuerzungSpaet (n + 1) := by
    intro n
    match n with
    | 0 => decide
    | 1 => decide
    | 2 => decide
    | 3 => decide
    | 4 => decide
    | k + 5 => simp [kuerzungSpaet]
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (hs _)

/-- Ab dem fünften angefangenen Monat fällt die Förderung ganz weg (ausgewiesen: entfaltet die Definition). -/
theorem kuerzung_ab_fuenf (n : Nat) (h : 5 ≤ n) : kuerzungSpaet n = 100 := by
  match n with
  | k + 5 => rfl
  | 0 | 1 | 2 | 3 | 4 => omega

/-- Mehrere Anlassfälle zusammen kürzen nie mehr als 100 Prozent (ausgewiesen: entfaltet die Definition). -/
theorem gesamtkuerzung_hoechstens_hundert (l : List Nat) : gesamtkuerzung l ≤ 100 := Nat.min_le_left _ _

/-- Die höchste zulässige Kürzung wegen Minderausstattung wächst mit den Monaten und bleibt bei höchstens 100 Prozent. -/
theorem hoechstkuerzungPersonal_monoton (s : Bool) {a b : Nat} (h : a ≤ b) :
    hoechstkuerzungPersonal s a ≤ hoechstkuerzungPersonal s b ∧ hoechstkuerzungPersonal s b ≤ 100 := by
  unfold hoechstkuerzungPersonal
  cases s <;> simp <;> omega

/-! ## Beispiele -/

/-- Die Prozentsätze der Monate 1 bis 5 und ein späterer Monat. -/
theorem stkbfg_kuerzung_stufen :
    [1, 2, 3, 4, 5, 9].map kuerzungSpaet = [10, 30, 50, 70, 100, 100] := by decide

/-- Zwei Anlassfälle im ersten und dritten Monat: 60 Prozent; drei im vierten Monat bleiben bei 100. -/
example : gesamtkuerzung [1, 3] = 60 ∧ gesamtkuerzung [4, 4, 4] = 100 := by decide

/-- § 4 Abs 4 Stichtag: ein Monat vor 2024 bleibt offen, ab 1. Jänner 2024 gilt die Kürzung. -/
example : kuerzungSpaetAm ⟨2023, 12, 31⟩ 2 = none ∧ kuerzungSpaetAm ⟨2024, 1, 1⟩ 2 = some 30 ∧
    kuerzungSpaetAm ⟨2026, 10, 1⟩ 5 = some 100 := by decide

/-- § 4 Abs 5: ohne sechs Wochen keine Kürzung; im ersten Monat 20, im fünften 100 Prozent. -/
example : hoechstkuerzungPersonal false 7 = 0 ∧ hoechstkuerzungPersonal true 1 = 20 ∧
    hoechstkuerzungPersonal true 5 = 100 := by decide

/-- § 4 Abs 2: nur mit allen drei Umständen ausgeschlossen. -/
example : ausgeschlossenNachAbsZwei true true true = true ∧ ausgeschlossenNachAbsZwei true true false = false ∧
    ausgeschlossenNachAbsZwei false true true = false ∧ ausgeschlossenNachAbsZwei true false true = false := by decide

/-- § 1 Abs 4 Z 4: der 23. Dezember 2024 war ein Montag, 2025 ein Dienstag. -/
theorem weihnachtsbeginn_beispiel :
    weihnachtsferienBeginn 2024 = ⟨2024, 12, 23⟩ ∧ weihnachtsferienBeginn 2025 = ⟨2025, 12, 24⟩ := by decide +kernel

/-- § 1 Abs 4 Z 4: höchstens drei Wochen zählen, neben den Weihnachtsferien zwei; darüber bleibt es offen. -/
example : ferienBetriebswochen 2 true = some 2 ∧ ferienBetriebswochen 3 false = some 3 ∧ ferienBetriebswochen 5 false = some 3 ∧
    ferienBetriebswochen 3 true = none := by decide

/-- § 1 Abs 4 Z 2 und 1. -/
example : sommerMonate 3 = 0 ∧ sommerMonate 4 = 1 ∧ sommerMonate 9 = 2 ∧ septemberVoll true = some true ∧
    septemberVoll false = none ∧ zaehltAlsBetriebszeit .schliesstag = some true ∧
    zaehltAlsBetriebszeit .sonstige = none := by decide

end AustrianLawLean.StKBFG.Kuerzung

-- Modultabelle: § 1 Abs 4 und § 4 Abs 2, 4 und 5 StKBFG 2019 (volle Betriebsmonate, Kürzung) | `kuerzungSpaet_monoton`, `hoechstkuerzungPersonal_monoton`
