import AustrianLawLean.MSchG.KarenzSchutz
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kündigungsschutz bei Sterbebegleitung und bei der Begleitung schwer kranker Kinder (§ 15a AVRAG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Arbeitsvertragsrechts-Anpassungsgesetz (Gesetzesnummer `10008872`): § 15a (`NOR40268858`). Laut RIS
stand diese Fassung schon am 31. Dezember 2025; am 1. Jänner 2025 galt die Vorfassung ohne § 14b.

Zitate:
* **§ 15a Satz 1 AVRAG:** „Der Arbeitnehmer kann ab Bekanntgabe einer in § 14a Abs. 1 § 14b oder 14e vorgesehenen Maßnahme und bis zum Ablauf von vier Wochen nach deren Ende
  rechtswirksam weder gekündigt noch entlassen werden.“
* **§ 15a Satz 2 AVRAG:** „Abweichend vom ersten Satz kann eine Kündigung oder Entlassung rechtswirksam ausgesprochen werden, wenn vorher die Zustimmung des zuständigen 
  Arbeits- und Sozialgerichts eingeholt wurde.“
* **§ 15a Satz 4 AVRAG:** „Dasselbe gilt bei der Begleitung von schwersterkrankten Kindern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Annahmen

Die vier Wochen nach dem Ende zählen wie bei den Karenzen (`MSchG.KarenzSchutz.innerhalbNachfrist`): der 28. Tag ist geschützt, der 29. nicht. Die Maßnahmen nach §§ 14b und
14e, für die der Satz ebenfalls gilt, gibt der Aufrufer als Bekanntgabe an.

## Nicht modelliert

* @nicht-modelliert 10008872/p15a/t1/satz3: Abwägung des Gerichts zwischen betrieblichen Erfordernissen und Interessen des Arbeitnehmers; offene Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15a AVRAG (Kündigungsschutz bei Sterbebegleitung und Familienhospizkarenz) | `schutz15a_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.AVRAG.Sterbebegleitung15a

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MSchG.KarenzSchutz (innerhalbNachfrist)

/-- **§ 15a Satz 1 und 4:** Besteht am Tag `tag` der Schutz? Ab der Bekanntgabe, bis vier Wochen nach dem Ende der Maßnahme; solange kein Ende feststeht (`ende = none`),
läuft er.
@key 10008872/p15a/t1/satz1
@key 10008872/p15a/t1/satz4 -/
def schutz15a (bekanntgabe : Datum) (ende : Option Datum) (tag : Datum) : Wertung :=
  if tag.lt bekanntgabe then nein
  else match ende with
    | none => ja
    | some e => innerhalbNachfrist e tag

/-- **§ 15a Satz 1 und 2:** Ist die Kündigung oder Entlassung wegen dieses Schutzes unwirksam? Nur ohne vorherige Zustimmung des Gerichts.
@key 10008872/p15a/t1/satz2 -/
def unwirksam15a (geschuetzt vorherZugestimmt : Wertung) : Wertung := und geschuetzt (nicht vorherZugestimmt)

/-! ## Beispiele -/

/-- **Beispiele:** Bekanntgabe am 2. 3. 2026, Ende der Maßnahme am 31. 3. 2026: geschützt vom 2. 3. bis zum 28. 4., nicht am 1. 3. und am 29. 4. -/
theorem schutz15a_beispiele :
    schutz15a ⟨2026, 3, 2⟩ none ⟨2026, 3, 1⟩ = nein ∧ schutz15a ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = ja ∧ schutz15a ⟨2026, 3, 2⟩ none ⟨2027, 3, 2⟩ = ja ∧
    schutz15a ⟨2026, 3, 2⟩ (some ⟨2026, 3, 31⟩) ⟨2026, 4, 28⟩ = ja ∧ schutz15a ⟨2026, 3, 2⟩ (some ⟨2026, 3, 31⟩) ⟨2026, 4, 29⟩ = nein ∧
    unwirksam15a ja nein = ja ∧ unwirksam15a ja ja = nein ∧ unwirksam15a ja offen = offen ∧ unwirksam15a nein nein = nein := by
  decide +kernel

end AustrianLawLean.AVRAG.Sterbebegleitung15a
