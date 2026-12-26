import AustrianLawLean.TTG.Transport

/-!
# Tiertransportgesetz 2007: wer wofür bestraft wird (§ 21) und wohin die Strafgelder gehen (§ 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tiertransportgesetz 2007 (Gesetzesnummer 20005398), § 21
`NOR40245959`, § 22 `NOR40089271`, § 4 `NOR40089253`, § 24 `NOR40245960`.

## Geltungsbeginn

§ 21 Abs 1 und 4 in dieser Fassung gelten seit 1. September 2022 (§ 24 Abs 10); § 21 Abs 2 und 3, § 22 und § 4 sind seit dem
1. August 2007 unverändert. Die frühere Fassung des § 21 (`NOR40089270`, am 25. Dezember 2026 nachgelesen) nannte in Z 22 nur
§ 5 Abs. 2, in Z 29 nur ein Beförderungsverbot nach § 20 und in Abs 4 die Grenze von 100 statt 500 Euro. Funktionen mit Stichtag
antworten danach; die Strafrahmen nach der Ziffer stehen in `TTG.Transport` (`strafklasseAm`, dort erst ab 1. September 2022).

## Modellierte Bestimmungen

* **§ 21 Abs 1:** Die Ziffern 1 bis 29 mit den Verpflichteten, die der Wortlaut nennt: „als Organisator“ (Z 9), „als Organisator oder
  Transportunternehmer … oder als Tierhalter“ (Z 10), „als Tierhalter“ (Z 18), „als Betreiber von Sammelstellen“ (Z 19), „als
  Transportunternehmer“ (Z 21, 23 und 29), „als Flugplatzhalter, Transportunternehmer oder Begleitperson“ (Z 27), „als
  Eisenbahnunternehmer, Transportunternehmer oder Begleitperson“ (Z 28); die anderen Ziffern beginnen mit „Wer“. „sofern die Tat nicht den
  Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“.
* **§ 21 Abs 1 Z 29:** „als Transportunternehmer Tiere in oder durch Österreich befördert, obwohl ein Verbot oder anderslautende Regelung
  gemäß § 20 oder § 20a besteht“.
* **§ 21 Abs 3:** „Strafbar nach Abs. 1 und 2 ist ein Unternehmer auch dann, wenn er die dort genannten Verwaltungsübertretungen im Ausland
  setzt. Örtlich zuständig ist diesfalls jene Behörde, in deren Sprengel der Misstand bei der Beförderung im Zuge einer Kontrolle gemäß §§ 4
  oder 6 festgestellt wird, sonst jene Behörde, in deren Sprengel der Grenzübertritt in das Bundesgebiet erfolgte.“
* **§ 21 Abs 4:** „§ 50 VStG ist mit der Maßgabe anzuwenden, dass Geldstrafen bis 500 Euro sofort eingehoben werden können.“
* **§ 22 Abs 1 und 3:** „Die eingehobenen Strafgelder fließen dem Bundesland zu, in dessen Gebiet die Verwaltungsstrafe verhängt wird.“
  „In dem Falle, dass die Verwaltungsübertretung durch Organe des öffentlichen Sicherheitsdienstes wahrgenommen wurde, fließen 20 vH der
  eingenommenen Strafgelder der Gebietskörperschaft zu, die den Personal- und Sachaufwand für diese Organe zu tragen hat.“
* **§ 4 Abs 4:** Organe des öffentlichen Sicherheitsdienstes, soweit sie Straßenaufsichtsorgane sind, „haben … an der Vollziehung des § 21
  Abs. 1 Z 1, 2, 6, 7, 8 erster Halbsatz, 10, 14 erster Halbsatz, 15 und 26, soweit es sich um einen Transport auf der Straße handelt“
  mitzuwirken.

## Lesarten

* **Verpflichtete bei „Wer“ (Lesart im Anschluss an VwGH Ra 2020/02/0268):** Bei Ziffern, die mit „Wer“ beginnen, kann jede Rolle Täter
  sein; ob die Person an dem Vorgang beteiligt war, für den sie zuständig ist, ist eine Eingabe. Rollenangaben mit „als“ sind abschließend.
* **Sofort einheben:** „bis 500 Euro“ schließt 500 Euro ein.
* **§ 22 Abs 3 und Cent:** 20 vH von Cent-Beträgen sind als Bruch gerechnet (`Rat`); wie gerundet wird, sagt das Gesetz nicht.

## Rechtsprechung

`ris.py judikatur "TTG 2007 §21" --gericht Vwgh --text` am 25. Dezember 2026: 9 Rechtssätze, alle gelesen.

* **VwGH Ra 2020/02/0268, 18. 3. 2022, ECLI:AT:VWGH:2022:RA2020020268.L05:** »Aus § 21 TTG 2007 ist klar ableitbar, dass die Verantwortung
  für das Wohlergehen der Tiere sämtlichen Personen, die am Transportgeschehen, einschließlich Be- und Entladevorgänge, beteiligt sind,
  unterliegt.«
* **ECLI:AT:VWGH:2022:RA2020020268.L06** (ebenda): Der Lenker ist vom Wortlaut der Z 1 und der Z 4 erfasst, weil er die Beförderung
  durchführt und die Transportmittel benützt.
* **ECLI:AT:VWGH:2022:RA2020020268.L04** (ebenda): Bei Z 4 »kommt es nicht auf die Anzahl der Abweichungen von den Anforderungen an die
  Größe des Transportmittels an«; Bodenfläche und Standhöhe waren nicht zwei Einzelstrafen.
* **VwGH Ra 2024/02/0207, 28. 11. 2024, ECLI:AT:VWGH:2024:RA2024020207.L03:** Die Übertretungen nach Z 3 und Z 11 sind Ungehorsamsdelikte
  nach § 5 Abs 1 VStG: Der Beschuldigte muss glaubhaft machen, dass ihn kein Verschulden trifft. Für andere Ziffern sagt der Satz nichts.

## Befunde

* **Ein Verbot nach § 20a erfüllt Z 29 als unmittelbarer Täter nur der Transportunternehmer (`z29_nur_unternehmer`):** Wer nur
  Organisator oder Lenker ohne Unternehmereigenschaft ist, erfüllt Z 29 nach dem Wortlaut nicht als unmittelbarer Täter. Anstiftung,
  Beihilfe und die Verantwortung für juristische Personen sind nicht modelliert. Andere Ziffern (etwa Z 3 bei nicht transportfähigen
  Tieren) können andere Personen treffen.
* **Nach § 4 Abs 4 wirkt der öffentliche Sicherheitsdienst an neun Ziffern mit (bei Z 8 und 14 nur am ersten Halbsatz), und nur bei Straßentransporten (`polizei_nur_strasse`).** Die
  Hilfeleistung auf Ersuchen der Behörde nach Abs 5 ist davon nicht erfasst.
* **Wurde die Übertretung von Sicherheitsorganen wahrgenommen, geht ein Fünftel des Strafgelds an deren Kostenträger (`widmung_fuenftel`).**

## Nicht modelliert

* **Anstiftung und Beihilfe (§ 7 VStG, `NOR12063089`):** Wer vorsätzlich veranlasst, dass ein anderer eine Übertretung begeht,
  oder ihm das erleichtert, unterliegt der darauf gesetzten Strafe. `kommtAlsTaeter` und `z29Erfuellt` rechnen nur den
  unmittelbaren Täter; ihr `false` ist keine Entwarnung für Anstifter und Gehilfen.
* **Juristische Personen (§ 9 VStG, `NOR40095483`):** Wer zur Vertretung nach außen berufen ist oder als verantwortlicher
  Beauftragter bestellt wurde, ist verantwortlich. Das Modell bildet diese Personen nicht als eigene Rolle ab.
* Die Verwirklichung der einzelnen Tatbestände nach der Verordnung (EG) Nr. 1/2005 (Z 1 bis 7, 8 bis 21, 23 bis 25): Ob jemand
  zuwidergehandelt hat, ist Eingabe.
* Die Strafbemessung, die Verjährung und das Verfahren (VStG) außer § 50 in der Maßgabe des § 21 Abs 4.
* § 22 Abs 2 (Zweckwidmung der Gelder) und § 4 Abs 1 bis 3 und 5 (Kontrollorgane, Hilfeleistung).
* @nicht-modelliert 20005398/p4/abs1: Qualifikation der Kontrollorgane.
* @nicht-modelliert 20005398/p4/abs2: Verordnungsauftrag zur Ausbildung.
* @nicht-modelliert 20005398/p4/abs3: Mitwirkung der übrigen Organe: Aufgabenzuweisung.
* @nicht-modelliert 20005398/p4/abs5: Hilfeleistung auf Ersuchen: Organisation.
* @nicht-modelliert 20005398/p21/abs2: Strafrahmen der Tierseuchen-Übertretung steht in `TTG.Transport`.
* @nicht-modelliert 20005398/p21/abs5: Vorläufige Sicherheit steht in `TTG.Transport`.
* @nicht-modelliert 20005398/p22/abs2: Zweckwidmung der Verwendung.
* @nicht-modelliert 20005398/p24/abs1: Inkrafttreten, als Stichtag in `TTG.Transport`.
* @nicht-modelliert 20005398/p24/abs2: Außerkrafttreten der Vorgängergesetze.
* @nicht-modelliert 20005398/p24/abs3: Außerkrafttreten der Vorgängerverordnungen.
* @nicht-modelliert 20005398/p24/abs4: Am 1. August 2007 anhängige Verfahren: nur alte Fälle.
* @nicht-modelliert 20005398/p24/abs5: Umschreibung alter Zulassungen bis 31. Dezember 2007: abgelaufen.
* @nicht-modelliert 20005398/p24/abs6: Alte Befähigungsnachweise, ungültig seit 2008.
* @nicht-modelliert 20005398/p24/abs7: Verweisungen auf die Vorgängergesetze.
* @nicht-modelliert 20005398/p24/abs8: Verweisungen in alten Verordnungen.
* @nicht-modelliert 20005398/p24/abs9: Inkrafttreten des § 22a.
* @nicht-modelliert 20005398/p24/abs10: Inkrafttreten der Fassung 2022, als Stichtag der Funktionen verwendet.
-/

-- Modultabelle: §§ 4 Abs 4, 21 Abs 1, 3, 4, 22 TTG 2007 | `z29_nur_unternehmer`, `widmung_fuenftel`

namespace AustrianLawLean.TTG.Tatbestaende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TTG

/-- Rollen, die § 21 Abs 1 nennt; `sonstige` für andere am Transport Beteiligte (etwa den Lenker, der nicht selbst Unternehmer ist). -/
inductive Rolle where
  | organisator
  | transportunternehmer
  | tierhalter
  | sammelstellenbetreiber
  | flugplatzhalter
  | eisenbahnunternehmer
  | begleitperson
  | sonstige
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Welche Rollen nennt die Ziffer? `none` für „Wer“ (keine Einschränkung); für Zahlen außerhalb von 1 bis 29 ebenfalls
    `none`, sie prüft `kommtAlsTaeter`.
    @key 20005398/p21/abs1 -/
def genannteRollen (z : Nat) : Option (List Rolle) :=
  if z = 9 then some [.organisator]
  else if z = 10 then some [.organisator, .transportunternehmer, .tierhalter]
  else if z = 18 then some [.tierhalter]
  else if z = 19 then some [.sammelstellenbetreiber]
  else if z = 21 ∨ z = 23 ∨ z = 29 then some [.transportunternehmer]
  else if z = 27 then some [.flugplatzhalter, .transportunternehmer, .begleitperson]
  else if z = 28 then some [.eisenbahnunternehmer, .transportunternehmer, .begleitperson]
  else none

/-- Kann diese Rolle nach dem Wortlaut der Ziffer unmittelbarer Täter sein? `none` für Zahlen außerhalb von 1 bis 29. Die
    Beteiligung selbst (bei „Wer“) sowie Anstiftung und Beihilfe (§ 7 VStG) sind nicht geprüft. -/
def kommtAlsTaeter (z : Nat) (r : Rolle) : Option Bool :=
  if z < 1 ∨ 29 < z then none
  else some (match genannteRollen z with
    | none => true
    | some l => l.contains r)

/-- Ist eine Tat der Ziffer `z` eine Verwaltungsübertretung? `tat` ist die Verwirklichung des Tatbestands (Eingabe), `gerichtlich` die
    Wertung, ob sie eine gerichtlich strafbare Handlung bildet (Subsidiarität). `none` außerhalb der Ziffern 1 bis 29. Die
    Funktion prüft keinen Stichtag (Geltungsbeginn der Ziffern siehe Kopf und `TTG.Transport`). -/
def verwaltungsuebertretung (z : Nat) (r : Rolle) (tat : Bool) (gerichtlich : Wertung) : Option Wertung :=
  (kommtAlsTaeter z r).map fun t =>
    if t && tat then Wertung.nicht gerichtlich else .nein

/-- § 21 Abs 1 Z 29 ab dem Stichtag: Befördert der Transportunternehmer Tiere in oder durch Österreich, obwohl ein Verbot nach § 20 (seit
    2007) oder nach § 20a (seit 1. September 2022) besteht? `none` vor dem 1. August 2007. -/
def z29Erfuellt (stichtag : Datum) (r : Rolle) (befoerdert verbot20 verbot20a : Bool) : Option Bool :=
  if Datum.lt stichtag inKraft2007 then none
  else some ((r == .transportunternehmer) && befoerdert && (verbot20 || (Datum.le fassung2022 stichtag && verbot20a)))

/-- § 21 Abs 1 Z 22: `verletztAbs2` meint eine der vier Handlungen (nicht dulden, nicht unterstützen, Einsicht verweigern, Auskunft
    verweigern) zur Pflicht nach § 5 Abs 2 (`ja`); das bloße Nichtbefolgen einer Anordnung der Kontrollorgane ist damit nicht gemeint. Z 22 nennt seit 1. September 2022 auch
    § 5 Abs 6, zählt aber nur vier Handlungen auf (nicht dulden, nicht unterstützen, Einsicht oder Auskunft verweigern); ob die bloß versäumte
    Datenfrist des Abs 6 eine davon ist, ist `offen`. `none` vor dem 1. August 2007.
    @key 20005398/p21/abs1 -/
def z22Erfuellt (stichtag : Datum) (verletztAbs2 verletztAbs6 : Bool) : Option Wertung :=
  if Datum.lt stichtag inKraft2007 then none
  else some (if verletztAbs2 then .ja else if Datum.le fassung2022 stichtag && verletztAbs6 then .offen else .nein)

/-- § 21 Abs 1 Z 4 nach VwGH Ra 2020/02/0268: Mehrere Abweichungen von den Anforderungen an die Größe desselben Transportmittels
    (Bodenfläche, Standhöhe) sind eine Übertretung, nicht je eine. Für andere Mängel sagt der Rechtssatz nichts. -/
def uebertretungenZ4 (groessenAbweichungen : Nat) : Nat :=
  if groessenAbweichungen = 0 then 0 else 1

/-- VwGH Ra 2024/02/0207: Bei Z 3 und Z 11 muss der Beschuldigte das fehlende Verschulden glaubhaft machen (Ungehorsamsdelikt). `true`, wo
    der Rechtssatz das sagt; für andere Ziffern trifft er keine Aussage (`none`). -/
def ungehorsamsdelikt (z : Nat) : Option Bool :=
  if z = 3 ∨ z = 11 then some true else none

/-- Die Grenze des § 21 Abs 4 in Cent: 500 Euro seit 1. September 2022, davor 100 Euro (seit 1. August 2007); davor `none`. -/
def organmandatGrenze (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag inKraft2007 then none
  else if Datum.lt stichtag fassung2022 then some 10000
  else some 50000

/-- § 21 Abs 4: Liegt eine Geldstrafe dieser Höhe innerhalb der Betragsgrenze für die sofortige Einhebung (§ 50 VStG)? Die
    Ermächtigung der Organe und die übrigen Voraussetzungen des § 50 VStG sind nicht geprüft.
    @key 20005398/p21/abs4 -/
def sofortEinhebbar (stichtag : Datum) (strafeCent : Nat) : Option Bool :=
  (organmandatGrenze stichtag).map fun g => decide (strafeCent ≤ g)

/-- Sprengel, nach dem die Zuständigkeit für eine Auslandstat bestimmt wird (§ 21 Abs 3). -/
inductive Anknuepfung where
  /-- Die Behörde des Sprengels, in dem der Misstand bei einer Kontrolle festgestellt wird. -/
  | kontrollort
  /-- Die Behörde des Sprengels, in dem das Bundesgebiet betreten wurde. -/
  | grenzuebertritt
  deriving DecidableEq, Repr

/-- § 21 Abs 3: Strafbarkeit und Zuständigkeit für eine im Ausland gesetzte Übertretung nach Abs 1 oder 2. `none`, wenn die Person kein
    Unternehmer ist: Die Norm nennt nur den Unternehmer, für andere sagt sie nichts.
    @key 20005398/p21/abs3 -/
def auslandstat (unternehmer beiKontrolleFestgestellt : Bool) : Option Anknuepfung :=
  if unternehmer then some (if beiKontrolleFestgestellt then .kontrollort else .grenzuebertritt) else none

/-- § 22 Abs 1 und 3: Aufteilung der eingehobenen Strafgelder (Cent) in den Anteil des Landes und den des Kostenträgers der Sicherheitsorgane.
    @key 20005398/p22/abs1
    @key 20005398/p22/abs3 -/
def widmung (strafeCent : Nat) (durchSicherheitsorgane : Bool) : Rat × Rat :=
  let anteil : Rat := if durchSicherheitsorgane then (strafeCent : Rat) / 5 else 0
  ((strafeCent : Rat) - anteil, anteil)

/-- § 4 Abs 4: die Ziffern, an deren Vollziehung Organe des öffentlichen Sicherheitsdienstes mitzuwirken haben (bei Z 8 und
    Z 14 nur an den ersten Halbsätzen: Mitführen; `polizeiWirktMit` unterscheidet die Halbsätze nicht). Andere Straßenaufsicht
    nach Abs 3 ist nicht erfasst.
    @key 20005398/p4/abs4 -/
def polizeiZiffern : List Nat := [1, 2, 6, 7, 8, 10, 14, 15, 26]

/-- § 4 Abs 4: Haben die Straßenaufsichtsorgane an der Ziffer `z` mitzuwirken? Nur bei Transporten auf der Straße. -/
def polizeiWirktMit (z : Nat) (strasse : Bool) : Bool :=
  strasse && polizeiZiffern.contains z

/-! ## Sätze -/

/-- Nur ein Transportunternehmer kann Z 29 erfüllen, gleich welches Verbot besteht. -/
theorem z29_nur_unternehmer (t : Datum) (r : Rolle) (bef v20 v20a : Bool) (h : z29Erfuellt t r bef v20 v20a = some true) :
    r = .transportunternehmer := by
  unfold z29Erfuellt at h
  split at h
  · simp at h
  · simp at h
    exact h.1.1

example : Rolle.transportunternehmer = .transportunternehmer :=
  z29_nur_unternehmer ⟨2026, 12, 25⟩ .transportunternehmer true false true (by decide)

/-- Vor dem 1. September 2022 erfüllt ein Verbot nach § 20a allein Z 29 nicht. -/
theorem z29_20a_erst_2022 (t : Datum) (r : Rolle) (bef : Bool) (h1 : Datum.lt t inKraft2007 = false)
    (h2 : Datum.le fassung2022 t = false) : z29Erfuellt t r bef false true = some false := by
  simp [z29Erfuellt, h1, h2]

example : z29Erfuellt ⟨2022, 8, 31⟩ .transportunternehmer true false true = some false :=
  z29_20a_erst_2022 _ _ _ (by decide) (by decide)

/-- Die Polizei wirkt nie mit, wenn nicht auf der Straße befördert wird, und außer den neun Ziffern auch sonst nicht. -/
theorem polizei_nur_strasse (z : Nat) (s : Bool) (h : polizeiWirktMit z s = true) : s = true ∧ z ∈ polizeiZiffern := by
  simpa [polizeiWirktMit] using h

example : true = true ∧ 26 ∈ polizeiZiffern := polizei_nur_strasse 26 true (by decide)

/-- Die beiden Anteile des § 22 ergeben zusammen immer das ganze Strafgeld. -/
theorem widmung_summe (s : Nat) (d : Bool) : (widmung s d).1 + (widmung s d).2 = (s : Rat) := by
  simp [widmung, Rat.sub_add_cancel]

example : (widmung 12345 true).1 + (widmung 12345 true).2 = ((12345 : Nat) : Rat) := widmung_summe _ _

/-- § 22 Abs 3: Bei Wahrnehmung durch Sicherheitsorgane erhält deren Kostenträger genau ein Fünftel. -/
theorem widmung_fuenftel (s : Nat) : (widmung s true).2 = (s : Rat) / 5 := by
  simp [widmung]

example : (widmung 10000 true).2 = ((10000 : Nat) : Rat) / 5 := widmung_fuenftel _

/-- Wird eine Grenze eingehalten, so auch bei jeder kleineren Strafe. -/
theorem sofort_monoton (t : Datum) (a b : Nat) (hab : a ≤ b) (h : sofortEinhebbar t b = some true) : sofortEinhebbar t a = some true := by
  unfold sofortEinhebbar at h ⊢
  cases hg : organmandatGrenze t with
  | none => simp [hg] at h
  | some g =>
    simp [hg] at h ⊢
    omega

example : sofortEinhebbar ⟨2026, 12, 25⟩ 40000 = some true :=
  sofort_monoton _ 40000 50000 (by decide) (by decide)

/-! ## Grenzfälle -/

example : kommtAlsTaeter 1 .sonstige = some true := by decide
example : kommtAlsTaeter 9 .transportunternehmer = some false := by decide
example : kommtAlsTaeter 9 .organisator = some true := by decide
example : kommtAlsTaeter 10 .tierhalter = some true := by decide
example : kommtAlsTaeter 18 .tierhalter = some true ∧ kommtAlsTaeter 18 .organisator = some false := by decide
example : kommtAlsTaeter 19 .sammelstellenbetreiber = some true ∧ kommtAlsTaeter 19 .tierhalter = some false := by decide
example : kommtAlsTaeter 21 .begleitperson = some false ∧ kommtAlsTaeter 23 .organisator = some false := by decide
example : kommtAlsTaeter 27 .flugplatzhalter = some true ∧ kommtAlsTaeter 27 .eisenbahnunternehmer = some false := by decide
example : kommtAlsTaeter 28 .eisenbahnunternehmer = some true ∧ kommtAlsTaeter 28 .flugplatzhalter = some false := by decide
example : kommtAlsTaeter 0 .sonstige = none ∧ kommtAlsTaeter 30 .sonstige = none := by decide
example : verwaltungsuebertretung 4 .sonstige true .nein = some .ja := by decide
example : verwaltungsuebertretung 4 .sonstige true .ja = some .nein := by decide
example : verwaltungsuebertretung 4 .sonstige true .offen = some .offen := by decide
example : verwaltungsuebertretung 4 .sonstige false .offen = some .nein := by decide
example : verwaltungsuebertretung 30 .sonstige true .nein = none := by decide
example : z29Erfuellt ⟨2007, 7, 31⟩ .transportunternehmer true true false = none := by decide
example : z29Erfuellt ⟨2026, 12, 25⟩ .transportunternehmer false true true = some false := by decide
example : z22Erfuellt ⟨2022, 8, 31⟩ false true = some .nein ∧ z22Erfuellt ⟨2022, 9, 1⟩ false true = some .offen := by decide
example : z22Erfuellt ⟨2007, 8, 1⟩ true false = some .ja ∧ z22Erfuellt ⟨2007, 7, 31⟩ true false = none := by decide
example : uebertretungenZ4 0 = 0 ∧ uebertretungenZ4 2 = 1 := by decide
example : ungehorsamsdelikt 3 = some true ∧ ungehorsamsdelikt 11 = some true ∧ ungehorsamsdelikt 4 = none := by decide
example : sofortEinhebbar ⟨2022, 8, 31⟩ 10000 = some true ∧ sofortEinhebbar ⟨2022, 8, 31⟩ 10001 = some false := by decide
example : sofortEinhebbar ⟨2022, 9, 1⟩ 50000 = some true ∧ sofortEinhebbar ⟨2022, 9, 1⟩ 50001 = some false := by decide
example : sofortEinhebbar ⟨2007, 7, 31⟩ 1 = none := by decide
example : auslandstat true true = some .kontrollort ∧ auslandstat true false = some .grenzuebertritt ∧ auslandstat false true = none := by decide
example : widmung 10000 true = (8000, 2000) := by decide +kernel
example : widmung 10000 false = (10000, 0) := by decide +kernel

end AustrianLawLean.TTG.Tatbestaende
