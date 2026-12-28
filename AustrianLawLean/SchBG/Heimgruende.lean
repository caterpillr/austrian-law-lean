import AustrianLawLean.SchBG.Schulbegriff

/-!
# Schülerbeihilfe: Gründe des auswärtigen Schulbesuchs und maßgeblicher Wohnort (§ 11 Abs 1 SchBG)

Fassung: RIS, Schülerbeihilfengesetz 1983 (Gesetzesnummer `10009531`), Art. II § 11 (`NOR40247492`).

Zitate:
* **§ 11 Abs 1 SchBG (Auszug):** „wenn der Schulbesuch außerhalb des Wohnortes der Eltern erfolgt, weil 1. dieser
  Wohnort vom Schulort soweit entfernt ist, daß der tägliche Hin- und Rückweg nicht zumutbar ist und die Aufnahme in
  eine gleichartige öffentliche Schule, bei der der Hin- und Rückweg zumutbar wäre, nicht möglich war, oder (Anm.: Z 2
  aufgehoben durch BGBl. I Nr. 24/2007) 3. sie auf Grund des § 123 des Fortgesetzes 1975 in dem mit einer
  Forstfachschule verbundenen Schülerheim untergebracht sind oder 4. sie wegen des Besuches einer land- oder
  forstwirtschaftlichen Schule gesetzlich verpflichtet sind, in einem mit der Schule verbundenen Schülerheim zu
  wohnen.“
* **§ 11 Abs 1 letzter Satz SchBG:** „An die Stelle des Wohnortes der Eltern tritt bei Halbwaisen der Wohnort eines
  Elternteils, bei Vollwaisen der Wohnort sonstiger Unterhaltsverpflichteter und bei Vollwaisen ohne
  Unterhaltsverpflichteten der eigener gewöhnliche Wohnort.“

## Rechtsprechung

Abfragen am 28. Dezember 2026 über die RIS-Webseite: VwGH Norm ‚SchülerbeihilfenG 1983 §11‘ 0 Treffer (Schreibweise
nicht geprüft), Volltext ‚Schülerbeihilfengesetz Schülerheim‘ 1 Treffer (2009/12/0204, Zulagen für Lehrer, in
`SchBG/Unterrichtsmonate.lean` angeführt); BVwG Volltext ‚Heimbeihilfe Schülerheim‘ 4 Treffer. Von den BVwG-Treffern
ist nur die Liste gelesen; sie sind in anderen Modulen zum SchBG angeführt. Ob eine davon Z 3, Z 4 oder den letzten Satz
auslegt, ist nicht geprüft.

## Befunde

* **Z 3 verweist auf eine aufgehobene Bestimmung (`forstheim_offen`).** § 123 des Forstgesetzes 1975 ist mit Ablauf des
  31. Mai 2002 außer Kraft getreten (BGBl. I Nr. 59/2002; Inkrafttretensbestimmung des Forstgesetzes, geltende Fassung).
  Ob nun die Unterbringung im Schülerheim der Forstfachschule (§ 117 Abs 3 Z 1 Forstgesetz) zählt oder Z 3 leerläuft,
  sagt der Text nicht (§ 24 SchBG verweist auf die jeweils geltende Fassung; die Anlage zum SchBG fragt
  in Punkt 8.11 weiterhin nach einer Forstfachschule mit angeschlossenem Schülerheim): Das Modell antwortet `offen`, wo sonst
  kein Grund feststeht.
* **Die Heimpflicht ersetzt die Zumutbarkeitsprüfung (`heimpflicht_ohne_wegpruefung`).** Wer wegen einer land- oder
  forstwirtschaftlichen Schule im Schülerheim wohnen muss, braucht keinen unzumutbaren Schulweg.
* **Auswärts muss der Schulbesuch trotzdem sein (`am_wohnort_nie`).** Die Heimpflicht allein genügt nicht, wenn die
  Schule am Wohnort der Eltern liegt.

## Geltungsbeginn

Gerechnet wird § 11 in der Fassung seit 1. September 2022 (BGBl. I Nr. 161/2022); für frühere Tage `none`. Das ist
vorsichtig: Ob sich Abs 1 schon länger nicht geändert hat, ist nicht gelesen.

## Lesarten

* „außerhalb des Wohnortes der Eltern“ und der Grund (Z 1, 3 oder 4) müssen beide vorliegen (Satzbau „wenn …, weil“).
* Gegenlesart: ‚wenn der Schulbesuch außerhalb des Wohnortes erfolgt, weil …‘ nur auf die Schulen nach § 9 Abs 1 zu
  beziehen (`SchBG.Anspruch`, Annahme 3); dann bräuchte es an den anderen Schulen keinen dieser Gründe.
* „der Wohnort eines Elternteils“ bei Halbwaisen ist der des überlebenden.

## Nicht modelliert

* Schulversuche zur neuen Oberstufe (§ 23b): nicht geprüft.
* § 123 des Forstgesetzes 1975 vor seiner Aufhebung (gelesen in der Fassung vom 1. Jänner 2002): Mit der Aufnahme in die
  Fachschule war die Unterbringung im Schülerheim verbunden (Abs 1: ‚Mit der Aufnahme in die Fachschule ist die
  internatsmäßige Unterbringung im Schülerheim verbunden.‘; Abs 2 ließ Ausnahmen zu). Der geltende § 117 Abs 3 Z 1
  nennt nur noch die Möglichkeit der Unterbringung. Der Text des SchBG schreibt „Fortgesetzes“ statt Forstgesetzes. Die Nummer
  123 stammt aus BGBl. Nr. 186/1993 (Z 4: „126“ durch „123“ ersetzt); siehe die Fehlerseite in `site/fehler/`.
* Wann der tägliche Weg nicht zumutbar ist: Wertung (`Anspruch.auswaertsNachZ1`).
* Welcher Wohnort bei getrennt lebenden Eltern der „Wohnort der Eltern“ ist: Das Gesetz sagt es nicht; Eingabe.
* Der Wohnort mehrerer Unterhaltsverpflichteter einer Vollwaise: Eingabe des maßgeblichen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 Abs 1 SchBG | `forstheim_offen`, `heimpflicht_ohne_wegpruefung`, `am_wohnort_nie`

namespace AustrianLawLean.SchBG.Heimgruende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SchBG.Anspruch (ausBool auswaertsNachZ1)

/-! ## Maßgeblicher Wohnort (§ 11 Abs 1 letzter Satz) -/

/-- Ein Ort (nur die Gleichheit zählt). -/
abbrev Ort := Nat

/-- Familie des Schülers mit den Wohnorten, auf die der letzte Satz abstellt. -/
inductive Familie where
  /-- beide Eltern leben: ihr Wohnort -/
  | eltern (wohnort : Ort)
  /-- Halbwaise: Wohnort des überlebenden Elternteils -/
  | halbwaise (wohnortElternteil : Ort)
  /-- Vollwaise mit sonstigem Unterhaltsverpflichtetem -/
  | vollwaise (wohnortVerpflichteter : Ort)
  /-- Vollwaise ohne Unterhaltsverpflichteten: eigener gewöhnlicher Wohnort -/
  | vollwaiseOhne (eigenerWohnort : Ort)
  deriving DecidableEq, Repr

/-- Der Ort, der an die Stelle des „Wohnortes der Eltern“ tritt. -/
def massgeblicherWohnort : Familie → Ort
  | .eltern o | .halbwaise o | .vollwaise o | .vollwaiseOhne o => o

/-- **Beispiel (ausgewiesen):** Bei der Vollwaise ohne Unterhaltsverpflichtete zählt der eigene Wohnort. -/
theorem vollwaise_eigener_wohnort :
    massgeblicherWohnort (.vollwaiseOhne 3) = 3 ∧ massgeblicherWohnort (.vollwaise 2) = 2 ∧
    massgeblicherWohnort (.halbwaise 1) = 1 := by decide

/-! ## Gründe (Z 1, 3 und 4) -/

/-- Angaben zum auswärtigen Schulbesuch. -/
structure Lage where
  familie : Familie
  schulort : Ort
  /-- Z 1: der tägliche Hin- und Rückweg ist nicht zumutbar (Wertung). -/
  wegNichtZumutbar : Wertung
  /-- Z 1: die Aufnahme in eine gleichartige öffentliche Schule mit zumutbarem Weg wäre möglich gewesen. -/
  naehereSchuleMoeglich : Bool
  /-- Z 3: im Schülerheim einer Forstfachschule untergebracht (der Text nennt dafür den aufgehobenen § 123
      Forstgesetz). -/
  forstSchuelerheim : Bool
  /-- Z 4: wegen des Besuchs einer land- oder forstwirtschaftlichen Schule gesetzlich verpflichtet, im Schülerheim der
      Schule zu wohnen. -/
  luFHeimpflicht : Bool
  deriving DecidableEq, Repr

/-- Beginn der hier modellierten Fassung des § 11 (BGBl. I Nr. 161/2022). -/
def fassungAb : Datum := ⟨2022, 9, 1⟩

/-- Z 3: Die Unterbringung im Schülerheim der Forstfachschule ergibt `offen`, weil § 123 Forstgesetz, auf den Z 3
    abstellt, aufgehoben ist. -/
def z3 (forstSchuelerheim : Bool) : Wertung := if forstSchuelerheim then .offen else .nein

/-- § 11 Abs 1 (Gründe Z 1, 3 und 4): auswärts („außerhalb des Wohnortes der Eltern“) und aus einem der Gründe. -/
def gruende (l : Lage) : Wertung :=
  Wertung.und (ausBool (l.schulort != massgeblicherWohnort l.familie))
    (Wertung.oder (auswaertsNachZ1 l.wegNichtZumutbar l.naehereSchuleMoeglich)
      (Wertung.oder (z3 l.forstSchuelerheim) (ausBool l.luFHeimpflicht)))

/-- § 11 Abs 1 am `stichtag`; `none` vor der modellierten Fassung. -/
def auswaerts (stichtag : Datum) (l : Lage) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none else some (gruende l)

/-- **Satz:** Liegt die Schule am maßgeblichen Wohnort, ist der Besuch aus keinem Grund auswärtig (§ 11 Abs 1
    „außerhalb des Wohnortes der Eltern“). -/
theorem am_wohnort_nie (l : Lage) (h : l.schulort = massgeblicherWohnort l.familie) : gruende l = .nein := by
  have h2 : (l.schulort != massgeblicherWohnort l.familie) = false := by simp [h]
  simp only [gruende, h2]
  cases Wertung.oder _ _ <;> rfl

/-- **Satz:** Wer in einem anderen Ort zur Schule geht und wegen einer land- oder forstwirtschaftlichen Schule im
    Schülerheim wohnen muss, ist auswärts, gleich wie der Schulweg beurteilt wird (Z 4). -/
theorem heimpflicht_ohne_wegpruefung (l : Lage) (ho : l.schulort ≠ massgeblicherWohnort l.familie)
    (h : l.luFHeimpflicht = true) : gruende l = .ja := by
  have h2 : (l.schulort != massgeblicherWohnort l.familie) = true := by simp [ho]
  simp only [gruende, h2, h]
  cases auswaertsNachZ1 l.wegNichtZumutbar l.naehereSchuleMoeglich <;> cases l.forstSchuelerheim <;> rfl

/-- **Satz:** Das Schülerheim der Forstfachschule allein entscheidet nichts: Steht kein anderer Grund fest und ist Z 1
    `nein`, bleibt es offen (Z 3 nennt den aufgehobenen § 123 Forstgesetz). -/
theorem forstheim_offen (l : Lage) (ho : l.schulort ≠ massgeblicherWohnort l.familie)
    (h : l.forstSchuelerheim = true) (h4 : l.luFHeimpflicht = false)
    (h1 : auswaertsNachZ1 l.wegNichtZumutbar l.naehereSchuleMoeglich = .nein) : gruende l = .offen := by
  have h2 : (l.schulort != massgeblicherWohnort l.familie) = true := by simp [ho]
  simp only [gruende, h2, h, h4, h1]
  rfl

/-- **Satz:** Ohne Heim nach Z 3 und 4 bleibt es am anderen Ort bei der Prüfung nach Z 1. -/
theorem nur_z1 (l : Lage) (ho : l.schulort ≠ massgeblicherWohnort l.familie)
    (h3 : l.forstSchuelerheim = false) (h4 : l.luFHeimpflicht = false) :
    gruende l = auswaertsNachZ1 l.wegNichtZumutbar l.naehereSchuleMoeglich := by
  have h2 : (l.schulort != massgeblicherWohnort l.familie) = true := by simp [ho]
  simp only [gruende, h2, h3, h4]
  cases auswaertsNachZ1 l.wegNichtZumutbar l.naehereSchuleMoeglich <;> rfl

/-- Beispiel: Halbwaise, Weg zumutbar, Heimpflicht an der Fachschule im Nachbarort. -/
def fachschueler : Lage := ⟨.halbwaise 1, 2, .nein, true, false, true⟩

/-- Dieselbe Halbwaise ohne Heimpflicht und ohne nähere Schule. -/
def ohneHeim (w : Wertung) : Lage := ⟨.halbwaise 1, 2, w, false, false, false⟩

/-- Jeder Ausgang, beide Seiten jeder Bedingung und des Stichtags. -/
theorem heimgruende_auswaerts_ausgaenge :
    auswaerts ⟨2026, 9, 1⟩ fachschueler = some .ja ∧
    auswaerts ⟨2026, 9, 1⟩ { fachschueler with luFHeimpflicht := false } = some .nein ∧
    auswaerts ⟨2026, 9, 1⟩ { fachschueler with schulort := 1 } = some .nein ∧
    auswaerts ⟨2026, 9, 1⟩ { fachschueler with luFHeimpflicht := false, forstSchuelerheim := true } = some .offen ∧
    auswaerts ⟨2026, 9, 1⟩ (ohneHeim .offen) = some .offen ∧ auswaerts ⟨2026, 9, 1⟩ (ohneHeim .ja) = some .ja ∧
    auswaerts ⟨2022, 8, 31⟩ fachschueler = none ∧ auswaerts ⟨2022, 9, 1⟩ fachschueler = some .ja := by decide

example : gruende fachschueler = .ja := heimpflicht_ohne_wegpruefung _ (by decide) rfl
example : gruende { fachschueler with luFHeimpflicht := false, forstSchuelerheim := true } = .offen :=
  forstheim_offen _ (by decide) rfl rfl rfl
example : gruende { fachschueler with schulort := 1 } = .nein := am_wohnort_nie _ rfl
example : gruende { fachschueler with luFHeimpflicht := false } = .nein :=
  nur_z1 _ (by decide) rfl rfl

end AustrianLawLean.SchBG.Heimgruende
