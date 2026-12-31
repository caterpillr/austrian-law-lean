import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.OoeGO.Gemeinderat
import AustrianLawLean.OoeGO.Name

/-!
# Oö. Gemeindeordnung 1990: Größe des Gemeinderats, konstituierende Sitzung, Verzicht und Verlust des Mandats

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Gemeindeordnung 1990, Gesetzesnummer `10000288`, abgerufen am 28. Dezember 2026:
§ 18 (`LOO40026256`, seit 1. September 2025), § 19 (`LOO12003728`), § 20 (`LOO40026258`, seit 1. September 2025),
§ 22 (`LOO40002350`, seit 1. Jänner 2002), § 23 (`LOO40019326`, seit 1. Jänner 2019), § 30 (`LOO40019981`, seit 13. Juli 2019);
gelesen auch §§ 18 und 20 in den Fassungen 2019 bis 31. August 2025 (`LOO40019323`, `LOO40019325`) und § 23 vor 2019
(`LOO40013593`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 18 Abs 1:** „bis zu 400 Einwohnerinnen und Einwohnern“ 9, „401 bis 1.300 Einwohnerinnen und Einwohnern“ 13,
  „1.301 bis 2.300 Einwohnerinnen und Einwohnern“ 19, „2.301 bis 5.000 Einwohnerinnen und Einwohnern“ 25,
  „5.001 bis 7.300 Einwohnerinnen und Einwohnern“ 31, „über 7.300 Einwohnerinnen und Einwohnern“ 37.
* **§ 19 Abs 2:** „Der Gemeinderat kann mit Zweidrittelmehrheit jederzeit seine Auflösung beschließen.“
* **§ 20 Abs 1:** „so rechtzeitig einzuberufen, dass sie spätestens acht Wochen nach dem Wahltag stattfinden kann.“
* **§ 20 Abs 2:** „Sind nicht wenigstens drei Viertel der Mitglieder (Ersatzmitglieder) des Gemeinderates zur konstituierenden
  Sitzung erschienen“ „hat der bisherige Bürgermeister binnen zwei Wochen eine zweite Sitzung einzuberufen, die ohne Rücksicht auf
  die Zahl der Anwesenden beschlussfähig ist.“
* **§ 20 Abs 8:** „nur durch einen Gemeinderatsbeschluss mit einer Zweidrittelmehrheit bei Anwesenheit von mindestens drei Viertel
  der Gemeinderatsmitglieder abgeändert werden.“
* **§ 22:** „Der Verzicht ist schriftlich zu erklären und eigenhändig zu unterschreiben. Er wird mit dem Einlangen beim Gemeindeamt
  wirksam, wenn die Verzichtserklärung nicht einen späteren Zeitpunkt enthält.“ „Eine Verzichtserklärung kann nach ihrem Einlangen
  beim Gemeindeamt nicht mehr widerrufen werden.“
* **§ 23 Abs 1 Z 6:** „als Weigerung, das Mandat auszuüben, gilt ein dreimaliges aufeinanderfolgendes Fernbleiben von
  ordnungsgemäß einberufenen Sitzungen des Gemeinderates, ohne das Fernbleiben durch einen triftigen Grund rechtfertigen zu
  können.“
* **§ 23 Abs 2:** „Der Verlust des Mandats tritt in den Fällen des Abs. 1 Z 2 und 3 von Gesetzes wegen ein.“
* **§ 30 Abs 4:** „Der Verlust des Mandats tritt im Fall des Abs. 3 Z 1 und 4 von Gesetzes wegen ein.“

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag (Tag der Handlung oder der Beurteilung; bei § 18 das Jahr der Wahl des Gemeinderats) und gibt
vor dem Beginn der gelesenen Fassung `none`. Die Staffel des § 18 Abs 1 gilt nach Art V Abs 2 der Novelle LGBl 91/2018 erstmals
für die allgemeinen Wahlen 2021 (`gemeinderatGroesse`: Wahljahr ab 2021). Die Änderungen der §§ 18 und 20 im Jahr 2025 ersetzen die
Amtsverschwiegenheit durch die Geheimhaltungsverpflichtung und ändern nichts an den gerechneten Zahlen. § 30 gilt seit
13. Juli 2019.

## Lesarten

* **Einwohnerzahl.** Sie ist das kundgemachte Ergebnis zum 31. Oktober des der Wahl zweitvorangegangenen Jahres (Abs 2) und
  Eingabe.
* **Zweidrittelmehrheit.** Von den anwesenden Stimmberechtigten (§ 51); das Anwesenheitserfordernis des § 20 Abs 8 wird von den
  Mitgliedern gerechnet.
* **Weigerung nach § 23 Abs 1 Z 6.** Der Satz verlangt eine Weigerung „trotz Aufforderung durch den Bürgermeister“; die
  Fiktion dreimaligen Fernbleibens ersetzt nur die Weigerung. Nach der Gegenlesart ersetzt sie auch die Aufforderung; deshalb
  bleibt ohne Aufforderung offen, ob das Fernbleiben allein genügt.
* **Fristen.** Acht Wochen sind 56 Tage ab dem Wahltag, zwei Wochen 14 Tage ab der ersten Sitzung; fällt das Ende auf Samstag,
  Sonntag oder Feiertag, ist der folgende Werktag `offen`.

## Rechtsprechung

Suche im RIS am 28. Dezember 2026: nach Norm (`Oö. GemO 1990 §18`, `§20`, `§22`, `§23`, `§30`, Vfgh und Vwgh) kein Treffer, nach
den Worten ‚Oö. Gemeindeordnung Mandatsverlust‘ (Vfgh) vier Treffer. Keiner legt die hier gerechneten Regeln der geltenden
Fassung aus: VfGH 7. 3. 2002, WII-1/01 (ECLI:AT:VFGH:2002:WII1.2001) betrifft einen früheren Verlustgrund des § 30 (nachträgliche
Hinderung der Wählbarkeit bei Parteiaustritt), WII-2/01 und VfGH 14. 3. 1997, WII-1/96 die Abberufung (`OoeGO.Vorstand`), VfGH
10. 12. 1951, B177/51 die Niederlegung nach einer älteren Gemeindeordnung.

## Befunde

* **Ein Mandatsverzicht wird nie vor seinem Einlangen wirksam (`ooe_verzicht_nicht_vor_einlangen`).**

## Nicht modelliert

* Befristete Sonderregeln wegen der COVID-19-Pandemie (2020) zu Fristen: nicht geprüft und nicht gerechnet.
* § 18 Abs 3 (Informationsrecht), §§ 18a, 18b (Fraktionen, Ausschüsse), § 19 Abs 1 und 3 (Dauer der Funktionsperiode, sie endet
  mit der Angelobung der Nachfolger), § 20 Abs 3 bis 7 (Leitung, Gelöbnis, Reihenfolge der Wahlen), § 21 (Aufzählung der Enden).
* Ob die Aufforderung durch den Bürgermeister der Weigerung zeitlich vorausgegangen ist (§ 23 Abs 1 Z 6): nicht geprüft.
* Die Wählbarkeit nach §§ 24 Oö. Kommunalwahlordnung (Z 1 bis 3): Eingaben. Die Wertung ‚triftiger Grund‘.
* § 23 Abs 2 Sätze 2 bis 4 (Verfahren, Erkenntnis des VfGH).
-/

-- Modultabelle: §§ 18 bis 20, 22, 23, 30 Oö. GemO | `ooe_verzicht_nicht_vor_einlangen`

namespace AustrianLawLean.OoeGO.Mandat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.OoeGO.Name (zweiDrittel)

/-- Beginn der Fassungen der §§ 19, 20 und 23 (ab 2019 gelesen). -/
def beginn : Datum := ⟨2019, 1, 1⟩

/-- Beginn der Fassung des § 22. -/
def beginn22 : Datum := ⟨2002, 1, 1⟩

/-- Beginn der Fassung des § 30. -/
def beginn30 : Datum := ⟨2019, 7, 13⟩

/-! ## § 18 Abs 1: Größe des Gemeinderats -/

/-- § 18 Abs 1: Zahl der Mitglieder; `none` für Wahlen vor 2021 (Art V Abs 2 LGBl 91/2018). -/
def gemeinderatGroesse (wahljahr einwohner : Nat) : Option Nat :=
  if wahljahr < 2021 then none
  else some (if einwohner ≤ 400 then 9
    else if einwohner ≤ 1300 then 13
    else if einwohner ≤ 2300 then 19
    else if einwohner ≤ 5000 then 25
    else if einwohner ≤ 7300 then 31
    else 37)

/-- § 19 Abs 2: Selbstauflösung des Gemeinderats. Sie ist ein Beschluss und setzt daher die Beschlussfähigkeit (§ 50 Abs 1) und
die Zweidrittelmehrheit der in beschlussfähiger Anzahl Anwesenden (§ 51 Abs 1) voraus. Die Beschlussfähigkeit ist Eingabe
(etwa aus `OoeGO.Gemeinderat.beschlussfaehig`); ist sie unbekannt, bleibt das Ergebnis `offen`. -/
def selbstaufloesung (stichtag : Datum) (beschlussfaehig : Wertung) (ja anwesend : Nat) : Option Wertung :=
  seit beginn stichtag (Wertung.und beschlussfaehig (zweiDrittel ja anwesend))

/-! ## § 20: Konstituierende Sitzung -/

/-- § 20 Abs 1: Die Sitzung muss spätestens acht Wochen nach dem Wahltag stattfinden können. -/
def konstituierendRechtzeitig (wahltag sitzung : Datum) : Option Wertung :=
  seit beginn wahltag (binnenTagen wahltag sitzung 56)

/-- § 20 Abs 2: Ist die erste Sitzung beschlussfähig (wenigstens drei Viertel der Mitglieder erschienen und bis zum Ende der
Angelobung anwesend)? Die zweite Sitzung ist es ohne Rücksicht auf die Zahl. -/
def beschlussfaehigKonstituierend (stichtag : Datum) (anwesend mitglieder : Nat) (zweiteSitzung : Bool) : Option Wertung :=
  seit beginn stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend then .offen
     else Wertung.ofBool (zweiteSitzung || decide (3 * mitglieder ≤ 4 * anwesend)))

/-- § 20 Abs 2: Die zweite Sitzung ist binnen zwei Wochen einzuberufen. -/
def zweiteEinberufungRechtzeitig (erste einberufung : Datum) : Option Wertung :=
  seit beginn erste (binnenTagen erste einberufung 14)

/-- § 20 Abs 8: Änderung der Zahl der Vizebürgermeister während der Funktionsperiode. -/
def vizebuergermeisterZahlAendern (stichtag : Datum) (ja anwesend mitglieder : Nat) : Option Wertung :=
  seit beginn stichtag
    (if mitglieder < anwesend ∨ mitglieder = 0 then .offen
     else Wertung.und (zweiDrittel ja anwesend) (Wertung.ofBool (decide (3 * mitglieder ≤ 4 * anwesend))))

/-! ## § 22: Mandatsverzicht -/

/-- § 22: Tag, an dem ein Verzicht wirksam wird; `some none`, wenn er formwidrig ist (nicht schriftlich und eigenhändig
unterschrieben). `angegeben` ist ein in der Erklärung genannter Zeitpunkt. -/
def verzichtWirksam (stichtag einlangen : Datum) (schriftlich eigenhaendig : Bool) (angegeben : Option Datum) :
    Option (Option Datum) :=
  seit beginn22 stichtag
    (if !(schriftlich && eigenhaendig) then none
     else match angegeben with
       | some z => some (if Datum.lt einlangen z then z else einlangen)
       | none => some einlangen)

/-- § 22 letzter Satz: Widerruf nur vor dem Einlangen; am Tag des Einlangens ist die Reihenfolge offen. -/
def widerrufMoeglich (stichtag einlangen widerruf : Datum) : Option Wertung :=
  seit beginn22 stichtag
    (if Datum.lt widerruf einlangen then .ja else if Datum.lt einlangen widerruf then .nein else .offen)

/-! ## § 23: Mandatsverlust -/

/-- Die sechs Gründe des § 23 Abs 1. -/
inductive Grund where
  | waehlbarkeitZ1
  | waehlbarkeitZ2
  | umstandZ3
  | geloebnisVerweigertZ4
  | konstituierendeSitzungZ5
  | weigerungZ6
  deriving DecidableEq, Repr

/-- Wie der Verlust eintritt. -/
inductive Eintritt where
  | vonGesetzesWegen
  | bescheidDerLandesregierung
  deriving DecidableEq, Repr

/-- § 23 Abs 2: Z 2 und 3 wirken von Gesetzes wegen, sonst Bescheid der Landesregierung. -/
def eintritt (stichtag : Datum) (g : Grund) : Option Eintritt :=
  seit beginn stichtag
    (match g with
     | .waehlbarkeitZ2 | .umstandZ3 => .vonGesetzesWegen
     | _ => .bescheidDerLandesregierung)

/-- § 23 Abs 1 Z 6: Weigerung, das Mandat auszuüben. `verweigert`: ausdrücklich oder durch schlüssiges Verhalten verweigert
(Wertung des Falls, Eingabe); `inFolge`: Zahl der aufeinander folgenden ohne triftigen Grund versäumten Sitzungen; `triftig`: ein
triftiger Grund rechtfertigt diese Verweigerung. Ohne Aufforderung durch den Bürgermeister ist eine Verweigerung kein Grund
(`.nein`); beim bloßen dreimaligen Fernbleiben ist ohne Aufforderung offen, ob es genügt. -/
def weigerung (stichtag : Datum) (aufgefordert verweigert triftig : Bool) (inFolge : Nat) : Option Wertung :=
  seit beginn stichtag
    (if !(verweigert && !triftig || decide (3 ≤ inFolge)) then .nein
     else if aufgefordert then .ja
     else if decide (3 ≤ inFolge) then .offen else .nein)

/-- § 23 Abs 1 Z 5: Fehlen in der konstituierenden Sitzung oder Entfernen vor Ende der Angelobung ohne triftigen Grund. -/
def verlustKonstituierende (stichtag : Datum) (ferngeblieben vorEndeEntfernt triftig : Bool) : Option Wertung :=
  seit beginn stichtag (Wertung.ofBool ((ferngeblieben || vorEndeEntfernt) && !triftig))

/-! ## § 30: Mandat im Gemeindevorstand -/

/-- Die Gründe des § 30 Abs 3. -/
inductive VorstandsGrund where
  | endeGemeinderatsmandat
  | verlustStaatsbuergerschaft
  | geloebnisVerweigert
  | abberufung
  | amtsverlust
  deriving DecidableEq, Repr

/-- § 30 Abs 4: Z 1 und 4 von Gesetzes wegen, Z 2 und 3 durch Bescheid (§ 23 Abs 2 Satz 2 sinngemäß). Zum Amtsverlust
nach § 61 Abs 4 (Z 5) sagt Abs 4 nichts (`none` im Inneren). -/
def vorstandsEintritt (stichtag : Datum) (g : VorstandsGrund) : Option (Option Eintritt) :=
  seit beginn30 stichtag
    (match g with
     | .endeGemeinderatsmandat | .abberufung => some .vonGesetzesWegen
     | .verlustStaatsbuergerschaft | .geloebnisVerweigert => some .bescheidDerLandesregierung
     | .amtsverlust => none)

/-- § 30 Abs 5: Das Gemeinderatsmandat bleibt, außer im Fall des Abs 3 Z 1. -/
def gemeinderatsmandatBleibt (stichtag : Datum) (g : VorstandsGrund) : Option Bool :=
  seit beginn30 stichtag (decide (g ≠ .endeGemeinderatsmandat))

/-! ## Sätze und Beispiele -/

/-- § 18 Abs 1 an jeder Grenze. -/
theorem ooe_gemeinderat_staffel :
    gemeinderatGroesse 2021 400 = some 9 ∧ gemeinderatGroesse 2021 401 = some 13 ∧
    gemeinderatGroesse 2027 1300 = some 13 ∧ gemeinderatGroesse 2027 1301 = some 19 ∧
    gemeinderatGroesse 2027 2300 = some 19 ∧ gemeinderatGroesse 2027 2301 = some 25 ∧
    gemeinderatGroesse 2027 5000 = some 25 ∧ gemeinderatGroesse 2027 5001 = some 31 ∧
    gemeinderatGroesse 2027 7300 = some 31 ∧ gemeinderatGroesse 2027 7301 = some 37 ∧
    gemeinderatGroesse 2015 3000 = none := by decide

/-- § 18 Abs 1: Die Zahl steigt mit der Einwohnerzahl (nie fällt sie). -/
theorem ooe_gemeinderat_monoton (j a b : Nat) (h : a ≤ b) (hj : 2021 ≤ j) :
    ∀ x y, gemeinderatGroesse j a = some x → gemeinderatGroesse j b = some y → x ≤ y := by
  intro x y hx hy
  unfold gemeinderatGroesse at hx hy
  rw [ite_eq_right (by omega)] at hx hy
  simp only [Option.some.injEq] at hx hy
  subst hx hy
  repeat' split
  all_goals omega

/-- Beispiel: 1.000 Einwohner haben weniger Sitze als 8.000. -/
example : gemeinderatGroesse 2027 1000 = some 13 ∧ gemeinderatGroesse 2027 8000 = some 37 := by decide

/-- § 23 Abs 2: Bescheid braucht es genau bei den Gründen außer Z 2 und 3 (ausgewiesen: entfaltet nur `eintritt`). -/
theorem ooe_bescheid_noetig (s : Datum) (g : Grund) (hs : Datum.le beginn s = true) :
    eintritt s g = some .bescheidDerLandesregierung ↔ g ≠ .waehlbarkeitZ2 ∧ g ≠ .umstandZ3 := by
  unfold eintritt seit
  rw [ite_eq_left hs]
  cases g <;> simp

/-- § 22: Ein Verzicht wird nie vor seinem Einlangen wirksam. -/
theorem ooe_verzicht_nicht_vor_einlangen (s e w : Datum) (z : Option Datum) (sch eig : Bool)
    (h : verzichtWirksam s e sch eig z = some (some w)) : Datum.lt w e = false := by
  have hirr : ∀ d : Datum, Datum.lt d d = false := by intro d; simp [Datum.lt]
  have hasym : ∀ a b : Datum, Datum.lt a b = true → Datum.lt b a = false := by
    intro a b hab
    cases hba : Datum.lt b a with
    | false => rfl
    | true =>
      simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hab hba
      omega
  unfold verzichtWirksam seit at h
  split at h
  · simp only [Option.some.injEq] at h
    split at h
    · cases h
    · cases z with
      | none => simp only [Option.some.injEq] at h; subst h; exact hirr e
      | some z =>
        simp only [Option.some.injEq] at h
        subst h
        split
        · rename_i hlt
          exact hasym e z hlt
        · exact hirr e
  · cases h

/-- § 22: formwidrig, sofort wirksam, späterer Zeitpunkt, früherer Zeitpunkt ohne Rückwirkung. -/
example : verzichtWirksam ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true false none = some none ∧
    verzichtWirksam ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ false true none = some none ∧
    verzichtWirksam ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true true none = some (some ⟨2027, 1, 4⟩) ∧
    verzichtWirksam ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true true (some ⟨2027, 3, 1⟩) = some (some ⟨2027, 3, 1⟩) ∧
    verzichtWirksam ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true true (some ⟨2026, 3, 1⟩) = some (some ⟨2027, 1, 4⟩) ∧
    verzichtWirksam ⟨2001, 12, 31⟩ ⟨2001, 12, 31⟩ true true none = none ∧
    widerrufMoeglich ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = some .ja ∧
    widerrufMoeglich ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    widerrufMoeglich ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = some .nein := by decide +kernel

/-- § 23 Abs 1 Z 6: Zwei Sitzungen genügen nicht, drei mit Aufforderung schon; ohne Aufforderung offen. -/
example : weigerung ⟨2027, 1, 1⟩ true false false 2 = some .nein ∧ weigerung ⟨2027, 1, 1⟩ true false false 3 = some .ja ∧
    weigerung ⟨2027, 1, 1⟩ false false false 3 = some .offen ∧ weigerung ⟨2027, 1, 1⟩ false false false 0 = some .nein ∧
    weigerung ⟨2027, 1, 1⟩ true true false 0 = some .ja ∧ weigerung ⟨2027, 1, 1⟩ true true true 0 = some .nein ∧
    weigerung ⟨2027, 1, 1⟩ false true false 0 = some .nein ∧
    verlustKonstituierende ⟨2027, 1, 1⟩ false true false = some .ja ∧
    verlustKonstituierende ⟨2027, 1, 1⟩ true false true = some .nein ∧
    verlustKonstituierende ⟨2027, 1, 1⟩ false false false = some .nein := by decide +kernel

/-- § 30: Abberufung wirkt von Gesetzes wegen, das Gemeinderatsmandat bleibt. -/
example : vorstandsEintritt ⟨2027, 1, 1⟩ .abberufung = some (some .vonGesetzesWegen) ∧
    vorstandsEintritt ⟨2027, 1, 1⟩ .geloebnisVerweigert = some (some .bescheidDerLandesregierung) ∧
    vorstandsEintritt ⟨2027, 1, 1⟩ .amtsverlust = some none ∧
    gemeinderatsmandatBleibt ⟨2027, 1, 1⟩ .abberufung = some true ∧
    gemeinderatsmandatBleibt ⟨2027, 1, 1⟩ .endeGemeinderatsmandat = some false := by decide +kernel

/-- § 20: acht Wochen nach dem Wahltag (Sonntag, 26. September 2027) sind der 21. November, ein Sonntag: offen am Montag. -/
example : konstituierendRechtzeitig ⟨2027, 9, 26⟩ ⟨2027, 11, 19⟩ = some .ja ∧
    konstituierendRechtzeitig ⟨2027, 9, 26⟩ ⟨2027, 11, 22⟩ = some .offen ∧
    konstituierendRechtzeitig ⟨2027, 9, 26⟩ ⟨2027, 11, 23⟩ = some .nein ∧
    zweiteEinberufungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    zweiteEinberufungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

/-- § 20 Abs 2 und 8, § 19 Abs 2 an den Grenzen: 19 von 25 (drei Viertel: 18,75) und 18; 2/3 von 24. -/
example : beschlussfaehigKonstituierend ⟨2027, 1, 1⟩ 19 25 false = some .ja ∧
    beschlussfaehigKonstituierend ⟨2027, 1, 1⟩ 18 25 false = some .nein ∧
    beschlussfaehigKonstituierend ⟨2027, 1, 1⟩ 0 25 true = some .ja ∧
    vizebuergermeisterZahlAendern ⟨2027, 1, 1⟩ 16 24 25 = some .ja ∧
    vizebuergermeisterZahlAendern ⟨2027, 1, 1⟩ 15 24 25 = some .nein ∧
    vizebuergermeisterZahlAendern ⟨2027, 1, 1⟩ 13 18 25 = some .nein ∧
    selbstaufloesung ⟨2027, 1, 1⟩ .ja 16 24 = some .ja ∧ selbstaufloesung ⟨2027, 1, 1⟩ .ja 15 24 = some .nein ∧
    selbstaufloesung ⟨2018, 12, 31⟩ .ja 25 25 = none := by decide +kernel

/-- § 19 Abs 2 mit § 50 Abs 1: Zwei Zustimmungen von zwei Anwesenden reichen in einem Gemeinderat mit 37 Mitgliedern nicht, weil er
nicht beschlussfähig ist; unbekannte Beschlussfähigkeit lässt das Ergebnis offen. -/
example : selbstaufloesung ⟨2027, 1, 1⟩ (Gemeinderat.beschlussfaehig 2 37 true) 2 2 = some .nein ∧
    selbstaufloesung ⟨2027, 1, 1⟩ (Gemeinderat.beschlussfaehig 19 37 true) 13 19 = some .ja ∧
    selbstaufloesung ⟨2027, 1, 1⟩ .offen 13 19 = some .offen := by decide +kernel

end AustrianLawLean.OoeGO.Mandat
