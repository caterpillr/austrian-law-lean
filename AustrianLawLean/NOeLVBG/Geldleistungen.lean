import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landes-Vertragsbedienstetengesetz (NÖ LVBG): Geldleistungen, Auszahlung, Sonderzahlung, Vorschüsse

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer `20000667`,
§ 25 (`LNO40084198`), § 26 (`LNO40058388`), § 28 (`LNO40029062`), § 38 (`LNO40006136`). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 25 Abs 1:** „Der Anspruch auf Geldleistungen beginnt mit dem Tag des Dienstantrittes.“
* **§ 25 Abs 3:** „Wenn jedoch den Dienstgeber ein Verschulden an dem vorzeitigen Austritt des Vertragsbediensteten trifft, behält dieser
  seine vertragsmäßigen Ansprüche auf Geldleistungen für den Zeitraum, der bis zur Beendigung des Dienstverhältnisses durch Ablauf der
  bestimmten Vertragszeit, längstens jedoch bis zum Ablauf der jeweils zutreffenden Kündigungsfrist gemäß § 62 Abs. 1 hätte verstreichen
  müssen“, unter Einrechnung des Ersparten oder Erworbenen; „Für die ersten drei Monate dieses Zeitraumes hat die Einrechnung zu
  unterbleiben.“
* **§ 25 Abs 4:** „Der Anspruch auf pauschalierte Mehrdienstleistungsentschädigung“ „ruht bei einer ununterbrochenen Dienstverhinderung
  durch Krankheit oder einen Urlaub zur Wiederherstellung oder Erhaltung der Gesundheit von dem Zeitpunkt, der vier Wochen nach dem
  Eintreten der Dienstverhinderung beginnt, bis zum Wiederantritt des Dienstes.“ „Eine neuerliche Dienstverhinderung aus einem dieser
  Gründe innerhalb von vier Wochen nach Wiederantritt des Dienstes gilt als Fortsetzung der früheren Dienstverhinderung. Bei der
  Dienstverhinderung infolge eines Dienstunfalles gilt § 40 sinngemäß.“
* **§ 25 Abs 6:** „Bei unmittelbar auf Grund dieses Gesetzes gebührenden stundenweisen Geldleistungen sind bei deren Berechnung je Stunde
  0,577 % der Geldleistung zugrunde zu legen.“ „so entfällt auf jeden Kalendertag ein Dreißigstel der Geldleistung.“
* **§ 26 Abs 1:** Das Monatsentgelt und die dort genannten Zulagen sind „am 15. jeden Monates oder, wenn dieser Tag kein Arbeitstag ist,
  am vorhergehenden Arbeitstag für den laufenden Kalendermonat, spätestens aber am Ende des Dienstverhältnisses auszuzahlen“.
* **§ 26 Abs 2:** „Die für das erste Kalendervierteljahr gebührende Sonderzahlung ist am 15. März, die für das zweite Kalendervierteljahr
  gebührende Sonderzahlung am 15. Juni, die für das dritte Kalendervierteljahr gebührende Sonderzahlung am 15. September und die für das
  vierte Kalendervierteljahr gebührende Sonderzahlung am 15. November auszuzahlen. Sind diese Tage keine Arbeitstage, so ist die
  Sonderzahlung am vorhergehenden Arbeitstag auszuzahlen.“
* **§ 28:** „Dem Vertragsbediensteten gebührt für jedes Kalendervierteljahr eine Sonderzahlung in der Höhe von 50 v.H. des
  Monatsentgeltes“ und der dort genannten Zulagen samt Kinderzuschuss, „die ihm für den Monat der Auszahlung zustehen; als Monat der
  Auszahlung gilt beim Ausscheiden aus dem Dienstverhältnis der Monat des Ausscheidens.“
* **§ 38 Abs 1:** „Die Vorschüsse sind durch Abzug von den monatlichen Bezügen binnen längstens zehn Jahren hereinzubringen“ und „wird
  ein noch offener Vorschußrest mit dem Ausscheiden fällig“.

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse (seit 1. Juli 2006 gilt für das Land das NÖ Landes-Bedienstetengesetz, siehe
`AustrianLawLean.NOeLVBG.Kuendigung`). **Nicht für Vertragslehrpersonen** an den Privatschulen des Landes: § 69 Abs 2 nimmt für sie § 28 (Sonderzahlung) und den Anspruch auf Mehrdienstleistungsentschädigung nach § 36 Abs 1 aus (die Funktionen zu § 25 Abs 4 und § 28 setzen voraus, dass sie nicht darunter fallen). Das Modell prüft nicht,
ob das Gesetz auf eine Person anwendbar ist; Sonderverträge (§ 3) können abweichen.

## Geltungsbeginn

Fassungen laut RIS (Abruf 28. 12. 2026): § 25 seit 6. 1. 2026, § 26 seit 17. 8. 2021, § 28 seit 30. 1. 2018, § 38 seit 1. 1. 2015.
Verglichen mit der Fassung zum 1. 1. 2015: § 26 Abs 1 und 2 und § 28 nennen seither den Kinderzuschuss statt der Kinderzulage, die Tage
sind gleich; § 25 Abs 3 ist gleich. Neu ab 6. 1. 2026 (am 5. 1. 2026 noch nicht): der Stundensatz von 0,577 % (§ 25 Abs 6,
`jeStunde` sagt davor `none`) und in Abs 4 der Urlaub zur Erhaltung der Gesundheit (vorher nur zur Wiederherstellung).

## Lesarten

* **Arbeitstag:** Das Modell nimmt Samstag, Sonntag und die gesetzlichen Feiertage des Kalenders als keine Arbeitstage. Der Karfreitag
  ist seit 2019 kein gesetzlicher Feiertag (`Fristende.Regel.art5` ohne Karfreitag). Dienstfreie Tage des Landes (etwa der 24. Dezember
  oder der Leopolditag am 15. November) sind nicht berücksichtigt; der 15. November ist der Landesfeiertag, ob er ‚kein Arbeitstag‘ ist, sagt das
  Gesetz nicht. Ein Aufrufer mit anderem Arbeitstagsbegriff rechnet mit anderem Kalender.
* **„Vier Wochen nach dem Eintreten“:** Das Ruhen beginnt am 29. Tag (Eintritt plus 28 Tage). Bei der Fortsetzung zählt der Beginn der
  früheren Verhinderung; eine neuerliche Verhinderung bis zum 28. Tag nach dem Wiederantritt ist Fortsetzung.
* **§ 25 Abs 3:** Der Zeitraum wird in vollen Monaten gerechnet (Eingaben), die Einrechnung je Monat, nie über den Monatsbezug hinaus.
* **Vorschuss:** „Binnen längstens zehn Jahren“ heißt höchstens 120 Monatsraten.

## Rechtsprechung

Abgefragt am 28. 12. 2026 in den Entscheidungstexten (Justiz und Vwgh) mit ‚NÖ LVBG‘ (Justiz 28, Vwgh 1 Treffer) und mit ‚LVBG UND
Niederösterreich‘ samt Stichwort (Vorrückung 0, Sonderurlaub 1 je Gericht, befristet 1, Sonderzahlung 1 Justiz).

* **OGH 23. 9. 2025, 9 ObA 28/25w** (ECLI:AT:OGH0002:2025:009OBA00028.25W.0923.000): Die Ansprüche nach § 25 Abs 3 zweiter und dritter
  Satz stehen auch nach einer unberechtigten Entlassung offen, wenn sie gegen Entschädigung anerkannt wurde (§ 60 Abs 5); siehe
  `NOeLVBG.Beendigung.entschaedigungAusgeschlossen`. `anspruch` rechnet die Höhe.

## Befunde

* Die Sonderzahlung des vierten Vierteljahres ist am 15. November fällig, nicht im Dezember; sie bemisst sich nach dem Novemberbezug.
* Von einem Arbeitgeberverschulden beim Austritt bleiben die ersten drei Monate des Zeitraums ohne jede Einrechnung.

## Nicht modelliert

* § 25 Abs 2 (Wirksamwerden von Änderungen), Abs 5 (15 Kalendertage bei Verhinderung nach § 40 Abs 7), § 25 Abs 4 Satz 4 (Dienstunfall:
  § 40 gilt sinngemäß; die Funktion gibt dort `none`).
* § 26 Abs 2 Satz 3 (Sonderzahlung beim Ausscheiden vor Quartalsende: binnen eines Monats), Abs 3 bis 5 (Entschädigungen, Konto,
  Überweisung ins Ausland, Aufschub).
* § 28 Satz 2 (anteilige Sonderzahlung bei nicht durchgehendem Bezug: das Gesetz nennt keine Rechenregel).
* Die Höhe der Zulagen; § 38 Abs 1 Sicherstellungen, Abs 2 (Geldaushilfe, Ermessen).
-/

-- Modultabelle: §§ 25, 26, 28, 38 NÖ LVBG (Anfall und Ruhen, Auszahlungstage, Sonderzahlung, Vorschuss) | `auszahlung_nie_nach_15`, `austritt_mindestens_drei_monate`

namespace AustrianLawLean.NOeLVBG.Geldleistungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die hier modellierten Fassungen gelten ab diesem Tag (siehe Geltungsbeginn). -/
def seit2015 : Datum := ⟨2015, 1, 1⟩

/-! ## Auszahlung (§ 26) -/

/-- Der Tag, an dem eine am `tag` fällige Leistung auszuzahlen ist: der Tag selbst, wenn er Arbeitstag ist, sonst der vorhergehende. -/
def arbeitstagBis (k : Fristende.Fristkalender) (tag : Datum) : AustrianLawLean.AVG.Fristen.Tag :=
  Fristende.rueckVerschiebeP (Fristende.Regel.art5.frei k false) AustrianLawLean.AVG.Fristen.maxVerschiebung tag.toTag

/-- § 26 Abs 1: Auszahlungstag des Monatsentgelts: der 15. oder der vorhergehende Arbeitstag, spätestens aber der letzte Tag des
Dienstverhältnisses (`dienstende`). `none` vor dem Geltungsbeginn und für Monate, die erst nach dem Dienstende beginnen. -/
def monatsentgeltTag (k : Fristende.Fristkalender) (jahr monat : Nat) (dienstende : Option Datum) :
    Option AustrianLawLean.AVG.Fristen.Tag :=
  if Datum.lt ⟨jahr, monat, 15⟩ seit2015 then none
  else
    let t := arbeitstagBis k ⟨jahr, monat, 15⟩
    match dienstende with
    | none => some t
    | some e => if Datum.lt e ⟨jahr, monat, 1⟩ then none else some (min e.toTag t)

/-- § 26 Abs 2: Monat, an dessen 15. die Sonderzahlung eines Vierteljahres auszuzahlen ist; `none` ohne das Vierteljahr 1 bis 4. -/
def sonderzahlungsMonat : Nat → Option Nat
  | 1 => some 3
  | 2 => some 6
  | 3 => some 9
  | 4 => some 11
  | _ => none

/-- § 26 Abs 2: Auszahlungstag der Sonderzahlung eines Vierteljahres. -/
def sonderzahlungTag (k : Fristende.Fristkalender) (jahr vierteljahr : Nat) : Option AustrianLawLean.AVG.Fristen.Tag :=
  (sonderzahlungsMonat vierteljahr).bind (fun m =>
    if Datum.lt ⟨jahr, m, 15⟩ seit2015 then none else some (arbeitstagBis k ⟨jahr, m, 15⟩))

/-- Ein Auszahlungstag liegt nie nach dem 15. des Monats. -/
theorem auszahlung_nie_nach_15 (k : Fristende.Fristkalender) (tag : Datum) : arbeitstagBis k tag ≤ tag.toTag := by
  unfold arbeitstagBis
  have h : ∀ (fr : AustrianLawLean.AVG.Fristen.Tag → Bool) (n t : Nat), Fristende.rueckVerschiebeP fr n t ≤ t := by
    intro fr n
    induction n with
    | zero => intro t; simp [Fristende.rueckVerschiebeP]
    | succ n ih =>
      intro t
      simp only [Fristende.rueckVerschiebeP]
      split
      · exact Nat.le_trans (ih _) (Nat.sub_le _ _)
      · exact Nat.le_refl _
  exact h _ _ _

-- 15. Mai 2027 ist ein Samstag: Zahlung am Freitag, dem 14.
example : monatsentgeltTag Fristende.argKalender 2027 5 none = some (Datum.toTag ⟨2027, 5, 14⟩) := by decide +kernel
-- 15. August 2027 ist ein Sonntag (und Feiertag): Freitag, der 13.
example : monatsentgeltTag Fristende.argKalender 2027 8 none = some (Datum.toTag ⟨2027, 8, 13⟩) := by decide +kernel
example : monatsentgeltTag Fristende.argKalender 2027 6 (some ⟨2027, 6, 7⟩) = some (Datum.toTag ⟨2027, 6, 7⟩) := by decide +kernel
example : monatsentgeltTag Fristende.argKalender 2027 7 (some ⟨2027, 6, 7⟩) = none := by decide +kernel
example : monatsentgeltTag Fristende.argKalender 2014 12 none = none := by decide
example : sonderzahlungTag Fristende.argKalender 2027 4 = some (Datum.toTag ⟨2027, 11, 15⟩) := by decide +kernel
example : sonderzahlungTag Fristende.argKalender 2027 1 = some (Datum.toTag ⟨2027, 3, 15⟩) := by decide +kernel
example : sonderzahlungTag Fristende.argKalender 2027 5 = none := by decide
example : arbeitstagBis Fristende.argKalender ⟨2027, 5, 15⟩ ≤ Datum.toTag ⟨2027, 5, 15⟩ := auszahlung_nie_nach_15 _ _

/-! ## Sonderzahlung (§ 28) -/

/-- § 28: Monat, nach dessen Bezügen sich die Sonderzahlung eines Vierteljahres bemisst: der Auszahlungsmonat, beim Ausscheiden
(`ausscheidensMonat`) der Monat des Ausscheidens. -/
def bemessungsMonat (vierteljahr : Nat) (ausscheidensMonat : Option Nat) : Option Nat :=
  match ausscheidensMonat with
  | some m => if (sonderzahlungsMonat vierteljahr).isSome then some m else none
  | none => sonderzahlungsMonat vierteljahr

/-- § 28: Sonderzahlung bei durchgehend vollem Bezug: 50 vH der Bemessung, in halben Cent ohne Rundungsvorschrift, daher als
Bruch. -/
def sonderzahlung (bemessung : Nat) : Rat := (bemessung : Rat) / 2

example : bemessungsMonat 4 none = some 11 := rfl
example : bemessungsMonat 2 (some 5) = some 5 := rfl
example : bemessungsMonat 0 (some 5) = none := rfl
example : sonderzahlung 200001 = 200001 / 2 := rfl

/-! ## Stunden und Teilmonate (§ 25 Abs 6) -/

/-- § 25 Abs 6: Betrag je Stunde, 0,577 vH der (monatlichen) Geldleistung in Cent, ungerundet. `none` vor dem 6. 1. 2026 (die Fassung davor
nennt den Satz nicht). -/
def jeStunde (stichtag : Datum) (leistung : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2026, 1, 6⟩ then none else some ((leistung : Rat) * (577 / 100000))

/-- § 25 Abs 6: Betrag für `tage` Kalendertage eines Monats: ein Dreißigstel je Tag. -/
def teilmonat (leistung tage : Nat) : Rat := (leistung : Rat) * tage / 30

example : jeStunde ⟨2026, 1, 6⟩ 100000 = some 577 := by decide +kernel
example : jeStunde ⟨2026, 1, 5⟩ 100000 = none := by decide
example : teilmonat 300000 10 = 100000 := by decide +kernel

/-! ## Ruhen der pauschalierten Mehrdienstleistungsentschädigung (§ 25 Abs 4) -/

/-- § 25 Abs 4: eine Dienstverhinderung durch Krankheit oder Kuraufenthalt; Tage als Tageszahlen (`Datum.toTag`). -/
structure Verhinderung where
  /-- Erster Tag der Verhinderung. -/
  eintritt : Nat
  /-- Tag des Wiederantritts des Dienstes. -/
  wiederantritt : Nat
  /-- Beruht die Verhinderung auf einem Dienstunfall (§ 40 sinngemäß)? -/
  dienstunfall : Bool
  /-- Ist es ein Urlaub nur zur Erhaltung (nicht zur Wiederherstellung) der Gesundheit? Erst seit 6. 1. 2026 genannt. -/
  nurErhaltung : Bool

/-- § 25 Abs 4: Beginn, von dem die vier Wochen laufen: beginnt die neue Verhinderung bis zum 28. Tag nach dem Wiederantritt nach der
früheren, ist sie deren Fortsetzung. -/
def wirksamerEintritt (frueher : Option Verhinderung) (neu : Verhinderung) : Nat :=
  match frueher with
  | some f => if neu.eintritt ≤ f.wiederantritt + 28 then f.eintritt else neu.eintritt
  | none => neu.eintritt

/-- § 25 Abs 4: Ruht die pauschalierte Mehrdienstleistungsentschädigung am `tag`? `none` bei einem Dienstunfall (§ 40 gilt sinngemäß,
hier nicht modelliert). -/
def ruht (frueher : Option Verhinderung) (v : Verhinderung) (tag : Nat) : Option Bool :=
  if v.dienstunfall then none
  else if v.nurErhaltung && decide (tag < Datum.toTag ⟨2026, 1, 6⟩) then some false
  else some (decide (v.eintritt ≤ tag) && decide (wirksamerEintritt frueher v + 28 ≤ tag) && decide (tag < v.wiederantritt))

example : ruht none ⟨1000, 1100, false, false⟩ 1027 = some false := rfl
example : ruht none ⟨1000, 1100, false, false⟩ 1028 = some true := rfl
example : ruht none ⟨1000, 1100, false, false⟩ 1100 = some false := rfl
example : ruht (some ⟨900, 972, false, false⟩) ⟨1000, 1100, false, false⟩ 1000 = some true := rfl
example : ruht (some ⟨900, 971, false, false⟩) ⟨1000, 1100, false, false⟩ 1000 = some false := rfl
example : ruht none ⟨1000, 1100, true, false⟩ 1050 = none := rfl
example : ruht none ⟨1000, 1100, false, true⟩ 1050 = some false := by decide +kernel

/-! ## Austritt mit Verschulden des Dienstgebers (§ 25 Abs 3) -/

/-- § 25 Abs 3: Länge des Zeitraums in Monaten: bis zum Ablauf der Befristung (`restBefristung`, `none` bei unbefristetem
Verhältnis), längstens die Kündigungsfrist nach § 62 Abs 1. -/
def zeitraum (restBefristung : Option Nat) (kuendigungsfrist : Nat) : Nat :=
  match restBefristung with
  | some r => min r kuendigungsfrist
  | none => kuendigungsfrist

/-- § 25 Abs 3: Ansprüche in Cent für die Monate ab `index` des Zeitraums (0 = erster Monat); `ersparnis` ist das in einem Monat
Ersparte, Erworbene oder absichtlich Versäumte. -/
def anspruch (monatsbezug : Nat) (ersparnis : Nat → Nat) : Nat → Nat → Nat
  | _, 0 => 0
  | index, n + 1 =>
      (if index < 3 then monatsbezug else monatsbezug - ersparnis index) + anspruch monatsbezug ersparnis (index + 1) n

/-- § 25 Abs 3 letzter Satz: Bei höchstens drei Monaten Zeitraum wird nichts angerechnet: Der Anspruch ist der volle Bezug. -/
theorem austritt_mindestens_drei_monate (b : Nat) (e : Nat → Nat) (n : Nat) (h : n ≤ 3) : anspruch b e 0 n = n * b := by
  match n, h with
  | 0, _ => simp [anspruch]
  | 1, _ => simp [anspruch]
  | 2, _ => simp [anspruch]; omega
  | 3, _ => simp [anspruch]; omega
  | n + 4, h => omega

example : zeitraum none 4 = 4 := rfl
example : zeitraum (some 2) 4 = 2 := rfl
example : anspruch 300000 (fun _ => 300000) 0 4 = 900000 := by decide
example : anspruch 300000 (fun _ => 100000) 0 5 = 1300000 := by decide
example : anspruch 300000 (fun _ => 500000) 0 4 = 900000 := by decide
example : anspruch 300000 (fun _ => 300000) 0 3 = 3 * 300000 := austritt_mindestens_drei_monate _ _ _ (by decide)

/-! ## Vorschüsse (§ 38 Abs 1) -/

/-- § 38 Abs 1: Ist ein Ratenplan mit `monate` Raten binnen der Frist von zehn Jahren? -/
def planZulaessig (monate : Nat) : Bool := decide (monate ≤ 120)

/-- § 38 Abs 1: kleinste gleich hohe Monatsrate in Cent, mit der der Vorschuss binnen zehn Jahren hereingebracht wird (aufgerundet). -/
def mindestrate (vorschuss : Nat) : Nat := (vorschuss + 119) / 120

/-- § 38 Abs 1: Rest, der mit dem Ausscheiden fällig wird. -/
def faelligBeimAusscheiden (vorschuss abgezogen : Nat) : Nat := vorschuss - abgezogen

/-- Mit 120 Mindestraten ist der Vorschuss hereingebracht, und eine um einen Cent kleinere Rate reicht nicht. -/
theorem mindestrate_scharf (v : Nat) (h : 0 < v) : v ≤ 120 * mindestrate v ∧ 120 * (mindestrate v - 1) < v := by
  unfold mindestrate
  omega

example : mindestrate 120000 = 1000 := rfl
example : mindestrate 120001 = 1001 := rfl
example : planZulaessig 120 = true ∧ planZulaessig 121 = false := ⟨rfl, rfl⟩
example : faelligBeimAusscheiden 100000 40000 = 60000 := rfl
example : 120001 ≤ 120 * mindestrate 120001 ∧ 120 * (mindestrate 120001 - 1) < 120001 := mindestrate_scharf _ (by decide)

end AustrianLawLean.NOeLVBG.Geldleistungen
