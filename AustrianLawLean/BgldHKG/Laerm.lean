import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Lärm einer Wärmepumpe oder Klimaanlage (§ 35a Bgld. Heizungs- und Klimaanlagengesetz)

§ 35a Abs 1, 3, 4, 5 und 6. Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20001217): § 35a
`LBG40023976` (seit 29. September 2021, keine frühere Fassung im RIS).

Zitate (wörtlich, gekürzt mit […]):
* **§ 35a Abs 1** (`LBG40023976`): „Verursacht der Betrieb einer Klimaanlage oder einer Wärmepumpe Lärmemissionen, die Zweifel an der einwandfreien Funktion der Anlage oder an der Einhaltung der lärmtechnischen Anforderungen entsprechend der Bgld. HK-VO 2019 aufkommen lassen, ist die Anlage unverzüglich einer außerordentlichen Überprüfung zu unterziehen.“
* **§ 35a Abs 4** (`LBG40023976`): „hat die Behörde der Betreiberin oder dem Betreiber für die Reparatur oder falls ein wesentlicher Bauteil der Anlage erneuert werden muss, für die Sanierung oder alternativ für die dauerhafte Stilllegung der Anlage, mit Bescheid eine Frist von längstens acht Wochen zu setzen. Dies gilt nicht für den Fall, dass die erhöhten Lärmemissionen von einer Wärmepumpe ausgehen, welche neben der Raumheizung auch für die Warmwasserbereitung genutzt wird.“
* **§ 35a Abs 5** (`LBG40023976`): „hat die Behörde mit Bescheid unverzüglich ein Benützungsverbot auszusprechen.“
* **§ 35a Abs 6** (`LBG40023976`): „nicht oder nur mit unverhältnismäßig großem Aufwand durchführbar wären und überschreiten die Lärmemissionen der Anlage die lärmtechnischen Anforderungen entsprechend der Bgld. HK-VO 2019 um nicht mehr als 10%, hat die Behörde von einem Vorgehen nach Abs. 4 abzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung gilt laut RIS seit 29. September 2021. `ueberpruefungNoetig` und `sanierungsfrist` geben für frühere Tage `none` bzw.
`offen` (keine frühere Fassung des Paragraphen im RIS); die übrigen Funktionen prüfen keinen Stichtag. Die Übergangsbestimmungen des § 54 enthalten nichts zu § 35a.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Warmwasser schützt vor der Sanierungsfrist.** Nutzt die Wärmepumpe auch zur Warmwasserbereitung, setzt die Behörde
  nach § 35a Abs 4 keine Frist für Reparatur, Sanierung oder Stilllegung, gleich wie laut sie ist
  (`sanierungsfrist_warmwasser`). Die Pflicht nach § 35a Abs 3, die Anforderungen durch Maßnahmen sicherzustellen,
  bleibt davon unberührt (Lesart: Abs 3 steht eigens).
* **Toleranz von zehn Prozent nur mit Nachweis.** Ohne den Nachweis, dass Maßnahmen nicht oder nur unverhältnismäßig
  aufwendig möglich wären, hilft auch eine kleine Überschreitung nicht (`ohne_nachweis_keine_toleranz`).

## Nicht modelliert

* Der Anwendungsbereich ist vorausgesetzt: ob § 2 Abs 1 Z 6 (Überprüfung von Klimaanlagen mit mehr als 12 kW) auch § 35a
  begrenzt, und die Beschränkung des § 2 Abs 3 für bundesrechtlich genehmigte Anlagen.
* § 35a Abs 1 Satz 2 bis 5 (Heranziehen von Prüfberechtigten, Teilnahme einer Vertretung der Behörde), Abs 2 (Umfang),
  Abs 7 (Unterlagen der Person, die den Lärm gemeldet hat).
* Die lärmtechnischen Anforderungen der Bgld. Heizungs- und Klimaanlagenverordnung selbst: ob sie eingehalten werden,
  ist Eingabe.
* Ob die Ursache der erhöhten Lärmemissionen feststellbar ist und ob Maßnahmen die Einhaltung sicher gewährleisten:
  Wertungen der Behörde.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 35a Bgld. Heizungs- und Klimaanlagengesetz (Lärm von Wärmepumpe und Klimaanlage) | `sanierungsfrist_warmwasser`, `ohne_nachweis_keine_toleranz`, `laerm_zehn_prozent_grenze`

namespace AustrianLawLean.BgldHKG.Laerm

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag der geprüften Fassung des § 35a.
@key 20001217/p35a@LBG40023976/abs1/satz2
@key 20001217/p35a@LBG40023976/abs6/satz2
@key 20001217/p35a@LBG40023976/abs6/satz4
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz3: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz4: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz5: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz6: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs2: Umfang der Überprüfung und Schallpegelmessung nach dem Stand der Technik; das Ergebnis ist Eingabe (`Befund`).
@nicht-modelliert 20001217/p35a@LBG40023976/abs3: Pflicht zur Abhilfe nach nicht bestandener Überprüfung samt sinngemäßem § 32 Abs 5; ob Abs 3 die Einhaltung sichert, ist Eingabe (`Befund`).
@nicht-modelliert 20001217/p35a@LBG40023976/abs5/satz1: Nachweis der Reparatur binnen der Bescheidfrist und Kontrolle; fristgerecht und Kontrollergebnis sind Eingaben des Benützungsverbots.
@nicht-modelliert 20001217/p35a@LBG40023976/abs5/satz2: Nachweis der Reparatur binnen der Bescheidfrist und Kontrolle; fristgerecht und Kontrollergebnis sind Eingaben des Benützungsverbots.
@nicht-modelliert 20001217/p35a@LBG40023976/abs6/satz3: Beispiele für geeignete Unterlagen; ob der Nachweis erbracht ist, ist eine Wertung im `Befund`.
@nicht-modelliert 20001217/p35a@LBG40023976/abs7: Recht der Person mit Wahrnehmungen, auf eigene Kosten Unterlagen vorzulegen, mit Vorgehen nach Abs 3 bis 5; Verfahrensrecht, nicht Gegenstand. -/
def inkraft : Datum := ⟨2021, 9, 29⟩

/-- § 35a Abs 1: Außerordentliche Überprüfung nötig, wenn die Lärmemissionen Zweifel an der Funktion oder an der Einhaltung der Anforderungen aufkommen lassen. `zweifel` ist diese Wertung. `none` vor dem 29. September 2021.
@key 20001217/p35a@LBG40023976/abs1/satz1 -/
def ueberpruefungNoetig (tag : Datum) (klimaanlageOderWaermepumpe : Bool) (zweifel : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (Wertung.und (Wertung.ofBool klimaanlageOderWaermepumpe) zweifel)

/-- Ergebnis der Überprüfung, soweit § 35a Abs 4 und 6 daran anknüpfen. `ueberschreitungHundertstelProzent` ist die Überschreitung der lärmtechnischen Anforderungen in Hundertstel Prozent (`none`: nicht gemessen), `massnahmenNachweis` die Wertung, ob durch Unterlagen nachgewiesen ist, dass Maßnahmen nach Abs 3 nicht oder nur mit unverhältnismäßig großem Aufwand durchführbar wären. -/
structure Befund where
  ursacheFeststellbar : Wertung
  einhaltungGesichert : Wertung
  waermepumpeMitWarmwasser : Bool
  ueberschreitungHundertstelProzent : Option Nat
  massnahmenNachweis : Wertung
  deriving DecidableEq, Repr

/-- § 35a Abs 6 Satz 1: Die Behörde hat von einem Vorgehen nach Abs 4 abzusehen, wenn der Nachweis erbracht ist und die Anforderungen um nicht mehr als 10 Prozent überschritten werden. Ohne Messwert ist die Grenze nicht prüfbar (`offen`).
@key 20001217/p35a@LBG40023976/abs6/satz1 -/
def abzusehen (b : Befund) : Wertung :=
  Wertung.und b.massnahmenNachweis
    (match b.ueberschreitungHundertstelProzent with
     | none => .offen
     | some p => Wertung.ofBool (decide (p ≤ 1000)))

/-- § 35a Abs 4 Satz 1: Die Voraussetzung, dass sich die Ursache nicht feststellen lässt und auch ein Vorgehen nach Abs 3 die Einhaltung nicht mit Sicherheit gewährleistet. Der Wortlaut nennt „Lässt sich […] die Ursache […] nicht feststellen und lässt sich auch durch ein Vorgehen im Sinne des Abs. 3 nicht mit Sicherheit gewährleisten“: beides muss zutreffen. -/
def voraussetzungAbs4 (b : Befund) : Wertung :=
  Wertung.und (Wertung.nicht b.ursacheFeststellbar) (Wertung.nicht b.einhaltungGesichert)

/-- § 35a Abs 4 und 6: Setzt die Behörde eine Frist für Reparatur, Sanierung oder Stilllegung? Nein bei der Wärmepumpe mit Warmwasserbereitung (Abs 4 Satz 2) und wenn nach Abs 6 abzusehen ist. `none` vor dem 29. September 2021.
@key 20001217/p35a@LBG40023976/abs4 -/
def sanierungsfrist (tag : Datum) (b : Befund) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (Wertung.und (Wertung.ofBool (!b.waermepumpeMitWarmwasser))
    (Wertung.und (voraussetzungAbs4 b) (Wertung.nicht (abzusehen b))))

/-- § 35a Abs 4 Satz 1: „eine Frist von längstens acht Wochen“, also höchstens 56 Tage. -/
def fristZulaessig (tage : Nat) : Bool := decide (tage ≤ 56)

/-- § 35a Abs 5 Satz 3: Benützungsverbot, wenn der Auftrag nicht fristgerecht erfüllt wird, eine Kontrolle den Mangel nicht oder nicht ordnungsgemäß behoben findet oder die Behebung ausdrücklich verweigert wird. Nach Abs 6 Satz 3 ist es aufzuheben, wenn dessen Voraussetzungen vorliegen. Nach Abs 4 Satz 3 gilt § 32 Abs 6 sinngemäß, der während der Heizsaison ohne Gefahr in Verzug kein Benützungsverbot zulässt; wie sich das zum ‚unverzüglich‘ des Abs 5 verhält, sagt das Gesetz nicht (dann `offen`).
@key 20001217/p35a@LBG40023976/abs5/satz3 -/
def benuetzungsverbot (nichtFristgerecht kontrolleNegativ verweigert : Bool) (abs6 : Wertung)
    (heizsaison gefahrInVerzug : Bool) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool (nichtFristgerecht || kontrolleNegativ || verweigert)) (Wertung.nicht abs6))
    (if heizsaison && !gefahrInVerzug then .offen else .ja)

/-- Wärmepumpe mit Warmwasserbereitung: nach § 35a Abs 4 Satz 2 wird nie eine Frist gesetzt, ab dem 29. September 2021. -/
theorem sanierungsfrist_warmwasser (tag : Datum) (b : Befund) (h : Datum.lt tag inkraft = false)
    (hw : b.waermepumpeMitWarmwasser = true) : sanierungsfrist tag b = some .nein := by
  simp [sanierungsfrist, h, hw, Wertung.ofBool, Wertung.und]

/-- Ohne den Nachweis nach § 35a Abs 6 gibt es kein Absehen, gleich wie gering die Überschreitung ist. Ausgewiesen: entfaltet die Definition. -/
theorem ohne_nachweis_keine_toleranz (b : Befund) (h : b.massnahmenNachweis = .nein) : abzusehen b = .nein := by
  simp [abzusehen, h, Wertung.und]

/-- § 35a Abs 6: Mit Nachweis wird bei genau 10 Prozent abgesehen, bei 10,01 Prozent nicht. -/
theorem laerm_zehn_prozent_grenze :
    abzusehen ⟨.nein, .nein, false, some 1000, .ja⟩ = .ja ∧ abzusehen ⟨.nein, .nein, false, some 1001, .ja⟩ = .nein := by
  decide

/-- § 35a Abs 4: Die Frist darf 56 Tage betragen, nicht 57. -/
theorem frist_acht_wochen : fristZulaessig 56 = true ∧ fristZulaessig 57 = false := by decide

/-- § 35a Abs 4 Satz 1: Ist die Ursache feststellbar, gibt es keine Frist nach Abs 4 (dann greift Abs 3). -/
theorem ursache_bekannt_keine_frist (tag : Datum) (b : Befund) (h : Datum.lt tag inkraft = false)
    (hu : b.ursacheFeststellbar = .ja) : sanierungsfrist tag b = some .nein := by
  unfold sanierungsfrist voraussetzungAbs4
  rw [hu]
  cases b.waermepumpeMitWarmwasser <;> simp [h, Wertung.ofBool, Wertung.und, Wertung.nicht]

example : ueberpruefungNoetig ⟨2027, 1, 15⟩ true .ja = some .ja := by decide
example : ueberpruefungNoetig ⟨2027, 1, 15⟩ false .ja = some .nein := by decide
example : ueberpruefungNoetig ⟨2021, 9, 28⟩ true .ja = none := by decide
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, false, some 3000, .nein⟩ = some .ja := by decide
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, false, some 800, .ja⟩ = some .nein := by decide
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, false, none, .ja⟩ = some .offen := by decide
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, true, some 3000, .nein⟩ = some .nein :=
  sanierungsfrist_warmwasser _ _ (by decide) rfl
example : benuetzungsverbot true false false .nein false false = .ja := by decide
example : benuetzungsverbot false false false .nein true false = .nein := by decide
example : benuetzungsverbot true false false .ja false false = .nein := by decide
example : benuetzungsverbot true false false .nein true false = .offen := by decide
example : benuetzungsverbot true false false .nein true true = .ja := by decide

end AustrianLawLean.BgldHKG.Laerm
