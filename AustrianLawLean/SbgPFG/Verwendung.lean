import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SbgPFG.Foerderung

/-!
# Salzburger Parteienförderungsgesetz: Sockel bei Doppelmitgliedschaft, Wertsicherung, Wahljahr, Spenden, Wahlwerbungsbeitrag (§§ 4 bis 7, 12, 14)

Fassung: RIS, Landesrecht Salzburg, Salzburger Parteienförderungsgesetz (Gesetzesnummer `10000389`), konsolidierte Fassung vom
25. Dezember 2026. Dokumentnummern: § 4 (`LSB40030175`, bis 31. Dezember 2026; ab 1. Jänner 2027 `LSB40030177`), § 5 (`LSB40027340`),
§ 6 (`LSB40017480`), § 7 (`LSB40014325`), § 12 (`LSB12004780`), § 13 (`LSB12004781`), § 14 (`LSB40014328`), § 16 (`LSB40032182`, seit 23. Dezember 2026).

LGBl. Nr. 141/2026 (22. Dezember 2026) fügt § 16 Abs 11 an (§ 4 Abs 4 und § 10 Abs 2 zweiter Satz für 2027 und 2028 nicht
anzuwenden); das ist in der gelesenen Fassung `LSB40032182` enthalten und in `wertsicherungAnwendbar` berücksichtigt.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 4 Abs 2a (Auszug):** „hat auf Grund dessen nur jene politische Partei Anspruch auf den Sockelbetrag, der es am längsten angehört.“
* **§ 4 Abs 4 (Auszug, Fassung `LSB40030177`):** „Die Indexsteigerungen sind jeweils auf eine Dezimalstelle genau der Berechnung
  zugrunde zu legen. Der errechnete Betrag ist auf den nächsten ganzen 10 Cent-Betrag zu runden; dabei sind Beträge ab
  einschließlich 5 Cent aufzurunden und Beträge unter 5 Cent abzurunden.“
* **§ 4 Abs 5 (Auszug):** „Im Jahr der Landtagswahl ist für die Berechnung der Vierteljahresraten, die vor dem Wahltag fällig werden
  (§ 3 Abs 3), der bisherige Mandatsstand im Landtag, für die Berechnung der übrigen Vierteljahresraten der sich aus der Landtagswahl
  ergebende Mandatsstand zugrunde zu legen.“
* **§ 5 Abs 2:** „Im Antrag auf Parteienförderung kann auch ein Jahresbetrag begehrt werden, der geringer ist als seine nach § 4
  gebührende Höhe.“
* **§ 6 Abs 1 (Auszug):** „Spenden (§ 2 Z 5 PartG), deren Gesamtbetrag in einem Kalenderjahr (Rechenschaftsjahr) zwischen 500 und
  3.500 € liegt, sind von der Landtagspartei unter Angabe der Namen und Anschriften der Spender sowie der gespendeten Beträge in eine
  Liste (Spendenliste) aufzunehmen“
* **§ 6 Abs 5 (Auszug):** „Im Wiederholungsfall während einer Gesetzgebungsperiode des Landtages vermindert sich die
  Parteienförderung nach dem 1. Abschnitt um das Dreifache der jeweiligen Beträge.“
* **§ 7 Abs 2 (Auszug):** „dass die Landtagspartei in den letzten sechs Monaten vor der nächsten Landtagswahl nicht mehr als ein
  Drittel der gesamten Parteienförderungsmittel nach dem 1. Abschnitt, die im Landesvoranschlag für das der Landtagswahl
  vorausgehende Jahr vorgesehen sind, für die Wahlwerbung ausgibt.“
* **§ 12 Abs 1 (Auszug):** „zwar kein Mandat, jedoch zumindest 1 v. H. der abgegebenen Wählerstimmen als Parteisumme im Land erreicht
  haben“
* **§ 14 (Auszug):** „Übersteigt dieser Betrag die Höhe der nachgewiesenen Wahlwerbungskosten, so ist der Beitrag lediglich in der zur
  Deckung letzterer erforderlichen Höhe festzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 5 Abs 2 seit 11. Juli 2023 (§ 16 Abs 8; davor `LSB12004773` ohne diesen Absatz). § 4 Abs 2a seit 1. Jänner 2017 (§ 16 Abs 5); § 6 auf Spenden nach dem 1. Jänner 2013 (§ 16 Abs 2). § 4 Abs 4 ist nach § 16 Abs 7 ab
2019 bis zum Ende der 16. Gesetzgebungsperiode, nach Abs 10 für 2026 und nach Abs 11 für 2027 und 2028 nicht anzuwenden. Die
Wertsicherung für Jahre vor 2019 und die früheren Fassungen der §§ 4 (Mandatsbasis statt Mitglieder bis zur 16. Gesetzgebungsperiode)
und 6 Abs 4 rechnet das Modell nicht; § 12 und § 14 gelten seit 1991 bzw. 2013.

**Lesarten und Annahmen:**
* § 4 Abs 2a: Haben mehrere der Parteien, denen das Mitglied angehört, einen Wahlvorschlag eingebracht, oder sind zwei gleich lang
  Mitglied, so ist die Partei nicht bestimmt (`none`).
* § 4 Abs 4: Die Indexwerte sind Eingaben in Zehntelpunkten; die Steigerung wird kaufmännisch auf eine Dezimalstelle in Prozent
  gerundet (die Rundung der Prozentzahl ist nicht geregelt). Ein sinkender Index gibt keine „Indexsteigerung“: das Modell lässt
  diesen Fall offen. Das Ende der 16. Gesetzgebungsperiode liegt im Jahr 2023; ob 2023 die Wertsicherung gilt, ist offen.
* § 6 Abs 1: „zwischen 500 und 3.500 €“: an den beiden Grenzbeträgen selbst ist die Zugehörigkeit offen. Die Zusammenrechnung von
  Landes- und Bezirksspenden und die getrennte Zählung der Ortsorganisation trifft der Aufrufer (ein Jahresbetrag je Zählkreis).
* § 14: Stimmenzahlen und Summe der Steigerungsbeträge sind Eingaben; die Rundung auf 10 Cent ist kaufmännisch.

## Rechtsprechung

Abfrage vom 25. Dezember 2026 (RIS, VfGH, VwGH, LVwG; ‚Parteienförderung Wahlwerbung‘, ‚Parteienförderungsgesetz Rückzahlung‘,
‚Fraktionsförderung Klubförderung Parteienförderung‘): zu den hier modellierten Bestimmungen nichts gefunden. Die in
`SbgPFG/Foerderung.lean` genannten Entscheidungen betreffen § 4 Abs 3.

## Befunde

* **§ 4 Abs 5 verweist für den Wahlwerbungskostenbeitrag auf „§ 10“, der Beitrag steht in den §§ 12 bis 14:** § 10 regelt die
  Unterstützung der Fraktionen. Das Modell rechnet den Beitrag nach §§ 12 bis 14.
* **Der Wahlwerbungskostenbeitrag übersteigt nie die nachgewiesenen Kosten (`sbgBeitrag_nie_ueber_kosten`).**
* **Zwischen 500 und 3 500 Euro ist die Spende auf die Liste zu setzen, an den Grenzbeträgen ist es offen (`sbgSpendenliste_grenzen`).**

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 12, 14 Salzburger Parteienförderungsgesetz: Doppelmitgliedschaft, Wertsicherung, Wahljahr, Spendenliste, Wahlwerbungsbeitrag | `sbgBeitrag_nie_ueber_kosten`, `sbgSpendenliste_grenzen`

namespace AustrianLawLean.SbgPFG.Verwendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 4 Abs 2a: Sockel bei Mitgliedschaft in mehreren Parteien -/

/-- Eine Partei, der das Landtagsmitglied angehört. -/
structure Mitgliedschaft where
  /-- Kennzeichen der Partei. -/
  partei : String
  /-- Dauer der Zugehörigkeit in Tagen. -/
  dauer : Nat
  /-- Die Partei hat einen Wahlvorschlag für die letzte Landtagswahl eingebracht. -/
  wahlvorschlag : Bool

/-- § 4 Abs 2a: welche Partei hat auf Grund des Mitglieds Anspruch auf den Sockelbetrag? `none`: nicht bestimmt (keine Partei,
mehrere mit Wahlvorschlag, oder gleich lange Zugehörigkeit ohne Wahlvorschlag). -/
def sockelParteiRegel (l : List Mitgliedschaft) : Option String :=
  match l.filter (·.wahlvorschlag) with
  | [m] => some m.partei
  | _ :: _ :: _ => none
  | [] =>
    let max := l.foldl (fun a m => Nat.max a m.dauer) 0
    match l.filter (fun m => m.dauer == max) with
    | [m] => some m.partei
    | _ => none

/-- § 4 Abs 2a ab dem 1. Jänner 2017 (§ 16 Abs 5). `stichtag`: Tag, für den der Sockel beurteilt wird. -/
def sockelPartei (stichtag : Datum) (l : List Mitgliedschaft) : Option String :=
  if Datum.lt stichtag ⟨2017, 1, 1⟩ then none else sockelParteiRegel l

/-! ## § 4 Abs 4: Wertsicherung -/

/-- § 16 Abs 7, 10 und 11: ist § 4 Abs 4 für das Förderjahr anzuwenden? `none`: vor 2019 nicht gerechnet. -/
def wertsicherungAnwendbar (jahr : Nat) : Option Wertung :=
  if jahr < 2019 then none
  else if jahr ≤ 2022 then some .nein
  else if jahr = 2023 then some .offen
  else if jahr = 2026 ∨ jahr = 2027 ∨ jahr = 2028 then some .nein
  else some .ja

/-- § 4 Abs 4: Indexsteigerung in Zehntelprozent, kaufmännisch gerundet, aus dem Index im Mai des vorhergegangenen (`neu`) und
des zweitvorhergegangenen Jahres (`alt`), in Zehntelpunkten. `none`: der Index ist gesunken oder `alt` ist null. -/
def steigerungZehntelProzent (alt neu : Nat) : Option Nat :=
  if alt = 0 ∨ neu < alt then none else some ((2000 * (neu - alt) + alt) / (2 * alt))

/-- § 4 Abs 4: der wertgesicherte Betrag in Cent, auf den nächsten ganzen 10-Cent-Betrag gerundet (ab 5 Cent auf). -/
def wertgesichertCent (bisher alt neu : Nat) : Option Nat :=
  (steigerungZehntelProzent alt neu).map fun p => (bisher * (1000 + p) + 5000) / 10000 * 10

/-! ## § 4 Abs 5: Wahljahr -/

/-- §§ 6, 7 und 14 in der hier gerechneten Gestalt: seit dem 1. Jänner 2013 (§ 16 Abs 1). § 4 Abs 5 nennt § 16 nicht; die
Grenze 2013 ist für ihn eine vorsichtige Annahme. -/
def geltungsbeginn : Datum := ⟨2013, 1, 1⟩

/-- § 3 Abs 3 mit § 4 Abs 5: der Mandatsstand, der der am `faellig` fälligen Rate zugrunde liegt. -/
def mandatsstandFuerRate (wahltag faellig : Datum) (bisher neu : Nat) : Option Nat :=
  if Datum.lt wahltag geltungsbeginn then none
  else some (if Datum.lt faellig wahltag then bisher else neu)

/-- § 3 Abs 3: die vier Fälligkeitstage des Jahres. -/
def faelligkeiten (jahr : Nat) : List Datum :=
  [⟨jahr, 2, 1⟩, ⟨jahr, 5, 1⟩, ⟨jahr, 8, 1⟩, ⟨jahr, 11, 1⟩]

/-! ## § 5 Abs 2: geringerer Jahresbetrag -/

/-- § 5 Abs 2: zuerkannter Betrag, wenn die Partei `begehrt` beantragt (in Cent). -/
def zuerkanntBetrag (gebuehrt begehrt : Nat) : Nat :=
  Nat.min begehrt gebuehrt

/-- § 5 Abs 2 gilt seit dem 11. Juli 2023 (§ 16 Abs 8); davor kannte § 5 keinen geringeren Jahresbetrag (`none`). -/
def zuerkannt (stichtag : Datum) (gebuehrt begehrt : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 7, 11⟩ then none else some (zuerkanntBetrag gebuehrt begehrt)

/-- § 5 Abs 2 letzter Satz: Differenz, die für gemeinnützige oder mildtätige Zwecke zu verwenden ist. -/
def fuerZwecke (gebuehrt begehrt : Nat) : Nat :=
  gebuehrt - zuerkanntBetrag gebuehrt begehrt

/-! ## § 6: Spendenliste, Inserate, Verminderung -/

/-- § 6 Abs 1: gehört der Jahresgesamtbetrag (in Cent) der Spenden eines Spenders in die Spendenliste? `nein` unter 500 und
über 3 500 Euro, `offen` genau an den Grenzen. -/
def spendenlistePflicht (zuwendung : Datum) (betragCent : Nat) : Option Wertung :=
  if Datum.lt zuwendung geltungsbeginn then none
  else some (if betragCent = 50000 ∨ betragCent = 350000 then .offen
    else if 50000 < betragCent ∧ betragCent < 350000 then .ja else .nein)

/-- § 6 Abs 1: Übermittlung an den Landesrechnungshof bis 30. September des Folgejahres. -/
def spendenlisteFrist (rechenschaftsjahr : Nat) : Datum := ⟨rechenschaftsjahr + 1, 9, 30⟩

/-- § 6 Abs 5: um diesen Betrag (in Cent) vermindert sich die Förderung. `betrag` ist der Betrag der nicht aufgenommenen Spende
oder der Gegenleistung für das unzulässige Inserat; `wiederholung`: im Wiederholungsfall während einer Gesetzgebungsperiode. -/
def verminderungCent (zuwendung : Datum) (wiederholung : Bool) (betrag : Nat) : Option Nat :=
  if Datum.lt zuwendung geltungsbeginn then none else some (if wiederholung then 3 * betrag else 2 * betrag)

/-! ## § 7 Abs 2: Wahlwerbung aus Parteienförderung -/

/-- § 7 Abs 2: hat die Partei in den letzten sechs Monaten vor der Wahl höchstens ein Drittel der im Voranschlag des
Vorjahres vorgesehenen Parteienförderungsmittel für Wahlwerbung ausgegeben? -/
def wahlwerbungImDrittel (wahltag : Datum) (ausgabenCent voranschlagVorjahrCent : Nat) : Option Bool :=
  if Datum.lt wahltag geltungsbeginn then none else some (decide (3 * ausgabenCent ≤ voranschlagVorjahrCent))

/-! ## §§ 12 und 14: Wahlwerbungskostenbeitrag -/

/-- Eine wahlwerbende Partei bei der Landtagswahl. -/
structure Wahlwerberin where
  /-- § 12 Abs 1: die Partei ist im Landtag vertreten. -/
  imLandtag : Bool
  /-- § 12 Abs 1: Mandate aus dieser Wahl. -/
  mandate : Nat
  /-- § 12 Abs 1: Parteisumme im Land. -/
  stimmen : Nat
  /-- § 12 Abs 1: abgegebene Wählerstimmen. -/
  abgegeben : Nat

/-- § 12 Abs 1: Anspruch auf den Wahlwerbungskostenbeitrag (auf Antrag): nicht vertreten, kein Mandat, mindestens 1 %. **Annahme:** Es handelt sich um eine politische Partei. -/
def beitragsberechtigt (w : Wahlwerberin) : Bool :=
  !w.imLandtag && w.mandate == 0 && decide (w.abgegeben ≤ 100 * w.stimmen)

/-- § 13 Abs 2: ist der Antrag (bei sonstigem Anspruchsverlust binnen drei Monaten ab dem Wahltag) rechtzeitig? `none`: vor 2013. -/
def beitragsantragRechtzeitig (wahltag einlangen : Datum) : Option Wertung :=
  if Datum.lt wahltag geltungsbeginn then none
  else some (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wahltag 3) einlangen)

/-- § 14: Beitrag in Cent: Summe der Steigerungsbeträge der Landtagsparteien durch deren Stimmen mal eigene Stimmen, auf
10 Cent gerundet (ab 5 Cent auf), höchstens die nachgewiesenen Kosten. `none`: die Landtagsparteien haben keine Stimmen. -/
def beitragCent (wahltag : Datum) (summeSteigerungCent stimmenLandtagsparteien stimmen kostenCent : Nat) : Option Nat :=
  if Datum.lt wahltag geltungsbeginn ∨ stimmenLandtagsparteien = 0 then none else
    some (Nat.min ((2 * summeSteigerungCent * stimmen + 10 * stimmenLandtagsparteien) / (20 * stimmenLandtagsparteien) * 10)
      kostenCent)

/-- § 4 Abs 5 Satz 2: bis zum Wahltag geleistete Vierteljahresraten einer Partei ohne Mandat werden voll angerechnet. -/
def restBeitrag (beitrag geleistet : Nat) : Nat :=
  beitrag - geleistet

/-! ## Sätze -/

/-- § 4 Abs 2a: die Partei mit Wahlvorschlag geht der länger bestehenden Zugehörigkeit vor. -/
theorem sbgDoppel_wahlvorschlag_geht_vor :
    sockelPartei ⟨2017, 1, 1⟩ [⟨"A", 1000, false⟩, ⟨"B", 10, true⟩] = some "B" ∧
    sockelPartei ⟨2017, 1, 1⟩ [⟨"A", 1000, false⟩, ⟨"B", 10, false⟩] = some "A" ∧
    sockelPartei ⟨2017, 1, 1⟩ [⟨"A", 10, false⟩, ⟨"B", 10, false⟩] = none ∧
    sockelPartei ⟨2017, 1, 1⟩ [⟨"A", 10, true⟩, ⟨"B", 10, true⟩] = none ∧
    sockelPartei ⟨2016, 12, 31⟩ [⟨"B", 10, true⟩] = none := by
  decide +kernel

/-- § 16 Abs 7, 10, 11: in den ausgesetzten Jahren keine Wertsicherung, 2024, 2025 und 2029 schon, 2023 offen. -/
theorem sbgWertsicherung_jahre :
    wertsicherungAnwendbar 2019 = some .nein ∧ wertsicherungAnwendbar 2023 = some .offen ∧
    wertsicherungAnwendbar 2025 = some .ja ∧ wertsicherungAnwendbar 2026 = some .nein ∧
    wertsicherungAnwendbar 2028 = some .nein ∧ wertsicherungAnwendbar 2029 = some .ja ∧
    wertsicherungAnwendbar 2018 = none := by
  decide

/-- § 4 Abs 4: bei 100,0 auf 103,0 Punkten sind es 3,0 Prozent; aus 112 950 Euro werden 116 338,50 Euro. Bei 1 000 auf 1 001
Punkten rundet das Ergebnis auf volle 10 Cent. -/
theorem sbgWertsicherung_beispiel :
    steigerungZehntelProzent 1000 1030 = some 30 ∧ wertgesichertCent 11295000 1000 1030 = some 11633850 ∧
    wertgesichertCent 1005 1000 1000 = some 1010 ∧ wertgesichertCent 1004 1000 1000 = some 1000 ∧
    wertgesichertCent 11295000 1030 1000 = none := by
  decide

/-- § 4 Abs 4: ohne Indexsteigerung bleibt ein durch 10 Cent teilbarer Betrag gleich. -/
theorem sbgWertsicherung_ohne_steigerung (b i : Nat) (hi : 0 < i) : wertgesichertCent (10 * b) i i = some (10 * b) := by
  have h : steigerungZehntelProzent i i = some 0 := by
    simp only [steigerungZehntelProzent]
    split
    · omega
    · rw [Nat.sub_self, Nat.mul_zero, Nat.zero_add, Nat.div_eq_of_lt (by omega)]
  simp only [wertgesichertCent, h, Option.map_some, Nat.add_zero, Option.some.injEq]
  omega

example : wertgesichertCent (10 * 1129500) 1000 1000 = some (10 * 1129500) :=
  sbgWertsicherung_ohne_steigerung _ _ (by decide)

/-- § 4 Abs 5: am Wahltag fällige Raten zählen zum neuen Mandatsstand (Wahltag 1. Mai 2028). -/
theorem sbgRate_am_wahltag :
    mandatsstandFuerRate ⟨2028, 5, 1⟩ ⟨2028, 2, 1⟩ 3 5 = some 3 ∧
    mandatsstandFuerRate ⟨2028, 5, 1⟩ ⟨2028, 5, 1⟩ 3 5 = some 5 ∧
    mandatsstandFuerRate ⟨2012, 5, 1⟩ ⟨2012, 2, 1⟩ 3 5 = none := by
  decide +kernel

/-- § 4 Abs 5: liegt die Wahl nach allen Fälligkeiten (hier am 1. Dezember), zählt für jede Rate der bisherige Mandatsstand. -/
theorem sbgRaten_wahl_im_dezember :
    (faelligkeiten 2028).map (fun f => mandatsstandFuerRate ⟨2028, 12, 1⟩ f 3 5) = [some 3, some 3, some 3, some 3] := by
  decide +kernel

/-- § 5 Abs 2: wer weniger begehrt, bekommt das Begehrte, der Rest geht an gemeinnützige Zwecke; mehr als gebührt gibt es nicht. -/
theorem sbgZuerkannt (g b : Nat) : zuerkanntBetrag g b + fuerZwecke g b = g := by
  unfold fuerZwecke zuerkanntBetrag
  have : Nat.min b g ≤ g := Nat.min_le_right b g
  omega

example : zuerkanntBetrag 1000 600 = 600 ∧ fuerZwecke 1000 600 = 400 ∧ zuerkanntBetrag 1000 1500 = 1000 := by decide

/-- § 5 Abs 2: am 10. Juli 2023 noch nicht, am 11. Juli 2023 schon. -/
theorem sbgZuerkannt_geltungsbeginn :
    zuerkannt ⟨2023, 7, 10⟩ 1000 600 = none ∧ zuerkannt ⟨2023, 7, 11⟩ 1000 600 = some 600 := by
  decide +kernel

/-- § 6 Abs 1: unter 500 und über 3 500 Euro nein, dazwischen ja, an den Grenzbeträgen offen. -/
theorem sbgSpendenliste_grenzen :
    spendenlistePflicht ⟨2026, 1, 1⟩ 49999 = some .nein ∧ spendenlistePflicht ⟨2026, 1, 1⟩ 50000 = some .offen ∧
    spendenlistePflicht ⟨2026, 1, 1⟩ 50001 = some .ja ∧ spendenlistePflicht ⟨2026, 1, 1⟩ 349999 = some .ja ∧
    spendenlistePflicht ⟨2026, 1, 1⟩ 350000 = some .offen ∧ spendenlistePflicht ⟨2026, 1, 1⟩ 350001 = some .nein ∧
    spendenlistePflicht ⟨2012, 12, 31⟩ 100000 = none := by
  decide +kernel

/-- § 6 Abs 5: beim ersten Mal das Doppelte, im Wiederholungsfall das Dreifache. -/
theorem sbgVerminderung (b : Nat) :
    verminderungCent ⟨2026, 1, 1⟩ false b = some (2 * b) ∧ verminderungCent ⟨2026, 1, 1⟩ true b = some (3 * b) := by
  have h : Datum.lt ⟨2026, 1, 1⟩ geltungsbeginn = false := by decide +kernel
  simp [verminderungCent, h]

example : verminderungCent ⟨2026, 1, 1⟩ true 100000 = some 300000 ∧ spendenlisteFrist 2026 = ⟨2027, 9, 30⟩ := by
  decide +kernel

/-- § 7 Abs 2: genau ein Drittel ist noch zulässig. -/
theorem sbgDrittel_grenze :
    wahlwerbungImDrittel ⟨2023, 4, 23⟩ 100000 300000 = some true ∧
    wahlwerbungImDrittel ⟨2023, 4, 23⟩ 100001 300000 = some false ∧
    wahlwerbungImDrittel ⟨2009, 3, 1⟩ 1 300000 = none := by
  decide +kernel

/-- § 12 Abs 1: genau 1 % reicht, weniger nicht; mit einem Mandat kein Anspruch. -/
theorem sbgBeitrag_ein_prozent :
    beitragsberechtigt ⟨false, 0, 2500, 250000⟩ = true ∧ beitragsberechtigt ⟨false, 0, 2499, 250000⟩ = false ∧
    beitragsberechtigt ⟨false, 1, 5000, 250000⟩ = false ∧ beitragsberechtigt ⟨true, 0, 5000, 250000⟩ = false := by
  decide

/-- § 13 Abs 2: Wahl am 23. April 2023; die drei Monate enden am Sonntag, 23. Juli 2023: am 24. offen, am 25. verspätet. -/
theorem sbgBeitragsantrag_grenze :
    beitragsantragRechtzeitig ⟨2023, 4, 23⟩ ⟨2023, 7, 21⟩ = some .ja ∧
    beitragsantragRechtzeitig ⟨2023, 4, 23⟩ ⟨2023, 7, 24⟩ = some .offen ∧
    beitragsantragRechtzeitig ⟨2023, 4, 23⟩ ⟨2023, 7, 25⟩ = some .nein := by
  decide +kernel

/-- § 14 Satz 4: der Beitrag übersteigt nie die nachgewiesenen Kosten. -/
theorem sbgBeitrag_nie_ueber_kosten (w : Datum) (s v n k b : Nat) (h : beitragCent w s v n k = some b) : b ≤ k := by
  unfold beitragCent at h
  split at h
  · cases h
  · cases h
    exact Nat.min_le_right _ _

example : beitragCent ⟨2023, 4, 23⟩ 1000000 1000 100 50000 = some 50000 ∧
    beitragCent ⟨2023, 4, 23⟩ 1000000 1000 100 500000 = some 100000 := by decide +kernel

/-- § 14: auf 10 Cent gerundet, 5 Cent auf. -/
theorem sbgBeitrag_rundung :
    beitragCent ⟨2023, 4, 23⟩ 1005 1000 1000 999999 = some 1010 ∧
    beitragCent ⟨2023, 4, 23⟩ 1004 1000 1000 999999 = some 1000 ∧
    beitragCent ⟨2023, 4, 23⟩ 1000 0 5 1000 = none ∧ beitragCent ⟨2012, 4, 23⟩ 1000 10 5 1000 = none := by
  decide +kernel

/-- § 4 Abs 5 Satz 2: die vor der Wahl geleisteten Raten mindern den Beitrag, höchstens bis auf null. -/
theorem sbgRestBeitrag : restBeitrag 100000 30000 = 70000 ∧ restBeitrag 100000 130000 = 0 := by decide

end AustrianLawLean.SbgPFG.Verwendung
