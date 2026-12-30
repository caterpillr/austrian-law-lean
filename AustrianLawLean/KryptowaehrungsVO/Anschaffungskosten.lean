import AustrianLawLean.EStG.Krypto

/-!
# Kryptowährungsverordnung: Anschaffungskosten und Bewertung (§§ 1 bis 6 KryptowährungsVO)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. Kryptowährungsverordnung, BGBl. II Nr. 455/2022
(Kurzbezeichnung im RIS: `KryptowährungsVO`, Gesetzesnummer 20012106): § 1 (`NOR40248953`), § 2
(`NOR40248954`), § 3 (`NOR40248955`), § 4 (`NOR40248956`), § 5 (`NOR40248957`), § 6 (`NOR40248958`),
§ 7 (`NOR40248959`). Ermächtigung: § 27a Abs 4 Z 3a und § 93 Abs 4a Z 1 EStG 1988 (`NOR40263362`,
`NOR40282706`).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 93 `NOR40254915`.

Zitate:
* **§ 27a Abs 4 Z 3a Satz 1 EStG:** „Bei allen auf einer Kryptowährungsadresse bzw. Kryptowährungswallet
  befindlichen Einheiten derselben Kryptowährung im Sinne des § 27 Abs. 4a ist bei Erwerb in zeitlicher
  Aufeinanderfolge der gleitende Durchschnittspreis in Euro als Anschaffungskosten anzusetzen.“
* **§ 2 Abs 1 Satz 1 KryptowährungsVO:** „Bei allen auf einer Kryptowährungsadresse befindlichen
  Einheiten derselben Kryptowährungen ist sowohl für Zwecke des Kapitalertragsteuerabzuges als auch im
  Rahmen der Veranlagung bei Erwerb in zeitlicher Aufeinanderfolge der gleitende Durchschnittspreis in
  Euro als Anschaffungskosten anzusetzen.“
* **§ 2 Abs 2 und 3 KryptowährungsVO:** „(2) Nach § 93 Abs. 4a Z 2 EStG 1988 angesetzte
  Anschaffungskosten fließen nicht in den gleitenden Durchschnittspreis ein. (3) Bei Veräußerung von auf
  derselben Kryptowährungsadresse bzw. Kryptowährungswallet befindlichen Kryptowährungen gelten im Zweifel
  Kryptowährungen nach Abs. 2 als zuerst veräußert.“
* **§ 3 KryptowährungsVO (Altbestand):** „Befinden sich auf einer Kryptowährungsadresse bzw.
  Kryptowährungswallet Einheiten derselben Kryptowährung, wobei nicht alle nach dem 28. Februar 2021
  angeschafft worden sind (Altbestand), gilt Folgendes: 1. Der Steuerpflichtige kann wählen, welche
  Einheiten der Kryptowährung zuerst veräußert bzw. übertragen werden, oder den Abzugsverpflichteten dazu
  ermächtigen. 2. Im Zweifel gilt die früher erworbene Einheit der Kryptowährung als zuerst veräußert
  bzw. übertragen. 3. Eine im Rahmen des Kapitalertragsteuerabzuges vorgenommene Reihung ist stets auch
  für die Veranlagung maßgeblich.“
* **§ 4 Abs 1 KryptowährungsVO:** „Bei laufenden Einkünften aus Kryptowährungen (§ 27b Abs. 2 EStG 1988)
  ist der Wert der bezogenen Kryptowährungen im Zuflusszeitpunkt als Einkünfte und zugleich als deren
  Anschaffungskosten anzusetzen. Als Wert gilt ein vorhandener Kurswert einer Kryptowährungsbörse. Ist
  kein Börsenkurs vorhanden, ist der Kurswert eines Kryptowährungshändlers anzusetzen. Ist auch ein
  solcher Kurs nicht vorhanden, ist der Kurs einer allgemein anerkannten und vom Steuerpflichtigen
  unabhängigen, webbasierten Liste, die aktuelle Kaufpreise für Kryptowährungen abbildet, anzusetzen;
  dabei ist das Prinzip der Bewertungsstetigkeit zu beachten.“
* **§ 4 Abs 2 Satz 1 KryptowährungsVO:** „Kommt es im Rahmen eines Vorgangs zu Zuflüssen von Entgelten
  aus den laufenden Einkünften aus Kryptowährungen, die öfter als dreimal pro Monat erfolgen, ist als
  Wert der Kryptowährung der Tagesendkurs am Monatsersten des Monats anzusetzen, in dem der tatsächliche
  Zufluss erfolgt, sofern nicht der Abzugsverpflichtete eine Bewertung zum tatsächlichen
  Zuflusszeitpunkt vornimmt.“
* **§ 5 KryptowährungsVO:** „Der Abzugsverpflichtete hat im Zweifel für Zwecke des
  Kapitalertragsteuerabzuges davon auszugehen, dass es sich um eine Kryptowährung im Sinne des § 27b
  Abs. 4 EStG 1988 handelt.“
* **§ 7 Satz 1 KryptowährungsVO:** „Diese Verordnung tritt am 1. Jänner 2023 in Kraft, wobei § 2 für
  sämtliche Einkünfte aus realisierten Wertsteigerungen von Kryptowährungen anzuwenden ist, die nach dem
  31. Dezember 2022 zufließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §27b" --gericht Vwgh`: 0 Treffer. Zur Verordnung selbst keine
Rechtsprechung abgefragt (eine Verordnung hat im RIS keine eigene VwGH-Norm). Keine Rechtsprechung
zu dem hier Modellierten gefunden.

## Befunde

* **Der gleitende Durchschnittspreis erhält die Gesamtkosten (`verkauf_erhaelt_kosten`)**: Was ein
  Verkauf als Anschaffungskosten verbraucht, plus was im Bestand bleibt, ist genau das vor dem Verkauf
  Eingesetzte; der Verkauf des ganzen Bestands verbraucht alle Kosten
  (`verkauf_alles_verbraucht_alles`). Wer nicht alles verkauft, setzt nie mehr als die Gesamtkosten an
  (`verkauf_hoechstens_kosten`). Die Rundung geht zugunsten des Bestands (Rest bleibt in den Kosten).
* **Vier Käufe, ein Preis (`beispiel_durchschnitt`)**: 0,5 BTC für 10 000 Euro und 0,5 BTC für 30 000
  Euro ergeben bei Verkauf von 0,5 BTC Anschaffungskosten von 20 000 Euro, nicht 10 000 oder 30 000.
* **Bewertung laufender Einkünfte: Börse vor Händler vor Liste (`kurs_vorrang`)**; bei höchstens drei
  Zuflüssen im Monat gilt immer der Zuflusszeitpunkt (`bis_drei_zufluesse_zuflusszeitpunkt`), bei mehr
  als drei der Monatserste, außer der Abzugsverpflichtete bewertet taggenau.
* **Altbestand: im Zweifel zuerst der früher erworbene Teil (`im_zweifel_altbestand_zuerst`)**, also
  der steuerfreie, wenn die Haltefrist abgelaufen ist; der Steuerpflichtige kann anders wählen
  (`wahl_geht_vor`).

**Annahmen:** Der Bestand ist ein Wallet oder eine Adresse mit einer einzigen Kryptowährung; Mengen in
ganzen kleinsten Einheiten, Kosten in Cent, der verbrauchte Teil wird abgerundet. Pauschal nach
§ 93 Abs 4a Z 2 EStG angesetzte Einheiten (Abs 2) werden nicht eigens geführt.

## Nicht modelliert

* Die Reihenfolge innerhalb des Neubestands (§ 2 Abs 3: pauschal Angesetzte zuerst), mehrere
  Wallets und Adressen, die Wahl der Bezugsgröße durch den Abzugsverpflichteten (§ 2 Abs 1 Satz 2),
  die Begriffsbestimmungen des § 6 (nur als Parameter der Kurswahl), Plausibilitätsprüfung (§ 1
  Abs 3 und 4), die Mitteilung der Steuerdaten (§ 1) im Einzelnen.
* Die Verordnung nennt den Tausch Krypto gegen Krypto nicht selbst; er steht in § 27b Abs 3 EStG
  (Modul `EStG/Krypto`). In § 1 Abs 2 Z 3 der Verordnung ist nur von einem „steuerneutralen Tausch“
  die Rede.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 7 KryptowährungsVO, § 27a Abs 4 Z 3a EStG | `verkauf_erhaelt_kosten`, `verkauf_alles_verbraucht_alles`, `beispiel_durchschnitt`

namespace AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten

/-! ## § 2: Gleitender Durchschnittspreis -/

/-- Bestand einer Kryptowährung auf einer Adresse oder einem Wallet: Menge in kleinsten Einheiten,
    Anschaffungskosten insgesamt in Cent. -/
structure Bestand where
  menge : Nat
  kosten : Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Erwerb in zeitlicher Aufeinanderfolge, die Mengen und Kosten werden gemittelt, also
    zusammengezählt. -/
def kauf (b : Bestand) (menge kosten : Nat) : Bestand :=
  { menge := b.menge + menge, kosten := b.kosten + kosten }

/-- § 2 Abs 1: Anschaffungskosten (Cent) von `m` verkauften Einheiten zum gleitenden Durchschnittspreis
    (Kosten mal Menge durch Bestandsmenge, abgerundet). `none`: Es wird mehr verkauft, als da ist. -/
def verkauf (b : Bestand) (m : Nat) : Option (Nat × Bestand) :=
  if m ≤ b.menge then
    some (b.kosten * m / b.menge, { menge := b.menge - m, kosten := b.kosten - b.kosten * m / b.menge })
  else none

/-! ## § 3: Altbestand -/

/-- Welche Einheiten zuerst als veräußert gelten. -/
inductive Reihenfolge where
  /-- Die vor dem 1. März 2021 erworbenen Einheiten (die früher erworbenen) zuerst. -/
  | altbestandZuerst
  /-- Die nach dem 28. Februar 2021 erworbenen Einheiten zuerst. -/
  | neubestandZuerst
  deriving DecidableEq, Repr

/-- § 3 Z 1 und 2: Der Steuerpflichtige wählt (`some`), sonst gilt im Zweifel die früher erworbene
    Einheit als zuerst veräußert. -/
def massgebend (gewaehlt : Option Reihenfolge) : Reihenfolge := gewaehlt.getD .altbestandZuerst

/-! ## § 4: Bewertung laufender Einkünfte -/

/-- Woher der Kurs stammt. -/
inductive Kursquelle where
  /-- Kurswert einer Kryptowährungsbörse (§ 6 Z 3). -/
  | boerse
  /-- Kurswert eines Kryptowährungshändlers (§ 6 Z 4). -/
  | haendler
  /-- Allgemein anerkannte, unabhängige, webbasierte Kursliste. -/
  | liste
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Kurs in Cent je Einheit; zuerst die Börse, dann der Händler, dann die Liste. `none`,
    wenn keiner vorhanden ist (das regelt die Verordnung nicht). -/
def kurs (boerse haendler liste : Option Nat) : Option (Kursquelle × Nat) :=
  match boerse, haendler, liste with
  | some k, _, _ => some (.boerse, k)
  | none, some k, _ => some (.haendler, k)
  | none, none, some k => some (.liste, k)
  | none, none, none => none

/-- Zeitpunkt der Bewertung. -/
inductive Bewertungstag where
  | zuflusszeitpunkt
  | monatserster
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Bei mehr als drei Zuflüssen im Monat gilt der Tagesendkurs am Monatsersten, sofern der
    Abzugsverpflichtete nicht zum tatsächlichen Zuflusszeitpunkt bewertet (`taggenau`). -/
def bewertungstag (zufluesseImMonat : Nat) (taggenau : Bool) : Bewertungstag :=
  if 3 < zufluesseImMonat && !taggenau then .monatserster else .zuflusszeitpunkt

/-! ## Sätze -/

/-- Verbrauchte Kosten plus Restkosten sind die Gesamtkosten, wenn verkauft werden kann. -/
theorem verkauf_erhaelt_kosten (b : Bestand) (m ak : Nat) (r : Bestand)
    (h : verkauf b m = some (ak, r)) : ak + r.kosten = b.kosten := by
  unfold verkauf at h
  split at h
  · rename_i hm
    injection h with h
    injection h with h1 h2
    subst h1
    subst h2
    have : b.kosten * m / b.menge ≤ b.kosten :=
      Nat.div_le_of_le_mul (by rw [Nat.mul_comm b.menge]; exact Nat.mul_le_mul_left _ hm)
    simp only
    omega
  · simp at h

/-- Es werden nie mehr als die Gesamtkosten angesetzt. -/
theorem verkauf_hoechstens_kosten (b : Bestand) (m ak : Nat) (r : Bestand)
    (h : verkauf b m = some (ak, r)) : ak ≤ b.kosten := by
  have := verkauf_erhaelt_kosten b m ak r h
  omega

/-- Wer den ganzen Bestand verkauft, setzt alle Kosten an und behält nichts. -/
theorem verkauf_alles_verbraucht_alles (b : Bestand) (hb : 0 < b.menge) :
    verkauf b b.menge = some (b.kosten, { menge := 0, kosten := 0 }) := by
  unfold verkauf
  simp [Nat.mul_div_cancel _ hb]

/-- Man kann nicht mehr verkaufen, als da ist. -/
theorem verkauf_mehr_als_bestand (b : Bestand) (m : Nat) (h : b.menge < m) : verkauf b m = none := by
  unfold verkauf
  simp [Nat.not_le.mpr h]

/-- Der Steuerpflichtige kann die Reihenfolge wählen; ohne Wahl gilt die früher erworbene Einheit
    als zuerst veräußert. -/
theorem wahl_geht_vor (r : Reihenfolge) : massgebend (some r) = r := rfl

theorem im_zweifel_altbestand_zuerst : massgebend none = .altbestandZuerst := rfl

/-- Börse geht vor Händler und Liste, Händler vor Liste. -/
theorem kurs_vorrang (a b c d : Nat) :
    (kurs (some a) (some b) (some c)).map (·.1) = some .boerse ∧
    (kurs none (some b) (some c)).map (·.1) = some .haendler ∧
    (kurs none none (some d)).map (·.1) = some .liste := by simp [kurs]

/-- Bis zu drei Zuflüsse im Monat: immer der tatsächliche Zuflusszeitpunkt. -/
theorem bis_drei_zufluesse_zuflusszeitpunkt (n : Nat) (h : n ≤ 3) (t : Bool) :
    bewertungstag n t = .zuflusszeitpunkt := by
  have : ¬ 3 < n := by omega
  simp [bewertungstag, this]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- 0,5 BTC (500 Milli-BTC) für 10 000 Euro und 0,5 BTC für 30 000 Euro; Verkauf von 0,5 BTC
    verbraucht 20 000 Euro, es bleiben 0,5 BTC mit 20 000 Euro. -/
theorem beispiel_durchschnitt :
    verkauf (kauf (kauf { menge := 0, kosten := 0 } 500 1000000) 500 3000000) 500
      = some (2000000, { menge := 500, kosten := 2000000 }) := by decide

example : verkauf { menge := 3, kosten := 100 } 4 = none ∧
    verkauf { menge := 3, kosten := 100 } 1 = some (33, { menge := 2, kosten := 67 }) := by decide

example : verkauf { menge := 3, kosten := 100 } 3 = some (100, { menge := 0, kosten := 0 }) := by
  decide

example : kurs (some 1) (some 2) (some 3) = some (.boerse, 1) ∧
    kurs none (some 2) (some 3) = some (.haendler, 2) ∧ kurs none none (some 3) = some (.liste, 3) ∧
    kurs none none none = none := by decide

example : bewertungstag 3 false = .zuflusszeitpunkt ∧ bewertungstag 4 false = .monatserster ∧
    bewertungstag 4 true = .zuflusszeitpunkt := by decide

example : massgebend (some .neubestandZuerst) = .neubestandZuerst := by decide

end AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten
