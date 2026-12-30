import AustrianLawLean.BgldHKV.Maengel

/-!
# Burgenländisches Heizungs- und Klimaanlagengesetz: Wann die Betreiberin oder der Betreiber bestraft werden kann (§ 51)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20001217). § 51 (`LBG40023971`) gilt in dieser Fassung seit dem
29. September 2021.

Zitate (wörtlich, gekürzt mit […]):
* **§ 2 Abs 1 Z 6** (`LBG40024973`, seit 29. September 2022): „Klimaanlagen mit einer Nennleistung von mehr als 12 kW“
* **§ 51 Abs 1**: „mit einer Geldstrafe bis zu 7 200 Euro zu bestrafen, wer […]“
* **§ 51 Abs 1 Z 19**: „als Betreiberin oder Betreiber die Errichtung oder den Austausch einer Feuerungsanlage, eines Blockheizkraftwerks oder von wesentlichen Teilen davon gemäß § 23 Abs. 2 der Überwachungsstelle nicht oder nicht fristgerecht meldet;“
* **§ 51 Abs 1 Z 20**: „als Betreiberin oder Betreiber eine erstmalige oder wiederkehrende Überprüfung gemäß § 25 Abs. 5, § 26 Abs. 1, 4 und 5, § 27 Abs. 1 und 4 oder § 28 Abs. 5 und 6 nicht veranlasst;“
* **§ 51 Abs 1 Z 27**: „als Betreiberin oder Betreiber einen gemäß § 32 Abs. 1 oder 2 aufgezeigten Mangel nicht oder nicht innerhalb der festgesetzten Frist saniert;“
* **§ 51 Abs 1 Z 30**: „als Betreiberin oder Betreiber die erstmalige oder wiederkehrende Überprüfung einer Klimaanlage oder Wärmepumpe mit einer Nennleistung von mehr als 12 kW gemäß § 35 Abs. 1 nicht oder nicht rechtzeitig veranlasst;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Für Taten vor dem 29. September 2021 antworten die Funktionen `offen`: Die frühere Fassung (`LBG40020940`) lautete anders (Z 30 ohne
Wärmepumpe). Kein Zeitraum aus dem Frühjahr 2020 wird beurteilt. Verjährung (§ 31 VStG) und Verschulden (§ 5 VStG) sind nicht geprüft.

## Rechtsprechung

Wie in `Feuerungsanlagen`, abgefragt am 30. Dezember 2026: 0 Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Bei genau 12 kW passen die Bestimmungen nicht zusammen.** § 35 Abs 1 verlangt die Überprüfung „ab 12 kW“, Z 30 straft das Versäumen nur bei
  „mehr als 12 kW“ (`genau_zwoelf_kw`), und auch § 2 Abs 1 Z 6 nennt beim Geltungsbereich 
  „Klimaanlagen mit einer Nennleistung von mehr als 12 kW“. Ob eine Klimaanlage mit genau 12 kW nach dem Gesetz zu überprüfen ist, ist deshalb zweifelhaft; die Verordnung (§ 39 Abs 1) sagt
  „ab 12 kW“.
* **Die erste umfassende Überprüfung kleiner Anlagen mit nicht standardisierten Brennstoffen steht in Z 20 nicht.** Z 20 nennt § 28
  Abs 5 und 6, nicht Abs 1; Abs 5 erfasst Anlagen über 400 kW und Blockheizkraftwerke (`z20 = offen`).
* **Z 20 und Z 34 verweisen ins Leere.** § 26 hat vier Absätze, Z 20 nennt auch Abs 5; § 37 hat neun Absätze, Z 34 nennt Abs 10.
  In der Fassung bis zum 28. September 2021 hatte § 26 fünf Absätze. Z 20 nennt außerdem § 25 Abs 5 (heute die Empfehlung einer
  Energieberatung durch das Prüforgan; die Pflicht zu veranlassen steht in § 25 Abs 4, den Z 20 nicht nennt) und § 27 Abs 4 (wann
  Grenzwerte eingehalten sind, keine Pflicht zu veranlassen).

## Nicht modelliert

* § 51 Abs 2 (Versuch), Abs 1 Z 27 für andere Mängel nach § 32 Abs 2, Abs 1 Z 1 bis 18, 19a, 21 bis 26, 28, 29, 31 bis 37; Abs 3 (Verwendung der Strafgelder).
* Ob jemand Betreiberin oder Betreiber ist, Verschulden, Verjährung und die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 51 Abs 1 Z 19, 20, 27, 30 Bgld. HKG | `genau_zwoelf_kw`, `meldung_strafbar_grenze`

namespace AustrianLawLean.BgldHKV.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.BgldHKV.Feuerungsanlagen (Anlage fassungAb binnenVierWochen musterGasheizung)

/-- § 51 Abs 1: Höchstbetrag der Geldstrafe in Euro, für alle Ziffern gleich. -/
def hoechststrafeEuro : Nat := 7200

/-- § 51 Abs 1 Z 19: Wurde die Meldung nach § 23 Abs 2 nicht oder nicht fristgerecht erstattet? `meldung` ist der Tag der Meldung (`none`:
bis zum `tag` nicht gemeldet). Vor dem 29. September 2021 `offen`. -/
def z19 (inbetriebnahme : Datum) (meldung : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt inbetriebnahme fassungAb then .offen
  else
    match meldung with
    | some m => Wertung.nicht (binnenVierWochen inbetriebnahme m)
    | none => Wertung.nicht (binnenVierWochen inbetriebnahme tag)

/-- § 51 Abs 1 Z 20: Ist das Nichtveranlassen einer vorgeschriebenen Überprüfung (Ausnahmen des § 25 Abs 2 nicht geprüft) erfasst? `stichtag` ist der Tag der Tat. `ja` für die einfache Überprüfung (§ 27 Abs 1) und, wenn die
erste Überprüfung eine umfassende ist, für Anlagen über 400 kW und Blockheizkraftwerke (§ 28 Abs 5). Für die übrigen ersten umfassenden
Überprüfungen (nicht standardisierte Brennstoffe bis 400 kW) und für wiederkehrende bei Einzelraumheizgeräten (§ 26) `offen`. `versaeumt`: Wurde die Überprüfung nicht veranlasst? -/
def z20 (a : Anlage) (ersteUeberpruefung : Bool) (versaeumt : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen
  else if !ersteUeberpruefung && a.einzelraumheizgeraet then Wertung.und versaeumt .offen
  else if ersteUeberpruefung && !a.einzelraumheizgeraet && !a.bhkw && a.nennwaermeW ≤ 400000 && a.nichtStandardisiert then Wertung.und versaeumt .offen
  else versaeumt

/-- § 51 Abs 1 Z 27 für einen Emissionsmangel nach § 32 Abs 1: nicht oder nicht innerhalb der festgesetzten Frist saniert? Ab 100 kW Brennstoffwärmeleistung `offen` (§ 32 Abs 5b). `fristTage` ist die
gesetzte Frist ab der Feststellung (höchstens 56 Tage, sonst `offen`), `sanierung` der Tag der Sanierung (`none`: bis `tag` nicht saniert).
`spaetereFrist`: Wurde danach eine Nachfrist (Abs 4 Z 2) oder eine Frist mit Bescheid (Abs 5a) gesetzt? Dann ist ein Versäumen der ersten
Frist `offen`. Vor dem 29. September 2021 `offen`. -/
def z27 (brennstoffwaermeW : Nat) (feststellung : Datum) (fristTage : Nat) (sanierung : Option Datum) (tag : Datum) (spaetereFrist : Bool) : Wertung :=
  if Datum.lt feststellung fassungAb || 56 < fristTage || 100000 ≤ brennstoffwaermeW then .offen
  else
    let ende := feststellung.plusTage fristTage
    let versaeumt := Wertung.nicht (rechtzeitigMitOderOhneVerschiebung ende (sanierung.getD tag))
    if spaetereFrist then Wertung.und versaeumt .offen else versaeumt

/-- § 51 Abs 1 Z 30: nur Anlagen mit mehr als 12 kW, das sind 12 000 W. `stichtag` ist der Tag der Tat. `versaeumt`: nicht oder nicht rechtzeitig veranlasst? -/
def z30 (leistungW : Nat) (versaeumt : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen
  else if leistungW ≤ 12000 then .nein
  else versaeumt

/-- Genau 12 000 W: die Verordnung (§ 39 Abs 1) verlangt die Überprüfung, Z 30 erfasst das Versäumen nicht; ab 12 001 W schon. -/
theorem genau_zwoelf_kw :
    AustrianLawLean.BgldHKV.Ueberpruefung.klimaWaermepumpePruefung 12000 false = .jahre 3 ∧
    z30 12000 .ja ⟨2027, 1, 1⟩ = .nein ∧
    z30 12001 .ja ⟨2027, 1, 1⟩ = .ja ∧
    z30 12001 .ja ⟨2021, 9, 28⟩ = .offen ∧
    z30 12001 .nein ⟨2027, 1, 1⟩ = .nein := by decide

/-- Inbetriebnahme am 8. März 2027: Meldung bis zum 5. April straflos, am 6. April verspätet; ohne Meldung zählt der betrachtete Tag. -/
theorem meldung_strafbar_grenze :
    z19 ⟨2027, 3, 8⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 5, 1⟩ = .nein ∧
    z19 ⟨2027, 3, 8⟩ (some ⟨2027, 4, 6⟩) ⟨2027, 5, 1⟩ = .ja ∧
    z19 ⟨2027, 3, 8⟩ none ⟨2027, 4, 5⟩ = .nein ∧
    z19 ⟨2027, 3, 8⟩ none ⟨2027, 4, 6⟩ = .ja ∧
    z19 ⟨2021, 9, 28⟩ none ⟨2021, 12, 1⟩ = .offen ∧
    z19 ⟨2021, 9, 29⟩ (some ⟨2021, 9, 29⟩) ⟨2021, 12, 1⟩ = .nein := by decide +kernel

/-- § 51 Abs 1 Z 27: acht Wochen ab 1. März 2027; die späte Sanierung ist ebenso erfasst wie keine, eine kürzere gesetzte Frist zählt, und mit
einer späteren Frist bleibt es `offen`. -/
theorem mangel_strafbar_grenze :
    z27 20000 ⟨2027, 3, 1⟩ 56 (some ⟨2027, 4, 26⟩) ⟨2027, 6, 1⟩ false = .nein ∧
    z27 20000 ⟨2027, 3, 1⟩ 56 (some ⟨2027, 4, 27⟩) ⟨2027, 6, 1⟩ false = .ja ∧
    z27 20000 ⟨2027, 3, 1⟩ 14 (some ⟨2027, 4, 26⟩) ⟨2027, 6, 1⟩ false = .ja ∧
    z27 20000 ⟨2027, 3, 1⟩ 56 none ⟨2027, 6, 1⟩ false = .ja ∧
    z27 20000 ⟨2027, 3, 1⟩ 56 none ⟨2027, 4, 1⟩ false = .nein ∧
    z27 20000 ⟨2027, 3, 1⟩ 56 none ⟨2027, 6, 1⟩ true = .offen ∧
    z27 20000 ⟨2027, 3, 1⟩ 57 none ⟨2027, 6, 1⟩ false = .offen ∧
    z27 100000 ⟨2027, 3, 1⟩ 56 none ⟨2027, 6, 1⟩ false = .offen := by decide +kernel

/-- § 51 Abs 1 Z 20: Die erste umfassende Überprüfung einer 80-kW-Anlage mit nicht standardisierten Brennstoffen ist `offen`, die einer
500-kW-Anlage und die einfache erste einer Gasheizung `ja`. -/
theorem z20_kleine_nichtstandard :
    z20 { musterGasheizung with gasfeuerung := false, nennwaermeW := 80000, nichtStandardisiert := true } true .ja ⟨2027, 1, 1⟩ = .offen ∧
    z20 { musterGasheizung with gasfeuerung := false, nennwaermeW := 500000 } true .ja ⟨2027, 1, 1⟩ = .ja ∧
    z20 musterGasheizung true .ja ⟨2027, 1, 1⟩ = .ja ∧
    z20 musterGasheizung false .nein ⟨2027, 1, 1⟩ = .nein ∧
    z20 musterGasheizung true .ja ⟨2021, 9, 28⟩ = .offen ∧
    z20 { musterGasheizung with einzelraumheizgeraet := true } false .ja ⟨2027, 1, 1⟩ = .offen ∧
    z20 { musterGasheizung with einzelraumheizgeraet := true } true .ja ⟨2027, 1, 1⟩ = .ja ∧
    z20 { musterGasheizung with nennwaermeW := 400000, nichtStandardisiert := true } true .ja ⟨2027, 1, 1⟩ = .offen ∧
    z20 { musterGasheizung with nennwaermeW := 400001, nichtStandardisiert := true } true .ja ⟨2027, 1, 1⟩ = .ja ∧
    z20 { musterGasheizung with bhkw := true, nichtStandardisiert := true } true .ja ⟨2027, 1, 1⟩ = .ja := by decide

end AustrianLawLean.BgldHKV.Strafen
