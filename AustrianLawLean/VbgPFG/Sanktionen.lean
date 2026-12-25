import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VbgPFG.Foerderung

/-!
# Vorarlberger Parteienförderungsgesetz (PFG): Wahlwerbungsbericht, Plakate, Rechenschaft, Rückzahlung (§§ 1a bis 1c, 10 bis 12, 14)

Fassung: RIS, Landesrecht Vorarlberg, Parteienförderungsgesetz - PFG (Gesetzesnummer `20000031`), konsolidierte Fassung vom
25. Dezember 2026. Dokumentnummern: § 1a (`LVB40042926`), § 1b (`LVB40042928`), § 1c (`LVB40042929`), § 10 (`LVB40042919`),
§ 10b (`LVB40042932`), § 10c (`LVB40042933`), § 11 (`LVB40042920`), § 12 (`LVB40042921`), § 14 (`LVB40045591`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 1a Abs 2 (Auszug):** „der innerhalb von sechs Monaten nach dem Wahltag der Landesregierung zu übermitteln und im Amtsblatt für
  das Land Vorarlberg zu veröffentlichen ist.“
* **§ 1b:** „Mit der Verwendung von Wahlplakaten und digitalen Wahlwerbeanlagen in der Außenwerbung sowie mit Inseraten und
  Werbeeinschaltungen darf frühestens drei Wochen vor dem Wahltag begonnen werden.“
* **§ 1c Abs 1 (Auszug):** „Jede Partei darf in der Außenwerbung höchstens 300 Standorte für Wahlplakate oder digitale
  Wahlwerbeanlagen verwenden, wovon maximal an 50 Standorten Großplakate oder große digitale Wahlwerbeanlagen verwendet werden
  dürfen. Pro Standort dürfen höchstens drei Wahlplakate bzw. digitale Wahlwerbeanlagen oder zwei Großplakate bzw. große digitale
  Wahlwerbeanlagen verwendet werden.“
* **§ 12 Abs 1 lit b (Auszug):** „abgesehen von in der Sache sowie zeitlich nur geringfügigen Überschreitungen“
* **§ 12 Abs 1 lit e:** „die Partei oder Landtagsfraktion ihre Ausweisungspflicht nach § 10b Abs. 3 bzw. § 11 Abs. 1 zweiter Satz
  verletzt hat; die Höhe der Rückzahlung ergibt sich aus der dreifachen Höhe des Betrages, der nicht richtig ausgewiesen wurde;“
* **§ 14 Abs 4:** „Hinsichtlich Sachverhalten, die sich vor dem 1. Jänner 2023 ereignet haben, gilt § 12 in der Fassung vor
  LGBl.Nr. 69/2022.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 1a bis 1d, 10 bis 12 in der modellierten Fassung seit 1. Jänner 2023 (LGBl.Nr. 69/2022, § 14 Abs 1). Für Sachverhalte davor gilt
§ 12 alter Fassung (§ 14 Abs 4): `rueckzahlung` gibt dafür `none`.

**Lesarten und Annahmen:**
* Die §§ 1a bis 1c gelten nur für Parteien im Anwendungsbereich des § 1 Abs 1 lit a (Förderung nach diesem Gesetz); die
  Funktionen dazu setzen das voraus (`Foerderung.wahlwerbungInnerhalbGrenze` führt es als Eingabe `erfasst`).
* § 1b: ‚Drei Wochen vor dem Wahltag‘ sind 21 Tage; am 21. Tag vor dem Wahltag darf begonnen werden.
* § 1c Abs 1: Ein Standort mit Plakaten und Großplakaten gemischt ist nicht geregelt.
* § 12 Abs 1 lit b: Ob eine Überschreitung ‚in der Sache sowie zeitlich nur geringfügig‘ ist, ist eine Wertung; die Höhe
  zwischen null und 10 % ist Ermessen.
* § 12 Abs 4 Satz 2: Übersteigt die Rückzahlung die Förderung, ist der Unterschied mit künftiger Förderung zu verrechnen.

## Rechtsprechung

Abfrage vom 25. Dezember 2026 (RIS, VfGH, VwGH, LVwG; ‚Parteienförderungsgesetz Rückzahlung‘).

* LVwG Vorarlberg 22. 4. 2026, LVwG-381-2/2025 (ECLI:AT:LVWGVO:2026:LVwG.381.2.2025.S2), Rechtssatz: »Bei der Entscheidung über die
  Höhe der Rückzahlung der finanziellen Förderung nach § 12 Abs 1 lit d Parteienförderungsgesetz handelt es sich um eine
  Ermessensentscheidung.«
* LVwG Vorarlberg 22. 4. 2026, LVwG-381-3/2025 (ECLI:AT:LVWGVO:2026:LVwG.381.3.2025.S2), Entscheidungstext zu § 12 Abs 1 lit e:
  »Entgegen dem Beschwerdevorbringen hat hier der Gesetzgeber keinen Ermessensspielraum vorgesehen.« Im Fall nicht gesondert
  ausgewiesener Mitgliedsbeiträge von 4 340 Euro wurde das Dreifache (13 020 Euro) bestätigt, obwohl der Betrag an anderer Stelle
  des Berichts offengelegt war.

## Befunde

* **Eine Verletzung der Ausweisungspflicht kostet das Dreifache, auch wenn der Betrag anderswo im Bericht steht
  (`vbgLitE_lvwg`).**
* **Bei lit b und lit d ist nur der Deckel von 10 % rechenbar, die Höhe darunter ist Ermessen (`vbgDeckelRueckzahlung`).**

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a bis 1c, 10 bis 12, 14 PFG Vorarlberg: Berichtsfrist, Plakate, Standorte, Spendenschwellen, Rückzahlung | `vbgLitE_lvwg`, `vbgStandorte_grenzen`

namespace AustrianLawLean.VbgPFG.Sanktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- §§ 1a bis 1d und 10 bis 12 in der gerechneten Fassung seit dem 1. Jänner 2023 (§ 14 Abs 1). -/
def geltungsbeginn : Datum := ⟨2023, 1, 1⟩

/-! ## § 1a Abs 2 und 6: Wahlwerbungsbericht -/

/-- § 1a Abs 2: ist der Bericht mit dem Tag des Einlangens `einlangen` rechtzeitig (sechs Monate nach dem Wahltag)? -/
def berichtRechtzeitig (wahltag einlangen : Datum) : Option Wertung :=
  if Datum.lt wahltag geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wahltag 6) einlangen)

/-- § 1a Abs 6: letzter Tag der siebenjährigen Aufbewahrung ab Übermittlung. -/
def aufbewahrenBis (uebermittelt : Datum) : Option Datum :=
  if Datum.lt uebermittelt geltungsbeginn then none else some (Datum.plusJahre uebermittelt 7)

/-! ## § 1b und § 1c: Plakate -/

/-- § 1b: darf am `beginn` mit Plakaten, Anlagen, Inseraten begonnen werden (frühestens drei Wochen vor dem Wahltag)? Vor 2023
nicht geregelt. -/
def beginnZulaessig (wahltag beginn : Datum) : Option Bool :=
  if Datum.lt wahltag geltungsbeginn then none else some (Datum.le wahltag (Datum.plusTage beginn 21))

/-- § 1c Abs 1 Satz 1: höchstens 300 Standorte, davon höchstens 50 mit Großplakaten. Die Zusammenrechnung mit Standorten von Einheiten und Personen (Abs 1 Satz 3) und die Ausnahme für mobile Plakate (Abs 4) sind vom Aufrufer vorzunehmen. -/
def standorteZulaessig (wahltag : Datum) (standorte grossStandorte : Nat) : Option Bool :=
  if Datum.lt wahltag geltungsbeginn then none
  else some (decide (standorte ≤ 300) && decide (grossStandorte ≤ 50) && decide (grossStandorte ≤ standorte))

/-- § 1c Abs 1 Satz 2: höchstens drei Plakate oder zwei Großplakate je Standort; eine Überschreitung einer der beiden Zahlen ist auch gemischt
unzulässig, die Mischung innerhalb beider Grenzen ist offen. -/
def standortBestueckungZulaessig (wahltag : Datum) (plakate grossplakate : Nat) : Option Wertung :=
  if Datum.lt wahltag geltungsbeginn then none else some (
  if 3 < plakate ∨ 2 < grossplakate then .nein
  else if plakate = 0 then if grossplakate ≤ 2 then .ja else .nein
  else if grossplakate = 0 then if plakate ≤ 3 then .ja else .nein
  else .offen)

/-- § 1c Abs 2 Satz 3: letzter Tag der Bekanntgabe: Ende des ersten Tages nach dem Beginn der Verwendung. Ein Fristende an einem freien Tag ist hier nicht verschoben (nicht geregelt). -/
def bekanntgabeBis (beginn : Datum) : Option Datum :=
  if Datum.lt beginn geltungsbeginn then none else some (Datum.plusTage beginn 1)

/-! ## §§ 10 bis 11: Schwellen -/

/-- § 10b Abs 3 lit a: Mitgliedsbeiträge ab einem Gesamtwert von 300 Euro pro Kalenderjahr sind zu nennen (Cent). -/
def mitgliedsbeitragNennen (berichtsjahr cent : Nat) : Option Bool :=
  if berichtsjahr < geltungsbeginn.jahr then none else some (decide (30000 ≤ cent))

/-- § 10b Abs 3 lit c und § 11 Abs 1: Geldspenden, lebende Subventionen und Sachspenden ab 150 Euro je Jahr und Spender. -/
def spendeAusweisen (berichtsjahr cent : Nat) : Option Bool :=
  if berichtsjahr < geltungsbeginn.jahr then none else some (decide (15000 ≤ cent))

/-- § 10b Abs 2: Unternehmen mit mindestens 5 % direkten Anteilen oder 10 % indirekten Anteilen oder Stimmrechten
(in Prozentpunkten). -/
def unternehmenAnfuehren (berichtsjahr direktProzent indirektProzent stimmrechteProzent : Nat) : Option Bool :=
  if berichtsjahr < geltungsbeginn.jahr then none
  else some (decide (5 ≤ direktProzent) || decide (10 ≤ indirektProzent) || decide (10 ≤ stimmrechteProzent))

/-- § 10b Abs 5: Beratungsunternehmen und Werbeagenturen mit mehr als 1 000 Euro Jahresentgelt. -/
def agenturAnfuehren (berichtsjahr cent : Nat) : Option Bool :=
  if berichtsjahr < geltungsbeginn.jahr then none else some (decide (100000 < cent))

/-- § 10c Abs 2: derselbe Wirtschaftsprüfer höchstens fünf aufeinanderfolgende Jahre, außer er prüft auch nach dem
Parteiengesetz. -/
def prueferZulaessig (berichtsjahr bisherAufeinander : Nat) (auchPartG : Bool) : Option Bool :=
  if berichtsjahr < geltungsbeginn.jahr then none else some (auchPartG || decide (bisherAufeinander < 5))

/-- § 10 Abs 1 lit c und § 11 Abs 3: Bericht bzw. Prüfergebnis bis Ende September des folgenden Jahres. -/
def rechenschaftsFrist (berichtsjahr : Nat) : Option Datum :=
  if berichtsjahr < geltungsbeginn.jahr then none else some ⟨berichtsjahr + 1, 9, 30⟩

/-! ## § 12: Rückzahlung -/

/-- Die Rückzahlungsgründe mit fester Höhe (§ 12 Abs 1 lit a, e, f, g); Beträge in Cent. -/
inductive FesterGrund where
  /-- lit a: Überschreitung der Höchstsumme für Wahlwerbung um diesen Betrag. -/
  | ueberschreitung (cent : Nat)
  /-- lit e: nicht richtig ausgewiesener Betrag. -/
  | nichtAusgewiesen (cent : Nat)
  /-- lit f: angenommene anonyme Spende. -/
  | anonymeSpende (cent : Nat)
  /-- lit g: widmungswidrig verwendeter Teil. -/
  | widmungswidrig (cent : Nat)

/-- § 12 Abs 1 lit a, e, f, g mit § 14 Abs 4: Höhe der Rückzahlung. `none`: Sachverhalt vor 2023, § 12 alter Fassung. -/
def rueckzahlung (ereignis : Datum) (g : FesterGrund) : Option Nat :=
  if Datum.lt ereignis geltungsbeginn then none else some <| match g with
  | .ueberschreitung c => 3 * c
  | .nichtAusgewiesen c => 3 * c
  | .anonymeSpende c => 3 * c
  | .widmungswidrig c => c

/-- § 12 Abs 1 lit b und lit d: die Höhe nach Ermessen bis höchstens 10 % der gewährten Förderung. Gibt die zulässige Höchsthöhe
an (`none` vor 2023). -/
def hoechstbetragErmessen (ereignis : Datum) (gewaehrtCent : Nat) : Option Nat :=
  if Datum.lt ereignis geltungsbeginn then none else some (gewaehrtCent / 10)

/-- § 12 Abs 1 lit b: liegt ein Rückzahlungsgrund nach lit b vor, wenn § 1b oder § 1c verletzt ist? Bei der Zahl der Standorte
oder der Plakate je Standort sind nur geringfügige Überschreitungen ausgenommen; `geringfuegig` ist die Wertung dazu. -/
def litBGrund (ereignis : Datum) (beginnVerletzt zahlVerletzt : Bool) (geringfuegig : Wertung) : Option Wertung :=
  if Datum.lt ereignis geltungsbeginn then none
  else some (if beginnVerletzt then .ja else if zahlVerletzt then geringfuegig.nicht else .nein)

/-- § 12 Abs 1 lit c: Rückzahlung, wenn auch die Nachfrist (höchstens drei Monate) erfolglos abläuft. `nachfristMonate` wird
behördlich gesetzt; `erfuelltMonate` sind die Monate bis zur Erfüllung nach Fristbeginn (`none`: nie). `none`: unzulässig
lange Nachfrist. `erfuelltMonate` zählt angefangene Monate. -/
def litCGrund (ereignis : Datum) (nachfristMonate : Nat) (erfuelltMonate : Option Nat) : Option Bool :=
  if Datum.lt ereignis geltungsbeginn ∨ 3 < nachfristMonate then none else some <| match erfuelltMonate with
  | some e => decide (nachfristMonate < e)
  | none => true

/-- § 12 Abs 4 Satz 2: der Teil, der mit künftiger Förderung zu verrechnen ist, wenn die Rückzahlung die gewährte Förderung
übersteigt. `none`: Ereignis vor 2023. -/
def zuVerrechnen (ereignis : Datum) (rueck gewaehrt : Nat) : Option Nat :=
  if Datum.lt ereignis geltungsbeginn then none else some (rueck - gewaehrt)

/-! ## Sätze -/

/-- § 1a Abs 2: Wahltag 13. Oktober 2024, sechs Monate: 13. April 2025 ist ein Sonntag, bis 14. April offen. -/
theorem vbgBericht_grenze :
    berichtRechtzeitig ⟨2024, 10, 13⟩ ⟨2025, 4, 11⟩ = some .ja ∧
    berichtRechtzeitig ⟨2024, 10, 13⟩ ⟨2025, 4, 14⟩ = some .offen ∧
    berichtRechtzeitig ⟨2024, 10, 13⟩ ⟨2025, 4, 15⟩ = some .nein ∧ berichtRechtzeitig ⟨2019, 10, 13⟩ ⟨2020, 1, 1⟩ = none ∧ aufbewahrenBis ⟨2025, 4, 1⟩ = some ⟨2032, 4, 1⟩ := by
  decide +kernel

/-- § 1b: bei Wahltag 13. Oktober 2024 darf ab 22. September begonnen werden, am 21. September nicht; vor 2023 nicht geregelt. -/
theorem vbgBeginn_grenze :
    beginnZulaessig ⟨2024, 10, 13⟩ ⟨2024, 9, 22⟩ = some true ∧ beginnZulaessig ⟨2024, 10, 13⟩ ⟨2024, 9, 21⟩ = some false ∧
    beginnZulaessig ⟨2019, 10, 13⟩ ⟨2019, 9, 1⟩ = none ∧ bekanntgabeBis ⟨2024, 9, 30⟩ = some ⟨2024, 10, 1⟩ := by
  decide +kernel

/-- § 1c Abs 1: 300 Standorte und 50 große sind zulässig, je einer mehr nicht; drei Plakate oder zwei Großplakate je Standort. -/
theorem vbgStandorte_grenzen :
    standorteZulaessig ⟨2024, 10, 13⟩ 300 50 = some true ∧ standorteZulaessig ⟨2024, 10, 13⟩ 301 0 = some false ∧
    standorteZulaessig ⟨2024, 10, 13⟩ 300 51 = some false ∧ standorteZulaessig ⟨2019, 10, 13⟩ 1 0 = none ∧
    standortBestueckungZulaessig ⟨2024, 10, 13⟩ 3 0 = some .ja ∧ standortBestueckungZulaessig ⟨2024, 10, 13⟩ 4 0 = some .nein ∧
    standortBestueckungZulaessig ⟨2024, 10, 13⟩ 0 2 = some .ja ∧ standortBestueckungZulaessig ⟨2024, 10, 13⟩ 0 3 = some .nein ∧
    standortBestueckungZulaessig ⟨2024, 10, 13⟩ 1 1 = some .offen ∧ standortBestueckungZulaessig ⟨2024, 10, 13⟩ 3 2 = some .offen ∧
    standortBestueckungZulaessig ⟨2024, 10, 13⟩ 4 1 = some .nein ∧ standortBestueckungZulaessig ⟨2024, 10, 13⟩ 1 3 = some .nein := by
  decide +kernel

/-- §§ 10b und 10c: die Schwellen. -/
theorem vbgSchwellen :
    mitgliedsbeitragNennen 2024 29999 = some false ∧ mitgliedsbeitragNennen 2024 30000 = some true ∧
    spendeAusweisen 2024 14999 = some false ∧ spendeAusweisen 2024 15000 = some true ∧
    unternehmenAnfuehren 2024 4 9 9 = some false ∧ unternehmenAnfuehren 2024 5 0 0 = some true ∧
    unternehmenAnfuehren 2024 0 10 0 = some true ∧ unternehmenAnfuehren 2024 0 0 10 = some true ∧ agenturAnfuehren 2024 100000 = some false ∧
    agenturAnfuehren 2024 100001 = some true ∧ prueferZulaessig 2024 4 false = some true ∧
    prueferZulaessig 2024 5 false = some false ∧ prueferZulaessig 2024 9 true = some true ∧
    rechenschaftsFrist 2025 = some ⟨2026, 9, 30⟩ ∧ rechenschaftsFrist 2022 = none ∧ spendeAusweisen 2022 20000 = none := by
  decide +kernel

/-- § 12 Abs 1 lit e nach LVwG-381-3/2025: nicht gesondert ausgewiesene 4 340 Euro führen zu 13 020 Euro Rückzahlung. -/
theorem vbgLitE_lvwg : rueckzahlung ⟨2023, 12, 31⟩ (.nichtAusgewiesen 434000) = some 1302000 := by
  decide +kernel

/-- § 12 Abs 1 lit a, f, g: dreifach, dreifach, einfach. -/
theorem vbgRueckzahlung_hoehe :
    rueckzahlung ⟨2024, 1, 1⟩ (.ueberschreitung 100) = some 300 ∧ rueckzahlung ⟨2024, 1, 1⟩ (.anonymeSpende 100) = some 300 ∧
    rueckzahlung ⟨2024, 1, 1⟩ (.widmungswidrig 100) = some 100 := by
  decide +kernel

/-- § 14 Abs 4: ein Sachverhalt vor dem 1. Jänner 2023 wird nicht nach der neuen Fassung bemessen. -/
theorem vbgRueckzahlung_uebergang (g : FesterGrund) : rueckzahlung ⟨2022, 12, 31⟩ g = none := by
  unfold rueckzahlung
  rw [ite_eq_left (by decide +kernel)]

/-- § 12 Abs 1 lit a ab 2023: dieselbe Höhe wie in `Foerderung.rueckzahlungWahlwerbung` für eine erfasste Partei. -/
theorem vbgRueckzahlung_wie_foerderung (aufwand wahlberechtigte : Nat) :
    rueckzahlung ⟨2024, 1, 1⟩ (.ueberschreitung (aufwand - Foerderung.wahlwerbungHoechstCent wahlberechtigte)) =
      some (Foerderung.rueckzahlungWahlwerbung true aufwand wahlberechtigte) := by
  unfold rueckzahlung
  rw [ite_eq_right (by decide +kernel)]
  rfl

example : rueckzahlung ⟨2024, 1, 1⟩ (.ueberschreitung (78500 - Foerderung.wahlwerbungHoechstCent 100)) = some 150000 := by
  decide +kernel

/-- § 12 Abs 1 lit b und d: höchstens ein Zehntel der gewährten Förderung. Ein Betrag innerhalb dieser Grenze ist nach
`Foerderung.litBInnerhalbDeckel` auch dort innerhalb. -/
theorem vbgDeckelRueckzahlung (gewaehrt r : Nat) (h : r ≤ gewaehrt / 10) :
    hoechstbetragErmessen ⟨2024, 1, 1⟩ gewaehrt = some (gewaehrt / 10) ∧ Foerderung.litBInnerhalbDeckel gewaehrt r = true := by
  refine ⟨?_, ?_⟩
  · unfold hoechstbetragErmessen
    rw [ite_eq_right (by decide +kernel)]
  · unfold Foerderung.litBInnerhalbDeckel
    simp only [decide_eq_true_eq]
    omega

example : hoechstbetragErmessen ⟨2024, 1, 1⟩ 37901400 = some 3790140 := by decide +kernel

/-- § 12 Abs 1 lit b: die Verletzung der Zeitgrenze zählt immer, eine Überzahl nur, wenn sie nicht geringfügig ist. -/
theorem vbgLitB_geringfuegig :
    litBGrund geltungsbeginn true false .offen = some .ja ∧ litBGrund geltungsbeginn false true .ja = some .nein ∧
    litBGrund geltungsbeginn false true .nein = some .ja ∧ litBGrund geltungsbeginn false true .offen = some .offen ∧
    litBGrund geltungsbeginn false false .nein = some .nein ∧ litBGrund ⟨2022, 12, 31⟩ true false .nein = none := by
  decide +kernel

/-- § 12 Abs 1 lit c: erfüllt am Ende der Nachfrist genügt, danach nicht; mehr als drei Monate Nachfrist sind unzulässig. -/
theorem vbgLitC_nachfrist :
    litCGrund geltungsbeginn 3 (some 3) = some false ∧ litCGrund geltungsbeginn 3 (some 4) = some true ∧
    litCGrund geltungsbeginn 3 none = some true ∧ litCGrund geltungsbeginn 4 (some 1) = none ∧
    litCGrund ⟨2022, 12, 31⟩ 3 none = none := by
  decide +kernel

/-- § 12 Abs 4: verrechnet wird nur der die Förderung übersteigende Teil. -/
theorem vbgVerrechnung : zuVerrechnen geltungsbeginn 1302000 1000000 = some 302000 ∧ zuVerrechnen geltungsbeginn 300 500 = some 0 ∧
    zuVerrechnen ⟨2022, 12, 31⟩ 300 500 = none := by decide +kernel

end AustrianLawLean.VbgPFG.Sanktionen
