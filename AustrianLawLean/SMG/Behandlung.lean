import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: ärztliche Behandlung mit Suchtmitteln (§ 8 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 8 (`NOR40103116`).

Zitate:
* **§ 8 SMG:**
  * § 8: „Suchtmittelhaltige Arzneimittel dürfen nur nach den Erkenntnissen und Erfahrungen der medizinischen, zahnmedizinischen oder veterinärmedizinischen Wissenschaft, insbesondere auch für Schmerz- sowie für Entzugs- und Substitutionsbehandlungen, verschrieben, abgegeben oder im Rahmen einer ärztlichen, zahnärztlichen oder tierärztlichen Behandlung am oder im menschlichen oder tierischen Körper unmittelbar zur Anwendung gebracht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 8 (1 Treffer). Gelesen: OGH **RS0117221** (`ECLI:AT:OGH0002:2002:RS0117221`, 13Os102/02; 2002-11-13), zu einer früheren Fassung des § 8 (vor BGBl. I Nr. 143/2008): »Eine allfällige Einwilligung in eine Verletzung am Körper oder in eine Schädigung an der Gesundheit (§ 90 Abs 1 StGB) aus Anlass oder im Gefolge von Suchtgiftkonsum verstößt - abgesehen von der Frage ihrer Rechtswirksamkeit - jedenfalls schon deshalb gegen die guten Sitten (und rechtfertigt somit schon deshalb den Täter nicht), weil Suchtmittel am menschlichen Körper bloß im Rahmen einer ärztlichen Behandlung unmittelbar zur Anwendung gebracht werden dürfen (§8SMG) (so schon 12 Os 63/01).«

VwGH Ro 2024/11/0015 (26. Februar 2026, `ECLI:AT:VWGH:2026:RO2024110015.J00`): Ärzte, auch Wohnsitzärzte, dürfen
suchtgifthaltige Arzneimittel verschreiben und in der Behandlung unmittelbar anwenden; für die Abgabe neben der
Anwendung gelten die Grenzen des Apotheken- und Arzneimittelrechts.

## Spannungen

Keine.

## Befunde

* **Anwendung am Körper nur in einer ärztlichen Behandlung (`smgAnwendungNurInBehandlung`):** Ohne diese ist die unmittelbare Anwendung unzulässig, auch wenn sie dem Stand der Wissenschaft entspräche.
* **Schmerz-, Entzugs- und Substitutionsbehandlung sind Beispiele (‚insbesondere‘), keine weitere Voraussetzung.**

**Annahmen:** Der Stand der medizinischen, zahnmedizinischen oder veterinärmedizinischen Wissenschaft ist eine Wertung.

## Nicht modelliert

* Die Verschreibungsvorschriften der Suchtgiftverordnung und der Psychotropenverordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 SMG, OGH RS0117221 (ärztliche Behandlung mit Suchtmitteln) | `smgAnwendungNurInBehandlung`, `smgBehandlungStandOffen`

namespace AustrianLawLean.SMG.Behandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was mit suchtmittelhaltigen Arzneimitteln geschieht (§ 8). -/
inductive Handlung where
  | verschreiben
  | abgeben
  /-- Am oder im Körper eines Menschen oder Tieres unmittelbar anwenden. -/
  | anwenden
  deriving DecidableEq, Repr

/-- Ergebnis zu § 8. Der Text nennt eine notwendige Bedingung (‚nur nach‘): Die Verordnungen beschränken weiter. -/
inductive Ergebnis where
  | unzulaessig
  /-- § 8 schließt die Handlung nicht aus; erlaubt ist sie damit noch nicht. -/
  | vonParagraf8NichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 8: zulässig nur nach den Erkenntnissen und Erfahrungen der Wissenschaft; die unmittelbare Anwendung außerdem nur im
    Rahmen einer ärztlichen, zahnärztlichen oder tierärztlichen Behandlung.

    @key p8/t1 -/
def zulaessig (tag : Datum) (h : Handlung) (nachStandDerWissenschaft : Wertung) (imRahmenEinerBehandlung : Bool) :
    Option Ergebnis :=
  Geltung.ab Geltung.ab2008 tag
    (if h == .anwenden && !imRahmenEinerBehandlung then .unzulaessig
     else match nachStandDerWissenschaft with
      | .ja => .vonParagraf8NichtAusgeschlossen
      | .nein => .unzulaessig
      | .offen => .offen)

/-- Die Anwendung am Körper außerhalb einer Behandlung ist unzulässig, auch wenn sie dem Stand entspräche. -/
theorem smgAnwendungNurInBehandlung :
    zulaessig ⟨2026, 12, 23⟩ .anwenden .ja false = some .unzulaessig
      ∧ zulaessig ⟨2026, 12, 23⟩ .anwenden .ja true = some .vonParagraf8NichtAusgeschlossen
      ∧ zulaessig ⟨2026, 12, 23⟩ .verschreiben .ja false = some .vonParagraf8NichtAusgeschlossen
      ∧ zulaessig ⟨2026, 12, 23⟩ .abgeben .nein true = some .unzulaessig := by decide

/-- Ist die Wertung offen, bleibt das Ergebnis offen; vor dem heutigen Wortlaut gibt es keines. -/
theorem smgBehandlungStandOffen :
    zulaessig ⟨2026, 12, 23⟩ .verschreiben .offen true = some .offen
      ∧ zulaessig ⟨2008, 12, 19⟩ .verschreiben .ja true = none
      ∧ zulaessig ⟨2008, 12, 20⟩ .verschreiben .ja true = some .vonParagraf8NichtAusgeschlossen := by decide

end AustrianLawLean.SMG.Behandlung
