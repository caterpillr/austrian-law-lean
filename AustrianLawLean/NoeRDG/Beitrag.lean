import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NoeRDG.Rettungsdienst

/-!
# NÖ Rettungsdienstgesetz 2017: Gemeindebeitrag, Kostenersatzpflichtige, Vierwochenfrist, Übergang (§§ 10, 11, 14 NÖ RDG)

Fassung: RIS, Landesrecht Niederösterreich, abgefragt am 25. Dezember 2026 (Gesetzesnummer `20001142`), CC BY 4.0. Dokumentnummern:
§ 10 (`LNO40049799`, seit 1. Jänner 2021; davor `LNO40021531`), § 11 (`LNO40049800`, seit 1. Jänner 2021; davor `LNO40021532`),
§ 14 (`LNO40049803`).

## Geltungsbeginn

§§ 10 und 11 gelten in den verwendeten Fassungen seit 1. Jänner 2021 (§ 14 Abs 9); davor zahlte die Gemeinde
den Rettungsdienstbeitrag an ihre Vertragsorganisation und schrieb den Kostenersatz selbst mit Bescheid vor; für diese Zeit antwortet
das Modell `none`. § 14 Abs 3 und 4 betreffen die
Übergangszeit ab dem Inkrafttreten am 1. Jänner 2017.

Zitate:
* **§ 10 Abs 1 NÖ RDG:** „Der NÖ Krankenanstaltensprengel hat für das Jahr 2021 einen Beitrag zum regionalen Rettungs- und
  Krankentransportdienst im Ausmaß einer zusätzlichen Steigerung der Beiträge gemäß § 72 Abs. 1 und 4 NÖ KAG, LGBl. 9440, des Jahres
  2020 in Höhe von 4,2 % zu leisten. Dieser Beitrag zum regionalen Rettungs- und Krankentransportdienst erhöht sich für die Folgejahre
  jeweils um den Faktor, der gemäß § 70 Abs. 3 NÖ KAG, LGBl. 9440, festgelegt wurde.“
* **§ 10 Abs 2 NÖ RDG (Auszug):** „monatlich je ein Zwölftel jenes Betrages dem NÖ Krankenanstaltensprengel zu leisten, der vom
  Ausschuss des NÖ Krankenanstaltensprengels anhand des für die Beitragsleistung veranschlagten Erfordernisses“
* **§ 11 Abs 3 NÖ RDG:** „Wird der Kostenersatz nach Aufforderung nicht innerhalb von vier Wochen entrichtet, ist der Kostenersatz mit
  Bescheid vorzuschreiben. Kostenersatzpflichtig sind diejenigen, für die die Hilfeleistung durchgeführt wurde oder die nach dem
  bürgerlichen Recht für diese zum Unterhalt verpflichtet sind.“
* **§ 14 Abs 3 NÖ RDG (Auszug):** „Rettungsorganisationen, die am 31. Dezember 2016 über einen Vertrag mit dem Land zur Besorgung des
  überregionalen Rettungsdienstes oder der Flugrettung verfügen, gelten als anerkannt im Sinne des § 7“
* **§ 14 Abs 4 NÖ RDG (Satz 2):** „Sie dürfen diese Tätigkeiten bis 31. Dezember 2017 weiterhin ausüben.“

Nicht gelesen und nicht zitiert: §§ 70 und 72 NÖ KAG, die Verordnungen nach § 11 Abs 2 und die Materialien.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 im RIS mit der Norm ‚RettungsdienstG NÖ‘ (Vwgh, Lvwg), siehe `NoeRDG.Rettungsdienst`: keine der
angesehenen Rechtssätze betrifft Beitrag, Kostenersatzpflichtige oder Übergang.

## Befunde

* **Folge der Rundungs-Lesart (`raten_rest`):** § 10 Abs 2 nennt nur „je ein Zwölftel“. Rundet man jede Rate ab (Lesart des
  Modells), bleiben zwölf Raten höchstens 11 Cent unter dem festgesetzten Betrag.
* **Kein Bescheid vor Ablauf der vier Wochen (`noe_bescheid_grenze`):** Fällt das Ende auf einen freien Tag, ist bis zum nächsten Werktag
  offen, ob schon vorzuschreiben ist.

## Nicht modelliert

* § 10 Abs 1: der Faktor nach § 70 Abs 3 NÖ KAG (Eingabe in Hundertsteln eines Prozents, als Erhöhung gelesen) und die Beiträge nach
  § 72 NÖ KAG (Eingabe). Abs 2: die Festsetzung durch den Ausschuss (Eingabe) und die Berücksichtigung der Überschüsse; Abs 3 und 4.
* § 11 Abs 2 (Verordnung), Abs 3: die Unterhaltspflicht nach bürgerlichem Recht selbst (Eingabe).
* § 14 Abs 5 bis 11 (Vertragsanpassung, Verordnungen, Vertragsübernahme).
-/
-- Modultabelle: §§ 10, 11, 14 NÖ RDG (Gemeindebeitrag, Kostenersatzpflicht, Übergang) | `beitrag_nie_unter_2021`, `raten_rest`, `noe_bescheid_grenze`, `vertragsorganisation_grenze`

namespace AustrianLawLean.NoeRDG.Beitrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.NoeRDG.Rettungsdienst

/-! ## Beitrag (§ 10) -/

/-- § 10 Abs 1 Satz 1: 4,2 v.H. der Beiträge nach § 72 Abs 1 und 4 NÖ KAG des Jahres 2020 (in Cent), abgerundet (Lesart). -/
def beitrag2021Cent (basis2020Cent : Nat) : Nat := basis2020Cent * 42 / 1000

/-- § 10 Abs 1 Satz 2: Für jedes Folgejahr erhöht sich der Beitrag um den Faktor des Jahres, hier als Erhöhung in Hundertsteln eines
Prozents (`200` heißt 2 v.H.), je Jahr abgerundet (Lesart). Die Liste enthält die Faktoren der Jahre ab 2022. -/
def beitragCent (basis2020Cent : Nat) (faktoren : List Nat) : Nat :=
  faktoren.foldl (fun b f => b + b * f / 10000) (beitrag2021Cent basis2020Cent)

/-- Kein Folgejahr senkt den Beitrag, wenn man den „Faktor“ als nicht negative Erhöhung liest (Lesart; `faktoren : List Nat`). -/
theorem beitrag_nie_unter_2021 (basis : Nat) (fs : List Nat) : beitrag2021Cent basis ≤ beitragCent basis fs := by
  unfold beitragCent
  generalize beitrag2021Cent basis = s
  induction fs generalizing s with
  | nil => exact Nat.le_refl s
  | cons f fs ih => exact Nat.le_trans (Nat.le_add_right _ _) (ih (s + s * f / 10000))

/-- § 10 Abs 1: der Beitrag eines bestimmten Jahres (Stichtag der Frage). Vor 2021 gibt es ihn nicht; `faktoren` braucht genau einen
Faktor je Folgejahr, sonst fehlt eine Angabe (`none`). -/
def beitragImJahr (stichtagJahr basis2020Cent : Nat) (faktoren : List Nat) : Option Nat :=
  if 2021 ≤ stichtagJahr ∧ 2021 + faktoren.length = stichtagJahr then some (beitragCent basis2020Cent faktoren) else none

theorem beitragImJahr_grenze :
    beitragImJahr 2020 100000000 [] = none ∧ beitragImJahr 2021 100000000 [] = some 4200000 ∧
      beitragImJahr 2022 100000000 [200] = some 4284000 ∧ beitragImJahr 2023 100000000 [200] = none := by decide

/-- Beispiel: Basis 1 000 000,00 Euro ergibt 2021 42 000,00 Euro, 2022 bei 2 v.H. 42 840,00 Euro. -/
theorem noe_beitrag_beispiel : beitrag2021Cent 100000000 = 4200000 ∧ beitragCent 100000000 [200] = 4284000 := by decide

example : beitrag2021Cent 100000000 ≤ beitragCent 100000000 [200, 300] := beitrag_nie_unter_2021 _ _

/-- § 10 Abs 2: die monatliche Leistung ist je ein Zwölftel, abgerundet (Lesart). -/
def monatsrateCent (jahrCent : Nat) : Nat := jahrCent / 12

/-- Die zwölf Raten liegen höchstens 11 Cent unter dem festgesetzten Jahresbetrag und nie darüber. -/
theorem raten_rest (j : Nat) : 12 * monatsrateCent j ≤ j ∧ j < 12 * monatsrateCent j + 12 := by
  unfold monatsrateCent; omega

example : 12 * monatsrateCent 1000000 ≤ 1000000 := (raten_rest 1000000).1

/-! ## Kostenersatzpflicht und Vierwochenfrist (§ 11 Abs 3) -/

/-- Wer nach § 11 Abs 3 Satz 2 Kostenersatz schuldet. -/
inductive Rolle where
  /-- Die Person, für die die Hilfeleistung durchgeführt wurde. -/
  | empfaenger
  /-- Die nach bürgerlichem Recht für diese unterhaltspflichtige Person. -/
  | unterhaltspflichtig
  | andere
  deriving DecidableEq, Repr

/-- § 11 Abs 3 Satz 2 mit den Ausnahmen des Abs 4: Empfängerin oder Unterhaltspflichtige, nicht, wenn Dritte den ganzen Betrag
ersetzen (`vollVonDrittenErsetzt`) oder der Patient auf dem Weg zum Krankenhaus verstorben ist. Ersetzen Dritte nur einen Teil,
bleibt die Pflicht für den Rest (Betrag: `Rettungsdienst.ersatzBetrag`). -/
def ersatzpflichtig (tag : Datum) (r : Rolle) (vollVonDrittenErsetzt aufDemWegVerstorben : Bool) : Option Bool :=
  geltend tag (!vollVonDrittenErsetzt && !aufDemWegVerstorben && (match r with
    | .empfaenger => true
    | .unterhaltspflichtig => true
    | .andere => false))

/-- Ausgewiesen (entfaltet die Definition). -/
theorem ersatzpflichtig_grenze :
    ersatzpflichtig ⟨2026, 6, 1⟩ .unterhaltspflichtig false false = some true ∧
      ersatzpflichtig ⟨2026, 6, 1⟩ .andere false false = some false ∧
      ersatzpflichtig ⟨2026, 6, 1⟩ .empfaenger true false = some false ∧
      ersatzpflichtig ⟨2026, 6, 1⟩ .empfaenger false true = some false ∧
      ersatzpflichtig ⟨2020, 12, 31⟩ .empfaenger false false = none ∧
      ersatzpflichtig ⟨2021, 1, 1⟩ .empfaenger false false = some true := by decide

/-- Kein Widerspruch zum Betrag (§ 11 Abs 4): Wo die Pflicht wegen voller Drittzahlung oder Tod entfällt, ist der Betrag null. -/
theorem keine_pflicht_ohne_betrag (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (r : Rolle) (k d : Nat) (v : Bool)
    (h : k ≤ d ∨ v = true) :
    ersatzBetrag tag k d v = some 0 ∧ ersatzpflichtig tag r (decide (k ≤ d)) v = some false := by
  rcases h with h | h
  · refine ⟨?_, by simp [ersatzpflichtig, geltend, hg, h]⟩
    cases v
    · exact ersatz_drittzahlung_voll tag hg k d h
    · simp [ersatzBetrag, geltend, hg]
  · subst h
    exact ⟨by simp [ersatzBetrag, geltend, hg], by simp [ersatzpflichtig, geltend, hg]⟩

/-- § 11 Abs 3 Satz 1: das Ende der vier Wochen (28 Tage) ab dem Tag der Aufforderung; der freie Tag am Ende rückt nach dem Text
nicht ausdrücklich. -/
def fristEnde (aufforderung : Datum) : Datum := aufforderung.plusTage 28

/-- § 11 Abs 3 Satz 1: Ist mit Bescheid vorzuschreiben? `aufforderung` ist der Tag, an dem die Frist beginnt (Eingabe), `zahltag` der Tag
der Zahlung (`none`: nicht gezahlt). Geprüft wird die Zahlung innerhalb der vier Wochen: `ja`, wenn die Frist abgelaufen und bis `heute` nicht
gezahlt ist; `offen`, wenn die Zahlung zwischen den beiden Enden liegt und nach verspäteter Zahlung: Ob dann noch ein Bescheid ergeht,
sagt der Text nicht. § 11 Abs 4 (Drittzahlung, Tod) prüft die Funktion nicht. -/
def bescheidFaellig (aufforderung heute : Datum) (zahltag : Option Datum) : Option Wertung :=
  geltend aufforderung <|
    let ende := fristEnde aufforderung
    let abgelaufen := (rechtzeitigMitOderOhneVerschiebung ende heute).nicht
    match zahltag with
    | none => abgelaufen
    | some z =>
      match rechtzeitigMitOderOhneVerschiebung ende z with
      | .ja => .nein
      | .offen => abgelaufen.und .offen
      | .nein => if Datum.lt heute z then abgelaufen else abgelaufen.und .offen

/-- Aufforderung am 2. März 2026 (Montag), Ende Montag, 30. März 2026; Zahlung am Ende ist rechtzeitig, Zahlung danach nicht. -/
theorem noe_bescheid_grenze :
    bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none = some .nein ∧
      bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none = some .ja ∧
      bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 4, 7⟩ (some ⟨2026, 3, 30⟩) = some .nein ∧
      bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 4, 7⟩ (some ⟨2026, 4, 6⟩) = some .offen ∧
      bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 6⟩) = some .ja := by decide +kernel

/-- Aufforderung am 7. März 2026: Ende Samstag, 4. April 2026, vor Ostern; bis Dienstag, 7. April, offen. -/
theorem bescheid_ende_samstag :
    bescheidFaellig ⟨2026, 3, 7⟩ ⟨2026, 4, 4⟩ none = some .nein ∧
      bescheidFaellig ⟨2026, 3, 7⟩ ⟨2026, 4, 7⟩ none = some .offen ∧
      bescheidFaellig ⟨2026, 3, 7⟩ ⟨2026, 4, 8⟩ none = some .ja := by decide +kernel

/-! ## Übergang (§ 14 Abs 3 und 4) -/

/-- § 14 Abs 3: Organisationen mit Vertrag mit dem Land (überregionaler Dienst oder Flugrettung) am 31. Dezember 2016 gelten als
anerkannt. Ab dem Inkrafttreten am 1. Jänner 2017. `false` heißt nur: nicht kraft § 14 Abs 3 anerkannt. -/
def giltAlsAnerkannt (tag : Datum) (vertragMitLand31122016 : Bool) : Option Bool :=
  if Datum.le ⟨2017, 1, 1⟩ tag then some vertragMitLand31122016 else none

/-- § 7 Abs 1 und § 14 Abs 4: Steht das Fehlen der Anerkennung der Tätigkeit nicht entgegen? Organisationen mit Vertrag nur mit
einer Gemeinde dürfen die Tätigkeit bis 31. Dezember 2017 weiter ausüben, danach braucht es die Anerkennung (§ 7). `true` heißt
nur das; ob Bedingungen, Auflagen oder der Sprengelvertrag entgegenstehen, ist nicht geprüft. -/
def taetigkeitNichtGehindert (tag : Datum) (vertragMitGemeinde31122016 anerkannt : Bool) : Option Bool :=
  if Datum.le ⟨2017, 1, 1⟩ tag then
    some (anerkannt || (vertragMitGemeinde31122016 && Datum.le tag ⟨2017, 12, 31⟩))
  else none

theorem vertragsorganisation_grenze :
    taetigkeitNichtGehindert ⟨2017, 12, 31⟩ true false = some true ∧ taetigkeitNichtGehindert ⟨2018, 1, 1⟩ true false = some false ∧
      taetigkeitNichtGehindert ⟨2018, 1, 1⟩ false true = some true ∧ taetigkeitNichtGehindert ⟨2016, 12, 31⟩ true true = none := by decide

example : giltAlsAnerkannt ⟨2026, 1, 1⟩ true = some true ∧ giltAlsAnerkannt ⟨2026, 1, 1⟩ false = some false ∧
    giltAlsAnerkannt ⟨2016, 12, 31⟩ true = none := by decide

/-- Am Tag des Inkrafttretens wird schon geantwortet. -/
example : taetigkeitNichtGehindert ⟨2017, 1, 1⟩ true false = some true := by decide

end AustrianLawLean.NoeRDG.Beitrag
