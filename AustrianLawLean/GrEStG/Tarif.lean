import AustrianLawLean.GrEStG.Bemessungsgrundlage
import AustrianLawLean.GrEStG.Betriebsfreibetrag

/-!
# Grunderwerbsteuer: der Tarif (GrEStG § 7)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 7 (`NOR40273538`,
mit Abs 3; seit 29. Dezember 2026 wieder die geltende Fassung, BGBl. I Nr. 129/2026). Davor: `NOR40273540` (1. April bis 28. Dezember 2026,
ohne Abs 3), `NOR40273539` (24. bis 31. Dezember 2025), `NOR40269931` (1. Juli bis 23. Dezember 2025), `NOR40254510` (bis
30. Juni 2025) und `NOR40178352` (ab 2016). Dazu BAO § 204 (`NOR40246305`, Rundung). Gerechnet ab 2016 (Verwirklichung oder Tod, § 18 Abs 2p); davor kein Ergebnis.

Zitate:
* **§ 7 Abs 1 Z 1 lit b GrEStG:** „Ein Erwerb gilt als unentgeltlich, wenn er durch Erbanfall, durch Vermächtnis, durch Erfüllung eines
  Pflichtteilsanspruchs, wenn die Leistung an Erfüllung Statt vor Beendigung des Verlassenschaftsverfahrens vereinbart wird, oder gemäß § 14
  Abs. 1 Z 1 WEG erfolgt.“
* **§ 7 Abs 1 Z 1 lit d GrEStG:** „Liegt eine Gegenleistung vor und ist ihre Höhe nicht zu ermitteln, gilt der Erwerbsvorgang als
  teilentgeltlich, wobei die Gegenleistung in Höhe von 50% des Grundstückswertes angenommen wird.“
* **§ 7 Abs 1 Z 2 lit a Schlussteil GrEStG:** „Folgende Erwerbsvorgänge eines Erwerbers innerhalb der letzten fünf Jahre sind durch
  Zusammenrechnung als Vorerwerbe für die Ermittlung des Steuersatzes zu berücksichtigen.“ und „Für die Berechnung der Fünfjahresfrist ist
  jeweils auf den Zeitpunkt des Entstehens der Steuerschuld abzustellen.“
* **§ 7 Abs 1 Z 2 lit b GrEStG:** „Bei Erwerben, die unter § 3 Abs. 1 Z 2 fallen, ist die Steuer nach lit. a zu berechnen, beträgt aber
  höchstens 0,5% vom Grundstückswert.“
* **§ 7 Abs 1 Z 2 lit c GrEStG:** „wenn das Grundstück zum Vermögen einer Immobiliengesellschaft (§ 4 Abs. 4) gehört und die Steuer vom
  gemeinen Wert zu berechnen ist 3,5%, – in allen übrigen Fällen 0,5%.“
* **§ 7 Abs 1 Z 2 lit d GrEStG:** „Die Steuer beträgt bei Erwerben, bei denen die Steuer gemäß § 4 Abs. 2 Z 1 und 2 vom Einheitswert zu
  berechnen ist, 2%.“
* **§ 7 Abs 2 GrEStG:** „Fällt bei unentgeltlichen oder teilentgeltlichen Erwerben durch eine privatrechtliche Stiftung oder durch eine damit
  vergleichbare Vermögensmasse eine Steuer gemäß Abs. 1 und keine Steuer gemäß § 1 Stiftungseingangssteuergesetz (StiftEG), BGBl. I
  Nr. 85/2008, in der jeweils geltenden Fassung, an, erhöht sich diese Steuer um 3,5% des Unterschiedsbetrages zwischen dem Grundstückswert und
  einer allfälligen Gegenleistung (Stiftungseingangssteueräquivalent).“
* **§ 7 Abs 3 GrEStG** (`NOR40273538`, gekürzt): „Die Steuer ist über Antrag statt in einem Betrag in höchstens fünf
  Jahresbeträgen festzusetzen, soweit sie nach Abs. 1 Z 2 lit. a, lit. b erster Satz oder lit. c berechnet und der Erwerbsvorgang mit einer
  Abgabenerklärung (§ 10) angezeigt wird.“ und „bei einer Verteilung auf zwei, drei, vier oder fünf Jahre der Gesamtbetrag um vier, sechs, acht
  oder zehn Prozent zu erhöhen“.
* **§ 204 Abs 1 Satz 2 BAO:** „Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §7“ (14 Treffer, alle gelesen), VfGH (0 Treffer), dazu die neuesten zu §4.
* **VwGH 21. 4. 2026, Ro 2023/16/0008** (ECLI:AT:VWGH:2026:RO2023160008.J01): Die Zusammenrechnung soll die Aufteilung auf mehrere Vorgänge
  verhindern (`GrEStG/Steuer`).
* **VwGH Ra 2021/16/0098** (ECLI:AT:VWGH:2022:RA2021160098.L03): Das Angehörigenverhältnis muss bei Entstehung der Steuerschuld bestehen.

## Spannungen

**Wortlautfragen:**
* lit b nennt „höchstens 0,5% vom Grundstückswert“, ohne zu sagen, welcher Teil gemeint ist; die Lesarten rechnet
  `GrEStG/Betriebsfreibetrag` (`Deckellesart`).
* § 7 Abs 2 erhöht „diese Steuer“: Steuer nach Abs 1 und Zuschlag werden als eine Abgabe gerechnet und einmal gerundet
  (`PSG/Grunderwerb`).

## Ältere Fassungen mit demselben Ergebnis

* § 7 Abs 2 vor dem 15. August 2018 (`NOR40178352`) verlangt nicht, dass eine Steuer nach Abs 1 anfällt. Nach Abs 1 fällt bei einem
  Erwerb, der nicht ganz befreit ist, nur unter der Freigrenze keine an; dann ist nichts zu erhöhen.
* § 7 Abs 1 Z 2 lit a vor dem 22. Juli 2023: Für Listen, in denen die Vorerwerbe entweder nur von derselben Person oder nur dieselbe
  wirtschaftliche Einheit betreffen, ergibt sich dasselbe. Treffen beide zusammen, gibt `vorerwerbeSumme` kein Ergebnis.
* Der Personenkreis des § 26a Abs 1 Z 1 GGG ist `GGG.Eintragungsgebuehr.beguenstigt`; `Sachverhalt.angehoerig` ist dessen Ergebnis.

## Befunde

* **Land- und Forstwirtschaft außerhalb des Personenkreises: 3,5 Prozent (`grest_luf_fremde_regelsatz`):** lit a gilt nur für den
  Grundstückswert nach § 6 Abs 1 Z 2, lit d nur beim Einheitswert nach § 4 Abs 2 Z 1 und 2; es bleibt „In allen übrigen Fällen“ (Z 3).
* **Der Betriebsfreibetrag hat auch eine Obergrenze (`grest_betrieb_deckel`, `GrEStG/Betriebsfreibetrag`):** Bei einem Betrieb mit 1 500 000 Euro Grundstückswert und
  900 000 Euro Freibetrag ergäbe der Stufentarif auf den Rest von 600 000 Euro 11 250 Euro; § 7 Abs 1 Z 2 lit b begrenzt auf 7 500 Euro.
* **Die Nacherhebung hebt Freibetrag und Deckel auf (`grest_nacherhebung_beispiel`).**
* **Stiftungszuschlag je Fassung (`grest_stiftung_je_fassung`):** 2,5 Prozent bis 2025, seit 24. Dezember 2025 nur, wenn keine
  Stiftungseingangssteuer anfällt, seit 1. Jänner 2026 3,5 Prozent.
* **Jahresbeträge wieder bis 30. September 2027 (`grest_jahresbetraege`):** § 7 Abs 3 war seit 1. April 2026 aufgehoben (§ 18 Abs 2x
  in der früheren Fassung). Seit 29. Dezember 2026 (BGBl. I Nr. 129/2026) gilt er wieder, bis 30. September 2027. Für Erklärungen vom
  1. April bis 28. Dezember 2026 ist offen, ob es Jahresbeträge gibt (`GrEStG/Uebergang`, Spannungen).
* **Derselbe Tarif wie `GrEStG/Steuer` (`grest_tarif_wie_steuer`).**

**Annahmen:** (1) Die Steuer wird in Tausendstel Cent gerechnet und einmal nach § 204 Abs 1 BAO gerundet (`GrEStG.Steuer.runden`). (2) „innerhalb der letzten fünf
Jahre“: der Tag fünf Jahre vor der neuen Steuerschuld zählt noch mit (vom 29. Februar zurück: der 28. Februar); § 108 Abs 3 BAO spielt für diese
Rückschau keine Rolle. (3) Bei gleichzeitigen Erwerben gibt der Aufrufer die erklärte Reihenfolge an. (4) Die Freigrenze von 1 100 Euro
(§ 3 Abs 1 Z 1 lit a) gilt wie in `GrEStG/Steuer` beim Erwerb, nicht bei Umgründungen und § 1 Abs 3. (5) § 7 Abs 3 gilt für
Abgabenerklärungen bis 31. März 2026 und vom 29. Dezember 2026 bis 30. September 2027; für Erklärungen dazwischen ist das Ergebnis offen.

## Nicht modelliert

* Befreiungen und Freibeträge (`GrEStG/Betriebsfreibetrag`, `GrEStG/Befreiungen`, `GrEStG/Ehewohnung`): sie mindern den Wert vorher.
* Die Fälligkeiten der Jahresbeträge (§ 7 Abs 3 Satz 3 und 4).
* Treffen Vorerwerbe von derselben Person und solche an derselben wirtschaftlichen Einheit zusammen, die Aufteilung (VwGH Ro 2023/16/0008).
* § 7 in den Fassungen vor 2016.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 GrEStG (Entgeltlichkeit, Stufentarif, Zusammenrechnung, Deckel, Gesellschaften, Stiftungen, Jahresbeträge), § 204 BAO | `grest_luf_fremde_regelsatz`, `grest_betrieb_deckel`, `grest_stiftung_je_fassung`, `grest_tarif_wie_steuer`, `grest_tarif_grenzen`

namespace AustrianLawLean.GrEStG.Tarif

open AustrianLawLean.Grundlagen
open AustrianLawLean.GrEStG
open AustrianLawLean.GrEStG.Bemessungsgrundlage
open AustrianLawLean.GrEStG.Steuer (Entgeltlichkeit entgeltlichkeit stufenMilli runden)
open AustrianLawLean.GGG.Eintragungsgebuehr (beguenstigt)

/-! ## Entgeltlichkeit (§ 7 Abs 1 Z 1) -/

/-- § 7 Abs 1 Z 1 lit a bis d beim Erwerb: die Einstufung und die für die Rechnung angenommene Gegenleistung. Ist ihre Höhe nicht zu
    ermitteln (lit d), sind es 50 Prozent des Grundstückswerts (abgerundet); ist sie noch nicht beurteilt: `none`.
    @key 10004531/p7/z1, 10004531/p7/abs1/strich1, 10004531/p7/abs1/strich2, 10004531/p7/abs1/strich3, 10004531/p7/abs1/s1, 10004531/p7/abs1/litb, 10004531/p7/abs1/litc, 10004531/p7/abs1/litd -/
def einstufung (grund : ErwerbsGrund) (angehoerig : Bool) (gegenleistung : Gegenleistung.Hoehe) (grundstueckswert : Nat) :
    Option (Entgeltlichkeit × Nat) :=
  let kraft := unentgeltlichKraftGrundes grund || angehoerig
  match gegenleistung with
  | .offen => none
  | .nichtZuErmitteln => some (if kraft then .unentgeltlich else .teilentgeltlich, grundstueckswert / 2)
  | .bekannt g => some (if kraft then .unentgeltlich else entgeltlichkeit g grundstueckswert, g)

/-! ## Zusammenrechnung (§ 7 Abs 1 Z 2 lit a) -/

/-- Ein früherer Erwerb desselben Erwerbers. -/
structure Vorerwerb where
  steuerschuld : Datum
  /-- Wert, mit dem er damals nach lit a besteuert wurde (Cent); beim teilentgeltlichen Vorerwerb nur der unentgeltliche Teil. -/
  wert : Nat
  /-- Von derselben Person wie der neue Erwerb (vertikal). -/
  vonSelberPerson : Bool
  /-- Dieselbe wirtschaftliche Einheit oder ein Teil davon (horizontal). -/
  selbeEinheit : Bool
  /-- Die Steuer wurde damals nach lit a berechnet. -/
  nachLitA : Bool
  deriving DecidableEq, Repr

/-- Fünf Jahre vor dem Tag `neu` (vom 29. Februar zurück der 28. Februar). -/
def fuenfJahreVor (neu : Datum) : Datum :=
  ⟨neu.jahr - 5, neu.monat, min neu.tag (Datum.tageImMonat (neu.jahr - 5) neu.monat)⟩

/-- § 7 Abs 1 Z 2 lit a: zählt der Vorerwerb beim neuen Erwerb mit der Steuerschuld `neu`?
    @key 10004531/p7/abs1/z2/lita/s1/satz3, 10004531/p7/abs1/z2/lita/s1/satz4, 10004531/p7/abs1/z2/lita/s1/satz6 -/
def zaehlt (neu : Datum) (v : Vorerwerb) : Bool :=
  v.nachLitA && (v.vonSelberPerson || v.selbeEinheit) && Datum.le v.steuerschuld neu && Datum.le (fuenfJahreVor neu) v.steuerschuld

/-- § 7 Abs 1 Z 2 lit a: die Summe der früheren Werte, mit ihrem früheren Wert. Gleichzeitige Erwerbe stehen in der erklärten Reihenfolge
    (nur die zuvor gereihten in der Liste). `none`: unter den zählenden sind sowohl ein Erwerb nur von derselben Person als auch einer
    nur an derselben wirtschaftlichen Einheit; die Aufteilung ist dann nicht modelliert.
    @key 10004531/p7/abs1/z2/lita/s1/satz5, 10004531/p7/abs1/z2/lita/s1/satz7 -/
def vorerwerbeSumme (neu : Datum) (l : List Vorerwerb) : Option Nat :=
  let z := l.filter (zaehlt neu)
  if z.any (fun v => v.vonSelberPerson && !v.selbeEinheit) && z.any (fun v => !v.vonSelberPerson && v.selbeEinheit) then none
  else some (z.map (·.wert)).sum

/-! ## Die Steuer -/

/-- § 7 Abs 1 Z 2 lit a, d und Z 3: die Steuer (Cent) beim Erwerb, gerundet nach § 204 BAO. `vorerwerbe`: `vorerwerbeSumme`. `none`: Recht vor
    2016, kein Tag, oder die Gegenleistung ist noch nicht beurteilt (bei Land- und Forstwirtschaft auch: nicht zu ermitteln).
    @key 10004531/p7/z2/lita, 10004531/p7/abs1/z2/lita/s1/satz1, 10004531/p7/abs1/z2/lita/s1/satz2, 10004531/p7/abs1/z2/litc/satz2, 10004531/p7/abs1/z2/litc/satz3 -/
def steuerErwerb (s : Sachverhalt) (grund : ErwerbsGrund) (vorerwerbe : Nat) : Option Nat :=
  (bemessung s).bind fun base =>
    if base ≤ 110000 then some 0
    else if s.luf then
      some (runden (base * (if familieLuf s then 20 else 35)))
    else
      (einstufung grund s.angehoerig s.gegenleistung s.wert).map fun
      | (.entgeltlich, _) => runden (base * 35)
      | (.unentgeltlich, _) => runden (stufenMilli vorerwerbe s.wert)
      | (.teilentgeltlich, g) => runden (stufenMilli vorerwerbe (s.wert - g) + g * 35)

/-- § 7 Abs 1 Z 2 lit c: bei Umgründung, § 1 Abs 3 (und bis 30. Juni 2025 Abs 2a): 3,5 Prozent, wenn vom gemeinen Wert zu rechnen ist, sonst
    0,5 Prozent; land- und forstwirtschaftliche Grundstücke (Einheitswert) fallen weder unter lit c noch lit d, also 3,5 Prozent (Z 3).
    @key 10004531/p7/abs1/z2/litc/satz1 -/
def steuerGesellschaft (s : Sachverhalt) : Option Nat :=
  (bemessung s).map fun base => runden (base * (if gemeinerWertMassgeblich s == .ja || s.luf then 35 else 5))

/-- § 7: die Steuer für den Sachverhalt. -/
def steuer (s : Sachverhalt) (vorerwerbe : Nat) : Option Nat :=
  match s.vorgang with
  | .erwerb grund => steuerErwerb s grund vorerwerbe
  | .umgruendung | .anteile | .gesellschafterwechselAlt => steuerGesellschaft s

/-! ## Nacherhebung (lit b)

Die begrenzte Steuer beim Betrieb (lit b Satz 1 und 2) rechnet `Betriebsfreibetrag.steuerBetrieb`. -/

/-- § 7 Abs 1 Z 2 lit b Satz 3 (lit f) und § 3 Abs 1 Z 7: die nachzuerhebende Steuer: die Steuer ohne Befreiung und ohne Begrenzung minus die
    bereits erhobene (`erhoben`). `none`: vor 2016 verwirklicht.
    @key 10004531/p7/abs1/z2/litb/satz3 -/
def nacherhebung (e : Steuer.Erwerb) (verwirklicht : Datum) (erhoben : Nat) : Option Nat :=
  (Steuer.steuer e verwirklicht).map (· - erhoben)

/-! ## Stiftungen (Abs 2) -/

/-- Der Satz des Stiftungseingangssteueräquivalents in Promille nach dem Tag der Entstehung: 25 bis 2025, 35 ab 2026 (§ 18 Abs 2v).
    `none`: vor 2016 (nicht gerechnet). -/
def aequivalentPromille (steuerschuld : Datum) : Option Nat :=
  if Datum.lt steuerschuld (Uebergang.stichtag .reform2016) then none
  else if Uebergang.neu .stiftungen2026 ⟨none, some steuerschuld, none, none, none⟩ = some true then some 35 else some 25

/-- § 7 Abs 2: der Zuschlag, ungerundet in Tausendstel Cent. `abs1Milli`: die ungerundete Steuer nach Abs 1 (`Steuer.milli`); `stiftEG`: es
    fällt Stiftungseingangssteuer an (maßgebend ab 24. Dezember 2025). `none`: vor 2016. Gerundet wird die erhöhte Steuer als Ganzes
    (`PSG.Grunderwerb.steuerStiftung`).
    @key 10004531/p7/abs2/satz1 -/
def zuschlagMilli (e : Steuer.Erwerb) (abs1Milli : Nat) (stiftEG : Bool) (steuerschuld : Datum) : Option Nat :=
  (aequivalentPromille steuerschuld).map fun p =>
    if Steuer.einstufung e = .entgeltlich || abs1Milli = 0 ||
        (stiftEG && !Datum.lt steuerschuld (Uebergang.stichtag .novelle2025)) then 0
    else (e.grundstueckswert - e.gegenleistung) * p

/-! ## Jahresbeträge (Abs 3) -/

/-- Der Zuschlag in Prozent bei Verteilung auf `jahre` Jahresbeträge; `none`: nicht vorgesehen. -/
def ratenzuschlag : Nat → Option Nat
  | 2 => some 4
  | 3 => some 6
  | 4 => some 8
  | 5 => some 10
  | _ => none

/-- War § 7 Abs 3 am Tag der Erklärung aufgehoben (ab 1. Oktober 2027, § 18 Abs 2x)? -/
def jahresbetraegeAufgehoben (erklaert : Datum) : Bool :=
  let f : Uebergang.Fall := ⟨none, none, none, none, some erklaert⟩
  Uebergang.neu .jahresbetraege2027 f = some true

/-- Liegt der Tag der Erklärung im Fenster 1. April bis 28. Dezember 2026, in dem § 7 Abs 3 aufgehoben war und für das keine Übergangsregel
    besteht (§ 18 Abs 2x in der früheren Fassung, Abs 2y)? -/
def jahresbetraegeFraglich (erklaert : Datum) : Bool :=
  let f : Uebergang.Fall := ⟨none, none, none, none, some erklaert⟩
  Uebergang.neu .jahresbetraege2026 f = some true && Uebergang.neu .jahresbetraegeWieder f != some true

/-- Ergebnis zu § 7 Abs 3. -/
inductive Jahresbetrag where
  /-- Der einzelne Jahresbetrag in Cent. -/
  | betrag (cent : Nat)
  /-- Jahresbeträge sind nicht zulässig. -/
  | nichtZulaessig
  /-- Erklärung vom 1. April bis 28. Dezember 2026: ob es Jahresbeträge gibt, wenn der Antrag erst danach erledigt wird, sagt das Gesetz nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 3 (bis 31. März 2026 und wieder vom 29. Dezember 2026 bis 30. September 2027, `Uebergang`): der einzelne Jahresbetrag bei Antrag. `geeignet`: die Steuer ist nach lit a, lit b Satz 1 oder lit c
    berechnet; `mitAbgabenerklaerung`: der Vorgang wird mit einer Abgabenerklärung angezeigt (nicht Selbstberechnung); `erklaert`: ihr Tag.

    @key 10004531/p7/abs3 -/
def jahresbetrag (steuerBetrag jahre : Nat) (geeignet mitAbgabenerklaerung : Bool) (erklaert : Datum) : Jahresbetrag :=
  if !geeignet || !mitAbgabenerklaerung || jahresbetraegeAufgehoben erklaert then .nichtZulaessig
  else match ratenzuschlag jahre with
    | none => .nichtZulaessig
    | some p =>
      if jahresbetraegeFraglich erklaert then .offen
      else .betrag (runden (steuerBetrag * (100 + p) * 10 / jahre))

/-! ## Sätze -/

private def beispiel : Sachverhalt :=
  { vorgang := .erwerb .unterLebenden, luf := false, angehoerig := false, gegenleistung := .bekannt 30000000, wert := 25000000,
    gemeinerWert := 100000000, immobiliengesellschaft := .nein, alleGesellschafterAngehoerig := false,
    verwirklicht := some ⟨2026, 3, 1⟩, steuerschuld := ⟨2026, 3, 1⟩, todDesErblassers := none, gewaehlt2016 := false }

private def schenkung (w : Nat) : Sachverhalt :=
  { beispiel with angehoerig := true, gegenleistung := .bekannt 0, wert := w }

/-- Grenzbeträge des Stufentarifs, auf den Cent: 250 000 und 400 000 Euro, je 1 Euro darunter und darüber; Freigrenze 1 100 Euro. -/
theorem grest_tarif_grenzen :
    steuer (schenkung 24999900) 0 = some 125000 ∧ steuer (schenkung 25000000) 0 = some 125000 ∧
    steuer (schenkung 25000100) 0 = some 125002 ∧ steuer (schenkung 39999900) 0 = some 424998 ∧
    steuer (schenkung 40000000) 0 = some 425000 ∧ steuer (schenkung 40000100) 0 = some 425004 ∧
    steuer (schenkung 110000) 0 = some 0 ∧ steuer (schenkung 110100) 0 = some 551 := by
  decide

/-- Befund: Die Entgeltlichkeitsgrenzen 30 und 70 Prozent; nicht zu ermittelnde Gegenleistung: teilentgeltlich zur Hälfte; noch nicht
    beurteilte: kein Ergebnis; Erbanfall und Angehörige immer unentgeltlich. -/
theorem grest_entgelt_grenzen :
    einstufung .unterLebenden false (.bekannt 30) 100 = some (.unentgeltlich, 30) ∧
    einstufung .unterLebenden false (.bekannt 31) 100 = some (.teilentgeltlich, 31) ∧
    einstufung .unterLebenden false (.bekannt 70) 100 = some (.teilentgeltlich, 70) ∧
    einstufung .unterLebenden false (.bekannt 71) 100 = some (.entgeltlich, 71) ∧
    einstufung .unterLebenden false .nichtZuErmitteln 100 = some (.teilentgeltlich, 50) ∧
    einstufung .unterLebenden false .offen 100 = none ∧
    einstufung .unterLebenden true (.bekannt 100) 100 = some (.unentgeltlich, 100) ∧
    einstufung .erbanfall false (.bekannt 100) 100 = some (.unentgeltlich, 100) ∧
    einstufung .weg14 false .nichtZuErmitteln 100 = some (.unentgeltlich, 50) ∧
    einstufung (.pflichtteil false) false (.bekannt 100) 100 = some (.entgeltlich, 100) ∧
    einstufung (.pflichtteil false) true (.bekannt 100) 100 = some (.unentgeltlich, 100) := by
  decide

/-- Befund: Bauernhof an den Sohn 2 Prozent vom Einheitswert; außerhalb des Personenkreises 3,5 Prozent: bei Erbanfall vom Einheitswert,
    beim Kauf von der Gegenleistung, mindestens vom Einheitswert. -/
theorem grest_luf_fremde_regelsatz :
    steuer { beispiel with luf := true, angehoerig := true, wert := 5000000 } 0 = some 100000 ∧
    steuer { beispiel with luf := true, wert := 5000000, gegenleistung := .bekannt 0, vorgang := .erwerb .erbanfall } 0 = some 175000 ∧
    steuer { beispiel with luf := true, wert := 5000000 } 0 = some 1050000 ∧
    steuer { beispiel with luf := true, wert := 40000000 } 0 = some 1400000 ∧
    steuer { beispiel with luf := true, gegenleistung := .nichtZuErmitteln } 0 = none ∧
    steuer { beispiel with angehoerig := true, vorgang := .erwerb (.pflichtteil false) } 0 = some 125000 ∧
    steuer { beispiel with luf := true, angehoerig := true, wert := 5000000, vorgang := .erwerb (.pflichtteil false) } 0 = some 100000 ∧
    steuer { beispiel with luf := true, angehoerig := true, wert := 5000000, vorgang := .erwerb .weg14 } 0 = some 1050000 := by
  decide

/-- Befund: Gesellschaftsvorgänge: 0,5 Prozent vom Grundstückswert, 3,5 Prozent vom gemeinen Wert bei der Immobiliengesellschaft, 3,5 Prozent
    vom Einheitswert bei Land- und Forstwirtschaft; ist offen, ob eine Immobiliengesellschaft vorliegt, kein Ergebnis. -/
theorem grest_gesellschaft_saetze :
    let s := { beispiel with vorgang := .anteile, wert := 80000000 }
    steuer s 0 = some 400000 ∧ steuer { s with immobiliengesellschaft := .ja } 0 = some 3500000 ∧
    steuer { s with immobiliengesellschaft := .offen } 0 = none ∧
    steuer { s with immobiliengesellschaft := .ja, alleGesellschafterAngehoerig := true } 0 = some 400000 ∧
    steuer { s with luf := true, wert := 1000000 } 0 = some 35000 ∧ steuer { s with vorgang := .umgruendung } 0 = some 400000 := by
  decide

private def betrieb (w : Nat) : Betriebsfreibetrag.Betriebserwerb :=
  ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 60 .nein false, .betriebsanteil 1000,
    ⟨0, w, .geradeLinie, 0⟩, some ⟨2026, 3, 1⟩, none⟩

/-- Befund (lit b): Der Deckel von 0,5 Prozent wirkt, sobald der Rest nach dem Freibetrag in die Stufe zu 2 Prozent reicht; 1 500 000 Euro,
    900 000 Euro Freibetrag, Angehörige: 7 500 statt 11 250 Euro; bei 1 000 000 Euro bleiben 500 Euro unter dem Deckel. -/
theorem grest_betrieb_deckel :
    Betriebsfreibetrag.steuerBetrieb (betrieb 150000000) = some 750000 ∧ Steuer.stufenSteuer 0 60000000 = 1125000 ∧
    Betriebsfreibetrag.steuerBetrieb (betrieb 100000000) = some 50000 := by
  decide

/-- Befund (lit b Satz 3): Fällt der Freibetrag weg, ist der volle Stufentarif ohne Deckel nachzuerheben: 42 750 minus 7 500 Euro. -/
theorem grest_nacherhebung_beispiel :
    let e : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 150000000, verhaeltnis := .geradeLinie }
    Steuer.steuer e ⟨2026, 3, 1⟩ = some 4275000 ∧ nacherhebung e ⟨2026, 3, 1⟩ 750000 = some 3525000 ∧
    nacherhebung e ⟨2015, 12, 31⟩ 750000 = none := by
  decide

/-- Befund (Zusammenrechnung): Grenze fünf Jahre, auch vom 29. Februar zurück; vertikal oder horizontal; nur nach lit a besteuerte
    Vorerwerbe; treffen reine Personen- und reine Einheitsfälle zusammen, kein Ergebnis. -/
theorem grest_zusammenrechnung_grenzen :
    let v : Vorerwerb := ⟨⟨2021, 3, 1⟩, 25000000, true, false, true⟩
    zaehlt ⟨2026, 3, 1⟩ v = true ∧ zaehlt ⟨2026, 3, 2⟩ v = false ∧
    zaehlt ⟨2024, 2, 29⟩ { v with steuerschuld := ⟨2019, 2, 28⟩ } = true ∧
    zaehlt ⟨2024, 2, 29⟩ { v with steuerschuld := ⟨2019, 2, 27⟩ } = false ∧
    zaehlt ⟨2024, 1, 1⟩ { v with vonSelberPerson := false } = false ∧
    zaehlt ⟨2024, 1, 1⟩ { v with vonSelberPerson := false, selbeEinheit := true } = true ∧
    zaehlt ⟨2024, 1, 1⟩ { v with nachLitA := false } = false ∧ zaehlt ⟨2021, 2, 28⟩ v = false ∧
    vorerwerbeSumme ⟨2026, 3, 1⟩ [v, { v with steuerschuld := ⟨2020, 1, 1⟩ }] = some 25000000 ∧
    vorerwerbeSumme ⟨2026, 3, 1⟩ [v, { v with vonSelberPerson := false, selbeEinheit := true }] = none ∧
    vorerwerbeSumme ⟨2026, 3, 1⟩ [v, { v with selbeEinheit := true }] = some 50000000 ∧
    vorerwerbeSumme ⟨2026, 3, 1⟩ [{ v with selbeEinheit := true }, { v with vonSelberPerson := false, selbeEinheit := true }] =
      some 50000000 := by
  decide

/-- Befund (Abs 2 nach Fassung): Widmung ohne Gegenleistung, Grundstückswert 800 000 Euro. 2025 (bis 23. Dezember) 20 000 Euro Zuschlag auch
    bei Stiftungseingangssteuer, ab 24. Dezember nicht; 2026 28 000 Euro (in Tausendstel Cent). -/
theorem grest_stiftung_je_fassung :
    let e : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige }
    zuschlagMilli e (Steuer.milli e) false ⟨2025, 12, 23⟩ = some 2000000000 ∧
    zuschlagMilli e (Steuer.milli e) true ⟨2025, 12, 23⟩ = some 2000000000 ∧
    zuschlagMilli e (Steuer.milli e) true ⟨2025, 12, 24⟩ = some 0 ∧
    zuschlagMilli e (Steuer.milli e) false ⟨2025, 12, 31⟩ = some 2000000000 ∧
    zuschlagMilli e (Steuer.milli e) false ⟨2026, 1, 1⟩ = some 2800000000 ∧
    zuschlagMilli e (Steuer.milli e) false ⟨2015, 12, 31⟩ = none ∧
    zuschlagMilli e 0 false ⟨2026, 1, 1⟩ = some 0 := by
  decide

/-- Befund (Abs 3): 2 bis 5 Jahre mit 4 bis 10 Prozent Zuschlag; 1 050 000 Cent auf fünf Jahre: 231 000 Cent je Jahr; ohne Abgabenerklärung und
    ab 1. Oktober 2027 nicht; vom 1. April bis 28. Dezember 2026 offen. -/
theorem grest_jahresbetraege :
    jahresbetrag 1050000 2 true true ⟨2026, 1, 1⟩ = .betrag 546000 ∧ jahresbetrag 1050000 5 true true ⟨2026, 3, 31⟩ = .betrag 231000 ∧
    jahresbetrag 1050000 5 true true ⟨2026, 4, 1⟩ = .offen ∧ jahresbetrag 1050000 5 true false ⟨2026, 1, 1⟩ = .nichtZulaessig ∧
    jahresbetrag 1050000 5 false true ⟨2026, 4, 1⟩ = .nichtZulaessig ∧ jahresbetrag 1050000 6 true true ⟨2026, 4, 1⟩ = .nichtZulaessig ∧
    jahresbetrag 1050000 5 true true ⟨2026, 12, 28⟩ = .offen ∧ jahresbetrag 1050000 5 true true ⟨2026, 12, 29⟩ = .betrag 231000 ∧
    jahresbetrag 1050000 5 true true ⟨2027, 9, 30⟩ = .betrag 231000 ∧ jahresbetrag 1050000 5 true true ⟨2027, 10, 1⟩ = .nichtZulaessig := by
  decide

private def wieSteuer (e : Steuer.Erwerb) : Sachverhalt :=
  { beispiel with angehoerig := beguenstigt e.verhaeltnis, gegenleistung := .bekannt e.gegenleistung, wert := e.grundstueckswert }

/-- Befund: Für Erwerbe unter Lebenden, die nicht land- und forstwirtschaftlich sind, rechnet dieses Modul dieselbe Steuer wie
    `GrEStG/Steuer` (hier mit den Tagen 1. März 2026). -/
theorem grest_tarif_wie_steuer (e : Steuer.Erwerb) :
    steuer (wieSteuer e) e.vorerwerbe = Steuer.steuer e ⟨2026, 3, 1⟩ := by
  have hf : fassung2016 (wieSteuer e) = some true := rfl
  have hd : Datum.lt ⟨2026, 3, 1⟩ (Uebergang.stichtag .reform2016) = false := by decide
  simp only [steuer, Steuer.steuer, hd]
  change steuerErwerb (wieSteuer e) .unterLebenden e.vorerwerbe = some (Steuer.betrag e)
  unfold steuerErwerb bemessung basis
  rw [hf]
  cases h : beguenstigt e.verhaeltnis <;>
    by_cases h1 : e.gegenleistung * 100 ≤ 30 * e.grundstueckswert <;>
    by_cases h2 : e.gegenleistung * 100 ≤ 70 * e.grundstueckswert <;>
    (try omega) <;>
    simp [wieSteuer, beispiel, unentgeltlichKraftGrundes, einstufung, Steuer.betrag, Steuer.milli, Steuer.grundlage, Steuer.einstufung,
      entgeltlichkeit, h, h1, h2] <;>
    (try simp only [show max e.gegenleistung e.grundstueckswert = e.grundstueckswert by omega]) <;>
    split <;> (try simp [*, runden, EStG.Abzugsteuer.rundeKaufm])

/-- Befund (Rundung): Ein teilentgeltlicher Erwerb mit 100 000,57 Euro Gegenleistung und 250 002,56 Euro Grundstückswert: beide Module
    runden erst die Summe, 4 250,03 Euro. -/
theorem grest_rundung_einmal :
    steuer { beispiel with gegenleistung := .bekannt 10000057, wert := 25000256 } 0 = some 425003 ∧
    Steuer.steuer ⟨10000057, 25000256, .sonstige, 0⟩ ⟨2026, 3, 1⟩ = some 425003 := by
  decide

/-- Befund (Kauf und Teilentgelt): Der Kauf um 300 000 Euro kostet 3,5 Prozent. Zahlt eine fremde Person 100 000 Euro für ein Grundstück mit
    250 000 Euro Grundstückswert, trifft der Stufentarif die 150 000 Euro (mit 200 000 Euro Vorerwerben höher) und 3,5 Prozent die
    Gegenleistung. -/
theorem grest_kauf_und_teilentgelt :
    steuer beispiel 0 = some 1050000 ∧
    steuer { beispiel with gegenleistung := .bekannt 10000000 } 0 = some 425000 ∧
    steuer { beispiel with gegenleistung := .bekannt 10000000 } 20000000 = some 575000 ∧
    steuer { beispiel with gegenleistung := .bekannt 110001, wert := 110001 } 0 = some 3850 ∧
    steuer { beispiel with luf := true, wert := 30000000 } 0 = some 1050000 := by
  decide

/-- Grenzen der Rundung, der Zusammenrechnung, des Stiftungszuschlags und der Jahresbeträge: ab 0,5 Cent wird aufgerundet; ein Vorerwerb vom
    selben Tag zählt; der Zuschlag ab 1. Jänner 2016 und nur vom Unterschiedsbetrag; drei und vier Jahre mit 6 und 8 Prozent. -/
theorem grest_tarif_randfaelle :
    runden 499 = 0 ∧ runden 500 = 1 ∧
    zaehlt ⟨2024, 1, 1⟩ ⟨⟨2024, 1, 1⟩, 100, true, false, true⟩ = true ∧
    zuschlagMilli ⟨32000000, 80000000, .sonstige, 0⟩ 1 false ⟨2026, 1, 1⟩ = some 1680000000 ∧
    zuschlagMilli ⟨0, 80000000, .sonstige, 0⟩ 1 false ⟨2016, 1, 1⟩ = some 2000000000 ∧
    jahresbetrag 1050000 3 true true ⟨2026, 1, 1⟩ = .betrag 371000 ∧ jahresbetrag 1050000 4 true true ⟨2026, 1, 1⟩ = .betrag 283500 := by
  decide

end AustrianLawLean.GrEStG.Tarif
