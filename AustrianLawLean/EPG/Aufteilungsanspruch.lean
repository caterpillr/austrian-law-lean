import AustrianLawLean.EheG.AufteilungDurchfuehrung

/-!
# Übergang des Aufteilungsanspruchs (§ 39 EPG)

Der Anspruch auf Aufteilung ist vererblich, übertragbar und verpfändbar, soweit er anerkannt oder gerichtlich geltend gemacht ist.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 39 (`NOR40112740`), seit 1. Jänner
2010.

Daneben zum Vergleich: § 96 EheG (`NOR12024837`).

Zitate:
* **§ 39 EPG:** „Der Anspruch auf Aufteilung des Gebrauchsvermögens und der Ersparnisse ist vererblich, unter Lebenden oder von Todes wegen übertragbar und verpfändbar, soweit er durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: „EPG §39“ (Justiz) 0 Treffer, Volltextsuche ‚§ 39 EPG‘ (Justiz, VfGH) 0 Treffer. Zu § 96 EheG
(3 Treffer, siehe `EheG.AufteilungDurchfuehrung`) nichts übertragen.

## Spannungen

Keine.

## Befunde

* **Befund:** Vererbt, übertragen oder verpfändet werden kann nur der anerkannte oder gerichtlich geltend gemachte Teil; ein weder
  anerkannter noch gerichtlich geltend gemachter Teil geht nicht über (`epgAnspruchNurSoweit`).

**Annahmen:** (1) Geld in Cent; der anerkannte oder gerichtlich geltend gemachte Teil ist Eingabe. (2) Die Jahresfrist des § 38
rechnet `EPG.Aufteilung`.

## Nicht modelliert

* Wie Erben oder Pfandgläubiger den Anspruch verfolgen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 EPG (Übergang des Anspruchs wie § 96 EheG) | `epgAnspruchNurSoweit`

namespace AustrianLawLean.EPG.Aufteilungsanspruch

/-- § 39 EPG: Wie viel des Anspruchs ist vererblich, übertragbar und verpfändbar, in Cent? Wie § 96 EheG.
    * @key 20006586/p39/t1 -/
def uebertragbarerBetrag (anspruch anerkanntOderGeltend : Nat) : Nat :=
  AustrianLawLean.EheG.AufteilungDurchfuehrung.uebertragbarerBetrag anspruch anerkanntOderGeltend

/-- Ohne Anerkennung oder Geltendmachung nichts, sonst nie mehr als der Anspruch. -/
theorem epgAnspruchNurSoweit :
    uebertragbarerBetrag 100000 0 = 0 ∧ uebertragbarerBetrag 100000 60000 = 60000 ∧
    uebertragbarerBetrag 100000 100000 = 100000 ∧ uebertragbarerBetrag 100000 150000 = 100000 := by decide

end AustrianLawLean.EPG.Aufteilungsanspruch
