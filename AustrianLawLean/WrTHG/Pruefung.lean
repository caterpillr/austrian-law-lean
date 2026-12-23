import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Hundeführscheinverordnung: Theorieteil, drei Praxismodule und der verpflichtende Hundeführschein

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (Landesrecht Wien), CC BY 4.0. Verordnung der Wiener Landesregierung über
Inhalt und Absolvierung eines Hundeführscheins (Wiener Hundeführscheinverordnung), LGBl. Nr. 59/2005, zuletzt geändert durch
ABl. Nr. 25/2023, auf Grund des § 8 Abs 8 Wiener Tierhaltegesetz: § 1 (`LWI40003947`), § 2 (`LWI40016052`), § 5 (`LWI40003951`),
§ 6a (`LWI40003953`).

**Geltungsbeginn:** §§ 2 und 6 in dieser Fassung seit 23. Juni 2023, §§ 1, 5 und 6a seit 1. Juli 2010; für Prüfungen davor ist nicht
modelliert.

## Zitate

* **§ 1:** „(1) Die Hundeführscheinprüfung besteht aus einem Theorieteil (§ 2) und einem Praxisteil (§§ 3 bis 5). Der Praxisteil
  besteht aus drei Modulen, die aufeinander aufbauen. Um den Praxisteil ablegen zu können, muss der Theorieteil positiv absolviert
  worden sein. (2) Die Hundeführscheinprüfung gilt als bestanden, wenn sowohl der Theorieteil als auch der Praxisteil positiv
  absolviert wurden. Der Praxisteil gilt als bestanden, wenn alle drei Module jeweils positiv absolviert wurden.“
* **§ 2 Abs 1 bis 3, Auszug:** „Die Prüfung zum Theorieteil erfolgt in Form eines Multiple-Choice-Tests, der zumindest 30 Fragen aus
  den nachfolgenden Bereichen zum Inhalt hat“; „Die Fragen zum Multiple-Choice-Test sind von der Prüferin oder dem Prüfer aus einem vom
  Magistrat der Stadt Wien ausgearbeiteten und bereitgestellten Fragenkatalog, der zumindest 150 Fragen umfassen muss, auszuwählen.“;
  „(3) Die Prüfung gilt als bestanden, wenn mindestens 80% der gestellten Fragen richtig beantwortet wurden.“
* **§ 5 Abs 3 und 4, Auszug:** „Die Auswahl der Aufgaben obliegt der Prüferin oder dem Prüfer, wobei mindestens vier Aufgaben gemäß
  Abs. 4. gestellt werden müssen. Je nach Anlassfall können auch mehr als vier Situationen, einzelne Situationen mehrfach oder
  zusätzliche Situationen abverlangt werden.“ Abs 4 nennt als Situationen „insbesondere“ unter anderem „Begegnung mit anderen Hunden, –
  Begegnung mit Joggern und Joggerinnen, – Begegnung mit Radfahrern und Radfahrerinnen bzw. Inlineskatern und Inlineskaterinnen, –
  Begegnung mit Kinderwagen“ […] „Verhalten in einer Hundezone“ (vierzehn Situationen).
* **§ 6a Z 1:** „Bei der Auswahl der Aufgaben des Moduls III (§ 5 Abs. 3) müssen jedenfalls die Aufgaben „Begegnung mit anderen
  Hunden“ und „Begegnung mit sich schnell bewegenden Menschen (zB Joggern und Joggerinnen)“ beinhaltet sein.“ (für den
  verpflichtenden Hundeführschein nach § 5a Wiener Tierhaltegesetz).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Hundeführscheinverordnung"` beim Verwaltungsgericht Wien (2 Treffer, 11. 12. 2026): keine
Entscheidung zur Bewertung des Theorieteils oder zur Auswahl der Aufgaben; die Treffer betreffen Aufträge nach § 8 Abs 5 und 7 und die
Strafe für mehrere Hunde. Keine Rechtsprechung zitiert.

## Befunde

* **80 % heißt: höchstens jede fünfte Frage falsch (`theorie_gdw_fehler`, `theorie_mindestens_richtig`):** Für jede Zahl gestellter
  Fragen ab 30 ist der Theorieteil genau dann bestanden, wenn die Zahl der falschen Antworten höchstens ein Fünftel der Fragen
  (abgerundet) ist; bei weniger als 30 Fragen oder mehr richtigen Antworten als Fragen gibt es kein Ergebnis (`theorie_ohne_ergebnis`); nötig sind mindestens vier Fünftel (aufgerundet) richtige. Bei den mindestens 30 Fragen sind das 24 richtige, höchstens 6
  falsche (`theorie_grenze_30`); bei 31 Fragen 25 richtige, ebenfalls höchstens 6 falsche: Eine Frage mehr kann die erlaubten Fehler
  gleich lassen (`theorie_grenze_31`).
* **Ohne Theorie und alle drei Module kein Hundeführschein (`hundefuehrschein_bestanden_gdw`).**
* **Modul III beim verpflichtenden Hundeführschein (`modul3_beispiele`, `wiederholung_zaehlt_nicht`):** Mindestens vier verschiedene
  Situationen des § 5 Abs 4, darunter die Begegnung mit anderen Hunden und mit sich schnell bewegenden Menschen; dieselbe Situation
  viermal genügt nie (Lesart: verschiedene Situationen). Die Begegnung mit Joggern erfüllt das (als Beispiel genannt); ob die Begegnung mit Radfahrern oder Inlineskatern
  genügt, sagt § 6a Z 1 nicht ausdrücklich: Das ist eine Wertung (Parameter `radfahrer`); bleibt sie offen, ist das Ergebnis `offen`
  (`modul3_radfahrer_offen`), und das Ergebnis ist monoton in ihr (`modul3_monoton`).

**Annahmen:** (1) „mindestens 80% der gestellten Fragen“ wird ganzzahlig gerechnet: `5 × richtig ≥ 4 × gestellt`. (2) Die
vierzehn Situationen des § 5 Abs 4 sind als Aufzählung abgebildet, weitere („insbesondere“, „zusätzliche Situationen“) als `sonstige`.
(3) Die „mindestens vier Aufgaben gemäß Abs. 4“ sind vier verschiedene der vierzehn genannten Situationen; Wiederholungen und
zusätzliche Situationen kommen nach § 5 Abs 3 Satz 2 darüber hinaus (Lesart).

## Nicht modelliert

* Die Inhalte der Bereiche des Theorieteils (§ 2 Abs 1 Z 1 bis 3), die angemessene Zeit (§ 2 Abs 4), die Aufgaben der Module I und II
  (§§ 3, 4), die Bewertung der einzelnen Praxisaufgaben.
* Die Reihenfolge (§ 1 Abs 1 Satz 3: Praxisteil erst nach positiver Theorie): Das Modell nimmt die Ergebnisse, wie sie sind.
* Die Prüferinnen und Prüfer (§ 6 Abs 1, § 6a Z 2), die Bestätigung und die Zusatzkarte (§ 6 Abs 2, § 6a Z 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 5, 6a Wiener Hundeführscheinverordnung (Theorie mit 80 %, drei Module, Modul III beim verpflichtenden Hundeführschein) | `theorie_gdw_fehler`, `theorie_grenze_30`, `modul3_radfahrer_offen`

namespace AustrianLawLean.WrTHG.Pruefung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Theorieteil (§ 2) -/

/-- § 2 Abs 1: Der Multiple-Choice-Test hat zumindest 30 Fragen. -/
def fragenzahlZulaessig (gestellt : Nat) : Bool := decide (30 ≤ gestellt)

/-- § 2 Abs 2: Der Fragenkatalog des Magistrats umfasst zumindest 150 Fragen. -/
def katalogZulaessig (katalog : Nat) : Bool := decide (150 ≤ katalog)

/-- § 2 Abs 1 und 3: Bestanden, wenn mindestens 80 % der gestellten Fragen richtig beantwortet wurden (Annahme 1: `5 × richtig ≥ 4 ×
    gestellt`). `none`: weniger als 30 Fragen (keine Prüfung nach Abs 1) oder mehr richtige Antworten als Fragen. -/
def theorieBestanden (gestellt richtig : Nat) : Option Bool :=
  if fragenzahlZulaessig gestellt && decide (richtig ≤ gestellt) then some (decide (4 * gestellt ≤ 5 * richtig)) else none

/-- Mindestzahl richtiger Antworten: vier Fünftel der gestellten Fragen, aufgerundet. -/
def mindestensRichtig (gestellt : Nat) : Nat := (4 * gestellt + 4) / 5

/-- **Satz:** Für jede Zahl gestellter Fragen ab 30 und jede mögliche Zahl richtiger Antworten ist der Theorieteil genau dann
    bestanden, wenn mindestens `mindestensRichtig` Fragen richtig sind (vier Fünftel, aufgerundet). -/
theorem theorie_mindestens_richtig (gestellt richtig : Nat) (hg : 30 ≤ gestellt) (h : richtig ≤ gestellt) :
    theorieBestanden gestellt richtig = some true ↔ mindestensRichtig gestellt ≤ richtig := by
  simp [theorieBestanden, fragenzahlZulaessig, hg, h, mindestensRichtig]
  omega

/-- **Befund (§ 2 Abs 3): Höchstens jede fünfte Antwort darf falsch sein.** Für jede Zahl gestellter Fragen ab 30 und jede Zahl
    richtiger Antworten (höchstens so viele wie Fragen): bestanden genau dann, wenn die falschen Antworten höchstens ein Fünftel der
    Fragen (abgerundet) sind. -/
theorem theorie_gdw_fehler (gestellt richtig : Nat) (hg : 30 ≤ gestellt) (h : richtig ≤ gestellt) :
    theorieBestanden gestellt richtig = some true ↔ gestellt - richtig ≤ gestellt / 5 := by
  simp [theorieBestanden, fragenzahlZulaessig, hg, h]
  omega

/-- Grenze bei 30 Fragen (Mindestzahl nach § 2 Abs 1): 24 richtige (6 falsche) bestehen, 23 richtige nicht. -/
theorem theorie_grenze_30 :
    fragenzahlZulaessig 30 = true ∧ fragenzahlZulaessig 29 = false ∧
    theorieBestanden 30 24 = some true ∧ theorieBestanden 30 23 = some false ∧ mindestensRichtig 30 = 24 := by
  decide

/-- Kein Ergebnis bei 29 Fragen, ohne Fragen oder mit mehr richtigen Antworten als Fragen. -/
theorem theorie_ohne_ergebnis :
    theorieBestanden 29 29 = none ∧ theorieBestanden 0 0 = none ∧ theorieBestanden 30 31 = none ∧
    theorieBestanden 30 30 = some true := by
  decide

/-- Grenze bei 31 Fragen: 25 richtige bestehen, 24 nicht (24 von 31 sind 77,4 %); erlaubt sind wie bei 30 Fragen 6 falsche. -/
theorem theorie_grenze_31 :
    theorieBestanden 31 25 = some true ∧ theorieBestanden 31 24 = some false ∧ mindestensRichtig 31 = 25 ∧ 31 / 5 = 30 / 5 := by
  decide

/-- Beispiel zu `theorie_gdw_fehler`: 40 Fragen, 32 richtig, 8 falsch: bestanden (8 sind ein Fünftel von 40). -/
example : theorieBestanden 40 32 = some true := (theorie_gdw_fehler 40 32 (by decide) (by decide)).2 (by decide)

/-- Beispiel zu `theorie_mindestens_richtig`: Bei 35 Fragen braucht es 28 richtige; 27 genügen nicht. -/
example : mindestensRichtig 35 = 28 ∧ theorieBestanden 35 28 = some true ∧ theorieBestanden 35 27 = some false :=
  ⟨rfl, (theorie_mindestens_richtig 35 28 (by decide) (by decide)).2 (by decide), by decide⟩

/-- § 2 Abs 2: Grenze des Fragenkatalogs, 150 Fragen genügen, 149 nicht. -/
theorem katalog_grenze : katalogZulaessig 150 = true ∧ katalogZulaessig 149 = false := by decide

/-! ## Aufbau der Prüfung (§ 1) -/

/-- § 1 Abs 2: bestanden, wenn der Theorieteil und alle drei Module des Praxisteils positiv absolviert wurden. -/
def bestanden (theorie modul1 modul2 modul3 : Bool) : Bool := theorie && modul1 && modul2 && modul3

/-- § 1 Abs 2: Die Prüfung ist genau dann bestanden, wenn Theorie und jedes der drei Module bestanden sind (ausgewiesen: entfaltet
    die Definition). -/
theorem hundefuehrschein_bestanden_gdw (t m1 m2 m3 : Bool) :
    bestanden t m1 m2 m3 = true ↔ t = true ∧ m1 = true ∧ m2 = true ∧ m3 = true := by
  cases t <;> cases m1 <;> cases m2 <;> cases m3 <;> decide

/-- Beispiele: bestanden; ein Modul nicht bestanden; Theorie nicht bestanden. -/
example : bestanden true true true true = true ∧ bestanden true true false true = false ∧
    bestanden false true true true = false := by
  decide

/-! ## Modul III (§ 5, § 6a Z 1) -/

/-- Die Situationen des § 5 Abs 4 (vierzehn) und weitere (`sonstige`, „insbesondere“). -/
inductive Aufgabe where
  /-- „Begegnung mit anderen Hunden“. -/
  | andereHunde
  /-- „Begegnung mit Joggern und Joggerinnen“. -/
  | jogger
  /-- „Begegnung mit Radfahrern und Radfahrerinnen bzw. Inlineskatern und Inlineskaterinnen“. -/
  | radfahrerInlineskater
  /-- „Begegnung mit Kinderwagen“. -/
  | kinderwagen
  /-- „Begegnung mit Kindern“. -/
  | kinder
  /-- „Begegnung mit Menschen mit Gehhilfen“. -/
  | gehhilfen
  /-- „Warten vor einem Geschäft“. -/
  | wartenVorGeschaeft
  /-- „Fahren mit öffentlichen Verkehrsmitteln“. -/
  | oeffentlicheVerkehrsmittel
  /-- „Bewegung durch eine große Menschenmenge“. -/
  | menschenmenge
  /-- „Fahren mit einem Aufzug, in dem sich auch andere Menschen befinden“. -/
  | aufzug
  /-- „Begegnung mit Menschen ohne Ausweichmöglichkeit (zB Baustelle)“. -/
  | ohneAusweichmoeglichkeit
  /-- „Durchqueren eines Parks mit Kinder- und Ballspielplatz“. -/
  | park
  /-- „Verhalten gegenüber aufdringlichen Personen“. -/
  | aufdringlichePersonen
  /-- „Verhalten in einer Hundezone“. -/
  | hundezone
  /-- Eine weitere Situation („insbesondere“). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 6a Z 1: Ist die Aufgabe eine „Begegnung mit sich schnell bewegenden Menschen (zB Joggern und Joggerinnen)“? Jogger: `ja` (als
    Beispiel genannt). Radfahrer und Inlineskater: die Wertung `radfahrer` (naheliegend, aber nicht genannt). Eine weitere Situation
    (`sonstige`): `offen`. Die übrigen Situationen des § 5 Abs 4: `nein`. -/
def schnellBewegend (radfahrer : Wertung) : Aufgabe → Wertung
  | .jogger => .ja
  | .radfahrerInlineskater => radfahrer
  | .sonstige => .offen
  | _ => .nein

/-- Kommt in der Liste eine Aufgabe vor, die nach `schnellBewegend` `ja` (oder `offen`) ist? Kleene-`oder` über die Liste. -/
def enthaeltSchnell (radfahrer : Wertung) : List Aufgabe → Wertung
  | [] => .nein
  | a :: rest => Wertung.oder (schnellBewegend radfahrer a) (enthaeltSchnell radfahrer rest)

/-- § 5 Abs 3 Satz 1 (Annahme 3): Zahl der verschiedenen Situationen des § 5 Abs 4 in der Liste (ohne `sonstige`, Wiederholungen
    einmal gezählt). -/
def anzahlAbs4 (aufgaben : List Aufgabe) : Nat := ((aufgaben.filter (· != .sonstige)).eraseDups).length

/-- § 5 Abs 3 und § 6a Z 1: Sind die Aufgaben des Moduls III zulässig ausgewählt? Mindestens vier verschiedene Situationen des Abs 4
    (wird die Zahl nur mit weiteren Situationen `sonstige` erreicht, ist es `offen`, denn die Liste gilt „insbesondere“; reicht es auch
    so nicht, `nein`); beim verpflichtenden Hundeführschein (`verpflichtend`) außerdem die Begegnung mit anderen Hunden
    (feststehend) und eine Begegnung mit sich schnell bewegenden Menschen (Wertung, `enthaeltSchnell`; ob Radfahrer zählen, ist die
    Wertung `radfahrer`). -/
def modul3Zulaessig (radfahrer : Wertung) (verpflichtend : Bool) (aufgaben : List Aufgabe) : Wertung :=
  if anzahlAbs4 aufgaben + aufgaben.count .sonstige < 4 then .nein
  else if verpflichtend && !(aufgaben.contains .andereHunde) then .nein
  else Wertung.und (if anzahlAbs4 aufgaben < 4 then .offen else .ja)
    (if verpflichtend then enthaeltSchnell radfahrer aufgaben else .ja)

/-- Beispiele (Wertung `radfahrer` offen): Hunde, Jogger, Kinderwagen, Aufzug beim verpflichtenden Hundeführschein `ja`; nur drei
    Aufgaben `nein`; drei Situationen des Abs 4 und eine weitere `offen`; dreimal Hunde und Jogger `nein` (nur zwei verschiedene
    Situationen); ohne Begegnung mit anderen Hunden `nein`; beim freiwilligen Hundeführschein genügen vier verschiedene Situationen des
    Abs 4. Den Ausgang `offen` zeigt `modul3_radfahrer_offen`. -/
theorem modul3_beispiele :
    modul3Zulaessig .offen true [.andereHunde, .jogger, .kinderwagen, .aufzug] = .ja ∧
    modul3Zulaessig .offen true [.andereHunde, .jogger, .kinderwagen] = .nein ∧
    modul3Zulaessig .offen true [.andereHunde, .jogger, .kinderwagen, .sonstige] = .offen ∧
    modul3Zulaessig .offen true [.andereHunde, .andereHunde, .andereHunde, .jogger] = .nein ∧
    modul3Zulaessig .offen true [.jogger, .kinderwagen, .aufzug, .park] = .nein ∧
    modul3Zulaessig .offen true [.andereHunde, .kinder, .kinderwagen, .aufzug] = .nein ∧
    modul3Zulaessig .offen false [.kinder, .kinderwagen, .aufzug, .park] = .ja := by
  decide

/-- **Befund (§ 6a Z 1):** Ersetzt man die Jogger durch Radfahrer, hängt die Zulässigkeit an der Wertung `radfahrer`: offen bleibt sie
    offen, mit `ja` ist die Auswahl zulässig, mit `nein` nicht. Mit Joggern zusätzlich ist sie in jedem Fall `ja`. -/
theorem modul3_radfahrer_offen :
    modul3Zulaessig .offen true [.andereHunde, .radfahrerInlineskater, .kinderwagen, .aufzug] = .offen ∧
    modul3Zulaessig .ja true [.andereHunde, .radfahrerInlineskater, .kinderwagen, .aufzug] = .ja ∧
    modul3Zulaessig .nein true [.andereHunde, .radfahrerInlineskater, .kinderwagen, .aufzug] = .nein ∧
    modul3Zulaessig .offen true [.andereHunde, .radfahrerInlineskater, .jogger, .aufzug] = .ja := by
  decide

/-- **Satz (§ 5 Abs 3, Annahme 3): Dieselbe Situation viermal genügt nie**, für jede Situation, jede Wertung und jede Art des
    Hundeführscheins. -/
theorem wiederholung_zaehlt_nicht (w : Wertung) (v : Bool) (a : Aufgabe) (h : a ≠ .sonstige) :
    modul3Zulaessig w v [a, a, a, a] = .nein := by
  cases a <;> cases v <;> cases w <;> first | exact absurd rfl h | decide

/-- **Satz (Monotonie):** Für jede Liste und jede Art des Hundeführscheins ist die Zulässigkeit monoton in der Wertung `radfahrer`: Wer
    sie entscheidet, ändert kein schon feststehendes Ergebnis. -/
theorem modul3_monoton (v : Bool) (aufgaben : List Aufgabe) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => modul3Zulaessig w v aufgaben) := by
  intro w w' h
  have hs : ∀ l : List Aufgabe, Wertung.Verfeinert (enthaeltSchnell w l) (enthaeltSchnell w' l) := by
    intro l
    induction l with
    | nil => exact Wertung.verfeinert_refl _
    | cons a rest ih =>
      apply Wertung.oder_mono _ ih
      cases a <;> first | exact h | exact Wertung.verfeinert_refl _
  simp only [modul3Zulaessig]
  split
  · exact Wertung.verfeinert_refl _
  · split
    · exact Wertung.verfeinert_refl _
    · apply Wertung.und_mono (Wertung.verfeinert_refl _)
      split
      · exact hs aufgaben
      · exact Wertung.verfeinert_refl _

end AustrianLawLean.WrTHG.Pruefung
