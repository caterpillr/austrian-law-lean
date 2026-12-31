import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ LVBG: Nebengebühren, Rufbereitschaft und Reisebeihilfe (§ 36 Abs 2, 4, 9 bis 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am 31. Dezember 2026. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 36 (`LNO40071277`, seit 30. Jänner 2024), davor `LNO40065505` (1. Jänner 2023 bis 29. Jänner 2024) und
`LNO40006134` (bis 31. Dezember 2022).

Zitate:
* **§ 36 Abs 2**: „Wird ein Vertragsbediensteter des Entlohnungsschemas II vorübergehend zu Arbeiten verwendet, für die eine höhere Entlohnungsgruppe vorgesehen ist, so
  gebührt ihm eine qualitative Mehrdienstleistungsentschädigung für jede Stunde der höherwertigen Verwendung in der Höhe des Unterschiedsbetrages zwischen dem
  Stundenlohn der höheren Entlohnungsgruppe und dem Stundenlohn der Entlohnungsgruppe, in die er eingereiht ist.“
* **§ 36 Abs 4**: „für jede Stunde einer Rufbereitschaft an Werktagen 0,5 v.T. des Gehaltes der Gehaltsstufe 4 der Gehaltsklasse 12 gemäß § 67 Abs. 3 NÖ LBG zuzüglich
  allfälliger Teuerungszulagen“ und „für jede Stunde einer Rufbereitschaft an Sonn- und Feiertagen 0,7 v.T.“
* **§ 36 Abs 9**: „Die Reisebeihilfe ist für jeden Tag des Anspruches auf Zuteilungsgebühr oder Versetzungsgebühr um 1 % – höchstens um 20 % im Monat – zu kürzen.“
* **§ 36 Abs 10**: „Bei einer Dienstverhinderung infolge Krankheit oder Unfalles (§§ 40 und 48) ist die Reisebeihilfe mit dem ersten Tag der Dienstabwesenheit
  einzustellen.“ und „nach sechs Wochen einzustellen, wobei eine weitere derartige Dienstverhinderung, die innerhalb von sechs Wochen nach Wiederantritt des Dienstes
  eintritt, als Fortsetzung der früheren Dienstverhinderung gilt.“
* **§ 36 Abs 11**: „Der Auszahlungsbetrag einer Reisebeihilfe und der Ersatz gemäß Abs. 12 ist auf volle 10 Cent zu runden, indem Beträge unter 5 Cent
  unberücksichtigt bleiben und Beträge von 5 und mehr Cent auf die nächsten vollen 10 Cent gerundet werden.“
* **§ 36 Abs 12**: „sind pro Arbeitstag für die ersten 30 Arbeitstage bei derselben Dienststelle 37,5 %, ab dem 31. Arbeitstag 12,5 % der Tagesgebühr gemäß § 109
  Abs. 2 NÖ LBG, zu vergüten.“ und „Für die erste nach der Aufnahme in den NÖ Landesdienst zugewiesene Dienststelle gebührt in keinem Fall ein Ersatz der
  Verpflegskosten.“
* **§ 36 Abs 13**: „Auf den Ersatz der Fahrt- und Verpflegskosten besteht kein Anspruch, wenn die Dienststelle im Wohnort (Katastralgemeinde) liegt oder nicht weiter als
  zwei Kilometer vom Wohnsitz entfernt ist, oder während einer Abwesenheit vom Dienst.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen mit Stichtag geben vor dem 1. Jänner 2015 `none`: Ältere Fassungen führt das RIS nicht. Die Bezugsgröße der Rufbereitschaft wechselt am 1. Jänner 2023
(§ 70 Abs 13); die Abs 2 und 9 bis 13 sind in den drei Fassungen bis auf die Berufsbezeichnung (seit 30. Jänner 2024 Aushilfselementarpädagoginnen statt
Aushilfskindergärtnerinnen) gleich.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 mit ‚NÖ LVBG §36‘ (Justiz kein, Vwgh ein Rechtssatz). Der Rechtssatz (VwGH 7. August 2002, 2001/08/0219,
ECLI:AT:VWGH:2002:2001080219.X02) betrifft die Turnusdienstzulage in der Entgeltsicherung nach § 14 MSchG und keinen der hier gerechneten Absätze.

## Lesarten

* Die Beträge der Rufbereitschaft werden in Zehntausendstel Cent geführt: Abs 4 ordnet keine Rundung an (Abs 11 rundet nur die Reisebeihilfe und den Ersatz nach Abs 12).
* ‚Nach sechs Wochen‘ (Abs 10) heißt: Die ersten 42 Tage der Abwesenheit gebührt die Beihilfe noch, ab dem 43. nicht. ‚Innerhalb von sechs Wochen nach
  Wiederantritt‘ heißt: Zwischen Wiederantritt und neuer Verhinderung liegen höchstens 42 Tage.

## Nicht modelliert

* § 36 Abs 10 Satz 1 zum Urlaub mit Bezügen (berührt die Reisebeihilfe nicht). `Fruehere` fasst eine frühere Verhinderung;
  bei einer Kette von Verhinderungen summiert der Aufrufer die Tage.
* § 36 Abs 1 (sinngemäße Geltung von §§ 70 bis 72 DPL 1972 und der Reisegebühren des NÖ LBG; für Vertragslehrer siehe `NOeLVBG.Sondergruppen`), Abs 3
  (Sonn- und Feiertagszulage nach § 71 Abs 7 DPL 1972).
* § 36 Abs 5 bis 8 und die Anlage (wem die Reisebeihilfe gebührt und in welcher Höhe: Eingabe als Betrag), Abs 12 lit a (Fahrtkosten).
* Abs 13 Satz 1 und 3 (Geltendmachung monatlich im Nachhinein ohne genannte Folge; Anrechnung bei Dienstreisen).
-/

-- Modultabelle: § 36 Abs 2, 4, 9 bis 13 NÖ LVBG (Rufbereitschaft, Mehrdienstleistung, Reisebeihilfe, Verpflegskosten) | `reisebeihilfe_kuerzung_hoechstens_ein_fuenftel`, `rueckfall_gilt_als_fortsetzung`, `verpflegung_nie_ueber_dem_hohen_satz`

namespace AustrianLawLean.NOeLVBG.Nebengebuehren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag, für den die Fassungen im RIS vorliegen. -/
def beginn : Datum := ⟨2015, 1, 1⟩

/-- Ab diesem Tag gilt die neue Bezugsgröße der Rufbereitschaft (§ 70 Abs 13). -/
def beginnNeuerBezug : Datum := ⟨2023, 1, 1⟩

/-! ## § 36 Abs 2: qualitative Mehrdienstleistungsentschädigung -/

/-- § 36 Abs 2: Entschädigung in Cent für `stunden` Stunden höherwertiger Verwendung. Löhne sind Stundenlöhne in Cent. `none`: Die Person ist nicht im
Entlohnungsschema II, oder bei höher entlohnter Verwendung steht nicht fest, dass sie vorübergehend ist (auch wenn sie feststehend nicht vorübergehend ist:
Abs 2 sagt dazu nichts). Ist die Gruppe der Verwendung nicht höher entlohnt,
gebührt nichts nach Abs 2. -/
def mehrdienstQualitativ (schemaII : Bool) (voruebergehend : Wertung) (lohnHoeher lohnEigen stunden : Nat) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag beginn = true ∨ schemaII = false then none
  else match voruebergehend with
    | .ja => some ((lohnHoeher - lohnEigen) * stunden)
    | _ => if lohnHoeher ≤ lohnEigen then some 0 else none

/-- Zehn Stunden mit zwei Euro Unterschied sind zwanzig Euro; ohne Schema II oder mit offener Dauer weiß die Funktion nichts. -/
theorem mehrdienst_beispiel :
    mehrdienstQualitativ true .ja 1700 1500 10 ⟨2027, 3, 1⟩ = some 2000 ∧ mehrdienstQualitativ false .ja 1700 1500 10 ⟨2027, 3, 1⟩ = none ∧
    mehrdienstQualitativ true .offen 1700 1500 10 ⟨2027, 3, 1⟩ = none ∧ mehrdienstQualitativ true .offen 1500 1500 10 ⟨2027, 3, 1⟩ = some 0 ∧
    mehrdienstQualitativ true .ja 1700 1500 10 ⟨2014, 12, 31⟩ = none := by decide

/-! ## § 36 Abs 4: Rufbereitschaft -/

/-- Die Gehaltsstufe und Gehaltsklasse des NÖ LBG, deren Gehalt die Rufbereitschaft bemisst. -/
structure Bezugsstufe where
  klasse : Nat
  stufe : Nat
  deriving DecidableEq, Repr

/-- § 36 Abs 4: die Bezugsgröße an einem Tag: bis 31. Dezember 2022 Gehaltsstufe 16 der Gehaltsklasse 5, seit 1. Jänner 2023 Gehaltsstufe 4 der Gehaltsklasse 12. -/
def bezugsstufe (stichtag : Datum) : Option Bezugsstufe :=
  if Datum.lt stichtag beginn = true then none
  else if Datum.lt stichtag beginnNeuerBezug = true then some ⟨5, 16⟩ else some ⟨12, 4⟩

/-- § 36 Abs 4: Entschädigung in Zehntausendstel Cent. `gehalt` ist das Gehalt der `bezugsstufe` samt Teuerungszulagen in Cent, `werk` und `sonn` sind die
Stunden an Werktagen und an Sonn- und Feiertagen (0,5 bzw. 0,7 vom Tausend je Stunde). -/
def rufbereitschaft (gehalt werk sonn : Nat) : Nat := gehalt * (5 * werk + 7 * sonn)

/-- Die Bezugsgröße wechselt genau mit dem 1. Jänner 2023. -/
theorem bezugsstufe_grenze :
    bezugsstufe ⟨2022, 12, 31⟩ = some ⟨5, 16⟩ ∧ bezugsstufe ⟨2023, 1, 1⟩ = some ⟨12, 4⟩ ∧ bezugsstufe ⟨2014, 12, 31⟩ = none ∧
    bezugsstufe ⟨2015, 1, 1⟩ = some ⟨5, 16⟩ := by decide

/-- Eine Stunde an einem Sonn- oder Feiertag bringt immer das 1,4fache einer Werktagsstunde. -/
theorem sonntagsstunde_ist_sieben_fuenftel (gehalt : Nat) : 5 * rufbereitschaft gehalt 0 1 = 7 * rufbereitschaft gehalt 1 0 := by
  unfold rufbereitschaft; omega

example : 5 * rufbereitschaft 400000 0 1 = 7 * rufbereitschaft 400000 1 0 := sonntagsstunde_ist_sieben_fuenftel 400000

/-- Bei einem Bezugsgehalt von 4 000 € bringt eine Werktagsstunde 2,00 € (2 000 000 Zehntausendstel Cent sind 200 Cent), eine Sonntagsstunde 2,80 €. -/
theorem rufbereitschaft_beispiel : rufbereitschaft 400000 1 0 = 2000000 ∧ rufbereitschaft 400000 0 1 = 2800000 := by decide

/-! ## § 36 Abs 9 und 11: Kürzung und Rundung der Reisebeihilfe -/

/-- § 36 Abs 9: Kürzung in Prozent bei `tage` Tagen mit Anspruch auf Zuteilungs- oder Versetzungsgebühr im Monat. -/
def kuerzungProzent (tage : Nat) : Nat := min tage 20

/-- § 36 Abs 11: Rundung eines Betrags in Hundertstel Cent auf volle 10 Cent; Ergebnis in Cent. -/
def rundeZehnCent (hundertstelCent : Nat) : Nat := (hundertstelCent + 500) / 1000 * 10

/-- § 36 Abs 9 und 11: die Reisebeihilfe eines Monats in Cent nach der Kürzung und Rundung. `betrag` ist die monatliche Reisebeihilfe in Cent nach der Anlage. -/
def reisebeihilfe (betrag tage : Nat) : Nat := rundeZehnCent (betrag * (100 - kuerzungProzent tage))

/-- Die Kürzung nimmt nie mehr als ein Fünftel, gleich wie viele Tage es sind. -/
theorem reisebeihilfe_kuerzung_hoechstens_ein_fuenftel (tage : Nat) : kuerzungProzent tage ≤ 20 := by
  unfold kuerzungProzent; omega

example : kuerzungProzent 31 ≤ 20 := reisebeihilfe_kuerzung_hoechstens_ein_fuenftel 31

/-- Mehr Tage Zuteilungsgebühr erhöhen die Reisebeihilfe nie. -/
theorem reisebeihilfe_faellt (betrag a b : Nat) (h : a ≤ b) : reisebeihilfe betrag b ≤ reisebeihilfe betrag a := by
  have hk : kuerzungProzent a ≤ kuerzungProzent b := by unfold kuerzungProzent; omega
  have hm : betrag * (100 - kuerzungProzent b) ≤ betrag * (100 - kuerzungProzent a) := Nat.mul_le_mul_left _ (by omega)
  unfold reisebeihilfe rundeZehnCent
  exact Nat.mul_le_mul_right _ (Nat.div_le_div_right (by omega))

example : reisebeihilfe 10000 5 ≤ reisebeihilfe 10000 4 := reisebeihilfe_faellt 10000 4 5 (by omega)

/-- Ab dem 20. Tag ändert jeder weitere Tag nichts; 100,00 € werden bei 1 Tag zu 99,00 €, bei 25 Tagen zu 80,00 €. Die Rundung: 4 Cent fallen weg, 5 Cent
gehen auf. -/
theorem reisebeihilfe_beispiele :
    reisebeihilfe 10000 1 = 9900 ∧ reisebeihilfe 10000 20 = 8000 ∧ reisebeihilfe 10000 25 = 8000 ∧ reisebeihilfe 10000 0 = 10000 ∧
    rundeZehnCent 100499 = 1000 ∧ rundeZehnCent 100500 = 1010 ∧ rundeZehnCent 100400 = 1000 := by decide

/-! ## § 36 Abs 10: Krankenstand -/

/-- Eine frühere Verhinderung derselben Art: `tage` Tage und `abstand` Tage zwischen Wiederantritt und Beginn der neuen. -/
structure Fruehere where
  tage : Nat
  abstand : Nat
  deriving DecidableEq, Repr

/-- § 36 Abs 10: die Tage, die vor dem `tag`-ten Tag der neuen Verhinderung mitzählen: Die frühere zählt nur, wenn die neue innerhalb von sechs Wochen
(höchstens 42 Tage) nach dem Wiederantritt eintritt. -/
def vorzeit (f : Option Fruehere) : Nat :=
  match f with
  | some v => if v.abstand ≤ 42 then v.tage else 0
  | none => 0

/-- § 36 Abs 10: Gebührt die Reisebeihilfe noch am `tag`-ten Tag (ab 1) der Dienstabwesenheit wegen Krankheit oder Unfalls? `gruppeEinsBisVier` heißt: die
Beihilfe nach Anlage zu § 36 Abs 5 bis 11 lit A Z 1 bis 4. Sonst wird sie mit dem ersten Tag eingestellt. -/
def gebuehrtBeiKrankheit (gruppeEinsBisVier : Bool) (f : Option Fruehere) (tag : Nat) : Bool :=
  gruppeEinsBisVier && decide (vorzeit f + tag ≤ 42)

/-- Außerhalb der Gruppe 1 bis 4 gebührt sie an keinem Krankheitstag. -/
theorem ohne_gruppe_ab_dem_ersten_tag (f : Option Fruehere) (tag : Nat) : gebuehrtBeiKrankheit false f tag = false := by
  simp [gebuehrtBeiKrankheit]

example : gebuehrtBeiKrankheit false none 1 = false := ohne_gruppe_ab_dem_ersten_tag none 1

/-- Ein Rückfall innerhalb von 42 Tagen nach dem Wiederantritt setzt die frühere Frist fort: Nach 40 Tagen bleiben noch zwei. Nach 43 Tagen Abstand beginnt
sie neu. -/
theorem rueckfall_gilt_als_fortsetzung :
    gebuehrtBeiKrankheit true (some ⟨40, 42⟩) 2 = true ∧ gebuehrtBeiKrankheit true (some ⟨40, 42⟩) 3 = false ∧
    gebuehrtBeiKrankheit true (some ⟨40, 43⟩) 42 = true ∧ gebuehrtBeiKrankheit true (some ⟨40, 43⟩) 43 = false ∧
    gebuehrtBeiKrankheit true none 42 = true ∧ gebuehrtBeiKrankheit true none 43 = false := by decide

/-! ## § 36 Abs 12 und 13: Verpflegskosten der Aushilfselementarpädagoginnen -/

/-- Die Lage nach Abs 12 und 13. -/
structure Aushilfe where
  /-- Abs 12 Einleitung: Ist vereinbart, dass bei Bedarf an jedem Landeskindergarten Dienst geleistet wird? -/
  jederKindergarten : Bool
  /-- Abs 12 Einleitung: Entsteht der Verpflegungsaufwand durch Dienstortwechsel? -/
  durchDienstortwechsel : Bool
  /-- Ständig wechselnder Dienstort? -/
  wechselnd : Bool
  /-- Ist es die erste nach der Aufnahme in den Landesdienst zugewiesene Dienststelle? -/
  ersteDienststelle : Bool
  /-- Liegt die Dienststelle in der Katastralgemeinde des Wohnorts? -/
  imWohnort : Bool
  /-- Entfernung vom Wohnsitz in Metern. -/
  meter : Nat
  deriving DecidableEq, Repr

/-- § 36 Abs 12 lit b und Abs 13: Satz der Tagesgebühr in Promille für den `arbeitstag`-ten Arbeitstag (ab 1) bei derselben Dienststelle. `abwesend`:
Abwesenheit vom Dienst an diesem Tag. `none`: ohne die Vereinbarung der Einleitung gilt Abs 12 nicht, und zu einem
Aufwand, der nicht durch Dienstortwechsel entsteht, sagt er nichts. -/
def verpflegsPromille (a : Aushilfe) (arbeitstag : Nat) (abwesend : Bool) : Option Nat :=
  if a.jederKindergarten = false ∨ a.durchDienstortwechsel = false then none
  else if a.ersteDienststelle || a.imWohnort || abwesend || decide (a.meter ≤ 2000) then some 0
  else if a.wechselnd then some 375 else if arbeitstag ≤ 30 then some 375 else some 125

/-- Beispiel: ohne wechselnden Dienstort, 5 km entfernt. -/
def beispielAushilfe : Aushilfe := ⟨true, true, false, false, false, 5000⟩

/-- Der Satz ist nie höher als 37,5 %. -/
theorem verpflegung_nie_ueber_dem_hohen_satz (a : Aushilfe) (t : Nat) (abwesend : Bool) (x : Nat) (h : verpflegsPromille a t abwesend = some x) :
    x ≤ 375 := by
  unfold verpflegsPromille at h
  split at h
  · simp at h
  · split at h
    · cases Option.some.inj h; omega
    · split at h
      · cases Option.some.inj h; omega
      · split at h <;> (cases Option.some.inj h; omega)

example : (125 : Nat) ≤ 375 := verpflegung_nie_ueber_dem_hohen_satz beispielAushilfe 31 false 125 (by decide)

/-- Der 30. Arbeitstag bringt noch 37,5 %, der 31. nur 12,5 %; mit wechselndem Dienstort bleibt es bei 37,5 %. Bei genau 2 km, in der ersten Dienststelle und
in Abwesenheit gebührt nichts. -/
theorem verpflegung_beispiele :
    verpflegsPromille beispielAushilfe 30 false = some 375 ∧ verpflegsPromille beispielAushilfe 31 false = some 125 ∧
    verpflegsPromille { beispielAushilfe with wechselnd := true } 31 false = some 375 ∧
    verpflegsPromille { beispielAushilfe with meter := 2000 } 1 false = some 0 ∧ verpflegsPromille { beispielAushilfe with meter := 2001 } 1 false = some 375 ∧
    verpflegsPromille { beispielAushilfe with ersteDienststelle := true } 1 false = some 0 ∧
    verpflegsPromille { beispielAushilfe with imWohnort := true } 1 false = some 0 ∧ verpflegsPromille beispielAushilfe 1 true = some 0 ∧
    verpflegsPromille { beispielAushilfe with jederKindergarten := false } 1 false = none ∧
    verpflegsPromille { beispielAushilfe with durchDienstortwechsel := false } 1 false = none := by decide

/-- § 36 Abs 11 und 12: der Ersatz eines Monats in Cent, gerundet auf volle 10 Cent: `tagesgebuehr` in Cent, `erste` Arbeitstage des Monats mit 37,5 % und
`weitere` mit 12,5 %. -/
def verpflegsErsatzMonat (tagesgebuehr erste weitere : Nat) : Nat :=
  rundeZehnCent (tagesgebuehr * (375 * erste + 125 * weitere) / 10)

/-- Zehn Tage zu 37,5 % und zehn zu 12,5 % einer Tagesgebühr von 26,40 €: 132,00 €. -/
theorem verpflegs_monat_beispiel : verpflegsErsatzMonat 2640 10 10 = 13200 := by decide

end AustrianLawLean.NOeLVBG.Nebengebuehren
