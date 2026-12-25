import AustrianLawLean.Landesverfassung.Tabelle
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.NRWO.Wahlrecht

/-!
# Wahlrecht zum Landtag: Wahlalter und Wahlperiode in den neun Landesverfassungen (Art 95 B-VG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Bundesrecht: Art 95 B-VG `NOR40180898`, Art 26 B-VG
`NOR40188240`. Landesrecht je Land (Gesetzesnummer, Dokumentnummer der Bestimmung, geltend seit): siehe die Zellen der Tabellen
`aktivesWahlalter`, `passivesWahlalter` und `wahlperiode`. Eine künftige Fassung (ab 1. 1. 2027 oder später) dieser Bestimmungen gibt es
am Stichtag nicht.

**Bundesrecht, Art 95 Abs 2 B-VG:** „Die Landtagswahlordnungen dürfen die Bedingungen des Wahlrechtes und der Wählbarkeit nicht enger
ziehen als die Bundesverfassung für Wahlen zum Nationalrat und die Bedingungen der Wählbarkeit nicht weiter ziehen als die
bundesgesetzlichen Bestimmungen für Wahlen zum Nationalrat.“
**Art 26 Abs 1 B-VG:** „[…] Wahlrechtes der Männer und Frauen, die am Wahltag das 16. Lebensjahr vollendet haben […]“. **Art 26 Abs 4
B-VG:** „Wählbar sind die zum Nationalrat Wahlberechtigten, die am Stichtag die österreichische Staatsbürgerschaft besitzen und am Wahltag
das 18. Lebensjahr vollendet haben.“ (Die Nationalratsseite steht in `NRWO.Wahlrecht`.)

**Landesrecht, Wortlaut des Wahlalters** (jeweils im Verfassungstext des Landes):
* **Oberösterreich, Art 16 Abs 2:** „Wahlberechtigt sind alle männlichen und weiblichen Landesbürger, die spätestens am Tag der Wahl das
  16. Lebensjahr vollenden und vom Wahlrecht nicht ausgeschlossen sind.“ **Abs 3:** „Wählbar sind alle männlichen und weiblichen
  Landesbürger, die spätestens am Tag der Wahl das 18. Lebensjahr vollenden […]“. **Art 18 Abs 1:** sechs Jahre.
* **Tirol, Art 17 Abs 2 lit a:** „[…] alle Landesbürger, die spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben und vom
  Wahlrecht nicht ausgeschlossen sind […]“. **Abs 3:** „Zum Landtag wählbar ist jeder nach Abs. 2 lit. a zum Landtag Wahlberechtigte, der
  spätestens am Tag der Wahl das 18. Lebensjahr vollendet hat.“
* **Steiermark, Art 10 Abs 1:** „[…] Verhältniswahlrechts aller Landesbürgerinnen und Landesbürger gewählt werden, die am Wahltag das
  16. Lebensjahr vollendet haben.“ **Abs 4:** „Wählbar ist jede/jeder Wahlberechtigte, die/der am Wahltag das 18. Lebensjahr vollendet hat.“
* **Salzburg, Art 6 Abs 2:** „Wahlberechtigt sind alle österreichischen Staatsbürger, die spätestens am Tag der Wahl das 16. Lebensjahr
  vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und […]“. **Abs 3:** „Wählbar sind alle Wahlberechtigten gemäß Art 6 Abs 2
  Z 1, die am Tag der Wahl das 18. Lebensjahr vollendet haben.“
* **Vorarlberg, Art 13 Abs 2:** „[…] wer […] spätestens am Wahltag oder am Tag der Abstimmung das 16. Lebensjahr vollendet hat.“
  **Abs 5:** „Wählbar ist jeder wahlberechtigte Landesbürger, der spätestens am Wahltag das 18. Lebensjahr vollendet hat.“
* **Burgenland, Art 10 Abs 3:** „Wahlberechtigt sind alle Landesbürgerinnen und Landesbürger, die am Wahltag das 16. Lebensjahr vollendet
  haben und vom Wahlrecht nicht ausgeschlossen sind.“ **Abs 4:** „Wählbar sind alle Wahlberechtigten, die am Wahltag das 18. Lebensjahr
  vollendet haben.“
* **Kärnten, Art 9 Abs 2 K-LVG:** „Die näheren Bestimmungen über das aktive und passive Wahlrecht und über das Wahlverfahren sind durch
  Landesgesetz zu treffen.“ Das Wahlalter steht nicht im Verfassungstext.
* **Niederösterreich, Art 8 Abs 4 NÖ LV 1979:** „Das Wahlrecht, die Wählbarkeit, die Bildung von Wahlkreisen […] sind durch
  Landesverfassungsgesetz (Landtagswahlordnung) zu regeln.“ Das Wahlalter steht nicht im Verfassungstext.
* **Wien, § 10 Abs 1 WStV:** „Die Mitglieder des Gemeinderates werden auf Grund des gleichen, unmittelbaren, geheimen und persönlichen
  Verhältniswahlrechtes aller nach der Wiener Gemeindewahlordnung 1996 wahlberechtigten Gemeindemitglieder gewählt.“ Das Wahlalter steht
  nicht im Verfassungstext. **§ 13 Abs 1:** „Die Mitglieder des Gemeinderates werden auf fünf Jahre gewählt.“ (Im Fall Wiens ist
  die Wahlperiode des Gemeinderates auch die Gesetzgebungsperiode des Landtages, § 113 Abs 2.)

Die Wahlperiode (Gesetzgebungsperiode) beträgt in allen anderen Ländern fünf Jahre: Burgenland Art 12, Kärnten Art 14, Niederösterreich
Art 9, Salzburg Art 14, Steiermark Art 12, Tirol Art 18, Vorarlberg Art 16 (jeweils im Verfassungstext, Dokumentnummern in der Tabelle).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zum Wahlalter bei Landtagswahlen abgefragt; die Frage, ob eine Landesverfassung das Wahlalter niedriger ansetzen darf
als Art 26 Abs 1 B-VG, beantwortet der Wortlaut des Art 95 Abs 2 B-VG („nicht enger ziehen“), nicht eine Entscheidung.

## Befunde

* **Wo das Wahlalter im Verfassungstext steht, beträgt es 16 und 18 (`aktiv_ist_16_wo_geregelt`, `passiv_ist_18_wo_geregelt`):** Das gilt
  in sechs Ländern (Burgenland, Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg). In Kärnten, Niederösterreich und Wien steht
  das Wahlalter nicht im Verfassungstext, sondern in der Landtagswahlordnung beziehungsweise der Gemeindewahlordnung; das Modell sagt
  dann „nicht im Verfassungstext“ (`Wahlrechtsurteil.nichtImVerfassungstext`) und rät nicht.
* **Auch Kärnten, Niederösterreich und Wien (`wahlordnungZulaessig_iff`):** Kein Land darf für den Landtag mehr als 16 Jahre
  verlangen, auch wo die Zahl nur in der Wahlordnung steht.
* **Art 95 Abs 2 B-VG begrenzt die Länder nach oben (`aktiv_hoechstens_16`, `passiv_hoechstens_18`):** Kein Land darf das aktive
  Wahlalter über 16 und das passive über 18 anheben. Die Tabelle erfüllt das (`tabelle_erfuellt_art_95`). Die zweite Hälfte des Absatzes
  („nicht weiter ziehen als die bundesgesetzlichen Bestimmungen“) betrifft die Wählbarkeit nach der Nationalrats-Wahlordnung: § 41 Abs 1 NRWO
  verlangt ebenfalls 18 Jahre am Tag der Wahl, das Alter ist also in beiden Hälften dasselbe; die übrigen Bedingungen der Wählbarkeit (Ausschluss nach
  Verurteilung, Staatsbürgerschaft) sind nicht modelliert.
* **Wer nach Art 26 B-VG nationalratswahlberechtigt ist, ist es auch bei jedem Landtag, wo das Wahlalter im Verfassungstext steht
  (`nationalrat_dann_landtag`):** Das folgt aus der Obergrenze 16 und der Monotonie der Geburtstage.
* **Zählung des Alters:** Alle Landesverfassungen sagen „am Wahltag“ beziehungsweise „spätestens am Tag der Wahl“ vollendet. Das Modell
  verwendet `vollendetAmAnfang` (Konvention: Das Lebensjahr ist mit Beginn des Geburtstages vollendet, VwGH 95/08/0240; Grundlage
  `Grundlagen.Lebensalter`). Das ist eine Lesart und ausgewiesen; ein Geburtstag am Wahltag zählt also.
* **Wahlperiode (`wahlperiode`):** fünf Jahre, nur in Oberösterreich sechs (`nur_ooe_sechs_jahre`).

**Annahmen:** Das Urteil prüft nur das Alter. Staatsbürgerschaft oder Landesbürgerschaft, Hauptwohnsitz und Ausschluss vom Wahlrecht
sind nicht modelliert.

## Nicht modelliert

* Ausschluss vom Wahlrecht und von der Wählbarkeit (nur nach gerichtlicher Verurteilung, Art 26 Abs 5 B-VG), Wählbarkeit der Unionsbürger
  in der Gemeinde, Auslandsösterreicher (Art 95 Abs 1 Satz 3 B-VG), Wahlpflicht, Wahlkreise, Mandatsverteilung.
* Der Beginn und das Ende der Wahlperiode (Zusammentritt des Landtages, Angelobung) und ihre Berechnung aus einem Datum: Der
  Verfassungstext nennt nur die Dauer. Die Auflösung vor Ablauf behandelt `Landesverfassung.Aufloesung`.
* Die Landtagswahlordnungen von Kärnten, Niederösterreich und Wien (Wahlalter).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 95 Abs 2, Art 26 B-VG; Wahlalter (16 und 18) und Wahlperiode in den Landesverfassungen (Kärnten, Niederösterreich und Wien: nicht im Verfassungstext) | `aktiv_ist_16_wo_geregelt`, `passiv_ist_18_wo_geregelt`, `tabelle_erfuellt_art_95`, `nationalrat_dann_landtag`, `nur_ooe_sechs_jahre`, `urteil_drei_ausgaenge`

namespace AustrianLawLean.Landesverfassung.Wahlrecht

open Grundlagen
open Tabelle

/-- Das aktive Wahlalter (Jahre, am Wahltag) zum Landtag laut Verfassungstext des Landes; `none`: nicht im Verfassungstext. -/
def aktivesWahlalter : Land → Zelle Nat
  | .burgenland => zelle (some 16) "Art 10 Abs 3 Bgld. L-VG" "LBG40022582" 2020 7 9
  | .kaernten => zelle none "Art 9 Abs 2 K-LVG (Landesgesetz)" "LKT12003979" 1997 1 1
  | .niederoesterreich => zelle none "Art 8 Abs 4 NÖ LV 1979 (Landtagswahlordnung)" "LNO40060635" 2022 6 1
  | .oberoesterreich => zelle (some 16) "Art 16 Abs 2 Oö. L-VG" "LOO40013592" 2013 3 30
  | .salzburg => zelle (some 16) "Art 6 Abs 2 Sbg. L-VG 1999" "LSB40026410" 2022 12 1
  | .steiermark => zelle (some 16) "Art 10 Abs 1 Stmk. L-VG 2010" "LST40020242" 2016 8 19
  | .tirol => zelle (some 16) "Art 17 Abs 2 lit a Tiroler Landesordnung 1989" "LTI40034467" 2012 12 21
  | .vorarlberg => zelle (some 16) "Art 13 Abs 2 Vlbg. LV" "LVB40000049" 2008 5 21
  | .wien => zelle none "§ 10 Abs 1 WStV (Wiener Gemeindewahlordnung 1996)" "LWI40005604" 2014 1 1

/-- Das passive Wahlalter (Jahre, am Wahltag) zum Landtag laut Verfassungstext des Landes. -/
def passivesWahlalter : Land → Zelle Nat
  | .burgenland => zelle (some 18) "Art 10 Abs 4 Bgld. L-VG" "LBG40022582" 2020 7 9
  | .kaernten => zelle none "Art 9 Abs 2 K-LVG (Landesgesetz)" "LKT12003979" 1997 1 1
  | .niederoesterreich => zelle none "Art 8 Abs 4 NÖ LV 1979 (Landtagswahlordnung)" "LNO40060635" 2022 6 1
  | .oberoesterreich => zelle (some 18) "Art 16 Abs 3 Oö. L-VG" "LOO40013592" 2013 3 30
  | .salzburg => zelle (some 18) "Art 6 Abs 3 Sbg. L-VG 1999" "LSB40026410" 2022 12 1
  | .steiermark => zelle (some 18) "Art 10 Abs 4 Stmk. L-VG 2010" "LST40020242" 2016 8 19
  | .tirol => zelle (some 18) "Art 17 Abs 3 Tiroler Landesordnung 1989" "LTI40034467" 2012 12 21
  | .vorarlberg => zelle (some 18) "Art 13 Abs 5 Vlbg. LV" "LVB40000049" 2008 5 21
  | .wien => zelle none "§ 10 Abs 1 WStV (Wiener Gemeindewahlordnung 1996)" "LWI40005604" 2014 1 1

/-- Die Wahlperiode (Gesetzgebungsperiode) in Jahren laut Verfassungstext des Landes. -/
def wahlperiode : Land → Zelle Nat
  | .burgenland => zelle (some 5) "Art 12 Bgld. L-VG" "LBG40016826" 2015 1 1
  | .kaernten => zelle (some 5) "Art 14 Abs 1 K-LVG" "LKT40011466" 2017 6 30
  | .niederoesterreich => zelle (some 5) "Art 9 NÖ LV 1979" "LNO40000238" 2015 1 1
  | .oberoesterreich => zelle (some 6) "Art 18 Abs 1 Oö. L-VG" "LOO12008784" 1998 3 28
  | .salzburg => zelle (some 5) "Art 14 Sbg. L-VG 1999" "LSB12014065" 1999 4 27
  | .steiermark => zelle (some 5) "Art 12 Stmk. L-VG 2010" "LST40003764" 2010 10 20
  | .tirol => zelle (some 5) "Art 18 Tiroler Landesordnung 1989" "LTI40047242" 2022 3 26
  | .vorarlberg => zelle (some 5) "Art 16 Vlbg. LV" "LVB40041549" 2021 4 9
  | .wien => zelle (some 5) "§ 13 Abs 1 iVm § 113 Abs 2 WStV" "LWI40005607" 2014 1 1

/-- Das Ergebnis der Altersprüfung: Drei Ausgänge, nicht nur ja und nein. -/
inductive Wahlrechtsurteil where
  /-- Das Alter genügt nach dem Verfassungstext des Landes. -/
  | ja
  /-- Das Alter genügt nicht. -/
  | nein
  /-- Das Wahlalter steht nicht im Verfassungstext des Landes (Landesgesetz oder Wahlordnung entscheidet). -/
  | nichtImVerfassungstext
  deriving DecidableEq, Repr

/-- Das Urteil nach einem Mindestalter aus der Tabelle: Geburtsdatum und Wahltag, Konvention `vollendetAmAnfang`. -/
def urteil (alter : Option Nat) (geb wahltag : Datum) : Wahlrechtsurteil :=
  match alter with
  | none => .nichtImVerfassungstext
  | some n => if Datum.vollendetAmAnfang geb wahltag n then .ja else .nein

/-- Aktives Wahlrecht zum Landtag nach dem Alter (nur das Alter; Staatsbürgerschaft und Ausschluss sind nicht modelliert). -/
def aktivesWahlrecht (l : Land) (geb wahltag : Datum) : Wahlrechtsurteil :=
  urteil (aktivesWahlalter l).wert geb wahltag

/-- Passives Wahlrecht (Wählbarkeit) zum Landtag nach dem Alter. -/
def passivesWahlrecht (l : Land) (geb wahltag : Datum) : Wahlrechtsurteil :=
  urteil (passivesWahlalter l).wert geb wahltag

/-! ## Sätze über die Tabelle -/

/-- Wo das aktive Wahlalter im Verfassungstext steht, beträgt es 16. -/
theorem aktiv_ist_16_wo_geregelt (l : Land) (n : Nat) (h : (aktivesWahlalter l).wert = some n) : n = 16 := by
  cases l <;> simp_all [aktivesWahlalter, zelle]

/-- Wo das passive Wahlalter im Verfassungstext steht, beträgt es 18. -/
theorem passiv_ist_18_wo_geregelt (l : Land) (n : Nat) (h : (passivesWahlalter l).wert = some n) : n = 18 := by
  cases l <;> simp_all [passivesWahlalter, zelle]

/-- Art 95 Abs 2 B-VG, Wahlrecht: Das aktive Wahlalter ist höchstens das des Nationalrats (16, Art 26 Abs 1 B-VG). -/
theorem aktiv_hoechstens_16 (l : Land) (n : Nat) (h : (aktivesWahlalter l).wert = some n) : n ≤ 16 := by
  have := aktiv_ist_16_wo_geregelt l n h
  omega

/-- Art 95 Abs 2 B-VG, Wählbarkeit: Das passive Wahlalter ist höchstens das des Nationalrats (18, Art 26 Abs 4 B-VG). -/
theorem passiv_hoechstens_18 (l : Land) (n : Nat) (h : (passivesWahlalter l).wert = some n) : n ≤ 18 := by
  have := passiv_ist_18_wo_geregelt l n h
  omega

/-- Anschluss an `NRWO.Wahlrecht`: Die Nationalratsseite ist bei 16 Jahren am Wahltag wahlberechtigt (für Staatsbürger ohne
    Ausschluss), genau wie das aktive Landtagswahlalter in den sechs Ländern. -/
theorem nr_wahlalter_gleich_landtag (a : Nat) :
    NRWO.Wahlrecht.wahlberechtigt ⟨true, a, false⟩ = true ↔ 16 ≤ a := by
  simp [NRWO.Wahlrecht.wahlberechtigt]

/-- Art 95 Abs 2 B-VG für jede Landtagswahlordnung, auch wo die Landesverfassung keine Zahl nennt (Kärnten, Niederösterreich,
Wien): Zulässig ist ein aktives Wahlalter nur, wenn es nicht höher ist als das zum Nationalrat (16). -/
def wahlordnungZulaessig (wahlalter : Nat) : Bool := decide (wahlalter ≤ 16)

/-- Ein zulässiges Wahlalter erreicht jeder, der nach seinem Alter zum Nationalrat wahlberechtigt ist, und keine höhere Zahl ist
zulässig. -/
theorem wahlordnungZulaessig_iff (n : Nat) :
    wahlordnungZulaessig n = true ↔ ∀ a, NRWO.Wahlrecht.wahlberechtigt ⟨true, a, false⟩ = true → n ≤ a := by
  simp only [wahlordnungZulaessig, nr_wahlalter_gleich_landtag, decide_eq_true_eq]
  exact ⟨fun h a ha => Nat.le_trans h ha, fun h => h 16 (Nat.le_refl _)⟩

/-- Die Tabelle erfüllt die Obergrenze des Art 95 Abs 2 B-VG in jedem Land. -/
theorem tabelle_erfuellt_art_95 (l : Land) :
    (∀ n, (aktivesWahlalter l).wert = some n → n ≤ 16) ∧ (∀ n, (passivesWahlalter l).wert = some n → n ≤ 18) :=
  ⟨fun n h => aktiv_hoechstens_16 l n h, fun n h => passiv_hoechstens_18 l n h⟩

/-- Wo beide Alter im Verfassungstext stehen, ist das passive höher als das aktive: Wer wählbar ist, ist auch wahlberechtigt. -/
theorem aktiv_kleiner_passiv (l : Land) (a p : Nat) (ha : (aktivesWahlalter l).wert = some a)
    (hp : (passivesWahlalter l).wert = some p) : a < p := by
  have h1 := aktiv_ist_16_wo_geregelt l a ha
  have h2 := passiv_ist_18_wo_geregelt l p hp
  omega

/-- Die Wahlperiode beträgt fünf Jahre, nur in Oberösterreich sechs. -/
theorem nur_ooe_sechs_jahre (l : Land) :
    (wahlperiode l).wert = some 6 ↔ l = .oberoesterreich := by
  cases l <;> simp [wahlperiode, zelle]

/-- Die Wahlperiode steht in jedem Land im Verfassungstext. -/
theorem wahlperiode_immer_geregelt (l : Land) : (wahlperiode l).geregelt = true := by
  cases l <;> rfl

/-- Das aktive Wahlalter steht in genau sechs Ländern im Verfassungstext; in Kärnten, Niederösterreich und Wien nicht. -/
theorem sechs_laender_regeln_wahlalter :
    (alleLaender.filter fun l => (aktivesWahlalter l).geregelt).length = 6 ∧
    (aktivesWahlalter .kaernten).wert = none ∧ (aktivesWahlalter .niederoesterreich).wert = none ∧
    (aktivesWahlalter .wien).wert = none := by
  decide

/-! ## Anschluss an den Nationalrat -/

/-- Datum-Ordnung ist transitiv. -/
theorem le_trans (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) : Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Ein niedrigeres Mindestalter ist früher erreicht: Wer das `n`-te Lebensjahr vollendet hat, hat auch jedes frühere vollendet. -/
theorem vollendet_monoton (geb wahltag : Datum) (m n : Nat) (hmn : m ≤ n)
    (h : Datum.vollendetAmAnfang geb wahltag n = true) : Datum.vollendetAmAnfang geb wahltag m = true := by
  unfold Datum.vollendetAmAnfang at *
  exact le_trans _ _ _ (Datum.geburtstag_monoton geb hmn) h

/-- Wer nach Art 26 Abs 1 B-VG zum Nationalrat nach dem Alter wahlberechtigt ist (16 am Wahltag), ist es auch in jedem Land, in
    dem das Wahlalter im Verfassungstext steht (Art 95 Abs 2 B-VG). -/
theorem nationalrat_dann_landtag (l : Land) (geb wahltag : Datum)
    (h : Datum.vollendetAmAnfang geb wahltag 16 = true) (hl : (aktivesWahlalter l).geregelt = true) :
    aktivesWahlrecht l geb wahltag = .ja := by
  unfold Zelle.geregelt at hl
  cases hw : (aktivesWahlalter l).wert with
  | none => simp [hw] at hl
  | some n =>
    have hn := aktiv_hoechstens_16 l n hw
    have := vollendet_monoton geb wahltag n 16 hn h
    simp [aktivesWahlrecht, urteil, hw, this]

/-! ## Beispiele (alle drei Ausgänge) -/

/-- Beispiel: Eine Person, geboren am 15. 3. 2011, ist am Wahltag 15. 3. 2027 in Oberösterreich genau 16 geworden: aktiv ja. -/
example : aktivesWahlrecht .oberoesterreich ⟨2011, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja := by decide

/-- Beispiel: Einen Tag früher am 14. 3. 2027 ist sie in Tirol noch 15: nein. -/
example : aktivesWahlrecht .tirol ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ = .nein := by decide

/-- Beispiel: In Wien sagt der Verfassungstext nichts über das Wahlalter. -/
example : aktivesWahlrecht .wien ⟨2011, 3, 15⟩ ⟨2027, 3, 15⟩ = .nichtImVerfassungstext := by decide

/-- Alle drei Ausgänge kommen vor (Nicht-Leerheit). -/
theorem urteil_drei_ausgaenge :
    (∃ l geb t, aktivesWahlrecht l geb t = .ja) ∧ (∃ l geb t, aktivesWahlrecht l geb t = .nein) ∧
    (∃ l geb t, aktivesWahlrecht l geb t = .nichtImVerfassungstext) :=
  ⟨⟨.oberoesterreich, ⟨2011, 3, 15⟩, ⟨2027, 3, 15⟩, by decide⟩,
   ⟨.tirol, ⟨2011, 3, 15⟩, ⟨2027, 3, 14⟩, by decide⟩,
   ⟨.wien, ⟨2011, 3, 15⟩, ⟨2027, 3, 15⟩, by decide⟩⟩

/-- Beispiel: Mit 16 darf man im Burgenland wählen, aber nicht gewählt werden (passiv erst mit 18). -/
example : aktivesWahlrecht .burgenland ⟨2011, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    passivesWahlrecht .burgenland ⟨2011, 3, 15⟩ ⟨2027, 3, 15⟩ = .nein := by decide

end AustrianLawLean.Landesverfassung.Wahlrecht
