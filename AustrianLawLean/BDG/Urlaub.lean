import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Erholungsurlaub, Ausmaß und Änderung (§§ 64, 65, 66 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes (nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter).
Abweichend geregelt und nicht hier gerechnet: Urlaub an Universitäten und Pädagogischen Hochschulen (§§ 167, 172c, 198, 200l; siehe
`BDG.UniversitaetsLehrer` und `BDG.Hochschullehrpersonen`).
§ 64 (`NOR40030922`), § 65 (`NOR40145314`), § 66 (`NOR40265551`). Alle drei lauten zum 1. Jänner 2029 gleich;
eine kundgemachte künftige Fassung gibt es nicht. Die Gehaltsfolgen (Urlaubsersatzleistung, GehG 1956) werden nicht
modelliert (AP 133).

Zitate:
* **§ 64 BDG:** „Der Beamte hat in jedem Kalenderjahr Anspruch auf Erholungsurlaub.“
* **§ 65 Abs 1 BDG:** „In jedem Kalenderjahr gebührt ein Erholungsurlaub im Ausmaß von 200 Stunden. Das Urlaubsausmaß erhöht sich ab
  dem Kalenderjahr, in dem der 43. Geburtstag vor dem 1. Juli liegt, auf 240 Stunden. Liegt der 43. Geburtstag in diesem Kalenderjahr
  nach dem 30. Juni, erhöht sich das Urlaubsausmaß ab dem darauf folgenden Kalenderjahr.“
* **§ 65 Abs 2 BDG:** „In dem Kalenderjahr, in dem das öffentlich-rechtliche Dienstverhältnis begründet wurde, beträgt das Urlaubsausmaß
  für jeden begonnenen Monat des Dienstverhältnisses ein Zwölftel des jährlichen Ausmaßes. Hat das Dienstverhältnis in diesem
  Kalenderjahr ununterbrochen sechs Monate gedauert, so gebührt der volle Erholungsurlaub. Ergeben sich bei der Ermittlung des
  Urlaubsanspruchs Teile von Stunden, so sind sie auf ganze Stunden aufzurunden.“
* **§ 65 Abs 3 BDG:** „Ist dem Dienstverhältnis ein Ausbildungs- oder Lehrverhältnis zum Bund unmittelbar vorangegangen, ist bei der
  Anwendung des Abs. 2 so vorzugehen, als ob das Dienstverhältnis mit dem ersten Tag des Ausbildungs- oder Lehrverhältnisses begonnen
  hätte. Der im vorangegangenen Ausbildungs- oder Lehrverhältnis zum Bund verbrauchte Erholungsurlaub oder vergleichbare
  Freistellungsanspruch ist vom gesamten Urlaubsanspruch abzuziehen.“
* **§ 65 Abs 5 BDG:** „Der Verbrauch der Urlaubsstunden ist nur tageweise zulässig. Der Beamtin oder dem Beamten sind für die Zeit des
  Erholungsurlaubs so viele Urlaubsstunden als verbraucht anzurechnen, als sie oder er in diesem Zeitraum nach dem Dienstplan Dienst
  zu leisten hätte. […]“
* **§ 66 Abs 1 BDG:** „Das in den §§ 65 und 72 ausgedrückte Urlaubsausmaß ändert sich entsprechend, wenn 1. die regelmäßige
  Wochendienstzeit der Beamtin oder des Beamten herabgesetzt ist oder 2. eine Teilzeitbeschäftigung nach dem MSchG oder nach dem VKG
  vorliegt oder 3. die Beamtin oder der Beamte eine Dienstfreistellung gemäß § 17 Abs. 1, § 78a oder § 78c Abs. 3 in Anspruch nimmt.“
* **§ 66 Abs 3 BDG:** „Fallen in ein Kalenderjahr Zeiten 1. eines Karenzurlaubs, einer Außerdienststellung gemäß § 17 Abs. 3 und 4, § 19
  oder § 78b, einer Dienstfreistellung gemäß § 78c Abs. 1 oder 2, § 78d, § 78e oder § 78f, 2. einer Karenz nach dem MSchG oder nach dem
  VKG oder 3. einer ungerechtfertigten Abwesenheit vom Dienst, so gebührt ein Erholungsurlaub, soweit er noch nicht verbraucht worden
  ist, in dem Ausmaß, das dem um die Dauer dieser Zeiten verkürzten Kalenderjahr entspricht. […]“
* **§ 66 Abs 4 BDG:** „Ergeben sich bei der Ermittlung des Urlaubsausmaßes gemäß Abs. 1 bis 3 Teile von Stunden, so sind sie auf ganze
  Stunden aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §65" --gericht Vwgh --text` (20 Treffer, die ersten zehn gelesen).
* **VwGH Ro 2018/12/0011 (ECLI:AT:VWGH:2020:RO2018120011.J04):** Den §§ 65 und 66 BDG liegt das Stunden-Äquivalenz-Modell zugrunde, nicht das
  kalendarische Urlaubsmodell. Das Modell rechnet deshalb in Stunden, nicht in Tagen.
* **VwGH Ra 2024/12/0080 (ECLI:AT:VWGH:2024:RA2024120080.L01, Stammrechtssatz):** Für Zeiträume, in denen von Gesetz wegen keine Dienstpflicht
  besteht, ist die Erteilung von „Urlaub“ (Sonderurlaub) begrifflich ausgeschlossen. Dazu gehört, dass die Zeiten des § 66 Abs 3 das
  Urlaubsausmaß verkürzen und nicht zusätzlich verbraucht werden.
* **VwGH Ra 2017/12/0021 (ECLI:AT:VWGH:2017:RA2017120021.L02):** Die Beantragung und zeitliche Festlegung von Erholungsurlaub hat ohne Bezug auf das
  Kalenderjahr zu erfolgen, aus dem er resultiert. Das Modell rechnet nur das Ausmaß je Kalenderjahr.
* **VwGH 2013/12/0059 (ECLI:AT:VWGH:2013:2013120059.X02 und .X03):** Die Richtlinie 2003/88/EG sei unzulänglich umgesetzt, die §§ 64 ff sähen keinen
  Anspruch auf Urlaubsentschädigung vor; der Mindestjahresurlaub von vier Wochen sei unmittelbar wirksam. Ob und wie die Rechtslage seither
  geändert wurde, wurde in diesem Paket nicht geprüft. Unionsrecht wird nicht modelliert.

## Befunde

* **43. Geburtstag (`geburtstag_im_juni_ab_selben_jahr`, `geburtstag_am_ersten_juli_erst_im_folgejahr`):** 240 Stunden gelten ab dem Kalenderjahr des 43. Geburtstags,
  wenn er vor dem 1. Juli liegt; sonst ab dem Folgejahr. Wer am 1. Juli Geburtstag hat, wartet ein Jahr länger als jemand mit Geburtstag am 30. Juni.
* **Eintrittsjahr (`sechs_monate_voller_urlaub`):** Im Jahr des Eintritts ein Zwölftel je begonnenem Monat; wer sechs Monate ununterbrochen im Dienst war, bekommt
  den vollen Urlaub. Das macht einen Sprung: Wer am 1. Juli beginnt, erhält 200 Stunden statt 6/12.
* **Aufrunden (`aufrunden_nie_weniger`):** Teile von Stunden werden immer aufgerundet.
* **Teilzeit und Aliquotierung (`aliquot_nicht_mehr_als_voll`):** Das Ausmaß wird nie größer als das volle; bei Karenz usw. verkürzt sich das Jahr um die Tage der Zeiten.

**Annahmen und Lesarten:**
* § 66 Abs 3 sagt „dem um die Dauer dieser Zeiten verkürzten Kalenderjahr entspricht“. Das Modell rechnet in Tagen (365 oder 366 minus Abzugstage), aufgerundet.
  Eine Rechnung in Monaten wäre denkbar. **Issue-Kandidat.**
* Das Dienstverhältnis im Eintrittsjahr wird mit Beginn und Ende im selben Kalenderjahr gerechnet; „ununterbrochen sechs Monate“ heißt: das Ende liegt
  nicht vor dem Tag, der dem Ablauf von sechs Monaten ab Beginn entspricht (`Datum.plusMonate` mit Klemmregel).
* Beschäftigungsausmaß in Prozent der Vollzeit (§ 66 Abs 1), einheitlich über das Jahr; bei Wechsel des Ausmaßes liefert `ausmassDurchschnitt` das Gesamtausmaß nach Abs 2.
* „Soweit er noch nicht verbraucht worden ist“ (Abs 3): Das Modell liefert das verkürzte Gesamtausmaß, nicht den Rest.

## Nicht modelliert

* Verfall, Festlegung, Erkrankung und Zusatzurlaub (§§ 67 bis 73, 77) stehen in `BDG.UrlaubVerbrauch`.
* Der Beginn der Aliquotierung (Abs 3 Satz 2: ab Verfügung oder Antritt; `abzugstage` sind schon so gezählt), die Unterscheidung der Zeiten nach Abs 3 Z 1
  bis 3 und das Zusammentreffen beider Kürzungen (Abs 1 und Abs 3 nacheinander: die Reihenfolge der Rundung ist offen, **Issue-Kandidat**).
* Beim Eintrittsjahr (§ 65 Abs 3) setzt `eintrittsjahrAusmassNachAusbildung` voraus, dass das Ausbildungsverhältnis dem Dienstverhältnis unmittelbar
  voranging; `ende` ist das Ende des Eintrittsjahres und `verbraucht` höchstens das errechnete Ausmaß (sonst gibt die Natürlichsubtraktion 0).
* Urlaubsentschädigung, Urlaubsersatzleistung und Unionsrecht (siehe oben; AP 133).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64, 65, 66 BDG (Erholungsurlaub: Ausmaß, Eintrittsjahr, Teilzeit, Aliquotierung), VwGH Ro 2018/12/0011, Ra 2024/12/0080 | `geburtstag_im_juni_ab_selben_jahr`, `geburtstag_am_ersten_juli_erst_im_folgejahr`, `aufrunden_nie_weniger`, `aufrunden_hoechstens_knapp_mehr`, `sechs_monate_voller_urlaub`, `aliquot_nicht_mehr_als_voll`, `aliquot_ohne_abzug`, `dienstfreie_tage_verbrauchen_nichts`

namespace AustrianLawLean.BDG.Urlaub

open AustrianLawLean.Grundlagen

/-! ## Grundausmaß (§ 65 Abs 1 BDG) -/

/-- @key p65/abs1/satz2 @key p65/abs1/satz3
    Das Kalenderjahr, ab dem das erhöhte Ausmaß von 240 Stunden gilt: Jahr des 43. Geburtstags, wenn er vor dem 1. Juli liegt
    (Geburtsmonat Jänner bis Juni), sonst das Folgejahr. -/
def erhoehtAbJahr (geburt : Datum) : Nat :=
  if geburt.monat ≤ 6 then geburt.jahr + 43 else geburt.jahr + 44

/-- § 65 Abs 1 BDG: Ausmaß in Stunden für das Kalenderjahr `jahr`.
    @key p64 @key p65/abs1/satz1 -/
def grundausmass (geburt : Datum) (jahr : Nat) : Nat :=
  if erhoehtAbJahr geburt ≤ jahr then 240 else 200

/-- Befund: Mit Geburtstag im Juni gilt das erhöhte Ausmaß ab dem Jahr des 43. Geburtstags. -/
theorem geburtstag_im_juni_ab_selben_jahr (j : Nat) (t : Nat) :
    grundausmass ⟨j, 6, t⟩ (j + 43) = 240 ∧ grundausmass ⟨j, 6, t⟩ (j + 42) = 200 := by
  unfold grundausmass erhoehtAbJahr
  simp

/-- Befund: Mit Geburtstag am 1. Juli oder später gilt das erhöhte Ausmaß erst ab dem Folgejahr. -/
theorem geburtstag_am_ersten_juli_erst_im_folgejahr (j m t : Nat) (hm : 7 ≤ m) :
    grundausmass ⟨j, m, t⟩ (j + 43) = 200 ∧ grundausmass ⟨j, m, t⟩ (j + 44) = 240 := by
  unfold grundausmass erhoehtAbJahr
  have : ¬ m ≤ 6 := by omega
  simp [this]

example :
    -- geboren 30. Juni 1983: 43. Geburtstag am 30. Juni 2026 (vor dem 1. Juli): 240 ab 2026
    grundausmass ⟨1983, 6, 30⟩ 2025 = 200 ∧ grundausmass ⟨1983, 6, 30⟩ 2026 = 240 ∧
    -- geboren 1. Juli 1983: 43. Geburtstag am 1. Juli 2026 (nicht vor dem 1. Juli): 240 erst ab 2027
    grundausmass ⟨1983, 7, 1⟩ 2026 = 200 ∧ grundausmass ⟨1983, 7, 1⟩ 2027 = 240 := by
  decide

/-! ## Aufrunden (§ 65 Abs 2, § 66 Abs 4) -/

/-- Aufgerundete Division: `aufrunden a b = ⌈a / b⌉` für `0 < b`. -/
def aufrunden (a b : Nat) : Nat := (a + b - 1) / b

/-- Befund: Aufrunden liefert nie weniger als den genauen Wert (`a ≤ aufrunden a b * b`). -/
theorem aufrunden_nie_weniger (a b : Nat) (hb : 0 < b) : a ≤ aufrunden a b * b := by
  unfold aufrunden
  have h := Nat.div_add_mod' (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  omega

/-- Befund: Aufrunden liefert höchstens einen Teil unter einer ganzen Stunde mehr. -/
theorem aufrunden_hoechstens_knapp_mehr (a b : Nat) (hb : 0 < b) : aufrunden a b * b < a + b := by
  unfold aufrunden
  have h := Nat.div_add_mod' (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  omega

/-! ## Eintrittsjahr (§ 65 Abs 2 und 3 BDG) -/

/-- Anzahl der begonnenen Kalendermonate von `beginn` bis `ende` einschließlich (auch über den Jahreswechsel, etwa bei einem
    Ausbildungsbeginn im Vorjahr nach Abs 3). Ist `ende` vor `beginn`, ist das Ergebnis 0. -/
def begonneneMonate (beginn ende : Datum) : Nat := (ende.jahr * 12 + ende.monat + 1) - (beginn.jahr * 12 + beginn.monat)

/-- Hat das Dienstverhältnis im Eintrittsjahr ununterbrochen sechs Monate gedauert? Der Tag, der dem Ablauf von sechs Monaten
    entspricht, ist der Vortag von `beginn + 6 Monate`. -/
def sechsMonateGedauert (beginn ende : Datum) : Bool :=
  Datum.le (Datum.vortag (Datum.plusMonate beginn 6)) ende

/-- § 65 Abs 2 BDG: Urlaubsausmaß im Eintrittsjahr, bei gegebenem vollem Jahresausmaß `voll` (in Stunden).
    @key p65/abs2/satz1 @key p65/abs2/satz2 @key p65/abs2/satz3 -/
def eintrittsjahrAusmass (voll : Nat) (beginn ende : Datum) : Nat :=
  if sechsMonateGedauert beginn ende then voll
  else aufrunden (voll * begonneneMonate beginn ende) 12

/-- § 65 Abs 3 BDG: Folgte das Dienstverhältnis unmittelbar auf ein Ausbildungs- oder Lehrverhältnis zum Bund, gilt dessen Beginn als Beginn;
    der dort verbrauchte Urlaub (`verbraucht`, Stunden) wird abgezogen.
    @key p65/abs3/satz1 @key p65/abs3/satz2 -/
def eintrittsjahrAusmassNachAusbildung (voll : Nat) (ausbildungsbeginn ende : Datum) (verbraucht : Nat) : Nat :=
  eintrittsjahrAusmass voll ausbildungsbeginn ende - verbraucht

/-- Befund: Wer sechs Monate ununterbrochen im Dienst war, erhält den vollen Urlaub. -/
theorem sechs_monate_voller_urlaub (voll : Nat) (b e : Datum) (h : sechsMonateGedauert b e = true) :
    eintrittsjahrAusmass voll b e = voll := by
  simp [eintrittsjahrAusmass, h]

/-- Beispiele: Beginn 15. Mai 2026 (sechs Monate laufen bis 14. November: voll), Beginn 1. Juli 2026 (sechs Monate bis 31. Dezember: voll),
    Beginn 2. Juli 2026 (sechs Monate wären erst am 1. Jänner 2027 voll: sechs begonnene Monate, also 6/12), Beginn 1. Dezember 2026
    (ein Zwölftel, aufgerundet), Beginn im Ausbildungsverhältnis am 1. März mit 40 verbrauchten Stunden; Ausbildungsbeginn im Vorjahr
    (1. Dezember 2025, vier begonnene Monate bis 31. März 2026, aber noch keine sechs Monate). -/
example :
    eintrittsjahrAusmass 200 ⟨2026, 5, 15⟩ ⟨2026, 12, 31⟩ = 200 ∧
    eintrittsjahrAusmass 200 ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = 200 ∧
    eintrittsjahrAusmass 200 ⟨2026, 7, 2⟩ ⟨2026, 12, 31⟩ = 100 ∧
    eintrittsjahrAusmass 200 ⟨2026, 12, 1⟩ ⟨2026, 12, 31⟩ = 17 ∧
    eintrittsjahrAusmassNachAusbildung 200 ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ 40 = 160 ∧
    begonneneMonate ⟨2025, 12, 1⟩ ⟨2026, 3, 31⟩ = 4 ∧
    eintrittsjahrAusmassNachAusbildung 120 ⟨2025, 12, 1⟩ ⟨2026, 3, 31⟩ 0 = 40 := by
  decide

/-! ## Beschäftigungsausmaß und Aliquotierung (§ 66 BDG) -/

/-- § 66 Abs 1 und 4 BDG: Urlaubsausmaß bei Beschäftigungsausmaß `prozent` (100 = Vollzeit), aufgerundet auf ganze Stunden.
    @key p66/abs4 -/
def ausmassBeiBeschaeftigung (voll prozent : Nat) : Nat := aufrunden (voll * prozent) 100

/-- § 66 Abs 3 und 4 BDG: Urlaubsausmaß im um `abzugstage` verkürzten Kalenderjahr mit `jahrestage` Tagen (365 oder 366), aufgerundet.
    @key p66/abs3/s1/satz1 -/
def aliquotiert (ausmass jahrestage abzugstage : Nat) : Nat :=
  aufrunden (ausmass * (jahrestage - abzugstage)) jahrestage

/-- Befund: Die Aliquotierung ergibt nie mehr als das volle Ausmaß. -/
theorem aliquot_nicht_mehr_als_voll (a j z : Nat) (hj : 0 < j) : aliquotiert a j z ≤ a := by
  unfold aliquotiert
  have h1 : a * (j - z) ≤ a * j := Nat.mul_le_mul_left a (Nat.sub_le j z)
  have h2 := aufrunden_hoechstens_knapp_mehr (a * (j - z)) j hj
  have h3 : aufrunden (a * (j - z)) j * j < (a + 1) * j := by
    rw [Nat.add_mul, Nat.one_mul]; omega
  have := Nat.lt_of_mul_lt_mul_right h3
  omega

/-- Befund: Ohne Abzugstage bleibt das Ausmaß unverändert. -/
theorem aliquot_ohne_abzug (a j : Nat) (hj : 0 < j) : aliquotiert a j 0 = a := by
  unfold aliquotiert
  simp only [Nat.sub_zero]
  have h1 := aufrunden_nie_weniger (a * j) j hj
  have h2 := aufrunden_hoechstens_knapp_mehr (a * j) j hj
  have h3 : aufrunden (a * j) j * j < (a + 1) * j := by
    rw [Nat.add_mul, Nat.one_mul]; omega
  have h4 := Nat.lt_of_mul_lt_mul_right h3
  have h5 := Nat.le_of_mul_le_mul_right h1 hj
  omega

example :
    ausmassBeiBeschaeftigung 200 50 = 100 ∧ ausmassBeiBeschaeftigung 200 75 = 150 ∧ ausmassBeiBeschaeftigung 240 33 = 80 ∧
    aliquotiert 200 365 0 = 200 ∧ aliquotiert 200 365 73 = 160 ∧ aliquotiert 200 365 91 = 151 ∧ aliquotiert 240 366 366 = 0 := by
  decide

/-! ## Verbrauch (§ 65 Abs 5 BDG) -/

/-- § 65 Abs 5 Satz 2 BDG: Verbrauchte Urlaubsstunden sind die Summe der Stunden, die der Beamte in diesem Zeitraum nach dem
    Dienstplan zu leisten hätte (ein Eintrag je Kalendertag; dienstfreie Tage haben 0).
    @key p65/abs5/satz2 -/
def verbrauchteStunden (dienstplanStundenJeTag : List Nat) : Nat := dienstplanStundenJeTag.sum

/-- Befund: Dienstfreie Tage im Urlaubszeitraum verbrauchen keine Urlaubsstunden. -/
theorem dienstfreie_tage_verbrauchen_nichts (xs : List Nat) :
    verbrauchteStunden (0 :: xs) = verbrauchteStunden xs := by
  simp [verbrauchteStunden]

example :
    -- eine Woche von Montag bis Sonntag mit 8 Stunden an fünf Tagen
    verbrauchteStunden [8, 8, 8, 8, 8, 0, 0] = 40 := by
  decide

/-! ## Gründe der Änderung (§ 66 Abs 1 bis 3) -/

/-- § 66 Abs 1 Z 1 bis 3: Das Ausmaß ändert sich nur bei herabgesetzter Wochendienstzeit, Teilzeit nach MSchG oder VKG oder
    Dienstfreistellung nach § 17 Abs 1, § 78a oder § 78c Abs 3; sonst bleibt es.
    @key p66/abs1/satz1 @key p66/abs1/z1 @key p66/abs1/z2 @key p66/abs1/z3 -/
def ausmassNachAbs1 (voll prozent : Nat) (herabgesetzt teilzeitMSchGVKG dienstfreistellung : Bool) : Nat :=
  if herabgesetzt || teilzeitMSchGVKG || dienstfreistellung then ausmassBeiBeschaeftigung voll prozent else voll

example : ausmassNachAbs1 200 50 true false false = 100 ∧ ausmassNachAbs1 200 50 false true false = 100 ∧
    ausmassNachAbs1 200 50 false false true = 100 ∧ ausmassNachAbs1 200 50 false false false = 200 := by decide

/-- § 66 Abs 2 Satz 1: Neuberechnung bei Änderung des Beschäftigungsausmaßes nach dem über das Kalenderjahr gemessenen Durchschnitt
    (je Abschnitt Tage und Prozent), auf ganze Stunden aufgerundet. Ohne Tage bleibt das Ausmaß null.
    @key p66/abs2/satz1 -/
def ausmassDurchschnitt (voll : Nat) (abschnitte : List (Nat × Nat)) : Nat :=
  let tage := (abschnitte.map (·.1)).sum
  aufrunden (voll * (abschnitte.map fun a => a.1 * a.2).sum) (100 * tage)

example : ausmassDurchschnitt 200 [(181, 100), (184, 50)] = 150 ∧ ausmassDurchschnitt 240 [(365, 100)] = 240 ∧
    ausmassDurchschnitt 200 [(100, 100), (265, 50)] = 128 := by decide +kernel

/-- § 66 Abs 3 Z 1 bis 3: Die abzuziehenden Tage (Karenzurlaub und genannte Außerdienststellungen und Dienstfreistellungen, Karenz nach MSchG
    oder VKG, ungerechtfertigte Abwesenheit).
    @key p66/abs3/satz1 @key p66/abs3/z1 @key p66/abs3/z2 @key p66/abs3/z3 -/
def abzugTageNachAbs3 (karenzurlaubOderFreistellung karenzMSchGVKG ungerechtfertigt : Nat) : Nat :=
  karenzurlaubOderFreistellung + karenzMSchGVKG + ungerechtfertigt

example : aliquotiert 200 365 (abzugTageNachAbs3 31 30 12) = 160 := by decide

/-- § 65 Abs 4: Erhöhung bei verlängertem Dienstplan (`wochenstunden` über 40) entsprechend dem Verhältnis. Ohne ganzzahliges Ergebnis sagt
    der Text nichts zur Rundung (`none`).
    @key p65/abs4 -/
def ausmassVerlaengerterDienstplan (voll wochenstunden : Nat) : Option Nat :=
  if wochenstunden ≤ 40 then some voll
  else if voll * wochenstunden % 40 = 0 then some (voll * wochenstunden / 40) else none

example : ausmassVerlaengerterDienstplan 200 48 = some 240 ∧ ausmassVerlaengerterDienstplan 200 40 = some 200 ∧
    ausmassVerlaengerterDienstplan 200 41 = some 205 ∧ ausmassVerlaengerterDienstplan 200 43 = some 215 ∧
    ausmassVerlaengerterDienstplan 201 41 = none := by decide

/-- § 65 Abs 5 Satz 1 und 3: Der Verbrauch ist tageweise; stundenweise darf ein Rest (aus Abs 2 oder § 66) nur, wenn er nicht tageweise
    verbraucht werden kann, also kleiner als eine Tagesdienstzeit ist.
    @key p65/abs5/satz1 @key p65/abs5/satz3 -/
def stundenweiserVerbrauch (rest tagesstunden : Nat) (restAusAliquot : Bool) : Bool :=
  restAusAliquot && decide (0 < rest) && decide (rest < tagesstunden)

example : stundenweiserVerbrauch 5 8 true = true ∧ stundenweiserVerbrauch 8 8 true = false ∧ stundenweiserVerbrauch 0 8 true = false ∧
    stundenweiserVerbrauch 5 8 false = false := by decide

example : stundenweiserVerbrauch 1 8 true = true := by decide

-- Mutation (tools/mutiere.py): Gleichwertig und daher nicht abgefangen sind das Vertauschen der Faktoren in `ausmassNachAbs1` (Produkt) und die
-- Grenze 40 in `ausmassVerlaengerterDienstplan` (bei genau 40 Stunden liefern beide Zweige das volle Ausmaß). `dienstfreie_tage_verbrauchen_nichts`
-- ist ein Satz über die Summe, `verbrauchteStunden` die Summe selbst; dafür gibt es keinen gültigen Mutanten.

/-! ## Nicht gerechnet

@nicht-modelliert p66/abs2/satz2: Ansprüche aus früheren Kalenderjahren bleiben unberührt; die Neuberechnung betrifft nur das laufende Jahr
@nicht-modelliert p66/abs3/s1/satz2: Ab Verfügung (Z 1) oder Antritt (Z 2) läuft die Kürzung; die Abzugstage werden von dort an gezählt
-/

end AustrianLawLean.BDG.Urlaub
