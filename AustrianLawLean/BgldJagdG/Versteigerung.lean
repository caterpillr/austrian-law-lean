import AustrianLawLean.BgldJagdG.Jagdausschuss
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jagdgesetz 2017: Anzeige der Verpachtung, öffentliche Versteigerung, Jagdverwaltung (§§ 37, 38, 41 bis 46)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 28. Dezember 2026. Burgenländisches Jagdgesetz 2017, StF LGBl. Nr. 24/2017,
Gesetzesnummer 20001124. Dokumentnummern: § 37 (`LBG40026683`, seit 4. 7. 2024), § 38 (`LBG40024530`, seit 2. 3. 2022), § 41
(`LBG40018929`), § 42 (`LBG40018930`), § 43 (`LBG40018931`), § 44 (`LBG40023479`), § 45 (`LBG40018933`), § 46 (`LBG40018934`),
§ 170 (`LBG40026698`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 37 Abs 1 (Auszug):** „[…] nach Ablauf der in § 36 Abs. 2 angeführten Frist mit allen Unterlagen unter Vorlage der Beschlüsse gemäß §
  32 Abs. 1 und § 36 Abs. 2 binnen fünf Werktagen der Bezirksverwaltungsbehörde formlos anzuzeigen.“
* **§ 37 Abs 2 (Auszug):** „Die Bezirksverwaltungsbehörde hat binnen acht Wochen ab Einlangen der Anzeige den Beschluss oder die
  Beschlüsse gemäß Abs. 1 aufzuheben, wenn dieser oder diese nicht den Bestimmungen dieses Gesetzes […] entspricht oder entsprechen.“
* **§ 37 Abs 4 (Auszug):** „Der Jagdausschuss kann binnen acht Wochen nach Rechtskraft des Bescheides, mit dem der Beschluss des
  Jagdausschusses aufgehoben wurde, eine weitere Verpachtung im Wege des freien Übereinkommens vornehmen.“ […] „Wird auch dieser Beschluss
  aufgehoben, ist die Jagd öffentlich zu versteigern.“
* **§ 38 Abs 1 (Auszug):** „[…] an diejenige Person zu verpachten, die das höchste Anbot stellt, wobei jedoch Anbote solcher Bieterinnen
  und Bieter, die nach den Bestimmungen der §§ 33, 34 und 35 zur Pachtung nicht zugelassen sind, außer Betracht zu bleiben haben.“
* **§ 41 Abs 2 (Auszug):** „Als Bieterin oder Bieter ist nur zuzulassen, wer das Leggeld ordnungsgemäß erlegt hat.“
* **§ 41 Abs 4 (Auszug):** „[…] insbesondere der letzte Ruf nach einer längeren, mindestens zehn Minuten währenden Pause zu erfolgen.“
* **§ 41 Abs 6 (Auszug):** „Wird jedoch das in den Pachtbedingungen festgelegte Mindestanbot (Ausrufpreis) nicht erreicht und meldet sich
  trotz dreimaligen Ausrufes desselben keine Bieterin und kein Bieter, so ist die Versteigerung als ergebnislos abzubrechen.“
* **§ 42 Abs 1 (Auszug):** „[…] innerhalb von vier Wochen nach dem Tag der Zuschlagerteilung der Bezirksverwaltungsbehörde anzuzeigen.“
* **§ 42 Abs 2 (Auszug):** „Die Bezirksverwaltungsbehörde hat binnen acht Wochen ab Einlangen der Anzeige (Abs. 1) den erfolgten
  Zuschlag außer Kraft zu setzen und eine neuerliche Versteigerung anzuordnen, wenn bei der Versteigerung die Bestimmungen dieses
  Gesetzes […] nicht eingehalten wurden.“
* **§ 43 Abs 2 (Auszug):** „Die öffentliche Versteigerung des Genossenschaftsjagdgebietes ist jedoch spätestens innerhalb dreier Monate nach
  Beginn der Jagdperiode neuerlich vorzunehmen […]“
* **§ 45 Abs 1 (Auszug):** „Mit Schluss jedes Jagdjahres ist die Abrechnung vorzunehmen und von dem Jagdausschuss innerhalb des Monats
  Februar in ortsüblicher Weise kundzumachen.“
* **§ 45 Abs 3 (Auszug):** „[…] die die Zahlung binnen zweier Wochen nach Rechtskraft des Zahlungsauftrages zu Handen der Obfrau oder des
  Obmannes des Jagdausschusses zu leisten haben […]“
* **§ 45 Abs 5 (Auszug):** „[…] sind binnen vier Wochen nach der Kundmachung bzw. Zustellung bei der Obfrau oder dem Obmann des
  Jagdausschusses einzubringen […]“
* **§ 46:** „Die Pächterin oder der Pächter hat der Jagdgenossenschaft binnen zwei Wochen nach Rechtswirksamkeit der Anzeige der
  Verpachtung die durch die Verpachtung erwachsenen Kosten zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:** Fristen ab einem Ereignis, die den 22. März bis 30. April 2020 berühren, sind `offen` statt `nein` (COVID-19-VwBG; nicht
Bestimmung für Bestimmung geprüft). Ein Ereignis vor dem Auslöser der Frist gibt `none`. Bei der Beschwerde beim Obmann zählt der Postlauf
wie bei der Wahlanfechtung (`Jagdausschuss.anbringenFrist`): nur bei der Aufgabe rechtzeitig ist `offen`.

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2017 in Kraft (§ 170 Abs 1); davor geben die Funktionen mit einem Tag `none`. § 37 erhielt in der Fassung seit
4. Juli 2024 das Wort ‚formlos‘ (Fassung zum 1. Juni 2017 verglichen, sonst gleich). § 38 sprach in der Fassung zum 1. Juni 2017 in Abs 2
vom ‚vorletzten Halbjahr‘ der Jagdperiode für die Pachtbedingungen; das betrifft keine Funktion hier. § 44 erhielt nur weibliche Formen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: „JagdG Bgld 2017“ mit § 38 (VwGH, Rechtssätze): 0 Treffer. Die übrigen Bestimmungen dieses Moduls wurden nicht einzeln abgefragt. Das belegt nicht, dass es
keine Entscheidung gibt.

## Befunde

* **Ohne zugelassenes Gebot ab dem Ausrufpreis gibt es keinen Zuschlag; sonst ist er das höchste zugelassene Gebot (`zuschlag_hoechstes`,
  `zuschlag_ist_gebot`).** Höhere Gebote nicht zugelassener Bieterinnen und Bieter zählen nicht.
* **Schweigen der Behörde innerhalb von acht Wochen führt zur Kundmachung, dass kein Aufhebungsgrund erkannt wurde
  (`ohne_aufhebung_kundmachung`).**

## Nicht modelliert

* § 37 Abs 2 letzter Satz (Zustellung an Widersprechende), § 38 Abs 2 (Muster der Pachtbedingungen).
* § 41 Abs 1, 3, 4 Sätze 1 bis 4 (Ablauf), Abs 5 (Losentscheid), Abs 7 bis 11 (Niederschrift, Leggeld, Verordnung).
* § 42 Abs 3 bis 4 (Zuschlag an die nächste Bieterin, Beschwerde; Ermessen).
* § 44 (Bestellung und Abberufung der Jagdverwalterin oder des Jagdverwalters), § 45 Abs 2, 4 und 6.
* § 39 (verbotene Vereinbarungen) und § 40 (`AustrianLawLean.BgldJagdG.Pacht.terminZulaessig`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37 bis 46 Burgenländisches Jagdgesetz 2017: Anzeige, Aufhebung in acht Wochen, Zuschlag an das höchste zugelassene Gebot, Jagdverwaltung, Abrechnung | `zuschlag_hoechstes`, `zuschlag_ist_gebot`, `ohne_aufhebung_kundmachung`

namespace AustrianLawLean.BgldJagdG.Versteigerung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfristAnhaengig covidNeubeginn)

/-- Frist von `tage` Tagen ab `ereignis` für eine Handlung am Tag `tag`: freier Endtag offen, welche Regel; Frühjahr 2020 `offen` statt
    `nein`. `none` für eine Handlung vor dem Ereignis. -/
def fristTage (ereignis : Datum) (tage : Nat) (tag : Datum) : Option Wertung :=
  if Datum.lt tag ereignis then none
  else some (antragsfristAnhaengig ereignis (ereignis.plusTage tage) (covidNeubeginn.plusTage tage) tag)

/-- § 170 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2017, 5, 1⟩

/-- § 37 Abs 1: Anzeige binnen fünf Werktagen nach Ablauf der Widerspruchsfrist. `werktage`: Werktage, die seit dem Ablauf bis zur Anzeige
    vergangen sind; der Aufrufer zählt sie (ob der Samstag mitzählt, sagt § 37 nicht). -/
def anzeigeRechtzeitig (werktage : Nat) : Bool := decide (werktage ≤ 5)

/-- § 37 Abs 2 und 3: Stand nach der Anzeige. -/
inductive Pruefstand where
  /-- Acht Wochen laufen noch. -/
  | offenBeiBehoerde
  /-- Die Beschlüsse wurden fristgerecht aufgehoben. -/
  | aufgehoben
  /-- Keine Aufhebung: Die Obfrau oder der Obmann hat zwei Wochen an der Amtstafel kundzumachen. -/
  | kundzumachen
  deriving DecidableEq, Repr

/-- § 37 Abs 2 und 3: `einlangen` der Anzeige, `heute`, und ob die Behörde fristgerecht aufgehoben hat. Am letzten Tag der acht Wochen läuft die
    Frist noch. `erklaert`: Die Behörde hat erklärt, dass keine Aufhebungsgründe vorliegen. Eine Verschiebung eines freien Endtags rechnet die Funktion nicht (`none` in der Woche danach, wenn nicht aufgehoben). -/
def nachAnzeige (einlangen heute : Datum) (aufgehobenFristgerecht erklaert : Bool) : Option Pruefstand :=
  if Datum.lt einlangen giltAb then none
  else if aufgehobenFristgerecht then some .aufgehoben
  else if erklaert then some .kundzumachen
  else if Datum.le heute (einlangen.plusTage 56) then some .offenBeiBehoerde
  else if Datum.lt heute (einlangen.plusTage 63) then none
  else some .kundzumachen

/-- § 37 Abs 4: Weitere freihändige Verpachtung binnen acht Wochen nach Rechtskraft des Aufhebungsbescheids. `aufhebungen`: wie viele
    Beschlüsse bisher aufgehoben wurden; nach der zweiten Aufhebung ist zu versteigern. -/
def neuerFreihaendigerBeschluss (aufhebungen : Nat) (rechtskraft beschluss : Datum) : Option Wertung :=
  if Datum.lt rechtskraft giltAb then none
  else if decide (aufhebungen = 1) then fristTage rechtskraft 56 beschluss
  else if decide (2 ≤ aufhebungen) then some nein
  else none

/-- § 38 Abs 1 und § 41 Abs 2: ein Gebot. `zugelassen`: nach §§ 33 bis 35 zur Pachtung zugelassen; `leggeld`: das Leggeld ist ordnungsgemäß
    erlegt. -/
structure Gebot where
  betrag : Nat
  zugelassen : Bool
  leggeld : Bool
  deriving DecidableEq, Repr

/-- § 38 Abs 1, § 41 Abs 2: zählt das Gebot (und erreicht den Ausrufpreis)? -/
def zaehlt (ausrufpreis : Nat) (g : Gebot) : Bool := g.zugelassen && g.leggeld && decide (ausrufpreis ≤ g.betrag)

/-- § 38 Abs 1 und § 41 Abs 6: der Betrag des Zuschlags, `none` bei ergebnisloser Versteigerung. -/
def zuschlag (ausrufpreis : Nat) : List Gebot → Option Nat
  | [] => none
  | g :: rest =>
    if zaehlt ausrufpreis g then
      match zuschlag ausrufpreis rest with
      | some b => some (max g.betrag b)
      | none => some g.betrag
    else zuschlag ausrufpreis rest

/-- § 41 Abs 4: Der letzte Ruf braucht davor eine Pause von mindestens zehn Minuten. -/
def letzterRufZulaessig (pauseMinuten : Nat) : Bool := decide (10 ≤ pauseMinuten)

/-- § 42 Abs 1: Anzeige binnen vier Wochen nach dem Zuschlag. -/
def zuschlagAnzeigeRechtzeitig (zuschlagTag anzeige : Datum) : Option Wertung :=
  if Datum.lt zuschlagTag giltAb then none else fristTage zuschlagTag 28 anzeige

/-- § 42 Abs 2: Darf die Behörde den Zuschlag noch außer Kraft setzen? Nur bei Verletzung der Vorschriften und binnen acht Wochen ab
    Einlangen der Anzeige. -/
def zuschlagAufhebbar (einlangen heute : Datum) (vorschriftenVerletzt : Bool) : Option Wertung :=
  if Datum.lt einlangen giltAb then none
  else (fristTage einlangen 56 heute).map (und (ofBool vorschriftenVerletzt))

/-- Was nach einer Versteigerung ohne Zuschlag geschieht. -/
inductive NachErfolglos where
  /-- § 42 Abs 5 Satz 1: neuerliche Versteigerung mit von der Behörde festgesetztem Ausrufpreis. -/
  | neuVersteigern
  /-- § 42 Abs 5 Satz 2 und § 43: Jagdverwalterin oder Jagdverwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- § 42 Abs 5 und § 43 Abs 1: `versuch` zählt die erfolglosen Versteigerungen. Auf festgestellten Vorpachtrechten (§ 16) wird keine
    Verwaltung bestellt, ebenso wenig, wenn die Jagd im freien Übereinkommen verpachtet wurde (`none`: Weg dann nicht hier geregelt). -/
def nachErfolglos (versuch : Nat) (vorpachtrecht freihaendigVerpachtet : Bool) : Option NachErfolglos :=
  if versuch = 0 || freihaendigVerpachtet then none
  else if versuch = 1 then some .neuVersteigern
  else if vorpachtrecht then none
  else some .verwalter

/-- § 43 Abs 2: Die neuerliche Versteigerung bei Verwaltung innerhalb dreier Monate nach dem ersten Tag `beginn` der Jagdperiode. -/
def wiederversteigerungRechtzeitig (beginn termin : Datum) : Option Wertung :=
  if Datum.lt beginn giltAb then none else some (rechtzeitigAvgOderArt5 (beginn.plusMonate 3) termin)

/-- § 45 Abs 1: Kundmachung der Abrechnung im Februar nach dem Jagdjahr (§ 12 Abs 2: Kalenderjahr). Ist der letzte Februartag frei, ist bis zum
    verschobenen Ende offen. -/
def abrechnungKundgemacht (jagdjahr : Nat) (kundmachung : Datum) : Option Wertung :=
  let jahr := jagdjahr + 1
  let letzter : Datum := ⟨jahr, 2, if jahr % 4 = 0 ∧ (jahr % 100 ≠ 0 ∨ jahr % 400 = 0) then 29 else 28⟩
  if jagdjahr < 2017 then none
  else some (if Datum.lt kundmachung ⟨jahr, 2, 1⟩ then nein
    else if Datum.le kundmachung letzter then ja
    else if rechtzeitigAvgOderArt5 letzter kundmachung = nein then nein
    else offen)

/-- § 45 Abs 3 und § 46: Zahlung binnen zweier Wochen (Zahlungsauftrag nach Rechtskraft, Verpachtungskosten nach Rechtswirksamkeit). -/
def zahlungRechtzeitig (ab zahlung : Datum) : Option Wertung :=
  if Datum.lt ab giltAb then none else fristTage ab 14 zahlung

/-- § 45 Abs 5: Beschwerde gegen Abrechnung oder Zahlungsauftrag binnen vier Wochen beim Obmann; `aufgabe`: Tag der Aufgabe zur Post. -/
def abrechnungsbeschwerdeRechtzeitig (kundmachung eingang : Datum) (aufgabe : Option Datum) : Option Wertung :=
  Jagdausschuss.anbringenFrist kundmachung 28 eingang aufgabe

/-! ## Sätze -/

example : anzeigeRechtzeitig 5 = true ∧ anzeigeRechtzeitig 6 = false := by decide

/-- § 37 Abs 2 und 3: Anzeige am 4. März 2030: bis 29. April liegt die Sache bei der Behörde, die folgende Woche lässt das Modell offen,
    ab 6. Mai ist kundzumachen. -/
theorem pruefung_acht_wochen :
    nachAnzeige ⟨2030, 3, 4⟩ ⟨2030, 4, 29⟩ false false = some .offenBeiBehoerde ∧ nachAnzeige ⟨2030, 3, 4⟩ ⟨2030, 4, 30⟩ false false = none ∧
    nachAnzeige ⟨2030, 3, 4⟩ ⟨2030, 5, 6⟩ false false = some .kundzumachen ∧ nachAnzeige ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ true false = some .aufgehoben ∧
    nachAnzeige ⟨2030, 3, 4⟩ ⟨2030, 3, 14⟩ false true = some .kundzumachen := by
  decide +kernel

/-- § 37 Abs 3: Ohne Aufhebung ist spätestens nach neun Wochen kundzumachen. -/
theorem ohne_aufhebung_kundmachung (e h : Datum) (he : Datum.lt e giltAb = false) (h56 : Datum.le h (e.plusTage 56) = false)
    (h63 : Datum.lt h (e.plusTage 63) = false) : nachAnzeige e h false false = some .kundzumachen := by
  simp [nachAnzeige, he, h56, h63]

example : nachAnzeige ⟨2030, 3, 4⟩ ⟨2030, 6, 1⟩ false false = some .kundzumachen :=
  ohne_aufhebung_kundmachung _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- § 37 Abs 4: ein zweiter freihändiger Beschluss binnen acht Wochen; nach der zweiten Aufhebung keiner mehr. -/
theorem zweiter_beschluss :
    neuerFreihaendigerBeschluss 1 ⟨2030, 3, 4⟩ ⟨2030, 4, 29⟩ = some ja ∧
    neuerFreihaendigerBeschluss 1 ⟨2030, 3, 4⟩ ⟨2030, 4, 30⟩ = some nein ∧
    neuerFreihaendigerBeschluss 2 ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ = some nein ∧
    neuerFreihaendigerBeschluss 0 ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ = none := by decide +kernel

/-- § 38 Abs 1: Das höhere Gebot eines Nichtzugelassenen oder ohne Leggeld zählt nicht; unter dem Ausrufpreis ist die Versteigerung
    ergebnislos; genau der Ausrufpreis genügt. -/
theorem zuschlag_beispiele_bgld_jagd :
    zuschlag 1000 [⟨1200, true, true⟩, ⟨5000, false, true⟩, ⟨4000, true, false⟩] = some 1200 ∧
    zuschlag 1000 [⟨999, true, true⟩] = none ∧ zuschlag 1000 [⟨1000, true, true⟩] = some 1000 ∧ zuschlag 1000 [] = none := by decide

/-- § 38 Abs 1: Kein zählendes Gebot ist höher als der Zuschlag, und wenn ein Gebot zählt, gibt es einen Zuschlag. -/
theorem zuschlag_hoechstes (ausruf : Nat) : ∀ (l : List Gebot) (g : Gebot), g ∈ l → zaehlt ausruf g = true →
    ∃ b, zuschlag ausruf l = some b ∧ g.betrag ≤ b
  | [], _, h, _ => by cases h
  | x :: rest, g, h, hz => by
    rcases List.mem_cons.mp h with rfl | hr
    · simp only [zuschlag, hz, ite_true]
      cases hc : zuschlag ausruf rest with
      | none => exact ⟨g.betrag, rfl, Nat.le_refl _⟩
      | some b => exact ⟨max g.betrag b, rfl, Nat.le_max_left _ _⟩
    · obtain ⟨b, hb, hle⟩ := zuschlag_hoechstes ausruf rest g hr hz
      unfold zuschlag
      split
      · simp only [hb]
        exact ⟨max x.betrag b, rfl, Nat.le_trans hle (Nat.le_max_right _ _)⟩
      · exact ⟨b, hb, hle⟩

/-- § 38 Abs 1: Der Zuschlag ist der Betrag eines zählenden Gebots. -/
theorem zuschlag_ist_gebot (ausruf : Nat) : ∀ (l : List Gebot) (b : Nat), zuschlag ausruf l = some b →
    ∃ g ∈ l, zaehlt ausruf g = true ∧ g.betrag = b
  | [], _, h => by simp [zuschlag] at h
  | x :: rest, b, h => by
    unfold zuschlag at h
    split at h
    · rename_i hx
      split at h
      · rename_i c hc
        obtain ⟨g, hg, hz, he⟩ := zuschlag_ist_gebot ausruf rest c hc
        injection h with h
        by_cases hm : c ≤ x.betrag
        · exact ⟨x, List.mem_cons_self, hx, by omega⟩
        · exact ⟨g, List.mem_cons_of_mem _ hg, hz, by omega⟩
      · injection h with h
        exact ⟨x, List.mem_cons_self, hx, h⟩
    · obtain ⟨g, hg, hz, he⟩ := zuschlag_ist_gebot ausruf rest b h
      exact ⟨g, List.mem_cons_of_mem _ hg, hz, he⟩

example : ∃ b, zuschlag 10 [⟨11, true, true⟩, ⟨20, true, true⟩] = some b ∧ 11 ≤ b :=
  zuschlag_hoechstes 10 _ ⟨11, true, true⟩ (by simp) (by decide)

example : ∃ g ∈ [(⟨11, true, true⟩ : Gebot), ⟨20, true, true⟩], zaehlt 10 g = true ∧ g.betrag = 20 :=
  zuschlag_ist_gebot 10 _ 20 (by decide)

example : letzterRufZulaessig 10 = true ∧ letzterRufZulaessig 9 = false := by decide

/-- § 42 Abs 1 und 2: vier Wochen zur Anzeige, acht Wochen zur Aufhebung. -/
theorem zuschlag_fristen :
    zuschlagAnzeigeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 1⟩ = some ja ∧ zuschlagAnzeigeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 2⟩ = some nein ∧
    zuschlagAufhebbar ⟨2030, 3, 4⟩ ⟨2030, 4, 29⟩ true = some ja ∧ zuschlagAufhebbar ⟨2030, 3, 4⟩ ⟨2030, 4, 30⟩ true = some nein ∧
    zuschlagAufhebbar ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ false = some nein := by decide +kernel

/-- § 42 Abs 5 und § 43 Abs 1: erst neu versteigern, dann verwalten, außer auf Vorpachtrechten. -/
theorem erfolglos_folge :
    nachErfolglos 1 false false = some .neuVersteigern ∧ nachErfolglos 2 false false = some .verwalter ∧ nachErfolglos 2 true false = none ∧
    nachErfolglos 2 false true = none ∧ nachErfolglos 0 false false = none := by decide

/-- § 43 Abs 2: bis 1. April 2030 (ein Montag). -/
theorem drei_monate :
    wiederversteigerungRechtzeitig ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ = some ja ∧ wiederversteigerungRechtzeitig ⟨2030, 1, 1⟩ ⟨2030, 4, 2⟩ = some nein := by decide +kernel

/-- § 45 Abs 1: im Februar des Folgejahres. -/
theorem abrechnung_februar :
    abrechnungKundgemacht 2030 ⟨2031, 2, 28⟩ = some ja ∧ abrechnungKundgemacht 2030 ⟨2031, 3, 1⟩ = some nein ∧
    abrechnungKundgemacht 2026 ⟨2027, 3, 1⟩ = some offen ∧
    abrechnungKundgemacht 2030 ⟨2030, 2, 28⟩ = some nein ∧
    abrechnungKundgemacht 2030 ⟨2031, 3, 4⟩ = some nein := by decide

/-- § 45 Abs 3 und 5, § 46: zwei und vier Wochen. -/
theorem kosten_fristen :
    zahlungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 18⟩ = some ja ∧ zahlungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 19⟩ = some nein ∧
    abrechnungsbeschwerdeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 1⟩ none = some ja ∧
    abrechnungsbeschwerdeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 2⟩ none = some nein ∧
    abrechnungsbeschwerdeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 2⟩ (some ⟨2030, 4, 1⟩) = some offen := by decide +kernel

/-- Vor dem Auslöser keine Antwort; Frühjahr 2020 offen. -/
example : neuerFreihaendigerBeschluss 1 ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ = none ∧ zuschlagAnzeigeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ = none ∧
    zuschlagAufhebbar ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ true = none ∧ zahlungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ = none ∧
    zahlungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 4⟩ = some offen ∧ zahlungRechtzeitig ⟨2019, 3, 4⟩ ⟨2019, 5, 4⟩ = some nein := by
  decide +kernel

/-- Letzter Tag und Tag danach: acht, vier und zwei Wochen. -/
example : neuerFreihaendigerBeschluss 1 ⟨2030, 3, 5⟩ ⟨2030, 4, 30⟩ = some .ja ∧
    neuerFreihaendigerBeschluss 1 ⟨2030, 3, 5⟩ ⟨2030, 5, 1⟩ = some .nein ∧
    zuschlagAnzeigeRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 4, 2⟩ = some .ja ∧
    zuschlagAnzeigeRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 4, 3⟩ = some .nein ∧
    zuschlagAufhebbar ⟨2030, 3, 5⟩ ⟨2030, 4, 30⟩ true = some .ja ∧
    zuschlagAufhebbar ⟨2030, 3, 5⟩ ⟨2030, 5, 1⟩ true = some .nein ∧
    zahlungRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 3, 19⟩ = some .ja ∧
    zahlungRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 3, 20⟩ = some .nein ∧
    abrechnungsbeschwerdeRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 4, 2⟩ none = some .ja ∧
    abrechnungsbeschwerdeRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 4, 3⟩ none = some .nein := by decide +kernel

end AustrianLawLean.BgldJagdG.Versteigerung
