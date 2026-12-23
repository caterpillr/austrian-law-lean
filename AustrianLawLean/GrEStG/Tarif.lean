import AustrianLawLean.GrEStG.Bemessungsgrundlage
import AustrianLawLean.GrEStG.Betriebsfreibetrag
import AustrianLawLean.PSG.Grunderwerb

/-!
# Grunderwerbsteuer: der Tarif (GrEStG § 7)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 7 (`NOR40273540`, ab
1. Jänner 2026). Davor: `NOR40273539` (24. bis 31. Dezember 2025), `NOR40269931` (1. Juli bis 23. Dezember 2025), `NOR40254510` (bis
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
* **§ 7 Abs 3 GrEStG** (letzte Fassung `NOR40254510`, gekürzt): „Die Steuer ist über Antrag statt in einem Betrag in höchstens fünf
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
* lit a gilt „des Grundstückswertes gemäß § 6 Abs. 1 Z 2“, also nicht für land- und forstwirtschaftliche Grundstücke. Wird ein solches
  unentgeltlich an einen Nicht-Angehörigen erworben (etwa vererbt), liegt offen, ob der Stufentarif vom Einheitswert oder 3,5 Prozent gelten:
  `steuer` liefert dort kein Ergebnis (`grest_luf_fremde_offen`).
* lit b nennt „höchstens 0,5% vom Grundstückswert“, ohne zu sagen, ob der ganze Wert oder der steuerpflichtige Teil gemeint ist. Das Modell
  nimmt den ganzen Grundstückswert.

## Befunde

* **Der Betriebsfreibetrag hat auch eine Obergrenze (`grest_betrieb_deckel`, `GrEStG/Betriebsfreibetrag`):** Bei einem Betrieb mit 1 500 000 Euro Grundstückswert und
  900 000 Euro Freibetrag ergäbe der Stufentarif auf den Rest von 600 000 Euro 11 250 Euro; § 7 Abs 1 Z 2 lit b begrenzt auf 7 500 Euro.
* **Die Nacherhebung hebt Freibetrag und Deckel auf (`grest_nacherhebung_beispiel`).**
* **Stiftungszuschlag je Fassung (`grest_stiftung_je_fassung`):** 2,5 Prozent bis 2025, seit 24. Dezember 2025 nur, wenn keine
  Stiftungseingangssteuer anfällt, seit 1. Jänner 2026 3,5 Prozent.
* **Rundung (`grest_rundung_gegen_abrunden`):** Dieses Modul rundet nach § 204 Abs 1 BAO kaufmännisch. `GrEStG/Steuer` schneidet die Bruchteile
  dagegen ab; beide liegen höchstens 1 Cent auseinander (Vorschlag zur Angleichung im Paketbericht).

**Annahmen:** (1) Die Steuer wird in Tausendstel Cent gerechnet und einmal nach § 204 Abs 1 BAO gerundet. (2) „innerhalb der letzten fünf
Jahre“: der Tag fünf Jahre vor der neuen Steuerschuld zählt noch mit (Klemmregel für den 29. Februar); § 108 Abs 3 BAO spielt für diese
Rückschau keine Rolle. (3) Bei gleichzeitigen Erwerben gibt der Aufrufer die erklärte Reihenfolge an. (4) Die Freigrenze von 1 100 Euro
(§ 3 Abs 1 Z 1 lit a) gilt wie in `GrEStG/Steuer` beim Erwerb, nicht bei Umgründungen und § 1 Abs 3. (5) § 7 Abs 3 ist bis 31. Dezember 2026
anwendbar (§ 18 Abs 2x, BGBl. II Nr. 75/2026); maßgebend ist der Tag der Abgabenerklärung (Folgerung wie bei §§ 10 bis 16).

## Nicht modelliert

* Befreiungen und Freibeträge (`GrEStG/Betriebsfreibetrag`, `GrEStG/Befreiungen`, `GrEStG/Ehewohnung`): sie mindern den Wert vorher.
* Die Fälligkeiten der Jahresbeträge (§ 7 Abs 3 Satz 3 und 4).
* § 7 in den Fassungen vor 2016.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 GrEStG (Entgeltlichkeit, Stufentarif, Zusammenrechnung, Deckel, Gesellschaften, Stiftungen, Jahresbeträge), § 204 BAO | `grest_luf_fremde_offen`, `grest_betrieb_deckel`, `grest_stiftung_je_fassung`, `grest_rundung_gegen_abrunden`, `grest_tarif_grenzen`

namespace AustrianLawLean.GrEStG.Tarif

open AustrianLawLean.Grundlagen
open AustrianLawLean.GrEStG
open AustrianLawLean.GrEStG.Bemessungsgrundlage
open AustrianLawLean.GrEStG.Steuer (Entgeltlichkeit entgeltlichkeit stufenBetrag)

/-- § 204 Abs 1 Satz 2 BAO: von Tausendstel Cent auf Cent (ab 0,5 Cent aufrunden). -/
def runden (tausendstel : Nat) : Nat := (tausendstel + 500) / 1000

/-! ## Entgeltlichkeit (§ 7 Abs 1 Z 1) -/

/-- § 7 Abs 1 Z 1 lit a bis d beim Erwerb: die Einstufung und die für die Rechnung angenommene Gegenleistung. `gegenleistung = none` heißt:
    es gibt eine, ihre Höhe ist nicht zu ermitteln (lit d, 50 Prozent des Grundstückswerts, abgerundet).
    @key 10004531/p7/z1, 10004531/p7/abs1/strich1, 10004531/p7/abs1/strich2, 10004531/p7/abs1/strich3, 10004531/p7/abs1/s1, 10004531/p7/abs1/litb, 10004531/p7/abs1/litc, 10004531/p7/abs1/litd -/
def einstufung (grund : ErwerbsGrund) (angehoerig : Bool) (gegenleistung : Option Nat) (grundstueckswert : Nat) : Entgeltlichkeit × Nat :=
  let angenommen := gegenleistung.getD (grundstueckswert / 2)
  if unentgeltlichKraftGrundes grund || (grund == .unterLebenden && angehoerig) then (.unentgeltlich, angenommen)
  else match gegenleistung with
    | none => (.teilentgeltlich, angenommen)
    | some g => (entgeltlichkeit g grundstueckswert, g)

/-! ## Zusammenrechnung (§ 7 Abs 1 Z 2 lit a) -/

/-- Ein früherer Erwerb desselben Erwerbers. -/
structure Vorerwerb where
  steuerschuld : Datum
  /-- Wert, mit dem er damals besteuert wurde (Cent). -/
  wert : Nat
  /-- Von derselben Person wie der neue Erwerb (vertikal). -/
  vonSelberPerson : Bool
  /-- Dieselbe wirtschaftliche Einheit oder ein Teil davon (horizontal). -/
  selbeEinheit : Bool
  /-- Die Steuer wurde damals nach lit a berechnet. -/
  nachLitA : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 2 lit a: zählt der Vorerwerb beim neuen Erwerb mit der Steuerschuld `neu`?
    @key 10004531/p7/abs1/z2/lita/s1/satz3, 10004531/p7/abs1/z2/lita/s1/satz4, 10004531/p7/abs1/z2/lita/s1/satz6 -/
def zaehlt (neu : Datum) (v : Vorerwerb) : Bool :=
  v.nachLitA && (v.vonSelberPerson || v.selbeEinheit) && Datum.le v.steuerschuld neu && Datum.le neu (v.steuerschuld.plusJahre 5)

/-- § 7 Abs 1 Z 2 lit a: die Summe der früheren Werte, mit ihrem früheren Wert. Gleichzeitige Erwerbe stehen in der erklärten Reihenfolge
    (nur die zuvor gereihten in der Liste).
    @key 10004531/p7/abs1/z2/lita/s1/satz5, 10004531/p7/abs1/z2/lita/s1/satz7 -/
def vorerwerbeSumme (neu : Datum) (l : List Vorerwerb) : Nat := ((l.filter (zaehlt neu)).map (·.wert)).sum

/-! ## Die Steuer -/

/-- Stufentarif auf `w` mit Vorerwerben `v`, in Tausendstel Cent. -/
def stufenAnteil (v w : Nat) : Nat := stufenBetrag (v + w) - stufenBetrag v

/-- § 7 Abs 1 Z 2 lit a, d und Z 3: die Steuer (Cent) beim Erwerb, gerundet nach § 204 BAO. `vorerwerbe`: `vorerwerbeSumme`. `none`: Recht vor
    2016, kein Tag, oder land- und forstwirtschaftlich unentgeltlich an Nicht-Angehörige (Tarif offen).
    @key 10004531/p7/z2/lita, 10004531/p7/abs1/z2/lita/s1/satz1, 10004531/p7/abs1/z2/lita/s1/satz2, 10004531/p7/abs1/z2/litc/satz2, 10004531/p7/abs1/z2/litc/satz3 -/
def steuerErwerb (s : Sachverhalt) (grund : ErwerbsGrund) (vorerwerbe : Nat) : Option Nat :=
  (bemessung s).bind fun base =>
    if base ≤ 110000 then some 0
    else if s.luf then
      if familieLuf s then some (runden (base * 20))
      else if unentgeltlichKraftGrundes grund then none
      else match s.gegenleistung with
        | some g => if s.wert ≤ g then some (runden (base * 35)) else none
        | none => none
    else
      match einstufung grund s.angehoerig s.gegenleistung s.wert with
      | (.entgeltlich, _) => some (runden (base * 35))
      | (.unentgeltlich, _) => some (runden (stufenAnteil vorerwerbe s.wert))
      | (.teilentgeltlich, g) => some (runden (stufenAnteil vorerwerbe (s.wert - g) + g * 35))

/-- § 7 Abs 1 Z 2 lit c: bei Umgründung, § 1 Abs 3 (und bis 30. Juni 2025 Abs 2a): 3,5 Prozent, wenn vom gemeinen Wert zu rechnen ist, sonst
    0,5 Prozent; land- und forstwirtschaftliche Grundstücke (Einheitswert) fallen weder unter lit c noch lit d, also 3,5 Prozent (Z 3).
    @key 10004531/p7/abs1/z2/litc/satz1 -/
def steuerGesellschaft (s : Sachverhalt) : Option Nat :=
  (bemessung s).map fun base => runden (base * (if gemeinerWertMassgeblich s || s.luf then 35 else 5))

/-- § 7: die Steuer für den Sachverhalt. -/
def steuer (s : Sachverhalt) (vorerwerbe : Nat) : Option Nat :=
  match s.vorgang with
  | .erwerb grund => steuerErwerb s grund vorerwerbe
  | .umgruendung | .anteile | .gesellschafterwechselAlt => steuerGesellschaft s

/-! ## Nacherhebung (lit b)

Die begrenzte Steuer beim Betrieb (lit b Satz 1 und 2) rechnet `Betriebsfreibetrag.steuerNachFreibetrag`. -/

/-- § 7 Abs 1 Z 2 lit b Satz 3 (lit f) und § 3 Abs 1 Z 7: die nachzuerhebende Steuer: die Steuer ohne Befreiung und ohne Begrenzung minus die
    bereits erhobene (`erhoben`).
    @key 10004531/p7/abs1/z2/litb/satz3 -/
def nacherhebung (e : Steuer.Erwerb) (erhoben : Nat) : Nat := Steuer.steuer e - erhoben

/-! ## Stiftungen (Abs 2) -/

/-- Der Satz des Stiftungseingangssteueräquivalents in Promille nach dem Tag der Entstehung: 25 bis 2025, 35 ab 2026 (§ 18 Abs 2v).
    `none`: vor 2016 (nicht gerechnet). -/
def aequivalentPromille (steuerschuld : Datum) : Option Nat :=
  if Datum.lt steuerschuld (Uebergang.stichtag .reform2016) then none
  else if Uebergang.neu .stiftungen2026 ⟨none, some steuerschuld, none, none, none⟩ = some true then some 35 else some 25

/-- § 7 Abs 2: der Zuschlag (Cent). `steuerNachAbs1`: die Steuer nach Abs 1; `stiftEG`: es fällt Stiftungseingangssteuer an (maßgebend ab
    24. Dezember 2025). `none`: vor 2016.
    @key 10004531/p7/abs2/satz1 -/
def zuschlag (e : Steuer.Erwerb) (steuerNachAbs1 : Nat) (stiftEG : Bool) (steuerschuld : Datum) : Option Nat :=
  (aequivalentPromille steuerschuld).map fun p =>
    if Steuer.einstufung e = .entgeltlich || steuerNachAbs1 = 0 || (stiftEG && !Datum.lt steuerschuld ⟨2025, 12, 24⟩) then 0
    else runden ((e.grundstueckswert - e.gegenleistung) * p)

/-! ## Jahresbeträge (Abs 3) -/

/-- Der Zuschlag in Prozent bei Verteilung auf `jahre` Jahresbeträge; `none`: nicht vorgesehen. -/
def ratenzuschlag : Nat → Option Nat
  | 2 => some 4
  | 3 => some 6
  | 4 => some 8
  | 5 => some 10
  | _ => none

/-- § 7 Abs 3 (bis 31. Dezember 2026): der einzelne Jahresbetrag (Cent) bei Antrag. `geeignet`: die Steuer ist nach lit a, lit b Satz 1 oder lit c
    berechnet; `mitAbgabenerklaerung`: der Vorgang wird mit einer Abgabenerklärung angezeigt (nicht Selbstberechnung); `erklaert`: ihr Tag.
    `none`: nicht zulässig oder ab 2027 aufgehoben. -/
def jahresbetrag (steuerBetrag jahre : Nat) (geeignet mitAbgabenerklaerung : Bool) (erklaert : Datum) : Option Nat :=
  if !geeignet || !mitAbgabenerklaerung || Uebergang.verfahrensfassung erklaert = .neuAb2027 then none
  else (ratenzuschlag jahre).map fun p => runden (steuerBetrag * (100 + p) * 10 / jahre)

/-! ## Sätze -/

private def beispiel : Sachverhalt :=
  { vorgang := .erwerb .unterLebenden, luf := false, angehoerig := false, gegenleistung := some 30000000, wert := 25000000,
    gemeinerWert := 100000000, immobiliengesellschaft := false, alleGesellschafterAngehoerig := false,
    verwirklicht := some ⟨2026, 3, 1⟩, steuerschuld := ⟨2026, 3, 1⟩, todDesErblassers := none, gewaehlt2016 := false }

private def schenkung (w : Nat) : Sachverhalt :=
  { beispiel with angehoerig := true, gegenleistung := some 0, wert := w }

/-- Grenzbeträge des Stufentarifs, auf den Cent: 250 000 und 400 000 Euro, je 1 Euro darunter und darüber; Freigrenze 1 100 Euro. -/
theorem grest_tarif_grenzen :
    steuer (schenkung 24999900) 0 = some 125000 ∧ steuer (schenkung 25000000) 0 = some 125000 ∧
    steuer (schenkung 25000100) 0 = some 125002 ∧ steuer (schenkung 39999900) 0 = some 424998 ∧
    steuer (schenkung 40000000) 0 = some 425000 ∧ steuer (schenkung 40000100) 0 = some 425004 ∧
    steuer (schenkung 110000) 0 = some 0 ∧ steuer (schenkung 110100) 0 = some 551 := by
  decide

/-- Befund: Die Entgeltlichkeitsgrenzen 30 und 70 Prozent; nicht zu ermittelnde Gegenleistung: teilentgeltlich zur Hälfte; Erbanfall und
    Angehörige immer unentgeltlich. -/
theorem grest_entgelt_grenzen :
    einstufung .unterLebenden false (some 30) 100 = (.unentgeltlich, 30) ∧ einstufung .unterLebenden false (some 31) 100 = (.teilentgeltlich, 31) ∧
    einstufung .unterLebenden false (some 70) 100 = (.teilentgeltlich, 70) ∧ einstufung .unterLebenden false (some 71) 100 = (.entgeltlich, 71) ∧
    einstufung .unterLebenden false none 100 = (.teilentgeltlich, 50) ∧ (einstufung .unterLebenden true (some 100) 100).1 = .unentgeltlich ∧
    (einstufung .erbanfall false (some 100) 100).1 = .unentgeltlich ∧ (einstufung .weg14 false none 100).1 = .unentgeltlich ∧
    (einstufung (.pflichtteil false) false (some 100) 100).1 = .entgeltlich := by
  decide

/-- Befund: Bauernhof an den Sohn 2 Prozent vom Einheitswert; an einen Fremden durch Erbanfall offen; Kauf 3,5 Prozent. -/
theorem grest_luf_fremde_offen :
    steuer { beispiel with luf := true, angehoerig := true, wert := 5000000 } 0 = some 100000 ∧
    steuer { beispiel with luf := true, wert := 5000000, gegenleistung := some 0, vorgang := .erwerb .erbanfall } 0 = none ∧
    steuer { beispiel with luf := true, wert := 5000000 } 0 = some 1050000 ∧
    steuer { beispiel with luf := true, wert := 40000000 } 0 = none := by
  decide

/-- Befund: Gesellschaftsvorgänge: 0,5 Prozent vom Grundstückswert, 3,5 Prozent vom gemeinen Wert bei der Immobiliengesellschaft, 3,5 Prozent
    vom Einheitswert bei Land- und Forstwirtschaft. -/
theorem grest_gesellschaft_saetze :
    let s := { beispiel with vorgang := .anteile, wert := 80000000 }
    steuer s 0 = some 400000 ∧ steuer { s with immobiliengesellschaft := true } 0 = some 3500000 ∧
    steuer { s with immobiliengesellschaft := true, alleGesellschafterAngehoerig := true } 0 = some 400000 ∧
    steuer { s with luf := true, wert := 1000000 } 0 = some 35000 ∧ steuer { s with vorgang := .umgruendung } 0 = some 400000 := by
  decide

/-- Befund (lit b): Der Deckel von 0,5 Prozent wirkt, sobald der Rest nach dem Freibetrag in die Stufe zu 2 Prozent reicht; 1 500 000 Euro,
    900 000 Euro Freibetrag, Angehörige: 7 500 statt 11 250 Euro; bei 1 000 000 Euro bleiben 500 Euro unter dem Deckel. -/
theorem grest_betrieb_deckel :
    let e : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 150000000, verhaeltnis := .geradeLinie }
    Betriebsfreibetrag.steuerNachFreibetrag e 90000000 true = 750000 ∧ Betriebsfreibetrag.steuerNachFreibetrag e 90000000 false = 1125000 ∧
    Betriebsfreibetrag.steuerNachFreibetrag { e with grundstueckswert := 100000000 } 90000000 true = 50000 := by
  decide

/-- Befund (lit b Satz 3): Fällt der Freibetrag weg, ist der volle Stufentarif ohne Deckel nachzuerheben: 41 250 minus 7 500 Euro. -/
theorem grest_nacherhebung_beispiel :
    let e : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 150000000, verhaeltnis := .geradeLinie }
    Steuer.steuer e = 4275000 ∧ nacherhebung e 750000 = 3525000 := by
  decide

/-- Befund (Zusammenrechnung): Grenze fünf Jahre; vertikal oder horizontal; nur nach lit a besteuerte Vorerwerbe. -/
theorem grest_zusammenrechnung_grenzen :
    let v : Vorerwerb := ⟨⟨2021, 3, 1⟩, 25000000, true, false, true⟩
    zaehlt ⟨2026, 3, 1⟩ v = true ∧ zaehlt ⟨2026, 3, 2⟩ v = false ∧
    zaehlt ⟨2024, 1, 1⟩ { v with vonSelberPerson := false } = false ∧
    zaehlt ⟨2024, 1, 1⟩ { v with vonSelberPerson := false, selbeEinheit := true } = true ∧
    zaehlt ⟨2024, 1, 1⟩ { v with nachLitA := false } = false ∧ zaehlt ⟨2021, 2, 28⟩ v = false ∧
    vorerwerbeSumme ⟨2026, 3, 1⟩ [v, { v with steuerschuld := ⟨2020, 1, 1⟩ }] = 25000000 := by
  decide

/-- Befund (Abs 2 nach Fassung): Widmung ohne Gegenleistung, Grundstückswert 800 000 Euro. 2025 (bis 23. Dezember) 20 000 Euro Zuschlag auch
    bei Stiftungseingangssteuer, ab 24. Dezember nicht; 2026 28 000 Euro. -/
theorem grest_stiftung_je_fassung :
    let e : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige }
    zuschlag e (Steuer.steuer e) false ⟨2025, 12, 23⟩ = some 2000000 ∧ zuschlag e (Steuer.steuer e) true ⟨2025, 12, 23⟩ = some 2000000 ∧
    zuschlag e (Steuer.steuer e) true ⟨2025, 12, 24⟩ = some 0 ∧ zuschlag e (Steuer.steuer e) false ⟨2025, 12, 31⟩ = some 2000000 ∧
    zuschlag e (Steuer.steuer e) false ⟨2026, 1, 1⟩ = some 2800000 ∧ zuschlag e (Steuer.steuer e) false ⟨2015, 12, 31⟩ = none ∧
    zuschlag e 0 false ⟨2026, 1, 1⟩ = some 0 := by
  decide

/-- Befund: Ab 2026 stimmt der Zuschlag mit `PSG.Grunderwerb.steuerStiftung` überein, wo Abrunden und kaufmännisches Runden zusammenfallen
    (Vielfache von 2 Euro beim Unterschiedsbetrag). -/
theorem grest_stiftung_wie_psg :
    let e : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige }
    zuschlag e (Steuer.steuer e) false ⟨2026, 1, 1⟩ = some (PSG.Grunderwerb.aequivalent e) ∧
    PSG.Grunderwerb.steuerStiftung e false = Steuer.steuer e + PSG.Grunderwerb.aequivalent e := by
  decide

/-- Befund (Abs 3): 2 bis 5 Jahre mit 4 bis 10 Prozent Zuschlag; 1 050 000 Cent auf fünf Jahre: 231 000 Cent je Jahr; ohne Abgabenerklärung oder
    ab 2027 nicht. -/
theorem grest_jahresbetraege :
    jahresbetrag 1050000 2 true true ⟨2026, 1, 1⟩ = some 546000 ∧ jahresbetrag 1050000 5 true true ⟨2026, 12, 31⟩ = some 231000 ∧
    jahresbetrag 1050000 5 true true ⟨2027, 1, 1⟩ = none ∧ jahresbetrag 1050000 5 true false ⟨2026, 1, 1⟩ = none ∧
    jahresbetrag 1050000 5 false true ⟨2026, 1, 1⟩ = none ∧ jahresbetrag 1050000 6 true true ⟨2026, 1, 1⟩ = none := by
  decide

/-- Befund (Rundung): Kaufmännisches Runden weicht vom Abschneiden in `GrEStG/Steuer` um höchstens 1 Cent ab; bei 3,5 Prozent von 10 001 Cent
    (350,035 Cent) sind beide 350, bei 3,5 Prozent von 10 015 Cent (350,525) 351 gegen 350. -/
theorem grest_rundung_gegen_abrunden (x : Nat) :
    Steuer.regelSteuer x ≤ runden (x * 35) ∧ runden (x * 35) ≤ Steuer.regelSteuer x + 1 ∧
    runden (10015 * 35) = 351 ∧ Steuer.regelSteuer 10015 = 350 := by
  unfold Steuer.regelSteuer runden
  refine ⟨?_, ?_, by decide, by decide⟩ <;> omega

/-! @nicht-modelliert 10004531/p7/abs2/satz2: Anmerkung der RIS zur Aufhebung des Abs 3; gerechnet ist Abs 3 bis 31. Dezember 2026 (`jahresbetrag`). -/

/-- Befund (Kauf und Teilentgelt): Der Kauf um 300 000 Euro kostet 3,5 Prozent. Zahlt eine fremde Person 100 000 Euro für ein Grundstück mit
    250 000 Euro Grundstückswert, trifft der Stufentarif die 150 000 Euro (mit 200 000 Euro Vorerwerben höher) und 3,5 Prozent die
    Gegenleistung. -/
theorem grest_kauf_und_teilentgelt :
    steuer beispiel 0 = some 1050000 ∧
    steuer { beispiel with gegenleistung := some 10000000 } 0 = some 425000 ∧
    steuer { beispiel with gegenleistung := some 10000000 } 20000000 = some 575000 ∧
    steuer { beispiel with gegenleistung := some 110001, wert := 110001 } 0 = some 3850 ∧
    steuer { beispiel with luf := true, wert := 30000000 } 0 = some 1050000 := by
  decide

/-- Grenzen der Rundung, der Zusammenrechnung, des Stiftungszuschlags und der Jahresbeträge: ab 0,5 Cent wird aufgerundet; ein Vorerwerb vom
    selben Tag zählt; der Zuschlag ab 1. Jänner 2016 und nur vom Unterschiedsbetrag; drei und vier Jahre mit 6 und 8 Prozent. -/
theorem grest_tarif_randfaelle :
    runden 499 = 0 ∧ runden 500 = 1 ∧
    zaehlt ⟨2024, 1, 1⟩ ⟨⟨2024, 1, 1⟩, 100, true, false, true⟩ = true ∧
    zuschlag ⟨32000000, 80000000, .sonstige, 0⟩ 1 false ⟨2026, 1, 1⟩ = some 1680000 ∧
    zuschlag ⟨0, 80000000, .sonstige, 0⟩ 1 false ⟨2016, 1, 1⟩ = some 2000000 ∧
    jahresbetrag 1050000 3 true true ⟨2026, 1, 1⟩ = some 371000 ∧ jahresbetrag 1050000 4 true true ⟨2026, 1, 1⟩ = some 283500 := by
  decide

end AustrianLawLean.GrEStG.Tarif
