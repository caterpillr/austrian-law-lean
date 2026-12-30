import AustrianLawLean.BgldHKV.Ueberpruefung

/-!
# Burgenländisches Heizungs- und Klimaanlagengesetz: Wann eine Feuerungsanlage oder ein Blockheizkraftwerk zu überprüfen ist

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20001217). Dokumentnummern in Klammern; die §§ 23 bis 28 gelten in der
Fassung seit dem 29. September 2021, § 36a und § 36b in der Fassung des LGBl. Nr. 79/2026 (seit 24. November 2026 laut RIS).

Zitate (wörtlich, gekürzt mit […]):
* **§ 23 Abs 2** (`LBG40023949`): „Jede Errichtung und jeder Austausch einer Feuerungsanlage, eines Blockheizkraftwerks oder von wesentlichen Teilen davon ist von der Betreiberin oder dem Betreiber der Anlage der Überwachungsstelle spätestens innerhalb von vier Wochen nach Inbetriebnahme zu melden.“
* **§ 25 Abs 2** (`LBG40023951`): „Von einer Überprüfung sind ausgenommen: […] Feuerungsanlagen und BHKW unter 1 MW Brennstoffwärmeleistung, die nur als Ausfallreserve dienen und nicht mehr als 250 Stunden pro Jahr betrieben werden […]“
* **§ 27 Abs 1** (`LBG40023953`): „mindestens alle vier Jahre bei Gasfeuerungsanlagen mit einer Nennwärmeleistung unter 26 kW; 2. alle zwei Jahre bei Feuerungsanlagen mit einer Nennwärmeleistung unter 50 kW; 3. jährlich a) bei Feuerungsanlagen mit einer Nennwärmeleistung ab 50 kW und b) bei BHKW.“
* **§ 28 Abs 1** (`LBG40023954`): „alle drei Jahre bei Feuerungsanlagen und Blockheizkraftwerken mit einer Brennstoffwärmeleistung von 1 MW bis 20 MW; 3. jährlich bei Feuerungsanlagen und Blockheizkraftwerken mit einer Brennstoffwärmeleistung über 20 MW.“
* **§ 28 Abs 1, Schlussteil**: „Die umfassende Überprüfung kann auch jeweils von drei Monaten vor oder einem Monat innerhalb von drei Monaten nach dem sich aus diesem Absatz ergebenden Zeitpunkt erfolgen, ohne dass sich der Termin für die nächste Überprüfung dadurch verschiebt.“
* **§ 36a Abs 1** (`LBG40029805`): „alle fünf Jahre, gerechnet vom Baujahr an, einer Inspektion nach dem Stand der Technik zu unterziehen.“
* **§ 36b** (`LBG40029806`): „Von der Inspektionsverpflichtung sind gemäß § 36a ausgenommen:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Zwischen April 2020 und September 2021 galten Zwischenfassungen der §§ 27 und 28 (`LBG40022285`, `LBG40023129`, `LBG40022291`: ein Monat
vor bis drei Monate nach dem Zeitpunkt). Die Funktionen zu §§ 23 bis 28 antworten für Zeitpunkte vor dem 29. September 2021 mit `offen`, `andereFassung` oder `none`. Die Hemmung
der Fristen im Frühjahr 2020 spielt damit keine Rolle. Die frühere Fassung
(`LBG40020914`, `LBG40020916`, `LBG40020917`) ist anders: Gasfeuerungsanlagen unter 26 kW waren alle drei Jahre zu überprüfen, und
die Ausnahme der Ausfallreserve setzte nicht voraus, dass auch höchstens 250 Stunden betrieben wird. § 36a gilt in der modellierten
Fassung seit dem 24. November 2026; Inspektionsjahre vor 2027 beantwortet `inspektionsjahr` nicht.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: `ris.py judikatur "Burgenländisches Heizungs- und Klimaanlagengesetz" --gericht Lvwg --text` (0 Treffer),
`ris.py judikatur --suchworte "Burgenland Feuerungsanlage Überprüfung Mangel Benützungsverbot" --gericht Vwgh --entscheidungstexte` (0 Treffer)
und `ris.py judikatur --suchworte "Bgld HKG" --gericht Lvwg --entscheidungstexte` (0 Treffer). Der Justizbereich ist nicht abgefragt.
Eine weitere Abfrage (`--suchworte "Burgenland Feuerungsanlage" --gericht Lvwg --entscheidungstexte`) führt unter anderem zu LVwG Burgenland
E 178/10/2023.001/002 (19. Oktober 2023); diese Entscheidung betrifft das Kehrgesetz 2022 und nicht das HKG. Dieses Modul trifft keine
Rechtsprechungsaussage.

## Lesarten

* § 27 Abs 1: Für eine Gasfeuerungsanlage unter 26 kW gilt Z 1 (vier Jahre) und nicht Z 2 (zwei Jahre), obwohl sie auch unter 50 kW liegt.
  Z 1 ist die besondere Regel und hätte sonst keinen Anwendungsbereich.
* § 28 Abs 1 Z 1 lit a: ‚bis 400 kW‘ meint die Nennwärmeleistung wie lit b.
* § 25 Abs 2: Der Nachweis der Ausnahme ist eine Pflicht und keine Voraussetzung der Ausnahme.
* § 36a: Inspektionsjahre sind Baujahr plus ein Vielfaches der Frist. Eine Übergangsregel für Anlagen, deren Jahr schon vorbei ist, gibt es
  in § 54 nicht.

## Befunde

* **Gasheizungen unter 26 kW nur alle vier Jahre.** Seit dem 29. September 2021 alle vier statt drei Jahre (`gas_klein_vier_jahre`). Das gilt
  nur für Gasfeuerungen mit weniger als 26 kW; genau 26 kW fällt in die Zweijahresfrist.
* **Der Schlussteil des § 28 Abs 1 ist nicht lesbar.** ‚Einem Monat innerhalb von drei Monaten nach‘ lässt einen Monat oder drei Monate
  nach dem Zeitpunkt zu. `fensterUmfassend` sagt dazwischen `offen`.

## Nicht modelliert

* Das Gesetz gilt nach § 2 Abs 2 für Heizungsanlagen und BHKW zur Beheizung und für Klimaanlagen; bei Anlagen mit Genehmigung nach
  Bundesrecht ist es nach § 2 Abs 3 eingeschränkt. Beides ist vorausgesetzt.
* § 27 Abs 1: das Zeitfenster der einfachen Überprüfung (drei Monate vor bis ein Monat nach dem Zeitpunkt; dieselbe Regel wie in
  `Ueberpruefung.wiederkehrendeImFenster`).

* § 23 Abs 1 und 2a, § 24 (Errichtung, Messöffnungen), § 25 Abs 3 bis 8 (Prüfinhalt, Prüfbericht), § 26 Abs 2 bis 4, § 27 Abs 2 bis 5,
  § 28 Abs 3 bis 6, § 29 (kontinuierliche Überwachung), § 30 (außerordentliche Überprüfung).
* § 27 Abs 1 letzter Satz: die Übergangsfrist von zwei Jahren für bisher nicht prüfpflichtige Anlagen (abgelaufen).
* § 36a Abs 3 bis 6 (Inhalt und Bericht der Inspektion).
* Ob eine Anlage Feuerungsanlage, BHKW oder Gasfeuerung im Sinn des § 3 ist, die Leistungen selbst und die Zeitpunkte der
  wiederkehrenden Überprüfung (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 23 Abs 2, 25 Abs 2, 27 Abs 1, 28 Abs 1 und 2, 36a, 36b Bgld. HKG | `gas_klein_vier_jahre`, `bgldhkv_meldung_grenze`, `umfassend_fenster`

namespace AustrianLawLean.BgldHKV.Feuerungsanlagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.BgldHKV.Ueberpruefung (dreiMonateVor einMonatNach)

/-- Tag, seit dem die §§ 23 bis 28 in der modellierten Fassung gelten. -/
def fassungAb : Datum := ⟨2021, 9, 29⟩

/-- Die Merkmale einer Anlage, nach denen die §§ 27 und 28 unterscheiden. Alle sind Tatsachen. Leistungen in Watt. -/
structure Anlage where
  bhkw : Bool
  gasfeuerung : Bool
  nennwaermeW : Nat
  brennstoffwaermeW : Nat
  /-- betrieben mit nicht standardisierten biogenen Brennstoffen (§ 28 Abs 1 Z 1 lit a) -/
  nichtStandardisiert : Bool
  /-- Einzelraumheizgerät (§ 26) -/
  einzelraumheizgeraet : Bool
  deriving DecidableEq, Repr

/-- Abstand einer wiederkehrenden Überprüfung. -/
inductive Abstand where
  | jahre (n : Nat)
  /-- die Bestimmung verlangt für diese Anlage keine wiederkehrende Überprüfung dieser Art -/
  | keiner
  /-- Stichtag vor dem 29. September 2021: andere Fassung, nicht modelliert -/
  | andereFassung
  /-- der Text entscheidet nicht -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Abstand der wiederkehrenden einfachen Überprüfung am `stichtag`. Für Einzelraumheizgeräte `offen`: § 26 verlangt nur eine
erstmalige Überprüfung und nennt für Geräte über mehrere Räume „ebenfalls nur“ eine einfache bei der ersten; § 25 Abs 1 spricht allgemein von
wiederkehrenden Überprüfungen. Ausnahmen des § 25 Abs 2 nicht geprüft (`ausgenommen`). -/
def einfachAbstand (a : Anlage) (stichtag : Datum) : Abstand :=
  if Datum.lt stichtag fassungAb then .andereFassung
  else if a.einzelraumheizgeraet then .offen
  else .jahre
    (if a.bhkw then 1
     else if a.gasfeuerung && a.nennwaermeW < 26000 then 4
     else if a.nennwaermeW < 50000 then 2
     else 1)

/-- § 28 Abs 1 Z 2 und 3: Abstand der wiederkehrenden umfassenden Überprüfung am `stichtag`. Ausnahmen des § 25 Abs 2 nicht geprüft (`ausgenommen`). -/
def umfassendAbstand (a : Anlage) (stichtag : Datum) : Abstand :=
  if Datum.lt stichtag fassungAb then .andereFassung
  else if 20000000 < a.brennstoffwaermeW then .jahre 1
  else if 1000000 ≤ a.brennstoffwaermeW then .jahre 3
  else .keiner

/-- § 28 Abs 1 Z 1: Ist die erste Überprüfung (Inbetriebnahme am `stichtag`) eine umfassende? Vor dem 29. September 2021 `offen`. -/
def erstUmfassend (a : Anlage) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen
  else if a.einzelraumheizgeraet then .nein
  else Wertung.ofBool (a.bhkw || 400000 < a.nennwaermeW || a.nichtStandardisiert)

/-- Welche Überprüfung in einem Jahr ansteht, in dem die einfache fällig wäre. -/
inductive Art where
  | einfach
  | umfassend
  deriving DecidableEq, Repr

/-- § 28 Abs 2: „In den Jahren, in denen eine umfassende Überprüfung durchgeführt wird, entfällt eine einfache Überprüfung nach § 27.“ -/
def imJahr (umfassendeDurchgefuehrt : Bool) : Art :=
  if umfassendeDurchgefuehrt then .umfassend else .einfach

/-- Die Ausnahmen des § 25 Abs 2. -/
structure Ausnahmelage where
  nurAusfallreserve : Bool
  betriebsstunden : Nat
  /-- keine öffentliche Stromversorgung und Anschluss nur mit unverhältnismäßig hohem Aufwand (Z 2) -/
  isolierteLage : Wertung
  warmwasserbereiter : Bool
  bestehendeAnlage : Bool
  /-- Messöffnung nur mit unverhältnismäßig großem Aufwand einbaubar (Z 4) -/
  messoeffnungUnverhaeltnismaessig : Wertung

/-- § 25 Abs 2: Ist die Anlage von der Überprüfung ausgenommen? `none` vor dem 29. September 2021 (andere Fassung). -/
def ausgenommen (a : Anlage) (l : Ausnahmelage) (tag : Datum) : Option Wertung :=
  if Datum.lt tag fassungAb then none
  else if a.brennstoffwaermeW < 1000000 && l.nurAusfallreserve && l.betriebsstunden ≤ 250 then some .ja
  else if l.warmwasserbereiter then some .ja
  else some (Wertung.oder l.isolierteLage (if l.bestehendeAnlage then l.messoeffnungUnverhaeltnismaessig else .nein))

/-- § 23 Abs 2 und § 27 Abs 1: innerhalb von vier Wochen nach Inbetriebnahme gemeldet bzw. erstmals überprüft? Vor dem 29. September 2021
und vor der Inbetriebnahme `offen`; fällt das Ende auf einen freien Tag, bis zum verschobenen Tag `offen`. -/
def binnenVierWochen (inbetriebnahme tag : Datum) : Wertung :=
  if Datum.lt inbetriebnahme fassungAb || Datum.lt tag inbetriebnahme then .offen
  else rechtzeitigMitOderOhneVerschiebung (inbetriebnahme.plusTage 28) tag

/-- § 28 Abs 1 Schlussteil: Liegt die wiederkehrende umfassende Überprüfung am `tag` im Zeitfenster um den `spaetester` Zeitpunkt? Bis einen
Monat danach `ja`, bis drei Monate danach `offen` (der Text lässt beides zu), später `nein`. Ein `spaetester` vor dem 29. September 2021 ist `offen`. -/
def fensterUmfassend (spaetester tag : Datum) : Wertung :=
  if Datum.lt spaetester fassungAb then .offen
  else
    let (a1, a2) := dreiMonateVor spaetester
    let b1 := (einMonatNach spaetester).1
    let d := spaetester.plusMonate 3
    let c := if spaetester.tag == Datum.tageImMonat spaetester.jahr spaetester.monat then
      (⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩ : Datum) else d
    if Datum.lt tag a1 then .nein
    else if Datum.lt tag a2 then .offen
    else if Datum.le tag b1 then .ja
    else if rechtzeitigMitOderOhneVerschiebung c tag = .nein then .nein else .offen

/-- § 36b: die drei Ausnahmen von der Inspektionspflicht, jede ein hinreichender Grund. -/
def inspektionAusgenommen (energieleistungsvertrag versorgungsunternehmenGleichwertig gebaeudeautomatisierung : Wertung) : Wertung :=
  Wertung.oder energieleistungsvertrag (Wertung.oder versorgungsunternehmenGleichwertig gebaeudeautomatisierung)

/-- § 36a Abs 1 und 2: Ist `jahr` ein Inspektionsjahr (Baujahr plus Vielfaches von fünf, über 290 kW von drei Jahren)? `none`, wenn die
Anlage nicht mehr als 70 kW hat oder das Jahr vor 2027 liegt (andere Fassung). Die Ausnahmen des § 36b stehen in `inspektionAusgenommen`. -/
def inspektionsjahr (leistungW baujahr jahr : Nat) : Option Bool :=
  if leistungW ≤ 70000 || jahr < 2027 then none
  else
    let n := if 290000 < leistungW then 3 else 5
    some (baujahr < jahr && (jahr - baujahr) % n == 0)

/-- Beispiel: Gasheizung für ein Einfamilienhaus. -/
def musterGasheizung : Anlage := ⟨false, true, 15000, 16000, false, false⟩

/-- Die Grenzen des § 27 Abs 1: 26 kW und 50 kW gehören jeweils zur nächsten Stufe; ein BHKW ist immer jährlich; davor eine andere Fassung. -/
theorem gas_klein_vier_jahre :
    einfachAbstand { musterGasheizung with nennwaermeW := 25999 } ⟨2027, 1, 1⟩ = .jahre 4 ∧
    einfachAbstand { musterGasheizung with nennwaermeW := 26000 } ⟨2027, 1, 1⟩ = .jahre 2 ∧
    einfachAbstand { musterGasheizung with nennwaermeW := 49999 } ⟨2027, 1, 1⟩ = .jahre 2 ∧
    einfachAbstand { musterGasheizung with nennwaermeW := 50000 } ⟨2027, 1, 1⟩ = .jahre 1 ∧
    einfachAbstand { musterGasheizung with gasfeuerung := false } ⟨2027, 1, 1⟩ = .jahre 2 ∧
    einfachAbstand { musterGasheizung with bhkw := true } ⟨2027, 1, 1⟩ = .jahre 1 ∧
    einfachAbstand musterGasheizung ⟨2021, 9, 29⟩ = .jahre 4 ∧
    einfachAbstand musterGasheizung ⟨2021, 9, 28⟩ = .andereFassung ∧
    einfachAbstand { musterGasheizung with einzelraumheizgeraet := true } ⟨2027, 1, 1⟩ = .offen := by decide

/-- Eine Anlage unter 50 kW ist nie jährlich einfach zu überprüfen, außer sie ist ein BHKW. -/
theorem unter_fuenfzig_nicht_jaehrlich (a : Anlage) (d : Datum) (hb : a.bhkw = false) (hw : a.nennwaermeW < 50000) :
    einfachAbstand a d ≠ .jahre 1 := by
  unfold einfachAbstand
  split
  · simp
  · split
    · simp
    · cases hg : a.gasfeuerung <;> simp [hb]
      split <;> omega

example : einfachAbstand musterGasheizung ⟨2027, 1, 1⟩ ≠ .jahre 1 := unter_fuenfzig_nicht_jaehrlich musterGasheizung _ rfl (by decide)

/-- Die Grenzen des § 28 Abs 1 Z 2 und 3: 1 MW und 20 MW gehören zur Dreijahresstufe. -/
theorem bgldhkv_umfassend_grenzen :
    umfassendAbstand { musterGasheizung with brennstoffwaermeW := 999999 } ⟨2027, 1, 1⟩ = .keiner ∧
    umfassendAbstand { musterGasheizung with brennstoffwaermeW := 1000000 } ⟨2027, 1, 1⟩ = .jahre 3 ∧
    umfassendAbstand { musterGasheizung with brennstoffwaermeW := 20000000 } ⟨2027, 1, 1⟩ = .jahre 3 ∧
    umfassendAbstand { musterGasheizung with brennstoffwaermeW := 20000001 } ⟨2027, 1, 1⟩ = .jahre 1 ∧
    umfassendAbstand musterGasheizung ⟨2021, 9, 28⟩ = .andereFassung := by decide

/-- § 28 Abs 1 Z 1: über 400 kW (nicht bei genau 400 kW), bei nicht standardisierten Brennstoffen und beim BHKW ist schon die erste
Überprüfung umfassend. -/
theorem bgldhkv_erst_umfassend_grenzen :
    erstUmfassend { musterGasheizung with nennwaermeW := 400000 } ⟨2027, 1, 1⟩ = .nein ∧
    erstUmfassend { musterGasheizung with nennwaermeW := 400001 } ⟨2027, 1, 1⟩ = .ja ∧
    erstUmfassend { musterGasheizung with nichtStandardisiert := true } ⟨2027, 1, 1⟩ = .ja ∧
    erstUmfassend { musterGasheizung with bhkw := true } ⟨2027, 1, 1⟩ = .ja ∧
    erstUmfassend { musterGasheizung with bhkw := true } ⟨2021, 9, 28⟩ = .offen := by decide

example : imJahr true = .umfassend ∧ imJahr false = .einfach := by decide

/-- Beispiel: Notstromgestützte Reserveanlage ohne weitere Ausnahmegründe. -/
def musterReserve : Ausnahmelage := ⟨true, 250, .nein, false, false, .nein⟩

/-- § 25 Abs 2: beide Voraussetzungen der Ausfallreserve (nur Reserve und höchstens 250 Stunden) und unter 1 MW; davor eine andere Fassung. -/
theorem ausfallreserve_grenze :
    ausgenommen musterGasheizung musterReserve ⟨2027, 1, 1⟩ = some .ja ∧
    ausgenommen musterGasheizung { musterReserve with betriebsstunden := 251 } ⟨2027, 1, 1⟩ = some .nein ∧
    ausgenommen musterGasheizung { musterReserve with nurAusfallreserve := false } ⟨2027, 1, 1⟩ = some .nein ∧
    ausgenommen { musterGasheizung with brennstoffwaermeW := 1000000 } musterReserve ⟨2027, 1, 1⟩ = some .nein ∧
    ausgenommen musterGasheizung musterReserve ⟨2021, 9, 28⟩ = none ∧
    ausgenommen musterGasheizung musterReserve ⟨2021, 9, 29⟩ = some .ja := by decide

/-- § 25 Abs 2 Z 4 gilt nur für bestehende Anlagen; Z 2 und Z 3 auch für neue. -/
theorem ausnahme_messoeffnung_nur_bestand :
    ausgenommen musterGasheizung ⟨false, 0, .nein, false, false, .ja⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ausgenommen musterGasheizung ⟨false, 0, .nein, false, true, .ja⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ausgenommen musterGasheizung ⟨false, 0, .ja, false, false, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ausgenommen musterGasheizung ⟨false, 0, .nein, true, false, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ausgenommen musterGasheizung ⟨false, 0, .offen, false, false, .nein⟩ ⟨2027, 1, 1⟩ = some .offen := by decide

/-- Inbetriebnahme am 8. März 2027: vier Wochen später ist der 5. April; einen Tag danach verspätet. -/
theorem bgldhkv_meldung_grenze :
    binnenVierWochen ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ = .ja ∧
    binnenVierWochen ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = .nein ∧
    binnenVierWochen ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ = .offen ∧
    binnenVierWochen ⟨2021, 9, 28⟩ ⟨2021, 9, 30⟩ = .offen ∧
    binnenVierWochen ⟨2027, 3, 6⟩ ⟨2027, 4, 4⟩ = .offen := by decide +kernel

/-- § 28 Abs 1 Schlussteil, spätester Zeitpunkt 15. Juni 2027: ab 15. März und bis 15. Juli `ja`, ab 16. Juli `offen`, nach dem 15. September
(Mittwoch) `nein`. -/
theorem umfassend_fenster :
    fensterUmfassend ⟨2027, 6, 15⟩ ⟨2027, 3, 14⟩ = .nein ∧
    fensterUmfassend ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    fensterUmfassend ⟨2027, 6, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧
    fensterUmfassend ⟨2027, 6, 15⟩ ⟨2027, 7, 16⟩ = .offen ∧
    fensterUmfassend ⟨2027, 6, 15⟩ ⟨2027, 9, 15⟩ = .offen ∧
    fensterUmfassend ⟨2027, 6, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
    fensterUmfassend ⟨2021, 9, 28⟩ ⟨2021, 9, 28⟩ = .offen ∧
    fensterUmfassend ⟨2027, 4, 30⟩ ⟨2027, 1, 30⟩ = .offen ∧
    fensterUmfassend ⟨2027, 4, 30⟩ ⟨2027, 7, 31⟩ = .offen ∧
    fensterUmfassend ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ = .offen := by decide +kernel

/-- § 36a: Baujahr 2012, 80 kW: Inspektion 2027 (15 Jahre), nicht 2028; über 290 kW alle drei Jahre; genau 70 kW ist nicht erfasst. -/
theorem inspektionsjahr_grenzen :
    inspektionsjahr 80000 2012 2027 = some true ∧
    inspektionsjahr 80000 2012 2028 = some false ∧
    inspektionsjahr 290000 2015 2027 = some false ∧
    inspektionsjahr 290001 2015 2027 = some true ∧
    inspektionsjahr 80000 2027 2027 = some false ∧
    inspektionsjahr 70000 2012 2027 = none ∧
    inspektionsjahr 70001 2012 2026 = none := by decide

example : inspektionAusgenommen .nein .nein .nein = .nein ∧ inspektionAusgenommen .ja .nein .offen = .ja ∧
    inspektionAusgenommen .nein .offen .nein = .offen := by decide

end AustrianLawLean.BgldHKV.Feuerungsanlagen
