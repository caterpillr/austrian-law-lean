import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Überstunden (§ 29)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Abfrage vom 27. Dezember 2026. Gilt für
Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände. Vertraglich Günstigeres (§ 101) ist nicht modelliert.

**§ 29 G-VBG (LTI40047118, in Kraft seit 1. Jänner 2022).** Abs 1: Dienststunden ohne Anordnung sind Überstunden gleichzuhalten,
„wenn“ der Befugte nicht erreichbar war (lit a), die Leistung zur Abwehr eines Schadens „unverzüglich notwendig war“ (lit b), die
Notwendigkeit nicht auf vermeidbare Umstände zurückgeht (lit c) „und“ der Bedienstete „diese Überstunden spätestens innerhalb einer
Woche nach der Leistung schriftlich meldet“ (lit d); bei unverschuldeter Verhinderung „verlängert sie sich um die Dauer der
Verhinderung“. Abs 2: Ausgleich „im Verhältnis 1:1,5 in Freizeit“, Abgeltung oder 1:1 Freizeit und zusätzliche Abgeltung. Abs 3:
Mitteilung „bis zum Ende des auf die Leistung der Überstunden folgenden Monats“. Abs 4: „Überstunden an Sonn- und Feiertagen sind
nicht durch Freizeit auszugleichen.“ Abs 5: Freizeitausgleich „bis zum Ende des sechsten auf die Leistung der Überstunden folgenden
Monats zulässig“. Abs 8: Ärzte an Krankenanstalten: an Samstagen, Sonn- und Feiertagen und in der Nachtzeit (22 bis 6 Uhr) Faktor 2,
sonst 1,5; bei Dienststellenbereitschaft um 0,5, bei Rufbereitschaft um 0,25 weniger. Abs 9: Nicht Vollbeschäftigte bis zur
Monatsdienstzeit eines Vollbeschäftigten: 1,75 und 1,25. Abs 10: „Überstunden, die am Ende eines Kalendermonats die Zahl 80
überschreiten, sind jedenfalls abzugelten.“

**§ 119 G-VBG** (LTI40047126, seit 1. Jänner 2022; Schema Gesundheit und Sozialbetreuung, §§ 115 ff): Für Ärzte an Krankenanstalten mit
Überstundenzuschlagspauschale gelten § 29 Abs 2, 4, 5, 6, 7 und 9 nicht; „Faktor 1“, in der Rufbereitschaft „0,75“.
Ärzte nach § 29 Abs 7 sind von den Abs 2, 4, 5 und 6 ausgenommen.

**Frühere Fassung (LTI40033569):** ohne Abs 6 lit c und ohne die Regeln für Ärzte; nicht modelliert.

## Geltungsbeginn

Die Funktionen nehmen den Tag der Leistung als `stichtag` und geben vor dem 1. Jänner 2022 `none`. Übergang: Art. II Abs 1 LGBl.
Nr. 11/2022 (Neuberechnung für 2018 bis 2021) ist nicht modelliert.

## Lesarten

* **Zusammen:** lit a bis d gelten nebeneinander (der Text verbindet c und d mit „und“).
* **Eine Woche:** sieben Tage nach der Leistung; das Ende verschiebt sich nach § 903 ABGB oder Art 5 EuFrÜb
  (`Regel.zivilrecht`), bei offenem Karfreitag bleibt die Spanne offen. Die Verlängerung um die Verhinderung ist in Tagen an das
  rechnerische Ende angehängt, erst dann wird verschoben.
* **80 Stunden (Abs 10):** Gezählt werden die nach Abs 8 und 9 bewerteten (gewichteten) Stunden, nicht die geleisteten.
* **Abs 9:** Der Text verweist für nicht Vollbeschäftigte „nach Abs. 8 erster Satz“ auf „Abs. 9 erster Satz“, also auf sich selbst;
  gemeint ist nach dem Zusammenhang Abs 8 erster Satz. Die Faktoren 1,75 und 1,25 stehen im Text und werden gerechnet.
* **Bereitschaft bei nicht Vollbeschäftigten:** Die Minderung um 0,5 und 0,25 steht in Abs 8. Ob sie auch für die Faktoren des
  Abs 9 gilt, sagt der Text nicht: `faktor` gibt dort `none`.

## Rechtsprechung

Suche in den Entscheidungstexten der Justiz (RIS, 27. 12. 2026): ‚Gemeinde-Vertragsbedienstetengesetz 2012 Tirol Überstunden‘
0 Treffer.

## Befunde

* **Meldung über die Wochenfrist (`meldung_wochenende`):** Endet die Woche am Sonntag, ist die Meldung am folgenden Montag noch
  rechtzeitig.
* **Sonntagsstunden nie in Freizeit (`sonntag_nie_freizeit`):** Für Nicht-Ärzte schließt Abs 4 Zeitausgleich 1:1,5 und 1:1 für
  Überstunden an Sonn- und Feiertagen aus; es bleibt die Abgeltung.

## Nicht modelliert

* § 29 Abs 1 erster Satz (angeordnete Überstunden, keine Voraussetzung), Abs 3 Satz 2 (Erstreckung), Abs 6 (keine Überstunden:
  Einarbeitung, Gleitzeitguthaben, Schichtguthaben), Abs 7 Satz 2 bis 3 (Zeiten der Bereitschaft der Ärzte).
* § 29 Abs 4 Satz 1 (Reihenfolge des Ausgleichs), § 119 Abs 1 und 3, § 109 (Überstundenvergütung in der Kinderbetreuung), § 30 (Bereitschaft und Journaldienst), § 53 (Höhe der Überstundenvergütung).
-/

-- Modultabelle: § 29 G-VBG 2012 (Tirol) | `meldung_wochenende`, `sonntag_nie_freizeit`, `abzugelten_grenze`

namespace AustrianLawLean.TirGVBG.Mehrleistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Erster Tag der geltenden Fassung des § 29. -/
def fassung29 : Datum := ⟨2022, 1, 1⟩

/-- § 29 Abs 1 lit d: die Meldung `meldung` (Tag) für Überstunden vom `leistung`, Verhinderung ohne Verschulden um
`verhinderungTage`. `ja` rechtzeitig, `nein` verspätet, `offen` zwischen den Lesarten zum Karfreitag. `none` vor 2022.
@key 20000488/p29/abs1/litd -/
def meldungRechtzeitig (leistung meldung : Datum) (verhinderungTage : Nat) (k : Fristkalender := argKalender) :
    Option Wertung :=
  if Datum.lt leistung fassung29 then none
  else some ((Regel.ende Regel.zivilrecht k (leistung.toTag + 7 + verhinderungTage)).rechtzeitig meldung.toTag)

/-- Die Merkmale des § 29 Abs 1 für Stunden ohne Anordnung. -/
structure Ungeplant where
  /-- Gleitende Dienstzeit (dann gilt Satz 2 nicht). -/
  gleitzeit : Bool
  /-- lit a: Befugter nicht erreichbar. -/
  nichtErreichbar : Wertung := .offen
  /-- lit b: unverzüglich notwendig zur Abwehr eines Schadens. -/
  unverzueglich : Wertung := .offen
  /-- lit c: nicht auf vermeidbare Umstände zurückzuführen. -/
  unvermeidbar : Wertung := .offen

/-- § 29 Abs 1 Satz 2: Sind die Stunden ohne Anordnung Überstunden gleichzuhalten? `gemeldet` ist `meldungRechtzeitig`.
@key 20000488/p29/abs1 -/
def gleichgehalten (u : Ungeplant) (gemeldet : Wertung) : Wertung :=
  if u.gleitzeit then .nein
  else Wertung.und u.nichtErreichbar (Wertung.und u.unverzueglich (Wertung.und u.unvermeidbar gemeldet))

/-- § 29 Abs 2: die Abgeltungsarten. -/
inductive Ausgleich where
  | freizeit15
  | abgeltung
  | freizeit1Abgeltung
  deriving DecidableEq, Repr

/-- Ärztinnen und Ärzte: § 29 Abs 7 (an Krankenanstalten), § 119 (mit Überstundenzuschlagspauschale nach § 135, Schema
Gesundheit und Sozialbetreuung). -/
inductive Arzt where
  | keiner
  | krankenanstalt
  | mitPauschale
  deriving DecidableEq, Repr

/-- § 29 Abs 2 mit Abs 4 Satz 2: Ist die Art für diese Überstunde möglich? Sonn- und Feiertagsstunden sind nicht durch Freizeit
auszugleichen; die dritte Art gleicht auch durch Freizeit aus. Für Ärzte an Krankenanstalten gelten Abs 2 und 4 nicht (Abs 7,
§ 119 Abs 1): `none`. `none` auch vor 2022.
@key 20000488/p29/abs2
@key 20000488/p29/abs4/satz2 -/
def artMoeglich (stichtag : Datum) (arzt : Arzt) (sonnOderFeiertag : Bool) (art : Ausgleich) : Option Bool :=
  if Datum.lt stichtag fassung29 ∨ arzt ≠ .keiner then none
  else some (match art with
    | .abgeltung => true
    | .freizeit15 | .freizeit1Abgeltung => !sonnOderFeiertag)

/-- § 29 Abs 2 lit a: Freizeit in Minuten für `minuten` Überstunden im Verhältnis 1:1,5. -/
def freizeit15Minuten (minuten : Nat) : Nat := minuten * 3 / 2

/-- § 29 Abs 3 Satz 1: Kalendermonat (Jahr, Monat), an dessen Ende die Mitteilung der Abgeltungsart spätestens erfolgen muss. -/
def mitteilungsMonat (jahr monat : Nat) : Nat × Nat := if monat = 12 then (jahr + 1, 1) else (jahr, monat + 1)

/-- § 29 Abs 5 Satz 1: letzter Monat, in dem Freizeitausgleich zulässig ist (sechs Monate nach dem Monat der Leistung).
@key 20000488/p29/abs5/satz1 -/
def ausgleichBisMonat (jahr monat : Nat) : Nat × Nat :=
  if monat ≤ 6 then (jahr, monat + 6) else (jahr + 1, monat - 6)

/-- § 29 Abs 8 und 9: die Zeit, zu der die Überstunde eines Arztes geleistet wurde. -/
structure Dienst where
  /-- Samstag, Sonn- oder gesetzlicher Feiertag, oder Nachtzeit (22 bis 6 Uhr). -/
  erschwert : Bool
  /-- Nicht vollbeschäftigt, noch bis zur Monatsdienstzeit eines Vollbeschäftigten. -/
  bisVollzeit : Bool
  /-- 0: keine Bereitschaft, 1: Dienststellenbereitschaft, 2: Rufbereitschaft. -/
  bereitschaft : Fin 3

/-- Faktor in Hundertsteln (§ 29 Abs 8 und 9, § 119 Abs 2). `none` für Nicht-Ärzte, vor 2022, für nicht Vollbeschäftigte an
Krankenanstalten in Bereitschaft (Lesart).
@key 20000488/p29/abs8
@key 20000488/p29/abs9
@key 20000488/p119/abs2 -/
def faktor (stichtag : Datum) (arzt : Arzt) (d : Dienst) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt = .keiner then none
  else if arzt = .mitPauschale then
    some (if d.bereitschaft = 2 then 75 else 100)
  else if d.bisVollzeit then
    if d.bereitschaft = 0 then some (if d.erschwert then 175 else 125) else none
  else
    let grund := if d.erschwert then 200 else 150
    some (grund - (if d.bereitschaft = 1 then 50 else if d.bereitschaft = 2 then 25 else 0))

/-- § 29 Abs 10 letzter Satz (nur die nach Abs 8 und 9 bewerteten Stunden der Ärzte): bewertete Überstunden eines Monats (in Hundertstel-Stunden), die jedenfalls abzugelten sind.
@key 20000488/p29/abs10 -/
def abzugeltendHundertstel (bewertet : Nat) : Nat := bewertet - 8000

/-- Eine Woche nach dem 1. März 2026 (Sonntag, rechnerisches Ende 8. März): Montag, der 9., ist rechtzeitig, der 10. verspätet. -/
theorem meldung_wochenende :
    meldungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ 0 = some .ja ∧
      meldungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ 0 = some .nein ∧
      meldungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ 2 = some .ja ∧
      meldungRechtzeitig ⟨2021, 12, 1⟩ ⟨2021, 12, 2⟩ 0 = none := by decide +kernel

/-- Fehlt ein Merkmal feststehend, ist es keine Überstunde, auch wenn die anderen offen sind. -/
theorem ohne_meldung_keine (u : Ungeplant) : gleichgehalten u .nein = .nein := by
  obtain ⟨g, a, b, c⟩ := u
  cases g <;> cases a <;> cases b <;> cases c <;> rfl

theorem gleichgehalten_ja (u : Ungeplant) (m : Wertung) :
    gleichgehalten u m = .ja ↔
      u.gleitzeit = false ∧ u.nichtErreichbar = .ja ∧ u.unverzueglich = .ja ∧ u.unvermeidbar = .ja ∧ m = .ja := by
  obtain ⟨g, a, b, c⟩ := u
  cases g <;> cases a <;> cases b <;> cases c <;> cases m <;> simp [gleichgehalten, Wertung.und]

example : gleichgehalten { gleitzeit := false, nichtErreichbar := .ja, unverzueglich := .ja, unvermeidbar := .ja } .ja = .ja := by
  decide
example : gleichgehalten { gleitzeit := false, nichtErreichbar := .ja } .ja = .offen := by decide
example : gleichgehalten { gleitzeit := true, nichtErreichbar := .ja, unverzueglich := .ja, unvermeidbar := .ja } .ja = .nein := by
  decide

/-- Für Nicht-Ärzte bleibt an Sonn- und Feiertagen nur die Abgeltung; an anderen Tagen sind alle drei Arten möglich. -/
theorem sonntag_nie_freizeit (s : Datum) (h : Datum.lt s fassung29 = false) (art : Ausgleich) :
    artMoeglich s .keiner true art = some (decide (art = .abgeltung)) ∧ artMoeglich s .keiner false art = some true := by
  cases art <;> simp [artMoeglich, h]

example : artMoeglich ⟨2026, 12, 27⟩ .keiner true .freizeit15 = some false :=
  (sonntag_nie_freizeit _ (by decide) _).1
example : artMoeglich ⟨2026, 12, 27⟩ .krankenanstalt true .freizeit15 = none ∧
    artMoeglich ⟨2021, 12, 26⟩ .keiner true .abgeltung = none := by decide
example : freizeit15Minuten 120 = 180 := by decide
example : mitteilungsMonat 2026 12 = (2027, 1) ∧ mitteilungsMonat 2026 3 = (2026, 4) := by decide
example : ausgleichBisMonat 2026 6 = (2026, 12) ∧ ausgleichBisMonat 2026 7 = (2027, 1) ∧
    ausgleichBisMonat 2026 12 = (2027, 6) := by decide

/-- Faktoren der Ärzte: die Grundwerte, die Minderung in Bereitschaft und die Werte mit Pauschale. -/
theorem tir_arzt_faktoren :
    faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, false, 0⟩ = some 200 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨false, false, 0⟩ = some 150 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, false, 1⟩ = some 150 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨false, false, 2⟩ = some 125 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, true, 0⟩ = some 175 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨false, true, 0⟩ = some 125 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, true, 1⟩ = none ∧
      faktor ⟨2026, 1, 1⟩ .mitPauschale ⟨true, false, 0⟩ = some 100 ∧
      faktor ⟨2026, 1, 1⟩ .mitPauschale ⟨true, false, 2⟩ = some 75 ∧
      faktor ⟨2026, 1, 1⟩ .keiner ⟨true, false, 0⟩ = none ∧
      faktor ⟨2021, 12, 31⟩ .krankenanstalt ⟨true, false, 0⟩ = none := by decide

/-- Genau 80 bewertete Stunden müssen nicht abgegolten werden, die erste Hundertstelstunde darüber schon. -/
theorem abzugelten_grenze : abzugeltendHundertstel 8000 = 0 ∧ abzugeltendHundertstel 8001 = 1 := by decide

theorem abzugelten_monoton (a b : Nat) (h : a ≤ b) : abzugeltendHundertstel a ≤ abzugeltendHundertstel b := by
  unfold abzugeltendHundertstel; omega

example : abzugeltendHundertstel 9000 ≤ abzugeltendHundertstel 9500 := abzugelten_monoton 9000 9500 (by omega)

end AustrianLawLean.TirGVBG.Mehrleistung
