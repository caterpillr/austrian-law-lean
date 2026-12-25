import AustrianLawLean.Grundlagen.Fristende

/-!
# Hemmung der Klage- und Antragsfristen im Frühjahr 2020 (§ 2 1. COVID-19-JuBG)

Ein gemeinsamer Baustein für die Fristen, binnen deren bei Gericht zu klagen, ein Antrag zu erheben oder eine Erklärung abzugeben ist: Die Zeit vom
22. März bis 30. April 2020 wird nicht eingerechnet. Die Frist wird dadurch um höchstens 40 Tage länger; die Unterbrechung der verfahrensrechtlichen
Fristen (§ 1) ist eine andere Regel (`Grundlagen.GerichtsfristFruehjahr2020`).

Fassung: RIS, Fassung vom 1. April 2020 (§ 2 bis 30. Dezember 2020 unverändert), CC BY 4.0. 1. COVID-19-Justiz-Begleitgesetz § 2 (`NOR40221458`).

Geltung: § 12 (`NOR40221468`): in Kraft mit Ablauf des Tages der Kundmachung, 22. März 2020. Das Gesetz ist außer Kraft; für Fristen aus dem Frühjahr 2020 bleibt die Regel maßgebend.

* **§ 2:** „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder
  ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht eingerechnet.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **4 Ob 210/23w** (`ECLI:AT:OGH0002:2023:0040OB00210.23W.1121.000`, zu einer Verjährungsfrist): »Fristen, die während des Hemmungszeitraums ausgelöst
  werden, beginnen erst nach Wegfall der Hemmung in voller Länge zu laufen« (unter Berufung auf die Lehre); »bei laufenden Fristen, die während des oder nach
  dem laufenden Hemmungszeitraum enden, muss jener Fristteil, der bei Beginn der Hemmung offen war, nach Wegfall der Hemmung noch ablaufen«.
  Einordnung: So rechnet der Baustein.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Freie Endtage vor dem Inkrafttreten:** Endet die Frist rechnerisch vor dem 22. März 2020, erst nach der Verschiebung an einem freien Tag aber an
  diesem Tag oder später, ist offen, ob sie noch gehemmt wird (beide Enden).
* **Monatsfristen mit Beginn im Zeitraum:** Zählt man die nicht eingerechneten Tage zum rechnerischen Ende oder beginnt man die ganze Frist mit
  dem 30. April 2020, unterscheiden sich die Ergebnisse um Tage, weil die Monate verschieden lang sind; dazwischen `offen`.

## Befunde

* **Befund:** Eine Klagefrist, die am 1. April 2020 rechnerisch geendet hätte, endet erst 40 Tage später; was schon am 20. März abgelaufen war, bleibt
  abgelaufen (`hemmung_2020_beispiele`).

## Annahmen

* Die Frist ist eine Frist für Klage, Antrag oder Erklärung bei Gericht; das Fachmodul entscheidet das. Verfahren zwischen den Parteien, etwa vor einem
  Schiedsgericht, sind nicht erfasst.
* Keine Verordnung nach § 8 verlängert die Hemmung.

## Nicht modelliert

* Die richtlinienkonforme Reduktion bei der absoluten Frist des § 13 PHG (OGH 4 Ob 199/22a); das Fachmodul ruft den Baustein dort nicht auf.
* § 1 (Unterbrechung der verfahrensrechtlichen Fristen) und die Ausnahmen für Insolvenzverfahren (§ 7 2. COVID-19-JuBG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 1. COVID-19-JuBG (Hemmung der Klage- und Antragsfristen vom 22. März bis 30. April 2020) | `hemmung_2020_beispiele`, `tage_le_vierzig`, `tage_nach_dem_30_april`

namespace AustrianLawLean.Grundlagen.HemmungFruehjahr2020

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender Ende)

/-- § 2 mit § 12 Abs 1: der erste nicht eingerechnete Tag, 22. März 2020. -/
def von : Tag := tagNr 2020 3 22

/-- § 2: der letzte nicht eingerechnete Tag, „bis zum Ablauf des 30. April 2020“. -/
def bis : Tag := tagNr 2020 4 30

/-- **§ 2:** Zahl der nicht eingerechneten Tage einer Frist mit dem Beginn `beginn` (der Tag des Ereignisses zählt nicht mit) und dem rechnerischen
    letzten Tag `ende`: reicht die Frist in den Zeitraum, die Tage des Zeitraums nach `beginn`. `guenstig` lässt dafür auch ein auf den nächsten
    Werktag verschobenes Ende genügen.
    * @key 20011087/p2/t1 -/
def tageMit (r : Regel) (k : Fristkalender) (kf guenstig : Bool) (beginn ende : Nat) : Nat :=
  if von ≤ (if guenstig then r.verschiebe k kf ende else ende) then bis - max beginn (von - 1) else 0

/-- **§ 2:** Ende einer Klage- oder Antragsfrist nach Tagen oder Wochen mit dem Beginn `beginn` und dem rechnerischen Ende `ende`: verlängert um die nicht
    eingerechneten Tage, dann an freien Tagen nach der Regel `r` verschoben.
    * @key 20011087/p2/t1 -/
def ende (r : Regel) (k : Fristkalender) (beginn ende : Nat) : Ende :=
  let e := fun guenstig kf => r.verschiebe k kf (ende + tageMit r k kf guenstig beginn ende)
  Ende.aus (k.auswerten (e false)).frueh (k.auswerten (e true)).spaet

/-- **§ 2:** Ende einer Frist nach Monaten oder Jahren: `plus` rechnet aus dem Beginntag den rechnerischen letzten Tag. Beginnt die Frist im Zeitraum,
    sind zwei Rechnungen möglich: die nicht eingerechneten Tage zum rechnerischen Ende oder die ganze Frist ab dem 30. April 2020; dazwischen offen.
    * @key 20011087/p2/t1 -/
def endeMonate (r : Regel) (k : Fristkalender) (beginn : AustrianLawLean.Grundlagen.Datum)
    (plus : AustrianLawLean.Grundlagen.Datum → AustrianLawLean.Grundlagen.Datum) : Ende :=
  let e := ende r k beginn.toTag (plus beginn).toTag
  if von ≤ beginn.toTag && beginn.toTag < bis then
    let neu := r.ende k (max (plus ⟨2020, 4, 30⟩).toTag (plus beginn).toTag)
    Ende.aus (min e.frueh neu.frueh) (max e.spaet neu.spaet)
  else e

/-- Die nicht eingerechneten Tage werden mit einem früheren Beginn und einem späteren Ende nie weniger. -/
theorem tageMit_mono (r : Regel) (k : Fristkalender) (kf g : Bool) {beginn beginn' ende ende' : Nat} (hb : beginn' ≤ beginn) (he : ende ≤ ende') :
    tageMit r k kf g beginn ende ≤ tageMit r k kf g beginn' ende' := by
  have hx : (if g = true then r.verschiebe k kf ende else ende) ≤ (if g = true then r.verschiebe k kf ende' else ende') := by
    split
    · exact Grundlagen.Fristende.verschiebeP_mono _ _ _ _ he
    · exact he
  unfold tageMit
  by_cases h : von ≤ (if g = true then r.verschiebe k kf ende else ende)
  · rw [ite_eq_left h, ite_eq_left (Nat.le_trans h hx)]
    exact Nat.sub_le_sub_left (show max beginn' (von - 1) ≤ max beginn (von - 1) by omega) bis
  · rw [ite_eq_right h]
    exact Nat.zero_le _

/-- Das früheste Ende nach § 2 ist das verschobene Ende der engeren Zählung. -/
theorem ende_frueh (r : Regel) (k : Fristkalender) (beginn e : Nat) :
    (ende r k beginn e).frueh =
      (k.auswerten (fun kf => r.verschiebe k kf (e + tageMit r k kf false beginn e))).frueh := by
  simp only [ende, Grundlagen.Fristende.aus_frueh]

/-- Die Hemmung macht eine Frist nie kürzer. -/
theorem le_ende_frueh (r : Regel) (k : Fristkalender) (beginn e t : Nat) (h : t ≤ e) : t ≤ (ende r k beginn e).frueh := by
  have hv : ∀ kf, t ≤ r.verschiebe k kf (e + tageMit r k kf false beginn e) := fun kf =>
    Nat.le_trans (Nat.le_trans h (Nat.le_add_right _ _)) (Grundlagen.Fristende.verschiebe_nie_frueher r k kf _)
  rw [ende_frueh]
  unfold Fristkalender.auswerten
  cases k.karfreitagNotifiziert
  · exact hv true
  · exact hv false
  · simp only [Grundlagen.Fristende.aus_frueh]
    exact hv false

/-- Ein späteres rechnerisches Ende führt nie zu einem früheren frühesten Ende. -/
theorem ende_frueh_mono (r : Regel) (k : Fristkalender) (beginn : Nat) {e e' : Nat} (h : e ≤ e') :
    (ende r k beginn e).frueh ≤ (ende r k beginn e').frueh := by
  have hv : ∀ kf, r.verschiebe k kf (e + tageMit r k kf false beginn e) ≤ r.verschiebe k kf (e' + tageMit r k kf false beginn e') :=
    fun kf => Grundlagen.Fristende.verschiebeP_mono _ _ _ _ (Nat.add_le_add h (tageMit_mono r k kf false (Nat.le_refl _) h))
  rw [ende_frueh, ende_frueh]
  unfold Fristkalender.auswerten
  cases k.karfreitagNotifiziert
  · exact hv true
  · exact hv false
  · simp only [Grundlagen.Fristende.aus_frueh]
    exact hv false

/-- Auch nach Monaten und Jahren macht die Hemmung keine Frist kürzer als das rechnerische Ende. -/
theorem le_endeMonate_frueh (r : Regel) (k : Fristkalender) (beginn : AustrianLawLean.Grundlagen.Datum)
    (plus : AustrianLawLean.Grundlagen.Datum → AustrianLawLean.Grundlagen.Datum) (t : Nat) (h : t ≤ (plus beginn).toTag) :
    t ≤ (endeMonate r k beginn plus).frueh := by
  unfold endeMonate
  split
  · simp only [Grundlagen.Fristende.aus_frueh]
    exact Nat.le_min.mpr ⟨le_ende_frueh _ _ _ _ _ h,
      Nat.le_trans (Nat.le_trans h (Nat.le_max_right _ _)) (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _)⟩
  · exact le_ende_frueh _ _ _ _ _ h

/-- Ein späterer rechnerischer letzter Tag führt nie zu einem früheren frühesten Ende. -/
theorem endeMonate_frueh_mono (r : Regel) (k : Fristkalender) (beginn : AustrianLawLean.Grundlagen.Datum)
    (plus plus' : AustrianLawLean.Grundlagen.Datum → AustrianLawLean.Grundlagen.Datum) (h : (plus beginn).toTag ≤ (plus' beginn).toTag)
    (h' : (plus ⟨2020, 4, 30⟩).toTag ≤ (plus' ⟨2020, 4, 30⟩).toTag) :
    (endeMonate r k beginn plus).frueh ≤ (endeMonate r k beginn plus').frueh := by
  unfold endeMonate
  split
  · simp only [Grundlagen.Fristende.aus_frueh]
    have h1 := ende_frueh_mono r k beginn.toTag h
    have h2 := (Grundlagen.Fristende.ende_mono r k _ _
      (Nat.max_le.mpr ⟨Nat.le_trans h' (Nat.le_max_left _ _), Nat.le_trans h (Nat.le_max_right _ _)⟩)).1
    exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) h1, Nat.le_trans (Nat.min_le_right _ _) h2⟩
  · exact ende_frueh_mono r k beginn.toTag h

/-- § 2 verlängert eine Frist um höchstens 40 Tage. -/
theorem tage_le_vierzig (r : Regel) (k : Fristkalender) (kf g : Bool) (beginn ende : Nat) : tageMit r k kf g beginn ende ≤ 40 := by
  have h40 : bis - (von - 1) = 40 := by decide
  unfold tageMit
  generalize (if g = true then r.verschiebe k kf ende else ende) = x
  split
  · exact Nat.le_trans (Nat.sub_le_sub_left (Nat.le_max_right beginn (von - 1)) bis) (Nat.le_of_eq h40)
  · exact Nat.zero_le _

/-- Beginnt die Frist am 30. April 2020 oder später, wird sie nicht länger. -/
theorem tage_nach_dem_30_april (r : Regel) (k : Fristkalender) (kf g : Bool) (beginn ende : Nat) (h : bis ≤ beginn) :
    tageMit r k kf g beginn ende = 0 := by
  have hs : bis - max beginn (von - 1) = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_max_left _ _))
  unfold tageMit
  rw [hs, ite_self]

/-- **§ 2, Grenztage an einer 30-tägigen Frist:** Beginn 19. 2. 2020: Ende am 20. 3., vor dem Inkrafttreten abgelaufen. Beginn 20. 2.: Ende am Samstag,
    21. 3.: offen, ob es gehemmt wird (23. 3. oder 40 Tage länger, also Donnerstag, 30. 4.). Beginn 23. 2.: rechnerisch 24. 3., 40 Tage länger, Sonntag,
    3. 5., also 4. 5. Beginn 30. 4.: 30. 5. ist ein Samstag vor Pfingsten, also 2. 6. Beginn 1. 5.: 31. 5. (Pfingstsonntag), 2. 6. -/
theorem hemmung_2020_beispiele :
    ende .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (tagNr 2020 2 19) (tagNr 2020 3 20) = .am (tagNr 2020 3 20) ∧
    ende .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (tagNr 2020 2 20) (tagNr 2020 3 21) = .offen (tagNr 2020 3 23) (tagNr 2020 4 30) ∧
    ende .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (tagNr 2020 2 23) (tagNr 2020 3 24) = .am (tagNr 2020 5 4) ∧
    ende .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (tagNr 2020 4 30) (tagNr 2020 5 30) = .am (tagNr 2020 6 2) ∧
    ende .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (tagNr 2020 5 1) (tagNr 2020 5 31) = .am (tagNr 2020 6 2) := by
  decide +kernel

/-- Monatsfrist mit Beginn am 24. März 2020: mit den nicht eingerechneten Tagen endet sie am 31. Mai (Pfingstsonntag, also 2. Juni), ganz neu ab dem 30. April am 30. Mai (Samstag vor Pfingsten,
    also 2. Juni): Beide führen hier zum selben Tag. Beginn am 2. März (vor dem Zeitraum): nur die 40 Tage, Ende am 12. Mai. Ohne Verschiebung an freien Tagen, Beginn am 22. März: 30. Mai (neu) oder 31. Mai (mit den Tagen), `offen`. -/
theorem hemmung_monatsfrist_beispiel :
    endeMonate .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 24⟩ (fun d => d.plusMonate 1) = .am (tagNr 2020 6 2) ∧
    endeMonate .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ (fun d => d.plusMonate 1) = .am (tagNr 2020 5 12) ∧
    endeMonate .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 22⟩ (fun d => d.plusMonate 1) = .offen (tagNr 2020 5 30) (tagNr 2020 5 31) := by
  decide +kernel

end AustrianLawLean.Grundlagen.HemmungFruehjahr2020
