import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

set_option maxRecDepth 4000

/-!
# Kärntner Katastrophenhilfegesetz (K-KHG): Anmeldung von Entschädigungsforderungen (§ 8 Abs 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 10000076). § 8 ist in der Gesamtfassung ohne
frühere Fassung ausgewiesen (seit 27. 9. 1980, `LKT12000682`).

Zitat (wörtlich, gekürzt mit […]):
* **§ 8 Abs 5** (`LKT12000682`): „Forderungen nach Abs. 1 bis 4 sind binnen acht Wochen nach Eintritt des Schadens beim Land geltend zu
  machen. Nach Ablauf der Frist von acht Wochen kann der Schaden nur mehr dann geltend gemacht werden, wenn der Berechtigte nicht in der
  Lage war, seinen Anspruch anzumelden. […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 8 gilt in dieser Fassung seit dem 27. 9. 1980 (`fassungInkraft`); Schäden davor sind `offen`. Die Änderungen des K-KHG 2009 bis 2015 betreffen
§ 8 nicht. Die Anl. 1 enthält keine Fristregel für § 8.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach den Normen ‚K-KHG‘ und ‚Kärntner Katastrophenhilfegesetz‘ bei OGH, VwGH, VfGH, BVwG und LVwG (die letzten beiden ab 2014) gesucht: kein Treffer.

## Befunde

* **Wer in der Lage war, sich zu melden, ist nach dem Fristende ausgeschlossen; wer es nicht war, nicht (`anmeldungRechtzeitig`)**: Die acht
  Wochen beginnen mit dem Eintritt des Schadens, nicht mit seiner Entdeckung (Wortlaut). Die Ausnahme ist eine Wertung und steht als Eingabe.
* **Ende an einem freien Tag**: Ob die Frist auf den nächsten Werktag rückt, hängt an der anwendbaren Regel (§ 33 Abs 2 AVG oder Art 5 EuFrÜb,
  Lesart). Wo beide auseinandergehen, ist die Antwort `offen`.
* **Frühjahr 2020**: Lief die Frist in die Zeit vom 22. März bis 30. April 2020, ist eine sonst verspätete Anmeldung bis zum verlängerten Ende
  `offen` (`Grundlagen.GrundverkehrFrist.antragsfrist`).

## Nicht modelliert

* § 8 Abs 1: angemessene Entschädigung für Zwangsrechte nach § 5 Abs 1 und 2, Minderung durch das Land, Ausschluss des entgangenen Gewinns.
  Die Höhe ist eine Wertung (Angemessenheit) und wird nicht berechnet.
* § 8 Abs 2 (Freiwillige Feuerwehren; § 47 des Kärntner Feuerwehrgesetzes) und Abs 4 (Heilungskosten, Invaliditätsrente, Bestattung, Hinterbliebene).
* § 8 Abs 3 (Ausschluss, soweit andere Ansprüche bestehen): Tatsachen aus anderen Verfahren.
* § 8 Abs 5 letzter Satz (Verfahren außer Streitsachen beim Bezirksgericht): Zuständigkeit, keine Frist.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 10000076/p8/abs1: angemessene Entschädigung für Zwangsrechte, Ausschluss des entgangenen Gewinns und Minderung; die Höhe ist eine Wertung
@nicht-modelliert 10000076/p8/abs2: Ersatz an die Freiwilligen Feuerwehren; Angemessenheit und § 47 Kärntner Feuerwehrgesetz
@nicht-modelliert 10000076/p8/abs3: Ausschluss durch andere Ansprüche; Tatsachen anderer Verfahren
@nicht-modelliert 10000076/p8/abs4: Heilungskosten, Rente und Bestattung für verletzte Helfer; Höhe nach dem ASVG und Tatsachen
@nicht-modelliert 10000076/p8/abs5/satz3: Weg zum Bezirksgericht, keine Frist
-/

-- Modultabelle: K-KHG § 8 Abs 5 (Anmeldung der Entschädigung binnen acht Wochen) | `ausnahme_immer_rechtzeitig`

namespace AustrianLawLean.KtnKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 8 ist in dieser Fassung seit diesem Tag in Kraft (`LKT12000682`). -/
def fassungInkraft : Datum := ⟨1980, 9, 27⟩

/-- § 8 Abs 5: der rechnerische Tag, bis zu dem die Forderung „binnen acht Wochen nach Eintritt des Schadens“ angemeldet sein muss. -/
def anmeldefristEnde (schaden : Datum) : Datum := schaden.plusTage 56

/-- Ist die Forderung rechtzeitig angemeldet? Die Frist (mit Verschiebung und Frühjahr 2020) und die Ausnahme „nicht in der Lage“ sind mit
`oder` verbunden. Vor 2000 wird ohne Verschiebung gerechnet und ein spätes Datum nicht verneint. Schäden vor dem 27. 9. 1980 sind `offen`, ebenso eine Anmeldung vor dem
Schaden (unmögliche Eingabe). `ja` heißt nur: die Frist von acht Wochen steht nicht entgegen; ob der Anspruch besteht, ist nicht geprüft.

@key 10000076/p8/abs5/satz1-2 -/
def anmeldungRechtzeitig (schaden anmeldung : Datum) (nichtInDerLage : Wertung) : Wertung :=
  if Datum.lt schaden fassungInkraft ∨ Datum.lt anmeldung schaden then .offen
  else
    let frist : Wertung :=
      if Datum.lt schaden ⟨2000, 1, 1⟩ then (if Datum.le anmeldung (anmeldefristEnde schaden) then .ja else .offen)
      else GrundverkehrFrist.antragsfrist schaden (anmeldefristEnde schaden) anmeldung
    Wertung.oder frist nichtInDerLage

/-- Wer nicht in der Lage war, seinen Anspruch anzumelden, ist für jeden Schaden seit dem Inkrafttreten rechtzeitig. -/
theorem ausnahme_immer_rechtzeitig (schaden anmeldung : Datum) (h : Datum.lt schaden fassungInkraft = false)
    (h' : Datum.lt anmeldung schaden = false) : anmeldungRechtzeitig schaden anmeldung .ja = .ja := by
  unfold anmeldungRechtzeitig
  simp only [h, h', Bool.false_eq_true, or_self, ite_false]
  generalize (if Datum.lt schaden ⟨2000, 1, 1⟩ = true then _ else _) = x
  cases x <;> rfl

example : anmeldefristEnde ⟨2026, 1, 1⟩ = ⟨2026, 2, 26⟩ := by decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 26⟩ .offen = .ja := by decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .offen = .offen := by decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .ja = .ja :=
  ausnahme_immer_rechtzeitig _ _ (by decide) (by decide)

-- Eine Anmeldung vor dem Schaden gibt es nicht; am Tag des Schadens schon.
example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ .ja = .offen ∧ anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .nein = .ja := by
  decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .nein = .nein := by decide +kernel

-- Ende am Karfreitag 3. 4. 2026: am Dienstag nach Ostern offen.
example : anmeldungRechtzeitig ⟨2026, 2, 6⟩ ⟨2026, 4, 7⟩ .nein = .offen := by decide +kernel

-- Ende 26. 3. 2020: die Frist lief in die Unterbrechung.
example : anmeldungRechtzeitig ⟨2020, 1, 30⟩ ⟨2020, 4, 15⟩ .nein = .offen := by decide +kernel

-- Jahre später bleibt es auch nach einem Ende am Sonntag „nein“.
example : anmeldungRechtzeitig ⟨2026, 2, 1⟩ ⟨2030, 1, 1⟩ .nein = .nein := by decide +kernel

/-- Grenzen für Schäden vor 2000 (ohne Verschiebung). -/
example : anmeldungRechtzeitig ⟨1999, 1, 1⟩ ⟨1999, 2, 26⟩ .offen = .ja ∧
    anmeldungRechtzeitig ⟨1999, 1, 1⟩ ⟨1999, 2, 27⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.KtnKHG.Entschaedigung
