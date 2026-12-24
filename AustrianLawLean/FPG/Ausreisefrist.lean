import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Frist für die freiwillige Ausreise und Durchsetzbarkeit (§ 55, § 52 Abs 8, § 59 Abs 2 und 4 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 55 (`NOR40278245`), § 52 (`NOR40278242`), § 59 (`NOR40278248`). Eine Abfrage mit
`--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen stammen aus dem Asyl- und Migrationspakt-Anpassungsgesetz
(BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate:
* **§ 55 Abs 1 FPG:** „Vorbehaltlich des Abs. 4 wird mit einer Rückkehrentscheidung zugleich eine Frist für die freiwillige Ausreise eingeräumt.“
* **§ 55 Abs 2 FPG:** „Die Frist für die freiwillige Ausreise beträgt 14 Tage ab Durchsetzbarkeit der Rückkehrentscheidung oder, wenn die Durchsetzbarkeit gemäß § 59 Abs. 2 oder 4 aufgeschoben ist, ab Wegfall des Aufschiebungsgrundes.“
* **§ 55 Abs 3 FPG:** „Bei Überwiegen besonderer Umstände, die der Drittstaatsangehörige bei der Regelung seiner persönlichen Verhältnisse zu berücksichtigen hat, kann die Frist für die freiwillige Ausreise einmalig mit einem längeren Zeitraum als 14 Tage festgesetzt werden. Diese Umstände sind vom Drittstaatsangehörigen unter Bekanntgabe eines Ausreisetermins nachzuweisen. § 37 AVG gilt.“
* **§ 55 Abs 4 FPG:** „Eine Frist für die freiwillige Ausreise ist nicht einzuräumen, 1. wenn bestimmte Tatsachen die Annahme rechtfertigen, dass der Aufenthalt des Drittstaatsangehörigen die öffentliche Ordnung oder Sicherheit gefährden würde, 2. wenn Fluchtgefahr besteht oder 3. für den Fall einer ablehnenden Entscheidung als unzulässig gemäß Art. 38 Abs. 2 der Verfahrensverordnung
  oder § 68 AVG. Wird gegen den Drittstaatsangehörigen ein Einreiseverbot gemäß § 53 Abs. 2 oder 3 erlassen, ist Z 1, wird seiner Beschwerde gemäß § 18 Abs. 4 Z 3 BFA-VG die aufschiebende Wirkung aberkannt, ist Z 2 jedenfalls anzuwenden.“
* **§ 55 Abs 5 FPG:** „Die Einräumung einer Frist gemäß Abs. 1 ist mit Mandatsbescheid (§ 57 AVG) zu widerrufen, wenn bestimmte Tatsachen die Annahme rechtfertigen, dass der Aufenthalt des Drittstaatsangehörigen die öffentliche Ordnung oder Sicherheit gefährdet oder Fluchtgefahr besteht. In den Fällen des Abs. 4 Z 3 ist sie überdies zu widerrufen, wenn eine Rückkehrentscheidung gemäß Art. 37
  zweiter Satz der Verfahrensverordnung oder § 59 Abs. 3 nicht erlassen wird.“
* **§ 52 Abs 8 FPG** (Z 1 bis 4 gekürzt): „Die Rückkehrentscheidung wird durchsetzbar 1. in den Fällen des § 18 Abs. 1 letzter Satz BFA-VG mit ihrer Erlassung durch das Bundesamt, 2. in den Fällen des § 18 Abs. 1 erster Satz BFA-VG zu dem nach Art. 68 Abs. 5 lit. d der Verfahrensverordnung jeweils maßgeblichen Zeitpunkt, sofern das Bundesverwaltungsgericht einem Antrag auf Verbleib
  nicht stattgibt oder ein solcher Antrag nicht gestellt wird, 3. in den Fällen des § 18 Abs. 4 BFA-VG mit der Abweisung der Beschwerde gegen die Aberkennung der aufschiebenden Wirkung oder dem ungenutzten Ablauf der Frist zur Erhebung einer solchen Beschwerde, 4. mit Eintritt der Rechtskraft, wenn die Beschwerde aufschiebende Wirkung hat oder das Bundesverwaltungsgericht in den Fällen
  der Z 2 und 3 dem Antrag auf Verbleib oder der Beschwerde gegen die Aberkennung der aufschiebenden Wirkung stattgibt. Eine durchsetzbare Rückkehrentscheidung verpflichtet den Drittstaatsangehörigen, unverzüglich oder, wenn ihm eine Frist für die freiwillige Ausreise eingeräumt wurde, innerhalb dieser in dessen Herkunftsstaat […] auszureisen.“
* **§ 59 Abs 2 FPG:** „Der Eintritt der Durchsetzbarkeit der Rückkehrentscheidung ist für die Dauer eines Freiheitsentzuges aufgeschoben, auf den wegen einer mit Strafe bedrohten Handlung erkannt wurde.“
* **§ 59 Abs 4 FPG** (Satz 1): „Die Durchsetzbarkeit einer gegen einen Antragsteller (Art. 3 Z 13 der Verfahrensverordnung) bestehenden, aufrechten und rechtskräftigen Rückkehrentscheidung ist aufgeschoben, solange diesem das Recht auf Verbleib (Art. 10 und 68 der Verfahrensverordnung sowie § 12 AsylG 2005) zukommt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §55" --gericht Vwgh --text` und `ris.py judikatur "FPG 2005 §52" --gericht Vwgh --text` (je die ersten zehn Rechtssätze). Die Rechtssätze zur freiwilligen Ausreise (etwa VwGH Ra 2024/21/0191, Rechtssätze L01 und L02) zitieren § 52 Abs 8 „erster Satz“ und § 55 Abs 4 in der Fassung vor dem
12. Juni 2026; die Absatzgliederung des § 52 Abs 8 ist heute eine andere (die Verpflichtung zur Ausreise steht im zweiten Satz). Sie werden hier nicht als Rechtssätze zur geltenden Fassung verwendet.

## Modellannahmen (Lesart)

* **Vierzehn Tage nach § 32 Abs 1 AVG.** „14 Tage ab Durchsetzbarkeit“ rechnet das Modell, indem der Tag der Durchsetzbarkeit nicht mitzählt: Der letzte Tag ist der 14. Tag danach (`ausreiseRoh`). Dass § 32 AVG für diese Frist gilt, ist Lesart; § 55 sagt es nicht. Ob für das Ende auch § 33 Abs 2 AVG (Verschiebung auf einen Werktag) gilt, ist weiter offen: Das Modell zeigt beide Enden
  (`ausreiseRoh` ohne, `ausreiseVerschoben` mit Verschiebung, `Grundlagen.Fristende.werktagAvg`, Feiertage jedes Jahres).
* **Beginn bei Aufschub.** „Ab Wegfall des Aufschiebungsgrundes“ liest das Modell als: Beginn ist der spätere von Durchsetzbarkeit und Wegfall (`beginn`). Ob der Tag des Wegfalls oder der Tag danach der erste Tag ist, sagt das Gesetz nicht; das Modell zählt den Tag des Wegfalls als Ereignistag, der nicht mitzählt (wie bei § 32 Abs 1 AVG).
* **Die Fristen des Abs 3** (längerer Zeitraum) sind Parameter: „besondere Umstände“ und ihr Nachweis sind Wertungen; das Modell nimmt als Rechtsfolge `tage n` mit `n > 14` an und gibt keine Obergrenze (das Gesetz nennt keine).
* **Abs 4 Satz 2 („jedenfalls“).** Bei Einreiseverbot nach § 53 Abs 2 oder 3 ist Z 1 („Gefährdung“) und bei Aberkennung der aufschiebenden Wirkung nach § 18 Abs 4 Z 3 BFA-VG ist Z 2 („Fluchtgefahr“) als erfüllt zu behandeln (`gefaehrdungWirksam`, `fluchtgefahrWirksam`).
* Die **Durchsetzbarkeit** (Abs 8 Z 1 bis 4) nimmt das Modell als Eingabe: `Weg` benennt die Fälle samt dem maßgeblichen Tag; die Zuordnung der Fälle des BFA-VG zu den Z 1 bis 4 ist im Gesetz selbst enthalten und nicht Lesart.

## Befunde

* **Eine Frist ist nie kürzer als 14 Tage, wenn sie eingeräumt wird (`frist_mindestens_14`),** und mit Gefährdung oder Fluchtgefahr wird sie nicht eingeräumt (`gefaehrdung_keine_frist`, `fluchtgefahr_keine_frist`): Unverzügliche Ausreise statt Frist.
* **Mit Einreiseverbot nach § 53 Abs 2 oder 3 gibt es keine Frist (`einreiseverbot_keine_frist`);** ebenso bei Aberkennung der aufschiebenden Wirkung wegen Fluchtgefahr (`aberkennung_keine_frist`).
* **Das Ende liegt nie vor dem 14. Tag (`ausreiseRoh_vierzehn_tage`, `verschoben_nie_frueher`),** und der Aufschub verschiebt den Beginn, nie nach vorne (`beginn_nie_vor_durchsetzbarkeit`).
* **Widerruf bei Gefährdung oder Fluchtgefahr (`widerruf_bei_gefaehrdung`, `widerruf_bei_fluchtgefahr`).**

## Nicht modelliert

* Das Ende der Frist als Verwaltungsakt (Bescheidform, Zustellung, § 37 AVG), die Verlängerung der Frist über Abs 3 hinaus, die Ausreise selbst und ihr Nachweis, Fluchtgefahr nach § 76 Abs 3 (siehe `FPG.Schubhaft`) und die Verfahrensverordnung (Art 37, 38, 68).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 52 Abs 8, 59 FPG (Frist für die freiwillige Ausreise, Durchsetzbarkeit, Verschiebung) | `frist_mindestens_14`, `einreiseverbot_keine_frist`, `fluchtgefahr_keine_frist`, `verschoben_nie_frueher`, `beginn_nie_vor_durchsetzbarkeit`

namespace AustrianLawLean.FPG.Ausreisefrist

open AustrianLawLean.AVG.Fristen

/-- Die Fälle des § 52 Abs 8 Z 1 bis 4: Wann wird die Rückkehrentscheidung durchsetzbar? Die Tage sind die maßgeblichen Zeitpunkte. -/
inductive Weg where
  /-- Z 1: mit Erlassung durch das Bundesamt. -/
  | mitErlassung
  /-- Z 2: zum maßgeblichen Zeitpunkt nach Art 68 Abs 5 lit d Verfahrensverordnung (Tag), sofern kein Antrag auf Verbleib oder ohne Erfolg. -/
  | nachVerbleibsantrag (zeitpunkt : Tag)
  /-- Z 3: mit Abweisung der Beschwerde gegen die Aberkennung oder ungenutztem Ablauf der Beschwerdefrist (Tag). -/
  | nachAberkennung (ende : Tag)
  /-- Z 4: mit Eintritt der Rechtskraft (Tag). -/
  | mitRechtskraft (rechtskraft : Tag)
  deriving DecidableEq, Repr

/-- Der Tag, an dem die Rückkehrentscheidung durchsetzbar wird (§ 52 Abs 8). -/
def durchsetzbarAb (erlassung : Tag) : Weg → Tag
  | .mitErlassung => erlassung
  | .nachVerbleibsantrag z => z
  | .nachAberkennung e => e
  | .mitRechtskraft r => r

/-- § 55 Abs 2: Der Tag, ab dem die Frist läuft: die Durchsetzbarkeit oder, wenn die Durchsetzbarkeit aufgeschoben ist (§ 59 Abs 2 oder 4), der Wegfall des Aufschiebungsgrundes, wenn der später liegt. -/
def beginn (durchsetzbar : Tag) (wegfallAufschub : Option Tag) : Tag :=
  match wegfallAufschub with
  | none => durchsetzbar
  | some w => max durchsetzbar w

/-- Der Sachverhalt für die Frage, ob und wie lange eine Frist eingeräumt wird (Abs 1, 3, 4). -/
structure Sachverhalt where
  /-- Abs 4 Z 1: bestimmte Tatsachen rechtfertigen die Annahme einer Gefährdung der öffentlichen Ordnung oder Sicherheit. -/
  gefaehrdung : Bool
  /-- Abs 4 Z 2: Fluchtgefahr. -/
  fluchtgefahr : Bool
  /-- Abs 4 Z 3: ablehnende Entscheidung als unzulässig nach Art 38 Abs 2 Verfahrensverordnung oder § 68 AVG. -/
  unzulaessigAbgelehnt : Bool
  /-- Abs 4 Satz 2: gegen den Drittstaatsangehörigen wird ein Einreiseverbot nach § 53 Abs 2 oder 3 erlassen. -/
  einreiseverbotAbs2Oder3 : Bool
  /-- Abs 4 Satz 2: Der Beschwerde wird nach § 18 Abs 4 Z 3 BFA-VG die aufschiebende Wirkung aberkannt. -/
  aberkennungFluchtgefahr : Bool
  /-- Abs 3: Überwiegen besondere Umstände, nachgewiesen unter Bekanntgabe eines Ausreisetermins? -/
  besondereUmstaende : Bool
  /-- Abs 3: die beantragte, längere Frist in Tagen. -/
  laengerTage : Nat

/-- Abs 4 Satz 2: Gefährdung wirksam, auch wenn nur ein Einreiseverbot nach § 53 Abs 2 oder 3 erlassen wird. -/
def gefaehrdungWirksam (s : Sachverhalt) : Bool := s.gefaehrdung || s.einreiseverbotAbs2Oder3

/-- Abs 4 Satz 2: Fluchtgefahr wirksam, auch bei Aberkennung nach § 18 Abs 4 Z 3 BFA-VG. -/
def fluchtgefahrWirksam (s : Sachverhalt) : Bool := s.fluchtgefahr || s.aberkennungFluchtgefahr

/-- Die Frist: keine (Abs 4: unverzügliche Ausreise nach § 52 Abs 8) oder `tage n`. -/
inductive Frist where
  | keine
  | tage (n : Nat)
  deriving DecidableEq, Repr

/-- Abs 1 bis 4: ohne Frist, wenn einer der Fälle des Abs 4 vorliegt; sonst 14 Tage, bei Überwiegen besonderer Umstände (Abs 3) einmalig auch länger. -/
def frist (s : Sachverhalt) : Frist :=
  if gefaehrdungWirksam s || fluchtgefahrWirksam s || s.unzulaessigAbgelehnt then .keine
  else if s.besondereUmstaende && decide (14 < s.laengerTage) then .tage s.laengerTage
  else .tage 14

/-- Abs 4: Zu den drei Fällen zählt der Wille des Gesetzes: keine Frist. -/
theorem gefaehrdung_keine_frist (s : Sachverhalt) (h : s.gefaehrdung = true) : frist s = .keine := by
  simp [frist, gefaehrdungWirksam, h]

theorem fluchtgefahr_keine_frist (s : Sachverhalt) (h : s.fluchtgefahr = true) : frist s = .keine := by
  simp [frist, fluchtgefahrWirksam, h]

/-- Abs 4 Satz 2: Mit Einreiseverbot nach § 53 Abs 2 oder 3 ist die Gefährdung jedenfalls anzunehmen, es gibt keine Frist. -/
theorem einreiseverbot_keine_frist (s : Sachverhalt) (h : s.einreiseverbotAbs2Oder3 = true) : frist s = .keine := by
  simp [frist, gefaehrdungWirksam, h]

/-- Abs 4 Satz 2: Mit Aberkennung der aufschiebenden Wirkung nach § 18 Abs 4 Z 3 BFA-VG ist Fluchtgefahr jedenfalls anzunehmen, es gibt keine Frist. -/
theorem aberkennung_keine_frist (s : Sachverhalt) (h : s.aberkennungFluchtgefahr = true) : frist s = .keine := by
  simp [frist, fluchtgefahrWirksam, h]

/-- Abs 4 Z 3: Bei ablehnender Entscheidung als unzulässig keine Frist. -/
theorem unzulaessig_keine_frist (s : Sachverhalt) (h : s.unzulaessigAbgelehnt = true) : frist s = .keine := by
  simp [frist, h]

/-- Abs 2 und 3: Wird eine Frist eingeräumt, beträgt sie mindestens 14 Tage. -/
theorem frist_mindestens_14 (s : Sachverhalt) (n : Nat) (h : frist s = .tage n) : 14 ≤ n := by
  unfold frist at h
  split at h
  · cases h
  · split at h
    · rename_i _ hb
      have hn : s.laengerTage = n := Frist.tage.inj h
      have h14 : 14 < s.laengerTage := of_decide_eq_true (Bool.and_eq_true_iff.1 hb).2
      omega
    · have hn : 14 = n := Frist.tage.inj h
      omega

/-- Abs 5 (Widerruf): Mit Mandatsbescheid zu widerrufen, wenn bestimmte Tatsachen die Annahme rechtfertigen, dass der Aufenthalt die öffentliche Ordnung oder Sicherheit gefährdet oder Fluchtgefahr besteht. -/
def widerrufen (gefaehrdung fluchtgefahr : Bool) : Bool := gefaehrdung || fluchtgefahr

/-- (ausgewiesen: entfaltet die Definition.) Gefährdung allein genügt für den Widerruf. -/
theorem widerruf_bei_gefaehrdung (f : Bool) : widerrufen true f = true := by
  simp [widerrufen]

/-- (ausgewiesen: entfaltet die Definition.) Auch Fluchtgefahr allein genügt für den Widerruf. -/
theorem widerruf_bei_fluchtgefahr (g : Bool) : widerrufen g true = true := by
  simp [widerrufen]

/-! ## Das Ende der Frist -/

/-- Der letzte Tag der Ausreisefrist ohne Verschiebung: der Beginntag zählt nicht mit (§ 32 Abs 1 AVG), `n` Tage danach. -/
def ausreiseRoh (beginn : Tag) (n : Nat) : Tag := beginn + n

/-- Der letzte Tag der Ausreisefrist mit Verschiebung auf den nächsten Tag, der kein Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag oder 24. Dezember ist (§ 33 Abs 2 AVG, Lesart). -/
def ausreiseVerschoben (beginn : Tag) (n : Nat) : Tag := AustrianLawLean.Grundlagen.Fristende.werktagAvg (beginn + n)

/-- Das Ende nach 14 Tagen liegt genau 14 Tage nach dem Beginn. -/
theorem ausreiseRoh_vierzehn_tage (b : Tag) : ausreiseRoh b 14 = b + 14 := rfl

/-- Die Verschiebung macht die Frist nie kürzer. -/
theorem verschoben_nie_frueher (b : Tag) (n : Nat) : ausreiseRoh b n ≤ ausreiseVerschoben b n :=
  AustrianLawLean.Grundlagen.Fristende.werktagAvg_nie_frueher (b + n)

/-- Der Beginn liegt nie vor der Durchsetzbarkeit (Aufschub verschiebt nur nach hinten). -/
theorem beginn_nie_vor_durchsetzbarkeit (d : Tag) (w : Option Tag) : d ≤ beginn d w := by
  unfold beginn
  cases w with
  | none => exact Nat.le_refl d
  | some w => exact Nat.le_max_left d w

/-- Ohne Aufschub beginnt die Frist mit der Durchsetzbarkeit. -/
theorem beginn_ohne_aufschub (d : Tag) : beginn d none = d := rfl

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Ohne Besonderheiten: 14 Tage. -/
example : frist ⟨false, false, false, false, false, false, 0⟩ = .tage 14 := by decide

/-- Mit besonderen Umständen: bis zu 30 Tage (Beispiel). -/
example : frist ⟨false, false, false, false, false, true, 30⟩ = .tage 30 := by decide

/-- Besondere Umstände, aber nicht länger als 14 Tage beantragt: es bleibt bei 14. -/
example : frist ⟨false, false, false, false, false, true, 10⟩ = .tage 14 := by decide

/-- Gefährdung: keine Frist. -/
example : frist ⟨true, false, false, false, false, false, 0⟩ = .keine := by decide

/-- Rechtskraft am Montag, 14. Dezember 2026: 14 Tage danach ist Montag, 28. Dezember 2026, ein Werktag; die Verschiebung ändert nichts. -/
example : ausreiseRoh (tagNr 2026 12 14) 14 = tagNr 2026 12 28 ∧ ausreiseVerschoben (tagNr 2026 12 14) 14 = tagNr 2026 12 28 := by decide

/-- Durchsetzbar am Dienstag, 8. Dezember 2026 (Feiertag): 14 Tage danach ist der 22. Dezember (Dienstag), Werktag. -/
example : ausreiseVerschoben (tagNr 2026 12 8) 14 = tagNr 2026 12 22 := by decide

/-- Ein Ende auf Samstag, 26. Dezember 2026 (Feiertag): Durchsetzbarkeit am 12. Dezember. Verschoben auf Montag, den 28. Dezember. -/
example : ausreiseRoh (tagNr 2026 12 12) 14 = tagNr 2026 12 26 ∧ ausreiseVerschoben (tagNr 2026 12 12) 14 = tagNr 2026 12 28 := by decide

/-- Aufschub: Durchsetzbarkeit am 1. Dezember, Freiheitsentzug endet am 10. Dezember 2026: Der Beginn ist der 10. Dezember. -/
example : beginn (tagNr 2026 12 1) (some (tagNr 2026 12 10)) = tagNr 2026 12 10 := by decide

/-- Die Durchsetzbarkeit richtet sich nach `Weg`. -/
example : durchsetzbarAb 100 .mitErlassung = 100 ∧ durchsetzbarAb 100 (.mitRechtskraft 130) = 130 := by decide

/-- Auch nach 2027 zählen die Feiertage: Durchsetzbar am 17. April 2028, der 14. Tag ist der 1. Mai (Feiertag); verschoben auf den 2. Mai. -/
example : ausreiseRoh (tagNr 2028 4 17) 14 = tagNr 2028 5 1 ∧ ausreiseVerschoben (tagNr 2028 4 17) 14 = tagNr 2028 5 2 := by decide

/-- Mit Verschiebung nach § 33 Abs 2 AVG ist auch der 24. Dezember frei: 14 Tage ab dem 10. Dezember 2029 enden am 27. Dezember. -/
example : ausreiseVerschoben (tagNr 2029 12 10) 14 = tagNr 2029 12 27 := by decide

end AustrianLawLean.FPG.Ausreisefrist
