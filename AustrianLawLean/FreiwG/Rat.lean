import AustrianLawLean.Grundlagen.Fristende

/-!
# Österreichischer Freiwilligenrat (§§ 28, 31 bis 34 FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 28 (`NOR40254781`), § 31 (`NOR40254783`), § 32 (`NOR40254784`), § 33
(`NOR40137464`, seit 1. 6. 2012), § 34 (`NOR40137465`, seit 1. 6. 2012). Frühere Fassungen, im RIS gelesen:
§ 31 (`NOR40198302`), § 32 (`NOR40137463`), beide bis 31. 8. 2023.

Zitate:
* **§ 32 Abs 3 FreiwG:** „Es erfolgt keine Bestellung, solange das Vorschlagsrecht der zuständigen Stellen nicht
  ausgeübt wird.“
* **§ 32 Abs 4 FreiwG:** „ist die Geschäftsstelle beim Bundesministerium für Soziales, Gesundheit, Pflege und
  Konsumentenschutz innerhalb von zwei Monaten nach dem Ausscheiden vom betreffenden Vorschlagsberechtigten bzw.
  von der vorschlagsberechtigten Stelle hievon zu informieren und gleichzeitig ein neues Mitglied (Ersatzmitglied)
  vorzuschlagen.“
* **§ 33 Abs 1 FreiwG:** „Die Sitzungen des Österreichischen Freiwilligenrates werden vom Vorsitz nach Bedarf
  einberufen, mindestens aber einmal im Jahr. Der Österreichische Freiwilligenrat ist auch dann einzuberufen, wenn
  mindestens ein Drittel der Mitglieder dies unter schriftlicher Bekanntgabe des Verhandlungsgegenstandes
  beantragt.“
* **§ 34 FreiwG:** „Der Österreichische Freiwilligenrat ist beschlussfähig, wenn nach ordnungsgemäß erfolgter
  Einladung aller Mitglieder mindestens die Hälfte der Mitglieder (Ersatzmitglieder) anwesend ist.“ …
  „Der Österreichische Freiwilligenrat fasst seine Beschlüsse mit der Mehrheit der anwesenden Mitglieder.“

## Geltungsbeginn

§§ 31 bis 34 in der geltenden Fassung: §§ 31 und 32 seit 1. 9. 2023 (§ 46 Abs 16), §§ 33 und 34 unverändert seit
1. 6. 2012 (Abs 1). § 32 Abs 5 hatte bis 31. 8. 2023 nur die Z 1 bis 3 (`NOR40137463`); `zuEntheben` nimmt deshalb
den Stichtag. `nachnominierungRechtzeitig` rechnet nur ein Ausscheiden ab dem 1. 9. 2023.

## Lesarten

* **Mehrheit der Anwesenden:** mehr als die Hälfte der Anwesenden stimmt zu; eine Enthaltung zählt damit wie eine
  Gegenstimme (**Lesart** des Wortlauts „Mehrheit der anwesenden Mitglieder“).
* **Anwesend** zählt Mitglieder und an ihrer Stelle anwesende Ersatzmitglieder; mehr Anwesende als Mitglieder sind
  eine unmögliche Eingabe, dann ist der Rat im Modell nicht beschlussfähig.
* **Zwei Monate (§ 32 Abs 4):** ab dem Tag des Ausscheidens, Ende nach der Regel des Zivilrechts in
  `Grundlagen.Fristende` (**Analogie**: Die Stellen sind zum Teil Körperschaften öffentlichen Rechts; keine
  Bestimmung nennt die Fristenrechnung).
* **„Mindestens aber einmal im Jahr“** wird nicht gerechnet (Kalenderjahr oder zwölf Monate sagt der Text nicht).
* **Vernachlässigung und Wegfall der Voraussetzungen (§ 32 Abs 5 Z 3 und 4)** sind Wertungen.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG §31"` und `"FreiwG §34"` bei Justiz, VwGH und BVwG (je 0 Treffer). Keine
Rechtsprechung gefunden.

## Befunde

* **Keine Funktionsdauer mehr (`funktionsdauer_entfallen`).** Bis 31. 8. 2023 wurden die Mitglieder „für eine
  Funktionsdauer von fünf Jahren“ bestellt (`NOR40137463`); die geltende Fassung nennt keine Dauer. Entfallen ist
  auch die Verringerung der Mitgliederzahl, wenn Vorschläge ausbleiben.
* **Ein Beschluss braucht mehr als ein Viertel aller Mitglieder (`beschluss_mehr_als_ein_viertel`).** Aus
  ‚mindestens die Hälfte anwesend‘ und ‚Mehrheit der Anwesenden‘ folgt das; bei 20 Mitgliedern genügen sechs
  Stimmen, wenn 10 oder 11 anwesend sind; fünf genügen nie (`viertel_scharf`).

## Nicht modelliert

* Ziele und Aufgaben (§§ 29, 30), die Sitzzahl (§ 31 nennt „je eine Vertretung aller Bundesministerien“ und
  Vertretungen aus den Bereichen der Z 3 ohne Zahl), die Repräsentativität der vorschlagenden Organisationen
  (§ 31 Z 3 Satz 2 und 3), Ersatzmitglieder, Unentgeltlichkeit, die Vorschlagsberechtigten (§ 32 Abs 2), Sitzungen
  nicht öffentlich und Fachleute (§ 33 Abs 2 und 3), Geschäftsführung (§ 35).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31 bis 34 FreiwG | `beschluss_mehr_als_ein_viertel`, `viertel_scharf`, `funktionsdauer_entfallen`

namespace AustrianLawLean.FreiwG.Rat

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende

/-! ## Mitglieder (§ 31 Z 3) -/

/-- Die in § 31 Z 3 genannten Bereiche der Freiwilligentätigkeit. -/
inductive Bereich where
  /-- Freie Wohlfahrt. -/
  | freieWohlfahrt
  /-- Gemeinnützige und soziale Dienste. -/
  | sozialeDienste
  /-- Familien. -/
  | familien
  /-- Frauen. -/
  | frauen
  /-- Bildung. -/
  | bildung
  /-- Arbeit mit Kindern und Jugendlichen. -/
  | kinderJugend
  /-- Kultur. -/
  | kultur
  /-- Umwelt-, Natur- und Tierschutz. -/
  | umwelt
  /-- Sport. -/
  | sport
  /-- Rettungs- und Katastrophendienste. -/
  | rettung
  /-- Selbsthilfe. -/
  | selbsthilfe
  /-- Behindertenarbeit. -/
  | behindertenarbeit
  /-- Migration. -/
  | migration
  /-- Integration (erst seit 1. 9. 2023 genannt). -/
  | integration
  /-- Freiwilligenzentren. -/
  | freiwilligenzentren
  /-- Netzwerk Freiwilligenkoordination (erst seit 1. 9. 2023 genannt). -/
  | netzwerkKoordination
  deriving DecidableEq, Repr

/-- Nennt die am Tag geltende Fassung des § 31 Z 3 den Bereich? Vor dem 1. 1. 2018 (dort nicht gelesen) `none`. -/
def nennt (stichtag : Datum) (b : Bereich) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2023, 9, 1⟩ then
    some (b != .integration && b != .netzwerkKoordination)
  else some true

example : nennt ⟨2023, 8, 31⟩ .integration = some false ∧ nennt ⟨2023, 9, 1⟩ .integration = some true ∧
    nennt ⟨2023, 8, 31⟩ .netzwerkKoordination = some false ∧ nennt ⟨2023, 8, 31⟩ .migration = some true ∧
    nennt ⟨2017, 12, 31⟩ .sport = none ∧ nennt ⟨2018, 1, 1⟩ .sport = some true := by decide

/-! ## Bestellung und Ausscheiden (§ 32) -/

/-- § 32 Abs 1 in der Fassung bis 31. 8. 2023: Funktionsdauer in Jahren; seit 1. 9. 2023 nennt der Text keine
    (`none`). Vor dem Inkrafttreten (1. 6. 2012) ebenfalls `none`. -/
def funktionsdauerJahre (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2012, 6, 1⟩ stichtag && Datum.lt stichtag ⟨2023, 9, 1⟩ then some 5 else none

/-- **Satz:** Die fünfjährige Funktionsdauer gilt bis 31. August 2023. -/
theorem funktionsdauer_entfallen :
    funktionsdauerJahre ⟨2012, 6, 1⟩ = some 5 ∧ funktionsdauerJahre ⟨2023, 8, 31⟩ = some 5 ∧
    funktionsdauerJahre ⟨2023, 9, 1⟩ = none ∧ funktionsdauerJahre ⟨2012, 5, 31⟩ = none := by decide

/-- § 32 Abs 3 (geltende Fassung): Darf bestellt werden? Ohne ausgeübtes Vorschlagsrecht nein. `true` heißt nur:
    Abs 3 steht nicht entgegen. -/
def keinHindernisAbs3 (vorschlagsrechtAusgeuebt : Bool) : Bool := vorschlagsrechtAusgeuebt

/-- § 32 Abs 3 in der Fassung bis 31. 8. 2023: Mitgliederzahl, solange nach zwei Monaten nicht vorgeschlagen ist. -/
def mitgliederzahlBis2023 (soll nichtVorgeschlagen : Nat) : Nat := soll - nichtVorgeschlagen

example : keinHindernisAbs3 false = false ∧ keinHindernisAbs3 true = true ∧ mitgliederzahlBis2023 30 2 = 28 := by
  decide

/-- Ab diesem Tag gilt die geltende Fassung des § 32 (§ 46 Abs 16). -/
def zaehlbar (tag : Datum) : Bool := Datum.le ⟨2023, 9, 1⟩ tag

/-- § 32 Abs 4: Information und neuer Vorschlag am Tag `meldung`, nach dem Ausscheiden am Tag `ausgeschieden`. -/
def nachnominierungRechtzeitig (k : Fristkalender) (ausgeschieden meldung : Datum) : Option Wertung :=
  if zaehlbar ausgeschieden && zaehlbar meldung then
    some ((Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate ausgeschieden 2))).rechtzeitig
      (Datum.toTag meldung))
  else none

/-- Zwei Monate: ausgeschieden am 31. 12. 2025, rechnerisches Ende am 28. 2. 2026 (Samstag), also am 2. 3. 2026. -/
theorem nachnominierung_monatsende :
    nachnominierungRechtzeitig kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    nachnominierungRechtzeitig kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    nachnominierungRechtzeitig kalender2026 ⟨2023, 8, 31⟩ ⟨2023, 9, 30⟩ = none := by decide

/-- Die Gründe des § 32 Abs 5. -/
structure Enthebungsgruende where
  /-- Z 1: Das Mitglied beantragt die Enthebung. -/
  eigenerAntrag : Bool
  /-- Z 2: Die vorschlagende Stelle beantragt die Enthebung. -/
  antragDerStelle : Bool
  /-- Z 3: Vernachlässigung der Aufgaben (Wertung). -/
  vernachlaessigung : Wertung := .offen
  /-- Z 4: Die Voraussetzungen fallen weg (Wertung). -/
  voraussetzungenWeg : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 32 Abs 5: Ist das Mitglied am Tag `stichtag` zu entheben („hat … zu entheben“)? Ein Antrag genügt, gleich wie
    die Wertungen ausfallen. Z 4 (Wegfall der Voraussetzungen) gibt es erst seit dem 1. 9. 2023; vor dem 1. 6. 2012
    `none`. -/
def Enthebungsgruende.zuEntheben (stichtag : Datum) (g : Enthebungsgruende) : Option Wertung :=
  if Datum.lt stichtag ⟨2012, 6, 1⟩ then none
  else some (
    if g.eigenerAntrag || g.antragDerStelle then .ja
    else Wertung.oder g.vernachlaessigung
      (if Datum.lt stichtag ⟨2023, 9, 1⟩ then .nein else g.voraussetzungenWeg))

/-- Ein Antrag bindet, auch wenn nichts vorgeworfen wird. -/
theorem antrag_genuegt (t : Datum) (g : Enthebungsgruende) (ht : Datum.lt t ⟨2012, 6, 1⟩ = false)
    (h : g.eigenerAntrag = true ∨ g.antragDerStelle = true) : g.zuEntheben t = some .ja := by
  rcases h with h | h <;> simp [Enthebungsgruende.zuEntheben, ht, h]

/-- Nur der Wegfall der Voraussetzungen: seit 1. 9. 2023 ein Grund, davor nicht. -/
def nurWegfall : Enthebungsgruende :=
  { eigenerAntrag := false, antragDerStelle := false, vernachlaessigung := .nein, voraussetzungenWeg := .ja }

example : nurWegfall.zuEntheben ⟨2023, 8, 31⟩ = some .nein ∧ nurWegfall.zuEntheben ⟨2023, 9, 1⟩ = some .ja ∧
    nurWegfall.zuEntheben ⟨2012, 5, 31⟩ = none := by decide

example : ({ eigenerAntrag := false, antragDerStelle := false } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ =
      some .offen ∧
    ({ eigenerAntrag := false, antragDerStelle := false, vernachlaessigung := .nein,
       voraussetzungenWeg := .nein } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ = some .nein ∧
    ({ eigenerAntrag := false, antragDerStelle := false, vernachlaessigung := .ja,
       voraussetzungenWeg := .nein } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ = some .ja ∧
    ({ eigenerAntrag := true, antragDerStelle := false } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ = some .ja ∧
    ({ eigenerAntrag := false, antragDerStelle := true } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ =
      some .ja := by decide

/-! ## Sitzungen und Beschlüsse (§§ 33, 34) -/

/-- § 33 Abs 1 Satz 2: Muss der Rat auf Antrag einberufen werden? Mindestens ein Drittel der Mitglieder, mit
    schriftlicher Bekanntgabe des Gegenstandes. -/
def einberufungPflicht (antragsteller mitglieder : Nat) (schriftlichMitGegenstand : Bool) : Bool :=
  schriftlichMitGegenstand && 0 < mitglieder && antragsteller ≤ mitglieder && mitglieder ≤ 3 * antragsteller

example : einberufungPflicht 7 20 true = true ∧ einberufungPflicht 6 20 true = false ∧
    einberufungPflicht 7 21 true = true ∧ einberufungPflicht 7 20 false = false ∧
    einberufungPflicht 21 20 true = false ∧ einberufungPflicht 0 0 true = false := by decide

/-- § 34 Abs 1: beschlussfähig nach ordnungsgemäßer Einladung aller und Anwesenheit von mindestens der Hälfte. -/
def beschlussfaehig (ordnungsgemaessGeladen : Bool) (mitglieder anwesend : Nat) : Bool :=
  ordnungsgemaessGeladen && 0 < mitglieder && anwesend ≤ mitglieder && mitglieder ≤ 2 * anwesend

/-- § 34 Abs 1 und 2: Ist ein Beschluss gefasst? `zustimmend` sind die zustimmenden Anwesenden. -/
def beschlossen (ordnungsgemaessGeladen : Bool) (mitglieder anwesend zustimmend : Nat) : Bool :=
  beschlussfaehig ordnungsgemaessGeladen mitglieder anwesend && zustimmend ≤ anwesend &&
    anwesend < 2 * zustimmend

/-- **Satz (mehr als ein Viertel):** Kein Beschluss kommt ohne die Zustimmung von mehr als einem Viertel aller
    Mitglieder zustande. -/
theorem beschluss_mehr_als_ein_viertel (g : Bool) (m a j : Nat) (h : beschlossen g m a j = true) :
    m < 4 * j := by
  simp [beschlossen, beschlussfaehig, Bool.and_eq_true] at h
  omega

/-- Die Schranke ist scharf: 20 Mitglieder, 10 anwesend, 6 dafür; mit 5 Stimmen geht es bei keiner Anwesenheit. -/
theorem viertel_scharf :
    beschlossen true 20 10 6 = true ∧ beschlossen true 20 10 5 = false ∧ beschlossen true 20 9 6 = false ∧
    beschlossen false 20 10 6 = false ∧ beschlossen true 20 21 11 = false ∧ beschlossen true 20 10 11 = false := by
  decide

example : ∀ a, beschlossen true 20 a 5 = false := by
  intro a
  cases h : beschlossen true 20 a 5
  · rfl
  · have := beschluss_mehr_als_ein_viertel true 20 a 5 h; omega

end AustrianLawLean.FreiwG.Rat
