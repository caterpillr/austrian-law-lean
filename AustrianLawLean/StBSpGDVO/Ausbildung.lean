import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Bergsportgesetz-Durchführungsverordnung: Ausbildungsdauer, Eignungstest und Prüfungsergebnis (§§ 7, 8, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Stand 29. Dezember 2026 (Gesetzesnummer 20001769, Zitat „StBSpG-DVO“). Die Verordnung
gilt in diesem Wortlaut seit ihrer Kundmachung am 13. November 2023 (§ 45, `LST40031441`); eine frühere Fassung gibt es nicht.
Die Paragraphen dieses Moduls: § 7 (`LST40031403`), § 8 (`LST40031404`), § 12 (`LST40031408`).

Zitate (wörtlich):
* **§ 7**: „Die Gesamtdauer des Ausbildungslehrganges hat mindestens 90 Tage zu betragen. Davon umfasst die Ausbildung zur Berg- und
  Schiführeranwärterin/zum Berg- und Schiführeranwärter mindestens 60 Tage und die weiterführende Ausbildung zur Berg- und
  Schiführerin/zum Berg- und Schiführer zusätzlich mindestens 30 Tage.“
* **§ 8 Abs 1**: „Vor Zulassung zur Ausbildung gemäß § 5 ist eine Eignungsprüfung über die notwendigen Fertigkeiten für einen
  erfolgreichen Besuch des Ausbildungslehrganges abzulegen. Diese umfasst einen in Summe mindestens 5-tägigen Winter- und
  Sommereignungstest.“
* **§ 8 Abs 2 Z 1**: „Aufstieg: 1000 Höhenmeter mit Tourenschi innerhalb von 1 Stunde und 45 Minuten;“
* **§ 12 Abs 2**: „Die Prüfung gilt als „mit Erfolg bestanden“, wenn die Leistungen des Prüflings in keinem Prüfungsgegenstand mit
  „nicht genügend“ beurteilt wurde.“
* **§ 12 Abs 4**: „Wurde die Leistung in einem Prüfungsgegenstand mit „nicht genügend“ beurteilt, so kann die Prüfung in diesem
  Prüfungsgegenstand höchstens zweimal wiederholt werden. Wurde die Leistung in mehr als einem Prüfungsgegenstand mit „nicht
  genügend“ beurteilt, so ist die gesamte Prüfung zu wiederholen.“

RIS-Judikatur: Eine Suche nach dem Titel im Topic-Index ergab keinen Rechtssatz (Vwgh, Lvwg, Vfgh); eine eigene Abfrage nach
Normen ist nicht gemacht.

## Geltungsbeginn

Gelesen: § 45 (Inkrafttreten mit dem Tag der Kundmachung, 13. November 2023). Eine frühere Fassung gibt es nicht; ein Stichtag vor
diesem Tag ergibt `folgeAm` `none` (keine Aussage; die Verordnung galt nicht). Die übrigen Funktionen dieses Moduls (`dauerOk`,
`eignungstestOk`, `aufstiegOk`, `folge`) kennen keinen Stichtag und gelten für den Wortlaut dieser Fassung. Übergangsbestimmungen gibt es nicht.

## Annahmen und Lesarten

1. **„Tage“ (§ 7)** sind Ausbildungstage. Der Text sagt nicht, ob ein Tag mit Teilnahme am Vormittag gilt; das Modell zählt Tage als
   Zahlen, die die Stelle liefert (Eingabe).
2. **„Davon … zusätzlich“ (§ 7)**: Die weiterführende Ausbildung kommt zu den 60 Tagen der Anwärterausbildung hinzu. Daraus folgt die
   Gesamtdauer von 90 Tagen; der Satz über 90 Tage ist deshalb nicht zusätzlich geprüft, sondern folgt (Satz unten).
3. **„innerhalb von 1 Stunde und 45 Minuten“ (§ 8 Abs 2 Z 1)**: Lesart „nicht länger als“ (105 Minuten sind noch innerhalb). Der
   Text sagt nicht, ob Pausen oder Zeitnahme zählen; die Zeit ist eine Eingabe.
4. **§ 12 Abs 4 „höchstens zweimal wiederholt“**: Gezählt werden die bisherigen Wiederholungen dieses Gegenstandes. Ist die Zahl 2
   erreicht, folgt keine weitere Wiederholung dieses Gegenstandes (`folge`, Wiederholung nach der Einzelprüfung).
5. **Nach einer Gesamtwiederholung** (§ 12 Abs 4 Satz 3 Z 1 regelt den Fall, dass die Leistung bei dieser Wiederholungsprüfung nur in
   einem Gegenstand mit ‚nicht genügend‘ bewertet wird; dann kann die Prüfung in diesem Gegenstand noch einmal wiederholt werden):
   Ob ‚diese Wiederholungsprüfung‘ die Gesamtwiederholung meint und ob die Zählung je Gegenstand dabei neu beginnt, sagt der Text
   nicht. Für den Fall ‚ein Gegenstand nicht genügend‘ nach einer Gesamtwiederholung gibt `folgeNachGesamt` daher `offen`.

## Nicht modelliert

* § 7 Aufbau in Abschnitten; § 8 Abs 2 Z 2 bis 4 und Abs 3 (Schitechnik, Eisklettern, Felsklettern, Tourenbericht): Grade und Mengen
  des Eignungstests, nicht modelliert (eigener Schritt; § 8 Abs 3 Z 5 nennt Mengen an Touren und Höhen).
* §§ 1 bis 6, 9 bis 11, 13 bis 41 außer den modellierten §§ 7, 8, 12 (Lehrgänge, Prüfung, Anerkennung, Abzeichen): Lehrstoff,
  Ausschreibung, Zulassung. § 10 Abs 2 verweist auf § 4 StBSpG (nicht gelesen) und § 6 Abs 2 (Praxis, hier nicht modelliert).
* § 11 (Prüfung, Protokoll) und § 12 Abs 1 und 3 (Notenstufen, Zeugnis): Verfahren.
* §§ 34 bis 41 (Anerkennung): eigener Schritt, Lehrgänge nach dem Bundessportakademiengesetz.
* §§ 2, 42, 43, 44, 45: in `StBSpGDVO/Nachweise.lean`.

## Sätze
-/

namespace AustrianLawLean.StBSpGDVO.Ausbildung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten am 13. November 2023 (§ 45). -/
def fassungAb : Datum := ⟨2023, 11, 13⟩

/-- Die Beurteilungsstufen des § 12 Abs 1. -/
inductive Note where
  | sehrGut
  | gut
  | befriedigend
  | genuegend
  | nichtGenuegend
  deriving DecidableEq, Repr

/-- § 7 Satz 2 und 3: Anwärterausbildung mindestens 60 Tage, weiterführende Ausbildung zusätzlich mindestens 30 Tage. -/
def dauerOk (anwaerter weiterfuehrend : Nat) : Bool :=
  60 ≤ anwaerter && 30 ≤ weiterfuehrend

/-- § 8 Abs 1: der Eignungstest umfasst „in Summe“ (Winter- und Sommertest zusammen) mindestens fünf Tage. -/
def eignungstestOk (tage : Nat) : Bool :=
  5 ≤ tage

/-- § 8 Abs 2 Z 1 (Lesart „nicht länger als“): 1000 Höhenmeter mit Tourenschi innerhalb von 105 Minuten. -/
def aufstiegOk (hoehenmeter minuten : Nat) : Bool :=
  1000 ≤ hoehenmeter && minuten ≤ 105

/-- Das Ergebnis der Prüfung nach § 12 Abs 2 und 4. -/
inductive Folge where
  /-- Keine Leistung ist „nicht genügend“: „mit Erfolg bestanden“ (§ 12 Abs 2). -/
  | bestanden
  /-- Genau ein Gegenstand ist „nicht genügend“, und er darf noch wiederholt werden (§ 12 Abs 4 Satz 1). -/
  | gegenstandWiederholen
  /-- Mehr als ein Gegenstand ist „nicht genügend“: die gesamte Prüfung ist zu wiederholen (§ 12 Abs 4 Satz 2). -/
  | ganzeWiederholen
  /-- Genau ein Gegenstand ist „nicht genügend“, er ist bereits zweimal wiederholt worden (§ 12 Abs 4). -/
  | keineWiederholungMehr
  /-- Ein Gegenstand „nicht genügend“ nach einer Gesamtwiederholung: Der Text sagt nicht, ob § 12 Abs 4 Satz 3 Z 1 die Zählung
  fortführt (Kopf, Nr. 5). -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Beurteilung: die Note des Gegenstandes und die Zahl der bisherigen Wiederholungen dieses Gegenstandes. -/
abbrev Beurteilung := Note × Nat

/-- § 12 Abs 2 und 4: die Folge der Beurteilungen einer Einzelprüfung (ohne vorherige Gesamtwiederholung). Eine leere Liste ist
„bestanden“ nur im Sinne von „kein nicht genügend“; `folgeAm` gibt dafür `none`. -/
def folge (bs : List Beurteilung) : Folge :=
  match bs.filter (fun p => p.1 == Note.nichtGenuegend) with
  | [] => .bestanden
  | [(_, r)] => if r < 2 then .gegenstandWiederholen else .keineWiederholungMehr
  | _ => .ganzeWiederholen

/-- § 12 Abs 4 Satz 3 nach einer Gesamtwiederholung: genau ein Gegenstand „nicht genügend“ ist `offen` (Kopf, Nr. 5). Sonst wie `folge`. -/
def folgeNachGesamt (bs : List Beurteilung) : Folge :=
  match bs.filter (fun p => p.1 == Note.nichtGenuegend) with
  | [_] => .offen
  | _ => folge bs

/-- § 12 Abs 2 und 4 mit Stichtag: vor dem Inkrafttreten keine Aussage (`none`). -/
def folgeAm (stichtag : Datum) (bs : List Beurteilung) : Option Folge :=
  if Datum.lt stichtag fassungAb || bs.isEmpty then none else some (folge bs)

/-! ## Sätze -/

/-- **Satz (Gesamtdauer folgt aus den Teildauern):** Sind die Anwärterausbildung mit mindestens 60 und die weiterführende mit
mindestens 30 Tagen zusammen vorgesehen, dann hat der Lehrgang mindestens 90 Tage (§ 7 Satz 1). -/
theorem gesamt_mindestens_90 (a w : Nat) (h : dauerOk a w = true) : 90 ≤ a + w := by
  unfold dauerOk at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- **Satz (Eignungstest):** Ein Test von weniger als fünf Tagen erfüllt § 8 Abs 1 nicht, ein Test von fünf Tagen erfüllt ihn. -/
theorem eignungstest_grenze : eignungstestOk 4 = false ∧ eignungstestOk 5 = true := by
  decide

/-- **Satz (Bestehen ohne „nicht genügend“):** Die Prüfung ist bestanden, wenn in keinem Gegenstand „nicht genügend“ steht. -/
theorem bestanden_ohne_nicht_genuegend (bs : List Beurteilung) (h : bs.filter (fun p => p.1 == Note.nichtGenuegend) = []) :
    folge bs = .bestanden := by
  unfold folge
  rw [h]

/-- **Satz (zwei Gegenstände: Gesamtwiederholung):** Sind zwei Gegenstände „nicht genügend“, ist die gesamte Prüfung zu wiederholen,
unabhängig von der bisherigen Zahl der Wiederholungen und unabhängig von weiteren Gegenständen (§ 12 Abs 4 Satz 2). -/
theorem zwei_nicht_genuegend_ganze (a b : Beurteilung) (rest : List Beurteilung)
    (ha : a.1 = Note.nichtGenuegend) (hb : b.1 = Note.nichtGenuegend) :
    folge (a :: b :: rest) = .ganzeWiederholen := by
  simp [folge, ha, hb]

/-- Beispiel (Stichtag): am Tag vor der Kundmachung gibt es kein Ergebnis, am Tag der Kundmachung schon. -/
example : folgeAm ⟨2023, 11, 12⟩ [] = none := by decide

example : folgeAm ⟨2023, 11, 13⟩ [(Note.gut, 0)] = some .bestanden := by decide

/-! ## Beispiele -/

/-- Beispiel (bestanden): nur „genügend“ und besser. -/
example : folge [(Note.gut, 0), (Note.genuegend, 0), (Note.befriedigend, 0)] = .bestanden := by decide

/-- Beispiel (eine Wiederholung): ein Gegenstand „nicht genügend“ beim ersten Antritt. -/
example : folge [(Note.gut, 0), (Note.nichtGenuegend, 0)] = .gegenstandWiederholen := by decide

/-- Beispiel (zweite Wiederholung noch erlaubt): ein Gegenstand, der bereits einmal wiederholt wurde. -/
example : folge [(Note.nichtGenuegend, 1)] = .gegenstandWiederholen := by decide

/-- Beispiel (keine Wiederholung mehr): dieser Gegenstand ist bereits zweimal wiederholt worden. -/
example : folge [(Note.nichtGenuegend, 2)] = .keineWiederholungMehr := by decide

/-- Beispiel (ganze Prüfung): zwei Gegenstände „nicht genügend“. -/
example : folge [(Note.nichtGenuegend, 0), (Note.nichtGenuegend, 0)] = .ganzeWiederholen := by decide

/-- Beispiel (Dauer): 60 plus 30 Tage sind genau das Mindestmaß. -/
example : dauerOk 60 30 = true := by decide

/-- Beispiel (Dauer): 59 Anwärtertage genügen nicht, auch wenn die weiterführende Ausbildung 40 Tage hat. -/
example : dauerOk 59 40 = false := by decide

/-- Beispiel (Dauer): 29 weiterführende Tage genügen nicht, auch wenn die Anwärterausbildung 60 Tage hat. -/
example : dauerOk 60 29 = false := by decide

/-- Beispiel (nach Gesamtwiederholung): ein einzelner Gegenstand ist offen, zwei sind wieder die ganze Prüfung. -/
example : folgeNachGesamt [(Note.nichtGenuegend, 0)] = .offen := by decide

example : folgeNachGesamt [(Note.nichtGenuegend, 0), (Note.nichtGenuegend, 0)] = .ganzeWiederholen := by decide

/-- Beispiel (Stichtag, leere Beurteilung): ohne Beurteilung gibt es kein Ergebnis. -/
example : folgeAm ⟨2024, 1, 1⟩ [] = none := by decide

/-- Beispiel (Aufstieg): 105 Minuten sind noch innerhalb von 1 Stunde und 45 Minuten, 106 nicht. -/
example : aufstiegOk 1000 105 = true ∧ aufstiegOk 1000 106 = false := by decide

end AustrianLawLean.StBSpGDVO.Ausbildung
