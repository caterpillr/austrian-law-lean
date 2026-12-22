import AustrianLawLean.VOG.Antrag

/-!
# Allaussagen zu Antragsfrist und Leistungsbeginn (§ 10 Abs 1 und 1a VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz
(Gesetzesnummer `10008273`) § 10 (`NOR40218028`); der Wortlaut steht im Modul `AustrianLawLean.VOG.Antrag` und wird hier nicht neu abgeschrieben. Das Übergangsrecht (§ 16 Abs 22) steht ebenfalls dort.

Zitate (aus § 10 VOG, Wortlaut wie im Modul `AustrianLawLean.VOG.Antrag`):
* **§ 10 Abs 1 Satz 1:** „Leistungen nach § 2 dürfen nur von dem Monat an erbracht werden, in dem die Voraussetzungen hiefür erfüllt sind, sofern der Antrag binnen drei Jahren nach der Körperverletzung oder Gesundheitsschädigung (§ 1 Abs. 1) bzw. nach dem Tod des Opfers (§ 1 Abs. 4) gestellt wird.“
* **§ 10 Abs 1 Satz 2:** „Wird ein Antrag erst nach Ablauf dieser Frist gestellt, so sind die Leistungen nach § 2 Z 1, 2, 3 bis 7 und 9 mit Beginn des auf den Antrag folgenden Monates zu erbringen.“

## Rechtsprechung

Keine eigene. Zur Dreijahresfrist des Abs 1 und zu Abs 1a ist im Modul `AustrianLawLean.VOG.Antrag` keine Rechtsprechung des VwGH verzeichnet.

## Befunde

Das Modul `AustrianLawLean.VOG.Antrag` prüft `beginn` an Einzelfällen und beweist drei Aussagen. Hier kommen Aussagen für **alle** Eingaben dazu (Monate als ganze Zahlen ab einem gemeinsamen Bezugspunkt, wie dort; Annahme des Moduls: ‚binnen drei Jahren‘ nach `fristwahrung`: sicher bis zum 35. Monat, offen im 36. und 37.):

* **Vollständige Fallunterscheidung (`beginn_fallunterscheidung`):** `beginn` fällt für jeden Antrag unter mindestens einen von sieben Zweigen (der siebte, mit offener Frist, überschneidet sich mit dem der sicher gewahrten und dem des erfüllten Abs 1a): ohne Frist nach Abs 1 Satz 4 (Psychotherapiekosten nach § 4 Abs 5) gleich Monat der Voraussetzungen; sonst Abs 1a gleich Monat der Voraussetzungen (Lesart: Abs 1a nennt keinen Beginn); sonst bei Handlung vor 2020 `vorfassung`; sonst fristgerecht gleich Monat der Voraussetzungen; sonst eine Leistung der Satz-2-Liste gleich der spätere von Folgemonat des Antrags und Monat der Voraussetzungen; sonst `nichtGeregelt`; dazu bei offener Frist (36. oder 37. Monat nach dem Ereignis oder, bei Abs 1a, nach dem Ende des Strafverfahrens) Monat der Voraussetzungen oder `fristOffen`; wann welches herauskommt, ergibt sich aus der Definition von `beginn`, der Satz sagt es nicht.
* **Nie vor den Voraussetzungen (`nie_vor_voraussetzungen`):** Kein Antrag beginnt in einem Monat vor dem Monat der Voraussetzungen. Beim verspäteten Antrag ist das eine **Lesart:** Satz 2 verschiebt den Beginn, ersetzt aber nicht die Voraussetzungen des Satzes 1.
* **Fristfreiheit (`fristfrei_beginnt_mit_voraussetzungen`):** Kosten psychotherapeutischer Krankenbehandlung (§ 4 Abs 5) beginnen mit dem Monat der Voraussetzungen, gleich wann der Antrag kommt und wann die Handlung war (`vorfassung_gdw`: Die ältere Handlung betrifft nur die Frist). Die Krisenintervention steht in § 4a und hat diese Ausnahme nicht.
* **Der Antragsmonat innerhalb der Frist ist gleichgültig (`fristgerecht_antragsmonat_gleichgueltig`):** Zwei fristgerechte Anträge zur selben Leistung mit denselben Voraussetzungen beginnen im selben Monat.
* **Verspätet frühestens im Monat nach dem Antrag, und von zwei verspäteten Anträgen beginnt der spätere nie früher (`verspaetet_beginn_nach_antrag`, `verspaetet_beginn_monoton`):** Bei verspätetem Antrag einer Leistung der Satz-2-Liste ohne Abs 1a und ohne Fristfreiheit, Handlung ab 2020.
* **Abs 1a betrifft nur die Pauschale (`abs1a_nur_pauschale`, `abs1a_konkurriert_nicht_mit_satz2`):** Ist Abs 1a erfüllt, ist die Leistung die Pauschalentschädigung, und sie steht nicht in der Satz-2-Liste.
* **Die Grenze von Abs 1a im Monatsraster (`abs1a_grenze`):** 35 Monate nach dem Ende des Strafverfahrens ist der Antrag rechtzeitig, im 36. und 37. Monat offen (der Tag entscheidet), im 38. nicht mehr (bei sonst erfüllten Voraussetzungen).
* **`nichtGeregelt` genau dann (`nichtGeregelt_gdw`):** Verspäteter Antrag zu einer Handlung ab 2020, ohne Fristfreiheit, Abs 1a sicher nicht erfüllt, sicher versäumte Frist und Leistung außerhalb der Satz-2-Liste (im Modell Krisenintervention, Bestattungskosten, Pauschale).

Annahmen: Dieselben wie im Modul `AustrianLawLean.VOG.Antrag`; die Sätze gelten für die Modellierung dort, nicht unbeschränkt für das ganze Gesetz. Die Dreijahresfrist des Satz 1 gilt für Handlungen ab dem 1. Jänner 2020 (§ 16 Abs 22 Satz 2); frühere Handlungen entscheidet das Modell nicht.

## Nicht modelliert

* @nicht-modelliert p10/abs2: Ende und Ruhen der Hilfe, siehe `AustrianLawLean.VOG.Antrag`; hier nicht erweitert.
* @nicht-modelliert p10/abs1/satz3: Entscheidung von Amts wegen über die Zusatzleistung, siehe `AustrianLawLean.VOG.Antrag`.
* Frühere Fassungen des § 10 Abs 1 (Handlungen vor 2020).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 1 und 1a VOG (Allaussagen) | `beginn_fallunterscheidung`, `abs1a_grenze`, `nichtGeregelt_gdw`, `nie_vor_voraussetzungen`

namespace AustrianLawLean.VOG.AntragAllaussagen

open Leistungen Antrag

/-- **Satz (für jeden Antrag, vollständige Fallunterscheidung):** `beginn` ist eine der sieben Möglichkeiten.
    Ausgewiesen (Entfaltung von `beginn`): folgt durch Auffalten von `beginn`, der Satz macht die Rangfolge der Zweige
    (Abs 1 Satz 4, Abs 1a, § 16 Abs 22, Abs 1 Satz 1, Abs 1 Satz 2) für jeden Antrag sichtbar. Der Monat im Zweig des Abs 1a ist eine Lesart (Abs 1a nennt keinen Beginn). -/
theorem beginn_fallunterscheidung (a : Antrag) :
    (fristfrei a = true ∧ beginn a = .abMonat a.monatVoraussetzungen) ∨
    (fristfrei a = false ∧ abs1aErfuellt a = .ja ∧ beginn a = .abMonat a.monatVoraussetzungen) ∨
    (fristfrei a = false ∧ abs1aErfuellt a = .nein ∧ handlungAb2020 a.tattag = false ∧ beginn a = .vorfassung) ∨
    (fristfrei a = false ∧ abs1aErfuellt a ≠ .ja ∧ handlungAb2020 a.tattag = true ∧
      fristwahrung a.monatEreignis a.monatAntrag = .ja ∧ beginn a = .abMonat a.monatVoraussetzungen) ∨
    (fristfrei a = false ∧ abs1aErfuellt a = .nein ∧ handlungAb2020 a.tattag = true ∧
      fristwahrung a.monatEreignis a.monatAntrag = .nein ∧ beiVerspaetungZuErbringen a.leistung = true ∧
      beginn a = .abMonat (max (a.monatAntrag + 1) a.monatVoraussetzungen)) ∨
    (fristfrei a = false ∧ abs1aErfuellt a = .nein ∧ handlungAb2020 a.tattag = true ∧
      fristwahrung a.monatEreignis a.monatAntrag = .nein ∧ beiVerspaetungZuErbringen a.leistung = false ∧
      beginn a = .nichtGeregelt) ∨
    (fristfrei a = false ∧ (abs1aErfuellt a = .offen ∨ fristwahrung a.monatEreignis a.monatAntrag = .offen) ∧
      (beginn a = .abMonat a.monatVoraussetzungen ∨ beginn a = .fristOffen)) := by
  cases h0 : fristfrei a with
  | true => exact Or.inl ⟨rfl, by simp [beginn, h0]⟩
  | false =>
    cases h1 : abs1aErfuellt a <;> cases h2 : handlungAb2020 a.tattag <;>
      cases h3 : fristwahrung a.monatEreignis a.monatAntrag <;> cases h4 : beiVerspaetungZuErbringen a.leistung <;>
      simp [beginn, beginnAbs1, beginnVerspaetet, h0, h1, h2, h3, h4] <;>
      by_cases h5 : max (a.monatAntrag + 1) a.monatVoraussetzungen = a.monatVoraussetzungen <;> simp [h5]

-- Anwendung auf konkrete Werte:
example := beginn_fallunterscheidung { muster with leistung := .heilfuersorge, monatAntrag := 40 }

/-- Beispiel zu `beginn_fallunterscheidung`: Die sechs Zweige mit feststehender Frist kommen vor (Verletzung im Monat 0): fristfrei
    (Psychotherapiekosten), Abs 1a (Pauschale, Antrag Monat 50, Strafverfahren Monat 20 beendet), Handlung vor 2020,
    fristgerecht (Monat 20), verspätet mit Satz 2 (Heilfürsorge, Monat 50), verspätet ohne Regel (Bestattungskosten). -/
example :
    beginn { muster with leistung := .heilfuersorge, kostenNach4Abs5 := true, monatAntrag := 50 } = .abMonat 2 ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 50, minderjaehrigBeiTat := true,
                         monatEndeStrafverfahren := some 20, schwereBestaetigt := true } = .abMonat 2 ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 20, tattag := ⟨2019, 6, 1⟩ } = .vorfassung ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 20 } = .abMonat 2 ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 50 } = .abMonat 51 ∧
    beginn { muster with leistung := .bestattungskosten, monatAntrag := 50 } = .nichtGeregelt := by
  decide

/-- **Satz (für alle Anträge, die nie vor den Voraussetzungen beginnen):** Gibt `beginn` einen Monat aus, liegt er
    nicht vor dem Monat der Voraussetzungen (Abs 1 Satz 1 ‚nur von dem Monat an‘; beim verspäteten Antrag eine Lesart). -/
theorem nie_vor_voraussetzungen (a : Antrag) (m : Nat) (h : beginn a = .abMonat m) : a.monatVoraussetzungen ≤ m := by
  rcases beginn_fallunterscheidung a with ⟨_, h'⟩ | ⟨_, _, h'⟩ | ⟨_, _, _, h'⟩ | ⟨_, _, _, _, h'⟩ |
    ⟨_, _, _, _, _, h'⟩ | ⟨_, _, _, _, _, h'⟩ | ⟨_, _, h' | h'⟩ <;> rw [h'] at h <;> first
    | (injection h with h; omega)
    | (injection h)

-- Anwendung auf konkrete Werte:
example : (60 : Nat) ≤ 60 :=
  nie_vor_voraussetzungen { muster with monatAntrag := 40, monatVoraussetzungen := 60 } 60 (by decide)

/-- **Satz (für alle Anträge, Abs 1 Satz 4):** Ohne Frist (Psychotherapiekosten nach § 4 Abs 5) beginnt die Leistung
    mit dem Monat der Voraussetzungen, gleich wann der Antrag kommt und wann die Handlung war. -/
theorem fristfrei_beginnt_mit_voraussetzungen (a : Antrag) (h : fristfrei a = true) :
    beginn a = .abMonat a.monatVoraussetzungen := by
  simp [beginn, h]

-- Anwendung auf konkrete Werte:
example := fristfrei_beginnt_mit_voraussetzungen
  { muster with leistung := .heilfuersorge, kostenNach4Abs5 := true, monatAntrag := 100, tattag := ⟨2015, 1, 1⟩ } (by decide)

/-- **Satz (für alle Anträge, Gleichwertigkeit):** `vorfassung` genau bei Handlung vor 2020, wenn die
    Fristfreiheit nicht greift und Abs 1a sicher nicht erfüllt ist. -/
theorem vorfassung_gdw (a : Antrag) :
    beginn a = .vorfassung ↔
      (fristfrei a = false ∧ abs1aErfuellt a = .nein ∧ handlungAb2020 a.tattag = false) := by
  cases h0 : fristfrei a <;> cases h1 : abs1aErfuellt a <;> cases h2 : handlungAb2020 a.tattag <;>
    cases h3 : fristwahrung a.monatEreignis a.monatAntrag <;>
    simp [beginn, beginnAbs1, beginnVerspaetet, h0, h1, h2, h3] <;> (repeat' split) <;> simp

-- Anwendung auf konkrete Werte:
example : beginn { muster with tattag := ⟨2019, 12, 31⟩ } = .vorfassung := (vorfassung_gdw _).2 (by decide)

/-- **Satz (für alle Anträge):** Zwei fristgerechte Anträge zur selben Leistung mit denselben übrigen Angaben
    beginnen im selben Monat, gleich in welchem Monat der sicher gewahrten Frist sie gestellt werden (im Modell zählt auch ein Antrag vor dem Ereignismonat als fristgerecht); Abs 1a ist nicht gesetzt. Ausgewiesen: Entfaltung von `beginn`. -/
theorem fristgerecht_antragsmonat_gleichgueltig (l : Leistung) (e vor f1 f2 : Nat) (k : Bool) (t : Grundlagen.Datum)
    (h1 : f1 < e + 36) (h2 : f2 < e + 36) :
    beginn { leistung := l, monatEreignis := e, monatAntrag := f1, monatVoraussetzungen := vor, kostenNach4Abs5 := k, tattag := t } =
    beginn { leistung := l, monatEreignis := e, monatAntrag := f2, monatVoraussetzungen := vor, kostenNach4Abs5 := k, tattag := t } := by
  simp [beginn, beginnAbs1, fristfrei, abs1aErfuellt, fristwahrung, h1, h2]

-- Anwendung auf konkrete Werte:
example := fristgerecht_antragsmonat_gleichgueltig .heilfuersorge 0 0 10 35 false ⟨2026, 1, 1⟩ (by decide) (by decide)

/-- Beispiel zu `fristgerecht_antragsmonat_gleichgueltig`: Verdienstentgang, Verletzung im Monat 0, Voraussetzungen
    im Monat 5; Antrag im Monat 1 und im Monat 35 beginnen beide im Monat 5. -/
example :
    beginn { muster with monatAntrag := 1, monatVoraussetzungen := 5 } =
    beginn { muster with monatAntrag := 35, monatVoraussetzungen := 5 } := by
  decide

/-- **Satz (für alle Anträge, Abs 1 Satz 2):** Bei verspätetem Antrag einer Leistung der Satz-2-Liste zu einer Handlung ab
    2020, ohne Fristfreiheit und ohne Abs 1a, beginnt die Leistung mit dem späteren von Folgemonat des Antrags und Monat der
    Voraussetzungen (Entfaltung von `beginn`, ausgewiesen). -/
theorem verspaetet_beginn_nach_antrag (a : Antrag) (h0 : fristfrei a = false)
    (ht : handlungAb2020 a.tattag = true) (hf : fristwahrung a.monatEreignis a.monatAntrag = .nein)
    (h1a : abs1aErfuellt a = .nein) (hl : beiVerspaetungZuErbringen a.leistung = true) :
    beginn a = .abMonat (max (a.monatAntrag + 1) a.monatVoraussetzungen) := by
  simp [beginn, beginnAbs1, beginnVerspaetet, h0, ht, hf, h1a, hl]

-- Anwendung auf konkrete Werte:
example : beginn { muster with leistung := .heilfuersorge, monatAntrag := 40 } = .abMonat 41 :=
  verspaetet_beginn_nach_antrag { muster with leistung := .heilfuersorge, monatAntrag := 40 }
    (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Satz (für alle Anträge, Abs 1 Satz 2):** Von zwei sicher verspäteten Anträgen (ab dem 38. Monat) zur selben Leistung der Satz-2-Liste
    (Handlung ab 2020, keine Psychotherapiekosten, ohne Abs 1a) beginnt der spätere nie früher als der frühere. -/
theorem verspaetet_beginn_monoton (l : Leistung) (hl : beiVerspaetungZuErbringen l = true) (e vor s1 s2 : Nat)
    (t : Grundlagen.Datum) (ht : handlungAb2020 t = true) (h1 : e + 37 < s1) (h12 : s1 ≤ s2) :
    ∃ b1 b2, beginn { leistung := l, monatEreignis := e, monatAntrag := s1, monatVoraussetzungen := vor,
                      kostenNach4Abs5 := false, tattag := t } = .abMonat b1 ∧
      beginn { leistung := l, monatEreignis := e, monatAntrag := s2, monatVoraussetzungen := vor,
               kostenNach4Abs5 := false, tattag := t } = .abMonat b2 ∧ b1 ≤ b2 := by
  have n1 : ¬ (s1 < e + 36) := by omega
  have n2 : ¬ (s2 < e + 36) := by omega
  have m1 : ¬ (s1 ≤ e + 37) := by omega
  have m2 : ¬ (s2 ≤ e + 37) := by omega
  refine ⟨max (s1 + 1) vor, max (s2 + 1) vor, ?_, ?_, by omega⟩
  · simp [beginn, beginnAbs1, beginnVerspaetet, fristfrei, ht, fristwahrung, n1, m1, abs1aErfuellt, hl]
  · simp [beginn, beginnAbs1, beginnVerspaetet, fristfrei, ht, fristwahrung, n2, m2, abs1aErfuellt, hl]

-- Anwendung auf konkrete Werte:
example := verspaetet_beginn_monoton .heilfuersorge (by decide) 0 0 40 50 ⟨2026, 1, 1⟩ (by decide) (by decide) (by decide)

/-- Beispiel zu `verspaetet_beginn_monoton`: Heilfürsorge, Verletzung im Monat 0: Antrag im Monat 40 beginnt im Monat 41,
    Antrag im Monat 60 im Monat 61; liegen die Voraussetzungen erst im Monat 60, beginnt auch der Antrag im Monat 40 erst dann. -/
example :
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 40 } = .abMonat 41 ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 60 } = .abMonat 61 ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 40, monatVoraussetzungen := 60 } = .abMonat 60 := by
  decide

/-- **Satz (für alle Anträge, Abs 1a Satz 1):** Kommt Abs 1a in Betracht (erfüllt oder an den Tagen offen), ist die Leistung die Pauschalentschädigung (§ 2 Z 10). Ausgewiesen: Entfaltung von `abs1aErfuellt`. -/
theorem abs1a_nur_pauschale (a : Antrag) (h : abs1aErfuellt a ≠ .nein) : a.leistung = .pauschalentschaedigung := by
  cases hl : a.leistung <;> simp_all [abs1aErfuellt]

-- Anwendung auf konkrete Werte:
example := abs1a_nur_pauschale { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0, minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true, kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } (by decide)

/-- **Satz (für alle Anträge):** Abs 1a und die Satz-2-Liste überschneiden sich im Modell nie: Kommt Abs 1a in Betracht, gehört die
    Leistung nicht zu den Leistungen, die bei verspätetem Antrag nach Satz 2 zu erbringen sind. -/
theorem abs1a_konkurriert_nicht_mit_satz2 (a : Antrag) (h : abs1aErfuellt a ≠ .nein) :
    beiVerspaetungZuErbringen a.leistung = false := by
  rw [abs1a_nur_pauschale a h]; rfl

-- Anwendung auf konkrete Werte:
example := abs1a_konkurriert_nicht_mit_satz2 { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0, minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true, kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } (by decide)

/-- Beispiel zu `abs1a_nur_pauschale` und `abs1a_konkurriert_nicht_mit_satz2`: Ein Antrag nach Abs 1a ist eine Pauschale, die nicht in der Satz-2-Liste steht. -/
example :
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 50, monatVoraussetzungen := 3,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .ja ∧
    beiVerspaetungZuErbringen .pauschalentschaedigung = false := by
  decide

/-- **Satz (für jeden Monat `e` des Endes des Strafverfahrens, Grenze von Abs 1a im Monatsraster; über `abs1aErfuellt`, nicht `beginn`; Entfaltung, ausgewiesen):** Bei sonst erfüllten Voraussetzungen (minderjährig bei der Tat, schwere Körperverletzung bestätigt) ist der Antrag im 35. Monat
    nach Ende des Strafverfahrens rechtzeitig, im 36. und 37. offen, im 38. verspätet (`fristwahrung`). -/
theorem abs1a_grenze (e v : Nat) :
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := e + 35, monatVoraussetzungen := v,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some e, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .ja ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := e + 36, monatVoraussetzungen := v,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some e, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .offen ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := e + 37, monatVoraussetzungen := v,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some e, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .offen ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := e + 38, monatVoraussetzungen := v,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some e, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .nein := by
  have h1 : e + 35 < e + 36 := by omega
  have h2 : ¬ (e + 37 < e + 36) := by omega
  have h3 : ¬ (e + 38 < e + 36) := by omega
  have h4 : ¬ (e + 38 ≤ e + 37) := by omega
  simp [abs1aErfuellt, fristwahrung, h1, h2, h3, h4]

-- Anwendung auf konkrete Werte:
example := abs1a_grenze 0 0

/-- Beispiel zu `abs1a_grenze`: Strafverfahren im Monat 30 beendet; Antrag im Monat 65 rechtzeitig, 66 offen, 68 nicht. -/
example :
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 65, monatVoraussetzungen := 0,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 30, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .ja ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 66, monatVoraussetzungen := 0,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 30, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .offen ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 68, monatVoraussetzungen := 0,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 30, schwereBestaetigt := true,
                    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ } = .nein := by
  decide

/-- **Satz (für alle Anträge, Gleichwertigkeit):** `beginn a = .nichtGeregelt` genau dann, wenn der Antrag zu einer
    Handlung ab 2020 sicher verspätet ist, weder die Fristfreiheit greift noch Abs 1a in Betracht kommt und die Leistung nicht zur Satz-2-Liste gehört. -/
theorem nichtGeregelt_gdw (a : Antrag) :
    beginn a = .nichtGeregelt ↔
      (fristfrei a = false ∧ abs1aErfuellt a = .nein ∧ handlungAb2020 a.tattag = true ∧
        fristwahrung a.monatEreignis a.monatAntrag = .nein ∧ beiVerspaetungZuErbringen a.leistung = false) := by
  cases h0 : fristfrei a <;> cases h1 : abs1aErfuellt a <;> cases h2 : handlungAb2020 a.tattag <;>
    cases h3 : fristwahrung a.monatEreignis a.monatAntrag <;> cases h4 : beiVerspaetungZuErbringen a.leistung <;>
    simp [beginn, beginnAbs1, beginnVerspaetet, h0, h1, h2, h3, h4] <;> split <;> simp

-- Anwendung auf konkrete Werte:
example : beginn { muster with leistung := .bestattungskosten, monatAntrag := 38 } = .nichtGeregelt :=
  (nichtGeregelt_gdw _).2 (by decide)

/-- Beispiel zu `nichtGeregelt_gdw`: Bestattungskosten und Pauschale nach sicher versäumter Frist sind `nichtGeregelt`, Pflegezulage nicht. -/
example :
    beginn { muster with leistung := .bestattungskosten, monatAntrag := 38 } = .nichtGeregelt ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 38 } = .nichtGeregelt ∧
    beginn { muster with leistung := .pflegezulage, monatAntrag := 38 } = .abMonat 39 := by
  decide

end AustrianLawLean.VOG.AntragAllaussagen
