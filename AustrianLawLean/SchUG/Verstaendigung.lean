import AustrianLawLean.BKJHG.Mitteilung

/-!
# Verständigung des Kinder- und Jugendhilfeträgers durch die Schulleitung (§ 48 Abs 2 SchUG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0. Schulunterrichtsgesetz (SchUG), Gesetzesnummer `10009600`:
§ 48 (`NOR40273729`).

Zitate:
* **§ 48 Abs 2 SchUG:** „Wenn die Erziehungsberechtigten ihre Pflichten offenbar nicht erfüllen oder in wichtigen Fragen uneinig sind,
  so hat die Schulleitung dies dem zuständigen Kinder- und Jugendhilfeträger gemäß § 37 des Bundes-Kinder- und Jugendhilfegesetzes 2013
  mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (22. 12. 2026): `ris.py judikatur "SchUG §48"` bei `Justiz` (ein Rechtssatz, `RS0050204`, zur Amtshaftung bei einer
Brandschutzübung; er nennt § 48 nur in einer Paragraphenkette) und bei `Vwgh` (0 Treffer). Die Entscheidungstexte, Vfgh und
Landesverwaltungsgerichte wurden nicht durchsucht. Gefunden wurde nichts zu Abs 2; daher gibt es keinen Rechtsprechungssatz.

## Modell

`pflichtSchUG` rechnet: Die Schule fällt unter das SchUG (Tatsache), und die Erziehungsberechtigten erfüllen ihre Pflichten „offenbar
nicht“ oder sind „in wichtigen Fragen uneinig“ (zwei Wertungen). Adressatin der Pflicht ist die Schulleitung, Empfänger der
zuständige Kinder- und Jugendhilfeträger.

**Offene Lesart „gemäß § 37“:** Der Satz verweist auf § 37 B-KJHG 2013, sagt aber nicht, ob damit auch dessen Voraussetzungen (etwa
der begründete Verdacht und ‚anders nicht verhindert werden‘) gelten oder nur Empfänger und Art der Mitteilung. Die Eingabe
`verweisUebernimmtVoraussetzungen` führt das als Wertung: Mit `ja` muss daneben `BKJHG.Mitteilung.pflicht` bejaht sein, mit `nein`
nicht (`lesarten_unterscheiden`).

## Befunde

* Abs 2 selbst nennt keine Voraussetzung ‚anders nicht verhindert werden‘. Liest man den Verweis so, dass er nur Empfänger und Art der
  Mitteilung bestimmt, hängt die Pflicht der Schulleitung nicht davon ab (`ohne_uebernahme_genuegt_tatbestand`). Ob diese Lesart
  gilt, entscheidet das Modell nicht.

## Nicht modelliert

* Wer als Schulleitung handelt und wie eine Lehrperson die Schulleitung verständigt; Abs 1 des § 48. Die Verständigungen nach einem Ausschluss (Abs 3) stehen in `SchUG.Ausschluss`.
* Die Wertungen selbst (wann Pflichten „offenbar“ nicht erfüllt werden und welche Fragen „wichtig“ sind).
* Schulen außerhalb des SchUG (etwa die Schulen für Berufstätige) und volljährige Schülerinnen und Schüler.
* Materialien nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 Abs 2 SchUG (Verständigung des Kinder- und Jugendhilfeträgers durch die Schulleitung) | `ohne_uebernahme_genuegt_tatbestand`, `ohne_tatbestand_keine_pflicht`

namespace AustrianLawLean.SchUG.Verstaendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatsachen und Wertungen eines Falls nach § 48 Abs 2 SchUG. -/
structure Lage where
  /-- Die Schule fällt unter das SchUG (Tatsache). -/
  schuleNachSchUG : Bool
  /-- „ihre Pflichten offenbar nicht erfüllen“ (Wertung; Voreinstellung `offen`). -/
  pflichtenOffenbarNichtErfuellt : Wertung := .offen
  /-- „in wichtigen Fragen uneinig“ (Wertung; Voreinstellung `offen`). -/
  uneinigInWichtigenFragen : Wertung := .offen
  /-- Offene Lesart: Übernimmt der Verweis „gemäß § 37“ auch die Voraussetzungen des § 37 (Voreinstellung `offen`)? -/
  verweisUebernimmtVoraussetzungen : Wertung := .offen
  /-- Der Fall nach § 37 B-KJHG 2013 (wird nur gelesen, wenn der Verweis die Voraussetzungen übernimmt). -/
  nach37 : AustrianLawLean.BKJHG.Mitteilung.Lage

/-- **§ 48 Abs 2 SchUG:** Pflicht der Schulleitung, dem zuständigen Kinder- und Jugendhilfeträger mitzuteilen. `ja`: Die Pflicht
    besteht. `nein`: Keine Pflicht **nach dieser Bestimmung** (kein Verbot, keine Aussage über § 37). `offen`: Es hängt an einer
    offenen Wertung oder an der offenen Lesart zum Verweis. -/
def pflichtSchUG (l : Lage) : Wertung :=
  if l.schuleNachSchUG then
    Wertung.und (Wertung.oder l.pflichtenOffenbarNichtErfuellt l.uneinigInWichtigenFragen)
      (Wertung.oder (Wertung.nicht l.verweisUebernimmtVoraussetzungen) (AustrianLawLean.BKJHG.Mitteilung.pflicht l.nach37))
  else .nein

/-- Ausgewiesen: Ohne Schule nach dem SchUG besteht nach § 48 Abs 2 keine Pflicht. -/
theorem keine_schule_keine_pflicht (l : Lage) (h : l.schuleNachSchUG = false) : pflichtSchUG l = .nein := by
  simp [pflichtSchUG, h]

/-- **Satz (kein Tatbestand):** Steht fest, dass die Erziehungsberechtigten ihre Pflichten nicht offenbar verletzen und nicht uneinig
    sind, besteht keine Pflicht nach Abs 2, auch wenn die Lesart offen ist. -/
theorem ohne_tatbestand_keine_pflicht (l : Lage) (h1 : l.pflichtenOffenbarNichtErfuellt = .nein)
    (h2 : l.uneinigInWichtigenFragen = .nein) : pflichtSchUG l = .nein := by
  unfold pflichtSchUG
  split
  · rw [h1, h2]
    cases l.verweisUebernimmtVoraussetzungen <;> cases AustrianLawLean.BKJHG.Mitteilung.pflicht l.nach37 <;> rfl
  · rfl

/-- **Satz (Lesart ohne Übernahme):** Liest man den Verweis so, dass er die Voraussetzungen des § 37 nicht übernimmt, genügt der
    Tatbestand des Abs 2: Die Pflicht besteht, wie auch immer § 37 ausgeht. -/
theorem ohne_uebernahme_genuegt_tatbestand (l : Lage) (hs : l.schuleNachSchUG = true)
    (hv : l.verweisUebernimmtVoraussetzungen = .nein) (ht : Wertung.oder l.pflichtenOffenbarNichtErfuellt l.uneinigInWichtigenFragen = .ja) :
    pflichtSchUG l = .ja := by
  unfold pflichtSchUG
  rw [hs, hv, ht]
  cases AustrianLawLean.BKJHG.Mitteilung.pflicht l.nach37 <;> rfl

/-- **Satz (§ 37 erfüllt):** Sind der Tatbestand des Abs 2 und die Voraussetzungen des § 37 erfüllt, besteht die Pflicht unter beiden
    Lesarten. -/
theorem mit_pflicht_nach_37_unabhaengig_von_lesart (l : Lage) (hs : l.schuleNachSchUG = true)
    (h37 : AustrianLawLean.BKJHG.Mitteilung.pflicht l.nach37 = .ja)
    (ht : Wertung.oder l.pflichtenOffenbarNichtErfuellt l.uneinigInWichtigenFragen = .ja) : pflichtSchUG l = .ja := by
  unfold pflichtSchUG
  rw [hs, h37, ht]
  cases l.verweisUebernimmtVoraussetzungen <;> rfl

/-- Beispiel: Fall nach § 37 an der Schule: begründeter Verdacht angenommen, ‚anders verhinderbar‘ offen. -/
def beispielNach37 : AustrianLawLean.BKJHG.Mitteilung.Lage where
  rolle := .betreuungUnterricht
  beruflicheTaetigkeit := true
  kindOderJugendlicher := true
  bestimmtesKind := true
  begruendeterVerdacht := .ja

/-- Beispiel: Die Schule nimmt an, dass die Eltern ihre Pflichten offenbar nicht erfüllen; ob die Gefährdung nach § 37 anders
    verhindert werden kann, ist offen. -/
def beispielSchule : Lage where
  schuleNachSchUG := true
  pflichtenOffenbarNichtErfuellt := .ja
  nach37 := beispielNach37

/-- **Beispiel (Lesarten):** Mit Übernahme bleibt die Pflicht offen, ohne Übernahme besteht sie. -/
theorem lesarten_unterscheiden :
    pflichtSchUG { beispielSchule with verweisUebernimmtVoraussetzungen := .ja } = .offen ∧
    pflichtSchUG { beispielSchule with verweisUebernimmtVoraussetzungen := .nein } = .ja ∧
    pflichtSchUG beispielSchule = .offen := by decide

/-- **Beispiel (Uneinigkeit genügt):** Sind die Erziehungsberechtigten uneinig, kommt es auf die andere Alternative nicht an. Mit
    Übernahme und feststehend entfallener Pflicht nach § 37 (‚anders verhinderbar‘) ist das Ergebnis `nein`. -/
example :
    pflichtSchUG { beispielSchule with
      pflichtenOffenbarNichtErfuellt := .nein
      uneinigInWichtigenFragen := .ja
      verweisUebernimmtVoraussetzungen := .nein } = .ja ∧
    pflichtSchUG { beispielSchule with
      verweisUebernimmtVoraussetzungen := .ja
      nach37 := { beispielNach37 with andersNichtVerhinderbar := .nein } } = .nein := by decide

end AustrianLawLean.SchUG.Verstaendigung
