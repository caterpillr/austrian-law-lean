import AustrianLawLean.FLAG.Verlaengerung

/-!
# Familienbeihilfe in den Lücken zwischen Ausbildungen (§ 2 Abs 1 lit d und e FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. FLAG 1967 § 2 (`NOR40280887`, Gesetzesnummer 10008220).

Zitate:
* **§ 2 Abs 1 lit d:** „für volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben, und volljährige Kinder, die
  erheblich behindert sind (§ 8 Abs. 5) und die das 25. Lebensjahr noch nicht vollendet haben, für vier Monate nach Abschluss der
  Schulausbildung; im Anschluss daran für volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben, und volljährige
  Kinder, die erheblich behindert sind (§ 8 Abs. 5) und die das 25. Lebensjahr noch nicht vollendet haben, bis zum Beginn einer
  weiteren Berufsausbildung, wenn die weitere Berufsausbildung zum frühestmöglichen Zeitpunkt nach Abschluss der Schulausbildung
  begonnen wird“
* **§ 2 Abs 1 lit e:** „für volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben, für die Zeit zwischen der
  Beendigung des Präsenz- oder Ausbildungs- oder Zivildienstes oder eines Freiwilligen Dienstes nach § 2 Abs. 1 lit. l sublit. aa bis
  dd und dem Beginn oder der Fortsetzung der Berufsausbildung, wenn die Berufsausbildung zum frühestmöglichen Zeitpunkt nach dem Ende
  des Präsenz- oder Ausbildungs- oder Zivildienstes oder Freiwilligen Dienstes nach § 2 Abs. 1 lit. l sublit. aa bis dd begonnen oder
  fortgesetzt wird“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Ab dem 1. Juni 2022 (§ 55 Abs 52: Fassung der lit d nach BGBl. I Nr. 220/2021). Davor geben die Funktionen `none`; die frühere lit d
(Fassung am 31. Mai 2022, `NOR40240732`, und am 31. Dezember 2017, `NOR40176587`) hatte keine vier Monate nach der Schule, sondern
knüpfte an den frühestmöglichen Beginn bzw. an einen Freiwilligendienst an.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FamLAG 1967 §2 Abs1 litd" --gericht Vwgh` (33 Treffer, 10 gezeigt), `… lite`
(28, 10 gezeigt).
* **VwGH Ra 2025/16/0072, 19. 3. 2026** (`ECLI:AT:VWGH:2026:RA2025160072.L02`): Vor Abschluss der Schulausbildung besteht kein
  Anspruch nach lit d; nach dem Stammrechtssatz (L01) muss der Abschluss nicht positiv sein. Deshalb ist `abschluss = none` ein `nein`.
* **VwGH Ra 2023/16/0125, 28. 8. 2025** (`ECLI:AT:VWGH:2025:RA2023160125.L03`): Endet ein Dienst während eines Monats, besteht der
  Anspruch für den ganzen Monat, in dem die Beendigung erfolgt ist.
* **VwGH Ra 2025/16/0072** (`ECLI:AT:VWGH:2026:RA2025160072.L08`, Stammrechtssatz 2011/16/0057): lit e verlangt den tatsächlichen
  Beginn oder die tatsächliche Fortsetzung der Ausbildung.
* **VwGH Ra 2024/16/0039, 28. 4. 2025** (`ECLI:AT:VWGH:2025:RA2024160039.L02`): Ob zum frühestmöglichen Zeitpunkt begonnen wird,
  ist nach dem Anspruchszeitraum zu prüfen (Betrachtung im Nachhinein). Ist der Beginn noch offen, ist das Ergebnis hier `offen`.

## Lesarten

* Der erste Monat ist der Monat des Tages nach dem Abschluss bzw. nach dem Dienstende (Ende am Monatsletzten: erst der Folgemonat;
  Ra 2023/16/0125 zu lit e; für lit d Analogie).
* „für vier Monate nach Abschluss“: bis zum Ablauf des Monats, in den der Tag vier Monate nach dem Abschluss fällt
  (`monatVon abschluss + 4`, § 10 Abs 2).
* Der Monat, in dem die weitere Ausbildung beginnt, zählt noch zur Lücke (§ 10 Abs 2: Anspruch bis zum Ablauf des Monats).

## Befunde

* **Vier Monate ohne Folgeausbildung (`litD_vier_monate_ohne_folge`):** In den ersten vier Monaten nach dem Abschluss kommt es auf
  keine weitere Ausbildung an.
* **Ende am Monatsletzten (`litE_ende_am_monatsletzten`):** Endet der Zivildienst am 30. Juni, zählt der Juni nicht.

## Nicht modelliert

* Die Verlängerung nach § 2 Abs 9 lit c und d (COVID-19) außer der offenen Antwort bei überschrittener Altersgrenze.
* Was eine Schulausbildung, Berufsausbildung oder der frühestmögliche Zeitpunkt ist (VwGH Ra 2025/16/0072: Eingabe `fruehestmoeglich`).
* Lit l (`FLAG/Freiwilligendienst.lean`), die Lücke nach einem Lehrabschluss und die Haushaltszugehörigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 lit d, e FLAG 1967: vier Monate nach der Schule, Lücke nach Präsenz- oder Zivildienst | `litD_vier_monate_ohne_folge`, `litE_ende_am_monatsletzten`, `litD_nach_vier_monaten_ohne_folge_nein`

namespace AustrianLawLean.FLAG.Ueberbrueckung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FLAG.Kalender
  AustrianLawLean.FLAG.Verlaengerung

/-- Die weitere Ausbildung nach der Schule bzw. nach dem Dienst. -/
inductive Folge where
  /-- Begonnen oder fortgesetzt am Tag `beginn`. -/
  | begonnen (beginn : Datum) (fruehestmoeglich : Wertung)
  /-- Noch nicht begonnen, die Betrachtung im Nachhinein steht aus. -/
  | nochNicht
  /-- Keine weitere Ausbildung. -/
  | keine
  deriving DecidableEq

/-- Deckel der Altersgrenze: 24, für erheblich behinderte Kinder in lit d 25. -/
def mitAltersgrenze (l : Lage) (grenze : Nat) (w : Wertung) : Option Wertung :=
  if l.stichtag.lt abFassung then none
  else if l.bis grenze then some w
  else some (if l.covidMoeglich && w != .nein then .offen else .nein)

/-- Die Lücke bis zur weiteren Ausbildung im Monat `k`: nur, wenn sie noch nicht begonnen hat (ihr Beginnmonat zählt noch) und zum
    frühestmöglichen Zeitpunkt beginnt. -/
def luecke (k : Nat) : Folge → Wertung
  | .begonnen beginn w => if k ≤ monatVon beginn then w else .nein
  | .nochNicht => .offen
  | .keine => .nein

/-- § 2 Abs 1 lit d FLAG. `abschluss = none`: die Schulausbildung ist nicht abgeschlossen. Ab dem Monat nach dem Tag des Abschlusses
    bis einschließlich vier Monate danach ohne weitere Bedingung; danach bis zum Beginn einer weiteren Berufsausbildung, wenn diese zum
    frühestmöglichen Zeitpunkt begonnen wird. -/
def litD (l : Lage) (erheblichBehindert : Bool) (abschluss : Option Datum) (folge : Folge) : Option Wertung :=
  let grenze := if erheblichBehindert then 25 else 24
  let w := match abschluss with
    | none => Wertung.nein
    | some a =>
      if l.monat < monatVon (Datum.folgetag a) then .nein
      else if l.monat ≤ monatVon a + 4 then .ja
      else luecke l.monat folge
  mitAltersgrenze l grenze w

/-- § 2 Abs 1 lit e FLAG: Lücke zwischen dem Ende des Präsenz-, Ausbildungs- oder Zivildienstes (oder Freiwilligendienstes nach lit l)
    und dem Beginn oder der Fortsetzung der Berufsausbildung. Deckel 24 auch für behinderte Kinder. -/
def litE (l : Lage) (dienstEnde : Datum) (folge : Folge) : Option Wertung :=
  mitAltersgrenze l 24 (if l.monat < monatVon (Datum.folgetag dienstEnde) then .nein else luecke l.monat folge)

/-! ## Sätze -/

/-- **Satz (vier Monate ohne Bedingung):** Für jede Folgeausbildung, auch für keine, besteht lit d in jedem Monat ab dem Monat nach dem
    Tag des Abschlusses bis zum vierten Monat danach, solange die Altersgrenze es zulässt und ab dem 1. Juni 2022. -/
theorem litD_vier_monate_ohne_folge (l : Lage) (b : Bool) (a : Datum) (f : Folge)
    (hf : l.stichtag.lt abFassung = false) (hg : l.bis (if b then 25 else 24) = true)
    (h1 : monatVon (Datum.folgetag a) ≤ l.monat) (h2 : l.monat ≤ monatVon a + 4) :
    litD l b (some a) f = some .ja := by
  have h1' : ¬ l.monat < monatVon (Datum.folgetag a) := by omega
  simp [litD, mitAltersgrenze, hf, hg, h1', h2]

/-- **Satz:** Nach den vier Monaten besteht ohne weitere Ausbildung kein Anspruch nach lit d (auch nicht bei offener COVID-19-Frage). -/
theorem litD_nach_vier_monaten_ohne_folge_nein (l : Lage) (b : Bool) (a : Datum)
    (hf : l.stichtag.lt abFassung = false) (h : monatVon a + 4 < l.monat) :
    litD l b (some a) .keine = some .nein := by
  have h2 : ¬ l.monat ≤ monatVon a + 4 := by omega
  simp [litD, mitAltersgrenze, hf, h2, luecke]

/-- **Befund (Ende am Monatsletzten):** Endet der Zivildienst am 30. Juni 2026 und beginnt das Studium zum frühestmöglichen Zeitpunkt
    am 1. Oktober 2026, so besteht lit e von Juli bis Oktober, nicht für Juni. Endet er am 29. Juni, zählt auch der Juni. -/
theorem litE_ende_am_monatsletzten :
    let l (s : Datum) : Lage := ⟨.amGeburtstag, ⟨2004, 3, 15⟩, s, false⟩
    let f : Folge := .begonnen ⟨2026, 10, 1⟩ .ja
    litE (l ⟨2026, 6, 1⟩) ⟨2026, 6, 30⟩ f = some .nein ∧
    litE (l ⟨2026, 7, 1⟩) ⟨2026, 6, 30⟩ f = some .ja ∧
    litE (l ⟨2026, 10, 1⟩) ⟨2026, 6, 30⟩ f = some .ja ∧
    litE (l ⟨2026, 11, 1⟩) ⟨2026, 6, 30⟩ f = some .nein ∧
    litE (l ⟨2026, 6, 1⟩) ⟨2026, 6, 29⟩ f = some .ja := by
  decide

/-- Beispiele zu lit d (Matura am 15. Juni 2026): Juni ja (Tag danach im Juni), Oktober ja, November nur bei Studienbeginn zum
    frühestmöglichen Zeitpunkt; ohne Abschluss nie; 24-Jährige nur bei erheblicher Behinderung; vor dem 1. Juni 2022 `none`;
    Abschluss am 30. Juni zählt erst ab Juli. -/
example :
    let l (s : Datum) : Lage := ⟨.amGeburtstag, ⟨2007, 3, 15⟩, s, false⟩
    let a : Option Datum := some ⟨2026, 6, 15⟩
    let f : Folge := .begonnen ⟨2027, 3, 1⟩ .ja
    litD (l ⟨2026, 6, 20⟩) false a .keine = some .ja ∧
    litD (l ⟨2026, 10, 31⟩) false a .keine = some .ja ∧
    litD (l ⟨2026, 11, 1⟩) false a .keine = some .nein ∧
    litD (l ⟨2026, 11, 1⟩) false a f = some .ja ∧
    litD (l ⟨2027, 3, 1⟩) false a f = some .ja ∧
    litD (l ⟨2027, 4, 1⟩) false a f = some .nein ∧
    litD (l ⟨2026, 11, 1⟩) false a (.begonnen ⟨2027, 3, 1⟩ .nein) = some .nein ∧
    litD (l ⟨2026, 11, 1⟩) false a .nochNicht = some .offen ∧
    litD (l ⟨2026, 6, 20⟩) false none .keine = some .nein ∧
    litD (l ⟨2026, 6, 20⟩) false (some ⟨2026, 6, 30⟩) .keine = some .nein ∧
    litD ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 7, 1⟩, false⟩ false a .keine = some .nein ∧
    litD ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 7, 1⟩, false⟩ true a .keine = some .ja ∧
    litE ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 7, 1⟩, false⟩ ⟨2026, 6, 1⟩ f = some .nein ∧
    litD (l ⟨2022, 5, 31⟩) false (some ⟨2022, 4, 15⟩) .keine = none := by
  decide

end AustrianLawLean.FLAG.Ueberbrueckung
