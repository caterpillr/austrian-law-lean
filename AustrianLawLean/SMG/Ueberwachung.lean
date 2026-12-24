import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Gesundheit

/-!
# Überwachung der gesundheitsbezogenen Maßnahme und Bewährungshilfe (§ 36 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 36 (`NOR40093195`),
so seit dem 1. Jänner 2008 (§ 47 Abs 9; frühere Fassung `NOR12141045`, nicht modelliert).

Zitate:
* **§ 36 SMG:**
  * § 36 Abs 1 Satz 1: „Ist der vorläufige Rücktritt von der Verfolgung davon abhängig gemacht worden, daß sich der Beschuldigte einer ärztlichen Überwachung seines Gesundheitszustandes unterzieht, so obliegt der Bezirksverwaltungsbehörde als Gesundheitsbehörde die Feststellung, ob der Beschuldigte diese Bedingung einhält.“
  * § 36 Abs 1 Satz 2: „Entzieht sich der Beschuldigte beharrlich der Überwachung, so hat die Bezirksverwaltungsbehörde dies der Staatsanwaltschaft anzuzeigen.“
  * § 36 Abs 2: „Ist der vorläufige Rücktritt von der Verfolgung von einer anderen gesundheitsbezogenen Maßnahme gemäß § 11 Abs. 2 abhängig gemacht worden, so kann die Staatsanwaltschaft den Beschuldigten auffordern, Bestätigungen über Beginn und Verlauf der Maßnahme vorzulegen.“
  * § 36 Abs 3 Satz 1: „Ist der vorläufige Rücktritt von der Verfolgung davon abhängig gemacht worden, daß sich der Beschuldigte durch einen Bewährungshelfer betreuen läßt, so hat der Leiter der zuständigen Dienst- oder Geschäftsstelle für Bewährungshilfe auf Ersuchen der Staatsanwaltschaft eine solche Betreuung anzuordnen.“
  * § 36 Abs 3 Satz 2: „Für diese Betreuung gelten § 52 Abs. 1 StGB und die §§ 20 und 24 bis 26 des Bewährungshilfegesetzes, BGBl. Nr. 146/1969, dem Sinne nach.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze zu § 36: 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine.

## Befunde

* **Anzeige nur bei beharrlichem Entziehen von der ärztlichen Überwachung (`smg36Anzeige`):** Für die anderen
  Maßnahmen gibt § 36 der Staatsanwaltschaft nur das Recht, Bestätigungen zu verlangen.
* Die Folge eines beharrlichen Entziehens ist die Fortsetzung des Verfahrens nach § 38 Abs 1 Z 2
  (`Ruecktritt.fortsetzung`); § 36 entscheidet darüber nicht.

**Annahmen:** „Beharrlich“ ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert p36/abs3/satz2: Verweis auf § 52 Abs 1 StGB und das Bewährungshilfegesetz (Betreuung)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36 SMG | `smg36Anzeige`, `smg36Bestaetigungen`

namespace AustrianLawLean.SMG.Ueberwachung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SMG.Gesundheit (Massnahme)

/-- § 36 Abs 1 Satz 1: Wer stellt fest, ob die Bedingung eingehalten wird? Nur bei der ärztlichen Überwachung
    (§ 11 Abs 2 Z 1); sonst `false`.

    * @key p36/abs1/satz1 -/
def bezirksverwaltungsbehoerdeStelltFest (bedingung : Massnahme) : Bool := bedingung == .aerztlicheUeberwachung

/-- § 36 Abs 1 Satz 2: Muss die Bezirksverwaltungsbehörde anzeigen? `nein` heißt: § 36 verlangt nichts.

    * @key p36/abs1/satz2 -/
def anzeigepflicht (bedingung : Massnahme) (beharrlichEntzogen : Wertung) : Wertung :=
  if bezirksverwaltungsbehoerdeStelltFest bedingung then beharrlichEntzogen else .nein

/-- § 36 Abs 2: Darf die Staatsanwaltschaft Bestätigungen verlangen? Bei den anderen Maßnahmen gemäß § 11 Abs 2.

    * @key p36/abs2 -/
def bestaetigungenVerlangbar (bedingung : Massnahme) : Bool := bedingung != .aerztlicheUeberwachung

/-- § 36 Abs 3: Der Leiter der Stelle für Bewährungshilfe hat die Betreuung anzuordnen, wenn der Rücktritt davon
    abhängt und die Staatsanwaltschaft ersucht.

    * @key p36/abs3/satz1 -/
def betreuungAnzuordnen (ruecktrittVonBetreuungAbhaengig ersuchenDerStaatsanwaltschaft : Bool) : Bool :=
  ruecktrittVonBetreuungAbhaengig && ersuchenDerStaatsanwaltschaft

/-- § 36 am Tag der Entscheidung; vor dem 1. Jänner 2008 keine Antwort. -/
def anzeige (tag : Datum) (bedingung : Massnahme) (entzogen : Wertung) : Option Wertung :=
  Geltung.ab Geltung.abStraf2008 tag (anzeigepflicht bedingung entzogen)

/-! ## Sätze -/

/-- Anzeige nur bei der ärztlichen Überwachung. -/
theorem smg36Anzeige :
    [Massnahme.aerztlicheUeberwachung, .aerztlicheBehandlung, .klinischPsychologisch, .psychotherapie, .psychosozial].map
      (fun m => anzeigepflicht m .ja) = [.ja, .nein, .nein, .nein, .nein] ∧
    anzeigepflicht .aerztlicheUeberwachung .offen = .offen ∧
    anzeige ⟨2007, 12, 31⟩ .aerztlicheUeberwachung .ja = none ∧
    anzeige ⟨2008, 1, 1⟩ .aerztlicheUeberwachung .nein = some .nein := by decide

/-- Bestätigungen sind für die anderen vier Maßnahmen vorgesehen. -/
theorem smg36Bestaetigungen :
    [Massnahme.aerztlicheUeberwachung, .aerztlicheBehandlung, .klinischPsychologisch, .psychotherapie, .psychosozial].map
      bestaetigungenVerlangbar = [false, true, true, true, true] ∧
    betreuungAnzuordnen true true = true ∧ betreuungAnzuordnen true false = false ∧
    betreuungAnzuordnen false true = false := by decide

end AustrianLawLean.SMG.Ueberwachung
