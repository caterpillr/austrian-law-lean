import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Jagdgesetz 2024: Abschussplan, Meldepflicht und Strafen (§§ 45, 46, 89)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Jagdgesetz 2024, Gesetzesnummer 20001285, abgefragt am 27. Dezember 2026:
§ 45 (`LOO40024769`), § 46 (`LOO40024770`), § 89 (`LOO40024813`), § 90 (`LOO40024814`).

Zitate:
* **§ 45 Abs 1:** „Der Abschuss von Schalenwild (mit Ausnahme des Schwarzwildes) ist nur auf Grund und im Rahmen eines Abschussplans
  zulässig. Die Abschussplanzahlen gelten als Mindestabschuss“
* **§ 45 Abs 2:** „dass ein Hirsch der Klasse I bzw. II erst dann entnommen werden darf, wenn innerhalb der letzten drei Jahre drei Stück
  Kahlwild bzw. Schmalspießer, davon mindestens ein Alttier, entnommen wurden. Wird kein Alttier erlegt, muss ein weiteres Stück Kahlwild
  bzw. Schmalspießer erlegt werden.“
* **§ 45 Abs 3:** „hat den Abschussplan längstens bis zum 15. April jeden Jahres bei der Bezirksverwaltungsbehörde anzuzeigen.“
* **§ 45 Abs 3:** „Erfolgt die Festsetzung nicht binnen acht Wochen ab Ablauf der Frist, gilt der Abschussplan des vorangegangenen
  Jagdjahres.“
* **§ 45 Abs 4:** „Erfolgt die Festsetzung nicht binnen acht Wochen ab Einlangen bei der Bezirksverwaltungsbehörde, gilt der angezeigte
  Abschussplan.“
* **§ 46 Abs 1:** „innerhalb von zwei Wochen nach dessen Abschuss bzw. Auffinden der Bezirksverwaltungsbehörde zu melden. Hinsichtlich der
  sonstigen Wildarten ist der Abschuss und das Auffinden von toten Stücken jeweils am 15. des Folgemonats der Bezirksverwaltungsbehörde zu
  melden.“
* **§ 89 Abs 1 Z 12:** „der Anzeigepflicht gemäß § 45 Abs. 3 oder der Meldepflicht gemäß § 46 Abs. 1 nicht oder nicht rechtzeitig
  nachkommt,“
* **§ 89 Abs 2 Z 10:** „den Bestimmungen über den Abschussplan (§§ 45 und 46) bzw. einer auf Grund des § 45 Abs. 7 erlassenen Verordnung“
* **§ 90 Abs 14:** „Abschusspläne, die zum Zeitpunkt des Inkrafttretens dieses Landesgesetzes aufrecht sind, gelten bis zu deren Ablauf
  weiter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (VwGH, Rechtssätze, ‚JagdG OÖ 1964 §50‘, die Vorgängerbestimmung): 5 Treffer zur Anhörung der
Sachverständigen und zur Parteistellung; keiner zu den hier gerechneten Fristen und Zahlen. Zum Gesetz von 2024: ‚JagdG OÖ 2024‘ 11 Treffer (10 gelesen: §§ 9, 43, 84),
‚§ 45‘ ein Treffer (Ra 2025/03/0022, Berner Konvention beim Rotwild); keiner entscheidet eine hier gerechnete Frist oder Zahl.

## Befunde

* **Hirschfreigabe ohne Alttier (`vier_stueck_reichen_ohne_alttier`):** Drei Stück Kahlwild oder Schmalspießer mit einem Alttier
  genügen; ohne Alttier braucht es vier.
* **Zwei Strafrahmen für die Fristen:** Die versäumte Anzeige (§ 45 Abs 3) oder Meldung (§ 46 Abs 1) steht in § 89 Abs 1 Z 12 (bis
  10 000 Euro) und fällt zugleich unter den Wortlaut des Abs 2 Z 10 (bis 20 000 Euro). Das Modell wendet die besondere Z 12 an
  (**Lesart**).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob die Meldefrist des § 46 Abs 1 und die Anzeigefrist des § 45 Abs 3 an freien Tagen verschoben werden (beide Enden, dazwischen
  `offen`).

## Geltungsbeginn

Das Gesetz gilt seit 1. April 2024 (§ 91 Abs 1). Die Funktionen mit Datum und die Formen `…Am` geben für frühere Tage `none`.
Pläne, die an diesem Tag aufrecht waren, gelten bis zum Ablauf weiter (§ 90 Abs 14, nicht gerechnet).

## Nicht modelliert

* § 45 Abs 3 Satz 2 (verspätete Begehung wegen Witterung) wird nur als `spaetestens1Juni` geführt; Abs 4 Satz 1 (Bedenken),
  Abs 5 (mehrere Bezirke), Abs 6 (Änderungen), Abs 7 (Verordnung), § 46 Abs 2 bis 8 (Verantwortung, Zwangsabschuss durch Dritte,
  Trophäen), § 44 (Abschusssperre).
* Die Form der Meldung: seit dem Jagdjahr 2025/2026 nur über die Jagddatenbank (§ 90 Abs 15).
* Verschulden, Strafbemessung, Verfall, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 46, 89 Oö. Jagdgesetz 2024: Abschussplan bis 15. April, Fiktion nach acht Wochen, Meldung binnen zwei Wochen, Hirschfreigabe | `vier_stueck_reichen_ohne_alttier`

namespace AustrianLawLean.OoeJagdG.Abschuss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Inkrafttreten (§ 91 Abs 1). -/
def geltungAb : Datum := ⟨2024, 4, 1⟩

/-- § 45 Abs 1 und 2: Braucht der Abschuss nach diesen Absätzen einen Abschussplan? Eine Verordnung nach Abs 7 kann weitere
    Wildarten erfassen (nicht gerechnet). Schalenwild außer Schwarzwild; `planfreiAbs2`: Schmalspießer,
    Kahlwild oder Hirsch der Klasse III in einem Jagdgebiet, in dem Rotwild nur Wechselwild ist, oder außerhalb der
    Rotwild-Kerngebiete. -/
def planNoetig (schalenwild schwarzwild planfreiAbs2 : Bool) : Bool := schalenwild && !schwarzwild && !planfreiAbs2

/-- § 45 Abs 2 Satz 2 und 3: Ist in einem Gebiet des Abs 2 die Schranke für die Entnahme eines Hirsches der Klasse I oder II
    erfüllt? `stueck` sind Kahlwild und Schmalspießer der letzten drei Jahre, `alttiere` die darin enthaltenen Alttiere. Die
    Hirsche der Klasse I und II selbst nimmt Abs 2 nicht vom Abschussplan aus. -/
def hirschEntnahmeSchranke (stueck alttiere : Nat) : Bool :=
  (decide (3 ≤ stueck) && decide (1 ≤ alttiere)) || decide (4 ≤ stueck)

/-- § 45 Abs 3 Satz 1: Anzeige bis 15. April. -/
def anzeigeRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb tag && Datum.le geltungAb ⟨jahr, 4, 15⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 15⟩ tag) else none

/-- § 45 Abs 3 Satz 2: Höchstgrenze bei verspäteter Begehung: längstens bis 1. Juni. Die Voraussetzung (Begehung wegen der Witterung
    nicht rechtzeitig möglich) und die Frist von drei Tagen nach der frühestmöglichen Begehung prüft die Funktion nicht. -/
def spaetestens1Juni (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb tag && Datum.le geltungAb ⟨jahr, 6, 1⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 6, 1⟩ tag) else none

/-- Ausgang der Acht-Wochen-Regeln. -/
inductive Geltung where
  /-- Der Plan der Behörde. -/
  | behoerde
  /-- § 45 Abs 3 Satz 4: der Plan des Vorjahres. -/
  | vorjahr
  /-- § 45 Abs 4 Satz 3: der angezeigte Plan. -/
  | angezeigt
  /-- Die acht Wochen laufen noch. -/
  | nochOffen
  deriving DecidableEq, Repr

/-- Tage einer Acht-Wochen-Frist. -/
def achtWochen : Nat := 56

/-- § 45 Abs 3 Satz 3 und 4 und Abs 4 Satz 3: Die Frist läuft `beginn` (Ablauf der Anzeigefrist bzw. Einlangen), die Behörde hat
    acht Wochen. `festsetzung` ist der Tag des Bescheids (`none`: keiner), `sonst` die Fiktion (`vorjahr` oder `angezeigt`). Ob
    sich ein freies Ende der Behördenfrist verschiebt, ist offen (zwischen rechnerischem und verschobenem Ende `none`). `none` auch
    für unmögliche Eingaben: `sonst` ist keine Fiktion oder der Bescheid liegt nach `heute`. -/
def planGeltung (beginn heute : Datum) (festsetzung : Option Datum) (sonst : Geltung) : Option Geltung :=
  if !Datum.le geltungAb beginn || sonst == .behoerde || sonst == .nochOffen then none
  else if (match festsetzung with | some f => Datum.lt heute f | none => false) then none
  else
    let ende := Datum.plusTage beginn achtWochen
    match festsetzung with
    | some f =>
        match rechtzeitigMitOderOhneVerschiebung ende f with
        | .ja => some .behoerde
        | .nein => some sonst
        | .offen => none
    | none =>
        match rechtzeitigMitOderOhneVerschiebung ende heute with
        | .ja => some .nochOffen
        | .nein => some sonst
        | .offen => none

/-- § 46 Abs 1: Meldefrist für Schalenwild: zwei Wochen ab Abschuss, bei tot aufgefundenem Schwarzwild (nur dieses Schalenwild
    nennt der Satz) ab dem Auffinden. `none` auch für eine Meldung vor dem Ereignis. Gilt nicht, wo das Gesetz die Meldung
    unverzüglich verlangt: Abschuss nach § 46 Abs 4 (kümmerndes, verletztes, verwaistes Wild) und Abschuss in einer geschützten
    Kulturfläche (§ 43 Abs 1). -/
def meldungSchalenwild (ereignis meldung : Datum) : Option Wertung :=
  if Datum.le geltungAb ereignis && Datum.le ereignis meldung then
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ereignis 14) meldung)
  else none

/-- Der 15. des Folgemonats. -/
def fuenfzehnterFolgemonat (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 15⟩ else ⟨d.jahr, d.monat + 1, 15⟩

/-- § 46 Abs 1 Satz 2: Sonstige Wildarten „am 15. des Folgemonats“, gelesen als Frist bis zu diesem Tag (**Lesart**). -/
def meldungSonstige (ereignis meldung : Datum) : Option Wertung :=
  if Datum.le geltungAb ereignis && Datum.le ereignis meldung then
    some (rechtzeitigMitOderOhneVerschiebung (fuenfzehnterFolgemonat ereignis) meldung)
  else none

/-- Verstöße im Sinn des § 89, soweit hier gerechnet. -/
inductive Tat where
  /-- Anzeige (§ 45 Abs 3) oder Meldung (§ 46 Abs 1) nicht oder verspätet (Abs 1 Z 12). -/
  | fristversaeumnis
  /-- Sonst gegen §§ 45, 46 (Abs 2 Z 10). Nicht darunter fallen die Trophäenausfuhr nach § 46 Abs 8 (Abs 1 Z 13, bis 10 000 Euro)
  und Anordnungen nach § 46 Abs 6 und 7 (Abs 2 Z 11). -/
  | planverstoss
  deriving DecidableEq, Repr

/-- § 89: Höchststrafe in Euro und Ersatzfreiheitsstrafe in Tagen (eine bzw. zwei Wochen). -/
def strafrahmen : Tat → Nat × Nat
  | .fristversaeumnis => (10000, 7)
  | .planverstoss => (20000, 14)

/-- § 45 Abs 2: Ohne Alttier genügen vier Stück, drei nicht. -/
theorem vier_stueck_reichen_ohne_alttier :
    hirschEntnahmeSchranke 4 0 = true ∧ hirschEntnahmeSchranke 3 0 = false ∧ hirschEntnahmeSchranke 3 1 = true ∧ hirschEntnahmeSchranke 2 2 = false := by
  decide

/-- § 45 Abs 2: Mehr erlegtes Kahlwild nimmt die Freigabe nie. -/
theorem hirschEntnahmeSchranke_monoton (s a s' a' : Nat) (hs : s ≤ s') (ha : a ≤ a') (h : hirschEntnahmeSchranke s a = true) : hirschEntnahmeSchranke s' a' = true := by
  simp only [hirschEntnahmeSchranke, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- § 45 Abs 3 und 4: Ein Bescheid ist nur innerhalb der acht Wochen wirksam. -/
theorem spaeter_bescheid_weicht_der_fiktion (b h f : Datum) (s : Geltung) (hb : Datum.le geltungAb b = true)
    (hs : s ≠ .behoerde ∧ s ≠ .nochOffen) (hh : Datum.lt h f = false)
    (hf : rechtzeitigMitOderOhneVerschiebung (Datum.plusTage b achtWochen) f = .nein) : planGeltung b h (some f) s = some s := by
  simp [planGeltung, hb, hf, hs.1, hs.2, hh]

/-- Fristen an der Grenze: 15. April 2028 ist ein Samstag. -/
example :
    anzeigeRechtzeitig 2028 ⟨2028, 4, 15⟩ = some .ja ∧ anzeigeRechtzeitig 2028 ⟨2028, 4, 18⟩ = some .offen ∧
    anzeigeRechtzeitig 2028 ⟨2028, 4, 19⟩ = some .nein ∧ anzeigeRechtzeitig 2024 ⟨2024, 3, 31⟩ = none ∧
    spaetestens1Juni 2027 ⟨2027, 6, 1⟩ = some .ja ∧ spaetestens1Juni 2027 ⟨2027, 6, 2⟩ = some .nein := by
  decide +kernel

/-- Acht Wochen ab 15. April 2027 enden am 10. Juni 2027. -/
example :
    Datum.plusTage ⟨2027, 4, 15⟩ achtWochen = ⟨2027, 6, 10⟩ ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 6, 10⟩ none .vorjahr = some .nochOffen ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 6, 11⟩ none .vorjahr = some .vorjahr ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 6, 10⟩) .angezeigt = some .behoerde ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 6, 11⟩) .angezeigt = some .angezeigt ∧
    planGeltung ⟨2024, 3, 1⟩ ⟨2024, 7, 1⟩ none .vorjahr = none ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 7, 1⟩ none .behoerde = none ∧ planGeltung ⟨2027, 4, 15⟩ ⟨2027, 7, 1⟩ none .nochOffen = none ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 2⟩) .vorjahr = none ∧
    planGeltung ⟨2027, 4, 15⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩) .vorjahr = some .behoerde := by
  decide +kernel

/-- Meldefristen. -/
example :
    meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 15⟩ = some .ja ∧
    meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 16⟩ = some .nein ∧
    meldungSchalenwild ⟨2027, 10, 2⟩ ⟨2027, 10, 18⟩ = some .offen ∧
    fuenfzehnterFolgemonat ⟨2027, 12, 3⟩ = ⟨2028, 1, 15⟩ ∧ fuenfzehnterFolgemonat ⟨2027, 3, 31⟩ = ⟨2027, 4, 15⟩ ∧
    meldungSonstige ⟨2027, 3, 31⟩ ⟨2027, 4, 15⟩ = some .ja ∧ meldungSonstige ⟨2027, 3, 31⟩ ⟨2027, 4, 16⟩ = some .nein ∧
    meldungSonstige ⟨2024, 3, 31⟩ ⟨2024, 4, 16⟩ = none ∧
    strafrahmen .fristversaeumnis = (10000, 7) ∧ strafrahmen .planverstoss = (20000, 14) ∧
    planNoetig true false false = true ∧ planNoetig true true false = false ∧ planNoetig false false false = false ∧
    planNoetig true false true = false := by
  decide +kernel

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Ein Ergebnis gilt nur ab `geltungAb`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb stichtag then some x else none

/-- `planNoetig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def planNoetigAm (stichtag : Datum) (schalenwild schwarzwild planfreiAbs2 : Bool) : Option Bool :=
  amStichtag stichtag (planNoetig schalenwild schwarzwild planfreiAbs2)

/-- `hirschEntnahmeSchranke` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def hirschEntnahmeSchrankeAm (stichtag : Datum) (stueck alttiere : Nat) : Option Bool :=
  amStichtag stichtag (hirschEntnahmeSchranke stueck alttiere)

/-- `strafrahmen` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def strafrahmenAm (stichtag : Datum) (x : Tat) : Option (Nat × Nat) :=
  amStichtag stichtag (strafrahmen x)

/-- 31. März und 1. April 2024. -/
theorem stichtag_grenze_ooe_abschuss :
    planNoetigAm ⟨2024, 3, 31⟩ true false false = none ∧ planNoetigAm ⟨2024, 4, 1⟩ true false false = some true := by decide

end AustrianLawLean.OoeJagdG.Abschuss
