import AustrianLawLean.VOG.Antrag

/-!
# Allaussagen zu Antragsfrist und Leistungsbeginn (§ 10 Abs 1 und 1a VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz § 10
(`NOR40218028`); der Wortlaut steht im Modul `AustrianLawLean.VOG.Antrag` und wird hier nicht neu abgeschrieben.

Zitate (aus § 10 VOG, Wortlaut wie im Modul `AustrianLawLean.VOG.Antrag`):
* **§ 10 Abs 1 Satz 1:** „Leistungen nach § 2 dürfen nur von dem Monat an erbracht werden, in dem die Voraussetzungen hiefür erfüllt sind, sofern der Antrag binnen drei Jahren nach der Körperverletzung oder Gesundheitsschädigung (§ 1 Abs. 1) bzw. nach dem Tod des Opfers (§ 1 Abs. 4) gestellt wird.“
* **§ 10 Abs 1 Satz 2:** „Wird ein Antrag erst nach Ablauf dieser Frist gestellt, so sind die Leistungen nach § 2 Z 1, 2, 3 bis 7 und 9 mit Beginn des auf den Antrag folgenden Monates zu erbringen.“

## Rechtsprechung

Keine eigene. Zur Dreijahresfrist des Abs 1 und zu Abs 1a ist im Modul `AustrianLawLean.VOG.Antrag` keine Rechtsprechung des VwGH verzeichnet.

## Befunde

Das Modul `AustrianLawLean.VOG.Antrag` prüft `beginn` an sieben Einzelfällen und beweist drei Aussagen. Hier kommen Aussagen für **alle** Eingaben dazu (Monate als ganze Zahlen ab einem gemeinsamen Bezugspunkt, wie dort; Annahme des Moduls: „binnen drei Jahren“ heißt höchstens 36 Monate nach dem Monat der Verletzung):

* **Vollständige Fallunterscheidung (`beginn_fallunterscheidung`):** `beginn` hat für jeden Antrag genau vier Zweige: fristgerecht gleich Monat der Voraussetzungen; sonst Abs 1a gleich Monat der Voraussetzungen (Lesart des Basismoduls: Abs 1a nennt keinen Beginn, das Modell setzt den Monat wie in Satz 1); sonst eine Leistung der Satz-2-Liste gleich Monat nach dem Antrag; sonst `nichtGeregelt`.
* **Der Antragsmonat innerhalb der Frist ist gleichgültig (`fristgerecht_antragsmonat_gleichgueltig`):** Zwei fristgerechte Anträge zur selben Leistung mit denselben Voraussetzungen beginnen im selben Monat.
* **Verspätet beginnt im Monat nach dem Antrag, von zwei verspäteten Anträgen beginnt der spätere nie früher (`verspaetet_beginn_nach_antrag`, `verspaetet_beginn_monoton`):** Bei verspätetem Antrag einer Leistung der Satz-2-Liste ohne Abs 1a ist der Beginn der Monat nach dem Antrag. Das gilt nur unter dieser Einschränkung; verglichen mit einem fristgerechten Antrag siehe das Gegenbeispiel unten.
* **Abs 1a betrifft nur die Pauschale (`abs1a_nur_pauschale`, `abs1a_konkurriert_nicht_mit_satz2`):** Ist Abs 1a erfüllt, ist die Leistung die Pauschalentschädigung, und sie steht nicht in der Satz-2-Liste; beide Wege überschneiden sich im Modell nie.
* **Die Grenze von Abs 1a im Monatsraster (`abs1a_grenze`):** 36 Monate nach dem Ende des Strafverfahrens ist der Antrag im Modell noch rechtzeitig, der Monat danach nicht (bei sonst erfüllten Voraussetzungen). Das ist die Grenze des Modells, nicht die des Gesetzes: Die drei Jahre enden an einem Tag im 36. Monat; ein Antrag später in diesem Monat ist nach dem Wortlaut verspätet, und das Modell rechnet ihn (wie bei der Frist des Abs 1 Satz 1) als rechtzeitig, weil es nur Monate kennt.
* **`nichtGeregelt` genau dann (`nichtGeregelt_gdw`):** Verspäteter Antrag, Abs 1a nicht erfüllt und Leistung außerhalb der Satz-2-Liste (im Modell Krisenintervention, Bestattungskosten, Pauschale). **Modellgrenze:** Abs 1 Satz 4 („Anträge auf Leistungen gemäß § 4 Abs. 5 unterliegen keiner Frist“) nimmt Anträge nach § 4 Abs 5 von der Frist aus; `AustrianLawLean.VOG.Leistungen` ordnet die Krisenintervention diesem Absatz zu. `Antrag.beginn` kennt die Ausnahme nicht und gibt dafür bei Antrag nach drei Jahren `nichtGeregelt` aus; das ist hier nicht korrigiert. Der Satz sagt daher für die Krisenintervention nur, was das Modell ausgibt, nicht das Ergebnis nach dem Gesetz.
* **Grenze der Aussage „fristgerecht nie später“ (`spaeter_antrag_kann_frueher_beginnen`):** Das Modul beweist `verspaetung_kostet_rueckwirkung` unter der Annahme, dass die Voraussetzungen schon vor dem Antrag vorlagen. Ohne sie gilt es nicht: Liegt der Monat der Voraussetzungen nach dem verspäteten Antrag, beginnt der verspätete Antrag im Modell früher als der fristgerechte (Beispiel unten). Das ist eine **Lesart, die `beginn` fest verdrahtet**: Es setzt bei verspätetem Antrag stets den Monat nach dem Antrag, auch wenn die Voraussetzungen später vorliegen. Satz 1 („von dem Monat an …, in dem die Voraussetzungen hiefür erfüllt sind“) spricht eher für den späteren der beiden Monate; der Text von Satz 2 sagt dazu nichts. Das Beispiel zeigt daher möglicherweise einen Modellfehler in `beginn` (Vorschlag für später: `.offen` oder die Lesart als Eingabe); diese Definition wurde hier nicht geändert.

Annahmen: Dieselben wie im Modul `AustrianLawLean.VOG.Antrag`; die Sätze gelten für die Modellierung dort, nicht unbeschränkt für das ganze Gesetz.

## Nicht modelliert

* @nicht-modelliert p10/abs2: Ende und Ruhen der Hilfe, siehe `AustrianLawLean.VOG.Antrag`; hier nicht erweitert.
* @nicht-modelliert p10/abs1/satz3: Entscheidung von Amts wegen über die Zusatzleistung, siehe `AustrianLawLean.VOG.Antrag`.
* @nicht-modelliert p10/abs1/satz4: Anträge nach § 4 Abs 5 ohne Frist, im Modell nicht abgebildet (siehe Befunde, Modellgrenze).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 1 und 1a VOG (Allaussagen) | `beginn_fallunterscheidung`, `abs1a_grenze`, `nichtGeregelt_gdw`, `spaeter_antrag_kann_frueher_beginnen`

namespace AustrianLawLean.VOG.AntragAllaussagen

open Leistungen Antrag

/-- **Satz (für jeden Antrag, vollständige Fallunterscheidung):** `beginn` ist genau eine der vier Möglichkeiten.
    Ausgewiesen (Entfaltung von `beginn`): folgt durch Auffalten von `beginn`, der Satz macht die Rangfolge der drei Zweige
    (Abs 1 Satz 1, Abs 1a, Abs 1 Satz 2) für jeden Antrag sichtbar. Der Monat im Zweig des Abs 1a ist eine Lesart (Abs 1a nennt keinen Beginn). -/
theorem beginn_fallunterscheidung (a : Antrag) :
    (binnenDreiJahren a.monatEreignis a.monatAntrag = true ∧ beginn a = .abMonat a.monatVoraussetzungen) ∨
    (binnenDreiJahren a.monatEreignis a.monatAntrag = false ∧ abs1aErfuellt a = true ∧
      beginn a = .abMonat a.monatVoraussetzungen) ∨
    (binnenDreiJahren a.monatEreignis a.monatAntrag = false ∧ abs1aErfuellt a = false ∧
      beiVerspaetungZuErbringen a.leistung = true ∧ beginn a = .abMonat (a.monatAntrag + 1)) ∨
    (binnenDreiJahren a.monatEreignis a.monatAntrag = false ∧ abs1aErfuellt a = false ∧
      beiVerspaetungZuErbringen a.leistung = false ∧ beginn a = .nichtGeregelt) := by
  by_cases h1 : binnenDreiJahren a.monatEreignis a.monatAntrag = true
  · exact Or.inl ⟨h1, by simp [beginn, h1]⟩
  · have h1' : binnenDreiJahren a.monatEreignis a.monatAntrag = false := by simpa using h1
    by_cases h2 : abs1aErfuellt a = true
    · exact Or.inr (Or.inl ⟨h1', h2, by simp [beginn, h1', h2]⟩)
    · have h2' : abs1aErfuellt a = false := by simpa using h2
      by_cases h3 : beiVerspaetungZuErbringen a.leistung = true
      · exact Or.inr (Or.inr (Or.inl ⟨h1', h2', h3, by simp [beginn, h1', h2', h3]⟩))
      · have h3' : beiVerspaetungZuErbringen a.leistung = false := by simpa using h3
        exact Or.inr (Or.inr (Or.inr ⟨h1', h2', h3', by simp [beginn, h1', h2', h3']⟩))

-- Anwendung auf konkrete Werte:
example := beginn_fallunterscheidung { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0 }

/-- Beispiel zu `beginn_fallunterscheidung`: Alle vier Zweige kommen vor (Verletzung im Monat 0). Fristgerecht
    (Monat 20), Abs 1a (Pauschale, Antrag Monat 50, Strafverfahren Monat 20 beendet), verspätet mit Satz 2
    (Heilfürsorge, Monat 50), verspätet ohne Regel (Bestattungskosten, Monat 50). -/
example :
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 20, monatVoraussetzungen := 3 } = .abMonat 3 ∧
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 50, monatVoraussetzungen := 3,
             minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true } = .abMonat 3 ∧
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 50, monatVoraussetzungen := 3 } = .abMonat 51 ∧
    beginn { leistung := .bestattungskosten, monatEreignis := 0, monatAntrag := 50, monatVoraussetzungen := 3 } = .nichtGeregelt := by
  decide

/-- **Satz (für alle Anträge):** Zwei fristgerechte Anträge zur selben Leistung mit denselben Voraussetzungen und
    demselben Ereignis beginnen im selben Monat, gleich in welchem Monat der Frist sie gestellt werden (im Modell zählt auch ein Antrag vor dem Ereignismonat als fristgerecht). Ausgewiesen: Entfaltung von `beginn`. -/
theorem fristgerecht_antragsmonat_gleichgueltig (l : Leistung) (e vor f1 f2 : Nat) (h1 : f1 ≤ e + 36) (h2 : f2 ≤ e + 36) :
    beginn { leistung := l, monatEreignis := e, monatAntrag := f1, monatVoraussetzungen := vor } =
    beginn { leistung := l, monatEreignis := e, monatAntrag := f2, monatVoraussetzungen := vor } := by
  simp [beginn, binnenDreiJahren, h1, h2]

-- Anwendung auf konkrete Werte:
example := fristgerecht_antragsmonat_gleichgueltig .heilfuersorge 0 0 10 36 (by decide) (by decide)

/-- Beispiel zu `fristgerecht_antragsmonat_gleichgueltig`: Verdienstentgang, Verletzung im Monat 0, Voraussetzungen
    im Monat 5; Antrag im Monat 1 und im Monat 36 beginnen beide im Monat 5. -/
example :
    beginn { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 1, monatVoraussetzungen := 5 } =
    beginn { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 36, monatVoraussetzungen := 5 } := by
  decide

/-- **Satz (für alle Anträge, Abs 1 Satz 2):** Bei verspätetem Antrag einer Leistung der Satz-2-Liste, ohne Abs 1a, beginnt die Leistung
    genau im Monat nach dem Antrag (Entfaltung von `beginn`, ausgewiesen). -/
theorem verspaetet_beginn_nach_antrag (a : Antrag) (hf : binnenDreiJahren a.monatEreignis a.monatAntrag = false)
    (h1a : abs1aErfuellt a = false) (hl : beiVerspaetungZuErbringen a.leistung = true) :
    beginn a = .abMonat (a.monatAntrag + 1) := by
  simp [beginn, hf, h1a, hl]

-- Anwendung auf konkrete Werte:
example : beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0 } = .abMonat 41 :=
  verspaetet_beginn_nach_antrag { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0 } (by decide) (by decide) (by decide)

/-- **Satz (für alle Anträge, Abs 1 Satz 2):** Von zwei verspäteten Anträgen zur selben Leistung der Satz-2-Liste
    (ohne Abs 1a) beginnt der spätere nie früher als der frühere. -/
theorem verspaetet_beginn_monoton (l : Leistung) (hl : beiVerspaetungZuErbringen l = true) (e vor s1 s2 : Nat)
    (h1 : e + 36 < s1) (h12 : s1 ≤ s2) :
    ∃ b1 b2, beginn { leistung := l, monatEreignis := e, monatAntrag := s1, monatVoraussetzungen := vor } = .abMonat b1 ∧
      beginn { leistung := l, monatEreignis := e, monatAntrag := s2, monatVoraussetzungen := vor } = .abMonat b2 ∧ b1 ≤ b2 := by
  have n1 : ¬ (s1 ≤ e + 36) := by omega
  have n2 : ¬ (s2 ≤ e + 36) := by omega
  refine ⟨s1 + 1, s2 + 1, ?_, ?_, by omega⟩
  · simp [beginn, binnenDreiJahren, n1, abs1aErfuellt, hl]
  · simp [beginn, binnenDreiJahren, n2, abs1aErfuellt, hl]

-- Anwendung auf konkrete Werte:
example := verspaetet_beginn_monoton .heilfuersorge (by decide) 0 0 40 50 (by decide) (by decide)

/-- Beispiel zu `verspaetet_beginn_monoton`: Heilfürsorge, Verletzung im Monat 0: Antrag im Monat 40 beginnt im Monat 41,
    Antrag im Monat 60 im Monat 61. -/
example :
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0 } = .abMonat 41 ∧
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 60, monatVoraussetzungen := 0 } = .abMonat 61 := by
  decide

/-- **Satz (für alle Anträge, Abs 1a Satz 1):** Ist Abs 1a erfüllt, ist die Leistung die Pauschalentschädigung (§ 2 Z 10). Ausgewiesen: Entfaltung von `abs1aErfuellt`. -/
theorem abs1a_nur_pauschale (a : Antrag) (h : abs1aErfuellt a = true) : a.leistung = .pauschalentschaedigung := by
  cases hl : a.leistung <;> simp_all [abs1aErfuellt]

-- Anwendung auf konkrete Werte:
example := abs1a_nur_pauschale { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0, minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true } (by decide)

/-- **Satz (für alle Anträge):** Abs 1a und die Satz-2-Liste überschneiden sich im Modell nie: Ist Abs 1a erfüllt, gehört die
    Leistung nicht zu den Leistungen, die bei verspätetem Antrag nach Satz 2 zu erbringen sind. -/
theorem abs1a_konkurriert_nicht_mit_satz2 (a : Antrag) (h : abs1aErfuellt a = true) :
    beiVerspaetungZuErbringen a.leistung = false := by
  rw [abs1a_nur_pauschale a h]; rfl

-- Anwendung auf konkrete Werte:
example := abs1a_konkurriert_nicht_mit_satz2 { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0, minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true } (by decide)

/-- Beispiel zu `abs1a_nur_pauschale` und `abs1a_konkurriert_nicht_mit_satz2`: Ein Antrag nach Abs 1a ist eine Pauschale, die nicht in der Satz-2-Liste steht. -/
example :
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 50, monatVoraussetzungen := 3,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 20, schwereBestaetigt := true } = true ∧
    beiVerspaetungZuErbringen .pauschalentschaedigung = false := by
  decide

/-- **Satz (für jeden Monat `e` des Endes des Strafverfahrens, Grenze von Abs 1a im Monatsraster des Modells; beweist `abs1aErfuellt`, nicht `beginn`; Entfaltung, ausgewiesen):** Bei sonst erfüllten Voraussetzungen (minderjährig bei der Tat, schwere Körperverletzung bestätigt, ausdrücklich gesetzt, nicht Voreinstellung) ist der Antrag 36 Monate nach Ende des
    Strafverfahrens noch rechtzeitig, 37 Monate danach nicht (Lesart des Moduls: „binnen drei Jahren“ heißt höchstens 36 Monate). -/
theorem abs1a_grenze (e v : Nat) :
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := e + 36, monatVoraussetzungen := v,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some e, schwereBestaetigt := true } = true ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := e + 37, monatVoraussetzungen := v,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some e, schwereBestaetigt := true } = false := by
  simp [abs1aErfuellt]

-- Anwendung auf konkrete Werte:
example := abs1a_grenze 0 0

/-- Beispiel zu `abs1a_grenze`: Strafverfahren im Monat 30 beendet; Antrag im Monat 66 rechtzeitig, im Monat 67 nicht. -/
example :
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 66, monatVoraussetzungen := 0,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = true ∧
    abs1aErfuellt { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 67, monatVoraussetzungen := 0,
                    minderjaehrigBeiTat := true, monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = false := by
  decide

/-- **Satz (für alle Anträge, Gleichwertigkeit):** `beginn a = .nichtGeregelt` genau dann, wenn der Antrag verspätet ist, Abs 1a
    nicht erfüllt ist und die Leistung nicht zur Satz-2-Liste gehört. -/
theorem nichtGeregelt_gdw (a : Antrag) :
    beginn a = .nichtGeregelt ↔
      (binnenDreiJahren a.monatEreignis a.monatAntrag = false ∧ abs1aErfuellt a = false ∧
        beiVerspaetungZuErbringen a.leistung = false) := by
  rcases beginn_fallunterscheidung a with ⟨h1, h⟩ | ⟨h1, h2, h⟩ | ⟨h1, h2, h3, h⟩ | ⟨h1, h2, h3, h⟩
  · simp [h, h1]
  · simp [h, h1, h2]
  · simp [h, h1, h2, h3]
  · simp [h, h1, h2, h3]

-- Anwendung auf konkrete Werte:
example : beginn { leistung := .bestattungskosten, monatEreignis := 0, monatAntrag := 37, monatVoraussetzungen := 0 } = .nichtGeregelt :=
  (nichtGeregelt_gdw _).2 (by decide)

/-- Beispiel zu `nichtGeregelt_gdw`: Bestattungskosten und Pauschale nach drei Jahren sind `nichtGeregelt`, Pflegezulage nicht. -/
example :
    beginn { leistung := .bestattungskosten, monatEreignis := 0, monatAntrag := 37, monatVoraussetzungen := 0 } = .nichtGeregelt ∧
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 37, monatVoraussetzungen := 0 } = .nichtGeregelt ∧
    beginn { leistung := .pflegezulage, monatEreignis := 0, monatAntrag := 37, monatVoraussetzungen := 0 } = .abMonat 38 := by
  decide

/-- **Gegenbeispiel (Grenze der Aussage `verspaetung_kostet_rueckwirkung`):** Liegen die Voraussetzungen erst nach dem verspäteten Antrag
    vor (Monat 60), beginnt im Modell der verspätete Antrag (Monat 40, Beginn 41) früher als der fristgerechte (Monat 30, Beginn 60).
    Lesart des Modells, siehe Befunde: `beginn` setzt den Monat nach dem Antrag fest, ohne die Voraussetzungen zu verlangen (Lesart, möglicher Modellfehler, siehe Befunde). -/
theorem spaeter_antrag_kann_frueher_beginnen :
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 30, monatVoraussetzungen := 60 } = .abMonat 60 ∧
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 60 } = .abMonat 41 := by
  decide

end AustrianLawLean.VOG.AntragAllaussagen
