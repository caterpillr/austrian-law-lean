import AustrianLawLean.BgldHKG.Maengel

/-!
# Burgenländisches Heizungs- und Klimaanlagengesetz: Strafen für Betreiberinnen und Betreiber (§ 51)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20001217). Dokumentnummern in Klammern.

Zitate (wörtlich, gekürzt mit […]):
* **§ 51 Abs 1** (`LBG40023971`, seit 29. September 2021): „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7 200 Euro zu bestrafen, wer“, Z 19: „gemäß § 23 Abs. 2 der Überwachungsstelle nicht oder nicht fristgerecht meldet“, Z 20: „als Betreiberin oder Betreiber eine erstmalige oder wiederkehrende Überprüfung gemäß § 25 Abs. 5, § 26 Abs. 1, 4 und 5, § 27 Abs. 1 und 4 oder § 28 Abs. 5 und 6 nicht veranlasst“, Z 27: „als Betreiberin oder Betreiber einen gemäß § 32 Abs. 1 oder 2 aufgezeigten Mangel nicht oder nicht innerhalb der festgesetzten Frist saniert“, Z 30: „die erstmalige oder wiederkehrende Überprüfung einer Klimaanlage oder Wärmepumpe mit einer Nennleistung von mehr als 12 kW gemäß § 35 Abs. 1 nicht oder nicht rechtzeitig veranlasst“.
* **§ 51 Abs 2**: „Der Versuch ist strafbar.“
* **§ 23 Abs 2** (`LBG40023949`): „spätestens innerhalb von vier Wochen nach Inbetriebnahme zu melden“.
* **§ 35 Abs 1** (`LBG40023960`): „Klimaanlagen und Wärmepumpen mit einer Nennleistung ab 12 kW“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung des Gesetzes LGBl. Nr. 70/2021, laut RIS seit 29. September 2021. Die Fassung davor (`LBG40020940`) lautete in Z 20 und Z 30 anders (Z 30 nannte nur Klimaanlagen, Z 19 auch die Meldung an die Behörde). Für Taten vor dem 29. September 2021 sagt das Modell `offen`; `klimaPflichtig` hat kein Datum und beschreibt nur die geltende Fassung.

Die Unterbrechung und Verlängerung von Fristen im Frühjahr 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) berührt keine dieser Regeln: Das Modell beantwortet keinen Sachverhalt vor dem 29. September 2021.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt wie in den Modulen `Ueberpruefung` und `Maengel`: keine Entscheidung. Keine Rechtsprechungsaussage.

## Wortlautfragen ohne eigenen Rechtssatz

**Nicht als Spannung geführt:**
* **Z 20 nennt Absätze, die eine Veranlassungspflicht so nicht enthalten.** § 25 Abs 5 betrifft in der geltenden Fassung die Empfehlung einer Energieberatung durch das Prüforgan, die Veranlassungspflicht steht in § 25 Abs 4; § 26 hat keinen Abs 5; § 27 Abs 4 betrifft die Beurteilung des Abgasverlusts. Eindeutig erfasst sind die erstmalige Überprüfung von Einzelraumheizgeräten (§ 26 Abs 1), die einfache Überprüfung (§ 27 Abs 1) und die umfassende Überprüfung über 400 kW und bei Blockheizkraftwerken (§ 28 Abs 5). Wird nur die umfassende Überprüfung einer Anlage bis 400 kW mit nicht standardisierten biogenen Brennstoffen (§ 28 Abs 1 Z 1 lit a) nicht veranlasst, sagt das Modell `offen`.
* **Verspätet veranlasst.** Z 20 nennt nur das Nichtveranlassen, Z 30 auch das nicht rechtzeitige. Ob eine verspätete Veranlassung unter Z 20 fällt, bleibt `offen`.
* **Welche Frist meint Z 27?** ‚Innerhalb der festgesetzten Frist‘ kann die Frist der oder des Prüfberechtigten (§ 32 Abs 1 und 2), die Nachfrist (§ 32 Abs 4 Z 2) oder die Bescheidfrist (§ 32 Abs 5a) sein. Saniert nach der ersten, aber innerhalb einer späteren Frist, ist `offen`.
* **§ 51 Abs 1 Z 30 gilt erst über 12 kW, die Pflicht schon ab 12 kW.** Für eine Anlage mit genau 12 kW besteht die Pflicht nach § 35 Abs 1, Z 30 erfasst sie dem Wortlaut nach nicht.

## Befunde

* **Genau 12 kW: Pflicht ohne Strafe.** `zwoelf_kw_ohne_strafe`. § 2 Abs 1 Z 6 beschreibt den Gegenstand des Gesetzes mit ‚mehr als 12 kW‘; das Modell folgt für die Pflicht § 35 Abs 1 (‚ab 12 kW‘).
* **Die Verweise in Z 20 passen nicht mehr zur Zählung der Absätze.** Siehe die Wortlautfragen; das Modell entscheidet nichts zu Lasten der Betreiberin oder des Betreibers.

## Nicht modelliert

* Die übrigen Ziffern des § 51 Abs 1 (Inverkehrbringen, Prüfberechtigte, Überwachungsstelle, mittelgroße Anlagen nach Z 36, Daten) und Abs 3 (Verwendung der Strafgelder).
* § 35 Abs 2 bis 8 (Umfang der Klimaüberprüfung, Berichte, Datenbank, abgelaufene Übergangsfrist); § 23 Abs 1, 2a und 3.
* Verjährung, Vorsatz, Fahrlässigkeit, Strafbemessung und das Verwaltungsstrafverfahren (VStG); ob eine Pflicht für die Anlage besteht (Ausnahmen nach § 25 Abs 2 sind im Modul `Ueberpruefung`).

@nicht-modelliert 20001217/p23@LBG40023949/abs1: Voraussetzungen der Errichtung mit Verweis auf Verordnung und 2. Abschnitt.
@nicht-modelliert 20001217/p23@LBG40023949/abs2/satz2: Erfassung durch die Überwachungsstelle.
@nicht-modelliert 20001217/p23@LBG40023949/abs2a: Pflichten der Errichterin oder des Errichters.
@nicht-modelliert 20001217/p23@LBG40023949/abs3: Sinngemäße Geltung für nicht fanggebundene Anlagen.
@nicht-modelliert 20001217/p35@LBG40023960/abs2: Umfang der Überprüfung (Katalog).
@nicht-modelliert 20001217/p35@LBG40023960/abs3: Empfehlung und Vermerk.
@nicht-modelliert 20001217/p35@LBG40023960/abs4: Verweis auf technische Normen.
@nicht-modelliert 20001217/p35@LBG40023960/abs5: Prüfbericht; die Aufbewahrung rechnet das Modul `Ueberpruefung` für Feuerungsanlagen, hier ohne eigene Zeile.
@nicht-modelliert 20001217/p35@LBG40023960/abs6: Erfassung in der Datenbank.
@nicht-modelliert 20001217/p35@LBG40023960/abs7: Angaben bei der erstmaligen Überprüfung.
@nicht-modelliert 20001217/p35@LBG40023960/abs8: Übergangsfrist für bestehende Anlagen; die drei Jahre ab Inkrafttreten sind abgelaufen.
@nicht-modelliert 20001217/p51@LBG40023971/abs1/z1-18: Übertretungen beim Inverkehrbringen, bei Brennstoffen und beim Errichten.
@nicht-modelliert 20001217/p51@LBG40023971/abs1/z19a: Verwaltungsübertretung der Errichterin oder des Errichters.
@nicht-modelliert 20001217/p51@LBG40023971/abs1/z21-26: Übertretungen anderer Verpflichteter oder anderer Pflichten.
@nicht-modelliert 20001217/p51@LBG40023971/abs1/z28-29: Lagern unzulässiger Brennstoffe; Pflichten der Überwachungsstelle.
@nicht-modelliert 20001217/p51@LBG40023971/abs1/z33a: Prüfberechtigte.
@nicht-modelliert 20001217/p51@LBG40023971/abs1/z31-37: Prüfberechtigte, mittelgroße Anlagen und Daten.
@nicht-modelliert 20001217/p51@LBG40023971/abs3: Verwendung der Strafgelder.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 51 Abs 1 Z 19, 20, 27, 30, Abs 2 Bgld. HKG | `zwoelf_kw_ohne_strafe`, `melden_grenze`

namespace AustrianLawLean.BgldHKG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.BgldHKG.Ueberpruefung (stichtag2021)

/-- § 51 Abs 1: Höchstbetrag der Geldstrafe in Cent (7 200 Euro).
@key 20001217/p51@LBG40023971/abs1/satz1 -/
def hoechststrafeCent : Nat := 720000

/-- § 51 Abs 1 Z 19 mit § 23 Abs 2: Wurde die Errichtung oder der Austausch nicht oder nicht fristgerecht gemeldet? `meldung = none`:
gar nicht gemeldet. Die Frist ist vier Wochen (28 Tage) nach Inbetriebnahme; `heute` ist der Tag der Beurteilung. `ja` heißt: die
Übertretung ist nach dem Text der Z 19 verwirklicht.
@key 20001217/p51@LBG40023971/abs1/z19
@key 20001217/p23@LBG40023949/abs2/satz1 -/
def meldungUebertretung (inbetriebnahme : Datum) (meldung : Option Datum) (heute : Datum) : Wertung :=
  if Datum.lt inbetriebnahme stichtag2021 then .offen
  else match rechtzeitigMitOderOhneVerschiebung (inbetriebnahme.plusTage 28) (meldung.getD heute), meldung with
    | .ja, _ => .nein
    | .nein, _ => .ja
    | .offen, _ => .offen

/-- Auf welche Überprüfungspflicht sich das Versäumnis bezieht. -/
inductive Pflichtgrundlage where
  /-- § 26 Abs 1: erstmalige Überprüfung eines Einzelraumheizgeräts. -/
  | einzelraum
  /-- § 27 Abs 1: einfache Überprüfung. -/
  | einfach
  /-- § 28 Abs 5: umfassende Überprüfung über 400 kW oder eines Blockheizkraftwerks. -/
  | umfassendUeber400OderBhkw
  /-- § 28 Abs 1 Z 1 lit a: bis 400 kW mit nicht standardisierten biogenen Brennstoffen. -/
  | umfassendNichtStandard
  deriving DecidableEq, Repr

/-- § 51 Abs 1 Z 20: Trifft die Ziffer das Nichtveranlassen dieser Überprüfung? Bei nicht standardisierten Brennstoffen bis 400 kW
`offen`, weil Z 20 § 28 Abs 1 nicht nennt. `veranlasst`: die Überprüfung wurde überhaupt veranlasst; `verspaetet`: erst nach Ablauf der
Frist. Verspätet veranlasst ist `offen`: Z 20 sagt nur ‚nicht veranlasst‘, Z 30 dagegen ‚nicht oder nicht rechtzeitig‘.
@key 20001217/p51@LBG40023971/abs1/z20
@key 20001217/p28@LBG40023954/abs5 -/
def pruefungUebertretung (p : Pflichtgrundlage) (veranlasst verspaetet : Bool) (versaeumtAm : Datum) : Wertung :=
  if veranlasst && !verspaetet then .nein
  else if veranlasst then .offen
  else if Datum.lt versaeumtAm stichtag2021 then .offen
  else match p with
    | .umfassendNichtStandard => .offen
    | _ => .ja

/-- § 51 Abs 1 Z 27: ein nach § 32 Abs 1 oder 2 aufgezeigter Mangel (nicht Mängel nach § 47 an mittelgroßen Anlagen, die Z 36 nennt). `frist = none`: es wurde keine Frist gesetzt; `saniertAm = none`:
nicht saniert. `frist` ist die erste Frist (§ 32 Abs 1 oder 2), `spaetereFrist` eine Nachfrist (Abs 4 Z 2) oder
Bescheidfrist (Abs 5a); wer nach der ersten, aber innerhalb der späteren saniert, bekommt `offen`. Ohne gesetzte erste Frist `offen`: Der Wortlaut ‚nicht oder nicht innerhalb der festgesetzten Frist saniert‘ sagt nicht, wann dann nicht saniert ist.
@key 20001217/p51@LBG40023971/abs1/z27 -/
def mangelUebertretung (frist spaetereFrist : Option Datum) (saniertAm : Option Datum) (heute : Datum) : Wertung :=
  match frist with
  | none => .offen
  | some f =>
    if Datum.lt f stichtag2021 then .offen
    else match rechtzeitigMitOderOhneVerschiebung f (saniertAm.getD heute) with
      | .ja => .nein
      | .offen => .offen
      | .nein => match spaetereFrist with
        | none => .ja
        | some g => if rechtzeitigMitOderOhneVerschiebung g (saniertAm.getD heute) = .nein then .ja else .offen

/-- § 51 Abs 1 Z 30: Klimaanlage oder Wärmepumpe über 12 kW (`leistungW` in Watt); `rechtzeitigVeranlasst` nach § 35 Abs 1.
@key 20001217/p51@LBG40023971/abs1/z30 -/
def klimaUebertretung (leistungW : Nat) (rechtzeitigVeranlasst : Bool) (versaeumtAm : Datum) : Wertung :=
  if Datum.lt versaeumtAm stichtag2021 then .offen
  else if 12000 < leistungW && !rechtzeitigVeranlasst then .ja
  else .nein

/-- § 35 Abs 1: Die Überprüfungspflicht beginnt bei 12 000 W (eingeschlossen).
@key 20001217/p35@LBG40023960/abs1/satz1 -/
def klimaPflichtig (leistungW : Nat) : Bool := decide (12000 ≤ leistungW)

/-- § 35 Abs 1 Satz 2: die wiederkehrende Überprüfung einer Klimaanlage oder Wärmepumpe von drei Monaten vor bis einem Monat
nach dem Zeitpunkt. Dasselbe Fenster wie bei der Feuerung.
@key 20001217/p35@LBG40023960/abs1/satz2 -/
def klimaImFenster (zeitpunkt tag : Datum) : Wertung := AustrianLawLean.BgldHKG.Ueberpruefung.einfachImFenster zeitpunkt tag

/-- Ergebnis zum Strafrahmen. -/
inductive Strafrahmen where
  /-- Geldstrafe bis zum genannten Betrag in Cent. -/
  | bis (cent : Nat)
  /-- Keine Strafe nach den modellierten Ziffern. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 51 Abs 2: Der Versuch ist strafbar; die Höchststrafe ist auch für ihn 7 200 Euro. `versuchLiegtVor`: die Tat ist nicht vollendet, aber versucht.
@key 20001217/p51@LBG40023971/abs2 -/
def strafrahmenCent (uebertretung : Wertung) (versuchLiegtVor : Bool) : Strafrahmen :=
  match uebertretung with
  | .ja => .bis hoechststrafeCent
  | .nein => if versuchLiegtVor then .bis hoechststrafeCent else .keine
  | .offen => .offen

/-! ## Sätze -/

/-- Inbetriebnahme am 8. März 2027: vier Wochen später ist der 5. April. Meldung an diesem Tag rechtzeitig, am 6. April nicht. -/
theorem melden_grenze :
    meldungUebertretung ⟨2027, 3, 8⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 5, 1⟩ = .nein ∧
    meldungUebertretung ⟨2027, 3, 8⟩ (some ⟨2027, 4, 6⟩) ⟨2027, 5, 1⟩ = .ja ∧
    meldungUebertretung ⟨2027, 3, 8⟩ none ⟨2027, 4, 5⟩ = .nein ∧
    meldungUebertretung ⟨2027, 3, 8⟩ none ⟨2027, 4, 6⟩ = .ja ∧
    meldungUebertretung ⟨2021, 9, 28⟩ none ⟨2027, 1, 1⟩ = .offen := by
  decide +kernel

theorem bgldhkg_pruefung_faelle :
    pruefungUebertretung .einfach false false ⟨2027, 1, 1⟩ = .ja ∧
    pruefungUebertretung .einzelraum false false ⟨2027, 1, 1⟩ = .ja ∧
    pruefungUebertretung .umfassendUeber400OderBhkw false false ⟨2027, 1, 1⟩ = .ja ∧
    pruefungUebertretung .umfassendNichtStandard false false ⟨2027, 1, 1⟩ = .offen ∧
    pruefungUebertretung .einfach true false ⟨2027, 1, 1⟩ = .nein ∧
    pruefungUebertretung .einfach true true ⟨2027, 1, 1⟩ = .offen ∧
    pruefungUebertretung .einfach false false ⟨2021, 9, 28⟩ = .offen := by
  decide

/-- Frist 1. März 2027 (Montag): am selben Tag saniert keine Übertretung, am 2. März schon; ohne Frist offen. -/
theorem mangel_grenze :
    mangelUebertretung (some ⟨2027, 3, 1⟩) none (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ = .nein ∧
    mangelUebertretung (some ⟨2027, 3, 1⟩) none (some ⟨2027, 3, 2⟩) ⟨2027, 6, 1⟩ = .ja ∧
    mangelUebertretung (some ⟨2027, 3, 1⟩) none none ⟨2027, 3, 1⟩ = .nein ∧
    mangelUebertretung (some ⟨2027, 3, 1⟩) none none ⟨2027, 3, 2⟩ = .ja ∧
    mangelUebertretung none none none ⟨2027, 3, 2⟩ = .offen ∧
    mangelUebertretung none none (some ⟨2029, 1, 1⟩) ⟨2029, 1, 2⟩ = .offen ∧
    mangelUebertretung (some ⟨2021, 9, 28⟩) none none ⟨2027, 1, 1⟩ = .offen ∧
    mangelUebertretung (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 29⟩) (some ⟨2027, 3, 22⟩) ⟨2027, 6, 1⟩ = .offen ∧
    mangelUebertretung (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 29⟩) (some ⟨2027, 4, 6⟩) ⟨2027, 6, 1⟩ = .ja := by
  decide +kernel

/-- Genau 12 000 W: pflichtig, aber von Z 30 nicht erfasst. -/
theorem zwoelf_kw_ohne_strafe :
    klimaPflichtig 12000 = true ∧ klimaUebertretung 12000 false ⟨2027, 1, 1⟩ = .nein ∧
    klimaUebertretung 12001 false ⟨2027, 1, 1⟩ = .ja ∧ klimaPflichtig 11999 = false := by
  decide

/-- Zeitpunkt 15. Juni 2027: drei Monate davor und ein Monat danach gehören dazu. -/
theorem klima_fenster :
    klimaImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧ klimaImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 16⟩ = .nein := by
  decide +kernel

example : klimaUebertretung 20000 true ⟨2027, 1, 1⟩ = .nein ∧ klimaUebertretung 20000 false ⟨2021, 9, 28⟩ = .offen := by decide

/-- Jede Geldstrafe, die das Modell angibt, ist der Höchstbetrag von 7 200 Euro. -/
theorem bgldhkg_strafrahmen_hoechstens (u : Wertung) (v : Bool) (n : Nat) (h : strafrahmenCent u v = .bis n) : n = hoechststrafeCent := by
  cases u <;> cases v <;> simp [strafrahmenCent] at h <;> omega

example : (720000 : Nat) = hoechststrafeCent := bgldhkg_strafrahmen_hoechstens .ja false 720000 (by decide)

theorem bgldhkg_strafrahmen_faelle :
    strafrahmenCent .ja false = .bis 720000 ∧ strafrahmenCent .nein true = .bis 720000 ∧ strafrahmenCent .nein false = .keine ∧
    strafrahmenCent .offen true = .offen := by
  decide

end AustrianLawLean.BgldHKG.Strafen
